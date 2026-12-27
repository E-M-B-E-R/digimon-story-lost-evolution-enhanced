; format/format_020305B8.s  0x020305B8-0x02031D48  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


GamespySub_020305B8::
; References strings: "%s%d"
; Contains a loop
; arm at 0x020305B8, 0x1EC bytes, class: format
; calls: Strlen_02031B18, GamespySub_0204DC60, Sub_02030208, Sub_02004F4C, Strlen
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020305B8 f84f2de9
	sub      sp, sp, #0x90            ; 020305BC 90d04de2
	mov      sl, r1                   ; 020305C0 01a0a0e1
	ldrsb    r1, [sl]                 ; 020305C4 d010dae1
	mov      fp, r0                   ; 020305C8 00b0a0e1
	mov      sb, r2                   ; 020305CC 0290a0e1
	cmp      r1, #0                   ; 020305D0 000051e3
	beq      .loc_0203064C            ; 020305D4 1c00000a
.loc_020305D8:
	mov      r0, sl                   ; 020305D8 0a00a0e1
	mov      r1, sb                   ; 020305DC 0910a0e1
	bl       Strlen_02031B18          ; 020305E0 4c0500eb
	cmp      r0, #0                   ; 020305E4 000050e3
	addlt    sp, sp, #0x90            ; 020305E8 90d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020305EC f88fbdb8
	mov      r4, sl                   ; 020305F0 0a40a0e1
	sub      sb, sb, r0               ; 020305F4 009049e0
	add      sl, sl, r0               ; 020305F8 00a08ae0
	mov      r0, sl                   ; 020305FC 0a00a0e1
	mov      r1, sb                   ; 02030600 0910a0e1
	bl       Strlen_02031B18          ; 02030604 430500eb
	cmp      r0, #0                   ; 02030608 000050e3
	addlt    sp, sp, #0x90            ; 0203060C 90d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030610 f88fbdb8
	mov      r5, sl                   ; 02030614 0a50a0e1
	add      sl, sl, r0               ; 02030618 00a08ae0
	sub      sb, sb, r0               ; 0203061C 009049e0
	mov      r0, r4                   ; 02030620 0400a0e1
	bl       GamespySub_0204DC60      ; 02030624 8d7500eb
	cmp      r0, #0                   ; 02030628 000050e3
	bne      .loc_02030640            ; 0203062C 0300001a
	mov      r0, fp                   ; 02030630 0b00a0e1
	mov      r1, r4                   ; 02030634 0410a0e1
	mov      r2, r5                   ; 02030638 0520a0e1
	bl       Sub_02030208             ; 0203063C f1feffeb
.loc_02030640:
	ldrsb    r0, [sl]                 ; 02030640 d000dae1
	cmp      r0, #0                   ; 02030644 000050e3
	bne      .loc_020305D8            ; 02030648 e2ffff1a
.loc_0203064C:
	mov      r0, #0                   ; 0203064C 0000a0e3
	add      sl, sl, #1               ; 02030650 01a08ae2
	sub      sb, sb, #1               ; 02030654 019049e2
	str      r0, [sp]                 ; 02030658 00008de5
.loc_0203065C:
	cmp      sb, #2                   ; 0203065C 020059e3
	addlt    sp, sp, #0x90            ; 02030660 90d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030664 f88fbdb8
	ldrb     r0, [sl, #1]             ; 02030668 0100dae5
	ldrb     r1, [sl]                 ; 0203066C 0010dae5
	add      r2, sp, #0xc             ; 02030670 0c208de2
	strb     r0, [r2, #1]             ; 02030674 0100c2e5
	strb     r1, [r2]                 ; 02030678 0010c2e5
	ldrh     r1, [sp, #0xc]           ; 0203067C bc10dde1
	ldrsb    r0, [sl, #2]!            ; 02030680 d200fae1
	str      sl, [sp, #4]             ; 02030684 04a08de5
	asr      r2, r1, #8               ; 02030688 4124a0e1
	lsl      r1, r1, #8               ; 0203068C 0114a0e1
	and      r2, r2, #0xff            ; 02030690 ff2002e2
	and      r1, r1, #0xff00          ; 02030694 ff1c01e2
	orr      r1, r2, r1               ; 02030698 011082e1
	strh     r1, [sp, #0xc]           ; 0203069C bc10cde1
	cmp      r0, #0                   ; 020306A0 000050e3
	sub      sb, sb, #2               ; 020306A4 029049e2
	mov      r5, #0                   ; 020306A8 0050a0e3
	beq      .loc_020306E8            ; 020306AC 0d00000a
.loc_020306B0:
	mov      r0, sl                   ; 020306B0 0a00a0e1
	mov      r1, sb                   ; 020306B4 0910a0e1
	bl       Strlen_02031B18          ; 020306B8 160500eb
	cmp      r0, #0                   ; 020306BC 000050e3
	addlt    sp, sp, #0x90            ; 020306C0 90d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020306C4 f88fbdb8
	cmp      r0, #0x64                ; 020306C8 640050e3
	addgt    sp, sp, #0x90            ; 020306CC 90d08dc2
	popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020306D0 f88fbdc8
	ldrsb    r1, [sl, r0]!            ; 020306D4 d010bae1
	add      r5, r5, #1               ; 020306D8 015085e2
	sub      sb, sb, r0               ; 020306DC 009049e0
	cmp      r1, #0                   ; 020306E0 000051e3
	bne      .loc_020306B0            ; 020306E4 f1ffff1a
.loc_020306E8:
	ldrh     r0, [sp, #0xc]           ; 020306E8 bc00dde1
	add      sl, sl, #1               ; 020306EC 01a08ae2
	sub      sb, sb, #1               ; 020306F0 019049e2
	str      r0, [sp, #8]             ; 020306F4 08008de5
	cmp      r0, #0                   ; 020306F8 000050e3
	mov      r6, #0                   ; 020306FC 0060a0e3
	ble      .loc_02030784            ; 02030700 1f0000da
.loc_02030704:
	ldr      r8, [sp, #4]             ; 02030704 04809de5
	mov      r7, #0                   ; 02030708 0070a0e3
	cmp      r5, #0                   ; 0203070C 000055e3
	ble      .loc_02030774            ; 02030710 170000da
.loc_02030714:
	mov      r0, sl                   ; 02030714 0a00a0e1
	mov      r1, sb                   ; 02030718 0910a0e1
	bl       Strlen_02031B18          ; 0203071C fd0400eb
	movs     r4, r0                   ; 02030720 0040b0e1
	addmi    sp, sp, #0x90            ; 02030724 90d08d42
	popmi    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030728 f88fbd48
	; string "%s%d"
	ldr      r1, [pc, #0x6c]          ; 0203072C 6c109fe5
	add      r0, sp, #0xe             ; 02030730 0e008de2
	mov      r2, r8                   ; 02030734 0820a0e1
	mov      r3, r6                   ; 02030738 0630a0e1
	bl       Sub_02004F4C             ; 0203073C 0252ffeb
	mov      r0, fp                   ; 02030740 0b00a0e1
	add      r1, sp, #0xe             ; 02030744 0e108de2
	mov      r2, sl                   ; 02030748 0a20a0e1
	bl       Sub_02030208             ; 0203074C adfeffeb
	mov      r0, r8                   ; 02030750 0800a0e1
	add      sl, sl, r4               ; 02030754 04a08ae0
	sub      sb, sb, r4               ; 02030758 049049e0
	bl       Strlen                   ; 0203075C a5b8ffeb
	add      r0, r0, #1               ; 02030760 010080e2
	add      r7, r7, #1               ; 02030764 017087e2
	add      r8, r8, r0               ; 02030768 008088e0
	cmp      r7, r5                   ; 0203076C 050057e1
	blt      .loc_02030714            ; 02030770 e7ffffba
.loc_02030774:
	ldr      r0, [sp, #8]             ; 02030774 08009de5
	add      r6, r6, #1               ; 02030778 016086e2
	cmp      r6, r0                   ; 0203077C 000056e1
	blt      .loc_02030704            ; 02030780 dfffffba
.loc_02030784:
	ldr      r0, [sp]                 ; 02030784 00009de5
	add      r0, r0, #1               ; 02030788 010080e2
	str      r0, [sp]                 ; 0203078C 00008de5
	cmp      r0, #2                   ; 02030790 020050e3
	blt      .loc_0203065C            ; 02030794 b0ffffba
	add      sp, sp, #0x90            ; 02030798 90d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203079C f88fbde8
	; ptr to string "%s%d"
	.word    0x0214C204          ; 020307A0


Gamespy_020307A4::
; References strings: "splitnum" | "%s%d"
; Contains a loop
; arm at 0x020307A4, 0x290 bytes, class: format
; calls: Strlen_02031B18, Strlen, GamespySub_02022B78, Sub_02035E3C, GamespySub_0204DC60, Sub_02030208, Sub_02004F4C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020307A4 f84f2de9
	sub      sp, sp, #0x88            ; 020307A8 88d04de2
	mov      sb, r1                   ; 020307AC 0190a0e1
	ldrsb    r1, [sb]                 ; 020307B0 d010d9e1
	mov      sl, r0                   ; 020307B4 00a0a0e1
	mov      r8, r2                   ; 020307B8 0280a0e1
	cmp      r1, #0                   ; 020307BC 000051e3
	mov      r4, #0                   ; 020307C0 0040a0e3
	addeq    sp, sp, #0x88            ; 020307C4 88d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020307C8 f88fbd08
	mov      r0, sb                   ; 020307CC 0900a0e1
	mov      r1, r8                   ; 020307D0 0810a0e1
	bl       Strlen_02031B18          ; 020307D4 cf0400eb
	cmp      r0, #0                   ; 020307D8 000050e3
	addlt    sp, sp, #0x88            ; 020307DC 88d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020307E0 f88fbdb8
	; string "splitnum"
	ldr      r5, [pc, #0x238]         ; 020307E4 38529fe5
	mov      r6, sb                   ; 020307E8 0960a0e1
	add      sb, sb, r0               ; 020307EC 009089e0
	sub      r8, r8, r0               ; 020307F0 008048e0
	mov      r0, r5                   ; 020307F4 0500a0e1
	bl       Strlen                   ; 020307F8 7eb8ffeb
	mov      r2, r0                   ; 020307FC 0020a0e1
	mov      r0, r5                   ; 02030800 0500a0e1
	mov      r1, r6                   ; 02030804 0610a0e1
	bl       GamespySub_02022B78      ; 02030808 dac8ffeb
	cmp      r0, #0                   ; 0203080C 000050e3
	addne    sp, sp, #0x88            ; 02030810 88d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030814 f88fbd18
	cmp      r8, #1                   ; 02030818 010058e3
	addlt    sp, sp, #0x88            ; 0203081C 88d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030820 f88fbdb8
	ldrb     r1, [sb], #1             ; 02030824 0110d9e4
	sub      r8, r8, #1               ; 02030828 018048e2
	and      r0, r1, #0x80            ; 0203082C 800001e2
	cmp      r0, #0x80                ; 02030830 800050e3
	eoreq    r1, r1, #0x80            ; 02030834 80102102
	moveq    r4, #1                   ; 02030838 0140a003
	cmp      r1, #7                   ; 0203083C 070051e3
	addhi    sp, sp, #0x88            ; 02030840 88d08d82
	pophi    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030844 f88fbd88
	cmp      r4, #1                   ; 02030848 010054e3
	moveq    r0, #0xff                ; 0203084C ff00a003
	lsleq    r0, r0, r1               ; 02030850 1001a001
	lsleq    r0, r0, #0x18            ; 02030854 000ca001
	asreq    r0, r0, #0x18            ; 02030858 400ca001
	movne    r0, #1                   ; 0203085C 0100a013
	lslne    r0, r0, r1               ; 02030860 1001a011
	cmp      r8, #1                   ; 02030864 010058e3
	cmpge    r8, #0                   ; 02030868 000058a3
	ldrb     r1, [sl, #0x28]          ; 0203086C 2810dae5
	and      r0, r0, #0xff            ; 02030870 ff0000e2
	addle    sp, sp, #0x88            ; 02030874 88d08dd2
	orr      r0, r1, r0               ; 02030878 000081e1
	strb     r0, [sl, #0x28]          ; 0203087C 2800cae5
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030880 f88fbdd8
.loc_02030884:
	ldrsb    r0, [sb], #1             ; 02030884 d100d9e0
	sub      r8, r8, #1               ; 02030888 018048e2
	str      r0, [sp, #4]             ; 0203088C 04008de5
	cmp      r0, #0                   ; 02030890 000050e3
	blt      .loc_020308A0            ; 02030894 010000ba
	cmp      r0, #2                   ; 02030898 020050e3
	ble      .loc_020308C4            ; 0203089C 080000da
.loc_020308A0:
	ldr      r4, [sp, #4]             ; 020308A0 04409de5
	; ptr 0x0214C218
	ldr      r3, [pc, #0x17c]         ; 020308A4 7c319fe5
	mov      r0, #4                   ; 020308A8 0400a0e3
	mov      r1, #0                   ; 020308AC 0010a0e3
	mov      r2, #2                   ; 020308B0 0220a0e3
	str      r4, [sp]                 ; 020308B4 00408de5
	bl       Sub_02035E3C             ; 020308B8 5f1500eb
	add      sp, sp, #0x88            ; 020308BC 88d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020308C0 f88fbde8
.loc_020308C4:
	ldrsb    r0, [sb]                 ; 020308C4 d000d9e1
	cmp      r0, #0                   ; 020308C8 000050e3
	beq      .loc_020309E0            ; 020308CC 4300000a
	; string "%s%d"
	ldr      fp, [pc, #0x154]         ; 020308D0 54b19fe5
	add      r4, sp, #8               ; 020308D4 08408de2
.loc_020308D8:
	mov      r0, sb                   ; 020308D8 0900a0e1
	mov      r1, r8                   ; 020308DC 0810a0e1
	bl       Strlen_02031B18          ; 020308E0 8c0400eb
	cmp      r0, #0                   ; 020308E4 000050e3
	addlt    sp, sp, #0x88            ; 020308E8 88d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020308EC f88fbdb8
	ldr      r1, [sp, #4]             ; 020308F0 04109de5
	mov      r6, sb                   ; 020308F4 0960a0e1
	cmp      r1, #0                   ; 020308F8 000051e3
	add      sb, sb, r0               ; 020308FC 009089e0
	sub      r8, r8, r0               ; 02030900 008048e0
	bne      .loc_02030950            ; 02030904 1100001a
	mov      r0, sb                   ; 02030908 0900a0e1
	mov      r1, r8                   ; 0203090C 0810a0e1
	bl       Strlen_02031B18          ; 02030910 800400eb
	cmp      r0, #0                   ; 02030914 000050e3
	addlt    sp, sp, #0x88            ; 02030918 88d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203091C f88fbdb8
	mov      r5, sb                   ; 02030920 0950a0e1
	add      sb, sb, r0               ; 02030924 009089e0
	sub      r8, r8, r0               ; 02030928 008048e0
	mov      r0, r6                   ; 0203092C 0600a0e1
	bl       GamespySub_0204DC60      ; 02030930 ca7400eb
	cmp      r0, #0                   ; 02030934 000050e3
	bne      .loc_020309D4            ; 02030938 2500001a
	mov      r0, sl                   ; 0203093C 0a00a0e1
	mov      r1, r6                   ; 02030940 0610a0e1
	mov      r2, r5                   ; 02030944 0520a0e1
	bl       Sub_02030208             ; 02030948 2efeffeb
	b        .loc_020309D4            ; 0203094C 200000ea
.loc_02030950:
	cmp      r8, #1                   ; 02030950 010058e3
	addlt    sp, sp, #0x88            ; 02030954 88d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030958 f88fbdb8
	ldrsb    r5, [sb]                 ; 0203095C d050d9e1
	ldrsb    r0, [sb, #1]!            ; 02030960 d100f9e1
	sub      r8, r8, #1               ; 02030964 018048e2
	cmp      r0, #0                   ; 02030968 000050e3
	beq      .loc_020309C8            ; 0203096C 1500000a
.loc_02030970:
	mov      r0, sb                   ; 02030970 0900a0e1
	mov      r1, r8                   ; 02030974 0810a0e1
	bl       Strlen_02031B18          ; 02030978 660400eb
	cmp      r0, #0                   ; 0203097C 000050e3
	addlt    sp, sp, #0x88            ; 02030980 88d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030984 f88fbdb8
	mov      r7, sb                   ; 02030988 0970a0e1
	mov      r1, fp                   ; 0203098C 0b10a0e1
	mov      r2, r6                   ; 02030990 0620a0e1
	mov      r3, r5                   ; 02030994 0530a0e1
	add      sb, sb, r0               ; 02030998 009089e0
	sub      r8, r8, r0               ; 0203099C 008048e0
	mov      r0, r4                   ; 020309A0 0400a0e1
	bl       Sub_02004F4C             ; 020309A4 6851ffeb
	mov      r2, r7                   ; 020309A8 0720a0e1
	mov      r0, sl                   ; 020309AC 0a00a0e1
	mov      r1, r4                   ; 020309B0 0410a0e1
	bl       Sub_02030208             ; 020309B4 13feffeb
	add      r5, r5, #1               ; 020309B8 015085e2
	ldrsb    r0, [sb]                 ; 020309BC d000d9e1
	cmp      r0, #0                   ; 020309C0 000050e3
	bne      .loc_02030970            ; 020309C4 e9ffff1a
.loc_020309C8:
	cmp      r8, #0                   ; 020309C8 000058e3
	addgt    sb, sb, #1               ; 020309CC 019089c2
	subgt    r8, r8, #1               ; 020309D0 018048c2
.loc_020309D4:
	ldrsb    r0, [sb]                 ; 020309D4 d000d9e1
	cmp      r0, #0                   ; 020309D8 000050e3
	bne      .loc_020308D8            ; 020309DC bdffff1a
.loc_020309E0:
	cmp      r8, #0                   ; 020309E0 000058e3
	ble      .loc_02030A14            ; 020309E4 0a0000da
	cmp      r0, #0                   ; 020309E8 000050e3
	beq      .loc_02030A0C            ; 020309EC 0600000a
	; ptr 0x0214C24C
	ldr      r3, [pc, #0x38]          ; 020309F0 38309fe5
	mov      r0, #4                   ; 020309F4 0400a0e3
	mov      r1, #0                   ; 020309F8 0010a0e3
	mov      r2, #2                   ; 020309FC 0220a0e3
	bl       Sub_02035E3C             ; 02030A00 0d1500eb
	add      sp, sp, #0x88            ; 02030A04 88d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030A08 f88fbde8
.loc_02030A0C:
	add      sb, sb, #1               ; 02030A0C 019089e2
	sub      r8, r8, #1               ; 02030A10 018048e2
.loc_02030A14:
	cmp      r8, #0                   ; 02030A14 000058e3
	bgt      .loc_02030884            ; 02030A18 99ffffca
	add      sp, sp, #0x88            ; 02030A1C 88d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02030A20 f88fbde8
	; ptr to string "splitnum"
	.word    0x0214C20C          ; 02030A24
	.word    0x0214C218          ; 02030A28
	; ptr to string "%s%d"
	.word    0x0214C204          ; 02030A2C
	.word    0x0214C24C          ; 02030A30


Sub_02030A34::
; Uses multiply instructions
; Contains a loop
; arm at 0x02030A34, 0x54 bytes
; calls: DivmodU32
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02030A34 08402de9
	ldrsb    lr, [r0]                 ; 02030A38 d0e0d0e1
	mov      ip, #0                   ; 02030A3C 00c0a0e3
	cmp      lr, #0                   ; 02030A40 00005ee3
	beq      .loc_02030A70            ; 02030A44 0900000a
	; ptr 0x0211BD08
	ldr      r3, [pc, #0x30]          ; 02030A48 30309fe5
	ldr      r2, [pc, #0x30]          ; 02030A4C 30209fe5
.loc_02030A50:
	cmp      lr, #0                   ; 02030A50 00005ee3
	blt      .loc_02030A60            ; 02030A54 010000ba
	cmp      lr, #0x80                ; 02030A58 80005ee3
	ldrblt   lr, [r3, lr]             ; 02030A5C 0ee0d3b7
.loc_02030A60:
	mla      ip, r2, ip, lr           ; 02030A60 92ec2ce0
	ldrsb    lr, [r0, #1]!            ; 02030A64 d1e0f0e1
	cmp      lr, #0                   ; 02030A68 00005ee3
	bne      .loc_02030A50            ; 02030A6C f7ffff1a
.loc_02030A70:
	mov      r0, ip                   ; 02030A70 0c00a0e1
	bl       DivmodU32                ; 02030A74 becdffeb
	mov      r0, r1                   ; 02030A78 0100a0e1
	pop      {r3, pc}                 ; 02030A7C 0880bde8
	.word    0x0211BD08          ; 02030A80
	.word    0x9CCF9319          ; 02030A84


Sub_02030A88::
; General logic (not yet identified)
; arm at 0x02030A88, 0x28 bytes
; calls: Sub_02031AC0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02030A88 38402de9
	mov      r5, r0                   ; 02030A8C 0050a0e1
	mov      r4, #0                   ; 02030A90 0040a0e3
	ldr      r1, [r5]                 ; 02030A94 001095e5
	mov      r0, r4                   ; 02030A98 0400a0e1
	bl       Sub_02031AC0             ; 02030A9C 070400eb
	ldr      r1, [r5, #4]             ; 02030AA0 041095e5
	mov      r0, r4                   ; 02030AA4 0400a0e1
	bl       Sub_02031AC0             ; 02030AA8 040400eb
	pop      {r3, r4, r5, pc}         ; 02030AAC 3880bde8


Thunk_02030AB0::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030AB0, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0]                 ; 02030AB0 000090e5
	; func pointer
	ldr      ip, [pc]                 ; 02030AB4 00c09fe5
	bx       ip                       ; 02030AB8 1cff2fe1
	; func pointer -> Sub_02030A34
	.word    0x02030A34          ; 02030ABC


Sub_02030AC0::
; General logic (not yet identified)
; arm at 0x02030AC0, 0x24 bytes
; calls: Thunk_02022B84
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02030AC0 08402de9
	ldr      r0, [r0]                 ; 02030AC4 000090e5
	cmp      r0, #0                   ; 02030AC8 000050e3
	ldrne    r1, [r1]                 ; 02030ACC 00109115
	cmpne    r1, #0                   ; 02030AD0 00005113
	moveq    r0, #1                   ; 02030AD4 0100a003
	popeq    {r3, pc}                 ; 02030AD8 0880bd08
	bl       Thunk_02022B84           ; 02030ADC 28c8ffeb
	pop      {r3, pc}                 ; 02030AE0 0880bde8


Thunk_02030AE4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030AE4, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #0x1c]          ; 02030AE4 1c0090e5
	bx       lr                       ; 02030AE8 1eff2fe1


Sub_02030AEC::
; General logic (not yet identified)
; arm at 0x02030AEC, 0xAC bytes
; calls: Sub_02035FB4, Sub_02034028, Sub_02035FE4
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02030AEC 70402de9
	sub      sp, sp, #8               ; 02030AF0 08d04de2
	mov      r0, #0x2c                ; 02030AF4 2c00a0e3
	mov      r6, r1                   ; 02030AF8 0160a0e1
	mov      r5, r2                   ; 02030AFC 0250a0e1
	bl       Sub_02035FB4             ; 02030B00 2b1500eb
	movs     r4, r0                   ; 02030B04 0040b0e1
	addeq    sp, sp, #8               ; 02030B08 08d08d02
	moveq    r0, #0                   ; 02030B0C 0000a003
	popeq    {r4, r5, r6, pc}         ; 02030B10 7080bd08
	; func pointer
	ldr      r0, [pc, #0x70]          ; 02030B14 70009fe5
	; func pointer
	ldr      r2, [pc, #0x70]          ; 02030B18 70209fe5
	str      r0, [sp]                 ; 02030B1C 00008de5
	mov      r0, #8                   ; 02030B20 0800a0e3
	; func pointer
	ldr      r3, [pc, #0x68]          ; 02030B24 68309fe5
	mov      r1, r0                   ; 02030B28 0010a0e1
	str      r2, [sp, #4]             ; 02030B2C 04208de5
	mov      r2, #4                   ; 02030B30 0420a0e3
	bl       Sub_02034028             ; 02030B34 3b0d00eb
	str      r0, [r4, #0x18]          ; 02030B38 180084e5
	cmp      r0, #0                   ; 02030B3C 000050e3
	bne      .loc_02030B58            ; 02030B40 0400001a
	mov      r0, r4                   ; 02030B44 0400a0e1
	bl       Sub_02035FE4             ; 02030B48 251500eb
	add      sp, sp, #8               ; 02030B4C 08d08de2
	mov      r0, #0                   ; 02030B50 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02030B54 7080bde8
.loc_02030B58:
	mov      r1, #0                   ; 02030B58 0010a0e3
	strb     r1, [r4, #0x14]          ; 02030B5C 1410c4e5
	strb     r1, [r4, #0x15]          ; 02030B60 1510c4e5
	str      r1, [r4, #0x24]          ; 02030B64 241084e5
	str      r1, [r4, #0x1c]          ; 02030B68 1c1084e5
	str      r1, [r4, #0x10]          ; 02030B6C 101084e5
	str      r6, [r4]                 ; 02030B70 006084e5
	strh     r5, [r4, #4]             ; 02030B74 b450c4e1
	str      r1, [r4, #8]             ; 02030B78 081084e5
	mov      r0, r4                   ; 02030B7C 0400a0e1
	strh     r1, [r4, #0xc]           ; 02030B80 bc10c4e1
	add      sp, sp, #8               ; 02030B84 08d08de2
	pop      {r4, r5, r6, pc}         ; 02030B88 7080bde8
	; func pointer -> Sub_02030AC0
	.word    0x02030AC0          ; 02030B8C
	; func pointer -> Sub_02030A88
	.word    0x02030A88          ; 02030B90
	; func pointer -> Thunk_02030AB0
	.word    0x02030AB0          ; 02030B94


Thunk_02030B98::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030B98, 0x8 bytes
; called from 2 known site(s)
	.arm
	strb     r1, [r0, #0x15]          ; 02030B98 1510c0e5
	bx       lr                       ; 02030B9C 1eff2fe1


Thunk_02030BA0::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030BA0, 0xC bytes
; called from 1 known site(s)
	.arm
	str      r1, [r0, #8]             ; 02030BA0 081080e5
	strh     r2, [r0, #0xc]           ; 02030BA4 bc20c0e1
	bx       lr                       ; 02030BA8 1eff2fe1


Thunk_02030BAC::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030BAC, 0x8 bytes
; called from 1 known site(s)
	.arm
	str      r1, [r0, #0x10]          ; 02030BAC 101080e5
	bx       lr                       ; 02030BB0 1eff2fe1


Thunk_02030BB4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030BB4, 0x8 bytes
; called from 1 known site(s)
	.arm
	strb     r1, [r0, #0x14]          ; 02030BB4 1410c0e5
	bx       lr                       ; 02030BB8 1eff2fe1


Thunk_02030BBC::
; Thunk/veneer: forwards control to another routine
; arm at 0x02030BBC, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldrb     r0, [r0, #0x14]          ; 02030BBC 1400d0e5
	bx       lr                       ; 02030BC0 1eff2fe1


Sub_02030BC4::
; Leaf function (calls nothing)
; arm at 0x02030BC4, 0x1C bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 02030BC4 10109fe5
	ldr      r1, [r1, #8]             ; 02030BC8 081091e5
	cmp      r0, r1                   ; 02030BCC 010050e1
	moveq    r0, #1                   ; 02030BD0 0100a003
	movne    r0, #0                   ; 02030BD4 0000a013
	bx       lr                       ; 02030BD8 1eff2fe1
	.word    0x021641D8          ; 02030BDC


Sub_02030BE0::
; Contains a loop
; arm at 0x02030BE0, 0x1D0 bytes
; calls: Timer_0202FB14, Sub_020300F0, Sub_02032448, ArrayGetCount, Thunk_0202FAC4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02030BE0 f8402de9
	mov      r6, r0                   ; 02030BE4 0060a0e1
	mov      r5, r2                   ; 02030BE8 0250a0e1
	mov      r4, r3                   ; 02030BEC 0340a0e1
	cmp      r1, #7                   ; 02030BF0 070051e3
	mov      r7, #0                   ; 02030BF4 0070a0e3
	addls    pc, pc, r1, lsl #2       ; 02030BF8 01f18f90
	b        .loc_02030D84            ; 02030BFC 600000ea
.loc_02030C00:
	b        .loc_02030C20            ; 02030C00 060000ea
.loc_02030C04:
	b        .loc_02030CC0            ; 02030C04 2d0000ea
.loc_02030C08:
	b        .loc_02030CEC            ; 02030C08 370000ea
.loc_02030C0C:
	b        .loc_02030D1C            ; 02030C0C 420000ea
.loc_02030C10:
	b        .loc_02030D84            ; 02030C10 5b0000ea
.loc_02030C14:
	b        .loc_02030D60            ; 02030C14 510000ea
.loc_02030C18:
	b        .loc_02030D78            ; 02030C18 560000ea
.loc_02030C1C:
	b        .loc_02030D84            ; 02030C1C 580000ea
.loc_02030C20:
	ldr      r3, [r4, #0x83c]         ; 02030C20 3c3894e5
	ldr      ip, [r4, #0x838]         ; 02030C24 38c894e5
	mov      r0, r4                   ; 02030C28 0400a0e1
	mov      r1, r7                   ; 02030C2C 0710a0e1
	blx      ip                       ; 02030C30 3cff2fe1
	ldrb     r0, [r5, #0x14]          ; 02030C34 1400d5e5
	tst      r0, #3                   ; 02030C38 030010e3
	beq      .loc_02030C48            ; 02030C3C 0100000a
	tst      r0, #0x40                ; 02030C40 400010e3
	bne      .loc_02030D84            ; 02030C44 4e00001a
.loc_02030C48:
	tst      r0, #0x2c                ; 02030C48 2c0010e3
	ldreq    r0, [r4, #0x82c]         ; 02030C4C 2c089405
	cmpeq    r0, #0                   ; 02030C50 00005003
	bne      .loc_02030D84            ; 02030C54 4a00001a
	ldrb     r0, [r5, #0x15]          ; 02030C58 1500d5e5
	tst      r0, #1                   ; 02030C5C 010010e3
	beq      .loc_02030C80            ; 02030C60 0600000a
	ldr      r0, [r4, #0x4c]          ; 02030C64 4c0094e5
	cmp      r0, #0                   ; 02030C68 000050e3
	ldrne    r0, [r4, #0x40]          ; 02030C6C 40009415
	cmpne    r0, #0                   ; 02030C70 00005013
	moveq    r3, #1                   ; 02030C74 0130a003
	movne    r3, #0                   ; 02030C78 0030a013
	b        .loc_02030C84            ; 02030C7C 000000ea
.loc_02030C80:
	mov      r3, #2                   ; 02030C80 0230a0e3
.loc_02030C84:
	add      r0, r6, #0x700           ; 02030C84 070c86e2
	ldrh     r0, [r0, #0xd0]          ; 02030C88 b00dd0e1
	mov      r2, #0                   ; 02030C8C 0020a0e3
	tst      r0, #0x80                ; 02030C90 800010e3
	beq      .loc_02030CB0            ; 02030C94 0500000a
	mov      r6, #1                   ; 02030C98 0160a0e3
	mov      r0, r4                   ; 02030C9C 0400a0e1
	mov      r1, r5                   ; 02030CA0 0510a0e1
	str      r6, [sp]                 ; 02030CA4 00608de5
.loc_02030CA8:
	bl       Timer_0202FB14           ; 02030CA8 99fbffeb
	b        .loc_02030D84            ; 02030CAC 340000ea
.loc_02030CB0:
	mov      r0, r4                   ; 02030CB0 0400a0e1
	mov      r1, r5                   ; 02030CB4 0510a0e1
	str      r2, [sp]                 ; 02030CB8 00208de5
	b        .loc_02030CA8            ; 02030CBC f9ffffea
.loc_02030CC0:
	ldrb     r0, [r5, #0x14]          ; 02030CC0 1400d5e5
	ldr      r3, [r4, #0x83c]         ; 02030CC4 3c3894e5
	ldr      r6, [r4, #0x838]         ; 02030CC8 386894e5
	tst      r0, #0x43                ; 02030CCC 430010e3
	mov      r0, r4                   ; 02030CD0 0400a0e1
	bne      .loc_02030CE4            ; 02030CD4 0200001a
	mov      r1, #2                   ; 02030CD8 0210a0e3
.loc_02030CDC:
	blx      r6                       ; 02030CDC 36ff2fe1
	b        .loc_02030D84            ; 02030CE0 270000ea
.loc_02030CE4:
	mov      r1, #1                   ; 02030CE4 0110a0e3
	b        .loc_02030CDC            ; 02030CE8 fbffffea
.loc_02030CEC:
	ldrb     r0, [r5, #0x14]          ; 02030CEC 1400d5e5
	tst      r0, #0x2c                ; 02030CF0 2c0010e3
	beq      .loc_02030D04            ; 02030CF4 0200000a
	mov      r0, r4                   ; 02030CF8 0400a0e1
	mov      r1, r5                   ; 02030CFC 0510a0e1
	bl       Sub_020300F0             ; 02030D00 fafcffeb
.loc_02030D04:
	ldr      r3, [r4, #0x83c]         ; 02030D04 3c3894e5
	ldr      r6, [r4, #0x838]         ; 02030D08 386894e5
	mov      r0, r4                   ; 02030D0C 0400a0e1
	mov      r2, r5                   ; 02030D10 0520a0e1
	mov      r1, #3                   ; 02030D14 0310a0e3
	b        .loc_02030CDC            ; 02030D18 efffffea
.loc_02030D1C:
	ldr      r1, [r4, #0x828]         ; 02030D1C 281894e5
	cmp      r1, #0                   ; 02030D20 000051e3
	beq      .loc_02030D2C            ; 02030D24 0000000a
	bl       Sub_02032448             ; 02030D28 c60500eb
.loc_02030D2C:
	ldr      r0, [r6, #4]             ; 02030D2C 040096e5
	bl       ArrayGetCount            ; 02030D30 ae0b00eb
	cmp      r0, #0                   ; 02030D34 000050e3
	beq      .loc_02030D48            ; 02030D38 0200000a
	ldr      r0, [r4, #0x10]          ; 02030D3C 100094e5
	cmp      r0, #0                   ; 02030D40 000050e3
	bne      .loc_02030D84            ; 02030D44 0e00001a
.loc_02030D48:
	ldr      r3, [r4, #0x83c]         ; 02030D48 3c3894e5
	ldr      r6, [r4, #0x838]         ; 02030D4C 386894e5
	mov      r0, r4                   ; 02030D50 0400a0e1
	mov      r1, #4                   ; 02030D54 0410a0e3
	mov      r2, #0                   ; 02030D58 0020a0e3
	b        .loc_02030CDC            ; 02030D5C deffffea
.loc_02030D60:
	ldr      r3, [r4, #0x83c]         ; 02030D60 3c3894e5
	ldr      r6, [r4, #0x838]         ; 02030D64 386894e5
	mov      r0, r4                   ; 02030D68 0400a0e1
	mov      r1, #5                   ; 02030D6C 0510a0e3
	mov      r2, r7                   ; 02030D70 0720a0e1
	b        .loc_02030CDC            ; 02030D74 d8ffffea
.loc_02030D78:
	ldr      r1, [r4, #0x6f0]         ; 02030D78 f01694e5
	mov      r0, r4                   ; 02030D7C 0400a0e1
	bl       Thunk_0202FAC4           ; 02030D80 4ffbffeb
.loc_02030D84:
	cmp      r5, #0                   ; 02030D84 000055e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02030D88 f880bd08
	ldr      r1, [r5]                 ; 02030D8C 001095e5
	ldr      r0, [r4, #0x830]         ; 02030D90 300894e5
	cmp      r1, r0                   ; 02030D94 000051e1
	addeq    r0, r4, #0x800           ; 02030D98 020b8402
	ldrheq   r1, [r5, #4]             ; 02030D9C b410d501
	ldrheq   r0, [r0, #0x34]          ; 02030DA0 b403d001
	cmpeq    r1, r0                   ; 02030DA4 00005101
	streq    r7, [r4, #0x830]         ; 02030DA8 30788405
	pop      {r3, r4, r5, r6, r7, pc} ; 02030DAC f880bde8


Sub_02030DB0::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02030DB0, 0xB0 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02030DB0 38402de9
	mov      r5, r2                   ; 02030DB4 0250a0e1
	mov      r4, r3                   ; 02030DB8 0340a0e1
	cmp      r1, #3                   ; 02030DBC 030051e3
	addls    pc, pc, r1, lsl #2       ; 02030DC0 01f18f90
	b        .loc_02030E30            ; 02030DC4 190000ea
.loc_02030DC8:
	b        .loc_02030DF0            ; 02030DC8 080000ea
.loc_02030DCC:
	b        .loc_02030DD8            ; 02030DCC 010000ea
.loc_02030DD0:
	b        .loc_02030E04            ; 02030DD0 0b0000ea
.loc_02030DD4:
	b        .loc_02030E18            ; 02030DD4 0f0000ea
.loc_02030DD8:
	ldr      r3, [r4, #0x83c]         ; 02030DD8 3c3894e5
	ldr      ip, [r4, #0x838]         ; 02030DDC 38c894e5
	mov      r0, r4                   ; 02030DE0 0400a0e1
	mov      r1, #2                   ; 02030DE4 0210a0e3
.loc_02030DE8:
	blx      ip                       ; 02030DE8 3cff2fe1
	b        .loc_02030E30            ; 02030DEC 0f0000ea
.loc_02030DF0:
	ldr      r3, [r4, #0x83c]         ; 02030DF0 3c3894e5
	ldr      ip, [r4, #0x838]         ; 02030DF4 38c894e5
	mov      r0, r4                   ; 02030DF8 0400a0e1
	mov      r1, #1                   ; 02030DFC 0110a0e3
	b        .loc_02030DE8            ; 02030E00 f8ffffea
.loc_02030E04:
	ldr      r3, [r4, #0x83c]         ; 02030E04 3c3894e5
	ldr      ip, [r4, #0x838]         ; 02030E08 38c894e5
	mov      r0, r4                   ; 02030E0C 0400a0e1
	mov      r1, #4                   ; 02030E10 0410a0e3
	b        .loc_02030DE8            ; 02030E14 f3ffffea
.loc_02030E18:
	ldr      r3, [r4, #0x83c]         ; 02030E18 3c3894e5
	ldr      r5, [r4, #0x838]         ; 02030E1C 385894e5
	mov      r0, r4                   ; 02030E20 0400a0e1
	mov      r1, #6                   ; 02030E24 0610a0e3
	blx      r5                       ; 02030E28 35ff2fe1
	pop      {r3, r4, r5, pc}         ; 02030E2C 3880bde8
.loc_02030E30:
	cmp      r5, #0                   ; 02030E30 000055e3
	popeq    {r3, r4, r5, pc}         ; 02030E34 3880bd08
	ldr      r1, [r5]                 ; 02030E38 001095e5
	ldr      r0, [r4, #0x830]         ; 02030E3C 300894e5
	cmp      r1, r0                   ; 02030E40 000051e1
	addeq    r0, r4, #0x800           ; 02030E44 020b8402
	ldrheq   r1, [r5, #4]             ; 02030E48 b410d501
	ldrheq   r0, [r0, #0x34]          ; 02030E4C b403d001
	cmpeq    r1, r0                   ; 02030E50 00005101
	moveq    r0, #0                   ; 02030E54 0000a003
	streq    r0, [r4, #0x830]         ; 02030E58 30088405
	pop      {r3, r4, r5, pc}         ; 02030E5C 3880bde8


Sub_02030E60::
; General logic (not yet identified)
; arm at 0x02030E60, 0xD0 bytes
; calls: Sub_02035FB4, Sub_02031B48, Sub_0202FA50
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02030E60 f0412de9
	sub      sp, sp, #0x10            ; 02030E64 10d04de2
	ldr      r4, [sp, #0x30]          ; 02030E68 30409de5
	mov      r8, r0                   ; 02030E6C 0080a0e1
	mov      r7, r1                   ; 02030E70 0170a0e1
	mov      r6, r2                   ; 02030E74 0260a0e1
	mov      r5, r3                   ; 02030E78 0350a0e1
	cmp      r4, #0                   ; 02030E7C 000054e3
	bne      .loc_02030E9C            ; 02030E80 0500001a
	ldr      r0, [pc, #0x98]          ; 02030E84 98009fe5
	ldr      r0, [r0]                 ; 02030E88 000090e5
	cmp      r0, #1                   ; 02030E8C 010050e3
	addne    sp, sp, #0x10            ; 02030E90 10d08d12
	movne    r0, #0                   ; 02030E94 0000a013
	popne    {r4, r5, r6, r7, r8, pc} ; 02030E98 f081bd18
.loc_02030E9C:
	mov      r0, #0x840               ; 02030E9C 210da0e3
	bl       Sub_02035FB4             ; 02030EA0 431400eb
	movs     r4, r0                   ; 02030EA4 0040b0e1
	addeq    sp, sp, #0x10            ; 02030EA8 10d08d02
	moveq    r0, #0                   ; 02030EAC 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02030EB0 f081bd08
	ldr      r1, [sp, #0x34]          ; 02030EB4 34109de5
	ldr      r0, [sp, #0x38]          ; 02030EB8 38009de5
	str      r1, [r4, #0x838]         ; 02030EBC 381884e5
	str      r0, [r4, #0x83c]         ; 02030EC0 3c0884e5
	mov      r0, #0                   ; 02030EC4 0000a0e3
	str      r0, [r4, #0x82c]         ; 02030EC8 2c0884e5
	ldr      r1, [sp, #0x30]          ; 02030ECC 30109de5
	str      r5, [sp]                 ; 02030ED0 00508de5
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 02030ED4 4c009fe5
	str      r1, [sp, #4]             ; 02030ED8 04108de5
	str      r0, [sp, #8]             ; 02030EDC 08008de5
	mov      r1, r8                   ; 02030EE0 0810a0e1
	mov      r2, r7                   ; 02030EE4 0720a0e1
	mov      r3, r6                   ; 02030EE8 0630a0e1
	add      r0, r4, #0x4c            ; 02030EEC 4c0084e2
	str      r4, [sp, #0xc]           ; 02030EF0 0c408de5
	bl       Sub_02031B48             ; 02030EF4 130300eb
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 02030EF8 2c009fe5
	ldr      r1, [sp, #0x28]          ; 02030EFC 28109de5
	str      r0, [sp]                 ; 02030F00 00008de5
	ldr      r2, [sp, #0x2c]          ; 02030F04 2c209de5
	ldr      r3, [sp, #0x30]          ; 02030F08 30309de5
	mov      r0, r4                   ; 02030F0C 0400a0e1
	str      r4, [sp, #4]             ; 02030F10 04408de5
	bl       Sub_0202FA50             ; 02030F14 cdfaffeb
	mov      r0, r4                   ; 02030F18 0400a0e1
	add      sp, sp, #0x10            ; 02030F1C 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02030F20 f081bde8
	.word    0x021642EC          ; 02030F24
	; func pointer -> Sub_02030BE0
	.word    0x02030BE0          ; 02030F28
	; func pointer -> Sub_02030DB0
	.word    0x02030DB0          ; 02030F2C


Sub_02030F30::
; General logic (not yet identified)
; arm at 0x02030F30, 0x24 bytes
; calls: Sub_020324A8, Sub_0202FAE8, Sub_02035FE4
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02030F30 10402de9
	mov      r4, r0                   ; 02030F34 0040a0e1
	add      r0, r4, #0x4c            ; 02030F38 4c0084e2
	bl       Sub_020324A8             ; 02030F3C 590500eb
	mov      r0, r4                   ; 02030F40 0400a0e1
	bl       Sub_0202FAE8             ; 02030F44 e7faffeb
	mov      r0, r4                   ; 02030F48 0400a0e1
	bl       Sub_02035FE4             ; 02030F4C 241400eb
	pop      {r4, pc}                 ; 02030F50 1080bde8


Sub_02030F54::
; Contains a loop
; arm at 0x02030F54, 0x128 bytes
; calls: Strlen, Sub_02004F4C, Sub_020300D4, Sub_02032160, Thunk_020358DC, Timer_02031178
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02030F54 f84f2de9
	sub      sp, sp, #0x108           ; 02030F58 42df4de2
	ldr      r8, [sp, #0x130]         ; 02030F5C 30819de5
	mov      sl, r0                   ; 02030F60 00a0a0e1
	str      r1, [sp, #4]             ; 02030F64 04108de5
	add      r4, sp, #8               ; 02030F68 08408de2
	mov      sb, r3                   ; 02030F6C 0390a0e1
	mov      r1, #0x40                ; 02030F70 4010a0e3
	mov      r0, #0                   ; 02030F74 0000a0e3
.loc_02030F78:
	strb     r0, [r4]                 ; 02030F78 0000c4e5
	strb     r0, [r4, #1]             ; 02030F7C 0100c4e5
	strb     r0, [r4, #2]             ; 02030F80 0200c4e5
	strb     r0, [r4, #3]             ; 02030F84 0300c4e5
	add      r4, r4, #4               ; 02030F88 044084e2
	subs     r1, r1, #1               ; 02030F8C 011051e2
	bne      .loc_02030F78            ; 02030F90 f8ffff1a
	mov      r5, #0                   ; 02030F94 0050a0e3
	mov      r6, r5                   ; 02030F98 0560a0e1
	str      r2, [sl, #0x828]         ; 02030F9C 28288ae5
	str      r5, [sl, #0x40]          ; 02030FA0 40508ae5
	cmp      r8, #0                   ; 02030FA4 000058e3
	ble      .loc_02031000            ; 02030FA8 140000da
	; ptr 0x0214FC10
	ldr      r4, [pc, #0xc0]          ; 02030FAC c0409fe5
	add      fp, sp, #8               ; 02030FB0 08b08de2
.loc_02030FB4:
	ldrb     r0, [sb, r6]             ; 02030FB4 0600d9e7
	ldr      r7, [r4, r0, lsl #2]     ; 02030FB8 007194e7
	mov      r0, r7                   ; 02030FBC 0700a0e1
	bl       Strlen                   ; 02030FC0 8cb6ffeb
	add      r0, r5, r0               ; 02030FC4 000085e0
	add      r0, r0, #1               ; 02030FC8 010080e2
	cmp      r0, #0x100               ; 02030FCC 010c50e3
	bge      .loc_02031000            ; 02030FD0 0a0000aa
	; ptr 0x0214C27C
	ldr      r1, [pc, #0x9c]          ; 02030FD4 9c109fe5
	mov      r2, r7                   ; 02030FD8 0720a0e1
	add      r0, fp, r5               ; 02030FDC 05008be0
	bl       Sub_02004F4C             ; 02030FE0 d94fffeb
	add      r5, r5, r0               ; 02030FE4 005085e0
	ldrb     r1, [sb, r6]             ; 02030FE8 0610d9e7
	mov      r0, sl                   ; 02030FEC 0a00a0e1
	bl       Sub_020300D4             ; 02030FF0 37fcffeb
	add      r6, r6, #1               ; 02030FF4 016086e2
	cmp      r6, r8                   ; 02030FF8 080056e1
	blt      .loc_02030FB4            ; 02030FFC ecffffba
.loc_02031000:
	ldr      r4, [sp, #0x13c]         ; 02031000 3c419de5
	ldr      r2, [sp, #0x134]         ; 02031004 34219de5
	ldr      r3, [sp, #0x138]         ; 02031008 38319de5
	add      r1, sp, #8               ; 0203100C 08108de2
	add      r0, sl, #0x4c            ; 02031010 4c008ae2
	str      r4, [sp]                 ; 02031014 00408de5
	bl       Sub_02032160             ; 02031018 500400eb
	cmp      r0, #0                   ; 0203101C 000050e3
	ldreq    r1, [sp, #4]             ; 02031020 04109d05
	cmpeq    r1, #0                   ; 02031024 00005103
	addne    sp, sp, #0x108           ; 02031028 42df8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203102C f88fbd18
	mov      r4, #0xa                 ; 02031030 0a40a0e3
	b        .loc_02031048            ; 02031034 030000ea
.loc_02031038:
	mov      r0, r4                   ; 02031038 0400a0e1
	bl       Thunk_020358DC           ; 0203103C 261200eb
	mov      r0, sl                   ; 02031040 0a00a0e1
	bl       Timer_02031178           ; 02031044 4b0000eb
.loc_02031048:
	ldr      r1, [sl, #0x4c]          ; 02031048 4c109ae5
	cmp      r1, #3                   ; 0203104C 030051e3
	beq      .loc_02031038            ; 02031050 f8ffff0a
	ldr      r1, [sl, #0x10]          ; 02031054 10109ae5
	cmp      r1, #0                   ; 02031058 000051e3
	addle    sp, sp, #0x108           ; 0203105C 42df8dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02031060 f88fbdd8
	cmp      r0, #0                   ; 02031064 000050e3
	beq      .loc_02031038            ; 02031068 f2ffff0a
	add      sp, sp, #0x108           ; 0203106C 42df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02031070 f88fbde8
	.word    0x0214FC10          ; 02031074
	.word    0x0214C27C          ; 02031078


Sub_0203107C::
; General logic (not yet identified)
; arm at 0x0203107C, 0x34 bytes
; calls: Sub_02030F54
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0203107C 08402de9
	sub      sp, sp, #0x10            ; 02031080 10d04de2
	ldr      lr, [sp, #0x18]          ; 02031084 18e09de5
	ldr      ip, [sp, #0x1c]          ; 02031088 1cc09de5
	str      lr, [sp]                 ; 0203108C 00e08de5
	str      ip, [sp, #4]             ; 02031090 04c08de5
	mov      lr, #0x80                ; 02031094 80e0a0e3
	ldr      ip, [sp, #0x20]          ; 02031098 20c09de5
	str      lr, [sp, #8]             ; 0203109C 08e08de5
	str      ip, [sp, #0xc]           ; 020310A0 0cc08de5
	bl       Sub_02030F54             ; 020310A4 aaffffeb
	add      sp, sp, #0x10            ; 020310A8 10d08de2
	pop      {r3, pc}                 ; 020310AC 0880bde8


Sub_020310B0::
; General logic (not yet identified)
; arm at 0x020310B0, 0x58 bytes
; calls: Sub_020354B4, Sub_02033788
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020310B0 78402de9
	sub      sp, sp, #4               ; 020310B4 04d04de2
	mov      r5, r0                   ; 020310B8 0050a0e1
	mov      r6, r2                   ; 020310BC 0260a0e1
	mov      r0, r1                   ; 020310C0 0100a0e1
	mov      r4, r3                   ; 020310C4 0340a0e1
	bl       Sub_020354B4             ; 020310C8 f91000eb
	asr      r3, r6, #8               ; 020310CC 4634a0e1
	lsl      r2, r6, #8               ; 020310D0 0624a0e1
	ldr      ip, [sp, #0x18]          ; 020310D4 18c09de5
	mov      r1, r0                   ; 020310D8 0010a0e1
	str      ip, [sp]                 ; 020310DC 00c08de5
	and      r3, r3, #0xff            ; 020310E0 ff3003e2
	and      r0, r2, #0xff00          ; 020310E4 ff0c02e2
	orr      r0, r3, r0               ; 020310E8 000083e1
	lsl      r2, r0, #0x10            ; 020310EC 0028a0e1
	mov      r3, r4                   ; 020310F0 0430a0e1
	add      r0, r5, #0x4c            ; 020310F4 4c0085e2
	lsr      r2, r2, #0x10            ; 020310F8 2228a0e1
	bl       Sub_02033788             ; 020310FC a10900eb
	add      sp, sp, #4               ; 02031100 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02031104 7880bde8


Sub_02031108::
; General logic (not yet identified)
; arm at 0x02031108, 0x48 bytes
; calls: Sub_020354B4, Sub_020338B4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02031108 70402de9
	mov      r5, r0                   ; 0203110C 0050a0e1
	mov      r6, r2                   ; 02031110 0260a0e1
	mov      r0, r1                   ; 02031114 0100a0e1
	mov      r4, r3                   ; 02031118 0340a0e1
	bl       Sub_020354B4             ; 0203111C e41000eb
	asr      r3, r6, #8               ; 02031120 4634a0e1
	lsl      r2, r6, #8               ; 02031124 0624a0e1
	mov      r1, r0                   ; 02031128 0010a0e1
	and      r3, r3, #0xff            ; 0203112C ff3003e2
	and      r0, r2, #0xff00          ; 02031130 ff0c02e2
	orr      r0, r3, r0               ; 02031134 000083e1
	lsl      r2, r0, #0x10            ; 02031138 0028a0e1
	mov      r3, r4                   ; 0203113C 0430a0e1
	add      r0, r5, #0x4c            ; 02031140 4c0085e2
	lsr      r2, r2, #0x10            ; 02031144 2228a0e1
	bl       Sub_020338B4             ; 02031148 d90900eb
	pop      {r4, r5, r6, pc}         ; 0203114C 7080bde8


Sub_02031150::
; General logic (not yet identified)
; arm at 0x02031150, 0x28 bytes
; calls: Sub_02031814, Sub_02031908
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02031150 10402de9
	mov      r4, r0                   ; 02031154 0040a0e1
	add      r0, r4, #0x4c            ; 02031158 4c0084e2
	bl       Sub_02031814             ; 0203115C ac0100eb
	mov      r1, r0                   ; 02031160 0010a0e1
	cmn      r1, #1                   ; 02031164 010071e3
	popeq    {r4, pc}                 ; 02031168 1080bd08
	add      r0, r4, #0x4c            ; 0203116C 4c0084e2
	bl       Sub_02031908             ; 02031170 e40100eb
	pop      {r4, pc}                 ; 02031174 1080bde8


Timer_02031178::
; General logic (not yet identified)
; arm at 0x02031178, 0x18 bytes, class: timer
; calls: Timer_02030074, Sub_02033A90
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02031178 10402de9
	mov      r4, r0                   ; 0203117C 0040a0e1
	bl       Timer_02030074           ; 02031180 bbfbffeb
	add      r0, r4, #0x4c            ; 02031184 4c0084e2
	bl       Sub_02033A90             ; 02031188 400a00eb
	pop      {r4, pc}                 ; 0203118C 1080bde8


Sub_02031190::
; General logic (not yet identified)
; arm at 0x02031190, 0x1C bytes
; calls: Sub_02032448, Sub_0202FACC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02031190 10402de9
	mov      r4, r0                   ; 02031194 0040a0e1
	add      r0, r4, #0x4c            ; 02031198 4c0084e2
	bl       Sub_02032448             ; 0203119C a90400eb
	mov      r0, r4                   ; 020311A0 0400a0e1
	bl       Sub_0202FACC             ; 020311A4 48faffeb
	pop      {r4, pc}                 ; 020311A8 1080bde8


Sub_020311AC::
; General logic (not yet identified)
; arm at 0x020311AC, 0x18 bytes
; calls: Sub_02031190, Sub_020319D0
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 020311AC 10402de9
	mov      r4, r0                   ; 020311B0 0040a0e1
	bl       Sub_02031190             ; 020311B4 f5ffffeb
	add      r0, r4, #0x4c            ; 020311B8 4c0084e2
	bl       Sub_020319D0             ; 020311BC 030200eb
	pop      {r4, pc}                 ; 020311C0 1080bde8


Sub_020311C4::
; Leaf function (calls nothing)
; arm at 0x020311C4, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r0, #0x10]          ; 020311C4 101090e5
	cmp      r1, #0                   ; 020311C8 000051e3
	movgt    r0, #2                   ; 020311CC 0200a0c3
	bxgt     lr                       ; 020311D0 1eff2fc1
	ldr      r0, [r0, #0x4c]          ; 020311D4 4c0090e5
	cmp      r0, #3                   ; 020311D8 030050e3
	cmpne    r0, #0                   ; 020311DC 00005013
	moveq    r0, #1                   ; 020311E0 0100a003
	bxeq     lr                       ; 020311E4 1eff2f01
	cmp      r0, #1                   ; 020311E8 010050e3
	moveq    r0, #0                   ; 020311EC 0000a003
	movne    r0, #3                   ; 020311F0 0300a013
	bx       lr                       ; 020311F4 1eff2fe1


Thunk_020311F8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020311F8, 0x10 bytes
; called from 4 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020311F8 04c09fe5
	add      r0, r0, #0x4c            ; 020311FC 4c0080e2
	bx       ip                       ; 02031200 1cff2fe1
	; func pointer -> Sub_02031964
	.word    0x02031964          ; 02031204


Thunk_02031208::
; Thunk/veneer: forwards control to another routine
; arm at 0x02031208, 0x10 bytes
; called from 3 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02031208 04c09fe5
	add      r0, r0, #0x4c            ; 0203120C 4c0080e2
	bx       ip                       ; 02031210 1cff2fe1
	; func pointer -> Thunk_02031954
	.word    0x02031954          ; 02031214


Sub_02031218::
; Contains a loop
; arm at 0x02031218, 0x60 bytes
; calls: Sub_0201EA14, Sub_020316AC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02031218 f8402de9
	sub      sp, sp, #0x200           ; 0203121C 02dc4de2
	add      r5, sp, #0xfc            ; 02031220 fc508de2
	mov      r7, r0                   ; 02031224 0070a0e1
	mov      r6, r1                   ; 02031228 0160a0e1
	mov      r0, r5                   ; 0203122C 0500a0e1
	mov      r1, r2                   ; 02031230 0210a0e1
	str      r3, [sp, #0x1fc]         ; 02031234 fc318de5
	bl       Sub_0201EA14             ; 02031238 f5b5ffeb
	sub      r4, sp, #8               ; 0203123C 08404de2
	mov      lr, r4                   ; 02031240 04e0a0e1
	mov      ip, #0x10                ; 02031244 10c0a0e3
.loc_02031248:
	ldm      r5!, {r0, r1, r2, r3}    ; 02031248 0f00b5e8
	stm      lr!, {r0, r1, r2, r3}    ; 0203124C 0f00aee8
	subs     ip, ip, #1               ; 02031250 01c05ce2
	bne      .loc_02031248            ; 02031254 fbffff1a
	ldr      r0, [r5]                 ; 02031258 000095e5
	mov      r1, r6                   ; 0203125C 0610a0e1
	str      r0, [lr]                 ; 02031260 00008ee5
	add      r0, r7, #0x4c            ; 02031264 4c0087e2
	ldm      r4, {r2, r3}             ; 02031268 0c0094e8
	bl       Sub_020316AC             ; 0203126C 0e0100eb
	add      sp, sp, #0x200           ; 02031270 02dc8de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02031274 f880bde8


Thunk_02031278::
; Thunk/veneer: forwards control to another routine
; arm at 0x02031278, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #0x6f0]         ; 02031278 f00690e5
	bx       lr                       ; 0203127C 1eff2fe1


Sub_02031280::
; General logic (not yet identified)
; arm at 0x02031280, 0x1A8 bytes
; calls: Sub_0203030C, Sub_020303A4, Sub_02022EC0, DoubleToFloat, FloatGt, FloatLt, Sub_020302AC, Sub_0201EB5C ...
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02031280 f8432de9
	ldr      r6, [pc, #0x194]         ; 02031284 94619fe5
	mov      r4, r1                   ; 02031288 0140a0e1
	ldr      r2, [r6, #4]             ; 0203128C 042096e5
	ldr      r1, [r2, #0x69c]         ; 02031290 9c1692e5
	add      r5, r2, #0x19c           ; 02031294 675f82e2
	cmp      r1, #3                   ; 02031298 030051e3
	addls    pc, pc, r1, lsl #2       ; 0203129C 01f18f90
	b        .loc_02031400            ; 020312A0 560000ea
.loc_020312A4:
	b        .loc_020312B4            ; 020312A4 020000ea
.loc_020312A8:
	b        .loc_020312E0            ; 020312A8 0c0000ea
.loc_020312AC:
	b        .loc_02031398            ; 020312AC 390000ea
.loc_020312B0:
	b        .loc_020313CC            ; 020312B0 450000ea
.loc_020312B4:
	mov      r7, #0                   ; 020312B4 0070a0e3
	mov      r2, r7                   ; 020312B8 0720a0e1
	add      r1, r5, #0x400           ; 020312BC 011b85e2
	bl       Sub_0203030C             ; 020312C0 11fcffeb
	mov      r6, r0                   ; 020312C4 0060a0e1
	mov      r0, r4                   ; 020312C8 0400a0e1
	mov      r2, r7                   ; 020312CC 0720a0e1
	add      r1, r5, #0x400           ; 020312D0 011b85e2
	bl       Sub_0203030C             ; 020312D4 0cfcffeb
	sub      r0, r6, r0               ; 020312D8 000046e0
	b        .loc_02031408            ; 020312DC 490000ea
.loc_020312E0:
	mov      r8, #0                   ; 020312E0 0080a0e3
	mov      r2, r8                   ; 020312E4 0820a0e1
	mov      r3, r8                   ; 020312E8 0830a0e1
	add      r1, r5, #0x400           ; 020312EC 011b85e2
	bl       Sub_020303A4             ; 020312F0 2bfcffeb
	mov      r7, r0                   ; 020312F4 0070a0e1
	mov      sb, r1                   ; 020312F8 0190a0e1
	mov      r0, r4                   ; 020312FC 0400a0e1
	mov      r2, r8                   ; 02031300 0820a0e1
	mov      r3, r8                   ; 02031304 0830a0e1
	add      r1, r5, #0x400           ; 02031308 011b85e2
	bl       Sub_020303A4             ; 0203130C 24fcffeb
	mov      r2, r0                   ; 02031310 0020a0e1
	mov      r3, r1                   ; 02031314 0130a0e1
	mov      r0, r7                   ; 02031318 0700a0e1
	mov      r1, sb                   ; 0203131C 0910a0e1
	bl       Sub_02022EC0             ; 02031320 e6c6ffeb
	ldr      r2, [r6, #4]             ; 02031324 042096e5
	mov      r4, r0                   ; 02031328 0040a0e1
	ldr      r0, [r2, #0x6a0]         ; 0203132C a00692e5
	mov      r6, r1                   ; 02031330 0160a0e1
	cmp      r0, #0                   ; 02031334 000050e3
	bne      .loc_02031358            ; 02031338 0600001a
	mov      r0, r8                   ; 0203133C 0800a0e1
	mov      r1, r8                   ; 02031340 0810a0e1
	mov      r2, r4                   ; 02031344 0420a0e1
	mov      r3, r6                   ; 02031348 0630a0e1
	bl       Sub_02022EC0             ; 0203134C dbc6ffeb
	mov      r4, r0                   ; 02031350 0040a0e1
	mov      r6, r1                   ; 02031354 0160a0e1
.loc_02031358:
	mov      r0, r4                   ; 02031358 0400a0e1
	mov      r1, r6                   ; 0203135C 0610a0e1
	bl       DoubleToFloat            ; 02031360 9cc8ffeb
	mov      r5, #0                   ; 02031364 0050a0e3
	mov      r1, r5                   ; 02031368 0510a0e1
	bl       FloatGt                  ; 0203136C ccc9ffeb
	movhi    r0, #1                   ; 02031370 0100a083
	pophi    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02031374 f883bd88
	mov      r0, r4                   ; 02031378 0400a0e1
	mov      r1, r6                   ; 0203137C 0610a0e1
	bl       DoubleToFloat            ; 02031380 94c8ffeb
	mov      r1, r5                   ; 02031384 0510a0e1
	bl       FloatLt                  ; 02031388 f6c9ffeb
	movlo    r5, #1                   ; 0203138C 0150a033
	rsb      r0, r5, #0               ; 02031390 000065e2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02031394 f883bde8
.loc_02031398:
	; ptr 0x0214C294
	ldr      r7, [pc, #0x84]          ; 02031398 84709fe5
	add      r1, r5, #0x400           ; 0203139C 011b85e2
	mov      r2, r7                   ; 020313A0 0720a0e1
	bl       Sub_020302AC             ; 020313A4 c0fbffeb
	mov      r6, r0                   ; 020313A8 0060a0e1
	mov      r0, r4                   ; 020313AC 0400a0e1
	mov      r2, r7                   ; 020313B0 0720a0e1
	add      r1, r5, #0x400           ; 020313B4 011b85e2
	bl       Sub_020302AC             ; 020313B8 bbfbffeb
	mov      r1, r0                   ; 020313BC 0010a0e1
	mov      r0, r6                   ; 020313C0 0600a0e1
	bl       Sub_0201EB5C             ; 020313C4 e4b5ffeb
	b        .loc_02031408            ; 020313C8 0e0000ea
.loc_020313CC:
	; ptr 0x0214C294
	ldr      r7, [pc, #0x50]          ; 020313CC 50709fe5
	add      r1, r5, #0x400           ; 020313D0 011b85e2
	mov      r2, r7                   ; 020313D4 0720a0e1
	bl       Sub_020302AC             ; 020313D8 b3fbffeb
	mov      r6, r0                   ; 020313DC 0060a0e1
	mov      r0, r4                   ; 020313E0 0400a0e1
	mov      r2, r7                   ; 020313E4 0720a0e1
	add      r1, r5, #0x400           ; 020313E8 011b85e2
	bl       Sub_020302AC             ; 020313EC aefbffeb
	mov      r1, r0                   ; 020313F0 0010a0e1
	mov      r0, r6                   ; 020313F4 0600a0e1
	bl       Thunk_02022B84           ; 020313F8 e1c5ffeb
	b        .loc_02031408            ; 020313FC 010000ea
.loc_02031400:
	mov      r0, #0                   ; 02031400 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02031404 f883bde8
.loc_02031408:
	ldr      r1, [pc, #0x10]          ; 02031408 10109fe5
	ldr      r1, [r1, #4]             ; 0203140C 041091e5
	ldr      r1, [r1, #0x6a0]         ; 02031410 a01691e5
	cmp      r1, #0                   ; 02031414 000051e3
	rsbeq    r0, r0, #0               ; 02031418 00006002
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203141C f883bde8
	.word    0x021641E4          ; 02031420
	.word    0x0214C294          ; 02031424


Sub_02031428::
; General logic (not yet identified)
; arm at 0x02031428, 0x70 bytes
; calls: Sub_0203030C, Sub_02031280
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02031428 f8432de9
	ldr      r5, [pc, #0x60]          ; 0203142C 60509fe5
	ldr      r8, [r0]                 ; 02031430 008090e5
	ldr      r0, [r5, #4]             ; 02031434 040095e5
	mov      r7, #0                   ; 02031438 0070a0e3
	add      r4, r0, #0x98            ; 0203143C 984080e2
	ldr      sb, [r1]                 ; 02031440 009091e5
	mov      r0, r8                   ; 02031444 0800a0e1
	mov      r2, r7                   ; 02031448 0720a0e1
	add      r1, r4, #0x400           ; 0203144C 011b84e2
	bl       Sub_0203030C             ; 02031450 adfbffeb
	mov      r6, r0                   ; 02031454 0060a0e1
	mov      r0, sb                   ; 02031458 0900a0e1
	mov      r2, r7                   ; 0203145C 0720a0e1
	add      r1, r4, #0x400           ; 02031460 011b84e2
	bl       Sub_0203030C             ; 02031464 a8fbffeb
	subs     r0, r6, r0               ; 02031468 000056e0
	bne      .loc_02031480            ; 0203146C 0300001a
	mov      r0, r8                   ; 02031470 0800a0e1
	mov      r1, sb                   ; 02031474 0910a0e1
	bl       Sub_02031280             ; 02031478 80ffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203147C f883bde8
.loc_02031480:
	ldr      r1, [r5, #4]             ; 02031480 041095e5
	ldr      r1, [r1, #0x6a0]         ; 02031484 a01691e5
	cmp      r1, #0                   ; 02031488 000051e3
	rsbeq    r0, r0, #0               ; 0203148C 00006002
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02031490 f883bde8
	.word    0x021641E4          ; 02031494


Sub_02031498::
; General logic (not yet identified)
; arm at 0x02031498, 0x114 bytes
; calls: Sub_020303A4, Sub_02022EC0, DoubleToFloat, FloatGt, FloatLt, Sub_02031280
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02031498 f8432de9
	ldr      r2, [pc, #0x104]         ; 0203149C 04219fe5
	ldr      r7, [r0]                 ; 020314A0 007090e5
	ldr      r2, [r2, #4]             ; 020314A4 042092e5
	mov      r6, #0                   ; 020314A8 0060a0e3
	add      r4, r2, #0x98            ; 020314AC 984082e2
	ldr      r8, [r1]                 ; 020314B0 008091e5
	mov      r0, r7                   ; 020314B4 0700a0e1
	mov      r2, r6                   ; 020314B8 0620a0e1
	mov      r3, r6                   ; 020314BC 0630a0e1
	add      r1, r4, #0x400           ; 020314C0 011b84e2
	bl       Sub_020303A4             ; 020314C4 b6fbffeb
	mov      r5, r0                   ; 020314C8 0050a0e1
	mov      sb, r1                   ; 020314CC 0190a0e1
	mov      r0, r8                   ; 020314D0 0800a0e1
	mov      r2, r6                   ; 020314D4 0620a0e1
	add      r1, r4, #0x400           ; 020314D8 011b84e2
	mov      r3, r6                   ; 020314DC 0630a0e1
	bl       Sub_020303A4             ; 020314E0 affbffeb
	mov      r2, r0                   ; 020314E4 0020a0e1
	mov      r3, r1                   ; 020314E8 0130a0e1
	mov      r0, r5                   ; 020314EC 0500a0e1
	mov      r1, sb                   ; 020314F0 0910a0e1
	bl       Sub_02022EC0             ; 020314F4 71c6ffeb
	mov      r4, r0                   ; 020314F8 0040a0e1
	mov      r5, r1                   ; 020314FC 0150a0e1
	bl       DoubleToFloat            ; 02031500 34c8ffeb
	mov      r1, r6                   ; 02031504 0610a0e1
	bl       FloatGt                  ; 02031508 65c9ffeb
	bhi      .loc_02031538            ; 0203150C 0900008a
	mov      r0, r4                   ; 02031510 0400a0e1
	mov      r1, r5                   ; 02031514 0510a0e1
	bl       DoubleToFloat            ; 02031518 2ec8ffeb
	mov      r1, r6                   ; 0203151C 0610a0e1
	bl       FloatLt                  ; 02031520 90c9ffeb
	blo      .loc_02031538            ; 02031524 0300003a
	mov      r0, r7                   ; 02031528 0700a0e1
	mov      r1, r8                   ; 0203152C 0810a0e1
	bl       Sub_02031280             ; 02031530 52ffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02031534 f883bde8
.loc_02031538:
	ldr      r0, [pc, #0x68]          ; 02031538 68009fe5
	ldr      r0, [r0, #4]             ; 0203153C 040090e5
	ldr      r0, [r0, #0x6a0]         ; 02031540 a00690e5
	cmp      r0, #0                   ; 02031544 000050e3
	bne      .loc_02031568            ; 02031548 0600001a
	mov      r0, #0                   ; 0203154C 0000a0e3
	mov      r1, r0                   ; 02031550 0010a0e1
	mov      r2, r4                   ; 02031554 0420a0e1
	mov      r3, r5                   ; 02031558 0530a0e1
	bl       Sub_02022EC0             ; 0203155C 57c6ffeb
	mov      r4, r0                   ; 02031560 0040a0e1
	mov      r5, r1                   ; 02031564 0150a0e1
.loc_02031568:
	mov      r0, r4                   ; 02031568 0400a0e1
	mov      r1, r5                   ; 0203156C 0510a0e1
	bl       DoubleToFloat            ; 02031570 18c8ffeb
	mov      r6, #0                   ; 02031574 0060a0e3
	mov      r1, r6                   ; 02031578 0610a0e1
	bl       FloatGt                  ; 0203157C 48c9ffeb
	movhi    r0, #1                   ; 02031580 0100a083
	pophi    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02031584 f883bd88
	mov      r0, r4                   ; 02031588 0400a0e1
	mov      r1, r5                   ; 0203158C 0510a0e1
	bl       DoubleToFloat            ; 02031590 10c8ffeb
	mov      r1, r6                   ; 02031594 0610a0e1
	bl       FloatLt                  ; 02031598 72c9ffeb
	movlo    r6, #1                   ; 0203159C 0160a033
	rsb      r0, r6, #0               ; 020315A0 000066e2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020315A4 f883bde8
	.word    0x021641E4          ; 020315A8


Sub_020315AC::
; General logic (not yet identified)
; arm at 0x020315AC, 0x80 bytes
; calls: Sub_020302AC, Sub_0201EB5C, Sub_02031280
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020315AC f8432de9
	ldr      r5, [pc, #0x6c]          ; 020315B0 6c509fe5
	ldr      r8, [r0]                 ; 020315B4 008090e5
	ldr      r0, [r5, #4]             ; 020315B8 040095e5
	; ptr 0x0214C294
	ldr      r7, [pc, #0x64]          ; 020315BC 64709fe5
	add      r4, r0, #0x98            ; 020315C0 984080e2
	ldr      sb, [r1]                 ; 020315C4 009091e5
	mov      r0, r8                   ; 020315C8 0800a0e1
	mov      r2, r7                   ; 020315CC 0720a0e1
	add      r1, r4, #0x400           ; 020315D0 011b84e2
	bl       Sub_020302AC             ; 020315D4 34fbffeb
	mov      r6, r0                   ; 020315D8 0060a0e1
	mov      r0, sb                   ; 020315DC 0900a0e1
	mov      r2, r7                   ; 020315E0 0720a0e1
	add      r1, r4, #0x400           ; 020315E4 011b84e2
	bl       Sub_020302AC             ; 020315E8 2ffbffeb
	mov      r1, r0                   ; 020315EC 0010a0e1
	mov      r0, r6                   ; 020315F0 0600a0e1
	bl       Sub_0201EB5C             ; 020315F4 58b5ffeb
	cmp      r0, #0                   ; 020315F8 000050e3
	bne      .loc_02031610            ; 020315FC 0300001a
	mov      r0, r8                   ; 02031600 0800a0e1
	mov      r1, sb                   ; 02031604 0910a0e1
	bl       Sub_02031280             ; 02031608 1cffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203160C f883bde8
.loc_02031610:
	ldr      r1, [r5, #4]             ; 02031610 041095e5
	ldr      r1, [r1, #0x6a0]         ; 02031614 a01691e5
	cmp      r1, #0                   ; 02031618 000051e3
	rsbeq    r0, r0, #0               ; 0203161C 00006002
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02031620 f883bde8
	.word    0x021641E4          ; 02031624
	.word    0x0214C294          ; 02031628


Sub_0203162C::
; General logic (not yet identified)
; arm at 0x0203162C, 0x80 bytes
; calls: Sub_020302AC, Thunk_02022B84, Sub_02031280
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0203162C f8432de9
	ldr      r5, [pc, #0x6c]          ; 02031630 6c509fe5
	ldr      r8, [r0]                 ; 02031634 008090e5
	ldr      r0, [r5, #4]             ; 02031638 040095e5
	; ptr 0x0214C294
	ldr      r7, [pc, #0x64]          ; 0203163C 64709fe5
	add      r4, r0, #0x98            ; 02031640 984080e2
	ldr      sb, [r1]                 ; 02031644 009091e5
	mov      r0, r8                   ; 02031648 0800a0e1
	mov      r2, r7                   ; 0203164C 0720a0e1
	add      r1, r4, #0x400           ; 02031650 011b84e2
	bl       Sub_020302AC             ; 02031654 14fbffeb
	mov      r6, r0                   ; 02031658 0060a0e1
	mov      r0, sb                   ; 0203165C 0900a0e1
	mov      r2, r7                   ; 02031660 0720a0e1
	add      r1, r4, #0x400           ; 02031664 011b84e2
	bl       Sub_020302AC             ; 02031668 0ffbffeb
	mov      r1, r0                   ; 0203166C 0010a0e1
	mov      r0, r6                   ; 02031670 0600a0e1
	bl       Thunk_02022B84           ; 02031674 42c5ffeb
	cmp      r0, #0                   ; 02031678 000050e3
	bne      .loc_02031690            ; 0203167C 0300001a
	mov      r0, r8                   ; 02031680 0800a0e1
	mov      r1, sb                   ; 02031684 0910a0e1
	bl       Sub_02031280             ; 02031688 fcfeffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203168C f883bde8
.loc_02031690:
	ldr      r1, [r5, #4]             ; 02031690 041095e5
	ldr      r1, [r1, #0x6a0]         ; 02031694 a01691e5
	cmp      r1, #0                   ; 02031698 000051e3
	rsbeq    r0, r0, #0               ; 0203169C 00006002
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020316A0 f883bde8
	.word    0x021641E4          ; 020316A4
	.word    0x0214C294          ; 020316A8


Sub_020316AC::
; General logic (not yet identified)
; arm at 0x020316AC, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020316AC 0f002de9


Sub_020316B0::
; Contains a loop
; arm at 0x020316B0, 0x128 bytes
; calls: Strlen, Sub_0201EB5C, Sub_02033DB8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020316B0 f8402de9
	ldr      r2, [sp, #0x120]         ; 020316B4 20219de5
	mov      r6, r0                   ; 020316B8 0060a0e1
	mov      r5, r1                   ; 020316BC 0150a0e1
	cmp      r2, #3                   ; 020316C0 030052e3
	addls    pc, pc, r2, lsl #2       ; 020316C4 02f18f90
	b        .loc_020316F8            ; 020316C8 0a0000ea
.loc_020316CC:
	b        .loc_020316DC            ; 020316CC 020000ea
.loc_020316D0:
	b        .loc_020316E4            ; 020316D0 030000ea
.loc_020316D4:
	b        .loc_020316EC            ; 020316D4 040000ea
.loc_020316D8:
	b        .loc_020316F4            ; 020316D8 050000ea
.loc_020316DC:
	; func pointer
	ldr      r4, [pc, #0xe0]          ; 020316DC e0409fe5
	b        .loc_020316FC            ; 020316E0 050000ea
.loc_020316E4:
	; func pointer
	ldr      r4, [pc, #0xdc]          ; 020316E4 dc409fe5
	b        .loc_020316FC            ; 020316E8 030000ea
.loc_020316EC:
	; func pointer
	ldr      r4, [pc, #0xd8]          ; 020316EC d8409fe5
	b        .loc_020316FC            ; 020316F0 010000ea
.loc_020316F4:
	b        .loc_020316F8            ; 020316F4 ffffffea
.loc_020316F8:
	; func pointer
	ldr      r4, [pc, #0xd0]          ; 020316F8 d0409fe5
.loc_020316FC:
	add      r0, r6, #0x19c           ; 020316FC 670f86e2
	add      r0, r0, #0x400           ; 02031700 010b80e2
	bl       Strlen                   ; 02031704 bbb4ffeb
	cmp      r0, #0                   ; 02031708 000050e3
	bne      .loc_02031734            ; 0203170C 0800001a
	add      r0, r6, #0x19c           ; 02031710 670f86e2
	add      lr, sp, #0x20            ; 02031714 20e08de2
	add      ip, r0, #0x400           ; 02031718 01cb80e2
	mov      r7, #0x10                ; 0203171C 1070a0e3
.loc_02031720:
	ldm      lr!, {r0, r1, r2, r3}    ; 02031720 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 02031724 0f00ace8
	subs     r7, r7, #1               ; 02031728 017057e2
	bne      .loc_02031720            ; 0203172C fbffff1a
	b        .loc_02031770            ; 02031730 0e0000ea
.loc_02031734:
	add      r1, r6, #0x98            ; 02031734 981086e2
	add      r0, sp, #0x20            ; 02031738 20008de2
	add      r1, r1, #0x400           ; 0203173C 011b81e2
	bl       Sub_0201EB5C             ; 02031740 05b5ffeb
	cmp      r0, #0                   ; 02031744 000050e3
	beq      .loc_02031778            ; 02031748 0a00000a
	add      r0, r6, #0x98            ; 0203174C 980086e2
	add      r1, r6, #0x19c           ; 02031750 671f86e2
	add      lr, r0, #0x400           ; 02031754 01eb80e2
	add      ip, r1, #0x400           ; 02031758 01cb81e2
	mov      r7, #0x10                ; 0203175C 1070a0e3
.loc_02031760:
	ldm      lr!, {r0, r1, r2, r3}    ; 02031760 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 02031764 0f00ace8
	subs     r7, r7, #1               ; 02031768 017057e2
	bne      .loc_02031760            ; 0203176C fbffff1a
.loc_02031770:
	ldr      r0, [lr]                 ; 02031770 00009ee5
	str      r0, [ip]                 ; 02031774 00008ce5
.loc_02031778:
	add      r0, r6, #0x98            ; 02031778 980086e2
	add      r7, sp, #0x20            ; 0203177C 20708de2
	add      lr, r0, #0x400           ; 02031780 01eb80e2
	mov      ip, #0x10                ; 02031784 10c0a0e3
.loc_02031788:
	ldm      r7!, {r0, r1, r2, r3}    ; 02031788 0f00b7e8
	stm      lr!, {r0, r1, r2, r3}    ; 0203178C 0f00aee8
	subs     ip, ip, #1               ; 02031790 01c05ce2
	bne      .loc_02031788            ; 02031794 fbffff1a
	ldr      r1, [r7]                 ; 02031798 001097e5
	ldr      r0, [pc, #0x30]          ; 0203179C 30009fe5
	str      r1, [lr]                 ; 020317A0 00108ee5
	str      r5, [r6, #0x6a0]         ; 020317A4 a05686e5
	str      r6, [r0, #4]             ; 020317A8 046080e5
	ldr      r0, [r6, #4]             ; 020317AC 040096e5
	mov      r1, r4                   ; 020317B0 0410a0e1
	bl       Sub_02033DB8             ; 020317B4 7f0900eb
	pop      {r3, r4, r5, r6, r7, lr} ; 020317B8 f840bde8
	add      sp, sp, #0x10            ; 020317BC 10d08de2
	bx       lr                       ; 020317C0 1eff2fe1
	; func pointer -> Sub_02031428
	.word    0x02031428          ; 020317C4
	; func pointer -> Sub_02031498
	.word    0x02031498          ; 020317C8
	; func pointer -> Sub_020315AC
	.word    0x020315AC          ; 020317CC
	; func pointer -> Sub_0203162C
	.word    0x0203162C          ; 020317D0
	.word    0x021641E4          ; 020317D4


Sub_020317D8::
; General logic (not yet identified)
; arm at 0x020317D8, 0x4 bytes
; called from 3 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020317D8 0f002de9


Sub_020317DC::
; General logic (not yet identified)
; arm at 0x020317DC, 0x38 bytes
; calls: Sub_02033C24
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020317DC 10402de9
	mov      r4, r0                   ; 020317E0 0040a0e1
	ldr      r0, [r4, #4]             ; 020317E4 040094e5
	add      r1, sp, #0xc             ; 020317E8 0c108de2
	bl       Sub_02033C24             ; 020317EC 0c0900eb
	ldr      r2, [sp, #0xc]           ; 020317F0 0c209de5
	ldr      r3, [r4, #0x494]         ; 020317F4 943494e5
	ldr      ip, [r4, #0x488]         ; 020317F8 88c494e5
	mov      r0, r4                   ; 020317FC 0400a0e1
	mov      r1, #0                   ; 02031800 0010a0e3
	blx      ip                       ; 02031804 3cff2fe1
	pop      {r4, lr}                 ; 02031808 1040bde8
	add      sp, sp, #0x10            ; 0203180C 10d08de2
	bx       lr                       ; 02031810 1eff2fe1


Sub_02031814::
; Contains a loop
; arm at 0x02031814, 0x54 bytes
; calls: ArrayGetCount, ArrayGetElement
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02031814 f8402de9
	mov      r7, r0                   ; 02031818 0070a0e1
	ldr      r0, [r7, #4]             ; 0203181C 040097e5
	mov      r6, r1                   ; 02031820 0160a0e1
	bl       ArrayGetCount            ; 02031824 f10800eb
	mov      r4, r0                   ; 02031828 0040a0e1
	cmp      r4, #0                   ; 0203182C 000054e3
	mov      r5, #0                   ; 02031830 0050a0e3
	ble      .loc_02031860            ; 02031834 090000da
.loc_02031838:
	ldr      r0, [r7, #4]             ; 02031838 040097e5
	mov      r1, r5                   ; 0203183C 0510a0e1
	bl       ArrayGetElement          ; 02031840 ec0800eb
	ldr      r0, [r0]                 ; 02031844 000090e5
	cmp      r6, r0                   ; 02031848 000056e1
	moveq    r0, r5                   ; 0203184C 0500a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 02031850 f880bd08
	add      r5, r5, #1               ; 02031854 015085e2
	cmp      r5, r4                   ; 02031858 040055e1
	blt      .loc_02031838            ; 0203185C f5ffffba
.loc_02031860:
	mvn      r0, #0                   ; 02031860 0000e0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02031864 f880bde8


Sub_02031868::
; Contains a loop
; arm at 0x02031868, 0x70 bytes
; calls: ArrayGetCount, ArrayGetElement, Thunk_020303D8, Thunk_02030404
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02031868 f8432de9
	mov      sb, r0                   ; 0203186C 0090a0e1
	ldr      r0, [sb, #4]             ; 02031870 040099e5
	mov      r8, r1                   ; 02031874 0180a0e1
	mov      r7, r2                   ; 02031878 0270a0e1
	bl       ArrayGetCount            ; 0203187C db0800eb
	mov      r4, r0                   ; 02031880 0040a0e1
	cmp      r4, #0                   ; 02031884 000054e3
	mov      r6, #0                   ; 02031888 0060a0e3
	ble      .loc_020318D0            ; 0203188C 0f0000da
.loc_02031890:
	ldr      r0, [sb, #4]             ; 02031890 040099e5
	mov      r1, r6                   ; 02031894 0610a0e1
	bl       ArrayGetElement          ; 02031898 d60800eb
	ldr      r5, [r0]                 ; 0203189C 005090e5
	mov      r0, r5                   ; 020318A0 0500a0e1
	bl       Thunk_020303D8           ; 020318A4 cbfaffeb
	cmp      r8, r0                   ; 020318A8 000058e1
	bne      .loc_020318C4            ; 020318AC 0400001a
	mov      r0, r5                   ; 020318B0 0500a0e1
	bl       Thunk_02030404           ; 020318B4 d2faffeb
	cmp      r7, r0                   ; 020318B8 000057e1
	moveq    r0, r6                   ; 020318BC 0600a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020318C0 f883bd08
.loc_020318C4:
	add      r6, r6, #1               ; 020318C4 016086e2
	cmp      r6, r4                   ; 020318C8 040056e1
	blt      .loc_02031890            ; 020318CC efffffba
.loc_020318D0:
	mvn      r0, #0                   ; 020318D0 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020318D4 f883bde8


Sub_020318D8::
; General logic (not yet identified)
; arm at 0x020318D8, 0x30 bytes
; calls: Thunk_02030450
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020318D8 38402de9
	mov      r5, r0                   ; 020318DC 0050a0e1
	mov      r4, r1                   ; 020318E0 0140a0e1
	ldr      r1, [r5, #0x7d8]         ; 020318E4 d81795e5
	mov      r0, r4                   ; 020318E8 0400a0e1
	cmp      r1, #0                   ; 020318EC 000051e3
	bne      .loc_020318FC            ; 020318F0 0100001a
	mov      r1, #0                   ; 020318F4 0010a0e3
	b        .loc_020318FC            ; 020318F8 ffffffea
.loc_020318FC:
	bl       Thunk_02030450           ; 020318FC d3faffeb
	str      r4, [r5, #0x7d8]         ; 02031900 d84785e5
	pop      {r3, r4, r5, pc}         ; 02031904 3880bde8


Sub_02031908::
; General logic (not yet identified)
; arm at 0x02031908, 0x4C bytes
; calls: ArrayGetElement, Sub_02033D6C, Sub_020318D8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02031908 70402de9
	mov      r6, r0                   ; 0203190C 0060a0e1
	ldr      r0, [r6, #4]             ; 02031910 040096e5
	mov      r5, r1                   ; 02031914 0150a0e1
	bl       ArrayGetElement          ; 02031918 b60800eb
	ldr      r4, [r0]                 ; 0203191C 004090e5
	ldr      r3, [r6, #0x494]         ; 02031920 943496e5
	ldr      ip, [r6, #0x488]         ; 02031924 88c496e5
	mov      r0, r6                   ; 02031928 0600a0e1
	mov      r2, r4                   ; 0203192C 0420a0e1
	mov      r1, #2                   ; 02031930 0210a0e3
	blx      ip                       ; 02031934 3cff2fe1
	ldr      r0, [r6, #4]             ; 02031938 040096e5
	mov      r1, r5                   ; 0203193C 0510a0e1
	bl       Sub_02033D6C             ; 02031940 090900eb
	mov      r0, r6                   ; 02031944 0600a0e1
	mov      r1, r4                   ; 02031948 0410a0e1
	bl       Sub_020318D8             ; 0203194C e1ffffeb
	pop      {r4, r5, r6, pc}         ; 02031950 7080bde8


Thunk_02031954::
; Thunk/veneer: forwards control to another routine
; arm at 0x02031954, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0, #4]             ; 02031954 040090e5
	; func pointer
	ldr      ip, [pc]                 ; 02031958 00c09fe5
	bx       ip                       ; 0203195C 1cff2fe1
	; func pointer -> ArrayGetCount
	.word    0x02033BF0          ; 02031960


Sub_02031964::
; General logic (not yet identified)
; arm at 0x02031964, 0x14 bytes
; calls: ArrayGetElement
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02031964 08402de9
	ldr      r0, [r0, #4]             ; 02031968 040090e5
	bl       ArrayGetElement          ; 0203196C a10800eb
	ldr      r0, [r0]                 ; 02031970 000090e5
	pop      {r3, pc}                 ; 02031974 0880bde8


Sub_02031978::
; Contains a loop
; arm at 0x02031978, 0x58 bytes
; calls: Thunk_02030458, Sub_020301E4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02031978 78402de9
	sub      sp, sp, #4               ; 0203197C 04d04de2
	mov      r6, r0                   ; 02031980 0060a0e1
	ldr      r5, [r6, #0x7d8]         ; 02031984 d85796e5
	cmp      r5, #0                   ; 02031988 000055e3
	addeq    sp, sp, #4               ; 0203198C 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02031990 7880bd08
	str      r5, [sp]                 ; 02031994 00508de5
	beq      .loc_020319C0            ; 02031998 0800000a
	add      r4, sp, #0               ; 0203199C 00408de2
.loc_020319A0:
	mov      r0, r5                   ; 020319A0 0500a0e1
	bl       Thunk_02030458           ; 020319A4 abfaffeb
	mov      r5, r0                   ; 020319A8 0050a0e1
	mov      r0, r4                   ; 020319AC 0400a0e1
	bl       Sub_020301E4             ; 020319B0 0bfaffeb
	str      r5, [sp]                 ; 020319B4 00508de5
	cmp      r5, #0                   ; 020319B8 000055e3
	bne      .loc_020319A0            ; 020319BC f7ffff1a
.loc_020319C0:
	mov      r0, #0                   ; 020319C0 0000a0e3
	str      r0, [r6, #0x7d8]         ; 020319C4 d80786e5
	add      sp, sp, #4               ; 020319C8 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020319CC 7880bde8


Sub_020319D0::
; Contains a loop
; arm at 0x020319D0, 0x58 bytes
; calls: ArrayGetCount, ArrayGetElement, Sub_020318D8, Sub_02033F1C, Sub_02031978
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020319D0 70402de9
	mov      r6, r0                   ; 020319D4 0060a0e1
	ldr      r0, [r6, #4]             ; 020319D8 040096e5
	bl       ArrayGetCount            ; 020319DC 830800eb
	mov      r5, r0                   ; 020319E0 0050a0e1
	cmp      r5, #0                   ; 020319E4 000055e3
	mov      r4, #0                   ; 020319E8 0040a0e3
	ble      .loc_02031A14            ; 020319EC 080000da
.loc_020319F0:
	ldr      r0, [r6, #4]             ; 020319F0 040096e5
	mov      r1, r4                   ; 020319F4 0410a0e1
	bl       ArrayGetElement          ; 020319F8 7e0800eb
	ldr      r1, [r0]                 ; 020319FC 001090e5
	mov      r0, r6                   ; 02031A00 0600a0e1
	bl       Sub_020318D8             ; 02031A04 b3ffffeb
	add      r4, r4, #1               ; 02031A08 014084e2
	cmp      r4, r5                   ; 02031A0C 050054e1
	blt      .loc_020319F0            ; 02031A10 f6ffffba
.loc_02031A14:
	ldr      r0, [r6, #4]             ; 02031A14 040096e5
	bl       Sub_02033F1C             ; 02031A18 3f0900eb
	mov      r0, r6                   ; 02031A1C 0600a0e1
	bl       Sub_02031978             ; 02031A20 d4ffffeb
	pop      {r4, r5, r6, pc}         ; 02031A24 7080bde8


Sub_02031A28::
; General logic (not yet identified)
; arm at 0x02031A28, 0x28 bytes
; calls: Sub_02033B54
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02031A28 38402de9
	mov      r4, #0                   ; 02031A2C 0040a0e3
	mov      r5, r0                   ; 02031A30 0050a0e1
	mov      r2, r4                   ; 02031A34 0420a0e1
	mov      r0, #4                   ; 02031A38 0400a0e3
	mov      r1, #0x64                ; 02031A3C 6410a0e3
	bl       Sub_02033B54             ; 02031A40 430800eb
	str      r0, [r5, #4]             ; 02031A44 040085e5
	str      r4, [r5, #0x7d8]         ; 02031A48 d84785e5
	pop      {r3, r4, r5, pc}         ; 02031A4C 3880bde8


Sub_02031A50::
; General logic (not yet identified)
; arm at 0x02031A50, 0x70 bytes
; calls: Sub_02030150, Sub_0203421C, Sub_02035838, Sub_0203413C
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02031A50 70402de9
	sub      sp, sp, #8               ; 02031A54 08d04de2
	mov      r5, r1                   ; 02031A58 0150a0e1
	mov      r6, r0                   ; 02031A5C 0060a0e1
	str      r5, [sp]                 ; 02031A60 00508de5
	bl       Sub_02030150             ; 02031A64 b9f9ffeb
	add      r4, sp, #0               ; 02031A68 00408de2
	mov      r1, r4                   ; 02031A6C 0410a0e1
	bl       Sub_0203421C             ; 02031A70 e90900eb
	cmp      r0, #0                   ; 02031A74 000050e3
	ldrne    r1, [r0, #4]             ; 02031A78 04109015
	addne    sp, sp, #8               ; 02031A7C 08d08d12
	addne    r1, r1, #1               ; 02031A80 01108112
	strne    r1, [r0, #4]             ; 02031A84 04108015
	ldrne    r0, [r0]                 ; 02031A88 00009015
	popne    {r4, r5, r6, pc}         ; 02031A8C 7080bd18
	mov      r0, r5                   ; 02031A90 0500a0e1
	bl       Sub_02035838             ; 02031A94 670f00eb
	str      r0, [sp]                 ; 02031A98 00008de5
	mov      r1, #1                   ; 02031A9C 0110a0e3
	mov      r0, r6                   ; 02031AA0 0600a0e1
	str      r1, [sp, #4]             ; 02031AA4 04108de5
	bl       Sub_02030150             ; 02031AA8 a8f9ffeb
	mov      r1, r4                   ; 02031AAC 0410a0e1
	bl       Sub_0203413C             ; 02031AB0 a10900eb
	ldr      r0, [sp]                 ; 02031AB4 00009de5
	add      sp, sp, #8               ; 02031AB8 08d08de2
	pop      {r4, r5, r6, pc}         ; 02031ABC 7080bde8


Sub_02031AC0::
; General logic (not yet identified)
; arm at 0x02031AC0, 0x58 bytes
; calls: Sub_02030150, Sub_0203421C, Sub_020341AC
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02031AC0 38402de9
	sub      sp, sp, #8               ; 02031AC4 08d04de2
	mov      r5, r0                   ; 02031AC8 0050a0e1
	str      r1, [sp]                 ; 02031ACC 00108de5
	bl       Sub_02030150             ; 02031AD0 9ef9ffeb
	add      r4, sp, #0               ; 02031AD4 00408de2
	mov      r1, r4                   ; 02031AD8 0410a0e1
	bl       Sub_0203421C             ; 02031ADC ce0900eb
	cmp      r0, #0                   ; 02031AE0 000050e3
	addeq    sp, sp, #8               ; 02031AE4 08d08d02
	popeq    {r3, r4, r5, pc}         ; 02031AE8 3880bd08
	ldr      r1, [r0, #4]             ; 02031AEC 041090e5
	subs     r1, r1, #1               ; 02031AF0 011051e2
	str      r1, [r0, #4]             ; 02031AF4 041080e5
	addne    sp, sp, #8               ; 02031AF8 08d08d12
	popne    {r3, r4, r5, pc}         ; 02031AFC 3880bd18
	mov      r0, r5                   ; 02031B00 0500a0e1
	bl       Sub_02030150             ; 02031B04 91f9ffeb
	mov      r1, r4                   ; 02031B08 0410a0e1
	bl       Sub_020341AC             ; 02031B0C a60900eb
	add      sp, sp, #8               ; 02031B10 08d08de2
	pop      {r3, r4, r5, pc}         ; 02031B14 3880bde8


Strlen_02031B18::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02031B18, 0x30 bytes, class: strlen
; called from 9 known site(s)
	.arm
	cmp      r1, #0                   ; 02031B18 000051e3
	mov      r3, #0                   ; 02031B1C 0030a0e3
	ble      .loc_02031B40            ; 02031B20 060000da
.loc_02031B24:
	ldrsb    r2, [r0, r3]             ; 02031B24 d32090e1
	cmp      r2, #0                   ; 02031B28 000052e3
	addeq    r0, r3, #1               ; 02031B2C 01008302
	bxeq     lr                       ; 02031B30 1eff2f01
	add      r3, r3, #1               ; 02031B34 013083e2
	cmp      r3, r1                   ; 02031B38 010053e1
	blt      .loc_02031B24            ; 02031B3C f8ffffba
.loc_02031B40:
	mvn      r0, #0                   ; 02031B40 0000e0e3
	bx       lr                       ; 02031B44 1eff2fe1


Sub_02031B48::
; General logic (not yet identified)
; arm at 0x02031B48, 0xF4 bytes
; calls: Sub_02031A28, Sub_02030150, Sub_0201EA14, Thunk_02032B84, Timer_020358B4, Thunk_0201E944, Thunk_020358AC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02031B48 f8402de9
	ldr      ip, [sp, #0x1c]          ; 02031B4C 1cc09de5
	mov      r7, r0                   ; 02031B50 0070a0e1
	mov      r6, r1                   ; 02031B54 0160a0e1
	mov      r5, r2                   ; 02031B58 0250a0e1
	mov      r4, r3                   ; 02031B5C 0340a0e1
	cmp      ip, #0                   ; 02031B60 00005ce3
	bne      .loc_02031B78            ; 02031B64 0300001a
	ldr      r0, [pc, #0xc4]          ; 02031B68 c4009fe5
	ldr      r0, [r0]                 ; 02031B6C 000090e5
	cmp      r0, #1                   ; 02031B70 010050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02031B74 f880bd18
.loc_02031B78:
	mov      r1, #1                   ; 02031B78 0110a0e3
	mov      r0, r7                   ; 02031B7C 0700a0e1
	str      r1, [r7]                 ; 02031B80 001087e5
	bl       Sub_02031A28             ; 02031B84 a7ffffeb
	mov      r0, r7                   ; 02031B88 0700a0e1
	bl       Sub_02030150             ; 02031B8C 6ff9ffeb
	mov      r1, r6                   ; 02031B90 0610a0e1
	add      r0, r7, #0xc             ; 02031B94 0c0087e2
	bl       Sub_0201EA14             ; 02031B98 9db3ffeb
	mov      r1, r5                   ; 02031B9C 0510a0e1
	add      r0, r7, #0x30            ; 02031BA0 300087e2
	bl       Sub_0201EA14             ; 02031BA4 9ab3ffeb
	mov      r1, r4                   ; 02031BA8 0410a0e1
	add      r0, r7, #0x54            ; 02031BAC 540087e2
	bl       Sub_0201EA14             ; 02031BB0 97b3ffeb
	mov      r4, #0                   ; 02031BB4 0040a0e3
	sub      r1, r4, #1               ; 02031BB8 011044e2
	ldr      r0, [sp, #0x20]          ; 02031BBC 20009de5
	str      r4, [r7, #0x48c]         ; 02031BC0 8c4487e5
	str      r0, [r7, #0x488]         ; 02031BC4 880487e5
	ldr      r0, [sp, #0x24]          ; 02031BC8 24009de5
	str      r4, [r7, #0x6a4]         ; 02031BCC a44687e5
	str      r0, [r7, #0x494]         ; 02031BD0 940487e5
	ldr      r0, [sp, #0x18]          ; 02031BD4 18009de5
	str      r1, [r7, #0x6b4]         ; 02031BD8 b41687e5
	str      r1, [r7, #0x484]         ; 02031BDC 841487e5
	; ptr 0x0214C294
	ldr      r1, [pc, #0x50]          ; 02031BE0 50109fe5
	str      r0, [r7, #0x6bc]         ; 02031BE4 bc0687e5
	str      r4, [r7, #0x7c]          ; 02031BE8 7c4087e5
	str      r4, [r7, #0x80]          ; 02031BEC 804087e5
	str      r4, [r7, #8]             ; 02031BF0 084087e5
	str      r4, [r7, #0x480]         ; 02031BF4 804487e5
	str      r4, [r7, #0x6a8]         ; 02031BF8 a84687e5
	ldrb     r2, [r1]                 ; 02031BFC 0020d1e5
	mov      r0, r7                   ; 02031C00 0700a0e1
	strb     r2, [r7, #0x498]         ; 02031C04 9824c7e5
	ldrb     r2, [r1]                 ; 02031C08 0020d1e5
	strb     r2, [r7, #0x59c]         ; 02031C0C 9c25c7e5
	bl       Thunk_02032B84           ; 02031C10 db0300eb
	add      r0, r7, #0x700           ; 02031C14 070c87e2
	str      r4, [r7, #0x7d4]         ; 02031C18 d44787e5
	mov      r1, #0x80                ; 02031C1C 8010a0e3
	strh     r1, [r0, #0xd0]          ; 02031C20 b01dc0e1
	bl       Timer_020358B4           ; 02031C24 220f00eb
	bl       Thunk_0201E944           ; 02031C28 45b3ffeb
	bl       Thunk_020358AC           ; 02031C2C 1e0f00eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02031C30 f880bde8
	.word    0x021642EC          ; 02031C34
	.word    0x0214C294          ; 02031C38


Sub_02031C3C::
; General logic (not yet identified)
; arm at 0x02031C3C, 0xB8 bytes
; calls: Strlen, Strlen_0201EC70, Thunk_02032B84, Sub_02032448
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02031C3C f8402de9
	mov      r4, r0                   ; 02031C40 0040a0e1
	ldr      r6, [r4, #0x80]          ; 02031C44 806094e5
	cmp      r6, #0                   ; 02031C48 000056e3
	ble      .loc_02031CC4            ; 02031C4C 1c0000da
	; ptr 0x0214C280
	ldr      r5, [pc, #0x94]          ; 02031C50 94509fe5
	ldr      r7, [r5]                 ; 02031C54 007095e5
	mov      r0, r7                   ; 02031C58 0700a0e1
	bl       Strlen                   ; 02031C5C 65b3ffeb
	cmp      r6, r0                   ; 02031C60 000056e1
	bls      .loc_02031CC4            ; 02031C64 1600009a
	ldr      r6, [r5]                 ; 02031C68 006095e5
	ldr      r5, [r4, #0x7c]          ; 02031C6C 7c5094e5
	mov      r0, r6                   ; 02031C70 0600a0e1
	bl       Strlen                   ; 02031C74 5fb3ffeb
	mov      r2, r0                   ; 02031C78 0020a0e1
	mov      r0, r5                   ; 02031C7C 0500a0e1
	mov      r1, r6                   ; 02031C80 0610a0e1
	bl       Strlen_0201EC70          ; 02031C84 f9b3ffeb
	cmp      r0, #0                   ; 02031C88 000050e3
	bne      .loc_02031CC4            ; 02031C8C 0c00001a
	mov      r0, r7                   ; 02031C90 0700a0e1
	bl       Strlen                   ; 02031C94 57b3ffeb
	mov      r1, r0                   ; 02031C98 0010a0e1
	mov      r0, r4                   ; 02031C9C 0400a0e1
	add      r1, r5, r1               ; 02031CA0 011085e0
	bl       Thunk_02032B84           ; 02031CA4 b60300eb
	ldr      r0, [pc, #0x40]          ; 02031CA8 40009fe5
	ldr      r3, [r4, #0x494]         ; 02031CAC 943494e5
	ldr      r2, [r0]                 ; 02031CB0 002090e5
	ldr      r5, [r4, #0x488]         ; 02031CB4 885494e5
	mov      r0, r4                   ; 02031CB8 0400a0e1
	mov      r1, #5                   ; 02031CBC 0510a0e3
	blx      r5                       ; 02031CC0 35ff2fe1
.loc_02031CC4:
	ldr      r0, [pc, #0x24]          ; 02031CC4 24009fe5
	ldr      r3, [r4, #0x494]         ; 02031CC8 943494e5
	ldr      r2, [r0]                 ; 02031CCC 002090e5
	ldr      r5, [r4, #0x488]         ; 02031CD0 885494e5
	mov      r0, r4                   ; 02031CD4 0400a0e1
	mov      r1, #4                   ; 02031CD8 0410a0e3
	blx      r5                       ; 02031CDC 35ff2fe1
	mov      r0, r4                   ; 02031CE0 0400a0e1
	bl       Sub_02032448             ; 02031CE4 d70100eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02031CE8 f880bde8
	.word    0x0214C280          ; 02031CEC
	.word    0x021641E0          ; 02031CF0


GamespySub_02031CF4::
; Uses multiply instructions
; Contains a loop
; arm at 0x02031CF4, 0x54 bytes
; calls: DivmodU32
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02031CF4 08402de9
	ldrsb    lr, [r0]                 ; 02031CF8 d0e0d0e1
	mov      ip, #0                   ; 02031CFC 00c0a0e3
	cmp      lr, #0                   ; 02031D00 00005ee3
	beq      .loc_02031D30            ; 02031D04 0900000a
	; ptr 0x0211BD08
	ldr      r3, [pc, #0x30]          ; 02031D08 30309fe5
	ldr      r2, [pc, #0x30]          ; 02031D0C 30209fe5
.loc_02031D10:
	cmp      lr, #0                   ; 02031D10 00005ee3
	blt      .loc_02031D20            ; 02031D14 010000ba
	cmp      lr, #0x80                ; 02031D18 80005ee3
	ldrblt   lr, [r3, lr]             ; 02031D1C 0ee0d3b7
.loc_02031D20:
	mla      ip, r2, ip, lr           ; 02031D20 92ec2ce0
	ldrsb    lr, [r0, #1]!            ; 02031D24 d1e0f0e1
	cmp      lr, #0                   ; 02031D28 00005ee3
	bne      .loc_02031D10            ; 02031D2C f7ffff1a
.loc_02031D30:
	mov      r0, ip                   ; 02031D30 0c00a0e1
	bl       DivmodU32                ; 02031D34 0ec9ffeb
	mov      r0, r1                   ; 02031D38 0100a0e1
	pop      {r3, pc}                 ; 02031D3C 0880bde8
	.word    0x0211BD08          ; 02031D40
	.word    0x9CCF9319          ; 02031D44

