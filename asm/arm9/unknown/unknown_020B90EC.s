; unknown/unknown_020B90EC.s  0x020B90EC-0x020BB038  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


Sub_020B90EC::
; General logic (not yet identified)
; arm at 0x020B90EC, 0x38 bytes
; calls: TaskFindById, TaskDelete, TaskGetCurrent
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020B90EC 10402de9
	ldr      r4, [pc, #0x28]          ; 020B90F0 28409fe5
	ldr      r0, [r4, #4]             ; 020B90F4 040094e5
	cmp      r0, #0                   ; 020B90F8 000050e3
	beq      .loc_020B9114            ; 020B90FC 0400000a
	bl       TaskFindById             ; 020B9100 1500ffeb
	bl       TaskDelete               ; 020B9104 0300ffeb
	mov      r0, #0                   ; 020B9108 0000a0e3
	str      r0, [r4, #4]             ; 020B910C 040084e5
	pop      {r4, pc}                 ; 020B9110 1080bde8
.loc_020B9114:
	bl       TaskGetCurrent           ; 020B9114 0900ffeb
	bl       TaskDelete               ; 020B9118 fefffeeb
	pop      {r4, pc}                 ; 020B911C 1080bde8
	.word    0x0223AC88          ; 020B9120


AreaSub_020B9124::
; Contains a loop
; arm at 0x020B9124, 0xA0 bytes
; calls: MsgAllocSlot
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020B9124 38402de9
	ldr      r2, [pc, #0x8c]          ; 020B9128 8c209fe5
	mov      r3, #0                   ; 020B912C 0030a0e3
	str      r3, [r2, #0x180]         ; 020B9130 803182e5
	ldr      r0, [pc, #0x84]          ; 020B9134 84009fe5
	str      r3, [r2, #0x184]         ; 020B9138 843182e5
	strh     r3, [r0, #0x88]          ; 020B913C b838c0e1
	strh     r3, [r0, #0x8a]          ; 020B9140 ba38c0e1
	strh     r3, [r0, #0x8c]          ; 020B9144 bc38c0e1
	strh     r3, [r0, #0x8e]          ; 020B9148 be38c0e1
	strh     r3, [r0, #0x90]          ; 020B914C b039c0e1
	strh     r3, [r0, #0x92]          ; 020B9150 b239c0e1
	mov      r4, r3                   ; 020B9154 0340a0e1
.loc_020B9158:
	add      r0, r3, #1               ; 020B9158 010083e2
	lsl      r0, r0, #0x10            ; 020B915C 0008a0e1
	add      r1, r2, r3               ; 020B9160 031082e0
	asr      r3, r0, #0x10            ; 020B9164 4038a0e1
	strb     r4, [r1, #0x194]         ; 020B9168 9441c1e5
	cmp      r3, #0xe                 ; 020B916C 0e0053e3
	blt      .loc_020B9158            ; 020B9170 f8ffffba
	ldr      r5, [pc, #0x44]          ; 020B9174 44509fe5
	mvn      r0, #0                   ; 020B9178 0000e0e3
	strh     r4, [r5, #0xa2]          ; 020B917C b24ac5e1
	strh     r4, [r5, #0xa4]          ; 020B9180 b44ac5e1
	strh     r0, [r5, #0xa6]          ; 020B9184 b60ac5e1
	bl       MsgAllocSlot             ; 020B9188 0eb2ffeb
	strh     r0, [r5, #0xa8]          ; 020B918C b80ac5e1
	ldr      r3, [pc, #0x24]          ; 020B9190 24309fe5
	mov      r5, #0                   ; 020B9194 0050a0e3
.loc_020B9198:
	add      r0, r4, #1               ; 020B9198 010084e2
	add      r2, r3, r4, lsl #1       ; 020B919C 842083e0
	lsl      r1, r0, #0x10            ; 020B91A0 0018a0e1
	add      r0, r2, #0x100           ; 020B91A4 010c82e2
	asr      r4, r1, #0x10            ; 020B91A8 4148a0e1
	strh     r5, [r0, #0xaa]          ; 020B91AC ba5ac0e1
	cmp      r4, #4                   ; 020B91B0 040054e3
	blt      .loc_020B9198            ; 020B91B4 f7ffffba
	pop      {r3, r4, r5, pc}         ; 020B91B8 3880bde8
	.word    0x0223AC94          ; 020B91BC
	.word    0x0223AD94          ; 020B91C0


AreaSub_020B91C4::
; Contains a loop
; arm at 0x020B91C4, 0x90 bytes
; calls: AreaSub_020B9298
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B91C4 70402de9
	bl       AreaSub_020B9298         ; 020B91C8 320000eb
	ldr      r1, [pc, #0x7c]          ; 020B91CC 7c109fe5
	mov      ip, #0                   ; 020B91D0 00c0a0e3
	ldr      r1, [r1, #0x1b4]         ; 020B91D4 b41191e5
	mov      r3, #0xc                 ; 020B91D8 0c30a0e3
	cmp      r1, #1                   ; 020B91DC 010051e3
	moveq    ip, r3                   ; 020B91E0 03c0a001
	moveq    r3, #0xe                 ; 020B91E4 0e30a003
	cmp      r3, #0                   ; 020B91E8 000053e3
	mov      r2, #0                   ; 020B91EC 0020a0e3
	pople    {r4, r5, r6, pc}         ; 020B91F0 7080bdd8
	ldr      r5, [pc, #0x54]          ; 020B91F4 54509fe5
	mov      r1, #1                   ; 020B91F8 0110a0e3
.loc_020B91FC:
	ldr      r4, [r5, #0x1c4]         ; 020B91FC c44195e5
	add      r6, r2, ip               ; 020B9200 0c6082e0
	tst      r4, r1, lsl r6           ; 020B9204 110614e1
	addne    lr, r5, r2               ; 020B9208 02e08510
	ldrbne   r4, [lr, #0x194]         ; 020B920C 9441de15
	orrne    r4, r4, #1               ; 020B9210 01408413
	strbne   r4, [lr, #0x194]         ; 020B9214 9441ce15
	cmp      r0, #0                   ; 020B9218 000050e3
	bne      .loc_020B9238            ; 020B921C 0500001a
	ldr      r4, [r5, #0x1c8]         ; 020B9220 c84195e5
	tst      r4, r1, lsl r6           ; 020B9224 110614e1
	addne    r4, r5, r2               ; 020B9228 02408510
	ldrbne   lr, [r4, #0x194]         ; 020B922C 94e1d415
	orrne    lr, lr, #2               ; 020B9230 02e08e13
	strbne   lr, [r4, #0x194]         ; 020B9234 94e1c415
.loc_020B9238:
	add      r2, r2, #1               ; 020B9238 012082e2
	lsl      r2, r2, #0x10            ; 020B923C 0228a0e1
	cmp      r3, r2, asr #16          ; 020B9240 420853e1
	asr      r2, r2, #0x10            ; 020B9244 4228a0e1
	bgt      .loc_020B91FC            ; 020B9248 ebffffca
	pop      {r4, r5, r6, pc}         ; 020B924C 7080bde8
	.word    0x0223AC94          ; 020B9250


Sub_020B9254::
; Leaf function (calls nothing)
; arm at 0x020B9254, 0x44 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x34]          ; 020B9254 34009fe5
	mov      r3, #0                   ; 020B9258 0030a0e3
	ldr      r0, [r0, #0x1b4]         ; 020B925C b40190e5
	cmp      r0, #1                   ; 020B9260 010050e3
	ldr      r0, [pc, #0x24]          ; 020B9264 24009fe5
	moveq    r3, #0xc                 ; 020B9268 0c30a003
	ldr      r1, [r0, #0x180]         ; 020B926C 801190e5
	ldr      r2, [r0, #0x1c0]         ; 020B9270 c02190e5
	tst      r1, #0x8000              ; 020B9274 020911e3
	ldreq    r0, [pc, #0x14]          ; 020B9278 14009f05
	ldrsheq  r0, [r0, #0xa4]          ; 020B927C f40ad001
	addeq    r0, r0, r3               ; 020B9280 03008000
	mvnne    r0, #0                   ; 020B9284 0000e013
	str      r0, [r2]                 ; 020B9288 000082e5
	bx       lr                       ; 020B928C 1eff2fe1
	.word    0x0223AC94          ; 020B9290
	.word    0x0223AD94          ; 020B9294


AreaSub_020B9298::
; General logic (not yet identified)
; arm at 0x020B9298, 0x24 bytes
; calls: EventFlagTest
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020B9298 10402de9
	ldr      r0, [pc, #0x14]          ; 020B929C 14009fe5
	mov      r4, #0                   ; 020B92A0 0040a0e3
	bl       EventFlagTest            ; 020B92A4 8ccfffeb
	cmp      r0, #1                   ; 020B92A8 010050e3
	moveq    r4, #1                   ; 020B92AC 0140a003
	mov      r0, r4                   ; 020B92B0 0400a0e1
	pop      {r4, pc}                 ; 020B92B4 1080bde8
	.word    0x0000016B          ; 020B92B8


AreaSub_020B92BC::
; General logic (not yet identified)
; arm at 0x020B92BC, 0x34 bytes
; calls: TaskCreate
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B92BC 08402de9
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 020B92C0 1c009fe5
	mov      r1, #0x200               ; 020B92C4 021ca0e3
	bl       TaskCreate               ; 020B92C8 57fffeeb
	; func pointer
	ldr      r2, [pc, #0x14]          ; 020B92CC 14209fe5
	ldr      r1, [pc, #0x14]          ; 020B92D0 14109fe5
	str      r2, [r0, #0x10]          ; 020B92D4 102080e5
	ldr      r0, [r0, #0x14]          ; 020B92D8 140090e5
	str      r0, [r1]                 ; 020B92DC 000081e5
	pop      {r3, pc}                 ; 020B92E0 0880bde8
	; func pointer -> Thunk_020B92F0
	.word    0x020B92F0          ; 020B92E4
	; func pointer -> Sub_020B92F4
	.word    0x020B92F4          ; 020B92E8
	.word    0x0223AC88          ; 020B92EC


Thunk_020B92F0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B92F0, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020B92F0 1eff2fe1


Sub_020B92F4::
; Leaf function (calls nothing)
; arm at 0x020B92F4, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020B92F4 08009fe5
	mov      r1, #0                   ; 020B92F8 0010a0e3
	str      r1, [r0]                 ; 020B92FC 001080e5
	bx       lr                       ; 020B9300 1eff2fe1
	.word    0x0223AC88          ; 020B9304


Sub_020B9308::
; General logic (not yet identified)
; arm at 0x020B9308, 0x1C bytes
; calls: TaskFindById, TaskDelete
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020B9308 08402de9
	ldr      r0, [pc, #0xc]           ; 020B930C 0c009fe5
	ldr      r0, [r0]                 ; 020B9310 000090e5
	bl       TaskFindById             ; 020B9314 90fffeeb
	bl       TaskDelete               ; 020B9318 7efffeeb
	pop      {r3, pc}                 ; 020B931C 0880bde8
	.word    0x0223AC88          ; 020B9320


Sub_020B9324::
; General logic (not yet identified)
; arm at 0x020B9324, 0x58 bytes
; calls: PadGetPressed, Sub_020B90EC, Sub_020B9308
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020B9324 10402de9
	mov      r4, #0                   ; 020B9328 0040a0e3
	bl       PadGetPressed            ; 020B932C 2304ffeb
	ldr      r0, [pc, #0x3c]          ; 020B9330 3c009fe5
	ldr      r0, [r0, #0x180]         ; 020B9334 800190e5
	tst      r0, #0x800               ; 020B9338 020b10e3
	beq      .loc_020B9360            ; 020B933C 0700000a
	ldr      r0, [pc, #0x30]          ; 020B9340 30009fe5
	ldrsh    r1, [r0, #0xac]          ; 020B9344 fc1ad0e1
	sub      r1, r1, #1               ; 020B9348 011041e2
	strh     r1, [r0, #0xac]          ; 020B934C bc1ac0e1
	ldrsh    r1, [r0, #0xac]          ; 020B9350 fc1ad0e1
	cmp      r1, #0                   ; 020B9354 000051e3
	strhle   r4, [r0, #0xac]          ; 020B9358 bc4ac0d1
	movle    r4, #1                   ; 020B935C 0140a0d3
.loc_020B9360:
	cmp      r4, #1                   ; 020B9360 010054e3
	popne    {r4, pc}                 ; 020B9364 1080bd18
	bl       Sub_020B90EC             ; 020B9368 5fffffeb
	bl       Sub_020B9308             ; 020B936C e5ffffeb
	pop      {r4, pc}                 ; 020B9370 1080bde8
	.word    0x0223AC94          ; 020B9374
	.word    0x0223AD94          ; 020B9378


Sub_020B937C::
; Leaf function (calls nothing)
; arm at 0x020B937C, 0x18 bytes
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020B937C 08402de9
	; ptr 0x0215A380
	ldr      r1, [pc, #8]             ; 020B9380 08109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020B9384 000191e7
	blx      r0                       ; 020B9388 30ff2fe1
	pop      {r3, pc}                 ; 020B938C 0880bde8
	.word    0x0215A380          ; 020B9390


Sub_020B9394::
; Uses multiply instructions
; arm at 0x020B9394, 0x178 bytes
; calls: Sub_020AC6B8, Sub_020B7EE0, Sub_020AC6DC, Sub_020BA01C, Sub_020BA7F0, ObjFlagsSet, Sub_020AC72C, ObjSetPosition ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020B9394 f8402de9
	sub      sp, sp, #8               ; 020B9398 08d04de2
	ldr      r6, [pc, #0x160]         ; 020B939C 60619fe5
	ldr      r0, [r6, #0x1b4]         ; 020B93A0 b40196e5
	add      r0, r0, r0, lsl #1       ; 020B93A4 800080e0
	bl       Sub_020AC6B8             ; 020B93A8 c2ccffeb
	mvn      r5, #0                   ; 020B93AC 0050e0e3
	mov      r1, r5                   ; 020B93B0 0510a0e1
	mov      r2, r5                   ; 020B93B4 0520a0e1
	mov      r3, r5                   ; 020B93B8 0530a0e1
	bl       Sub_020B7EE0             ; 020B93BC c7faffeb
	ldr      r0, [r6, #0x1b4]         ; 020B93C0 b40196e5
	add      r0, r0, r0, lsl #1       ; 020B93C4 800080e0
	add      r0, r0, #1               ; 020B93C8 010080e2
	bl       Sub_020AC6B8             ; 020B93CC b9ccffeb
	mov      r1, r5                   ; 020B93D0 0510a0e1
	mov      r2, r5                   ; 020B93D4 0520a0e1
	mov      r3, r5                   ; 020B93D8 0530a0e1
	bl       Sub_020B7EE0             ; 020B93DC bffaffeb
	ldr      r0, [r6, #0x1b4]         ; 020B93E0 b40196e5
	add      r0, r0, r0, lsl #1       ; 020B93E4 800080e0
	add      r0, r0, #2               ; 020B93E8 020080e2
	bl       Sub_020AC6B8             ; 020B93EC b1ccffeb
	mov      r1, r5                   ; 020B93F0 0510a0e1
	mov      r2, r5                   ; 020B93F4 0520a0e1
	mov      r3, r5                   ; 020B93F8 0530a0e1
	bl       Sub_020B7EE0             ; 020B93FC b7faffeb
	ldr      r0, [r6, #0x1b4]         ; 020B9400 b40196e5
	add      r0, r0, #1               ; 020B9404 010080e2
	bl       Sub_020AC6DC             ; 020B9408 b3ccffeb
	add      r1, sp, #2               ; 020B940C 02108de2
	add      r2, sp, #0               ; 020B9410 00208de2
	mov      r4, r0                   ; 020B9414 0040a0e1
	bl       Sub_020BA01C             ; 020B9418 ff0200eb
	ldrsh    r3, [sp, #2]             ; 020B941C f230dde1
	ldr      r1, [pc, #0xe0]          ; 020B9420 e0109fe5
	rsb      r0, r5, #0x100           ; 020B9424 010c65e2
	strh     r3, [r1, #0x88]          ; 020B9428 b838c1e1
	ldrsh    r2, [sp, #4]             ; 020B942C f420dde1
	strh     r2, [r1, #0x8a]          ; 020B9430 ba28c1e1
	strh     r3, [r1, #0x90]          ; 020B9434 b039c1e1
	strh     r2, [r1, #0x92]          ; 020B9438 b229c1e1
	ldrsh    r2, [sp]                 ; 020B943C f020dde1
	strh     r2, [r1, #0xa2]          ; 020B9440 b22ac1e1
	strh     r4, [r1, #0xa4]          ; 020B9444 b44ac1e1
	ldr      r1, [r6, #0x180]         ; 020B9448 801196e5
	orr      r0, r1, r0               ; 020B944C 000081e1
	str      r0, [r6, #0x180]         ; 020B9450 800186e5
	bl       Sub_020BA7F0             ; 020B9454 e50400eb
	cmp      r0, r5                   ; 020B9458 050050e1
	ldreq    r0, [r6, #0x180]         ; 020B945C 80019605
	mov      r4, #2                   ; 020B9460 0240a0e3
	orreq    r0, r0, #0x10000         ; 020B9464 01088003
	streq    r0, [r6, #0x180]         ; 020B9468 80018605
	ldr      r6, [pc, #0x90]          ; 020B946C 90609fe5
	mov      r1, r4                   ; 020B9470 0410a0e1
	ldr      r0, [r6, #0x74]          ; 020B9474 740096e5
	bl       ObjFlagsSet              ; 020B9478 012fffeb
	ldr      r1, [r6, #0x1bc]         ; 020B947C bc1196e5
	sub      r0, r4, #3               ; 020B9480 030044e2
	cmp      r1, r0                   ; 020B9484 000051e1
	beq      .loc_020B94E0            ; 020B9488 1400000a
	ldr      r0, [r6, #0x180]         ; 020B948C 800196e5
	tst      r0, #0x10000             ; 020B9490 010810e3
	bne      .loc_020B94E0            ; 020B9494 1100001a
	mov      r5, #6                   ; 020B9498 0650a0e3
	mul      r0, r1, r5               ; 020B949C 910500e0
	add      r0, r0, #2               ; 020B94A0 020080e2
	bl       Sub_020AC72C             ; 020B94A4 a0ccffeb
	ldr      r1, [r6, #0x1bc]         ; 020B94A8 bc1196e5
	mov      r7, r0                   ; 020B94AC 0070a0e1
	mul      r0, r1, r5               ; 020B94B0 910500e0
	add      r0, r0, #3               ; 020B94B4 030080e2
	bl       Sub_020AC72C             ; 020B94B8 9bccffeb
	ldr      r2, [pc, #0x44]          ; 020B94BC 44209fe5
	mov      r1, r7                   ; 020B94C0 0710a0e1
	ldrsh    r2, [r2, #0xa2]          ; 020B94C4 f22ad2e1
	sub      r2, r0, r2               ; 020B94C8 022040e0
	ldr      r0, [r6, #0x74]          ; 020B94CC 740096e5
	bl       ObjSetPosition           ; 020B94D0 632effeb
	ldr      r0, [r6, #0x74]          ; 020B94D4 740096e5
	mov      r1, r4                   ; 020B94D8 0410a0e1
	bl       ObjFlagsClear            ; 020B94DC f22effeb
.loc_020B94E0:
	mov      r4, #0                   ; 020B94E0 0040a0e3
	mov      r0, r4                   ; 020B94E4 0400a0e1
	bl       Sub_020B96D0             ; 020B94E8 780000eb
	mov      r0, r4                   ; 020B94EC 0400a0e1
	bl       Sub_020BA194             ; 020B94F0 270300eb
	mov      r0, #0xc                 ; 020B94F4 0c00a0e3
	bl       MusicPlay                ; 020B94F8 b84affeb
	add      sp, sp, #8               ; 020B94FC 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020B9500 f880bde8
	.word    0x0223AC94          ; 020B9504
	.word    0x0223AD94          ; 020B9508


Sub_020B950C::
; General logic (not yet identified)
; arm at 0x020B950C, 0x1C bytes
; calls: Sub_020BA61C, Sub_020B9538, Sub_020B99D0, Sub_020B9AA0, Sub_020BA738
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020B950C 08402de9
	bl       Sub_020BA61C             ; 020B9510 410400eb
	bl       Sub_020B9538             ; 020B9514 070000eb
	bl       Sub_020B99D0             ; 020B9518 2c0100eb
	bl       Sub_020B9AA0             ; 020B951C 5f0100eb
	bl       Sub_020BA738             ; 020B9520 840400eb
	pop      {r3, pc}                 ; 020B9524 0880bde8


Thunk_020B9528::
; Thunk/veneer: forwards control to another routine
; arm at 0x020B9528, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020B9528 04c09fe5
	mvn      r0, #0                   ; 020B952C 0000e0e3
	bx       ip                       ; 020B9530 1cff2fe1
	; func pointer -> MusicStop
	.word    0x0208C0D0          ; 020B9534


Sub_020B9538::
; General logic (not yet identified)
; arm at 0x020B9538, 0x198 bytes
; calls: Sub_020AC6DC, PadGetHeld, PadGetPressed, Thunk_0207A3D0, Sub_020B9DA0, Sub_020BA2DC, Sub_020B96D0, Sub_020BA4F0 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B9538 f84f2de9
	mov      r5, #0                   ; 020B953C 0050a0e3
	mov      r0, r5                   ; 020B9540 0500a0e1
	mov      r7, r5                   ; 020B9544 0570a0e1
	mov      r8, r5                   ; 020B9548 0580a0e1
	bl       Sub_020AC6DC             ; 020B954C 62ccffeb
	ldr      r4, [pc, #0x16c]         ; 020B9550 6c419fe5
	mov      sb, r0                   ; 020B9554 0090a0e1
	ldr      r0, [r4, #0x180]         ; 020B9558 800194e5
	bic      r0, r0, #6               ; 020B955C 0600c0e3
	bic      r0, r0, #0x10            ; 020B9560 1000c0e3
	str      r0, [r4, #0x180]         ; 020B9564 800184e5
	bl       PadGetHeld               ; 020B9568 9003ffeb
	mov      sl, r0                   ; 020B956C 00a0a0e1
	bl       PadGetPressed            ; 020B9570 9203ffeb
	mov      fp, r0                   ; 020B9574 00b0a0e1
	bl       Thunk_0207A3D0           ; 020B9578 9403ffeb
	ldr      r1, [r4, #0x180]         ; 020B957C 801194e5
	mov      r6, r0                   ; 020B9580 0060a0e1
	tst      r1, #0x80                ; 020B9584 800011e3
	bne      .loc_020B968C            ; 020B9588 3f00001a
	tst      sl, #0x20                ; 020B958C 20001ae3
	orrne    r0, r1, #8               ; 020B9590 08008113
	subne    r7, r5, sb               ; 020B9594 09704510
	strne    r0, [r4, #0x180]         ; 020B9598 80018415
	movne    r5, #1                   ; 020B959C 0150a013
	bne      .loc_020B95B8            ; 020B95A0 0400001a
	tst      sl, #0x10                ; 020B95A4 10001ae3
	bicne    r0, r1, #8               ; 020B95A8 0800c113
	addne    r7, r5, sb               ; 020B95AC 09708510
	strne    r0, [r4, #0x180]         ; 020B95B0 80018415
	movne    r5, #1                   ; 020B95B4 0150a013
.loc_020B95B8:
	mov      r4, #1                   ; 020B95B8 0140a0e3
	tst      sl, #0x40                ; 020B95BC 40001ae3
	subne    r8, r8, sb               ; 020B95C0 09804810
	movne    r5, r4                   ; 020B95C4 0450a011
	bne      .loc_020B95D8            ; 020B95C8 0200001a
	tst      sl, #0x80                ; 020B95CC 80001ae3
	addne    r8, r8, sb               ; 020B95D0 09808810
	movne    r5, r4                   ; 020B95D4 0450a011
.loc_020B95D8:
	tst      fp, #1                   ; 020B95D8 01001be3
	ldrne    r0, [pc, #0xe4]          ; 020B95DC e4009f15
	ldrshne  r1, [r0, #0xa4]          ; 020B95E0 f41ad011
	cmnne    r1, #1                   ; 020B95E4 01007113
	beq      .loc_020B9608            ; 020B95E8 0600000a
	ldr      r0, [pc, #0xd8]          ; 020B95EC d8009fe5
	ldrb     r0, [r0, r1]             ; 020B95F0 0100d0e7
	tst      r0, #1                   ; 020B95F4 010010e3
	ldrne    r0, [pc, #0xc4]          ; 020B95F8 c4009f15
	ldrne    r1, [r0, #0x180]         ; 020B95FC 80119015
	orrne    r1, r1, #0xa0            ; 020B9600 a0108113
	strne    r1, [r0, #0x180]         ; 020B9604 80118015
.loc_020B9608:
	bl       Sub_020B9DA0             ; 020B9608 e40100eb
	mov      sb, r0                   ; 020B960C 0090a0e1
	cmp      sb, #1                   ; 020B9610 010059e3
	moveq    r5, #2                   ; 020B9614 0250a003
	cmp      r5, #1                   ; 020B9618 010055e3
	bne      .loc_020B9644            ; 020B961C 0800001a
	ldr      r2, [pc, #0xa0]          ; 020B9620 a0209fe5
	lsl      r0, r7, #0x10            ; 020B9624 0708a0e1
	ldrsh    r3, [r2, #0x88]          ; 020B9628 f838d2e1
	lsl      r1, r8, #0x10            ; 020B962C 0818a0e1
	add      r0, r3, r0, asr #16      ; 020B9630 400883e0
	strh     r0, [r2, #0x88]          ; 020B9634 b808c2e1
	ldrsh    r0, [r2, #0x8a]          ; 020B9638 fa08d2e1
	add      r0, r0, r1, asr #16      ; 020B963C 410880e0
	strh     r0, [r2, #0x8a]          ; 020B9640 ba08c2e1
.loc_020B9644:
	cmp      r5, #0                   ; 020B9644 000055e3
	mov      r7, #0                   ; 020B9648 0070a0e3
	bne      .loc_020B966C            ; 020B964C 0600001a
	tst      r6, #0xf0                ; 020B9650 f00016e3
	beq      .loc_020B966C            ; 020B9654 0400000a
	mov      r0, r7                   ; 020B9658 0700a0e1
	bl       Sub_020BA2DC             ; 020B965C 1e0300eb
	mov      r7, #1                   ; 020B9660 0170a0e3
	mov      r0, r7                   ; 020B9664 0700a0e1
	bl       Sub_020B96D0             ; 020B9668 180000eb
.loc_020B966C:
	cmp      r5, #0                   ; 020B966C 000055e3
	cmpeq    sb, #2                   ; 020B9670 02005903
	cmpeq    r7, #0                   ; 020B9674 00005703
	bne      .loc_020B968C            ; 020B9678 0300001a
	mov      r0, r4                   ; 020B967C 0400a0e1
	bl       Sub_020BA2DC             ; 020B9680 150300eb
	mov      r0, r4                   ; 020B9684 0400a0e1
	bl       Sub_020B96D0             ; 020B9688 100000eb
.loc_020B968C:
	cmp      r5, #0                   ; 020B968C 000055e3
	beq      .loc_020B96AC            ; 020B9690 0500000a
	ldr      r1, [pc, #0x28]          ; 020B9694 28109fe5
	mov      r0, #1                   ; 020B9698 0100a0e3
	ldr      r2, [r1, #0x180]         ; 020B969C 802191e5
	orr      r2, r2, #0x10            ; 020B96A0 102082e3
	str      r2, [r1, #0x180]         ; 020B96A4 802181e5
	bl       Sub_020B96D0             ; 020B96A8 080000eb
.loc_020B96AC:
	bl       Sub_020BA4F0             ; 020B96AC 8f0300eb
	bl       Sub_020BA0B4             ; 020B96B0 7f0200eb
	mov      r0, #1                   ; 020B96B4 0100a0e3
	bl       Sub_020BA194             ; 020B96B8 b50200eb
	bl       Sub_020B9938             ; 020B96BC 9d0000eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B96C0 f88fbde8
	.word    0x0223AC94          ; 020B96C4
	.word    0x0223AD94          ; 020B96C8
	.word    0x0223AE28          ; 020B96CC


Sub_020B96D0::
; General logic (not yet identified)
; arm at 0x020B96D0, 0x268 bytes
; calls: Sub_020AC6F0, Sub_020B9D48, Sub_020AC6DC, BgSetScroll, ObjSetPosition, ObjFlagsClear, ObjFlagsSet
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B96D0 f84f2de9
	sub      sp, sp, #8               ; 020B96D4 08d04de2
	mov      r5, #0                   ; 020B96D8 0050a0e3
	mov      sl, r0                   ; 020B96DC 00a0a0e1
	mov      r0, r5                   ; 020B96E0 0500a0e1
	bl       Sub_020AC6F0             ; 020B96E4 01ccffeb
	mov      r6, r0                   ; 020B96E8 0060a0e1
	mov      r0, #1                   ; 020B96EC 0100a0e3
	bl       Sub_020AC6F0             ; 020B96F0 fecbffeb
	mov      r7, r0                   ; 020B96F4 0070a0e1
	mov      r0, #2                   ; 020B96F8 0200a0e3
	bl       Sub_020AC6F0             ; 020B96FC fbcbffeb
	mov      fp, r0                   ; 020B9700 00b0a0e1
	mov      r0, #3                   ; 020B9704 0300a0e3
	bl       Sub_020AC6F0             ; 020B9708 f8cbffeb
	mov      r8, r0                   ; 020B970C 0080a0e1
	bl       Sub_020B9D48             ; 020B9710 8c0100eb
	strh     r0, [sp]                 ; 020B9714 b000cde1
	lsr      r0, r0, #0x10            ; 020B9718 2008a0e1
	strh     r0, [sp, #2]             ; 020B971C b200cde1
	ldrh     r1, [sp, #2]             ; 020B9720 b210dde1
	ldrh     r2, [sp]                 ; 020B9724 b020dde1
	mov      r0, #8                   ; 020B9728 0800a0e3
	strh     r1, [sp, #6]             ; 020B972C b610cde1
	strh     r2, [sp, #4]             ; 020B9730 b420cde1
	ldrsh    sb, [sp, #6]             ; 020B9734 f690dde1
	bl       Sub_020AC6F0             ; 020B9738 eccbffeb
	mov      r4, r0                   ; 020B973C 0040a0e1
	mov      r0, #9                   ; 020B9740 0900a0e3
	bl       Sub_020AC6F0             ; 020B9744 e9cbffeb
	ldr      r1, [pc, #0x1e0]         ; 020B9748 e0119fe5
	ldrsh    r3, [r1, #0x88]          ; 020B974C f838d1e1
	cmp      r3, r4                   ; 020B9750 040053e1
	strhle   r4, [r1, #0x88]          ; 020B9754 b848c1d1
	ble      .loc_020B976C            ; 020B9758 030000da
	rsb      r2, r4, #0x100           ; 020B975C 012c64e2
	sub      r2, r2, fp               ; 020B9760 0b2042e0
	cmp      r3, r2                   ; 020B9764 020053e1
	strhge   r2, [r1, #0x88]          ; 020B9768 b828c1a1
.loc_020B976C:
	ldr      r2, [pc, #0x1bc]         ; 020B976C bc219fe5
	ldrsh    r1, [sp, #4]             ; 020B9770 f410dde1
	ldrsh    r4, [r2, #0x8a]          ; 020B9774 fa48d2e1
	add      r1, r1, r0               ; 020B9778 001081e0
	cmp      r4, r1                   ; 020B977C 010054e1
	strhle   r1, [r2, #0x8a]          ; 020B9780 ba18c2d1
	ble      .loc_020B9798            ; 020B9784 030000da
	sub      r3, sb, r0               ; 020B9788 003049e0
	sub      r3, r3, r8               ; 020B978C 083043e0
	cmp      r4, r3                   ; 020B9790 030054e1
	strhge   r3, [r2, #0x8a]          ; 020B9794 ba38c2a1
.loc_020B9798:
	ldr      r2, [pc, #0x190]         ; 020B9798 90219fe5
	ldrsh    r3, [r2, #0x88]          ; 020B979C f838d2e1
	strh     r3, [r2, #0x8c]          ; 020B97A0 bc38c2e1
	ldrsh    r4, [r2, #0x8a]          ; 020B97A4 fa48d2e1
	ldrsh    r3, [r2, #0xa2]          ; 020B97A8 f23ad2e1
	sub      r3, r4, r3               ; 020B97AC 033044e0
	strh     r3, [r2, #0x8e]          ; 020B97B0 be38c2e1
	ldrsh    r3, [r2, #0x8e]          ; 020B97B4 fe38d2e1
	cmp      r3, r1                   ; 020B97B8 010053e1
	strhle   r1, [r2, #0x8e]          ; 020B97BC be18c2d1
	movle    r5, #1                   ; 020B97C0 0150a0d3
	ble      .loc_020B97DC            ; 020B97C4 040000da
	rsb      r0, r0, #0xc0            ; 020B97C8 c00060e2
	sub      r0, r0, r8               ; 020B97CC 080040e0
	cmp      r3, r0                   ; 020B97D0 000053e1
	strhge   r0, [r2, #0x8e]          ; 020B97D4 be08c2a1
	movge    r5, #2                   ; 020B97D8 0250a0a3
.loc_020B97DC:
	sub      r0, sb, #0xc0            ; 020B97DC c00049e2
	cmp      sl, #0                   ; 020B97E0 00005ae3
	lsl      r1, r0, #0x10            ; 020B97E4 0018a0e1
	mov      sb, #0                   ; 020B97E8 0090a0e3
	moveq    r5, #3                   ; 020B97EC 0350a003
	mov      r0, sb                   ; 020B97F0 0900a0e1
	mov      r8, #2                   ; 020B97F4 0280a0e3
	ldr      r4, [pc, #0x130]         ; 020B97F8 30419fe5
	asr      sl, r1, #0x10            ; 020B97FC 41a8a0e1
	bl       Sub_020AC6DC             ; 020B9800 b5cbffeb
	cmp      r5, #0                   ; 020B9804 000055e3
	beq      .loc_020B98B0            ; 020B9808 2800000a
	cmp      r5, #1                   ; 020B980C 010055e3
	bne      .loc_020B983C            ; 020B9810 0900001a
	ldrsh    r1, [r4, #0xa2]          ; 020B9814 f21ad4e1
	sub      r0, r1, r0               ; 020B9818 000041e0
	strh     r0, [r4, #0xa2]          ; 020B981C b20ac4e1
	ldrsh    r0, [r4, #0xa2]          ; 020B9820 f20ad4e1
	cmp      r0, #0                   ; 020B9824 000050e3
	ldr      r0, [pc, #0x104]         ; 020B9828 04019fe5
	strhle   sb, [r4, #0xa2]          ; 020B982C b29ac4d1
	ldr      r1, [r0, #0x180]         ; 020B9830 801190e5
	orr      r1, r1, #2               ; 020B9834 021081e3
	b        .loc_020B9868            ; 020B9838 0a0000ea
.loc_020B983C:
	cmp      r5, #2                   ; 020B983C 020055e3
	bne      .loc_020B986C            ; 020B9840 0900001a
	ldrsh    r1, [r4, #0xa2]          ; 020B9844 f21ad4e1
	add      r0, r1, r0               ; 020B9848 000081e0
	strh     r0, [r4, #0xa2]          ; 020B984C b20ac4e1
	ldrsh    r0, [r4, #0xa2]          ; 020B9850 f20ad4e1
	cmp      r0, sl                   ; 020B9854 0a0050e1
	ldr      r0, [pc, #0xd4]          ; 020B9858 d4009fe5
	strhge   sl, [r4, #0xa2]          ; 020B985C b2aac4a1
	ldr      r1, [r0, #0x180]         ; 020B9860 801190e5
	orr      r1, r1, #4               ; 020B9864 041081e3
.loc_020B9868:
	str      r1, [r0, #0x180]         ; 020B9868 801180e5
.loc_020B986C:
	ldrsh    r3, [r4, #0xa2]          ; 020B986C f23ad4e1
	mov      sb, #1                   ; 020B9870 0190a0e3
	mov      r5, #0                   ; 020B9874 0050a0e3
	mov      r0, sb                   ; 020B9878 0900a0e1
	mov      r1, sb                   ; 020B987C 0910a0e1
	mov      r2, r5                   ; 020B9880 0520a0e1
	bl       BgSetScroll              ; 020B9884 b118ffeb
	ldrsh    r3, [r4, #0xa2]          ; 020B9888 f23ad4e1
	mov      r0, sb                   ; 020B988C 0900a0e1
	mov      r1, #2                   ; 020B9890 0210a0e3
	mov      r2, r5                   ; 020B9894 0520a0e1
	bl       BgSetScroll              ; 020B9898 ac18ffeb
	ldrsh    r3, [r4, #0xa2]          ; 020B989C f23ad4e1
	mov      r0, sb                   ; 020B98A0 0900a0e1
	mov      r2, r5                   ; 020B98A4 0520a0e1
	mov      r1, #3                   ; 020B98A8 0310a0e3
	bl       BgSetScroll              ; 020B98AC a718ffeb
.loc_020B98B0:
	ldrsh    r0, [r4, #0x8c]          ; 020B98B0 fc08d4e1
	ldrsh    r2, [r4, #0x8e]          ; 020B98B4 fe28d4e1
	ldr      r5, [pc, #0x74]          ; 020B98B8 74509fe5
	add      r1, r0, r6               ; 020B98BC 061080e0
	ldr      r0, [r5]                 ; 020B98C0 000095e5
	add      r2, r2, r7               ; 020B98C4 072082e0
	bl       ObjSetPosition           ; 020B98C8 652dffeb
	ldr      r0, [r5, #0x6c]          ; 020B98CC 6c0095e5
	mov      r1, r8                   ; 020B98D0 0810a0e1
	bl       ObjFlagsClear            ; 020B98D4 f42dffeb
	ldr      r0, [r5, #0x70]          ; 020B98D8 700095e5
	mov      r1, r8                   ; 020B98DC 0810a0e1
	bl       ObjFlagsClear            ; 020B98E0 f12dffeb
	ldrsh    r0, [r4, #0xa2]          ; 020B98E4 f20ad4e1
	cmp      r0, #0                   ; 020B98E8 000050e3
	bne      .loc_020B98FC            ; 020B98EC 0200001a
	ldr      r0, [r5, #0x6c]          ; 020B98F0 6c0095e5
	mov      r1, r8                   ; 020B98F4 0810a0e1
	bl       ObjFlagsSet              ; 020B98F8 e12dffeb
.loc_020B98FC:
	ldrsh    r0, [r4, #0xa2]          ; 020B98FC f20ad4e1
	cmp      r0, sl                   ; 020B9900 0a0050e1
	bne      .loc_020B9918            ; 020B9904 0300001a
	ldr      r0, [pc, #0x24]          ; 020B9908 24009fe5
	mov      r1, #2                   ; 020B990C 0210a0e3
	ldr      r0, [r0, #0x70]          ; 020B9910 700090e5
	bl       ObjFlagsSet              ; 020B9914 da2dffeb
.loc_020B9918:
	ldrsh    r0, [r4, #0x88]          ; 020B9918 f808d4e1
	strh     r0, [r4, #0x90]          ; 020B991C b009c4e1
	ldrsh    r0, [r4, #0x8a]          ; 020B9920 fa08d4e1
	strh     r0, [r4, #0x92]          ; 020B9924 b209c4e1
	add      sp, sp, #8               ; 020B9928 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B992C f88fbde8
	.word    0x0223AD94          ; 020B9930
	.word    0x0223AC94          ; 020B9934


Sub_020B9938::
; General logic (not yet identified)
; arm at 0x020B9938, 0x98 bytes
; calls: ObjGetAnim, ObjSetAnim
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B9938 70402de9
	ldr      r4, [pc, #0x88]          ; 020B993C 88409fe5
	ldr      r0, [r4, #0x6c]          ; 020B9940 6c0094e5
	bl       ObjGetAnim               ; 020B9944 7f2dffeb
	mov      r5, r0                   ; 020B9948 0050a0e1
	ldr      r0, [r4, #0x70]          ; 020B994C 700094e5
	bl       ObjGetAnim               ; 020B9950 7c2dffeb
	ldr      r1, [r4, #0x180]         ; 020B9954 801194e5
	mov      r6, r0                   ; 020B9958 0060a0e1
	tst      r1, #2                   ; 020B995C 020011e3
	beq      .loc_020B9978            ; 020B9960 0400000a
	cmp      r5, #0                   ; 020B9964 000055e3
	bne      .loc_020B998C            ; 020B9968 0700001a
	ldr      r0, [r4, #0x6c]          ; 020B996C 6c0094e5
	mov      r1, #1                   ; 020B9970 0110a0e3
	b        .loc_020B9988            ; 020B9974 030000ea
.loc_020B9978:
	cmp      r5, #1                   ; 020B9978 010055e3
	bne      .loc_020B998C            ; 020B997C 0200001a
	ldr      r0, [r4, #0x6c]          ; 020B9980 6c0094e5
	mov      r1, #0                   ; 020B9984 0010a0e3
.loc_020B9988:
	bl       ObjSetAnim               ; 020B9988 5c2dffeb
.loc_020B998C:
	ldr      r0, [pc, #0x38]          ; 020B998C 38009fe5
	ldr      r1, [r0, #0x180]         ; 020B9990 801190e5
	tst      r1, #4                   ; 020B9994 040011e3
	beq      .loc_020B99B4            ; 020B9998 0500000a
	cmp      r6, #2                   ; 020B999C 020056e3
	popne    {r4, r5, r6, pc}         ; 020B99A0 7080bd18
	ldr      r0, [r0, #0x70]          ; 020B99A4 700090e5
	mov      r1, #3                   ; 020B99A8 0310a0e3
	bl       ObjSetAnim               ; 020B99AC 532dffeb
	pop      {r4, r5, r6, pc}         ; 020B99B0 7080bde8
.loc_020B99B4:
	cmp      r6, #3                   ; 020B99B4 030056e3
	popne    {r4, r5, r6, pc}         ; 020B99B8 7080bd18
	ldr      r0, [r0, #0x70]          ; 020B99BC 700090e5
	mov      r1, #2                   ; 020B99C0 0210a0e3
	bl       ObjSetAnim               ; 020B99C4 4d2dffeb
	pop      {r4, r5, r6, pc}         ; 020B99C8 7080bde8
	.word    0x0223AC94          ; 020B99CC


Sub_020B99D0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020B99D0, 0xD0 bytes
; calls: Thunk_020AC6CC, ObjSetPosition, Sub_020AC72C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020B99D0 f0412de9
	ldr      r0, [pc, #0xbc]          ; 020B99D4 bc009fe5
	mov      r6, #1                   ; 020B99D8 0160a0e3
	ldr      r0, [r0, #0x1b4]         ; 020B99DC b40190e5
	mov      r5, #0xc                 ; 020B99E0 0c50a0e3
	cmp      r0, #1                   ; 020B99E4 010050e3
	addeq    r0, r6, #0xc             ; 020B99E8 0c008602
	lsleq    r0, r0, #0x10            ; 020B99EC 0008a001
	moveq    r5, #0xe                 ; 020B99F0 0e50a003
	asreq    r6, r0, #0x10            ; 020B99F4 4068a001
	cmp      r5, #0                   ; 020B99F8 000055e3
	mov      r4, #0                   ; 020B99FC 0040a0e3
	ble      .loc_020B9A3C            ; 020B9A00 0d0000da
	ldr      r0, [pc, #0x8c]          ; 020B9A04 8c009fe5
	ldr      r7, [pc, #0x8c]          ; 020B9A08 8c709fe5
	add      r8, r0, r6, lsl #2       ; 020B9A0C 068180e0
.loc_020B9A10:
	add      r0, r6, r4               ; 020B9A10 040086e0
	bl       Thunk_020AC6CC           ; 020B9A14 2ccbffeb
	ldrsh    r3, [r0, #8]             ; 020B9A18 f830d0e1
	ldrsh    r2, [r7, #0xa2]          ; 020B9A1C f22ad7e1
	ldrsh    r1, [r0, #6]             ; 020B9A20 f610d0e1
	ldr      r0, [r8, r4, lsl #2]     ; 020B9A24 040198e7
	sub      r2, r3, r2               ; 020B9A28 022043e0
	bl       ObjSetPosition           ; 020B9A2C 0c2dffeb
	add      r4, r4, #1               ; 020B9A30 014084e2
	cmp      r4, r5                   ; 020B9A34 050054e1
	blt      .loc_020B9A10            ; 020B9A38 f4ffffba
.loc_020B9A3C:
	ldr      r5, [pc, #0x54]          ; 020B9A3C 54509fe5
	ldr      r1, [r5, #0x1bc]         ; 020B9A40 bc1195e5
	cmn      r1, #1                   ; 020B9A44 010071e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020B9A48 f081bd08
	ldr      r0, [r5, #0x180]         ; 020B9A4C 800195e5
	tst      r0, #0x10000             ; 020B9A50 010810e3
	popne    {r4, r5, r6, r7, r8, pc} ; 020B9A54 f081bd18
	mov      r4, #6                   ; 020B9A58 0640a0e3
	mul      r0, r1, r4               ; 020B9A5C 910400e0
	add      r0, r0, #2               ; 020B9A60 020080e2
	bl       Sub_020AC72C             ; 020B9A64 30cbffeb
	ldr      r1, [r5, #0x1bc]         ; 020B9A68 bc1195e5
	mov      r6, r0                   ; 020B9A6C 0060a0e1
	mul      r0, r1, r4               ; 020B9A70 910400e0
	add      r0, r0, #3               ; 020B9A74 030080e2
	bl       Sub_020AC72C             ; 020B9A78 2bcbffeb
	ldr      r2, [pc, #0x18]          ; 020B9A7C 18209fe5
	mov      r1, r6                   ; 020B9A80 0610a0e1
	ldrsh    r2, [r2, #0xa2]          ; 020B9A84 f22ad2e1
	sub      r2, r0, r2               ; 020B9A88 022040e0
	ldr      r0, [r5, #0x74]          ; 020B9A8C 740095e5
	bl       ObjSetPosition           ; 020B9A90 f32cffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 020B9A94 f081bde8
	.word    0x0223AC94          ; 020B9A98
	.word    0x0223AD94          ; 020B9A9C


Sub_020B9AA0::
; Contains a loop
; arm at 0x020B9AA0, 0x1B4 bytes
; calls: Sub_020AC6F0, ObjGetPosition, SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B9AA0 f04f2de9
	sub      sp, sp, #0xc             ; 020B9AA4 0cd04de2
	ldr      r0, [pc, #0x198]         ; 020B9AA8 98019fe5
	mov      r4, #0                   ; 020B9AAC 0040a0e3
	ldr      r0, [r0, #0x1b4]         ; 020B9AB0 b40190e5
	mov      r5, #0                   ; 020B9AB4 0050a0e3
	cmp      r0, #1                   ; 020B9AB8 010050e3
	addeq    r0, r4, #0xc             ; 020B9ABC 0c008402
	lsleq    r0, r0, #0x10            ; 020B9AC0 0008a001
	mov      r6, #0xc                 ; 020B9AC4 0c60a0e3
	asreq    r4, r0, #0x10            ; 020B9AC8 4048a001
	mov      r0, r5                   ; 020B9ACC 0500a0e1
	moveq    r6, #0xe                 ; 020B9AD0 0e60a003
	bl       Sub_020AC6F0             ; 020B9AD4 05cbffeb
	mov      r7, r0                   ; 020B9AD8 0070a0e1
	mov      r0, #1                   ; 020B9ADC 0100a0e3
	bl       Sub_020AC6F0             ; 020B9AE0 02cbffeb
	mov      r8, r0                   ; 020B9AE4 0080a0e1
	mov      r0, #2                   ; 020B9AE8 0200a0e3
	bl       Sub_020AC6F0             ; 020B9AEC ffcaffeb
	mov      r0, #3                   ; 020B9AF0 0300a0e3
	bl       Sub_020AC6F0             ; 020B9AF4 fdcaffeb
	ldr      r1, [pc, #0x14c]         ; 020B9AF8 4c119fe5
	mov      r0, #4                   ; 020B9AFC 0400a0e3
	ldrsh    r2, [r1, #0x8c]          ; 020B9B00 fc28d1e1
	ldrsh    r1, [r1, #0x8e]          ; 020B9B04 fe18d1e1
	add      r7, r2, r7               ; 020B9B08 077082e0
	add      r8, r1, r8               ; 020B9B0C 088081e0
	bl       Sub_020AC6F0             ; 020B9B10 f6caffeb
	str      r0, [sp]                 ; 020B9B14 00008de5
	mov      r0, #5                   ; 020B9B18 0500a0e3
	bl       Sub_020AC6F0             ; 020B9B1C f3caffeb
	mov      sb, r0                   ; 020B9B20 0090a0e1
	mov      r0, #6                   ; 020B9B24 0600a0e3
	bl       Sub_020AC6F0             ; 020B9B28 f0caffeb
	mov      fp, r0                   ; 020B9B2C 00b0a0e1
	mov      r0, #7                   ; 020B9B30 0700a0e3
	bl       Sub_020AC6F0             ; 020B9B34 edcaffeb
	mov      sl, r0                   ; 020B9B38 00a0a0e1
	cmp      r6, #0                   ; 020B9B3C 000056e3
	ble      .loc_020B9C00            ; 020B9B40 2e0000da
	ldr      r0, [pc, #0xfc]          ; 020B9B44 fc009fe5
	add      r4, r0, r4, lsl #2       ; 020B9B48 044180e0
.loc_020B9B4C:
	add      r0, r4, r5, lsl #2       ; 020B9B4C 050184e0
	ldr      r0, [r0, #4]             ; 020B9B50 040090e5
	add      r1, sp, #4               ; 020B9B54 04108de2
	add      r2, sp, #8               ; 020B9B58 08208de2
	bl       ObjGetPosition           ; 020B9B5C cc2cffeb
	ldr      r1, [sp, #4]             ; 020B9B60 04109de5
	ldr      r0, [sp]                 ; 020B9B64 00009de5
	sub      r0, r1, r0               ; 020B9B68 000041e0
	cmp      r7, r0                   ; 020B9B6C 000057e1
	blt      .loc_020B9BEC            ; 020B9B70 1d0000ba
	add      r0, fp, r0               ; 020B9B74 00008be0
	cmp      r7, r0                   ; 020B9B78 000057e1
	bgt      .loc_020B9BEC            ; 020B9B7C 1a0000ca
	ldr      r0, [sp, #8]             ; 020B9B80 08009de5
	sub      r0, r0, sb               ; 020B9B84 090040e0
	cmp      r8, r0                   ; 020B9B88 000058e1
	blt      .loc_020B9BEC            ; 020B9B8C 160000ba
	add      r0, sl, r0               ; 020B9B90 00008ae0
	cmp      r8, r0                   ; 020B9B94 000058e1
	bgt      .loc_020B9BEC            ; 020B9B98 130000ca
	ldr      r0, [pc, #0xa8]          ; 020B9B9C a8009fe5
	ldrsh    r2, [r0, #0xa4]          ; 020B9BA0 f42ad0e1
	ldrsh    r1, [r0, #0xa6]          ; 020B9BA4 f61ad0e1
	cmp      r1, r2                   ; 020B9BA8 020051e1
	cmpne    r2, r5                   ; 020B9BAC 05005211
	beq      .loc_020B9C00            ; 020B9BB0 1200000a
	ldr      r1, [pc, #0x94]          ; 020B9BB4 94109fe5
	ldrb     r1, [r1, r5]             ; 020B9BB8 0510d1e7
	tst      r1, #1                   ; 020B9BBC 010011e3
	beq      .loc_020B9C00            ; 020B9BC0 0e00000a
	strh     r2, [r0, #0xa6]          ; 020B9BC4 b62ac0e1
	ldr      r1, [pc, #0x78]          ; 020B9BC8 78109fe5
	strh     r5, [r0, #0xa4]          ; 020B9BCC b45ac0e1
	ldr      r2, [r1, #0x180]         ; 020B9BD0 802191e5
	mov      r0, #0                   ; 020B9BD4 0000a0e3
	orr      r2, r2, #1               ; 020B9BD8 012082e3
	orr      r2, r2, #0x100           ; 020B9BDC 012c82e3
	str      r2, [r1, #0x180]         ; 020B9BE0 802181e5
	bl       SoundEffectPlay          ; 020B9BE4 7a49ffeb
	b        .loc_020B9C00            ; 020B9BE8 040000ea
.loc_020B9BEC:
	add      r0, r5, #1               ; 020B9BEC 010085e2
	lsl      r0, r0, #0x10            ; 020B9BF0 0008a0e1
	cmp      r6, r0, asr #16          ; 020B9BF4 400856e1
	asr      r5, r0, #0x10            ; 020B9BF8 4058a0e1
	bgt      .loc_020B9B4C            ; 020B9BFC d2ffffca
.loc_020B9C00:
	cmp      r5, r6                   ; 020B9C00 060055e1
	addne    sp, sp, #0xc             ; 020B9C04 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B9C08 f08fbd18
	ldr      r1, [pc, #0x38]          ; 020B9C0C 38109fe5
	mvn      r2, #0                   ; 020B9C10 0020e0e3
	ldrsh    r0, [r1, #0xa4]          ; 020B9C14 f40ad1e1
	cmp      r0, r2                   ; 020B9C18 020050e1
	addeq    sp, sp, #0xc             ; 020B9C1C 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B9C20 f08fbd08
	strh     r0, [r1, #0xa6]          ; 020B9C24 b60ac1e1
	ldr      r0, [pc, #0x18]          ; 020B9C28 18009fe5
	strh     r2, [r1, #0xa4]          ; 020B9C2C b42ac1e1
	ldr      r1, [r0, #0x180]         ; 020B9C30 801190e5
	orr      r1, r1, #1               ; 020B9C34 011081e3
	bic      r1, r1, #0x100           ; 020B9C38 011cc1e3
	str      r1, [r0, #0x180]         ; 020B9C3C 801180e5
	add      sp, sp, #0xc             ; 020B9C40 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B9C44 f08fbde8
	.word    0x0223AC94          ; 020B9C48
	.word    0x0223AD94          ; 020B9C4C
	.word    0x0223AE28          ; 020B9C50


Sub_020B9C54::
; Contains a loop
; arm at 0x020B9C54, 0xF4 bytes
; calls: Sub_020AC6F0, ObjGetPosition
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B9C54 f04f2de9
	sub      sp, sp, #0xc             ; 020B9C58 0cd04de2
	ldr      r2, [pc, #0xe0]          ; 020B9C5C e0209fe5
	mov      sl, r0                   ; 020B9C60 00a0a0e1
	ldr      r0, [r2, #0x1b4]         ; 020B9C64 b40192e5
	mov      r4, #0                   ; 020B9C68 0040a0e3
	cmp      r0, #1                   ; 020B9C6C 010050e3
	addeq    r0, r4, #0xc             ; 020B9C70 0c008402
	lsleq    r0, r0, #0x10            ; 020B9C74 0008a001
	mov      r6, #0xc                 ; 020B9C78 0c60a0e3
	asreq    r4, r0, #0x10            ; 020B9C7C 4048a001
	mov      r0, #4                   ; 020B9C80 0400a0e3
	mov      sb, r1                   ; 020B9C84 0190a0e1
	moveq    r6, #0xe                 ; 020B9C88 0e60a003
	bl       Sub_020AC6F0             ; 020B9C8C 97caffeb
	str      r0, [sp]                 ; 020B9C90 00008de5
	mov      r0, #5                   ; 020B9C94 0500a0e3
	bl       Sub_020AC6F0             ; 020B9C98 94caffeb
	mov      r7, r0                   ; 020B9C9C 0070a0e1
	mov      r0, #6                   ; 020B9CA0 0600a0e3
	bl       Sub_020AC6F0             ; 020B9CA4 91caffeb
	mov      fp, r0                   ; 020B9CA8 00b0a0e1
	mov      r0, #7                   ; 020B9CAC 0700a0e3
	bl       Sub_020AC6F0             ; 020B9CB0 8ecaffeb
	mov      r8, r0                   ; 020B9CB4 0080a0e1
	cmp      r6, #0                   ; 020B9CB8 000056e3
	mov      r5, #0                   ; 020B9CBC 0050a0e3
	ble      .loc_020B9D38            ; 020B9CC0 1c0000da
	ldr      r0, [pc, #0x78]          ; 020B9CC4 78009fe5
	add      r4, r0, r4, lsl #2       ; 020B9CC8 044180e0
.loc_020B9CCC:
	add      r0, r4, r5, lsl #2       ; 020B9CCC 050184e0
	ldr      r0, [r0, #4]             ; 020B9CD0 040090e5
	add      r1, sp, #4               ; 020B9CD4 04108de2
	add      r2, sp, #8               ; 020B9CD8 08208de2
	bl       ObjGetPosition           ; 020B9CDC 6c2cffeb
	ldr      r1, [sp, #4]             ; 020B9CE0 04109de5
	ldr      r0, [sp]                 ; 020B9CE4 00009de5
	sub      r0, r1, r0               ; 020B9CE8 000041e0
	cmp      sl, r0                   ; 020B9CEC 00005ae1
	blt      .loc_020B9D24            ; 020B9CF0 0b0000ba
	add      r0, fp, r0               ; 020B9CF4 00008be0
	cmp      sl, r0                   ; 020B9CF8 00005ae1
	bgt      .loc_020B9D24            ; 020B9CFC 080000ca
	ldr      r0, [sp, #8]             ; 020B9D00 08009de5
	sub      r0, r0, r7               ; 020B9D04 070040e0
	cmp      sb, r0                   ; 020B9D08 000059e1
	blt      .loc_020B9D24            ; 020B9D0C 040000ba
	add      r0, r8, r0               ; 020B9D10 000088e0
	cmp      sb, r0                   ; 020B9D14 000059e1
	addle    sp, sp, #0xc             ; 020B9D18 0cd08dd2
	movle    r0, r5                   ; 020B9D1C 0500a0d1
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B9D20 f08fbdd8
.loc_020B9D24:
	add      r0, r5, #1               ; 020B9D24 010085e2
	lsl      r0, r0, #0x10            ; 020B9D28 0008a0e1
	cmp      r6, r0, asr #16          ; 020B9D2C 400856e1
	asr      r5, r0, #0x10            ; 020B9D30 4058a0e1
	bgt      .loc_020B9CCC            ; 020B9D34 e4ffffca
.loc_020B9D38:
	mvn      r0, #0                   ; 020B9D38 0000e0e3
	add      sp, sp, #0xc             ; 020B9D3C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B9D40 f08fbde8
	.word    0x0223AC94          ; 020B9D44


Sub_020B9D48::
; General logic (not yet identified)
; arm at 0x020B9D48, 0x58 bytes
; calls: Sub_020AC704
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020B9D48 18402de9
	sub      sp, sp, #4               ; 020B9D4C 04d04de2
	ldr      r4, [pc, #0x44]          ; 020B9D50 44409fe5
	ldr      r0, [r4, #0x1b4]         ; 020B9D54 b40194e5
	ldr      r1, [r4, #0x1b8]         ; 020B9D58 b81194e5
	lsl      r0, r0, #1               ; 020B9D5C 8000a0e1
	add      r0, r0, r1, lsl #2       ; 020B9D60 010180e0
	bl       Sub_020AC704             ; 020B9D64 66caffeb
	ldr      r1, [r4, #0x1b4]         ; 020B9D68 b41194e5
	ldr      r2, [r4, #0x1b8]         ; 020B9D6C b82194e5
	lsl      r1, r1, #1               ; 020B9D70 8110a0e1
	add      r1, r1, r2, lsl #2       ; 020B9D74 021181e0
	strh     r0, [sp]                 ; 020B9D78 b000cde1
	add      r0, r1, #1               ; 020B9D7C 010081e2
	bl       Sub_020AC704             ; 020B9D80 5fcaffeb
	strh     r0, [sp, #2]             ; 020B9D84 b200cde1
	ldrh     r1, [sp, #2]             ; 020B9D88 b210dde1
	ldrh     r0, [sp]                 ; 020B9D8C b000dde1
	orr      r0, r0, r1, lsl #16      ; 020B9D90 010880e1
	add      sp, sp, #4               ; 020B9D94 04d08de2
	pop      {r3, r4, pc}             ; 020B9D98 1880bde8
	.word    0x0223AC94          ; 020B9D9C


Sub_020B9DA0::
; General logic (not yet identified)
; arm at 0x020B9DA0, 0x1C4 bytes
; calls: Sub_020B9F64, Sub_020AC6DC, TouchGetFlag, TouchGetX, TouchGetY, Thunk_0207B380, Sub_020AC6F0, Thunk_0207B3A0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020B9DA0 f84f2de9
	mov      r5, #0                   ; 020B9DA4 0050a0e3
	bl       Sub_020B9F64             ; 020B9DA8 6d0000eb
	ldr      r1, [pc, #0x1a4]         ; 020B9DAC a4119fe5
	mov      r0, #4                   ; 020B9DB0 0400a0e3
	ldrsh    sb, [r1, #0x88]          ; 020B9DB4 f898d1e1
	bl       Sub_020AC6DC             ; 020B9DB8 47caffeb
	mov      sl, r0                   ; 020B9DBC 00a0a0e1
	mov      r0, #5                   ; 020B9DC0 0500a0e3
	bl       Sub_020AC6DC             ; 020B9DC4 44caffeb
	mov      r6, r0                   ; 020B9DC8 0060a0e1
	mov      r7, r5                   ; 020B9DCC 0570a0e1
	mov      r8, r5                   ; 020B9DD0 0580a0e1
	bl       TouchGetFlag             ; 020B9DD4 6105ffeb
	cmp      r0, #0                   ; 020B9DD8 000050e3
	beq      .loc_020B9DF4            ; 020B9DDC 0400000a
	bl       TouchGetX                ; 020B9DE0 7205ffeb
	mov      r7, r0                   ; 020B9DE4 0070a0e1
	bl       TouchGetY                ; 020B9DE8 7405ffeb
	mov      r8, r0                   ; 020B9DEC 0080a0e1
	mov      r5, #1                   ; 020B9DF0 0150a0e3
.loc_020B9DF4:
	cmp      r5, #0                   ; 020B9DF4 000055e3
	bne      .loc_020B9E08            ; 020B9DF8 0200001a
	bl       Thunk_0207B380           ; 020B9DFC 5f05ffeb
	cmp      r0, #0                   ; 020B9E00 000050e3
	movne    r5, #2                   ; 020B9E04 0250a013
.loc_020B9E08:
	mov      r0, #2                   ; 020B9E08 0200a0e3
	bl       Sub_020AC6F0             ; 020B9E0C 37caffeb
	mov      r4, r0                   ; 020B9E10 0040a0e1
	mov      r0, #3                   ; 020B9E14 0300a0e3
	bl       Sub_020AC6F0             ; 020B9E18 34caffeb
	mov      fp, r0                   ; 020B9E1C 00b0a0e1
	bl       Thunk_0207B3A0           ; 020B9E20 5e05ffeb
	cmp      r5, #1                   ; 020B9E24 010055e3
	bne      .loc_020B9EFC            ; 020B9E28 3300001a
	cmp      r0, #0                   ; 020B9E2C 000050e3
	ldr      r0, [pc, #0x120]         ; 020B9E30 20019fe5
	bne      .loc_020B9EFC            ; 020B9E34 3000001a
	ldr      r1, [pc, #0x11c]         ; 020B9E38 1c119fe5
	ldr      r1, [r1, #0x180]         ; 020B9E3C 801191e5
	tst      r1, #0x1000              ; 020B9E40 010a11e3
	bne      .loc_020B9EFC            ; 020B9E44 2c00001a
	add      r1, r4, r4, lsr #31      ; 020B9E48 a41f84e0
	sub      r1, r7, r1, asr #1       ; 020B9E4C c11047e0
	add      r2, fp, fp, lsl #1       ; 020B9E50 8b208be0
	strh     r1, [r0, #0x88]          ; 020B9E54 b818c0e1
	asr      r1, r2, #1               ; 020B9E58 c210a0e1
	add      r1, r2, r1, lsr #30      ; 020B9E5C 211f82e0
	ldrsh    r2, [r0, #0xa2]          ; 020B9E60 f22ad0e1
	sub      r1, r8, r1, asr #2       ; 020B9E64 411148e0
	add      r1, r2, r1               ; 020B9E68 011082e0
	strh     r1, [r0, #0x8a]          ; 020B9E6C ba18c0e1
	ldrsh    r1, [r0, #0x90]          ; 020B9E70 f019d0e1
	ldrsh    r2, [r0, #0x88]          ; 020B9E74 f828d0e1
	ldrsh    r4, [r0, #0x8a]          ; 020B9E78 fa48d0e1
	ldrsh    r3, [r0, #0x92]          ; 020B9E7C f239d0e1
	sub      r2, r2, r1               ; 020B9E80 012042e0
	lsl      r2, r2, #0x10            ; 020B9E84 0228a0e1
	sub      r3, r4, r3               ; 020B9E88 033044e0
	asrs     r4, r2, #0x10            ; 020B9E8C 4248b0e1
	lsl      r3, r3, #0x10            ; 020B9E90 0338a0e1
	rsbmi    r2, r4, #0               ; 020B9E94 00206442
	asr      r7, r3, #0x10            ; 020B9E98 4378a0e1
	lslmi    r2, r2, #0x10            ; 020B9E9C 0228a041
	asrmi    r4, r2, #0x10            ; 020B9EA0 4248a041
	cmp      r7, #0                   ; 020B9EA4 000057e3
	rsblt    r2, r7, #0               ; 020B9EA8 002067b2
	lsllt    r2, r2, #0x10            ; 020B9EAC 0228a0b1
	asrlt    r7, r2, #0x10            ; 020B9EB0 4278a0b1
	cmp      r4, r6                   ; 020B9EB4 060054e1
	strhlt   r1, [r0, #0x88]          ; 020B9EB8 b818c0b1
	cmp      r7, r6                   ; 020B9EBC 060057e1
	ldrshlt  r1, [r0, #0x92]          ; 020B9EC0 f219d0b1
	ldr      r3, [pc, #0x90]          ; 020B9EC4 90309fe5
	strhlt   r1, [r0, #0x8a]          ; 020B9EC8 ba18c0b1
	ldrsh    r1, [r0, #0x88]          ; 020B9ECC f818d0e1
	sub      r1, r1, sb               ; 020B9ED0 091041e0
	cmp      r1, sl                   ; 020B9ED4 0a0051e1
	ldrge    r1, [r3, #0x180]         ; 020B9ED8 801193a5
	bicge    r1, r1, #8               ; 020B9EDC 0810c1a3
	strge    r1, [r3, #0x180]         ; 020B9EE0 801183a5
	ldrsh    r0, [r0, #0x88]          ; 020B9EE4 f808d0e1
	sub      r0, sb, r0               ; 020B9EE8 000049e0
	cmp      r0, sl                   ; 020B9EEC 0a0050e1
	ldrge    r0, [r3, #0x180]         ; 020B9EF0 800193a5
	orrge    r0, r0, #8               ; 020B9EF4 080080a3
	strge    r0, [r3, #0x180]         ; 020B9EF8 800183a5
.loc_020B9EFC:
	ldr      r4, [pc, #0x58]          ; 020B9EFC 58409fe5
	bl       Thunk_0207B3A0           ; 020B9F00 2605ffeb
	cmp      r0, #0                   ; 020B9F04 000050e3
	beq      .loc_020B9F50            ; 020B9F08 1000000a
	ldr      r0, [pc, #0x44]          ; 020B9F0C 44009fe5
	ldrsh    r2, [r0, #0xa4]          ; 020B9F10 f42ad0e1
	cmn      r2, #1                   ; 020B9F14 010072e3
	beq      .loc_020B9F44            ; 020B9F18 0900000a
	ldr      r1, [r4, #0x180]         ; 020B9F1C 801194e5
	tst      r1, #0x2000              ; 020B9F20 020a11e3
	beq      .loc_020B9F44            ; 020B9F24 0600000a
	tst      r1, #0x4000              ; 020B9F28 010911e3
	bne      .loc_020B9F44            ; 020B9F2C 0400001a
	ldr      r0, [pc, #0x28]          ; 020B9F30 28009fe5
	ldrb     r0, [r0, r2]             ; 020B9F34 0200d0e7
	tst      r0, #1                   ; 020B9F38 010010e3
	orrne    r0, r1, #0xa0            ; 020B9F3C a0008113
	strne    r0, [r4, #0x180]         ; 020B9F40 80018415
.loc_020B9F44:
	ldr      r0, [r4, #0x180]         ; 020B9F44 800194e5
	bic      r0, r0, #0x2000          ; 020B9F48 020ac0e3
	str      r0, [r4, #0x180]         ; 020B9F4C 800184e5
.loc_020B9F50:
	mov      r0, r5                   ; 020B9F50 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020B9F54 f88fbde8
	.word    0x0223AD94          ; 020B9F58
	.word    0x0223AC94          ; 020B9F5C
	.word    0x0223AE28          ; 020B9F60


Sub_020B9F64::
; General logic (not yet identified)
; arm at 0x020B9F64, 0xB8 bytes
; calls: Thunk_0207B370, TouchGetX, TouchGetY, Sub_020B9C54, Sub_020AC6DC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020B9F64 70402de9
	bl       Thunk_0207B370           ; 020B9F68 0005ffeb
	cmp      r0, #0                   ; 020B9F6C 000050e3
	beq      .loc_020B9FDC            ; 020B9F70 1900000a
	bl       TouchGetX                ; 020B9F74 0d05ffeb
	mov      r4, r0                   ; 020B9F78 0040a0e1
	bl       TouchGetY                ; 020B9F7C 0f05ffeb
	ldr      r5, [pc, #0x8c]          ; 020B9F80 8c509fe5
	lsl      r1, r4, #0x10            ; 020B9F84 0418a0e1
	lsl      r2, r0, #0x10            ; 020B9F88 0028a0e1
	asr      r0, r1, #0x10            ; 020B9F8C 4108a0e1
	asr      r1, r2, #0x10            ; 020B9F90 4218a0e1
	ldrsh    r6, [r5, #0xa4]          ; 020B9F94 f46ad5e1
	bl       Sub_020B9C54             ; 020B9F98 2dffffeb
	ldr      r4, [pc, #0x74]          ; 020B9F9C 74409fe5
	cmp      r6, r0                   ; 020B9FA0 000056e1
	ldr      r0, [r4, #0x180]         ; 020B9FA4 800194e5
	bic      r0, r0, #0x3000          ; 020B9FA8 030ac0e3
	str      r0, [r4, #0x180]         ; 020B9FAC 800184e5
	bne      .loc_020B9FDC            ; 020B9FB0 0900001a
	cmn      r6, #1                   ; 020B9FB4 010076e3
	beq      .loc_020B9FDC            ; 020B9FB8 0700000a
	orr      r0, r0, #0x2000          ; 020B9FBC 020a80e3
	str      r0, [r4, #0x180]         ; 020B9FC0 800184e5
	mov      r0, #6                   ; 020B9FC4 0600a0e3
	bl       Sub_020AC6DC             ; 020B9FC8 c3c9ffeb
	strh     r0, [r5, #0xae]          ; 020B9FCC be0ac5e1
	ldr      r0, [r4, #0x180]         ; 020B9FD0 800194e5
	orr      r0, r0, #0x1000          ; 020B9FD4 010a80e3
	str      r0, [r4, #0x180]         ; 020B9FD8 800184e5
.loc_020B9FDC:
	ldr      r1, [pc, #0x30]          ; 020B9FDC 30109fe5
	ldrsh    r0, [r1, #0xae]          ; 020B9FE0 fe0ad1e1
	sub      r0, r0, #1               ; 020B9FE4 010040e2
	strh     r0, [r1, #0xae]          ; 020B9FE8 be0ac1e1
	ldrsh    r0, [r1, #0xae]          ; 020B9FEC fe0ad1e1
	cmp      r0, #0                   ; 020B9FF0 000050e3
	popge    {r4, r5, r6, pc}         ; 020B9FF4 7080bda8
	mov      r2, #0                   ; 020B9FF8 0020a0e3
	ldr      r0, [pc, #0x14]          ; 020B9FFC 14009fe5
	strh     r2, [r1, #0xae]          ; 020BA000 be2ac1e1
	ldr      r1, [r0, #0x180]         ; 020BA004 801190e5
	bic      r1, r1, #0x1000          ; 020BA008 011ac1e3
	str      r1, [r0, #0x180]         ; 020BA00C 801180e5
	pop      {r4, r5, r6, pc}         ; 020BA010 7080bde8
	.word    0x0223AD94          ; 020BA014
	.word    0x0223AC94          ; 020BA018


Sub_020BA01C::
; Uses multiply instructions
; arm at 0x020BA01C, 0x98 bytes
; calls: Sub_020AC6F0, ObjGetPosition, Sub_020AC718
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020BA01C f0412de9
	sub      sp, sp, #8               ; 020BA020 08d04de2
	ldr      r3, [pc, #0x84]          ; 020BA024 84309fe5
	mov      r8, r0                   ; 020BA028 0080a0e1
	ldr      r0, [r3, #0x1b4]         ; 020BA02C b40193e5
	mov      r4, #1                   ; 020BA030 0140a0e3
	cmp      r0, #1                   ; 020BA034 010050e3
	addeq    r0, r4, #0xc             ; 020BA038 0c008402
	lsleq    r0, r0, #0x10            ; 020BA03C 0008a001
	asreq    r4, r0, #0x10            ; 020BA040 4048a001
	mov      r0, #0                   ; 020BA044 0000a0e3
	mov      r7, r1                   ; 020BA048 0170a0e1
	mov      r6, r2                   ; 020BA04C 0260a0e1
	bl       Sub_020AC6F0             ; 020BA050 a6c9ffeb
	mov      r5, r0                   ; 020BA054 0050a0e1
	mov      r0, #1                   ; 020BA058 0100a0e3
	bl       Sub_020AC6F0             ; 020BA05C a3c9ffeb
	add      r2, r4, r8               ; 020BA060 082084e0
	ldr      r1, [pc, #0x44]          ; 020BA064 44109fe5
	mov      r4, r0                   ; 020BA068 0040a0e1
	ldr      r0, [r1, r2, lsl #2]     ; 020BA06C 020191e7
	add      r1, sp, #0               ; 020BA070 00108de2
	add      r2, sp, #4               ; 020BA074 04208de2
	bl       ObjGetPosition           ; 020BA078 852bffeb
	mov      r0, #6                   ; 020BA07C 0600a0e3
	mul      r0, r8, r0               ; 020BA080 980000e0
	ldr      r1, [sp]                 ; 020BA084 00109de5
	add      r0, r0, #1               ; 020BA088 010080e2
	sub      r1, r1, r5               ; 020BA08C 051041e0
	strh     r1, [r7]                 ; 020BA090 b010c7e1
	ldr      r1, [sp, #4]             ; 020BA094 04109de5
	sub      r1, r1, r4               ; 020BA098 041041e0
	strh     r1, [r7, #2]             ; 020BA09C b210c7e1
	bl       Sub_020AC718             ; 020BA0A0 9cc9ffeb
	strh     r0, [r6]                 ; 020BA0A4 b000c6e1
	add      sp, sp, #8               ; 020BA0A8 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020BA0AC f081bde8
	.word    0x0223AC94          ; 020BA0B0


Sub_020BA0B4::
; General logic (not yet identified)
; arm at 0x020BA0B4, 0xE0 bytes
; calls: ObjGetAnim, ObjGetFlags, ObjSetAnim
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020BA0B4 70402de9
	ldr      r4, [pc, #0xd0]          ; 020BA0B8 d0409fe5
	ldr      r0, [r4]                 ; 020BA0BC 000094e5
	bl       ObjGetAnim               ; 020BA0C0 a02bffeb
	mov      r5, r0                   ; 020BA0C4 0050a0e1
	ldr      r0, [r4]                 ; 020BA0C8 000094e5
	bl       ObjGetFlags              ; 020BA0CC 012cffeb
	ldr      r0, [r4, #0x180]         ; 020BA0D0 800194e5
	mov      r1, #0                   ; 020BA0D4 0010a0e3
	tst      r0, #8                   ; 020BA0D8 080010e3
	beq      .loc_020BA128            ; 020BA0DC 1100000a
	tst      r0, #0x20                ; 020BA0E0 200010e3
	beq      .loc_020BA0F4            ; 020BA0E4 0200000a
	cmp      r5, #6                   ; 020BA0E8 060055e3
	movne    r6, #6                   ; 020BA0EC 0660a013
	b        .loc_020BA170            ; 020BA0F0 1e0000ea
.loc_020BA0F4:
	tst      r0, #0x40                ; 020BA0F4 400010e3
	beq      .loc_020BA108            ; 020BA0F8 0200000a
	cmp      r5, #7                   ; 020BA0FC 070055e3
	movne    r6, #7                   ; 020BA100 0760a013
	b        .loc_020BA170            ; 020BA104 190000ea
.loc_020BA108:
	tst      r0, #0x10                ; 020BA108 100010e3
	beq      .loc_020BA11C            ; 020BA10C 0200000a
	cmp      r5, #5                   ; 020BA110 050055e3
	movne    r6, #5                   ; 020BA114 0560a013
	b        .loc_020BA170            ; 020BA118 140000ea
.loc_020BA11C:
	cmp      r5, #4                   ; 020BA11C 040055e3
	movne    r6, #4                   ; 020BA120 0460a013
	b        .loc_020BA170            ; 020BA124 110000ea
.loc_020BA128:
	tst      r0, #0x20                ; 020BA128 200010e3
	beq      .loc_020BA13C            ; 020BA12C 0200000a
	cmp      r5, #2                   ; 020BA130 020055e3
	movne    r6, #2                   ; 020BA134 0260a013
	b        .loc_020BA170            ; 020BA138 0c0000ea
.loc_020BA13C:
	tst      r0, #0x40                ; 020BA13C 400010e3
	beq      .loc_020BA150            ; 020BA140 0200000a
	cmp      r5, #3                   ; 020BA144 030055e3
	movne    r6, #3                   ; 020BA148 0360a013
	b        .loc_020BA170            ; 020BA14C 070000ea
.loc_020BA150:
	tst      r0, #0x10                ; 020BA150 100010e3
	beq      .loc_020BA168            ; 020BA154 0300000a
	cmp      r5, #1                   ; 020BA158 010055e3
	movne    r6, #1                   ; 020BA15C 0160a013
	movne    r1, r6                   ; 020BA160 0610a011
	b        .loc_020BA174            ; 020BA164 020000ea
.loc_020BA168:
	cmp      r5, #0                   ; 020BA168 000055e3
	movne    r6, r1                   ; 020BA16C 0160a011
.loc_020BA170:
	movne    r1, #1                   ; 020BA170 0110a013
.loc_020BA174:
	cmp      r1, #1                   ; 020BA174 010051e3
	popne    {r4, r5, r6, pc}         ; 020BA178 7080bd18
	ldr      r0, [pc, #0xc]           ; 020BA17C 0c009fe5
	mov      r1, r6                   ; 020BA180 0610a0e1
	ldr      r0, [r0]                 ; 020BA184 000090e5
	bl       ObjSetAnim               ; 020BA188 5c2bffeb
	pop      {r4, r5, r6, pc}         ; 020BA18C 7080bde8
	.word    0x0223AC94          ; 020BA190


Sub_020BA194::
; Contains a loop
; arm at 0x020BA194, 0x148 bytes
; calls: ObjSetAnim, ObjGetAnim
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020BA194 f0472de9
	ldr      r5, [pc, #0x130]         ; 020BA198 30519fe5
	ldr      r1, [pc, #0x130]         ; 020BA19C 30119fe5
	ldr      r2, [r5, #0x1b4]         ; 020BA1A0 b42195e5
	mov      r7, #1                   ; 020BA1A4 0170a0e3
	cmp      r2, #1                   ; 020BA1A8 010052e3
	mov      r4, #0xc                 ; 020BA1AC 0c40a0e3
	ldrsh    r6, [r1, #0xa4]          ; 020BA1B0 f46ad1e1
	ldrsh    r8, [r1, #0xa6]          ; 020BA1B4 f68ad1e1
	mov      sb, #0                   ; 020BA1B8 0090a0e3
	moveq    r7, #0xd                 ; 020BA1BC 0d70a003
	moveq    r4, #0xe                 ; 020BA1C0 0e40a003
	cmp      r0, #0                   ; 020BA1C4 000050e3
	bne      .loc_020BA218            ; 020BA1C8 1200001a
	mov      r6, #0                   ; 020BA1CC 0060a0e3
	cmp      r4, #0                   ; 020BA1D0 000054e3
	pople    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BA1D4 f087bdd8
	ldr      r5, [pc, #0xf0]          ; 020BA1D8 f0509fe5
	mov      r8, #1                   ; 020BA1DC 0180a0e3
	add      r7, r5, r7, lsl #2       ; 020BA1E0 077185e0
.loc_020BA1E4:
	add      r0, r5, r6               ; 020BA1E4 060085e0
	ldrb     r0, [r0, #0x194]         ; 020BA1E8 9401d0e5
	tst      r0, #1                   ; 020BA1EC 010010e3
	beq      .loc_020BA200            ; 020BA1F0 0200000a
	ldr      r0, [r7, r6, lsl #2]     ; 020BA1F4 060197e7
	mov      r1, r8                   ; 020BA1F8 0810a0e1
	bl       ObjSetAnim               ; 020BA1FC 3f2bffeb
.loc_020BA200:
	add      r0, r6, #1               ; 020BA200 010086e2
	lsl      r0, r0, #0x10            ; 020BA204 0008a0e1
	cmp      r4, r0, asr #16          ; 020BA208 400854e1
	asr      r6, r0, #0x10            ; 020BA20C 4068a0e1
	bgt      .loc_020BA1E4            ; 020BA210 f3ffffca
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BA214 f087bde8
.loc_020BA218:
	mov      r4, #0                   ; 020BA218 0040a0e3
	sub      r0, r4, #1               ; 020BA21C 010044e2
	cmp      r6, r0                   ; 020BA220 000056e1
	beq      .loc_020BA284            ; 020BA224 1600000a
	add      sl, r7, r6               ; 020BA228 06a087e0
	ldr      r0, [r5, sl, lsl #2]     ; 020BA22C 0a0195e7
	bl       ObjGetAnim               ; 020BA230 442bffeb
	ldr      r1, [pc, #0x9c]          ; 020BA234 9c109fe5
	ldrb     r1, [r1, r6]             ; 020BA238 0610d1e7
	tst      r1, #1                   ; 020BA23C 010011e3
	beq      .loc_020BA270            ; 020BA240 0a00000a
	ldr      r1, [r5, #0x180]         ; 020BA244 801195e5
	tst      r1, #0x100               ; 020BA248 010c11e3
	beq      .loc_020BA270            ; 020BA24C 0700000a
	tst      r1, #0x200               ; 020BA250 020c11e3
	beq      .loc_020BA264            ; 020BA254 0200000a
	cmp      r0, #3                   ; 020BA258 030050e3
	movne    sb, #3                   ; 020BA25C 0390a013
	b        .loc_020BA26C            ; 020BA260 010000ea
.loc_020BA264:
	cmp      r0, #2                   ; 020BA264 020050e3
	movne    sb, #2                   ; 020BA268 0290a013
.loc_020BA26C:
	movne    r4, #1                   ; 020BA26C 0140a013
.loc_020BA270:
	cmp      r4, #1                   ; 020BA270 010054e3
	bne      .loc_020BA284            ; 020BA274 0200001a
	ldr      r0, [r5, sl, lsl #2]     ; 020BA278 0a0195e7
	mov      r1, sb                   ; 020BA27C 0910a0e1
	bl       ObjSetAnim               ; 020BA280 1e2bffeb
.loc_020BA284:
	mov      r4, #0                   ; 020BA284 0040a0e3
	sub      r0, r4, #1               ; 020BA288 010044e2
	cmp      r8, r0                   ; 020BA28C 000058e1
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BA290 f087bd08
	add      r6, r7, r8               ; 020BA294 086087e0
	ldr      r0, [r5, r6, lsl #2]     ; 020BA298 060195e7
	bl       ObjGetAnim               ; 020BA29C 292bffeb
	ldr      r1, [pc, #0x30]          ; 020BA2A0 30109fe5
	ldrb     r1, [r1, r8]             ; 020BA2A4 0810d1e7
	tst      r1, #1                   ; 020BA2A8 010011e3
	cmpne    r0, #1                   ; 020BA2AC 01005013
	movne    sb, #1                   ; 020BA2B0 0190a013
	movne    r4, sb                   ; 020BA2B4 0940a011
	cmp      r4, #1                   ; 020BA2B8 010054e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BA2BC f087bd18
	ldr      r0, [r5, r6, lsl #2]     ; 020BA2C0 060195e7
	mov      r1, sb                   ; 020BA2C4 0910a0e1
	bl       ObjSetAnim               ; 020BA2C8 0c2bffeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020BA2CC f087bde8
	.word    0x0223AC94          ; 020BA2D0
	.word    0x0223AD94          ; 020BA2D4
	.word    0x0223AE28          ; 020BA2D8


Sub_020BA2DC::
; General logic (not yet identified)
; arm at 0x020BA2DC, 0x158 bytes
; calls: ObjGetPosition, Sub_020AC6F0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020BA2DC f8432de9
	sub      sp, sp, #8               ; 020BA2E0 08d04de2
	ldr      r1, [pc, #0x140]         ; 020BA2E4 40119fe5
	mov      r8, r0                   ; 020BA2E8 0080a0e1
	ldrsh    r2, [r1, #0xa4]          ; 020BA2EC f42ad1e1
	cmn      r2, #1                   ; 020BA2F0 010072e3
	addeq    sp, sp, #8               ; 020BA2F4 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BA2F8 f883bd08
	ldr      r0, [pc, #0x12c]         ; 020BA2FC 2c019fe5
	mov      r1, #1                   ; 020BA300 0110a0e3
	ldr      r0, [r0, #0x1b4]         ; 020BA304 b40190e5
	cmp      r0, #1                   ; 020BA308 010050e3
	moveq    r1, #0xd                 ; 020BA30C 0d10a003
	add      r1, r1, r2               ; 020BA310 021081e0
	ldr      r0, [pc, #0x114]         ; 020BA314 14019fe5
	add      r2, sp, #4               ; 020BA318 04208de2
	ldr      r0, [r0, r1, lsl #2]     ; 020BA31C 010190e7
	add      r1, sp, #0               ; 020BA320 00108de2
	bl       ObjGetPosition           ; 020BA324 da2affeb
	mov      r5, #0xa                 ; 020BA328 0a50a0e3
	mov      r0, r5                   ; 020BA32C 0500a0e1
	bl       Sub_020AC6F0             ; 020BA330 eec8ffeb
	mov      r4, #0xb                 ; 020BA334 0b40a0e3
	mov      r0, r4                   ; 020BA338 0400a0e1
	bl       Sub_020AC6F0             ; 020BA33C ebc8ffeb
	mov      r0, #0                   ; 020BA340 0000a0e3
	bl       Sub_020AC6F0             ; 020BA344 e9c8ffeb
	mov      r6, r0                   ; 020BA348 0060a0e1
	mov      r0, #1                   ; 020BA34C 0100a0e3
	bl       Sub_020AC6F0             ; 020BA350 e6c8ffeb
	ldr      r1, [pc, #0xd0]          ; 020BA354 d0109fe5
	mov      r7, r0                   ; 020BA358 0070a0e1
	ldrsh    r0, [r1, #0x8c]          ; 020BA35C fc08d1e1
	ldrsh    r1, [r1, #0x8e]          ; 020BA360 fe18d1e1
	cmp      r8, #0                   ; 020BA364 000058e3
	add      r0, r0, r6               ; 020BA368 060080e0
	add      r1, r1, r7               ; 020BA36C 071081e0
	lsl      r0, r0, #0x10            ; 020BA370 0008a0e1
	lsl      r1, r1, #0x10            ; 020BA374 0118a0e1
	asr      r8, r0, #0x10            ; 020BA378 4088a0e1
	asr      sb, r1, #0x10            ; 020BA37C 4198a0e1
	bne      .loc_020BA39C            ; 020BA380 0500001a
	mov      r0, #0xc                 ; 020BA384 0c00a0e3
	bl       Sub_020AC6F0             ; 020BA388 d8c8ffeb
	mov      r5, r0                   ; 020BA38C 0050a0e1
	mov      r0, #0xd                 ; 020BA390 0d00a0e3
	bl       Sub_020AC6F0             ; 020BA394 d5c8ffeb
	b        .loc_020BA3B0            ; 020BA398 040000ea
.loc_020BA39C:
	mov      r0, r5                   ; 020BA39C 0500a0e1
	bl       Sub_020AC6F0             ; 020BA3A0 d2c8ffeb
	mov      r5, r0                   ; 020BA3A4 0050a0e1
	mov      r0, r4                   ; 020BA3A8 0400a0e1
	bl       Sub_020AC6F0             ; 020BA3AC cfc8ffeb
.loc_020BA3B0:
	ldr      r3, [sp]                 ; 020BA3B0 00309de5
	sub      r1, r3, r5               ; 020BA3B4 051043e0
	cmp      r8, r1                   ; 020BA3B8 010058e1
	addlt    sp, sp, #8               ; 020BA3BC 08d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BA3C0 f883bdb8
	add      r1, r3, r5               ; 020BA3C4 051083e0
	cmp      r8, r1                   ; 020BA3C8 010058e1
	addgt    sp, sp, #8               ; 020BA3CC 08d08dc2
	popgt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BA3D0 f883bdc8
	ldr      r2, [sp, #4]             ; 020BA3D4 04209de5
	sub      r1, r2, r0               ; 020BA3D8 001042e0
	cmp      sb, r1                   ; 020BA3DC 010059e1
	addlt    sp, sp, #8               ; 020BA3E0 08d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BA3E4 f883bdb8
	add      r0, r2, r0               ; 020BA3E8 000082e0
	cmp      sb, r0                   ; 020BA3EC 000059e1
	addgt    sp, sp, #8               ; 020BA3F0 08d08dc2
	popgt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BA3F4 f883bdc8
	ldr      r0, [pc, #0x2c]          ; 020BA3F8 2c009fe5
	sub      r1, r3, r6               ; 020BA3FC 061043e0
	strh     r1, [r0, #0x8c]          ; 020BA400 bc18c0e1
	sub      r1, r2, r7               ; 020BA404 071042e0
	strh     r1, [r0, #0x8e]          ; 020BA408 be18c0e1
	ldrsh    r1, [r0, #0x8c]          ; 020BA40C fc18d0e1
	strh     r1, [r0, #0x88]          ; 020BA410 b818c0e1
	ldrsh    r2, [r0, #0x8e]          ; 020BA414 fe28d0e1
	ldrsh    r1, [r0, #0xa2]          ; 020BA418 f21ad0e1
	add      r1, r2, r1               ; 020BA41C 011082e0
	strh     r1, [r0, #0x8a]          ; 020BA420 ba18c0e1
	add      sp, sp, #8               ; 020BA424 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020BA428 f883bde8
	.word    0x0223AD94          ; 020BA42C
	.word    0x0223AC94          ; 020BA430


Sub_020BA434::
; General logic (not yet identified)
; arm at 0x020BA434, 0xBC bytes
; calls: MsgGetString, MsgWindowOpen, Sub_020BA83C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020BA434 78402de9
	sub      sp, sp, #0x5c            ; 020BA438 5cd04de2
	mov      r5, #0                   ; 020BA43C 0050a0e3
	mov      r6, #1                   ; 020BA440 0160a0e3
	ldr      r1, [pc, #0x98]          ; 020BA444 98109fe5
	sub      lr, r5, #1               ; 020BA448 01e045e2
	mov      ip, #0xd                 ; 020BA44C 0dc0a0e3
	mov      r3, #0xe                 ; 020BA450 0e30a0e3
	mov      r2, #0xf                 ; 020BA454 0f20a0e3
	orr      r0, r6, #0x10000         ; 020BA458 010886e3
	str      r1, [sp, #0x34]          ; 020BA45C 34108de5
	ldr      r4, [pc, #0x80]          ; 020BA460 80409fe5
	str      r6, [sp, #0x10]          ; 020BA464 10608de5
	str      r5, [sp, #0x14]          ; 020BA468 14508de5
	str      lr, [sp, #0x18]          ; 020BA46C 18e08de5
	strb     ip, [sp, #0x1c]          ; 020BA470 1cc0cde5
	strb     r3, [sp, #0x1d]          ; 020BA474 1d30cde5
	strb     r2, [sp, #0x1e]          ; 020BA478 1e20cde5
	str      r6, [sp, #0x24]          ; 020BA47C 24608de5
	str      r6, [sp, #0x28]          ; 020BA480 28608de5
	str      r0, [sp, #0x38]          ; 020BA484 38008de5
	ldrsh    r0, [r4, #0xa8]          ; 020BA488 f80ad4e1
	mov      r1, #0x35                ; 020BA48C 3510a0e3
	bl       MsgGetString             ; 020BA490 f5acffeb
	str      r0, [sp]                 ; 020BA494 00008de5
	ldrsh    r0, [r4, #0xa8]          ; 020BA498 f80ad4e1
	mov      r1, #0x36                ; 020BA49C 3610a0e3
	bl       MsgGetString             ; 020BA4A0 f1acffeb
	str      r0, [sp, #4]             ; 020BA4A4 04008de5
	ldrsh    r0, [r4, #0xa8]          ; 020BA4A8 f80ad4e1
	mov      r1, #0x37                ; 020BA4AC 3710a0e3
	bl       MsgGetString             ; 020BA4B0 edacffeb
	str      r0, [sp, #8]             ; 020BA4B4 08008de5
	ldr      r1, [sp]                 ; 020BA4B8 00109de5
	add      r0, sp, #0x10            ; 020BA4BC 10008de2
	add      r2, sp, #4               ; 020BA4C0 04208de2
	bl       MsgWindowOpen            ; 020BA4C4 7d7affeb
	ldr      r0, [pc, #0x1c]          ; 020BA4C8 1c009fe5
	ldr      r1, [r0, #0x180]         ; 020BA4CC 801190e5
	orr      r1, r1, #0x400           ; 020BA4D0 011b81e3
	str      r1, [r0, #0x180]         ; 020BA4D4 801180e5
	bl       Sub_020BA83C             ; 020BA4D8 d70000eb
	add      sp, sp, #0x5c            ; 020BA4DC 5cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020BA4E0 7880bde8
	.word    0x0223AE18          ; 020BA4E4
	.word    0x0223AD94          ; 020BA4E8
	.word    0x0223AC94          ; 020BA4EC


Sub_020BA4F0::
; General logic (not yet identified)
; arm at 0x020BA4F0, 0x12C bytes
; calls: ObjGetAnim, ObjGetFlags, Sub_020BA434, MsgWindowIsClosed, Sub_020BA83C, ScreenEffectStart
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020BA4F0 f8402de9
	ldr      r4, [pc, #0x118]         ; 020BA4F4 18419fe5
	ldr      r0, [r4, #0x180]         ; 020BA4F8 800194e5
	tst      r0, #0x800               ; 020BA4FC 020b10e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020BA500 f880bd18
	ldr      r0, [r4]                 ; 020BA504 000094e5
	bl       ObjGetAnim               ; 020BA508 8e2affeb
	ldr      r1, [r4, #0x180]         ; 020BA50C 801194e5
	mov      r5, r0                   ; 020BA510 0050a0e1
	tst      r1, #0x20                ; 020BA514 200011e3
	beq      .loc_020BA54C            ; 020BA518 0b00000a
	tst      r1, #0x400               ; 020BA51C 010b11e3
	bne      .loc_020BA54C            ; 020BA520 0900001a
	cmp      r5, #6                   ; 020BA524 060055e3
	beq      .loc_020BA534            ; 020BA528 0100000a
	cmp      r5, #2                   ; 020BA52C 020055e3
	bne      .loc_020BA54C            ; 020BA530 0500001a
.loc_020BA534:
	ldr      r0, [r4]                 ; 020BA534 000094e5
	bl       ObjGetFlags              ; 020BA538 e62affeb
	tst      r0, #0x40                ; 020BA53C 400010e3
	beq      .loc_020BA54C            ; 020BA540 0100000a
	bl       Sub_020BA434             ; 020BA544 baffffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020BA548 f880bde8
.loc_020BA54C:
	ldr      r0, [r4, #0x180]         ; 020BA54C 800194e5
	tst      r0, #0x400               ; 020BA550 010b10e3
	beq      .loc_020BA5D8            ; 020BA554 1f00000a
	bl       MsgWindowIsClosed        ; 020BA558 8281ffeb
	cmp      r0, #1                   ; 020BA55C 010050e3
	bne      .loc_020BA5D8            ; 020BA560 1c00001a
	ldr      r0, [r4, #0x180]         ; 020BA564 800194e5
	bic      r0, r0, #0x400           ; 020BA568 010bc0e3
	str      r0, [r4, #0x180]         ; 020BA56C 800184e5
	bl       Sub_020BA83C             ; 020BA570 b10000eb
	ldr      r0, [r4, #0x184]         ; 020BA574 840194e5
	cmp      r0, #0                   ; 020BA578 000050e3
	ldr      r0, [r4, #0x180]         ; 020BA57C 800194e5
	bicne    r0, r0, #0x20            ; 020BA580 2000c013
	orrne    r0, r0, #0x40            ; 020BA584 40008013
	strne    r0, [r4, #0x180]         ; 020BA588 80018415
	popne    {r3, r4, r5, r6, r7, pc} ; 020BA58C f880bd18
	mov      r6, #0                   ; 020BA590 0060a0e3
	orr      r0, r0, #0xa00           ; 020BA594 0a0c80e3
	mov      r7, #0x3c                ; 020BA598 3c70a0e3
	mov      r5, #1                   ; 020BA59C 0150a0e3
	str      r0, [r4, #0x180]         ; 020BA5A0 800184e5
	ldr      ip, [pc, #0x6c]          ; 020BA5A4 6cc09fe5
	mov      r0, r6                   ; 020BA5A8 0600a0e1
	mov      r1, r5                   ; 020BA5AC 0510a0e1
	mov      r2, r6                   ; 020BA5B0 0620a0e1
	mov      r3, r7                   ; 020BA5B4 0730a0e1
	strh     r7, [ip, #0xac]          ; 020BA5B8 bc7acce1
	bl       ScreenEffectStart        ; 020BA5BC 8afcfeeb
	mov      r0, r5                   ; 020BA5C0 0500a0e1
	mov      r1, r5                   ; 020BA5C4 0510a0e1
	mov      r2, r6                   ; 020BA5C8 0620a0e1
	mov      r3, r7                   ; 020BA5CC 0730a0e1
	bl       ScreenEffectStart        ; 020BA5D0 85fcfeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020BA5D4 f880bde8
.loc_020BA5D8:
	ldr      r0, [r4, #0x180]         ; 020BA5D8 800194e5
	tst      r0, #0x40                ; 020BA5DC 400010e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020BA5E0 f880bd08
	cmp      r5, #7                   ; 020BA5E4 070055e3
	beq      .loc_020BA5F4            ; 020BA5E8 0100000a
	cmp      r5, #3                   ; 020BA5EC 030055e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020BA5F0 f880bd18
.loc_020BA5F4:
	ldr      r0, [r4]                 ; 020BA5F4 000094e5
	bl       ObjGetFlags              ; 020BA5F8 b62affeb
	tst      r0, #0x40                ; 020BA5FC 400010e3
	ldrne    r0, [r4, #0x180]         ; 020BA600 80019415
	bicne    r0, r0, #0x40            ; 020BA604 4000c013
	bicne    r0, r0, #0x80            ; 020BA608 8000c013
	strne    r0, [r4, #0x180]         ; 020BA60C 80018415
	pop      {r3, r4, r5, r6, r7, pc} ; 020BA610 f880bde8
	.word    0x0223AC94          ; 020BA614
	.word    0x0223AD94          ; 020BA618


Sub_020BA61C::
; General logic (not yet identified)
; arm at 0x020BA61C, 0x11C bytes
; calls: PadGetPressed, Thunk_0207B3A0, Thunk_0207B3D0, Thunk_0207B3E0, Sub_020AC6F0, ObjGetPosition, ScreenEffectStart
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020BA61C f0412de9
	sub      sp, sp, #8               ; 020BA620 08d04de2
	ldr      r0, [pc, #0x104]         ; 020BA624 04019fe5
	mov      r7, #0                   ; 020BA628 0070a0e3
	ldr      r1, [r0, #0x180]         ; 020BA62C 801190e5
	bic      r1, r1, #0x4000          ; 020BA630 0119c1e3
	tst      r1, #0x80                ; 020BA634 800011e3
	str      r1, [r0, #0x180]         ; 020BA638 801180e5
	addne    sp, sp, #8               ; 020BA63C 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020BA640 f081bd18
	bl       PadGetPressed            ; 020BA644 5dfffeeb
	tst      r0, #2                   ; 020BA648 020010e3
	movne    r7, #1                   ; 020BA64C 0170a013
	bl       Thunk_0207B3A0           ; 020BA650 5203ffeb
	cmp      r0, #0                   ; 020BA654 000050e3
	beq      .loc_020BA6C8            ; 020BA658 1a00000a
	bl       Thunk_0207B3D0           ; 020BA65C 5b03ffeb
	mov      r6, r0                   ; 020BA660 0060a0e1
	bl       Thunk_0207B3E0           ; 020BA664 5d03ffeb
	mov      r5, r0                   ; 020BA668 0050a0e1
	mov      r0, #0xe                 ; 020BA66C 0e00a0e3
	bl       Sub_020AC6F0             ; 020BA670 1ec8ffeb
	mov      r8, r0                   ; 020BA674 0080a0e1
	mov      r0, #0xf                 ; 020BA678 0f00a0e3
	bl       Sub_020AC6F0             ; 020BA67C 1bc8ffeb
	mov      r4, r0                   ; 020BA680 0040a0e1
	ldr      r0, [pc, #0xa4]          ; 020BA684 a4009fe5
	add      r1, sp, #0               ; 020BA688 00108de2
	ldr      r0, [r0, #0x10c]         ; 020BA68C 0c0190e5
	add      r2, sp, #4               ; 020BA690 04208de2
	bl       ObjGetPosition           ; 020BA694 fe29ffeb
	ldr      r0, [sp]                 ; 020BA698 00009de5
	cmp      r6, r0                   ; 020BA69C 000056e1
	blt      .loc_020BA6C8            ; 020BA6A0 080000ba
	add      r0, r0, r8               ; 020BA6A4 080080e0
	cmp      r6, r0                   ; 020BA6A8 000056e1
	bgt      .loc_020BA6C8            ; 020BA6AC 050000ca
	ldr      r0, [sp, #4]             ; 020BA6B0 04009de5
	cmp      r5, r0                   ; 020BA6B4 000055e1
	blt      .loc_020BA6C8            ; 020BA6B8 020000ba
	add      r0, r0, r4               ; 020BA6BC 040080e0
	cmp      r5, r0                   ; 020BA6C0 000055e1
	movle    r7, #1                   ; 020BA6C4 0170a0d3
.loc_020BA6C8:
	cmp      r7, #1                   ; 020BA6C8 010057e3
	addne    sp, sp, #8               ; 020BA6CC 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 020BA6D0 f081bd18
	ldr      r0, [pc, #0x54]          ; 020BA6D4 54009fe5
	mov      r6, #0                   ; 020BA6D8 0060a0e3
	ldr      r1, [r0, #0x180]         ; 020BA6DC 801190e5
	mov      r7, #0x3c                ; 020BA6E0 3c70a0e3
	orr      r1, r1, #0x4000          ; 020BA6E4 011981e3
	orr      r1, r1, #0x80            ; 020BA6E8 801081e3
	orr      r1, r1, #0x8800          ; 020BA6EC 221b81e3
	mov      r5, #1                   ; 020BA6F0 0150a0e3
	ldr      r4, [pc, #0x38]          ; 020BA6F4 38409fe5
	str      r1, [r0, #0x180]         ; 020BA6F8 801180e5
	mov      r0, r6                   ; 020BA6FC 0600a0e1
	mov      r1, r5                   ; 020BA700 0510a0e1
	mov      r2, r6                   ; 020BA704 0620a0e1
	mov      r3, r7                   ; 020BA708 0730a0e1
	strh     r7, [r4, #0xac]          ; 020BA70C bc7ac4e1
	bl       ScreenEffectStart        ; 020BA710 35fcfeeb
	mov      r0, r5                   ; 020BA714 0500a0e1
	mov      r1, r5                   ; 020BA718 0510a0e1
	mov      r2, r6                   ; 020BA71C 0620a0e1
	mov      r3, r7                   ; 020BA720 0730a0e1
	bl       ScreenEffectStart        ; 020BA724 30fcfeeb
	add      sp, sp, #8               ; 020BA728 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020BA72C f081bde8
	.word    0x0223AC94          ; 020BA730
	.word    0x0223AD94          ; 020BA734


Sub_020BA738::
; Contains a loop
; arm at 0x020BA738, 0xB8 bytes
; calls: ObjGetPosition, ObjFlagsClear, ObjFlagsSet
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020BA738 f84f2de9
	sub      sp, sp, #8               ; 020BA73C 08d04de2
	ldr      r0, [pc, #0xa4]          ; 020BA740 a4009fe5
	mov      sb, #0xc                 ; 020BA744 0c90a0e3
	ldr      r0, [r0, #0x1b4]         ; 020BA748 b40190e5
	mov      r1, #1                   ; 020BA74C 0110a0e3
	cmp      r0, #1                   ; 020BA750 010050e3
	moveq    sb, #0xe                 ; 020BA754 0e90a003
	moveq    r1, #0xd                 ; 020BA758 0d10a003
	cmp      sb, #0                   ; 020BA75C 000059e3
	mov      sl, #0                   ; 020BA760 00a0a0e3
	addle    sp, sp, #8               ; 020BA764 08d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BA768 f88fbdd8
	ldr      r0, [pc, #0x78]          ; 020BA76C 78009fe5
	mov      r5, #2                   ; 020BA770 0250a0e3
	add      r7, r0, r1, lsl #2       ; 020BA774 017180e0
	add      r6, sp, #0               ; 020BA778 00608de2
	add      fp, sp, #4               ; 020BA77C 04b08de2
	mvn      r4, #0x1f                ; 020BA780 1f40e0e3
.loc_020BA784:
	ldr      r0, [r7, sl, lsl #2]     ; 020BA784 0a0197e7
	mov      r1, r6                   ; 020BA788 0610a0e1
	mov      r2, fp                   ; 020BA78C 0b20a0e1
	bl       ObjGetPosition           ; 020BA790 bf29ffeb
	ldr      r0, [sp, #4]             ; 020BA794 04009de5
	mov      r8, #0                   ; 020BA798 0080a0e3
	cmp      r0, r4                   ; 020BA79C 040050e1
	ble      .loc_020BA7AC            ; 020BA7A0 010000da
	cmp      r0, #0xe0                ; 020BA7A4 e00050e3
	blt      .loc_020BA7B0            ; 020BA7A8 000000ba
.loc_020BA7AC:
	mov      r8, #1                   ; 020BA7AC 0180a0e3
.loc_020BA7B0:
	ldr      r0, [r7, sl, lsl #2]     ; 020BA7B0 0a0197e7
	mov      r1, r5                   ; 020BA7B4 0510a0e1
	bl       ObjFlagsClear            ; 020BA7B8 3b2affeb
	cmp      r8, #1                   ; 020BA7BC 010058e3
	bne      .loc_020BA7D0            ; 020BA7C0 0200001a
	ldr      r0, [r7, sl, lsl #2]     ; 020BA7C4 0a0197e7
	mov      r1, r5                   ; 020BA7C8 0510a0e1
	bl       ObjFlagsSet              ; 020BA7CC 2c2affeb
.loc_020BA7D0:
	add      r0, sl, #1               ; 020BA7D0 01008ae2
	lsl      r0, r0, #0x10            ; 020BA7D4 0008a0e1
	cmp      sb, r0, asr #16          ; 020BA7D8 400859e1
	asr      sl, r0, #0x10            ; 020BA7DC 40a8a0e1
	bgt      .loc_020BA784            ; 020BA7E0 e7ffffca
	add      sp, sp, #8               ; 020BA7E4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020BA7E8 f88fbde8
	.word    0x0223AC94          ; 020BA7EC


Sub_020BA7F0::
; Leaf function (calls nothing)
; arm at 0x020BA7F0, 0x4C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x40]          ; 020BA7F0 40109fe5
	mvn      r0, #0                   ; 020BA7F4 0000e0e3
	ldr      r2, [r1, #0x1bc]         ; 020BA7F8 bc2191e5
	cmp      r2, r0                   ; 020BA7FC 000052e1
	bxeq     lr                       ; 020BA800 1eff2f01
	ldr      r1, [r1, #0x1b4]         ; 020BA804 b41191e5
	cmp      r1, #0                   ; 020BA808 000051e3
	bne      .loc_020BA824            ; 020BA80C 0400001a
	cmp      r2, #0                   ; 020BA810 000052e3
	bxlt     lr                       ; 020BA814 1eff2fb1
	cmp      r2, #0xe                 ; 020BA818 0e0052e3
	movle    r0, #0                   ; 020BA81C 0000a0d3
	bx       lr                       ; 020BA820 1eff2fe1
.loc_020BA824:
	cmp      r2, #0xf                 ; 020BA824 0f0052e3
	bxlt     lr                       ; 020BA828 1eff2fb1
	cmp      r2, #0x18                ; 020BA82C 180052e3
	movle    r0, #0                   ; 020BA830 0000a0d3
	bx       lr                       ; 020BA834 1eff2fe1
	.word    0x0223AC94          ; 020BA838


Sub_020BA83C::
; General logic (not yet identified)
; arm at 0x020BA83C, 0x30 bytes
; calls: ObjFlagsSet, ObjFlagsClear
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020BA83C 08402de9
	ldr      r0, [pc, #0x20]          ; 020BA840 20009fe5
	ldr      r1, [r0, #0x180]         ; 020BA844 801190e5
	ldr      r0, [r0, #0x10c]         ; 020BA848 0c0190e5
	tst      r1, #0x400               ; 020BA84C 010b11e3
	mov      r1, #2                   ; 020BA850 0210a0e3
	beq      .loc_020BA860            ; 020BA854 0100000a
	bl       ObjFlagsSet              ; 020BA858 092affeb
	pop      {r3, pc}                 ; 020BA85C 0880bde8
.loc_020BA860:
	bl       ObjFlagsClear            ; 020BA860 112affeb
	pop      {r3, pc}                 ; 020BA864 0880bde8
	.word    0x0223AC94          ; 020BA868


Sub_020BA86C::
; General logic (not yet identified)
; arm at 0x020BA86C, 0x38 bytes
; calls: TaskCreate, Sub_020BA914
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020BA86C 08402de9
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020BA870 20009fe5
	mov      r1, #0x200               ; 020BA874 021ca0e3
	bl       TaskCreate               ; 020BA878 ebf9feeb
	; func pointer
	ldr      r2, [pc, #0x18]          ; 020BA87C 18209fe5
	ldr      r1, [pc, #0x18]          ; 020BA880 18109fe5
	str      r2, [r0, #0x10]          ; 020BA884 102080e5
	ldr      r0, [r0, #0x14]          ; 020BA888 140090e5
	str      r0, [r1]                 ; 020BA88C 000081e5
	bl       Sub_020BA914             ; 020BA890 1f0000eb
	pop      {r3, pc}                 ; 020BA894 0880bde8
	; func pointer -> Sub_020BA990
	.word    0x020BA990          ; 020BA898
	; func pointer -> Sub_020BAA28
	.word    0x020BAA28          ; 020BA89C
	.word    0x0223AE60          ; 020BA8A0


Sub_020BA8A4::
; Leaf function (calls nothing)
; arm at 0x020BA8A4, 0x34 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020BA8A4 0f002de9
	ldr      r2, [sp]                 ; 020BA8A8 00209de5
	ldr      r0, [pc, #0x20]          ; 020BA8AC 20009fe5
	ldr      r1, [sp, #4]             ; 020BA8B0 04109de5
	str      r2, [r0, #0x30]          ; 020BA8B4 302080e5
	ldr      r2, [sp, #8]             ; 020BA8B8 08209de5
	str      r1, [r0, #0x34]          ; 020BA8BC 341080e5
	ldr      r1, [sp, #0xc]           ; 020BA8C0 0c109de5
	str      r2, [r0, #0x38]          ; 020BA8C4 382080e5
	str      r1, [r0, #0x3c]          ; 020BA8C8 3c1080e5
	add      sp, sp, #0x10            ; 020BA8CC 10d08de2
	bx       lr                       ; 020BA8D0 1eff2fe1
	.word    0x0223AE64          ; 020BA8D4


Sub_020BA8D8::
; General logic (not yet identified)
; arm at 0x020BA8D8, 0x3C bytes
; calls: TaskFindById, TaskDelete
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020BA8D8 10402de9
	ldr      r1, [pc, #0x28]          ; 020BA8DC 28109fe5
	mov      r4, r0                   ; 020BA8E0 0040a0e1
	ldr      r0, [r1]                 ; 020BA8E4 000091e5
	bl       TaskFindById             ; 020BA8E8 1bfafeeb
	cmp      r4, #0                   ; 020BA8EC 000054e3
	ldrne    r0, [pc, #0x18]          ; 020BA8F0 18009f15
	ldrne    r1, [r0, #0x2c]          ; 020BA8F4 2c109015
	orrne    r1, r1, #1               ; 020BA8F8 01108113
	strne    r1, [r0, #0x2c]          ; 020BA8FC 2c108015
	popne    {r4, pc}                 ; 020BA900 1080bd18
	bl       TaskDelete               ; 020BA904 03fafeeb
	pop      {r4, pc}                 ; 020BA908 1080bde8
	.word    0x0223AE60          ; 020BA90C
	.word    0x0223AE64          ; 020BA910


Sub_020BA914::
; Contains a loop
; arm at 0x020BA914, 0x7C bytes
; calls: Thunk_021108B4, Thunk_020B805C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020BA914 38402de9
	ldr      r1, [pc, #0x6c]          ; 020BA918 6c109fe5
	mov      r3, #0                   ; 020BA91C 0030a0e3
	str      r3, [r1, #0x28]          ; 020BA920 283081e5
	str      r3, [r1, #0x2c]          ; 020BA924 2c3081e5
	mvn      r2, #0                   ; 020BA928 0020e0e3
.loc_020BA92C:
	add      r0, r3, #1               ; 020BA92C 010083e2
	lsl      r0, r0, #0x10            ; 020BA930 0008a0e1
	str      r2, [r1, r3, lsl #2]     ; 020BA934 032181e7
	asr      r3, r0, #0x10            ; 020BA938 4038a0e1
	cmp      r3, #4                   ; 020BA93C 040053e3
	blt      .loc_020BA92C            ; 020BA940 f9ffffba
	ldr      r5, [pc, #0x40]          ; 020BA944 40509fe5
	mov      r4, #0                   ; 020BA948 0040a0e3
.loc_020BA94C:
	mov      r0, r4                   ; 020BA94C 0400a0e1
	bl       Thunk_021108B4           ; 020BA950 d75701eb
	ldr      r1, [r5, #0x30]          ; 020BA954 301095e5
	ldr      r2, [r5, #0x3c]          ; 020BA958 3c2095e5
	lsl      r1, r1, #0x10            ; 020BA95C 0118a0e1
	lsl      r2, r2, #0x10            ; 020BA960 0228a0e1
	asr      r1, r1, #0x10            ; 020BA964 4118a0e1
	asr      r2, r2, #0x10            ; 020BA968 4228a0e1
	bl       Thunk_020B805C           ; 020BA96C baf5ffeb
	add      r1, r4, #1               ; 020BA970 011084e2
	lsl      r1, r1, #0x10            ; 020BA974 0118a0e1
	str      r0, [r5, r4, lsl #2]     ; 020BA978 040185e7
	asr      r4, r1, #0x10            ; 020BA97C 4148a0e1
	cmp      r4, #2                   ; 020BA980 020054e3
	blt      .loc_020BA94C            ; 020BA984 f0ffffba
	pop      {r3, r4, r5, pc}         ; 020BA988 3880bde8
	.word    0x0223AE64          ; 020BA98C


Sub_020BA990::
; General logic (not yet identified)
; arm at 0x020BA990, 0x98 bytes
; calls: Sub_020B8A78, Sub_020B8A98, TaskGetCurrent, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020BA990 10402de9
	ldr      r4, [pc, #0x80]          ; 020BA994 80409fe5
	ldr      r1, [r4, #0x28]          ; 020BA998 281094e5
	cmp      r1, #0xc8                ; 020BA99C c80051e3
	bgt      .loc_020BA9B4            ; 020BA9A0 030000ca
	bge      .loc_020BA9EC            ; 020BA9A4 100000aa
	cmp      r1, #0                   ; 020BA9A8 000051e3
	beq      .loc_020BA9CC            ; 020BA9AC 0600000a
	pop      {r4, pc}                 ; 020BA9B0 1080bde8
.loc_020BA9B4:
	cmp      r1, #0xd2                ; 020BA9B4 d20051e3
	pople    {r4, pc}                 ; 020BA9B8 1080bdd8
	ldr      r0, [pc, #0x5c]          ; 020BA9BC 5c009fe5
	cmp      r1, r0                   ; 020BA9C0 000051e1
	beq      .loc_020BAA10            ; 020BA9C4 1100000a
	pop      {r4, pc}                 ; 020BA9C8 1080bde8
.loc_020BA9CC:
	mov      r2, #0                   ; 020BA9CC 0020a0e3
	mov      ip, #0xc8                ; 020BA9D0 c8c0a0e3
	ldr      r0, [pc, #0x48]          ; 020BA9D4 48009fe5
	sub      r3, r2, #1               ; 020BA9D8 013042e2
	mov      r1, #0x78                ; 020BA9DC 7810a0e3
	str      ip, [r4, #0x28]          ; 020BA9E0 28c084e5
	bl       Sub_020B8A78             ; 020BA9E4 23f8ffeb
	pop      {r4, pc}                 ; 020BA9E8 1080bde8
.loc_020BA9EC:
	ldr      r0, [pc, #0x30]          ; 020BA9EC 30009fe5
	bl       Sub_020B8A98             ; 020BA9F0 28f8ffeb
	cmp      r0, #1                   ; 020BA9F4 010050e3
	popne    {r4, pc}                 ; 020BA9F8 1080bd18
	ldr      r0, [r4, #0x2c]          ; 020BA9FC 2c0094e5
	tst      r0, #1                   ; 020BAA00 010010e3
	ldrne    r0, [pc, #0x14]          ; 020BAA04 14009f15
	strne    r0, [r4, #0x28]          ; 020BAA08 28008415
	pop      {r4, pc}                 ; 020BAA0C 1080bde8
.loc_020BAA10:
	bl       TaskGetCurrent           ; 020BAA10 caf9feeb
	bl       TaskDelete               ; 020BAA14 bff9feeb
	pop      {r4, pc}                 ; 020BAA18 1080bde8
	.word    0x0223AE64          ; 020BAA1C
	.word    0x00002710          ; 020BAA20
	.word    0x0223AE74          ; 020BAA24


Sub_020BAA28::
; Contains a loop
; arm at 0x020BAA28, 0x50 bytes
; calls: ObjDestroy
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020BAA28 70402de9
	ldr      r5, [pc, #0x3c]          ; 020BAA2C 3c509fe5
	mov      r6, #0                   ; 020BAA30 0060a0e3
	mvn      r4, #0                   ; 020BAA34 0040e0e3
.loc_020BAA38:
	ldr      r0, [r5, r6, lsl #2]     ; 020BAA38 060195e7
	cmp      r0, r4                   ; 020BAA3C 040050e1
	beq      .loc_020BAA4C            ; 020BAA40 0100000a
	bl       ObjDestroy               ; 020BAA44 d628ffeb
	str      r4, [r5, r6, lsl #2]     ; 020BAA48 064185e7
.loc_020BAA4C:
	add      r0, r6, #1               ; 020BAA4C 010086e2
	lsl      r0, r0, #0x10            ; 020BAA50 0008a0e1
	asr      r6, r0, #0x10            ; 020BAA54 4068a0e1
	cmp      r6, #4                   ; 020BAA58 040056e3
	blt      .loc_020BAA38            ; 020BAA5C f5ffffba
	ldr      r0, [pc, #0xc]           ; 020BAA60 0c009fe5
	mov      r1, #0                   ; 020BAA64 0010a0e3
	str      r1, [r0]                 ; 020BAA68 001080e5
	pop      {r4, r5, r6, pc}         ; 020BAA6C 7080bde8
	.word    0x0223AE64          ; 020BAA70
	.word    0x0223AE60          ; 020BAA74


Sub_020BAA78::
; General logic (not yet identified)
; arm at 0x020BAA78, 0x3C bytes
; calls: TaskCreate, Sub_020BADB0
; called from 12 known site(s)
	.arm
	push     {r3, lr}                 ; 020BAA78 08402de9
	; func pointer
	ldr      r0, [pc, #0x24]          ; 020BAA7C 24009fe5
	mov      r1, #0x200               ; 020BAA80 021ca0e3
	bl       TaskCreate               ; 020BAA84 68f9feeb
	; func pointer
	ldr      r2, [pc, #0x1c]          ; 020BAA88 1c209fe5
	ldr      r1, [pc, #0x1c]          ; 020BAA8C 1c109fe5
	str      r2, [r0, #0x10]          ; 020BAA90 102080e5
	ldr      r2, [r0, #0x14]          ; 020BAA94 142090e5
	mov      r0, #1                   ; 020BAA98 0100a0e3
	str      r2, [r1, #4]             ; 020BAA9C 042081e5
	bl       Sub_020BADB0             ; 020BAAA0 c20000eb
	pop      {r3, pc}                 ; 020BAAA4 0880bde8
	; func pointer -> Thunk_020BB02C
	.word    0x020BB02C          ; 020BAAA8
	; func pointer -> Display_020BB038
	.word    0x020BB038          ; 020BAAAC
	.word    0x0223AEA4          ; 020BAAB0


Sub_020BAAB4::
; Leaf function (calls nothing)
; arm at 0x020BAAB4, 0x1C bytes
; called from 11 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020BAAB4 10009fe5
	ldr      r0, [r0, #4]             ; 020BAAB8 040090e5
	cmp      r0, #0                   ; 020BAABC 000050e3
	moveq    r0, #1                   ; 020BAAC0 0100a003
	movne    r0, #0                   ; 020BAAC4 0000a013
	bx       lr                       ; 020BAAC8 1eff2fe1
	.word    0x0223AEA4          ; 020BAACC


Sub_020BAAD0::
; General logic (not yet identified)
; arm at 0x020BAAD0, 0x4 bytes
; called from 13 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020BAAD0 0f002de9


Sub_020BAAD4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020BAAD4, 0x23C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020BAAD4 f8402de9
	mov      r1, #0x6c                ; 020BAAD8 6c10a0e3
	mul      r4, r0, r1               ; 020BAADC 900104e0
	ldr      r2, [sp, #0x1c]          ; 020BAAE0 1c209de5
	ldr      r1, [pc, #0x1d8]         ; 020BAAE4 d8119fe5
	ldr      r5, [sp, #0x20]          ; 020BAAE8 20509de5
	str      r2, [r1, r4]             ; 020BAAEC 042081e7
	ldr      r3, [pc, #0x1d0]         ; 020BAAF0 d0319fe5
	ldr      r2, [sp, #0x24]          ; 020BAAF4 24209de5
	str      r5, [r3, r4]             ; 020BAAF8 045083e7
	ldr      r1, [pc, #0x1c8]         ; 020BAAFC c8119fe5
	ldr      r5, [sp, #0x28]          ; 020BAB00 28509de5
	str      r2, [r1, r4]             ; 020BAB04 042081e7
	ldr      r3, [pc, #0x1c0]         ; 020BAB08 c0319fe5
	ldr      r2, [sp, #0x2c]          ; 020BAB0C 2c209de5
	str      r5, [r3, r4]             ; 020BAB10 045083e7
	ldr      r1, [pc, #0x1b8]         ; 020BAB14 b8119fe5
	ldr      lr, [sp, #0x30]          ; 020BAB18 30e09de5
	str      r2, [r1, r4]             ; 020BAB1C 042081e7
	ldr      r3, [pc, #0x1b0]         ; 020BAB20 b0319fe5
	ldr      r2, [sp, #0x38]          ; 020BAB24 38209de5
	str      lr, [r3, r4]             ; 020BAB28 04e083e7
	ldr      r1, [pc, #0x1a8]         ; 020BAB2C a8119fe5
	ldr      ip, [sp, #0x3c]          ; 020BAB30 3cc09de5
	str      r2, [r1, r4]             ; 020BAB34 042081e7
	ldr      r3, [pc, #0x1a0]         ; 020BAB38 a0319fe5
	ldr      r2, [sp, #0x40]          ; 020BAB3C 40209de5
	str      ip, [r3, r4]             ; 020BAB40 04c083e7
	ldr      r1, [pc, #0x198]         ; 020BAB44 98119fe5
	ldr      r5, [sp, #0x44]          ; 020BAB48 44509de5
	str      r2, [r1, r4]             ; 020BAB4C 042081e7
	ldr      r3, [pc, #0x190]         ; 020BAB50 90319fe5
	ldr      r2, [sp, #0x48]          ; 020BAB54 48209de5
	str      r5, [r3, r4]             ; 020BAB58 045083e7
	ldr      r1, [pc, #0x188]         ; 020BAB5C 88119fe5
	ldr      r3, [pc, #0x188]         ; 020BAB60 88319fe5
	str      r2, [r1, r4]             ; 020BAB64 042081e7
	mov      r1, #0                   ; 020BAB68 0010a0e3
	str      r1, [r3, r4]             ; 020BAB6C 041083e7
	ldrh     r1, [ip]                 ; 020BAB70 b010dce1
	ldr      r2, [pc, #0x178]         ; 020BAB74 78219fe5
	mov      r7, #0                   ; 020BAB78 0070a0e3
	tst      r1, #0x30                ; 020BAB7C 300011e3
	ldrne    r1, [sp, #0x58]          ; 020BAB80 58109d15
	ldr      r6, [pc, #0x16c]         ; 020BAB84 6c619fe5
	strne    r1, [r3, r4]             ; 020BAB88 04108317
	sub      lr, lr, #0x4a            ; 020BAB8C 4ae04ee2
	ldr      r1, [pc, #0x164]         ; 020BAB90 64119fe5
	str      r7, [r2, r4]             ; 020BAB94 047082e7
	str      r7, [r1, r4]             ; 020BAB98 047081e7
	ldr      r5, [pc, #0x15c]         ; 020BAB9C 5c519fe5
	str      r7, [r6, r4]             ; 020BABA0 047086e7
	str      r7, [r5, r4]             ; 020BABA4 047085e7
	cmp      lr, #0x25                ; 020BABA8 25005ee3
	addls    pc, pc, lr, lsl #2       ; 020BABAC 0ef18f90
	b        .loc_020BAC70            ; 020BABB0 2e0000ea
.loc_020BABB4:
	b        .loc_020BAC4C            ; 020BABB4 240000ea
.loc_020BABB8:
	b        .loc_020BAC4C            ; 020BABB8 230000ea
.loc_020BABBC:
	b        .loc_020BAC4C            ; 020BABBC 220000ea
.loc_020BABC0:
	b        .loc_020BAC4C            ; 020BABC0 210000ea
.loc_020BABC4:
	b        .loc_020BAC4C            ; 020BABC4 200000ea
.loc_020BABC8:
	b        .loc_020BAC4C            ; 020BABC8 1f0000ea
.loc_020BABCC:
	b        .loc_020BAC4C            ; 020BABCC 1e0000ea
.loc_020BABD0:
	b        .loc_020BAC4C            ; 020BABD0 1d0000ea
.loc_020BABD4:
	b        .loc_020BAC4C            ; 020BABD4 1c0000ea
.loc_020BABD8:
	b        .loc_020BAC4C            ; 020BABD8 1b0000ea
.loc_020BABDC:
	b        .loc_020BAC4C            ; 020BABDC 1a0000ea
.loc_020BABE0:
	b        .loc_020BAC4C            ; 020BABE0 190000ea
.loc_020BABE4:
	b        .loc_020BAC4C            ; 020BABE4 180000ea
.loc_020BABE8:
	b        .loc_020BAC4C            ; 020BABE8 170000ea
.loc_020BABEC:
	b        .loc_020BAC4C            ; 020BABEC 160000ea
.loc_020BABF0:
	b        .loc_020BAC4C            ; 020BABF0 150000ea
.loc_020BABF4:
	b        .loc_020BAC4C            ; 020BABF4 140000ea
.loc_020BABF8:
	b        .loc_020BAC4C            ; 020BABF8 130000ea
.loc_020BABFC:
	b        .loc_020BAC4C            ; 020BABFC 120000ea
.loc_020BAC00:
	b        .loc_020BAC4C            ; 020BAC00 110000ea
.loc_020BAC04:
	b        .loc_020BAC4C            ; 020BAC04 100000ea
.loc_020BAC08:
	b        .loc_020BAC4C            ; 020BAC08 0f0000ea
.loc_020BAC0C:
	b        .loc_020BAC4C            ; 020BAC0C 0e0000ea
.loc_020BAC10:
	b        .loc_020BAC4C            ; 020BAC10 0d0000ea
.loc_020BAC14:
	b        .loc_020BAC4C            ; 020BAC14 0c0000ea
.loc_020BAC18:
	b        .loc_020BAC4C            ; 020BAC18 0b0000ea
.loc_020BAC1C:
	b        .loc_020BAC4C            ; 020BAC1C 0a0000ea
.loc_020BAC20:
	b        .loc_020BAC4C            ; 020BAC20 090000ea
.loc_020BAC24:
	b        .loc_020BAC70            ; 020BAC24 110000ea
.loc_020BAC28:
	b        .loc_020BAC70            ; 020BAC28 100000ea
.loc_020BAC2C:
	b        .loc_020BAC70            ; 020BAC2C 0f0000ea
.loc_020BAC30:
	b        .loc_020BAC70            ; 020BAC30 0e0000ea
.loc_020BAC34:
	b        .loc_020BAC70            ; 020BAC34 0d0000ea
.loc_020BAC38:
	b        .loc_020BAC70            ; 020BAC38 0c0000ea
.loc_020BAC3C:
	b        .loc_020BAC70            ; 020BAC3C 0b0000ea
.loc_020BAC40:
	b        .loc_020BAC70            ; 020BAC40 0a0000ea
.loc_020BAC44:
	b        .loc_020BAC70            ; 020BAC44 090000ea
.loc_020BAC48:
	b        .loc_020BAC68            ; 020BAC48 060000ea
.loc_020BAC4C:
	ldr      lr, [sp, #0x5c]          ; 020BAC4C 5ce09de5
	ldr      r3, [sp, #0x60]          ; 020BAC50 60309de5
	str      lr, [r2, r4]             ; 020BAC54 04e082e7
	ldr      r2, [sp, #0x64]          ; 020BAC58 64209de5
	str      r3, [r1, r4]             ; 020BAC5C 043081e7
	str      r2, [r6, r4]             ; 020BAC60 042086e7
	b        .loc_020BAC70            ; 020BAC64 010000ea
.loc_020BAC68:
	ldr      r1, [sp, #0x58]          ; 020BAC68 58109de5
	str      r1, [r3, r4]             ; 020BAC6C 041083e7
.loc_020BAC70:
	ldr      lr, [pc, #0x8c]          ; 020BAC70 8ce09fe5
	mov      r1, #0                   ; 020BAC74 0010a0e3
	ldr      r3, [pc, #0x88]          ; 020BAC78 88309fe5
	strh     r1, [lr, r4]             ; 020BAC7C b4108ee1
	strh     r1, [r3, r4]             ; 020BAC80 b41083e1
	ldrh     r1, [ip]                 ; 020BAC84 b010dce1
	tst      r1, #0x400               ; 020BAC88 010b11e3
	popeq    {r3, r4, r5, r6, r7, lr} ; 020BAC8C f840bd08
	addeq    sp, sp, #0x10            ; 020BAC90 10d08d02
	bxeq     lr                       ; 020BAC94 1eff2f01
	ldrsh    r2, [sp, #0x34]          ; 020BAC98 f423dde1
	ldrsh    r1, [sp, #0x36]          ; 020BAC9C f613dde1
	cmp      r0, #1                   ; 020BACA0 010050e3
	strh     r2, [lr, r4]             ; 020BACA4 b4208ee1
	strh     r1, [r3, r4]             ; 020BACA8 b41083e1
	ldreq    r1, [sp, #0x6c]          ; 020BACAC 6c109d05
	ldreq    r0, [pc, #0x54]          ; 020BACB0 54009f05
	streq    r1, [r0, r4]             ; 020BACB4 04108007
	pop      {r3, r4, r5, r6, r7, lr} ; 020BACB8 f840bde8
	add      sp, sp, #0x10            ; 020BACBC 10d08de2
	bx       lr                       ; 020BACC0 1eff2fe1
	.word    0x0223AEFC          ; 020BACC4
	.word    0x0223AF00          ; 020BACC8
	.word    0x0223AF04          ; 020BACCC
	.word    0x0223AF08          ; 020BACD0
	.word    0x0223AF0C          ; 020BACD4
	.word    0x0223AF10          ; 020BACD8
	.word    0x0223AF18          ; 020BACDC
	.word    0x0223AF1C          ; 020BACE0
	.word    0x0223AF20          ; 020BACE4
	.word    0x0223AF24          ; 020BACE8
	.word    0x0223AF28          ; 020BACEC
	.word    0x0223AF38          ; 020BACF0
	.word    0x0223AF3C          ; 020BACF4
	.word    0x0223AF44          ; 020BACF8
	.word    0x0223AF40          ; 020BACFC
	.word    0x0223AF48          ; 020BAD00
	.word    0x0223AF14          ; 020BAD04
	.word    0x0223AF16          ; 020BAD08
	.word    0x0223AF4C          ; 020BAD0C


Sub_020BAD10::
; Leaf function (calls nothing)
; arm at 0x020BAD10, 0x28 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 020BAD10 18109fe5
	cmp      r0, #1                   ; 020BAD14 010050e3
	str      r0, [r1]                 ; 020BAD18 000081e5
	ldreq    r0, [pc, #0x10]          ; 020BAD1C 10009f05
	ldreq    r1, [r0]                 ; 020BAD20 00109005
	biceq    r1, r1, #0x100           ; 020BAD24 011cc103
	streq    r1, [r0]                 ; 020BAD28 00108005
	bx       lr                       ; 020BAD2C 1eff2fe1
	.word    0x0223AEA4          ; 020BAD30
	.word    0x0223AEF8          ; 020BAD34


Sub_020BAD38::
; General logic (not yet identified)
; arm at 0x020BAD38, 0x78 bytes
; calls: Sub_020F32F4, Sub_020F330C, Sub_020F3330, Sub_020BB3BC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020BAD38 38402de9
	ldr      r0, [pc, #0x64]          ; 020BAD3C 64009fe5
	mov      r4, #1                   ; 020BAD40 0140a0e3
	ldr      r0, [r0]                 ; 020BAD44 000090e5
	cmp      r0, #0                   ; 020BAD48 000050e3
	moveq    r4, #0                   ; 020BAD4C 0040a003
	beq      .loc_020BADA0            ; 020BAD50 1200000a
	ldr      r5, [pc, #0x50]          ; 020BAD54 50509fe5
	ldr      r0, [r5]                 ; 020BAD58 000095e5
	tst      r0, #0x100               ; 020BAD5C 010c10e3
	bne      .loc_020BAD80            ; 020BAD60 0600001a
	bl       Sub_020F32F4             ; 020BAD64 62e100eb
	cmp      r0, #0                   ; 020BAD68 000050e3
	beq      .loc_020BAD80            ; 020BAD6C 0300000a
	bl       Sub_020F330C             ; 020BAD70 65e100eb
	ldr      r0, [r5]                 ; 020BAD74 000095e5
	orr      r0, r0, #0x100           ; 020BAD78 010c80e3
	str      r0, [r5]                 ; 020BAD7C 000085e5
.loc_020BAD80:
	ldr      r0, [pc, #0x24]          ; 020BAD80 24009fe5
	ldr      r0, [r0]                 ; 020BAD84 000090e5
	tst      r0, #0x100               ; 020BAD88 010c10e3
	beq      .loc_020BADA0            ; 020BAD8C 0300000a
	bl       Sub_020F3330             ; 020BAD90 66e100eb
	cmp      r0, #0                   ; 020BAD94 000050e3
	beq      .loc_020BADA0            ; 020BAD98 0000000a
	bl       Sub_020BB3BC             ; 020BAD9C 860100eb
.loc_020BADA0:
	mov      r0, r4                   ; 020BADA0 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020BADA4 3880bde8
	.word    0x0223AEA4          ; 020BADA8
	.word    0x0223AEF8          ; 020BADAC


Sub_020BADB0::
; Contains a loop
; arm at 0x020BADB0, 0x27C bytes
; calls: ModeChange, Thunk_0207B418, Thunk_020BB354, Sub_020BAAD0, UiScreenOpenSlot, MusicPlay
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020BADB0 f8412de9
	sub      sp, sp, #0xcc            ; 020BADB4 ccd04de2
	ldr      r3, [pc, #0x23c]         ; 020BADB8 3c329fe5
	mov      r4, #0                   ; 020BADBC 0040a0e3
	str      r4, [r3]                 ; 020BADC0 004083e5
	mov      r5, r4                   ; 020BADC4 0450a0e1
.loc_020BADC8:
	add      r2, r3, r4, lsl #1       ; 020BADC8 842083e0
	strh     r5, [r2, #0xdc]          ; 020BADCC bc5dc2e1
	add      r1, r4, #1               ; 020BADD0 011084e2
	strh     r5, [r2, #0xe0]          ; 020BADD4 b05ec2e1
	add      r2, r3, r4, lsl #2       ; 020BADD8 042183e0
	lsl      r1, r1, #0x10            ; 020BADDC 0118a0e1
	strh     r5, [r2, #0xe4]          ; 020BADE0 b45ec2e1
	asr      r4, r1, #0x10            ; 020BADE4 4148a0e1
	strh     r5, [r2, #0xe6]          ; 020BADE8 b65ec2e1
	cmp      r4, #2                   ; 020BADEC 020054e3
	blt      .loc_020BADC8            ; 020BADF0 f4ffffba
	cmp      r0, #0                   ; 020BADF4 000050e3
	bne      .loc_020BAF8C            ; 020BADF8 6300001a
	ldr      r1, [pc, #0x1f8]         ; 020BADFC f8119fe5
	mov      r0, #9                   ; 020BAE00 0900a0e3
	ldr      r2, [r1]                 ; 020BAE04 002091e5
	orr      r2, r2, #0x10            ; 020BAE08 102082e3
	str      r2, [r1]                 ; 020BAE0C 002081e5
	bl       ModeChange               ; 020BAE10 3d23ffeb
	mov      r4, #0xf                 ; 020BAE14 0f40a0e3
	mov      r0, r5                   ; 020BAE18 0500a0e1
	mov      r1, r4                   ; 020BAE1C 0410a0e1
	mov      r2, r5                   ; 020BAE20 0520a0e1
	bl       Thunk_0207B418           ; 020BAE24 7b01ffeb
	bl       Thunk_020BB354           ; 020BAE28 490100eb
	ldr      r1, [pc, #0x1cc]         ; 020BAE2C cc119fe5
	mov      r7, #2                   ; 020BAE30 0270a0e3
	strh     r5, [r1, #0x18]          ; 020BAE34 b851c1e1
	str      r7, [sp, #0x64]          ; 020BAE38 64708de5
	mov      r7, #0x14                ; 020BAE3C 1470a0e3
	str      r7, [sp, #0x74]          ; 020BAE40 74708de5
	sub      r7, r4, #0x11            ; 020BAE44 117044e2
	strh     r5, [r1, #0x1a]          ; 020BAE48 ba51c1e1
	str      r7, [r1, #0x10]          ; 020BAE4C 107081e5
	str      r7, [r1, #0x14]          ; 020BAE50 147081e5
	sub      r4, r4, #0x10            ; 020BAE54 104044e2
	strh     r4, [r1, #0x1c]          ; 020BAE58 bc41c1e1
	mov      r0, #1                   ; 020BAE5C 0100a0e3
	strh     r4, [r1, #0x1e]          ; 020BAE60 be41c1e1
	strh     r0, [r1, #0x20]          ; 020BAE64 b002c1e1
	ldr      lr, [pc, #0x194]         ; 020BAE68 94e19fe5
	strh     r0, [r1, #0x22]          ; 020BAE6C b202c1e1
	strh     r5, [r1, #0x24]          ; 020BAE70 b452c1e1
	strh     r5, [r1, #0x26]          ; 020BAE74 b652c1e1
	ldrh     r1, [lr]                 ; 020BAE78 b010dee1
	ldr      r6, [pc, #0x184]         ; 020BAE7C 84619fe5
	ldr      ip, [pc, #0x184]         ; 020BAE80 84c19fe5
	ldr      r3, [pc, #0x184]         ; 020BAE84 84319fe5
	ldr      r2, [pc, #0x184]         ; 020BAE88 84219fe5
	orr      r1, r1, #0x8000          ; 020BAE8C 021981e3
	sub      r8, sp, #0xc             ; 020BAE90 0c804de2
	str      r6, [sp, #0x7c]          ; 020BAE94 7c608de5
	add      r7, sp, #0x60            ; 020BAE98 60708de2
	mov      r6, r8                   ; 020BAE9C 0860a0e1
	str      r0, [sp, #0x60]          ; 020BAEA0 60008de5
	str      r5, [sp, #0x68]          ; 020BAEA4 68508de5
	str      r5, [sp, #0x6c]          ; 020BAEA8 6c508de5
	str      r5, [sp, #0x70]          ; 020BAEAC 70508de5
	strh     r5, [sp, #0x78]          ; 020BAEB0 b857cde1
	strh     r5, [sp, #0x7a]          ; 020BAEB4 ba57cde1
	str      lr, [sp, #0x80]          ; 020BAEB8 80e08de5
	str      ip, [sp, #0x84]          ; 020BAEBC 84c08de5
	str      r3, [sp, #0x88]          ; 020BAEC0 88308de5
	str      r2, [sp, #0x8c]          ; 020BAEC4 8c208de5
	strh     r1, [lr]                 ; 020BAEC8 b010cee1
	mov      r4, #6                   ; 020BAECC 0640a0e3
.loc_020BAED0:
	ldm      r7!, {r0, r1, r2, r3}    ; 020BAED0 0f00b7e8
	stm      r6!, {r0, r1, r2, r3}    ; 020BAED4 0f00a6e8
	subs     r4, r4, #1               ; 020BAED8 014054e2
	bne      .loc_020BAED0            ; 020BAEDC fbffff1a
	mov      r4, #0                   ; 020BAEE0 0040a0e3
	ldm      r7, {r0, r1, r2}         ; 020BAEE4 070097e8
	stm      r6, {r0, r1, r2}         ; 020BAEE8 070086e8
	mov      r0, r4                   ; 020BAEEC 0400a0e1
	ldm      r8, {r1, r2, r3}         ; 020BAEF0 0e0098e8
	bl       Sub_020BAAD0             ; 020BAEF4 f5feffeb
	ldr      r6, [pc, #0x118]         ; 020BAEF8 18619fe5
	ldr      r7, [pc, #0x118]         ; 020BAEFC 18719fe5
	ldrh     r0, [r6]                 ; 020BAF00 b000d6e1
	ldr      r3, [pc, #0x114]         ; 020BAF04 14319fe5
	ldr      r2, [pc, #0x114]         ; 020BAF08 14219fe5
	ldr      r1, [pc, #0x114]         ; 020BAF0C 14119fe5
	orr      r0, r0, #0x8000          ; 020BAF10 020980e3
	mov      r5, #2                   ; 020BAF14 0250a0e3
	mov      r8, #0x15                ; 020BAF18 1580a0e3
	sub      lr, sp, #0xc             ; 020BAF1C 0ce04de2
	str      r5, [sp, #0x64]          ; 020BAF20 64508de5
	add      ip, sp, #0x60            ; 020BAF24 60c08de2
	mov      r5, lr                   ; 020BAF28 0e50a0e1
	str      r8, [sp, #0x74]          ; 020BAF2C 74808de5
	str      r4, [sp, #0x60]          ; 020BAF30 60408de5
	str      r4, [sp, #0x68]          ; 020BAF34 68408de5
	str      r4, [sp, #0x6c]          ; 020BAF38 6c408de5
	str      r4, [sp, #0x70]          ; 020BAF3C 70408de5
	strh     r4, [sp, #0x78]          ; 020BAF40 b847cde1
	strh     r4, [sp, #0x7a]          ; 020BAF44 ba47cde1
	str      r7, [sp, #0x7c]          ; 020BAF48 7c708de5
	str      r6, [sp, #0x80]          ; 020BAF4C 80608de5
	str      r3, [sp, #0x84]          ; 020BAF50 84308de5
	str      r2, [sp, #0x88]          ; 020BAF54 88208de5
	str      r1, [sp, #0x8c]          ; 020BAF58 8c108de5
	strh     r0, [r6]                 ; 020BAF5C b000c6e1
	mov      r4, #6                   ; 020BAF60 0640a0e3
.loc_020BAF64:
	ldm      ip!, {r0, r1, r2, r3}    ; 020BAF64 0f00bce8
	stm      r5!, {r0, r1, r2, r3}    ; 020BAF68 0f00a5e8
	subs     r4, r4, #1               ; 020BAF6C 014054e2
	bne      .loc_020BAF64            ; 020BAF70 fbffff1a
	ldm      ip, {r0, r1, r2}         ; 020BAF74 07009ce8
	stm      r5, {r0, r1, r2}         ; 020BAF78 070085e8
	mov      r0, #1                   ; 020BAF7C 0100a0e3
	ldm      lr, {r1, r2, r3}         ; 020BAF80 0e009ee8
	bl       Sub_020BAAD0             ; 020BAF84 d1feffeb
	b        .loc_020BAFA8            ; 020BAF88 060000ea
.loc_020BAF8C:
	ldr      r0, [pc, #0x68]          ; 020BAF8C 68009fe5
	ldr      r0, [r0, #0x90]          ; 020BAF90 900090e5
	ldrh     r0, [r0]                 ; 020BAF94 b000d0e1
	tst      r0, #0x800               ; 020BAF98 020b10e3
	bne      .loc_020BAFA8            ; 020BAF9C 0100001a
	mov      r0, #9                   ; 020BAFA0 0900a0e3
	bl       ModeChange               ; 020BAFA4 d822ffeb
.loc_020BAFA8:
	ldr      r5, [pc, #0x4c]          ; 020BAFA8 4c509fe5
	mov      r4, #0                   ; 020BAFAC 0040a0e3
	ldr      r1, [r5, #0x18]          ; 020BAFB0 181095e5
	mov      r0, r4                   ; 020BAFB4 0400a0e1
	lsl      r1, r1, #0x10            ; 020BAFB8 0118a0e1
	asr      r1, r1, #0x10            ; 020BAFBC 4118a0e1
	bl       UiScreenOpenSlot         ; 020BAFC0 2f0000eb
	ldr      r1, [r5, #0x84]          ; 020BAFC4 841095e5
	mov      r0, #1                   ; 020BAFC8 0100a0e3
	lsl      r1, r1, #0x10            ; 020BAFCC 0118a0e1
	asr      r1, r1, #0x10            ; 020BAFD0 4118a0e1
	bl       UiScreenOpenSlot         ; 020BAFD4 2a0000eb
	ldr      r0, [r5, #0x90]          ; 020BAFD8 900095e5
	ldrh     r0, [r0]                 ; 020BAFDC b000d0e1
	tst      r0, #8                   ; 020BAFE0 080010e3
	addne    sp, sp, #0xcc            ; 020BAFE4 ccd08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 020BAFE8 f881bd18
	mov      r0, r4                   ; 020BAFEC 0400a0e1
	bl       MusicPlay                ; 020BAFF0 fa43ffeb
	add      sp, sp, #0xcc            ; 020BAFF4 ccd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020BAFF8 f881bde8
	.word    0x0223AEF8          ; 020BAFFC
	.word    0x0223AEA4          ; 020BB000
	.word    0x0223AEC4          ; 020BB004
	.word    0x0223AEB4          ; 020BB008
	.word    0x0223AEBC          ; 020BB00C
	.word    0x0223AEC0          ; 020BB010
	.word    0x0223AEC8          ; 020BB014
	.word    0x0223AEC6          ; 020BB018
	.word    0x0223AEB8          ; 020BB01C
	.word    0x0223AEBE          ; 020BB020
	.word    0x0223AEC2          ; 020BB024
	.word    0x0223AECA          ; 020BB028


Thunk_020BB02C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020BB02C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020BB02C 00c09fe5
	bx       ip                       ; 020BB030 1cff2fe1
	; func pointer -> Sub_020BB180
	.word    0x020BB180          ; 020BB034

