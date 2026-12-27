; format/format_020B38FC.s  0x020B38FC-0x020B90EC  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_020B38FC::
; General logic (not yet identified)
; arm at 0x020B38FC, 0x44 bytes, class: format
; calls: MsgAllocSlot, MsgLoadPack
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 020B38FC 10402de9
	ldr      r4, [pc, #0x34]          ; 020B3900 34409fe5
	ldr      r0, [r4, #8]             ; 020B3904 080094e5
	cmp      r0, #1                   ; 020B3908 010050e3
	bge      .loc_020B3928            ; 020B390C 050000aa
	bl       MsgAllocSlot             ; 020B3910 2cc8ffeb
	mov      r1, #1                   ; 020B3914 0110a0e3
	mov      r2, #3                   ; 020B3918 0320a0e3
	mov      r3, #0                   ; 020B391C 0030a0e3
	str      r0, [r4]                 ; 020B3920 000084e5
	bl       MsgLoadPack              ; 020B3924 4bc7ffeb
.loc_020B3928:
	ldr      r0, [pc, #0xc]           ; 020B3928 0c009fe5
	ldr      r1, [r0, #8]             ; 020B392C 081090e5
	add      r1, r1, #1               ; 020B3930 011081e2
	str      r1, [r0, #8]             ; 020B3934 081080e5
	pop      {r4, pc}                 ; 020B3938 1080bde8
	.word    0x0223A7D0          ; 020B393C


Sub_020B3940::
; General logic (not yet identified)
; arm at 0x020B3940, 0x34 bytes
; calls: MsgFreeSlot
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020B3940 08402de9
	ldr      r0, [pc, #0x24]          ; 020B3944 24009fe5
	ldr      r1, [r0, #8]             ; 020B3948 081090e5
	cmp      r1, #1                   ; 020B394C 010051e3
	poplt    {r3, pc}                 ; 020B3950 0880bdb8
	sub      r1, r1, #1               ; 020B3954 011041e2
	str      r1, [r0, #8]             ; 020B3958 081080e5
	cmp      r1, #1                   ; 020B395C 010051e3
	popge    {r3, pc}                 ; 020B3960 0880bda8
	ldr      r0, [r0]                 ; 020B3964 000090e5
	bl       MsgFreeSlot              ; 020B3968 aac7ffeb
	pop      {r3, pc}                 ; 020B396C 0880bde8
	.word    0x0223A7D0          ; 020B3970


MenuSub_020B3974::
; General logic (not yet identified)
; arm at 0x020B3974, 0xB4 bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, MiCpuFill8, MiCpuCopy8, MenuSub_020B3A48
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B3974 f8402de9
	mov      r3, r0                   ; 020B3978 0030a0e1
	mov      r5, r1                   ; 020B397C 0150a0e1
	; func pointer
	ldr      r0, [pc, #0x90]          ; 020B3980 90009fe5
	mov      r1, r3                   ; 020B3984 0310a0e1
	mov      r4, r2                   ; 020B3988 0240a0e1
	bl       TaskCreate               ; 020B398C a615ffeb
	ldr      r1, [pc, #0x84]          ; 020B3990 84109fe5
	; func pointer
	ldr      r2, [pc, #0x84]          ; 020B3994 84209fe5
	str      r0, [r1]                 ; 020B3998 000081e5
	str      r2, [r0, #0x10]          ; 020B399C 102080e5
	ldr      r1, [pc, #0x7c]          ; 020B39A0 7c109fe5
	mov      r2, #4                   ; 020B39A4 0420a0e3
	ldr      r0, [r1]                 ; 020B39A8 000091e5
	mov      r1, #0xc8                ; 020B39AC c810a0e3
	bl       HeapAlloc                ; 020B39B0 45d3fdeb
	movs     r7, r0                   ; 020B39B4 0070b0e1
	beq      .loc_020B39C0            ; 020B39B8 0000000a
	bl       AllocCountInc            ; 020B39BC d519ffeb
.loc_020B39C0:
	ldr      r6, [pc, #0x54]          ; 020B39C0 54609fe5
	mov      r1, #0                   ; 020B39C4 0010a0e3
	ldr      r0, [r6]                 ; 020B39C8 000096e5
	mov      r2, #0xc8                ; 020B39CC c820a0e3
	str      r7, [r0, #0x1c]          ; 020B39D0 1c7080e5
	ldr      r0, [r6]                 ; 020B39D4 000096e5
	ldr      r0, [r0, #0x1c]          ; 020B39D8 1c0090e5
	bl       MiCpuFill8               ; 020B39DC 6951fdeb
	ldr      r1, [r6]                 ; 020B39E0 001096e5
	mov      r0, r5                   ; 020B39E4 0500a0e1
	ldr      r1, [r1, #0x1c]          ; 020B39E8 1c1091e5
	mov      r2, #0x10                ; 020B39EC 1020a0e3
	strh     r4, [r1, #0xc4]          ; 020B39F0 b44cc1e1
	ldr      r1, [r6]                 ; 020B39F4 001096e5
	ldr      r1, [r1, #0x1c]          ; 020B39F8 1c1091e5
	bl       MiCpuCopy8               ; 020B39FC bf51fdeb
	bl       MenuSub_020B3A48         ; 020B3A00 100000eb
	ldr      r0, [r6]                 ; 020B3A04 000096e5
	mov      r1, #1                   ; 020B3A08 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020B3A0C 1c0090e5
	strh     r1, [r0, #0xc0]          ; 020B3A10 b01cc0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020B3A14 f880bde8
	; func pointer -> Sub_020B3BF0
	.word    0x020B3BF0          ; 020B3A18
	.word    0x0223A7EC          ; 020B3A1C
	; func pointer -> Sub_020B3AB0
	.word    0x020B3AB0          ; 020B3A20
	.word    0x02173614          ; 020B3A24


MenuSub_020B3A28::
; General logic (not yet identified)
; arm at 0x020B3A28, 0x20 bytes
; calls: TaskDelete
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B3A28 08402de9
	ldr      r0, [pc, #0x10]          ; 020B3A2C 10009fe5
	ldr      r0, [r0]                 ; 020B3A30 000090e5
	cmp      r0, #0                   ; 020B3A34 000050e3
	popeq    {r3, pc}                 ; 020B3A38 0880bd08
	bl       TaskDelete               ; 020B3A3C b515ffeb
	pop      {r3, pc}                 ; 020B3A40 0880bde8
	.word    0x0223A7EC          ; 020B3A44


MenuSub_020B3A48::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020B3A48, 0x68 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x5c]          ; 020B3A48 5c109fe5
	mov      ip, #0                   ; 020B3A4C 00c0a0e3
	mvn      r3, #0                   ; 020B3A50 0030e0e3
.loc_020B3A54:
	ldr      r2, [r1]                 ; 020B3A54 002091e5
	add      r0, ip, #1               ; 020B3A58 01008ce2
	ldr      r2, [r2, #0x1c]          ; 020B3A5C 1c2092e5
	lsl      r0, r0, #0x10            ; 020B3A60 0008a0e1
	add      r2, r2, ip, lsl #2       ; 020B3A64 0c2182e0
	asr      ip, r0, #0x10            ; 020B3A68 40c8a0e1
	str      r3, [r2, #0x10]          ; 020B3A6C 103082e5
	cmp      ip, #0x10                ; 020B3A70 10005ce3
	blt      .loc_020B3A54            ; 020B3A74 f6ffffba
	ldr      r1, [pc, #0x2c]          ; 020B3A78 2c109fe5
	mov      ip, #0                   ; 020B3A7C 00c0a0e3
	mvn      r3, #0                   ; 020B3A80 0030e0e3
.loc_020B3A84:
	ldr      r2, [r1]                 ; 020B3A84 002091e5
	add      r0, ip, #1               ; 020B3A88 01008ce2
	ldr      r2, [r2, #0x1c]          ; 020B3A8C 1c2092e5
	lsl      r0, r0, #0x10            ; 020B3A90 0008a0e1
	add      r2, r2, ip, lsl #2       ; 020B3A94 0c2182e0
	asr      ip, r0, #0x10            ; 020B3A98 40c8a0e1
	str      r3, [r2, #0xa0]          ; 020B3A9C a03082e5
	cmp      ip, #8                   ; 020B3AA0 08005ce3
	blt      .loc_020B3A84            ; 020B3AA4 f6ffffba
	bx       lr                       ; 020B3AA8 1eff2fe1
	.word    0x0223A7EC          ; 020B3AAC


Sub_020B3AB0::
; Contains a loop
; arm at 0x020B3AB0, 0x140 bytes
; calls: ObjDestroy, CanvasClear, GfxResourceFree, Sub_0208D7D4, GfxDrawClipped, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020B3AB0 f0402de9
	sub      sp, sp, #0xc             ; 020B3AB4 0cd04de2
	mov      r6, #0                   ; 020B3AB8 0060a0e3
	ldr      r4, [pc, #0x124]         ; 020B3ABC 24419fe5
	mov      r7, r6                   ; 020B3AC0 0670a0e1
	mvn      r5, #0                   ; 020B3AC4 0050e0e3
.loc_020B3AC8:
	ldr      r0, [r4]                 ; 020B3AC8 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B3ACC 1c0090e5
	add      r0, r0, r7, lsl #2       ; 020B3AD0 070180e0
	ldr      r0, [r0, #0x10]          ; 020B3AD4 100090e5
	cmp      r0, r5                   ; 020B3AD8 050050e1
	beq      .loc_020B3AF4            ; 020B3ADC 0400000a
	bl       ObjDestroy               ; 020B3AE0 af44ffeb
	ldr      r0, [r4]                 ; 020B3AE4 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B3AE8 1c0090e5
	add      r0, r0, r7, lsl #2       ; 020B3AEC 070180e0
	str      r5, [r0, #0x10]          ; 020B3AF0 105080e5
.loc_020B3AF4:
	add      r0, r7, #1               ; 020B3AF4 010087e2
	lsl      r0, r0, #0x10            ; 020B3AF8 0008a0e1
	asr      r7, r0, #0x10            ; 020B3AFC 4078a0e1
	cmp      r7, #0x10                ; 020B3B00 100057e3
	blt      .loc_020B3AC8            ; 020B3B04 efffffba
	ldr      r0, [r4]                 ; 020B3B08 000094e5
	ldr      r1, [r0, #0x1c]          ; 020B3B0C 1c1090e5
	ldrsh    r0, [r1, #0xc2]          ; 020B3B10 f20cd1e1
	cmp      r0, #0                   ; 020B3B14 000050e3
	beq      .loc_020B3B40            ; 020B3B18 0800000a
	add      r0, r1, #0x50            ; 020B3B1C 500081e2
	bl       CanvasClear              ; 020B3B20 ea55ffeb
	ldr      r0, [r4]                 ; 020B3B24 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B3B28 1c0090e5
	add      r0, r0, #0x50            ; 020B3B2C 500080e2
	bl       GfxResourceFree          ; 020B3B30 b855ffeb
	ldr      r0, [r4]                 ; 020B3B34 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B3B38 1c0090e5
	strh     r6, [r0, #0xc2]          ; 020B3B3C b26cc0e1
.loc_020B3B40:
	mov      r7, #0                   ; 020B3B40 0070a0e3
	mvn      r5, #0                   ; 020B3B44 0050e0e3
.loc_020B3B48:
	ldr      r0, [r4]                 ; 020B3B48 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B3B4C 1c0090e5
	add      r0, r0, r7, lsl #2       ; 020B3B50 070180e0
	ldr      r0, [r0, #0xa0]          ; 020B3B54 a00090e5
	cmp      r0, r5                   ; 020B3B58 050050e1
	beq      .loc_020B3B74            ; 020B3B5C 0400000a
	bl       Sub_0208D7D4             ; 020B3B60 1b67ffeb
	ldr      r0, [r4]                 ; 020B3B64 000094e5
	ldr      r0, [r0, #0x1c]          ; 020B3B68 1c0090e5
	add      r0, r0, r7, lsl #2       ; 020B3B6C 070180e0
	str      r5, [r0, #0xa0]          ; 020B3B70 a05080e5
.loc_020B3B74:
	add      r0, r7, #1               ; 020B3B74 010087e2
	lsl      r0, r0, #0x10            ; 020B3B78 0008a0e1
	asr      r7, r0, #0x10            ; 020B3B7C 4078a0e1
	cmp      r7, #8                   ; 020B3B80 080057e3
	blt      .loc_020B3B48            ; 020B3B84 efffffba
	ldr      r0, [r4]                 ; 020B3B88 000094e5
	mov      r2, #0                   ; 020B3B8C 0020a0e3
	ldr      r1, [r0, #0x1c]          ; 020B3B90 1c1090e5
	mov      r0, #0x20                ; 020B3B94 2000a0e3
	str      r0, [sp]                 ; 020B3B98 00008de5
	mov      r0, #0x14                ; 020B3B9C 1400a0e3
	stmib    sp, {r0, r2}             ; 020B3BA0 05008de9
	mov      r3, r2                   ; 020B3BA4 0230a0e1
	ldm      r1, {r0, r1}             ; 020B3BA8 030091e8
	bl       GfxDrawClipped           ; 020B3BAC 5026ffeb
	ldr      r0, [r4]                 ; 020B3BB0 000094e5
	ldr      r5, [r0, #0x1c]          ; 020B3BB4 1c5090e5
	cmp      r5, #0                   ; 020B3BB8 000055e3
	addeq    sp, sp, #0xc             ; 020B3BBC 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020B3BC0 f080bd08
	beq      .loc_020B3BCC            ; 020B3BC4 0000000a
	bl       AllocCountDec            ; 020B3BC8 5819ffeb
.loc_020B3BCC:
	ldr      r0, [pc, #0x18]          ; 020B3BCC 18009fe5
	mov      r1, r5                   ; 020B3BD0 0510a0e1
	ldr      r0, [r0]                 ; 020B3BD4 000090e5
	bl       HeapFree                 ; 020B3BD8 c7d2fdeb
	str      r6, [r4]                 ; 020B3BDC 006084e5
	add      sp, sp, #0xc             ; 020B3BE0 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020B3BE4 f080bde8
	.word    0x0223A7EC          ; 020B3BE8
	.word    0x02173614          ; 020B3BEC


Sub_020B3BF0::
; Contains a loop
; arm at 0x020B3BF0, 0x610 bytes
; calls: Thunk_02088E5C, PartyNext, PartyGetUid, SaveDigimonFindSlot, SaveDigimonGet, SkillGetRecord, ObjCreate, Sub_020B4200 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B3BF0 f04f2de9
	sub      sp, sp, #0xe4            ; 020B3BF4 e4d04de2
	; ptr 0x0213F7A0
	ldr      r5, [pc, #0x5e4]         ; 020B3BF8 e4559fe5
	add      r4, sp, #0x54            ; 020B3BFC 54408de2
	ldm      r5!, {r0, r1, r2, r3}    ; 020B3C00 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 020B3C04 0f00a4e8
	ldm      r5, {r0, r1}             ; 020B3C08 030095e8
	stm      r4, {r0, r1}             ; 020B3C0C 030084e8
	; ptr 0x0213F788
	ldr      r5, [pc, #0x5d0]         ; 020B3C10 d0559fe5
	add      r4, sp, #0x3c            ; 020B3C14 3c408de2
	ldm      r5!, {r0, r1, r2, r3}    ; 020B3C18 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 020B3C1C 0f00a4e8
	ldm      r5, {r0, r1}             ; 020B3C20 030095e8
	ldr      r7, [pc, #0x5c0]         ; 020B3C24 c0759fe5
	stm      r4, {r0, r1}             ; 020B3C28 030084e8
	ldr      r0, [r7]                 ; 020B3C2C 000097e5
	mov      r5, #0                   ; 020B3C30 0050a0e3
	ldr      r2, [r0, #0x1c]          ; 020B3C34 1c2090e5
	ldrsh    r1, [r2, #0xc0]          ; 020B3C38 f01cd2e1
	cmp      r1, #1                   ; 020B3C3C 010051e3
	addne    sp, sp, #0xe4            ; 020B3C40 e4d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B3C44 f08fbd18
	ldr      r1, [r2]                 ; 020B3C48 001092e5
	mov      r8, #3                   ; 020B3C4C 0380a0e3
	str      r1, [sp, #0x6c]          ; 020B3C50 6c108de5
	ldr      r1, [r0, #0x1c]          ; 020B3C54 1c1090e5
	mov      r6, r5                   ; 020B3C58 0560a0e1
	ldr      r1, [r1, #4]             ; 020B3C5C 041091e5
	mov      r4, #1                   ; 020B3C60 0140a0e3
	str      r6, [sp, #0x74]          ; 020B3C64 74608de5
	str      r4, [sp, #0x78]          ; 020B3C68 78408de5
	str      r1, [sp, #0x70]          ; 020B3C6C 70108de5
	ldr      r1, [r0, #0x1c]          ; 020B3C70 1c1090e5
	sub      r3, r8, #4               ; 020B3C74 043048e2
	ldrsh    sb, [r1, #8]             ; 020B3C78 f890d1e1
	mov      r2, #0x20                ; 020B3C7C 2020a0e3
	mov      r1, #0x16                ; 020B3C80 1610a0e3
	strh     r1, [sp, #0x8e]          ; 020B3C84 be18cde1
	str      sb, [sp, #0x7c]          ; 020B3C88 7c908de5
	str      r8, [sp, #0x80]          ; 020B3C8C 80808de5
	str      r3, [sp, #0x88]          ; 020B3C90 88308de5
	str      r6, [sp, #0x84]          ; 020B3C94 84608de5
	strh     r2, [sp, #0x8c]          ; 020B3C98 bc28cde1
	strh     r6, [sp, #0x90]          ; 020B3C9C b069cde1
	strh     r6, [sp, #0x92]          ; 020B3CA0 b269cde1
	strh     r6, [sp, #0x94]          ; 020B3CA4 b469cde1
	ldr      r0, [r0, #0x1c]          ; 020B3CA8 1c0090e5
	add      r1, sp, #0x6c            ; 020B3CAC 6c108de2
	add      r0, r0, #0x50            ; 020B3CB0 500080e2
	bl       Thunk_02088E5C           ; 020B3CB4 6854ffeb
	ldr      r0, [r7]                 ; 020B3CB8 000097e5
	ldr      r0, [r0, #0x1c]          ; 020B3CBC 1c0090e5
	strh     r4, [r0, #0xc2]          ; 020B3CC0 b24cc0e1
	ldr      r1, [r7]                 ; 020B3CC4 001097e5
	mov      r7, #0x61                ; 020B3CC8 6170a0e3
	ldr      r0, [r1, #0x1c]          ; 020B3CCC 1c0091e5
	ldr      r0, [r0]                 ; 020B3CD0 000090e5
	cmp      r0, #1                   ; 020B3CD4 010050e3
	str      r7, [sp, #0x9c]          ; 020B3CD8 9c708de5
	ldr      r1, [r1, #0x1c]          ; 020B3CDC 1c1091e5
	sub      r0, r7, #0x62            ; 020B3CE0 620047e2
	ldrsh    r1, [r1, #0xc]           ; 020B3CE4 fc10d1e1
	moveq    r6, r4                   ; 020B3CE8 0460a001
	add      r1, r1, #2               ; 020B3CEC 021081e2
	strb     r1, [sp, #0xb4]          ; 020B3CF0 b410cde5
	bl       PartyNext                ; 020B3CF4 a4e9ffeb
	mov      r4, r0                   ; 020B3CF8 0040a0e1
	sub      r0, r7, #0x62            ; 020B3CFC 620047e2
	cmp      r4, r0                   ; 020B3D00 000054e1
	beq      .loc_020B3D50            ; 020B3D04 1100000a
	ldr      r8, [pc, #0x4dc]         ; 020B3D08 dc849fe5
	mvn      r7, #0                   ; 020B3D0C 0070e0e3
.loc_020B3D10:
	mov      r0, r4                   ; 020B3D10 0400a0e1
	bl       PartyGetUid              ; 020B3D14 94e9ffeb
	bl       SaveDigimonFindSlot      ; 020B3D18 38e8ffeb
	bl       SaveDigimonGet           ; 020B3D1C 50e8ffeb
	ldr      r1, [r8]                 ; 020B3D20 001098e5
	str      r0, [sp, #0x24]          ; 020B3D24 24008de5
	ldr      r1, [r1, #0x1c]          ; 020B3D28 1c1091e5
	ldrsh    r2, [r0, #0xc]           ; 020B3D2C fc20d0e1
	ldrsh    r0, [r1, #0xc4]          ; 020B3D30 f40cd1e1
	cmp      r2, r0                   ; 020B3D34 000052e1
	beq      .loc_020B3D50            ; 020B3D38 0400000a
	mov      r0, r4                   ; 020B3D3C 0400a0e1
	bl       PartyNext                ; 020B3D40 91e9ffeb
	mov      r4, r0                   ; 020B3D44 0040a0e1
	cmp      r4, r7                   ; 020B3D48 070054e1
	bne      .loc_020B3D10            ; 020B3D4C efffff1a
.loc_020B3D50:
	mov      r1, #0                   ; 020B3D50 0010a0e3
	str      r1, [sp, #0x20]          ; 020B3D54 20108de5
.loc_020B3D58:
	ldr      r0, [sp, #0x24]          ; 020B3D58 24009de5
	add      r0, r0, r1, lsl #1       ; 020B3D5C 810080e0
	ldrsh    r0, [r0, #0x46]          ; 020B3D60 f604d0e1
	cmp      r0, #0                   ; 020B3D64 000050e3
	ldrge    r0, [sp, #0x20]          ; 020B3D68 20009da5
	addge    r0, r0, #1               ; 020B3D6C 010080a2
	lslge    r0, r0, #0x10            ; 020B3D70 0008a0a1
	asrge    r0, r0, #0x10            ; 020B3D74 4008a0a1
	strge    r0, [sp, #0x20]          ; 020B3D78 20008da5
	add      r0, r1, #1               ; 020B3D7C 010081e2
	lsl      r0, r0, #0x10            ; 020B3D80 0008a0e1
	asr      r1, r0, #0x10            ; 020B3D84 4018a0e1
	cmp      r1, #4                   ; 020B3D88 040051e3
	blt      .loc_020B3D58            ; 020B3D8C f1ffffba
	ldr      r0, [sp, #0x20]          ; 020B3D90 20009de5
	mov      sl, #0                   ; 020B3D94 00a0a0e3
	cmp      r0, #0                   ; 020B3D98 000050e3
	ble      .loc_020B41C4            ; 020B3D9C 080100da
	sub      r0, r0, #1               ; 020B3DA0 010040e2
	lsl      r1, r0, #3               ; 020B3DA4 8011a0e1
	; ptr 0x02159BBC
	ldr      r0, [pc, #0x440]         ; 020B3DA8 40049fe5
	ldr      r4, [pc, #0x438]         ; 020B3DAC 38449fe5
	add      r0, r0, r1, lsl #2       ; 020B3DB0 010180e0
	str      r0, [sp, #0x30]          ; 020B3DB4 30008de5
	ldr      r0, [pc, #0x434]         ; 020B3DB8 34049fe5
	sub      r0, r0, #0x20            ; 020B3DBC 200040e2
	str      r0, [sp, #0x34]          ; 020B3DC0 34008de5
	orr      r0, r5, #1               ; 020B3DC4 010085e3
	str      r0, [sp, #0x2c]          ; 020B3DC8 2c008de5
	mvn      r0, #0                   ; 020B3DCC 0000e0e3
	str      r0, [sp, #0x38]          ; 020B3DD0 38008de5
.loc_020B3DD4:
	ldr      r0, [sp, #0x24]          ; 020B3DD4 24009de5
	add      r0, r0, sl, lsl #1       ; 020B3DD8 8a0080e0
	ldrsh    r0, [r0, #0x46]          ; 020B3DDC f604d0e1
	bl       SkillGetRecord           ; 020B3DE0 90e2ffeb
	str      r0, [sp, #0x28]          ; 020B3DE4 28008de5
	ldr      r0, [r0]                 ; 020B3DE8 000090e5
	mov      r7, r5                   ; 020B3DEC 0570a0e1
	ldrh     r1, [r0, #0xe]           ; 020B3DF0 be10d0e1
	ldrh     r2, [r0, #0xe]           ; 020B3DF4 be20d0e1
	ldrsh    fp, [r0, #8]             ; 020B3DF8 f8b0d0e1
	lsl      r1, r1, #0x10            ; 020B3DFC 0118a0e1
	lsrs     r1, r1, #0x1f            ; 020B3E00 a11fb0e1
	ldrh     r1, [r0, #0xe]           ; 020B3E04 be10d0e1
	ldrne    r7, [sp, #0x2c]          ; 020B3E08 2c709d15
	add      ip, sp, #0x54            ; 020B3E0C 54c08de2
	lsl      r1, r1, #0x11            ; 020B3E10 8118a0e1
	lsrs     r1, r1, #0x1f            ; 020B3E14 a11fb0e1
	ldrh     r1, [r0, #0xe]           ; 020B3E18 be10d0e1
	orrne    r7, r7, #2               ; 020B3E1C 02708713
	mov      r3, r5                   ; 020B3E20 0530a0e1
	lsl      r1, r1, #0x12            ; 020B3E24 0119a0e1
	lsrs     r1, r1, #0x1f            ; 020B3E28 a11fb0e1
	ldrh     r1, [r0, #0xe]           ; 020B3E2C be10d0e1
	orrne    r7, r7, #4               ; 020B3E30 04708713
	lsl      r1, r1, #0x13            ; 020B3E34 8119a0e1
	lsrs     r1, r1, #0x1f            ; 020B3E38 a11fb0e1
	ldrh     r1, [r0, #0xe]           ; 020B3E3C be10d0e1
	orrne    r7, r7, #8               ; 020B3E40 08708713
	lsl      r1, r1, #0x14            ; 020B3E44 011aa0e1
	lsrs     r1, r1, #0x1f            ; 020B3E48 a11fb0e1
	ldrsh    r1, [r0, #2]             ; 020B3E4C f210d0e1
	orrne    r7, r7, #0x10            ; 020B3E50 10708713
	str      r1, [sp, #0x1c]          ; 020B3E54 1c108de5
	lsl      r1, r2, #0x18            ; 020B3E58 021ca0e1
	lsr      r1, r1, #0x1c            ; 020B3E5C 211ea0e1
	and      r1, r1, #0xff            ; 020B3E60 ff1001e2
	str      r1, [sp, #0x18]          ; 020B3E64 18108de5
	ldrsb    r0, [r0, #4]             ; 020B3E68 d400d0e1
	ldr      r1, [sp, #0x30]          ; 020B3E6C 30109de5
	str      r0, [sp, #0x10]          ; 020B3E70 10008de5
	lsl      r0, sl, #1               ; 020B3E74 8a00a0e1
	str      r0, [sp, #0x14]          ; 020B3E78 14008de5
	ldr      r0, [r1, r0, lsl #2]     ; 020B3E7C 000191e7
	str      r5, [sp, #0xac]          ; 020B3E80 ac508de5
	lsl      r0, r0, #0x10            ; 020B3E84 0008a0e1
	asr      r8, r0, #0x10            ; 020B3E88 4088a0e1
	ldr      r0, [sp, #0x14]          ; 020B3E8C 14009de5
	str      r8, [sp, #0xa0]          ; 020B3E90 a0808de5
	add      r0, r1, r0, lsl #2       ; 020B3E94 000181e0
	ldr      r1, [r0, #4]             ; 020B3E98 041090e5
	ldr      r0, [r4]                 ; 020B3E9C 000094e5
	lsl      r1, r1, #0x10            ; 020B3EA0 0118a0e1
	asr      sb, r1, #0x10            ; 020B3EA4 4198a0e1
	str      sb, [sp, #0xa4]          ; 020B3EA8 a4908de5
	ldr      r2, [r0, #0x1c]          ; 020B3EAC 1c2090e5
	mov      r1, r6                   ; 020B3EB0 0610a0e1
	ldrsh    r2, [r2, #0xc]           ; 020B3EB4 fc20d2e1
	add      r2, r2, #2               ; 020B3EB8 022082e2
	strb     r2, [sp, #0xb4]          ; 020B3EBC b420cde5
	ldr      r2, [r0, #0x1c]          ; 020B3EC0 1c2090e5
	ldr      r2, [r2, #4]             ; 020B3EC4 042092e5
	add      r2, r2, #1               ; 020B3EC8 012082e2
	strb     r2, [sp, #0xb5]          ; 020B3ECC b520cde5
	add      r2, sp, #0x9c            ; 020B3ED0 9c208de2
	str      r2, [sp]                 ; 020B3ED4 00208de5
	ldr      r2, [r0, #0x1c]          ; 020B3ED8 1c2090e5
	ldr      r0, [sp, #0x10]          ; 020B3EDC 10009de5
	ldrsh    r2, [r2, #0xa]           ; 020B3EE0 fa20d2e1
	ldr      r0, [ip, r0, lsl #2]     ; 020B3EE4 00019ce7
	add      r2, r2, #4               ; 020B3EE8 042082e2
	and      r2, r2, #0xff            ; 020B3EEC ff2002e2
	bl       ObjCreate                ; 020B3EF0 ad42ffeb
	ldr      r2, [r4]                 ; 020B3EF4 002094e5
	mov      r1, r6                   ; 020B3EF8 0610a0e1
	ldr      r2, [r2, #0x1c]          ; 020B3EFC 1c2092e5
	mov      r3, r5                   ; 020B3F00 0530a0e1
	add      r2, r2, sl, lsl #2       ; 020B3F04 0a2182e0
	str      r0, [r2, #0x10]          ; 020B3F08 100082e5
	ldr      r2, [r4]                 ; 020B3F0C 002094e5
	ldr      r0, [pc, #0x2dc]         ; 020B3F10 dc029fe5
	ldr      ip, [r2, #0x1c]          ; 020B3F14 1cc092e5
	ldrsh    ip, [ip, #0xc]           ; 020B3F18 fcc0dce1
	add      ip, ip, #1               ; 020B3F1C 01c08ce2
	strb     ip, [sp, #0xb4]          ; 020B3F20 b4c0cde5
	ldr      ip, [r2, #0x1c]          ; 020B3F24 1cc092e5
	ldr      ip, [ip, #4]             ; 020B3F28 04c09ce5
	strb     ip, [sp, #0xb5]          ; 020B3F2C b5c0cde5
	add      ip, sp, #0x9c            ; 020B3F30 9cc08de2
	str      ip, [sp]                 ; 020B3F34 00c08de5
	ldr      r2, [r2, #0x1c]          ; 020B3F38 1c2092e5
	ldrsh    r2, [r2, #0xa]           ; 020B3F3C fa20d2e1
	add      r2, r2, #6               ; 020B3F40 062082e2
	and      r2, r2, #0xff            ; 020B3F44 ff2002e2
	bl       ObjCreate                ; 020B3F48 9742ffeb
	ldr      r1, [r4]                 ; 020B3F4C 001094e5
	add      r2, r8, #0x2a            ; 020B3F50 2a2088e2
	ldr      r3, [r1, #0x1c]          ; 020B3F54 1c3091e5
	sub      r1, sb, #0xe             ; 020B3F58 0e1049e2
	str      r1, [sp, #0xc]           ; 020B3F5C 0c108de5
	add      r1, r3, sl, lsl #2       ; 020B3F60 0a1183e0
	str      r0, [r1, #0x40]          ; 020B3F64 400081e5
	str      r2, [sp, #0xa0]          ; 020B3F68 a0208de5
	ldr      r0, [sp, #0xc]           ; 020B3F6C 0c009de5
	ldr      r2, [r4]                 ; 020B3F70 002094e5
	str      r5, [sp, #0xac]          ; 020B3F74 ac508de5
	str      r0, [sp, #0xa4]          ; 020B3F78 a4008de5
	ldr      r0, [r2, #0x1c]          ; 020B3F7C 1c0092e5
	add      ip, sp, #0x3c            ; 020B3F80 3cc08de2
	ldrsh    r0, [r0, #0xc]           ; 020B3F84 fc00d0e1
	mov      r1, r6                   ; 020B3F88 0610a0e1
	mov      r3, r5                   ; 020B3F8C 0530a0e1
	add      r0, r0, #1               ; 020B3F90 010080e2
	strb     r0, [sp, #0xb4]          ; 020B3F94 b400cde5
	ldr      r0, [r2, #0x1c]          ; 020B3F98 1c0092e5
	ldr      r0, [r0, #4]             ; 020B3F9C 040090e5
	strb     r0, [sp, #0xb5]          ; 020B3FA0 b500cde5
	add      r0, sp, #0x9c            ; 020B3FA4 9c008de2
	str      r0, [sp]                 ; 020B3FA8 00008de5
	ldr      r2, [r2, #0x1c]          ; 020B3FAC 1c2092e5
	ldr      r0, [sp, #0x10]          ; 020B3FB0 10009de5
	ldrsh    r2, [r2, #0xa]           ; 020B3FB4 fa20d2e1
	ldr      r0, [ip, r0, lsl #2]     ; 020B3FB8 00019ce7
	add      r2, r2, #5               ; 020B3FBC 052082e2
	and      r2, r2, #0xff            ; 020B3FC0 ff2002e2
	bl       ObjCreate                ; 020B3FC4 7842ffeb
	ldr      r2, [r4]                 ; 020B3FC8 002094e5
	sub      r1, r8, #0x30            ; 020B3FCC 301048e2
	ldr      r2, [r2, #0x1c]          ; 020B3FD0 1c2092e5
	str      r1, [sp, #8]             ; 020B3FD4 08108de5
	add      r2, r2, sl, lsl #2       ; 020B3FD8 0a2182e0
	str      r0, [r2, #0x20]          ; 020B3FDC 200082e5
	ldr      r0, [sp, #8]             ; 020B3FE0 08009de5
	sub      r1, sb, #2               ; 020B3FE4 021049e2
	str      r1, [sp, #0xa4]          ; 020B3FE8 a4108de5
	str      r0, [sp, #0xa0]          ; 020B3FEC a0008de5
	ldr      r2, [r4]                 ; 020B3FF0 002094e5
	str      r5, [sp, #0xac]          ; 020B3FF4 ac508de5
	ldr      r3, [r2, #0x1c]          ; 020B3FF8 1c3092e5
	ldr      r0, [sp, #0x34]          ; 020B3FFC 34009de5
	ldrsh    ip, [r3, #0xc]           ; 020B4000 fcc0d3e1
	mov      r1, r6                   ; 020B4004 0610a0e1
	mov      r3, r5                   ; 020B4008 0530a0e1
	add      ip, ip, #1               ; 020B400C 01c08ce2
	strb     ip, [sp, #0xb4]          ; 020B4010 b4c0cde5
	ldr      ip, [r2, #0x1c]          ; 020B4014 1cc092e5
	ldr      ip, [ip, #4]             ; 020B4018 04c09ce5
	strb     ip, [sp, #0xb5]          ; 020B401C b5c0cde5
	add      ip, sp, #0x9c            ; 020B4020 9cc08de2
	str      ip, [sp]                 ; 020B4024 00c08de5
	ldr      r2, [r2, #0x1c]          ; 020B4028 1c2092e5
	ldrsh    r2, [r2, #0xa]           ; 020B402C fa20d2e1
	add      r2, sl, r2               ; 020B4030 02208ae0
	and      r2, r2, #0xff            ; 020B4034 ff2002e2
	bl       ObjCreate                ; 020B4038 5b42ffeb
	ldr      r1, [r4]                 ; 020B403C 001094e5
	ldr      r3, [sp, #0x18]          ; 020B4040 18309de5
	ldr      r1, [r1, #0x1c]          ; 020B4044 1c1091e5
	mov      r2, r7                   ; 020B4048 0720a0e1
	add      r1, r1, sl, lsl #2       ; 020B404C 0a1181e0
	str      r0, [r1, #0x30]          ; 020B4050 300081e5
	ldr      r0, [r4]                 ; 020B4054 000094e5
	ldr      r1, [r0, #0x1c]          ; 020B4058 1c1090e5
	ldr      r0, [r1]                 ; 020B405C 000091e5
	ldrsh    r1, [r1, #0xa]           ; 020B4060 fa10d1e1
	add      r1, sl, r1               ; 020B4064 01108ae0
	bl       Sub_020B4200             ; 020B4068 640000eb
	ldr      r1, [r4]                 ; 020B406C 001094e5
	add      r3, r8, #1               ; 020B4070 013088e2
	ldr      r0, [r1, #0x1c]          ; 020B4074 1c0091e5
	add      r7, sb, #4               ; 020B4078 047089e2
	ldr      r2, [r0]                 ; 020B407C 002090e5
	add      r0, sp, #0xc0            ; 020B4080 c0008de2
	str      r2, [sp, #0xc0]          ; 020B4084 c0208de5
	mov      r2, #1                   ; 020B4088 0120a0e3
	str      r5, [sp, #0xc4]          ; 020B408C c4508de5
	str      r5, [sp, #0xc8]          ; 020B4090 c8508de5
	str      r2, [sp, #0xcc]          ; 020B4094 cc208de5
	ldr      r2, [r1, #0x1c]          ; 020B4098 1c2091e5
	ldrsh    r2, [r2, #0xc]           ; 020B409C fc20d2e1
	and      r2, r2, #0xff            ; 020B40A0 ff2002e2
	str      r2, [sp, #0xd8]          ; 020B40A4 d8208de5
	ldr      r2, [r1, #0x1c]          ; 020B40A8 1c2091e5
	ldr      r2, [r2, #4]             ; 020B40AC 042092e5
	and      r2, r2, #0xff            ; 020B40B0 ff2002e2
	str      r2, [sp, #0xdc]          ; 020B40B4 dc208de5
	ldr      r1, [r1, #0x1c]          ; 020B40B8 1c1091e5
	ldrsh    r1, [r1, #0xa]           ; 020B40BC fa10d1e1
	add      r1, r1, #7               ; 020B40C0 071081e2
	str      r3, [sp, #0xd0]          ; 020B40C4 d0308de5
	str      r1, [sp, #0xe0]          ; 020B40C8 e0108de5
	str      r7, [sp, #0xd4]          ; 020B40CC d4708de5
	bl       Sub_0208D780             ; 020B40D0 aa65ffeb
	ldr      r1, [r4]                 ; 020B40D4 001094e5
	add      r2, r8, #0x22            ; 020B40D8 222088e2
	ldr      r3, [r1, #0x1c]          ; 020B40DC 1c3091e5
	ldr      r1, [sp, #0x14]          ; 020B40E0 14109de5
	add      r1, r3, r1, lsl #2       ; 020B40E4 011183e0
	str      r0, [r1, #0xa0]          ; 020B40E8 a00081e5
	add      r0, sp, #0xc0            ; 020B40EC c0008de2
	str      r2, [sp, #0xd0]          ; 020B40F0 d0208de5
	str      r7, [sp, #0xd4]          ; 020B40F4 d4708de5
	bl       Sub_0208D780             ; 020B40F8 a065ffeb
	ldr      r1, [r4]                 ; 020B40FC 001094e5
	cmp      fp, #0                   ; 020B4100 00005be3
	ldr      r2, [r1, #0x1c]          ; 020B4104 1c2091e5
	ldr      r1, [sp, #0x14]          ; 020B4108 14109de5
	lsl      r7, sl, #1               ; 020B410C 8a70a0e1
	add      r1, r2, r1, lsl #2       ; 020B4110 011182e0
	str      r0, [r1, #0xa4]          ; 020B4114 a40081e5
	rsblt    r0, fp, #0               ; 020B4118 00006bb2
	lsllt    r0, r0, #0x10            ; 020B411C 0008a0b1
	asrlt    fp, r0, #0x10            ; 020B4120 40b8a0b1
	ldr      r0, [r4]                 ; 020B4124 000094e5
	; ptr 0x02159C3C
	ldr      r1, [pc, #0xc8]          ; 020B4128 c8109fe5
	ldr      r0, [r0, #0x1c]          ; 020B412C 1c0090e5
	mov      r2, fp                   ; 020B4130 0b20a0e1
	add      r0, r0, r7, lsl #2       ; 020B4134 070180e0
	ldr      r0, [r0, #0xa0]          ; 020B4138 a00090e5
	bl       Sub_0208D8E0             ; 020B413C e765ffeb
	ldr      r0, [r4]                 ; 020B4140 000094e5
	ldr      r2, [sp, #0x1c]          ; 020B4144 1c209de5
	ldr      r0, [r0, #0x1c]          ; 020B4148 1c0090e5
	; ptr 0x02159C40
	ldr      r1, [pc, #0xa8]          ; 020B414C a8109fe5
	add      r0, r0, r7, lsl #2       ; 020B4150 070180e0
	ldr      r0, [r0, #0xa4]          ; 020B4154 a40090e5
	bl       Sub_0208D8E0             ; 020B4158 e065ffeb
	add      r0, r8, #3               ; 020B415C 030088e2
	str      r0, [sp, #0xd0]          ; 020B4160 d0008de5
	add      r0, sb, #5               ; 020B4164 050089e2
	str      r0, [sp, #0xd4]          ; 020B4168 d4008de5
	ldr      r0, [sp, #0x28]          ; 020B416C 28009de5
	ldr      r0, [r0]                 ; 020B4170 000090e5
	ldrsh    r0, [r0, #0x1a]          ; 020B4174 fa01d0e1
	bl       MsgGetStringBank7        ; 020B4178 bd4801eb
	ldr      r7, [r4]                 ; 020B417C 007094e5
	ldr      r1, [sp, #8]             ; 020B4180 08109de5
	ldr      r8, [r7, #0x1c]          ; 020B4184 1c8097e5
	ldr      r7, [sp, #0x38]          ; 020B4188 38709de5
	ldr      r2, [sp, #0xc]           ; 020B418C 0c209de5
	str      r7, [sp]                 ; 020B4190 00708de5
	str      r0, [sp, #4]             ; 020B4194 04008de5
	mov      r3, r5                   ; 020B4198 0530a0e1
	add      r0, r8, #0x50            ; 020B419C 500088e2
	bl       CanvasDrawText           ; 020B41A0 3554ffeb
	add      r0, r8, #0x50            ; 020B41A4 500088e2
	bl       CanvasUpload             ; 020B41A8 3d54ffeb
	add      r0, sl, #1               ; 020B41AC 01008ae2
	lsl      r1, r0, #0x10            ; 020B41B0 0018a0e1
	ldr      r0, [sp, #0x20]          ; 020B41B4 20009de5
	asr      sl, r1, #0x10            ; 020B41B8 41a8a0e1
	cmp      r0, r1, asr #16          ; 020B41BC 410850e1
	bgt      .loc_020B3DD4            ; 020B41C0 03ffffca
.loc_020B41C4:
	ldr      r0, [pc, #0x20]          ; 020B41C4 20009fe5
	ldr      r0, [r0]                 ; 020B41C8 000090e5
	ldr      r1, [r0, #0x1c]          ; 020B41CC 1c1090e5
	ldrsh    r0, [r1, #0xc0]          ; 020B41D0 f00cd1e1
	add      r0, r0, #1               ; 020B41D4 010080e2
	strh     r0, [r1, #0xc0]          ; 020B41D8 b00cc1e1
	add      sp, sp, #0xe4            ; 020B41DC e4d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B41E0 f08fbde8
	.word    0x0213F7A0          ; 020B41E4
	.word    0x0213F788          ; 020B41E8
	.word    0x0223A7EC          ; 020B41EC
	.word    0x02159BBC          ; 020B41F0
	.word    0x00000708          ; 020B41F4
	.word    0x02159C3C          ; 020B41F8
	.word    0x02159C40          ; 020B41FC


Sub_020B4200::
; Contains a loop
; arm at 0x020B4200, 0xD0 bytes
; calls: Sub_0207F60C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B4200 f04f2de9
	sub      sp, sp, #0xc             ; 020B4204 0cd04de2
	; ptr 0x0213F77C
	ldr      r4, [pc, #0xbc]          ; 020B4208 bc409fe5
	mov      sl, r0                   ; 020B420C 00a0a0e1
	ldrh     r8, [r4]                 ; 020B4210 b080d4e1
	ldrh     r6, [r4, #2]             ; 020B4214 b260d4e1
	ldrh     r7, [r4, #4]             ; 020B4218 b470d4e1
	strh     r8, [sp]                 ; 020B421C b080cde1
	strh     r6, [sp, #2]             ; 020B4220 b260cde1
	ldrh     r6, [r4, #6]             ; 020B4224 b660d4e1
	mov      sb, r1                   ; 020B4228 0190a0e1
	add      r5, sp, #0               ; 020B422C 00508de2
	strh     r7, [sp, #4]             ; 020B4230 b470cde1
	strh     r6, [sp, #6]             ; 020B4234 b660cde1
	ldrh     r1, [r4, #8]             ; 020B4238 b810d4e1
	ldrh     r0, [r4, #0xa]           ; 020B423C ba00d4e1
	mov      r8, r2                   ; 020B4240 0280a0e1
	mov      r7, r3                   ; 020B4244 0370a0e1
	strh     r1, [sp, #8]             ; 020B4248 b810cde1
	strh     r0, [sp, #0xa]           ; 020B424C ba00cde1
	mov      r6, #0                   ; 020B4250 0060a0e3
	mov      fp, #2                   ; 020B4254 02b0a0e3
	mov      r4, #1                   ; 020B4258 0140a0e3
.loc_020B425C:
	tst      r8, r4, lsl r6           ; 020B425C 140618e1
	beq      .loc_020B4294            ; 020B4260 0b00000a
	lsl      r0, r6, #1               ; 020B4264 8600a0e1
	add      r1, r0, #6               ; 020B4268 061080e2
	cmp      r7, #0                   ; 020B426C 000057e3
	mov      r0, sl                   ; 020B4270 0a00a0e1
	add      r1, r1, sb, lsl #4       ; 020B4274 091281e0
	beq      .loc_020B4288            ; 020B4278 0200000a
	mov      r2, fp                   ; 020B427C 0b20a0e1
	add      r3, sp, #4               ; 020B4280 04308de2
	b        .loc_020B42AC            ; 020B4284 080000ea
.loc_020B4288:
	mov      r2, #2                   ; 020B4288 0220a0e3
	mov      r3, r5                   ; 020B428C 0530a0e1
	b        .loc_020B42AC            ; 020B4290 050000ea
.loc_020B4294:
	lsl      r0, r6, #1               ; 020B4294 8600a0e1
	add      r1, r0, #6               ; 020B4298 061080e2
	mov      r0, sl                   ; 020B429C 0a00a0e1
	add      r1, r1, sb, lsl #4       ; 020B42A0 091281e0
	mov      r2, #2                   ; 020B42A4 0220a0e3
	add      r3, sp, #8               ; 020B42A8 08308de2
.loc_020B42AC:
	bl       Sub_0207F60C             ; 020B42AC d62cffeb
	add      r0, r6, #1               ; 020B42B0 010086e2
	lsl      r0, r0, #0x10            ; 020B42B4 0008a0e1
	asr      r6, r0, #0x10            ; 020B42B8 4068a0e1
	cmp      r6, #5                   ; 020B42BC 050056e3
	blt      .loc_020B425C            ; 020B42C0 e5ffffba
	add      sp, sp, #0xc             ; 020B42C4 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B42C8 f08fbde8
	.word    0x0213F77C          ; 020B42CC


Sub_020B42D0::
; General logic (not yet identified)
; arm at 0x020B42D0, 0xD0 bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, MiCpuFill8, MiCpuCopy8, Sub_020B4468
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B42D0 f8402de9
	mov      r3, r0                   ; 020B42D4 0030a0e1
	mov      r5, r1                   ; 020B42D8 0150a0e1
	; func pointer
	ldr      r0, [pc, #0xac]          ; 020B42DC ac009fe5
	mov      r1, r3                   ; 020B42E0 0310a0e1
	mov      r4, r2                   ; 020B42E4 0240a0e1
	bl       TaskCreate               ; 020B42E8 4f13ffeb
	ldr      r1, [pc, #0xa0]          ; 020B42EC a0109fe5
	; func pointer
	ldr      r2, [pc, #0xa0]          ; 020B42F0 a0209fe5
	str      r0, [r1, #4]             ; 020B42F4 040081e5
	str      r2, [r0, #0x10]          ; 020B42F8 102080e5
	ldr      r1, [pc, #0x98]          ; 020B42FC 98109fe5
	mov      r2, #4                   ; 020B4300 0420a0e3
	ldr      r0, [r1]                 ; 020B4304 000091e5
	mov      r1, #0x1e4               ; 020B4308 791fa0e3
	bl       HeapAlloc                ; 020B430C eed0fdeb
	movs     r7, r0                   ; 020B4310 0070b0e1
	beq      .loc_020B431C            ; 020B4314 0000000a
	bl       AllocCountInc            ; 020B4318 7e17ffeb
.loc_020B431C:
	ldr      r6, [pc, #0x70]          ; 020B431C 70609fe5
	mov      r1, #0                   ; 020B4320 0010a0e3
	ldr      r0, [r6, #4]             ; 020B4324 040096e5
	mov      r2, #0x1e4               ; 020B4328 792fa0e3
	str      r7, [r0, #0x1c]          ; 020B432C 1c7080e5
	ldr      r0, [r6, #4]             ; 020B4330 040096e5
	ldr      r0, [r0, #0x1c]          ; 020B4334 1c0090e5
	bl       MiCpuFill8               ; 020B4338 124ffdeb
	ldr      r1, [r6, #4]             ; 020B433C 041096e5
	mov      r0, r5                   ; 020B4340 0500a0e1
	ldr      r1, [r1, #0x1c]          ; 020B4344 1c1091e5
	mov      r2, #0x1c                ; 020B4348 1c20a0e3
	add      r1, r1, #0x100           ; 020B434C 011c81e2
	strh     r4, [r1, #0xd0]          ; 020B4350 b04dc1e1
	ldr      r1, [r6, #4]             ; 020B4354 041096e5
	ldr      r1, [r1, #0x1c]          ; 020B4358 1c1091e5
	bl       MiCpuCopy8               ; 020B435C 674ffdeb
	bl       Sub_020B4468             ; 020B4360 400000eb
	ldr      r0, [r6, #4]             ; 020B4364 040096e5
	mov      r1, #1                   ; 020B4368 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020B436C 1c0090e5
	add      r0, r0, #0x100           ; 020B4370 010c80e2
	strh     r1, [r0, #0xcc]          ; 020B4374 bc1cc0e1
	strh     r1, [r6]                 ; 020B4378 b010c6e1
	ldr      r0, [r6, #4]             ; 020B437C 040096e5
	ldr      r0, [r0, #0x1c]          ; 020B4380 1c0090e5
	add      r0, r0, #0x100           ; 020B4384 010c80e2
	strh     r1, [r0, #0xda]          ; 020B4388 ba1dc0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020B438C f880bde8
	; func pointer -> Sub_020B45E0
	.word    0x020B45E0          ; 020B4390
	.word    0x0223A7F0          ; 020B4394
	; func pointer -> Sub_020B4498
	.word    0x020B4498          ; 020B4398
	.word    0x02173614          ; 020B439C


Sub_020B43A0::
; General logic (not yet identified)
; arm at 0x020B43A0, 0x20 bytes
; calls: TaskDelete
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B43A0 08402de9
	ldr      r0, [pc, #0x10]          ; 020B43A4 10009fe5
	ldr      r0, [r0, #4]             ; 020B43A8 040090e5
	cmp      r0, #0                   ; 020B43AC 000050e3
	popeq    {r3, pc}                 ; 020B43B0 0880bd08
	bl       TaskDelete               ; 020B43B4 5713ffeb
	pop      {r3, pc}                 ; 020B43B8 0880bde8
	.word    0x0223A7F0          ; 020B43BC


Sub_020B43C0::
; Leaf function (calls nothing)
; arm at 0x020B43C0, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 020B43C0 18009fe5
	ldr      r0, [r0, #4]             ; 020B43C4 040090e5
	cmp      r0, #0                   ; 020B43C8 000050e3
	movne    r0, #1                   ; 020B43CC 0100a013
	moveq    r0, #0                   ; 020B43D0 0000a003
	lsl      r0, r0, #0x10            ; 020B43D4 0008a0e1
	asr      r0, r0, #0x10            ; 020B43D8 4008a0e1
	bx       lr                       ; 020B43DC 1eff2fe1
	.word    0x0223A7F0          ; 020B43E0


Sub_020B43E4::
; Leaf function (calls nothing)
; arm at 0x020B43E4, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 020B43E4 0c009fe5
	ldr      r0, [r0, #4]             ; 020B43E8 040090e5
	ldr      r0, [r0, #0x1c]          ; 020B43EC 1c0090e5
	ldrsh    r0, [r0, #0xe]           ; 020B43F0 fe00d0e1
	bx       lr                       ; 020B43F4 1eff2fe1
	.word    0x0223A7F0          ; 020B43F8


Sub_020B43FC::
; Leaf function (calls nothing)
; arm at 0x020B43FC, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 020B43FC 18009fe5
	ldr      r0, [r0, #4]             ; 020B4400 040090e5
	ldr      r1, [r0, #0x1c]          ; 020B4404 1c1090e5
	ldrsh    r0, [r1, #0xe]           ; 020B4408 fe00d1e1
	add      r0, r1, r0, lsl #1       ; 020B440C 800081e0
	add      r0, r0, #0x100           ; 020B4410 010c80e2
	ldrsh    r0, [r0, #0xdc]          ; 020B4414 fc0dd0e1
	bx       lr                       ; 020B4418 1eff2fe1
	.word    0x0223A7F0          ; 020B441C


Thunk_020B4420::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B4420, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 020B4420 04009fe5
	ldrsh    r0, [r0]                 ; 020B4424 f000d0e1
	bx       lr                       ; 020B4428 1eff2fe1
	.word    0x0223A7F0          ; 020B442C


Sub_020B4430::
; Leaf function (calls nothing)
; arm at 0x020B4430, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020B4430 10009fe5
	ldr      r0, [r0, #4]             ; 020B4434 040090e5
	ldr      r0, [r0, #0x1c]          ; 020B4438 1c0090e5
	add      r0, r0, #0x100           ; 020B443C 010c80e2
	ldrsh    r0, [r0, #0xd8]          ; 020B4440 f80dd0e1
	bx       lr                       ; 020B4444 1eff2fe1
	.word    0x0223A7F0          ; 020B4448


Sub_020B444C::
; Leaf function (calls nothing)
; arm at 0x020B444C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 020B444C 10109fe5
	ldr      r1, [r1, #4]             ; 020B4450 041091e5
	ldr      r1, [r1, #0x1c]          ; 020B4454 1c1091e5
	add      r1, r1, #0x100           ; 020B4458 011c81e2
	strh     r0, [r1, #0xda]          ; 020B445C ba0dc1e1
	bx       lr                       ; 020B4460 1eff2fe1
	.word    0x0223A7F0          ; 020B4464


Sub_020B4468::
; General logic (not yet identified)
; arm at 0x020B4468, 0x30 bytes
; calls: Memset_020CA784
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B4468 08402de9
	ldr      r0, [pc, #0x20]          ; 020B446C 20009fe5
	ldr      r0, [r0, #4]             ; 020B4470 040090e5
	cmp      r0, #0                   ; 020B4474 000050e3
	popeq    {r3, pc}                 ; 020B4478 0880bd08
	ldr      r1, [r0, #0x1c]          ; 020B447C 1c1090e5
	mov      r0, #0                   ; 020B4480 0000a0e3
	add      r2, r1, #0x1c            ; 020B4484 1c2081e2
	mov      r1, #7                   ; 020B4488 0710a0e3
	bl       Memset_020CA784          ; 020B448C bc5800eb
	pop      {r3, pc}                 ; 020B4490 0880bde8
	.word    0x0223A7F0          ; 020B4494


Sub_020B4498::
; Uses multiply instructions
; Contains a loop
; arm at 0x020B4498, 0x148 bytes
; calls: Sub_020CA888, CanvasClear, GfxResourceFree, GfxDrawClipped, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020B4498 f0402de9
	sub      sp, sp, #0xc             ; 020B449C 0cd04de2
	ldr      r7, [pc, #0x130]         ; 020B44A0 30719fe5
	mov      r4, #0                   ; 020B44A4 0040a0e3
	ldr      r1, [r7, #4]             ; 020B44A8 041097e5
	mov      r0, r4                   ; 020B44AC 0400a0e1
	ldr      r2, [r1, #0x1c]          ; 020B44B0 1c2091e5
	mov      r1, #7                   ; 020B44B4 0710a0e3
	add      r2, r2, #0x1c            ; 020B44B8 1c2082e2
	bl       Sub_020CA888             ; 020B44BC f15800eb
	ldr      r0, [r7, #4]             ; 020B44C0 040097e5
	ldr      r0, [r0, #0x1c]          ; 020B44C4 1c0090e5
	add      r0, r0, #0x100           ; 020B44C8 010c80e2
	ldrsh    r0, [r0, #0xce]          ; 020B44CC fe0cd0e1
	cmp      r0, #0                   ; 020B44D0 000050e3
	beq      .loc_020B4534            ; 020B44D4 1600000a
	mov      r6, #0x50                ; 020B44D8 5060a0e3
.loc_020B44DC:
	ldr      r0, [r7, #4]             ; 020B44DC 040097e5
	smulbb   r5, r4, r6               ; 020B44E0 840665e1
	ldr      r0, [r0, #0x1c]          ; 020B44E4 1c0090e5
	add      r0, r0, #0x3c            ; 020B44E8 3c0080e2
	add      r0, r0, r5               ; 020B44EC 050080e0
	bl       CanvasClear              ; 020B44F0 7653ffeb
	ldr      r0, [r7, #4]             ; 020B44F4 040097e5
	ldr      r0, [r0, #0x1c]          ; 020B44F8 1c0090e5
	add      r0, r0, #0x3c            ; 020B44FC 3c0080e2
	add      r0, r0, r5               ; 020B4500 050080e0
	bl       GfxResourceFree          ; 020B4504 4353ffeb
	add      r0, r4, #1               ; 020B4508 010084e2
	lsl      r0, r0, #0x10            ; 020B450C 0008a0e1
	asr      r4, r0, #0x10            ; 020B4510 4048a0e1
	cmp      r4, #5                   ; 020B4514 050054e3
	blt      .loc_020B44DC            ; 020B4518 efffffba
	ldr      r0, [pc, #0xb4]          ; 020B451C b4009fe5
	mov      r1, #0                   ; 020B4520 0010a0e3
	ldr      r0, [r0, #4]             ; 020B4524 040090e5
	ldr      r0, [r0, #0x1c]          ; 020B4528 1c0090e5
	add      r0, r0, #0x100           ; 020B452C 010c80e2
	strh     r1, [r0, #0xce]          ; 020B4530 be1cc0e1
.loc_020B4534:
	ldr      r4, [pc, #0x9c]          ; 020B4534 9c409fe5
	mov      r1, #0x20                ; 020B4538 2010a0e3
	ldr      r0, [r4, #4]             ; 020B453C 040094e5
	mov      r2, #0                   ; 020B4540 0020a0e3
	ldr      r3, [r0, #0x1c]          ; 020B4544 1c3090e5
	mov      r0, #0x14                ; 020B4548 1400a0e3
	str      r1, [sp]                 ; 020B454C 00108de5
	str      r0, [sp, #4]             ; 020B4550 04008de5
	str      r2, [sp, #8]             ; 020B4554 08208de5
	mov      r5, #4                   ; 020B4558 0450a0e3
	ldm      r3, {r0, r1}             ; 020B455C 030093e8
	mov      r3, r5                   ; 020B4560 0530a0e1
	bl       GfxDrawClipped           ; 020B4564 e223ffeb
	ldr      r0, [r4, #4]             ; 020B4568 040094e5
	sub      r1, r5, #5               ; 020B456C 051045e2
	ldr      r0, [r0, #0x1c]          ; 020B4570 1c0090e5
	strh     r1, [r0, #0x12]          ; 020B4574 b211c0e1
	ldr      r0, [r4, #4]             ; 020B4578 040094e5
	ldr      r0, [r0, #0x1c]          ; 020B457C 1c0090e5
	strh     r1, [r0, #0x14]          ; 020B4580 b411c0e1
	ldr      r0, [r4, #4]             ; 020B4584 040094e5
	ldr      r0, [r0, #0x1c]          ; 020B4588 1c0090e5
	strh     r1, [r0, #0x16]          ; 020B458C b611c0e1
	ldr      r0, [r4, #4]             ; 020B4590 040094e5
	ldr      r0, [r0, #0x1c]          ; 020B4594 1c0090e5
	strh     r1, [r0, #0x18]          ; 020B4598 b811c0e1
	ldr      r0, [r4, #4]             ; 020B459C 040094e5
	ldr      r4, [r0, #0x1c]          ; 020B45A0 1c4090e5
	cmp      r4, #0                   ; 020B45A4 000054e3
	beq      .loc_020B45B0            ; 020B45A8 0000000a
	bl       AllocCountDec            ; 020B45AC df16ffeb
.loc_020B45B0:
	ldr      r0, [pc, #0x24]          ; 020B45B0 24009fe5
	mov      r1, r4                   ; 020B45B4 0410a0e1
	ldr      r0, [r0]                 ; 020B45B8 000090e5
	bl       HeapFree                 ; 020B45BC 4ed0fdeb
	ldr      r0, [pc, #0x10]          ; 020B45C0 10009fe5
	mov      r1, #0                   ; 020B45C4 0010a0e3
	str      r1, [r0, #4]             ; 020B45C8 041080e5
	strh     r1, [r0]                 ; 020B45CC b010c0e1
	add      sp, sp, #0xc             ; 020B45D0 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020B45D4 f080bde8
	.word    0x0223A7F0          ; 020B45D8
	.word    0x02173614          ; 020B45DC


Sub_020B45E0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020B45E0, 0x728 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC, Thunk_02088E5C, Sub_020B4D08, SkillGetRecord, Sub_020CA7D4, Sub_020CA6B4 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B45E0 f84f2de9
	sub      sp, sp, #0xb8            ; 020B45E4 b8d04de2
	ldr      r4, [pc, #0x704]         ; 020B45E8 04479fe5
	; ptr 0x0213F7D0
	ldr      r5, [pc, #0x704]         ; 020B45EC 04579fe5
	add      r3, sp, #0x34            ; 020B45F0 34308de2
	mov      r6, #1                   ; 020B45F4 0160a0e3
	mov      r2, #0xc                 ; 020B45F8 0c20a0e3
.loc_020B45FC:
	ldrh     r0, [r5, #2]             ; 020B45FC b200d5e1
	ldrh     r1, [r5], #4             ; 020B4600 b410d5e0
	subs     r2, r2, #1               ; 020B4604 012052e2
	strh     r0, [r3, #2]             ; 020B4608 b200c3e1
	strh     r1, [r3], #4             ; 020B460C b410c3e0
	bne      .loc_020B45FC            ; 020B4610 f9ffff1a
	; ptr 0x0213F7B8
	ldr      r7, [pc, #0x6e0]         ; 020B4614 e0769fe5
	add      r5, sp, #0x1c            ; 020B4618 1c508de2
	ldm      r7!, {r0, r1, r2, r3}    ; 020B461C 0f00b7e8
	stm      r5!, {r0, r1, r2, r3}    ; 020B4620 0f00a5e8
	ldm      r7, {r0, r1}             ; 020B4624 030097e8
	stm      r5, {r0, r1}             ; 020B4628 030085e8
	ldr      r0, [r4, #4]             ; 020B462C 040094e5
	mov      r5, #0                   ; 020B4630 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 020B4634 1c0090e5
	add      r0, r0, #0x100           ; 020B4638 010c80e2
	strh     r5, [r0, #0xd8]          ; 020B463C b85dc0e1
	ldr      r1, [r4, #4]             ; 020B4640 041094e5
	ldr      r0, [r1, #0x1c]          ; 020B4644 1c0091e5
	add      r0, r0, #0x100           ; 020B4648 010c80e2
	ldrsh    r0, [r0, #0xcc]          ; 020B464C fc0cd0e1
	cmp      r0, #1                   ; 020B4650 010050e3
	bne      .loc_020B4A64            ; 020B4654 0201001a
	mov      r3, #0x20                ; 020B4658 2030a0e3
	mov      r2, #0x10                ; 020B465C 1020a0e3
	mov      r1, #4                   ; 020B4660 0410a0e3
	mov      r6, #0x56                ; 020B4664 5660a0e3
	mov      r0, r6                   ; 020B4668 0600a0e1
	strh     r5, [sp, #0x14]          ; 020B466C b451cde1
	strh     r5, [sp, #0x16]          ; 020B4670 b651cde1
	strh     r3, [sp, #0x18]          ; 020B4674 b831cde1
	strh     r2, [sp, #0x1a]          ; 020B4678 ba21cde1
	strh     r5, [sp, #0x10]          ; 020B467C b051cde1
	strh     r1, [sp, #0x12]          ; 020B4680 b211cde1
	bl       ImageLoad                ; 020B4684 a74effeb
	ldr      r0, [r4, #4]             ; 020B4688 040094e5
	add      r1, sp, #0x14            ; 020B468C 14108de2
	ldr      r8, [r0, #0x1c]          ; 020B4690 1c8090e5
	add      r0, sp, #0x10            ; 020B4694 10008de2
	ldrsh    r7, [r8, #8]             ; 020B4698 f870d8e1
	mov      r2, r6                   ; 020B469C 0620a0e1
	mov      r3, r5                   ; 020B46A0 0530a0e1
	and      r7, r7, #0xff            ; 020B46A4 ff7007e2
	str      r7, [sp]                 ; 020B46A8 00708de5
	str      r1, [sp, #4]             ; 020B46AC 04108de5
	str      r0, [sp, #8]             ; 020B46B0 08008de5
	ldm      r8, {r0, r1}             ; 020B46B4 030098e8
	bl       Sub_02087A48             ; 020B46B8 e24cffeb
	mov      r0, r6                   ; 020B46BC 0600a0e1
	bl       Sub_020881FC             ; 020B46C0 cd4effeb
	ldr      r0, [r4, #4]             ; 020B46C4 040094e5
	ldr      r0, [r0, #0x1c]          ; 020B46C8 1c0090e5
	add      r0, r0, #0x100           ; 020B46CC 010c80e2
	ldrsh    r0, [r0, #0xce]          ; 020B46D0 fe0cd0e1
	cmp      r0, #0                   ; 020B46D4 000050e3
	bne      .loc_020B47E8            ; 020B46D8 4200001a
	mov      sb, r5                   ; 020B46DC 0590a0e1
	mvn      r8, #0                   ; 020B46E0 0080e0e3
	mov      r7, #7                   ; 020B46E4 0770a0e3
	mov      r6, #2                   ; 020B46E8 0260a0e3
.loc_020B46EC:
	ldr      r0, [r4, #4]             ; 020B46EC 040094e5
	mov      r1, #0x38                ; 020B46F0 3810a0e3
	ldr      r2, [r0, #0x1c]          ; 020B46F4 1c2090e5
	mul      r1, r5, r1               ; 020B46F8 950101e0
	ldr      r2, [r2]                 ; 020B46FC 002092e5
	add      r3, r1, #0x80            ; 020B4700 803081e2
	str      r2, [sp, #0x64]          ; 020B4704 64208de5
	ldr      r2, [r0, #0x1c]          ; 020B4708 1c2090e5
	add      r1, r5, #1               ; 020B470C 011085e2
	ldr      fp, [r2, #4]             ; 020B4710 04b092e5
	and      sl, r1, #0xff            ; 020B4714 ffa001e2
	add      r1, r5, r5, lsl #1       ; 020B4718 851085e0
	add      r2, r1, #8               ; 020B471C 082081e2
	str      sb, [sp, #0x6c]          ; 020B4720 6c908de5
	str      r8, [sp, #0x70]          ; 020B4724 70808de5
	str      fp, [sp, #0x68]          ; 020B4728 68b08de5
	ldr      fp, [r0, #0x1c]          ; 020B472C 1cb090e5
	add      r1, sp, #0x64            ; 020B4730 64108de2
	ldrsh    fp, [fp, #8]             ; 020B4734 f8b0dbe1
	strh     r2, [sp, #0x8a]          ; 020B4738 ba28cde1
	add      r2, fp, #1               ; 020B473C 01208be2
	and      r2, r2, #0xff            ; 020B4740 ff2002e2
	str      r2, [sp, #0x74]          ; 020B4744 74208de5
	mov      r2, #0x1c                ; 020B4748 1c20a0e3
	str      sl, [sp, #0x7c]          ; 020B474C 7ca08de5
	str      r3, [sp, #0x80]          ; 020B4750 80308de5
	str      r7, [sp, #0x78]          ; 020B4754 78708de5
	strh     r2, [sp, #0x84]          ; 020B4758 b428cde1
	strh     r6, [sp, #0x86]          ; 020B475C b668cde1
	strh     r6, [sp, #0x88]          ; 020B4760 b868cde1
	strh     sb, [sp, #0x8c]          ; 020B4764 bc98cde1
	ldr      r0, [r0, #0x1c]          ; 020B4768 1c0090e5
	add      r2, r0, #0x3c            ; 020B476C 3c2080e2
	mov      r0, #0x50                ; 020B4770 5000a0e3
	smlabb   r0, r5, r0, r2           ; 020B4774 852000e1
	bl       Thunk_02088E5C           ; 020B4778 b751ffeb
	add      r0, r5, #1               ; 020B477C 010085e2
	lsl      r0, r0, #0x10            ; 020B4780 0008a0e1
	asr      r5, r0, #0x10            ; 020B4784 4058a0e1
	cmp      r5, #4                   ; 020B4788 040055e3
	blt      .loc_020B46EC            ; 020B478C d6ffffba
	ldr      r5, [pc, #0x55c]         ; 020B4790 5c559fe5
	mov      r8, #0x160               ; 020B4794 168ea0e3
	mov      r7, #0xe                 ; 020B4798 0e70a0e3
	mov      r3, #0x1a                ; 020B479C 1a30a0e3
	mov      r2, #3                   ; 020B47A0 0320a0e3
	mov      r1, #5                   ; 020B47A4 0510a0e3
	strh     r1, [sp, #0x8a]          ; 020B47A8 ba18cde1
	ldr      r0, [r5, #4]             ; 020B47AC 040095e5
	str      r8, [sp, #0x80]          ; 020B47B0 80808de5
	str      r7, [sp, #0x7c]          ; 020B47B4 7c708de5
	strh     r3, [sp, #0x84]          ; 020B47B8 b438cde1
	strh     r6, [sp, #0x86]          ; 020B47BC b668cde1
	strh     r2, [sp, #0x88]          ; 020B47C0 b828cde1
	ldr      r0, [r0, #0x1c]          ; 020B47C4 1c0090e5
	add      r1, sp, #0x64            ; 020B47C8 64108de2
	add      r0, r0, #0x17c           ; 020B47CC 5f0f80e2
	bl       Thunk_02088E5C           ; 020B47D0 a151ffeb
	ldr      r0, [r5, #4]             ; 020B47D4 040095e5
	mov      r1, #1                   ; 020B47D8 0110a0e3
	ldr      r0, [r0, #0x1c]          ; 020B47DC 1c0090e5
	add      r0, r0, #0x100           ; 020B47E0 010c80e2
	strh     r1, [r0, #0xce]          ; 020B47E4 be1cc0e1
.loc_020B47E8:
	ldr      r0, [r4, #4]             ; 020B47E8 040094e5
	mov      r5, #0                   ; 020B47EC 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 020B47F0 1c0090e5
	mvn      r3, #0                   ; 020B47F4 0030e0e3
	add      r0, r0, #0x100           ; 020B47F8 010c80e2
	strh     r5, [r0, #0xd4]          ; 020B47FC b45dc0e1
.loc_020B4800:
	ldr      r1, [r4, #4]             ; 020B4800 041094e5
	add      r0, r5, #1               ; 020B4804 010085e2
	ldr      r2, [r1, #0x1c]          ; 020B4808 1c2091e5
	lsl      r1, r0, #0x10            ; 020B480C 0018a0e1
	add      r0, r2, r5, lsl #1       ; 020B4810 850082e0
	add      r0, r0, #0x100           ; 020B4814 010c80e2
	asr      r5, r1, #0x10            ; 020B4818 4158a0e1
	strh     r3, [r0, #0xdc]          ; 020B481C bc3dc0e1
	cmp      r5, #4                   ; 020B4820 040055e3
	blt      .loc_020B4800            ; 020B4824 f5ffffba
	mov      r0, #0                   ; 020B4828 0000a0e3
.loc_020B482C:
	ldr      r1, [r4, #4]             ; 020B482C 041094e5
	ldr      r2, [r1, #0x1c]          ; 020B4830 1c2091e5
	add      r1, r2, r0, lsl #1       ; 020B4834 801082e0
	ldrsh    r1, [r1, #0x12]          ; 020B4838 f211d1e1
	cmp      r1, #0                   ; 020B483C 000051e3
	blt      .loc_020B486C            ; 020B4840 090000ba
	add      r1, r2, #0x100           ; 020B4844 011c82e2
	ldrsh    r2, [r1, #0xd4]          ; 020B4848 f42dd1e1
	add      r2, r2, #1               ; 020B484C 012082e2
	strh     r2, [r1, #0xd4]          ; 020B4850 b42dc1e1
	ldr      r1, [r4, #4]             ; 020B4854 041094e5
	ldr      r1, [r1, #0x1c]          ; 020B4858 1c1091e5
	add      r1, r1, r0, lsl #1       ; 020B485C 801081e0
	ldrsh    r2, [r1, #0x12]          ; 020B4860 f221d1e1
	add      r1, r1, #0x100           ; 020B4864 011c81e2
	strh     r2, [r1, #0xdc]          ; 020B4868 bc2dc1e1
.loc_020B486C:
	add      r0, r0, #1               ; 020B486C 010080e2
	lsl      r0, r0, #0x10            ; 020B4870 0008a0e1
	asr      r0, r0, #0x10            ; 020B4874 4008a0e1
	cmp      r0, #4                   ; 020B4878 040050e3
	blt      .loc_020B482C            ; 020B487C eaffffba
	bl       Sub_020B4D08             ; 020B4880 200100eb
	ldr      r0, [r4, #4]             ; 020B4884 040094e5
	mov      r5, #0                   ; 020B4888 0050a0e3
	ldr      r0, [r0, #0x1c]          ; 020B488C 1c0090e5
	mov      sl, #0                   ; 020B4890 00a0a0e3
	ldr      r0, [r0]                 ; 020B4894 000090e5
	cmp      r0, #1                   ; 020B4898 010050e3
	mov      r0, #0x61                ; 020B489C 6100a0e3
	str      r0, [sp, #0x94]          ; 020B48A0 94008de5
	ldr      r1, [r4, #4]             ; 020B48A4 041094e5
	moveq    r5, #1                   ; 020B48A8 0150a003
	ldr      r0, [r1, #0x1c]          ; 020B48AC 1c0091e5
	ldr      r0, [r0, #4]             ; 020B48B0 040090e5
	strb     r0, [sp, #0xad]          ; 020B48B4 ad00cde5
	ldr      r0, [r1, #0x1c]          ; 020B48B8 1c0091e5
	ldrsh    r0, [r0, #0xc]           ; 020B48BC fc00d0e1
	strb     r0, [sp, #0xac]          ; 020B48C0 ac00cde5
	ldr      r2, [r1, #0x1c]          ; 020B48C4 1c2091e5
	add      r0, r2, #0x100           ; 020B48C8 010c82e2
	ldrsh    r0, [r0, #0xd4]          ; 020B48CC f40dd0e1
	cmp      r0, #0                   ; 020B48D0 000050e3
	ble      .loc_020B4A50            ; 020B48D4 5d0000da
	mov      r0, sl                   ; 020B48D8 0a00a0e1
	orr      r0, r0, #1               ; 020B48DC 010080e3
	str      r0, [sp, #0xc]           ; 020B48E0 0c008de5
.loc_020B48E4:
	add      r0, r2, sl, lsl #1       ; 020B48E4 8a0082e0
	add      r0, r0, #0x100           ; 020B48E8 010c80e2
	ldrsh    r0, [r0, #0xdc]          ; 020B48EC fc0dd0e1
	bl       SkillGetRecord           ; 020B48F0 ccdfffeb
	mov      r7, r0                   ; 020B48F4 0070a0e1
	ldr      r0, [r7]                 ; 020B48F8 000097e5
	mov      r6, #0                   ; 020B48FC 0060a0e3
	ldrh     r1, [r0, #0xe]           ; 020B4900 be10d0e1
	add      sb, sl, #2               ; 020B4904 02908ae2
	lsl      r1, r1, #0x10            ; 020B4908 0118a0e1
	lsrs     r1, r1, #0x1f            ; 020B490C a11fb0e1
	ldrh     r1, [r0, #0xe]           ; 020B4910 be10d0e1
	ldrne    r6, [sp, #0xc]           ; 020B4914 0c609d15
	lsl      r1, r1, #0x11            ; 020B4918 8118a0e1
	lsrs     r1, r1, #0x1f            ; 020B491C a11fb0e1
	ldrh     r1, [r0, #0xe]           ; 020B4920 be10d0e1
	orrne    r6, r6, #2               ; 020B4924 02608613
	lsl      r1, r1, #0x12            ; 020B4928 0119a0e1
	lsrs     r1, r1, #0x1f            ; 020B492C a11fb0e1
	ldrh     r1, [r0, #0xe]           ; 020B4930 be10d0e1
	orrne    r6, r6, #4               ; 020B4934 04608613
	lsl      r1, r1, #0x13            ; 020B4938 8119a0e1
	lsrs     r1, r1, #0x1f            ; 020B493C a11fb0e1
	ldrh     r1, [r0, #0xe]           ; 020B4940 be10d0e1
	orrne    r6, r6, #8               ; 020B4944 08608613
	lsl      r1, r1, #0x14            ; 020B4948 011aa0e1
	lsrs     r1, r1, #0x1f            ; 020B494C a11fb0e1
	ldrh     r1, [r0, #0xe]           ; 020B4950 be10d0e1
	mov      r0, #0x18                ; 020B4954 1800a0e3
	mul      r8, sl, r0               ; 020B4958 9a0008e0
	lsl      r0, r1, #0x18            ; 020B495C 010ca0e1
	lsr      r0, r0, #0x1c            ; 020B4960 200ea0e1
	and      fp, r0, #0xff            ; 020B4964 ffb000e2
	mov      r0, #0xa4                ; 020B4968 a400a0e3
	str      r0, [sp, #0x98]          ; 020B496C 98008de5
	add      r0, r8, #0x40            ; 020B4970 400088e2
	str      r0, [sp, #0x9c]          ; 020B4974 9c008de5
	ldr      r0, [r4, #4]             ; 020B4978 040094e5
	ldr      r1, [pc, #0x37c]         ; 020B497C 7c139fe5
	ldr      r2, [r0, #0x1c]          ; 020B4980 1c2090e5
	mov      r0, #0                   ; 020B4984 0000a0e3
	str      r0, [sp]                 ; 020B4988 00008de5
	add      r0, sp, #0x94            ; 020B498C 94008de2
	str      r0, [sp, #4]             ; 020B4990 04008de5
	ldrsh    r3, [r2, #0xa]           ; 020B4994 fa30d2e1
	add      r0, r2, #0x1c            ; 020B4998 1c0082e2
	add      r0, r0, sl, lsl #2       ; 020B499C 0a0180e0
	add      r3, sb, r3               ; 020B49A0 033089e0
	mov      r2, r5                   ; 020B49A4 0520a0e1
	and      r3, r3, #0xff            ; 020B49A8 ff3003e2
	orrne    r6, r6, #0x10            ; 020B49AC 10608613
	bl       Sub_020CA7D4             ; 020B49B0 875700eb
	add      r0, r8, #0x50            ; 020B49B4 500088e2
	str      r0, [sp, #0x9c]          ; 020B49B8 9c008de5
	mov      r0, #0x18                ; 020B49BC 1800a0e3
	str      r0, [sp, #0x98]          ; 020B49C0 98008de5
	ldr      r0, [r4, #4]             ; 020B49C4 040094e5
	add      r8, sl, #4               ; 020B49C8 04808ae2
	ldr      r1, [r0, #0x1c]          ; 020B49CC 1c1090e5
	mov      r0, #0                   ; 020B49D0 0000a0e3
	str      r0, [sp]                 ; 020B49D4 00008de5
	add      r0, sp, #0x94            ; 020B49D8 94008de2
	str      r0, [sp, #4]             ; 020B49DC 04008de5
	ldr      r3, [r7]                 ; 020B49E0 003097e5
	add      r0, r1, #0x1c            ; 020B49E4 1c0081e2
	ldrsb    r7, [r3, #4]             ; 020B49E8 d470d3e1
	ldrsh    r3, [r1, #0xa]           ; 020B49EC fa30d1e1
	add      r1, sp, #0x1c            ; 020B49F0 1c108de2
	ldr      r1, [r1, r7, lsl #2]     ; 020B49F4 071191e7
	add      r3, r3, #1               ; 020B49F8 013083e2
	mov      r2, r5                   ; 020B49FC 0520a0e1
	add      r0, r0, r8, lsl #2       ; 020B4A00 080180e0
	and      r3, r3, #0xff            ; 020B4A04 ff3003e2
	bl       Sub_020CA7D4             ; 020B4A08 715700eb
	ldr      r0, [r4, #4]             ; 020B4A0C 040094e5
	mov      r2, r6                   ; 020B4A10 0620a0e1
	ldr      r1, [r0, #0x1c]          ; 020B4A14 1c1090e5
	mov      r3, fp                   ; 020B4A18 0b30a0e1
	ldr      r0, [r1]                 ; 020B4A1C 000091e5
	ldrsh    r1, [r1, #0xa]           ; 020B4A20 fa10d1e1
	add      r1, sb, r1               ; 020B4A24 011089e0
	bl       Sub_020CA6B4             ; 020B4A28 215700eb
	ldr      r1, [r4, #4]             ; 020B4A2C 041094e5
	add      r0, sl, #1               ; 020B4A30 01008ae2
	ldr      r2, [r1, #0x1c]          ; 020B4A34 1c2091e5
	lsl      r0, r0, #0x10            ; 020B4A38 0008a0e1
	add      r1, r2, #0x100           ; 020B4A3C 011c82e2
	ldrsh    r1, [r1, #0xd4]          ; 020B4A40 f41dd1e1
	asr      sl, r0, #0x10            ; 020B4A44 40a8a0e1
	cmp      r1, r0, asr #16          ; 020B4A48 400851e1
	bgt      .loc_020B48E4            ; 020B4A4C a4ffffca
.loc_020B4A50:
	add      r0, r2, #0x100           ; 020B4A50 010c82e2
	ldrsh    r1, [r0, #0xcc]          ; 020B4A54 fc1cd0e1
	add      r1, r1, #1               ; 020B4A58 011081e2
	strh     r1, [r0, #0xcc]          ; 020B4A5C bc1cc0e1
	b        .loc_020B4C10            ; 020B4A60 6a0000ea
.loc_020B4A64:
	cmp      r0, #2                   ; 020B4A64 020050e3
	bne      .loc_020B4C10            ; 020B4A68 6800001a
	strh     r6, [r4]                 ; 020B4A6C b060c4e1
	ldr      r2, [r1, #0x1c]          ; 020B4A70 1c2091e5
	mov      r7, r5                   ; 020B4A74 0570a0e1
	add      r0, r2, #0x100           ; 020B4A78 010c82e2
	ldrsh    r0, [r0, #0xda]          ; 020B4A7C fa0dd0e1
	cmp      r0, #0                   ; 020B4A80 000050e3
	beq      .loc_020B4BE0            ; 020B4A84 5500000a
	add      sl, sp, #0x34            ; 020B4A88 34a08de2
	mov      sb, #3                   ; 020B4A8C 0390a0e3
	mov      r0, sl                   ; 020B4A90 0a00a0e1
	mov      r1, sb                   ; 020B4A94 0910a0e1
	ldrsh    r8, [r2, #0xe]           ; 020B4A98 fe80d2e1
	bl       Sub_020CA4BC             ; 020B4A9C 865600eb
	mov      r6, r0                   ; 020B4AA0 0060a0e1
	mov      r0, sl                   ; 020B4AA4 0a00a0e1
	mov      r1, r5                   ; 020B4AA8 0510a0e1
	bl       Sub_020CA4BC             ; 020B4AAC 825600eb
	sub      r0, sb, #4               ; 020B4AB0 040049e2
	cmp      r6, r0                   ; 020B4AB4 000056e1
	beq      .loc_020B4B28            ; 020B4AB8 1a00000a
	cmp      r6, #4                   ; 020B4ABC 040056e3
	addeq    r0, r5, #1               ; 020B4AC0 01008502
	lsleq    r0, r0, #0x10            ; 020B4AC4 0008a001
	asreq    r5, r0, #0x10            ; 020B4AC8 4058a001
	beq      .loc_020B4B28            ; 020B4ACC 1500000a
	ldr      r0, [r4, #4]             ; 020B4AD0 040094e5
	ldr      r1, [r0, #0x1c]          ; 020B4AD4 1c1090e5
	ldrsh    r0, [r1, #0xe]           ; 020B4AD8 fe00d1e1
	cmp      r6, r0                   ; 020B4ADC 000056e1
	addeq    r0, r5, #1               ; 020B4AE0 01008502
	lsleq    r0, r0, #0x10            ; 020B4AE4 0008a001
	asreq    r7, r0, #0x10            ; 020B4AE8 4078a001
	beq      .loc_020B4B28            ; 020B4AEC 0d00000a
	add      r0, r1, #0x100           ; 020B4AF0 010c81e2
	ldrsh    r0, [r0, #0xd4]          ; 020B4AF4 f40dd0e1
	cmp      r6, r0                   ; 020B4AF8 000056e1
	bge      .loc_020B4B28            ; 020B4AFC 090000aa
	strh     r6, [r1, #0xe]           ; 020B4B00 be60c1e1
	ldr      r0, [r4, #4]             ; 020B4B04 040094e5
	ldr      r0, [r0, #0x1c]          ; 020B4B08 1c0090e5
	ldrsh    r0, [r0, #0xe]           ; 020B4B0C fe00d0e1
	cmp      r8, r0                   ; 020B4B10 000058e1
	beq      .loc_020B4B28            ; 020B4B14 0300000a
	mov      r0, r5                   ; 020B4B18 0500a0e1
	bl       SoundEffectStop          ; 020B4B1C ee5dffeb
	mov      r0, r5                   ; 020B4B20 0500a0e1
	bl       SoundEffectPlay          ; 020B4B24 aa5dffeb
.loc_020B4B28:
	bl       Thunk_0207A3E0           ; 020B4B28 2c16ffeb
	tst      r0, #0x40                ; 020B4B2C 400010e3
	beq      .loc_020B4B7C            ; 020B4B30 1100000a
	ldr      r0, [r4, #4]             ; 020B4B34 040094e5
	ldr      r1, [r0, #0x1c]          ; 020B4B38 1c1090e5
	ldrsh    r0, [r1, #0xe]           ; 020B4B3C fe00d1e1
	cmp      r0, #0                   ; 020B4B40 000050e3
	beq      .loc_020B4BE0            ; 020B4B44 2500000a
	sub      r0, r0, #1               ; 020B4B48 010040e2
	strh     r0, [r1, #0xe]           ; 020B4B4C be00c1e1
.loc_020B4B50:
	ldr      r0, [r4, #4]             ; 020B4B50 040094e5
	ldr      r1, [r0, #0x1c]          ; 020B4B54 1c1090e5
	mov      r0, #0                   ; 020B4B58 0000a0e3
	add      r1, r1, #0x100           ; 020B4B5C 011c81e2
	ldrsh    r2, [r1, #0xd8]          ; 020B4B60 f82dd1e1
	add      r2, r2, #1               ; 020B4B64 012082e2
	strh     r2, [r1, #0xd8]          ; 020B4B68 b82dc1e1
	bl       SoundEffectStop          ; 020B4B6C da5dffeb
	mov      r0, #0                   ; 020B4B70 0000a0e3
	bl       SoundEffectPlay          ; 020B4B74 965dffeb
	b        .loc_020B4BE0            ; 020B4B78 180000ea
.loc_020B4B7C:
	bl       Thunk_0207A3E0           ; 020B4B7C 1716ffeb
	tst      r0, #0x80                ; 020B4B80 800010e3
	beq      .loc_020B4BB4            ; 020B4B84 0a00000a
	ldr      r0, [r4, #4]             ; 020B4B88 040094e5
	ldr      r2, [r0, #0x1c]          ; 020B4B8C 1c2090e5
	add      r0, r2, #0x100           ; 020B4B90 010c82e2
	ldrsh    r0, [r0, #0xd4]          ; 020B4B94 f40dd0e1
	ldrsh    r1, [r2, #0xe]           ; 020B4B98 fe10d2e1
	sub      r0, r0, #1               ; 020B4B9C 010040e2
	cmp      r1, r0                   ; 020B4BA0 000051e1
	bge      .loc_020B4BE0            ; 020B4BA4 0d0000aa
	add      r0, r1, #1               ; 020B4BA8 010081e2
	strh     r0, [r2, #0xe]           ; 020B4BAC be00c2e1
	b        .loc_020B4B50            ; 020B4BB0 e6ffffea
.loc_020B4BB4:
	bl       PadGetPressed            ; 020B4BB4 0116ffeb
	tst      r0, #1                   ; 020B4BB8 010010e3
	addne    r0, r7, #1               ; 020B4BBC 01008712
	lslne    r0, r0, #0x10            ; 020B4BC0 0008a011
	asrne    r7, r0, #0x10            ; 020B4BC4 4078a011
	bne      .loc_020B4BE0            ; 020B4BC8 0400001a
	bl       PadGetPressed            ; 020B4BCC fb15ffeb
	tst      r0, #2                   ; 020B4BD0 020010e3
	addne    r0, r5, #1               ; 020B4BD4 01008512
	lslne    r0, r0, #0x10            ; 020B4BD8 0008a011
	asrne    r5, r0, #0x10            ; 020B4BDC 4058a011
.loc_020B4BE0:
	cmp      r7, #0                   ; 020B4BE0 000057e3
	beq      .loc_020B4BF8            ; 020B4BE4 0300000a
	mov      r0, #1                   ; 020B4BE8 0100a0e3
	bl       SoundEffectPlay          ; 020B4BEC 785dffeb
	mov      r0, #2                   ; 020B4BF0 0200a0e3
	b        .loc_020B4C0C            ; 020B4BF4 040000ea
.loc_020B4BF8:
	cmp      r5, #0                   ; 020B4BF8 000055e3
	beq      .loc_020B4C10            ; 020B4BFC 0300000a
	mov      r0, #2                   ; 020B4C00 0200a0e3
	bl       SoundEffectPlay          ; 020B4C04 725dffeb
	mov      r0, #3                   ; 020B4C08 0300a0e3
.loc_020B4C0C:
	strh     r0, [r4]                 ; 020B4C0C b000c4e1
.loc_020B4C10:
	ldr      r4, [pc, #0xdc]          ; 020B4C10 dc409fe5
	mov      r7, #1                   ; 020B4C14 0170a0e3
	ldr      r0, [r4, #4]             ; 020B4C18 040094e5
	mov      r8, #0                   ; 020B4C1C 0080a0e3
	ldr      r0, [r0, #0x1c]          ; 020B4C20 1c0090e5
	add      r0, r0, #0x100           ; 020B4C24 010c80e2
	ldrsh    r1, [r0, #0xd2]          ; 020B4C28 f21dd0e1
	add      r1, r1, #1               ; 020B4C2C 011081e2
	strh     r1, [r0, #0xd2]          ; 020B4C30 b21dc0e1
	ldr      r0, [r4, #4]             ; 020B4C34 040094e5
	ldr      r0, [r0, #0x1c]          ; 020B4C38 1c0090e5
	add      r1, r0, #0x100           ; 020B4C3C 011c80e2
	ldrsh    r1, [r1, #0xd2]          ; 020B4C40 f21dd1e1
	asr      r1, r1, #1               ; 020B4C44 c110a0e1
	and      r2, r1, #0xf             ; 020B4C48 0f2001e2
	tst      r1, #0x10                ; 020B4C4C 100011e3
	rsbne    r1, r2, #0xf             ; 020B4C50 0f106212
	lslne    r1, r1, #0x10            ; 020B4C54 0118a011
	asrne    r2, r1, #0x10            ; 020B4C58 4128a011
	add      r1, r0, #0x100           ; 020B4C5C 011c80e2
	ldrsh    r1, [r1, #0xd4]          ; 020B4C60 f41dd1e1
	cmp      r1, #0                   ; 020B4C64 000051e3
	addle    sp, sp, #0xb8            ; 020B4C68 b8d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B4C6C f88fbdd8
	add      r1, r2, #0xf             ; 020B4C70 0f1082e2
	orr      r1, r1, r1, lsl #5       ; 020B4C74 811281e1
	orr      r1, r1, #0x7c00          ; 020B4C78 1f1b81e3
	lsl      r1, r1, #0x10            ; 020B4C7C 0118a0e1
	ldr      r5, [pc, #0x7c]          ; 020B4C80 7c509fe5
	lsr      r6, r1, #0x10            ; 020B4C84 2168a0e1
.loc_020B4C88:
	ldrsh    r1, [r0, #0xe]           ; 020B4C88 fe10d0e1
	mov      r2, r7                   ; 020B4C8C 0720a0e1
	cmp      r8, r1                   ; 020B4C90 010058e1
	ldrsh    r1, [r0, #8]             ; 020B4C94 f810d0e1
	ldr      r0, [r0]                 ; 020B4C98 000090e5
	add      r1, r1, #1               ; 020B4C9C 011081e2
	bne      .loc_020B4CB4            ; 020B4CA0 0300001a
	lsl      r1, r1, #0x14            ; 020B4CA4 011aa0e1
	add      r1, r8, r1, lsr #16      ; 020B4CA8 211888e0
	mov      r3, r6                   ; 020B4CAC 0630a0e1
	b        .loc_020B4CC0            ; 020B4CB0 020000ea
.loc_020B4CB4:
	lsl      r1, r1, #0x14            ; 020B4CB4 011aa0e1
	add      r1, r8, r1, lsr #16      ; 020B4CB8 211888e0
	mov      r3, r5                   ; 020B4CBC 0530a0e1
.loc_020B4CC0:
	add      r1, r1, #1               ; 020B4CC0 011081e2
	bl       Sub_0207EF80             ; 020B4CC4 ad28ffeb
	ldr      r0, [r4, #4]             ; 020B4CC8 040094e5
	add      r1, r8, #1               ; 020B4CCC 011088e2
	ldr      r0, [r0, #0x1c]          ; 020B4CD0 1c0090e5
	lsl      r1, r1, #0x10            ; 020B4CD4 0118a0e1
	add      r2, r0, #0x100           ; 020B4CD8 012c80e2
	ldrsh    r2, [r2, #0xd4]          ; 020B4CDC f42dd2e1
	asr      r8, r1, #0x10            ; 020B4CE0 4188a0e1
	cmp      r2, r1, asr #16          ; 020B4CE4 410852e1
	bgt      .loc_020B4C88            ; 020B4CE8 e6ffffca
	add      sp, sp, #0xb8            ; 020B4CEC b8d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B4CF0 f88fbde8
	.word    0x0223A7F0          ; 020B4CF4
	.word    0x0213F7D0          ; 020B4CF8
	.word    0x0213F7B8          ; 020B4CFC
	.word    0x000006E8          ; 020B4D00
	.word    0x00007DC0          ; 020B4D04


Sub_020B4D08::
; Uses multiply instructions
; Contains a loop
; arm at 0x020B4D08, 0x264 bytes
; calls: SkillGetRecord, MsgGetStringBank7, CanvasDrawText, CanvasUpload, NumberToText, MsgCopyStringPack1
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B4D08 f04f2de9
	sub      sp, sp, #0x2c            ; 020B4D0C 2cd04de2
	ldr      r4, [pc, #0x250]         ; 020B4D10 50429fe5
	mov      r5, #0                   ; 020B4D14 0050a0e3
	ldr      r0, [r4, #4]             ; 020B4D18 040094e5
	mov      sb, r5                   ; 020B4D1C 0590a0e1
	ldr      r2, [r0, #0x1c]          ; 020B4D20 1c2090e5
	add      r0, r2, #0x100           ; 020B4D24 010c82e2
	ldrsh    r0, [r0, #0xd4]          ; 020B4D28 f40dd0e1
	cmp      r0, #0                   ; 020B4D2C 000050e3
	ble      .loc_020B4E48            ; 020B4D30 440000da
	mvn      r6, #0                   ; 020B4D34 0060e0e3
	add      fp, sp, #0x1c            ; 020B4D38 1cb08de2
.loc_020B4D3C:
	add      r0, r2, sb, lsl #1       ; 020B4D3C 890082e0
	add      r0, r0, #0x100           ; 020B4D40 010c80e2
	ldrsh    r0, [r0, #0xdc]          ; 020B4D44 fc0dd0e1
	bl       SkillGetRecord           ; 020B4D48 b6deffeb
	mov      r8, r0                   ; 020B4D4C 0080a0e1
	ldr      r0, [r8]                 ; 020B4D50 000098e5
	ldrsh    r0, [r0, #0x1a]          ; 020B4D54 fa01d0e1
	bl       MsgGetStringBank7        ; 020B4D58 c54501eb
	mov      r1, #0x50                ; 020B4D5C 5010a0e3
	mul      sl, sb, r1               ; 020B4D60 99010ae0
	ldr      r2, [r4, #4]             ; 020B4D64 042094e5
	mov      r1, #0x10                ; 020B4D68 1010a0e3
	ldr      r3, [r2, #0x1c]          ; 020B4D6C 1c3092e5
	mov      r2, r5                   ; 020B4D70 0520a0e1
	add      r7, r3, #0x3c            ; 020B4D74 3c7083e2
	str      r6, [sp]                 ; 020B4D78 00608de5
	str      r0, [sp, #4]             ; 020B4D7C 04008de5
	add      r0, r7, sl               ; 020B4D80 0a0087e0
	mov      r3, r5                   ; 020B4D84 0530a0e1
	bl       CanvasDrawText           ; 020B4D88 3b51ffeb
	add      r0, r7, sl               ; 020B4D8C 0a0087e0
	bl       CanvasUpload             ; 020B4D90 4351ffeb
	str      r5, [sp]                 ; 020B4D94 00508de5
	ldr      r0, [r8]                 ; 020B4D98 000098e5
	mov      r2, #4                   ; 020B4D9C 0420a0e3
	ldrsh    r0, [r0, #8]             ; 020B4DA0 f800d0e1
	mov      r3, fp                   ; 020B4DA4 0b30a0e1
	asr      r1, r0, #0x1f            ; 020B4DA8 c01fa0e1
	bl       NumberToText             ; 020B4DAC 01c1ffeb
	ldr      r0, [r4, #4]             ; 020B4DB0 040094e5
	mov      r1, #0x68                ; 020B4DB4 6810a0e3
	ldr      r0, [r0, #0x1c]          ; 020B4DB8 1c0090e5
	mov      r2, r5                   ; 020B4DBC 0520a0e1
	add      r7, r0, #0x3c            ; 020B4DC0 3c7080e2
	stm      sp, {r6, fp}             ; 020B4DC4 40088de8
	add      r0, r7, sl               ; 020B4DC8 0a0087e0
	mov      r3, r5                   ; 020B4DCC 0530a0e1
	bl       CanvasDrawText           ; 020B4DD0 2951ffeb
	add      r0, r7, sl               ; 020B4DD4 0a0087e0
	bl       CanvasUpload             ; 020B4DD8 3151ffeb
	str      r5, [sp]                 ; 020B4DDC 00508de5
	ldr      r0, [r8]                 ; 020B4DE0 000098e5
	mov      r2, #3                   ; 020B4DE4 0320a0e3
	ldrsh    r0, [r0, #2]             ; 020B4DE8 f200d0e1
	mov      r3, fp                   ; 020B4DEC 0b30a0e1
	asr      r1, r0, #0x1f            ; 020B4DF0 c01fa0e1
	bl       NumberToText             ; 020B4DF4 efc0ffeb
	ldr      r0, [r4, #4]             ; 020B4DF8 040094e5
	mov      r1, #0xc0                ; 020B4DFC c010a0e3
	ldr      r0, [r0, #0x1c]          ; 020B4E00 1c0090e5
	mov      r2, r5                   ; 020B4E04 0520a0e1
	add      r7, r0, #0x3c            ; 020B4E08 3c7080e2
	stm      sp, {r6, fp}             ; 020B4E0C 40088de8
	add      r0, r7, sl               ; 020B4E10 0a0087e0
	mov      r3, r5                   ; 020B4E14 0530a0e1
	bl       CanvasDrawText           ; 020B4E18 1751ffeb
	add      r0, r7, sl               ; 020B4E1C 0a0087e0
	bl       CanvasUpload             ; 020B4E20 1f51ffeb
	ldr      r1, [r4, #4]             ; 020B4E24 041094e5
	add      r0, sb, #1               ; 020B4E28 010089e2
	ldr      r2, [r1, #0x1c]          ; 020B4E2C 1c2091e5
	lsl      r0, r0, #0x10            ; 020B4E30 0008a0e1
	add      r1, r2, #0x100           ; 020B4E34 011c82e2
	ldrsh    r1, [r1, #0xd4]          ; 020B4E38 f41dd1e1
	asr      sb, r0, #0x10            ; 020B4E3C 4098a0e1
	cmp      r1, r0, asr #16          ; 020B4E40 400851e1
	bgt      .loc_020B4D3C            ; 020B4E44 bcffffca
.loc_020B4E48:
	ldrsh    r0, [r2, #0x10]          ; 020B4E48 f001d2e1
	add      r7, sp, #8               ; 020B4E4C 08708de2
	mov      r5, #7                   ; 020B4E50 0750a0e3
	mov      r4, #0                   ; 020B4E54 0040a0e3
	cmp      r0, #0                   ; 020B4E58 000050e3
	mov      r1, r7                   ; 020B4E5C 0710a0e1
	mov      r2, r5                   ; 020B4E60 0520a0e1
	beq      .loc_020B4E70            ; 020B4E64 0100000a
	mov      r0, #0x45                ; 020B4E68 4500a0e3
	b        .loc_020B4E74            ; 020B4E6C 000000ea
.loc_020B4E70:
	mov      r0, #0x46                ; 020B4E70 4600a0e3
.loc_020B4E74:
	bl       MsgCopyStringPack1       ; 020B4E74 be5900eb
	ldr      r0, [pc, #0xe8]          ; 020B4E78 e8009fe5
	mov      r1, r4                   ; 020B4E7C 0410a0e1
	ldr      r0, [r0, #4]             ; 020B4E80 040090e5
	sub      r5, r5, #8               ; 020B4E84 085045e2
	ldr      r6, [r0, #0x1c]          ; 020B4E88 1c6090e5
	mov      r2, r1                   ; 020B4E8C 0120a0e1
	mov      r3, r1                   ; 020B4E90 0130a0e1
	add      r0, r6, #0x17c           ; 020B4E94 5f0f86e2
	stm      sp, {r5, r7}             ; 020B4E98 a0008de8
	bl       CanvasDrawText           ; 020B4E9C f650ffeb
	add      r0, r6, #0x17c           ; 020B4EA0 5f0f86e2
	bl       CanvasUpload             ; 020B4EA4 fe50ffeb
	add      r7, sp, #8               ; 020B4EA8 08708de2
	mov      r6, #7                   ; 020B4EAC 0760a0e3
	mov      r1, r7                   ; 020B4EB0 0710a0e1
	mov      r2, r6                   ; 020B4EB4 0620a0e1
	mov      r0, #0x47                ; 020B4EB8 4700a0e3
	bl       MsgCopyStringPack1       ; 020B4EBC ac5900eb
	ldr      r8, [pc, #0xa0]          ; 020B4EC0 a0809fe5
	sub      r5, r6, #8               ; 020B4EC4 085046e2
	ldr      r0, [r8, #4]             ; 020B4EC8 040098e5
	mov      r2, r4                   ; 020B4ECC 0420a0e1
	ldr      sb, [r0, #0x1c]          ; 020B4ED0 1c9090e5
	mov      r3, r4                   ; 020B4ED4 0430a0e1
	add      r0, sb, #0x17c           ; 020B4ED8 5f0f89e2
	mov      r1, #0x68                ; 020B4EDC 6810a0e3
	stm      sp, {r5, r7}             ; 020B4EE0 a0008de8
	bl       CanvasDrawText           ; 020B4EE4 e450ffeb
	add      r0, sb, #0x17c           ; 020B4EE8 5f0f89e2
	bl       CanvasUpload             ; 020B4EEC ec50ffeb
	mov      r0, #0x48                ; 020B4EF0 4800a0e3
	mov      r1, r7                   ; 020B4EF4 0710a0e1
	mov      r2, r6                   ; 020B4EF8 0620a0e1
	bl       MsgCopyStringPack1       ; 020B4EFC 9c5900eb
	ldr      r0, [r8, #4]             ; 020B4F00 040098e5
	mov      r1, #0x90                ; 020B4F04 9010a0e3
	ldr      sb, [r0, #0x1c]          ; 020B4F08 1c9090e5
	mov      r2, r4                   ; 020B4F0C 0420a0e1
	add      r0, sb, #0x17c           ; 020B4F10 5f0f89e2
	mov      r3, r4                   ; 020B4F14 0430a0e1
	stm      sp, {r5, r7}             ; 020B4F18 a0008de8
	bl       CanvasDrawText           ; 020B4F1C d650ffeb
	add      r0, sb, #0x17c           ; 020B4F20 5f0f89e2
	bl       CanvasUpload             ; 020B4F24 de50ffeb
	mov      r2, r6                   ; 020B4F28 0620a0e1
	mov      r0, #0x49                ; 020B4F2C 4900a0e3
	mov      r1, r7                   ; 020B4F30 0710a0e1
	bl       MsgCopyStringPack1       ; 020B4F34 8e5900eb
	ldr      r0, [r8, #4]             ; 020B4F38 040098e5
	mov      r1, #0xc0                ; 020B4F3C c010a0e3
	ldr      r6, [r0, #0x1c]          ; 020B4F40 1c6090e5
	mov      r2, r4                   ; 020B4F44 0420a0e1
	mov      r3, r4                   ; 020B4F48 0430a0e1
	add      r0, r6, #0x17c           ; 020B4F4C 5f0f86e2
	stm      sp, {r5, r7}             ; 020B4F50 a0008de8
	bl       CanvasDrawText           ; 020B4F54 c850ffeb
	add      r0, r6, #0x17c           ; 020B4F58 5f0f86e2
	bl       CanvasUpload             ; 020B4F5C d050ffeb
	add      sp, sp, #0x2c            ; 020B4F60 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B4F64 f08fbde8
	.word    0x0223A7F0          ; 020B4F68


Sub_020B4F6C::
; Leaf function (calls nothing)
; arm at 0x020B4F6C, 0x18 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020B4F6C 08402de9
	; ptr 0x02159C44
	ldr      r1, [pc, #8]             ; 020B4F70 08109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020B4F74 000191e7
	blx      r0                       ; 020B4F78 30ff2fe1
	pop      {r3, pc}                 ; 020B4F7C 0880bde8
	.word    0x02159C44          ; 020B4F80


Sub_020B4F84::
; Contains a loop
; arm at 0x020B4F84, 0x39C bytes
; calls: MsgAllocSlot, HeapAlloc, AllocCountInc, Sub_020AC530, Sub_02080E98, Sub_02080EAC, Sub_020AC4E4, Sub_020B7EE0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B4F84 f8402de9
	sub      sp, sp, #8               ; 020B4F88 08d04de2
	ldr      r4, [pc, #0x378]         ; 020B4F8C 78439fe5
	mov      r0, #0x16                ; 020B4F90 1600a0e3
	mov      r5, #0                   ; 020B4F94 0050a0e3
	str      r0, [r4, #0x80]          ; 020B4F98 800084e5
	str      r5, [r4, #0x88]          ; 020B4F9C 885084e5
	strh     r5, [r4, #0x8c]          ; 020B4FA0 bc58c4e1
	strh     r5, [r4, #0x8e]          ; 020B4FA4 be58c4e1
	strh     r5, [r4, #0x90]          ; 020B4FA8 b059c4e1
	strh     r5, [r4, #0x92]          ; 020B4FAC b259c4e1
	strh     r5, [r4, #0x94]          ; 020B4FB0 b459c4e1
	strh     r5, [r4, #0x96]          ; 020B4FB4 b659c4e1
	strh     r5, [r4, #0x98]          ; 020B4FB8 b859c4e1
	strh     r5, [r4, #0x9a]          ; 020B4FBC ba59c4e1
	sub      r0, r5, #1               ; 020B4FC0 010045e2
	strh     r0, [r4, #0x9c]          ; 020B4FC4 bc09c4e1
	bl       MsgAllocSlot             ; 020B4FC8 7ec2ffeb
	strh     r0, [r4, #0x9e]          ; 020B4FCC be09c4e1
	mov      r2, r5                   ; 020B4FD0 0520a0e1
.loc_020B4FD4:
	add      r0, r5, #1               ; 020B4FD4 010085e2
	lsl      r0, r0, #0x10            ; 020B4FD8 0008a0e1
	add      r1, r4, r5, lsl #1       ; 020B4FDC 851084e0
	asr      r5, r0, #0x10            ; 020B4FE0 4058a0e1
	strh     r2, [r1, #0xa8]          ; 020B4FE4 b82ac1e1
	cmp      r5, #0xe                 ; 020B4FE8 0e0055e3
	blt      .loc_020B4FD4            ; 020B4FEC f8ffffba
	mov      r5, #0                   ; 020B4FF0 0050a0e3
	ldr      r6, [pc, #0x310]         ; 020B4FF4 10639fe5
	mov      r4, #2                   ; 020B4FF8 0240a0e3
.loc_020B4FFC:
	add      r0, r2, #1               ; 020B4FFC 010082e2
	lsl      r0, r0, #0x10            ; 020B5000 0008a0e1
	add      r1, r6, r2, lsl #1       ; 020B5004 821086e0
	asr      r2, r0, #0x10            ; 020B5008 4028a0e1
	strh     r4, [r1, #0xa0]          ; 020B500C b04ac1e1
	cmp      r2, #2                   ; 020B5010 020052e3
	blt      .loc_020B4FFC            ; 020B5014 f8ffffba
	ldr      r0, [r6, #0xcc]          ; 020B5018 cc0096e5
	cmp      r0, #3                   ; 020B501C 030050e3
	moveq    r4, #1                   ; 020B5020 0140a003
	beq      .loc_020B5030            ; 020B5024 0100000a
	cmp      r0, #4                   ; 020B5028 040050e3
	moveq    r4, #2                   ; 020B502C 0240a003
.loc_020B5030:
	cmp      r4, #0                   ; 020B5030 000054e3
	mov      r1, #0                   ; 020B5034 0010a0e3
	beq      .loc_020B5044            ; 020B5038 0100000a
	cmp      r4, #2                   ; 020B503C 020054e3
	bne      .loc_020B5080            ; 020B5040 0e00001a
.loc_020B5044:
	mov      r2, #0                   ; 020B5044 0020a0e3
.loc_020B5048:
	add      r7, r6, r2, lsl #1       ; 020B5048 827086e0
	add      r0, r7, #0x100           ; 020B504C 010c87e2
	ldrh     r3, [r0, #0x14]          ; 020B5050 b431d0e1
	cmp      r3, #0                   ; 020B5054 000053e3
	beq      .loc_020B5080            ; 020B5058 0800000a
	add      r0, r2, #1               ; 020B505C 010082e2
	add      r2, r1, #1               ; 020B5060 012081e2
	lsl      r1, r0, #0x10            ; 020B5064 0018a0e1
	lsl      r0, r2, #0x10            ; 020B5068 0208a0e1
	asr      r2, r1, #0x10            ; 020B506C 4128a0e1
	strh     r3, [r7, #0xa8]          ; 020B5070 b83ac7e1
	cmp      r2, #0xe                 ; 020B5074 0e0052e3
	asr      r1, r0, #0x10            ; 020B5078 4018a0e1
	blt      .loc_020B5048            ; 020B507C f1ffffba
.loc_020B5080:
	strh     r1, [r6, #0x98]          ; 020B5080 b819c6e1
	strh     r1, [r6, #0x9a]          ; 020B5084 ba19c6e1
	ldr      r0, [r6, #0xd0]          ; 020B5088 d00096e5
	mov      r2, #4                   ; 020B508C 0420a0e3
	sub      r0, r0, #1               ; 020B5090 010040e2
	lsl      r0, r0, #0x10            ; 020B5094 0008a0e1
	cmp      r1, r0, asr #16          ; 020B5098 400851e1
	asr      r0, r0, #0x10            ; 020B509C 4008a0e1
	strhgt   r0, [r6, #0x9a]          ; 020B50A0 ba09c6c1
	ldrgt    r0, [r6, #0x80]          ; 020B50A4 800096c5
	mov      r1, #0x100               ; 020B50A8 011ca0e3
	orrgt    r0, r0, #0x100           ; 020B50AC 010c80c3
	strgt    r0, [r6, #0x80]          ; 020B50B0 800086c5
	ldr      r0, [pc, #0x254]         ; 020B50B4 54029fe5
	ldr      r0, [r0]                 ; 020B50B8 000090e5
	bl       HeapAlloc                ; 020B50BC 82cdfdeb
	movs     r7, r0                   ; 020B50C0 0070b0e1
	beq      .loc_020B50CC            ; 020B50C4 0000000a
	bl       AllocCountInc            ; 020B50C8 1214ffeb
.loc_020B50CC:
	str      r7, [r6, #0xa4]          ; 020B50CC a47086e5
	mov      r2, #0                   ; 020B50D0 0020a0e3
.loc_020B50D4:
	add      r0, r2, #1               ; 020B50D4 010082e2
	ldr      r1, [r6, #0xa4]          ; 020B50D8 a41096e5
	lsl      r0, r0, #0x10            ; 020B50DC 0008a0e1
	strb     r5, [r1, r2]             ; 020B50E0 0250c1e7
	asr      r2, r0, #0x10            ; 020B50E4 4028a0e1
	cmp      r2, #0x100               ; 020B50E8 010c52e3
	blt      .loc_020B50D4            ; 020B50EC f8ffffba
	sub      r0, r4, #1               ; 020B50F0 010044e2
	lsl      r0, r0, #0x10            ; 020B50F4 0008a0e1
	asr      r0, r0, #0x10            ; 020B50F8 4008a0e1
	lsl      r0, r0, #0x10            ; 020B50FC 0008a0e1
	lsr      r7, r0, #0x10            ; 020B5100 2078a0e1
	cmp      r7, #1                   ; 020B5104 010057e3
	bhi      .loc_020B513C            ; 020B5108 0b00008a
	mov      r0, #4                   ; 020B510C 0400a0e3
	bl       Sub_020AC530             ; 020B5110 06ddffeb
	strh     r0, [r6, #0x94]          ; 020B5114 b409c6e1
	mov      r0, #5                   ; 020B5118 0500a0e3
	bl       Sub_020AC530             ; 020B511C 03ddffeb
	strh     r0, [r6, #0x96]          ; 020B5120 b609c6e1
	mov      r0, #6                   ; 020B5124 0600a0e3
	bl       Sub_020AC530             ; 020B5128 00ddffeb
	strh     r0, [r6, #0x8c]          ; 020B512C bc08c6e1
	mov      r0, #7                   ; 020B5130 0700a0e3
	bl       Sub_020AC530             ; 020B5134 fddcffeb
	strh     r0, [r6, #0x8e]          ; 020B5138 be08c6e1
.loc_020B513C:
	ldr      r1, [r6, #0xc4]          ; 020B513C c41096e5
	ldr      r0, [r6, #0xc8]          ; 020B5140 c80096e5
	cmp      r1, #0                   ; 020B5144 000051e3
	bne      .loc_020B5154            ; 020B5148 0100001a
	bl       Sub_02080E98             ; 020B514C 512fffeb
	b        .loc_020B5164            ; 020B5150 030000ea
.loc_020B5154:
	cmp      r1, #1                   ; 020B5154 010051e3
	movne    r0, #0                   ; 020B5158 0000a013
	bne      .loc_020B5164            ; 020B515C 0000001a
	bl       Sub_02080EAC             ; 020B5160 512fffeb
.loc_020B5164:
	ldr      r1, [pc, #0x1a8]         ; 020B5164 a8119fe5
	mov      r4, #2                   ; 020B5168 0240a0e3
	str      r0, [r1]                 ; 020B516C 000081e5
	mov      r0, r4                   ; 020B5170 0400a0e1
	bl       Sub_020AC4E4             ; 020B5174 dadcffeb
	ldr      r1, [r6, #0xc4]          ; 020B5178 c41096e5
	ldr      r2, [r6, #0xc8]          ; 020B517C c82096e5
	ldr      r3, [r6, #0xd4]          ; 020B5180 d43096e5
	lsl      r1, r1, #0x10            ; 020B5184 0118a0e1
	lsl      r2, r2, #0x10            ; 020B5188 0228a0e1
	lsl      r3, r3, #0x10            ; 020B518C 0338a0e1
	asr      r1, r1, #0x10            ; 020B5190 4118a0e1
	asr      r2, r2, #0x10            ; 020B5194 4228a0e1
	asr      r3, r3, #0x10            ; 020B5198 4338a0e1
	bl       Sub_020B7EE0             ; 020B519C 4f0b00eb
	mvn      r1, #0                   ; 020B51A0 0010e0e3
.loc_020B51A4:
	add      r0, r4, #1               ; 020B51A4 010084e2
	lsl      r0, r0, #0x10            ; 020B51A8 0008a0e1
	str      r1, [r6, r4, lsl #2]     ; 020B51AC 041186e7
	asr      r4, r0, #0x10            ; 020B51B0 4048a0e1
	cmp      r4, #0x20                ; 020B51B4 200054e3
	blt      .loc_020B51A4            ; 020B51B8 f9ffffba
	mov      r4, #0                   ; 020B51BC 0040a0e3
.loc_020B51C0:
	mov      r0, r4                   ; 020B51C0 0400a0e1
	bl       Thunk_020AC4F8           ; 020B51C4 cbdcffeb
	ldr      r1, [r6, #0xc4]          ; 020B51C8 c41096e5
	ldr      r2, [r6, #0xd8]          ; 020B51CC d82096e5
	lsl      r1, r1, #0x10            ; 020B51D0 0118a0e1
	lsl      r2, r2, #0x10            ; 020B51D4 0228a0e1
	asr      r1, r1, #0x10            ; 020B51D8 4118a0e1
	asr      r2, r2, #0x10            ; 020B51DC 4228a0e1
	bl       Thunk_020B805C           ; 020B51E0 9d0b00eb
	add      r1, r4, #1               ; 020B51E4 011084e2
	lsl      r1, r1, #0x10            ; 020B51E8 0118a0e1
	str      r0, [r6, r4, lsl #2]     ; 020B51EC 040186e7
	asr      r4, r1, #0x10            ; 020B51F0 4148a0e1
	cmp      r4, #0x13                ; 020B51F4 130054e3
	blt      .loc_020B51C0            ; 020B51F8 f0ffffba
	ldrsh    r0, [r6, #0x9e]          ; 020B51FC fe09d6e1
	mov      r4, #1                   ; 020B5200 0140a0e3
	mov      r1, r4                   ; 020B5204 0410a0e1
	mov      r2, r4                   ; 020B5208 0420a0e1
	mov      r3, r4                   ; 020B520C 0430a0e1
	bl       MsgLoadPack              ; 020B5210 10c1ffeb
	mov      r0, #4                   ; 020B5214 0400a0e3
	bl       ResourceRefAcquire       ; 020B5218 c34effeb
	mov      r0, r5                   ; 020B521C 0500a0e1
	bl       ResourceRefAcquire       ; 020B5220 c14effeb
	mov      r0, r5                   ; 020B5224 0500a0e1
	bl       Thunk_020AC558           ; 020B5228 cadcffeb
	ldr      r2, [r6, #0xd4]          ; 020B522C d42096e5
	mov      r1, r0                   ; 020B5230 0010a0e1
	add      r2, r2, #1               ; 020B5234 012082e2
	lsl      r2, r2, #0x10            ; 020B5238 0228a0e1
	asr      r2, r2, #0x10            ; 020B523C 4228a0e1
	str      r2, [sp]                 ; 020B5240 00208de5
	ldr      r2, [r6, #0xc4]          ; 020B5244 c42096e5
	ldr      r3, [r6, #0xc8]          ; 020B5248 c83096e5
	lsl      r2, r2, #0x10            ; 020B524C 0228a0e1
	lsl      r3, r3, #0x10            ; 020B5250 0338a0e1
	ldr      r0, [pc, #0xbc]          ; 020B5254 bc009fe5
	asr      r2, r2, #0x10            ; 020B5258 4228a0e1
	asr      r3, r3, #0x10            ; 020B525C 4338a0e1
	bl       Sub_020B8128             ; 020B5260 b00b00eb
	mov      r0, r4                   ; 020B5264 0400a0e1
	bl       Thunk_020AC558           ; 020B5268 badcffeb
	ldr      r2, [r6, #0xd4]          ; 020B526C d42096e5
	mov      r1, r0                   ; 020B5270 0010a0e1
	add      r2, r2, #2               ; 020B5274 022082e2
	lsl      r2, r2, #0x10            ; 020B5278 0228a0e1
	asr      r2, r2, #0x10            ; 020B527C 4228a0e1
	str      r2, [sp]                 ; 020B5280 00208de5
	ldr      r2, [r6, #0xc4]          ; 020B5284 c42096e5
	ldr      r3, [r6, #0xc8]          ; 020B5288 c83096e5
	lsl      r2, r2, #0x10            ; 020B528C 0228a0e1
	lsl      r3, r3, #0x10            ; 020B5290 0338a0e1
	ldr      r0, [pc, #0x80]          ; 020B5294 80009fe5
	asr      r2, r2, #0x10            ; 020B5298 4228a0e1
	asr      r3, r3, #0x10            ; 020B529C 4338a0e1
	bl       Sub_020B8128             ; 020B52A0 a00b00eb
	ldrsh    r0, [r6, #0x9e]          ; 020B52A4 fe09d6e1
	ldr      r1, [r6, #0xcc]          ; 020B52A8 cc1096e5
	bl       MsgGetString             ; 020B52AC 6ec1ffeb
	ldr      r1, [r6, #0xcc]          ; 020B52B0 cc1096e5
	cmp      r1, #5                   ; 020B52B4 050051e3
	bne      .loc_020B52C8            ; 020B52B8 0200001a
	ldrsh    r0, [r6, #0x9e]          ; 020B52BC fe09d6e1
	mov      r1, #0x25                ; 020B52C0 2510a0e3
	bl       MsgGetString             ; 020B52C4 68c1ffeb
.loc_020B52C8:
	mvn      r2, #0                   ; 020B52C8 0020e0e3
	mov      r1, #0                   ; 020B52CC 0010a0e3
	str      r2, [sp]                 ; 020B52D0 00208de5
	ldr      r4, [pc, #0x3c]          ; 020B52D4 3c409fe5
	str      r0, [sp, #4]             ; 020B52D8 04008de5
	mov      r0, r4                   ; 020B52DC 0400a0e1
	mov      r2, r1                   ; 020B52E0 0120a0e1
	mov      r3, r1                   ; 020B52E4 0130a0e1
	bl       CanvasDrawText           ; 020B52E8 e34fffeb
	mov      r0, r4                   ; 020B52EC 0400a0e1
	bl       CanvasUpload             ; 020B52F0 eb4fffeb
	cmp      r7, #1                   ; 020B52F4 010057e3
	addhi    sp, sp, #8               ; 020B52F8 08d08d82
	pophi    {r3, r4, r5, r6, r7, pc} ; 020B52FC f880bd88
	bl       Sub_020B5E94             ; 020B5300 e30200eb
	add      sp, sp, #8               ; 020B5304 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020B5308 f880bde8
	.word    0x0223A8A0          ; 020B530C
	.word    0x02173614          ; 020B5310
	.word    0x0223A7F8          ; 020B5314
	.word    0x0223A7FC          ; 020B5318
	.word    0x0223A84C          ; 020B531C


Sub_020B5320::
; General logic (not yet identified)
; arm at 0x020B5320, 0x24 bytes
; calls: Sub_020B5470, Sub_020B57E8, Sub_020B60AC, Sub_020B6D1C, Sub_020B6274, Sub_020B6300, Sub_020B633C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020B5320 08402de9
	bl       Sub_020B5470             ; 020B5324 510000eb
	bl       Sub_020B57E8             ; 020B5328 2e0100eb
	bl       Sub_020B60AC             ; 020B532C 5e0300eb
	bl       Sub_020B6D1C             ; 020B5330 790600eb
	bl       Sub_020B6274             ; 020B5334 ce0300eb
	bl       Sub_020B6300             ; 020B5338 f00300eb
	bl       Sub_020B633C             ; 020B533C fe0300eb
	pop      {r3, pc}                 ; 020B5340 0880bde8


Sub_020B5344::
; Contains a loop
; arm at 0x020B5344, 0x12C bytes
; calls: ObjDestroy, CanvasFree, ResourceRefRelease, MsgFreeSlot, GfxDrawClipped, Sub_02080EC0, Sub_02080ED8, AllocCountDec ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020B5344 78402de9
	sub      sp, sp, #0xc             ; 020B5348 0cd04de2
	ldr      r5, [pc, #0x108]         ; 020B534C 08519fe5
	mov      r6, #0                   ; 020B5350 0060a0e3
	mvn      r4, #0                   ; 020B5354 0040e0e3
.loc_020B5358:
	ldr      r0, [r5, r6, lsl #2]     ; 020B5358 060195e7
	cmp      r0, r4                   ; 020B535C 040050e1
	beq      .loc_020B5368            ; 020B5360 0000000a
	bl       ObjDestroy               ; 020B5364 8e3effeb
.loc_020B5368:
	add      r6, r6, #1               ; 020B5368 016086e2
	cmp      r6, #0x20                ; 020B536C 200056e3
	blt      .loc_020B5358            ; 020B5370 f8ffffba
	ldr      r0, [pc, #0xe4]          ; 020B5374 e4009fe5
	bl       CanvasFree               ; 020B5378 e20b00eb
	ldr      r0, [pc, #0xe0]          ; 020B537C e0009fe5
	bl       CanvasFree               ; 020B5380 e00b00eb
	mov      r0, #4                   ; 020B5384 0400a0e3
	bl       ResourceRefRelease       ; 020B5388 854effeb
	mov      r5, #0                   ; 020B538C 0050a0e3
	mov      r0, r5                   ; 020B5390 0500a0e1
	bl       ResourceRefRelease       ; 020B5394 824effeb
	ldr      r4, [pc, #0xbc]          ; 020B5398 bc409fe5
	ldrsh    r0, [r4, #0x9e]          ; 020B539C fe09d4e1
	bl       MsgFreeSlot              ; 020B53A0 1cc1ffeb
	mov      r0, #0x20                ; 020B53A4 2000a0e3
	str      r0, [sp]                 ; 020B53A8 00008de5
	stmib    sp, {r0, r5}             ; 020B53AC 21008de9
	ldr      r0, [r4, #0xc4]          ; 020B53B0 c40094e5
	ldr      r1, [r4, #0xc8]          ; 020B53B4 c81094e5
	mov      r2, r5                   ; 020B53B8 0520a0e1
	mov      r3, r5                   ; 020B53BC 0530a0e1
	bl       GfxDrawClipped           ; 020B53C0 4b20ffeb
	ldr      r1, [pc, #0x9c]          ; 020B53C4 9c109fe5
	ldr      r2, [r4, #0xc4]          ; 020B53C8 c42094e5
	ldr      r0, [r4, #0xc8]          ; 020B53CC c80094e5
	ldr      r1, [r1]                 ; 020B53D0 001091e5
	cmp      r2, #0                   ; 020B53D4 000052e3
	bne      .loc_020B53E4            ; 020B53D8 0100001a
	bl       Sub_02080EC0             ; 020B53DC b72effeb
	b        .loc_020B53F0            ; 020B53E0 020000ea
.loc_020B53E4:
	cmp      r2, #1                   ; 020B53E4 010052e3
	bne      .loc_020B53F0            ; 020B53E8 0000001a
	bl       Sub_02080ED8             ; 020B53EC b92effeb
.loc_020B53F0:
	ldr      r0, [pc, #0x64]          ; 020B53F0 64009fe5
	ldr      r4, [r0, #0xa4]          ; 020B53F4 a44090e5
	cmp      r4, #0                   ; 020B53F8 000054e3
	beq      .loc_020B5404            ; 020B53FC 0000000a
	bl       AllocCountDec            ; 020B5400 4a13ffeb
.loc_020B5404:
	ldr      r0, [pc, #0x60]          ; 020B5404 60009fe5
	mov      r1, r4                   ; 020B5408 0410a0e1
	ldr      r0, [r0]                 ; 020B540C 000090e5
	bl       HeapFree                 ; 020B5410 b9ccfdeb
	ldr      r2, [pc, #0x40]          ; 020B5414 40209fe5
	mov      r4, #0                   ; 020B5418 0040a0e3
	str      r4, [r2, #0xa4]          ; 020B541C a44082e5
	ldr      r0, [r2, #0xd0]          ; 020B5420 d00092e5
	cmp      r0, #0                   ; 020B5424 000050e3
	addle    sp, sp, #0xc             ; 020B5428 0cd08dd2
	pople    {r3, r4, r5, r6, pc}     ; 020B542C 7880bdd8
.loc_020B5430:
	add      r0, r2, r4, lsl #1       ; 020B5430 840082e0
	ldrh     r1, [r0, #0xa8]          ; 020B5434 b81ad0e1
	ldr      r0, [r2, #0x130]         ; 020B5438 300192e5
	lsl      r3, r4, #1               ; 020B543C 8430a0e1
	strh     r1, [r0, r3]             ; 020B5440 b31080e1
	ldr      r0, [r2, #0xd0]          ; 020B5444 d00092e5
	add      r4, r4, #1               ; 020B5448 014084e2
	cmp      r4, r0                   ; 020B544C 000054e1
	blt      .loc_020B5430            ; 020B5450 f6ffffba
	add      sp, sp, #0xc             ; 020B5454 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020B5458 7880bde8
	.word    0x0223A8A0          ; 020B545C
	.word    0x0223A7FC          ; 020B5460
	.word    0x0223A84C          ; 020B5464
	.word    0x0223A7F8          ; 020B5468
	.word    0x02173614          ; 020B546C


Sub_020B5470::
; General logic (not yet identified)
; arm at 0x020B5470, 0xC8 bytes
; calls: TouchGetFlag, TouchGetX, TouchGetY, Sub_020B5538
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020B5470 78402de9
	sub      sp, sp, #0xc             ; 020B5474 0cd04de2
	ldr      r0, [pc, #0xb4]          ; 020B5478 b4009fe5
	ldr      r0, [r0, #0x80]          ; 020B547C 800090e5
	tst      r0, #0xc0                ; 020B5480 c00010e3
	addne    sp, sp, #0xc             ; 020B5484 0cd08d12
	popne    {r3, r4, r5, r6, pc}     ; 020B5488 7880bd18
	mov      r4, #0                   ; 020B548C 0040a0e3
	mov      r5, r4                   ; 020B5490 0450a0e1
	mov      r6, r4                   ; 020B5494 0460a0e1
	bl       TouchGetFlag             ; 020B5498 b017ffeb
	cmp      r0, #0                   ; 020B549C 000050e3
	beq      .loc_020B54B8            ; 020B54A0 0400000a
	bl       TouchGetX                ; 020B54A4 c117ffeb
	mov      r5, r0                   ; 020B54A8 0050a0e1
	bl       TouchGetY                ; 020B54AC c317ffeb
	mov      r6, r0                   ; 020B54B0 0060a0e1
	mov      r4, #1                   ; 020B54B4 0140a0e3
.loc_020B54B8:
	cmp      r4, #1                   ; 020B54B8 010054e3
	mov      r4, #0                   ; 020B54BC 0040a0e3
	bne      .loc_020B5510            ; 020B54C0 1200001a
	lsl      r0, r5, #0x10            ; 020B54C4 0508a0e1
	lsl      r1, r6, #0x10            ; 020B54C8 0618a0e1
	add      ip, sp, #8               ; 020B54CC 08c08de2
	add      r2, sp, #4               ; 020B54D0 04208de2
	add      r3, sp, #6               ; 020B54D4 06308de2
	asr      r0, r0, #0x10            ; 020B54D8 4008a0e1
	asr      r1, r1, #0x10            ; 020B54DC 4118a0e1
	str      ip, [sp]                 ; 020B54E0 00c08de5
	bl       Sub_020B5538             ; 020B54E4 130000eb
	lsl      r0, r0, #0x10            ; 020B54E8 0008a0e1
	lsr      r0, r0, #0x10            ; 020B54EC 2008a0e1
	cmp      r0, #1                   ; 020B54F0 010050e3
	bhi      .loc_020B5510            ; 020B54F4 0500008a
	ldrsh    r2, [sp, #4]             ; 020B54F8 f420dde1
	ldr      r0, [pc, #0x30]          ; 020B54FC 30009fe5
	ldrsh    r1, [sp, #6]             ; 020B5500 f610dde1
	strh     r2, [r0, #0x8c]          ; 020B5504 bc28c0e1
	mov      r4, #1                   ; 020B5508 0140a0e3
	strh     r1, [r0, #0x8e]          ; 020B550C be18c0e1
.loc_020B5510:
	ldr      r0, [pc, #0x1c]          ; 020B5510 1c009fe5
	cmp      r4, #1                   ; 020B5514 010054e3
	ldr      r1, [r0, #0x80]          ; 020B5518 801090e5
	bic      r1, r1, #0x20            ; 020B551C 2010c1e3
	str      r1, [r0, #0x80]          ; 020B5520 801080e5
	orreq    r1, r1, #0x20            ; 020B5524 20108103
	streq    r1, [r0, #0x80]          ; 020B5528 80108005
	add      sp, sp, #0xc             ; 020B552C 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020B5530 7880bde8
	.word    0x0223A8A0          ; 020B5534


Sub_020B5538::
; Uses multiply instructions
; Contains a loop
; arm at 0x020B5538, 0x2B0 bytes
; calls: Sub_020AC608, PointInRect, Sub_020B6E38, Sub_020AC530, MathSdivSoft, Sub_020AC61C, Sub_020AC544
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B5538 f84f2de9
	sub      sp, sp, #0x18            ; 020B553C 18d04de2
	mov      r4, #0                   ; 020B5540 0040a0e3
	mov      r7, r4                   ; 020B5544 0470a0e1
	mov      sl, r0                   ; 020B5548 00a0a0e1
	mov      r0, r7                   ; 020B554C 0700a0e1
	str      r4, [sp, #0x14]          ; 020B5550 14408de5
	sub      r0, r0, #1               ; 020B5554 010040e2
	mov      sb, r1                   ; 020B5558 0190a0e1
	str      r2, [sp, #8]             ; 020B555C 08208de5
	str      r3, [sp, #0xc]           ; 020B5560 0c308de5
	str      r0, [sp, #0x10]          ; 020B5564 10008de5
	mov      fp, #1                   ; 020B5568 01b0a0e3
.loc_020B556C:
	mov      r0, #0xa                 ; 020B556C 0a00a0e3
	mul      r8, r7, r0               ; 020B5570 970008e0
	add      r0, r8, #3               ; 020B5574 030088e2
	bl       Sub_020AC608             ; 020B5578 22dcffeb
	mov      r6, r0                   ; 020B557C 0060a0e1
	add      r0, r8, #4               ; 020B5580 040088e2
	bl       Sub_020AC608             ; 020B5584 1fdcffeb
	mov      r5, r0                   ; 020B5588 0050a0e1
	add      r0, r8, #5               ; 020B558C 050088e2
	bl       Sub_020AC608             ; 020B5590 1cdcffeb
	mov      r4, r0                   ; 020B5594 0040a0e1
	add      r0, r8, #6               ; 020B5598 060088e2
	bl       Sub_020AC608             ; 020B559C 19dcffeb
	add      r1, r6, r4               ; 020B55A0 041086e0
	lsl      r1, r1, #0x10            ; 020B55A4 0118a0e1
	add      r0, r5, r0               ; 020B55A8 000085e0
	asr      r1, r1, #0x10            ; 020B55AC 4118a0e1
	lsl      r0, r0, #0x10            ; 020B55B0 0008a0e1
	str      r1, [sp]                 ; 020B55B4 00108de5
	asr      r0, r0, #0x10            ; 020B55B8 4008a0e1
	str      r0, [sp, #4]             ; 020B55BC 04008de5
	mov      r2, r6                   ; 020B55C0 0620a0e1
	mov      r3, r5                   ; 020B55C4 0530a0e1
	mov      r0, sl                   ; 020B55C8 0a00a0e1
	mov      r1, sb                   ; 020B55CC 0910a0e1
	bl       PointInRect              ; 020B55D0 5d0b00eb
	cmp      r0, #1                   ; 020B55D4 010050e3
	bne      .loc_020B5624            ; 020B55D8 1100001a
	mov      r0, r8                   ; 020B55DC 0800a0e1
	bl       Sub_020AC608             ; 020B55E0 08dcffeb
	mov      r4, r0                   ; 020B55E4 0040a0e1
	bl       Sub_020B6E38             ; 020B55E8 120600eb
	tst      r4, fp, lsl r0           ; 020B55EC 1b0014e1
	beq      .loc_020B5624            ; 020B55F0 0b00000a
	add      r0, r8, #1               ; 020B55F4 010088e2
	str      fp, [sp, #0x14]          ; 020B55F8 14b08de5
	bl       Sub_020AC608             ; 020B55FC 01dcffeb
	ldr      r1, [sp, #8]             ; 020B5600 08109de5
	strh     r0, [r1]                 ; 020B5604 b000c1e1
	add      r0, r8, #2               ; 020B5608 020088e2
	bl       Sub_020AC608             ; 020B560C fddbffeb
	ldr      r1, [sp, #0xc]           ; 020B5610 0c109de5
	strh     r0, [r1]                 ; 020B5614 b000c1e1
	mov      r0, #0                   ; 020B5618 0000a0e3
	str      r0, [sp, #0x10]          ; 020B561C 10008de5
	b        .loc_020B5638            ; 020B5620 040000ea
.loc_020B5624:
	add      r0, r7, #1               ; 020B5624 010087e2
	lsl      r0, r0, #0x10            ; 020B5628 0008a0e1
	asr      r7, r0, #0x10            ; 020B562C 4078a0e1
	cmp      r7, #0xd                 ; 020B5630 0d0057e3
	blt      .loc_020B556C            ; 020B5634 ccffffba
.loc_020B5638:
	ldr      r0, [sp, #0x14]          ; 020B5638 14009de5
	cmp      r0, #0                   ; 020B563C 000050e3
	bne      .loc_020B573C            ; 020B5640 3d00001a
	mov      r0, #0                   ; 020B5644 0000a0e3
	bl       Sub_020AC530             ; 020B5648 b8dbffeb
	movs     r7, r0                   ; 020B564C 0070b0e1
	mov      r4, #1                   ; 020B5650 0140a0e3
	mov      r0, r4                   ; 020B5654 0400a0e1
	moveq    r7, #1                   ; 020B5658 0170a003
	bl       Sub_020AC530             ; 020B565C b3dbffeb
	movs     r6, r0                   ; 020B5660 0060b0e1
	mov      r0, #2                   ; 020B5664 0200a0e3
	moveq    r6, r4                   ; 020B5668 0460a001
	bl       Sub_020AC530             ; 020B566C afdbffeb
	mov      r5, r0                   ; 020B5670 0050a0e1
	mov      r0, #3                   ; 020B5674 0300a0e3
	bl       Sub_020AC530             ; 020B5678 acdbffeb
	mov      r1, #0xb                 ; 020B567C 0b10a0e3
	mov      r4, r0                   ; 020B5680 0040a0e1
	mla      r2, r7, r1, r5           ; 020B5684 975122e0
	add      r0, r6, r6, lsl #2       ; 020B5688 060186e0
	add      r1, r4, r0               ; 020B568C 001084e0
	cmp      sl, r5                   ; 020B5690 05005ae1
	lsl      r0, r2, #0x10            ; 020B5694 0208a0e1
	lsl      r1, r1, #0x10            ; 020B5698 0118a0e1
	blt      .loc_020B573C            ; 020B569C 260000ba
	cmp      sl, r0, asr #16          ; 020B56A0 40085ae1
	bgt      .loc_020B573C            ; 020B56A4 240000ca
	cmp      sb, r4                   ; 020B56A8 040059e1
	blt      .loc_020B573C            ; 020B56AC 220000ba
	cmp      sb, r1, asr #16          ; 020B56B0 410859e1
	bgt      .loc_020B573C            ; 020B56B4 200000ca
	mov      r1, r7                   ; 020B56B8 0710a0e1
	sub      r0, sl, r5               ; 020B56BC 05004ae0
	bl       MathSdivSoft             ; 020B56C0 28bafdeb
	lsl      r0, r0, #0x10            ; 020B56C4 0008a0e1
	asr      r5, r0, #0x10            ; 020B56C8 4058a0e1
	mov      r1, r6                   ; 020B56CC 0610a0e1
	sub      r0, sb, r4               ; 020B56D0 040049e0
	bl       MathSdivSoft             ; 020B56D4 23bafdeb
	add      r1, r5, #2               ; 020B56D8 021085e2
	lsl      r1, r1, #0x10            ; 020B56DC 0118a0e1
	lsl      r0, r0, #0x10            ; 020B56E0 0008a0e1
	asrs     r5, r1, #0x10            ; 020B56E4 4158b0e1
	movmi    r5, #0                   ; 020B56E8 0050a043
	cmp      r5, #0xd                 ; 020B56EC 0d0055e3
	asr      r4, r0, #0x10            ; 020B56F0 4048a0e1
	movge    r5, #0xc                 ; 020B56F4 0c50a0a3
	cmp      r4, #0                   ; 020B56F8 000054e3
	movlt    r4, #0                   ; 020B56FC 0040a0b3
	cmp      r4, #5                   ; 020B5700 050054e3
	movge    r4, #4                   ; 020B5704 0440a0a3
	bl       Sub_020B6E38             ; 020B5708 ca0500eb
	mov      r1, #0xe                 ; 020B570C 0e10a0e3
	smlabb   r1, r4, r1, r5           ; 020B5710 845101e1
	bl       Sub_020AC61C             ; 020B5714 c0dbffeb
	tst      r0, #0x100               ; 020B5718 010c10e3
	beq      .loc_020B573C            ; 020B571C 0600000a
	ldr      r0, [sp, #8]             ; 020B5720 08009de5
	strh     r5, [r0]                 ; 020B5724 b050c0e1
	mov      r0, #1                   ; 020B5728 0100a0e3
	str      r0, [sp, #0x14]          ; 020B572C 14008de5
	str      r0, [sp, #0x10]          ; 020B5730 10008de5
	ldr      r0, [sp, #0xc]           ; 020B5734 0c009de5
	strh     r4, [r0]                 ; 020B5738 b040c0e1
.loc_020B573C:
	ldr      r0, [sp, #0x14]          ; 020B573C 14009de5
	cmp      r0, #0                   ; 020B5740 000050e3
	bne      .loc_020B57DC            ; 020B5744 2400001a
	mov      r6, #0                   ; 020B5748 0060a0e3
.loc_020B574C:
	lsl      r8, r6, #2               ; 020B574C 0681a0e1
	mov      r0, r8                   ; 020B5750 0800a0e1
	bl       Sub_020AC544             ; 020B5754 7adbffeb
	mov      r5, r0                   ; 020B5758 0050a0e1
	add      r0, r8, #1               ; 020B575C 010088e2
	bl       Sub_020AC544             ; 020B5760 77dbffeb
	mov      r4, r0                   ; 020B5764 0040a0e1
	add      r0, r8, #2               ; 020B5768 020088e2
	bl       Sub_020AC544             ; 020B576C 74dbffeb
	mov      r7, r0                   ; 020B5770 0070a0e1
	add      r0, r8, #3               ; 020B5774 030088e2
	bl       Sub_020AC544             ; 020B5778 71dbffeb
	add      r1, r5, r7               ; 020B577C 071085e0
	lsl      r1, r1, #0x10            ; 020B5780 0118a0e1
	add      r0, r4, r0               ; 020B5784 000084e0
	asr      r1, r1, #0x10            ; 020B5788 4118a0e1
	lsl      r0, r0, #0x10            ; 020B578C 0008a0e1
	str      r1, [sp]                 ; 020B5790 00108de5
	asr      r0, r0, #0x10            ; 020B5794 4008a0e1
	str      r0, [sp, #4]             ; 020B5798 04008de5
	mov      r2, r5                   ; 020B579C 0520a0e1
	mov      r3, r4                   ; 020B57A0 0430a0e1
	mov      r0, sl                   ; 020B57A4 0a00a0e1
	mov      r1, sb                   ; 020B57A8 0910a0e1
	bl       PointInRect              ; 020B57AC e60a00eb
	cmp      r0, #1                   ; 020B57B0 010050e3
	moveq    r0, #2                   ; 020B57B4 0200a003
	ldreq    r1, [sp, #0x40]          ; 020B57B8 40109d05
	streq    r0, [sp, #0x10]          ; 020B57BC 10008d05
	strheq   r6, [r1]                 ; 020B57C0 b060c101
	beq      .loc_020B57DC            ; 020B57C4 0400000a
	add      r0, r6, #1               ; 020B57C8 010086e2
	lsl      r0, r0, #0x10            ; 020B57CC 0008a0e1
	asr      r6, r0, #0x10            ; 020B57D0 4068a0e1
	cmp      r6, #2                   ; 020B57D4 020056e3
	blt      .loc_020B574C            ; 020B57D8 dbffffba
.loc_020B57DC:
	ldr      r0, [sp, #0x10]          ; 020B57DC 10009de5
	add      sp, sp, #0x18            ; 020B57E0 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B57E4 f88fbde8


Sub_020B57E8::
; General logic (not yet identified)
; arm at 0x020B57E8, 0x270 bytes
; calls: PadGetPressed, PadGetRepeat, Sub_020B5BE0, SoundEffectPlay, Sub_020B5A58
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020B57E8 f8432de9
	sub      sp, sp, #0x18            ; 020B57EC 18d04de2
	ldr      sb, [pc, #0x25c]         ; 020B57F0 5c929fe5
	ldr      r0, [sb, #0x80]          ; 020B57F4 800099e5
	tst      r0, #0xc0                ; 020B57F8 c00010e3
	addne    sp, sp, #0x18            ; 020B57FC 18d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B5800 f883bd18
	ldrsh    r6, [sb, #0x8c]          ; 020B5804 fc68d9e1
	ldrsh    r7, [sb, #0x8e]          ; 020B5808 fe78d9e1
	bl       PadGetPressed            ; 020B580C eb12ffeb
	mov      r8, r0                   ; 020B5810 0080a0e1
	bl       PadGetRepeat             ; 020B5814 f512ffeb
	mov      r5, r0                   ; 020B5818 0050a0e1
	tst      r8, #0x20                ; 020B581C 200018e3
	mov      r4, #0                   ; 020B5820 0040a0e3
	bne      .loc_020B5830            ; 020B5824 0100001a
	tst      r5, #0x20                ; 020B5828 200015e3
	beq      .loc_020B587C            ; 020B582C 1200000a
.loc_020B5830:
	ldrsh    r1, [sb, #0x8c]          ; 020B5830 fc18d9e1
	ldrsh    r0, [sb, #0x8e]          ; 020B5834 fe08d9e1
	sub      r3, sp, #4               ; 020B5838 04304de2
	strh     r1, [sp, #0x10]          ; 020B583C b011cde1
	ldrh     r2, [sp, #0x10]          ; 020B5840 b021dde1
	strh     r0, [sp, #0x12]          ; 020B5844 b201cde1
	ldrh     r0, [sp, #0x12]          ; 020B5848 b201dde1
	strh     r2, [r3]                 ; 020B584C b020c3e1
	mov      r1, #0                   ; 020B5850 0010a0e3
	strh     r0, [r3, #2]             ; 020B5854 b200c3e1
	ldr      r0, [r3]                 ; 020B5858 000093e5
	bl       Sub_020B5BE0             ; 020B585C df0000eb
	strh     r0, [sp, #0xc]           ; 020B5860 bc00cde1
	lsr      r0, r0, #0x10            ; 020B5864 2008a0e1
	strh     r0, [sp, #0xe]           ; 020B5868 be00cde1
	ldrh     r1, [sp, #0xc]           ; 020B586C bc10dde1
	ldrh     r0, [sp, #0xe]           ; 020B5870 be00dde1
	mov      r4, #1                   ; 020B5874 0140a0e3
	b        .loc_020B58D4            ; 020B5878 150000ea
.loc_020B587C:
	tst      r8, #0x10                ; 020B587C 100018e3
	bne      .loc_020B588C            ; 020B5880 0100001a
	tst      r5, #0x10                ; 020B5884 100015e3
	beq      .loc_020B58EC            ; 020B5888 1700000a
.loc_020B588C:
	ldrsh    r1, [sb, #0x8c]          ; 020B588C fc18d9e1
	ldrsh    r0, [sb, #0x8e]          ; 020B5890 fe08d9e1
	sub      r2, sp, #4               ; 020B5894 04204de2
	strh     r1, [sp, #0x10]          ; 020B5898 b011cde1
	ldrh     r1, [sp, #0x10]          ; 020B589C b011dde1
	strh     r0, [sp, #0x12]          ; 020B58A0 b201cde1
	ldrh     r0, [sp, #0x12]          ; 020B58A4 b201dde1
	strh     r1, [r2]                 ; 020B58A8 b010c2e1
	mov      r4, #1                   ; 020B58AC 0140a0e3
	strh     r0, [r2, #2]             ; 020B58B0 b200c2e1
	ldr      r0, [r2]                 ; 020B58B4 000092e5
	mov      r1, r4                   ; 020B58B8 0410a0e1
	bl       Sub_020B5BE0             ; 020B58BC c70000eb
	strh     r0, [sp, #8]             ; 020B58C0 b800cde1
	lsr      r0, r0, #0x10            ; 020B58C4 2008a0e1
	strh     r0, [sp, #0xa]           ; 020B58C8 ba00cde1
	ldrh     r1, [sp, #8]             ; 020B58CC b810dde1
	ldrh     r0, [sp, #0xa]           ; 020B58D0 ba00dde1
.loc_020B58D4:
	strh     r1, [sp, #0x14]          ; 020B58D4 b411cde1
	ldrsh    r1, [sp, #0x14]          ; 020B58D8 f411dde1
	strh     r0, [sp, #0x16]          ; 020B58DC b601cde1
	ldrsh    r0, [sp, #0x16]          ; 020B58E0 f601dde1
	strh     r1, [sb, #0x8c]          ; 020B58E4 bc18c9e1
	strh     r0, [sb, #0x8e]          ; 020B58E8 be08c9e1
.loc_020B58EC:
	tst      r8, #0x40                ; 020B58EC 400018e3
	bne      .loc_020B58FC            ; 020B58F0 0100001a
	tst      r5, #0x40                ; 020B58F4 400015e3
	beq      .loc_020B5944            ; 020B58F8 1100000a
.loc_020B58FC:
	ldrsh    r1, [sb, #0x8c]          ; 020B58FC fc18d9e1
	ldrsh    r0, [sb, #0x8e]          ; 020B5900 fe08d9e1
	sub      r3, sp, #4               ; 020B5904 04304de2
	strh     r1, [sp, #0x10]          ; 020B5908 b011cde1
	ldrh     r2, [sp, #0x10]          ; 020B590C b021dde1
	strh     r0, [sp, #0x12]          ; 020B5910 b201cde1
	ldrh     r0, [sp, #0x12]          ; 020B5914 b201dde1
	strh     r2, [r3]                 ; 020B5918 b020c3e1
	mov      r1, #2                   ; 020B591C 0210a0e3
	strh     r0, [r3, #2]             ; 020B5920 b200c3e1
	ldr      r0, [r3]                 ; 020B5924 000093e5
	bl       Sub_020B5BE0             ; 020B5928 ac0000eb
	strh     r0, [sp, #4]             ; 020B592C b400cde1
	lsr      r0, r0, #0x10            ; 020B5930 2008a0e1
	strh     r0, [sp, #6]             ; 020B5934 b600cde1
	ldrh     r1, [sp, #4]             ; 020B5938 b410dde1
	ldrh     r0, [sp, #6]             ; 020B593C b600dde1
	b        .loc_020B5998            ; 020B5940 140000ea
.loc_020B5944:
	tst      r8, #0x80                ; 020B5944 800018e3
	bne      .loc_020B5954            ; 020B5948 0100001a
	tst      r5, #0x80                ; 020B594C 800015e3
	beq      .loc_020B59B4            ; 020B5950 1700000a
.loc_020B5954:
	ldrsh    r1, [sb, #0x8c]          ; 020B5954 fc18d9e1
	ldrsh    r0, [sb, #0x8e]          ; 020B5958 fe08d9e1
	sub      r3, sp, #4               ; 020B595C 04304de2
	strh     r1, [sp, #0x10]          ; 020B5960 b011cde1
	ldrh     r2, [sp, #0x10]          ; 020B5964 b021dde1
	strh     r0, [sp, #0x12]          ; 020B5968 b201cde1
	ldrh     r0, [sp, #0x12]          ; 020B596C b201dde1
	strh     r2, [r3]                 ; 020B5970 b020c3e1
	mov      r1, #3                   ; 020B5974 0310a0e3
	strh     r0, [r3, #2]             ; 020B5978 b200c3e1
	ldr      r0, [r3]                 ; 020B597C 000093e5
	bl       Sub_020B5BE0             ; 020B5980 960000eb
	strh     r0, [sp]                 ; 020B5984 b000cde1
	lsr      r0, r0, #0x10            ; 020B5988 2008a0e1
	strh     r0, [sp, #2]             ; 020B598C b200cde1
	ldrh     r1, [sp]                 ; 020B5990 b010dde1
	ldrh     r0, [sp, #2]             ; 020B5994 b200dde1
.loc_020B5998:
	strh     r1, [sp, #0x14]          ; 020B5998 b411cde1
	ldrsh    r1, [sp, #0x14]          ; 020B599C f411dde1
	strh     r0, [sp, #0x16]          ; 020B59A0 b601cde1
	ldrsh    r0, [sp, #0x16]          ; 020B59A4 f601dde1
	strh     r1, [sb, #0x8c]          ; 020B59A8 bc18c9e1
	mov      r4, #1                   ; 020B59AC 0140a0e3
	strh     r0, [sb, #0x8e]          ; 020B59B0 be08c9e1
.loc_020B59B4:
	ldr      r0, [sb, #0x80]          ; 020B59B4 800099e5
	tst      r0, #0x20                ; 020B59B8 200010e3
	movne    r4, #1                   ; 020B59BC 0140a013
	tst      r8, #8                   ; 020B59C0 080018e3
	beq      .loc_020B59E0            ; 020B59C4 0500000a
	cmp      r4, #0                   ; 020B59C8 000054e3
	moveq    r0, #7                   ; 020B59CC 0700a003
	strheq   r0, [sb, #0x8c]          ; 020B59D0 bc08c901
	moveq    r0, #5                   ; 020B59D4 0500a003
	strheq   r0, [sb, #0x8e]          ; 020B59D8 be08c901
	moveq    r4, #1                   ; 020B59DC 0140a003
.loc_020B59E0:
	ldrsh    r0, [sb, #0xa2]          ; 020B59E0 f20ad9e1
	mov      r1, #0                   ; 020B59E4 0010a0e3
	sub      r0, r0, #1               ; 020B59E8 010040e2
	strh     r0, [sb, #0xa2]          ; 020B59EC b20ac9e1
	ldrsh    r0, [sb, #0xa2]          ; 020B59F0 f20ad9e1
	cmp      r0, #0                   ; 020B59F4 000050e3
	strhle   r1, [sb, #0xa2]          ; 020B59F8 b21ac9d1
	ldrsh    r0, [sb, #0xa2]          ; 020B59FC f20ad9e1
	cmp      r0, #0                   ; 020B5A00 000050e3
	ldrsh    r0, [sb, #0x8c]          ; 020B5A04 fc08d9e1
	movgt    r1, #1                   ; 020B5A08 0110a0c3
	cmp      r6, r0                   ; 020B5A0C 000056e1
	bne      .loc_020B5A20            ; 020B5A10 0200001a
	ldrsh    r0, [sb, #0x8e]          ; 020B5A14 fe08d9e1
	cmp      r7, r0                   ; 020B5A18 000057e1
	beq      .loc_020B5A38            ; 020B5A1C 0500000a
.loc_020B5A20:
	cmp      r1, #0                   ; 020B5A20 000051e3
	bne      .loc_020B5A38            ; 020B5A24 0300001a
	mov      r0, #0                   ; 020B5A28 0000a0e3
	bl       SoundEffectPlay          ; 020B5A2C e859ffeb
	mov      r0, #4                   ; 020B5A30 0400a0e3
	strh     r0, [sb, #0xa2]          ; 020B5A34 b20ac9e1
.loc_020B5A38:
	cmp      r4, #1                   ; 020B5A38 010054e3
	ldreq    r0, [sb, #0x80]          ; 020B5A3C 80009905
	orreq    r0, r0, #4               ; 020B5A40 04008003
	streq    r0, [sb, #0x80]          ; 020B5A44 80008905
	bl       Sub_020B5A58             ; 020B5A48 020000eb
	add      sp, sp, #0x18            ; 020B5A4C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B5A50 f883bde8
	.word    0x0223A8A0          ; 020B5A54


Sub_020B5A58::
; General logic (not yet identified)
; arm at 0x020B5A58, 0x188 bytes
; calls: Sub_020B5CC4, ObjGetAnim, ObjFlagsSet, ObjFlagsClear, ObjSetAnim
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020B5A58 f8432de9
	sub      sp, sp, #8               ; 020B5A5C 08d04de2
	ldr      sb, [pc, #0x174]         ; 020B5A60 74919fe5
	mov      r4, #0                   ; 020B5A64 0040a0e3
	ldr      r0, [sb, #0xcc]          ; 020B5A68 cc0099e5
	sub      r0, r0, #3               ; 020B5A6C 030040e2
	cmp      r0, #1                   ; 020B5A70 010050e3
	ldr      r0, [sb, #0x80]          ; 020B5A74 800099e5
	movls    r4, #1                   ; 020B5A78 0140a093
	tst      r0, #4                   ; 020B5A7C 040010e3
	addeq    sp, sp, #8               ; 020B5A80 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B5A84 f883bd08
	ldrsh    r0, [sb, #0x8c]          ; 020B5A88 fc08d9e1
	sub      r3, sp, #4               ; 020B5A8C 04304de2
	add      r1, sp, #0               ; 020B5A90 00108de2
	strh     r0, [sp, #4]             ; 020B5A94 b400cde1
	ldrsh    r0, [sb, #0x8e]          ; 020B5A98 fe08d9e1
	ldrh     r2, [sp, #4]             ; 020B5A9C b420dde1
	strh     r0, [sp, #6]             ; 020B5AA0 b600cde1
	ldrh     r0, [sp, #6]             ; 020B5AA4 b600dde1
	strh     r2, [r3]                 ; 020B5AA8 b020c3e1
	strh     r0, [r3, #2]             ; 020B5AAC b200c3e1
	ldr      r0, [r3]                 ; 020B5AB0 000093e5
	bl       Sub_020B5CC4             ; 020B5AB4 820000eb
	strh     r0, [sb, #0x9c]          ; 020B5AB8 bc09c9e1
	ldrsh    r0, [sp]                 ; 020B5ABC f000dde1
	strh     r0, [sb, #0x90]          ; 020B5AC0 b009c9e1
	ldrsh    r0, [sp, #2]             ; 020B5AC4 f200dde1
	strh     r0, [sb, #0x92]          ; 020B5AC8 b209c9e1
	ldr      r0, [sb, #0x80]          ; 020B5ACC 800099e5
	bic      r0, r0, #4               ; 020B5AD0 0400c0e3
	orr      r0, r0, #8               ; 020B5AD4 080080e3
	str      r0, [sb, #0x80]          ; 020B5AD8 800089e5
	ldr      r0, [sb]                 ; 020B5ADC 000099e5
	bl       ObjGetAnim               ; 020B5AE0 183dffeb
	mov      r5, r0                   ; 020B5AE4 0050a0e1
	ldr      r0, [sb, #0x18]          ; 020B5AE8 180099e5
	bl       ObjGetAnim               ; 020B5AEC 153dffeb
	mov      r6, r0                   ; 020B5AF0 0060a0e1
	mov      r7, #0                   ; 020B5AF4 0070a0e3
	ldrsh    r0, [sb, #0x9c]          ; 020B5AF8 fc09d9e1
	mov      r8, r7                   ; 020B5AFC 0780a0e1
	cmp      r4, #1                   ; 020B5B00 010054e3
	moveq    r8, #4                   ; 020B5B04 0480a003
	cmp      r0, #8                   ; 020B5B08 080050e3
	addls    pc, pc, r0, lsl #2       ; 020B5B0C 00f18f90
	b        .loc_020B5B70            ; 020B5B10 160000ea
.loc_020B5B14:
	b        .loc_020B5B38            ; 020B5B14 070000ea
.loc_020B5B18:
	b        .loc_020B5B38            ; 020B5B18 060000ea
.loc_020B5B1C:
	b        .loc_020B5B40            ; 020B5B1C 070000ea
.loc_020B5B20:
	b        .loc_020B5B40            ; 020B5B20 060000ea
.loc_020B5B24:
	b        .loc_020B5B40            ; 020B5B24 050000ea
.loc_020B5B28:
	b        .loc_020B5B40            ; 020B5B28 040000ea
.loc_020B5B2C:
	b        .loc_020B5B48            ; 020B5B2C 050000ea
.loc_020B5B30:
	b        .loc_020B5B54            ; 020B5B30 070000ea
.loc_020B5B34:
	b        .loc_020B5B60            ; 020B5B34 090000ea
.loc_020B5B38:
	mov      r7, #2                   ; 020B5B38 0270a0e3
	b        .loc_020B5B70            ; 020B5B3C 0b0000ea
.loc_020B5B40:
	mov      r7, #3                   ; 020B5B40 0370a0e3
	b        .loc_020B5B70            ; 020B5B44 090000ea
.loc_020B5B48:
	mvn      r7, #0                   ; 020B5B48 0070e0e3
	mov      r8, #1                   ; 020B5B4C 0180a0e3
	b        .loc_020B5B70            ; 020B5B50 060000ea
.loc_020B5B54:
	mvn      r7, #0                   ; 020B5B54 0070e0e3
	mov      r8, #2                   ; 020B5B58 0280a0e3
	b        .loc_020B5B70            ; 020B5B5C 030000ea
.loc_020B5B60:
	mov      r8, #3                   ; 020B5B60 0380a0e3
	cmp      r4, #1                   ; 020B5B64 010054e3
	mvn      r7, #0                   ; 020B5B68 0070e0e3
	moveq    r8, #5                   ; 020B5B6C 0580a003
.loc_020B5B70:
	cmn      r7, #1                   ; 020B5B70 010077e3
	mov      r1, #2                   ; 020B5B74 0210a0e3
	bne      .loc_020B5B94            ; 020B5B78 0500001a
	ldr      r0, [sb]                 ; 020B5B7C 000099e5
	bl       ObjFlagsSet              ; 020B5B80 3f3dffeb
	ldr      r0, [sb, #0x80]          ; 020B5B84 800099e5
	orr      r0, r0, #0x200           ; 020B5B88 020c80e3
	str      r0, [sb, #0x80]          ; 020B5B8C 800089e5
	b        .loc_020B5BBC            ; 020B5B90 090000ea
.loc_020B5B94:
	ldr      r0, [sb, #0x80]          ; 020B5B94 800099e5
	bic      r0, r0, #0x200           ; 020B5B98 020cc0e3
	str      r0, [sb, #0x80]          ; 020B5B9C 800089e5
	ldr      r0, [sb]                 ; 020B5BA0 000099e5
	bl       ObjFlagsClear            ; 020B5BA4 403dffeb
	cmp      r5, r7                   ; 020B5BA8 070055e1
	beq      .loc_020B5BBC            ; 020B5BAC 0200000a
	ldr      r0, [sb]                 ; 020B5BB0 000099e5
	mov      r1, r7                   ; 020B5BB4 0710a0e1
	bl       ObjSetAnim               ; 020B5BB8 d03cffeb
.loc_020B5BBC:
	cmp      r6, r8                   ; 020B5BBC 080056e1
	addeq    sp, sp, #8               ; 020B5BC0 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B5BC4 f883bd08
	ldr      r0, [sb, #0x18]          ; 020B5BC8 180099e5
	mov      r1, r8                   ; 020B5BCC 0810a0e1
	bl       ObjSetAnim               ; 020B5BD0 ca3cffeb
	add      sp, sp, #8               ; 020B5BD4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B5BD8 f883bde8
	.word    0x0223A8A0          ; 020B5BDC


Sub_020B5BE0::
; General logic (not yet identified)
; arm at 0x020B5BE0, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020B5BE0 0f002de9


Sub_020B5BE4::
; Uses multiply instructions
; arm at 0x020B5BE4, 0xE0 bytes
; calls: Sub_020B6E38, Sub_020AC61C, Sub_020AC5F4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B5BE4 f8402de9
	sub      sp, sp, #8               ; 020B5BE8 08d04de2
	ldrsh    r7, [sp, #0x22]          ; 020B5BEC f272dde1
	ldrsh    r0, [sp, #0x20]          ; 020B5BF0 f002dde1
	mov      r5, r1                   ; 020B5BF4 0150a0e1
	strh     r7, [sp, #2]             ; 020B5BF8 b270cde1
	strh     r0, [sp]                 ; 020B5BFC b000cde1
	bl       Sub_020B6E38             ; 020B5C00 8c0400eb
	ldrsh    r1, [sp, #0x20]          ; 020B5C04 f012dde1
	mov      r6, #0xe                 ; 020B5C08 0e60a0e3
	mov      r4, r0                   ; 020B5C0C 0040a0e1
	smlabb   r1, r7, r6, r1           ; 020B5C10 871601e1
	bl       Sub_020AC61C             ; 020B5C14 80daffeb
	and      r0, r0, #0xff            ; 020B5C18 ff0000e2
	lsl      r0, r0, #0x10            ; 020B5C1C 0008a0e1
	lsl      r1, r5, #1               ; 020B5C20 8510a0e1
	add      r7, r1, r0, asr #13      ; 020B5C24 c07681e0
	mov      r0, r7                   ; 020B5C28 0700a0e1
	bl       Sub_020AC5F4             ; 020B5C2C 70daffeb
	mov      r5, r0                   ; 020B5C30 0050a0e1
	add      r0, r7, #1               ; 020B5C34 010087e2
	bl       Sub_020AC5F4             ; 020B5C38 6ddaffeb
	ldrsh    r1, [sp, #2]             ; 020B5C3C f210dde1
	ldrsh    r2, [sp]                 ; 020B5C40 f020dde1
	add      r0, r1, r0               ; 020B5C44 000081e0
	strh     r0, [sp, #2]             ; 020B5C48 b200cde1
	add      r2, r2, r5               ; 020B5C4C 052082e0
	strh     r2, [sp]                 ; 020B5C50 b020cde1
	ldrsh    r2, [sp]                 ; 020B5C54 f020dde1
	ldrsh    r1, [sp, #2]             ; 020B5C58 f210dde1
	mov      r0, r4                   ; 020B5C5C 0400a0e1
	smlabb   r1, r1, r6, r2           ; 020B5C60 812601e1
	bl       Sub_020AC61C             ; 020B5C64 6cdaffeb
	ldrsh    r0, [sp]                 ; 020B5C68 f000dde1
	cmp      r0, #0                   ; 020B5C6C 000050e3
	movlt    r0, #0                   ; 020B5C70 0000a0b3
	strhlt   r0, [sp]                 ; 020B5C74 b000cdb1
	ldrsh    r0, [sp]                 ; 020B5C78 f000dde1
	cmp      r0, #0xd                 ; 020B5C7C 0d0050e3
	movge    r0, #0xc                 ; 020B5C80 0c00a0a3
	strhge   r0, [sp]                 ; 020B5C84 b000cda1
	ldrsh    r0, [sp, #2]             ; 020B5C88 f200dde1
	cmp      r0, #0                   ; 020B5C8C 000050e3
	movlt    r0, #0                   ; 020B5C90 0000a0b3
	strhlt   r0, [sp, #2]             ; 020B5C94 b200cdb1
	ldrsh    r0, [sp, #2]             ; 020B5C98 f200dde1
	cmp      r0, #6                   ; 020B5C9C 060050e3
	movge    r0, #5                   ; 020B5CA0 0500a0a3
	strhge   r0, [sp, #2]             ; 020B5CA4 b200cda1
	ldrh     r1, [sp, #2]             ; 020B5CA8 b210dde1
	ldrh     r0, [sp]                 ; 020B5CAC b000dde1
	orr      r0, r0, r1, lsl #16      ; 020B5CB0 010880e1
	add      sp, sp, #8               ; 020B5CB4 08d08de2
	pop      {r3, r4, r5, r6, r7, lr} ; 020B5CB8 f840bde8
	add      sp, sp, #0x10            ; 020B5CBC 10d08de2
	bx       lr                       ; 020B5CC0 1eff2fe1


Sub_020B5CC4::
; General logic (not yet identified)
; arm at 0x020B5CC4, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020B5CC4 0f002de9


Sub_020B5CC8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020B5CC8, 0xD8 bytes
; calls: Sub_020AC608, Sub_020AC530
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B5CC8 f84f2de9
	ldrsh    r8, [sp, #0x2a]          ; 020B5CCC fa82dde1
	mov      r7, #0                   ; 020B5CD0 0070a0e3
	mov      sl, r1                   ; 020B5CD4 01a0a0e1
	ldrsh    r5, [sp, #0x28]          ; 020B5CD8 f852dde1
	strh     r7, [sl]                 ; 020B5CDC b070cae1
	strh     r7, [sl, #2]             ; 020B5CE0 b270cae1
	sub      fp, r7, #1               ; 020B5CE4 01b047e2
	mov      r4, #0xa                 ; 020B5CE8 0a40a0e3
.loc_020B5CEC:
	mul      sb, r7, r4               ; 020B5CEC 970409e0
	add      r0, sb, #1               ; 020B5CF0 010089e2
	bl       Sub_020AC608             ; 020B5CF4 43daffeb
	mov      r6, r0                   ; 020B5CF8 0060a0e1
	add      r0, sb, #2               ; 020B5CFC 020089e2
	bl       Sub_020AC608             ; 020B5D00 40daffeb
	cmp      r5, r6                   ; 020B5D04 060055e1
	cmpeq    r8, r0                   ; 020B5D08 00005801
	bne      .loc_020B5D30            ; 020B5D0C 0700001a
	add      r0, sb, #3               ; 020B5D10 030089e2
	bl       Sub_020AC608             ; 020B5D14 3bdaffeb
	strh     r0, [sl]                 ; 020B5D18 b000cae1
	add      r0, sb, #4               ; 020B5D1C 040089e2
	bl       Sub_020AC608             ; 020B5D20 38daffeb
	mov      fp, r7                   ; 020B5D24 07b0a0e1
	strh     r0, [sl, #2]             ; 020B5D28 b200cae1
	b        .loc_020B5D44            ; 020B5D2C 040000ea
.loc_020B5D30:
	add      r0, r7, #1               ; 020B5D30 010087e2
	lsl      r0, r0, #0x10            ; 020B5D34 0008a0e1
	asr      r7, r0, #0x10            ; 020B5D38 4078a0e1
	cmp      r7, #0xd                 ; 020B5D3C 0d0057e3
	blt      .loc_020B5CEC            ; 020B5D40 e9ffffba
.loc_020B5D44:
	cmn      fp, #1                   ; 020B5D44 01007be3
	bne      .loc_020B5D90            ; 020B5D48 1000001a
	mov      r0, #0                   ; 020B5D4C 0000a0e3
	bl       Sub_020AC530             ; 020B5D50 f6d9ffeb
	mov      r5, r0                   ; 020B5D54 0050a0e1
	mov      r0, #1                   ; 020B5D58 0100a0e3
	bl       Sub_020AC530             ; 020B5D5C f3d9ffeb
	mov      r6, r0                   ; 020B5D60 0060a0e1
	mov      r0, #2                   ; 020B5D64 0200a0e3
	bl       Sub_020AC530             ; 020B5D68 f0d9ffeb
	mov      r4, r0                   ; 020B5D6C 0040a0e1
	mov      r0, #3                   ; 020B5D70 0300a0e3
	bl       Sub_020AC530             ; 020B5D74 edd9ffeb
	ldrsh    r1, [sp, #0x28]          ; 020B5D78 f812dde1
	smlabb   r0, r8, r6, r0           ; 020B5D7C 880600e1
	sub      r1, r1, #2               ; 020B5D80 021041e2
	mla      r2, r1, r5, r4           ; 020B5D84 914522e0
	strh     r2, [sl]                 ; 020B5D88 b020cae1
	strh     r0, [sl, #2]             ; 020B5D8C b200cae1
.loc_020B5D90:
	mov      r0, fp                   ; 020B5D90 0b00a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B5D94 f84fbde8
	add      sp, sp, #0x10            ; 020B5D98 10d08de2
	bx       lr                       ; 020B5D9C 1eff2fe1


Sub_020B5DA0::
; Uses multiply instructions
; arm at 0x020B5DA0, 0xF4 bytes
; calls: Sub_020AC608, SoundEffectPlay, Sub_020B5E94
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020B5DA0 f8432de9
	ldr      r5, [pc, #0xe4]          ; 020B5DA4 e4509fe5
	mov      r4, #0                   ; 020B5DA8 0040a0e3
	ldrsh    r1, [r5, #0x9c]          ; 020B5DAC fc19d5e1
	sub      r0, r4, #1               ; 020B5DB0 010044e2
	cmp      r1, r0                   ; 020B5DB4 000051e1
	cmpne    r1, #6                   ; 020B5DB8 06005113
	popge    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B5DBC f883bda8
	lsl      r0, r1, #0x10            ; 020B5DC0 0108a0e1
	lsr      r0, r0, #0x10            ; 020B5DC4 2008a0e1
	cmp      r0, #1                   ; 020B5DC8 010050e3
	bhi      .loc_020B5E28            ; 020B5DCC 1500008a
	mov      r0, #0xa                 ; 020B5DD0 0a00a0e3
	smulbb   sb, r1, r0               ; 020B5DD4 810069e1
	add      r0, sb, #1               ; 020B5DD8 010089e2
	bl       Sub_020AC608             ; 020B5DDC 09daffeb
	mov      r8, r0                   ; 020B5DE0 0080a0e1
	add      r0, sb, #2               ; 020B5DE4 020089e2
	bl       Sub_020AC608             ; 020B5DE8 06daffeb
	mov      r7, r0                   ; 020B5DEC 0070a0e1
	add      r0, sb, #7               ; 020B5DF0 070089e2
	bl       Sub_020AC608             ; 020B5DF4 03daffeb
	mov      r6, r0                   ; 020B5DF8 0060a0e1
	add      r0, sb, #8               ; 020B5DFC 080089e2
	bl       Sub_020AC608             ; 020B5E00 00daffeb
	ldrsh    r1, [r5, #0x94]          ; 020B5E04 f419d5e1
	cmp      r1, r6                   ; 020B5E08 060051e1
	beq      .loc_020B5E78            ; 020B5E0C 1900000a
	strh     r6, [r5, #0x94]          ; 020B5E10 b469c5e1
	strh     r0, [r5, #0x96]          ; 020B5E14 b609c5e1
	strh     r8, [r5, #0x8c]          ; 020B5E18 bc88c5e1
	strh     r7, [r5, #0x8e]          ; 020B5E1C be78c5e1
	mov      r4, #1                   ; 020B5E20 0140a0e3
	b        .loc_020B5E78            ; 020B5E24 130000ea
.loc_020B5E28:
	cmp      r1, #2                   ; 020B5E28 020051e3
	blt      .loc_020B5E78            ; 020B5E2C 110000ba
	cmp      r1, #5                   ; 020B5E30 050051e3
	bgt      .loc_020B5E78            ; 020B5E34 0f0000ca
	mov      r0, #0xa                 ; 020B5E38 0a00a0e3
	smulbb   r8, r1, r0               ; 020B5E3C 810068e1
	add      r0, r8, #1               ; 020B5E40 010088e2
	bl       Sub_020AC608             ; 020B5E44 efd9ffeb
	mov      r7, r0                   ; 020B5E48 0070a0e1
	add      r0, r8, #2               ; 020B5E4C 020088e2
	bl       Sub_020AC608             ; 020B5E50 ecd9ffeb
	mov      r6, r0                   ; 020B5E54 0060a0e1
	add      r0, r8, #7               ; 020B5E58 070088e2
	bl       Sub_020AC608             ; 020B5E5C e9d9ffeb
	ldrsh    r1, [r5, #0x96]          ; 020B5E60 f619d5e1
	cmp      r1, r0                   ; 020B5E64 000051e1
	strhne   r0, [r5, #0x96]          ; 020B5E68 b609c511
	strhne   r7, [r5, #0x8c]          ; 020B5E6C bc78c511
	strhne   r6, [r5, #0x8e]          ; 020B5E70 be68c511
	movne    r4, #1                   ; 020B5E74 0140a013
.loc_020B5E78:
	cmp      r4, #1                   ; 020B5E78 010054e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B5E7C f883bd18
	mov      r0, #1                   ; 020B5E80 0100a0e3
	bl       SoundEffectPlay          ; 020B5E84 d258ffeb
	bl       Sub_020B5E94             ; 020B5E88 010000eb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B5E8C f883bde8
	.word    0x0223A8A0          ; 020B5E90


Sub_020B5E94::
; General logic (not yet identified)
; arm at 0x020B5E94, 0x218 bytes
; calls: Sub_02080EC0, Sub_02080ED8, Sub_020B6E38, Sub_020AC4E4, Sub_020B7EE0, ObjSetAnim, Sub_020AC508, ObjSetPosition ...
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B5E94 70402de9
	sub      sp, sp, #8               ; 020B5E98 08d04de2
	ldr      r4, [pc, #0x1f8]         ; 020B5E9C f8419fe5
	ldr      r0, [pc, #0x1f8]         ; 020B5EA0 f8019fe5
	ldr      r2, [r4, #0xc4]          ; 020B5EA4 c42094e5
	ldr      r1, [r0]                 ; 020B5EA8 001090e5
	cmp      r2, #0                   ; 020B5EAC 000052e3
	ldr      r0, [r4, #0xc8]          ; 020B5EB0 c80094e5
	bne      .loc_020B5EC0            ; 020B5EB4 0100001a
	bl       Sub_02080EC0             ; 020B5EB8 002cffeb
	b        .loc_020B5ECC            ; 020B5EBC 020000ea
.loc_020B5EC0:
	cmp      r2, #1                   ; 020B5EC0 010052e3
	bne      .loc_020B5ECC            ; 020B5EC4 0000001a
	bl       Sub_02080ED8             ; 020B5EC8 022cffeb
.loc_020B5ECC:
	bl       Sub_020B6E38             ; 020B5ECC d90300eb
	bl       Sub_020AC4E4             ; 020B5ED0 83d9ffeb
	ldr      r1, [r4, #0xc4]          ; 020B5ED4 c41094e5
	ldr      r2, [r4, #0xc8]          ; 020B5ED8 c82094e5
	ldr      r3, [r4, #0xd4]          ; 020B5EDC d43094e5
	lsl      r1, r1, #0x10            ; 020B5EE0 0118a0e1
	lsl      r2, r2, #0x10            ; 020B5EE4 0228a0e1
	lsl      r3, r3, #0x10            ; 020B5EE8 0338a0e1
	asr      r1, r1, #0x10            ; 020B5EEC 4118a0e1
	asr      r2, r2, #0x10            ; 020B5EF0 4228a0e1
	asr      r3, r3, #0x10            ; 020B5EF4 4338a0e1
	bl       Sub_020B7EE0             ; 020B5EF8 f80700eb
	ldr      r0, [r4, #0xcc]          ; 020B5EFC cc0094e5
	ldrsh    r1, [r4, #0x94]          ; 020B5F00 f419d4e1
	cmp      r0, #3                   ; 020B5F04 030050e3
	moveq    r1, #6                   ; 020B5F08 0610a003
	beq      .loc_020B5F18            ; 020B5F0C 0100000a
	cmp      r0, #4                   ; 020B5F10 040050e3
	moveq    r1, #7                   ; 020B5F14 0710a003
.loc_020B5F18:
	ldr      r0, [r4, #0x10]          ; 020B5F18 100094e5
	bl       ObjSetAnim               ; 020B5F1C f73bffeb
	mov      r0, #2                   ; 020B5F20 0200a0e3
	bl       Sub_020AC508             ; 020B5F24 77d9ffeb
	mov      r5, r0                   ; 020B5F28 0050a0e1
	mov      r0, #3                   ; 020B5F2C 0300a0e3
	bl       Sub_020AC508             ; 020B5F30 74d9ffeb
	ldrsh    r1, [r4, #0x96]          ; 020B5F34 f619d4e1
	mov      r2, r0                   ; 020B5F38 0020a0e1
	sub      r0, r1, #2               ; 020B5F3C 020041e2
	lsl      r0, r0, #0x10            ; 020B5F40 0008a0e1
	asr      r0, r0, #0x10            ; 020B5F44 4008a0e1
	lsl      r0, r0, #0x10            ; 020B5F48 0008a0e1
	lsr      r0, r0, #0x10            ; 020B5F4C 2008a0e1
	cmp      r0, #1                   ; 020B5F50 010050e3
	bhi      .loc_020B5F70            ; 020B5F54 0500008a
	mov      r0, #4                   ; 020B5F58 0400a0e3
	bl       Sub_020AC508             ; 020B5F5C 69d9ffeb
	mov      r5, r0                   ; 020B5F60 0050a0e1
	mov      r0, #5                   ; 020B5F64 0500a0e3
	bl       Sub_020AC508             ; 020B5F68 66d9ffeb
	mov      r2, r0                   ; 020B5F6C 0020a0e1
.loc_020B5F70:
	ldr      r0, [r4, #0x14]          ; 020B5F70 140094e5
	mov      r1, r5                   ; 020B5F74 0510a0e1
	bl       ObjSetPosition           ; 020B5F78 b93bffeb
	ldrsh    r0, [r4, #0x96]          ; 020B5F7C f609d4e1
	ldr      r1, [r4, #0xcc]          ; 020B5F80 cc1094e5
	add      r0, r0, #2               ; 020B5F84 020080e2
	lsl      r0, r0, #0x10            ; 020B5F88 0008a0e1
	cmp      r1, #4                   ; 020B5F8C 040051e3
	asr      r1, r0, #0x10            ; 020B5F90 4018a0e1
	ldr      r0, [r4, #0x14]          ; 020B5F94 140094e5
	moveq    r1, #8                   ; 020B5F98 0810a003
	bl       ObjSetAnim               ; 020B5F9C d73bffeb
	ldr      r6, [pc, #0xfc]          ; 020B5FA0 fc609fe5
	mov      r0, r6                   ; 020B5FA4 0600a0e1
	bl       CanvasFree               ; 020B5FA8 d60800eb
	ldr      r5, [pc, #0xf4]          ; 020B5FAC f4509fe5
	mov      r0, r5                   ; 020B5FB0 0500a0e1
	bl       CanvasFree               ; 020B5FB4 d30800eb
	mov      r0, #0                   ; 020B5FB8 0000a0e3
	bl       Thunk_020AC558           ; 020B5FBC 65d9ffeb
	ldr      r2, [r4, #0xd4]          ; 020B5FC0 d42094e5
	mov      r1, r0                   ; 020B5FC4 0010a0e1
	add      r2, r2, #1               ; 020B5FC8 012082e2
	lsl      r2, r2, #0x10            ; 020B5FCC 0228a0e1
	asr      r2, r2, #0x10            ; 020B5FD0 4228a0e1
	str      r2, [sp]                 ; 020B5FD4 00208de5
	ldr      r2, [r4, #0xc4]          ; 020B5FD8 c42094e5
	ldr      r3, [r4, #0xc8]          ; 020B5FDC c83094e5
	lsl      r2, r2, #0x10            ; 020B5FE0 0228a0e1
	lsl      r3, r3, #0x10            ; 020B5FE4 0338a0e1
	mov      r0, r6                   ; 020B5FE8 0600a0e1
	asr      r2, r2, #0x10            ; 020B5FEC 4228a0e1
	asr      r3, r3, #0x10            ; 020B5FF0 4338a0e1
	bl       Sub_020B8128             ; 020B5FF4 4b0800eb
	mov      r0, #1                   ; 020B5FF8 0100a0e3
	bl       Thunk_020AC558           ; 020B5FFC 55d9ffeb
	ldr      r2, [r4, #0xd4]          ; 020B6000 d42094e5
	mov      r1, r0                   ; 020B6004 0010a0e1
	add      r2, r2, #2               ; 020B6008 022082e2
	lsl      r2, r2, #0x10            ; 020B600C 0228a0e1
	asr      r2, r2, #0x10            ; 020B6010 4228a0e1
	str      r2, [sp]                 ; 020B6014 00208de5
	ldr      r2, [r4, #0xc4]          ; 020B6018 c42094e5
	ldr      r3, [r4, #0xc8]          ; 020B601C c83094e5
	lsl      r2, r2, #0x10            ; 020B6020 0228a0e1
	lsl      r3, r3, #0x10            ; 020B6024 0338a0e1
	mov      r0, r5                   ; 020B6028 0500a0e1
	asr      r2, r2, #0x10            ; 020B602C 4228a0e1
	asr      r3, r3, #0x10            ; 020B6030 4338a0e1
	bl       Sub_020B8128             ; 020B6034 3b0800eb
	ldrsh    r0, [r4, #0x9e]          ; 020B6038 fe09d4e1
	ldr      r1, [r4, #0xcc]          ; 020B603C cc1094e5
	bl       MsgGetString             ; 020B6040 09beffeb
	ldr      r1, [r4, #0xcc]          ; 020B6044 cc1094e5
	cmp      r1, #5                   ; 020B6048 050051e3
	bne      .loc_020B605C            ; 020B604C 0200001a
	ldrsh    r0, [r4, #0x9e]          ; 020B6050 fe09d4e1
	mov      r1, #0x25                ; 020B6054 2510a0e3
	bl       MsgGetString             ; 020B6058 03beffeb
.loc_020B605C:
	mvn      r2, #0                   ; 020B605C 0020e0e3
	mov      r1, #0                   ; 020B6060 0010a0e3
	str      r2, [sp]                 ; 020B6064 00208de5
	ldr      r5, [pc, #0x34]          ; 020B6068 34509fe5
	str      r0, [sp, #4]             ; 020B606C 04008de5
	mov      r0, r5                   ; 020B6070 0500a0e1
	mov      r2, r1                   ; 020B6074 0120a0e1
	mov      r3, r1                   ; 020B6078 0130a0e1
	bl       CanvasDrawText           ; 020B607C 7e4cffeb
	mov      r0, r5                   ; 020B6080 0500a0e1
	bl       CanvasUpload             ; 020B6084 864cffeb
	ldr      r0, [r4, #0x80]          ; 020B6088 800094e5
	orr      r0, r0, #0x12            ; 020B608C 120080e3
	str      r0, [r4, #0x80]          ; 020B6090 800084e5
	add      sp, sp, #8               ; 020B6094 08d08de2
	pop      {r4, r5, r6, pc}         ; 020B6098 7080bde8
	.word    0x0223A8A0          ; 020B609C
	.word    0x0223A7F8          ; 020B60A0
	.word    0x0223A7FC          ; 020B60A4
	.word    0x0223A84C          ; 020B60A8


Sub_020B60AC::
; General logic (not yet identified)
; arm at 0x020B60AC, 0x1C8 bytes
; calls: PadGetPressed, Thunk_0207B3A0, Thunk_0207B3D0, Thunk_0207B3E0, Sub_020B5538, Sub_020B5DA0, Sub_020B63E0, Sub_020B64BC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020B60AC f8412de9
	sub      sp, sp, #0xc             ; 020B60B0 0cd04de2
	ldr      r4, [pc, #0x1b4]         ; 020B60B4 b4419fe5
	mov      r5, #0                   ; 020B60B8 0050a0e3
	ldr      r0, [r4, #0x80]          ; 020B60BC 800094e5
	tst      r0, #0xc0                ; 020B60C0 c00010e3
	addne    sp, sp, #0xc             ; 020B60C4 0cd08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 020B60C8 f881bd18
	bl       PadGetPressed            ; 020B60CC bb10ffeb
	mov      r8, r0                   ; 020B60D0 0080a0e1
	bl       Thunk_0207B3A0           ; 020B60D4 b114ffeb
	mov      r6, r5                   ; 020B60D8 0560a0e1
	mov      r7, r6                   ; 020B60DC 0670a0e1
	tst      r8, #1                   ; 020B60E0 010018e3
	movne    r6, #1                   ; 020B60E4 0160a013
	cmp      r0, #0                   ; 020B60E8 000050e3
	beq      .loc_020B6138            ; 020B60EC 1100000a
	bl       Thunk_0207B3D0           ; 020B60F0 b614ffeb
	mov      r7, r0                   ; 020B60F4 0070a0e1
	bl       Thunk_0207B3E0           ; 020B60F8 b814ffeb
	mov      r1, r0                   ; 020B60FC 0010a0e1
	lsl      r0, r7, #0x10            ; 020B6100 0708a0e1
	lsl      r1, r1, #0x10            ; 020B6104 0118a0e1
	add      r3, sp, #8               ; 020B6108 08308de2
	str      r3, [sp]                 ; 020B610C 00308de5
	asr      r0, r0, #0x10            ; 020B6110 4008a0e1
	asr      r1, r1, #0x10            ; 020B6114 4118a0e1
	add      r2, sp, #4               ; 020B6118 04208de2
	add      r3, sp, #6               ; 020B611C 06308de2
	bl       Sub_020B5538             ; 020B6120 04fdffeb
	mov      r7, r0                   ; 020B6124 0070a0e1
	lsl      r0, r7, #0x10            ; 020B6128 0708a0e1
	lsr      r0, r0, #0x10            ; 020B612C 2008a0e1
	cmp      r0, #1                   ; 020B6130 010050e3
	movls    r6, #2                   ; 020B6134 0260a093
.loc_020B6138:
	cmp      r6, #0                   ; 020B6138 000056e3
	bne      .loc_020B6148            ; 020B613C 0100001a
	tst      r8, #2                   ; 020B6140 020018e3
	movne    r6, #3                   ; 020B6144 0360a013
.loc_020B6148:
	cmp      r6, #0                   ; 020B6148 000056e3
	beq      .loc_020B61A4            ; 020B614C 1400000a
	sub      r0, r6, #1               ; 020B6150 010046e2
	lsl      r0, r0, #0x10            ; 020B6154 0008a0e1
	asr      r0, r0, #0x10            ; 020B6158 4008a0e1
	lsl      r0, r0, #0x10            ; 020B615C 0008a0e1
	lsr      r0, r0, #0x10            ; 020B6160 2008a0e1
	cmp      r0, #1                   ; 020B6164 010050e3
	bhi      .loc_020B6194            ; 020B6168 0900008a
	bl       Sub_020B5DA0             ; 020B616C 0bffffeb
	bl       Sub_020B63E0             ; 020B6170 9a0000eb
	mov      r0, r5                   ; 020B6174 0500a0e1
	bl       Sub_020B64BC             ; 020B6178 cf0000eb
	bl       Sub_020B6648             ; 020B617C 310100eb
	mov      r0, r5                   ; 020B6180 0500a0e1
	bl       Sub_020B6918             ; 020B6184 e30100eb
	bl       Sub_020B6A00             ; 020B6188 1c0200eb
	bl       Sub_020B6AEC             ; 020B618C 560200eb
	b        .loc_020B61A4            ; 020B6190 030000ea
.loc_020B6194:
	cmp      r6, #3                   ; 020B6194 030056e3
	bne      .loc_020B61A4            ; 020B6198 0100001a
	mov      r0, #1                   ; 020B619C 0100a0e3
	bl       Sub_020B64BC             ; 020B61A0 c50000eb
.loc_020B61A4:
	ldr      r0, [r4, #0x80]          ; 020B61A4 800094e5
	tst      r0, #2                   ; 020B61A8 020010e3
	addne    sp, sp, #0xc             ; 020B61AC 0cd08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 020B61B0 f881bd18
	tst      r8, #0x200               ; 020B61B4 020c18e3
	bne      .loc_020B61CC            ; 020B61B8 0300001a
	cmp      r7, #2                   ; 020B61BC 020057e3
	ldrsheq  r0, [sp, #8]             ; 020B61C0 f800dd01
	cmpeq    r0, #0                   ; 020B61C4 00005003
	bne      .loc_020B6200            ; 020B61C8 0c00001a
.loc_020B61CC:
	ldrsh    r0, [r4, #0x9a]          ; 020B61CC fa09d4e1
	sub      r0, r0, #1               ; 020B61D0 010040e2
	strh     r0, [r4, #0x9a]          ; 020B61D4 ba09c4e1
	ldrsh    r0, [r4, #0x9a]          ; 020B61D8 fa09d4e1
	cmp      r0, #0                   ; 020B61DC 000050e3
	strhle   r5, [r4, #0x9a]          ; 020B61E0 ba59c4d1
	ldr      r1, [r4, #0x80]          ; 020B61E4 801094e5
	mov      r0, #0                   ; 020B61E8 0000a0e3
	orr      r1, r1, #2               ; 020B61EC 021081e3
	str      r1, [r4, #0x80]          ; 020B61F0 801084e5
	bl       SoundEffectPlay          ; 020B61F4 f657ffeb
	add      sp, sp, #0xc             ; 020B61F8 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020B61FC f881bde8
.loc_020B6200:
	tst      r8, #0x100               ; 020B6200 010c18e3
	bne      .loc_020B621C            ; 020B6204 0400001a
	cmp      r7, #2                   ; 020B6208 020057e3
	ldrsheq  r0, [sp, #8]             ; 020B620C f800dd01
	cmpeq    r0, #1                   ; 020B6210 01005003
	addne    sp, sp, #0xc             ; 020B6214 0cd08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 020B6218 f881bd18
.loc_020B621C:
	ldrsh    r0, [r4, #0x9a]          ; 020B621C fa09d4e1
	add      r0, r0, #1               ; 020B6220 010080e2
	strh     r0, [r4, #0x9a]          ; 020B6224 ba09c4e1
	ldr      r0, [r4, #0x80]          ; 020B6228 800094e5
	tst      r0, #0x100               ; 020B622C 010c10e3
	beq      .loc_020B6244            ; 020B6230 0300000a
	ldr      r1, [r4, #0xd0]          ; 020B6234 d01094e5
	ldrsh    r0, [r4, #0x9a]          ; 020B6238 fa09d4e1
	sub      r1, r1, #1               ; 020B623C 011041e2
	b        .loc_020B624C            ; 020B6240 010000ea
.loc_020B6244:
	ldrsh    r1, [r4, #0x98]          ; 020B6244 f819d4e1
	ldrsh    r0, [r4, #0x9a]          ; 020B6248 fa09d4e1
.loc_020B624C:
	cmp      r0, r1                   ; 020B624C 010050e1
	strhge   r1, [r4, #0x9a]          ; 020B6250 ba19c4a1
	ldr      r1, [r4, #0x80]          ; 020B6254 801094e5
	mov      r0, #0                   ; 020B6258 0000a0e3
	orr      r1, r1, #2               ; 020B625C 021081e3
	str      r1, [r4, #0x80]          ; 020B6260 801084e5
	bl       SoundEffectPlay          ; 020B6264 da57ffeb
	add      sp, sp, #0xc             ; 020B6268 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020B626C f881bde8
	.word    0x0223A8A0          ; 020B6270


Sub_020B6274::
; Uses multiply instructions
; arm at 0x020B6274, 0x8C bytes
; calls: ObjFlagsSet, ObjFlagsClear, Sub_020AC51C, Sub_020AC508, ObjSetPosition, Sub_020B6ED0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B6274 70402de9
	ldr      r4, [pc, #0x7c]          ; 020B6278 7c409fe5
	ldr      r0, [r4, #0x80]          ; 020B627C 800094e5
	tst      r0, #2                   ; 020B6280 020010e3
	popeq    {r4, r5, r6, pc}         ; 020B6284 7080bd08
	tst      r0, #1                   ; 020B6288 010010e3
	ldr      r0, [r4, #4]             ; 020B628C 040094e5
	mov      r1, #2                   ; 020B6290 0210a0e3
	beq      .loc_020B62A0            ; 020B6294 0100000a
	bl       ObjFlagsSet              ; 020B6298 793bffeb
	b        .loc_020B62E4            ; 020B629C 100000ea
.loc_020B62A0:
	bl       ObjFlagsClear            ; 020B62A0 813bffeb
	mov      r6, #0                   ; 020B62A4 0060a0e3
	mov      r0, r6                   ; 020B62A8 0600a0e1
	bl       Sub_020AC51C             ; 020B62AC 9ad8ffeb
	mov      r5, r0                   ; 020B62B0 0050a0e1
	mov      r0, r6                   ; 020B62B4 0600a0e1
	bl       Sub_020AC508             ; 020B62B8 92d8ffeb
	ldrsh    r1, [r4, #0x9a]          ; 020B62BC fa19d4e1
	smlabb   r0, r1, r5, r0           ; 020B62C0 810500e1
	lsl      r1, r0, #0x10            ; 020B62C4 0018a0e1
	mov      r0, #1                   ; 020B62C8 0100a0e3
	asr      r5, r1, #0x10            ; 020B62CC 4158a0e1
	bl       Sub_020AC508             ; 020B62D0 8cd8ffeb
	mov      r2, r0                   ; 020B62D4 0020a0e1
	ldr      r0, [r4, #4]             ; 020B62D8 040094e5
	mov      r1, r5                   ; 020B62DC 0510a0e1
	bl       ObjSetPosition           ; 020B62E0 df3affeb
.loc_020B62E4:
	bl       Sub_020B6ED0             ; 020B62E4 f90200eb
	ldr      r0, [pc, #0xc]           ; 020B62E8 0c009fe5
	ldr      r1, [r0, #0x80]          ; 020B62EC 801090e5
	bic      r1, r1, #2               ; 020B62F0 0210c1e3
	str      r1, [r0, #0x80]          ; 020B62F4 801080e5
	pop      {r4, r5, r6, pc}         ; 020B62F8 7080bde8
	.word    0x0223A8A0          ; 020B62FC


Sub_020B6300::
; General logic (not yet identified)
; arm at 0x020B6300, 0x3C bytes
; calls: ObjSetPosition, Sub_020B6DF8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020B6300 10402de9
	ldr      r4, [pc, #0x2c]          ; 020B6304 2c409fe5
	ldr      r0, [r4, #0x80]          ; 020B6308 800094e5
	tst      r0, #8                   ; 020B630C 080010e3
	beq      .loc_020B6330            ; 020B6310 0600000a
	ldrsh    r1, [r4, #0x90]          ; 020B6314 f019d4e1
	ldrsh    r2, [r4, #0x92]          ; 020B6318 f229d4e1
	ldr      r0, [r4]                 ; 020B631C 000094e5
	bl       ObjSetPosition           ; 020B6320 cf3affeb
	ldr      r0, [r4, #0x80]          ; 020B6324 800094e5
	bic      r0, r0, #8               ; 020B6328 0800c0e3
	str      r0, [r4, #0x80]          ; 020B632C 800084e5
.loc_020B6330:
	bl       Sub_020B6DF8             ; 020B6330 b00200eb
	pop      {r4, pc}                 ; 020B6334 1080bde8
	.word    0x0223A8A0          ; 020B6338


Sub_020B633C::
; General logic (not yet identified)
; arm at 0x020B633C, 0x74 bytes
; calls: CanvasClear, CanvasDrawText, CanvasUpload
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B633C 38402de9
	sub      sp, sp, #8               ; 020B6340 08d04de2
	ldr      r4, [pc, #0x58]          ; 020B6344 58409fe5
	ldr      r0, [r4, #0x80]          ; 020B6348 800094e5
	tst      r0, #0x10                ; 020B634C 100010e3
	addeq    sp, sp, #8               ; 020B6350 08d08d02
	popeq    {r3, r4, r5, pc}         ; 020B6354 3880bd08
	ldr      r5, [pc, #0x48]          ; 020B6358 48509fe5
	mov      r0, r5                   ; 020B635C 0500a0e1
	bl       CanvasClear              ; 020B6360 da4bffeb
	mov      r1, #0                   ; 020B6364 0010a0e3
	mvn      r0, #0                   ; 020B6368 0000e0e3
	ldr      ip, [pc, #0x38]          ; 020B636C 38c09fe5
	str      r0, [sp]                 ; 020B6370 00008de5
	mov      r0, r5                   ; 020B6374 0500a0e1
	mov      r2, r1                   ; 020B6378 0120a0e1
	mov      r3, r1                   ; 020B637C 0130a0e1
	str      ip, [sp, #4]             ; 020B6380 04c08de5
	bl       CanvasDrawText           ; 020B6384 bc4bffeb
	mov      r0, r5                   ; 020B6388 0500a0e1
	bl       CanvasUpload             ; 020B638C c44bffeb
	ldr      r0, [r4, #0x80]          ; 020B6390 800094e5
	bic      r0, r0, #0x10            ; 020B6394 1000c0e3
	str      r0, [r4, #0x80]          ; 020B6398 800084e5
	add      sp, sp, #8               ; 020B639C 08d08de2
	pop      {r3, r4, r5, pc}         ; 020B63A0 3880bde8
	.word    0x0223A8A0          ; 020B63A4
	.word    0x0223A84C          ; 020B63A8
	.word    0x0223A948          ; 020B63AC


Sub_020B63B0::
; Leaf function (calls nothing)
; arm at 0x020B63B0, 0x30 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x0215A290
	ldr      ip, [pc, #0x24]          ; 020B63B0 24c09fe5
	lsl      r3, r1, #1               ; 020B63B4 8130a0e1
	ldr      ip, [ip, r0, lsl #2]     ; 020B63B8 00c19ce7
	add      r0, r3, #1               ; 020B63BC 010083e2
	ldr      r3, [ip, r2, lsl #2]     ; 020B63C0 02319ce7
	ldrb     r2, [r3, r0]             ; 020B63C4 0020d3e7
	ldrb     r0, [r3, r1, lsl #1]     ; 020B63C8 8100d3e7
	add      r0, r0, r2, lsl #8       ; 020B63CC 020480e0
	lsl      r0, r0, #0x10            ; 020B63D0 0008a0e1
	lsr      r0, r0, #0x10            ; 020B63D4 2008a0e1
	bx       lr                       ; 020B63D8 1eff2fe1
	.word    0x0215A290          ; 020B63DC


Sub_020B63E0::
; General logic (not yet identified)
; arm at 0x020B63E0, 0xDC bytes
; calls: Sub_020B63B0, ObjSetAnim, SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B63E0 38402de9
	ldr      r4, [pc, #0xc8]          ; 020B63E4 c8409fe5
	ldrsh    r0, [r4, #0x9c]          ; 020B63E8 fc09d4e1
	cmn      r0, #1                   ; 020B63EC 010070e3
	popne    {r3, r4, r5, pc}         ; 020B63F0 3880bd18
	ldrsh    r0, [r4, #0x96]          ; 020B63F4 f609d4e1
	ldrsh    r1, [r4, #0x8c]          ; 020B63F8 fc18d4e1
	ldrsh    r2, [r4, #0x8e]          ; 020B63FC fe28d4e1
	bl       Sub_020B63B0             ; 020B6400 eaffffeb
	ldrsh    r3, [r4, #0x9a]          ; 020B6404 fa39d4e1
	ldr      r2, [pc, #0xa8]          ; 020B6408 a8209fe5
	mov      r1, #0                   ; 020B640C 0010a0e3
	lsl      r3, r3, #1               ; 020B6410 8330a0e1
	strh     r0, [r2, r3]             ; 020B6414 b30082e1
	ldr      r0, [r4, #0x80]          ; 020B6418 800094e5
	orr      r0, r0, #0x10            ; 020B641C 100080e3
	str      r0, [r4, #0x80]          ; 020B6420 800084e5
	ldrsh    r2, [r4, #0x9a]          ; 020B6424 fa29d4e1
	ldrsh    r0, [r4, #0x98]          ; 020B6428 f809d4e1
	cmp      r2, r0                   ; 020B642C 000052e1
	ldr      r0, [r4, #0xd0]          ; 020B6430 d00094e5
	moveq    r1, #1                   ; 020B6434 0110a003
	sub      r0, r0, #1               ; 020B6438 010040e2
	cmp      r2, r0                   ; 020B643C 000052e1
	ldrge    r0, [r4, #0x80]          ; 020B6440 800094a5
	orrge    r0, r0, #0x100           ; 020B6444 010c80a3
	strge    r0, [r4, #0x80]          ; 020B6448 800084a5
	ldrsh    r0, [r4, #0x9a]          ; 020B644C fa09d4e1
	add      r0, r0, #1               ; 020B6450 010080e2
	strh     r0, [r4, #0x9a]          ; 020B6454 ba09c4e1
	ldr      r2, [r4, #0xd0]          ; 020B6458 d02094e5
	ldrsh    r0, [r4, #0x9a]          ; 020B645C fa09d4e1
	sub      r2, r2, #1               ; 020B6460 012042e2
	cmp      r0, r2                   ; 020B6464 020050e1
	strhge   r2, [r4, #0x9a]          ; 020B6468 ba29c4a1
	cmp      r1, #1                   ; 020B646C 010051e3
	bne      .loc_020B648C            ; 020B6470 0500001a
	ldr      r0, [r4, #0x80]          ; 020B6474 800094e5
	tst      r0, #0x100               ; 020B6478 010c10e3
	ldrsh    r0, [r4, #0x9a]          ; 020B647C fa09d4e1
	strheq   r0, [r4, #0x98]          ; 020B6480 b809c401
	addne    r0, r0, #1               ; 020B6484 01008012
	strhne   r0, [r4, #0x98]          ; 020B6488 b809c411
.loc_020B648C:
	ldr      r0, [r4, #0x80]          ; 020B648C 800094e5
	mov      r5, #1                   ; 020B6490 0150a0e3
	orr      r0, r0, #2               ; 020B6494 020080e3
	str      r0, [r4, #0x80]          ; 020B6498 800084e5
	ldr      r0, [r4]                 ; 020B649C 000094e5
	mov      r1, r5                   ; 020B64A0 0510a0e1
	bl       ObjSetAnim               ; 020B64A4 953affeb
	mov      r0, r5                   ; 020B64A8 0500a0e1
	bl       SoundEffectPlay          ; 020B64AC 4857ffeb
	pop      {r3, r4, r5, pc}         ; 020B64B0 3880bde8
	.word    0x0223A8A0          ; 020B64B4
	.word    0x0223A948          ; 020B64B8


Sub_020B64BC::
; Contains a loop
; arm at 0x020B64BC, 0x18C bytes
; calls: SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020B64BC 10402de9
	ldr      r4, [pc, #0x178]         ; 020B64C0 78419fe5
	mov      r1, #0                   ; 020B64C4 0010a0e3
	ldrsh    r2, [r4, #0x9a]          ; 020B64C8 fa29d4e1
	cmp      r2, #0                   ; 020B64CC 000052e3
	ldrge    ip, [r4, #0xd0]          ; 020B64D0 d0c094a5
	cmpge    ip, r2                   ; 020B64D4 02005ca1
	pople    {r4, pc}                 ; 020B64D8 1080bdd8
	ldrsh    r3, [r4, #0x98]          ; 020B64DC f839d4e1
	cmp      r3, r2                   ; 020B64E0 020053e1
	ble      .loc_020B64F4            ; 020B64E4 020000da
	sub      r3, ip, #1               ; 020B64E8 01304ce2
	cmp      r2, r3                   ; 020B64EC 030052e1
	bne      .loc_020B64FC            ; 020B64F0 0100001a
.loc_020B64F4:
	mov      ip, #1                   ; 020B64F4 01c0a0e3
	b        .loc_020B6500            ; 020B64F8 000000ea
.loc_020B64FC:
	mov      ip, r1                   ; 020B64FC 01c0a0e1
.loc_020B6500:
	cmp      r0, #0                   ; 020B6500 000050e3
	mov      r3, #0                   ; 020B6504 0030a0e3
	bne      .loc_020B651C            ; 020B6508 0300001a
	ldrsh    r0, [r4, #0x9c]          ; 020B650C fc09d4e1
	cmp      r0, #0xc                 ; 020B6510 0c0050e3
	moveq    r3, #1                   ; 020B6514 0130a003
	b        .loc_020B6520            ; 020B6518 000000ea
.loc_020B651C:
	mov      r3, #1                   ; 020B651C 0130a0e3
.loc_020B6520:
	cmp      r3, #1                   ; 020B6520 010053e3
	popne    {r4, pc}                 ; 020B6524 1080bd18
	cmp      ip, #0                   ; 020B6528 00005ce3
	mov      r0, #0                   ; 020B652C 0000a0e3
	bne      .loc_020B6594            ; 020B6530 1700001a
	ldr      r3, [pc, #0x108]         ; 020B6534 08319fe5
	lsl      ip, r2, #1               ; 020B6538 82c0a0e1
	strh     r0, [r3, ip]             ; 020B653C bc0083e1
	cmp      r2, #0xc                 ; 020B6540 0c0052e3
	bge      .loc_020B6568            ; 020B6544 070000aa
.loc_020B6548:
	add      ip, r4, r2, lsl #1       ; 020B6548 82c084e0
	add      r2, r2, #1               ; 020B654C 012082e2
	ldrh     r3, [ip, #0xaa]          ; 020B6550 ba3adce1
	lsl      r2, r2, #0x10            ; 020B6554 0228a0e1
	asr      r2, r2, #0x10            ; 020B6558 4228a0e1
	strh     r3, [ip, #0xa8]          ; 020B655C b83acce1
	cmp      r2, #0xc                 ; 020B6560 0c0052e3
	blt      .loc_020B6548            ; 020B6564 f7ffffba
.loc_020B6568:
	ldrsh    r2, [r4, #0x98]          ; 020B6568 f829d4e1
	sub      r2, r2, #1               ; 020B656C 012042e2
	strh     r2, [r4, #0x98]          ; 020B6570 b829c4e1
	ldrsh    r2, [r4, #0x98]          ; 020B6574 f829d4e1
	cmp      r2, #0                   ; 020B6578 000052e3
	strhle   r1, [r4, #0x98]          ; 020B657C b819c4d1
	ldrsh    r2, [r4, #0x98]          ; 020B6580 f829d4e1
	ldrsh    r1, [r4, #0x9a]          ; 020B6584 fa19d4e1
	cmp      r2, r1                   ; 020B6588 010052e1
	strhle   r2, [r4, #0x9a]          ; 020B658C ba29c4d1
	b        .loc_020B6614            ; 020B6590 1f0000ea
.loc_020B6594:
	cmp      r2, #0                   ; 020B6594 000052e3
	moveq    r0, #1                   ; 020B6598 0100a003
	beq      .loc_020B6614            ; 020B659C 1c00000a
	ldr      r3, [r4, #0x80]          ; 020B65A0 803094e5
	tst      r3, #0x100               ; 020B65A4 010c13e3
	beq      .loc_020B65D4            ; 020B65A8 0900000a
	ldr      r1, [pc, #0x90]          ; 020B65AC 90109fe5
	lsl      r2, r2, #1               ; 020B65B0 8220a0e1
	strh     r0, [r1, r2]             ; 020B65B4 b20081e1
	ldrsh    r1, [r4, #0x98]          ; 020B65B8 f819d4e1
	sub      r1, r1, #1               ; 020B65BC 011041e2
	strh     r1, [r4, #0x98]          ; 020B65C0 b819c4e1
	ldrsh    r1, [r4, #0x98]          ; 020B65C4 f819d4e1
	cmp      r1, #0                   ; 020B65C8 000051e3
	strhle   r0, [r4, #0x98]          ; 020B65CC b809c4d1
	b        .loc_020B6614            ; 020B65D0 0f0000ea
.loc_020B65D4:
	sub      r3, r2, #1               ; 020B65D4 013042e2
	ldr      r2, [pc, #0x64]          ; 020B65D8 64209fe5
	lsl      r3, r3, #1               ; 020B65DC 8330a0e1
	strh     r0, [r2, r3]             ; 020B65E0 b30082e1
	ldrsh    r2, [r4, #0x98]          ; 020B65E4 f829d4e1
	sub      r2, r2, #1               ; 020B65E8 012042e2
	strh     r2, [r4, #0x98]          ; 020B65EC b829c4e1
	ldrsh    r2, [r4, #0x98]          ; 020B65F0 f829d4e1
	cmp      r2, #0                   ; 020B65F4 000052e3
	strhle   r0, [r4, #0x98]          ; 020B65F8 b809c4d1
	ldrsh    r2, [r4, #0x9a]          ; 020B65FC fa29d4e1
	sub      r2, r2, #1               ; 020B6600 012042e2
	strh     r2, [r4, #0x9a]          ; 020B6604 ba29c4e1
	ldrsh    r2, [r4, #0x9a]          ; 020B6608 fa29d4e1
	cmp      r2, #0                   ; 020B660C 000052e3
	strhle   r1, [r4, #0x9a]          ; 020B6610 ba19c4d1
.loc_020B6614:
	cmp      r0, #0                   ; 020B6614 000050e3
	bne      .loc_020B6630            ; 020B6618 0400001a
	ldr      r1, [r4, #0x80]          ; 020B661C 801094e5
	mov      r0, #2                   ; 020B6620 0200a0e3
	orr      r1, r1, #0x12            ; 020B6624 121081e3
	str      r1, [r4, #0x80]          ; 020B6628 801084e5
	bl       SoundEffectPlay          ; 020B662C e856ffeb
.loc_020B6630:
	ldr      r0, [r4, #0x80]          ; 020B6630 800094e5
	bic      r0, r0, #0x100           ; 020B6634 010cc0e3
	str      r0, [r4, #0x80]          ; 020B6638 800084e5
	pop      {r4, pc}                 ; 020B663C 1080bde8
	.word    0x0223A8A0          ; 020B6640
	.word    0x0223A948          ; 020B6644


Sub_020B6648::
; Uses multiply instructions
; arm at 0x020B6648, 0x238 bytes
; calls: SoundEffectPlay, Sub_020B6880, Sub_020AC61C, Sub_020B63B0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B6648 f8402de9
	sub      sp, sp, #8               ; 020B664C 08d04de2
	ldr      r4, [pc, #0x220]         ; 020B6650 20429fe5
	ldrsh    r7, [r4, #0x9a]          ; 020B6654 fa79d4e1
	cmp      r7, #0                   ; 020B6658 000057e3
	ldrge    r0, [r4, #0xd0]          ; 020B665C d00094a5
	cmpge    r0, r7                   ; 020B6660 070050a1
	addle    sp, sp, #8               ; 020B6664 08d08dd2
	pople    {r3, r4, r5, r6, r7, pc} ; 020B6668 f880bdd8
	ldrsh    r0, [r4, #0x9c]          ; 020B666C fc09d4e1
	sub      r0, r0, #9               ; 020B6670 090040e2
	lsl      r0, r0, #0x10            ; 020B6674 0008a0e1
	asr      r0, r0, #0x10            ; 020B6678 4008a0e1
	lsl      r0, r0, #0x10            ; 020B667C 0008a0e1
	lsr      r0, r0, #0x10            ; 020B6680 2008a0e1
	cmp      r0, #2                   ; 020B6684 020050e3
	addhi    sp, sp, #8               ; 020B6688 08d08d82
	pophi    {r3, r4, r5, r6, r7, pc} ; 020B668C f880bd88
	ldr      r0, [r4, #0x80]          ; 020B6690 800094e5
	tst      r0, #0x100               ; 020B6694 010c10e3
	bne      .loc_020B66BC            ; 020B6698 0700001a
	sub      r0, r7, #1               ; 020B669C 010047e2
	lsl      r0, r0, #0x10            ; 020B66A0 0008a0e1
	asrs     r7, r0, #0x10            ; 020B66A4 4078b0e1
	bpl      .loc_020B66BC            ; 020B66A8 0300005a
	mov      r0, #3                   ; 020B66AC 0300a0e3
	bl       SoundEffectPlay          ; 020B66B0 c756ffeb
	add      sp, sp, #8               ; 020B66B4 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020B66B8 f880bde8
.loc_020B66BC:
	ldr      r0, [pc, #0x1b8]         ; 020B66BC b8019fe5
	lsl      r1, r7, #1               ; 020B66C0 8710a0e1
	ldrh     r0, [r0, r1]             ; 020B66C4 b10090e1
	add      r1, sp, #0               ; 020B66C8 00108de2
	add      r2, sp, #2               ; 020B66CC 02208de2
	add      r3, sp, #4               ; 020B66D0 04308de2
	mov      r6, #0                   ; 020B66D4 0060a0e3
	bl       Sub_020B6880             ; 020B66D8 680000eb
	cmp      r0, #1                   ; 020B66DC 010050e3
	addne    sp, sp, #8               ; 020B66E0 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 020B66E4 f880bd18
	ldrsh    r2, [sp]                 ; 020B66E8 f020dde1
	lsr      r1, r2, #0x1f            ; 020B66EC a21fa0e1
	rsb      r0, r1, r2, lsl #30      ; 020B66F0 020f61e0
	add      r0, r1, r0, ror #30      ; 020B66F4 600f81e0
	strh     r0, [sp]                 ; 020B66F8 b000cde1
	asr      r0, r2, #1               ; 020B66FC c200a0e1
	ldrsh    r1, [r4, #0x9c]          ; 020B6700 fc19d4e1
	add      r0, r2, r0, lsr #30      ; 020B6704 200f82e0
	lsl      r0, r0, #0xe             ; 020B6708 0007a0e1
	cmp      r1, #9                   ; 020B670C 090051e3
	asr      r5, r0, #0x10            ; 020B6710 4058a0e1
	bne      .loc_020B6778            ; 020B6714 1700001a
	ldrsh    r3, [sp, #2]             ; 020B6718 f230dde1
	ldrsh    r2, [sp, #4]             ; 020B671C f420dde1
	mov      r1, #0xe                 ; 020B6720 0e10a0e3
	ldrsh    r0, [sp]                 ; 020B6724 f000dde1
	smlabb   r1, r2, r1, r3           ; 020B6728 823101e1
	bl       Sub_020AC61C             ; 020B672C bad7ffeb
	tst      r0, #0x200               ; 020B6730 020c10e3
	beq      .loc_020B6770            ; 020B6734 0d00000a
	cmp      r5, #1                   ; 020B6738 010055e3
	ldrsheq  r0, [sp]                 ; 020B673C f000dd01
	ldrsh    r1, [sp, #2]             ; 020B6740 f210dde1
	ldrsh    r2, [sp, #4]             ; 020B6744 f420dde1
	ldrshne  r0, [sp]                 ; 020B6748 f000dd11
	addne    r0, r0, #4               ; 020B674C 04008012
	lslne    r0, r0, #0x10            ; 020B6750 0008a011
	asrne    r0, r0, #0x10            ; 020B6754 4008a011
	bl       Sub_020B63B0             ; 020B6758 14ffffeb
	ldr      r1, [pc, #0x118]         ; 020B675C 18119fe5
	lsl      r2, r7, #1               ; 020B6760 8720a0e1
	strh     r0, [r1, r2]             ; 020B6764 b20081e1
	mov      r6, #1                   ; 020B6768 0160a0e3
	b        .loc_020B6778            ; 020B676C 010000ea
.loc_020B6770:
	mov      r0, #3                   ; 020B6770 0300a0e3
	bl       SoundEffectPlay          ; 020B6774 9656ffeb
.loc_020B6778:
	ldrsh    r0, [r4, #0x9c]          ; 020B6778 fc09d4e1
	cmp      r0, #0xa                 ; 020B677C 0a0050e3
	bne      .loc_020B67E4            ; 020B6780 1700001a
	ldrsh    r3, [sp, #2]             ; 020B6784 f230dde1
	ldrsh    r2, [sp, #4]             ; 020B6788 f420dde1
	mov      r1, #0xe                 ; 020B678C 0e10a0e3
	ldrsh    r0, [sp]                 ; 020B6790 f000dde1
	smlabb   r1, r2, r1, r3           ; 020B6794 823101e1
	bl       Sub_020AC61C             ; 020B6798 9fd7ffeb
	tst      r0, #0x400               ; 020B679C 010b10e3
	beq      .loc_020B67DC            ; 020B67A0 0d00000a
	cmp      r5, #2                   ; 020B67A4 020055e3
	ldrsheq  r0, [sp]                 ; 020B67A8 f000dd01
	ldrsh    r1, [sp, #2]             ; 020B67AC f210dde1
	ldrsh    r2, [sp, #4]             ; 020B67B0 f420dde1
	ldrshne  r0, [sp]                 ; 020B67B4 f000dd11
	addne    r0, r0, #8               ; 020B67B8 08008012
	lslne    r0, r0, #0x10            ; 020B67BC 0008a011
	asrne    r0, r0, #0x10            ; 020B67C0 4008a011
	bl       Sub_020B63B0             ; 020B67C4 f9feffeb
	ldr      r1, [pc, #0xac]          ; 020B67C8 ac109fe5
	lsl      r2, r7, #1               ; 020B67CC 8720a0e1
	strh     r0, [r1, r2]             ; 020B67D0 b20081e1
	mov      r6, #1                   ; 020B67D4 0160a0e3
	b        .loc_020B67E4            ; 020B67D8 010000ea
.loc_020B67DC:
	mov      r0, #3                   ; 020B67DC 0300a0e3
	bl       SoundEffectPlay          ; 020B67E0 7b56ffeb
.loc_020B67E4:
	ldrsh    r0, [r4, #0x9c]          ; 020B67E4 fc09d4e1
	cmp      r0, #0xb                 ; 020B67E8 0b0050e3
	bne      .loc_020B6850            ; 020B67EC 1700001a
	ldrsh    r3, [sp, #2]             ; 020B67F0 f230dde1
	ldrsh    r2, [sp, #4]             ; 020B67F4 f420dde1
	mov      r1, #0xe                 ; 020B67F8 0e10a0e3
	ldrsh    r0, [sp]                 ; 020B67FC f000dde1
	smlabb   r1, r2, r1, r3           ; 020B6800 823101e1
	bl       Sub_020AC61C             ; 020B6804 84d7ffeb
	tst      r0, #0x800               ; 020B6808 020b10e3
	beq      .loc_020B6848            ; 020B680C 0d00000a
	cmp      r5, #3                   ; 020B6810 030055e3
	ldrsheq  r0, [sp]                 ; 020B6814 f000dd01
	ldrsh    r1, [sp, #2]             ; 020B6818 f210dde1
	ldrsh    r2, [sp, #4]             ; 020B681C f420dde1
	ldrshne  r0, [sp]                 ; 020B6820 f000dd11
	addne    r0, r0, #0xc             ; 020B6824 0c008012
	lslne    r0, r0, #0x10            ; 020B6828 0008a011
	asrne    r0, r0, #0x10            ; 020B682C 4008a011
	bl       Sub_020B63B0             ; 020B6830 defeffeb
	ldr      r1, [pc, #0x40]          ; 020B6834 40109fe5
	lsl      r2, r7, #1               ; 020B6838 8720a0e1
	strh     r0, [r1, r2]             ; 020B683C b20081e1
	mov      r6, #1                   ; 020B6840 0160a0e3
	b        .loc_020B6850            ; 020B6844 010000ea
.loc_020B6848:
	mov      r0, #3                   ; 020B6848 0300a0e3
	bl       SoundEffectPlay          ; 020B684C 6056ffeb
.loc_020B6850:
	cmp      r6, #1                   ; 020B6850 010056e3
	addne    sp, sp, #8               ; 020B6854 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 020B6858 f880bd18
	ldr      r1, [r4, #0x80]          ; 020B685C 801094e5
	mov      r0, #1                   ; 020B6860 0100a0e3
	orr      r1, r1, #0x12            ; 020B6864 121081e3
	str      r1, [r4, #0x80]          ; 020B6868 801084e5
	bl       SoundEffectPlay          ; 020B686C 5856ffeb
	add      sp, sp, #8               ; 020B6870 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020B6874 f880bde8
	.word    0x0223A8A0          ; 020B6878
	.word    0x0223A948          ; 020B687C


Sub_020B6880::
; Contains a loop
; arm at 0x020B6880, 0x98 bytes
; calls: Sub_020B63B0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B6880 f84f2de9
	movs     sl, r0                   ; 020B6884 00a0b0e1
	mov      r4, #0                   ; 020B6888 0040a0e3
	mov      sb, r1                   ; 020B688C 0190a0e1
	mov      r8, r2                   ; 020B6890 0280a0e1
	mov      fp, r3                   ; 020B6894 03b0a0e1
	moveq    r0, r4                   ; 020B6898 0400a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B689C f88fbd08
	mov      r7, r4                   ; 020B68A0 0470a0e1
.loc_020B68A4:
	mov      r6, r4                   ; 020B68A4 0460a0e1
.loc_020B68A8:
	mov      r5, r4                   ; 020B68A8 0450a0e1
.loc_020B68AC:
	mov      r0, r7                   ; 020B68AC 0700a0e1
	mov      r1, r5                   ; 020B68B0 0510a0e1
	mov      r2, r6                   ; 020B68B4 0620a0e1
	bl       Sub_020B63B0             ; 020B68B8 bcfeffeb
	cmp      r0, sl                   ; 020B68BC 0a0050e1
	strheq   r7, [sb]                 ; 020B68C0 b070c901
	strheq   r5, [r8]                 ; 020B68C4 b050c801
	strheq   r6, [fp]                 ; 020B68C8 b060cb01
	moveq    r0, #1                   ; 020B68CC 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B68D0 f88fbd08
	add      r0, r5, #1               ; 020B68D4 010085e2
	lsl      r0, r0, #0x10            ; 020B68D8 0008a0e1
	asr      r5, r0, #0x10            ; 020B68DC 4058a0e1
	cmp      r5, #0xd                 ; 020B68E0 0d0055e3
	blt      .loc_020B68AC            ; 020B68E4 f0ffffba
	add      r0, r6, #1               ; 020B68E8 010086e2
	lsl      r0, r0, #0x10            ; 020B68EC 0008a0e1
	asr      r6, r0, #0x10            ; 020B68F0 4068a0e1
	cmp      r6, #5                   ; 020B68F4 050056e3
	blt      .loc_020B68A8            ; 020B68F8 eaffffba
	add      r0, r7, #1               ; 020B68FC 010087e2
	lsl      r0, r0, #0x10            ; 020B6900 0008a0e1
	asr      r7, r0, #0x10            ; 020B6904 4078a0e1
	cmp      r7, #0x10                ; 020B6908 100057e3
	blt      .loc_020B68A4            ; 020B690C e4ffffba
	mov      r0, #0                   ; 020B6910 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B6914 f88fbde8


Sub_020B6918::
; Contains a loop
; arm at 0x020B6918, 0xE8 bytes
; calls: SoundEffectPlay
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020B6918 10402de9
	ldr      r1, [pc, #0xd8]          ; 020B691C d8109fe5
	mov      r2, #0                   ; 020B6920 0020a0e3
	ldrsh    r3, [r1, #0x9c]          ; 020B6924 fc39d1e1
	cmp      r3, #6                   ; 020B6928 060053e3
	beq      .loc_020B6938            ; 020B692C 0100000a
	cmp      r0, #1                   ; 020B6930 010050e3
	popne    {r4, pc}                 ; 020B6934 1080bd18
.loc_020B6938:
	mov      lr, #0                   ; 020B6938 00e0a0e3
	mov      r0, lr                   ; 020B693C 0e00a0e1
.loc_020B6940:
	add      r3, lr, #1               ; 020B6940 01308ee2
	lsl      r3, r3, #0x10            ; 020B6944 0338a0e1
	add      ip, r1, lr, lsl #1       ; 020B6948 8ec081e0
	asr      lr, r3, #0x10            ; 020B694C 43e8a0e1
	strh     r0, [ip, #0xa8]          ; 020B6950 b80acce1
	cmp      lr, #0xe                 ; 020B6954 0e005ee3
	blt      .loc_020B6940            ; 020B6958 f8ffffba
	mov      r4, r0                   ; 020B695C 0040a0e1
	mov      ip, #1                   ; 020B6960 01c0a0e3
.loc_020B6964:
	cmp      r2, #0                   ; 020B6964 000052e3
	addeq    lr, r1, r4, lsl #1       ; 020B6968 84e08100
	ldrheq   r3, [lr, #0xdc]          ; 020B696C bc3dde01
	strheq   r3, [lr, #0xa8]          ; 020B6970 b83ace01
	add      r3, r1, r4, lsl #1       ; 020B6974 843081e0
	ldrh     r3, [r3, #0xdc]          ; 020B6978 bc3dd3e1
	cmp      r3, #0                   ; 020B697C 000053e3
	moveq    r2, ip                   ; 020B6980 0c20a001
	cmp      r3, #0                   ; 020B6984 000053e3
	beq      .loc_020B699C            ; 020B6988 0300000a
	cmp      r2, #0                   ; 020B698C 000052e3
	addeq    r0, r0, #1               ; 020B6990 01008002
	lsleq    r0, r0, #0x10            ; 020B6994 0008a001
	asreq    r0, r0, #0x10            ; 020B6998 4008a001
.loc_020B699C:
	add      r3, r4, #1               ; 020B699C 013084e2
	lsl      r3, r3, #0x10            ; 020B69A0 0338a0e1
	asr      r4, r3, #0x10            ; 020B69A4 4348a0e1
	cmp      r4, #0xe                 ; 020B69A8 0e0054e3
	blt      .loc_020B6964            ; 020B69AC ecffffba
	strh     r0, [r1, #0x98]          ; 020B69B0 b809c1e1
	strh     r0, [r1, #0x9a]          ; 020B69B4 ba09c1e1
	ldr      r2, [r1, #0xd0]          ; 020B69B8 d02091e5
	sub      r2, r2, #1               ; 020B69BC 012042e2
	lsl      r2, r2, #0x10            ; 020B69C0 0228a0e1
	cmp      r0, r2, asr #16          ; 020B69C4 420850e1
	asr      r0, r2, #0x10            ; 020B69C8 4208a0e1
	strhgt   r0, [r1, #0x9a]          ; 020B69CC ba09c1c1
	ldrgt    r0, [r1, #0x80]          ; 020B69D0 800091c5
	orrgt    r0, r0, #0x100           ; 020B69D4 010c80c3
	ldrle    r0, [r1, #0x80]          ; 020B69D8 800091d5
	bicle    r0, r0, #0x100           ; 020B69DC 010cc0d3
	mov      r2, r0                   ; 020B69E0 0020a0e1
	str      r0, [r1, #0x80]          ; 020B69E4 800081e5
	orr      r2, r2, #0x12            ; 020B69E8 122082e3
	mov      r0, #2                   ; 020B69EC 0200a0e3
	str      r2, [r1, #0x80]          ; 020B69F0 802081e5
	bl       SoundEffectPlay          ; 020B69F4 f655ffeb
	pop      {r4, pc}                 ; 020B69F8 1080bde8
	.word    0x0223A8A0          ; 020B69FC


Sub_020B6A00::
; Contains a loop
; arm at 0x020B6A00, 0xEC bytes
; calls: SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020B6A00 10402de9
	ldr      ip, [pc, #0xdc]          ; 020B6A04 dcc09fe5
	mov      r1, #0                   ; 020B6A08 0010a0e3
	ldrsh    r0, [ip, #0x9c]          ; 020B6A0C fc09dce1
	cmp      r0, #7                   ; 020B6A10 070050e3
	popne    {r4, pc}                 ; 020B6A14 1080bd18
	mov      lr, r1                   ; 020B6A18 01e0a0e1
	mov      r0, r1                   ; 020B6A1C 0100a0e1
.loc_020B6A20:
	add      r2, lr, #1               ; 020B6A20 01208ee2
	lsl      r2, r2, #0x10            ; 020B6A24 0228a0e1
	add      r3, ip, lr, lsl #1       ; 020B6A28 8e308ce0
	asr      lr, r2, #0x10            ; 020B6A2C 42e8a0e1
	strh     r0, [r3, #0xa8]          ; 020B6A30 b80ac3e1
	cmp      lr, #0xe                 ; 020B6A34 0e005ee3
	blt      .loc_020B6A20            ; 020B6A38 f8ffffba
	ldr      lr, [pc, #0xa4]          ; 020B6A3C a4e09fe5
	mov      r4, r0                   ; 020B6A40 0040a0e1
	mov      r3, #1                   ; 020B6A44 0130a0e3
.loc_020B6A48:
	cmp      r1, #0                   ; 020B6A48 000051e3
	addeq    ip, lr, r4, lsl #1       ; 020B6A4C 84c08e00
	ldrheq   r2, [ip, #0xf8]          ; 020B6A50 b82fdc01
	strheq   r2, [ip, #0xa8]          ; 020B6A54 b82acc01
	add      r2, lr, r4, lsl #1       ; 020B6A58 84208ee0
	ldrh     r2, [r2, #0xf8]          ; 020B6A5C b82fd2e1
	cmp      r2, #0                   ; 020B6A60 000052e3
	moveq    r1, r3                   ; 020B6A64 0310a001
	cmp      r2, #0                   ; 020B6A68 000052e3
	beq      .loc_020B6A80            ; 020B6A6C 0300000a
	cmp      r1, #0                   ; 020B6A70 000051e3
	addeq    r0, r0, #1               ; 020B6A74 01008002
	lsleq    r0, r0, #0x10            ; 020B6A78 0008a001
	asreq    r0, r0, #0x10            ; 020B6A7C 4008a001
.loc_020B6A80:
	add      r2, r4, #1               ; 020B6A80 012084e2
	lsl      r2, r2, #0x10            ; 020B6A84 0228a0e1
	asr      r4, r2, #0x10            ; 020B6A88 4248a0e1
	cmp      r4, #0xe                 ; 020B6A8C 0e0054e3
	blt      .loc_020B6A48            ; 020B6A90 ecffffba
	ldr      r2, [pc, #0x4c]          ; 020B6A94 4c209fe5
	strh     r0, [r2, #0x98]          ; 020B6A98 b809c2e1
	strh     r0, [r2, #0x9a]          ; 020B6A9C ba09c2e1
	ldr      r1, [r2, #0xd0]          ; 020B6AA0 d01092e5
	sub      r1, r1, #1               ; 020B6AA4 011041e2
	lsl      r1, r1, #0x10            ; 020B6AA8 0118a0e1
	cmp      r0, r1, asr #16          ; 020B6AAC 410850e1
	asr      r0, r1, #0x10            ; 020B6AB0 4108a0e1
	strhgt   r0, [r2, #0x9a]          ; 020B6AB4 ba09c2c1
	ldrgt    r0, [r2, #0x80]          ; 020B6AB8 800092c5
	ldr      r1, [pc, #0x24]          ; 020B6ABC 24109fe5
	orrgt    r0, r0, #0x100           ; 020B6AC0 010c80c3
	ldrle    r0, [r2, #0x80]          ; 020B6AC4 800092d5
	bicle    r0, r0, #0x100           ; 020B6AC8 010cc0d3
	str      r0, [r2, #0x80]          ; 020B6ACC 800082e5
	ldr      r2, [r1, #0x80]          ; 020B6AD0 802091e5
	mov      r0, #2                   ; 020B6AD4 0200a0e3
	orr      r2, r2, #0x12            ; 020B6AD8 122082e3
	str      r2, [r1, #0x80]          ; 020B6ADC 802081e5
	bl       SoundEffectPlay          ; 020B6AE0 bb55ffeb
	pop      {r4, pc}                 ; 020B6AE4 1080bde8
	.word    0x0223A8A0          ; 020B6AE8


Sub_020B6AEC::
; General logic (not yet identified)
; arm at 0x020B6AEC, 0x12C bytes
; calls: Sub_020B6918, Sub_020B6E6C, SoundEffectPlay, GfxDrawClipped, Sub_02080EC0, Sub_02080ED8, Sub_020B6C18, Sub_020B6D78
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020B6AEC 18402de9
	sub      sp, sp, #0xc             ; 020B6AF0 0cd04de2
	ldr      r4, [pc, #0x114]         ; 020B6AF4 14419fe5
	ldrsh    r0, [r4, #0x9c]          ; 020B6AF8 fc09d4e1
	cmp      r0, #8                   ; 020B6AFC 080050e3
	addne    sp, sp, #0xc             ; 020B6B00 0cd08d12
	popne    {r3, r4, pc}             ; 020B6B04 1880bd18
	ldrsh    r0, [r4, #0x98]          ; 020B6B08 f809d4e1
	cmp      r0, #0                   ; 020B6B0C 000050e3
	bne      .loc_020B6B30            ; 020B6B10 0600001a
	ldr      r0, [r4, #0xcc]          ; 020B6B14 cc0094e5
	cmp      r0, #4                   ; 020B6B18 040050e3
	beq      .loc_020B6B30            ; 020B6B1C 0300000a
	mov      r0, #1                   ; 020B6B20 0100a0e3
	bl       Sub_020B6918             ; 020B6B24 7bffffeb
	add      sp, sp, #0xc             ; 020B6B28 0cd08de2
	pop      {r3, r4, pc}             ; 020B6B2C 1880bde8
.loc_020B6B30:
	bl       Sub_020B6E6C             ; 020B6B30 cd0000eb
	cmn      r0, #1                   ; 020B6B34 010070e3
	bne      .loc_020B6B58            ; 020B6B38 0600001a
	ldr      r0, [r4, #0xcc]          ; 020B6B3C cc0094e5
	cmp      r0, #4                   ; 020B6B40 040050e3
	beq      .loc_020B6B58            ; 020B6B44 0300000a
	mov      r0, #3                   ; 020B6B48 0300a0e3
	bl       SoundEffectPlay          ; 020B6B4C a055ffeb
	add      sp, sp, #0xc             ; 020B6B50 0cd08de2
	pop      {r3, r4, pc}             ; 020B6B54 1880bde8
.loc_020B6B58:
	ldr      r0, [r4, #0xcc]          ; 020B6B58 cc0094e5
	cmp      r0, #4                   ; 020B6B5C 040050e3
	beq      .loc_020B6B78            ; 020B6B60 0400000a
	ldr      r0, [r4, #0x88]          ; 020B6B64 880094e5
	tst      r0, #1                   ; 020B6B68 010010e3
	bne      .loc_020B6B78            ; 020B6B6C 0100001a
	mov      r0, #1                   ; 020B6B70 0100a0e3
	bl       SoundEffectPlay          ; 020B6B74 9655ffeb
.loc_020B6B78:
	ldr      r0, [r4, #0xcc]          ; 020B6B78 cc0094e5
	mov      r1, #0                   ; 020B6B7C 0010a0e3
	cmp      r0, #3                   ; 020B6B80 030050e3
	cmpne    r0, #4                   ; 020B6B84 04005013
	cmpne    r0, #0                   ; 020B6B88 00005013
	moveq    r1, #1                   ; 020B6B8C 0110a003
	cmp      r1, #0                   ; 020B6B90 000051e3
	bne      .loc_020B6BEC            ; 020B6B94 1400001a
	mov      r0, #0x20                ; 020B6B98 2000a0e3
	mov      r2, #0                   ; 020B6B9C 0020a0e3
	str      r0, [sp]                 ; 020B6BA0 00008de5
	stmib    sp, {r0, r2}             ; 020B6BA4 05008de9
	ldr      r0, [r4, #0xc4]          ; 020B6BA8 c40094e5
	ldr      r1, [r4, #0xc8]          ; 020B6BAC c81094e5
	mov      r3, r2                   ; 020B6BB0 0230a0e1
	bl       GfxDrawClipped           ; 020B6BB4 4e1affeb
	ldr      r2, [r4, #0xc4]          ; 020B6BB8 c42094e5
	ldr      r0, [pc, #0x50]          ; 020B6BBC 50009fe5
	cmp      r2, #0                   ; 020B6BC0 000052e3
	ldr      r1, [r0]                 ; 020B6BC4 001090e5
	ldr      r0, [r4, #0xc8]          ; 020B6BC8 c80094e5
	bne      .loc_020B6BD8            ; 020B6BCC 0100001a
	bl       Sub_02080EC0             ; 020B6BD0 ba28ffeb
	b        .loc_020B6BE4            ; 020B6BD4 020000ea
.loc_020B6BD8:
	cmp      r2, #1                   ; 020B6BD8 010052e3
	bne      .loc_020B6BE4            ; 020B6BDC 0000001a
	bl       Sub_02080ED8             ; 020B6BE0 bc28ffeb
.loc_020B6BE4:
	bl       Sub_020B6C18             ; 020B6BE4 0b0000eb
	b        .loc_020B6C00            ; 020B6BE8 040000ea
.loc_020B6BEC:
	ldr      r1, [r4, #0x80]          ; 020B6BEC 801094e5
	mov      r0, #1                   ; 020B6BF0 0100a0e3
	orr      r1, r1, #0x80            ; 020B6BF4 801081e3
	str      r1, [r4, #0x80]          ; 020B6BF8 801084e5
	strh     r0, [r4, #0xa0]          ; 020B6BFC b00ac4e1
.loc_020B6C00:
	mov      r0, #0                   ; 020B6C00 0000a0e3
	bl       Sub_020B6D78             ; 020B6C04 5b0000eb
	add      sp, sp, #0xc             ; 020B6C08 0cd08de2
	pop      {r3, r4, pc}             ; 020B6C0C 1880bde8
	.word    0x0223A8A0          ; 020B6C10
	.word    0x0223A7F8          ; 020B6C14


Sub_020B6C18::
; General logic (not yet identified)
; arm at 0x020B6C18, 0x104 bytes
; calls: MsgGetString, MsgNameSlotSet, MsgExpandEscapes, MsgWindowOpen
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020B6C18 18402de9
	sub      sp, sp, #0x5c            ; 020B6C1C 5cd04de2
	ldr      r4, [pc, #0xe8]          ; 020B6C20 e8409fe5
	mvn      r2, #0                   ; 020B6C24 0020e0e3
	ldr      r1, [r4, #0xc4]          ; 020B6C28 c41094e5
	ldr      r0, [pc, #0xe0]          ; 020B6C2C e0009fe5
	str      r1, [sp, #0x10]          ; 020B6C30 10108de5
	ldr      r3, [r4, #0xc8]          ; 020B6C34 c83094e5
	mov      r1, #1                   ; 020B6C38 0110a0e3
	str      r3, [sp, #0x14]          ; 020B6C3C 14308de5
	str      r2, [sp, #0x18]          ; 020B6C40 18208de5
	ldr      ip, [r4, #0xd4]          ; 020B6C44 d4c094e5
	add      r3, ip, #1               ; 020B6C48 01308ce2
	add      r2, ip, #2               ; 020B6C4C 02208ce2
	strb     ip, [sp, #0x1c]          ; 020B6C50 1cc0cde5
	strb     r3, [sp, #0x1d]          ; 020B6C54 1d30cde5
	strb     r2, [sp, #0x1e]          ; 020B6C58 1e20cde5
	str      r1, [sp, #0x24]          ; 020B6C5C 24108de5
	str      r0, [sp, #0x34]          ; 020B6C60 34008de5
	str      r1, [sp, #0x38]          ; 020B6C64 38108de5
	ldrsh    r0, [r4, #0x9e]          ; 020B6C68 fe09d4e1
	ldr      r1, [r4, #0xcc]          ; 020B6C6C cc1094e5
	bl       MsgGetString             ; 020B6C70 fdbaffeb
	str      r0, [sp]                 ; 020B6C74 00008de5
	ldr      r0, [r4, #0xcc]          ; 020B6C78 cc0094e5
	cmp      r0, #5                   ; 020B6C7C 050050e3
	bne      .loc_020B6C94            ; 020B6C80 0300001a
	ldrsh    r0, [r4, #0x9e]          ; 020B6C84 fe09d4e1
	mov      r1, #0x25                ; 020B6C88 2510a0e3
	bl       MsgGetString             ; 020B6C8C f6baffeb
	str      r0, [sp]                 ; 020B6C90 00008de5
.loc_020B6C94:
	ldr      r1, [sp]                 ; 020B6C94 00109de5
	mov      r0, #0                   ; 020B6C98 0000a0e3
	bl       MsgNameSlotSet           ; 020B6C9C 26b9ffeb
	ldr      r1, [pc, #0x70]          ; 020B6CA0 70109fe5
	mov      r0, #1                   ; 020B6CA4 0100a0e3
	bl       MsgNameSlotSet           ; 020B6CA8 23b9ffeb
	ldr      r4, [pc, #0x5c]          ; 020B6CAC 5c409fe5
	mov      r1, #0x21                ; 020B6CB0 2110a0e3
	ldrsh    r0, [r4, #0x9e]          ; 020B6CB4 fe09d4e1
	bl       MsgGetString             ; 020B6CB8 ebbaffeb
	str      r0, [sp]                 ; 020B6CBC 00008de5
	ldr      r1, [r4, #0xa4]          ; 020B6CC0 a41094e5
	mov      r2, #0x80                ; 020B6CC4 8020a0e3
	bl       MsgExpandEscapes         ; 020B6CC8 1cb7ffeb
	ldrsh    r0, [r4, #0x9e]          ; 020B6CCC fe09d4e1
	mov      r1, #0xb                 ; 020B6CD0 0b10a0e3
	bl       MsgGetString             ; 020B6CD4 e4baffeb
	str      r0, [sp, #8]             ; 020B6CD8 08008de5
	ldrsh    r0, [r4, #0x9e]          ; 020B6CDC fe09d4e1
	mov      r1, #0xc                 ; 020B6CE0 0c10a0e3
	bl       MsgGetString             ; 020B6CE4 e0baffeb
	str      r0, [sp, #0xc]           ; 020B6CE8 0c008de5
	ldr      r1, [r4, #0xa4]          ; 020B6CEC a41094e5
	add      r0, sp, #0x10            ; 020B6CF0 10008de2
	add      r2, sp, #8               ; 020B6CF4 08208de2
	bl       MsgWindowOpen            ; 020B6CF8 7088ffeb
	ldr      r0, [r4, #0x80]          ; 020B6CFC 800094e5
	orr      r0, r0, #0x40            ; 020B6D00 400080e3
	str      r0, [r4, #0x80]          ; 020B6D04 800084e5
	add      sp, sp, #0x5c            ; 020B6D08 5cd08de2
	pop      {r3, r4, pc}             ; 020B6D0C 1880bde8
	.word    0x0223A8A0          ; 020B6D10
	.word    0x0223A924          ; 020B6D14
	.word    0x0223A948          ; 020B6D18


Sub_020B6D1C::
; General logic (not yet identified)
; arm at 0x020B6D1C, 0x5C bytes
; calls: MsgWindowIsClosed, Sub_020B5E94, Sub_020B6D78
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020B6D1C 10402de9
	ldr      r4, [pc, #0x4c]          ; 020B6D20 4c409fe5
	ldr      r0, [r4, #0x80]          ; 020B6D24 800094e5
	tst      r0, #0x40                ; 020B6D28 400010e3
	popeq    {r4, pc}                 ; 020B6D2C 1080bd08
	bl       MsgWindowIsClosed        ; 020B6D30 8c8fffeb
	cmp      r0, #1                   ; 020B6D34 010050e3
	popne    {r4, pc}                 ; 020B6D38 1080bd18
	ldr      r0, [r4, #0x80]          ; 020B6D3C 800094e5
	bic      r1, r0, #0x40            ; 020B6D40 4010c0e3
	str      r1, [r4, #0x80]          ; 020B6D44 801084e5
	ldr      r0, [r4, #0x84]          ; 020B6D48 840094e5
	cmp      r0, #0                   ; 020B6D4C 000050e3
	orreq    r0, r1, #0x80            ; 020B6D50 80008103
	streq    r0, [r4, #0x80]          ; 020B6D54 80008405
	moveq    r0, #1                   ; 020B6D58 0100a003
	strheq   r0, [r4, #0xa0]          ; 020B6D5C b00ac401
	popeq    {r4, pc}                 ; 020B6D60 1080bd08
	bl       Sub_020B5E94             ; 020B6D64 4afcffeb
	mov      r0, #1                   ; 020B6D68 0100a0e3
	bl       Sub_020B6D78             ; 020B6D6C 010000eb
	pop      {r4, pc}                 ; 020B6D70 1080bde8
	.word    0x0223A8A0          ; 020B6D74


Sub_020B6D78::
; Contains a loop
; arm at 0x020B6D78, 0x80 bytes
; calls: ObjFlagsSet, ObjFlagsClear, Sub_020B6ED0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B6D78 70402de9
	cmp      r0, #0                   ; 020B6D7C 000050e3
	mov      r6, #0                   ; 020B6D80 0060a0e3
	mov      r4, #2                   ; 020B6D84 0240a0e3
	bne      .loc_020B6DB4            ; 020B6D88 0900001a
	ldr      r5, [pc, #0x60]          ; 020B6D8C 60509fe5
.loc_020B6D90:
	ldr      r0, [r5, r6, lsl #2]     ; 020B6D90 060195e7
	mov      r1, r4                   ; 020B6D94 0410a0e1
	bl       ObjFlagsSet              ; 020B6D98 b938ffeb
	add      r0, r6, #1               ; 020B6D9C 010086e2
	lsl      r0, r0, #0x10            ; 020B6DA0 0008a0e1
	asr      r6, r0, #0x10            ; 020B6DA4 4068a0e1
	cmp      r6, #0x13                ; 020B6DA8 130056e3
	blt      .loc_020B6D90            ; 020B6DAC f7ffffba
	pop      {r4, r5, r6, pc}         ; 020B6DB0 7080bde8
.loc_020B6DB4:
	ldr      r5, [pc, #0x38]          ; 020B6DB4 38509fe5
.loc_020B6DB8:
	cmp      r6, #0                   ; 020B6DB8 000056e3
	bne      .loc_020B6DCC            ; 020B6DBC 0200001a
	ldr      r0, [r5, #0x80]          ; 020B6DC0 800095e5
	tst      r0, #0x200               ; 020B6DC4 020c10e3
	bne      .loc_020B6DD8            ; 020B6DC8 0200001a
.loc_020B6DCC:
	ldr      r0, [r5, r6, lsl #2]     ; 020B6DCC 060195e7
	mov      r1, r4                   ; 020B6DD0 0410a0e1
	bl       ObjFlagsClear            ; 020B6DD4 b438ffeb
.loc_020B6DD8:
	add      r0, r6, #1               ; 020B6DD8 010086e2
	lsl      r0, r0, #0x10            ; 020B6DDC 0008a0e1
	asr      r6, r0, #0x10            ; 020B6DE0 4068a0e1
	cmp      r6, #0x13                ; 020B6DE4 130056e3
	blt      .loc_020B6DB8            ; 020B6DE8 f2ffffba
	bl       Sub_020B6ED0             ; 020B6DEC 370000eb
	pop      {r4, r5, r6, pc}         ; 020B6DF0 7080bde8
	.word    0x0223A8A0          ; 020B6DF4


Sub_020B6DF8::
; General logic (not yet identified)
; arm at 0x020B6DF8, 0x40 bytes
; calls: ObjGetAnim, ObjGetFlags, ObjSetAnim
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B6DF8 38402de9
	ldr      r4, [pc, #0x30]          ; 020B6DFC 30409fe5
	ldr      r0, [r4]                 ; 020B6E00 000094e5
	bl       ObjGetAnim               ; 020B6E04 4f38ffeb
	mov      r5, r0                   ; 020B6E08 0050a0e1
	ldr      r0, [r4]                 ; 020B6E0C 000094e5
	bl       ObjGetFlags              ; 020B6E10 b038ffeb
	cmp      r5, #1                   ; 020B6E14 010055e3
	popne    {r3, r4, r5, pc}         ; 020B6E18 3880bd18
	tst      r0, #0x40                ; 020B6E1C 400010e3
	popeq    {r3, r4, r5, pc}         ; 020B6E20 3880bd08
	ldr      r0, [r4]                 ; 020B6E24 000094e5
	mov      r1, #0                   ; 020B6E28 0010a0e3
	bl       ObjSetAnim               ; 020B6E2C 3338ffeb
	pop      {r3, r4, r5, pc}         ; 020B6E30 3880bde8
	.word    0x0223A8A0          ; 020B6E34


Sub_020B6E38::
; Leaf function (calls nothing)
; arm at 0x020B6E38, 0x34 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x28]          ; 020B6E38 28009fe5
	ldr      r1, [r0, #0xcc]          ; 020B6E3C cc1090e5
	ldrsh    r0, [r0, #0x96]          ; 020B6E40 f609d0e1
	cmp      r1, #3                   ; 020B6E44 030051e3
	bne      .loc_020B6E5C            ; 020B6E48 0300001a
	cmp      r0, #2                   ; 020B6E4C 020050e3
	moveq    r0, #4                   ; 020B6E50 0400a003
	movne    r0, #5                   ; 020B6E54 0500a013
	bx       lr                       ; 020B6E58 1eff2fe1
.loc_020B6E5C:
	cmp      r1, #4                   ; 020B6E5C 040051e3
	moveq    r0, #6                   ; 020B6E60 0600a003
	bx       lr                       ; 020B6E64 1eff2fe1
	.word    0x0223A8A0          ; 020B6E68


Sub_020B6E6C::
; Contains a loop
; arm at 0x020B6E6C, 0x64 bytes
; calls: Sub_020B63B0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B6E6C 38402de9
	mov      r5, #0                   ; 020B6E70 0050a0e3
	mov      r4, #4                   ; 020B6E74 0440a0e3
	mov      r0, r5                   ; 020B6E78 0500a0e1
	mov      r2, r4                   ; 020B6E7C 0420a0e1
	mov      r1, #0xc                 ; 020B6E80 0c10a0e3
	bl       Sub_020B63B0             ; 020B6E84 49fdffeb
	ldr      r3, [pc, #0x3c]          ; 020B6E88 3c309fe5
	sub      r4, r4, #5               ; 020B6E8C 054044e2
	ldrsh    ip, [r3, #0x98]          ; 020B6E90 f8c9d3e1
	cmp      ip, #0                   ; 020B6E94 00005ce3
	ble      .loc_020B6EC4            ; 020B6E98 090000da
	mov      r2, r5                   ; 020B6E9C 0520a0e1
.loc_020B6EA0:
	add      r1, r3, r5, lsl #1       ; 020B6EA0 851083e0
	ldrh     r1, [r1, #0xa8]          ; 020B6EA4 b81ad1e1
	cmp      r0, r1                   ; 020B6EA8 010050e1
	add      r1, r5, #1               ; 020B6EAC 011085e2
	lsl      r1, r1, #0x10            ; 020B6EB0 0118a0e1
	movne    r4, r2                   ; 020B6EB4 0240a011
	cmp      ip, r1, asr #16          ; 020B6EB8 41085ce1
	asr      r5, r1, #0x10            ; 020B6EBC 4158a0e1
	bgt      .loc_020B6EA0            ; 020B6EC0 f6ffffca
.loc_020B6EC4:
	mov      r0, r4                   ; 020B6EC4 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020B6EC8 3880bde8
	.word    0x0223A8A0          ; 020B6ECC


Sub_020B6ED0::
; Contains a loop
; arm at 0x020B6ED0, 0x94 bytes
; calls: ObjFlagsSet, ObjFlagsClear
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B6ED0 70402de9
	ldr      r5, [pc, #0x84]          ; 020B6ED4 84509fe5
	mov      r6, #0                   ; 020B6ED8 0060a0e3
	mov      r4, #2                   ; 020B6EDC 0240a0e3
.loc_020B6EE0:
	add      r0, r5, r6, lsl #2       ; 020B6EE0 060185e0
	ldr      r0, [r0, #0x1c]          ; 020B6EE4 1c0090e5
	mov      r1, r4                   ; 020B6EE8 0410a0e1
	bl       ObjFlagsSet              ; 020B6EEC 6438ffeb
	add      r0, r6, #1               ; 020B6EF0 010086e2
	lsl      r0, r0, #0x10            ; 020B6EF4 0008a0e1
	asr      r6, r0, #0x10            ; 020B6EF8 4068a0e1
	cmp      r6, #0xc                 ; 020B6EFC 0c0056e3
	blt      .loc_020B6EE0            ; 020B6F00 f6ffffba
	ldr      r5, [pc, #0x54]          ; 020B6F04 54509fe5
	mov      r6, #0                   ; 020B6F08 0060a0e3
	ldr      r0, [r5, #0xd0]          ; 020B6F0C d00095e5
	cmp      r0, #0                   ; 020B6F10 000050e3
	ble      .loc_020B6F44            ; 020B6F14 0a0000da
	mov      r4, #2                   ; 020B6F18 0240a0e3
.loc_020B6F1C:
	add      r0, r5, r6, lsl #2       ; 020B6F1C 060185e0
	ldr      r0, [r0, #0x1c]          ; 020B6F20 1c0090e5
	mov      r1, r4                   ; 020B6F24 0410a0e1
	bl       ObjFlagsClear            ; 020B6F28 5f38ffeb
	add      r0, r6, #1               ; 020B6F2C 010086e2
	lsl      r0, r0, #0x10            ; 020B6F30 0008a0e1
	ldr      r1, [r5, #0xd0]          ; 020B6F34 d01095e5
	asr      r6, r0, #0x10            ; 020B6F38 4068a0e1
	cmp      r1, r0, asr #16          ; 020B6F3C 400851e1
	bgt      .loc_020B6F1C            ; 020B6F40 f5ffffca
.loc_020B6F44:
	ldr      r0, [pc, #0x14]          ; 020B6F44 14009fe5
	mov      r1, #2                   ; 020B6F48 0210a0e3
	ldrsh    r2, [r0, #0x9a]          ; 020B6F4C fa29d0e1
	add      r2, r2, #7               ; 020B6F50 072082e2
	ldr      r0, [r0, r2, lsl #2]     ; 020B6F54 020190e7
	bl       ObjFlagsSet              ; 020B6F58 4938ffeb
	pop      {r4, r5, r6, pc}         ; 020B6F5C 7080bde8
	.word    0x0223A8A0          ; 020B6F60


Sub_020B6F64::
; General logic (not yet identified)
; arm at 0x020B6F64, 0x38 bytes
; calls: TaskCreate, Thunk_020B70A0
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 020B6F64 08402de9
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020B6F68 20009fe5
	mov      r1, #0x200               ; 020B6F6C 021ca0e3
	bl       TaskCreate               ; 020B6F70 2d08ffeb
	; func pointer
	ldr      r2, [pc, #0x18]          ; 020B6F74 18209fe5
	ldr      r1, [pc, #0x18]          ; 020B6F78 18109fe5
	str      r2, [r0, #0x10]          ; 020B6F7C 102080e5
	ldr      r0, [r0, #0x14]          ; 020B6F80 140090e5
	str      r0, [r1]                 ; 020B6F84 000081e5
	bl       Thunk_020B70A0           ; 020B6F88 440000eb
	pop      {r3, pc}                 ; 020B6F8C 0880bde8
	; func pointer -> Sub_020B70B0
	.word    0x020B70B0          ; 020B6F90
	; func pointer -> Sub_020B70C4
	.word    0x020B70C4          ; 020B6F94
	.word    0x0223A89C          ; 020B6F98


Sub_020B6F9C::
; General logic (not yet identified)
; arm at 0x020B6F9C, 0x4 bytes
; called from 7 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020B6F9C 0f002de9


Sub_020B6FA0::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020B6FA0, 0xE4 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020B6FA0 08402de9
	ldr      r1, [sp, #0x10]          ; 020B6FA4 10109de5
	ldr      r2, [pc, #0xd0]          ; 020B6FA8 d0209fe5
	ldr      r0, [sp, #8]             ; 020B6FAC 08009de5
	str      r1, [r2, #0xcc]          ; 020B6FB0 cc1082e5
	str      r0, [r2, #0xc4]          ; 020B6FB4 c40082e5
	ldr      r1, [sp, #0xc]           ; 020B6FB8 0c109de5
	ldr      r0, [sp, #0x14]          ; 020B6FBC 14009de5
	str      r1, [r2, #0xc8]          ; 020B6FC0 c81082e5
	str      r0, [r2, #0xd0]          ; 020B6FC4 d00082e5
	ldr      r1, [sp, #0x18]          ; 020B6FC8 18109de5
	ldr      r0, [sp, #0x1c]          ; 020B6FCC 1c009de5
	str      r1, [r2, #0xd4]          ; 020B6FD0 d41082e5
	str      r0, [r2, #0xd8]          ; 020B6FD4 d80082e5
	mov      lr, #0                   ; 020B6FD8 00e0a0e3
	add      ip, sp, #8               ; 020B6FDC 08c08de2
.loc_020B6FE0:
	add      r1, ip, lr, lsl #1       ; 020B6FE0 8e108ce0
	add      r0, lr, #1               ; 020B6FE4 01008ee2
	ldrh     r3, [r1, #0x18]          ; 020B6FE8 b831d1e1
	add      r1, r2, lr, lsl #1       ; 020B6FEC 8e1082e0
	lsl      r0, r0, #0x10            ; 020B6FF0 0008a0e1
	asr      lr, r0, #0x10            ; 020B6FF4 40e8a0e1
	strh     r3, [r1, #0xdc]          ; 020B6FF8 bc3dc1e1
	cmp      lr, #0xe                 ; 020B6FFC 0e005ee3
	blt      .loc_020B6FE0            ; 020B7000 f6ffffba
	ldr      r2, [pc, #0x74]          ; 020B7004 74209fe5
	mov      lr, #0                   ; 020B7008 00e0a0e3
	add      ip, sp, #8               ; 020B700C 08c08de2
.loc_020B7010:
	add      r1, ip, lr, lsl #1       ; 020B7010 8e108ce0
	add      r0, lr, #1               ; 020B7014 01008ee2
	ldrh     r3, [r1, #0x34]          ; 020B7018 b433d1e1
	add      r1, r2, lr, lsl #1       ; 020B701C 8e1082e0
	lsl      r0, r0, #0x10            ; 020B7020 0008a0e1
	asr      lr, r0, #0x10            ; 020B7024 40e8a0e1
	strh     r3, [r1, #0xf8]          ; 020B7028 b83fc1e1
	cmp      lr, #0xe                 ; 020B702C 0e005ee3
	blt      .loc_020B7010            ; 020B7030 f6ffffba
	ldr      r2, [pc, #0x44]          ; 020B7034 44209fe5
	mov      lr, #0                   ; 020B7038 00e0a0e3
	add      ip, sp, #8               ; 020B703C 08c08de2
.loc_020B7040:
	add      r3, ip, lr, lsl #1       ; 020B7040 8e308ce0
	add      r0, lr, #1               ; 020B7044 01008ee2
	add      r1, r2, lr, lsl #1       ; 020B7048 8e1082e0
	lsl      r0, r0, #0x10            ; 020B704C 0008a0e1
	asr      lr, r0, #0x10            ; 020B7050 40e8a0e1
	ldrh     r3, [r3, #0x50]          ; 020B7054 b035d3e1
	add      r0, r1, #0x100           ; 020B7058 010c81e2
	cmp      lr, #0xe                 ; 020B705C 0e005ee3
	strh     r3, [r0, #0x14]          ; 020B7060 b431c0e1
	blt      .loc_020B7040            ; 020B7064 f5ffffba
	ldr      r1, [sp, #0x74]          ; 020B7068 74109de5
	ldr      r0, [pc, #0xc]           ; 020B706C 0c009fe5
	str      r1, [r0, #0x130]         ; 020B7070 301180e5
	pop      {r3, lr}                 ; 020B7074 0840bde8
	add      sp, sp, #0x10            ; 020B7078 10d08de2
	bx       lr                       ; 020B707C 1eff2fe1
	.word    0x0223A8A0          ; 020B7080


Sub_020B7084::
; Leaf function (calls nothing)
; arm at 0x020B7084, 0x1C bytes
; called from 7 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020B7084 10009fe5
	ldr      r0, [r0]                 ; 020B7088 000090e5
	cmp      r0, #0                   ; 020B708C 000050e3
	moveq    r0, #1                   ; 020B7090 0100a003
	movne    r0, #0                   ; 020B7094 0000a013
	bx       lr                       ; 020B7098 1eff2fe1
	.word    0x0223A89C          ; 020B709C


Thunk_020B70A0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B70A0, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020B70A0 04c09fe5
	mov      r0, #0                   ; 020B70A4 0000a0e3
	bx       ip                       ; 020B70A8 1cff2fe1
	; func pointer -> Sub_020B4F6C
	.word    0x020B4F6C          ; 020B70AC


Sub_020B70B0::
; General logic (not yet identified)
; arm at 0x020B70B0, 0x14 bytes
; calls: Sub_020B4F6C, Sub_020B70E4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020B70B0 08402de9
	mov      r0, #1                   ; 020B70B4 0100a0e3
	bl       Sub_020B4F6C             ; 020B70B8 abf7ffeb
	bl       Sub_020B70E4             ; 020B70BC 080000eb
	pop      {r3, pc}                 ; 020B70C0 0880bde8


Sub_020B70C4::
; General logic (not yet identified)
; arm at 0x020B70C4, 0x20 bytes
; calls: Sub_020B4F6C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020B70C4 08402de9
	mov      r0, #2                   ; 020B70C8 0200a0e3
	bl       Sub_020B4F6C             ; 020B70CC a6f7ffeb
	ldr      r0, [pc, #8]             ; 020B70D0 08009fe5
	mov      r1, #0                   ; 020B70D4 0010a0e3
	str      r1, [r0]                 ; 020B70D8 001080e5
	pop      {r3, pc}                 ; 020B70DC 0880bde8
	.word    0x0223A89C          ; 020B70E0


Sub_020B70E4::
; General logic (not yet identified)
; arm at 0x020B70E4, 0x58 bytes
; calls: TaskFindById, TaskDelete
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B70E4 08402de9
	ldr      r0, [pc, #0x44]          ; 020B70E8 44009fe5
	mov      r2, #0                   ; 020B70EC 0020a0e3
	ldr      r1, [r0, #0x80]          ; 020B70F0 801090e5
	tst      r1, #0x80                ; 020B70F4 800011e3
	beq      .loc_020B7118            ; 020B70F8 0600000a
	ldrsh    r1, [r0, #0xa0]          ; 020B70FC f01ad0e1
	sub      r1, r1, #1               ; 020B7100 011041e2
	strh     r1, [r0, #0xa0]          ; 020B7104 b01ac0e1
	ldrsh    r1, [r0, #0xa0]          ; 020B7108 f01ad0e1
	cmp      r1, #0                   ; 020B710C 000051e3
	strhle   r2, [r0, #0xa0]          ; 020B7110 b02ac0d1
	movle    r2, #1                   ; 020B7114 0120a0d3
.loc_020B7118:
	cmp      r2, #1                   ; 020B7118 010052e3
	popne    {r3, pc}                 ; 020B711C 0880bd18
	ldr      r0, [pc, #0x10]          ; 020B7120 10009fe5
	ldr      r0, [r0]                 ; 020B7124 000090e5
	bl       TaskFindById             ; 020B7128 0b08ffeb
	bl       TaskDelete               ; 020B712C f907ffeb
	pop      {r3, pc}                 ; 020B7130 0880bde8
	.word    0x0223A8A0          ; 020B7134
	.word    0x0223A89C          ; 020B7138


Sub_020B713C::
; Leaf function (calls nothing)
; arm at 0x020B713C, 0x18 bytes
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020B713C 08402de9
	; ptr 0x0215A2D0
	ldr      r1, [pc, #8]             ; 020B7140 08109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020B7144 000191e7
	blx      r0                       ; 020B7148 30ff2fe1
	pop      {r3, pc}                 ; 020B714C 0880bde8
	.word    0x0215A2D0          ; 020B7150


Sub_020B7154::
; Contains a loop
; arm at 0x020B7154, 0x204 bytes
; calls: Sub_020AC6B8, Sub_020B7EE0, Thunk_020AC6CC, Thunk_020B805C, MsgLoadPack, ResourceRefAcquire, Thunk_020AC740, Sub_020B8128 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020B7154 f0472de9
	sub      sp, sp, #8               ; 020B7158 08d04de2
	mov      r4, #6                   ; 020B715C 0640a0e3
	mov      r0, r4                   ; 020B7160 0400a0e1
	bl       Sub_020AC6B8             ; 020B7164 53d5ffeb
	sub      r4, r4, #7               ; 020B7168 074044e2
	mov      r1, r4                   ; 020B716C 0410a0e1
	mov      r2, r4                   ; 020B7170 0420a0e1
	mov      r3, r4                   ; 020B7174 0430a0e1
	bl       Sub_020B7EE0             ; 020B7178 580300eb
	mov      r0, #7                   ; 020B717C 0700a0e3
	bl       Sub_020AC6B8             ; 020B7180 4cd5ffeb
	mov      r1, r4                   ; 020B7184 0410a0e1
	mov      r2, r4                   ; 020B7188 0420a0e1
	mov      r3, r4                   ; 020B718C 0430a0e1
	bl       Sub_020B7EE0             ; 020B7190 520300eb
	ldr      r0, [pc, #0x1a4]         ; 020B7194 a4019fe5
	mov      r1, #0                   ; 020B7198 0010a0e3
.loc_020B719C:
	str      r4, [r0, r1, lsl #2]     ; 020B719C 014180e7
	add      r1, r1, #1               ; 020B71A0 011081e2
	cmp      r1, #0x60                ; 020B71A4 600051e3
	blt      .loc_020B719C            ; 020B71A8 fbffffba
	ldr      r4, [pc, #0x18c]         ; 020B71AC 8c419fe5
	mov      r6, #0                   ; 020B71B0 0060a0e3
	mvn      r5, #0                   ; 020B71B4 0050e0e3
.loc_020B71B8:
	mov      r0, r6                   ; 020B71B8 0600a0e1
	bl       Thunk_020AC6CC           ; 020B71BC 42d5ffeb
	ldrsb    r2, [r0, #0xe]           ; 020B71C0 de20d0e1
	cmp      r2, r5                   ; 020B71C4 050052e1
	beq      .loc_020B71D8            ; 020B71C8 0200000a
	ldr      r1, [r4, #0x1b4]         ; 020B71CC b41194e5
	cmp      r2, r1                   ; 020B71D0 010052e1
	bne      .loc_020B71FC            ; 020B71D4 0800001a
.loc_020B71D8:
	ldrsb    r0, [r0, #0xf]           ; 020B71D8 df00d0e1
	cmp      r0, #0                   ; 020B71DC 000050e3
	bne      .loc_020B71FC            ; 020B71E0 0500001a
	mov      r0, r6                   ; 020B71E4 0600a0e1
	bl       Thunk_020AC6CC           ; 020B71E8 37d5ffeb
	mov      r1, r5                   ; 020B71EC 0510a0e1
	mov      r2, r5                   ; 020B71F0 0520a0e1
	bl       Thunk_020B805C           ; 020B71F4 980300eb
	str      r0, [r4, r6, lsl #2]     ; 020B71F8 060184e7
.loc_020B71FC:
	add      r6, r6, #1               ; 020B71FC 016086e2
	cmp      r6, #0x44                ; 020B7200 440056e3
	blt      .loc_020B71B8            ; 020B7204 ebffffba
	ldr      r7, [pc, #0x134]         ; 020B7208 34719fe5
	mov      r6, #1                   ; 020B720C 0160a0e3
	ldrsh    r0, [r7, #0xa8]          ; 020B7210 f80ad7e1
	mov      r5, #0                   ; 020B7214 0050a0e3
	mov      r1, r6                   ; 020B7218 0610a0e1
	mov      r2, r5                   ; 020B721C 0520a0e1
	mov      r3, r6                   ; 020B7220 0630a0e1
	bl       MsgLoadPack              ; 020B7224 0bb9ffeb
	mov      r4, #4                   ; 020B7228 0440a0e3
	mov      r0, r4                   ; 020B722C 0400a0e1
	bl       ResourceRefAcquire       ; 020B7230 bd46ffeb
	mov      r0, #6                   ; 020B7234 0600a0e3
	bl       ResourceRefAcquire       ; 020B7238 bb46ffeb
	mov      r8, #7                   ; 020B723C 0780a0e3
	mov      r0, r8                   ; 020B7240 0800a0e1
	bl       ResourceRefAcquire       ; 020B7244 b846ffeb
	mov      r0, r5                   ; 020B7248 0500a0e1
	bl       Thunk_020AC740           ; 020B724C 3bd5ffeb
	sub      sl, r8, #8               ; 020B7250 08a048e2
	str      sl, [sp]                 ; 020B7254 00a08de5
	mov      r1, r0                   ; 020B7258 0010a0e1
	ldr      r0, [pc, #0xe4]          ; 020B725C e4009fe5
	mov      r2, sl                   ; 020B7260 0a20a0e1
	mov      r3, sl                   ; 020B7264 0a30a0e1
	bl       Sub_020B8128             ; 020B7268 ae0300eb
	mov      r0, r6                   ; 020B726C 0600a0e1
	bl       Thunk_020AC740           ; 020B7270 32d5ffeb
	str      sl, [sp]                 ; 020B7274 00a08de5
	mov      r1, r0                   ; 020B7278 0010a0e1
	ldr      sb, [pc, #0xc8]          ; 020B727C c8909fe5
	mov      r2, sl                   ; 020B7280 0a20a0e1
	mov      r0, sb                   ; 020B7284 0900a0e1
	mov      r3, sl                   ; 020B7288 0a30a0e1
	bl       Sub_020B8128             ; 020B728C a50300eb
	mov      r0, #2                   ; 020B7290 0200a0e3
	bl       Thunk_020AC740           ; 020B7294 29d5ffeb
	str      sl, [sp]                 ; 020B7298 00a08de5
	mov      r1, r0                   ; 020B729C 0010a0e1
	ldr      r8, [pc, #0xa8]          ; 020B72A0 a8809fe5
	mov      r2, sl                   ; 020B72A4 0a20a0e1
	mov      r0, r8                   ; 020B72A8 0800a0e1
	mov      r3, sl                   ; 020B72AC 0a30a0e1
	bl       Sub_020B8128             ; 020B72B0 9c0300eb
	ldrsh    r0, [r7, #0xa8]          ; 020B72B4 f80ad7e1
	mov      r1, #0x34                ; 020B72B8 3410a0e3
	bl       MsgGetString             ; 020B72BC 6ab9ffeb
	str      sl, [sp]                 ; 020B72C0 00a08de5
	str      r0, [sp, #4]             ; 020B72C4 04008de5
	mov      r0, sb                   ; 020B72C8 0900a0e1
	mov      r1, r5                   ; 020B72CC 0510a0e1
	mov      r2, r5                   ; 020B72D0 0520a0e1
	mov      r3, r5                   ; 020B72D4 0530a0e1
	bl       CanvasDrawText           ; 020B72D8 e747ffeb
	mov      r0, sb                   ; 020B72DC 0900a0e1
	bl       CanvasUpload             ; 020B72E0 ef47ffeb
	ldrsh    r0, [r7, #0xa8]          ; 020B72E4 f80ad7e1
	mov      r1, #0x16                ; 020B72E8 1610a0e3
	bl       MsgGetString             ; 020B72EC 5eb9ffeb
	str      sl, [sp]                 ; 020B72F0 00a08de5
	str      r0, [sp, #4]             ; 020B72F4 04008de5
	mov      r0, r8                   ; 020B72F8 0800a0e1
	mov      r1, r5                   ; 020B72FC 0510a0e1
	mov      r2, r5                   ; 020B7300 0520a0e1
	mov      r3, r5                   ; 020B7304 0530a0e1
	bl       CanvasDrawText           ; 020B7308 db47ffeb
	mov      r0, r8                   ; 020B730C 0800a0e1
	bl       CanvasUpload             ; 020B7310 e347ffeb
	mov      r0, r4                   ; 020B7314 0400a0e1
	mov      r3, r6                   ; 020B7318 0630a0e1
	mov      r1, #0x6000              ; 020B731C 061aa0e3
	str      r1, [sp]                 ; 020B7320 00108de5
	mov      r1, #0x24                ; 020B7324 2410a0e3
	mov      r2, #0xc                 ; 020B7328 0c20a0e3
	bl       Sub_0208AC90             ; 020B732C 574effeb
	ldr      r1, [pc, #0x1c]          ; 020B7330 1c109fe5
	str      r0, [r1]                 ; 020B7334 000081e5
	add      sp, sp, #8               ; 020B7338 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020B733C f087bde8
	.word    0x0223AC94          ; 020B7340
	.word    0x0223AD94          ; 020B7344
	.word    0x0223A9D8          ; 020B7348
	.word    0x0223AA28          ; 020B734C
	.word    0x0223AA78          ; 020B7350
	.word    0x0223A9D4          ; 020B7354


Thunk_020B7358::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B7358, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020B7358 00c09fe5
	bx       ip                       ; 020B735C 1cff2fe1
	; func pointer -> Sub_020B73F4
	.word    0x020B73F4          ; 020B7360


Sub_020B7364::
; Contains a loop
; arm at 0x020B7364, 0x90 bytes
; calls: ObjDestroy, CanvasFree, ResourceRefRelease, MsgFreeSlot, PaletteAnimStop
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B7364 70402de9
	ldr      r5, [pc, #0x6c]          ; 020B7368 6c509fe5
	mov      r6, #0                   ; 020B736C 0060a0e3
	mvn      r4, #0                   ; 020B7370 0040e0e3
.loc_020B7374:
	ldr      r0, [r5, r6, lsl #2]     ; 020B7374 060195e7
	cmp      r0, r4                   ; 020B7378 040050e1
	beq      .loc_020B7384            ; 020B737C 0000000a
	bl       ObjDestroy               ; 020B7380 8736ffeb
.loc_020B7384:
	add      r6, r6, #1               ; 020B7384 016086e2
	cmp      r6, #0x60                ; 020B7388 600056e3
	blt      .loc_020B7374            ; 020B738C f8ffffba
	ldr      r0, [pc, #0x48]          ; 020B7390 48009fe5
	bl       CanvasFree               ; 020B7394 db0300eb
	ldr      r0, [pc, #0x44]          ; 020B7398 44009fe5
	bl       CanvasFree               ; 020B739C d90300eb
	ldr      r0, [pc, #0x40]          ; 020B73A0 40009fe5
	bl       CanvasFree               ; 020B73A4 d70300eb
	mov      r0, #4                   ; 020B73A8 0400a0e3
	bl       ResourceRefRelease       ; 020B73AC 7c46ffeb
	mov      r0, #6                   ; 020B73B0 0600a0e3
	bl       ResourceRefRelease       ; 020B73B4 7a46ffeb
	mov      r0, #7                   ; 020B73B8 0700a0e3
	bl       ResourceRefRelease       ; 020B73BC 7846ffeb
	ldr      r0, [pc, #0x24]          ; 020B73C0 24009fe5
	ldrsh    r0, [r0, #0xa8]          ; 020B73C4 f80ad0e1
	bl       MsgFreeSlot              ; 020B73C8 12b9ffeb
	ldr      r0, [pc, #0x1c]          ; 020B73CC 1c009fe5
	ldr      r0, [r0]                 ; 020B73D0 000090e5
	bl       PaletteAnimStop          ; 020B73D4 f94effeb
	pop      {r4, r5, r6, pc}         ; 020B73D8 7080bde8
	.word    0x0223AC94          ; 020B73DC
	.word    0x0223A9D8          ; 020B73E0
	.word    0x0223AA28          ; 020B73E4
	.word    0x0223AA78          ; 020B73E8
	.word    0x0223AD94          ; 020B73EC
	.word    0x0223A9D4          ; 020B73F0


Sub_020B73F4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020B73F4, 0x240 bytes
; calls: Sub_020AC718, Sub_020AC72C, ObjFlagsSet, ObjFlagsClear, Sub_020B7634, CanvasClear, MsgGetString, CanvasDrawText ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020B73F4 f8432de9
	sub      sp, sp, #8               ; 020B73F8 08d04de2
	ldr      r6, [pc, #0x21c]         ; 020B73FC 1c629fe5
	ldr      r0, [r6, #0x180]         ; 020B7400 800196e5
	tst      r0, #1                   ; 020B7404 010010e3
	addeq    sp, sp, #8               ; 020B7408 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B740C f883bd08
	ldr      r0, [r6, #0x1b4]         ; 020B7410 b40196e5
	mov      r8, #0                   ; 020B7414 0080a0e3
	cmp      r0, #1                   ; 020B7418 010050e3
	addeq    r0, r8, #0xc             ; 020B741C 0c008802
	lsleq    r0, r0, #0x10            ; 020B7420 0008a001
	asreq    r8, r0, #0x10            ; 020B7424 4088a001
	ldr      r0, [pc, #0x1f4]         ; 020B7428 f4019fe5
	ldrsh    r0, [r0, #0xa4]          ; 020B742C f40ad0e1
	cmn      r0, #1                   ; 020B7430 010070e3
	moveq    sb, #0                   ; 020B7434 0090a003
	beq      .loc_020B745C            ; 020B7438 0700000a
	add      r1, r8, r0               ; 020B743C 001088e0
	mov      r4, #6                   ; 020B7440 0640a0e3
	mul      r0, r1, r4               ; 020B7444 910400e0
	bl       Sub_020AC718             ; 020B7448 b2d4ffeb
	smulbb   r0, r0, r4               ; 020B744C 800460e1
	add      r0, r0, #5               ; 020B7450 050080e2
	bl       Sub_020AC72C             ; 020B7454 b4d4ffeb
	mov      sb, r0                   ; 020B7458 0090a0e1
.loc_020B745C:
	mov      r7, #0                   ; 020B745C 0070a0e3
	mov      r5, #2                   ; 020B7460 0250a0e3
	mov      r4, #1                   ; 020B7464 0140a0e3
.loc_020B7468:
	add      r0, r6, r7, lsl #2       ; 020B7468 070186e0
	ldr      r0, [r0, #0xdc]          ; 020B746C dc0090e5
	mov      r1, r5                   ; 020B7470 0510a0e1
	bl       ObjFlagsSet              ; 020B7474 0237ffeb
	tst      sb, r4, lsl r7           ; 020B7478 140719e1
	beq      .loc_020B7490            ; 020B747C 0300000a
	add      r0, r6, r7, lsl #2       ; 020B7480 070186e0
	ldr      r0, [r0, #0xdc]          ; 020B7484 dc0090e5
	mov      r1, r5                   ; 020B7488 0510a0e1
	bl       ObjFlagsClear            ; 020B748C 0637ffeb
.loc_020B7490:
	add      r0, r7, #1               ; 020B7490 010087e2
	lsl      r0, r0, #0x10            ; 020B7494 0008a0e1
	asr      r7, r0, #0x10            ; 020B7498 4078a0e1
	cmp      r7, #9                   ; 020B749C 090057e3
	blt      .loc_020B7468            ; 020B74A0 f0ffffba
	ldr      r4, [pc, #0x178]         ; 020B74A4 78419fe5
	ldrsh    r0, [r4, #0xa4]          ; 020B74A8 f40ad4e1
	cmn      r0, #1                   ; 020B74AC 010070e3
	moveq    r4, #0x33                ; 020B74B0 3340a003
	moveq    r5, #0x16                ; 020B74B4 1650a003
	moveq    r7, #0x1e                ; 020B74B8 1e70a003
	beq      .loc_020B750C            ; 020B74BC 1200000a
	add      r0, r8, r0               ; 020B74C0 000088e0
	mov      r5, #6                   ; 020B74C4 0650a0e3
	mul      r1, r0, r5               ; 020B74C8 900501e0
	add      r0, r1, #2               ; 020B74CC 020081e2
	bl       Sub_020AC718             ; 020B74D0 90d4ffeb
	ldrsh    r1, [r4, #0xa4]          ; 020B74D4 f41ad4e1
	mov      r4, r0                   ; 020B74D8 0040a0e1
	add      r1, r8, r1               ; 020B74DC 011088e0
	mul      r0, r1, r5               ; 020B74E0 910500e0
	bl       Sub_020AC718             ; 020B74E4 8bd4ffeb
	smulbb   r7, r0, r5               ; 020B74E8 800567e1
	mov      r0, r7                   ; 020B74EC 0700a0e1
	bl       Sub_020AC72C             ; 020B74F0 8dd4ffeb
	mov      r5, r0                   ; 020B74F4 0050a0e1
	add      r0, r7, #1               ; 020B74F8 010087e2
	bl       Sub_020AC72C             ; 020B74FC 8ad4ffeb
	add      r0, r0, #0x1f            ; 020B7500 1f0080e2
	lsl      r0, r0, #0x10            ; 020B7504 0008a0e1
	asr      r7, r0, #0x10            ; 020B7508 4078a0e1
.loc_020B750C:
	ldr      r0, [pc, #0x110]         ; 020B750C 10019fe5
	ldrsh    r0, [r0, #0xa6]          ; 020B7510 f60ad0e1
	cmn      r0, #1                   ; 020B7514 010070e3
	moveq    r1, #0x1e                ; 020B7518 1e10a003
	beq      .loc_020B7548            ; 020B751C 0900000a
	add      r1, r8, r0               ; 020B7520 001088e0
	mov      r8, #6                   ; 020B7524 0680a0e3
	mul      r0, r1, r8               ; 020B7528 910800e0
	bl       Sub_020AC718             ; 020B752C 79d4ffeb
	smulbb   r0, r0, r8               ; 020B7530 800860e1
	add      r0, r0, #1               ; 020B7534 010080e2
	bl       Sub_020AC72C             ; 020B7538 7bd4ffeb
	add      r0, r0, #0x1f            ; 020B753C 1f0080e2
	lsl      r0, r0, #0x10            ; 020B7540 0008a0e1
	asr      r1, r0, #0x10            ; 020B7544 4018a0e1
.loc_020B7548:
	mov      r0, r7                   ; 020B7548 0700a0e1
	bl       Sub_020B7634             ; 020B754C 380000eb
	ldr      r8, [pc, #0xd0]          ; 020B7550 d0809fe5
	mov      r0, r8                   ; 020B7554 0800a0e1
	bl       CanvasClear              ; 020B7558 5c47ffeb
	ldr      r7, [pc, #0xc0]          ; 020B755C c0709fe5
	mov      r1, r5                   ; 020B7560 0510a0e1
	ldrsh    r0, [r7, #0xa8]          ; 020B7564 f80ad7e1
	bl       MsgGetString             ; 020B7568 bfb8ffeb
	mov      r5, #0                   ; 020B756C 0050a0e3
	mvn      sb, #0                   ; 020B7570 0090e0e3
	str      sb, [sp]                 ; 020B7574 00908de5
	str      r0, [sp, #4]             ; 020B7578 04008de5
	mov      r0, r8                   ; 020B757C 0800a0e1
	mov      r1, r5                   ; 020B7580 0510a0e1
	mov      r2, r5                   ; 020B7584 0520a0e1
	mov      r3, r5                   ; 020B7588 0530a0e1
	bl       CanvasDrawText           ; 020B758C 3a47ffeb
	mov      r0, r8                   ; 020B7590 0800a0e1
	bl       CanvasUpload             ; 020B7594 4247ffeb
	ldr      r8, [pc, #0x8c]          ; 020B7598 8c809fe5
	mov      r0, r8                   ; 020B759C 0800a0e1
	bl       CanvasClear              ; 020B75A0 4a47ffeb
	ldrsh    r0, [r7, #0xa8]          ; 020B75A4 f80ad7e1
	mov      r1, r4                   ; 020B75A8 0410a0e1
	bl       MsgGetString             ; 020B75AC aeb8ffeb
	str      sb, [sp]                 ; 020B75B0 00908de5
	str      r0, [sp, #4]             ; 020B75B4 04008de5
	mov      r0, r8                   ; 020B75B8 0800a0e1
	mov      r1, r5                   ; 020B75BC 0510a0e1
	mov      r2, r5                   ; 020B75C0 0520a0e1
	mov      r3, r5                   ; 020B75C4 0530a0e1
	bl       CanvasDrawText           ; 020B75C8 2b47ffeb
	mov      r0, r8                   ; 020B75CC 0800a0e1
	bl       CanvasUpload             ; 020B75D0 3347ffeb
	ldrsh    r1, [r7, #0xa4]          ; 020B75D4 f41ad7e1
	cmp      r1, sb                   ; 020B75D8 090051e1
	beq      .loc_020B75F0            ; 020B75DC 0300000a
	ldr      r0, [pc, #0x48]          ; 020B75E0 48009fe5
	ldrb     r0, [r0, r1]             ; 020B75E4 0100d0e7
	tst      r0, #2                   ; 020B75E8 020010e3
	movne    r5, #1                   ; 020B75EC 0150a013
.loc_020B75F0:
	cmp      r5, #0                   ; 020B75F0 000055e3
	ldr      r0, [r6, #0x104]         ; 020B75F4 040196e5
	mov      r1, #2                   ; 020B75F8 0210a0e3
	bne      .loc_020B7608            ; 020B75FC 0100001a
	bl       ObjFlagsSet              ; 020B7600 9f36ffeb
	b        .loc_020B760C            ; 020B7604 000000ea
.loc_020B7608:
	bl       ObjFlagsClear            ; 020B7608 a736ffeb
.loc_020B760C:
	ldr      r0, [r6, #0x180]         ; 020B760C 800196e5
	bic      r0, r0, #1               ; 020B7610 0100c0e3
	str      r0, [r6, #0x180]         ; 020B7614 800186e5
	add      sp, sp, #8               ; 020B7618 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B761C f883bde8
	.word    0x0223AC94          ; 020B7620
	.word    0x0223AD94          ; 020B7624
	.word    0x0223AA78          ; 020B7628
	.word    0x0223A9D8          ; 020B762C
	.word    0x0223AE28          ; 020B7630


Sub_020B7634::
; General logic (not yet identified)
; arm at 0x020B7634, 0x70 bytes
; calls: ObjDestroy, Thunk_020AC6CC, Thunk_020B805C, ObjFlagsClear
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B7634 f8402de9
	ldr      r5, [pc, #0x60]          ; 020B7638 60509fe5
	mov      r7, r0                   ; 020B763C 0070a0e1
	ldr      r0, [r5, r7, lsl #2]     ; 020B7640 070195e7
	mvn      r4, #0                   ; 020B7644 0040e0e3
	mov      r6, r1                   ; 020B7648 0160a0e1
	cmp      r0, r4                   ; 020B764C 040050e1
	beq      .loc_020B765C            ; 020B7650 0100000a
	bl       ObjDestroy               ; 020B7654 d235ffeb
	str      r4, [r5, r7, lsl #2]     ; 020B7658 074185e7
.loc_020B765C:
	ldr      r5, [pc, #0x3c]          ; 020B765C 3c509fe5
	mvn      r4, #0                   ; 020B7660 0040e0e3
	ldr      r0, [r5, r6, lsl #2]     ; 020B7664 060195e7
	cmp      r0, r4                   ; 020B7668 040050e1
	beq      .loc_020B7678            ; 020B766C 0100000a
	bl       ObjDestroy               ; 020B7670 cb35ffeb
	str      r4, [r5, r6, lsl #2]     ; 020B7674 064185e7
.loc_020B7678:
	mov      r0, r7                   ; 020B7678 0700a0e1
	bl       Thunk_020AC6CC           ; 020B767C 12d4ffeb
	mvn      r1, #0                   ; 020B7680 0010e0e3
	mov      r2, r1                   ; 020B7684 0120a0e1
	bl       Thunk_020B805C           ; 020B7688 730200eb
	ldr      r2, [pc, #0xc]           ; 020B768C 0c209fe5
	mov      r1, #2                   ; 020B7690 0210a0e3
	str      r0, [r2, r7, lsl #2]     ; 020B7694 070182e7
	bl       ObjFlagsClear            ; 020B7698 8336ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020B769C f880bde8
	.word    0x0223AC94          ; 020B76A0


WorldSub_020B76A4::
; General logic (not yet identified)
; arm at 0x020B76A4, 0x38 bytes
; calls: TaskCreate, WorldSub_020B7744
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B76A4 08402de9
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020B76A8 20009fe5
	mov      r1, #0x200               ; 020B76AC 021ca0e3
	bl       TaskCreate               ; 020B76B0 5d06ffeb
	; func pointer
	ldr      r2, [pc, #0x18]          ; 020B76B4 18209fe5
	ldr      r1, [pc, #0x18]          ; 020B76B8 18109fe5
	str      r2, [r0, #0x10]          ; 020B76BC 102080e5
	ldr      r0, [r0, #0x14]          ; 020B76C0 140090e5
	str      r0, [r1]                 ; 020B76C4 000081e5
	bl       WorldSub_020B7744        ; 020B76C8 1d0000eb
	pop      {r3, pc}                 ; 020B76CC 0880bde8
	; func pointer -> Sub_020B7978
	.word    0x020B7978          ; 020B76D0
	; func pointer -> Sub_020B7988
	.word    0x020B7988          ; 020B76D4
	.word    0x0223AAC8          ; 020B76D8


WorldSub_020B76DC::
; Leaf function (calls nothing)
; arm at 0x020B76DC, 0x4C bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020B76DC 0f002de9
	ldr      r1, [sp]                 ; 020B76E0 00109de5
	ldr      r0, [pc, #0x38]          ; 020B76E4 38009fe5
	ldr      r2, [sp, #4]             ; 020B76E8 04209de5
	str      r1, [r0, #0x58]          ; 020B76EC 581080e5
	ldr      r1, [sp, #8]             ; 020B76F0 08109de5
	str      r2, [r0, #0x5c]          ; 020B76F4 5c2080e5
	ldr      r2, [sp, #0xc]           ; 020B76F8 0c209de5
	str      r1, [r0, #0x60]          ; 020B76FC 601080e5
	ldr      r1, [sp, #0x10]          ; 020B7700 10109de5
	str      r2, [r0, #0x64]          ; 020B7704 642080e5
	ldr      r2, [sp, #0x14]          ; 020B7708 14209de5
	str      r1, [r0, #0x68]          ; 020B770C 681080e5
	ldr      r1, [sp, #0x18]          ; 020B7710 18109de5
	str      r2, [r0, #0x6c]          ; 020B7714 6c2080e5
	str      r1, [r0, #0x70]          ; 020B7718 701080e5
	add      sp, sp, #0x10            ; 020B771C 10d08de2
	bx       lr                       ; 020B7720 1eff2fe1
	.word    0x0223AAD0          ; 020B7724


WorldSub_020B7728::
; Leaf function (calls nothing)
; arm at 0x020B7728, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020B7728 10009fe5
	ldr      r0, [r0]                 ; 020B772C 000090e5
	cmp      r0, #0                   ; 020B7730 000050e3
	moveq    r0, #1                   ; 020B7734 0100a003
	movne    r0, #0                   ; 020B7738 0000a013
	bx       lr                       ; 020B773C 1eff2fe1
	.word    0x0223AAC8          ; 020B7740


WorldSub_020B7744::
; Contains a loop
; arm at 0x020B7744, 0x234 bytes
; calls: Sub_02080E98, Sub_02080EAC, WorldSub_020AC750, Sub_020B7EE0, WorldSub_020AC764, Thunk_020B805C, ResourceRefAcquire, MsgAllocSlot ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B7744 f8402de9
	sub      sp, sp, #8               ; 020B7748 08d04de2
	ldr      r5, [pc, #0x218]         ; 020B774C 18529fe5
	ldr      r1, [r5, #0x58]          ; 020B7750 581095e5
	ldr      r0, [r5, #0x5c]          ; 020B7754 5c0095e5
	cmp      r1, #0                   ; 020B7758 000051e3
	bne      .loc_020B7768            ; 020B775C 0100001a
	bl       Sub_02080E98             ; 020B7760 cc25ffeb
	b        .loc_020B7778            ; 020B7764 030000ea
.loc_020B7768:
	cmp      r1, #1                   ; 020B7768 010051e3
	movne    r0, #0                   ; 020B776C 0000a013
	bne      .loc_020B7778            ; 020B7770 0000001a
	bl       Sub_02080EAC             ; 020B7774 cc25ffeb
.loc_020B7778:
	ldr      r1, [pc, #0x1f0]         ; 020B7778 f0119fe5
	mov      r4, #0                   ; 020B777C 0040a0e3
	str      r0, [r1, #4]             ; 020B7780 040081e5
	mov      r0, r4                   ; 020B7784 0400a0e1
	bl       WorldSub_020AC750        ; 020B7788 f0d3ffeb
	ldr      r1, [r5, #0x58]          ; 020B778C 581095e5
	ldr      r2, [r5, #0x5c]          ; 020B7790 5c2095e5
	ldr      r3, [r5, #0x60]          ; 020B7794 603095e5
	lsl      r1, r1, #0x10            ; 020B7798 0118a0e1
	lsl      r2, r2, #0x10            ; 020B779C 0228a0e1
	lsl      r3, r3, #0x10            ; 020B77A0 0338a0e1
	asr      r1, r1, #0x10            ; 020B77A4 4118a0e1
	asr      r2, r2, #0x10            ; 020B77A8 4228a0e1
	asr      r3, r3, #0x10            ; 020B77AC 4338a0e1
	bl       Sub_020B7EE0             ; 020B77B0 ca0100eb
	mvn      r1, #0                   ; 020B77B4 0010e0e3
.loc_020B77B8:
	add      r0, r4, #1               ; 020B77B8 010084e2
	lsl      r0, r0, #0x10            ; 020B77BC 0008a0e1
	str      r1, [r5, r4, lsl #2]     ; 020B77C0 041185e7
	asr      r4, r0, #0x10            ; 020B77C4 4048a0e1
	cmp      r4, #0x10                ; 020B77C8 100054e3
	blt      .loc_020B77B8            ; 020B77CC f9ffffba
	mov      r6, #0                   ; 020B77D0 0060a0e3
	mvn      r4, #0                   ; 020B77D4 0040e0e3
.loc_020B77D8:
	mov      r0, r6                   ; 020B77D8 0600a0e1
	bl       WorldSub_020AC764        ; 020B77DC e0d3ffeb
	ldrsb    r0, [r0, #0xe]           ; 020B77E0 de00d0e1
	cmp      r0, #0                   ; 020B77E4 000050e3
	bne      .loc_020B7808            ; 020B77E8 0600001a
	mov      r0, r6                   ; 020B77EC 0600a0e1
	bl       WorldSub_020AC764        ; 020B77F0 dbd3ffeb
	ldr      r1, [r5, #0x58]          ; 020B77F4 581095e5
	mov      r2, r4                   ; 020B77F8 0420a0e1
	lsl      r1, r1, #0x10            ; 020B77FC 0118a0e1
	asr      r1, r1, #0x10            ; 020B7800 4118a0e1
	b        .loc_020B784C            ; 020B7804 100000ea
.loc_020B7808:
	cmp      r0, #1                   ; 020B7808 010050e3
	bne      .loc_020B7824            ; 020B780C 0400001a
	mov      r0, r6                   ; 020B7810 0600a0e1
	bl       WorldSub_020AC764        ; 020B7814 d2d3ffeb
	ldr      r1, [r5, #0x58]          ; 020B7818 581095e5
	ldr      r2, [r5, #0x64]          ; 020B781C 642095e5
	b        .loc_020B783C            ; 020B7820 050000ea
.loc_020B7824:
	cmp      r0, #2                   ; 020B7824 020050e3
	bne      .loc_020B7854            ; 020B7828 0900001a
	mov      r0, r6                   ; 020B782C 0600a0e1
	bl       WorldSub_020AC764        ; 020B7830 cbd3ffeb
	ldr      r1, [r5, #0x58]          ; 020B7834 581095e5
	ldr      r2, [r5, #0x68]          ; 020B7838 682095e5
.loc_020B783C:
	lsl      r1, r1, #0x10            ; 020B783C 0118a0e1
	lsl      r2, r2, #0x10            ; 020B7840 0228a0e1
	asr      r1, r1, #0x10            ; 020B7844 4118a0e1
	asr      r2, r2, #0x10            ; 020B7848 4228a0e1
.loc_020B784C:
	bl       Thunk_020B805C           ; 020B784C 020200eb
	str      r0, [r5, r6, lsl #2]     ; 020B7850 060185e7
.loc_020B7854:
	add      r0, r6, #1               ; 020B7854 010086e2
	lsl      r0, r0, #0x10            ; 020B7858 0008a0e1
	asr      r6, r0, #0x10            ; 020B785C 4068a0e1
	cmp      r6, #4                   ; 020B7860 040056e3
	blt      .loc_020B77D8            ; 020B7864 dbffffba
	mov      r0, #4                   ; 020B7868 0400a0e3
	bl       ResourceRefAcquire       ; 020B786C 2e45ffeb
	bl       MsgAllocSlot             ; 020B7870 54b8ffeb
	mov      r1, #1                   ; 020B7874 0110a0e3
	mov      r6, #0                   ; 020B7878 0060a0e3
	mov      r2, r6                   ; 020B787C 0620a0e1
	mov      r3, r1                   ; 020B7880 0130a0e1
	str      r0, [r5, #0x44]          ; 020B7884 440085e5
	bl       MsgLoadPack              ; 020B7888 72b7ffeb
	mov      r0, r6                   ; 020B788C 0600a0e1
	bl       WorldSub_020AC7B0        ; 020B7890 c6d3ffeb
	mov      r1, r0                   ; 020B7894 0010a0e1
	ldr      r0, [r5, #0x60]          ; 020B7898 600095e5
	ldr      r4, [pc, #0xd0]          ; 020B789C d0409fe5
	add      r0, r0, #1               ; 020B78A0 010080e2
	lsl      r0, r0, #0x10            ; 020B78A4 0008a0e1
	asr      r0, r0, #0x10            ; 020B78A8 4008a0e1
	str      r0, [sp]                 ; 020B78AC 00008de5
	ldr      r2, [r5, #0x58]          ; 020B78B0 582095e5
	ldr      r3, [r5, #0x5c]          ; 020B78B4 5c3095e5
	lsl      r2, r2, #0x10            ; 020B78B8 0228a0e1
	lsl      r3, r3, #0x10            ; 020B78BC 0338a0e1
	mov      r0, r4                   ; 020B78C0 0400a0e1
	asr      r2, r2, #0x10            ; 020B78C4 4228a0e1
	asr      r3, r3, #0x10            ; 020B78C8 4338a0e1
	bl       Sub_020B8128             ; 020B78CC 150200eb
	mov      r0, r4                   ; 020B78D0 0400a0e1
	bl       CanvasClear              ; 020B78D4 7d46ffeb
	mov      r7, #0x38                ; 020B78D8 3870a0e3
	ldr      r0, [r5, #0x44]          ; 020B78DC 440095e5
	mov      r1, r7                   ; 020B78E0 0710a0e1
	bl       MsgGetString             ; 020B78E4 e0b7ffeb
	sub      r1, r7, #0x39            ; 020B78E8 391047e2
	str      r1, [sp]                 ; 020B78EC 00108de5
	str      r0, [sp, #4]             ; 020B78F0 04008de5
	mov      r0, r4                   ; 020B78F4 0400a0e1
	mov      r1, r6                   ; 020B78F8 0610a0e1
	mov      r2, r6                   ; 020B78FC 0620a0e1
	mov      r3, r6                   ; 020B7900 0630a0e1
	bl       CanvasDrawText           ; 020B7904 5c46ffeb
	mov      r0, r4                   ; 020B7908 0400a0e1
	bl       CanvasUpload             ; 020B790C 6446ffeb
	str      r6, [r5, #0x40]          ; 020B7910 406085e5
	strh     r6, [r5, #0x48]          ; 020B7914 b864c5e1
	strh     r6, [r5, #0x4a]          ; 020B7918 ba64c5e1
	mov      r4, r6                   ; 020B791C 0640a0e1
.loc_020B7920:
	add      r0, r6, #1               ; 020B7920 010086e2
	lsl      r0, r0, #0x10            ; 020B7924 0008a0e1
	add      r1, r5, r6, lsl #1       ; 020B7928 861085e0
	asr      r6, r0, #0x10            ; 020B792C 4068a0e1
	strh     r4, [r1, #0x4c]          ; 020B7930 bc44c1e1
	cmp      r6, #2                   ; 020B7934 020056e3
	blt      .loc_020B7920            ; 020B7938 f8ffffba
	ldr      r2, [pc, #0x28]          ; 020B793C 28209fe5
	mvn      r3, #0                   ; 020B7940 0030e0e3
.loc_020B7944:
	add      r0, r4, #1               ; 020B7944 010084e2
	lsl      r0, r0, #0x10            ; 020B7948 0008a0e1
	add      r1, r2, r4, lsl #1       ; 020B794C 841082e0
	asr      r4, r0, #0x10            ; 020B7950 4048a0e1
	strh     r3, [r1, #0x50]          ; 020B7954 b035c1e1
	cmp      r4, #4                   ; 020B7958 040054e3
	blt      .loc_020B7944            ; 020B795C f8ffffba
	bl       WorldSub_020B7AE8        ; 020B7960 600000eb
	add      sp, sp, #8               ; 020B7964 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020B7968 f880bde8
	.word    0x0223AAD0          ; 020B796C
	.word    0x0223AAC8          ; 020B7970
	.word    0x0223AB44          ; 020B7974


Sub_020B7978::
; General logic (not yet identified)
; arm at 0x020B7978, 0x10 bytes
; calls: Sub_020B7BDC, Sub_020B7A80
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020B7978 08402de9
	bl       Sub_020B7BDC             ; 020B797C 960000eb
	bl       Sub_020B7A80             ; 020B7980 3e0000eb
	pop      {r3, pc}                 ; 020B7984 0880bde8


Sub_020B7988::
; Contains a loop
; arm at 0x020B7988, 0xF8 bytes
; calls: ObjDestroy, CanvasFree, ResourceRefRelease, MsgFreeSlot, GfxDrawClipped, Sub_02080EC0, Sub_02080ED8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020B7988 78402de9
	sub      sp, sp, #0xc             ; 020B798C 0cd04de2
	ldr      r5, [pc, #0xd8]          ; 020B7990 d8509fe5
	mov      r6, #0                   ; 020B7994 0060a0e3
	mvn      r4, #0                   ; 020B7998 0040e0e3
.loc_020B799C:
	ldr      r0, [r5, r6, lsl #2]     ; 020B799C 060195e7
	cmp      r0, r4                   ; 020B79A0 040050e1
	beq      .loc_020B79AC            ; 020B79A4 0000000a
	bl       ObjDestroy               ; 020B79A8 fd34ffeb
.loc_020B79AC:
	add      r0, r6, #1               ; 020B79AC 010086e2
	lsl      r0, r0, #0x10            ; 020B79B0 0008a0e1
	asr      r6, r0, #0x10            ; 020B79B4 4068a0e1
	cmp      r6, #0x10                ; 020B79B8 100056e3
	blt      .loc_020B799C            ; 020B79BC f6ffffba
	ldr      r0, [pc, #0xac]          ; 020B79C0 ac009fe5
	bl       CanvasFree               ; 020B79C4 4f0200eb
	mov      r0, #4                   ; 020B79C8 0400a0e3
	bl       ResourceRefRelease       ; 020B79CC f444ffeb
	ldr      r4, [pc, #0x98]          ; 020B79D0 98409fe5
	ldr      r0, [r4, #0x44]          ; 020B79D4 440094e5
	bl       MsgFreeSlot              ; 020B79D8 8eb7ffeb
	mov      r0, #0x20                ; 020B79DC 2000a0e3
	str      r0, [sp]                 ; 020B79E0 00008de5
	str      r0, [sp, #4]             ; 020B79E4 04008de5
	mov      r2, #0                   ; 020B79E8 0020a0e3
	str      r2, [sp, #8]             ; 020B79EC 08208de5
	ldr      r0, [r4, #0x58]          ; 020B79F0 580094e5
	ldr      r1, [r4, #0x5c]          ; 020B79F4 5c1094e5
	mov      r3, r2                   ; 020B79F8 0230a0e1
	bl       GfxDrawClipped           ; 020B79FC bc16ffeb
	ldr      r1, [pc, #0x70]          ; 020B7A00 70109fe5
	ldr      r0, [r4, #0x5c]          ; 020B7A04 5c0094e5
	ldr      r1, [r1, #4]             ; 020B7A08 041091e5
	ldr      r2, [r4, #0x58]          ; 020B7A0C 582094e5
	cmp      r2, #0                   ; 020B7A10 000052e3
	bne      .loc_020B7A20            ; 020B7A14 0100001a
	bl       Sub_02080EC0             ; 020B7A18 2825ffeb
	b        .loc_020B7A2C            ; 020B7A1C 020000ea
.loc_020B7A20:
	cmp      r2, #1                   ; 020B7A20 010052e3
	bne      .loc_020B7A2C            ; 020B7A24 0000001a
	bl       Sub_02080ED8             ; 020B7A28 2a25ffeb
.loc_020B7A2C:
	ldr      r0, [pc, #0x3c]          ; 020B7A2C 3c009fe5
	ldr      r1, [r0, #0x40]          ; 020B7A30 401090e5
	tst      r1, #1                   ; 020B7A34 010011e3
	ldreq    r0, [r0, #0x70]          ; 020B7A38 70009005
	mvneq    r1, #0                   ; 020B7A3C 0010e003
	beq      .loc_020B7A58            ; 020B7A40 0400000a
	ldrsh    r2, [r0, #0x48]          ; 020B7A44 f824d0e1
	ldr      r1, [pc, #0x2c]          ; 020B7A48 2c109fe5
	ldr      r0, [r0, #0x70]          ; 020B7A4C 700090e5
	lsl      r2, r2, #1               ; 020B7A50 8220a0e1
	ldrsh    r1, [r1, r2]             ; 020B7A54 f21091e1
.loc_020B7A58:
	str      r1, [r0]                 ; 020B7A58 001080e5
	ldr      r0, [pc, #0x14]          ; 020B7A5C 14009fe5
	mov      r1, #0                   ; 020B7A60 0010a0e3
	str      r1, [r0]                 ; 020B7A64 001080e5
	add      sp, sp, #0xc             ; 020B7A68 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020B7A6C 7880bde8
	.word    0x0223AAD0          ; 020B7A70
	.word    0x0223AB44          ; 020B7A74
	.word    0x0223AAC8          ; 020B7A78
	.word    0x0223AB20          ; 020B7A7C


Sub_020B7A80::
; General logic (not yet identified)
; arm at 0x020B7A80, 0x68 bytes
; calls: TaskFindById, TaskDelete
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B7A80 08402de9
	ldr      r0, [pc, #0x54]          ; 020B7A84 54009fe5
	mov      r2, #0                   ; 020B7A88 0020a0e3
	ldr      r0, [r0, #0x40]          ; 020B7A8C 400090e5
	tst      r0, #1                   ; 020B7A90 010010e3
	bne      .loc_020B7AA0            ; 020B7A94 0100001a
	tst      r0, #2                   ; 020B7A98 020010e3
	beq      .loc_020B7AC4            ; 020B7A9C 0800000a
.loc_020B7AA0:
	ldr      r0, [pc, #0x38]          ; 020B7AA0 38009fe5
	ldrsh    r1, [r0, #0x4c]          ; 020B7AA4 fc14d0e1
	sub      r1, r1, #1               ; 020B7AA8 011041e2
	strh     r1, [r0, #0x4c]          ; 020B7AAC bc14c0e1
	ldrsh    r1, [r0, #0x4c]          ; 020B7AB0 fc14d0e1
	cmp      r1, #0                   ; 020B7AB4 000051e3
	movlt    r1, #0                   ; 020B7AB8 0010a0b3
	strhlt   r1, [r0, #0x4c]          ; 020B7ABC bc14c0b1
	movlt    r2, #1                   ; 020B7AC0 0120a0b3
.loc_020B7AC4:
	cmp      r2, #1                   ; 020B7AC4 010052e3
	popne    {r3, pc}                 ; 020B7AC8 0880bd18
	ldr      r0, [pc, #0x10]          ; 020B7ACC 10009fe5
	ldr      r0, [r0]                 ; 020B7AD0 000090e5
	bl       TaskFindById             ; 020B7AD4 a005ffeb
	bl       TaskDelete               ; 020B7AD8 8e05ffeb
	pop      {r3, pc}                 ; 020B7ADC 0880bde8
	.word    0x0223AAD0          ; 020B7AE0
	.word    0x0223AAC8          ; 020B7AE4


WorldSub_020B7AE8::
; Contains a loop
; arm at 0x020B7AE8, 0xF4 bytes
; calls: ObjSetAnim, WorldSub_020AC774, ObjSetPosition, ObjFlagsClear
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020B7AE8 f0472de9
	ldr      r3, [pc, #0xe4]          ; 020B7AEC e4309fe5
	mov      r5, #0                   ; 020B7AF0 0050a0e3
	ldr      r0, [r3, #0x6c]          ; 020B7AF4 6c0093e5
	mov      r6, r5                   ; 020B7AF8 0560a0e1
	lsl      r1, r0, #0x10            ; 020B7AFC 0018a0e1
	mov      r4, #1                   ; 020B7B00 0140a0e3
.loc_020B7B04:
	lsl      r0, r4, r6               ; 020B7B04 1406a0e1
	tst      r0, r1, asr #16          ; 020B7B08 410810e1
	addne    r0, r5, #1               ; 020B7B0C 01008512
	addne    r2, r3, r5, lsl #1       ; 020B7B10 85208310
	lslne    r0, r0, #0x10            ; 020B7B14 0008a011
	asrne    r5, r0, #0x10            ; 020B7B18 4058a011
	add      r0, r6, #1               ; 020B7B1C 010086e2
	lsl      r0, r0, #0x10            ; 020B7B20 0008a0e1
	strhne   r6, [r2, #0x50]          ; 020B7B24 b065c211
	asr      r6, r0, #0x10            ; 020B7B28 4068a0e1
	cmp      r6, #3                   ; 020B7B2C 030056e3
	blt      .loc_020B7B04            ; 020B7B30 f3ffffba
	cmp      r5, #0                   ; 020B7B34 000055e3
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020B7B38 f087bd08
	ldr      r0, [pc, #0x94]          ; 020B7B3C 94009fe5
	mov      r6, #1                   ; 020B7B40 0160a0e3
	strh     r5, [r0, #0x4a]          ; 020B7B44 ba54c0e1
	ldrsh    r2, [r0, #0x50]          ; 020B7B48 f025d0e1
	mov      r1, r6                   ; 020B7B4C 0610a0e1
	ldr      r0, [r0, r2, lsl #2]     ; 020B7B50 020190e7
	bl       ObjSetAnim               ; 020B7B54 e934ffeb
	cmp      r5, #1                   ; 020B7B58 010055e3
	moveq    r6, #0                   ; 020B7B5C 0060a003
	beq      .loc_020B7B6C            ; 020B7B60 0100000a
	cmp      r5, #2                   ; 020B7B64 020055e3
	movne    r6, #3                   ; 020B7B68 0360a013
.loc_020B7B6C:
	mov      r7, #0                   ; 020B7B6C 0070a0e3
	cmp      r5, #0                   ; 020B7B70 000055e3
	pople    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020B7B74 f087bdd8
	ldr      r4, [pc, #0x58]          ; 020B7B78 58409fe5
	mov      r8, #2                   ; 020B7B7C 0280a0e3
.loc_020B7B80:
	add      r0, r6, r7               ; 020B7B80 070086e0
	lsl      sl, r0, #1               ; 020B7B84 80a0a0e1
	mov      r0, sl                   ; 020B7B88 0a00a0e1
	bl       WorldSub_020AC774        ; 020B7B8C f8d2ffeb
	mov      sb, r0                   ; 020B7B90 0090a0e1
	add      r0, sl, #1               ; 020B7B94 01008ae2
	bl       WorldSub_020AC774        ; 020B7B98 f5d2ffeb
	add      r1, r4, r7, lsl #1       ; 020B7B9C 871084e0
	ldrsh    sl, [r1, #0x50]          ; 020B7BA0 f0a5d1e1
	mov      r2, r0                   ; 020B7BA4 0020a0e1
	mov      r1, sb                   ; 020B7BA8 0910a0e1
	ldr      r0, [r4, sl, lsl #2]     ; 020B7BAC 0a0194e7
	bl       ObjSetPosition           ; 020B7BB0 ab34ffeb
	ldr      r0, [r4, sl, lsl #2]     ; 020B7BB4 0a0194e7
	mov      r1, r8                   ; 020B7BB8 0810a0e1
	bl       ObjFlagsClear            ; 020B7BBC 3a35ffeb
	add      r0, r7, #1               ; 020B7BC0 010087e2
	lsl      r0, r0, #0x10            ; 020B7BC4 0008a0e1
	cmp      r5, r0, asr #16          ; 020B7BC8 400855e1
	asr      r7, r0, #0x10            ; 020B7BCC 4078a0e1
	bgt      .loc_020B7B80            ; 020B7BD0 eaffffca
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020B7BD4 f087bde8
	.word    0x0223AAD0          ; 020B7BD8


Sub_020B7BDC::
; General logic (not yet identified)
; arm at 0x020B7BDC, 0x184 bytes
; calls: PadGetPressed, Sub_020B7D60, ObjSetAnim, Sub_020AC788, SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020B7BDC f0412de9
	ldr      r8, [pc, #0x170]         ; 020B7BE0 70819fe5
	ldrsh    r6, [r8, #0x48]          ; 020B7BE4 f864d8e1
	bl       PadGetPressed            ; 020B7BE8 f409ffeb
	ldr      r1, [r8, #0x40]          ; 020B7BEC 401098e5
	mov      r5, #0                   ; 020B7BF0 0050a0e3
	mov      r7, r0                   ; 020B7BF4 0070a0e1
	mov      r4, r5                   ; 020B7BF8 0540a0e1
	tst      r1, #1                   ; 020B7BFC 010011e3
	bne      .loc_020B7CEC            ; 020B7C00 3900001a
	tst      r1, #2                   ; 020B7C04 020011e3
	bne      .loc_020B7CEC            ; 020B7C08 3700001a
	tst      r7, #0x10                ; 020B7C0C 100017e3
	beq      .loc_020B7C34            ; 020B7C10 0700000a
	ldrsh    r0, [r8, #0x48]          ; 020B7C14 f804d8e1
	add      r0, r0, #1               ; 020B7C18 010080e2
	strh     r0, [r8, #0x48]          ; 020B7C1C b804c8e1
	ldrsh    r1, [r8, #0x48]          ; 020B7C20 f814d8e1
	ldrsh    r0, [r8, #0x4a]          ; 020B7C24 fa04d8e1
	cmp      r1, r0                   ; 020B7C28 000051e1
	strhge   r5, [r8, #0x48]          ; 020B7C2C b854c8a1
	b        .loc_020B7C5C            ; 020B7C30 090000ea
.loc_020B7C34:
	tst      r7, #0x20                ; 020B7C34 200017e3
	beq      .loc_020B7C60            ; 020B7C38 0800000a
	ldrsh    r0, [r8, #0x48]          ; 020B7C3C f804d8e1
	sub      r0, r0, #1               ; 020B7C40 010040e2
	strh     r0, [r8, #0x48]          ; 020B7C44 b804c8e1
	ldrsh    r0, [r8, #0x48]          ; 020B7C48 f804d8e1
	cmp      r0, #0                   ; 020B7C4C 000050e3
	ldrshlt  r0, [r8, #0x4a]          ; 020B7C50 fa04d8b1
	sublt    r0, r0, #1               ; 020B7C54 010040b2
	strhlt   r0, [r8, #0x48]          ; 020B7C58 b804c8b1
.loc_020B7C5C:
	mov      r5, #1                   ; 020B7C5C 0150a0e3
.loc_020B7C60:
	bl       Sub_020B7D60             ; 020B7C60 3e0000eb
	mov      r4, r0                   ; 020B7C64 0040a0e1
	tst      r7, #1                   ; 020B7C68 010017e3
	bne      .loc_020B7C78            ; 020B7C6C 0100001a
	cmp      r4, #2                   ; 020B7C70 020054e3
	bne      .loc_020B7CB8            ; 020B7C74 0f00001a
.loc_020B7C78:
	ldr      r7, [pc, #0xd8]          ; 020B7C78 d8709fe5
	ldr      r0, [pc, #0xd8]          ; 020B7C7C d8009fe5
	ldr      r2, [r7, #0x40]          ; 020B7C80 402097e5
	mov      r1, #2                   ; 020B7C84 0210a0e3
	orr      r2, r2, #1               ; 020B7C88 012082e3
	str      r2, [r7, #0x40]          ; 020B7C8C 402087e5
	ldrsh    r2, [r7, #0x48]          ; 020B7C90 f824d7e1
	lsl      r2, r2, #1               ; 020B7C94 8220a0e1
	ldrsh    r0, [r0, r2]             ; 020B7C98 f20090e1
	ldr      r0, [r7, r0, lsl #2]     ; 020B7C9C 000197e7
	bl       ObjSetAnim               ; 020B7CA0 9634ffeb
	mov      r0, #0                   ; 020B7CA4 0000a0e3
	bl       Sub_020AC788             ; 020B7CA8 b6d2ffeb
	strh     r0, [r7, #0x4c]          ; 020B7CAC bc04c7e1
	mov      r0, #1                   ; 020B7CB0 0100a0e3
	b        .loc_020B7CE8            ; 020B7CB4 0b0000ea
.loc_020B7CB8:
	tst      r7, #2                   ; 020B7CB8 020017e3
	bne      .loc_020B7CC8            ; 020B7CBC 0100001a
	cmp      r4, #3                   ; 020B7CC0 030054e3
	bne      .loc_020B7CEC            ; 020B7CC4 0800001a
.loc_020B7CC8:
	ldr      r7, [pc, #0x88]          ; 020B7CC8 88709fe5
	mov      r0, #1                   ; 020B7CCC 0100a0e3
	ldr      r1, [r7, #0x40]          ; 020B7CD0 401097e5
	orr      r1, r1, #2               ; 020B7CD4 021081e3
	str      r1, [r7, #0x40]          ; 020B7CD8 401087e5
	bl       Sub_020AC788             ; 020B7CDC a9d2ffeb
	strh     r0, [r7, #0x4c]          ; 020B7CE0 bc04c7e1
	mov      r0, #2                   ; 020B7CE4 0200a0e3
.loc_020B7CE8:
	bl       SoundEffectPlay          ; 020B7CE8 3951ffeb
.loc_020B7CEC:
	cmp      r5, #1                   ; 020B7CEC 010055e3
	beq      .loc_020B7CFC            ; 020B7CF0 0100000a
	cmp      r4, #1                   ; 020B7CF4 010054e3
	popne    {r4, r5, r6, r7, r8, pc} ; 020B7CF8 f081bd18
.loc_020B7CFC:
	ldr      r5, [pc, #0x54]          ; 020B7CFC 54509fe5
	ldr      r0, [r5, #0x40]          ; 020B7D00 400095e5
	tst      r0, #1                   ; 020B7D04 010010e3
	popne    {r4, r5, r6, r7, r8, pc} ; 020B7D08 f081bd18
	ldrsh    r0, [r5, #0x4a]          ; 020B7D0C fa04d5e1
	cmp      r0, #1                   ; 020B7D10 010050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020B7D14 f081bd08
	ldrsh    r0, [r5, #0x48]          ; 020B7D18 f804d5e1
	ldr      r4, [pc, #0x38]          ; 020B7D1C 38409fe5
	mov      r1, #1                   ; 020B7D20 0110a0e3
	lsl      r0, r0, #1               ; 020B7D24 8000a0e1
	ldrsh    r0, [r4, r0]             ; 020B7D28 f00094e1
	ldr      r0, [r5, r0, lsl #2]     ; 020B7D2C 000195e7
	bl       ObjSetAnim               ; 020B7D30 7234ffeb
	lsl      r0, r6, #1               ; 020B7D34 8600a0e1
	ldrsh    r0, [r4, r0]             ; 020B7D38 f00094e1
	mov      r4, #0                   ; 020B7D3C 0040a0e3
	mov      r1, r4                   ; 020B7D40 0410a0e1
	ldr      r0, [r5, r0, lsl #2]     ; 020B7D44 000195e7
	bl       ObjSetAnim               ; 020B7D48 6c34ffeb
	mov      r0, r4                   ; 020B7D4C 0400a0e1
	bl       SoundEffectPlay          ; 020B7D50 1f51ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 020B7D54 f081bde8
	.word    0x0223AAD0          ; 020B7D58
	.word    0x0223AB20          ; 020B7D5C


Sub_020B7D60::
; Contains a loop
; arm at 0x020B7D60, 0x180 bytes
; calls: Thunk_0207B3A0, Thunk_0207B3D0, Thunk_0207B3E0, Sub_020AC79C, ObjGetPosition
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B7D60 f04f2de9
	sub      sp, sp, #0xc             ; 020B7D64 0cd04de2
	mov      r4, #0                   ; 020B7D68 0040a0e3
	str      r4, [sp]                 ; 020B7D6C 00408de5
	bl       Thunk_0207B3A0           ; 020B7D70 8a0dffeb
	cmp      r0, #0                   ; 020B7D74 000050e3
	beq      .loc_020B7D90            ; 020B7D78 0400000a
	bl       Thunk_0207B3D0           ; 020B7D7C 930dffeb
	mov      r7, r0                   ; 020B7D80 0070a0e1
	bl       Thunk_0207B3E0           ; 020B7D84 950dffeb
	mov      sb, r0                   ; 020B7D88 0090a0e1
	mov      r4, #1                   ; 020B7D8C 0140a0e3
.loc_020B7D90:
	ldr      r0, [pc, #0x144]         ; 020B7D90 44019fe5
	ldr      r0, [r0, #0x40]          ; 020B7D94 400090e5
	tst      r0, #1                   ; 020B7D98 010010e3
	bne      .loc_020B7DA8            ; 020B7D9C 0100001a
	tst      r0, #2                   ; 020B7DA0 020010e3
	beq      .loc_020B7DAC            ; 020B7DA4 0000000a
.loc_020B7DA8:
	mov      r4, #0                   ; 020B7DA8 0040a0e3
.loc_020B7DAC:
	cmp      r4, #1                   ; 020B7DAC 010054e3
	bne      .loc_020B7ED0            ; 020B7DB0 4600001a
	ldr      r4, [pc, #0x120]         ; 020B7DB4 20419fe5
	mov      r5, #0                   ; 020B7DB8 0050a0e3
	ldrsh    r6, [r4, #0x4a]          ; 020B7DBC fa64d4e1
	mov      r0, r5                   ; 020B7DC0 0500a0e1
	bl       Sub_020AC79C             ; 020B7DC4 74d2ffeb
	mov      r8, r0                   ; 020B7DC8 0080a0e1
	mov      r0, #1                   ; 020B7DCC 0100a0e3
	bl       Sub_020AC79C             ; 020B7DD0 71d2ffeb
	mov      sl, r0                   ; 020B7DD4 00a0a0e1
	cmp      r6, #0                   ; 020B7DD8 000056e3
	ble      .loc_020B7E64            ; 020B7DDC 200000da
	add      fp, sp, #4               ; 020B7DE0 04b08de2
.loc_020B7DE4:
	add      r0, r4, r5, lsl #1       ; 020B7DE4 850084e0
	ldrsh    r0, [r0, #0x50]          ; 020B7DE8 f005d0e1
	mov      r1, fp                   ; 020B7DEC 0b10a0e1
	add      r2, sp, #8               ; 020B7DF0 08208de2
	ldr      r0, [r4, r0, lsl #2]     ; 020B7DF4 000194e7
	bl       ObjGetPosition           ; 020B7DF8 2534ffeb
	ldr      r0, [sp, #4]             ; 020B7DFC 04009de5
	cmp      r7, r0                   ; 020B7E00 000057e1
	blt      .loc_020B7E50            ; 020B7E04 110000ba
	add      r0, r0, r8               ; 020B7E08 080080e0
	cmp      r7, r0                   ; 020B7E0C 000057e1
	bgt      .loc_020B7E50            ; 020B7E10 0e0000ca
	ldr      r0, [sp, #8]             ; 020B7E14 08009de5
	cmp      sb, r0                   ; 020B7E18 000059e1
	blt      .loc_020B7E50            ; 020B7E1C 0b0000ba
	add      r0, r0, sl               ; 020B7E20 0a0080e0
	cmp      sb, r0                   ; 020B7E24 000059e1
	bgt      .loc_020B7E50            ; 020B7E28 080000ca
	ldr      r0, [pc, #0xa8]          ; 020B7E2C a8009fe5
	ldrsh    r1, [r0, #0x48]          ; 020B7E30 f814d0e1
	cmp      r1, r5                   ; 020B7E34 050051e1
	strhne   r5, [r0, #0x48]          ; 020B7E38 b854c011
	movne    r0, #1                   ; 020B7E3C 0100a013
	strne    r0, [sp]                 ; 020B7E40 00008d15
	moveq    r0, #2                   ; 020B7E44 0200a003
	streq    r0, [sp]                 ; 020B7E48 00008d05
	b        .loc_020B7E64            ; 020B7E4C 040000ea
.loc_020B7E50:
	add      r0, r5, #1               ; 020B7E50 010085e2
	lsl      r0, r0, #0x10            ; 020B7E54 0008a0e1
	cmp      r6, r0, asr #16          ; 020B7E58 400856e1
	asr      r5, r0, #0x10            ; 020B7E5C 4058a0e1
	bgt      .loc_020B7DE4            ; 020B7E60 dfffffca
.loc_020B7E64:
	ldr      r0, [sp]                 ; 020B7E64 00009de5
	cmp      r0, #0                   ; 020B7E68 000050e3
	bne      .loc_020B7ED0            ; 020B7E6C 1700001a
	mov      r0, #2                   ; 020B7E70 0200a0e3
	bl       Sub_020AC79C             ; 020B7E74 48d2ffeb
	mov      r5, #3                   ; 020B7E78 0350a0e3
	mov      r6, r0                   ; 020B7E7C 0060a0e1
	mov      r0, r5                   ; 020B7E80 0500a0e1
	bl       Sub_020AC79C             ; 020B7E84 44d2ffeb
	ldr      r1, [pc, #0x4c]          ; 020B7E88 4c109fe5
	mov      r4, r0                   ; 020B7E8C 0040a0e1
	ldr      r0, [r1, #0xc]           ; 020B7E90 0c0091e5
	add      r1, sp, #4               ; 020B7E94 04108de2
	add      r2, sp, #8               ; 020B7E98 08208de2
	bl       ObjGetPosition           ; 020B7E9C fc33ffeb
	ldr      r0, [sp, #4]             ; 020B7EA0 04009de5
	cmp      r7, r0                   ; 020B7EA4 000057e1
	blt      .loc_020B7ED0            ; 020B7EA8 080000ba
	add      r0, r0, r6               ; 020B7EAC 060080e0
	cmp      r7, r0                   ; 020B7EB0 000057e1
	bgt      .loc_020B7ED0            ; 020B7EB4 050000ca
	ldr      r0, [sp, #8]             ; 020B7EB8 08009de5
	cmp      sb, r0                   ; 020B7EBC 000059e1
	blt      .loc_020B7ED0            ; 020B7EC0 020000ba
	add      r0, r0, r4               ; 020B7EC4 040080e0
	cmp      sb, r0                   ; 020B7EC8 000059e1
	strle    r5, [sp]                 ; 020B7ECC 00508dd5
.loc_020B7ED0:
	ldr      r0, [sp]                 ; 020B7ED0 00009de5
	add      sp, sp, #0xc             ; 020B7ED4 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B7ED8 f08fbde8
	.word    0x0223AAD0          ; 020B7EDC


Sub_020B7EE0::
; General logic (not yet identified)
; arm at 0x020B7EE0, 0x70 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC
; called from 13 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020B7EE0 f0402de9
	sub      sp, sp, #0xc             ; 020B7EE4 0cd04de2
	mov      r7, r0                   ; 020B7EE8 0070a0e1
	ldrsb    r4, [r7, #2]             ; 020B7EEC d240d7e1
	ldrsb    r5, [r7, #3]             ; 020B7EF0 d350d7e1
	ldrsb    r6, [r7, #6]             ; 020B7EF4 d660d7e1
	cmn      r1, #1                   ; 020B7EF8 010071e3
	movne    r4, r1                   ; 020B7EFC 0140a011
	cmn      r2, #1                   ; 020B7F00 010072e3
	movne    r5, r2                   ; 020B7F04 0250a011
	cmn      r3, #1                   ; 020B7F08 010073e3
	ldrsh    r0, [r7]                 ; 020B7F0C f000d7e1
	movne    r6, r3                   ; 020B7F10 0360a011
	bl       ImageLoad                ; 020B7F14 8340ffeb
	and      r0, r6, #0xff            ; 020B7F18 ff0006e2
	str      r0, [sp]                 ; 020B7F1C 00008de5
	mov      ip, #0                   ; 020B7F20 00c0a0e3
	str      ip, [sp, #4]             ; 020B7F24 04c08de5
	ldrsh    r2, [r7]                 ; 020B7F28 f020d7e1
	ldrsh    r3, [r7, #4]             ; 020B7F2C f430d7e1
	mov      r0, r4                   ; 020B7F30 0400a0e1
	mov      r1, r5                   ; 020B7F34 0510a0e1
	str      ip, [sp, #8]             ; 020B7F38 08c08de5
	bl       Sub_02087A48             ; 020B7F3C c13effeb
	ldrsh    r0, [r7]                 ; 020B7F40 f000d7e1
	bl       Sub_020881FC             ; 020B7F44 ac40ffeb
	add      sp, sp, #0xc             ; 020B7F48 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020B7F4C f080bde8


CanvasCreateParams::
; General logic (not yet identified)
; arm at 0x020B7F50, 0xC0 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020B7F50 f0412de9
	sub      sp, sp, #0x18            ; 020B7F54 18d04de2
	mov      r7, r0                   ; 020B7F58 0070a0e1
	ldrsb    r4, [r7, #2]             ; 020B7F5C d240d7e1
	cmn      r1, #1                   ; 020B7F60 010071e3
	ldrb     r8, [r7, #7]             ; 020B7F64 0780d7e5
	movne    r4, r1                   ; 020B7F68 0140a011
	ldrsb    r5, [r7, #3]             ; 020B7F6C d350d7e1
	mvn      r0, #0                   ; 020B7F70 0000e0e3
	cmp      r2, r0                   ; 020B7F74 000052e1
	movne    r5, r2                   ; 020B7F78 0250a011
	ldrsb    r6, [r7, #6]             ; 020B7F7C d660d7e1
	cmp      r3, r0                   ; 020B7F80 000053e1
	ldrb     r2, [r7, #9]             ; 020B7F84 0920d7e5
	movne    r6, r3                   ; 020B7F88 0360a011
	ldrsh    r1, [sp, #0x30]          ; 020B7F8C f013dde1
	ldrb     r3, [r7, #8]             ; 020B7F90 0830d7e5
	ldrb     ip, [r7, #0xb]           ; 020B7F94 0bc0d7e5
	cmp      r1, r0                   ; 020B7F98 000051e1
	ldrb     lr, [r7, #0xc]           ; 020B7F9C 0ce0d7e5
	movne    ip, r1                   ; 020B7FA0 01c0a011
	ldrsh    r1, [sp, #0x34]          ; 020B7FA4 f413dde1
	strh     r8, [sp, #0x10]          ; 020B7FA8 b081cde1
	strh     r3, [sp, #0x12]          ; 020B7FAC b231cde1
	cmp      r1, r0                   ; 020B7FB0 000051e1
	movne    lr, r1                   ; 020B7FB4 01e0a011
	ldrb     r1, [r7, #0xa]           ; 020B7FB8 0a10d7e5
	ldrsh    r0, [r7]                 ; 020B7FBC f000d7e1
	strh     r2, [sp, #0x14]          ; 020B7FC0 b421cde1
	strh     r1, [sp, #0x16]          ; 020B7FC4 b611cde1
	strh     ip, [sp, #0xc]           ; 020B7FC8 bcc0cde1
	strh     lr, [sp, #0xe]           ; 020B7FCC bee0cde1
	bl       ImageLoad                ; 020B7FD0 5440ffeb
	and      r1, r6, #0xff            ; 020B7FD4 ff1006e2
	str      r1, [sp]                 ; 020B7FD8 00108de5
	add      r0, sp, #0x10            ; 020B7FDC 10008de2
	str      r0, [sp, #4]             ; 020B7FE0 04008de5
	add      r6, sp, #0xc             ; 020B7FE4 0c608de2
	ldrsh    r2, [r7]                 ; 020B7FE8 f020d7e1
	ldrsh    r3, [r7, #4]             ; 020B7FEC f430d7e1
	mov      r0, r4                   ; 020B7FF0 0400a0e1
	mov      r1, r5                   ; 020B7FF4 0510a0e1
	str      r6, [sp, #8]             ; 020B7FF8 08608de5
	bl       Sub_02087A48             ; 020B7FFC 913effeb
	ldrsh    r0, [r7]                 ; 020B8000 f000d7e1
	bl       Sub_020881FC             ; 020B8004 7c40ffeb
	add      sp, sp, #0x18            ; 020B8008 18d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020B800C f081bde8


UiSub_020B8010::
; General logic (not yet identified)
; arm at 0x020B8010, 0x1C bytes
; calls: Sub_020B7EE0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B8010 08402de9
	ldrsb    ip, [r0, #6]             ; 020B8014 d6c0d0e1
	add      r3, ip, r3               ; 020B8018 03308ce0
	lsl      r3, r3, #0x10            ; 020B801C 0338a0e1
	asr      r3, r3, #0x10            ; 020B8020 4338a0e1
	bl       Sub_020B7EE0             ; 020B8024 adffffeb
	pop      {r3, pc}                 ; 020B8028 0880bde8


ResourceLoadFromTemplate::
; General logic (not yet identified)
; arm at 0x020B802C, 0x30 bytes
; calls: CanvasCreateParams
; called from 50 known site(s)
	.arm
	push     {r4, lr}                 ; 020B802C 10402de9
	sub      sp, sp, #8               ; 020B8030 08d04de2
	ldrsb    ip, [r0, #6]             ; 020B8034 d6c0d0e1
	ldrsh    r4, [sp, #0x10]          ; 020B8038 f041dde1
	ldrsh    lr, [sp, #0x14]          ; 020B803C f4e1dde1
	add      r3, ip, r3               ; 020B8040 03308ce0
	lsl      r3, r3, #0x10            ; 020B8044 0338a0e1
	asr      r3, r3, #0x10            ; 020B8048 4338a0e1
	stm      sp, {r4, lr}             ; 020B804C 10408de8
	bl       CanvasCreateParams       ; 020B8050 beffffeb
	add      sp, sp, #8               ; 020B8054 08d08de2
	pop      {r4, pc}                 ; 020B8058 1080bde8


Thunk_020B805C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B805C, 0x10 bytes
; called from 11 known site(s)
	.arm
	ldrsh    r3, [r0]                 ; 020B805C f030d0e1
	; func pointer
	ldr      ip, [pc]                 ; 020B8060 00c09fe5
	bx       ip                       ; 020B8064 1cff2fe1
	; func pointer -> ObjCreateFromTemplate
	.word    0x020B806C          ; 020B8068


ObjCreateFromTemplate::
; General logic (not yet identified)
; arm at 0x020B806C, 0xBC bytes
; calls: ObjCreate, ObjFlagsSet
; called from 27 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020B806C f8432de9
	sub      sp, sp, #0x28            ; 020B8070 28d04de2
	mov      r4, r0                   ; 020B8074 0040a0e1
	ldrb     r5, [r4, #0xa]           ; 020B8078 0a50d4e5
	mov      ip, #0                   ; 020B807C 00c0a0e3
	sub      r0, ip, #1               ; 020B8080 01004ce2
	strb     r5, [sp, #0x1c]          ; 020B8084 1c50cde5
	ldrsb    r5, [r4, #2]             ; 020B8088 d250d4e1
	cmp      r1, r0                   ; 020B808C 000051e1
	ldrb     r8, [r4, #5]             ; 020B8090 0580d4e5
	movne    r5, r1                   ; 020B8094 0150a011
	ldrsh    r7, [r4, #6]             ; 020B8098 f670d4e1
	ldrsh    r6, [r4, #8]             ; 020B809C f860d4e1
	ldrb     lr, [r4, #0xb]           ; 020B80A0 0be0d4e5
	ldr      sb, [pc, #0x78]          ; 020B80A4 78909fe5
	cmn      r2, #1                   ; 020B80A8 010072e3
	mov      r0, r3                   ; 020B80AC 0300a0e1
	ldrsb    r1, [r4, #3]             ; 020B80B0 d310d4e1
	movne    ip, r2                   ; 020B80B4 02c0a011
	ldrb     r3, [r4, #4]             ; 020B80B8 0430d4e5
	add      r2, r1, ip               ; 020B80BC 0c2081e0
	str      sb, [sp, #4]             ; 020B80C0 04908de5
	str      r8, [sp, #0x14]          ; 020B80C4 14808de5
	str      r7, [sp, #8]             ; 020B80C8 08708de5
	str      r6, [sp, #0xc]           ; 020B80CC 0c608de5
	strb     lr, [sp, #0x1d]          ; 020B80D0 1de0cde5
	add      ip, sp, #4               ; 020B80D4 04c08de2
	mov      r1, r5                   ; 020B80D8 0510a0e1
	and      r2, r2, #0xff            ; 020B80DC ff2002e2
	str      ip, [sp]                 ; 020B80E0 00c08de5
	bl       ObjCreate                ; 020B80E4 3032ffeb
	ldrh     r1, [r4, #0xc]           ; 020B80E8 bc10d4e1
	mov      r5, r0                   ; 020B80EC 0050a0e1
	tst      r1, #1                   ; 020B80F0 010011e3
	beq      .loc_020B8100            ; 020B80F4 0100000a
	mov      r1, #1                   ; 020B80F8 0110a0e3
	bl       ObjFlagsSet              ; 020B80FC e033ffeb
.loc_020B8100:
	ldrh     r0, [r4, #0xc]           ; 020B8100 bc00d4e1
	tst      r0, #2                   ; 020B8104 020010e3
	beq      .loc_020B8118            ; 020B8108 0200000a
	mov      r0, r5                   ; 020B810C 0500a0e1
	mov      r1, #2                   ; 020B8110 0210a0e3
	bl       ObjFlagsSet              ; 020B8114 da33ffeb
.loc_020B8118:
	mov      r0, r5                   ; 020B8118 0500a0e1
	add      sp, sp, #0x28            ; 020B811C 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B8120 f883bde8
	.word    0x00020065          ; 020B8124


Sub_020B8128::
; General logic (not yet identified)
; arm at 0x020B8128, 0xE4 bytes
; calls: Thunk_02088E5C
; called from 7 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020B8128 f0412de9
	sub      sp, sp, #0x30            ; 020B812C 30d04de2
	ldrsb    ip, [r1]                 ; 020B8130 d0c0d1e1
	cmn      r2, #1                   ; 020B8134 010072e3
	ldrsb    r6, [r1, #5]             ; 020B8138 d560d1e1
	movne    ip, r2                   ; 020B813C 02c0a011
	ldrsb    lr, [r1, #1]             ; 020B8140 d1e0d1e1
	ldrsb    r4, [r1, #4]             ; 020B8144 d440d1e1
	cmn      r3, #1                   ; 020B8148 010073e3
	movne    lr, r3                   ; 020B814C 03e0a011
	ldrsh    r2, [sp, #0x48]          ; 020B8150 f824dde1
	mvn      r3, #0                   ; 020B8154 0030e0e3
	ldrsb    r5, [r1, #6]             ; 020B8158 d650d1e1
	cmn      r2, #1                   ; 020B815C 010072e3
	movne    r4, r2                   ; 020B8160 0240a011
	ldrb     r2, [r1, #0xb]           ; 020B8164 0b20d1e5
	str      r4, [sp, #0x10]          ; 020B8168 10408de5
	mov      r4, #0                   ; 020B816C 0040a0e3
	tst      r2, #4                   ; 020B8170 040012e3
	str      r3, [sp, #0x1c]          ; 020B8174 1c308de5
	ldrshne  r2, [r1, #0xe]           ; 020B8178 fe20d111
	strh     r4, [sp, #0x28]          ; 020B817C b842cde1
	ldrsb    r8, [r1, #2]             ; 020B8180 d280d1e1
	strne    r2, [sp, #0x1c]          ; 020B8184 1c208d15
	ldrb     r2, [r1, #0xb]           ; 020B8188 0b20d1e5
	ldrsb    r7, [r1, #3]             ; 020B818C d370d1e1
	str      ip, [sp]                 ; 020B8190 00c08de5
	tst      r2, #1                   ; 020B8194 010012e3
	ldrhne   r2, [sp, #0x28]          ; 020B8198 b822dd11
	str      lr, [sp, #4]             ; 020B819C 04e08de5
	str      r6, [sp, #0x14]          ; 020B81A0 14608de5
	orrne    r2, r2, #2               ; 020B81A4 02208213
	strhne   r2, [sp, #0x28]          ; 020B81A8 b822cd11
	ldrb     r2, [r1, #0xb]           ; 020B81AC 0b20d1e5
	str      r5, [sp, #0x18]          ; 020B81B0 18508de5
	ldrb     r6, [r1, #9]             ; 020B81B4 0960d1e5
	ldrb     r5, [r1, #0xa]           ; 020B81B8 0a50d1e5
	ldrb     lr, [r1, #7]             ; 020B81BC 07e0d1e5
	ldrb     ip, [r1, #8]             ; 020B81C0 08c0d1e5
	tst      r2, #2                   ; 020B81C4 020012e3
	ldrhne   r2, [sp, #0x28]          ; 020B81C8 b822dd11
	sub      r3, r4, #1               ; 020B81CC 013044e2
	ldrshne  r1, [r1, #0xc]           ; 020B81D0 fc10d111
	strh     r3, [sp, #0x2e]          ; 020B81D4 be32cde1
	orrne    r2, r2, #0x8000          ; 020B81D8 02298213
	strhne   r1, [sp, #0x2e]          ; 020B81DC be12cd11
	add      r1, sp, #0               ; 020B81E0 00108de2
	str      r8, [sp, #8]             ; 020B81E4 08808de5
	str      r7, [sp, #0xc]           ; 020B81E8 0c708de5
	strh     r6, [sp, #0x24]          ; 020B81EC b462cde1
	strh     r5, [sp, #0x26]          ; 020B81F0 b652cde1
	strh     lr, [sp, #0x20]          ; 020B81F4 b0e2cde1
	strh     ip, [sp, #0x22]          ; 020B81F8 b2c2cde1
	strhne   r2, [sp, #0x28]          ; 020B81FC b822cd11
	bl       Thunk_02088E5C           ; 020B8200 1543ffeb
	add      sp, sp, #0x30            ; 020B8204 30d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020B8208 f081bde8


MenuSub_020B820C::
; General logic (not yet identified)
; arm at 0x020B820C, 0xFC bytes
; calls: Thunk_02088E5C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020B820C f0412de9
	sub      sp, sp, #0x30            ; 020B8210 30d04de2
	ldrsb    ip, [r1]                 ; 020B8214 d0c0d1e1
	cmn      r2, #1                   ; 020B8218 010072e3
	ldrsb    r5, [r1, #6]             ; 020B821C d650d1e1
	movne    ip, r2                   ; 020B8220 02c0a011
	ldrsb    lr, [r1, #1]             ; 020B8224 d1e0d1e1
	ldrsb    r4, [r1, #4]             ; 020B8228 d440d1e1
	cmn      r3, #1                   ; 020B822C 010073e3
	movne    lr, r3                   ; 020B8230 03e0a011
	ldrsh    r2, [sp, #0x48]          ; 020B8234 f824dde1
	mvn      r3, #0                   ; 020B8238 0030e0e3
	str      r3, [sp, #0x1c]          ; 020B823C 1c308de5
	cmn      r2, #1                   ; 020B8240 010072e3
	addne    r2, r4, r2               ; 020B8244 02208410
	lslne    r2, r2, #0x10            ; 020B8248 0228a011
	asrne    r4, r2, #0x10            ; 020B824C 4248a011
	ldrb     r2, [r1, #0xb]           ; 020B8250 0b20d1e5
	str      r4, [sp, #0x10]          ; 020B8254 10408de5
	mov      r4, #0                   ; 020B8258 0040a0e3
	tst      r2, #4                   ; 020B825C 040012e3
	ldrshne  r2, [r1, #0xe]           ; 020B8260 fe20d111
	strh     r4, [sp, #0x28]          ; 020B8264 b842cde1
	ldrsb    r7, [r1, #3]             ; 020B8268 d370d1e1
	strne    r2, [sp, #0x1c]          ; 020B826C 1c208d15
	ldrb     r2, [r1, #0xb]           ; 020B8270 0b20d1e5
	ldrsb    r6, [r1, #5]             ; 020B8274 d560d1e1
	str      r5, [sp, #0x18]          ; 020B8278 18508de5
	tst      r2, #1                   ; 020B827C 010012e3
	ldrhne   r2, [sp, #0x28]          ; 020B8280 b822dd11
	ldrsb    r8, [r1, #2]             ; 020B8284 d280d1e1
	str      ip, [sp]                 ; 020B8288 00c08de5
	orrne    r2, r2, #2               ; 020B828C 02208213
	strhne   r2, [sp, #0x28]          ; 020B8290 b822cd11
	ldrb     r2, [r1, #0xb]           ; 020B8294 0b20d1e5
	str      lr, [sp, #4]             ; 020B8298 04e08de5
	str      r6, [sp, #0x14]          ; 020B829C 14608de5
	ldrb     lr, [r1, #7]             ; 020B82A0 07e0d1e5
	ldrb     ip, [r1, #8]             ; 020B82A4 08c0d1e5
	tst      r2, #2                   ; 020B82A8 020012e3
	ldrhne   r2, [sp, #0x28]          ; 020B82AC b822dd11
	ldrb     r5, [r1, #9]             ; 020B82B0 0950d1e5
	ldrb     r6, [r1, #0xa]           ; 020B82B4 0a60d1e5
	orrne    r2, r2, #0x8000          ; 020B82B8 02298213
	ldrsh    r3, [sp, #0x4c]          ; 020B82BC fc34dde1
	str      r7, [sp, #0xc]           ; 020B82C0 0c708de5
	ldrshne  r1, [r1, #0xc]           ; 020B82C4 fc10d111
	add      r7, r5, r3               ; 020B82C8 037085e0
	ldrsh    r5, [sp, #0x50]          ; 020B82CC f055dde1
	sub      r3, r4, #1               ; 020B82D0 013044e2
	strh     r3, [sp, #0x2e]          ; 020B82D4 be32cde1
	add      r5, r6, r5               ; 020B82D8 055086e0
	strhne   r1, [sp, #0x2e]          ; 020B82DC be12cd11
	add      r1, sp, #0               ; 020B82E0 00108de2
	str      r8, [sp, #8]             ; 020B82E4 08808de5
	strh     r7, [sp, #0x24]          ; 020B82E8 b472cde1
	strh     lr, [sp, #0x20]          ; 020B82EC b0e2cde1
	strh     r5, [sp, #0x26]          ; 020B82F0 b652cde1
	strh     ip, [sp, #0x22]          ; 020B82F4 b2c2cde1
	strhne   r2, [sp, #0x28]          ; 020B82F8 b822cd11
	bl       Thunk_02088E5C           ; 020B82FC d642ffeb
	add      sp, sp, #0x30            ; 020B8300 30d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020B8304 f081bde8


CanvasFree::
; General logic (not yet identified)
; arm at 0x020B8308, 0x18 bytes
; calls: CanvasClear, GfxResourceFree
; called from 54 known site(s)
	.arm
	push     {r4, lr}                 ; 020B8308 10402de9
	mov      r4, r0                   ; 020B830C 0040a0e1
	bl       CanvasClear              ; 020B8310 ee43ffeb
	mov      r0, r4                   ; 020B8314 0400a0e1
	bl       GfxResourceFree          ; 020B8318 be43ffeb
	pop      {r4, pc}                 ; 020B831C 1080bde8


CanvasCreateFromTemplate::
; General logic (not yet identified)
; arm at 0x020B8320, 0x24 bytes
; calls: Sub_020B8128
; called from 46 known site(s)
	.arm
	push     {r3, lr}                 ; 020B8320 08402de9
	ldrsb    lr, [r1, #4]             ; 020B8324 d4e0d1e1
	ldrsh    ip, [sp, #8]             ; 020B8328 f8c0dde1
	add      ip, lr, ip               ; 020B832C 0cc08ee0
	lsl      ip, ip, #0x10            ; 020B8330 0cc8a0e1
	asr      ip, ip, #0x10            ; 020B8334 4cc8a0e1
	str      ip, [sp]                 ; 020B8338 00c08de5
	bl       Sub_020B8128             ; 020B833C 79ffffeb
	pop      {r3, pc}                 ; 020B8340 0880bde8


Thunk_020B8344::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B8344, 0x8 bytes
; called from 3 known site(s)
	.arm
	strb     r1, [r0, #0x20]          ; 020B8344 2010c0e5
	bx       lr                       ; 020B8348 1eff2fe1


PointInRect::
; Leaf function (calls nothing)
; arm at 0x020B834C, 0x24 bytes
; called from 3 known site(s)
	.arm
	cmp      r2, r0                   ; 020B834C 000052e1
	ldrshle  r2, [sp]                 ; 020B8350 f020ddd1
	cmple    r0, r2                   ; 020B8354 020050d1
	cmple    r3, r1                   ; 020B8358 010053d1
	ldrshle  r0, [sp, #4]             ; 020B835C f400ddd1
	cmple    r1, r0                   ; 020B8360 000051d1
	movle    r0, #1                   ; 020B8364 0100a0d3
	movgt    r0, #0                   ; 020B8368 0000a0c3
	bx       lr                       ; 020B836C 1eff2fe1


Sub_020B8370::
; General logic (not yet identified)
; arm at 0x020B8370, 0x20 bytes
; calls: Sub_0207B55C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020B8370 08402de9
	ldr      r3, [pc, #0x10]          ; 020B8374 10309fe5
	mov      ip, #0x20                ; 020B8378 20c0a0e3
	mov      r2, #0                   ; 020B837C 0020a0e3
	str      ip, [sp]                 ; 020B8380 00c08de5
	bl       Sub_0207B55C             ; 020B8384 740cffeb
	pop      {r3, pc}                 ; 020B8388 0880bde8
	.word    0x0223AC48          ; 020B838C


NumberToDigits::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020B8390, 0x1A0 bytes
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B8390 f84f2de9
	sub      sp, sp, #0x10            ; 020B8394 10d04de2
	mov      r6, #0                   ; 020B8398 0060a0e3
	mov      sb, #8                   ; 020B839C 0890a0e3
	cmp      r2, #2                   ; 020B83A0 020052e3
	add      r4, sp, #0               ; 020B83A4 00408de2
	moveq    sb, r3                   ; 020B83A8 0390a001
	mov      r7, r6                   ; 020B83AC 0670a0e1
.loc_020B83B0:
	lsl      r5, r6, #1               ; 020B83B0 8650a0e1
	add      r6, r6, #1               ; 020B83B4 016086e2
	strh     r7, [r4, r5]             ; 020B83B8 b57084e1
	cmp      r6, #8                   ; 020B83BC 080056e3
	add      fp, sp, #0               ; 020B83C0 00b08de2
	blt      .loc_020B83B0            ; 020B83C4 f9ffffba
	cmp      r2, #1                   ; 020B83C8 010052e3
	bne      .loc_020B83E4            ; 020B83CC 0400001a
	cmp      r0, #0                   ; 020B83D0 000050e3
	movgt    r7, #1                   ; 020B83D4 0170a0c3
	bgt      .loc_020B83E4            ; 020B83D8 010000ca
	rsblt    r0, r0, #0               ; 020B83DC 000060b2
	movlt    r7, #2                   ; 020B83E0 0270a0b3
.loc_020B83E4:
	mov      r8, r0                   ; 020B83E4 0080a0e1
	cmp      sb, #0                   ; 020B83E8 000059e3
	mov      sl, #0                   ; 020B83EC 00a0a0e3
	ble      .loc_020B843C            ; 020B83F0 110000da
	ldr      r5, [pc, #0x12c]         ; 020B83F4 2c519fe5
	mov      ip, #0xa                 ; 020B83F8 0ac0a0e3
.loc_020B83FC:
	cmp      r8, #0                   ; 020B83FC 000058e3
	beq      .loc_020B843C            ; 020B8400 0d00000a
	lsr      lr, r8, #0x1f            ; 020B8404 a8efa0e1
	smull    r4, r6, r5, r8           ; 020B8408 9548c6e0
	add      r6, lr, r6, asr #2       ; 020B840C 46618ee0
	smull    r4, r6, ip, r6           ; 020B8410 9c46c6e0
	sub      r6, r8, r4               ; 020B8414 046048e0
	lsl      r4, sl, #1               ; 020B8418 8a40a0e1
	strh     r6, [fp, r4]             ; 020B841C b4608be1
	mov      r6, r8                   ; 020B8420 0860a0e1
	smull    r4, r8, r5, r6           ; 020B8424 9546c8e0
	lsr      r4, r6, #0x1f            ; 020B8428 a64fa0e1
	add      r8, r4, r8, asr #2       ; 020B842C 488184e0
	add      sl, sl, #1               ; 020B8430 01a08ae2
	cmp      sl, sb                   ; 020B8434 09005ae1
	blt      .loc_020B83FC            ; 020B8438 efffffba
.loc_020B843C:
	cmp      r0, #0                   ; 020B843C 000050e3
	moveq    sl, #1                   ; 020B8440 01a0a003
	mov      r5, #0                   ; 020B8444 0050a0e3
	add      r4, sp, #0               ; 020B8448 00408de2
	cmp      r2, #1                   ; 020B844C 010052e3
	bne      .loc_020B848C            ; 020B8450 0d00001a
	cmp      r0, #0                   ; 020B8454 000050e3
	beq      .loc_020B84D4            ; 020B8458 1d00000a
	cmp      r7, #1                   ; 020B845C 010057e3
	lsleq    r0, sl, #1               ; 020B8460 8a00a001
	moveq    r2, #0xa                 ; 020B8464 0a20a003
	strheq   r2, [r4, r0]             ; 020B8468 b0208401
	addeq    sl, sl, #1               ; 020B846C 01a08a02
	beq      .loc_020B84D4            ; 020B8470 1700000a
	cmp      r7, #2                   ; 020B8474 020057e3
	lsleq    r0, sl, #1               ; 020B8478 8a00a001
	moveq    r2, #0xb                 ; 020B847C 0b20a003
	strheq   r2, [r4, r0]             ; 020B8480 b0208401
	addeq    sl, sl, #1               ; 020B8484 01a08a02
	b        .loc_020B84D4            ; 020B8488 110000ea
.loc_020B848C:
	cmp      r2, #2                   ; 020B848C 020052e3
	moveq    sl, r3                   ; 020B8490 03a0a001
	beq      .loc_020B84D4            ; 020B8494 0e00000a
	cmp      r2, #3                   ; 020B8498 030052e3
	bne      .loc_020B84C8            ; 020B849C 0900001a
	cmp      r3, #0                   ; 020B84A0 000053e3
	mov      sl, #0                   ; 020B84A4 00a0a0e3
	ble      .loc_020B84D4            ; 020B84A8 090000da
	mov      r2, #0xb                 ; 020B84AC 0b20a0e3
.loc_020B84B0:
	lsl      r0, sl, #1               ; 020B84B0 8a00a0e1
	add      sl, sl, #1               ; 020B84B4 01a08ae2
	strh     r2, [r4, r0]             ; 020B84B8 b02084e1
	cmp      sl, r3                   ; 020B84BC 03005ae1
	blt      .loc_020B84B0            ; 020B84C0 faffffba
	b        .loc_020B84D4            ; 020B84C4 020000ea
.loc_020B84C8:
	cmp      r2, #4                   ; 020B84C8 040052e3
	strheq   r0, [sp]                 ; 020B84CC b000cd01
	moveq    sl, #1                   ; 020B84D0 01a0a003
.loc_020B84D4:
	cmp      sl, #0                   ; 020B84D4 00005ae3
	mov      r0, #0                   ; 020B84D8 0000a0e3
	ble      .loc_020B8518            ; 020B84DC 0d0000da
	; ptr 0x0215A324
	ldr      r7, [pc, #0x44]          ; 020B84E0 44709fe5
	sub      r8, sl, #1               ; 020B84E4 01804ae2
.loc_020B84E8:
	sub      r2, r8, r0               ; 020B84E8 002048e0
	lsl      r2, r2, #1               ; 020B84EC 8220a0e1
	ldrsh    r3, [r4, r2]             ; 020B84F0 f23094e1
	lsl      r2, r0, #1               ; 020B84F4 8020a0e1
	add      r0, r0, #1               ; 020B84F8 010080e2
	ldr      r3, [r7, r3, lsl #2]     ; 020B84FC 033197e7
	cmp      r0, sl                   ; 020B8500 0a0050e1
	ldrb     r6, [r3, #1]             ; 020B8504 0160d3e5
	ldrb     r3, [r3]                 ; 020B8508 0030d3e5
	add      r3, r3, r6, lsl #8       ; 020B850C 063483e0
	strh     r3, [r1, r2]             ; 020B8510 b23081e1
	blt      .loc_020B84E8            ; 020B8514 f3ffffba
.loc_020B8518:
	lsl      r0, r0, #1               ; 020B8518 8000a0e1
	strh     r5, [r1, r0]             ; 020B851C b05081e1
	add      sp, sp, #0x10            ; 020B8520 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B8524 f88fbde8
	.word    0x66666667          ; 020B8528
	.word    0x0215A324          ; 020B852C


Sub_020B8530::
; General logic (not yet identified)
; arm at 0x020B8530, 0x68 bytes
; calls: NumberToDigits, CanvasDrawText, CanvasUpload
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020B8530 f8432de9
	sub      sp, sp, #8               ; 020B8534 08d04de2
	ldr      r6, [pc, #0x54]          ; 020B8538 54609fe5
	mov      r5, #0                   ; 020B853C 0050a0e3
	mov      sb, r0                   ; 020B8540 0090a0e1
	mov      r8, r2                   ; 020B8544 0280a0e1
	mov      r0, r1                   ; 020B8548 0100a0e1
	mov      r4, #8                   ; 020B854C 0840a0e3
	mov      r7, r3                   ; 020B8550 0370a0e1
	mov      r1, r6                   ; 020B8554 0610a0e1
	mov      r2, r5                   ; 020B8558 0520a0e1
	mov      r3, r4                   ; 020B855C 0430a0e1
	bl       NumberToDigits           ; 020B8560 8affffeb
	sub      r0, r4, #9               ; 020B8564 090044e2
	str      r0, [sp]                 ; 020B8568 00008de5
	mov      r0, sb                   ; 020B856C 0900a0e1
	str      r6, [sp, #4]             ; 020B8570 04608de5
	mov      r1, r8                   ; 020B8574 0810a0e1
	mov      r2, r7                   ; 020B8578 0720a0e1
	mov      r3, r5                   ; 020B857C 0530a0e1
	bl       CanvasDrawText           ; 020B8580 3d43ffeb
	mov      r0, sb                   ; 020B8584 0900a0e1
	bl       CanvasUpload             ; 020B8588 4543ffeb
	add      sp, sp, #8               ; 020B858C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B8590 f883bde8
	.word    0x0223AC0C          ; 020B8594


CanvasDrawNumber::
; Uses multiply instructions
; Contains a loop
; arm at 0x020B8598, 0xB8 bytes
; calls: NumberToDigits, CanvasDrawText, CanvasUpload
; called from 20 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B8598 70402de9
	sub      sp, sp, #8               ; 020B859C 08d04de2
	ldrsh    ip, [sp, #0x1c]          ; 020B85A0 fcc1dde1
	mov      r6, r0                   ; 020B85A4 0060a0e1
	mov      r4, r3                   ; 020B85A8 0340a0e1
	mov      r5, r2                   ; 020B85AC 0250a0e1
	cmp      ip, #0                   ; 020B85B0 00005ce3
	mov      r0, r1                   ; 020B85B4 0100a0e1
	mov      r3, #8                   ; 020B85B8 0830a0e3
	bne      .loc_020B85CC            ; 020B85BC 0200001a
	ldr      r1, [pc, #0x84]          ; 020B85C0 84109fe5
	mov      r2, #0                   ; 020B85C4 0020a0e3
	b        .loc_020B85D4            ; 020B85C8 010000ea
.loc_020B85CC:
	ldr      r1, [pc, #0x78]          ; 020B85CC 78109fe5
	mov      r2, #1                   ; 020B85D0 0120a0e3
.loc_020B85D4:
	bl       NumberToDigits           ; 020B85D4 6dffffeb
	ldr      r1, [pc, #0x6c]          ; 020B85D8 6c109fe5
	mov      r2, #0                   ; 020B85DC 0020a0e3
.loc_020B85E0:
	lsl      r0, r2, #1               ; 020B85E0 8200a0e1
	ldrh     r0, [r1, r0]             ; 020B85E4 b00091e1
	cmp      r0, #0                   ; 020B85E8 000050e3
	beq      .loc_020B8604            ; 020B85EC 0400000a
	add      r0, r2, #1               ; 020B85F0 010082e2
	lsl      r0, r0, #0x10            ; 020B85F4 0008a0e1
	asr      r2, r0, #0x10            ; 020B85F8 4028a0e1
	cmp      r2, #0xa                 ; 020B85FC 0a0052e3
	blt      .loc_020B85E0            ; 020B8600 f6ffffba
.loc_020B8604:
	ldrsh    r1, [sp, #0x18]          ; 020B8604 f811dde1
	cmp      r2, #0                   ; 020B8608 000052e3
	moveq    r2, #1                   ; 020B860C 0120a003
	sub      r0, r2, #1               ; 020B8610 010042e2
	mul      r3, r1, r0               ; 020B8614 910003e0
	mvn      r2, #0                   ; 020B8618 0020e0e3
	str      r2, [sp]                 ; 020B861C 00208de5
	ldr      ip, [pc, #0x24]          ; 020B8620 24c09fe5
	sub      r1, r5, r3               ; 020B8624 031045e0
	mov      r0, r6                   ; 020B8628 0600a0e1
	mov      r2, r4                   ; 020B862C 0420a0e1
	mov      r3, #0                   ; 020B8630 0030a0e3
	str      ip, [sp, #4]             ; 020B8634 04c08de5
	bl       CanvasDrawText           ; 020B8638 0f43ffeb
	mov      r0, r6                   ; 020B863C 0600a0e1
	bl       CanvasUpload             ; 020B8640 1743ffeb
	add      sp, sp, #8               ; 020B8644 08d08de2
	pop      {r4, r5, r6, pc}         ; 020B8648 7080bde8
	.word    0x0223AC20          ; 020B864C


Sub_020B8650::
; General logic (not yet identified)
; arm at 0x020B8650, 0x64 bytes
; calls: NumberToDigits, CanvasDrawText, CanvasUpload
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020B8650 f0412de9
	sub      sp, sp, #8               ; 020B8654 08d04de2
	ldr      r5, [pc, #0x50]          ; 020B8658 50509fe5
	mov      r4, #8                   ; 020B865C 0840a0e3
	mov      r8, r0                   ; 020B8660 0080a0e1
	mov      r7, r2                   ; 020B8664 0270a0e1
	mov      r6, r3                   ; 020B8668 0360a0e1
	mov      r0, r1                   ; 020B866C 0100a0e1
	mov      r1, r5                   ; 020B8670 0510a0e1
	mov      r3, r4                   ; 020B8674 0430a0e1
	mov      r2, #1                   ; 020B8678 0120a0e3
	bl       NumberToDigits           ; 020B867C 43ffffeb
	sub      r0, r4, #9               ; 020B8680 090044e2
	str      r0, [sp]                 ; 020B8684 00008de5
	mov      r0, r8                   ; 020B8688 0800a0e1
	mov      r1, r7                   ; 020B868C 0710a0e1
	mov      r2, r6                   ; 020B8690 0620a0e1
	mov      r3, #0                   ; 020B8694 0030a0e3
	str      r5, [sp, #4]             ; 020B8698 04508de5
	bl       CanvasDrawText           ; 020B869C f642ffeb
	mov      r0, r8                   ; 020B86A0 0800a0e1
	bl       CanvasUpload             ; 020B86A4 fe42ffeb
	add      sp, sp, #8               ; 020B86A8 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020B86AC f081bde8
	.word    0x0223ABE4          ; 020B86B0


Sub_020B86B4::
; General logic (not yet identified)
; arm at 0x020B86B4, 0x6C bytes
; calls: NumberToDigits, CanvasDrawText, CanvasUpload
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020B86B4 f8432de9
	sub      sp, sp, #8               ; 020B86B8 08d04de2
	ldr      r4, [pc, #0x58]          ; 020B86BC 58409fe5
	lsl      ip, r1, #0x10            ; 020B86C0 01c8a0e1
	mov      r6, r3                   ; 020B86C4 0360a0e1
	mov      r5, #0                   ; 020B86C8 0050a0e3
	mov      r8, r0                   ; 020B86CC 0080a0e1
	mov      sb, #3                   ; 020B86D0 0390a0e3
	mov      r7, r2                   ; 020B86D4 0270a0e1
	mov      r0, r5                   ; 020B86D8 0500a0e1
	mov      r1, r4                   ; 020B86DC 0410a0e1
	mov      r2, sb                   ; 020B86E0 0920a0e1
	asr      r3, ip, #0x10            ; 020B86E4 4c38a0e1
	bl       NumberToDigits           ; 020B86E8 28ffffeb
	sub      r0, sb, #4               ; 020B86EC 040049e2
	str      r0, [sp]                 ; 020B86F0 00008de5
	mov      r0, r8                   ; 020B86F4 0800a0e1
	mov      r1, r7                   ; 020B86F8 0710a0e1
	mov      r2, r6                   ; 020B86FC 0620a0e1
	mov      r3, r5                   ; 020B8700 0530a0e1
	str      r4, [sp, #4]             ; 020B8704 04408de5
	bl       CanvasDrawText           ; 020B8708 db42ffeb
	mov      r0, r8                   ; 020B870C 0800a0e1
	bl       CanvasUpload             ; 020B8710 e342ffeb
	add      sp, sp, #8               ; 020B8714 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B8718 f883bde8
	.word    0x0223AC34          ; 020B871C


Sub_020B8720::
; General logic (not yet identified)
; arm at 0x020B8720, 0x68 bytes
; calls: Sub_020A5168, MsgNameSlotPtr, CanvasDrawText, CanvasUpload
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B8720 f8402de9
	sub      sp, sp, #8               ; 020B8724 08d04de2
	mov      r5, r3                   ; 020B8728 0350a0e1
	mov      r6, r2                   ; 020B872C 0260a0e1
	mov      ip, #1                   ; 020B8730 01c0a0e3
	ldr      r3, [sp, #0x20]          ; 020B8734 20309de5
	mov      r4, #0                   ; 020B8738 0040a0e3
	mov      r7, r0                   ; 020B873C 0070a0e1
	mov      r0, r4                   ; 020B8740 0400a0e1
	asr      r2, r1, #0x1f            ; 020B8744 c12fa0e1
	str      ip, [sp]                 ; 020B8748 00c08de5
	bl       Sub_020A5168             ; 020B874C 85b2ffeb
	mov      r0, r4                   ; 020B8750 0400a0e1
	bl       MsgNameSlotPtr           ; 020B8754 92b2ffeb
	mov      r1, r6                   ; 020B8758 0610a0e1
	mov      r2, r5                   ; 020B875C 0520a0e1
	sub      r3, r4, #1               ; 020B8760 013044e2
	str      r3, [sp]                 ; 020B8764 00308de5
	mov      r3, r4                   ; 020B8768 0430a0e1
	str      r0, [sp, #4]             ; 020B876C 04008de5
	mov      r0, r7                   ; 020B8770 0700a0e1
	bl       CanvasDrawText           ; 020B8774 c042ffeb
	mov      r0, r7                   ; 020B8778 0700a0e1
	bl       CanvasUpload             ; 020B877C c842ffeb
	add      sp, sp, #8               ; 020B8780 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020B8784 f880bde8


Sub_020B8788::
; Uses multiply instructions
; Contains a loop
; arm at 0x020B8788, 0xE0 bytes
; calls: NumberToDigits, CanvasDrawText, CanvasUpload
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020B8788 f8472de9
	sub      sp, sp, #0x1c            ; 020B878C 1cd04de2
	mov      r7, r2                   ; 020B8790 0270a0e1
	ldr      r2, [pc, #0xc4]          ; 020B8794 c4209fe5
	mov      r8, r0                   ; 020B8798 0080a0e1
	mov      r6, r3                   ; 020B879C 0360a0e1
	mov      sb, r1                   ; 020B87A0 0190a0e1
	mov      r5, #0                   ; 020B87A4 0050a0e3
.loc_020B87A8:
	cmp      sb, #0                   ; 020B87A8 000059e3
	beq      .loc_020B87D4            ; 020B87AC 0800000a
	mov      r3, sb                   ; 020B87B0 0930a0e1
	smull    r0, sb, r2, r3           ; 020B87B4 9203c9e0
	add      r0, r5, #1               ; 020B87B8 010085e2
	lsl      r4, r0, #0x10            ; 020B87BC 0048a0e1
	lsr      r0, r3, #0x1f            ; 020B87C0 a30fa0e1
	asr      r5, r4, #0x10            ; 020B87C4 4458a0e1
	cmp      r5, #8                   ; 020B87C8 080055e3
	add      sb, r0, sb, asr #2       ; 020B87CC 499180e0
	blt      .loc_020B87A8            ; 020B87D0 f4ffffba
.loc_020B87D4:
	cmp      r1, #0                   ; 020B87D4 000051e3
	moveq    r5, #1                   ; 020B87D8 0150a003
	addne    r0, r5, #1               ; 020B87DC 01008512
	lslne    r0, r0, #0x10            ; 020B87E0 0008a011
	mov      sb, #8                   ; 020B87E4 0890a0e3
	asrne    r5, r0, #0x10            ; 020B87E8 4058a011
	add      r4, sp, #8               ; 020B87EC 08408de2
	mov      r0, r1                   ; 020B87F0 0100a0e1
	mov      r1, r4                   ; 020B87F4 0410a0e1
	mov      r3, sb                   ; 020B87F8 0930a0e1
	mov      r2, #1                   ; 020B87FC 0120a0e3
	bl       NumberToDigits           ; 020B8800 e2feffeb
	sub      sl, sb, #9               ; 020B8804 09a049e2
	mov      sb, #0                   ; 020B8808 0090a0e3
	str      sl, [sp]                 ; 020B880C 00a08de5
	mov      r0, r8                   ; 020B8810 0800a0e1
	mov      r1, r7                   ; 020B8814 0710a0e1
	mov      r2, r6                   ; 020B8818 0620a0e1
	mov      r3, sb                   ; 020B881C 0930a0e1
	str      r4, [sp, #4]             ; 020B8820 04408de5
	bl       CanvasDrawText           ; 020B8824 9442ffeb
	mov      r0, r8                   ; 020B8828 0800a0e1
	bl       CanvasUpload             ; 020B882C 9c42ffeb
	; ptr 0x0215A36C
	ldr      r4, [pc, #0x2c]          ; 020B8830 2c409fe5
	str      sl, [sp]                 ; 020B8834 00a08de5
	add      r1, r7, r5, lsl #3       ; 020B8838 851187e0
	mov      r2, r6                   ; 020B883C 0620a0e1
	mov      r3, sb                   ; 020B8840 0930a0e1
	mov      r0, r8                   ; 020B8844 0800a0e1
	str      r4, [sp, #4]             ; 020B8848 04408de5
	bl       CanvasDrawText           ; 020B884C 8a42ffeb
	mov      r0, r8                   ; 020B8850 0800a0e1
	bl       CanvasUpload             ; 020B8854 9242ffeb
	add      sp, sp, #0x1c            ; 020B8858 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020B885C f887bde8
	.word    0x66666667          ; 020B8860
	.word    0x0215A36C          ; 020B8864


Sub_020B8868::
; General logic (not yet identified)
; arm at 0x020B8868, 0x64 bytes
; calls: NumberToDigits, CanvasDrawText, CanvasUpload
; called from 13 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020B8868 f0412de9
	sub      sp, sp, #8               ; 020B886C 08d04de2
	ldr      r5, [pc, #0x50]          ; 020B8870 50509fe5
	mov      r4, #1                   ; 020B8874 0140a0e3
	mov      r8, r0                   ; 020B8878 0080a0e1
	mov      r7, r2                   ; 020B887C 0270a0e1
	mov      r6, r3                   ; 020B8880 0360a0e1
	mov      r0, r1                   ; 020B8884 0100a0e1
	mov      r1, r5                   ; 020B8888 0510a0e1
	mov      r3, r4                   ; 020B888C 0430a0e1
	mov      r2, #4                   ; 020B8890 0420a0e3
	bl       NumberToDigits           ; 020B8894 bdfeffeb
	sub      r0, r4, #2               ; 020B8898 020044e2
	str      r0, [sp]                 ; 020B889C 00008de5
	mov      r0, r8                   ; 020B88A0 0800a0e1
	mov      r1, r7                   ; 020B88A4 0710a0e1
	mov      r2, r6                   ; 020B88A8 0620a0e1
	mov      r3, #0                   ; 020B88AC 0030a0e3
	str      r5, [sp, #4]             ; 020B88B0 04508de5
	bl       CanvasDrawText           ; 020B88B4 7042ffeb
	mov      r0, r8                   ; 020B88B8 0800a0e1
	bl       CanvasUpload             ; 020B88BC 7842ffeb
	add      sp, sp, #8               ; 020B88C0 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020B88C4 f081bde8
	.word    0x0223ABF8          ; 020B88C8


Memcpy_020B88CC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020B88CC, 0x68 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B88CC 70402de9
	; ptr 0x0215A324
	ldr      r3, [pc, #0x58]          ; 020B88D0 58309fe5
	mov      r6, #0                   ; 020B88D4 0060a0e3
	mov      r4, r6                   ; 020B88D8 0640a0e1
	cmp      r2, #0                   ; 020B88DC 000052e3
	ldr      r5, [r3, r1, lsl #2]     ; 020B88E0 015193e7
	ble      .loc_020B891C            ; 020B88E4 0c0000da
.loc_020B88E8:
	ldrsb    r3, [r5]                 ; 020B88E8 d030d5e1
	add      ip, r6, #2               ; 020B88EC 02c086e2
	add      r1, r4, #1               ; 020B88F0 011084e2
	strb     r3, [r0, r6]             ; 020B88F4 0630c0e7
	ldrsb    lr, [r5, #1]             ; 020B88F8 d1e0d5e1
	lsl      r3, r1, #0x10            ; 020B88FC 0138a0e1
	add      r4, r0, r6               ; 020B8900 064080e0
	lsl      r1, ip, #0x10            ; 020B8904 0c18a0e1
	strb     lr, [r4, #1]             ; 020B8908 01e0c4e5
	cmp      r2, r3, asr #16          ; 020B890C 430852e1
	asr      r6, r1, #0x10            ; 020B8910 4168a0e1
	asr      r4, r3, #0x10            ; 020B8914 4348a0e1
	bgt      .loc_020B88E8            ; 020B8918 f2ffffca
.loc_020B891C:
	mov      r2, #0                   ; 020B891C 0020a0e3
	strb     r2, [r0, r6]             ; 020B8920 0620c0e7
	add      r1, r6, #1               ; 020B8924 011086e2
	strb     r2, [r0, r1]             ; 020B8928 0120c0e7
	pop      {r4, r5, r6, pc}         ; 020B892C 7080bde8
	.word    0x0215A324          ; 020B8930


Sub_020B8934::
; General logic (not yet identified)
; arm at 0x020B8934, 0x4C bytes
; calls: Memcpy_020B88CC, CanvasDrawText, CanvasUpload
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B8934 70402de9
	sub      sp, sp, #0x48            ; 020B8938 48d04de2
	add      r4, sp, #8               ; 020B893C 08408de2
	mov      r6, r0                   ; 020B8940 0060a0e1
	mov      r0, r4                   ; 020B8944 0400a0e1
	mov      r5, r3                   ; 020B8948 0350a0e1
	bl       Memcpy_020B88CC          ; 020B894C deffffeb
	mvn      r0, #0                   ; 020B8950 0000e0e3
	str      r0, [sp]                 ; 020B8954 00008de5
	ldrsh    r2, [sp, #0x58]          ; 020B8958 f825dde1
	mov      r0, r6                   ; 020B895C 0600a0e1
	mov      r1, r5                   ; 020B8960 0510a0e1
	mov      r3, #0                   ; 020B8964 0030a0e3
	str      r4, [sp, #4]             ; 020B8968 04408de5
	bl       CanvasDrawText           ; 020B896C 4242ffeb
	mov      r0, r6                   ; 020B8970 0600a0e1
	bl       CanvasUpload             ; 020B8974 4a42ffeb
	add      sp, sp, #0x48            ; 020B8978 48d08de2
	pop      {r4, r5, r6, pc}         ; 020B897C 7080bde8


Sub_020B8980::
; Leaf function (calls nothing)
; arm at 0x020B8980, 0x40 bytes
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B8980 38402de9
	ldrsh    r5, [sp, #0x10]          ; 020B8984 f051dde1
	ldrsh    r4, [sp, #0x14]          ; 020B8988 f441dde1
	ldrsh    lr, [sp, #0x18]          ; 020B898C f8e1dde1
	mov      ip, #0                   ; 020B8990 00c0a0e3
	orr      ip, ip, #1               ; 020B8994 01c08ce3
	strh     r1, [r0]                 ; 020B8998 b010c0e1
	strh     r2, [r0, #2]             ; 020B899C b220c0e1
	strh     r3, [r0, #4]             ; 020B89A0 b430c0e1
	strh     r5, [r0, #6]             ; 020B89A4 b650c0e1
	strh     r4, [r0, #8]             ; 020B89A8 b840c0e1
	strh     lr, [r0, #0xa]           ; 020B89AC bae0c0e1
	strh     r1, [r0, #0xc]           ; 020B89B0 bc10c0e1
	strh     r2, [r0, #0xe]           ; 020B89B4 be20c0e1
	strh     ip, [r0, #0x10]          ; 020B89B8 b0c1c0e1
	pop      {r3, r4, r5, pc}         ; 020B89BC 3880bde8


Sub_020B89C0::
; Leaf function (calls nothing)
; arm at 0x020B89C0, 0xB8 bytes
; called from 3 known site(s)
	.arm
	ldrsh    r1, [r0, #0x10]          ; 020B89C0 f011d0e1
	tst      r1, #1                   ; 020B89C4 010011e3
	mvneq    r0, #0                   ; 020B89C8 0000e003
	bxeq     lr                       ; 020B89CC 1eff2f01
	tst      r1, #2                   ; 020B89D0 020011e3
	movne    r0, #1                   ; 020B89D4 0100a013
	bxne     lr                       ; 020B89D8 1eff2f11
	ldrsh    r3, [r0, #8]             ; 020B89DC f830d0e1
	ldrsh    ip, [r0, #0xc]           ; 020B89E0 fcc0d0e1
	ldrsh    r2, [r0, #0xe]           ; 020B89E4 fe20d0e1
	ldrsh    r1, [r0, #0xa]           ; 020B89E8 fa10d0e1
	add      ip, ip, r3               ; 020B89EC 03c08ce0
	strh     ip, [r0, #0xc]           ; 020B89F0 bcc0c0e1
	add      r1, r2, r1               ; 020B89F4 011082e0
	strh     r1, [r0, #0xe]           ; 020B89F8 be10c0e1
	cmp      r3, #0                   ; 020B89FC 000053e3
	ldrsh    r2, [r0, #4]             ; 020B8A00 f420d0e1
	ldrsh    r1, [r0, #0xc]           ; 020B8A04 fc10d0e1
	ble      .loc_020B8A18            ; 020B8A08 020000da
	cmp      r1, r2                   ; 020B8A0C 020051e1
	strhge   r2, [r0, #0xc]           ; 020B8A10 bc20c0a1
	b        .loc_020B8A20            ; 020B8A14 010000ea
.loc_020B8A18:
	cmp      r1, r2                   ; 020B8A18 020051e1
	strhle   r2, [r0, #0xc]           ; 020B8A1C bc20c0d1
.loc_020B8A20:
	ldrsh    r1, [r0, #0xa]           ; 020B8A20 fa10d0e1
	ldrsh    r2, [r0, #6]             ; 020B8A24 f620d0e1
	cmp      r1, #0                   ; 020B8A28 000051e3
	ldrsh    r1, [r0, #0xe]           ; 020B8A2C fe10d0e1
	ble      .loc_020B8A40            ; 020B8A30 020000da
	cmp      r1, r2                   ; 020B8A34 020051e1
	strhge   r2, [r0, #0xe]           ; 020B8A38 be20c0a1
	b        .loc_020B8A48            ; 020B8A3C 010000ea
.loc_020B8A40:
	cmp      r1, r2                   ; 020B8A40 020051e1
	strhle   r2, [r0, #0xe]           ; 020B8A44 be20c0d1
.loc_020B8A48:
	ldrsh    r2, [r0, #0xc]           ; 020B8A48 fc20d0e1
	ldrsh    r1, [r0, #4]             ; 020B8A4C f410d0e1
	cmp      r2, r1                   ; 020B8A50 010052e1
	ldrsheq  r2, [r0, #0xe]           ; 020B8A54 fe20d001
	ldrsheq  r1, [r0, #6]             ; 020B8A58 f610d001
	cmpeq    r2, r1                   ; 020B8A5C 01005201
	ldrsheq  r1, [r0, #0x10]          ; 020B8A60 f011d001
	orreq    r1, r1, #2               ; 020B8A64 02108103
	strheq   r1, [r0, #0x10]          ; 020B8A68 b011c001
	moveq    r0, #1                   ; 020B8A6C 0100a003
	movne    r0, #0                   ; 020B8A70 0000a013
	bx       lr                       ; 020B8A74 1eff2fe1


Sub_020B8A78::
; Leaf function (calls nothing)
; arm at 0x020B8A78, 0x20 bytes
; called from 29 known site(s)
	.arm
	mov      ip, #0                   ; 020B8A78 00c0a0e3
	orr      ip, ip, #1               ; 020B8A7C 01c08ce3
	strh     r1, [r0]                 ; 020B8A80 b010c0e1
	strh     r2, [r0, #2]             ; 020B8A84 b220c0e1
	strh     r3, [r0, #4]             ; 020B8A88 b430c0e1
	strh     r1, [r0, #6]             ; 020B8A8C b610c0e1
	strh     ip, [r0, #8]             ; 020B8A90 b8c0c0e1
	bx       lr                       ; 020B8A94 1eff2fe1


Sub_020B8A98::
; Leaf function (calls nothing)
; arm at 0x020B8A98, 0x74 bytes
; called from 15 known site(s)
	.arm
	ldrsh    r1, [r0, #8]             ; 020B8A98 f810d0e1
	tst      r1, #1                   ; 020B8A9C 010011e3
	mvneq    r0, #0                   ; 020B8AA0 0000e003
	bxeq     lr                       ; 020B8AA4 1eff2f01
	tst      r1, #2                   ; 020B8AA8 020011e3
	movne    r0, #1                   ; 020B8AAC 0100a013
	bxne     lr                       ; 020B8AB0 1eff2f11
	ldrsh    r1, [r0, #4]             ; 020B8AB4 f410d0e1
	ldrsh    r2, [r0, #6]             ; 020B8AB8 f620d0e1
	cmp      r1, #0                   ; 020B8ABC 000051e3
	add      r1, r2, r1               ; 020B8AC0 011082e0
	strh     r1, [r0, #6]             ; 020B8AC4 b610c0e1
	ldrsh    r2, [r0, #2]             ; 020B8AC8 f220d0e1
	ldrsh    r1, [r0, #6]             ; 020B8ACC f610d0e1
	ble      .loc_020B8AE0            ; 020B8AD0 020000da
	cmp      r1, r2                   ; 020B8AD4 020051e1
	strhge   r2, [r0, #6]             ; 020B8AD8 b620c0a1
	b        .loc_020B8AE8            ; 020B8ADC 010000ea
.loc_020B8AE0:
	cmp      r1, r2                   ; 020B8AE0 020051e1
	strhle   r2, [r0, #6]             ; 020B8AE4 b620c0d1
.loc_020B8AE8:
	ldrsh    r2, [r0, #6]             ; 020B8AE8 f620d0e1
	ldrsh    r1, [r0, #2]             ; 020B8AEC f210d0e1
	cmp      r2, r1                   ; 020B8AF0 010052e1
	ldrsheq  r1, [r0, #8]             ; 020B8AF4 f810d001
	orreq    r1, r1, #2               ; 020B8AF8 02108103
	strheq   r1, [r0, #8]             ; 020B8AFC b810c001
	moveq    r0, #1                   ; 020B8B00 0100a003
	movne    r0, #0                   ; 020B8B04 0000a013
	bx       lr                       ; 020B8B08 1eff2fe1


TouchFindRect::
; Contains a loop
; arm at 0x020B8B0C, 0x114 bytes
; calls: TouchGetFlag, Thunk_0207B3A0, Thunk_0207B3D0, Thunk_0207B3E0, Thunk_0207B370, TouchGetX, TouchGetY, PointInRect
; called from 29 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020B8B0C f8432de9
	sub      sp, sp, #8               ; 020B8B10 08d04de2
	mov      sb, r1                   ; 020B8B14 0190a0e1
	mov      r8, r2                   ; 020B8B18 0280a0e1
	cmp      r0, #0                   ; 020B8B1C 000050e3
	mov      r4, #0                   ; 020B8B20 0040a0e3
	bne      .loc_020B8B38            ; 020B8B24 0300001a
	bl       TouchGetFlag             ; 020B8B28 0c0affeb
	cmp      r0, #1                   ; 020B8B2C 010050e3
	bne      .loc_020B8B84            ; 020B8B30 1300001a
	b        .loc_020B8B70            ; 020B8B34 0d0000ea
.loc_020B8B38:
	cmp      r0, #1                   ; 020B8B38 010050e3
	bne      .loc_020B8B5C            ; 020B8B3C 0600001a
	bl       Thunk_0207B3A0           ; 020B8B40 160affeb
	cmp      r0, #1                   ; 020B8B44 010050e3
	bne      .loc_020B8B84            ; 020B8B48 0d00001a
	bl       Thunk_0207B3D0           ; 020B8B4C 1f0affeb
	mov      r6, r0                   ; 020B8B50 0060a0e1
	bl       Thunk_0207B3E0           ; 020B8B54 210affeb
	b        .loc_020B8B7C            ; 020B8B58 070000ea
.loc_020B8B5C:
	cmp      r0, #2                   ; 020B8B5C 020050e3
	bne      .loc_020B8B84            ; 020B8B60 0700001a
	bl       Thunk_0207B370           ; 020B8B64 010affeb
	cmp      r0, #1                   ; 020B8B68 010050e3
	bne      .loc_020B8B84            ; 020B8B6C 0400001a
.loc_020B8B70:
	bl       TouchGetX                ; 020B8B70 0e0affeb
	mov      r6, r0                   ; 020B8B74 0060a0e1
	bl       TouchGetY                ; 020B8B78 100affeb
.loc_020B8B7C:
	mov      r7, r0                   ; 020B8B7C 0070a0e1
	mov      r4, #1                   ; 020B8B80 0140a0e3
.loc_020B8B84:
	cmp      r4, #1                   ; 020B8B84 010054e3
	mvn      r5, #0                   ; 020B8B88 0050e0e3
	bne      .loc_020B8C14            ; 020B8B8C 2000001a
	cmp      r8, #0                   ; 020B8B90 000058e3
	mov      r4, #0                   ; 020B8B94 0040a0e3
	ble      .loc_020B8C14            ; 020B8B98 1d0000da
	lsl      r0, r7, #0x10            ; 020B8B9C 0708a0e1
	lsl      r1, r6, #0x10            ; 020B8BA0 0618a0e1
	asr      r6, r0, #0x10            ; 020B8BA4 4068a0e1
	asr      r7, r1, #0x10            ; 020B8BA8 4178a0e1
.loc_020B8BAC:
	lsl      r0, r4, #2               ; 020B8BAC 0401a0e1
	add      r1, sb, r0, lsl #1       ; 020B8BB0 801089e0
	lsl      r0, r0, #1               ; 020B8BB4 8000a0e1
	ldrsh    r2, [sb, r0]             ; 020B8BB8 f02099e1
	ldrsh    r0, [r1, #4]             ; 020B8BBC f400d1e1
	ldrsh    r3, [r1, #2]             ; 020B8BC0 f230d1e1
	ldrsh    r1, [r1, #6]             ; 020B8BC4 f610d1e1
	add      r0, r2, r0               ; 020B8BC8 000082e0
	lsl      r0, r0, #0x10            ; 020B8BCC 0008a0e1
	asr      lr, r0, #0x10            ; 020B8BD0 40e8a0e1
	add      r1, r3, r1               ; 020B8BD4 011083e0
	lsl      ip, r1, #0x10            ; 020B8BD8 01c8a0e1
	mov      r0, r7                   ; 020B8BDC 0700a0e1
	mov      r1, r6                   ; 020B8BE0 0610a0e1
	str      lr, [sp]                 ; 020B8BE4 00e08de5
	asr      ip, ip, #0x10            ; 020B8BE8 4cc8a0e1
	str      ip, [sp, #4]             ; 020B8BEC 04c08de5
	bl       PointInRect              ; 020B8BF0 d5fdffeb
	cmp      r0, #1                   ; 020B8BF4 010050e3
	moveq    r5, r4                   ; 020B8BF8 0450a001
	beq      .loc_020B8C14            ; 020B8BFC 0400000a
	add      r0, r4, #1               ; 020B8C00 010084e2
	lsl      r0, r0, #0x10            ; 020B8C04 0008a0e1
	cmp      r8, r0, asr #16          ; 020B8C08 400858e1
	asr      r4, r0, #0x10            ; 020B8C0C 4048a0e1
	bgt      .loc_020B8BAC            ; 020B8C10 e5ffffca
.loc_020B8C14:
	mov      r0, r5                   ; 020B8C14 0500a0e1
	add      sp, sp, #8               ; 020B8C18 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B8C1C f883bde8


TouchFindRectSmall::
; Contains a loop
; arm at 0x020B8C20, 0x10C bytes
; calls: TouchGetFlag, Thunk_0207B3A0, Thunk_0207B3D0, Thunk_0207B3E0, Thunk_0207B370, TouchGetX, TouchGetY, PointInRect
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020B8C20 f8432de9
	sub      sp, sp, #8               ; 020B8C24 08d04de2
	mov      sb, r1                   ; 020B8C28 0190a0e1
	mov      r8, r2                   ; 020B8C2C 0280a0e1
	cmp      r0, #0                   ; 020B8C30 000050e3
	mov      r4, #0                   ; 020B8C34 0040a0e3
	bne      .loc_020B8C4C            ; 020B8C38 0300001a
	bl       TouchGetFlag             ; 020B8C3C c709ffeb
	cmp      r0, #1                   ; 020B8C40 010050e3
	bne      .loc_020B8C98            ; 020B8C44 1300001a
	b        .loc_020B8C84            ; 020B8C48 0d0000ea
.loc_020B8C4C:
	cmp      r0, #1                   ; 020B8C4C 010050e3
	bne      .loc_020B8C70            ; 020B8C50 0600001a
	bl       Thunk_0207B3A0           ; 020B8C54 d109ffeb
	cmp      r0, #1                   ; 020B8C58 010050e3
	bne      .loc_020B8C98            ; 020B8C5C 0d00001a
	bl       Thunk_0207B3D0           ; 020B8C60 da09ffeb
	mov      r6, r0                   ; 020B8C64 0060a0e1
	bl       Thunk_0207B3E0           ; 020B8C68 dc09ffeb
	b        .loc_020B8C90            ; 020B8C6C 070000ea
.loc_020B8C70:
	cmp      r0, #2                   ; 020B8C70 020050e3
	bne      .loc_020B8C98            ; 020B8C74 0700001a
	bl       Thunk_0207B370           ; 020B8C78 bc09ffeb
	cmp      r0, #1                   ; 020B8C7C 010050e3
	bne      .loc_020B8C98            ; 020B8C80 0400001a
.loc_020B8C84:
	bl       TouchGetX                ; 020B8C84 c909ffeb
	mov      r6, r0                   ; 020B8C88 0060a0e1
	bl       TouchGetY                ; 020B8C8C cb09ffeb
.loc_020B8C90:
	mov      r7, r0                   ; 020B8C90 0070a0e1
	mov      r4, #1                   ; 020B8C94 0140a0e3
.loc_020B8C98:
	cmp      r4, #1                   ; 020B8C98 010054e3
	mvn      r5, #0                   ; 020B8C9C 0050e0e3
	bne      .loc_020B8D20            ; 020B8CA0 1e00001a
	cmp      r8, #0                   ; 020B8CA4 000058e3
	mov      r4, #0                   ; 020B8CA8 0040a0e3
	ble      .loc_020B8D20            ; 020B8CAC 1b0000da
	lsl      r0, r7, #0x10            ; 020B8CB0 0708a0e1
	lsl      r1, r6, #0x10            ; 020B8CB4 0618a0e1
	asr      r6, r0, #0x10            ; 020B8CB8 4068a0e1
	asr      r7, r1, #0x10            ; 020B8CBC 4178a0e1
.loc_020B8CC0:
	add      r1, sb, r4, lsl #2       ; 020B8CC0 041189e0
	ldrb     r2, [sb, r4, lsl #2]     ; 020B8CC4 0421d9e7
	ldrb     r0, [r1, #2]             ; 020B8CC8 0200d1e5
	ldrb     r3, [r1, #1]             ; 020B8CCC 0130d1e5
	ldrb     r1, [r1, #3]             ; 020B8CD0 0310d1e5
	add      r0, r2, r0               ; 020B8CD4 000082e0
	lsl      r0, r0, #0x10            ; 020B8CD8 0008a0e1
	asr      lr, r0, #0x10            ; 020B8CDC 40e8a0e1
	add      r1, r3, r1               ; 020B8CE0 011083e0
	lsl      ip, r1, #0x10            ; 020B8CE4 01c8a0e1
	mov      r0, r7                   ; 020B8CE8 0700a0e1
	mov      r1, r6                   ; 020B8CEC 0610a0e1
	str      lr, [sp]                 ; 020B8CF0 00e08de5
	asr      ip, ip, #0x10            ; 020B8CF4 4cc8a0e1
	str      ip, [sp, #4]             ; 020B8CF8 04c08de5
	bl       PointInRect              ; 020B8CFC 92fdffeb
	cmp      r0, #1                   ; 020B8D00 010050e3
	moveq    r5, r4                   ; 020B8D04 0450a001
	beq      .loc_020B8D20            ; 020B8D08 0400000a
	add      r0, r4, #1               ; 020B8D0C 010084e2
	lsl      r0, r0, #0x10            ; 020B8D10 0008a0e1
	cmp      r8, r0, asr #16          ; 020B8D14 400858e1
	asr      r4, r0, #0x10            ; 020B8D18 4048a0e1
	bgt      .loc_020B8CC0            ; 020B8D1C e7ffffca
.loc_020B8D20:
	mov      r0, r5                   ; 020B8D20 0500a0e1
	add      sp, sp, #8               ; 020B8D24 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020B8D28 f883bde8


Sub_020B8D2C::
; General logic (not yet identified)
; arm at 0x020B8D2C, 0x1C bytes
; calls: Sub_0207FE74, BlendOff
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020B8D2C 08402de9
	cmp      r1, #0                   ; 020B8D30 000051e3
	beq      .loc_020B8D40            ; 020B8D34 0100000a
	bl       Sub_0207FE74             ; 020B8D38 4d1cffeb
	pop      {r3, pc}                 ; 020B8D3C 0880bde8
.loc_020B8D40:
	bl       BlendOff                 ; 020B8D40 811cffeb
	pop      {r3, pc}                 ; 020B8D44 0880bde8


Sub_020B8D48::
; General logic (not yet identified)
; arm at 0x020B8D48, 0x30 bytes
; calls: Sub_0207EF80
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020B8D48 08402de9
	ldrsh    ip, [sp, #8]             ; 020B8D4C f8c0dde1
	ldrsh    lr, [sp, #0xc]           ; 020B8D50 fce0dde1
	lsl      r1, r1, #0x14            ; 020B8D54 011aa0e1
	orr      r3, r3, ip, lsl #5       ; 020B8D58 8c3283e1
	orr      r3, r3, lr, lsl #10      ; 020B8D5C 0e3583e1
	lsl      r3, r3, #0x10            ; 020B8D60 0338a0e1
	add      r1, r2, r1, lsr #16      ; 020B8D64 211882e0
	lsr      r3, r3, #0x10            ; 020B8D68 2338a0e1
	mov      r2, #1                   ; 020B8D6C 0120a0e3
	bl       Sub_0207EF80             ; 020B8D70 8218ffeb
	pop      {r3, pc}                 ; 020B8D74 0880bde8


Sub_020B8D78::
; General logic (not yet identified)
; arm at 0x020B8D78, 0x30 bytes
; calls: SaveDataGet
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B8D78 08402de9
	bl       SaveDataGet              ; 020B8D7C e6d0ffeb
	ldr      r2, [r0]                 ; 020B8D80 002090e5
	ldr      r1, [pc, #0x18]          ; 020B8D84 18109fe5
	cmp      r2, r1                   ; 020B8D88 010052e1
	bne      .loc_020B8D9C            ; 020B8D8C 0200001a
	ldr      r0, [r0, #0xc]           ; 020B8D90 0c0090e5
	cmp      r0, #0                   ; 020B8D94 000050e3
	popgt    {r3, pc}                 ; 020B8D98 0880bdc8
.loc_020B8D9C:
	mvn      r0, #0                   ; 020B8D9C 0000e0e3
	pop      {r3, pc}                 ; 020B8DA0 0880bde8
	.word    0x00002717          ; 020B8DA4


MenuSub_020B8DA8::
; General logic (not yet identified)
; arm at 0x020B8DA8, 0x84 bytes
; calls: BarCreate
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020B8DA8 f8412de9
	sub      sp, sp, #0x24            ; 020B8DAC 24d04de2
	ldrsb    r3, [r0]                 ; 020B8DB0 d030d0e1
	cmn      r1, #1                   ; 020B8DB4 010071e3
	mov      r7, #0                   ; 020B8DB8 0070a0e3
	movne    r3, r1                   ; 020B8DBC 0130a011
	sub      r1, r7, #1               ; 020B8DC0 011047e2
	cmp      r2, r1                   ; 020B8DC4 010052e1
	movne    r7, r2                   ; 020B8DC8 0270a011
	ldrsb    r6, [r0, #2]             ; 020B8DCC d260d0e1
	ldrsb    r8, [r0, #1]             ; 020B8DD0 d180d0e1
	ldrb     r5, [r0, #3]             ; 020B8DD4 0350d0e5
	add      r7, r6, r7               ; 020B8DD8 077086e0
	ldrb     r4, [r0, #4]             ; 020B8DDC 0440d0e5
	ldrb     lr, [r0, #5]             ; 020B8DE0 05e0d0e5
	ldrb     ip, [r0, #6]             ; 020B8DE4 06c0d0e5
	ldrb     r2, [r0, #7]             ; 020B8DE8 0720d0e5
	ldrb     r1, [r0, #8]             ; 020B8DEC 0810d0e5
	mov      r6, #4                   ; 020B8DF0 0460a0e3
	add      r0, sp, #0               ; 020B8DF4 00008de2
	str      r3, [sp]                 ; 020B8DF8 00308de5
	str      r8, [sp, #4]             ; 020B8DFC 04808de5
	strb     r7, [sp, #8]             ; 020B8E00 0870cde5
	str      r6, [sp, #0xc]           ; 020B8E04 0c608de5
	str      r5, [sp, #0x10]          ; 020B8E08 10508de5
	str      r4, [sp, #0x14]          ; 020B8E0C 14408de5
	strb     lr, [sp, #0x18]          ; 020B8E10 18e0cde5
	strb     ip, [sp, #0x19]          ; 020B8E14 19c0cde5
	str      r2, [sp, #0x1c]          ; 020B8E18 1c208de5
	str      r1, [sp, #0x20]          ; 020B8E1C 20108de5
	bl       BarCreate                ; 020B8E20 8187ffeb
	add      sp, sp, #0x24            ; 020B8E24 24d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020B8E28 f881bde8


Sub_020B8E2C::
; General logic (not yet identified)
; arm at 0x020B8E2C, 0x24 bytes
; calls: BarSet, Sub_0209ADB4
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B8E2C 38402de9
	mov      r4, r2                   ; 020B8E30 0240a0e1
	mov      r5, r0                   ; 020B8E34 0050a0e1
	mov      r2, #0                   ; 020B8E38 0020a0e3
	bl       BarSet                   ; 020B8E3C 9487ffeb
	mov      r0, r5                   ; 020B8E40 0500a0e1
	mov      r1, r4                   ; 020B8E44 0410a0e1
	bl       Sub_0209ADB4             ; 020B8E48 d987ffeb
	pop      {r3, r4, r5, pc}         ; 020B8E4C 3880bde8


MenuSub_020B8E50::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B8E50, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020B8E50 00c09fe5
	bx       ip                       ; 020B8E54 1cff2fe1
	; func pointer -> BarSet
	.word    0x0209AC94          ; 020B8E58


Thunk_020B8E5C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B8E5C, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020B8E5C 00c09fe5
	bx       ip                       ; 020B8E60 1cff2fe1
	; func pointer -> Sub_0209ADD4
	.word    0x0209ADD4          ; 020B8E64


MenuSub_020B8E68::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B8E68, 0xC bytes
; called from 5 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020B8E68 00c09fe5
	bx       ip                       ; 020B8E6C 1cff2fe1
	; func pointer -> Sub_0209AC68
	.word    0x0209AC68          ; 020B8E70


MenuSub_020B8E74::
; General logic (not yet identified)
; arm at 0x020B8E74, 0x84 bytes
; calls: Sub_0208D780
; called from 14 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020B8E74 18402de9
	sub      sp, sp, #0x24            ; 020B8E78 24d04de2
	ldrsb    lr, [r0]                 ; 020B8E7C d0e0d0e1
	cmn      r1, #1                   ; 020B8E80 010071e3
	mov      r4, #0                   ; 020B8E84 0040a0e3
	movne    lr, r1                   ; 020B8E88 01e0a011
	mov      r1, #0                   ; 020B8E8C 0010a0e3
	sub      ip, r1, #1               ; 020B8E90 01c041e2
	cmp      r2, ip                   ; 020B8E94 0c0052e1
	movne    r1, r2                   ; 020B8E98 0210a011
	mov      r2, #1                   ; 020B8E9C 0120a0e3
	str      lr, [sp]                 ; 020B8EA0 00e08de5
	str      r4, [sp, #4]             ; 020B8EA4 04408de5
	ldrb     r4, [r0, #2]             ; 020B8EA8 0240d0e5
	ldrb     lr, [r0, #3]             ; 020B8EAC 03e0d0e5
	ldrb     ip, [r0, #4]             ; 020B8EB0 04c0d0e5
	str      r2, [sp, #0xc]           ; 020B8EB4 0c208de5
	cmp      r3, #5                   ; 020B8EB8 050053e3
	moveq    r2, #4                   ; 020B8EBC 0420a003
	streq    r2, [sp, #0xc]           ; 020B8EC0 0c208d05
	ldrsb    r2, [r0, #1]             ; 020B8EC4 d120d0e1
	str      r3, [sp, #8]             ; 020B8EC8 08308de5
	ldrb     r3, [r0, #5]             ; 020B8ECC 0530d0e5
	add      r1, r2, r1               ; 020B8ED0 011082e0
	add      r0, sp, #0               ; 020B8ED4 00008de2
	str      r4, [sp, #0x10]          ; 020B8ED8 10408de5
	str      lr, [sp, #0x14]          ; 020B8EDC 14e08de5
	str      ip, [sp, #0x18]          ; 020B8EE0 18c08de5
	str      r3, [sp, #0x1c]          ; 020B8EE4 1c308de5
	str      r1, [sp, #0x20]          ; 020B8EE8 20108de5
	bl       Sub_0208D780             ; 020B8EEC 2352ffeb
	add      sp, sp, #0x24            ; 020B8EF0 24d08de2
	pop      {r3, r4, pc}             ; 020B8EF4 1880bde8


Sub_020B8EF8::
; Leaf function (calls nothing)
; arm at 0x020B8EF8, 0x18 bytes
; called from 4 known site(s)
	.arm
	mov      r2, r1                   ; 020B8EF8 0120a0e1
	; ptr 0x0215A374
	ldr      r1, [pc, #4]             ; 020B8EFC 04109fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 020B8F00 04c09fe5
	bx       ip                       ; 020B8F04 1cff2fe1
	.word    0x0215A374          ; 020B8F08
	; func pointer -> Sub_0208D8E0
	.word    0x0208D8E0          ; 020B8F0C


Sub_020B8F10::
; References strings: "%4d/%4d"
; arm at 0x020B8F10, 0x20 bytes
; calls: Sub_0208D8E0
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 020B8F10 08402de9
	mov      ip, r1                   ; 020B8F14 01c0a0e1
	mov      r3, r2                   ; 020B8F18 0230a0e1
	; string "%4d/%4d"
	ldr      r1, [pc, #8]             ; 020B8F1C 08109fe5
	mov      r2, ip                   ; 020B8F20 0c20a0e1
	bl       Sub_0208D8E0             ; 020B8F24 6d52ffeb
	pop      {r3, pc}                 ; 020B8F28 0880bde8
	; ptr to string "%4d/%4d"
	.word    0x0215A378          ; 020B8F2C


MenuSub_020B8F30::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B8F30, 0xC bytes
; called from 6 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020B8F30 00c09fe5
	bx       ip                       ; 020B8F34 1cff2fe1
	; func pointer -> Sub_0208D950
	.word    0x0208D950          ; 020B8F38


Thunk_020B8F3C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B8F3C, 0xC bytes
; called from 4 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020B8F3C 00c09fe5
	bx       ip                       ; 020B8F40 1cff2fe1
	; func pointer -> Sub_0208D848
	.word    0x0208D848          ; 020B8F44


MenuSub_020B8F48::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B8F48, 0xC bytes
; called from 14 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020B8F48 00c09fe5
	bx       ip                       ; 020B8F4C 1cff2fe1
	; func pointer -> Sub_0208D7D4
	.word    0x0208D7D4          ; 020B8F50


Thunk_020B8F54::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B8F54, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020B8F54 00c09fe5
	bx       ip                       ; 020B8F58 1cff2fe1
	; func pointer -> Sub_0208D814
	.word    0x0208D814          ; 020B8F5C


MenuSub_020B8F60::
; General logic (not yet identified)
; arm at 0x020B8F60, 0x28 bytes
; calls: SoundEffectIsPlaying, SoundEffectPlay
; called from 12 known site(s)
	.arm
	push     {r4, lr}                 ; 020B8F60 10402de9
	mov      r4, r0                   ; 020B8F64 0040a0e1
	bl       SoundEffectIsPlaying     ; 020B8F68 144dffeb
	cmp      r0, #1                   ; 020B8F6C 010050e3
	moveq    r0, #1                   ; 020B8F70 0100a003
	popeq    {r4, pc}                 ; 020B8F74 1080bd08
	mov      r0, r4                   ; 020B8F78 0400a0e1
	bl       SoundEffectPlay          ; 020B8F7C 944cffeb
	mov      r0, #0                   ; 020B8F80 0000a0e3
	pop      {r4, pc}                 ; 020B8F84 1080bde8


Sub_020B8F88::
; General logic (not yet identified)
; arm at 0x020B8F88, 0x2C bytes
; calls: Sub_0208C690, SoftResetForbid, SoftResetAllow, Sub_0208C678
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 020B8F88 08402de9
	cmp      r0, #0                   ; 020B8F8C 000050e3
	bne      .loc_020B8FA0            ; 020B8F90 0200001a
	bl       Sub_0208C690             ; 020B8F94 bd4dffeb
	bl       SoftResetForbid          ; 020B8F98 b04dffeb
	pop      {r3, pc}                 ; 020B8F9C 0880bde8
.loc_020B8FA0:
	cmp      r0, #1                   ; 020B8FA0 010050e3
	popne    {r3, pc}                 ; 020B8FA4 0880bd18
	bl       SoftResetAllow           ; 020B8FA8 a64dffeb
	bl       Sub_0208C678             ; 020B8FAC b14dffeb
	pop      {r3, pc}                 ; 020B8FB0 0880bde8


AreaSub_020B8FB4::
; General logic (not yet identified)
; arm at 0x020B8FB4, 0x3C bytes
; calls: TaskCreate, AreaSub_020B92BC, AreaSub_020B9050
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B8FB4 08402de9
	; func pointer
	ldr      r0, [pc, #0x24]          ; 020B8FB8 24009fe5
	mov      r1, #0x200               ; 020B8FBC 021ca0e3
	bl       TaskCreate               ; 020B8FC0 1900ffeb
	; func pointer
	ldr      r2, [pc, #0x1c]          ; 020B8FC4 1c209fe5
	ldr      r1, [pc, #0x1c]          ; 020B8FC8 1c109fe5
	str      r2, [r0, #0x10]          ; 020B8FCC 102080e5
	ldr      r0, [r0, #0x14]          ; 020B8FD0 140090e5
	str      r0, [r1, #4]             ; 020B8FD4 040081e5
	bl       AreaSub_020B92BC         ; 020B8FD8 b70000eb
	bl       AreaSub_020B9050         ; 020B8FDC 1b0000eb
	pop      {r3, pc}                 ; 020B8FE0 0880bde8
	; func pointer -> Sub_020B90A8
	.word    0x020B90A8          ; 020B8FE4
	; func pointer -> Display_020B90C8
	.word    0x020B90C8          ; 020B8FE8
	.word    0x0223AC88          ; 020B8FEC


AreaSub_020B8FF0::
; Leaf function (calls nothing)
; arm at 0x020B8FF0, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020B8FF0 0f002de9
	ldr      r2, [sp]                 ; 020B8FF4 00209de5
	ldr      r0, [pc, #0x30]          ; 020B8FF8 30009fe5
	ldr      r1, [sp, #4]             ; 020B8FFC 04109de5
	str      r2, [r0, #0x1b4]         ; 020B9000 b42180e5
	ldr      r2, [sp, #8]             ; 020B9004 08209de5
	str      r1, [r0, #0x1b8]         ; 020B9008 b81180e5
	ldr      r1, [sp, #0x10]          ; 020B900C 10109de5
	str      r2, [r0, #0x1bc]         ; 020B9010 bc2180e5
	ldr      r2, [sp, #0x14]          ; 020B9014 14209de5
	str      r1, [r0, #0x1c4]         ; 020B9018 c41180e5
	ldr      r1, [sp, #0xc]           ; 020B901C 0c109de5
	str      r2, [r0, #0x1c8]         ; 020B9020 c82180e5
	str      r1, [r0, #0x1c0]         ; 020B9024 c01180e5
	add      sp, sp, #0x10            ; 020B9028 10d08de2
	bx       lr                       ; 020B902C 1eff2fe1
	.word    0x0223AC94          ; 020B9030


AreaSub_020B9034::
; Leaf function (calls nothing)
; arm at 0x020B9034, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020B9034 10009fe5
	ldr      r0, [r0]                 ; 020B9038 000090e5
	cmp      r0, #0                   ; 020B903C 000050e3
	moveq    r0, #1                   ; 020B9040 0100a003
	movne    r0, #0                   ; 020B9044 0000a013
	bx       lr                       ; 020B9048 1eff2fe1
	.word    0x0223AC88          ; 020B904C


AreaSub_020B9050::
; General logic (not yet identified)
; arm at 0x020B9050, 0x58 bytes
; calls: ModeChange, AreaSub_020B9124, AreaSub_020B91C4, ScreenEffectStart, Sub_020B713C, Sub_020B937C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B9050 38402de9
	mov      r0, #4                   ; 020B9054 0400a0e3
	bl       ModeChange               ; 020B9058 ab2affeb
	bl       AreaSub_020B9124         ; 020B905C 300000eb
	bl       AreaSub_020B91C4         ; 020B9060 570000eb
	mov      r5, #0                   ; 020B9064 0050a0e3
	mov      r4, #0xa                 ; 020B9068 0a40a0e3
	mov      r0, r5                   ; 020B906C 0500a0e1
	mov      r1, r5                   ; 020B9070 0510a0e1
	mov      r2, r5                   ; 020B9074 0520a0e1
	mov      r3, r4                   ; 020B9078 0430a0e1
	bl       ScreenEffectStart        ; 020B907C da01ffeb
	mov      r3, r4                   ; 020B9080 0430a0e1
	mov      r0, #1                   ; 020B9084 0100a0e3
	mov      r1, r5                   ; 020B9088 0510a0e1
	mov      r2, r5                   ; 020B908C 0520a0e1
	bl       ScreenEffectStart        ; 020B9090 d501ffeb
	mov      r0, r5                   ; 020B9094 0500a0e1
	bl       Sub_020B713C             ; 020B9098 27f8ffeb
	mov      r0, r5                   ; 020B909C 0500a0e1
	bl       Sub_020B937C             ; 020B90A0 b50000eb
	pop      {r3, r4, r5, pc}         ; 020B90A4 3880bde8


Sub_020B90A8::
; General logic (not yet identified)
; arm at 0x020B90A8, 0x20 bytes
; calls: Sub_020B713C, Sub_020B937C, Sub_020B9324
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020B90A8 10402de9
	mov      r4, #1                   ; 020B90AC 0140a0e3
	mov      r0, r4                   ; 020B90B0 0400a0e1
	bl       Sub_020B713C             ; 020B90B4 20f8ffeb
	mov      r0, r4                   ; 020B90B8 0400a0e1
	bl       Sub_020B937C             ; 020B90BC ae0000eb
	bl       Sub_020B9324             ; 020B90C0 970000eb
	pop      {r4, pc}                 ; 020B90C4 1080bde8


Display_020B90C8::
; General logic (not yet identified)
; arm at 0x020B90C8, 0x24 bytes, class: display
; calls: Sub_020B713C, Sub_020B937C, Sub_020B9254, Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020B90C8 10402de9
	mov      r4, #2                   ; 020B90CC 0240a0e3
	mov      r0, r4                   ; 020B90D0 0400a0e1
	bl       Sub_020B713C             ; 020B90D4 18f8ffeb
	mov      r0, r4                   ; 020B90D8 0400a0e1
	bl       Sub_020B937C             ; 020B90DC a60000eb
	bl       Sub_020B9254             ; 020B90E0 5b0000eb
	bl       Display_02083B54         ; 020B90E4 9a2affeb
	pop      {r4, pc}                 ; 020B90E8 1080bde8

