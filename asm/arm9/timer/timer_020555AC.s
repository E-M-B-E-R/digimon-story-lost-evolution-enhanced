; timer/timer_020555AC.s  0x020555AC-0x020571A0  (timer)
; Hardware timers. Categories are heuristic.

	.text


Timer_020555AC::
; Uses multiply instructions
; arm at 0x020555AC, 0xF4 bytes, class: timer
; calls: Sub_02055430, Sub_02055578, Timer_02054C9C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020555AC 38402de9
	ldr      r5, [pc, #0xe0]          ; 020555B0 e0509fe5
	ldr      r4, [pc, #0xe0]          ; 020555B4 e0409fe5
	ldr      r2, [r5, #0x80]          ; 020555B8 802095e5
	ldr      r0, [r5, #0x78]          ; 020555BC 780095e5
	ldr      r1, [r5, #0x7c]          ; 020555C0 7c1095e5
	umull    ip, r3, r2, r0           ; 020555C4 92c083e0
	mla      r3, r2, r1, r3           ; 020555C8 923123e0
	ldr      r1, [r5, #0x84]          ; 020555CC 841095e5
	ldr      r2, [r5, #0x88]          ; 020555D0 882095e5
	mla      r3, r1, r0, r3           ; 020555D4 913023e0
	ldr      r0, [r5, #0x8c]          ; 020555D8 8c0095e5
	adds     r2, r2, ip               ; 020555DC 0c2092e0
	str      r2, [r5, #0x78]          ; 020555E0 782085e5
	adc      r1, r0, r3               ; 020555E4 0310a0e0
	str      r1, [r5, #0x7c]          ; 020555E8 7c1085e5
	mov      r0, r4                   ; 020555EC 0400a0e1
	str      r1, [r5, #0x30]          ; 020555F0 301085e5
	mov      r1, #1                   ; 020555F4 0110a0e3
	bl       Sub_02055430             ; 020555F8 8cffffeb
	ldr      r1, [r5, #0x38]          ; 020555FC 381095e5
	mov      ip, r0                   ; 02055600 00c0a0e1
	cmp      r1, #0                   ; 02055604 000051e3
	beq      .loc_02055660            ; 02055608 1400000a
	mov      r0, #0x32                ; 0205560C 3200a0e3
	strb     r0, [ip]                 ; 02055610 0000cce5
	mov      r0, #4                   ; 02055614 0400a0e3
	strb     r0, [ip, #1]             ; 02055618 0100cce5
	ldr      r0, [r5, #0x38]          ; 0205561C 380095e5
	lsr      r0, r0, #0x10            ; 02055620 2008a0e1
	lsl      r0, r0, #0x10            ; 02055624 0008a0e1
	lsr      r0, r0, #0x10            ; 02055628 2008a0e1
	asr      r0, r0, #8               ; 0205562C 4004a0e1
	strb     r0, [ip, #2]             ; 02055630 0200cce5
	ldr      r0, [r5, #0x38]          ; 02055634 380095e5
	lsr      r0, r0, #0x10            ; 02055638 2008a0e1
	strb     r0, [ip, #3]             ; 0205563C 0300cce5
	ldr      r0, [r5, #0x38]          ; 02055640 380095e5
	lsl      r0, r0, #0x10            ; 02055644 0008a0e1
	lsr      r0, r0, #0x10            ; 02055648 2008a0e1
	asr      r0, r0, #8               ; 0205564C 4004a0e1
	strb     r0, [ip, #4]             ; 02055650 0400cce5
	ldr      r0, [r5, #0x38]          ; 02055654 380095e5
	strb     r0, [ip, #5]             ; 02055658 0500cce5
	add      ip, ip, #6               ; 0205565C 06c08ce2
.loc_02055660:
	add      r2, ip, #1               ; 02055660 01208ce2
	mov      r5, #0xff                ; 02055664 ff50a0e3
	sub      r3, r2, r4               ; 02055668 043042e0
	mov      r0, #0                   ; 0205566C 0000a0e3
	mov      r1, #0x12c               ; 02055670 4b1fa0e3
	strb     r5, [ip]                 ; 02055674 0050cce5
	bl       Sub_02055578             ; 02055678 beffffeb
	mov      r1, r0                   ; 0205567C 0010a0e1
	mov      r0, r4                   ; 02055680 0400a0e1
	sub      r1, r1, r4               ; 02055684 041041e0
	bl       Timer_02054C9C           ; 02055688 83fdffeb
	ldr      r0, [pc, #4]             ; 0205568C 04009fe5
	ldr      r0, [r0, #0x30]          ; 02055690 300090e5
	pop      {r3, r4, r5, pc}         ; 02055694 3880bde8
	.word    0x02164F88          ; 02055698
	.word    0x021654AA          ; 0205569C


Timer_020556A0::
; General logic (not yet identified)
; arm at 0x020556A0, 0x108 bytes, class: timer
; calls: Sub_02055430, Sub_02055578, Timer_02054C9C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020556A0 38402de9
	ldr      r4, [pc, #0xf4]          ; 020556A4 f4409fe5
	mov      r5, r0                   ; 020556A8 0050a0e1
	mov      r0, r4                   ; 020556AC 0400a0e1
	mov      r1, #3                   ; 020556B0 0310a0e3
	bl       Sub_02055430             ; 020556B4 5dffffeb
	mov      ip, r0                   ; 020556B8 00c0a0e1
	cmp      r5, #0                   ; 020556BC 000055e3
	bne      .loc_02055768            ; 020556C0 2800001a
	mov      r0, #0x32                ; 020556C4 3200a0e3
	strb     r0, [ip]                 ; 020556C8 0000cce5
	mov      r0, #4                   ; 020556CC 0400a0e3
	ldr      r2, [pc, #0xcc]          ; 020556D0 cc209fe5
	strb     r0, [ip, #1]             ; 020556D4 0100cce5
	ldr      r1, [r2, #0x38]          ; 020556D8 381092e5
	mov      r3, #0x36                ; 020556DC 3630a0e3
	lsr      r1, r1, #0x10            ; 020556E0 2118a0e1
	lsl      r1, r1, #0x10            ; 020556E4 0118a0e1
	lsr      r1, r1, #0x10            ; 020556E8 2118a0e1
	asr      r1, r1, #8               ; 020556EC 4114a0e1
	strb     r1, [ip, #2]             ; 020556F0 0210cce5
	ldr      r1, [r2, #0x38]          ; 020556F4 381092e5
	lsr      r1, r1, #0x10            ; 020556F8 2118a0e1
	strb     r1, [ip, #3]             ; 020556FC 0310cce5
	ldr      r1, [r2, #0x38]          ; 02055700 381092e5
	lsl      r1, r1, #0x10            ; 02055704 0118a0e1
	lsr      r1, r1, #0x10            ; 02055708 2118a0e1
	asr      r1, r1, #8               ; 0205570C 4114a0e1
	strb     r1, [ip, #4]             ; 02055710 0410cce5
	ldr      r1, [r2, #0x38]          ; 02055714 381092e5
	strb     r1, [ip, #5]             ; 02055718 0510cce5
	strb     r3, [ip, #6]             ; 0205571C 0630cce5
	strb     r0, [ip, #7]             ; 02055720 0700cce5
	ldr      r0, [r2, #0x1c]          ; 02055724 1c0092e5
	lsr      r0, r0, #0x10            ; 02055728 2008a0e1
	lsl      r0, r0, #0x10            ; 0205572C 0008a0e1
	lsr      r0, r0, #0x10            ; 02055730 2008a0e1
	asr      r0, r0, #8               ; 02055734 4004a0e1
	strb     r0, [ip, #8]             ; 02055738 0800cce5
	ldr      r0, [r2, #0x1c]          ; 0205573C 1c0092e5
	lsr      r0, r0, #0x10            ; 02055740 2008a0e1
	strb     r0, [ip, #9]             ; 02055744 0900cce5
	ldr      r0, [r2, #0x1c]          ; 02055748 1c0092e5
	lsl      r0, r0, #0x10            ; 0205574C 0008a0e1
	lsr      r0, r0, #0x10            ; 02055750 2008a0e1
	asr      r0, r0, #8               ; 02055754 4004a0e1
	strb     r0, [ip, #0xa]           ; 02055758 0a00cce5
	ldr      r0, [r2, #0x1c]          ; 0205575C 1c0092e5
	strb     r0, [ip, #0xb]           ; 02055760 0b00cce5
	add      ip, ip, #0xc             ; 02055764 0cc08ce2
.loc_02055768:
	add      r2, ip, #1               ; 02055768 01208ce2
	mov      lr, #0xff                ; 0205576C ffe0a0e3
	sub      r3, r2, r4               ; 02055770 043042e0
	mov      r0, #0                   ; 02055774 0000a0e3
	mov      r1, #0x12c               ; 02055778 4b1fa0e3
	strb     lr, [ip]                 ; 0205577C 00e0cce5
	bl       Sub_02055578             ; 02055780 7cffffeb
	mov      r1, r0                   ; 02055784 0010a0e1
	mov      r0, r4                   ; 02055788 0400a0e1
	sub      r1, r1, r4               ; 0205578C 041041e0
	bl       Timer_02054C9C           ; 02055790 41fdffeb
	ldr      r0, [pc, #8]             ; 02055794 08009fe5
	ldr      r0, [r0, #0x30]          ; 02055798 300090e5
	pop      {r3, r4, r5, pc}         ; 0205579C 3880bde8
	.word    0x021654AA          ; 020557A0
	.word    0x02164F88          ; 020557A4


Sub_020557A8::
; Contains a loop
; arm at 0x020557A8, 0x370 bytes
; calls: OsGetTick, Timer_02054D30, Sub_02050C04, Sub_020546DC, Strlen_02051230, Sub_02054890
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020557A8 f04f2de9
	sub      sp, sp, #0xc             ; 020557AC 0cd04de2
	; ptr 0x0215006C
	ldr      r2, [pc, #0x354]         ; 020557B0 54239fe5
	str      r0, [sp]                 ; 020557B4 00008de5
	ldrb     r0, [r2, r1]             ; 020557B8 0100d2e7
	rsb      r0, r0, r0, lsl #3       ; 020557BC 800160e0
	str      r0, [sp, #4]             ; 020557C0 04008de5
	bl       OsGetTick                ; 020557C4 9cc4feeb
	lsr      fp, r0, #0x10            ; 020557C8 20b8a0e1
	orr      fp, fp, r1, lsl #16      ; 020557CC 01b88be1
	mov      r4, #0                   ; 020557D0 0040a0e3
	b        .loc_02055AC8            ; 020557D4 bb0000ea
.loc_020557D8:
	bl       Timer_02054D30           ; 020557D8 54fdffeb
	cmp      r0, #0                   ; 020557DC 000050e3
	bne      .loc_020557EC            ; 020557E0 0100001a
	bl       Sub_02050C04             ; 020557E4 06edffeb
	b        .loc_02055AC8            ; 020557E8 b60000ea
.loc_020557EC:
	add      r0, sp, #8               ; 020557EC 08008de2
	bl       Sub_020546DC             ; 020557F0 b9fbffeb
	ldr      r1, [sp, #8]             ; 020557F4 08109de5
	mov      r5, r0                   ; 020557F8 0050a0e1
	cmp      r1, #0xf0                ; 020557FC f00051e3
	bls      .loc_02055AC0            ; 02055800 ae00009a
	ldrb     r0, [r5]                 ; 02055804 0000d5e5
	cmp      r0, #2                   ; 02055808 020050e3
	bne      .loc_02055AC0            ; 0205580C ab00001a
	ldrh     r3, [r5, #6]             ; 02055810 b630d5e1
	ldrh     r2, [r5, #4]             ; 02055814 b420d5e1
	lsl      r0, r3, #8               ; 02055818 0304a0e1
	lsl      r1, r2, #8               ; 0205581C 0214a0e1
	orr      r2, r1, r2, asr #8       ; 02055820 422481e1
	orr      r1, r0, r3, asr #8       ; 02055824 431480e1
	lsl      r0, r2, #0x10            ; 02055828 0208a0e1
	lsl      r1, r1, #0x10            ; 0205582C 0118a0e1
	lsr      r2, r0, #0x10            ; 02055830 2028a0e1
	lsr      r0, r1, #0x10            ; 02055834 2108a0e1
	orr      r1, r0, r2, lsl #16      ; 02055838 021880e1
	ldr      r0, [sp]                 ; 0205583C 00009de5
	cmp      r0, r1                   ; 02055840 010050e1
	bne      .loc_02055AC0            ; 02055844 9d00001a
	ldr      r1, [pc, #0x2c0]         ; 02055848 c0129fe5
	add      r0, r5, #0x1c            ; 0205584C 1c0085e2
	bl       Strlen_02051230          ; 02055850 76eeffeb
	cmp      r0, #0                   ; 02055854 000050e3
	bne      .loc_02055AC0            ; 02055858 9800001a
	ldrb     r3, [r5, #0x10]          ; 0205585C 1030d5e5
	ldrb     r2, [r5, #0x11]          ; 02055860 1120d5e5
	ldrb     r1, [r5, #0x12]          ; 02055864 1210d5e5
	ldrb     r0, [r5, #0x13]          ; 02055868 1300d5e5
	orr      r3, r2, r3, lsl #8       ; 0205586C 033482e1
	ldrb     r2, [r5, #0xec]          ; 02055870 ec20d5e5
	orr      r1, r0, r1, lsl #8       ; 02055874 011480e1
	lsl      r0, r3, #0x10            ; 02055878 0308a0e1
	lsl      r1, r1, #0x10            ; 0205587C 0118a0e1
	lsr      r4, r0, #0x10            ; 02055880 2048a0e1
	lsr      r0, r1, #0x10            ; 02055884 2108a0e1
	cmp      r2, #0x63                ; 02055888 630052e3
	orr      r2, r0, r4, lsl #16      ; 0205588C 042880e1
	ldrbeq   r0, [r5, #0xed]          ; 02055890 ed00d505
	ldr      r3, [sp, #8]             ; 02055894 08309de5
	mov      r4, #3                   ; 02055898 0340a0e3
	cmpeq    r0, #0x82                ; 0205589C 82005003
	ldrbeq   r0, [r5, #0xee]          ; 020558A0 ee00d505
	add      r1, r5, r3               ; 020558A4 031085e0
	cmpeq    r0, #0x53                ; 020558A8 53005003
	ldrbeq   r0, [r5, #0xef]          ; 020558AC ef00d505
	addeq    r3, r5, #0xf0            ; 020558B0 f0308502
	cmpeq    r0, #0x63                ; 020558B4 63005003
	bne      .loc_02055AC0            ; 020558B8 8000001a
	ldr      lr, [pc, #0x250]         ; 020558BC 50e29fe5
	mov      sb, #2                   ; 020558C0 0290a0e3
	ldr      r0, [lr, #0xc]           ; 020558C4 0c009ee5
	mov      sl, #1                   ; 020558C8 01a0a0e3
	and      ip, r0, #2               ; 020558CC 02c000e2
	mov      r0, #0                   ; 020558D0 0000a0e3
	b        .loc_02055AAC            ; 020558D4 740000ea
.loc_020558D8:
	cmp      r5, #0                   ; 020558D8 000055e3
	beq      .loc_02055AAC            ; 020558DC 7200000a
	cmp      r5, #0x33                ; 020558E0 330055e3
	bgt      .loc_02055914            ; 020558E4 0a0000ca
	bge      .loc_02055A14            ; 020558E8 490000aa
	cmp      r5, #6                   ; 020558EC 060055e3
	bgt      .loc_02055AA0            ; 020558F0 6a0000ca
	cmp      r5, #1                   ; 020558F4 010055e3
	blt      .loc_02055AA0            ; 020558F8 680000ba
	beq      .loc_02055930            ; 020558FC 0b00000a
	cmp      r5, #3                   ; 02055900 030055e3
	beq      .loc_02055964            ; 02055904 1600000a
	cmp      r5, #6                   ; 02055908 060055e3
	beq      .loc_02055998            ; 0205590C 2100000a
	b        .loc_02055AA0            ; 02055910 620000ea
.loc_02055914:
	cmp      r5, #0x35                ; 02055914 350055e3
	bgt      .loc_02055924            ; 02055918 010000ca
	beq      .loc_02055A48            ; 0205591C 4900000a
	b        .loc_02055AA0            ; 02055920 5e0000ea
.loc_02055924:
	cmp      r5, #0x36                ; 02055924 360055e3
	beq      .loc_02055A70            ; 02055928 5000000a
	b        .loc_02055AA0            ; 0205592C 5b0000ea
.loc_02055930:
	ldrb     r8, [r3, #1]             ; 02055930 0180d3e5
	ldrb     r7, [r3, #2]             ; 02055934 0270d3e5
	ldrb     r6, [r3, #3]             ; 02055938 0360d3e5
	ldrb     r5, [r3, #4]             ; 0205593C 0450d3e5
	orr      r7, r7, r8, lsl #8       ; 02055940 087487e1
	lsl      r7, r7, #0x10            ; 02055944 0778a0e1
	orr      r6, r5, r6, lsl #8       ; 02055948 066485e1
	lsr      r5, r7, #0x10            ; 0205594C 2758a0e1
	lsl      r6, r6, #0x10            ; 02055950 0668a0e1
	lsr      r6, r6, #0x10            ; 02055954 2668a0e1
	orr      r5, r6, r5, lsl #16      ; 02055958 055886e1
	str      r5, [lr, #0x10]          ; 0205595C 10508ee5
	b        .loc_02055AA0            ; 02055960 4e0000ea
.loc_02055964:
	ldrb     r8, [r3, #1]             ; 02055964 0180d3e5
	ldrb     r7, [r3, #2]             ; 02055968 0270d3e5
	ldrb     r6, [r3, #3]             ; 0205596C 0360d3e5
	ldrb     r5, [r3, #4]             ; 02055970 0450d3e5
	orr      r7, r7, r8, lsl #8       ; 02055974 087487e1
	lsl      r7, r7, #0x10            ; 02055978 0778a0e1
	orr      r6, r5, r6, lsl #8       ; 0205597C 066485e1
	lsr      r5, r7, #0x10            ; 02055980 2758a0e1
	lsl      r6, r6, #0x10            ; 02055984 0668a0e1
	lsr      r6, r6, #0x10            ; 02055988 2668a0e1
	orr      r5, r6, r5, lsl #16      ; 0205598C 055886e1
	str      r5, [lr, #0x2c]          ; 02055990 2c508ee5
	b        .loc_02055AA0            ; 02055994 410000ea
.loc_02055998:
	cmp      ip, #0                   ; 02055998 00005ce3
	bne      .loc_02055AA0            ; 0205599C 3f00001a
	ldrb     r5, [r3]                 ; 020559A0 0050d3e5
	cmp      r5, #8                   ; 020559A4 080055e3
	strlo    r0, [lr, #0x74]          ; 020559A8 74008e35
	blo      .loc_020559E0            ; 020559AC 0b00003a
	ldrb     r8, [r3, #5]             ; 020559B0 0580d3e5
	ldrb     r7, [r3, #6]             ; 020559B4 0670d3e5
	ldrb     r6, [r3, #7]             ; 020559B8 0760d3e5
	ldrb     r5, [r3, #8]             ; 020559BC 0850d3e5
	orr      r7, r7, r8, lsl #8       ; 020559C0 087487e1
	lsl      r7, r7, #0x10            ; 020559C4 0778a0e1
	orr      r6, r5, r6, lsl #8       ; 020559C8 066485e1
	lsr      r5, r7, #0x10            ; 020559CC 2758a0e1
	lsl      r6, r6, #0x10            ; 020559D0 0668a0e1
	lsr      r6, r6, #0x10            ; 020559D4 2668a0e1
	orr      r5, r6, r5, lsl #16      ; 020559D8 055886e1
	str      r5, [lr, #0x74]          ; 020559DC 74508ee5
.loc_020559E0:
	ldrb     r8, [r3, #1]             ; 020559E0 0180d3e5
	ldrb     r7, [r3, #2]             ; 020559E4 0270d3e5
	ldrb     r6, [r3, #3]             ; 020559E8 0360d3e5
	ldrb     r5, [r3, #4]             ; 020559EC 0450d3e5
	orr      r7, r7, r8, lsl #8       ; 020559F0 087487e1
	lsl      r7, r7, #0x10            ; 020559F4 0778a0e1
	orr      r6, r5, r6, lsl #8       ; 020559F8 066485e1
	lsr      r5, r7, #0x10            ; 020559FC 2758a0e1
	lsl      r6, r6, #0x10            ; 02055A00 0668a0e1
	lsr      r6, r6, #0x10            ; 02055A04 2668a0e1
	orr      r5, r6, r5, lsl #16      ; 02055A08 055886e1
	str      r5, [lr, #0x70]          ; 02055A0C 70508ee5
	b        .loc_02055AA0            ; 02055A10 220000ea
.loc_02055A14:
	ldrb     r8, [r3, #1]             ; 02055A14 0180d3e5
	ldrb     r7, [r3, #2]             ; 02055A18 0270d3e5
	ldrb     r6, [r3, #3]             ; 02055A1C 0360d3e5
	ldrb     r5, [r3, #4]             ; 02055A20 0450d3e5
	orr      r7, r7, r8, lsl #8       ; 02055A24 087487e1
	lsl      r7, r7, #0x10            ; 02055A28 0778a0e1
	orr      r6, r5, r6, lsl #8       ; 02055A2C 066485e1
	lsr      r5, r7, #0x10            ; 02055A30 2758a0e1
	lsl      r6, r6, #0x10            ; 02055A34 0668a0e1
	lsr      r6, r6, #0x10            ; 02055A38 2668a0e1
	orr      r5, r6, r5, lsl #16      ; 02055A3C 055886e1
	str      r5, [lr, #0x3c]          ; 02055A40 3c508ee5
	b        .loc_02055AA0            ; 02055A44 150000ea
.loc_02055A48:
	ldrb     r5, [r3, #1]             ; 02055A48 0150d3e5
	cmp      r5, #2                   ; 02055A4C 020055e3
	beq      .loc_02055A64            ; 02055A50 0300000a
	cmp      r5, #5                   ; 02055A54 050055e3
	moveq    r4, sb                   ; 02055A58 0940a001
	streq    r2, [lr, #0x50]          ; 02055A5C 50208e05
	b        .loc_02055AA0            ; 02055A60 0e0000ea
.loc_02055A64:
	mov      r4, sl                   ; 02055A64 0a40a0e1
	str      r2, [lr, #0x38]          ; 02055A68 38208ee5
	b        .loc_02055AA0            ; 02055A6C 0b0000ea
.loc_02055A70:
	ldrb     r8, [r3, #1]             ; 02055A70 0180d3e5
	ldrb     r7, [r3, #2]             ; 02055A74 0270d3e5
	ldrb     r6, [r3, #3]             ; 02055A78 0360d3e5
	ldrb     r5, [r3, #4]             ; 02055A7C 0450d3e5
	orr      r7, r7, r8, lsl #8       ; 02055A80 087487e1
	lsl      r7, r7, #0x10            ; 02055A84 0778a0e1
	orr      r6, r5, r6, lsl #8       ; 02055A88 066485e1
	lsr      r5, r7, #0x10            ; 02055A8C 2758a0e1
	lsl      r6, r6, #0x10            ; 02055A90 0668a0e1
	lsr      r6, r6, #0x10            ; 02055A94 2668a0e1
	orr      r5, r6, r5, lsl #16      ; 02055A98 055886e1
	str      r5, [lr, #0x1c]          ; 02055A9C 1c508ee5
.loc_02055AA0:
	ldrb     r5, [r3]                 ; 02055AA0 0050d3e5
	add      r5, r5, #1               ; 02055AA4 015085e2
	add      r3, r3, r5               ; 02055AA8 053083e0
.loc_02055AAC:
	cmp      r3, r1                   ; 02055AAC 010053e1
	bhs      .loc_02055AC0            ; 02055AB0 0200002a
	ldrb     r5, [r3], #1             ; 02055AB4 0150d3e4
	cmp      r5, #0xff                ; 02055AB8 ff0055e3
	bne      .loc_020558D8            ; 02055ABC 85ffff1a
.loc_02055AC0:
	ldr      r0, [sp, #8]             ; 02055AC0 08009de5
	bl       Sub_02054890             ; 02055AC4 71fbffeb
.loc_02055AC8:
	ldr      r0, [pc, #0x44]          ; 02055AC8 44009fe5
	ldr      r0, [r0, #0x18]          ; 02055ACC 180090e5
	blx      r0                       ; 02055AD0 30ff2fe1
	cmp      r0, #0                   ; 02055AD4 000050e3
	beq      .loc_02055B00            ; 02055AD8 0800000a
	cmp      r4, #0                   ; 02055ADC 000054e3
	bne      .loc_02055B00            ; 02055AE0 0600001a
	bl       OsGetTick                ; 02055AE4 d4c3feeb
	lsr      r0, r0, #0x10            ; 02055AE8 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 02055AEC 010880e1
	sub      r1, r0, fp               ; 02055AF0 0b1040e0
	ldr      r0, [sp, #4]             ; 02055AF4 04009de5
	cmp      r1, r0                   ; 02055AF8 000051e1
	blt      .loc_020557D8            ; 02055AFC 35ffffba
.loc_02055B00:
	mov      r0, r4                   ; 02055B00 0400a0e1
	add      sp, sp, #0xc             ; 02055B04 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02055B08 f08fbde8
	.word    0x0215006C          ; 02055B0C
	.word    0x02164FF0          ; 02055B10
	.word    0x02164F88          ; 02055B14


Sub_02055B18::
; Contains a loop
; arm at 0x02055B18, 0x58 bytes
; calls: Sub_0205433C, Sub_020542B4, Sub_020542DC, Timer_020555AC, Sub_020557A8, Sub_02054388
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02055B18 38402de9
	bl       Sub_0205433C             ; 02055B1C 06faffeb
	bl       Sub_020542B4             ; 02055B20 e3f9ffeb
	mov      r1, #0x43                ; 02055B24 4310a0e3
	sub      r2, r1, #0x44            ; 02055B28 442041e2
	mov      r0, #0x44                ; 02055B2C 4400a0e3
	bl       Sub_020542DC             ; 02055B30 e9f9ffeb
	mov      r5, #0                   ; 02055B34 0050a0e3
.loc_02055B38:
	bl       Timer_020555AC           ; 02055B38 9bfeffeb
	mov      r1, r5                   ; 02055B3C 0510a0e1
	bl       Sub_020557A8             ; 02055B40 18ffffeb
	mov      r4, r0                   ; 02055B44 0040a0e1
	cmp      r4, #1                   ; 02055B48 010054e3
	beq      .loc_02055B5C            ; 02055B4C 0200000a
	add      r5, r5, #1               ; 02055B50 015085e2
	cmp      r5, #5                   ; 02055B54 050055e3
	blt      .loc_02055B38            ; 02055B58 f6ffffba
.loc_02055B5C:
	bl       Sub_02054388             ; 02055B5C 09faffeb
	mov      r0, #1                   ; 02055B60 0100a0e3
	cmp      r4, #1                   ; 02055B64 010054e3
	movne    r0, #0                   ; 02055B68 0000a013
	pop      {r3, r4, r5, pc}         ; 02055B6C 3880bde8


Sub_02055B70::
; Contains a loop
; arm at 0x02055B70, 0xFC bytes
; calls: Sub_0205433C, Sub_020542B4, Sub_020542DC, Timer_020556A0, Sub_020557A8, Sub_02054388
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02055B70 f8402de9
	mov      r4, r1                   ; 02055B74 0140a0e1
	mov      r5, r0                   ; 02055B78 0050a0e1
	bl       Sub_0205433C             ; 02055B7C eef9ffeb
	bl       Sub_020542B4             ; 02055B80 cbf9ffeb
	cmp      r4, #1                   ; 02055B84 010054e3
	mov      r0, #0x44                ; 02055B88 4400a0e3
	bne      .loc_02055BA0            ; 02055B8C 0300001a
	ldr      r1, [pc, #0xd0]          ; 02055B90 d0109fe5
	ldr      r2, [r1, #0x1c]          ; 02055B94 1c2091e5
	mov      r1, #0x43                ; 02055B98 4310a0e3
	b        .loc_02055BA8            ; 02055B9C 010000ea
.loc_02055BA0:
	mov      r1, #0x43                ; 02055BA0 4310a0e3
	sub      r2, r1, #0x44            ; 02055BA4 442041e2
.loc_02055BA8:
	bl       Sub_020542DC             ; 02055BA8 cbf9ffeb
	mov      r7, #0                   ; 02055BAC 0070a0e3
.loc_02055BB0:
	mov      r0, r4                   ; 02055BB0 0400a0e1
	bl       Timer_020556A0           ; 02055BB4 b9feffeb
	mov      r1, r7                   ; 02055BB8 0710a0e1
	bl       Sub_020557A8             ; 02055BBC f9feffeb
	movs     r6, r0                   ; 02055BC0 0060b0e1
	cmpne    r6, #1                   ; 02055BC4 01005613
	bne      .loc_02055BD8            ; 02055BC8 0200001a
	add      r7, r7, #1               ; 02055BCC 017087e2
	cmp      r7, #5                   ; 02055BD0 050057e3
	blt      .loc_02055BB0            ; 02055BD4 f5ffffba
.loc_02055BD8:
	bl       Sub_02054388             ; 02055BD8 eaf9ffeb
	cmp      r6, #2                   ; 02055BDC 020056e3
	bne      .loc_02055C0C            ; 02055BE0 0900001a
	ldr      r1, [pc, #0x7c]          ; 02055BE4 7c109fe5
	mov      r0, #1                   ; 02055BE8 0100a0e3
	ldr      r2, [r1, #0x3c]          ; 02055BEC 3c2091e5
	lsr      r2, r2, #1               ; 02055BF0 a220a0e1
	str      r2, [r5]                 ; 02055BF4 002085e5
	ldr      r2, [r1, #0x3c]          ; 02055BF8 3c2091e5
	add      r2, r2, r2, lsl #1       ; 02055BFC 822082e0
	lsr      r2, r2, #3               ; 02055C00 a221a0e1
	str      r2, [r1, #0x40]          ; 02055C04 402081e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02055C08 f880bde8
.loc_02055C0C:
	ldr      r0, [pc, #0x54]          ; 02055C0C 54009fe5
	cmp      r4, #1                   ; 02055C10 010054e3
	ldr      r1, [r0, #0x40]          ; 02055C14 401090e5
	lsr      r1, r1, #1               ; 02055C18 a110a0e1
	str      r1, [r0, #0x40]          ; 02055C1C 401080e5
	str      r1, [r5]                 ; 02055C20 001085e5
	beq      .loc_02055C34            ; 02055C24 0200000a
	cmp      r4, #2                   ; 02055C28 020054e3
	beq      .loc_02055C54            ; 02055C2C 0800000a
	b        .loc_02055C60            ; 02055C30 0a0000ea
.loc_02055C34:
	cmp      r1, #0x3c                ; 02055C34 3c0051e3
	bhs      .loc_02055C60            ; 02055C38 0800002a
	mov      r1, #1                   ; 02055C3C 0110a0e3
	str      r1, [r5]                 ; 02055C40 001085e5
	ldr      r1, [r0, #0x3c]          ; 02055C44 3c1090e5
	lsr      r1, r1, #3               ; 02055C48 a111a0e1
	str      r1, [r0, #0x40]          ; 02055C4C 401080e5
	b        .loc_02055C60            ; 02055C50 020000ea
.loc_02055C54:
	cmp      r1, #0x3c                ; 02055C54 3c0051e3
	movlo    r0, #1                   ; 02055C58 0100a033
	strlo    r0, [r5]                 ; 02055C5C 00008535
.loc_02055C60:
	mov      r0, #0                   ; 02055C60 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02055C64 f880bde8
	.word    0x02164F88          ; 02055C68


Sub_02055C6C::
; General logic (not yet identified)
; arm at 0x02055C6C, 0x68 bytes
; calls: Sub_0205433C, Sub_020542B4, Sub_020542DC, Sub_02055430, Sub_02055578, Timer_02054C9C, Sub_02054388
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02055C6C 10402de9
	bl       Sub_0205433C             ; 02055C70 b1f9ffeb
	bl       Sub_020542B4             ; 02055C74 8ef9ffeb
	ldr      r1, [pc, #0x4c]          ; 02055C78 4c109fe5
	mov      r0, #0x44                ; 02055C7C 4400a0e3
	ldr      r2, [r1, #0x1c]          ; 02055C80 1c2091e5
	mov      r1, #0x43                ; 02055C84 4310a0e3
	bl       Sub_020542DC             ; 02055C88 93f9ffeb
	ldr      r4, [pc, #0x3c]          ; 02055C8C 3c409fe5
	mov      r1, #7                   ; 02055C90 0710a0e3
	mov      r0, r4                   ; 02055C94 0400a0e1
	bl       Sub_02055430             ; 02055C98 e4fdffeb
	mov      r1, #0xff                ; 02055C9C ff10a0e3
	add      r2, r0, #1               ; 02055CA0 012080e2
	strb     r1, [r0]                 ; 02055CA4 0010c0e5
	mov      r0, #0                   ; 02055CA8 0000a0e3
	mov      r1, #0x12c               ; 02055CAC 4b1fa0e3
	sub      r3, r2, r4               ; 02055CB0 043042e0
	bl       Sub_02055578             ; 02055CB4 2ffeffeb
	sub      r1, r0, r4               ; 02055CB8 041040e0
	mov      r0, r4                   ; 02055CBC 0400a0e1
	bl       Timer_02054C9C           ; 02055CC0 f5fbffeb
	bl       Sub_02054388             ; 02055CC4 aff9ffeb
	pop      {r4, pc}                 ; 02055CC8 1080bde8
	.word    0x02164F88          ; 02055CCC
	.word    0x021654AA          ; 02055CD0


Strlen_02055CD4::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02055CD4, 0x30 bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldrb     r2, [r0], #1             ; 02055CD4 0120d0e4
	cmp      r2, #0                   ; 02055CD8 000052e3
	bxeq     lr                       ; 02055CDC 1eff2f01
.loc_02055CE0:
	and      r1, r2, #0xc0            ; 02055CE0 c01002e2
	cmp      r1, #0xc0                ; 02055CE4 c00051e3
	addeq    r0, r0, #1               ; 02055CE8 01008002
	bxeq     lr                       ; 02055CEC 1eff2f01
	add      r0, r0, r2               ; 02055CF0 020080e0
	ldrb     r2, [r0], #1             ; 02055CF4 0120d0e4
	cmp      r2, #0                   ; 02055CF8 000052e3
	bne      .loc_02055CE0            ; 02055CFC f7ffff1a
	bx       lr                       ; 02055D00 1eff2fe1


Sub_02055D04::
; Contains a loop
; arm at 0x02055D04, 0x2A8 bytes
; calls: Timer_02054C9C, OsGetTick, Timer_02054D30, Sub_02005934, Sub_020546DC, Strlen_02055CD4, Sub_02008260, Sub_02054890
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02055D04 f84f2de9
	sub      sp, sp, #0x48            ; 02055D08 48d04de2
	mov      sb, r2                   ; 02055D0C 0290a0e1
	lsl      r2, sb, #8               ; 02055D10 0924a0e1
	mov      sl, r1                   ; 02055D14 01a0a0e1
	orr      r1, r2, sb, asr #8       ; 02055D18 491482e1
	strh     r1, [sp, #4]             ; 02055D1C b410cde1
	cmp      sl, #0x20                ; 02055D20 20005ae3
	mov      r6, #0                   ; 02055D24 0060a0e3
	movne    r1, #1                   ; 02055D28 0110a013
	strhne   r1, [sp, #6]             ; 02055D2C b610cd11
	ldreq    r1, [pc, #0x26c]         ; 02055D30 6c129f05
	add      r7, sp, #0x10            ; 02055D34 10708de2
	strheq   r1, [sp, #6]             ; 02055D38 b610cd01
	mov      r1, #0x100               ; 02055D3C 011ca0e3
	strh     r1, [sp, #8]             ; 02055D40 b810cde1
	strh     r6, [sp, #0xa]           ; 02055D44 ba60cde1
	strh     r6, [sp, #0xc]           ; 02055D48 bc60cde1
	strh     r6, [sp, #0xe]           ; 02055D4C be60cde1
	str      r6, [sp]                 ; 02055D50 00608de5
	ldrb     ip, [r0], #1             ; 02055D54 01c0d0e4
	mov      fp, r3                   ; 02055D58 03b0a0e1
	ldr      r8, [sp, #0x70]          ; 02055D5C 70809de5
	mov      r1, r6                   ; 02055D60 0610a0e1
	add      r2, r7, #1               ; 02055D64 012087e2
	cmp      ip, #0                   ; 02055D68 00005ce3
	beq      .loc_02055DD0            ; 02055D6C 1700000a
	mov      r3, r6                   ; 02055D70 0630a0e1
	add      r4, sp, #4               ; 02055D74 04408de2
.loc_02055D78:
	sub      r5, r2, r4               ; 02055D78 045042e0
	cmp      r5, #0x3c                ; 02055D7C 3c0055e3
	addgt    sp, sp, #0x48            ; 02055D80 48d08dc2
	mvngt    r0, #0                   ; 02055D84 0000e0c3
	popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02055D88 f88fbdc8
	cmp      ip, #0x2e                ; 02055D8C 2e005ce3
	addne    r6, r6, #1               ; 02055D90 01608612
	movne    r1, r6                   ; 02055D94 0610a011
	strne    r6, [sp]                 ; 02055D98 00608d15
	strbne   ip, [r2], #1             ; 02055D9C 01c0c214
	bne      .loc_02055DC4            ; 02055DA0 0700001a
	cmp      r6, #0                   ; 02055DA4 000056e3
	beq      .loc_02055DC4            ; 02055DA8 0500000a
	strb     r6, [r7]                 ; 02055DAC 0060c7e5
	mov      r7, r2                   ; 02055DB0 0270a0e1
	mov      r1, r3                   ; 02055DB4 0310a0e1
	mov      r6, r3                   ; 02055DB8 0360a0e1
	str      r3, [sp]                 ; 02055DBC 00308de5
	add      r2, r2, #1               ; 02055DC0 012082e2
.loc_02055DC4:
	ldrb     ip, [r0], #1             ; 02055DC4 01c0d0e4
	cmp      ip, #0                   ; 02055DC8 00005ce3
	bne      .loc_02055D78            ; 02055DCC e9ffff1a
.loc_02055DD0:
	strb     r1, [r7]                 ; 02055DD0 0010c7e5
	mov      r4, #0                   ; 02055DD4 0040a0e3
	strb     r4, [r2]                 ; 02055DD8 0040c2e5
	lsr      r0, sl, #8               ; 02055DDC 2a04a0e1
	strb     r0, [r2, #1]             ; 02055DE0 0100c2e5
	strb     sl, [r2, #2]             ; 02055DE4 02a0c2e5
	add      r0, sp, #4               ; 02055DE8 04008de2
	add      r1, r2, #5               ; 02055DEC 051082e2
	strb     r4, [r2, #3]             ; 02055DF0 0340c2e5
	mov      r3, #1                   ; 02055DF4 0130a0e3
	sub      r1, r1, r0               ; 02055DF8 001041e0
	strb     r3, [r2, #4]             ; 02055DFC 0430c2e5
	bl       Timer_02054C9C           ; 02055E00 a5fbffeb
	bl       OsGetTick                ; 02055E04 0cc3feeb
	lsr      r5, r0, #0x10            ; 02055E08 2058a0e1
	orr      r5, r5, r1, lsl #16      ; 02055E0C 015885e1
	b        .loc_02055F64            ; 02055E10 530000ea
.loc_02055E14:
	bl       Timer_02054D30           ; 02055E14 c5fbffeb
	cmp      r0, #0                   ; 02055E18 000050e3
	bne      .loc_02055E2C            ; 02055E1C 0200001a
	mov      r0, #0xa                 ; 02055E20 0a00a0e3
	bl       Sub_02005934             ; 02055E24 c2befeeb
	b        .loc_02055F64            ; 02055E28 4d0000ea
.loc_02055E2C:
	add      r0, sp, #0               ; 02055E2C 00008de2
	bl       Sub_020546DC             ; 02055E30 29faffeb
	ldr      r1, [sp]                 ; 02055E34 00109de5
	cmp      r1, #0xc                 ; 02055E38 0c0051e3
	bls      .loc_02055F5C            ; 02055E3C 4600009a
	ldrh     r3, [r0]                 ; 02055E40 b030d0e1
	lsl      r2, r3, #8               ; 02055E44 0324a0e1
	orr      r2, r2, r3, asr #8       ; 02055E48 432482e1
	lsl      r2, r2, #0x10            ; 02055E4C 0228a0e1
	cmp      sb, r2, lsr #16          ; 02055E50 220859e1
	bne      .loc_02055F5C            ; 02055E54 4000001a
	ldrb     r2, [r0, #3]             ; 02055E58 0320d0e5
	and      r2, r2, #0xf             ; 02055E5C 0f2002e2
	cmp      r2, #3                   ; 02055E60 030052e3
	mvneq    r4, #0                   ; 02055E64 0040e003
	beq      .loc_02055F5C            ; 02055E68 3b00000a
	cmp      r2, #0                   ; 02055E6C 000052e3
	bne      .loc_02055F5C            ; 02055E70 3900001a
	ldrb     r3, [r0, #4]             ; 02055E74 0430d0e5
	ldrb     r2, [r0, #5]             ; 02055E78 0520d0e5
	add      r6, r0, r1               ; 02055E7C 016080e0
	add      r0, r0, #0xc             ; 02055E80 0c0080e2
	orr      r1, r2, r3, lsl #8       ; 02055E84 031482e1
	lsl      r1, r1, #0x10            ; 02055E88 0118a0e1
	lsrs     r1, r1, #0x10            ; 02055E8C 2118b0e1
	sub      r7, r1, #1               ; 02055E90 017041e2
	beq      .loc_02055EAC            ; 02055E94 0400000a
.loc_02055E98:
	bl       Strlen_02055CD4          ; 02055E98 8dffffeb
	cmp      r7, #0                   ; 02055E9C 000057e3
	add      r0, r0, #4               ; 02055EA0 040080e2
	sub      r7, r7, #1               ; 02055EA4 017047e2
	bne      .loc_02055E98            ; 02055EA8 faffff1a
.loc_02055EAC:
	cmp      r0, r6                   ; 02055EAC 060050e1
	bhs      .loc_02055F5C            ; 02055EB0 2900002a
.loc_02055EB4:
	bl       Strlen_02055CD4          ; 02055EB4 86ffffeb
	ldrb     r7, [r0, #8]             ; 02055EB8 0870d0e5
	ldrb     r1, [r0, #9]             ; 02055EBC 0910d0e5
	ldrb     r3, [r0]                 ; 02055EC0 0030d0e5
	ldrb     r2, [r0, #1]             ; 02055EC4 0120d0e5
	orr      r1, r1, r7, lsl #8       ; 02055EC8 071481e1
	lsl      r1, r1, #0x10            ; 02055ECC 0118a0e1
	orr      r2, r2, r3, lsl #8       ; 02055ED0 032482e1
	lsl      r2, r2, #0x10            ; 02055ED4 0228a0e1
	cmp      sl, r2, lsr #16          ; 02055ED8 22085ae1
	lsr      r2, r1, #0x10            ; 02055EDC 2128a0e1
	bne      .loc_02055F4C            ; 02055EE0 1900001a
	cmp      sl, #0xc                 ; 02055EE4 0c005ae3
	beq      .loc_02055F2C            ; 02055EE8 0f00000a
	add      r4, r0, #8               ; 02055EEC 084080e2
	add      r0, r0, #6               ; 02055EF0 060080e2
	add      r6, r4, r2               ; 02055EF4 026084e0
	add      r1, r0, r2               ; 02055EF8 021080e0
	ldrb     r3, [r0, r2]             ; 02055EFC 0230d0e7
	ldrb     r0, [r1, #1]             ; 02055F00 0100d1e5
	ldrb     r2, [r4, r2]             ; 02055F04 0220d4e7
	ldrb     r1, [r6, #1]             ; 02055F08 0110d6e5
	orr      r0, r0, r3, lsl #8       ; 02055F0C 030480e1
	lsl      r0, r0, #0x10            ; 02055F10 0008a0e1
	orr      r1, r1, r2, lsl #8       ; 02055F14 021481e1
	lsl      r1, r1, #0x10            ; 02055F18 0118a0e1
	lsr      r2, r0, #0x10            ; 02055F1C 2028a0e1
	lsr      r0, r1, #0x10            ; 02055F20 2108a0e1
	orr      r4, r0, r2, lsl #16      ; 02055F24 024880e1
	b        .loc_02055F5C            ; 02055F28 0b0000ea
.loc_02055F2C:
	cmp      r2, r8                   ; 02055F2C 080052e1
	movhi    r4, #2                   ; 02055F30 0240a083
	bhi      .loc_02055F5C            ; 02055F34 0800008a
	mov      r1, fp                   ; 02055F38 0b10a0e1
	add      r0, r0, #0xa             ; 02055F3C 0a0080e2
	bl       Sub_02008260             ; 02055F40 c6c8feeb
	mov      r4, #1                   ; 02055F44 0140a0e3
	b        .loc_02055F5C            ; 02055F48 030000ea
.loc_02055F4C:
	add      r1, r2, #0xa             ; 02055F4C 0a1082e2
	add      r0, r0, r1               ; 02055F50 010080e0
	cmp      r0, r6                   ; 02055F54 060050e1
	blo      .loc_02055EB4            ; 02055F58 d5ffff3a
.loc_02055F5C:
	ldr      r0, [sp]                 ; 02055F5C 00009de5
	bl       Sub_02054890             ; 02055F60 4afaffeb
.loc_02055F64:
	ldr      r0, [pc, #0x3c]          ; 02055F64 3c009fe5
	ldr      r0, [r0, #0x18]          ; 02055F68 180090e5
	blx      r0                       ; 02055F6C 30ff2fe1
	cmp      r0, #0                   ; 02055F70 000050e3
	beq      .loc_02055F98            ; 02055F74 0700000a
	cmp      r4, #0                   ; 02055F78 000054e3
	bne      .loc_02055F98            ; 02055F7C 0500001a
	bl       OsGetTick                ; 02055F80 adc2feeb
	lsr      r0, r0, #0x10            ; 02055F84 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 02055F88 010880e1
	sub      r0, r0, r5               ; 02055F8C 050040e0
	cmp      r0, #0xf                 ; 02055F90 0f0050e3
	blt      .loc_02055E14            ; 02055F94 9effffba
.loc_02055F98:
	mov      r0, r4                   ; 02055F98 0400a0e1
	add      sp, sp, #0x48            ; 02055F9C 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02055FA0 f88fbde8
	.word    0x00001001          ; 02055FA4
	.word    0x02164F88          ; 02055FA8


Memcpy_02055FAC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02055FAC, 0x34 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	str      r0, [r1]                 ; 02055FAC 000081e5
	mov      ip, #0                   ; 02055FB0 00c0a0e3
	mov      r2, #0xa                 ; 02055FB4 0a20a0e3
.loc_02055FB8:
	ldrb     r3, [r0]                 ; 02055FB8 0030d0e5
	sub      r3, r3, #0x30            ; 02055FBC 303043e2
	and      r3, r3, #0xff            ; 02055FC0 ff3003e2
	cmp      r3, #9                   ; 02055FC4 090053e3
	mlals    ip, r2, ip, r3           ; 02055FC8 923c2c90
	addls    r0, r0, #1               ; 02055FCC 01008092
	strls    r0, [r1]                 ; 02055FD0 00008195
	bls      .loc_02055FB8            ; 02055FD4 f7ffff9a
	mov      r0, ip                   ; 02055FD8 0c00a0e1
	bx       lr                       ; 02055FDC 1eff2fe1


Sub_02055FE0::
; Contains a loop
; arm at 0x02055FE0, 0xA0 bytes
; calls: Memcpy_02055FAC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02055FE0 f8412de9
	sub      sp, sp, #4               ; 02055FE4 04d04de2
	mov      r5, #0                   ; 02055FE8 0050a0e3
	mov      r8, r0                   ; 02055FEC 0080a0e1
	mov      r7, r1                   ; 02055FF0 0170a0e1
	mov      r6, r5                   ; 02055FF4 0560a0e1
	add      r4, sp, #0               ; 02055FF8 00408de2
.loc_02055FFC:
	mov      r0, r8                   ; 02055FFC 0800a0e1
	mov      r1, r4                   ; 02056000 0410a0e1
	bl       Memcpy_02055FAC          ; 02056004 e8ffffeb
	ldr      r2, [sp]                 ; 02056008 00209de5
	cmp      r8, r2                   ; 0205600C 020058e1
	addeq    sp, sp, #4               ; 02056010 04d08d02
	moveq    r0, #0                   ; 02056014 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02056018 f881bd08
	mov      r8, r2                   ; 0205601C 0280a0e1
	cmp      r0, #0xff                ; 02056020 ff0050e3
	bhi      .loc_02056054            ; 02056024 0a00008a
	cmp      r6, #3                   ; 02056028 030056e3
	beq      .loc_02056040            ; 0205602C 0300000a
	ldrb     r1, [r2]                 ; 02056030 0010d2e5
	add      r8, r2, #1               ; 02056034 018082e2
	cmp      r1, #0x2e                ; 02056038 2e0051e3
	bne      .loc_02056054            ; 0205603C 0400001a
.loc_02056040:
	cmp      r6, #3                   ; 02056040 030056e3
	bne      .loc_02056060            ; 02056044 0500001a
	ldrb     r1, [r8]                 ; 02056048 0010d8e5
	cmp      r1, #0                   ; 0205604C 000051e3
	beq      .loc_02056060            ; 02056050 0200000a
.loc_02056054:
	add      sp, sp, #4               ; 02056054 04d08de2
	mov      r0, #0                   ; 02056058 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0205605C f881bde8
.loc_02056060:
	add      r6, r6, #1               ; 02056060 016086e2
	cmp      r6, #4                   ; 02056064 040056e3
	orr      r5, r0, r5, lsl #8       ; 02056068 055480e1
	blt      .loc_02055FFC            ; 0205606C e2ffffba
	str      r5, [r7]                 ; 02056070 005087e5
	mov      r0, #1                   ; 02056074 0100a0e3
	add      sp, sp, #4               ; 02056078 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0205607C f881bde8


Sub_02056080::
; General logic (not yet identified)
; arm at 0x02056080, 0x5C bytes
; calls: Sub_0205433C, Sub_020542B4, Sub_020542DC, Sub_02055D04, Sub_02054388
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02056080 f8402de9
	movs     r6, r1                   ; 02056084 0160b0e1
	mov      r7, r0                   ; 02056088 0070a0e1
	mov      r5, r2                   ; 0205608C 0250a0e1
	mvneq    r0, #0                   ; 02056090 0000e003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02056094 f880bd08
	bl       Sub_0205433C             ; 02056098 a7f8ffeb
	bl       Sub_020542B4             ; 0205609C 84f8ffeb
	mov      r4, #0                   ; 020560A0 0040a0e3
	mov      r0, r4                   ; 020560A4 0400a0e1
	mov      r2, r6                   ; 020560A8 0620a0e1
	mov      r1, #0x35                ; 020560AC 3510a0e3
	bl       Sub_020542DC             ; 020560B0 89f8ffeb
	mov      r0, r7                   ; 020560B4 0700a0e1
	mov      r2, r5                   ; 020560B8 0520a0e1
	str      r4, [sp]                 ; 020560BC 00408de5
	mov      r3, r4                   ; 020560C0 0430a0e1
	mov      r1, #1                   ; 020560C4 0110a0e3
	bl       Sub_02055D04             ; 020560C8 0dffffeb
	mov      r4, r0                   ; 020560CC 0040a0e1
	bl       Sub_02054388             ; 020560D0 acf8ffeb
	mov      r0, r4                   ; 020560D4 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020560D8 f880bde8


Sub_020560DC::
; Uses multiply instructions
; Contains a loop
; arm at 0x020560DC, 0x17C bytes
; calls: Sub_02055FE0, Sub_0205113C, Sub_02051600, Sub_020517D4, Sub_02056080
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020560DC f84f2de9
	sub      sp, sp, #0x10            ; 020560E0 10d04de2
	ldr      r2, [pc, #0x164]         ; 020560E4 64219fe5
	mov      r1, #0                   ; 020560E8 0010a0e3
	str      r1, [sp, #0xc]           ; 020560EC 0c108de5
	ldr      r8, [r2, #0x80]          ; 020560F0 808092e5
	ldr      r4, [r2, #0x78]          ; 020560F4 784092e5
	str      r1, [sp]                 ; 020560F8 00108de5
	ldr      r5, [r2, #0x7c]          ; 020560FC 7c5092e5
	umull    r3, r1, r8, r4           ; 02056100 983481e0
	mla      r1, r8, r5, r1           ; 02056104 981521e0
	ldr      r7, [r2, #0x84]          ; 02056108 847092e5
	ldr      r6, [r2, #0x88]          ; 0205610C 886092e5
	mla      r1, r7, r4, r1           ; 02056110 971421e0
	ldr      r4, [r2, #0x8c]          ; 02056114 8c4092e5
	adds     sl, r6, r3               ; 02056118 03a096e0
	adc      fp, r4, r1               ; 0205611C 01b0a4e0
	umull    r3, r1, r8, sl           ; 02056120 983a81e0
	mla      r1, r8, fp, r1           ; 02056124 981b21e0
	str      sl, [r2, #0x78]          ; 02056128 78a082e5
	mla      r1, r7, sl, r1           ; 0205612C 971a21e0
	mov      r5, #0                   ; 02056130 0050a0e3
	adds     r6, r6, r3               ; 02056134 036096e0
	str      fp, [r2, #0x7c]          ; 02056138 7cb082e5
	lsl      r7, r5, #0x10            ; 0205613C 0578a0e1
	adc      r4, r4, r1               ; 02056140 0140a4e0
	lsl      r3, r5, #0x10            ; 02056144 0538a0e1
	orr      r7, r7, fp, lsr #16      ; 02056148 2b7887e1
	str      r6, [r2, #0x78]          ; 0205614C 786082e5
	orr      r3, r3, r4, lsr #16      ; 02056150 243883e1
	add      r1, sp, #0xc             ; 02056154 0c108de2
	mov      sl, r0                   ; 02056158 00a0a0e1
	str      r4, [r2, #0x7c]          ; 0205615C 7c4082e5
	strh     r7, [sp, #6]             ; 02056160 b670cde1
	strh     r3, [sp, #8]             ; 02056164 b830cde1
	bl       Sub_02055FE0             ; 02056168 9cffffeb
	cmp      r0, #0                   ; 0205616C 000050e3
	ldrne    r0, [sp, #0xc]           ; 02056170 0c009d15
	addne    sp, sp, #0x10            ; 02056174 10d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02056178 f88fbd18
	mov      r0, #1                   ; 0205617C 0100a0e3
	ldr      r6, [pc, #0xcc]          ; 02056180 cc609fe5
	strb     r0, [sp, #4]             ; 02056184 0400cde5
	strb     r0, [sp, #5]             ; 02056188 0500cde5
	mov      r8, r5                   ; 0205618C 0580a0e1
	add      fp, sp, #6               ; 02056190 06b08de2
	add      r7, sp, #4               ; 02056194 04708de2
.loc_02056198:
	mov      sb, r8                   ; 02056198 0890a0e1
	mvn      r4, #0                   ; 0205619C 0040e0e3
.loc_020561A0:
	ldrb     r0, [r7, sb]             ; 020561A0 0900d7e7
	cmp      r0, #0                   ; 020561A4 000050e3
	beq      .loc_0205621C            ; 020561A8 1b00000a
	ldr      r0, [r6, sb, lsl #2]     ; 020561AC 090196e7
	cmp      r0, #0                   ; 020561B0 000050e3
	beq      .loc_020561C4            ; 020561B4 0200000a
	bl       Sub_0205113C             ; 020561B8 dfebffeb
	movs     r5, r0                   ; 020561BC 0050b0e1
	bne      .loc_020561CC            ; 020561C0 0100001a
.loc_020561C4:
	strb     r8, [r7, sb]             ; 020561C4 0980c7e7
	b        .loc_0205621C            ; 020561C8 130000ea
.loc_020561CC:
	bl       Sub_02051600             ; 020561CC 0bedffeb
	cmp      r0, #0                   ; 020561D0 000050e3
	bne      .loc_020561EC            ; 020561D4 0400001a
	mov      r0, r5                   ; 020561D8 0500a0e1
	bl       Sub_020517D4             ; 020561DC 7cedffeb
	cmp      r0, #0                   ; 020561E0 000050e3
	strbeq   r8, [r7, sb]             ; 020561E4 0980c707
	beq      .loc_0205621C            ; 020561E8 0b00000a
.loc_020561EC:
	lsl      r0, sb, #1               ; 020561EC 8900a0e1
	ldrh     r2, [fp, r0]             ; 020561F0 b0209be1
	ldr      r1, [r6, sb, lsl #2]     ; 020561F4 091196e7
	mov      r0, sl                   ; 020561F8 0a00a0e1
	bl       Sub_02056080             ; 020561FC 9fffffeb
	str      r0, [sp, #0xc]           ; 02056200 0c008de5
	cmp      r0, #0                   ; 02056204 000050e3
	beq      .loc_02056214            ; 02056208 0100000a
	cmp      r0, r4                   ; 0205620C 040050e1
	bne      .loc_0205623C            ; 02056210 0900001a
.loc_02056214:
	cmp      r0, r4                   ; 02056214 040050e1
	strbeq   r8, [r7, sb]             ; 02056218 0980c707
.loc_0205621C:
	add      sb, sb, #1               ; 0205621C 019089e2
	cmp      sb, #2                   ; 02056220 020059e3
	blt      .loc_020561A0            ; 02056224 ddffffba
	ldr      r0, [sp]                 ; 02056228 00009de5
	add      r0, r0, #1               ; 0205622C 010080e2
	str      r0, [sp]                 ; 02056230 00008de5
	cmp      r0, #3                   ; 02056234 030050e3
	blt      .loc_02056198            ; 02056238 d6ffffba
.loc_0205623C:
	ldr      r0, [sp, #0xc]           ; 0205623C 0c009de5
	cmn      r0, #1                   ; 02056240 010070e3
	moveq    r0, #0                   ; 02056244 0000a003
	add      sp, sp, #0x10            ; 02056248 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205624C f88fbde8
	.word    0x02164F88          ; 02056250
	.word    0x02164FF8          ; 02056254


Sub_02056258::
; Leaf function (calls nothing)
; arm at 0x02056258, 0x14 bytes
; called from 1 known site(s)
	.arm
	tst      r0, #2                   ; 02056258 020010e3
	asr      r0, r0, #2               ; 0205625C 4001a0e1
	addeq    r0, r0, #0x19            ; 02056260 19008002
	and      r0, r0, #0xff            ; 02056264 ff0000e2
	bx       lr                       ; 02056268 1eff2fe1


Sub_0205626C::
; References strings: "!SDWWayport2FREESPOTNINTENDOWFC"
; Uses multiply instructions
; Contains a loop
; arm at 0x0205626C, 0x2E8 bytes
; calls: DcacheInvalidateRange, MiCpuCopy8, Memcpy_0201C228, Memcpy_0201C2A8, Memcpy_0201A4B0, Sub_0201A594, MiCpuFill8, Sub_02056258
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0205626C f0472de9
	sub      sp, sp, #8               ; 02056270 08d04de2
	ldr      r7, [pc, #0x2cc]         ; 02056274 cc729fe5
	mov      r6, r0                   ; 02056278 0060a0e1
	ldr      r0, [r7]                 ; 0205627C 000097e5
	mov      r1, #0x400               ; 02056280 011ba0e3
	add      r0, r0, #0xf00           ; 02056284 0f0c80e2
	bl       DcacheInvalidateRange    ; 02056288 a3bffeeb
	ldrh     r0, [r6, #2]             ; 0205628C b200d6e1
	cmp      r0, #0                   ; 02056290 000050e3
	ldrheq   r0, [r6, #8]             ; 02056294 b800d601
	cmpeq    r0, #5                   ; 02056298 05005003
	bne      .loc_0205650C            ; 0205629C 9a00001a
	ldrh     r0, [r6, #0xe]           ; 020562A0 be00d6e1
	mov      r5, #0                   ; 020562A4 0050a0e3
	cmp      r0, #0                   ; 020562A8 000050e3
	bls      .loc_0205650C            ; 020562AC 9600009a
.loc_020562B0:
	add      r0, r6, r5, lsl #2       ; 020562B0 050186e0
	ldr      r0, [r0, #0x10]          ; 020562B4 100090e5
	ldrb     r1, [r0, #0x4a]          ; 020562B8 4a10d0e5
	add      r1, r1, #0x10            ; 020562BC 101081e2
	cmp      r1, #0x80                ; 020562C0 800051e3
	ldrheq   r1, [r0, #0x40]          ; 020562C4 b014d001
	cmpeq    r1, #1                   ; 020562C8 01005103
	ldreq    r2, [r0, #0x44]          ; 020562CC 44209005
	ldreq    r1, [pc, #0x274]         ; 020562D0 74129f05
	cmpeq    r2, r1                   ; 020562D4 01005201
	bne      .loc_020564FC            ; 020562D8 8700001a
	ldr      r1, [r7]                 ; 020562DC 001097e5
	mov      r8, #0                   ; 020562E0 0080a0e3
	add      r3, r1, #0x1000          ; 020562E4 013a81e2
	ldr      r2, [r3, #0xa88]         ; 020562E8 882a93e5
	mov      r4, r8                   ; 020562EC 0840a0e1
	cmp      r2, #0                   ; 020562F0 000052e3
	bls      .loc_02056324            ; 020562F4 0a00009a
	ldrh     sb, [r0, #0x48]          ; 020562F8 b894d0e1
.loc_020562FC:
	add      r2, r1, r4, lsl #1       ; 020562FC 842081e0
	add      r2, r2, #0x1a00          ; 02056300 1a2c82e2
	ldrh     r2, [r2, #0x68]          ; 02056304 b826d2e1
	cmp      r2, sb                   ; 02056308 090052e1
	moveq    r8, #1                   ; 0205630C 0180a003
	beq      .loc_02056324            ; 02056310 0300000a
	ldr      r2, [r3, #0xa88]         ; 02056314 882a93e5
	add      r4, r4, #1               ; 02056318 014084e2
	cmp      r4, r2                   ; 0205631C 020054e1
	blo      .loc_020562FC            ; 02056320 f5ffff3a
.loc_02056324:
	cmp      r8, #1                   ; 02056324 010058e3
	beq      .loc_020564FC            ; 02056328 7300000a
	ldr      r1, [r7]                 ; 0205632C 001097e5
	mov      r4, #0x70                ; 02056330 7040a0e3
	add      r2, r1, #0x1000          ; 02056334 012a81e2
	add      r1, r1, #0x348           ; 02056338 d21f81e2
	ldr      r2, [r2, #0xa8c]         ; 0205633C 8c2a92e5
	add      r1, r1, #0x1000          ; 02056340 011a81e2
	mla      r1, r2, r4, r1           ; 02056344 921421e0
	mov      r2, r4                   ; 02056348 0420a0e1
	add      r0, r0, #0x50            ; 0205634C 500080e2
	bl       MiCpuCopy8               ; 02056350 6ac7feeb
	add      r8, sp, #0               ; 02056354 00808de2
	mov      sb, #4                   ; 02056358 0490a0e3
	; string "!SDWWayport2FREESPOTNINTENDOWFC"
	ldr      r0, [pc, #0x1ec]         ; 0205635C ec019fe5
	mov      r1, r8                   ; 02056360 0810a0e1
	mov      r2, sb                   ; 02056364 0920a0e1
	bl       MiCpuCopy8               ; 02056368 64c7feeb
	add      r0, r6, r5, lsl #2       ; 0205636C 050186e0
	ldr      r0, [r0, #0x10]          ; 02056370 100090e5
	mov      r2, sb                   ; 02056374 0920a0e1
	add      r1, sp, #4               ; 02056378 04108de2
	add      r0, r0, #6               ; 0205637C 060080e2
	bl       MiCpuCopy8               ; 02056380 5ec7feeb
	ldr      r0, [r7]                 ; 02056384 000097e5
	mov      r1, r8                   ; 02056388 0810a0e1
	add      r0, r0, #0x96            ; 0205638C 960080e2
	mov      r2, #8                   ; 02056390 0820a0e3
	add      r0, r0, #0x1c00          ; 02056394 070b80e2
	bl       Memcpy_0201C228          ; 02056398 a217ffeb
	ldr      r3, [r7]                 ; 0205639C 003097e5
	mov      r2, r4                   ; 020563A0 0420a0e1
	add      r0, r3, #0x348           ; 020563A4 d20f83e2
	add      r8, r0, #0x1000          ; 020563A8 018a80e2
	add      r0, r3, #0x1000          ; 020563AC 010a83e2
	ldr      r1, [r0, #0xa8c]         ; 020563B0 8c1a90e5
	add      r0, r3, #0x96            ; 020563B4 960083e2
	mul      r3, r1, r4               ; 020563B8 910403e0
	add      r1, r8, r3               ; 020563BC 031088e0
	add      r0, r0, #0x1c00          ; 020563C0 070b80e2
	add      r3, r8, r3               ; 020563C4 033088e0
	bl       Memcpy_0201C2A8          ; 020563C8 b617ffeb
	ldr      r2, [r7]                 ; 020563CC 002097e5
	mov      r8, #0x6e                ; 020563D0 6e80a0e3
	add      r0, r2, #0x348           ; 020563D4 d20f82e2
	add      sl, r0, #0x1000          ; 020563D8 01aa80e2
	add      r0, r2, #0x1000          ; 020563DC 010a82e2
	ldr      r1, [r0, #0xa8c]         ; 020563E0 8c1a90e5
	add      r0, r2, #0x96            ; 020563E4 960082e2
	mul      sb, r1, r4               ; 020563E8 910409e0
	add      r1, r2, #0x294           ; 020563EC a51f82e2
	add      r0, r0, #0x1a00          ; 020563F0 1a0c80e2
	add      r1, r1, #0x1800          ; 020563F4 061b81e2
	add      r2, sl, sb               ; 020563F8 09208ae0
	mov      r3, r8                   ; 020563FC 0830a0e1
	bl       Memcpy_0201A4B0          ; 02056400 2a10ffeb
	ldr      r0, [r7]                 ; 02056404 000097e5
	add      r1, sl, sb               ; 02056408 09108ae0
	add      r0, r0, #0x96            ; 0205640C 960080e2
	mov      r2, r8                   ; 02056410 0820a0e1
	add      r0, r0, #0x1a00          ; 02056414 1a0c80e2
	bl       Sub_0201A594             ; 02056418 5d10ffeb
	ldr      r8, [r7]                 ; 0205641C 008097e5
	add      r1, r8, #0x1000          ; 02056420 011a88e2
	ldr      r2, [r1, #0xa8c]         ; 02056424 8c2a91e5
	mul      r1, r2, r4               ; 02056428 920401e0
	add      r2, r8, r1               ; 0205642C 012088e0
	add      r2, r2, #0x1300          ; 02056430 132c82e2
	ldrh     r2, [r2, #0xb6]          ; 02056434 b62bd2e1
	cmp      r0, r2                   ; 02056438 020050e1
	cmpne    r2, #0                   ; 0205643C 00005213
	beq      .loc_02056460            ; 02056440 0600000a
	add      r0, r8, #0x348           ; 02056444 d20f88e2
	add      r0, r0, #0x1000          ; 02056448 010a80e2
	mov      r2, r4                   ; 0205644C 0420a0e1
	add      r0, r0, r1               ; 02056450 010080e0
	mov      r1, #0                   ; 02056454 0010a0e3
	bl       MiCpuFill8               ; 02056458 cac6feeb
	b        .loc_020564FC            ; 0205645C 260000ea
.loc_02056460:
	add      r0, r6, r5, lsl #2       ; 02056460 050186e0
	ldr      r0, [r0, #0x10]          ; 02056464 100090e5
	ldrh     r0, [r0, #2]             ; 02056468 b200d0e1
	and      r0, r0, #0xff            ; 0205646C ff0000e2
	bl       Sub_02056258             ; 02056470 78ffffeb
	add      r1, r8, #0x1000          ; 02056474 011a88e2
	ldr      r1, [r1, #0xa8c]         ; 02056478 8c1a91e5
	ldr      r3, [pc, #0xc4]          ; 0205647C c4309fe5
	add      r1, r8, r1, lsl #1       ; 02056480 811088e0
	add      r1, r1, #0x1a00          ; 02056484 1a1c81e2
	strh     r0, [r1, #0x48]          ; 02056488 b804c1e1
	ldr      r2, [r3]                 ; 0205648C 002093e5
	add      r1, r6, r5, lsl #2       ; 02056490 051186e0
	add      r0, r2, #0x1000          ; 02056494 010a82e2
	ldr      r1, [r1, #0x10]          ; 02056498 101091e5
	ldr      r0, [r0, #0xa8c]         ; 0205649C 8c0a90e5
	ldrh     r1, [r1, #0x48]          ; 020564A0 b814d1e1
	add      r0, r2, r0, lsl #1       ; 020564A4 800082e0
	add      r0, r0, #0x1a00          ; 020564A8 1a0c80e2
	strh     r1, [r0, #0x68]          ; 020564AC b816c0e1
	ldr      r0, [r3]                 ; 020564B0 000093e5
	add      r2, r0, #0x1000          ; 020564B4 012a80e2
	ldr      r0, [r2, #0xa8c]         ; 020564B8 8c0a92e5
	add      r0, r0, #1               ; 020564BC 010080e2
	lsr      r1, r0, #0x1f            ; 020564C0 a01fa0e1
	rsb      r0, r1, r0, lsl #28      ; 020564C4 000e61e0
	add      r0, r1, r0, ror #28      ; 020564C8 600e81e0
	str      r0, [r2, #0xa8c]         ; 020564CC 8c0a82e5
	ldr      r0, [r3]                 ; 020564D0 000093e5
	add      r0, r0, #0x1000          ; 020564D4 010a80e2
	ldr      r1, [r0, #0xa88]         ; 020564D8 881a90e5
	add      r1, r1, #1               ; 020564DC 011081e2
	str      r1, [r0, #0xa88]         ; 020564E0 881a80e5
	ldr      r0, [r3]                 ; 020564E4 000093e5
	add      r0, r0, #0x1000          ; 020564E8 010a80e2
	ldr      r1, [r0, #0xa88]         ; 020564EC 881a90e5
	cmp      r1, #0x10                ; 020564F0 100051e3
	movgt    r1, #0x10                ; 020564F4 1010a0c3
	strgt    r1, [r0, #0xa88]         ; 020564F8 881a80c5
.loc_020564FC:
	ldrh     r0, [r6, #0xe]           ; 020564FC be00d6e1
	add      r5, r5, #1               ; 02056500 015085e2
	cmp      r5, r0                   ; 02056504 000055e1
	blo      .loc_020562B0            ; 02056508 68ffff3a
.loc_0205650C:
	ldr      r1, [pc, #0x34]          ; 0205650C 34109fe5
	mov      r2, #2                   ; 02056510 0220a0e3
	ldr      r0, [r1]                 ; 02056514 000091e5
	add      r0, r0, #0x1000          ; 02056518 010a80e2
	str      r2, [r0, #0xa90]         ; 0205651C 902a80e5
	ldr      r0, [r1]                 ; 02056520 000091e5
	add      r0, r0, #0x1000          ; 02056524 010a80e2
	ldr      r1, [r0, #0x344]         ; 02056528 441390e5
	cmp      r1, #0                   ; 0205652C 000051e3
	addeq    sp, sp, #8               ; 02056530 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02056534 f087bd08
	mov      r0, r6                   ; 02056538 0600a0e1
	blx      r1                       ; 0205653C 31ff2fe1
	add      sp, sp, #8               ; 02056540 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02056544 f087bde8
	.word    0x02167140          ; 02056548
	.word    0x00000857          ; 0205654C
	; ptr to string "!SDWWayport2FREESPOTNINTENDOWFC"
	.word    0x0211C2E0          ; 02056550


Thunk_02056554::
; Thunk/veneer: forwards control to another routine
; arm at 0x02056554, 0xC bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc]                 ; 02056554 00009fe5
	bx       lr                       ; 02056558 1eff2fe1
	.word    0x00001DA0          ; 0205655C


Sub_02056560::
; General logic (not yet identified)
; arm at 0x02056560, 0x84 bytes
; calls: Thunk_02056554, MiCpuFill8, Memcpy_0201A46C, Thunk_02012594
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02056560 f8402de9
	movs     r6, r1                   ; 02056564 0160b0e1
	mov      r5, r2                   ; 02056568 0250a0e1
	mvneq    r0, #0                   ; 0205656C 0000e003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02056570 f880bd08
	ldr      r7, [pc, #0x60]          ; 02056574 60709fe5
	str      r0, [r7]                 ; 02056578 000087e5
	bl       Thunk_02056554           ; 0205657C f4ffffeb
	mov      r2, r0                   ; 02056580 0020a0e1
	mov      r4, #0                   ; 02056584 0040a0e3
	ldr      r0, [r7]                 ; 02056588 000097e5
	mov      r1, r4                   ; 0205658C 0410a0e1
	bl       MiCpuFill8               ; 02056590 7cc6feeb
	ldr      r0, [r7]                 ; 02056594 000097e5
	ldr      r1, [pc, #0x40]          ; 02056598 40109fe5
	add      r0, r0, #0x1000          ; 0205659C 010a80e2
	str      r4, [r0, #0xa90]         ; 020565A0 904a80e5
	ldr      r0, [r7]                 ; 020565A4 000097e5
	add      r0, r0, #0x1a00          ; 020565A8 1a0c80e2
	strh     r4, [r0, #0x94]          ; 020565AC b449c0e1
	ldr      r0, [r7]                 ; 020565B0 000097e5
	add      r0, r0, #0x96            ; 020565B4 960080e2
	add      r0, r0, #0x1a00          ; 020565B8 1a0c80e2
	bl       Memcpy_0201A46C          ; 020565BC aa0fffeb
	ldr      r0, [r7]                 ; 020565C0 000097e5
	mov      r1, r6                   ; 020565C4 0610a0e1
	mov      r2, r5                   ; 020565C8 0520a0e1
	bl       Thunk_02012594           ; 020565CC f0effeeb
	cmp      r0, #2                   ; 020565D0 020050e3
	moveq    r0, r4                   ; 020565D4 0400a001
	pop      {r3, r4, r5, r6, r7, pc} ; 020565D8 f880bde8
	.word    0x02167140          ; 020565DC
	.word    0x0000A001          ; 020565E0


Sub_020565E4::
; General logic (not yet identified)
; arm at 0x020565E4, 0x40 bytes
; calls: Sub_02012648
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020565E4 10402de9
	cmp      r0, #0                   ; 020565E8 000050e3
	mvneq    r0, #0                   ; 020565EC 0000e003
	popeq    {r4, pc}                 ; 020565F0 1080bd08
	ldr      r2, [pc, #0x24]          ; 020565F4 24209fe5
	mov      r3, #3                   ; 020565F8 0330a0e3
	ldr      r1, [r2]                 ; 020565FC 001092e5
	mov      r4, #0                   ; 02056600 0040a0e3
	add      r1, r1, #0x1000          ; 02056604 011a81e2
	str      r3, [r1, #0xa90]         ; 02056608 903a81e5
	str      r4, [r2]                 ; 0205660C 004082e5
	bl       Sub_02012648             ; 02056610 0cf0feeb
	cmp      r0, #2                   ; 02056614 020050e3
	moveq    r0, r4                   ; 02056618 0400a001
	pop      {r4, pc}                 ; 0205661C 1080bde8
	.word    0x02167140          ; 02056620


Sub_02056624::
; General logic (not yet identified)
; arm at 0x02056624, 0xB8 bytes
; calls: CacheMpu_020120A0, Sub_020121E8, MiCpuFill8, Sub_02012874
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02056624 70402de9
	movs     r6, r0                   ; 02056628 0060b0e1
	mvneq    r0, #0                   ; 0205662C 0000e003
	popeq    {r4, r5, r6, pc}         ; 02056630 7080bd08
	ldr      r4, [pc, #0x98]          ; 02056634 98409fe5
	mov      r1, #0x400               ; 02056638 011ba0e3
	ldr      r0, [r4]                 ; 0205663C 000094e5
	add      r2, r0, #0xf00           ; 02056640 0f2c80e2
	add      r0, r0, #0x1000          ; 02056644 010a80e2
	str      r2, [r0, #0x300]         ; 02056648 002380e5
	ldr      r0, [r4]                 ; 0205664C 000094e5
	add      r0, r0, #0x1300          ; 02056650 130c80e2
	strh     r1, [r0, #4]             ; 02056654 b410c0e1
	bl       CacheMpu_020120A0        ; 02056658 90eefeeb
	ldr      r1, [r4]                 ; 0205665C 001094e5
	add      r1, r1, #0x1300          ; 02056660 131c81e2
	strh     r0, [r1, #6]             ; 02056664 b600c1e1
	bl       Sub_020121E8             ; 02056668 deeefeeb
	ldr      r1, [r4]                 ; 0205666C 001094e5
	mov      r5, #1                   ; 02056670 0150a0e3
	add      r1, r1, #0x1300          ; 02056674 131c81e2
	strh     r0, [r1, #8]             ; 02056678 b800c1e1
	ldr      r0, [r4]                 ; 0205667C 000094e5
	mov      r1, #0xff                ; 02056680 ff10a0e3
	add      r0, r0, #0x1300          ; 02056684 130c80e2
	strh     r5, [r0, #0x10]          ; 02056688 b051c0e1
	ldr      r0, [r4]                 ; 0205668C 000094e5
	mov      r2, #6                   ; 02056690 0620a0e3
	add      r0, r0, #0xa             ; 02056694 0a0080e2
	add      r0, r0, #0x1300          ; 02056698 130c80e2
	bl       MiCpuFill8               ; 0205669C 39c6feeb
	ldr      r1, [r4]                 ; 020566A0 001094e5
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 020566A4 2c009fe5
	add      r1, r1, #0x1000          ; 020566A8 011a81e2
	str      r6, [r1, #0x344]         ; 020566AC 446381e5
	ldr      r1, [r4]                 ; 020566B0 001094e5
	add      r1, r1, #0x1000          ; 020566B4 011a81e2
	str      r5, [r1, #0xa90]         ; 020566B8 905a81e5
	ldr      r1, [r4]                 ; 020566BC 001094e5
	add      r1, r1, #0x1300          ; 020566C0 131c81e2
	bl       Sub_02012874             ; 020566C4 6af0feeb
	cmp      r0, #2                   ; 020566C8 020050e3
	moveq    r0, #0                   ; 020566CC 0000a003
	pop      {r4, r5, r6, pc}         ; 020566D0 7080bde8
	.word    0x02167140          ; 020566D4
	; func pointer -> Sub_0205626C
	.word    0x0205626C          ; 020566D8


Sub_020566DC::
; General logic (not yet identified)
; arm at 0x020566DC, 0x38 bytes
; calls: Sub_020129C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020566DC 08402de9
	cmp      r0, #0                   ; 020566E0 000050e3
	mvneq    r0, #0                   ; 020566E4 0000e003
	popeq    {r3, pc}                 ; 020566E8 0880bd08
	ldr      r1, [pc, #0x1c]          ; 020566EC 1c109fe5
	mov      r2, #2                   ; 020566F0 0220a0e3
	ldr      r1, [r1]                 ; 020566F4 001091e5
	add      r1, r1, #0x1000          ; 020566F8 011a81e2
	str      r2, [r1, #0xa90]         ; 020566FC 902a81e5
	bl       Sub_020129C4             ; 02056700 aff0feeb
	cmp      r0, #2                   ; 02056704 020050e3
	moveq    r0, #0                   ; 02056708 0000a003
	pop      {r3, pc}                 ; 0205670C 0880bde8
	.word    0x02167140          ; 02056710


Sub_02056714::
; Uses multiply instructions
; arm at 0x02056714, 0x9C bytes
; calls: MiCpuFill8, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02056714 f8402de9
	ldr      r7, [pc, #0x8c]          ; 02056718 8c709fe5
	mov      r6, r0                   ; 0205671C 0060a0e1
	ldr      r0, [r7]                 ; 02056720 000097e5
	mov      r5, r1                   ; 02056724 0150a0e1
	add      r0, r0, #0x1000          ; 02056728 010a80e2
	ldr      r1, [r0, #0xa90]         ; 0205672C 901a90e5
	cmp      r1, #2                   ; 02056730 020051e3
	mvnne    r0, #0                   ; 02056734 0000e013
	popne    {r3, r4, r5, r6, r7, pc} ; 02056738 f880bd18
	cmp      r6, #0                   ; 0205673C 000056e3
	blt      .loc_02056750            ; 02056740 020000ba
	ldr      r0, [r0, #0xa88]         ; 02056744 880a90e5
	cmp      r6, r0                   ; 02056748 000056e1
	blt      .loc_02056758            ; 0205674C 010000ba
.loc_02056750:
	mvn      r0, #0                   ; 02056750 0000e0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02056754 f880bde8
.loc_02056758:
	mov      r4, #0                   ; 02056758 0040a0e3
	mov      r0, r5                   ; 0205675C 0500a0e1
	mov      r1, r4                   ; 02056760 0410a0e1
	mov      r2, #0x78                ; 02056764 7820a0e3
	bl       MiCpuFill8               ; 02056768 06c6feeb
	mov      r0, #1                   ; 0205676C 0100a0e3
	str      r0, [r5]                 ; 02056770 000085e5
	ldr      r0, [r7]                 ; 02056774 000097e5
	mov      r2, #0x70                ; 02056778 7020a0e3
	add      r0, r0, r6, lsl #1       ; 0205677C 860080e0
	add      r0, r0, #0x1a00          ; 02056780 1a0c80e2
	ldrh     r0, [r0, #0x48]          ; 02056784 b804d0e1
	add      r1, r5, #6               ; 02056788 061085e2
	strh     r0, [r5, #4]             ; 0205678C b400c5e1
	ldr      r0, [r7]                 ; 02056790 000097e5
	add      r0, r0, #0x348           ; 02056794 d20f80e2
	add      r0, r0, #0x1000          ; 02056798 010a80e2
	mla      r0, r6, r2, r0           ; 0205679C 960220e0
	bl       MiCpuCopy8               ; 020567A0 56c6feeb
	mov      r0, r4                   ; 020567A4 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020567A8 f880bde8
	.word    0x02167140          ; 020567AC


Sub_020567B0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020567B0, 0xA8 bytes
; calls: MiCpuFill8, Sub_02056714
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020567B0 f0412de9
	ldr      r1, [pc, #0x98]          ; 020567B4 98109fe5
	mov      r5, r0                   ; 020567B8 0050a0e1
	ldr      r1, [r1]                 ; 020567BC 001091e5
	add      r1, r1, #0x1000          ; 020567C0 011a81e2
	ldr      r1, [r1, #0xa90]         ; 020567C4 901a91e5
	cmp      r1, #2                   ; 020567C8 020051e3
	mvnne    r0, #0                   ; 020567CC 0000e013
	popne    {r4, r5, r6, r7, r8, pc} ; 020567D0 f081bd18
	mov      r6, #0                   ; 020567D4 0060a0e3
	mov      r1, r6                   ; 020567D8 0610a0e1
	mov      r2, #0x780               ; 020567DC 1e2da0e3
	bl       MiCpuFill8               ; 020567E0 e8c5feeb
	mov      r4, r6                   ; 020567E4 0640a0e1
	mov      r0, #0x78                ; 020567E8 7800a0e3
.loc_020567EC:
	mul      r1, r6, r0               ; 020567EC 960001e0
	add      r6, r6, #1               ; 020567F0 016086e2
	str      r4, [r5, r1]             ; 020567F4 014085e7
	cmp      r6, #0x10                ; 020567F8 100056e3
	blt      .loc_020567EC            ; 020567FC faffffba
	ldr      r8, [pc, #0x4c]          ; 02056800 4c809fe5
	ldr      r0, [r8]                 ; 02056804 000098e5
	add      r0, r0, #0x1000          ; 02056808 010a80e2
	ldr      r0, [r0, #0xa88]         ; 0205680C 880a90e5
	cmp      r0, #0                   ; 02056810 000050e3
	ble      .loc_0205684C            ; 02056814 0c0000da
	mov      r6, #0x78                ; 02056818 7860a0e3
	mvn      r7, #0                   ; 0205681C 0070e0e3
.loc_02056820:
	mla      r1, r4, r6, r5           ; 02056820 945621e0
	mov      r0, r4                   ; 02056824 0400a0e1
	bl       Sub_02056714             ; 02056828 b9ffffeb
	cmp      r0, r7                   ; 0205682C 070050e1
	beq      .loc_0205684C            ; 02056830 0500000a
	ldr      r0, [r8]                 ; 02056834 000098e5
	add      r4, r4, #1               ; 02056838 014084e2
	add      r0, r0, #0x1000          ; 0205683C 010a80e2
	ldr      r0, [r0, #0xa88]         ; 02056840 880a90e5
	cmp      r4, r0                   ; 02056844 000054e1
	blt      .loc_02056820            ; 02056848 f4ffffba
.loc_0205684C:
	mov      r0, #0                   ; 0205684C 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02056850 f081bde8
	.word    0x02167140          ; 02056854


Sub_02056858::
; Uses multiply instructions
; Contains a loop
; arm at 0x02056858, 0x160 bytes
; calls: Sub_02057E00, Sub_02057EA8, Sub_020594E8, WifiNet_02056A5C, WifiNet_02056AD8, Sub_02056B68, Sub_02056DD0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02056858 f0412de9
	mov      r7, r0                   ; 0205685C 0070a0e1
	mov      r0, #0x10                ; 02056860 1000a0e3
	mvn      r5, #0                   ; 02056864 0050e0e3
	bl       Sub_02057E00             ; 02056868 640500eb
	mov      r4, #1                   ; 0205686C 0140a0e3
	mov      r6, r0                   ; 02056870 0060a0e1
	mov      r0, r4                   ; 02056874 0400a0e1
	bl       Sub_02057E00             ; 02056878 600500eb
	ldrb     r1, [r0, #0xb]           ; 0205687C 0b10d0e5
	bic      r1, r1, #0xf             ; 02056880 0f10c1e3
	orr      r1, r1, #1               ; 02056884 011081e3
	strb     r1, [r0, #0xb]           ; 02056888 0b10c0e5
	bl       Sub_02057EA8             ; 0205688C 850500eb
	cmp      r0, #3                   ; 02056890 030050e3
	beq      .loc_020568AC            ; 02056894 0400000a
	cmp      r0, #4                   ; 02056898 040050e3
	beq      .loc_02056900            ; 0205689C 1700000a
	cmp      r0, #5                   ; 020568A0 050050e3
	beq      .loc_0205694C            ; 020568A4 2800000a
	pop      {r4, r5, r6, r7, r8, pc} ; 020568A8 f081bde8
.loc_020568AC:
	ldrh     r1, [r7, #0xa]           ; 020568AC ba10d7e1
	ldrb     r4, [r6, #0xd11]         ; 020568B0 114dd6e5
	cmp      r1, #0                   ; 020568B4 000051e3
	ldrbne   r0, [r7, #0xc]           ; 020568B8 0c00d715
	cmpne    r0, #0                   ; 020568BC 00005013
	bne      .loc_020568D0            ; 020568C0 0200001a
	ldrh     r0, [r7, #0x36]          ; 020568C4 b603d7e1
	bl       Sub_020594E8             ; 020568C8 060b00eb
	b        .loc_02056990            ; 020568CC 2f0000ea
.loc_020568D0:
	cmp      r1, #1                   ; 020568D0 010051e3
	cmpeq    r0, #0x20                ; 020568D4 20005003
	bne      .loc_020568FC            ; 020568D8 0700001a
	ldrh     r0, [r7, #0x36]          ; 020568DC b603d7e1
	bl       Sub_020594E8             ; 020568E0 000b00eb
.loc_020568E4:
	ldrb     r1, [r6, #0xd10]         ; 020568E4 101dd6e5
	mov      r0, r7                   ; 020568E8 0700a0e1
	add      r2, r6, #0x300           ; 020568EC 032c86e2
	bl       WifiNet_02056A5C         ; 020568F0 590000eb
	mov      r5, r0                   ; 020568F4 0050a0e1
	b        .loc_02056990            ; 020568F8 240000ea
.loc_020568FC:
	b        .loc_020568E4            ; 020568FC f8ffffea
.loc_02056900:
	ldrb     r2, [r6, #0xd0f]         ; 02056900 0f2dd6e5
	mov      r1, #0xc0                ; 02056904 c010a0e3
	mov      r0, r7                   ; 02056908 0700a0e1
	mla      r1, r2, r1, r6           ; 0205690C 926121e0
	add      r1, r1, #0x400           ; 02056910 011b81e2
	ldrh     r2, [r1, #0xa6]          ; 02056914 b62ad1e1
	mov      r1, r6                   ; 02056918 0610a0e1
	sub      r2, r2, #1               ; 0205691C 012042e2
	and      r4, r2, #0xff            ; 02056920 ff4002e2
	bl       WifiNet_02056AD8         ; 02056924 6b0000eb
	movs     r5, r0                   ; 02056928 0050b0e1
	bmi      .loc_02056990            ; 0205692C 1700004a
	ldrb     r1, [r6, #0xd0f]         ; 02056930 0f1dd6e5
	add      r0, r6, #0x47            ; 02056934 470086e2
	add      r2, r0, #0x400           ; 02056938 012b80e2
	ldrb     r0, [r2, r1, lsl #2]     ; 0205693C 0101d2e7
	orr      r0, r0, #0x80            ; 02056940 800080e3
	strb     r0, [r2, r1, lsl #2]     ; 02056944 0101c2e7
	b        .loc_02056990            ; 02056948 100000ea
.loc_0205694C:
	ldrb     r0, [r6, #0xd0f]         ; 0205694C 0f0dd6e5
	add      r1, r6, #0x300           ; 02056950 031c86e2
	mov      r8, #0x24                ; 02056954 2480a0e3
	mla      r2, r0, r8, r1           ; 02056958 901822e0
	mov      r1, r4                   ; 0205695C 0410a0e1
	mov      r0, r7                   ; 02056960 0700a0e1
	ldrb     r4, [r6, #0xd11]         ; 02056964 114dd6e5
	bl       WifiNet_02056A5C         ; 02056968 3b0000eb
	movs     r5, r0                   ; 0205696C 0050b0e1
	bmi      .loc_02056990            ; 02056970 0600004a
	ldrb     r0, [r6, #0xd0f]         ; 02056974 0f0dd6e5
	add      r2, r6, #0x300           ; 02056978 032c86e2
	mul      r1, r0, r8               ; 0205697C 900801e0
	ldrb     r0, [r2, r1]             ; 02056980 0100d2e7
	bic      r0, r0, #0xf             ; 02056984 0f00c0e3
	orr      r0, r0, #1               ; 02056988 010080e3
	strb     r0, [r2, r1]             ; 0205698C 0100c2e7
.loc_02056990:
	cmp      r5, #0                   ; 02056990 000055e3
	poplt    {r4, r5, r6, r7, r8, pc} ; 02056994 f081bdb8
	mov      r0, r5                   ; 02056998 0500a0e1
	mov      r1, r7                   ; 0205699C 0710a0e1
	mov      r2, r4                   ; 020569A0 0420a0e1
	mov      r3, r6                   ; 020569A4 0630a0e1
	bl       Sub_02056B68             ; 020569A8 6e0000eb
	mov      r1, r6                   ; 020569AC 0610a0e1
	bl       Sub_02056DD0             ; 020569B0 060100eb
	pop      {r4, r5, r6, r7, r8, pc} ; 020569B4 f081bde8


WifiNet_020569B8::
; General logic (not yet identified)
; arm at 0x020569B8, 0x9C bytes, class: wifi_net
; calls: Sub_02057E00, Sub_02059F90, WifiNet_02059ED8
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020569B8 38402de9
	mov      r5, r0                   ; 020569BC 0050a0e1
	mov      r0, #0x10                ; 020569C0 1000a0e3
	bl       Sub_02057E00             ; 020569C4 0d0500eb
	mov      r4, r0                   ; 020569C8 0040a0e1
	ldrb     r0, [r4, #0xd0c]         ; 020569CC 0c0dd4e5
	lsl      r0, r0, #0x1c            ; 020569D0 000ea0e1
	lsrs     r0, r0, #0x1c            ; 020569D4 200eb0e1
	beq      .loc_020569E4            ; 020569D8 0100000a
	cmp      r0, #4                   ; 020569DC 040050e3
	bne      .loc_02056A0C            ; 020569E0 0900001a
.loc_020569E4:
	ldrh     r0, [r5, #0x2c]          ; 020569E4 bc02d5e1
	asr      r0, r0, #4               ; 020569E8 4002a0e1
	and      r0, r0, #1               ; 020569EC 010000e2
	cmp      r0, #1                   ; 020569F0 010050e3
	bne      .loc_02056A0C            ; 020569F4 0400001a
	add      r0, r5, #0xc             ; 020569F8 0c0085e2
	bl       Sub_02059F90             ; 020569FC 630d00eb
	cmp      r0, #1                   ; 02056A00 010050e3
	moveq    r0, #6                   ; 02056A04 0600a003
	popeq    {r3, r4, r5, pc}         ; 02056A08 3880bd08
.loc_02056A0C:
	ldrb     r0, [r4, #0xd0c]         ; 02056A0C 0c0dd4e5
	lsl      r0, r0, #0x1c            ; 02056A10 000ea0e1
	lsrs     r0, r0, #0x1c            ; 02056A14 200eb0e1
	beq      .loc_02056A24            ; 02056A18 0100000a
	cmp      r0, #5                   ; 02056A1C 050050e3
	bne      .loc_02056A4C            ; 02056A20 0900001a
.loc_02056A24:
	ldrh     r0, [r5, #0x2c]          ; 02056A24 bc02d5e1
	asr      r0, r0, #4               ; 02056A28 4002a0e1
	and      r0, r0, #1               ; 02056A2C 010000e2
	cmp      r0, #1                   ; 02056A30 010050e3
	bne      .loc_02056A4C            ; 02056A34 0400001a
	add      r0, r5, #0xc             ; 02056A38 0c0085e2
	bl       WifiNet_02059ED8         ; 02056A3C 250d00eb
	cmp      r0, #1                   ; 02056A40 010050e3
	moveq    r0, #7                   ; 02056A44 0700a003
	popeq    {r3, r4, r5, pc}         ; 02056A48 3880bd08
.loc_02056A4C:
	mvn      r0, #0                   ; 02056A4C 0000e0e3
	pop      {r3, r4, r5, pc}         ; 02056A50 3880bde8


Thunk_02056A54::
; Thunk/veneer: forwards control to another routine
; arm at 0x02056A54, 0x8 bytes, class: wifi_net
; called from 2 known site(s)
	.arm
	mov      r0, #0                   ; 02056A54 0000a0e3
	bx       lr                       ; 02056A58 1eff2fe1


WifiNet_02056A5C::
; Contains a loop
; arm at 0x02056A5C, 0x7C bytes, class: wifi_net
; calls: WifiNet_020569B8, Strlen_0201EC70
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02056A5C f8432de9
	mov      r6, r0                   ; 02056A60 0060a0e1
	ldrh     r3, [r6, #0xa]           ; 02056A64 ba30d6e1
	mov      r5, r1                   ; 02056A68 0150a0e1
	mov      r4, r2                   ; 02056A6C 0240a0e1
	cmp      r3, #0x20                ; 02056A70 200053e3
	bne      .loc_02056A84            ; 02056A74 0200001a
	bl       WifiNet_020569B8         ; 02056A78 ceffffeb
	cmp      r0, #0                   ; 02056A7C 000050e3
	popgt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02056A80 f883bdc8
.loc_02056A84:
	cmp      r5, #0                   ; 02056A84 000055e3
	mov      r8, #0                   ; 02056A88 0080a0e3
	ble      .loc_02056AD0            ; 02056A8C 0f0000da
	ldrh     sb, [r6, #0xa]           ; 02056A90 ba90d6e1
	and      r7, sb, #0xff            ; 02056A94 ff7009e2
.loc_02056A98:
	ldrb     r0, [r4, #3]             ; 02056A98 0300d4e5
	cmp      r7, r0                   ; 02056A9C 000057e1
	bne      .loc_02056AC0            ; 02056AA0 0600001a
	mov      r2, sb                   ; 02056AA4 0920a0e1
	add      r0, r6, #0xc             ; 02056AA8 0c0086e2
	add      r1, r4, #4               ; 02056AAC 041084e2
	bl       Strlen_0201EC70          ; 02056AB0 6e20ffeb
	cmp      r0, #0                   ; 02056AB4 000050e3
	ldrbeq   r0, [r4, #1]             ; 02056AB8 0100d405
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02056ABC f883bd08
.loc_02056AC0:
	add      r8, r8, #1               ; 02056AC0 018088e2
	cmp      r8, r5                   ; 02056AC4 050058e1
	add      r4, r4, #0x24            ; 02056AC8 244084e2
	blt      .loc_02056A98            ; 02056ACC f1ffffba
.loc_02056AD0:
	mvn      r0, #0                   ; 02056AD0 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02056AD4 f883bde8


WifiNet_02056AD8::
; Uses multiply instructions
; Contains a loop
; arm at 0x02056AD8, 0x90 bytes, class: wifi_net
; calls: WifiNet_020569B8, Strlen_0201EC70
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02056AD8 f0472de9
	mov      sb, r0                   ; 02056ADC 0090a0e1
	ldrh     r2, [sb, #0xa]           ; 02056AE0 ba20d9e1
	mov      r8, r1                   ; 02056AE4 0180a0e1
	cmp      r2, #0x20                ; 02056AE8 200052e3
	bne      .loc_02056AFC            ; 02056AEC 0200001a
	bl       WifiNet_020569B8         ; 02056AF0 b0ffffeb
	cmp      r0, #0                   ; 02056AF4 000050e3
	popgt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02056AF8 f087bdc8
.loc_02056AFC:
	ldrb     r7, [r8, #0xd12]         ; 02056AFC 127dd8e5
	mov      r5, #0                   ; 02056B00 0050a0e3
	cmp      r7, #0                   ; 02056B04 000057e3
	ble      .loc_02056B60            ; 02056B08 140000da
	ldrh     r6, [sb, #0xa]           ; 02056B0C ba60d9e1
	add      r0, r8, #0x7c            ; 02056B10 7c0088e2
	add      r4, r0, #0x400           ; 02056B14 014b80e2
	mov      sl, #0xc0                ; 02056B18 c0a0a0e3
.loc_02056B1C:
	mul      r1, r5, sl               ; 02056B1C 950a01e0
	add      r0, r8, r1               ; 02056B20 010088e0
	add      r0, r0, #0x400           ; 02056B24 010b80e2
	ldrh     r0, [r0, #0x7a]          ; 02056B28 ba07d0e1
	cmp      r6, r0                   ; 02056B2C 000056e1
	bne      .loc_02056B54            ; 02056B30 0700001a
	mov      r2, r6                   ; 02056B34 0620a0e1
	add      r0, sb, #0xc             ; 02056B38 0c0089e2
	add      r1, r4, r1               ; 02056B3C 011084e0
	bl       Strlen_0201EC70          ; 02056B40 4a20ffeb
	cmp      r0, #0                   ; 02056B44 000050e3
	addeq    r0, r8, r5, lsl #2       ; 02056B48 05018800
	ldrbeq   r0, [r0, #0x445]         ; 02056B4C 4504d005
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02056B50 f087bd08
.loc_02056B54:
	add      r5, r5, #1               ; 02056B54 015085e2
	cmp      r5, r7                   ; 02056B58 070055e1
	blt      .loc_02056B1C            ; 02056B5C eeffffba
.loc_02056B60:
	mvn      r0, #0                   ; 02056B60 0000e0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02056B64 f087bde8


Sub_02056B68::
; Uses multiply instructions
; Contains a loop
; arm at 0x02056B68, 0x184 bytes
; calls: Strlen_0201EC70, Sub_02056CEC, Sub_02056D4C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02056B68 f84f2de9
	sub      sp, sp, #0x18            ; 02056B6C 18d04de2
	ldrb     r4, [r3, #0xd12]         ; 02056B70 124dd3e5
	str      r0, [sp]                 ; 02056B74 00008de5
	mvn      r0, #0                   ; 02056B78 0000e0e3
	str      r3, [sp, #8]             ; 02056B7C 08308de5
	mov      r5, r1                   ; 02056B80 0150a0e1
	str      r2, [sp, #4]             ; 02056B84 04208de5
	cmp      r4, #0                   ; 02056B88 000054e3
	mov      r6, #1                   ; 02056B8C 0160a0e3
	str      r0, [sp, #0xc]           ; 02056B90 0c008de5
	mov      r7, #0                   ; 02056B94 0070a0e3
	ble      .loc_02056C8C            ; 02056B98 3b0000da
	mov      r0, r3                   ; 02056B9C 0300a0e1
	add      r1, r0, #0x7c            ; 02056BA0 7c1080e2
	add      r2, r0, #0x74            ; 02056BA4 742080e2
	add      r0, r1, #0x400           ; 02056BA8 010b81e2
	str      r0, [sp, #0x14]          ; 02056BAC 14008de5
	add      r0, r2, #0x400           ; 02056BB0 010b82e2
	ldrb     fp, [r5, #4]             ; 02056BB4 04b0d5e5
	str      r0, [sp, #0x10]          ; 02056BB8 10008de5
.loc_02056BBC:
	mov      r0, #0xc0                ; 02056BBC c000a0e3
	mul      sb, r7, r0               ; 02056BC0 970009e0
	ldr      r0, [sp, #0x10]          ; 02056BC4 10009de5
	mov      r2, #0                   ; 02056BC8 0020a0e3
	add      sl, r0, sb               ; 02056BCC 09a080e0
	ldrb     r0, [r0, sb]             ; 02056BD0 0900d0e7
	mov      r8, r2                   ; 02056BD4 0280a0e1
	mov      r3, r2                   ; 02056BD8 0230a0e1
	cmp      fp, r0                   ; 02056BDC 00005be1
	ldrbeq   r1, [r5, #5]             ; 02056BE0 0510d505
	ldrbeq   r0, [sl, #1]             ; 02056BE4 0100da05
	mov      ip, r2                   ; 02056BE8 02c0a0e1
	mov      lr, r2                   ; 02056BEC 02e0a0e1
	cmpeq    r1, r0                   ; 02056BF0 00005101
	moveq    r8, r6                   ; 02056BF4 0680a001
	cmp      r8, #0                   ; 02056BF8 000058e3
	beq      .loc_02056C10            ; 02056BFC 0300000a
	ldrb     r1, [r5, #6]             ; 02056C00 0610d5e5
	ldrb     r0, [sl, #2]             ; 02056C04 0200dae5
	cmp      r1, r0                   ; 02056C08 000051e1
	moveq    lr, r6                   ; 02056C0C 06e0a001
.loc_02056C10:
	cmp      lr, #0                   ; 02056C10 00005ee3
	beq      .loc_02056C28            ; 02056C14 0300000a
	ldrb     r1, [r5, #7]             ; 02056C18 0710d5e5
	ldrb     r0, [sl, #3]             ; 02056C1C 0300dae5
	cmp      r1, r0                   ; 02056C20 000051e1
	moveq    ip, r6                   ; 02056C24 06c0a001
.loc_02056C28:
	cmp      ip, #0                   ; 02056C28 00005ce3
	beq      .loc_02056C40            ; 02056C2C 0300000a
	ldrb     r1, [r5, #8]             ; 02056C30 0810d5e5
	ldrb     r0, [sl, #4]             ; 02056C34 0400dae5
	cmp      r1, r0                   ; 02056C38 000051e1
	moveq    r3, r6                   ; 02056C3C 0630a001
.loc_02056C40:
	cmp      r3, #0                   ; 02056C40 000053e3
	beq      .loc_02056C58            ; 02056C44 0300000a
	ldrb     r0, [sl, #5]             ; 02056C48 0500dae5
	ldrb     r1, [r5, #9]             ; 02056C4C 0910d5e5
	cmp      r1, r0                   ; 02056C50 000051e1
	moveq    r2, r6                   ; 02056C54 0620a001
.loc_02056C58:
	cmp      r2, #0                   ; 02056C58 000052e3
	beq      .loc_02056C80            ; 02056C5C 0700000a
	ldr      r0, [sp, #0x14]          ; 02056C60 14009de5
	ldrh     r2, [r5, #0xa]           ; 02056C64 ba20d5e1
	add      r1, r0, sb               ; 02056C68 091080e0
	add      r0, r5, #0xc             ; 02056C6C 0c0085e2
	bl       Strlen_0201EC70          ; 02056C70 fe1fffeb
	cmp      r0, #0                   ; 02056C74 000050e3
	streq    r7, [sp, #0xc]           ; 02056C78 0c708d05
	beq      .loc_02056C8C            ; 02056C7C 0200000a
.loc_02056C80:
	add      r7, r7, #1               ; 02056C80 017087e2
	cmp      r7, r4                   ; 02056C84 040057e1
	blt      .loc_02056BBC            ; 02056C88 cbffffba
.loc_02056C8C:
	ldr      r0, [sp, #0xc]           ; 02056C8C 0c009de5
	mov      r1, r5                   ; 02056C90 0510a0e1
	cmn      r0, #1                   ; 02056C94 010070e3
	bne      .loc_02056CD4            ; 02056C98 0d00001a
	ldr      r0, [sp]                 ; 02056C9C 00009de5
	ldr      r2, [sp, #4]             ; 02056CA0 04209de5
	ldr      r3, [sp, #8]             ; 02056CA4 08309de5
	and      r0, r0, #0xff            ; 02056CA8 ff0000e2
	bl       Sub_02056CEC             ; 02056CAC 0e0000eb
	ldr      r0, [sp, #8]             ; 02056CB0 08009de5
	ldrb     r0, [r0, #0xd12]         ; 02056CB4 120dd0e5
	cmp      r0, #0xa                 ; 02056CB8 0a0050e3
	addlo    r1, r0, #1               ; 02056CBC 01108032
	ldrlo    r0, [sp, #8]             ; 02056CC0 08009d35
	strblo   r1, [r0, #0xd12]         ; 02056CC4 121dc035
	mov      r0, #0xa                 ; 02056CC8 0a00a0e3
	str      r0, [sp, #0xc]           ; 02056CCC 0c008de5
	b        .loc_02056CE0            ; 02056CD0 020000ea
.loc_02056CD4:
	ldr      r2, [sp, #4]             ; 02056CD4 04209de5
	ldr      r3, [sp, #8]             ; 02056CD8 08309de5
	bl       Sub_02056D4C             ; 02056CDC 1a0000eb
.loc_02056CE0:
	ldr      r0, [sp, #0xc]           ; 02056CE0 0c009de5
	add      sp, sp, #0x18            ; 02056CE4 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02056CE8 f88fbde8


Sub_02056CEC::
; General logic (not yet identified)
; arm at 0x02056CEC, 0x60 bytes
; calls: Sub_0204EEB0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02056CEC 10402de9
	ldrb     lr, [r3, #0xd0c]         ; 02056CF0 0cedd3e5
	add      ip, r3, #0x6c            ; 02056CF4 6cc083e2
	strb     r0, [ip, #0x401]         ; 02056CF8 0104cce5
	lsl      r0, lr, #0x1a            ; 02056CFC 0e0da0e1
	lsr      r0, r0, #0x1f            ; 02056D00 a00fa0e1
	cmp      r0, #1                   ; 02056D04 010050e3
	ldrh     r4, [r1, #2]             ; 02056D08 b240d1e1
	bne      .loc_02056D24            ; 02056D0C 0400001a
	asr      r0, r4, #2               ; 02056D10 4401a0e1
	tst      r4, #2                   ; 02056D14 020014e3
	andne    r4, r0, #0xff            ; 02056D18 ff400012
	addeq    r0, r0, #0x19            ; 02056D1C 19008002
	andeq    r4, r0, #0xff            ; 02056D20 ff400002
.loc_02056D24:
	ldrb     lr, [ip, #0x403]         ; 02056D24 03e4dce5
	mov      r0, r1                   ; 02056D28 0100a0e1
	and      r1, r2, #0x7f            ; 02056D2C 7f1002e2
	bic      r2, lr, #0x7f            ; 02056D30 7f20cee3
	orr      r2, r2, r1               ; 02056D34 012082e1
	add      r1, r3, #0xbf0           ; 02056D38 bf1e83e2
	strb     r4, [ip, #0x402]         ; 02056D3C 0244cce5
	strb     r2, [ip, #0x403]         ; 02056D40 0324cce5
	bl       Sub_0204EEB0             ; 02056D44 59e0ffeb
	pop      {r4, pc}                 ; 02056D48 1080bde8


Sub_02056D4C::
; Uses multiply instructions
; arm at 0x02056D4C, 0x84 bytes
; calls: Memcpy_02007ED8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02056D4C 10402de9
	ldrb     r4, [r3, #0xd0c]         ; 02056D50 0c4dd3e5
	mov      ip, #0xc0                ; 02056D54 c0c0a0e3
	mul      ip, r0, ip               ; 02056D58 900c0ce0
	add      lr, r3, #0x44            ; 02056D5C 44e083e2
	lsl      r4, r4, #0x1a            ; 02056D60 044da0e1
	add      lr, lr, #0x400           ; 02056D64 01eb8ee2
	lsr      r4, r4, #0x1f            ; 02056D68 a44fa0e1
	cmp      r4, #1                   ; 02056D6C 010054e3
	add      r0, lr, r0, lsl #2       ; 02056D70 00018ee0
	add      r3, r3, #0x470           ; 02056D74 473e83e2
	ldrh     r4, [r1, #2]             ; 02056D78 b240d1e1
	bne      .loc_02056D94            ; 02056D7C 0400001a
	tst      r4, #2                   ; 02056D80 020014e3
	asr      r4, r4, #2               ; 02056D84 4441a0e1
	andne    r4, r4, #0xff            ; 02056D88 ff400412
	addeq    r4, r4, #0x19            ; 02056D8C 19408402
	andeq    r4, r4, #0xff            ; 02056D90 ff400402
.loc_02056D94:
	ldrb     lr, [r0, #2]             ; 02056D94 02e0d0e5
	and      r4, r4, #0xff            ; 02056D98 ff4004e2
	cmp      r4, lr                   ; 02056D9C 0e0054e1
	bls      .loc_02056DBC            ; 02056DA0 0500009a
	strb     r4, [r0, #2]             ; 02056DA4 0240c0e5
	ldrb     lr, [r0, #3]             ; 02056DA8 03e0d0e5
	and      r2, r2, #0x7f            ; 02056DAC 7f2002e2
	bic      lr, lr, #0x7f            ; 02056DB0 7fe0cee3
	orr      r2, lr, r2               ; 02056DB4 02208ee1
	strb     r2, [r0, #3]             ; 02056DB8 0320c0e5
.loc_02056DBC:
	mov      r0, r1                   ; 02056DBC 0100a0e1
	add      r1, r3, ip               ; 02056DC0 0c1083e0
	mov      r2, #0xc0                ; 02056DC4 c020a0e3
	bl       Memcpy_02007ED8          ; 02056DC8 42c4feeb
	pop      {r4, pc}                 ; 02056DCC 1080bde8


Sub_02056DD0::
; Uses multiply instructions
; Contains a loop
; arm at 0x02056DD0, 0x1EC bytes
; calls: Thunk_02056A54, Memcpy_02007ED8, Memset_02007EC4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02056DD0 f04f2de9
	sub      sp, sp, #0xc4            ; 02056DD4 c4d04de2
	mov      fp, r1                   ; 02056DD8 01b0a0e1
	mov      sl, r0                   ; 02056DDC 00a0a0e1
	add      r0, fp, #0x44            ; 02056DE0 44008be2
	add      r6, r0, #0x400           ; 02056DE4 016b80e2
	add      r7, fp, #0x470           ; 02056DE8 477e8be2
	subs     sb, sl, #1               ; 02056DEC 01905ae2
	mov      r5, #1                   ; 02056DF0 0150a0e3
	mov      r4, #0xc0                ; 02056DF4 c040a0e3
	bmi      .loc_02056F90            ; 02056DF8 6400004a
.loc_02056DFC:
	ldrb     r0, [fp, #0xd0c]         ; 02056DFC 0c0ddbe5
	mov      r8, #0                   ; 02056E00 0080a0e3
	lsl      r0, r0, #0x18            ; 02056E04 000ca0e1
	lsr      r0, r0, #0x1f            ; 02056E08 a00fa0e1
	cmp      r0, #1                   ; 02056E0C 010050e3
	bne      .loc_02056E48            ; 02056E10 0c00001a
	mla      r0, sl, r4, r7           ; 02056E14 9a7420e0
	bl       Thunk_02056A54           ; 02056E18 0dffffeb
	cmp      r0, #1                   ; 02056E1C 010050e3
	bne      .loc_02056E48            ; 02056E20 0800001a
	add      r0, r6, sl, lsl #2       ; 02056E24 0a0186e0
	ldrb     r1, [r0, #2]             ; 02056E28 0210d0e5
	add      r0, r6, sb, lsl #2       ; 02056E2C 090186e0
	ldrb     r0, [r0, #2]             ; 02056E30 0200d0e5
	cmp      r1, r0                   ; 02056E34 000051e1
	bhs      .loc_02056E40            ; 02056E38 0000002a
	b        .loc_02056EE0            ; 02056E3C 270000ea
.loc_02056E40:
	mov      r8, r5                   ; 02056E40 0580a0e1
	b        .loc_02056F0C            ; 02056E44 300000ea
.loc_02056E48:
	add      r1, r6, sl, lsl #2       ; 02056E48 0a1186e0
	ldrb     r0, [r1, #1]             ; 02056E4C 0100d1e5
	cmp      r0, #7                   ; 02056E50 070050e3
	blo      .loc_02056EB4            ; 02056E54 1600003a
	cmp      r0, #0xa                 ; 02056E58 0a0050e3
	bhi      .loc_02056EB4            ; 02056E5C 1400008a
	ldrb     r0, [r1, #2]             ; 02056E60 0200d1e5
	add      r1, r6, sb, lsl #2       ; 02056E64 091186e0
	ldrb     r3, [r1, #2]             ; 02056E68 0230d1e5
	cmp      r0, r3                   ; 02056E6C 030050e1
	blo      .loc_02056F0C            ; 02056E70 2500003a
	ldrb     r2, [r1, #1]             ; 02056E74 0120d1e5
	cmp      r2, #7                   ; 02056E78 070052e3
	blo      .loc_02056E88            ; 02056E7C 0100003a
	cmp      r2, #0xa                 ; 02056E80 0a0052e3
	bls      .loc_02056EB0            ; 02056E84 0900009a
.loc_02056E88:
	add      r0, r6, sb, lsl #2       ; 02056E88 090186e0
	ldrb     r0, [r0, #3]             ; 02056E8C 0300d0e5
	ldrb     ip, [r6, sb, lsl #2]     ; 02056E90 09c1d6e7
	lsl      r1, r0, #0x18            ; 02056E94 001ca0e1
	add      r2, ip, r2               ; 02056E98 02208ce0
	add      r2, r3, r2               ; 02056E9C 022083e0
	lsl      r0, r0, #0x19            ; 02056EA0 800ca0e1
	add      r0, r2, r0, lsr #25      ; 02056EA4 a00c82e0
	adds     r0, r0, r1, lsr #31      ; 02056EA8 a10f90e0
	bne      .loc_02056F0C            ; 02056EAC 1600001a
.loc_02056EB0:
	b        .loc_02056E40            ; 02056EB0 e2ffffea
.loc_02056EB4:
	add      r0, r6, sl, lsl #2       ; 02056EB4 0a0186e0
	ldrb     r2, [r0, #2]             ; 02056EB8 0220d0e5
	add      r1, r6, sb, lsl #2       ; 02056EBC 091186e0
	ldrb     r0, [r1, #2]             ; 02056EC0 0200d1e5
	cmp      r2, r0                   ; 02056EC4 000052e1
	blo      .loc_02056EF8            ; 02056EC8 0a00003a
	ldrb     r0, [fp, #0xd0c]         ; 02056ECC 0c0ddbe5
	lsl      r0, r0, #0x18            ; 02056ED0 000ca0e1
	lsr      r0, r0, #0x1f            ; 02056ED4 a00fa0e1
	cmp      r0, #1                   ; 02056ED8 010050e3
	bne      .loc_02056EF4            ; 02056EDC 0400001a
.loc_02056EE0:
	mla      r0, sb, r4, r7           ; 02056EE0 997420e0
	bl       Thunk_02056A54           ; 02056EE4 dafeffeb
	cmp      r0, #0                   ; 02056EE8 000050e3
	moveq    r8, r5                   ; 02056EEC 0580a001
	b        .loc_02056F0C            ; 02056EF0 050000ea
.loc_02056EF4:
	b        .loc_02056E40            ; 02056EF4 d1ffffea
.loc_02056EF8:
	ldrb     r0, [r1, #1]             ; 02056EF8 0100d1e5
	cmp      r0, #7                   ; 02056EFC 070050e3
	blo      .loc_02056F0C            ; 02056F00 0100003a
	cmp      r0, #0xa                 ; 02056F04 0a0050e3
	movls    r8, r5                   ; 02056F08 0580a091
.loc_02056F0C:
	cmp      r8, #1                   ; 02056F0C 010058e3
	bne      .loc_02056F88            ; 02056F10 1c00001a
	add      r8, r6, sb, lsl #2       ; 02056F14 098186e0
	mov      r0, r8                   ; 02056F18 0800a0e1
	add      r1, sp, #0               ; 02056F1C 00108de2
	mov      r2, #4                   ; 02056F20 0420a0e3
	bl       Memcpy_02007ED8          ; 02056F24 ebc3feeb
	mov      r1, r8                   ; 02056F28 0810a0e1
	add      r8, r6, sl, lsl #2       ; 02056F2C 0a8186e0
	mov      r0, r8                   ; 02056F30 0800a0e1
	mov      r2, #4                   ; 02056F34 0420a0e3
	bl       Memcpy_02007ED8          ; 02056F38 e6c3feeb
	mov      r1, r8                   ; 02056F3C 0810a0e1
	add      r0, sp, #0               ; 02056F40 00008de2
	mov      r2, #4                   ; 02056F44 0420a0e3
	bl       Memcpy_02007ED8          ; 02056F48 e2c3feeb
	mul      r8, sb, r4               ; 02056F4C 990408e0
	add      r0, r7, r8               ; 02056F50 080087e0
	add      r1, sp, #4               ; 02056F54 04108de2
	mov      r2, r4                   ; 02056F58 0420a0e1
	bl       Memcpy_02007ED8          ; 02056F5C ddc3feeb
	add      r1, r7, r8               ; 02056F60 081087e0
	mul      r8, sl, r4               ; 02056F64 9a0408e0
	add      r0, r7, r8               ; 02056F68 080087e0
	mov      r2, r4                   ; 02056F6C 0420a0e1
	bl       Memcpy_02007ED8          ; 02056F70 d8c3feeb
	add      r1, r7, r8               ; 02056F74 081087e0
	add      r0, sp, #4               ; 02056F78 04008de2
	mov      r2, r4                   ; 02056F7C 0420a0e1
	bl       Memcpy_02007ED8          ; 02056F80 d4c3feeb
	mov      sl, sb                   ; 02056F84 09a0a0e1
.loc_02056F88:
	subs     sb, sb, #1               ; 02056F88 019059e2
	bpl      .loc_02056DFC            ; 02056F8C 9affff5a
.loc_02056F90:
	mov      r4, #0                   ; 02056F90 0040a0e3
	mov      r0, r4                   ; 02056F94 0400a0e1
	add      r1, r6, #0x28            ; 02056F98 281086e2
	mov      r2, #4                   ; 02056F9C 0420a0e3
	bl       Memset_02007EC4          ; 02056FA0 c7c3feeb
	mov      r0, r4                   ; 02056FA4 0400a0e1
	add      r1, r7, #0x780           ; 02056FA8 1e1d87e2
	mov      r2, #0xc0                ; 02056FAC c020a0e3
	bl       Memset_02007EC4          ; 02056FB0 c3c3feeb
	add      sp, sp, #0xc4            ; 02056FB4 c4d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02056FB8 f08fbde8


Sub_02056FBC::
; General logic (not yet identified)
; arm at 0x02056FBC, 0x8C bytes
; calls: Sub_02057E00, Sub_02056858
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02056FBC 10402de9
	mov      r4, r0                   ; 02056FC0 0040a0e1
	mov      r0, #0x10                ; 02056FC4 1000a0e3
	bl       Sub_02057E00             ; 02056FC8 8c0300eb
	ldrsh    r1, [r4]                 ; 02056FCC f010d4e1
	cmp      r1, #5                   ; 02056FD0 050051e3
	bne      .loc_02057034            ; 02056FD4 1600001a
	ldrsh    r1, [r4, #2]             ; 02056FD8 f210d4e1
	cmp      r1, #0                   ; 02056FDC 000051e3
	popeq    {r4, pc}                 ; 02056FE0 1080bd08
	ldr      r1, [r4, #8]             ; 02056FE4 081094e5
	cmp      r1, #0xd                 ; 02056FE8 0d0051e3
	beq      .loc_02057004            ; 02056FEC 0400000a
	cmp      r1, #0xf                 ; 02056FF0 0f0051e3
	beq      .loc_02057010            ; 02056FF4 0500000a
	cmp      r1, #0x11                ; 02056FF8 110051e3
	beq      .loc_0205701C            ; 02056FFC 0600000a
	b        .loc_02057028            ; 02057000 080000ea
.loc_02057004:
	mov      r1, #1                   ; 02057004 0110a0e3
	strb     r1, [r0, #0xd14]         ; 02057008 141dc0e5
	pop      {r4, pc}                 ; 0205700C 1080bde8
.loc_02057010:
	mov      r1, #2                   ; 02057010 0210a0e3
	strb     r1, [r0, #0xd14]         ; 02057014 141dc0e5
	pop      {r4, pc}                 ; 02057018 1080bde8
.loc_0205701C:
	mov      r1, #3                   ; 0205701C 0310a0e3
	strb     r1, [r0, #0xd14]         ; 02057020 141dc0e5
	pop      {r4, pc}                 ; 02057024 1080bde8
.loc_02057028:
	mov      r1, #4                   ; 02057028 0410a0e3
	strb     r1, [r0, #0xd14]         ; 0205702C 141dc0e5
	pop      {r4, pc}                 ; 02057030 1080bde8
.loc_02057034:
	cmp      r1, #7                   ; 02057034 070051e3
	popne    {r4, pc}                 ; 02057038 1080bd18
	ldr      r0, [r4, #4]             ; 0205703C 040094e5
	bl       Sub_02056858             ; 02057040 04feffeb
	pop      {r4, pc}                 ; 02057044 1080bde8


Sub_02057048::
; General logic (not yet identified)
; arm at 0x02057048, 0x80 bytes
; calls: Sub_020570C8, Sub_0205E0B4, Sub_0205DFE4, Sub_0205715C
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02057048 10402de9
	mov      r4, r0                   ; 0205704C 0040a0e1
	ldrb     r0, [r4]                 ; 02057050 0000d4e5
	cmp      r0, #0xa                 ; 02057054 0a0050e3
	bhi      .loc_0205708C            ; 02057058 0b00008a
	bl       Sub_020570C8             ; 0205705C 190000eb
	cmp      r0, #1                   ; 02057060 010050e3
	moveq    r0, #0                   ; 02057064 0000a003
	strbeq   r0, [r4]                 ; 02057068 0000c405
	moveq    r0, #1                   ; 0205706C 0100a003
	popeq    {r4, pc}                 ; 02057070 1080bd08
	cmn      r0, #1                   ; 02057074 010070e3
	bne      .loc_020570C0            ; 02057078 1000001a
	mov      r0, #0x12                ; 0205707C 1200a0e3
	strb     r0, [r4]                 ; 02057080 0000c4e5
	mov      r0, #1                   ; 02057084 0100a0e3
	pop      {r4, pc}                 ; 02057088 1080bde8
.loc_0205708C:
	cmp      r0, #0xe                 ; 0205708C 0e0050e3
	bne      .loc_020570A8            ; 02057090 0400001a
	bl       Sub_0205E0B4             ; 02057094 061c00eb
	bl       Sub_0205DFE4             ; 02057098 d11b00eb
	mov      r0, #0xc                 ; 0205709C 0c00a0e3
	strb     r0, [r4]                 ; 020570A0 0000c4e5
	b        .loc_020570C0            ; 020570A4 050000ea
.loc_020570A8:
	cmp      r0, #0x12                ; 020570A8 120050e3
	bhs      .loc_020570C0            ; 020570AC 0300002a
	bl       Sub_0205715C             ; 020570B0 290000eb
	cmp      r0, #1                   ; 020570B4 010050e3
	moveq    r0, #0xa                 ; 020570B8 0a00a003
	strbeq   r0, [r4]                 ; 020570BC 0000c405
.loc_020570C0:
	mov      r0, #0                   ; 020570C0 0000a0e3
	pop      {r4, pc}                 ; 020570C4 1080bde8


Sub_020570C8::
; General logic (not yet identified)
; arm at 0x020570C8, 0x94 bytes
; calls: Sub_0204E570, Sub_0204DEBC, Timer_0204E018, Timer_0204E140, Timer_0204E390, Timer_0204E454, Sub_02057EC8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020570C8 10402de9
	bl       Sub_0204E570             ; 020570CC 27ddffeb
	cmp      r0, #0xc                 ; 020570D0 0c0050e3
	addls    pc, pc, r0, lsl #2       ; 020570D4 00f18f90
	b        .loc_02057154            ; 020570D8 1d0000ea
.loc_020570DC:
	b        .loc_02057110            ; 020570DC 0b0000ea
.loc_020570E0:
	b        .loc_02057118            ; 020570E0 0c0000ea
.loc_020570E4:
	b        .loc_02057154            ; 020570E4 1a0000ea
.loc_020570E8:
	b        .loc_02057120            ; 020570E8 0c0000ea
.loc_020570EC:
	b        .loc_02057154            ; 020570EC 180000ea
.loc_020570F0:
	b        .loc_02057154            ; 020570F0 170000ea
.loc_020570F4:
	b        .loc_02057128            ; 020570F4 0b0000ea
.loc_020570F8:
	b        .loc_02057154            ; 020570F8 150000ea
.loc_020570FC:
	b        .loc_02057154            ; 020570FC 140000ea
.loc_02057100:
	b        .loc_02057130            ; 02057100 0a0000ea
.loc_02057104:
	b        .loc_02057154            ; 02057104 120000ea
.loc_02057108:
	b        .loc_02057140            ; 02057108 0c0000ea
.loc_0205710C:
	b        .loc_02057138            ; 0205710C 090000ea
.loc_02057110:
	mov      r0, #1                   ; 02057110 0100a0e3
	pop      {r4, pc}                 ; 02057114 1080bde8
.loc_02057118:
	bl       Sub_0204DEBC             ; 02057118 67dbffeb
	b        .loc_02057154            ; 0205711C 0c0000ea
.loc_02057120:
	bl       Timer_0204E018           ; 02057120 bcdbffeb
	b        .loc_02057154            ; 02057124 0a0000ea
.loc_02057128:
	bl       Timer_0204E140           ; 02057128 04dcffeb
	b        .loc_02057154            ; 0205712C 080000ea
.loc_02057130:
	bl       Timer_0204E390           ; 02057130 96dcffeb
	b        .loc_02057154            ; 02057134 060000ea
.loc_02057138:
	bl       Timer_0204E454           ; 02057138 c5dcffeb
	b        .loc_02057154            ; 0205713C 040000ea
.loc_02057140:
	mov      r4, #0                   ; 02057140 0040a0e3
	mov      r0, r4                   ; 02057144 0400a0e1
	bl       Sub_02057EC8             ; 02057148 5e0300eb
	sub      r0, r4, #1               ; 0205714C 010044e2
	pop      {r4, pc}                 ; 02057150 1080bde8
.loc_02057154:
	mov      r0, #0                   ; 02057154 0000a0e3
	pop      {r4, pc}                 ; 02057158 1080bde8


Sub_0205715C::
; General logic (not yet identified)
; arm at 0x0205715C, 0x44 bytes
; calls: Sub_02072F24, Thunk_02073C54
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0205715C 08402de9
	; ptr 0x021517FC
	ldr      r0, [pc, #0x34]          ; 02057160 34009fe5
	ldr      r0, [r0]                 ; 02057164 000090e5
	cmp      r0, #0                   ; 02057168 000050e3
	moveq    r0, #1                   ; 0205716C 0100a003
	popeq    {r3, pc}                 ; 02057170 0880bd08
	bl       Sub_02072F24             ; 02057174 6a6f00eb
	cmp      r0, #0                   ; 02057178 000050e3
	movne    r0, #0                   ; 0205717C 0000a013
	popne    {r3, pc}                 ; 02057180 0880bd18
	bl       Thunk_02073C54           ; 02057184 b27200eb
	cmp      r0, #0                   ; 02057188 000050e3
	cmnne    r0, #0x27                ; 0205718C 27007013
	moveq    r0, #1                   ; 02057190 0100a003
	movne    r0, #0                   ; 02057194 0000a013
	pop      {r3, pc}                 ; 02057198 0880bde8
	.word    0x021517FC          ; 0205719C

