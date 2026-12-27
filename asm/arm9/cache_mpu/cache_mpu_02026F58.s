; cache_mpu/cache_mpu_02026F58.s  0x02026F58-0x02027540  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


CacheMpu_02026F58::
; General logic (not yet identified)
; arm at 0x02026F58, 0x2C bytes, class: cache_mpu
; calls: CacheMpu_02026F84
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02026F58 08402de9
	mov      r2, r1                   ; 02026F5C 0120a0e1
	mov      ip, #0                   ; 02026F60 00c0a0e3
	mov      r1, #0xff                ; 02026F64 ff10a0e3
	mov      r3, #1                   ; 02026F68 0130a0e3
	str      ip, [sp]                 ; 02026F6C 00c08de5
	bl       CacheMpu_02026F84        ; 02026F70 030000eb
	cmp      r0, #0                   ; 02026F74 000050e3
	moveq    r0, #1                   ; 02026F78 0100a003
	movne    r0, #0                   ; 02026F7C 0000a013
	pop      {r3, pc}                 ; 02026F80 0880bde8


CacheMpu_02026F84::
; General logic (not yet identified)
; arm at 0x02026F84, 0x84 bytes, class: cache_mpu
; calls: Sub_020268A0, CacheMpu_02027008, CacheMpu_02027274, Sub_02026B84
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02026F84 f8402de9
	mov      r7, r1                   ; 02026F88 0170a0e1
	mov      r6, r2                   ; 02026F8C 0260a0e1
	mov      r5, r3                   ; 02026F90 0350a0e1
	bl       Sub_020268A0             ; 02026F94 41feffeb
	movs     r4, r0                   ; 02026F98 0040b0e1
	moveq    r0, #2                   ; 02026F9C 0200a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02026FA0 f880bd08
	mov      r0, #0                   ; 02026FA4 0000a0e3
	str      r0, [sp]                 ; 02026FA8 00008de5
	ldrh     r0, [r4, #4]             ; 02026FAC b400d4e1
	mov      r1, r7                   ; 02026FB0 0710a0e1
	mov      r2, r6                   ; 02026FB4 0620a0e1
	mov      r3, r5                   ; 02026FB8 0530a0e1
	bl       CacheMpu_02027008        ; 02026FBC 110000eb
	cmp      r0, #0                   ; 02026FC0 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02026FC4 f880bd18
	tst      r7, #1                   ; 02026FC8 010017e3
	ldr      r0, [r4]                 ; 02026FCC 000094e5
	beq      .loc_02026FF0            ; 02026FD0 0600000a
	mov      r1, r6                   ; 02026FD4 0610a0e1
	mov      r2, r5                   ; 02026FD8 0520a0e1
	bl       CacheMpu_02027274        ; 02026FDC a40000eb
	cmp      r0, #0                   ; 02026FE0 000050e3
	bne      .loc_02026FF4            ; 02026FE4 0200001a
	mov      r0, #6                   ; 02026FE8 0600a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02026FEC f880bde8
.loc_02026FF0:
	bl       Sub_02026B84             ; 02026FF0 e3feffeb
.loc_02026FF4:
	ldr      r1, [sp, #0x18]          ; 02026FF4 18109de5
	cmp      r1, #0                   ; 02026FF8 000051e3
	strne    r0, [r1]                 ; 02026FFC 00008115
	mov      r0, #0                   ; 02027000 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02027004 f880bde8


CacheMpu_02027008::
; Contains a loop
; arm at 0x02027008, 0x140 bytes, class: cache_mpu
; calls: Sub_02026968, CacheMpu_020272E0, Sub_02026B84, Sub_020269CC, CacheMpu_02027148, Sub_020276D0, CacheMpu_020098EC
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02027008 f84f2de9
	sub      sp, sp, #8               ; 0202700C 08d04de2
	mov      sl, r1                   ; 02027010 01a0a0e1
	mov      sb, r2                   ; 02027014 0290a0e1
	mov      fp, r3                   ; 02027018 03b0a0e1
	bl       Sub_02026968             ; 0202701C 51feffeb
	movs     r5, r0                   ; 02027020 0050b0e1
	addeq    sp, sp, #8               ; 02027024 08d08d02
	moveq    r0, #4                   ; 02027028 0400a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0202702C f88fbd08
	tst      sl, #2                   ; 02027030 02001ae3
	ldr      r0, [r5]                 ; 02027034 000095e5
	beq      .loc_0202705C            ; 02027038 0700000a
	mov      r1, sb                   ; 0202703C 0910a0e1
	mov      r2, fp                   ; 02027040 0b20a0e1
	bl       CacheMpu_020272E0        ; 02027044 a50000eb
	movs     r6, r0                   ; 02027048 0060b0e1
	bne      .loc_02027064            ; 0202704C 0400001a
	add      sp, sp, #8               ; 02027050 08d08de2
	mov      r0, #8                   ; 02027054 0800a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02027058 f88fbde8
.loc_0202705C:
	bl       Sub_02026B84             ; 0202705C c8feffeb
	mov      r6, r0                   ; 02027060 0060a0e1
.loc_02027064:
	and      r8, sl, #4               ; 02027064 04800ae2
	mov      r7, #0                   ; 02027068 0070a0e3
.loc_0202706C:
	add      r0, r5, r7, lsl #1       ; 0202706C 870085e0
	ldrh     r0, [r0, #4]             ; 02027070 b400d0e1
	ldr      r1, [pc, #0xc8]          ; 02027074 c8109fe5
	cmp      r0, r1                   ; 02027078 010050e1
	beq      .loc_02027120            ; 0202707C 2700000a
	bl       Sub_020269CC             ; 02027080 51feffeb
	movs     r4, r0                   ; 02027084 0040b0e1
	addeq    sp, sp, #8               ; 02027088 08d08d02
	moveq    r0, #5                   ; 0202708C 0500a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02027090 f88fbd08
	add      r0, sp, #4               ; 02027094 04008de2
	str      r0, [sp]                 ; 02027098 00008de5
	add      r0, r5, r7, lsl #1       ; 0202709C 870085e0
	ldrh     r0, [r0, #4]             ; 020270A0 b400d0e1
	mov      r1, sl                   ; 020270A4 0a10a0e1
	mov      r2, sb                   ; 020270A8 0920a0e1
	mov      r3, fp                   ; 020270AC 0b30a0e1
	bl       CacheMpu_02027148        ; 020270B0 240000eb
	cmp      r0, #0                   ; 020270B4 000050e3
	addne    sp, sp, #8               ; 020270B8 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020270BC f88fbd18
	ldr      r0, [r4]                 ; 020270C0 000094e5
	lsr      r0, r0, #0x18            ; 020270C4 200ca0e1
	tst      r0, #1                   ; 020270C8 010010e3
	cmpne    r8, #0                   ; 020270CC 00005813
	beq      .loc_02027104            ; 020270D0 0b00000a
	str      sb, [sp]                 ; 020270D4 00908de5
	ldr      r1, [r4]                 ; 020270D8 001094e5
	ldr      r0, [sp, #4]             ; 020270DC 04009de5
	lsl      r3, r1, #8               ; 020270E0 0134a0e1
	mov      r1, r6                   ; 020270E4 0610a0e1
	mov      r2, r7                   ; 020270E8 0720a0e1
	lsr      r3, r3, #8               ; 020270EC 2334a0e1
	bl       Sub_020276D0             ; 020270F0 760100eb
	cmp      r0, #0                   ; 020270F4 000050e3
	addeq    sp, sp, #8               ; 020270F8 08d08d02
	moveq    r0, #9                   ; 020270FC 0900a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02027100 f88fbd08
.loc_02027104:
	cmp      r6, #0                   ; 02027104 000056e3
	ldrne    r2, [sp, #4]             ; 02027108 04209d15
	cmpne    r2, #0                   ; 0202710C 00005213
	beq      .loc_02027120            ; 02027110 0200000a
	mov      r0, r6                   ; 02027114 0600a0e1
	mov      r1, r7                   ; 02027118 0710a0e1
	bl       CacheMpu_020098EC        ; 0202711C f289ffeb
.loc_02027120:
	add      r7, r7, #1               ; 02027120 017087e2
	cmp      r7, #4                   ; 02027124 040057e3
	blt      .loc_0202706C            ; 02027128 cfffffba
	ldr      r0, [sp, #0x30]          ; 0202712C 30009de5
	cmp      r0, #0                   ; 02027130 000050e3
	strne    r6, [r0]                 ; 02027134 00608015
	mov      r0, #0                   ; 02027138 0000a0e3
	add      sp, sp, #8               ; 0202713C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02027140 f88fbde8
	.word    0x0000FFFF          ; 02027144


CacheMpu_02027148::
; General logic (not yet identified)
; arm at 0x02027148, 0x8C bytes, class: cache_mpu
; calls: Sub_020269CC, Sub_020273B8, CacheMpu_0202734C, Sub_02026B84
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02027148 70402de9
	mov      r6, r1                   ; 0202714C 0160a0e1
	mov      r5, r2                   ; 02027150 0250a0e1
	mov      r4, r3                   ; 02027154 0340a0e1
	bl       Sub_020269CC             ; 02027158 1bfeffeb
	cmp      r0, #0                   ; 0202715C 000050e3
	moveq    r0, #5                   ; 02027160 0500a003
	popeq    {r4, r5, r6, pc}         ; 02027164 7080bd08
	tst      r6, #4                   ; 02027168 040016e3
	ldr      r0, [r0]                 ; 0202716C 000090e5
	beq      .loc_020271B4            ; 02027170 0f00000a
	lsr      r1, r0, #0x18            ; 02027174 201ca0e1
	tst      r1, #1                   ; 02027178 010011e3
	lsl      r0, r0, #8               ; 0202717C 0004a0e1
	mov      r1, r5                   ; 02027180 0510a0e1
	beq      .loc_02027198            ; 02027184 0300000a
	mov      r2, r4                   ; 02027188 0420a0e1
	lsr      r0, r0, #8               ; 0202718C 2004a0e1
	bl       Sub_020273B8             ; 02027190 880000eb
	b        .loc_020271A4            ; 02027194 020000ea
.loc_02027198:
	mov      r2, r4                   ; 02027198 0420a0e1
	lsr      r0, r0, #8               ; 0202719C 2004a0e1
	bl       CacheMpu_0202734C        ; 020271A0 690000eb
.loc_020271A4:
	cmp      r0, #0                   ; 020271A4 000050e3
	bne      .loc_020271C0            ; 020271A8 0400001a
	mov      r0, #9                   ; 020271AC 0900a0e3
	pop      {r4, r5, r6, pc}         ; 020271B0 7080bde8
.loc_020271B4:
	lsl      r0, r0, #8               ; 020271B4 0004a0e1
	lsr      r0, r0, #8               ; 020271B8 2004a0e1
	bl       Sub_02026B84             ; 020271BC 70feffeb
.loc_020271C0:
	ldr      r1, [sp, #0x10]          ; 020271C0 10109de5
	cmp      r1, #0                   ; 020271C4 000051e3
	strne    r0, [r1]                 ; 020271C8 00008115
	mov      r0, #0                   ; 020271CC 0000a0e3
	pop      {r4, r5, r6, pc}         ; 020271D0 7080bde8


CacheMpu_020271D4::
; General logic (not yet identified)
; arm at 0x020271D4, 0xA0 bytes, class: cache_mpu
; calls: Sub_02026A94, Sub_02026D30, Sub_02026ABC, CacheMpu_02006138
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020271D4 f8412de9
	sub      sp, sp, #4               ; 020271D8 04d04de2
	mov      r8, r0                   ; 020271DC 0080a0e1
	mov      r7, r1                   ; 020271E0 0170a0e1
	mov      r6, r2                   ; 020271E4 0260a0e1
	mov      r4, r3                   ; 020271E8 0340a0e1
	bl       Sub_02026A94             ; 020271EC 28feffeb
	movs     r5, r0                   ; 020271F0 0050b0e1
	addeq    sp, sp, #4               ; 020271F4 04d08d02
	moveq    r0, #0                   ; 020271F8 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020271FC f881bd08
	ldr      r0, [sp, #0x20]          ; 02027200 20009de5
	cmp      r0, #0                   ; 02027204 000050e3
	addeq    sp, sp, #4               ; 02027208 04d08d02
	moveq    r0, #0                   ; 0202720C 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02027210 f881bd08
	mov      r2, r7                   ; 02027214 0720a0e1
	mov      r3, r6                   ; 02027218 0630a0e1
	add      r1, r5, #0x20            ; 0202721C 201085e2
	str      r4, [sp]                 ; 02027220 00408de5
	bl       Sub_02026D30             ; 02027224 c1feffeb
	movs     r4, r0                   ; 02027228 0040b0e1
	addeq    sp, sp, #4               ; 0202722C 04d08d02
	moveq    r0, #0                   ; 02027230 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02027234 f881bd08
	mov      r0, r8                   ; 02027238 0800a0e1
	mov      r1, r4                   ; 0202723C 0410a0e1
	mov      r2, r5                   ; 02027240 0520a0e1
	mov      r3, #0                   ; 02027244 0030a0e3
	bl       Sub_02026ABC             ; 02027248 1bfeffeb
	cmp      r5, r0                   ; 0202724C 000055e1
	addne    sp, sp, #4               ; 02027250 04d08d12
	movne    r0, #0                   ; 02027254 0000a013
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02027258 f881bd18
	mov      r0, r4                   ; 0202725C 0400a0e1
	mov      r1, r5                   ; 02027260 0510a0e1
	bl       CacheMpu_02006138        ; 02027264 b37bffeb
	mov      r0, r4                   ; 02027268 0400a0e1
	add      sp, sp, #4               ; 0202726C 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02027270 f881bde8


CacheMpu_02027274::
; General logic (not yet identified)
; arm at 0x02027274, 0x6C bytes, class: cache_mpu
; calls: Sub_02026B84, Thunk_02026890, CacheMpu_020271D4, Sub_02026BAC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02027274 f8402de9
	mov      r7, r0                   ; 02027278 0070a0e1
	mov      r6, r1                   ; 0202727C 0160a0e1
	mov      r5, r2                   ; 02027280 0250a0e1
	bl       Sub_02026B84             ; 02027284 3efeffeb
	movs     r4, r0                   ; 02027288 0040b0e1
	bne      .loc_020272D4            ; 0202728C 1000001a
	cmp      r5, #0                   ; 02027290 000055e3
	moveq    r2, #0                   ; 02027294 0020a003
	beq      .loc_020272A4            ; 02027298 0100000a
	bl       Thunk_02026890           ; 0202729C 7bfdffeb
	mov      r2, r0                   ; 020272A0 0020a0e1
.loc_020272A4:
	; func pointer
	ldr      r1, [pc, #0x30]          ; 020272A4 30109fe5
	mov      r0, r7                   ; 020272A8 0700a0e1
	mov      r3, r7                   ; 020272AC 0730a0e1
	str      r6, [sp]                 ; 020272B0 00608de5
	bl       CacheMpu_020271D4        ; 020272B4 c6ffffeb
	mov      r4, r0                   ; 020272B8 0040a0e1
	cmp      r5, #0                   ; 020272BC 000055e3
	cmpne    r4, #0                   ; 020272C0 00005413
	beq      .loc_020272D4            ; 020272C4 0200000a
	mov      r0, r7                   ; 020272C8 0700a0e1
	mov      r1, r4                   ; 020272CC 0410a0e1
	bl       Sub_02026BAC             ; 020272D0 35feffeb
.loc_020272D4:
	mov      r0, r4                   ; 020272D4 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020272D8 f880bde8
	; func pointer -> Sub_02027518
	.word    0x02027518          ; 020272DC


CacheMpu_020272E0::
; General logic (not yet identified)
; arm at 0x020272E0, 0x6C bytes, class: cache_mpu
; calls: Sub_02026B84, Thunk_02026890, CacheMpu_020271D4, Sub_02026BAC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020272E0 f8402de9
	mov      r7, r0                   ; 020272E4 0070a0e1
	mov      r6, r1                   ; 020272E8 0160a0e1
	mov      r5, r2                   ; 020272EC 0250a0e1
	bl       Sub_02026B84             ; 020272F0 23feffeb
	movs     r4, r0                   ; 020272F4 0040b0e1
	bne      .loc_02027340            ; 020272F8 1000001a
	cmp      r5, #0                   ; 020272FC 000055e3
	moveq    r2, #0                   ; 02027300 0020a003
	beq      .loc_02027310            ; 02027304 0100000a
	bl       Thunk_02026890           ; 02027308 60fdffeb
	mov      r2, r0                   ; 0202730C 0020a0e1
.loc_02027310:
	; func pointer
	ldr      r1, [pc, #0x30]          ; 02027310 30109fe5
	mov      r0, r7                   ; 02027314 0700a0e1
	mov      r3, r7                   ; 02027318 0730a0e1
	str      r6, [sp]                 ; 0202731C 00608de5
	bl       CacheMpu_020271D4        ; 02027320 abffffeb
	mov      r4, r0                   ; 02027324 0040a0e1
	cmp      r5, #0                   ; 02027328 000055e3
	cmpne    r4, #0                   ; 0202732C 00005413
	beq      .loc_02027340            ; 02027330 0200000a
	mov      r0, r7                   ; 02027334 0700a0e1
	mov      r1, r4                   ; 02027338 0410a0e1
	bl       Sub_02026BAC             ; 0202733C 1afeffeb
.loc_02027340:
	mov      r0, r4                   ; 02027340 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02027344 f880bde8
	; func pointer -> CacheMpu_02027540
	.word    0x02027540          ; 02027348


CacheMpu_0202734C::
; General logic (not yet identified)
; arm at 0x0202734C, 0x6C bytes, class: cache_mpu
; calls: Sub_02026B84, Thunk_02026890, CacheMpu_020271D4, Sub_02026BAC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0202734C f8402de9
	mov      r7, r0                   ; 02027350 0070a0e1
	mov      r6, r1                   ; 02027354 0160a0e1
	mov      r5, r2                   ; 02027358 0250a0e1
	bl       Sub_02026B84             ; 0202735C 08feffeb
	movs     r4, r0                   ; 02027360 0040b0e1
	bne      .loc_020273AC            ; 02027364 1000001a
	cmp      r5, #0                   ; 02027368 000055e3
	moveq    r2, #0                   ; 0202736C 0020a003
	beq      .loc_0202737C            ; 02027370 0100000a
	bl       Thunk_02026890           ; 02027374 45fdffeb
	mov      r2, r0                   ; 02027378 0020a0e1
.loc_0202737C:
	; func pointer
	ldr      r1, [pc, #0x30]          ; 0202737C 30109fe5
	mov      r0, r7                   ; 02027380 0700a0e1
	mov      r3, r7                   ; 02027384 0730a0e1
	str      r6, [sp]                 ; 02027388 00608de5
	bl       CacheMpu_020271D4        ; 0202738C 90ffffeb
	mov      r4, r0                   ; 02027390 0040a0e1
	cmp      r5, #0                   ; 02027394 000055e3
	cmpne    r4, #0                   ; 02027398 00005413
	beq      .loc_020273AC            ; 0202739C 0200000a
	mov      r0, r7                   ; 020273A0 0700a0e1
	mov      r1, r4                   ; 020273A4 0410a0e1
	bl       Sub_02026BAC             ; 020273A8 fffdffeb
.loc_020273AC:
	mov      r0, r4                   ; 020273AC 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020273B0 f880bde8
	; func pointer -> CacheMpu_02027570
	.word    0x02027570          ; 020273B4


Sub_020273B8::
; General logic (not yet identified)
; arm at 0x020273B8, 0x108 bytes
; calls: Sub_02026B84, Sub_02026ABC, Thunk_02026890, Sub_02026D30, MiCpuCopy8, MiCpuFill8, CacheMpu_02006138, Sub_02026BAC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020273B8 f8432de9
	mov      sb, r0                   ; 020273BC 0090a0e1
	mov      r8, r1                   ; 020273C0 0180a0e1
	mov      r7, r2                   ; 020273C4 0270a0e1
	bl       Sub_02026B84             ; 020273C8 edfdffeb
	movs     r5, r0                   ; 020273CC 0050b0e1
	bne      .loc_020274AC            ; 020273D0 3500001a
	ldr      r1, [pc, #0xd8]          ; 020273D4 d8109fe5
	mov      r0, sb                   ; 020273D8 0900a0e1
	mov      r2, #0x3c                ; 020273DC 3c20a0e3
	mov      r3, #0                   ; 020273E0 0030a0e3
	bl       Sub_02026ABC             ; 020273E4 b4fdffeb
	cmp      r0, #0x3c                ; 020273E8 3c0050e3
	movne    r0, #0                   ; 020273EC 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020273F0 f883bd18
	ldr      r0, [pc, #0xbc]          ; 020273F4 bc009fe5
	cmp      r8, #0                   ; 020273F8 000058e3
	ldr      r0, [r0, #0x38]          ; 020273FC 380090e5
	lsl      r6, r0, #2               ; 02027400 0061a0e1
	lsl      r4, r6, #1               ; 02027404 8640a0e1
	moveq    r0, #0                   ; 02027408 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0202740C f883bd08
	cmp      r7, #0                   ; 02027410 000057e3
	moveq    r3, #0                   ; 02027414 0030a003
	beq      .loc_02027424            ; 02027418 0100000a
	bl       Thunk_02026890           ; 0202741C 1bfdffeb
	mov      r3, r0                   ; 02027420 0030a0e1
.loc_02027424:
	; func pointer
	ldr      r2, [pc, #0x90]          ; 02027424 90209fe5
	mov      r0, r8                   ; 02027428 0800a0e1
	add      r1, r4, #0x5c            ; 0202742C 5c1084e2
	str      sb, [sp]                 ; 02027430 00908de5
	bl       Sub_02026D30             ; 02027434 3dfeffeb
	movs     r5, r0                   ; 02027438 0050b0e1
	moveq    r0, #0                   ; 0202743C 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02027440 f883bd08
	mov      r0, sb                   ; 02027444 0900a0e1
	mov      r1, r5                   ; 02027448 0510a0e1
	add      r2, r6, #0x3c            ; 0202744C 3c2086e2
	mov      r3, #0                   ; 02027450 0030a0e3
	bl       Sub_02026ABC             ; 02027454 98fdffeb
	add      r1, r6, #0x3c            ; 02027458 3c1086e2
	cmp      r0, r1                   ; 0202745C 010050e1
	movne    r0, #0                   ; 02027460 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02027464 f883bd18
	ldr      r1, [r5, #0x38]          ; 02027468 381095e5
	add      r0, r5, #0x3c            ; 0202746C 3c0085e2
	mov      r2, r6                   ; 02027470 0620a0e1
	add      r1, r0, r1, lsl #2       ; 02027474 011180e0
	bl       MiCpuCopy8               ; 02027478 2083ffeb
	mov      r2, r6                   ; 0202747C 0620a0e1
	add      r0, r5, #0x3c            ; 02027480 3c0085e2
	mov      r1, #0                   ; 02027484 0010a0e3
	bl       MiCpuFill8               ; 02027488 be82ffeb
	mov      r0, r5                   ; 0202748C 0500a0e1
	add      r1, r4, #0x3c            ; 02027490 3c1084e2
	bl       CacheMpu_02006138        ; 02027494 277bffeb
	cmp      r7, #0                   ; 02027498 000057e3
	beq      .loc_020274AC            ; 0202749C 0200000a
	mov      r0, sb                   ; 020274A0 0900a0e1
	mov      r1, r5                   ; 020274A4 0510a0e1
	bl       Sub_02026BAC             ; 020274A8 bffdffeb
.loc_020274AC:
	mov      r0, r5                   ; 020274AC 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020274B0 f883bde8
	.word    0x02160A84          ; 020274B4
	.word    0x02160A84          ; 020274B8
	; func pointer -> CacheMpu_020275A0
	.word    0x020275A0          ; 020274BC


Sub_020274C0::
; General logic (not yet identified)
; arm at 0x020274C0, 0x58 bytes
; calls: OsDisableIrq, Sub_02026878, Sub_02026B84, Sub_02026BAC, OsRestoreIrq
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020274C0 f8402de9
	movs     r4, r1                   ; 020274C4 0140b0e1
	mov      r7, r0                   ; 020274C8 0070a0e1
	mov      r6, r2                   ; 020274CC 0260a0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 020274D0 f880bd08
	bl       OsDisableIrq             ; 020274D4 867fffeb
	mov      r5, r0                   ; 020274D8 0050a0e1
	mov      r0, r4                   ; 020274DC 0400a0e1
	bl       Sub_02026878             ; 020274E0 e4fcffeb
	mov      r4, r0                   ; 020274E4 0040a0e1
	mov      r0, r6                   ; 020274E8 0600a0e1
	bl       Sub_02026B84             ; 020274EC a4fdffeb
	cmp      r7, r0                   ; 020274F0 000057e1
	bne      .loc_02027504            ; 020274F4 0200001a
	mov      r0, r6                   ; 020274F8 0600a0e1
	mov      r1, #0                   ; 020274FC 0010a0e3
	bl       Sub_02026BAC             ; 02027500 a9fdffeb
.loc_02027504:
	mov      r0, r4                   ; 02027504 0400a0e1
	bl       Sub_02026878             ; 02027508 dafcffeb
	mov      r0, r5                   ; 0202750C 0500a0e1
	bl       OsRestoreIrq             ; 02027510 7c7fffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02027514 f880bde8


Sub_02027518::
; General logic (not yet identified)
; arm at 0x02027518, 0x28 bytes
; calls: Sub_020274C0, Sub_02008E9C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02027518 38402de9
	mov      r4, r1                   ; 0202751C 0140a0e1
	mov      r1, r2                   ; 02027520 0210a0e1
	mov      r5, r0                   ; 02027524 0050a0e1
	mov      r2, r3                   ; 02027528 0320a0e1
	bl       Sub_020274C0             ; 0202752C e3ffffeb
	mov      r0, r5                   ; 02027530 0500a0e1
	add      r1, r5, r4               ; 02027534 041085e0
	bl       Sub_02008E9C             ; 02027538 5786ffeb
	pop      {r3, r4, r5, pc}         ; 0202753C 3880bde8

