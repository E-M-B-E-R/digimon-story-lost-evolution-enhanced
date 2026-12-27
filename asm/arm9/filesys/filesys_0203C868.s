; filesys/filesys_0203C868.s  0x0203C868-0x0203D8DC  (filesys)
; ROM file-system access. Categories are heuristic.

	.text


GamespySub_0203C868::
; References strings: "\newuser\" | "\email\" | "\nick\"
; Contains a loop
; arm at 0x0203C868, 0x250 bytes
; calls: Sub_02044B00, TextDrawCstr, Sub_0203B0CC, Strlen, Sub_02035948, Sub_02035964, Sub_02035C48
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0203C868 f84f2de9
	sub      sp, sp, #0xc8            ; 0203C86C c8d04de2
	mov      sl, r0                   ; 0203C870 00a0a0e1
	ldr      r6, [sl]                 ; 0203C874 00609ae5
	add      r4, sp, #0               ; 0203C878 00408de2
	add      r0, r6, #0x77            ; 0203C87C 770086e2
	mov      sb, r1                   ; 0203C880 0190a0e1
	mov      r1, r4                   ; 0203C884 0410a0e1
	add      r0, r0, #0x100           ; 0203C888 010c80e2
	bl       Sub_02044B00             ; 0203C88C 9b2000eb
	; string "\newuser\"
	ldr      r2, [pc, #0x1e8]         ; 0203C890 e8219fe5
	mov      r0, sl                   ; 0203C894 0a00a0e1
	add      r1, r6, #0x210           ; 0203C898 211e86e2
	bl       TextDrawCstr             ; 0203C89C fef9ffeb
	; string "\email\"
	ldr      r2, [pc, #0x1dc]         ; 0203C8A0 dc219fe5
	mov      r0, sl                   ; 0203C8A4 0a00a0e1
	add      r1, r6, #0x210           ; 0203C8A8 211e86e2
	bl       TextDrawCstr             ; 0203C8AC faf9ffeb
	mov      r0, sl                   ; 0203C8B0 0a00a0e1
	add      r1, r6, #0x210           ; 0203C8B4 211e86e2
	add      r2, r6, #0x144           ; 0203C8B8 512f86e2
	bl       TextDrawCstr             ; 0203C8BC f6f9ffeb
	; string "\nick\"
	ldr      r2, [pc, #0x1c0]         ; 0203C8C0 c0219fe5
	mov      r0, sl                   ; 0203C8C4 0a00a0e1
	add      r1, r6, #0x210           ; 0203C8C8 211e86e2
	bl       TextDrawCstr             ; 0203C8CC f2f9ffeb
	mov      r0, sl                   ; 0203C8D0 0a00a0e1
	add      r1, r6, #0x210           ; 0203C8D4 211e86e2
	add      r2, r6, #0x110           ; 0203C8D8 112e86e2
	bl       TextDrawCstr             ; 0203C8DC eef9ffeb
	; string "\passwordenc\"
	ldr      r2, [pc, #0x1a4]         ; 0203C8E0 a4219fe5
	mov      r0, sl                   ; 0203C8E4 0a00a0e1
	add      r1, r6, #0x210           ; 0203C8E8 211e86e2
	bl       TextDrawCstr             ; 0203C8EC eaf9ffeb
	mov      r2, r4                   ; 0203C8F0 0420a0e1
	mov      r0, sl                   ; 0203C8F4 0a00a0e1
	add      r1, r6, #0x210           ; 0203C8F8 211e86e2
	bl       TextDrawCstr             ; 0203C8FC e6f9ffeb
	; string "\productid\"
	ldr      r2, [pc, #0x188]         ; 0203C900 88219fe5
	mov      r0, sl                   ; 0203C904 0a00a0e1
	add      r1, r6, #0x210           ; 0203C908 211e86e2
	bl       TextDrawCstr             ; 0203C90C e2f9ffeb
	ldr      r2, [r6, #0x608]         ; 0203C910 082696e5
	mov      r0, sl                   ; 0203C914 0a00a0e1
	add      r1, r6, #0x210           ; 0203C918 211e86e2
	bl       Sub_0203B0CC             ; 0203C91C eaf9ffeb
	; string "\gamename\"
	ldr      r2, [pc, #0x16c]         ; 0203C920 6c219fe5
	mov      r0, sl                   ; 0203C924 0a00a0e1
	add      r1, r6, #0x210           ; 0203C928 211e86e2
	bl       TextDrawCstr             ; 0203C92C daf9ffeb
	ldr      r2, [pc, #0x160]         ; 0203C930 60219fe5
	mov      r0, sl                   ; 0203C934 0a00a0e1
	add      r1, r6, #0x210           ; 0203C938 211e86e2
	bl       TextDrawCstr             ; 0203C93C d6f9ffeb
	; string "\namespaceid\"
	ldr      r2, [pc, #0x154]         ; 0203C940 54219fe5
	mov      r0, sl                   ; 0203C944 0a00a0e1
	add      r1, r6, #0x210           ; 0203C948 211e86e2
	bl       TextDrawCstr             ; 0203C94C d2f9ffeb
	ldr      r2, [r6, #0x60c]         ; 0203C950 0c2696e5
	mov      r0, sl                   ; 0203C954 0a00a0e1
	add      r1, r6, #0x210           ; 0203C958 211e86e2
	bl       Sub_0203B0CC             ; 0203C95C daf9ffeb
	; string "\uniquenick\"
	ldr      r2, [pc, #0x138]         ; 0203C960 38219fe5
	mov      r0, sl                   ; 0203C964 0a00a0e1
	add      r1, r6, #0x210           ; 0203C968 211e86e2
	bl       TextDrawCstr             ; 0203C96C caf9ffeb
	add      r2, r6, #0x2f            ; 0203C970 2f2086e2
	mov      r0, sl                   ; 0203C974 0a00a0e1
	add      r1, r6, #0x210           ; 0203C978 211e86e2
	add      r2, r2, #0x100           ; 0203C97C 012c82e2
	bl       TextDrawCstr             ; 0203C980 c5f9ffeb
	add      r0, sb, #0x200           ; 0203C984 020c89e2
	ldrsb    r0, [r0, #0xc2]          ; 0203C988 d20cd0e1
	cmp      r0, #0                   ; 0203C98C 000050e3
	beq      .loc_0203CA34            ; 0203C990 2700000a
	add      r0, sb, #0xc2            ; 0203C994 c20089e2
	add      r0, r0, #0x200           ; 0203C998 020c80e2
	bl       Strlen                   ; 0203C99C 1588ffeb
	mov      r8, r0                   ; 0203C9A0 0080a0e1
	ldr      r0, [pc, #0xf8]          ; 0203C9A4 f8009fe5
	bl       Sub_02035948             ; 0203C9A8 e6e3ffeb
	cmp      r8, #0                   ; 0203C9AC 000058e3
	mov      r7, #0                   ; 0203C9B0 0070a0e3
	bls      .loc_0203C9F4            ; 0203C9B4 0e00009a
	mov      r5, r7                   ; 0203C9B8 0750a0e1
	mov      fp, #0xff                ; 0203C9BC ffb0a0e3
	add      r4, sp, #0x87            ; 0203C9C0 87408de2
.loc_0203C9C4:
	mov      r0, r5                   ; 0203C9C4 0500a0e1
	mov      r1, fp                   ; 0203C9C8 0b10a0e1
	bl       Sub_02035964             ; 0203C9CC e4e3ffeb
	add      r1, sb, r7               ; 0203C9D0 071089e0
	add      r1, r1, #0x200           ; 0203C9D4 021c81e2
	ldrsb    r1, [r1, #0xc2]          ; 0203C9D8 d21cd1e1
	lsl      r0, r0, #0x18            ; 0203C9DC 000ca0e1
	eor      r0, r1, r0, asr #24      ; 0203C9E0 400c21e0
	strb     r0, [r4, r7]             ; 0203C9E4 0700c4e7
	add      r7, r7, #1               ; 0203C9E8 017087e2
	cmp      r7, r8                   ; 0203C9EC 080057e1
	blo      .loc_0203C9C4            ; 0203C9F0 f3ffff3a
.loc_0203C9F4:
	add      r4, sp, #0x2d            ; 0203C9F4 2d408de2
	add      r0, sp, #0x87            ; 0203C9F8 87008de2
	mov      r5, #0                   ; 0203C9FC 0050a0e3
	mov      r1, r4                   ; 0203CA00 0410a0e1
	mov      r2, r8                   ; 0203CA04 0820a0e1
	mov      r3, #1                   ; 0203CA08 0130a0e3
	strb     r5, [r0, r7]             ; 0203CA0C 0750c0e7
	bl       Sub_02035C48             ; 0203CA10 8ce4ffeb
	; string "\cdkeyenc\"
	ldr      r2, [pc, #0x8c]          ; 0203CA14 8c209fe5
	mov      r0, sl                   ; 0203CA18 0a00a0e1
	add      r1, r6, #0x210           ; 0203CA1C 211e86e2
	bl       TextDrawCstr             ; 0203CA20 9df9ffeb
	mov      r0, sl                   ; 0203CA24 0a00a0e1
	mov      r2, r4                   ; 0203CA28 0420a0e1
	add      r1, r6, #0x210           ; 0203CA2C 211e86e2
	bl       TextDrawCstr             ; 0203CA30 99f9ffeb
.loc_0203CA34:
	; string "\partnerid\"
	ldr      r2, [pc, #0x70]          ; 0203CA34 70209fe5
	mov      r0, sl                   ; 0203CA38 0a00a0e1
	add      r1, r6, #0x210           ; 0203CA3C 211e86e2
	bl       TextDrawCstr             ; 0203CA40 95f9ffeb
	ldr      r2, [r6, #0x1a4]         ; 0203CA44 a42196e5
	mov      r0, sl                   ; 0203CA48 0a00a0e1
	add      r1, r6, #0x210           ; 0203CA4C 211e86e2
	bl       Sub_0203B0CC             ; 0203CA50 9df9ffeb
	; string "\id\1"
	ldr      r2, [pc, #0x54]          ; 0203CA54 54209fe5
	mov      r0, sl                   ; 0203CA58 0a00a0e1
	add      r1, r6, #0x210           ; 0203CA5C 211e86e2
	bl       TextDrawCstr             ; 0203CA60 8df9ffeb
	; string "\final\"
	ldr      r2, [pc, #0x48]          ; 0203CA64 48209fe5
	mov      r0, sl                   ; 0203CA68 0a00a0e1
	add      r1, r6, #0x210           ; 0203CA6C 211e86e2
	bl       TextDrawCstr             ; 0203CA70 89f9ffeb
	mov      r0, #0                   ; 0203CA74 0000a0e3
	add      sp, sp, #0xc8            ; 0203CA78 c8d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CA7C f88fbde8
	; ptr to string "\newuser\"
	.word    0x0214D2A8          ; 0203CA80
	; ptr to string "\email\"
	.word    0x0214D2B4          ; 0203CA84
	; ptr to string "\nick\"
	.word    0x0214D2BC          ; 0203CA88
	; ptr to string "\passwordenc\"
	.word    0x0214D2C4          ; 0203CA8C
	; ptr to string "\productid\"
	.word    0x0214D258          ; 0203CA90
	; ptr to string "\gamename\"
	.word    0x0214D264          ; 0203CA94
	.word    0x021642F0          ; 0203CA98
	; ptr to string "\namespaceid\"
	.word    0x0214D270          ; 0203CA9C
	; ptr to string "\uniquenick\"
	.word    0x0214D1F8          ; 0203CAA0
	.word    0x79707367          ; 0203CAA4
	; ptr to string "\cdkeyenc\"
	.word    0x0214D2D4          ; 0203CAA8
	; ptr to string "\partnerid\"
	.word    0x0214D22C          ; 0203CAAC
	; ptr to string "\id\1"
	.word    0x0214D298          ; 0203CAB0
	; ptr to string "\final\"
	.word    0x0214D2A0          ; 0203CAB4


GamespySub_0203CAB8::
; References strings: "\pid\" | "\lc\1" | "Unexpected data was received from the se"
; Contains a loop
; arm at 0x0203CAB8, 0x708 bytes, class: filesys
; calls: Sub_020446F4, GamespySub_02041A0C, Sub_020447D0, Sub_020201C0, Sub_02044AC8, Sub_0203B9A8, Strlen_0201EC70, GamespySub_0203C868 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0203CAB8 f04f2de9
	sub      sp, sp, #0x2ac           ; 0203CABC abdf4de2
	mov      r8, r2                   ; 0203CAC0 0280a0e1
	mov      r5, #0                   ; 0203CAC4 0050a0e3
	mov      sl, r0                   ; 0203CAC8 00a0a0e1
	mov      sb, r1                   ; 0203CACC 0190a0e1
	mov      r1, r8                   ; 0203CAD0 0810a0e1
	mov      r2, r5                   ; 0203CAD4 0520a0e1
	ldr      r7, [sl]                 ; 0203CAD8 00709ae5
	mov      fp, #1                   ; 0203CADC 01b0a0e3
	mov      r4, #3                   ; 0203CAE0 0340a0e3
	bl       Sub_020446F4             ; 0203CAE4 021f00eb
	cmp      r0, #0                   ; 0203CAE8 000050e3
	beq      .loc_0203CB88            ; 0203CAEC 2500000a
	ldr      r2, [r7, #0x5b8]         ; 0203CAF0 b82597e5
	ldr      r0, [pc, #0x668]         ; 0203CAF4 68069fe5
	cmp      r2, r0                   ; 0203CAF8 000052e1
	bne      .loc_0203CB20            ; 0203CAFC 0700001a
	ldr      r1, [r7, #0x1a0]         ; 0203CB00 a01197e5
	cmp      r1, #0                   ; 0203CB04 000051e3
	beq      .loc_0203CB20            ; 0203CB08 0400000a
	mov      r0, sl                   ; 0203CB0C 0a00a0e1
	bl       GamespySub_02041A0C      ; 0203CB10 bd1300eb
	str      r5, [r7, #0x19c]         ; 0203CB14 9c5187e5
	str      r5, [r7, #0x1a0]         ; 0203CB18 a05187e5
	b        .loc_0203CB58            ; 0203CB1C 0d0000ea
.loc_0203CB20:
	ldr      r0, [pc, #0x640]         ; 0203CB20 40069fe5
	cmp      r2, r0                   ; 0203CB24 000052e1
	bne      .loc_0203CB58            ; 0203CB28 0a00001a
	add      r4, sp, #0xab            ; 0203CB2C ab408de2
	; string "\pid\"
	ldr      r1, [pc, #0x634]         ; 0203CB30 34169fe5
	mov      r0, r8                   ; 0203CB34 0800a0e1
	mov      r2, r4                   ; 0203CB38 0420a0e1
	mov      r3, #0x200               ; 0203CB3C 023ca0e3
	bl       Sub_020447D0             ; 0203CB40 221f00eb
	cmp      r0, #0                   ; 0203CB44 000050e3
	beq      .loc_0203CB58            ; 0203CB48 0200000a
	mov      r0, r4                   ; 0203CB4C 0400a0e1
	bl       Sub_020201C0             ; 0203CB50 9a8dffeb
	str      r0, [r7, #0x1a0]         ; 0203CB54 a00187e5
.loc_0203CB58:
	ldr      r1, [r7, #0x5b8]         ; 0203CB58 b81597e5
	mov      r0, sl                   ; 0203CB5C 0a00a0e1
	mov      r2, r7                   ; 0203CB60 0720a0e1
	bl       Sub_02044AC8             ; 0203CB64 d71f00eb
	mov      r4, #4                   ; 0203CB68 0440a0e3
	mov      r0, sl                   ; 0203CB6C 0a00a0e1
	mov      r1, r4                   ; 0203CB70 0410a0e1
	mov      r2, #1                   ; 0203CB74 0120a0e3
	bl       Sub_0203B9A8             ; 0203CB78 8afbffeb
	add      sp, sp, #0x2ac           ; 0203CB7C abdf8de2
	mov      r0, r4                   ; 0203CB80 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CB84 f08fbde8
.loc_0203CB88:
	ldr      r0, [sb, #0x14]          ; 0203CB88 140099e5
	ldr      r6, [sb, #4]             ; 0203CB8C 046099e5
	cmp      r0, #1                   ; 0203CB90 010050e3
	beq      .loc_0203CBAC            ; 0203CB94 0400000a
	cmp      r0, #2                   ; 0203CB98 020050e3
	beq      .loc_0203CD98            ; 0203CB9C 7d00000a
	cmp      r0, #3                   ; 0203CBA0 030050e3
	beq      .loc_0203CC80            ; 0203CBA4 3500000a
	b        .loc_0203D158            ; 0203CBA8 6a0100ea
.loc_0203CBAC:
	; string "\lc\1"
	ldr      r1, [pc, #0x5bc]         ; 0203CBAC bc159fe5
	mov      r0, r8                   ; 0203CBB0 0800a0e1
	mov      r2, #5                   ; 0203CBB4 0520a0e3
	bl       Strlen_0201EC70          ; 0203CBB8 2c88ffeb
	cmp      r0, #0                   ; 0203CBBC 000050e3
	beq      .loc_0203CBF0            ; 0203CBC0 0a00000a
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0x5a8]         ; 0203CBC4 a8259fe5
	mov      r0, sl                   ; 0203CBC8 0a00a0e1
	mov      r1, fp                   ; 0203CBCC 0b10a0e1
	bl       Sub_02044AC8             ; 0203CBD0 bc1f00eb
	mov      r0, sl                   ; 0203CBD4 0a00a0e1
	mov      r1, r4                   ; 0203CBD8 0410a0e1
	mov      r2, fp                   ; 0203CBDC 0b20a0e1
	bl       Sub_0203B9A8             ; 0203CBE0 70fbffeb
	add      sp, sp, #0x2ac           ; 0203CBE4 abdf8de2
	mov      r0, r4                   ; 0203CBE8 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CBEC f08fbde8
.loc_0203CBF0:
	; string "\challenge\"
	ldr      r1, [pc, #0x580]         ; 0203CBF0 80159fe5
	mov      r0, r8                   ; 0203CBF4 0800a0e1
	mov      r2, r6                   ; 0203CBF8 0620a0e1
	mov      r3, #0x80                ; 0203CBFC 8030a0e3
	bl       Sub_020447D0             ; 0203CC00 f21e00eb
	cmp      r0, #0                   ; 0203CC04 000050e3
	bne      .loc_0203CC38            ; 0203CC08 0a00001a
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0x560]         ; 0203CC0C 60259fe5
	mov      r0, sl                   ; 0203CC10 0a00a0e1
	mov      r1, fp                   ; 0203CC14 0b10a0e1
	bl       Sub_02044AC8             ; 0203CC18 aa1f00eb
	mov      r0, sl                   ; 0203CC1C 0a00a0e1
	mov      r1, r4                   ; 0203CC20 0410a0e1
	mov      r2, fp                   ; 0203CC24 0b20a0e1
	bl       Sub_0203B9A8             ; 0203CC28 5efbffeb
	add      sp, sp, #0x2ac           ; 0203CC2C abdf8de2
	mov      r0, r4                   ; 0203CC30 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CC34 f08fbde8
.loc_0203CC38:
	ldr      r0, [r6, #0x304]         ; 0203CC38 040396e5
	mov      r1, r6                   ; 0203CC3C 0610a0e1
	cmp      r0, #0                   ; 0203CC40 000050e3
	mov      r0, sl                   ; 0203CC44 0a00a0e1
	beq      .loc_0203CC64            ; 0203CC48 0500000a
	bl       GamespySub_0203C868      ; 0203CC4C 05ffffeb
	cmp      r0, #0                   ; 0203CC50 000050e3
	addne    sp, sp, #0x2ac           ; 0203CC54 abdf8d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CC58 f08fbd18
	str      r4, [sb, #0x14]          ; 0203CC5C 144089e5
	b        .loc_0203D158            ; 0203CC60 3c0100ea
.loc_0203CC64:
	bl       GamespySub_0203C444      ; 0203CC64 f6fdffeb
	cmp      r0, #0                   ; 0203CC68 000050e3
	addne    sp, sp, #0x2ac           ; 0203CC6C abdf8d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CC70 f08fbd18
.loc_0203CC74:
	mov      r0, #2                   ; 0203CC74 0200a0e3
	str      r0, [sb, #0x14]          ; 0203CC78 140089e5
	b        .loc_0203D158            ; 0203CC7C 350100ea
.loc_0203CC80:
	; string "\nur\"
	ldr      r1, [pc, #0x4f4]         ; 0203CC80 f4149fe5
	mov      r0, r8                   ; 0203CC84 0800a0e1
	mov      r2, #5                   ; 0203CC88 0520a0e3
	bl       Strlen_0201EC70          ; 0203CC8C f787ffeb
	cmp      r0, #0                   ; 0203CC90 000050e3
	beq      .loc_0203CCC4            ; 0203CC94 0a00000a
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0x4d4]         ; 0203CC98 d4249fe5
	mov      r0, sl                   ; 0203CC9C 0a00a0e1
	mov      r1, fp                   ; 0203CCA0 0b10a0e1
	bl       Sub_02044AC8             ; 0203CCA4 871f00eb
	mov      r0, sl                   ; 0203CCA8 0a00a0e1
	mov      r1, r4                   ; 0203CCAC 0410a0e1
	mov      r2, fp                   ; 0203CCB0 0b20a0e1
	bl       Sub_0203B9A8             ; 0203CCB4 3bfbffeb
	add      sp, sp, #0x2ac           ; 0203CCB8 abdf8de2
	mov      r0, r4                   ; 0203CCBC 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CCC0 f08fbde8
.loc_0203CCC4:
	add      r5, sp, #0xab            ; 0203CCC4 ab508de2
	mov      fp, #0x200               ; 0203CCC8 02bca0e3
	; string "\userid\"
	ldr      r1, [pc, #0x4ac]         ; 0203CCCC ac149fe5
	mov      r0, r8                   ; 0203CCD0 0800a0e1
	mov      r2, r5                   ; 0203CCD4 0520a0e1
	mov      r3, fp                   ; 0203CCD8 0b30a0e1
	bl       Sub_020447D0             ; 0203CCDC bb1e00eb
	cmp      r0, #0                   ; 0203CCE0 000050e3
	bne      .loc_0203CD18            ; 0203CCE4 0b00001a
	mov      r5, #1                   ; 0203CCE8 0150a0e3
	; string "Unexepected data was received from the server."
	ldr      r2, [pc, #0x490]         ; 0203CCEC 90249fe5
	mov      r0, sl                   ; 0203CCF0 0a00a0e1
	mov      r1, r5                   ; 0203CCF4 0510a0e1
	bl       Sub_02044AC8             ; 0203CCF8 721f00eb
	mov      r0, sl                   ; 0203CCFC 0a00a0e1
	mov      r1, r4                   ; 0203CD00 0410a0e1
	mov      r2, r5                   ; 0203CD04 0520a0e1
	bl       Sub_0203B9A8             ; 0203CD08 26fbffeb
	add      sp, sp, #0x2ac           ; 0203CD0C abdf8de2
	mov      r0, r4                   ; 0203CD10 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CD14 f08fbde8
.loc_0203CD18:
	mov      r0, r5                   ; 0203CD18 0500a0e1
	bl       Sub_020201C0             ; 0203CD1C 278dffeb
	str      r0, [r7, #0x19c]         ; 0203CD20 9c0187e5
	; string "\profileid\"
	ldr      r1, [pc, #0x45c]         ; 0203CD24 5c149fe5
	mov      r0, r8                   ; 0203CD28 0800a0e1
	mov      r2, r5                   ; 0203CD2C 0520a0e1
	mov      r3, fp                   ; 0203CD30 0b30a0e1
	bl       Sub_020447D0             ; 0203CD34 a51e00eb
	cmp      r0, #0                   ; 0203CD38 000050e3
	bne      .loc_0203CD70            ; 0203CD3C 0b00001a
	mov      r5, #1                   ; 0203CD40 0150a0e3
	; string "Unexepected data was received from the server."
	ldr      r2, [pc, #0x438]         ; 0203CD44 38249fe5
	mov      r0, sl                   ; 0203CD48 0a00a0e1
	mov      r1, r5                   ; 0203CD4C 0510a0e1
	bl       Sub_02044AC8             ; 0203CD50 5c1f00eb
	mov      r0, sl                   ; 0203CD54 0a00a0e1
	mov      r1, r4                   ; 0203CD58 0410a0e1
	mov      r2, r5                   ; 0203CD5C 0520a0e1
	bl       Sub_0203B9A8             ; 0203CD60 10fbffeb
	add      sp, sp, #0x2ac           ; 0203CD64 abdf8de2
	mov      r0, r4                   ; 0203CD68 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CD6C f08fbde8
.loc_0203CD70:
	mov      r0, r5                   ; 0203CD70 0500a0e1
	bl       Sub_020201C0             ; 0203CD74 118dffeb
	str      r0, [r7, #0x1a0]         ; 0203CD78 a00187e5
	mov      r0, sl                   ; 0203CD7C 0a00a0e1
	mov      r1, r6                   ; 0203CD80 0610a0e1
	bl       GamespySub_0203C444      ; 0203CD84 aefdffeb
	cmp      r0, #0                   ; 0203CD88 000050e3
	addne    sp, sp, #0x2ac           ; 0203CD8C abdf8d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CD90 f08fbd18
	b        .loc_0203CC74            ; 0203CD94 b6ffffea
.loc_0203CD98:
	; string "\lc\2"
	ldr      r1, [pc, #0x3ec]         ; 0203CD98 ec139fe5
	mov      r0, r8                   ; 0203CD9C 0800a0e1
	mov      r2, #5                   ; 0203CDA0 0520a0e3
	bl       Strlen_0201EC70          ; 0203CDA4 b187ffeb
	cmp      r0, #0                   ; 0203CDA8 000050e3
	beq      .loc_0203CDE0            ; 0203CDAC 0b00000a
	mov      r5, fp                   ; 0203CDB0 0b50a0e1
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0x3b8]         ; 0203CDB4 b8239fe5
	mov      r0, sl                   ; 0203CDB8 0a00a0e1
	mov      r1, r5                   ; 0203CDBC 0510a0e1
	bl       Sub_02044AC8             ; 0203CDC0 401f00eb
	mov      r0, sl                   ; 0203CDC4 0a00a0e1
	mov      r1, r4                   ; 0203CDC8 0410a0e1
	mov      r2, r5                   ; 0203CDCC 0520a0e1
	bl       Sub_0203B9A8             ; 0203CDD0 f4faffeb
	add      sp, sp, #0x2ac           ; 0203CDD4 abdf8de2
	mov      r0, r4                   ; 0203CDD8 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CDDC f08fbde8
.loc_0203CDE0:
	add      r4, sp, #0xab            ; 0203CDE0 ab408de2
	mov      fp, #0x200               ; 0203CDE4 02bca0e3
	; string "\sesskey\"
	ldr      r1, [pc, #0x3a0]         ; 0203CDE8 a0139fe5
	mov      r0, r8                   ; 0203CDEC 0800a0e1
	mov      r2, r4                   ; 0203CDF0 0420a0e1
	mov      r3, fp                   ; 0203CDF4 0b30a0e1
	bl       Sub_020447D0             ; 0203CDF8 741e00eb
	cmp      r0, #0                   ; 0203CDFC 000050e3
	bne      .loc_0203CE38            ; 0203CE00 0c00001a
	mov      r5, #1                   ; 0203CE04 0150a0e3
	; string "Unexepected data was received from the server."
	ldr      r2, [pc, #0x374]         ; 0203CE08 74239fe5
	mov      r0, sl                   ; 0203CE0C 0a00a0e1
	mov      r1, r5                   ; 0203CE10 0510a0e1
	bl       Sub_02044AC8             ; 0203CE14 2b1f00eb
	mov      r4, #3                   ; 0203CE18 0340a0e3
	mov      r0, sl                   ; 0203CE1C 0a00a0e1
	mov      r1, r4                   ; 0203CE20 0410a0e1
	mov      r2, r5                   ; 0203CE24 0520a0e1
	bl       Sub_0203B9A8             ; 0203CE28 defaffeb
	add      sp, sp, #0x2ac           ; 0203CE2C abdf8de2
	mov      r0, r4                   ; 0203CE30 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CE34 f08fbde8
.loc_0203CE38:
	mov      r0, r4                   ; 0203CE38 0400a0e1
	bl       Sub_020201C0             ; 0203CE3C df8cffeb
	str      r0, [r7, #0x198]         ; 0203CE40 980187e5
	; string "\userid\"
	ldr      r1, [pc, #0x334]         ; 0203CE44 34139fe5
	mov      r0, r8                   ; 0203CE48 0800a0e1
	mov      r2, r4                   ; 0203CE4C 0420a0e1
	mov      r3, fp                   ; 0203CE50 0b30a0e1
	bl       Sub_020447D0             ; 0203CE54 5d1e00eb
	cmp      r0, #0                   ; 0203CE58 000050e3
	bne      .loc_0203CE94            ; 0203CE5C 0c00001a
	mov      r5, #1                   ; 0203CE60 0150a0e3
	; string "Unexepected data was received from the server."
	ldr      r2, [pc, #0x318]         ; 0203CE64 18239fe5
	mov      r0, sl                   ; 0203CE68 0a00a0e1
	mov      r1, r5                   ; 0203CE6C 0510a0e1
	bl       Sub_02044AC8             ; 0203CE70 141f00eb
	mov      r4, #3                   ; 0203CE74 0340a0e3
	mov      r0, sl                   ; 0203CE78 0a00a0e1
	mov      r1, r4                   ; 0203CE7C 0410a0e1
	mov      r2, r5                   ; 0203CE80 0520a0e1
	bl       Sub_0203B9A8             ; 0203CE84 c7faffeb
	add      sp, sp, #0x2ac           ; 0203CE88 abdf8de2
	mov      r0, r4                   ; 0203CE8C 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CE90 f08fbde8
.loc_0203CE94:
	mov      r0, r4                   ; 0203CE94 0400a0e1
	bl       Sub_020201C0             ; 0203CE98 c88cffeb
	str      r0, [r7, #0x19c]         ; 0203CE9C 9c0187e5
	; string "\profileid\"
	ldr      r1, [pc, #0x2e0]         ; 0203CEA0 e0129fe5
	mov      r0, r8                   ; 0203CEA4 0800a0e1
	mov      r3, fp                   ; 0203CEA8 0b30a0e1
	mov      r2, r4                   ; 0203CEAC 0420a0e1
	bl       Sub_020447D0             ; 0203CEB0 461e00eb
	cmp      r0, #0                   ; 0203CEB4 000050e3
	bne      .loc_0203CEF0            ; 0203CEB8 0c00001a
	mov      r5, #1                   ; 0203CEBC 0150a0e3
	; string "Unexepected data was received from the server."
	ldr      r2, [pc, #0x2bc]         ; 0203CEC0 bc229fe5
	mov      r0, sl                   ; 0203CEC4 0a00a0e1
	mov      r1, r5                   ; 0203CEC8 0510a0e1
	bl       Sub_02044AC8             ; 0203CECC fd1e00eb
	mov      r4, #3                   ; 0203CED0 0340a0e3
	mov      r0, sl                   ; 0203CED4 0a00a0e1
	mov      r1, r4                   ; 0203CED8 0410a0e1
	mov      r2, r5                   ; 0203CEDC 0520a0e1
	bl       Sub_0203B9A8             ; 0203CEE0 b0faffeb
	add      sp, sp, #0x2ac           ; 0203CEE4 abdf8de2
	mov      r0, r4                   ; 0203CEE8 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203CEEC f08fbde8
.loc_0203CEF0:
	mov      r0, r4                   ; 0203CEF0 0400a0e1
	bl       Sub_020201C0             ; 0203CEF4 b18cffeb
	str      r0, [r7, #0x1a0]         ; 0203CEF8 a00187e5
	; string "\uniquenick\"
	ldr      r1, [pc, #0x290]         ; 0203CEFC 90129fe5
	add      r2, sp, #0x23            ; 0203CF00 23208de2
	mov      r0, r8                   ; 0203CF04 0800a0e1
	mov      r3, #0x15                ; 0203CF08 1530a0e3
	bl       Sub_020447D0             ; 0203CF0C 2f1e00eb
	cmp      r0, #0                   ; 0203CF10 000050e3
	; string "\lt\"
	ldr      r1, [pc, #0x27c]         ; 0203CF14 7c129fe5
	mov      r0, r8                   ; 0203CF18 0800a0e1
	add      r2, r7, #0x610           ; 0203CF1C 612e87e2
	mov      r3, #0x19                ; 0203CF20 1930a0e3
	strbeq   r5, [sp, #0x23]          ; 0203CF24 2350cd05
	bl       Sub_020447D0             ; 0203CF28 281e00eb
	cmp      r0, #0                   ; 0203CF2C 000050e3
	moveq    r0, #0                   ; 0203CF30 0000a003
	strbeq   r0, [r7, #0x610]         ; 0203CF34 1006c705
	ldr      r2, [r7, #0x1a4]         ; 0203CF38 a42197e5
	cmp      r2, #0                   ; 0203CF3C 000052e3
	; ptr 0x0214D180
	ldreq    r0, [pc, #0x254]         ; 0203CF40 54029f05
	ldrbeq   r0, [r0]                 ; 0203CF44 0000d005
	strbeq   r0, [sp, #0x18]          ; 0203CF48 1800cd05
	beq      .loc_0203CF5C            ; 0203CF4C 0200000a
	; ptr 0x0214D17C
	ldr      r1, [pc, #0x248]         ; 0203CF50 48129fe5
	add      r0, sp, #0x18            ; 0203CF54 18008de2
	bl       Sub_02004F4C             ; 0203CF58 fb1fffeb
.loc_0203CF5C:
	ldrsb    r0, [r6, #0xc2]          ; 0203CF5C d20cd6e1
	cmp      r0, #0                   ; 0203CF60 000050e3
	addne    r4, r6, #0xc2            ; 0203CF64 c2408612
	bne      .loc_0203CFB0            ; 0203CF68 1000001a
	add      r0, r7, #0x100           ; 0203CF6C 010c87e2
	ldrsb    r0, [r0, #0x2f]          ; 0203CF70 df02d0e1
	add      r4, sp, #0x59            ; 0203CF74 59408de2
	add      r2, sp, #0x18            ; 0203CF78 18208de2
	cmp      r0, #0                   ; 0203CF7C 000050e3
	beq      .loc_0203CF98            ; 0203CF80 0400000a
	add      r3, r7, #0x2f            ; 0203CF84 2f3087e2
	; string "%s%s"
	ldr      r1, [pc, #0x214]         ; 0203CF88 14129fe5
	mov      r0, r4                   ; 0203CF8C 0400a0e1
	add      r3, r3, #0x100           ; 0203CF90 013c83e2
	b        .loc_0203CFAC            ; 0203CF94 040000ea
.loc_0203CF98:
	add      r5, r7, #0x144           ; 0203CF98 515f87e2
	; string "%s%s(at)%s"
	ldr      r1, [pc, #0x204]         ; 0203CF9C 04129fe5
	mov      r0, r4                   ; 0203CFA0 0400a0e1
	add      r3, r7, #0x110           ; 0203CFA4 113e87e2
	str      r5, [sp]                 ; 0203CFA8 00508de5
.loc_0203CFAC:
	bl       Sub_02004F4C             ; 0203CFAC e61fffeb
.loc_0203CFB0:
	stm      sp, {r4, r6}             ; 0203CFB0 50008de8
	add      r5, sp, #0xab            ; 0203CFB4 ab508de2
	add      r2, r6, #0x80            ; 0203CFB8 802086e2
	str      r2, [sp, #8]             ; 0203CFBC 08208de5
	add      r2, r6, #0xa1            ; 0203CFC0 a12086e2
	; string "%s%s%s%s%s%s"
	ldr      r1, [pc, #0x1e0]         ; 0203CFC4 e0119fe5
	; string "                                                "
	ldr      r3, [pc, #0x1e0]         ; 0203CFC8 e0319fe5
	mov      r0, r5                   ; 0203CFCC 0500a0e1
	str      r2, [sp, #0xc]           ; 0203CFD0 0c208de5
	mov      r4, #3                   ; 0203CFD4 0340a0e3
	bl       Sub_02004F4C             ; 0203CFD8 db1fffeb
	mov      r0, r5                   ; 0203CFDC 0500a0e1
	bl       Strlen                   ; 0203CFE0 8486ffeb
	add      r6, sp, #0x38            ; 0203CFE4 38608de2
	mov      r1, r0                   ; 0203CFE8 0010a0e1
	mov      r0, r5                   ; 0203CFEC 0500a0e1
	mov      r2, r6                   ; 0203CFF0 0620a0e1
	bl       GamespySub_02035298      ; 0203CFF4 a7e0ffeb
	; string "\proof\"
	ldr      r1, [pc, #0x1b4]         ; 0203CFF8 b4119fe5
	mov      r0, r8                   ; 0203CFFC 0800a0e1
	mov      r2, r5                   ; 0203D000 0520a0e1
	mov      r3, #0x200               ; 0203D004 023ca0e3
	bl       Sub_020447D0             ; 0203D008 f01d00eb
	cmp      r0, #0                   ; 0203D00C 000050e3
	bne      .loc_0203D044            ; 0203D010 0b00001a
	mov      r5, #1                   ; 0203D014 0150a0e3
	; string "Unexepected data was received from the server."
	ldr      r2, [pc, #0x164]         ; 0203D018 64219fe5
	mov      r0, sl                   ; 0203D01C 0a00a0e1
	mov      r1, r5                   ; 0203D020 0510a0e1
	bl       Sub_02044AC8             ; 0203D024 a71e00eb
	mov      r0, sl                   ; 0203D028 0a00a0e1
	mov      r1, r4                   ; 0203D02C 0410a0e1
	mov      r2, r5                   ; 0203D030 0520a0e1
	bl       Sub_0203B9A8             ; 0203D034 5bfaffeb
	add      sp, sp, #0x2ac           ; 0203D038 abdf8de2
	mov      r0, r4                   ; 0203D03C 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203D040 f08fbde8
.loc_0203D044:
	mov      r0, r6                   ; 0203D044 0600a0e1
	mov      r1, r5                   ; 0203D048 0510a0e1
	mov      r2, #0x20                ; 0203D04C 2020a0e3
	bl       Strlen_0201C66C          ; 0203D050 857dffeb
	cmp      r0, #0                   ; 0203D054 000050e3
	beq      .loc_0203D088            ; 0203D058 0a00000a
	; string "Could not authenticate server."
	ldr      r2, [pc, #0x154]         ; 0203D05C 54219fe5
	mov      r0, sl                   ; 0203D060 0a00a0e1
	mov      r1, #0x108               ; 0203D064 421fa0e3
	bl       Sub_02044AC8             ; 0203D068 961e00eb
	mov      r0, sl                   ; 0203D06C 0a00a0e1
	mov      r1, r4                   ; 0203D070 0410a0e1
	mov      r2, #1                   ; 0203D074 0120a0e3
	bl       Sub_0203B9A8             ; 0203D078 4afaffeb
	add      sp, sp, #0x2ac           ; 0203D07C abdf8de2
	mov      r0, r4                   ; 0203D080 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203D084 f08fbde8
.loc_0203D088:
	ldr      r0, [r7, #0x100]         ; 0203D088 000197e5
	cmp      r0, #0                   ; 0203D08C 000050e3
	beq      .loc_0203D0B0            ; 0203D090 0600000a
	ldr      r1, [r7, #0x1a0]         ; 0203D094 a01197e5
	mov      r0, sl                   ; 0203D098 0a00a0e1
	bl       GamespySub_02041800      ; 0203D09C d71100eb
	ldr      r1, [r7, #0x1a0]         ; 0203D0A0 a01197e5
	str      r1, [r0]                 ; 0203D0A4 001080e5
	ldr      r1, [r7, #0x19c]         ; 0203D0A8 9c1197e5
	str      r1, [r0, #4]             ; 0203D0AC 041080e5
.loc_0203D0B0:
	str      r4, [r7, #0x1f4]         ; 0203D0B0 f44187e5
	ldr      r1, [sb, #0xc]           ; 0203D0B4 0c1099e5
	ldr      r0, [sb, #0x10]          ; 0203D0B8 100099e5
	str      r1, [sp, #0x10]          ; 0203D0BC 10108de5
	str      r0, [sp, #0x14]          ; 0203D0C0 14008de5
	cmp      r1, #0                   ; 0203D0C4 000051e3
	add      r4, sp, #0x10            ; 0203D0C8 10408de2
	beq      .loc_0203D14C            ; 0203D0CC 1e00000a
	mov      r8, #0x20                ; 0203D0D0 2080a0e3
	mov      r0, r8                   ; 0203D0D4 0800a0e1
	bl       Sub_02035FB4             ; 0203D0D8 b5e3ffeb
	movs     r6, r0                   ; 0203D0DC 0060b0e1
	bne      .loc_0203D0FC            ; 0203D0E0 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0xd0]          ; 0203D0E4 d0109fe5
	mov      r0, sl                   ; 0203D0E8 0a00a0e1
	bl       Sub_02044AEC             ; 0203D0EC 7e1e00eb
	add      sp, sp, #0x2ac           ; 0203D0F0 abdf8de2
	mov      r0, #1                   ; 0203D0F4 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203D0F8 f08fbde8
.loc_0203D0FC:
	mov      r5, #0                   ; 0203D0FC 0050a0e3
	mov      r1, r5                   ; 0203D100 0510a0e1
	mov      r2, r8                   ; 0203D104 0820a0e1
	bl       Sub_0201C62C             ; 0203D108 477dffeb
	ldr      r0, [r7, #0x1a0]         ; 0203D10C a00197e5
	add      r1, sp, #0x23            ; 0203D110 23108de2
	str      r0, [r6, #4]             ; 0203D114 040086e5
	str      r5, [r6]                 ; 0203D118 005086e5
	add      r0, r6, #8               ; 0203D11C 080086e2
	mov      r2, #0x15                ; 0203D120 1520a0e3
	bl       Sub_020446D4             ; 0203D124 6a1d00eb
	str      sb, [sp]                 ; 0203D128 00908de5
	mov      r0, sl                   ; 0203D12C 0a00a0e1
	mov      r3, r6                   ; 0203D130 0630a0e1
	str      r5, [sp, #4]             ; 0203D134 04508de5
	ldm      r4, {r1, r2}             ; 0203D138 060094e8
	bl       Sub_0203BA2C             ; 0203D13C 3afaffeb
	cmp      r0, #0                   ; 0203D140 000050e3
	addne    sp, sp, #0x2ac           ; 0203D144 abdf8d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203D148 f08fbd18
.loc_0203D14C:
	mov      r0, sl                   ; 0203D14C 0a00a0e1
	mov      r1, sb                   ; 0203D150 0910a0e1
	bl       Sub_0203FD6C             ; 0203D154 040b00eb
.loc_0203D158:
	mov      r0, #0                   ; 0203D158 0000a0e3
	add      sp, sp, #0x2ac           ; 0203D15C abdf8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203D160 f08fbde8
	.word    0x00000106          ; 0203D164
	.word    0x00000201          ; 0203D168
	; ptr to string "\pid\"
	.word    0x0214D2E0          ; 0203D16C
	; ptr to string "\lc\1"
	.word    0x0214D2E8          ; 0203D170
	; ptr to string "Unexpected data was received from the server."
	.word    0x0214D2F0          ; 0203D174
	; ptr to string "\challenge\"
	.word    0x0214D1E0          ; 0203D178
	; ptr to string "\nur\"
	.word    0x0214D320          ; 0203D17C
	; ptr to string "\userid\"
	.word    0x0214D214          ; 0203D180
	; ptr to string "Unexepected data was received from the server."
	.word    0x0214D328          ; 0203D184
	; ptr to string "\profileid\"
	.word    0x0214D220          ; 0203D188
	; ptr to string "\lc\2"
	.word    0x0214D358          ; 0203D18C
	; ptr to string "\sesskey\"
	.word    0x0214D360          ; 0203D190
	; ptr to string "\uniquenick\"
	.word    0x0214D1F8          ; 0203D194
	; ptr to string "\lt\"
	.word    0x0214D36C          ; 0203D198
	.word    0x0214D180          ; 0203D19C
	.word    0x0214D17C          ; 0203D1A0
	; ptr to string "%s%s"
	.word    0x0214D184          ; 0203D1A4
	; ptr to string "%s%s(at)%s"
	.word    0x0214D18C          ; 0203D1A8
	; ptr to string "%s%s%s%s%s%s"
	.word    0x0214D194          ; 0203D1AC
	; ptr to string "                                                "
	.word    0x0214D1A4          ; 0203D1B0
	; ptr to string "\proof\"
	.word    0x0214D374          ; 0203D1B4
	; ptr to string "Could not authenticate server."
	.word    0x0214D37C          ; 0203D1B8
	; ptr to string "Out of memory."
	.word    0x0214D16C          ; 0203D1BC


Sub_0203D1C0::
; References strings: "The server has refused the connection."
; arm at 0x0203D1C0, 0x78 bytes
; calls: Sub_02044840, Sub_02044AC8, Sub_0203B9A8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0203D1C0 38402de9
	mov      r5, r0                   ; 0203D1C4 0050a0e1
	ldr      r4, [r5]                 ; 0203D1C8 004095e5
	add      r2, sp, #0               ; 0203D1CC 00208de2
	ldr      r1, [r4, #0x1f0]         ; 0203D1D0 f01194e5
	bl       Sub_02044840             ; 0203D1D4 991d00eb
	cmp      r0, #0                   ; 0203D1D8 000050e3
	popne    {r3, r4, r5, pc}         ; 0203D1DC 3880bd18
	ldr      r0, [sp]                 ; 0203D1E0 00009de5
	cmp      r0, #4                   ; 0203D1E4 040050e3
	bne      .loc_0203D218            ; 0203D1E8 0a00001a
	ldr      r1, [pc, #0x3c]          ; 0203D1EC 3c109fe5
	; string "The server has refused the connection."
	ldr      r2, [pc, #0x3c]          ; 0203D1F0 3c209fe5
	mov      r0, r5                   ; 0203D1F4 0500a0e1
	bl       Sub_02044AC8             ; 0203D1F8 321e00eb
	mov      r4, #4                   ; 0203D1FC 0440a0e3
	mov      r0, r5                   ; 0203D200 0500a0e1
	mov      r1, r4                   ; 0203D204 0410a0e1
	mov      r2, #1                   ; 0203D208 0120a0e3
	bl       Sub_0203B9A8             ; 0203D20C e5f9ffeb
	mov      r0, r4                   ; 0203D210 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0203D214 3880bde8
.loc_0203D218:
	cmp      r0, #0                   ; 0203D218 000050e3
	moveq    r0, #0                   ; 0203D21C 0000a003
	movne    r0, #2                   ; 0203D220 0200a013
	strne    r0, [r4, #0x1f4]         ; 0203D224 f4018415
	movne    r0, #0                   ; 0203D228 0000a013
	pop      {r3, r4, r5, pc}         ; 0203D22C 3880bde8
	.word    0x00000107          ; 0203D230
	; ptr to string "The server has refused the connection."
	.word    0x0214D39C          ; 0203D234


Sub_0203D238::
; General logic (not yet identified)
; arm at 0x0203D238, 0x148 bytes
; calls: Sub_02035FE4, Sub_02033BA8, Sub_02041A40
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0203D238 f8402de9
	mov      r6, r1                   ; 0203D23C 0160a0e1
	ldr      r1, [r6, #8]             ; 0203D240 081096e5
	mov      r7, r0                   ; 0203D244 0070a0e1
	cmp      r1, #0                   ; 0203D248 000051e3
	ldr      r5, [r7]                 ; 0203D24C 005097e5
	mov      r4, #0                   ; 0203D250 0040a0e3
	beq      .loc_0203D294            ; 0203D254 0e00000a
	ldr      r0, [r5, #0x104]         ; 0203D258 040195e5
	cmp      r0, #0                   ; 0203D25C 000050e3
	bne      .loc_0203D294            ; 0203D260 0b00001a
	ldr      r0, [r1, #8]             ; 0203D264 080091e5
	bl       Sub_02035FE4             ; 0203D268 5de3ffeb
	ldr      r0, [r6, #8]             ; 0203D26C 080096e5
	str      r4, [r0, #8]             ; 0203D270 084080e5
	ldr      r0, [r6, #8]             ; 0203D274 080096e5
	ldr      r0, [r0, #0xc]           ; 0203D278 0c0090e5
	bl       Sub_02035FE4             ; 0203D27C 58e3ffeb
	ldr      r0, [r6, #8]             ; 0203D280 080096e5
	str      r4, [r0, #0xc]           ; 0203D284 0c4080e5
	ldr      r0, [r6, #8]             ; 0203D288 080096e5
	bl       Sub_02035FE4             ; 0203D28C 54e3ffeb
	str      r4, [r6, #8]             ; 0203D290 084086e5
.loc_0203D294:
	ldr      r1, [r6, #0xc]           ; 0203D294 0c1096e5
	cmp      r1, #0                   ; 0203D298 000051e3
	beq      .loc_0203D320            ; 0203D29C 1f00000a
	ldr      r0, [r5, #0x104]         ; 0203D2A0 040195e5
	cmp      r0, #0                   ; 0203D2A4 000050e3
	bne      .loc_0203D320            ; 0203D2A8 1c00001a
	ldr      r0, [r1, #8]             ; 0203D2AC 080091e5
	bl       Sub_02035FE4             ; 0203D2B0 4be3ffeb
	ldr      r0, [r6, #0xc]           ; 0203D2B4 0c0096e5
	str      r4, [r0, #8]             ; 0203D2B8 084080e5
	ldr      r0, [r6, #0xc]           ; 0203D2BC 0c0096e5
	ldr      r0, [r0, #0xc]           ; 0203D2C0 0c0090e5
	bl       Sub_02035FE4             ; 0203D2C4 46e3ffeb
	ldr      r0, [r6, #0xc]           ; 0203D2C8 0c0096e5
	str      r4, [r0, #0xc]           ; 0203D2CC 0c4080e5
	ldr      r0, [r6, #0xc]           ; 0203D2D0 0c0096e5
	ldr      r0, [r0, #0x10]          ; 0203D2D4 100090e5
	bl       Sub_02035FE4             ; 0203D2D8 41e3ffeb
	ldr      r0, [r6, #0xc]           ; 0203D2DC 0c0096e5
	str      r4, [r0, #0x10]          ; 0203D2E0 104080e5
	ldr      r0, [r6, #0xc]           ; 0203D2E4 0c0096e5
	ldr      r0, [r0, #0x14]          ; 0203D2E8 140090e5
	bl       Sub_02035FE4             ; 0203D2EC 3ce3ffeb
	ldr      r0, [r6, #0xc]           ; 0203D2F0 0c0096e5
	str      r4, [r0, #0x14]          ; 0203D2F4 144080e5
	ldr      r0, [r6, #0xc]           ; 0203D2F8 0c0096e5
	ldr      r0, [r0, #0x38]          ; 0203D2FC 380090e5
	cmp      r0, #0                   ; 0203D300 000050e3
	beq      .loc_0203D314            ; 0203D304 0200000a
	bl       Sub_02033BA8             ; 0203D308 26daffeb
	ldr      r0, [r6, #0xc]           ; 0203D30C 0c0096e5
	str      r4, [r0, #0x38]          ; 0203D310 384080e5
.loc_0203D314:
	ldr      r0, [r6, #0xc]           ; 0203D314 0c0096e5
	bl       Sub_02035FE4             ; 0203D318 31e3ffeb
	str      r4, [r6, #0xc]           ; 0203D31C 0c4086e5
.loc_0203D320:
	ldr      r0, [r6, #0x14]          ; 0203D320 140096e5
	bl       Sub_02035FE4             ; 0203D324 2ee3ffeb
	ldr      r0, [r6, #0x1c]          ; 0203D328 1c0096e5
	str      r4, [r6, #0x14]          ; 0203D32C 144086e5
	bl       Sub_02035FE4             ; 0203D330 2be3ffeb
	ldr      r0, [r6, #0x10]          ; 0203D334 100096e5
	str      r4, [r6, #0x1c]          ; 0203D338 1c4086e5
	str      r4, [r6, #0x18]          ; 0203D33C 184086e5
	cmp      r0, #0                   ; 0203D340 000050e3
	beq      .loc_0203D364            ; 0203D344 0600000a
	ldr      r0, [r5, #0x104]         ; 0203D348 040195e5
	cmp      r0, #1                   ; 0203D34C 010050e3
	ldreq    r0, [r6, #8]             ; 0203D350 08009605
	cmpeq    r0, #0                   ; 0203D354 00005003
	ldreq    r0, [r6, #0xc]           ; 0203D358 0c009605
	cmpeq    r0, #0                   ; 0203D35C 00005003
	bne      .loc_0203D378            ; 0203D360 0400001a
.loc_0203D364:
	mov      r0, r7                   ; 0203D364 0700a0e1
	mov      r1, r6                   ; 0203D368 0610a0e1
	bl       Sub_02041A40             ; 0203D36C b31100eb
	mov      r0, #0                   ; 0203D370 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0203D374 f880bde8
.loc_0203D378:
	mov      r0, #1                   ; 0203D378 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0203D37C f880bde8


Gamespy_0203D380::
; References strings: "\logout\\sesskey\" | "\final\"
; Contains a loop
; arm at 0x0203D380, 0x1B4 bytes
; calls: TextDrawCstr, Sub_0203B0CC, Format_0203B5BC, Sub_0203532C, Sub_02035318, WifiNet_02036DD0, UdpEngine_020376D4, UdpEngine_020377B8 ...
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0203D380 f0402de9
	sub      sp, sp, #0xc             ; 0203D384 0cd04de2
	mov      r5, r0                   ; 0203D388 0050a0e1
	ldr      r4, [r5]                 ; 0203D38C 004095e5
	mov      r6, #0                   ; 0203D390 0060a0e3
	ldr      r2, [r4, #0x1f4]         ; 0203D394 f42194e5
	cmp      r2, #4                   ; 0203D398 040052e3
	addeq    sp, sp, #0xc             ; 0203D39C 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 0203D3A0 f080bd08
	cmp      r2, #0                   ; 0203D3A4 000052e3
	beq      .loc_0203D448            ; 0203D3A8 2600000a
	cmp      r1, #0                   ; 0203D3AC 000051e3
	beq      .loc_0203D3E8            ; 0203D3B0 0c00000a
	cmp      r2, #3                   ; 0203D3B4 030052e3
	bne      .loc_0203D3E8            ; 0203D3B8 0a00001a
	; string "\logout\\sesskey\"
	ldr      r2, [pc, #0x160]         ; 0203D3BC 60219fe5
	add      r1, r4, #0x210           ; 0203D3C0 211e84e2
	bl       TextDrawCstr             ; 0203D3C4 34f7ffeb
	ldr      r2, [r4, #0x198]         ; 0203D3C8 982194e5
	mov      r0, r5                   ; 0203D3CC 0500a0e1
	add      r1, r4, #0x210           ; 0203D3D0 211e84e2
	bl       Sub_0203B0CC             ; 0203D3D4 3cf7ffeb
	; string "\final\"
	ldr      r2, [pc, #0x148]         ; 0203D3D8 48219fe5
	mov      r0, r5                   ; 0203D3DC 0500a0e1
	add      r1, r4, #0x210           ; 0203D3E0 211e84e2
	bl       TextDrawCstr             ; 0203D3E4 2cf7ffeb
.loc_0203D3E8:
	mov      r7, #1                   ; 0203D3E8 0170a0e3
	; ptr 0x0214D3D8
	ldr      r0, [pc, #0x138]         ; 0203D3EC 38019fe5
	str      r7, [sp]                 ; 0203D3F0 00708de5
	str      r0, [sp, #4]             ; 0203D3F4 04008de5
	ldr      r1, [r4, #0x1f0]         ; 0203D3F8 f01194e5
	add      r3, sp, #8               ; 0203D3FC 08308de2
	mov      r0, r5                   ; 0203D400 0500a0e1
	add      r2, r4, #0x210           ; 0203D404 212e84e2
	bl       Format_0203B5BC          ; 0203D408 6bf8ffeb
	ldr      r0, [r4, #0x1f0]         ; 0203D40C f00194e5
	sub      r1, r7, #2               ; 0203D410 021047e2
	cmp      r0, r1                   ; 0203D414 010050e1
	beq      .loc_0203D438            ; 0203D418 0600000a
	mov      r7, #2                   ; 0203D41C 0270a0e3
	mov      r1, r7                   ; 0203D420 0710a0e1
	bl       Sub_0203532C             ; 0203D424 c0dfffeb
	ldr      r0, [r4, #0x1f0]         ; 0203D428 f00194e5
	bl       Sub_02035318             ; 0203D42C b9dfffeb
	sub      r0, r7, #3               ; 0203D430 030047e2
	str      r0, [r4, #0x1f0]         ; 0203D434 f00184e5
.loc_0203D438:
	mov      r0, #4                   ; 0203D438 0400a0e3
	str      r0, [r4, #0x1f4]         ; 0203D43C f40184e5
	str      r6, [r4, #0x19c]         ; 0203D440 9c6184e5
	str      r6, [r4, #0x1a0]         ; 0203D444 a06184e5
.loc_0203D448:
	bl       WifiNet_02036DD0         ; 0203D448 60e6ffeb
	cmp      r0, #0                   ; 0203D44C 000050e3
	beq      .loc_0203D478            ; 0203D450 0800000a
	add      r0, r4, #0x220           ; 0203D454 220e84e2
	bl       UdpEngine_020376D4       ; 0203D458 9de8ffeb
	bl       UdpEngine_020377B8       ; 0203D45C d5e8ffeb
	cmp      r0, #0                   ; 0203D460 000050e3
	beq      .loc_0203D478            ; 0203D464 0300000a
	bl       UdpEngine_02037804       ; 0203D468 e5e8ffeb
	cmp      r0, #0                   ; 0203D46C 000050e3
	beq      .loc_0203D478            ; 0203D470 0000000a
	bl       UdpEngine_020374B4       ; 0203D474 0ee8ffeb
.loc_0203D478:
	ldr      r0, [r4, #0x1f8]         ; 0203D478 f80194e5
	bl       Sub_02035FE4             ; 0203D47C d8e2ffeb
	str      r6, [r4, #0x1f8]         ; 0203D480 f86184e5
	ldr      r0, [r4, #0x208]         ; 0203D484 080294e5
	bl       Sub_02035FE4             ; 0203D488 d5e2ffeb
	str      r6, [r4, #0x208]         ; 0203D48C 086284e5
	ldr      r0, [r4, #0x210]         ; 0203D490 100294e5
	bl       Sub_02035FE4             ; 0203D494 d2e2ffeb
	str      r6, [r4, #0x210]         ; 0203D498 106284e5
	ldr      r0, [r4, #0x5e0]         ; 0203D49C e00594e5
	bl       Sub_02035FE4             ; 0203D4A0 cfe2ffeb
	str      r6, [r4, #0x5e0]         ; 0203D4A4 e06584e5
	ldr      r0, [r4, #0x5f0]         ; 0203D4A8 f00594e5
	bl       Sub_02035FE4             ; 0203D4AC cce2ffeb
	str      r6, [r4, #0x5f0]         ; 0203D4B0 f06584e5
	ldr      r1, [r4, #0x5c4]         ; 0203D4B4 c41594e5
	cmp      r1, #0                   ; 0203D4B8 000051e3
	beq      .loc_0203D4D4            ; 0203D4BC 0400000a
.loc_0203D4C0:
	mov      r0, r5                   ; 0203D4C0 0500a0e1
	bl       Sub_0203FD6C             ; 0203D4C4 280a00eb
	ldr      r1, [r4, #0x5c4]         ; 0203D4C8 c41594e5
	cmp      r1, #0                   ; 0203D4CC 000051e3
	bne      .loc_0203D4C0            ; 0203D4D0 faffff1a
.loc_0203D4D4:
	str      r6, [r4, #0x5c4]         ; 0203D4D4 c46584e5
	ldr      r7, [r4, #0x5d4]         ; 0203D4D8 d47594e5
	cmp      r7, #0                   ; 0203D4DC 000057e3
	beq      .loc_0203D4FC            ; 0203D4E0 0500000a
.loc_0203D4E4:
	mov      r1, r7                   ; 0203D4E4 0710a0e1
	ldr      r7, [r7, #0x4c]          ; 0203D4E8 4c7097e5
	mov      r0, r5                   ; 0203D4EC 0500a0e1
	bl       Sub_020409EC             ; 0203D4F0 3d0d00eb
	cmp      r7, #0                   ; 0203D4F4 000057e3
	bne      .loc_0203D4E4            ; 0203D4F8 f9ffff1a
.loc_0203D4FC:
	str      r6, [r4, #0x5d4]         ; 0203D4FC d46584e5
	; func pointer
	ldr      r4, [pc, #0x28]          ; 0203D500 28409fe5
.loc_0203D504:
	mov      r0, r5                   ; 0203D504 0500a0e1
	mov      r1, r4                   ; 0203D508 0410a0e1
	mov      r2, r6                   ; 0203D50C 0620a0e1
	bl       Sub_02041B18             ; 0203D510 801100eb
	cmp      r0, #0                   ; 0203D514 000050e3
	beq      .loc_0203D504            ; 0203D518 f9ffff0a
	add      sp, sp, #0xc             ; 0203D51C 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0203D520 f080bde8
	; ptr to string "\logout\\sesskey\"
	.word    0x0214D3C4          ; 0203D524
	; ptr to string "\final\"
	.word    0x0214D2A0          ; 0203D528
	.word    0x0214D3D8          ; 0203D52C
	; func pointer -> Sub_0203D238
	.word    0x0203D238          ; 0203D530


GamespySub_0203D534::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0203D534, 0x160 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0203D534 38402de9
	cmp      r0, #0                   ; 0203D538 000050e3
	cmpeq    r1, #0                   ; 0203D53C 00005103
	cmpeq    r2, #0                   ; 0203D540 00005203
	moveq    r0, #1                   ; 0203D544 0100a003
	popeq    {r3, r4, r5, pc}         ; 0203D548 3880bd08
	cmp      r0, #0                   ; 0203D54C 000050e3
	cmpge    r1, #0                   ; 0203D550 000051a3
	cmpge    r2, #0                   ; 0203D554 000052a3
	movlt    r0, #0                   ; 0203D558 0000a0b3
	poplt    {r3, r4, r5, pc}         ; 0203D55C 3880bdb8
	cmp      r1, #0xc                 ; 0203D560 0c0051e3
	addls    pc, pc, r1, lsl #2       ; 0203D564 01f18f90
	b        .loc_0203D63C            ; 0203D568 330000ea
.loc_0203D56C:
	b        .loc_0203D5A0            ; 0203D56C 0b0000ea
.loc_0203D570:
	b        .loc_0203D5B0            ; 0203D570 0e0000ea
.loc_0203D574:
	b        .loc_0203D5D0            ; 0203D574 150000ea
.loc_0203D578:
	b        .loc_0203D5B0            ; 0203D578 0c0000ea
.loc_0203D57C:
	b        .loc_0203D5C0            ; 0203D57C 0f0000ea
.loc_0203D580:
	b        .loc_0203D5B0            ; 0203D580 0a0000ea
.loc_0203D584:
	b        .loc_0203D5C0            ; 0203D584 0d0000ea
.loc_0203D588:
	b        .loc_0203D5B0            ; 0203D588 080000ea
.loc_0203D58C:
	b        .loc_0203D5B0            ; 0203D58C 070000ea
.loc_0203D590:
	b        .loc_0203D5C0            ; 0203D590 0a0000ea
.loc_0203D594:
	b        .loc_0203D5B0            ; 0203D594 050000ea
.loc_0203D598:
	b        .loc_0203D5C0            ; 0203D598 080000ea
.loc_0203D59C:
	b        .loc_0203D5B0            ; 0203D59C 030000ea
.loc_0203D5A0:
	cmp      r0, #0                   ; 0203D5A0 000050e3
	beq      .loc_0203D644            ; 0203D5A4 2600000a
	mov      r0, #0                   ; 0203D5A8 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0203D5AC 3880bde8
.loc_0203D5B0:
	cmp      r0, #0x1f                ; 0203D5B0 1f0050e3
	ble      .loc_0203D644            ; 0203D5B4 220000da
	mov      r0, #0                   ; 0203D5B8 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0203D5BC 3880bde8
.loc_0203D5C0:
	cmp      r0, #0x1e                ; 0203D5C0 1e0050e3
	ble      .loc_0203D644            ; 0203D5C4 1e0000da
	mov      r0, #0                   ; 0203D5C8 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0203D5CC 3880bde8
.loc_0203D5D0:
	lsr      r4, r2, #0x1f            ; 0203D5D0 a24fa0e1
	rsb      r3, r4, r2, lsl #30      ; 0203D5D4 023f64e0
	adds     r3, r4, r3, ror #30      ; 0203D5D8 633f94e0
	bne      .loc_0203D5FC            ; 0203D5DC 0600001a
	ldr      ip, [pc, #0xa4]          ; 0203D5E0 a4c09fe5
	mov      lr, #0x64                ; 0203D5E4 64e0a0e3
	smull    r3, r5, ip, r2           ; 0203D5E8 9c32c5e0
	add      r5, r4, r5, asr #5       ; 0203D5EC c55284e0
	smull    r3, ip, lr, r5           ; 0203D5F0 9e35cce0
	subs     r5, r2, r3               ; 0203D5F4 035052e0
	bne      .loc_0203D61C            ; 0203D5F8 0700001a
.loc_0203D5FC:
	ldr      lr, [pc, #0x88]          ; 0203D5FC 88e09fe5
	lsr      r3, r2, #0x1f            ; 0203D600 a23fa0e1
	smull    ip, r4, lr, r2           ; 0203D604 9ec2c4e0
	add      r4, r3, r4, asr #7       ; 0203D608 c44383e0
	mov      lr, #0x190               ; 0203D60C 19eea0e3
	smull    r3, ip, lr, r4           ; 0203D610 9e34cce0
	subs     r4, r2, r3               ; 0203D614 034052e0
	bne      .loc_0203D62C            ; 0203D618 0300001a
.loc_0203D61C:
	cmp      r0, #0x1d                ; 0203D61C 1d0050e3
	ble      .loc_0203D644            ; 0203D620 070000da
	mov      r0, #0                   ; 0203D624 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0203D628 3880bde8
.loc_0203D62C:
	cmp      r0, #0x1c                ; 0203D62C 1c0050e3
	ble      .loc_0203D644            ; 0203D630 030000da
	mov      r0, #0                   ; 0203D634 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0203D638 3880bde8
.loc_0203D63C:
	mov      r0, #0                   ; 0203D63C 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0203D640 3880bde8
.loc_0203D644:
	ldr      ip, [pc, #0x44]          ; 0203D644 44c09fe5
	cmp      r2, ip                   ; 0203D648 0c0052e1
	movlt    r0, #0                   ; 0203D64C 0000a0b3
	poplt    {r3, r4, r5, pc}         ; 0203D650 3880bdb8
	add      r3, ip, #0xb3            ; 0203D654 b3308ce2
	cmp      r2, r3                   ; 0203D658 030052e1
	movgt    r0, #0                   ; 0203D65C 0000a0c3
	popgt    {r3, r4, r5, pc}         ; 0203D660 3880bdc8
	bne      .loc_0203D684            ; 0203D664 0600001a
	cmp      r1, #6                   ; 0203D668 060051e3
	movgt    r0, #0                   ; 0203D66C 0000a0c3
	popgt    {r3, r4, r5, pc}         ; 0203D670 3880bdc8
	bne      .loc_0203D684            ; 0203D674 0200001a
	cmp      r0, #6                   ; 0203D678 060050e3
	movgt    r0, #0                   ; 0203D67C 0000a0c3
	popgt    {r3, r4, r5, pc}         ; 0203D680 3880bdc8
.loc_0203D684:
	mov      r0, #1                   ; 0203D684 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0203D688 3880bde8
	.word    0x51EB851F          ; 0203D68C
	.word    0x0000076C          ; 0203D690


GamespySub_0203D694::
; References strings: "Invalid date."
; arm at 0x0203D694, 0x6C bytes
; calls: GamespySub_0203D534, Sub_02044AEC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0203D694 f8432de9
	asr      lr, r1, #0x18            ; 0203D698 41eca0e1
	asr      ip, r1, #0x10            ; 0203D69C 41c8a0e1
	lsl      r1, r1, #0x10            ; 0203D6A0 0118a0e1
	and      r5, ip, #0xff            ; 0203D6A4 ff500ce2
	lsr      r6, r1, #0x10            ; 0203D6A8 2168a0e1
	mov      r8, r2                   ; 0203D6AC 0280a0e1
	and      r4, lr, #0xff            ; 0203D6B0 ff400ee2
	mov      sb, r0                   ; 0203D6B4 0090a0e1
	mov      r0, r4                   ; 0203D6B8 0400a0e1
	mov      r1, r5                   ; 0203D6BC 0510a0e1
	mov      r2, r6                   ; 0203D6C0 0620a0e1
	mov      r7, r3                   ; 0203D6C4 0370a0e1
	bl       GamespySub_0203D534      ; 0203D6C8 99ffffeb
	cmp      r0, #0                   ; 0203D6CC 000050e3
	strne    r4, [r8]                 ; 0203D6D0 00408815
	ldrne    r0, [sp, #0x20]          ; 0203D6D4 20009d15
	strne    r5, [r7]                 ; 0203D6D8 00508715
	strne    r6, [r0]                 ; 0203D6DC 00608015
	movne    r0, #0                   ; 0203D6E0 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203D6E4 f883bd18
	; string "Invalid date."
	ldr      r1, [pc, #0xc]           ; 0203D6E8 0c109fe5
	mov      r0, sb                   ; 0203D6EC 0900a0e1
	bl       Sub_02044AEC             ; 0203D6F0 fd1c00eb
	mov      r0, #2                   ; 0203D6F4 0200a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203D6F8 f883bde8
	; ptr to string "Invalid date."
	.word    0x0214D3DC          ; 0203D6FC


Sub_0203D700::
; General logic (not yet identified)
; arm at 0x0203D700, 0x1DC bytes
; calls: Sub_020446D4
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0203D700 70402de9
	mov      r6, r0                   ; 0203D704 0060a0e1
	mov      r5, r1                   ; 0203D708 0150a0e1
	ldr      r1, [r6]                 ; 0203D70C 001096e5
	mov      r4, #0                   ; 0203D710 0040a0e3
	cmp      r1, #0                   ; 0203D714 000051e3
	strbeq   r4, [r5, #8]             ; 0203D718 0840c505
	beq      .loc_0203D72C            ; 0203D71C 0200000a
	add      r0, r5, #8               ; 0203D720 080085e2
	mov      r2, #0x1f                ; 0203D724 1f20a0e3
	bl       Sub_020446D4             ; 0203D728 e91b00eb
.loc_0203D72C:
	ldr      r1, [r6, #4]             ; 0203D72C 041096e5
	cmp      r1, #0                   ; 0203D730 000051e3
	strbeq   r4, [r5, #0x27]          ; 0203D734 2740c505
	beq      .loc_0203D748            ; 0203D738 0200000a
	add      r0, r5, #0x27            ; 0203D73C 270085e2
	mov      r2, #0x15                ; 0203D740 1520a0e3
	bl       Sub_020446D4             ; 0203D744 e21b00eb
.loc_0203D748:
	ldr      r1, [r6, #8]             ; 0203D748 081096e5
	cmp      r1, #0                   ; 0203D74C 000051e3
	strbeq   r4, [r5, #0x3c]          ; 0203D750 3c40c505
	beq      .loc_0203D764            ; 0203D754 0200000a
	add      r0, r5, #0x3c            ; 0203D758 3c0085e2
	mov      r2, #0x33                ; 0203D75C 3320a0e3
	bl       Sub_020446D4             ; 0203D760 db1b00eb
.loc_0203D764:
	ldr      r1, [r6, #0xc]           ; 0203D764 0c1096e5
	cmp      r1, #0                   ; 0203D768 000051e3
	strbeq   r4, [r5, #0x6f]          ; 0203D76C 6f40c505
	beq      .loc_0203D780            ; 0203D770 0200000a
	add      r0, r5, #0x6f            ; 0203D774 6f0085e2
	mov      r2, #0x1f                ; 0203D778 1f20a0e3
	bl       Sub_020446D4             ; 0203D77C d41b00eb
.loc_0203D780:
	ldr      r1, [r6, #0x10]          ; 0203D780 101096e5
	cmp      r1, #0                   ; 0203D784 000051e3
	strbeq   r4, [r5, #0x8e]          ; 0203D788 8e40c505
	beq      .loc_0203D79C            ; 0203D78C 0200000a
	add      r0, r5, #0x8e            ; 0203D790 8e0085e2
	mov      r2, #0x1f                ; 0203D794 1f20a0e3
	bl       Sub_020446D4             ; 0203D798 cd1b00eb
.loc_0203D79C:
	ldr      r1, [r6, #0x14]          ; 0203D79C 141096e5
	cmp      r1, #0                   ; 0203D7A0 000051e3
	strbeq   r4, [r5, #0xad]          ; 0203D7A4 ad40c505
	beq      .loc_0203D7B8            ; 0203D7A8 0200000a
	add      r0, r5, #0xad            ; 0203D7AC ad0085e2
	mov      r2, #0x4c                ; 0203D7B0 4c20a0e3
	bl       Sub_020446D4             ; 0203D7B4 c61b00eb
.loc_0203D7B8:
	ldr      r3, [r6, #0x18]          ; 0203D7B8 183096e5
	add      r0, r5, #0x100           ; 0203D7BC 010c85e2
	add      r1, r6, #0x1c            ; 0203D7C0 1c1086e2
	mov      r2, #0xb                 ; 0203D7C4 0b20a0e3
	str      r3, [r5, #0xfc]          ; 0203D7C8 fc3085e5
	bl       Sub_020446D4             ; 0203D7CC c01b00eb
	add      r0, r5, #0xb             ; 0203D7D0 0b0085e2
	add      r0, r0, #0x100           ; 0203D7D4 010c80e2
	add      r1, r6, #0x27            ; 0203D7D8 271086e2
	mov      r2, #3                   ; 0203D7DC 0320a0e3
	bl       Sub_020446D4             ; 0203D7E0 bb1b00eb
	ldr      r0, [r6, #0x2c]          ; 0203D7E4 2c0096e5
	adds     r1, r6, #0x34            ; 0203D7E8 341096e2
	str      r0, [r5, #0x110]         ; 0203D7EC 100185e5
	ldr      r0, [r6, #0x30]          ; 0203D7F0 300096e5
	str      r0, [r5, #0x114]         ; 0203D7F4 140185e5
	strbeq   r4, [r5, #0x118]         ; 0203D7F8 1841c505
	beq      .loc_0203D80C            ; 0203D7FC 0200000a
	add      r0, r5, #0x118           ; 0203D800 460f85e2
	mov      r2, #0x80                ; 0203D804 8020a0e3
	bl       Sub_020446D4             ; 0203D808 b11b00eb
.loc_0203D80C:
	ldr      r0, [r6, #0xb4]          ; 0203D80C b40096e5
	str      r0, [r5, #0x198]         ; 0203D810 980185e5
	ldr      r0, [r6, #0xb8]          ; 0203D814 b80096e5
	str      r0, [r5, #0x19c]         ; 0203D818 9c0185e5
	ldr      r0, [r6, #0xbc]          ; 0203D81C bc0096e5
	str      r0, [r5, #0x1a0]         ; 0203D820 a00185e5
	ldr      r0, [r6, #0xc0]          ; 0203D824 c00096e5
	str      r0, [r5, #0x1a4]         ; 0203D828 a40185e5
	ldr      r0, [r6, #0xc4]          ; 0203D82C c40096e5
	str      r0, [r5, #0x1a8]         ; 0203D830 a80185e5
	ldr      r1, [r6, #0xc8]          ; 0203D834 c81096e5
	cmp      r1, #0                   ; 0203D838 000051e3
	strbeq   r4, [r5, #0x1ac]         ; 0203D83C ac41c505
	beq      .loc_0203D850            ; 0203D840 0200000a
	add      r0, r5, #0x1ac           ; 0203D844 6b0f85e2
	mov      r2, #0x33                ; 0203D848 3320a0e3
	bl       Sub_020446D4             ; 0203D84C a01b00eb
.loc_0203D850:
	ldr      r0, [r6, #0x18]          ; 0203D850 180096e5
	str      r0, [r5, #0xfc]          ; 0203D854 fc0085e5
	ldr      r0, [r6, #0x2c]          ; 0203D858 2c0096e5
	str      r0, [r5, #0x110]         ; 0203D85C 100185e5
	ldr      r0, [r6, #0x30]          ; 0203D860 300096e5
	str      r0, [r5, #0x114]         ; 0203D864 140185e5
	ldr      r0, [r6, #0xb4]          ; 0203D868 b40096e5
	str      r0, [r5, #0x198]         ; 0203D86C 980185e5
	ldr      r0, [r6, #0xb8]          ; 0203D870 b80096e5
	str      r0, [r5, #0x19c]         ; 0203D874 9c0185e5
	ldr      r0, [r6, #0xbc]          ; 0203D878 bc0096e5
	str      r0, [r5, #0x1a0]         ; 0203D87C a00185e5
	ldr      r0, [r6, #0xc0]          ; 0203D880 c00096e5
	str      r0, [r5, #0x1a4]         ; 0203D884 a40185e5
	ldr      r0, [r6, #0xc4]          ; 0203D888 c40096e5
	str      r0, [r5, #0x1a8]         ; 0203D88C a80185e5
	ldr      r0, [r6, #0xcc]          ; 0203D890 cc0096e5
	str      r0, [r5, #0x1e0]         ; 0203D894 e00185e5
	ldr      r0, [r6, #0xd0]          ; 0203D898 d00096e5
	str      r0, [r5, #0x1e4]         ; 0203D89C e40185e5
	ldr      r0, [r6, #0xd4]          ; 0203D8A0 d40096e5
	str      r0, [r5, #0x1e8]         ; 0203D8A4 e80185e5
	ldr      r0, [r6, #0xd8]          ; 0203D8A8 d80096e5
	str      r0, [r5, #0x1ec]         ; 0203D8AC ec0185e5
	ldr      r0, [r6, #0xdc]          ; 0203D8B0 dc0096e5
	str      r0, [r5, #0x1f0]         ; 0203D8B4 f00185e5
	ldr      r0, [r6, #0xe0]          ; 0203D8B8 e00096e5
	str      r0, [r5, #0x1f4]         ; 0203D8BC f40185e5
	ldr      r0, [r6, #0xe4]          ; 0203D8C0 e40096e5
	str      r0, [r5, #0x1f8]         ; 0203D8C4 f80185e5
	ldr      r0, [r6, #0xe8]          ; 0203D8C8 e80096e5
	str      r0, [r5, #0x1fc]         ; 0203D8CC fc0185e5
	ldr      r0, [r6, #0xec]          ; 0203D8D0 ec0096e5
	str      r0, [r5, #0x200]         ; 0203D8D4 000285e5
	pop      {r4, r5, r6, pc}         ; 0203D8D8 7080bde8

