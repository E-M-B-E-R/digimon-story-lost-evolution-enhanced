; timer/timer_0204E8FC.s  0x0204E8FC-0x02053C7C  (timer)
; Hardware timers. Categories are heuristic.

	.text


Timer_0204E8FC::
; General logic (not yet identified)
; arm at 0x0204E8FC, 0xA8 bytes, class: timer
; calls: OsDisableIrq, Timer_02006D64, Timer_02006CF8, OsRestoreIrq
; called from 20 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204E8FC 38402de9
	mov      r5, r0                   ; 0204E900 0050a0e1
	bl       OsDisableIrq             ; 0204E904 7ae2feeb
	ldr      r1, [pc, #0x88]          ; 0204E908 88109fe5
	mov      r4, r0                   ; 0204E90C 0040a0e1
	ldr      r1, [r1, #4]             ; 0204E910 041091e5
	add      r0, r1, #0x1000          ; 0204E914 010a81e2
	ldrb     r0, [r0, #0x2de]         ; 0204E918 de02d0e5
	cmp      r0, #9                   ; 0204E91C 090050e3
	bne      .loc_0204E938            ; 0204E920 0400001a
	cmp      r5, #9                   ; 0204E924 090055e3
	beq      .loc_0204E938            ; 0204E928 0200000a
	add      r0, r1, #0x294           ; 0204E92C a50f81e2
	add      r0, r0, #0x1000          ; 0204E930 010a80e2
	bl       Timer_02006D64           ; 0204E934 0ae1feeb
.loc_0204E938:
	ldr      r0, [pc, #0x58]          ; 0204E938 58009fe5
	ldr      r0, [r0, #4]             ; 0204E93C 040090e5
	add      r0, r0, #0x1000          ; 0204E940 010a80e2
	ldrb     r1, [r0, #0x2de]         ; 0204E944 de12d0e5
	cmp      r1, #0xb                 ; 0204E948 0b0051e3
	strbne   r5, [r0, #0x2de]         ; 0204E94C de52c015
	cmp      r5, #9                   ; 0204E950 090055e3
	bne      .loc_0204E98C            ; 0204E954 0c00001a
	ldr      r5, [pc, #0x38]          ; 0204E958 38509fe5
	ldr      r0, [r5, #4]             ; 0204E95C 040095e5
	add      r0, r0, #0x294           ; 0204E960 a50f80e2
	add      r0, r0, #0x1000          ; 0204E964 010a80e2
	bl       Timer_02006D64           ; 0204E968 fde0feeb
	mov      r2, #0                   ; 0204E96C 0020a0e3
	str      r2, [sp]                 ; 0204E970 00208de5
	ldr      r0, [r5, #4]             ; 0204E974 040095e5
	ldr      r1, [pc, #0x1c]          ; 0204E978 1c109fe5
	add      r0, r0, #0x294           ; 0204E97C a50f80e2
	; func pointer
	ldr      r3, [pc, #0x18]          ; 0204E980 18309fe5
	add      r0, r0, #0x1000          ; 0204E984 010a80e2
	bl       Timer_02006CF8           ; 0204E988 dae0feeb
.loc_0204E98C:
	mov      r0, r4                   ; 0204E98C 0400a0e1
	bl       OsRestoreIrq             ; 0204E990 5ce2feeb
	pop      {r3, r4, r5, pc}         ; 0204E994 3880bde8
	.word    0x02164F34          ; 0204E998
	.word    0x022F5341          ; 0204E99C
	; func pointer -> Thunk_0204EA0C
	.word    0x0204EA0C          ; 0204E9A0


Timer_0204E9A4::
; General logic (not yet identified)
; arm at 0x0204E9A4, 0x68 bytes, class: timer
; calls: OsDisableIrq, Timer_02006D64, Timer_02006CF8, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204E9A4 38402de9
	bl       OsDisableIrq             ; 0204E9A8 51e2feeb
	ldr      r5, [pc, #0x4c]          ; 0204E9AC 4c509fe5
	mov      r4, r0                   ; 0204E9B0 0040a0e1
	ldr      r0, [r5, #4]             ; 0204E9B4 040095e5
	add      r0, r0, #0x294           ; 0204E9B8 a50f80e2
	add      r0, r0, #0x1000          ; 0204E9BC 010a80e2
	bl       Timer_02006D64           ; 0204E9C0 e7e0feeb
	ldr      r1, [r5, #4]             ; 0204E9C4 041095e5
	add      r0, r1, #0x1000          ; 0204E9C8 010a81e2
	ldrb     r0, [r0, #0x2de]         ; 0204E9CC de02d0e5
	cmp      r0, #9                   ; 0204E9D0 090050e3
	bne      .loc_0204E9F4            ; 0204E9D4 0600001a
	add      r0, r1, #0x294           ; 0204E9D8 a50f81e2
	mov      r2, #0                   ; 0204E9DC 0020a0e3
	ldr      r1, [pc, #0x1c]          ; 0204E9E0 1c109fe5
	; func pointer
	ldr      r3, [pc, #0x1c]          ; 0204E9E4 1c309fe5
	add      r0, r0, #0x1000          ; 0204E9E8 010a80e2
	str      r2, [sp]                 ; 0204E9EC 00208de5
	bl       Timer_02006CF8           ; 0204E9F0 c0e0feeb
.loc_0204E9F4:
	mov      r0, r4                   ; 0204E9F4 0400a0e1
	bl       OsRestoreIrq             ; 0204E9F8 42e2feeb
	pop      {r3, r4, r5, pc}         ; 0204E9FC 3880bde8
	.word    0x02164F34          ; 0204EA00
	.word    0x022F5341          ; 0204EA04
	; func pointer -> Thunk_0204EA0C
	.word    0x0204EA0C          ; 0204EA08


Thunk_0204EA0C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204EA0C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0204EA0C 00c09fe5
	bx       ip                       ; 0204EA10 1cff2fe1
	; func pointer -> Timer_0204E9A4
	.word    0x0204E9A4          ; 0204EA14


Thunk_0204EA18::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204EA18, 0x8 bytes
; called from 2 known site(s)
	.arm
	mov      r0, #1                   ; 0204EA18 0100a0e3
	bx       lr                       ; 0204EA1C 1eff2fe1


Sub_0204EA20::
; General logic (not yet identified)
; arm at 0x0204EA20, 0x50 bytes
; calls: OsDisableIrq, Thunk_0204E678, OsRestoreIrq, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0204EA20 10402de9
	bl       OsDisableIrq             ; 0204EA24 32e2feeb
	mov      r4, r0                   ; 0204EA28 0040a0e1
	bl       Thunk_0204E678           ; 0204EA2C 11ffffeb
	cmp      r0, #0                   ; 0204EA30 000050e3
	bne      .loc_0204EA44            ; 0204EA34 0200001a
	mov      r0, r4                   ; 0204EA38 0400a0e1
	bl       OsRestoreIrq             ; 0204EA3C 31e2feeb
	pop      {r4, pc}                 ; 0204EA40 1080bde8
.loc_0204EA44:
	add      r1, r0, #0x1000          ; 0204EA44 011a80e2
	ldr      r0, [r1, #0x2c4]         ; 0204EA48 c40291e5
	cmp      r0, #0                   ; 0204EA4C 000050e3
	ldrne    r2, [r1, #0x2c8]         ; 0204EA50 c8229115
	cmpne    r2, #0                   ; 0204EA54 00005213
	ble      .loc_0204EA64            ; 0204EA58 010000da
	mov      r1, #0                   ; 0204EA5C 0010a0e3
	bl       MiCpuFill8               ; 0204EA60 48e5feeb
.loc_0204EA64:
	mov      r0, r4                   ; 0204EA64 0400a0e1
	bl       OsRestoreIrq             ; 0204EA68 26e2feeb
	pop      {r4, pc}                 ; 0204EA6C 1080bde8


Sub_0204EA70::
; General logic (not yet identified)
; arm at 0x0204EA70, 0x58 bytes
; calls: OsDisableIrq, Thunk_0204E678, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204EA70 38402de9
	bl       OsDisableIrq             ; 0204EA74 1ee2feeb
	mov      r4, r0                   ; 0204EA78 0040a0e1
	bl       Thunk_0204E678           ; 0204EA7C fdfeffeb
	cmp      r0, #0                   ; 0204EA80 000050e3
	mov      r5, #0                   ; 0204EA84 0050a0e3
	bne      .loc_0204EA9C            ; 0204EA88 0300001a
	mov      r0, r4                   ; 0204EA8C 0400a0e1
	bl       OsRestoreIrq             ; 0204EA90 1ce2feeb
	mov      r0, r5                   ; 0204EA94 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0204EA98 3880bde8
.loc_0204EA9C:
	add      r0, r0, #0x1000          ; 0204EA9C 010a80e2
	ldr      r1, [r0, #0x2c4]         ; 0204EAA0 c41290e5
	cmp      r1, #0                   ; 0204EAA4 000051e3
	beq      .loc_0204EAB8            ; 0204EAA8 0200000a
	ldr      r0, [r0, #0x2c8]         ; 0204EAAC c80290e5
	cmp      r0, #0xc                 ; 0204EAB0 0c0050e3
	ldrhi    r5, [r1]                 ; 0204EAB4 00509185
.loc_0204EAB8:
	mov      r0, r4                   ; 0204EAB8 0400a0e1
	bl       OsRestoreIrq             ; 0204EABC 11e2feeb
	mov      r0, r5                   ; 0204EAC0 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0204EAC4 3880bde8


Sub_0204EAC8::
; General logic (not yet identified)
; arm at 0x0204EAC8, 0x78 bytes
; calls: OsDisableIrq, Thunk_0204E678, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204EAC8 38402de9
	mov      r5, r0                   ; 0204EACC 0050a0e1
	bl       OsDisableIrq             ; 0204EAD0 07e2feeb
	mov      r4, r0                   ; 0204EAD4 0040a0e1
	bl       Thunk_0204E678           ; 0204EAD8 e6feffeb
	cmp      r0, #0                   ; 0204EADC 000050e3
	bne      .loc_0204EAF4            ; 0204EAE0 0300001a
	mov      r0, r4                   ; 0204EAE4 0400a0e1
	bl       OsRestoreIrq             ; 0204EAE8 06e2feeb
	mov      r0, #0                   ; 0204EAEC 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0204EAF0 3880bde8
.loc_0204EAF4:
	add      r1, r0, #0x1000          ; 0204EAF4 011a80e2
	cmp      r5, #0                   ; 0204EAF8 000055e3
	ldrb     r1, [r1, #0x2dc]         ; 0204EAFC dc12d1e5
	mov      r5, #1                   ; 0204EB00 0150a0e3
	beq      .loc_0204EB1C            ; 0204EB04 0400000a
	cmp      r1, #0                   ; 0204EB08 000051e3
	moveq    r5, #0                   ; 0204EB0C 0050a003
	add      r0, r0, #0x1000          ; 0204EB10 010a80e2
	mov      r1, #1                   ; 0204EB14 0110a0e3
	b        .loc_0204EB2C            ; 0204EB18 030000ea
.loc_0204EB1C:
	cmp      r1, #0                   ; 0204EB1C 000051e3
	moveq    r5, #0                   ; 0204EB20 0050a003
	add      r0, r0, #0x1000          ; 0204EB24 010a80e2
	mov      r1, #0                   ; 0204EB28 0010a0e3
.loc_0204EB2C:
	strb     r1, [r0, #0x2dc]         ; 0204EB2C dc12c0e5
	mov      r0, r4                   ; 0204EB30 0400a0e1
	bl       OsRestoreIrq             ; 0204EB34 f3e1feeb
	mov      r0, r5                   ; 0204EB38 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0204EB3C 3880bde8


Thunk_0204EB40::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204EB40, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0204EB40 00c09fe5
	bx       ip                       ; 0204EB44 1cff2fe1
	; func pointer -> Sub_0204EB4C
	.word    0x0204EB4C          ; 0204EB48


Sub_0204EB4C::
; General logic (not yet identified)
; arm at 0x0204EB4C, 0x58 bytes
; calls: OsDisableIrq, Thunk_0204E678, OsRestoreIrq, Sub_0204EDA4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204EB4C 38402de9
	mov      r4, r0                   ; 0204EB50 0040a0e1
	bl       OsDisableIrq             ; 0204EB54 e6e1feeb
	mov      r5, r0                   ; 0204EB58 0050a0e1
	bl       Thunk_0204E678           ; 0204EB5C c5feffeb
	cmp      r0, #0                   ; 0204EB60 000050e3
	bne      .loc_0204EB78            ; 0204EB64 0300001a
	mov      r0, r5                   ; 0204EB68 0500a0e1
	bl       OsRestoreIrq             ; 0204EB6C e5e1feeb
	mov      r0, #0                   ; 0204EB70 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0204EB74 3880bde8
.loc_0204EB78:
	mov      r0, r4                   ; 0204EB78 0400a0e1
	bl       Sub_0204EDA4             ; 0204EB7C 880000eb
	movs     r4, r0                   ; 0204EB80 0040b0e1
	mov      r0, r5                   ; 0204EB84 0500a0e1
	bne      .loc_0204EB98            ; 0204EB88 0200001a
	bl       OsRestoreIrq             ; 0204EB8C dde1feeb
	mov      r0, #0                   ; 0204EB90 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0204EB94 3880bde8
.loc_0204EB98:
	bl       OsRestoreIrq             ; 0204EB98 dae1feeb
	add      r0, r4, #0x10            ; 0204EB9C 100084e2
	pop      {r3, r4, r5, pc}         ; 0204EBA0 3880bde8


Sub_0204EBA4::
; General logic (not yet identified)
; arm at 0x0204EBA4, 0x98 bytes
; calls: Thunk_0204E678, Sub_0204ED38, Sub_0204EC3C, Sub_0204ED08, Sub_0204EEB0, Sub_0204EDF8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0204EBA4 f8402de9
	mov      r5, r0                   ; 0204EBA8 0050a0e1
	mov      r4, r1                   ; 0204EBAC 0140a0e1
	bl       Thunk_0204E678           ; 0204EBB0 b0feffeb
	movs     r6, r0                   ; 0204EBB4 0060b0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 0204EBB8 f880bd08
	add      r0, r6, #0x1000          ; 0204EBBC 010a86e2
	ldrb     r1, [r0, #0x2dc]         ; 0204EBC0 dc12d0e5
	cmp      r1, #0                   ; 0204EBC4 000051e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0204EBC8 f880bd18
	ldrb     r0, [r0, #0x2df]         ; 0204EBCC df02d0e5
	cmp      r0, #1                   ; 0204EBD0 010050e3
	bne      .loc_0204EBE4            ; 0204EBD4 0200001a
	ldrh     r0, [r5, #0x3c]          ; 0204EBD8 bc03d5e1
	cmp      r0, #0                   ; 0204EBDC 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0204EBE0 f880bd18
.loc_0204EBE4:
	add      r0, r5, #4               ; 0204EBE4 040085e2
	bl       Sub_0204ED38             ; 0204EBE8 520000eb
	movs     r7, r0                   ; 0204EBEC 0070b0e1
	bne      .loc_0204EBFC            ; 0204EBF0 0100001a
	bl       Sub_0204EC3C             ; 0204EBF4 100000eb
	mov      r7, r0                   ; 0204EBF8 0070a0e1
.loc_0204EBFC:
	cmp      r7, #0                   ; 0204EBFC 000057e3
	addeq    r0, r6, #0x1000          ; 0204EC00 010a8602
	ldreq    r0, [r0, #0x2cc]         ; 0204EC04 cc029005
	cmpeq    r0, #1                   ; 0204EC08 01005003
	bne      .loc_0204EC18            ; 0204EC0C 0100001a
	bl       Sub_0204ED08             ; 0204EC10 3c0000eb
	mov      r7, r0                   ; 0204EC14 0070a0e1
.loc_0204EC18:
	cmp      r7, #0                   ; 0204EC18 000057e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0204EC1C f880bd08
	mov      r0, r5                   ; 0204EC20 0500a0e1
	add      r1, r7, #0x10            ; 0204EC24 101087e2
	bl       Sub_0204EEB0             ; 0204EC28 a00000eb
	mov      r0, r7                   ; 0204EC2C 0700a0e1
	strh     r4, [r7, #2]             ; 0204EC30 b240c7e1
	bl       Sub_0204EDF8             ; 0204EC34 6f0000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0204EC38 f880bde8


Sub_0204EC3C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0204EC3C, 0xCC bytes
; calls: Thunk_0204E678
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204EC3C 10402de9
	bl       Thunk_0204E678           ; 0204EC40 8cfeffeb
	add      r2, r0, #0x1000          ; 0204EC44 012a80e2
	ldr      r1, [r2, #0x2c4]         ; 0204EC48 c41292e5
	mov      r0, #0                   ; 0204EC4C 0000a0e3
	cmp      r1, #0                   ; 0204EC50 000051e3
	popeq    {r4, pc}                 ; 0204EC54 1080bd08
	ldr      r3, [r2, #0x2c8]         ; 0204EC58 c83292e5
	cmp      r3, #0xc                 ; 0204EC5C 0c0053e3
	popls    {r4, pc}                 ; 0204EC60 1080bd98
	ldr      r2, [pc, #0x98]          ; 0204EC64 98209fe5
	sub      r3, r3, #0xc             ; 0204EC68 0c3043e2
	umull    r2, ip, r3, r2           ; 0204EC6C 93228ce0
	lsrs     ip, ip, #6               ; 0204EC70 2cc3b0e1
	popeq    {r4, pc}                 ; 0204EC74 1080bd08
	ldr      r2, [r1]                 ; 0204EC78 002091e5
	cmp      ip, r2                   ; 0204EC7C 02005ce1
	popls    {r4, pc}                 ; 0204EC80 1080bd98
	mov      lr, r0                   ; 0204EC84 00e0a0e1
	cmp      ip, #0                   ; 0204EC88 00005ce3
	bls      .loc_0204ECB8            ; 0204EC8C 0900009a
	add      r4, r1, #0xc             ; 0204EC90 0c4081e2
	mov      r2, #0xd0                ; 0204EC94 d020a0e3
.loc_0204EC98:
	mul      r0, lr, r2               ; 0204EC98 9e0200e0
	ldrb     r3, [r4, r0]             ; 0204EC9C 0030d4e7
	add      r0, r4, r0               ; 0204ECA0 000084e0
	cmp      r3, #0                   ; 0204ECA4 000053e3
	beq      .loc_0204ECB8            ; 0204ECA8 0200000a
	add      lr, lr, #1               ; 0204ECAC 01e08ee2
	cmp      lr, ip                   ; 0204ECB0 0c005ee1
	blo      .loc_0204EC98            ; 0204ECB4 f7ffff3a
.loc_0204ECB8:
	cmp      lr, ip                   ; 0204ECB8 0c005ee1
	pophs    {r4, pc}                 ; 0204ECBC 1080bd28
	mov      r2, #1                   ; 0204ECC0 0120a0e3
	strb     r2, [r0]                 ; 0204ECC4 0020c0e5
	ldr      r3, [r1]                 ; 0204ECC8 003091e5
	mov      r2, #0                   ; 0204ECCC 0020a0e3
	str      r3, [r0, #4]             ; 0204ECD0 043080e5
	str      r2, [r0, #0xc]           ; 0204ECD4 0c2080e5
	ldr      r2, [r1, #8]             ; 0204ECD8 082091e5
	str      r2, [r0, #8]             ; 0204ECDC 082080e5
	str      r0, [r1, #8]             ; 0204ECE0 080081e5
	ldr      r2, [r0, #8]             ; 0204ECE4 082090e5
	cmp      r2, #0                   ; 0204ECE8 000052e3
	strne    r0, [r2, #0xc]           ; 0204ECEC 0c008215
	streq    r0, [r1, #4]             ; 0204ECF0 04008105
	ldr      r2, [r1]                 ; 0204ECF4 002091e5
	add      r2, r2, #1               ; 0204ECF8 012082e2
	str      r2, [r1]                 ; 0204ECFC 002081e5
	pop      {r4, pc}                 ; 0204ED00 1080bde8
	.word    0x4EC4EC4F          ; 0204ED04


Sub_0204ED08::
; General logic (not yet identified)
; arm at 0x0204ED08, 0x30 bytes
; calls: Thunk_0204E678
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0204ED08 08402de9
	bl       Thunk_0204E678           ; 0204ED0C 59feffeb
	add      r0, r0, #0x1000          ; 0204ED10 010a80e2
	ldr      r1, [r0, #0x2c4]         ; 0204ED14 c41290e5
	cmp      r1, #0                   ; 0204ED18 000051e3
	beq      .loc_0204ED30            ; 0204ED1C 0300000a
	ldr      r0, [r0, #0x2c8]         ; 0204ED20 c80290e5
	cmp      r0, #0xc                 ; 0204ED24 0c0050e3
	ldrhi    r0, [r1, #4]             ; 0204ED28 04009185
	pophi    {r3, pc}                 ; 0204ED2C 0880bd88
.loc_0204ED30:
	mov      r0, #0                   ; 0204ED30 0000a0e3
	pop      {r3, pc}                 ; 0204ED34 0880bde8


Sub_0204ED38::
; Contains a loop
; arm at 0x0204ED38, 0x6C bytes
; calls: Thunk_0204E678, Thunk_0204F380
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204ED38 38402de9
	mov      r5, r0                   ; 0204ED3C 0050a0e1
	bl       Thunk_0204E678           ; 0204ED40 4cfeffeb
	add      r0, r0, #0x1000          ; 0204ED44 010a80e2
	mov      r4, #0                   ; 0204ED48 0040a0e3
	cmp      r5, #0                   ; 0204ED4C 000055e3
	ldr      r1, [r0, #0x2c4]         ; 0204ED50 c41290e5
	moveq    r0, r4                   ; 0204ED54 0400a001
	popeq    {r3, r4, r5, pc}         ; 0204ED58 3880bd08
	cmp      r1, #0                   ; 0204ED5C 000051e3
	beq      .loc_0204ED9C            ; 0204ED60 0d00000a
	ldr      r0, [r0, #0x2c8]         ; 0204ED64 c80290e5
	cmp      r0, #0xc                 ; 0204ED68 0c0050e3
	bls      .loc_0204ED9C            ; 0204ED6C 0a00009a
	ldr      r4, [r1, #4]             ; 0204ED70 044091e5
	cmp      r4, #0                   ; 0204ED74 000054e3
	beq      .loc_0204ED9C            ; 0204ED78 0700000a
.loc_0204ED7C:
	mov      r1, r5                   ; 0204ED7C 0510a0e1
	add      r0, r4, #0x14            ; 0204ED80 140084e2
	bl       Thunk_0204F380           ; 0204ED84 7d0100eb
	cmp      r0, #0                   ; 0204ED88 000050e3
	bne      .loc_0204ED9C            ; 0204ED8C 0200001a
	ldr      r4, [r4, #0xc]           ; 0204ED90 0c4094e5
	cmp      r4, #0                   ; 0204ED94 000054e3
	bne      .loc_0204ED7C            ; 0204ED98 f7ffff1a
.loc_0204ED9C:
	mov      r0, r4                   ; 0204ED9C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0204EDA0 3880bde8


Sub_0204EDA4::
; Contains a loop
; arm at 0x0204EDA4, 0x54 bytes
; calls: Thunk_0204E678
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204EDA4 10402de9
	mov      r4, r0                   ; 0204EDA8 0040a0e1
	bl       Thunk_0204E678           ; 0204EDAC 31feffeb
	add      r1, r0, #0x1000          ; 0204EDB0 011a80e2
	ldr      r2, [r1, #0x2c4]         ; 0204EDB4 c42291e5
	mov      r0, #0                   ; 0204EDB8 0000a0e3
	cmp      r2, #0                   ; 0204EDBC 000052e3
	popeq    {r4, pc}                 ; 0204EDC0 1080bd08
	ldr      r1, [r1, #0x2c8]         ; 0204EDC4 c81291e5
	cmp      r1, #0xc                 ; 0204EDC8 0c0051e3
	popls    {r4, pc}                 ; 0204EDCC 1080bd98
	ldr      r0, [r2, #4]             ; 0204EDD0 040092e5
	cmp      r0, #0                   ; 0204EDD4 000050e3
	popeq    {r4, pc}                 ; 0204EDD8 1080bd08
.loc_0204EDDC:
	ldr      r1, [r0, #4]             ; 0204EDDC 041090e5
	cmp      r1, r4                   ; 0204EDE0 040051e1
	popeq    {r4, pc}                 ; 0204EDE4 1080bd08
	ldr      r0, [r0, #0xc]           ; 0204EDE8 0c0090e5
	cmp      r0, #0                   ; 0204EDEC 000050e3
	bne      .loc_0204EDDC            ; 0204EDF0 f9ffff1a
	pop      {r4, pc}                 ; 0204EDF4 1080bde8


Sub_0204EDF8::
; Contains a loop
; arm at 0x0204EDF8, 0xB8 bytes
; calls: Thunk_0204E678
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204EDF8 10402de9
	mov      r4, r0                   ; 0204EDFC 0040a0e1
	bl       Thunk_0204E678           ; 0204EE00 1cfeffeb
	add      r1, r0, #0x1000          ; 0204EE04 011a80e2
	ldr      r0, [r1, #0x2c4]         ; 0204EE08 c40291e5
	cmp      r4, #0                   ; 0204EE0C 000054e3
	cmpne    r0, #0                   ; 0204EE10 00005013
	popeq    {r4, pc}                 ; 0204EE14 1080bd08
	ldr      r1, [r1, #0x2c8]         ; 0204EE18 c81291e5
	cmp      r1, #0xc                 ; 0204EE1C 0c0051e3
	popls    {r4, pc}                 ; 0204EE20 1080bd98
	ldr      r3, [r0, #4]             ; 0204EE24 043090e5
	cmp      r3, #0                   ; 0204EE28 000053e3
	beq      .loc_0204EE70            ; 0204EE2C 0f00000a
.loc_0204EE30:
	cmp      r3, r4                   ; 0204EE30 040053e1
	bne      .loc_0204EE64            ; 0204EE34 0a00001a
	ldr      r2, [r3, #8]             ; 0204EE38 082093e5
	ldr      r1, [r3, #0xc]           ; 0204EE3C 0c1093e5
	cmp      r2, #0                   ; 0204EE40 000052e3
	strne    r1, [r2, #0xc]           ; 0204EE44 0c108215
	streq    r1, [r0, #4]             ; 0204EE48 04108005
	ldr      r2, [r3, #0xc]           ; 0204EE4C 0c2093e5
	ldr      r1, [r3, #8]             ; 0204EE50 081093e5
	cmp      r2, #0                   ; 0204EE54 000052e3
	strne    r1, [r2, #8]             ; 0204EE58 08108215
	streq    r1, [r0, #8]             ; 0204EE5C 08108005
	b        .loc_0204EE70            ; 0204EE60 020000ea
.loc_0204EE64:
	ldr      r3, [r3, #0xc]           ; 0204EE64 0c3093e5
	cmp      r3, #0                   ; 0204EE68 000053e3
	bne      .loc_0204EE30            ; 0204EE6C efffff1a
.loc_0204EE70:
	mov      r1, #0                   ; 0204EE70 0010a0e3
	str      r1, [r4, #0xc]           ; 0204EE74 0c1084e5
	ldr      r1, [r0, #8]             ; 0204EE78 081090e5
	str      r1, [r4, #8]             ; 0204EE7C 081084e5
	str      r4, [r0, #8]             ; 0204EE80 084080e5
	ldr      r1, [r4, #8]             ; 0204EE84 081094e5
	cmp      r1, #0                   ; 0204EE88 000051e3
	strne    r4, [r1, #0xc]           ; 0204EE8C 0c408115
	streq    r4, [r0, #4]             ; 0204EE90 04408005
	cmp      r3, #0                   ; 0204EE94 000053e3
	ldreq    r1, [r0]                 ; 0204EE98 00109005
	streq    r1, [r4, #4]             ; 0204EE9C 04108405
	ldreq    r1, [r0]                 ; 0204EEA0 00109005
	addeq    r1, r1, #1               ; 0204EEA4 01108102
	streq    r1, [r0]                 ; 0204EEA8 00108005
	pop      {r4, pc}                 ; 0204EEAC 1080bde8


Sub_0204EEB0::
; Contains a loop
; arm at 0x0204EEB0, 0x1B0 bytes
; calls: Thunk_0204E678, Memcpy_02007EF0, Memcpy_02007F3C, Strlen_02008230, Sub_02008260
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0204EEB0 f84f2de9
	sub      sp, sp, #0x10            ; 0204EEB4 10d04de2
	mov      fp, r0                   ; 0204EEB8 00b0a0e1
	mov      r4, r1                   ; 0204EEBC 0140a0e1
	bl       Thunk_0204E678           ; 0204EEC0 ecfdffeb
	mov      r6, #0                   ; 0204EEC4 0060a0e3
	str      r0, [sp]                 ; 0204EEC8 00008de5
	mov      r0, r6                   ; 0204EECC 0600a0e1
	mov      r1, r4                   ; 0204EED0 0410a0e1
	mov      r2, #0xc0                ; 0204EED4 c020a0e3
	bl       Memcpy_02007EF0          ; 0204EED8 04e4feeb
	mov      r5, #0x40                ; 0204EEDC 4050a0e3
	mov      r0, fp                   ; 0204EEE0 0b00a0e1
	mov      r1, r4                   ; 0204EEE4 0410a0e1
	mov      r2, r5                   ; 0204EEE8 0520a0e1
	bl       Memcpy_02007F3C          ; 0204EEEC 12e4feeb
	ldr      r0, [sp]                 ; 0204EEF0 00009de5
	strh     r6, [r4, #0x3e]          ; 0204EEF4 be63c4e1
	add      r0, r0, #0x1000          ; 0204EEF8 010a80e2
	ldrb     r0, [r0, #0x2df]         ; 0204EEFC df02d0e5
	; ptr 0x0211C2D4
	ldr      r1, [pc, #0x150]         ; 0204EF00 50119fe5
	mov      r7, #0                   ; 0204EF04 0070a0e3
	cmp      r0, #1                   ; 0204EF08 010050e3
	moveq    r0, #0x20                ; 0204EF0C 2000a003
	strheq   r0, [r4]                 ; 0204EF10 b000c401
	strhne   r5, [r4]                 ; 0204EF14 b050c411
	ldrb     r3, [r1]                 ; 0204EF18 0030d1e5
	ldrb     r2, [r1, #1]             ; 0204EF1C 0120d1e5
	; ptr 0x0211C2D8
	ldr      r0, [pc, #0x134]         ; 0204EF20 34019fe5
	strb     r3, [sp, #9]             ; 0204EF24 0930cde5
	strb     r2, [sp, #0xa]           ; 0204EF28 0a20cde5
	ldrb     r5, [r1, #2]             ; 0204EF2C 0250d1e5
	ldrb     r3, [r1, #3]             ; 0204EF30 0330d1e5
	ldrb     r2, [r0]                 ; 0204EF34 0020d0e5
	ldrb     r1, [r0, #1]             ; 0204EF38 0110d0e5
	strb     r5, [sp, #0xb]           ; 0204EF3C 0b50cde5
	strb     r2, [sp, #4]             ; 0204EF40 0420cde5
	strb     r3, [sp, #0xc]           ; 0204EF44 0c30cde5
	strb     r1, [sp, #5]             ; 0204EF48 0510cde5
	ldrb     r1, [r0, #3]             ; 0204EF4C 0310d0e5
	ldrb     r2, [r0, #2]             ; 0204EF50 0220d0e5
	mov      r8, r7                   ; 0204EF54 0780a0e1
	strb     r1, [sp, #7]             ; 0204EF58 0710cde5
	strb     r2, [sp, #6]             ; 0204EF5C 0620cde5
	ldrb     r0, [r0, #4]             ; 0204EF60 0400d0e5
	add      r5, fp, #0x40            ; 0204EF64 40508be2
	add      r6, r4, #0x40            ; 0204EF68 406084e2
	strb     r0, [sp, #8]             ; 0204EF6C 0800cde5
	ldrh     r0, [fp, #0x3e]          ; 0204EF70 be03dbe1
	cmp      r0, #0                   ; 0204EF74 000050e3
	bls      .loc_0204F028            ; 0204EF78 2a00009a
.loc_0204EF7C:
	ldrb     r0, [r5]                 ; 0204EF7C 0000d5e5
	ldrb     sb, [r5, #1]             ; 0204EF80 0190d5e5
	cmp      r0, #0x32                ; 0204EF84 320050e3
	cmpne    r0, #0x2a                ; 0204EF88 2a005013
	cmpne    r0, #0x2f                ; 0204EF8C 2f005013
	cmpne    r0, #7                   ; 0204EF90 07005013
	cmpne    r0, #0x30                ; 0204EF94 30005013
	bne      .loc_0204EFA0            ; 0204EF98 0000001a
	b        .loc_0204EFD8            ; 0204EF9C 0d0000ea
.loc_0204EFA0:
	cmp      r0, #0xdd                ; 0204EFA0 dd0050e3
	bne      .loc_0204F008            ; 0204EFA4 1700001a
	add      r1, sp, #9               ; 0204EFA8 09108de2
	mov      r2, #4                   ; 0204EFAC 0420a0e3
	add      r0, r5, #2               ; 0204EFB0 020085e2
	bl       Strlen_02008230          ; 0204EFB4 9de4feeb
	cmp      r0, #0                   ; 0204EFB8 000050e3
	beq      .loc_0204EFD8            ; 0204EFBC 0500000a
	add      r1, sp, #4               ; 0204EFC0 04108de2
	mov      r2, #5                   ; 0204EFC4 0520a0e3
	add      r0, r5, #2               ; 0204EFC8 020085e2
	bl       Strlen_02008230          ; 0204EFCC 97e4feeb
	cmp      r0, #0                   ; 0204EFD0 000050e3
	bne      .loc_0204F008            ; 0204EFD4 0b00001a
.loc_0204EFD8:
	add      sl, sb, #2               ; 0204EFD8 02a089e2
	mov      r0, r5                   ; 0204EFDC 0500a0e1
	mov      r1, r6                   ; 0204EFE0 0610a0e1
	and      r2, sl, #0xff            ; 0204EFE4 ff200ae2
	bl       Sub_02008260             ; 0204EFE8 9ce4feeb
	ldrh     r0, [r4, #0x3e]          ; 0204EFEC be03d4e1
	and      r1, sl, #0xff            ; 0204EFF0 ff100ae2
	add      r1, r7, r1               ; 0204EFF4 011087e0
	add      r0, r0, #1               ; 0204EFF8 010080e2
	add      r6, r6, sl               ; 0204EFFC 0a6086e0
	and      r7, r1, #0xff            ; 0204F000 ff7001e2
	strh     r0, [r4, #0x3e]          ; 0204F004 be03c4e1
.loc_0204F008:
	ldrh     r1, [fp, #0x3e]          ; 0204F008 be13dbe1
	add      r0, r8, #1               ; 0204F00C 010088e2
	add      r2, sb, #2               ; 0204F010 022089e2
	add      r5, r5, r2               ; 0204F014 025085e0
	lsl      r0, r0, #0x10            ; 0204F018 0008a0e1
	cmp      r1, r0, lsr #16          ; 0204F01C 200851e1
	lsr      r8, r0, #0x10            ; 0204F020 2088a0e1
	bhi      .loc_0204EF7C            ; 0204F024 d4ffff8a
.loc_0204F028:
	ldr      r0, [sp]                 ; 0204F028 00009de5
	add      r0, r0, #0x1000          ; 0204F02C 010a80e2
	ldrb     r0, [r0, #0x2df]         ; 0204F030 df02d0e5
	cmp      r0, #1                   ; 0204F034 010050e3
	ldrheq   r1, [r4]                 ; 0204F038 b010d401
	lsleq    r0, r7, #0x10            ; 0204F03C 0708a001
	addeq    r0, r1, r0, lsr #16      ; 0204F040 20088100
	ldrhne   r0, [r4]                 ; 0204F044 b000d411
	addne    r0, r0, r7               ; 0204F048 07008010
	strh     r0, [r4]                 ; 0204F04C b000c4e1
	add      sp, sp, #0x10            ; 0204F050 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0204F054 f88fbde8
	.word    0x0211C2D4          ; 0204F058
	.word    0x0211C2D8          ; 0204F05C


Sub_0204F060::
; General logic (not yet identified)
; arm at 0x0204F060, 0x54 bytes
; calls: MiCpuFill8, Sub_02005E68
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204F060 38402de9
	ldr      r4, [pc, #0x3c]          ; 0204F064 3c409fe5
	ldrb     r0, [r4]                 ; 0204F068 0000d4e5
	cmp      r0, #0                   ; 0204F06C 000050e3
	popne    {r3, r4, r5, pc}         ; 0204F070 3880bd18
	mov      r0, #1                   ; 0204F074 0100a0e3
	mov      r5, #0                   ; 0204F078 0050a0e3
	strb     r0, [r4]                 ; 0204F07C 0000c4e5
	ldr      r0, [pc, #0x24]          ; 0204F080 24009fe5
	mov      r1, r5                   ; 0204F084 0510a0e1
	mov      r2, #6                   ; 0204F088 0620a0e3
	strh     r5, [r4, #0x24]          ; 0204F08C b452c4e1
	bl       MiCpuFill8               ; 0204F090 bce3feeb
	str      r5, [r4, #8]             ; 0204F094 085084e5
	ldr      r0, [pc, #0x10]          ; 0204F098 10009fe5
	str      r5, [r4, #4]             ; 0204F09C 045084e5
	bl       Sub_02005E68             ; 0204F0A0 70dbfeeb
	pop      {r3, r4, r5, pc}         ; 0204F0A4 3880bde8
	.word    0x02164F3C          ; 0204F0A8
	.word    0x02164F6C          ; 0204F0AC
	.word    0x02164F48          ; 0204F0B0


Sub_0204F0B4::
; Leaf function (calls nothing)
; arm at 0x0204F0B4, 0x20 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0204F0B4 08402de9
	ldr      ip, [pc, #0x10]          ; 0204F0B8 10c09fe5
	ldr      ip, [ip, #0x28]          ; 0204F0BC 28c09ce5
	cmp      ip, #0                   ; 0204F0C0 00005ce3
	popeq    {r3, pc}                 ; 0204F0C4 0880bd08
	blx      ip                       ; 0204F0C8 3cff2fe1
	pop      {r3, pc}                 ; 0204F0CC 0880bde8
	.word    0x02164F3C          ; 0204F0D0


Thunk_0204F0D4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204F0D4, 0xC bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc]                 ; 0204F0D4 00009fe5
	bx       lr                       ; 0204F0D8 1eff2fe1
	.word    0x02164F3C          ; 0204F0DC


Sub_0204F0E0::
; General logic (not yet identified)
; arm at 0x0204F0E0, 0x44 bytes
; calls: Thunk_0204E678, OsDisableIrq, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204F0E0 38402de9
	mov      r5, #0                   ; 0204F0E4 0050a0e3
	bl       Thunk_0204E678           ; 0204F0E8 62fdffeb
	mov      r4, r0                   ; 0204F0EC 0040a0e1
	bl       OsDisableIrq             ; 0204F0F0 7fe0feeb
	cmp      r4, #0                   ; 0204F0F4 000054e3
	beq      .loc_0204F118            ; 0204F0F8 0600000a
	add      r1, r4, #0x1000          ; 0204F0FC 011a84e2
	ldrb     r2, [r1, #0x2de]         ; 0204F100 de22d1e5
	cmp      r2, #9                   ; 0204F104 090052e3
	ldrbeq   r1, [r1, #0x2dd]         ; 0204F108 dd12d105
	cmpeq    r1, #0                   ; 0204F10C 00005103
	addeq    r1, r4, #0x2e4           ; 0204F110 b91f8402
	addeq    r5, r1, #0x1000          ; 0204F114 015a8102
.loc_0204F118:
	bl       OsRestoreIrq             ; 0204F118 7ae0feeb
	mov      r0, r5                   ; 0204F11C 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0204F120 3880bde8


Sub_0204F124::
; General logic (not yet identified)
; arm at 0x0204F124, 0x5C bytes
; calls: Thunk_0204E678, OsDisableIrq, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0204F124 f8402de9
	mov      r7, #0                   ; 0204F128 0070a0e3
	mov      r5, r0                   ; 0204F12C 0050a0e1
	mov      r4, r7                   ; 0204F130 0740a0e1
	bl       Thunk_0204E678           ; 0204F134 4ffdffeb
	mov      r6, r0                   ; 0204F138 0060a0e1
	bl       OsDisableIrq             ; 0204F13C 6ce0feeb
	cmp      r6, #0                   ; 0204F140 000056e3
	beq      .loc_0204F16C            ; 0204F144 0800000a
	add      r1, r6, #0x1000          ; 0204F148 011a86e2
	ldrb     r2, [r1, #0x2de]         ; 0204F14C de22d1e5
	cmp      r2, #9                   ; 0204F150 090052e3
	ldrbeq   r1, [r1, #0x2dd]         ; 0204F154 dd12d105
	cmpeq    r1, #0                   ; 0204F158 00005103
	addeq    r1, r6, #0x1200          ; 0204F15C 121c8602
	ldrheq   r4, [r1, #0xea]          ; 0204F160 ba4ed101
	addeq    r1, r6, #0x2ec           ; 0204F164 bb1f8602
	addeq    r7, r1, #0x1000          ; 0204F168 017a8102
.loc_0204F16C:
	bl       OsRestoreIrq             ; 0204F16C 65e0feeb
	cmp      r5, #0                   ; 0204F170 000055e3
	strhne   r4, [r5]                 ; 0204F174 b040c511
	mov      r0, r7                   ; 0204F178 0700a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0204F17C f880bde8


Sub_0204F180::
; General logic (not yet identified)
; arm at 0x0204F180, 0x20 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0204F180 10402de9
	mov      r4, r0                   ; 0204F184 0040a0e1
	bl       OsDisableIrq             ; 0204F188 59e0feeb
	ldr      r1, [pc, #8]             ; 0204F18C 08109fe5
	str      r4, [r1, #0x28]          ; 0204F190 284081e5
	bl       OsRestoreIrq             ; 0204F194 5be0feeb
	pop      {r4, pc}                 ; 0204F198 1080bde8
	.word    0x02164F3C          ; 0204F19C


Sub_0204F1A0::
; General logic (not yet identified)
; arm at 0x0204F1A0, 0x118 bytes
; calls: OsDisableIrq, Thunk_0204E678, OsRestoreIrq, Sub_02005E8C, Thunk_02005EDC, Sub_0204F308, Sub_0204F998
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0204F1A0 f0472de9
	sub      sp, sp, #8               ; 0204F1A4 08d04de2
	mov      sb, r0                   ; 0204F1A8 0090a0e1
	mov      r8, r1                   ; 0204F1AC 0180a0e1
	mov      r7, r2                   ; 0204F1B0 0270a0e1
	mov      r6, r3                   ; 0204F1B4 0360a0e1
	bl       OsDisableIrq             ; 0204F1B8 4de0feeb
	mov      r5, r0                   ; 0204F1BC 0050a0e1
	bl       Thunk_0204E678           ; 0204F1C0 2cfdffeb
	cmp      r0, #0                   ; 0204F1C4 000050e3
	bne      .loc_0204F1E0            ; 0204F1C8 0400001a
	mov      r0, r5                   ; 0204F1CC 0500a0e1
	bl       OsRestoreIrq             ; 0204F1D0 4ce0feeb
	add      sp, sp, #8               ; 0204F1D4 08d08de2
	mvn      r0, #0                   ; 0204F1D8 0000e0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0204F1DC f087bde8
.loc_0204F1E0:
	ldr      sl, [pc, #0xcc]          ; 0204F1E0 cca09fe5
	mov      r0, sl                   ; 0204F1E4 0a00a0e1
	bl       Sub_02005E8C             ; 0204F1E8 27dbfeeb
	bl       Thunk_0204E678           ; 0204F1EC 21fdffeb
	movs     r4, r0                   ; 0204F1F0 0040b0e1
	bne      .loc_0204F214            ; 0204F1F4 0600001a
	mov      r0, sl                   ; 0204F1F8 0a00a0e1
	bl       Thunk_02005EDC           ; 0204F1FC 36dbfeeb
	mov      r0, r5                   ; 0204F200 0500a0e1
	bl       OsRestoreIrq             ; 0204F204 3fe0feeb
	add      sp, sp, #8               ; 0204F208 08d08de2
	mvn      r0, #0                   ; 0204F20C 0000e0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0204F210 f087bde8
.loc_0204F214:
	add      r0, r4, #0x1000          ; 0204F214 010a84e2
	ldrb     r1, [r0, #0x2de]         ; 0204F218 de12d0e5
	cmp      r1, #9                   ; 0204F21C 090051e3
	bne      .loc_0204F230            ; 0204F220 0200001a
	ldrb     r1, [r0, #0x2dd]         ; 0204F224 dd12d0e5
	cmp      r1, #1                   ; 0204F228 010051e3
	bne      .loc_0204F24C            ; 0204F22C 0600001a
.loc_0204F230:
	ldr      r0, [pc, #0x7c]          ; 0204F230 7c009fe5
	bl       Thunk_02005EDC           ; 0204F234 28dbfeeb
	mov      r0, r5                   ; 0204F238 0500a0e1
	bl       OsRestoreIrq             ; 0204F23C 31e0feeb
	add      sp, sp, #8               ; 0204F240 08d08de2
	mvn      r0, #3                   ; 0204F244 0300e0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0204F248 f087bde8
.loc_0204F24C:
	ldr      r1, [sp, #0x28]          ; 0204F24C 28109de5
	str      r6, [sp]                 ; 0204F250 00608de5
	str      r1, [sp, #4]             ; 0204F254 04108de5
	ldrb     r0, [r0, #0x2df]         ; 0204F258 df02d0e5
	mov      r1, r4                   ; 0204F25C 0410a0e1
	mov      r2, r8                   ; 0204F260 0820a0e1
	mov      r3, r7                   ; 0204F264 0730a0e1
	bl       Sub_0204F308             ; 0204F268 260000eb
	add      r1, r4, #0x1000          ; 0204F26C 011a84e2
	ldrb     r1, [r1, #0x2df]         ; 0204F270 df12d1e5
	cmp      r1, #1                   ; 0204F274 010051e3
	bne      .loc_0204F294            ; 0204F278 0500001a
	lsl      r2, r0, #0x10            ; 0204F27C 0028a0e1
	mov      r0, sb                   ; 0204F280 0900a0e1
	mov      r1, r4                   ; 0204F284 0410a0e1
	lsr      r2, r2, #0x10            ; 0204F288 2228a0e1
	mov      r3, #0                   ; 0204F28C 0030a0e3
	bl       Sub_0204F998             ; 0204F290 c00100eb
.loc_0204F294:
	ldr      r0, [pc, #0x18]          ; 0204F294 18009fe5
	bl       Thunk_02005EDC           ; 0204F298 0fdbfeeb
	mov      r0, r5                   ; 0204F29C 0500a0e1
	bl       OsRestoreIrq             ; 0204F2A0 18e0feeb
	ldr      r0, [sp, #0x28]          ; 0204F2A4 28009de5
	add      r0, r7, r0               ; 0204F2A8 000087e0
	add      sp, sp, #8               ; 0204F2AC 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0204F2B0 f087bde8
	.word    0x02164F48          ; 0204F2B4


Sub_0204F2B8::
; General logic (not yet identified)
; arm at 0x0204F2B8, 0x38 bytes
; calls: Sub_020056FC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0204F2B8 08402de9
	ldr      r2, [r0, #8]             ; 0204F2BC 082090e5
	ldr      r1, [pc, #0x24]          ; 0204F2C0 24109fe5
	cmp      r2, r1                   ; 0204F2C4 010052e1
	popne    {r3, pc}                 ; 0204F2C8 0880bd18
	ldr      r1, [r0, #0xc]           ; 0204F2CC 0c1090e5
	subs     r1, r1, #1               ; 0204F2D0 011051e2
	str      r1, [r0, #0xc]           ; 0204F2D4 0c1080e5
	popne    {r3, pc}                 ; 0204F2D8 0880bd18
	mov      r1, #0                   ; 0204F2DC 0010a0e3
	str      r1, [r0, #8]             ; 0204F2E0 081080e5
	bl       Sub_020056FC             ; 0204F2E4 04d9feeb
	pop      {r3, pc}                 ; 0204F2E8 0880bde8
	.word    0x01FF8000          ; 0204F2EC


Sub_0204F2F0::
; Leaf function (calls nothing)
; arm at 0x0204F2F0, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 0204F2F0 08109fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 0204F2F4 08c09fe5
	mov      r2, #6                   ; 0204F2F8 0620a0e3
	bx       ip                       ; 0204F2FC 1cff2fe1
	.word    0x02164F6C          ; 0204F300
	; func pointer -> Sub_02008260
	.word    0x02008260          ; 0204F304


Sub_0204F308::
; General logic (not yet identified)
; arm at 0x0204F308, 0x40 bytes
; calls: Sub_02008260
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0204F308 70402de9
	mov      r5, r3                   ; 0204F30C 0350a0e1
	mov      r0, r2                   ; 0204F310 0200a0e1
	mov      r2, r5                   ; 0204F314 0520a0e1
	mov      r6, r1                   ; 0204F318 0160a0e1
	ldr      r4, [sp, #0x14]          ; 0204F31C 14409de5
	bl       Sub_02008260             ; 0204F320 cee3feeb
	ldr      r0, [sp, #0x10]          ; 0204F324 10009de5
	cmp      r0, #0                   ; 0204F328 000050e3
	ldrne    r2, [sp, #0x14]          ; 0204F32C 14209d15
	cmpne    r2, #0                   ; 0204F330 00005213
	beq      .loc_0204F340            ; 0204F334 0100000a
	add      r1, r6, r5               ; 0204F338 051086e0
	bl       Sub_02008260             ; 0204F33C c7e3feeb
.loc_0204F340:
	add      r0, r5, r4               ; 0204F340 040085e0
	pop      {r4, r5, r6, pc}         ; 0204F344 7080bde8


Memcpy_0204F348::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0204F348, 0x38 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0204F348 08402de9
	cmp      r2, #0                   ; 0204F34C 000052e3
	mov      lr, #0                   ; 0204F350 00e0a0e3
	bls      .loc_0204F378            ; 0204F354 0700009a
.loc_0204F358:
	ldrb     ip, [r0, lr]             ; 0204F358 0ec0d0e7
	ldrb     r3, [r1, lr]             ; 0204F35C 0e30d1e7
	cmp      ip, r3                   ; 0204F360 03005ce1
	movne    r0, #0                   ; 0204F364 0000a013
	popne    {r3, pc}                 ; 0204F368 0880bd18
	add      lr, lr, #1               ; 0204F36C 01e08ee2
	cmp      lr, r2                   ; 0204F370 02005ee1
	blo      .loc_0204F358            ; 0204F374 f7ffff3a
.loc_0204F378:
	mov      r0, #1                   ; 0204F378 0100a0e3
	pop      {r3, pc}                 ; 0204F37C 0880bde8


Thunk_0204F380::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204F380, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0204F380 04c09fe5
	mov      r2, #6                   ; 0204F384 0620a0e3
	bx       ip                       ; 0204F388 1cff2fe1
	; func pointer -> Memcpy_0204F348
	.word    0x0204F348          ; 0204F38C


Sub_0204F390::
; General logic (not yet identified)
; arm at 0x0204F390, 0x48 bytes
; calls: OsDisableIrq, Thunk_0204E678, Sub_0204F40C, Sub_0204F3D8, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204F390 38402de9
	bl       OsDisableIrq             ; 0204F394 d6dffeeb
	mov      r4, r0                   ; 0204F398 0040a0e1
	bl       Thunk_0204E678           ; 0204F39C b5fcffeb
	cmp      r0, #0                   ; 0204F3A0 000050e3
	mov      r5, #0                   ; 0204F3A4 0050a0e3
	beq      .loc_0204F3C8            ; 0204F3A8 0600000a
	add      r0, r0, #0x1000          ; 0204F3AC 010a80e2
	ldrb     r0, [r0, #0x2de]         ; 0204F3B0 de02d0e5
	cmp      r0, #9                   ; 0204F3B4 090050e3
	bne      .loc_0204F3C8            ; 0204F3B8 0200001a
	bl       Sub_0204F40C             ; 0204F3BC 120000eb
	bl       Sub_0204F3D8             ; 0204F3C0 040000eb
	mov      r5, r0                   ; 0204F3C4 0050a0e1
.loc_0204F3C8:
	mov      r0, r4                   ; 0204F3C8 0400a0e1
	bl       OsRestoreIrq             ; 0204F3CC cddffeeb
	mov      r0, r5                   ; 0204F3D0 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0204F3D4 3880bde8


Sub_0204F3D8::
; General logic (not yet identified)
; arm at 0x0204F3D8, 0x34 bytes
; calls: Thunk_0204E678
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204F3D8 10402de9
	mov      r4, r0                   ; 0204F3DC 0040a0e1
	bl       Thunk_0204E678           ; 0204F3E0 a4fcffeb
	cmp      r4, #0x1c                ; 0204F3E4 1c0054e3
	movhs    r0, #3                   ; 0204F3E8 0300a023
	pophs    {r4, pc}                 ; 0204F3EC 1080bd28
	cmp      r4, #0x16                ; 0204F3F0 160054e3
	movhs    r0, #2                   ; 0204F3F4 0200a023
	pophs    {r4, pc}                 ; 0204F3F8 1080bd28
	mov      r0, #1                   ; 0204F3FC 0100a0e3
	cmp      r4, #0x10                ; 0204F400 100054e3
	movlo    r0, #0                   ; 0204F404 0000a033
	pop      {r4, pc}                 ; 0204F408 1080bde8


Sub_0204F40C::
; Contains a loop
; arm at 0x0204F40C, 0x80 bytes
; calls: MathSdivSoft
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0204F40C 08402de9
	ldr      r1, [pc, #0x6c]          ; 0204F410 6c109fe5
	mov      r0, #0                   ; 0204F414 0000a0e3
	ldrb     r1, [r1]                 ; 0204F418 0010d1e5
	cmp      r1, #0x10                ; 0204F41C 100051e3
	bls      .loc_0204F450            ; 0204F420 0a00009a
	ldr      r2, [pc, #0x5c]          ; 0204F424 5c209fe5
	mov      r3, r0                   ; 0204F428 0030a0e1
.loc_0204F42C:
	ldrb     r1, [r2, r3]             ; 0204F42C 0310d2e7
	add      r3, r3, #1               ; 0204F430 013083e2
	cmp      r3, #0x10                ; 0204F434 100053e3
	add      r0, r0, r1               ; 0204F438 010080e0
	blt      .loc_0204F42C            ; 0204F43C faffffba
	asr      r1, r0, #3               ; 0204F440 c011a0e1
	add      r0, r0, r1, lsr #28      ; 0204F444 210e80e0
	asr      r0, r0, #4               ; 0204F448 4002a0e1
	b        .loc_0204F47C            ; 0204F44C 0a0000ea
.loc_0204F450:
	cmp      r1, #0                   ; 0204F450 000051e3
	beq      .loc_0204F47C            ; 0204F454 0800000a
	mov      ip, r0                   ; 0204F458 00c0a0e1
	ble      .loc_0204F478            ; 0204F45C 050000da
	ldr      r3, [pc, #0x20]          ; 0204F460 20309fe5
.loc_0204F464:
	ldrb     r2, [r3, ip]             ; 0204F464 0c20d3e7
	add      ip, ip, #1               ; 0204F468 01c08ce2
	cmp      ip, r1                   ; 0204F46C 01005ce1
	add      r0, r0, r2               ; 0204F470 020080e0
	blt      .loc_0204F464            ; 0204F474 faffffba
.loc_0204F478:
	bl       MathSdivSoft             ; 0204F478 ba52ffeb
.loc_0204F47C:
	and      r0, r0, #0xff            ; 0204F47C ff0000e2
	pop      {r3, pc}                 ; 0204F480 0880bde8
	.word    0x02164F74          ; 0204F484
	.word    0x02164F75          ; 0204F488


Sub_0204F48C::
; General logic (not yet identified)
; arm at 0x0204F48C, 0x60 bytes
; calls: Thunk_0204E678
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204F48C 10402de9
	mov      r4, r0                   ; 0204F490 0040a0e1
	bl       Thunk_0204E678           ; 0204F494 77fcffeb
	ldr      r2, [pc, #0x44]          ; 0204F498 44209fe5
	asr      r0, r4, #2               ; 0204F49C 4401a0e1
	ldrb     ip, [r2]                 ; 0204F4A0 00c0d2e5
	tst      r4, #2                   ; 0204F4A4 020014e3
	addeq    r0, r0, #0x19            ; 0204F4A8 19008002
	lsr      r1, ip, #0x1f            ; 0204F4AC ac1fa0e1
	and      lr, r0, #0xff            ; 0204F4B0 ffe000e2
	rsb      r0, r1, ip, lsl #28      ; 0204F4B4 0c0e61e0
	ldr      r3, [pc, #0x28]          ; 0204F4B8 28309fe5
	add      r0, r1, r0, ror #28      ; 0204F4BC 600e81e0
	strb     lr, [r3, r0]             ; 0204F4C0 00e0c3e7
	add      r0, ip, #1               ; 0204F4C4 01008ce2
	cmp      ip, #0x10                ; 0204F4C8 10005ce3
	lsrhs    r1, r0, #0x1f            ; 0204F4CC a01fa021
	rsbhs    r0, r1, r0, lsl #28      ; 0204F4D0 000e6120
	addhs    r0, r1, r0, ror #28      ; 0204F4D4 600e8120
	addhs    r0, r0, #0x10            ; 0204F4D8 10008022
	strb     r0, [r2]                 ; 0204F4DC 0000c2e5
	pop      {r4, pc}                 ; 0204F4E0 1080bde8
	.word    0x02164F74          ; 0204F4E4
	.word    0x02164F75          ; 0204F4E8


Sub_0204F4EC::
; General logic (not yet identified)
; arm at 0x0204F4EC, 0x138 bytes
; calls: Thunk_0204E678, Sub_020112CC, Timer_0204E8FC, Sub_02011D08, Sub_0200747C, Sub_0204F2F0, Thunk_02012448
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204F4EC 38402de9
	sub      sp, sp, #8               ; 0204F4F0 08d04de2
	bl       Thunk_0204E678           ; 0204F4F4 5ffcffeb
	mov      r5, r0                   ; 0204F4F8 0050a0e1
	add      r0, r5, #0x1000          ; 0204F4FC 010a85e2
	ldr      r1, [r0, #0x2c0]         ; 0204F500 c01290e5
	add      r0, r5, #0x3a0           ; 0204F504 3a0e85e2
	lsl      r1, r1, #0x10            ; 0204F508 0118a0e1
	add      r0, r0, #0x1000          ; 0204F50C 010a80e2
	lsr      r1, r1, #0x10            ; 0204F510 2118a0e1
	bl       Sub_020112CC             ; 0204F514 6c07ffeb
	cmp      r0, #6                   ; 0204F518 060050e3
	addls    pc, pc, r0, lsl #2       ; 0204F51C 00f18f90
	b        .loc_0204F560            ; 0204F520 0e0000ea
.loc_0204F524:
	b        .loc_0204F574            ; 0204F524 120000ea
.loc_0204F528:
	b        .loc_0204F560            ; 0204F528 0c0000ea
.loc_0204F52C:
	b        .loc_0204F560            ; 0204F52C 0b0000ea
.loc_0204F530:
	b        .loc_0204F540            ; 0204F530 020000ea
.loc_0204F534:
	b        .loc_0204F554            ; 0204F534 060000ea
.loc_0204F538:
	b        .loc_0204F560            ; 0204F538 080000ea
.loc_0204F53C:
	b        .loc_0204F560            ; 0204F53C 070000ea
.loc_0204F540:
	mov      r0, #0xb                 ; 0204F540 0b00a0e3
	bl       Timer_0204E8FC           ; 0204F544 ecfcffeb
	add      sp, sp, #8               ; 0204F548 08d08de2
	mov      r0, #7                   ; 0204F54C 0700a0e3
	pop      {r3, r4, r5, pc}         ; 0204F550 3880bde8
.loc_0204F554:
	add      sp, sp, #8               ; 0204F554 08d08de2
	mov      r0, #5                   ; 0204F558 0500a0e3
	pop      {r3, r4, r5, pc}         ; 0204F55C 3880bde8
.loc_0204F560:
	mov      r0, #0xb                 ; 0204F560 0b00a0e3
	bl       Timer_0204E8FC           ; 0204F564 e4fcffeb
	add      sp, sp, #8               ; 0204F568 08d08de2
	mov      r0, #7                   ; 0204F56C 0700a0e3
	pop      {r3, r4, r5, pc}         ; 0204F570 3880bde8
.loc_0204F574:
	; func pointer
	ldr      r0, [pc, #0xa0]          ; 0204F574 a0009fe5
	bl       Sub_02011D08             ; 0204F578 e209ffeb
	cmp      r0, #0                   ; 0204F57C 000050e3
	beq      .loc_0204F598            ; 0204F580 0400000a
	mov      r0, #0xb                 ; 0204F584 0b00a0e3
	bl       Timer_0204E8FC           ; 0204F588 dbfcffeb
	add      sp, sp, #8               ; 0204F58C 08d08de2
	mov      r0, #7                   ; 0204F590 0700a0e3
	pop      {r3, r4, r5, pc}         ; 0204F594 3880bde8
.loc_0204F598:
	add      r4, sp, #0               ; 0204F598 00408de2
	mov      r0, r4                   ; 0204F59C 0400a0e1
	bl       Sub_0200747C             ; 0204F5A0 b5dffeeb
	mov      r0, r4                   ; 0204F5A4 0400a0e1
	bl       Sub_0204F2F0             ; 0204F5A8 50ffffeb
	; func pointer
	ldr      r0, [pc, #0x6c]          ; 0204F5AC 6c009fe5
	bl       Thunk_02012448           ; 0204F5B0 a40bffeb
	cmp      r0, #2                   ; 0204F5B4 020050e3
	beq      .loc_0204F5D0            ; 0204F5B8 0400000a
	cmp      r0, #3                   ; 0204F5BC 030050e3
	beq      .loc_0204F5FC            ; 0204F5C0 0d00000a
	cmp      r0, #8                   ; 0204F5C4 080050e3
	beq      .loc_0204F5E8            ; 0204F5C8 0600000a
	b        .loc_0204F5FC            ; 0204F5CC 0a0000ea
.loc_0204F5D0:
	mov      r0, #2                   ; 0204F5D0 0200a0e3
	bl       Timer_0204E8FC           ; 0204F5D4 c8fcffeb
	add      r0, r5, #0x1200          ; 0204F5D8 120c85e2
	mov      r1, #1                   ; 0204F5DC 0110a0e3
	strh     r1, [r0, #0xda]          ; 0204F5E0 ba1dc0e1
	b        .loc_0204F610            ; 0204F5E4 090000ea
.loc_0204F5E8:
	mov      r0, #0xc                 ; 0204F5E8 0c00a0e3
	bl       Timer_0204E8FC           ; 0204F5EC c2fcffeb
	add      sp, sp, #8               ; 0204F5F0 08d08de2
	mov      r0, #1                   ; 0204F5F4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0204F5F8 3880bde8
.loc_0204F5FC:
	mov      r0, #0xb                 ; 0204F5FC 0b00a0e3
	bl       Timer_0204E8FC           ; 0204F600 bdfcffeb
	add      sp, sp, #8               ; 0204F604 08d08de2
	mov      r0, #7                   ; 0204F608 0700a0e3
	pop      {r3, r4, r5, pc}         ; 0204F60C 3880bde8
.loc_0204F610:
	mov      r0, #3                   ; 0204F610 0300a0e3
	add      sp, sp, #8               ; 0204F614 08d08de2
	pop      {r3, r4, r5, pc}         ; 0204F618 3880bde8
	; func pointer -> Timer_0204FB1C
	.word    0x0204FB1C          ; 0204F61C
	; func pointer -> Sub_0204FB90
	.word    0x0204FB90          ; 0204F620


Timer_0204F624::
; General logic (not yet identified)
; arm at 0x0204F624, 0x6C bytes, class: timer
; calls: Thunk_0204E678, Sub_0201254C, Timer_0204E8FC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204F624 10402de9
	bl       Thunk_0204E678           ; 0204F628 12fcffeb
	mov      r4, r0                   ; 0204F62C 0040a0e1
	; func pointer
	ldr      r0, [pc, #0x54]          ; 0204F630 54009fe5
	bl       Sub_0201254C             ; 0204F634 c40bffeb
	cmp      r0, #2                   ; 0204F638 020050e3
	beq      .loc_0204F654            ; 0204F63C 0400000a
	cmp      r0, #3                   ; 0204F640 030050e3
	beq      .loc_0204F674            ; 0204F644 0a00000a
	cmp      r0, #8                   ; 0204F648 080050e3
	beq      .loc_0204F66C            ; 0204F64C 0600000a
	b        .loc_0204F674            ; 0204F650 070000ea
.loc_0204F654:
	mov      r0, #4                   ; 0204F654 0400a0e3
	bl       Timer_0204E8FC           ; 0204F658 a7fcffeb
	add      r0, r4, #0x1200          ; 0204F65C 120c84e2
	mov      r1, #2                   ; 0204F660 0210a0e3
	strh     r1, [r0, #0xda]          ; 0204F664 ba1dc0e1
	b        .loc_0204F684            ; 0204F668 050000ea
.loc_0204F66C:
	mov      r0, #4                   ; 0204F66C 0400a0e3
	pop      {r4, pc}                 ; 0204F670 1080bde8
.loc_0204F674:
	mov      r0, #0xb                 ; 0204F674 0b00a0e3
	bl       Timer_0204E8FC           ; 0204F678 9ffcffeb
	mov      r0, #7                   ; 0204F67C 0700a0e3
	pop      {r4, pc}                 ; 0204F680 1080bde8
.loc_0204F684:
	mov      r0, #3                   ; 0204F684 0300a0e3
	pop      {r4, pc}                 ; 0204F688 1080bde8
	; func pointer -> Sub_0204FB90
	.word    0x0204FB90          ; 0204F68C


Sub_0204F690::
; General logic (not yet identified)
; arm at 0x0204F690, 0x108 bytes
; calls: Thunk_0204E678, Sub_02050920, DcacheInvalidateRange, Sub_02012874, Timer_0204E8FC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0204F690 f8402de9
	mov      r7, r0                   ; 0204F694 0070a0e1
	mov      r6, r1                   ; 0204F698 0160a0e1
	mov      r5, r2                   ; 0204F69C 0250a0e1
	bl       Thunk_0204E678           ; 0204F6A0 f4fbffeb
	mov      r4, r0                   ; 0204F6A4 0040a0e1
	add      r0, r4, #0x1000          ; 0204F6A8 010a84e2
	ldrb     r0, [r0, #0x2de]         ; 0204F6AC de02d0e5
	cmp      r0, #3                   ; 0204F6B0 030050e3
	beq      .loc_0204F704            ; 0204F6B4 1200000a
	cmp      r0, #5                   ; 0204F6B8 050050e3
	beq      .loc_0204F6CC            ; 0204F6BC 0200000a
	cmp      r0, #6                   ; 0204F6C0 060050e3
	beq      .loc_0204F6E4            ; 0204F6C4 0600000a
	b        .loc_0204F6FC            ; 0204F6C8 0b0000ea
.loc_0204F6CC:
	mov      r0, r7                   ; 0204F6CC 0700a0e1
	mov      r1, r6                   ; 0204F6D0 0610a0e1
	mov      r2, r5                   ; 0204F6D4 0520a0e1
	bl       Sub_02050920             ; 0204F6D8 900400eb
	mov      r0, #2                   ; 0204F6DC 0200a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0204F6E0 f880bde8
.loc_0204F6E4:
	mov      r0, r7                   ; 0204F6E4 0700a0e1
	mov      r1, r6                   ; 0204F6E8 0610a0e1
	mov      r2, r5                   ; 0204F6EC 0520a0e1
	bl       Sub_02050920             ; 0204F6F0 8a0400eb
	mov      r0, #0                   ; 0204F6F4 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0204F6F8 f880bde8
.loc_0204F6FC:
	mov      r0, #1                   ; 0204F6FC 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0204F700 f880bde8
.loc_0204F704:
	mov      r0, r7                   ; 0204F704 0700a0e1
	mov      r1, r6                   ; 0204F708 0610a0e1
	mov      r2, r5                   ; 0204F70C 0520a0e1
	bl       Sub_02050920             ; 0204F710 820400eb
	add      r1, r4, #0x2200          ; 0204F714 221c84e2
	add      r0, r4, #0x2000          ; 0204F718 020a84e2
	ldrh     r1, [r1, #0xa4]          ; 0204F71C b41ad1e1
	ldr      r0, [r0, #0x2a0]         ; 0204F720 a00290e5
	bl       DcacheInvalidateRange    ; 0204F724 7cdafeeb
	add      r2, r4, #0x2000          ; 0204F728 022a84e2
	ldr      r0, [r2, #0x2e4]         ; 0204F72C e40292e5
	add      r1, r4, #0x2a0           ; 0204F730 2a1e84e2
	add      r3, r0, #1               ; 0204F734 013080e2
	; func pointer
	ldr      r0, [pc, #0x54]          ; 0204F738 54009fe5
	add      r1, r1, #0x2000          ; 0204F73C 021a81e2
	str      r3, [r2, #0x2e4]         ; 0204F740 e43282e5
	bl       Sub_02012874             ; 0204F744 4a0cffeb
	cmp      r0, #2                   ; 0204F748 020050e3
	beq      .loc_0204F764            ; 0204F74C 0400000a
	cmp      r0, #3                   ; 0204F750 030050e3
	beq      .loc_0204F784            ; 0204F754 0a00000a
	cmp      r0, #8                   ; 0204F758 080050e3
	beq      .loc_0204F77C            ; 0204F75C 0600000a
	b        .loc_0204F784            ; 0204F760 070000ea
.loc_0204F764:
	mov      r0, #5                   ; 0204F764 0500a0e3
	bl       Timer_0204E8FC           ; 0204F768 63fcffeb
	add      r1, r4, #0x1200          ; 0204F76C 121c84e2
	mov      r0, #3                   ; 0204F770 0300a0e3
	strh     r0, [r1, #0xda]          ; 0204F774 ba0dc1e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0204F778 f880bde8
.loc_0204F77C:
	mov      r0, #4                   ; 0204F77C 0400a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0204F780 f880bde8
.loc_0204F784:
	mov      r0, #0xb                 ; 0204F784 0b00a0e3
	bl       Timer_0204E8FC           ; 0204F788 5bfcffeb
	mov      r0, #7                   ; 0204F78C 0700a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0204F790 f880bde8
	; func pointer -> Sub_0204FE2C
	.word    0x0204FE2C          ; 0204F794


Sub_0204F798::
; General logic (not yet identified)
; arm at 0x0204F798, 0xAC bytes
; calls: Thunk_0204E678, CacheMpu_02013F88, Timer_0204E8FC
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0204F798 18402de9
	sub      sp, sp, #4               ; 0204F79C 04d04de2
	bl       Thunk_0204E678           ; 0204F7A0 b4fbffeb
	mov      r4, r0                   ; 0204F7A4 0040a0e1
	add      r0, r4, #0x1000          ; 0204F7A8 010a84e2
	ldrb     r0, [r0, #0x2de]         ; 0204F7AC de02d0e5
	mov      r2, #0x50                ; 0204F7B0 5020a0e3
	cmp      r0, #3                   ; 0204F7B4 030050e3
	addeq    r0, r4, #0x1300          ; 0204F7B8 130c8402
	ldrheq   r1, [r0, #0xe]           ; 0204F7BC be10d001
	orreq    r1, r1, #3               ; 0204F7C0 03108103
	strheq   r1, [r0, #0x10]          ; 0204F7C4 b011c001
	ldr      r1, [pc, #0x6c]          ; 0204F7C8 6c109fe5
	; func pointer
	ldr      r0, [pc, #0x6c]          ; 0204F7CC 6c009fe5
	mov      r3, r1                   ; 0204F7D0 0130a0e1
	str      r1, [sp]                 ; 0204F7D4 00108de5
	bl       CacheMpu_02013F88        ; 0204F7D8 ea11ffeb
	cmp      r0, #2                   ; 0204F7DC 020050e3
	beq      .loc_0204F7F8            ; 0204F7E0 0400000a
	cmp      r0, #3                   ; 0204F7E4 030050e3
	beq      .loc_0204F81C            ; 0204F7E8 0b00000a
	cmp      r0, #8                   ; 0204F7EC 080050e3
	beq      .loc_0204F810            ; 0204F7F0 0600000a
	b        .loc_0204F81C            ; 0204F7F4 080000ea
.loc_0204F7F8:
	mov      r0, #8                   ; 0204F7F8 0800a0e3
	bl       Timer_0204E8FC           ; 0204F7FC 3efcffeb
	add      r0, r4, #0x1200          ; 0204F800 120c84e2
	mov      r1, #5                   ; 0204F804 0510a0e3
	strh     r1, [r0, #0xda]          ; 0204F808 ba1dc0e1
	b        .loc_0204F830            ; 0204F80C 070000ea
.loc_0204F810:
	add      sp, sp, #4               ; 0204F810 04d08de2
	mov      r0, #4                   ; 0204F814 0400a0e3
	pop      {r3, r4, pc}             ; 0204F818 1880bde8
.loc_0204F81C:
	mov      r0, #0xb                 ; 0204F81C 0b00a0e3
	bl       Timer_0204E8FC           ; 0204F820 35fcffeb
	add      sp, sp, #4               ; 0204F824 04d08de2
	mov      r0, #7                   ; 0204F828 0700a0e3
	pop      {r3, r4, pc}             ; 0204F82C 1880bde8
.loc_0204F830:
	mov      r0, #3                   ; 0204F830 0300a0e3
	add      sp, sp, #4               ; 0204F834 04d08de2
	pop      {r3, r4, pc}             ; 0204F838 1880bde8
	.word    0x0000FFFF          ; 0204F83C
	; func pointer -> Sub_0204FB90
	.word    0x0204FB90          ; 0204F840


Timer_0204F844::
; General logic (not yet identified)
; arm at 0x0204F844, 0x6C bytes, class: timer
; calls: Thunk_0204E678, Sub_02013178, Timer_0204E8FC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0204F844 10402de9
	bl       Thunk_0204E678           ; 0204F848 8afbffeb
	mov      r4, r0                   ; 0204F84C 0040a0e1
	; func pointer
	ldr      r0, [pc, #0x54]          ; 0204F850 54009fe5
	bl       Sub_02013178             ; 0204F854 470effeb
	cmp      r0, #2                   ; 0204F858 020050e3
	beq      .loc_0204F874            ; 0204F85C 0400000a
	cmp      r0, #3                   ; 0204F860 030050e3
	beq      .loc_0204F894            ; 0204F864 0a00000a
	cmp      r0, #8                   ; 0204F868 080050e3
	beq      .loc_0204F88C            ; 0204F86C 0600000a
	b        .loc_0204F894            ; 0204F870 070000ea
.loc_0204F874:
	mov      r0, #0xa                 ; 0204F874 0a00a0e3
	bl       Timer_0204E8FC           ; 0204F878 1ffcffeb
	add      r0, r4, #0x1200          ; 0204F87C 120c84e2
	mov      r1, #6                   ; 0204F880 0610a0e3
	strh     r1, [r0, #0xda]          ; 0204F884 ba1dc0e1
	b        .loc_0204F8A4            ; 0204F888 050000ea
.loc_0204F88C:
	mov      r0, #4                   ; 0204F88C 0400a0e3
	pop      {r4, pc}                 ; 0204F890 1080bde8
.loc_0204F894:
	mov      r0, #0xb                 ; 0204F894 0b00a0e3
	bl       Timer_0204E8FC           ; 0204F898 17fcffeb
	mov      r0, #7                   ; 0204F89C 0700a0e3
	pop      {r4, pc}                 ; 0204F8A0 1080bde8
.loc_0204F8A4:
	mov      r0, #3                   ; 0204F8A4 0300a0e3
	pop      {r4, pc}                 ; 0204F8A8 1080bde8
	; func pointer -> Sub_02050518
	.word    0x02050518          ; 0204F8AC


Sub_0204F8B0::
; General logic (not yet identified)
; arm at 0x0204F8B0, 0xE8 bytes
; calls: Thunk_0204E678, Sub_02011C30, DcacheInvalidateRange, Sub_02011520, Timer_0204E8FC, Sub_020124C4, Sub_0201254C, CacheMpu_0201260C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204F8B0 38402de9
	bl       Thunk_0204E678           ; 0204F8B4 6ffbffeb
	mov      r5, r0                   ; 0204F8B8 0050a0e1
	bl       Sub_02011C30             ; 0204F8BC db08ffeb
	mov      r4, r0                   ; 0204F8C0 0040a0e1
	mov      r1, #2                   ; 0204F8C4 0210a0e3
	bl       DcacheInvalidateRange    ; 0204F8C8 13dafeeb
	ldrh     r0, [r4]                 ; 0204F8CC b000d4e1
	cmp      r0, #0                   ; 0204F8D0 000050e3
	beq      .loc_0204F8EC            ; 0204F8D4 0400000a
	cmp      r0, #1                   ; 0204F8D8 010050e3
	beq      .loc_0204F910            ; 0204F8DC 0b00000a
	cmp      r0, #2                   ; 0204F8E0 020050e3
	beq      .loc_0204F91C            ; 0204F8E4 0c00000a
	b        .loc_0204F928            ; 0204F8E8 0e0000ea
.loc_0204F8EC:
	bl       Sub_02011520             ; 0204F8EC 0b07ffeb
	cmp      r0, #0                   ; 0204F8F0 000050e3
	bne      .loc_0204F93C            ; 0204F8F4 1000001a
	mov      r0, #1                   ; 0204F8F8 0100a0e3
	bl       Timer_0204E8FC           ; 0204F8FC fefbffeb
	add      r1, r5, #0x1200          ; 0204F900 121c85e2
	mov      r0, #0                   ; 0204F904 0000a0e3
	strh     r0, [r1, #0xda]          ; 0204F908 ba0dc1e1
	pop      {r3, r4, r5, pc}         ; 0204F90C 3880bde8
.loc_0204F910:
	; func pointer
	ldr      r0, [pc, #0x78]          ; 0204F910 78009fe5
	bl       Sub_020124C4             ; 0204F914 ea0affeb
	b        .loc_0204F93C            ; 0204F918 070000ea
.loc_0204F91C:
	; func pointer
	ldr      r0, [pc, #0x6c]          ; 0204F91C 6c009fe5
	bl       Sub_0201254C             ; 0204F920 090bffeb
	b        .loc_0204F93C            ; 0204F924 040000ea
.loc_0204F928:
	; func pointer
	ldr      r0, [pc, #0x64]          ; 0204F928 64009fe5
	add      r1, r5, #0x1000          ; 0204F92C 011a85e2
	mov      r2, #1                   ; 0204F930 0120a0e3
	strb     r2, [r1, #0x2dd]         ; 0204F934 dd22c1e5
	bl       CacheMpu_0201260C        ; 0204F938 330bffeb
.loc_0204F93C:
	cmp      r0, #2                   ; 0204F93C 020050e3
	beq      .loc_0204F958            ; 0204F940 0400000a
	cmp      r0, #3                   ; 0204F944 030050e3
	beq      .loc_0204F978            ; 0204F948 0a00000a
	cmp      r0, #8                   ; 0204F94C 080050e3
	beq      .loc_0204F970            ; 0204F950 0600000a
	b        .loc_0204F978            ; 0204F954 070000ea
.loc_0204F958:
	mov      r0, #0xd                 ; 0204F958 0d00a0e3
	bl       Timer_0204E8FC           ; 0204F95C e6fbffeb
	add      r0, r5, #0x1200          ; 0204F960 120c85e2
	mov      r1, #9                   ; 0204F964 0910a0e3
	strh     r1, [r0, #0xda]          ; 0204F968 ba1dc0e1
	b        .loc_0204F988            ; 0204F96C 050000ea
.loc_0204F970:
	mov      r0, #4                   ; 0204F970 0400a0e3
	pop      {r3, r4, r5, pc}         ; 0204F974 3880bde8
.loc_0204F978:
	mov      r0, #0xb                 ; 0204F978 0b00a0e3
	bl       Timer_0204E8FC           ; 0204F97C defbffeb
	mov      r0, #7                   ; 0204F980 0700a0e3
	pop      {r3, r4, r5, pc}         ; 0204F984 3880bde8
.loc_0204F988:
	mov      r0, #3                   ; 0204F988 0300a0e3
	pop      {r3, r4, r5, pc}         ; 0204F98C 3880bde8
	; func pointer -> Sub_0204FB90
	.word    0x0204FB90          ; 0204F990
	; func pointer -> Sub_0205062C
	.word    0x0205062C          ; 0204F994


Sub_0204F998::
; General logic (not yet identified)
; arm at 0x0204F998, 0xB8 bytes
; calls: Thunk_0204F0D4, Sub_020130A8, Sub_020056AC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0204F998 f0412de9
	mov      r5, r3                   ; 0204F99C 0350a0e1
	mov      r8, r0                   ; 0204F9A0 0080a0e1
	mov      r7, r1                   ; 0204F9A4 0170a0e1
	mov      r6, r2                   ; 0204F9A8 0260a0e1
	bl       Thunk_0204F0D4           ; 0204F9AC c8fdffeb
	mov      r4, r0                   ; 0204F9B0 0040a0e1
	cmp      r5, #0                   ; 0204F9B4 000055e3
	bne      .loc_0204F9D0            ; 0204F9B8 0400001a
	; func pointer
	ldr      r0, [pc, #0x84]          ; 0204F9BC 84009fe5
	mov      r1, r8                   ; 0204F9C0 0810a0e1
	mov      r2, r7                   ; 0204F9C4 0720a0e1
	mov      r3, r6                   ; 0204F9C8 0630a0e1
	b        .loc_0204F9E4            ; 0204F9CC 040000ea
.loc_0204F9D0:
	; func pointer
	ldr      r0, [pc, #0x74]          ; 0204F9D0 74009fe5
	mov      r1, r8                   ; 0204F9D4 0810a0e1
	mov      r2, r7                   ; 0204F9D8 0720a0e1
	mov      r3, r6                   ; 0204F9DC 0630a0e1
	str      r5, [r4, #0x2c]          ; 0204F9E0 2c5084e5
.loc_0204F9E4:
	bl       Sub_020130A8             ; 0204F9E4 af0dffeb
	cmp      r0, #8                   ; 0204F9E8 080050e3
	addls    pc, pc, r0, lsl #2       ; 0204F9EC 00f18f90
	b        .loc_0204FA18            ; 0204F9F0 080000ea
.loc_0204F9F4:
	b        .loc_0204FA18            ; 0204F9F4 070000ea
.loc_0204F9F8:
	b        .loc_0204FA18            ; 0204F9F8 060000ea
.loc_0204F9FC:
	b        .loc_0204FA20            ; 0204F9FC 070000ea
.loc_0204FA00:
	b        .loc_0204FA18            ; 0204FA00 040000ea
.loc_0204FA04:
	b        .loc_0204FA18            ; 0204FA04 030000ea
.loc_0204FA08:
	b        .loc_0204FA18            ; 0204FA08 020000ea
.loc_0204FA0C:
	b        .loc_0204FA18            ; 0204FA0C 010000ea
.loc_0204FA10:
	b        .loc_0204FA18            ; 0204FA10 000000ea
.loc_0204FA14:
	b        .loc_0204FA18            ; 0204FA14 ffffffea
.loc_0204FA18:
	mvn      r0, #4                   ; 0204FA18 0400e0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0204FA1C f081bde8
.loc_0204FA20:
	cmp      r5, #0                   ; 0204FA20 000055e3
	bne      .loc_0204FA40            ; 0204FA24 0500001a
	add      r0, r4, #4               ; 0204FA28 040084e2
	bl       Sub_020056AC             ; 0204FA2C 1ed7feeb
	ldrh     r0, [r4, #0x24]          ; 0204FA30 b402d4e1
	cmp      r0, #0                   ; 0204FA34 000050e3
	mvnne    r0, #4                   ; 0204FA38 0400e013
	popne    {r4, r5, r6, r7, r8, pc} ; 0204FA3C f081bd18
.loc_0204FA40:
	mov      r0, r6                   ; 0204FA40 0600a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0204FA44 f081bde8
	; func pointer -> Timer_02050A4C
	.word    0x02050A4C          ; 0204FA48
	; func pointer -> Timer_02050A8C
	.word    0x02050A8C          ; 0204FA4C


Sub_0204FA50::
; Contains a loop
; arm at 0x0204FA50, 0x78 bytes
; calls: CacheMpu_020120A0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0204FA50 08402de9
	bl       CacheMpu_020120A0        ; 0204FA54 9109ffeb
	cmp      r0, #0                   ; 0204FA58 000050e3
	mov      r3, #0x8000              ; 0204FA5C 0239a0e3
	mov      r2, #1                   ; 0204FA60 0120a0e3
	moveq    r0, #0                   ; 0204FA64 0000a003
	popeq    {r3, pc}                 ; 0204FA68 0880bd08
	tst      r0, #0x8000              ; 0204FA6C 020910e3
	bne      .loc_0204FA8C            ; 0204FA70 0500001a
.loc_0204FA74:
	asr      r1, r3, #1               ; 0204FA74 c310a0e1
	orr      r1, r1, #0x8000          ; 0204FA78 021981e3
	lsl      r1, r1, #0x10            ; 0204FA7C 0118a0e1
	lsr      r3, r1, #0x10            ; 0204FA80 2138a0e1
	tst      r3, r0                   ; 0204FA84 000013e1
	beq      .loc_0204FA74            ; 0204FA88 f9ffff0a
.loc_0204FA8C:
	tst      r0, #1                   ; 0204FA8C 010010e3
	bne      .loc_0204FAAC            ; 0204FA90 0500001a
.loc_0204FA94:
	lsl      r1, r2, #1               ; 0204FA94 8210a0e1
	orr      r1, r1, #1               ; 0204FA98 011081e3
	lsl      r1, r1, #0x10            ; 0204FA9C 0118a0e1
	lsr      r2, r1, #0x10            ; 0204FAA0 2128a0e1
	tst      r2, r0                   ; 0204FAA4 000012e1
	beq      .loc_0204FA94            ; 0204FAA8 f9ffff0a
.loc_0204FAAC:
	lsl      r0, r3, #0x11            ; 0204FAAC 8308a0e1
	lsr      r1, r2, #1               ; 0204FAB0 a210a0e1
	orr      r0, r1, r0, lsr #16      ; 0204FAB4 200881e1
	mvn      r0, r0                   ; 0204FAB8 0000e0e1
	lsl      r0, r0, #0x10            ; 0204FABC 0008a0e1
	lsr      r0, r0, #0x10            ; 0204FAC0 2008a0e1
	pop      {r3, pc}                 ; 0204FAC4 0880bde8


Sub_0204FAC8::
; General logic (not yet identified)
; arm at 0x0204FAC8, 0x54 bytes
; calls: Thunk_0204E678, CacheMpu_0201260C, Timer_0204E8FC, Sub_0204E864
; called from 8 known site(s)
	.arm
	push     {r3, lr}                 ; 0204FAC8 08402de9
	bl       Thunk_0204E678           ; 0204FACC e9faffeb
	add      r1, r0, #0x1000          ; 0204FAD0 011a80e2
	ldrb     r0, [r1, #0x2dd]         ; 0204FAD4 dd02d1e5
	cmp      r0, #0                   ; 0204FAD8 000050e3
	popne    {r3, pc}                 ; 0204FADC 0880bd18
	mov      r2, #1                   ; 0204FAE0 0120a0e3
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 0204FAE4 2c009fe5
	strb     r2, [r1, #0x2dd]         ; 0204FAE8 dd22c1e5
	bl       CacheMpu_0201260C        ; 0204FAEC c60affeb
	cmp      r0, #2                   ; 0204FAF0 020050e3
	popeq    {r3, pc}                 ; 0204FAF4 0880bd08
	mov      r0, #0xb                 ; 0204FAF8 0b00a0e3
	bl       Timer_0204E8FC           ; 0204FAFC 7efbffeb
	mov      r0, #7                   ; 0204FB00 0700a0e3
	mov      r1, #0                   ; 0204FB04 0010a0e3
	mov      r2, r1                   ; 0204FB08 0120a0e1
	add      r3, r0, #0x248           ; 0204FB0C 923f80e2
	bl       Sub_0204E864             ; 0204FB10 53fbffeb
	pop      {r3, pc}                 ; 0204FB14 0880bde8
	; func pointer -> Sub_0205062C
	.word    0x0205062C          ; 0204FB18


Timer_0204FB1C::
; General logic (not yet identified)
; arm at 0x0204FB1C, 0x74 bytes, class: timer
; calls: Thunk_0204E678, Timer_0204E8FC, Sub_0204FAC8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0204FB1C 10402de9
	mov      r4, r0                   ; 0204FB20 0040a0e1
	bl       Thunk_0204E678           ; 0204FB24 d3faffeb
	ldrh     r1, [r4, #2]             ; 0204FB28 b210d4e1
	cmp      r1, #8                   ; 0204FB2C 080051e3
	ldrheq   r1, [r4, #4]             ; 0204FB30 b410d401
	cmpeq    r1, #0x16                ; 0204FB34 16005103
	ldrheq   r1, [r4, #6]             ; 0204FB38 b610d401
	cmpeq    r1, #0x25                ; 0204FB3C 25005103
	popne    {r4, pc}                 ; 0204FB40 1080bd18
	add      r0, r0, #0x1000          ; 0204FB44 010a80e2
	ldrb     r0, [r0, #0x2de]         ; 0204FB48 de02d0e5
	sub      r0, r0, #8               ; 0204FB4C 080040e2
	cmp      r0, #4                   ; 0204FB50 040050e3
	addls    pc, pc, r0, lsl #2       ; 0204FB54 00f18f90
	pop      {r4, pc}                 ; 0204FB58 1080bde8
.loc_0204FB5C:
	b        .loc_0204FB70            ; 0204FB5C 030000ea
.loc_0204FB60:
	b        .loc_0204FB7C            ; 0204FB60 050000ea
.loc_0204FB64:
	b        .loc_0204FB84            ; 0204FB64 060000ea
.loc_0204FB68:
	pop      {r4, pc}                 ; 0204FB68 1080bde8
.loc_0204FB6C:
	b        .loc_0204FB7C            ; 0204FB6C 020000ea
.loc_0204FB70:
	mov      r0, #0xc                 ; 0204FB70 0c00a0e3
	bl       Timer_0204E8FC           ; 0204FB74 60fbffeb
	pop      {r4, pc}                 ; 0204FB78 1080bde8
.loc_0204FB7C:
	bl       Sub_0204FAC8             ; 0204FB7C d1ffffeb
	pop      {r4, pc}                 ; 0204FB80 1080bde8
.loc_0204FB84:
	mov      r0, #0xc                 ; 0204FB84 0c00a0e3
	bl       Timer_0204E8FC           ; 0204FB88 5bfbffeb
	pop      {r4, pc}                 ; 0204FB8C 1080bde8


Sub_0204FB90::
; General logic (not yet identified)
; arm at 0x0204FB90, 0x29C bytes
; calls: Thunk_0204E678, Sub_02012508, Sub_02011520, Timer_0204E8FC, Sub_0204E864, Sub_020124C4, CacheMpu_02013F34, CacheMpu_02013DDC ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0204FB90 78402de9
	sub      sp, sp, #4               ; 0204FB94 04d04de2
	mov      r6, r0                   ; 0204FB98 0060a0e1
	mov      r5, #0x14                ; 0204FB9C 1450a0e3
	bl       Thunk_0204E678           ; 0204FBA0 b4faffeb
	ldrh     r1, [r6, #2]             ; 0204FBA4 b210d6e1
	mov      r4, r0                   ; 0204FBA8 0040a0e1
	cmp      r1, #4                   ; 0204FBAC 040051e3
	addls    pc, pc, r1, lsl #2       ; 0204FBB0 01f18f90
	b        .loc_0204FDEC            ; 0204FBB4 8c0000ea
.loc_0204FBB8:
	b        .loc_0204FBCC            ; 0204FBB8 030000ea
.loc_0204FBBC:
	b        .loc_0204FDB4            ; 0204FBBC 7c0000ea
.loc_0204FBC0:
	b        .loc_0204FDEC            ; 0204FBC0 890000ea
.loc_0204FBC4:
	b        .loc_0204FDEC            ; 0204FBC4 880000ea
.loc_0204FBC8:
	b        .loc_0204FDEC            ; 0204FBC8 870000ea
.loc_0204FBCC:
	ldrh     r0, [r6]                 ; 0204FBCC b000d6e1
	cmp      r0, #0x19                ; 0204FBD0 190050e3
	bgt      .loc_0204FC04            ; 0204FBD4 0a0000ca
	bge      .loc_0204FCC0            ; 0204FBD8 380000aa
	cmp      r0, #6                   ; 0204FBDC 060050e3
	addls    pc, pc, r0, lsl #2       ; 0204FBE0 00f18f90
	b        .loc_0204FD28            ; 0204FBE4 4f0000ea
.loc_0204FBE8:
	b        .loc_0204FD28            ; 0204FBE8 4e0000ea
.loc_0204FBEC:
	b        .loc_0204FD28            ; 0204FBEC 4d0000ea
.loc_0204FBF0:
	b        .loc_0204FD28            ; 0204FBF0 4c0000ea
.loc_0204FBF4:
	b        .loc_0204FC20            ; 0204FBF4 090000ea
.loc_0204FBF8:
	b        .loc_0204FC2C            ; 0204FBF8 0b0000ea
.loc_0204FBFC:
	b        .loc_0204FC80            ; 0204FBFC 1f0000ea
.loc_0204FC00:
	b        .loc_0204FCA4            ; 0204FC00 270000ea
.loc_0204FC04:
	cmp      r0, #0x1d                ; 0204FC04 1d0050e3
	bgt      .loc_0204FC14            ; 0204FC08 010000ca
	beq      .loc_0204FCB0            ; 0204FC0C 2700000a
	b        .loc_0204FD28            ; 0204FC10 440000ea
.loc_0204FC14:
	cmp      r0, #0x27                ; 0204FC14 270050e3
	beq      .loc_0204FCDC            ; 0204FC18 2f00000a
	b        .loc_0204FD28            ; 0204FC1C 410000ea
.loc_0204FC20:
	; func pointer
	ldr      r0, [pc, #0x1fc]         ; 0204FC20 fc019fe5
	bl       Sub_02012508             ; 0204FC24 370affeb
	b        .loc_0204FD24            ; 0204FC28 3d0000ea
.loc_0204FC2C:
	bl       Sub_02011520             ; 0204FC2C 3b06ffeb
	cmp      r0, #0                   ; 0204FC30 000050e3
	bne      .loc_0204FC5C            ; 0204FC34 0800001a
	mov      r0, #1                   ; 0204FC38 0100a0e3
	bl       Timer_0204E8FC           ; 0204FC3C 2efbffeb
	mov      r0, #0                   ; 0204FC40 0000a0e3
	mov      r1, r0                   ; 0204FC44 0010a0e1
	mov      r2, r0                   ; 0204FC48 0020a0e1
	mov      r3, #0x2a4               ; 0204FC4C a93fa0e3
	bl       Sub_0204E864             ; 0204FC50 03fbffeb
	add      sp, sp, #4               ; 0204FC54 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204FC58 7880bde8
.loc_0204FC5C:
	mov      r0, #0xb                 ; 0204FC5C 0b00a0e3
	bl       Timer_0204E8FC           ; 0204FC60 25fbffeb
	mov      r0, #7                   ; 0204FC64 0700a0e3
	mov      r1, #0                   ; 0204FC68 0010a0e3
	mov      r2, r1                   ; 0204FC6C 0120a0e1
	rsb      r3, r0, #0x2b4           ; 0204FC70 ad3f60e2
	bl       Sub_0204E864             ; 0204FC74 fafaffeb
	add      sp, sp, #4               ; 0204FC78 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204FC7C 7880bde8
.loc_0204FC80:
	mov      r0, #3                   ; 0204FC80 0300a0e3
	bl       Timer_0204E8FC           ; 0204FC84 1cfbffeb
	mov      r0, #0                   ; 0204FC88 0000a0e3
	mov      r1, r0                   ; 0204FC8C 0010a0e1
	mov      r2, r0                   ; 0204FC90 0020a0e1
	mov      r3, #0x2b4               ; 0204FC94 ad3fa0e3
	bl       Sub_0204E864             ; 0204FC98 f1faffeb
	add      sp, sp, #4               ; 0204FC9C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204FCA0 7880bde8
.loc_0204FCA4:
	; func pointer
	ldr      r0, [pc, #0x178]         ; 0204FCA4 78019fe5
	bl       Sub_020124C4             ; 0204FCA8 050affeb
	b        .loc_0204FD24            ; 0204FCAC 1c0000ea
.loc_0204FCB0:
	; func pointer
	ldr      r0, [pc, #0x16c]         ; 0204FCB0 6c019fe5
	mov      r1, #0                   ; 0204FCB4 0010a0e3
	bl       CacheMpu_02013F34        ; 0204FCB8 9d10ffeb
	b        .loc_0204FD24            ; 0204FCBC 180000ea
.loc_0204FCC0:
	add      r0, r4, #0x1000          ; 0204FCC0 010a84e2
	ldrb     r1, [r0, #0x290]         ; 0204FCC4 9012d0e5
	ldrb     r2, [r0, #0x291]         ; 0204FCC8 9122d0e5
	; func pointer
	ldr      r0, [pc, #0x150]         ; 0204FCCC 50019fe5
	add      r3, r4, #0x1240          ; 0204FCD0 493d84e2
	bl       CacheMpu_02013DDC        ; 0204FCD4 4010ffeb
	b        .loc_0204FD24            ; 0204FCD8 110000ea
.loc_0204FCDC:
	add      r0, r4, #0x1000          ; 0204FCDC 010a84e2
	ldr      r1, [r0, #0x2d4]         ; 0204FCE0 d41290e5
	mov      r2, #1                   ; 0204FCE4 0120a0e3
	and      r0, r1, #0xc0000         ; 0204FCE8 030701e2
	cmp      r0, #0xc0000             ; 0204FCEC 030750e3
	and      r0, r1, #0x30000         ; 0204FCF0 030801e2
	movne    r2, #0                   ; 0204FCF4 0020a013
	cmp      r0, #0x30000             ; 0204FCF8 030850e3
	lsl      r0, r2, #0x10            ; 0204FCFC 0208a0e1
	lsr      ip, r0, #0x10            ; 0204FD00 20c8a0e1
	mov      r3, #1                   ; 0204FD04 0130a0e3
	add      r1, r4, #0x2e0           ; 0204FD08 2e1e84e2
	; func pointer
	ldr      r0, [pc, #0x114]         ; 0204FD0C 14019fe5
	moveq    r3, #0                   ; 0204FD10 0030a003
	add      r1, r1, #0x1000          ; 0204FD14 011a81e2
	mov      r2, #0                   ; 0204FD18 0020a0e3
	str      ip, [sp]                 ; 0204FD1C 00c08de5
	bl       Sub_02012A08             ; 0204FD20 380bffeb
.loc_0204FD24:
	mov      r5, r0                   ; 0204FD24 0050a0e1
.loc_0204FD28:
	cmp      r5, #2                   ; 0204FD28 020055e3
	addeq    sp, sp, #4               ; 0204FD2C 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0204FD30 7880bd08
	cmp      r5, #3                   ; 0204FD34 030055e3
	beq      .loc_0204FD7C            ; 0204FD38 0f00000a
	cmp      r5, #8                   ; 0204FD3C 080055e3
	bne      .loc_0204FD7C            ; 0204FD40 0d00001a
	mov      r0, #0xc                 ; 0204FD44 0c00a0e3
	bl       Timer_0204E8FC           ; 0204FD48 ebfaffeb
	add      r0, r4, #0x1200          ; 0204FD4C 120c84e2
	ldrsh    r0, [r0, #0xda]          ; 0204FD50 fa0dd0e1
	mov      r2, #0                   ; 0204FD54 0020a0e3
	mov      r3, #0x2f0               ; 0204FD58 2f3ea0e3
	cmp      r0, #5                   ; 0204FD5C 050050e3
	addeq    r0, r4, #0x2e0           ; 0204FD60 2e0e8402
	addeq    r1, r0, #0x1000          ; 0204FD64 011a8002
	movne    r1, #0                   ; 0204FD68 0010a013
	mov      r0, #1                   ; 0204FD6C 0100a0e3
	bl       Sub_0204E864             ; 0204FD70 bbfaffeb
	add      sp, sp, #4               ; 0204FD74 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204FD78 7880bde8
.loc_0204FD7C:
	mov      r0, #0xb                 ; 0204FD7C 0b00a0e3
	bl       Timer_0204E8FC           ; 0204FD80 ddfaffeb
	add      r0, r4, #0x1200          ; 0204FD84 120c84e2
	ldrsh    r0, [r0, #0xda]          ; 0204FD88 fa0dd0e1
	mov      r2, #0                   ; 0204FD8C 0020a0e3
	cmp      r0, #5                   ; 0204FD90 050050e3
	addeq    r0, r4, #0x2e0           ; 0204FD94 2e0e8402
	addeq    r1, r0, #0x1000          ; 0204FD98 011a8002
	mov      r0, #7                   ; 0204FD9C 0700a0e3
	movne    r1, #0                   ; 0204FDA0 0010a013
	rsb      r3, r0, #0x300           ; 0204FDA4 033c60e2
	bl       Sub_0204E864             ; 0204FDA8 adfaffeb
	add      sp, sp, #4               ; 0204FDAC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204FDB0 7880bde8
.loc_0204FDB4:
	mov      r0, #0xc                 ; 0204FDB4 0c00a0e3
	bl       Timer_0204E8FC           ; 0204FDB8 cffaffeb
	add      r0, r4, #0x1200          ; 0204FDBC 120c84e2
	ldrsh    r0, [r0, #0xda]          ; 0204FDC0 fa0dd0e1
	mov      r2, #0                   ; 0204FDC4 0020a0e3
	cmp      r0, #5                   ; 0204FDC8 050050e3
	addeq    r0, r4, #0x2e0           ; 0204FDCC 2e0e8402
	addeq    r1, r0, #0x1000          ; 0204FDD0 011a8002
	mov      r0, #1                   ; 0204FDD4 0100a0e3
	movne    r1, #0                   ; 0204FDD8 0010a013
	rsb      r3, r0, #0x320           ; 0204FDDC 323e60e2
	bl       Sub_0204E864             ; 0204FDE0 9ffaffeb
	add      sp, sp, #4               ; 0204FDE4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204FDE8 7880bde8
.loc_0204FDEC:
	mov      r0, #0xb                 ; 0204FDEC 0b00a0e3
	bl       Timer_0204E8FC           ; 0204FDF0 c1faffeb
	add      r0, r4, #0x1200          ; 0204FDF4 120c84e2
	ldrsh    r0, [r0, #0xda]          ; 0204FDF8 fa0dd0e1
	mov      r2, #0                   ; 0204FDFC 0020a0e3
	cmp      r0, #5                   ; 0204FE00 050050e3
	addeq    r0, r4, #0x2e0           ; 0204FE04 2e0e8402
	addeq    r1, r0, #0x1000          ; 0204FE08 011a8002
	mov      r0, #7                   ; 0204FE0C 0700a0e3
	movne    r1, #0                   ; 0204FE10 0010a013
	rsb      r3, r0, #0x330           ; 0204FE14 333e60e2
	bl       Sub_0204E864             ; 0204FE18 91faffeb
	add      sp, sp, #4               ; 0204FE1C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0204FE20 7880bde8
	; func pointer -> Sub_0204FB90
	.word    0x0204FB90          ; 0204FE24
	; func pointer -> Sub_02050128
	.word    0x02050128          ; 0204FE28


Sub_0204FE2C::
; Contains a loop
; arm at 0x0204FE2C, 0x288 bytes
; calls: Thunk_0204E678, Timer_0204E8FC, Sub_0204E864, DcacheInvalidateRange, Sub_0204EBA4, Sub_0204E8A8, Sub_0201981C, DivmodU32 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0204FE2C f8432de9
	mov      r4, r0                   ; 0204FE30 0040a0e1
	mov      r5, #0                   ; 0204FE34 0050a0e3
	mov      r6, #0x14                ; 0204FE38 1460a0e3
	bl       Thunk_0204E678           ; 0204FE3C 0dfaffeb
	ldrh     r1, [r4, #2]             ; 0204FE40 b210d4e1
	mov      r8, r0                   ; 0204FE44 0080a0e1
	cmp      r1, #4                   ; 0204FE48 040051e3
	addls    pc, pc, r1, lsl #2       ; 0204FE4C 01f18f90
	b        .loc_0205007C            ; 0204FE50 890000ea
.loc_0204FE54:
	b        .loc_0204FE68            ; 0204FE54 030000ea
.loc_0204FE58:
	b        .loc_02050074            ; 0204FE58 850000ea
.loc_0204FE5C:
	b        .loc_0205007C            ; 0204FE5C 860000ea
.loc_0204FE60:
	b        .loc_0205007C            ; 0204FE60 850000ea
.loc_0204FE64:
	b        .loc_0205007C            ; 0204FE64 840000ea
.loc_0204FE68:
	add      r0, r8, #0x1000          ; 0204FE68 010a88e2
	ldrb     r0, [r0, #0x2de]         ; 0204FE6C de02d0e5
	cmp      r0, #5                   ; 0204FE70 050050e3
	bne      .loc_0204FE98            ; 0204FE74 0700001a
	mov      r7, #6                   ; 0204FE78 0670a0e3
	mov      r0, r7                   ; 0204FE7C 0700a0e1
	bl       Timer_0204E8FC           ; 0204FE80 9dfaffeb
	mov      r0, r5                   ; 0204FE84 0500a0e1
	mov      r1, r0                   ; 0204FE88 0010a0e1
	mov      r2, r0                   ; 0204FE8C 0020a0e1
	add      r3, r7, #0x340           ; 0204FE90 0d3d87e2
	bl       Sub_0204E864             ; 0204FE94 72faffeb
.loc_0204FE98:
	add      r0, r8, #0x1000          ; 0204FE98 010a88e2
	ldrb     r0, [r0, #0x2de]         ; 0204FE9C de02d0e5
	cmp      r0, #6                   ; 0204FEA0 060050e3
	beq      .loc_0204FEBC            ; 0204FEA4 0400000a
	cmp      r0, #7                   ; 0204FEA8 070050e3
	beq      .loc_02050008            ; 0204FEAC 5500000a
	cmp      r0, #0xd                 ; 0204FEB0 0d0050e3
	beq      .loc_02050014            ; 0204FEB4 5600000a
	b        .loc_0205001C            ; 0204FEB8 570000ea
.loc_0204FEBC:
	add      r0, r8, #0x1200          ; 0204FEBC 120c88e2
	mov      r1, #7                   ; 0204FEC0 0710a0e3
	strh     r1, [r0, #0xda]          ; 0204FEC4 ba1dc0e1
	ldrh     r0, [r4, #8]             ; 0204FEC8 b800d4e1
	cmp      r0, #5                   ; 0204FECC 050050e3
	bne      .loc_0204FF38            ; 0204FED0 1800001a
	add      r1, r8, #0x2200          ; 0204FED4 221c88e2
	add      r0, r8, #0x2000          ; 0204FED8 020a88e2
	ldrh     r1, [r1, #0xa4]          ; 0204FEDC b41ad1e1
	ldr      r0, [r0, #0x2a0]         ; 0204FEE0 a00290e5
	bl       DcacheInvalidateRange    ; 0204FEE4 8cd8feeb
	mov      sb, #0                   ; 0204FEE8 0090a0e3
	mov      r7, #0x35c               ; 0204FEEC d77fa0e3
	mov      r6, #7                   ; 0204FEF0 0760a0e3
	b        .loc_0204FF2C            ; 0204FEF4 0c0000ea
.loc_0204FEF8:
	add      r0, r4, sb, lsl #1       ; 0204FEF8 890084e0
	add      r2, r4, sb, lsl #2       ; 0204FEFC 092184e0
	ldrh     r1, [r0, #0x50]          ; 0204FF00 b015d0e1
	ldr      r0, [r2, #0x10]          ; 0204FF04 100092e5
	bl       Sub_0204EBA4             ; 0204FF08 25fbffeb
	str      r7, [sp]                 ; 0204FF0C 00708de5
	add      r0, r4, sb, lsl #2       ; 0204FF10 090184e0
	ldr      r2, [r0, #0x10]          ; 0204FF14 102090e5
	mov      r0, r6                   ; 0204FF18 0600a0e1
	mov      r1, r5                   ; 0204FF1C 0510a0e1
	mov      r3, r4                   ; 0204FF20 0430a0e1
	bl       Sub_0204E8A8             ; 0204FF24 5ffaffeb
	add      sb, sb, #1               ; 0204FF28 019089e2
.loc_0204FF2C:
	ldrh     r0, [r4, #0xe]           ; 0204FF2C be00d4e1
	cmp      sb, r0                   ; 0204FF30 000059e1
	blt      .loc_0204FEF8            ; 0204FF34 efffffba
.loc_0204FF38:
	add      r0, r8, #0x1000          ; 0204FF38 010a88e2
	ldr      r1, [r0, #0x2d4]         ; 0204FF3C d41290e5
	and      r0, r1, #0xc00000        ; 0204FF40 030501e2
	cmp      r0, #0xc00000            ; 0204FF44 030550e3
	bne      .loc_0204FF94            ; 0204FF48 1100001a
	ldr      r0, [pc, #0x148]         ; 0204FF4C 48019fe5
	and      r0, r1, r0               ; 0204FF50 000001e0
	bl       Sub_0201981C             ; 0204FF54 3026ffeb
	movs     r1, r0                   ; 0204FF58 0010b0e1
	beq      .loc_0204FF94            ; 0204FF5C 0c00000a
	add      r0, r8, #0x2000          ; 0204FF60 020a88e2
	ldr      r0, [r0, #0x2e4]         ; 0204FF64 e40290e5
	bl       DivmodU32                ; 0204FF68 8150ffeb
	cmp      r1, #0                   ; 0204FF6C 000051e3
	bne      .loc_0204FF94            ; 0204FF70 0700001a
	ldr      r0, [pc, #0x124]         ; 0204FF74 24019fe5
	mov      r1, #0                   ; 0204FF78 0010a0e3
	str      r0, [sp]                 ; 0204FF7C 00008de5
	add      r0, r8, #0x2000          ; 0204FF80 020a88e2
	ldr      r2, [r0, #0x2e4]         ; 0204FF84 e42290e5
	mov      r3, r1                   ; 0204FF88 0130a0e1
	mov      r0, #8                   ; 0204FF8C 0800a0e3
	bl       Sub_0204E8A8             ; 0204FF90 44faffeb
.loc_0204FF94:
	ldrh     r0, [r4, #0xa]           ; 0204FF94 ba00d4e1
	clz      r0, r0                   ; 0204FF98 100f6fe1
	rsb      r0, r0, #0x20            ; 0204FF9C 200060e2
	lsl      r0, r0, #0x10            ; 0204FFA0 0008a0e1
	lsr      r0, r0, #0x10            ; 0204FFA4 2008a0e1
	bl       Sub_0204E7C8             ; 0204FFA8 06faffeb
	ldr      r2, [pc, #0xf0]          ; 0204FFAC f0209fe5
	add      r1, r8, #0x2200          ; 0204FFB0 221c88e2
	lsl      r0, r2, r0               ; 0204FFB4 1200a0e1
	asr      r0, r0, #1               ; 0204FFB8 c000a0e1
	lsl      r0, r0, #0x10            ; 0204FFBC 0008a0e1
	lsr      r0, r0, #0x10            ; 0204FFC0 2008a0e1
	strh     r0, [r1, #0xa6]          ; 0204FFC4 b60ac1e1
	add      r1, r8, #0x2200          ; 0204FFC8 221c88e2
	add      r0, r8, #0x2000          ; 0204FFCC 020a88e2
	ldrh     r1, [r1, #0xa4]          ; 0204FFD0 b41ad1e1
	ldr      r0, [r0, #0x2a0]         ; 0204FFD4 a00290e5
	bl       CacheMpu_02006138        ; 0204FFD8 56d8feeb
	add      r0, r8, #0x2e4           ; 0204FFDC b90f88e2
	add      r3, r0, #0x2000          ; 0204FFE0 023a80e2
	ldr      r0, [r3]                 ; 0204FFE4 000093e5
	add      r1, r8, #0x2a0           ; 0204FFE8 2a1e88e2
	add      r2, r0, #1               ; 0204FFEC 012080e2
	; func pointer
	ldr      r0, [pc, #0xb0]          ; 0204FFF0 b0009fe5
	add      r1, r1, #0x2000          ; 0204FFF4 021a81e2
	str      r2, [r3]                 ; 0204FFF8 002083e5
	bl       Sub_02012874             ; 0204FFFC 1c0affeb
.loc_02050000:
	mov      r6, r0                   ; 02050000 0060a0e1
	b        .loc_0205001C            ; 02050004 040000ea
.loc_02050008:
	; func pointer
	ldr      r0, [pc, #0x9c]          ; 02050008 9c009fe5
	bl       Sub_020129C4             ; 0205000C 6c0affeb
	b        .loc_02050000            ; 02050010 faffffea
.loc_02050014:
	bl       Sub_0204FAC8             ; 02050014 abfeffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02050018 f883bde8
.loc_0205001C:
	cmp      r6, #2                   ; 0205001C 020056e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02050020 f883bd08
	cmp      r6, #3                   ; 02050024 030056e3
	beq      .loc_02050054            ; 02050028 0900000a
	cmp      r6, #8                   ; 0205002C 080056e3
	bne      .loc_02050054            ; 02050030 0700001a
	mov      r0, #0xc                 ; 02050034 0c00a0e3
	bl       Timer_0204E8FC           ; 02050038 2ffaffeb
	mov      r0, #1                   ; 0205003C 0100a0e3
	mov      r1, #0                   ; 02050040 0010a0e3
	mov      r2, r1                   ; 02050044 0120a0e1
	add      r3, r0, #0x394           ; 02050048 e53f80e2
	bl       Sub_0204E864             ; 0205004C 04faffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02050050 f883bde8
.loc_02050054:
	mov      r0, #0xb                 ; 02050054 0b00a0e3
	bl       Timer_0204E8FC           ; 02050058 27faffeb
	mov      r1, #0                   ; 0205005C 0010a0e3
	ldr      r3, [pc, #0x48]          ; 02050060 48309fe5
	mov      r2, r1                   ; 02050064 0120a0e1
	mov      r0, #7                   ; 02050068 0700a0e3
	bl       Sub_0204E864             ; 0205006C fcf9ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02050070 f883bde8
.loc_02050074:
	bl       Sub_0204FAC8             ; 02050074 93feffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02050078 f883bde8
.loc_0205007C:
	mov      r0, #0xb                 ; 0205007C 0b00a0e3
	bl       Timer_0204E8FC           ; 02050080 1dfaffeb
	mov      r0, #7                   ; 02050084 0700a0e3
	mov      r1, #0                   ; 02050088 0010a0e3
	mov      r2, r1                   ; 0205008C 0120a0e1
	add      r3, r0, #0x3a8           ; 02050090 ea3f80e2
	bl       Sub_0204E864             ; 02050094 f2f9ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02050098 f883bde8
	.word    0x00003FFE          ; 0205009C
	.word    0x0000036A          ; 020500A0
	.word    0x00000001          ; 020500A4
	; func pointer -> Sub_0204FE2C
	.word    0x0204FE2C          ; 020500A8
	; func pointer -> Timer_020500B4
	.word    0x020500B4          ; 020500AC
	.word    0x0000039E          ; 020500B0


Timer_020500B4::
; General logic (not yet identified)
; arm at 0x020500B4, 0x74 bytes, class: timer
; calls: Timer_0204E8FC, Sub_0204E864, Sub_0204FAC8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020500B4 10402de9
	ldrh     r0, [r0, #2]             ; 020500B8 b200d0e1
	cmp      r0, #4                   ; 020500BC 040050e3
	addls    pc, pc, r0, lsl #2       ; 020500C0 00f18f90
	b        .loc_02050108            ; 020500C4 0f0000ea
.loc_020500C8:
	b        .loc_020500DC            ; 020500C8 030000ea
.loc_020500CC:
	b        .loc_02050100            ; 020500CC 0b0000ea
.loc_020500D0:
	b        .loc_02050108            ; 020500D0 0c0000ea
.loc_020500D4:
	b        .loc_02050108            ; 020500D4 0b0000ea
.loc_020500D8:
	b        .loc_02050108            ; 020500D8 0a0000ea
.loc_020500DC:
	mov      r4, #3                   ; 020500DC 0340a0e3
	mov      r0, r4                   ; 020500E0 0400a0e1
	bl       Timer_0204E8FC           ; 020500E4 04faffeb
	mov      r0, #0                   ; 020500E8 0000a0e3
	mov      r1, r0                   ; 020500EC 0010a0e1
	mov      r2, r0                   ; 020500F0 0020a0e1
	rsb      r3, r4, #0x3c8           ; 020500F4 f23f64e2
	bl       Sub_0204E864             ; 020500F8 d9f9ffeb
	pop      {r4, pc}                 ; 020500FC 1080bde8
.loc_02050100:
	bl       Sub_0204FAC8             ; 02050100 70feffeb
	pop      {r4, pc}                 ; 02050104 1080bde8
.loc_02050108:
	mov      r0, #0xb                 ; 02050108 0b00a0e3
	bl       Timer_0204E8FC           ; 0205010C faf9ffeb
	mov      r0, #7                   ; 02050110 0700a0e3
	mov      r1, #0                   ; 02050114 0010a0e3
	mov      r2, r1                   ; 02050118 0120a0e1
	rsb      r3, r0, #0x3dc           ; 0205011C f73f60e2
	bl       Sub_0204E864             ; 02050120 cff9ffeb
	pop      {r4, pc}                 ; 02050124 1080bde8


Sub_02050128::
; General logic (not yet identified)
; arm at 0x02050128, 0x88 bytes
; calls: Thunk_0204E678
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02050128 70402de9
	mov      r5, r0                   ; 0205012C 0050a0e1
	mov      r6, #0                   ; 02050130 0060a0e3
	bl       Thunk_0204E678           ; 02050134 4ff9ffeb
	ldrh     r1, [r5, #2]             ; 02050138 b210d5e1
	mov      r4, r0                   ; 0205013C 0040a0e1
	cmp      r1, #0xc                 ; 02050140 0c0051e3
	addls    pc, pc, r1, lsl #2       ; 02050144 01f18f90
	b        .loc_02050320            ; 02050148 740000ea
.loc_0205014C:
	b        .loc_02050180            ; 0205014C 0b0000ea
.loc_02050150:
	b        .loc_02050304            ; 02050150 6b0000ea
.loc_02050154:
	b        .loc_02050320            ; 02050154 710000ea
.loc_02050158:
	b        .loc_02050320            ; 02050158 700000ea
.loc_0205015C:
	b        .loc_02050320            ; 0205015C 6f0000ea
.loc_02050160:
	b        .loc_02050320            ; 02050160 6e0000ea
.loc_02050164:
	b        .loc_02050310            ; 02050164 690000ea
.loc_02050168:
	b        .loc_02050320            ; 02050168 6c0000ea
.loc_0205016C:
	b        .loc_02050320            ; 0205016C 6b0000ea
.loc_02050170:
	b        .loc_02050320            ; 02050170 6a0000ea
.loc_02050174:
	b        .loc_02050320            ; 02050174 690000ea
.loc_02050178:
	b        .loc_02050310            ; 02050178 640000ea
.loc_0205017C:
	b        .loc_02050310            ; 0205017C 630000ea
.loc_02050180:
	ldrh     r0, [r5, #8]             ; 02050180 b800d5e1
	cmp      r0, #9                   ; 02050184 090050e3
	bgt      .loc_020501C0            ; 02050188 0c0000ca
	cmp      r0, #0                   ; 0205018C 000050e3
	addge    pc, pc, r0, lsl #2       ; 02050190 00f18fa0
	b        .loc_020502E0            ; 02050194 510000ea
.loc_02050198:
	b        .loc_020502E0            ; 02050198 500000ea
.loc_0205019C:
	b        .loc_020502E0            ; 0205019C 4f0000ea
.loc_020501A0:
	b        .loc_020502E0            ; 020501A0 4e0000ea
.loc_020501A4:
	b        .loc_020502E0            ; 020501A4 4d0000ea
.loc_020501A8:
	b        .loc_020502E0            ; 020501A8 4c0000ea
.loc_020501AC:
	b        .loc_020502E0            ; 020501AC 4b0000ea


Sub_020501B0::
; General logic (not yet identified)
; arm at 0x020501B0, 0x4 bytes
; called from 0 known site(s)
	.arm
	pop      {r4, r5, r6, pc}         ; 020501B0 7080bde8


Thunk_020501B4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020501B4, 0x4 bytes
; called from 0 known site(s)
	.arm
	b        Timer_02050228           ; 020501B4 1b0000ea


Thunk_020501B8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020501B8, 0x4 bytes
; called from 0 known site(s)
	.arm
	b        Timer_020501CC           ; 020501B8 030000ea


Sub_020501BC::
; Leaf function (calls nothing)
; arm at 0x020501BC, 0x10 bytes
; called from 0 known site(s)
	.arm
	b        Timer_020501CC           ; 020501BC 020000ea
.loc_020501C0:
	cmp      r0, #0x1a                ; 020501C0 1a0050e3
	popeq    {r4, r5, r6, pc}         ; 020501C4 7080bd08
	b        .loc_020502E0            ; 020501C8 440000ea


Timer_020501CC::
; General logic (not yet identified)
; arm at 0x020501CC, 0x5C bytes, class: timer
; calls: Timer_0204E8FC, Sub_0204FAC8
; called from 0 known site(s)
	.arm
	add      r0, r4, #0x1000          ; 020501CC 010a84e2
	ldrb     r0, [r0, #0x2de]         ; 020501D0 de02d0e5
	sub      r0, r0, #8               ; 020501D4 080040e2
	cmp      r0, #4                   ; 020501D8 040050e3
	addls    pc, pc, r0, lsl #2       ; 020501DC 00f18f90
	pop      {r4, r5, r6, pc}         ; 020501E0 7080bde8
.loc_020501E4:
	b        .loc_02050200            ; 020501E4 050000ea
.loc_020501E8:
	b        .loc_0205020C            ; 020501E8 070000ea
.loc_020501EC:
	b        .loc_020501F8            ; 020501EC 010000ea
.loc_020501F0:
	pop      {r4, r5, r6, pc}         ; 020501F0 7080bde8
.loc_020501F4:
	b        .loc_02050220            ; 020501F4 090000ea
.loc_020501F8:
	add      r0, r4, #0x2200          ; 020501F8 220c84e2
	strh     r6, [r0, #0xe8]          ; 020501FC b86ec0e1
.loc_02050200:
	mov      r0, #0xc                 ; 02050200 0c00a0e3
	bl       Timer_0204E8FC           ; 02050204 bcf9ffeb
	pop      {r4, r5, r6, pc}         ; 02050208 7080bde8
.loc_0205020C:
	add      r0, r4, #0x2200          ; 0205020C 220c84e2
	strh     r6, [r0, #0xe8]          ; 02050210 b86ec0e1
	add      r0, r4, #0x1200          ; 02050214 120c84e2
	mov      r1, #6                   ; 02050218 0610a0e3
	strh     r1, [r0, #0xda]          ; 0205021C ba1dc0e1
.loc_02050220:
	bl       Sub_0204FAC8             ; 02050220 28feffeb
	pop      {r4, r5, r6, pc}         ; 02050224 7080bde8


Timer_02050228::
; General logic (not yet identified)
; arm at 0x02050228, 0x128 bytes, class: timer
; calls: Timer_0204E8FC, Sub_0204FAC8, Sub_02013000, Sub_0204E864
; called from 0 known site(s)
	.arm
	add      r0, r4, #0x1000          ; 02050228 010a84e2
	ldrb     r0, [r0, #0x2de]         ; 0205022C de02d0e5
	cmp      r0, #0xc                 ; 02050230 0c0050e3
	bne      .loc_02050248            ; 02050234 0300001a
	mov      r0, #8                   ; 02050238 0800a0e3
	bl       Timer_0204E8FC           ; 0205023C aef9ffeb
	bl       Sub_0204FAC8             ; 02050240 20feffeb
	pop      {r4, r5, r6, pc}         ; 02050244 7080bde8
.loc_02050248:
	ldrh     r5, [r5, #0xa]           ; 02050248 ba50d5e1
	cmp      r5, #1                   ; 0205024C 010055e3
	blo      .loc_020502D8            ; 02050250 2000003a
	ldr      r0, [pc, #0xe8]          ; 02050254 e8009fe5
	cmp      r5, r0                   ; 02050258 000055e1
	bhi      .loc_020502D8            ; 0205025C 1d00008a
	; func pointer
	ldr      r0, [pc, #0xe0]          ; 02050260 e0009fe5
	add      r3, r4, #0x2200          ; 02050264 223c84e2
	add      r1, r4, #0x600           ; 02050268 061c84e2
	mov      r2, #0x620               ; 0205026C 622ea0e3
	strh     r5, [r3, #0xe8]          ; 02050270 b85ec3e1
	bl       Sub_02013000             ; 02050274 610bffeb
	cmp      r0, #2                   ; 02050278 020050e3
	popeq    {r4, r5, r6, pc}         ; 0205027C 7080bd08
	cmp      r0, #3                   ; 02050280 030050e3
	beq      .loc_020502B4            ; 02050284 0a00000a
	cmp      r0, #8                   ; 02050288 080050e3
	bne      .loc_020502B4            ; 0205028C 0800001a
	mov      r0, #0xc                 ; 02050290 0c00a0e3
	bl       Timer_0204E8FC           ; 02050294 98f9ffeb
	add      r0, r4, #0x2e0           ; 02050298 2e0e84e2
	add      r1, r0, #0x1000          ; 0205029C 011a80e2
	mov      r0, #1                   ; 020502A0 0100a0e3
	mov      r2, r6                   ; 020502A4 0620a0e1
	mov      r3, #0x430               ; 020502A8 433ea0e3
	bl       Sub_0204E864             ; 020502AC 6cf9ffeb
	pop      {r4, r5, r6, pc}         ; 020502B0 7080bde8
.loc_020502B4:
	mov      r0, #0xb                 ; 020502B4 0b00a0e3
	bl       Timer_0204E8FC           ; 020502B8 8ff9ffeb
	add      r1, r4, #0x2e0           ; 020502BC 2e1e84e2
	mov      r0, #7                   ; 020502C0 0700a0e3
	add      r1, r1, #0x1000          ; 020502C4 011a81e2
	rsb      r3, r0, #0x440           ; 020502C8 113d60e2
	mov      r2, #0                   ; 020502CC 0020a0e3
	bl       Sub_0204E864             ; 020502D0 63f9ffeb
	pop      {r4, r5, r6, pc}         ; 020502D4 7080bde8
.loc_020502D8:
	bl       Sub_0204FAC8             ; 020502D8 fafdffeb
	pop      {r4, r5, r6, pc}         ; 020502DC 7080bde8
.loc_020502E0:
	mov      r0, #0xb                 ; 020502E0 0b00a0e3
	bl       Timer_0204E8FC           ; 020502E4 84f9ffeb
	add      r1, r4, #0x2e0           ; 020502E8 2e1e84e2
	mov      r0, #7                   ; 020502EC 0700a0e3
	ldrh     r2, [r5, #8]             ; 020502F0 b820d5e1
	add      r1, r1, #0x1000          ; 020502F4 011a81e2
	add      r3, r0, #0x440           ; 020502F8 113d80e2
	bl       Sub_0204E864             ; 020502FC 58f9ffeb
	pop      {r4, r5, r6, pc}         ; 02050300 7080bde8
.loc_02050304:
	ldrh     r1, [r5, #0xe]           ; 02050304 be10d5e1
	add      r0, r4, #0x2200          ; 02050308 220c84e2
	strh     r1, [r0, #0xea]          ; 0205030C ba1ec0e1
.loc_02050310:
	mov      r0, #8                   ; 02050310 0800a0e3
	bl       Timer_0204E8FC           ; 02050314 78f9ffeb
	bl       Sub_0204FAC8             ; 02050318 eafdffeb
	pop      {r4, r5, r6, pc}         ; 0205031C 7080bde8
.loc_02050320:
	mov      r0, #0xb                 ; 02050320 0b00a0e3
	bl       Timer_0204E8FC           ; 02050324 74f9ffeb
	add      r0, r4, #0x2e0           ; 02050328 2e0e84e2
	ldr      r3, [pc, #0x18]          ; 0205032C 18309fe5
	add      r1, r0, #0x1000          ; 02050330 011a80e2
	mov      r0, #7                   ; 02050334 0700a0e3
	mov      r2, #0                   ; 02050338 0020a0e3
	bl       Sub_0204E864             ; 0205033C 48f9ffeb
	pop      {r4, r5, r6, pc}         ; 02050340 7080bde8
	.word    0x000007D7          ; 02050344
	; func pointer -> Sub_02050410
	.word    0x02050410          ; 02050348
	.word    0x0000045E          ; 0205034C


Timer_02050350::
; General logic (not yet identified)
; arm at 0x02050350, 0xC0 bytes, class: timer
; calls: Thunk_0204E678, Timer_0204E8FC, Sub_0204FAC8, Sub_0204E864
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02050350 38402de9
	mov      r4, r0                   ; 02050354 0040a0e1
	bl       Thunk_0204E678           ; 02050358 c6f8ffeb
	ldrh     r1, [r4, #2]             ; 0205035C b210d4e1
	mov      r5, r0                   ; 02050360 0050a0e1
	cmp      r1, #4                   ; 02050364 040051e3
	addls    pc, pc, r1, lsl #2       ; 02050368 01f18f90
	b        .loc_020503E4            ; 0205036C 1c0000ea
.loc_02050370:
	b        .loc_02050384            ; 02050370 030000ea
.loc_02050374:
	b        .loc_020503D4            ; 02050374 160000ea
.loc_02050378:
	b        .loc_020503E4            ; 02050378 190000ea
.loc_0205037C:
	b        .loc_020503D4            ; 0205037C 140000ea
.loc_02050380:
	b        .loc_020503E4            ; 02050380 170000ea
.loc_02050384:
	add      r0, r5, #0x1000          ; 02050384 010a85e2
	ldrb     r0, [r0, #0x2de]         ; 02050388 de02d0e5
	cmp      r0, #0xc                 ; 0205038C 0c0050e3
	bne      .loc_020503A4            ; 02050390 0300001a
	mov      r0, #0xa                 ; 02050394 0a00a0e3
	bl       Timer_0204E8FC           ; 02050398 57f9ffeb
	bl       Sub_0204FAC8             ; 0205039C c9fdffeb
	pop      {r3, r4, r5, pc}         ; 020503A0 3880bde8
.loc_020503A4:
	add      r1, r5, #0x2200          ; 020503A4 221c85e2
	mov      r4, #0                   ; 020503A8 0040a0e3
	mov      r0, #3                   ; 020503AC 0300a0e3
	strh     r4, [r1, #0xe8]          ; 020503B0 b84ec1e1
	bl       Timer_0204E8FC           ; 020503B4 50f9ffeb
	add      r1, r5, #0x2e0           ; 020503B8 2e1e85e2
	ldr      r3, [pc, #0x44]          ; 020503BC 44309fe5
	mov      r0, r4                   ; 020503C0 0400a0e1
	mov      r2, r4                   ; 020503C4 0420a0e1
	add      r1, r1, #0x1000          ; 020503C8 011a81e2
	bl       Sub_0204E864             ; 020503CC 24f9ffeb
	pop      {r3, r4, r5, pc}         ; 020503D0 3880bde8
.loc_020503D4:
	mov      r0, #0xa                 ; 020503D4 0a00a0e3
	bl       Timer_0204E8FC           ; 020503D8 47f9ffeb
	bl       Sub_0204FAC8             ; 020503DC b9fdffeb
	pop      {r3, r4, r5, pc}         ; 020503E0 3880bde8
.loc_020503E4:
	mov      r0, #0xb                 ; 020503E4 0b00a0e3
	bl       Timer_0204E8FC           ; 020503E8 43f9ffeb
	add      r0, r5, #0x2e0           ; 020503EC 2e0e85e2
	ldr      r3, [pc, #0x14]          ; 020503F0 14309fe5
	add      r1, r0, #0x1000          ; 020503F4 011a80e2
	mov      r0, #7                   ; 020503F8 0700a0e3
	mov      r2, #0                   ; 020503FC 0020a0e3
	bl       Sub_0204E864             ; 02050400 17f9ffeb
	pop      {r3, r4, r5, pc}         ; 02050404 3880bde8
	.word    0x00000481          ; 02050408
	.word    0x00000493          ; 0205040C


Sub_02050410::
; General logic (not yet identified)
; arm at 0x02050410, 0x108 bytes
; calls: Thunk_0204E678, Timer_0204E8FC, Sub_0204FAC8, Sub_0204E864, Sub_0204F48C, DcacheInvalidateRange, Sub_0204F0B4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02050410 38402de9
	mov      r4, r0                   ; 02050414 0040a0e1
	bl       Thunk_0204E678           ; 02050418 96f8ffeb
	ldrh     r1, [r4, #2]             ; 0205041C b210d4e1
	mov      r5, r0                   ; 02050420 0050a0e1
	cmp      r1, #0                   ; 02050424 000051e3
	bne      .loc_020504EC            ; 02050428 2f00001a
	ldrh     r0, [r4, #4]             ; 0205042C b400d4e1
	cmp      r0, #0xe                 ; 02050430 0e0050e3
	beq      .loc_02050444            ; 02050434 0200000a
	cmp      r0, #0xf                 ; 02050438 0f0050e3
	beq      .loc_0205048C            ; 0205043C 1200000a
	b        .loc_020504C8            ; 02050440 200000ea
.loc_02050444:
	add      r0, r5, #0x1000          ; 02050444 010a85e2
	ldrb     r0, [r0, #0x2de]         ; 02050448 de02d0e5
	cmp      r0, #0xc                 ; 0205044C 0c0050e3
	bne      .loc_02050464            ; 02050450 0300001a
	mov      r0, #8                   ; 02050454 0800a0e3
	bl       Timer_0204E8FC           ; 02050458 27f9ffeb
	bl       Sub_0204FAC8             ; 0205045C 99fdffeb
	pop      {r3, r4, r5, pc}         ; 02050460 3880bde8
.loc_02050464:
	mov      r4, #9                   ; 02050464 0940a0e3
	mov      r0, r4                   ; 02050468 0400a0e1
	bl       Timer_0204E8FC           ; 0205046C 22f9ffeb
	add      r1, r5, #0x2e0           ; 02050470 2e1e85e2
	mov      r0, #0                   ; 02050474 0000a0e3
	mov      r2, r0                   ; 02050478 0020a0e1
	add      r1, r1, #0x1000          ; 0205047C 011a81e2
	rsb      r3, r4, #0x4c0           ; 02050480 133d64e2
	bl       Sub_0204E864             ; 02050484 f6f8ffeb
	pop      {r3, r4, r5, pc}         ; 02050488 3880bde8
.loc_0205048C:
	ldr      r0, [r4, #8]             ; 0205048C 080094e5
	ldrh     r0, [r0, #0xe]           ; 02050490 be00d0e1
	asr      r0, r0, #8               ; 02050494 4004a0e1
	and      r0, r0, #0xff            ; 02050498 ff0000e2
	bl       Sub_0204F48C             ; 0205049C fafbffeb
	ldr      r0, [r4, #8]             ; 020504A0 080094e5
	mov      r1, #0x620               ; 020504A4 621ea0e3
	bl       DcacheInvalidateRange    ; 020504A8 1bd7feeb
	ldr      r2, [r4, #8]             ; 020504AC 082094e5
	ldrh     r3, [r2, #6]             ; 020504B0 b630d2e1
	add      r0, r2, #0x1e            ; 020504B4 1e0082e2
	add      r1, r2, #0x18            ; 020504B8 181082e2
	add      r2, r2, #0x2c            ; 020504BC 2c2082e2
	bl       Sub_0204F0B4             ; 020504C0 fbfaffeb
	pop      {r3, r4, r5, pc}         ; 020504C4 3880bde8
.loc_020504C8:
	mov      r0, #0xb                 ; 020504C8 0b00a0e3
	bl       Timer_0204E8FC           ; 020504CC 0af9ffeb
	add      r0, r5, #0x2e0           ; 020504D0 2e0e85e2
	add      r1, r0, #0x1000          ; 020504D4 011a80e2
	ldrh     r2, [r4, #4]             ; 020504D8 b420d4e1
	ldr      r3, [pc, #0x2c]          ; 020504DC 2c309fe5
	mov      r0, #7                   ; 020504E0 0700a0e3
	bl       Sub_0204E864             ; 020504E4 def8ffeb
	pop      {r3, r4, r5, pc}         ; 020504E8 3880bde8
.loc_020504EC:
	mov      r0, #0xb                 ; 020504EC 0b00a0e3
	bl       Timer_0204E8FC           ; 020504F0 01f9ffeb
	add      r0, r5, #0x2e0           ; 020504F4 2e0e85e2
	ldr      r3, [pc, #0x14]          ; 020504F8 14309fe5
	add      r1, r0, #0x1000          ; 020504FC 011a80e2
	mov      r0, #7                   ; 02050500 0700a0e3
	mov      r2, #0                   ; 02050504 0020a0e3
	bl       Sub_0204E864             ; 02050508 d5f8ffeb
	pop      {r3, r4, r5, pc}         ; 0205050C 3880bde8
	.word    0x000004C6          ; 02050510
	.word    0x000004D1          ; 02050514


Sub_02050518::
; General logic (not yet identified)
; arm at 0x02050518, 0x114 bytes
; calls: Thunk_0204E678, Timer_0204E8FC, Sub_0204FAC8, Sub_02012AD4, Sub_0204E864
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02050518 38402de9
	mov      r4, r0                   ; 0205051C 0040a0e1
	bl       Thunk_0204E678           ; 02050520 54f8ffeb
	ldrh     r1, [r4, #2]             ; 02050524 b210d4e1
	mov      r5, r0                   ; 02050528 0050a0e1
	cmp      r1, #4                   ; 0205052C 040051e3
	addls    pc, pc, r1, lsl #2       ; 02050530 01f18f90
	b        .loc_020505FC            ; 02050534 300000ea
.loc_02050538:
	b        .loc_0205054C            ; 02050538 030000ea
.loc_0205053C:
	b        .loc_020505EC            ; 0205053C 2a0000ea
.loc_02050540:
	b        .loc_020505FC            ; 02050540 2d0000ea
.loc_02050544:
	b        .loc_020505EC            ; 02050544 280000ea
.loc_02050548:
	b        .loc_020505FC            ; 02050548 2b0000ea
.loc_0205054C:
	add      r0, r5, #0x1000          ; 0205054C 010a85e2
	ldrb     r0, [r0, #0x2de]         ; 02050550 de02d0e5
	cmp      r0, #0xc                 ; 02050554 0c0050e3
	bne      .loc_0205056C            ; 02050558 0300001a
	mov      r0, #0xa                 ; 0205055C 0a00a0e3
	bl       Timer_0204E8FC           ; 02050560 e5f8ffeb
	bl       Sub_0204FAC8             ; 02050564 57fdffeb
	pop      {r3, r4, r5, pc}         ; 02050568 3880bde8
.loc_0205056C:
	mov      r4, #0                   ; 0205056C 0040a0e3
	; func pointer
	ldr      r0, [pc, #0xa8]          ; 02050570 a8009fe5
	mov      r1, r4                   ; 02050574 0410a0e1
	bl       Sub_02012AD4             ; 02050578 5509ffeb
	cmp      r0, #2                   ; 0205057C 020050e3
	popeq    {r3, r4, r5, pc}         ; 02050580 3880bd08
	cmp      r0, #3                   ; 02050584 030050e3
	beq      .loc_020505B8            ; 02050588 0a00000a
	cmp      r0, #8                   ; 0205058C 080050e3
	bne      .loc_020505C8            ; 02050590 0c00001a
	mov      r0, #0xc                 ; 02050594 0c00a0e3
	bl       Timer_0204E8FC           ; 02050598 d7f8ffeb
	add      r0, r5, #0x2e0           ; 0205059C 2e0e85e2
	add      r1, r0, #0x1000          ; 020505A0 011a80e2
	ldr      r3, [pc, #0x78]          ; 020505A4 78309fe5
	mov      r2, r4                   ; 020505A8 0420a0e1
	mov      r0, #1                   ; 020505AC 0100a0e3
	bl       Sub_0204E864             ; 020505B0 abf8ffeb
	pop      {r3, r4, r5, pc}         ; 020505B4 3880bde8
.loc_020505B8:
	mov      r0, #0xa                 ; 020505B8 0a00a0e3
	bl       Timer_0204E8FC           ; 020505BC cef8ffeb
	bl       Sub_0204FAC8             ; 020505C0 40fdffeb
	pop      {r3, r4, r5, pc}         ; 020505C4 3880bde8
.loc_020505C8:
	mov      r0, #0xb                 ; 020505C8 0b00a0e3
	bl       Timer_0204E8FC           ; 020505CC caf8ffeb
	add      r0, r5, #0x2e0           ; 020505D0 2e0e85e2
	add      r1, r0, #0x1000          ; 020505D4 011a80e2
	ldr      r3, [pc, #0x48]          ; 020505D8 48309fe5
	mov      r2, r4                   ; 020505DC 0420a0e1
	mov      r0, #7                   ; 020505E0 0700a0e3
	bl       Sub_0204E864             ; 020505E4 9ef8ffeb
	pop      {r3, r4, r5, pc}         ; 020505E8 3880bde8
.loc_020505EC:
	mov      r0, #0xa                 ; 020505EC 0a00a0e3
	bl       Timer_0204E8FC           ; 020505F0 c1f8ffeb
	bl       Sub_0204FAC8             ; 020505F4 33fdffeb
	pop      {r3, r4, r5, pc}         ; 020505F8 3880bde8
.loc_020505FC:
	mov      r0, #0xb                 ; 020505FC 0b00a0e3
	bl       Timer_0204E8FC           ; 02050600 bdf8ffeb
	add      r1, r5, #0x2e0           ; 02050604 2e1e85e2
	mov      r0, #7                   ; 02050608 0700a0e3
	add      r1, r1, #0x1000          ; 0205060C 011a81e2
	rsb      r3, r0, #0x520           ; 02050610 523e60e2
	mov      r2, #0                   ; 02050614 0020a0e3
	bl       Sub_0204E864             ; 02050618 91f8ffeb
	pop      {r3, r4, r5, pc}         ; 0205061C 3880bde8
	; func pointer -> Timer_02050350
	.word    0x02050350          ; 02050620
	.word    0x000004FA          ; 02050624
	.word    0x00000506          ; 02050628


Sub_0205062C::
; General logic (not yet identified)
; arm at 0x0205062C, 0x2F4 bytes
; calls: Thunk_0204E678, Timer_0204E8FC, Sub_0204E864, Sub_02012A08, Sub_0201254C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0205062C 78402de9
	sub      sp, sp, #4               ; 02050630 04d04de2
	mov      r4, r0                   ; 02050634 0040a0e1
	mov      r5, #3                   ; 02050638 0350a0e3
	bl       Thunk_0204E678           ; 0205063C 0df8ffeb
	ldrh     r1, [r4, #2]             ; 02050640 b210d4e1
	mov      r4, r0                   ; 02050644 0040a0e1
	cmp      r1, #0                   ; 02050648 000051e3
	bne      .loc_020508D8            ; 0205064C a100001a
	add      r1, r4, #0x1000          ; 02050650 011a84e2
	mov      r6, #0                   ; 02050654 0060a0e3
	strb     r6, [r1, #0x2dd]         ; 02050658 dd62c1e5
	add      r0, r4, #0x2200          ; 0205065C 220c84e2
	strh     r6, [r0, #0xe8]          ; 02050660 b86ec0e1
	ldrb     r2, [r1, #0x2de]         ; 02050664 de22d1e5
	cmp      r2, #0xd                 ; 02050668 0d0052e3
	addls    pc, pc, r2, lsl #2       ; 0205066C 02f18f90
	b        .loc_020508B0            ; 02050670 8e0000ea
.loc_02050674:
	b        .loc_020508B0            ; 02050674 8d0000ea
.loc_02050678:
	b        .loc_020508B0            ; 02050678 8c0000ea
.loc_0205067C:
	b        .loc_020508B0            ; 0205067C 8b0000ea
.loc_02050680:
	b        .loc_020508B0            ; 02050680 8a0000ea
.loc_02050684:
	b        .loc_020508B0            ; 02050684 890000ea
.loc_02050688:
	b        .loc_020506AC            ; 02050688 070000ea
.loc_0205068C:
	b        .loc_020506AC            ; 0205068C 060000ea
.loc_02050690:
	b        .loc_020506D0            ; 02050690 0e0000ea
.loc_02050694:
	b        .loc_020506F4            ; 02050694 160000ea
.loc_02050698:
	b        .loc_020507F4            ; 02050698 550000ea
.loc_0205069C:
	b        .loc_0205081C            ; 0205069C 5e0000ea
.loc_020506A0:
	b        .loc_020508B0            ; 020506A0 820000ea
.loc_020506A4:
	b        .loc_020507F4            ; 020506A4 520000ea
.loc_020506A8:
	b        .loc_02050844            ; 020506A8 650000ea
.loc_020506AC:
	mov      r0, r5                   ; 020506AC 0500a0e1
	bl       Timer_0204E8FC           ; 020506B0 91f8ffeb
	ldr      r3, [pc, #0x240]         ; 020506B4 40329fe5
	mov      r1, r6                   ; 020506B8 0610a0e1
	mov      r2, r6                   ; 020506BC 0620a0e1
	mov      r0, #1                   ; 020506C0 0100a0e3
	bl       Sub_0204E864             ; 020506C4 66f8ffeb
	add      sp, sp, #4               ; 020506C8 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020506CC 7880bde8
.loc_020506D0:
	mov      r0, r5                   ; 020506D0 0500a0e1
	bl       Timer_0204E8FC           ; 020506D4 88f8ffeb
	ldr      r3, [pc, #0x220]         ; 020506D8 20329fe5
	mov      r0, r6                   ; 020506DC 0600a0e1
	mov      r1, r6                   ; 020506E0 0610a0e1
	mov      r2, r6                   ; 020506E4 0620a0e1
	bl       Sub_0204E864             ; 020506E8 5df8ffeb
	add      sp, sp, #4               ; 020506EC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020506F0 7880bde8
.loc_020506F4:
	ldrh     r5, [r0, #0xea]          ; 020506F4 ba5ed0e1
	strh     r6, [r0, #0xea]          ; 020506F8 ba6ec0e1
	cmp      r5, #0x12                ; 020506FC 120055e3
	bne      .loc_020507CC            ; 02050700 3100001a
	add      r0, r4, #0x1300          ; 02050704 130c84e2
	ldrh     r2, [r0, #0x10]          ; 02050708 b021d0e1
	and      r3, r2, #0x24            ; 0205070C 243002e2
	cmp      r3, #0x24                ; 02050710 240053e3
	beq      .loc_020507CC            ; 02050714 2c00000a
	orr      r2, r2, #0x24            ; 02050718 242082e3
	strh     r2, [r0, #0x10]          ; 0205071C b021c0e1
	ldr      r1, [r1, #0x2d4]         ; 02050720 d41291e5
	mov      r3, #1                   ; 02050724 0130a0e3
	and      r0, r1, #0xc0000         ; 02050728 030701e2
	cmp      r0, #0xc0000             ; 0205072C 030750e3
	and      r0, r1, #0x30000         ; 02050730 030801e2
	moveq    r6, #1                   ; 02050734 0160a003
	cmp      r0, #0x30000             ; 02050738 030850e3
	lsl      r0, r6, #0x10            ; 0205073C 0608a0e1
	lsr      r6, r0, #0x10            ; 02050740 2068a0e1
	add      r1, r4, #0x2e0           ; 02050744 2e1e84e2
	; func pointer
	ldr      r0, [pc, #0x1b4]         ; 02050748 b4019fe5
	moveq    r3, #0                   ; 0205074C 0030a003
	add      r1, r1, #0x1000          ; 02050750 011a81e2
	mov      r2, #0                   ; 02050754 0020a0e3
	str      r6, [sp]                 ; 02050758 00608de5
	bl       Sub_02012A08             ; 0205075C a908ffeb
	cmp      r0, #2                   ; 02050760 020050e3
	addeq    sp, sp, #4               ; 02050764 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02050768 7880bd08
	cmp      r0, #3                   ; 0205076C 030050e3
	beq      .loc_020507A4            ; 02050770 0b00000a
	cmp      r0, #8                   ; 02050774 080050e3
	bne      .loc_020507A4            ; 02050778 0900001a
	mov      r0, #0xc                 ; 0205077C 0c00a0e3
	bl       Timer_0204E8FC           ; 02050780 5df8ffeb
	add      r0, r4, #0x2e0           ; 02050784 2e0e84e2
	add      r1, r0, #0x1000          ; 02050788 011a80e2
	ldr      r3, [pc, #0x174]         ; 0205078C 74319fe5
	mov      r2, r5                   ; 02050790 0520a0e1
	mov      r0, #1                   ; 02050794 0100a0e3
	bl       Sub_0204E864             ; 02050798 31f8ffeb
	add      sp, sp, #4               ; 0205079C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020507A0 7880bde8
.loc_020507A4:
	mov      r0, #0xb                 ; 020507A4 0b00a0e3
	bl       Timer_0204E8FC           ; 020507A8 53f8ffeb
	add      r0, r4, #0x2e0           ; 020507AC 2e0e84e2
	ldr      r3, [pc, #0x154]         ; 020507B0 54319fe5
	mov      r2, r5                   ; 020507B4 0520a0e1
	add      r1, r0, #0x1000          ; 020507B8 011a80e2
	mov      r0, #7                   ; 020507BC 0700a0e3
	bl       Sub_0204E864             ; 020507C0 27f8ffeb
	add      sp, sp, #4               ; 020507C4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020507C8 7880bde8
.loc_020507CC:
	mov      r0, #3                   ; 020507CC 0300a0e3
	bl       Timer_0204E8FC           ; 020507D0 49f8ffeb
	add      r0, r4, #0x2e0           ; 020507D4 2e0e84e2
	add      r1, r0, #0x1000          ; 020507D8 011a80e2
	ldr      r3, [pc, #0x12c]         ; 020507DC 2c319fe5
	mov      r2, r5                   ; 020507E0 0520a0e1
	mov      r0, #1                   ; 020507E4 0100a0e3
	bl       Sub_0204E864             ; 020507E8 1df8ffeb
	add      sp, sp, #4               ; 020507EC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020507F0 7880bde8
.loc_020507F4:
	mov      r0, r5                   ; 020507F4 0500a0e1
	bl       Timer_0204E8FC           ; 020507F8 3ff8ffeb
	add      r1, r4, #0x2e0           ; 020507FC 2e1e84e2
	ldr      r3, [pc, #0x10c]         ; 02050800 0c319fe5
	mov      r0, r6                   ; 02050804 0600a0e1
	add      r1, r1, #0x1000          ; 02050808 011a81e2
	mov      r2, #1                   ; 0205080C 0120a0e3
	bl       Sub_0204E864             ; 02050810 13f8ffeb
	add      sp, sp, #4               ; 02050814 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02050818 7880bde8
.loc_0205081C:
	mov      r0, r5                   ; 0205081C 0500a0e1
	bl       Timer_0204E8FC           ; 02050820 35f8ffeb
	add      r1, r4, #0x2e0           ; 02050824 2e1e84e2
	mov      r0, r6                   ; 02050828 0600a0e1
	mov      r2, r6                   ; 0205082C 0620a0e1
	add      r1, r1, #0x1000          ; 02050830 011a81e2
	add      r3, r5, #0x580           ; 02050834 163d85e2
	bl       Sub_0204E864             ; 02050838 09f8ffeb
	add      sp, sp, #4               ; 0205083C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02050840 7880bde8
.loc_02050844:
	; func pointer
	ldr      r0, [pc, #0xcc]          ; 02050844 cc009fe5
	bl       Sub_0201254C             ; 02050848 3f07ffeb
	cmp      r0, #2                   ; 0205084C 020050e3
	addeq    sp, sp, #4               ; 02050850 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02050854 7880bd08
	cmp      r0, #3                   ; 02050858 030050e3
	beq      .loc_0205088C            ; 0205085C 0a00000a
	cmp      r0, #8                   ; 02050860 080050e3
	bne      .loc_0205088C            ; 02050864 0800001a
	mov      r0, #0xc                 ; 02050868 0c00a0e3
	bl       Timer_0204E8FC           ; 0205086C 22f8ffeb
	mov      r0, #1                   ; 02050870 0100a0e3
	mov      r1, r6                   ; 02050874 0610a0e1
	mov      r2, r6                   ; 02050878 0620a0e1
	add      r3, r0, #0x590           ; 0205087C 593e80e2
	bl       Sub_0204E864             ; 02050880 f7f7ffeb
	add      sp, sp, #4               ; 02050884 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02050888 7880bde8
.loc_0205088C:
	mov      r0, #0xb                 ; 0205088C 0b00a0e3
	bl       Timer_0204E8FC           ; 02050890 19f8ffeb
	mov      r1, #0                   ; 02050894 0010a0e3
	ldr      r3, [pc, #0x7c]          ; 02050898 7c309fe5
	mov      r2, r1                   ; 0205089C 0120a0e1
	mov      r0, #7                   ; 020508A0 0700a0e3
	bl       Sub_0204E864             ; 020508A4 eef7ffeb
	add      sp, sp, #4               ; 020508A8 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020508AC 7880bde8
.loc_020508B0:
	mov      r0, #0xb                 ; 020508B0 0b00a0e3
	bl       Timer_0204E8FC           ; 020508B4 10f8ffeb
	add      r0, r4, #0x1000          ; 020508B8 010a84e2
	ldrb     r2, [r0, #0x2de]         ; 020508BC de22d0e5
	mov      r0, #7                   ; 020508C0 0700a0e3
	mov      r1, #0                   ; 020508C4 0010a0e3
	mov      r3, #0x5a0               ; 020508C8 5a3ea0e3
	bl       Sub_0204E864             ; 020508CC e4f7ffeb
	add      sp, sp, #4               ; 020508D0 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020508D4 7880bde8
.loc_020508D8:
	mov      r0, #0xb                 ; 020508D8 0b00a0e3
	bl       Timer_0204E8FC           ; 020508DC 06f8ffeb
	mov      r0, #7                   ; 020508E0 0700a0e3
	mov      r1, #0                   ; 020508E4 0010a0e3
	mov      r2, r1                   ; 020508E8 0120a0e1
	add      r3, r0, #0x5a0           ; 020508EC 5a3e80e2
	bl       Sub_0204E864             ; 020508F0 dbf7ffeb
	add      sp, sp, #4               ; 020508F4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020508F8 7880bde8
	.word    0x0000053C          ; 020508FC
	.word    0x00000542          ; 02050900
	; func pointer -> Sub_02050128
	.word    0x02050128          ; 02050904
	.word    0x00000563          ; 02050908
	.word    0x0000056C          ; 0205090C
	.word    0x00000574          ; 02050910
	.word    0x0000057C          ; 02050914
	; func pointer -> Sub_0204FB90
	.word    0x0204FB90          ; 02050918
	.word    0x0000059A          ; 0205091C


Sub_02050920::
; Contains a loop
; arm at 0x02050920, 0x12C bytes
; calls: Thunk_0204E678, Sub_0204E5A0, Sub_0204E7C8, Sub_020121E8, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02050920 f0412de9
	mov      r8, r2                   ; 02050924 0280a0e1
	mov      r7, r0                   ; 02050928 0070a0e1
	mov      r6, r1                   ; 0205092C 0160a0e1
	mov      r4, #0                   ; 02050930 0040a0e3
	bl       Thunk_0204E678           ; 02050934 4ff7ffeb
	mov      r5, r0                   ; 02050938 0050a0e1
	mov      r0, r8                   ; 0205093C 0800a0e1
	bl       Sub_0204E5A0             ; 02050940 16f7ffeb
	add      r1, r5, #0x600           ; 02050944 061c85e2
	add      r0, r5, #0x2000          ; 02050948 020a85e2
	str      r1, [r0, #0x2a0]         ; 0205094C a01280e5
	add      r1, r5, #0x2200          ; 02050950 221c85e2
	mov      r2, #0x400               ; 02050954 012ba0e3
	mov      r0, r4                   ; 02050958 0400a0e1
	strh     r2, [r1, #0xa4]          ; 0205095C b42ac1e1
	bl       Sub_0204E7C8             ; 02050960 98f7ffeb
	mov      r1, #1                   ; 02050964 0110a0e3
	lsl      r0, r1, r0               ; 02050968 1100a0e1
	asr      r1, r0, #1               ; 0205096C c010a0e1
	add      r0, r5, #0x2200          ; 02050970 220c85e2
	strh     r1, [r0, #0xa6]          ; 02050974 b61ac0e1
	add      r0, r5, #0x1200          ; 02050978 120c85e2
	ldrh     r0, [r0, #0xd8]          ; 0205097C b80dd0e1
	cmp      r0, #0                   ; 02050980 000050e3
	bne      .loc_0205098C            ; 02050984 0000001a
	bl       Sub_020121E8             ; 02050988 1606ffeb
.loc_0205098C:
	add      r1, r5, #0x2200          ; 0205098C 221c85e2
	strh     r0, [r1, #0xa8]          ; 02050990 b80ac1e1
	add      r0, r5, #0x1000          ; 02050994 010a85e2
	ldr      r0, [r0, #0x2d4]         ; 02050998 d40290e5
	mov      r1, #1                   ; 0205099C 0110a0e3
	and      r0, r0, #0x300000        ; 020509A0 030600e2
	cmp      r0, #0x300000            ; 020509A4 030650e3
	moveq    r1, #0                   ; 020509A8 0010a003
	add      r0, r5, #0x2200          ; 020509AC 220c85e2
	strh     r1, [r0, #0xb0]          ; 020509B0 b01bc0e1
	cmp      r7, #0                   ; 020509B4 000057e3
	add      r1, r5, #0xaa            ; 020509B8 aa1085e2
	mov      r2, #6                   ; 020509BC 0620a0e3
	bne      .loc_020509CC            ; 020509C0 0100001a
	; ptr 0x0211C2AC
	ldr      r0, [pc, #0x78]          ; 020509C4 78009fe5
	b        .loc_020509D0            ; 020509C8 000000ea
.loc_020509CC:
	mov      r0, r7                   ; 020509CC 0700a0e1
.loc_020509D0:
	add      r1, r1, #0x2200          ; 020509D0 221c81e2
	bl       MiCpuCopy8               ; 020509D4 c9ddfeeb
	cmp      r6, #0                   ; 020509D8 000056e3
	; ptr 0x0211C2B4
	ldrne    r0, [pc, #0x64]          ; 020509DC 64009f15
	add      r1, r5, #0x2b4           ; 020509E0 ad1f85e2
	cmpne    r6, r0                   ; 020509E4 00005611
	mov      r2, #0x20                ; 020509E8 2020a0e3
	bne      .loc_02050A08            ; 020509EC 0500001a
	; ptr 0x0211C2B4
	ldr      r0, [pc, #0x50]          ; 020509F0 50009fe5
	add      r1, r1, #0x2000          ; 020509F4 021a81e2
	bl       MiCpuCopy8               ; 020509F8 c0ddfeeb
	add      r0, r5, #0x2200          ; 020509FC 220c85e2
	strh     r4, [r0, #0xb2]          ; 02050A00 b24bc0e1
	b        .loc_02050A38            ; 02050A04 0b0000ea
.loc_02050A08:
	mov      r0, r6                   ; 02050A08 0600a0e1
	add      r1, r1, #0x2000          ; 02050A0C 021a81e2
	bl       MiCpuCopy8               ; 02050A10 baddfeeb
	mov      r1, #0                   ; 02050A14 0010a0e3
.loc_02050A18:
	ldrb     r0, [r6, r1]             ; 02050A18 0100d6e7
	cmp      r0, #0                   ; 02050A1C 000050e3
	beq      .loc_02050A30            ; 02050A20 0200000a
	add      r1, r1, #1               ; 02050A24 011081e2
	cmp      r1, #0x20                ; 02050A28 200051e3
	blt      .loc_02050A18            ; 02050A2C f9ffffba
.loc_02050A30:
	add      r0, r5, #0x2200          ; 02050A30 220c85e2
	strh     r1, [r0, #0xb2]          ; 02050A34 b21bc0e1
.loc_02050A38:
	add      r0, r5, #0x2000          ; 02050A38 020a85e2
	str      r4, [r0, #0x2e4]         ; 02050A3C e44280e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02050A40 f081bde8
	.word    0x0211C2AC          ; 02050A44
	.word    0x0211C2B4          ; 02050A48


Timer_02050A4C::
; General logic (not yet identified)
; arm at 0x02050A4C, 0x40 bytes, class: timer
; calls: Thunk_0204F0D4, Timer_0204E9A4, Sub_020056FC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02050A4C 38402de9
	mov      r5, r0                   ; 02050A50 0050a0e1
	bl       Thunk_0204F0D4           ; 02050A54 9ef9ffeb
	ldrh     r1, [r5]                 ; 02050A58 b010d5e1
	mov      r4, r0                   ; 02050A5C 0040a0e1
	cmp      r1, #0x12                ; 02050A60 120051e3
	popne    {r3, r4, r5, pc}         ; 02050A64 3880bd18
	ldrh     r0, [r5, #2]             ; 02050A68 b200d5e1
	strh     r0, [r4, #0x24]          ; 02050A6C b402c4e1
	ldrh     r0, [r5, #2]             ; 02050A70 b200d5e1
	cmp      r0, #0                   ; 02050A74 000050e3
	bne      .loc_02050A80            ; 02050A78 0000001a
	bl       Timer_0204E9A4           ; 02050A7C c8f7ffeb
.loc_02050A80:
	add      r0, r4, #4               ; 02050A80 040084e2
	bl       Sub_020056FC             ; 02050A84 1cd3feeb
	pop      {r3, r4, r5, pc}         ; 02050A88 3880bde8


Timer_02050A8C::
; General logic (not yet identified)
; arm at 0x02050A8C, 0x68 bytes, class: timer
; calls: Thunk_0204F0D4, Timer_0204E9A4, Sub_0204F2B8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02050A8C 70402de9
	mov      r5, r0                   ; 02050A90 0050a0e1
	bl       Thunk_0204F0D4           ; 02050A94 8ef9ffeb
	ldrh     r1, [r5]                 ; 02050A98 b010d5e1
	mov      r4, r0                   ; 02050A9C 0040a0e1
	cmp      r1, #0x12                ; 02050AA0 120051e3
	popne    {r4, r5, r6, pc}         ; 02050AA4 7080bd18
	ldrh     r0, [r5, #2]             ; 02050AA8 b200d5e1
	strh     r0, [r4, #0x24]          ; 02050AAC b402c4e1
	ldrh     r0, [r5, #2]             ; 02050AB0 b200d5e1
	cmp      r0, #0                   ; 02050AB4 000050e3
	bne      .loc_02050AC0            ; 02050AB8 0000001a
	bl       Timer_0204E9A4           ; 02050ABC b8f7ffeb
.loc_02050AC0:
	ldrh     r0, [r4, #0x24]          ; 02050AC0 b402d4e1
	mov      r5, #0                   ; 02050AC4 0050a0e3
	cmp      r0, #0                   ; 02050AC8 000050e3
	beq      .loc_02050AD4            ; 02050ACC 0000000a
	mvn      r5, #4                   ; 02050AD0 0450e0e3
.loc_02050AD4:
	ldr      r6, [r4, #0x2c]          ; 02050AD4 2c6094e5
	mov      r1, #0                   ; 02050AD8 0010a0e3
	add      r0, r4, #0xc             ; 02050ADC 0c0084e2
	str      r1, [r4, #0x2c]          ; 02050AE0 2c1084e5
	bl       Sub_0204F2B8             ; 02050AE4 f3f9ffeb
	mov      r0, r5                   ; 02050AE8 0500a0e1
	blx      r6                       ; 02050AEC 36ff2fe1
	pop      {r4, r5, r6, pc}         ; 02050AF0 7080bde8


Thunk_02050AF4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02050AF4, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 02050AF4 04109fe5
	str      r0, [r1, #0x48]          ; 02050AF8 480081e5
	bx       lr                       ; 02050AFC 1eff2fe1
	.word    0x02164F88          ; 02050B00


Sub_02050B04::
; Uses multiply instructions
; Contains a loop
; arm at 0x02050B04, 0x100 bytes
; calls: MiCpuFill8, Sub_02005764, Sub_02077044
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02050B04 f8432de9
	ldr      r1, [pc, #0xe4]          ; 02050B08 e4109fe5
	ldr      r2, [pc, #0xe0]          ; 02050B0C e0209fe5
	ldr      r1, [r1, #0x50]          ; 02050B10 501091e5
	str      r0, [r2, #0x4c]          ; 02050B14 4c0082e5
	cmp      r1, #0                   ; 02050B18 000051e3
	mov      r1, #0                   ; 02050B1C 0010a0e3
	str      r1, [r2, #0x50]          ; 02050B20 501082e5
	str      r1, [r2, #0x10]          ; 02050B24 101082e5
	str      r1, [r2, #0x2c]          ; 02050B28 2c1082e5
	str      r1, [r2, #0x70]          ; 02050B2C 701082e5
	str      r1, [r2, #0x74]          ; 02050B30 741082e5
	mov      r5, #0                   ; 02050B34 0050a0e3
	mov      r3, #1                   ; 02050B38 0130a0e3
	moveq    r3, r5                   ; 02050B3C 0530a001
	str      r1, [r2, #0x1c]          ; 02050B40 1c1082e5
	cmp      r3, #0                   ; 02050B44 000053e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02050B48 f883bd08
	ldr      r0, [pc, #0xa4]          ; 02050B4C a4009fe5
	mov      r2, #0x60                ; 02050B50 6020a0e3
	bl       MiCpuFill8               ; 02050B54 0bddfeeb
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x9c]          ; 02050B58 9c009fe5
	ldr      r4, [r0, #8]             ; 02050B5C 084090e5
	cmp      r4, #0                   ; 02050B60 000054e3
	beq      .loc_02050BB0            ; 02050B64 1100000a
.loc_02050B68:
	ldr      r1, [r4, #0xa4]          ; 02050B68 a41094e5
	cmp      r1, #0                   ; 02050B6C 000051e3
	ldrne    r0, [r1]                 ; 02050B70 00009115
	cmpne    r0, #0                   ; 02050B74 00005013
	beq      .loc_02050BA4            ; 02050B78 0900000a
	ldrb     r0, [r1, #8]             ; 02050B7C 0800d1e5
	cmp      r0, #0xa                 ; 02050B80 0a0050e3
	cmpne    r0, #0xb                 ; 02050B84 0b005013
	strbne   r5, [r1, #8]             ; 02050B88 0850c115
	ldr      r0, [r1, #4]             ; 02050B8C 040091e5
	cmp      r0, #0                   ; 02050B90 000050e3
	beq      .loc_02050BA4            ; 02050B94 0200000a
	str      r5, [r1, #4]             ; 02050B98 045081e5
	ldr      r0, [r1]                 ; 02050B9C 000091e5
	bl       Sub_02005764             ; 02050BA0 efd2feeb
.loc_02050BA4:
	ldr      r4, [r4, #0x68]          ; 02050BA4 684094e5
	cmp      r4, #0                   ; 02050BA8 000054e3
	bne      .loc_02050B68            ; 02050BAC edffff1a
.loc_02050BB0:
	ldr      r4, [pc, #0x48]          ; 02050BB0 48409fe5
	ldr      sb, [pc, #0x38]          ; 02050BB4 38909fe5
	mov      r6, #0                   ; 02050BB8 0060a0e3
	mov      r8, #0x38                ; 02050BBC 3880a0e3
.loc_02050BC0:
	mla      r7, r6, r8, r4           ; 02050BC0 964827e0
	ldrh     r0, [r7, #4]             ; 02050BC4 b400d7e1
	cmp      r0, #0                   ; 02050BC8 000050e3
	beq      .loc_02050BE0            ; 02050BCC 0300000a
	ldr      r0, [r7, #0x34]          ; 02050BD0 340097e5
	ldr      r1, [sb, #0x44]          ; 02050BD4 441099e5
	blx      r1                       ; 02050BD8 31ff2fe1
	strh     r5, [r7, #4]             ; 02050BDC b450c7e1
.loc_02050BE0:
	add      r6, r6, #1               ; 02050BE0 016086e2
	cmp      r6, #8                   ; 02050BE4 080056e3
	blt      .loc_02050BC0            ; 02050BE8 f4ffffba
	bl       Sub_02077044             ; 02050BEC 149900eb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02050BF0 f883bde8
	.word    0x02164F88          ; 02050BF4
	.word    0x021650A0          ; 02050BF8
	.word    0x0215C1E0          ; 02050BFC
	.word    0x02165780          ; 02050C00


Sub_02050C04::
; General logic (not yet identified)
; arm at 0x02050C04, 0x28 bytes
; calls: Sub_020057D4, Sub_02005934
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02050C04 08402de9
	ldr      r0, [pc, #0x18]          ; 02050C08 18009fe5
	ldr      r0, [r0, #0x24]          ; 02050C0C 240090e5
	cmp      r0, #0                   ; 02050C10 000050e3
	bne      .loc_02050C20            ; 02050C14 0100001a
	bl       Sub_020057D4             ; 02050C18 edd2feeb
	pop      {r3, pc}                 ; 02050C1C 0880bde8
.loc_02050C20:
	bl       Sub_02005934             ; 02050C20 43d3feeb
	pop      {r3, pc}                 ; 02050C24 0880bde8
	.word    0x02164F88          ; 02050C28


Thunk_02050C2C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02050C2C, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 02050C2C 1eff2fe1


Thunk_02050C30::
; Thunk/veneer: forwards control to another routine
; arm at 0x02050C30, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #1                   ; 02050C30 0100a0e3
	bx       lr                       ; 02050C34 1eff2fe1


Sub_02050C38::
; References strings: "[SDK+UBIQUITOUS:CPS]"
; Uses multiply instructions
; arm at 0x02050C38, 0x218 bytes
; calls: Thunk_02000B64, OsGetTick, Sub_0200747C, Sub_020053CC, Sub_02005764, Sub_02006BC0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02050C38 f0412de9
	sub      sp, sp, #8               ; 02050C3C 08d04de2
	mov      r4, r0                   ; 02050C40 0040a0e1
	; string "[SDK+UBIQUITOUS:CPS]"
	ldr      r0, [pc, #0x1b0]         ; 02050C44 b0019fe5
	ldr      r5, [pc, #0x1b0]         ; 02050C48 b0519fe5
	bl       Thunk_02000B64           ; 02050C4C c4bffeeb
	ldr      r1, [r4, #0x18]          ; 02050C50 181094e5
	ldr      r0, [r4, #0x14]          ; 02050C54 140094e5
	cmp      r1, #0                   ; 02050C58 000051e3
	cmpeq    r0, #0                   ; 02050C5C 00005003
	mov      r6, #0                   ; 02050C60 0060a0e3
	bne      .loc_02050C6C            ; 02050C64 0000001a
	bl       OsGetTick                ; 02050C68 73d7feeb
.loc_02050C6C:
	str      r0, [r5, #0x78]          ; 02050C6C 780085e5
	str      r1, [r5, #0x7c]          ; 02050C70 7c1085e5
	ldr      r0, [pc, #0x188]         ; 02050C74 88019fe5
	ldr      r1, [pc, #0x188]         ; 02050C78 88119fe5
	str      r0, [r5, #0x80]          ; 02050C7C 800085e5
	ldr      r0, [pc, #0x184]         ; 02050C80 84019fe5
	str      r1, [r5, #0x84]          ; 02050C84 841085e5
	str      r0, [r5, #0x88]          ; 02050C88 880085e5
	str      r6, [r5, #0x8c]          ; 02050C8C 8c6085e5
	ldr      r1, [r4, #4]             ; 02050C90 041094e5
	cmp      r1, #0                   ; 02050C94 000051e3
	ldrne    r0, [r4, #8]             ; 02050C98 08009415
	cmpne    r0, #0                   ; 02050C9C 00005013
	strne    r1, [r5, #0x14]          ; 02050CA0 14108515
	strne    r0, [r5, #0x44]          ; 02050CA4 44008515
	; func pointer
	ldreq    r0, [pc, #0x160]         ; 02050CA8 60019f05
	streq    r0, [r5, #0x14]          ; 02050CAC 14008505
	streq    r0, [r5, #0x44]          ; 02050CB0 44008505
	ldr      r0, [r4]                 ; 02050CB4 000094e5
	str      r0, [r5, #0xc]           ; 02050CB8 0c0085e5
	ldr      r0, [r4, #0x24]          ; 02050CBC 240094e5
	cmp      r0, #0                   ; 02050CC0 000050e3
	ldreq    r0, [pc, #0x148]         ; 02050CC4 48019f05
	strh     r0, [r5, #4]             ; 02050CC8 b400c5e1
	ldr      r0, [r4, #0x28]          ; 02050CCC 280094e5
	str      r0, [r5, #0x38]          ; 02050CD0 380085e5
	ldr      r0, [r4, #0x2c]          ; 02050CD4 2c0094e5
	str      r0, [r5, #0x24]          ; 02050CD8 240085e5
	ldr      r0, [r4, #0xc]           ; 02050CDC 0c0094e5
	cmp      r0, #0                   ; 02050CE0 000050e3
	; func pointer
	ldreq    r0, [pc, #0x124]         ; 02050CE4 24019f05
	str      r0, [r5, #0x28]          ; 02050CE8 280085e5
	ldr      r0, [r4, #0x10]          ; 02050CEC 100094e5
	cmp      r0, #0                   ; 02050CF0 000050e3
	; func pointer
	ldreq    r0, [pc, #0x11c]         ; 02050CF4 1c019f05
	str      r0, [r5, #0x18]          ; 02050CF8 180085e5
	ldr      r0, [r4, #0x1c]          ; 02050CFC 1c0094e5
	str      r0, [r5, #0x20]          ; 02050D00 200085e5
	ldr      r0, [r4, #0x20]          ; 02050D04 200094e5
	mov      r4, #0                   ; 02050D08 0040a0e3
	str      r0, [r5, #0x5c]          ; 02050D0C 5c0085e5
	str      r4, [r5, #0x64]          ; 02050D10 644085e5
	str      r4, [r5, #0x60]          ; 02050D14 604085e5
	ldr      r2, [r5, #0x80]          ; 02050D18 802095e5
	ldr      r0, [r5, #0x78]          ; 02050D1C 780095e5
	ldr      r1, [r5, #0x7c]          ; 02050D20 7c1095e5
	umull    r6, r3, r2, r0           ; 02050D24 926083e0
	mla      r3, r2, r1, r3           ; 02050D28 923123e0
	ldr      r1, [r5, #0x84]          ; 02050D2C 841095e5
	ldr      r2, [r5, #0x88]          ; 02050D30 882095e5
	mla      r3, r1, r0, r3           ; 02050D34 913023e0
	ldr      r1, [r5, #0x8c]          ; 02050D38 8c1095e5
	adds     r6, r2, r6               ; 02050D3C 066092e0
	ldr      r0, [pc, #0xd4]          ; 02050D40 d4009fe5
	adc      r2, r1, r3               ; 02050D44 0320a1e0
	umull    r0, r1, r2, r0           ; 02050D48 920081e0
	str      r6, [r5, #0x78]          ; 02050D4C 786085e5
	str      r2, [r5, #0x7c]          ; 02050D50 7c2085e5
	add      r1, r1, #0x400           ; 02050D54 011b81e2
	ldr      r0, [pc, #0xc0]          ; 02050D58 c0009fe5
	strh     r1, [r5, #6]             ; 02050D5C b610c5e1
	bl       Sub_0200747C             ; 02050D60 c5d9feeb
	strb     r4, [r5, #1]             ; 02050D64 0140c5e5
	mov      r8, #0x800               ; 02050D68 028ba0e3
	ldr      r7, [pc, #0xb0]          ; 02050D6C b0709fe5
	; ptr 0x02150068
	ldr      r5, [pc, #0xb0]          ; 02050D70 b0509fe5
	str      r8, [sp]                 ; 02050D74 00808de5
	ldr      r2, [r5]                 ; 02050D78 002095e5
	; func pointer
	ldr      r1, [pc, #0xa8]          ; 02050D7C a8109fe5
	str      r2, [sp, #4]             ; 02050D80 04208de5
	ldr      r3, [pc, #0xa4]          ; 02050D84 a4309fe5
	mov      r0, r7                   ; 02050D88 0700a0e1
	mov      r2, r4                   ; 02050D8C 0420a0e1
	bl       Sub_020053CC             ; 02050D90 8dd1feeb
	str      r8, [sp]                 ; 02050D94 00808de5
	ldr      r0, [r5]                 ; 02050D98 000095e5
	ldr      r6, [pc, #0x90]          ; 02050D9C 90609fe5
	str      r0, [sp, #4]             ; 02050DA0 04008de5
	; func pointer
	ldr      r1, [pc, #0x8c]          ; 02050DA4 8c109fe5
	ldr      r3, [pc, #0x8c]          ; 02050DA8 8c309fe5
	mov      r0, r6                   ; 02050DAC 0600a0e1
	mov      r2, r4                   ; 02050DB0 0420a0e1
	bl       Sub_020053CC             ; 02050DB4 84d1feeb
	mov      r0, r7                   ; 02050DB8 0700a0e1
	bl       Sub_02005764             ; 02050DBC 68d2feeb
	mov      r0, r6                   ; 02050DC0 0600a0e1
	bl       Sub_02005764             ; 02050DC4 66d2feeb
	ldr      r0, [pc, #0x70]          ; 02050DC8 70009fe5
	bl       Sub_02006BC0             ; 02050DCC 7bd7feeb
	str      r8, [sp]                 ; 02050DD0 00808de5
	ldr      r0, [r5]                 ; 02050DD4 000095e5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 02050DD8 64109fe5
	sub      r0, r0, #1               ; 02050DDC 010040e2
	str      r0, [sp, #4]             ; 02050DE0 04008de5
	ldr      r0, [pc, #0x5c]          ; 02050DE4 5c009fe5
	ldr      r3, [pc, #0x5c]          ; 02050DE8 5c309fe5
	mov      r2, r4                   ; 02050DEC 0420a0e1
	bl       Sub_020053CC             ; 02050DF0 75d1feeb
	add      sp, sp, #8               ; 02050DF4 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02050DF8 f081bde8
	; ptr to string "[SDK+UBIQUITOUS:CPS]"
	.word    0x02000BC4          ; 02050DFC
	.word    0x02164F88          ; 02050E00
	.word    0x6C078965          ; 02050E04
	.word    0x5D588B65          ; 02050E08
	.word    0x00269EC3          ; 02050E0C
	; func pointer -> Thunk_02050C2C
	.word    0x02050C2C          ; 02050E10
	.word    0x000005B4          ; 02050E14
	; func pointer -> Thunk_02050C30
	.word    0x02050C30          ; 02050E18
	.word    0x00000F88          ; 02050E1C
	.word    0x02164FF0          ; 02050E20
	.word    0x021653C0          ; 02050E24
	.word    0x02150068          ; 02050E28
	; func pointer -> Timer_0205412C
	.word    0x0205412C          ; 02050E2C
	.word    0x02167140          ; 02050E30
	.word    0x02165300          ; 02050E34
	; func pointer -> Sub_02054EA8
	.word    0x02054EA8          ; 02050E38
	.word    0x02166940          ; 02050E3C
	.word    0x02165018          ; 02050E40
	; func pointer -> Sub_020553DC
	.word    0x020553DC          ; 02050E44
	.word    0x02165240          ; 02050E48
	.word    0x02166140          ; 02050E4C


Sub_02050E50::
; General logic (not yet identified)
; arm at 0x02050E50, 0x54 bytes
; calls: OsDisableIrq, Sub_02005698, Sub_02005764, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02050E50 70402de9
	bl       OsDisableIrq             ; 02050E54 26d9feeb
	ldr      r4, [pc, #0x3c]          ; 02050E58 3c409fe5
	mov      r5, r0                   ; 02050E5C 0050a0e1
	mov      r0, r4                   ; 02050E60 0400a0e1
	bl       Sub_02005698             ; 02050E64 0bd2feeb
	movs     r6, r0                   ; 02050E68 0060b0e1
	ldreq    r1, [pc, #0x2c]          ; 02050E6C 2c109f05
	ldreq    r0, [r1, #0x58]          ; 02050E70 58009105
	cmpeq    r0, #0                   ; 02050E74 00005003
	bne      .loc_02050E8C            ; 02050E78 0300001a
	mov      r2, #1                   ; 02050E7C 0120a0e3
	mov      r0, r4                   ; 02050E80 0400a0e1
	str      r2, [r1, #0x58]          ; 02050E84 582081e5
	bl       Sub_02005764             ; 02050E88 35d2feeb
.loc_02050E8C:
	mov      r0, r5                   ; 02050E8C 0500a0e1
	bl       OsRestoreIrq             ; 02050E90 1cd9feeb
	mov      r0, r6                   ; 02050E94 0600a0e1
	pop      {r4, r5, r6, pc}         ; 02050E98 7080bde8
	.word    0x02165300          ; 02050E9C
	.word    0x02164F88          ; 02050EA0


Thunk_02050EA4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02050EA4, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 02050EA4 04109fe5
	str      r0, [r1, #0x34]          ; 02050EA8 340081e5
	bx       lr                       ; 02050EAC 1eff2fe1
	.word    0x02164F88          ; 02050EB0


Sub_02050EB4::
; General logic (not yet identified)
; arm at 0x02050EB4, 0x88 bytes
; calls: Sub_02050E50, Sub_0200565C, Sub_020055C8, Timer_02006D64, OsDisableIrq, Sub_02005698, Sub_02005764, OsRestoreIrq ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02050EB4 38402de9
	bl       Sub_02050E50             ; 02050EB8 e4ffffeb
	ldr      r0, [pc, #0x64]          ; 02050EBC 64009fe5
	bl       Sub_0200565C             ; 02050EC0 e5d1feeb
	ldr      r0, [pc, #0x60]          ; 02050EC4 60009fe5
	bl       Sub_020055C8             ; 02050EC8 bed1feeb
	ldr      r0, [pc, #0x5c]          ; 02050ECC 5c009fe5
	bl       Timer_02006D64           ; 02050ED0 a3d7feeb
	bl       OsDisableIrq             ; 02050ED4 06d9feeb
	ldr      r4, [pc, #0x54]          ; 02050ED8 54409fe5
	mov      r5, r0                   ; 02050EDC 0050a0e1
	mov      r0, r4                   ; 02050EE0 0400a0e1
	bl       Sub_02005698             ; 02050EE4 ebd1feeb
	cmp      r0, #0                   ; 02050EE8 000050e3
	bne      .loc_02050EF8            ; 02050EEC 0100001a
	mov      r0, r4                   ; 02050EF0 0400a0e1
	bl       Sub_02005764             ; 02050EF4 1ad2feeb
.loc_02050EF8:
	mov      r0, r5                   ; 02050EF8 0500a0e1
	bl       OsRestoreIrq             ; 02050EFC 01d9feeb
	ldr      r0, [pc, #0x2c]          ; 02050F00 2c009fe5
	bl       Sub_0200565C             ; 02050F04 d4d1feeb
	mov      r5, #0                   ; 02050F08 0050a0e3
	ldr      r4, [pc, #0x24]          ; 02050F0C 24409fe5
	mov      r0, r5                   ; 02050F10 0500a0e1
	str      r5, [r4, #0x54]          ; 02050F14 545084e5
	bl       Sub_02050B04             ; 02050F18 f9feffeb
	str      r5, [r4, #0x20]          ; 02050F1C 205084e5
	str      r5, [r4, #0x5c]          ; 02050F20 5c5084e5
	pop      {r3, r4, r5, pc}         ; 02050F24 3880bde8
	.word    0x02165300          ; 02050F28
	.word    0x021653C0          ; 02050F2C
	.word    0x02165018          ; 02050F30
	.word    0x02165240          ; 02050F34
	.word    0x02164F88          ; 02050F38


Sub_02050F3C::
; General logic (not yet identified)
; arm at 0x02050F3C, 0x38 bytes
; calls: Sub_02005884
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02050F3C 10402de9
	mov      r4, r0                   ; 02050F40 0040a0e1
	; ptr 0x02150068
	ldr      r2, [pc, #0x1c]          ; 02050F44 1c209fe5
	ldr      r0, [pc, #0x1c]          ; 02050F48 1c009fe5
	mov      r1, r4                   ; 02050F4C 0410a0e1
	str      r4, [r2]                 ; 02050F50 004082e5
	bl       Sub_02005884             ; 02050F54 4ad2feeb
	ldr      r0, [pc, #0x10]          ; 02050F58 10009fe5
	mov      r1, r4                   ; 02050F5C 0410a0e1
	bl       Sub_02005884             ; 02050F60 47d2feeb
	pop      {r4, pc}                 ; 02050F64 1080bde8
	.word    0x02150068          ; 02050F68
	.word    0x021653C0          ; 02050F6C
	.word    0x02165300          ; 02050F70


Sub_02050F74::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02050F74, 0x108 bytes
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 02050F74 10402de9
	ands     lr, r0, #3               ; 02050F78 03e010e2
	mov      r4, #0                   ; 02050F7C 0040a0e3
	beq      .loc_02050FE4            ; 02050F80 1700000a
	bic      r3, r0, #3               ; 02050F84 0330c0e3
	cmp      lr, #1                   ; 02050F88 01005ee3
	add      r0, r3, #4               ; 02050F8C 040083e2
	ldr      ip, [r3]                 ; 02050F90 00c093e5
	beq      .loc_02050FA4            ; 02050F94 0200000a
	cmp      lr, #2                   ; 02050F98 02005ee3
	beq      .loc_02050FBC            ; 02050F9C 0600000a
	b        .loc_02050FD8            ; 02050FA0 0c0000ea
.loc_02050FA4:
	cmp      r1, #3                   ; 02050FA4 030051e3
	bic      r3, ip, #0xff            ; 02050FA8 ff30cce3
	addlo    r1, r1, #1               ; 02050FAC 01108132
	blo      .loc_02051018            ; 02050FB0 1800003a
	sub      r1, r1, #3               ; 02050FB4 031041e2
	b        .loc_02050FE0            ; 02050FB8 080000ea
.loc_02050FBC:
	sub      r3, r4, #0x10000         ; 02050FBC 013844e2
	cmp      r1, #2                   ; 02050FC0 020051e3
	and      r3, ip, r3               ; 02050FC4 03300ce0
	addlo    r1, r1, #2               ; 02050FC8 02108132
	blo      .loc_02051018            ; 02050FCC 1100003a
	sub      r1, r1, #2               ; 02050FD0 021041e2
	b        .loc_02050FE0            ; 02050FD4 010000ea
.loc_02050FD8:
	and      r3, ip, #0xff000000      ; 02050FD8 ff340ce2
	sub      r1, r1, #1               ; 02050FDC 011041e2
.loc_02050FE0:
	mov      r4, r3                   ; 02050FE0 0340a0e1
.loc_02050FE4:
	cmp      r1, #4                   ; 02050FE4 040051e3
	blo      .loc_0205100C            ; 02050FE8 0700003a
.loc_02050FEC:
	ldr      r3, [r0]                 ; 02050FEC 003090e5
	sub      r1, r1, #4               ; 02050FF0 041041e2
	add      r4, r4, r3               ; 02050FF4 034084e0
	cmp      r4, r3                   ; 02050FF8 030054e1
	addlo    r4, r4, #1               ; 02050FFC 01408432
	cmp      r1, #4                   ; 02051000 040051e3
	add      r0, r0, #4               ; 02051004 040080e2
	bhs      .loc_02050FEC            ; 02051008 f7ffff2a
.loc_0205100C:
	cmp      r1, #0                   ; 0205100C 000051e3
	beq      .loc_02051040            ; 02051010 0a00000a
	ldr      r3, [r0]                 ; 02051014 003090e5
.loc_02051018:
	cmp      r1, #1                   ; 02051018 010051e3
	andeq    r3, r3, #0xff            ; 0205101C ff300302
	beq      .loc_02051034            ; 02051020 0300000a
	cmp      r1, #2                   ; 02051024 020051e3
	lsleq    r0, r3, #0x10            ; 02051028 0308a001
	lsreq    r3, r0, #0x10            ; 0205102C 2038a001
	bicne    r3, r3, #0xff000000      ; 02051030 ff34c313
.loc_02051034:
	add      r4, r4, r3               ; 02051034 034084e0
	cmp      r4, r3                   ; 02051038 030054e1
	addlo    r4, r4, #1               ; 0205103C 01408432
.loc_02051040:
	lsl      r0, r4, #0x10            ; 02051040 0408a0e1
	lsr      r1, r4, #0x10            ; 02051044 2418a0e1
	add      r1, r1, r0, lsr #16      ; 02051048 201881e0
	lsl      r0, r1, #0x10            ; 0205104C 0108a0e1
	lsr      r1, r1, #0x10            ; 02051050 2118a0e1
	add      r1, r1, r0, lsr #16      ; 02051054 201881e0
	tst      lr, #1                   ; 02051058 01001ee3
	lsleq    r0, r1, #8               ; 0205105C 0104a001
	andeq    r0, r0, #0xff00          ; 02051060 ff0c0002
	addeq    r1, r0, r1, lsr #8       ; 02051064 21148000
	add      r1, r1, r2               ; 02051068 021081e0
	lsl      r0, r1, #0x10            ; 0205106C 0108a0e1
	lsr      r1, r1, #0x10            ; 02051070 2118a0e1
	add      r0, r1, r0, lsr #16      ; 02051074 200881e0
	pop      {r4, pc}                 ; 02051078 1080bde8


Sub_0205107C::
; Leaf function (calls nothing)
; arm at 0x0205107C, 0x14 bytes
; called from 4 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 0205107C 08109fe5
	eors     r0, r0, r1               ; 02051080 010030e0
	moveq    r0, r1                   ; 02051084 0100a001
	bx       lr                       ; 02051088 1eff2fe1
	.word    0x0000FFFF          ; 0205108C


Sub_02051090::
; General logic (not yet identified)
; arm at 0x02051090, 0x1C bytes
; calls: Sub_02050F74, Sub_0205107C
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02051090 08402de9
	mov      r2, #0                   ; 02051094 0020a0e3
	bl       Sub_02050F74             ; 02051098 b5ffffeb
	lsl      r0, r0, #0x10            ; 0205109C 0008a0e1
	lsr      r0, r0, #0x10            ; 020510A0 2008a0e1
	bl       Sub_0205107C             ; 020510A4 f4ffffeb
	pop      {r3, pc}                 ; 020510A8 0880bde8


Sub_020510AC::
; General logic (not yet identified)
; arm at 0x020510AC, 0x50 bytes
; calls: Sub_02050F74
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020510AC 38402de9
	mov      r4, r2                   ; 020510B0 0240a0e1
	mov      r2, r3                   ; 020510B4 0320a0e1
	mov      r5, r1                   ; 020510B8 0150a0e1
	bl       Sub_02050F74             ; 020510BC acffffeb
	mov      r2, r0                   ; 020510C0 0020a0e1
	add      r0, r4, #0xc             ; 020510C4 0c0084e2
	mov      r1, #8                   ; 020510C8 0810a0e3
	bl       Sub_02050F74             ; 020510CC a8ffffeb
	add      r1, r0, r5               ; 020510D0 051080e0
	tst      r1, #0x10000             ; 020510D4 010811e3
	addne    r0, r1, #1               ; 020510D8 01008112
	lslne    r0, r0, #0x10            ; 020510DC 0008a011
	lsrne    r1, r0, #0x10            ; 020510E0 2018a011
	ldr      r0, [pc, #0xc]           ; 020510E4 0c009fe5
	cmp      r1, r0                   ; 020510E8 000051e1
	movne    r0, #1                   ; 020510EC 0100a013
	moveq    r0, #0                   ; 020510F0 0000a003
	pop      {r3, r4, r5, pc}         ; 020510F4 3880bde8
	.word    0x0000FFFF          ; 020510F8


Sub_020510FC::
; Leaf function (calls nothing)
; arm at 0x020510FC, 0x40 bytes
; called from 3 known site(s)
	.arm
	mov      ip, #1                   ; 020510FC 01c0a0e3
	sub      r1, ip, #2               ; 02051100 02104ce2
	cmp      r0, r1                   ; 02051104 010050e1
	subne    r1, ip, #0x81000000      ; 02051108 81144c12
	cmpne    r0, r1                   ; 0205110C 01005011
	beq      .loc_02051130            ; 02051110 0600000a
	ldr      r1, [pc, #0x1c]          ; 02051114 1c109fe5
	ldr      r3, [r1, #0x10]          ; 02051118 103091e5
	ldr      r1, [r1, #0x50]          ; 0205111C 501091e5
	and      r2, r0, r3               ; 02051120 032000e0
	and      r0, r1, r3               ; 02051124 030001e0
	cmp      r2, r0                   ; 02051128 000052e1
	movne    ip, #0                   ; 0205112C 00c0a013
.loc_02051130:
	mov      r0, ip                   ; 02051130 0c00a0e1
	bx       lr                       ; 02051134 1eff2fe1
	.word    0x02164F88          ; 02051138


Sub_0205113C::
; General logic (not yet identified)
; arm at 0x0205113C, 0x24 bytes
; calls: Sub_020510FC
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 0205113C 10402de9
	mov      r4, r0                   ; 02051140 0040a0e1
	bl       Sub_020510FC             ; 02051144 ecffffeb
	cmp      r0, #0                   ; 02051148 000050e3
	ldreq    r0, [pc, #8]             ; 0205114C 08009f05
	ldreq    r4, [r0, #0x2c]          ; 02051150 2c409005
	mov      r0, r4                   ; 02051154 0400a0e1
	pop      {r4, pc}                 ; 02051158 1080bde8
	.word    0x02164F88          ; 0205115C


Sub_02051160::
; General logic (not yet identified)
; arm at 0x02051160, 0x3C bytes
; calls: Sub_020510FC
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02051160 38402de9
	mov      r5, r0                   ; 02051164 0050a0e1
	mov      r4, #0                   ; 02051168 0040a0e3
	bl       Sub_020510FC             ; 0205116C e2ffffeb
	cmp      r0, #0                   ; 02051170 000050e3
	beq      .loc_02051190            ; 02051174 0500000a
	ldr      r0, [pc, #0x18]          ; 02051178 18009fe5
	ldr      r0, [r0, #0x10]          ; 0205117C 100090e5
	mvn      r1, r0                   ; 02051180 0010e0e1
	and      r0, r1, r5               ; 02051184 050001e0
	cmp      r1, r0                   ; 02051188 000051e1
	moveq    r4, #1                   ; 0205118C 0140a003
.loc_02051190:
	mov      r0, r4                   ; 02051190 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02051194 3880bde8
	.word    0x02164F88          ; 02051198


Sub_0205119C::
; Leaf function (calls nothing)
; arm at 0x0205119C, 0x14 bytes
; called from 6 known site(s)
	.arm
	and      r0, r0, #0xf0000000      ; 0205119C 0f0200e2
	cmp      r0, #0xe0000000          ; 020511A0 0e0250e3
	moveq    r0, #1                   ; 020511A4 0100a003
	movne    r0, #0                   ; 020511A8 0000a013
	bx       lr                       ; 020511AC 1eff2fe1


Sub_020511B0::
; General logic (not yet identified)
; arm at 0x020511B0, 0x80 bytes
; calls: Sub_02051160, Sub_0205119C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020511B0 70402de9
	ldr      r1, [pc, #0x6c]          ; 020511B4 6c109fe5
	mov      r4, #1                   ; 020511B8 0140a0e3
	ldr      r1, [r1, #0x50]          ; 020511BC 501091e5
	mov      r6, r0                   ; 020511C0 0060a0e1
	cmp      r1, #0                   ; 020511C4 000051e3
	mov      r0, r4                   ; 020511C8 0400a0e1
	cmpne    r6, r1                   ; 020511CC 01005611
	movne    r0, #0                   ; 020511D0 0000a013
	mov      r5, r4                   ; 020511D4 0450a0e1
	mov      r2, r4                   ; 020511D8 0420a0e1
	cmp      r0, #0                   ; 020511DC 000050e3
	bne      .loc_020511F0            ; 020511E0 0200001a
	ldr      r0, [pc, #0x40]          ; 020511E4 40009fe5
	cmp      r6, r0                   ; 020511E8 000056e1
	movne    r2, #0                   ; 020511EC 0020a013
.loc_020511F0:
	cmp      r2, #0                   ; 020511F0 000052e3
	bne      .loc_02051208            ; 020511F4 0300001a
	mov      r0, r6                   ; 020511F8 0600a0e1
	bl       Sub_02051160             ; 020511FC d7ffffeb
	cmp      r0, #0                   ; 02051200 000050e3
	moveq    r5, #0                   ; 02051204 0050a003
.loc_02051208:
	cmp      r5, #0                   ; 02051208 000055e3
	bne      .loc_02051220            ; 0205120C 0300001a
	mov      r0, r6                   ; 02051210 0600a0e1
	bl       Sub_0205119C             ; 02051214 e0ffffeb
	cmp      r0, #0                   ; 02051218 000050e3
	moveq    r4, #0                   ; 0205121C 0040a003
.loc_02051220:
	mov      r0, r4                   ; 02051220 0400a0e1
	pop      {r4, r5, r6, pc}         ; 02051224 7080bde8
	.word    0x02164F88          ; 02051228
	.word    0x7F000001          ; 0205122C


Strlen_02051230::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02051230, 0x2C bytes, class: strlen
; called from 2 known site(s)
	.arm
	mov      ip, #0                   ; 02051230 00c0a0e3
.loc_02051234:
	ldrh     r3, [r0], #2             ; 02051234 b230d0e0
	ldrh     r2, [r1], #2             ; 02051238 b220d1e0
	cmp      r3, r2                   ; 0205123C 020053e1
	movne    r0, #1                   ; 02051240 0100a013
	bxne     lr                       ; 02051244 1eff2f11
	add      ip, ip, #1               ; 02051248 01c08ce2
	cmp      ip, #3                   ; 0205124C 03005ce3
	blt      .loc_02051234            ; 02051250 f7ffffba
	mov      r0, #0                   ; 02051254 0000a0e3
	bx       lr                       ; 02051258 1eff2fe1


Sub_0205125C::
; General logic (not yet identified)
; arm at 0x0205125C, 0x5C bytes
; calls: Sub_02008260, Sub_0204F1A0
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205125C f8402de9
	mov      r7, r0                   ; 02051260 0070a0e1
	mov      r6, r1                   ; 02051264 0160a0e1
	mov      r5, r2                   ; 02051268 0250a0e1
	; ptr 0x02150090
	ldr      r0, [pc, #0x3c]          ; 0205126C 3c009fe5
	add      r1, r7, #6               ; 02051270 061087e2
	mov      r2, #6                   ; 02051274 0620a0e3
	mov      r4, r3                   ; 02051278 0340a0e1
	bl       Sub_02008260             ; 0205127C f7dbfeeb
	mov      r0, r7                   ; 02051280 0700a0e1
	mov      r3, r5                   ; 02051284 0530a0e1
	add      r1, r7, #6               ; 02051288 061087e2
	sub      r2, r6, #6               ; 0205128C 062046e2
	str      r4, [sp]                 ; 02051290 00408de5
	bl       Sub_0204F1A0             ; 02051294 c1f7ffeb
	cmp      r0, #0                   ; 02051298 000050e3
	mov      r1, #1                   ; 0205129C 0110a0e3
	ldr      r0, [pc, #0xc]           ; 020512A0 0c009fe5
	movge    r1, #0                   ; 020512A4 0010a0a3
	strb     r1, [r0]                 ; 020512A8 0010c0e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020512AC f880bde8
	.word    0x02150090          ; 020512B0
	.word    0x02164F88          ; 020512B4


Sub_020512B8::
; General logic (not yet identified)
; arm at 0x020512B8, 0x1E4 bytes
; calls: Sub_02008260
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020512B8 f8432de9
	ldr      ip, [pc, #0x1cc]         ; 020512BC ccc19fe5
	mov      r6, r0                   ; 020512C0 0060a0e1
	ldr      r7, [ip, #0x20]          ; 020512C4 20709ce5
	mov      r5, r2                   ; 020512C8 0250a0e1
	cmp      r7, #0                   ; 020512CC 000057e3
	ldrne    r0, [ip, #0x5c]          ; 020512D0 5c009c15
	mov      r4, r3                   ; 020512D4 0340a0e1
	cmpne    r0, #0                   ; 020512D8 00005013
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020512DC f883bd08
	ldr      r0, [sp, #0x24]          ; 020512E0 24009de5
	add      r0, r4, r0               ; 020512E4 000084e0
	cmp      r0, #8                   ; 020512E8 080050e3
	poplo    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020512EC f883bd38
	ldr      r2, [pc, #0x19c]         ; 020512F0 9c219fe5
	cmp      r0, r2                   ; 020512F4 020050e1
	pophi    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020512F8 f883bd88
	; ptr 0x02150090
	ldr      r2, [pc, #0x194]         ; 020512FC 94219fe5
	ldrb     r8, [r5]                 ; 02051300 0080d5e5
	ldrb     r3, [r2]                 ; 02051304 0030d2e5
	cmp      r8, r3                   ; 02051308 030058e1
	ldrbeq   r8, [r5, #1]             ; 0205130C 0180d505
	ldrbeq   r3, [r2, #1]             ; 02051310 0130d205
	cmpeq    r8, r3                   ; 02051314 03005801
	ldrbeq   r3, [r5, #2]             ; 02051318 0230d505
	ldrbeq   r2, [r2, #2]             ; 0205131C 0220d205
	cmpeq    r3, r2                   ; 02051320 02005301
	ldrbeq   r2, [r5, #6]             ; 02051324 0620d505
	cmpeq    r2, #8                   ; 02051328 08005203
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0205132C f883bd18
	ldrb     r2, [r5, #7]             ; 02051330 0720d5e5
	cmp      r2, #0                   ; 02051334 000052e3
	beq      .loc_02051344            ; 02051338 0100000a
	cmp      r2, #6                   ; 0205133C 060052e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02051340 f883bd18
.loc_02051344:
	add      r0, r0, #9               ; 02051344 090080e2
	bic      r0, r0, #1               ; 02051348 0100c0e3
	ldr      sb, [ip, #0x60]          ; 0205134C 60909ce5
	ldr      r8, [ip, #0x60]          ; 02051350 60809ce5
	ldr      r3, [ip, #0x64]          ; 02051354 64309ce5
	lsl      r0, r0, #0x10            ; 02051358 0008a0e1
	cmp      r8, r3                   ; 0205135C 030058e1
	lsr      r2, r0, #0x10            ; 02051360 2028a0e1
	add      r8, sb, r0, lsr #16      ; 02051364 208889e0
	bhs      .loc_02051378            ; 02051368 0200002a
	ldr      r0, [ip, #0x64]          ; 0205136C 64009ce5
	cmp      r0, r8                   ; 02051370 080050e1
	popls    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02051374 f883bd98
.loc_02051378:
	ldr      r0, [pc, #0x110]         ; 02051378 10019fe5
	ldr      r3, [r0, #0x5c]          ; 0205137C 5c3090e5
	cmp      r8, r3                   ; 02051380 030058e1
	bne      .loc_0205139C            ; 02051384 0400001a
	ldr      r3, [r0, #0x64]          ; 02051388 643090e5
	mov      r8, #0                   ; 0205138C 0080a0e3
	cmp      r3, #0                   ; 02051390 000053e3
	bne      .loc_020513B8            ; 02051394 0700001a
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02051398 f883bde8
.loc_0205139C:
	ldr      r3, [r0, #0x5c]          ; 0205139C 5c3090e5
	cmp      r8, r3                   ; 020513A0 030058e1
	bls      .loc_020513B8            ; 020513A4 0300009a
	ldr      r3, [r0, #0x64]          ; 020513A8 643090e5
	mov      r8, r2                   ; 020513AC 0280a0e1
	cmp      r3, r2                   ; 020513B0 020053e1
	popls    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020513B4 f883bd98
.loc_020513B8:
	ldr      sb, [r0, #0x60]          ; 020513B8 609090e5
	ldr      r3, [r0, #0x5c]          ; 020513BC 5c3090e5
	add      sb, sb, r2               ; 020513C0 029089e0
	cmp      sb, r3                   ; 020513C4 030059e1
	bls      .loc_020513F4            ; 020513C8 0900009a
	ldr      sb, [r0, #0x5c]          ; 020513CC 5c9090e5
	ldr      r3, [r0, #0x60]          ; 020513D0 603090e5
	sub      r3, sb, r3               ; 020513D4 033049e0
	cmp      r3, #2                   ; 020513D8 020053e3
	ldrhs    r0, [r0, #0x60]          ; 020513DC 60009025
	movhs    r3, #0                   ; 020513E0 0030a023
	strhhs   r3, [r7, r0]             ; 020513E4 b0308721
	ldr      r0, [pc, #0xa0]          ; 020513E8 a0009fe5
	mov      r3, #0                   ; 020513EC 0030a0e3
	str      r3, [r0, #0x60]          ; 020513F0 603080e5
.loc_020513F4:
	ldr      sb, [pc, #0x94]          ; 020513F4 94909fe5
	mov      r0, r1                   ; 020513F8 0100a0e1
	ldr      ip, [sb, #0x20]          ; 020513FC 20c099e5
	ldr      r3, [sb, #0x60]          ; 02051400 603099e5
	mov      r7, #6                   ; 02051404 0670a0e3
	strh     r2, [ip, r3]             ; 02051408 b3208ce1
	ldr      r3, [sb, #0x20]          ; 0205140C 203099e5
	ldr      r1, [sb, #0x60]          ; 02051410 601099e5
	mov      r2, r7                   ; 02051414 0720a0e1
	add      r1, r3, r1               ; 02051418 011083e0
	add      r1, r1, #2               ; 0205141C 021081e2
	bl       Sub_02008260             ; 02051420 8edbfeeb
	ldr      r2, [sb, #0x20]          ; 02051424 202099e5
	ldr      r1, [sb, #0x60]          ; 02051428 601099e5
	mov      r0, r6                   ; 0205142C 0600a0e1
	add      r1, r2, r1               ; 02051430 011082e0
	mov      r2, r7                   ; 02051434 0720a0e1
	add      r1, r1, #8               ; 02051438 081081e2
	bl       Sub_02008260             ; 0205143C 87dbfeeb
	ldr      r2, [sb, #0x20]          ; 02051440 202099e5
	ldr      r1, [sb, #0x60]          ; 02051444 601099e5
	add      r0, r5, #6               ; 02051448 060085e2
	add      r1, r2, r1               ; 0205144C 011082e0
	add      r1, r1, #0xe             ; 02051450 0e1081e2
	sub      r2, r4, #6               ; 02051454 062044e2
	bl       Sub_02008260             ; 02051458 80dbfeeb
	ldr      r0, [sp, #0x20]          ; 0205145C 20009de5
	cmp      r0, #0                   ; 02051460 000050e3
	ldrne    r2, [sp, #0x24]          ; 02051464 24209d15
	cmpne    r2, #0                   ; 02051468 00005213
	beq      .loc_02051488            ; 0205146C 0500000a
	ldr      r3, [sb, #0x20]          ; 02051470 203099e5
	ldr      r1, [sb, #0x60]          ; 02051474 601099e5
	add      r1, r3, r1               ; 02051478 011083e0
	add      r1, r1, #8               ; 0205147C 081081e2
	add      r1, r1, r4               ; 02051480 041081e0
	bl       Sub_02008260             ; 02051484 75dbfeeb
.loc_02051488:
	str      r8, [sb, #0x60]          ; 02051488 608089e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0205148C f883bde8
	.word    0x02164F88          ; 02051490
	.word    0x000005E4          ; 02051494
	.word    0x02150090          ; 02051498


Sub_0205149C::
; General logic (not yet identified)
; arm at 0x0205149C, 0x54 bytes
; calls: Sub_020512B8, Sub_02005698, Sub_02005764
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0205149C 10402de9
	sub      sp, sp, #8               ; 020514A0 08d04de2
	mov      r4, #0                   ; 020514A4 0040a0e3
	str      r4, [sp]                 ; 020514A8 00408de5
	str      r4, [sp, #4]             ; 020514AC 04408de5
	bl       Sub_020512B8             ; 020514B0 80ffffeb
	ldr      r4, [pc, #0x30]          ; 020514B4 30409fe5
	ldr      r0, [r4, #0x54]          ; 020514B8 540094e5
	cmp      r0, #0                   ; 020514BC 000050e3
	addeq    sp, sp, #8               ; 020514C0 08d08d02
	popeq    {r4, pc}                 ; 020514C4 1080bd08
	ldr      r0, [r4, #0x54]          ; 020514C8 540094e5
	bl       Sub_02005698             ; 020514CC 71d0feeb
	cmp      r0, #0                   ; 020514D0 000050e3
	addne    sp, sp, #8               ; 020514D4 08d08d12
	popne    {r4, pc}                 ; 020514D8 1080bd18
	ldr      r0, [r4, #0x54]          ; 020514DC 540094e5
	bl       Sub_02005764             ; 020514E0 9fd0feeb
	add      sp, sp, #8               ; 020514E4 08d08de2
	pop      {r4, pc}                 ; 020514E8 1080bde8
	.word    0x02164F88          ; 020514EC


Sub_020514F0::
; Contains a loop
; arm at 0x020514F0, 0xCC bytes
; calls: OsDisableIrq, Sub_020056AC, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020514F0 f8412de9
	sub      sp, sp, #4               ; 020514F4 04d04de2
	mov      r5, r0                   ; 020514F8 0050a0e1
	bl       OsDisableIrq             ; 020514FC 7cd7feeb
	ldr      r7, [pc, #0xac]          ; 02051500 ac709fe5
	mov      r4, r0                   ; 02051504 0040a0e1
	ldr      r1, [r7, #0x64]          ; 02051508 641097e5
	ldr      r0, [r7, #0x60]          ; 0205150C 600097e5
	cmp      r1, r0                   ; 02051510 000051e1
	bne      .loc_0205154C            ; 02051514 0c00001a
	; ptr 0x0215C1E0
	ldr      r6, [pc, #0x98]          ; 02051518 98609fe5
	mov      r8, #0                   ; 0205151C 0080a0e3
.loc_02051520:
	ldr      r1, [r6, #4]             ; 02051520 041096e5
	mov      r0, r8                   ; 02051524 0800a0e1
	str      r1, [sp]                 ; 02051528 00108de5
	ldr      r1, [sp]                 ; 0205152C 00109de5
	str      r1, [r7, #0x54]          ; 02051530 541087e5
	bl       Sub_020056AC             ; 02051534 5cd0feeb
	str      r8, [r7, #0x54]          ; 02051538 548087e5
	ldr      r1, [r7, #0x64]          ; 0205153C 641097e5
	ldr      r0, [r7, #0x60]          ; 02051540 600097e5
	cmp      r1, r0                   ; 02051544 000051e1
	beq      .loc_02051520            ; 02051548 f4ffff0a
.loc_0205154C:
	mov      r0, r4                   ; 0205154C 0400a0e1
	bl       OsRestoreIrq             ; 02051550 6cd7feeb
	ldr      r0, [pc, #0x58]          ; 02051554 58009fe5
	mov      r3, #0                   ; 02051558 0030a0e3
	ldr      r6, [r0, #0x20]          ; 0205155C 206090e5
	mov      r1, r3                   ; 02051560 0310a0e1
.loc_02051564:
	ldr      r4, [r0, #0x5c]          ; 02051564 5c4090e5
	ldr      r2, [r0, #0x64]          ; 02051568 642090e5
	sub      r2, r4, r2               ; 0205156C 022044e0
	cmp      r2, #2                   ; 02051570 020052e3
	strlo    r3, [r0, #0x64]          ; 02051574 64308035
	ldr      r2, [r0, #0x64]          ; 02051578 642090e5
	ldrh     r2, [r6, r2]             ; 0205157C b22096e1
	cmp      r2, #0                   ; 02051580 000052e3
	streq    r1, [r0, #0x64]          ; 02051584 64108005
	cmp      r2, #0                   ; 02051588 000052e3
	beq      .loc_02051564            ; 0205158C f4ffff0a
	sub      r1, r2, #2               ; 02051590 021042e2
	ldr      r0, [pc, #0x18]          ; 02051594 18009fe5
	str      r1, [r5]                 ; 02051598 001085e5
	ldr      r1, [r0, #0x20]          ; 0205159C 201090e5
	ldr      r0, [r0, #0x64]          ; 020515A0 640090e5
	add      r0, r1, r0               ; 020515A4 000081e0
	add      r0, r0, #2               ; 020515A8 020080e2
	add      sp, sp, #4               ; 020515AC 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020515B0 f881bde8
	.word    0x02164F88          ; 020515B4
	.word    0x0215C1E0          ; 020515B8


Sub_020515BC::
; General logic (not yet identified)
; arm at 0x020515BC, 0x44 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020515BC 08402de9
	bl       OsDisableIrq             ; 020515C0 4bd7feeb
	ldr      r1, [pc, #0x30]          ; 020515C4 30109fe5
	ldr      ip, [r1, #0x64]          ; 020515C8 64c091e5
	ldr      r3, [r1, #0x20]          ; 020515CC 203091e5
	ldr      r2, [r1, #0x64]          ; 020515D0 642091e5
	ldrh     r2, [r3, r2]             ; 020515D4 b22093e1
	add      r2, ip, r2               ; 020515D8 02208ce0
	str      r2, [r1, #0x64]          ; 020515DC 642081e5
	ldr      r3, [r1, #0x64]          ; 020515E0 643091e5
	ldr      r2, [r1, #0x5c]          ; 020515E4 5c2091e5
	cmp      r3, r2                   ; 020515E8 020053e1
	movhs    r2, #0                   ; 020515EC 0020a023
	strhs    r2, [r1, #0x64]          ; 020515F0 64208125
	bl       OsRestoreIrq             ; 020515F4 43d7feeb
	pop      {r3, pc}                 ; 020515F8 0880bde8
	.word    0x02164F88          ; 020515FC


Sub_02051600::
; Uses multiply instructions
; Contains a loop
; arm at 0x02051600, 0xC8 bytes
; calls: OsDisableIrq, Sub_02051160, Sub_0205119C, OsGetTick, OsRestoreIrq
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02051600 f0412de9
	mov      r8, r0                   ; 02051604 0080a0e1
	bl       OsDisableIrq             ; 02051608 39d7feeb
	ldr      r1, [pc, #0x9c]          ; 0205160C 9c109fe5
	mov      r5, r0                   ; 02051610 0050a0e1
	cmp      r8, r1                   ; 02051614 010058e1
	ldrne    r0, [pc, #0x94]          ; 02051618 94009f15
	mov      r4, #0                   ; 0205161C 0040a0e3
	ldrne    r0, [r0, #0x50]          ; 02051620 50009015
	cmpne    r8, r0                   ; 02051624 00005811
	ldreq    r4, [pc, #0x88]          ; 02051628 88409f05
	beq      .loc_020516A0            ; 0205162C 1b00000a
	mov      r0, r8                   ; 02051630 0800a0e1
	bl       Sub_02051160             ; 02051634 c9feffeb
	cmp      r0, #0                   ; 02051638 000050e3
	bne      .loc_02051650            ; 0205163C 0300001a
	mov      r0, r8                   ; 02051640 0800a0e1
	bl       Sub_0205119C             ; 02051644 d4feffeb
	cmp      r0, #0                   ; 02051648 000050e3
	beq      .loc_02051658            ; 0205164C 0100000a
.loc_02051650:
	; ptr 0x02150071
	ldr      r4, [pc, #0x64]          ; 02051650 64409fe5
	b        .loc_020516A0            ; 02051654 110000ea
.loc_02051658:
	ldr      r2, [pc, #0x60]          ; 02051658 60209fe5
	mov      r3, r4                   ; 0205165C 0430a0e1
	mov      r0, #0xc                 ; 02051660 0c00a0e3
.loc_02051664:
	mul      r7, r3, r0               ; 02051664 930007e0
	ldr      r1, [r2, r7]             ; 02051668 071092e7
	add      r6, r2, r7               ; 0205166C 076082e0
	cmp      r8, r1                   ; 02051670 010058e1
	bne      .loc_02051694            ; 02051674 0600001a
	bl       OsGetTick                ; 02051678 efd4feeb
	lsr      r2, r0, #0x10            ; 0205167C 2028a0e1
	ldr      r0, [pc, #0x3c]          ; 02051680 3c009fe5
	orr      r2, r2, r1, lsl #16      ; 02051684 012882e1
	strh     r2, [r0, r7]             ; 02051688 b72080e1
	add      r4, r6, #4               ; 0205168C 044086e2
	b        .loc_020516A0            ; 02051690 020000ea
.loc_02051694:
	add      r3, r3, #1               ; 02051694 013083e2
	cmp      r3, #8                   ; 02051698 080053e3
	blo      .loc_02051664            ; 0205169C f0ffff3a
.loc_020516A0:
	mov      r0, r5                   ; 020516A0 0500a0e1
	bl       OsRestoreIrq             ; 020516A4 17d7feeb
	mov      r0, r4                   ; 020516A8 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020516AC f081bde8
	.word    0x7F000001          ; 020516B0
	.word    0x02164F88          ; 020516B4
	.word    0x02164FF0          ; 020516B8
	.word    0x02150071          ; 020516BC
	.word    0x021650A0          ; 020516C0
	.word    0x021650AA          ; 020516C4


Sub_020516C8::
; General logic (not yet identified)
; arm at 0x020516C8, 0x10C bytes
; calls: MiCpuFill8, Sub_02008260, Sub_0205125C
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020516C8 f0432de9
	sub      sp, sp, #0x2c            ; 020516CC 2cd04de2
	mov      r6, #0                   ; 020516D0 0060a0e3
	mov      r5, #0x2a                ; 020516D4 2a50a0e3
	add      r7, sp, #0               ; 020516D8 00708de2
	mov      r8, r0                   ; 020516DC 0080a0e1
	mov      r0, r7                   ; 020516E0 0700a0e1
	mov      r1, r6                   ; 020516E4 0610a0e1
	mov      r2, r5                   ; 020516E8 0520a0e1
	bl       MiCpuFill8               ; 020516EC 25dafeeb
	mov      r4, #6                   ; 020516F0 0640a0e3
	mov      r0, r7                   ; 020516F4 0700a0e1
	mov      r2, r4                   ; 020516F8 0420a0e1
	mov      r1, #0xff                ; 020516FC ff10a0e3
	bl       MiCpuFill8               ; 02051700 20dafeeb
	ldr      sb, [pc, #0xbc]          ; 02051704 bc909fe5
	add      r1, sp, #6               ; 02051708 06108de2
	mov      r0, sb                   ; 0205170C 0900a0e1
	mov      r2, r4                   ; 02051710 0420a0e1
	bl       Sub_02008260             ; 02051714 d1dafeeb
	mov      r1, #1                   ; 02051718 0110a0e3
	ldr      r2, [pc, #0xa8]          ; 0205171C a8209fe5
	strb     r1, [sp, #0xf]           ; 02051720 0f10cde5
	strb     r1, [sp, #0x15]          ; 02051724 1510cde5
	mov      r1, #8                   ; 02051728 0810a0e3
	strb     r1, [sp, #0x10]          ; 0205172C 1010cde5
	add      r1, r4, #0x400           ; 02051730 011b84e2
	strh     r2, [sp, #0xc]           ; 02051734 bc20cde1
	strh     r1, [sp, #0x12]          ; 02051738 b211cde1
	mov      r0, sb                   ; 0205173C 0900a0e1
	mov      r2, r4                   ; 02051740 0420a0e1
	add      r1, sp, #0x16            ; 02051744 16108de2
	bl       Sub_02008260             ; 02051748 c4dafeeb
	ldr      r2, [pc, #0x7c]          ; 0205174C 7c209fe5
	mov      r1, r5                   ; 02051750 0510a0e1
	lsr      r3, r8, #0x10            ; 02051754 2838a0e1
	ldr      r5, [r2, #0x50]          ; 02051758 505092e5
	lsl      r2, r3, #0x10            ; 0205175C 0328a0e1
	lsr      r4, r2, #0x10            ; 02051760 2248a0e1
	lsl      r2, r8, #0x10            ; 02051764 0828a0e1
	lsr      r3, r2, #0x10            ; 02051768 2238a0e1
	lsr      r2, r5, #0x10            ; 0205176C 2528a0e1
	lsl      r2, r2, #0x10            ; 02051770 0228a0e1
	mov      r0, r7                   ; 02051774 0700a0e1
	lsr      r7, r2, #0x10            ; 02051778 2278a0e1
	lsl      r2, r5, #0x10            ; 0205177C 0528a0e1
	lsr      r5, r2, #0x10            ; 02051780 2258a0e1
	lsl      r2, r7, #8               ; 02051784 0724a0e1
	orr      r2, r2, r7, asr #8       ; 02051788 472482e1
	strh     r2, [sp, #0x1c]          ; 0205178C bc21cde1
	lsl      r2, r5, #8               ; 02051790 0524a0e1
	orr      r2, r2, r5, asr #8       ; 02051794 452482e1
	strh     r2, [sp, #0x1e]          ; 02051798 be21cde1
	lsl      r2, r4, #8               ; 0205179C 0424a0e1
	orr      r2, r2, r4, asr #8       ; 020517A0 442482e1
	strh     r2, [sp, #0x26]          ; 020517A4 b622cde1
	lsl      r2, r3, #8               ; 020517A8 0324a0e1
	orr      r2, r2, r3, asr #8       ; 020517AC 432482e1
	strh     r2, [sp, #0x28]          ; 020517B0 b822cde1
	mov      r2, r6                   ; 020517B4 0620a0e1
	mov      r3, r6                   ; 020517B8 0630a0e1
	bl       Sub_0205125C             ; 020517BC a6feffeb
	add      sp, sp, #0x2c            ; 020517C0 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020517C4 f083bde8
	.word    0x02164FF0          ; 020517C8
	.word    0x00000608          ; 020517CC
	.word    0x02164F88          ; 020517D0


Sub_020517D4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020517D4, 0x98 bytes
; calls: Sub_020516C8, Sub_02005934, Sub_02051600
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020517D4 f84f2de9
	mov      r8, #0                   ; 020517D8 0080a0e3
	; ptr 0x02150078
	ldr      r7, [pc, #0x7c]          ; 020517DC 7c709fe5
	ldr      r4, [pc, #0x7c]          ; 020517E0 7c409fe5
	ldr      r5, [pc, #0x7c]          ; 020517E4 7c509fe5
	mov      sl, r0                   ; 020517E8 00a0a0e1
	mov      r6, #0x64                ; 020517EC 6460a0e3
	mov      fp, r8                   ; 020517F0 08b0a0e1
.loc_020517F4:
	mov      r0, sl                   ; 020517F4 0a00a0e1
	bl       Sub_020516C8             ; 020517F8 b2ffffeb
	ldr      r1, [r7, r8, lsl #2]     ; 020517FC 081197e7
	mov      sb, fp                   ; 02051800 0b90a0e1
	umull    r0, r2, r1, r4           ; 02051804 910482e0
	lsrs     r2, r2, #5               ; 02051808 a222b0e1
	beq      .loc_0205184C            ; 0205180C 0e00000a
.loc_02051810:
	ldr      r0, [r5, #0x50]          ; 02051810 500095e5
	cmp      r0, #0                   ; 02051814 000050e3
	moveq    r0, #0                   ; 02051818 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205181C f88fbd08
	mov      r0, r6                   ; 02051820 0600a0e1
	bl       Sub_02005934             ; 02051824 42d0feeb
	mov      r0, sl                   ; 02051828 0a00a0e1
	bl       Sub_02051600             ; 0205182C 73ffffeb
	cmp      r0, #0                   ; 02051830 000050e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02051834 f88fbd18
	ldr      r1, [r7, r8, lsl #2]     ; 02051838 081197e7
	add      sb, sb, #1               ; 0205183C 019089e2
	umull    r0, r2, r1, r4           ; 02051840 910482e0
	cmp      sb, r2, lsr #5           ; 02051844 a20259e1
	blo      .loc_02051810            ; 02051848 f0ffff3a
.loc_0205184C:
	add      r8, r8, #1               ; 0205184C 018088e2
	cmp      r8, #6                   ; 02051850 060058e3
	blo      .loc_020517F4            ; 02051854 e6ffff3a
	mov      r0, #0                   ; 02051858 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205185C f88fbde8
	.word    0x02150078          ; 02051860
	.word    0x51EB851F          ; 02051864
	.word    0x02164F88          ; 02051868


Timer_0205186C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0205186C, 0x13C bytes, class: timer
; calls: Sub_020510FC, Sub_0205119C, OsGetTick, Sub_02008260
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205186C f8402de9
	ldr      r3, [pc, #0x120]         ; 02051870 20319fe5
	mov      r4, r1                   ; 02051874 0140a0e1
	mov      r5, r0                   ; 02051878 0050a0e1
	cmp      r4, r3                   ; 0205187C 030054e1
	ldrne    r0, [pc, #0x114]         ; 02051880 14019f15
	mov      r7, r2                   ; 02051884 0270a0e1
	ldrne    r0, [r0, #0x50]          ; 02051888 50009015
	cmpne    r4, r0                   ; 0205188C 00005411
	popeq    {r3, r4, r5, r6, r7, pc} ; 02051890 f880bd08
	mov      r0, r4                   ; 02051894 0400a0e1
	bl       Sub_020510FC             ; 02051898 17feffeb
	cmp      r0, #0                   ; 0205189C 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020518A0 f880bd08
	mov      r0, r4                   ; 020518A4 0400a0e1
	bl       Sub_0205119C             ; 020518A8 3bfeffeb
	cmp      r0, #0                   ; 020518AC 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020518B0 f880bd18
	bl       OsGetTick                ; 020518B4 60d4feeb
	lsr      r0, r0, #0x10            ; 020518B8 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 020518BC 010880e1
	lsl      r0, r0, #0x10            ; 020518C0 0008a0e1
	lsr      r6, r0, #0x10            ; 020518C4 2068a0e1
	ldr      r2, [pc, #0xd0]          ; 020518C8 d0209fe5
	mov      r3, #0                   ; 020518CC 0030a0e3
	mov      r0, #0xc                 ; 020518D0 0c00a0e3
.loc_020518D4:
	mul      lr, r3, r0               ; 020518D4 93000ee0
	ldr      r1, [r2, lr]             ; 020518D8 0e1092e7
	add      ip, r2, lr               ; 020518DC 0ec082e0
	cmp      r4, r1                   ; 020518E0 010054e1
	bne      .loc_02051904            ; 020518E4 0600001a
	ldr      r3, [pc, #0xb4]          ; 020518E8 b4309fe5
	mov      r0, r5                   ; 020518EC 0500a0e1
	add      r1, ip, #4               ; 020518F0 04108ce2
	mov      r2, #6                   ; 020518F4 0620a0e3
	strh     r6, [r3, lr]             ; 020518F8 be6083e1
	bl       Sub_02008260             ; 020518FC 57dafeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02051900 f880bde8
.loc_02051904:
	add      r3, r3, #1               ; 02051904 013083e2
	cmp      r3, #8                   ; 02051908 080053e3
	blo      .loc_020518D4            ; 0205190C f0ffff3a
	cmp      r7, #0                   ; 02051910 000057e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02051914 f880bd08
	mov      r1, #0                   ; 02051918 0010a0e3
	ldr      lr, [pc, #0x7c]          ; 0205191C 7ce09fe5
	mov      r0, r1                   ; 02051920 0100a0e1
	mov      r2, r1                   ; 02051924 0120a0e1
	mov      r7, #0xc                 ; 02051928 0c70a0e3
.loc_0205192C:
	mul      ip, r2, r7               ; 0205192C 92070ce0
	ldr      r3, [lr, ip]             ; 02051930 0c309ee7
	add      ip, lr, ip               ; 02051934 0cc08ee0
	cmp      r3, #0                   ; 02051938 000053e3
	moveq    r0, r2                   ; 0205193C 0200a001
	beq      .loc_02051968            ; 02051940 0800000a
	ldrh     r3, [ip, #0xa]           ; 02051944 ba30dce1
	sub      r3, r6, r3               ; 02051948 033046e0
	lsl      r3, r3, #0x10            ; 0205194C 0338a0e1
	cmp      r1, r3, asr #16          ; 02051950 430851e1
	movlt    r0, r2                   ; 02051954 0200a0b1
	add      r2, r2, #1               ; 02051958 012082e2
	lsrlt    r1, r3, #0x10            ; 0205195C 2318a0b1
	cmp      r2, #8                   ; 02051960 080052e3
	blo      .loc_0205192C            ; 02051964 f0ffff3a
.loc_02051968:
	mov      r1, #0xc                 ; 02051968 0c10a0e3
	mul      r7, r0, r1               ; 0205196C 900107e0
	ldr      r3, [pc, #0x28]          ; 02051970 28309fe5
	mov      r0, r5                   ; 02051974 0500a0e1
	add      r1, r3, r7               ; 02051978 071083e0
	add      r1, r1, #4               ; 0205197C 041081e2
	mov      r2, #6                   ; 02051980 0620a0e3
	str      r4, [r3, r7]             ; 02051984 074083e7
	bl       Sub_02008260             ; 02051988 34dafeeb
	ldr      r0, [pc, #0x10]          ; 0205198C 10009fe5
	strh     r6, [r0, r7]             ; 02051990 b76080e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02051994 f880bde8
	.word    0x7F000001          ; 02051998
	.word    0x02164F88          ; 0205199C
	.word    0x021650A0          ; 020519A0
	.word    0x021650AA          ; 020519A4


Sub_020519A8::
; General logic (not yet identified)
; arm at 0x020519A8, 0xD0 bytes
; calls: Sub_0205119C, Sub_0205113C, Sub_02051600, Sub_020517D4, Sub_02008260, Sub_0205125C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020519A8 f0412de9
	ldrh     r5, [sp, #0x1c]          ; 020519AC bc51dde1
	ldr      r4, [sp, #0x18]          ; 020519B0 18409de5
	mov      r8, r0                   ; 020519B4 0080a0e1
	lsl      r0, r5, #8               ; 020519B8 0504a0e1
	orr      ip, r0, r5, asr #8       ; 020519BC 45c480e1
	mov      r0, r4                   ; 020519C0 0400a0e1
	mov      r7, r1                   ; 020519C4 0170a0e1
	mov      r6, r2                   ; 020519C8 0260a0e1
	mov      r5, r3                   ; 020519CC 0350a0e1
	strh     ip, [r8, #-2]            ; 020519D0 b2c048e1
	bl       Sub_0205119C             ; 020519D4 f0fdffeb
	cmp      r0, #0                   ; 020519D8 000050e3
	bne      .loc_02051A1C            ; 020519DC 0e00001a
	mov      r0, r4                   ; 020519E0 0400a0e1
	bl       Sub_0205113C             ; 020519E4 d4fdffeb
	movs     r4, r0                   ; 020519E8 0040b0e1
	popeq    {r4, r5, r6, r7, r8, pc} ; 020519EC f081bd08
	bl       Sub_02051600             ; 020519F0 02ffffeb
	cmp      r0, #0                   ; 020519F4 000050e3
	bne      .loc_02051A04            ; 020519F8 0100001a
	mov      r0, r4                   ; 020519FC 0400a0e1
	bl       Sub_020517D4             ; 02051A00 73ffffeb
.loc_02051A04:
	cmp      r0, #0                   ; 02051A04 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02051A08 f081bd08
	sub      r1, r8, #0xe             ; 02051A0C 0e1048e2
	mov      r2, #6                   ; 02051A10 0620a0e3
	bl       Sub_02008260             ; 02051A14 11dafeeb
	b        .loc_02051A4C            ; 02051A18 0b0000ea
.loc_02051A1C:
	lsr      r0, r4, #0x10            ; 02051A1C 2408a0e1
	and      r1, r0, #0x7f            ; 02051A20 7f1000e2
	lsr      r0, r4, #8               ; 02051A24 2404a0e1
	mov      ip, #1                   ; 02051A28 01c0a0e3
	mov      r3, #0                   ; 02051A2C 0030a0e3
	mov      r2, #0x5e                ; 02051A30 5e20a0e3
	strb     ip, [r8, #-0xe]          ; 02051A34 0ec048e5
	strb     r3, [r8, #-0xd]          ; 02051A38 0d3048e5
	strb     r2, [r8, #-0xc]          ; 02051A3C 0c2048e5
	strb     r1, [r8, #-0xb]          ; 02051A40 0b1048e5
	strb     r0, [r8, #-0xa]          ; 02051A44 0a0048e5
	strb     r4, [r8, #-9]            ; 02051A48 094048e5
.loc_02051A4C:
	ldr      r0, [pc, #0x20]          ; 02051A4C 20009fe5
	sub      r1, r8, #8               ; 02051A50 081048e2
	mov      r2, #6                   ; 02051A54 0620a0e3
	bl       Sub_02008260             ; 02051A58 00dafeeb
	mov      r2, r6                   ; 02051A5C 0620a0e1
	mov      r3, r5                   ; 02051A60 0530a0e1
	sub      r0, r8, #0xe             ; 02051A64 0e0048e2
	add      r1, r7, #0xe             ; 02051A68 0e1087e2
	bl       Sub_0205125C             ; 02051A6C fafdffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02051A70 f081bde8
	.word    0x02164FF0          ; 02051A74


Sub_02051A78::
; General logic (not yet identified)
; arm at 0x02051A78, 0x128 bytes
; calls: Sub_02051090, Sub_020519A8, Sub_0205119C, Sub_02008260, OsDisableIrq, Sub_020512B8, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02051A78 f0412de9
	sub      sp, sp, #8               ; 02051A7C 08d04de2
	mov      r7, r1                   ; 02051A80 0170a0e1
	ldr      r4, [sp, #0x24]          ; 02051A84 24409de5
	mov      r5, r3                   ; 02051A88 0350a0e1
	add      r1, r7, #0x14            ; 02051A8C 141087e2
	add      r1, r1, r5               ; 02051A90 051081e0
	lsl      r1, r1, #0x10            ; 02051A94 0118a0e1
	lsl      r3, r4, #0x10            ; 02051A98 0438a0e1
	lsr      r4, r1, #0x10            ; 02051A9C 2148a0e1
	lsr      r1, r3, #0x10            ; 02051AA0 2318a0e1
	mov      r8, r0                   ; 02051AA4 0080a0e1
	lsl      r3, r4, #8               ; 02051AA8 0434a0e1
	orr      ip, r3, r4, asr #8       ; 02051AAC 44c483e1
	lsl      r0, r1, #8               ; 02051AB0 0104a0e1
	orr      r4, r0, r1, asr #8       ; 02051AB4 414480e1
	mov      r3, #0                   ; 02051AB8 0030a0e3
	strh     r4, [r8, #-0xe]          ; 02051ABC be4048e1
	sub      r0, r8, #0x14            ; 02051AC0 140048e2
	mov      r1, #0x14                ; 02051AC4 1410a0e3
	mov      r6, r2                   ; 02051AC8 0260a0e1
	strh     ip, [r8, #-0x12]         ; 02051ACC b2c148e1
	strh     r3, [r8, #-0xa]          ; 02051AD0 ba3048e1
	ldr      r4, [sp, #0x20]          ; 02051AD4 20409de5
	bl       Sub_02051090             ; 02051AD8 6cfdffeb
	lsl      r2, r0, #8               ; 02051ADC 0024a0e1
	ldr      r1, [pc, #0xa8]          ; 02051AE0 a8109fe5
	orr      r0, r2, r0, asr #8       ; 02051AE4 400482e1
	strh     r0, [r8, #-0xa]          ; 02051AE8 ba0048e1
	cmp      r4, r1                   ; 02051AEC 010054e1
	ldrne    r0, [pc, #0x9c]          ; 02051AF0 9c009f15
	ldrne    r0, [r0, #0x50]          ; 02051AF4 50009015
	cmpne    r4, r0                   ; 02051AF8 00005411
	beq      .loc_02051B20            ; 02051AFC 0700000a
	mov      r2, r6                   ; 02051B00 0620a0e1
	mov      r3, r5                   ; 02051B04 0530a0e1
	str      r4, [sp]                 ; 02051B08 00408de5
	mov      ip, #0x800               ; 02051B0C 02cba0e3
	sub      r0, r8, #0x14            ; 02051B10 140048e2
	add      r1, r7, #0x14            ; 02051B14 141087e2
	str      ip, [sp, #4]             ; 02051B18 04c08de5
	bl       Sub_020519A8             ; 02051B1C a1ffffeb
.loc_02051B20:
	ldr      r0, [pc, #0x68]          ; 02051B20 68009fe5
	cmp      r4, r0                   ; 02051B24 000054e1
	ldrne    r0, [pc, #0x64]          ; 02051B28 64009f15
	ldrne    r0, [r0, #0x50]          ; 02051B2C 50009015
	cmpne    r4, r0                   ; 02051B30 00005411
	beq      .loc_02051B4C            ; 02051B34 0400000a
	mov      r0, r4                   ; 02051B38 0400a0e1
	bl       Sub_0205119C             ; 02051B3C 96fdffeb
	cmp      r0, #0                   ; 02051B40 000050e3
	addeq    sp, sp, #8               ; 02051B44 08d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02051B48 f081bd08
.loc_02051B4C:
	; ptr 0x02150090
	ldr      r0, [pc, #0x44]          ; 02051B4C 44009fe5
	sub      r1, r8, #0x1c            ; 02051B50 1c1048e2
	mov      r2, #8                   ; 02051B54 0820a0e3
	bl       Sub_02008260             ; 02051B58 c0d9feeb
	bl       OsDisableIrq             ; 02051B5C e4d5feeb
	mov      r4, r0                   ; 02051B60 0040a0e1
	ldr      r0, [pc, #0x30]          ; 02051B64 30009fe5
	str      r6, [sp]                 ; 02051B68 00608de5
	mov      r1, r0                   ; 02051B6C 0010a0e1
	str      r5, [sp, #4]             ; 02051B70 04508de5
	sub      r2, r8, #0x1c            ; 02051B74 1c2048e2
	add      r3, r7, #0x1c            ; 02051B78 1c3087e2
	bl       Sub_020512B8             ; 02051B7C cdfdffeb
	mov      r0, r4                   ; 02051B80 0400a0e1
	bl       OsRestoreIrq             ; 02051B84 dfd5feeb
	add      sp, sp, #8               ; 02051B88 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02051B8C f081bde8
	.word    0x7F000001          ; 02051B90
	.word    0x02164F88          ; 02051B94
	.word    0x02150090          ; 02051B98
	.word    0x02164FF0          ; 02051B9C


Sub_02051BA0::
; Contains a loop
; arm at 0x02051BA0, 0x1F8 bytes
; calls: Sub_02051A78
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02051BA0 f84f2de9
	sub      sp, sp, #8               ; 02051BA4 08d04de2
	mov      sl, r0                   ; 02051BA8 00a0a0e1
	mov      r4, #0                   ; 02051BAC 0040a0e3
	mov      r0, #0x45                ; 02051BB0 4500a0e3
	ldr      r7, [pc, #0x1d4]         ; 02051BB4 d4719fe5
	strb     r4, [sl, #-0x13]         ; 02051BB8 13404ae5
	strb     r0, [sl, #-0x14]         ; 02051BBC 14004ae5
	ldrh     r0, [r7, #2]             ; 02051BC0 b200d7e1
	ldrb     r5, [sp, #0x34]          ; 02051BC4 3450dde5
	ldr      r6, [sp, #0x30]          ; 02051BC8 30609de5
	add      r0, r0, #1               ; 02051BCC 010080e2
	strh     r0, [r7, #2]             ; 02051BD0 b200c7e1
	ldrh     fp, [r7, #2]             ; 02051BD4 b2b0d7e1
	mov      r8, #0x80                ; 02051BD8 8080a0e3
	lsr      r0, r6, #0x10            ; 02051BDC 2608a0e1
	lsl      sb, fp, #8               ; 02051BE0 0b94a0e1
	orr      sb, sb, fp, asr #8       ; 02051BE4 4b9489e1
	strb     r5, [sl, #-0xb]          ; 02051BE8 0b504ae5
	lsl      r5, r0, #0x10            ; 02051BEC 0058a0e1
	strh     sb, [sl, #-0x10]         ; 02051BF0 b0914ae1
	strb     r8, [sl, #-0xc]          ; 02051BF4 0c804ae5
	ldr      r8, [r7, #0x50]          ; 02051BF8 508097e5
	lsr      fp, r5, #0x10            ; 02051BFC 25b8a0e1
	lsr      r0, r8, #0x10            ; 02051C00 2808a0e1
	lsl      r0, r0, #0x10            ; 02051C04 0008a0e1
	lsr      r8, r0, #0x10            ; 02051C08 2088a0e1
	lsl      r0, r8, #8               ; 02051C0C 0804a0e1
	orr      r0, r0, r8, asr #8       ; 02051C10 480480e1
	strh     r0, [sl, #-8]            ; 02051C14 b8004ae1
	ldr      r0, [r7, #0x50]          ; 02051C18 500097e5
	lsl      r7, r6, #0x10            ; 02051C1C 0678a0e1
	lsl      r0, r0, #0x10            ; 02051C20 0008a0e1
	lsr      r0, r0, #0x10            ; 02051C24 2008a0e1
	lsr      r8, r7, #0x10            ; 02051C28 2788a0e1
	lsl      r5, r0, #8               ; 02051C2C 0054a0e1
	lsl      r7, r8, #8               ; 02051C30 0874a0e1
	orr      ip, r7, r8, asr #8       ; 02051C34 48c487e1
	orr      r5, r5, r0, asr #8       ; 02051C38 405485e1
	lsl      sb, fp, #8               ; 02051C3C 0b94a0e1
	orr      r0, sb, fp, asr #8       ; 02051C40 4b0489e1
	ldr      fp, [pc, #0x148]         ; 02051C44 48b19fe5
	mov      sb, r1                   ; 02051C48 0190a0e1
	mov      r8, r2                   ; 02051C4C 0280a0e1
	mov      r7, r3                   ; 02051C50 0370a0e1
	strh     r5, [sl, #-6]            ; 02051C54 b6504ae1
	strh     r0, [sl, #-4]            ; 02051C58 b4004ae1
	strh     ip, [sl, #-2]            ; 02051C5C b2c04ae1
	cmp      sb, fp                   ; 02051C60 0b0059e1
	bls      .loc_02051D0C            ; 02051C64 2800009a
	mov      r5, sl                   ; 02051C68 0a50a0e1
	bls      .loc_02051CB0            ; 02051C6C 0f00009a
.loc_02051C70:
	mov      r0, sl                   ; 02051C70 0a00a0e1
	mov      r1, #0                   ; 02051C74 0010a0e3
	mov      r2, r5                   ; 02051C78 0520a0e1
	mov      r3, fp                   ; 02051C7C 0b30a0e1
	str      r6, [sp]                 ; 02051C80 00608de5
	orr      ip, r4, #0x2000          ; 02051C84 02ca84e3
	str      ip, [sp, #4]             ; 02051C88 04c08de5
	bl       Sub_02051A78             ; 02051C8C 79ffffeb
	add      r1, r4, #0xb9            ; 02051C90 b91084e2
	add      r0, r5, #0x1c8           ; 02051C94 720f85e2
	sub      sb, sb, fp               ; 02051C98 0b9049e0
	lsl      r1, r1, #0x10            ; 02051C9C 0118a0e1
	cmp      sb, fp                   ; 02051CA0 0b0059e1
	add      r5, r0, #0x400           ; 02051CA4 015b80e2
	lsr      r4, r1, #0x10            ; 02051CA8 2148a0e1
	bhi      .loc_02051C70            ; 02051CAC efffff8a
.loc_02051CB0:
	cmp      sb, #0                   ; 02051CB0 000059e3
	beq      .loc_02051D0C            ; 02051CB4 1400000a
	cmp      r7, #0                   ; 02051CB8 000057e3
	mov      r1, #0                   ; 02051CBC 0010a0e3
	beq      .loc_02051CE0            ; 02051CC0 0600000a
	mov      r2, r5                   ; 02051CC4 0520a0e1
	str      r6, [sp]                 ; 02051CC8 00608de5
	orr      r5, r4, #0x2000          ; 02051CCC 025a84e3
	mov      r0, sl                   ; 02051CD0 0a00a0e1
	mov      r3, sb                   ; 02051CD4 0930a0e1
	str      r5, [sp, #4]             ; 02051CD8 04508de5
	b        .loc_02051CF4            ; 02051CDC 040000ea
.loc_02051CE0:
	str      r6, [sp]                 ; 02051CE0 00608de5
	mov      r0, sl                   ; 02051CE4 0a00a0e1
	mov      r2, r5                   ; 02051CE8 0520a0e1
	mov      r3, sb                   ; 02051CEC 0930a0e1
	str      r4, [sp, #4]             ; 02051CF0 04408de5
.loc_02051CF4:
	bl       Sub_02051A78             ; 02051CF4 5fffffeb
	lsl      r0, sb, #0xd             ; 02051CF8 8906a0e1
	add      r0, r4, r0, lsr #16      ; 02051CFC 200884e0
	lsl      r0, r0, #0x10            ; 02051D00 0008a0e1
	lsr      r4, r0, #0x10            ; 02051D04 2048a0e1
	mov      sb, #0                   ; 02051D08 0090a0e3
.loc_02051D0C:
	ldr      fp, [pc, #0x80]          ; 02051D0C 80b09fe5
	add      r0, sb, r7               ; 02051D10 070089e0
	cmp      r0, fp                   ; 02051D14 0b0050e1
	bls      .loc_02051D60            ; 02051D18 1000009a
.loc_02051D1C:
	sub      r5, fp, sb               ; 02051D1C 09504be0
	mov      r1, sb                   ; 02051D20 0910a0e1
	mov      r0, sl                   ; 02051D24 0a00a0e1
	mov      r2, r8                   ; 02051D28 0820a0e1
	mov      r3, r5                   ; 02051D2C 0530a0e1
	str      r6, [sp]                 ; 02051D30 00608de5
	orr      sb, r4, #0x2000          ; 02051D34 029a84e3
	str      sb, [sp, #4]             ; 02051D38 04908de5
	bl       Sub_02051A78             ; 02051D3C 4dffffeb
	add      r0, r4, #0xb9            ; 02051D40 b90084e2
	sub      r7, r7, r5               ; 02051D44 057047e0
	lsl      r0, r0, #0x10            ; 02051D48 0008a0e1
	mov      sb, #0                   ; 02051D4C 0090a0e3
	cmp      r7, fp                   ; 02051D50 0b0057e1
	add      r8, r8, r5               ; 02051D54 058088e0
	lsr      r4, r0, #0x10            ; 02051D58 2048a0e1
	bhi      .loc_02051D1C            ; 02051D5C eeffff8a
.loc_02051D60:
	adds     r0, sb, r7               ; 02051D60 070099e0
	addeq    sp, sp, #8               ; 02051D64 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02051D68 f88fbd08
	str      r6, [sp]                 ; 02051D6C 00608de5
	mov      r0, sl                   ; 02051D70 0a00a0e1
	mov      r1, sb                   ; 02051D74 0910a0e1
	mov      r2, r8                   ; 02051D78 0820a0e1
	mov      r3, r7                   ; 02051D7C 0730a0e1
	str      r4, [sp, #4]             ; 02051D80 04408de5
	bl       Sub_02051A78             ; 02051D84 3bffffeb
	add      sp, sp, #8               ; 02051D88 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02051D8C f88fbde8
	.word    0x02164F88          ; 02051D90
	.word    0x000005C8          ; 02051D94


Sub_02051D98::
; General logic (not yet identified)
; arm at 0x02051D98, 0xB4 bytes
; calls: Sub_02050F74, Sub_0205107C, Sub_02051BA0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02051D98 f0412de9
	sub      sp, sp, #8               ; 02051D9C 08d04de2
	mov      r6, r2                   ; 02051DA0 0260a0e1
	ldr      r5, [r6, #0x58]          ; 02051DA4 585096e5
	mov      r4, #8                   ; 02051DA8 0840a0e3
	ldr      r3, [pc, #0x90]          ; 02051DAC 90309fe5
	; ptr 0x0215C1E0
	ldr      r2, [pc, #0x90]          ; 02051DB0 90209fe5
	strh     r4, [r5, #0x22]          ; 02051DB4 b242c5e1
	ldr      r2, [r2, #4]             ; 02051DB8 042092e5
	ldrh     lr, [r3, #8]             ; 02051DBC b8e0d3e1
	mov      r8, r0                   ; 02051DC0 0080a0e1
	mov      r7, r1                   ; 02051DC4 0170a0e1
	add      ip, lr, #1               ; 02051DC8 01c08ee2
	strh     r2, [r5, #0x26]          ; 02051DCC b622c5e1
	mov      r2, #0                   ; 02051DD0 0020a0e3
	strh     r2, [r5, #0x24]          ; 02051DD4 b422c5e1
	strh     lr, [r6, #0xa]           ; 02051DD8 bae0c6e1
	mov      r1, r4                   ; 02051DDC 0410a0e1
	add      r0, r5, #0x22            ; 02051DE0 220085e2
	strh     ip, [r3, #8]             ; 02051DE4 b8c0c3e1
	strh     lr, [r5, #0x28]          ; 02051DE8 b8e2c5e1
	bl       Sub_02050F74             ; 02051DEC 60fcffeb
	mov      r2, r0                   ; 02051DF0 0020a0e1
	mov      r0, r8                   ; 02051DF4 0800a0e1
	mov      r1, r7                   ; 02051DF8 0710a0e1
	bl       Sub_02050F74             ; 02051DFC 5cfcffeb
	lsl      r0, r0, #0x10            ; 02051E00 0008a0e1
	lsr      r0, r0, #0x10            ; 02051E04 2008a0e1
	bl       Sub_0205107C             ; 02051E08 9bfcffeb
	mov      r1, r4                   ; 02051E0C 0410a0e1
	mov      r2, r8                   ; 02051E10 0820a0e1
	mov      r3, r7                   ; 02051E14 0730a0e1
	lsl      r4, r0, #8               ; 02051E18 0044a0e1
	orr      r0, r4, r0, asr #8       ; 02051E1C 400484e1
	strh     r0, [r5, #0x24]          ; 02051E20 b402c5e1
	ldr      r4, [r6, #0x1c]          ; 02051E24 1c4096e5
	add      r0, r5, #0x22            ; 02051E28 220085e2
	str      r4, [sp]                 ; 02051E2C 00408de5
	mov      r4, #1                   ; 02051E30 0140a0e3
	str      r4, [sp, #4]             ; 02051E34 04408de5
	bl       Sub_02051BA0             ; 02051E38 58ffffeb
	add      sp, sp, #8               ; 02051E3C 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02051E40 f081bde8
	.word    0x02164F88          ; 02051E44
	.word    0x0215C1E0          ; 02051E48


Sub_02051E4C::
; General logic (not yet identified)
; arm at 0x02051E4C, 0x13C bytes
; calls: Sub_02050F74, Sub_0205107C, Sub_02051BA0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02051E4C f8402de9
	sub      sp, sp, #8               ; 02051E50 08d04de2
	ldr      r7, [pc, #0x128]         ; 02051E54 28719fe5
	mov      r5, r2                   ; 02051E58 0250a0e1
	ldr      r2, [r7, #0x50]          ; 02051E5C 502097e5
	mov      r6, r1                   ; 02051E60 0160a0e1
	lsr      r1, r2, #0x10            ; 02051E64 2218a0e1
	lsl      r1, r1, #0x10            ; 02051E68 0118a0e1
	lsr      r2, r1, #0x10            ; 02051E6C 2128a0e1
	ldr      r3, [r5, #0x58]          ; 02051E70 583095e5
	lsl      r1, r2, #8               ; 02051E74 0214a0e1
	add      r4, r3, #0x22            ; 02051E78 224083e2
	orr      r1, r1, r2, asr #8       ; 02051E7C 421481e1
	strh     r1, [r4, #-0xc]          ; 02051E80 bc1044e1
	ldr      r1, [r7, #0x50]          ; 02051E84 501097e5
	add      r2, r6, #8               ; 02051E88 082086e2
	lsl      r1, r1, #0x10            ; 02051E8C 0118a0e1
	lsr      r7, r1, #0x10            ; 02051E90 2178a0e1
	lsl      r1, r7, #8               ; 02051E94 0714a0e1
	orr      r1, r1, r7, asr #8       ; 02051E98 471481e1
	strh     r1, [r4, #-0xa]          ; 02051E9C ba1044e1
	ldr      r1, [r5, #0x1c]          ; 02051EA0 1c1095e5
	lsl      r2, r2, #0x10            ; 02051EA4 0228a0e1
	lsr      r1, r1, #0x10            ; 02051EA8 2118a0e1
	lsl      r1, r1, #0x10            ; 02051EAC 0118a0e1
	lsr      r7, r1, #0x10            ; 02051EB0 2178a0e1
	lsl      r1, r7, #8               ; 02051EB4 0714a0e1
	orr      r1, r1, r7, asr #8       ; 02051EB8 471481e1
	strh     r1, [r4, #-8]            ; 02051EBC b81044e1
	ldr      r1, [r5, #0x1c]          ; 02051EC0 1c1095e5
	lsr      r2, r2, #0x10            ; 02051EC4 2228a0e1
	lsl      r1, r1, #0x10            ; 02051EC8 0118a0e1
	lsr      r7, r1, #0x10            ; 02051ECC 2178a0e1
	lsl      r1, r7, #8               ; 02051ED0 0714a0e1
	orr      r7, r1, r7, asr #8       ; 02051ED4 477481e1
	lsl      r1, r2, #8               ; 02051ED8 0214a0e1
	strh     r7, [r4, #-6]            ; 02051EDC b67044e1
	mov      r7, #0x1100              ; 02051EE0 117ca0e3
	strh     r7, [r4, #-4]            ; 02051EE4 b47044e1
	orr      r1, r1, r2, asr #8       ; 02051EE8 421481e1
	strh     r1, [r4, #4]             ; 02051EEC b410c4e1
	ldrh     r1, [r4, #4]             ; 02051EF0 b410d4e1
	mov      r7, r0                   ; 02051EF4 0070a0e1
	sub      r0, r4, #0xc             ; 02051EF8 0c0044e2
	strh     r1, [r4, #-2]            ; 02051EFC b21044e1
	ldrh     lr, [r5, #0x18]          ; 02051F00 b8e1d5e1
	mov      r2, #0                   ; 02051F04 0020a0e3
	mov      r1, #0x14                ; 02051F08 1410a0e3
	lsl      ip, lr, #8               ; 02051F0C 0ec4a0e1
	orr      ip, ip, lr, asr #8       ; 02051F10 4ec48ce1
	strh     ip, [r4, #2]             ; 02051F14 b2c0c4e1
	ldrh     lr, [r5, #0xa]           ; 02051F18 bae0d5e1
	lsl      ip, lr, #8               ; 02051F1C 0ec4a0e1
	orr      ip, ip, lr, asr #8       ; 02051F20 4ec48ce1
	strh     ip, [r3, #0x22]          ; 02051F24 b2c2c3e1
	strh     r2, [r4, #6]             ; 02051F28 b620c4e1
	bl       Sub_02050F74             ; 02051F2C 10fcffeb
	mov      r2, r0                   ; 02051F30 0020a0e1
	mov      r0, r7                   ; 02051F34 0700a0e1
	mov      r1, r6                   ; 02051F38 0610a0e1
	bl       Sub_02050F74             ; 02051F3C 0cfcffeb
	lsl      r0, r0, #0x10            ; 02051F40 0008a0e1
	lsr      r0, r0, #0x10            ; 02051F44 2008a0e1
	bl       Sub_0205107C             ; 02051F48 4bfcffeb
	mov      r2, r7                   ; 02051F4C 0720a0e1
	mov      r3, r6                   ; 02051F50 0630a0e1
	lsl      r1, r0, #8               ; 02051F54 0014a0e1
	orr      r0, r1, r0, asr #8       ; 02051F58 400481e1
	strh     r0, [r4, #6]             ; 02051F5C b600c4e1
	ldr      r1, [r5, #0x1c]          ; 02051F60 1c1095e5
	mov      r0, r4                   ; 02051F64 0400a0e1
	str      r1, [sp]                 ; 02051F68 00108de5
	mov      r1, #0x11                ; 02051F6C 1110a0e3
	str      r1, [sp, #4]             ; 02051F70 04108de5
	mov      r1, #8                   ; 02051F74 0810a0e3
	bl       Sub_02051BA0             ; 02051F78 08ffffeb
	add      sp, sp, #8               ; 02051F7C 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02051F80 f880bde8
	.word    0x02164F88          ; 02051F84


Sub_02051F88::
; Uses multiply instructions
; Contains a loop
; arm at 0x02051F88, 0x4A4 bytes
; calls: OsDisableIrq, OsRestoreIrq, OsGetTick, Sub_02050F74, Sub_0205107C, Sub_02051BA0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02051F88 f04f2de9
	sub      sp, sp, #0x14            ; 02051F8C 14d04de2
	mov      fp, r3                   ; 02051F90 03b0a0e1
	mov      r8, r2                   ; 02051F94 0280a0e1
	str      r0, [sp, #8]             ; 02051F98 08008de5
	tst      fp, #5                   ; 02051F9C 05001be3
	ldrbeq   r0, [r8, #8]             ; 02051FA0 0800d805
	str      r1, [sp, #0xc]           ; 02051FA4 0c108de5
	cmpeq    r0, #0                   ; 02051FA8 00005003
	addeq    sp, sp, #0x14            ; 02051FAC 14d08d02
	moveq    r0, r1                   ; 02051FB0 0100a001
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02051FB4 f08fbd08
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x454]         ; 02051FB8 54049fe5
	ldr      r1, [pc, #0x454]         ; 02051FBC 54149fe5
	ldr      r0, [r0, #4]             ; 02051FC0 040090e5
	cmp      r0, r1                   ; 02051FC4 010050e1
	ldreq    r7, [pc, #0x44c]         ; 02051FC8 4c749f05
	ldrne    r0, [r8, #0x58]          ; 02051FCC 58009815
	addne    r7, r0, #0x22            ; 02051FD0 22708012
	ands     r0, fp, #2               ; 02051FD4 02001be2
	str      r0, [sp, #0x10]          ; 02051FD8 10008de5
	movne    r4, #0x1c                ; 02051FDC 1c40a013
	bne      .loc_020521C8            ; 02051FE0 7800001a
	tst      fp, #0x10                ; 02051FE4 10001be3
	ldrbne   r0, [r8, #0x33]          ; 02051FE8 3300d815
	cmpne    r0, #0                   ; 02051FEC 00005013
	ldrne    r0, [r8, #0x70]          ; 02051FF0 70009815
	cmpne    r0, #0                   ; 02051FF4 00005013
	beq      .loc_020521C4            ; 02051FF8 7100000a
	mvn      r4, #0                   ; 02051FFC 0040e0e3
	mov      r5, r4                   ; 02052000 0450a0e1
	mov      r6, #0                   ; 02052004 0060a0e3
	bl       OsDisableIrq             ; 02052008 b9d4feeb
.loc_0205200C:
	mov      r1, #0xc                 ; 0205200C 0c10a0e3
	mla      sb, r4, r1, r8           ; 02052010 948129e0
	mov      lr, #0                   ; 02052014 00e0a0e3
	mov      r2, r1                   ; 02052018 0120a0e1
	b        .loc_0205205C            ; 0205201C 0e0000ea
.loc_02052020:
	cmp      r5, #0                   ; 02052020 000055e3
	blt      .loc_0205203C            ; 02052024 040000ba
	mla      r3, r5, r2, r8           ; 02052028 958223e0
	ldr      ip, [r3, #0x78]          ; 0205202C 78c093e5
	ldr      r3, [sl, #0x78]          ; 02052030 78309ae5
	cmp      ip, r3                   ; 02052034 03005ce1
	bhs      .loc_02052058            ; 02052038 0600002a
.loc_0205203C:
	cmp      r4, #0                   ; 0205203C 000054e3
	blt      .loc_02052054            ; 02052040 030000ba
	ldr      sl, [sl, #0x78]          ; 02052044 78a09ae5
	ldr      r3, [sb, #0x78]          ; 02052048 783099e5
	cmp      sl, r3                   ; 0205204C 03005ae1
	bhs      .loc_02052058            ; 02052050 0000002a
.loc_02052054:
	mov      r5, lr                   ; 02052054 0e50a0e1
.loc_02052058:
	add      lr, lr, #1               ; 02052058 01e08ee2
.loc_0205205C:
	cmp      lr, #4                   ; 0205205C 04005ee3
	bge      .loc_02052074            ; 02052060 030000aa
	mla      sl, lr, r1, r8           ; 02052064 9e812ae0
	ldr      r3, [sl, #0x70]          ; 02052068 70309ae5
	cmp      r3, #0                   ; 0205206C 000053e3
	bne      .loc_02052020            ; 02052070 eaffff1a
.loc_02052074:
	cmp      r5, #0                   ; 02052074 000055e3
	blt      .loc_02052150            ; 02052078 340000ba
	mov      r3, #0xc                 ; 0205207C 0c30a0e3
	mla      r2, r5, r3, r8           ; 02052080 958322e0
	ldr      sb, [r8, #0x24]          ; 02052084 249098e5
	ldr      r4, [r2, #0x70]          ; 02052088 704092e5
	ldr      r1, [r8, #0x50]          ; 0205208C 501098e5
	add      r4, sb, r4               ; 02052090 044089e0
	sub      r1, r4, r1               ; 02052094 011044e0
	lsr      r1, r1, #0x10            ; 02052098 2118a0e1
	lsl      r1, r1, #0x10            ; 0205209C 0118a0e1
	lsr      sb, r1, #0x10            ; 020520A0 2198a0e1
	lsl      r4, sb, #8               ; 020520A4 0944a0e1
	add      r1, r7, r6, lsl #3       ; 020520A8 861187e0
	orr      r4, r4, sb, asr #8       ; 020520AC 494484e1
	strh     r4, [r1, #0x18]          ; 020520B0 b841c1e1
	ldr      sl, [r8, #0x24]          ; 020520B4 24a098e5
	ldr      sb, [r2, #0x70]          ; 020520B8 709092e5
	ldr      r4, [r8, #0x50]          ; 020520BC 504098e5
	add      sb, sl, sb               ; 020520C0 09908ae0
	sub      r4, sb, r4               ; 020520C4 044049e0
	lsl      r4, r4, #0x10            ; 020520C8 0448a0e1
	lsr      sb, r4, #0x10            ; 020520CC 2498a0e1
	lsl      r4, sb, #8               ; 020520D0 0944a0e1
	orr      r4, r4, sb, asr #8       ; 020520D4 494484e1
	strh     r4, [r1, #0x1a]          ; 020520D8 ba41c1e1
	ldr      sl, [r8, #0x24]          ; 020520DC 24a098e5
	ldr      sb, [r2, #0x70]          ; 020520E0 709092e5
	ldr      r4, [r8, #0x50]          ; 020520E4 504098e5
	add      sb, sl, sb               ; 020520E8 09908ae0
	sub      sb, sb, r4               ; 020520EC 049049e0
	ldr      r4, [r2, #0x74]          ; 020520F0 744092e5
	add      r6, r6, #1               ; 020520F4 016086e2
	add      r4, sb, r4               ; 020520F8 044089e0
	lsr      r4, r4, #0x10            ; 020520FC 2448a0e1
	lsl      r4, r4, #0x10            ; 02052100 0448a0e1
	lsr      sb, r4, #0x10            ; 02052104 2498a0e1
	lsl      r4, sb, #8               ; 02052108 0944a0e1
	orr      r4, r4, sb, asr #8       ; 0205210C 494484e1
	strh     r4, [r1, #0x1c]          ; 02052110 bc41c1e1
	ldr      sb, [r8, #0x24]          ; 02052114 249098e5
	ldr      r4, [r2, #0x70]          ; 02052118 704092e5
	ldr      r2, [r2, #0x74]          ; 0205211C 742092e5
	add      sl, sb, r4               ; 02052120 04a089e0
	ldr      sb, [r8, #0x50]          ; 02052124 509098e5
	mov      r4, r5                   ; 02052128 0540a0e1
	sub      r5, sl, sb               ; 0205212C 09504ae0
	add      r2, r5, r2               ; 02052130 022085e0
	lsl      r2, r2, #0x10            ; 02052134 0228a0e1
	lsr      sb, r2, #0x10            ; 02052138 2298a0e1
	sub      r5, r3, #0xd             ; 0205213C 0d5043e2
	lsl      r2, sb, #8               ; 02052140 0924a0e1
	orr      r2, r2, sb, asr #8       ; 02052144 492482e1
	strh     r2, [r1, #0x1e]          ; 02052148 be21c1e1
	b        .loc_0205200C            ; 0205214C aeffffea
.loc_02052150:
	bl       OsRestoreIrq             ; 02052150 6cd4feeb
	lsl      r0, r6, #3               ; 02052154 8601a0e1
	ldr      r1, [pc, #0x2c0]         ; 02052158 c0129fe5
	add      r2, r0, #2               ; 0205215C 022080e2
	orr      r2, r2, r1               ; 02052160 012082e1
	lsr      r1, r2, #0x10            ; 02052164 2218a0e1
	lsl      r1, r1, #0x10            ; 02052168 0118a0e1
	lsr      r4, r1, #0x10            ; 0205216C 2148a0e1
	lsl      r1, r2, #0x10            ; 02052170 0218a0e1
	lsl      r3, r4, #8               ; 02052174 0434a0e1
	orr      r3, r3, r4, asr #8       ; 02052178 443483e1
	lsr      r2, r1, #0x10            ; 0205217C 2128a0e1
	lsl      r1, r2, #8               ; 02052180 0214a0e1
	strh     r3, [r7, #0x14]          ; 02052184 b431c7e1
	orr      r1, r1, r2, asr #8       ; 02052188 421481e1
	strh     r1, [r7, #0x16]          ; 0205218C b611c7e1
	ldr      r1, [pc, #0x28c]         ; 02052190 8c129fe5
	ldrh     r2, [r8, #0x3a]          ; 02052194 ba23d8e1
	ldrh     r1, [r1, #4]             ; 02052198 b410d1e1
	add      r4, r0, #0x18            ; 0205219C 184080e2
	cmp      r2, r1                   ; 020521A0 010052e1
	movhs    r2, r1                   ; 020521A4 0120a021
	sub      r1, r2, #4               ; 020521A8 041042e2
	sub      r1, r1, r0               ; 020521AC 001041e0
	ldr      r0, [sp, #0xc]           ; 020521B0 0c009de5
	cmp      r0, r1                   ; 020521B4 010050e1
	bichi    r0, r1, #1               ; 020521B8 0100c183
	strhi    r0, [sp, #0xc]           ; 020521BC 0c008d85
	b        .loc_020521C8            ; 020521C0 000000ea
.loc_020521C4:
	mov      r4, #0x14                ; 020521C4 1440a0e3
.loc_020521C8:
	ldr      r0, [pc, #0x254]         ; 020521C8 54029fe5
	ldr      r1, [sp, #0xc]           ; 020521CC 0c109de5
	ldr      r3, [r0, #0x50]          ; 020521D0 503090e5
	add      r1, r4, r1               ; 020521D4 011084e0
	lsl      r2, r1, #0x10            ; 020521D8 0128a0e1
	lsr      r1, r3, #0x10            ; 020521DC 2318a0e1
	lsl      r1, r1, #0x10            ; 020521E0 0118a0e1
	lsr      r3, r1, #0x10            ; 020521E4 2138a0e1
	lsl      r1, r3, #8               ; 020521E8 0314a0e1
	orr      r1, r1, r3, asr #8       ; 020521EC 431481e1
	strh     r1, [r7, #-0xc]          ; 020521F0 bc1047e1
	ldr      r1, [r0, #0x50]          ; 020521F4 501090e5
	lsr      r3, r2, #0x10            ; 020521F8 2238a0e1
	lsl      r1, r1, #0x10            ; 020521FC 0118a0e1
	lsr      r2, r1, #0x10            ; 02052200 2128a0e1
	lsl      r1, r2, #8               ; 02052204 0214a0e1
	orr      r1, r1, r2, asr #8       ; 02052208 421481e1
	strh     r1, [r7, #-0xa]          ; 0205220C ba1047e1
	ldr      r1, [r8, #0x1c]          ; 02052210 1c1098e5
	lsl      r2, r3, #8               ; 02052214 0324a0e1
	lsr      r1, r1, #0x10            ; 02052218 2118a0e1
	lsl      r1, r1, #0x10            ; 0205221C 0118a0e1
	lsr      r5, r1, #0x10            ; 02052220 2158a0e1
	lsl      r1, r5, #8               ; 02052224 0514a0e1
	orr      r1, r1, r5, asr #8       ; 02052228 451481e1
	strh     r1, [r7, #-8]            ; 0205222C b81047e1
	ldr      r1, [r8, #0x1c]          ; 02052230 1c1098e5
	mov      r5, #0x600               ; 02052234 065ca0e3
	lsl      r1, r1, #0x10            ; 02052238 0118a0e1
	lsr      r6, r1, #0x10            ; 0205223C 2168a0e1
	lsl      r1, r6, #8               ; 02052240 0614a0e1
	orr      r1, r1, r6, asr #8       ; 02052244 461481e1
	strh     r1, [r7, #-6]            ; 02052248 b61047e1
	orr      r1, r2, r3, asr #8       ; 0205224C 431482e1
	strh     r5, [r7, #-4]            ; 02052250 b45047e1
	strh     r1, [r7, #-2]            ; 02052254 b21047e1
	ldrh     r5, [r8, #0xa]           ; 02052258 ba50d8e1
	lsl      r3, r4, #2               ; 0205225C 0431a0e1
	mov      r2, #0                   ; 02052260 0020a0e3
	lsl      r1, r5, #8               ; 02052264 0514a0e1
	orr      r1, r1, r5, asr #8       ; 02052268 451481e1
	strh     r1, [r7]                 ; 0205226C b010c7e1
	ldr      r1, [sp, #0x10]          ; 02052270 10109de5
	ldrh     r5, [r8, #0x18]          ; 02052274 b851d8e1
	cmp      r1, #0                   ; 02052278 000051e3
	lsl      r1, r5, #8               ; 0205227C 0514a0e1
	orr      r1, r1, r5, asr #8       ; 02052280 451481e1
	strh     r1, [r7, #2]             ; 02052284 b210c7e1
	ldr      r1, [r8, #0x34]          ; 02052288 341098e5
	lsr      r1, r1, #0x10            ; 0205228C 2118a0e1
	lsl      r1, r1, #0x10            ; 02052290 0118a0e1
	lsr      r5, r1, #0x10            ; 02052294 2158a0e1
	lsl      r1, r5, #8               ; 02052298 0514a0e1
	orr      r1, r1, r5, asr #8       ; 0205229C 451481e1
	strh     r1, [r7, #4]             ; 020522A0 b410c7e1
	ldr      r1, [r8, #0x34]          ; 020522A4 341098e5
	lsl      r1, r1, #0x10            ; 020522A8 0118a0e1
	lsr      r5, r1, #0x10            ; 020522AC 2158a0e1
	lsl      r1, r5, #8               ; 020522B0 0514a0e1
	orr      r1, r1, r5, asr #8       ; 020522B4 451481e1
	strh     r1, [r7, #6]             ; 020522B8 b610c7e1
	ldr      r6, [r8, #0x24]          ; 020522BC 246098e5
	lsr      r1, r6, #0x10            ; 020522C0 2618a0e1
	lsl      r1, r1, #0x10            ; 020522C4 0118a0e1
	lsr      r5, r1, #0x10            ; 020522C8 2158a0e1
	lsl      r1, r5, #8               ; 020522CC 0514a0e1
	str      r6, [r8, #0x28]          ; 020522D0 286088e5
	orr      r1, r1, r5, asr #8       ; 020522D4 451481e1
	strh     r1, [r7, #8]             ; 020522D8 b810c7e1
	ldr      r6, [r8, #0x24]          ; 020522DC 246098e5
	lsl      r1, r6, #0x10            ; 020522E0 0618a0e1
	lsr      r5, r1, #0x10            ; 020522E4 2158a0e1
	lsl      r1, r5, #8               ; 020522E8 0514a0e1
	str      r6, [r8, #0x28]          ; 020522EC 286088e5
	orr      r1, r1, r5, asr #8       ; 020522F0 451481e1
	strh     r1, [r7, #0xa]           ; 020522F4 ba10c7e1
	strb     r3, [r7, #0xc]           ; 020522F8 0c30c7e5
	strb     fp, [r7, #0xd]           ; 020522FC 0db0c7e5
	ldr      r3, [r8, #0x48]          ; 02052300 483098e5
	ldr      r1, [r8, #0x50]          ; 02052304 501098e5
	sub      r1, r3, r1               ; 02052308 011043e0
	strh     r1, [r8, #0x30]          ; 0205230C b013c8e1
	ldrh     r3, [r8, #0x30]          ; 02052310 b033d8e1
	lsl      r1, r3, #8               ; 02052314 0314a0e1
	orr      r1, r1, r3, asr #8       ; 02052318 431481e1
	strh     r1, [r7, #0xe]           ; 0205231C be10c7e1
	strh     r2, [r7, #0x10]          ; 02052320 b021c7e1
	strh     r2, [r7, #0x12]          ; 02052324 b221c7e1
	beq      .loc_02052378            ; 02052328 1200000a
	ldrh     r1, [r0, #4]             ; 0205232C b410d0e1
	ldr      r3, [pc, #0xf0]          ; 02052330 f0309fe5
	mov      r2, #0x204               ; 02052334 812fa0e3
	add      r1, r1, #0x2040000       ; 02052338 811781e2
	lsr      r1, r1, #0x10            ; 0205233C 2118a0e1
	lsl      r1, r1, #0x10            ; 02052340 0118a0e1
	lsr      r5, r1, #0x10            ; 02052344 2158a0e1
	lsl      r1, r5, #8               ; 02052348 0514a0e1
	orr      r1, r1, r5, asr #8       ; 0205234C 451481e1
	strh     r1, [r7, #0x14]          ; 02052350 b411c7e1
	ldrh     r0, [r0, #4]             ; 02052354 b400d0e1
	add      r0, r0, #0x2040000       ; 02052358 810780e2
	lsl      r0, r0, #0x10            ; 0205235C 0008a0e1
	lsr      r1, r0, #0x10            ; 02052360 2018a0e1
	lsl      r0, r1, #8               ; 02052364 0104a0e1
	orr      r0, r0, r1, asr #8       ; 02052368 410480e1
	strh     r0, [r7, #0x16]          ; 0205236C b601c7e1
	strh     r3, [r7, #0x18]          ; 02052370 b831c7e1
	strh     r2, [r7, #0x1a]          ; 02052374 ba21c7e1
.loc_02052378:
	tst      fp, #0x10                ; 02052378 10001be3
	mov      r0, #0                   ; 0205237C 0000a0e3
	beq      .loc_02052390            ; 02052380 0200000a
	strb     r0, [r8, #0x32]          ; 02052384 3200c8e5
	bl       OsGetTick                ; 02052388 abd1feeb
	str      r0, [r8, #0x2c]          ; 0205238C 2c0088e5
.loc_02052390:
	sub      r0, r7, #0xc             ; 02052390 0c0047e2
	add      r1, r4, #0xc             ; 02052394 0c1084e2
	mov      r2, #0                   ; 02052398 0020a0e3
	bl       Sub_02050F74             ; 0205239C f4faffeb
	mov      r2, r0                   ; 020523A0 0020a0e1
	ldr      r0, [sp, #8]             ; 020523A4 08009de5
	ldr      r1, [sp, #0xc]           ; 020523A8 0c109de5
	bl       Sub_02050F74             ; 020523AC f0faffeb
	lsl      r0, r0, #0x10            ; 020523B0 0008a0e1
	lsr      r0, r0, #0x10            ; 020523B4 2008a0e1
	bl       Sub_0205107C             ; 020523B8 2ffbffeb
	lsl      r1, r0, #8               ; 020523BC 0014a0e1
	orr      r0, r1, r0, asr #8       ; 020523C0 400481e1
	strh     r0, [r7, #0x10]          ; 020523C4 b001c7e1
	ldr      r1, [r8, #0x34]          ; 020523C8 341098e5
	ldr      r0, [sp, #0xc]           ; 020523CC 0c009de5
	tst      fp, #3                   ; 020523D0 03001be3
	add      r0, r1, r0               ; 020523D4 000081e0
	str      r0, [r8, #0x34]          ; 020523D8 340088e5
	addne    r0, r0, #1               ; 020523DC 01008012
	strne    r0, [r8, #0x34]          ; 020523E0 34008815
	ldr      r5, [r8, #0x1c]          ; 020523E4 1c5098e5
	mov      r1, r4                   ; 020523E8 0410a0e1
	ldr      r2, [sp, #8]             ; 020523EC 08209de5
	ldr      r3, [sp, #0xc]           ; 020523F0 0c309de5
	mov      r0, r7                   ; 020523F4 0700a0e1
	str      r5, [sp]                 ; 020523F8 00508de5
	mov      r4, #6                   ; 020523FC 0640a0e3
	str      r4, [sp, #4]             ; 02052400 04408de5
	bl       Sub_02051BA0             ; 02052404 e5fdffeb
	ldr      r0, [sp, #0xc]           ; 02052408 0c009de5
	add      sp, sp, #0x14            ; 0205240C 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02052410 f08fbde8
	.word    0x0215C1E0          ; 02052414
	.word    0x021653C0          ; 02052418
	.word    0x02165066          ; 0205241C
	.word    0x01010500          ; 02052420
	.word    0x02164F88          ; 02052424
	.word    0x00000101          ; 02052428


Sub_0205242C::
; General logic (not yet identified)
; arm at 0x0205242C, 0xB0 bytes
; calls: Sub_02008260, Sub_0205125C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205242C 70402de9
	mov      r6, r0                   ; 02052430 0060a0e1
	mov      r3, #0x200               ; 02052434 023ca0e3
	add      r0, r6, #8               ; 02052438 080086e2
	add      r1, r6, #0x12            ; 0205243C 121086e2
	mov      r2, #0xa                 ; 02052440 0a20a0e3
	strh     r3, [r6, #6]             ; 02052444 b630c6e1
	bl       Sub_02008260             ; 02052448 84d7feeb
	ldr      r5, [pc, #0x80]          ; 0205244C 80509fe5
	mov      r4, #6                   ; 02052450 0640a0e3
	mov      r0, r5                   ; 02052454 0500a0e1
	mov      r2, r4                   ; 02052458 0420a0e1
	add      r1, r6, #8               ; 0205245C 081086e2
	bl       Sub_02008260             ; 02052460 7ed7feeb
	ldr      r3, [pc, #0x6c]          ; 02052464 6c309fe5
	mov      r2, r4                   ; 02052468 0420a0e1
	ldr      r1, [r3, #0x50]          ; 0205246C 501093e5
	add      r0, r6, #0x12            ; 02052470 120086e2
	lsr      r1, r1, #0x10            ; 02052474 2118a0e1
	lsl      r1, r1, #0x10            ; 02052478 0118a0e1
	lsr      ip, r1, #0x10            ; 0205247C 21c8a0e1
	lsl      r1, ip, #8               ; 02052480 0c14a0e1
	orr      r1, r1, ip, asr #8       ; 02052484 4c1481e1
	strh     r1, [r6, #0xe]           ; 02052488 be10c6e1
	ldr      r3, [r3, #0x50]          ; 0205248C 503093e5
	sub      r1, r6, #0xe             ; 02052490 0e1046e2
	lsl      r3, r3, #0x10            ; 02052494 0338a0e1
	lsr      ip, r3, #0x10            ; 02052498 23c8a0e1
	lsl      r3, ip, #8               ; 0205249C 0c34a0e1
	orr      r3, r3, ip, asr #8       ; 020524A0 4c3483e1
	strh     r3, [r6, #0x10]          ; 020524A4 b031c6e1
	bl       Sub_02008260             ; 020524A8 6cd7feeb
	mov      r0, r5                   ; 020524AC 0500a0e1
	mov      r2, r4                   ; 020524B0 0420a0e1
	sub      r1, r6, #8               ; 020524B4 081046e2
	bl       Sub_02008260             ; 020524B8 68d7feeb
	sub      r0, r6, #0xe             ; 020524BC 0e0046e2
	mov      r1, #0x2a                ; 020524C0 2a10a0e3
	mov      r2, #0                   ; 020524C4 0020a0e3
	mov      r3, r2                   ; 020524C8 0230a0e1
	bl       Sub_0205125C             ; 020524CC 62fbffeb
	pop      {r4, r5, r6, pc}         ; 020524D0 7080bde8
	.word    0x02164FF0          ; 020524D4
	.word    0x02164F88          ; 020524D8


Timer_020524DC::
; General logic (not yet identified)
; arm at 0x020524DC, 0x148 bytes, class: timer
; calls: Strlen_02051230, Timer_0205186C, Sub_0205242C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020524DC f8402de9
	mov      r6, r0                   ; 020524E0 0060a0e1
	cmp      r1, #0x1c                ; 020524E4 1c0051e3
	poplo    {r3, r4, r5, r6, r7, pc} ; 020524E8 f880bd38
	ldr      r1, [pc, #0x124]         ; 020524EC 24119fe5
	add      r0, r6, #8               ; 020524F0 080086e2
	bl       Strlen_02051230          ; 020524F4 4dfbffeb
	cmp      r0, #0                   ; 020524F8 000050e3
	ldrne    r0, [pc, #0x118]         ; 020524FC 18019f15
	ldrne    r0, [r0, #0x50]          ; 02052500 50009015
	cmpne    r0, #0                   ; 02052504 00005013
	popeq    {r3, r4, r5, r6, r7, pc} ; 02052508 f880bd08
	ldrh     r0, [r6]                 ; 0205250C b000d6e1
	cmp      r0, #0x100               ; 02052510 010c50e3
	ldrheq   r0, [r6, #2]             ; 02052514 b200d601
	cmpeq    r0, #8                   ; 02052518 08005003
	ldrheq   r1, [r6, #4]             ; 0205251C b410d601
	ldreq    r0, [pc, #0xf8]          ; 02052520 f8009f05
	cmpeq    r1, r0                   ; 02052524 00005101
	popne    {r3, r4, r5, r6, r7, pc} ; 02052528 f880bd18
	ldrh     r1, [r6, #6]             ; 0205252C b610d6e1
	lsl      r0, r1, #8               ; 02052530 0104a0e1
	orr      r0, r0, r1, asr #8       ; 02052534 410480e1
	lsl      r0, r0, #0x10            ; 02052538 0008a0e1
	lsr      r4, r0, #0x10            ; 0205253C 2048a0e1
	cmp      r4, #1                   ; 02052540 010054e3
	beq      .loc_02052550            ; 02052544 0100000a
	cmp      r4, #2                   ; 02052548 020054e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0205254C f880bd18
.loc_02052550:
	ldrh     r5, [r6, #0x10]          ; 02052550 b051d6e1
	ldrh     r3, [r6, #0xe]           ; 02052554 be30d6e1
	ldrh     lr, [r6, #0x1a]          ; 02052558 bae1d6e1
	lsl      r0, r5, #8               ; 0205255C 0504a0e1
	lsl      r1, r3, #8               ; 02052560 0314a0e1
	orr      r3, r1, r3, asr #8       ; 02052564 433481e1
	orr      r1, r0, r5, asr #8       ; 02052568 451480e1
	lsl      r0, r3, #0x10            ; 0205256C 0308a0e1
	lsl      r1, r1, #0x10            ; 02052570 0118a0e1
	ldrh     ip, [r6, #0x18]          ; 02052574 b8c1d6e1
	ldr      r2, [pc, #0x9c]          ; 02052578 9c209fe5
	lsr      r3, r0, #0x10            ; 0205257C 2038a0e1
	lsr      r1, r1, #0x10            ; 02052580 2118a0e1
	ldr      r0, [r2, #0x50]          ; 02052584 500092e5
	orr      r1, r1, r3, lsl #16      ; 02052588 031881e1
	lsl      r3, ip, #8               ; 0205258C 0c34a0e1
	lsl      r2, lr, #8               ; 02052590 0e24a0e1
	orr      ip, r3, ip, asr #8       ; 02052594 4cc483e1
	orr      r3, r2, lr, asr #8       ; 02052598 4e3482e1
	lsl      r2, ip, #0x10            ; 0205259C 0c28a0e1
	lsl      r3, r3, #0x10            ; 020525A0 0338a0e1
	lsr      ip, r2, #0x10            ; 020525A4 22c8a0e1
	lsr      r2, r3, #0x10            ; 020525A8 2328a0e1
	mov      r5, #1                   ; 020525AC 0150a0e3
	cmp      r1, r0                   ; 020525B0 000051e1
	movne    r5, #0                   ; 020525B4 0050a013
	orr      r2, r2, ip, lsl #16      ; 020525B8 0c2882e1
	mov      r7, #1                   ; 020525BC 0170a0e3
	cmp      r0, r2                   ; 020525C0 020050e1
	movne    r7, #0                   ; 020525C4 0070a013
	cmp      r5, #0                   ; 020525C8 000055e3
	bne      .loc_020525DC            ; 020525CC 0200001a
	mov      r2, r7                   ; 020525D0 0720a0e1
	add      r0, r6, #8               ; 020525D4 080086e2
	bl       Timer_0205186C           ; 020525D8 a3fcffeb
.loc_020525DC:
	cmp      r4, #1                   ; 020525DC 010054e3
	bne      .loc_020525F8            ; 020525E0 0400001a
	cmp      r7, #0                   ; 020525E4 000057e3
	beq      .loc_020525F8            ; 020525E8 0200000a
	mov      r0, r6                   ; 020525EC 0600a0e1
	bl       Sub_0205242C             ; 020525F0 8dffffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020525F4 f880bde8
.loc_020525F8:
	cmp      r4, #2                   ; 020525F8 020054e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020525FC f880bd18
	cmp      r7, #0                   ; 02052600 000057e3
	cmpne    r5, #0                   ; 02052604 00005513
	ldrne    r0, [pc, #0xc]           ; 02052608 0c009f15
	movne    r1, #1                   ; 0205260C 0110a013
	strbne   r1, [r0, #1]             ; 02052610 0110c015
	pop      {r3, r4, r5, r6, r7, pc} ; 02052614 f880bde8
	.word    0x02164FF0          ; 02052618
	.word    0x02164F88          ; 0205261C
	.word    0x00000406          ; 02052620


Sub_02052624::
; General logic (not yet identified)
; arm at 0x02052624, 0xD4 bytes
; calls: Sub_0205113C, Sub_02051600, Sub_020516C8, Sub_02051BA0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02052624 f8402de9
	sub      sp, sp, #8               ; 02052628 08d04de2
	mov      r6, r0                   ; 0205262C 0060a0e1
	ldrh     r4, [r6, #0xe]           ; 02052630 be40d6e1
	ldrh     r3, [r6, #0xc]           ; 02052634 bc30d6e1
	mov      r5, r1                   ; 02052638 0150a0e1
	lsl      r0, r4, #8               ; 0205263C 0404a0e1
	lsl      r1, r3, #8               ; 02052640 0314a0e1
	orr      r3, r1, r3, asr #8       ; 02052644 433481e1
	orr      r1, r0, r4, asr #8       ; 02052648 441480e1
	lsl      r0, r3, #0x10            ; 0205264C 0308a0e1
	lsl      r1, r1, #0x10            ; 02052650 0118a0e1
	lsr      r3, r0, #0x10            ; 02052654 2038a0e1
	lsr      r0, r1, #0x10            ; 02052658 2108a0e1
	orr      r0, r0, r3, lsl #16      ; 0205265C 030880e1
	mov      r4, r2                   ; 02052660 0240a0e1
	bl       Sub_0205113C             ; 02052664 b4faffeb
	movs     r7, r0                   ; 02052668 0070b0e1
	addeq    sp, sp, #8               ; 0205266C 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02052670 f880bd08
	bl       Sub_02051600             ; 02052674 e1fbffeb
	cmp      r0, #0                   ; 02052678 000050e3
	bne      .loc_02052690            ; 0205267C 0300001a
	mov      r0, r7                   ; 02052680 0700a0e1
	bl       Sub_020516C8             ; 02052684 0ffcffeb
	add      sp, sp, #8               ; 02052688 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0205268C f880bde8
.loc_02052690:
	ldrh     r0, [r5, #2]             ; 02052690 b200d5e1
	mov      r2, #0                   ; 02052694 0020a0e3
	strb     r2, [r5]                 ; 02052698 0020c5e5
	add      r0, r0, #8               ; 0205269C 080080e2
	add      r0, r0, r0, lsr #16      ; 020526A0 200880e0
	strh     r0, [r5, #2]             ; 020526A4 b200c5e1
	ldrh     ip, [r6, #0xe]           ; 020526A8 bec0d6e1
	ldrh     r6, [r6, #0xc]           ; 020526AC bc60d6e1
	mov      r0, r5                   ; 020526B0 0500a0e1
	lsl      r1, ip, #8               ; 020526B4 0c14a0e1
	lsl      r3, r6, #8               ; 020526B8 0634a0e1
	orr      r5, r3, r6, asr #8       ; 020526BC 465483e1
	orr      r3, r1, ip, asr #8       ; 020526C0 4c3481e1
	lsl      r1, r5, #0x10            ; 020526C4 0518a0e1
	lsl      r3, r3, #0x10            ; 020526C8 0338a0e1
	lsr      r5, r1, #0x10            ; 020526CC 2158a0e1
	lsr      r1, r3, #0x10            ; 020526D0 2318a0e1
	orr      r5, r1, r5, lsl #16      ; 020526D4 055881e1
	mov      r1, r4                   ; 020526D8 0410a0e1
	mov      r3, r2                   ; 020526DC 0230a0e1
	str      r5, [sp]                 ; 020526E0 00508de5
	mov      r4, #1                   ; 020526E4 0140a0e3
	str      r4, [sp, #4]             ; 020526E8 04408de5
	bl       Sub_02051BA0             ; 020526EC 2bfdffeb
	add      sp, sp, #8               ; 020526F0 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020526F4 f880bde8


Sub_020526F8::
; Contains a loop
; arm at 0x020526F8, 0x100 bytes
; calls: OsDisableIrq, Sub_02008260, Sub_02005764, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020526F8 f0412de9
	mov      r8, r0                   ; 020526FC 0080a0e1
	mov      r7, r1                   ; 02052700 0170a0e1
	mov      r6, r2                   ; 02052704 0260a0e1
	bl       OsDisableIrq             ; 02052708 f9d2feeb
	; ptr 0x0215C1E0
	ldr      r1, [pc, #0xe0]          ; 0205270C e0109fe5
	mov      r5, r0                   ; 02052710 0050a0e1
	ldr      r1, [r1, #8]             ; 02052714 081091e5
	cmp      r1, #0                   ; 02052718 000051e3
	beq      .loc_020527E8            ; 0205271C 3100000a
.loc_02052720:
	ldr      r4, [r1, #0xa4]          ; 02052720 a44091e5
	cmp      r4, #0                   ; 02052724 000054e3
	ldrne    r3, [r4]                 ; 02052728 00309415
	cmpne    r3, #0                   ; 0205272C 00005313
	beq      .loc_020527DC            ; 02052730 2900000a
	ldrb     r0, [r4, #8]             ; 02052734 0800d4e5
	cmp      r0, #0xb                 ; 02052738 0b0050e3
	ldrheq   r2, [r7, #4]             ; 0205273C b420d701
	lsleq    r0, r3, #0x10            ; 02052740 0308a001
	cmpeq    r2, r0, lsr #16          ; 02052744 20085201
	ldrheq   r2, [r4, #0xa]           ; 02052748 ba20d401
	ldrheq   r0, [r7, #6]             ; 0205274C b600d701
	cmpeq    r2, r0                   ; 02052750 00005201
	ldreq    r0, [r4, #0x50]          ; 02052754 50009405
	cmpeq    r0, #0                   ; 02052758 00005003
	bne      .loc_020527DC            ; 0205275C 1e00001a
	ldrh     lr, [r8, #0xe]           ; 02052760 bee0d8e1
	ldrh     ip, [r8, #0xc]           ; 02052764 bcc0d8e1
	ldr      r0, [r4, #0x1c]          ; 02052768 1c0094e5
	lsl      r2, lr, #8               ; 0205276C 0e24a0e1
	lsl      r3, ip, #8               ; 02052770 0c34a0e1
	orr      ip, r3, ip, asr #8       ; 02052774 4cc483e1
	orr      r3, r2, lr, asr #8       ; 02052778 4e3482e1
	lsl      r2, ip, #0x10            ; 0205277C 0c28a0e1
	lsl      r3, r3, #0x10            ; 02052780 0338a0e1
	lsr      ip, r2, #0x10            ; 02052784 22c8a0e1
	lsr      r2, r3, #0x10            ; 02052788 2328a0e1
	orr      r2, r2, ip, lsl #16      ; 0205278C 0c2882e1
	cmp      r0, r2                   ; 02052790 020050e1
	bne      .loc_020527DC            ; 02052794 1000001a
	ldr      r1, [r4, #0x48]          ; 02052798 481094e5
	sub      r0, r6, #8               ; 0205279C 080046e2
	cmp      r0, r1                   ; 020527A0 010050e1
	strhi    r1, [r4, #0x50]          ; 020527A4 50108485
	strls    r0, [r4, #0x50]          ; 020527A8 50008495
	ldr      r1, [r4, #0x4c]          ; 020527AC 4c1094e5
	ldr      r2, [r4, #0x50]          ; 020527B0 502094e5
	add      r0, r7, #8               ; 020527B4 080087e2
	bl       Sub_02008260             ; 020527B8 a8d6feeb
	ldr      r0, [r4, #4]             ; 020527BC 040094e5
	cmp      r0, #3                   ; 020527C0 030050e3
	bne      .loc_020527E8            ; 020527C4 0700001a
	mov      r0, #0                   ; 020527C8 0000a0e3
	str      r0, [r4, #4]             ; 020527CC 040084e5
	ldr      r0, [r4]                 ; 020527D0 000094e5
	bl       Sub_02005764             ; 020527D4 e2cbfeeb
	b        .loc_020527E8            ; 020527D8 020000ea
.loc_020527DC:
	ldr      r1, [r1, #0x68]          ; 020527DC 681091e5
	cmp      r1, #0                   ; 020527E0 000051e3
	bne      .loc_02052720            ; 020527E4 cdffff1a
.loc_020527E8:
	mov      r0, r5                   ; 020527E8 0500a0e1
	bl       OsRestoreIrq             ; 020527EC c5d2feeb
	pop      {r4, r5, r6, r7, r8, pc} ; 020527F0 f081bde8
	.word    0x0215C1E0          ; 020527F4


Sub_020527F8::
; General logic (not yet identified)
; arm at 0x020527F8, 0x60 bytes
; calls: Sub_02051160, Sub_0205119C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020527F8 38402de9
	movs     r5, r0                   ; 020527FC 0050b0e1
	mov      r4, r1                   ; 02052800 0140a0e1
	beq      .loc_02052850            ; 02052804 1100000a
	bl       Sub_02051160             ; 02052808 54faffeb
	cmp      r0, #0                   ; 0205280C 000050e3
	bne      .loc_02052850            ; 02052810 0e00001a
	mov      r0, r5                   ; 02052814 0500a0e1
	bl       Sub_0205119C             ; 02052818 5ffaffeb
	cmp      r0, #0                   ; 0205281C 000050e3
	bne      .loc_02052850            ; 02052820 0a00001a
	cmp      r4, #0                   ; 02052824 000054e3
	beq      .loc_02052850            ; 02052828 0800000a
	mov      r0, r4                   ; 0205282C 0400a0e1
	bl       Sub_02051160             ; 02052830 4afaffeb
	cmp      r0, #0                   ; 02052834 000050e3
	bne      .loc_02052850            ; 02052838 0400001a
	mov      r0, r4                   ; 0205283C 0400a0e1
	bl       Sub_0205119C             ; 02052840 55faffeb
	cmp      r0, #0                   ; 02052844 000050e3
	moveq    r0, #1                   ; 02052848 0100a003
	popeq    {r3, r4, r5, pc}         ; 0205284C 3880bd08
.loc_02052850:
	mov      r0, #0                   ; 02052850 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02052854 3880bde8


Sub_02052858::
; General logic (not yet identified)
; arm at 0x02052858, 0xD8 bytes
; calls: Sub_02051090, Sub_020527F8, Sub_020526F8, Sub_02052624
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02052858 f0412de9
	mov      r4, r2                   ; 0205285C 0240a0e1
	mov      r6, r0                   ; 02052860 0060a0e1
	mov      r5, r1                   ; 02052864 0150a0e1
	cmp      r4, #8                   ; 02052868 080054e3
	poplo    {r4, r5, r6, r7, r8, pc} ; 0205286C f081bd38
	mov      r0, r5                   ; 02052870 0500a0e1
	mov      r1, r4                   ; 02052874 0410a0e1
	bl       Sub_02051090             ; 02052878 04faffeb
	ldr      r1, [pc, #0xa8]          ; 0205287C a8109fe5
	cmp      r0, r1                   ; 02052880 010050e1
	popne    {r4, r5, r6, r7, r8, pc} ; 02052884 f081bd18
	ldrh     r0, [r6, #0x12]          ; 02052888 b201d6e1
	ldrh     r8, [r6, #0x10]          ; 0205288C b081d6e1
	ldrh     r7, [r6, #0xe]           ; 02052890 be70d6e1
	ldrh     lr, [r6, #0xc]           ; 02052894 bce0d6e1
	lsl      r2, r8, #8               ; 02052898 0824a0e1
	orr      r2, r2, r8, asr #8       ; 0205289C 482482e1
	lsl      ip, lr, #8               ; 020528A0 0ec4a0e1
	lsl      r2, r2, #0x10            ; 020528A4 0228a0e1
	lsl      r3, r7, #8               ; 020528A8 0734a0e1
	orr      lr, ip, lr, asr #8       ; 020528AC 4ee48ce1
	lsl      r1, r0, #8               ; 020528B0 0014a0e1
	orr      ip, r3, r7, asr #8       ; 020528B4 47c483e1
	orr      r3, r1, r0, asr #8       ; 020528B8 403481e1
	lsl      r0, lr, #0x10            ; 020528BC 0e08a0e1
	lsl      r1, ip, #0x10            ; 020528C0 0c18a0e1
	lsr      ip, r0, #0x10            ; 020528C4 20c8a0e1
	lsr      r0, r1, #0x10            ; 020528C8 2108a0e1
	lsl      r3, r3, #0x10            ; 020528CC 0338a0e1
	lsr      r2, r2, #0x10            ; 020528D0 2228a0e1
	lsr      r1, r3, #0x10            ; 020528D4 2318a0e1
	orr      r0, r0, ip, lsl #16      ; 020528D8 0c0880e1
	orr      r1, r1, r2, lsl #16      ; 020528DC 021881e1
	bl       Sub_020527F8             ; 020528E0 c4ffffeb
	cmp      r0, #0                   ; 020528E4 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020528E8 f081bd08
	ldrb     r0, [r5]                 ; 020528EC 0000d5e5
	cmp      r0, #0                   ; 020528F0 000050e3
	beq      .loc_02052904            ; 020528F4 0200000a
	cmp      r0, #8                   ; 020528F8 080050e3
	beq      .loc_02052918            ; 020528FC 0500000a
	pop      {r4, r5, r6, r7, r8, pc} ; 02052900 f081bde8
.loc_02052904:
	mov      r0, r6                   ; 02052904 0600a0e1
	mov      r1, r5                   ; 02052908 0510a0e1
	mov      r2, r4                   ; 0205290C 0420a0e1
	bl       Sub_020526F8             ; 02052910 78ffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02052914 f081bde8
.loc_02052918:
	mov      r0, r6                   ; 02052918 0600a0e1
	mov      r1, r5                   ; 0205291C 0510a0e1
	mov      r2, r4                   ; 02052920 0420a0e1
	bl       Sub_02052624             ; 02052924 3effffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02052928 f081bde8
	.word    0x0000FFFF          ; 0205292C


Sub_02052930::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02052930, 0xD4 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02052930 70402de9
	; ptr 0x0215C1E0
	ldr      r2, [pc, #0xc4]          ; 02052934 c4209fe5
	ldr      ip, [r2, #8]             ; 02052938 08c092e5
	cmp      ip, #0                   ; 0205293C 00005ce3
	beq      .loc_020529F8            ; 02052940 2c00000a
.loc_02052944:
	ldr      r3, [ip, #0xa4]          ; 02052944 a4309ce5
	cmp      r3, #0                   ; 02052948 000053e3
	ldrne    r2, [r3]                 ; 0205294C 00209315
	cmpne    r2, #0                   ; 02052950 00005213
	beq      .loc_020529EC            ; 02052954 2400000a
	ldrb     r2, [r3, #8]             ; 02052958 0820d3e5
	cmp      r2, #1                   ; 0205295C 010052e3
	bne      .loc_020529EC            ; 02052960 2100001a
	ldrh     r5, [r1, #2]             ; 02052964 b250d1e1
	ldrh     r4, [r3, #0xa]           ; 02052968 ba40d3e1
	lsl      r2, r5, #8               ; 0205296C 0524a0e1
	orr      r2, r2, r5, asr #8       ; 02052970 452482e1
	lsl      r2, r2, #0x10            ; 02052974 0228a0e1
	cmp      r4, r2, lsr #16          ; 02052978 220854e1
	bne      .loc_020529EC            ; 0205297C 1a00001a
	ldrh     r5, [r3, #0x18]          ; 02052980 b851d3e1
	cmp      r5, #0                   ; 02052984 000055e3
	beq      .loc_020529A4            ; 02052988 0500000a
	ldrh     r4, [r1]                 ; 0205298C b040d1e1
	lsl      r2, r4, #8               ; 02052990 0424a0e1
	orr      r2, r2, r4, asr #8       ; 02052994 442482e1
	lsl      r2, r2, #0x10            ; 02052998 0228a0e1
	cmp      r5, r2, lsr #16          ; 0205299C 220855e1
	bne      .loc_020529EC            ; 020529A0 1100001a
.loc_020529A4:
	ldr      r2, [r3, #0x1c]          ; 020529A4 1c2093e5
	cmp      r2, #0                   ; 020529A8 000052e3
	beq      .loc_020529E4            ; 020529AC 0c00000a
	ldrh     r6, [r0, #0xe]           ; 020529B0 be60d0e1
	ldrh     r5, [r0, #0xc]           ; 020529B4 bc50d0e1
	lsl      r4, r6, #8               ; 020529B8 0644a0e1
	lsl      lr, r5, #8               ; 020529BC 05e4a0e1
	orr      lr, lr, r5, asr #8       ; 020529C0 45e48ee1
	orr      r4, r4, r6, asr #8       ; 020529C4 464484e1
	lsl      lr, lr, #0x10            ; 020529C8 0ee8a0e1
	lsl      r4, r4, #0x10            ; 020529CC 0448a0e1
	lsr      lr, lr, #0x10            ; 020529D0 2ee8a0e1
	lsr      r4, r4, #0x10            ; 020529D4 2448a0e1
	orr      r4, r4, lr, lsl #16      ; 020529D8 0e4884e1
	cmp      r2, r4                   ; 020529DC 040052e1
	bne      .loc_020529EC            ; 020529E0 0100001a
.loc_020529E4:
	mov      r0, r3                   ; 020529E4 0300a0e1
	pop      {r4, r5, r6, pc}         ; 020529E8 7080bde8
.loc_020529EC:
	ldr      ip, [ip, #0x68]          ; 020529EC 68c09ce5
	cmp      ip, #0                   ; 020529F0 00005ce3
	bne      .loc_02052944            ; 020529F4 d2ffff1a
.loc_020529F8:
	mov      r0, #0                   ; 020529F8 0000a0e3
	pop      {r4, r5, r6, pc}         ; 020529FC 7080bde8
	.word    0x0215C1E0          ; 02052A00


Sub_02052A04::
; Leaf function (calls nothing)
; arm at 0x02052A04, 0xB4 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02052A04 70402de9
	ldrb     r4, [r2, #8]             ; 02052A08 0840d2e5
	mov      r3, #0                   ; 02052A0C 0030a0e3
	mov      r5, r3                   ; 02052A10 0350a0e1
	cmp      r4, #0xa                 ; 02052A14 0a0054e3
	cmpne    r4, #0xb                 ; 02052A18 0b005413
	movne    r5, #1                   ; 02052A1C 0150a013
	mov      ip, r3                   ; 02052A20 03c0a0e1
	mov      r6, r3                   ; 02052A24 0360a0e1
	cmp      r5, #0                   ; 02052A28 000055e3
	beq      .loc_02052A4C            ; 02052A2C 0600000a
	ldrh     lr, [r1, #2]             ; 02052A30 b2e0d1e1
	ldrh     r5, [r2, #0xa]           ; 02052A34 ba50d2e1
	lsl      r4, lr, #8               ; 02052A38 0e44a0e1
	orr      r4, r4, lr, asr #8       ; 02052A3C 4e4484e1
	lsl      lr, r4, #0x10            ; 02052A40 04e8a0e1
	cmp      r5, lr, lsr #16          ; 02052A44 2e0855e1
	moveq    r6, #1                   ; 02052A48 0160a003
.loc_02052A4C:
	cmp      r6, #0                   ; 02052A4C 000056e3
	beq      .loc_02052A70            ; 02052A50 0600000a
	ldrh     lr, [r1]                 ; 02052A54 b0e0d1e1
	ldrh     r4, [r2, #0x18]          ; 02052A58 b841d2e1
	lsl      r1, lr, #8               ; 02052A5C 0e14a0e1
	orr      r1, r1, lr, asr #8       ; 02052A60 4e1481e1
	lsl      r1, r1, #0x10            ; 02052A64 0118a0e1
	cmp      r4, r1, lsr #16          ; 02052A68 210854e1
	moveq    ip, #1                   ; 02052A6C 01c0a003
.loc_02052A70:
	cmp      ip, #0                   ; 02052A70 00005ce3
	beq      .loc_02052AB0            ; 02052A74 0d00000a
	ldrh     lr, [r0, #0xc]           ; 02052A78 bce0d0e1
	ldrh     r4, [r0, #0xe]           ; 02052A7C be40d0e1
	ldr      ip, [r2, #0x1c]          ; 02052A80 1cc092e5
	lsl      r1, lr, #8               ; 02052A84 0e14a0e1
	lsl      r0, r4, #8               ; 02052A88 0404a0e1
	orr      r2, r1, lr, asr #8       ; 02052A8C 4e2481e1
	orr      r1, r0, r4, asr #8       ; 02052A90 441480e1
	lsl      r0, r2, #0x10            ; 02052A94 0208a0e1
	lsl      r1, r1, #0x10            ; 02052A98 0118a0e1
	lsr      r2, r0, #0x10            ; 02052A9C 2028a0e1
	lsr      r0, r1, #0x10            ; 02052AA0 2108a0e1
	orr      r0, r0, r2, lsl #16      ; 02052AA4 020880e1
	cmp      ip, r0                   ; 02052AA8 00005ce1
	moveq    r3, #1                   ; 02052AAC 0130a003
.loc_02052AB0:
	mov      r0, r3                   ; 02052AB0 0300a0e1
	pop      {r4, r5, r6, pc}         ; 02052AB4 7080bde8


Sub_02052AB8::
; Contains a loop
; arm at 0x02052AB8, 0x64 bytes
; calls: Sub_02052A04
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02052AB8 f8402de9
	; ptr 0x0215C1E0
	ldr      r2, [pc, #0x54]          ; 02052ABC 54209fe5
	mov      r7, r0                   ; 02052AC0 0070a0e1
	ldr      r5, [r2, #8]             ; 02052AC4 085092e5
	mov      r6, r1                   ; 02052AC8 0160a0e1
	cmp      r5, #0                   ; 02052ACC 000055e3
	beq      .loc_02052B10            ; 02052AD0 0e00000a
.loc_02052AD4:
	ldr      r4, [r5, #0xa4]          ; 02052AD4 a44095e5
	cmp      r4, #0                   ; 02052AD8 000054e3
	ldrne    r0, [r4]                 ; 02052ADC 00009415
	cmpne    r0, #0                   ; 02052AE0 00005013
	beq      .loc_02052B04            ; 02052AE4 0600000a
	mov      r0, r7                   ; 02052AE8 0700a0e1
	mov      r1, r6                   ; 02052AEC 0610a0e1
	mov      r2, r4                   ; 02052AF0 0420a0e1
	bl       Sub_02052A04             ; 02052AF4 c2ffffeb
	cmp      r0, #0                   ; 02052AF8 000050e3
	movne    r0, r4                   ; 02052AFC 0400a011
	popne    {r3, r4, r5, r6, r7, pc} ; 02052B00 f880bd18
.loc_02052B04:
	ldr      r5, [r5, #0x68]          ; 02052B04 685095e5
	cmp      r5, #0                   ; 02052B08 000055e3
	bne      .loc_02052AD4            ; 02052B0C f0ffff1a
.loc_02052B10:
	mov      r0, #0                   ; 02052B10 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02052B14 f880bde8
	.word    0x0215C1E0          ; 02052B18


Sub_02052B1C::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02052B1C, 0xE4 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02052B1C 08402de9
	mov      r2, #0x218               ; 02052B20 862fa0e3
	strh     r2, [r1, #0x3a]          ; 02052B24 ba23c1e1
	ldrb     r2, [r0, #0xc]           ; 02052B28 0c20d0e5
	add      r0, r0, #0x14            ; 02052B2C 140080e2
	and      r3, r2, #0xf0            ; 02052B30 f03002e2
	asr      r2, r3, #1               ; 02052B34 c320a0e1
	add      r2, r3, r2, lsr #30      ; 02052B38 222f83e0
	asr      r2, r2, #2               ; 02052B3C 4221a0e1
	sub      r2, r2, #0x14            ; 02052B40 142042e2
	cmp      r2, #0                   ; 02052B44 000052e3
	sub      lr, r2, #1               ; 02052B48 01e042e2
	pople    {r3, pc}                 ; 02052B4C 0880bdd8
	mov      r3, #1                   ; 02052B50 0130a0e3
.loc_02052B54:
	ldrb     r2, [r0], #1             ; 02052B54 0120d0e4
	cmp      r2, #4                   ; 02052B58 040052e3
	addls    pc, pc, r2, lsl #2       ; 02052B5C 02f18f90
	b        .loc_02052BD0            ; 02052B60 1a0000ea
.loc_02052B64:
	b        .loc_02052B78            ; 02052B64 030000ea
.loc_02052B68:
	b        .loc_02052BF0            ; 02052B68 200000ea
.loc_02052B6C:
	b        .loc_02052B7C            ; 02052B6C 020000ea
.loc_02052B70:
	b        .loc_02052BD0            ; 02052B70 160000ea
.loc_02052B74:
	b        .loc_02052BAC            ; 02052B74 0c0000ea
.loc_02052B78:
	pop      {r3, pc}                 ; 02052B78 0880bde8
.loc_02052B7C:
	cmp      lr, #2                   ; 02052B7C 02005ee3
	pople    {r3, pc}                 ; 02052B80 0880bdd8
	ldrb     r2, [r0]                 ; 02052B84 0020d0e5
	cmp      r2, #4                   ; 02052B88 040052e3
	popne    {r3, pc}                 ; 02052B8C 0880bd18
	ldrb     ip, [r0, #1]             ; 02052B90 01c0d0e5
	ldrb     r2, [r0, #2]             ; 02052B94 0220d0e5
	add      r0, r0, #3               ; 02052B98 030080e2
	sub      lr, lr, #3               ; 02052B9C 03e04ee2
	orr      r2, r2, ip, lsl #8       ; 02052BA0 0c2482e1
	strh     r2, [r1, #0x3a]          ; 02052BA4 ba23c1e1
	b        .loc_02052BF0            ; 02052BA8 100000ea
.loc_02052BAC:
	cmp      lr, #0                   ; 02052BAC 00005ee3
	pople    {r3, pc}                 ; 02052BB0 0880bdd8
	ldrb     r2, [r0]                 ; 02052BB4 0020d0e5
	cmp      r2, #2                   ; 02052BB8 020052e3
	popne    {r3, pc}                 ; 02052BBC 0880bd18
	strb     r3, [r1, #0x33]          ; 02052BC0 3330c1e5
	add      r0, r0, #1               ; 02052BC4 010080e2
	sub      lr, lr, #1               ; 02052BC8 01e04ee2
	b        .loc_02052BF0            ; 02052BCC 070000ea
.loc_02052BD0:
	cmp      lr, #0                   ; 02052BD0 00005ee3
	pople    {r3, pc}                 ; 02052BD4 0880bdd8
	ldrb     r2, [r0]                 ; 02052BD8 0020d0e5
	cmp      r2, #2                   ; 02052BDC 020052e3
	poplo    {r3, pc}                 ; 02052BE0 0880bd38
	sub      r2, r2, #1               ; 02052BE4 012042e2
	sub      lr, lr, r2               ; 02052BE8 02e04ee0
	add      r0, r0, r2               ; 02052BEC 020080e0
.loc_02052BF0:
	cmp      lr, #0                   ; 02052BF0 00005ee3
	sub      lr, lr, #1               ; 02052BF4 01e04ee2
	bgt      .loc_02052B54            ; 02052BF8 d5ffffca
	pop      {r3, pc}                 ; 02052BFC 0880bde8


Sub_02052C00::
; General logic (not yet identified)
; arm at 0x02052C00, 0x1C bytes
; calls: Sub_0205113C, Sub_02051600
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02052C00 08402de9
	bl       Sub_0205113C             ; 02052C04 4cf9ffeb
	cmp      r0, #0                   ; 02052C08 000050e3
	moveq    r0, #1                   ; 02052C0C 0100a003
	popeq    {r3, pc}                 ; 02052C10 0880bd08
	bl       Sub_02051600             ; 02052C14 79faffeb
	pop      {r3, pc}                 ; 02052C18 0880bde8


Sub_02052C1C::
; General logic (not yet identified)
; arm at 0x02052C1C, 0x5C bytes
; calls: Sub_02052C00, Sub_02051F88, Sub_0205113C, Sub_020516C8
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02052C1C 38402de9
	mov      r5, r0                   ; 02052C20 0050a0e1
	ldr      r0, [r5, #0x1c]          ; 02052C24 1c0095e5
	mov      r4, r1                   ; 02052C28 0140a0e1
	bl       Sub_02052C00             ; 02052C2C f3ffffeb
	cmp      r0, #0                   ; 02052C30 000050e3
	; ptr 0x0215C1E0
	ldreq    r0, [pc, #0x34]          ; 02052C34 34009f05
	ldreq    r1, [pc, #0x34]          ; 02052C38 34109f05
	ldreq    r0, [r0, #4]             ; 02052C3C 04009005
	cmpeq    r0, r1                   ; 02052C40 01005001
	beq      .loc_02052C60            ; 02052C44 0500000a
	mov      r0, #0                   ; 02052C48 0000a0e3
	mov      r1, r0                   ; 02052C4C 0010a0e1
	mov      r2, r5                   ; 02052C50 0520a0e1
	mov      r3, r4                   ; 02052C54 0430a0e1
	bl       Sub_02051F88             ; 02052C58 cafcffeb
	pop      {r3, r4, r5, pc}         ; 02052C5C 3880bde8
.loc_02052C60:
	ldr      r0, [r5, #0x1c]          ; 02052C60 1c0095e5
	bl       Sub_0205113C             ; 02052C64 34f9ffeb
	bl       Sub_020516C8             ; 02052C68 96faffeb
	pop      {r3, r4, r5, pc}         ; 02052C6C 3880bde8
	.word    0x0215C1E0          ; 02052C70
	.word    0x021653C0          ; 02052C74


Timer_02052C78::
; General logic (not yet identified)
; arm at 0x02052C78, 0x90 bytes, class: timer
; calls: OsGetTick, Sub_020552EC, Sub_02052C1C
; called from 8 known site(s)
	.arm
	push     {r4, lr}                 ; 02052C78 10402de9
	mov      r4, r0                   ; 02052C7C 0040a0e1
	cmp      r1, #2                   ; 02052C80 020051e3
	beq      .loc_02052CF4            ; 02052C84 1a00000a
	ldr      r2, [r4, #0x28]          ; 02052C88 282094e5
	ldr      r0, [r4, #0x24]          ; 02052C8C 240094e5
	cmp      r2, r0                   ; 02052C90 000052e1
	bne      .loc_02052CB4            ; 02052C94 0600001a
	ldr      r2, [r4, #0x48]          ; 02052C98 482094e5
	ldr      r0, [r4, #0x50]          ; 02052C9C 500094e5
	ldrh     r3, [r4, #0x30]          ; 02052CA0 b033d4e1
	sub      r0, r2, r0               ; 02052CA4 000042e0
	lsl      r0, r0, #0x10            ; 02052CA8 0008a0e1
	cmp      r3, r0, lsr #16          ; 02052CAC 200853e1
	popeq    {r4, pc}                 ; 02052CB0 1080bd08
.loc_02052CB4:
	cmp      r1, #1                   ; 02052CB4 010051e3
	beq      .loc_02052CF4            ; 02052CB8 0d00000a
	ldrb     r0, [r4, #0x32]          ; 02052CBC 3200d4e5
	add      r1, r0, #1               ; 02052CC0 011080e2
	and      r0, r1, #0xff            ; 02052CC4 ff0001e2
	strb     r1, [r4, #0x32]          ; 02052CC8 3210c4e5
	cmp      r0, #2                   ; 02052CCC 020050e3
	bhs      .loc_02052CF4            ; 02052CD0 0700002a
	bl       OsGetTick                ; 02052CD4 58cffeeb
	ldr      r2, [r4, #0x2c]          ; 02052CD8 2c2094e5
	ldr      r1, [pc, #0x20]          ; 02052CDC 20109fe5
	sub      r0, r0, r2               ; 02052CE0 020040e0
	cmp      r0, r1                   ; 02052CE4 010050e1
	bhs      .loc_02052CF4            ; 02052CE8 0100002a
	bl       Sub_020552EC             ; 02052CEC 7e0900eb
	pop      {r4, pc}                 ; 02052CF0 1080bde8
.loc_02052CF4:
	mov      r0, r4                   ; 02052CF4 0400a0e1
	mov      r1, #0x10                ; 02052CF8 1010a0e3
	bl       Sub_02052C1C             ; 02052CFC c6ffffeb
	pop      {r4, pc}                 ; 02052D00 1080bde8
	.word    0x0001991B          ; 02052D04


Thunk_02052D08::
; Thunk/veneer: forwards control to another routine
; arm at 0x02052D08, 0x10 bytes
; called from 3 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02052D08 04c09fe5
	mov      r1, #0x11                ; 02052D0C 1110a0e3
	bx       ip                       ; 02052D10 1cff2fe1
	; func pointer -> Sub_02052C1C
	.word    0x02052C1C          ; 02052D14


Sub_02052D18::
; General logic (not yet identified)
; arm at 0x02052D18, 0x11C bytes
; calls: MiCpuFill8, Sub_02052C1C
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02052D18 f0412de9
	ldr      r5, [pc, #0x10c]         ; 02052D1C 0c519fe5
	mov      r4, #0                   ; 02052D20 0040a0e3
	mov      r8, r0                   ; 02052D24 0080a0e1
	mov      r7, r1                   ; 02052D28 0170a0e1
	mov      r6, r2                   ; 02052D2C 0260a0e1
	mov      r0, r5                   ; 02052D30 0500a0e1
	mov      r1, r4                   ; 02052D34 0410a0e1
	mov      r2, #0xa0                ; 02052D38 a020a0e3
	bl       MiCpuFill8               ; 02052D3C 91d4feeb
	ldrh     r1, [r7, #2]             ; 02052D40 b210d7e1
	lsl      r0, r1, #8               ; 02052D44 0104a0e1
	orr      r0, r0, r1, asr #8       ; 02052D48 410480e1
	strh     r0, [r5, #0xa]           ; 02052D4C ba00c5e1
	ldrh     r1, [r7]                 ; 02052D50 b010d7e1
	lsl      r0, r1, #8               ; 02052D54 0104a0e1
	orr      r0, r0, r1, asr #8       ; 02052D58 410480e1
	strh     r0, [r5, #0x18]          ; 02052D5C b801c5e1
	ldrh     r3, [r8, #0xe]           ; 02052D60 be30d8e1
	ldrh     r2, [r8, #0xc]           ; 02052D64 bc20d8e1
	lsl      r0, r3, #8               ; 02052D68 0304a0e1
	lsl      r1, r2, #8               ; 02052D6C 0214a0e1
	orr      r2, r1, r2, asr #8       ; 02052D70 422481e1
	orr      r1, r0, r3, asr #8       ; 02052D74 431480e1
	lsl      r0, r2, #0x10            ; 02052D78 0208a0e1
	lsl      r1, r1, #0x10            ; 02052D7C 0118a0e1
	lsr      r2, r0, #0x10            ; 02052D80 2028a0e1
	lsr      r0, r1, #0x10            ; 02052D84 2108a0e1
	orr      r0, r0, r2, lsl #16      ; 02052D88 020880e1
	str      r0, [r5, #0x1c]          ; 02052D8C 1c0085e5
	ldrb     r0, [r7, #0xd]           ; 02052D90 0d00d7e5
	tst      r0, #0x10                ; 02052D94 100010e3
	beq      .loc_02052DDC            ; 02052D98 0f00000a
	ldrh     r4, [r7, #0xa]           ; 02052D9C ba40d7e1
	ldrh     r3, [r7, #8]             ; 02052DA0 b830d7e1
	mov      r0, r5                   ; 02052DA4 0500a0e1
	lsl      r1, r4, #8               ; 02052DA8 0414a0e1
	lsl      r2, r3, #8               ; 02052DAC 0324a0e1
	orr      r3, r2, r3, asr #8       ; 02052DB0 433482e1
	orr      r2, r1, r4, asr #8       ; 02052DB4 442481e1
	lsl      r1, r3, #0x10            ; 02052DB8 0318a0e1
	lsl      r2, r2, #0x10            ; 02052DBC 0228a0e1
	lsr      r3, r1, #0x10            ; 02052DC0 2138a0e1
	lsr      r1, r2, #0x10            ; 02052DC4 2218a0e1
	orr      r2, r1, r3, lsl #16      ; 02052DC8 032881e1
	mov      r1, #4                   ; 02052DCC 0410a0e3
	str      r2, [r5, #0x34]          ; 02052DD0 342085e5
	bl       Sub_02052C1C             ; 02052DD4 90ffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02052DD8 f081bde8
.loc_02052DDC:
	str      r4, [r5, #0x34]          ; 02052DDC 344085e5
	ldrh     r2, [r7, #4]             ; 02052DE0 b420d7e1
	ldrh     r3, [r7, #6]             ; 02052DE4 b630d7e1
	tst      r0, #3                   ; 02052DE8 030010e3
	lsl      r1, r2, #8               ; 02052DEC 0214a0e1
	lsl      r0, r3, #8               ; 02052DF0 0304a0e1
	orr      r2, r1, r2, asr #8       ; 02052DF4 422481e1
	orr      r1, r0, r3, asr #8       ; 02052DF8 431480e1
	lsl      r0, r2, #0x10            ; 02052DFC 0208a0e1
	lsl      r1, r1, #0x10            ; 02052E00 0118a0e1
	lsr      r2, r0, #0x10            ; 02052E04 2028a0e1
	lsr      r0, r1, #0x10            ; 02052E08 2108a0e1
	orr      r0, r0, r2, lsl #16      ; 02052E0C 020880e1
	add      r0, r6, r0               ; 02052E10 000086e0
	str      r0, [r5, #0x24]          ; 02052E14 240085e5
	addne    r0, r0, #1               ; 02052E18 01008012
	strne    r0, [r5, #0x24]          ; 02052E1C 24008515
	mov      r0, r5                   ; 02052E20 0500a0e1
	mov      r1, #0x14                ; 02052E24 1410a0e3
	bl       Sub_02052C1C             ; 02052E28 7bffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02052E2C f081bde8
	.word    0x021651A0          ; 02052E30


Timer_02052E34::
; General logic (not yet identified)
; arm at 0x02052E34, 0xE8 bytes, class: timer
; calls: OsGetTick, Sub_02052B1C, Sub_02052C1C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02052E34 70402de9
	mov      r4, r2                   ; 02052E38 0240a0e1
	mov      r2, #3                   ; 02052E3C 0320a0e3
	mov      r6, r0                   ; 02052E40 0060a0e1
	mov      r5, r1                   ; 02052E44 0150a0e1
	strb     r2, [r4, #8]             ; 02052E48 0820c4e5
	bl       OsGetTick                ; 02052E4C facefeeb
	lsr      r0, r0, #0x10            ; 02052E50 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 02052E54 010880e1
	str      r0, [r4, #0x10]          ; 02052E58 100084e5
	ldrh     ip, [r6, #0x12]          ; 02052E5C b2c1d6e1
	ldrh     r3, [r6, #0x10]          ; 02052E60 b031d6e1
	mov      r0, r5                   ; 02052E64 0500a0e1
	lsl      r1, ip, #8               ; 02052E68 0c14a0e1
	lsl      r2, r3, #8               ; 02052E6C 0324a0e1
	orr      r3, r2, r3, asr #8       ; 02052E70 433482e1
	orr      r2, r1, ip, asr #8       ; 02052E74 4c2481e1
	lsl      r1, r3, #0x10            ; 02052E78 0318a0e1
	lsl      r2, r2, #0x10            ; 02052E7C 0228a0e1
	lsr      r3, r1, #0x10            ; 02052E80 2138a0e1
	lsr      r1, r2, #0x10            ; 02052E84 2218a0e1
	orr      r1, r1, r3, lsl #16      ; 02052E88 031881e1
	str      r1, [r4, #0x14]          ; 02052E8C 141084e5
	ldrh     r3, [r5]                 ; 02052E90 b030d5e1
	mov      r1, r4                   ; 02052E94 0410a0e1
	lsl      r2, r3, #8               ; 02052E98 0324a0e1
	orr      r2, r2, r3, asr #8       ; 02052E9C 432482e1
	strh     r2, [r4, #0x18]          ; 02052EA0 b821c4e1
	ldrh     ip, [r6, #0xe]           ; 02052EA4 bec0d6e1
	ldrh     r6, [r6, #0xc]           ; 02052EA8 bc60d6e1
	lsl      r2, ip, #8               ; 02052EAC 0c24a0e1
	lsl      r3, r6, #8               ; 02052EB0 0634a0e1
	orr      r6, r3, r6, asr #8       ; 02052EB4 466483e1
	orr      r3, r2, ip, asr #8       ; 02052EB8 4c3482e1
	lsl      r2, r6, #0x10            ; 02052EBC 0628a0e1
	lsl      r3, r3, #0x10            ; 02052EC0 0338a0e1
	lsr      r6, r2, #0x10            ; 02052EC4 2268a0e1
	lsr      r2, r3, #0x10            ; 02052EC8 2328a0e1
	orr      r2, r2, r6, lsl #16      ; 02052ECC 062882e1
	str      r2, [r4, #0x1c]          ; 02052ED0 1c2084e5
	ldrh     r6, [r5, #6]             ; 02052ED4 b660d5e1
	ldrh     r5, [r5, #4]             ; 02052ED8 b450d5e1
	lsl      r2, r6, #8               ; 02052EDC 0624a0e1
	lsl      r3, r5, #8               ; 02052EE0 0534a0e1
	orr      r5, r3, r5, asr #8       ; 02052EE4 455483e1
	orr      r3, r2, r6, asr #8       ; 02052EE8 463482e1
	lsl      r2, r5, #0x10            ; 02052EEC 0528a0e1
	lsl      r3, r3, #0x10            ; 02052EF0 0338a0e1
	lsr      r5, r2, #0x10            ; 02052EF4 2258a0e1
	lsr      r2, r3, #0x10            ; 02052EF8 2328a0e1
	orr      r2, r2, r5, lsl #16      ; 02052EFC 052882e1
	add      r2, r2, #1               ; 02052F00 012082e2
	str      r2, [r4, #0x24]          ; 02052F04 242084e5
	bl       Sub_02052B1C             ; 02052F08 03ffffeb
	mov      r0, r4                   ; 02052F0C 0400a0e1
	mov      r1, #0x12                ; 02052F10 1210a0e3
	bl       Sub_02052C1C             ; 02052F14 40ffffeb
	pop      {r4, r5, r6, pc}         ; 02052F18 7080bde8


Timer_02052F1C::
; Contains a loop
; arm at 0x02052F1C, 0x78 bytes, class: timer
; calls: Sub_02052AB8, Timer_02052E34, Sub_02052D18
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02052F1C 70402de9
	mov      r6, r0                   ; 02052F20 0060a0e1
	mov      r5, r1                   ; 02052F24 0150a0e1
	mov      r4, r2                   ; 02052F28 0240a0e1
	bl       Sub_02052AB8             ; 02052F2C e1feffeb
	movs     r2, r0                   ; 02052F30 0020b0e1
	beq      .loc_02052F8C            ; 02052F34 1400000a
	ldrb     r0, [r2, #8]             ; 02052F38 0800d2e5
	cmp      r0, #1                   ; 02052F3C 010050e3
	bne      .loc_02052F54            ; 02052F40 0300001a
	mov      r0, r6                   ; 02052F44 0600a0e1
	mov      r1, r5                   ; 02052F48 0510a0e1
.loc_02052F4C:
	bl       Timer_02052E34           ; 02052F4C b8ffffeb
	b        .loc_02052F84            ; 02052F50 0b0000ea
.loc_02052F54:
	cmp      r0, #3                   ; 02052F54 030050e3
	bne      .loc_02052F74            ; 02052F58 0500001a
	ldr      r1, [r2, #0x34]          ; 02052F5C 341092e5
	mov      r0, r6                   ; 02052F60 0600a0e1
	sub      r3, r1, #1               ; 02052F64 013041e2
	mov      r1, r5                   ; 02052F68 0510a0e1
	str      r3, [r2, #0x34]          ; 02052F6C 343082e5
	b        .loc_02052F4C            ; 02052F70 f5ffffea
.loc_02052F74:
	mov      r0, r6                   ; 02052F74 0600a0e1
	mov      r1, r5                   ; 02052F78 0510a0e1
	mov      r2, r4                   ; 02052F7C 0420a0e1
	bl       Sub_02052D18             ; 02052F80 64ffffeb
.loc_02052F84:
	mov      r0, #1                   ; 02052F84 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02052F88 7080bde8
.loc_02052F8C:
	mov      r0, #0                   ; 02052F8C 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02052F90 7080bde8


Sub_02052F94::
; General logic (not yet identified)
; arm at 0x02052F94, 0xD8 bytes
; calls: Sub_020527F8, Timer_02052F1C, Sub_02052930, Timer_02052E34, Sub_020057D4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02052F94 f0412de9
	mov      r4, r0                   ; 02052F98 0040a0e1
	ldrh     r0, [r4, #0x12]          ; 02052F9C b201d4e1
	ldrh     r8, [r4, #0x10]          ; 02052FA0 b081d4e1
	ldrh     r7, [r4, #0xe]           ; 02052FA4 be70d4e1
	ldrh     r6, [r4, #0xc]           ; 02052FA8 bc60d4e1
	lsl      ip, r8, #8               ; 02052FAC 08c4a0e1
	orr      ip, ip, r8, asr #8       ; 02052FB0 48c48ce1
	lsl      r5, r6, #8               ; 02052FB4 0654a0e1
	lsl      ip, ip, #0x10            ; 02052FB8 0cc8a0e1
	lsl      lr, r7, #8               ; 02052FBC 07e4a0e1
	orr      r6, r5, r6, asr #8       ; 02052FC0 466485e1
	lsl      r3, r0, #8               ; 02052FC4 0034a0e1
	orr      r5, lr, r7, asr #8       ; 02052FC8 47548ee1
	orr      lr, r3, r0, asr #8       ; 02052FCC 40e483e1
	lsl      r0, r6, #0x10            ; 02052FD0 0608a0e1
	lsl      r3, r5, #0x10            ; 02052FD4 0538a0e1
	lsr      r5, r0, #0x10            ; 02052FD8 2058a0e1
	lsr      r0, r3, #0x10            ; 02052FDC 2308a0e1
	lsl      lr, lr, #0x10            ; 02052FE0 0ee8a0e1
	orr      r0, r0, r5, lsl #16      ; 02052FE4 050880e1
	lsr      ip, ip, #0x10            ; 02052FE8 2cc8a0e1
	lsr      r3, lr, #0x10            ; 02052FEC 2e38a0e1
	mov      r6, r1                   ; 02052FF0 0160a0e1
	orr      r1, r3, ip, lsl #16      ; 02052FF4 0c1883e1
	mov      r5, r2                   ; 02052FF8 0250a0e1
	bl       Sub_020527F8             ; 02052FFC fdfdffeb
	cmp      r0, #0                   ; 02053000 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02053004 f081bd08
	mov      r0, r4                   ; 02053008 0400a0e1
	mov      r1, r6                   ; 0205300C 0610a0e1
	mov      r2, r5                   ; 02053010 0520a0e1
	bl       Timer_02052F1C           ; 02053014 c0ffffeb
	cmp      r0, #0                   ; 02053018 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0205301C f081bd18
	mov      r0, r4                   ; 02053020 0400a0e1
	mov      r1, r6                   ; 02053024 0610a0e1
	bl       Sub_02052930             ; 02053028 40feffeb
	movs     r2, r0                   ; 0205302C 0020b0e1
	beq      .loc_02053044            ; 02053030 0300000a
	mov      r0, r4                   ; 02053034 0400a0e1
	mov      r1, r6                   ; 02053038 0610a0e1
	bl       Timer_02052E34           ; 0205303C 7cffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02053040 f081bde8
.loc_02053044:
	bl       Sub_020057D4             ; 02053044 e2c9feeb
	mov      r0, r4                   ; 02053048 0400a0e1
	mov      r1, r6                   ; 0205304C 0610a0e1
	bl       Sub_02052930             ; 02053050 36feffeb
	movs     r2, r0                   ; 02053054 0020b0e1
	popeq    {r4, r5, r6, r7, r8, pc} ; 02053058 f081bd08
	mov      r0, r4                   ; 0205305C 0400a0e1
	mov      r1, r6                   ; 02053060 0610a0e1
	bl       Timer_02052E34           ; 02053064 72ffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02053068 f081bde8


Sub_0205306C::
; General logic (not yet identified)
; arm at 0x0205306C, 0xF4 bytes
; calls: Sub_02052AB8, Sub_02052D18, Sub_020057D4, Sub_02052B1C, Timer_02052C78, Sub_02005764
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205306C f8402de9
	mov      r7, r0                   ; 02053070 0070a0e1
	mov      r5, r1                   ; 02053074 0150a0e1
	mov      r6, r2                   ; 02053078 0260a0e1
	bl       Sub_02052AB8             ; 0205307C 8dfeffeb
	movs     r4, r0                   ; 02053080 0040b0e1
	beq      .loc_02053094            ; 02053084 0200000a
	ldrb     r0, [r4, #8]             ; 02053088 0800d4e5
	cmp      r0, #2                   ; 0205308C 020050e3
	beq      .loc_020530A8            ; 02053090 0400000a
.loc_02053094:
	mov      r0, r7                   ; 02053094 0700a0e1
	mov      r1, r5                   ; 02053098 0510a0e1
	mov      r2, r6                   ; 0205309C 0620a0e1
	bl       Sub_02052D18             ; 020530A0 1cffffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020530A4 f880bde8
.loc_020530A8:
	bl       Sub_020057D4             ; 020530A8 c9c9feeb
	ldrh     ip, [r5, #6]             ; 020530AC b6c0d5e1
	ldrh     r3, [r5, #4]             ; 020530B0 b430d5e1
	mov      r0, r5                   ; 020530B4 0500a0e1
	lsl      r1, ip, #8               ; 020530B8 0c14a0e1
	lsl      r2, r3, #8               ; 020530BC 0324a0e1
	orr      r3, r2, r3, asr #8       ; 020530C0 433482e1
	orr      r2, r1, ip, asr #8       ; 020530C4 4c2481e1
	lsl      r1, r3, #0x10            ; 020530C8 0318a0e1
	lsl      r2, r2, #0x10            ; 020530CC 0228a0e1
	lsr      r3, r1, #0x10            ; 020530D0 2138a0e1
	lsr      r1, r2, #0x10            ; 020530D4 2218a0e1
	orr      r1, r1, r3, lsl #16      ; 020530D8 031881e1
	add      r1, r1, #1               ; 020530DC 011081e2
	str      r1, [r4, #0x24]          ; 020530E0 241084e5
	ldrh     lr, [r5, #0xa]           ; 020530E4 bae0d5e1
	ldrh     ip, [r5, #8]             ; 020530E8 b8c0d5e1
	mov      r1, r4                   ; 020530EC 0410a0e1
	lsl      r2, lr, #8               ; 020530F0 0e24a0e1
	lsl      r3, ip, #8               ; 020530F4 0c34a0e1
	orr      ip, r3, ip, asr #8       ; 020530F8 4cc483e1
	orr      r3, r2, lr, asr #8       ; 020530FC 4e3482e1
	lsl      r2, ip, #0x10            ; 02053100 0c28a0e1
	lsl      r3, r3, #0x10            ; 02053104 0338a0e1
	lsr      ip, r2, #0x10            ; 02053108 22c8a0e1
	lsr      r2, r3, #0x10            ; 0205310C 2328a0e1
	orr      r2, r2, ip, lsl #16      ; 02053110 0c2882e1
	str      r2, [r4, #0x3c]          ; 02053114 3c2084e5
	ldrh     r3, [r5, #0xe]           ; 02053118 be30d5e1
	lsl      r2, r3, #8               ; 0205311C 0324a0e1
	orr      r2, r2, r3, asr #8       ; 02053120 432482e1
	strh     r2, [r4, #0x38]          ; 02053124 b823c4e1
	bl       Sub_02052B1C             ; 02053128 7bfeffeb
	mov      r0, r4                   ; 0205312C 0400a0e1
	mov      r1, #2                   ; 02053130 0210a0e3
	bl       Timer_02052C78           ; 02053134 cffeffeb
	mov      r0, #4                   ; 02053138 0400a0e3
	strb     r0, [r4, #8]             ; 0205313C 0800c4e5
	ldr      r0, [r4, #4]             ; 02053140 040094e5
	cmp      r0, #1                   ; 02053144 010050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02053148 f880bd18
	mov      r0, #0                   ; 0205314C 0000a0e3
	str      r0, [r4, #4]             ; 02053150 040084e5
	ldr      r0, [r4]                 ; 02053154 000094e5
	bl       Sub_02005764             ; 02053158 81c9feeb
	pop      {r3, r4, r5, r6, r7, pc} ; 0205315C f880bde8


Memcpy_02053160::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02053160, 0x50 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02053160 10402de9
	mov      lr, #0                   ; 02053164 00e0a0e3
	mov      ip, lr                   ; 02053168 0ec0a0e1
	mov      r2, #0xc                 ; 0205316C 0c20a0e3
	b        .loc_02053184            ; 02053170 030000ea
.loc_02053174:
	ldr      r3, [r4, #0x78]          ; 02053174 783094e5
	add      ip, ip, #1               ; 02053178 01c08ce2
	cmp      lr, r3                   ; 0205317C 03005ee1
	movlo    lr, r3                   ; 02053180 03e0a031
.loc_02053184:
	cmp      ip, #3                   ; 02053184 03005ce3
	bge      .loc_0205319C            ; 02053188 030000aa
	mla      r4, ip, r2, r0           ; 0205318C 9c0224e0
	ldr      r3, [r4, #0x70]          ; 02053190 703094e5
	cmp      r3, #0                   ; 02053194 000053e3
	bne      .loc_02053174            ; 02053198 f5ffff1a
.loc_0205319C:
	mov      r2, #0xc                 ; 0205319C 0c20a0e3
	mla      r0, r1, r2, r0           ; 020531A0 910220e0
	add      r1, lr, #1               ; 020531A4 01108ee2
	str      r1, [r0, #0x78]          ; 020531A8 781080e5
	pop      {r4, pc}                 ; 020531AC 1080bde8


Sub_020531B0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020531B0, 0xB0 bytes
; calls: Memcpy_02053260
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020531B0 10402de9
	mov      r4, r0                   ; 020531B4 0040a0e1
.loc_020531B8:
	ldr      r2, [r4, #0x70]          ; 020531B8 702094e5
	cmp      r2, #0                   ; 020531BC 000052e3
	beq      .loc_020531FC            ; 020531C0 0d00000a
	ldr      ip, [r4, #0x50]          ; 020531C4 50c094e5
	cmp      ip, r2                   ; 020531C8 02005ce1
	blo      .loc_020531FC            ; 020531CC 0a00003a
	ldr      r0, [r4, #0x74]          ; 020531D0 740094e5
	mov      r1, #0                   ; 020531D4 0010a0e3
	add      r2, r2, r0               ; 020531D8 002082e0
	ldr      r3, [r4, #0x24]          ; 020531DC 243094e5
	sub      r0, r2, ip               ; 020531E0 0c0042e0
	add      r3, r3, r0               ; 020531E4 003083e0
	mov      r0, r4                   ; 020531E8 0400a0e1
	str      r3, [r4, #0x24]          ; 020531EC 243084e5
	str      r2, [r4, #0x50]          ; 020531F0 502084e5
	str      r1, [r4, #0x70]          ; 020531F4 701084e5
	bl       Memcpy_02053260          ; 020531F8 180000eb
.loc_020531FC:
	mov      lr, #0                   ; 020531FC 00e0a0e3
	mov      r0, #0xc                 ; 02053200 0c00a0e3
.loc_02053204:
	mla      ip, lr, r0, r4           ; 02053204 9e402ce0
	ldr      r3, [ip, #0x70]          ; 02053208 70309ce5
	cmp      r3, #0                   ; 0205320C 000053e3
	ldrne    r2, [ip, #0x7c]          ; 02053210 7c209c15
	cmpne    r2, #0                   ; 02053214 00005213
	beq      .loc_02053250            ; 02053218 0c00000a
	ldr      r1, [ip, #0x74]          ; 0205321C 74109ce5
	add      r1, r3, r1               ; 02053220 011083e0
	cmp      r1, r2                   ; 02053224 020051e1
	blo      .loc_02053250            ; 02053228 0800003a
	ldr      r1, [ip, #0x80]          ; 0205322C 80109ce5
	mov      r0, r4                   ; 02053230 0400a0e1
	add      r1, r2, r1               ; 02053234 011082e0
	sub      r1, r1, r3               ; 02053238 031041e0
	str      r1, [ip, #0x74]          ; 0205323C 74108ce5
	mov      r1, #0                   ; 02053240 0010a0e3
	str      r1, [ip, #0x7c]          ; 02053244 7c108ce5
	bl       Memcpy_02053260          ; 02053248 040000eb
	b        .loc_020531B8            ; 0205324C d9ffffea
.loc_02053250:
	add      lr, lr, #1               ; 02053250 01e08ee2
	cmp      lr, #3                   ; 02053254 03005ee3
	blt      .loc_02053204            ; 02053258 e9ffffba
	pop      {r4, pc}                 ; 0205325C 1080bde8


Memcpy_02053260::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02053260, 0x44 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02053260 70402de9
	mov      r5, #0                   ; 02053264 0050a0e3
	mov      r6, r0                   ; 02053268 0060a0e1
	mov      ip, r5                   ; 0205326C 05c0a0e1
	mov      r3, #0xc                 ; 02053270 0c30a0e3
.loc_02053274:
	mla      r4, r5, r3, r6           ; 02053274 956324e0
	ldr      r0, [r4, #0x70]          ; 02053278 700094e5
	add      r5, r5, #1               ; 0205327C 015085e2
	cmp      r0, #0                   ; 02053280 000050e3
	addeq    r0, r4, #0x7c            ; 02053284 7c008402
	addeq    lr, r4, #0x70            ; 02053288 70e08402
	ldmeq    r0, {r0, r1, r2}         ; 0205328C 07009008
	stmeq    lr, {r0, r1, r2}         ; 02053290 07008e08
	streq    ip, [r4, #0x7c]          ; 02053294 7cc08405
	cmp      r5, #3                   ; 02053298 030055e3
	blt      .loc_02053274            ; 0205329C f4ffffba
	pop      {r4, r5, r6, pc}         ; 020532A0 7080bde8


Memcpy_020532A4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020532A4, 0x50 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020532A4 38402de9
	mov      r4, r1                   ; 020532A8 0140a0e1
	mov      r5, r0                   ; 020532AC 0050a0e1
	cmp      r4, #2                   ; 020532B0 020054e3
	mov      lr, #2                   ; 020532B4 02e0a0e3
	bgt      .loc_020532E0            ; 020532B8 080000ca
	mov      r3, #0xc                 ; 020532BC 0c30a0e3
.loc_020532C0:
	mla      r1, lr, r3, r5           ; 020532C0 9e5321e0
	add      r0, r1, #0x70            ; 020532C4 700081e2
	sub      lr, lr, #1               ; 020532C8 01e04ee2
	add      ip, r1, #0x7c            ; 020532CC 7cc081e2
	ldm      r0, {r0, r1, r2}         ; 020532D0 070090e8
	stm      ip, {r0, r1, r2}         ; 020532D4 07008ce8
	cmp      lr, r4                   ; 020532D8 04005ee1
	bge      .loc_020532C0            ; 020532DC f7ffffaa
.loc_020532E0:
	mov      r0, #0xc                 ; 020532E0 0c00a0e3
	mla      r0, r4, r0, r5           ; 020532E4 945020e0
	mov      r1, #0                   ; 020532E8 0010a0e3
	str      r1, [r0, #0x70]          ; 020532EC 701080e5
	pop      {r3, r4, r5, pc}         ; 020532F0 3880bde8


Sub_020532F4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020532F4, 0x520 bytes
; calls: Sub_02052AB8, Sub_02052D18, OsDisableIrq, Sub_02008260, Memcpy_02053160, Sub_020531B0, Memcpy_020532A4, OsRestoreIrq ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020532F4 f84f2de9
	mov      sl, r0                   ; 020532F8 00a0a0e1
	mov      r5, r1                   ; 020532FC 0150a0e1
	mov      r4, r2                   ; 02053300 0240a0e1
	mov      r7, #0                   ; 02053304 0070a0e3
	bl       Sub_02052AB8             ; 02053308 eafdffeb
	movs     r6, r0                   ; 0205330C 0060b0e1
	bne      .loc_02053328            ; 02053310 0400001a
	mov      r0, sl                   ; 02053314 0a00a0e1
	mov      r1, r5                   ; 02053318 0510a0e1
	mov      r2, r4                   ; 0205331C 0420a0e1
	bl       Sub_02052D18             ; 02053320 7cfeffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02053324 f88fbde8
.loc_02053328:
	ldrh     r8, [r5, #0xa]           ; 02053328 ba80d5e1
	ldrh     r3, [r5, #8]             ; 0205332C b830d5e1
	ldr      r2, [r6, #0x3c]          ; 02053330 3c2096e5
	lsl      r0, r8, #8               ; 02053334 0804a0e1
	lsl      r1, r3, #8               ; 02053338 0314a0e1
	orr      r3, r1, r3, asr #8       ; 0205333C 433481e1
	orr      r1, r0, r8, asr #8       ; 02053340 481480e1
	lsl      r0, r3, #0x10            ; 02053344 0308a0e1
	lsl      r1, r1, #0x10            ; 02053348 0118a0e1
	lsr      r3, r0, #0x10            ; 0205334C 2038a0e1
	lsr      r0, r1, #0x10            ; 02053350 2108a0e1
	orr      r1, r0, r3, lsl #16      ; 02053354 031880e1
	sub      r0, r1, r2               ; 02053358 020041e0
	ldrb     r8, [r5, #0xd]           ; 0205335C 0d80d5e5
	cmp      r0, #0                   ; 02053360 000050e3
	strgt    r1, [r6, #0x3c]          ; 02053364 3c1086c5
	ldrh     r3, [r5, #6]             ; 02053368 b630d5e1
	ldrh     r2, [r5, #4]             ; 0205336C b420d5e1
	lsl      r0, r3, #8               ; 02053370 0304a0e1
	lsl      r1, r2, #8               ; 02053374 0214a0e1
	orr      r2, r1, r2, asr #8       ; 02053378 422481e1
	orr      r1, r0, r3, asr #8       ; 0205337C 431480e1
	lsl      r0, r2, #0x10            ; 02053380 0208a0e1
	lsl      r1, r1, #0x10            ; 02053384 0118a0e1
	lsr      r2, r0, #0x10            ; 02053388 2028a0e1
	lsr      r0, r1, #0x10            ; 0205338C 2108a0e1
	orr      sb, r0, r2, lsl #16      ; 02053390 029880e1
	bl       OsDisableIrq             ; 02053394 d6cffeeb
	ldrb     r1, [r6, #8]             ; 02053398 0810d6e5
	str      r0, [sp]                 ; 0205339C 00008de5
	cmp      r1, #4                   ; 020533A0 040051e3
	bne      .loc_02053554            ; 020533A4 6a00001a
	ldr      r2, [r6, #0x24]          ; 020533A8 242096e5
	cmp      r2, sb                   ; 020533AC 090052e1
	beq      .loc_02053554            ; 020533B0 6700000a
	ldr      r1, [r6, #0x50]          ; 020533B4 501096e5
	add      r0, r1, sb               ; 020533B8 090081e0
	sub      r7, r0, r2               ; 020533BC 027040e0
	cmp      r1, r7                   ; 020533C0 070051e1
	ldrlo    r0, [r6, #0x48]          ; 020533C4 48009635
	cmplo    r7, r0                   ; 020533C8 00005731
	bhs      .loc_0205353C            ; 020533CC 5a00002a
	sub      r0, r0, r7               ; 020533D0 070040e0
	cmp      r4, r0                   ; 020533D4 000054e1
	movhi    r4, r0                   ; 020533D8 0040a081
	cmp      r4, #0                   ; 020533DC 000054e3
	beq      .loc_0205353C            ; 020533E0 5500000a
	add      sb, r7, r4               ; 020533E4 049087e0
	mov      r8, #0                   ; 020533E8 0080a0e3
.loc_020533EC:
	mov      r0, #0xc                 ; 020533EC 0c00a0e3
	mul      fp, r8, r0               ; 020533F0 98000be0
	add      sl, r6, fp               ; 020533F4 0ba086e0
.loc_020533F8:
	ldr      r2, [sl, #0x70]          ; 020533F8 70209ae5
	cmp      r2, #0                   ; 020533FC 000052e3
	bne      .loc_02053444            ; 02053400 0f00001a
	ldrb     r0, [r5, #0xc]           ; 02053404 0c00d5e5
	ldr      r1, [r6, #0x4c]          ; 02053408 4c1096e5
	mov      r2, r4                   ; 0205340C 0420a0e1
	and      r0, r0, #0xf0            ; 02053410 f00000e2
	add      r0, r5, r0, lsr #2       ; 02053414 200185e0
	add      r1, r1, r7               ; 02053418 071081e0
	bl       Sub_02008260             ; 0205341C 8fd3feeb
	add      r2, r6, fp               ; 02053420 0b2086e0
	str      r7, [r2, #0x70]          ; 02053424 707082e5
	mov      r0, r6                   ; 02053428 0600a0e1
	mov      r1, r8                   ; 0205342C 0810a0e1
	str      r4, [r2, #0x74]          ; 02053430 744082e5
.loc_02053434:
	bl       Memcpy_02053160          ; 02053434 49ffffeb
	mov      r0, r6                   ; 02053438 0600a0e1
	bl       Sub_020531B0             ; 0205343C 5bffffeb
	b        .loc_0205353C            ; 02053440 3d0000ea
.loc_02053444:
	ldr      r0, [sl, #0x74]          ; 02053444 74009ae5
	cmp      r7, r2                   ; 02053448 020057e1
	add      r1, r2, r0               ; 0205344C 001082e0
	bhs      .loc_020534A8            ; 02053450 1400002a
	cmp      r2, sb                   ; 02053454 090052e1
	bhi      .loc_020534A8            ; 02053458 1200008a
	ldrb     r0, [r5, #0xc]           ; 0205345C 0c00d5e5
	add      r4, r6, #0x70            ; 02053460 704086e2
	ldr      r1, [r6, #0x4c]          ; 02053464 4c1096e5
	ldr      r2, [r4, fp]             ; 02053468 0b2094e7
	and      r0, r0, #0xf0            ; 0205346C f00000e2
	add      r0, r5, r0, lsr #2       ; 02053470 200185e0
	add      r1, r1, r7               ; 02053474 071081e0
	sub      r2, r2, r7               ; 02053478 072042e0
	bl       Sub_02008260             ; 0205347C 77d3feeb
	add      r2, r6, #0x74            ; 02053480 742086e2
	ldr      r0, [r4, fp]             ; 02053484 0b0094e7
	ldr      r1, [r2, fp]             ; 02053488 0b1092e7
	sub      r0, r0, r7               ; 0205348C 070040e0
	add      r0, r1, r0               ; 02053490 000081e0
	str      r0, [r2, fp]             ; 02053494 0b0082e7
	mov      r0, r6                   ; 02053498 0600a0e1
	mov      r1, r8                   ; 0205349C 0810a0e1
	str      r7, [r4, fp]             ; 020534A0 0b7084e7
	b        .loc_02053434            ; 020534A4 e2ffffea
.loc_020534A8:
	cmp      r7, r1                   ; 020534A8 010057e1
	bhi      .loc_02053508            ; 020534AC 1500008a
	cmp      r1, sb                   ; 020534B0 090051e1
	bhs      .loc_02053508            ; 020534B4 1300002a
	ldrb     r0, [r5, #0xc]           ; 020534B8 0c00d5e5
	ldr      r3, [r6, #0x4c]          ; 020534BC 4c3096e5
	sub      r4, sb, r1               ; 020534C0 014049e0
	and      r0, r0, #0xf0            ; 020534C4 f00000e2
	add      r0, r5, r0, lsr #2       ; 020534C8 200185e0
	add      r0, r0, r1               ; 020534CC 010080e0
	mov      r2, r4                   ; 020534D0 0420a0e1
	sub      r0, r0, r7               ; 020534D4 070040e0
	add      r1, r3, r1               ; 020534D8 011083e0
	bl       Sub_02008260             ; 020534DC 5fd3feeb
	add      r2, r6, #0x74            ; 020534E0 742086e2
	ldr      r1, [r2, fp]             ; 020534E4 0b1092e7
	mov      r0, r6                   ; 020534E8 0600a0e1
	add      r1, r1, r4               ; 020534EC 041081e0
	str      r1, [r2, fp]             ; 020534F0 0b1082e7
	bl       Sub_020531B0             ; 020534F4 2dffffeb
	mov      r0, r6                   ; 020534F8 0600a0e1
	mov      r1, r8                   ; 020534FC 0810a0e1
	bl       Memcpy_02053160          ; 02053500 16ffffeb
	b        .loc_0205353C            ; 02053504 0c0000ea
.loc_02053508:
	cmp      r2, r7                   ; 02053508 070052e1
	bhi      .loc_02053518            ; 0205350C 0100008a
	cmp      sb, r1                   ; 02053510 010059e1
	bls      .loc_0205353C            ; 02053514 0800009a
.loc_02053518:
	cmp      r7, r2                   ; 02053518 020057e1
	bhs      .loc_02053530            ; 0205351C 0300002a
	mov      r0, r6                   ; 02053520 0600a0e1
	mov      r1, r8                   ; 02053524 0810a0e1
	bl       Memcpy_020532A4          ; 02053528 5dffffeb
	b        .loc_020533F8            ; 0205352C b1ffffea
.loc_02053530:
	add      r8, r8, #1               ; 02053530 018088e2
	cmp      r8, #4                   ; 02053534 040058e3
	blt      .loc_020533EC            ; 02053538 abffffba
.loc_0205353C:
	ldr      r0, [sp]                 ; 0205353C 00009de5
	bl       OsRestoreIrq             ; 02053540 70cffeeb
	mov      r0, r6                   ; 02053544 0600a0e1
	mov      r1, #2                   ; 02053548 0210a0e3
	bl       Timer_02052C78           ; 0205354C c9fdffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02053550 f88fbde8
.loc_02053554:
	ldrh     r1, [r5, #0xe]           ; 02053554 be10d5e1
	lsl      r0, r1, #8               ; 02053558 0104a0e1
	orr      r0, r0, r1, asr #8       ; 0205355C 410480e1
	strh     r0, [r6, #0x38]          ; 02053560 b803c6e1
	ldrb     r0, [r6, #8]             ; 02053564 0800d6e5
	cmp      r0, #9                   ; 02053568 090050e3
	addls    pc, pc, r0, lsl #2       ; 0205356C 00f18f90
	b        .loc_020537E8            ; 02053570 9c0000ea
.loc_02053574:
	b        .loc_0205359C            ; 02053574 080000ea
.loc_02053578:
	b        .loc_020537E8            ; 02053578 9a0000ea
.loc_0205357C:
	b        .loc_0205359C            ; 0205357C 060000ea
.loc_02053580:
	b        .loc_020535B8            ; 02053580 0c0000ea
.loc_02053584:
	b        .loc_020535EC            ; 02053584 180000ea
.loc_02053588:
	b        .loc_020537E8            ; 02053588 960000ea
.loc_0205358C:
	b        .loc_020537CC            ; 0205358C 8e0000ea
.loc_02053590:
	b        .loc_0205375C            ; 02053590 710000ea
.loc_02053594:
	b        .loc_0205375C            ; 02053594 700000ea
.loc_02053598:
	b        .loc_020537CC            ; 02053598 8b0000ea
.loc_0205359C:
	ldr      r0, [sp]                 ; 0205359C 00009de5
	bl       OsRestoreIrq             ; 020535A0 58cffeeb
	mov      r0, sl                   ; 020535A4 0a00a0e1
	mov      r1, r5                   ; 020535A8 0510a0e1
	mov      r2, r4                   ; 020535AC 0420a0e1
	bl       Sub_02052D18             ; 020535B0 d8fdffeb
	b        .loc_0205380C            ; 020535B4 940000ea
.loc_020535B8:
	mov      r0, #4                   ; 020535B8 0400a0e3
	strb     r0, [r6, #8]             ; 020535BC 0800c6e5
	ldr      r0, [r6, #4]             ; 020535C0 040096e5
	cmp      r0, #1                   ; 020535C4 010050e3
	bne      .loc_020535D8            ; 020535C8 0200001a
	str      r7, [r6, #4]             ; 020535CC 047086e5
	ldr      r0, [r6]                 ; 020535D0 000096e5
	bl       Sub_02005764             ; 020535D4 62c8feeb
.loc_020535D8:
	cmp      r4, #0                   ; 020535D8 000054e3
	bne      .loc_020535EC            ; 020535DC 0200001a
	ldr      r0, [sp]                 ; 020535E0 00009de5
	bl       OsRestoreIrq             ; 020535E4 47cffeeb
	b        .loc_0205380C            ; 020535E8 870000ea
.loc_020535EC:
	ldr      r0, [r6, #0x40]          ; 020535EC 400096e5
	add      r0, r0, #1               ; 020535F0 010080e2
	str      r0, [r6, #0x40]          ; 020535F4 400086e5
	ldr      r1, [r6, #0x50]          ; 020535F8 501096e5
	ldr      r0, [r6, #0x48]          ; 020535FC 480096e5
	sub      r0, r0, r1               ; 02053600 010040e0
	cmp      r4, r0                   ; 02053604 000054e1
	movhi    sb, #0                   ; 02053608 0090a083
	movhi    r4, r0                   ; 0205360C 0040a081
	movls    sb, #1                   ; 02053610 0190a093
	cmp      r4, #0                   ; 02053614 000054e3
	beq      .loc_020536EC            ; 02053618 3300000a
	ldr      r2, [r6, #0x70]          ; 0205361C 702096e5
	cmp      r2, #0                   ; 02053620 000052e3
	beq      .loc_02053694            ; 02053624 1a00000a
	add      r0, r1, r4               ; 02053628 040081e0
	cmp      r2, r0                   ; 0205362C 000052e1
	bhi      .loc_02053694            ; 02053630 1700008a
	tst      r8, #1                   ; 02053634 010018e3
	ldrb     r0, [r5, #0xc]           ; 02053638 0c00d5e5
	ldr      r3, [r6, #0x4c]          ; 0205363C 4c3096e5
	bne      .loc_02053670            ; 02053640 0a00001a
	and      r0, r0, #0xf0            ; 02053644 f00000e2
	sub      r2, r2, r1               ; 02053648 012042e0
	add      r0, r5, r0, lsr #2       ; 0205364C 200185e0
	add      r1, r3, r1               ; 02053650 011083e0
	bl       Sub_02008260             ; 02053654 01d3feeb
	ldr      r2, [r6, #0x70]          ; 02053658 702096e5
	ldr      r1, [r6, #0x74]          ; 0205365C 741096e5
	ldr      r0, [r6, #0x50]          ; 02053660 500096e5
	add      r1, r2, r1               ; 02053664 011082e0
	sub      r4, r1, r0               ; 02053668 004041e0
	b        .loc_02053684            ; 0205366C 040000ea
.loc_02053670:
	and      r0, r0, #0xf0            ; 02053670 f00000e2
	mov      r2, r4                   ; 02053674 0420a0e1
	add      r0, r5, r0, lsr #2       ; 02053678 200185e0
	add      r1, r3, r1               ; 0205367C 011083e0
	bl       Sub_02008260             ; 02053680 f6d2feeb
.loc_02053684:
	mov      r0, r6                   ; 02053684 0600a0e1
	str      r7, [r6, #0x70]          ; 02053688 707086e5
	bl       Memcpy_02053260          ; 0205368C f3feffeb
	b        .loc_020536B0            ; 02053690 060000ea
.loc_02053694:
	ldrb     r0, [r5, #0xc]           ; 02053694 0c00d5e5
	ldr      r3, [r6, #0x4c]          ; 02053698 4c3096e5
	mov      r2, r4                   ; 0205369C 0420a0e1
	and      r0, r0, #0xf0            ; 020536A0 f00000e2
	add      r0, r5, r0, lsr #2       ; 020536A4 200185e0
	add      r1, r3, r1               ; 020536A8 011083e0
	bl       Sub_02008260             ; 020536AC ebd2feeb
.loc_020536B0:
	ldr      r1, [r6, #0x50]          ; 020536B0 501096e5
	mov      r0, r6                   ; 020536B4 0600a0e1
	add      r1, r1, r4               ; 020536B8 041081e0
	str      r1, [r6, #0x50]          ; 020536BC 501086e5
	ldr      r1, [r6, #0x24]          ; 020536C0 241096e5
	mov      r5, #0                   ; 020536C4 0050a0e3
	add      r1, r1, r4               ; 020536C8 041081e0
	str      r1, [r6, #0x24]          ; 020536CC 241086e5
	bl       Sub_020531B0             ; 020536D0 b6feffeb
	ldr      r0, [r6, #4]             ; 020536D4 040096e5
	cmp      r0, #2                   ; 020536D8 020050e3
	bne      .loc_020536EC            ; 020536DC 0200001a
	str      r5, [r6, #4]             ; 020536E0 045086e5
	ldr      r0, [r6]                 ; 020536E4 000096e5
	bl       Sub_02005764             ; 020536E8 1dc8feeb
.loc_020536EC:
	cmp      sb, #0                   ; 020536EC 000059e3
	beq      .loc_02053740            ; 020536F0 1200000a
	tst      r8, #1                   ; 020536F4 010018e3
	beq      .loc_02053740            ; 020536F8 1000000a
	ldr      r1, [r6, #0x24]          ; 020536FC 241096e5
	ldr      r0, [sp]                 ; 02053700 00009de5
	add      r1, r1, #1               ; 02053704 011081e2
	str      r1, [r6, #0x24]          ; 02053708 241086e5
	mov      r1, #6                   ; 0205370C 0610a0e3
	strb     r1, [r6, #8]             ; 02053710 0810c6e5
	bl       OsRestoreIrq             ; 02053714 fbcefeeb
	mov      r0, r6                   ; 02053718 0600a0e1
	bl       Thunk_02052D08           ; 0205371C 79fdffeb
	cmp      r4, #0                   ; 02053720 000054e3
	ldreq    r0, [r6, #4]             ; 02053724 04009605
	cmpeq    r0, #2                   ; 02053728 02005003
	bne      .loc_0205380C            ; 0205372C 3600001a
.loc_02053730:
	str      r7, [r6, #4]             ; 02053730 047086e5
	ldr      r0, [r6]                 ; 02053734 000096e5
	bl       Sub_02005764             ; 02053738 09c8feeb
	b        .loc_0205380C            ; 0205373C 320000ea
.loc_02053740:
	ldr      r0, [sp]                 ; 02053740 00009de5
	bl       OsRestoreIrq             ; 02053744 efcefeeb
	cmp      r4, #0                   ; 02053748 000054e3
	beq      .loc_0205380C            ; 0205374C 2e00000a
	mov      r0, r6                   ; 02053750 0600a0e1
	mov      r1, #0                   ; 02053754 0010a0e3
	b        .loc_02053808            ; 02053758 2a0000ea
.loc_0205375C:
	tst      r8, #1                   ; 0205375C 010018e3
	beq      .loc_0205379C            ; 02053760 0d00000a
	ldr      r1, [r6, #0x24]          ; 02053764 241096e5
	add      r0, r4, #1               ; 02053768 010084e2
	add      r1, r1, r0               ; 0205376C 001081e0
	ldr      r0, [sp]                 ; 02053770 00009de5
	str      r1, [r6, #0x24]          ; 02053774 241086e5
	bl       OsRestoreIrq             ; 02053778 e2cefeeb
	mov      r0, r6                   ; 0205377C 0600a0e1
	mov      r1, #2                   ; 02053780 0210a0e3
	bl       Timer_02052C78           ; 02053784 3bfdffeb
	strb     r7, [r6, #8]             ; 02053788 0870c6e5
	ldr      r0, [r6, #4]             ; 0205378C 040096e5
	cmp      r0, #2                   ; 02053790 020050e3
	bne      .loc_0205380C            ; 02053794 1c00001a
	b        .loc_02053730            ; 02053798 e4ffffea
.loc_0205379C:
	ldr      r0, [sp]                 ; 0205379C 00009de5
	mov      r1, #8                   ; 020537A0 0810a0e3
	strb     r1, [r6, #8]             ; 020537A4 0810c6e5
	bl       OsRestoreIrq             ; 020537A8 d6cefeeb
	cmp      r4, #0                   ; 020537AC 000054e3
	beq      .loc_0205380C            ; 020537B0 1500000a
	ldr      r1, [r6, #0x24]          ; 020537B4 241096e5
	mov      r0, r6                   ; 020537B8 0600a0e1
	add      r2, r1, r4               ; 020537BC 042081e0
	mov      r1, #2                   ; 020537C0 0210a0e3
	str      r2, [r6, #0x24]          ; 020537C4 242086e5
	b        .loc_02053808            ; 020537C8 0e0000ea
.loc_020537CC:
	ldr      r0, [sp]                 ; 020537CC 00009de5
	strb     r7, [r6, #8]             ; 020537D0 0870c6e5
	bl       OsRestoreIrq             ; 020537D4 cbcefeeb
	ldr      r0, [r6, #4]             ; 020537D8 040096e5
	cmp      r0, #2                   ; 020537DC 020050e3
	bne      .loc_0205380C            ; 020537E0 0900001a
	b        .loc_02053730            ; 020537E4 d1ffffea
.loc_020537E8:
	ldr      r0, [sp]                 ; 020537E8 00009de5
	bl       OsRestoreIrq             ; 020537EC c5cefeeb
	tst      r8, #1                   ; 020537F0 010018e3
	ldrne    r0, [r6, #0x24]          ; 020537F4 24009615
	mov      r1, #2                   ; 020537F8 0210a0e3
	addne    r0, r0, #1               ; 020537FC 01008012
	strne    r0, [r6, #0x24]          ; 02053800 24008615
	mov      r0, r6                   ; 02053804 0600a0e1
.loc_02053808:
	bl       Timer_02052C78           ; 02053808 1afdffeb
.loc_0205380C:
	bl       Sub_020057D4             ; 0205380C f0c7feeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02053810 f88fbde8


Sub_02053814::
; General logic (not yet identified)
; arm at 0x02053814, 0xE4 bytes
; calls: Sub_02052AB8, OsDisableIrq, OsRestoreIrq, Timer_02052C78, Sub_02005764, Thunk_02052D08, Sub_02052D18
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02053814 f8402de9
	mov      r7, r0                   ; 02053818 0070a0e1
	mov      r6, r1                   ; 0205381C 0160a0e1
	mov      r5, r2                   ; 02053820 0250a0e1
	bl       Sub_02052AB8             ; 02053824 a3fcffeb
	movs     r4, r0                   ; 02053828 0040b0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 0205382C f880bd08
	bl       OsDisableIrq             ; 02053830 afcefeeb
	ldrb     r1, [r4, #8]             ; 02053834 0810d4e5
	cmp      r1, #4                   ; 02053838 040051e3
	beq      .loc_020538BC            ; 0205383C 1e00000a
	cmp      r1, #7                   ; 02053840 070051e3
	beq      .loc_02053854            ; 02053844 0200000a
	cmp      r1, #8                   ; 02053848 080051e3
	beq      .loc_0205387C            ; 0205384C 0a00000a
	b        .loc_020538E0            ; 02053850 220000ea
.loc_02053854:
	ldr      r2, [r4, #0x24]          ; 02053854 242094e5
	mov      r1, #9                   ; 02053858 0910a0e3
	add      r2, r2, #1               ; 0205385C 012082e2
	str      r2, [r4, #0x24]          ; 02053860 242084e5
	strb     r1, [r4, #8]             ; 02053864 0810c4e5
	bl       OsRestoreIrq             ; 02053868 a6cefeeb
	mov      r0, r4                   ; 0205386C 0400a0e1
	mov      r1, #2                   ; 02053870 0210a0e3
	bl       Timer_02052C78           ; 02053874 fffcffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02053878 f880bde8
.loc_0205387C:
	ldr      r1, [r4, #0x24]          ; 0205387C 241094e5
	add      r1, r1, #1               ; 02053880 011081e2
	str      r1, [r4, #0x24]          ; 02053884 241084e5
	bl       OsRestoreIrq             ; 02053888 9ecefeeb
	mov      r0, r4                   ; 0205388C 0400a0e1
	mov      r1, #2                   ; 02053890 0210a0e3
	bl       Timer_02052C78           ; 02053894 f7fcffeb
	mov      r1, #0                   ; 02053898 0010a0e3
	strb     r1, [r4, #8]             ; 0205389C 0810c4e5
	ldr      r0, [r4, #4]             ; 020538A0 040094e5
	cmp      r0, #2                   ; 020538A4 020050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020538A8 f880bd18
	str      r1, [r4, #4]             ; 020538AC 041084e5
	ldr      r0, [r4]                 ; 020538B0 000094e5
	bl       Sub_02005764             ; 020538B4 aac7feeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020538B8 f880bde8
.loc_020538BC:
	ldr      r2, [r4, #0x24]          ; 020538BC 242094e5
	mov      r1, #6                   ; 020538C0 0610a0e3
	add      r2, r2, #1               ; 020538C4 012082e2
	str      r2, [r4, #0x24]          ; 020538C8 242084e5
	strb     r1, [r4, #8]             ; 020538CC 0810c4e5
	bl       OsRestoreIrq             ; 020538D0 8ccefeeb
	mov      r0, r4                   ; 020538D4 0400a0e1
	bl       Thunk_02052D08           ; 020538D8 0afdffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020538DC f880bde8
.loc_020538E0:
	bl       OsRestoreIrq             ; 020538E0 88cefeeb
	mov      r0, r7                   ; 020538E4 0700a0e1
	mov      r1, r6                   ; 020538E8 0610a0e1
	mov      r2, r5                   ; 020538EC 0520a0e1
	bl       Sub_02052D18             ; 020538F0 08fdffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020538F4 f880bde8


Sub_020538F8::
; General logic (not yet identified)
; arm at 0x020538F8, 0x3C bytes
; calls: Sub_02052AB8, Sub_020057D4, Sub_02005764
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020538F8 10402de9
	bl       Sub_02052AB8             ; 020538FC 6dfcffeb
	movs     r4, r0                   ; 02053900 0040b0e1
	popeq    {r4, pc}                 ; 02053904 1080bd08
	bl       Sub_020057D4             ; 02053908 b1c7feeb
	mov      r1, #0                   ; 0205390C 0010a0e3
	strb     r1, [r4, #8]             ; 02053910 0810c4e5
	ldr      r0, [r4, #4]             ; 02053914 040094e5
	sub      r0, r0, #1               ; 02053918 010040e2
	cmp      r0, #1                   ; 0205391C 010050e3
	pophi    {r4, pc}                 ; 02053920 1080bd88
	str      r1, [r4, #4]             ; 02053924 041084e5
	ldr      r0, [r4]                 ; 02053928 000094e5
	bl       Sub_02005764             ; 0205392C 8cc7feeb
	pop      {r4, pc}                 ; 02053930 1080bde8


Sub_02053934::
; General logic (not yet identified)
; arm at 0x02053934, 0x134 bytes
; calls: Sub_020510AC, Sub_02052F94, Sub_0205306C, Sub_020532F4, Sub_02053814, Sub_020538F8, Sub_02052D18
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02053934 70402de9
	mov      r4, r2                   ; 02053938 0240a0e1
	mov      r6, r0                   ; 0205393C 0060a0e1
	mov      r5, r1                   ; 02053940 0150a0e1
	cmp      r4, #0x14                ; 02053944 140054e3
	poplo    {r4, r5, r6, pc}         ; 02053948 7080bd38
	ldrb     r0, [r5, #0xc]           ; 0205394C 0c00d5e5
	and      r0, r0, #0xf0            ; 02053950 f00000e2
	cmp      r0, #0x50                ; 02053954 500050e3
	poplt    {r4, r5, r6, pc}         ; 02053958 7080bdb8
	cmp      r4, r0, lsr #2           ; 0205395C 200154e1
	poplo    {r4, r5, r6, pc}         ; 02053960 7080bd38
	mov      r0, r5                   ; 02053964 0500a0e1
	mov      r1, r4                   ; 02053968 0410a0e1
	mov      r2, r6                   ; 0205396C 0620a0e1
	mov      r3, #6                   ; 02053970 0630a0e3
	bl       Sub_020510AC             ; 02053974 ccf5ffeb
	cmp      r0, #0                   ; 02053978 000050e3
	popne    {r4, r5, r6, pc}         ; 0205397C 7080bd18
	ldrb     r0, [r5, #0xc]           ; 02053980 0c00d5e5
	ldrb     r2, [r5, #0xd]           ; 02053984 0d20d5e5
	and      r1, r0, #0xf0            ; 02053988 f01000e2
	and      r0, r2, #0x17            ; 0205398C 170002e2
	cmp      r0, #0x10                ; 02053990 100050e3
	sub      r4, r4, r1, lsr #2       ; 02053994 214144e0
	bgt      .loc_020539C4            ; 02053998 090000ca
	cmp      r0, #0x10                ; 0205399C 100050e3
	bge      .loc_02053A1C            ; 020539A0 1d0000aa
	cmp      r0, #2                   ; 020539A4 020050e3
	bgt      .loc_02053A44            ; 020539A8 250000ca
	cmp      r0, #1                   ; 020539AC 010050e3
	blt      .loc_02053A44            ; 020539B0 230000ba
	beq      .loc_02053A30            ; 020539B4 1d00000a
	cmp      r0, #2                   ; 020539B8 020050e3
	beq      .loc_020539E4            ; 020539BC 0800000a
	b        .loc_02053A44            ; 020539C0 1f0000ea
.loc_020539C4:
	cmp      r0, #0x12                ; 020539C4 120050e3
	bgt      .loc_02053A44            ; 020539C8 1d0000ca
	cmp      r0, #0x11                ; 020539CC 110050e3
	blt      .loc_02053A44            ; 020539D0 1b0000ba
	beq      .loc_02053A1C            ; 020539D4 1000000a
	cmp      r0, #0x12                ; 020539D8 120050e3
	beq      .loc_02053A00            ; 020539DC 0700000a
	b        .loc_02053A44            ; 020539E0 170000ea
.loc_020539E4:
	tst      r2, #0x28                ; 020539E4 280012e3
	popne    {r4, r5, r6, pc}         ; 020539E8 7080bd18
	mov      r0, r6                   ; 020539EC 0600a0e1
	mov      r1, r5                   ; 020539F0 0510a0e1
	mov      r2, r4                   ; 020539F4 0420a0e1
	bl       Sub_02052F94             ; 020539F8 65fdffeb
	pop      {r4, r5, r6, pc}         ; 020539FC 7080bde8
.loc_02053A00:
	tst      r2, #0x28                ; 02053A00 280012e3
	popne    {r4, r5, r6, pc}         ; 02053A04 7080bd18
	mov      r0, r6                   ; 02053A08 0600a0e1
	mov      r1, r5                   ; 02053A0C 0510a0e1
	mov      r2, r4                   ; 02053A10 0420a0e1
	bl       Sub_0205306C             ; 02053A14 94fdffeb
	pop      {r4, r5, r6, pc}         ; 02053A18 7080bde8
.loc_02053A1C:
	mov      r0, r6                   ; 02053A1C 0600a0e1
	mov      r1, r5                   ; 02053A20 0510a0e1
	mov      r2, r4                   ; 02053A24 0420a0e1
	bl       Sub_020532F4             ; 02053A28 31feffeb
	pop      {r4, r5, r6, pc}         ; 02053A2C 7080bde8
.loc_02053A30:
	mov      r0, r6                   ; 02053A30 0600a0e1
	mov      r1, r5                   ; 02053A34 0510a0e1
	mov      r2, r4                   ; 02053A38 0420a0e1
	bl       Sub_02053814             ; 02053A3C 74ffffeb
	pop      {r4, r5, r6, pc}         ; 02053A40 7080bde8
.loc_02053A44:
	tst      r2, #4                   ; 02053A44 040012e3
	mov      r0, r6                   ; 02053A48 0600a0e1
	mov      r1, r5                   ; 02053A4C 0510a0e1
	beq      .loc_02053A5C            ; 02053A50 0100000a
	bl       Sub_020538F8             ; 02053A54 a7ffffeb
	pop      {r4, r5, r6, pc}         ; 02053A58 7080bde8
.loc_02053A5C:
	mov      r2, r4                   ; 02053A5C 0420a0e1
	bl       Sub_02052D18             ; 02053A60 acfcffeb
	pop      {r4, r5, r6, pc}         ; 02053A64 7080bde8


Sub_02053A68::
; Contains a loop
; arm at 0x02053A68, 0x214 bytes
; calls: Sub_020510AC, OsDisableIrq, Sub_02008260, Sub_02005764, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02053A68 f8432de9
	mov      r6, r2                   ; 02053A6C 0260a0e1
	mov      r8, r0                   ; 02053A70 0080a0e1
	mov      r7, r1                   ; 02053A74 0170a0e1
	cmp      r6, #8                   ; 02053A78 080056e3
	poplo    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02053A7C f883bd38
	ldrh     r0, [r7, #6]             ; 02053A80 b600d7e1
	cmp      r0, #0                   ; 02053A84 000050e3
	beq      .loc_02053AA8            ; 02053A88 0600000a
	mov      r0, r7                   ; 02053A8C 0700a0e1
	mov      r1, r6                   ; 02053A90 0610a0e1
	mov      r2, r8                   ; 02053A94 0820a0e1
	mov      r3, #0x11                ; 02053A98 1130a0e3
	bl       Sub_020510AC             ; 02053A9C 82f5ffeb
	cmp      r0, #0                   ; 02053AA0 000050e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02053AA4 f883bd18
.loc_02053AA8:
	bl       OsDisableIrq             ; 02053AA8 11cefeeb
	; ptr 0x0215C1E0
	ldr      r1, [pc, #0x1c4]         ; 02053AAC c4119fe5
	mov      r5, r0                   ; 02053AB0 0050a0e1
	ldr      r1, [r1, #8]             ; 02053AB4 081091e5
	cmp      r1, #0                   ; 02053AB8 000051e3
	beq      .loc_02053C6C            ; 02053ABC 6a00000a
	mvn      ip, #0                   ; 02053AC0 00c0e0e3
.loc_02053AC4:
	ldr      r4, [r1, #0xa4]          ; 02053AC4 a44091e5
	cmp      r4, #0                   ; 02053AC8 000054e3
	ldrne    r0, [r4]                 ; 02053ACC 00009415
	cmpne    r0, #0                   ; 02053AD0 00005013
	beq      .loc_02053C60            ; 02053AD4 6100000a
	ldrb     r0, [r4, #8]             ; 02053AD8 0800d4e5
	cmp      r0, #0xa                 ; 02053ADC 0a0050e3
	bne      .loc_02053C60            ; 02053AE0 5e00001a
	ldrh     r3, [r7, #2]             ; 02053AE4 b230d7e1
	ldrh     r2, [r4, #0xa]           ; 02053AE8 ba20d4e1
	lsl      r0, r3, #8               ; 02053AEC 0304a0e1
	orr      r0, r0, r3, asr #8       ; 02053AF0 430480e1
	lsl      r0, r0, #0x10            ; 02053AF4 0008a0e1
	cmp      r2, r0, lsr #16          ; 02053AF8 200852e1
	bne      .loc_02053C60            ; 02053AFC 5700001a
	ldrh     r3, [r4, #0x18]          ; 02053B00 b831d4e1
	cmp      r3, #0                   ; 02053B04 000053e3
	beq      .loc_02053B24            ; 02053B08 0500000a
	ldrh     r2, [r7]                 ; 02053B0C b020d7e1
	lsl      r0, r2, #8               ; 02053B10 0204a0e1
	orr      r0, r0, r2, asr #8       ; 02053B14 420480e1
	lsl      r0, r0, #0x10            ; 02053B18 0008a0e1
	cmp      r3, r0, lsr #16          ; 02053B1C 200853e1
	bne      .loc_02053C60            ; 02053B20 4e00001a
.loc_02053B24:
	ldr      r0, [r4, #0x1c]          ; 02053B24 1c0094e5
	cmp      r0, #0                   ; 02053B28 000050e3
	cmpne    r0, ip                   ; 02053B2C 0c005011
	beq      .loc_02053B68            ; 02053B30 0c00000a
	ldrh     sb, [r8, #0xe]           ; 02053B34 be90d8e1
	ldrh     lr, [r8, #0xc]           ; 02053B38 bce0d8e1
	lsl      r2, sb, #8               ; 02053B3C 0924a0e1
	lsl      r3, lr, #8               ; 02053B40 0e34a0e1
	orr      lr, r3, lr, asr #8       ; 02053B44 4ee483e1
	orr      r3, r2, sb, asr #8       ; 02053B48 493482e1
	lsl      r2, lr, #0x10            ; 02053B4C 0e28a0e1
	lsl      r3, r3, #0x10            ; 02053B50 0338a0e1
	lsr      lr, r2, #0x10            ; 02053B54 22e8a0e1
	lsr      r2, r3, #0x10            ; 02053B58 2328a0e1
	orr      r2, r2, lr, lsl #16      ; 02053B5C 0e2882e1
	cmp      r0, r2                   ; 02053B60 020050e1
	bne      .loc_02053C60            ; 02053B64 3d00001a
.loc_02053B68:
	ldrh     r3, [r8, #0x12]          ; 02053B68 b231d8e1
	ldrh     r2, [r8, #0x10]          ; 02053B6C b021d8e1
	lsl      r0, r3, #8               ; 02053B70 0304a0e1
	lsl      r1, r2, #8               ; 02053B74 0214a0e1
	orr      r2, r1, r2, asr #8       ; 02053B78 422481e1
	orr      r1, r0, r3, asr #8       ; 02053B7C 431480e1
	lsl      r0, r2, #0x10            ; 02053B80 0208a0e1
	lsl      r1, r1, #0x10            ; 02053B84 0118a0e1
	lsr      r2, r0, #0x10            ; 02053B88 2028a0e1
	lsr      r0, r1, #0x10            ; 02053B8C 2108a0e1
	orr      r0, r0, r2, lsl #16      ; 02053B90 020880e1
	str      r0, [r4, #0x14]          ; 02053B94 140084e5
	ldr      r0, [r4, #0x1c]          ; 02053B98 1c0094e5
	cmp      r0, #0                   ; 02053B9C 000050e3
	bne      .loc_02053BE4            ; 02053BA0 0f00001a
	ldrh     r3, [r8, #0xe]           ; 02053BA4 be30d8e1
	ldrh     r2, [r8, #0xc]           ; 02053BA8 bc20d8e1
	lsl      r0, r3, #8               ; 02053BAC 0304a0e1
	lsl      r1, r2, #8               ; 02053BB0 0214a0e1
	orr      r2, r1, r2, asr #8       ; 02053BB4 422481e1
	orr      r1, r0, r3, asr #8       ; 02053BB8 431480e1
	lsl      r0, r2, #0x10            ; 02053BBC 0208a0e1
	lsl      r1, r1, #0x10            ; 02053BC0 0118a0e1
	lsr      r2, r0, #0x10            ; 02053BC4 2028a0e1
	lsr      r0, r1, #0x10            ; 02053BC8 2108a0e1
	orr      r0, r0, r2, lsl #16      ; 02053BCC 020880e1
	str      r0, [r4, #0x1c]          ; 02053BD0 1c0084e5
	ldrh     r1, [r7]                 ; 02053BD4 b010d7e1
	lsl      r0, r1, #8               ; 02053BD8 0104a0e1
	orr      r0, r0, r1, asr #8       ; 02053BDC 410480e1
	strh     r0, [r4, #0x18]          ; 02053BE0 b801c4e1
.loc_02053BE4:
	ldr      r0, [r4, #0x50]          ; 02053BE4 500094e5
	cmp      r0, #0                   ; 02053BE8 000050e3
	bne      .loc_02053C6C            ; 02053BEC 1e00001a
	ldr      r1, [r4, #0x48]          ; 02053BF0 481094e5
	sub      r0, r6, #8               ; 02053BF4 080046e2
	cmp      r0, r1                   ; 02053BF8 010050e1
	strhi    r1, [r4, #0x50]          ; 02053BFC 50108485
	strls    r0, [r4, #0x50]          ; 02053C00 50008495
	ldr      r1, [r4, #0x4c]          ; 02053C04 4c1094e5
	ldr      r2, [r4, #0x50]          ; 02053C08 502094e5
	add      r0, r7, #8               ; 02053C0C 080087e2
	bl       Sub_02008260             ; 02053C10 92d1feeb
	ldr      r0, [r4, #4]             ; 02053C14 040094e5
	cmp      r0, #3                   ; 02053C18 030050e3
	bne      .loc_02053C34            ; 02053C1C 0400001a
	mov      r0, #0                   ; 02053C20 0000a0e3
	str      r0, [r4, #4]             ; 02053C24 040084e5
	ldr      r0, [r4]                 ; 02053C28 000094e5
	bl       Sub_02005764             ; 02053C2C ccc6feeb
	b        .loc_02053C6C            ; 02053C30 0d0000ea
.loc_02053C34:
	ldr      r3, [r4, #0x44]          ; 02053C34 443094e5
	cmp      r3, #0                   ; 02053C38 000053e3
	beq      .loc_02053C6C            ; 02053C3C 0a00000a
	ldr      r0, [r4, #0x4c]          ; 02053C40 4c0094e5
	ldr      r1, [r4, #0x50]          ; 02053C44 501094e5
	mov      r2, r4                   ; 02053C48 0420a0e1
	blx      r3                       ; 02053C4C 33ff2fe1
	cmp      r0, #0                   ; 02053C50 000050e3
	movne    r0, #0                   ; 02053C54 0000a013
	strne    r0, [r4, #0x50]          ; 02053C58 50008415
	b        .loc_02053C6C            ; 02053C5C 020000ea
.loc_02053C60:
	ldr      r1, [r1, #0x68]          ; 02053C60 681091e5
	cmp      r1, #0                   ; 02053C64 000051e3
	bne      .loc_02053AC4            ; 02053C68 95ffff1a
.loc_02053C6C:
	mov      r0, r5                   ; 02053C6C 0500a0e1
	bl       OsRestoreIrq             ; 02053C70 a4cdfeeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02053C74 f883bde8
	.word    0x0215C1E0          ; 02053C78

