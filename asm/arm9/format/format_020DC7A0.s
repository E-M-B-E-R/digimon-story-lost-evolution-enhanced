; format/format_020DC7A0.s  0x020DC7A0-0x020E2CB0  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Thunk_020DC7A0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC7A0, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 020DC7A0 04009fe5
	ldr      r0, [r0, #4]             ; 020DC7A4 040090e5
	bx       lr                       ; 020DC7A8 1eff2fe1
	.word    0x0223B3A8          ; 020DC7AC


DigireportSub_020DC7B0::
; General logic (not yet identified)
; arm at 0x020DC7B0, 0xB0 bytes
; calls: Sub_0207EC24, HeapAlloc, AllocCountInc, MiCpuFill8, ResourceRefAcquire, DigireportSub_020DEF8C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020DC7B0 70402de9
	ldr      r4, [pc, #0x94]          ; 020DC7B4 94409fe5
	mov      r0, #0                   ; 020DC7B8 0000a0e3
	mov      r1, r4                   ; 020DC7BC 0410a0e1
	bl       Sub_0207EC24             ; 020DC7C0 1789feeb
	mov      r1, r4                   ; 020DC7C4 0410a0e1
	mov      r0, #1                   ; 020DC7C8 0100a0e3
	bl       Sub_0207EC24             ; 020DC7CC 1489feeb
	ldr      r0, [pc, #0x7c]          ; 020DC7D0 7c009fe5
	ldr      r1, [pc, #0x7c]          ; 020DC7D4 7c109fe5
	ldr      r0, [r0]                 ; 020DC7D8 000090e5
	mov      r2, #4                   ; 020DC7DC 0420a0e3
	bl       HeapAlloc                ; 020DC7E0 b92ffdeb
	movs     r6, r0                   ; 020DC7E4 0060b0e1
	beq      .loc_020DC7F0            ; 020DC7E8 0000000a
	bl       AllocCountInc            ; 020DC7EC 4976feeb
.loc_020DC7F0:
	ldr      r4, [pc, #0x64]          ; 020DC7F0 64409fe5
	mov      r5, #0                   ; 020DC7F4 0050a0e3
	ldr      r0, [r4]                 ; 020DC7F8 000094e5
	ldr      r2, [pc, #0x54]          ; 020DC7FC 54209fe5
	str      r6, [r0, #0x1c]          ; 020DC800 1c6080e5
	ldr      r0, [r4]                 ; 020DC804 000094e5
	mov      r1, r5                   ; 020DC808 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 020DC80C 1c0090e5
	bl       MiCpuFill8               ; 020DC810 dcadfceb
	ldr      r1, [r4]                 ; 020DC814 001094e5
	mov      r0, r5                   ; 020DC818 0500a0e1
	ldr      r1, [r1, #0x1c]          ; 020DC81C 1c1091e5
	mov      r2, #0x64                ; 020DC820 6420a0e3
	add      r1, r1, #0x2500          ; 020DC824 251c81e2
	strh     r2, [r1, #0x10]          ; 020DC828 b021c1e1
	bl       ResourceRefAcquire       ; 020DC82C 3eb1feeb
	mov      r0, #6                   ; 020DC830 0600a0e3
	bl       ResourceRefAcquire       ; 020DC834 3cb1feeb
	ldr      r0, [r4]                 ; 020DC838 000094e5
	ldr      r0, [r0, #0x1c]          ; 020DC83C 1c0090e5
	bl       DigireportSub_020DEF8C   ; 020DC840 d10900eb
	mov      r0, #1                   ; 020DC844 0100a0e3
	str      r0, [r4, #4]             ; 020DC848 040084e5
	pop      {r4, r5, r6, pc}         ; 020DC84C 7080bde8
	.word    0x00007FFF          ; 020DC850
	.word    0x02173614          ; 020DC854
	.word    0x00002544          ; 020DC858
	.word    0x0223B3A8          ; 020DC85C


Sub_020DC860::
; General logic (not yet identified)
; arm at 0x020DC860, 0x6C bytes
; calls: Sub_020DF24C, AllocCountDec, HeapFree, Display_02083B54, ResourceRefRelease, Thunk_020E1280
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020DC860 10402de9
	bl       Sub_020DF24C             ; 020DC864 780a00eb
	ldr      r0, [pc, #0x54]          ; 020DC868 54009fe5
	ldr      r0, [r0]                 ; 020DC86C 000090e5
	ldr      r4, [r0, #0x1c]          ; 020DC870 1c4090e5
	cmp      r4, #0                   ; 020DC874 000054e3
	beq      .loc_020DC880            ; 020DC878 0000000a
	bl       AllocCountDec            ; 020DC87C 2b76feeb
.loc_020DC880:
	ldr      r0, [pc, #0x40]          ; 020DC880 40009fe5
	mov      r1, r4                   ; 020DC884 0410a0e1
	ldr      r0, [r0]                 ; 020DC888 000090e5
	bl       HeapFree                 ; 020DC88C 9a2ffdeb
	bl       Display_02083B54         ; 020DC890 af9cfeeb
	mov      r0, #6                   ; 020DC894 0600a0e3
	bl       ResourceRefRelease       ; 020DC898 41b1feeb
	mov      r4, #0                   ; 020DC89C 0040a0e3
	mov      r0, r4                   ; 020DC8A0 0400a0e1
	bl       ResourceRefRelease       ; 020DC8A4 3eb1feeb
	ldr      r0, [pc, #0x14]          ; 020DC8A8 14009fe5
	str      r4, [r0, #4]             ; 020DC8AC 044080e5
	str      r4, [r0]                 ; 020DC8B0 004080e5
	bl       #0x22485d8               ; 020DC8B4 47af05eb
	mov      r0, #1                   ; 020DC8B8 0100a0e3
	bl       Thunk_020E1280           ; 020DC8BC 6f1200eb
	pop      {r4, pc}                 ; 020DC8C0 1080bde8
	.word    0x0223B3A8          ; 020DC8C4
	.word    0x02173614          ; 020DC8C8


Sub_020DC8CC::
; General logic (not yet identified)
; arm at 0x020DC8CC, 0x34 bytes
; calls: Sub_020DD7B0, Thunk_020DF2E4, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020DC8CC 08402de9
	bl       Sub_020DD7B0             ; 020DC8D0 b60300eb
	bl       Thunk_020DF2E4           ; 020DC8D4 820a00eb
	ldr      r0, [pc, #0x1c]          ; 020DC8D8 1c009fe5
	ldr      r0, [r0]                 ; 020DC8DC 000090e5
	ldr      r1, [r0, #0x1c]          ; 020DC8E0 1c1090e5
	add      r1, r1, #0x2500          ; 020DC8E4 251c81e2
	ldrsh    r1, [r1, #0x10]          ; 020DC8E8 f011d1e1
	cmp      r1, #0                   ; 020DC8EC 000051e3
	popne    {r3, pc}                 ; 020DC8F0 0880bd18
	bl       TaskDelete               ; 020DC8F4 0772feeb
	pop      {r3, pc}                 ; 020DC8F8 0880bde8
	.word    0x0223B3A8          ; 020DC8FC


DigireportSub_020DC900::
; Contains a loop
; arm at 0x020DC900, 0x154 bytes
; calls: SaveDigimonGet, DigimonUidValid, Sub_020AE4C4, Sub_020AEB70, Sub_020AEB94, SpeciesGetInfo, Sub_020CBBB8, Sub_020AEBE4 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DC900 f84f2de9
	mov      r8, #0                   ; 020DC904 0080a0e3
	mvn      r6, #0                   ; 020DC908 0060e0e3
	mov      r5, r8                   ; 020DC90C 0850a0e1
	mov      fp, #1                   ; 020DC910 01b0a0e3
.loc_020DC914:
	mov      r0, r8                   ; 020DC914 0800a0e1
	bl       SaveDigimonGet           ; 020DC918 5145ffeb
	mov      r7, r0                   ; 020DC91C 0070a0e1
	bl       DigimonUidValid          ; 020DC920 5845ffeb
	cmp      r0, #0                   ; 020DC924 000050e3
	beq      .loc_020DCA3C            ; 020DC928 4300000a
	ldr      r0, [r7, #0x24]          ; 020DC92C 240097e5
	tst      r0, #4                   ; 020DC930 040010e3
	bne      .loc_020DCA3C            ; 020DC934 4000001a
	mov      r2, r5                   ; 020DC938 0520a0e1
	mov      sb, r6                   ; 020DC93C 0690a0e1
	ldm      r7, {r0, r1}             ; 020DC940 030097e8
	bl       Sub_020AE4C4             ; 020DC944 de46ffeb
	cmp      r0, #0                   ; 020DC948 000050e3
	movne    sb, r5                   ; 020DC94C 0590a011
	mov      r2, fp                   ; 020DC950 0b20a0e1
	ldm      r7, {r0, r1}             ; 020DC954 030097e8
	bl       Sub_020AE4C4             ; 020DC958 d946ffeb
	cmp      r0, #0                   ; 020DC95C 000050e3
	movne    sb, fp                   ; 020DC960 0b90a011
	mov      r2, #2                   ; 020DC964 0220a0e3
	ldm      r7, {r0, r1}             ; 020DC968 030097e8
	bl       Sub_020AE4C4             ; 020DC96C d446ffeb
	cmp      r0, #0                   ; 020DC970 000050e3
	movne    sb, #2                   ; 020DC974 0290a013
	mov      r2, #3                   ; 020DC978 0320a0e3
	ldm      r7, {r0, r1}             ; 020DC97C 030097e8
	bl       Sub_020AE4C4             ; 020DC980 cf46ffeb
	cmp      r0, #0                   ; 020DC984 000050e3
	movne    sb, #3                   ; 020DC988 0390a013
	cmp      sb, #0                   ; 020DC98C 000059e3
	blt      .loc_020DCA3C            ; 020DC990 290000ba
	mov      r0, sb                   ; 020DC994 0900a0e1
	bl       Sub_020AEB70             ; 020DC998 7448ffeb
	mov      r4, r0                   ; 020DC99C 0040a0e1
	mov      r0, sb                   ; 020DC9A0 0900a0e1
	mov      r1, r4                   ; 020DC9A4 0410a0e1
	bl       Sub_020AEB94             ; 020DC9A8 7948ffeb
	sub      r0, r0, #1               ; 020DC9AC 010040e2
	lsl      r0, r0, #0x18            ; 020DC9B0 000ca0e1
	asr      sl, r0, #0x18            ; 020DC9B4 40aca0e1
	ldrsh    r0, [r7, #0xc]           ; 020DC9B8 fc00d7e1
	bl       SpeciesGetInfo           ; 020DC9BC 853fffeb
	mov      r1, sl                   ; 020DC9C0 0a10a0e1
	mov      r2, r0                   ; 020DC9C4 0020a0e1
	mov      r0, r4                   ; 020DC9C8 0400a0e1
	ldr      r2, [r2]                 ; 020DC9CC 002092e5
	ldrsb    r2, [r2, #3]             ; 020DC9D0 d320d2e1
	bl       Sub_020CBBB8             ; 020DC9D4 77bcffeb
	ldrh     r2, [r7, #0x44]          ; 020DC9D8 b424d7e1
	lsl      r1, r0, #0x10            ; 020DC9DC 0018a0e1
	mov      r0, sb                   ; 020DC9E0 0900a0e1
	add      r1, r2, r1, lsr #16      ; 020DC9E4 211882e0
	strh     r1, [r7, #0x44]          ; 020DC9E8 b414c7e1
	bl       Sub_020AEBE4             ; 020DC9EC 7c48ffeb
	mov      r4, r0                   ; 020DC9F0 0040a0e1
	mov      r0, sb                   ; 020DC9F4 0900a0e1
	mov      r1, r4                   ; 020DC9F8 0410a0e1
	bl       Sub_020AEC08             ; 020DC9FC 8148ffeb
	sub      r0, r0, #1               ; 020DCA00 010040e2
	lsl      r0, r0, #0x18            ; 020DCA04 000ca0e1
	asr      sb, r0, #0x18            ; 020DCA08 409ca0e1
	ldrsh    r0, [r7, #0xc]           ; 020DCA0C fc00d7e1
	bl       SpeciesGetInfo           ; 020DCA10 703fffeb
	mov      r1, sb                   ; 020DCA14 0910a0e1
	mov      r2, r0                   ; 020DCA18 0020a0e1
	mov      r0, r4                   ; 020DCA1C 0400a0e1
	ldr      r2, [r2]                 ; 020DCA20 002092e5
	ldrsb    r2, [r2, #3]             ; 020DCA24 d320d2e1
	bl       Sub_020CBBE4             ; 020DCA28 6dbcffeb
	lsl      r0, r0, #0x10            ; 020DCA2C 0008a0e1
	ldrh     r1, [r7, #0x44]          ; 020DCA30 b414d7e1
	add      r0, r1, r0, lsr #16      ; 020DCA34 200881e0
	strh     r0, [r7, #0x44]          ; 020DCA38 b404c7e1
.loc_020DCA3C:
	add      r0, r8, #1               ; 020DCA3C 010088e2
	lsl      r0, r0, #0x10            ; 020DCA40 0008a0e1
	asr      r8, r0, #0x10            ; 020DCA44 4088a0e1
	cmp      r8, #0x28                ; 020DCA48 280058e3
	blt      .loc_020DC914            ; 020DCA4C b0ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DCA50 f88fbde8


DigireportSub_020DCA54::
; Uses multiply instructions
; Contains a loop
; arm at 0x020DCA54, 0x24C bytes
; calls: SaveDigimonGet, DigimonUidValid, SpeciesGetInfo
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020DCA54 f0412de9
	ldr      r5, [pc, #0x23c]         ; 020DCA58 3c529fe5
	ldr      r0, [r5]                 ; 020DCA5C 000095e5
	cmp      r0, #0                   ; 020DCA60 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020DCA64 f081bd08
	mov      r8, #0                   ; 020DCA68 0080a0e3
	mov      r7, r8                   ; 020DCA6C 0870a0e1
	mov      r4, #0x34                ; 020DCA70 3440a0e3
.loc_020DCA74:
	mov      r0, r7                   ; 020DCA74 0700a0e1
	bl       SaveDigimonGet           ; 020DCA78 f944ffeb
	mov      r6, r0                   ; 020DCA7C 0060a0e1
	bl       DigimonUidValid          ; 020DCA80 0045ffeb
	cmp      r0, #0                   ; 020DCA84 000050e3
	beq      .loc_020DCC70            ; 020DCA88 7800000a
	ldrsh    r0, [r6, #0xc]           ; 020DCA8C fc00d6e1
	bl       SpeciesGetInfo           ; 020DCA90 503fffeb
	ldr      r1, [r5]                 ; 020DCA94 001095e5
	smulbb   ip, r8, r4               ; 020DCA98 88046ce1
	ldr      lr, [r1, #0x1c]          ; 020DCA9C 1ce091e5
	ldm      r6, {r2, r3}             ; 020DCAA0 0c0096e8
	add      lr, lr, ip               ; 020DCAA4 0ce08ee0
	add      lr, lr, #0x8e0           ; 020DCAA8 8eee8ee2
	add      lr, lr, #0x1000          ; 020DCAAC 01ea8ee2
	stm      lr, {r2, r3}             ; 020DCAB0 0c008ee8
	ldr      r2, [r0, #4]             ; 020DCAB4 042090e5
	ldr      r1, [r1, #0x1c]          ; 020DCAB8 1c1091e5
	ldrsh    r2, [r2]                 ; 020DCABC f020d2e1
	add      r1, r1, ip               ; 020DCAC0 0c1081e0
	add      r1, r1, #0x1000          ; 020DCAC4 011a81e2
	str      r2, [r1, #0x8e8]         ; 020DCAC8 e82881e5
	ldr      r1, [r5]                 ; 020DCACC 001095e5
	ldrsh    r3, [r6, #0xc]           ; 020DCAD0 fc30d6e1
	ldr      r1, [r1, #0x1c]          ; 020DCAD4 1c1091e5
	add      r2, r8, #1               ; 020DCAD8 012088e2
	add      r1, r1, ip               ; 020DCADC 0c1081e0
	add      r1, r1, #0x1000          ; 020DCAE0 011a81e2
	str      r3, [r1, #0x8ec]         ; 020DCAE4 ec3881e5
	ldr      r1, [r5]                 ; 020DCAE8 001095e5
	ldr      r3, [r0]                 ; 020DCAEC 003090e5
	ldr      r1, [r1, #0x1c]          ; 020DCAF0 1c1091e5
	ldrsb    r3, [r3, #2]             ; 020DCAF4 d230d3e1
	add      r1, r1, ip               ; 020DCAF8 0c1081e0
	add      r1, r1, #0x1000          ; 020DCAFC 011a81e2
	strb     r3, [r1, #0x8f0]         ; 020DCB00 f038c1e5
	ldr      r1, [r5]                 ; 020DCB04 001095e5
	ldr      r3, [r0]                 ; 020DCB08 003090e5
	ldr      r0, [r1, #0x1c]          ; 020DCB0C 1c0091e5
	ldrsb    r1, [r3, #3]             ; 020DCB10 d310d3e1
	add      r0, r0, ip               ; 020DCB14 0c0080e0
	add      r0, r0, #0x1000          ; 020DCB18 010a80e2
	strb     r1, [r0, #0x8f1]         ; 020DCB1C f118c0e5
	ldr      r0, [r5]                 ; 020DCB20 000095e5
	ldrsh    r3, [r6, #0x2a]          ; 020DCB24 fa32d6e1
	ldr      r0, [r0, #0x1c]          ; 020DCB28 1c0090e5
	lsl      r1, r2, #0x10            ; 020DCB2C 0218a0e1
	add      r0, r0, ip               ; 020DCB30 0c0080e0
	add      r0, r0, #0x1000          ; 020DCB34 010a80e2
	str      r3, [r0, #0x904]         ; 020DCB38 043980e5
	ldr      r0, [r5]                 ; 020DCB3C 000095e5
	asr      r8, r1, #0x10            ; 020DCB40 4188a0e1
	ldr      r0, [r0, #0x1c]          ; 020DCB44 1c0090e5
	add      r0, r0, ip               ; 020DCB48 0c0080e0
	add      r0, r0, #0x1000          ; 020DCB4C 010a80e2
	ldr      r1, [r0, #0x904]         ; 020DCB50 041990e5
	str      r1, [r0, #0x8f4]         ; 020DCB54 f41880e5
	ldr      r0, [r5]                 ; 020DCB58 000095e5
	ldrsh    r1, [r6, #0x2e]          ; 020DCB5C fe12d6e1
	ldr      r0, [r0, #0x1c]          ; 020DCB60 1c0090e5
	add      r0, r0, ip               ; 020DCB64 0c0080e0
	add      r0, r0, #0x1900          ; 020DCB68 190c80e2
	strh     r1, [r0, #8]             ; 020DCB6C b810c0e1
	ldr      r0, [r5]                 ; 020DCB70 000095e5
	ldr      r0, [r0, #0x1c]          ; 020DCB74 1c0090e5
	add      r2, r0, ip               ; 020DCB78 0c2080e0
	add      r0, r2, #0x1900          ; 020DCB7C 190c82e2
	ldrsh    r1, [r0, #8]             ; 020DCB80 f810d0e1
	add      r0, r2, #0x1800          ; 020DCB84 060b82e2
	strh     r1, [r0, #0xf8]          ; 020DCB88 b81fc0e1
	ldr      r0, [r5]                 ; 020DCB8C 000095e5
	ldrsh    r1, [r6, #0x30]          ; 020DCB90 f013d6e1
	ldr      r0, [r0, #0x1c]          ; 020DCB94 1c0090e5
	add      r0, r0, ip               ; 020DCB98 0c0080e0
	add      r0, r0, #0x1900          ; 020DCB9C 190c80e2
	strh     r1, [r0, #0xa]           ; 020DCBA0 ba10c0e1
	ldr      r0, [r5]                 ; 020DCBA4 000095e5
	ldr      r0, [r0, #0x1c]          ; 020DCBA8 1c0090e5
	add      r2, r0, ip               ; 020DCBAC 0c2080e0
	add      r0, r2, #0x1900          ; 020DCBB0 190c82e2
	ldrsh    r1, [r0, #0xa]           ; 020DCBB4 fa10d0e1
	add      r0, r2, #0x1800          ; 020DCBB8 060b82e2
	strh     r1, [r0, #0xfa]          ; 020DCBBC ba1fc0e1
	ldr      r0, [r5]                 ; 020DCBC0 000095e5
	ldrsh    r1, [r6, #0x32]          ; 020DCBC4 f213d6e1
	ldr      r0, [r0, #0x1c]          ; 020DCBC8 1c0090e5
	add      r0, r0, ip               ; 020DCBCC 0c0080e0
	add      r0, r0, #0x1900          ; 020DCBD0 190c80e2
	strh     r1, [r0, #0xc]           ; 020DCBD4 bc10c0e1
	ldr      r0, [r5]                 ; 020DCBD8 000095e5
	ldr      r0, [r0, #0x1c]          ; 020DCBDC 1c0090e5
	add      r2, r0, ip               ; 020DCBE0 0c2080e0
	add      r0, r2, #0x1900          ; 020DCBE4 190c82e2
	ldrsh    r1, [r0, #0xc]           ; 020DCBE8 fc10d0e1
	add      r0, r2, #0x1800          ; 020DCBEC 060b82e2
	strh     r1, [r0, #0xfc]          ; 020DCBF0 bc1fc0e1
	ldr      r0, [r5]                 ; 020DCBF4 000095e5
	ldrsh    r1, [r6, #0x34]          ; 020DCBF8 f413d6e1
	ldr      r0, [r0, #0x1c]          ; 020DCBFC 1c0090e5
	add      r0, r0, ip               ; 020DCC00 0c0080e0
	add      r0, r0, #0x1900          ; 020DCC04 190c80e2
	strh     r1, [r0, #0xe]           ; 020DCC08 be10c0e1
	ldr      r0, [r5]                 ; 020DCC0C 000095e5
	ldr      r0, [r0, #0x1c]          ; 020DCC10 1c0090e5
	add      r2, r0, ip               ; 020DCC14 0c2080e0
	add      r0, r2, #0x1900          ; 020DCC18 190c82e2
	ldrsh    r1, [r0, #0xe]           ; 020DCC1C fe10d0e1
	add      r0, r2, #0x1800          ; 020DCC20 060b82e2
	strh     r1, [r0, #0xfe]          ; 020DCC24 be1fc0e1
	ldr      r0, [r5]                 ; 020DCC28 000095e5
	ldrsb    r1, [r6, #0x3a]          ; 020DCC2C da13d6e1
	ldr      r0, [r0, #0x1c]          ; 020DCC30 1c0090e5
	add      r0, r0, ip               ; 020DCC34 0c0080e0
	add      r0, r0, #0x1900          ; 020DCC38 190c80e2
	strh     r1, [r0, #0x10]          ; 020DCC3C b011c0e1
	ldr      r0, [r5]                 ; 020DCC40 000095e5
	ldr      r0, [r0, #0x1c]          ; 020DCC44 1c0090e5
	add      r0, r0, ip               ; 020DCC48 0c0080e0
	add      r0, r0, #0x1900          ; 020DCC4C 190c80e2
	ldrsh    r1, [r0, #0x10]          ; 020DCC50 f011d0e1
	strh     r1, [r0]                 ; 020DCC54 b010c0e1
	ldr      r0, [r5]                 ; 020DCC58 000095e5
	ldrsb    r1, [r6, #0x3c]          ; 020DCC5C dc13d6e1
	ldr      r0, [r0, #0x1c]          ; 020DCC60 1c0090e5
	add      r0, r0, ip               ; 020DCC64 0c0080e0
	add      r0, r0, #0x1000          ; 020DCC68 010a80e2
	strb     r1, [r0, #0x8f3]         ; 020DCC6C f318c0e5
.loc_020DCC70:
	add      r0, r7, #1               ; 020DCC70 010087e2
	lsl      r0, r0, #0x10            ; 020DCC74 0008a0e1
	asr      r7, r0, #0x10            ; 020DCC78 4078a0e1
	cmp      r7, #0x28                ; 020DCC7C 280057e3
	blt      .loc_020DCA74            ; 020DCC80 7bffffba
	ldr      r0, [pc, #0x10]          ; 020DCC84 10009fe5
	ldr      r0, [r0]                 ; 020DCC88 000090e5
	ldr      r0, [r0, #0x1c]          ; 020DCC8C 1c0090e5
	add      r0, r0, #0x2500          ; 020DCC90 250c80e2
	strh     r8, [r0, #0x40]          ; 020DCC94 b084c0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020DCC98 f081bde8
	.word    0x0223B3A8          ; 020DCC9C


DigireportSub_020DCCA0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020DCCA0, 0x3D4 bytes
; calls: MiCpuFill8, Sub_020E32D8, DigireportSub_020DC900, SaveDigimonGet, DigimonUidValid, Sub_020CF768, SpeciesGetInfo, DigimonAddExp
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020DCCA0 f0472de9
	ldr      r7, [pc, #0x3c4]         ; 020DCCA4 c4739fe5
	ldr      r0, [r7]                 ; 020DCCA8 000097e5
	cmp      r0, #0                   ; 020DCCAC 000050e3
	beq      .loc_020DCCCC            ; 020DCCB0 0500000a
	ldr      r0, [r0, #0x1c]          ; 020DCCB4 1c0090e5
	mov      r1, #0                   ; 020DCCB8 0010a0e3
	add      r0, r0, #0x2100          ; 020DCCBC 210c80e2
	mov      r2, #0x140               ; 020DCCC0 052da0e3
	bl       MiCpuFill8               ; 020DCCC4 afacfceb
	bl       Sub_020E32D8             ; 020DCCC8 821900eb
.loc_020DCCCC:
	bl       DigireportSub_020DC900   ; 020DCCCC 0bffffeb
	mov      r4, #0                   ; 020DCCD0 0040a0e3
.loc_020DCCD4:
	mov      r0, r4                   ; 020DCCD4 0400a0e1
	bl       SaveDigimonGet           ; 020DCCD8 6144ffeb
	mov      r5, r0                   ; 020DCCDC 0050a0e1
	bl       DigimonUidValid          ; 020DCCE0 6844ffeb
	cmp      r0, #0                   ; 020DCCE4 000050e3
	beq      .loc_020DD040            ; 020DCCE8 d400000a
	ldr      r0, [r5, #0x24]          ; 020DCCEC 240095e5
	tst      r0, #4                   ; 020DCCF0 040010e3
	bne      .loc_020DD040            ; 020DCCF4 d100001a
	ldrsb    r0, [r5, #0x3c]          ; 020DCCF8 dc03d5e1
	add      r0, r0, #1               ; 020DCCFC 010080e2
	bl       Sub_020CF768             ; 020DCD00 98caffeb
	ldrh     r1, [r5, #0x44]          ; 020DCD04 b414d5e1
	ldr      r2, [r5, #0x40]          ; 020DCD08 402095e5
	add      r2, r2, r1               ; 020DCD0C 012082e0
	cmp      r2, r0                   ; 020DCD10 000052e1
	blo      .loc_020DCEC8            ; 020DCD14 6b00003a
	ldrsb    r2, [r5, #0x3c]          ; 020DCD18 dc23d5e1
	ldrsb    r0, [r5, #0x3d]          ; 020DCD1C dd03d5e1
	cmp      r2, r0                   ; 020DCD20 000052e1
	bge      .loc_020DCEC8            ; 020DCD24 670000aa
	ldrsh    r0, [r5, #0xc]           ; 020DCD28 fc00d5e1
	bl       SpeciesGetInfo           ; 020DCD2C a93effeb
	ldr      r0, [r7]                 ; 020DCD30 000097e5
	cmp      r0, #0                   ; 020DCD34 000050e3
	beq      .loc_020DCEA0            ; 020DCD38 5800000a
	ldr      r1, [r0, #0x1c]          ; 020DCD3C 1c1090e5
	mov      r0, #0                   ; 020DCD40 0000a0e3
	add      ip, r1, #0x2500          ; 020DCD44 25cc81e2
	ldrsh    r2, [ip, #0x40]          ; 020DCD48 f024dce1
	cmp      r2, #0                   ; 020DCD4C 000052e3
	ble      .loc_020DCEAC            ; 020DCD50 550000da
	mov      r2, #0x34                ; 020DCD54 3420a0e3
.loc_020DCD58:
	mul      r6, r0, r2               ; 020DCD58 900206e0
	add      r3, r1, r6               ; 020DCD5C 063081e0
	add      r3, r3, #0x1000          ; 020DCD60 013a83e2
	ldr      sb, [r3, #0x8e4]         ; 020DCD64 e49893e5
	ldr      sl, [r3, #0x8e0]         ; 020DCD68 e0a893e5
	cmp      sb, #0                   ; 020DCD6C 000059e3
	cmpeq    sl, #0                   ; 020DCD70 00005a03
	beq      .loc_020DCEAC            ; 020DCD74 4c00000a
	ldr      r3, [r5, #4]             ; 020DCD78 043095e5
	ldr      r8, [r5]                 ; 020DCD7C 008095e5
	cmp      r3, sb                   ; 020DCD80 090053e1
	cmpeq    r8, sl                   ; 020DCD84 0a005801
	bne      .loc_020DCE84            ; 020DCD88 3d00001a
	ldrh     r1, [r5, #0x44]          ; 020DCD8C b414d5e1
	mov      r0, r5                   ; 020DCD90 0500a0e1
	bl       DigimonAddExp            ; 020DCD94 0a45ffeb
	ldr      r0, [pc, #0x2d0]         ; 020DCD98 d0029fe5
	ldrsb    r3, [r5, #0x3c]          ; 020DCD9C dc33d5e1
	ldr      r2, [r0]                 ; 020DCDA0 002090e5
	mov      r1, #0                   ; 020DCDA4 0010a0e3
	ldr      r2, [r2, #0x1c]          ; 020DCDA8 1c2092e5
	add      r2, r2, r6               ; 020DCDAC 062082e0
	add      r2, r2, #0x1000          ; 020DCDB0 012a82e2
	strb     r3, [r2, #0x8f2]         ; 020DCDB4 f238c2e5
	ldr      r2, [r0]                 ; 020DCDB8 002090e5
	ldrsh    r3, [r5, #0x2a]          ; 020DCDBC fa32d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCDC0 1c2092e5
	add      r2, r2, r6               ; 020DCDC4 062082e0
	add      r2, r2, #0x1000          ; 020DCDC8 012a82e2
	str      r3, [r2, #0x904]         ; 020DCDCC 043982e5
	ldr      r2, [r0]                 ; 020DCDD0 002090e5
	ldrsh    r3, [r5, #0x2e]          ; 020DCDD4 fe32d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCDD8 1c2092e5
	add      r2, r2, r6               ; 020DCDDC 062082e0
	add      r2, r2, #0x1900          ; 020DCDE0 192c82e2
	strh     r3, [r2, #8]             ; 020DCDE4 b830c2e1
	ldr      r2, [r0]                 ; 020DCDE8 002090e5
	ldrsh    r3, [r5, #0x30]          ; 020DCDEC f033d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCDF0 1c2092e5
	add      r2, r2, r6               ; 020DCDF4 062082e0
	add      r2, r2, #0x1900          ; 020DCDF8 192c82e2
	strh     r3, [r2, #0xa]           ; 020DCDFC ba30c2e1
	ldr      r2, [r0]                 ; 020DCE00 002090e5
	ldrsh    r3, [r5, #0x32]          ; 020DCE04 f233d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCE08 1c2092e5
	add      r2, r2, r6               ; 020DCE0C 062082e0
	add      r2, r2, #0x1900          ; 020DCE10 192c82e2
	strh     r3, [r2, #0xc]           ; 020DCE14 bc30c2e1
	ldr      r2, [r0]                 ; 020DCE18 002090e5
	ldrsh    r3, [r5, #0x34]          ; 020DCE1C f433d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCE20 1c2092e5
	add      r2, r2, r6               ; 020DCE24 062082e0
	add      r2, r2, #0x1900          ; 020DCE28 192c82e2
	strh     r3, [r2, #0xe]           ; 020DCE2C be30c2e1
	ldr      r2, [r0]                 ; 020DCE30 002090e5
	ldrsb    r3, [r5, #0x3a]          ; 020DCE34 da33d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCE38 1c2092e5
	add      r2, r2, r6               ; 020DCE3C 062082e0
	add      r2, r2, #0x1900          ; 020DCE40 192c82e2
	strh     r3, [r2, #0x10]          ; 020DCE44 b031c2e1
	ldr      r2, [r0]                 ; 020DCE48 002090e5
	ldr      r2, [r2, #0x1c]          ; 020DCE4C 1c2092e5
	add      r2, r2, r6               ; 020DCE50 062082e0
	add      r2, r2, #0x1900          ; 020DCE54 192c82e2
	strh     r1, [r2, #0x12]          ; 020DCE58 b211c2e1
	ldrb     r1, [r5, #0x21]          ; 020DCE5C 2110d5e5
	cmp      r1, #0                   ; 020DCE60 000051e3
	beq      .loc_020DCEAC            ; 020DCE64 1000000a
	ldr      r0, [r0]                 ; 020DCE68 000090e5
	mov      r1, #1                   ; 020DCE6C 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020DCE70 1c0090e5
	add      r0, r0, r6               ; 020DCE74 060080e0
	add      r0, r0, #0x1900          ; 020DCE78 190c80e2
	strh     r1, [r0, #0x12]          ; 020DCE7C b211c0e1
	b        .loc_020DCEAC            ; 020DCE80 090000ea
.loc_020DCE84:
	ldrsh    r3, [ip, #0x40]          ; 020DCE84 f034dce1
	add      r0, r0, #1               ; 020DCE88 010080e2
	lsl      r0, r0, #0x10            ; 020DCE8C 0008a0e1
	cmp      r3, r0, asr #16          ; 020DCE90 400853e1
	asr      r0, r0, #0x10            ; 020DCE94 4008a0e1
	bgt      .loc_020DCD58            ; 020DCE98 aeffffca
	b        .loc_020DCEAC            ; 020DCE9C 020000ea
.loc_020DCEA0:
	ldrh     r1, [r5, #0x44]          ; 020DCEA0 b414d5e1
	mov      r0, r5                   ; 020DCEA4 0500a0e1
	bl       DigimonAddExp            ; 020DCEA8 c544ffeb
.loc_020DCEAC:
	mov      r0, #0                   ; 020DCEAC 0000a0e3
	strh     r0, [r5, #0x44]          ; 020DCEB0 b404c5e1
	ldrsh    r0, [r5, #0x2a]          ; 020DCEB4 fa02d5e1
	strh     r0, [r5, #0x28]          ; 020DCEB8 b802c5e1
	ldrsh    r0, [r5, #0x2e]          ; 020DCEBC fe02d5e1
	strh     r0, [r5, #0x2c]          ; 020DCEC0 bc02c5e1
	b        .loc_020DD040            ; 020DCEC4 5d0000ea
.loc_020DCEC8:
	ldr      r0, [r7]                 ; 020DCEC8 000097e5
	cmp      r0, #0                   ; 020DCECC 000050e3
	beq      .loc_020DD030            ; 020DCED0 5600000a
	ldr      r0, [r0, #0x1c]          ; 020DCED4 1c0090e5
	mov      r2, #0                   ; 020DCED8 0020a0e3
	add      lr, r0, #0x2500          ; 020DCEDC 25ec80e2
	ldrsh    r3, [lr, #0x40]          ; 020DCEE0 f034dee1
	cmp      r3, #0                   ; 020DCEE4 000053e3
	ble      .loc_020DD038            ; 020DCEE8 520000da
	mov      r3, #0x34                ; 020DCEEC 3430a0e3
.loc_020DCEF0:
	mul      r6, r2, r3               ; 020DCEF0 920306e0
	add      r8, r0, r6               ; 020DCEF4 068080e0
	add      ip, r8, #0x1000          ; 020DCEF8 01ca88e2
	ldr      sb, [ip, #0x8e4]         ; 020DCEFC e4989ce5
	ldr      sl, [ip, #0x8e0]         ; 020DCF00 e0a89ce5
	cmp      sb, #0                   ; 020DCF04 000059e3
	cmpeq    sl, #0                   ; 020DCF08 00005a03
	beq      .loc_020DD038            ; 020DCF0C 4900000a
	ldm      r5, {r8, ip}             ; 020DCF10 001195e8
	cmp      ip, sb                   ; 020DCF14 09005ce1
	cmpeq    r8, sl                   ; 020DCF18 0a005801
	bne      .loc_020DD014            ; 020DCF1C 3c00001a
	mov      r0, r5                   ; 020DCF20 0500a0e1
	bl       DigimonAddExp            ; 020DCF24 a644ffeb
	ldr      r0, [pc, #0x140]         ; 020DCF28 40019fe5
	ldrsb    r3, [r5, #0x3c]          ; 020DCF2C dc33d5e1
	ldr      r2, [r0]                 ; 020DCF30 002090e5
	mov      r1, #0                   ; 020DCF34 0010a0e3
	ldr      r2, [r2, #0x1c]          ; 020DCF38 1c2092e5
	add      r2, r2, r6               ; 020DCF3C 062082e0
	add      r2, r2, #0x1000          ; 020DCF40 012a82e2
	strb     r3, [r2, #0x8f2]         ; 020DCF44 f238c2e5
	ldr      r2, [r0]                 ; 020DCF48 002090e5
	ldrsh    r3, [r5, #0x2a]          ; 020DCF4C fa32d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCF50 1c2092e5
	add      r2, r2, r6               ; 020DCF54 062082e0
	add      r2, r2, #0x1000          ; 020DCF58 012a82e2
	str      r3, [r2, #0x904]         ; 020DCF5C 043982e5
	ldr      r2, [r0]                 ; 020DCF60 002090e5
	ldrsh    r3, [r5, #0x2e]          ; 020DCF64 fe32d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCF68 1c2092e5
	add      r2, r2, r6               ; 020DCF6C 062082e0
	add      r2, r2, #0x1900          ; 020DCF70 192c82e2
	strh     r3, [r2, #8]             ; 020DCF74 b830c2e1
	ldr      r2, [r0]                 ; 020DCF78 002090e5
	ldrsh    r3, [r5, #0x30]          ; 020DCF7C f033d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCF80 1c2092e5
	add      r2, r2, r6               ; 020DCF84 062082e0
	add      r2, r2, #0x1900          ; 020DCF88 192c82e2
	strh     r3, [r2, #0xa]           ; 020DCF8C ba30c2e1
	ldr      r2, [r0]                 ; 020DCF90 002090e5
	ldrsh    r3, [r5, #0x32]          ; 020DCF94 f233d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCF98 1c2092e5
	add      r2, r2, r6               ; 020DCF9C 062082e0
	add      r2, r2, #0x1900          ; 020DCFA0 192c82e2
	strh     r3, [r2, #0xc]           ; 020DCFA4 bc30c2e1
	ldr      r2, [r0]                 ; 020DCFA8 002090e5
	ldrsh    r3, [r5, #0x34]          ; 020DCFAC f433d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCFB0 1c2092e5
	add      r2, r2, r6               ; 020DCFB4 062082e0
	add      r2, r2, #0x1900          ; 020DCFB8 192c82e2
	strh     r3, [r2, #0xe]           ; 020DCFBC be30c2e1
	ldr      r2, [r0]                 ; 020DCFC0 002090e5
	ldrsb    r3, [r5, #0x3a]          ; 020DCFC4 da33d5e1
	ldr      r2, [r2, #0x1c]          ; 020DCFC8 1c2092e5
	add      r2, r2, r6               ; 020DCFCC 062082e0
	add      r2, r2, #0x1900          ; 020DCFD0 192c82e2
	strh     r3, [r2, #0x10]          ; 020DCFD4 b031c2e1
	ldr      r2, [r0]                 ; 020DCFD8 002090e5
	ldr      r2, [r2, #0x1c]          ; 020DCFDC 1c2092e5
	add      r2, r2, r6               ; 020DCFE0 062082e0
	add      r2, r2, #0x1900          ; 020DCFE4 192c82e2
	strh     r1, [r2, #0x12]          ; 020DCFE8 b211c2e1
	ldrb     r1, [r5, #0x21]          ; 020DCFEC 2110d5e5
	cmp      r1, #0                   ; 020DCFF0 000051e3
	beq      .loc_020DD038            ; 020DCFF4 0f00000a
	ldr      r0, [r0]                 ; 020DCFF8 000090e5
	mov      r1, #1                   ; 020DCFFC 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020DD000 1c0090e5
	add      r0, r0, r6               ; 020DD004 060080e0
	add      r0, r0, #0x1900          ; 020DD008 190c80e2
	strh     r1, [r0, #0x12]          ; 020DD00C b211c0e1
	b        .loc_020DD038            ; 020DD010 080000ea
.loc_020DD014:
	ldrsh    r6, [lr, #0x40]          ; 020DD014 f064dee1
	add      r2, r2, #1               ; 020DD018 012082e2
	lsl      r2, r2, #0x10            ; 020DD01C 0228a0e1
	cmp      r6, r2, asr #16          ; 020DD020 420856e1
	asr      r2, r2, #0x10            ; 020DD024 4228a0e1
	bgt      .loc_020DCEF0            ; 020DD028 b0ffffca
	b        .loc_020DD038            ; 020DD02C 010000ea
.loc_020DD030:
	mov      r0, r5                   ; 020DD030 0500a0e1
	bl       DigimonAddExp            ; 020DD034 6244ffeb
.loc_020DD038:
	mov      r0, #0                   ; 020DD038 0000a0e3
	strh     r0, [r5, #0x44]          ; 020DD03C b404c5e1
.loc_020DD040:
	add      r0, r4, #1               ; 020DD040 010084e2
	lsl      r0, r0, #0x10            ; 020DD044 0008a0e1
	asr      r4, r0, #0x10            ; 020DD048 4048a0e1
	cmp      r4, #0x28                ; 020DD04C 280054e3
	blt      .loc_020DCCD4            ; 020DD050 1fffffba
	ldr      r0, [r7]                 ; 020DD054 000097e5
	cmp      r0, #0                   ; 020DD058 000050e3
	ldrne    r0, [r0, #0x1c]          ; 020DD05C 1c009015
	addne    r0, r0, #0x2500          ; 020DD060 250c8012
	ldrshne  r0, [r0, #0x40]          ; 020DD064 f004d011
	moveq    r0, #0                   ; 020DD068 0000a003
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020DD06C f087bde8
	.word    0x0223B3A8          ; 020DD070


Sub_020DD074::
; Contains a loop
; arm at 0x020DD074, 0xCC bytes
; calls: MiCpuFill8, Sub_020E32D8, Sub_020AED04, SaveDigimonFindSlot, SaveDigimonGet
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020DD074 f0412de9
	ldr      r0, [pc, #0xbc]          ; 020DD078 bc009fe5
	ldr      r0, [r0]                 ; 020DD07C 000090e5
	cmp      r0, #0                   ; 020DD080 000050e3
	beq      .loc_020DD0A0            ; 020DD084 0500000a
	ldr      r0, [r0, #0x1c]          ; 020DD088 1c0090e5
	mov      r1, #0                   ; 020DD08C 0010a0e3
	add      r0, r0, #0x2380          ; 020DD090 8e0d80e2
	mov      r2, #0x140               ; 020DD094 052da0e3
	bl       MiCpuFill8               ; 020DD098 baabfceb
	bl       Sub_020E32D8             ; 020DD09C 8d1800eb
.loc_020DD0A0:
	mov      r8, #0                   ; 020DD0A0 0080a0e3
	ldr      r5, [pc, #0x90]          ; 020DD0A4 90509fe5
	mov      r7, r8                   ; 020DD0A8 0870a0e1
	mvn      r4, #0                   ; 020DD0AC 0040e0e3
.loc_020DD0B0:
	mov      r0, r7                   ; 020DD0B0 0700a0e1
	bl       Sub_020AED04             ; 020DD0B4 1247ffeb
	movs     r6, r0                   ; 020DD0B8 0060b0e1
	beq      .loc_020DD120            ; 020DD0BC 1700000a
	ldm      r6, {r0, r1}             ; 020DD0C0 030096e8
	cmp      r1, #0                   ; 020DD0C4 000051e3
	cmpeq    r0, #0                   ; 020DD0C8 00005003
	beq      .loc_020DD120            ; 020DD0CC 1300000a
	bl       SaveDigimonFindSlot      ; 020DD0D0 4a43ffeb
	cmp      r0, r4                   ; 020DD0D4 040050e1
	beq      .loc_020DD120            ; 020DD0D8 1000000a
	ldm      r6, {r0, r1}             ; 020DD0DC 030096e8
	bl       SaveDigimonFindSlot      ; 020DD0E0 4643ffeb
	bl       SaveDigimonGet           ; 020DD0E4 5e43ffeb
	ldr      ip, [r5]                 ; 020DD0E8 00c095e5
	add      r1, r8, #1               ; 020DD0EC 011088e2
	ldr      r0, [ip, #0x1c]          ; 020DD0F0 1c009ce5
	ldm      r6, {r2, r3}             ; 020DD0F4 0c0096e8
	add      r0, r0, r8, lsl #3       ; 020DD0F8 880180e0
	add      r0, r0, #0x2380          ; 020DD0FC 8e0d80e2
	stm      r0, {r2, r3}             ; 020DD100 0c0080e8
	ldr      r0, [ip, #0x1c]          ; 020DD104 1c009ce5
	ldrsh    r2, [r6, #8]             ; 020DD108 f820d6e1
	add      r0, r0, r8, lsl #1       ; 020DD10C 880080e0
	add      r0, r0, #0x2400          ; 020DD110 090b80e2
	lsl      r1, r1, #0x10            ; 020DD114 0118a0e1
	strh     r2, [r0, #0xc0]          ; 020DD118 b02cc0e1
	asr      r8, r1, #0x10            ; 020DD11C 4188a0e1
.loc_020DD120:
	add      r0, r7, #1               ; 020DD120 010087e2
	lsl      r0, r0, #0x10            ; 020DD124 0008a0e1
	asr      r7, r0, #0x10            ; 020DD128 4078a0e1
	cmp      r7, #8                   ; 020DD12C 080057e3
	blt      .loc_020DD0B0            ; 020DD130 deffffba
	mov      r0, r8                   ; 020DD134 0800a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020DD138 f081bde8
	.word    0x0223B3A8          ; 020DD13C


Sub_020DD140::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020DD140, 0xBC bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020DD140 08402de9
	cmp      r0, #0                   ; 020DD144 000050e3
	mov      r3, #1                   ; 020DD148 0130a0e3
	bne      .loc_020DD1A4            ; 020DD14C 1400001a
	ldr      r2, [pc, #0xa0]          ; 020DD150 a0209fe5
	mov      ip, #8                   ; 020DD154 08c0a0e3
.loc_020DD158:
	ldr      r0, [r2]                 ; 020DD158 000092e5
	ldr      r0, [r0, #0x1c]          ; 020DD15C 1c0090e5
	add      r0, r0, #0x2500          ; 020DD160 250c80e2
	ldrsh    lr, [r0, #0x14]          ; 020DD164 f4e1d0e1
	sub      lr, lr, #1               ; 020DD168 01e04ee2
	strh     lr, [r0, #0x14]          ; 020DD16C b4e1c0e1
	ldr      r0, [r2]                 ; 020DD170 000092e5
	ldr      r0, [r0, #0x1c]          ; 020DD174 1c0090e5
	add      r0, r0, #0x2500          ; 020DD178 250c80e2
	ldrsh    lr, [r0, #0x14]          ; 020DD17C f4e1d0e1
	cmp      lr, #0                   ; 020DD180 00005ee3
	strhlt   ip, [r0, #0x14]          ; 020DD184 b4c1c0b1
	ldr      r0, [r2]                 ; 020DD188 000092e5
	ldr      r0, [r0, #0x1c]          ; 020DD18C 1c0090e5
	add      r0, r0, #0x2500          ; 020DD190 250c80e2
	ldrsh    r0, [r0, #0x14]          ; 020DD194 f401d0e1
	tst      r1, r3, lsl r0           ; 020DD198 130011e1
	beq      .loc_020DD158            ; 020DD19C edffff0a
	pop      {r3, pc}                 ; 020DD1A0 0880bde8
.loc_020DD1A4:
	ldr      r2, [pc, #0x4c]          ; 020DD1A4 4c209fe5
	mov      ip, #0                   ; 020DD1A8 00c0a0e3
.loc_020DD1AC:
	ldr      r0, [r2]                 ; 020DD1AC 000092e5
	ldr      r0, [r0, #0x1c]          ; 020DD1B0 1c0090e5
	add      r0, r0, #0x2500          ; 020DD1B4 250c80e2
	ldrsh    lr, [r0, #0x14]          ; 020DD1B8 f4e1d0e1
	add      lr, lr, #1               ; 020DD1BC 01e08ee2
	strh     lr, [r0, #0x14]          ; 020DD1C0 b4e1c0e1
	ldr      r0, [r2]                 ; 020DD1C4 000092e5
	ldr      r0, [r0, #0x1c]          ; 020DD1C8 1c0090e5
	add      r0, r0, #0x2500          ; 020DD1CC 250c80e2
	ldrsh    lr, [r0, #0x14]          ; 020DD1D0 f4e1d0e1
	cmp      lr, #8                   ; 020DD1D4 08005ee3
	strhgt   ip, [r0, #0x14]          ; 020DD1D8 b4c1c0c1
	ldr      r0, [r2]                 ; 020DD1DC 000092e5
	ldr      r0, [r0, #0x1c]          ; 020DD1E0 1c0090e5
	add      r0, r0, #0x2500          ; 020DD1E4 250c80e2
	ldrsh    r0, [r0, #0x14]          ; 020DD1E8 f401d0e1
	tst      r1, r3, lsl r0           ; 020DD1EC 130011e1
	beq      .loc_020DD1AC            ; 020DD1F0 edffff0a
	pop      {r3, pc}                 ; 020DD1F4 0880bde8
	.word    0x0223B3A8          ; 020DD1F8


Sub_020DD1FC::
; General logic (not yet identified)
; arm at 0x020DD1FC, 0x1C8 bytes
; calls: Sub_020CB68C, Sub_020E2FAC, Sub_02093330, Sub_020EA1E0, FarmGetCount
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020DD1FC 38402de9
	ldr      r4, [pc, #0x1b8]         ; 020DD200 b8419fe5
	cmp      r0, #8                   ; 020DD204 080050e3
	mov      r5, #8                   ; 020DD208 0850a0e3
	addls    pc, pc, r0, lsl #2       ; 020DD20C 00f18f90
	pop      {r3, r4, r5, pc}         ; 020DD210 3880bde8
.loc_020DD214:
	pop      {r3, r4, r5, pc}         ; 020DD214 3880bde8
.loc_020DD218:
	b        .loc_020DD238            ; 020DD218 060000ea
.loc_020DD21C:
	b        .loc_020DD278            ; 020DD21C 150000ea
.loc_020DD220:
	b        .loc_020DD2B8            ; 020DD220 240000ea
.loc_020DD224:
	b        .loc_020DD2F8            ; 020DD224 330000ea
.loc_020DD228:
	b        .loc_020DD338            ; 020DD228 420000ea
.loc_020DD22C:
	pop      {r3, r4, r5, pc}         ; 020DD22C 3880bde8
.loc_020DD230:
	pop      {r3, r4, r5, pc}         ; 020DD230 3880bde8
.loc_020DD234:
	b        .loc_020DD378            ; 020DD234 4f0000ea
.loc_020DD238:
	ldr      r1, [r4]                 ; 020DD238 001094e5
	mov      r0, #1                   ; 020DD23C 0100a0e3
	ldr      r1, [r1, #0x1c]          ; 020DD240 1c1091e5
	add      r1, r1, #0x22            ; 020DD244 221081e2
	add      r1, r1, #0x2500          ; 020DD248 251c81e2
	bl       Sub_020CB68C             ; 020DD24C 0eb9ffeb
	mov      r0, #2                   ; 020DD250 0200a0e3
	bl       Sub_020E2FAC             ; 020DD254 541700eb
	mov      r0, r5                   ; 020DD258 0500a0e1
	bl       Sub_02093330             ; 020DD25C 33d8feeb
	ldr      r0, [r4]                 ; 020DD260 000094e5
	ldr      r0, [r0, #0x1c]          ; 020DD264 1c0090e5
	add      r0, r0, #0x22            ; 020DD268 220080e2
	add      r0, r0, #0x2500          ; 020DD26C 250c80e2
	bl       Sub_020EA1E0             ; 020DD270 da3300eb
	pop      {r3, r4, r5, pc}         ; 020DD274 3880bde8
.loc_020DD278:
	ldr      r1, [r4]                 ; 020DD278 001094e5
	mov      r0, #2                   ; 020DD27C 0200a0e3
	ldr      r1, [r1, #0x1c]          ; 020DD280 1c1091e5
	add      r1, r1, #0x22            ; 020DD284 221081e2
	add      r1, r1, #0x2500          ; 020DD288 251c81e2
	bl       Sub_020CB68C             ; 020DD28C feb8ffeb
	mov      r0, #4                   ; 020DD290 0400a0e3
	bl       Sub_020E2FAC             ; 020DD294 441700eb
	mov      r0, r5                   ; 020DD298 0500a0e1
	bl       Sub_02093330             ; 020DD29C 23d8feeb
	ldr      r0, [r4]                 ; 020DD2A0 000094e5
	ldr      r0, [r0, #0x1c]          ; 020DD2A4 1c0090e5
	add      r0, r0, #0x22            ; 020DD2A8 220080e2
	add      r0, r0, #0x2500          ; 020DD2AC 250c80e2
	bl       Sub_020EA1E0             ; 020DD2B0 ca3300eb
	pop      {r3, r4, r5, pc}         ; 020DD2B4 3880bde8
.loc_020DD2B8:
	ldr      r1, [r4]                 ; 020DD2B8 001094e5
	mov      r0, #3                   ; 020DD2BC 0300a0e3
	ldr      r1, [r1, #0x1c]          ; 020DD2C0 1c1091e5
	add      r1, r1, #0x22            ; 020DD2C4 221081e2
	add      r1, r1, #0x2500          ; 020DD2C8 251c81e2
	bl       Sub_020CB68C             ; 020DD2CC eeb8ffeb
	mov      r0, r5                   ; 020DD2D0 0500a0e1
	bl       Sub_020E2FAC             ; 020DD2D4 341700eb
	mov      r0, r5                   ; 020DD2D8 0500a0e1
	bl       Sub_02093330             ; 020DD2DC 13d8feeb
	ldr      r0, [r4]                 ; 020DD2E0 000094e5
	ldr      r0, [r0, #0x1c]          ; 020DD2E4 1c0090e5
	add      r0, r0, #0x22            ; 020DD2E8 220080e2
	add      r0, r0, #0x2500          ; 020DD2EC 250c80e2
	bl       Sub_020EA1E0             ; 020DD2F0 ba3300eb
	pop      {r3, r4, r5, pc}         ; 020DD2F4 3880bde8
.loc_020DD2F8:
	ldr      r1, [r4]                 ; 020DD2F8 001094e5
	mov      r0, #4                   ; 020DD2FC 0400a0e3
	ldr      r1, [r1, #0x1c]          ; 020DD300 1c1091e5
	add      r1, r1, #0x22            ; 020DD304 221081e2
	add      r1, r1, #0x2500          ; 020DD308 251c81e2
	bl       Sub_020CB68C             ; 020DD30C deb8ffeb
	mov      r0, #0x10                ; 020DD310 1000a0e3
	bl       Sub_020E2FAC             ; 020DD314 241700eb
	mov      r0, r5                   ; 020DD318 0500a0e1
	bl       Sub_02093330             ; 020DD31C 03d8feeb
	ldr      r0, [r4]                 ; 020DD320 000094e5
	ldr      r0, [r0, #0x1c]          ; 020DD324 1c0090e5
	add      r0, r0, #0x22            ; 020DD328 220080e2
	add      r0, r0, #0x2500          ; 020DD32C 250c80e2
	bl       Sub_020EA1E0             ; 020DD330 aa3300eb
	pop      {r3, r4, r5, pc}         ; 020DD334 3880bde8
.loc_020DD338:
	ldr      r1, [r4]                 ; 020DD338 001094e5
	mov      r0, #5                   ; 020DD33C 0500a0e3
	ldr      r1, [r1, #0x1c]          ; 020DD340 1c1091e5
	add      r1, r1, #0x22            ; 020DD344 221081e2
	add      r1, r1, #0x2500          ; 020DD348 251c81e2
	bl       Sub_020CB68C             ; 020DD34C ceb8ffeb
	mov      r0, #0x20                ; 020DD350 2000a0e3
	bl       Sub_020E2FAC             ; 020DD354 141700eb
	mov      r0, r5                   ; 020DD358 0500a0e1
	bl       Sub_02093330             ; 020DD35C f3d7feeb
	ldr      r0, [r4]                 ; 020DD360 000094e5
	ldr      r0, [r0, #0x1c]          ; 020DD364 1c0090e5
	add      r0, r0, #0x22            ; 020DD368 220080e2
	add      r0, r0, #0x2500          ; 020DD36C 250c80e2
	bl       Sub_020EA1E0             ; 020DD370 9a3300eb
	pop      {r3, r4, r5, pc}         ; 020DD374 3880bde8
.loc_020DD378:
	ldr      r1, [r4]                 ; 020DD378 001094e5
	mov      r0, r5                   ; 020DD37C 0500a0e1
	ldr      r1, [r1, #0x1c]          ; 020DD380 1c1091e5
	add      r1, r1, #0x22            ; 020DD384 221081e2
	add      r1, r1, #0x2500          ; 020DD388 251c81e2
	bl       Sub_020CB68C             ; 020DD38C beb8ffeb
	ldr      r0, [r4]                 ; 020DD390 000094e5
	ldr      r0, [r0, #0x1c]          ; 020DD394 1c0090e5
	add      r0, r0, #0x22            ; 020DD398 220080e2
	add      r0, r0, #0x2500          ; 020DD39C 250c80e2
	bl       Sub_020EA1E0             ; 020DD3A0 8e3300eb
	bl       FarmGetCount             ; 020DD3A4 1c45ffeb
	lsl      r0, r0, #0x13            ; 020DD3A8 8009a0e1
	asr      r0, r0, #0x10            ; 020DD3AC 4008a0e1
	bl       Sub_02093330             ; 020DD3B0 ded7feeb
	mov      r0, #0x1e                ; 020DD3B4 1e00a0e3
	bl       Sub_020E2FAC             ; 020DD3B8 fb1600eb
	pop      {r3, r4, r5, pc}         ; 020DD3BC 3880bde8
	.word    0x0223B3A8          ; 020DD3C0


DigireportSub_020DD3C4::
; Contains a loop
; arm at 0x020DD3C4, 0x1AC bytes
; calls: SaveDigimonFindSlot, DigireportSub_021100A8, SaveDigimonGet
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DD3C4 f04f2de9
	sub      sp, sp, #0x14            ; 020DD3C8 14d04de2
	ldr      r4, [pc, #0x198]         ; 020DD3CC 98419fe5
	ldr      r0, [r4]                 ; 020DD3D0 000094e5
	cmp      r0, #0                   ; 020DD3D4 000050e3
	beq      .loc_020DD43C            ; 020DD3D8 1700000a
	mov      r1, #0                   ; 020DD3DC 0010a0e3
	mov      r2, r1                   ; 020DD3E0 0120a0e1
	mvn      r0, #0                   ; 020DD3E4 0000e0e3
.loc_020DD3E8:
	ldr      r6, [r4]                 ; 020DD3E8 006094e5
	add      r3, r1, #1               ; 020DD3EC 013081e2
	ldr      r5, [r6, #0x1c]          ; 020DD3F0 1c5096e5
	lsl      r3, r3, #0x10            ; 020DD3F4 0338a0e1
	add      r5, r5, r1, lsl #4       ; 020DD3F8 015285e0
	str      r2, [r5, #0x80]          ; 020DD3FC 802085e5
	str      r2, [r5, #0x84]          ; 020DD400 842085e5
	ldr      r5, [r6, #0x1c]          ; 020DD404 1c5096e5
	add      r5, r5, r1, lsl #4       ; 020DD408 015285e0
	strh     r0, [r5, #0x88]          ; 020DD40C b808c5e1
	ldr      r5, [r4]                 ; 020DD410 005094e5
	ldr      r5, [r5, #0x1c]          ; 020DD414 1c5095e5
	add      r5, r5, r1, lsl #4       ; 020DD418 015285e0
	strh     r0, [r5, #0x8a]          ; 020DD41C ba08c5e1
	ldr      r5, [r4]                 ; 020DD420 005094e5
	ldr      r5, [r5, #0x1c]          ; 020DD424 1c5095e5
	add      r5, r5, r1, lsl #4       ; 020DD428 015285e0
	asr      r1, r3, #0x10            ; 020DD42C 4318a0e1
	strh     r0, [r5, #0x8c]          ; 020DD430 bc08c5e1
	cmp      r1, #0x28                ; 020DD434 280051e3
	blt      .loc_020DD3E8            ; 020DD438 eaffffba
.loc_020DD43C:
	bl       #0x22484b8               ; 020DD43C 1dac05eb
	mov      sb, r0                   ; 020DD440 0090a0e1
	ldr      r0, [sb]                 ; 020DD444 000099e5
	mov      r8, #0                   ; 020DD448 0080a0e3
	mov      sl, r8                   ; 020DD44C 08a0a0e1
	cmp      r0, #0                   ; 020DD450 000050e3
	ble      .loc_020DD55C            ; 020DD454 400000da
	ldr      r5, [pc, #0x10c]         ; 020DD458 0c519fe5
	add      r7, sp, #0x10            ; 020DD45C 10708de2
	add      r6, sp, #0xe             ; 020DD460 0e608de2
	add      fp, sp, #0xc             ; 020DD464 0cb08de2
	mvn      r4, #0                   ; 020DD468 0040e0e3
.loc_020DD46C:
	add      r2, sb, sl, lsl #4       ; 020DD46C 0a2289e0
	ldr      r1, [r2, #0xc]           ; 020DD470 0c1092e5
	ldr      r0, [r2, #8]             ; 020DD474 080092e5
	cmp      r1, #0                   ; 020DD478 000051e3
	cmpeq    r0, #0                   ; 020DD47C 00005003
	beq      .loc_020DD544            ; 020DD480 2f00000a
	ldrsh    r2, [r2, #0x10]          ; 020DD484 f021d2e1
	cmp      r2, #0                   ; 020DD488 000052e3
	blt      .loc_020DD544            ; 020DD48C 2c0000ba
	bl       SaveDigimonFindSlot      ; 020DD490 5a42ffeb
	cmp      r0, r4                   ; 020DD494 040050e1
	beq      .loc_020DD544            ; 020DD498 2900000a
	str      r7, [sp]                 ; 020DD49C 00708de5
	stmib    sp, {r6, fp}             ; 020DD4A0 40088de9
	add      r1, sb, sl, lsl #4       ; 020DD4A4 0a1289e0
	ldr      r0, [r1, #4]             ; 020DD4A8 040091e5
	ldrsh    r3, [r1, #0x10]          ; 020DD4AC f031d1e1
	lsl      r2, r0, #0x10            ; 020DD4B0 0028a0e1
	ldr      r0, [r1, #8]             ; 020DD4B4 080091e5
	ldr      r1, [r1, #0xc]           ; 020DD4B8 0c1091e5
	asr      r2, r2, #0x10            ; 020DD4BC 4228a0e1
	bl       DigireportSub_021100A8   ; 020DD4C0 f8ca00eb
	add      r1, sb, sl, lsl #4       ; 020DD4C4 0a1289e0
	ldr      r0, [r1, #8]             ; 020DD4C8 080091e5
	ldr      r1, [r1, #0xc]           ; 020DD4CC 0c1091e5
	bl       SaveDigimonFindSlot      ; 020DD4D0 4a42ffeb
	bl       SaveDigimonGet           ; 020DD4D4 6242ffeb
	ldr      r0, [r5]                 ; 020DD4D8 000095e5
	cmp      r0, #0                   ; 020DD4DC 000050e3
	beq      .loc_020DD538            ; 020DD4E0 1400000a
	ldr      r1, [r0, #0x1c]          ; 020DD4E4 1c1090e5
	add      r2, sb, sl, lsl #4       ; 020DD4E8 0a2289e0
	add      r1, r1, r8, lsl #4       ; 020DD4EC 081281e0
	add      r2, r2, #8               ; 020DD4F0 082082e2
	add      r1, r1, #0x80            ; 020DD4F4 801081e2
	ldm      r2, {r2, r3}             ; 020DD4F8 0c0092e8
	stm      r1, {r2, r3}             ; 020DD4FC 0c0081e8
	ldr      r0, [r0, #0x1c]          ; 020DD500 1c0090e5
	ldrsh    r1, [sp, #0xc]           ; 020DD504 fc10dde1
	add      r0, r0, r8, lsl #4       ; 020DD508 080280e0
	strh     r1, [r0, #0x88]          ; 020DD50C b818c0e1
	ldr      r0, [r5]                 ; 020DD510 000095e5
	ldrsh    r1, [sp, #0x10]          ; 020DD514 f011dde1
	ldr      r0, [r0, #0x1c]          ; 020DD518 1c0090e5
	add      r0, r0, r8, lsl #4       ; 020DD51C 080280e0
	strh     r1, [r0, #0x8a]          ; 020DD520 ba18c0e1
	ldr      r0, [r5]                 ; 020DD524 000095e5
	ldrsh    r1, [sp, #0xe]           ; 020DD528 fe10dde1
	ldr      r0, [r0, #0x1c]          ; 020DD52C 1c0090e5
	add      r0, r0, r8, lsl #4       ; 020DD530 080280e0
	strh     r1, [r0, #0x8c]          ; 020DD534 bc18c0e1
.loc_020DD538:
	add      r0, r8, #1               ; 020DD538 010088e2
	lsl      r0, r0, #0x10            ; 020DD53C 0008a0e1
	asr      r8, r0, #0x10            ; 020DD540 4088a0e1
.loc_020DD544:
	add      r0, sl, #1               ; 020DD544 01008ae2
	lsl      r0, r0, #0x10            ; 020DD548 0008a0e1
	ldr      r1, [sb]                 ; 020DD54C 001099e5
	asr      sl, r0, #0x10            ; 020DD550 40a8a0e1
	cmp      r1, r0, asr #16          ; 020DD554 400851e1
	bgt      .loc_020DD46C            ; 020DD558 c3ffffca
.loc_020DD55C:
	mov      r0, sb                   ; 020DD55C 0900a0e1
	bl       #0x22485b0               ; 020DD560 12ac05eb
	add      sp, sp, #0x14            ; 020DD564 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD568 f08fbde8
	.word    0x0223B3A8          ; 020DD56C


DigireportSub_020DD570::
; Contains a loop
; arm at 0x020DD570, 0x134 bytes
; calls: SaveDigimonGet, DigimonUidValid, Sub_020AE508, DigireportSub_02110254, DigireportSub_02110318
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020DD570 f0432de9
	sub      sp, sp, #0xc             ; 020DD574 0cd04de2
	ldr      r2, [pc, #0x120]         ; 020DD578 20219fe5
	ldr      r0, [r2]                 ; 020DD57C 000092e5
	cmp      r0, #0                   ; 020DD580 000050e3
	beq      .loc_020DD5D4            ; 020DD584 1200000a
	mov      r0, #0                   ; 020DD588 0000a0e3
	mov      r6, r0                   ; 020DD58C 0060a0e1
	mvn      r4, #0                   ; 020DD590 0040e0e3
.loc_020DD594:
	ldr      r5, [r2]                 ; 020DD594 005092e5
	add      r1, r0, #1               ; 020DD598 011080e2
	ldr      r3, [r5, #0x1c]          ; 020DD59C 1c3095e5
	lsl      r1, r1, #0x10            ; 020DD5A0 0118a0e1
	str      r6, [r3, r0, lsl #4]!    ; 020DD5A4 0062a3e7
	str      r6, [r3, #4]             ; 020DD5A8 046083e5
	ldr      r3, [r5, #0x1c]          ; 020DD5AC 1c3095e5
	add      r3, r3, r0, lsl #4       ; 020DD5B0 003283e0
	str      r4, [r3, #8]             ; 020DD5B4 084083e5
	ldr      r3, [r2]                 ; 020DD5B8 003092e5
	ldr      r3, [r3, #0x1c]          ; 020DD5BC 1c3093e5
	add      r3, r3, r0, lsl #4       ; 020DD5C0 003283e0
	asr      r0, r1, #0x10            ; 020DD5C4 4108a0e1
	str      r4, [r3, #0xc]           ; 020DD5C8 0c4083e5
	cmp      r0, #8                   ; 020DD5CC 080050e3
	blt      .loc_020DD594            ; 020DD5D0 efffffba
.loc_020DD5D4:
	mov      r8, #0                   ; 020DD5D4 0080a0e3
	ldr      r4, [pc, #0xc0]          ; 020DD5D8 c0409fe5
	mov      sb, r8                   ; 020DD5DC 0890a0e1
	add      r6, sp, #8               ; 020DD5E0 08608de2
	add      r5, sp, #4               ; 020DD5E4 04508de2
.loc_020DD5E8:
	mov      r0, sb                   ; 020DD5E8 0900a0e1
	bl       SaveDigimonGet           ; 020DD5EC 1c42ffeb
	mov      r7, r0                   ; 020DD5F0 0070a0e1
	bl       DigimonUidValid          ; 020DD5F4 2342ffeb
	cmp      r0, #0                   ; 020DD5F8 000050e3
	beq      .loc_020DD684            ; 020DD5FC 2000000a
	ldm      r7, {r0, r1}             ; 020DD600 030097e8
	bl       Sub_020AE508             ; 020DD604 bf43ffeb
	cmp      r0, #0                   ; 020DD608 000050e3
	beq      .loc_020DD684            ; 020DD60C 1c00000a
	ldm      r7, {r0, r1}             ; 020DD610 030097e8
	bl       DigireportSub_02110254   ; 020DD614 0ecb00eb
	cmp      r0, #0                   ; 020DD618 000050e3
	blt      .loc_020DD684            ; 020DD61C 180000ba
	lsl      r2, r0, #0x18            ; 020DD620 002ca0e1
	str      r6, [sp]                 ; 020DD624 00608de5
	mov      r3, r5                   ; 020DD628 0530a0e1
	asr      r2, r2, #0x18            ; 020DD62C 422ca0e1
	ldm      r7, {r0, r1}             ; 020DD630 030097e8
	bl       DigireportSub_02110318   ; 020DD634 37cb00eb
	ldr      r1, [r4]                 ; 020DD638 001094e5
	cmp      r1, #0                   ; 020DD63C 000051e3
	beq      .loc_020DD678            ; 020DD640 0c00000a
	ldr      r0, [r1, #0x1c]          ; 020DD644 1c0091e5
	ldm      r7, {r2, r3}             ; 020DD648 0c0097e8
	add      r0, r0, r8, lsl #4       ; 020DD64C 080280e0
	stm      r0, {r2, r3}             ; 020DD650 0c0080e8
	ldr      r0, [r1, #0x1c]          ; 020DD654 1c0091e5
	ldrsh    r1, [sp, #4]             ; 020DD658 f410dde1
	add      r0, r0, r8, lsl #4       ; 020DD65C 080280e0
	str      r1, [r0, #8]             ; 020DD660 081080e5
	ldr      r0, [r4]                 ; 020DD664 000094e5
	ldr      r1, [sp, #8]             ; 020DD668 08109de5
	ldr      r0, [r0, #0x1c]          ; 020DD66C 1c0090e5
	add      r0, r0, r8, lsl #4       ; 020DD670 080280e0
	str      r1, [r0, #0xc]           ; 020DD674 0c1080e5
.loc_020DD678:
	add      r0, r8, #1               ; 020DD678 010088e2
	lsl      r0, r0, #0x10            ; 020DD67C 0008a0e1
	asr      r8, r0, #0x10            ; 020DD680 4088a0e1
.loc_020DD684:
	add      r0, sb, #1               ; 020DD684 010089e2
	lsl      r0, r0, #0x10            ; 020DD688 0008a0e1
	asr      sb, r0, #0x10            ; 020DD68C 4098a0e1
	cmp      sb, #0x28                ; 020DD690 280059e3
	blt      .loc_020DD5E8            ; 020DD694 d3ffffba
	add      sp, sp, #0xc             ; 020DD698 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020DD69C f083bde8
	.word    0x0223B3A8          ; 020DD6A0


DigireportSub_020DD6A4::
; General logic (not yet identified)
; arm at 0x020DD6A4, 0x10C bytes
; calls: DigireportSub_020DCA54, DigireportSub_02112AA4, DigireportSub_020DD3C4, DigireportSub_020DD570, DigireportSub_020DCCA0, Sub_020AED04
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020DD6A4 10402de9
	bl       DigireportSub_020DCA54   ; 020DD6A8 e9fcffeb
	bl       DigireportSub_02112AA4   ; 020DD6AC fcd400eb
	bl       DigireportSub_020DD3C4   ; 020DD6B0 43ffffeb
	bl       DigireportSub_020DD570   ; 020DD6B4 adffffeb
	ldr      r4, [pc, #0xec]          ; 020DD6B8 ec409fe5
	mov      r1, #0                   ; 020DD6BC 0010a0e3
	ldr      r0, [r4]                 ; 020DD6C0 000094e5
	ldr      r0, [r0, #0x1c]          ; 020DD6C4 1c0090e5
	add      r0, r0, #0x2500          ; 020DD6C8 250c80e2
	strh     r1, [r0, #0x18]          ; 020DD6CC b811c0e1
	bl       DigireportSub_020DCCA0   ; 020DD6D0 72fdffeb
	cmp      r0, #0                   ; 020DD6D4 000050e3
	ldrne    r0, [r4]                 ; 020DD6D8 00009415
	movne    r1, #1                   ; 020DD6DC 0110a013
	ldrne    r0, [r0, #0x1c]          ; 020DD6E0 1c009015
	mov      r4, #0                   ; 020DD6E4 0040a0e3
	addne    r0, r0, #0x2500          ; 020DD6E8 250c8012
	strhne   r1, [r0, #0x18]          ; 020DD6EC b811c011
	mov      r0, r4                   ; 020DD6F0 0400a0e1
	bl       Sub_020AED04             ; 020DD6F4 8245ffeb
	ldr      r2, [pc, #0xac]          ; 020DD6F8 ac209fe5
	ldr      r1, [r2]                 ; 020DD6FC 001092e5
	ldr      r1, [r1, #0x1c]          ; 020DD700 1c1091e5
	add      r1, r1, #0x2500          ; 020DD704 251c81e2
	strh     r4, [r1, #0x1e]          ; 020DD708 be41c1e1
	ldr      r1, [r0, #4]             ; 020DD70C 041090e5
	ldr      r0, [r0]                 ; 020DD710 000090e5
	cmp      r1, #0                   ; 020DD714 000051e3
	cmpeq    r0, #0                   ; 020DD718 00005003
	ldrne    r0, [r2]                 ; 020DD71C 00009215
	movne    r1, #1                   ; 020DD720 0110a013
	ldrne    r0, [r0, #0x1c]          ; 020DD724 1c009015
	mov      r2, #0                   ; 020DD728 0020a0e3
	addne    r0, r0, #0x2500          ; 020DD72C 250c8012
	strhne   r1, [r0, #0x1e]          ; 020DD730 be11c011
	ldr      r1, [pc, #0x70]          ; 020DD734 70109fe5
	ldr      r0, [r1]                 ; 020DD738 000091e5
	ldr      r0, [r0, #0x1c]          ; 020DD73C 1c0090e5
	add      r0, r0, #0x2500          ; 020DD740 250c80e2
	strh     r2, [r0, #0x1c]          ; 020DD744 bc21c0e1
	ldr      r0, [r1]                 ; 020DD748 000091e5
	ldr      r1, [r0, #0x1c]          ; 020DD74C 1c1090e5
	ldr      r0, [r1, #0x84]          ; 020DD750 840091e5
	ldr      r2, [r1, #0x80]          ; 020DD754 802091e5
	cmp      r0, #0                   ; 020DD758 000050e3
	cmpeq    r2, #0                   ; 020DD75C 00005203
	addne    r0, r1, #0x2500          ; 020DD760 250c8112
	movne    r1, #1                   ; 020DD764 0110a013
	strhne   r1, [r0, #0x1c]          ; 020DD768 bc11c011
	ldr      r1, [pc, #0x38]          ; 020DD76C 38109fe5
	mov      r2, #0                   ; 020DD770 0020a0e3
	ldr      r0, [r1]                 ; 020DD774 000091e5
	ldr      r0, [r0, #0x1c]          ; 020DD778 1c0090e5
	add      r0, r0, #0x2500          ; 020DD77C 250c80e2
	strh     r2, [r0, #0x1a]          ; 020DD780 ba21c0e1
	ldr      r0, [r1]                 ; 020DD784 000091e5
	ldr      r1, [r0, #0x1c]          ; 020DD788 1c1090e5
	ldr      r0, [r1, #4]             ; 020DD78C 040091e5
	ldr      r2, [r1]                 ; 020DD790 002091e5
	cmp      r0, #0                   ; 020DD794 000050e3
	cmpeq    r2, #0                   ; 020DD798 00005203
	addne    r0, r1, #0x2500          ; 020DD79C 250c8112
	movne    r1, #1                   ; 020DD7A0 0110a013
	strhne   r1, [r0, #0x1a]          ; 020DD7A4 ba11c011
	pop      {r4, pc}                 ; 020DD7A8 1080bde8
	.word    0x0223B3A8          ; 020DD7AC


Sub_020DD7B0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020DD7B0, 0x17DC bytes
; calls: ScreenEffectStart, Format_020DF3B4, MsgWindowIsClosed, Format_020DF45C, Sub_020930A8, Sub_020DF2E8, Sub_020930F4, ScreenEffectIsIdle ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DD7B0 f84f2de9
	sub      sp, sp, #0xc0            ; 020DD7B4 c0d04de2
	ldr      sb, [pc, #0xd58]         ; 020DD7B8 589d9fe5
	; ptr 0x02143D10
	ldr      r4, [pc, #0xd58]         ; 020DD7BC 584d9fe5
	add      r3, sp, #0xa0            ; 020DD7C0 a0308de2
	mov      r2, #8                   ; 020DD7C4 0820a0e3
.loc_020DD7C8:
	ldrh     r0, [r4, #2]             ; 020DD7C8 b200d4e1
	ldrh     r1, [r4], #4             ; 020DD7CC b410d4e0
	subs     r2, r2, #1               ; 020DD7D0 012052e2
	strh     r0, [r3, #2]             ; 020DD7D4 b200c3e1
	strh     r1, [r3], #4             ; 020DD7D8 b410c3e0
	bne      .loc_020DD7C8            ; 020DD7DC f9ffff1a
	ldr      r0, [sb]                 ; 020DD7E0 000099e5
	mov      r4, #0                   ; 020DD7E4 0040a0e3
	ldr      r2, [r0, #0x1c]          ; 020DD7E8 1c2090e5
	ldr      r8, [pc, #0xd2c]         ; 020DD7EC 2c8d9fe5
	add      r1, r2, #0x2500          ; 020DD7F0 251c82e2
	ldrsh    r0, [r1, #0x10]          ; 020DD7F4 f001d1e1
	mov      r7, r4                   ; 020DD7F8 0470a0e1
	mov      r5, r4                   ; 020DD7FC 0450a0e1
	mov      r6, r4                   ; 020DD800 0460a0e1
	cmp      r0, r8                   ; 020DD804 080050e1
	bgt      .loc_020DD8E0            ; 020DD808 340000ca
	bge      .loc_020DE5DC            ; 020DD80C 720300aa
	cmp      r0, #0xca                ; 020DD810 ca0050e3
	bgt      .loc_020DD888            ; 020DD814 1b0000ca
	cmp      r0, #0xca                ; 020DD818 ca0050e3
	ldr      r8, [pc, #0xcf4]         ; 020DD81C f48c9fe5
	mov      sl, #1                   ; 020DD820 01a0a0e3
	movge    sb, r4                   ; 020DD824 0490a0a1
	bge      .loc_020DDCF4            ; 020DD828 310100aa
	cmp      r0, #0x64                ; 020DD82C 640050e3
	mov      r6, #4                   ; 020DD830 0460a0e3
	mov      r5, #2                   ; 020DD834 0250a0e3
	bgt      .loc_020DD864            ; 020DD838 090000ca
	cmp      r0, #0x64                ; 020DD83C 640050e3
	bge      .loc_020DD9CC            ; 020DD840 610000aa
	sub      r1, r0, #0x32            ; 020DD844 321040e2
	cmp      r1, #3                   ; 020DD848 030051e3
	addls    pc, pc, r1, lsl #2       ; 020DD84C 01f18f90
	b        .loc_020DEF80            ; 020DD850 ca0500ea
.loc_020DD854:
	b        .loc_020DDA0C            ; 020DD854 6c0000ea
.loc_020DD858:
	b        .loc_020DDA3C            ; 020DD858 770000ea
.loc_020DD85C:
	b        .loc_020DDB50            ; 020DD85C bb0000ea
.loc_020DD860:
	b        .loc_020DDB8C            ; 020DD860 c90000ea
.loc_020DD864:
	cmp      r0, #0xc8                ; 020DD864 c80050e3
	bgt      .loc_020DD878            ; 020DD868 020000ca
	beq      .loc_020DDBAC            ; 020DD86C ce00000a
	add      sp, sp, #0xc0            ; 020DD870 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD874 f88fbde8
.loc_020DD878:
	cmp      r0, #0xc9                ; 020DD878 c90050e3
	beq      .loc_020DDCC0            ; 020DD87C 0f01000a
	add      sp, sp, #0xc0            ; 020DD880 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD884 f88fbde8
.loc_020DD888:
	cmp      r0, #0x12c               ; 020DD888 4b0f50e3
	mov      r7, #2                   ; 020DD88C 0270a0e3
	mov      fp, #1                   ; 020DD890 01b0a0e3
	bgt      .loc_020DD8B4            ; 020DD894 060000ca
	cmp      r0, #0x12c               ; 020DD898 4b0f50e3
	mov      r5, #5                   ; 020DD89C 0550a0e3
	bge      .loc_020DDFD0            ; 020DD8A0 ca0100aa
	cmp      r0, #0xcb                ; 020DD8A4 cb0050e3
	beq      .loc_020DDF78            ; 020DD8A8 b201000a
	add      sp, sp, #0xc0            ; 020DD8AC c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD8B0 f88fbde8
.loc_020DD8B4:
	sub      r1, r8, #2               ; 020DD8B4 021048e2
	cmp      r0, r1                   ; 020DD8B8 010050e1
	bgt      .loc_020DD8CC            ; 020DD8BC 020000ca
	beq      .loc_020DE254            ; 020DD8C0 6302000a
	add      sp, sp, #0xc0            ; 020DD8C4 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD8C8 f88fbde8
.loc_020DD8CC:
	sub      r1, r8, #1               ; 020DD8CC 011048e2
	cmp      r0, r1                   ; 020DD8D0 010050e1
	beq      .loc_020DE2B4            ; 020DD8D4 7602000a
	add      sp, sp, #0xc0            ; 020DD8D8 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD8DC f88fbde8
.loc_020DD8E0:
	cmp      r0, #0x1f4               ; 020DD8E0 7d0f50e3
	ldr      sl, [pc, #0xc2c]         ; 020DD8E4 2cac9fe5
	mov      fp, #1                   ; 020DD8E8 01b0a0e3
	bgt      .loc_020DD97C            ; 020DD8EC 220000ca
	cmp      r0, #0x1f4               ; 020DD8F0 7d0f50e3
	mov      sl, #3                   ; 020DD8F4 03a0a0e3
	ldr      r7, [pc, #0xc18]         ; 020DD8F8 187c9fe5
	movge    r5, #4                   ; 020DD8FC 0450a0a3
	movge    r6, #2                   ; 020DD900 0260a0a3
	bge      .loc_020DEB08            ; 020DD904 7f0400aa
	add      r1, r8, #0x62            ; 020DD908 621088e2
	cmp      r0, r1                   ; 020DD90C 010050e1
	mov      sl, #2                   ; 020DD910 02a0a0e3
	bgt      .loc_020DD934            ; 020DD914 060000ca
	cmp      r0, r1                   ; 020DD918 010050e1
	mov      r5, #5                   ; 020DD91C 0550a0e3
	bge      .loc_020DE7FC            ; 020DD920 b50300aa
	cmp      r0, #0x190               ; 020DD924 190e50e3
	beq      .loc_020DE644            ; 020DD928 4503000a
	add      sp, sp, #0xc0            ; 020DD92C c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD930 f88fbde8
.loc_020DD934:
	add      r1, r8, #0x63            ; 020DD934 631088e2
	cmp      r0, r1                   ; 020DD938 010050e1
	bgt      .loc_020DD94C            ; 020DD93C 020000ca
	beq      .loc_020DE838            ; 020DD940 bc03000a
	add      sp, sp, #0xc0            ; 020DD944 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD948 f88fbde8
.loc_020DD94C:
	cmp      r0, #0x194               ; 020DD94C 650f50e3
	addgt    sp, sp, #0xc0            ; 020DD950 c0d08dc2
	popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD954 f88fbdc8
	add      r1, r8, #0x64            ; 020DD958 641088e2
	cmp      r0, r1                   ; 020DD95C 010050e1
	addlt    sp, sp, #0xc0            ; 020DD960 c0d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD964 f88fbdb8
	beq      .loc_020DEA38            ; 020DD968 3204000a
	cmp      r0, #0x194               ; 020DD96C 650f50e3
	beq      .loc_020DEA98            ; 020DD970 4804000a
	add      sp, sp, #0xc0            ; 020DD974 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD978 f88fbde8
.loc_020DD97C:
	add      r1, r8, #0xc7            ; 020DD97C c71088e2
	cmp      r0, r1                   ; 020DD980 010050e1
	bgt      .loc_020DD9A4            ; 020DD984 060000ca
	movge    r8, r4                   ; 020DD988 0480a0a1
	bge      .loc_020DEC80            ; 020DD98C bb0400aa
	add      r1, r8, #0xc6            ; 020DD990 c61088e2
	cmp      r0, r1                   ; 020DD994 010050e1
	beq      .loc_020DEC4C            ; 020DD998 ab04000a
	add      sp, sp, #0xc0            ; 020DD99C c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD9A0 f88fbde8
.loc_020DD9A4:
	add      r1, r8, #0xc8            ; 020DD9A4 c81088e2
	cmp      r0, r1                   ; 020DD9A8 010050e1
	bgt      .loc_020DD9BC            ; 020DD9AC 020000ca
	beq      .loc_020DEED8            ; 020DD9B0 4805000a
	add      sp, sp, #0xc0            ; 020DD9B4 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD9B8 f88fbde8
.loc_020DD9BC:
	cmp      r0, #0x1f8               ; 020DD9BC 7e0f50e3
	beq      .loc_020DEF30            ; 020DD9C0 5a05000a
	add      sp, sp, #0xc0            ; 020DD9C4 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DD9C8 f88fbde8
.loc_020DD9CC:
	mov      r1, r4                   ; 020DD9CC 0410a0e1
	mov      r2, r4                   ; 020DD9D0 0420a0e1
	mov      r0, #3                   ; 020DD9D4 0300a0e3
	mov      r3, #0x14                ; 020DD9D8 1430a0e3
	bl       ScreenEffectStart        ; 020DD9DC 826ffeeb
	ldr      r0, [sb]                 ; 020DD9E0 000099e5
	mov      r1, #0x12c               ; 020DD9E4 4b1fa0e3
	ldr      r0, [r0, #0x1c]          ; 020DD9E8 1c0090e5
	add      sp, sp, #0xc0            ; 020DD9EC c0d08de2
	add      r0, r0, #0x2500          ; 020DD9F0 250c80e2
	strh     r1, [r0, #0x10]          ; 020DD9F4 b011c0e1
	ldr      r0, [sb]                 ; 020DD9F8 000099e5
	ldr      r0, [r0, #0x1c]          ; 020DD9FC 1c0090e5
	add      r0, r0, #0x2500          ; 020DDA00 250c80e2
	strh     sl, [r0, #0x16]          ; 020DDA04 b6a1c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDA08 f88fbde8
.loc_020DDA0C:
	mov      r0, r4                   ; 020DDA0C 0400a0e1
	mov      r1, sl                   ; 020DDA10 0a10a0e1
	mov      r2, r5                   ; 020DDA14 0520a0e1
	bl       Format_020DF3B4          ; 020DDA18 650600eb
	ldr      r0, [sb]                 ; 020DDA1C 000099e5
	add      sp, sp, #0xc0            ; 020DDA20 c0d08de2
	ldr      r0, [r0, #0x1c]          ; 020DDA24 1c0090e5
	add      r0, r0, #0x2500          ; 020DDA28 250c80e2
	ldrsh    r1, [r0, #0x10]          ; 020DDA2C f011d0e1
	add      r1, r1, #1               ; 020DDA30 011081e2
	strh     r1, [r0, #0x10]          ; 020DDA34 b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDA38 f88fbde8
.loc_020DDA3C:
	bl       MsgWindowIsClosed        ; 020DDA3C 49f4feeb
	cmp      r0, #0                   ; 020DDA40 000050e3
	addeq    sp, sp, #0xc0            ; 020DDA44 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDA48 f88fbd08
	bl       Format_020DF45C          ; 020DDA4C 820600eb
	cmp      r0, #0                   ; 020DDA50 000050e3
	bne      .loc_020DDA8C            ; 020DDA54 0c00001a
	mov      r2, r4                   ; 020DDA58 0420a0e1
	mov      r0, #3                   ; 020DDA5C 0300a0e3
	mov      r1, sl                   ; 020DDA60 0a10a0e1
	mov      r3, #0x14                ; 020DDA64 1430a0e3
	bl       ScreenEffectStart        ; 020DDA68 5f6ffeeb
	ldr      r0, [sb]                 ; 020DDA6C 000099e5
	add      sp, sp, #0xc0            ; 020DDA70 c0d08de2
	ldr      r0, [r0, #0x1c]          ; 020DDA74 1c0090e5
	add      r0, r0, #0x2500          ; 020DDA78 250c80e2
	ldrsh    r1, [r0, #0x10]          ; 020DDA7C f011d0e1
	add      r1, r1, #1               ; 020DDA80 011081e2
	strh     r1, [r0, #0x10]          ; 020DDA84 b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDA88 f88fbde8
.loc_020DDA8C:
	bl       Format_020DF45C          ; 020DDA8C 720600eb
	cmp      r0, #1                   ; 020DDA90 010050e3
	addne    sp, sp, #0xc0            ; 020DDA94 c0d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDA98 f88fbd18
	ldr      r1, [sb]                 ; 020DDA9C 001099e5
	mov      r0, r4                   ; 020DDAA0 0400a0e1
	ldr      r1, [r1, #0x1c]          ; 020DDAA4 1c1091e5
	mov      r2, #0xca                ; 020DDAA8 ca20a0e3
	add      r1, r1, #0x2500          ; 020DDAAC 251c81e2
	strh     r2, [r1, #0x10]          ; 020DDAB0 b021c1e1
	bl       Sub_020930A8             ; 020DDAB4 7bd5feeb
	mov      r0, r4                   ; 020DDAB8 0400a0e1
	mov      r1, sl                   ; 020DDABC 0a10a0e1
	mov      r2, r4                   ; 020DDAC0 0420a0e1
	bl       Sub_020DF2E8             ; 020DDAC4 070600eb
	mov      r0, sl                   ; 020DDAC8 0a00a0e1
	mov      r1, sl                   ; 020DDACC 0a10a0e1
	mov      r2, r6                   ; 020DDAD0 0620a0e1
	bl       Sub_020DF2E8             ; 020DDAD4 030600eb
	bl       Sub_020930F4             ; 020DDAD8 85d5feeb
	cmp      r0, #0                   ; 020DDADC 000050e3
	addeq    sp, sp, #0xc0            ; 020DDAE0 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDAE4 f88fbd08
	ldr      r0, [sb]                 ; 020DDAE8 000099e5
	ldr      r0, [r0, #0x1c]          ; 020DDAEC 1c0090e5
	add      r0, r0, #0x2500          ; 020DDAF0 250c80e2
	ldrsh    r0, [r0, #0x20]          ; 020DDAF4 f002d0e1
	cmp      r0, #0                   ; 020DDAF8 000050e3
	beq      .loc_020DDB28            ; 020DDAFC 0900000a
	mov      r1, r4                   ; 020DDB00 0410a0e1
	mov      r2, r4                   ; 020DDB04 0420a0e1
	mov      r0, r5                   ; 020DDB08 0500a0e1
	bl       Sub_020DF2E8             ; 020DDB0C f50500eb
	mov      r1, sl                   ; 020DDB10 0a10a0e1
	mov      r2, r4                   ; 020DDB14 0420a0e1
	mov      r0, #3                   ; 020DDB18 0300a0e3
	bl       Sub_020DF2E8             ; 020DDB1C f10500eb
	add      sp, sp, #0xc0            ; 020DDB20 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDB24 f88fbde8
.loc_020DDB28:
	mov      r1, sl                   ; 020DDB28 0a10a0e1
	mov      r2, r4                   ; 020DDB2C 0420a0e1
	mov      r0, r5                   ; 020DDB30 0500a0e1
	bl       Sub_020DF2E8             ; 020DDB34 eb0500eb
	mov      r1, r4                   ; 020DDB38 0410a0e1
	mov      r2, r4                   ; 020DDB3C 0420a0e1
	mov      r0, #3                   ; 020DDB40 0300a0e3
	bl       Sub_020DF2E8             ; 020DDB44 e70500eb
	add      sp, sp, #0xc0            ; 020DDB48 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDB4C f88fbde8
.loc_020DDB50:
	mov      r0, r4                   ; 020DDB50 0400a0e1
	bl       ScreenEffectIsIdle       ; 020DDB54 716ffeeb
	cmp      r0, #0                   ; 020DDB58 000050e3
	addeq    sp, sp, #0xc0            ; 020DDB5C c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDB60 f88fbd08
	bl       Sub_0208F2F8             ; 020DDB64 e3c5feeb
	bl       Sub_02092F3C             ; 020DDB68 f3d4feeb
	ldr      r0, [sb]                 ; 020DDB6C 000099e5
	add      sp, sp, #0xc0            ; 020DDB70 c0d08de2
	ldr      r0, [r0, #0x1c]          ; 020DDB74 1c0090e5
	add      r0, r0, #0x2500          ; 020DDB78 250c80e2
	ldrsh    r1, [r0, #0x10]          ; 020DDB7C f011d0e1
	add      r1, r1, #1               ; 020DDB80 011081e2
	strh     r1, [r0, #0x10]          ; 020DDB84 b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDB88 f88fbde8
.loc_020DDB8C:
	bl       Thunk_020930E4           ; 020DDB8C 54d5feeb
	cmp      r0, #0                   ; 020DDB90 000050e3
	ldreq    r0, [sb]                 ; 020DDB94 00009905
	add      sp, sp, #0xc0            ; 020DDB98 c0d08de2
	ldreq    r0, [r0, #0x1c]          ; 020DDB9C 1c009005
	addeq    r0, r0, #0x2500          ; 020DDBA0 250c8002
	strheq   r4, [r0, #0x10]          ; 020DDBA4 b041c001
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDBA8 f88fbde8
.loc_020DDBAC:
	add      r0, r2, #0x2500          ; 020DDBAC 250c82e2
	strh     r7, [r0, #0x20]          ; 020DDBB0 b072c0e1
	ldr      r0, [r8]                 ; 020DDBB4 000098e5
	ldr      r0, [r0, #0x1c]          ; 020DDBB8 1c0090e5
	add      r0, r0, #0x2500          ; 020DDBBC 250c80e2
	ldrsh    r0, [r0, #0x20]          ; 020DDBC0 f002d0e1
	bl       Sub_020DFD58             ; 020DDBC4 630800eb
	mov      r0, r5                   ; 020DDBC8 0500a0e1
	bl       Sub_020DF324             ; 020DDBCC d40500eb
	bl       Sub_020DF4B8             ; 020DDBD0 380600eb
	ldr      r0, [pc, #0x948]         ; 020DDBD4 48099fe5
	mov      r1, r7                   ; 020DDBD8 0710a0e1
	bl       Sub_0208F134             ; 020DDBDC 54c5feeb
	ldr      r0, [r8]                 ; 020DDBE0 000098e5
	ldr      r0, [r0, #0x1c]          ; 020DDBE4 1c0090e5
	ldr      r0, [r0, #8]             ; 020DDBE8 080090e5
	lsl      r0, r0, #0x10            ; 020DDBEC 0008a0e1
	asr      r0, r0, #0x10            ; 020DDBF0 4008a0e1
	bl       Sub_020DF970             ; 020DDBF4 5d0700eb
	bl       Sub_020930F4             ; 020DDBF8 3dd5feeb
	cmp      r0, #0                   ; 020DDBFC 000050e3
	mov      r0, r7                   ; 020DDC00 0700a0e1
	mov      r1, sl                   ; 020DDC04 0a10a0e1
	mov      r2, r7                   ; 020DDC08 0720a0e1
	bne      .loc_020DDC30            ; 020DDC0C 0700001a
	bl       Sub_020DF2E8             ; 020DDC10 b40500eb
	mov      r0, sl                   ; 020DDC14 0a00a0e1
	mov      r1, sl                   ; 020DDC18 0a10a0e1
	mov      r2, r6                   ; 020DDC1C 0620a0e1
	bl       Sub_020DF2E8             ; 020DDC20 b00500eb
	mov      r0, r5                   ; 020DDC24 0500a0e1
	mov      r1, r7                   ; 020DDC28 0710a0e1
	b        .loc_020DDC4C            ; 020DDC2C 060000ea
.loc_020DDC30:
	bl       Sub_020DF2E8             ; 020DDC30 ac0500eb
	mov      r0, sl                   ; 020DDC34 0a00a0e1
	mov      r1, sl                   ; 020DDC38 0a10a0e1
	mov      r2, r6                   ; 020DDC3C 0620a0e1
	bl       Sub_020DF2E8             ; 020DDC40 a80500eb
	mov      r0, r5                   ; 020DDC44 0500a0e1
	mov      r1, sl                   ; 020DDC48 0a10a0e1
.loc_020DDC4C:
	mov      r2, r7                   ; 020DDC4C 0720a0e1
	bl       Sub_020DF2E8             ; 020DDC50 a40500eb
	mov      r1, r7                   ; 020DDC54 0710a0e1
	mov      r2, r7                   ; 020DDC58 0720a0e1
	mov      r0, #3                   ; 020DDC5C 0300a0e3
	bl       Sub_020DF2E8             ; 020DDC60 a00500eb
	mov      r0, r6                   ; 020DDC64 0600a0e1
	mov      r1, r7                   ; 020DDC68 0710a0e1
	mov      r2, r7                   ; 020DDC6C 0720a0e1
	bl       Sub_020DF2E8             ; 020DDC70 9c0500eb
	mov      r0, #5                   ; 020DDC74 0500a0e3
	mov      r1, r7                   ; 020DDC78 0710a0e1
	mov      r2, r7                   ; 020DDC7C 0720a0e1
	bl       Sub_020DF2E8             ; 020DDC80 980500eb
	mov      r1, #0                   ; 020DDC84 0010a0e3
	mov      r2, r1                   ; 020DDC88 0120a0e1
	mov      r0, #3                   ; 020DDC8C 0300a0e3
	mov      r3, #0xa                 ; 020DDC90 0a30a0e3
	bl       ScreenEffectStart        ; 020DDC94 d46efeeb
	ldr      r1, [r8]                 ; 020DDC98 001098e5
	mov      r0, #1                   ; 020DDC9C 0100a0e3
	ldr      r1, [r1, #0x1c]          ; 020DDCA0 1c1091e5
	add      r1, r1, #0x2500          ; 020DDCA4 251c81e2
	ldrsh    r2, [r1, #0x10]          ; 020DDCA8 f021d1e1
	add      r2, r2, #1               ; 020DDCAC 012082e2
	strh     r2, [r1, #0x10]          ; 020DDCB0 b021c1e1
	bl       Sub_020930A8             ; 020DDCB4 fbd4feeb
	add      sp, sp, #0xc0            ; 020DDCB8 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDCBC f88fbde8
.loc_020DDCC0:
	mov      r0, #0                   ; 020DDCC0 0000a0e3
	bl       ScreenEffectIsIdle       ; 020DDCC4 156ffeeb
	cmp      r0, #0                   ; 020DDCC8 000050e3
	addeq    sp, sp, #0xc0            ; 020DDCCC c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDCD0 f88fbd08
	ldr      r0, [r8]                 ; 020DDCD4 000098e5
	add      sp, sp, #0xc0            ; 020DDCD8 c0d08de2
	ldr      r0, [r0, #0x1c]          ; 020DDCDC 1c0090e5
	add      r0, r0, #0x2500          ; 020DDCE0 250c80e2
	ldrsh    r1, [r0, #0x10]          ; 020DDCE4 f011d0e1
	add      r1, r1, #1               ; 020DDCE8 011081e2
	strh     r1, [r0, #0x10]          ; 020DDCEC b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDCF0 f88fbde8
.loc_020DDCF4:
	mov      r0, r4                   ; 020DDCF4 0400a0e1
	bl       Sub_020930A8             ; 020DDCF8 ead4feeb
	add      r0, sp, #0xa0            ; 020DDCFC a0008de2
	mov      r1, sl                   ; 020DDD00 0a10a0e1
	bl       Sub_020CA4BC             ; 020DDD04 ecb1ffeb
	cmp      r0, #0                   ; 020DDD08 000050e3
	bne      .loc_020DDD28            ; 020DDD0C 0500001a
	add      r0, r4, #1               ; 020DDD10 010084e2
	lsl      r1, r0, #0x10            ; 020DDD14 0018a0e1
	mov      r0, #2                   ; 020DDD18 0200a0e3
	mov      r6, sl                   ; 020DDD1C 0a60a0e1
	asr      r4, r1, #0x10            ; 020DDD20 4148a0e1
	b        .loc_020DDD70            ; 020DDD24 110000ea
.loc_020DDD28:
	cmp      r0, #1                   ; 020DDD28 010050e3
	bne      .loc_020DDD48            ; 020DDD2C 0500001a
	add      r0, r4, #1               ; 020DDD30 010084e2
	lsl      r1, r0, #0x10            ; 020DDD34 0018a0e1
	mov      r0, sl                   ; 020DDD38 0a00a0e1
	mov      r6, sl                   ; 020DDD3C 0a60a0e1
	asr      r5, r1, #0x10            ; 020DDD40 4158a0e1
	b        .loc_020DDD70            ; 020DDD44 090000ea
.loc_020DDD48:
	cmp      r0, #2                   ; 020DDD48 020050e3
	bne      .loc_020DDD74            ; 020DDD4C 0800001a
	bl       Sub_020930F4             ; 020DDD50 e7d4feeb
	cmp      r0, #0                   ; 020DDD54 000050e3
	beq      .loc_020DDD74            ; 020DDD58 0500000a
	mov      r0, r4                   ; 020DDD5C 0400a0e1
	mov      r6, sl                   ; 020DDD60 0a60a0e1
	mov      r7, sl                   ; 020DDD64 0a70a0e1
	bl       SoundEffectStop          ; 020DDD68 5bb9feeb
	mov      r0, r4                   ; 020DDD6C 0400a0e1
.loc_020DDD70:
	bl       SoundEffectPlay          ; 020DDD70 17b9feeb
.loc_020DDD74:
	cmp      r6, #0                   ; 020DDD74 000056e3
	bne      .loc_020DDDC0            ; 020DDD78 1000001a
	bl       PadGetPressed            ; 020DDD7C 8f71feeb
	tst      r0, #1                   ; 020DDD80 010010e3
	addne    r0, r5, #1               ; 020DDD84 01008512
	lslne    r0, r0, #0x10            ; 020DDD88 0008a011
	asrne    r5, r0, #0x10            ; 020DDD8C 4058a011
	bne      .loc_020DDDC0            ; 020DDD90 0a00001a
	bl       PadGetPressed            ; 020DDD94 8971feeb
	tst      r0, #2                   ; 020DDD98 020010e3
	addne    r0, r4, #1               ; 020DDD9C 01008412
	lslne    r0, r0, #0x10            ; 020DDDA0 0008a011
	asrne    r4, r0, #0x10            ; 020DDDA4 4048a011
	bne      .loc_020DDDC0            ; 020DDDA8 0400001a
	bl       PadGetPressed            ; 020DDDAC 8371feeb
	tst      r0, #0x400               ; 020DDDB0 010b10e3
	addne    r0, r7, #1               ; 020DDDB4 01008712
	lslne    r0, r0, #0x10            ; 020DDDB8 0008a011
	asrne    r7, r0, #0x10            ; 020DDDBC 4078a011
.loc_020DDDC0:
	bl       Sub_02093710             ; 020DDDC0 52d6feeb
	ldr      r1, [r8]                 ; 020DDDC4 001098e5
	mov      r6, r0                   ; 020DDDC8 0060a0e1
	ldr      r1, [r1, #0x1c]          ; 020DDDCC 1c1091e5
	add      r0, r1, #0x2500          ; 020DDDD0 250c81e2
	ldrsh    r0, [r0, #0x12]          ; 020DDDD4 f201d0e1
	cmp      r0, r6                   ; 020DDDD8 060050e1
	beq      .loc_020DDE04            ; 020DDDDC 0800000a
	add      r0, r1, r6, lsl #4       ; 020DDDE0 060281e0
	ldr      r0, [r0, #8]             ; 020DDDE4 080090e5
	lsl      r0, r0, #0x10            ; 020DDDE8 0008a0e1
	asr      r0, r0, #0x10            ; 020DDDEC 4008a0e1
	bl       Sub_020DF970             ; 020DDDF0 de0600eb
	ldr      r0, [r8]                 ; 020DDDF4 000098e5
	ldr      r0, [r0, #0x1c]          ; 020DDDF8 1c0090e5
	add      r0, r0, #0x2500          ; 020DDDFC 250c80e2
	strh     r6, [r0, #0x12]          ; 020DDE00 b261c0e1
.loc_020DDE04:
	bl       Sub_020931C0             ; 020DDE04 edd4feeb
	cmp      r5, #0                   ; 020DDE08 000055e3
	beq      .loc_020DDE7C            ; 020DDE0C 1a00000a
	ldr      r0, [r8]                 ; 020DDE10 000098e5
	mov      r2, #0x32                ; 020DDE14 3220a0e3
	ldr      r1, [r0, #0x1c]          ; 020DDE18 1c1090e5
	mov      r0, sl                   ; 020DDE1C 0a00a0e1
	add      r1, r1, #0x2500          ; 020DDE20 251c81e2
	strh     r2, [r1, #0x10]          ; 020DDE24 b021c1e1
	bl       Sub_020930A8             ; 020DDE28 9ed4feeb
	mov      r0, sl                   ; 020DDE2C 0a00a0e1
	bl       SoundEffectPlay          ; 020DDE30 e7b8feeb
	mov      r0, sb                   ; 020DDE34 0900a0e1
	mov      r1, sb                   ; 020DDE38 0910a0e1
	mov      r2, sb                   ; 020DDE3C 0920a0e1
	bl       Sub_020DF2E8             ; 020DDE40 280500eb
	mov      r0, sl                   ; 020DDE44 0a00a0e1
	mov      r1, sb                   ; 020DDE48 0910a0e1
	mov      r2, sb                   ; 020DDE4C 0920a0e1
	bl       Sub_020DF2E8             ; 020DDE50 240500eb
	mov      r1, sb                   ; 020DDE54 0910a0e1
	mov      r0, #2                   ; 020DDE58 0200a0e3
	mov      r2, sb                   ; 020DDE5C 0920a0e1
	bl       Sub_020DF2E8             ; 020DDE60 200500eb
	mov      r0, #3                   ; 020DDE64 0300a0e3
	mov      r1, sb                   ; 020DDE68 0910a0e1
	mov      r2, sb                   ; 020DDE6C 0920a0e1
	bl       Sub_020DF2E8             ; 020DDE70 1c0500eb
	add      sp, sp, #0xc0            ; 020DDE74 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDE78 f88fbde8
.loc_020DDE7C:
	cmp      r4, #0                   ; 020DDE7C 000054e3
	beq      .loc_020DDEC4            ; 020DDE80 0f00000a
	mov      r1, sl                   ; 020DDE84 0a10a0e1
	mov      r0, #3                   ; 020DDE88 0300a0e3
	mov      r2, #0                   ; 020DDE8C 0020a0e3
	mov      r3, #0xa                 ; 020DDE90 0a30a0e3
	bl       ScreenEffectStart        ; 020DDE94 546efeeb
	ldr      r1, [r8]                 ; 020DDE98 001098e5
	mov      r0, sl                   ; 020DDE9C 0a00a0e1
	ldr      r1, [r1, #0x1c]          ; 020DDEA0 1c1091e5
	mov      r2, #0xcb                ; 020DDEA4 cb20a0e3
	add      r1, r1, #0x2500          ; 020DDEA8 251c81e2
	strh     r2, [r1, #0x10]          ; 020DDEAC b021c1e1
	bl       Sub_020930A8             ; 020DDEB0 7cd4feeb
	mov      r0, #2                   ; 020DDEB4 0200a0e3
	bl       SoundEffectPlay          ; 020DDEB8 c5b8feeb
	add      sp, sp, #0xc0            ; 020DDEBC c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDEC0 f88fbde8
.loc_020DDEC4:
	cmp      r7, #0                   ; 020DDEC4 000057e3
	addeq    sp, sp, #0xc0            ; 020DDEC8 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDECC f88fbd08
	ldr      r0, [r8]                 ; 020DDED0 000098e5
	ldr      r0, [r0, #0x1c]          ; 020DDED4 1c0090e5
	add      r0, r0, #0x2500          ; 020DDED8 250c80e2
	ldrsh    r1, [r0, #0x20]          ; 020DDEDC f012d0e1
	eor      r1, r1, #1               ; 020DDEE0 011021e2
	strh     r1, [r0, #0x20]          ; 020DDEE4 b012c0e1
	ldr      r0, [r8]                 ; 020DDEE8 000098e5
	ldr      r0, [r0, #0x1c]          ; 020DDEEC 1c0090e5
	add      r0, r0, #0x2500          ; 020DDEF0 250c80e2
	ldrsh    r0, [r0, #0x20]          ; 020DDEF4 f002d0e1
	bl       Sub_020DFD58             ; 020DDEF8 960700eb
	mvn      r0, #0                   ; 020DDEFC 0000e0e3
	bl       Sub_02092F8C             ; 020DDF00 21d4feeb
	bl       Sub_020930F4             ; 020DDF04 7ad4feeb
	cmp      r0, #0                   ; 020DDF08 000050e3
	addeq    sp, sp, #0xc0            ; 020DDF0C c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDF10 f88fbd08
	ldr      r0, [r8]                 ; 020DDF14 000098e5
	ldr      r0, [r0, #0x1c]          ; 020DDF18 1c0090e5
	add      r0, r0, #0x2500          ; 020DDF1C 250c80e2
	ldrsh    r0, [r0, #0x20]          ; 020DDF20 f002d0e1
	cmp      r0, #0                   ; 020DDF24 000050e3
	mov      r0, #2                   ; 020DDF28 0200a0e3
	beq      .loc_020DDF54            ; 020DDF2C 0800000a
	mov      r1, sb                   ; 020DDF30 0910a0e1
	mov      r2, sb                   ; 020DDF34 0920a0e1
	bl       Sub_020DF2E8             ; 020DDF38 ea0400eb
	mov      r2, sb                   ; 020DDF3C 0920a0e1
	mov      r0, #3                   ; 020DDF40 0300a0e3
	mov      r1, #1                   ; 020DDF44 0110a0e3
	bl       Sub_020DF2E8             ; 020DDF48 e60400eb
	add      sp, sp, #0xc0            ; 020DDF4C c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDF50 f88fbde8
.loc_020DDF54:
	mov      r2, sb                   ; 020DDF54 0920a0e1
	mov      r1, #1                   ; 020DDF58 0110a0e3
	bl       Sub_020DF2E8             ; 020DDF5C e10400eb
	mov      r1, sb                   ; 020DDF60 0910a0e1
	mov      r2, sb                   ; 020DDF64 0920a0e1
	mov      r0, #3                   ; 020DDF68 0300a0e3
	bl       Sub_020DF2E8             ; 020DDF6C dd0400eb
	add      sp, sp, #0xc0            ; 020DDF70 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDF74 f88fbde8
.loc_020DDF78:
	mov      r0, r4                   ; 020DDF78 0400a0e1
	bl       ScreenEffectIsIdle       ; 020DDF7C 676efeeb
	cmp      r0, #0                   ; 020DDF80 000050e3
	addeq    sp, sp, #0xc0            ; 020DDF84 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDF88 f88fbd08
	ldr      r1, [sb]                 ; 020DDF8C 001099e5
	mov      r0, r4                   ; 020DDF90 0400a0e1
	ldr      r3, [r1, #0x1c]          ; 020DDF94 1c3091e5
	mov      r1, r4                   ; 020DDF98 0410a0e1
	mov      r2, r4                   ; 020DDF9C 0420a0e1
	add      r3, r3, #0x2500          ; 020DDFA0 253c83e2
	mov      r5, #0x1f4               ; 020DDFA4 7d5fa0e3
	strh     r5, [r3, #0x10]          ; 020DDFA8 b051c3e1
	bl       Sub_020DF2E8             ; 020DDFAC cd0400eb
	mov      r1, r4                   ; 020DDFB0 0410a0e1
	mov      r2, r4                   ; 020DDFB4 0420a0e1
	mov      r0, fp                   ; 020DDFB8 0b00a0e1
	bl       Sub_020DF2E8             ; 020DDFBC c90400eb
	bl       Sub_02092F3C             ; 020DDFC0 ddd3feeb
	bl       Sub_0208F2F8             ; 020DDFC4 cbc4feeb
	add      sp, sp, #0xc0            ; 020DDFC8 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DDFCC f88fbde8
.loc_020DDFD0:
	mov      r0, r4                   ; 020DDFD0 0400a0e1
	bl       Sub_020DF324             ; 020DDFD4 d20400eb
	ldr      r2, [pc, #0x548]         ; 020DDFD8 48259fe5
	rsb      r6, r5, #0x208           ; 020DDFDC 826f65e2
	mov      r8, #0x20                ; 020DDFE0 2080a0e3
	add      r1, sp, #0x7c            ; 020DDFE4 7c108de2
	mov      r0, r6                   ; 020DDFE8 0600a0e1
	str      r4, [sp, #0x7c]          ; 020DDFEC 7c408de5
	str      r7, [sp, #0x80]          ; 020DDFF0 80708de5
	str      fp, [sp, #0x84]          ; 020DDFF4 84b08de5
	strh     r5, [sp, #0x88]          ; 020DDFF8 b858cde1
	strh     r4, [sp, #0x8a]          ; 020DDFFC ba48cde1
	strh     r8, [sp, #0x8c]          ; 020DE000 bc88cde1
	strh     r4, [sp, #0x92]          ; 020DE004 b249cde1
	strh     r4, [sp, #0x8e]          ; 020DE008 be48cde1
	strh     r4, [sp, #0x90]          ; 020DE00C b049cde1
	strh     r4, [sp, #0x94]          ; 020DE010 b449cde1
	strb     r7, [sp, #0x9c]          ; 020DE014 9c70cde5
	str      r2, [sp, #0x98]          ; 020DE018 98208de5
	bl       Sub_020E2CCC             ; 020DE01C 2a1300eb
	ldr      r0, [sb]                 ; 020DE020 000099e5
	mov      r5, #8                   ; 020DE024 0850a0e3
	ldr      r0, [r0, #0x1c]          ; 020DE028 1c0090e5
	add      r0, r0, #0x2500          ; 020DE02C 250c80e2
	strh     r5, [r0, #0x14]          ; 020DE030 b451c0e1
	ldr      r0, [sb]                 ; 020DE034 000099e5
	ldr      r0, [r0, #0x1c]          ; 020DE038 1c0090e5
	add      r0, r0, #0x2100          ; 020DE03C 210c80e2
	bl       Sub_020E3178             ; 020DE040 4c1400eb
	mov      r0, r4                   ; 020DE044 0400a0e1
	bl       Sub_020E2F48             ; 020DE048 be1300eb
	mov      r1, #0xd                 ; 020DE04C 0d10a0e3
	strh     r1, [sp, #0x6c]          ; 020DE050 bc16cde1
	add      r1, r1, #0x3c0           ; 020DE054 0f1d81e2
	strh     r1, [sp, #0x72]          ; 020DE058 b217cde1
	mov      r1, #0xe                 ; 020DE05C 0e10a0e3
	str      r4, [sp, #0x64]          ; 020DE060 64408de5
	str      r7, [sp, #0x68]          ; 020DE064 68708de5
	strh     r7, [sp, #0x70]          ; 020DE068 b077cde1
	strh     r4, [sp, #0x74]          ; 020DE06C b447cde1
	strh     r1, [sp, #0x6e]          ; 020DE070 be16cde1
	ldr      r1, [sb]                 ; 020DE074 001099e5
	mov      r0, r5                   ; 020DE078 0500a0e1
	ldr      r1, [r1, #0x1c]          ; 020DE07C 1c1091e5
	add      r1, r1, #0x22            ; 020DE080 221081e2
	add      r1, r1, #0x2500          ; 020DE084 251c81e2
	bl       Sub_020CB68C             ; 020DE088 7fb5ffeb
	ldr      r1, [sb]                 ; 020DE08C 001099e5
	mov      r0, r6                   ; 020DE090 0600a0e1
	ldr      r2, [r1, #0x1c]          ; 020DE094 1c2091e5
	add      r1, sp, #0x64            ; 020DE098 64108de2
	add      r2, r2, #0x22            ; 020DE09C 222082e2
	add      r2, r2, #0x2500          ; 020DE0A0 252c82e2
	str      r2, [sp, #0x78]          ; 020DE0A4 78208de5
	bl       Sub_020EA104             ; 020DE0A8 153000eb
	bl       Sub_020930F4             ; 020DE0AC 10d4feeb
	cmp      r0, #0                   ; 020DE0B0 000050e3
	mov      r3, #0xc                 ; 020DE0B4 0c30a0e3
	mov      r2, #4                   ; 020DE0B8 0420a0e3
	beq      .loc_020DE188            ; 020DE0BC 3100000a
	add      r1, sp, #0x50            ; 020DE0C0 50108de2
	mov      r0, r6                   ; 020DE0C4 0600a0e1
	str      fp, [sp, #0x50]          ; 020DE0C8 50b08de5
	str      r7, [sp, #0x54]          ; 020DE0CC 54708de5
	strh     r3, [sp, #0x58]          ; 020DE0D0 b835cde1
	strh     r3, [sp, #0x5a]          ; 020DE0D4 ba35cde1
	strh     r4, [sp, #0x5c]          ; 020DE0D8 bc45cde1
	strh     r2, [sp, #0x5e]          ; 020DE0DC be25cde1
	strh     r8, [sp, #0x60]          ; 020DE0E0 b086cde1
	bl       Sub_020B1A60             ; 020DE0E4 5d4effeb
	bl       Sub_020E2E8C             ; 020DE0E8 671300eb
	ldr      r2, [sb]                 ; 020DE0EC 002099e5
	mov      r6, r0                   ; 020DE0F0 0060a0e1
	ldr      r2, [r2, #0x1c]          ; 020DE0F4 1c2092e5
	mov      r7, r1                   ; 020DE0F8 0170a0e1
	add      r0, r2, #0x2000          ; 020DE0FC 020a82e2
	ldr      r1, [r0, #0x53c]         ; 020DE100 3c1590e5
	ldr      r0, [r0, #0x538]         ; 020DE104 380590e5
	cmp      r1, r7                   ; 020DE108 070051e1
	cmpeq    r0, r6                   ; 020DE10C 06005001
	beq      .loc_020DE1CC            ; 020DE110 2d00000a
	cmp      r7, r4                   ; 020DE114 040057e1
	cmpeq    r6, r4                   ; 020DE118 04005601
	beq      .loc_020DE1CC            ; 020DE11C 2a00000a
	ldr      r5, [pc, #0x3f0]         ; 020DE120 f0539fe5
	mov      r1, #0x34                ; 020DE124 3410a0e3
.loc_020DE128:
	smulbb   r0, r4, r1               ; 020DE128 840160e1
	add      r3, r2, r0               ; 020DE12C 003082e0
	add      r3, r3, #0x1000          ; 020DE130 013a83e2
	ldr      r8, [r3, #0x8e4]         ; 020DE134 e48893e5
	ldr      sl, [r3, #0x8e0]         ; 020DE138 e0a893e5
	cmp      r7, r8                   ; 020DE13C 080057e1
	cmpeq    r6, sl                   ; 020DE140 0a005601
	bne      .loc_020DE15C            ; 020DE144 0400001a
	add      r1, r2, #0x8e0           ; 020DE148 8e1e82e2
	add      r1, r1, #0x1000          ; 020DE14C 011a81e2
	add      r0, r1, r0               ; 020DE150 000081e0
	bl       Sub_020B1AF4             ; 020DE154 664effeb
	b        .loc_020DE170            ; 020DE158 040000ea
.loc_020DE15C:
	add      r0, r4, #1               ; 020DE15C 010084e2
	lsl      r0, r0, #0x10            ; 020DE160 0008a0e1
	asr      r4, r0, #0x10            ; 020DE164 4048a0e1
	cmp      r4, #0x28                ; 020DE168 280054e3
	blt      .loc_020DE128            ; 020DE16C edffffba
.loc_020DE170:
	ldr      r0, [r5]                 ; 020DE170 000095e5
	ldr      r0, [r0, #0x1c]          ; 020DE174 1c0090e5
	add      r0, r0, #0x2000          ; 020DE178 020a80e2
	str      r6, [r0, #0x538]         ; 020DE17C 386580e5
	str      r7, [r0, #0x53c]         ; 020DE180 3c7580e5
	b        .loc_020DE1CC            ; 020DE184 100000ea
.loc_020DE188:
	add      r1, sp, #0x3c            ; 020DE188 3c108de2
	mov      r0, r6                   ; 020DE18C 0600a0e1
	str      fp, [sp, #0x3c]          ; 020DE190 3cb08de5
	str      r7, [sp, #0x40]          ; 020DE194 40708de5
	strh     r3, [sp, #0x44]          ; 020DE198 b434cde1
	strh     r3, [sp, #0x46]          ; 020DE19C b634cde1
	strh     r4, [sp, #0x48]          ; 020DE1A0 b844cde1
	strh     r2, [sp, #0x4a]          ; 020DE1A4 ba24cde1
	strh     r8, [sp, #0x4c]          ; 020DE1A8 bc84cde1
	bl       Sub_020B1A60             ; 020DE1AC 2b4effeb
	mov      r0, r4                   ; 020DE1B0 0400a0e1
	bl       Sub_020B1AF4             ; 020DE1B4 4e4effeb
	ldr      r0, [sb]                 ; 020DE1B8 000099e5
	ldr      r0, [r0, #0x1c]          ; 020DE1BC 1c0090e5
	add      r0, r0, #0x2000          ; 020DE1C0 020a80e2
	str      r4, [r0, #0x538]         ; 020DE1C4 384580e5
	str      r4, [r0, #0x53c]         ; 020DE1C8 3c4580e5
.loc_020DE1CC:
	mov      r5, #0                   ; 020DE1CC 0050a0e3
	mov      r0, r5                   ; 020DE1D0 0500a0e1
	mov      r1, fp                   ; 020DE1D4 0b10a0e1
	mov      r2, #2                   ; 020DE1D8 0220a0e3
	bl       Sub_020DF2E8             ; 020DE1DC 410400eb
	mov      r0, fp                   ; 020DE1E0 0b00a0e1
	mov      r1, r5                   ; 020DE1E4 0510a0e1
	mov      r2, r5                   ; 020DE1E8 0520a0e1
	bl       Sub_020DF2E8             ; 020DE1EC 3d0400eb
	ldr      r4, [pc, #0x320]         ; 020DE1F0 20439fe5
	ldr      r0, [r4]                 ; 020DE1F4 000094e5
	ldr      r0, [r0, #0x1c]          ; 020DE1F8 1c0090e5
	add      r0, r0, #0x2500          ; 020DE1FC 250c80e2
	ldrsh    r1, [r0, #0x16]          ; 020DE200 f611d0e1
	cmp      r1, #0                   ; 020DE204 000051e3
	strhne   r5, [r0, #0x16]          ; 020DE208 b651c011
	bne      .loc_020DE224            ; 020DE20C 0400001a
	mov      r1, r5                   ; 020DE210 0510a0e1
	mov      r2, r5                   ; 020DE214 0520a0e1
	mov      r0, #3                   ; 020DE218 0300a0e3
	mov      r3, #0xa                 ; 020DE21C 0a30a0e3
	bl       ScreenEffectStart        ; 020DE220 716dfeeb
.loc_020DE224:
	mov      r0, fp                   ; 020DE224 0b00a0e1
	bl       Sub_020930A8             ; 020DE228 9ed3feeb
	mov      r0, fp                   ; 020DE22C 0b00a0e1
	bl       Sub_020EA1C4             ; 020DE230 e32f00eb
	ldr      r0, [r4]                 ; 020DE234 000094e5
	add      sp, sp, #0xc0            ; 020DE238 c0d08de2
	ldr      r0, [r0, #0x1c]          ; 020DE23C 1c0090e5
	add      r0, r0, #0x2500          ; 020DE240 250c80e2
	ldrsh    r1, [r0, #0x10]          ; 020DE244 f011d0e1
	add      r1, r1, #1               ; 020DE248 011081e2
	strh     r1, [r0, #0x10]          ; 020DE24C b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE250 f88fbde8
.loc_020DE254:
	mov      r0, r4                   ; 020DE254 0400a0e1
	bl       ScreenEffectIsIdle       ; 020DE258 b06dfeeb
	cmp      r0, #0                   ; 020DE25C 000050e3
	addeq    sp, sp, #0xc0            ; 020DE260 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE264 f88fbd08
	ldr      r1, [sb]                 ; 020DE268 001099e5
	mov      r0, r4                   ; 020DE26C 0400a0e1
	ldr      r1, [r1, #0x1c]          ; 020DE270 1c1091e5
	add      r1, r1, #0x2500          ; 020DE274 251c81e2
	ldrsh    r2, [r1, #0x10]          ; 020DE278 f021d1e1
	add      r2, r2, #1               ; 020DE27C 012082e2
	strh     r2, [r1, #0x10]          ; 020DE280 b021c1e1
	ldr      r1, [sb]                 ; 020DE284 001099e5
	ldr      r1, [r1, #0x1c]          ; 020DE288 1c1091e5
	add      r1, r1, #0x2500          ; 020DE28C 251c81e2
	strh     r4, [r1, #0x12]          ; 020DE290 b241c1e1
	ldr      r1, [sb]                 ; 020DE294 001099e5
	ldr      r1, [r1, #0x1c]          ; 020DE298 1c1091e5
	add      r1, r1, #0x2000          ; 020DE29C 021a81e2
	str      r4, [r1, #0x538]         ; 020DE2A0 384581e5
	str      r4, [r1, #0x53c]         ; 020DE2A4 3c4581e5
	bl       Sub_020E2E70             ; 020DE2A8 f01200eb
	add      sp, sp, #0xc0            ; 020DE2AC c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE2B0 f88fbde8
.loc_020DE2B4:
	bl       Sub_020E3354             ; 020DE2B4 261400eb
	cmp      r0, #0                   ; 020DE2B8 000050e3
	mov      r0, r4                   ; 020DE2BC 0400a0e1
	bne      .loc_020DE2E4            ; 020DE2C0 0700001a
	mov      r1, fp                   ; 020DE2C4 0b10a0e1
	mov      r2, r7                   ; 020DE2C8 0720a0e1
	bl       Sub_020DF2E8             ; 020DE2CC 050400eb
	mov      r0, fp                   ; 020DE2D0 0b00a0e1
	mov      r1, r4                   ; 020DE2D4 0410a0e1
	mov      r2, r4                   ; 020DE2D8 0420a0e1
	bl       Sub_020DF2E8             ; 020DE2DC 010400eb
	b        .loc_020DE300            ; 020DE2E0 060000ea
.loc_020DE2E4:
	mov      r1, r4                   ; 020DE2E4 0410a0e1
	mov      r2, r7                   ; 020DE2E8 0720a0e1
	bl       Sub_020DF2E8             ; 020DE2EC fd0300eb
	mov      r1, r4                   ; 020DE2F0 0410a0e1
	mov      r2, r4                   ; 020DE2F4 0420a0e1
	mov      r0, fp                   ; 020DE2F8 0b00a0e1
	bl       Sub_020DF2E8             ; 020DE2FC f90300eb
.loc_020DE300:
	add      r0, sp, #0xa0            ; 020DE300 a0008de2
	mov      r1, fp                   ; 020DE304 0b10a0e1
	mov      r4, #0                   ; 020DE308 0040a0e3
	bl       Sub_020CA4BC             ; 020DE30C 6ab0ffeb
	cmp      r0, #0                   ; 020DE310 000050e3
	bne      .loc_020DE33C            ; 020DE314 0800001a
	bl       Sub_020E3354             ; 020DE318 0d1400eb
	cmp      r0, #0                   ; 020DE31C 000050e3
	bne      .loc_020DE33C            ; 020DE320 0500001a
	mov      r0, fp                   ; 020DE324 0b00a0e1
	mov      r6, fp                   ; 020DE328 0b60a0e1
	bl       SoundEffectPlay          ; 020DE32C a8b7feeb
	add      r0, r5, #1               ; 020DE330 010085e2
	lsl      r0, r0, #0x10            ; 020DE334 0008a0e1
	asr      r5, r0, #0x10            ; 020DE338 4058a0e1
.loc_020DE33C:
	cmp      r6, #0                   ; 020DE33C 000056e3
	bne      .loc_020DE364            ; 020DE340 0700001a
	bl       PadGetPressed            ; 020DE344 1d70feeb
	tst      r0, #1                   ; 020DE348 010010e3
	beq      .loc_020DE364            ; 020DE34C 0400000a
	mov      r0, #1                   ; 020DE350 0100a0e3
	bl       SoundEffectPlay          ; 020DE354 9eb7feeb
	add      r0, r5, #1               ; 020DE358 010085e2
	lsl      r0, r0, #0x10            ; 020DE35C 0008a0e1
	asr      r5, r0, #0x10            ; 020DE360 4058a0e1
.loc_020DE364:
	bl       Sub_020930F4             ; 020DE364 62d3feeb
	cmp      r0, #0                   ; 020DE368 000050e3
	beq      .loc_020DE418            ; 020DE36C 2900000a
	bl       Sub_020E2E8C             ; 020DE370 c51200eb
	ldr      r2, [pc, #0x19c]         ; 020DE374 9c219fe5
	mov      r4, r0                   ; 020DE378 0040a0e1
	ldr      r2, [r2]                 ; 020DE37C 002092e5
	mov      r6, r1                   ; 020DE380 0160a0e1
	ldr      r0, [r2, #0x1c]          ; 020DE384 1c0092e5
	add      r1, r0, #0x2000          ; 020DE388 021a80e2
	ldr      r2, [r1, #0x53c]         ; 020DE38C 3c2591e5
	ldr      r8, [r1, #0x538]         ; 020DE390 388591e5
	cmp      r2, r6                   ; 020DE394 060052e1
	cmpeq    r8, r4                   ; 020DE398 04005801
	beq      .loc_020DE45C            ; 020DE39C 2e00000a
	cmp      r6, #0                   ; 020DE3A0 000056e3
	cmpeq    r4, #0                   ; 020DE3A4 00005403
	mov      sb, #0                   ; 020DE3A8 0090a0e3
	beq      .loc_020DE45C            ; 020DE3AC 2a00000a
	mov      r2, #0x34                ; 020DE3B0 3420a0e3
.loc_020DE3B4:
	smulbb   r7, sb, r2               ; 020DE3B4 890267e1
	add      r1, r0, r7               ; 020DE3B8 071080e0
	add      r1, r1, #0x1000          ; 020DE3BC 011a81e2
	ldr      r3, [r1, #0x8e4]         ; 020DE3C0 e43891e5
	ldr      r8, [r1, #0x8e0]         ; 020DE3C4 e08891e5
	cmp      r6, r3                   ; 020DE3C8 030056e1
	cmpeq    r4, r8                   ; 020DE3CC 08005401
	bne      .loc_020DE3E8            ; 020DE3D0 0400001a
	add      r0, r0, #0x8e0           ; 020DE3D4 8e0e80e2
	add      r0, r0, #0x1000          ; 020DE3D8 010a80e2
	add      r0, r0, r7               ; 020DE3DC 070080e0
	bl       Sub_020B1AF4             ; 020DE3E0 c34dffeb
	b        .loc_020DE3FC            ; 020DE3E4 040000ea
.loc_020DE3E8:
	add      r1, sb, #1               ; 020DE3E8 011089e2
	lsl      r1, r1, #0x10            ; 020DE3EC 0118a0e1
	asr      sb, r1, #0x10            ; 020DE3F0 4198a0e1
	cmp      sb, #0x28                ; 020DE3F4 280059e3
	blt      .loc_020DE3B4            ; 020DE3F8 edffffba
.loc_020DE3FC:
	ldr      r0, [pc, #0x114]         ; 020DE3FC 14019fe5
	ldr      r0, [r0]                 ; 020DE400 000090e5
	ldr      r0, [r0, #0x1c]          ; 020DE404 1c0090e5
	add      r0, r0, #0x2000          ; 020DE408 020a80e2
	str      r4, [r0, #0x538]         ; 020DE40C 384580e5
	str      r6, [r0, #0x53c]         ; 020DE410 3c6580e5
	b        .loc_020DE45C            ; 020DE414 100000ea
.loc_020DE418:
	ldr      r0, [pc, #0xf8]          ; 020DE418 f8009fe5
	ldr      r0, [r0]                 ; 020DE41C 000090e5
	ldr      r0, [r0, #0x1c]          ; 020DE420 1c0090e5
	add      r0, r0, #0x2000          ; 020DE424 020a80e2
	ldr      r1, [r0, #0x53c]         ; 020DE428 3c1590e5
	ldr      r0, [r0, #0x538]         ; 020DE42C 380590e5
	cmp      r1, r4                   ; 020DE430 040051e1
	cmpeq    r0, r4                   ; 020DE434 04005001
	beq      .loc_020DE45C            ; 020DE438 0700000a
	mov      r0, r4                   ; 020DE43C 0400a0e1
	bl       Sub_020B1AF4             ; 020DE440 ab4dffeb
	ldr      r0, [pc, #0xcc]          ; 020DE444 cc009fe5
	ldr      r0, [r0]                 ; 020DE448 000090e5
	ldr      r0, [r0, #0x1c]          ; 020DE44C 1c0090e5
	add      r0, r0, #0x2000          ; 020DE450 020a80e2
	str      r4, [r0, #0x538]         ; 020DE454 384580e5
	str      r4, [r0, #0x53c]         ; 020DE458 3c4580e5
.loc_020DE45C:
	mov      r7, #0                   ; 020DE45C 0070a0e3
	ldr      r4, [pc, #0xb0]          ; 020DE460 b0409fe5
	mov      r6, #1                   ; 020DE464 0160a0e3
	bl       Sub_020931C0             ; 020DE468 54d3feeb
	mvn      r2, #2                   ; 020DE46C 0220e0e3
	cmp      r0, r2                   ; 020DE470 020050e1
	beq      .loc_020DE484            ; 020DE474 0200000a
	add      r1, r2, #1               ; 020DE478 011082e2
	cmp      r0, r1                   ; 020DE47C 010050e1
	b        .loc_020DE574            ; 020DE480 3b0000ea
.loc_020DE484:
	mov      r0, r7                   ; 020DE484 0700a0e1
	bl       Sub_020930A8             ; 020DE488 06d3feeb
	bl       Sub_020E3354             ; 020DE48C b01300eb
	cmp      r0, #0                   ; 020DE490 000050e3
	bne      .loc_020DE544            ; 020DE494 2a00001a
	mov      r0, r7                   ; 020DE498 0700a0e1
	bl       Sub_020EA1C4             ; 020DE49C 482f00eb
	bl       Sub_020EA250             ; 020DE4A0 6a2f00eb
	mov      sl, r0                   ; 020DE4A4 00a0a0e1
	ldr      r7, [pc, #0x7c]          ; 020DE4A8 7c709fe5
	bl       FarmGetCount             ; 020DE4AC da40ffeb
	lsl      r0, r0, #0x10            ; 020DE4B0 0008a0e1
	asr      r1, r0, #0x10            ; 020DE4B4 4018a0e1
	cmp      r1, #1                   ; 020DE4B8 010051e3
	ldrlt    r0, [pc, #0x6c]          ; 020DE4BC 6c009fb5
	andlt    r7, r7, r0               ; 020DE4C0 007007b0
	cmp      r1, #2                   ; 020DE4C4 020051e3
	ldrlt    r0, [pc, #0x64]          ; 020DE4C8 64009fb5
	andlt    r7, r7, r0               ; 020DE4CC 007007b0
	cmp      r1, #3                   ; 020DE4D0 030051e3
	ldrlt    r0, [pc, #0x5c]          ; 020DE4D4 5c009fb5
	andlt    r7, r7, r0               ; 020DE4D8 007007b0
	cmp      r1, #4                   ; 020DE4DC 040051e3
	ldrlt    r0, [pc, #0x54]          ; 020DE4E0 54009fb5
	andlt    r7, r7, r0               ; 020DE4E4 007007b0
	cmp      sl, #1                   ; 020DE4E8 01005ae3
	bne      .loc_020DE504            ; 020DE4EC 0400001a
	mov      r1, r7                   ; 020DE4F0 0710a0e1
	mov      r0, #0                   ; 020DE4F4 0000a0e3
.loc_020DE4F8:
	bl       Sub_020DD140             ; 020DE4F8 10fbffeb
	bl       Sub_02093198             ; 020DE4FC 25d3feeb
	b        .loc_020DE54C            ; 020DE500 110000ea
.loc_020DE504:
	cmp      sl, #2                   ; 020DE504 02005ae3
	bne      .loc_020DE54C            ; 020DE508 0f00001a
	mov      r1, r7                   ; 020DE50C 0710a0e1
	mov      r0, #1                   ; 020DE510 0100a0e3
	b        .loc_020DE4F8            ; 020DE514 f7ffffea
	.word    0x0223B3A8          ; 020DE518
	.word    0x02143D10          ; 020DE51C
	.word    0x0000012F          ; 020DE520
	.word    0x00000203          ; 020DE524
	.word    0x0002089E          ; 020DE528
	.word    0x0000013E          ; 020DE52C
	.word    0x0000FFE1          ; 020DE530
	.word    0x0000FFE3          ; 020DE534
	.word    0x0000FFE7          ; 020DE538
	.word    0x0000FFEF          ; 020DE53C
	.word    0x0000181E          ; 020DE540
.loc_020DE544:
	mov      r0, r6                   ; 020DE544 0600a0e1
	bl       Sub_020EA1C4             ; 020DE548 1d2f00eb
.loc_020DE54C:
	cmp      sl, #0                   ; 020DE54C 00005ae3
	bne      .loc_020DE560            ; 020DE550 0200001a
	bl       Sub_020936E4             ; 020DE554 62d4feeb
	cmp      r0, #0                   ; 020DE558 000050e3
	beq      .loc_020DE574            ; 020DE55C 0400000a
.loc_020DE560:
	ldr      r0, [r4]                 ; 020DE560 000094e5
	ldr      r0, [r0, #0x1c]          ; 020DE564 1c0090e5
	add      r0, r0, #0x2500          ; 020DE568 250c80e2
	ldrsh    r0, [r0, #0x14]          ; 020DE56C f401d0e1
	bl       Sub_020DD1FC             ; 020DE570 21fbffeb
.loc_020DE574:
	cmp      r5, #0                   ; 020DE574 000055e3
	addeq    sp, sp, #0xc0            ; 020DE578 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE57C f88fbd08
	bl       Sub_020E3354             ; 020DE580 731300eb
	cmp      r0, #0                   ; 020DE584 000050e3
	addne    sp, sp, #0xc0            ; 020DE588 c0d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE58C f88fbd18
	mov      r0, r6                   ; 020DE590 0600a0e1
	bl       Sub_020E2E70             ; 020DE594 351200eb
	mov      r1, r6                   ; 020DE598 0610a0e1
	mov      r0, #3                   ; 020DE59C 0300a0e3
	mov      r2, #0                   ; 020DE5A0 0020a0e3
	mov      r3, #0xa                 ; 020DE5A4 0a30a0e3
	bl       ScreenEffectStart        ; 020DE5A8 8f6cfeeb
	mov      r0, r6                   ; 020DE5AC 0600a0e1
	bl       Sub_020930A8             ; 020DE5B0 bcd2feeb
	mov      r0, r6                   ; 020DE5B4 0600a0e1
	bl       Sub_020EA1C4             ; 020DE5B8 012f00eb
	ldr      r0, [r4]                 ; 020DE5BC 000094e5
	add      sp, sp, #0xc0            ; 020DE5C0 c0d08de2
	ldr      r0, [r0, #0x1c]          ; 020DE5C4 1c0090e5
	add      r0, r0, #0x2500          ; 020DE5C8 250c80e2
	ldrsh    r1, [r0, #0x10]          ; 020DE5CC f011d0e1
	add      r1, r1, #1               ; 020DE5D0 011081e2
	strh     r1, [r0, #0x10]          ; 020DE5D4 b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE5D8 f88fbde8
.loc_020DE5DC:
	bl       Sub_020E2E3C             ; 020DE5DC 161200eb
	mov      r0, r4                   ; 020DE5E0 0400a0e1
	bl       ScreenEffectIsIdle       ; 020DE5E4 cd6cfeeb
	cmp      r0, #0                   ; 020DE5E8 000050e3
	addeq    sp, sp, #0xc0            ; 020DE5EC c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE5F0 f88fbd08
	ldr      r0, [sb]                 ; 020DE5F4 000099e5
	mov      r5, #0x190               ; 020DE5F8 195ea0e3
	ldr      r1, [r0, #0x1c]          ; 020DE5FC 1c1090e5
	mov      r0, r4                   ; 020DE600 0400a0e1
	add      r3, r1, #0x2500          ; 020DE604 253c81e2
	mov      r1, r4                   ; 020DE608 0410a0e1
	mov      r2, r4                   ; 020DE60C 0420a0e1
	strh     r5, [r3, #0x10]          ; 020DE610 b051c3e1
	bl       Sub_020DF2E8             ; 020DE614 330300eb
	bl       Sub_020E2D64             ; 020DE618 d11100eb
	bl       Sub_020B1C14             ; 020DE61C 7c4dffeb
	bl       Sub_0208F2F8             ; 020DE620 34c3feeb
	bl       Sub_020EA1A4             ; 020DE624 de2e00eb
	ldr      r0, [sb]                 ; 020DE628 000099e5
	add      sp, sp, #0xc0            ; 020DE62C c0d08de2
	ldr      r0, [r0, #0x1c]          ; 020DE630 1c0090e5
	add      r0, r0, #0x2000          ; 020DE634 020a80e2
	str      r4, [r0, #0x538]         ; 020DE638 384580e5
	str      r4, [r0, #0x53c]         ; 020DE63C 3c4580e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE640 f88fbde8
.loc_020DE644:
	mov      r0, fp                   ; 020DE644 0b00a0e1
	bl       Sub_020DF324             ; 020DE648 350300eb
	bl       Sub_020DD074             ; 020DE64C 88faffeb
	ldr      r0, [pc, #-0x118]        ; 020DE650 18011fe5
	mov      r1, #0x20                ; 020DE654 2010a0e3
	strh     r1, [sp, #0x28]          ; 020DE658 b812cde1
	rsb      r7, r5, #0x208           ; 020DE65C 827f65e2
	str      r0, [sp, #0x34]          ; 020DE660 34008de5
	add      r1, sp, #0x18            ; 020DE664 18108de2
	mov      r0, r7                   ; 020DE668 0700a0e1
	str      r4, [sp, #0x18]          ; 020DE66C 18408de5
	str      sl, [sp, #0x1c]          ; 020DE670 1ca08de5
	str      fp, [sp, #0x20]          ; 020DE674 20b08de5
	strh     r5, [sp, #0x24]          ; 020DE678 b452cde1
	strh     r4, [sp, #0x26]          ; 020DE67C b642cde1
	strh     r4, [sp, #0x2e]          ; 020DE680 be42cde1
	strh     r4, [sp, #0x2a]          ; 020DE684 ba42cde1
	strh     r4, [sp, #0x2c]          ; 020DE688 bc42cde1
	strh     r4, [sp, #0x30]          ; 020DE68C b043cde1
	strb     sl, [sp, #0x38]          ; 020DE690 38a0cde5
	bl       Sub_020E2CCC             ; 020DE694 8c1100eb
	mov      r0, #0xd                 ; 020DE698 0d00a0e3
	strh     r0, [sp, #8]             ; 020DE69C b800cde1
	add      r0, r0, #0x3c0           ; 020DE6A0 0f0d80e2
	strh     r0, [sp, #0xe]           ; 020DE6A4 be00cde1
	mov      r0, #0xe                 ; 020DE6A8 0e00a0e3
	str      r4, [sp]                 ; 020DE6AC 00408de5
	str      sl, [sp, #4]             ; 020DE6B0 04a08de5
	strh     sl, [sp, #0xc]           ; 020DE6B4 bca0cde1
	strh     r4, [sp, #0x10]          ; 020DE6B8 b041cde1
	strh     r0, [sp, #0xa]           ; 020DE6BC ba00cde1
	ldr      r1, [sb]                 ; 020DE6C0 001099e5
	mov      r6, #8                   ; 020DE6C4 0860a0e3
	ldr      r1, [r1, #0x1c]          ; 020DE6C8 1c1091e5
	mov      r0, r6                   ; 020DE6CC 0600a0e1
	add      r1, r1, #0x22            ; 020DE6D0 221081e2
	add      r1, r1, #0x2500          ; 020DE6D4 251c81e2
	bl       Sub_020CB68C             ; 020DE6D8 ebb3ffeb
	ldr      r1, [sb]                 ; 020DE6DC 001099e5
	mov      r0, r7                   ; 020DE6E0 0700a0e1
	ldr      r2, [r1, #0x1c]          ; 020DE6E4 1c2091e5
	add      r1, sp, #0               ; 020DE6E8 00108de2
	add      r2, r2, #0x22            ; 020DE6EC 222082e2
	add      r2, r2, #0x2500          ; 020DE6F0 252c82e2
	str      r2, [sp, #0x14]          ; 020DE6F4 14208de5
	bl       Sub_020EA104             ; 020DE6F8 812e00eb
	mov      r0, r4                   ; 020DE6FC 0400a0e1
	mov      r1, fp                   ; 020DE700 0b10a0e1
	mov      r2, r4                   ; 020DE704 0420a0e1
	bl       Sub_020DF2E8             ; 020DE708 f60200eb
	mov      r0, fp                   ; 020DE70C 0b00a0e1
	mov      r1, fp                   ; 020DE710 0b10a0e1
	mov      r2, sl                   ; 020DE714 0a20a0e1
	bl       Sub_020DF2E8             ; 020DE718 f20200eb
	mov      r0, sl                   ; 020DE71C 0a00a0e1
	mov      r1, r4                   ; 020DE720 0410a0e1
	mov      r2, r4                   ; 020DE724 0420a0e1
	bl       Sub_020DF2E8             ; 020DE728 ee0200eb
	mov      r0, #3                   ; 020DE72C 0300a0e3
	mov      r1, r4                   ; 020DE730 0410a0e1
	mov      r2, r4                   ; 020DE734 0420a0e1
	bl       Sub_020DF2E8             ; 020DE738 ea0200eb
	mov      r0, #4                   ; 020DE73C 0400a0e3
	mov      r1, r4                   ; 020DE740 0410a0e1
	mov      r2, r4                   ; 020DE744 0420a0e1
	bl       Sub_020DF2E8             ; 020DE748 e60200eb
	mov      r0, r5                   ; 020DE74C 0500a0e1
	mov      r1, r4                   ; 020DE750 0410a0e1
	mov      r2, r4                   ; 020DE754 0420a0e1
	bl       Sub_020DF2E8             ; 020DE758 e20200eb
	ldr      r0, [sb]                 ; 020DE75C 000099e5
	ldr      r5, [pc, #-0x250]        ; 020DE760 50521fe5
	ldr      r0, [r0, #0x1c]          ; 020DE764 1c0090e5
	mov      r8, fp                   ; 020DE768 0b80a0e1
	add      r0, r0, #0x2380          ; 020DE76C 8e0d80e2
	bl       Sub_020E3228             ; 020DE770 ac1200eb
	ldr      r1, [sb]                 ; 020DE774 001099e5
	mov      r0, r4                   ; 020DE778 0400a0e1
	ldr      r1, [r1, #0x1c]          ; 020DE77C 1c1091e5
	add      r1, r1, #0x2500          ; 020DE780 251c81e2
	strh     r6, [r1, #0x14]          ; 020DE784 b461c1e1
	bl       Sub_020E2F48             ; 020DE788 ee1100eb
	mov      r0, r7                   ; 020DE78C 0700a0e1
	mov      r1, r4                   ; 020DE790 0410a0e1
	bl       Sub_0208F134             ; 020DE794 66c2feeb
	bl       Sub_020930F4             ; 020DE798 55d2feeb
	cmp      r0, #0                   ; 020DE79C 000050e3
	beq      .loc_020DE7B8            ; 020DE7A0 0400000a
	bl       Sub_020E3378             ; 020DE7A4 f31200eb
	bl       Sub_020AED04             ; 020DE7A8 5541ffeb
	ldrsh    r0, [r0, #8]             ; 020DE7AC f800d0e1
	mov      r1, sl                   ; 020DE7B0 0a10a0e1
	bl       Sub_02091270             ; 020DE7B4 adcafeeb
.loc_020DE7B8:
	mov      r0, r8                   ; 020DE7B8 0800a0e1
	bl       Sub_020930A8             ; 020DE7BC 39d2feeb
	mov      r0, r8                   ; 020DE7C0 0800a0e1
	bl       Sub_020EA1C4             ; 020DE7C4 7e2e00eb
	mov      r1, #0                   ; 020DE7C8 0010a0e3
	mov      r2, r1                   ; 020DE7CC 0120a0e1
	mov      r0, #3                   ; 020DE7D0 0300a0e3
	mov      r3, #0xa                 ; 020DE7D4 0a30a0e3
	bl       ScreenEffectStart        ; 020DE7D8 036cfeeb
	ldr      r0, [r5]                 ; 020DE7DC 000095e5
	add      sp, sp, #0xc0            ; 020DE7E0 c0d08de2
	ldr      r0, [r0, #0x1c]          ; 020DE7E4 1c0090e5
	add      r0, r0, #0x2500          ; 020DE7E8 250c80e2
	ldrsh    r1, [r0, #0x10]          ; 020DE7EC f011d0e1
	add      r1, r1, #1               ; 020DE7F0 011081e2
	strh     r1, [r0, #0x10]          ; 020DE7F4 b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE7F8 f88fbde8
.loc_020DE7FC:
	mov      r0, r4                   ; 020DE7FC 0400a0e1
	bl       ScreenEffectIsIdle       ; 020DE800 466cfeeb
	cmp      r0, #0                   ; 020DE804 000050e3
	addeq    sp, sp, #0xc0            ; 020DE808 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE80C f88fbd08
	ldr      r1, [sb]                 ; 020DE810 001099e5
	mov      r0, r4                   ; 020DE814 0400a0e1
	ldr      r1, [r1, #0x1c]          ; 020DE818 1c1091e5
	add      r1, r1, #0x2500          ; 020DE81C 251c81e2
	ldrsh    r2, [r1, #0x10]          ; 020DE820 f021d1e1
	add      r2, r2, #1               ; 020DE824 012082e2
	strh     r2, [r1, #0x10]          ; 020DE828 b021c1e1
	bl       Sub_020930A8             ; 020DE82C 1dd2feeb
	add      sp, sp, #0xc0            ; 020DE830 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE834 f88fbde8
.loc_020DE838:
	mov      r0, r4                   ; 020DE838 0400a0e1
	bl       Sub_020EA1C4             ; 020DE83C 602e00eb
	add      r0, sp, #0xa0            ; 020DE840 a0008de2
	mov      r1, fp                   ; 020DE844 0b10a0e1
	bl       Sub_020CA4BC             ; 020DE848 1bafffeb
	cmp      r0, #0                   ; 020DE84C 000050e3
	addeq    r0, r4, #1               ; 020DE850 01008402
	lsleq    r0, r0, #0x10            ; 020DE854 0008a001
	moveq    r6, fp                   ; 020DE858 0b60a001
	asreq    r4, r0, #0x10            ; 020DE85C 4048a001
	beq      .loc_020DE878            ; 020DE860 0400000a
	cmp      r0, #1                   ; 020DE864 010050e3
	addeq    r0, r4, #1               ; 020DE868 01008402
	lsleq    r0, r0, #0x10            ; 020DE86C 0008a001
	moveq    r6, fp                   ; 020DE870 0b60a001
	asreq    r5, r0, #0x10            ; 020DE874 4058a001
.loc_020DE878:
	cmp      r6, #0                   ; 020DE878 000056e3
	bne      .loc_020DE8AC            ; 020DE87C 0a00001a
	bl       PadGetPressed            ; 020DE880 ce6efeeb
	tst      r0, #1                   ; 020DE884 010010e3
	addne    r0, r5, #1               ; 020DE888 01008512
	lslne    r0, r0, #0x10            ; 020DE88C 0008a011
	asrne    r5, r0, #0x10            ; 020DE890 4058a011
	bne      .loc_020DE8AC            ; 020DE894 0400001a
	bl       PadGetPressed            ; 020DE898 c86efeeb
	tst      r0, #2                   ; 020DE89C 020010e3
	addne    r0, r4, #1               ; 020DE8A0 01008412
	lslne    r0, r0, #0x10            ; 020DE8A4 0008a011
	asrne    r4, r0, #0x10            ; 020DE8A8 4048a011
.loc_020DE8AC:
	bl       Sub_020931C0             ; 020DE8AC 43d2feeb
	mvn      r2, #2                   ; 020DE8B0 0220e0e3
	cmp      r0, r2                   ; 020DE8B4 020050e1
	beq      .loc_020DE8C8            ; 020DE8B8 0200000a
	add      r1, r2, #1               ; 020DE8BC 011082e2
	cmp      r0, r1                   ; 020DE8C0 010050e1
	b        .loc_020DE990            ; 020DE8C4 310000ea
.loc_020DE8C8:
	bl       Sub_020EA250             ; 020DE8C8 602e00eb
	mov      sl, r0                   ; 020DE8CC 00a0a0e1
	ldr      r6, [pc, #0x6b0]         ; 020DE8D0 b0669fe5
	bl       FarmGetCount             ; 020DE8D4 d03fffeb
	lsl      r0, r0, #0x10            ; 020DE8D8 0008a0e1
	asr      r1, r0, #0x10            ; 020DE8DC 4018a0e1
	cmp      r1, #1                   ; 020DE8E0 010051e3
	ldrlt    r0, [pc, #-0x3bc]        ; 020DE8E4 bc031fb5
	andlt    r6, r6, r0               ; 020DE8E8 006006b0
	cmp      r1, #2                   ; 020DE8EC 020051e3
	ldrlt    r0, [pc, #-0x3c4]        ; 020DE8F0 c4031fb5
	andlt    r6, r6, r0               ; 020DE8F4 006006b0
	cmp      r1, #3                   ; 020DE8F8 030051e3
	ldrlt    r0, [pc, #-0x3cc]        ; 020DE8FC cc031fb5
	andlt    r6, r6, r0               ; 020DE900 006006b0
	cmp      r1, #4                   ; 020DE904 040051e3
	ldrlt    r0, [pc, #-0x3d4]        ; 020DE908 d4031fb5
	andlt    r6, r6, r0               ; 020DE90C 006006b0
	cmp      sl, #1                   ; 020DE910 01005ae3
	bne      .loc_020DE924            ; 020DE914 0200001a
	mov      r1, r6                   ; 020DE918 0610a0e1
	mov      r0, #0                   ; 020DE91C 0000a0e3
	b        .loc_020DE934            ; 020DE920 030000ea
.loc_020DE924:
	cmp      sl, #2                   ; 020DE924 02005ae3
	bne      .loc_020DE93C            ; 020DE928 0300001a
	mov      r1, r6                   ; 020DE92C 0610a0e1
	mov      r0, #1                   ; 020DE930 0100a0e3
.loc_020DE934:
	bl       Sub_020DD140             ; 020DE934 01faffeb
	bl       Sub_02093198             ; 020DE938 16d2feeb
.loc_020DE93C:
	cmp      sl, #0                   ; 020DE93C 00005ae3
	bne      .loc_020DE950            ; 020DE940 0200001a
	bl       Sub_020936E4             ; 020DE944 66d3feeb
	cmp      r0, #0                   ; 020DE948 000050e3
	beq      .loc_020DE990            ; 020DE94C 0f00000a
.loc_020DE950:
	ldr      r0, [r7]                 ; 020DE950 000097e5
	ldr      r0, [r0, #0x1c]          ; 020DE954 1c0090e5
	add      r0, r0, #0x2500          ; 020DE958 250c80e2
	ldrsh    r0, [r0, #0x14]          ; 020DE95C f401d0e1
	bl       Sub_020DD1FC             ; 020DE960 25faffeb
	bl       Sub_020930F4             ; 020DE964 e2d1feeb
	cmp      r0, #0                   ; 020DE968 000050e3
	beq      .loc_020DE988            ; 020DE96C 0500000a
	bl       Sub_020E3378             ; 020DE970 801200eb
	bl       Sub_020AED04             ; 020DE974 e240ffeb
	ldrsh    r0, [r0, #8]             ; 020DE978 f800d0e1
	mov      r1, #2                   ; 020DE97C 0210a0e3
	bl       Sub_02091270             ; 020DE980 3acafeeb
	b        .loc_020DE990            ; 020DE984 010000ea
.loc_020DE988:
	mov      r0, #0                   ; 020DE988 0000a0e3
	bl       Sub_0208F194             ; 020DE98C 00c2feeb
.loc_020DE990:
	cmp      r5, #0                   ; 020DE990 000055e3
	beq      .loc_020DE9E4            ; 020DE994 1200000a
	mov      r1, fp                   ; 020DE998 0b10a0e1
	mov      r0, #3                   ; 020DE99C 0300a0e3
	mov      r2, #0                   ; 020DE9A0 0020a0e3
	mov      r3, #0xa                 ; 020DE9A4 0a30a0e3
	bl       ScreenEffectStart        ; 020DE9A8 8f6bfeeb
	mov      r0, fp                   ; 020DE9AC 0b00a0e1
	bl       Sub_020930A8             ; 020DE9B0 bcd1feeb
	mov      r0, fp                   ; 020DE9B4 0b00a0e1
	bl       Sub_020EA1C4             ; 020DE9B8 012e00eb
	mov      r0, fp                   ; 020DE9BC 0b00a0e1
	bl       SoundEffectPlay          ; 020DE9C0 03b6feeb
	ldr      r0, [r7]                 ; 020DE9C4 000097e5
	add      sp, sp, #0xc0            ; 020DE9C8 c0d08de2
	ldr      r0, [r0, #0x1c]          ; 020DE9CC 1c0090e5
	add      r0, r0, #0x2500          ; 020DE9D0 250c80e2
	ldrsh    r1, [r0, #0x10]          ; 020DE9D4 f011d0e1
	add      r1, r1, #1               ; 020DE9D8 011081e2
	strh     r1, [r0, #0x10]          ; 020DE9DC b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE9E0 f88fbde8
.loc_020DE9E4:
	cmp      r4, #0                   ; 020DE9E4 000054e3
	addeq    sp, sp, #0xc0            ; 020DE9E8 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DE9EC f88fbd08
	mov      r1, fp                   ; 020DE9F0 0b10a0e1
	mov      r0, #3                   ; 020DE9F4 0300a0e3
	mov      r2, #0                   ; 020DE9F8 0020a0e3
	mov      r3, #0xa                 ; 020DE9FC 0a30a0e3
	bl       ScreenEffectStart        ; 020DEA00 796bfeeb
	ldr      r1, [r7]                 ; 020DEA04 001097e5
	mov      r0, fp                   ; 020DEA08 0b00a0e1
	ldr      r1, [r1, #0x1c]          ; 020DEA0C 1c1091e5
	mov      r2, #0x194               ; 020DEA10 652fa0e3
	add      r1, r1, #0x2500          ; 020DEA14 251c81e2
	strh     r2, [r1, #0x10]          ; 020DEA18 b021c1e1
	bl       Sub_020930A8             ; 020DEA1C a1d1feeb
	mov      r0, fp                   ; 020DEA20 0b00a0e1
	bl       Sub_020EA1C4             ; 020DEA24 e62d00eb
	mov      r0, #2                   ; 020DEA28 0200a0e3
	bl       SoundEffectPlay          ; 020DEA2C e8b5feeb
	add      sp, sp, #0xc0            ; 020DEA30 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEA34 f88fbde8
.loc_020DEA38:
	mov      r0, r4                   ; 020DEA38 0400a0e1
	bl       ScreenEffectIsIdle       ; 020DEA3C b76bfeeb
	cmp      r0, #0                   ; 020DEA40 000050e3
	addeq    sp, sp, #0xc0            ; 020DEA44 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEA48 f88fbd08
	ldr      r1, [sb]                 ; 020DEA4C 001099e5
	mov      r0, r4                   ; 020DEA50 0400a0e1
	ldr      r3, [r1, #0x1c]          ; 020DEA54 1c3091e5
	mov      r1, r4                   ; 020DEA58 0410a0e1
	mov      r2, r4                   ; 020DEA5C 0420a0e1
	add      r3, r3, #0x2500          ; 020DEA60 253c83e2
	mov      r5, #0x1f4               ; 020DEA64 7d5fa0e3
	strh     r5, [r3, #0x10]          ; 020DEA68 b051c3e1
	bl       Sub_020DF2E8             ; 020DEA6C 1d0200eb
	mov      r1, r4                   ; 020DEA70 0410a0e1
	mov      r2, r4                   ; 020DEA74 0420a0e1
	mov      r0, fp                   ; 020DEA78 0b00a0e1
	bl       Sub_020DF2E8             ; 020DEA7C 190200eb
	bl       Sub_020E2D64             ; 020DEA80 b71000eb
	bl       Sub_020B1C14             ; 020DEA84 624cffeb
	bl       Sub_0208F2F8             ; 020DEA88 1ac2feeb
	bl       Sub_020EA1A4             ; 020DEA8C c42d00eb
	add      sp, sp, #0xc0            ; 020DEA90 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEA94 f88fbde8
.loc_020DEA98:
	mov      r0, r4                   ; 020DEA98 0400a0e1
	bl       ScreenEffectIsIdle       ; 020DEA9C 9f6bfeeb
	cmp      r0, #0                   ; 020DEAA0 000050e3
	addeq    sp, sp, #0xc0            ; 020DEAA4 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEAA8 f88fbd08
	mov      r0, r4                   ; 020DEAAC 0400a0e1
	mov      r1, r4                   ; 020DEAB0 0410a0e1
	mov      r2, r4                   ; 020DEAB4 0420a0e1
	bl       Sub_020DF2E8             ; 020DEAB8 0a0200eb
	mov      r1, r4                   ; 020DEABC 0410a0e1
	mov      r2, r4                   ; 020DEAC0 0420a0e1
	mov      r0, fp                   ; 020DEAC4 0b00a0e1
	bl       Sub_020DF2E8             ; 020DEAC8 060200eb
	bl       Sub_020E2D64             ; 020DEACC a41000eb
	bl       Sub_0208F2F8             ; 020DEAD0 08c2feeb
	bl       Sub_020EA1A4             ; 020DEAD4 b22d00eb
	ldr      r0, [sb]                 ; 020DEAD8 000099e5
	mov      r1, #0x12c               ; 020DEADC 4b1fa0e3
	ldr      r0, [r0, #0x1c]          ; 020DEAE0 1c0090e5
	add      sp, sp, #0xc0            ; 020DEAE4 c0d08de2
	add      r0, r0, #0x2500          ; 020DEAE8 250c80e2
	strh     r1, [r0, #0x10]          ; 020DEAEC b011c0e1
	ldr      r0, [sb]                 ; 020DEAF0 000099e5
	ldr      r0, [r0, #0x1c]          ; 020DEAF4 1c0090e5
	add      r0, r0, #0x2000          ; 020DEAF8 020a80e2
	str      r4, [r0, #0x538]         ; 020DEAFC 384580e5
	str      r4, [r0, #0x53c]         ; 020DEB00 3c4580e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEB04 f88fbde8
.loc_020DEB08:
	strh     r4, [r1, #0x20]          ; 020DEB08 b042c1e1
	ldr      r0, [sb]                 ; 020DEB0C 000099e5
	ldr      r0, [r0, #0x1c]          ; 020DEB10 1c0090e5
	add      r0, r0, #0x2500          ; 020DEB14 250c80e2
	ldrsh    r0, [r0, #0x20]          ; 020DEB18 f002d0e1
	bl       Sub_020DFD58             ; 020DEB1C 8d0400eb
	mov      r0, r5                   ; 020DEB20 0500a0e1
	bl       Sub_020DF324             ; 020DEB24 fe0100eb
	bl       Sub_020DF9B8             ; 020DEB28 a20300eb
	add      r0, r8, #0xd4            ; 020DEB2C d40088e2
	mov      r1, r4                   ; 020DEB30 0410a0e1
	bl       Sub_0208F134             ; 020DEB34 7ec1feeb
	ldr      r0, [sb]                 ; 020DEB38 000099e5
	mov      r1, r6                   ; 020DEB3C 0610a0e1
	ldr      r0, [r0, #0x1c]          ; 020DEB40 1c0090e5
	ldrsh    r0, [r0, #0x88]          ; 020DEB44 f808d0e1
	bl       Sub_02090830             ; 020DEB48 38c7feeb
	mov      r0, sl                   ; 020DEB4C 0a00a0e1
	mov      r1, r4                   ; 020DEB50 0410a0e1
	mov      r2, r4                   ; 020DEB54 0420a0e1
	mov      r3, #0xa                 ; 020DEB58 0a30a0e3
	bl       ScreenEffectStart        ; 020DEB5C 226bfeeb
	bl       Sub_020930F4             ; 020DEB60 63d1feeb
	cmp      r0, #0                   ; 020DEB64 000050e3
	mov      r0, r4                   ; 020DEB68 0400a0e1
	mov      r1, fp                   ; 020DEB6C 0b10a0e1
	mov      r2, r4                   ; 020DEB70 0420a0e1
	bne      .loc_020DEBD0            ; 020DEB74 1500001a
	bl       Sub_020DF2E8             ; 020DEB78 da0100eb
	mov      r0, fp                   ; 020DEB7C 0b00a0e1
	mov      r1, fp                   ; 020DEB80 0b10a0e1
	mov      r2, r6                   ; 020DEB84 0620a0e1
	bl       Sub_020DF2E8             ; 020DEB88 d60100eb
	mov      r0, r6                   ; 020DEB8C 0600a0e1
	mov      r1, r4                   ; 020DEB90 0410a0e1
	mov      r2, r4                   ; 020DEB94 0420a0e1
	bl       Sub_020DF2E8             ; 020DEB98 d20100eb
	mov      r0, sl                   ; 020DEB9C 0a00a0e1
	mov      r1, r4                   ; 020DEBA0 0410a0e1
	mov      r2, r4                   ; 020DEBA4 0420a0e1
	bl       Sub_020DF2E8             ; 020DEBA8 ce0100eb
	mov      r0, r5                   ; 020DEBAC 0500a0e1
	mov      r1, r4                   ; 020DEBB0 0410a0e1
	mov      r2, r4                   ; 020DEBB4 0420a0e1
	bl       Sub_020DF2E8             ; 020DEBB8 ca0100eb
	mov      r0, #5                   ; 020DEBBC 0500a0e3
	mov      r1, r4                   ; 020DEBC0 0410a0e1
	mov      r2, r4                   ; 020DEBC4 0420a0e1
	bl       Sub_020DF2E8             ; 020DEBC8 c60100eb
	b        .loc_020DEC24            ; 020DEBCC 140000ea
.loc_020DEBD0:
	bl       Sub_020DF2E8             ; 020DEBD0 c40100eb
	mov      r0, fp                   ; 020DEBD4 0b00a0e1
	mov      r1, fp                   ; 020DEBD8 0b10a0e1
	mov      r2, r6                   ; 020DEBDC 0620a0e1
	bl       Sub_020DF2E8             ; 020DEBE0 c00100eb
	mov      r0, r6                   ; 020DEBE4 0600a0e1
	mov      r1, r4                   ; 020DEBE8 0410a0e1
	mov      r2, r4                   ; 020DEBEC 0420a0e1
	bl       Sub_020DF2E8             ; 020DEBF0 bc0100eb
	mov      r0, sl                   ; 020DEBF4 0a00a0e1
	mov      r1, r4                   ; 020DEBF8 0410a0e1
	mov      r2, r4                   ; 020DEBFC 0420a0e1
	bl       Sub_020DF2E8             ; 020DEC00 b80100eb
	mov      r0, r5                   ; 020DEC04 0500a0e1
	mov      r1, r4                   ; 020DEC08 0410a0e1
	mov      r2, r4                   ; 020DEC0C 0420a0e1
	bl       Sub_020DF2E8             ; 020DEC10 b40100eb
	mov      r1, fp                   ; 020DEC14 0b10a0e1
	mov      r2, r4                   ; 020DEC18 0420a0e1
	mov      r0, #5                   ; 020DEC1C 0500a0e3
	bl       Sub_020DF2E8             ; 020DEC20 b00100eb
.loc_020DEC24:
	ldr      r1, [r7]                 ; 020DEC24 001097e5
	mov      r0, #1                   ; 020DEC28 0100a0e3
	ldr      r1, [r1, #0x1c]          ; 020DEC2C 1c1091e5
	add      r1, r1, #0x2500          ; 020DEC30 251c81e2
	ldrsh    r2, [r1, #0x10]          ; 020DEC34 f021d1e1
	add      r2, r2, #1               ; 020DEC38 012082e2
	strh     r2, [r1, #0x10]          ; 020DEC3C b021c1e1
	bl       Sub_020930A8             ; 020DEC40 18d1feeb
	add      sp, sp, #0xc0            ; 020DEC44 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEC48 f88fbde8
.loc_020DEC4C:
	mov      r0, r4                   ; 020DEC4C 0400a0e1
	bl       ScreenEffectIsIdle       ; 020DEC50 326bfeeb
	cmp      r0, #0                   ; 020DEC54 000050e3
	addeq    sp, sp, #0xc0            ; 020DEC58 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEC5C f88fbd08
	ldr      r0, [sb]                 ; 020DEC60 000099e5
	add      sp, sp, #0xc0            ; 020DEC64 c0d08de2
	ldr      r0, [r0, #0x1c]          ; 020DEC68 1c0090e5
	add      r0, r0, #0x2500          ; 020DEC6C 250c80e2
	ldrsh    r1, [r0, #0x10]          ; 020DEC70 f011d0e1
	add      r1, r1, #1               ; 020DEC74 011081e2
	strh     r1, [r0, #0x10]          ; 020DEC78 b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEC7C f88fbde8
.loc_020DEC80:
	mov      r0, r4                   ; 020DEC80 0400a0e1
	bl       Sub_020930A8             ; 020DEC84 07d1feeb
	add      r0, sp, #0xa0            ; 020DEC88 a0008de2
	mov      r1, fp                   ; 020DEC8C 0b10a0e1
	bl       Sub_020CA4BC             ; 020DEC90 09aeffeb
	cmp      r0, #0                   ; 020DEC94 000050e3
	bne      .loc_020DECB4            ; 020DEC98 0500001a
	add      r0, r4, #1               ; 020DEC9C 010084e2
	lsl      r1, r0, #0x10            ; 020DECA0 0018a0e1
	mov      r0, #2                   ; 020DECA4 0200a0e3
	mov      r6, fp                   ; 020DECA8 0b60a0e1
	asr      r4, r1, #0x10            ; 020DECAC 4148a0e1
	b        .loc_020DECFC            ; 020DECB0 110000ea
.loc_020DECB4:
	cmp      r0, #1                   ; 020DECB4 010050e3
	bne      .loc_020DECD4            ; 020DECB8 0500001a
	add      r0, r4, #1               ; 020DECBC 010084e2
	lsl      r1, r0, #0x10            ; 020DECC0 0018a0e1
	mov      r0, fp                   ; 020DECC4 0b00a0e1
	mov      r6, fp                   ; 020DECC8 0b60a0e1
	asr      r5, r1, #0x10            ; 020DECCC 4158a0e1
	b        .loc_020DECFC            ; 020DECD0 090000ea
.loc_020DECD4:
	cmp      r0, #2                   ; 020DECD4 020050e3
	bne      .loc_020DED00            ; 020DECD8 0800001a
	bl       Sub_020930F4             ; 020DECDC 04d1feeb
	cmp      r0, #0                   ; 020DECE0 000050e3
	beq      .loc_020DED00            ; 020DECE4 0500000a
	mov      r0, r4                   ; 020DECE8 0400a0e1
	mov      r6, fp                   ; 020DECEC 0b60a0e1
	mov      r7, fp                   ; 020DECF0 0b70a0e1
	bl       SoundEffectStop          ; 020DECF4 78b5feeb
	mov      r0, r4                   ; 020DECF8 0400a0e1
.loc_020DECFC:
	bl       SoundEffectPlay          ; 020DECFC 34b5feeb
.loc_020DED00:
	cmp      r6, #0                   ; 020DED00 000056e3
	bne      .loc_020DED4C            ; 020DED04 1000001a
	bl       PadGetPressed            ; 020DED08 ac6dfeeb
	tst      r0, #1                   ; 020DED0C 010010e3
	addne    r0, r5, #1               ; 020DED10 01008512
	lslne    r0, r0, #0x10            ; 020DED14 0008a011
	asrne    r5, r0, #0x10            ; 020DED18 4058a011
	bne      .loc_020DED4C            ; 020DED1C 0a00001a
	bl       PadGetPressed            ; 020DED20 a66dfeeb
	tst      r0, #2                   ; 020DED24 020010e3
	addne    r0, r4, #1               ; 020DED28 01008412
	lslne    r0, r0, #0x10            ; 020DED2C 0008a011
	asrne    r4, r0, #0x10            ; 020DED30 4048a011
	bne      .loc_020DED4C            ; 020DED34 0400001a
	bl       PadGetPressed            ; 020DED38 a06dfeeb
	tst      r0, #0x400               ; 020DED3C 010b10e3
	addne    r0, r7, #1               ; 020DED40 01008712
	lslne    r0, r0, #0x10            ; 020DED44 0008a011
	asrne    r7, r0, #0x10            ; 020DED48 4078a011
.loc_020DED4C:
	bl       Sub_02093710             ; 020DED4C 6fd2feeb
	ldr      r1, [sl]                 ; 020DED50 00109ae5
	mov      r6, r0                   ; 020DED54 0060a0e1
	ldr      r1, [r1, #0x1c]          ; 020DED58 1c1091e5
	add      r0, r1, #0x2500          ; 020DED5C 250c81e2
	ldrsh    r0, [r0, #0x12]          ; 020DED60 f201d0e1
	cmp      r0, r6                   ; 020DED64 060050e1
	beq      .loc_020DED8C            ; 020DED68 0700000a
	add      r0, r1, r6, lsl #4       ; 020DED6C 060281e0
	ldrsh    r0, [r0, #0x88]          ; 020DED70 f808d0e1
	mov      r1, #2                   ; 020DED74 0210a0e3
	bl       Sub_02090830             ; 020DED78 acc6feeb
	ldr      r0, [sl]                 ; 020DED7C 00009ae5
	ldr      r0, [r0, #0x1c]          ; 020DED80 1c0090e5
	add      r0, r0, #0x2500          ; 020DED84 250c80e2
	strh     r6, [r0, #0x12]          ; 020DED88 b261c0e1
.loc_020DED8C:
	bl       Sub_020931C0             ; 020DED8C 0bd1feeb
	cmp      r5, #0                   ; 020DED90 000055e3
	beq      .loc_020DEDDC            ; 020DED94 1000000a
	mov      r1, fp                   ; 020DED98 0b10a0e1
	mov      r0, #3                   ; 020DED9C 0300a0e3
	mov      r2, #0                   ; 020DEDA0 0020a0e3
	mov      r3, #0xa                 ; 020DEDA4 0a30a0e3
	bl       ScreenEffectStart        ; 020DEDA8 8f6afeeb
	mov      r0, fp                   ; 020DEDAC 0b00a0e1
	bl       Sub_020930A8             ; 020DEDB0 bcd0feeb
	mov      r0, fp                   ; 020DEDB4 0b00a0e1
	bl       SoundEffectPlay          ; 020DEDB8 05b5feeb
	ldr      r0, [sl]                 ; 020DEDBC 00009ae5
	add      sp, sp, #0xc0            ; 020DEDC0 c0d08de2
	ldr      r0, [r0, #0x1c]          ; 020DEDC4 1c0090e5
	add      r0, r0, #0x2500          ; 020DEDC8 250c80e2
	ldrsh    r1, [r0, #0x10]          ; 020DEDCC f011d0e1
	add      r1, r1, #1               ; 020DEDD0 011081e2
	strh     r1, [r0, #0x10]          ; 020DEDD4 b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEDD8 f88fbde8
.loc_020DEDDC:
	cmp      r4, #0                   ; 020DEDDC 000054e3
	beq      .loc_020DEE24            ; 020DEDE0 0f00000a
	mov      r1, fp                   ; 020DEDE4 0b10a0e1
	mov      r0, #3                   ; 020DEDE8 0300a0e3
	mov      r2, #0                   ; 020DEDEC 0020a0e3
	mov      r3, #0xa                 ; 020DEDF0 0a30a0e3
	bl       ScreenEffectStart        ; 020DEDF4 7c6afeeb
	mov      r0, fp                   ; 020DEDF8 0b00a0e1
	bl       Sub_020930A8             ; 020DEDFC a9d0feeb
	mov      r0, #2                   ; 020DEE00 0200a0e3
	bl       SoundEffectPlay          ; 020DEE04 f2b4feeb
	ldr      r0, [sl]                 ; 020DEE08 00009ae5
	mov      r1, #0x1f8               ; 020DEE0C 7e1fa0e3
	ldr      r0, [r0, #0x1c]          ; 020DEE10 1c0090e5
	add      sp, sp, #0xc0            ; 020DEE14 c0d08de2
	add      r0, r0, #0x2500          ; 020DEE18 250c80e2
	strh     r1, [r0, #0x10]          ; 020DEE1C b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEE20 f88fbde8
.loc_020DEE24:
	cmp      r7, #0                   ; 020DEE24 000057e3
	addeq    sp, sp, #0xc0            ; 020DEE28 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEE2C f88fbd08
	ldr      r0, [sl]                 ; 020DEE30 00009ae5
	ldr      r0, [r0, #0x1c]          ; 020DEE34 1c0090e5
	add      r0, r0, #0x2500          ; 020DEE38 250c80e2
	ldrsh    r1, [r0, #0x20]          ; 020DEE3C f012d0e1
	eor      r1, r1, #1               ; 020DEE40 011021e2
	strh     r1, [r0, #0x20]          ; 020DEE44 b012c0e1
	ldr      r0, [sl]                 ; 020DEE48 00009ae5
	ldr      r0, [r0, #0x1c]          ; 020DEE4C 1c0090e5
	add      r0, r0, #0x2500          ; 020DEE50 250c80e2
	ldrsh    r0, [r0, #0x20]          ; 020DEE54 f002d0e1
	bl       Sub_020DFD58             ; 020DEE58 be0300eb
	mvn      r0, #0                   ; 020DEE5C 0000e0e3
	bl       Sub_02092F8C             ; 020DEE60 49d0feeb
	bl       Sub_020930F4             ; 020DEE64 a2d0feeb
	cmp      r0, #0                   ; 020DEE68 000050e3
	addeq    sp, sp, #0xc0            ; 020DEE6C c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEE70 f88fbd08
	ldr      r0, [sl]                 ; 020DEE74 00009ae5
	ldr      r0, [r0, #0x1c]          ; 020DEE78 1c0090e5
	add      r0, r0, #0x2500          ; 020DEE7C 250c80e2
	ldrsh    r0, [r0, #0x20]          ; 020DEE80 f002d0e1
	cmp      r0, #0                   ; 020DEE84 000050e3
	mov      r0, #4                   ; 020DEE88 0400a0e3
	beq      .loc_020DEEB4            ; 020DEE8C 0800000a
	mov      r2, r8                   ; 020DEE90 0820a0e1
	mov      r1, #1                   ; 020DEE94 0110a0e3
	bl       Sub_020DF2E8             ; 020DEE98 120100eb
	mov      r1, r8                   ; 020DEE9C 0810a0e1
	mov      r2, r8                   ; 020DEEA0 0820a0e1
	mov      r0, #5                   ; 020DEEA4 0500a0e3
	bl       Sub_020DF2E8             ; 020DEEA8 0e0100eb
	add      sp, sp, #0xc0            ; 020DEEAC c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEEB0 f88fbde8
.loc_020DEEB4:
	mov      r1, r8                   ; 020DEEB4 0810a0e1
	mov      r2, r8                   ; 020DEEB8 0820a0e1
	bl       Sub_020DF2E8             ; 020DEEBC 090100eb
	mov      r2, r8                   ; 020DEEC0 0820a0e1
	mov      r0, #5                   ; 020DEEC4 0500a0e3
	mov      r1, #1                   ; 020DEEC8 0110a0e3
	bl       Sub_020DF2E8             ; 020DEECC 050100eb
	add      sp, sp, #0xc0            ; 020DEED0 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEED4 f88fbde8
.loc_020DEED8:
	mov      r0, r4                   ; 020DEED8 0400a0e1
	bl       ScreenEffectIsIdle       ; 020DEEDC 8f6afeeb
	cmp      r0, #0                   ; 020DEEE0 000050e3
	addeq    sp, sp, #0xc0            ; 020DEEE4 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEEE8 f88fbd08
	mov      r0, r4                   ; 020DEEEC 0400a0e1
	mov      r1, r4                   ; 020DEEF0 0410a0e1
	mov      r2, r4                   ; 020DEEF4 0420a0e1
	bl       Sub_020DF2E8             ; 020DEEF8 fa0000eb
	mov      r1, r4                   ; 020DEEFC 0410a0e1
	mov      r2, r4                   ; 020DEF00 0420a0e1
	mov      r0, fp                   ; 020DEF04 0b00a0e1
	bl       Sub_020DF2E8             ; 020DEF08 f60000eb
	bl       Sub_0208F2F8             ; 020DEF0C f9c0feeb
	bl       Sub_02092F3C             ; 020DEF10 09d0feeb
	ldr      r0, [sb]                 ; 020DEF14 000099e5
	mov      r1, #0xc8                ; 020DEF18 c810a0e3
	ldr      r0, [r0, #0x1c]          ; 020DEF1C 1c0090e5
	add      sp, sp, #0xc0            ; 020DEF20 c0d08de2
	add      r0, r0, #0x2500          ; 020DEF24 250c80e2
	strh     r1, [r0, #0x10]          ; 020DEF28 b011c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEF2C f88fbde8
.loc_020DEF30:
	mov      r0, r4                   ; 020DEF30 0400a0e1
	bl       ScreenEffectIsIdle       ; 020DEF34 796afeeb
	cmp      r0, #0                   ; 020DEF38 000050e3
	addeq    sp, sp, #0xc0            ; 020DEF3C c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEF40 f88fbd08
	mov      r0, r4                   ; 020DEF44 0400a0e1
	mov      r1, r4                   ; 020DEF48 0410a0e1
	mov      r2, r4                   ; 020DEF4C 0420a0e1
	bl       Sub_020DF2E8             ; 020DEF50 e40000eb
	mov      r1, r4                   ; 020DEF54 0410a0e1
	mov      r2, r4                   ; 020DEF58 0420a0e1
	mov      r0, fp                   ; 020DEF5C 0b00a0e1
	bl       Sub_020DF2E8             ; 020DEF60 e00000eb
	bl       Sub_0208F2F8             ; 020DEF64 e3c0feeb
	bl       Sub_02092F3C             ; 020DEF68 f3cffeeb
	ldr      r0, [sb]                 ; 020DEF6C 000099e5
	mov      r1, #0x190               ; 020DEF70 191ea0e3
	ldr      r0, [r0, #0x1c]          ; 020DEF74 1c0090e5
	add      r0, r0, #0x2500          ; 020DEF78 250c80e2
	strh     r1, [r0, #0x10]          ; 020DEF7C b011c0e1
.loc_020DEF80:
	add      sp, sp, #0xc0            ; 020DEF80 c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DEF84 f88fbde8
	.word    0x0000011E          ; 020DEF88


DigireportSub_020DEF8C::
; General logic (not yet identified)
; arm at 0x020DEF8C, 0x2C0 bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8, ImageLoad, Sub_02087A48, Sub_020881FC, Sub_0208AC90, Memset_020CA784 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020DEF8C f0472de9
	sub      sp, sp, #0x30            ; 020DEF90 30d04de2
	ldr      r1, [pc, #0x2a4]         ; 020DEF94 a4129fe5
	mov      r5, r0                   ; 020DEF98 0050a0e1
	ldr      r0, [r1]                 ; 020DEF9C 000091e5
	mov      r1, #0x354               ; 020DEFA0 d51fa0e3
	mov      r2, #4                   ; 020DEFA4 0420a0e3
	bl       HeapAlloc                ; 020DEFA8 c725fdeb
	movs     r4, r0                   ; 020DEFAC 0040b0e1
	beq      .loc_020DEFB8            ; 020DEFB0 0000000a
	bl       AllocCountInc            ; 020DEFB4 576cfeeb
.loc_020DEFB8:
	ldr      r7, [pc, #0x284]         ; 020DEFB8 84729fe5
	mov      r6, #0                   ; 020DEFBC 0060a0e3
	mov      r0, r4                   ; 020DEFC0 0400a0e1
	mov      r1, r6                   ; 020DEFC4 0610a0e1
	str      r4, [r7]                 ; 020DEFC8 004087e5
	mov      r2, #0x354               ; 020DEFCC d52fa0e3
	bl       MiCpuFill8               ; 020DEFD0 eca3fceb
	ldr      r1, [r7]                 ; 020DEFD4 001097e5
	mov      r4, #0x68                ; 020DEFD8 6840a0e3
	mov      r0, r4                   ; 020DEFDC 0400a0e1
	str      r5, [r1, #0x2d8]         ; 020DEFE0 d85281e5
	bl       ImageLoad                ; 020DEFE4 4fa4feeb
	str      r6, [sp]                 ; 020DEFE8 00608de5
	mov      sl, #3                   ; 020DEFEC 03a0a0e3
	str      r6, [sp, #4]             ; 020DEFF0 04608de5
	mov      r0, r6                   ; 020DEFF4 0600a0e1
	mov      r1, sl                   ; 020DEFF8 0a10a0e1
	mov      r2, r4                   ; 020DEFFC 0420a0e1
	mov      r3, r6                   ; 020DF000 0630a0e1
	str      r6, [sp, #8]             ; 020DF004 08608de5
	bl       Sub_02087A48             ; 020DF008 8ea2feeb
	mov      r5, #0xf                 ; 020DF00C 0f50a0e3
	stm      sp, {r5, r6}             ; 020DF010 60008de8
	mov      r8, #1                   ; 020DF014 0180a0e3
	mov      r0, r8                   ; 020DF018 0800a0e1
	mov      r1, sl                   ; 020DF01C 0a10a0e1
	mov      r2, r4                   ; 020DF020 0420a0e1
	mov      r3, r6                   ; 020DF024 0630a0e1
	str      r6, [sp, #8]             ; 020DF028 08608de5
	bl       Sub_02087A48             ; 020DF02C 85a2feeb
	mov      r0, r4                   ; 020DF030 0400a0e1
	bl       Sub_020881FC             ; 020DF034 70a4feeb
	mov      r4, #0x8000              ; 020DF038 0249a0e3
	str      r4, [sp]                 ; 020DF03C 00408de5
	mov      r0, #4                   ; 020DF040 0400a0e3
	mov      r1, r8                   ; 020DF044 0810a0e1
	mov      r2, r5                   ; 020DF048 0520a0e1
	mov      r3, r8                   ; 020DF04C 0830a0e1
	bl       Sub_0208AC90             ; 020DF050 0eaffeeb
	ldr      r1, [r7]                 ; 020DF054 001097e5
	mov      sb, #6                   ; 020DF058 0690a0e3
	str      r0, [r1, #0x2dc]         ; 020DF05C dc0281e5
	str      r4, [sp]                 ; 020DF060 00408de5
	mov      r0, sb                   ; 020DF064 0900a0e1
	mov      r1, #0xf1                ; 020DF068 f110a0e3
	mov      r2, r5                   ; 020DF06C 0520a0e1
	mov      r3, r8                   ; 020DF070 0830a0e1
	bl       Sub_0208AC90             ; 020DF074 05affeeb
	ldr      r2, [r7]                 ; 020DF078 002097e5
	mov      r1, sb                   ; 020DF07C 0910a0e1
	str      r0, [r2, #0x2e0]         ; 020DF080 e00282e5
	ldr      r2, [r7]                 ; 020DF084 002097e5
	mov      r0, r6                   ; 020DF088 0600a0e1
	add      r2, r2, #0x2e4           ; 020DF08C b92f82e2
	bl       Memset_020CA784          ; 020DF090 bbadffeb
	mov      r0, #0x61                ; 020DF094 6100a0e3
	str      r0, [sp, #0xc]           ; 020DF098 0c008de5
	mov      r0, #0x20                ; 020DF09C 2000a0e3
	mov      r2, r8                   ; 020DF0A0 0820a0e1
	ldr      r8, [pc, #0x19c]         ; 020DF0A4 9c819fe5
	strb     sl, [sp, #0x25]          ; 020DF0A8 25a0cde5
	str      r6, [sp, #0x10]          ; 020DF0AC 10608de5
	str      r6, [sp, #0x14]          ; 020DF0B0 14608de5
	strb     r0, [sp, #0x24]          ; 020DF0B4 2400cde5
	str      r6, [sp]                 ; 020DF0B8 00608de5
	add      r4, sp, #0xc             ; 020DF0BC 0c408de2
	str      r4, [sp, #4]             ; 020DF0C0 04408de5
	ldr      r0, [r7]                 ; 020DF0C4 000097e5
	mov      r1, r8                   ; 020DF0C8 0810a0e1
	add      r0, r0, #0x2e4           ; 020DF0CC b90f80e2
	mov      r3, r5                   ; 020DF0D0 0530a0e1
	bl       Sub_020CA7D4             ; 020DF0D4 beadffeb
	mov      sl, #0xa8                ; 020DF0D8 a8a0a0e3
	str      sb, [sp, #0x10]          ; 020DF0DC 10908de5
	str      sl, [sp, #0x14]          ; 020DF0E0 14a08de5
	str      r6, [sp]                 ; 020DF0E4 00608de5
	str      r4, [sp, #4]             ; 020DF0E8 04408de5
	ldr      r0, [r7]                 ; 020DF0EC 000097e5
	mov      r2, r6                   ; 020DF0F0 0620a0e1
	mov      r3, r5                   ; 020DF0F4 0530a0e1
	add      r0, r0, #0x2e8           ; 020DF0F8 ba0f80e2
	add      r1, sl, #0xb00           ; 020DF0FC 0b1c8ae2
	bl       Sub_020CA7D4             ; 020DF100 b3adffeb
	ldr      r0, [r7]                 ; 020DF104 000097e5
	mov      r1, r6                   ; 020DF108 0610a0e1
	add      r0, r0, #0x2e8           ; 020DF10C ba0f80e2
	bl       UiObjSetFlag2            ; 020DF110 13aeffeb
	str      sl, [sp, #0x14]          ; 020DF114 14a08de5
	mov      r0, #0x46                ; 020DF118 4600a0e3
	str      r0, [sp, #0x10]          ; 020DF11C 10008de5
	str      r6, [sp]                 ; 020DF120 00608de5
	str      r4, [sp, #4]             ; 020DF124 04408de5
	ldr      r0, [r7]                 ; 020DF128 000097e5
	add      r1, sl, #0xb00           ; 020DF12C 0b1c8ae2
	add      r0, r0, #0x2ec           ; 020DF130 bb0f80e2
	mov      r2, r6                   ; 020DF134 0620a0e1
	mov      r3, r5                   ; 020DF138 0530a0e1
	bl       Sub_020CA7D4             ; 020DF13C a4adffeb
	ldr      r0, [r7]                 ; 020DF140 000097e5
	mov      r1, r6                   ; 020DF144 0610a0e1
	add      r0, r0, #0x2ec           ; 020DF148 bb0f80e2
	bl       UiObjSetFlag2            ; 020DF14C 04aeffeb
	add      r1, r8, #6               ; 020DF150 061088e2
	str      sl, [sp, #0x14]          ; 020DF154 14a08de5
	mov      sb, #0x100               ; 020DF158 019ca0e3
	str      sb, [sp, #0x10]          ; 020DF15C 10908de5
	str      r6, [sp]                 ; 020DF160 00608de5
	str      r4, [sp, #4]             ; 020DF164 04408de5
	ldr      r0, [r7]                 ; 020DF168 000097e5
	mov      r2, r6                   ; 020DF16C 0620a0e1
	add      r0, r0, #0x2f0           ; 020DF170 2f0e80e2
	mov      r3, r5                   ; 020DF174 0530a0e1
	bl       Sub_020CA7D4             ; 020DF178 95adffeb
	ldr      r0, [r7]                 ; 020DF17C 000097e5
	mov      r1, r6                   ; 020DF180 0610a0e1
	add      r0, r0, #0x2f0           ; 020DF184 2f0e80e2
	bl       UiObjSetFlag2            ; 020DF188 f5adffeb
	str      sb, [sp, #0x10]          ; 020DF18C 10908de5
	str      sl, [sp, #0x14]          ; 020DF190 14a08de5
	str      r6, [sp]                 ; 020DF194 00608de5
	str      r4, [sp, #4]             ; 020DF198 04408de5
	ldr      r0, [r7]                 ; 020DF19C 000097e5
	mov      r8, #0xbb0               ; 020DF1A0 bb8ea0e3
	add      r0, r0, #0x2f4           ; 020DF1A4 bd0f80e2
	mov      r1, r8                   ; 020DF1A8 0810a0e1
	mov      r2, r6                   ; 020DF1AC 0620a0e1
	mov      r3, r5                   ; 020DF1B0 0530a0e1
	bl       Sub_020CA7D4             ; 020DF1B4 86adffeb
	ldr      r0, [r7]                 ; 020DF1B8 000097e5
	mov      r1, r6                   ; 020DF1BC 0610a0e1
	add      r0, r0, #0x2f4           ; 020DF1C0 bd0f80e2
	bl       UiObjSetFlag2            ; 020DF1C4 e6adffeb
	str      sb, [sp, #0x10]          ; 020DF1C8 10908de5
	str      sl, [sp, #0x14]          ; 020DF1CC 14a08de5
	str      r6, [sp]                 ; 020DF1D0 00608de5
	str      r4, [sp, #4]             ; 020DF1D4 04408de5
	ldr      r0, [r7]                 ; 020DF1D8 000097e5
	add      r1, r8, #1               ; 020DF1DC 011088e2
	add      r0, r0, #0x2f8           ; 020DF1E0 be0f80e2
	mov      r2, r6                   ; 020DF1E4 0620a0e1
	mov      r3, r5                   ; 020DF1E8 0530a0e1
	bl       Sub_020CA7D4             ; 020DF1EC 78adffeb
	ldr      r0, [r7]                 ; 020DF1F0 000097e5
	mov      r1, r6                   ; 020DF1F4 0610a0e1
	add      r0, r0, #0x2f8           ; 020DF1F8 be0f80e2
	bl       UiObjSetFlag2            ; 020DF1FC d8adffeb
	str      sb, [sp, #0x10]          ; 020DF200 10908de5
	str      sl, [sp, #0x14]          ; 020DF204 14a08de5
	str      r6, [sp]                 ; 020DF208 00608de5
	str      r4, [sp, #4]             ; 020DF20C 04408de5
	ldr      r0, [r7]                 ; 020DF210 000097e5
	mov      r2, r6                   ; 020DF214 0620a0e1
	mov      r3, r5                   ; 020DF218 0530a0e1
	add      r0, r0, #0x2fc           ; 020DF21C bf0f80e2
	add      r1, r8, #2               ; 020DF220 021088e2
	bl       Sub_020CA7D4             ; 020DF224 6aadffeb
	ldr      r0, [r7]                 ; 020DF228 000097e5
	mov      r1, r6                   ; 020DF22C 0610a0e1
	add      r0, r0, #0x2fc           ; 020DF230 bf0f80e2
	bl       UiObjSetFlag2            ; 020DF234 caadffeb
	add      sp, sp, #0x30            ; 020DF238 30d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020DF23C f087bde8
	.word    0x02173614          ; 020DF240
	.word    0x0223B3B0          ; 020DF244
	.word    0x00000BA9          ; 020DF248


Sub_020DF24C::
; Contains a loop
; arm at 0x020DF24C, 0x98 bytes
; calls: PaletteAnimStop, Sub_020CA888, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020DF24C 70402de9
	mov      r6, #0                   ; 020DF250 0060a0e3
	ldr      r4, [pc, #0x80]          ; 020DF254 80409fe5
	mov      r5, r6                   ; 020DF258 0650a0e1
.loc_020DF25C:
	ldr      r0, [r4]                 ; 020DF25C 000094e5
	add      r0, r0, r6, lsl #2       ; 020DF260 060180e0
	ldr      r0, [r0, #0x2dc]         ; 020DF264 dc0290e5
	cmp      r0, #0                   ; 020DF268 000050e3
	beq      .loc_020DF280            ; 020DF26C 0300000a
	bl       PaletteAnimStop          ; 020DF270 52affeeb
	ldr      r0, [r4]                 ; 020DF274 000094e5
	add      r0, r0, r6, lsl #2       ; 020DF278 060180e0
	str      r5, [r0, #0x2dc]         ; 020DF27C dc5280e5
.loc_020DF280:
	add      r0, r6, #1               ; 020DF280 010086e2
	lsl      r0, r0, #0x10            ; 020DF284 0008a0e1
	asr      r6, r0, #0x10            ; 020DF288 4068a0e1
	cmp      r6, #2                   ; 020DF28C 020056e3
	blt      .loc_020DF25C            ; 020DF290 f1ffffba
	ldr      r4, [pc, #0x40]          ; 020DF294 40409fe5
	mov      r0, #0                   ; 020DF298 0000a0e3
	ldr      r2, [r4]                 ; 020DF29C 002094e5
	mov      r1, #6                   ; 020DF2A0 0610a0e3
	add      r2, r2, #0x2e4           ; 020DF2A4 b92f82e2
	bl       Sub_020CA888             ; 020DF2A8 76adffeb
	ldr      r4, [r4]                 ; 020DF2AC 004094e5
	cmp      r4, #0                   ; 020DF2B0 000054e3
	beq      .loc_020DF2BC            ; 020DF2B4 0000000a
	bl       AllocCountDec            ; 020DF2B8 9c6bfeeb
.loc_020DF2BC:
	ldr      r0, [pc, #0x1c]          ; 020DF2BC 1c009fe5
	mov      r1, r4                   ; 020DF2C0 0410a0e1
	ldr      r0, [r0]                 ; 020DF2C4 000090e5
	bl       HeapFree                 ; 020DF2C8 0b25fdeb
	ldr      r0, [pc, #8]             ; 020DF2CC 08009fe5
	mov      r1, #0                   ; 020DF2D0 0010a0e3
	str      r1, [r0]                 ; 020DF2D4 001080e5
	pop      {r4, r5, r6, pc}         ; 020DF2D8 7080bde8
	.word    0x0223B3B0          ; 020DF2DC
	.word    0x02173614          ; 020DF2E0


Thunk_020DF2E4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DF2E4, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 020DF2E4 1eff2fe1


Sub_020DF2E8::
; General logic (not yet identified)
; arm at 0x020DF2E8, 0x3C bytes
; calls: UiObjSetFlag2, Sub_020CA930
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020DF2E8 70402de9
	ldr      r4, [pc, #0x2c]          ; 020DF2EC 2c409fe5
	add      r5, r0, #1               ; 020DF2F0 015080e2
	ldr      r0, [r4]                 ; 020DF2F4 000094e5
	mov      r6, r2                   ; 020DF2F8 0260a0e1
	add      r0, r0, #0x2e4           ; 020DF2FC b90f80e2
	add      r0, r0, r5, lsl #2       ; 020DF300 050180e0
	bl       UiObjSetFlag2            ; 020DF304 96adffeb
	ldr      r0, [r4]                 ; 020DF308 000094e5
	mov      r1, r6                   ; 020DF30C 0610a0e1
	add      r0, r0, #0x2e4           ; 020DF310 b90f80e2
	add      r0, r0, r5, lsl #2       ; 020DF314 050180e0
	bl       Sub_020CA930             ; 020DF318 84adffeb
	pop      {r4, r5, r6, pc}         ; 020DF31C 7080bde8
	.word    0x0223B3B0          ; 020DF320


Sub_020DF324::
; General logic (not yet identified)
; arm at 0x020DF324, 0x90 bytes
; calls: Sub_020CA8C8, Sub_020CA7D4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020DF324 70402de9
	sub      sp, sp, #0x40            ; 020DF328 40d04de2
	; ptr 0x02143D30
	ldr      lr, [pc, #0x78]          ; 020DF32C 78e09fe5
	mov      r5, r0                   ; 020DF330 0050a0e1
	ldm      lr!, {r0, r1, r2, r3}    ; 020DF334 0f00bee8
	add      ip, sp, #8               ; 020DF338 08c08de2
	mov      r4, ip                   ; 020DF33C 0c40a0e1
	stm      ip!, {r0, r1, r2, r3}    ; 020DF340 0f00ace8
	ldr      r6, [pc, #0x64]          ; 020DF344 64609fe5
	ldr      r1, [lr]                 ; 020DF348 00109ee5
	ldr      r0, [r6]                 ; 020DF34C 000096e5
	str      r1, [ip]                 ; 020DF350 00108ce5
	add      r0, r0, #0x2e4           ; 020DF354 b90f80e2
	bl       Sub_020CA8C8             ; 020DF358 5aadffeb
	mov      r1, #0                   ; 020DF35C 0010a0e3
	mov      r0, #0x61                ; 020DF360 6100a0e3
	str      r0, [sp, #0x1c]          ; 020DF364 1c008de5
	mov      r0, #0x20                ; 020DF368 2000a0e3
	strb     r0, [sp, #0x34]          ; 020DF36C 3400cde5
	mov      r0, #3                   ; 020DF370 0300a0e3
	strb     r0, [sp, #0x35]          ; 020DF374 3500cde5
	str      r1, [sp, #0x20]          ; 020DF378 20108de5
	str      r1, [sp, #0x24]          ; 020DF37C 24108de5
	add      r0, sp, #0x1c            ; 020DF380 1c008de2
	str      r1, [sp]                 ; 020DF384 00108de5
	str      r0, [sp, #4]             ; 020DF388 04008de5
	ldr      r0, [r6]                 ; 020DF38C 000096e5
	ldr      r1, [r4, r5, lsl #2]     ; 020DF390 051194e7
	add      r0, r0, #0x2e4           ; 020DF394 b90f80e2
	mov      r2, #1                   ; 020DF398 0120a0e3
	mov      r3, #0xf                 ; 020DF39C 0f30a0e3
	bl       Sub_020CA7D4             ; 020DF3A0 0badffeb
	add      sp, sp, #0x40            ; 020DF3A4 40d08de2
	pop      {r4, r5, r6, pc}         ; 020DF3A8 7080bde8
	.word    0x02143D30          ; 020DF3AC
	.word    0x0223B3B0          ; 020DF3B0


Format_020DF3B4::
; General logic (not yet identified)
; arm at 0x020DF3B4, 0xA8 bytes, class: format
; calls: Format_020DF470, MsgWindowOpen
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020DF3B4 78402de9
	sub      sp, sp, #0x54            ; 020DF3B8 54d04de2
	ldr      r4, [pc, #0x94]          ; 020DF3BC 94409fe5
	mov      r6, r1                   ; 020DF3C0 0160a0e1
	ldr      r1, [r4]                 ; 020DF3C4 001094e5
	mov      r5, r2                   ; 020DF3C8 0250a0e1
	bl       Format_020DF470          ; 020DF3CC 270000eb
	ldr      r1, [r4]                 ; 020DF3D0 001094e5
	mov      r0, r6                   ; 020DF3D4 0600a0e1
	add      r1, r1, #0xf0            ; 020DF3D8 f01081e2
	bl       Format_020DF470          ; 020DF3DC 230000eb
	ldr      r1, [r4]                 ; 020DF3E0 001094e5
	mov      r0, r5                   ; 020DF3E4 0500a0e1
	add      r1, r1, #0x12c           ; 020DF3E8 4b1f81e2
	bl       Format_020DF470          ; 020DF3EC 1f0000eb
	mov      r0, #0                   ; 020DF3F0 0000a0e3
	mov      r2, #1                   ; 020DF3F4 0120a0e3
	ldr      r1, [r4]                 ; 020DF3F8 001094e5
	str      r0, [sp, #8]             ; 020DF3FC 08008de5
	str      r0, [sp, #0xc]           ; 020DF400 0c008de5
	sub      r0, r0, #1               ; 020DF404 010040e2
	str      r0, [sp, #0x10]          ; 020DF408 10008de5
	add      r0, r1, #0x2d0           ; 020DF40C 2d0e81e2
	str      r0, [sp, #0x2c]          ; 020DF410 2c008de5
	add      r0, r1, #0xf0            ; 020DF414 f00081e2
	str      r0, [sp]                 ; 020DF418 00008de5
	add      r0, r1, #0x12c           ; 020DF41C 4b0f81e2
	str      r0, [sp, #4]             ; 020DF420 04008de5
	mov      r0, #2                   ; 020DF424 0200a0e3
	strb     r0, [sp, #0x14]          ; 020DF428 1400cde5
	mov      r0, #3                   ; 020DF42C 0300a0e3
	strb     r0, [sp, #0x15]          ; 020DF430 1500cde5
	mov      r0, #4                   ; 020DF434 0400a0e3
	strb     r0, [sp, #0x16]          ; 020DF438 1600cde5
	add      r0, sp, #8               ; 020DF43C 08008de2
	str      r2, [sp, #0x1c]          ; 020DF440 1c208de5
	str      r2, [sp, #0x30]          ; 020DF444 30208de5
	add      r2, sp, #0               ; 020DF448 00208de2
	bl       MsgWindowOpen            ; 020DF44C 9be6feeb
	add      sp, sp, #0x54            ; 020DF450 54d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020DF454 7880bde8
	.word    0x0223B3B0          ; 020DF458


Format_020DF45C::
; Leaf function (calls nothing)
; arm at 0x020DF45C, 0x14 bytes, class: format
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020DF45C 08009fe5
	ldr      r0, [r0]                 ; 020DF460 000090e5
	ldr      r0, [r0, #0x2d0]         ; 020DF464 d00290e5
	bx       lr                       ; 020DF468 1eff2fe1
	.word    0x0223B3B0          ; 020DF46C


Format_020DF470::
; General logic (not yet identified)
; arm at 0x020DF470, 0x48 bytes, class: format
; calls: MsgLoadPack, MsgGetString, Strcpy, MsgFreeSlot
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020DF470 70402de9
	mov      r4, #0                   ; 020DF474 0040a0e3
	mov      r6, r0                   ; 020DF478 0060a0e1
	mov      r5, r1                   ; 020DF47C 0150a0e1
	mov      r0, r4                   ; 020DF480 0400a0e1
	mov      r3, r4                   ; 020DF484 0430a0e1
	mov      r1, #1                   ; 020DF488 0110a0e3
	mov      r2, #6                   ; 020DF48C 0620a0e3
	bl       MsgLoadPack              ; 020DF490 7018ffeb
	mov      r0, r4                   ; 020DF494 0400a0e1
	mov      r1, r6                   ; 020DF498 0610a0e1
	bl       MsgGetString             ; 020DF49C f218ffeb
	mov      r1, r0                   ; 020DF4A0 0010a0e1
	mov      r0, r5                   ; 020DF4A4 0500a0e1
	bl       Strcpy                   ; 020DF4A8 e3edfceb
	mov      r0, r4                   ; 020DF4AC 0400a0e1
	bl       MsgFreeSlot              ; 020DF4B0 d818ffeb
	pop      {r4, r5, r6, pc}         ; 020DF4B4 7080bde8


Sub_020DF4B8::
; Contains a loop
; arm at 0x020DF4B8, 0x10C bytes
; calls: Sub_02092E88, MsgCopyStringPack1, Sub_02092ECC, Sub_02092EF8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DF4B8 f84f2de9
	sub      sp, sp, #0x48            ; 020DF4BC 48d04de2
	ldr      r0, [pc, #0xf0]          ; 020DF4C0 f0009fe5
	bl       Sub_02092E88             ; 020DF4C4 6fcefeeb
	ldr      r0, [pc, #0xec]          ; 020DF4C8 ec009fe5
	mov      sl, #0                   ; 020DF4CC 00a0a0e3
	ldr      r0, [r0]                 ; 020DF4D0 000090e5
	mov      r2, sl                   ; 020DF4D4 0a20a0e1
	ldr      r4, [r0, #0x2d8]         ; 020DF4D8 d84290e5
.loc_020DF4DC:
	add      r1, r4, r2, lsl #4       ; 020DF4DC 021284e0
	ldr      r1, [r1, #8]             ; 020DF4E0 081091e5
	cmp      r1, #0                   ; 020DF4E4 000051e3
	blt      .loc_020DF50C            ; 020DF4E8 070000ba
	add      r1, r2, #1               ; 020DF4EC 011082e2
	add      r3, sl, #1               ; 020DF4F0 01308ae2
	lsl      r2, r1, #0x10            ; 020DF4F4 0128a0e1
	lsl      r1, r3, #0x10            ; 020DF4F8 0318a0e1
	asr      r2, r2, #0x10            ; 020DF4FC 4228a0e1
	cmp      r2, #8                   ; 020DF500 080052e3
	asr      sl, r1, #0x10            ; 020DF504 41a8a0e1
	blt      .loc_020DF4DC            ; 020DF508 f3ffffba
.loc_020DF50C:
	mov      r4, #0x40                ; 020DF50C 4040a0e3
	mov      sb, #0                   ; 020DF510 0090a0e3
	mov      r7, #2                   ; 020DF514 0270a0e3
	mov      lr, #1                   ; 020DF518 01e0a0e3
	; func pointer
	ldr      r8, [pc, #0x9c]          ; 020DF51C 9c809fe5
	ldr      r6, [pc, #0x90]          ; 020DF520 90609fe5
	add      r3, r4, #0x19000         ; 020DF524 193a84e2
	mov      r5, #5                   ; 020DF528 0550a0e3
	mov      ip, #3                   ; 020DF52C 03c0a0e3
	mov      fp, #9                   ; 020DF530 09b0a0e3
	add      r1, r0, #0x180           ; 020DF534 061d80e2
	mov      r0, #0x3e                ; 020DF538 3e00a0e3
	mov      r2, #7                   ; 020DF53C 0720a0e3
	str      r8, [sp, #4]             ; 020DF540 04808de5
	str      sb, [sp]                 ; 020DF544 00908de5
	str      sb, [sp, #8]             ; 020DF548 08908de5
	str      sb, [sp, #0x10]          ; 020DF54C 10908de5
	str      r7, [sp, #0x14]          ; 020DF550 14708de5
	strh     r6, [sp, #0x18]          ; 020DF554 b861cde1
	strh     r5, [sp, #0x1a]          ; 020DF558 ba51cde1
	strh     sb, [sp, #0x1c]          ; 020DF55C bc91cde1
	strh     r4, [sp, #0x1e]          ; 020DF560 be41cde1
	strh     lr, [sp, #0x20]          ; 020DF564 b0e2cde1
	strh     sl, [sp, #0x22]          ; 020DF568 b2a2cde1
	strh     lr, [sp, #0x24]          ; 020DF56C b4e2cde1
	strh     sb, [sp, #0x28]          ; 020DF570 b892cde1
	strh     sb, [sp, #0x2a]          ; 020DF574 ba92cde1
	strh     ip, [sp, #0x26]          ; 020DF578 b6c2cde1
	strh     r7, [sp, #0x2c]          ; 020DF57C bc72cde1
	strh     lr, [sp, #0x34]          ; 020DF580 b4e3cde1
	strh     fp, [sp, #0x36]          ; 020DF584 b6b3cde1
	strh     r7, [sp, #0x38]          ; 020DF588 b873cde1
	str      r3, [sp, #0x30]          ; 020DF58C 30308de5
	bl       MsgCopyStringPack1       ; 020DF590 f7afffeb
	ldr      r1, [pc, #0x20]          ; 020DF594 20109fe5
	add      r0, sp, #0               ; 020DF598 00008de2
	ldr      r1, [r1]                 ; 020DF59C 001091e5
	add      r1, r1, #0x180           ; 020DF5A0 061d81e2
	str      r1, [sp, #0x3c]          ; 020DF5A4 3c108de5
	bl       Sub_02092ECC             ; 020DF5A8 47cefeeb
	bl       Sub_02092EF8             ; 020DF5AC 51cefeeb
	add      sp, sp, #0x48            ; 020DF5B0 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DF5B4 f88fbde8
	.word    0x00000203          ; 020DF5B8
	.word    0x0223B3B0          ; 020DF5BC
	; func pointer -> Sub_020DF5C4
	.word    0x020DF5C4          ; 020DF5C0


Sub_020DF5C4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020DF5C4, 0x3AC bytes
; calls: Sub_0209310C, MiCpuFill8, SaveDigimonFindSlot, SaveDigimonGet, Sub_02093398, Sub_0210CE1C, ItemGetRecord, MsgGetStringBank7 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DF5C4 f84f2de9
	sub      sp, sp, #0x20            ; 020DF5C8 20d04de2
	add      r0, sp, #0x1c            ; 020DF5CC 1c008de2
	add      r1, sp, #0x1a            ; 020DF5D0 1a108de2
	add      r2, sp, #0x18            ; 020DF5D4 18208de2
	bl       Sub_0209310C             ; 020DF5D8 cbcefeeb
	mov      r7, #0                   ; 020DF5DC 0070a0e3
	mov      r6, #0x18                ; 020DF5E0 1860a0e3
	ldr      r5, [pc, #0x374]         ; 020DF5E4 74539fe5
	mov      r4, r7                   ; 020DF5E8 0740a0e1
	mov      sl, r6                   ; 020DF5EC 06a0a0e1
.loc_020DF5F0:
	ldr      r0, [r5]                 ; 020DF5F0 000095e5
	smulbb   r8, r7, sl               ; 020DF5F4 870a68e1
	add      r0, r0, #0x1b0           ; 020DF5F8 1b0e80e2
	mov      r1, r4                   ; 020DF5FC 0410a0e1
	mov      r2, r6                   ; 020DF600 0620a0e1
	add      r0, r0, r8               ; 020DF604 080080e0
	mov      sb, #0                   ; 020DF608 0090a0e3
	bl       MiCpuFill8               ; 020DF60C 5da2fceb
	ldr      r0, [r5]                 ; 020DF610 000095e5
	mov      r1, r4                   ; 020DF614 0410a0e1
	add      r0, r0, #0x240           ; 020DF618 090d80e2
	mov      r2, r6                   ; 020DF61C 0620a0e1
	add      r0, r0, r8               ; 020DF620 080080e0
	bl       MiCpuFill8               ; 020DF624 57a2fceb
	add      r0, r7, #1               ; 020DF628 010087e2
	lsl      r0, r0, #0x10            ; 020DF62C 0008a0e1
	asr      r7, r0, #0x10            ; 020DF630 4078a0e1
	cmp      r7, #6                   ; 020DF634 060057e3
	blt      .loc_020DF5F0            ; 020DF638 ecffffba
	ldrsh    r0, [sp, #0x1c]          ; 020DF63C fc01dde1
	mov      r8, #2                   ; 020DF640 0280a0e3
	cmp      r0, #0                   ; 020DF644 000050e3
	addle    sp, sp, #0x20            ; 020DF648 20d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DF64C f88fbdd8
	mvn      r0, #0                   ; 020DF650 0000e0e3
	str      r0, [sp, #4]             ; 020DF654 04008de5
	add      fp, r0, #0x318           ; 020DF658 c6bf80e2
	add      r5, r0, #0x21c           ; 020DF65C 875f80e2
	rsb      r0, r0, #0x11c           ; 020DF660 470f60e2
	str      r0, [sp, #8]             ; 020DF664 08008de5
	ldr      r0, [sp, #4]             ; 020DF668 04009de5
	ldr      r6, [pc, #0x2ec]         ; 020DF66C ec629fe5
	add      r0, r0, #0x318           ; 020DF670 c60f80e2
	str      r0, [sp, #0x10]          ; 020DF674 10008de5
	ldr      r0, [sp, #4]             ; 020DF678 04009de5
	mov      r7, #0x80                ; 020DF67C 8070a0e3
	add      r0, r0, #0x21c           ; 020DF680 870f80e2
	str      r0, [sp, #0xc]           ; 020DF684 0c008de5
	ldr      r0, [pc, #0x2d4]         ; 020DF688 d4029fe5
	sub      r0, r0, #0xfc            ; 020DF68C fc0040e2
	str      r0, [sp, #0x14]          ; 020DF690 14008de5
.loc_020DF694:
	ldr      r1, [r6]                 ; 020DF694 001096e5
	ldrsh    r0, [sp, #0x1a]          ; 020DF698 fa01dde1
	ldr      r2, [r1, #0x2d8]         ; 020DF69C d82291e5
	add      r0, r4, r0               ; 020DF6A0 000084e0
	add      r1, r2, r0, lsl #4       ; 020DF6A4 001282e0
	ldr      r2, [r1, #8]             ; 020DF6A8 082091e5
	ldr      r0, [r1]                 ; 020DF6AC 000091e5
	lsl      r2, r2, #0x10            ; 020DF6B0 0228a0e1
	ldr      r1, [r1, #4]             ; 020DF6B4 041091e5
	asr      sl, r2, #0x10            ; 020DF6B8 42a8a0e1
	bl       SaveDigimonFindSlot      ; 020DF6BC cf39ffeb
	bl       SaveDigimonGet           ; 020DF6C0 e739ffeb
	add      r0, r0, #0xe             ; 020DF6C4 0e0080e2
	str      r0, [sp]                 ; 020DF6C8 00008de5
	mov      r0, r4                   ; 020DF6CC 0400a0e1
	mov      r1, sb                   ; 020DF6D0 0910a0e1
	mov      r2, #8                   ; 020DF6D4 0820a0e3
	mov      r3, sb                   ; 020DF6D8 0930a0e1
	bl       Sub_02093398             ; 020DF6DC 2dcffeeb
	; ptr 0x0215AEA4
	ldr      r0, [pc, #0x280]         ; 020DF6E0 80029fe5
	mov      r1, #1                   ; 020DF6E4 0110a0e3
	str      r0, [sp]                 ; 020DF6E8 00008de5
	mov      r0, r4                   ; 020DF6EC 0400a0e1
	mov      r2, #0x40                ; 020DF6F0 4020a0e3
	mov      r3, sb                   ; 020DF6F4 0930a0e1
	bl       Sub_02093398             ; 020DF6F8 26cffeeb
	ldr      r1, [r6]                 ; 020DF6FC 001096e5
	add      r0, r1, #0x200           ; 020DF700 020c81e2
	ldrsh    r0, [r0, #0xd6]          ; 020DF704 f60dd0e1
	cmp      r0, #0                   ; 020DF708 000050e3
	bne      .loc_020DF8B8            ; 020DF70C 6900001a
	cmp      sl, r5                   ; 020DF710 05005ae1
	blt      .loc_020DF73C            ; 020DF714 080000ba
	cmp      sl, fp                   ; 020DF718 0b005ae1
	bgt      .loc_020DF73C            ; 020DF71C 060000ca
	mov      r0, sl                   ; 020DF720 0a00a0e1
	bl       Sub_0210CE1C             ; 020DF724 bcb500eb
	cmp      r0, #0                   ; 020DF728 000050e3
	beq      .loc_020DF734            ; 020DF72C 0000000a
	b        .loc_020DF73C            ; 020DF730 010000ea
.loc_020DF734:
	; ptr 0x0215AEA8
	ldr      r0, [pc, #0x230]         ; 020DF734 30029fe5
	b        .loc_020DF74C            ; 020DF738 030000ea
.loc_020DF73C:
	mov      r0, sl                   ; 020DF73C 0a00a0e1
	bl       ItemGetRecord            ; 020DF740 6734ffeb
	ldrsh    r0, [r0, #4]             ; 020DF744 f400d0e1
	bl       MsgGetStringBank7        ; 020DF748 499b00eb
.loc_020DF74C:
	str      r0, [sp]                 ; 020DF74C 00008de5
	mov      r0, r4                   ; 020DF750 0400a0e1
	mov      r1, r8                   ; 020DF754 0810a0e1
	mov      r2, #0x88                ; 020DF758 8820a0e3
	mov      r3, sb                   ; 020DF75C 0930a0e1
	bl       Sub_02093398             ; 020DF760 0ccffeeb
	cmp      sl, #0x18                ; 020DF764 18005ae3
	blt      .loc_020DF78C            ; 020DF768 070000ba
	cmp      sl, #0xe1                ; 020DF76C e1005ae3
	bgt      .loc_020DF78C            ; 020DF770 050000ca
	mov      r0, sl                   ; 020DF774 0a00a0e1
	bl       ItemGetRecord            ; 020DF778 5934ffeb
	ldr      r1, [r0, #0xc]           ; 020DF77C 0c1090e5
	mov      r0, r4                   ; 020DF780 0400a0e1
	ldrsh    r1, [r1]                 ; 020DF784 f010d1e1
.loc_020DF788:
	b        .loc_020DF874            ; 020DF788 390000ea
.loc_020DF78C:
	cmp      sl, #0                   ; 020DF78C 00005ae3
	blt      .loc_020DF7A8            ; 020DF790 040000ba
	cmp      sl, #0x17                ; 020DF794 17005ae3
	bgt      .loc_020DF7A8            ; 020DF798 020000ca
	mov      r0, r4                   ; 020DF79C 0400a0e1
	mov      r1, #0xb                 ; 020DF7A0 0b10a0e3
	b        .loc_020DF788            ; 020DF7A4 f7ffffea
.loc_020DF7A8:
	cmp      sl, #0xe2                ; 020DF7A8 e2005ae3
	blt      .loc_020DF7C8            ; 020DF7AC 050000ba
	ldr      r0, [sp, #8]             ; 020DF7B0 08009de5
	cmp      sl, r0                   ; 020DF7B4 00005ae1
	bgt      .loc_020DF7C8            ; 020DF7B8 020000ca
	mov      r0, r4                   ; 020DF7BC 0400a0e1
	mov      r1, #0xc                 ; 020DF7C0 0c10a0e3
	b        .loc_020DF788            ; 020DF7C4 efffffea
.loc_020DF7C8:
	ldr      r0, [sp, #0xc]           ; 020DF7C8 0c009de5
	cmp      sl, r0                   ; 020DF7CC 00005ae1
	blt      .loc_020DF82C            ; 020DF7D0 150000ba
	ldr      r0, [sp, #0x10]          ; 020DF7D4 10009de5
	cmp      sl, r0                   ; 020DF7D8 00005ae1
	bgt      .loc_020DF82C            ; 020DF7DC 120000ca
	mov      r0, sl                   ; 020DF7E0 0a00a0e1
	bl       Sub_0210CE1C             ; 020DF7E4 8cb500eb
	cmp      r0, #0                   ; 020DF7E8 000050e3
	beq      .loc_020DF828            ; 020DF7EC 0d00000a
	mov      r0, sl                   ; 020DF7F0 0a00a0e1
	bl       Sub_0210CF30             ; 020DF7F4 cdb500eb
	cmp      r0, #0                   ; 020DF7F8 000050e3
	bge      .loc_020DF80C            ; 020DF7FC 020000aa
.loc_020DF800:
	mov      r0, r4                   ; 020DF800 0400a0e1
	mov      r1, #0x1c                ; 020DF804 1c10a0e3
	b        .loc_020DF874            ; 020DF808 190000ea
.loc_020DF80C:
	mov      r0, sl                   ; 020DF80C 0a00a0e1
	bl       Sub_0210CF30             ; 020DF810 c6b500eb
	add      r0, r0, #0x13            ; 020DF814 130080e2
	lsl      r0, r0, #0x10            ; 020DF818 0008a0e1
	asr      r1, r0, #0x10            ; 020DF81C 4018a0e1
	mov      r0, r4                   ; 020DF820 0400a0e1
	b        .loc_020DF874            ; 020DF824 120000ea
.loc_020DF828:
	b        .loc_020DF86C            ; 020DF828 0f0000ea
.loc_020DF82C:
	ldr      r0, [sp, #0x14]          ; 020DF82C 14009de5
	cmp      sl, r0                   ; 020DF830 00005ae1
	blt      .loc_020DF878            ; 020DF834 0f0000ba
	ldr      r0, [pc, #0x124]         ; 020DF838 24019fe5
	cmp      sl, r0                   ; 020DF83C 00005ae1
	bgt      .loc_020DF878            ; 020DF840 0c0000ca
	mov      r0, sl                   ; 020DF844 0a00a0e1
	bl       Sub_0210CE1C             ; 020DF848 73b500eb
	cmp      r0, #0                   ; 020DF84C 000050e3
	beq      .loc_020DF86C            ; 020DF850 0500000a
	mov      r0, sl                   ; 020DF854 0a00a0e1
	bl       Sub_0210CF30             ; 020DF858 b4b500eb
	cmp      r0, #0                   ; 020DF85C 000050e3
	bge      .loc_020DF868            ; 020DF860 000000aa
	b        .loc_020DF800            ; 020DF864 e5ffffea
.loc_020DF868:
	b        .loc_020DF80C            ; 020DF868 e7ffffea
.loc_020DF86C:
	mov      r0, r4                   ; 020DF86C 0400a0e1
	mov      r1, #0x1d                ; 020DF870 1d10a0e3
.loc_020DF874:
	bl       Sub_0209320C             ; 020DF874 64cefeeb
.loc_020DF878:
	mov      r0, sb                   ; 020DF878 0900a0e1
	mov      r1, r7                   ; 020DF87C 0710a0e1
	bl       Sub_0209327C             ; 020DF880 7dcefeeb
	mov      r0, #1                   ; 020DF884 0100a0e3
	mov      r1, r7                   ; 020DF888 0710a0e1
	bl       Sub_0209327C             ; 020DF88C 7acefeeb
	mov      r0, r8                   ; 020DF890 0800a0e1
	mov      r1, r7                   ; 020DF894 0710a0e1
	bl       Sub_0209327C             ; 020DF898 77cefeeb
	mov      r0, #0x40                ; 020DF89C 4000a0e3
	mov      r1, #1                   ; 020DF8A0 0110a0e3
	bl       Sub_02093938             ; 020DF8A4 23d0feeb
	mov      r0, r7                   ; 020DF8A8 0700a0e1
	mov      r1, sb                   ; 020DF8AC 0910a0e1
	bl       Sub_02093938             ; 020DF8B0 20d0feeb
	b        .loc_020DF940            ; 020DF8B4 210000ea
.loc_020DF8B8:
	mov      r0, #0x18                ; 020DF8B8 1800a0e3
	smulbb   sl, r4, r0               ; 020DF8BC 84006ae1
	str      r0, [sp]                 ; 020DF8C0 00008de5
	ldr      r0, [r1, #0x2d8]         ; 020DF8C4 d80291e5
	add      r1, r1, #0x1b0           ; 020DF8C8 1b1e81e2
	add      r3, r1, sl               ; 020DF8CC 0a3081e0
	ldrsh    r1, [sp, #0x1a]          ; 020DF8D0 fa11dde1
	mov      r2, #5                   ; 020DF8D4 0520a0e3
	add      r1, r4, r1               ; 020DF8D8 011084e0
	add      r0, r0, r1, lsl #4       ; 020DF8DC 010280e0
	ldr      r0, [r0, #0xc]           ; 020DF8E0 0c0090e5
	asr      r1, r0, #0x1f            ; 020DF8E4 c01fa0e1
	bl       NumberToText             ; 020DF8E8 3216ffeb
	ldr      r1, [r6]                 ; 020DF8EC 001096e5
	mov      r0, r4                   ; 020DF8F0 0400a0e1
	add      r1, r1, #0x1b0           ; 020DF8F4 1b1e81e2
	add      r1, r1, sl               ; 020DF8F8 0a1081e0
	str      r1, [sp]                 ; 020DF8FC 00108de5
	mov      r1, r8                   ; 020DF900 0810a0e1
	mov      r2, #0xa8                ; 020DF904 a820a0e3
	mov      r3, sb                   ; 020DF908 0930a0e1
	bl       Sub_02093398             ; 020DF90C a1cefeeb
	ldr      r1, [sp, #4]             ; 020DF910 04109de5
	mov      r0, r4                   ; 020DF914 0400a0e1
	bl       Sub_0209320C             ; 020DF918 3bcefeeb
	mov      r0, #0x80                ; 020DF91C 8000a0e3
	mov      r1, #0xb8                ; 020DF920 b810a0e3
	bl       Sub_0209376C             ; 020DF924 90cffeeb
	mov      r0, #0x40                ; 020DF928 4000a0e3
	mov      r1, sb                   ; 020DF92C 0910a0e1
	bl       Sub_02093938             ; 020DF930 00d0feeb
	mov      r0, #0x80                ; 020DF934 8000a0e3
	mov      r1, #1                   ; 020DF938 0110a0e3
	bl       Sub_02093938             ; 020DF93C fdcffeeb
.loc_020DF940:
	add      r0, r4, #1               ; 020DF940 010084e2
	lsl      r0, r0, #0x10            ; 020DF944 0008a0e1
	asr      r4, r0, #0x10            ; 020DF948 4048a0e1
	ldrsh    r1, [sp, #0x1c]          ; 020DF94C fc11dde1
	cmp      r1, r0, asr #16          ; 020DF950 400851e1
	bgt      .loc_020DF694            ; 020DF954 4effffca
	add      sp, sp, #0x20            ; 020DF958 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DF95C f88fbde8
	.word    0x0223B3B0          ; 020DF960
	.word    0x0000021A          ; 020DF964
	.word    0x0215AEA4          ; 020DF968
	.word    0x0215AEA8          ; 020DF96C


Sub_020DF970::
; General logic (not yet identified)
; arm at 0x020DF970, 0x48 bytes
; calls: Sub_02090830, Sub_02090ED8, Sub_02091840
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020DF970 08402de9
	cmp      r0, #0x18                ; 020DF974 180050e3
	blt      .loc_020DF990            ; 020DF978 040000ba
	cmp      r0, #0xe1                ; 020DF97C e10050e3
	bgt      .loc_020DF990            ; 020DF980 020000ca
	mov      r1, #3                   ; 020DF984 0310a0e3
	bl       Sub_02090830             ; 020DF988 a8c3feeb
	pop      {r3, pc}                 ; 020DF98C 0880bde8
.loc_020DF990:
	cmp      r0, #0                   ; 020DF990 000050e3
	blt      .loc_020DF9AC            ; 020DF994 040000ba
	cmp      r0, #0x17                ; 020DF998 170050e3
	bgt      .loc_020DF9AC            ; 020DF99C 020000ca
	mov      r1, #3                   ; 020DF9A0 0310a0e3
	bl       Sub_02090ED8             ; 020DF9A4 4bc5feeb
	pop      {r3, pc}                 ; 020DF9A8 0880bde8
.loc_020DF9AC:
	mov      r1, #3                   ; 020DF9AC 0310a0e3
	bl       Sub_02091840             ; 020DF9B0 a2c7feeb
	pop      {r3, pc}                 ; 020DF9B4 0880bde8


Sub_020DF9B8::
; Contains a loop
; arm at 0x020DF9B8, 0x110 bytes
; calls: Sub_02092E88, MsgCopyStringPack1, Sub_02092ECC, Sub_02092EF8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DF9B8 f84f2de9
	sub      sp, sp, #0x48            ; 020DF9BC 48d04de2
	ldr      r0, [pc, #0xf0]          ; 020DF9C0 f0009fe5
	bl       Sub_02092E88             ; 020DF9C4 2fcdfeeb
	ldr      r0, [pc, #0xec]          ; 020DF9C8 ec009fe5
	mov      sl, #0                   ; 020DF9CC 00a0a0e3
	ldr      r0, [r0]                 ; 020DF9D0 000090e5
	mov      r2, sl                   ; 020DF9D4 0a20a0e1
	ldr      r4, [r0, #0x2d8]         ; 020DF9D8 d84290e5
.loc_020DF9DC:
	add      r1, r4, r2, lsl #4       ; 020DF9DC 021284e0
	ldrsh    r1, [r1, #0x88]          ; 020DF9E0 f818d1e1
	cmp      r1, #0                   ; 020DF9E4 000051e3
	blt      .loc_020DFA0C            ; 020DF9E8 070000ba
	add      r1, r2, #1               ; 020DF9EC 011082e2
	add      r3, sl, #1               ; 020DF9F0 01308ae2
	lsl      r2, r1, #0x10            ; 020DF9F4 0128a0e1
	lsl      r1, r3, #0x10            ; 020DF9F8 0318a0e1
	asr      r2, r2, #0x10            ; 020DF9FC 4228a0e1
	cmp      r2, #8                   ; 020DFA00 080052e3
	asr      sl, r1, #0x10            ; 020DFA04 41a8a0e1
	blt      .loc_020DF9DC            ; 020DFA08 f3ffffba
.loc_020DFA0C:
	; func pointer
	ldr      r8, [pc, #0xac]          ; 020DFA0C ac809fe5
	mov      sb, #0                   ; 020DFA10 0090a0e3
	mov      lr, #1                   ; 020DFA14 01e0a0e3
	mov      r7, #2                   ; 020DFA18 0270a0e3
	mov      r5, #5                   ; 020DFA1C 0550a0e3
	ldr      r6, [pc, #0x90]          ; 020DFA20 90609fe5
	ldr      fp, [pc, #0x98]          ; 020DFA24 98b09fe5
	mov      r4, #0x40                ; 020DFA28 4040a0e3
	mov      ip, #3                   ; 020DFA2C 03c0a0e3
	mov      r3, #9                   ; 020DFA30 0930a0e3
	add      r1, r0, #0x180           ; 020DFA34 061d80e2
	mov      r0, #0x3d                ; 020DFA38 3d00a0e3
	mov      r2, #7                   ; 020DFA3C 0720a0e3
	str      r8, [sp, #4]             ; 020DFA40 04808de5
	str      sb, [sp]                 ; 020DFA44 00908de5
	str      sb, [sp, #8]             ; 020DFA48 08908de5
	str      sb, [sp, #0x10]          ; 020DFA4C 10908de5
	str      r7, [sp, #0x14]          ; 020DFA50 14708de5
	strh     r6, [sp, #0x18]          ; 020DFA54 b861cde1
	strh     r5, [sp, #0x1a]          ; 020DFA58 ba51cde1
	strh     sb, [sp, #0x1c]          ; 020DFA5C bc91cde1
	strh     r4, [sp, #0x1e]          ; 020DFA60 be41cde1
	strh     lr, [sp, #0x20]          ; 020DFA64 b0e2cde1
	strh     sl, [sp, #0x22]          ; 020DFA68 b2a2cde1
	strh     lr, [sp, #0x24]          ; 020DFA6C b4e2cde1
	strh     sb, [sp, #0x28]          ; 020DFA70 b892cde1
	strh     sb, [sp, #0x2a]          ; 020DFA74 ba92cde1
	strh     ip, [sp, #0x26]          ; 020DFA78 b6c2cde1
	strh     r5, [sp, #0x2c]          ; 020DFA7C bc52cde1
	strh     lr, [sp, #0x34]          ; 020DFA80 b4e3cde1
	strh     r3, [sp, #0x36]          ; 020DFA84 b633cde1
	strh     r7, [sp, #0x38]          ; 020DFA88 b873cde1
	str      fp, [sp, #0x30]          ; 020DFA8C 30b08de5
	bl       MsgCopyStringPack1       ; 020DFA90 b7aeffeb
	ldr      r1, [pc, #0x20]          ; 020DFA94 20109fe5
	add      r0, sp, #0               ; 020DFA98 00008de2
	ldr      r1, [r1]                 ; 020DFA9C 001091e5
	add      r1, r1, #0x180           ; 020DFAA0 061d81e2
	str      r1, [sp, #0x3c]          ; 020DFAA4 3c108de5
	bl       Sub_02092ECC             ; 020DFAA8 07cdfeeb
	bl       Sub_02092EF8             ; 020DFAAC 11cdfeeb
	add      sp, sp, #0x48            ; 020DFAB0 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DFAB4 f88fbde8
	.word    0x00000203          ; 020DFAB8
	.word    0x0223B3B0          ; 020DFABC
	; func pointer -> Sub_020DFAC8
	.word    0x020DFAC8          ; 020DFAC0
	.word    0x00019200          ; 020DFAC4


Sub_020DFAC8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020DFAC8, 0x290 bytes
; calls: Sub_0209310C, MiCpuFill8, SaveDigimonFindSlot, SaveDigimonGet, Sub_02093398, ItemGetRecord, MsgGetStringBank7, Sub_0209320C ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DFAC8 f04f2de9
	sub      sp, sp, #0xc             ; 020DFACC 0cd04de2
	add      r0, sp, #8               ; 020DFAD0 08008de2
	add      r1, sp, #6               ; 020DFAD4 06108de2
	add      r2, sp, #4               ; 020DFAD8 04208de2
	bl       Sub_0209310C             ; 020DFADC 8acdfeeb
	mov      r6, #0                   ; 020DFAE0 0060a0e3
	mov      r5, #0x18                ; 020DFAE4 1850a0e3
	ldr      sb, [pc, #0x25c]         ; 020DFAE8 5c929fe5
	mov      r4, r6                   ; 020DFAEC 0640a0e1
	mov      r8, r5                   ; 020DFAF0 0580a0e1
.loc_020DFAF4:
	ldr      r0, [sb]                 ; 020DFAF4 000099e5
	smulbb   r7, r6, r8               ; 020DFAF8 860867e1
	add      r0, r0, #0x1b0           ; 020DFAFC 1b0e80e2
	mov      r1, r4                   ; 020DFB00 0410a0e1
	mov      r2, r5                   ; 020DFB04 0520a0e1
	add      r0, r0, r7               ; 020DFB08 070080e0
	bl       MiCpuFill8               ; 020DFB0C 1da1fceb
	ldr      r0, [sb]                 ; 020DFB10 000099e5
	mov      r1, r4                   ; 020DFB14 0410a0e1
	add      r0, r0, #0x240           ; 020DFB18 090d80e2
	mov      r2, r5                   ; 020DFB1C 0520a0e1
	add      r0, r0, r7               ; 020DFB20 070080e0
	bl       MiCpuFill8               ; 020DFB24 17a1fceb
	add      r0, r6, #1               ; 020DFB28 010086e2
	lsl      r0, r0, #0x10            ; 020DFB2C 0008a0e1
	asr      r6, r0, #0x10            ; 020DFB30 4068a0e1
	cmp      r6, #6                   ; 020DFB34 060056e3
	blt      .loc_020DFAF4            ; 020DFB38 edffffba
	ldrsh    r0, [sp, #8]             ; 020DFB3C f800dde1
	cmp      r0, #0                   ; 020DFB40 000050e3
	addle    sp, sp, #0xc             ; 020DFB44 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DFB48 f08fbdd8
	ldr      r5, [pc, #0x1f8]         ; 020DFB4C f8519fe5
	mov      r7, #2                   ; 020DFB50 0270a0e3
	mov      fp, #0x80                ; 020DFB54 80b0a0e3
	mvn      r6, #0                   ; 020DFB58 0060e0e3
	mov      sb, #0                   ; 020DFB5C 0090a0e3
	mov      r8, #1                   ; 020DFB60 0180a0e3
.loc_020DFB64:
	ldr      r1, [r5]                 ; 020DFB64 001095e5
	ldrsh    r0, [sp, #6]             ; 020DFB68 f600dde1
	ldr      r1, [r1, #0x2d8]         ; 020DFB6C d81291e5
	add      r0, r4, r0               ; 020DFB70 000084e0
	add      r1, r1, r0, lsl #4       ; 020DFB74 001281e0
	ldrsh    sl, [r1, #0x88]          ; 020DFB78 f8a8d1e1
	ldr      r0, [r1, #0x80]          ; 020DFB7C 800091e5
	ldr      r1, [r1, #0x84]          ; 020DFB80 841091e5
	bl       SaveDigimonFindSlot      ; 020DFB84 9d38ffeb
	bl       SaveDigimonGet           ; 020DFB88 b538ffeb
	add      r0, r0, #0xe             ; 020DFB8C 0e0080e2
	str      r0, [sp]                 ; 020DFB90 00008de5
	mov      r0, r4                   ; 020DFB94 0400a0e1
	mov      r1, sb                   ; 020DFB98 0910a0e1
	mov      r2, #8                   ; 020DFB9C 0820a0e3
	mov      r3, sb                   ; 020DFBA0 0930a0e1
	bl       Sub_02093398             ; 020DFBA4 fbcdfeeb
	; ptr 0x0215AEBC
	ldr      r0, [pc, #0x1a0]         ; 020DFBA8 a0019fe5
	mov      r1, r8                   ; 020DFBAC 0810a0e1
	str      r0, [sp]                 ; 020DFBB0 00008de5
	mov      r0, r4                   ; 020DFBB4 0400a0e1
	mov      r2, #0x40                ; 020DFBB8 4020a0e3
	mov      r3, sb                   ; 020DFBBC 0930a0e1
	bl       Sub_02093398             ; 020DFBC0 f4cdfeeb
	ldr      r1, [r5]                 ; 020DFBC4 001095e5
	add      r0, r1, #0x200           ; 020DFBC8 020c81e2
	ldrsh    r0, [r0, #0xd6]          ; 020DFBCC f60dd0e1
	cmp      r0, #0                   ; 020DFBD0 000050e3
	bne      .loc_020DFC50            ; 020DFBD4 1d00001a
	mov      r0, sl                   ; 020DFBD8 0a00a0e1
	bl       ItemGetRecord            ; 020DFBDC 4033ffeb
	ldrsh    r0, [r0, #4]             ; 020DFBE0 f400d0e1
	bl       MsgGetStringBank7        ; 020DFBE4 229a00eb
	str      r0, [sp]                 ; 020DFBE8 00008de5
	mov      r0, r4                   ; 020DFBEC 0400a0e1
	mov      r1, #2                   ; 020DFBF0 0210a0e3
	mov      r2, #0x88                ; 020DFBF4 8820a0e3
	mov      r3, sb                   ; 020DFBF8 0930a0e1
	bl       Sub_02093398             ; 020DFBFC e5cdfeeb
	; ptr 0x0215AEC0
	ldr      r0, [pc, #0x14c]         ; 020DFC00 4c019fe5
	mov      r1, #3                   ; 020DFC04 0310a0e3
	str      r0, [sp]                 ; 020DFC08 00008de5
	mov      r0, r4                   ; 020DFC0C 0400a0e1
	mov      r2, #0xa8                ; 020DFC10 a820a0e3
	mov      r3, sb                   ; 020DFC14 0930a0e1
	bl       Sub_02093398             ; 020DFC18 decdfeeb
	mov      r0, sl                   ; 020DFC1C 0a00a0e1
	bl       ItemGetRecord            ; 020DFC20 2f33ffeb
	ldr      r1, [r0, #0xc]           ; 020DFC24 0c1090e5
	mov      r0, r4                   ; 020DFC28 0400a0e1
	ldrsh    r1, [r1]                 ; 020DFC2C f010d1e1
	bl       Sub_0209320C             ; 020DFC30 75cdfeeb
	mov      r0, #0x200               ; 020DFC34 020ca0e3
	mov      r1, r8                   ; 020DFC38 0810a0e1
	bl       Sub_02093938             ; 020DFC3C 3dcffeeb
	mov      r0, #0x400               ; 020DFC40 010ba0e3
	mov      r1, sb                   ; 020DFC44 0910a0e1
	bl       Sub_02093938             ; 020DFC48 3acffeeb
	b        .loc_020DFD2C            ; 020DFC4C 360000ea
.loc_020DFC50:
	ldrsh    r3, [sp, #6]             ; 020DFC50 f630dde1
	mov      r0, #0x18                ; 020DFC54 1800a0e3
	smulbb   sl, r4, r0               ; 020DFC58 84006ae1
	ldr      r0, [r1, #0x2d8]         ; 020DFC5C d80291e5
	add      r3, r4, r3               ; 020DFC60 033084e0
	add      r0, r0, r3, lsl #4       ; 020DFC64 030280e0
	ldrsh    r0, [r0, #0x8a]          ; 020DFC68 fa08d0e1
	add      r1, r1, #0x1b0           ; 020DFC6C 1b1e81e2
	add      r1, r1, sl               ; 020DFC70 0a1081e0
	mov      r2, r7                   ; 020DFC74 0720a0e1
	add      r0, r0, #0x50            ; 020DFC78 500080e2
	bl       MsgCopyStringPack1       ; 020DFC7C 3caeffeb
	ldr      r1, [r5]                 ; 020DFC80 001095e5
	mov      r0, r4                   ; 020DFC84 0400a0e1
	add      r1, r1, #0x1b0           ; 020DFC88 1b1e81e2
	add      r1, r1, sl               ; 020DFC8C 0a1081e0
	str      r1, [sp]                 ; 020DFC90 00108de5
	mov      r1, r7                   ; 020DFC94 0710a0e1
	mov      r2, fp                   ; 020DFC98 0b20a0e1
	mov      r3, sb                   ; 020DFC9C 0930a0e1
	bl       Sub_02093398             ; 020DFCA0 bccdfeeb
	ldr      r1, [r5]                 ; 020DFCA4 001095e5
	mov      r0, #0x18                ; 020DFCA8 1800a0e3
	str      r0, [sp]                 ; 020DFCAC 00008de5
	ldr      r0, [r1, #0x2d8]         ; 020DFCB0 d80291e5
	add      r1, r1, #0x240           ; 020DFCB4 091d81e2
	add      r3, r1, sl               ; 020DFCB8 0a3081e0
	ldrsh    r1, [sp, #6]             ; 020DFCBC f610dde1
	mov      r2, #4                   ; 020DFCC0 0420a0e3
	add      r1, r4, r1               ; 020DFCC4 011084e0
	add      r0, r0, r1, lsl #4       ; 020DFCC8 010280e0
	ldrsh    r0, [r0, #0x8c]          ; 020DFCCC fc08d0e1
	asr      r1, r0, #0x1f            ; 020DFCD0 c01fa0e1
	bl       NumberToText             ; 020DFCD4 3715ffeb
	ldr      r1, [r5]                 ; 020DFCD8 001095e5
	mov      r0, r4                   ; 020DFCDC 0400a0e1
	add      r1, r1, #0x240           ; 020DFCE0 091d81e2
	add      r1, r1, sl               ; 020DFCE4 0a1081e0
	str      r1, [sp]                 ; 020DFCE8 00108de5
	mov      r1, #3                   ; 020DFCEC 0310a0e3
	mov      r2, #0xb8                ; 020DFCF0 b820a0e3
	mov      r3, sb                   ; 020DFCF4 0930a0e1
	bl       Sub_02093398             ; 020DFCF8 a6cdfeeb
	mov      r0, r4                   ; 020DFCFC 0400a0e1
	mov      r1, r6                   ; 020DFD00 0610a0e1
	bl       Sub_0209320C             ; 020DFD04 40cdfeeb
	mov      r0, fp                   ; 020DFD08 0b00a0e1
	mov      r1, #0xb8                ; 020DFD0C b810a0e3
	bl       Sub_0209376C             ; 020DFD10 95cefeeb
	mov      r0, #0x200               ; 020DFD14 020ca0e3
	mov      r1, sb                   ; 020DFD18 0910a0e1
	bl       Sub_02093938             ; 020DFD1C 05cffeeb
	mov      r0, #0x400               ; 020DFD20 010ba0e3
	mov      r1, r8                   ; 020DFD24 0810a0e1
	bl       Sub_02093938             ; 020DFD28 02cffeeb
.loc_020DFD2C:
	add      r0, r4, #1               ; 020DFD2C 010084e2
	lsl      r0, r0, #0x10            ; 020DFD30 0008a0e1
	asr      r4, r0, #0x10            ; 020DFD34 4048a0e1
	ldrsh    r1, [sp, #8]             ; 020DFD38 f810dde1
	cmp      r1, r0, asr #16          ; 020DFD3C 400851e1
	bgt      .loc_020DFB64            ; 020DFD40 87ffffca
	add      sp, sp, #0xc             ; 020DFD44 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DFD48 f08fbde8
	.word    0x0223B3B0          ; 020DFD4C
	.word    0x0215AEBC          ; 020DFD50
	.word    0x0215AEC0          ; 020DFD54


Sub_020DFD58::
; Leaf function (calls nothing)
; arm at 0x020DFD58, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 020DFD58 0c109fe5
	ldr      r1, [r1]                 ; 020DFD5C 001091e5
	add      r1, r1, #0x200           ; 020DFD60 021c81e2
	strh     r0, [r1, #0xd6]          ; 020DFD64 b60dc1e1
	bx       lr                       ; 020DFD68 1eff2fe1
	.word    0x0223B3B0          ; 020DFD6C


Sub_020DFD70::
; Leaf function (calls nothing)
; arm at 0x020DFD70, 0x28 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #4                   ; 020DFD70 040050e3
	movhs    r0, #0                   ; 020DFD74 0000a023
	bxhs     lr                       ; 020DFD78 1eff2f21
	ldr      r1, [pc, #0x10]          ; 020DFD7C 10109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020DFD80 000191e7
	ldr      r1, [r0, #0x50]          ; 020DFD84 501090e5
	cmp      r1, #0                   ; 020DFD88 000051e3
	movne    r0, #0                   ; 020DFD8C 0000a013
	bx       lr                       ; 020DFD90 1eff2fe1
	.word    0x0223B3B4          ; 020DFD94


Sub_020DFD98::
; Leaf function (calls nothing)
; arm at 0x020DFD98, 0x2C bytes
; called from 8 known site(s)
	.arm
	cmp      r0, #4                   ; 020DFD98 040050e3
	movhs    r0, #0                   ; 020DFD9C 0000a023
	bxhs     lr                       ; 020DFDA0 1eff2f21
	ldr      r1, [pc, #0x14]          ; 020DFDA4 14109fe5
	ldr      r1, [r1, r0, lsl #2]     ; 020DFDA8 001191e7
	ldr      r0, [r1, #0x50]          ; 020DFDAC 500091e5
	cmp      r0, #0                   ; 020DFDB0 000050e3
	movne    r0, #0                   ; 020DFDB4 0000a013
	addeq    r0, r1, #0x1c            ; 020DFDB8 1c008102
	bx       lr                       ; 020DFDBC 1eff2fe1
	.word    0x0223B3B4          ; 020DFDC0


Strlen_020DFDC4::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020DFDC4, 0x2C bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x20]          ; 020DFDC4 20209fe5
	mov      r0, #0                   ; 020DFDC8 0000a0e3
.loc_020DFDCC:
	ldr      r1, [r2, r0, lsl #2]     ; 020DFDCC 001192e7
	cmp      r1, #0                   ; 020DFDD0 000051e3
	bxeq     lr                       ; 020DFDD4 1eff2f01
	add      r0, r0, #1               ; 020DFDD8 010080e2
	cmp      r0, #4                   ; 020DFDDC 040050e3
	blt      .loc_020DFDCC            ; 020DFDE0 f9ffffba
	mvn      r0, #0                   ; 020DFDE4 0000e0e3
	bx       lr                       ; 020DFDE8 1eff2fe1
	.word    0x0223B3B4          ; 020DFDEC


Sub_020DFDF0::
; Leaf function (calls nothing)
; arm at 0x020DFDF0, 0x1C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #4                   ; 020DFDF0 040050e3
	ldrlo    r2, [pc, #0xc]           ; 020DFDF4 0c209f35
	movhs    r0, #0                   ; 020DFDF8 0000a023
	strlo    r1, [r2, r0, lsl #2]     ; 020DFDFC 00118237
	movlo    r0, #1                   ; 020DFE00 0100a033
	bx       lr                       ; 020DFE04 1eff2fe1
	.word    0x0223B3B4          ; 020DFE08


Memcpy_020DFE0C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020DFE0C, 0x38 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x2c]          ; 020DFE0C 2c209fe5
	mov      r3, #0                   ; 020DFE10 0030a0e3
.loc_020DFE14:
	ldr      r1, [r2, r3, lsl #2]     ; 020DFE14 031192e7
	cmp      r1, r0                   ; 020DFE18 000051e1
	moveq    r0, #0                   ; 020DFE1C 0000a003
	streq    r0, [r2, r3, lsl #2]     ; 020DFE20 03018207
	moveq    r0, #1                   ; 020DFE24 0100a003
	bxeq     lr                       ; 020DFE28 1eff2f01
	add      r3, r3, #1               ; 020DFE2C 013083e2
	cmp      r3, #4                   ; 020DFE30 040053e3
	blt      .loc_020DFE14            ; 020DFE34 f6ffffba
	mov      r0, #0                   ; 020DFE38 0000a0e3
	bx       lr                       ; 020DFE3C 1eff2fe1
	.word    0x0223B3B4          ; 020DFE40


Sub_020DFE44::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DFE44, 0x2C bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #0                   ; 020DFE44 000051e3
	blt      .loc_020DFE58            ; 020DFE48 020000ba
	ldrsh    r2, [r0, #4]             ; 020DFE4C f420d0e1
	cmp      r1, r2                   ; 020DFE50 020051e1
	blt      .loc_020DFE60            ; 020DFE54 010000ba
.loc_020DFE58:
	mov      r0, #0                   ; 020DFE58 0000a0e3
	bx       lr                       ; 020DFE5C 1eff2fe1
.loc_020DFE60:
	ldr      r2, [r0, #0xc]           ; 020DFE60 0c2090e5
	mov      r0, #0x28                ; 020DFE64 2800a0e3
	mla      r0, r1, r0, r2           ; 020DFE68 912020e0
	bx       lr                       ; 020DFE6C 1eff2fe1


Memcpy_020DFE70::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020DFE70, 0x28 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	mov      r2, #0                   ; 020DFE70 0020a0e3
	ldr      r0, [pc, #0x18]          ; 020DFE74 18009fe5
	mov      r1, r2                   ; 020DFE78 0210a0e1
.loc_020DFE7C:
	str      r1, [r0, r2, lsl #2]     ; 020DFE7C 021180e7
	add      r2, r2, #1               ; 020DFE80 012082e2
	cmp      r2, #4                   ; 020DFE84 040052e3
	blt      .loc_020DFE7C            ; 020DFE88 fbffffba
	mov      r0, #1                   ; 020DFE8C 0100a0e3
	bx       lr                       ; 020DFE90 1eff2fe1
	.word    0x0223B3B4          ; 020DFE94


Thunk_020DFE98::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DFE98, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #1                   ; 020DFE98 0100a0e3
	bx       lr                       ; 020DFE9C 1eff2fe1


Thunk_020DFEA0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DFEA0, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020DFEA0 00c09fe5
	bx       ip                       ; 020DFEA4 1cff2fe1
	; func pointer -> Thunk_020DFE98
	.word    0x020DFE98          ; 020DFEA8


Sub_020DFEAC::
; General logic (not yet identified)
; arm at 0x020DFEAC, 0x8C bytes
; calls: Strlen_020DFDC4, TaskCreate, Sub_020E0320, Sub_020DFDF0
; called from 12 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020DFEAC f8432de9
	sub      sp, sp, #8               ; 020DFEB0 08d04de2
	mov      r8, r0                   ; 020DFEB4 0080a0e1
	mov      r7, r1                   ; 020DFEB8 0170a0e1
	mov      r6, r2                   ; 020DFEBC 0260a0e1
	mov      sb, r3                   ; 020DFEC0 0390a0e1
	bl       Strlen_020DFDC4          ; 020DFEC4 beffffeb
	movs     r5, r0                   ; 020DFEC8 0050b0e1
	addmi    sp, sp, #8               ; 020DFECC 08d08d42
	mvnmi    r0, #0                   ; 020DFED0 0000e043
	popmi    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020DFED4 f883bd48
	; func pointer
	ldr      r0, [pc, #0x54]          ; 020DFED8 54009fe5
	mov      r1, #0x200               ; 020DFEDC 021ca0e3
	bl       TaskCreate               ; 020DFEE0 5164feeb
	ldr      ip, [sp, #0x28]          ; 020DFEE4 28c09de5
	mov      r4, r0                   ; 020DFEE8 0040a0e1
	and      r0, sb, #0xff            ; 020DFEEC ff0009e2
	lsl      r3, r6, #0x10            ; 020DFEF0 0638a0e1
	mov      r1, r8                   ; 020DFEF4 0810a0e1
	mov      r2, r7                   ; 020DFEF8 0720a0e1
	str      r0, [sp]                 ; 020DFEFC 00008de5
	and      r6, ip, #0xff            ; 020DFF00 ff600ce2
	add      r0, r4, #0x1c            ; 020DFF04 1c0084e2
	asr      r3, r3, #0x10            ; 020DFF08 4338a0e1
	str      r6, [sp, #4]             ; 020DFF0C 04608de5
	bl       Sub_020E0320             ; 020DFF10 020100eb
	mov      r2, #0                   ; 020DFF14 0020a0e3
	mov      r0, r5                   ; 020DFF18 0500a0e1
	mov      r1, r4                   ; 020DFF1C 0410a0e1
	str      r2, [r4, #0x50]          ; 020DFF20 502084e5
	bl       Sub_020DFDF0             ; 020DFF24 b1ffffeb
	mov      r0, r5                   ; 020DFF28 0500a0e1
	add      sp, sp, #8               ; 020DFF2C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020DFF30 f883bde8
	; func pointer -> Sub_020E030C
	.word    0x020E030C          ; 020DFF34


Sub_020DFF38::
; General logic (not yet identified)
; arm at 0x020DFF38, 0x20 bytes
; calls: Sub_020DFD98
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 020DFF38 10402de9
	mov      r4, r1                   ; 020DFF3C 0140a0e1
	bl       Sub_020DFD98             ; 020DFF40 94ffffeb
	cmp      r0, #0                   ; 020DFF44 000050e3
	moveq    r0, #0                   ; 020DFF48 0000a003
	strne    r4, [r0, #8]             ; 020DFF4C 08408015
	movne    r0, #1                   ; 020DFF50 0100a013
	pop      {r4, pc}                 ; 020DFF54 1080bde8


Sub_020DFF58::
; Contains a loop
; arm at 0x020DFF58, 0x80 bytes
; calls: Sub_020DFD98, Sub_020E0640
; called from 9 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020DFF58 70402de9
	mov      r5, r1                   ; 020DFF5C 0150a0e1
	bl       Sub_020DFD98             ; 020DFF60 8cffffeb
	movs     r6, r0                   ; 020DFF64 0060b0e1
	moveq    r0, #0                   ; 020DFF68 0000a003
	popeq    {r4, r5, r6, pc}         ; 020DFF6C 7080bd08
	ldr      r0, [r6, #8]             ; 020DFF70 080096e5
	mov      r4, #0                   ; 020DFF74 0040a0e3
	strh     r4, [r6, #0x30]          ; 020DFF78 b043c6e1
	mov      r1, r5                   ; 020DFF7C 0510a0e1
	strh     r4, [r6, #0x32]          ; 020DFF80 b243c6e1
	bl       Sub_020E0640             ; 020DFF84 ad0100eb
	movs     r1, r0                   ; 020DFF88 0010b0e1
	moveq    r0, r4                   ; 020DFF8C 0400a001
	popeq    {r4, r5, r6, pc}         ; 020DFF90 7080bd08
	cmp      r1, #0                   ; 020DFF94 000051e3
	beq      .loc_020DFFCC            ; 020DFF98 0b00000a
	; ptr 0x02143D44
	ldr      r5, [pc, #0x30]          ; 020DFF9C 30509fe5
.loc_020DFFA0:
	ldrsh    r0, [r1]                 ; 020DFFA0 f000d1e1
	add      r0, r5, r0, lsl #3       ; 020DFFA4 800185e0
	ldr      r2, [r0, #4]             ; 020DFFA8 042090e5
	cmp      r2, #0                   ; 020DFFAC 000052e3
	moveq    r1, r4                   ; 020DFFB0 0410a001
	beq      .loc_020DFFC4            ; 020DFFB4 0200000a
	mov      r0, r6                   ; 020DFFB8 0600a0e1
	blx      r2                       ; 020DFFBC 32ff2fe1
	mov      r1, r0                   ; 020DFFC0 0010a0e1
.loc_020DFFC4:
	cmp      r1, #0                   ; 020DFFC4 000051e3
	bne      .loc_020DFFA0            ; 020DFFC8 f4ffff1a
.loc_020DFFCC:
	mov      r0, #1                   ; 020DFFCC 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020DFFD0 7080bde8
	.word    0x02143D44          ; 020DFFD4


Sub_020DFFD8::
; General logic (not yet identified)
; arm at 0x020DFFD8, 0x3C bytes
; calls: Sub_020DFD70, Sub_020E04C4, Memcpy_020DFE0C, TaskDelete
; called from 12 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020DFFD8 38402de9
	bl       Sub_020DFD70             ; 020DFFDC 63ffffeb
	movs     r5, r0                   ; 020DFFE0 0050b0e1
	moveq    r0, #0                   ; 020DFFE4 0000a003
	popeq    {r3, r4, r5, pc}         ; 020DFFE8 3880bd08
	add      r0, r5, #0x1c            ; 020DFFEC 1c0085e2
	bl       Sub_020E04C4             ; 020DFFF0 330100eb
	mov      r4, #1                   ; 020DFFF4 0140a0e3
	mov      r0, r5                   ; 020DFFF8 0500a0e1
	str      r4, [r5, #0x50]          ; 020DFFFC 504085e5
	bl       Memcpy_020DFE0C          ; 020E0000 81ffffeb
	mov      r0, r5                   ; 020E0004 0500a0e1
	bl       TaskDelete               ; 020E0008 4264feeb
	mov      r0, r4                   ; 020E000C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020E0010 3880bde8


Sub_020E0014::
; General logic (not yet identified)
; arm at 0x020E0014, 0xDC bytes
; calls: Sub_020DFD98, Sub_020DFE44, ObjGetFlags, Sub_0208506C, Sub_02085674
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020E0014 f8402de9
	mov      r4, r1                   ; 020E0018 0140a0e1
	mov      r7, r2                   ; 020E001C 0270a0e1
	bl       Sub_020DFD98             ; 020E0020 5cffffeb
	cmp      r0, #0                   ; 020E0024 000050e3
	moveq    r0, #0                   ; 020E0028 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 020E002C f880bd08
	mov      r1, r4                   ; 020E0030 0410a0e1
	bl       Sub_020DFE44             ; 020E0034 82ffffeb
	movs     r4, r0                   ; 020E0038 0040b0e1
	moveq    r0, #0                   ; 020E003C 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 020E0040 f880bd08
	ldr      r0, [r4]                 ; 020E0044 000094e5
	mov      r5, #0                   ; 020E0048 0050a0e3
	bl       ObjGetFlags              ; 020E004C 2194feeb
	mov      r6, r0                   ; 020E0050 0060a0e1
	ldr      r0, [r4]                 ; 020E0054 000094e5
	bl       Sub_0208506C             ; 020E0058 0394feeb
	tst      r7, #1                   ; 020E005C 010017e3
	beq      .loc_020E006C            ; 020E0060 0100000a
	tst      r0, #2                   ; 020E0064 020010e3
	orrne    r5, r5, #1               ; 020E0068 01508513
.loc_020E006C:
	tst      r7, #2                   ; 020E006C 020017e3
	beq      .loc_020E007C            ; 020E0070 0100000a
	tst      r0, #2                   ; 020E0074 020010e3
	orreq    r5, r5, #2               ; 020E0078 02508503
.loc_020E007C:
	tst      r7, #4                   ; 020E007C 040017e3
	beq      .loc_020E0098            ; 020E0080 0400000a
	ldrsh    r0, [r4, #0x14]          ; 020E0084 f401d4e1
	tst      r6, #0x10                ; 020E0088 100016e3
	orrne    r5, r5, #4               ; 020E008C 04508513
	cmp      r0, #0                   ; 020E0090 000050e3
	orrge    r5, r5, #4               ; 020E0094 045085a3
.loc_020E0098:
	tst      r7, #8                   ; 020E0098 080017e3
	beq      .loc_020E00B4            ; 020E009C 0400000a
	ldrsh    r0, [r4, #0x16]          ; 020E00A0 f601d4e1
	tst      r6, #0x20                ; 020E00A4 200016e3
	orrne    r5, r5, #8               ; 020E00A8 08508513
	cmp      r0, #0                   ; 020E00AC 000050e3
	orrge    r5, r5, #8               ; 020E00B0 085085a3
.loc_020E00B4:
	tst      r7, #0x10                ; 020E00B4 100017e3
	ldrshne  r0, [r4, #0x18]          ; 020E00B8 f801d411
	cmpne    r0, #0                   ; 020E00BC 00005013
	bge      .loc_020E00E0            ; 020E00C0 060000aa
	tst      r6, #0x40                ; 020E00C4 400016e3
	bne      .loc_020E00DC            ; 020E00C8 0300001a
	ldr      r0, [r4]                 ; 020E00CC 000094e5
	bl       Sub_02085674             ; 020E00D0 6795feeb
	cmp      r0, #0                   ; 020E00D4 000050e3
	ble      .loc_020E00E0            ; 020E00D8 000000da
.loc_020E00DC:
	orr      r5, r5, #0x10            ; 020E00DC 105085e3
.loc_020E00E0:
	mov      r0, #1                   ; 020E00E0 0100a0e3
	cmp      r5, #0                   ; 020E00E4 000055e3
	moveq    r0, #0                   ; 020E00E8 0000a003
	pop      {r3, r4, r5, r6, r7, pc} ; 020E00EC f880bde8


CacheMpu_020E00F0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E00F0, 0x90 bytes, class: cache_mpu
; calls: Sub_020DFD98, CacheMpu_020852CC
; called from 12 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020E00F0 f8432de9
	mov      r8, r1                   ; 020E00F4 0180a0e1
	mov      r7, r2                   ; 020E00F8 0270a0e1
	mov      r6, r3                   ; 020E00FC 0360a0e1
	bl       Sub_020DFD98             ; 020E0100 24ffffeb
	movs     r4, r0                   ; 020E0104 0040b0e1
	mvneq    r0, #0                   ; 020E0108 0000e003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E010C f883bd08
	cmp      r8, #0                   ; 020E0110 000058e3
	ldrshlt  r5, [r4, #4]             ; 020E0114 f450d4b1
	movlt    r8, #0                   ; 020E0118 0080a0b3
	blt      .loc_020E013C            ; 020E011C 060000ba
	ldrsh    r0, [r4, #4]             ; 020E0120 f400d4e1
	cmp      r8, r0                   ; 020E0124 000058e1
	movge    r0, #0                   ; 020E0128 0000a0a3
	popge    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E012C f883bda8
	add      r0, r8, #1               ; 020E0130 010088e2
	lsl      r0, r0, #0x10            ; 020E0134 0008a0e1
	asr      r5, r0, #0x10            ; 020E0138 4058a0e1
.loc_020E013C:
	cmp      r8, r5                   ; 020E013C 050058e1
	bge      .loc_020E0178            ; 020E0140 0c0000aa
	mov      sb, #0x28                ; 020E0144 2890a0e3
.loc_020E0148:
	mul      r0, r8, sb               ; 020E0148 980900e0
	ldr      r2, [r4, #0xc]           ; 020E014C 0c2094e5
	mov      r1, r7                   ; 020E0150 0710a0e1
	ldr      r0, [r2, r0]             ; 020E0154 000092e7
	mov      r2, r6                   ; 020E0158 0620a0e1
	bl       CacheMpu_020852CC        ; 020E015C 5a94feeb
	cmp      r0, #0                   ; 020E0160 000050e3
	movne    r0, r8                   ; 020E0164 0800a011
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E0168 f883bd18
	add      r8, r8, #1               ; 020E016C 018088e2
	cmp      r8, r5                   ; 020E0170 050058e1
	blt      .loc_020E0148            ; 020E0174 f3ffffba
.loc_020E0178:
	mvn      r0, #0                   ; 020E0178 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E017C f883bde8


Sub_020E0180::
; General logic (not yet identified)
; arm at 0x020E0180, 0x2C bytes
; calls: Sub_020DFD98
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020E0180 10402de9
	mov      r4, r1                   ; 020E0184 0140a0e1
	bl       Sub_020DFD98             ; 020E0188 02ffffeb
	cmp      r0, #0                   ; 020E018C 000050e3
	moveq    r0, #0                   ; 020E0190 0000a003
	popeq    {r4, pc}                 ; 020E0194 1080bd08
	cmp      r4, #8                   ; 020E0198 080054e3
	movhs    r0, #0                   ; 020E019C 0000a023
	addlo    r0, r0, r4, lsl #2       ; 020E01A0 04018030
	ldrlo    r0, [r0, #0x10]          ; 020E01A4 10009035
	pop      {r4, pc}                 ; 020E01A8 1080bde8


Sub_020E01AC::
; General logic (not yet identified)
; arm at 0x020E01AC, 0x34 bytes
; calls: Sub_020DFD98
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020E01AC 38402de9
	mov      r5, r1                   ; 020E01B0 0150a0e1
	mov      r4, r2                   ; 020E01B4 0240a0e1
	bl       Sub_020DFD98             ; 020E01B8 f6feffeb
	cmp      r0, #0                   ; 020E01BC 000050e3
	moveq    r0, #0                   ; 020E01C0 0000a003
	popeq    {r3, r4, r5, pc}         ; 020E01C4 3880bd08
	cmp      r5, #8                   ; 020E01C8 080055e3
	movhs    r0, #0                   ; 020E01CC 0000a023
	addlo    r0, r0, r5, lsl #2       ; 020E01D0 05018030
	strlo    r4, [r0, #0x10]          ; 020E01D4 10408035
	movlo    r0, #1                   ; 020E01D8 0100a033
	pop      {r3, r4, r5, pc}         ; 020E01DC 3880bde8


Sub_020E01E0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E01E0, 0xA8 bytes
; calls: Sub_020DFD98, ObjFlagsClear, ObjFlagsSet
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E01E0 f84f2de9
	mov      sl, r1                   ; 020E01E4 01a0a0e1
	mov      sb, r2                   ; 020E01E8 0290a0e1
	bl       Sub_020DFD98             ; 020E01EC e9feffeb
	movs     r8, r0                   ; 020E01F0 0080b0e1
	moveq    r0, #0                   ; 020E01F4 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E01F8 f88fbd08
	cmp      sl, #0                   ; 020E01FC 00005ae3
	ldrshlt  r7, [r8, #4]             ; 020E0200 f470d8b1
	movlt    sl, #0                   ; 020E0204 00a0a0b3
	blt      .loc_020E0228            ; 020E0208 060000ba
	ldrsh    r0, [r8, #4]             ; 020E020C f400d8e1
	cmp      sl, r0                   ; 020E0210 00005ae1
	movge    r0, #0                   ; 020E0214 0000a0a3
	popge    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E0218 f88fbda8
	add      r0, sl, #1               ; 020E021C 01008ae2
	lsl      r0, r0, #0x10            ; 020E0220 0008a0e1
	asr      r7, r0, #0x10            ; 020E0224 4078a0e1
.loc_020E0228:
	cmp      sl, r7                   ; 020E0228 07005ae1
	bge      .loc_020E0280            ; 020E022C 130000aa
	mov      fp, #2                   ; 020E0230 02b0a0e3
	mov      r4, #0x28                ; 020E0234 2840a0e3
	mov      r6, fp                   ; 020E0238 0b60a0e1
	mov      r5, r4                   ; 020E023C 0450a0e1
.loc_020E0240:
	cmp      sb, #0                   ; 020E0240 000059e3
	beq      .loc_020E0260            ; 020E0244 0500000a
	mul      r0, sl, r5               ; 020E0248 9a0500e0
	ldr      r2, [r8, #0xc]           ; 020E024C 0c2098e5
	mov      r1, r6                   ; 020E0250 0610a0e1
	ldr      r0, [r2, r0]             ; 020E0254 000092e7
	bl       ObjFlagsClear            ; 020E0258 9393feeb
	b        .loc_020E0274            ; 020E025C 040000ea
.loc_020E0260:
	mul      r0, sl, r4               ; 020E0260 9a0400e0
	ldr      r2, [r8, #0xc]           ; 020E0264 0c2098e5
	mov      r1, fp                   ; 020E0268 0b10a0e1
	ldr      r0, [r2, r0]             ; 020E026C 000092e7
	bl       ObjFlagsSet              ; 020E0270 8393feeb
.loc_020E0274:
	add      sl, sl, #1               ; 020E0274 01a08ae2
	cmp      sl, r7                   ; 020E0278 07005ae1
	blt      .loc_020E0240            ; 020E027C efffffba
.loc_020E0280:
	mov      r0, #1                   ; 020E0280 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E0284 f88fbde8


Sub_020E0288::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E0288, 0x84 bytes
; calls: Sub_020DFD98, ObjSetAnimEx
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E0288 70402de9
	mov      r6, r1                   ; 020E028C 0160a0e1
	mov      r5, r2                   ; 020E0290 0250a0e1
	mov      r4, r3                   ; 020E0294 0340a0e1
	bl       Sub_020DFD98             ; 020E0298 befeffeb
	cmp      r0, #0                   ; 020E029C 000050e3
	moveq    r0, #0                   ; 020E02A0 0000a003
	popeq    {r4, r5, r6, pc}         ; 020E02A4 7080bd08
	cmp      r6, #0                   ; 020E02A8 000056e3
	blt      .loc_020E02BC            ; 020E02AC 020000ba
	ldrsh    r1, [r0, #4]             ; 020E02B0 f410d0e1
	cmp      r6, r1                   ; 020E02B4 010056e1
	blt      .loc_020E02C4            ; 020E02B8 010000ba
.loc_020E02BC:
	mov      r0, #0                   ; 020E02BC 0000a0e3
	pop      {r4, r5, r6, pc}         ; 020E02C0 7080bde8
.loc_020E02C4:
	ldr      r1, [r0, #0xc]           ; 020E02C4 0c1090e5
	mov      r0, #0x28                ; 020E02C8 2800a0e3
	mla      r2, r6, r0, r1           ; 020E02CC 961022e0
	mov      r3, #0                   ; 020E02D0 0030a0e3
	mvn      r1, #0                   ; 020E02D4 0010e0e3
.loc_020E02D8:
	add      r0, r2, r3, lsl #2       ; 020E02D8 030182e0
	strh     r1, [r0, #0x18]          ; 020E02DC b811c0e1
	add      r3, r3, #1               ; 020E02E0 013083e2
	strh     r1, [r0, #0x1a]          ; 020E02E4 ba11c0e1
	cmp      r3, #4                   ; 020E02E8 040053e3
	blt      .loc_020E02D8            ; 020E02EC f9ffffba
	ldr      r0, [r2]                 ; 020E02F0 000092e5
	mov      r1, r5                   ; 020E02F4 0510a0e1
	mov      r2, r4                   ; 020E02F8 0420a0e1
	mov      r3, #0                   ; 020E02FC 0030a0e3
	bl       ObjSetAnimEx             ; 020E0300 0393feeb
	mov      r0, #1                   ; 020E0304 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020E0308 7080bde8


Sub_020E030C::
; General logic (not yet identified)
; arm at 0x020E030C, 0x14 bytes
; calls: TaskGetCurrent, Sub_020E0534
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020E030C 08402de9
	bl       TaskGetCurrent           ; 020E0310 8a63feeb
	add      r0, r0, #0x1c            ; 020E0314 1c0080e2
	bl       Sub_020E0534             ; 020E0318 850000eb
	pop      {r3, pc}                 ; 020E031C 0880bde8


Sub_020E0320::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E0320, 0x1A4 bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8, ObjCreate, ObjFlagsSet
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020E0320 f0472de9
	sub      sp, sp, #0x28            ; 020E0324 28d04de2
	mov      sl, r0                   ; 020E0328 00a0a0e1
	strh     r3, [sl, #4]             ; 020E032C b430cae1
	mov      r0, #0                   ; 020E0330 0000a0e3
	str      r2, [sl]                 ; 020E0334 00208ae5
	str      r0, [sl, #8]             ; 020E0338 08008ae5
	ldrsh    r3, [sl, #4]             ; 020E033C f430dae1
	ldr      r2, [pc, #0x178]         ; 020E0340 78219fe5
	mov      r0, #0x28                ; 020E0344 2800a0e3
	mov      r4, r1                   ; 020E0348 0140a0e1
	smulbb   r1, r3, r0               ; 020E034C 830061e1
	ldr      r0, [r2]                 ; 020E0350 000092e5
	mov      r2, #4                   ; 020E0354 0420a0e3
	bl       HeapAlloc                ; 020E0358 db20fdeb
	movs     r6, r0                   ; 020E035C 0060b0e1
	beq      .loc_020E0368            ; 020E0360 0000000a
	bl       AllocCountInc            ; 020E0364 6b67feeb
.loc_020E0368:
	ldrsh    r1, [sl, #4]             ; 020E0368 f410dae1
	mov      r0, #0x28                ; 020E036C 2800a0e3
	mov      r5, #0                   ; 020E0370 0050a0e3
	smulbb   r2, r1, r0               ; 020E0374 810062e1
	mov      r0, r6                   ; 020E0378 0600a0e1
	mov      r1, r5                   ; 020E037C 0510a0e1
	str      r6, [sl, #0xc]           ; 020E0380 0c608ae5
	bl       MiCpuFill8               ; 020E0384 ff9efceb
	mov      sb, r5                   ; 020E0388 0590a0e1
.loc_020E038C:
	add      r0, sl, r5, lsl #2       ; 020E038C 05018ae0
	add      r5, r5, #1               ; 020E0390 015085e2
	str      sb, [r0, #0x10]          ; 020E0394 109080e5
	cmp      r5, #8                   ; 020E0398 080055e3
	blt      .loc_020E038C            ; 020E039C faffffba
	ldrsh    r0, [sl, #4]             ; 020E03A0 f400dae1
	cmp      r4, #0                   ; 020E03A4 000054e3
	movne    sb, #1                   ; 020E03A8 0190a013
	mov      r8, #0                   ; 020E03AC 0080a0e3
	cmp      r0, #0                   ; 020E03B0 000050e3
	ble      .loc_020E04B4            ; 020E03B4 3e0000da
	ldrb     r6, [sp, #0x4c]          ; 020E03B8 4c60dde5
	ldrb     r7, [sp, #0x48]          ; 020E03BC 4870dde5
.loc_020E03C0:
	ldr      r1, [sl]                 ; 020E03C0 00109ae5
	ldr      r2, [sl, #0xc]           ; 020E03C4 0c209ae5
	mov      r0, #0x6d                ; 020E03C8 6d00a0e3
	str      r0, [sp, #4]             ; 020E03CC 04008de5
	add      r4, r1, r8, lsl #4       ; 020E03D0 084281e0
	ldrsh    r1, [r4, #2]             ; 020E03D4 f210d4e1
	mov      r0, #0x28                ; 020E03D8 2800a0e3
	mla      r5, r8, r0, r2           ; 020E03DC 982025e0
	str      r1, [sp, #8]             ; 020E03E0 08108de5
	ldrsh    r0, [r4, #4]             ; 020E03E4 f400d4e1
	mov      r1, sb                   ; 020E03E8 0910a0e1
	str      r0, [sp, #0xc]           ; 020E03EC 0c008de5
	ldrsh    r0, [r4, #0xa]           ; 020E03F0 fa00d4e1
	str      r0, [sp, #0x14]          ; 020E03F4 14008de5
	ldrsh    r0, [r4, #0xc]           ; 020E03F8 fc00d4e1
	strh     r0, [sp, #0x18]          ; 020E03FC b801cde1
	ldrb     r0, [r4, #8]             ; 020E0400 0800d4e5
	strb     r0, [sp, #0x1c]          ; 020E0404 1c00cde5
	ldrb     r0, [r4, #9]             ; 020E0408 0900d4e5
	strb     r0, [sp, #0x1d]          ; 020E040C 1d00cde5
	ldrb     r0, [r4, #6]             ; 020E0410 0600d4e5
	cmp      r0, #0x64                ; 020E0414 640050e3
	subhs    r0, r0, #0x64            ; 020E0418 64004022
	addhs    r0, r6, r0               ; 020E041C 00008620
	ldrbhs   r3, [r4, #7]             ; 020E0420 0730d425
	andhs    r2, r0, #0xff            ; 020E0424 ff200022
	addlo    r0, r7, r0               ; 020E0428 00008730
	andlo    r2, r0, #0xff            ; 020E042C ff200032
	add      r0, sp, #4               ; 020E0430 04008de2
	str      r0, [sp]                 ; 020E0434 00008de5
	ldrsh    r0, [r4]                 ; 020E0438 f000d4e1
	movlo    r3, #0                   ; 020E043C 0030a033
	bl       ObjCreate                ; 020E0440 5991feeb
	str      r0, [r5]                 ; 020E0444 000085e5
	ldrh     r1, [r4, #0xe]           ; 020E0448 be10d4e1
	cmp      r1, #0                   ; 020E044C 000051e3
	beq      .loc_020E045C            ; 020E0450 0100000a
	ldr      r0, [r5]                 ; 020E0454 000095e5
	bl       ObjFlagsSet              ; 020E0458 0993feeb
.loc_020E045C:
	ldrsh    r1, [r4, #2]             ; 020E045C f210d4e1
	mov      r0, #0                   ; 020E0460 0000a0e3
	sub      r2, r0, #1               ; 020E0464 012040e2
	lsl      r1, r1, #0xc             ; 020E0468 0116a0e1
	str      r1, [r5, #4]             ; 020E046C 041085e5
	ldrsh    r1, [r4, #4]             ; 020E0470 f410d4e1
	lsl      r1, r1, #0xc             ; 020E0474 0116a0e1
	str      r1, [r5, #8]             ; 020E0478 081085e5
	str      r0, [r5, #0xc]           ; 020E047C 0c0085e5
	str      r0, [r5, #0x10]          ; 020E0480 100085e5
	strh     r2, [r5, #0x14]          ; 020E0484 b421c5e1
	strh     r2, [r5, #0x16]          ; 020E0488 b621c5e1
.loc_020E048C:
	add      r1, r5, r0, lsl #2       ; 020E048C 001185e0
	strh     r2, [r1, #0x18]          ; 020E0490 b821c1e1
	add      r0, r0, #1               ; 020E0494 010080e2
	strh     r2, [r1, #0x1a]          ; 020E0498 ba21c1e1
	cmp      r0, #4                   ; 020E049C 040050e3
	blt      .loc_020E048C            ; 020E04A0 f9ffffba
	ldrsh    r0, [sl, #4]             ; 020E04A4 f400dae1
	add      r8, r8, #1               ; 020E04A8 018088e2
	cmp      r8, r0                   ; 020E04AC 000058e1
	blt      .loc_020E03C0            ; 020E04B0 c2ffffba
.loc_020E04B4:
	mov      r0, #1                   ; 020E04B4 0100a0e3
	add      sp, sp, #0x28            ; 020E04B8 28d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020E04BC f087bde8
	.word    0x02173614          ; 020E04C0


Sub_020E04C4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E04C4, 0x70 bytes
; calls: ObjDestroy, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E04C4 70402de9
	mov      r4, r0                   ; 020E04C8 0040a0e1
	ldrsh    r0, [r4, #4]             ; 020E04CC f400d4e1
	mov      r6, #0                   ; 020E04D0 0060a0e3
	cmp      r0, #0                   ; 020E04D4 000050e3
	ble      .loc_020E0500            ; 020E04D8 080000da
	mov      r5, #0x28                ; 020E04DC 2850a0e3
.loc_020E04E0:
	mul      r0, r6, r5               ; 020E04E0 960500e0
	ldr      r1, [r4, #0xc]           ; 020E04E4 0c1094e5
	ldr      r0, [r1, r0]             ; 020E04E8 000091e7
	bl       ObjDestroy               ; 020E04EC 2c92feeb
	ldrsh    r0, [r4, #4]             ; 020E04F0 f400d4e1
	add      r6, r6, #1               ; 020E04F4 016086e2
	cmp      r6, r0                   ; 020E04F8 000056e1
	blt      .loc_020E04E0            ; 020E04FC f7ffffba
.loc_020E0500:
	ldr      r5, [r4, #0xc]           ; 020E0500 0c5094e5
	cmp      r5, #0                   ; 020E0504 000055e3
	beq      .loc_020E0510            ; 020E0508 0000000a
	bl       AllocCountDec            ; 020E050C 0767feeb
.loc_020E0510:
	ldr      r0, [pc, #0x18]          ; 020E0510 18009fe5
	mov      r1, r5                   ; 020E0514 0510a0e1
	ldr      r0, [r0]                 ; 020E0518 000090e5
	bl       HeapFree                 ; 020E051C 7620fdeb
	mov      r0, #0                   ; 020E0520 0000a0e3
	str      r0, [r4, #0xc]           ; 020E0524 0c0084e5
	mov      r0, #1                   ; 020E0528 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020E052C 7080bde8
	.word    0x02173614          ; 020E0530


Sub_020E0534::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E0534, 0xF4 bytes
; calls: Sub_0208523C, Sub_02085274, ObjGetFlags, ObjSetAnimEx
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020E0534 f8402de9
	mov      r6, r0                   ; 020E0538 0060a0e1
	ldrsh    r0, [r6, #4]             ; 020E053C f400d6e1
	mov      r4, #0                   ; 020E0540 0040a0e3
	cmp      r0, #0                   ; 020E0544 000050e3
	ble      .loc_020E0620            ; 020E0548 340000da
.loc_020E054C:
	ldr      r1, [r6, #0xc]           ; 020E054C 0c1096e5
	mov      r0, #0x28                ; 020E0550 2800a0e3
	mla      r5, r4, r0, r1           ; 020E0554 941025e0
	ldrsh    r0, [r5, #0x14]          ; 020E0558 f401d5e1
	cmp      r0, #0                   ; 020E055C 000050e3
	bne      .loc_020E0570            ; 020E0560 0200001a
	ldr      r2, [r5, #0xc]           ; 020E0564 0c2095e5
	ldm      r5, {r0, r1}             ; 020E0568 030095e8
	bl       Sub_0208523C             ; 020E056C 3293feeb
.loc_020E0570:
	ldrsh    r0, [r5, #0x14]          ; 020E0570 f401d5e1
	cmp      r0, #0                   ; 020E0574 000050e3
	subge    r0, r0, #1               ; 020E0578 010040a2
	strhge   r0, [r5, #0x14]          ; 020E057C b401c5a1
	ldrsh    r0, [r5, #0x16]          ; 020E0580 f601d5e1
	cmp      r0, #0                   ; 020E0584 000050e3
	bne      .loc_020E059C            ; 020E0588 0300001a
	ldr      r0, [r5]                 ; 020E058C 000095e5
	ldr      r1, [r5, #8]             ; 020E0590 081095e5
	ldr      r2, [r5, #0x10]          ; 020E0594 102095e5
	bl       Sub_02085274             ; 020E0598 3593feeb
.loc_020E059C:
	ldrsh    r0, [r5, #0x16]          ; 020E059C f601d5e1
	cmp      r0, #0                   ; 020E05A0 000050e3
	subge    r0, r0, #1               ; 020E05A4 010040a2
	strhge   r0, [r5, #0x16]          ; 020E05A8 b601c5a1
	ldrsh    r0, [r5, #0x18]          ; 020E05AC f801d5e1
	cmn      r0, #1                   ; 020E05B0 010070e3
	beq      .loc_020E0610            ; 020E05B4 1500000a
	ldr      r0, [r5]                 ; 020E05B8 000095e5
	bl       ObjGetFlags              ; 020E05BC c592feeb
	tst      r0, #0x40                ; 020E05C0 400010e3
	beq      .loc_020E0610            ; 020E05C4 1100000a
	ldrsh    r1, [r5, #0x18]          ; 020E05C8 f811d5e1
	mov      r7, #0                   ; 020E05CC 0070a0e3
	ldrsh    r2, [r5, #0x1a]          ; 020E05D0 fa21d5e1
	ldr      r0, [r5]                 ; 020E05D4 000095e5
	mov      r3, r7                   ; 020E05D8 0730a0e1
	bl       ObjSetAnimEx             ; 020E05DC 4c92feeb
.loc_020E05E0:
	add      r2, r5, r7, lsl #2       ; 020E05E0 072185e0
	ldrh     r1, [r2, #0x1c]          ; 020E05E4 bc11d2e1
	ldrh     r0, [r2, #0x1e]          ; 020E05E8 be01d2e1
	add      r7, r7, #1               ; 020E05EC 017087e2
	cmp      r7, #3                   ; 020E05F0 030057e3
	strh     r1, [r2, #0x18]          ; 020E05F4 b811c2e1
	strh     r0, [r2, #0x1a]          ; 020E05F8 ba01c2e1
	blt      .loc_020E05E0            ; 020E05FC f7ffffba
	add      r0, r5, r7, lsl #2       ; 020E0600 070185e0
	mvn      r1, #0                   ; 020E0604 0010e0e3
	strh     r1, [r0, #0x18]          ; 020E0608 b811c0e1
	strh     r1, [r0, #0x1a]          ; 020E060C ba11c0e1
.loc_020E0610:
	ldrsh    r0, [r6, #4]             ; 020E0610 f400d6e1
	add      r4, r4, #1               ; 020E0614 014084e2
	cmp      r4, r0                   ; 020E0618 000054e1
	blt      .loc_020E054C            ; 020E061C caffffba
.loc_020E0620:
	mov      r0, #1                   ; 020E0620 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020E0624 f880bde8


Sub_020E0628::
; Leaf function (calls nothing)
; arm at 0x020E0628, 0x18 bytes
; called from 16 known site(s)
	.arm
	ldrsh    r2, [r0]                 ; 020E0628 f020d0e1
	; ptr 0x02143D44
	ldr      r1, [pc, #8]             ; 020E062C 08109fe5
	ldr      r1, [r1, r2, lsl #3]     ; 020E0630 821191e7
	add      r0, r0, r1, lsl #1       ; 020E0634 810080e0
	bx       lr                       ; 020E0638 1eff2fe1
	.word    0x02143D44          ; 020E063C


Sub_020E0640::
; Contains a loop
; arm at 0x020E0640, 0x44 bytes
; calls: Sub_020E0628
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020E0640 10402de9
	mov      r4, r1                   ; 020E0644 0140a0e1
	cmp      r0, #0                   ; 020E0648 000050e3
	moveq    r0, #0                   ; 020E064C 0000a003
	popeq    {r4, pc}                 ; 020E0650 1080bd08
.loc_020E0654:
	ldrsh    r1, [r0]                 ; 020E0654 f010d0e1
	cmp      r1, #1                   ; 020E0658 010051e3
	bne      .loc_020E066C            ; 020E065C 0200001a
	ldrsh    r1, [r0, #2]             ; 020E0660 f210d0e1
	cmp      r1, r4                   ; 020E0664 040051e1
	popeq    {r4, pc}                 ; 020E0668 1080bd08
.loc_020E066C:
	bl       Sub_020E0628             ; 020E066C edffffeb
	ldrsh    r1, [r0]                 ; 020E0670 f010d0e1
	cmp      r1, #0x14                ; 020E0674 140051e3
	bne      .loc_020E0654            ; 020E0678 f5ffff1a
	mov      r0, #0                   ; 020E067C 0000a0e3
	pop      {r4, pc}                 ; 020E0680 1080bde8


Thunk_020E0684::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E0684, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020E0684 04c09fe5
	mov      r0, r1                   ; 020E0688 0100a0e1
	bx       ip                       ; 020E068C 1cff2fe1
	; func pointer -> Sub_020E0628
	.word    0x020E0628          ; 020E0690


Thunk_020E0694::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E0694, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020E0694 04c09fe5
	mov      r0, r1                   ; 020E0698 0100a0e1
	bx       ip                       ; 020E069C 1cff2fe1
	; func pointer -> Sub_020E0628
	.word    0x020E0628          ; 020E06A0


Thunk_020E06A4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E06A4, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 020E06A4 0000a0e3
	bx       lr                       ; 020E06A8 1eff2fe1


Thunk_020E06AC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E06AC, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 020E06AC 0000a0e3
	bx       lr                       ; 020E06B0 1eff2fe1


Sub_020E06B4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E06B4, 0xA8 bytes
; calls: ObjFlagsClear, ObjFlagsSet, Sub_020E0628
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E06B4 f84f2de9
	ldrsh    r8, [r1, #2]             ; 020E06B8 f280d1e1
	mov      sl, r0                   ; 020E06BC 00a0a0e1
	mov      r0, r1                   ; 020E06C0 0100a0e1
	cmp      r8, #0                   ; 020E06C4 000058e3
	str      r1, [sp]                 ; 020E06C8 00108de5
	ldrshlt  r7, [sl, #4]             ; 020E06CC f470dab1
	movlt    r8, #0                   ; 020E06D0 0080a0b3
	ldrsh    r1, [r0, #4]             ; 020E06D4 f410d0e1
	addge    r0, r8, #1               ; 020E06D8 010088a2
	lslge    r0, r0, #0x10            ; 020E06DC 0008a0a1
	asrge    r7, r0, #0x10            ; 020E06E0 4078a0a1
	mov      sb, #1                   ; 020E06E4 0190a0e3
	cmp      r1, #0                   ; 020E06E8 000051e3
	moveq    sb, #0                   ; 020E06EC 0090a003
	cmp      r8, r7                   ; 020E06F0 070058e1
	bge      .loc_020E0750            ; 020E06F4 150000aa
	mov      fp, #2                   ; 020E06F8 02b0a0e3
	mov      r4, #0x28                ; 020E06FC 2840a0e3
	mov      r6, fp                   ; 020E0700 0b60a0e1
	mov      r5, r4                   ; 020E0704 0450a0e1
.loc_020E0708:
	cmp      sb, #0                   ; 020E0708 000059e3
	beq      .loc_020E0728            ; 020E070C 0500000a
	smulbb   r0, r8, r5               ; 020E0710 880560e1
	ldr      r2, [sl, #0xc]           ; 020E0714 0c209ae5
	mov      r1, r6                   ; 020E0718 0610a0e1
	ldr      r0, [r2, r0]             ; 020E071C 000092e7
	bl       ObjFlagsClear            ; 020E0720 6192feeb
	b        .loc_020E073C            ; 020E0724 040000ea
.loc_020E0728:
	smulbb   r0, r8, r4               ; 020E0728 880460e1
	ldr      r2, [sl, #0xc]           ; 020E072C 0c209ae5
	mov      r1, fp                   ; 020E0730 0b10a0e1
	ldr      r0, [r2, r0]             ; 020E0734 000092e7
	bl       ObjFlagsSet              ; 020E0738 5192feeb
.loc_020E073C:
	add      r0, r8, #1               ; 020E073C 010088e2
	lsl      r0, r0, #0x10            ; 020E0740 0008a0e1
	cmp      r7, r0, asr #16          ; 020E0744 400857e1
	asr      r8, r0, #0x10            ; 020E0748 4088a0e1
	bgt      .loc_020E0708            ; 020E074C edffffca
.loc_020E0750:
	ldr      r0, [sp]                 ; 020E0750 00009de5
	bl       Sub_020E0628             ; 020E0754 b3ffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E0758 f88fbde8


Sub_020E075C::
; Uses multiply instructions
; arm at 0x020E075C, 0x78 bytes
; calls: Sub_020E0628
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020E075C 38402de9
	ldrsh    ip, [r1, #2]             ; 020E0760 f2c0d1e1
	ldrsh    r4, [r1, #4]             ; 020E0764 f440d1e1
	ldrsh    r5, [r1, #6]             ; 020E0768 f650d1e1
	cmp      ip, #0                   ; 020E076C 00005ce3
	ldrsh    r2, [r1, #8]             ; 020E0770 f820d1e1
	blt      .loc_020E0784            ; 020E0774 020000ba
	ldrsh    r3, [r0, #4]             ; 020E0778 f430d0e1
	cmp      ip, r3                   ; 020E077C 03005ce1
	blt      .loc_020E078C            ; 020E0780 010000ba
.loc_020E0784:
	mov      r0, #0                   ; 020E0784 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020E0788 3880bde8
.loc_020E078C:
	mov      r3, #0x28                ; 020E078C 2830a0e3
	mul      lr, ip, r3               ; 020E0790 9c030ee0
	ldr      r3, [r0, #0xc]           ; 020E0794 0c3090e5
	lsl      ip, r4, #0xc             ; 020E0798 04c6a0e1
	add      r3, r3, lr               ; 020E079C 0e3083e0
	str      ip, [r3, #4]             ; 020E07A0 04c083e5
	ldr      r3, [r0, #0xc]           ; 020E07A4 0c3090e5
	lsl      ip, r5, #0xc             ; 020E07A8 05c6a0e1
	add      r3, r3, lr               ; 020E07AC 0e3083e0
	str      ip, [r3, #0xc]           ; 020E07B0 0cc083e5
	ldr      r3, [r0, #0xc]           ; 020E07B4 0c3090e5
	cmp      r2, #0                   ; 020E07B8 000052e3
	mov      r0, r1                   ; 020E07BC 0100a0e1
	movlt    r2, #0                   ; 020E07C0 0020a0b3
	add      r1, r3, lr               ; 020E07C4 0e1083e0
	strh     r2, [r1, #0x14]          ; 020E07C8 b421c1e1
	bl       Sub_020E0628             ; 020E07CC 95ffffeb
	pop      {r3, r4, r5, pc}         ; 020E07D0 3880bde8


Sub_020E07D4::
; Uses multiply instructions
; arm at 0x020E07D4, 0x78 bytes
; calls: Sub_020E0628
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020E07D4 38402de9
	ldrsh    ip, [r1, #2]             ; 020E07D8 f2c0d1e1
	ldrsh    r4, [r1, #4]             ; 020E07DC f440d1e1
	ldrsh    r5, [r1, #6]             ; 020E07E0 f650d1e1
	cmp      ip, #0                   ; 020E07E4 00005ce3
	ldrsh    r2, [r1, #8]             ; 020E07E8 f820d1e1
	blt      .loc_020E07FC            ; 020E07EC 020000ba
	ldrsh    r3, [r0, #4]             ; 020E07F0 f430d0e1
	cmp      ip, r3                   ; 020E07F4 03005ce1
	blt      .loc_020E0804            ; 020E07F8 010000ba
.loc_020E07FC:
	mov      r0, #0                   ; 020E07FC 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020E0800 3880bde8
.loc_020E0804:
	mov      r3, #0x28                ; 020E0804 2830a0e3
	mul      lr, ip, r3               ; 020E0808 9c030ee0
	ldr      r3, [r0, #0xc]           ; 020E080C 0c3090e5
	lsl      ip, r4, #0xc             ; 020E0810 04c6a0e1
	add      r3, r3, lr               ; 020E0814 0e3083e0
	str      ip, [r3, #8]             ; 020E0818 08c083e5
	ldr      r3, [r0, #0xc]           ; 020E081C 0c3090e5
	lsl      ip, r5, #0xc             ; 020E0820 05c6a0e1
	add      r3, r3, lr               ; 020E0824 0e3083e0
	str      ip, [r3, #0x10]          ; 020E0828 10c083e5
	ldr      r3, [r0, #0xc]           ; 020E082C 0c3090e5
	cmp      r2, #0                   ; 020E0830 000052e3
	mov      r0, r1                   ; 020E0834 0100a0e1
	movlt    r2, #0                   ; 020E0838 0020a0b3
	add      r1, r3, lr               ; 020E083C 0e1083e0
	strh     r2, [r1, #0x16]          ; 020E0840 b621c1e1
	bl       Sub_020E0628             ; 020E0844 77ffffeb
	pop      {r3, r4, r5, pc}         ; 020E0848 3880bde8


Sub_020E084C::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E084C, 0xA8 bytes
; calls: Sub_020E0628, ObjGetAnim, ObjSetAnimEx
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020E084C f8402de9
	mov      r7, r1                   ; 020E0850 0170a0e1
	ldrsh    r3, [r7, #2]             ; 020E0854 f230d7e1
	ldrsh    r4, [r7, #4]             ; 020E0858 f440d7e1
	ldrsh    r5, [r7, #6]             ; 020E085C f650d7e1
	cmp      r3, #0                   ; 020E0860 000053e3
	ldrsh    r2, [r7, #8]             ; 020E0864 f820d7e1
	blt      .loc_020E0878            ; 020E0868 020000ba
	ldrsh    r1, [r0, #4]             ; 020E086C f410d0e1
	cmp      r3, r1                   ; 020E0870 010053e1
	blt      .loc_020E0884            ; 020E0874 020000ba
.loc_020E0878:
	mov      r0, r7                   ; 020E0878 0700a0e1
	bl       Sub_020E0628             ; 020E087C 69ffffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020E0880 f880bde8
.loc_020E0884:
	ldr      r1, [r0, #0xc]           ; 020E0884 0c1090e5
	mov      r0, #0x28                ; 020E0888 2800a0e3
	smlabb   r6, r3, r0, r1           ; 020E088C 831006e1
	cmp      r2, #1                   ; 020E0890 010052e3
	bne      .loc_020E08B4            ; 020E0894 0600001a
	ldr      r0, [r6]                 ; 020E0898 000096e5
	bl       ObjGetAnim               ; 020E089C a991feeb
	cmp      r4, r0                   ; 020E08A0 000054e1
	bne      .loc_020E08B4            ; 020E08A4 0200001a
	mov      r0, r7                   ; 020E08A8 0700a0e1
	bl       Sub_020E0628             ; 020E08AC 5dffffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020E08B0 f880bde8
.loc_020E08B4:
	mov      r2, #0                   ; 020E08B4 0020a0e3
	mvn      r1, #0                   ; 020E08B8 0010e0e3
.loc_020E08BC:
	add      r0, r6, r2, lsl #2       ; 020E08BC 020186e0
	strh     r1, [r0, #0x18]          ; 020E08C0 b811c0e1
	add      r2, r2, #1               ; 020E08C4 012082e2
	strh     r1, [r0, #0x1a]          ; 020E08C8 ba11c0e1
	cmp      r2, #4                   ; 020E08CC 040052e3
	blt      .loc_020E08BC            ; 020E08D0 f9ffffba
	ldr      r0, [r6]                 ; 020E08D4 000096e5
	mov      r1, r4                   ; 020E08D8 0410a0e1
	mov      r2, r5                   ; 020E08DC 0520a0e1
	mov      r3, #0                   ; 020E08E0 0030a0e3
	bl       ObjSetAnimEx             ; 020E08E4 8a91feeb
	mov      r0, r7                   ; 020E08E8 0700a0e1
	bl       Sub_020E0628             ; 020E08EC 4dffffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020E08F0 f880bde8


Sub_020E08F4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E08F4, 0x8C bytes
; calls: Sub_020E0628
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020E08F4 10402de9
	ldrsh    r3, [r1, #2]             ; 020E08F8 f230d1e1
	ldrsh    ip, [r1, #4]             ; 020E08FC f4c0d1e1
	ldrsh    lr, [r1, #6]             ; 020E0900 f6e0d1e1
	cmp      r3, #0                   ; 020E0904 000053e3
	blt      .loc_020E0918            ; 020E0908 020000ba
	ldrsh    r2, [r0, #4]             ; 020E090C f420d0e1
	cmp      r3, r2                   ; 020E0910 020053e1
	blt      .loc_020E0924            ; 020E0914 020000ba
.loc_020E0918:
	mov      r0, r1                   ; 020E0918 0100a0e1
	bl       Sub_020E0628             ; 020E091C 41ffffeb
	pop      {r4, pc}                 ; 020E0920 1080bde8
.loc_020E0924:
	ldr      r2, [r0, #0xc]           ; 020E0924 0c2090e5
	mov      r0, #0x28                ; 020E0928 2800a0e3
	smlabb   r4, r3, r0, r2           ; 020E092C 832004e1
	mov      r3, #0                   ; 020E0930 0030a0e3
	mvn      r0, #0                   ; 020E0934 0000e0e3
.loc_020E0938:
	add      r2, r4, r3, lsl #2       ; 020E0938 032184e0
	ldrsh    r2, [r2, #0x18]          ; 020E093C f821d2e1
	cmp      r2, r0                   ; 020E0940 000052e1
	beq      .loc_020E0954            ; 020E0944 0200000a
	add      r3, r3, #1               ; 020E0948 013083e2
	cmp      r3, #4                   ; 020E094C 040053e3
	blt      .loc_020E0938            ; 020E0950 f8ffffba
.loc_020E0954:
	cmp      r3, #4                   ; 020E0954 040053e3
	bne      .loc_020E0968            ; 020E0958 0200001a
	mov      r0, r1                   ; 020E095C 0100a0e1
	bl       Sub_020E0628             ; 020E0960 30ffffeb
	pop      {r4, pc}                 ; 020E0964 1080bde8
.loc_020E0968:
	add      r2, r4, r3, lsl #2       ; 020E0968 032184e0
	strh     ip, [r2, #0x18]          ; 020E096C b8c1c2e1
	mov      r0, r1                   ; 020E0970 0100a0e1
	strh     lr, [r2, #0x1a]          ; 020E0974 bae1c2e1
	bl       Sub_020E0628             ; 020E0978 2affffeb
	pop      {r4, pc}                 ; 020E097C 1080bde8


Sub_020E0980::
; Uses multiply instructions
; arm at 0x020E0980, 0x70 bytes
; calls: Sub_020E0628, ObjGetAnim
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E0980 70402de9
	mov      r5, r1                   ; 020E0984 0150a0e1
	ldrsh    r1, [r5, #2]             ; 020E0988 f210d5e1
	mov      r6, r0                   ; 020E098C 0060a0e1
	ldrsh    r4, [r5, #4]             ; 020E0990 f440d5e1
	cmp      r1, #0                   ; 020E0994 000051e3
	blt      .loc_020E09A8            ; 020E0998 020000ba
	ldrsh    r0, [r6, #4]             ; 020E099C f400d6e1
	cmp      r1, r0                   ; 020E09A0 000051e1
	blt      .loc_020E09B4            ; 020E09A4 020000ba
.loc_020E09A8:
	mov      r0, r5                   ; 020E09A8 0500a0e1
	bl       Sub_020E0628             ; 020E09AC 1dffffeb
	pop      {r4, r5, r6, pc}         ; 020E09B0 7080bde8
.loc_020E09B4:
	cmp      r4, #8                   ; 020E09B4 080054e3
	blo      .loc_020E09C8            ; 020E09B8 0200003a
	mov      r0, r5                   ; 020E09BC 0500a0e1
	bl       Sub_020E0628             ; 020E09C0 18ffffeb
	pop      {r4, r5, r6, pc}         ; 020E09C4 7080bde8
.loc_020E09C8:
	mov      r0, #0x28                ; 020E09C8 2800a0e3
	smulbb   r0, r1, r0               ; 020E09CC 810060e1
	ldr      r1, [r6, #0xc]           ; 020E09D0 0c1096e5
	ldr      r0, [r1, r0]             ; 020E09D4 000091e7
	bl       ObjGetAnim               ; 020E09D8 5a91feeb
	add      r1, r6, r4, lsl #2       ; 020E09DC 041186e0
	str      r0, [r1, #0x10]          ; 020E09E0 100081e5
	mov      r0, r5                   ; 020E09E4 0500a0e1
	bl       Sub_020E0628             ; 020E09E8 0effffeb
	pop      {r4, r5, r6, pc}         ; 020E09EC 7080bde8


Sub_020E09F0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E09F0, 0xA4 bytes
; calls: Sub_020E0628, Sub_02085004
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020E09F0 f8432de9
	mov      r6, r1                   ; 020E09F4 0160a0e1
	ldrsh    r5, [r6, #2]             ; 020E09F8 f250d6e1
	mvn      r1, #0                   ; 020E09FC 0010e0e3
	mov      r7, r0                   ; 020E0A00 0070a0e1
	cmp      r5, r1                   ; 020E0A04 010055e1
	ldrsh    r2, [r6, #4]             ; 020E0A08 f420d6e1
	blt      .loc_020E0A1C            ; 020E0A0C 020000ba
	ldrsh    r4, [r7, #4]             ; 020E0A10 f440d7e1
	cmp      r5, r4                   ; 020E0A14 040055e1
	blt      .loc_020E0A28            ; 020E0A18 020000ba
.loc_020E0A1C:
	mov      r0, r6                   ; 020E0A1C 0600a0e1
	bl       Sub_020E0628             ; 020E0A20 00ffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E0A24 f883bde8
.loc_020E0A28:
	cmp      r2, #0                   ; 020E0A28 000052e3
	blt      .loc_020E0A38            ; 020E0A2C 010000ba
	cmp      r2, #0x7f                ; 020E0A30 7f0052e3
	ble      .loc_020E0A44            ; 020E0A34 020000da
.loc_020E0A38:
	mov      r0, r6                   ; 020E0A38 0600a0e1
	bl       Sub_020E0628             ; 020E0A3C f9feffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E0A40 f883bde8
.loc_020E0A44:
	cmp      r5, r1                   ; 020E0A44 010055e1
	moveq    r5, #0                   ; 020E0A48 0050a003
	addne    r0, r5, #1               ; 020E0A4C 01008512
	lslne    r0, r0, #0x10            ; 020E0A50 0008a011
	asrne    r4, r0, #0x10            ; 020E0A54 4048a011
	cmp      r5, r4                   ; 020E0A58 040055e1
	bge      .loc_020E0A88            ; 020E0A5C 090000aa
	and      sb, r2, #0xff            ; 020E0A60 ff9002e2
	mov      r8, #0x28                ; 020E0A64 2880a0e3
.loc_020E0A68:
	mul      r0, r5, r8               ; 020E0A68 950800e0
	ldr      r2, [r7, #0xc]           ; 020E0A6C 0c2097e5
	mov      r1, sb                   ; 020E0A70 0910a0e1
	ldr      r0, [r2, r0]             ; 020E0A74 000092e7
	bl       Sub_02085004             ; 020E0A78 6191feeb
	add      r5, r5, #1               ; 020E0A7C 015085e2
	cmp      r5, r4                   ; 020E0A80 040055e1
	blt      .loc_020E0A68            ; 020E0A84 f7ffffba
.loc_020E0A88:
	mov      r0, r6                   ; 020E0A88 0600a0e1
	bl       Sub_020E0628             ; 020E0A8C e5feffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E0A90 f883bde8


Sub_020E0A94::
; Uses multiply instructions
; Contains a loop
; arm at 0x020E0A94, 0xA4 bytes
; calls: Sub_020E0628, ObjSetPriority
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020E0A94 f8432de9
	mov      r6, r1                   ; 020E0A98 0160a0e1
	ldrsh    r5, [r6, #2]             ; 020E0A9C f250d6e1
	mvn      r1, #0                   ; 020E0AA0 0010e0e3
	mov      r7, r0                   ; 020E0AA4 0070a0e1
	cmp      r5, r1                   ; 020E0AA8 010055e1
	ldrsh    r2, [r6, #4]             ; 020E0AAC f420d6e1
	blt      .loc_020E0AC0            ; 020E0AB0 020000ba
	ldrsh    r4, [r7, #4]             ; 020E0AB4 f440d7e1
	cmp      r5, r4                   ; 020E0AB8 040055e1
	blt      .loc_020E0ACC            ; 020E0ABC 020000ba
.loc_020E0AC0:
	mov      r0, r6                   ; 020E0AC0 0600a0e1
	bl       Sub_020E0628             ; 020E0AC4 d7feffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E0AC8 f883bde8
.loc_020E0ACC:
	cmp      r2, #0                   ; 020E0ACC 000052e3
	blt      .loc_020E0ADC            ; 020E0AD0 010000ba
	cmp      r2, #3                   ; 020E0AD4 030052e3
	ble      .loc_020E0AE8            ; 020E0AD8 020000da
.loc_020E0ADC:
	mov      r0, r6                   ; 020E0ADC 0600a0e1
	bl       Sub_020E0628             ; 020E0AE0 d0feffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E0AE4 f883bde8
.loc_020E0AE8:
	cmp      r5, r1                   ; 020E0AE8 010055e1
	moveq    r5, #0                   ; 020E0AEC 0050a003
	addne    r0, r5, #1               ; 020E0AF0 01008512
	lslne    r0, r0, #0x10            ; 020E0AF4 0008a011
	asrne    r4, r0, #0x10            ; 020E0AF8 4048a011
	cmp      r5, r4                   ; 020E0AFC 040055e1
	bge      .loc_020E0B2C            ; 020E0B00 090000aa
	and      sb, r2, #0xff            ; 020E0B04 ff9002e2
	mov      r8, #0x28                ; 020E0B08 2880a0e3
.loc_020E0B0C:
	mul      r0, r5, r8               ; 020E0B0C 950800e0
	ldr      r2, [r7, #0xc]           ; 020E0B10 0c2097e5
	mov      r1, sb                   ; 020E0B14 0910a0e1
	ldr      r0, [r2, r0]             ; 020E0B18 000092e7
	bl       ObjSetPriority           ; 020E0B1C 4191feeb
	add      r5, r5, #1               ; 020E0B20 015085e2
	cmp      r5, r4                   ; 020E0B24 040055e1
	blt      .loc_020E0B0C            ; 020E0B28 f7ffffba
.loc_020E0B2C:
	mov      r0, r6                   ; 020E0B2C 0600a0e1
	bl       Sub_020E0628             ; 020E0B30 bcfeffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E0B34 f883bde8


Sub_020E0B38::
; Contains a loop
; arm at 0x020E0B38, 0xD4 bytes
; calls: Sub_020E0628
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020E0B38 f0412de9
	mov      r8, r0                   ; 020E0B3C 0080a0e1
	mov      r4, r8                   ; 020E0B40 0840a0e1
	movs     r5, #0                   ; 020E0B44 0050b0e3
	bne      .loc_020E0C04            ; 020E0B48 2d00001a
	and      r6, r2, #1               ; 020E0B4C 016002e2
	and      r7, r2, #2               ; 020E0B50 027002e2
.loc_020E0B54:
	mov      r0, r1                   ; 020E0B54 0100a0e1
	bl       Sub_020E0628             ; 020E0B58 b2feffeb
	mov      r1, r0                   ; 020E0B5C 0010a0e1
	ldrsh    r0, [r1]                 ; 020E0B60 f000d1e1
	cmp      r0, #2                   ; 020E0B64 020050e3
	bgt      .loc_020E0B74            ; 020E0B68 010000ca
	beq      .loc_020E0BF8            ; 020E0B6C 2100000a
	b        .loc_020E0BFC            ; 020E0B70 210000ea
.loc_020E0B74:
	sub      r0, r0, #0xb             ; 020E0B74 0b0040e2
	cmp      r0, #9                   ; 020E0B78 090050e3
	addls    pc, pc, r0, lsl #2       ; 020E0B7C 00f18f90
	b        .loc_020E0BFC            ; 020E0B80 1d0000ea
.loc_020E0B84:
	b        .loc_020E0BAC            ; 020E0B84 080000ea
.loc_020E0B88:
	b        .loc_020E0BBC            ; 020E0B88 0b0000ea
.loc_020E0B8C:
	b        .loc_020E0BCC            ; 020E0B8C 0e0000ea
.loc_020E0B90:
	b        .loc_020E0BE0            ; 020E0B90 120000ea
.loc_020E0B94:
	b        .loc_020E0BFC            ; 020E0B94 180000ea
.loc_020E0B98:
	b        .loc_020E0BFC            ; 020E0B98 170000ea
.loc_020E0B9C:
	b        .loc_020E0BFC            ; 020E0B9C 160000ea
.loc_020E0BA0:
	b        .loc_020E0BFC            ; 020E0BA0 150000ea
.loc_020E0BA4:
	b        .loc_020E0BFC            ; 020E0BA4 140000ea
.loc_020E0BA8:
	b        .loc_020E0BF8            ; 020E0BA8 120000ea
.loc_020E0BAC:
	add      r0, r8, #1               ; 020E0BAC 010088e2
	lsl      r0, r0, #0x10            ; 020E0BB0 0008a0e1
	asr      r8, r0, #0x10            ; 020E0BB4 4088a0e1
	b        .loc_020E0BFC            ; 020E0BB8 0f0000ea
.loc_020E0BBC:
	cmp      r8, r4                   ; 020E0BBC 040058e1
	bne      .loc_020E0BFC            ; 020E0BC0 0d00001a
	cmp      r6, #0                   ; 020E0BC4 000056e3
	b        .loc_020E0BD8            ; 020E0BC8 020000ea
.loc_020E0BCC:
	cmp      r8, r4                   ; 020E0BCC 040058e1
	bne      .loc_020E0BFC            ; 020E0BD0 0900001a
	cmp      r7, #0                   ; 020E0BD4 000057e3
.loc_020E0BD8:
	movne    r5, r1                   ; 020E0BD8 0150a011
	b        .loc_020E0BFC            ; 020E0BDC 060000ea
.loc_020E0BE0:
	cmp      r8, r4                   ; 020E0BE0 040058e1
	subne    r0, r8, #1               ; 020E0BE4 01004812
	lslne    r0, r0, #0x10            ; 020E0BE8 0008a011
	moveq    r5, r1                   ; 020E0BEC 0150a001
	asrne    r8, r0, #0x10            ; 020E0BF0 4088a011
	b        .loc_020E0BFC            ; 020E0BF4 000000ea
.loc_020E0BF8:
	mov      r5, r1                   ; 020E0BF8 0150a0e1
.loc_020E0BFC:
	cmp      r5, #0                   ; 020E0BFC 000055e3
	beq      .loc_020E0B54            ; 020E0C00 d3ffff0a
.loc_020E0C04:
	mov      r0, r5                   ; 020E0C04 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020E0C08 f081bde8


Sub_020E0C0C::
; Leaf function (calls nothing)
; arm at 0x020E0C0C, 0x8C bytes
; called from 2 known site(s)
	.arm
	cmp      r1, #7                   ; 020E0C0C 070051e3
	mov      r3, #0                   ; 020E0C10 0030a0e3
	addls    pc, pc, r1, lsl #2       ; 020E0C14 01f18f90
	b        .loc_020E0C90            ; 020E0C18 1c0000ea
.loc_020E0C1C:
	b        .loc_020E0C4C            ; 020E0C1C 0a0000ea
.loc_020E0C20:
	b        .loc_020E0C58            ; 020E0C20 0c0000ea
.loc_020E0C24:
	b        .loc_020E0C64            ; 020E0C24 0e0000ea
.loc_020E0C28:
	b        .loc_020E0C70            ; 020E0C28 100000ea
.loc_020E0C2C:
	b        .loc_020E0C7C            ; 020E0C2C 120000ea
.loc_020E0C30:
	b        .loc_020E0C88            ; 020E0C30 140000ea
.loc_020E0C34:
	b        .loc_020E0C3C            ; 020E0C34 000000ea
.loc_020E0C38:
	b        .loc_020E0C44            ; 020E0C38 010000ea
.loc_020E0C3C:
	tst      r0, r2                   ; 020E0C3C 020010e1
	b        .loc_020E0C5C            ; 020E0C40 050000ea
.loc_020E0C44:
	tst      r0, r2                   ; 020E0C44 020010e1
	b        .loc_020E0C50            ; 020E0C48 000000ea
.loc_020E0C4C:
	cmp      r0, r2                   ; 020E0C4C 020050e1
.loc_020E0C50:
	moveq    r3, #1                   ; 020E0C50 0130a003
	b        .loc_020E0C90            ; 020E0C54 0d0000ea
.loc_020E0C58:
	cmp      r0, r2                   ; 020E0C58 020050e1
.loc_020E0C5C:
	movne    r3, #1                   ; 020E0C5C 0130a013
	b        .loc_020E0C90            ; 020E0C60 0a0000ea
.loc_020E0C64:
	cmp      r0, r2                   ; 020E0C64 020050e1
	movle    r3, #1                   ; 020E0C68 0130a0d3
	b        .loc_020E0C90            ; 020E0C6C 070000ea
.loc_020E0C70:
	cmp      r0, r2                   ; 020E0C70 020050e1
	movlt    r3, #1                   ; 020E0C74 0130a0b3
	b        .loc_020E0C90            ; 020E0C78 040000ea
.loc_020E0C7C:
	cmp      r0, r2                   ; 020E0C7C 020050e1
	movge    r3, #1                   ; 020E0C80 0130a0a3
	b        .loc_020E0C90            ; 020E0C84 010000ea
.loc_020E0C88:
	cmp      r0, r2                   ; 020E0C88 020050e1
	movgt    r3, #1                   ; 020E0C8C 0130a0c3
.loc_020E0C90:
	mov      r0, r3                   ; 020E0C90 0300a0e1
	bx       lr                       ; 020E0C94 1eff2fe1


Sub_020E0C98::
; General logic (not yet identified)
; arm at 0x020E0C98, 0x88 bytes
; calls: Sub_020E0628, Sub_020E0C0C, Sub_020E0B38
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020E0C98 38402de9
	mov      r4, r1                   ; 020E0C9C 0140a0e1
	ldrsh    ip, [r4, #4]             ; 020E0CA0 f4c0d4e1
	mov      r5, r0                   ; 020E0CA4 0050a0e1
	ldrsh    r1, [r4, #2]             ; 020E0CA8 f210d4e1
	ldrsh    r2, [r4, #6]             ; 020E0CAC f620d4e1
	cmp      ip, #8                   ; 020E0CB0 08005ce3
	blo      .loc_020E0CC4            ; 020E0CB4 0200003a
	mov      r0, r4                   ; 020E0CB8 0400a0e1
	bl       Sub_020E0628             ; 020E0CBC 59feffeb
	pop      {r3, r4, r5, pc}         ; 020E0CC0 3880bde8
.loc_020E0CC4:
	ldrsh    r3, [r5, #0x32]          ; 020E0CC4 f233d5e1
	add      r0, r5, ip, lsl #2       ; 020E0CC8 0c0185e0
	add      r3, r3, #1               ; 020E0CCC 013083e2
	strh     r3, [r5, #0x32]          ; 020E0CD0 b233c5e1
	ldr      r0, [r0, #0x10]          ; 020E0CD4 100090e5
	bl       Sub_020E0C0C             ; 020E0CD8 cbffffeb
	cmp      r0, #0                   ; 020E0CDC 000050e3
	ldrsh    r0, [r5, #0x32]          ; 020E0CE0 f203d5e1
	beq      .loc_020E0D10            ; 020E0CE4 0900000a
	mov      r1, #1                   ; 020E0CE8 0110a0e3
	sub      r0, r0, #1               ; 020E0CEC 010040e2
	lsl      r0, r1, r0               ; 020E0CF0 1100a0e1
	ldrh     r2, [r5, #0x30]          ; 020E0CF4 b023d5e1
	lsl      r0, r0, #0x10            ; 020E0CF8 0008a0e1
	orr      r1, r2, r0, lsr #16      ; 020E0CFC 201882e1
	mov      r0, r4                   ; 020E0D00 0400a0e1
	strh     r1, [r5, #0x30]          ; 020E0D04 b013c5e1
	bl       Sub_020E0628             ; 020E0D08 46feffeb
	pop      {r3, r4, r5, pc}         ; 020E0D0C 3880bde8
.loc_020E0D10:
	mov      r1, r4                   ; 020E0D10 0410a0e1
	mov      r2, #7                   ; 020E0D14 0720a0e3
	bl       Sub_020E0B38             ; 020E0D18 86ffffeb
	pop      {r3, r4, r5, pc}         ; 020E0D1C 3880bde8


Sub_020E0D20::
; General logic (not yet identified)
; arm at 0x020E0D20, 0x48 bytes
; calls: Sub_020E0B38, Sub_020E0628
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020E0D20 08402de9
	ldrsh    lr, [r0, #0x32]          ; 020E0D24 f2e3d0e1
	ldrh     r3, [r0, #0x30]          ; 020E0D28 b033d0e1
	mov      ip, #1                   ; 020E0D2C 01c0a0e3
	sub      r2, lr, #1               ; 020E0D30 01204ee2
	tst      r3, ip, lsl r2           ; 020E0D34 1c0213e1
	lsl      r2, ip, r2               ; 020E0D38 1c22a0e1
	beq      .loc_020E0D50            ; 020E0D3C 0300000a
	mov      r0, lr                   ; 020E0D40 0e00a0e1
	mov      r2, #4                   ; 020E0D44 0420a0e3
	bl       Sub_020E0B38             ; 020E0D48 7affffeb
	pop      {r3, pc}                 ; 020E0D4C 0880bde8
.loc_020E0D50:
	lsl      r2, r2, #0x10            ; 020E0D50 0228a0e1
	orr      r2, r3, r2, lsr #16      ; 020E0D54 222883e1
	strh     r2, [r0, #0x30]          ; 020E0D58 b023c0e1
	mov      r0, r1                   ; 020E0D5C 0100a0e1
	bl       Sub_020E0628             ; 020E0D60 30feffeb
	pop      {r3, pc}                 ; 020E0D64 0880bde8


Sub_020E0D68::
; General logic (not yet identified)
; arm at 0x020E0D68, 0x90 bytes
; calls: Sub_020E0B38, Sub_020E0C0C, Sub_020E0628
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E0D68 70402de9
	mov      r6, r0                   ; 020E0D6C 0060a0e1
	ldrsh    r0, [r6, #0x32]          ; 020E0D70 f203d6e1
	ldrh     r3, [r6, #0x30]          ; 020E0D74 b033d6e1
	mov      r5, r1                   ; 020E0D78 0150a0e1
	sub      r2, r0, #1               ; 020E0D7C 012040e2
	mov      r4, #1                   ; 020E0D80 0140a0e3
	tst      r3, r4, lsl r2           ; 020E0D84 140213e1
	ldrsh    ip, [r5, #2]             ; 020E0D88 f2c0d5e1
	ldrsh    r3, [r5, #4]             ; 020E0D8C f430d5e1
	ldrsh    r2, [r5, #6]             ; 020E0D90 f620d5e1
	beq      .loc_020E0DA4            ; 020E0D94 0200000a
	mov      r2, #4                   ; 020E0D98 0420a0e3
	bl       Sub_020E0B38             ; 020E0D9C 65ffffeb
	pop      {r4, r5, r6, pc}         ; 020E0DA0 7080bde8
.loc_020E0DA4:
	add      r0, r6, r3, lsl #2       ; 020E0DA4 030186e0
	ldr      r0, [r0, #0x10]          ; 020E0DA8 100090e5
	mov      r1, ip                   ; 020E0DAC 0c10a0e1
	bl       Sub_020E0C0C             ; 020E0DB0 95ffffeb
	cmp      r0, #0                   ; 020E0DB4 000050e3
	beq      .loc_020E0DE4            ; 020E0DB8 0900000a
	ldrsh    r1, [r6, #0x32]          ; 020E0DBC f213d6e1
	ldrh     r2, [r6, #0x30]          ; 020E0DC0 b023d6e1
	mov      r0, r5                   ; 020E0DC4 0500a0e1
	sub      r1, r1, #1               ; 020E0DC8 011041e2
	lsl      r1, r4, r1               ; 020E0DCC 1411a0e1
	lsl      r1, r1, #0x10            ; 020E0DD0 0118a0e1
	orr      r1, r2, r1, lsr #16      ; 020E0DD4 211882e1
	strh     r1, [r6, #0x30]          ; 020E0DD8 b013c6e1
	bl       Sub_020E0628             ; 020E0DDC 11feffeb
	pop      {r4, r5, r6, pc}         ; 020E0DE0 7080bde8
.loc_020E0DE4:
	ldrsh    r0, [r6, #0x32]          ; 020E0DE4 f203d6e1
	mov      r1, r5                   ; 020E0DE8 0510a0e1
	mov      r2, #7                   ; 020E0DEC 0720a0e3
	bl       Sub_020E0B38             ; 020E0DF0 50ffffeb
	pop      {r4, r5, r6, pc}         ; 020E0DF4 7080bde8


Sub_020E0DF8::
; General logic (not yet identified)
; arm at 0x020E0DF8, 0x34 bytes
; calls: Sub_020E0628
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020E0DF8 08402de9
	ldrsh    r2, [r0, #0x32]          ; 020E0DFC f223d0e1
	mov      ip, #1                   ; 020E0E00 01c0a0e3
	ldrh     lr, [r0, #0x30]          ; 020E0E04 b0e3d0e1
	sub      r3, r2, #1               ; 020E0E08 013042e2
	mvn      r2, ip, lsl r3           ; 020E0E0C 1c23e0e1
	lsl      r2, r2, #0x10            ; 020E0E10 0228a0e1
	and      r2, lr, r2, lsr #16      ; 020E0E14 22280ee0
	strh     r2, [r0, #0x30]          ; 020E0E18 b023c0e1
	strh     r3, [r0, #0x32]          ; 020E0E1C b233c0e1
	mov      r0, r1                   ; 020E0E20 0100a0e1
	bl       Sub_020E0628             ; 020E0E24 fffdffeb
	pop      {r3, pc}                 ; 020E0E28 0880bde8


Sub_020E0E2C::
; General logic (not yet identified)
; arm at 0x020E0E2C, 0x1C bytes
; calls: SoundEffectPlay, Sub_020E0628
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020E0E2C 10402de9
	mov      r4, r1                   ; 020E0E30 0140a0e1
	ldrsh    r0, [r4, #2]             ; 020E0E34 f200d4e1
	bl       SoundEffectPlay          ; 020E0E38 e5acfeeb
	mov      r0, r4                   ; 020E0E3C 0400a0e1
	bl       Sub_020E0628             ; 020E0E40 f8fdffeb
	pop      {r4, pc}                 ; 020E0E44 1080bde8


Sub_020E0E48::
; General logic (not yet identified)
; arm at 0x020E0E48, 0x34 bytes
; calls: Sub_020E0628
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020E0E48 08402de9
	ldrsh    r2, [r1, #2]             ; 020E0E4C f220d1e1
	ldrsh    r3, [r1, #4]             ; 020E0E50 f430d1e1
	cmp      r2, #8                   ; 020E0E54 080052e3
	blo      .loc_020E0E68            ; 020E0E58 0200003a
	mov      r0, r1                   ; 020E0E5C 0100a0e1
	bl       Sub_020E0628             ; 020E0E60 f0fdffeb
	pop      {r3, pc}                 ; 020E0E64 0880bde8
.loc_020E0E68:
	add      r2, r0, r2, lsl #2       ; 020E0E68 022180e0
	mov      r0, r1                   ; 020E0E6C 0100a0e1
	str      r3, [r2, #0x10]          ; 020E0E70 103082e5
	bl       Sub_020E0628             ; 020E0E74 ebfdffeb
	pop      {r3, pc}                 ; 020E0E78 0880bde8


Thunk_020E0E7C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E0E7C, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020E0E7C 04c09fe5
	mov      r0, r1                   ; 020E0E80 0100a0e1
	bx       ip                       ; 020E0E84 1cff2fe1
	; func pointer -> Sub_020E0628
	.word    0x020E0628          ; 020E0E88


Thunk_020E0E8C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E0E8C, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020E0E8C 04c09fe5
	mov      r0, r1                   ; 020E0E90 0100a0e1
	bx       ip                       ; 020E0E94 1cff2fe1
	; func pointer -> Sub_020E0628
	.word    0x020E0628          ; 020E0E98


Thunk_020E0E9C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E0E9C, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020E0E9C 04c09fe5
	mov      r0, r1                   ; 020E0EA0 0100a0e1
	bx       ip                       ; 020E0EA4 1cff2fe1
	; func pointer -> Sub_020E0628
	.word    0x020E0628          ; 020E0EA8


Sub_020E0EAC::
; Leaf function (calls nothing)
; arm at 0x020E0EAC, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143E64
	ldr      r1, [pc, #8]             ; 020E0EAC 08109fe5
	lsl      r0, r0, #1               ; 020E0EB0 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0EB4 f00091e1
	bx       lr                       ; 020E0EB8 1eff2fe1
	.word    0x02143E64          ; 020E0EBC


Sub_020E0EC0::
; Leaf function (calls nothing)
; arm at 0x020E0EC0, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143E94
	ldr      r1, [pc, #8]             ; 020E0EC0 08109fe5
	lsl      r0, r0, #1               ; 020E0EC4 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0EC8 f00091e1
	bx       lr                       ; 020E0ECC 1eff2fe1
	.word    0x02143E94          ; 020E0ED0


Sub_020E0ED4::
; Leaf function (calls nothing)
; arm at 0x020E0ED4, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02143FAC
	ldr      r1, [pc, #8]             ; 020E0ED4 08109fe5
	lsl      r0, r0, #1               ; 020E0ED8 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0EDC f00091e1
	bx       lr                       ; 020E0EE0 1eff2fe1
	.word    0x02143FAC          ; 020E0EE4


Sub_020E0EE8::
; Leaf function (calls nothing)
; arm at 0x020E0EE8, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02143F2C
	ldr      r1, [pc, #8]             ; 020E0EE8 08109fe5
	lsl      r0, r0, #1               ; 020E0EEC 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0EF0 f00091e1
	bx       lr                       ; 020E0EF4 1eff2fe1
	.word    0x02143F2C          ; 020E0EF8


Sub_020E0EFC::
; Leaf function (calls nothing)
; arm at 0x020E0EFC, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143EC4
	ldr      r1, [pc, #8]             ; 020E0EFC 08109fe5
	lsl      r0, r0, #1               ; 020E0F00 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0F04 f00091e1
	bx       lr                       ; 020E0F08 1eff2fe1
	.word    0x02143EC4          ; 020E0F0C


Sub_020E0F10::
; Leaf function (calls nothing)
; arm at 0x020E0F10, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143E04
	ldr      r1, [pc, #8]             ; 020E0F10 08109fe5
	lsl      r0, r0, #1               ; 020E0F14 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0F18 f00091e1
	bx       lr                       ; 020E0F1C 1eff2fe1
	.word    0x02143E04          ; 020E0F20


Sub_020E0F24::
; Leaf function (calls nothing)
; arm at 0x020E0F24, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143EF4
	ldr      r1, [pc, #8]             ; 020E0F24 08109fe5
	lsl      r0, r0, #1               ; 020E0F28 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0F2C f00091e1
	bx       lr                       ; 020E0F30 1eff2fe1
	.word    0x02143EF4          ; 020E0F34


Sub_020E0F38::
; Leaf function (calls nothing)
; arm at 0x020E0F38, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021443BC
	ldr      r1, [pc, #8]             ; 020E0F38 08109fe5
	lsl      r0, r0, #1               ; 020E0F3C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0F40 f00091e1
	bx       lr                       ; 020E0F44 1eff2fe1
	.word    0x021443BC          ; 020E0F48


UiSub_020E0F4C::
; Leaf function (calls nothing)
; arm at 0x020E0F4C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021441B4
	ldr      r1, [pc, #8]             ; 020E0F4C 08109fe5
	lsl      r0, r0, #1               ; 020E0F50 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0F54 f00091e1
	bx       lr                       ; 020E0F58 1eff2fe1
	.word    0x021441B4          ; 020E0F5C


MenuSub_020E0F60::
; Leaf function (calls nothing)
; arm at 0x020E0F60, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143E34
	ldr      r1, [pc, #8]             ; 020E0F60 08109fe5
	lsl      r0, r0, #1               ; 020E0F64 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0F68 f00091e1
	bx       lr                       ; 020E0F6C 1eff2fe1
	.word    0x02143E34          ; 020E0F70


Sub_020E0F74::
; Leaf function (calls nothing)
; arm at 0x020E0F74, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143DEC
	ldr      r1, [pc, #8]             ; 020E0F74 08109fe5
	lsl      r0, r0, #1               ; 020E0F78 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0F7C f00091e1
	bx       lr                       ; 020E0F80 1eff2fe1
	.word    0x02143DEC          ; 020E0F84


Sub_020E0F88::
; Leaf function (calls nothing)
; arm at 0x020E0F88, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214403C
	ldr      r1, [pc, #8]             ; 020E0F88 08109fe5
	lsl      r0, r0, #1               ; 020E0F8C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0F90 f00091e1
	bx       lr                       ; 020E0F94 1eff2fe1
	.word    0x0214403C          ; 020E0F98


MenuSub_020E0F9C::
; Leaf function (calls nothing)
; arm at 0x020E0F9C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214409C
	ldr      r1, [pc, #8]             ; 020E0F9C 08109fe5
	lsl      r0, r0, #1               ; 020E0FA0 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0FA4 f00091e1
	bx       lr                       ; 020E0FA8 1eff2fe1
	.word    0x0214409C          ; 020E0FAC


Sub_020E0FB0::
; Leaf function (calls nothing)
; arm at 0x020E0FB0, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021444C4
	ldr      r1, [pc, #8]             ; 020E0FB0 08109fe5
	lsl      r0, r0, #1               ; 020E0FB4 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0FB8 f00091e1
	bx       lr                       ; 020E0FBC 1eff2fe1
	.word    0x021444C4          ; 020E0FC0


Sub_020E0FC4::
; Leaf function (calls nothing)
; arm at 0x020E0FC4, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143F64
	ldr      r1, [pc, #8]             ; 020E0FC4 08109fe5
	lsl      r0, r0, #1               ; 020E0FC8 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0FCC f00091e1
	bx       lr                       ; 020E0FD0 1eff2fe1
	.word    0x02143F64          ; 020E0FD4


Sub_020E0FD8::
; Leaf function (calls nothing)
; arm at 0x020E0FD8, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143FF4
	ldr      r1, [pc, #8]             ; 020E0FD8 08109fe5
	lsl      r0, r0, #1               ; 020E0FDC 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0FE0 f00091e1
	bx       lr                       ; 020E0FE4 1eff2fe1
	.word    0x02143FF4          ; 020E0FE8


Sub_020E0FEC::
; Leaf function (calls nothing)
; arm at 0x020E0FEC, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021442EC
	ldr      r1, [pc, #8]             ; 020E0FEC 08109fe5
	lsl      r0, r0, #1               ; 020E0FF0 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E0FF4 f00091e1
	bx       lr                       ; 020E0FF8 1eff2fe1
	.word    0x021442EC          ; 020E0FFC


Sub_020E1000::
; Leaf function (calls nothing)
; arm at 0x020E1000, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214424C
	ldr      r1, [pc, #8]             ; 020E1000 08109fe5
	lsl      r0, r0, #1               ; 020E1004 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E1008 f00091e1
	bx       lr                       ; 020E100C 1eff2fe1
	.word    0x0214424C          ; 020E1010


Sub_020E1014::
; Leaf function (calls nothing)
; arm at 0x020E1014, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214411C
	ldr      r1, [pc, #8]             ; 020E1014 08109fe5
	lsl      r0, r0, #1               ; 020E1018 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020E101C f00091e1
	bx       lr                       ; 020E1020 1eff2fe1
	.word    0x0214411C          ; 020E1024


MenuScreen57Start::
; General logic (not yet identified)
; arm at 0x020E1028, 0x94 bytes
; calls: MenuSub_020E124C, UiBackgroundLoad, UiObjSlotsResetOrFree, MenuSub_020E1260, UiCreateObjects, MenuSub_020E10F8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E1028 70402de9
	mov      r4, r0                   ; 020E102C 0040a0e1
	ldr      r0, [r4, #0x44]          ; 020E1030 440094e5
	mov      r6, #0                   ; 020E1034 0060a0e3
	ldrsh    r2, [r0]                 ; 020E1038 f020d0e1
	ldr      r1, [r4, #0x8c]          ; 020E103C 8c1094e5
	mov      r0, r6                   ; 020E1040 0600a0e1
	add      r2, r4, r2, lsl #2       ; 020E1044 022184e0
	ldr      r2, [r2, #0x74]          ; 020E1048 742092e5
	str      r2, [r1, #0x1cc]         ; 020E104C cc2181e5
	ldr      r2, [r4, #0x4c]          ; 020E1050 4c2094e5
	ldr      r1, [r4, #0x8c]          ; 020E1054 8c1094e5
	ldrsh    r2, [r2]                 ; 020E1058 f020d2e1
	add      r1, r1, #0x200           ; 020E105C 021c81e2
	strh     r2, [r1, #0x18]          ; 020E1060 b821c1e1
	bl       MenuSub_020E124C         ; 020E1064 780000eb
	mov      r5, #1                   ; 020E1068 0150a0e3
	mov      r1, r0                   ; 020E106C 0010a0e1
	mov      r0, r4                   ; 020E1070 0400a0e1
	mov      r2, r5                   ; 020E1074 0520a0e1
	bl       UiBackgroundLoad         ; 020E1078 749bffeb
	mov      r0, r4                   ; 020E107C 0400a0e1
	mov      r1, r6                   ; 020E1080 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020E1084 b096ffeb
	mov      r0, r6                   ; 020E1088 0600a0e1
	bl       MenuSub_020E1260         ; 020E108C 730000eb
	mov      r2, r5                   ; 020E1090 0520a0e1
	mov      r1, r0                   ; 020E1094 0010a0e1
	mov      r0, r4                   ; 020E1098 0400a0e1
	bl       UiCreateObjects          ; 020E109C 1f97ffeb
	mov      r0, r4                   ; 020E10A0 0400a0e1
	bl       MenuSub_020E10F8         ; 020E10A4 130000eb
	ldr      r1, [r4, #0x8c]          ; 020E10A8 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020E10AC d40191e5
	orr      r0, r0, #1               ; 020E10B0 010080e3
	str      r0, [r1, #0x1d4]         ; 020E10B4 d40181e5
	pop      {r4, r5, r6, pc}         ; 020E10B8 7080bde8


MenuScreen57Update::
; General logic (not yet identified)
; arm at 0x020E10BC, 0x10 bytes
; calls: TaskGetCurrent, MenuSub_020E1148
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020E10BC 08402de9
	bl       TaskGetCurrent           ; 020E10C0 1e60feeb
	bl       MenuSub_020E1148         ; 020E10C4 1f0000eb
	pop      {r3, pc}                 ; 020E10C8 0880bde8


MenuScreen57End::
; General logic (not yet identified)
; arm at 0x020E10CC, 0x2C bytes
; calls: TaskGetCurrent, UiObjSlotsResetOrFree, MenuSub_020B3A28, UiBackgroundFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020E10CC 38402de9
	bl       TaskGetCurrent           ; 020E10D0 1a60feeb
	mov      r4, #1                   ; 020E10D4 0140a0e3
	mov      r5, r0                   ; 020E10D8 0050a0e1
	mov      r1, r4                   ; 020E10DC 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020E10E0 9996ffeb
	bl       MenuSub_020B3A28         ; 020E10E4 4f4affeb
	mov      r0, r5                   ; 020E10E8 0500a0e1
	mov      r1, r4                   ; 020E10EC 0410a0e1
	bl       UiBackgroundFree         ; 020E10F0 819bffeb
	pop      {r3, r4, r5, pc}         ; 020E10F4 3880bde8


MenuSub_020E10F8::
; General logic (not yet identified)
; arm at 0x020E10F8, 0x50 bytes
; calls: MenuSub_020B3974
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020E10F8 08402de9
	sub      sp, sp, #0x10            ; 020E10FC 10d04de2
	ldr      r2, [r0, #0x20]          ; 020E1100 202090e5
	mov      r1, #1                   ; 020E1104 0110a0e3
	str      r2, [sp]                 ; 020E1108 00208de5
	ldr      r3, [r0, #0x24]          ; 020E110C 243090e5
	mov      r2, #0x20                ; 020E1110 2020a0e3
	strh     r1, [sp, #8]             ; 020E1114 b810cde1
	str      r3, [sp, #4]             ; 020E1118 04308de5
	ldr      r3, [r0, #0x2c]          ; 020E111C 2c3090e5
	add      r1, sp, #0               ; 020E1120 00108de2
	strh     r3, [sp, #0xa]           ; 020E1124 ba30cde1
	strh     r2, [sp, #0xc]           ; 020E1128 bc20cde1
	ldr      r2, [r0, #0x8c]          ; 020E112C 8c2090e5
	mov      r0, #0x200               ; 020E1130 020ca0e3
	ldr      r2, [r2, #0x1cc]         ; 020E1134 cc2192e5
	ldrsh    r2, [r2, #0xc]           ; 020E1138 fc20d2e1
	bl       MenuSub_020B3974         ; 020E113C 0c4affeb
	add      sp, sp, #0x10            ; 020E1140 10d08de2
	pop      {r3, pc}                 ; 020E1144 0880bde8


MenuSub_020E1148::
; General logic (not yet identified)
; arm at 0x020E1148, 0x104 bytes
; calls: PadGetPressed, MenuSub_020E1270, TouchFindRect, UiFadeOut, SoundEffectPlay, Sub_020BBA54
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020E1148 f0402de9
	sub      sp, sp, #0x14            ; 020E114C 14d04de2
	mov      r4, r0                   ; 020E1150 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020E1154 8c0094e5
	mov      r7, #0                   ; 020E1158 0070a0e3
	ldr      r0, [r0, #0x1d4]         ; 020E115C d40190e5
	tst      r0, #0x10000000          ; 020E1160 010210e3
	addne    sp, sp, #0x14            ; 020E1164 14d08d12
	popne    {r4, r5, r6, r7, pc}     ; 020E1168 f080bd18
	bl       PadGetPressed            ; 020E116C 9364feeb
	mov      r6, r0                   ; 020E1170 0060a0e1
	mov      r0, r7                   ; 020E1174 0700a0e1
	bl       MenuSub_020E1270         ; 020E1178 3c0000eb
	mov      r5, #1                   ; 020E117C 0150a0e3
	mov      r1, r0                   ; 020E1180 0010a0e1
	mov      r0, r7                   ; 020E1184 0700a0e1
	mov      r2, r5                   ; 020E1188 0520a0e1
	bl       TouchFindRect            ; 020E118C 5e5effeb
	mov      r0, r7                   ; 020E1190 0700a0e1
	bl       MenuSub_020E1270         ; 020E1194 350000eb
	mov      r1, r0                   ; 020E1198 0010a0e1
	mov      r0, r5                   ; 020E119C 0500a0e1
	mov      r2, r5                   ; 020E11A0 0520a0e1
	bl       TouchFindRect            ; 020E11A4 585effeb
	tst      r6, #2                   ; 020E11A8 020016e3
	bne      .loc_020E11B8            ; 020E11AC 0100001a
	cmp      r0, #0                   ; 020E11B0 000050e3
	bne      .loc_020E11BC            ; 020E11B4 0000001a
.loc_020E11B8:
	mov      r7, #1                   ; 020E11B8 0170a0e3
.loc_020E11BC:
	cmp      r7, #0                   ; 020E11BC 000057e3
	beq      .loc_020E11E4            ; 020E11C0 0700000a
	cmp      r7, #1                   ; 020E11C4 010057e3
	bne      .loc_020E11E4            ; 020E11C8 0500001a
	bl       UiFadeOut                ; 020E11CC 509cffeb
	ldr      r1, [r4, #0x8c]          ; 020E11D0 8c1094e5
	mov      r2, #9                   ; 020E11D4 0920a0e3
	mov      r0, #2                   ; 020E11D8 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020E11DC d82181e5
	bl       SoundEffectPlay          ; 020E11E0 fbabfeeb
.loc_020E11E4:
	ldr      r1, [r4, #0x8c]          ; 020E11E4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020E11E8 d40191e5
	tst      r0, #1                   ; 020E11EC 010010e3
	addeq    sp, sp, #0x14            ; 020E11F0 14d08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020E11F4 f080bd08
	add      r0, r1, #0x200           ; 020E11F8 020c81e2
	ldrsh    r1, [r0, #0x18]          ; 020E11FC f811d0e1
	mov      r2, #0xe                 ; 020E1200 0e20a0e3
	add      r0, sp, #4               ; 020E1204 04008de2
	sub      ip, sp, #0xc             ; 020E1208 0cc04de2
	str      r2, [sp, #4]             ; 020E120C 04208de5
	strh     r1, [sp, #0xc]           ; 020E1210 bc10cde1
	ldm      r0, {r0, r1, r2, r3}     ; 020E1214 0f0090e8
	stm      ip, {r0, r1, r2, r3}     ; 020E1218 0f008ce8
	ldr      r0, [r4, #0x1c]          ; 020E121C 1c0094e5
	ldm      ip, {r1, r2, r3}         ; 020E1220 0e009ce8
	rsb      r0, r0, #1               ; 020E1224 010060e2
	lsl      r0, r0, #0x10            ; 020E1228 0008a0e1
	asr      r0, r0, #0x10            ; 020E122C 4008a0e1
	bl       Sub_020BBA54             ; 020E1230 076affeb
	ldr      r1, [r4, #0x8c]          ; 020E1234 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020E1238 d40191e5
	bic      r0, r0, #1               ; 020E123C 0100c0e3
	str      r0, [r1, #0x1d4]         ; 020E1240 d40181e5
	add      sp, sp, #0x14            ; 020E1244 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020E1248 f080bde8


MenuSub_020E124C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020E124C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214460C
	ldr      r2, [pc, #8]             ; 020E124C 08209fe5
	mov      r1, #0xa                 ; 020E1250 0a10a0e3
	mla      r0, r1, r0, r2           ; 020E1254 912020e0
	bx       lr                       ; 020E1258 1eff2fe1
	.word    0x0214460C          ; 020E125C


MenuSub_020E1260::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E1260, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02144616
	ldr      r1, [pc, #4]             ; 020E1260 04109fe5
	add      r0, r1, r0, lsl #4       ; 020E1264 000281e0
	bx       lr                       ; 020E1268 1eff2fe1
	.word    0x02144616          ; 020E126C


MenuSub_020E1270::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E1270, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02144604
	ldr      r1, [pc, #4]             ; 020E1270 04109fe5
	add      r0, r1, r0, lsl #1       ; 020E1274 800081e0
	bx       lr                       ; 020E1278 1eff2fe1
	.word    0x02144604          ; 020E127C


Thunk_020E1280::
; Thunk/veneer: forwards control to another routine
; arm at 0x020E1280, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 020E1280 04109fe5
	str      r0, [r1, #0x14]          ; 020E1284 140081e5
	bx       lr                       ; 020E1288 1eff2fe1
	.word    0x0223B3C4          ; 020E128C


Sub_020E1290::
; Contains a loop
; arm at 0x020E1290, 0x230 bytes
; calls: MusicGetCurrent, SaveDigimonGet, DigimonUidValid, SpeciesGetInfo, MiCpuFill8, MusicPlay, Sub_020E14C0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020E1290 f8432de9
	mov      r5, #0                   ; 020E1294 0050a0e3
.loc_020E1298:
	ldr      r7, [pc, #0x214]         ; 020E1298 14729fe5
	ldrsh    r0, [r7]                 ; 020E129C f000d7e1
	cmp      r0, #0                   ; 020E12A0 000050e3
	bne      .loc_020E12CC            ; 020E12A4 0800001a
	bl       MusicGetCurrent          ; 020E12A8 9aabfeeb
	str      r0, [r7, #8]             ; 020E12AC 080087e5
	str      r5, [r7, #0x10]          ; 020E12B0 105087e5
	str      r5, [r7, #0xc]           ; 020E12B4 0c5087e5
	ldrsh    r1, [r7]                 ; 020E12B8 f010d7e1
	sub      r0, r5, #1               ; 020E12BC 010045e2
	add      r1, r1, #1               ; 020E12C0 011081e2
	strh     r1, [r7]                 ; 020E12C4 b010c7e1
	b        .loc_020E1430            ; 020E12C8 580000ea
.loc_020E12CC:
	cmp      r0, #1                   ; 020E12CC 010050e3
	bne      .loc_020E1408            ; 020E12D0 4c00001a
	ldr      r0, [r7, #0xc]           ; 020E12D4 0c0097e5
	bl       SaveDigimonGet           ; 020E12D8 e132ffeb
	str      r0, [r7, #0x18]          ; 020E12DC 180087e5
	bl       DigimonUidValid          ; 020E12E0 e832ffeb
	cmp      r0, #1                   ; 020E12E4 010050e3
	bne      .loc_020E13D8            ; 020E12E8 3a00001a
	ldr      r0, [r7, #0x18]          ; 020E12EC 180097e5
	ldrsh    r0, [r0, #0xc]           ; 020E12F0 fc00d0e1
	bl       SpeciesGetInfo           ; 020E12F4 372dffeb
	ldr      r4, [pc, #0x1b8]         ; 020E12F8 b8419fe5
	mov      r6, r0                   ; 020E12FC 0060a0e1
	mov      r0, r4                   ; 020E1300 0400a0e1
	mov      r1, #0xff                ; 020E1304 ff10a0e3
	mov      r2, #0x10                ; 020E1308 1020a0e3
	bl       MiCpuFill8               ; 020E130C 1d9bfceb
	mov      ip, #0                   ; 020E1310 00c0a0e3
	ldr      lr, [r7, #0x18]          ; 020E1314 18e097e5
	mov      r0, ip                   ; 020E1318 0c00a0e1
	mov      r8, #1                   ; 020E131C 0180a0e3
	mvn      r7, #0                   ; 020E1320 0070e0e3
.loc_020E1324:
	ldrb     r1, [lr, #0x21]          ; 020E1324 2110dee5
	tst      r1, r8, lsl r0           ; 020E1328 180011e1
	beq      .loc_020E13C4            ; 020E132C 2400000a
	ldr      r1, [r6]                 ; 020E1330 001096e5
	add      r1, r1, r0, lsl #1       ; 020E1334 801081e0
	ldrsh    r1, [r1, #0x1e]          ; 020E1338 fe11d1e1
	cmp      r1, r7                   ; 020E133C 070051e1
	beq      .loc_020E13D8            ; 020E1340 2400000a
	mov      sb, r5                   ; 020E1344 0590a0e1
	mov      r3, r5                   ; 020E1348 0530a0e1
.loc_020E134C:
	add      r2, lr, r3, lsl #1       ; 020E134C 83208ee0
	ldrsh    r2, [r2, #0x46]          ; 020E1350 f624d2e1
	cmp      r2, r7                   ; 020E1354 070052e1
	cmpne    r1, r2                   ; 020E1358 02005111
	bne      .loc_020E138C            ; 020E135C 0a00001a
	add      r2, lr, r3, lsl #1       ; 020E1360 83208ee0
	strh     r1, [r2, #0x46]          ; 020E1364 b614c2e1
	mvn      r2, r8, lsl r0           ; 020E1368 1820e0e1
	add      r3, sb, #1               ; 020E136C 013089e2
	lsl      sb, r3, #0x10            ; 020E1370 0398a0e1
	ldrb     r3, [lr, #0x21]          ; 020E1374 2130dee5
	and      r2, r2, #0xff            ; 020E1378 ff2002e2
	asr      sb, sb, #0x10            ; 020E137C 4998a0e1
	and      r2, r3, r2               ; 020E1380 022003e0
	strb     r2, [lr, #0x21]          ; 020E1384 2120cee5
	b        .loc_020E13A0            ; 020E1388 040000ea
.loc_020E138C:
	add      r2, r3, #1               ; 020E138C 012083e2
	lsl      r2, r2, #0x10            ; 020E1390 0228a0e1
	asr      r3, r2, #0x10            ; 020E1394 4238a0e1
	cmp      r3, #4                   ; 020E1398 040053e3
	blt      .loc_020E134C            ; 020E139C eaffffba
.loc_020E13A0:
	cmp      sb, #0                   ; 020E13A0 000059e3
	bne      .loc_020E13C4            ; 020E13A4 0600001a
	ldm      lr, {r2, r3}             ; 020E13A8 0c009ee8
	stm      r4, {r2, r3}             ; 020E13AC 0c0084e8
	add      sb, ip, #1               ; 020E13B0 01908ce2
	add      r3, r4, ip, lsl #1       ; 020E13B4 8c3084e0
	lsl      r2, sb, #0x10            ; 020E13B8 0928a0e1
	strh     r1, [r3, #8]             ; 020E13BC b810c3e1
	asr      ip, r2, #0x10            ; 020E13C0 42c8a0e1
.loc_020E13C4:
	add      r0, r0, #1               ; 020E13C4 010080e2
	lsl      r0, r0, #0x10            ; 020E13C8 0008a0e1
	asr      r0, r0, #0x10            ; 020E13CC 4008a0e1
	cmp      r0, #4                   ; 020E13D0 040050e3
	blt      .loc_020E1324            ; 020E13D4 d2ffffba
.loc_020E13D8:
	ldr      r1, [pc, #0xd4]          ; 020E13D8 d4109fe5
	mvn      r0, #0                   ; 020E13DC 0000e0e3
	ldr      r2, [r1, #0x2c]          ; 020E13E0 2c2091e5
	ldr      r4, [r1, #0x28]          ; 020E13E4 284091e5
	cmp      r2, r0                   ; 020E13E8 000052e1
	cmpeq    r4, r0                   ; 020E13EC 00005401
	ldrsheq  r0, [r1]                 ; 020E13F0 f000d101
	addeq    r0, r0, #1               ; 020E13F4 01008002
	strheq   r0, [r1]                 ; 020E13F8 b000c101
	movne    r0, #3                   ; 020E13FC 0300a013
	strhne   r0, [r1]                 ; 020E1400 b000c111
	b        .loc_020E1298            ; 020E1404 a3ffffea
.loc_020E1408:
	cmp      r0, #2                   ; 020E1408 020050e3
	bne      .loc_020E1468            ; 020E140C 1500001a
	ldr      r0, [r7, #0xc]           ; 020E1410 0c0097e5
	add      r0, r0, #1               ; 020E1414 010080e2
	str      r0, [r7, #0xc]           ; 020E1418 0c0087e5
	cmp      r0, #0x28                ; 020E141C 280050e3
	bge      .loc_020E143C            ; 020E1420 050000aa
	mov      r0, #1                   ; 020E1424 0100a0e3
	strh     r0, [r7]                 ; 020E1428 b000c7e1
	sub      r0, r0, #2               ; 020E142C 020040e2
.loc_020E1430:
	str      r0, [r7, #0x28]          ; 020E1430 280087e5
	str      r0, [r7, #0x2c]          ; 020E1434 2c0087e5
	b        .loc_020E1298            ; 020E1438 96ffffea
.loc_020E143C:
	ldr      r0, [r7, #0x14]          ; 020E143C 140097e5
	cmp      r0, #0                   ; 020E1440 000050e3
	ldrne    r0, [r7, #0x10]          ; 020E1444 10009715
	cmpne    r0, #0                   ; 020E1448 00005013
	beq      .loc_020E1458            ; 020E144C 0100000a
	ldr      r0, [r7, #8]             ; 020E1450 080097e5
	bl       MusicPlay                ; 020E1454 e1aafeeb
.loc_020E1458:
	ldr      r0, [pc, #0x54]          ; 020E1458 54009fe5
	strh     r5, [r0]                 ; 020E145C b050c0e1
	mov      r0, #1                   ; 020E1460 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E1464 f883bde8
.loc_020E1468:
	cmp      r0, #3                   ; 020E1468 030050e3
	bne      .loc_020E148C            ; 020E146C 0600001a
	ldr      r0, [pc, #0x44]          ; 020E1470 44009fe5
	ldr      r1, [pc, #0x3c]          ; 020E1474 3c109fe5
	bl       Sub_020E14C0             ; 020E1478 100000eb
	ldrsh    r0, [r7]                 ; 020E147C f000d7e1
	add      r0, r0, #1               ; 020E1480 010080e2
	strh     r0, [r7]                 ; 020E1484 b000c7e1
	b        .loc_020E14AC            ; 020E1488 070000ea
.loc_020E148C:
	cmp      r0, #4                   ; 020E148C 040050e3
	ldreq    r0, [r7, #0x1c]          ; 020E1490 1c009705
	cmpeq    r0, #0                   ; 020E1494 00005003
	moveq    r0, #2                   ; 020E1498 0200a003
	strheq   r0, [r7]                 ; 020E149C b000c701
	ldreq    r0, [r7, #0x10]          ; 020E14A0 10009705
	addeq    r0, r0, #1               ; 020E14A4 01008002
	streq    r0, [r7, #0x10]          ; 020E14A8 10008705
.loc_020E14AC:
	mov      r0, #0                   ; 020E14AC 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020E14B0 f883bde8
	.word    0x0223B3C4          ; 020E14B4
	.word    0x0223B3EC          ; 020E14B8
	.word    0x00000203          ; 020E14BC


Sub_020E14C0::
; General logic (not yet identified)
; arm at 0x020E14C0, 0xB4 bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, MiCpuFill8, MiCpuCopy8, Display_020E1574, BlendSetPercent
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020E14C0 f8402de9
	mov      r2, r0                   ; 020E14C4 0020a0e1
	mov      r4, r1                   ; 020E14C8 0140a0e1
	; func pointer
	ldr      r0, [pc, #0x90]          ; 020E14CC 90009fe5
	mov      r1, r2                   ; 020E14D0 0210a0e1
	bl       TaskCreate               ; 020E14D4 d45efeeb
	ldr      r1, [pc, #0x88]          ; 020E14D8 88109fe5
	; func pointer
	ldr      r2, [pc, #0x88]          ; 020E14DC 88209fe5
	str      r0, [r1, #0x1c]          ; 020E14E0 1c0081e5
	str      r2, [r0, #0x10]          ; 020E14E4 102080e5
	ldr      r1, [pc, #0x80]          ; 020E14E8 80109fe5
	mov      r2, #4                   ; 020E14EC 0420a0e3
	ldr      r0, [r1]                 ; 020E14F0 000091e5
	mov      r1, #0x324               ; 020E14F4 c91fa0e3
	bl       HeapAlloc                ; 020E14F8 731cfdeb
	movs     r7, r0                   ; 020E14FC 0070b0e1
	beq      .loc_020E1508            ; 020E1500 0000000a
	bl       AllocCountInc            ; 020E1504 0363feeb
.loc_020E1508:
	ldr      r5, [pc, #0x58]          ; 020E1508 58509fe5
	mov      r6, #0                   ; 020E150C 0060a0e3
	ldr      r0, [r5, #0x1c]          ; 020E1510 1c0095e5
	mov      r1, r6                   ; 020E1514 0610a0e1
	str      r7, [r0, #0x1c]          ; 020E1518 1c7080e5
	ldr      r0, [r5, #0x1c]          ; 020E151C 1c0095e5
	mov      r2, #0x324               ; 020E1520 c92fa0e3
	ldr      r0, [r0, #0x1c]          ; 020E1524 1c0090e5
	bl       MiCpuFill8               ; 020E1528 969afceb
	ldr      r1, [r5, #0x1c]          ; 020E152C 1c1095e5
	mov      r0, r4                   ; 020E1530 0400a0e1
	ldr      r1, [r1, #0x1c]          ; 020E1534 1c1091e5
	mov      r2, #0x10                ; 020E1538 1020a0e3
	add      r1, r1, #0x22c           ; 020E153C 8b1f81e2
	bl       MiCpuCopy8               ; 020E1540 ee9afceb
	bl       Display_020E1574         ; 020E1544 0a0000eb
	mov      r0, r6                   ; 020E1548 0600a0e1
	str      r6, [sp]                 ; 020E154C 00608de5
	mov      r1, #5                   ; 020E1550 0510a0e3
	mov      r2, #0x3a                ; 020E1554 3a20a0e3
	mov      r3, #0x64                ; 020E1558 6430a0e3
	bl       BlendSetPercent          ; 020E155C 587afeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020E1560 f880bde8
	; func pointer -> Sub_020E18BC
	.word    0x020E18BC          ; 020E1564
	.word    0x0223B3C4          ; 020E1568
	; func pointer -> Sub_020E15D0
	.word    0x020E15D0          ; 020E156C
	.word    0x02173614          ; 020E1570


Display_020E1574::
; General logic (not yet identified)
; arm at 0x020E1574, 0x5C bytes, class: display
; calls: Memset_020CA784, ModeChange, ResourceRefAcquire
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020E1574 10402de9
	ldr      r3, [pc, #0x4c]          ; 020E1578 4c309fe5
	mov      r4, #0                   ; 020E157C 0040a0e3
	ldr      r1, [r3, #0x1c]          ; 020E1580 1c1093e5
	mov      r0, r4                   ; 020E1584 0400a0e1
	ldr      r2, [r1, #0x1c]          ; 020E1588 1c2091e5
	mov      r1, #5                   ; 020E158C 0510a0e3
	add      r2, r2, #0x200           ; 020E1590 022c82e2
	strh     r4, [r2, #0x3c]          ; 020E1594 bc43c2e1
	ldr      r2, [r3, #0x1c]          ; 020E1598 1c2093e5
	ldr      r2, [r2, #0x1c]          ; 020E159C 1c2092e5
	add      r2, r2, #0x200           ; 020E15A0 022c82e2
	strh     r4, [r2, #0x3e]          ; 020E15A4 be43c2e1
	ldr      r2, [r3, #0x1c]          ; 020E15A8 1c2093e5
	ldr      r2, [r2, #0x1c]          ; 020E15AC 1c2092e5
	add      r2, r2, #0x184           ; 020E15B0 612f82e2
	bl       Memset_020CA784          ; 020E15B4 72a4ffeb
	mov      r0, #8                   ; 020E15B8 0800a0e3
	bl       ModeChange               ; 020E15BC 5289feeb
	mov      r0, r4                   ; 020E15C0 0400a0e1
	bl       ResourceRefAcquire       ; 020E15C4 d89dfeeb
	pop      {r4, pc}                 ; 020E15C8 1080bde8
	.word    0x0223B3C4          ; 020E15CC


Sub_020E15D0::
; General logic (not yet identified)
; arm at 0x020E15D0, 0xE0 bytes
; calls: Sub_020E1838, Sub_020CA888, GfxDrawClipped, CanvasClear, GfxResourceFree, AllocCountDec, HeapFree, ResourceRefRelease ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020E15D0 30402de9
	sub      sp, sp, #0xc             ; 020E15D4 0cd04de2
	bl       Sub_020E1838             ; 020E15D8 960000eb
	ldr      r5, [pc, #0xc4]          ; 020E15DC c4509fe5
	mov      r4, #0                   ; 020E15E0 0040a0e3
	ldr      r1, [r5, #0x1c]          ; 020E15E4 1c1095e5
	mov      r0, r4                   ; 020E15E8 0400a0e1
	ldr      r2, [r1, #0x1c]          ; 020E15EC 1c2091e5
	mov      r1, #5                   ; 020E15F0 0510a0e3
	add      r2, r2, #0x184           ; 020E15F4 612f82e2
	bl       Sub_020CA888             ; 020E15F8 a2a4ffeb
	mov      r0, #0x20                ; 020E15FC 2000a0e3
	str      r0, [sp]                 ; 020E1600 00008de5
	mov      r0, #0x18                ; 020E1604 1800a0e3
	stmib    sp, {r0, r4}             ; 020E1608 11008de9
	mov      r1, r4                   ; 020E160C 0410a0e1
	mov      r2, r4                   ; 020E1610 0420a0e1
	mov      r3, r4                   ; 020E1614 0430a0e1
	mov      r0, #1                   ; 020E1618 0100a0e3
	bl       GfxDrawClipped           ; 020E161C b46ffeeb
	ldr      r0, [r5, #0x1c]          ; 020E1620 1c0095e5
	ldr      r1, [r0, #0x1c]          ; 020E1624 1c1090e5
	add      r0, r1, #0x200           ; 020E1628 020c81e2
	ldrsh    r0, [r0, #0x44]          ; 020E162C f404d0e1
	cmp      r0, #0                   ; 020E1630 000050e3
	beq      .loc_020E1660            ; 020E1634 0900000a
	add      r0, r1, #0x19c           ; 020E1638 670f81e2
	bl       CanvasClear              ; 020E163C 239ffeeb
	ldr      r0, [r5, #0x1c]          ; 020E1640 1c0095e5
	ldr      r0, [r0, #0x1c]          ; 020E1644 1c0090e5
	add      r0, r0, #0x19c           ; 020E1648 670f80e2
	bl       GfxResourceFree          ; 020E164C f19efeeb
	ldr      r0, [r5, #0x1c]          ; 020E1650 1c0095e5
	ldr      r0, [r0, #0x1c]          ; 020E1654 1c0090e5
	add      r0, r0, #0x200           ; 020E1658 020c80e2
	strh     r4, [r0, #0x44]          ; 020E165C b444c0e1
.loc_020E1660:
	ldr      r0, [pc, #0x40]          ; 020E1660 40009fe5
	ldr      r0, [r0, #0x1c]          ; 020E1664 1c0090e5
	ldr      r4, [r0, #0x1c]          ; 020E1668 1c4090e5
	cmp      r4, #0                   ; 020E166C 000054e3
	beq      .loc_020E168C            ; 020E1670 0500000a
	beq      .loc_020E167C            ; 020E1674 0000000a
	bl       AllocCountDec            ; 020E1678 ac62feeb
.loc_020E167C:
	ldr      r0, [pc, #0x28]          ; 020E167C 28009fe5
	mov      r1, r4                   ; 020E1680 0410a0e1
	ldr      r0, [r0]                 ; 020E1684 000090e5
	bl       HeapFree                 ; 020E1688 1b1cfdeb
.loc_020E168C:
	ldr      r1, [pc, #0x14]          ; 020E168C 14109fe5
	mov      r0, #0                   ; 020E1690 0000a0e3
	str      r0, [r1, #0x1c]          ; 020E1694 1c0081e5
	bl       ResourceRefRelease       ; 020E1698 c19dfeeb
	bl       Display_02083B54         ; 020E169C 2c89feeb
	add      sp, sp, #0xc             ; 020E16A0 0cd08de2
	pop      {r4, r5, pc}             ; 020E16A4 3080bde8
	.word    0x0223B3C4          ; 020E16A8
	.word    0x02173614          ; 020E16AC


Sub_020E16B0::
; General logic (not yet identified)
; arm at 0x020E16B0, 0x188 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC, Thunk_02088E5C, CanvasDrawText, CanvasUpload, CanvasClear
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020E16B0 f0472de9
	sub      sp, sp, #0x48            ; 020E16B4 48d04de2
	ldr      r4, [pc, #0x174]         ; 020E16B8 74419fe5
	mov      sb, r0                   ; 020E16BC 0090a0e1
	ldr      r0, [r4, #0x1c]          ; 020E16C0 1c0094e5
	mov      r8, r1                   ; 020E16C4 0180a0e1
	ldr      r1, [r0, #0x1c]          ; 020E16C8 1c1090e5
	add      r0, r1, #0x200           ; 020E16CC 020c81e2
	ldrsh    r0, [r0, #0x50]          ; 020E16D0 f005d0e1
	cmp      r0, #0                   ; 020E16D4 000050e3
	bne      .loc_020E17F4            ; 020E16D8 4500001a
	mov      r6, #0x37                ; 020E16DC 3760a0e3
	mov      r7, #0                   ; 020E16E0 0070a0e3
	mov      r3, #0x26                ; 020E16E4 2630a0e3
	mov      r2, #0x20                ; 020E16E8 2020a0e3
	mov      r1, #5                   ; 020E16EC 0510a0e3
	mov      r0, r6                   ; 020E16F0 0600a0e1
	strh     r7, [sp, #0x10]          ; 020E16F4 b071cde1
	strh     r3, [sp, #0x12]          ; 020E16F8 b231cde1
	strh     r2, [sp, #0x14]          ; 020E16FC b421cde1
	strh     r1, [sp, #0x16]          ; 020E1700 b611cde1
	strh     r7, [sp, #0xc]           ; 020E1704 bc70cde1
	strh     r7, [sp, #0xe]           ; 020E1708 be70cde1
	bl       ImageLoad                ; 020E170C 859afeeb
	mov      r5, #7                   ; 020E1710 0750a0e3
	mov      sl, #1                   ; 020E1714 01a0a0e3
	add      r0, sp, #0x10            ; 020E1718 10008de2
	str      r5, [sp]                 ; 020E171C 00508de5
	str      r0, [sp, #4]             ; 020E1720 04008de5
	add      r2, sp, #0xc             ; 020E1724 0c208de2
	str      r2, [sp, #8]             ; 020E1728 08208de5
	mov      r0, r7                   ; 020E172C 0700a0e1
	mov      r1, sl                   ; 020E1730 0a10a0e1
	mov      r2, r6                   ; 020E1734 0620a0e1
	mov      r3, r7                   ; 020E1738 0730a0e1
	bl       Sub_02087A48             ; 020E173C c198feeb
	mov      r0, r6                   ; 020E1740 0600a0e1
	bl       Sub_020881FC             ; 020E1744 ac9afeeb
	mov      r0, #8                   ; 020E1748 0800a0e3
	str      r0, [sp, #0x28]          ; 020E174C 28008de5
	mov      r0, #0xd                 ; 020E1750 0d00a0e3
	str      r0, [sp, #0x30]          ; 020E1754 30008de5
	mov      r0, #0x80                ; 020E1758 8000a0e3
	str      r0, [sp, #0x34]          ; 020E175C 34008de5
	mov      r0, #0x1c                ; 020E1760 1c00a0e3
	strh     r0, [sp, #0x38]          ; 020E1764 b803cde1
	mov      r0, #4                   ; 020E1768 0400a0e3
	strh     r0, [sp, #0x3a]          ; 020E176C ba03cde1
	mov      r0, #2                   ; 020E1770 0200a0e3
	str      r5, [sp, #0x2c]          ; 020E1774 2c508de5
	sub      r5, sl, #2               ; 020E1778 02504ae2
	strh     r0, [sp, #0x3c]          ; 020E177C bc03cde1
	ldr      r0, [r4, #0x1c]          ; 020E1780 1c0094e5
	str      r7, [sp, #0x18]          ; 020E1784 18708de5
	str      sl, [sp, #0x1c]          ; 020E1788 1ca08de5
	str      r7, [sp, #0x20]          ; 020E178C 20708de5
	str      r5, [sp, #0x24]          ; 020E1790 24508de5
	strh     r7, [sp, #0x3e]          ; 020E1794 be73cde1
	strh     r7, [sp, #0x40]          ; 020E1798 b074cde1
	ldr      r0, [r0, #0x1c]          ; 020E179C 1c0090e5
	add      r1, sp, #0x18            ; 020E17A0 18108de2
	add      r0, r0, #0x254           ; 020E17A4 950f80e2
	bl       Thunk_02088E5C           ; 020E17A8 ab9dfeeb
	ldr      r0, [r4, #0x1c]          ; 020E17AC 1c0094e5
	mov      r2, r8                   ; 020E17B0 0820a0e1
	ldr      r6, [r0, #0x1c]          ; 020E17B4 1c6090e5
	mov      r1, r7                   ; 020E17B8 0710a0e1
	mov      r3, r7                   ; 020E17BC 0730a0e1
	stm      sp, {r5, sb}             ; 020E17C0 20028de8
	add      r0, r6, #0x254           ; 020E17C4 950f86e2
	bl       CanvasDrawText           ; 020E17C8 ab9efeeb
	add      r0, r6, #0x254           ; 020E17CC 950f86e2
	bl       CanvasUpload             ; 020E17D0 b39efeeb
	ldr      r0, [r4, #0x1c]          ; 020E17D4 1c0094e5
	add      sp, sp, #0x48            ; 020E17D8 48d08de2
	ldr      r0, [r0, #0x1c]          ; 020E17DC 1c0090e5
	add      r0, r0, #0x200           ; 020E17E0 020c80e2
	ldrsh    r1, [r0, #0x50]          ; 020E17E4 f015d0e1
	add      r1, r1, #1               ; 020E17E8 011081e2
	strh     r1, [r0, #0x50]          ; 020E17EC b015c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020E17F0 f087bde8
.loc_020E17F4:
	add      r0, r1, #0x254           ; 020E17F4 950f81e2
	bl       CanvasClear              ; 020E17F8 b49efeeb
	ldr      r0, [r4, #0x1c]          ; 020E17FC 1c0094e5
	mov      r1, #0                   ; 020E1800 0010a0e3
	ldr      r4, [r0, #0x1c]          ; 020E1804 1c4090e5
	mvn      r0, #0                   ; 020E1808 0000e0e3
	str      r0, [sp]                 ; 020E180C 00008de5
	mov      r2, r8                   ; 020E1810 0820a0e1
	mov      r3, r1                   ; 020E1814 0130a0e1
	add      r0, r4, #0x254           ; 020E1818 950f84e2
	str      sb, [sp, #4]             ; 020E181C 04908de5
	bl       CanvasDrawText           ; 020E1820 959efeeb
	add      r0, r4, #0x254           ; 020E1824 950f84e2
	bl       CanvasUpload             ; 020E1828 9d9efeeb
	add      sp, sp, #0x48            ; 020E182C 48d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020E1830 f087bde8
	.word    0x0223B3C4          ; 020E1834


Sub_020E1838::
; General logic (not yet identified)
; arm at 0x020E1838, 0x84 bytes
; calls: CanvasClear, GfxResourceFree, GfxDrawClipped
; called from 2 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020E1838 18402de9
	sub      sp, sp, #0xc             ; 020E183C 0cd04de2
	ldr      r4, [pc, #0x70]          ; 020E1840 70409fe5
	ldr      r0, [r4, #0x1c]          ; 020E1844 1c0094e5
	ldr      r1, [r0, #0x1c]          ; 020E1848 1c1090e5
	add      r0, r1, #0x200           ; 020E184C 020c81e2
	ldrsh    r0, [r0, #0x50]          ; 020E1850 f005d0e1
	cmp      r0, #0                   ; 020E1854 000050e3
	addeq    sp, sp, #0xc             ; 020E1858 0cd08d02
	popeq    {r3, r4, pc}             ; 020E185C 1880bd08
	add      r0, r1, #0x254           ; 020E1860 950f81e2
	bl       CanvasClear              ; 020E1864 999efeeb
	ldr      r0, [r4, #0x1c]          ; 020E1868 1c0094e5
	ldr      r0, [r0, #0x1c]          ; 020E186C 1c0090e5
	add      r0, r0, #0x254           ; 020E1870 950f80e2
	bl       GfxResourceFree          ; 020E1874 679efeeb
	mov      r0, #0                   ; 020E1878 0000a0e3
	ldr      r1, [r4, #0x1c]          ; 020E187C 1c1094e5
	mov      r3, #0x20                ; 020E1880 2030a0e3
	ldr      r1, [r1, #0x1c]          ; 020E1884 1c1091e5
	mov      r2, #5                   ; 020E1888 0520a0e3
	add      r1, r1, #0x200           ; 020E188C 021c81e2
	strh     r0, [r1, #0x50]          ; 020E1890 b005c1e1
	str      r3, [sp]                 ; 020E1894 00308de5
	str      r2, [sp, #4]             ; 020E1898 04208de5
	mov      r2, r0                   ; 020E189C 0020a0e1
	mov      r3, r0                   ; 020E18A0 0030a0e1
	mov      r1, #1                   ; 020E18A4 0110a0e3
	str      r0, [sp, #8]             ; 020E18A8 08008de5
	bl       GfxDrawClipped           ; 020E18AC 106ffeeb
	add      sp, sp, #0xc             ; 020E18B0 0cd08de2
	pop      {r3, r4, pc}             ; 020E18B4 1880bde8
	.word    0x0223B3C4          ; 020E18B8


Sub_020E18BC::
; Contains a loop
; arm at 0x020E18BC, 0xD88 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC, Sub_020CA7D4, UiObjSetFlag2, Sub_020CA930, ScreenEffectStart, MusicPlay ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E18BC f84f2de9
	sub      sp, sp, #0x98            ; 020E18C0 98d04de2
	ldr      r8, [pc, #0xd70]         ; 020E18C4 708d9fe5
	mov      sb, #0xa                 ; 020E18C8 0a90a0e3
	ldr      r0, [r8, #0x1c]          ; 020E18CC 1c0098e5
	mov      r6, #3                   ; 020E18D0 0360a0e3
	ldr      r2, [r0, #0x1c]          ; 020E18D4 1c2090e5
	mov      r4, #2                   ; 020E18D8 0240a0e3
	add      r1, r2, #0x200           ; 020E18DC 021c82e2
	ldrsh    r1, [r1, #0x3c]          ; 020E18E0 fc13d1e1
	mov      r5, #1                   ; 020E18E4 0150a0e3
	mov      r7, #0                   ; 020E18E8 0070a0e3
	cmp      r1, #0                   ; 020E18EC 000051e3
	bne      .loc_020E1A1C            ; 020E18F0 4900001a
	mov      sb, #0xcb                ; 020E18F4 cb90a0e3
	mov      r0, sb                   ; 020E18F8 0900a0e1
	bl       ImageLoad                ; 020E18FC 099afeeb
	str      r7, [sp]                 ; 020E1900 00708de5
	str      r7, [sp, #4]             ; 020E1904 04708de5
	mov      r0, r7                   ; 020E1908 0700a0e1
	mov      r1, r6                   ; 020E190C 0610a0e1
	mov      r2, sb                   ; 020E1910 0920a0e1
	mov      r3, r7                   ; 020E1914 0730a0e1
	str      r7, [sp, #8]             ; 020E1918 08708de5
	bl       Sub_02087A48             ; 020E191C 4998feeb
	str      r7, [sp]                 ; 020E1920 00708de5
	str      r7, [sp, #4]             ; 020E1924 04708de5
	mov      r0, r5                   ; 020E1928 0500a0e1
	mov      r1, r6                   ; 020E192C 0610a0e1
	mov      r2, sb                   ; 020E1930 0920a0e1
	mov      r3, r7                   ; 020E1934 0730a0e1
	str      r7, [sp, #8]             ; 020E1938 08708de5
	bl       Sub_02087A48             ; 020E193C 4198feeb
	mov      r0, sb                   ; 020E1940 0900a0e1
	bl       Sub_020881FC             ; 020E1944 2c9afeeb
	mov      r0, #0x65                ; 020E1948 6500a0e3
	str      r0, [sp, #0x74]          ; 020E194C 74008de5
	mov      r0, #0x10                ; 020E1950 1000a0e3
	strb     r0, [sp, #0x8c]          ; 020E1954 8c00cde5
	mov      r0, #8                   ; 020E1958 0800a0e3
	str      r0, [sp, #0x78]          ; 020E195C 78008de5
	mov      r0, #0xa8                ; 020E1960 a800a0e3
	strb     r4, [sp, #0x8d]          ; 020E1964 8d40cde5
	mov      r4, #0xf                 ; 020E1968 0f40a0e3
	str      r7, [sp, #0x84]          ; 020E196C 84708de5
	str      r0, [sp, #0x7c]          ; 020E1970 7c008de5
	str      r7, [sp]                 ; 020E1974 00708de5
	add      sb, sp, #0x74            ; 020E1978 74908de2
	str      sb, [sp, #4]             ; 020E197C 04908de5
	add      r1, r0, #0xb00           ; 020E1980 0b1c80e2
	ldr      r0, [r8, #0x1c]          ; 020E1984 1c0098e5
	mov      r2, r7                   ; 020E1988 0720a0e1
	ldr      r0, [r0, #0x1c]          ; 020E198C 1c0090e5
	mov      r3, r4                   ; 020E1990 0430a0e1
	add      r0, r0, #0x194           ; 020E1994 650f80e2
	bl       Sub_020CA7D4             ; 020E1998 8da3ffeb
	ldr      r0, [r8, #0x1c]          ; 020E199C 1c0098e5
	mov      r1, r7                   ; 020E19A0 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 020E19A4 1c0090e5
	add      r0, r0, #0x194           ; 020E19A8 650f80e2
	bl       UiObjSetFlag2            ; 020E19AC eca3ffeb
	ldr      r0, [r8, #0x1c]          ; 020E19B0 1c0098e5
	mov      r1, r6                   ; 020E19B4 0610a0e1
	ldr      r0, [r0, #0x1c]          ; 020E19B8 1c0090e5
	add      r0, r0, #0x194           ; 020E19BC 650f80e2
	bl       Sub_020CA930             ; 020E19C0 daa3ffeb
	mov      r0, #0x30                ; 020E19C4 3000a0e3
	strb     r6, [sp, #0x8d]          ; 020E19C8 8d60cde5
	str      r7, [sp, #0x84]          ; 020E19CC 84708de5
	str      r7, [sp, #0x78]          ; 020E19D0 78708de5
	str      r7, [sp, #0x7c]          ; 020E19D4 7c708de5
	strb     r0, [sp, #0x8c]          ; 020E19D8 8c00cde5
	stm      sp, {r7, sb}             ; 020E19DC 80028de8
	ldr      r0, [r8, #0x1c]          ; 020E19E0 1c0098e5
	ldr      r1, [pc, #0xc54]         ; 020E19E4 541c9fe5
	ldr      r0, [r0, #0x1c]          ; 020E19E8 1c0090e5
	mov      r2, r5                   ; 020E19EC 0520a0e1
	mov      r3, r4                   ; 020E19F0 0430a0e1
	add      r0, r0, #0x198           ; 020E19F4 660f80e2
	bl       Sub_020CA7D4             ; 020E19F8 75a3ffeb
	mov      r0, r6                   ; 020E19FC 0600a0e1
	mov      r1, r7                   ; 020E1A00 0710a0e1
	mov      r2, r7                   ; 020E1A04 0720a0e1
	mov      r3, #0x14                ; 020E1A08 1430a0e3
	bl       ScreenEffectStart        ; 020E1A0C 765ffeeb
	mov      r0, r7                   ; 020E1A10 0700a0e1
	bl       MusicPlay                ; 020E1A14 71a9feeb
	b        .loc_020E1DC0            ; 020E1A18 e80000ea
.loc_020E1A1C:
	cmp      r1, #1                   ; 020E1A1C 010051e3
	bne      .loc_020E1A38            ; 020E1A20 0400001a
	mov      r0, r7                   ; 020E1A24 0700a0e1
	bl       ScreenEffectIsIdle       ; 020E1A28 bc5ffeeb
	cmp      r0, #0                   ; 020E1A2C 000050e3
	beq      .loc_020E2058            ; 020E1A30 8801000a
	b        .loc_020E1DC0            ; 020E1A34 e10000ea
.loc_020E1A38:
	cmp      r1, #2                   ; 020E1A38 020051e3
	bne      .loc_020E1A54            ; 020E1A3C 0400001a
	mov      r0, #0x1d                ; 020E1A40 1d00a0e3
	mov      r1, #0x1e                ; 020E1A44 1e10a0e3
	mov      r2, #0x1f                ; 020E1A48 1f20a0e3
	mov      r3, r7                   ; 020E1A4C 0730a0e1
	b        .loc_020E1B84            ; 020E1A50 4b0000ea
.loc_020E1A54:
	cmp      r1, #3                   ; 020E1A54 030051e3
	bne      .loc_020E1B3C            ; 020E1A58 3700001a
	bl       MsgWindowIsClosed        ; 020E1A5C 41e4feeb
	cmp      r0, #0                   ; 020E1A60 000050e3
	beq      .loc_020E2058            ; 020E1A64 7b01000a
	ldr      r0, [r8, #0x1c]          ; 020E1A68 1c0098e5
	ldr      r1, [r0, #0x1c]          ; 020E1A6C 1c1090e5
	ldr      r0, [r1, #0x180]         ; 020E1A70 800191e5
	cmp      r0, #0                   ; 020E1A74 000050e3
	bne      .loc_020E1ADC            ; 020E1A78 1700001a
	add      r0, r1, #0x200           ; 020E1A7C 020c81e2
	strh     sb, [r0, #0x3c]          ; 020E1A80 bc93c0e1
	ldr      r0, [r8, #0x1c]          ; 020E1A84 1c0098e5
	ldr      r1, [r0, #0x1c]          ; 020E1A88 1c1090e5
	rsb      r0, r5, #0x204           ; 020E1A8C 810f65e2
	add      r1, r1, #0x200           ; 020E1A90 021c81e2
	strh     r5, [r1, #0x46]          ; 020E1A94 b654c1e1
	mov      r1, r4                   ; 020E1A98 0410a0e1
	bl       Sub_0208F134             ; 020E1A9C a4b5feeb
	ldr      r0, [r8, #0x1c]          ; 020E1AA0 1c0098e5
	mov      r1, r7                   ; 020E1AA4 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 020E1AA8 1c0090e5
	add      r0, r0, #0x200           ; 020E1AAC 020c80e2
	strh     r1, [r0, #0x4a]          ; 020E1AB0 ba14c0e1
	ldr      r0, [r8, #0x1c]          ; 020E1AB4 1c0098e5
	ldr      r0, [r0, #0x1c]          ; 020E1AB8 1c0090e5
	add      r0, r0, #0x200           ; 020E1ABC 020c80e2
	ldrsh    r2, [r0, #0x4a]          ; 020E1AC0 fa24d0e1
	strh     r2, [r0, #0x48]          ; 020E1AC4 b824c0e1
	ldr      r0, [r8, #0x1c]          ; 020E1AC8 1c0098e5
	ldr      r0, [r0, #0x1c]          ; 020E1ACC 1c0090e5
	add      r0, r0, #0x194           ; 020E1AD0 650f80e2
	bl       UiObjSetFlag2            ; 020E1AD4 a2a3ffeb
	b        .loc_020E2058            ; 020E1AD8 5e0100ea
.loc_020E1ADC:
	ldr      r0, [r1, #0x22c]         ; 020E1ADC 2c0291e5
	ldr      r1, [r1, #0x230]         ; 020E1AE0 301291e5
	bl       SaveDigimonFindSlot      ; 020E1AE4 c530ffeb
	bl       SaveDigimonGet           ; 020E1AE8 dd30ffeb
	ldr      r1, [r8, #0x1c]          ; 020E1AEC 1c1098e5
	mov      r4, #0x14                ; 020E1AF0 1440a0e3
	ldr      r1, [r1, #0x1c]          ; 020E1AF4 1c1091e5
	mov      r3, r4                   ; 020E1AF8 0430a0e1
	str      r0, [r1, #0x24c]         ; 020E1AFC 4c0281e5
	ldr      r0, [r8, #0x1c]          ; 020E1B00 1c0098e5
	mov      r2, r7                   ; 020E1B04 0720a0e1
	ldr      r1, [r0, #0x1c]          ; 020E1B08 1c1090e5
	mov      r0, r6                   ; 020E1B0C 0600a0e1
	ldr      r5, [r1, #0x24c]         ; 020E1B10 4c5291e5
	mov      r1, #1                   ; 020E1B14 0110a0e3
	strb     r2, [r5, #0x21]          ; 020E1B18 2120c5e5
	bl       ScreenEffectStart        ; 020E1B1C 325ffeeb
	sub      r0, r4, #0x15            ; 020E1B20 150044e2
	bl       MusicStop                ; 020E1B24 69a9feeb
	ldr      r0, [r8, #0x1c]          ; 020E1B28 1c0098e5
	mov      r1, #4                   ; 020E1B2C 0410a0e3
	ldr      r0, [r0, #0x1c]          ; 020E1B30 1c0090e5
	add      r0, r0, #0x200           ; 020E1B34 020c80e2
	b        .loc_020E1DD4            ; 020E1B38 a50000ea
.loc_020E1B3C:
	cmp      r1, #4                   ; 020E1B3C 040051e3
	bne      .loc_020E1B60            ; 020E1B40 0600001a
	mov      r0, r7                   ; 020E1B44 0700a0e1
	bl       ScreenEffectIsIdle       ; 020E1B48 745ffeeb
	cmp      r0, #0                   ; 020E1B4C 000050e3
	beq      .loc_020E2058            ; 020E1B50 4001000a
	bl       TaskGetCurrent           ; 020E1B54 795dfeeb
	bl       TaskDelete               ; 020E1B58 6e5dfeeb
	b        .loc_020E2058            ; 020E1B5C 3d0100ea
.loc_020E1B60:
	cmp      r1, #5                   ; 020E1B60 050051e3
	bne      .loc_020E1B8C            ; 020E1B64 0800001a
	add      r0, r2, #0x194           ; 020E1B68 650f82e2
	mov      r1, r7                   ; 020E1B6C 0710a0e1
	bl       UiObjSetFlag2            ; 020E1B70 7ba3ffeb
	mov      r0, #0x20                ; 020E1B74 2000a0e3
	mov      r1, #0x21                ; 020E1B78 2110a0e3
	mov      r2, #0x22                ; 020E1B7C 2220a0e3
	mov      r3, r5                   ; 020E1B80 0530a0e1
.loc_020E1B84:
	bl       Sub_020E2644             ; 020E1B84 ae0200eb
	b        .loc_020E1DC0            ; 020E1B88 8c0000ea
.loc_020E1B8C:
	cmp      r1, #6                   ; 020E1B8C 060051e3
	bne      .loc_020E1C98            ; 020E1B90 4000001a
	bl       MsgWindowIsClosed        ; 020E1B94 f3e3feeb
	cmp      r0, #0                   ; 020E1B98 000050e3
	beq      .loc_020E2058            ; 020E1B9C 2d01000a
	ldr      r0, [r8, #0x1c]          ; 020E1BA0 1c0098e5
	ldr      r0, [r0, #0x1c]          ; 020E1BA4 1c0090e5
	ldr      r0, [r0, #0x180]         ; 020E1BA8 800190e5
	cmp      r0, #0                   ; 020E1BAC 000050e3
	bne      .loc_020E1C24            ; 020E1BB0 1b00001a
	bl       Sub_020B43A0             ; 020E1BB4 f949ffeb
	bl       Sub_0208F2F8             ; 020E1BB8 ceb5feeb
	mov      r2, r7                   ; 020E1BBC 0720a0e1
	mov      r0, r6                   ; 020E1BC0 0600a0e1
	mov      r1, r5                   ; 020E1BC4 0510a0e1
	mov      r3, #0x14                ; 020E1BC8 1430a0e3
	bl       ScreenEffectStart        ; 020E1BCC 065ffeeb
	ldr      r0, [r8, #0x1c]          ; 020E1BD0 1c0098e5
	mov      r2, #4                   ; 020E1BD4 0420a0e3
	ldr      r1, [r0, #0x1c]          ; 020E1BD8 1c1090e5
	sub      r0, r2, #5               ; 020E1BDC 050042e2
	add      r1, r1, #0x200           ; 020E1BE0 021c81e2
	strh     r2, [r1, #0x3c]          ; 020E1BE4 bc23c1e1
	bl       MusicStop                ; 020E1BE8 38a9feeb
	ldr      r0, [r8, #0x1c]          ; 020E1BEC 1c0098e5
	ldr      r1, [r0, #0x1c]          ; 020E1BF0 1c1090e5
	ldr      r0, [r1, #0x22c]         ; 020E1BF4 2c0291e5
	ldr      r1, [r1, #0x230]         ; 020E1BF8 301291e5
	bl       SaveDigimonFindSlot      ; 020E1BFC 7f30ffeb
	bl       SaveDigimonGet           ; 020E1C00 9730ffeb
	ldr      r1, [r8, #0x1c]          ; 020E1C04 1c1098e5
	ldr      r1, [r1, #0x1c]          ; 020E1C08 1c1091e5
	str      r0, [r1, #0x24c]         ; 020E1C0C 4c0281e5
	ldr      r0, [r8, #0x1c]          ; 020E1C10 1c0098e5
	ldr      r0, [r0, #0x1c]          ; 020E1C14 1c0090e5
	ldr      r0, [r0, #0x24c]         ; 020E1C18 4c0290e5
	strb     r7, [r0, #0x21]          ; 020E1C1C 2170c0e5
	b        .loc_020E2058            ; 020E1C20 0c0100ea
.loc_020E1C24:
	mov      r0, r5                   ; 020E1C24 0500a0e1
	bl       Sub_020B444C             ; 020E1C28 074affeb
	ldr      r0, [r8, #0x1c]          ; 020E1C2C 1c0098e5
	mov      r2, #0xb                 ; 020E1C30 0b20a0e3
	ldr      r1, [r0, #0x1c]          ; 020E1C34 1c1090e5
	mov      r0, #0x4a                ; 020E1C38 4a00a0e3
	add      r1, r1, #0x200           ; 020E1C3C 021c81e2
	strh     r2, [r1, #0x3c]          ; 020E1C40 bc23c1e1
	ldr      r1, [r8, #0x1c]          ; 020E1C44 1c1098e5
	mov      r2, #7                   ; 020E1C48 0720a0e3
	ldr      r1, [r1, #0x1c]          ; 020E1C4C 1c1091e5
	add      r1, r1, #0x2a4           ; 020E1C50 a91f81e2
	bl       MsgCopyStringPack1       ; 020E1C54 46a6ffeb
	ldr      r0, [r8, #0x1c]          ; 020E1C58 1c0098e5
	mov      r1, r7                   ; 020E1C5C 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 020E1C60 1c0090e5
	add      r0, r0, #0x2a4           ; 020E1C64 a90f80e2
	bl       Sub_020E16B0             ; 020E1C68 90feffeb
	ldr      r0, [r8, #0x1c]          ; 020E1C6C 1c0098e5
	mov      r1, r5                   ; 020E1C70 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 020E1C74 1c0090e5
	add      r0, r0, #0x194           ; 020E1C78 650f80e2
	bl       UiObjSetFlag2            ; 020E1C7C 38a3ffeb
	ldr      r0, [r8, #0x1c]          ; 020E1C80 1c0098e5
	mov      r1, r6                   ; 020E1C84 0610a0e1
	ldr      r0, [r0, #0x1c]          ; 020E1C88 1c0090e5
	add      r0, r0, #0x194           ; 020E1C8C 650f80e2
	bl       Sub_020CA930             ; 020E1C90 26a3ffeb
	b        .loc_020E2058            ; 020E1C94 ef0000ea
.loc_020E1C98:
	cmp      r1, #0xa                 ; 020E1C98 0a0051e3
	bne      .loc_020E1DDC            ; 020E1C9C 4e00001a
	mov      r3, #4                   ; 020E1CA0 0430a0e3
	mov      r2, #9                   ; 020E1CA4 0920a0e3
	mov      r1, #0x20                ; 020E1CA8 2010a0e3
	str      r7, [sp, #0x28]          ; 020E1CAC 28708de5
	str      r4, [sp, #0x2c]          ; 020E1CB0 2c408de5
	strh     r3, [sp, #0x30]          ; 020E1CB4 b033cde1
	strh     r2, [sp, #0x32]          ; 020E1CB8 b223cde1
	strh     r1, [sp, #0x34]          ; 020E1CBC b413cde1
	ldr      r1, [r0, #0x1c]          ; 020E1CC0 1c1090e5
	add      r1, r1, #0x200           ; 020E1CC4 021c81e2
	ldrsh    r1, [r1, #0x48]          ; 020E1CC8 f814d1e1
	strh     r5, [sp, #0x38]          ; 020E1CCC b853cde1
	strh     r1, [sp, #0x36]          ; 020E1CD0 b613cde1
	ldr      r1, [r0, #0x1c]          ; 020E1CD4 1c1090e5
	add      r1, r1, #0x200           ; 020E1CD8 021c81e2
	ldrsh    r1, [r1, #0x34]          ; 020E1CDC f413d1e1
	strh     r1, [sp, #0x3a]          ; 020E1CE0 ba13cde1
	ldr      r1, [r0, #0x1c]          ; 020E1CE4 1c1090e5
	add      r1, r1, #0x200           ; 020E1CE8 021c81e2
	ldrsh    r1, [r1, #0x36]          ; 020E1CEC f613d1e1
	strh     r1, [sp, #0x3c]          ; 020E1CF0 bc13cde1
	ldr      r1, [r0, #0x1c]          ; 020E1CF4 1c1090e5
	add      r1, r1, #0x200           ; 020E1CF8 021c81e2
	ldrsh    r1, [r1, #0x38]          ; 020E1CFC f813d1e1
	strh     r1, [sp, #0x3e]          ; 020E1D00 be13cde1
	ldr      r1, [r0, #0x1c]          ; 020E1D04 1c1090e5
	add      r1, r1, #0x200           ; 020E1D08 021c81e2
	ldrsh    r1, [r1, #0x3a]          ; 020E1D0C fa13d1e1
	strh     r1, [sp, #0x40]          ; 020E1D10 b014cde1
	ldr      r1, [r0, #0x1c]          ; 020E1D14 1c1090e5
	ldr      r0, [r1, #0x22c]         ; 020E1D18 2c0291e5
	ldr      r1, [r1, #0x230]         ; 020E1D1C 301291e5
	bl       SaveDigimonFindSlot      ; 020E1D20 3630ffeb
	bl       SaveDigimonGet           ; 020E1D24 4e30ffeb
	ldr      r2, [r8, #0x1c]          ; 020E1D28 1c2098e5
	add      r1, sp, #0x28            ; 020E1D2C 28108de2
	ldr      r2, [r2, #0x1c]          ; 020E1D30 1c2092e5
	str      r0, [r2, #0x24c]         ; 020E1D34 4c0282e5
	ldr      r2, [r8, #0x1c]          ; 020E1D38 1c2098e5
	rsb      r0, r5, #0x204           ; 020E1D3C 810f65e2
	ldr      r2, [r2, #0x1c]          ; 020E1D40 1c2092e5
	ldr      r2, [r2, #0x24c]         ; 020E1D44 4c2292e5
	ldrsh    r2, [r2, #0xc]           ; 020E1D48 fc20d2e1
	bl       Sub_020B42D0             ; 020E1D4C 5f49ffeb
	bl       Sub_020B43E4             ; 020E1D50 a349ffeb
	ldr      r1, [r8, #0x1c]          ; 020E1D54 1c1098e5
	ldr      r1, [r1, #0x1c]          ; 020E1D58 1c1091e5
	add      r0, r1, r0, lsl #1       ; 020E1D5C 800081e0
	add      r0, r0, #0x200           ; 020E1D60 020c80e2
	ldrsh    r0, [r0, #0x34]          ; 020E1D64 f403d0e1
	bl       Sub_020929CC             ; 020E1D68 17c3feeb
	ldr      r0, [r8, #0x1c]          ; 020E1D6C 1c0098e5
	mov      r1, r5                   ; 020E1D70 0510a0e1
	ldr      r0, [r0, #0x1c]          ; 020E1D74 1c0090e5
	add      r0, r0, #0x194           ; 020E1D78 650f80e2
	bl       UiObjSetFlag2            ; 020E1D7C f8a2ffeb
	ldr      r0, [r8, #0x1c]          ; 020E1D80 1c0098e5
	mov      r1, r6                   ; 020E1D84 0610a0e1
	ldr      r0, [r0, #0x1c]          ; 020E1D88 1c0090e5
	add      r0, r0, #0x194           ; 020E1D8C 650f80e2
	bl       Sub_020CA930             ; 020E1D90 e6a2ffeb
	ldr      r1, [r8, #0x1c]          ; 020E1D94 1c1098e5
	mov      r0, #0x4a                ; 020E1D98 4a00a0e3
	ldr      r1, [r1, #0x1c]          ; 020E1D9C 1c1091e5
	mov      r2, #7                   ; 020E1DA0 0720a0e3
	add      r1, r1, #0x2a4           ; 020E1DA4 a91f81e2
	bl       MsgCopyStringPack1       ; 020E1DA8 f1a5ffeb
	ldr      r0, [r8, #0x1c]          ; 020E1DAC 1c0098e5
	mov      r1, r7                   ; 020E1DB0 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 020E1DB4 1c0090e5
	add      r0, r0, #0x2a4           ; 020E1DB8 a90f80e2
	bl       Sub_020E16B0             ; 020E1DBC 3bfeffeb
.loc_020E1DC0:
	ldr      r0, [r8, #0x1c]          ; 020E1DC0 1c0098e5
	ldr      r0, [r0, #0x1c]          ; 020E1DC4 1c0090e5
	add      r0, r0, #0x200           ; 020E1DC8 020c80e2
	ldrsh    r1, [r0, #0x3c]          ; 020E1DCC fc13d0e1
	add      r1, r1, #1               ; 020E1DD0 011081e2
.loc_020E1DD4:
	strh     r1, [r0, #0x3c]          ; 020E1DD4 bc13c0e1
	b        .loc_020E2058            ; 020E1DD8 9e0000ea
.loc_020E1DDC:
	cmp      r1, #0xb                 ; 020E1DDC 0b0051e3
	bne      .loc_020E1E64            ; 020E1DE0 1f00001a
	bl       Thunk_020B4420           ; 020E1DE4 8d49ffeb
	cmp      r0, #0                   ; 020E1DE8 000050e3
	beq      .loc_020E2058            ; 020E1DEC 9900000a
	cmp      r0, #2                   ; 020E1DF0 020050e3
	beq      .loc_020E1E24            ; 020E1DF4 0a00000a
	cmp      r0, #3                   ; 020E1DF8 030050e3
	bne      .loc_020E1E54            ; 020E1DFC 1400001a
	mov      r0, r7                   ; 020E1E00 0700a0e1
	bl       Sub_020B444C             ; 020E1E04 9049ffeb
	ldr      r0, [r8, #0x1c]          ; 020E1E08 1c0098e5
	mov      r1, #5                   ; 020E1E0C 0510a0e3
	ldr      r0, [r0, #0x1c]          ; 020E1E10 1c0090e5
	add      r0, r0, #0x200           ; 020E1E14 020c80e2
	strh     r1, [r0, #0x3c]          ; 020E1E18 bc13c0e1
	bl       Sub_020E1838             ; 020E1E1C 85feffeb
	b        .loc_020E2058            ; 020E1E20 8c0000ea
.loc_020E1E24:
	ldr      r0, [r8, #0x1c]          ; 020E1E24 1c0098e5
	mov      r1, #0xc                 ; 020E1E28 0c10a0e3
	ldr      r0, [r0, #0x1c]          ; 020E1E2C 1c0090e5
	add      r0, r0, #0x200           ; 020E1E30 020c80e2
	strh     r1, [r0, #0x3c]          ; 020E1E34 bc13c0e1
	bl       Sub_020B43E4             ; 020E1E38 6949ffeb
	ldr      r1, [r8, #0x1c]          ; 020E1E3C 1c1098e5
	ldr      r1, [r1, #0x1c]          ; 020E1E40 1c1091e5
	add      r1, r1, #0x200           ; 020E1E44 021c81e2
	strh     r0, [r1, #0x48]          ; 020E1E48 b804c1e1
.loc_020E1E4C:
	bl       Sub_020B43A0             ; 020E1E4C 5349ffeb
	b        .loc_020E2058            ; 020E1E50 800000ea
.loc_020E1E54:
	bl       Sub_020B4430             ; 020E1E54 7549ffeb
	cmp      r0, #0                   ; 020E1E58 000050e3
	beq      .loc_020E2058            ; 020E1E5C 7d00000a
	b        .loc_020E2050            ; 020E1E60 7a0000ea
.loc_020E1E64:
	cmp      r1, #0xc                 ; 020E1E64 0c0051e3
	bne      .loc_020E1F80            ; 020E1E68 4400001a
	bl       Sub_020B43C0             ; 020E1E6C 5349ffeb
	cmp      r0, #0                   ; 020E1E70 000050e3
	bne      .loc_020E2058            ; 020E1E74 7700001a
	mov      r2, #4                   ; 020E1E78 0420a0e3
	mov      r5, #9                   ; 020E1E7C 0950a0e3
	mov      r1, #0x20                ; 020E1E80 2010a0e3
	ldr      r0, [r8, #0x1c]          ; 020E1E84 1c0098e5
	str      r7, [sp, #0xc]           ; 020E1E88 0c708de5
	str      r4, [sp, #0x10]          ; 020E1E8C 10408de5
	strh     r2, [sp, #0x14]          ; 020E1E90 b421cde1
	strh     r5, [sp, #0x16]          ; 020E1E94 b651cde1
	strh     r7, [sp, #0x1a]          ; 020E1E98 ba71cde1
	strh     r7, [sp, #0x1c]          ; 020E1E9C bc71cde1
	strh     r1, [sp, #0x18]          ; 020E1EA0 b811cde1
	ldr      r1, [r0, #0x1c]          ; 020E1EA4 1c1090e5
	ldr      r1, [r1, #0x24c]         ; 020E1EA8 4c1291e5
	ldrsh    r1, [r1, #0x46]          ; 020E1EAC f614d1e1
	strh     r1, [sp, #0x1e]          ; 020E1EB0 be11cde1
	ldr      r1, [r0, #0x1c]          ; 020E1EB4 1c1090e5
	ldr      r1, [r1, #0x24c]         ; 020E1EB8 4c1291e5
	ldrsh    r1, [r1, #0x48]          ; 020E1EBC f814d1e1
	strh     r1, [sp, #0x20]          ; 020E1EC0 b012cde1
	ldr      r1, [r0, #0x1c]          ; 020E1EC4 1c1090e5
	ldr      r1, [r1, #0x24c]         ; 020E1EC8 4c1291e5
	ldrsh    r1, [r1, #0x4a]          ; 020E1ECC fa14d1e1
	strh     r1, [sp, #0x22]          ; 020E1ED0 b212cde1
	ldr      r1, [r0, #0x1c]          ; 020E1ED4 1c1090e5
	ldr      r1, [r1, #0x24c]         ; 020E1ED8 4c1291e5
	ldrsh    r1, [r1, #0x4c]          ; 020E1EDC fc14d1e1
	strh     r1, [sp, #0x24]          ; 020E1EE0 b412cde1
	ldr      r1, [r0, #0x1c]          ; 020E1EE4 1c1090e5
	ldr      r0, [r1, #0x22c]         ; 020E1EE8 2c0291e5
	ldr      r1, [r1, #0x230]         ; 020E1EEC 301291e5
	bl       SaveDigimonFindSlot      ; 020E1EF0 c22fffeb
	bl       SaveDigimonGet           ; 020E1EF4 da2fffeb
	ldr      r2, [r8, #0x1c]          ; 020E1EF8 1c2098e5
	add      r1, sp, #0xc             ; 020E1EFC 0c108de2
	ldr      r2, [r2, #0x1c]          ; 020E1F00 1c2092e5
	str      r0, [r2, #0x24c]         ; 020E1F04 4c0282e5
	ldr      r2, [r8, #0x1c]          ; 020E1F08 1c2098e5
	rsb      r0, r5, #0x20c           ; 020E1F0C 830f65e2
	ldr      r2, [r2, #0x1c]          ; 020E1F10 1c2092e5
	ldr      r2, [r2, #0x24c]         ; 020E1F14 4c2292e5
	ldrsh    r2, [r2, #0xc]           ; 020E1F18 fc20d2e1
	bl       Sub_020B42D0             ; 020E1F1C eb48ffeb
	bl       Sub_020B43E4             ; 020E1F20 2f49ffeb
	ldr      r1, [r8, #0x1c]          ; 020E1F24 1c1098e5
	ldr      r1, [r1, #0x1c]          ; 020E1F28 1c1091e5
	ldr      r1, [r1, #0x24c]         ; 020E1F2C 4c1291e5
	add      r0, r1, r0, lsl #1       ; 020E1F30 800081e0
	ldrsh    r0, [r0, #0x46]          ; 020E1F34 f604d0e1
	bl       Sub_020929CC             ; 020E1F38 a3c2feeb
	ldr      r1, [r8, #0x1c]          ; 020E1F3C 1c1098e5
	mov      r0, #0x4b                ; 020E1F40 4b00a0e3
	ldr      r1, [r1, #0x1c]          ; 020E1F44 1c1091e5
	mov      r2, #7                   ; 020E1F48 0720a0e3
	add      r1, r1, #0x2a4           ; 020E1F4C a91f81e2
	bl       MsgCopyStringPack1       ; 020E1F50 87a5ffeb
	ldr      r0, [r8, #0x1c]          ; 020E1F54 1c0098e5
	mov      r1, #8                   ; 020E1F58 0810a0e3
	ldr      r0, [r0, #0x1c]          ; 020E1F5C 1c0090e5
	add      r0, r0, #0x2a4           ; 020E1F60 a90f80e2
	bl       Sub_020E16B0             ; 020E1F64 d1fdffeb
	ldr      r0, [r8, #0x1c]          ; 020E1F68 1c0098e5
	mov      r1, r7                   ; 020E1F6C 0710a0e1
	ldr      r0, [r0, #0x1c]          ; 020E1F70 1c0090e5
	add      r0, r0, #0x194           ; 020E1F74 650f80e2
	bl       Sub_020CA930             ; 020E1F78 6ca2ffeb
	b        .loc_020E1DC0            ; 020E1F7C 8fffffea
.loc_020E1F80:
	cmp      r1, #0xd                 ; 020E1F80 0d0051e3
	bne      .loc_020E2058            ; 020E1F84 3300001a
	bl       Thunk_020B4420           ; 020E1F88 2449ffeb
	cmp      r0, #0                   ; 020E1F8C 000050e3
	beq      .loc_020E2058            ; 020E1F90 3000000a
	cmp      r0, #2                   ; 020E1F94 020050e3
	beq      .loc_020E1FCC            ; 020E1F98 0b00000a
	cmp      r0, #3                   ; 020E1F9C 030050e3
	bne      .loc_020E2044            ; 020E1FA0 2700001a
	ldr      r0, [r8, #0x1c]          ; 020E1FA4 1c0098e5
	ldr      r0, [r0, #0x1c]          ; 020E1FA8 1c0090e5
	add      r0, r0, #0x200           ; 020E1FAC 020c80e2
	strh     sb, [r0, #0x3c]          ; 020E1FB0 bc93c0e1
	bl       Sub_020B43E4             ; 020E1FB4 0a49ffeb
	ldr      r1, [r8, #0x1c]          ; 020E1FB8 1c1098e5
	ldr      r1, [r1, #0x1c]          ; 020E1FBC 1c1091e5
	add      r1, r1, #0x200           ; 020E1FC0 021c81e2
	strh     r0, [r1, #0x4a]          ; 020E1FC4 ba04c1e1
	b        .loc_020E1E4C            ; 020E1FC8 9fffffea
.loc_020E1FCC:
	ldr      r0, [r8, #0x1c]          ; 020E1FCC 1c0098e5
	ldr      r0, [r0, #0x1c]          ; 020E1FD0 1c0090e5
	add      r0, r0, #0x200           ; 020E1FD4 020c80e2
	strh     sb, [r0, #0x3c]          ; 020E1FD8 bc93c0e1
	bl       Sub_020B43E4             ; 020E1FDC 0049ffeb
	ldr      r1, [r8, #0x1c]          ; 020E1FE0 1c1098e5
	ldr      r1, [r1, #0x1c]          ; 020E1FE4 1c1091e5
	add      r1, r1, #0x200           ; 020E1FE8 021c81e2
	strh     r0, [r1, #0x4a]          ; 020E1FEC ba04c1e1
	bl       Sub_020B43A0             ; 020E1FF0 ea48ffeb
	ldr      r0, [r8, #0x1c]          ; 020E1FF4 1c0098e5
	ldr      r4, [r0, #0x1c]          ; 020E1FF8 1c4090e5
	add      r0, r4, #0x200           ; 020E1FFC 020c84e2
	ldrsh    r1, [r0, #0x48]          ; 020E2000 f814d0e1
	ldrsh    r3, [r0, #0x4a]          ; 020E2004 fa34d0e1
	ldr      r2, [r4, #0x24c]         ; 020E2008 4c2294e5
	add      r0, r4, r1, lsl #1       ; 020E200C 810084e0
	add      r1, r2, r3, lsl #1       ; 020E2010 831082e0
	add      r0, r0, #0x200           ; 020E2014 020c80e2
	ldrsh    r2, [r1, #0x46]          ; 020E2018 f624d1e1
	ldrsh    r0, [r0, #0x34]          ; 020E201C f403d0e1
	strh     r0, [r1, #0x46]          ; 020E2020 b604c1e1
	ldr      r0, [r8, #0x1c]          ; 020E2024 1c0098e5
	ldr      r1, [r0, #0x1c]          ; 020E2028 1c1090e5
	add      r0, r1, #0x200           ; 020E202C 020c81e2
	ldrsh    r0, [r0, #0x48]          ; 020E2030 f804d0e1
	add      r0, r1, r0, lsl #1       ; 020E2034 800081e0
	add      r0, r0, #0x200           ; 020E2038 020c80e2
	strh     r2, [r0, #0x34]          ; 020E203C b423c0e1
	b        .loc_020E2058            ; 020E2040 040000ea
.loc_020E2044:
	bl       Sub_020B4430             ; 020E2044 f948ffeb
	cmp      r0, #0                   ; 020E2048 000050e3
	beq      .loc_020E2058            ; 020E204C 0100000a
.loc_020E2050:
	bl       Sub_020B43FC             ; 020E2050 e948ffeb
	bl       Sub_020929CC             ; 020E2054 5cc2feeb
.loc_020E2058:
	ldr      r4, [pc, #0x5dc]         ; 020E2058 dc459fe5
	mov      r5, #0xa                 ; 020E205C 0a50a0e3
	ldr      r0, [r4, #0x1c]          ; 020E2060 1c0094e5
	mov      r6, #2                   ; 020E2064 0260a0e3
	ldr      r0, [r0, #0x1c]          ; 020E2068 1c0090e5
	mov      r7, #1                   ; 020E206C 0170a0e3
	add      r0, r0, #0x200           ; 020E2070 020c80e2
	ldrsh    r1, [r0, #0x46]          ; 020E2074 f614d0e1
	mov      sb, #0                   ; 020E2078 0090a0e3
	cmp      r1, #0                   ; 020E207C 000051e3
	ldrshne  r1, [r0, #0x3e]          ; 020E2080 fe13d011
	cmpne    r1, #8                   ; 020E2084 08005113
	bge      .loc_020E20A4            ; 020E2088 050000aa
	strh     sb, [r0, #0x46]          ; 020E208C b694c0e1
	ldr      r0, [r4, #0x1c]          ; 020E2090 1c0094e5
	mov      r1, #8                   ; 020E2094 0810a0e3
	ldr      r0, [r0, #0x1c]          ; 020E2098 1c0090e5
	add      r0, r0, #0x200           ; 020E209C 020c80e2
	strh     r1, [r0, #0x3e]          ; 020E20A0 be13c0e1
.loc_020E20A4:
	ldr      r0, [r4, #0x1c]          ; 020E20A4 1c0094e5
	ldr      r2, [r0, #0x1c]          ; 020E20A8 1c2090e5
	add      r0, r2, #0x200           ; 020E20AC 020c82e2
	ldrsh    r1, [r0, #0x3e]          ; 020E20B0 fe13d0e1
	cmp      r1, #0                   ; 020E20B4 000051e3
	bne      .loc_020E22CC            ; 020E20B8 8300001a
	ldr      r0, [r2, #0x22c]         ; 020E20BC 2c0292e5
	ldr      r1, [r2, #0x230]         ; 020E20C0 301292e5
	bl       SaveDigimonFindSlot      ; 020E20C4 4d2fffeb
	bl       SaveDigimonGet           ; 020E20C8 652fffeb
	mov      r8, r0                   ; 020E20CC 0080a0e1
	ldrsh    r0, [r8, #0xc]           ; 020E20D0 fc00d8e1
	bl       SpeciesGetInfo           ; 020E20D4 bf29ffeb
	add      fp, sp, #0x44            ; 020E20D8 44b08de2
	mov      sl, r0                   ; 020E20DC 00a0a0e1
	mov      r1, sb                   ; 020E20E0 0910a0e1
	mov      r0, fp                   ; 020E20E4 0b00a0e1
	mov      r2, #0x30                ; 020E20E8 3020a0e3
	bl       MiCpuFill8               ; 020E20EC a597fceb
	mov      r0, #0xc                 ; 020E20F0 0c00a0e3
	mov      r1, fp                   ; 020E20F4 0b10a0e1
	strh     r0, [sp, #0x64]          ; 020E20F8 b406cde1
	mov      fp, #0xf                 ; 020E20FC 0fb0a0e3
	ldr      r0, [r4, #0x1c]          ; 020E2100 1c0094e5
	str      r7, [sp, #0x44]          ; 020E2104 44708de5
	str      sb, [sp, #0x48]          ; 020E2108 48908de5
	str      sb, [sp, #0x4c]          ; 020E210C 4c908de5
	str      r7, [sp, #0x50]          ; 020E2110 50708de5
	str      r7, [sp, #0x54]          ; 020E2114 54708de5
	str      r7, [sp, #0x58]          ; 020E2118 58708de5
	str      sb, [sp, #0x5c]          ; 020E211C 5c908de5
	str      r7, [sp, #0x60]          ; 020E2120 60708de5
	strh     r6, [sp, #0x66]          ; 020E2124 b666cde1
	strh     r5, [sp, #0x68]          ; 020E2128 b856cde1
	strh     r6, [sp, #0x6c]          ; 020E212C bc66cde1
	strh     fp, [sp, #0x6a]          ; 020E2130 bab6cde1
	ldr      r0, [r0, #0x1c]          ; 020E2134 1c0090e5
	add      r0, r0, #0x19c           ; 020E2138 670f80e2
	bl       Thunk_02088E5C           ; 020E213C 469bfeeb
	ldr      r2, [r4, #0x1c]          ; 020E2140 1c2094e5
	add      r0, r8, #0xe             ; 020E2144 0e0088e2
	ldr      r8, [r2, #0x1c]          ; 020E2148 1c8092e5
	sub      r3, fp, #0x10            ; 020E214C 10304be2
	str      r3, [sp]                 ; 020E2150 00308de5
	str      r0, [sp, #4]             ; 020E2154 04008de5
	mov      r1, sb                   ; 020E2158 0910a0e1
	mov      r2, sb                   ; 020E215C 0920a0e1
	add      r0, r8, #0x19c           ; 020E2160 670f88e2
	mov      r3, sb                   ; 020E2164 0930a0e1
	bl       CanvasDrawText           ; 020E2168 439cfeeb
	add      r0, r8, #0x19c           ; 020E216C 670f88e2
	bl       CanvasUpload             ; 020E2170 4b9cfeeb
	ldr      r0, [r4, #0x1c]          ; 020E2174 1c0094e5
	mov      r1, #0x65                ; 020E2178 6510a0e3
	ldr      r0, [r0, #0x1c]          ; 020E217C 1c0090e5
	mov      r8, #0x10                ; 020E2180 1080a0e3
	add      r0, r0, #0x200           ; 020E2184 020c80e2
	strh     r7, [r0, #0x44]          ; 020E2188 b474c0e1
	mov      r0, #0xb                 ; 020E218C 0b00a0e3
	str      r0, [sp, #0x84]          ; 020E2190 84008de5
	sub      r0, r0, #0x4b            ; 020E2194 4b0040e2
	str      r0, [sp, #0x78]          ; 020E2198 78008de5
	mov      r0, #0xb8                ; 020E219C b800a0e3
	strb     r6, [sp, #0x8d]          ; 020E21A0 8d60cde5
	str      r1, [sp, #0x74]          ; 020E21A4 74108de5
	strb     r8, [sp, #0x8c]          ; 020E21A8 8c80cde5
	str      r0, [sp, #0x7c]          ; 020E21AC 7c008de5
	str      sb, [sp]                 ; 020E21B0 00908de5
	add      r6, sp, #0x74            ; 020E21B4 74608de2
	str      r6, [sp, #4]             ; 020E21B8 04608de5
	ldr      r1, [r4, #0x1c]          ; 020E21BC 1c1094e5
	ldr      r0, [sl, #4]             ; 020E21C0 04009ae5
	ldr      r3, [r1, #0x1c]          ; 020E21C4 1c3091e5
	ldrsh    r1, [r0]                 ; 020E21C8 f010d0e1
	add      r0, r3, #0x184           ; 020E21CC 610f83e2
	mov      r2, r7                   ; 020E21D0 0720a0e1
	mov      r3, sb                   ; 020E21D4 0930a0e1
	bl       Sub_020CA7D4             ; 020E21D8 7da1ffeb
	mov      fp, #0x80                ; 020E21DC 80b0a0e3
	mov      r0, #0x90                ; 020E21E0 9000a0e3
	str      sb, [sp, #0x84]          ; 020E21E4 84908de5
	str      fp, [sp, #0x78]          ; 020E21E8 78b08de5
	str      r0, [sp, #0x7c]          ; 020E21EC 7c008de5
	str      sb, [sp]                 ; 020E21F0 00908de5
	str      r6, [sp, #4]             ; 020E21F4 04608de5
	ldr      r0, [r4, #0x1c]          ; 020E21F8 1c0094e5
	mov      r2, r7                   ; 020E21FC 0720a0e1
	ldr      r0, [r0, #0x1c]          ; 020E2200 1c0090e5
	mov      r3, #0xe                 ; 020E2204 0e30a0e3
	add      r0, r0, #0x188           ; 020E2208 620f80e2
	rsb      r1, r5, #0x720           ; 020E220C 721e65e2
	bl       Sub_020CA7D4             ; 020E2210 6fa1ffeb
	mov      r0, #0xe                 ; 020E2214 0e00a0e3
	str      sb, [sp, #0x84]          ; 020E2218 84908de5
	str      fp, [sp, #0x78]          ; 020E221C 78b08de5
	str      r8, [sp, #0x7c]          ; 020E2220 7c808de5
	ldr      r1, [sl, #4]             ; 020E2224 04109ae5
	sub      r0, r0, #0xf             ; 020E2228 0f0040e2
	ldrsh    r1, [r1, #6]             ; 020E222C f610d1e1
	cmp      r1, r0                   ; 020E2230 000051e1
	beq      .loc_020E2258            ; 020E2234 0700000a
	str      sb, [sp]                 ; 020E2238 00908de5
	str      r6, [sp, #4]             ; 020E223C 04608de5
	ldr      r0, [r4, #0x1c]          ; 020E2240 1c0094e5
	mov      r2, r7                   ; 020E2244 0720a0e1
	ldr      r0, [r0, #0x1c]          ; 020E2248 1c0090e5
	mov      r3, r7                   ; 020E224C 0730a0e1
	add      r0, r0, #0x18c           ; 020E2250 630f80e2
	bl       Sub_020CA7D4             ; 020E2254 5ea1ffeb
.loc_020E2258:
	mov      r0, #0x18                ; 020E2258 1800a0e3
	mov      r2, #0                   ; 020E225C 0020a0e3
	mov      r1, #0x88                ; 020E2260 8810a0e3
	str      r2, [sp, #0x84]          ; 020E2264 84208de5
	str      r1, [sp, #0x78]          ; 020E2268 78108de5
	str      r0, [sp, #0x7c]          ; 020E226C 7c008de5
	ldr      r1, [sl, #4]             ; 020E2270 04109ae5
	sub      r0, r0, #0x19            ; 020E2274 190040e2
	ldrsh    r1, [r1, #6]             ; 020E2278 f610d1e1
	ldr      r4, [pc, #0x3b8]         ; 020E227C b8439fe5
	cmp      r1, r0                   ; 020E2280 000051e1
	beq      .loc_020E22AC            ; 020E2284 0800000a
	str      r2, [sp]                 ; 020E2288 00208de5
	add      r0, sp, #0x74            ; 020E228C 74008de2
	str      r0, [sp, #4]             ; 020E2290 04008de5
	ldr      r0, [r4, #0x1c]          ; 020E2294 1c0094e5
	mov      r2, #1                   ; 020E2298 0120a0e3
	ldr      r0, [r0, #0x1c]          ; 020E229C 1c0090e5
	mov      r3, #2                   ; 020E22A0 0230a0e3
	add      r0, r0, #0x190           ; 020E22A4 190e80e2
	bl       Sub_020CA7D4             ; 020E22A8 49a1ffeb
.loc_020E22AC:
	ldr      r0, [r4, #0x1c]          ; 020E22AC 1c0094e5
	add      sp, sp, #0x98            ; 020E22B0 98d08de2
	ldr      r0, [r0, #0x1c]          ; 020E22B4 1c0090e5
	add      r0, r0, #0x200           ; 020E22B8 020c80e2
	ldrsh    r1, [r0, #0x3e]          ; 020E22BC fe13d0e1
	add      r1, r1, #1               ; 020E22C0 011081e2
	strh     r1, [r0, #0x3e]          ; 020E22C4 be13c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E22C8 f88fbde8
.loc_020E22CC:
	cmp      r1, #1                   ; 020E22CC 010051e3
	bne      .loc_020E2308            ; 020E22D0 0c00001a
	mov      r0, #1                   ; 020E22D4 0100a0e3
	add      r1, r0, #0x300           ; 020E22D8 031c80e2
	mov      r2, #0xff                ; 020E22DC ff20a0e3
	mov      r3, #0                   ; 020E22E0 0030a0e3
	bl       Sub_0207F5D8             ; 020E22E4 bb74feeb
	ldr      r0, [r4, #0x1c]          ; 020E22E8 1c0094e5
	add      sp, sp, #0x98            ; 020E22EC 98d08de2
	ldr      r0, [r0, #0x1c]          ; 020E22F0 1c0090e5
	add      r0, r0, #0x200           ; 020E22F4 020c80e2
	ldrsh    r1, [r0, #0x3e]          ; 020E22F8 fe13d0e1
	add      r1, r1, #1               ; 020E22FC 011081e2
	strh     r1, [r0, #0x3e]          ; 020E2300 be13c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E2304 f88fbde8
.loc_020E2308:
	cmp      r1, #2                   ; 020E2308 020051e3
	bne      .loc_020E2390            ; 020E230C 1f00001a
	ldrsh    r1, [r0, #0x40]          ; 020E2310 f014d0e1
	add      r1, r1, #2               ; 020E2314 021081e2
	strh     r1, [r0, #0x40]          ; 020E2318 b014c0e1
	ldr      r0, [r4, #0x1c]          ; 020E231C 1c0094e5
	ldr      r1, [r0, #0x1c]          ; 020E2320 1c1090e5
	add      r0, r1, #0x200           ; 020E2324 020c81e2
	ldrsh    r0, [r0, #0x40]          ; 020E2328 f004d0e1
	cmp      r0, #0x80                ; 020E232C 800050e3
	blt      .loc_020E236C            ; 020E2330 0d0000ba
	add      r0, r1, #0x184           ; 020E2334 610f81e2
	mov      r1, #0xa                 ; 020E2338 0a10a0e3
	bl       Sub_020CA930             ; 020E233C 7ba1ffeb
	ldr      r0, [r4, #0x1c]          ; 020E2340 1c0094e5
	mov      r1, #6                   ; 020E2344 0610a0e3
	ldr      r0, [r0, #0x1c]          ; 020E2348 1c0090e5
	add      r0, r0, #0x200           ; 020E234C 020c80e2
	strh     r1, [r0, #0x42]          ; 020E2350 b214c0e1
	ldr      r0, [r4, #0x1c]          ; 020E2354 1c0094e5
	ldr      r0, [r0, #0x1c]          ; 020E2358 1c0090e5
	add      r0, r0, #0x200           ; 020E235C 020c80e2
	ldrsh    r1, [r0, #0x3e]          ; 020E2360 fe13d0e1
	add      r1, r1, #1               ; 020E2364 011081e2
	strh     r1, [r0, #0x3e]          ; 020E2368 be13c0e1
.loc_020E236C:
	ldr      r0, [r4, #0x1c]          ; 020E236C 1c0094e5
	mov      r2, #0xb8                ; 020E2370 b820a0e3
	ldr      r3, [r0, #0x1c]          ; 020E2374 1c3090e5
	add      r0, r3, #0x200           ; 020E2378 020c83e2
	ldrsh    r1, [r0, #0x40]          ; 020E237C f014d0e1
	add      r0, r3, #0x184           ; 020E2380 610f83e2
	bl       Sub_020CA8EC             ; 020E2384 58a1ffeb
	add      sp, sp, #0x98            ; 020E2388 98d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E238C f88fbde8
.loc_020E2390:
	cmp      r1, #3                   ; 020E2390 030051e3
	bne      .loc_020E2400            ; 020E2394 1900001a
	ldrsh    r1, [r0, #0x42]          ; 020E2398 f214d0e1
	sub      r1, r1, #1               ; 020E239C 011041e2
	strh     r1, [r0, #0x42]          ; 020E23A0 b214c0e1
	ldr      r0, [r4, #0x1c]          ; 020E23A4 1c0094e5
	ldr      r1, [r0, #0x1c]          ; 020E23A8 1c1090e5
	add      r0, r1, #0x200           ; 020E23AC 020c81e2
	ldrsh    r0, [r0, #0x42]          ; 020E23B0 f204d0e1
	cmp      r0, #0                   ; 020E23B4 000050e3
	addne    sp, sp, #0x98            ; 020E23B8 98d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E23BC f88fbd18
	add      r0, r1, #0x184           ; 020E23C0 610f81e2
	mov      r1, #8                   ; 020E23C4 0810a0e3
	bl       Sub_020CA930             ; 020E23C8 58a1ffeb
	ldr      r0, [r4, #0x1c]          ; 020E23CC 1c0094e5
	mov      r1, #6                   ; 020E23D0 0610a0e3
	ldr      r0, [r0, #0x1c]          ; 020E23D4 1c0090e5
	add      sp, sp, #0x98            ; 020E23D8 98d08de2
	add      r0, r0, #0x200           ; 020E23DC 020c80e2
	strh     r1, [r0, #0x42]          ; 020E23E0 b214c0e1
	ldr      r0, [r4, #0x1c]          ; 020E23E4 1c0094e5
	ldr      r0, [r0, #0x1c]          ; 020E23E8 1c0090e5
	add      r0, r0, #0x200           ; 020E23EC 020c80e2
	ldrsh    r1, [r0, #0x3e]          ; 020E23F0 fe13d0e1
	add      r1, r1, #1               ; 020E23F4 011081e2
	strh     r1, [r0, #0x3e]          ; 020E23F8 be13c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E23FC f88fbde8
.loc_020E2400:
	cmp      r1, #4                   ; 020E2400 040051e3
	bne      .loc_020E2470            ; 020E2404 1900001a
	ldrsh    r1, [r0, #0x42]          ; 020E2408 f214d0e1
	sub      r1, r1, #1               ; 020E240C 011041e2
	strh     r1, [r0, #0x42]          ; 020E2410 b214c0e1
	ldr      r0, [r4, #0x1c]          ; 020E2414 1c0094e5
	ldr      r2, [r0, #0x1c]          ; 020E2418 1c2090e5
	add      r0, r2, #0x200           ; 020E241C 020c82e2
	ldrsh    r0, [r0, #0x42]          ; 020E2420 f204d0e1
	cmp      r0, #0                   ; 020E2424 000050e3
	addne    sp, sp, #0x98            ; 020E2428 98d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E242C f88fbd18
	mov      r5, #6                   ; 020E2430 0650a0e3
	mov      r1, r5                   ; 020E2434 0510a0e1
	add      r0, r2, #0x184           ; 020E2438 610f82e2
	bl       Sub_020CA930             ; 020E243C 3ba1ffeb
	ldr      r0, [r4, #0x1c]          ; 020E2440 1c0094e5
	add      sp, sp, #0x98            ; 020E2444 98d08de2
	ldr      r0, [r0, #0x1c]          ; 020E2448 1c0090e5
	add      r0, r0, #0x200           ; 020E244C 020c80e2
	strh     r5, [r0, #0x42]          ; 020E2450 b254c0e1
	ldr      r0, [r4, #0x1c]          ; 020E2454 1c0094e5
	ldr      r0, [r0, #0x1c]          ; 020E2458 1c0090e5
	add      r0, r0, #0x200           ; 020E245C 020c80e2
	ldrsh    r1, [r0, #0x3e]          ; 020E2460 fe13d0e1
	add      r1, r1, #1               ; 020E2464 011081e2
	strh     r1, [r0, #0x3e]          ; 020E2468 be13c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E246C f88fbde8
.loc_020E2470:
	cmp      r1, #5                   ; 020E2470 050051e3
	bne      .loc_020E24E0            ; 020E2474 1900001a
	ldrsh    r1, [r0, #0x42]          ; 020E2478 f214d0e1
	sub      r1, r1, #1               ; 020E247C 011041e2
	strh     r1, [r0, #0x42]          ; 020E2480 b214c0e1
	ldr      r0, [r4, #0x1c]          ; 020E2484 1c0094e5
	ldr      r1, [r0, #0x1c]          ; 020E2488 1c1090e5
	add      r0, r1, #0x200           ; 020E248C 020c81e2
	ldrsh    r0, [r0, #0x42]          ; 020E2490 f204d0e1
	cmp      r0, #0                   ; 020E2494 000050e3
	addne    sp, sp, #0x98            ; 020E2498 98d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E249C f88fbd18
	add      r0, r1, #0x184           ; 020E24A0 610f81e2
	mov      r1, #0                   ; 020E24A4 0010a0e3
	bl       Sub_020CA930             ; 020E24A8 20a1ffeb
	ldr      r0, [r4, #0x1c]          ; 020E24AC 1c0094e5
	mov      r1, #0x4f                ; 020E24B0 4f10a0e3
	ldr      r0, [r0, #0x1c]          ; 020E24B4 1c0090e5
	add      sp, sp, #0x98            ; 020E24B8 98d08de2
	add      r0, r0, #0x200           ; 020E24BC 020c80e2
	strh     r1, [r0, #0x42]          ; 020E24C0 b214c0e1
	ldr      r0, [r4, #0x1c]          ; 020E24C4 1c0094e5
	ldr      r0, [r0, #0x1c]          ; 020E24C8 1c0090e5
	add      r0, r0, #0x200           ; 020E24CC 020c80e2
	ldrsh    r1, [r0, #0x3e]          ; 020E24D0 fe13d0e1
	add      r1, r1, #1               ; 020E24D4 011081e2
	strh     r1, [r0, #0x3e]          ; 020E24D8 be13c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E24DC f88fbde8
.loc_020E24E0:
	cmp      r1, #6                   ; 020E24E0 060051e3
	bne      .loc_020E253C            ; 020E24E4 1400001a
	ldrsh    r1, [r0, #0x42]          ; 020E24E8 f214d0e1
	sub      r1, r1, #1               ; 020E24EC 011041e2
	strh     r1, [r0, #0x42]          ; 020E24F0 b214c0e1
	ldr      r0, [r4, #0x1c]          ; 020E24F4 1c0094e5
	ldr      r1, [r0, #0x1c]          ; 020E24F8 1c1090e5
	add      r0, r1, #0x200           ; 020E24FC 020c81e2
	ldrsh    r0, [r0, #0x42]          ; 020E2500 f204d0e1
	cmp      r0, #0                   ; 020E2504 000050e3
	addne    sp, sp, #0x98            ; 020E2508 98d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E250C f88fbd18
	add      r0, r1, #0x184           ; 020E2510 610f81e2
	mov      r1, #0xb                 ; 020E2514 0b10a0e3
	bl       Sub_020CA930             ; 020E2518 04a1ffeb
	ldr      r0, [r4, #0x1c]          ; 020E251C 1c0094e5
	add      sp, sp, #0x98            ; 020E2520 98d08de2
	ldr      r0, [r0, #0x1c]          ; 020E2524 1c0090e5
	add      r0, r0, #0x200           ; 020E2528 020c80e2
	ldrsh    r1, [r0, #0x3e]          ; 020E252C fe13d0e1
	add      r1, r1, #1               ; 020E2530 011081e2
	strh     r1, [r0, #0x3e]          ; 020E2534 be13c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E2538 f88fbde8
.loc_020E253C:
	cmp      r1, #7                   ; 020E253C 070051e3
	bne      .loc_020E25A4            ; 020E2540 1700001a
	ldrsh    r1, [r0, #0x40]          ; 020E2544 f014d0e1
	add      r1, r1, #2               ; 020E2548 021081e2
	strh     r1, [r0, #0x40]          ; 020E254C b014c0e1
	ldr      r0, [r4, #0x1c]          ; 020E2550 1c0094e5
	ldr      r0, [r0, #0x1c]          ; 020E2554 1c0090e5
	add      r0, r0, #0x200           ; 020E2558 020c80e2
	ldrsh    r1, [r0, #0x40]          ; 020E255C f014d0e1
	cmp      r1, #0x100               ; 020E2560 010c51e3
	blt      .loc_020E2580            ; 020E2564 050000ba
	strh     r6, [r0, #0x3e]          ; 020E2568 be63c0e1
	ldr      r0, [r4, #0x1c]          ; 020E256C 1c0094e5
	sub      r1, r6, #0x1a            ; 020E2570 1a1046e2
	ldr      r0, [r0, #0x1c]          ; 020E2574 1c0090e5
	add      r0, r0, #0x200           ; 020E2578 020c80e2
	strh     r1, [r0, #0x40]          ; 020E257C b014c0e1
.loc_020E2580:
	ldr      r0, [r4, #0x1c]          ; 020E2580 1c0094e5
	mov      r2, #0xb8                ; 020E2584 b820a0e3
	ldr      r3, [r0, #0x1c]          ; 020E2588 1c3090e5
	add      r0, r3, #0x200           ; 020E258C 020c83e2
	ldrsh    r1, [r0, #0x40]          ; 020E2590 f014d0e1
	add      r0, r3, #0x184           ; 020E2594 610f83e2
	bl       Sub_020CA8EC             ; 020E2598 d3a0ffeb
	add      sp, sp, #0x98            ; 020E259C 98d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E25A0 f88fbde8
.loc_020E25A4:
	cmp      r1, #8                   ; 020E25A4 080051e3
	addne    sp, sp, #0x98            ; 020E25A8 98d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E25AC f88fbd18
	ldrsh    r0, [r0, #0x44]          ; 020E25B0 f404d0e1
	cmp      r0, #0                   ; 020E25B4 000050e3
	beq      .loc_020E25E4            ; 020E25B8 0900000a
	add      r0, r2, #0x19c           ; 020E25BC 670f82e2
	bl       CanvasClear              ; 020E25C0 429bfeeb
	ldr      r0, [r4, #0x1c]          ; 020E25C4 1c0094e5
	ldr      r0, [r0, #0x1c]          ; 020E25C8 1c0090e5
	add      r0, r0, #0x19c           ; 020E25CC 670f80e2
	bl       GfxResourceFree          ; 020E25D0 109bfeeb
	ldr      r0, [r4, #0x1c]          ; 020E25D4 1c0094e5
	ldr      r0, [r0, #0x1c]          ; 020E25D8 1c0090e5
	add      r0, r0, #0x200           ; 020E25DC 020c80e2
	strh     sb, [r0, #0x44]          ; 020E25E0 b494c0e1
.loc_020E25E4:
	ldr      r0, [r4, #0x1c]          ; 020E25E4 1c0094e5
	ldr      r1, [r0, #0x1c]          ; 020E25E8 1c1090e5
	mov      r0, sb                   ; 020E25EC 0900a0e1
	add      r2, r1, #0x184           ; 020E25F0 612f81e2
	mov      r1, #3                   ; 020E25F4 0310a0e3
	bl       Sub_020CA888             ; 020E25F8 a2a0ffeb
	mov      r0, #0x20                ; 020E25FC 2000a0e3
	str      r0, [sp]                 ; 020E2600 00008de5
	mov      r0, #0x18                ; 020E2604 1800a0e3
	stmib    sp, {r0, sb}             ; 020E2608 01028de9
	mov      r1, sb                   ; 020E260C 0910a0e1
	mov      r2, sb                   ; 020E2610 0920a0e1
	mov      r3, sb                   ; 020E2614 0930a0e1
	mov      r0, #1                   ; 020E2618 0100a0e3
	bl       GfxDrawClipped           ; 020E261C b46bfeeb
	ldr      r0, [r4, #0x1c]          ; 020E2620 1c0094e5
	mov      r1, #9                   ; 020E2624 0910a0e3
	ldr      r0, [r0, #0x1c]          ; 020E2628 1c0090e5
	add      r0, r0, #0x200           ; 020E262C 020c80e2
	strh     r1, [r0, #0x3e]          ; 020E2630 be13c0e1
	add      sp, sp, #0x98            ; 020E2634 98d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E2638 f88fbde8
	.word    0x0223B3C4          ; 020E263C
	.word    0x00000BAC          ; 020E2640


Sub_020E2644::
; General logic (not yet identified)
; arm at 0x020E2644, 0xD4 bytes
; calls: MsgCopyStringPack1, MsgWindowOpen
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020E2644 f8412de9
	sub      sp, sp, #0x54            ; 020E2648 54d04de2
	ldr      r5, [pc, #0xc0]          ; 020E264C c0509fe5
	mov      r8, r1                   ; 020E2650 0180a0e1
	ldr      r1, [r5, #0x1c]          ; 020E2654 1c1095e5
	mov      r6, #4                   ; 020E2658 0460a0e3
	ldr      r1, [r1, #0x1c]          ; 020E265C 1c1091e5
	mov      r7, r2                   ; 020E2660 0270a0e1
	mov      r2, r6                   ; 020E2664 0620a0e1
	mov      r4, r3                   ; 020E2668 0340a0e1
	bl       MsgCopyStringPack1       ; 020E266C c0a3ffeb
	ldr      r1, [r5, #0x1c]          ; 020E2670 1c1095e5
	mov      r0, r8                   ; 020E2674 0800a0e1
	ldr      r1, [r1, #0x1c]          ; 020E2678 1c1091e5
	mov      r2, r6                   ; 020E267C 0620a0e1
	add      r1, r1, #0x80            ; 020E2680 801081e2
	bl       MsgCopyStringPack1       ; 020E2684 baa3ffeb
	ldr      r1, [r5, #0x1c]          ; 020E2688 1c1095e5
	mov      r0, r7                   ; 020E268C 0700a0e1
	ldr      r1, [r1, #0x1c]          ; 020E2690 1c1091e5
	mov      r2, r6                   ; 020E2694 0620a0e1
	add      r1, r1, #0x100           ; 020E2698 011c81e2
	bl       MsgCopyStringPack1       ; 020E269C b4a3ffeb
	mov      r1, #0                   ; 020E26A0 0010a0e3
	sub      r0, r1, #1               ; 020E26A4 010041e2
	str      r0, [sp, #0x10]          ; 020E26A8 10008de5
	mov      r0, #2                   ; 020E26AC 0200a0e3
	mov      r2, #1                   ; 020E26B0 0120a0e3
	strb     r0, [sp, #0x15]          ; 020E26B4 1500cde5
	mov      r0, #3                   ; 020E26B8 0300a0e3
	strb     r0, [sp, #0x16]          ; 020E26BC 1600cde5
	ldr      r3, [r5, #0x1c]          ; 020E26C0 1c3095e5
	str      r4, [sp, #0x1c]          ; 020E26C4 1c408de5
	strb     r2, [sp, #0x14]          ; 020E26C8 1420cde5
	str      r1, [sp, #8]             ; 020E26CC 08108de5
	str      r1, [sp, #0xc]           ; 020E26D0 0c108de5
	ldr      r1, [r3, #0x1c]          ; 020E26D4 1c1093e5
	add      r0, sp, #8               ; 020E26D8 08008de2
	str      r2, [sp, #0x30]          ; 020E26DC 30208de5
	add      r1, r1, #0x180           ; 020E26E0 061d81e2
	str      r1, [sp, #0x2c]          ; 020E26E4 2c108de5
	ldr      r1, [r3, #0x1c]          ; 020E26E8 1c1093e5
	add      r2, sp, #0               ; 020E26EC 00208de2
	add      r1, r1, #0x80            ; 020E26F0 801081e2
	str      r1, [sp]                 ; 020E26F4 00108de5
	ldr      r1, [r3, #0x1c]          ; 020E26F8 1c1093e5
	add      r1, r1, #0x100           ; 020E26FC 011c81e2
	str      r1, [sp, #4]             ; 020E2700 04108de5
	ldr      r1, [r3, #0x1c]          ; 020E2704 1c1093e5
	bl       MsgWindowOpen            ; 020E2708 ecd9feeb
	add      sp, sp, #0x54            ; 020E270C 54d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020E2710 f881bde8
	.word    0x0223B3C4          ; 020E2714


Sub_020E2718::
; References strings: "/BPDATA.BIN"
; arm at 0x020E2718, 0x3C bytes
; calls: Thunk_0208A154
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020E2718 10402de9
	ldr      r4, [pc, #0x28]          ; 020E271C 28409fe5
	ldr      r0, [r4, #8]             ; 020E2720 080094e5
	cmp      r0, #1                   ; 020E2724 010050e3
	bge      .loc_020E2738            ; 020E2728 020000aa
	; string "/BPDATA.BIN"
	ldr      r0, [pc, #0x1c]          ; 020E272C 1c009fe5
	bl       Thunk_0208A154           ; 020E2730 879efeeb
	str      r0, [r4, #4]             ; 020E2734 040084e5
.loc_020E2738:
	ldr      r0, [pc, #0xc]           ; 020E2738 0c009fe5
	ldr      r1, [r0, #8]             ; 020E273C 081090e5
	add      r1, r1, #1               ; 020E2740 011081e2
	str      r1, [r0, #8]             ; 020E2744 081080e5
	pop      {r4, pc}                 ; 020E2748 1080bde8
	.word    0x0223B3FC          ; 020E274C
	; ptr to string "/BPDATA.BIN"
	.word    0x0215AEC4          ; 020E2750


Sub_020E2754::
; General logic (not yet identified)
; arm at 0x020E2754, 0x58 bytes
; calls: AllocCountDec, HeapFree
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020E2754 10402de9
	ldr      r0, [pc, #0x44]          ; 020E2758 44009fe5
	ldr      r4, [r0, #4]             ; 020E275C 044090e5
	cmp      r4, #0                   ; 020E2760 000054e3
	ldrne    r1, [r0, #8]             ; 020E2764 08109015
	subne    r1, r1, #1               ; 020E2768 01104112
	strne    r1, [r0, #8]             ; 020E276C 08108015
	cmpne    r1, #1                   ; 020E2770 01005113
	popge    {r4, pc}                 ; 020E2774 1080bda8
	cmp      r4, #0                   ; 020E2778 000054e3
	beq      .loc_020E2784            ; 020E277C 0000000a
	bl       AllocCountDec            ; 020E2780 6a5efeeb
.loc_020E2784:
	ldr      r0, [pc, #0x1c]          ; 020E2784 1c009fe5
	mov      r1, r4                   ; 020E2788 0410a0e1
	ldr      r0, [r0]                 ; 020E278C 000090e5
	bl       HeapFree                 ; 020E2790 d917fdeb
	ldr      r0, [pc, #8]             ; 020E2794 08009fe5
	mov      r1, #0                   ; 020E2798 0010a0e3
	str      r1, [r0, #4]             ; 020E279C 041080e5
	pop      {r4, pc}                 ; 020E27A0 1080bde8
	.word    0x0223B3FC          ; 020E27A4
	.word    0x02173614          ; 020E27A8


Sub_020E27AC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020E27AC, 0x18 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 020E27AC 0c209fe5
	mov      r1, #0x74                ; 020E27B0 7410a0e3
	ldr      r2, [r2, #4]             ; 020E27B4 042092e5
	mla      r0, r1, r0, r2           ; 020E27B8 912020e0
	bx       lr                       ; 020E27BC 1eff2fe1
	.word    0x0223B3FC          ; 020E27C0


Sub_020E27C4::
; General logic (not yet identified)
; arm at 0x020E27C4, 0x10 bytes
; calls: Sub_020E27D4, Sub_020E27AC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020E27C4 08402de9
	bl       Sub_020E27D4             ; 020E27C8 010000eb
	bl       Sub_020E27AC             ; 020E27CC f6ffffeb
	pop      {r3, pc}                 ; 020E27D0 0880bde8


Sub_020E27D4::
; Contains a loop
; arm at 0x020E27D4, 0x44 bytes
; calls: Sub_020E2718, Sub_020E27AC, Sub_020E2754
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E27D4 70402de9
	mov      r6, r0                   ; 020E27D8 0060a0e1
	bl       Sub_020E2718             ; 020E27DC cdffffeb
	mvn      r4, #0                   ; 020E27E0 0040e0e3
	mov      r5, #0                   ; 020E27E4 0050a0e3
.loc_020E27E8:
	mov      r0, r5                   ; 020E27E8 0500a0e1
	bl       Sub_020E27AC             ; 020E27EC eeffffeb
	ldr      r0, [r0, #8]             ; 020E27F0 080090e5
	cmp      r0, r6                   ; 020E27F4 060050e1
	moveq    r4, r5                   ; 020E27F8 0540a001
	beq      .loc_020E280C            ; 020E27FC 0200000a
	add      r5, r5, #1               ; 020E2800 015085e2
	cmp      r5, #0xfd                ; 020E2804 fd0055e3
	blt      .loc_020E27E8            ; 020E2808 f6ffffba
.loc_020E280C:
	bl       Sub_020E2754             ; 020E280C d0ffffeb
	mov      r0, r4                   ; 020E2810 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020E2814 7080bde8


Sub_020E2818::
; References strings: "/BPLAYER.BIN"
; Leaf function (calls nothing)
; arm at 0x020E2818, 0x1C bytes
; called from 0 known site(s)
	.arm
	mov      r2, r0                   ; 020E2818 0020a0e1
	; string "/BPLAYER.BIN"
	ldr      r0, [pc, #8]             ; 020E281C 08009fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 020E2820 08c09fe5
	add      r1, r1, r2, lsl #1       ; 020E2824 821081e0
	bx       ip                       ; 020E2828 1cff2fe1
	; ptr to string "/BPLAYER.BIN"
	.word    0x0215AED0          ; 020E282C
	; func pointer -> FsLoadFile
	.word    0x0208A1B0          ; 020E2830


Sub_020E2834::
; General logic (not yet identified)
; arm at 0x020E2834, 0x28 bytes
; calls: AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020E2834 10402de9
	movs     r4, r0                   ; 020E2838 0040b0e1
	beq      .loc_020E2844            ; 020E283C 0000000a
	bl       AllocCountDec            ; 020E2840 3a5efeeb
.loc_020E2844:
	ldr      r0, [pc, #0xc]           ; 020E2844 0c009fe5
	mov      r1, r4                   ; 020E2848 0410a0e1
	ldr      r0, [r0]                 ; 020E284C 000090e5
	bl       HeapFree                 ; 020E2850 a917fdeb
	pop      {r4, pc}                 ; 020E2854 1080bde8
	.word    0x02173614          ; 020E2858


Sub_020E285C::
; General logic (not yet identified)
; arm at 0x020E285C, 0x78 bytes
; calls: TaskCreate, Sub_020E27D4
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020E285C 70402de9
	ldr      r6, [pc, #0x60]          ; 020E2860 60609fe5
	mov      r5, r0                   ; 020E2864 0050a0e1
	ldr      r0, [r6]                 ; 020E2868 000096e5
	cmp      r0, #0                   ; 020E286C 000050e3
	popne    {r4, r5, r6, pc}         ; 020E2870 7080bd18
	; func pointer
	ldr      r0, [pc, #0x50]          ; 020E2874 50009fe5
	mov      r1, #0x200               ; 020E2878 021ca0e3
	bl       TaskCreate               ; 020E287C ea59feeb
	mov      r1, #0                   ; 020E2880 0010a0e3
	; func pointer
	ldr      r2, [pc, #0x44]          ; 020E2884 44209fe5
	mov      r4, r0                   ; 020E2888 0040a0e1
	str      r2, [r4, #0x10]          ; 020E288C 102084e5
	str      r1, [r4, #0x1c]          ; 020E2890 1c1084e5
	sub      r0, r1, #1               ; 020E2894 010041e2
	str      r0, [r4, #0x20]          ; 020E2898 200084e5
	ldr      r0, [r5]                 ; 020E289C 000095e5
	str      r0, [r4, #0x24]          ; 020E28A0 240084e5
	ldrsh    r0, [r5, #4]             ; 020E28A4 f400d5e1
	str      r0, [r4, #0x2c]          ; 020E28A8 2c0084e5
	ldrsh    r0, [r5, #6]             ; 020E28AC f600d5e1
	strh     r0, [r4, #0x30]          ; 020E28B0 b003c4e1
	ldrsh    r0, [r5, #4]             ; 020E28B4 f400d5e1
	bl       Sub_020E27D4             ; 020E28B8 c5ffffeb
	str      r0, [r4, #0x28]          ; 020E28BC 280084e5
	str      r4, [r6]                 ; 020E28C0 004086e5
	pop      {r4, r5, r6, pc}         ; 020E28C4 7080bde8
	.word    0x0223B3FC          ; 020E28C8
	; func pointer -> Sub_020E28D4
	.word    0x020E28D4          ; 020E28CC
	; func pointer -> Sub_020E2C34
	.word    0x020E2C34          ; 020E28D0


Sub_020E28D4::
; General logic (not yet identified)
; arm at 0x020E28D4, 0x150 bytes
; calls: TaskGetCurrent, Sub_020E2AC0, Sub_020E2A24, ScreenEffectStart, ScreenEffectIsIdle, CacheMpu_020E2C74, Thunk_020FA8A4, Sub_020FA888 ...
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020E28D4 10402de9
	bl       TaskGetCurrent           ; 020E28D8 185afeeb
	mov      r4, r0                   ; 020E28DC 0040a0e1
	ldr      r1, [r4, #0x20]          ; 020E28E0 201094e5
	mvn      r0, #0                   ; 020E28E4 0000e0e3
	cmp      r1, r0                   ; 020E28E8 000051e1
	strne    r1, [r4, #0x1c]          ; 020E28EC 1c108415
	strne    r0, [r4, #0x20]          ; 020E28F0 20008415
	ldr      r2, [r4, #0x1c]          ; 020E28F4 1c2094e5
	cmp      r2, #0xc8                ; 020E28F8 c80052e3
	bgt      .loc_020E2924            ; 020E28FC 080000ca
	bge      .loc_020E29B4            ; 020E2900 2b0000aa
	cmp      r2, #1                   ; 020E2904 010052e3
	popgt    {r4, pc}                 ; 020E2908 1080bdc8
	cmp      r2, #0                   ; 020E290C 000052e3
	poplt    {r4, pc}                 ; 020E2910 1080bdb8
	beq      .loc_020E2964            ; 020E2914 1200000a
	cmp      r2, #1                   ; 020E2918 010052e3
	beq      .loc_020E299C            ; 020E291C 1e00000a
	pop      {r4, pc}                 ; 020E2920 1080bde8
.loc_020E2924:
	ldr      r1, [pc, #0xf4]          ; 020E2924 f4109fe5
	cmp      r2, r1                   ; 020E2928 010052e1
	bgt      .loc_020E2938            ; 020E292C 010000ca
	beq      .loc_020E29C0            ; 020E2930 2200000a
	pop      {r4, pc}                 ; 020E2934 1080bde8
.loc_020E2938:
	add      r0, r1, #2               ; 020E2938 020081e2
	cmp      r2, r0                   ; 020E293C 000052e1
	popgt    {r4, pc}                 ; 020E2940 1080bdc8
	add      r0, r1, #1               ; 020E2944 010081e2
	cmp      r2, r0                   ; 020E2948 000052e1
	poplt    {r4, pc}                 ; 020E294C 1080bdb8
	beq      .loc_020E29E4            ; 020E2950 2300000a
	add      r0, r1, #2               ; 020E2954 020081e2
	cmp      r2, r0                   ; 020E2958 000052e1
	beq      .loc_020E2A08            ; 020E295C 2900000a
	pop      {r4, pc}                 ; 020E2960 1080bde8
.loc_020E2964:
	mov      r0, r4                   ; 020E2964 0400a0e1
	bl       Sub_020E2AC0             ; 020E2968 540000eb
	ldr      r0, [r4, #0x24]          ; 020E296C 240094e5
	ldr      r1, [r4, #0x38]          ; 020E2970 381094e5
	bl       Sub_020E2A24             ; 020E2974 2a0000eb
	mov      r1, #0                   ; 020E2978 0010a0e3
	mov      r2, r1                   ; 020E297C 0120a0e1
	mov      r0, #3                   ; 020E2980 0300a0e3
	mov      r3, #0x14                ; 020E2984 1430a0e3
	bl       ScreenEffectStart        ; 020E2988 975bfeeb
	ldr      r0, [r4, #0x1c]          ; 020E298C 1c0094e5
	add      r0, r0, #1               ; 020E2990 010080e2
	str      r0, [r4, #0x20]          ; 020E2994 200084e5
	pop      {r4, pc}                 ; 020E2998 1080bde8
.loc_020E299C:
	mov      r0, #3                   ; 020E299C 0300a0e3
	bl       ScreenEffectIsIdle       ; 020E29A0 de5bfeeb
	cmp      r0, #0                   ; 020E29A4 000050e3
	movne    r0, #0xc8                ; 020E29A8 c800a013
	strne    r0, [r4, #0x20]          ; 020E29AC 20008415
	pop      {r4, pc}                 ; 020E29B0 1080bde8
.loc_020E29B4:
	mov      r0, r4                   ; 020E29B4 0400a0e1
	bl       CacheMpu_020E2C74        ; 020E29B8 ad0000eb
	pop      {r4, pc}                 ; 020E29BC 1080bde8
.loc_020E29C0:
	mov      r0, #3                   ; 020E29C0 0300a0e3
	mov      r1, #1                   ; 020E29C4 0110a0e3
	mov      r2, #0                   ; 020E29C8 0020a0e3
	mov      r3, #0x14                ; 020E29CC 1430a0e3
	bl       ScreenEffectStart        ; 020E29D0 855bfeeb
	ldr      r0, [r4, #0x1c]          ; 020E29D4 1c0094e5
	add      r0, r0, #1               ; 020E29D8 010080e2
	str      r0, [r4, #0x20]          ; 020E29DC 200084e5
	pop      {r4, pc}                 ; 020E29E0 1080bde8
.loc_020E29E4:
	mov      r0, #3                   ; 020E29E4 0300a0e3
	bl       ScreenEffectIsIdle       ; 020E29E8 cc5bfeeb
	cmp      r0, #0                   ; 020E29EC 000050e3
	popeq    {r4, pc}                 ; 020E29F0 1080bd08
	bl       Thunk_020FA8A4           ; 020E29F4 aa5f00eb
	ldr      r0, [r4, #0x1c]          ; 020E29F8 1c0094e5
	add      r0, r0, #1               ; 020E29FC 010080e2
	str      r0, [r4, #0x20]          ; 020E2A00 200084e5
	pop      {r4, pc}                 ; 020E2A04 1080bde8
.loc_020E2A08:
	bl       Sub_020FA888             ; 020E2A08 9e5f00eb
	cmp      r0, #0                   ; 020E2A0C 000050e3
	popeq    {r4, pc}                 ; 020E2A10 1080bd08
	mov      r0, r4                   ; 020E2A14 0400a0e1
	bl       TaskDelete               ; 020E2A18 be59feeb
	pop      {r4, pc}                 ; 020E2A1C 1080bde8
	.word    0x00002710          ; 020E2A20


Sub_020E2A24::
; Contains a loop
; arm at 0x020E2A24, 0x9C bytes
; calls: Sub_02086CB0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020E2A24 f84f2de9
	mov      r5, #0                   ; 020E2A28 0050a0e3
	mov      sl, r1                   ; 020E2A2C 01a0a0e1
	and      r6, r0, #1               ; 020E2A30 016000e2
	and      r7, r0, #2               ; 020E2A34 027000e2
	and      r8, r0, #8               ; 020E2A38 088000e2
	and      sb, r0, #4               ; 020E2A3C 049000e2
	mov      fp, r5                   ; 020E2A40 05b0a0e1
	mvn      r4, #0                   ; 020E2A44 0040e0e3
.loc_020E2A48:
	add      r0, sl, r5, lsl #6       ; 020E2A48 05038ae0
	ldr      r1, [r0]                 ; 020E2A4C 001090e5
	tst      r1, #1                   ; 020E2A50 010011e3
	ldrne    r0, [r0, #8]             ; 020E2A54 08009015
	cmpne    r0, r4                   ; 020E2A58 04005011
	beq      .loc_020E2AB0            ; 020E2A5C 1300000a
	tst      r1, #0x20                ; 020E2A60 200011e3
	beq      .loc_020E2A70            ; 020E2A64 0100000a
	cmp      r6, #0                   ; 020E2A68 000056e3
	bne      .loc_020E2A98            ; 020E2A6C 0900001a
.loc_020E2A70:
	tst      r1, #0x1c                ; 020E2A70 1c0011e3
	beq      .loc_020E2A80            ; 020E2A74 0100000a
	cmp      r7, #0                   ; 020E2A78 000057e3
	bne      .loc_020E2A98            ; 020E2A7C 0500001a
.loc_020E2A80:
	tst      r1, #0x40                ; 020E2A80 400011e3
	cmpne    r8, #0                   ; 020E2A84 00005813
	bne      .loc_020E2A98            ; 020E2A88 0200001a
	tst      r1, #0x80                ; 020E2A8C 800011e3
	cmpne    sb, #0                   ; 020E2A90 00005913
	beq      .loc_020E2AA4            ; 020E2A94 0200000a
.loc_020E2A98:
	mov      r1, #0x20                ; 020E2A98 2010a0e3
	mov      r2, r1                   ; 020E2A9C 0120a0e1
	b        .loc_020E2AAC            ; 020E2AA0 010000ea
.loc_020E2AA4:
	mov      r1, fp                   ; 020E2AA4 0b10a0e1
	mov      r2, #0x100               ; 020E2AA8 012ca0e3
.loc_020E2AAC:
	bl       Sub_02086CB0             ; 020E2AAC 7f90feeb
.loc_020E2AB0:
	add      r5, r5, #1               ; 020E2AB0 015085e2
	cmp      r5, #6                   ; 020E2AB4 060055e3
	blt      .loc_020E2A48            ; 020E2AB8 e2ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020E2ABC f88fbde8


Sub_020E2AC0::
; General logic (not yet identified)
; arm at 0x020E2AC0, 0x174 bytes
; calls: TaskGetCurrent, ModeChange, Sub_020E2718, ImageLoad, Sub_02087A48, Sub_020FA844, Sub_020FA80C, ObjCreate
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020E2AC0 f8472de9
	sub      sp, sp, #0x54            ; 020E2AC4 54d04de2
	bl       TaskGetCurrent           ; 020E2AC8 9c59feeb
	; ptr 0x02144628
	ldr      r1, [pc, #0x154]         ; 020E2ACC 54119fe5
	mov      r6, #1                   ; 020E2AD0 0160a0e3
	ldrh     r3, [r1]                 ; 020E2AD4 b030d1e1
	ldrh     r2, [r1, #2]             ; 020E2AD8 b220d1e1
	mov      sl, r0                   ; 020E2ADC 00a0a0e1
	strh     r3, [sp, #0x10]          ; 020E2AE0 b031cde1
	strh     r2, [sp, #0x12]          ; 020E2AE4 b221cde1
	ldrh     r2, [r1, #4]             ; 020E2AE8 b420d1e1
	ldrh     r1, [r1, #6]             ; 020E2AEC b610d1e1
	add      r8, sp, #0xc             ; 020E2AF0 0c808de2
	mov      r7, #0                   ; 020E2AF4 0070a0e3
	mov      r0, r6                   ; 020E2AF8 0600a0e1
	strh     r2, [sp, #0x14]          ; 020E2AFC b421cde1
	strh     r1, [sp, #0x16]          ; 020E2B00 b611cde1
	strh     r7, [r8]                 ; 020E2B04 b070c8e1
	strh     r7, [r8, #2]             ; 020E2B08 b270c8e1
	add      sb, sp, #0x10            ; 020E2B0C 10908de2
	bl       ModeChange               ; 020E2B10 fd83feeb
	bl       Sub_020E2718             ; 020E2B14 fffeffeb
	mov      r0, r7                   ; 020E2B18 0700a0e1
	mov      r1, #0x10                ; 020E2B1C 1010a0e3
	bl       #0x2259920               ; 020E2B20 7edb05eb
	mov      r5, #0x62                ; 020E2B24 6250a0e3
	mov      r0, r5                   ; 020E2B28 0500a0e1
	bl       ImageLoad                ; 020E2B2C 7d95feeb
	stm      sp, {r7, sb}             ; 020E2B30 80028de8
	mov      r4, #3                   ; 020E2B34 0340a0e3
	mov      r0, r7                   ; 020E2B38 0700a0e1
	mov      r1, r4                   ; 020E2B3C 0410a0e1
	mov      r2, r5                   ; 020E2B40 0520a0e1
	mov      r3, r7                   ; 020E2B44 0730a0e1
	str      r8, [sp, #8]             ; 020E2B48 08808de5
	bl       Sub_02087A48             ; 020E2B4C bd93feeb
	bl       #0x22594e8               ; 020E2B50 64da05eb
	mov      r1, r0                   ; 020E2B54 0010a0e1
	str      r1, [sl, #0x38]          ; 020E2B58 38108ae5
	ldr      r0, [sl, #0x28]          ; 020E2B5C 28009ae5
	bl       #0x2259998               ; 020E2B60 8cdb05eb
	ldr      r0, [sl, #0x24]          ; 020E2B64 24009ae5
	tst      r0, #0x10                ; 020E2B68 100010e3
	beq      .loc_020E2BC0            ; 020E2B6C 1300000a
	ldrsh    r1, [sl, #0x30]          ; 020E2B70 f013dae1
	ldr      r0, [sl, #0x2c]          ; 020E2B74 2c009ae5
	sub      r8, sp, #0x10            ; 020E2B78 10804de2
	mov      r2, #2                   ; 020E2B7C 0220a0e3
	add      r5, sp, #0x3c            ; 020E2B80 3c508de2
	mov      r4, r8                   ; 020E2B84 0840a0e1
	str      r6, [sp, #0x3c]          ; 020E2B88 3c608de5
	str      r7, [sp, #0x44]          ; 020E2B8C 44708de5
	str      r7, [sp, #0x48]          ; 020E2B90 48708de5
	str      r2, [sp, #0x40]          ; 020E2B94 40208de5
	str      r1, [sp, #0x4c]          ; 020E2B98 4c108de5
	str      r0, [sp, #0x50]          ; 020E2B9C 50008de5
	ldm      r5!, {r0, r1, r2, r3}    ; 020E2BA0 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 020E2BA4 0f00a4e8
	ldm      r5, {r0, r1}             ; 020E2BA8 030095e8
	stm      r4, {r0, r1}             ; 020E2BAC 030084e8
	ldm      r8, {r0, r1, r2, r3}     ; 020E2BB0 0f0098e8
	bl       Sub_020FA844             ; 020E2BB4 225f00eb
	bl       Sub_020FA80C             ; 020E2BB8 135f00eb
	b        .loc_020E2BDC            ; 020E2BBC 060000ea
.loc_020E2BC0:
	stm      sp, {r7, sb}             ; 020E2BC0 80028de8
	mov      r0, r6                   ; 020E2BC4 0600a0e1
	mov      r1, r4                   ; 020E2BC8 0410a0e1
	mov      r2, r5                   ; 020E2BCC 0520a0e1
	mov      r3, r7                   ; 020E2BD0 0730a0e1
	str      r8, [sp, #8]             ; 020E2BD4 08808de5
	bl       Sub_02087A48             ; 020E2BD8 9a93feeb
.loc_020E2BDC:
	ldr      r6, [pc, #0x48]          ; 020E2BDC 48609fe5
	mov      r2, #0                   ; 020E2BE0 0020a0e3
	mov      r5, #8                   ; 020E2BE4 0850a0e3
	mov      r1, #0xa8                ; 020E2BE8 a810a0e3
	str      r1, [sp, #0x20]          ; 020E2BEC 20108de5
	ldr      r0, [pc, #0x38]          ; 020E2BF0 38009fe5
	add      r4, sp, #0x18            ; 020E2BF4 18408de2
	mov      r3, r2                   ; 020E2BF8 0230a0e1
	str      r6, [sp, #0x18]          ; 020E2BFC 18608de5
	str      r5, [sp, #0x1c]          ; 020E2C00 1c508de5
	str      r2, [sp, #0x28]          ; 020E2C04 28208de5
	strb     r2, [sp, #0x30]          ; 020E2C08 3020cde5
	strb     r2, [sp, #0x31]          ; 020E2C0C 3120cde5
	mov      r1, #2                   ; 020E2C10 0210a0e3
	str      r4, [sp]                 ; 020E2C14 00408de5
	bl       ObjCreate                ; 020E2C18 6387feeb
	str      r0, [sl, #0x34]          ; 020E2C1C 34008ae5
	add      sp, sp, #0x54            ; 020E2C20 54d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020E2C24 f887bde8
	.word    0x02144628          ; 020E2C28
	.word    0x00020065          ; 020E2C2C
	.word    0x0000070F          ; 020E2C30


Sub_020E2C34::
; General logic (not yet identified)
; arm at 0x020E2C34, 0x40 bytes
; calls: TaskGetCurrent, ObjDestroy, ImageFree, Sub_020E2754, Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020E2C34 10402de9
	bl       TaskGetCurrent           ; 020E2C38 4059feeb
	mov      r4, r0                   ; 020E2C3C 0040a0e1
	ldr      r0, [r4, #0x34]          ; 020E2C40 340094e5
	bl       ObjDestroy               ; 020E2C44 5688feeb
	ldr      r0, [r4, #0x38]          ; 020E2C48 380094e5
	bl       #0x22596d0               ; 020E2C4C 9fda05eb
	mov      r0, #0x62                ; 020E2C50 6200a0e3
	bl       ImageFree                ; 020E2C54 3b95feeb
	bl       Sub_020E2754             ; 020E2C58 bdfeffeb
	bl       Display_02083B54         ; 020E2C5C bc83feeb
	ldr      r0, [pc, #8]             ; 020E2C60 08009fe5
	mov      r1, #0                   ; 020E2C64 0010a0e3
	str      r1, [r0]                 ; 020E2C68 001080e5
	pop      {r4, pc}                 ; 020E2C6C 1080bde8
	.word    0x0223B3FC          ; 020E2C70


CacheMpu_020E2C74::
; General logic (not yet identified)
; arm at 0x020E2C74, 0x3C bytes, class: cache_mpu
; calls: PadGetPressed, CacheMpu_02098DB4, SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020E2C74 10402de9
	mov      r4, r0                   ; 020E2C78 0040a0e1
	bl       PadGetPressed            ; 020E2C7C cf5dfeeb
	tst      r0, #2                   ; 020E2C80 020010e3
	bne      .loc_020E2C98            ; 020E2C84 0300001a
	ldr      r0, [r4, #0x34]          ; 020E2C88 340094e5
	bl       CacheMpu_02098DB4        ; 020E2C8C 48d8feeb
	cmp      r0, #0                   ; 020E2C90 000050e3
	popeq    {r4, pc}                 ; 020E2C94 1080bd08
.loc_020E2C98:
	mov      r0, #2                   ; 020E2C98 0200a0e3
	bl       SoundEffectPlay          ; 020E2C9C 4ca5feeb
	ldr      r0, [pc, #4]             ; 020E2CA0 04009fe5
	str      r0, [r4, #0x20]          ; 020E2CA4 200084e5
	pop      {r4, pc}                 ; 020E2CA8 1080bde8
	.word    0x00002710          ; 020E2CAC

