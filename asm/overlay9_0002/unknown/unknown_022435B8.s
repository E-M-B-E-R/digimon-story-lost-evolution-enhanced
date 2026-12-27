; unknown/unknown_022435B8.s  0x022435B8-0x022489AC  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


BattleSub_022435B8::
; Uses multiply instructions
; Contains a loop
; arm at 0x022435B8, 0x99C bytes
; calls: BattleSub_02242BEC, UnitGetMood, BattleSub_02242CCC, BattleSub_02242DD4, BattleSub_02242AF4, BattleDrawStatPair, BattleSub_02243514
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022435B8 f84f2de9
	sub      sp, sp, #0x40            ; 022435BC 40d04de2
	; ptr 0x0225F0B8
	ldr      r7, [pc, #0x978]         ; 022435C0 78799fe5
	ldr      r6, [pc, #0x978]         ; 022435C4 78699fe5
	ldm      r7!, {r0, r1, r2, r3}    ; 022435C8 0f00b7e8
	add      r5, sp, #8               ; 022435CC 08508de2
	stm      r5!, {r0, r1, r2, r3}    ; 022435D0 0f00a5e8
	ldr      r4, [r6]                 ; 022435D4 004096e5
	ldr      r1, [r7]                 ; 022435D8 001097e5
	add      r0, r4, #0x600           ; 022435DC 060c84e2
	str      r1, [r5]                 ; 022435E0 001085e5
	mov      sb, #0                   ; 022435E4 0090a0e3
	strh     sb, [r0, #0xfa]          ; 022435E8 ba9fc0e1
	bl       BattleSub_02242BEC       ; 022435EC 7efdffeb
	ldr      r1, [r6]                 ; 022435F0 001096e5
	ldr      r8, [pc, #0x94c]         ; 022435F4 4c899fe5
	ldr      r0, [r1]                 ; 022435F8 000091e5
	mov      sl, #0x114               ; 022435FC 45afa0e3
	add      r0, r0, #1               ; 02243600 010080e2
	str      r0, [r1]                 ; 02243604 000081e5
	mov      r4, #0x34                ; 02243608 3440a0e3
.loc_0224360C:
	smulbb   r5, sb, r4               ; 0224360C 890465e1
	ldr      r1, [r6]                 ; 02243610 001096e5
	add      r2, r1, r5               ; 02243614 052081e0
	ldr      r0, [r2, #0x58c]         ; 02243618 8c0592e5
	cmp      r0, #0                   ; 0224361C 000050e3
	beq      .loc_02243678            ; 02243620 1400000a
	add      r0, r2, #0x500           ; 02243624 050c82e2
	ldrsh    r0, [r0, #0x98]          ; 02243628 f809d0e1
	smlabb   r0, r0, sl, r8           ; 0224362C 808a00e1
	ldrsb    r2, [r0, #0x78]          ; 02243630 d827d0e1
	cmp      r2, #0                   ; 02243634 000052e3
	beq      .loc_0224365C            ; 02243638 0700000a
	ldr      r2, [r1]                 ; 0224363C 002091e5
	tst      r2, #0x10                ; 02243640 100012e3
	beq      .loc_02243658            ; 02243644 0300000a
	add      r0, r1, #0x184           ; 02243648 610f81e2
	add      r0, r0, #0x400           ; 0224364C 010b80e2
	mov      r1, #0xb                 ; 02243650 0b10a0e3
	b        .loc_02243670            ; 02243654 050000ea
.loc_02243658:
	b        .loc_0224365C            ; 02243658 ffffffea
.loc_0224365C:
	bl       UnitGetMood              ; 0224365C 96ecffeb
	ldr      r2, [r6]                 ; 02243660 002096e5
	mov      r1, r0                   ; 02243664 0010a0e1
	add      r0, r2, #0x184           ; 02243668 610f82e2
	add      r0, r0, #0x400           ; 0224366C 010b80e2
.loc_02243670:
	add      r0, r0, r5               ; 02243670 050080e0
	bl       Sub_020CA930             ; 02243674 ad1cfaeb
.loc_02243678:
	add      r0, sb, #1               ; 02243678 010089e2
	lsl      r0, r0, #0x10            ; 0224367C 0008a0e1
	asr      sb, r0, #0x10            ; 02243680 4098a0e1
	cmp      sb, #7                   ; 02243684 070059e3
	mvn      r7, #0                   ; 02243688 0070e0e3
	mov      fp, #0                   ; 0224368C 00b0a0e3
	ldr      r5, [pc, #0x8ac]         ; 02243690 ac589fe5
	blt      .loc_0224360C            ; 02243694 dcffffba
	mov      r4, fp                   ; 02243698 0b40a0e1
	sub      r6, r7, #0x67            ; 0224369C 676047e2
	mov      sb, #0x64                ; 022436A0 6490a0e3
	mov      sl, #0x34                ; 022436A4 34a0a0e3
.loc_022436A8:
	mul      r8, r4, sl               ; 022436A8 940a08e0
	ldr      r2, [r5]                 ; 022436AC 002095e5
	add      r1, r2, r8               ; 022436B0 081082e0
	ldr      r0, [r1, #0x58c]         ; 022436B4 8c0591e5
	cmp      r0, #0x64                ; 022436B8 640050e3
	beq      .loc_022436D4            ; 022436BC 0400000a
	cmp      r0, #0xc8                ; 022436C0 c80050e3
	beq      .loc_02243734            ; 022436C4 1a00000a
	cmp      r0, #0x12c               ; 022436C8 4b0f50e3
	beq      .loc_0224377C            ; 022436CC 2a00000a
	b        .loc_02243810            ; 022436D0 4e0000ea
.loc_022436D4:
	mov      r0, r4                   ; 022436D4 0400a0e1
	bl       BattleSub_02242CCC       ; 022436D8 7bfdffeb
	ldr      r1, [r5]                 ; 022436DC 001095e5
	add      r2, r1, r8               ; 022436E0 082081e0
	ldr      r1, [r2, #0x594]         ; 022436E4 941592e5
	cmp      r1, r0                   ; 022436E8 000051e1
	strge    r0, [r2, #0x594]         ; 022436EC 940582a5
	bge      .loc_02243710            ; 022436F0 060000aa
	add      r1, r1, #4               ; 022436F4 041081e2
	str      r1, [r2, #0x594]         ; 022436F8 941582e5
	ldr      r1, [r5]                 ; 022436FC 001095e5
	add      r1, r1, #0x600           ; 02243700 061c81e2
	ldrsh    r2, [r1, #0xfa]          ; 02243704 fa2fd1e1
	add      r2, r2, #1               ; 02243708 012082e2
	strh     r2, [r1, #0xfa]          ; 0224370C ba2fc1e1
.loc_02243710:
	ldr      r2, [r5]                 ; 02243710 002095e5
	add      r1, r2, #0x700           ; 02243714 071c82e2
	ldrsh    r1, [r1, #0xa]           ; 02243718 fa10d1e1
	cmp      r1, #0                   ; 0224371C 000051e3
	addne    r1, r2, r8               ; 02243720 08108210
	strne    r0, [r1, #0x594]         ; 02243724 94058115
	mov      r0, r4                   ; 02243728 0400a0e1
.loc_0224372C:
	bl       BattleSub_02242DD4       ; 0224372C a8fdffeb
	b        .loc_02243810            ; 02243730 360000ea
.loc_02243734:
	ldr      r2, [r1, #0x590]         ; 02243734 902591e5
	mov      r0, r4                   ; 02243738 0400a0e1
	sub      r2, r2, #4               ; 0224373C 042042e2
	str      r2, [r1, #0x590]         ; 02243740 902581e5
	ldr      r1, [r5]                 ; 02243744 001095e5
	add      r1, r1, #0x600           ; 02243748 061c81e2
	ldrsh    r2, [r1, #0xfa]          ; 0224374C fa2fd1e1
	add      r2, r2, #1               ; 02243750 012082e2
	strh     r2, [r1, #0xfa]          ; 02243754 ba2fc1e1
	bl       BattleSub_02242DD4       ; 02243758 9dfdffeb
	ldr      r0, [r5]                 ; 0224375C 000095e5
	add      r0, r0, r8               ; 02243760 080080e0
	ldr      r0, [r0, #0x590]         ; 02243764 900590e5
	cmp      r0, r6                   ; 02243768 060050e1
	bge      .loc_02243810            ; 0224376C 270000aa
	mov      r0, r4                   ; 02243770 0400a0e1
	bl       BattleSub_02242AF4       ; 02243774 defcffeb
	b        .loc_02243810            ; 02243778 240000ea
.loc_0224377C:
	ldr      r0, [r1, #0x594]         ; 0224377C 940591e5
	cmp      r0, #0xe0                ; 02243780 e00050e3
	bge      .loc_022437AC            ; 02243784 080000aa
	add      r0, r2, #0x700           ; 02243788 070c82e2
	strh     r7, [r0, #8]             ; 0224378C b870c0e1
	ldr      r1, [r5]                 ; 02243790 001095e5
	mov      r0, r4                   ; 02243794 0400a0e1
	add      r2, r1, r8               ; 02243798 082081e0
	ldr      r1, [r2, #0x594]         ; 0224379C 941592e5
	add      r1, r1, #4               ; 022437A0 041081e2
	str      r1, [r2, #0x594]         ; 022437A4 941582e5
	b        .loc_0224372C            ; 022437A8 dfffffea
.loc_022437AC:
	str      sb, [r2, #0x6c4]         ; 022437AC c49682e5
	ldr      r0, [r5]                 ; 022437B0 000095e5
	str      fp, [r0, #0x6c8]         ; 022437B4 c8b680e5
	ldr      r0, [r5]                 ; 022437B8 000095e5
	str      fp, [r0, #0x6cc]         ; 022437BC ccb680e5
	ldr      r2, [r5]                 ; 022437C0 002095e5
	add      r0, r2, r8               ; 022437C4 080082e0
	add      r0, r0, #0x500           ; 022437C8 050c80e2
	ldrsh    r1, [r0, #0x98]          ; 022437CC f819d0e1
	add      r0, r2, #0x600           ; 022437D0 060c82e2
	strh     r1, [r0, #0xd0]          ; 022437D4 b01dc0e1
	ldr      r0, [r5]                 ; 022437D8 000095e5
	add      r0, r0, #0x2b8           ; 022437DC ae0f80e2
	add      r0, r0, #0x400           ; 022437E0 010b80e2
	bl       Sub_020CA8C8             ; 022437E4 371cfaeb
	ldr      r0, [r5]                 ; 022437E8 000095e5
	add      r0, r0, #0x2bc           ; 022437EC af0f80e2
	add      r0, r0, #0x400           ; 022437F0 010b80e2
	bl       Sub_020CA8C8             ; 022437F4 331cfaeb
	ldr      r0, [r5]                 ; 022437F8 000095e5
	add      r0, r0, #0x6c0           ; 022437FC 1b0d80e2
	bl       Sub_020CA8C8             ; 02243800 301cfaeb
	mov      r0, r4                   ; 02243804 0400a0e1
	bl       BattleSub_02242AF4       ; 02243808 b9fcffeb
	bl       BattleDrawStatPair       ; 0224380C 0bfeffeb
.loc_02243810:
	add      r0, r4, #1               ; 02243810 010084e2
	lsl      r0, r0, #0x10            ; 02243814 0008a0e1
	asr      r4, r0, #0x10            ; 02243818 4048a0e1
	cmp      r4, #6                   ; 0224381C 060054e3
	ldr      r8, [pc, #0x71c]         ; 02243820 1c879fe5
	blt      .loc_022436A8            ; 02243824 9fffffba
	ldr      r0, [r8]                 ; 02243828 000098e5
	mvn      r4, #0                   ; 0224382C 0040e0e3
	add      r1, r0, #0x700           ; 02243830 071c80e2
	mov      r0, #0                   ; 02243834 0000a0e3
	strh     r0, [r1, #0xa]           ; 02243838 ba00c1e1
	ldr      r0, [r8]                 ; 0224383C 000098e5
	mov      r1, #1                   ; 02243840 0110a0e3
	add      r0, r0, #0x700           ; 02243844 070c80e2
	ldrh     r2, [r0, #6]             ; 02243848 b620d0e1
	cmp      r2, #0                   ; 0224384C 000052e3
	beq      .loc_022438D4            ; 02243850 1f00000a
	cmp      r2, #1                   ; 02243854 010052e3
	bne      .loc_02243884            ; 02243858 0900001a
	ldrh     r1, [r0, #4]             ; 0224385C b410d0e1
	add      r1, r1, #1               ; 02243860 011081e2
	strh     r1, [r0, #4]             ; 02243864 b410c0e1
	ldr      r0, [r8]                 ; 02243868 000098e5
	add      r0, r0, #0x700           ; 0224386C 070c80e2
	ldrh     r1, [r0, #4]             ; 02243870 b410d0e1
	cmp      r1, #0x1f                ; 02243874 1f0051e3
	movhs    r1, #2                   ; 02243878 0210a023
	strhhs   r1, [r0, #6]             ; 0224387C b610c021
	b        .loc_022438AC            ; 02243880 090000ea
.loc_02243884:
	cmp      r2, #2                   ; 02243884 020052e3
	bne      .loc_022438AC            ; 02243888 0700001a
	ldrh     r2, [r0, #4]             ; 0224388C b420d0e1
	sub      r2, r2, #1               ; 02243890 012042e2
	strh     r2, [r0, #4]             ; 02243894 b420c0e1
	ldr      r0, [r8]                 ; 02243898 000098e5
	add      r0, r0, #0x700           ; 0224389C 070c80e2
	ldrh     r2, [r0, #4]             ; 022438A0 b420d0e1
	cmp      r2, #0                   ; 022438A4 000052e3
	strheq   r1, [r0, #6]             ; 022438A8 b610c001
.loc_022438AC:
	ldr      r3, [r8]                 ; 022438AC 003098e5
	mov      r0, #1                   ; 022438B0 0100a0e3
	add      r1, r3, #0x700           ; 022438B4 071c83e2
	ldrh     r2, [r1, #4]             ; 022438B8 b420d1e1
	ldr      r3, [r3, #0x700]         ; 022438BC 003793e5
	mov      r1, #0xd0                ; 022438C0 d010a0e3
	asr      r2, r2, #1               ; 022438C4 c220a0e1
	add      r3, r3, r2, lsl #5       ; 022438C8 823283e0
	mov      r2, #0x10                ; 022438CC 1020a0e3
	bl       Sub_0207F60C             ; 022438D0 4deff8eb
.loc_022438D4:
	ldr      r3, [r8]                 ; 022438D4 003098e5
	ldr      r0, [pc, #0x66c]         ; 022438D8 6c069fe5
	ldr      r1, [r3, #0x6c4]         ; 022438DC c41693e5
	cmp      r1, r0                   ; 022438E0 000051e1
	bgt      .loc_0224390C            ; 022438E4 080000ca
	cmp      r1, #0x190               ; 022438E8 190e51e3
	blt      .loc_02243900            ; 022438EC 030000ba
	beq      .loc_02243ACC            ; 022438F0 7500000a
	cmp      r1, r0                   ; 022438F4 000051e1
	beq      .loc_02243AE0            ; 022438F8 7800000a
	b        .loc_02243BCC            ; 022438FC b20000ea
.loc_02243900:
	cmp      r1, #0x64                ; 02243900 640051e3
	beq      .loc_0224391C            ; 02243904 0400000a
	b        .loc_02243BCC            ; 02243908 af0000ea
.loc_0224390C:
	cmp      r1, #0x1f4               ; 0224390C 7d0f51e3
	bgt      .loc_02243BCC            ; 02243910 ad0000ca
	beq      .loc_022439DC            ; 02243914 3000000a
	b        .loc_02243BCC            ; 02243918 ab0000ea
.loc_0224391C:
	add      r0, r3, #0x600           ; 0224391C 060c83e2
	ldrsh    r1, [r0, #0xd0]          ; 02243920 f01dd0e1
	add      r0, r3, #0x700           ; 02243924 070c83e2
	strh     r1, [r0, #8]             ; 02243928 b810c0e1
	ldr      r2, [r8]                 ; 0224392C 002098e5
	ldr      r0, [r2, #0x6cc]         ; 02243930 cc0692e5
	cmp      r0, #0xa8                ; 02243934 a80050e3
	bge      .loc_02243974            ; 02243938 0d0000aa
	add      r1, r0, #8               ; 0224393C 081080e2
	mov      r5, #6                   ; 02243940 0650a0e3
	mov      r0, r5                   ; 02243944 0500a0e1
	str      r1, [r2, #0x6cc]         ; 02243948 cc1682e5
	bl       BattleSub_02242DD4       ; 0224394C 20fdffeb
	ldr      r0, [r8]                 ; 02243950 000098e5
	sub      r1, r5, #7               ; 02243954 071045e2
	add      r0, r0, #0x600           ; 02243958 060c80e2
	ldrsh    r2, [r0, #0xfa]          ; 0224395C fa2fd0e1
	add      r2, r2, #1               ; 02243960 012082e2
	strh     r2, [r0, #0xfa]          ; 02243964 ba2fc0e1
	ldr      r0, [r8]                 ; 02243968 000098e5
	add      r0, r0, #0x700           ; 0224396C 070c80e2
	strh     r1, [r0, #8]             ; 02243970 b810c0e1
.loc_02243974:
	ldr      r1, [r8]                 ; 02243974 001098e5
	ldr      r0, [r1, #0x550]         ; 02243978 500591e5
	cmp      r0, #0                   ; 0224397C 000050e3
	bge      .loc_02243BCC            ; 02243980 910000aa
	add      r0, r0, #8               ; 02243984 080080e2
	str      r0, [r1, #0x550]         ; 02243988 500581e5
	ldr      r2, [r8]                 ; 0224398C 002098e5
	add      r0, r2, #0x144           ; 02243990 510f82e2
	ldr      r1, [r2, #0x550]         ; 02243994 501592e5
	ldr      r2, [r2, #0x554]         ; 02243998 542592e5
	add      r0, r0, #0x400           ; 0224399C 010b80e2
	bl       Sub_020CA8EC             ; 022439A0 d11bfaeb
	ldr      r2, [r8]                 ; 022439A4 002098e5
	ldr      r0, [r2, #0x6a0]         ; 022439A8 a00692e5
	cmp      r0, r4                   ; 022439AC 040050e1
	beq      .loc_022439C8            ; 022439B0 0400000a
	ldr      r1, [r2, #0x550]         ; 022439B4 501592e5
	ldr      r2, [r2, #0x554]         ; 022439B8 542592e5
	add      r1, r1, #0x18            ; 022439BC 181081e2
	sub      r2, r2, #0x18            ; 022439C0 182042e2
	bl       Sub_0208D814             ; 022439C4 9227f9eb
.loc_022439C8:
	ldr      r2, [r8]                 ; 022439C8 002098e5
	ldr      r0, [r2, #0x6ac]         ; 022439CC ac0692e5
	cmp      r0, r4                   ; 022439D0 040050e1
	beq      .loc_02243BCC            ; 022439D4 7c00000a
	b        .loc_02243BB8            ; 022439D8 760000ea
.loc_022439DC:
	mov      r0, #1                   ; 022439DC 0100a0e3
	ldr      r2, [r3, #0x6c8]         ; 022439E0 c82693e5
	sub      r1, r0, #0x69            ; 022439E4 691040e2
	cmp      r2, r1                   ; 022439E8 010052e1
	strle    r1, [r3, #0x6c8]         ; 022439EC c81683d5
	ble      .loc_02243A1C            ; 022439F0 090000da
	sub      r0, r2, #8               ; 022439F4 080042e2
	str      r0, [r3, #0x6c8]         ; 022439F8 c80683e5
	mov      r0, #6                   ; 022439FC 0600a0e3
	bl       BattleSub_02242DD4       ; 02243A00 f3fcffeb
	ldr      r1, [r8]                 ; 02243A04 001098e5
	mov      r0, #0                   ; 02243A08 0000a0e3
	add      r1, r1, #0x600           ; 02243A0C 061c81e2
	ldrsh    r2, [r1, #0xfa]          ; 02243A10 fa2fd1e1
	add      r2, r2, #1               ; 02243A14 012082e2
	strh     r2, [r1, #0xfa]          ; 02243A18 ba2fc1e1
.loc_02243A1C:
	ldr      r3, [r8]                 ; 02243A1C 003098e5
	mvn      r1, #0x67                ; 02243A20 6710e0e3
	ldr      r2, [r3, #0x550]         ; 02243A24 502593e5
	cmp      r2, r1                   ; 02243A28 010052e1
	strle    r1, [r3, #0x550]         ; 02243A2C 501583d5
	ble      .loc_02243A6C            ; 02243A30 0d0000da
	sub      r0, r2, #8               ; 02243A34 080042e2
	str      r0, [r3, #0x550]         ; 02243A38 500583e5
	ldr      r2, [r8]                 ; 02243A3C 002098e5
	add      r0, r2, #0x144           ; 02243A40 510f82e2
	ldr      r1, [r2, #0x550]         ; 02243A44 501592e5
	ldr      r2, [r2, #0x554]         ; 02243A48 542592e5
	add      r0, r0, #0x400           ; 02243A4C 010b80e2
	bl       Sub_020CA8EC             ; 02243A50 a51bfaeb
	ldr      r1, [r8]                 ; 02243A54 001098e5
	mov      r0, #0                   ; 02243A58 0000a0e3
	add      r1, r1, #0x600           ; 02243A5C 061c81e2
	ldrsh    r2, [r1, #0xfa]          ; 02243A60 fa2fd1e1
	add      r2, r2, #1               ; 02243A64 012082e2
	strh     r2, [r1, #0xfa]          ; 02243A68 ba2fc1e1
.loc_02243A6C:
	cmp      r0, #0                   ; 02243A6C 000050e3
	beq      .loc_02243A94            ; 02243A70 0700000a
	bl       BattleSub_02243514       ; 02243A74 a6feffeb
	ldr      r0, [r8]                 ; 02243A78 000098e5
	add      r0, r0, #0x148           ; 02243A7C 520f80e2
	add      r0, r0, #0x400           ; 02243A80 010b80e2
	bl       Sub_020CA8C8             ; 02243A84 8f1bfaeb
	ldr      r0, [r8]                 ; 02243A88 000098e5
	mov      r1, #0x258               ; 02243A8C 961fa0e3
	str      r1, [r0, #0x6c4]         ; 02243A90 c41680e5
.loc_02243A94:
	ldr      r2, [r8]                 ; 02243A94 002098e5
	ldr      r0, [r2, #0x6a0]         ; 02243A98 a00692e5
	cmp      r0, r4                   ; 02243A9C 040050e1
	beq      .loc_02243AB8            ; 02243AA0 0400000a
	ldr      r1, [r2, #0x550]         ; 02243AA4 501592e5
	ldr      r2, [r2, #0x554]         ; 02243AA8 542592e5
	add      r1, r1, #0x18            ; 02243AAC 181081e2
	sub      r2, r2, #0x18            ; 02243AB0 182042e2
	bl       Sub_0208D814             ; 02243AB4 5627f9eb
.loc_02243AB8:
	ldr      r2, [r8]                 ; 02243AB8 002098e5
	ldr      r0, [r2, #0x6ac]         ; 02243ABC ac0692e5
	cmp      r0, r4                   ; 02243AC0 040050e1
	beq      .loc_02243BCC            ; 02243AC4 4000000a
	b        .loc_02243BB8            ; 02243AC8 3a0000ea
.loc_02243ACC:
	bl       BattleDrawStatPair       ; 02243ACC 5bfdffeb
	ldr      r1, [r8]                 ; 02243AD0 001098e5
	ldr      r0, [r1, #0x6c4]         ; 02243AD4 c40691e5
	add      r0, r0, #1               ; 02243AD8 010080e2
	str      r0, [r1, #0x6c4]         ; 02243ADC c40681e5
.loc_02243AE0:
	ldr      r2, [r8]                 ; 02243AE0 002098e5
	mov      r0, #1                   ; 02243AE4 0100a0e3
	ldr      r1, [r2, #0x6c8]         ; 02243AE8 c81692e5
	cmp      r1, #0                   ; 02243AEC 000051e3
	movge    r1, #0                   ; 02243AF0 0010a0a3
	strge    r1, [r2, #0x6c8]         ; 02243AF4 c81682a5
	bge      .loc_02243B24            ; 02243AF8 090000aa
	add      r0, r1, #8               ; 02243AFC 080081e2
	str      r0, [r2, #0x6c8]         ; 02243B00 c80682e5
	mov      r0, #6                   ; 02243B04 0600a0e3
	bl       BattleSub_02242DD4       ; 02243B08 b1fcffeb
	ldr      r1, [r8]                 ; 02243B0C 001098e5
	mov      r0, #0                   ; 02243B10 0000a0e3
	add      r1, r1, #0x600           ; 02243B14 061c81e2
	ldrsh    r2, [r1, #0xfa]          ; 02243B18 fa2fd1e1
	add      r2, r2, #1               ; 02243B1C 012082e2
	strh     r2, [r1, #0xfa]          ; 02243B20 ba2fc1e1
.loc_02243B24:
	ldr      r2, [r8]                 ; 02243B24 002098e5
	ldr      r1, [r2, #0x550]         ; 02243B28 501592e5
	cmp      r1, #0                   ; 02243B2C 000051e3
	movge    r1, #0                   ; 02243B30 0010a0a3
	strge    r1, [r2, #0x550]         ; 02243B34 501582a5
	bge      .loc_02243B74            ; 02243B38 0d0000aa
	add      r0, r1, #8               ; 02243B3C 080081e2
	str      r0, [r2, #0x550]         ; 02243B40 500582e5
	ldr      r2, [r8]                 ; 02243B44 002098e5
	add      r0, r2, #0x144           ; 02243B48 510f82e2
	ldr      r1, [r2, #0x550]         ; 02243B4C 501592e5
	ldr      r2, [r2, #0x554]         ; 02243B50 542592e5
	add      r0, r0, #0x400           ; 02243B54 010b80e2
	bl       Sub_020CA8EC             ; 02243B58 631bfaeb
	ldr      r1, [r8]                 ; 02243B5C 001098e5
	mov      r0, #0                   ; 02243B60 0000a0e3
	add      r1, r1, #0x600           ; 02243B64 061c81e2
	ldrsh    r2, [r1, #0xfa]          ; 02243B68 fa2fd1e1
	add      r2, r2, #1               ; 02243B6C 012082e2
	strh     r2, [r1, #0xfa]          ; 02243B70 ba2fc1e1
.loc_02243B74:
	cmp      r0, #0                   ; 02243B74 000050e3
	ldrne    r0, [r8]                 ; 02243B78 00009815
	movne    r1, #0x64                ; 02243B7C 6410a013
	strne    r1, [r0, #0x6c4]         ; 02243B80 c4168015
	ldr      r2, [r8]                 ; 02243B84 002098e5
	ldr      r0, [r2, #0x6a0]         ; 02243B88 a00692e5
	cmp      r0, r4                   ; 02243B8C 040050e1
	beq      .loc_02243BA8            ; 02243B90 0400000a
	ldr      r1, [r2, #0x550]         ; 02243B94 501592e5
	ldr      r2, [r2, #0x554]         ; 02243B98 542592e5
	add      r1, r1, #0x18            ; 02243B9C 181081e2
	sub      r2, r2, #0x18            ; 02243BA0 182042e2
	bl       Sub_0208D814             ; 02243BA4 1a27f9eb
.loc_02243BA8:
	ldr      r2, [r8]                 ; 02243BA8 002098e5
	ldr      r0, [r2, #0x6ac]         ; 02243BAC ac0692e5
	cmp      r0, r4                   ; 02243BB0 040050e1
	beq      .loc_02243BCC            ; 02243BB4 0400000a
.loc_02243BB8:
	ldr      r1, [r2, #0x550]         ; 02243BB8 501592e5
	ldr      r2, [r2, #0x554]         ; 02243BBC 542592e5
	sub      r1, r1, #0xc             ; 02243BC0 0c1041e2
	sub      r2, r2, #0x14            ; 02243BC4 142042e2
	bl       Sub_0208D814             ; 02243BC8 1127f9eb
.loc_02243BCC:
	ldr      r1, [r8]                 ; 02243BCC 001098e5
	add      r0, r1, #0x700           ; 02243BD0 070c81e2
	ldrsh    r0, [r0, #0xe]           ; 02243BD4 fe00d0e1
	cmp      r0, #4                   ; 02243BD8 040050e3
	addls    pc, pc, r0, lsl #2       ; 02243BDC 00f18f90
	b        .loc_02243F38            ; 02243BE0 d40000ea
.loc_02243BE4:
	b        .loc_02243F38            ; 02243BE4 d30000ea
.loc_02243BE8:
	b        .loc_02243BF8            ; 02243BE8 020000ea
.loc_02243BEC:
	b        .loc_02243D1C            ; 02243BEC 4a0000ea
.loc_02243BF0:
	b        .loc_02243D64            ; 02243BF0 5b0000ea
.loc_02243BF4:
	b        .loc_02243E24            ; 02243BF4 8a0000ea
.loc_02243BF8:
	add      r0, r1, #0x148           ; 02243BF8 520f81e2
	add      r0, r0, #0x400           ; 02243BFC 010b80e2
	bl       Sub_020CA8C8             ; 02243C00 301bfaeb
	ldr      r2, [r8]                 ; 02243C04 002098e5
	ldr      r0, [r2, #0x550]         ; 02243C08 500592e5
	cmp      r0, #0                   ; 02243C0C 000050e3
	addne    sp, sp, #0x40            ; 02243C10 40d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243C14 f88fbd18
	add      r0, r2, #0x700           ; 02243C18 070c82e2
	ldrsh    r0, [r0, #0xc]           ; 02243C1C fc00d0e1
	cmp      r0, #0                   ; 02243C20 000050e3
	beq      .loc_02243D08            ; 02243C24 3700000a
	ldr      r0, [r2, #0x548]         ; 02243C28 480592e5
	cmp      r0, r4                   ; 02243C2C 040050e1
	bne      .loc_02243CE0            ; 02243C30 2a00001a
	mov      r1, #0x1e                ; 02243C34 1e10a0e3
	str      r1, [r2, #0x714]         ; 02243C38 141782e5
	ldr      r3, [r8]                 ; 02243C3C 003098e5
	add      r4, sp, #0x1c            ; 02243C40 1c408de2
	ldr      r2, [r3, #0x550]         ; 02243C44 502593e5
	ldr      r0, [r3, #0x714]         ; 02243C48 140793e5
	add      r2, r2, #8               ; 02243C4C 082082e2
	add      r0, r2, r0               ; 02243C50 000082e0
	str      r0, [r3, #0x558]         ; 02243C54 580583e5
	ldr      r3, [r8]                 ; 02243C58 003098e5
	mov      r0, r4                   ; 02243C5C 0400a0e1
	ldr      r2, [r3, #0x554]         ; 02243C60 542593e5
	sub      r2, r2, #0x20            ; 02243C64 202042e2
	str      r2, [r3, #0x55c]         ; 02243C68 5c2583e5
	ldr      r6, [r8]                 ; 02243C6C 006098e5
	mov      r3, #0                   ; 02243C70 0030a0e3
	ldr      r5, [r6, #0x558]         ; 02243C74 585596e5
	mov      r2, #1                   ; 02243C78 0120a0e3
	str      r5, [sp]                 ; 02243C7C 00508de5
	ldr      r5, [r6, #0x55c]         ; 02243C80 5c5596e5
	str      r5, [sp, #4]             ; 02243C84 04508de5
	bl       Sub_020CA7AC             ; 02243C88 c71afaeb
	ldr      r2, [r8]                 ; 02243C8C 002098e5
	mov      r0, #0                   ; 02243C90 0000a0e3
	stm      sp, {r0, r4}             ; 02243C94 11008de8
	add      r0, r2, #0x700           ; 02243C98 070c82e2
	ldrsh    r3, [r0, #0xc]           ; 02243C9C fc30d0e1
	add      r0, r2, #0x148           ; 02243CA0 520f82e2
	add      r1, sp, #8               ; 02243CA4 08108de2
	ldr      r1, [r1, r3, lsl #2]     ; 02243CA8 031191e7
	mov      r2, #0                   ; 02243CAC 0020a0e3
	add      r0, r0, #0x400           ; 02243CB0 010b80e2
	mov      r3, #5                   ; 02243CB4 0530a0e3
	bl       Sub_020CA830             ; 02243CB8 dc1afaeb
	ldr      r0, [r8]                 ; 02243CBC 000098e5
	mov      r1, #0x1000              ; 02243CC0 011aa0e3
	str      r1, [r0, #0x710]         ; 02243CC4 101780e5
	ldr      r0, [r8]                 ; 02243CC8 000098e5
	ldr      r1, [r0, #0x710]         ; 02243CCC 101790e5
	add      r0, r0, #0x148           ; 02243CD0 520f80e2
	mov      r2, r1                   ; 02243CD4 0120a0e1
	add      r0, r0, #0x400           ; 02243CD8 010b80e2
	bl       Sub_020CA994             ; 02243CDC 2c1bfaeb
.loc_02243CE0:
	ldr      r0, [r8]                 ; 02243CE0 000098e5
	add      r0, r0, #0x700           ; 02243CE4 070c80e2
	ldrsh    r1, [r0, #0xe]           ; 02243CE8 fe10d0e1
	add      r1, r1, #1               ; 02243CEC 011081e2
	strh     r1, [r0, #0xe]           ; 02243CF0 be10c0e1
	ldr      r0, [r8]                 ; 02243CF4 000098e5
	add      r0, r0, #0x600           ; 02243CF8 060c80e2
	ldrsh    r1, [r0, #0xfa]          ; 02243CFC fa1fd0e1
	add      r1, r1, #1               ; 02243D00 011081e2
	strh     r1, [r0, #0xfa]          ; 02243D04 ba1fc0e1
.loc_02243D08:
	ldr      r0, [r8]                 ; 02243D08 000098e5
	mov      r1, #0x19                ; 02243D0C 1910a0e3
	str      r1, [r0, #0x718]         ; 02243D10 181780e5
	add      sp, sp, #0x40            ; 02243D14 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243D18 f88fbde8
.loc_02243D1C:
	ldr      r0, [r1, #0x718]         ; 02243D1C 180791e5
	add      sp, sp, #0x40            ; 02243D20 40d08de2
	cmp      r0, #0                   ; 02243D24 000050e3
	subne    r0, r0, #1               ; 02243D28 01004012
	strne    r0, [r1, #0x718]         ; 02243D2C 18078115
	ldr      r1, [r8]                 ; 02243D30 001098e5
	ldr      r0, [r1, #0x718]         ; 02243D34 180791e5
	cmp      r0, #0                   ; 02243D38 000050e3
	addeq    r0, r1, #0x700           ; 02243D3C 070c8102
	ldrsheq  r1, [r0, #0xe]           ; 02243D40 fe10d001
	addeq    r1, r1, #1               ; 02243D44 01108102
	strheq   r1, [r0, #0xe]           ; 02243D48 be10c001
	ldr      r0, [r8]                 ; 02243D4C 000098e5
	add      r0, r0, #0x600           ; 02243D50 060c80e2
	ldrsh    r1, [r0, #0xfa]          ; 02243D54 fa1fd0e1
	add      r1, r1, #1               ; 02243D58 011081e2
	strh     r1, [r0, #0xfa]          ; 02243D5C ba1fc0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243D60 f88fbde8
.loc_02243D64:
	ldr      r0, [r1, #0x714]         ; 02243D64 140791e5
	cmp      r0, #0                   ; 02243D68 000050e3
	subne    r0, r0, #3               ; 02243D6C 03004012
	strne    r0, [r1, #0x714]         ; 02243D70 14078115
	ldr      r2, [r8]                 ; 02243D74 002098e5
	ldr      r1, [r2, #0x550]         ; 02243D78 501592e5
	ldr      r0, [r2, #0x714]         ; 02243D7C 140792e5
	add      r1, r1, #8               ; 02243D80 081081e2
	add      r0, r1, r0               ; 02243D84 000081e0
	str      r0, [r2, #0x558]         ; 02243D88 580582e5
	ldr      r1, [r8]                 ; 02243D8C 001098e5
	ldr      r0, [r1, #0x554]         ; 02243D90 540591e5
	sub      r0, r0, #0x20            ; 02243D94 200040e2
	str      r0, [r1, #0x55c]         ; 02243D98 5c0581e5
	ldr      r1, [r8]                 ; 02243D9C 001098e5
	ldr      r0, [r1, #0x710]         ; 02243DA0 100791e5
	sub      r0, r0, #0x29            ; 02243DA4 290040e2
	str      r0, [r1, #0x710]         ; 02243DA8 100781e5
	ldr      r1, [r8]                 ; 02243DAC 001098e5
	ldr      r0, [r1, #0x714]         ; 02243DB0 140791e5
	cmp      r0, #0                   ; 02243DB4 000050e3
	bne      .loc_02243DD8            ; 02243DB8 0600001a
	ldr      r0, [pc, #0x18c]         ; 02243DBC 8c019fe5
	str      r0, [r1, #0x710]         ; 02243DC0 100781e5
	ldr      r0, [r8]                 ; 02243DC4 000098e5
	add      r0, r0, #0x700           ; 02243DC8 070c80e2
	ldrsh    r1, [r0, #0xe]           ; 02243DCC fe10d0e1
	add      r1, r1, #1               ; 02243DD0 011081e2
	strh     r1, [r0, #0xe]           ; 02243DD4 be10c0e1
.loc_02243DD8:
	ldr      r0, [r8]                 ; 02243DD8 000098e5
	ldr      r1, [r0, #0x710]         ; 02243DDC 101790e5
	add      r0, r0, #0x148           ; 02243DE0 520f80e2
	mov      r2, r1                   ; 02243DE4 0120a0e1
	add      r0, r0, #0x400           ; 02243DE8 010b80e2
	bl       Sub_020CA994             ; 02243DEC e81afaeb
	ldr      r2, [r8]                 ; 02243DF0 002098e5
	add      r0, r2, #0x148           ; 02243DF4 520f82e2
	ldr      r1, [r2, #0x558]         ; 02243DF8 581592e5
	ldr      r2, [r2, #0x55c]         ; 02243DFC 5c2592e5
	add      r0, r0, #0x400           ; 02243E00 010b80e2
	bl       Sub_020CA8EC             ; 02243E04 b81afaeb
	ldr      r0, [r8]                 ; 02243E08 000098e5
	add      sp, sp, #0x40            ; 02243E0C 40d08de2
	add      r0, r0, #0x600           ; 02243E10 060c80e2
	ldrsh    r1, [r0, #0xfa]          ; 02243E14 fa1fd0e1
	add      r1, r1, #1               ; 02243E18 011081e2
	strh     r1, [r0, #0xfa]          ; 02243E1C ba1fc0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243E20 f88fbde8
.loc_02243E24:
	ldr      r0, [r1, #0x548]         ; 02243E24 480591e5
	cmp      r0, r4                   ; 02243E28 040050e1
	bne      .loc_02243EE0            ; 02243E2C 2b00001a
	mov      r0, #0                   ; 02243E30 0000a0e3
	str      r0, [r1, #0x714]         ; 02243E34 140781e5
	ldr      r2, [r8]                 ; 02243E38 002098e5
	add      r4, sp, #0x1c            ; 02243E3C 1c408de2
	ldr      r1, [r2, #0x550]         ; 02243E40 501592e5
	ldr      r0, [r2, #0x714]         ; 02243E44 140792e5
	add      r1, r1, #8               ; 02243E48 081081e2
	add      r0, r1, r0               ; 02243E4C 000081e0
	str      r0, [r2, #0x558]         ; 02243E50 580582e5
	ldr      r2, [r8]                 ; 02243E54 002098e5
	mov      r0, r4                   ; 02243E58 0400a0e1
	ldr      r1, [r2, #0x554]         ; 02243E5C 541592e5
	mov      r3, #0                   ; 02243E60 0030a0e3
	sub      r1, r1, #0x20            ; 02243E64 201041e2
	str      r1, [r2, #0x55c]         ; 02243E68 5c1582e5
	ldr      r6, [r8]                 ; 02243E6C 006098e5
	mov      r1, #0x1e                ; 02243E70 1e10a0e3
	ldr      r5, [r6, #0x558]         ; 02243E74 585596e5
	mov      r2, #1                   ; 02243E78 0120a0e3
	str      r5, [sp]                 ; 02243E7C 00508de5
	ldr      r5, [r6, #0x55c]         ; 02243E80 5c5596e5
	str      r5, [sp, #4]             ; 02243E84 04508de5
	bl       Sub_020CA7AC             ; 02243E88 471afaeb
	ldr      r2, [r8]                 ; 02243E8C 002098e5
	mov      r0, #0                   ; 02243E90 0000a0e3
	stm      sp, {r0, r4}             ; 02243E94 11008de8
	add      r0, r2, #0x700           ; 02243E98 070c82e2
	ldrsh    r3, [r0, #0xc]           ; 02243E9C fc30d0e1
	add      r0, r2, #0x148           ; 02243EA0 520f82e2
	add      r1, sp, #8               ; 02243EA4 08108de2
	ldr      r1, [r1, r3, lsl #2]     ; 02243EA8 031191e7
	mov      r2, #0                   ; 02243EAC 0020a0e3
	add      r0, r0, #0x400           ; 02243EB0 010b80e2
	mov      r3, #5                   ; 02243EB4 0530a0e3
	bl       Sub_020CA830             ; 02243EB8 5c1afaeb
	ldr      r0, [r8]                 ; 02243EBC 000098e5
	mov      r1, #0x1000              ; 02243EC0 011aa0e3
	str      r1, [r0, #0x710]         ; 02243EC4 101780e5
	ldr      r0, [r8]                 ; 02243EC8 000098e5
	ldr      r1, [r0, #0x710]         ; 02243ECC 101790e5
	add      r0, r0, #0x148           ; 02243ED0 520f80e2
	mov      r2, r1                   ; 02243ED4 0120a0e1
	add      r0, r0, #0x400           ; 02243ED8 010b80e2
	bl       Sub_020CA994             ; 02243EDC ac1afaeb
.loc_02243EE0:
	ldr      r2, [r8]                 ; 02243EE0 002098e5
	ldr      r1, [r2, #0x550]         ; 02243EE4 501592e5
	ldr      r0, [r2, #0x714]         ; 02243EE8 140792e5
	add      r1, r1, #8               ; 02243EEC 081081e2
	add      r0, r1, r0               ; 02243EF0 000081e0
	str      r0, [r2, #0x558]         ; 02243EF4 580582e5
	ldr      r1, [r8]                 ; 02243EF8 001098e5
	ldr      r0, [r1, #0x554]         ; 02243EFC 540591e5
	sub      r0, r0, #0x20            ; 02243F00 200040e2
	str      r0, [r1, #0x55c]         ; 02243F04 5c0581e5
	ldr      r0, [r8]                 ; 02243F08 000098e5
	ldr      r1, [r0, #0x710]         ; 02243F0C 101790e5
	add      r0, r0, #0x148           ; 02243F10 520f80e2
	mov      r2, r1                   ; 02243F14 0120a0e1
	add      r0, r0, #0x400           ; 02243F18 010b80e2
	bl       Sub_020CA994             ; 02243F1C 9c1afaeb
	ldr      r2, [r8]                 ; 02243F20 002098e5
	add      r0, r2, #0x148           ; 02243F24 520f82e2
	ldr      r1, [r2, #0x558]         ; 02243F28 581592e5
	ldr      r2, [r2, #0x55c]         ; 02243F2C 5c2592e5
	add      r0, r0, #0x400           ; 02243F30 010b80e2
	bl       Sub_020CA8EC             ; 02243F34 6c1afaeb
.loc_02243F38:
	add      sp, sp, #0x40            ; 02243F38 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243F3C f88fbde8
	.word    0x0225F0B8          ; 02243F40
	.word    0x0225F900          ; 02243F44
	.word    0x0225FB7C          ; 02243F48
	.word    0x00000191          ; 02243F4C
	.word    0x00000E66          ; 02243F50


BattleSignCreate::
; Uses multiply instructions
; Contains a loop
; arm at 0x02243F54, 0x244 bytes
; calls: BattleFindUnitIndex
; called from 8 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02243F54 f84f2de9
	ldr      r4, [pc, #0x224]         ; 02243F58 24429fe5
	mov      sl, r0                   ; 02243F5C 00a0a0e1
	ldr      r0, [r4]                 ; 02243F60 000094e5
	mov      r8, r3                   ; 02243F64 0380a0e1
	mov      sb, r1                   ; 02243F68 0190a0e1
	mov      r5, #0                   ; 02243F6C 0050a0e3
	mov      r3, #0x14                ; 02243F70 1430a0e3
.loc_02243F74:
	mul      r7, r5, r3               ; 02243F74 950307e0
	add      r1, r0, r7               ; 02243F78 071080e0
	add      r1, r1, #0xa00           ; 02243F7C 0a1c81e2
	ldrh     r4, [r1]                 ; 02243F80 b040d1e1
	cmp      r4, #0                   ; 02243F84 000054e3
	bne      .loc_0224416C            ; 02243F88 7700001a
	ldr      r5, [pc, #0x1f0]         ; 02243F8C f0519fe5
	mov      r0, #1                   ; 02243F90 0100a0e3
	strh     r0, [r1]                 ; 02243F94 b000c1e1
	ldr      r1, [r5]                 ; 02243F98 001095e5
	ldr      r0, [pc, #0x1e4]         ; 02243F9C e4019fe5
	add      r1, r1, r7               ; 02243FA0 071081e0
	strb     sl, [r1, #0xa02]         ; 02243FA4 02aac1e5
	ldr      r1, [r5]                 ; 02243FA8 001095e5
	add      r3, sb, r0               ; 02243FAC 003089e0
	add      r0, r1, r7               ; 02243FB0 070081e0
	strb     r3, [r0, #0xa03]         ; 02243FB4 033ac0e5
	ldr      r0, [r5]                 ; 02243FB8 000095e5
	mov      fp, #0                   ; 02243FBC 00b0a0e3
	add      r0, r0, r7               ; 02243FC0 070080e0
	strb     r2, [r0, #0xa04]         ; 02243FC4 042ac0e5
	ldr      r0, [r5]                 ; 02243FC8 000095e5
	mov      r6, #0x30                ; 02243FCC 3060a0e3
	add      r0, r0, r7               ; 02243FD0 070080e0
	strb     fp, [r0, #0xa05]         ; 02243FD4 05bac0e5
	ldr      r0, [r5]                 ; 02243FD8 000095e5
	mov      r4, #0x114               ; 02243FDC 454fa0e3
	add      r1, r0, r7               ; 02243FE0 071080e0
	ldrb     r0, [r1, #0xa02]         ; 02243FE4 020ad1e5
	smulbb   r0, r0, r6               ; 02243FE8 800660e1
	add      r0, r0, #0x20            ; 02243FEC 200080e2
	str      r0, [r1, #0x9f4]         ; 02243FF0 f40981e5
	ldr      r0, [r5]                 ; 02243FF4 000095e5
	add      r3, r0, r7               ; 02243FF8 073080e0
	ldrb     r0, [r3, #0xa04]         ; 02243FFC 040ad3e5
	cmp      r0, #0                   ; 02244000 000050e3
	beq      .loc_02244084            ; 02244004 1e00000a
	mov      r2, #0xb0                ; 02244008 b020a0e3
	mov      r0, sl                   ; 0224400C 0a00a0e1
	mov      r1, fp                   ; 02244010 0b10a0e1
	str      r2, [r3, #0x9f8]         ; 02244014 f82983e5
	bl       BattleFindUnitIndex      ; 02244018 8f3100eb
	smulbb   r1, r0, r4               ; 0224401C 800461e1
	ldr      r0, [pc, #0x164]         ; 02244020 64019fe5
	ldrsb    r0, [r0, r1]             ; 02244024 d10090e1
	cmp      r0, #2                   ; 02244028 020050e3
	blt      .loc_02244110            ; 0224402C 370000ba
	cmp      r8, #0                   ; 02244030 000058e3
	beq      .loc_02244110            ; 02244034 3500000a
	mov      r0, sl                   ; 02244038 0a00a0e1
	mov      r1, fp                   ; 0224403C 0b10a0e1
	bl       BattleFindUnitIndex      ; 02244040 853100eb
	smulbb   r2, r0, r4               ; 02244044 800462e1
	ldr      r1, [pc, #0x140]         ; 02244048 40119fe5
	ldr      r0, [r5]                 ; 0224404C 000095e5
	ldrsb    r3, [r1, r2]             ; 02244050 d23091e1
	add      r2, r0, r7               ; 02244054 072080e0
	mov      r0, sl                   ; 02244058 0a00a0e1
	mul      r1, r3, r6               ; 0224405C 930601e0
	add      r3, r1, #0x20            ; 02244060 203081e2
	mov      r1, fp                   ; 02244064 0b10a0e1
	str      r3, [r2, #0x9f4]         ; 02244068 f43982e5
	bl       BattleFindUnitIndex      ; 0224406C 7a3100eb
	smulbb   r1, r0, r4               ; 02244070 800461e1
	ldr      r0, [pc, #0x110]         ; 02244074 10019fe5
	ldr      r2, [r5]                 ; 02244078 002095e5
	ldrsb    r1, [r0, r1]             ; 0224407C d11090e1
	b        .loc_022440F4            ; 02244080 1b0000ea
.loc_02244084:
	mov      r0, sl                   ; 02244084 0a00a0e1
	mov      r1, #1                   ; 02244088 0110a0e3
	str      r6, [r3, #0x9f8]         ; 0224408C f86983e5
	bl       BattleFindUnitIndex      ; 02244090 713100eb
	smulbb   r0, r0, r4               ; 02244094 800460e1
	ldr      fp, [pc, #0xec]          ; 02244098 ecb09fe5
	ldrsb    r0, [fp, r0]             ; 0224409C d0009be1
	cmp      r0, #2                   ; 022440A0 020050e3
	blt      .loc_02244110            ; 022440A4 190000ba
	cmp      r8, #0                   ; 022440A8 000058e3
	beq      .loc_02244110            ; 022440AC 1700000a
	mov      r0, sl                   ; 022440B0 0a00a0e1
	mov      r1, #1                   ; 022440B4 0110a0e3
	bl       BattleFindUnitIndex      ; 022440B8 673100eb
	smulbb   r2, r0, r4               ; 022440BC 800462e1
	ldr      r1, [pc, #0xc8]          ; 022440C0 c8109fe5
	ldr      r0, [r5]                 ; 022440C4 000095e5
	ldrsb    r3, [r1, r2]             ; 022440C8 d23091e1
	add      r2, r0, r7               ; 022440CC 072080e0
	mov      r0, sl                   ; 022440D0 0a00a0e1
	mul      r1, r3, r6               ; 022440D4 930601e0
	add      r3, r1, #0x20            ; 022440D8 203081e2
	mov      r1, #1                   ; 022440DC 0110a0e3
	str      r3, [r2, #0x9f4]         ; 022440E0 f43982e5
	bl       BattleFindUnitIndex      ; 022440E4 5c3100eb
	smulbb   r0, r0, r4               ; 022440E8 800460e1
	ldrsb    r1, [fp, r0]             ; 022440EC d0109be1
	ldr      r2, [r5]                 ; 022440F0 002095e5
.loc_022440F4:
	add      r0, r2, #0x1f4           ; 022440F4 7d0f82e2
	add      r3, r0, #0x800           ; 022440F8 023b80e2
	ldr      r2, [r3, r7]             ; 022440FC 072093e7
	sub      r1, r1, #1               ; 02244100 011041e2
	mov      r0, #0x18                ; 02244104 1800a0e3
	mla      r0, r1, r0, r2           ; 02244108 912020e0
	str      r0, [r3, r7]             ; 0224410C 070083e7
.loc_02244110:
	ldr      r0, [pc, #0x7c]          ; 02244110 7c009fe5
	add      r0, sb, r0               ; 02244114 000089e0
	lsl      r0, r0, #0x10            ; 02244118 0008a0e1
	asr      r0, r0, #0x10            ; 0224411C 4008a0e1
	lsl      r0, r0, #0x10            ; 02244120 0008a0e1
	lsr      r0, r0, #0x10            ; 02244124 2008a0e1
	cmp      r0, #1                   ; 02244128 010050e3
	bhi      .loc_02244154            ; 0224412C 0800008a
	ldr      r0, [pc, #0x4c]          ; 02244130 4c009fe5
	ldr      r0, [r0]                 ; 02244134 000090e5
	add      r1, r0, r7               ; 02244138 071080e0
	ldrb     r0, [r1, #0xa04]         ; 0224413C 040ad1e5
	cmp      r0, #0                   ; 02244140 000050e3
	movne    r0, #0x9c                ; 02244144 9c00a013
	strne    r0, [r1, #0x9f8]         ; 02244148 f8098115
	moveq    r0, #0x1c                ; 0224414C 1c00a003
	streq    r0, [r1, #0x9f8]         ; 02244150 f8098105
.loc_02244154:
	ldr      r0, [pc, #0x28]          ; 02244154 28009fe5
	ldr      r1, [r0]                 ; 02244158 001090e5
	ldr      r0, [r1, #0xa58]         ; 0224415C 580a91e5
	add      r0, r0, #1               ; 02244160 010080e2
	str      r0, [r1, #0xa58]         ; 02244164 580a81e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02244168 f88fbde8
.loc_0224416C:
	add      r1, r5, #1               ; 0224416C 011085e2
	lsl      r1, r1, #0x10            ; 02244170 0118a0e1
	lsr      r5, r1, #0x10            ; 02244174 2158a0e1
	cmp      r5, #5                   ; 02244178 050055e3
	blo      .loc_02243F74            ; 0224417C 7cffff3a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02244180 f88fbde8
	.word    0x0225F900          ; 02244184
	.word    0xFFFFD8F0          ; 02244188
	.word    0x0225FBEB          ; 0224418C
	.word    0x0225FBEA          ; 02244190
	.word    0xFFFFD8C6          ; 02244194


BattleSignsBusy::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02244198, 0x48 bytes, class: strlen
; called from 8 known site(s)
	.arm
	ldr      r0, [pc, #0x3c]          ; 02244198 3c009fe5
	mov      r2, #0                   ; 0224419C 0020a0e3
	ldr      r3, [r0]                 ; 022441A0 003090e5
	mov      r1, #0x14                ; 022441A4 1410a0e3
.loc_022441A8:
	mla      r0, r2, r1, r3           ; 022441A8 923120e0
	add      r0, r0, #0xa00           ; 022441AC 0a0c80e2
	ldrh     r0, [r0]                 ; 022441B0 b000d0e1
	cmp      r0, #0                   ; 022441B4 000050e3
	movne    r0, #1                   ; 022441B8 0100a013
	bxne     lr                       ; 022441BC 1eff2f11
	add      r0, r2, #1               ; 022441C0 010082e2
	lsl      r0, r0, #0x10            ; 022441C4 0008a0e1
	lsr      r2, r0, #0x10            ; 022441C8 2028a0e1
	cmp      r2, #5                   ; 022441CC 050052e3
	blo      .loc_022441A8            ; 022441D0 f4ffff3a
	mov      r0, #0                   ; 022441D4 0000a0e3
	bx       lr                       ; 022441D8 1eff2fe1
	.word    0x0225F900          ; 022441DC


BattleSub_022441E0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022441E0, 0x64 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 022441E0 f0472de9
	mov      r8, #0                   ; 022441E4 0080a0e3
	mov      r6, #0x14                ; 022441E8 1460a0e3
	ldr      r4, [pc, #0x4c]          ; 022441EC 4c409fe5
	mov      r7, r8                   ; 022441F0 0870a0e1
	mvn      r5, #0                   ; 022441F4 0050e0e3
	mov      sl, r6                   ; 022441F8 06a0a0e1
.loc_022441FC:
	mul      sb, r8, sl               ; 022441FC 980a09e0
	ldr      r0, [r4]                 ; 02244200 000094e5
	mov      r1, r7                   ; 02244204 0710a0e1
	add      r0, r0, #0x1f4           ; 02244208 7d0f80e2
	add      r0, r0, #0x800           ; 0224420C 020b80e2
	mov      r2, r6                   ; 02244210 0620a0e1
	add      r0, r0, sb               ; 02244214 090080e0
	bl       MiCpuFill8               ; 02244218 5a0ff7eb
	add      r0, r8, #1               ; 0224421C 010088e2
	ldr      r1, [r4]                 ; 02244220 001094e5
	lsl      r0, r0, #0x10            ; 02244224 0008a0e1
	add      r1, r1, sb               ; 02244228 091081e0
	lsr      r8, r0, #0x10            ; 0224422C 2088a0e1
	str      r5, [r1, #0x9fc]         ; 02244230 fc5981e5
	cmp      r8, #5                   ; 02244234 050058e3
	blo      .loc_022441FC            ; 02244238 efffff3a
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224423C f087bde8
	.word    0x0225F900          ; 02244240


BattleSub_02244244::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02244244, 0x78 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02244244 f0472de9
	mov      r8, #0                   ; 02244248 0080a0e3
	mov      r6, #0x14                ; 0224424C 1460a0e3
	ldr      r4, [pc, #0x60]          ; 02244250 60409fe5
	mov      r7, r8                   ; 02244254 0870a0e1
	mvn      r5, #0                   ; 02244258 0050e0e3
	mov      sl, r6                   ; 0224425C 06a0a0e1
.loc_02244260:
	mul      sb, r8, sl               ; 02244260 980a09e0
	ldr      r0, [r4]                 ; 02244264 000094e5
	add      r0, r0, #0x1fc           ; 02244268 7f0f80e2
	add      r0, r0, #0x800           ; 0224426C 020b80e2
	add      r0, r0, sb               ; 02244270 090080e0
	bl       Sub_020CA8C8             ; 02244274 9319faeb
	ldr      r0, [r4]                 ; 02244278 000094e5
	mov      r1, r7                   ; 0224427C 0710a0e1
	add      r0, r0, #0x1f4           ; 02244280 7d0f80e2
	add      r0, r0, #0x800           ; 02244284 020b80e2
	mov      r2, r6                   ; 02244288 0620a0e1
	add      r0, r0, sb               ; 0224428C 090080e0
	bl       MiCpuFill8               ; 02244290 3c0ff7eb
	add      r0, r8, #1               ; 02244294 010088e2
	ldr      r1, [r4]                 ; 02244298 001094e5
	lsl      r0, r0, #0x10            ; 0224429C 0008a0e1
	add      r1, r1, sb               ; 022442A0 091081e0
	lsr      r8, r0, #0x10            ; 022442A4 2088a0e1
	str      r5, [r1, #0x9fc]         ; 022442A8 fc5981e5
	cmp      r8, #5                   ; 022442AC 050058e3
	blo      .loc_02244260            ; 022442B0 eaffff3a
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 022442B4 f087bde8
	.word    0x0225F900          ; 022442B8


BattleSignsUpdate::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022442BC, 0x1DC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022442BC f84f2de9
	sub      sp, sp, #0x58            ; 022442C0 58d04de2
	; ptr 0x0225F100
	ldr      r4, [pc, #0x1c4]         ; 022442C4 c4419fe5
	add      r3, sp, #8               ; 022442C8 08308de2
	mov      r2, #0x16                ; 022442CC 1620a0e3
.loc_022442D0:
	ldrb     r0, [r4, #1]             ; 022442D0 0100d4e5
	ldrb     r1, [r4], #2             ; 022442D4 0210d4e4
	subs     r2, r2, #1               ; 022442D8 012052e2
	strb     r0, [r3, #1]             ; 022442DC 0100c3e5
	strb     r1, [r3], #2             ; 022442E0 0210c3e4
	bne      .loc_022442D0            ; 022442E4 f9ffff1a
	ldr      r4, [pc, #0x1a4]         ; 022442E8 a4419fe5
	ldr      r0, [r4]                 ; 022442EC 000094e5
	ldr      r0, [r0, #0xa58]         ; 022442F0 580a90e5
	cmp      r0, #0                   ; 022442F4 000050e3
	addeq    sp, sp, #0x58            ; 022442F8 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022442FC f88fbd08
	mov      sb, #0                   ; 02244300 0090a0e3
	mvn      r5, #0                   ; 02244304 0050e0e3
	add      r8, sp, #0x34            ; 02244308 34808de2
	mov      r7, sb                   ; 0224430C 0970a0e1
	add      r6, sp, #8               ; 02244310 08608de2
	mov      fp, #0x14                ; 02244314 14b0a0e3
.loc_02244318:
	mul      sl, sb, fp               ; 02244318 990b0ae0
	ldr      r0, [r4]                 ; 0224431C 000094e5
	add      r1, r0, sl               ; 02244320 0a1080e0
	add      r0, r1, #0xa00           ; 02244324 0a0c81e2
	ldrh     r0, [r0]                 ; 02244328 b000d0e1
	cmp      r0, #1                   ; 0224432C 010050e3
	bne      .loc_022443B8            ; 02244330 2000001a
	ldr      r2, [r1, #0x9f4]         ; 02244334 f42991e5
	mov      r0, r8                   ; 02244338 0800a0e1
	str      r2, [sp]                 ; 0224433C 00208de5
	ldr      r2, [r1, #0x9f8]         ; 02244340 f82991e5
	mov      r1, #8                   ; 02244344 0810a0e3
	str      r2, [sp, #4]             ; 02244348 04208de5
	mov      r2, r7                   ; 0224434C 0720a0e1
	mov      r3, r7                   ; 02244350 0730a0e1
	bl       Sub_020CA7AC             ; 02244354 1419faeb
	ldr      r1, [r4]                 ; 02244358 001094e5
	mov      r2, r7                   ; 0224435C 0720a0e1
	add      r0, r1, sl               ; 02244360 0a0081e0
	ldrb     r3, [r0, #0xa03]         ; 02244364 033ad0e5
	add      r0, r1, #0x1fc           ; 02244368 7f0f81e2
	add      r0, r0, #0x800           ; 0224436C 020b80e2
	add      r1, r3, #0x97            ; 02244370 971083e2
	add      r1, r1, #0x600           ; 02244374 061c81e2
	lsl      r1, r1, #0x10            ; 02244378 0118a0e1
	ldrb     r3, [r6, r3]             ; 0224437C 0330d6e7
	stm      sp, {r7, r8}             ; 02244380 80018de8
	add      r0, r0, sl               ; 02244384 0a0080e0
	asr      r1, r1, #0x10            ; 02244388 4118a0e1
	bl       Sub_020CA7D4             ; 0224438C 1019faeb
	ldr      r0, [r4]                 ; 02244390 000094e5
	add      r0, r0, sl               ; 02244394 0a0080e0
	strb     r7, [r0, #0xa05]         ; 02244398 057ac0e5
	ldr      r0, [r4]                 ; 0224439C 000094e5
	add      r0, r0, sl               ; 022443A0 0a0080e0
	add      r0, r0, #0xa00           ; 022443A4 0a0c80e2
	ldrh     r1, [r0]                 ; 022443A8 b010d0e1
	add      r1, r1, #1               ; 022443AC 011081e2
	strh     r1, [r0]                 ; 022443B0 b010c0e1
	b        .loc_02244474            ; 022443B4 2e0000ea
.loc_022443B8:
	cmp      r0, #2                   ; 022443B8 020050e3
	bne      .loc_02244474            ; 022443BC 2c00001a
	ldrb     r0, [r1, #0xa03]         ; 022443C0 030ad1e5
	cmp      r0, #0x2a                ; 022443C4 2a0050e3
	cmpne    r0, #0x2b                ; 022443C8 2b005013
	beq      .loc_022443E4            ; 022443CC 0400000a
	ldrb     r0, [r1, #0xa05]         ; 022443D0 050ad1e5
	tst      r0, #1                   ; 022443D4 010010e3
	ldrne    r0, [r1, #0x9f8]         ; 022443D8 f8099115
	subne    r0, r0, #1               ; 022443DC 01004012
	strne    r0, [r1, #0x9f8]         ; 022443E0 f8098115
.loc_022443E4:
	ldr      r0, [r4]                 ; 022443E4 000094e5
	add      r2, r0, sl               ; 022443E8 0a2080e0
	add      r0, r0, #0x1fc           ; 022443EC 7f0f80e2
	add      r0, r0, #0x800           ; 022443F0 020b80e2
	ldr      r1, [r2, #0x9f4]         ; 022443F4 f41992e5
	add      r0, r0, sl               ; 022443F8 0a0080e0
	ldr      r2, [r2, #0x9f8]         ; 022443FC f82992e5
	bl       Sub_020CA8EC             ; 02244400 3919faeb
	ldr      r0, [r4]                 ; 02244404 000094e5
	add      r1, r0, sl               ; 02244408 0a1080e0
	ldrb     r0, [r1, #0xa05]         ; 0224440C 050ad1e5
	add      r0, r0, #1               ; 02244410 010080e2
	strb     r0, [r1, #0xa05]         ; 02244414 050ac1e5
	ldr      r1, [r4]                 ; 02244418 001094e5
	add      r0, r1, sl               ; 0224441C 0a0081e0
	ldrb     r0, [r0, #0xa05]         ; 02244420 050ad0e5
	cmp      r0, #0x27                ; 02244424 270050e3
	bls      .loc_02244474            ; 02244428 1100009a
	add      r0, r1, #0x1fc           ; 0224442C 7f0f81e2
	add      r0, r0, #0x800           ; 02244430 020b80e2
	add      r0, r0, sl               ; 02244434 0a0080e0
	bl       Sub_020CA8C8             ; 02244438 2219faeb
	ldr      r0, [r4]                 ; 0224443C 000094e5
	mov      r1, #0                   ; 02244440 0010a0e3
	add      r0, r0, #0x1f4           ; 02244444 7d0f80e2
	add      r0, r0, #0x800           ; 02244448 020b80e2
	add      r0, r0, sl               ; 0224444C 0a0080e0
	mov      r2, #0x14                ; 02244450 1420a0e3
	bl       MiCpuFill8               ; 02244454 cb0ef7eb
	ldr      r0, [r4]                 ; 02244458 000094e5
	add      r0, r0, sl               ; 0224445C 0a0080e0
	str      r5, [r0, #0x9fc]         ; 02244460 fc5980e5
	ldr      r1, [r4]                 ; 02244464 001094e5
	ldr      r0, [r1, #0xa58]         ; 02244468 580a91e5
	sub      r0, r0, #1               ; 0224446C 010040e2
	str      r0, [r1, #0xa58]         ; 02244470 580a81e5
.loc_02244474:
	add      r0, sb, #1               ; 02244474 010089e2
	lsl      r0, r0, #0x10            ; 02244478 0008a0e1
	lsr      sb, r0, #0x10            ; 0224447C 2098a0e1
	cmp      sb, #5                   ; 02244480 050059e3
	blo      .loc_02244318            ; 02244484 a3ffff3a
	add      sp, sp, #0x58            ; 02244488 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224448C f88fbde8
	.word    0x0225F100          ; 02244490
	.word    0x0225F900          ; 02244494


BattleSub_02244498::
; General logic (not yet identified)
; arm at 0x02244498, 0x60 bytes
; calls: BattleSub_02244FB8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02244498 10402de9
	ldr      r1, [pc, #0x50]          ; 0224449C 50109fe5
	mov      r4, r0                   ; 022444A0 0040a0e1
	ldr      r0, [r1]                 ; 022444A4 000091e5
	ldr      r0, [r0, #0x20]          ; 022444A8 200090e5
	cmp      r0, #0                   ; 022444AC 000050e3
	beq      .loc_022444B8            ; 022444B0 0000000a
	bl       BattleSub_02244FB8       ; 022444B4 bf0200eb
.loc_022444B8:
	ldr      r0, [pc, #0x34]          ; 022444B8 34009fe5
	mov      ip, #1                   ; 022444BC 01c0a0e3
	ldr      r1, [r0]                 ; 022444C0 001090e5
	mov      r3, #0                   ; 022444C4 0030a0e3
	str      r4, [r1, #0x1c]          ; 022444C8 1c4081e5
	ldr      r2, [r0]                 ; 022444CC 002090e5
	mov      r1, #0x40                ; 022444D0 4010a0e3
	str      ip, [r2, #0x20]          ; 022444D4 20c082e5
	ldr      r2, [r0]                 ; 022444D8 002090e5
	str      r3, [r2, #4]             ; 022444DC 043082e5
	ldr      r2, [r0]                 ; 022444E0 002090e5
	str      r3, [r2, #8]             ; 022444E4 083082e5
	ldr      r0, [r0]                 ; 022444E8 000090e5
	strb     r1, [r0, #0x24]          ; 022444EC 2410c0e5
	pop      {r4, pc}                 ; 022444F0 1080bde8
	.word    0x0225F900          ; 022444F4


Sub_022444F8::
; Leaf function (calls nothing)
; arm at 0x022444F8, 0x24 bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #0                   ; 022444F8 000050e3
	ldrne    r0, [pc, #0x14]          ; 022444FC 14009f15
	ldrne    r0, [r0]                 ; 02244500 00009015
	ldrne    r0, [r0, #8]             ; 02244504 08009015
	ldreq    r0, [pc, #8]             ; 02244508 08009f05
	ldreq    r0, [r0]                 ; 0224450C 00009005
	ldreq    r0, [r0, #4]             ; 02244510 04009005
	bx       lr                       ; 02244514 1eff2fe1
	.word    0x0225F900          ; 02244518


BattleSub_0224451C::
; Leaf function (calls nothing)
; arm at 0x0224451C, 0x11C bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x110]         ; 0224451C 10119fe5
	cmp      r0, #6                   ; 02244520 060050e3
	addls    pc, pc, r0, lsl #2       ; 02244524 00f18f90
	bx       lr                       ; 02244528 1eff2fe1
.loc_0224452C:
	b        .loc_02244548            ; 0224452C 050000ea
.loc_02244530:
	b        .loc_0224455C            ; 02244530 090000ea
.loc_02244534:
	b        .loc_02244580            ; 02244534 110000ea
.loc_02244538:
	b        .loc_022445A4            ; 02244538 190000ea
.loc_0224453C:
	b        .loc_022445C8            ; 0224453C 210000ea
.loc_02244540:
	b        .loc_022445EC            ; 02244540 290000ea
.loc_02244544:
	b        .loc_02244610            ; 02244544 310000ea
.loc_02244548:
	ldr      r1, [r1]                 ; 02244548 001091e5
	ldrb     r0, [r1, #0x24]          ; 0224454C 2400d1e5
	and      r0, r0, #0x40            ; 02244550 400000e2
	strb     r0, [r1, #0x24]          ; 02244554 2400c1e5
	bx       lr                       ; 02244558 1eff2fe1
.loc_0224455C:
	ldr      r2, [r1]                 ; 0224455C 002091e5
	ldrb     r0, [r2, #0x24]          ; 02244560 2400d2e5
	and      r0, r0, #0x40            ; 02244564 400000e2
	strb     r0, [r2, #0x24]          ; 02244568 2400c2e5
	ldr      r1, [r1]                 ; 0224456C 001091e5
	ldrb     r0, [r1, #0x24]          ; 02244570 2400d1e5
	orr      r0, r0, #1               ; 02244574 010080e3
	strb     r0, [r1, #0x24]          ; 02244578 2400c1e5
	bx       lr                       ; 0224457C 1eff2fe1
.loc_02244580:
	ldr      r2, [r1]                 ; 02244580 002091e5
	ldrb     r0, [r2, #0x24]          ; 02244584 2400d2e5
	and      r0, r0, #0x40            ; 02244588 400000e2
	strb     r0, [r2, #0x24]          ; 0224458C 2400c2e5
	ldr      r1, [r1]                 ; 02244590 001091e5
	ldrb     r0, [r1, #0x24]          ; 02244594 2400d1e5
	orr      r0, r0, #2               ; 02244598 020080e3
	strb     r0, [r1, #0x24]          ; 0224459C 2400c1e5
	bx       lr                       ; 022445A0 1eff2fe1
.loc_022445A4:
	ldr      r2, [r1]                 ; 022445A4 002091e5
	ldrb     r0, [r2, #0x24]          ; 022445A8 2400d2e5
	and      r0, r0, #0x40            ; 022445AC 400000e2
	strb     r0, [r2, #0x24]          ; 022445B0 2400c2e5
	ldr      r1, [r1]                 ; 022445B4 001091e5
	ldrb     r0, [r1, #0x24]          ; 022445B8 2400d1e5
	orr      r0, r0, #4               ; 022445BC 040080e3
	strb     r0, [r1, #0x24]          ; 022445C0 2400c1e5
	bx       lr                       ; 022445C4 1eff2fe1
.loc_022445C8:
	ldr      r2, [r1]                 ; 022445C8 002091e5
	ldrb     r0, [r2, #0x24]          ; 022445CC 2400d2e5
	and      r0, r0, #0x40            ; 022445D0 400000e2
	strb     r0, [r2, #0x24]          ; 022445D4 2400c2e5
	ldr      r1, [r1]                 ; 022445D8 001091e5
	ldrb     r0, [r1, #0x24]          ; 022445DC 2400d1e5
	orr      r0, r0, #8               ; 022445E0 080080e3
	strb     r0, [r1, #0x24]          ; 022445E4 2400c1e5
	bx       lr                       ; 022445E8 1eff2fe1
.loc_022445EC:
	ldr      r2, [r1]                 ; 022445EC 002091e5
	ldrb     r0, [r2, #0x24]          ; 022445F0 2400d2e5
	and      r0, r0, #0x40            ; 022445F4 400000e2
	strb     r0, [r2, #0x24]          ; 022445F8 2400c2e5
	ldr      r1, [r1]                 ; 022445FC 001091e5
	ldrb     r0, [r1, #0x24]          ; 02244600 2400d1e5
	orr      r0, r0, #0x10            ; 02244604 100080e3
	strb     r0, [r1, #0x24]          ; 02244608 2400c1e5
	bx       lr                       ; 0224460C 1eff2fe1
.loc_02244610:
	ldr      r2, [r1]                 ; 02244610 002091e5
	ldrb     r0, [r2, #0x24]          ; 02244614 2400d2e5
	and      r0, r0, #0x40            ; 02244618 400000e2
	strb     r0, [r2, #0x24]          ; 0224461C 2400c2e5
	ldr      r1, [r1]                 ; 02244620 001091e5
	ldrb     r0, [r1, #0x24]          ; 02244624 2400d1e5
	orr      r0, r0, #0x20            ; 02244628 200080e3
	strb     r0, [r1, #0x24]          ; 0224462C 2400c1e5
	bx       lr                       ; 02244630 1eff2fe1
	.word    0x0225F900          ; 02244634


Sub_02244638::
; Uses multiply instructions
; Contains a loop
; arm at 0x02244638, 0x134 bytes
; calls: BattleFindUnitIndex
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02244638 38402de9
	cmp      r0, #0                   ; 0224463C 000050e3
	popeq    {r3, r4, r5, pc}         ; 02244640 3880bd08
	mov      r1, #0                   ; 02244644 0010a0e3
	mov      r3, r1                   ; 02244648 0130a0e1
	mov      r4, #1                   ; 0224464C 0140a0e3
.loc_02244650:
	tst      r0, r4, lsl r3           ; 02244650 140310e1
	bne      .loc_02244678            ; 02244654 0700001a
	add      r3, r3, #1               ; 02244658 013083e2
	add      r1, r1, #1               ; 0224465C 011081e2
	lsl      r3, r3, #0x10            ; 02244660 0338a0e1
	lsl      r1, r1, #0x10            ; 02244664 0118a0e1
	lsr      r3, r3, #0x10            ; 02244668 2338a0e1
	cmp      r3, #5                   ; 0224466C 050053e3
	lsr      r1, r1, #0x10            ; 02244670 2118a0e1
	blo      .loc_02244650            ; 02244674 f5ffff3a
.loc_02244678:
	mov      r4, #0                   ; 02244678 0040a0e3
	mov      r5, r4                   ; 0224467C 0450a0e1
	mov      ip, #1                   ; 02244680 01c0a0e3
.loc_02244684:
	rsb      r3, r5, #4               ; 02244684 043065e2
	tst      r0, ip, lsl r3           ; 02244688 1c0310e1
	bne      .loc_022446B0            ; 0224468C 0700001a
	add      r3, r5, #1               ; 02244690 013085e2
	add      r5, r4, #1               ; 02244694 015084e2
	lsl      r4, r3, #0x10            ; 02244698 0348a0e1
	lsl      r3, r5, #0x10            ; 0224469C 0538a0e1
	lsr      r5, r4, #0x10            ; 022446A0 2458a0e1
	cmp      r5, #5                   ; 022446A4 050055e3
	lsr      r4, r3, #0x10            ; 022446A8 2348a0e1
	blo      .loc_02244684            ; 022446AC f4ffff3a
.loc_022446B0:
	rsb      r0, r4, #4               ; 022446B0 040064e2
	lsl      r0, r0, #0x10            ; 022446B4 0008a0e1
	rsb      r0, r1, r0, lsr #16      ; 022446B8 200861e0
	add      r0, r0, #1               ; 022446BC 010080e2
	lsl      r0, r0, #0x10            ; 022446C0 0008a0e1
	lsr      r0, r0, #0x10            ; 022446C4 2008a0e1
	mov      r4, #0x2c                ; 022446C8 2c40a0e3
	mul      r3, r0, r4               ; 022446CC 900403e0
	mov      r0, #0x58                ; 022446D0 5800a0e3
	mla      r0, r1, r0, r3           ; 022446D4 913020e0
	ldr      r5, [pc, #0x84]          ; 022446D8 84509fe5
	sub      ip, r0, #0x70            ; 022446DC 70c040e2
	ldr      r0, [r5]                 ; 022446E0 000095e5
	mov      r3, #0x20                ; 022446E4 2030a0e3
	str      ip, [r0, #0x14]          ; 022446E8 14c080e5
	ldr      ip, [r5]                 ; 022446EC 00c095e5
	cmp      r2, #0                   ; 022446F0 000052e3
	ldr      r0, [ip, #0x14]          ; 022446F4 14009ce5
	bic      r0, r0, #7               ; 022446F8 0700c0e3
	str      r0, [ip, #0x14]          ; 022446FC 14008ce5
	ldr      r0, [r5]                 ; 02244700 000095e5
	str      r3, [r0, #0x18]          ; 02244704 183080e5
	ldr      r2, [r5]                 ; 02244708 002095e5
	ldrb     r0, [r2, #0x24]          ; 0224470C 2400d2e5
	and      r0, r0, #0x40            ; 02244710 400000e2
	strb     r0, [r2, #0x24]          ; 02244714 2400c2e5
	ldr      r2, [r5]                 ; 02244718 002095e5
	ldrb     r0, [r2, #0x24]          ; 0224471C 2400d2e5
	orr      r0, r0, #0x80            ; 02244720 800080e3
	strb     r0, [r2, #0x24]          ; 02244724 2400c2e5
	popeq    {r3, r4, r5, pc}         ; 02244728 3880bd08
	and      r0, r1, #0xff            ; 0224472C ff0001e2
	mov      r1, #1                   ; 02244730 0110a0e3
	bl       BattleFindUnitIndex      ; 02244734 c82f00eb
	mov      r1, #0x114               ; 02244738 451fa0e3
	smulbb   r1, r0, r1               ; 0224473C 800161e1
	ldr      r0, [pc, #0x20]          ; 02244740 20009fe5
	ldrsb    r0, [r0, r1]             ; 02244744 d10090e1
	cmp      r0, #2                   ; 02244748 020050e3
	ldrge    r2, [r5]                 ; 0224474C 002095a5
	subge    r0, r0, #1               ; 02244750 010040a2
	ldrge    r1, [r2, #0x14]          ; 02244754 141092a5
	mlage    r1, r0, r4, r1           ; 02244758 901421a0
	strge    r1, [r2, #0x14]          ; 0224475C 141082a5
	pop      {r3, r4, r5, pc}         ; 02244760 3880bde8
	.word    0x0225F900          ; 02244764
	.word    0x0225FBEB          ; 02244768


Sub_0224476C::
; Leaf function (calls nothing)
; arm at 0x0224476C, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0224476C 14009fe5
	ldr      r0, [r0]                 ; 02244770 000090e5
	ldrb     r0, [r0, #0x25]          ; 02244774 2500d0e5
	cmp      r0, #0                   ; 02244778 000050e3
	movne    r0, #1                   ; 0224477C 0100a013
	moveq    r0, #0                   ; 02244780 0000a003
	bx       lr                       ; 02244784 1eff2fe1
	.word    0x0225F900          ; 02244788


Sub_0224478C::
; Leaf function (calls nothing)
; arm at 0x0224478C, 0x40 bytes
; called from 2 known site(s)
	.arm
	cmp      r1, #0                   ; 0224478C 000051e3
	ldrne    r1, [pc, #0x30]          ; 02244790 30109f15
	ldrne    r2, [r1]                 ; 02244794 00209115
	ldrbne   r1, [r2, #0x24]          ; 02244798 2410d215
	orrne    r0, r1, r0               ; 0224479C 00008111
	strbne   r0, [r2, #0x24]          ; 022447A0 2400c215
	bxne     lr                       ; 022447A4 1eff2f11
	ldr      r1, [pc, #0x18]          ; 022447A8 18109fe5
	mvn      r0, r0                   ; 022447AC 0000e0e1
	ldr      r2, [r1]                 ; 022447B0 002091e5
	and      r0, r0, #0xff            ; 022447B4 ff0000e2
	ldrb     r1, [r2, #0x24]          ; 022447B8 2410d2e5
	and      r0, r1, r0               ; 022447BC 000001e0
	strb     r0, [r2, #0x24]          ; 022447C0 2400c2e5
	bx       lr                       ; 022447C4 1eff2fe1
	.word    0x0225F900          ; 022447C8


BattleSub_022447CC::
; Leaf function (calls nothing)
; arm at 0x022447CC, 0x2C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022447CC 08402de9
	mov      r0, #0                   ; 022447D0 0000a0e3
	mov      r1, #0x40                ; 022447D4 4010a0e3
	bl       Sub_0207F010             ; 022447D8 0ceaf8eb
	ldr      r1, [pc, #0x10]          ; 022447DC 10109fe5
	mov      r2, #0x180               ; 022447E0 062da0e3
	ldr      r1, [r1]                 ; 022447E4 001091e5
	add      r1, r1, #0x28            ; 022447E8 281081e2
	bl       MiCpuCopy8               ; 022447EC 430ef7eb
	pop      {r3, pc}                 ; 022447F0 0880bde8
	.word    0x0225F900          ; 022447F4


BattleSub_022447F8::
; Leaf function (calls nothing)
; arm at 0x022447F8, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 022447F8 18109fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 022447FC 18c09fe5
	ldr      r2, [r1]                 ; 02244800 002091e5
	mov      r0, #0                   ; 02244804 0000a0e3
	add      r3, r2, #0x28            ; 02244808 283082e2
	mov      r1, #0x40                ; 0224480C 4010a0e3
	mov      r2, #0xc0                ; 02244810 c020a0e3
	bx       ip                       ; 02244814 1cff2fe1
	.word    0x0225F900          ; 02244818
	.word    0x0207EFDC          ; 0224481C


BattleSub_02244820::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02244820, 0x10C bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02244820 f0472de9
	ldr      r1, [pc, #0xf4]          ; 02244824 f4109fe5
	mov      r5, r0                   ; 02244828 0050a0e1
	ldr      r0, [r1]                 ; 0224482C 000091e5
	mov      r1, #0x180               ; 02244830 061da0e3
	mov      r2, #4                   ; 02244834 0420a0e3
	bl       HeapAlloc                ; 02244838 a38ff7eb
	movs     r4, r0                   ; 0224483C 0040b0e1
	beq      .loc_02244848            ; 02244840 0000000a
	bl       AllocCountInc            ; 02244844 33d6f8eb
.loc_02244848:
	ldr      r6, [pc, #0xd4]          ; 02244848 d4609fe5
	ldr      ip, [pc, #0xd4]          ; 0224484C d4c09fe5
	mov      r3, #0                   ; 02244850 0030a0e3
.loc_02244854:
	ldr      r0, [r6]                 ; 02244854 000096e5
	add      r1, r3, #1               ; 02244858 011083e2
	add      r0, r0, r3, lsl #1       ; 0224485C 830080e0
	ldrh     r0, [r0, #0x28]          ; 02244860 b802d0e1
	lsl      lr, r1, #0x10            ; 02244864 01e8a0e1
	lsl      r2, r3, #1               ; 02244868 8320a0e1
	and      r1, r0, #0x3e0           ; 0224486C 3e1e00e2
	lsl      r1, r1, #0xb             ; 02244870 8115a0e1
	lsr      r1, r1, #0x10            ; 02244874 2118a0e1
	mul      sb, r1, r5               ; 02244878 910509e0
	and      r3, r0, #0x7c00          ; 0224487C 1f3b00e2
	lsl      r1, r3, #6               ; 02244880 0313a0e1
	and      r3, r0, #0x1f            ; 02244884 1f3000e2
	lsr      r0, r1, #0x10            ; 02244888 2108a0e1
	smull    r1, sl, ip, sb           ; 0224488C 9c19cae0
	mul      r7, r0, r5               ; 02244890 900507e0
	smull    r1, r8, ip, r7           ; 02244894 9c17c8e0
	mul      r0, r3, r5               ; 02244898 930500e0
	smull    r3, r1, ip, r0           ; 0224489C 9c30c1e0
	add      r1, r0, r1               ; 022448A0 011080e0
	lsr      r0, r0, #0x1f            ; 022448A4 a00fa0e1
	add      sl, sb, sl               ; 022448A8 0aa089e0
	lsr      sb, sb, #0x1f            ; 022448AC a99fa0e1
	add      r1, r0, r1, asr #4       ; 022448B0 411280e0
	add      sl, sb, sl, asr #4       ; 022448B4 4aa289e0
	lsl      r0, r1, #0x10            ; 022448B8 0108a0e1
	lsr      r3, lr, #0x10            ; 022448BC 2e38a0e1
	lsl      sb, sl, #0x10            ; 022448C0 0a98a0e1
	add      r8, r7, r8               ; 022448C4 088087e0
	lsr      r1, r7, #0x1f            ; 022448C8 a71fa0e1
	add      r8, r1, r8, asr #4       ; 022448CC 488281e0
	lsr      lr, sb, #0xb             ; 022448D0 a9e5a0e1
	lsl      r1, r8, #0x10            ; 022448D4 0818a0e1
	orr      r1, lr, r1, lsr #6       ; 022448D8 21138ee1
	orr      r0, r1, r0, lsr #16      ; 022448DC 200881e1
	cmp      r3, #0xc0                ; 022448E0 c00053e3
	strh     r0, [r4, r2]             ; 022448E4 b20084e1
	blo      .loc_02244854            ; 022448E8 d9ffff3a
	mov      r3, r4                   ; 022448EC 0430a0e1
	mov      r0, #0                   ; 022448F0 0000a0e3
	mov      r1, #0x40                ; 022448F4 4010a0e3
	mov      r2, #0xc0                ; 022448F8 c020a0e3
	bl       Sub_0207EFDC             ; 022448FC b6e9f8eb
	cmp      r4, #0                   ; 02244900 000054e3
	beq      .loc_0224490C            ; 02244904 0000000a
	bl       AllocCountDec            ; 02244908 08d6f8eb
.loc_0224490C:
	ldr      r0, [pc, #0xc]           ; 0224490C 0c009fe5
	mov      r1, r4                   ; 02244910 0410a0e1
	ldr      r0, [r0]                 ; 02244914 000090e5
	bl       HeapFree                 ; 02244918 778ff7eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224491C f087bde8
	.word    0x02173614          ; 02244920
	.word    0x0225F900          ; 02244924
	.word    0x84210843          ; 02244928


BattleSub_0224492C::
; General logic (not yet identified)
; arm at 0x0224492C, 0x110 bytes
; calls: BattleGetTargets, Sub_02244638
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224492C 70402de9
	mov      r5, #1                   ; 02244930 0150a0e3
	mov      r4, #0                   ; 02244934 0040a0e3
	mov      r0, r5                   ; 02244938 0500a0e1
	mov      r1, r4                   ; 0224493C 0410a0e1
	bl       BattleGetTargets         ; 02244940 ab2e00eb
	ldr      r6, [pc, #0xec]          ; 02244944 ec609fe5
	tst      r0, #4                   ; 02244948 040010e3
	ldr      r2, [r6]                 ; 0224494C 002096e5
	ldrb     r1, [r2, #0x24]          ; 02244950 2410d2e5
	and      r1, r1, #0x60            ; 02244954 601001e2
	strb     r1, [r2, #0x24]          ; 02244958 2410c2e5
	beq      .loc_0224497C            ; 0224495C 0600000a
	mov      r0, #4                   ; 02244960 0400a0e3
	mov      r1, r0                   ; 02244964 0010a0e1
	mov      r2, r5                   ; 02244968 0520a0e1
	bl       Sub_02244638             ; 0224496C 31ffffeb
	ldr      r0, [r6]                 ; 02244970 000096e5
	mov      r1, #2                   ; 02244974 0210a0e3
	b        .loc_02244A10            ; 02244978 240000ea
.loc_0224497C:
	tst      r0, #2                   ; 0224497C 020010e3
	beq      .loc_022449A4            ; 02244980 0700000a
	mov      r0, #2                   ; 02244984 0200a0e3
	mov      r1, r0                   ; 02244988 0010a0e1
	mov      r2, r5                   ; 0224498C 0520a0e1
	bl       Sub_02244638             ; 02244990 28ffffeb
	ldr      r0, [r6]                 ; 02244994 000096e5
	add      r0, r0, #0xa00           ; 02244998 0a0c80e2
	strh     r5, [r0, #0xfc]          ; 0224499C bc5fc0e1
	b        .loc_02244A18            ; 022449A0 1c0000ea
.loc_022449A4:
	tst      r0, #8                   ; 022449A4 080010e3
	beq      .loc_022449C8            ; 022449A8 0600000a
	mov      r0, #8                   ; 022449AC 0800a0e3
	mov      r1, r0                   ; 022449B0 0010a0e1
	mov      r2, r5                   ; 022449B4 0520a0e1
	bl       Sub_02244638             ; 022449B8 1effffeb
	ldr      r0, [r6]                 ; 022449BC 000096e5
	mov      r1, #3                   ; 022449C0 0310a0e3
	b        .loc_02244A10            ; 022449C4 110000ea
.loc_022449C8:
	tst      r0, #1                   ; 022449C8 010010e3
	beq      .loc_022449F0            ; 022449CC 0700000a
	mov      r0, r5                   ; 022449D0 0500a0e1
	mov      r1, r5                   ; 022449D4 0510a0e1
	mov      r2, r5                   ; 022449D8 0520a0e1
	bl       Sub_02244638             ; 022449DC 15ffffeb
	ldr      r0, [r6]                 ; 022449E0 000096e5
	add      r0, r0, #0xa00           ; 022449E4 0a0c80e2
	strh     r4, [r0, #0xfc]          ; 022449E8 bc4fc0e1
	b        .loc_02244A18            ; 022449EC 090000ea
.loc_022449F0:
	tst      r0, #0x10                ; 022449F0 100010e3
	beq      .loc_02244A18            ; 022449F4 0700000a
	mov      r0, #0x10                ; 022449F8 1000a0e3
	mov      r1, r0                   ; 022449FC 0010a0e1
	mov      r2, r5                   ; 02244A00 0520a0e1
	bl       Sub_02244638             ; 02244A04 0bffffeb
	ldr      r0, [r6]                 ; 02244A08 000096e5
	mov      r1, #4                   ; 02244A0C 0410a0e3
.loc_02244A10:
	add      r0, r0, #0xa00           ; 02244A10 0a0c80e2
	strh     r1, [r0, #0xfc]          ; 02244A14 bc1fc0e1
.loc_02244A18:
	ldr      r0, [pc, #0x18]          ; 02244A18 18009fe5
	ldr      r2, [r0]                 ; 02244A1C 002090e5
	ldr      r1, [r2, #0x14]          ; 02244A20 141092e5
	str      r1, [r2, #4]             ; 02244A24 041082e5
	ldr      r1, [r0]                 ; 02244A28 001090e5
	ldr      r0, [r1, #0x18]          ; 02244A2C 180091e5
	str      r0, [r1, #8]             ; 02244A30 080081e5
	pop      {r4, r5, r6, pc}         ; 02244A34 7080bde8
	.word    0x0225F900          ; 02244A38


BattleSub_02244A3C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02244A3C, 0x57C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02244A3C f0402de9
	sub      sp, sp, #0xc             ; 02244A40 0cd04de2
	ldr      r4, [pc, #0x564]         ; 02244A44 64459fe5
	mov      r5, #1                   ; 02244A48 0150a0e3
	ldr      r2, [r4]                 ; 02244A4C 002094e5
	mov      r6, #0                   ; 02244A50 0060a0e3
	ldr      r1, [r2, #0x20]          ; 02244A54 201092e5
	; ptr 0x0225F3D8
	ldr      r0, [pc, #0x554]         ; 02244A58 54059fe5
	cmp      r1, #0                   ; 02244A5C 000051e3
	addeq    sp, sp, #0xc             ; 02244A60 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 02244A64 f080bd08
	cmp      r1, #1                   ; 02244A68 010051e3
	beq      .loc_02244A80            ; 02244A6C 0300000a
	cmp      r1, #2                   ; 02244A70 020051e3
	beq      .loc_02244AD8            ; 02244A74 1700000a
	add      sp, sp, #0xc             ; 02244A78 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02244A7C f080bde8
.loc_02244A80:
	ldr      r0, [r2, #0x1c]          ; 02244A80 1c0092e5
	bl       ImageLoad                ; 02244A84 a70df9eb
	mov      r0, #4                   ; 02244A88 0400a0e3
	stm      sp, {r0, r6}             ; 02244A8C 41008de8
	str      r6, [sp, #8]             ; 02244A90 08608de5
	ldr      r1, [r4]                 ; 02244A94 001094e5
	mov      r0, r6                   ; 02244A98 0600a0e1
	ldr      r2, [r1, #0x1c]          ; 02244A9C 1c2091e5
	mov      r3, r6                   ; 02244AA0 0630a0e1
	mov      r1, #3                   ; 02244AA4 0310a0e3
	bl       Sub_02087A48             ; 02244AA8 e60bf9eb
	ldr      r0, [r4]                 ; 02244AAC 000094e5
	ldr      r0, [r0, #0x1c]          ; 02244AB0 1c0090e5
	bl       Sub_020881FC             ; 02244AB4 d00df9eb
	ldr      r0, [r4]                 ; 02244AB8 000094e5
	add      sp, sp, #0xc             ; 02244ABC 0cd08de2
	strb     r6, [r0, #0x25]          ; 02244AC0 2560c0e5
	ldr      r1, [r4]                 ; 02244AC4 001094e5
	ldr      r0, [r1, #0x20]          ; 02244AC8 200091e5
	add      r0, r0, #1               ; 02244ACC 010080e2
	str      r0, [r1, #0x20]          ; 02244AD0 200081e5
	pop      {r4, r5, r6, r7, pc}     ; 02244AD4 f080bde8
.loc_02244AD8:
	ldrb     r1, [r2, #0x24]          ; 02244AD8 2410d2e5
	tst      r1, #0x9f                ; 02244ADC 9f0011e3
	beq      .loc_02244BA4            ; 02244AE0 2f00000a
	tst      r1, #1                   ; 02244AE4 010011e3
	ldrne    r1, [r0]                 ; 02244AE8 00109015
	strne    r1, [r2, #0xc]           ; 02244AEC 0c108215
	ldrne    r2, [r0, #4]             ; 02244AF0 04209015
	ldrne    r1, [r4]                 ; 02244AF4 00109415
	strne    r2, [r1, #0x10]          ; 02244AF8 10208115
	ldr      r2, [r4]                 ; 02244AFC 002094e5
	ldrb     r1, [r2, #0x24]          ; 02244B00 2410d2e5
	tst      r1, #2                   ; 02244B04 020011e3
	ldrne    r1, [r0, #8]             ; 02244B08 08109015
	strne    r1, [r2, #0xc]           ; 02244B0C 0c108215
	ldrne    r2, [r0, #0xc]           ; 02244B10 0c209015
	ldrne    r1, [r4]                 ; 02244B14 00109415
	strne    r2, [r1, #0x10]          ; 02244B18 10208115
	ldr      r2, [r4]                 ; 02244B1C 002094e5
	ldrb     r1, [r2, #0x24]          ; 02244B20 2410d2e5
	tst      r1, #4                   ; 02244B24 040011e3
	ldrne    r1, [r0, #0x10]          ; 02244B28 10109015
	strne    r1, [r2, #0xc]           ; 02244B2C 0c108215
	ldrne    r2, [r0, #0x14]          ; 02244B30 14209015
	ldrne    r1, [r4]                 ; 02244B34 00109415
	strne    r2, [r1, #0x10]          ; 02244B38 10208115
	ldr      r2, [r4]                 ; 02244B3C 002094e5
	ldrb     r1, [r2, #0x24]          ; 02244B40 2410d2e5
	tst      r1, #8                   ; 02244B44 080011e3
	ldrne    r1, [r0, #0x18]          ; 02244B48 18109015
	strne    r1, [r2, #0xc]           ; 02244B4C 0c108215
	ldrne    r2, [r0, #0x1c]          ; 02244B50 1c209015
	ldrne    r1, [r4]                 ; 02244B54 00109415
	strne    r2, [r1, #0x10]          ; 02244B58 10208115
	ldr      r2, [r4]                 ; 02244B5C 002094e5
	ldrb     r1, [r2, #0x24]          ; 02244B60 2410d2e5
	tst      r1, #0x10                ; 02244B64 100011e3
	ldrne    r1, [r0, #0x20]          ; 02244B68 20109015
	strne    r1, [r2, #0xc]           ; 02244B6C 0c108215
	ldrne    r1, [r0, #0x24]          ; 02244B70 24109015
	ldrne    r0, [r4]                 ; 02244B74 00009415
	strne    r1, [r0, #0x10]          ; 02244B78 10108015
	ldr      r1, [r4]                 ; 02244B7C 001094e5
	ldrb     r0, [r1, #0x24]          ; 02244B80 2400d1e5
	tst      r0, #0x80                ; 02244B84 800010e3
	beq      .loc_02244C28            ; 02244B88 2600000a
	ldr      r0, [r1, #0x14]          ; 02244B8C 140091e5
	str      r0, [r1, #0xc]           ; 02244B90 0c0081e5
	ldr      r1, [r4]                 ; 02244B94 001094e5
	ldr      r0, [r1, #0x18]          ; 02244B98 180091e5
	str      r0, [r1, #0x10]          ; 02244B9C 100081e5
	b        .loc_02244C28            ; 02244BA0 200000ea
.loc_02244BA4:
	bl       TouchGetFlag             ; 02244BA4 edd9f8eb
	cmp      r0, #0                   ; 02244BA8 000050e3
	beq      .loc_02244BC4            ; 02244BAC 0400000a
	ldr      r0, [r4]                 ; 02244BB0 000094e5
	add      r0, r0, #0x100           ; 02244BB4 010c80e2
	ldrsh    r0, [r0, #0xa8]          ; 02244BB8 f80ad0e1
	cmp      r0, #0                   ; 02244BBC 000050e3
	bne      .loc_02244C28            ; 02244BC0 1800001a
.loc_02244BC4:
	ldr      r1, [r4]                 ; 02244BC4 001094e5
	ldrb     r0, [r1, #0x24]          ; 02244BC8 2400d1e5
	tst      r0, #0x40                ; 02244BCC 400010e3
	beq      .loc_02244C00            ; 02244BD0 0a00000a
	tst      r0, #0x20                ; 02244BD4 200010e3
	ldreq    r0, [r1, #0xc]           ; 02244BD8 0c009105
	subeq    r0, r0, #1               ; 02244BDC 01004002
	streq    r0, [r1, #0xc]           ; 02244BE0 0c008105
	ldr      r1, [r4]                 ; 02244BE4 001094e5
	ldr      r0, [r1, #0xc]           ; 02244BE8 0c0091e5
	cmp      r0, #0                   ; 02244BEC 000050e3
	ldrble   r0, [r1, #0x24]          ; 02244BF0 2400d1d5
	andle    r0, r0, #0xbf            ; 02244BF4 bf0000d2
	strble   r0, [r1, #0x24]          ; 02244BF8 2400c1d5
	b        .loc_02244C28            ; 02244BFC 090000ea
.loc_02244C00:
	tst      r0, #0x20                ; 02244C00 200010e3
	ldreq    r0, [r1, #0xc]           ; 02244C04 0c009105
	addeq    r0, r0, #1               ; 02244C08 01008002
	streq    r0, [r1, #0xc]           ; 02244C0C 0c008105
	ldr      r1, [r4]                 ; 02244C10 001094e5
	ldr      r0, [r1, #0xc]           ; 02244C14 0c0091e5
	cmp      r0, #0xd8                ; 02244C18 d80050e3
	ldrbge   r0, [r1, #0x24]          ; 02244C1C 2400d1a5
	orrge    r0, r0, #0x40            ; 02244C20 400080a3
	strbge   r0, [r1, #0x24]          ; 02244C24 2400c1a5
.loc_02244C28:
	ldr      r1, [r4]                 ; 02244C28 001094e5
	add      r0, r1, #0x100           ; 02244C2C 010c81e2
	ldrsh    r0, [r0, #0xa8]          ; 02244C30 f80ad0e1
	cmp      r0, #0                   ; 02244C34 000050e3
	beq      .loc_02244D20            ; 02244C38 3800000a
	add      r0, r1, #0x700           ; 02244C3C 070c81e2
	ldrsh    r0, [r0, #0xe6]          ; 02244C40 f60ed0e1
	cmp      r0, #0                   ; 02244C44 000050e3
	bne      .loc_02244D20            ; 02244C48 3400001a
	ldrb     r0, [r1, #0x24]          ; 02244C4C 2400d1e5
	tst      r0, #0x9f                ; 02244C50 9f0010e3
	bne      .loc_02244D20            ; 02244C54 3100001a
	bl       TouchGetFlag             ; 02244C58 c0d9f8eb
	cmp      r0, #0                   ; 02244C5C 000050e3
	beq      .loc_02244D20            ; 02244C60 2e00000a
	bl       TouchGetX                ; 02244C64 d1d9f8eb
	mov      r7, r0                   ; 02244C68 0070a0e1
	bl       TouchGetY                ; 02244C6C d3d9f8eb
	cmp      r7, #0x78                ; 02244C70 780057e3
	bhs      .loc_02244C9C            ; 02244C74 0800002a
	ldr      r2, [r4]                 ; 02244C78 002094e5
	ldr      r1, [r2, #0xc]           ; 02244C7C 0c1092e5
	sub      r1, r1, #4               ; 02244C80 041041e2
	str      r1, [r2, #0xc]           ; 02244C84 0c1082e5
	ldr      r2, [r4]                 ; 02244C88 002094e5
	ldr      r1, [r2, #0xc]           ; 02244C8C 0c1092e5
	cmp      r1, #0                   ; 02244C90 000051e3
	strlt    r6, [r2, #0xc]           ; 02244C94 0c6082b5
	b        .loc_02244CC8            ; 02244C98 0a0000ea
.loc_02244C9C:
	cmp      r7, #0x88                ; 02244C9C 880057e3
	bls      .loc_02244CC8            ; 02244CA0 0800009a
	ldr      r2, [r4]                 ; 02244CA4 002094e5
	ldr      r1, [r2, #0xc]           ; 02244CA8 0c1092e5
	add      r1, r1, #4               ; 02244CAC 041081e2
	str      r1, [r2, #0xc]           ; 02244CB0 0c1082e5
	ldr      r2, [r4]                 ; 02244CB4 002094e5
	ldr      r1, [r2, #0xc]           ; 02244CB8 0c1092e5
	cmp      r1, #0xd8                ; 02244CBC d80051e3
	movgt    r1, #0xd8                ; 02244CC0 d810a0c3
	strgt    r1, [r2, #0xc]           ; 02244CC4 0c1082c5
.loc_02244CC8:
	cmp      r0, #0x5a                ; 02244CC8 5a0050e3
	bhs      .loc_02244CF4            ; 02244CCC 0800002a
	ldr      r1, [r4]                 ; 02244CD0 001094e5
	ldr      r0, [r1, #0x10]          ; 02244CD4 100091e5
	sub      r0, r0, #4               ; 02244CD8 040040e2
	str      r0, [r1, #0x10]          ; 02244CDC 100081e5
	ldr      r1, [r4]                 ; 02244CE0 001094e5
	ldr      r0, [r1, #0x10]          ; 02244CE4 100091e5
	cmp      r0, #0                   ; 02244CE8 000050e3
	strlt    r6, [r1, #0x10]          ; 02244CEC 106081b5
	b        .loc_02244D20            ; 02244CF0 0a0000ea
.loc_02244CF4:
	cmp      r0, #0x66                ; 02244CF4 660050e3
	bls      .loc_02244D20            ; 02244CF8 0800009a
	ldr      r1, [r4]                 ; 02244CFC 001094e5
	ldr      r0, [r1, #0x10]          ; 02244D00 100091e5
	add      r0, r0, #4               ; 02244D04 040080e2
	str      r0, [r1, #0x10]          ; 02244D08 100081e5
	ldr      r1, [r4]                 ; 02244D0C 001094e5
	ldr      r0, [r1, #0x10]          ; 02244D10 100091e5
	cmp      r0, #0x3f                ; 02244D14 3f0050e3
	movgt    r0, #0x3f                ; 02244D18 3f00a0c3
	strgt    r0, [r1, #0x10]          ; 02244D1C 100081c5
.loc_02244D20:
	ldr      r1, [r4]                 ; 02244D20 001094e5
	ldrb     r0, [r1, #0x24]          ; 02244D24 2400d1e5
	tst      r0, #0x20                ; 02244D28 200010e3
	bne      .loc_02244EB8            ; 02244D2C 6100001a
	ldr      r0, [r1, #0xc]           ; 02244D30 0c0091e5
	cmp      r0, #0xd8                ; 02244D34 d80050e3
	movge    r0, #0xd8                ; 02244D38 d800a0a3
	strge    r0, [r1, #0xc]           ; 02244D3C 0c0081a5
	ldr      r1, [r4]                 ; 02244D40 001094e5
	ldr      r0, [r1, #0xc]           ; 02244D44 0c0091e5
	cmp      r0, #0                   ; 02244D48 000050e3
	strlt    r6, [r1, #0xc]           ; 02244D4C 0c6081b5
	ldr      r0, [r4]                 ; 02244D50 000094e5
	ldr      r7, [r0, #4]             ; 02244D54 047090e5
	ldr      r3, [r0, #0xc]           ; 02244D58 0c3090e5
	subs     r2, r3, r7               ; 02244D5C 072053e0
	mvnmi    r1, #0                   ; 02244D60 0010e043
	mulmi    r1, r2, r1               ; 02244D64 92010140
	movmi    r2, r1                   ; 02244D68 0120a041
	cmp      r2, #0x20                ; 02244D6C 200052e3
	movgt    r2, #0x10                ; 02244D70 1020a0c3
	bgt      .loc_02244D9C            ; 02244D74 080000ca
	cmp      r2, #0x10                ; 02244D78 100052e3
	movgt    r2, #8                   ; 02244D7C 0820a0c3
	bgt      .loc_02244D9C            ; 02244D80 050000ca
	cmp      r2, #8                   ; 02244D84 080052e3
	movgt    r2, #4                   ; 02244D88 0420a0c3
	bgt      .loc_02244D9C            ; 02244D8C 020000ca
	cmp      r2, #4                   ; 02244D90 040052e3
	movgt    r2, #2                   ; 02244D94 0220a0c3
	movle    r2, #1                   ; 02244D98 0120a0d3
.loc_02244D9C:
	cmp      r7, r3                   ; 02244D9C 030057e1
	ble      .loc_02244DC8            ; 02244DA0 080000da
	ldr      r1, [r0, #4]             ; 02244DA4 041090e5
	sub      r1, r1, r2               ; 02244DA8 021041e0
	str      r1, [r0, #4]             ; 02244DAC 041080e5
	ldr      r2, [r4]                 ; 02244DB0 002094e5
	ldr      r1, [r2, #0xc]           ; 02244DB4 0c1092e5
	ldr      r0, [r2, #4]             ; 02244DB8 040092e5
	cmp      r0, r1                   ; 02244DBC 010050e1
	strle    r1, [r2, #4]             ; 02244DC0 041082d5
	b        .loc_02244DEC            ; 02244DC4 080000ea
.loc_02244DC8:
	bge      .loc_02244DEC            ; 02244DC8 070000aa
	ldr      r1, [r0, #4]             ; 02244DCC 041090e5
	add      r1, r1, r2               ; 02244DD0 021081e0
	str      r1, [r0, #4]             ; 02244DD4 041080e5
	ldr      r2, [r4]                 ; 02244DD8 002094e5
	ldr      r1, [r2, #0xc]           ; 02244DDC 0c1092e5
	ldr      r0, [r2, #4]             ; 02244DE0 040092e5
	cmp      r0, r1                   ; 02244DE4 010050e1
	strge    r1, [r2, #4]             ; 02244DE8 041082a5
.loc_02244DEC:
	ldr      r3, [r4]                 ; 02244DEC 003094e5
	ldr      r2, [r3, #8]             ; 02244DF0 082093e5
	ldr      r1, [r3, #0x10]          ; 02244DF4 101093e5
	subs     r7, r1, r2               ; 02244DF8 027051e0
	mvnmi    r0, #0                   ; 02244DFC 0000e043
	mulmi    r0, r7, r0               ; 02244E00 97000040
	movmi    r7, r0                   ; 02244E04 0070a041
	cmp      r7, #0x40                ; 02244E08 400057e3
	movgt    r7, #0x20                ; 02244E0C 2070a0c3
	bgt      .loc_02244E44            ; 02244E10 0b0000ca
	cmp      r7, #0x20                ; 02244E14 200057e3
	movgt    r7, #0x10                ; 02244E18 1070a0c3
	bgt      .loc_02244E44            ; 02244E1C 080000ca
	cmp      r7, #0x10                ; 02244E20 100057e3
	movgt    r7, #8                   ; 02244E24 0870a0c3
	bgt      .loc_02244E44            ; 02244E28 050000ca
	cmp      r7, #8                   ; 02244E2C 080057e3
	movgt    r7, #4                   ; 02244E30 0470a0c3
	bgt      .loc_02244E44            ; 02244E34 020000ca
	cmp      r7, #4                   ; 02244E38 040057e3
	movgt    r7, #2                   ; 02244E3C 0270a0c3
	movle    r7, #1                   ; 02244E40 0170a0d3
.loc_02244E44:
	cmp      r2, r1                   ; 02244E44 010052e1
	ble      .loc_02244E70            ; 02244E48 080000da
	ldr      r0, [r3, #8]             ; 02244E4C 080093e5
	sub      r0, r0, r7               ; 02244E50 070040e0
	str      r0, [r3, #8]             ; 02244E54 080083e5
	ldr      r2, [r4]                 ; 02244E58 002094e5
	ldr      r1, [r2, #0x10]          ; 02244E5C 101092e5
	ldr      r0, [r2, #8]             ; 02244E60 080092e5
	cmp      r0, r1                   ; 02244E64 010050e1
	strle    r1, [r2, #8]             ; 02244E68 081082d5
	b        .loc_02244E94            ; 02244E6C 080000ea
.loc_02244E70:
	bge      .loc_02244E94            ; 02244E70 070000aa
	ldr      r0, [r3, #8]             ; 02244E74 080093e5
	add      r0, r0, r7               ; 02244E78 070080e0
	str      r0, [r3, #8]             ; 02244E7C 080083e5
	ldr      r2, [r4]                 ; 02244E80 002094e5
	ldr      r1, [r2, #0x10]          ; 02244E84 101092e5
	ldr      r0, [r2, #8]             ; 02244E88 080092e5
	cmp      r0, r1                   ; 02244E8C 010050e1
	strge    r1, [r2, #8]             ; 02244E90 081082a5
.loc_02244E94:
	ldr      r2, [r4]                 ; 02244E94 002094e5
	ldr      r1, [r2, #4]             ; 02244E98 041092e5
	ldr      r0, [r2, #0xc]           ; 02244E9C 0c0092e5
	cmp      r1, r0                   ; 02244EA0 000051e1
	ldreq    r1, [r2, #8]             ; 02244EA4 08109205
	ldreq    r0, [r2, #0x10]          ; 02244EA8 10009205
	cmpeq    r1, r0                   ; 02244EAC 00005101
	strbeq   r5, [r2, #0x25]          ; 02244EB0 2550c205
	strbne   r6, [r2, #0x25]          ; 02244EB4 2560c215
.loc_02244EB8:
	ldr      r0, [r4]                 ; 02244EB8 000094e5
	mov      r1, #3                   ; 02244EBC 0310a0e3
	ldmib    r0, {r2, r3}             ; 02244EC0 0c0090e9
	mov      r0, r6                   ; 02244EC4 0600a0e1
	bl       BgSetScroll              ; 02244EC8 20ebf8eb
	ldr      r1, [r4]                 ; 02244ECC 001094e5
	ldrsh    r0, [r1, #0x26]          ; 02244ED0 f602d1e1
	cmp      r0, #1                   ; 02244ED4 010050e3
	bne      .loc_02244F4C            ; 02244ED8 1b00001a
	bl       Thunk_0208ED0C           ; 02244EDC 8a27f9eb
	mov      r5, r0                   ; 02244EE0 0050a0e1
	tst      r5, #1                   ; 02244EE4 010015e3
	beq      .loc_02244EFC            ; 02244EE8 0300000a
	mov      r0, r6                   ; 02244EEC 0600a0e1
	mov      r2, r6                   ; 02244EF0 0620a0e1
	mov      r3, r6                   ; 02244EF4 0630a0e1
	b        .loc_02244F08            ; 02244EF8 020000ea
.loc_02244EFC:
	ldr      r1, [r4]                 ; 02244EFC 001094e5
	mov      r0, r6                   ; 02244F00 0600a0e1
	ldmib    r1, {r2, r3}             ; 02244F04 0c0091e9
.loc_02244F08:
	mov      r1, #2                   ; 02244F08 0210a0e3
	bl       BgSetScroll              ; 02244F0C 0febf8eb
	tst      r5, #2                   ; 02244F10 020015e3
	mov      r0, #0                   ; 02244F14 0000a0e3
	beq      .loc_02244F34            ; 02244F18 0500000a
	mov      r2, r0                   ; 02244F1C 0020a0e1
	mov      r3, r0                   ; 02244F20 0030a0e1
	mov      r1, #1                   ; 02244F24 0110a0e3
	bl       BgSetScroll              ; 02244F28 08ebf8eb
	add      sp, sp, #0xc             ; 02244F2C 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02244F30 f080bde8
.loc_02244F34:
	ldr      r1, [r4]                 ; 02244F34 001094e5
	ldmib    r1, {r2, r3}             ; 02244F38 0c0091e9
	mov      r1, #1                   ; 02244F3C 0110a0e3
	bl       BgSetScroll              ; 02244F40 02ebf8eb
	add      sp, sp, #0xc             ; 02244F44 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02244F48 f080bde8
.loc_02244F4C:
	cmp      r0, #2                   ; 02244F4C 020050e3
	bne      .loc_02244F80            ; 02244F50 0a00001a
	ldmib    r1, {r2, r3}             ; 02244F54 0c0091e9
	mov      r0, r6                   ; 02244F58 0600a0e1
	mov      r1, #2                   ; 02244F5C 0210a0e3
	bl       BgSetScroll              ; 02244F60 faeaf8eb
	mov      r0, r6                   ; 02244F64 0600a0e1
	mov      r2, r6                   ; 02244F68 0620a0e1
	mov      r3, r6                   ; 02244F6C 0630a0e1
	mov      r1, #1                   ; 02244F70 0110a0e3
	bl       BgSetScroll              ; 02244F74 f5eaf8eb
	add      sp, sp, #0xc             ; 02244F78 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02244F7C f080bde8
.loc_02244F80:
	mov      r0, r6                   ; 02244F80 0600a0e1
	mov      r2, r6                   ; 02244F84 0620a0e1
	mov      r3, r6                   ; 02244F88 0630a0e1
	mov      r1, #2                   ; 02244F8C 0210a0e3
	bl       BgSetScroll              ; 02244F90 eeeaf8eb
	mov      r0, r6                   ; 02244F94 0600a0e1
	mov      r2, r6                   ; 02244F98 0620a0e1
	mov      r3, r6                   ; 02244F9C 0630a0e1
	mov      r1, #1                   ; 02244FA0 0110a0e3
	bl       BgSetScroll              ; 02244FA4 e9eaf8eb
	add      sp, sp, #0xc             ; 02244FA8 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02244FAC f080bde8
	.word    0x0225F900          ; 02244FB0
	.word    0x0225F3D8          ; 02244FB4


BattleSub_02244FB8::
; Leaf function (calls nothing)
; arm at 0x02244FB8, 0x48 bytes
; called from 2 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 02244FB8 00402de9
	sub      sp, sp, #0xc             ; 02244FBC 0cd04de2
	ldr      r1, [pc, #0x34]          ; 02244FC0 34109fe5
	mov      r0, #0                   ; 02244FC4 0000a0e3
	ldr      r2, [r1]                 ; 02244FC8 002091e5
	mov      r1, #0x40                ; 02244FCC 4010a0e3
	str      r0, [r2, #0x20]          ; 02244FD0 200082e5
	str      r1, [sp]                 ; 02244FD4 00108de5
	mov      r1, #0x20                ; 02244FD8 2010a0e3
	str      r1, [sp, #4]             ; 02244FDC 04108de5
	mov      r2, r0                   ; 02244FE0 0020a0e1
	mov      r3, r0                   ; 02244FE4 0030a0e1
	mov      r1, #3                   ; 02244FE8 0310a0e3
	str      r0, [sp, #8]             ; 02244FEC 08008de5
	bl       GfxDrawClipped           ; 02244FF0 3fe1f8eb
	add      sp, sp, #0xc             ; 02244FF4 0cd08de2
	ldm      sp!, {pc}                ; 02244FF8 0080bde8
	.word    0x0225F900          ; 02244FFC


BattleSub_02245000::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02245000, 0x13C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02245000 f0472de9
	ldr      r6, [pc, #0x124]         ; 02245004 24619fe5
	mov      r2, #0                   ; 02245008 0020a0e3
	ldr      r0, [r6]                 ; 0224500C 000096e5
	mov      r1, #1                   ; 02245010 0110a0e3
	str      r1, [r0, #0x238]         ; 02245014 381280e5
	ldr      r0, [r6]                 ; 02245018 000096e5
	mov      r3, r2                   ; 0224501C 0230a0e1
	strb     r2, [r0, #0x23c]         ; 02245020 3c22c0e5
	mvn      r0, #0                   ; 02245024 0000e0e3
	mov      r4, #0x1c                ; 02245028 1c40a0e3
.loc_0224502C:
	mul      r1, r2, r4               ; 0224502C 920401e0
	ldr      r5, [r6]                 ; 02245030 005096e5
	add      r2, r2, #1               ; 02245034 012082e2
	add      r5, r5, r1               ; 02245038 015085e0
	str      r0, [r5, #0x1ac]         ; 0224503C ac0185e5
	ldr      r5, [r6]                 ; 02245040 005096e5
	cmp      r2, #5                   ; 02245044 050052e3
	add      r5, r5, r1               ; 02245048 015085e0
	str      r0, [r5, #0x1b0]         ; 0224504C b00185e5
	ldr      r5, [r6]                 ; 02245050 005096e5
	add      r5, r5, r1               ; 02245054 015085e0
	str      r3, [r5, #0x1bc]         ; 02245058 bc3185e5
	ldr      r5, [r6]                 ; 0224505C 005096e5
	add      r5, r5, r1               ; 02245060 015085e0
	str      r3, [r5, #0x1b4]         ; 02245064 b43185e5
	ldr      r5, [r6]                 ; 02245068 005096e5
	add      r5, r5, r1               ; 0224506C 015085e0
	str      r3, [r5, #0x1b8]         ; 02245070 b83185e5
	ldr      r5, [r6]                 ; 02245074 005096e5
	add      r5, r5, r1               ; 02245078 015085e0
	str      r3, [r5, #0x1c0]         ; 0224507C c03185e5
	ldr      r5, [r6]                 ; 02245080 005096e5
	add      r5, r5, r1               ; 02245084 015085e0
	add      r5, r5, #0x100           ; 02245088 015c85e2
	strh     r3, [r5, #0xc4]          ; 0224508C b43cc5e1
	ldr      r5, [r6]                 ; 02245090 005096e5
	add      r1, r5, r1               ; 02245094 011085e0
	add      r1, r1, #0x100           ; 02245098 011c81e2
	strh     r0, [r1, #0xc6]          ; 0224509C b60cc1e1
	blt      .loc_0224502C            ; 022450A0 e1ffffba
	; ptr 0x0225F400
	ldr      r0, [pc, #0x88]          ; 022450A4 88009fe5
	ldr      r2, [pc, #0x88]          ; 022450A8 88209fe5
	ldr      r6, [pc, #0x7c]          ; 022450AC 7c609fe5
	mov      ip, r3                   ; 022450B0 03c0a0e1
	mov      lr, #0x1c                ; 022450B4 1ce0a0e3
	mov      r4, #0x114               ; 022450B8 454fa0e3
.loc_022450BC:
	mla      r1, ip, r4, r2           ; 022450BC 9c2421e0
	add      r5, r1, #0x600           ; 022450C0 065c81e2
	ldrsh    r1, [r5, #0xa0]          ; 022450C4 f01ad5e1
	cmp      r1, #0                   ; 022450C8 000051e3
	blt      .loc_02245120            ; 022450CC 130000ba
	mul      r1, r3, lr               ; 022450D0 930e01e0
	ldrsb    r8, [r5, #0xe6]          ; 022450D4 d68ed5e1
	ldr      r7, [r6]                 ; 022450D8 007096e5
	ldrsh    sb, [r5, #0xf4]          ; 022450DC f49fd5e1
	lsl      sl, r8, #1               ; 022450E0 88a0a0e1
	ldr      r8, [r0, sl, lsl #2]     ; 022450E4 0a8190e7
	add      r5, r7, r1               ; 022450E8 015087e0
	add      r7, sb, r8               ; 022450EC 087089e0
	str      r7, [r5, #0x1b4]         ; 022450F0 b47185e5
	add      r7, r0, sl, lsl #2       ; 022450F4 0a7180e0
	ldr      r5, [r6]                 ; 022450F8 005096e5
	ldr      r7, [r7, #4]             ; 022450FC 047097e5
	add      r5, r5, r1               ; 02245100 015085e0
	str      r7, [r5, #0x1b8]         ; 02245104 b87185e5
	ldr      r5, [r6]                 ; 02245108 005096e5
	add      r7, ip, #6               ; 0224510C 06708ce2
	add      r1, r5, r1               ; 02245110 011085e0
	add      r1, r1, #0x100           ; 02245114 011c81e2
	strh     r7, [r1, #0xc6]          ; 02245118 b67cc1e1
	add      r3, r3, #1               ; 0224511C 013083e2
.loc_02245120:
	add      ip, ip, #1               ; 02245120 01c08ce2
	cmp      ip, #5                   ; 02245124 05005ce3
	blt      .loc_022450BC            ; 02245128 e3ffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224512C f087bde8
	.word    0x0225F900          ; 02245130
	.word    0x0225F400          ; 02245134
	.word    0x0225FB7C          ; 02245138


Sub_0224513C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224513C, 0x78 bytes
; calls: BattleFindUnitIndex, Strlen_022451B4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0224513C f8432de9
	ldr      sb, [pc, #0x68]          ; 02245140 68909fe5
	mov      r7, r0                   ; 02245144 0070a0e1
	mov      r6, r1                   ; 02245148 0160a0e1
	mov      r5, #0                   ; 0224514C 0050a0e3
	mov      r4, #1                   ; 02245150 0140a0e3
	mov      r8, #0x1c                ; 02245154 1c80a0e3
.loc_02245158:
	tst      r7, r4, lsl r5           ; 02245158 140517e1
	beq      .loc_022451A0            ; 0224515C 0f00000a
	mov      r1, r4                   ; 02245160 0410a0e1
	and      r0, r5, #0xff            ; 02245164 ff0005e2
	bl       BattleFindUnitIndex      ; 02245168 3b2d00eb
	cmp      r0, #0                   ; 0224516C 000050e3
	poplt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02245170 f883bdb8
	bl       Strlen_022451B4          ; 02245174 0e0000eb
	smulbb   r3, r0, r8               ; 02245178 800863e1
	ldr      r0, [sb]                 ; 0224517C 000099e5
	add      r0, r0, r3               ; 02245180 030080e0
	str      r6, [r0, #0x1c0]         ; 02245184 c06180e5
	ldr      r1, [sb]                 ; 02245188 001099e5
	add      r0, r1, r3               ; 0224518C 030081e0
	add      r2, r1, #0x1ac           ; 02245190 6b2f81e2
	ldr      r1, [r0, #0x1c0]         ; 02245194 c01190e5
	add      r0, r2, r3               ; 02245198 030082e0
	bl       Sub_020CA930             ; 0224519C e315faeb
.loc_022451A0:
	add      r5, r5, #1               ; 022451A0 015085e2
	cmp      r5, #5                   ; 022451A4 050055e3
	blt      .loc_02245158            ; 022451A8 eaffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 022451AC f883bde8
	.word    0x0225F900          ; 022451B0


Strlen_022451B4::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022451B4, 0x48 bytes, class: strlen
; called from 4 known site(s)
	.arm
	ldr      r1, [pc, #0x3c]          ; 022451B4 3c109fe5
	mov      r3, #0                   ; 022451B8 0030a0e3
	ldr      ip, [r1]                 ; 022451BC 00c091e5
	mov      r2, #0x1c                ; 022451C0 1c20a0e3
.loc_022451C4:
	smlabb   r1, r3, r2, ip           ; 022451C4 83c201e1
	add      r1, r1, #0x100           ; 022451C8 011c81e2
	ldrsh    r1, [r1, #0xc6]          ; 022451CC f61cd1e1
	cmp      r0, r1                   ; 022451D0 010050e1
	moveq    r0, r3                   ; 022451D4 0300a001
	bxeq     lr                       ; 022451D8 1eff2f01
	add      r1, r3, #1               ; 022451DC 011083e2
	lsl      r1, r1, #0x10            ; 022451E0 0118a0e1
	asr      r3, r1, #0x10            ; 022451E4 4138a0e1
	cmp      r3, #5                   ; 022451E8 050053e3
	blt      .loc_022451C4            ; 022451EC f4ffffba
	mov      r0, #0                   ; 022451F0 0000a0e3
	bx       lr                       ; 022451F4 1eff2fe1
	.word    0x0225F900          ; 022451F8


UnitVanish::
; Leaf function (calls nothing)
; arm at 0x022451FC, 0x34 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x28]          ; 022451FC 28109fe5
	mov      ip, #0                   ; 02245200 00c0a0e3
	ldr      r2, [r1]                 ; 02245204 002091e5
	mov      r3, #0x64                ; 02245208 6430a0e3
	strb     ip, [r2, #0x23c]         ; 0224520C 3cc2c2e5
	ldr      r2, [r1]                 ; 02245210 002091e5
	strb     r3, [r2, #0x23d]         ; 02245214 3d32c2e5
	ldr      r2, [r1]                 ; 02245218 002091e5
	ldrb     r1, [r2, #0x23e]         ; 0224521C 3e12d2e5
	orr      r0, r1, r0               ; 02245220 000081e1
	strb     r0, [r2, #0x23e]         ; 02245224 3e02c2e5
	bx       lr                       ; 02245228 1eff2fe1
	.word    0x0225F900          ; 0224522C


UnitAppear::
; Leaf function (calls nothing)
; arm at 0x02245230, 0x34 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x28]          ; 02245230 28109fe5
	mov      ip, #0x64                ; 02245234 64c0a0e3
	ldr      r2, [r1]                 ; 02245238 002091e5
	mov      r3, #0                   ; 0224523C 0030a0e3
	strb     ip, [r2, #0x23c]         ; 02245240 3cc2c2e5
	ldr      r2, [r1]                 ; 02245244 002091e5
	strb     r3, [r2, #0x23d]         ; 02245248 3d32c2e5
	ldr      r2, [r1]                 ; 0224524C 002091e5
	ldrb     r1, [r2, #0x23e]         ; 02245250 3e12d2e5
	orr      r0, r1, r0               ; 02245254 000081e1
	strb     r0, [r2, #0x23e]         ; 02245258 3e02c2e5
	bx       lr                       ; 0224525C 1eff2fe1
	.word    0x0225F900          ; 02245260


UnitsHide::
; Leaf function (calls nothing)
; arm at 0x02245264, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 02245264 10109fe5
	ldr      r2, [r1]                 ; 02245268 002091e5
	ldrb     r1, [r2, #0x23f]         ; 0224526C 3f12d2e5
	orr      r0, r1, r0               ; 02245270 000081e1
	strb     r0, [r2, #0x23f]         ; 02245274 3f02c2e5
	bx       lr                       ; 02245278 1eff2fe1
	.word    0x0225F900          ; 0224527C


UnitsShow::
; Leaf function (calls nothing)
; arm at 0x02245280, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 02245280 18109fe5
	mvn      r0, r0                   ; 02245284 0000e0e1
	ldr      r2, [r1]                 ; 02245288 002091e5
	and      r0, r0, #0xff            ; 0224528C ff0000e2
	ldrb     r1, [r2, #0x23f]         ; 02245290 3f12d2e5
	and      r0, r1, r0               ; 02245294 000001e0
	strb     r0, [r2, #0x23f]         ; 02245298 3f02c2e5
	bx       lr                       ; 0224529C 1eff2fe1
	.word    0x0225F900          ; 022452A0


Sub_022452A4::
; Uses multiply instructions
; Contains a loop
; arm at 0x022452A4, 0xAC bytes
; calls: BattleFindUnitIndex, Strlen_022451B4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022452A4 f04f2de9
	sub      sp, sp, #0xc             ; 022452A8 0cd04de2
	ldr      r5, [pc, #0x94]          ; 022452AC 94509fe5
	ldr      r4, [pc, #0x94]          ; 022452B0 94409fe5
	mov      sl, r0                   ; 022452B4 00a0a0e1
	mov      sb, r1                   ; 022452B8 0190a0e1
	mov      r7, #0                   ; 022452BC 0070a0e3
	mov      fp, #0x2000              ; 022452C0 02baa0e3
	mov      r6, #1                   ; 022452C4 0160a0e3
.loc_022452C8:
	tst      sl, r6, lsl r7           ; 022452C8 16071ae1
	beq      .loc_02245334            ; 022452CC 1800000a
	mov      r1, r6                   ; 022452D0 0610a0e1
	and      r0, r7, #0xff            ; 022452D4 ff0007e2
	bl       BattleFindUnitIndex      ; 022452D8 df2c00eb
	cmp      r0, #0                   ; 022452DC 000050e3
	addlt    sp, sp, #0xc             ; 022452E0 0cd08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022452E4 f08fbdb8
	bl       Strlen_022451B4          ; 022452E8 b1ffffeb
	mov      r1, #0x1c                ; 022452EC 1c10a0e3
	smulbb   r8, r0, r1               ; 022452F0 800168e1
	ldr      r1, [r4]                 ; 022452F4 001094e5
	add      r1, r1, r8               ; 022452F8 081081e0
	ldr      r1, [r1, #0x1bc]         ; 022452FC bc1191e5
	cmp      r1, #0                   ; 02245300 000051e3
	bne      .loc_02245334            ; 02245304 0a00001a
	stm      sp, {r5, fp}             ; 02245308 20088de8
	lsl      r1, r0, #8               ; 0224530C 0014a0e1
	mov      r0, #0x80                ; 02245310 8000a0e3
	mov      r2, #0x50                ; 02245314 5020a0e3
	add      r1, r1, #0x100           ; 02245318 011c81e2
	str      sb, [sp, #8]             ; 0224531C 08908de5
	mov      r3, r5                   ; 02245320 0530a0e1
	bl       PaletteFlashStart        ; 02245324 e516f9eb
	ldr      r1, [r4]                 ; 02245328 001094e5
	add      r1, r1, r8               ; 0224532C 081081e0
	str      r0, [r1, #0x1bc]         ; 02245330 bc0181e5
.loc_02245334:
	add      r7, r7, #1               ; 02245334 017087e2
	cmp      r7, #5                   ; 02245338 050057e3
	blt      .loc_022452C8            ; 0224533C e1ffffba
	add      sp, sp, #0xc             ; 02245340 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245344 f08fbde8
	.word    0x00007FFF          ; 02245348
	.word    0x0225F900          ; 0224534C


Sub_02245350::
; Uses multiply instructions
; Contains a loop
; arm at 0x02245350, 0x5C bytes
; calls: BattleFindUnitIndex, Strlen_022451B4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02245350 f0412de9
	ldr      r8, [pc, #0x4c]          ; 02245354 4c809fe5
	mov      r6, r0                   ; 02245358 0060a0e1
	mov      r5, #0                   ; 0224535C 0050a0e3
	mov      r4, #1                   ; 02245360 0140a0e3
	mov      r7, #0x1c                ; 02245364 1c70a0e3
.loc_02245368:
	tst      r6, r4, lsl r5           ; 02245368 140516e1
	beq      .loc_02245398            ; 0224536C 0900000a
	mov      r1, r4                   ; 02245370 0410a0e1
	and      r0, r5, #0xff            ; 02245374 ff0005e2
	bl       BattleFindUnitIndex      ; 02245378 b72c00eb
	cmp      r0, #0                   ; 0224537C 000050e3
	poplt    {r4, r5, r6, r7, r8, pc} ; 02245380 f081bdb8
	bl       Strlen_022451B4          ; 02245384 8affffeb
	ldr      r1, [r8]                 ; 02245388 001098e5
	smlabb   r0, r0, r7, r1           ; 0224538C 801700e1
	add      r0, r0, #0x100           ; 02245390 010c80e2
	strh     r4, [r0, #0xc4]          ; 02245394 b44cc0e1
.loc_02245398:
	add      r5, r5, #1               ; 02245398 015085e2
	cmp      r5, #5                   ; 0224539C 050055e3
	blt      .loc_02245368            ; 022453A0 f0ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 022453A4 f081bde8
	.word    0x0225F900          ; 022453A8


BattleSub_022453AC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022453AC, 0x80 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 022453AC f8432de9
	ldr      r4, [pc, #0x70]          ; 022453B0 70409fe5
	mov      r6, #0                   ; 022453B4 0060a0e3
	and      r5, r0, #0xff            ; 022453B8 ff5000e2
	mvn      r8, #0                   ; 022453BC 0080e0e3
	mov      sb, #0x1c                ; 022453C0 1c90a0e3
.loc_022453C4:
	smulbb   r7, r6, sb               ; 022453C4 860967e1
	ldr      r0, [r4]                 ; 022453C8 000094e5
	add      r1, r0, r7               ; 022453CC 071080e0
	add      r0, r1, #0x100           ; 022453D0 010c81e2
	ldrsh    r0, [r0, #0xc6]          ; 022453D4 f60cd0e1
	cmp      r0, #0                   ; 022453D8 000050e3
	blt      .loc_02245410            ; 022453DC 0b0000ba
	ldr      r0, [r1, #0x1ac]         ; 022453E0 ac0191e5
	cmp      r0, r8                   ; 022453E4 080050e1
	beq      .loc_022453F4            ; 022453E8 0100000a
	mov      r1, r5                   ; 022453EC 0510a0e1
	bl       ObjSetPriority           ; 022453F0 0cfff8eb
.loc_022453F4:
	ldr      r0, [r4]                 ; 022453F4 000094e5
	add      r0, r0, r7               ; 022453F8 070080e0
	ldr      r0, [r0, #0x1b0]         ; 022453FC b00190e5
	cmp      r0, r8                   ; 02245400 080050e1
	beq      .loc_02245410            ; 02245404 0100000a
	mov      r1, r5                   ; 02245408 0510a0e1
	bl       ObjSetPriority           ; 0224540C 05fff8eb
.loc_02245410:
	add      r0, r6, #1               ; 02245410 010086e2
	lsl      r0, r0, #0x10            ; 02245414 0008a0e1
	asr      r6, r0, #0x10            ; 02245418 4068a0e1
	cmp      r6, #5                   ; 0224541C 050056e3
	blt      .loc_022453C4            ; 02245420 e7ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02245424 f883bde8
	.word    0x0225F900          ; 02245428


UnitGetScreenPosition::
; Uses multiply instructions
; arm at 0x0224542C, 0x54 bytes
; calls: Strlen_022451B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224542C 38402de9
	mov      r5, r1                   ; 02245430 0150a0e1
	mov      r4, r2                   ; 02245434 0240a0e1
	bl       Strlen_022451B4          ; 02245438 5dffffeb
	ldr      r2, [pc, #0x38]          ; 0224543C 38209fe5
	mov      r1, #0x1c                ; 02245440 1c10a0e3
	ldr      r3, [r2]                 ; 02245444 003092e5
	smulbb   ip, r0, r1               ; 02245448 80016ce1
	add      r0, r3, ip               ; 0224544C 0c0083e0
	ldr      r1, [r0, #0x1b4]         ; 02245450 b41190e5
	ldr      r0, [r3, #4]             ; 02245454 040093e5
	sub      r0, r1, r0               ; 02245458 000041e0
	strh     r0, [r5]                 ; 0224545C b000c5e1
	ldr      r2, [r2]                 ; 02245460 002092e5
	add      r0, r2, ip               ; 02245464 0c0082e0
	ldr      r1, [r0, #0x1b8]         ; 02245468 b81190e5
	ldr      r0, [r2, #8]             ; 0224546C 080092e5
	sub      r0, r1, r0               ; 02245470 000041e0
	strh     r0, [r4]                 ; 02245474 b000c4e1
	pop      {r3, r4, r5, pc}         ; 02245478 3880bde8
	.word    0x0225F900          ; 0224547C


BattleSub_02245480::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02245480, 0x8C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02245480 f0412de9
	ldr      r1, [pc, #0x74]          ; 02245484 74109fe5
	; ptr 0x0225F400
	ldr      r0, [pc, #0x74]          ; 02245488 74009fe5
	ldr      r6, [pc, #0x74]          ; 0224548C 74609fe5
	mov      ip, #0                   ; 02245490 00c0a0e3
	mov      lr, #0x114               ; 02245494 45efa0e3
	mov      r4, #0x1c                ; 02245498 1c40a0e3
.loc_0224549C:
	mul      r3, ip, r4               ; 0224549C 9c0403e0
	ldr      r2, [r6]                 ; 022454A0 002096e5
	add      r2, r2, r3               ; 022454A4 032082e0
	add      r5, r2, #0x100           ; 022454A8 015c82e2
	ldrsh    r5, [r5, #0xc6]          ; 022454AC f65cd5e1
	cmp      r5, #0                   ; 022454B0 000055e3
	blt      .loc_022454E8            ; 022454B4 0b0000ba
	smlabb   r7, r5, lr, r1           ; 022454B8 851e07e1
	ldrsb    r5, [r7, #0x6e]          ; 022454BC de56d7e1
	ldrsh    r7, [r7, #0x7c]          ; 022454C0 fc77d7e1
	lsl      r5, r5, #1               ; 022454C4 8550a0e1
	ldr      r8, [r0, r5, lsl #2]     ; 022454C8 058190e7
	add      r5, r0, r5, lsl #2       ; 022454CC 055180e0
	add      r7, r8, r7               ; 022454D0 077088e0
	str      r7, [r2, #0x1b4]         ; 022454D4 b47182e5
	ldr      r2, [r6]                 ; 022454D8 002096e5
	ldr      r5, [r5, #4]             ; 022454DC 045095e5
	add      r2, r2, r3               ; 022454E0 032082e0
	str      r5, [r2, #0x1b8]         ; 022454E4 b85182e5
.loc_022454E8:
	add      r2, ip, #1               ; 022454E8 01208ce2
	lsl      r2, r2, #0x10            ; 022454EC 0228a0e1
	asr      ip, r2, #0x10            ; 022454F0 42c8a0e1
	cmp      ip, #5                   ; 022454F4 05005ce3
	blt      .loc_0224549C            ; 022454F8 e7ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 022454FC f081bde8
	.word    0x0225FB7C          ; 02245500
	.word    0x0225F400          ; 02245504
	.word    0x0225F900          ; 02245508


BattleSub_0224550C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224550C, 0xC4 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224550C f8402de9
	mov      ip, #0                   ; 02245510 00c0a0e3
	; ptr 0x0225F400
	ldr      r2, [pc, #0xac]          ; 02245514 ac209fe5
	ldr      r5, [pc, #0xac]          ; 02245518 ac509fe5
	mvn      r1, #0                   ; 0224551C 0010e0e3
	mov      r0, ip                   ; 02245520 0c00a0e1
	mov      lr, #0x1c                ; 02245524 1ce0a0e3
.loc_02245528:
	lsl      r7, ip, #1               ; 02245528 8c70a0e1
	smulbb   r3, ip, lr               ; 0224552C 8c0e63e1
	ldr      r4, [r5]                 ; 02245530 004095e5
	ldr      r6, [r2, r7, lsl #2]     ; 02245534 076192e7
	add      r4, r4, r3               ; 02245538 034084e0
	str      r6, [r4, #0x1b4]         ; 0224553C b46184e5
	add      r6, r2, r7, lsl #2       ; 02245540 076182e0
	ldr      r4, [r5]                 ; 02245544 004095e5
	ldr      r6, [r6, #4]             ; 02245548 046096e5
	add      r4, r4, r3               ; 0224554C 034084e0
	str      r6, [r4, #0x1b8]         ; 02245550 b86184e5
	ldr      r6, [r5]                 ; 02245554 006095e5
	add      r4, ip, #1               ; 02245558 01408ce2
	add      r6, r6, r3               ; 0224555C 036086e0
	str      r1, [r6, #0x1ac]         ; 02245560 ac1186e5
	ldr      r6, [r5]                 ; 02245564 006095e5
	lsl      r4, r4, #0x10            ; 02245568 0448a0e1
	add      r6, r6, r3               ; 0224556C 036086e0
	str      r1, [r6, #0x1b0]         ; 02245570 b01186e5
	ldr      r6, [r5]                 ; 02245574 006095e5
	asr      ip, r4, #0x10            ; 02245578 44c8a0e1
	add      r4, r6, r3               ; 0224557C 034086e0
	str      r0, [r4, #0x1bc]         ; 02245580 bc0184e5
	ldr      r4, [r5]                 ; 02245584 004095e5
	cmp      ip, #5                   ; 02245588 05005ce3
	add      r4, r4, r3               ; 0224558C 034084e0
	add      r4, r4, #0x100           ; 02245590 014c84e2
	strh     r0, [r4, #0xc4]          ; 02245594 b40cc4e1
	ldr      r4, [r5]                 ; 02245598 004095e5
	add      r3, r4, r3               ; 0224559C 033084e0
	add      r3, r3, #0x100           ; 022455A0 013c83e2
	strh     r1, [r3, #0xc6]          ; 022455A4 b61cc3e1
	blt      .loc_02245528            ; 022455A8 deffffba
	ldr      r1, [pc, #0x18]          ; 022455AC 18109fe5
	ldr      r2, [r1]                 ; 022455B0 002091e5
	strb     r0, [r2, #0x23d]         ; 022455B4 3d02c2e5
	ldr      r1, [r1]                 ; 022455B8 001091e5
	ldrb     r0, [r1, #0x23d]         ; 022455BC 3d02d1e5
	strb     r0, [r1, #0x23c]         ; 022455C0 3c02c1e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022455C4 f880bde8
	.word    0x0225F400          ; 022455C8
	.word    0x0225F900          ; 022455CC


UnitFadeApply::
; Leaf function (calls nothing)
; arm at 0x022455D0, 0x30 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022455D0 08402de9
	ldr      r1, [pc, #0x20]          ; 022455D4 20109fe5
	mov      r0, #0                   ; 022455D8 0000a0e3
	ldr      r2, [r1]                 ; 022455DC 002091e5
	mov      r1, #1                   ; 022455E0 0110a0e3
	ldrb     ip, [r2, #0x23c]         ; 022455E4 3cc2d2e5
	mov      r2, #0x38                ; 022455E8 3820a0e3
	mov      r3, #0x64                ; 022455EC 6430a0e3
	str      ip, [sp]                 ; 022455F0 00c08de5
	bl       BlendSetPercent          ; 022455F4 32eaf8eb
	pop      {r3, pc}                 ; 022455F8 0880bde8
	.word    0x0225F900          ; 022455FC


UnitsFadeUpdate::
; Uses multiply instructions
; Contains a loop
; arm at 0x02245600, 0x54C bytes
; calls: UnitFadeApply
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02245600 f84f2de9
	sub      sp, sp, #0x40            ; 02245604 40d04de2
	; ptr 0x0225F12C
	ldr      r4, [pc, #0x530]         ; 02245608 30459fe5
	add      r3, sp, #8               ; 0224560C 08308de2
	mov      r7, #0                   ; 02245610 0070a0e3
	mov      r2, #5                   ; 02245614 0520a0e3
.loc_02245618:
	ldrh     r0, [r4, #2]             ; 02245618 b200d4e1
	ldrh     r1, [r4], #4             ; 0224561C b410d4e0
	subs     r2, r2, #1               ; 02245620 012052e2
	strh     r0, [r3, #2]             ; 02245624 b200c3e1
	strh     r1, [r3], #4             ; 02245628 b410c3e0
	bne      .loc_02245618            ; 0224562C f9ffff1a
	ldr      r4, [pc, #0x50c]         ; 02245630 0c459fe5
	ldr      r2, [r4]                 ; 02245634 002094e5
	ldr      r0, [r2, #0x238]         ; 02245638 380292e5
	cmp      r0, #0                   ; 0224563C 000050e3
	addeq    sp, sp, #0x40            ; 02245640 40d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245644 f88fbd08
	ldrb     r1, [r2, #0x23c]         ; 02245648 3c12d2e5
	ldrb     r0, [r2, #0x23d]         ; 0224564C 3d02d2e5
	cmp      r1, r0                   ; 02245650 000051e1
	bhs      .loc_02245698            ; 02245654 0f00002a
	add      r0, r1, #2               ; 02245658 020081e2
	strb     r0, [r2, #0x23c]         ; 0224565C 3c02c2e5
	bl       UnitFadeApply            ; 02245660 daffffeb
	ldr      r3, [r4]                 ; 02245664 003094e5
	ldrb     r1, [r3, #0x23c]         ; 02245668 3c12d3e5
	ldrb     r0, [r3, #0x23d]         ; 0224566C 3d02d3e5
	cmp      r1, r0                   ; 02245670 000051e1
	bne      .loc_02245698            ; 02245674 0700001a
	ldrb     r2, [r3, #0x23f]         ; 02245678 3f22d3e5
	ldrb     r1, [r3, #0x23e]         ; 0224567C 3e12d3e5
	mov      r0, #0                   ; 02245680 0000a0e3
	orr      r1, r2, r1               ; 02245684 011082e1
	strb     r1, [r3, #0x23f]         ; 02245688 3f12c3e5
	ldr      r1, [r4]                 ; 0224568C 001094e5
	strb     r0, [r1, #0x23e]         ; 02245690 3e02c1e5
	bl       BlendOff                 ; 02245694 2ceaf8eb
.loc_02245698:
	ldr      r4, [pc, #0x4a4]         ; 02245698 a4449fe5
	ldr      r2, [r4]                 ; 0224569C 002094e5
	ldrb     r1, [r2, #0x23c]         ; 022456A0 3c12d2e5
	ldrb     r0, [r2, #0x23d]         ; 022456A4 3d02d2e5
	cmp      r1, r0                   ; 022456A8 000051e1
	bls      .loc_022456FC            ; 022456AC 1200009a
	ldrb     r0, [r2, #0x23e]         ; 022456B0 3e02d2e5
	ldrb     r1, [r2, #0x23f]         ; 022456B4 3f12d2e5
	mvn      r0, r0                   ; 022456B8 0000e0e1
	and      r0, r0, #0xff            ; 022456BC ff0000e2
	and      r0, r1, r0               ; 022456C0 000001e0
	strb     r0, [r2, #0x23f]         ; 022456C4 3f02c2e5
	ldr      r1, [r4]                 ; 022456C8 001094e5
	ldrb     r0, [r1, #0x23c]         ; 022456CC 3c02d1e5
	sub      r0, r0, #2               ; 022456D0 020040e2
	strb     r0, [r1, #0x23c]         ; 022456D4 3c02c1e5
	bl       UnitFadeApply            ; 022456D8 bcffffeb
	ldr      r2, [r4]                 ; 022456DC 002094e5
	ldrb     r1, [r2, #0x23c]         ; 022456E0 3c12d2e5
	ldrb     r0, [r2, #0x23d]         ; 022456E4 3d02d2e5
	cmp      r1, r0                   ; 022456E8 000051e1
	bne      .loc_022456FC            ; 022456EC 0200001a
	mov      r0, #0                   ; 022456F0 0000a0e3
	strb     r0, [r2, #0x23e]         ; 022456F4 3e02c2e5
	bl       BlendOff                 ; 022456F8 13eaf8eb
.loc_022456FC:
	ldr      r4, [pc, #0x440]         ; 022456FC 40449fe5
	ldr      r0, [r4]                 ; 02245700 000094e5
	ldr      r0, [r0, #0x238]         ; 02245704 380290e5
	cmp      r0, #1                   ; 02245708 010050e3
	beq      .loc_02245720            ; 0224570C 0300000a
	cmp      r0, #2                   ; 02245710 020050e3
	beq      .loc_02245914            ; 02245714 7e00000a
	add      sp, sp, #0x40            ; 02245718 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224571C f88fbde8
.loc_02245720:
	mov      sb, #0                   ; 02245720 0090a0e3
	mov      r8, sb                   ; 02245724 0980a0e1
	add      fp, sp, #0x1c            ; 02245728 1cb08de2
.loc_0224572C:
	mov      r0, #0x1c                ; 0224572C 1c00a0e3
	mul      sl, r8, r0               ; 02245730 98000ae0
	ldr      r1, [r4]                 ; 02245734 001094e5
	add      r2, r1, sl               ; 02245738 0a2081e0
	add      r0, r2, #0x100           ; 0224573C 010c82e2
	ldrsh    r0, [r0, #0xc6]          ; 02245740 f60cd0e1
	cmp      r0, #0                   ; 02245744 000050e3
	blt      .loc_022458B8            ; 02245748 5a0000ba
	ldr      r1, [r2, #0x1b4]         ; 0224574C b41192e5
	mov      r0, fp                   ; 02245750 0b00a0e1
	str      r1, [sp]                 ; 02245754 00108de5
	ldr      r2, [r2, #0x1b8]         ; 02245758 b82192e5
	mov      r1, #0x78                ; 0224575C 7810a0e3
	str      r2, [sp, #4]             ; 02245760 04208de5
	mov      r2, #2                   ; 02245764 0220a0e3
	mov      r3, r7                   ; 02245768 0730a0e1
	bl       Sub_020CA7AC             ; 0224576C 0e14faeb
	ldr      r1, [r4]                 ; 02245770 001094e5
	mov      r5, #0x114               ; 02245774 455fa0e3
	add      r0, r1, #0x1ac           ; 02245778 6b0f81e2
	add      r1, r1, sl               ; 0224577C 0a1081e0
	stm      sp, {r7, fp}             ; 02245780 80088de8
	add      r1, r1, #0x100           ; 02245784 011c81e2
	ldrsh    r6, [r1, #0xc6]          ; 02245788 f66cd1e1
	ldr      r1, [pc, #0x3b4]         ; 0224578C b4139fe5
	mov      r2, r7                   ; 02245790 0720a0e1
	smlabb   r1, r6, r5, r1           ; 02245794 861501e1
	ldrh     r1, [r1, #0x2c]          ; 02245798 bc12d1e1
	add      r0, r0, sl               ; 0224579C 0a0080e0
	and      r3, r8, #0xff            ; 022457A0 ff3008e2
	bl       Sub_020CA830             ; 022457A4 2114faeb
	ldr      r0, [r4]                 ; 022457A8 000094e5
	mov      r1, r7                   ; 022457AC 0710a0e1
	add      r0, r0, sl               ; 022457B0 0a0080e0
	ldr      r0, [r0, #0x1ac]         ; 022457B4 ac0190e5
	bl       Sub_020855E8             ; 022457B8 8afff8eb
	lsl      r0, r0, #0x10            ; 022457BC 0008a0e1
	add      r0, sb, r0, asr #16      ; 022457C0 400889e0
	lsl      r0, r0, #0x10            ; 022457C4 0008a0e1
	asr      sb, r0, #0x10            ; 022457C8 4098a0e1
	ldr      r0, [r4]                 ; 022457CC 000094e5
	mov      r1, #1                   ; 022457D0 0110a0e3
	add      r0, r0, #0x1ac           ; 022457D4 6b0f80e2
	add      r0, r0, sl               ; 022457D8 0a0080e0
	bl       Sub_020CA930             ; 022457DC 5314faeb
	ldr      r0, [r4]                 ; 022457E0 000094e5
	mov      r1, #0x10                ; 022457E4 1010a0e3
	add      r0, r0, sl               ; 022457E8 0a0080e0
	ldr      r0, [r0, #0x1ac]         ; 022457EC ac0190e5
	bl       ObjFlagsClear            ; 022457F0 2dfef8eb
	ldr      r0, [r4]                 ; 022457F4 000094e5
	mov      r1, r7                   ; 022457F8 0710a0e1
	add      r0, r0, sl               ; 022457FC 0a0080e0
	ldr      r0, [r0, #0x1ac]         ; 02245800 ac0190e5
	bl       Sub_02085530             ; 02245804 49fff8eb
	mov      r6, r0                   ; 02245808 0060a0e1
	ldr      r0, [r4]                 ; 0224580C 000094e5
	mov      r1, #1                   ; 02245810 0110a0e3
	add      r0, r0, sl               ; 02245814 0a0080e0
	ldr      r0, [r0, #0x1ac]         ; 02245818 ac0190e5
	bl       Sub_02085530             ; 0224581C 43fff8eb
	mov      r5, r0                   ; 02245820 0050a0e1
	ldr      r0, [r4]                 ; 02245824 000094e5
	mov      r1, #2                   ; 02245828 0210a0e3
	add      r0, r0, sl               ; 0224582C 0a0080e0
	ldr      r0, [r0, #0x1ac]         ; 02245830 ac0190e5
	bl       Sub_02085530             ; 02245834 3dfff8eb
	ldr      r1, [r4]                 ; 02245838 001094e5
	add      r2, r1, sl               ; 0224583C 0a2081e0
	ldr      r1, [r2, #0x1b4]         ; 02245840 b41192e5
	add      r1, r1, r5               ; 02245844 051081e0
	str      r1, [r2, #0x1b4]         ; 02245848 b41182e5
	ldr      r1, [r4]                 ; 0224584C 001094e5
	add      r2, r1, sl               ; 02245850 0a2081e0
	ldr      r1, [r2, #0x1b8]         ; 02245854 b81192e5
	add      r0, r1, r0               ; 02245858 000081e0
	str      r0, [r2, #0x1b8]         ; 0224585C b80182e5
	ldr      r0, [r4]                 ; 02245860 000094e5
	add      r2, r0, sl               ; 02245864 0a2080e0
	ldr      r0, [r2, #0x1ac]         ; 02245868 ac0192e5
	ldr      r1, [r2, #0x1b4]         ; 0224586C b41192e5
	ldr      r2, [r2, #0x1b8]         ; 02245870 b82192e5
	bl       ObjSetPosition           ; 02245874 7afdf8eb
	add      r0, r6, #0xcf            ; 02245878 cf0086e2
	add      r1, r0, #0x600           ; 0224587C 061c80e2
	mov      r0, #0x7f                ; 02245880 7f00a0e3
	strb     r0, [sp, #0x34]          ; 02245884 3400cde5
	ldr      r0, [r4]                 ; 02245888 000094e5
	mov      r2, r7                   ; 0224588C 0720a0e1
	add      r6, r0, sl               ; 02245890 0a6080e0
	ldr      r5, [r6, #0x1b4]         ; 02245894 b45196e5
	add      r0, r0, #0x1b0           ; 02245898 1b0e80e2
	str      r5, [sp, #0x20]          ; 0224589C 20508de5
	ldr      r5, [r6, #0x1b8]         ; 022458A0 b85196e5
	add      r0, r0, sl               ; 022458A4 0a0080e0
	str      r5, [sp, #0x24]          ; 022458A8 24508de5
	mov      r3, #4                   ; 022458AC 0430a0e3
	stm      sp, {r7, fp}             ; 022458B0 80088de8
	bl       Sub_020CA7D4             ; 022458B4 c613faeb
.loc_022458B8:
	add      r8, r8, #1               ; 022458B8 018088e2
	cmp      r8, #5                   ; 022458BC 050058e3
	blt      .loc_0224572C            ; 022458C0 99ffffba
	ldr      r0, [pc, #0x278]         ; 022458C4 78029fe5
	mov      r4, #2                   ; 022458C8 0240a0e3
	ldr      r1, [r0]                 ; 022458CC 001090e5
	mov      r3, #3                   ; 022458D0 0330a0e3
	strb     r4, [r1, #0x240]         ; 022458D4 4042c1e5
	ldr      r1, [r0]                 ; 022458D8 001090e5
	mov      r2, #1                   ; 022458DC 0120a0e3
	strb     r3, [r1, #0x241]         ; 022458E0 4132c1e5
	ldr      r1, [r0]                 ; 022458E4 001090e5
	add      sp, sp, #0x40            ; 022458E8 40d08de2
	strb     r2, [r1, #0x242]         ; 022458EC 4222c1e5
	ldr      r1, [r0]                 ; 022458F0 001090e5
	strb     r3, [r1, #0x243]         ; 022458F4 4332c1e5
	ldr      r1, [r0]                 ; 022458F8 001090e5
	strb     r4, [r1, #0x244]         ; 022458FC 4442c1e5
	ldr      r1, [r0]                 ; 02245900 001090e5
	ldr      r0, [r1, #0x238]         ; 02245904 380291e5
	add      r0, r0, #1               ; 02245908 010080e2
	str      r0, [r1, #0x238]         ; 0224590C 380281e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245910 f88fbde8
.loc_02245914:
	mov      sl, #0                   ; 02245914 00a0a0e3
	mov      r5, #1                   ; 02245918 0150a0e3
	mov      fp, #0x10                ; 0224591C 10b0a0e3
.loc_02245920:
	mov      r0, #0x1c                ; 02245920 1c00a0e3
	mul      sb, sl, r0               ; 02245924 9a0009e0
	ldr      r1, [r4]                 ; 02245928 001094e5
	add      r0, r1, sb               ; 0224592C 090081e0
	add      r0, r0, #0x100           ; 02245930 010c80e2
	ldrsh    r0, [r0, #0xc6]          ; 02245934 f60cd0e1
	cmp      r0, #0                   ; 02245938 000050e3
	blt      .loc_02245B2C            ; 0224593C 7a0000ba
	add      r1, r1, sl               ; 02245940 0a1081e0
	add      r0, r1, #0x200           ; 02245944 020c81e2
	ldrsb    r0, [r0, #0x40]          ; 02245948 d004d0e1
	cmp      r0, #0                   ; 0224594C 000050e3
	beq      .loc_02245984            ; 02245950 0b00000a
	sub      r0, r0, #1               ; 02245954 010040e2
	strb     r0, [r1, #0x240]         ; 02245958 4002c1e5
	ldr      r1, [r4]                 ; 0224595C 001094e5
	add      r0, r1, sl               ; 02245960 0a0081e0
	add      r0, r0, #0x200           ; 02245964 020c80e2
	ldrsb    r0, [r0, #0x40]          ; 02245968 d004d0e1
	cmp      r0, #0                   ; 0224596C 000050e3
	bne      .loc_02245984            ; 02245970 0300001a
	add      r0, r1, #0x1ac           ; 02245974 6b0f81e2
	add      r0, r0, sb               ; 02245978 090080e0
	mov      r1, r7                   ; 0224597C 0710a0e1
	bl       Sub_020CA930             ; 02245980 ea13faeb
.loc_02245984:
	ldr      r0, [r4]                 ; 02245984 000094e5
	mov      r2, #0x114               ; 02245988 452fa0e3
	add      r1, r0, sb               ; 0224598C 091080e0
	add      r1, r1, #0x100           ; 02245990 011c81e2
	ldrsh    r6, [r1, #0xc6]          ; 02245994 f66cd1e1
	ldr      r1, [pc, #0x1a8]         ; 02245998 a8119fe5
	ldrb     r3, [r0, #0x23f]         ; 0224599C 3f32d0e5
	smlabb   r1, r6, r2, r1           ; 022459A0 861201e1
	ldrsb    r6, [r1, #0x6e]          ; 022459A4 de66d1e1
	mov      r8, r7                   ; 022459A8 0780a0e1
	tst      r3, r5, lsl r6           ; 022459AC 150613e1
	bne      .loc_022459BC            ; 022459B0 0100001a
	cmp      r6, #0x10                ; 022459B4 100056e3
	blt      .loc_022459E4            ; 022459B8 090000ba
.loc_022459BC:
	add      r0, r0, #0x1ac           ; 022459BC 6b0f80e2
	add      r0, r0, sb               ; 022459C0 090080e0
	mov      r1, r7                   ; 022459C4 0710a0e1
	bl       UiObjSetFlag2            ; 022459C8 e513faeb
	ldr      r0, [r4]                 ; 022459CC 000094e5
	mov      r1, r7                   ; 022459D0 0710a0e1
	add      r0, r0, #0x1b0           ; 022459D4 1b0e80e2
	add      r0, r0, sb               ; 022459D8 090080e0
	bl       UiObjSetFlag2            ; 022459DC e013faeb
	b        .loc_02245B2C            ; 022459E0 510000ea
.loc_022459E4:
	add      r0, r0, #0x1ac           ; 022459E4 6b0f80e2
	add      r0, r0, sb               ; 022459E8 090080e0
	mov      r1, r5                   ; 022459EC 0510a0e1
	bl       UiObjSetFlag2            ; 022459F0 db13faeb
	ldr      r0, [r4]                 ; 022459F4 000094e5
	mov      r1, r5                   ; 022459F8 0510a0e1
	add      r0, r0, #0x1b0           ; 022459FC 1b0e80e2
	add      r0, r0, sb               ; 02245A00 090080e0
	bl       UiObjSetFlag2            ; 02245A04 d613faeb
	ldr      r0, [r4]                 ; 02245A08 000094e5
	add      r0, r0, sb               ; 02245A0C 090080e0
	add      r0, r0, #0x100           ; 02245A10 010c80e2
	ldrsh    r2, [r0, #0xc4]          ; 02245A14 f42cd0e1
	cmp      r2, #0                   ; 02245A18 000052e3
	beq      .loc_02245A4C            ; 02245A1C 0a00000a
	add      r1, r2, #1               ; 02245A20 011082e2
	strh     r1, [r0, #0xc4]          ; 02245A24 b41cc0e1
	lsl      r1, r2, #1               ; 02245A28 8210a0e1
	add      r0, sp, #8               ; 02245A2C 08008de2
	ldrsh    r8, [r0, r1]             ; 02245A30 f18090e1
	ldr      r0, [r4]                 ; 02245A34 000094e5
	add      r0, r0, sb               ; 02245A38 090080e0
	add      r0, r0, #0x100           ; 02245A3C 010c80e2
	ldrsh    r1, [r0, #0xc4]          ; 02245A40 f41cd0e1
	cmp      r1, #9                   ; 02245A44 090051e3
	strhgt   r7, [r0, #0xc4]          ; 02245A48 b47cc0c1
.loc_02245A4C:
	ldr      r1, [r4]                 ; 02245A4C 001094e5
	ldrb     r0, [r1, #0x23e]         ; 02245A50 3e02d1e5
	tst      r0, r5, lsl r6           ; 02245A54 150610e1
	add      r0, r1, sb               ; 02245A58 090081e0
	ldr      r0, [r0, #0x1ac]         ; 02245A5C ac0190e5
	beq      .loc_02245A84            ; 02245A60 0700000a
	mov      r1, fp                   ; 02245A64 0b10a0e1
	bl       ObjFlagsSet              ; 02245A68 85fdf8eb
	ldr      r0, [r4]                 ; 02245A6C 000094e5
	mov      r1, fp                   ; 02245A70 0b10a0e1
	add      r0, r0, sb               ; 02245A74 090080e0
	ldr      r0, [r0, #0x1b0]         ; 02245A78 b00190e5
	bl       ObjFlagsSet              ; 02245A7C 80fdf8eb
	b        .loc_02245AA0            ; 02245A80 060000ea
.loc_02245A84:
	mov      r1, #0x10                ; 02245A84 1010a0e3
	bl       ObjFlagsClear            ; 02245A88 87fdf8eb
	ldr      r0, [r4]                 ; 02245A8C 000094e5
	mov      r1, #0x10                ; 02245A90 1010a0e3
	add      r0, r0, sb               ; 02245A94 090080e0
	ldr      r0, [r0, #0x1b0]         ; 02245A98 b00190e5
	bl       ObjFlagsClear            ; 02245A9C 82fdf8eb
.loc_02245AA0:
	ldr      r1, [r4]                 ; 02245AA0 001094e5
	add      r2, r1, sb               ; 02245AA4 092081e0
	add      r0, r1, #0x1ac           ; 02245AA8 6b0f81e2
	add      r0, r0, sb               ; 02245AAC 090080e0
	ldr      r6, [r2, #0x1b4]         ; 02245AB0 b46192e5
	ldr      r2, [r2, #0x1b8]         ; 02245AB4 b82192e5
	ldr      r3, [r1, #4]             ; 02245AB8 043091e5
	ldr      r1, [r1, #8]             ; 02245ABC 081091e5
	sub      r3, r6, r3               ; 02245AC0 033046e0
	sub      r2, r2, r1               ; 02245AC4 012042e0
	add      r1, r8, r3               ; 02245AC8 031088e0
	sub      r2, r2, #0x60            ; 02245ACC 602042e2
	bl       Sub_020CA8EC             ; 02245AD0 8513faeb
	ldr      r1, [r4]                 ; 02245AD4 001094e5
	add      r2, r1, sb               ; 02245AD8 092081e0
	add      r0, r1, #0x1b0           ; 02245ADC 1b0e81e2
	add      r0, r0, sb               ; 02245AE0 090080e0
	ldr      ip, [r2, #0x1b4]         ; 02245AE4 b4c192e5
	ldr      r3, [r2, #0x1b8]         ; 02245AE8 b83192e5
	ldr      r6, [r1, #4]             ; 02245AEC 046091e5
	ldr      r2, [r1, #8]             ; 02245AF0 082091e5
	sub      r1, ip, r6               ; 02245AF4 06104ce0
	add      r1, r8, r1               ; 02245AF8 011088e0
	sub      r2, r3, r2               ; 02245AFC 022043e0
	bl       Sub_020CA8EC             ; 02245B00 7913faeb
	ldr      r0, [r4]                 ; 02245B04 000094e5
	add      r0, r0, sb               ; 02245B08 090080e0
	ldr      r0, [r0, #0x1bc]         ; 02245B0C bc0190e5
	cmp      r0, #0                   ; 02245B10 000050e3
	beq      .loc_02245B2C            ; 02245B14 0400000a
	bl       Sub_020791AC             ; 02245B18 a3cdf8eb
	cmp      r0, #1                   ; 02245B1C 010050e3
	ldreq    r0, [r4]                 ; 02245B20 00009405
	addeq    r0, r0, sb               ; 02245B24 09008000
	streq    r7, [r0, #0x1bc]         ; 02245B28 bc718005
.loc_02245B2C:
	add      sl, sl, #1               ; 02245B2C 01a08ae2
	cmp      sl, #5                   ; 02245B30 05005ae3
	blt      .loc_02245920            ; 02245B34 79ffffba
	add      sp, sp, #0x40            ; 02245B38 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245B3C f88fbde8
	.word    0x0225F12C          ; 02245B40
	.word    0x0225F900          ; 02245B44
	.word    0x0225FB7C          ; 02245B48


BattleSub_02245B4C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02245B4C, 0x58 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02245B4C f0412de9
	mov      r8, #0                   ; 02245B50 0080a0e3
	ldr      r7, [pc, #0x44]          ; 02245B54 44709fe5
	mov      r5, r8                   ; 02245B58 0850a0e1
	mov      r4, #1                   ; 02245B5C 0140a0e3
	mov      r6, #0x1c                ; 02245B60 1c60a0e3
.loc_02245B64:
	ldr      r1, [r7]                 ; 02245B64 001097e5
	mov      r0, r5                   ; 02245B68 0500a0e1
	add      r1, r1, #0x1ac           ; 02245B6C 6b1f81e2
	smlabb   r2, r8, r6, r1           ; 02245B70 881602e1
	mov      r1, r4                   ; 02245B74 0410a0e1
	bl       Sub_020CA888             ; 02245B78 4213faeb
	add      r0, r8, #1               ; 02245B7C 010088e2
	lsl      r0, r0, #0x10            ; 02245B80 0008a0e1
	asr      r8, r0, #0x10            ; 02245B84 4088a0e1
	cmp      r8, #5                   ; 02245B88 050058e3
	blt      .loc_02245B64            ; 02245B8C f4ffffba
	ldr      r0, [pc, #8]             ; 02245B90 08009fe5
	ldr      r0, [r0]                 ; 02245B94 000090e5
	str      r5, [r0, #0x238]         ; 02245B98 385280e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02245B9C f081bde8
	.word    0x0225F900          ; 02245BA0


BattleSub_02245BA4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02245BA4, 0xA4 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02245BA4 f8402de9
	ldr      r4, [pc, #0x94]          ; 02245BA8 94409fe5
	mov      r1, #0xff                ; 02245BAC ff10a0e3
	ldr      r0, [r4]                 ; 02245BB0 000094e5
	mov      r2, #0x60                ; 02245BB4 6020a0e3
	add      r0, r0, #0x338           ; 02245BB8 ce0f80e2
	add      r0, r0, #0xc00           ; 02245BBC 030b80e2
	bl       MiCpuFill8               ; 02245BC0 f008f7eb
	mov      r5, #0                   ; 02245BC4 0050a0e3
	mov      r6, r5                   ; 02245BC8 0560a0e1
.loc_02245BCC:
	mov      r0, r6                   ; 02245BCC 0600a0e1
	bl       InventoryGetCountB       ; 02245BD0 f99df9eb
	lsl      r1, r0, #0x10            ; 02245BD4 0018a0e1
	mov      r0, r6                   ; 02245BD8 0600a0e1
	asr      r7, r1, #0x10            ; 02245BDC 4178a0e1
	bl       ItemGetRecord            ; 02245BE0 3f9bf9eb
	cmp      r7, #0                   ; 02245BE4 000057e3
	beq      .loc_02245C28            ; 02245BE8 0e00000a
	ldr      r0, [r0, #0xc]           ; 02245BEC 0c0090e5
	ldrb     r0, [r0, #1]             ; 02245BF0 0100d0e5
	tst      r0, #1                   ; 02245BF4 010010e3
	beq      .loc_02245C28            ; 02245BF8 0a00000a
	ldr      r0, [r4]                 ; 02245BFC 000094e5
	add      r1, r5, #1               ; 02245C00 011085e2
	add      r0, r0, r5, lsl #2       ; 02245C04 050180e0
	add      r0, r0, #0xf00           ; 02245C08 0f0c80e2
	strh     r6, [r0, #0x38]          ; 02245C0C b863c0e1
	ldr      r0, [r4]                 ; 02245C10 000094e5
	lsl      r1, r1, #0x10            ; 02245C14 0118a0e1
	add      r0, r0, r5, lsl #2       ; 02245C18 050180e0
	add      r0, r0, #0xf00           ; 02245C1C 0f0c80e2
	strh     r7, [r0, #0x3a]          ; 02245C20 ba73c0e1
	asr      r5, r1, #0x10            ; 02245C24 4158a0e1
.loc_02245C28:
	add      r0, r6, #1               ; 02245C28 010086e2
	lsl      r0, r0, #0x10            ; 02245C2C 0008a0e1
	asr      r6, r0, #0x10            ; 02245C30 4068a0e1
	cmp      r6, #0x18                ; 02245C34 180056e3
	blt      .loc_02245BCC            ; 02245C38 e3ffffba
	mov      r0, r5                   ; 02245C3C 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02245C40 f880bde8
	.word    0x0225F900          ; 02245C44


BattleSub_02245C48::
; Leaf function (calls nothing)
; arm at 0x02245C48, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc, #0x28]          ; 02245C48 28c09fe5
	ldr      r3, [ip]                 ; 02245C4C 00309ce5
	add      r3, r3, r0, lsl #2       ; 02245C50 003183e0
	add      r3, r3, #0xf00           ; 02245C54 0f3c83e2
	ldrsh    r3, [r3, #0x38]          ; 02245C58 f833d3e1
	strh     r3, [r1]                 ; 02245C5C b030c1e1
	ldr      r1, [ip]                 ; 02245C60 00109ce5
	add      r0, r1, r0, lsl #2       ; 02245C64 000181e0
	add      r0, r0, #0xf00           ; 02245C68 0f0c80e2
	ldrsh    r0, [r0, #0x3a]          ; 02245C6C fa03d0e1
	strh     r0, [r2]                 ; 02245C70 b000c2e1
	bx       lr                       ; 02245C74 1eff2fe1
	.word    0x0225F900          ; 02245C78


BattleSub_02245C7C::
; General logic (not yet identified)
; arm at 0x02245C7C, 0x6C bytes
; calls: BattleSub_02245BA4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02245C7C 10402de9
	ldr      r4, [pc, #0x5c]          ; 02245C80 5c409fe5
	ldr      r0, [r4]                 ; 02245C84 000094e5
	add      r0, r0, #0xb00           ; 02245C88 0b0c80e2
	ldrsh    r0, [r0, #0xf0]          ; 02245C8C f00fd0e1
	cmp      r0, #0                   ; 02245C90 000050e3
	popne    {r4, pc}                 ; 02245C94 1080bd18
	bl       BattleSub_02245BA4       ; 02245C98 c1ffffeb
	ldr      r1, [r4]                 ; 02245C9C 001094e5
	add      r1, r1, #0xb00           ; 02245CA0 0b1c81e2
	strh     r0, [r1, #0xf2]          ; 02245CA4 b20fc1e1
	ldr      r0, [r4]                 ; 02245CA8 000094e5
	add      r0, r0, #0xb00           ; 02245CAC 0b0c80e2
	ldrsh    r1, [r0, #0xf2]          ; 02245CB0 f21fd0e1
	cmp      r1, #0                   ; 02245CB4 000051e3
	popeq    {r4, pc}                 ; 02245CB8 1080bd08
	mov      r1, #1                   ; 02245CBC 0110a0e3
	strh     r1, [r0, #0xf0]          ; 02245CC0 b01fc0e1
	ldr      r0, [r4]                 ; 02245CC4 000094e5
	mov      r1, #0                   ; 02245CC8 0010a0e3
	add      r0, r0, #0xb00           ; 02245CCC 0b0c80e2
	strh     r1, [r0, #0xf6]          ; 02245CD0 b61fc0e1
	ldr      r0, [r4]                 ; 02245CD4 000094e5
	add      r0, r0, #0xb00           ; 02245CD8 0b0c80e2
	strh     r1, [r0, #0xf8]          ; 02245CDC b81fc0e1
	pop      {r4, pc}                 ; 02245CE0 1080bde8
	.word    0x0225F900          ; 02245CE4


BattleSub_02245CE8::
; Leaf function (calls nothing)
; arm at 0x02245CE8, 0x40 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x34]          ; 02245CE8 34009fe5
	ldr      r0, [r0]                 ; 02245CEC 000090e5
	add      r0, r0, #0xb00           ; 02245CF0 0b0c80e2
	ldrsh    r1, [r0, #0xf0]          ; 02245CF4 f01fd0e1
	cmp      r1, #0                   ; 02245CF8 000051e3
	mvnne    r0, #1                   ; 02245CFC 0100e013
	bxne     lr                       ; 02245D00 1eff2f11
	ldrsh    r1, [r0, #0xf6]          ; 02245D04 f61fd0e1
	cmp      r1, #0                   ; 02245D08 000051e3
	mvnlt    r0, #0                   ; 02245D0C 0000e0b3
	ldrshge  r0, [r0, #0xf8]          ; 02245D10 f80fd0a1
	addge    r0, r1, r0               ; 02245D14 000081a0
	lslge    r0, r0, #0x10            ; 02245D18 0008a0a1
	asrge    r0, r0, #0x10            ; 02245D1C 4008a0a1
	bx       lr                       ; 02245D20 1eff2fe1
	.word    0x0225F900          ; 02245D24


BattleSub_02245D28::
; Leaf function (calls nothing)
; arm at 0x02245D28, 0x40 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02245D28 38402de9
	ldr      r4, [pc, #0x30]          ; 02245D2C 30409fe5
	mov      r5, #0                   ; 02245D30 0050a0e3
	ldr      r1, [r4]                 ; 02245D34 001094e5
	mov      r0, r5                   ; 02245D38 0500a0e1
	add      r2, r1, #0xbc0           ; 02245D3C 2f2d81e2
	mov      r1, #0xb                 ; 02245D40 0b10a0e3
	bl       Memset_020CA784          ; 02245D44 8e12faeb
	ldr      r0, [r4]                 ; 02245D48 000094e5
	add      r0, r0, #0xb00           ; 02245D4C 0b0c80e2
	strh     r5, [r0, #0xf0]          ; 02245D50 b05fc0e1
	ldr      r0, [r4]                 ; 02245D54 000094e5
	add      r0, r0, #0xb00           ; 02245D58 0b0c80e2
	strh     r5, [r0, #0xf2]          ; 02245D5C b25fc0e1
	pop      {r3, r4, r5, pc}         ; 02245D60 3880bde8
	.word    0x0225F900          ; 02245D64


BattleSub_02245D68::
; Leaf function (calls nothing)
; arm at 0x02245D68, 0x54 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02245D68 38402de9
	ldr      r4, [pc, #0x44]          ; 02245D6C 44409fe5
	mov      r5, #0                   ; 02245D70 0050a0e3
	ldr      r1, [r4]                 ; 02245D74 001094e5
	mov      r0, r5                   ; 02245D78 0500a0e1
	add      r2, r1, #0xbc0           ; 02245D7C 2f2d81e2
	mov      r1, #0xb                 ; 02245D80 0b10a0e3
	bl       Sub_020CA888             ; 02245D84 bf12faeb
	ldr      r1, [r4]                 ; 02245D88 001094e5
	ldrb     r0, [r1, #0xbbc]         ; 02245D8C bc0bd1e5
	cmp      r0, #0                   ; 02245D90 000050e3
	popeq    {r3, r4, r5, pc}         ; 02245D94 3880bd08
	add      r0, r1, #0xb20           ; 02245D98 b20e81e2
	bl       CanvasClear              ; 02245D9C 4b0df9eb
	ldr      r0, [r4]                 ; 02245DA0 000094e5
	add      r0, r0, #0xb20           ; 02245DA4 b20e80e2
	bl       GfxResourceFree          ; 02245DA8 1a0df9eb
	ldr      r0, [r4]                 ; 02245DAC 000094e5
	strb     r5, [r0, #0xbbc]         ; 02245DB0 bc5bc0e5
	pop      {r3, r4, r5, pc}         ; 02245DB4 3880bde8
	.word    0x0225F900          ; 02245DB8


Sub_02245DBC::
; Uses multiply instructions
; Contains a loop
; arm at 0x02245DBC, 0x194 bytes
; calls: ItemGetName
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02245DBC f84f2de9
	sub      sp, sp, #0x28            ; 02245DC0 28d04de2
	; ptr 0x0225F140
	ldr      r4, [pc, #0x178]         ; 02245DC4 78419fe5
	add      r3, sp, #8               ; 02245DC8 08308de2
	mov      r2, #0xe                 ; 02245DCC 0e20a0e3
.loc_02245DD0:
	ldrb     r0, [r4, #1]             ; 02245DD0 0100d4e5
	ldrb     r1, [r4], #2             ; 02245DD4 0210d4e4
	subs     r2, r2, #1               ; 02245DD8 012052e2
	strb     r0, [r3, #1]             ; 02245DDC 0100c3e5
	strb     r1, [r3], #2             ; 02245DE0 0210c3e4
	bne      .loc_02245DD0            ; 02245DE4 f9ffff1a
	ldr      r0, [pc, #0x158]         ; 02245DE8 58019fe5
	ldrb     r1, [r4]                 ; 02245DEC 0010d4e5
	ldr      r2, [r0]                 ; 02245DF0 002090e5
	strb     r1, [r3]                 ; 02245DF4 0010c3e5
	add      r0, r2, #0xb00           ; 02245DF8 0b0c82e2
	ldrsh    sl, [r0, #0xf2]          ; 02245DFC f2afd0e1
	add      r0, r2, #0xb20           ; 02245E00 b20e82e2
	cmp      sl, #9                   ; 02245E04 09005ae3
	movgt    sl, #9                   ; 02245E08 09a0a0c3
	bl       CanvasClear              ; 02245E0C 2f0df9eb
	cmp      sl, #0                   ; 02245E10 00005ae3
	mov      sb, #0                   ; 02245E14 0090a0e3
	addle    sp, sp, #0x28            ; 02245E18 28d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245E1C f88fbdd8
	ldr      fp, [pc, #0x124]         ; 02245E20 24b19fe5
	ldr      r4, [pc, #0x11c]         ; 02245E24 1c419fe5
	mvn      r6, #0                   ; 02245E28 0060e0e3
	add      r5, sp, #8               ; 02245E2C 08508de2
.loc_02245E30:
	ldr      r1, [r4]                 ; 02245E30 001094e5
	add      r0, r1, #0xb00           ; 02245E34 0b0c81e2
	ldrsh    r0, [r0, #0xf8]          ; 02245E38 f80fd0e1
	add      r0, sb, r0               ; 02245E3C 000089e0
	add      r0, r1, r0, lsl #2       ; 02245E40 000181e0
	add      r0, r0, #0xf00           ; 02245E44 0f0c80e2
	ldrsh    r0, [r0, #0x38]          ; 02245E48 f803d0e1
	bl       ItemGetName              ; 02245E4C dae3ffeb
	ldr      r8, [r4]                 ; 02245E50 008094e5
	lsl      r7, sb, #4               ; 02245E54 0972a0e1
	str      r6, [sp]                 ; 02245E58 00608de5
	str      r0, [sp, #4]             ; 02245E5C 04008de5
	add      r0, r8, #0xb20           ; 02245E60 b20e88e2
	mov      r1, #0x40                ; 02245E64 4010a0e3
	add      r2, r7, #0x10            ; 02245E68 102087e2
	mov      r3, #0                   ; 02245E6C 0030a0e3
	bl       CanvasDrawText           ; 02245E70 010df9eb
	add      r0, r8, #0xb20           ; 02245E74 b20e88e2
	bl       CanvasUpload             ; 02245E78 090df9eb
	ldr      r8, [r4]                 ; 02245E7C 008094e5
	mov      r2, #0xa                 ; 02245E80 0a20a0e3
	add      r0, r8, #0xb00           ; 02245E84 0b0c88e2
	ldrsh    r0, [r0, #0xf8]          ; 02245E88 f80fd0e1
	add      r0, sb, r0               ; 02245E8C 000089e0
	add      r0, r8, r0, lsl #2       ; 02245E90 000188e0
	add      r0, r0, #0xf00           ; 02245E94 0f0c80e2
	ldrsh    r1, [r0, #0x3a]          ; 02245E98 fa13d0e1
	smull    r0, r3, fp, r1           ; 02245E9C 9b01c3e0
	lsr      r0, r1, #0x1f            ; 02245EA0 a10fa0e1
	add      r3, r0, r3, asr #2       ; 02245EA4 433180e0
	smull    r3, ip, r2, r3           ; 02245EA8 9233cce0
	sub      r3, r1, r3               ; 02245EAC 033041e0
	lsl      r2, r3, #1               ; 02245EB0 8320a0e1
	cmp      r1, #9                   ; 02245EB4 090051e3
	ldrsb    r2, [r5, r2]             ; 02245EB8 d22095e1
	add      r3, r5, r3, lsl #1       ; 02245EBC 833085e0
	ldrsble  r1, [sp, #0x1c]          ; 02245EC0 dc11ddd1
	strb     r2, [sp, #0x22]          ; 02245EC4 2220cde5
	ldrsb    r2, [r3, #1]             ; 02245EC8 d120d3e1
	ldrsble  r0, [sp, #0x1d]          ; 02245ECC dd01ddd1
	strb     r2, [sp, #0x23]          ; 02245ED0 2320cde5
	strble   r1, [sp, #0x20]          ; 02245ED4 2010cdd5
	strble   r0, [sp, #0x21]          ; 02245ED8 2100cdd5
	ble      .loc_02245F00            ; 02245EDC 070000da
	smull    r1, r2, fp, r1           ; 02245EE0 9b11c2e0
	add      r2, r0, r2, asr #2       ; 02245EE4 422180e0
	lsl      r0, r2, #1               ; 02245EE8 8200a0e1
	ldrsb    r0, [r5, r0]             ; 02245EEC d00095e1
	add      r1, r5, r2, lsl #1       ; 02245EF0 821085e0
	strb     r0, [sp, #0x20]          ; 02245EF4 2000cde5
	ldrsb    r0, [r1, #1]             ; 02245EF8 d100d1e1
	strb     r0, [sp, #0x21]          ; 02245EFC 2100cde5
.loc_02245F00:
	str      r6, [sp]                 ; 02245F00 00608de5
	add      r0, sp, #0x1e            ; 02245F04 1e008de2
	str      r0, [sp, #4]             ; 02245F08 04008de5
	add      r2, r7, #0x10            ; 02245F0C 102087e2
	add      r0, r8, #0xb20           ; 02245F10 b20e88e2
	mov      r1, #0xa8                ; 02245F14 a810a0e3
	mov      r3, #0                   ; 02245F18 0030a0e3
	bl       CanvasDrawText           ; 02245F1C d60cf9eb
	add      r0, r8, #0xb20           ; 02245F20 b20e88e2
	bl       CanvasUpload             ; 02245F24 de0cf9eb
	add      r0, sb, #1               ; 02245F28 010089e2
	lsl      r0, r0, #0x10            ; 02245F2C 0008a0e1
	cmp      sl, r0, asr #16          ; 02245F30 40085ae1
	asr      sb, r0, #0x10            ; 02245F34 4098a0e1
	bgt      .loc_02245E30            ; 02245F38 bcffffca
	add      sp, sp, #0x28            ; 02245F3C 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245F40 f88fbde8
	.word    0x0225F140          ; 02245F44
	.word    0x0225F900          ; 02245F48
	.word    0x66666667          ; 02245F4C


BattleSub_02245F50::
; Contains a loop
; arm at 0x02245F50, 0x8D8 bytes
; calls: ItemGetBattleClass, Sub_02245DBC, ItemGetDescription, Sub_0223BE18, Sub_0223F3A4, BattleListPlayers, ItemGetKind
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02245F50 f04f2de9
	sub      sp, sp, #0x74            ; 02245F54 74d04de2
	mov      r0, #0                   ; 02245F58 0000a0e3
	ldr      r4, [pc, #0xdc0]         ; 02245F5C c04d9fe5
	str      r0, [sp, #0x14]          ; 02245F60 14008de5
	ldr      r1, [r4]                 ; 02245F64 001094e5
	mov      sl, r0                   ; 02245F68 00a0a0e1
	add      r2, r1, #0xb00           ; 02245F6C 0b2c81e2
	ldrsh    r0, [r2, #0xf0]          ; 02245F70 f00fd2e1
	mov      r6, sl                   ; 02245F74 0a60a0e1
	mov      r5, #0                   ; 02245F78 0050a0e3
	cmp      r0, #0                   ; 02245F7C 000050e3
	addeq    sp, sp, #0x74            ; 02245F80 74d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245F84 f08fbd08
	cmp      r0, #4                   ; 02245F88 040050e3
	addls    pc, pc, r0, lsl #2       ; 02245F8C 00f18f90
	b        .loc_02246D1C            ; 02245F90 610300ea
.loc_02245F94:
	b        .loc_02246D1C            ; 02245F94 600300ea
.loc_02245F98:
	b        .loc_02245FA8            ; 02245F98 020000ea
.loc_02245F9C:
	b        .loc_02246274            ; 02245F9C b40000ea
.loc_02245FA0:
	b        .loc_022463B4            ; 02245FA0 030100ea
.loc_02245FA4:
	b        .loc_02246B90            ; 02245FA4 f90200ea
.loc_02245FA8:
	add      r1, r1, #0x100           ; 02245FA8 011c81e2
	mov      r0, sl                   ; 02245FAC 0a00a0e1
	strh     r0, [r1, #0xa8]          ; 02245FB0 b80ac1e1
	ldr      r0, [r4]                 ; 02245FB4 000094e5
	mov      fp, #1                   ; 02245FB8 01b0a0e3
	add      r0, r0, #0xb00           ; 02245FBC 0b0c80e2
	ldrsh    sl, [r0, #0xf2]          ; 02245FC0 f2afd0e1
	ldr      r4, [pc, #0xd58]         ; 02245FC4 584d9fe5
	mov      sb, #0                   ; 02245FC8 0090a0e3
	cmp      sl, #9                   ; 02245FCC 09005ae3
	movgt    sl, #9                   ; 02245FD0 09a0a0c3
	cmp      sl, #0                   ; 02245FD4 00005ae3
	ble      .loc_0224606C            ; 02245FD8 230000da
	mov      r8, #0x140               ; 02245FDC 058da0e3
	add      r7, sp, #0x20            ; 02245FE0 20708de2
	mov      r6, #0xe                 ; 02245FE4 0e60a0e3
.loc_02245FE8:
	str      r8, [sp]                 ; 02245FE8 00808de5
	mov      r0, r7                   ; 02245FEC 0700a0e1
	mov      r1, r6                   ; 02245FF0 0610a0e1
	mov      r2, fp                   ; 02245FF4 0b20a0e1
	mov      r3, r5                   ; 02245FF8 0530a0e1
	str      r8, [sp, #4]             ; 02245FFC 04808de5
	bl       Sub_020CA7AC             ; 02246000 e911faeb
	stm      sp, {r5, r7}             ; 02246004 a0008de8
	ldr      r0, [r4]                 ; 02246008 000094e5
	ldr      r1, [pc, #0xd14]         ; 0224600C 141d9fe5
	add      r0, r0, #0xbc0           ; 02246010 2f0d80e2
	add      r0, r0, sb, lsl #2       ; 02246014 090180e0
	mov      r2, r5                   ; 02246018 0520a0e1
	mov      r3, #9                   ; 0224601C 0930a0e3
	bl       Sub_020CA7D4             ; 02246020 eb11faeb
	ldr      r1, [r4]                 ; 02246024 001094e5
	add      r0, r1, #0xb00           ; 02246028 0b0c81e2
	ldrsh    r0, [r0, #0xf8]          ; 0224602C f80fd0e1
	add      r0, sb, r0               ; 02246030 000089e0
	add      r0, r1, r0, lsl #2       ; 02246034 000181e0
	add      r0, r0, #0xf00           ; 02246038 0f0c80e2
	ldrsh    r0, [r0, #0x38]          ; 0224603C f803d0e1
	bl       ItemGetBattleClass       ; 02246040 94e3ffeb
	lsl      r1, r0, #1               ; 02246044 8010a0e1
	ldr      r0, [r4]                 ; 02246048 000094e5
	add      r0, r0, #0xbc0           ; 0224604C 2f0d80e2
	add      r0, r0, sb, lsl #2       ; 02246050 090180e0
	bl       Sub_020CA930             ; 02246054 3512faeb
	add      r0, sb, #1               ; 02246058 010089e2
	lsl      r0, r0, #0x10            ; 0224605C 0008a0e1
	cmp      sl, r0, asr #16          ; 02246060 40085ae1
	asr      sb, r0, #0x10            ; 02246064 4098a0e1
	bgt      .loc_02245FE8            ; 02246068 deffffca
.loc_0224606C:
	mov      sl, #0x80                ; 0224606C 80a0a0e3
	add      sb, sp, #0x20            ; 02246070 20908de2
	mov      fp, #0xe                 ; 02246074 0eb0a0e3
	mov      r8, #1                   ; 02246078 0180a0e3
	mov      r7, #0                   ; 0224607C 0070a0e3
	str      sl, [sp]                 ; 02246080 00a08de5
	mov      r4, #0x10                ; 02246084 1040a0e3
	mov      r0, sb                   ; 02246088 0900a0e1
	mov      r1, fp                   ; 0224608C 0b10a0e1
	mov      r2, r8                   ; 02246090 0820a0e1
	mov      r3, r7                   ; 02246094 0730a0e1
	str      r4, [sp, #4]             ; 02246098 04408de5
	bl       Sub_020CA7AC             ; 0224609C c211faeb
	ldr      r6, [pc, #0xc84]         ; 022460A0 846c9fe5
	mov      r5, #9                   ; 022460A4 0950a0e3
	ldr      r4, [pc, #0xc74]         ; 022460A8 744c9fe5
	stm      sp, {r7, sb}             ; 022460AC 80028de8
	ldr      r0, [r4]                 ; 022460B0 000094e5
	mov      r1, r6                   ; 022460B4 0610a0e1
	add      r0, r0, #0x3e4           ; 022460B8 f90f80e2
	add      r0, r0, #0x800           ; 022460BC 020b80e2
	mov      r2, r7                   ; 022460C0 0720a0e1
	mov      r3, r5                   ; 022460C4 0530a0e1
	bl       Sub_020CA7D4             ; 022460C8 c111faeb
	str      sl, [sp]                 ; 022460CC 00a08de5
	mov      r0, #0xa0                ; 022460D0 a000a0e3
	str      r0, [sp, #4]             ; 022460D4 04008de5
	mov      r0, sb                   ; 022460D8 0900a0e1
	mov      r1, fp                   ; 022460DC 0b10a0e1
	mov      r2, r8                   ; 022460E0 0820a0e1
	mov      r3, r7                   ; 022460E4 0730a0e1
	bl       Sub_020CA7AC             ; 022460E8 af11faeb
	stm      sp, {r7, sb}             ; 022460EC 80028de8
	ldr      r0, [r4]                 ; 022460F0 000094e5
	mov      r3, r5                   ; 022460F4 0530a0e1
	add      r0, r0, #0x3e8           ; 022460F8 fa0f80e2
	add      r1, r6, #1               ; 022460FC 011086e2
	add      r0, r0, #0x800           ; 02246100 020b80e2
	mov      r2, r7                   ; 02246104 0720a0e1
	bl       Sub_020CA7D4             ; 02246108 b111faeb
	ldr      r0, [r4]                 ; 0224610C 000094e5
	mov      r1, r7                   ; 02246110 0710a0e1
	add      r0, r0, #0x3e4           ; 02246114 f90f80e2
	add      r0, r0, #0x800           ; 02246118 020b80e2
	bl       UiObjSetFlag2            ; 0224611C 1012faeb
	ldr      r0, [r4]                 ; 02246120 000094e5
	mov      r1, r7                   ; 02246124 0710a0e1
	add      r0, r0, #0x3e8           ; 02246128 fa0f80e2
	add      r0, r0, #0x800           ; 0224612C 020b80e2
	bl       UiObjSetFlag2            ; 02246130 0b12faeb
	ldr      r0, [r4]                 ; 02246134 000094e5
	mov      r1, r8                   ; 02246138 0810a0e1
	add      r0, r0, #0x3e4           ; 0224613C f90f80e2
	add      r0, r0, #0x800           ; 02246140 020b80e2
	bl       Sub_020CA930             ; 02246144 f911faeb
	ldr      r0, [r4]                 ; 02246148 000094e5
	mov      r1, r8                   ; 0224614C 0810a0e1
	add      r0, r0, #0x3e8           ; 02246150 fa0f80e2
	add      r0, r0, #0x800           ; 02246154 020b80e2
	bl       Sub_020CA930             ; 02246158 f411faeb
	mov      r0, #0x140               ; 0224615C 050da0e3
	str      r0, [sp]                 ; 02246160 00008de5
	str      r0, [sp, #4]             ; 02246164 04008de5
	mov      r1, fp                   ; 02246168 0b10a0e1
	mov      r0, sb                   ; 0224616C 0900a0e1
	mov      r2, r8                   ; 02246170 0820a0e1
	mov      r3, r7                   ; 02246174 0730a0e1
	bl       Sub_020CA7AC             ; 02246178 8b11faeb
	stm      sp, {r7, sb}             ; 0224617C 80028de8
	ldr      r0, [r4]                 ; 02246180 000094e5
	add      r1, r6, #0x1c            ; 02246184 1c1086e2
	add      r0, r0, #0x3ec           ; 02246188 fb0f80e2
	mov      r2, r7                   ; 0224618C 0720a0e1
	add      r0, r0, #0x800           ; 02246190 020b80e2
	mov      r3, #0xa                 ; 02246194 0a30a0e3
	bl       Sub_020CA7D4             ; 02246198 8d11faeb
	ldr      r2, [r4]                 ; 0224619C 002094e5
	add      r5, sp, #0x44            ; 022461A0 44508de2
	strb     r8, [r2, #0xbbc]         ; 022461A4 bc8bc2e5
	mov      r1, r7                   ; 022461A8 0710a0e1
	mov      r0, r5                   ; 022461AC 0500a0e1
	mov      r2, #0x30                ; 022461B0 3020a0e3
	bl       MiCpuFill8               ; 022461B4 7307f7eb
	ldr      r0, [r4]                 ; 022461B8 000094e5
	mov      r6, #3                   ; 022461BC 0360a0e3
	mov      r3, #0x20                ; 022461C0 2030a0e3
	mov      r2, #0x18                ; 022461C4 1820a0e3
	mov      r1, r5                   ; 022461C8 0510a0e1
	add      r0, r0, #0xb20           ; 022461CC b20e80e2
	str      r7, [sp, #0x44]          ; 022461D0 44708de5
	str      r7, [sp, #0x48]          ; 022461D4 48708de5
	str      r7, [sp, #0x4c]          ; 022461D8 4c708de5
	str      r8, [sp, #0x50]          ; 022461DC 50808de5
	str      r7, [sp, #0x54]          ; 022461E0 54708de5
	str      r6, [sp, #0x58]          ; 022461E4 58608de5
	str      r7, [sp, #0x5c]          ; 022461E8 5c708de5
	str      r8, [sp, #0x60]          ; 022461EC 60808de5
	strh     r3, [sp, #0x64]          ; 022461F0 b436cde1
	strh     r2, [sp, #0x66]          ; 022461F4 b626cde1
	strh     r7, [sp, #0x68]          ; 022461F8 b876cde1
	strh     r7, [sp, #0x6a]          ; 022461FC ba76cde1
	strh     r7, [sp, #0x6c]          ; 02246200 bc76cde1
	bl       Thunk_02088E5C           ; 02246204 140bf9eb
	ldr      r0, [r4]                 ; 02246208 000094e5
	mov      r2, #0x100               ; 0224620C 012ca0e3
	add      r0, r0, #0xb00           ; 02246210 0b0c80e2
	strh     r7, [r0, #0xf6]          ; 02246214 b67fc0e1
	ldr      r0, [r4]                 ; 02246218 000094e5
	rsb      r1, r2, #0xff            ; 0224621C ff1062e2
	add      r0, r0, #0xb00           ; 02246220 0b0c80e2
	ldrsh    r3, [r0, #0xf0]          ; 02246224 f03fd0e1
	add      r3, r3, #1               ; 02246228 013083e2
	strh     r3, [r0, #0xf0]          ; 0224622C b03fc0e1
	ldr      r0, [r4]                 ; 02246230 000094e5
	add      r0, r0, #0xb00           ; 02246234 0b0c80e2
	strh     r2, [r0, #0xf4]          ; 02246238 b42fc0e1
	ldr      r0, [r4]                 ; 0224623C 000094e5
	add      r0, r0, #0xb00           ; 02246240 0b0c80e2
	strh     r1, [r0, #0xfa]          ; 02246244 ba1fc0e1
	bl       Sub_02245DBC             ; 02246248 dbfeffeb
	ldr      r1, [r4]                 ; 0224624C 001094e5
	mov      r0, r7                   ; 02246250 0700a0e1
	add      r1, r1, #0xb00           ; 02246254 0b1c81e2
	ldrsh    r2, [r1, #0xf4]          ; 02246258 f42fd1e1
	mov      r1, r7                   ; 0224625C 0710a0e1
	mov      r3, r7                   ; 02246260 0730a0e1
	rsb      r2, r2, #0               ; 02246264 002062e2
	bl       BgSetScroll              ; 02246268 38e6f8eb
	add      sp, sp, #0x74            ; 0224626C 74d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246270 f08fbde8
.loc_02246274:
	ldrsh    r0, [r2, #0xf4]          ; 02246274 f40fd2e1
	ldr      r4, [pc, #0xaa4]         ; 02246278 a44a9fe5
	cmp      r0, #0                   ; 0224627C 000050e3
	subne    r0, r0, #0x10            ; 02246280 10004012
	strhne   r0, [r2, #0xf4]          ; 02246284 b40fc211
	ldr      r1, [r4]                 ; 02246288 001094e5
	mov      r0, #0                   ; 0224628C 0000a0e3
	add      r1, r1, #0xb00           ; 02246290 0b1c81e2
	ldrsh    r2, [r1, #0xf4]          ; 02246294 f42fd1e1
	mov      r1, r0                   ; 02246298 0010a0e1
	mov      r3, r0                   ; 0224629C 0030a0e1
	rsb      r2, r2, #0               ; 022462A0 002062e2
	bl       BgSetScroll              ; 022462A4 29e6f8eb
	ldr      r0, [r4]                 ; 022462A8 000094e5
	mov      r6, #0                   ; 022462AC 0060a0e3
	add      r0, r0, #0xb00           ; 022462B0 0b0c80e2
	ldrsh    r5, [r0, #0xf2]          ; 022462B4 f25fd0e1
	cmp      r5, #9                   ; 022462B8 090055e3
	movgt    r5, #9                   ; 022462BC 0950a0c3
	cmp      r5, #0                   ; 022462C0 000055e3
	ble      .loc_02246300            ; 022462C4 0d0000da
.loc_022462C8:
	ldr      r3, [r4]                 ; 022462C8 003094e5
	lsl      r2, r6, #4               ; 022462CC 0622a0e1
	add      r0, r3, #0xb00           ; 022462D0 0b0c83e2
	ldrsh    r1, [r0, #0xf4]          ; 022462D4 f41fd0e1
	add      r0, r3, #0xbc0           ; 022462D8 2f0d83e2
	add      r0, r0, r6, lsl #2       ; 022462DC 060180e0
	add      r1, r1, #0x80            ; 022462E0 801081e2
	add      r2, r2, #0x18            ; 022462E4 182082e2
	bl       Sub_020CA8EC             ; 022462E8 7f11faeb
	add      r0, r6, #1               ; 022462EC 010086e2
	lsl      r0, r0, #0x10            ; 022462F0 0008a0e1
	cmp      r5, r0, asr #16          ; 022462F4 400855e1
	asr      r6, r0, #0x10            ; 022462F8 4068a0e1
	bgt      .loc_022462C8            ; 022462FC f1ffffca
.loc_02246300:
	ldr      r3, [r4]                 ; 02246300 003094e5
	mov      r2, #0x10                ; 02246304 1020a0e3
	add      r0, r3, #0xb00           ; 02246308 0b0c83e2
	ldrsh    r1, [r0, #0xf4]          ; 0224630C f41fd0e1
	add      r0, r3, #0x3e4           ; 02246310 f90f83e2
	add      r0, r0, #0x800           ; 02246314 020b80e2
	add      r1, r1, #0x80            ; 02246318 801081e2
	bl       Sub_020CA8EC             ; 0224631C 7211faeb
	ldr      r3, [r4]                 ; 02246320 003094e5
	mov      r2, #0xa0                ; 02246324 a020a0e3
	add      r0, r3, #0xb00           ; 02246328 0b0c83e2
	ldrsh    r1, [r0, #0xf4]          ; 0224632C f41fd0e1
	add      r0, r3, #0x3e8           ; 02246330 fa0f83e2
	add      r0, r0, #0x800           ; 02246334 020b80e2
	add      r1, r1, #0x80            ; 02246338 801081e2
	bl       Sub_020CA8EC             ; 0224633C 6a11faeb
	ldr      r3, [r4]                 ; 02246340 003094e5
	mov      r2, #0xa8                ; 02246344 a820a0e3
	add      r0, r3, #0xb00           ; 02246348 0b0c83e2
	ldrsh    r1, [r0, #0xf4]          ; 0224634C f41fd0e1
	add      r0, r3, #0x3ec           ; 02246350 fb0f83e2
	add      r0, r0, #0x800           ; 02246354 020b80e2
	add      r1, r1, #0xc0            ; 02246358 c01081e2
	bl       Sub_020CA8EC             ; 0224635C 6211faeb
	ldr      r0, [r4]                 ; 02246360 000094e5
	add      r0, r0, #0xb00           ; 02246364 0b0c80e2
	ldrsh    r1, [r0, #0xf4]          ; 02246368 f41fd0e1
	cmp      r1, #0                   ; 0224636C 000051e3
	addne    sp, sp, #0x74            ; 02246370 74d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246374 f08fbd18
	ldrsh    r1, [r0, #0xf0]          ; 02246378 f01fd0e1
	add      r1, r1, #1               ; 0224637C 011081e2
	strh     r1, [r0, #0xf0]          ; 02246380 b01fc0e1
	ldr      r2, [r4]                 ; 02246384 002094e5
	add      r0, r2, #0xb00           ; 02246388 0b0c82e2
	ldrsh    r1, [r0, #0xf6]          ; 0224638C f61fd0e1
	ldrsh    r0, [r0, #0xf8]          ; 02246390 f80fd0e1
	add      r0, r1, r0               ; 02246394 000081e0
	add      r0, r2, r0, lsl #2       ; 02246398 000182e0
	add      r0, r0, #0xf00           ; 0224639C 0f0c80e2
	ldrsh    r0, [r0, #0x38]          ; 022463A0 f803d0e1
	bl       ItemGetDescription       ; 022463A4 89e2ffeb
	bl       Sub_0223BE18             ; 022463A8 9ad6ffeb
	add      sp, sp, #0x74            ; 022463AC 74d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022463B0 f08fbde8
.loc_022463B4:
	ldrsh    r8, [r2, #0xf2]          ; 022463B4 f28fd2e1
	ldr      r4, [pc, #0x964]         ; 022463B8 64499fe5
	cmp      r8, #9                   ; 022463BC 090058e3
	ble      .loc_02246428            ; 022463C0 180000da
	ldrsh    r0, [r2, #0xf8]          ; 022463C4 f80fd2e1
	mov      r8, #9                   ; 022463C8 0980a0e3
	cmp      r0, #0                   ; 022463CC 000050e3
	add      r0, r1, #0x3e4           ; 022463D0 f90f81e2
	beq      .loc_022463E4            ; 022463D4 0200000a
	add      r0, r0, #0x800           ; 022463D8 020b80e2
	mov      r1, #1                   ; 022463DC 0110a0e3
	b        .loc_022463EC            ; 022463E0 010000ea
.loc_022463E4:
	mov      r1, sl                   ; 022463E4 0a10a0e1
	add      r0, r0, #0x800           ; 022463E8 020b80e2
.loc_022463EC:
	bl       UiObjSetFlag2            ; 022463EC 5c11faeb
	ldr      r2, [r4]                 ; 022463F0 002094e5
	add      r0, r2, #0xb00           ; 022463F4 0b0c82e2
	ldrsh    r1, [r0, #0xf8]          ; 022463F8 f81fd0e1
	ldrsh    r0, [r0, #0xf2]          ; 022463FC f20fd0e1
	add      r1, r1, #8               ; 02246400 081081e2
	sub      r0, r0, #1               ; 02246404 010040e2
	cmp      r1, r0                   ; 02246408 000051e1
	add      r0, r2, #0x3e8           ; 0224640C fa0f82e2
	add      r0, r0, #0x800           ; 02246410 020b80e2
	bne      .loc_02246420            ; 02246414 0100001a
	mov      r1, #0                   ; 02246418 0010a0e3
	b        .loc_02246424            ; 0224641C 000000ea
.loc_02246420:
	mov      r1, #1                   ; 02246420 0110a0e3
.loc_02246424:
	bl       UiObjSetFlag2            ; 02246424 4e11faeb
.loc_02246428:
	mov      r0, #0                   ; 02246428 0000a0e3
	str      r0, [sp, #0xc]           ; 0224642C 0c008de5
	str      r0, [sp, #0x10]          ; 02246430 10008de5
	ldr      sb, [sp, #0xc]           ; 02246434 0c909de5
	cmp      r8, #0                   ; 02246438 000058e3
	ble      .loc_02246508            ; 0224643C 310000da
	mvn      fp, #0                   ; 02246440 00b0e0e3
.loc_02246444:
	lsl      r0, sb, #4               ; 02246444 0902a0e1
	add      r7, r0, #0x18            ; 02246448 187080e2
	lsl      r1, r7, #0x10            ; 0224644C 0718a0e1
	str      r5, [sp]                 ; 02246450 00508de5
	mov      r0, #0x80                ; 02246454 8000a0e3
	asr      r1, r1, #0x10            ; 02246458 4118a0e1
	mov      r2, #0x90                ; 0224645C 9020a0e3
	mov      r3, #0x10                ; 02246460 1030a0e3
	str      r5, [sp, #4]             ; 02246464 04508de5
	bl       Sub_0223F3A4             ; 02246468 cde3ffeb
	cmp      r0, #0                   ; 0224646C 000050e3
	beq      .loc_02246494            ; 02246470 0700000a
	ldr      r0, [r4]                 ; 02246474 000094e5
	add      r0, r0, #0xb00           ; 02246478 0b0c80e2
	ldrsh    r1, [r0, #0xf6]          ; 0224647C f61fd0e1
	cmp      r1, sb                   ; 02246480 090051e1
	ldrsheq  r0, [r0, #0xfa]          ; 02246484 fa0fd001
	cmpeq    r0, fp                   ; 02246488 0b005001
	moveq    r0, #1                   ; 0224648C 0100a003
	streq    r0, [sp, #0x10]          ; 02246490 10008d05
.loc_02246494:
	lsl      r0, r7, #0x10            ; 02246494 0708a0e1
	asr      r1, r0, #0x10            ; 02246498 4018a0e1
	str      r5, [sp]                 ; 0224649C 00508de5
	mov      r0, #2                   ; 022464A0 0200a0e3
	str      r0, [sp, #4]             ; 022464A4 04008de5
	mov      r0, #0x80                ; 022464A8 8000a0e3
	mov      r2, #0x90                ; 022464AC 9020a0e3
	mov      r3, #0x10                ; 022464B0 1030a0e3
	bl       Sub_0223F3A4             ; 022464B4 bae3ffeb
	cmp      r0, #0                   ; 022464B8 000050e3
	ldrne    r0, [r4]                 ; 022464BC 00009415
	addne    r0, r0, #0xb00           ; 022464C0 0b0c8012
	ldrshne  r1, [r0, #0xf6]          ; 022464C4 f61fd011
	cmpne    r1, sb                   ; 022464C8 09005111
	beq      .loc_022464F4            ; 022464CC 0800000a
	strh     sb, [r0, #0xf6]          ; 022464D0 b69fc0e1
	mov      r0, r5                   ; 022464D4 0500a0e1
	bl       SoundEffectPlay          ; 022464D8 3d17f9eb
	add      r0, r6, #1               ; 022464DC 010086e2
	lsl      r0, r0, #0x10            ; 022464E0 0008a0e1
	asr      r6, r0, #0x10            ; 022464E4 4068a0e1
	ldr      r0, [r4]                 ; 022464E8 000094e5
	add      r0, r0, #0xb00           ; 022464EC 0b0c80e2
	strh     sb, [r0, #0xfa]          ; 022464F0 ba9fc0e1
.loc_022464F4:
	add      r0, sb, #1               ; 022464F4 010089e2
	lsl      r0, r0, #0x10            ; 022464F8 0008a0e1
	cmp      r8, r0, asr #16          ; 022464FC 400858e1
	asr      sb, r0, #0x10            ; 02246500 4098a0e1
	bgt      .loc_02246444            ; 02246504 ceffffca
.loc_02246508:
	ldr      r4, [pc, #0x814]         ; 02246508 14489fe5
	mov      r7, #0                   ; 0224650C 0070a0e3
	ldr      r0, [r4]                 ; 02246510 000094e5
	add      r0, r0, #0xb00           ; 02246514 0b0c80e2
	ldrsh    r0, [r0, #0xfa]          ; 02246518 fa0fd0e1
	cmp      r0, #0                   ; 0224651C 000050e3
	blt      .loc_0224653C            ; 02246520 050000ba
	bl       TouchGetFlag             ; 02246524 8dd3f8eb
	cmp      r0, #0                   ; 02246528 000050e3
	ldreq    r0, [r4]                 ; 0224652C 00009405
	mvneq    r1, #0                   ; 02246530 0010e003
	addeq    r0, r0, #0xb00           ; 02246534 0b0c8002
	strheq   r1, [r0, #0xfa]          ; 02246538 ba1fc001
.loc_0224653C:
	mov      sb, #0x10                ; 0224653C 1090a0e3
	mov      r4, #0x80                ; 02246540 8040a0e3
	mov      r0, r4                   ; 02246544 0400a0e1
	mov      r2, sb                   ; 02246548 0920a0e1
	mov      r3, sb                   ; 0224654C 0930a0e1
	str      r7, [sp]                 ; 02246550 00708de5
	mov      r5, #1                   ; 02246554 0150a0e3
	mov      r1, #8                   ; 02246558 0810a0e3
	str      r5, [sp, #4]             ; 0224655C 04508de5
	bl       Sub_0223F3A4             ; 02246560 8fe3ffeb
	cmp      r0, #0                   ; 02246564 000050e3
	beq      .loc_022465B8            ; 02246568 1200000a
	ldr      r4, [pc, #0x7b0]         ; 0224656C b0479fe5
	ldr      r0, [r4]                 ; 02246570 000094e5
	add      r2, r0, #0xb00           ; 02246574 0b2c80e2
	ldrsh    r0, [r2, #0xf8]          ; 02246578 f80fd2e1
	cmp      r0, #0                   ; 0224657C 000050e3
	beq      .loc_02246634            ; 02246580 2b00000a
	sub      r3, r0, #1               ; 02246584 013040e2
	add      r0, sl, #1               ; 02246588 01008ae2
	lsl      r1, r0, #0x10            ; 0224658C 0018a0e1
	mov      r0, r7                   ; 02246590 0700a0e1
	strh     r3, [r2, #0xf8]          ; 02246594 b83fc2e1
	asr      sl, r1, #0x10            ; 02246598 41a8a0e1
	bl       SoundEffectPlay          ; 0224659C 0c17f9eb
	ldr      r0, [r4]                 ; 022465A0 000094e5
	add      r1, r6, #1               ; 022465A4 011086e2
	add      r0, r0, #0xb00           ; 022465A8 0b0c80e2
	lsl      r1, r1, #0x10            ; 022465AC 0118a0e1
	strh     r7, [r0, #0xf6]          ; 022465B0 b67fc0e1
	b        .loc_02246630            ; 022465B4 1d0000ea
.loc_022465B8:
	str      r7, [sp]                 ; 022465B8 00708de5
	mov      r0, r4                   ; 022465BC 0400a0e1
	mov      r2, sb                   ; 022465C0 0920a0e1
	mov      r3, sb                   ; 022465C4 0930a0e1
	mov      r1, #0xa8                ; 022465C8 a810a0e3
	str      r5, [sp, #4]             ; 022465CC 04508de5
	bl       Sub_0223F3A4             ; 022465D0 73e3ffeb
	cmp      r0, #0                   ; 022465D4 000050e3
	beq      .loc_02246634            ; 022465D8 1500000a
	ldr      r4, [pc, #0x740]         ; 022465DC 40479fe5
	ldr      r0, [r4]                 ; 022465E0 000094e5
	add      r2, r0, #0xb00           ; 022465E4 0b2c80e2
	ldrsh    r0, [r2, #0xf2]          ; 022465E8 f20fd2e1
	ldrsh    r1, [r2, #0xf8]          ; 022465EC f81fd2e1
	sub      r0, r0, r8               ; 022465F0 080040e0
	cmp      r1, r0                   ; 022465F4 000051e1
	bge      .loc_02246634            ; 022465F8 0d0000aa
	add      r3, r1, #1               ; 022465FC 013081e2
	add      r0, sl, #1               ; 02246600 01008ae2
	lsl      r1, r0, #0x10            ; 02246604 0018a0e1
	mov      r0, r7                   ; 02246608 0700a0e1
	strh     r3, [r2, #0xf8]          ; 0224660C b83fc2e1
	asr      sl, r1, #0x10            ; 02246610 41a8a0e1
	bl       SoundEffectPlay          ; 02246614 ee16f9eb
	ldr      r2, [r4]                 ; 02246618 002094e5
	add      r0, r6, #1               ; 0224661C 010086e2
	lsl      r1, r0, #0x10            ; 02246620 0018a0e1
	sub      r3, r8, #1               ; 02246624 013048e2
	add      r0, r2, #0xb00           ; 02246628 0b0c82e2
	strh     r3, [r0, #0xf6]          ; 0224662C b63fc0e1
.loc_02246630:
	asr      r6, r1, #0x10            ; 02246630 4168a0e1
.loc_02246634:
	mov      r0, #1                   ; 02246634 0100a0e3
	str      r0, [sp]                 ; 02246638 00008de5
	mov      r1, #0                   ; 0224663C 0010a0e3
	str      r1, [sp, #4]             ; 02246640 04108de5
	ldr      r0, [pc, #0x6d8]         ; 02246644 d8069fe5
	mov      r1, #0xa8                ; 02246648 a810a0e3
	ldr      r0, [r0]                 ; 0224664C 000090e5
	mov      r2, #0x38                ; 02246650 3820a0e3
	add      r0, r0, #0xb00           ; 02246654 0b0c80e2
	ldrsh    r0, [r0, #0xf4]          ; 02246658 f40fd0e1
	mov      r3, #0x10                ; 0224665C 1030a0e3
	add      r0, r0, #0xc0            ; 02246660 c00080e2
	lsl      r0, r0, #0x10            ; 02246664 0008a0e1
	asr      r0, r0, #0x10            ; 02246668 4008a0e1
	bl       Sub_0223F3A4             ; 0224666C 4ce3ffeb
	cmp      r0, #0                   ; 02246670 000050e3
	ldrne    r0, [sp, #0xc]           ; 02246674 0c009d15
	ldr      r5, [pc, #0x6a4]         ; 02246678 a4569fe5
	addne    r0, r0, #1               ; 0224667C 01008012
	lslne    r0, r0, #0x10            ; 02246680 0008a011
	asrne    r0, r0, #0x10            ; 02246684 4008a011
	strne    r0, [sp, #0xc]           ; 02246688 0c008d15
	bl       Thunk_0207A3E0           ; 0224668C 53cff8eb
	tst      r0, #0x40                ; 02246690 400010e3
	beq      .loc_02246724            ; 02246694 2200000a
	ldr      r0, [r5]                 ; 02246698 000095e5
	add      r3, r6, #1               ; 0224669C 013086e2
	add      r2, r0, #0xb00           ; 022466A0 0b2c80e2
	ldrsh    r1, [r2, #0xf6]          ; 022466A4 f61fd2e1
	lsl      r0, r3, #0x10            ; 022466A8 0308a0e1
	asr      r6, r0, #0x10            ; 022466AC 4068a0e1
	cmp      r1, #0                   ; 022466B0 000051e3
	beq      .loc_022466C8            ; 022466B4 0300000a
	sub      r1, r1, #1               ; 022466B8 011041e2
.loc_022466BC:
	mov      r0, #0                   ; 022466BC 0000a0e3
	strh     r1, [r2, #0xf6]          ; 022466C0 b61fc2e1
.loc_022466C4:
	b        .loc_02246A60            ; 022466C4 e50000ea
.loc_022466C8:
	ldrsh    r1, [r2, #0xf8]          ; 022466C8 f81fd2e1
	cmp      r1, #0                   ; 022466CC 000051e3
	beq      .loc_022466E0            ; 022466D0 0200000a
	add      r0, sl, #1               ; 022466D4 01008ae2
	sub      r3, r1, #1               ; 022466D8 013041e2
	b        .loc_0224677C            ; 022466DC 260000ea
.loc_022466E0:
	bl       PadGetPressed            ; 022466E0 36cff8eb
	tst      r0, #0x40                ; 022466E4 400010e3
	beq      .loc_02246A64            ; 022466E8 dd00000a
	ldr      r0, [r5]                 ; 022466EC 000095e5
	add      r1, sl, #1               ; 022466F0 01108ae2
	sub      r2, r8, #1               ; 022466F4 012048e2
	add      r0, r0, #0xb00           ; 022466F8 0b0c80e2
	strh     r2, [r0, #0xf6]          ; 022466FC b62fc0e1
	ldr      r0, [r5]                 ; 02246700 000095e5
	lsl      r2, r1, #0x10            ; 02246704 0128a0e1
	add      r1, r0, #0xb00           ; 02246708 0b1c80e2
	ldrsh    r3, [r1, #0xf2]          ; 0224670C f23fd1e1
	mov      r0, #0                   ; 02246710 0000a0e3
	asr      sl, r2, #0x10            ; 02246714 42a8a0e1
	sub      r2, r3, r8               ; 02246718 082043e0
	strh     r2, [r1, #0xf8]          ; 0224671C b82fc1e1
	b        .loc_022466C4            ; 02246720 e7ffffea
.loc_02246724:
	bl       Thunk_0207A3E0           ; 02246724 2dcff8eb
	tst      r0, #0x80                ; 02246728 800010e3
	beq      .loc_022467C8            ; 0224672C 2500000a
	ldr      r0, [r5]                 ; 02246730 000095e5
	add      r1, r6, #1               ; 02246734 011086e2
	add      r2, r0, #0xb00           ; 02246738 0b2c80e2
	ldrsh    r3, [r2, #0xf6]          ; 0224673C f63fd2e1
	lsl      r0, r1, #0x10            ; 02246740 0108a0e1
	sub      r1, r8, #1               ; 02246744 011048e2
	cmp      r3, r1                   ; 02246748 010053e1
	asr      r6, r0, #0x10            ; 0224674C 4068a0e1
	bge      .loc_0224675C            ; 02246750 010000aa
	add      r1, r3, #1               ; 02246754 011083e2
	b        .loc_022466BC            ; 02246758 d7ffffea
.loc_0224675C:
	ldrsh    r1, [r2, #0xf8]          ; 0224675C f81fd2e1
	ldrsh    r0, [r2, #0xf2]          ; 02246760 f20fd2e1
	add      r3, r1, r3               ; 02246764 033081e0
	sub      r0, r0, #1               ; 02246768 010040e2
	cmp      r3, r0                   ; 0224676C 000053e1
	bge      .loc_02246790            ; 02246770 060000aa
	add      r0, sl, #1               ; 02246774 01008ae2
	add      r3, r1, #1               ; 02246778 013081e2
.loc_0224677C:
	lsl      r1, r0, #0x10            ; 0224677C 0018a0e1
	mov      r0, #0                   ; 02246780 0000a0e3
	strh     r3, [r2, #0xf8]          ; 02246784 b83fc2e1
	asr      sl, r1, #0x10            ; 02246788 41a8a0e1
	b        .loc_022466C4            ; 0224678C ccffffea
.loc_02246790:
	bl       PadGetPressed            ; 02246790 0acff8eb
	tst      r0, #0x80                ; 02246794 800010e3
	beq      .loc_02246A64            ; 02246798 b100000a
	ldr      r0, [r5]                 ; 0224679C 000095e5
	add      r2, sl, #1               ; 022467A0 01208ae2
	add      r1, r0, #0xb00           ; 022467A4 0b1c80e2
	mov      r0, #0                   ; 022467A8 0000a0e3
	strh     r0, [r1, #0xf6]          ; 022467AC b60fc1e1
	ldr      r1, [r5]                 ; 022467B0 001095e5
	lsl      r2, r2, #0x10            ; 022467B4 0228a0e1
	add      r1, r1, #0xb00           ; 022467B8 0b1c81e2
	strh     r0, [r1, #0xf8]          ; 022467BC b80fc1e1
	asr      sl, r2, #0x10            ; 022467C0 42a8a0e1
	b        .loc_022466C4            ; 022467C4 beffffea
.loc_022467C8:
	bl       PadGetPressed            ; 022467C8 fccef8eb
	tst      r0, #1                   ; 022467CC 010010e3
	bne      .loc_022467E0            ; 022467D0 0200001a
	ldr      r0, [sp, #0x10]          ; 022467D4 10009de5
	cmp      r0, #0                   ; 022467D8 000050e3
	beq      .loc_02246A24            ; 022467DC 9000000a
.loc_022467E0:
	add      r4, sp, #0x18            ; 022467E0 18408de2
	mov      r0, r4                   ; 022467E4 0400a0e1
	bl       BattleListPlayers        ; 022467E8 4d2800eb
	ldr      r2, [r5]                 ; 022467EC 002095e5
	mov      r5, #0                   ; 022467F0 0050a0e3
	add      r0, r2, #0xb00           ; 022467F4 0b0c82e2
	ldrsh    r1, [r0, #0xf6]          ; 022467F8 f61fd0e1
	ldrsh    r0, [r0, #0xf8]          ; 022467FC f80fd0e1
	add      r0, r1, r0               ; 02246800 000081e0
	add      r0, r2, r0, lsl #2       ; 02246804 000182e0
	add      r0, r0, #0xf00           ; 02246808 0f0c80e2
	ldrsh    r0, [r0, #0x38]          ; 0224680C f803d0e1
	bl       ItemGetKind              ; 02246810 9be1ffeb
	cmp      r0, #9                   ; 02246814 090050e3
	bhi      .loc_022469F0            ; 02246818 7400008a
	ldr      r2, [pc, #0x50c]         ; 0224681C 0c259fe5
	mov      r1, #0x114               ; 02246820 451fa0e3
	add      pc, pc, r0, lsl #2       ; 02246824 00f18fe0


Sub_02246828::
; Uses multiply instructions
; Contains a loop
; arm at 0x02246828, 0x50C bytes
; calls: Sub_0223BFE0, ItemGetDescription, Sub_0223BE18, Sub_02245DBC, ItemGetBattleClass
; called from 0 known site(s)
	.arm
	mov      r0, r0                   ; 02246828 0000a0e1
.loc_0224682C:
	b        .loc_022469F0            ; 0224682C 6f0000ea
.loc_02246830:
	b        .loc_022469F0            ; 02246830 6e0000ea
.loc_02246834:
	b        .loc_022469F0            ; 02246834 6d0000ea
.loc_02246838:
	b        .loc_022468CC            ; 02246838 230000ea
.loc_0224683C:
	b        .loc_02246890            ; 0224683C 130000ea
.loc_02246840:
	b        .loc_02246908            ; 02246840 300000ea
.loc_02246844:
	b        .loc_02246944            ; 02246844 3e0000ea
.loc_02246848:
	b        .loc_02246980            ; 02246848 4c0000ea
.loc_0224684C:
	b        .loc_022469F0            ; 0224684C 670000ea
.loc_02246850:
	b        .loc_02246854            ; 02246850 ffffffea
.loc_02246854:
	mov      r7, r5                   ; 02246854 0570a0e1
.loc_02246858:
	ldrsb    r3, [r4, r7]             ; 02246858 d73094e1
	cmp      r3, #0                   ; 0224685C 000053e3
	mlage    r0, r3, r1, r2           ; 02246860 932120a0
	ldrbge   r0, [r0, #0x74]          ; 02246864 7400d0a5
	cmpge    r0, #3                   ; 02246868 030050a3
	addeq    r0, r5, #1               ; 0224686C 01008502
	lsleq    r0, r0, #0x10            ; 02246870 0008a001
	asreq    r5, r0, #0x10            ; 02246874 4058a001
	add      r0, r7, #1               ; 02246878 010087e2
	lsl      r0, r0, #0x10            ; 0224687C 0008a0e1
	asr      r7, r0, #0x10            ; 02246880 4078a0e1
	cmp      r7, #5                   ; 02246884 050057e3
	blt      .loc_02246858            ; 02246888 f2ffffba
	b        .loc_022469FC            ; 0224688C 5a0000ea
.loc_02246890:
	mov      r7, r5                   ; 02246890 0570a0e1
.loc_02246894:
	ldrsb    r3, [r4, r7]             ; 02246894 d73094e1
	cmp      r3, #0                   ; 02246898 000053e3
	mlage    r0, r3, r1, r2           ; 0224689C 932120a0
	ldrbge   r0, [r0, #0x74]          ; 022468A0 7400d0a5
	cmpge    r0, #4                   ; 022468A4 040050a3
	addeq    r0, r5, #1               ; 022468A8 01008502
	lsleq    r0, r0, #0x10            ; 022468AC 0008a001
	asreq    r5, r0, #0x10            ; 022468B0 4058a001
	add      r0, r7, #1               ; 022468B4 010087e2
	lsl      r0, r0, #0x10            ; 022468B8 0008a0e1
	asr      r7, r0, #0x10            ; 022468BC 4078a0e1
	cmp      r7, #5                   ; 022468C0 050057e3
	blt      .loc_02246894            ; 022468C4 f2ffffba
	b        .loc_022469FC            ; 022468C8 4b0000ea
.loc_022468CC:
	mov      r7, r5                   ; 022468CC 0570a0e1
.loc_022468D0:
	ldrsb    r3, [r4, r7]             ; 022468D0 d73094e1
	cmp      r3, #0                   ; 022468D4 000053e3
	mlage    r0, r3, r1, r2           ; 022468D8 932120a0
	ldrbge   r0, [r0, #0x74]          ; 022468DC 7400d0a5
	cmpge    r0, #2                   ; 022468E0 020050a3
	addeq    r0, r5, #1               ; 022468E4 01008502
	lsleq    r0, r0, #0x10            ; 022468E8 0008a001
	asreq    r5, r0, #0x10            ; 022468EC 4058a001
	add      r0, r7, #1               ; 022468F0 010087e2
	lsl      r0, r0, #0x10            ; 022468F4 0008a0e1
	asr      r7, r0, #0x10            ; 022468F8 4078a0e1
	cmp      r7, #5                   ; 022468FC 050057e3
	blt      .loc_022468D0            ; 02246900 f2ffffba
	b        .loc_022469FC            ; 02246904 3c0000ea
.loc_02246908:
	mov      r7, r5                   ; 02246908 0570a0e1
.loc_0224690C:
	ldrsb    r3, [r4, r7]             ; 0224690C d73094e1
	cmp      r3, #0                   ; 02246910 000053e3
	mlage    r0, r3, r1, r2           ; 02246914 932120a0
	ldrbge   r0, [r0, #0x74]          ; 02246918 7400d0a5
	cmpge    r0, #1                   ; 0224691C 010050a3
	addeq    r0, r5, #1               ; 02246920 01008502
	lsleq    r0, r0, #0x10            ; 02246924 0008a001
	asreq    r5, r0, #0x10            ; 02246928 4058a001
	add      r0, r7, #1               ; 0224692C 010087e2
	lsl      r0, r0, #0x10            ; 02246930 0008a0e1
	asr      r7, r0, #0x10            ; 02246934 4078a0e1
	cmp      r7, #5                   ; 02246938 050057e3
	blt      .loc_0224690C            ; 0224693C f2ffffba
	b        .loc_022469FC            ; 02246940 2d0000ea
.loc_02246944:
	mov      r7, r5                   ; 02246944 0570a0e1
.loc_02246948:
	ldrsb    r3, [r4, r7]             ; 02246948 d73094e1
	cmp      r3, #0                   ; 0224694C 000053e3
	mlage    r0, r3, r1, r2           ; 02246950 932120a0
	ldrbge   r0, [r0, #0x74]          ; 02246954 7400d0a5
	cmpge    r0, #5                   ; 02246958 050050a3
	addeq    r0, r5, #1               ; 0224695C 01008502
	lsleq    r0, r0, #0x10            ; 02246960 0008a001
	asreq    r5, r0, #0x10            ; 02246964 4058a001
	add      r0, r7, #1               ; 02246968 010087e2
	lsl      r0, r0, #0x10            ; 0224696C 0008a0e1
	asr      r7, r0, #0x10            ; 02246970 4078a0e1
	cmp      r7, #5                   ; 02246974 050057e3
	blt      .loc_02246948            ; 02246978 f2ffffba
	b        .loc_022469FC            ; 0224697C 1e0000ea
.loc_02246980:
	mov      r3, r5                   ; 02246980 0530a0e1
.loc_02246984:
	ldrsb    r7, [r4, r3]             ; 02246984 d37094e1
	cmp      r7, #0                   ; 02246988 000057e3
	blt      .loc_022469D8            ; 0224698C 110000ba
	mla      r0, r7, r1, r2           ; 02246990 972120e0
	ldrb     r0, [r0, #0x74]          ; 02246994 7400d0e5
	cmp      r0, #4                   ; 02246998 040050e3
	addeq    r5, r5, #1               ; 0224699C 01508502
	lsleq    r5, r5, #0x10            ; 022469A0 0558a001
	asreq    r5, r5, #0x10            ; 022469A4 4558a001
	cmp      r0, #2                   ; 022469A8 020050e3
	addeq    r5, r5, #1               ; 022469AC 01508502
	lsleq    r5, r5, #0x10            ; 022469B0 0558a001
	asreq    r5, r5, #0x10            ; 022469B4 4558a001
	cmp      r0, #1                   ; 022469B8 010050e3
	addeq    r5, r5, #1               ; 022469BC 01508502
	lsleq    r5, r5, #0x10            ; 022469C0 0558a001
	asreq    r5, r5, #0x10            ; 022469C4 4558a001
	cmp      r0, #5                   ; 022469C8 050050e3
	addeq    r0, r5, #1               ; 022469CC 01008502
	lsleq    r0, r0, #0x10            ; 022469D0 0008a001
	asreq    r5, r0, #0x10            ; 022469D4 4058a001
.loc_022469D8:
	add      r0, r3, #1               ; 022469D8 010083e2
	lsl      r0, r0, #0x10            ; 022469DC 0008a0e1
	asr      r3, r0, #0x10            ; 022469E0 4038a0e1
	cmp      r3, #5                   ; 022469E4 050053e3
	blt      .loc_02246984            ; 022469E8 e5ffffba
	b        .loc_022469FC            ; 022469EC 020000ea
.loc_022469F0:
	add      r0, r5, #1               ; 022469F0 010085e2
	lsl      r0, r0, #0x10            ; 022469F4 0008a0e1
	asr      r5, r0, #0x10            ; 022469F8 4058a0e1
.loc_022469FC:
	cmp      r5, #0                   ; 022469FC 000055e3
	beq      .loc_02246A1C            ; 02246A00 0500000a
	ldr      r0, [sp, #0x14]          ; 02246A04 14009de5
	add      r0, r0, #1               ; 02246A08 010080e2
	lsl      r1, r0, #0x10            ; 02246A0C 0018a0e1
	mov      r0, #1                   ; 02246A10 0100a0e3
	asr      r1, r1, #0x10            ; 02246A14 4118a0e1
	b        .loc_02246A5C            ; 02246A18 0f0000ea
.loc_02246A1C:
	mov      r0, #3                   ; 02246A1C 0300a0e3
	b        .loc_022466C4            ; 02246A20 27ffffea
.loc_02246A24:
	bl       PadGetPressed            ; 02246A24 65cef8eb
	tst      r0, #2                   ; 02246A28 020010e3
	ldreq    r0, [sp, #0xc]           ; 02246A2C 0c009d05
	cmpeq    r0, #0                   ; 02246A30 00005003
	beq      .loc_02246A64            ; 02246A34 0a00000a
	ldr      r0, [sp, #0x14]          ; 02246A38 14009de5
	ldr      r1, [r5]                 ; 02246A3C 001095e5
	add      r0, r0, #1               ; 02246A40 010080e2
	lsl      r2, r0, #0x10            ; 02246A44 0028a0e1
	add      r1, r1, #0xb00           ; 02246A48 0b1c81e2
	mvn      r3, #0                   ; 02246A4C 0030e0e3
	strh     r3, [r1, #0xf6]          ; 02246A50 b63fc1e1
	mov      r0, #2                   ; 02246A54 0200a0e3
	asr      r1, r2, #0x10            ; 02246A58 4218a0e1
.loc_02246A5C:
	str      r1, [sp, #0x14]          ; 02246A5C 14108de5
.loc_02246A60:
	bl       SoundEffectPlay          ; 02246A60 db15f9eb
.loc_02246A64:
	ldr      r0, [sp, #0x14]          ; 02246A64 14009de5
	ldr      r4, [pc, #0x2b4]         ; 02246A68 b4429fe5
	cmp      r0, #0                   ; 02246A6C 000050e3
	beq      .loc_02246A8C            ; 02246A70 0500000a
	ldr      r0, [r4]                 ; 02246A74 000094e5
	add      r0, r0, #0xb00           ; 02246A78 0b0c80e2
	ldrsh    r1, [r0, #0xf0]          ; 02246A7C f01fd0e1
	add      r1, r1, #1               ; 02246A80 011081e2
	strh     r1, [r0, #0xf0]          ; 02246A84 b01fc0e1
	bl       Sub_0223BFE0             ; 02246A88 54d5ffeb
.loc_02246A8C:
	cmp      r6, #0                   ; 02246A8C 000056e3
	beq      .loc_02246ABC            ; 02246A90 0900000a
	ldr      r2, [r4]                 ; 02246A94 002094e5
	add      r0, r2, #0xb00           ; 02246A98 0b0c82e2
	ldrsh    r1, [r0, #0xf6]          ; 02246A9C f61fd0e1
	ldrsh    r0, [r0, #0xf8]          ; 02246AA0 f80fd0e1
	add      r0, r1, r0               ; 02246AA4 000081e0
	add      r0, r2, r0, lsl #2       ; 02246AA8 000182e0
	add      r0, r0, #0xf00           ; 02246AAC 0f0c80e2
	ldrsh    r0, [r0, #0x38]          ; 02246AB0 f803d0e1
	bl       ItemGetDescription       ; 02246AB4 c5e0ffeb
	bl       Sub_0223BE18             ; 02246AB8 d6d4ffeb
.loc_02246ABC:
	cmp      sl, #0                   ; 02246ABC 00005ae3
	beq      .loc_02246AC8            ; 02246AC0 0000000a
	bl       Sub_02245DBC             ; 02246AC4 bcfcffeb
.loc_02246AC8:
	cmp      r8, #0                   ; 02246AC8 000058e3
	mov      r7, #0                   ; 02246ACC 0070a0e3
	addle    sp, sp, #0x74            ; 02246AD0 74d08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246AD4 f08fbdd8
	mov      r5, #0xe                 ; 02246AD8 0e50a0e3
	mov      r6, #0xd                 ; 02246ADC 0d60a0e3
	mvn      sb, #0                   ; 02246AE0 0090e0e3
.loc_02246AE4:
	ldr      r1, [r4]                 ; 02246AE4 001094e5
	add      r0, r1, #0xb00           ; 02246AE8 0b0c81e2
	ldrsh    r0, [r0, #0xf8]          ; 02246AEC f80fd0e1
	add      r0, r7, r0               ; 02246AF0 000087e0
	add      r0, r1, r0, lsl #2       ; 02246AF4 000181e0
	add      r0, r0, #0xf00           ; 02246AF8 0f0c80e2
	ldrsh    r0, [r0, #0x38]          ; 02246AFC f803d0e1
	bl       ItemGetBattleClass       ; 02246B00 e4e0ffeb
	ldr      r1, [r4]                 ; 02246B04 001094e5
	mov      r2, r0                   ; 02246B08 0020a0e1
	add      r0, r1, #0xb00           ; 02246B0C 0b0c81e2
	ldrsh    r0, [r0, #0xf6]          ; 02246B10 f60fd0e1
	cmp      r7, r0                   ; 02246B14 000057e1
	add      r0, r1, #0xbc0           ; 02246B18 2f0d81e2
	bne      .loc_02246B4C            ; 02246B1C 0a00001a
	lsl      r1, r2, #1               ; 02246B20 8210a0e1
	add      r0, r0, r7, lsl #2       ; 02246B24 070180e0
	add      r1, r1, #1               ; 02246B28 011081e2
	bl       Sub_020CA930             ; 02246B2C 7f0ffaeb
	ldr      r0, [r4]                 ; 02246B30 000094e5
	add      r0, r0, r7, lsl #2       ; 02246B34 070180e0
	ldr      r0, [r0, #0xbc0]         ; 02246B38 c00b90e5
	cmp      r0, sb                   ; 02246B3C 090050e1
	beq      .loc_02246B74            ; 02246B40 0b00000a
	mov      r1, r6                   ; 02246B44 0610a0e1
	b        .loc_02246B70            ; 02246B48 080000ea
.loc_02246B4C:
	add      r0, r0, r7, lsl #2       ; 02246B4C 070180e0
	lsl      r1, r2, #1               ; 02246B50 8210a0e1
	bl       Sub_020CA930             ; 02246B54 750ffaeb
	ldr      r0, [r4]                 ; 02246B58 000094e5
	add      r0, r0, r7, lsl #2       ; 02246B5C 070180e0
	ldr      r0, [r0, #0xbc0]         ; 02246B60 c00b90e5
	cmp      r0, sb                   ; 02246B64 090050e1
	beq      .loc_02246B74            ; 02246B68 0100000a
	mov      r1, r5                   ; 02246B6C 0510a0e1
.loc_02246B70:
	bl       Sub_02085004             ; 02246B70 23f9f8eb
.loc_02246B74:
	add      r0, r7, #1               ; 02246B74 010087e2
	lsl      r0, r0, #0x10            ; 02246B78 0008a0e1
	cmp      r8, r0, asr #16          ; 02246B7C 400858e1
	asr      r7, r0, #0x10            ; 02246B80 4078a0e1
	bgt      .loc_02246AE4            ; 02246B84 d6ffffca
	add      sp, sp, #0x74            ; 02246B88 74d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246B8C f08fbde8
.loc_02246B90:
	ldrsh    r3, [r2, #0xf4]          ; 02246B90 f43fd2e1
	mov      r0, sl                   ; 02246B94 0a00a0e1
	mov      r1, sl                   ; 02246B98 0a10a0e1
	add      r3, r3, #0x10            ; 02246B9C 103083e2
	strh     r3, [r2, #0xf4]          ; 02246BA0 b43fc2e1
	ldr      r2, [r4]                 ; 02246BA4 002094e5
	ldr      r3, [sp, #0x14]          ; 02246BA8 14309de5
	add      r2, r2, #0xb00           ; 02246BAC 0b2c82e2
	ldrsh    r2, [r2, #0xf4]          ; 02246BB0 f42fd2e1
	mov      r6, #1                   ; 02246BB4 0160a0e3
	rsb      r2, r2, #0               ; 02246BB8 002062e2
	bl       BgSetScroll              ; 02246BBC e3e3f8eb
	ldr      r0, [r4]                 ; 02246BC0 000094e5
	mov      r8, #0                   ; 02246BC4 0080a0e3
	add      r0, r0, #0xb00           ; 02246BC8 0b0c80e2
	ldrsh    r7, [r0, #0xf2]          ; 02246BCC f27fd0e1
	cmp      r7, #9                   ; 02246BD0 090057e3
	movgt    r7, #9                   ; 02246BD4 0970a0c3
	cmp      r7, #0                   ; 02246BD8 000057e3
	ble      .loc_02246C18            ; 02246BDC 0d0000da
.loc_02246BE0:
	ldr      r3, [r4]                 ; 02246BE0 003094e5
	lsl      r2, r8, #4               ; 02246BE4 0822a0e1
	add      r0, r3, #0xb00           ; 02246BE8 0b0c83e2
	ldrsh    r1, [r0, #0xf4]          ; 02246BEC f41fd0e1
	add      r0, r3, #0xbc0           ; 02246BF0 2f0d83e2
	add      r0, r0, r8, lsl #2       ; 02246BF4 080180e0
	add      r1, r1, #0x80            ; 02246BF8 801081e2
	add      r2, r2, #0x18            ; 02246BFC 182082e2
	bl       Sub_020CA8EC             ; 02246C00 390ffaeb
	add      r0, r8, #1               ; 02246C04 010088e2
	lsl      r0, r0, #0x10            ; 02246C08 0008a0e1
	cmp      r7, r0, asr #16          ; 02246C0C 400857e1
	asr      r8, r0, #0x10            ; 02246C10 4088a0e1
	bgt      .loc_02246BE0            ; 02246C14 f1ffffca
.loc_02246C18:
	ldr      r3, [r4]                 ; 02246C18 003094e5
	mov      r2, #0x10                ; 02246C1C 1020a0e3
	add      r0, r3, #0xb00           ; 02246C20 0b0c83e2
	ldrsh    r1, [r0, #0xf4]          ; 02246C24 f41fd0e1
	add      r0, r3, #0x3e4           ; 02246C28 f90f83e2
	add      r0, r0, #0x800           ; 02246C2C 020b80e2
	add      r1, r1, #0x80            ; 02246C30 801081e2
	bl       Sub_020CA8EC             ; 02246C34 2c0ffaeb
	ldr      r3, [r4]                 ; 02246C38 003094e5
	mov      r2, #0xa0                ; 02246C3C a020a0e3
	add      r0, r3, #0xb00           ; 02246C40 0b0c83e2
	ldrsh    r1, [r0, #0xf4]          ; 02246C44 f41fd0e1
	add      r0, r3, #0x3e8           ; 02246C48 fa0f83e2
	add      r0, r0, #0x800           ; 02246C4C 020b80e2
	add      r1, r1, #0x80            ; 02246C50 801081e2
	bl       Sub_020CA8EC             ; 02246C54 240ffaeb
	ldr      r3, [r4]                 ; 02246C58 003094e5
	mov      r2, #0xa8                ; 02246C5C a820a0e3
	add      r0, r3, #0xb00           ; 02246C60 0b0c83e2
	ldrsh    r1, [r0, #0xf4]          ; 02246C64 f41fd0e1
	add      r0, r3, #0x3ec           ; 02246C68 fb0f83e2
	add      r0, r0, #0x800           ; 02246C6C 020b80e2
	add      r1, r1, #0xc0            ; 02246C70 c01081e2
	bl       Sub_020CA8EC             ; 02246C74 1c0ffaeb
	ldr      r1, [r4]                 ; 02246C78 001094e5
	add      r0, r1, #0xb00           ; 02246C7C 0b0c81e2
	ldrsh    r0, [r0, #0xf4]          ; 02246C80 f40fd0e1
	cmp      r0, #0x100               ; 02246C84 010c50e3
	addne    sp, sp, #0x74            ; 02246C88 74d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246C8C f08fbd18
	ldrb     r0, [r1, #0xbbc]         ; 02246C90 bc0bd1e5
	cmp      r0, #0                   ; 02246C94 000050e3
	beq      .loc_02246CB8            ; 02246C98 0600000a
	add      r0, r1, #0xb20           ; 02246C9C b20e81e2
	bl       CanvasClear              ; 02246CA0 8a09f9eb
	ldr      r0, [r4]                 ; 02246CA4 000094e5
	add      r0, r0, #0xb20           ; 02246CA8 b20e80e2
	bl       GfxResourceFree          ; 02246CAC 5909f9eb
	ldr      r0, [r4]                 ; 02246CB0 000094e5
	strb     r5, [r0, #0xbbc]         ; 02246CB4 bc5bc0e5
.loc_02246CB8:
	mov      r0, #0x20                ; 02246CB8 2000a0e3
	str      r0, [sp]                 ; 02246CBC 00008de5
	str      r0, [sp, #4]             ; 02246CC0 04008de5
	mov      r0, r5                   ; 02246CC4 0500a0e1
	mov      r1, r5                   ; 02246CC8 0510a0e1
	mov      r2, r5                   ; 02246CCC 0520a0e1
	mov      r3, r5                   ; 02246CD0 0530a0e1
	str      r5, [sp, #8]             ; 02246CD4 08508de5
	bl       GfxDrawClipped           ; 02246CD8 05daf8eb
	ldr      r1, [r4]                 ; 02246CDC 001094e5
	mov      r0, r5                   ; 02246CE0 0500a0e1
	add      r1, r1, #0xb00           ; 02246CE4 0b1c81e2
	strh     r5, [r1, #0xf0]          ; 02246CE8 b05fc1e1
	ldr      r2, [r4]                 ; 02246CEC 002094e5
	mov      r1, #0xb                 ; 02246CF0 0b10a0e3
	add      r2, r2, #0xbc0           ; 02246CF4 2f2d82e2
	bl       Sub_020CA888             ; 02246CF8 e20efaeb
	mov      r0, r5                   ; 02246CFC 0500a0e1
	mov      r1, r5                   ; 02246D00 0510a0e1
	mov      r2, r5                   ; 02246D04 0520a0e1
	mov      r3, r5                   ; 02246D08 0530a0e1
	bl       BgSetScroll              ; 02246D0C 8fe3f8eb
	ldr      r0, [r4]                 ; 02246D10 000094e5
	add      r0, r0, #0x100           ; 02246D14 010c80e2
	strh     r6, [r0, #0xa8]          ; 02246D18 b86ac0e1
.loc_02246D1C:
	add      sp, sp, #0x74            ; 02246D1C 74d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246D20 f08fbde8
	.word    0x0225F900          ; 02246D24
	.word    0x000006F2          ; 02246D28
	.word    0x000006F3          ; 02246D2C
	.word    0x0225FB7C          ; 02246D30


BattleBannerShow::
; General logic (not yet identified)
; arm at 0x02246D34, 0xEC bytes
; calls: BattleSub_0223EEFC
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02246D34 10402de9
	sub      sp, sp, #8               ; 02246D38 08d04de2
	ldr      r4, [pc, #0xd8]          ; 02246D3C d8409fe5
	ldr      lr, [r4]                 ; 02246D40 00e094e5
	ldr      ip, [lr, #0xa64]         ; 02246D44 64ca9ee5
	cmp      ip, #0                   ; 02246D48 00005ce3
	bne      .loc_02246DA0            ; 02246D4C 1300001a
	str      r2, [lr, #0xa60]         ; 02246D50 602a8ee5
	ldr      r2, [r4]                 ; 02246D54 002094e5
	ldr      lr, [sp, #0x10]          ; 02246D58 10e09de5
	add      r2, r2, #0xa00           ; 02246D5C 0a2c82e2
	strh     r3, [r2, #0x68]          ; 02246D60 b836c2e1
	ldr      r2, [r4]                 ; 02246D64 002094e5
	mov      ip, #1                   ; 02246D68 01c0a0e3
	add      r2, r2, #0xa00           ; 02246D6C 0a2c82e2
	strh     lr, [r2, #0x6a]          ; 02246D70 bae6c2e1
	ldr      r3, [r4]                 ; 02246D74 003094e5
	ldrb     r2, [sp, #0x14]          ; 02246D78 1420dde5
	str      ip, [r3, #0xa64]         ; 02246D7C 64ca83e5
	ldr      r3, [r4]                 ; 02246D80 003094e5
	add      sp, sp, #8               ; 02246D84 08d08de2
	str      r0, [r3, #0xa6c]         ; 02246D88 6c0a83e5
	ldr      r0, [r4]                 ; 02246D8C 000094e5
	str      r1, [r0, #0xa70]         ; 02246D90 701a80e5
	ldr      r0, [r4]                 ; 02246D94 000094e5
	strb     r2, [r0, #0xac4]         ; 02246D98 c42ac0e5
	pop      {r4, pc}                 ; 02246D9C 1080bde8
.loc_02246DA0:
	cmp      ip, #2                   ; 02246DA0 02005ce3
	addne    sp, sp, #8               ; 02246DA4 08d08d12
	popne    {r4, pc}                 ; 02246DA8 1080bd18
	str      r2, [lr, #0xa60]         ; 02246DAC 602a8ee5
	ldr      r0, [r4]                 ; 02246DB0 000094e5
	ldr      r1, [sp, #0x10]          ; 02246DB4 10109de5
	add      r0, r0, #0xa00           ; 02246DB8 0a0c80e2
	strh     r1, [r0, #0x6a]          ; 02246DBC ba16c0e1
	ldr      r0, [r4]                 ; 02246DC0 000094e5
	add      r0, r0, #0x274           ; 02246DC4 9d0f80e2
	add      r0, r0, #0x800           ; 02246DC8 020b80e2
	bl       CanvasClear              ; 02246DCC 3f09f9eb
	ldr      r0, [r4]                 ; 02246DD0 000094e5
	ldr      r0, [r0, #0xa60]         ; 02246DD4 600a90e5
	lsl      r0, r0, #0x10            ; 02246DD8 0008a0e1
	asr      r0, r0, #0x10            ; 02246DDC 4008a0e1
	bl       BattleSub_0223EEFC       ; 02246DE0 45e0ffeb
	mov      r1, #0                   ; 02246DE4 0010a0e3
	ldr      r3, [r4]                 ; 02246DE8 003094e5
	mvn      r2, #0                   ; 02246DEC 0020e0e3
	str      r2, [sp]                 ; 02246DF0 00208de5
	add      r4, r3, #0x274           ; 02246DF4 9d4f83e2
	str      r0, [sp, #4]             ; 02246DF8 04008de5
	mov      r2, r1                   ; 02246DFC 0120a0e1
	mov      r3, r1                   ; 02246E00 0130a0e1
	add      r0, r4, #0x800           ; 02246E04 020b84e2
	bl       CanvasDrawText           ; 02246E08 1b09f9eb
	add      r0, r4, #0x800           ; 02246E0C 020b84e2
	bl       CanvasUpload             ; 02246E10 2309f9eb
	add      sp, sp, #8               ; 02246E14 08d08de2
	pop      {r4, pc}                 ; 02246E18 1080bde8
	.word    0x0225F900          ; 02246E1C


BattleBannerBusy::
; Leaf function (calls nothing)
; arm at 0x02246E20, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02246E20 14009fe5
	ldr      r0, [r0]                 ; 02246E24 000090e5
	ldr      r0, [r0, #0xa64]         ; 02246E28 640a90e5
	cmp      r0, #0                   ; 02246E2C 000050e3
	movne    r0, #1                   ; 02246E30 0100a013
	moveq    r0, #0                   ; 02246E34 0000a003
	bx       lr                       ; 02246E38 1eff2fe1
	.word    0x0225F900          ; 02246E3C


BattleSub_02246E40::
; Leaf function (calls nothing)
; arm at 0x02246E40, 0x44 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x38]          ; 02246E40 38109fe5
	mov      r3, #0                   ; 02246E44 0030a0e3
	ldr      r0, [r1]                 ; 02246E48 000091e5
	sub      r2, r3, #1               ; 02246E4C 012043e2
	str      r3, [r0, #0xa64]         ; 02246E50 643a80e5
	ldr      r0, [r1]                 ; 02246E54 000091e5
	str      r3, [r0, #0xa60]         ; 02246E58 603a80e5
	ldr      r0, [r1]                 ; 02246E5C 000091e5
	add      r0, r0, #0xa00           ; 02246E60 0a0c80e2
	strh     r3, [r0, #0x68]          ; 02246E64 b836c0e1
	ldr      r0, [r1]                 ; 02246E68 000091e5
	add      r0, r0, #0xa00           ; 02246E6C 0a0c80e2
	strh     r3, [r0, #0x6a]          ; 02246E70 ba36c0e1
	ldr      r0, [r1]                 ; 02246E74 000091e5
	str      r2, [r0, #0xa5c]         ; 02246E78 5c2a80e5
	bx       lr                       ; 02246E7C 1eff2fe1
	.word    0x0225F900          ; 02246E80


BattleSub_02246E84::
; Leaf function (calls nothing)
; arm at 0x02246E84, 0xA8 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02246E84 30402de9
	sub      sp, sp, #0xc             ; 02246E88 0cd04de2
	ldr      r5, [pc, #0x94]          ; 02246E8C 94509fe5
	ldr      r1, [r5]                 ; 02246E90 001095e5
	ldr      r0, [r1, #0xa64]         ; 02246E94 640a91e5
	cmp      r0, #0                   ; 02246E98 000050e3
	addeq    sp, sp, #0xc             ; 02246E9C 0cd08d02
	popeq    {r4, r5, pc}             ; 02246EA0 3080bd08
	add      r0, r1, #0x25c           ; 02246EA4 970f81e2
	add      r0, r0, #0x800           ; 02246EA8 020b80e2
	bl       Sub_020CA8C8             ; 02246EAC 850efaeb
	ldr      r0, [r5]                 ; 02246EB0 000095e5
	add      r0, r0, #0x274           ; 02246EB4 9d0f80e2
	add      r0, r0, #0x800           ; 02246EB8 020b80e2
	bl       CanvasClear              ; 02246EBC 0309f9eb
	ldr      r0, [r5]                 ; 02246EC0 000095e5
	add      r0, r0, #0x274           ; 02246EC4 9d0f80e2
	add      r0, r0, #0x800           ; 02246EC8 020b80e2
	bl       GfxResourceFree          ; 02246ECC d108f9eb
	mov      r4, #0                   ; 02246ED0 0040a0e3
	mov      r0, #0x40                ; 02246ED4 4000a0e3
	str      r0, [sp]                 ; 02246ED8 00008de5
	mov      r0, #0x20                ; 02246EDC 2000a0e3
	stmib    sp, {r0, r4}             ; 02246EE0 11008de9
	mov      r0, r4                   ; 02246EE4 0400a0e1
	mov      r1, r4                   ; 02246EE8 0410a0e1
	mov      r2, r4                   ; 02246EEC 0420a0e1
	mov      r3, r4                   ; 02246EF0 0430a0e1
	bl       GfxDrawClipped           ; 02246EF4 7ed9f8eb
	ldr      r0, [r5]                 ; 02246EF8 000095e5
	str      r4, [r0, #0xa64]         ; 02246EFC 644a80e5
	ldr      r0, [r5]                 ; 02246F00 000095e5
	str      r4, [r0, #0xa60]         ; 02246F04 604a80e5
	ldr      r0, [r5]                 ; 02246F08 000095e5
	add      r0, r0, #0xa00           ; 02246F0C 0a0c80e2
	strh     r4, [r0, #0x68]          ; 02246F10 b846c0e1
	ldr      r0, [r5]                 ; 02246F14 000095e5
	add      r0, r0, #0xa00           ; 02246F18 0a0c80e2
	strh     r4, [r0, #0x6a]          ; 02246F1C ba46c0e1
	add      sp, sp, #0xc             ; 02246F20 0cd08de2
	pop      {r4, r5, pc}             ; 02246F24 3080bde8
	.word    0x0225F900          ; 02246F28


BattleSub_02246F2C::
; General logic (not yet identified)
; arm at 0x02246F2C, 0x324 bytes
; calls: BattleSub_0223EEFC, SkillGetName, ItemGetName, BattleSub_02246E84
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02246F2C 78402de9
	sub      sp, sp, #0x5c            ; 02246F30 5cd04de2
	ldr      r4, [pc, #0x308]         ; 02246F34 08439fe5
	ldr      r0, [r4]                 ; 02246F38 000094e5
	ldr      r1, [r0, #0xa64]         ; 02246F3C 641a90e5
	cmp      r1, #0                   ; 02246F40 000051e3
	addeq    sp, sp, #0x5c            ; 02246F44 5cd08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02246F48 7880bd08
	cmp      r1, #1                   ; 02246F4C 010051e3
	beq      .loc_02246F64            ; 02246F50 0300000a
	cmp      r1, #2                   ; 02246F54 020051e3
	beq      .loc_02247204            ; 02246F58 a900000a
	add      sp, sp, #0x5c            ; 02246F5C 5cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246F60 7880bde8
.loc_02246F64:
	add      r1, r0, #0xa00           ; 02246F64 0a1c80e2
	ldrsh    r1, [r1, #0x68]          ; 02246F68 f816d1e1
	cmp      r1, #0                   ; 02246F6C 000051e3
	bne      .loc_02246FD8            ; 02246F70 1800001a
	ldr      r2, [r0, #0xa6c]         ; 02246F74 6c2a90e5
	mov      r6, #0                   ; 02246F78 0060a0e3
	asr      r1, r2, #2               ; 02246F7C 4211a0e1
	add      r1, r2, r1, lsr #29      ; 02246F80 a11e82e0
	asr      r1, r1, #3               ; 02246F84 c111a0e1
	lsl      r1, r1, #3               ; 02246F88 8111a0e1
	str      r1, [sp]                 ; 02246F8C 00108de5
	ldr      r0, [r0, #0xa70]         ; 02246F90 700a90e5
	add      r5, sp, #0x38            ; 02246F94 38508de2
	add      r2, r0, #0x40            ; 02246F98 402080e2
	asr      r0, r2, #2               ; 02246F9C 4201a0e1
	add      r0, r2, r0, lsr #29      ; 02246FA0 a00e82e0
	asr      r0, r0, #3               ; 02246FA4 c001a0e1
	lsl      ip, r0, #3               ; 02246FA8 80c1a0e1
	mov      r1, #1                   ; 02246FAC 0110a0e3
	mov      r0, r5                   ; 02246FB0 0500a0e1
	mov      r2, r1                   ; 02246FB4 0120a0e1
	mov      r3, r6                   ; 02246FB8 0630a0e1
	str      ip, [sp, #4]             ; 02246FBC 04c08de5
	bl       Sub_020CA7AC             ; 02246FC0 f90dfaeb
	str      r6, [sp]                 ; 02246FC4 00608de5
	str      r5, [sp, #4]             ; 02246FC8 04508de5
	ldr      r0, [r4]                 ; 02246FCC 000094e5
	ldr      r1, [pc, #0x270]         ; 02246FD0 70129fe5
	b        .loc_02247044            ; 02246FD4 1a0000ea
.loc_02246FD8:
	cmp      r1, #1                   ; 02246FD8 010051e3
	bne      .loc_02247058            ; 02246FDC 1d00001a
	ldr      r1, [r0, #0xa6c]         ; 02246FE0 6c1a90e5
	mov      r6, #0                   ; 02246FE4 0060a0e3
	add      r2, r1, #0x30            ; 02246FE8 302081e2
	asr      r1, r2, #2               ; 02246FEC 4211a0e1
	add      r1, r2, r1, lsr #29      ; 02246FF0 a11e82e0
	asr      r1, r1, #3               ; 02246FF4 c111a0e1
	lsl      r1, r1, #3               ; 02246FF8 8111a0e1
	str      r1, [sp]                 ; 02246FFC 00108de5
	ldr      r0, [r0, #0xa70]         ; 02247000 700a90e5
	add      r5, sp, #0x38            ; 02247004 38508de2
	add      r2, r0, #0x20            ; 02247008 202080e2
	asr      r0, r2, #2               ; 0224700C 4201a0e1
	add      r0, r2, r0, lsr #29      ; 02247010 a00e82e0
	asr      r0, r0, #3               ; 02247014 c001a0e1
	lsl      ip, r0, #3               ; 02247018 80c1a0e1
	mov      r1, #1                   ; 0224701C 0110a0e3
	mov      r0, r5                   ; 02247020 0500a0e1
	mov      r2, r1                   ; 02247024 0120a0e1
	mov      r3, r6                   ; 02247028 0630a0e1
	str      ip, [sp, #4]             ; 0224702C 04c08de5
	bl       Sub_020CA7AC             ; 02247030 dd0dfaeb
	str      r6, [sp]                 ; 02247034 00608de5
	str      r5, [sp, #4]             ; 02247038 04508de5
	ldr      r0, [r4]                 ; 0224703C 000094e5
	ldr      r1, [pc, #0x204]         ; 02247040 04129fe5
.loc_02247044:
	add      r0, r0, #0x25c           ; 02247044 970f80e2
	mov      r2, r6                   ; 02247048 0620a0e1
	add      r0, r0, #0x800           ; 0224704C 020b80e2
	mov      r3, #0xe                 ; 02247050 0e30a0e3
	bl       Sub_020CA7D4             ; 02247054 de0dfaeb
.loc_02247058:
	ldr      r0, [pc, #0x1e4]         ; 02247058 e4019fe5
	mov      r5, #0                   ; 0224705C 0050a0e3
	ldr      r0, [r0]                 ; 02247060 000090e5
	mov      r4, #1                   ; 02247064 0140a0e3
	mov      r1, #3                   ; 02247068 0310a0e3
	mov      r3, #0xf                 ; 0224706C 0f30a0e3
	mov      r2, #2                   ; 02247070 0220a0e3
	str      r5, [sp, #8]             ; 02247074 08508de5
	str      r5, [sp, #0xc]           ; 02247078 0c508de5
	str      r5, [sp, #0x10]          ; 0224707C 10508de5
	str      r4, [sp, #0x14]          ; 02247080 14408de5
	str      r5, [sp, #0x18]          ; 02247084 18508de5
	str      r1, [sp, #0x1c]          ; 02247088 1c108de5
	str      r5, [sp, #0x20]          ; 0224708C 20508de5
	str      r4, [sp, #0x24]          ; 02247090 24408de5
	strh     r3, [sp, #0x28]          ; 02247094 b832cde1
	strh     r2, [sp, #0x2a]          ; 02247098 ba22cde1
	add      r1, r0, #0xa00           ; 0224709C 0a1c80e2
	ldrsh    r1, [r1, #0x68]          ; 022470A0 f816d1e1
	cmp      r1, #0                   ; 022470A4 000051e3
	bne      .loc_022470BC            ; 022470A8 0300001a
	mov      r1, #4                   ; 022470AC 0410a0e3
	strh     r3, [sp, #0x28]          ; 022470B0 b832cde1
	strh     r1, [sp, #0x2a]          ; 022470B4 ba12cde1
	b        .loc_022470D0            ; 022470B8 040000ea
.loc_022470BC:
	cmp      r1, #1                   ; 022470BC 010051e3
	bne      .loc_02247100            ; 022470C0 0e00001a
	mov      r1, #0x2d                ; 022470C4 2d10a0e3
	strh     r1, [sp, #0x28]          ; 022470C8 b812cde1
	strh     r2, [sp, #0x2a]          ; 022470CC ba22cde1
.loc_022470D0:
	ldr      r2, [r0, #0xa6c]         ; 022470D0 6c2a90e5
	asr      r1, r2, #2               ; 022470D4 4211a0e1
	add      r1, r2, r1, lsr #29      ; 022470D8 a11e82e0
	asr      r1, r1, #3               ; 022470DC c111a0e1
	sub      r1, r1, #2               ; 022470E0 021041e2
	strh     r1, [sp, #0x2c]          ; 022470E4 bc12cde1
	ldr      r2, [r0, #0xa70]         ; 022470E8 702a90e5
	asr      r1, r2, #2               ; 022470EC 4211a0e1
	add      r1, r2, r1, lsr #29      ; 022470F0 a11e82e0
	asr      r1, r1, #3               ; 022470F4 c111a0e1
	add      r1, r1, #1               ; 022470F8 011081e2
	strh     r1, [sp, #0x2e]          ; 022470FC be12cde1
.loc_02247100:
	add      r0, r0, #0x274           ; 02247100 9d0f80e2
	mov      r4, #0                   ; 02247104 0040a0e3
	add      r1, sp, #8               ; 02247108 08108de2
	add      r0, r0, #0x800           ; 0224710C 020b80e2
	strh     r4, [sp, #0x30]          ; 02247110 b043cde1
	bl       Thunk_02088E5C           ; 02247114 5007f9eb
	ldr      r5, [pc, #0x124]         ; 02247118 24519fe5
	ldr      r1, [r5]                 ; 0224711C 001095e5
	ldrb     r0, [r1, #0xac4]         ; 02247120 c40ad1e5
	cmp      r0, #0                   ; 02247124 000050e3
	bne      .loc_02247140            ; 02247128 0400001a
	ldr      r0, [r1, #0xa60]         ; 0224712C 600a91e5
	lsl      r0, r0, #0x10            ; 02247130 0008a0e1
	asr      r0, r0, #0x10            ; 02247134 4008a0e1
	bl       BattleSub_0223EEFC       ; 02247138 6fdfffeb
	b        .loc_022471B8            ; 0224713C 1d0000ea
.loc_02247140:
	cmp      r0, #1                   ; 02247140 010050e3
	bne      .loc_022471A0            ; 02247144 1500001a
	ldr      r0, [r1, #0xa60]         ; 02247148 600a91e5
	lsl      r0, r0, #0x10            ; 0224714C 0008a0e1
	asr      r0, r0, #0x10            ; 02247150 4008a0e1
	bl       SkillGetName             ; 02247154 7fdeffeb
	bl       Memcpy_0201AD98          ; 02247158 0e4ff7eb
	ldr      r1, [r5]                 ; 0224715C 001095e5
	mov      r6, r0                   ; 02247160 0060a0e1
	ldr      r0, [r1, #0xa60]         ; 02247164 600a91e5
	lsl      r0, r0, #0x10            ; 02247168 0008a0e1
	asr      r0, r0, #0x10            ; 0224716C 4008a0e1
	bl       SkillGetName             ; 02247170 78deffeb
	ldr      r2, [r5]                 ; 02247174 002095e5
	lsl      r1, r6, #1               ; 02247178 8610a0e1
	add      r5, r2, #0x274           ; 0224717C 9d5f82e2
	mov      r1, #0                   ; 02247180 0010a0e3
	sub      r2, r4, #1               ; 02247184 012044e2
	str      r2, [sp]                 ; 02247188 00208de5
	str      r0, [sp, #4]             ; 0224718C 04008de5
	add      r0, r5, #0x800           ; 02247190 020b85e2
	mov      r2, r4                   ; 02247194 0420a0e1
	mov      r3, r4                   ; 02247198 0430a0e1
	b        .loc_022471DC            ; 0224719C 0e0000ea
.loc_022471A0:
	cmp      r0, #2                   ; 022471A0 020050e3
	bne      .loc_022471E8            ; 022471A4 0f00001a
	ldr      r0, [r1, #0xa60]         ; 022471A8 600a91e5
	lsl      r0, r0, #0x10            ; 022471AC 0008a0e1
	asr      r0, r0, #0x10            ; 022471B0 4008a0e1
	bl       ItemGetName              ; 022471B4 00dfffeb
.loc_022471B8:
	ldr      r2, [r5]                 ; 022471B8 002095e5
	sub      r1, r4, #1               ; 022471BC 011044e2
	str      r1, [sp]                 ; 022471C0 00108de5
	add      r5, r2, #0x274           ; 022471C4 9d5f82e2
	str      r0, [sp, #4]             ; 022471C8 04008de5
	mov      r1, r4                   ; 022471CC 0410a0e1
	mov      r2, r4                   ; 022471D0 0420a0e1
	mov      r3, r4                   ; 022471D4 0430a0e1
	add      r0, r5, #0x800           ; 022471D8 020b85e2
.loc_022471DC:
	bl       CanvasDrawText           ; 022471DC 2608f9eb
	add      r0, r5, #0x800           ; 022471E0 020b85e2
	bl       CanvasUpload             ; 022471E4 2e08f9eb
.loc_022471E8:
	ldr      r0, [pc, #0x54]          ; 022471E8 54009fe5
	add      sp, sp, #0x5c            ; 022471EC 5cd08de2
	ldr      r1, [r0]                 ; 022471F0 001090e5
	ldr      r0, [r1, #0xa64]         ; 022471F4 640a91e5
	add      r0, r0, #1               ; 022471F8 010080e2
	str      r0, [r1, #0xa64]         ; 022471FC 640a81e5
	pop      {r3, r4, r5, r6, pc}     ; 02247200 7880bde8
.loc_02247204:
	add      r0, r0, #0xa00           ; 02247204 0a0c80e2
	ldrsh    r1, [r0, #0x6a]          ; 02247208 fa16d0e1
	cmp      r1, #0                   ; 0224720C 000051e3
	addle    sp, sp, #0x5c            ; 02247210 5cd08dd2
	pople    {r3, r4, r5, r6, pc}     ; 02247214 7880bdd8
	sub      r1, r1, #1               ; 02247218 011041e2
	strh     r1, [r0, #0x6a]          ; 0224721C ba16c0e1
	ldr      r0, [r4]                 ; 02247220 000094e5
	add      r0, r0, #0xa00           ; 02247224 0a0c80e2
	ldrsh    r0, [r0, #0x6a]          ; 02247228 fa06d0e1
	cmp      r0, #0                   ; 0224722C 000050e3
	addne    sp, sp, #0x5c            ; 02247230 5cd08d12
	popne    {r3, r4, r5, r6, pc}     ; 02247234 7880bd18
	bl       BattleSub_02246E84       ; 02247238 11ffffeb
	add      sp, sp, #0x5c            ; 0224723C 5cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02247240 7880bde8
	.word    0x0225F900          ; 02247244
	.word    0x000006D7          ; 02247248
	.word    0x000006E9          ; 0224724C


UnitShowNumber::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02247250, 0x3C bytes
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 02247250 08402de9
	cmp      r2, #0                   ; 02247254 000052e3
	mov      r2, #0x30                ; 02247258 3020a0e3
	mul      r2, r0, r2               ; 0224725C 900202e0
	str      r1, [sp]                 ; 02247260 00108de5
	mov      r0, #0                   ; 02247264 0000a0e3
	mov      r1, #4                   ; 02247268 0410a0e3
	add      r2, r2, #0x12            ; 0224726C 122082e2
	beq      .loc_02247280            ; 02247270 0200000a
	mov      r3, #0xb0                ; 02247274 b030a0e3
	bl       BattleNumberCreate       ; 02247278 4f29fbeb
	pop      {r3, pc}                 ; 0224727C 0880bde8
.loc_02247280:
	mov      r3, #0x28                ; 02247280 2830a0e3
	bl       BattleNumberCreate       ; 02247284 4c29fbeb
	pop      {r3, pc}                 ; 02247288 0880bde8


UnitNumbersBusy::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224728C, 0xC bytes
; called from 4 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0224728C 00c09fe5
	bx       ip                       ; 02247290 1cff2fe1
	.word    0x02111918          ; 02247294


BattleSub_02247298::
; Leaf function (calls nothing)
; arm at 0x02247298, 0x30 bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #0                   ; 02247298 000050e3
	ldrne    r0, [pc, #0x20]          ; 0224729C 20009f15
	ldrne    r1, [r0]                 ; 022472A0 00109015
	ldrne    r0, [r1, #0x504]         ; 022472A4 04059115
	orrne    r0, r0, #0x10            ; 022472A8 10008013
	ldreq    r0, [pc, #0x10]          ; 022472AC 10009f05
	ldreq    r1, [r0]                 ; 022472B0 00109005
	ldreq    r0, [r1, #0x504]         ; 022472B4 04059105
	biceq    r0, r0, #0x10            ; 022472B8 1000c003
	str      r0, [r1, #0x504]         ; 022472BC 040581e5
	bx       lr                       ; 022472C0 1eff2fe1
	.word    0x0225F900          ; 022472C4


Sub_022472C8::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022472C8, 0x72C bytes
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022472C8 f84f2de9
	ldr      r3, [pc, #0x718]         ; 022472CC 18379fe5
	mov      r6, #0xf0                ; 022472D0 f060a0e3
	ldr      r2, [r3]                 ; 022472D4 002093e5
	mov      r1, #0x30                ; 022472D8 3010a0e3
	str      r0, [r2, #0x4fc]         ; 022472DC fc0482e5
	ldr      r4, [r3]                 ; 022472E0 004093e5
	mov      r0, #0                   ; 022472E4 0000a0e3
	ldr      r2, [r4, #0x4fc]         ; 022472E8 fc2494e5
	cmp      r2, #0x64                ; 022472EC 640052e3
	beq      .loc_02247308            ; 022472F0 0400000a
	cmp      r2, #0x12c               ; 022472F4 4b0f52e3
	beq      .loc_022475D0            ; 022472F8 b400000a
	cmp      r2, #0x3e8               ; 022472FC fa0f52e3
	beq      .loc_0224783C            ; 02247300 4d01000a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02247304 f88fbde8
.loc_02247308:
	ldr      r1, [r4, #0x504]         ; 02247308 041594e5
	tst      r1, #1                   ; 0224730C 010011e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02247310 f88fbd18
	ldr      r6, [pc, #0x6d4]         ; 02247314 d4669fe5
	ldr      r2, [pc, #0x6cc]         ; 02247318 cc269fe5
	mov      ip, #0xf0                ; 0224731C f0c0a0e3
	mov      r1, #0x30                ; 02247320 3010a0e3
	mov      r5, #0xff                ; 02247324 ff50a0e3
.loc_02247328:
	ldr      r4, [r3]                 ; 02247328 004093e5
	add      r4, r4, r0               ; 0224732C 004084e0
	add      r0, r0, #1               ; 02247330 010080e2
	strb     r5, [r4, #0x4f4]         ; 02247334 f454c4e5
	cmp      r0, #8                   ; 02247338 080050e3
	blt      .loc_02247328            ; 0224733C f9ffffba
	mov      r4, #0                   ; 02247340 0040a0e3
	mov      r0, r4                   ; 02247344 0400a0e1
.loc_02247348:
	ldr      r3, [r2]                 ; 02247348 003092e5
	add      r3, r3, r4               ; 0224734C 043083e0
	add      r4, r4, #1               ; 02247350 014084e2
	strb     r0, [r3, #0x526]         ; 02247354 2605c3e5
	cmp      r4, #3                   ; 02247358 030054e3
	blt      .loc_02247348            ; 0224735C f9ffffba
	ldr      r3, [r2]                 ; 02247360 003092e5
	add      r3, r3, #0x500           ; 02247364 053c83e2
	strh     r0, [r3, #0x2e]          ; 02247368 be02c3e1
	ldr      r3, [r2]                 ; 0224736C 003092e5
	add      r3, r3, #0x500           ; 02247370 053c83e2
	strh     r0, [r3, #0x40]          ; 02247374 b004c3e1
.loc_02247378:
	mul      r4, r0, r1               ; 02247378 900104e0
	ldr      r3, [r2]                 ; 0224737C 003092e5
	add      r4, r4, #8               ; 02247380 084084e2
	add      r3, r3, r0, lsl #3       ; 02247384 803183e0
	str      r4, [r3, #0x2fc]         ; 02247388 fc4283e5
	ldr      r3, [r2]                 ; 0224738C 003092e5
	mov      r8, #0x114               ; 02247390 458fa0e3
	add      r3, r3, r0, lsl #3       ; 02247394 803183e0
	add      r0, r0, #1               ; 02247398 010080e2
	str      ip, [r3, #0x300]         ; 0224739C 00c383e5
	cmp      r0, #5                   ; 022473A0 050050e3
	blt      .loc_02247378            ; 022473A4 f3ffffba
	mov      lr, #0                   ; 022473A8 00e0a0e3
	mov      r7, lr                   ; 022473AC 0e70a0e1
	mov      r4, #0xd8                ; 022473B0 d840a0e3
	mov      r3, #0xc0                ; 022473B4 c030a0e3
.loc_022473B8:
	mla      r5, r7, r8, r6           ; 022473B8 976825e0
	ldrb     r0, [r5, #0x70]          ; 022473BC 7000d5e5
	cmp      r0, #0                   ; 022473C0 000050e3
	ldrsbne  r0, [r5, #0x6e]          ; 022473C4 de06d511
	cmpne    r0, #0x10                ; 022473C8 10005013
	bge      .loc_02247438            ; 022473CC 190000aa
	ldr      r0, [r2]                 ; 022473D0 000092e5
	add      r0, r0, lr               ; 022473D4 0e0080e0
	strb     r7, [r0, #0x4f4]         ; 022473D8 f474c0e5
	ldrsb    r0, [r5, #0x6e]          ; 022473DC de06d5e1
	ldr      sb, [r2]                 ; 022473E0 009092e5
	mul      r5, r0, r1               ; 022473E4 900105e0
	add      r0, r5, #8               ; 022473E8 080085e2
	add      sb, sb, lr, lsl #3       ; 022473EC 8e9189e0
	str      r0, [sb, #0x34c]         ; 022473F0 4c0389e5
	ldr      sb, [r2]                 ; 022473F4 009092e5
	add      r5, r5, #0x18            ; 022473F8 185085e2
	add      sb, sb, lr, lsl #3       ; 022473FC 8e9189e0
	str      ip, [sb, #0x350]         ; 02247400 50c389e5
	ldr      sb, [r2]                 ; 02247404 009092e5
	add      sb, sb, lr, lsl #3       ; 02247408 8e9189e0
	str      r0, [sb, #0x38c]         ; 0224740C 8c0389e5
	ldr      r0, [r2]                 ; 02247410 000092e5
	add      r0, r0, lr, lsl #3       ; 02247414 8e0180e0
	str      r4, [r0, #0x390]         ; 02247418 904380e5
	ldr      r0, [r2]                 ; 0224741C 000092e5
	add      r0, r0, lr, lsl #3       ; 02247420 8e0180e0
	str      r5, [r0, #0x3cc]         ; 02247424 cc5380e5
	ldr      r0, [r2]                 ; 02247428 000092e5
	add      r0, r0, lr, lsl #3       ; 0224742C 8e0180e0
	str      r3, [r0, #0x3d0]         ; 02247430 d03380e5
	add      lr, lr, #1               ; 02247434 01e08ee2
.loc_02247438:
	add      r7, r7, #1               ; 02247438 017087e2
	cmp      r7, #6                   ; 0224743C 060057e3
	ldr      r0, [pc, #0x5a4]         ; 02247440 a4059fe5
	mov      r5, #0x30                ; 02247444 3050a0e3
	blt      .loc_022473B8            ; 02247448 daffffba
	mov      r3, #0                   ; 0224744C 0030a0e3
	ldr      r2, [pc, #0x598]         ; 02247450 98259fe5
	mov      r4, r3                   ; 02247454 0340a0e1
	mov      r7, #0x114               ; 02247458 457fa0e3
.loc_0224745C:
	mla      r8, r4, r7, r2           ; 0224745C 942728e0
	ldrb     r1, [r8, #0x6e8]         ; 02247460 e816d8e5
	cmp      r1, #0                   ; 02247464 000051e3
	beq      .loc_02247584            ; 02247468 4500000a
	ldr      r1, [r0]                 ; 0224746C 001090e5
	add      r6, r4, #6               ; 02247470 066084e2
	add      r1, r1, r3               ; 02247474 031081e0
	strb     r6, [r1, #0x4f7]         ; 02247478 f764c1e5
	add      r6, r8, #0x600           ; 0224747C 066c88e2
	ldrsb    r8, [r6, #0xe6]          ; 02247480 d68ed6e1
	ldr      r1, [r0]                 ; 02247484 001090e5
	mul      sb, r8, r5               ; 02247488 980509e0
	add      r8, r1, r3, lsl #3       ; 0224748C 838181e0
	add      r1, sb, #8               ; 02247490 081089e2
	str      r1, [r8, #0x364]         ; 02247494 641388e5
	ldrsb    r8, [r6, #0xe7]          ; 02247498 d78ed6e1
	cmp      r8, #2                   ; 0224749C 020058e3
	bne      .loc_022474D0            ; 022474A0 0a00001a
	ldrsb    r6, [r6, #0xe6]          ; 022474A4 d66ed6e1
	ldr      r1, [r0]                 ; 022474A8 001090e5
	mul      r8, r6, r5               ; 022474AC 960508e0
	add      r6, r8, #0x28            ; 022474B0 286088e2
	add      r1, r1, r3, lsl #3       ; 022474B4 831181e0
	str      r6, [r1, #0x3e4]         ; 022474B8 e46381e5
	ldr      r1, [r0]                 ; 022474BC 001090e5
	add      r6, r8, #0x18            ; 022474C0 186088e2
.loc_022474C4:
	add      r1, r1, r3, lsl #3       ; 022474C4 831181e0
	str      r6, [r1, #0x3a4]         ; 022474C8 a46381e5
	b        .loc_02247580            ; 022474CC 2b0000ea
.loc_022474D0:
	cmp      r8, #3                   ; 022474D0 030058e3
	bne      .loc_02247504            ; 022474D4 0a00001a
	ldr      r1, [r0]                 ; 022474D8 001090e5
	add      r8, sb, #0x40            ; 022474DC 408089e2
	add      r1, r1, r3, lsl #3       ; 022474E0 831181e0
	str      r8, [r1, #0x3e4]         ; 022474E4 e48381e5
	ldrsb    r6, [r6, #0xe6]          ; 022474E8 d66ed6e1
	ldr      r1, [r0]                 ; 022474EC 001090e5
	add      r6, r6, #1               ; 022474F0 016086e2
	mul      r8, r6, r5               ; 022474F4 960508e0
	add      r1, r1, r3, lsl #3       ; 022474F8 831181e0
	str      r8, [r1, #0x3a4]         ; 022474FC a48381e5
	b        .loc_02247580            ; 02247500 1e0000ea
.loc_02247504:
	cmp      r8, #4                   ; 02247504 040058e3
	bne      .loc_02247530            ; 02247508 0800001a
	ldrsb    r6, [r6, #0xe6]          ; 0224750C d66ed6e1
	ldr      r1, [r0]                 ; 02247510 001090e5
	mul      r8, r6, r5               ; 02247514 960508e0
	add      r6, r8, #0x58            ; 02247518 586088e2
	add      r1, r1, r3, lsl #3       ; 0224751C 831181e0
	str      r6, [r1, #0x3e4]         ; 02247520 e46381e5
	ldr      r1, [r0]                 ; 02247524 001090e5
	add      r6, r8, #0x48            ; 02247528 486088e2
	b        .loc_022474C4            ; 0224752C e4ffffea
.loc_02247530:
	cmp      r8, #5                   ; 02247530 050058e3
	bne      .loc_0224755C            ; 02247534 0800001a
	ldrsb    r6, [r6, #0xe6]          ; 02247538 d66ed6e1
	ldr      r1, [r0]                 ; 0224753C 001090e5
	mul      r8, r6, r5               ; 02247540 960508e0
	add      r6, r8, #0x70            ; 02247544 706088e2
	add      r1, r1, r3, lsl #3       ; 02247548 831181e0
	str      r6, [r1, #0x3e4]         ; 0224754C e46381e5
	ldr      r1, [r0]                 ; 02247550 001090e5
	add      r6, r8, #0x60            ; 02247554 606088e2
	b        .loc_022474C4            ; 02247558 d9ffffea
.loc_0224755C:
	ldrsb    r8, [r6, #0xe6]          ; 0224755C d68ed6e1
	ldr      r6, [r0]                 ; 02247560 006090e5
	mul      sb, r8, r5               ; 02247564 980509e0
	add      r8, sb, #0x18            ; 02247568 188089e2
	add      r6, r6, r3, lsl #3       ; 0224756C 836186e0
	str      r8, [r6, #0x3e4]         ; 02247570 e48386e5
	ldr      r6, [r0]                 ; 02247574 006090e5
	add      r6, r6, r3, lsl #3       ; 02247578 836186e0
	str      r1, [r6, #0x3a4]         ; 0224757C a41386e5
.loc_02247580:
	add      r3, r3, #1               ; 02247580 013083e2
.loc_02247584:
	add      r4, r4, #1               ; 02247584 014084e2
	cmp      r4, #5                   ; 02247588 050054e3
	blt      .loc_0224745C            ; 0224758C b2ffffba
	ldr      r0, [pc, #0x454]         ; 02247590 54049fe5
	mov      r3, #0xf0                ; 02247594 f030a0e3
	ldr      r2, [r0]                 ; 02247598 002090e5
	ldr      r1, [r2, #0x504]         ; 0224759C 041592e5
	tst      r1, #0x10                ; 022475A0 100011e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022475A4 f88fbd08
	mov      r1, #0xc0                ; 022475A8 c010a0e3
	str      r1, [r2, #0x40c]         ; 022475AC 0c1482e5
	ldr      r1, [r0]                 ; 022475B0 001090e5
	mov      r2, #0x80                ; 022475B4 8020a0e3
	str      r3, [r1, #0x410]         ; 022475B8 103481e5
	ldr      r1, [r0]                 ; 022475BC 001090e5
	str      r2, [r1, #0x414]         ; 022475C0 142481e5
	ldr      r0, [r0]                 ; 022475C4 000090e5
	str      r3, [r0, #0x418]         ; 022475C8 183480e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022475CC f88fbde8
.loc_022475D0:
	ldr      r1, [r4, #0x504]         ; 022475D0 041594e5
	tst      r1, #2                   ; 022475D4 020011e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022475D8 f88fbd18
	ldr      r5, [pc, #0x40c]         ; 022475DC 0c549fe5
	ldr      r2, [pc, #0x404]         ; 022475E0 04249fe5
	mov      r4, r0                   ; 022475E4 0040a0e1
	mov      r1, #0x30                ; 022475E8 3010a0e3
	mov      r7, #0xff                ; 022475EC ff70a0e3
.loc_022475F0:
	ldr      r6, [r3]                 ; 022475F0 006093e5
	add      r6, r6, r0               ; 022475F4 006086e0
	add      r0, r0, #1               ; 022475F8 010080e2
	strb     r7, [r6, #0x4f4]         ; 022475FC f474c6e5
	cmp      r0, #8                   ; 02247600 080050e3
	blt      .loc_022475F0            ; 02247604 f9ffffba
	ldr      r0, [r2]                 ; 02247608 000092e5
	mov      r3, #0                   ; 0224760C 0030a0e3
	add      r0, r0, #0x500           ; 02247610 050c80e2
	strh     r3, [r0, #0x30]          ; 02247614 b033c0e1
	ldr      r0, [r2]                 ; 02247618 000092e5
	add      r0, r0, #0x500           ; 0224761C 050c80e2
	strh     r3, [r0, #0x40]          ; 02247620 b034c0e1
	mov      r0, r3                   ; 02247624 0300a0e1
.loc_02247628:
	mul      r7, r3, r1               ; 02247628 930107e0
	ldr      r6, [r2]                 ; 0224762C 006092e5
	add      r7, r7, #8               ; 02247630 087087e2
	add      r6, r6, r3, lsl #3       ; 02247634 836186e0
	str      r7, [r6, #0x324]         ; 02247638 247386e5
	ldr      r6, [r2]                 ; 0224763C 006092e5
	mov      r7, #0x114               ; 02247640 457fa0e3
	add      r6, r6, r3, lsl #3       ; 02247644 836186e0
	str      r0, [r6, #0x328]         ; 02247648 280386e5
	ldr      r6, [r2]                 ; 0224764C 006092e5
	add      r6, r6, r3               ; 02247650 036086e0
	add      r3, r3, #1               ; 02247654 013083e2
	strb     r0, [r6, #0x529]         ; 02247658 2905c6e5
	cmp      r3, #5                   ; 0224765C 050053e3
	blt      .loc_02247628            ; 02247660 f0ffffba
	mov      r3, r0                   ; 02247664 0030a0e1
.loc_02247668:
	mla      r8, r3, r7, r5           ; 02247668 935728e0
	ldrb     r6, [r8, #0x70]          ; 0224766C 7060d8e5
	cmp      r6, #0                   ; 02247670 000056e3
	ldrsbne  r6, [r8, #0x6e]          ; 02247674 de66d811
	cmpne    r6, #0x10                ; 02247678 10005613
	bge      .loc_022476C4            ; 0224767C 100000aa
	ldr      r6, [r2]                 ; 02247680 006092e5
	add      r6, r6, r0               ; 02247684 006086e0
	strb     r3, [r6, #0x4f4]         ; 02247688 f434c6e5
	ldrsb    r8, [r8, #0x6e]          ; 0224768C de86d8e1
	ldr      r6, [r2]                 ; 02247690 006092e5
	mul      sl, r8, r1               ; 02247694 98010ae0
	add      sb, sl, #8               ; 02247698 08908ae2
	add      r6, r6, r0, lsl #3       ; 0224769C 806186e0
	str      sb, [r6, #0x34c]         ; 022476A0 4c9386e5
	ldr      r6, [r2]                 ; 022476A4 006092e5
	add      r8, sl, #0x18            ; 022476A8 18808ae2
	add      r6, r6, r0, lsl #3       ; 022476AC 806186e0
	str      sb, [r6, #0x38c]         ; 022476B0 8c9386e5
	ldr      r6, [r2]                 ; 022476B4 006092e5
	add      r6, r6, r0, lsl #3       ; 022476B8 806186e0
	str      r8, [r6, #0x3cc]         ; 022476BC cc8386e5
	add      r0, r0, #1               ; 022476C0 010080e2
.loc_022476C4:
	add      r3, r3, #1               ; 022476C4 013083e2
	cmp      r3, #6                   ; 022476C8 060053e3
	mov      sl, #0x114               ; 022476CC 45afa0e3
	ldr      r6, [pc, #0x318]         ; 022476D0 18639fe5
	blt      .loc_02247668            ; 022476D4 e3ffffba
	mov      r7, #0                   ; 022476D8 0070a0e3
	mvn      r0, #0x2f                ; 022476DC 2f00e0e3
	mov      r8, r7                   ; 022476E0 0780a0e1
	add      fp, r0, #0x18            ; 022476E4 18b080e2
.loc_022476E8:
	mla      r5, r8, sl, r6           ; 022476E8 986a25e0
	ldrb     r3, [r5, #0x6e8]         ; 022476EC e836d5e5
	cmp      r3, #0                   ; 022476F0 000053e3
	beq      .loc_0224782C            ; 022476F4 4c00000a
	add      sb, r5, #0x600           ; 022476F8 069c85e2
	add      r5, r8, #6               ; 022476FC 065088e2
	ldr      r3, [r2]                 ; 02247700 003092e5
	add      r3, r3, r7               ; 02247704 073083e0
	strb     r5, [r3, #0x4f7]         ; 02247708 f754c3e5
	ldrsb    ip, [sb, #0xe6]          ; 0224770C d6ced9e1
	ldr      r3, [r2]                 ; 02247710 003092e5
	mul      r5, ip, r1               ; 02247714 9c0105e0
	add      ip, r3, r7, lsl #3       ; 02247718 87c183e0
	add      r3, r5, #8               ; 0224771C 083085e2
	str      r3, [ip, #0x364]         ; 02247720 64338ce5
	ldr      ip, [r2]                 ; 02247724 00c092e5
	add      ip, ip, r7, lsl #3       ; 02247728 87c18ce0
	str      r4, [ip, #0x368]         ; 0224772C 68438ce5
	ldrsb    ip, [sb, #0xe7]          ; 02247730 d7ced9e1
	cmp      ip, #2                   ; 02247734 02005ce3
	bne      .loc_02247768            ; 02247738 0a00001a
	ldrsb    r5, [sb, #0xe6]          ; 0224773C d65ed9e1
	ldr      r3, [r2]                 ; 02247740 003092e5
	mul      sb, r5, r1               ; 02247744 950109e0
	add      r3, r3, r7, lsl #3       ; 02247748 873183e0
	add      r5, sb, #0x28            ; 0224774C 285089e2
	str      r5, [r3, #0x3e4]         ; 02247750 e45383e5
	add      r5, sb, #0x18            ; 02247754 185089e2
.loc_02247758:
	ldr      r3, [r2]                 ; 02247758 003092e5
	add      r3, r3, r7, lsl #3       ; 0224775C 873183e0
	str      r5, [r3, #0x3a4]         ; 02247760 a45383e5
	b        .loc_02247810            ; 02247764 290000ea
.loc_02247768:
	cmp      ip, #3                   ; 02247768 03005ce3
	bne      .loc_0224779C            ; 0224776C 0a00001a
	add      r5, r5, #0x40            ; 02247770 405085e2
	ldr      r3, [r2]                 ; 02247774 003092e5
	add      r3, r3, r7, lsl #3       ; 02247778 873183e0
	str      r5, [r3, #0x3e4]         ; 0224777C e45383e5
	ldrsb    r5, [sb, #0xe6]          ; 02247780 d65ed9e1
	ldr      r3, [r2]                 ; 02247784 003092e5
	add      r5, r5, #1               ; 02247788 015085e2
	mul      sb, r5, r1               ; 0224778C 950109e0
	add      r3, r3, r7, lsl #3       ; 02247790 873183e0
	str      sb, [r3, #0x3a4]         ; 02247794 a49383e5
	b        .loc_02247810            ; 02247798 1c0000ea
.loc_0224779C:
	cmp      ip, #4                   ; 0224779C 04005ce3
	bne      .loc_022477C4            ; 022477A0 0700001a
	ldrsb    r5, [sb, #0xe6]          ; 022477A4 d65ed9e1
	ldr      r3, [r2]                 ; 022477A8 003092e5
	mul      sb, r5, r1               ; 022477AC 950109e0
	add      r3, r3, r7, lsl #3       ; 022477B0 873183e0
	add      r5, sb, #0x58            ; 022477B4 585089e2
	str      r5, [r3, #0x3e4]         ; 022477B8 e45383e5
	add      r5, sb, #0x48            ; 022477BC 485089e2
	b        .loc_02247758            ; 022477C0 e4ffffea
.loc_022477C4:
	cmp      ip, #5                   ; 022477C4 05005ce3
	bne      .loc_022477EC            ; 022477C8 0700001a
	ldrsb    r5, [sb, #0xe6]          ; 022477CC d65ed9e1
	ldr      r3, [r2]                 ; 022477D0 003092e5
	mul      sb, r5, r1               ; 022477D4 950109e0
	add      r3, r3, r7, lsl #3       ; 022477D8 873183e0
	add      r5, sb, #0x70            ; 022477DC 705089e2
	str      r5, [r3, #0x3e4]         ; 022477E0 e45383e5
	add      r5, sb, #0x60            ; 022477E4 605089e2
	b        .loc_02247758            ; 022477E8 daffffea
.loc_022477EC:
	ldrsb    sb, [sb, #0xe6]          ; 022477EC d69ed9e1
	ldr      r5, [r2]                 ; 022477F0 005092e5
	mul      ip, sb, r1               ; 022477F4 99010ce0
	add      sb, ip, #0x18            ; 022477F8 18908ce2
	add      r5, r5, r7, lsl #3       ; 022477FC 875185e0
	str      sb, [r5, #0x3e4]         ; 02247800 e49385e5
	ldr      r5, [r2]                 ; 02247804 005092e5
	add      r5, r5, r7, lsl #3       ; 02247808 875185e0
	str      r3, [r5, #0x3a4]         ; 0224780C a43385e5
.loc_02247810:
	ldr      r3, [r2]                 ; 02247810 003092e5
	add      r3, r3, r7, lsl #3       ; 02247814 873183e0
	str      r0, [r3, #0x3e8]         ; 02247818 e80383e5
	ldr      r3, [r2]                 ; 0224781C 003092e5
	add      r3, r3, r7, lsl #3       ; 02247820 873183e0
	str      fp, [r3, #0x3a8]         ; 02247824 a8b383e5
	add      r7, r7, #1               ; 02247828 017087e2
.loc_0224782C:
	add      r8, r8, #1               ; 0224782C 018088e2
	cmp      r8, #5                   ; 02247830 050058e3
	blt      .loc_022476E8            ; 02247834 abffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02247838 f88fbde8
.loc_0224783C:
	ldr      r2, [r4, #0x504]         ; 0224783C 042594e5
	tst      r2, #8                   ; 02247840 080012e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02247844 f88fbd18
	mov      r7, r0                   ; 02247848 0070a0e1
	mov      r5, #0xff                ; 0224784C ff50a0e3
	mov      r2, r0                   ; 02247850 0020a0e1
.loc_02247854:
	ldr      r4, [r3]                 ; 02247854 004093e5
	add      r4, r4, r7               ; 02247858 074084e0
	strb     r5, [r4, #0x4f4]         ; 0224785C f454c4e5
	ldr      r4, [r3]                 ; 02247860 004093e5
	add      r4, r4, r7               ; 02247864 074084e0
	add      r7, r7, #1               ; 02247868 017087e2
	strb     r2, [r4, #0x526]         ; 0224786C 2625c4e5
	cmp      r7, #8                   ; 02247870 080057e3
	blt      .loc_02247854            ; 02247874 f6ffffba
	ldr      r4, [r3]                 ; 02247878 004093e5
	add      r4, r4, #0x500           ; 0224787C 054c84e2
	strh     r2, [r4, #0x32]          ; 02247880 b223c4e1
.loc_02247884:
	mul      r5, r2, r1               ; 02247884 920105e0
	ldr      r4, [r3]                 ; 02247888 004093e5
	add      r5, r5, #8               ; 0224788C 085085e2
	add      r4, r4, r2, lsl #3       ; 02247890 824184e0
	str      r5, [r4, #0x2fc]         ; 02247894 fc5284e5
	ldr      r4, [r3]                 ; 02247898 004093e5
	add      r4, r4, r2, lsl #3       ; 0224789C 824184e0
	add      r2, r2, #1               ; 022478A0 012082e2
	str      r6, [r4, #0x300]         ; 022478A4 006384e5
	cmp      r2, #5                   ; 022478A8 050052e3
	blt      .loc_02247884            ; 022478AC f4ffffba
	mov      r7, #5                   ; 022478B0 0570a0e3
	mov      r4, #0x150               ; 022478B4 154ea0e3
.loc_022478B8:
	mul      r5, r7, r1               ; 022478B8 970105e0
	ldr      r2, [r3]                 ; 022478BC 002093e5
	sub      r5, r5, #0x88            ; 022478C0 885045e2
	add      r2, r2, r7, lsl #3       ; 022478C4 872182e0
	str      r5, [r2, #0x2fc]         ; 022478C8 fc5282e5
	ldr      r2, [r3]                 ; 022478CC 002093e5
	ldr      r5, [pc, #0x118]         ; 022478D0 18519fe5
	add      r2, r2, r7, lsl #3       ; 022478D4 872182e0
	add      r7, r7, #1               ; 022478D8 017087e2
	str      r4, [r2, #0x300]         ; 022478DC 004382e5
	cmp      r7, #8                   ; 022478E0 080057e3
	blt      .loc_022478B8            ; 022478E4 f3ffffba
	mov      sl, #0x114               ; 022478E8 45afa0e3
	mov      sb, #0                   ; 022478EC 0090a0e3
	mov      r4, #0x150               ; 022478F0 154ea0e3
.loc_022478F4:
	mla      r7, sb, sl, r5           ; 022478F4 995a27e0
	ldrb     r2, [r7, #0x70]          ; 022478F8 7020d7e5
	cmp      r2, #0                   ; 022478FC 000052e3
	beq      .loc_0224798C            ; 02247900 2100000a
	ldrsb    r7, [r7, #0x6e]          ; 02247904 de76d7e1
	cmp      r7, #0x10                ; 02247908 100057e3
	mullt    r2, r7, r1               ; 0224790C 970102b0
	addlt    r7, r2, #8               ; 02247910 087082b2
	andge    r2, r7, #0xf             ; 02247914 0f2007a2
	mulge    r7, r2, r1               ; 02247918 920107a0
	ldr      r2, [r3]                 ; 0224791C 002093e5
	addge    r7, r7, #0x68            ; 02247920 687087a2
	add      r2, r2, r0               ; 02247924 002082e0
	strb     sb, [r2, #0x4f4]         ; 02247928 f494c2e5
	ldr      r2, [r3]                 ; 0224792C 002093e5
	movlt    r8, r6                   ; 02247930 0680a0b1
	add      r2, r2, r0, lsl #3       ; 02247934 802182e0
	str      r7, [r2, #0x34c]         ; 02247938 4c7382e5
	movge    r8, r4                   ; 0224793C 0480a0a1
	ldr      fp, [r3]                 ; 02247940 00b093e5
	sub      lr, r8, #0x18            ; 02247944 18e048e2
	add      fp, fp, r0, lsl #3       ; 02247948 80b18be0
	sub      r2, r8, #0x30            ; 0224794C 302048e2
	str      r8, [fp, #0x350]         ; 02247950 50838be5
	ldr      r8, [r3]                 ; 02247954 008093e5
	add      ip, r7, #0x10            ; 02247958 10c087e2
	add      r8, r8, r0, lsl #3       ; 0224795C 808188e0
	str      r7, [r8, #0x38c]         ; 02247960 8c7388e5
	ldr      r7, [r3]                 ; 02247964 007093e5
	add      r7, r7, r0, lsl #3       ; 02247968 807187e0
	str      lr, [r7, #0x390]         ; 0224796C 90e387e5
	ldr      r7, [r3]                 ; 02247970 007093e5
	add      r7, r7, r0, lsl #3       ; 02247974 807187e0
	str      ip, [r7, #0x3cc]         ; 02247978 ccc387e5
	ldr      r7, [r3]                 ; 0224797C 007093e5
	add      r7, r7, r0, lsl #3       ; 02247980 807187e0
	str      r2, [r7, #0x3d0]         ; 02247984 d02387e5
	add      r0, r0, #1               ; 02247988 010080e2
.loc_0224798C:
	add      sb, sb, #1               ; 0224798C 019089e2
	cmp      sb, #6                   ; 02247990 060059e3
	ldr      r2, [pc, #0x50]          ; 02247994 50209fe5
	mov      r7, #0x30                ; 02247998 3070a0e3
	blt      .loc_022478F4            ; 0224799C d4ffffba
	ldr      r1, [r2]                 ; 022479A0 001092e5
	mov      r3, #0xf0                ; 022479A4 f030a0e3
	ldr      r0, [r1, #0x504]         ; 022479A8 040591e5
	tst      r0, #0x10                ; 022479AC 100010e3
	beq      .loc_022479D8            ; 022479B0 0800000a
	mov      r0, #0xc0                ; 022479B4 c000a0e3
	str      r0, [r1, #0x40c]         ; 022479B8 0c0481e5
	ldr      r0, [r2]                 ; 022479BC 000092e5
	mov      r1, #0x80                ; 022479C0 8010a0e3
	str      r3, [r0, #0x410]         ; 022479C4 103480e5
	ldr      r0, [r2]                 ; 022479C8 000092e5
	str      r1, [r0, #0x414]         ; 022479CC 141480e5
	ldr      r0, [r2]                 ; 022479D0 000092e5
	str      r3, [r0, #0x418]         ; 022479D4 183480e5
.loc_022479D8:
	ldr      r0, [r2]                 ; 022479D8 000092e5
	str      r7, [r0, #0x41c]         ; 022479DC 1c7480e5
	ldr      r0, [r2]                 ; 022479E0 000092e5
	str      r3, [r0, #0x420]         ; 022479E4 203480e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022479E8 f88fbde8
	.word    0x0225F900          ; 022479EC
	.word    0x0225FB7C          ; 022479F0


BattleSub_022479F4::
; Leaf function (calls nothing)
; arm at 0x022479F4, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x24]          ; 022479F4 24309fe5
	ldr      ip, [pc, #0x24]          ; 022479F8 24c09fe5
	ldr      r2, [r3]                 ; 022479FC 002093e5
	str      ip, [r2, #0x4fc]         ; 02247A00 fcc482e5
	ldr      r2, [r3]                 ; 02247A04 002093e5
	add      r2, r2, #0x500           ; 02247A08 052c82e2
	strh     r0, [r2, #0x34]          ; 02247A0C b403c2e1
	ldr      r0, [r3]                 ; 02247A10 000093e5
	add      r0, r0, #0x500           ; 02247A14 050c80e2
	strh     r1, [r0, #0x36]          ; 02247A18 b613c0e1
	bx       lr                       ; 02247A1C 1eff2fe1
	.word    0x0225F900          ; 02247A20
	.word    0x00000514          ; 02247A24


Sub_02247A28::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02247A28, 0xC4 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02247A28 70402de9
	cmp      r1, #0                   ; 02247A2C 000051e3
	mov      r6, #0                   ; 02247A30 0060a0e3
	mov      r2, #0x114               ; 02247A34 452fa0e3
	bne      .loc_02247A90            ; 02247A38 1400001a
	ldr      r5, [pc, #0xa0]          ; 02247A3C a0509fe5
	ldr      r3, [pc, #0xa0]          ; 02247A40 a0309fe5
	mov      r4, r6                   ; 02247A44 0640a0e1
.loc_02247A48:
	ldr      lr, [r3]                 ; 02247A48 00e093e5
	add      r1, lr, r6, lsl #3       ; 02247A4C 86118ee0
	ldr      r1, [r1, #0x34c]         ; 02247A50 4c1391e5
	cmp      r1, #0                   ; 02247A54 000051e3
	beq      .loc_02247A78            ; 02247A58 0600000a
	add      r1, lr, r6               ; 02247A5C 06108ee0
	ldrb     ip, [r1, #0x4f4]         ; 02247A60 f4c4d1e5
	mla      r1, ip, r2, r5           ; 02247A64 9c5221e0
	ldrsb    r1, [r1, #0x6e]          ; 02247A68 de16d1e1
	cmp      r0, r1                   ; 02247A6C 010050e1
	addeq    r1, lr, r6, lsl #2       ; 02247A70 06118e00
	streq    r4, [r1, #0x460]         ; 02247A74 60448105
.loc_02247A78:
	add      r1, r6, #1               ; 02247A78 011086e2
	lsl      r1, r1, #0x10            ; 02247A7C 0118a0e1
	lsr      r6, r1, #0x10            ; 02247A80 2168a0e1
	cmp      r6, #3                   ; 02247A84 030056e3
	blo      .loc_02247A48            ; 02247A88 eeffff3a
	pop      {r4, r5, r6, pc}         ; 02247A8C 7080bde8
.loc_02247A90:
	ldr      lr, [pc, #0x4c]          ; 02247A90 4ce09fe5
	ldr      r3, [pc, #0x4c]          ; 02247A94 4c309fe5
	mov      ip, r6                   ; 02247A98 06c0a0e1
.loc_02247A9C:
	ldr      r5, [r3]                 ; 02247A9C 005093e5
	add      r1, r5, r6, lsl #3       ; 02247AA0 861185e0
	ldr      r1, [r1, #0x364]         ; 02247AA4 641391e5
	cmp      r1, #0                   ; 02247AA8 000051e3
	beq      .loc_02247ACC            ; 02247AAC 0600000a
	add      r1, r5, r6               ; 02247AB0 061085e0
	ldrb     r4, [r1, #0x4f7]         ; 02247AB4 f744d1e5
	mla      r1, r4, r2, lr           ; 02247AB8 94e221e0
	ldrsb    r1, [r1, #0x6e]          ; 02247ABC de16d1e1
	cmp      r0, r1                   ; 02247AC0 010050e1
	addeq    r1, r5, r6, lsl #2       ; 02247AC4 06118500
	streq    ip, [r1, #0x46c]         ; 02247AC8 6cc48105
.loc_02247ACC:
	add      r1, r6, #1               ; 02247ACC 011086e2
	lsl      r1, r1, #0x10            ; 02247AD0 0118a0e1
	lsr      r6, r1, #0x10            ; 02247AD4 2168a0e1
	cmp      r6, #5                   ; 02247AD8 050056e3
	blo      .loc_02247A9C            ; 02247ADC eeffff3a
	pop      {r4, r5, r6, pc}         ; 02247AE0 7080bde8
	.word    0x0225FB7C          ; 02247AE4
	.word    0x0225F900          ; 02247AE8


Strlen_02247AEC::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02247AEC, 0x40 bytes, class: strlen
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x34]          ; 02247AEC 34009fe5
	mov      r1, #0                   ; 02247AF0 0010a0e3
	ldr      r2, [r0]                 ; 02247AF4 002090e5
.loc_02247AF8:
	add      r0, r2, r1, lsl #2       ; 02247AF8 010182e0
	ldr      r0, [r0, #0x460]         ; 02247AFC 600490e5
	cmp      r0, #0                   ; 02247B00 000050e3
	movge    r0, #1                   ; 02247B04 0100a0a3
	bxge     lr                       ; 02247B08 1eff2fa1
	add      r0, r1, #1               ; 02247B0C 010081e2
	lsl      r0, r0, #0x10            ; 02247B10 0008a0e1
	lsr      r1, r0, #0x10            ; 02247B14 2018a0e1
	cmp      r1, #8                   ; 02247B18 080051e3
	blo      .loc_02247AF8            ; 02247B1C f5ffff3a
	mov      r0, #0                   ; 02247B20 0000a0e3
	bx       lr                       ; 02247B24 1eff2fe1
	.word    0x0225F900          ; 02247B28


UnitPanelsBusy::
; Leaf function (calls nothing)
; arm at 0x02247B2C, 0x50 bytes
; called from 6 known site(s)
	.arm
	ldr      r0, [pc, #0x44]          ; 02247B2C 44009fe5
	ldr      r0, [r0]                 ; 02247B30 000090e5
	ldr      r0, [r0, #0x4fc]         ; 02247B34 fc0490e5
	cmp      r0, #0x1f4               ; 02247B38 7d0f50e3
	bgt      .loc_02247B50            ; 02247B3C 030000ca
	bge      .loc_02247B68            ; 02247B40 080000aa
	cmp      r0, #0                   ; 02247B44 000050e3
	beq      .loc_02247B68            ; 02247B48 0600000a
	b        .loc_02247B70            ; 02247B4C 070000ea
.loc_02247B50:
	cmp      r0, #0x258               ; 02247B50 960f50e3
	bgt      .loc_02247B60            ; 02247B54 010000ca
	beq      .loc_02247B68            ; 02247B58 0200000a
	b        .loc_02247B70            ; 02247B5C 030000ea
.loc_02247B60:
	cmp      r0, #0x4b0               ; 02247B60 4b0e50e3
	bne      .loc_02247B70            ; 02247B64 0100001a
.loc_02247B68:
	mov      r0, #0                   ; 02247B68 0000a0e3
	bx       lr                       ; 02247B6C 1eff2fe1
.loc_02247B70:
	mov      r0, #1                   ; 02247B70 0100a0e3
	bx       lr                       ; 02247B74 1eff2fe1
	.word    0x0225F900          ; 02247B78


BattleSub_02247B7C::
; Leaf function (calls nothing)
; arm at 0x02247B7C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02247B7C 14009fe5
	ldr      r0, [r0]                 ; 02247B80 000090e5
	ldr      r0, [r0, #0x500]         ; 02247B84 000590e5
	cmp      r0, #0                   ; 02247B88 000050e3
	movne    r0, #1                   ; 02247B8C 0100a013
	moveq    r0, #0                   ; 02247B90 0000a003
	bx       lr                       ; 02247B94 1eff2fe1
	.word    0x0225F900          ; 02247B98


BattleHpMpBarRetargetB::
; Uses multiply instructions
; Contains a loop
; arm at 0x02247B9C, 0x2D4 bytes
; calls: UnitGetMood
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02247B9C f84f2de9
	ldr      fp, [pc, #0x2b8]         ; 02247BA0 b8b29fe5
	ldr      r5, [pc, #0x2b8]         ; 02247BA4 b8529fe5
	mov      sl, #0                   ; 02247BA8 00a0a0e3
	mvn      r4, #0                   ; 02247BAC 0040e0e3
.loc_02247BB0:
	lsl      sb, sl, #1               ; 02247BB0 8a90a0e1
	ldr      r1, [r5]                 ; 02247BB4 001095e5
	add      r0, r1, sb, lsl #2       ; 02247BB8 090181e0
	ldr      r0, [r0, #0x424]         ; 02247BBC 240490e5
	cmp      r0, r4                   ; 02247BC0 040050e1
	beq      .loc_02247D24            ; 02247BC4 5600000a
	add      r1, r1, sl               ; 02247BC8 0a1081e0
	ldrb     r3, [r1, #0x4f4]         ; 02247BCC f434d1e5
	ldr      r1, [pc, #0x290]         ; 02247BD0 90129fe5
	mov      r2, #0x114               ; 02247BD4 452fa0e3
	mla      r1, r3, r2, r1           ; 02247BD8 931221e0
	cmp      r0, r4                   ; 02247BDC 040050e1
	ldr      r8, [r1, #0x34]          ; 02247BE0 348091e5
	ldrsh    r7, [r1, #0x3c]          ; 02247BE4 fc73d1e1
	beq      .loc_02247C60            ; 02247BE8 1c00000a
	bl       Sub_0209AD9C             ; 02247BEC 6a4cf9eb
	cmp      r0, r8                   ; 02247BF0 080050e1
	beq      .loc_02247C60            ; 02247BF4 1900000a
	sub      r0, r0, r8               ; 02247BF8 080040e0
	bl       FloatFromS32             ; 02247BFC 2b70f7eb
	mov      r1, r0                   ; 02247C00 0010a0e1
	ldr      r0, [pc, #0x260]         ; 02247C04 60029fe5
	bl       FloatMul                 ; 02247C08 b272f7eb
	mov      r6, r0                   ; 02247C0C 0060a0e1
	mov      r1, #0                   ; 02247C10 0010a0e3
	bl       FloatGt                  ; 02247C14 a26ff7eb
	mov      r1, r6                   ; 02247C18 0610a0e1
	mov      r0, fp                   ; 02247C1C 0b00a0e1
	bls      .loc_02247C38            ; 02247C20 0400009a
	bl       FloatMul                 ; 02247C24 ab72f7eb
	mov      r1, r0                   ; 02247C28 0010a0e1
	mov      r0, #0x3f000000          ; 02247C2C 3f04a0e3
	bl       FloatAdd                 ; 02247C30 2073f7eb
	b        .loc_02247C44            ; 02247C34 020000ea
.loc_02247C38:
	bl       FloatMul                 ; 02247C38 a672f7eb
	mov      r1, #0x3f000000          ; 02247C3C 3f14a0e3
	bl       FloatSub                 ; 02247C40 a873f7eb
.loc_02247C44:
	bl       FloatToS32               ; 02247C44 c371f7eb
	mov      r1, r8                   ; 02247C48 0810a0e1
	mov      r2, r0                   ; 02247C4C 0020a0e1
	ldr      r0, [r5]                 ; 02247C50 000095e5
	add      r0, r0, sb, lsl #2       ; 02247C54 090180e0
	ldr      r0, [r0, #0x424]         ; 02247C58 240490e5
	bl       BarSet                   ; 02247C5C 0c4cf9eb
.loc_02247C60:
	ldr      r0, [r5]                 ; 02247C60 000095e5
	add      r0, r0, sb, lsl #2       ; 02247C64 090180e0
	ldr      r0, [r0, #0x428]         ; 02247C68 280490e5
	cmp      r0, r4                   ; 02247C6C 040050e1
	beq      .loc_02247CF0            ; 02247C70 1e00000a
	bl       Sub_0209AD9C             ; 02247C74 484cf9eb
	lsl      r0, r0, #0x10            ; 02247C78 0008a0e1
	asr      r0, r0, #0x10            ; 02247C7C 4008a0e1
	cmp      r0, r7                   ; 02247C80 070050e1
	beq      .loc_02247CF0            ; 02247C84 1900000a
	sub      r0, r0, r7               ; 02247C88 070040e0
	bl       FloatFromS32             ; 02247C8C 0770f7eb
	mov      r1, r0                   ; 02247C90 0010a0e1
	ldr      r0, [pc, #0x1d0]         ; 02247C94 d0019fe5
	bl       FloatMul                 ; 02247C98 8e72f7eb
	mov      r6, r0                   ; 02247C9C 0060a0e1
	mov      r1, #0                   ; 02247CA0 0010a0e3
	bl       FloatGt                  ; 02247CA4 7e6ff7eb
	mov      r1, r6                   ; 02247CA8 0610a0e1
	mov      r0, fp                   ; 02247CAC 0b00a0e1
	bls      .loc_02247CC8            ; 02247CB0 0400009a
	bl       FloatMul                 ; 02247CB4 8772f7eb
	mov      r1, r0                   ; 02247CB8 0010a0e1
	mov      r0, #0x3f000000          ; 02247CBC 3f04a0e3
	bl       FloatAdd                 ; 02247CC0 fc72f7eb
	b        .loc_02247CD4            ; 02247CC4 020000ea
.loc_02247CC8:
	bl       FloatMul                 ; 02247CC8 8272f7eb
	mov      r1, #0x3f000000          ; 02247CCC 3f14a0e3
	bl       FloatSub                 ; 02247CD0 8473f7eb
.loc_02247CD4:
	bl       FloatToS32               ; 02247CD4 9f71f7eb
	mov      r1, r7                   ; 02247CD8 0710a0e1
	mov      r2, r0                   ; 02247CDC 0020a0e1
	ldr      r0, [r5]                 ; 02247CE0 000095e5
	add      r0, r0, sb, lsl #2       ; 02247CE4 090180e0
	ldr      r0, [r0, #0x428]         ; 02247CE8 280490e5
	bl       BarSet                   ; 02247CEC e84bf9eb
.loc_02247CF0:
	ldr      r0, [r5]                 ; 02247CF0 000095e5
	mov      r1, #0x114               ; 02247CF4 451fa0e3
	add      r0, r0, sl               ; 02247CF8 0a0080e0
	ldrb     r2, [r0, #0x4f4]         ; 02247CFC f424d0e5
	ldr      r0, [pc, #0x160]         ; 02247D00 60019fe5
	mla      r0, r2, r1, r0           ; 02247D04 920120e0
	bl       UnitGetMood              ; 02247D08 ebdaffeb
	ldr      r2, [r5]                 ; 02247D0C 002095e5
	mov      r1, r0                   ; 02247D10 0010a0e1
	add      r0, sl, #0x12            ; 02247D14 12008ae2
	add      r2, r2, #0x268           ; 02247D18 9a2f82e2
	add      r0, r2, r0, lsl #2       ; 02247D1C 000182e0
	bl       Sub_020CA930             ; 02247D20 020bfaeb
.loc_02247D24:
	add      r0, sl, #1               ; 02247D24 01008ae2
	lsl      r0, r0, #0x10            ; 02247D28 0008a0e1
	asr      sl, r0, #0x10            ; 02247D2C 40a8a0e1
	cmp      sl, #3                   ; 02247D30 03005ae3
	blt      .loc_02247BB0            ; 02247D34 9dffffba
	ldr      r6, [pc, #0x120]         ; 02247D38 20619fe5
	ldr      r8, [pc, #0x124]         ; 02247D3C 24819fe5
	ldr      r5, [pc, #0x11c]         ; 02247D40 1c519fe5
	mov      fp, #0x3f000000          ; 02247D44 3fb4a0e3
	mov      sb, #0                   ; 02247D48 0090a0e3
	mvn      r4, #0                   ; 02247D4C 0040e0e3
.loc_02247D50:
	ldr      r1, [r5]                 ; 02247D50 001095e5
	add      r0, r1, sb, lsl #2       ; 02247D54 090181e0
	ldr      r0, [r0, #0x43c]         ; 02247D58 3c0490e5
	cmp      r0, r4                   ; 02247D5C 040050e1
	beq      .loc_02247E1C            ; 02247D60 2d00000a
	add      r1, r1, sb               ; 02247D64 091081e0
	ldrb     r2, [r1, #0x4f7]         ; 02247D68 f724d1e5
	mov      r1, #0x114               ; 02247D6C 451fa0e3
	cmp      r0, r4                   ; 02247D70 040050e1
	mla      r1, r2, r1, r8           ; 02247D74 928121e0
	ldr      sl, [r1, #0x34]          ; 02247D78 34a091e5
	beq      .loc_02247DEC            ; 02247D7C 1a00000a
	bl       Sub_0209AD9C             ; 02247D80 054cf9eb
	sub      r0, r0, sl               ; 02247D84 0a0040e0
	bl       FloatFromS32             ; 02247D88 c86ff7eb
	mov      r1, r0                   ; 02247D8C 0010a0e1
	ldr      r0, [pc, #0xd4]          ; 02247D90 d4009fe5
	bl       FloatMul                 ; 02247D94 4f72f7eb
	mov      r7, r0                   ; 02247D98 0070a0e1
	mov      r1, #0                   ; 02247D9C 0010a0e3
	bl       FloatGt                  ; 02247DA0 3f6ff7eb
	mov      r0, r6                   ; 02247DA4 0600a0e1
	mov      r1, r7                   ; 02247DA8 0710a0e1
	bls      .loc_02247DC4            ; 02247DAC 0400009a
	bl       FloatMul                 ; 02247DB0 4872f7eb
	mov      r1, r0                   ; 02247DB4 0010a0e1
	mov      r0, fp                   ; 02247DB8 0b00a0e1
	bl       FloatAdd                 ; 02247DBC bd72f7eb
	b        .loc_02247DD0            ; 02247DC0 020000ea
.loc_02247DC4:
	bl       FloatMul                 ; 02247DC4 4372f7eb
	mov      r1, fp                   ; 02247DC8 0b10a0e1
	bl       FloatSub                 ; 02247DCC 4573f7eb
.loc_02247DD0:
	bl       FloatToS32               ; 02247DD0 6071f7eb
	mov      r1, sl                   ; 02247DD4 0a10a0e1
	mov      r2, r0                   ; 02247DD8 0020a0e1
	ldr      r0, [r5]                 ; 02247DDC 000095e5
	add      r0, r0, sb, lsl #2       ; 02247DE0 090180e0
	ldr      r0, [r0, #0x43c]         ; 02247DE4 3c0490e5
	bl       BarSet                   ; 02247DE8 a94bf9eb
.loc_02247DEC:
	ldr      r0, [r5]                 ; 02247DEC 000095e5
	add      r0, r0, sb               ; 02247DF0 090080e0
	ldrb     r1, [r0, #0x4f7]         ; 02247DF4 f714d0e5
	mov      r0, #0x114               ; 02247DF8 450fa0e3
	mla      r0, r1, r0, r8           ; 02247DFC 918020e0
	bl       UnitGetMood              ; 02247E00 addaffeb
	ldr      r2, [r5]                 ; 02247E04 002095e5
	mov      r1, r0                   ; 02247E08 0010a0e1
	add      r2, r2, #0x268           ; 02247E0C 9a2f82e2
	add      r0, sb, #0x15            ; 02247E10 150089e2
	add      r0, r2, r0, lsl #2       ; 02247E14 000182e0
	bl       Sub_020CA930             ; 02247E18 c40afaeb
.loc_02247E1C:
	add      r0, sb, #1               ; 02247E1C 010089e2
	lsl      r0, r0, #0x10            ; 02247E20 0008a0e1
	asr      sb, r0, #0x10            ; 02247E24 4098a0e1
	cmp      sb, #5                   ; 02247E28 050059e3
	blt      .loc_02247D50            ; 02247E2C c7ffffba
	mov      r3, #0                   ; 02247E30 0030a0e3
	ldr      r1, [pc, #0x28]          ; 02247E34 28109fe5
	mov      r4, r3                   ; 02247E38 0340a0e1
.loc_02247E3C:
	add      r0, r4, #1               ; 02247E3C 010084e2
	ldr      r2, [r1]                 ; 02247E40 002091e5
	lsl      r0, r0, #0x10            ; 02247E44 0008a0e1
	add      r2, r2, r4               ; 02247E48 042082e0
	asr      r4, r0, #0x10            ; 02247E4C 4048a0e1
	strb     r3, [r2, #0x526]         ; 02247E50 2635c2e5
	cmp      r4, #8                   ; 02247E54 080054e3
	blt      .loc_02247E3C            ; 02247E58 f7ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02247E5C f88fbde8
	.word    0x45800000          ; 02247E60
	.word    0x0225F900          ; 02247E64
	.word    0x0225FB7C          ; 02247E68
	.word    0x3C23D70A          ; 02247E6C


BattleSub_02247E70::
; Leaf function (calls nothing)
; arm at 0x02247E70, 0x50 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x44]          ; 02247E70 44109fe5
	ldr      r2, [r1]                 ; 02247E74 002091e5
	ldr      r1, [r2, #0x500]         ; 02247E78 001592e5
	cmp      r1, #0                   ; 02247E7C 000051e3
	moveq    r1, #0x64                ; 02247E80 6410a003
	streq    r1, [r2, #0x500]         ; 02247E84 00158205
	ldr      r1, [pc, #0x2c]          ; 02247E88 2c109fe5
	ldr      r2, [r1]                 ; 02247E8C 002091e5
	ldr      r1, [r2, #0x500]         ; 02247E90 001592e5
	cmp      r1, #0xc8                ; 02247E94 c80051e3
	moveq    r1, #1                   ; 02247E98 0110a003
	strbeq   r1, [r2, #0x518]         ; 02247E9C 1815c205
	ldr      r1, [pc, #0x14]          ; 02247EA0 14109fe5
	mov      r2, #0x1f                ; 02247EA4 1f20a0e3
	ldr      r3, [r1]                 ; 02247EA8 003091e5
	strb     r0, [r3, #0x519]         ; 02247EAC 1905c3e5
	ldr      r0, [r1]                 ; 02247EB0 000091e5
	strb     r2, [r0, #0x51d]         ; 02247EB4 1d25c0e5
	bx       lr                       ; 02247EB8 1eff2fe1
	.word    0x0225F900          ; 02247EBC


BattleSub_02247EC0::
; Leaf function (calls nothing)
; arm at 0x02247EC0, 0x44 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x38]          ; 02247EC0 38109fe5
	ldr      r2, [r1]                 ; 02247EC4 002091e5
	ldr      r1, [r2, #0x500]         ; 02247EC8 001592e5
	cmp      r1, #0                   ; 02247ECC 000051e3
	moveq    r1, #0x190               ; 02247ED0 191ea003
	streq    r1, [r2, #0x500]         ; 02247ED4 00158205
	ldr      r1, [pc, #0x20]          ; 02247ED8 20109fe5
	ldr      r2, [r1]                 ; 02247EDC 002091e5
	ldr      r1, [r2, #0x500]         ; 02247EE0 001592e5
	cmp      r1, #0x1f4               ; 02247EE4 7d0f51e3
	moveq    r1, #1                   ; 02247EE8 0110a003
	strbeq   r1, [r2, #0x518]         ; 02247EEC 1815c205
	ldr      r1, [pc, #8]             ; 02247EF0 08109fe5
	ldr      r1, [r1]                 ; 02247EF4 001091e5
	strb     r0, [r1, #0x519]         ; 02247EF8 1905c1e5
	bx       lr                       ; 02247EFC 1eff2fe1
	.word    0x0225F900          ; 02247F00


BattleSub_02247F04::
; Leaf function (calls nothing)
; arm at 0x02247F04, 0x48 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x38]          ; 02247F04 38109fe5
	ldr      r3, [r1]                 ; 02247F08 003091e5
	ldr      r2, [r3, #0x500]         ; 02247F0C 002593e5
	cmp      r2, #0                   ; 02247F10 000052e3
	moveq    r2, #0x3e8               ; 02247F14 fa2fa003
	streq    r2, [r3, #0x500]         ; 02247F18 00258305
	ldreq    r1, [r1]                 ; 02247F1C 00109105
	strbeq   r0, [r1, #0x51f]         ; 02247F20 1f05c105
	ldr      r1, [pc, #0x18]          ; 02247F24 18109fe5
	ldr      r0, [pc, #0x18]          ; 02247F28 18009fe5
	ldr      r2, [r1]                 ; 02247F2C 002091e5
	ldr      r1, [r2, #0x500]         ; 02247F30 001592e5
	cmp      r1, r0                   ; 02247F34 000051e1
	moveq    r0, #1                   ; 02247F38 0100a003
	strbeq   r0, [r2, #0x518]         ; 02247F3C 1805c205
	bx       lr                       ; 02247F40 1eff2fe1
	.word    0x0225F900          ; 02247F44
	.word    0x0000044C          ; 02247F48


BattleSub_02247F4C::
; Leaf function (calls nothing)
; arm at 0x02247F4C, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02247F4C 08109fe5
	ldr      r1, [r1]                 ; 02247F50 001091e5
	strb     r0, [r1, #0x51d]         ; 02247F54 1d05c1e5
	bx       lr                       ; 02247F58 1eff2fe1
	.word    0x0225F900          ; 02247F5C


BattleSub_02247F60::
; General logic (not yet identified)
; arm at 0x02247F60, 0xC4 bytes
; calls: Sub_0225EAFC
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02247F60 30402de9
	sub      sp, sp, #0xc             ; 02247F64 0cd04de2
	mov      r4, #0                   ; 02247F68 0040a0e3
	mov      r0, r4                   ; 02247F6C 0400a0e1
	mov      r1, #5                   ; 02247F70 0510a0e3
	mov      r2, #0x3a                ; 02247F74 3a20a0e3
	mov      r3, #0x64                ; 02247F78 6430a0e3
	str      r4, [sp]                 ; 02247F7C 00408de5
	bl       BlendSetPercent          ; 02247F80 cfdff8eb
	mov      r0, #0x20                ; 02247F84 2000a0e3
	str      r0, [sp]                 ; 02247F88 00008de5
	mov      r0, #0x18                ; 02247F8C 1800a0e3
	str      r0, [sp, #4]             ; 02247F90 04008de5
	mov      r0, r4                   ; 02247F94 0400a0e1
	mov      r1, r4                   ; 02247F98 0410a0e1
	mov      r2, r4                   ; 02247F9C 0420a0e1
	mov      r3, r4                   ; 02247FA0 0430a0e1
	str      r4, [sp, #8]             ; 02247FA4 08408de5
	bl       GfxDrawClipped           ; 02247FA8 51d5f8eb
	ldr      r5, [pc, #0x6c]          ; 02247FAC 6c509fe5
	ldr      r1, [r5]                 ; 02247FB0 001095e5
	ldr      r0, [r1, #0x504]         ; 02247FB4 040591e5
	tst      r0, #4                   ; 02247FB8 040010e3
	beq      .loc_02247FF8            ; 02247FBC 0d00000a
	add      r0, r1, #0x500           ; 02247FC0 050c81e2
	ldrsh    r0, [r0, #0x42]          ; 02247FC4 f204d0e1
	cmp      r0, #0                   ; 02247FC8 000050e3
	beq      .loc_02247FE4            ; 02247FCC 0400000a
	mov      r0, #0xec                ; 02247FD0 ec00a0e3
	bl       Sub_020881FC             ; 02247FD4 8800f9eb
	ldr      r0, [r5]                 ; 02247FD8 000095e5
	add      r0, r0, #0x500           ; 02247FDC 050c80e2
	strh     r4, [r0, #0x42]          ; 02247FE0 b244c0e1
.loc_02247FE4:
	ldr      r0, [pc, #0x34]          ; 02247FE4 34009fe5
	ldr      r1, [r0]                 ; 02247FE8 001090e5
	ldr      r0, [r1, #0x504]         ; 02247FEC 040591e5
	bic      r0, r0, #4               ; 02247FF0 0400c0e3
	str      r0, [r1, #0x504]         ; 02247FF4 040581e5
.loc_02247FF8:
	ldr      r0, [pc, #0x20]          ; 02247FF8 20009fe5
	mov      r2, #0                   ; 02247FFC 0020a0e3
	ldr      r1, [r0]                 ; 02248000 001090e5
	str      r2, [r1, #0x500]         ; 02248004 002581e5
	ldr      r0, [r0]                 ; 02248008 000090e5
	add      r0, r0, #0x500           ; 0224800C 050c80e2
	strh     r2, [r0, #0x22]          ; 02248010 b222c0e1
	bl       Sub_0225EAFC             ; 02248014 b85a00eb
	add      sp, sp, #0xc             ; 02248018 0cd08de2
	pop      {r4, r5, pc}             ; 0224801C 3080bde8
	.word    0x0225F900          ; 02248020


BattleSub_02248024::
; Leaf function (calls nothing)
; arm at 0x02248024, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02248024 14009fe5
	ldr      r1, [r0]                 ; 02248028 001090e5
	ldr      r0, [r1, #0x500]         ; 0224802C 000591e5
	cmp      r0, #0                   ; 02248030 000050e3
	ldrbeq   r0, [r1, #0x519]         ; 02248034 1905d105
	movne    r0, #0xff                ; 02248038 ff00a013
	bx       lr                       ; 0224803C 1eff2fe1
	.word    0x0225F900          ; 02248040


BattleSub_02248044::
; Leaf function (calls nothing)
; arm at 0x02248044, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 02248044 0c109fe5
	ldr      r1, [r1]                 ; 02248048 001091e5
	add      r1, r1, #0x500           ; 0224804C 051c81e2
	strh     r0, [r1, #0x22]          ; 02248050 b202c1e1
	bx       lr                       ; 02248054 1eff2fe1
	.word    0x0225F900          ; 02248058


BattleSub_0224805C::
; Leaf function (calls nothing)
; arm at 0x0224805C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 0224805C 10109fe5
	mov      r0, #1                   ; 02248060 0100a0e3
	ldr      r1, [r1]                 ; 02248064 001091e5
	add      r1, r1, #0x500           ; 02248068 051c81e2
	strh     r0, [r1, #0x40]          ; 0224806C b004c1e1
	bx       lr                       ; 02248070 1eff2fe1
	.word    0x0225F900          ; 02248074


BattleSub_02248078::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02248078, 0x13C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02248078 70402de9
	mov      r5, #0                   ; 0224807C 0050a0e3
	ldr      r4, [pc, #0x124]         ; 02248080 24419fe5
	mov      r2, r5                   ; 02248084 0520a0e1
	mvn      r1, #0                   ; 02248088 0010e0e3
.loc_0224808C:
	ldr      r0, [r4]                 ; 0224808C 000094e5
	add      r0, r0, r2, lsl #2       ; 02248090 020180e0
	str      r1, [r0, #0x268]         ; 02248094 681280e5
	ldr      r0, [r4]                 ; 02248098 000094e5
	add      r0, r0, r2, lsl #2       ; 0224809C 020180e0
	add      r2, r2, #1               ; 022480A0 012082e2
	str      r1, [r0, #0x460]         ; 022480A4 601480e5
	cmp      r2, #0x25                ; 022480A8 250052e3
	blt      .loc_0224808C            ; 022480AC f6ffffba
	mov      r2, #0                   ; 022480B0 0020a0e3
	mvn      r1, #0                   ; 022480B4 0010e0e3
.loc_022480B8:
	ldr      r0, [r4]                 ; 022480B8 000094e5
	add      r0, r0, r2, lsl #2       ; 022480BC 020180e0
	add      r2, r2, #1               ; 022480C0 012082e2
	str      r1, [r0, #0x424]         ; 022480C4 241480e5
	cmp      r2, #0xf                 ; 022480C8 0f0052e3
	blt      .loc_022480B8            ; 022480CC f9ffffba
	mov      r2, #0                   ; 022480D0 0020a0e3
	mvn      r1, #0                   ; 022480D4 0010e0e3
.loc_022480D8:
	ldr      r0, [r4]                 ; 022480D8 000094e5
	add      r0, r0, r2, lsl #2       ; 022480DC 020180e0
	add      r2, r2, #1               ; 022480E0 012082e2
	str      r1, [r0, #0x248]         ; 022480E4 481280e5
	cmp      r2, #8                   ; 022480E8 080052e3
	blt      .loc_022480D8            ; 022480EC f9ffffba
	ldr      r0, [r4]                 ; 022480F0 000094e5
	mov      r2, #0x32                ; 022480F4 3220a0e3
	str      r5, [r0, #0x4fc]         ; 022480F8 fc5480e5
	ldr      r0, [r4]                 ; 022480FC 000094e5
	ldr      r3, [pc, #0xa8]          ; 02248100 a8309fe5
	str      r5, [r0, #0x504]         ; 02248104 045580e5
	ldr      r0, [r4]                 ; 02248108 000094e5
	mov      r1, #0x100               ; 0224810C 011ca0e3
	str      r5, [r0, #0x500]         ; 02248110 005580e5
	ldr      r0, [r4]                 ; 02248114 000094e5
	strb     r2, [r0, #0x51b]         ; 02248118 1b25c0e5
	ldr      r0, [r4]                 ; 0224811C 000094e5
	mov      r2, #4                   ; 02248120 0420a0e3
	strb     r5, [r0, #0x51c]         ; 02248124 1c55c0e5
	ldr      r0, [r4]                 ; 02248128 000094e5
	add      r0, r0, #0x500           ; 0224812C 050c80e2
	strh     r5, [r0, #0x22]          ; 02248130 b252c0e1
	ldr      r0, [r3]                 ; 02248134 000093e5
	bl       HeapAlloc                ; 02248138 6381f7eb
	movs     r6, r0                   ; 0224813C 0060b0e1
	beq      .loc_02248148            ; 02248140 0000000a
	bl       AllocCountInc            ; 02248144 f3c7f8eb
.loc_02248148:
	ldr      r0, [r4]                 ; 02248148 000094e5
	mov      r1, #0                   ; 0224814C 0010a0e3
	str      r6, [r0, #0x53c]         ; 02248150 3c6580e5
	ldr      r0, [r4]                 ; 02248154 000094e5
	add      r0, r0, #0x500           ; 02248158 050c80e2
	strh     r1, [r0, #0x2e]          ; 0224815C be12c0e1
	ldr      r0, [r4]                 ; 02248160 000094e5
	add      r0, r0, #0x500           ; 02248164 050c80e2
	strh     r1, [r0, #0x30]          ; 02248168 b013c0e1
	ldr      r0, [r4]                 ; 0224816C 000094e5
	add      r0, r0, #0x500           ; 02248170 050c80e2
	strh     r1, [r0, #0x32]          ; 02248174 b213c0e1
.loc_02248178:
	ldr      r0, [r4]                 ; 02248178 000094e5
	add      r0, r0, r1               ; 0224817C 010080e0
	add      r1, r1, #1               ; 02248180 011081e2
	strb     r5, [r0, #0x526]         ; 02248184 2655c0e5
	cmp      r1, #8                   ; 02248188 080051e3
	blt      .loc_02248178            ; 0224818C f9ffffba
	ldr      r0, [r4]                 ; 02248190 000094e5
	add      r0, r0, #0x500           ; 02248194 050c80e2
	strh     r5, [r0, #0x40]          ; 02248198 b054c0e1
	ldr      r0, [r4]                 ; 0224819C 000094e5
	add      r0, r0, #0x500           ; 022481A0 050c80e2
	strh     r5, [r0, #0x42]          ; 022481A4 b254c0e1
	pop      {r4, r5, r6, pc}         ; 022481A8 7080bde8
	.word    0x0225F900          ; 022481AC
	.word    0x02173614          ; 022481B0


BattleSub_022481B4::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022481B4, 0x144 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022481B4 70402de9
	ldr      r4, [pc, #0x130]         ; 022481B8 30419fe5
	mov      r5, #0                   ; 022481BC 0050a0e3
	ldr      r1, [r4]                 ; 022481C0 001094e5
	ldr      r0, [r1, #0x504]         ; 022481C4 040591e5
	tst      r0, #4                   ; 022481C8 040010e3
	bicne    r0, r0, #4               ; 022481CC 0400c013
	strne    r0, [r1, #0x504]         ; 022481D0 04058115
	ldr      r0, [r4]                 ; 022481D4 000094e5
	add      r0, r0, #0x500           ; 022481D8 050c80e2
	ldrsh    r0, [r0, #0x42]          ; 022481DC f204d0e1
	cmp      r0, #0                   ; 022481E0 000050e3
	beq      .loc_022481FC            ; 022481E4 0400000a
	mov      r0, #0xec                ; 022481E8 ec00a0e3
	bl       ImageFree                ; 022481EC d5fff8eb
	ldr      r0, [r4]                 ; 022481F0 000094e5
	add      r0, r0, #0x500           ; 022481F4 050c80e2
	strh     r5, [r0, #0x42]          ; 022481F8 b254c0e1
.loc_022481FC:
	ldr      r1, [r4]                 ; 022481FC 001094e5
	mov      r6, #0                   ; 02248200 0060a0e3
	add      r2, r1, #0x268           ; 02248204 9a2f81e2
	mov      r0, r6                   ; 02248208 0600a0e1
	mov      r1, #0x24                ; 0224820C 2410a0e3
	bl       Sub_020CA888             ; 02248210 9c09faeb
.loc_02248214:
	ldr      r0, [r4]                 ; 02248214 000094e5
	add      r0, r0, #0x24            ; 02248218 240080e2
	add      r0, r0, #0x400           ; 0224821C 010b80e2
	add      r0, r0, r6, lsl #2       ; 02248220 060180e0
	bl       Sub_020CA9B0             ; 02248224 e109faeb
	add      r0, r6, #1               ; 02248228 010086e2
	lsl      r0, r0, #0x10            ; 0224822C 0008a0e1
	lsr      r6, r0, #0x10            ; 02248230 2068a0e1
	cmp      r6, #0xf                 ; 02248234 0f0056e3
	blo      .loc_02248214            ; 02248238 f5ffff3a
	mov      r6, #0                   ; 0224823C 0060a0e3
.loc_02248240:
	ldr      r0, [r4]                 ; 02248240 000094e5
	add      r0, r0, #0x248           ; 02248244 920f80e2
	add      r0, r0, r6, lsl #2       ; 02248248 060180e0
	bl       Sub_020CA9D4             ; 0224824C e009faeb
	add      r0, r6, #1               ; 02248250 010086e2
	lsl      r0, r0, #0x10            ; 02248254 0008a0e1
	lsr      r6, r0, #0x10            ; 02248258 2068a0e1
	cmp      r6, #8                   ; 0224825C 080056e3
	blo      .loc_02248240            ; 02248260 f6ffff3a
	ldr      r0, [r4]                 ; 02248264 000094e5
	str      r5, [r0, #0x4fc]         ; 02248268 fc5480e5
	ldr      r0, [r4]                 ; 0224826C 000094e5
	str      r5, [r0, #0x504]         ; 02248270 045580e5
	ldr      r0, [r4]                 ; 02248274 000094e5
	ldr      r6, [r0, #0x53c]         ; 02248278 3c6590e5
	cmp      r6, #0                   ; 0224827C 000056e3
	beq      .loc_022482A4            ; 02248280 0700000a
	beq      .loc_0224828C            ; 02248284 0000000a
	bl       AllocCountDec            ; 02248288 a8c7f8eb
.loc_0224828C:
	ldr      r0, [pc, #0x60]          ; 0224828C 60009fe5
	mov      r1, r6                   ; 02248290 0610a0e1
	ldr      r0, [r0]                 ; 02248294 000090e5
	bl       HeapFree                 ; 02248298 1781f7eb
	ldr      r0, [r4]                 ; 0224829C 000094e5
	str      r5, [r0, #0x53c]         ; 022482A0 3c5580e5
.loc_022482A4:
	ldr      r0, [r4]                 ; 022482A4 000094e5
	mov      r2, #0                   ; 022482A8 0020a0e3
	add      r0, r0, #0x500           ; 022482AC 050c80e2
	strh     r2, [r0, #0x2e]          ; 022482B0 be22c0e1
	ldr      r0, [r4]                 ; 022482B4 000094e5
	add      r0, r0, #0x500           ; 022482B8 050c80e2
	strh     r2, [r0, #0x30]          ; 022482BC b023c0e1
	ldr      r0, [r4]                 ; 022482C0 000094e5
	add      r0, r0, #0x500           ; 022482C4 050c80e2
	strh     r2, [r0, #0x32]          ; 022482C8 b223c0e1
.loc_022482CC:
	add      r0, r2, #1               ; 022482CC 010082e2
	ldr      r1, [r4]                 ; 022482D0 001094e5
	lsl      r0, r0, #0x10            ; 022482D4 0008a0e1
	add      r1, r1, r2               ; 022482D8 021081e0
	lsr      r2, r0, #0x10            ; 022482DC 2028a0e1
	strb     r5, [r1, #0x526]         ; 022482E0 2655c1e5
	cmp      r2, #8                   ; 022482E4 080052e3
	blo      .loc_022482CC            ; 022482E8 f7ffff3a
	pop      {r4, r5, r6, pc}         ; 022482EC 7080bde8
	.word    0x0225F900          ; 022482F0
	.word    0x02173614          ; 022482F4


UnitSub_022482F8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x022482F8, 0x6B4 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 022482F8 f0472de9
	sub      sp, sp, #0x40            ; 022482FC 40d04de2
	; ptr 0x0225F170
	ldr      r8, [pc, #0x698]         ; 02248300 98869fe5
	add      r4, sp, #0               ; 02248304 00408de2
	movs     sl, r3                   ; 02248308 03a0b0e1
	mov      r7, r0                   ; 0224830C 0070a0e1
	mov      r6, r1                   ; 02248310 0160a0e1
	mov      r5, r2                   ; 02248314 0250a0e1
	mov      ip, r4                   ; 02248318 04c0a0e1
	ldm      r8!, {r0, r1, r2, r3}    ; 0224831C 0f00b8e8
	stm      r4!, {r0, r1, r2, r3}    ; 02248320 0f00a4e8
	ldm      r8!, {r0, r1, r2, r3}    ; 02248324 0f00b8e8
	stm      r4!, {r0, r1, r2, r3}    ; 02248328 0f00a4e8
	ldm      r8!, {r0, r1, r2, r3}    ; 0224832C 0f00b8e8
	stm      r4!, {r0, r1, r2, r3}    ; 02248330 0f00a4e8
	ldm      r8, {r0, r1, r2, r3}     ; 02248334 0f0098e8
	stm      r4, {r0, r1, r2, r3}     ; 02248338 0f0084e8
	mov      sb, #0                   ; 0224833C 0090a0e3
	bne      .loc_0224858C            ; 02248340 9100001a
	ldr      r8, [pc, #0x658]         ; 02248344 58869fe5
	mvn      r4, #0                   ; 02248348 0040e0e3
	ldr      r1, [r8]                 ; 0224834C 001098e5
	add      r0, r1, r7, lsl #2       ; 02248350 070181e0
	ldr      r2, [r0, #0x460]         ; 02248354 602490e5
	cmp      r2, #0                   ; 02248358 000052e3
	blt      .loc_0224838C            ; 0224835C 0a0000ba
	add      r1, r1, #0x460           ; 02248360 461e81e2
	ldr      r0, [r1, r7, lsl #2]     ; 02248364 070191e7
	ldr      sb, [ip, r2, lsl #2]     ; 02248368 02919ce7
	add      r0, r0, #1               ; 0224836C 010080e2
	str      r0, [r1, r7, lsl #2]     ; 02248370 070181e7
	ldr      r1, [r8]                 ; 02248374 001098e5
	mov      r0, r4                   ; 02248378 0400a0e1
	add      r2, r1, r7, lsl #2       ; 0224837C 072181e0
	ldr      r1, [r2, #0x460]         ; 02248380 601492e5
	cmp      r1, #0xf                 ; 02248384 0f0051e3
	strgt    r0, [r2, #0x460]         ; 02248388 600482c5
.loc_0224838C:
	ldr      r1, [r8]                 ; 0224838C 001098e5
	add      r0, r7, #0xa             ; 02248390 0a0087e2
	add      r2, r1, #0x2fc           ; 02248394 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248398 801192e7
	add      r1, r1, r6               ; 0224839C 061081e0
	str      r1, [r2, r0, lsl #3]     ; 022483A0 801182e7
	ldr      r1, [r8]                 ; 022483A4 001098e5
	add      r2, r1, #0x300           ; 022483A8 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022483AC 801192e7
	add      r1, r1, r5               ; 022483B0 051081e0
	str      r1, [r2, r0, lsl #3]     ; 022483B4 801182e7
	ldr      r3, [r8]                 ; 022483B8 003098e5
	add      r2, r3, r0, lsl #3       ; 022483BC 802183e0
	ldr      r1, [r2, #0x2fc]         ; 022483C0 fc1292e5
	add      r3, r3, #0x268           ; 022483C4 9a3f83e2
	ldr      r2, [r2, #0x300]         ; 022483C8 002392e5
	add      r0, r3, r0, lsl #2       ; 022483CC 000183e0
	add      r1, sb, r1               ; 022483D0 011089e0
	bl       Sub_020CA8EC             ; 022483D4 4409faeb
	ldr      r1, [r8]                 ; 022483D8 001098e5
	add      r0, r7, #0x12            ; 022483DC 120087e2
	add      r2, r1, #0x2fc           ; 022483E0 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022483E4 801192e7
	add      r1, r1, r6               ; 022483E8 061081e0
	str      r1, [r2, r0, lsl #3]     ; 022483EC 801182e7
	ldr      r1, [r8]                 ; 022483F0 001098e5
	add      r2, r1, #0x300           ; 022483F4 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022483F8 801192e7
	add      r1, r1, r5               ; 022483FC 051081e0
	str      r1, [r2, r0, lsl #3]     ; 02248400 801182e7
	ldr      r3, [r8]                 ; 02248404 003098e5
	add      r2, r3, r0, lsl #3       ; 02248408 802183e0
	ldr      r1, [r2, #0x2fc]         ; 0224840C fc1292e5
	add      r3, r3, #0x268           ; 02248410 9a3f83e2
	ldr      r2, [r2, #0x300]         ; 02248414 002392e5
	add      r0, r3, r0, lsl #2       ; 02248418 000183e0
	add      r1, sb, r1               ; 0224841C 011089e0
	bl       Sub_020CA8EC             ; 02248420 3109faeb
	ldr      r1, [r8]                 ; 02248424 001098e5
	add      r0, r7, #0x1a            ; 02248428 1a0087e2
	add      r2, r1, #0x2fc           ; 0224842C bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248430 801192e7
	add      r1, r1, r6               ; 02248434 061081e0
	str      r1, [r2, r0, lsl #3]     ; 02248438 801182e7
	ldr      r1, [r8]                 ; 0224843C 001098e5
	add      r2, r1, #0x300           ; 02248440 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248444 801192e7
	add      r1, r1, r5               ; 02248448 051081e0
	str      r1, [r2, r0, lsl #3]     ; 0224844C 801182e7
	ldr      r3, [r8]                 ; 02248450 003098e5
	add      r2, r3, r0, lsl #3       ; 02248454 802183e0
	ldr      r1, [r2, #0x2fc]         ; 02248458 fc1292e5
	add      r3, r3, #0x268           ; 0224845C 9a3f83e2
	ldr      r2, [r2, #0x300]         ; 02248460 002392e5
	add      r0, r3, r0, lsl #2       ; 02248464 000183e0
	add      r1, sb, r1               ; 02248468 011089e0
	bl       Sub_020CA8EC             ; 0224846C 1e09faeb
	ldr      r2, [r8]                 ; 02248470 002098e5
	lsl      r5, r7, #1               ; 02248474 8750a0e1
	add      r0, r2, r5, lsl #2       ; 02248478 050182e0
	ldr      r0, [r0, #0x424]         ; 0224847C 240490e5
	cmp      r0, r4                   ; 02248480 040050e1
	beq      .loc_022484A8            ; 02248484 0700000a
	add      r1, r7, #0xa             ; 02248488 0a1087e2
	add      r2, r2, r1, lsl #3       ; 0224848C 812182e0
	ldr      r1, [r2, #0x2fc]         ; 02248490 fc1292e5
	ldr      r2, [r2, #0x300]         ; 02248494 002392e5
	add      r1, r1, #0x10            ; 02248498 101081e2
	add      r1, sb, r1               ; 0224849C 011089e0
	sub      r2, r2, #0x10            ; 022484A0 102042e2
	bl       Sub_0209ADD4             ; 022484A4 4a4af9eb
.loc_022484A8:
	ldr      r2, [r8]                 ; 022484A8 002098e5
	add      r0, r5, #1               ; 022484AC 010085e2
	add      r0, r2, r0, lsl #2       ; 022484B0 000182e0
	ldr      r0, [r0, #0x424]         ; 022484B4 240490e5
	cmp      r0, r4                   ; 022484B8 040050e1
	beq      .loc_022484E0            ; 022484BC 0700000a
	add      r1, r7, #0xa             ; 022484C0 0a1087e2
	add      r2, r2, r1, lsl #3       ; 022484C4 812182e0
	ldr      r1, [r2, #0x2fc]         ; 022484C8 fc1292e5
	ldr      r2, [r2, #0x300]         ; 022484CC 002392e5
	add      r1, r1, #0x10            ; 022484D0 101081e2
	add      r1, sb, r1               ; 022484D4 011089e0
	sub      r2, r2, #8               ; 022484D8 082042e2
	bl       Sub_0209ADD4             ; 022484DC 3c4af9eb
.loc_022484E0:
	ldr      r2, [r8]                 ; 022484E0 002098e5
	add      r0, r2, r7, lsl #2       ; 022484E4 070182e0
	ldr      r0, [r0, #0x248]         ; 022484E8 480290e5
	cmp      r0, r4                   ; 022484EC 040050e1
	beq      .loc_02248514            ; 022484F0 0700000a
	add      r1, r7, #0xa             ; 022484F4 0a1087e2
	add      r2, r2, r1, lsl #3       ; 022484F8 812182e0
	ldr      r1, [r2, #0x2fc]         ; 022484FC fc1292e5
	ldr      r2, [r2, #0x300]         ; 02248500 002392e5
	sub      r1, r1, #0x10            ; 02248504 101041e2
	add      r1, sb, r1               ; 02248508 011089e0
	sub      r2, r2, #0x18            ; 0224850C 182042e2
	bl       Sub_0208D814             ; 02248510 bf14f9eb
.loc_02248514:
	ldr      r1, [r8]                 ; 02248514 001098e5
	ldr      r0, [r1, #0x504]         ; 02248518 040591e5
	tst      r0, #0x10                ; 0224851C 100010e3
	addeq    sp, sp, #0x40            ; 02248520 40d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02248524 f087bd08
	mov      r0, #0xc0                ; 02248528 c000a0e3
	str      r0, [r1, #0x40c]         ; 0224852C 0c0481e5
	ldr      r1, [r8]                 ; 02248530 001098e5
	ldr      r0, [r1, #0x300]         ; 02248534 000391e5
	add      r0, r0, #0x10            ; 02248538 100080e2
	str      r0, [r1, #0x410]         ; 0224853C 100481e5
	ldr      r0, [r8]                 ; 02248540 000098e5
	ldr      r1, [r0, #0x40c]         ; 02248544 0c1490e5
	ldr      r2, [r0, #0x410]         ; 02248548 102490e5
	add      r0, r0, #0x2f0           ; 0224854C 2f0e80e2
	bl       Sub_020CA8EC             ; 02248550 e508faeb
	ldr      r0, [r8]                 ; 02248554 000098e5
	mov      r1, #0x80                ; 02248558 8010a0e3
	str      r1, [r0, #0x414]         ; 0224855C 141480e5
	ldr      r1, [r8]                 ; 02248560 001098e5
	ldr      r0, [r1, #0x300]         ; 02248564 000391e5
	add      r0, r0, #0x10            ; 02248568 100080e2
	str      r0, [r1, #0x418]         ; 0224856C 180481e5
	ldr      r0, [r8]                 ; 02248570 000098e5
	ldr      r1, [r0, #0x414]         ; 02248574 141490e5
	ldr      r2, [r0, #0x418]         ; 02248578 182490e5
	add      r0, r0, #0x2f4           ; 0224857C bd0f80e2
	bl       Sub_020CA8EC             ; 02248580 d908faeb
	add      sp, sp, #0x40            ; 02248584 40d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02248588 f087bde8
.loc_0224858C:
	cmp      sl, #1                   ; 0224858C 01005ae3
	mvn      r4, #0                   ; 02248590 0040e0e3
	ldr      r8, [pc, #0x408]         ; 02248594 08849fe5
	bne      .loc_02248780            ; 02248598 7800001a
	ldr      r1, [r8]                 ; 0224859C 001098e5
	add      r4, r7, #3               ; 022485A0 034087e2
	add      r0, r1, r4, lsl #2       ; 022485A4 040181e0
	ldr      r2, [r0, #0x460]         ; 022485A8 602490e5
	cmp      r2, #0                   ; 022485AC 000052e3
	blt      .loc_022485E0            ; 022485B0 0a0000ba
	add      r1, r1, #0x460           ; 022485B4 461e81e2
	ldr      r0, [r1, r4, lsl #2]     ; 022485B8 040191e7
	ldr      sb, [ip, r2, lsl #2]     ; 022485BC 02919ce7
	add      r0, r0, #1               ; 022485C0 010080e2
	str      r0, [r1, r4, lsl #2]     ; 022485C4 040181e7
	ldr      r1, [r8]                 ; 022485C8 001098e5
	mvn      r0, #0                   ; 022485CC 0000e0e3
	add      r2, r1, r4, lsl #2       ; 022485D0 042181e0
	ldr      r1, [r2, #0x460]         ; 022485D4 601492e5
	cmp      r1, #0xf                 ; 022485D8 0f0051e3
	strgt    r0, [r2, #0x460]         ; 022485DC 600482c5
.loc_022485E0:
	ldr      r0, [r8]                 ; 022485E0 000098e5
	add      sl, r7, #0xd             ; 022485E4 0da087e2
	add      r1, r0, #0x2fc           ; 022485E8 bf1f80e2
	ldr      r0, [r1, sl, lsl #3]     ; 022485EC 8a0191e7
	add      r0, r0, r6               ; 022485F0 060080e0
	str      r0, [r1, sl, lsl #3]     ; 022485F4 8a0181e7
	ldr      r0, [r8]                 ; 022485F8 000098e5
	add      r1, r0, #0x300           ; 022485FC 031c80e2
	ldr      r0, [r1, sl, lsl #3]     ; 02248600 8a0191e7
	add      r0, r0, r5               ; 02248604 050080e0
	str      r0, [r1, sl, lsl #3]     ; 02248608 8a0181e7
	ldr      r2, [r8]                 ; 0224860C 002098e5
	add      r0, r2, sl, lsl #3       ; 02248610 8a0182e0
	ldr      r1, [r0, #0x2fc]         ; 02248614 fc1290e5
	add      r3, r2, #0x268           ; 02248618 9a3f82e2
	ldr      r2, [r0, #0x300]         ; 0224861C 002390e5
	add      r0, r3, sl, lsl #2       ; 02248620 0a0183e0
	add      r1, sb, r1               ; 02248624 011089e0
	bl       Sub_020CA8EC             ; 02248628 af08faeb
	ldr      r1, [r8]                 ; 0224862C 001098e5
	add      r0, r7, #0x15            ; 02248630 150087e2
	add      r2, r1, #0x2fc           ; 02248634 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248638 801192e7
	add      r1, r1, r6               ; 0224863C 061081e0
	str      r1, [r2, r0, lsl #3]     ; 02248640 801182e7
	ldr      r1, [r8]                 ; 02248644 001098e5
	add      r2, r1, #0x300           ; 02248648 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 0224864C 801192e7
	add      r1, r1, r5               ; 02248650 051081e0
	str      r1, [r2, r0, lsl #3]     ; 02248654 801182e7
	ldr      r3, [r8]                 ; 02248658 003098e5
	add      r2, r3, r0, lsl #3       ; 0224865C 802183e0
	ldr      r1, [r2, #0x2fc]         ; 02248660 fc1292e5
	add      r3, r3, #0x268           ; 02248664 9a3f83e2
	ldr      r2, [r2, #0x300]         ; 02248668 002392e5
	add      r0, r3, r0, lsl #2       ; 0224866C 000183e0
	add      r1, sb, r1               ; 02248670 011089e0
	bl       Sub_020CA8EC             ; 02248674 9c08faeb
	ldr      r1, [r8]                 ; 02248678 001098e5
	add      r0, r7, #0x1d            ; 0224867C 1d0087e2
	add      r2, r1, #0x2fc           ; 02248680 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248684 801192e7
	add      r1, r1, r6               ; 02248688 061081e0
	str      r1, [r2, r0, lsl #3]     ; 0224868C 801182e7
	ldr      r1, [r8]                 ; 02248690 001098e5
	add      r2, r1, #0x300           ; 02248694 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248698 801192e7
	add      r1, r1, r5               ; 0224869C 051081e0
	str      r1, [r2, r0, lsl #3]     ; 022486A0 801182e7
	ldr      r1, [r8]                 ; 022486A4 001098e5
	add      r2, r1, r0, lsl #3       ; 022486A8 802181e0
	add      r1, r1, #0x268           ; 022486AC 9a1f81e2
	add      r0, r1, r0, lsl #2       ; 022486B0 000181e0
	ldr      r1, [r2, #0x2fc]         ; 022486B4 fc1292e5
	ldr      r2, [r2, #0x300]         ; 022486B8 002392e5
	add      r1, sb, r1               ; 022486BC 011089e0
	bl       Sub_020CA8EC             ; 022486C0 8908faeb
	ldr      r2, [r8]                 ; 022486C4 002098e5
	add      r0, r7, #6               ; 022486C8 060087e2
	add      r0, r2, r0, lsl #2       ; 022486CC 000182e0
	ldr      r0, [r0, #0x424]         ; 022486D0 240490e5
	mvn      r5, #0                   ; 022486D4 0050e0e3
	cmp      r0, r5                   ; 022486D8 050050e1
	ldr      r6, [pc, #0x2c0]         ; 022486DC c0629fe5
	beq      .loc_02248704            ; 022486E0 0700000a
	mov      r1, sl                   ; 022486E4 0a10a0e1
	add      r2, r2, r1, lsl #3       ; 022486E8 812182e0
	ldr      r1, [r2, #0x2fc]         ; 022486EC fc1292e5
	ldr      r2, [r2, #0x300]         ; 022486F0 002392e5
	add      r1, r1, #0x10            ; 022486F4 101081e2
	add      r1, sb, r1               ; 022486F8 011089e0
	sub      r2, r2, #0x10            ; 022486FC 102042e2
	bl       Sub_0209ADD4             ; 02248700 b349f9eb
.loc_02248704:
	ldr      r1, [r6]                 ; 02248704 001096e5
	add      r0, r1, r4, lsl #2       ; 02248708 040181e0
	ldr      r0, [r0, #0x248]         ; 0224870C 480290e5
	cmp      r0, r5                   ; 02248710 050050e1
	addeq    sp, sp, #0x40            ; 02248714 40d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02248718 f087bd08
	add      r2, r1, r4               ; 0224871C 042081e0
	ldrb     r3, [r2, #0x4f4]         ; 02248720 f434d2e5
	add      r5, r1, sl, lsl #3       ; 02248724 8a5181e0
	mov      r2, #0x114               ; 02248728 452fa0e3
	mul      r4, r3, r2               ; 0224872C 930204e0
	ldr      r2, [pc, #0x270]         ; 02248730 70229fe5
	ldr      r5, [r5, #0x2fc]         ; 02248734 fc5295e5
	ldrsb    r2, [r2, r4]             ; 02248738 d42092e1
	mov      r3, r5                   ; 0224873C 0530a0e1
	add      r1, r1, sl, lsl #3       ; 02248740 8a1181e0
	cmp      r2, #2                   ; 02248744 020052e3
	addeq    r3, r5, #0x10            ; 02248748 10308502
	cmp      r2, #3                   ; 0224874C 030052e3
	addeq    r3, r5, #0x28            ; 02248750 28308502
	cmp      r2, #4                   ; 02248754 040052e3
	addeq    r3, r5, #0x40            ; 02248758 40308502
	cmp      r2, #5                   ; 0224875C 050052e3
	ldr      r2, [r1, #0x300]         ; 02248760 002391e5
	addeq    r3, r5, #0x58            ; 02248764 58308502
	sub      r1, r3, #0x10            ; 02248768 101043e2
	add      r1, r1, sb               ; 0224876C 091081e0
	sub      r2, r2, #0x18            ; 02248770 182042e2
	bl       Sub_0208D814             ; 02248774 2614f9eb
	add      sp, sp, #0x40            ; 02248778 40d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224877C f087bde8
.loc_02248780:
	cmp      sl, #2                   ; 02248780 02005ae3
	addne    sp, sp, #0x40            ; 02248784 40d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02248788 f087bd18
	ldr      r1, [r8]                 ; 0224878C 001098e5
	add      r0, r7, #0xa             ; 02248790 0a0087e2
	add      r2, r1, #0x2fc           ; 02248794 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248798 801192e7
	add      r1, r1, r6               ; 0224879C 061081e0
	str      r1, [r2, r0, lsl #3]     ; 022487A0 801182e7
	ldr      r1, [r8]                 ; 022487A4 001098e5
	add      r2, r1, #0x300           ; 022487A8 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022487AC 801192e7
	add      r1, r1, r5               ; 022487B0 051081e0
	str      r1, [r2, r0, lsl #3]     ; 022487B4 801182e7
	ldr      r1, [r8]                 ; 022487B8 001098e5
	add      r2, r1, r0, lsl #3       ; 022487BC 802181e0
	add      r3, r1, #0x268           ; 022487C0 9a3f81e2
	ldr      r1, [r2, #0x2fc]         ; 022487C4 fc1292e5
	ldr      r2, [r2, #0x300]         ; 022487C8 002392e5
	add      r0, r3, r0, lsl #2       ; 022487CC 000183e0
	bl       Sub_020CA8EC             ; 022487D0 4508faeb
	ldr      r1, [r8]                 ; 022487D4 001098e5
	add      r0, r7, #0x12            ; 022487D8 120087e2
	add      r2, r1, #0x2fc           ; 022487DC bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022487E0 801192e7
	add      r1, r1, r6               ; 022487E4 061081e0
	str      r1, [r2, r0, lsl #3]     ; 022487E8 801182e7
	ldr      r1, [r8]                 ; 022487EC 001098e5
	add      r2, r1, #0x300           ; 022487F0 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022487F4 801192e7
	add      r1, r1, r5               ; 022487F8 051081e0
	str      r1, [r2, r0, lsl #3]     ; 022487FC 801182e7
	ldr      r1, [r8]                 ; 02248800 001098e5
	add      r2, r1, r0, lsl #3       ; 02248804 802181e0
	add      r3, r1, #0x268           ; 02248808 9a3f81e2
	ldr      r1, [r2, #0x2fc]         ; 0224880C fc1292e5
	ldr      r2, [r2, #0x300]         ; 02248810 002392e5
	add      r0, r3, r0, lsl #2       ; 02248814 000183e0
	bl       Sub_020CA8EC             ; 02248818 3308faeb
	ldr      r1, [r8]                 ; 0224881C 001098e5
	add      r0, r7, #0x1a            ; 02248820 1a0087e2
	add      r2, r1, #0x2fc           ; 02248824 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248828 801192e7
	add      r1, r1, r6               ; 0224882C 061081e0
	str      r1, [r2, r0, lsl #3]     ; 02248830 801182e7
	ldr      r1, [r8]                 ; 02248834 001098e5
	add      r2, r1, #0x300           ; 02248838 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 0224883C 801192e7
	add      r1, r1, r5               ; 02248840 051081e0
	str      r1, [r2, r0, lsl #3]     ; 02248844 801182e7
	ldr      r1, [r8]                 ; 02248848 001098e5
	add      r2, r1, r0, lsl #3       ; 0224884C 802181e0
	add      r3, r1, #0x268           ; 02248850 9a3f81e2
	ldr      r1, [r2, #0x2fc]         ; 02248854 fc1292e5
	ldr      r2, [r2, #0x300]         ; 02248858 002392e5
	add      r0, r3, r0, lsl #2       ; 0224885C 000183e0
	bl       Sub_020CA8EC             ; 02248860 2108faeb
	ldr      r2, [r8]                 ; 02248864 002098e5
	lsl      r5, r7, #1               ; 02248868 8750a0e1
	add      r0, r2, r5, lsl #2       ; 0224886C 050182e0
	ldr      r0, [r0, #0x424]         ; 02248870 240490e5
	sub      r1, sb, #1               ; 02248874 011049e2
	cmp      r0, r1                   ; 02248878 010050e1
	beq      .loc_0224889C            ; 0224887C 0600000a
	add      r1, r7, #0xa             ; 02248880 0a1087e2
	add      r2, r2, r1, lsl #3       ; 02248884 812182e0
	ldr      r1, [r2, #0x2fc]         ; 02248888 fc1292e5
	ldr      r2, [r2, #0x300]         ; 0224888C 002392e5
	add      r1, r1, #0x10            ; 02248890 101081e2
	sub      r2, r2, #0x10            ; 02248894 102042e2
	bl       Sub_0209ADD4             ; 02248898 4d49f9eb
.loc_0224889C:
	ldr      r2, [r8]                 ; 0224889C 002098e5
	add      r0, r5, #1               ; 022488A0 010085e2
	add      r0, r2, r0, lsl #2       ; 022488A4 000182e0
	ldr      r0, [r0, #0x424]         ; 022488A8 240490e5
	cmp      r0, r4                   ; 022488AC 040050e1
	beq      .loc_022488D0            ; 022488B0 0600000a
	add      r1, r7, #0xa             ; 022488B4 0a1087e2
	add      r2, r2, r1, lsl #3       ; 022488B8 812182e0
	ldr      r1, [r2, #0x2fc]         ; 022488BC fc1292e5
	ldr      r2, [r2, #0x300]         ; 022488C0 002392e5
	add      r1, r1, #0x10            ; 022488C4 101081e2
	sub      r2, r2, #8               ; 022488C8 082042e2
	bl       Sub_0209ADD4             ; 022488CC 4049f9eb
.loc_022488D0:
	ldr      r2, [r8]                 ; 022488D0 002098e5
	add      r0, r2, r7, lsl #2       ; 022488D4 070182e0
	ldr      r0, [r0, #0x248]         ; 022488D8 480290e5
	cmp      r0, r4                   ; 022488DC 040050e1
	beq      .loc_02248900            ; 022488E0 0600000a
	add      r1, r7, #0xa             ; 022488E4 0a1087e2
	add      r2, r2, r1, lsl #3       ; 022488E8 812182e0
	ldr      r1, [r2, #0x2fc]         ; 022488EC fc1292e5
	ldr      r2, [r2, #0x300]         ; 022488F0 002392e5
	sub      r1, r1, #0x10            ; 022488F4 101041e2
	sub      r2, r2, #0x18            ; 022488F8 182042e2
	bl       Sub_0208D814             ; 022488FC c413f9eb
.loc_02248900:
	ldr      r1, [r8]                 ; 02248900 001098e5
	ldr      r0, [r1, #0x504]         ; 02248904 040591e5
	tst      r0, #0x10                ; 02248908 100010e3
	beq      .loc_0224896C            ; 0224890C 1600000a
	mov      r0, #0xc0                ; 02248910 c000a0e3
	str      r0, [r1, #0x40c]         ; 02248914 0c0481e5
	ldr      r1, [r8]                 ; 02248918 001098e5
	ldr      r0, [r1, #0x300]         ; 0224891C 000391e5
	add      r0, r0, #0x68            ; 02248920 680080e2
	str      r0, [r1, #0x410]         ; 02248924 100481e5
	ldr      r0, [r8]                 ; 02248928 000098e5
	ldr      r1, [r0, #0x40c]         ; 0224892C 0c1490e5
	ldr      r2, [r0, #0x410]         ; 02248930 102490e5
	add      r0, r0, #0x2f0           ; 02248934 2f0e80e2
	bl       Sub_020CA8EC             ; 02248938 eb07faeb
	ldr      r0, [r8]                 ; 0224893C 000098e5
	mov      r1, #0x80                ; 02248940 8010a0e3
	str      r1, [r0, #0x414]         ; 02248944 141480e5
	ldr      r1, [r8]                 ; 02248948 001098e5
	ldr      r0, [r1, #0x300]         ; 0224894C 000391e5
	add      r0, r0, #0x68            ; 02248950 680080e2
	str      r0, [r1, #0x418]         ; 02248954 180481e5
	ldr      r0, [r8]                 ; 02248958 000098e5
	ldr      r1, [r0, #0x414]         ; 0224895C 141490e5
	ldr      r2, [r0, #0x418]         ; 02248960 182490e5
	add      r0, r0, #0x2f4           ; 02248964 bd0f80e2
	bl       Sub_020CA8EC             ; 02248968 df07faeb
.loc_0224896C:
	ldr      r0, [r8]                 ; 0224896C 000098e5
	mov      r1, #0x18                ; 02248970 1810a0e3
	str      r1, [r0, #0x41c]         ; 02248974 1c1480e5
	ldr      r1, [r8]                 ; 02248978 001098e5
	ldr      r0, [r1, #0x328]         ; 0224897C 280391e5
	str      r0, [r1, #0x420]         ; 02248980 200481e5
	ldr      r0, [r8]                 ; 02248984 000098e5
	ldr      r1, [r0, #0x41c]         ; 02248988 1c1490e5
	ldr      r2, [r0, #0x420]         ; 0224898C 202490e5
	add      r0, r0, #0x2f8           ; 02248990 be0f80e2
	bl       Sub_020CA8EC             ; 02248994 d407faeb
	add      sp, sp, #0x40            ; 02248998 40d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224899C f087bde8
	.word    0x0225F170          ; 022489A0
	.word    0x0225F900          ; 022489A4
	.word    0x0225FBEB          ; 022489A8

