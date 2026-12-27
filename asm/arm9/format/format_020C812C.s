; format/format_020C812C.s  0x020C812C-0x020CC144  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


UiMsgSlotFree::
; Frees the message slot of UI entry `index` (tail call to msg_free_slot).
; arm at 0x020C812C, 0x18 bytes
; called from 44 known site(s)
	.arm
	ldr      r0, [r0, #0x8c]          ; 020C812C 8c0090e5
	; func pointer
	ldr      ip, [pc, #8]             ; 020C8130 08c09fe5
	add      r0, r0, r1, lsl #2       ; 020C8134 010180e0
	ldr      r0, [r0, #0x18c]         ; 020C8138 8c0190e5
	bx       ip                       ; 020C813C 1cff2fe1
	; func pointer -> MsgFreeSlot
	.word    0x020A5818          ; 020C8140


UiMsgSlotGetString::
; Gets string msg_id from the message slot of UI entry `index` (tail call to
; msg_get_string).
; arm at 0x020C8144, 0x1C bytes
; called from 73 known site(s)
	.arm
	ldr      r0, [r0, #0x8c]          ; 020C8144 8c0090e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020C8148 0cc09fe5
	add      r0, r0, r1, lsl #2       ; 020C814C 010180e0
	ldr      r0, [r0, #0x18c]         ; 020C8150 8c0190e5
	mov      r1, r2                   ; 020C8154 0210a0e1
	bx       ip                       ; 020C8158 1cff2fe1
	; func pointer -> MsgGetString
	.word    0x020A586C          ; 020C815C


MenuSub_020C8160::
; Contains a loop
; arm at 0x020C8160, 0x50 bytes
; calls: MenuSub_020E0F60
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C8160 f8402de9
	mov      r7, r0                   ; 020C8164 0070a0e1
	mvn      r5, #0                   ; 020C8168 0050e0e3
	mov      r4, #0                   ; 020C816C 0040a0e3
.loc_020C8170:
	lsl      r6, r4, #2               ; 020C8170 0461a0e1
	mov      r0, r6                   ; 020C8174 0600a0e1
	bl       MenuSub_020E0F60         ; 020C8178 786300eb
	cmp      r0, r7                   ; 020C817C 070050e1
	bne      .loc_020C8194            ; 020C8180 0300001a
	add      r0, r6, #1               ; 020C8184 010086e2
	bl       MenuSub_020E0F60         ; 020C8188 746300eb
	mov      r5, r0                   ; 020C818C 0050a0e1
	b        .loc_020C81A8            ; 020C8190 040000ea
.loc_020C8194:
	add      r0, r4, #1               ; 020C8194 010084e2
	lsl      r0, r0, #0x10            ; 020C8198 0008a0e1
	asr      r4, r0, #0x10            ; 020C819C 4048a0e1
	cmp      r4, #6                   ; 020C81A0 060054e3
	blt      .loc_020C8170            ; 020C81A4 f1ffffba
.loc_020C81A8:
	mov      r0, r5                   ; 020C81A8 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020C81AC f880bde8


Sub_020C81B0::
; Contains a loop
; arm at 0x020C81B0, 0x50 bytes
; calls: Sub_020E0F74
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C81B0 f8402de9
	mov      r7, r0                   ; 020C81B4 0070a0e1
	mvn      r5, #0                   ; 020C81B8 0050e0e3
	mov      r4, #0                   ; 020C81BC 0040a0e3
.loc_020C81C0:
	lsl      r6, r4, #2               ; 020C81C0 0461a0e1
	mov      r0, r6                   ; 020C81C4 0600a0e1
	bl       Sub_020E0F74             ; 020C81C8 696300eb
	cmp      r0, r7                   ; 020C81CC 070050e1
	bne      .loc_020C81E4            ; 020C81D0 0300001a
	add      r0, r6, #1               ; 020C81D4 010086e2
	bl       Sub_020E0F74             ; 020C81D8 656300eb
	mov      r5, r0                   ; 020C81DC 0050a0e1
	b        .loc_020C81F8            ; 020C81E0 040000ea
.loc_020C81E4:
	add      r0, r4, #1               ; 020C81E4 010084e2
	lsl      r0, r0, #0x10            ; 020C81E8 0008a0e1
	asr      r4, r0, #0x10            ; 020C81EC 4048a0e1
	cmp      r4, #3                   ; 020C81F0 030054e3
	blt      .loc_020C81C0            ; 020C81F4 f1ffffba
.loc_020C81F8:
	mov      r0, r5                   ; 020C81F8 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020C81FC f880bde8


Sub_020C8200::
; Contains a loop
; arm at 0x020C8200, 0x50 bytes
; calls: Sub_020E0F88
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C8200 f8402de9
	mov      r7, r0                   ; 020C8204 0070a0e1
	mvn      r5, #0                   ; 020C8208 0050e0e3
	mov      r4, #0                   ; 020C820C 0040a0e3
.loc_020C8210:
	lsl      r6, r4, #2               ; 020C8210 0461a0e1
	mov      r0, r6                   ; 020C8214 0600a0e1
	bl       Sub_020E0F88             ; 020C8218 5a6300eb
	cmp      r0, r7                   ; 020C821C 070050e1
	bne      .loc_020C8234            ; 020C8220 0300001a
	add      r0, r6, #1               ; 020C8224 010086e2
	bl       Sub_020E0F88             ; 020C8228 566300eb
	mov      r5, r0                   ; 020C822C 0050a0e1
	b        .loc_020C8248            ; 020C8230 040000ea
.loc_020C8234:
	add      r0, r4, #1               ; 020C8234 010084e2
	lsl      r0, r0, #0x10            ; 020C8238 0008a0e1
	asr      r4, r0, #0x10            ; 020C823C 4048a0e1
	cmp      r4, #0xc                 ; 020C8240 0c0054e3
	blt      .loc_020C8210            ; 020C8244 f1ffffba
.loc_020C8248:
	mov      r0, r5                   ; 020C8248 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020C824C f880bde8


UiFade::
; General logic (not yet identified)
; arm at 0x020C8250, 0x94 bytes
; calls: UiScreenGetTask, ScreenEffectStart
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020C8250 f0412de9
	mov      r4, r1                   ; 020C8254 0140a0e1
	mov      r7, r2                   ; 020C8258 0270a0e1
	mov      r8, r3                   ; 020C825C 0380a0e1
	bl       UiScreenGetTask          ; 020C8260 10ceffeb
	movs     r5, r0                   ; 020C8264 0050b0e1
	popeq    {r4, r5, r6, r7, r8, pc} ; 020C8268 f081bd08
	mov      r6, #4                   ; 020C826C 0460a0e3
	sub      r0, r6, #5               ; 020C8270 050046e2
	cmp      r7, r0                   ; 020C8274 000057e1
	movne    r6, r7                   ; 020C8278 0760a011
	mov      r7, #4                   ; 020C827C 0470a0e3
	sub      r0, r7, #5               ; 020C8280 050047e2
	cmp      r8, r0                   ; 020C8284 000058e1
	movne    r7, r8                   ; 020C8288 0870a011
	cmp      r4, #0                   ; 020C828C 000054e3
	bne      .loc_020C82B8            ; 020C8290 0800001a
	mov      r1, #0                   ; 020C8294 0010a0e3
	ldr      r0, [r5, #0x20]          ; 020C8298 200095e5
	mov      r2, r1                   ; 020C829C 0120a0e1
	mov      r3, r6                   ; 020C82A0 0630a0e1
	bl       ScreenEffectStart        ; 020C82A4 50c5feeb
	ldr      r0, [r5, #0x8c]          ; 020C82A8 8c0095e5
	add      r0, r0, #0x200           ; 020C82AC 020c80e2
	strh     r6, [r0, #0x16]          ; 020C82B0 b661c0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020C82B4 f081bde8
.loc_020C82B8:
	cmp      r4, #1                   ; 020C82B8 010054e3
	popne    {r4, r5, r6, r7, r8, pc} ; 020C82BC f081bd18
	ldr      r0, [r5, #0x20]          ; 020C82C0 200095e5
	mov      r3, r7                   ; 020C82C4 0730a0e1
	mov      r1, #1                   ; 020C82C8 0110a0e3
	mov      r2, #0                   ; 020C82CC 0020a0e3
	bl       ScreenEffectStart        ; 020C82D0 45c5feeb
	ldr      r0, [r5, #0x8c]          ; 020C82D4 8c0095e5
	add      r0, r0, #0x200           ; 020C82D8 020c80e2
	strh     r7, [r0, #0x16]          ; 020C82DC b671c0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020C82E0 f081bde8


UiSub_020C82E4::
; Leaf function (calls nothing)
; arm at 0x020C82E4, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 020C82E4 0010a0e3
	sub      r2, r1, #1               ; 020C82E8 012041e2
	; func pointer
	ldr      ip, [pc, #4]             ; 020C82EC 04c09fe5
	mov      r3, r2                   ; 020C82F0 0230a0e1
	bx       ip                       ; 020C82F4 1cff2fe1
	; func pointer -> UiFade
	.word    0x020C8250          ; 020C82F8


UiFadeOutDisplay::
; Leaf function (calls nothing)
; arm at 0x020C82FC, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #1                   ; 020C82FC 0110a0e3
	sub      r2, r1, #2               ; 020C8300 022041e2
	; func pointer
	ldr      ip, [pc, #4]             ; 020C8304 04c09fe5
	mov      r3, r2                   ; 020C8308 0230a0e1
	bx       ip                       ; 020C830C 1cff2fe1
	; func pointer -> UiFade
	.word    0x020C8250          ; 020C8310


UiFadeOut::
; Fades both displays out; the caller then sets the next screen (work area
; +0x1D8).
; arm at 0x020C8314, 0x18 bytes
; calls: UiFadeOutDisplay
; called from 44 known site(s)
	.arm
	push     {r3, lr}                 ; 020C8314 08402de9
	mov      r0, #0                   ; 020C8318 0000a0e3
	bl       UiFadeOutDisplay         ; 020C831C f6ffffeb
	mov      r0, #1                   ; 020C8320 0100a0e3
	bl       UiFadeOutDisplay         ; 020C8324 f4ffffeb
	pop      {r3, pc}                 ; 020C8328 0880bde8


UiFadeIn::
; General logic (not yet identified)
; arm at 0x020C832C, 0x3C bytes
; calls: UiFade
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020C832C 70402de9
	mov      r6, #1                   ; 020C8330 0160a0e3
	sub      r5, r6, #2               ; 020C8334 025046e2
	mov      r4, #0xf                 ; 020C8338 0f40a0e3
	mov      r1, r6                   ; 020C833C 0610a0e1
	mov      r2, r5                   ; 020C8340 0520a0e1
	mov      r3, r4                   ; 020C8344 0430a0e1
	mov      r0, #0                   ; 020C8348 0000a0e3
	bl       UiFade                   ; 020C834C bfffffeb
	mov      r0, r6                   ; 020C8350 0600a0e1
	mov      r1, r6                   ; 020C8354 0610a0e1
	mov      r2, r5                   ; 020C8358 0520a0e1
	mov      r3, r4                   ; 020C835C 0430a0e1
	bl       UiFade                   ; 020C8360 baffffeb
	pop      {r4, r5, r6, pc}         ; 020C8364 7080bde8


UiGetParty::
; Contains a loop
; arm at 0x020C8368, 0x70 bytes
; calls: PartyNext, PartyGetUid, SaveDigimonFindSlot, SaveDigimonGet
; called from 8 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C8368 f8402de9
	mov      r7, r0                   ; 020C836C 0070a0e1
	mov      r0, #0                   ; 020C8370 0000a0e3
	mov      r6, r0                   ; 020C8374 0060a0e1
.loc_020C8378:
	str      r6, [r7, r0, lsl #2]     ; 020C8378 006187e7
	add      r0, r0, #1               ; 020C837C 010080e2
	cmp      r0, #6                   ; 020C8380 060050e3
	blt      .loc_020C8378            ; 020C8384 fbffffba
	mvn      r4, #0                   ; 020C8388 0040e0e3
	mov      r0, r4                   ; 020C838C 0400a0e1
	bl       PartyNext                ; 020C8390 fd97ffeb
	mov      r5, r0                   ; 020C8394 0050a0e1
	cmp      r5, r4                   ; 020C8398 040055e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 020C839C f880bd08
.loc_020C83A0:
	cmp      r6, #6                   ; 020C83A0 060056e3
	popge    {r3, r4, r5, r6, r7, pc} ; 020C83A4 f880bda8
	mov      r0, r5                   ; 020C83A8 0500a0e1
	bl       PartyGetUid              ; 020C83AC ee97ffeb
	bl       SaveDigimonFindSlot      ; 020C83B0 9296ffeb
	bl       SaveDigimonGet           ; 020C83B4 aa96ffeb
	str      r0, [r7, r6, lsl #2]     ; 020C83B8 060187e7
	mov      r0, r5                   ; 020C83BC 0500a0e1
	add      r6, r6, #1               ; 020C83C0 016086e2
	bl       PartyNext                ; 020C83C4 f097ffeb
	mov      r5, r0                   ; 020C83C8 0050a0e1
	cmp      r5, r4                   ; 020C83CC 040055e1
	bne      .loc_020C83A0            ; 020C83D0 f2ffff1a
	pop      {r3, r4, r5, r6, r7, pc} ; 020C83D4 f880bde8


MenuSub_020C83D8::
; Contains a loop
; arm at 0x020C83D8, 0xC0 bytes
; calls: MenuSub_020E0F9C, Sub_020B8D48
; called from 16 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C83D8 f84f2de9
	sub      sp, sp, #0x10            ; 020C83DC 10d04de2
	lsl      r4, r1, #1               ; 020C83E0 8140a0e1
	add      r1, r4, #1               ; 020C83E4 011084e2
	; ptr 0x0213F8AC
	ldr      r3, [pc, #0xa4]          ; 020C83E8 a4309fe5
	lsl      r1, r1, #1               ; 020C83EC 8110a0e1
	ldrsh    r8, [r3, r1]             ; 020C83F0 f18093e1
	lsl      r1, r4, #1               ; 020C83F4 8410a0e1
	mov      sl, r0                   ; 020C83F8 00a0a0e1
	mov      fp, r2                   ; 020C83FC 02b0a0e1
	cmp      r8, #0                   ; 020C8400 000058e3
	ldrsh    sb, [r3, r1]             ; 020C8404 f19093e1
	mov      r7, #0                   ; 020C8408 0070a0e3
	ble      .loc_020C8478            ; 020C840C 190000da
	add      r4, sp, #8               ; 020C8410 08408de2
.loc_020C8414:
	mov      r6, #0                   ; 020C8414 0060a0e3
	add      r5, r7, sb               ; 020C8418 095087e0
.loc_020C841C:
	add      r0, r6, r5, lsl #2       ; 020C841C 050186e0
	bl       MenuSub_020E0F9C         ; 020C8420 dd6200eb
	add      r1, r6, #1               ; 020C8424 011086e2
	lsl      r2, r6, #1               ; 020C8428 8620a0e1
	lsl      r1, r1, #0x10            ; 020C842C 0118a0e1
	asr      r6, r1, #0x10            ; 020C8430 4168a0e1
	strh     r0, [r4, r2]             ; 020C8434 b20084e1
	cmp      r6, #4                   ; 020C8438 040056e3
	blt      .loc_020C841C            ; 020C843C f6ffffba
	ldrsh    r1, [sp, #0xa]           ; 020C8440 fa10dde1
	ldrsh    r0, [sp, #0xc]           ; 020C8444 fc00dde1
	ldrsh    r2, [sp, #0xe]           ; 020C8448 fe20dde1
	str      r1, [sp]                 ; 020C844C 00108de5
	str      r0, [sp, #4]             ; 020C8450 04008de5
	ldrsh    r3, [sp, #8]             ; 020C8454 f830dde1
	ldr      r0, [sl, #0x20]          ; 020C8458 20009ae5
	mov      r1, fp                   ; 020C845C 0b10a0e1
	bl       Sub_020B8D48             ; 020C8460 38c2ffeb
	add      r0, r7, #1               ; 020C8464 010087e2
	lsl      r0, r0, #0x10            ; 020C8468 0008a0e1
	cmp      r8, r0, asr #16          ; 020C846C 400858e1
	asr      r7, r0, #0x10            ; 020C8470 4078a0e1
	bgt      .loc_020C8414            ; 020C8474 e6ffffca
.loc_020C8478:
	ldrsh    r1, [sp, #0xe]           ; 020C8478 fe10dde1
	sub      r0, r8, #1               ; 020C847C 010048e2
	sub      r0, r1, r0               ; 020C8480 000041e0
	lsl      r0, r0, #0x10            ; 020C8484 0008a0e1
	asr      r0, r0, #0x10            ; 020C8488 4008a0e1
	add      sp, sp, #0x10            ; 020C848C 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C8490 f88fbde8
	.word    0x0213F8AC          ; 020C8494


MenuSub_020C8498::
; Uses multiply instructions
; Contains a loop
; arm at 0x020C8498, 0xF8 bytes
; calls: HeapAlloc, AllocCountInc, DexGetScanRate, SpeciesGetInfo, MsgGetStringBank7, Sub_020E9CAC, Sub_020AD5C8, Sub_020AD60C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C8498 f84f2de9
	ldr      r1, [pc, #0xe0]          ; 020C849C e0109fe5
	mov      r4, r0                   ; 020C84A0 0040a0e1
	ldr      r0, [r1]                 ; 020C84A4 000091e5
	ldr      r1, [pc, #0xd8]          ; 020C84A8 d8109fe5
	mov      r2, #4                   ; 020C84AC 0420a0e3
	bl       HeapAlloc                ; 020C84B0 8580fdeb
	movs     r8, r0                   ; 020C84B4 0080b0e1
	beq      .loc_020C84C0            ; 020C84B8 0000000a
	bl       AllocCountInc            ; 020C84BC 15c7feeb
.loc_020C84C0:
	ldr      r0, [r4, #0x8c]          ; 020C84C0 8c0094e5
	mov      r7, #0                   ; 020C84C4 0070a0e3
	str      r8, [r0, #0x1c8]         ; 020C84C8 c88180e5
	mov      r6, r7                   ; 020C84CC 0760a0e1
	mvn      r4, #0                   ; 020C84D0 0040e0e3
	mov      fp, #0x12                ; 020C84D4 12b0a0e3
.loc_020C84D8:
	smulbb   r1, r7, fp               ; 020C84D8 870b61e1
	add      sl, r7, #0x36            ; 020C84DC 36a087e2
	mov      r0, sl                   ; 020C84E0 0a00a0e1
	strh     sl, [r8, r1]             ; 020C84E4 b1a088e1
	add      sb, r8, r1               ; 020C84E8 019088e0
	bl       DexGetScanRate           ; 020C84EC 8598ffeb
	strh     r0, [sb, #2]             ; 020C84F0 b200c9e1
	mov      r0, sl                   ; 020C84F4 0a00a0e1
	bl       SpeciesGetInfo           ; 020C84F8 b690ffeb
	ldr      r1, [r0]                 ; 020C84FC 001090e5
	ldrsb    r1, [r1, #3]             ; 020C8500 d310d1e1
	strh     r1, [sb, #6]             ; 020C8504 b610c9e1
	strh     r6, [sb, #4]             ; 020C8508 b460c9e1
	ldr      r0, [r0, #4]             ; 020C850C 040090e5
	ldrsh    r0, [r0, #0xe]           ; 020C8510 fe00d0e1
	bl       MsgGetStringBank7        ; 020C8514 d6f700eb
	add      r1, sb, #8               ; 020C8518 081089e2
	mov      r2, #0xa                 ; 020C851C 0a20a0e3
	bl       Sub_020E9CAC             ; 020C8520 e18500eb
	mov      r0, sl                   ; 020C8524 0a00a0e1
	bl       Sub_020AD5C8             ; 020C8528 2694ffeb
	mov      r5, r0                   ; 020C852C 0050a0e1
	mov      r0, sl                   ; 020C8530 0a00a0e1
	bl       Sub_020AD60C             ; 020C8534 3494ffeb
	cmp      r5, #0                   ; 020C8538 000055e3
	beq      .loc_020C8568            ; 020C853C 0900000a
	cmp      r5, r4                   ; 020C8540 040055e1
	cmpne    r0, r4                   ; 020C8544 04005011
	ldrheq   r0, [sb, #4]             ; 020C8548 b400d901
	orreq    r0, r0, #1               ; 020C854C 01008003
	strheq   r0, [sb, #4]             ; 020C8550 b400c901
	beq      .loc_020C8568            ; 020C8554 0300000a
	cmp      r5, r0                   ; 020C8558 000055e1
	ldrhne   r0, [sb, #4]             ; 020C855C b400d911
	orrne    r0, r0, #1               ; 020C8560 01008013
	strhne   r0, [sb, #4]             ; 020C8564 b400c911
.loc_020C8568:
	add      r0, r7, #1               ; 020C8568 010087e2
	lsl      r1, r0, #0x10            ; 020C856C 0018a0e1
	ldr      r0, [pc, #0x14]          ; 020C8570 14009fe5
	asr      r7, r1, #0x10            ; 020C8574 4178a0e1
	cmp      r0, r1, asr #16          ; 020C8578 410850e1
	bgt      .loc_020C84D8            ; 020C857C d5ffffca
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C8580 f88fbde8
	.word    0x02173614          ; 020C8584
	.word    0x00001614          ; 020C8588
	.word    0x0000013A          ; 020C858C


Sub_020C8590::
; Contains a loop
; arm at 0x020C8590, 0x6C bytes
; calls: Sub_020E0FB0
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020C8590 f0412de9
	mov      r7, r1                   ; 020C8594 0170a0e1
	mov      r4, #0                   ; 020C8598 0040a0e3
	mov      r8, r0                   ; 020C859C 0080a0e1
	strh     r4, [r7]                 ; 020C85A0 b040c7e1
	strh     r4, [r7, #2]             ; 020C85A4 b240c7e1
	mvn      r5, #0                   ; 020C85A8 0050e0e3
.loc_020C85AC:
	lsl      r6, r4, #2               ; 020C85AC 0461a0e1
	mov      r0, r6                   ; 020C85B0 0600a0e1
	bl       Sub_020E0FB0             ; 020C85B4 7d6200eb
	cmp      r0, r8                   ; 020C85B8 080050e1
	bne      .loc_020C85E0            ; 020C85BC 0700001a
	add      r0, r6, #1               ; 020C85C0 010086e2
	bl       Sub_020E0FB0             ; 020C85C4 796200eb
	strh     r0, [r7]                 ; 020C85C8 b000c7e1
	add      r0, r6, #2               ; 020C85CC 020086e2
	bl       Sub_020E0FB0             ; 020C85D0 766200eb
	strh     r0, [r7, #2]             ; 020C85D4 b200c7e1
	mov      r5, #0                   ; 020C85D8 0050a0e3
	b        .loc_020C85F4            ; 020C85DC 040000ea
.loc_020C85E0:
	add      r0, r4, #1               ; 020C85E0 010084e2
	lsl      r0, r0, #0x10            ; 020C85E4 0008a0e1
	asr      r4, r0, #0x10            ; 020C85E8 4048a0e1
	cmp      r4, #0x28                ; 020C85EC 280054e3
	blt      .loc_020C85AC            ; 020C85F0 edffffba
.loc_020C85F4:
	mov      r0, r5                   ; 020C85F4 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020C85F8 f081bde8


Sub_020C85FC::
; Leaf function (calls nothing)
; arm at 0x020C85FC, 0x24 bytes
; called from 2 known site(s)
	.arm
	ldrsh    r1, [r1]                 ; 020C85FC f010d1e1
	ldrsh    r0, [r0]                 ; 020C8600 f000d0e1
	cmp      r0, r1                   ; 020C8604 010050e1
	movgt    r0, #1                   ; 020C8608 0100a0c3
	bxgt     lr                       ; 020C860C 1eff2fc1
	movlt    r0, #1                   ; 020C8610 0100a0b3
	movge    r0, #0                   ; 020C8614 0000a0a3
	rsb      r0, r0, #0               ; 020C8618 000060e2
	bx       lr                       ; 020C861C 1eff2fe1


Sub_020C8620::
; General logic (not yet identified)
; arm at 0x020C8620, 0x28 bytes
; calls: Sub_020C85FC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020C8620 08402de9
	ldrsh    r3, [r1, #2]             ; 020C8624 f230d1e1
	ldrsh    r2, [r0, #2]             ; 020C8628 f220d0e1
	cmp      r2, r3                   ; 020C862C 030052e1
	movlt    r0, #1                   ; 020C8630 0100a0b3
	poplt    {r3, pc}                 ; 020C8634 0880bdb8
	mvngt    r0, #0                   ; 020C8638 0000e0c3
	popgt    {r3, pc}                 ; 020C863C 0880bdc8
	bl       Sub_020C85FC             ; 020C8640 edffffeb
	pop      {r3, pc}                 ; 020C8644 0880bde8


Sub_020C8648::
; General logic (not yet identified)
; arm at 0x020C8648, 0x28 bytes
; calls: Sub_020C85FC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020C8648 08402de9
	ldrsh    r3, [r1, #6]             ; 020C864C f630d1e1
	ldrsh    r2, [r0, #6]             ; 020C8650 f620d0e1
	cmp      r2, r3                   ; 020C8654 030052e1
	movgt    r0, #1                   ; 020C8658 0100a0c3
	popgt    {r3, pc}                 ; 020C865C 0880bdc8
	mvnlt    r0, #0                   ; 020C8660 0000e0b3
	poplt    {r3, pc}                 ; 020C8664 0880bdb8
	bl       Sub_020C85FC             ; 020C8668 e3ffffeb
	pop      {r3, pc}                 ; 020C866C 0880bde8


Sub_020C8670::
; Leaf function (calls nothing)
; arm at 0x020C8670, 0x14 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 020C8670 08c09fe5
	add      r0, r0, #8               ; 020C8674 080080e2
	add      r1, r1, #8               ; 020C8678 081081e2
	bx       ip                       ; 020C867C 1cff2fe1
	; func pointer -> Strlen_020CABAC
	.word    0x020CABAC          ; 020C8680


Sub_020C8684::
; General logic (not yet identified)
; arm at 0x020C8684, 0x100 bytes
; calls: HeapAlloc, AllocCountInc, Sub_0201A5E8, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C8684 f8402de9
	mov      r6, r1                   ; 020C8688 0160a0e1
	mov      r1, r6                   ; 020C868C 0610a0e1
	mov      r7, r0                   ; 020C8690 0070a0e1
	mov      r5, r2                   ; 020C8694 0250a0e1
	clz      r1, r1                   ; 020C8698 111f6fe1
	rsb      r0, r1, #0x1f            ; 020C869C 1f0061e2
	cmp      r0, #0                   ; 020C86A0 000050e3
	bgt      .loc_020C86B0            ; 020C86A4 010000ca
	mov      r1, #4                   ; 020C86A8 0410a0e3
	b        .loc_020C86C8            ; 020C86AC 050000ea
.loc_020C86B0:
	mov      r0, r6                   ; 020C86B0 0600a0e1
	clz      r0, r0                   ; 020C86B4 100f6fe1
	rsb      r0, r0, #0x1f            ; 020C86B8 1f0060e2
	add      r0, r0, #1               ; 020C86BC 010080e2
	lsl      r0, r0, #2               ; 020C86C0 0001a0e1
	lsl      r1, r0, #1               ; 020C86C4 8010a0e1
.loc_020C86C8:
	ldr      r0, [pc, #0xa0]          ; 020C86C8 a0009fe5
	mov      r2, #4                   ; 020C86CC 0420a0e3
	ldr      r0, [r0]                 ; 020C86D0 000090e5
	bl       HeapAlloc                ; 020C86D4 fc7ffdeb
	movs     r4, r0                   ; 020C86D8 0040b0e1
	beq      .loc_020C86E4            ; 020C86DC 0000000a
	bl       AllocCountInc            ; 020C86E0 8cc6feeb
.loc_020C86E4:
	cmp      r5, #0                   ; 020C86E4 000055e3
	bne      .loc_020C86FC            ; 020C86E8 0300001a
	str      r4, [sp]                 ; 020C86EC 00408de5
	ldr      r0, [r7, #0x8c]          ; 020C86F0 8c0097e5
	; func pointer
	ldr      r3, [pc, #0x78]          ; 020C86F4 78309fe5
	b        .loc_020C8740            ; 020C86F8 100000ea
.loc_020C86FC:
	cmp      r5, #3                   ; 020C86FC 030055e3
	bne      .loc_020C8714            ; 020C8700 0300001a
	str      r4, [sp]                 ; 020C8704 00408de5
	ldr      r0, [r7, #0x8c]          ; 020C8708 8c0097e5
	; func pointer
	ldr      r3, [pc, #0x64]          ; 020C870C 64309fe5
	b        .loc_020C8740            ; 020C8710 0a0000ea
.loc_020C8714:
	cmp      r5, #2                   ; 020C8714 020055e3
	bne      .loc_020C872C            ; 020C8718 0300001a
	str      r4, [sp]                 ; 020C871C 00408de5
	ldr      r0, [r7, #0x8c]          ; 020C8720 8c0097e5
	; func pointer
	ldr      r3, [pc, #0x50]          ; 020C8724 50309fe5
	b        .loc_020C8740            ; 020C8728 040000ea
.loc_020C872C:
	cmp      r5, #1                   ; 020C872C 010055e3
	bne      .loc_020C8750            ; 020C8730 0600001a
	str      r4, [sp]                 ; 020C8734 00408de5
	ldr      r0, [r7, #0x8c]          ; 020C8738 8c0097e5
	; func pointer
	ldr      r3, [pc, #0x3c]          ; 020C873C 3c309fe5
.loc_020C8740:
	ldr      r0, [r0, #0x1c8]         ; 020C8740 c80190e5
	mov      r1, r6                   ; 020C8744 0610a0e1
	mov      r2, #0x12                ; 020C8748 1220a0e3
	bl       Sub_0201A5E8             ; 020C874C a547fdeb
.loc_020C8750:
	cmp      r4, #0                   ; 020C8750 000054e3
	beq      .loc_020C875C            ; 020C8754 0000000a
	bl       AllocCountDec            ; 020C8758 74c6feeb
.loc_020C875C:
	ldr      r0, [pc, #0xc]           ; 020C875C 0c009fe5
	mov      r1, r4                   ; 020C8760 0410a0e1
	ldr      r0, [r0]                 ; 020C8764 000090e5
	bl       HeapFree                 ; 020C8768 e37ffdeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020C876C f880bde8
	.word    0x02173614          ; 020C8770
	; func pointer -> Sub_020C85FC
	.word    0x020C85FC          ; 020C8774
	; func pointer -> Sub_020C8620
	.word    0x020C8620          ; 020C8778
	; func pointer -> Sub_020C8648
	.word    0x020C8648          ; 020C877C
	; func pointer -> Sub_020C8670
	.word    0x020C8670          ; 020C8780


MenuSub_020C8784::
; Leaf function (calls nothing)
; arm at 0x020C8784, 0x18 bytes
; called from 2 known site(s)
	.arm
	mov      r2, r1                   ; 020C8784 0120a0e1
	ldr      r1, [pc, #4]             ; 020C8788 04109fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 020C878C 04c09fe5
	bx       ip                       ; 020C8790 1cff2fe1
	.word    0x0000013A          ; 020C8794
	; func pointer -> Sub_020C8684
	.word    0x020C8684          ; 020C8798


MenuSub_020C879C::
; General logic (not yet identified)
; arm at 0x020C879C, 0x38 bytes
; calls: HeapAlloc, AllocCountInc
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C879C 38402de9
	ldr      r1, [pc, #0x28]          ; 020C87A0 28109fe5
	mov      r5, r0                   ; 020C87A4 0050a0e1
	ldr      r0, [r1]                 ; 020C87A8 000091e5
	mov      r1, #0x8c                ; 020C87AC 8c10a0e3
	mov      r2, #4                   ; 020C87B0 0420a0e3
	bl       HeapAlloc                ; 020C87B4 c47ffdeb
	movs     r4, r0                   ; 020C87B8 0040b0e1
	beq      .loc_020C87C4            ; 020C87BC 0000000a
	bl       AllocCountInc            ; 020C87C0 54c6feeb
.loc_020C87C4:
	ldr      r0, [r5, #0x8c]          ; 020C87C4 8c0095e5
	str      r4, [r0, #0x224]         ; 020C87C8 244280e5
	pop      {r3, r4, r5, pc}         ; 020C87CC 3880bde8
	.word    0x02173614          ; 020C87D0


MenuSub_020C87D4::
; General logic (not yet identified)
; arm at 0x020C87D4, 0x38 bytes
; calls: HeapAlloc, AllocCountInc
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C87D4 38402de9
	ldr      r1, [pc, #0x28]          ; 020C87D8 28109fe5
	mov      r5, r0                   ; 020C87DC 0050a0e1
	ldr      r0, [r1]                 ; 020C87E0 000091e5
	mov      r1, #0x200               ; 020C87E4 021ca0e3
	mov      r2, #4                   ; 020C87E8 0420a0e3
	bl       HeapAlloc                ; 020C87EC b67ffdeb
	movs     r4, r0                   ; 020C87F0 0040b0e1
	beq      .loc_020C87FC            ; 020C87F4 0000000a
	bl       AllocCountInc            ; 020C87F8 46c6feeb
.loc_020C87FC:
	ldr      r0, [r5, #0x8c]          ; 020C87FC 8c0095e5
	str      r4, [r0, #0x224]         ; 020C8800 244280e5
	pop      {r3, r4, r5, pc}         ; 020C8804 3880bde8
	.word    0x02173614          ; 020C8808


MenuSub_020C880C::
; General logic (not yet identified)
; arm at 0x020C880C, 0x38 bytes
; calls: SpeciesGetInfo
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020C880C 08402de9
	cmp      r0, #0                   ; 020C8810 000050e3
	moveq    r0, #0                   ; 020C8814 0000a003
	popeq    {r3, pc}                 ; 020C8818 0880bd08
	ldrsh    r0, [r0, #0xc]           ; 020C881C fc00d0e1
	bl       SpeciesGetInfo           ; 020C8820 ec8fffeb
	ldr      r0, [r0]                 ; 020C8824 000090e5
	ldrsb    r0, [r0, #4]             ; 020C8828 d400d0e1
	cmp      r0, #0x20                ; 020C882C 200050e3
	moveq    r0, #1                   ; 020C8830 0100a003
	movne    r0, #0                   ; 020C8834 0000a013
	lsl      r0, r0, #0x10            ; 020C8838 0008a0e1
	asr      r0, r0, #0x10            ; 020C883C 4008a0e1
	pop      {r3, pc}                 ; 020C8840 0880bde8


MenuSub_020C8844::
; Contains a loop
; arm at 0x020C8844, 0x70 bytes
; calls: SpeciesGetInfo, ItemGetRecord
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C8844 f8402de9
	bl       SpeciesGetInfo           ; 020C8848 e28fffeb
	movs     r4, r0                   ; 020C884C 0040b0e1
	ldrne    r0, [r4]                 ; 020C8850 00009415
	cmpne    r0, #0                   ; 020C8854 00005013
	beq      .loc_020C88AC            ; 020C8858 1300000a
	mov      r6, #0                   ; 020C885C 0060a0e3
	mvn      r5, #0                   ; 020C8860 0050e0e3
.loc_020C8864:
	ldr      r0, [r4]                 ; 020C8864 000094e5
	add      r0, r0, r6, lsl #1       ; 020C8868 860080e0
	ldrsh    r7, [r0, #0x26]          ; 020C886C f672d0e1
	cmp      r7, r5                   ; 020C8870 050057e1
	beq      .loc_020C8898            ; 020C8874 0700000a
	mov      r0, r7                   ; 020C8878 0700a0e1
	bl       ItemGetRecord            ; 020C887C 1890ffeb
	cmp      r0, #0                   ; 020C8880 000050e3
	beq      .loc_020C8898            ; 020C8884 0300000a
	ldrsb    r0, [r0]                 ; 020C8888 d000d0e1
	cmp      r0, #4                   ; 020C888C 040050e3
	moveq    r0, r7                   ; 020C8890 0700a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 020C8894 f880bd08
.loc_020C8898:
	add      r0, r6, #1               ; 020C8898 010086e2
	lsl      r0, r0, #0x10            ; 020C889C 0008a0e1
	asr      r6, r0, #0x10            ; 020C88A0 4068a0e1
	cmp      r6, #2                   ; 020C88A4 020056e3
	blt      .loc_020C8864            ; 020C88A8 edffffba
.loc_020C88AC:
	mvn      r0, #0                   ; 020C88AC 0000e0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020C88B0 f880bde8


Sub_020C88B4::
; Contains a loop
; arm at 0x020C88B4, 0x9C bytes
; calls: Sub_020E0FC4, Sub_020E0FD8
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C88B4 f8402de9
	mov      r4, r1                   ; 020C88B8 0140a0e1
	cmp      r0, #0                   ; 020C88BC 000050e3
	mvn      r6, #0                   ; 020C88C0 0060e0e3
	bne      .loc_020C8908            ; 020C88C4 0f00001a
	mov      r5, #0                   ; 020C88C8 0050a0e3
.loc_020C88CC:
	lsl      r7, r5, #2               ; 020C88CC 0571a0e1
	mov      r0, r7                   ; 020C88D0 0700a0e1
	bl       Sub_020E0FC4             ; 020C88D4 ba6100eb
	cmp      r0, r4                   ; 020C88D8 040050e1
	bne      .loc_020C88F0            ; 020C88DC 0300001a
	add      r0, r7, #1               ; 020C88E0 010087e2
	bl       Sub_020E0FC4             ; 020C88E4 b66100eb
.loc_020C88E8:
	mov      r6, r0                   ; 020C88E8 0060a0e1
	b        .loc_020C8948            ; 020C88EC 150000ea
.loc_020C88F0:
	add      r0, r5, #1               ; 020C88F0 010085e2
	lsl      r0, r0, #0x10            ; 020C88F4 0008a0e1
	asr      r5, r0, #0x10            ; 020C88F8 4058a0e1
	cmp      r5, #9                   ; 020C88FC 090055e3
	blt      .loc_020C88CC            ; 020C8900 f1ffffba
	b        .loc_020C8948            ; 020C8904 0f0000ea
.loc_020C8908:
	cmp      r0, #1                   ; 020C8908 010050e3
	bne      .loc_020C8948            ; 020C890C 0d00001a
	mov      r7, #0                   ; 020C8910 0070a0e3
.loc_020C8914:
	lsl      r5, r7, #2               ; 020C8914 0751a0e1
	mov      r0, r5                   ; 020C8918 0500a0e1
	bl       Sub_020E0FD8             ; 020C891C ad6100eb
	cmp      r0, r4                   ; 020C8920 040050e1
	bne      .loc_020C8934            ; 020C8924 0200001a
	add      r0, r5, #1               ; 020C8928 010085e2
	bl       Sub_020E0FD8             ; 020C892C a96100eb
	b        .loc_020C88E8            ; 020C8930 ecffffea
.loc_020C8934:
	add      r0, r7, #1               ; 020C8934 010087e2
	lsl      r0, r0, #0x10            ; 020C8938 0008a0e1
	asr      r7, r0, #0x10            ; 020C893C 4078a0e1
	cmp      r7, #9                   ; 020C8940 090057e3
	blt      .loc_020C8914            ; 020C8944 f2ffffba
.loc_020C8948:
	mov      r0, r6                   ; 020C8948 0600a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020C894C f880bde8


Sub_020C8950::
; Contains a loop
; arm at 0x020C8950, 0x64 bytes
; calls: Sub_020E0FEC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020C8950 f0412de9
	mov      r8, r0                   ; 020C8954 0080a0e1
	mov      r7, r1                   ; 020C8958 0170a0e1
	mvn      r5, #0                   ; 020C895C 0050e0e3
	mov      r4, #0                   ; 020C8960 0040a0e3
.loc_020C8964:
	lsl      r6, r4, #2               ; 020C8964 0461a0e1
	mov      r0, r6                   ; 020C8968 0600a0e1
	bl       Sub_020E0FEC             ; 020C896C 9e6100eb
	cmp      r0, r8                   ; 020C8970 080050e1
	bne      .loc_020C8998            ; 020C8974 0700001a
	add      r0, r6, #1               ; 020C8978 010086e2
	bl       Sub_020E0FEC             ; 020C897C 9a6100eb
	strh     r0, [r7]                 ; 020C8980 b000c7e1
	add      r0, r6, #2               ; 020C8984 020086e2
	bl       Sub_020E0FEC             ; 020C8988 976100eb
	strh     r0, [r7, #2]             ; 020C898C b200c7e1
	mov      r5, #0                   ; 020C8990 0050a0e3
	b        .loc_020C89AC            ; 020C8994 040000ea
.loc_020C8998:
	add      r0, r4, #1               ; 020C8998 010084e2
	lsl      r0, r0, #0x10            ; 020C899C 0008a0e1
	asr      r4, r0, #0x10            ; 020C89A0 4048a0e1
	cmp      r4, #0x1a                ; 020C89A4 1a0054e3
	blt      .loc_020C8964            ; 020C89A8 edffffba
.loc_020C89AC:
	mov      r0, r5                   ; 020C89AC 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020C89B0 f081bde8


Sub_020C89B4::
; Contains a loop
; arm at 0x020C89B4, 0x80 bytes
; calls: Sub_020AE670, Sub_020AF374, Sub_020AF39C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C89B4 38402de9
	cmp      r0, #0                   ; 020C89B8 000050e3
	mov      r5, #0                   ; 020C89BC 0050a0e3
	bne      .loc_020C89F8            ; 020C89C0 0c00001a
	mov      r4, #0x36                ; 020C89C4 3640a0e3
.loc_020C89C8:
	mov      r0, r4                   ; 020C89C8 0400a0e1
	bl       Sub_020AE670             ; 020C89CC 2797ffeb
	cmp      r0, #0                   ; 020C89D0 000050e3
	addgt    r0, r5, #1               ; 020C89D4 010085c2
	lslgt    r0, r0, #0x10            ; 020C89D8 0008a0c1
	asrgt    r5, r0, #0x10            ; 020C89DC 4058a0c1
	add      r0, r4, #1               ; 020C89E0 010084e2
	lsl      r0, r0, #0x10            ; 020C89E4 0008a0e1
	asr      r4, r0, #0x10            ; 020C89E8 4048a0e1
	cmp      r4, #0x170               ; 020C89EC 170e54e3
	blt      .loc_020C89C8            ; 020C89F0 f4ffffba
	b        .loc_020C8A28            ; 020C89F4 0b0000ea
.loc_020C89F8:
	cmp      r0, #1                   ; 020C89F8 010050e3
	bne      .loc_020C8A08            ; 020C89FC 0100001a
	bl       Sub_020AF374             ; 020C8A00 5b9affeb
	b        .loc_020C8A20            ; 020C8A04 050000ea
.loc_020C8A08:
	cmp      r0, #2                   ; 020C8A08 020050e3
	ldreq    r5, [pc, #0x1c]          ; 020C8A0C 1c509f05
	beq      .loc_020C8A28            ; 020C8A10 0400000a
	cmp      r0, #3                   ; 020C8A14 030050e3
	bne      .loc_020C8A28            ; 020C8A18 0200001a
	bl       Sub_020AF39C             ; 020C8A1C 5e9affeb
.loc_020C8A20:
	lsl      r0, r0, #0x10            ; 020C8A20 0008a0e1
	asr      r5, r0, #0x10            ; 020C8A24 4058a0e1
.loc_020C8A28:
	mov      r0, r5                   ; 020C8A28 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020C8A2C 3880bde8
	.word    0x0000013A          ; 020C8A30


Strlen_020C8A34::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020C8A34, 0x50 bytes, class: strlen
; called from 1 known site(s)
	.arm
	mov      r2, #0                   ; 020C8A34 0020a0e3
	mov      r3, r2                   ; 020C8A38 0230a0e1
.loc_020C8A3C:
	ldrb     r1, [r0, r3]             ; 020C8A3C 0310d0e7
	cmp      r1, #0                   ; 020C8A40 000051e3
	beq      .loc_020C8A7C            ; 020C8A44 0c00000a
	cmp      r1, #0xa                 ; 020C8A48 0a0051e3
	beq      .loc_020C8A68            ; 020C8A4C 0500000a
	add      r1, r3, #1               ; 020C8A50 011083e2
	add      r2, r2, #1               ; 020C8A54 012082e2
	lsl      r1, r1, #0x10            ; 020C8A58 0118a0e1
	lsl      r2, r2, #0x10            ; 020C8A5C 0228a0e1
	asr      r3, r1, #0x10            ; 020C8A60 4138a0e1
	asr      r2, r2, #0x10            ; 020C8A64 4228a0e1
.loc_020C8A68:
	add      r1, r3, #1               ; 020C8A68 011083e2
	lsl      r1, r1, #0x10            ; 020C8A6C 0118a0e1
	asr      r3, r1, #0x10            ; 020C8A70 4138a0e1
	cmp      r3, #0x200               ; 020C8A74 020c53e3
	blt      .loc_020C8A3C            ; 020C8A78 efffffba
.loc_020C8A7C:
	mov      r0, r2                   ; 020C8A7C 0200a0e1
	bx       lr                       ; 020C8A80 1eff2fe1


Sub_020C8A84::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020C8A84, 0xE0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020C8A84 f0412de9
	mov      r4, #0                   ; 020C8A88 0040a0e3
	cmn      r2, #1                   ; 020C8A8C 010072e3
	; ptr 0x0215AAF0
	ldr      r3, [pc, #0xc8]          ; 020C8A90 c8309fe5
	moveq    r2, #0x100               ; 020C8A94 012ca003
	mov      lr, r4                   ; 020C8A98 04e0a0e1
	mov      ip, r4                   ; 020C8A9C 04c0a0e1
.loc_020C8AA0:
	ldrsb    r6, [r0, ip]             ; 020C8AA0 dc6090e1
	add      r5, r0, ip               ; 020C8AA4 0c5080e0
	cmp      r6, #0                   ; 020C8AA8 000056e3
	beq      .loc_020C8B54            ; 020C8AAC 2800000a
	cmp      r6, #0xa                 ; 020C8AB0 0a0056e3
	addeq    r5, lr, #1               ; 020C8AB4 01508e02
	lsleq    r5, r5, #0x10            ; 020C8AB8 0558a001
	strbeq   r6, [r1, lr]             ; 020C8ABC 0e60c107
	asreq    lr, r5, #0x10            ; 020C8AC0 45e8a001
	beq      .loc_020C8B40            ; 020C8AC4 1d00000a
	cmp      r4, r2                   ; 020C8AC8 020054e1
	blt      .loc_020C8B0C            ; 020C8ACC 0e0000ba
	ldrsb    r6, [r3]                 ; 020C8AD0 d060d3e1
	add      r7, lr, #2               ; 020C8AD4 02708ee2
	add      r5, ip, #1               ; 020C8AD8 01508ce2
	strb     r6, [r1, lr]             ; 020C8ADC 0e60c1e7
	ldrsb    r8, [r3, #1]             ; 020C8AE0 d180d3e1
	add      r6, r4, #1               ; 020C8AE4 016084e2
	add      ip, r1, lr               ; 020C8AE8 0ec081e0
	lsl      r4, r7, #0x10            ; 020C8AEC 0748a0e1
	lsl      r5, r5, #0x10            ; 020C8AF0 0558a0e1
	lsl      r6, r6, #0x10            ; 020C8AF4 0668a0e1
	strb     r8, [ip, #1]             ; 020C8AF8 0180cce5
	asr      lr, r4, #0x10            ; 020C8AFC 44e8a0e1
	asr      ip, r5, #0x10            ; 020C8B00 45c8a0e1
	asr      r4, r6, #0x10            ; 020C8B04 4648a0e1
	b        .loc_020C8B40            ; 020C8B08 0c0000ea
.loc_020C8B0C:
	strb     r6, [r1, lr]             ; 020C8B0C 0e60c1e7
	ldrsb    r8, [r5, #1]             ; 020C8B10 d180d5e1
	add      r7, lr, #2               ; 020C8B14 02708ee2
	add      r6, ip, #1               ; 020C8B18 01608ce2
	add      r5, r4, #1               ; 020C8B1C 015084e2
	add      lr, r1, lr               ; 020C8B20 0ee081e0
	lsl      r4, r7, #0x10            ; 020C8B24 0748a0e1
	lsl      ip, r6, #0x10            ; 020C8B28 06c8a0e1
	lsl      r5, r5, #0x10            ; 020C8B2C 0558a0e1
	strb     r8, [lr, #1]             ; 020C8B30 0180cee5
	asr      lr, r4, #0x10            ; 020C8B34 44e8a0e1
	asr      ip, ip, #0x10            ; 020C8B38 4cc8a0e1
	asr      r4, r5, #0x10            ; 020C8B3C 4548a0e1
.loc_020C8B40:
	add      r5, ip, #1               ; 020C8B40 01508ce2
	lsl      ip, r5, #0x10            ; 020C8B44 05c8a0e1
	asr      ip, ip, #0x10            ; 020C8B48 4cc8a0e1
	cmp      ip, #0x200               ; 020C8B4C 020c5ce3
	blt      .loc_020C8AA0            ; 020C8B50 d2ffffba
.loc_020C8B54:
	mov      r0, #0                   ; 020C8B54 0000a0e3
	strb     r0, [r1, lr]             ; 020C8B58 0e00c1e7
	pop      {r4, r5, r6, r7, r8, pc} ; 020C8B5C f081bde8
	.word    0x0215AAF0          ; 020C8B60


MenuSub_020C8B64::
; Contains a loop
; arm at 0x020C8B64, 0x48 bytes
; calls: Sub_020E1000
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020C8B64 70402de9
	mov      r6, r0                   ; 020C8B68 0060a0e1
	mov      r4, #0                   ; 020C8B6C 0040a0e3
.loc_020C8B70:
	lsl      r5, r4, #2               ; 020C8B70 0451a0e1
	mov      r0, r5                   ; 020C8B74 0500a0e1
	bl       Sub_020E1000             ; 020C8B78 206100eb
	cmp      r0, r6                   ; 020C8B7C 060050e1
	bne      .loc_020C8B90            ; 020C8B80 0200001a
	add      r0, r5, #1               ; 020C8B84 010085e2
	bl       Sub_020E1000             ; 020C8B88 1c6100eb
	pop      {r4, r5, r6, pc}         ; 020C8B8C 7080bde8
.loc_020C8B90:
	add      r0, r4, #1               ; 020C8B90 010084e2
	lsl      r0, r0, #0x10            ; 020C8B94 0008a0e1
	asr      r4, r0, #0x10            ; 020C8B98 4048a0e1
	cmp      r4, #0x14                ; 020C8B9C 140054e3
	blt      .loc_020C8B70            ; 020C8BA0 f2ffffba
	mvn      r0, #0                   ; 020C8BA4 0000e0e3
	pop      {r4, r5, r6, pc}         ; 020C8BA8 7080bde8


UiSub_020C8BAC::
; Contains a loop
; arm at 0x020C8BAC, 0x8C bytes
; calls: FarmGetCount, Sub_020AED78, UiSub_020AF098
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020C8BAC f0472de9
	mov      sl, r0                   ; 020C8BB0 00a0a0e1
	mov      r6, #0                   ; 020C8BB4 0060a0e3
	bl       FarmGetCount             ; 020C8BB8 1797ffeb
	mov      r7, r0                   ; 020C8BBC 0070a0e1
	mov      sb, r6                   ; 020C8BC0 0690a0e1
	cmp      r7, #0                   ; 020C8BC4 000057e3
	ble      .loc_020C8C30            ; 020C8BC8 180000da
	mov      r4, r6                   ; 020C8BCC 0640a0e1
.loc_020C8BD0:
	mov      r0, sb                   ; 020C8BD0 0900a0e1
	bl       Sub_020AED78             ; 020C8BD4 6798ffeb
	mov      r8, r0                   ; 020C8BD8 0080a0e1
	mov      r5, r4                   ; 020C8BDC 0450a0e1
	cmp      r8, #0                   ; 020C8BE0 000058e3
	ble      .loc_020C8C1C            ; 020C8BE4 0c0000da
.loc_020C8BE8:
	mov      r0, sb                   ; 020C8BE8 0900a0e1
	mov      r1, r5                   ; 020C8BEC 0510a0e1
	bl       UiSub_020AF098           ; 020C8BF0 2899ffeb
	ldrsh    r0, [r0, #2]             ; 020C8BF4 f200d0e1
	cmp      r0, sl                   ; 020C8BF8 0a0050e1
	addeq    r0, r6, #1               ; 020C8BFC 01008602
	lsleq    r0, r0, #0x10            ; 020C8C00 0008a001
	asreq    r6, r0, #0x10            ; 020C8C04 4068a001
	add      r0, r5, #1               ; 020C8C08 010085e2
	lsl      r0, r0, #0x10            ; 020C8C0C 0008a0e1
	cmp      r8, r0, asr #16          ; 020C8C10 400858e1
	asr      r5, r0, #0x10            ; 020C8C14 4058a0e1
	bgt      .loc_020C8BE8            ; 020C8C18 f2ffffca
.loc_020C8C1C:
	add      r0, sb, #1               ; 020C8C1C 010089e2
	lsl      r0, r0, #0x10            ; 020C8C20 0008a0e1
	cmp      r7, r0, asr #16          ; 020C8C24 400857e1
	asr      sb, r0, #0x10            ; 020C8C28 4098a0e1
	bgt      .loc_020C8BD0            ; 020C8C2C e7ffffca
.loc_020C8C30:
	mov      r0, r6                   ; 020C8C30 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020C8C34 f087bde8


Sub_020C8C38::
; Contains a loop
; arm at 0x020C8C38, 0x48 bytes
; calls: Sub_020E1014
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020C8C38 70402de9
	mov      r6, r0                   ; 020C8C3C 0060a0e1
	mov      r4, #0                   ; 020C8C40 0040a0e3
.loc_020C8C44:
	lsl      r5, r4, #2               ; 020C8C44 0451a0e1
	mov      r0, r5                   ; 020C8C48 0500a0e1
	bl       Sub_020E1014             ; 020C8C4C f06000eb
	cmp      r0, r6                   ; 020C8C50 060050e1
	bne      .loc_020C8C64            ; 020C8C54 0200001a
	add      r0, r5, #1               ; 020C8C58 010085e2
	bl       Sub_020E1014             ; 020C8C5C ec6000eb
	pop      {r4, r5, r6, pc}         ; 020C8C60 7080bde8
.loc_020C8C64:
	add      r0, r4, #1               ; 020C8C64 010084e2
	lsl      r0, r0, #0x10            ; 020C8C68 0008a0e1
	asr      r4, r0, #0x10            ; 020C8C6C 4048a0e1
	cmp      r4, #0x13                ; 020C8C70 130054e3
	blt      .loc_020C8C44            ; 020C8C74 f2ffffba
	mvn      r0, #0                   ; 020C8C78 0000e0e3
	pop      {r4, r5, r6, pc}         ; 020C8C7C 7080bde8


MenuSub_020C8C80::
; General logic (not yet identified)
; arm at 0x020C8C80, 0xB4 bytes
; calls: PartyFind, SpeciesGetInfo
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020C8C80 10402de9
	mov      r4, #0                   ; 020C8C84 0040a0e3
	cmp      r0, #0                   ; 020C8C88 000050e3
	moveq    r0, r4                   ; 020C8C8C 0400a001
	popeq    {r4, pc}                 ; 020C8C90 1080bd08
	cmp      r1, #0                   ; 020C8C94 000051e3
	bne      .loc_020C8CB8            ; 020C8C98 0600001a
	ldr      r2, [r0]                 ; 020C8C9C 002090e5
	ldr      r1, [r0, #4]             ; 020C8CA0 041090e5
	mov      r0, r2                   ; 020C8CA4 0200a0e1
	bl       PartyFind                ; 020C8CA8 bf95ffeb
	sub      r1, r4, #1               ; 020C8CAC 011044e2
	cmp      r0, r1                   ; 020C8CB0 010050e1
	b        .loc_020C8D28            ; 020C8CB4 1b0000ea
.loc_020C8CB8:
	cmp      r1, #1                   ; 020C8CB8 010051e3
	bne      .loc_020C8CDC            ; 020C8CBC 0600001a
	ldrsh    r0, [r0, #0xc]           ; 020C8CC0 fc00d0e1
	bl       SpeciesGetInfo           ; 020C8CC4 c38effeb
	ldr      r0, [r0]                 ; 020C8CC8 000090e5
	ldrsb    r0, [r0, #4]             ; 020C8CCC d400d0e1
	cmp      r0, #0x20                ; 020C8CD0 200050e3
	moveq    r4, #1                   ; 020C8CD4 0140a003
	b        .loc_020C8D2C            ; 020C8CD8 130000ea
.loc_020C8CDC:
	cmp      r1, #2                   ; 020C8CDC 020051e3
	bne      .loc_020C8CF0            ; 020C8CE0 0200001a
	ldr      r0, [r0, #0x24]          ; 020C8CE4 240090e5
	tst      r0, #4                   ; 020C8CE8 040010e3
	b        .loc_020C8D28            ; 020C8CEC 0d0000ea
.loc_020C8CF0:
	cmp      r1, #3                   ; 020C8CF0 030051e3
	bne      .loc_020C8D04            ; 020C8CF4 0200001a
	ldr      r0, [r0, #0x24]          ; 020C8CF8 240090e5
	tst      r0, #8                   ; 020C8CFC 080010e3
	b        .loc_020C8D28            ; 020C8D00 080000ea
.loc_020C8D04:
	cmp      r1, #4                   ; 020C8D04 040051e3
	bne      .loc_020C8D18            ; 020C8D08 0200001a
	ldr      r0, [r0, #0x24]          ; 020C8D0C 240090e5
	tst      r0, #2                   ; 020C8D10 020010e3
	b        .loc_020C8D28            ; 020C8D14 030000ea
.loc_020C8D18:
	cmp      r1, #5                   ; 020C8D18 050051e3
	bne      .loc_020C8D2C            ; 020C8D1C 0200001a
	ldr      r0, [r0, #0x24]          ; 020C8D20 240090e5
	tst      r0, #0x10                ; 020C8D24 100010e3
.loc_020C8D28:
	movne    r4, #1                   ; 020C8D28 0140a013
.loc_020C8D2C:
	mov      r0, r4                   ; 020C8D2C 0400a0e1
	pop      {r4, pc}                 ; 020C8D30 1080bde8


MenuSub_020C8D34::
; Uses multiply instructions
; Contains a loop
; arm at 0x020C8D34, 0x80 bytes
; calls: HeapAlloc, AllocCountInc, Sub_020AE7F8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C8D34 f8402de9
	ldr      r1, [pc, #0x70]          ; 020C8D38 70109fe5
	mov      r4, r0                   ; 020C8D3C 0040a0e1
	ldr      r0, [r1]                 ; 020C8D40 000091e5
	mov      r1, #0x3cc               ; 020C8D44 f31fa0e3
	mov      r2, #4                   ; 020C8D48 0420a0e3
	bl       HeapAlloc                ; 020C8D4C 5e7efdeb
	movs     r5, r0                   ; 020C8D50 0050b0e1
	beq      .loc_020C8D5C            ; 020C8D54 0000000a
	bl       AllocCountInc            ; 020C8D58 eec4feeb
.loc_020C8D5C:
	ldr      r0, [r4, #0x8c]          ; 020C8D5C 8c0094e5
	mov      r4, #0                   ; 020C8D60 0040a0e3
	str      r5, [r0, #0x1c8]         ; 020C8D64 c85180e5
	mov      r7, r4                   ; 020C8D68 0470a0e1
	mov      r6, #0x12                ; 020C8D6C 1260a0e3
.loc_020C8D70:
	mov      r0, r4                   ; 020C8D70 0400a0e1
	bl       Sub_020AE7F8             ; 020C8D74 9f96ffeb
	smulbb   r2, r4, r6               ; 020C8D78 840662e1
	strh     r4, [r5, r2]             ; 020C8D7C b24085e1
	add      r1, r4, #1               ; 020C8D80 011084e2
	lsl      r1, r1, #0x10            ; 020C8D84 0118a0e1
	asr      r4, r1, #0x10            ; 020C8D88 4148a0e1
	ldrsh    r0, [r0, #6]             ; 020C8D8C f600d0e1
	add      r1, r5, r2               ; 020C8D90 021085e0
	cmp      r4, #0x36                ; 020C8D94 360054e3
	strh     r0, [r1, #2]             ; 020C8D98 b200c1e1
	strh     r7, [r1, #6]             ; 020C8D9C b670c1e1
	strh     r7, [r1, #4]             ; 020C8DA0 b470c1e1
	strb     r7, [r1, #8]             ; 020C8DA4 0870c1e5
	blt      .loc_020C8D70            ; 020C8DA8 f0ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 020C8DAC f880bde8
	.word    0x02173614          ; 020C8DB0


MenuSub_020C8DB4::
; Leaf function (calls nothing)
; arm at 0x020C8DB4, 0x14 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 020C8DB4 08c09fe5
	mov      r1, #0x36                ; 020C8DB8 3610a0e3
	mov      r2, #3                   ; 020C8DBC 0320a0e3
	bx       ip                       ; 020C8DC0 1cff2fe1
	; func pointer -> Sub_020C8684
	.word    0x020C8684          ; 020C8DC4


MenuEquipmentCompareStart::
; Uses multiply instructions
; Contains a loop
; arm at 0x020C8DC8, 0x2D0 bytes
; calls: MenuSub_020CA080, UiBackgroundLoad, MenuSub_020CA0C8, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA0B8, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020C8DC8 f0472de9
	sub      sp, sp, #8               ; 020C8DCC 08d04de2
	mov      r5, r0                   ; 020C8DD0 0050a0e1
	ldr      r1, [r5, #0x44]          ; 020C8DD4 441095e5
	ldr      r0, [r5, #0x8c]          ; 020C8DD8 8c0095e5
	ldrsh    r1, [r1]                 ; 020C8DDC f010d1e1
	mov      r4, #0                   ; 020C8DE0 0040a0e3
	mov      sb, #1                   ; 020C8DE4 0190a0e3
	add      r1, r5, r1, lsl #2       ; 020C8DE8 011185e0
	ldr      r1, [r1, #0x74]          ; 020C8DEC 741091e5
	mov      r6, #0                   ; 020C8DF0 0060a0e3
	str      r1, [r0, #0x1cc]         ; 020C8DF4 cc1180e5
	ldr      r0, [r5, #0x34]          ; 020C8DF8 340095e5
	cmp      r0, #0x10                ; 020C8DFC 100050e3
	mov      r0, r4                   ; 020C8E00 0400a0e1
	moveq    r6, sb                   ; 020C8E04 0960a001
	bl       MenuSub_020CA080         ; 020C8E08 9c0400eb
	mov      r1, r0                   ; 020C8E0C 0010a0e1
	mov      r0, r5                   ; 020C8E10 0500a0e1
	mov      r2, sb                   ; 020C8E14 0920a0e1
	bl       UiBackgroundLoad         ; 020C8E18 0cfcffeb
	mov      r0, r4                   ; 020C8E1C 0400a0e1
	bl       MenuSub_020CA0C8         ; 020C8E20 a80400eb
	sub      r1, sb, #2               ; 020C8E24 021049e2
	str      r1, [sp]                 ; 020C8E28 00108de5
	str      r1, [sp, #4]             ; 020C8E2C 04108de5
	ldr      r1, [r5, #0x20]          ; 020C8E30 201095e5
	ldr      r2, [r5, #0x24]          ; 020C8E34 242095e5
	ldr      r3, [r5, #0x28]          ; 020C8E38 283095e5
	lsl      r1, r1, #0x10            ; 020C8E3C 0118a0e1
	lsl      r2, r2, #0x10            ; 020C8E40 0228a0e1
	lsl      r3, r3, #0x10            ; 020C8E44 0338a0e1
	asr      r1, r1, #0x10            ; 020C8E48 4118a0e1
	asr      r2, r2, #0x10            ; 020C8E4C 4228a0e1
	asr      r3, r3, #0x10            ; 020C8E50 4338a0e1
	bl       ResourceLoadFromTemplate ; 020C8E54 74bcffeb
	mov      r0, r4                   ; 020C8E58 0400a0e1
	bl       ResourceRefAcquire       ; 020C8E5C b2fffeeb
	mov      r0, #3                   ; 020C8E60 0300a0e3
	bl       ResourceRefAcquire       ; 020C8E64 b0fffeeb
.loc_020C8E68:
	mov      r0, r4                   ; 020C8E68 0400a0e1
	bl       MenuSub_020CA0B8         ; 020C8E6C 910400eb
	ldr      r2, [r5, #0x28]          ; 020C8E70 282095e5
	mov      r1, r0                   ; 020C8E74 0010a0e1
	lsl      r0, r2, #0x10            ; 020C8E78 0208a0e1
	asr      r0, r0, #0x10            ; 020C8E7C 4008a0e1
	str      r0, [sp]                 ; 020C8E80 00008de5
	ldr      r0, [r5, #0x24]          ; 020C8E84 240095e5
	ldr      r2, [r5, #0x20]          ; 020C8E88 202095e5
	sub      r0, r0, #1               ; 020C8E8C 010040e2
	lsl      r2, r2, #0x10            ; 020C8E90 0228a0e1
	lsl      r3, r0, #0x10            ; 020C8E94 0038a0e1
	ldr      r7, [r5, #0x8c]          ; 020C8E98 8c7095e5
	asr      r2, r2, #0x10            ; 020C8E9C 4228a0e1
	ldr      r0, [r7, r4, lsl #2]     ; 020C8EA0 040197e7
	asr      r3, r3, #0x10            ; 020C8EA4 4338a0e1
	bl       CanvasCreateFromTemplate ; 020C8EA8 1cbdffeb
	ldr      r0, [r5, #0x8c]          ; 020C8EAC 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020C8EB0 040190e7
	bl       CanvasClear              ; 020C8EB4 0501ffeb
	add      r0, r4, #1               ; 020C8EB8 010084e2
	lsl      r0, r0, #0x10            ; 020C8EBC 0008a0e1
	asr      r4, r0, #0x10            ; 020C8EC0 4048a0e1
	cmp      r4, #8                   ; 020C8EC4 080054e3
	blt      .loc_020C8E68            ; 020C8EC8 e6ffffba
	mov      r0, r5                   ; 020C8ECC 0500a0e1
	mov      r1, #3                   ; 020C8ED0 0310a0e3
	mov      r2, #7                   ; 020C8ED4 0720a0e3
	bl       MenuSub_020C83D8         ; 020C8ED8 3efdffeb
	mov      r4, #6                   ; 020C8EDC 0640a0e3
	mov      r0, r5                   ; 020C8EE0 0500a0e1
	mov      r1, sb                   ; 020C8EE4 0910a0e1
	mov      r2, r4                   ; 020C8EE8 0420a0e1
	bl       MenuSub_020C83D8         ; 020C8EEC 39fdffeb
	ldr      r1, [r5, #0x8c]          ; 020C8EF0 8c1095e5
	mov      r2, r4                   ; 020C8EF4 0420a0e1
	add      r1, r1, #0x200           ; 020C8EF8 021c81e2
	strh     r0, [r1, #0x18]          ; 020C8EFC b801c1e1
	mov      r0, r5                   ; 020C8F00 0500a0e1
	mov      r1, #2                   ; 020C8F04 0210a0e3
	bl       MenuSub_020C83D8         ; 020C8F08 32fdffeb
	ldr      r1, [r5, #0x8c]          ; 020C8F0C 8c1095e5
	mov      r8, #0                   ; 020C8F10 0080a0e3
	add      r1, r1, #0x200           ; 020C8F14 021c81e2
	strh     r0, [r1, #0x1a]          ; 020C8F18 ba01c1e1
	mov      r0, r5                   ; 020C8F1C 0500a0e1
	mov      r1, r8                   ; 020C8F20 0810a0e1
	bl       UiObjSlotsResetOrFree    ; 020C8F24 08f7ffeb
	mov      r0, r8                   ; 020C8F28 0800a0e1
	bl       MenuSub_020CA094         ; 020C8F2C 580400eb
	mov      r1, r0                   ; 020C8F30 0010a0e1
	mov      r2, r4                   ; 020C8F34 0420a0e1
	mov      r0, r5                   ; 020C8F38 0500a0e1
	bl       UiCreateObjects          ; 020C8F3C 77f7ffeb
	bl       MsgAllocSlot             ; 020C8F40 a072ffeb
	ldr      r2, [r5, #0x8c]          ; 020C8F44 8c2095e5
	mov      r1, r8                   ; 020C8F48 0810a0e1
	str      r0, [r2, #0x18c]         ; 020C8F4C 8c0182e5
	ldr      r0, [r5, #0x8c]          ; 020C8F50 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020C8F54 8c0190e5
	bl       MsgSetupPack4            ; 020C8F58 7df500eb
	mov      r0, r5                   ; 020C8F5C 0500a0e1
	mov      r1, sb                   ; 020C8F60 0910a0e1
	bl       UiMsgSlotLoad            ; 020C8F64 5cfcffeb
	mvn      r7, #0                   ; 020C8F68 0070e0e3
	mov      r4, r8                   ; 020C8F6C 0840a0e1
.loc_020C8F70:
	lsl      r0, r8, #1               ; 020C8F70 8800a0e1
	bl       MenuSub_020CA0A4         ; 020C8F74 4a0400eb
	mov      r2, r0                   ; 020C8F78 0020a0e1
	mov      r0, r5                   ; 020C8F7C 0500a0e1
	mov      r1, sb                   ; 020C8F80 0910a0e1
	bl       UiMsgSlotGetString       ; 020C8F84 6efcffeb
	ldr      r2, [r5, #0x8c]          ; 020C8F88 8c2095e5
	mov      r1, r4                   ; 020C8F8C 0410a0e1
	ldr      sl, [r2, #8]             ; 020C8F90 08a092e5
	lsl      r2, r8, #4               ; 020C8F94 0822a0e1
	str      r7, [sp]                 ; 020C8F98 00708de5
	str      r0, [sp, #4]             ; 020C8F9C 04008de5
	mov      r0, sl                   ; 020C8FA0 0a00a0e1
	mov      r3, r4                   ; 020C8FA4 0430a0e1
	bl       CanvasDrawText           ; 020C8FA8 b300ffeb
	mov      r0, sl                   ; 020C8FAC 0a00a0e1
	bl       CanvasUpload             ; 020C8FB0 bb00ffeb
	add      r0, r8, #1               ; 020C8FB4 010088e2
	lsl      r0, r0, #0x10            ; 020C8FB8 0008a0e1
	asr      r8, r0, #0x10            ; 020C8FBC 4088a0e1
	cmp      r8, #3                   ; 020C8FC0 030058e3
	blt      .loc_020C8F70            ; 020C8FC4 e9ffffba
	add      r0, r6, #3               ; 020C8FC8 030086e2
	lsl      r0, r0, #1               ; 020C8FCC 8000a0e1
	mov      r8, #1                   ; 020C8FD0 0180a0e3
	mov      r6, #0                   ; 020C8FD4 0060a0e3
	bl       MenuSub_020CA0A4         ; 020C8FD8 310400eb
	mov      r2, r0                   ; 020C8FDC 0020a0e1
	mov      r0, r5                   ; 020C8FE0 0500a0e1
	mov      r1, sb                   ; 020C8FE4 0910a0e1
	bl       UiMsgSlotGetString       ; 020C8FE8 55fcffeb
	ldr      r2, [r5, #0x8c]          ; 020C8FEC 8c2095e5
	mov      r1, r4                   ; 020C8FF0 0410a0e1
	ldr      sb, [r2, #0x18]          ; 020C8FF4 189092e5
	mov      r2, r4                   ; 020C8FF8 0420a0e1
	str      r7, [sp]                 ; 020C8FFC 00708de5
	str      r0, [sp, #4]             ; 020C9000 04008de5
	mov      r0, sb                   ; 020C9004 0900a0e1
	mov      r3, r4                   ; 020C9008 0430a0e1
	bl       CanvasDrawText           ; 020C900C 9a00ffeb
	mov      r0, sb                   ; 020C9010 0900a0e1
	bl       CanvasUpload             ; 020C9014 a200ffeb
	mvn      r7, #0                   ; 020C9018 0070e0e3
	mov      sb, #0x50                ; 020C901C 5090a0e3
.loc_020C9020:
	add      r0, r4, #5               ; 020C9020 050084e2
	lsl      r0, r0, #1               ; 020C9024 8000a0e1
	bl       MenuSub_020CA0A4         ; 020C9028 1d0400eb
	mov      r2, r0                   ; 020C902C 0020a0e1
	mov      r0, r5                   ; 020C9030 0500a0e1
	mov      r1, r8                   ; 020C9034 0810a0e1
	bl       UiMsgSlotGetString       ; 020C9038 41fcffeb
	ldr      r2, [r5, #0x8c]          ; 020C903C 8c2095e5
	mul      r1, r4, sb               ; 020C9040 940901e0
	ldr      sl, [r2, #0x1c]          ; 020C9044 1ca092e5
	mov      r2, r6                   ; 020C9048 0620a0e1
	str      r7, [sp]                 ; 020C904C 00708de5
	str      r0, [sp, #4]             ; 020C9050 04008de5
	mov      r0, sl                   ; 020C9054 0a00a0e1
	mov      r3, r6                   ; 020C9058 0630a0e1
	bl       CanvasDrawText           ; 020C905C 8600ffeb
	mov      r0, sl                   ; 020C9060 0a00a0e1
	bl       CanvasUpload             ; 020C9064 8e00ffeb
	add      r0, r4, #1               ; 020C9068 010084e2
	lsl      r0, r0, #0x10            ; 020C906C 0008a0e1
	asr      r4, r0, #0x10            ; 020C9070 4048a0e1
	cmp      r4, #2                   ; 020C9074 020054e3
	blt      .loc_020C9020            ; 020C9078 e8ffffba
	mov      r0, r5                   ; 020C907C 0500a0e1
	bl       MenuSub_020C879C         ; 020C9080 c5fdffeb
	mov      r0, r5                   ; 020C9084 0500a0e1
	mov      r1, r7                   ; 020C9088 0710a0e1
	bl       Sub_020C914C             ; 020C908C 2e0000eb
	add      sp, sp, #8               ; 020C9090 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020C9094 f087bde8


MenuEquipmentCompareUpdate::
; Thunk/veneer: forwards control to another routine
; arm at 0x020C9098, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020C9098 00c09fe5
	bx       ip                       ; 020C909C 1cff2fe1
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020C90A0


MenuEquipmentCompareEnd::
; Contains a loop
; arm at 0x020C90A4, 0x78 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, MsgFreeSlot_021065F0, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C90A4 38402de9
	bl       TaskGetCurrent           ; 020C90A8 24c0feeb
	mov      r5, r0                   ; 020C90AC 0050a0e1
	mov      r4, #0                   ; 020C90B0 0040a0e3
.loc_020C90B4:
	ldr      r0, [r5, #0x8c]          ; 020C90B4 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020C90B8 040190e7
	bl       CanvasFree               ; 020C90BC 91bcffeb
	add      r0, r4, #1               ; 020C90C0 010084e2
	lsl      r0, r0, #0x10            ; 020C90C4 0008a0e1
	asr      r4, r0, #0x10            ; 020C90C8 4048a0e1
	cmp      r4, #8                   ; 020C90CC 080054e3
	blt      .loc_020C90B4            ; 020C90D0 f7ffffba
	mov      r0, #0                   ; 020C90D4 0000a0e3
	bl       ResourceRefRelease       ; 020C90D8 31fffeeb
	mov      r0, #3                   ; 020C90DC 0300a0e3
	bl       ResourceRefRelease       ; 020C90E0 2ffffeeb
	mov      r4, #1                   ; 020C90E4 0140a0e3
	mov      r0, r5                   ; 020C90E8 0500a0e1
	mov      r1, r4                   ; 020C90EC 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020C90F0 95f6ffeb
	ldr      r0, [r5, #0x8c]          ; 020C90F4 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020C90F8 8c0190e5
	bl       MsgFreeSlot_021065F0     ; 020C90FC 3bf500eb
	mov      r0, r5                   ; 020C9100 0500a0e1
	mov      r1, r4                   ; 020C9104 0410a0e1
	bl       UiBackgroundFree         ; 020C9108 7bfbffeb
	mov      r0, r5                   ; 020C910C 0500a0e1
	mov      r1, r4                   ; 020C9110 0410a0e1
	bl       UiMsgSlotFree            ; 020C9114 04fcffeb
	pop      {r3, r4, r5, pc}         ; 020C9118 3880bde8


MenuEquipmentCompareEvent::
; General logic (not yet identified)
; arm at 0x020C911C, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020C911C 0f002de9


Sub_020C9120::
; General logic (not yet identified)
; arm at 0x020C9120, 0x2C bytes
; calls: Sub_020C914C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020C9120 08402de9
	ldr      r1, [sp, #0xc]           ; 020C9124 0c109de5
	cmp      r1, #1                   ; 020C9128 010051e3
	popne    {r3, lr}                 ; 020C912C 0840bd18
	addne    sp, sp, #0x10            ; 020C9130 10d08d12
	bxne     lr                       ; 020C9134 1eff2f11
	ldrsh    r1, [sp, #0x14]          ; 020C9138 f411dde1
	bl       Sub_020C914C             ; 020C913C 020000eb
	pop      {r3, lr}                 ; 020C9140 0840bde8
	add      sp, sp, #0x10            ; 020C9144 10d08de2
	bx       lr                       ; 020C9148 1eff2fe1


Sub_020C914C::
; General logic (not yet identified)
; arm at 0x020C914C, 0x5A8 bytes
; calls: ObjFlagsSet, CanvasClear, Sub_020C7B44, CanvasDrawNumber, Sub_020B8650, ItemGetRecord, MsgGetStringBank7, Format_0210659C ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C914C f04f2de9
	sub      sp, sp, #0x44            ; 020C9150 44d04de2
	mov      sl, r0                   ; 020C9154 00a0a0e1
	ldr      r0, [sl, #0x34]          ; 020C9158 34009ae5
	mov      r4, #0                   ; 020C915C 0040a0e3
	cmp      r0, #0x10                ; 020C9160 100050e3
	ldr      r0, [sl, #0x8c]          ; 020C9164 8c009ae5
	mov      r7, #2                   ; 020C9168 0270a0e3
	mov      r6, r1                   ; 020C916C 0160a0e1
	mov      r5, r4                   ; 020C9170 0450a0e1
	ldr      r0, [r0, #0x2c]          ; 020C9174 2c0090e5
	mov      r1, r7                   ; 020C9178 0710a0e1
	moveq    r5, #1                   ; 020C917C 0150a003
	bl       ObjFlagsSet              ; 020C9180 bfeffeeb
	ldr      r0, [sl, #0x8c]          ; 020C9184 8c009ae5
	mov      r1, r7                   ; 020C9188 0710a0e1
	ldr      r0, [r0, #0x30]          ; 020C918C 300090e5
	bl       ObjFlagsSet              ; 020C9190 bbeffeeb
	ldr      r0, [sl, #0x8c]          ; 020C9194 8c009ae5
	mov      r1, r7                   ; 020C9198 0710a0e1
	ldr      r0, [r0, #0x34]          ; 020C919C 340090e5
	bl       ObjFlagsSet              ; 020C91A0 b7effeeb
	ldr      r0, [sl, #0x8c]          ; 020C91A4 8c009ae5
	mov      r1, r7                   ; 020C91A8 0710a0e1
	ldr      r0, [r0, #0x38]          ; 020C91AC 380090e5
	bl       ObjFlagsSet              ; 020C91B0 b3effeeb
	ldr      r0, [sl, #0x8c]          ; 020C91B4 8c009ae5
	mov      r1, r7                   ; 020C91B8 0710a0e1
	ldr      r0, [r0, #0x3c]          ; 020C91BC 3c0090e5
	bl       ObjFlagsSet              ; 020C91C0 afeffeeb
	ldr      r0, [sl, #0x8c]          ; 020C91C4 8c009ae5
	ldr      r0, [r0, #0xc]           ; 020C91C8 0c0090e5
	bl       CanvasClear              ; 020C91CC 3f00ffeb
	ldr      r0, [sl, #0x8c]          ; 020C91D0 8c009ae5
	add      r1, sp, #0x14            ; 020C91D4 14108de2
	ldr      r0, [r0, #0x1cc]         ; 020C91D8 cc0190e5
	bl       Sub_020C7B44             ; 020C91DC 58faffeb
	mov      r7, #8                   ; 020C91E0 0870a0e3
	str      r7, [sp]                 ; 020C91E4 00708de5
	str      r4, [sp, #4]             ; 020C91E8 04408de5
	ldr      r0, [sl, #0x8c]          ; 020C91EC 8c009ae5
	mov      r8, #0x10                ; 020C91F0 1080a0e3
	ldrsh    r1, [sp, #0x18]          ; 020C91F4 f811dde1
	ldr      r0, [r0, #0xc]           ; 020C91F8 0c0090e5
	mov      r2, r8                   ; 020C91FC 0820a0e1
	mov      r3, r4                   ; 020C9200 0430a0e1
	bl       CanvasDrawNumber         ; 020C9204 e3bcffeb
	str      r7, [sp]                 ; 020C9208 00708de5
	str      r4, [sp, #4]             ; 020C920C 04408de5
	ldr      r0, [sl, #0x8c]          ; 020C9210 8c009ae5
	ldrsh    r1, [sp, #0x1a]          ; 020C9214 fa11dde1
	ldr      r0, [r0, #0xc]           ; 020C9218 0c0090e5
	mov      r2, r8                   ; 020C921C 0820a0e1
	mov      r3, r8                   ; 020C9220 0830a0e1
	bl       CanvasDrawNumber         ; 020C9224 dbbcffeb
	str      r7, [sp]                 ; 020C9228 00708de5
	str      r4, [sp, #4]             ; 020C922C 04408de5
	ldr      r0, [sl, #0x8c]          ; 020C9230 8c009ae5
	ldrsh    r1, [sp, #0x1c]          ; 020C9234 fc11dde1
	ldr      r0, [r0, #0xc]           ; 020C9238 0c0090e5
	mov      r2, r8                   ; 020C923C 0820a0e1
	mov      r3, #0x20                ; 020C9240 2030a0e3
	bl       CanvasDrawNumber         ; 020C9244 d3bcffeb
	ldrsh    r1, [sp, #0x1e]          ; 020C9248 fe11dde1
	ldrsh    r0, [sp, #0x20]          ; 020C924C f002dde1
	add      r0, r1, r0               ; 020C9250 000081e0
	lsl      r0, r0, #0x10            ; 020C9254 0008a0e1
	asr      r7, r0, #0x10            ; 020C9258 4078a0e1
	cmp      r7, #0                   ; 020C925C 000057e3
	ble      .loc_020C9288            ; 020C9260 080000da
	ldr      r0, [pc, #0x484]         ; 020C9264 84049fe5
	mov      r1, r7                   ; 020C9268 0710a0e1
	cmp      r7, r0                   ; 020C926C 000057e1
	movge    r1, r0                   ; 020C9270 0010a0a1
	ldr      r0, [sl, #0x8c]          ; 020C9274 8c009ae5
	mov      r2, #0x1c                ; 020C9278 1c20a0e3
	ldr      r0, [r0, #0xc]           ; 020C927C 0c0090e5
	mov      r3, #0                   ; 020C9280 0030a0e3
	bl       Sub_020B8650             ; 020C9284 f1bcffeb
.loc_020C9288:
	ldrsh    r1, [sp, #0x22]          ; 020C9288 f212dde1
	ldrsh    r0, [sp, #0x24]          ; 020C928C f402dde1
	ldr      r4, [pc, #0x458]         ; 020C9290 58449fe5
	add      r0, r1, r0               ; 020C9294 000081e0
	lsl      r0, r0, #0x10            ; 020C9298 0008a0e1
	asr      sb, r0, #0x10            ; 020C929C 4098a0e1
	cmp      sb, #0                   ; 020C92A0 000059e3
	ble      .loc_020C92C8            ; 020C92A4 070000da
	ldr      r0, [sl, #0x8c]          ; 020C92A8 8c009ae5
	mov      r1, sb                   ; 020C92AC 0910a0e1
	ldr      r0, [r0, #0xc]           ; 020C92B0 0c0090e5
	cmp      sb, r4                   ; 020C92B4 040059e1
	movge    r1, r4                   ; 020C92B8 0410a0a1
	mov      r2, #0x1c                ; 020C92BC 1c20a0e3
	mov      r3, #0x10                ; 020C92C0 1030a0e3
	bl       Sub_020B8650             ; 020C92C4 e1bcffeb
.loc_020C92C8:
	ldrsh    r1, [sp, #0x26]          ; 020C92C8 f612dde1
	ldrsh    r0, [sp, #0x28]          ; 020C92CC f802dde1
	add      r0, r1, r0               ; 020C92D0 000081e0
	lsl      r0, r0, #0x10            ; 020C92D4 0008a0e1
	asr      r8, r0, #0x10            ; 020C92D8 4088a0e1
	cmp      r8, #0                   ; 020C92DC 000058e3
	ble      .loc_020C9304            ; 020C92E0 070000da
	ldr      r0, [sl, #0x8c]          ; 020C92E4 8c009ae5
	mov      r1, r8                   ; 020C92E8 0810a0e1
	ldr      r0, [r0, #0xc]           ; 020C92EC 0c0090e5
	cmp      r8, r4                   ; 020C92F0 040058e1
	movge    r1, r4                   ; 020C92F4 0410a0a1
	mov      r2, #0x1c                ; 020C92F8 1c20a0e3
	mov      r3, #0x20                ; 020C92FC 2030a0e3
	bl       Sub_020B8650             ; 020C9300 d2bcffeb
.loc_020C9304:
	mvn      r4, #0                   ; 020C9304 0040e0e3
	cmp      r6, r4                   ; 020C9308 040056e1
	addeq    sp, sp, #0x44            ; 020C930C 44d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C9310 f08fbd08
	mov      r0, r6                   ; 020C9314 0600a0e1
	bl       ItemGetRecord            ; 020C9318 718dffeb
	movs     r6, r0                   ; 020C931C 0060b0e1
	addeq    sp, sp, #0x44            ; 020C9320 44d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C9324 f08fbd08
	ldrsh    r0, [r6, #4]             ; 020C9328 f400d6e1
	bl       MsgGetStringBank7        ; 020C932C 50f400eb
	ldr      r2, [sl, #0x8c]          ; 020C9330 8c209ae5
	str      r0, [sp, #0x10]          ; 020C9334 10008de5
	ldrsh    r1, [r6, #6]             ; 020C9338 f610d6e1
	ldr      r0, [r2, #0x18c]         ; 020C933C 8c0192e5
	bl       Format_0210659C          ; 020C9340 95f400eb
	mov      fp, r0                   ; 020C9344 00b0a0e1
	ldr      r0, [sp, #0x10]          ; 020C9348 10009de5
	cmp      r0, #0                   ; 020C934C 000050e3
	cmpne    fp, #0                   ; 020C9350 00005b13
	addeq    sp, sp, #0x44            ; 020C9354 44d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C9358 f08fbd08
	ldr      r0, [sl, #0x8c]          ; 020C935C 8c009ae5
	ldr      r0, [r0, #0x14]          ; 020C9360 140090e5
	bl       CanvasClear              ; 020C9364 d9fffeeb
	ldr      r0, [sl, #0x8c]          ; 020C9368 8c009ae5
	ldr      r0, [r0]                 ; 020C936C 000090e5
	bl       CanvasClear              ; 020C9370 d6fffeeb
	ldr      r0, [sl, #0x8c]          ; 020C9374 8c009ae5
	ldr      r0, [r0, #4]             ; 020C9378 040090e5
	bl       CanvasClear              ; 020C937C d3fffeeb
	ldr      r0, [sl, #0x8c]          ; 020C9380 8c009ae5
	ldr      r0, [r0, #0x10]          ; 020C9384 100090e5
	bl       CanvasClear              ; 020C9388 d0fffeeb
	ldr      r1, [sl, #0x8c]          ; 020C938C 8c109ae5
	mov      r0, fp                   ; 020C9390 0b00a0e1
	ldr      fp, [r1, #0x224]         ; 020C9394 24b291e5
	mov      r1, fp                   ; 020C9398 0b10a0e1
	add      r2, fp, #0x40            ; 020C939C 40208be2
	bl       Sub_02090718             ; 020C93A0 dc1cffeb
	mov      r1, #0                   ; 020C93A4 0010a0e3
	ldr      r0, [sl, #0x8c]          ; 020C93A8 8c009ae5
	mov      r2, r1                   ; 020C93AC 0120a0e1
	ldr      r0, [r0, #0x14]          ; 020C93B0 140090e5
	mov      r3, r1                   ; 020C93B4 0130a0e1
	str      r0, [sp, #0xc]           ; 020C93B8 0c008de5
	ldr      r0, [sp, #0x10]          ; 020C93BC 10009de5
	str      r4, [sp]                 ; 020C93C0 00408de5
	str      r0, [sp, #4]             ; 020C93C4 04008de5
	ldr      r0, [sp, #0xc]           ; 020C93C8 0c009de5
	bl       CanvasDrawText           ; 020C93CC aafffeeb
	ldr      r0, [sp, #0xc]           ; 020C93D0 0c009de5
	bl       CanvasUpload             ; 020C93D4 b2fffeeb
	mov      r1, #0                   ; 020C93D8 0010a0e3
	ldr      r0, [sl, #0x8c]          ; 020C93DC 8c009ae5
	mov      r2, r1                   ; 020C93E0 0120a0e1
	ldr      r0, [r0]                 ; 020C93E4 000090e5
	mov      r3, r1                   ; 020C93E8 0130a0e1
	str      r0, [sp, #8]             ; 020C93EC 08008de5
	stm      sp, {r4, fp}             ; 020C93F0 10088de8
	bl       CanvasDrawText           ; 020C93F4 a0fffeeb
	ldr      r0, [sp, #8]             ; 020C93F8 08009de5
	bl       CanvasUpload             ; 020C93FC a8fffeeb
	mov      r1, #0                   ; 020C9400 0010a0e3
	ldr      r2, [sl, #0x8c]          ; 020C9404 8c209ae5
	add      r0, fp, #0x40            ; 020C9408 40008be2
	ldr      fp, [r2, #4]             ; 020C940C 04b092e5
	mov      r2, r1                   ; 020C9410 0120a0e1
	str      r4, [sp]                 ; 020C9414 00408de5
	str      r0, [sp, #4]             ; 020C9418 04008de5
	mov      r0, fp                   ; 020C941C 0b00a0e1
	mov      r3, r1                   ; 020C9420 0130a0e1
	bl       CanvasDrawText           ; 020C9424 94fffeeb
	mov      r0, fp                   ; 020C9428 0b00a0e1
	bl       CanvasUpload             ; 020C942C 9cfffeeb
	mov      r4, #8                   ; 020C9430 0840a0e3
	mov      fp, #0x10                ; 020C9434 10b0a0e3
	str      r4, [sp]                 ; 020C9438 00408de5
	mov      r0, #0                   ; 020C943C 0000a0e3
	str      r0, [sp, #4]             ; 020C9440 04008de5
	ldr      r0, [sl, #0x8c]          ; 020C9444 8c009ae5
	ldrsh    r1, [sp, #0x18]          ; 020C9448 f811dde1
	ldr      r0, [r0, #0x10]          ; 020C944C 100090e5
	mov      r2, fp                   ; 020C9450 0b20a0e1
	mov      r3, #0                   ; 020C9454 0030a0e3
	bl       CanvasDrawNumber         ; 020C9458 4ebcffeb
	str      r4, [sp]                 ; 020C945C 00408de5
	mov      r0, #0                   ; 020C9460 0000a0e3
	str      r0, [sp, #4]             ; 020C9464 04008de5
	ldr      r0, [sl, #0x8c]          ; 020C9468 8c009ae5
	ldrsh    r1, [sp, #0x1a]          ; 020C946C fa11dde1
	ldr      r0, [r0, #0x10]          ; 020C9470 100090e5
	mov      r2, fp                   ; 020C9474 0b20a0e1
	mov      r3, fp                   ; 020C9478 0b30a0e1
	bl       CanvasDrawNumber         ; 020C947C 45bcffeb
	str      r4, [sp]                 ; 020C9480 00408de5
	mov      r0, #0                   ; 020C9484 0000a0e3
	str      r0, [sp, #4]             ; 020C9488 04008de5
	ldr      r0, [sl, #0x8c]          ; 020C948C 8c009ae5
	ldrsh    r1, [sp, #0x1c]          ; 020C9490 fc11dde1
	ldr      r0, [r0, #0x10]          ; 020C9494 100090e5
	mov      r2, fp                   ; 020C9498 0b20a0e1
	mov      r3, #0x20                ; 020C949C 2030a0e3
	bl       CanvasDrawNumber         ; 020C94A0 3cbcffeb
	ldr      r0, [r6, #0xc]           ; 020C94A4 0c0096e5
	cmp      r5, #0                   ; 020C94A8 000055e3
	ldrsh    r1, [r0, #4]             ; 020C94AC f410d0e1
	ldrsheq  r0, [sp, #0x20]          ; 020C94B0 f002dd01
	ldr      fp, [pc, #0x234]         ; 020C94B4 34b29fe5
	ldrshne  r0, [sp, #0x1e]          ; 020C94B8 fe01dd11
	add      r0, r1, r0               ; 020C94BC 000081e0
	lsl      r0, r0, #0x10            ; 020C94C0 0008a0e1
	asr      r4, r0, #0x10            ; 020C94C4 4048a0e1
	cmp      r4, #0                   ; 020C94C8 000054e3
	ble      .loc_020C9534            ; 020C94CC 180000da
	cmp      r4, r7                   ; 020C94D0 070054e1
	ldrgt    r0, [sl, #0x8c]          ; 020C94D4 8c009ac5
	mov      r1, #3                   ; 020C94D8 0310a0e3
	addgt    r0, r0, #0x200           ; 020C94DC 020c80c2
	ldrshgt  r1, [r0, #0x18]          ; 020C94E0 f811d0c1
	bgt      .loc_020C94F8            ; 020C94E4 030000ca
	cmp      r4, r7                   ; 020C94E8 070054e1
	ldrlt    r0, [sl, #0x8c]          ; 020C94EC 8c009ab5
	addlt    r0, r0, #0x200           ; 020C94F0 020c80b2
	ldrshlt  r1, [r0, #0x1a]          ; 020C94F4 fa11d0b1
.loc_020C94F8:
	ldr      r0, [sl, #0x8c]          ; 020C94F8 8c009ae5
	ldr      r0, [r0, #0x10]          ; 020C94FC 100090e5
	bl       Thunk_020B8344           ; 020C9500 8fbbffeb
	ldr      r0, [sl, #0x8c]          ; 020C9504 8c009ae5
	cmp      r4, fp                   ; 020C9508 0b0054e1
	movge    r4, fp                   ; 020C950C 0b40a0a1
	ldr      r0, [r0, #0x10]          ; 020C9510 100090e5
	mov      r1, r4                   ; 020C9514 0410a0e1
	mov      r2, #0x1c                ; 020C9518 1c20a0e3
	mov      r3, #0                   ; 020C951C 0030a0e3
	bl       Sub_020B8650             ; 020C9520 4abcffeb
	ldr      r0, [sl, #0x8c]          ; 020C9524 8c009ae5
	mov      r1, #3                   ; 020C9528 0310a0e3
	ldr      r0, [r0, #0x10]          ; 020C952C 100090e5
	bl       Thunk_020B8344           ; 020C9530 83bbffeb
.loc_020C9534:
	ldr      r0, [r6, #0xc]           ; 020C9534 0c0096e5
	cmp      r5, #0                   ; 020C9538 000055e3
	ldrsh    r1, [r0, #6]             ; 020C953C f610d0e1
	ldrsheq  r0, [sp, #0x24]          ; 020C9540 f402dd01
	ldrshne  r0, [sp, #0x22]          ; 020C9544 f202dd11
	add      r0, r1, r0               ; 020C9548 000081e0
	lsl      r0, r0, #0x10            ; 020C954C 0008a0e1
	asr      r4, r0, #0x10            ; 020C9550 4048a0e1
	cmp      r4, #0                   ; 020C9554 000054e3
	ble      .loc_020C95C0            ; 020C9558 180000da
	cmp      r4, sb                   ; 020C955C 090054e1
	ldrgt    r0, [sl, #0x8c]          ; 020C9560 8c009ac5
	mov      r1, #3                   ; 020C9564 0310a0e3
	addgt    r0, r0, #0x200           ; 020C9568 020c80c2
	ldrshgt  r1, [r0, #0x18]          ; 020C956C f811d0c1
	bgt      .loc_020C9584            ; 020C9570 030000ca
	cmp      r4, sb                   ; 020C9574 090054e1
	ldrlt    r0, [sl, #0x8c]          ; 020C9578 8c009ab5
	addlt    r0, r0, #0x200           ; 020C957C 020c80b2
	ldrshlt  r1, [r0, #0x1a]          ; 020C9580 fa11d0b1
.loc_020C9584:
	ldr      r0, [sl, #0x8c]          ; 020C9584 8c009ae5
	ldr      r0, [r0, #0x10]          ; 020C9588 100090e5
	bl       Thunk_020B8344           ; 020C958C 6cbbffeb
	ldr      r0, [sl, #0x8c]          ; 020C9590 8c009ae5
	cmp      r4, fp                   ; 020C9594 0b0054e1
	movge    r4, fp                   ; 020C9598 0b40a0a1
	ldr      r0, [r0, #0x10]          ; 020C959C 100090e5
	mov      r1, r4                   ; 020C95A0 0410a0e1
	mov      r2, #0x1c                ; 020C95A4 1c20a0e3
	mov      r3, #0x10                ; 020C95A8 1030a0e3
	bl       Sub_020B8650             ; 020C95AC 27bcffeb
	ldr      r0, [sl, #0x8c]          ; 020C95B0 8c009ae5
	mov      r1, #3                   ; 020C95B4 0310a0e3
	ldr      r0, [r0, #0x10]          ; 020C95B8 100090e5
	bl       Thunk_020B8344           ; 020C95BC 60bbffeb
.loc_020C95C0:
	ldr      r0, [r6, #0xc]           ; 020C95C0 0c0096e5
	cmp      r5, #0                   ; 020C95C4 000055e3
	ldrsh    r1, [r0, #8]             ; 020C95C8 f810d0e1
	ldrsheq  r0, [sp, #0x28]          ; 020C95CC f802dd01
	ldrshne  r0, [sp, #0x26]          ; 020C95D0 f602dd11
	add      r0, r1, r0               ; 020C95D4 000081e0
	lsl      r0, r0, #0x10            ; 020C95D8 0008a0e1
	asr      r4, r0, #0x10            ; 020C95DC 4048a0e1
	cmp      r4, #0                   ; 020C95E0 000054e3
	ble      .loc_020C964C            ; 020C95E4 180000da
	cmp      r4, r8                   ; 020C95E8 080054e1
	ldrgt    r0, [sl, #0x8c]          ; 020C95EC 8c009ac5
	mov      r1, #3                   ; 020C95F0 0310a0e3
	addgt    r0, r0, #0x200           ; 020C95F4 020c80c2
	ldrshgt  r1, [r0, #0x18]          ; 020C95F8 f811d0c1
	bgt      .loc_020C9610            ; 020C95FC 030000ca
	cmp      r4, r8                   ; 020C9600 080054e1
	ldrlt    r0, [sl, #0x8c]          ; 020C9604 8c009ab5
	addlt    r0, r0, #0x200           ; 020C9608 020c80b2
	ldrshlt  r1, [r0, #0x1a]          ; 020C960C fa11d0b1
.loc_020C9610:
	ldr      r0, [sl, #0x8c]          ; 020C9610 8c009ae5
	ldr      r0, [r0, #0x10]          ; 020C9614 100090e5
	bl       Thunk_020B8344           ; 020C9618 49bbffeb
	ldr      r0, [sl, #0x8c]          ; 020C961C 8c009ae5
	cmp      r4, fp                   ; 020C9620 0b0054e1
	movge    r4, fp                   ; 020C9624 0b40a0a1
	ldr      r0, [r0, #0x10]          ; 020C9628 100090e5
	mov      r1, r4                   ; 020C962C 0410a0e1
	mov      r2, #0x1c                ; 020C9630 1c20a0e3
	mov      r3, #0x20                ; 020C9634 2030a0e3
	bl       Sub_020B8650             ; 020C9638 04bcffeb
	ldr      r0, [sl, #0x8c]          ; 020C963C 8c009ae5
	mov      r1, #3                   ; 020C9640 0310a0e3
	ldr      r0, [r0, #0x10]          ; 020C9644 100090e5
	bl       Thunk_020B8344           ; 020C9648 3dbbffeb
.loc_020C964C:
	ldr      r0, [sl, #0x8c]          ; 020C964C 8c009ae5
	mov      r4, #2                   ; 020C9650 0240a0e3
	ldr      r0, [r0, #0x2c]          ; 020C9654 2c0090e5
	mov      r1, r4                   ; 020C9658 0410a0e1
	bl       ObjFlagsClear            ; 020C965C 92eefeeb
	ldr      r0, [sl, #0x8c]          ; 020C9660 8c009ae5
	mov      r1, r4                   ; 020C9664 0410a0e1
	ldr      r0, [r0, #0x30]          ; 020C9668 300090e5
	bl       ObjFlagsClear            ; 020C966C 8eeefeeb
	ldr      r0, [sl, #0x8c]          ; 020C9670 8c009ae5
	mov      r1, r4                   ; 020C9674 0410a0e1
	ldr      r0, [r0, #0x34]          ; 020C9678 340090e5
	bl       ObjFlagsClear            ; 020C967C 8aeefeeb
	ldr      r0, [sl, #0x8c]          ; 020C9680 8c009ae5
	mov      r1, r4                   ; 020C9684 0410a0e1
	ldr      r0, [r0, #0x38]          ; 020C9688 380090e5
	bl       ObjFlagsClear            ; 020C968C 86eefeeb
	ldr      r0, [sl, #0x8c]          ; 020C9690 8c009ae5
	mov      r1, r4                   ; 020C9694 0410a0e1
	ldr      r0, [r0, #0x3c]          ; 020C9698 3c0090e5
	bl       ObjFlagsClear            ; 020C969C 82eefeeb
	ldr      r0, [r6, #0xc]           ; 020C96A0 0c0096e5
	ldrsh    r0, [r0]                 ; 020C96A4 f000d0e1
	bl       Sub_020C8200             ; 020C96A8 d4faffeb
	mov      r1, r0                   ; 020C96AC 0010a0e1
	sub      r0, r4, #3               ; 020C96B0 030044e2
	cmp      r1, r0                   ; 020C96B4 000051e1
	beq      .loc_020C96C8            ; 020C96B8 0200000a
	ldr      r0, [sl, #0x8c]          ; 020C96BC 8c009ae5
	ldr      r0, [r0, #0x2c]          ; 020C96C0 2c0090e5
	bl       ObjSetAnim               ; 020C96C4 0deefeeb
.loc_020C96C8:
	ldrsb    r1, [r6, #2]             ; 020C96C8 d210d6e1
	add      r2, sp, #0x2a            ; 020C96CC 2a208de2
	mov      r0, #7                   ; 020C96D0 0700a0e3
	bl       Sub_020C6E30             ; 020C96D4 d5f5ffeb
	ldr      r0, [sl, #0x8c]          ; 020C96D8 8c009ae5
	ldrh     r1, [sp, #0x42]          ; 020C96DC b214dde1
	ldr      r0, [r0, #0x30]          ; 020C96E0 300090e5
	bl       ObjSetAnim               ; 020C96E4 05eefeeb
	add      sp, sp, #0x44            ; 020C96E8 44d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C96EC f08fbde8
	.word    0x000003E7          ; 020C96F0


MenuEquipmentListStart::
; Contains a loop
; arm at 0x020C96F4, 0x318 bytes
; calls: MenuSub_020CA080, UiBackgroundLoad, MenuSub_020CA0C8, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA0B8, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020C96F4 f8432de9
	sub      sp, sp, #8               ; 020C96F8 08d04de2
	mov      r4, r0                   ; 020C96FC 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020C9700 8c0094e5
	mov      r8, #0                   ; 020C9704 0080a0e3
	mvn      r1, #0                   ; 020C9708 0010e0e3
	add      r0, r0, #0x200           ; 020C970C 020c80e2
	strh     r1, [r0, #0x18]          ; 020C9710 b811c0e1
	ldr      r0, [r4, #0x8c]          ; 020C9714 8c0094e5
	mov      r5, r8                   ; 020C9718 0850a0e1
	add      r0, r0, #0x200           ; 020C971C 020c80e2
	strh     r8, [r0, #0x1a]          ; 020C9720 ba81c0e1
	ldr      r0, [r4, #0x8c]          ; 020C9724 8c0094e5
	mov      r7, #1                   ; 020C9728 0170a0e3
	add      r0, r0, #0x200           ; 020C972C 020c80e2
	strh     r8, [r0, #0x1c]          ; 020C9730 bc81c0e1
	ldr      r1, [r4, #0x44]          ; 020C9734 441094e5
	ldr      r0, [r4, #0x8c]          ; 020C9738 8c0094e5
	ldrsh    r1, [r1]                 ; 020C973C f010d1e1
	add      r1, r4, r1, lsl #2       ; 020C9740 011184e0
	ldr      r1, [r1, #0x74]          ; 020C9744 741091e5
	str      r1, [r0, #0x1cc]         ; 020C9748 cc1180e5
	ldr      r0, [r4, #0x34]          ; 020C974C 340094e5
	cmp      r0, #0x11                ; 020C9750 110050e3
	mov      r0, r5                   ; 020C9754 0500a0e1
	moveq    r8, r7                   ; 020C9758 0780a001
	bl       MenuSub_020CA080         ; 020C975C 470200eb
	mov      r6, #1                   ; 020C9760 0160a0e3
	mov      r1, r0                   ; 020C9764 0010a0e1
	mov      r0, r4                   ; 020C9768 0400a0e1
	mov      r2, r6                   ; 020C976C 0620a0e1
	bl       UiBackgroundLoad         ; 020C9770 b6f9ffeb
	mov      r0, r6                   ; 020C9774 0600a0e1
	bl       MenuSub_020CA0C8         ; 020C9778 520200eb
	sub      r1, r6, #2               ; 020C977C 021046e2
	str      r1, [sp]                 ; 020C9780 00108de5
	str      r1, [sp, #4]             ; 020C9784 04108de5
	ldr      r1, [r4, #0x20]          ; 020C9788 201094e5
	ldr      r2, [r4, #0x24]          ; 020C978C 242094e5
	ldr      r3, [r4, #0x28]          ; 020C9790 283094e5
	lsl      r1, r1, #0x10            ; 020C9794 0118a0e1
	lsl      r2, r2, #0x10            ; 020C9798 0228a0e1
	lsl      r3, r3, #0x10            ; 020C979C 0338a0e1
	asr      r1, r1, #0x10            ; 020C97A0 4118a0e1
	asr      r2, r2, #0x10            ; 020C97A4 4228a0e1
	asr      r3, r3, #0x10            ; 020C97A8 4338a0e1
	bl       ResourceLoadFromTemplate ; 020C97AC 1ebaffeb
	mov      r0, r5                   ; 020C97B0 0500a0e1
	bl       ResourceRefAcquire       ; 020C97B4 5cfdfeeb
	mov      r0, #8                   ; 020C97B8 0800a0e3
	bl       MenuSub_020CA0B8         ; 020C97BC 3d0200eb
	mov      r1, r0                   ; 020C97C0 0010a0e1
	ldr      r0, [r4, #0x28]          ; 020C97C4 280094e5
	lsl      r0, r0, #0x10            ; 020C97C8 0008a0e1
	asr      r0, r0, #0x10            ; 020C97CC 4008a0e1
	str      r0, [sp]                 ; 020C97D0 00008de5
	ldr      r3, [r4, #0x24]          ; 020C97D4 243094e5
	ldr      r0, [r4, #0x8c]          ; 020C97D8 8c0094e5
	ldr      r2, [r4, #0x20]          ; 020C97DC 202094e5
	sub      r3, r3, #1               ; 020C97E0 013043e2
	lsl      r2, r2, #0x10            ; 020C97E4 0228a0e1
	lsl      r3, r3, #0x10            ; 020C97E8 0338a0e1
	ldr      r0, [r0]                 ; 020C97EC 000090e5
	asr      r2, r2, #0x10            ; 020C97F0 4228a0e1
	asr      r3, r3, #0x10            ; 020C97F4 4338a0e1
	bl       CanvasCreateFromTemplate ; 020C97F8 c8baffeb
	ldr      r0, [r4, #0x8c]          ; 020C97FC 8c0094e5
	ldr      r0, [r0]                 ; 020C9800 000090e5
	bl       CanvasClear              ; 020C9804 b1fefeeb
	mov      r0, r4                   ; 020C9808 0400a0e1
	mov      r1, r6                   ; 020C980C 0610a0e1
	bl       UiMsgSlotLoad            ; 020C9810 31faffeb
	ldr      r1, [r4, #0x8c]          ; 020C9814 8c1094e5
	cmp      r8, #1                   ; 020C9818 010058e3
	ldr      r2, [r1, #0x1cc]         ; 020C981C cc2191e5
	moveq    r6, #2                   ; 020C9820 0260a003
	ldrsh    r2, [r2, #0xc]           ; 020C9824 fc20d2e1
	mov      r0, r4                   ; 020C9828 0400a0e1
	mov      r1, r6                   ; 020C982C 0610a0e1
	bl       UiBuildItemList          ; 020C9830 97f6ffeb
	ldr      r1, [r4, #0x8c]          ; 020C9834 8c1094e5
	add      r1, r1, #0x200           ; 020C9838 021c81e2
	strh     r0, [r1, #0x10]          ; 020C983C b001c1e1
	ldr      r0, [r4, #0x8c]          ; 020C9840 8c0094e5
	add      r0, r0, #0x200           ; 020C9844 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020C9848 f001d0e1
	cmp      r0, #1                   ; 020C984C 010050e3
	ble      .loc_020C9860            ; 020C9850 020000da
	mov      r0, r4                   ; 020C9854 0400a0e1
	mov      r1, #2                   ; 020C9858 0210a0e3
	bl       MenuSub_020C79A0         ; 020C985C 4ff8ffeb
.loc_020C9860:
	mov      r0, r4                   ; 020C9860 0400a0e1
	mov      r1, r7                   ; 020C9864 0710a0e1
	mov      r2, #0x47                ; 020C9868 4720a0e3
	bl       UiMsgSlotGetString       ; 020C986C 34faffeb
	ldr      r1, [r4, #0x8c]          ; 020C9870 8c1094e5
	mov      r2, r5                   ; 020C9874 0520a0e1
	add      r1, r1, #0x200           ; 020C9878 021c81e2
	ldrsh    r1, [r1, #0x10]          ; 020C987C f011d1e1
	mov      r3, r5                   ; 020C9880 0530a0e1
	str      r1, [sp]                 ; 020C9884 00108de5
	str      r0, [sp, #4]             ; 020C9888 04008de5
	mov      r0, r4                   ; 020C988C 0400a0e1
	mov      r1, #4                   ; 020C9890 0410a0e3
	bl       MenuSub_020C67B0         ; 020C9894 c5f3ffeb
	ldr      r0, [r4, #0x8c]          ; 020C9898 8c0094e5
	add      r0, r0, #0x200           ; 020C989C 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020C98A0 f001d0e1
	cmp      r0, #0                   ; 020C98A4 000050e3
	bne      .loc_020C98B4            ; 020C98A8 0100001a
	mov      r0, r7                   ; 020C98AC 0700a0e1
	b        .loc_020C98B8            ; 020C98B0 000000ea
.loc_020C98B4:
	mov      r0, r5                   ; 020C98B4 0500a0e1
.loc_020C98B8:
	bl       Sub_020930A8             ; 020C98B8 fa25ffeb
	mov      sb, #0                   ; 020C98BC 0090a0e3
	mov      r0, r4                   ; 020C98C0 0400a0e1
	mov      r1, sb                   ; 020C98C4 0910a0e1
	bl       UiObjSlotsResetOrFree    ; 020C98C8 9ff4ffeb
	mov      r0, #6                   ; 020C98CC 0600a0e3
	bl       MenuSub_020CA094         ; 020C98D0 ef0100eb
	mov      r1, r0                   ; 020C98D4 0010a0e1
	mov      r0, r4                   ; 020C98D8 0400a0e1
	mov      r2, #1                   ; 020C98DC 0120a0e3
	bl       UiCreateObjects          ; 020C98E0 0ef5ffeb
	mov      r6, #5                   ; 020C98E4 0560a0e3
.loc_020C98E8:
	mov      r0, sb                   ; 020C98E8 0900a0e1
	mov      r5, #0                   ; 020C98EC 0050a0e3
	bl       MenuSub_020CA0EC         ; 020C98F0 fd0100eb
	ldr      r1, [r4, #0x20]          ; 020C98F4 201094e5
	ldr      r2, [r4, #0x2c]          ; 020C98F8 2c2094e5
	lsl      r1, r1, #0x10            ; 020C98FC 0118a0e1
	lsl      r2, r2, #0x10            ; 020C9900 0228a0e1
	mov      r3, r6                   ; 020C9904 0630a0e1
	asr      r1, r1, #0x10            ; 020C9908 4118a0e1
	asr      r2, r2, #0x10            ; 020C990C 4228a0e1
	bl       MenuSub_020B8E74         ; 020C9910 57bdffeb
	add      r1, sb, #1               ; 020C9914 011089e2
	ldr      r2, [r4, #0x8c]          ; 020C9918 8c2094e5
	lsl      r1, r1, #0x10            ; 020C991C 0118a0e1
	add      r2, r2, sb, lsl #2       ; 020C9920 092182e0
	asr      sb, r1, #0x10            ; 020C9924 4198a0e1
	str      r0, [r2, #0x124]         ; 020C9928 240182e5
	cmp      sb, #2                   ; 020C992C 020059e3
	blt      .loc_020C98E8            ; 020C9930 ecffffba
	mov      r0, r4                   ; 020C9934 0400a0e1
	mov      r1, r7                   ; 020C9938 0710a0e1
	mov      r2, #0x38                ; 020C993C 3820a0e3
	bl       UiMsgSlotGetString       ; 020C9940 fff9ffeb
	ldr      r2, [r4, #0x8c]          ; 020C9944 8c2094e5
	mov      r1, r0                   ; 020C9948 0010a0e1
	ldr      r0, [r2, #0x124]         ; 020C994C 240192e5
	bl       MenuSub_020B8F30         ; 020C9950 76bdffeb
	mov      r6, #0x37                ; 020C9954 3760a0e3
	mov      r0, r4                   ; 020C9958 0400a0e1
	mov      r1, r7                   ; 020C995C 0710a0e1
	mov      r2, r6                   ; 020C9960 0620a0e1
	bl       UiMsgSlotGetString       ; 020C9964 f6f9ffeb
	mov      r1, r0                   ; 020C9968 0010a0e1
	ldr      r0, [r4, #0x8c]          ; 020C996C 8c0094e5
	ldr      r0, [r0, #0x128]         ; 020C9970 280190e5
	bl       MenuSub_020B8F30         ; 020C9974 6dbdffeb
	add      r0, r8, #7               ; 020C9978 070088e2
	lsl      r0, r0, #1               ; 020C997C 8000a0e1
	bl       MenuSub_020CA0A4         ; 020C9980 c70100eb
	mov      r2, r0                   ; 020C9984 0020a0e1
	mov      r1, r7                   ; 020C9988 0710a0e1
	mov      r0, r4                   ; 020C998C 0400a0e1
	bl       UiMsgSlotGetString       ; 020C9990 ebf9ffeb
	ldr      r2, [r4, #0x8c]          ; 020C9994 8c2094e5
	sub      r6, r6, #0x38            ; 020C9998 386046e2
	ldr      r7, [r2]                 ; 020C999C 007092e5
	mov      r1, r5                   ; 020C99A0 0510a0e1
	str      r6, [sp]                 ; 020C99A4 00608de5
	str      r0, [sp, #4]             ; 020C99A8 04008de5
	mov      r2, r5                   ; 020C99AC 0520a0e1
	mov      r0, r7                   ; 020C99B0 0700a0e1
	mov      r3, r5                   ; 020C99B4 0530a0e1
	bl       CanvasDrawText           ; 020C99B8 2ffefeeb
	mov      r0, r7                   ; 020C99BC 0700a0e1
	bl       CanvasUpload             ; 020C99C0 37fefeeb
	mov      r0, r4                   ; 020C99C4 0400a0e1
	bl       MenuSub_020C879C         ; 020C99C8 73fbffeb
	ldr      r0, [r4, #0x8c]          ; 020C99CC 8c0094e5
	mov      r2, r5                   ; 020C99D0 0520a0e1
	mov      r3, r6                   ; 020C99D4 0630a0e1
	mov      r1, #0xf                 ; 020C99D8 0f10a0e3
	add      r0, r0, #0x19c           ; 020C99DC 670f80e2
	bl       Sub_020B8A78             ; 020C99E0 24bcffeb
	ldr      r1, [r4, #0x8c]          ; 020C99E4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020C99E8 d40191e5
	orr      r0, r0, #1               ; 020C99EC 010080e3
	str      r0, [r1, #0x1d4]         ; 020C99F0 d40181e5
	ldr      r1, [r4, #0x8c]          ; 020C99F4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020C99F8 d40191e5
	orr      r0, r0, #2               ; 020C99FC 020080e3
	str      r0, [r1, #0x1d4]         ; 020C9A00 d40181e5
	add      sp, sp, #8               ; 020C9A04 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020C9A08 f883bde8


MenuEquipmentListUpdate::
; General logic (not yet identified)
; arm at 0x020C9A0C, 0x40 bytes
; calls: TaskGetCurrent, MenuSub_020C9AC4, MenuSub_020C9D74, MenuSub_020C9F00
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020C9A0C 10402de9
	bl       TaskGetCurrent           ; 020C9A10 cabdfeeb
	mov      r4, r0                   ; 020C9A14 0040a0e1
	ldr      r1, [r4, #0x8c]          ; 020C9A18 8c1094e5
	ldr      r1, [r1, #0x1d4]         ; 020C9A1C d41191e5
	tst      r1, #4                   ; 020C9A20 040011e3
	popne    {r4, pc}                 ; 020C9A24 1080bd18
	bl       MenuSub_020C9AC4         ; 020C9A28 250000eb
	ldr      r0, [r4, #0x34]          ; 020C9A2C 340094e5
	cmp      r0, #0xf                 ; 020C9A30 0f0050e3
	mov      r0, r4                   ; 020C9A34 0400a0e1
	bne      .loc_020C9A44            ; 020C9A38 0100001a
	bl       MenuSub_020C9D74         ; 020C9A3C cc0000eb
	pop      {r4, pc}                 ; 020C9A40 1080bde8
.loc_020C9A44:
	bl       MenuSub_020C9F00         ; 020C9A44 2d0100eb
	pop      {r4, pc}                 ; 020C9A48 1080bde8


MenuEquipmentListEnd::
; Contains a loop
; arm at 0x020C9A4C, 0x78 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, Sub_02092F3C, UiObjSlotsResetOrFree, MenuSub_020B8F48, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C9A4C 38402de9
	bl       TaskGetCurrent           ; 020C9A50 babdfeeb
	mov      r4, r0                   ; 020C9A54 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020C9A58 8c0094e5
	ldr      r0, [r0]                 ; 020C9A5C 000090e5
	bl       CanvasFree               ; 020C9A60 28baffeb
	mov      r5, #0                   ; 020C9A64 0050a0e3
	mov      r0, r5                   ; 020C9A68 0500a0e1
	bl       ResourceRefRelease       ; 020C9A6C ccfcfeeb
	bl       Sub_02092F3C             ; 020C9A70 3125ffeb
	mov      r0, r4                   ; 020C9A74 0400a0e1
	mov      r1, #1                   ; 020C9A78 0110a0e3
	bl       UiObjSlotsResetOrFree    ; 020C9A7C 32f4ffeb
.loc_020C9A80:
	ldr      r0, [r4, #0x8c]          ; 020C9A80 8c0094e5
	add      r0, r0, r5, lsl #2       ; 020C9A84 050180e0
	ldr      r0, [r0, #0x124]         ; 020C9A88 240190e5
	bl       MenuSub_020B8F48         ; 020C9A8C 2dbdffeb
	add      r0, r5, #1               ; 020C9A90 010085e2
	lsl      r0, r0, #0x10            ; 020C9A94 0008a0e1
	asr      r5, r0, #0x10            ; 020C9A98 4058a0e1
	cmp      r5, #2                   ; 020C9A9C 020055e3
	blt      .loc_020C9A80            ; 020C9AA0 f6ffffba
	mov      r5, #1                   ; 020C9AA4 0150a0e3
	mov      r0, r4                   ; 020C9AA8 0400a0e1
	mov      r1, r5                   ; 020C9AAC 0510a0e1
	bl       UiBackgroundFree         ; 020C9AB0 11f9ffeb
	mov      r0, r4                   ; 020C9AB4 0400a0e1
	mov      r1, r5                   ; 020C9AB8 0510a0e1
	bl       UiMsgSlotFree            ; 020C9ABC 9af9ffeb
	pop      {r3, r4, r5, pc}         ; 020C9AC0 3880bde8


MenuSub_020C9AC4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020C9AC4, 0x268 bytes
; calls: Sub_020B8A98, Sub_0209310C, Sub_020936E4, ItemGetRecord, MsgGetStringBank7, Sub_02093398, MenuSub_020C6D98, Sub_0209320C ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C9AC4 f84f2de9
	sub      sp, sp, #0x10            ; 020C9AC8 10d04de2
	mov      sl, r0                   ; 020C9ACC 00a0a0e1
	ldr      r1, [sl, #0x8c]          ; 020C9AD0 8c109ae5
	add      r0, r1, #0x200           ; 020C9AD4 020c81e2
	ldrsh    r0, [r0, #0x10]          ; 020C9AD8 f001d0e1
	cmp      r0, #0                   ; 020C9ADC 000050e3
	addle    sp, sp, #0x10            ; 020C9AE0 10d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C9AE4 f88fbdd8
	add      r0, r1, #0x19c           ; 020C9AE8 670f81e2
	bl       Sub_020B8A98             ; 020C9AEC e9bbffeb
	ldr      r1, [sl, #0x8c]          ; 020C9AF0 8c109ae5
	add      r2, sp, #8               ; 020C9AF4 08208de2
	add      r0, r1, #0x100           ; 020C9AF8 010c81e2
	ldrsh    r0, [r0, #0xa2]          ; 020C9AFC f20ad0e1
	cmp      r0, #1                   ; 020C9B00 010050e3
	ldreq    r0, [r1, #0x1d4]         ; 020C9B04 d4019105
	orreq    r0, r0, #2               ; 020C9B08 02008003
	streq    r0, [r1, #0x1d4]         ; 020C9B0C d4018105
	add      r0, sp, #0xc             ; 020C9B10 0c008de2
	add      r1, sp, #0xa             ; 020C9B14 0a108de2
	bl       Sub_0209310C             ; 020C9B18 7b25ffeb
	bl       Sub_020936E4             ; 020C9B1C f026ffeb
	cmp      r0, #1                   ; 020C9B20 010050e3
	beq      .loc_020C9B3C            ; 020C9B24 0400000a
	ldr      r0, [sl, #0x8c]          ; 020C9B28 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020C9B2C d40190e5
	tst      r0, #1                   ; 020C9B30 010010e3
	addeq    sp, sp, #0x10            ; 020C9B34 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C9B38 f88fbd08
.loc_020C9B3C:
	ldr      r2, [sl, #0x8c]          ; 020C9B3C 8c209ae5
	ldrsh    r1, [sp, #0xc]           ; 020C9B40 fc10dde1
	add      r0, r2, #0x200           ; 020C9B44 020c82e2
	ldrsh    r0, [r0, #0x10]          ; 020C9B48 f001d0e1
	ldr      r6, [r2, #0x1c4]         ; 020C9B4C c46192e5
	cmp      r1, #0                   ; 020C9B50 000051e3
	str      r0, [sp, #4]             ; 020C9B54 04008de5
	mov      r8, #0                   ; 020C9B58 0080a0e3
	ble      .loc_020C9CA8            ; 020C9B5C 510000da
	mov      r4, r8                   ; 020C9B60 0840a0e1
	mov      fp, #1                   ; 020C9B64 01b0a0e3
.loc_020C9B68:
	ldrsh    r0, [sp, #0xa]           ; 020C9B68 fa00dde1
	mov      r5, #0                   ; 020C9B6C 0050a0e3
	add      r1, r8, r0               ; 020C9B70 001088e0
	mov      r0, #0x1c                ; 020C9B74 1c00a0e3
	mla      r2, r1, r0, r6           ; 020C9B78 916022e0
	ldrsh    r0, [r2, #4]             ; 020C9B7C f400d2e1
	cmp      r0, #0                   ; 020C9B80 000050e3
	beq      .loc_020C9B94            ; 020C9B84 0200000a
	ldrh     r0, [r2, #6]             ; 020C9B88 b600d2e1
	tst      r0, #1                   ; 020C9B8C 010010e3
	beq      .loc_020C9B98            ; 020C9B90 0000000a
.loc_020C9B94:
	mov      r5, #1                   ; 020C9B94 0150a0e3
.loc_020C9B98:
	ldrsh    r0, [r2]                 ; 020C9B98 f000d2e1
	bl       ItemGetRecord            ; 020C9B9C 508bffeb
	mov      r7, r0                   ; 020C9BA0 0070a0e1
	ldrsh    r0, [r7, #4]             ; 020C9BA4 f400d7e1
	bl       MsgGetStringBank7        ; 020C9BA8 31f200eb
	str      r0, [sp]                 ; 020C9BAC 00008de5
	mov      r0, r8                   ; 020C9BB0 0800a0e1
	mov      r1, r4                   ; 020C9BB4 0410a0e1
	mov      r2, #0x20                ; 020C9BB8 2020a0e3
	mov      r3, r5                   ; 020C9BBC 0530a0e1
	bl       Sub_02093398             ; 020C9BC0 f425ffeb
	ldr      r0, [r7, #0xc]           ; 020C9BC4 0c0097e5
	ldrh     r0, [r0]                 ; 020C9BC8 b000d0e1
	bl       MenuSub_020C6D98         ; 020C9BCC 71f4ffeb
	mov      r1, r0                   ; 020C9BD0 0010a0e1
	mov      r0, r8                   ; 020C9BD4 0800a0e1
	bl       Sub_0209320C             ; 020C9BD8 8b25ffeb
	mov      r0, #0xa                 ; 020C9BDC 0a00a0e3
	mul      r7, r8, r0               ; 020C9BE0 980007e0
	ldr      r1, [sl, #0x8c]          ; 020C9BE4 8c109ae5
	mov      r2, #0xa                 ; 020C9BE8 0a20a0e3
	ldr      r0, [r1, #0x224]         ; 020C9BEC 240291e5
	mov      r1, r4                   ; 020C9BF0 0410a0e1
	add      sb, r0, r7               ; 020C9BF4 079080e0
	mov      r0, sb                   ; 020C9BF8 0900a0e1
	bl       MiCpuFill8               ; 020C9BFC e1f8fceb
	ldrsh    r0, [sp, #0xa]           ; 020C9C00 fa00dde1
	mov      r1, sb                   ; 020C9C04 0910a0e1
	mov      r2, fp                   ; 020C9C08 0b20a0e1
	add      r3, r8, r0               ; 020C9C0C 003088e0
	mov      r0, #0x1c                ; 020C9C10 1c00a0e3
	mla      r0, r3, r0, r6           ; 020C9C14 936020e0
	ldrsh    r0, [r0, #4]             ; 020C9C18 f400d0e1
	bl       Sub_02093534             ; 020C9C1C 4426ffeb
	str      sb, [sp]                 ; 020C9C20 00908de5
	mov      r0, r8                   ; 020C9C24 0800a0e1
	mov      r1, fp                   ; 020C9C28 0b10a0e1
	mov      r2, #0x80                ; 020C9C2C 8020a0e3
	mov      r3, r5                   ; 020C9C30 0530a0e1
	bl       Sub_02093398             ; 020C9C34 d725ffeb
	ldr      r2, [sl, #0x8c]          ; 020C9C38 8c209ae5
	add      r0, r7, #0x3c            ; 020C9C3C 3c0087e2
	ldr      r3, [r2, #0x224]         ; 020C9C40 243292e5
	mov      r1, r4                   ; 020C9C44 0410a0e1
	add      r7, r3, r0               ; 020C9C48 007083e0
	mov      r2, #0xa                 ; 020C9C4C 0a20a0e3
	mov      r0, r7                   ; 020C9C50 0700a0e1
	bl       MiCpuFill8               ; 020C9C54 cbf8fceb
	ldrsh    r0, [sp, #0xa]           ; 020C9C58 fa00dde1
	mov      r1, r7                   ; 020C9C5C 0710a0e1
	mov      r2, fp                   ; 020C9C60 0b20a0e1
	add      r3, r8, r0               ; 020C9C64 003088e0
	mov      r0, #0x1c                ; 020C9C68 1c00a0e3
	mla      r0, r3, r0, r6           ; 020C9C6C 936020e0
	ldrsh    r0, [r0, #2]             ; 020C9C70 f200d0e1
	bl       Sub_02093534             ; 020C9C74 2e26ffeb
	str      r7, [sp]                 ; 020C9C78 00708de5
	mov      r3, r5                   ; 020C9C7C 0530a0e1
	mov      r0, r8                   ; 020C9C80 0800a0e1
	mov      r1, #2                   ; 020C9C84 0210a0e3
	mov      r2, #0xb8                ; 020C9C88 b820a0e3
	bl       Sub_02093398             ; 020C9C8C c125ffeb
	add      r0, r8, #1               ; 020C9C90 010088e2
	lsl      r0, r0, #0x10            ; 020C9C94 0008a0e1
	ldrsh    r1, [sp, #0xc]           ; 020C9C98 fc10dde1
	asr      r8, r0, #0x10            ; 020C9C9C 4088a0e1
	cmp      r1, r0, asr #16          ; 020C9CA0 400851e1
	bgt      .loc_020C9B68            ; 020C9CA4 afffffca
.loc_020C9CA8:
	ldrsh    r3, [sp, #0xa]           ; 020C9CA8 fa30dde1
	ldrsh    r2, [sp, #8]             ; 020C9CAC f820dde1
	ldr      r1, [sl, #0x8c]          ; 020C9CB0 8c109ae5
	mov      r0, #0x1c                ; 020C9CB4 1c00a0e3
	add      r2, r3, r2               ; 020C9CB8 022083e0
	mul      r0, r2, r0               ; 020C9CBC 920000e0
	ldrsh    r2, [r6, r0]             ; 020C9CC0 f02096e1
	ldr      r0, [sp, #4]             ; 020C9CC4 04009de5
	add      r1, r1, #0x200           ; 020C9CC8 021c81e2
	strh     r2, [r1, #0x18]          ; 020C9CCC b821c1e1
	ldr      r1, [sl, #0x8c]          ; 020C9CD0 8c109ae5
	ldrsh    r3, [sp, #0xa]           ; 020C9CD4 fa30dde1
	ldrsh    r2, [sp, #8]             ; 020C9CD8 f820dde1
	add      r1, r1, #0x200           ; 020C9CDC 021c81e2
	add      r2, r3, r2               ; 020C9CE0 022083e0
	strh     r2, [r1, #0x1a]          ; 020C9CE4 ba21c1e1
	ldr      r1, [sl, #0x8c]          ; 020C9CE8 8c109ae5
	ldrsh    r2, [sp, #8]             ; 020C9CEC f820dde1
	add      r1, r1, #0x200           ; 020C9CF0 021c81e2
	strh     r2, [r1, #0x1c]          ; 020C9CF4 bc21c1e1
	bl       Sub_02092F8C             ; 020C9CF8 a324ffeb
	ldr      r1, [sl, #0x8c]          ; 020C9CFC 8c109ae5
	mov      r2, #0                   ; 020C9D00 0020a0e3
	ldr      r0, [r1, #0x1d4]         ; 020C9D04 d40191e5
	sub      r3, r2, #1               ; 020C9D08 013042e2
	bic      r0, r0, #1               ; 020C9D0C 0100c0e3
	str      r0, [r1, #0x1d4]         ; 020C9D10 d40181e5
	ldr      r0, [sl, #0x8c]          ; 020C9D14 8c009ae5
	mov      r1, #0xf                 ; 020C9D18 0f10a0e3
	add      r0, r0, #0x19c           ; 020C9D1C 670f80e2
	bl       Sub_020B8A78             ; 020C9D20 54bbffeb
	add      sp, sp, #0x10            ; 020C9D24 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C9D28 f88fbde8


MenuSub_020C9D2C::
; General logic (not yet identified)
; arm at 0x020C9D2C, 0x48 bytes
; calls: Sub_020BBA54
; called from 2 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020C9D2C 00402de9
	sub      sp, sp, #0x14            ; 020C9D30 14d04de2
	mov      r3, #1                   ; 020C9D34 0130a0e3
	add      r2, sp, #4               ; 020C9D38 04208de2
	sub      ip, sp, #0xc             ; 020C9D3C 0cc04de2
	mov      lr, r0                   ; 020C9D40 00e0a0e1
	str      r3, [sp, #4]             ; 020C9D44 04308de5
	strh     r1, [sp, #0xc]           ; 020C9D48 bc10cde1
	ldm      r2, {r0, r1, r2, r3}     ; 020C9D4C 0f0092e8
	stm      ip, {r0, r1, r2, r3}     ; 020C9D50 0f008ce8
	ldr      r0, [lr, #0x1c]          ; 020C9D54 1c009ee5
	ldm      ip, {r1, r2, r3}         ; 020C9D58 0e009ce8
	rsb      r0, r0, #1               ; 020C9D5C 010060e2
	lsl      r0, r0, #0x10            ; 020C9D60 0008a0e1
	asr      r0, r0, #0x10            ; 020C9D64 4008a0e1
	bl       Sub_020BBA54             ; 020C9D68 39c7ffeb
	add      sp, sp, #0x14            ; 020C9D6C 14d08de2
	ldm      sp!, {pc}                ; 020C9D70 0080bde8


MenuSub_020C9D74::
; Uses multiply instructions
; arm at 0x020C9D74, 0x18C bytes
; calls: PadGetPressed, MenuSub_020CA0DC, TouchFindRectSmall, MenuSub_020C7E30, MenuSub_020B8F60, UiFadeOut, SoundEffectPlay, MenuSub_020C9D2C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C9D74 f8402de9
	mov      r6, r0                   ; 020C9D78 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020C9D7C 8c0096e5
	mov      r4, #0                   ; 020C9D80 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020C9D84 d40190e5
	tst      r0, #0x10000000          ; 020C9D88 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020C9D8C f880bd18
	bl       PadGetPressed            ; 020C9D90 8ac1feeb
	mov      r5, r0                   ; 020C9D94 0050a0e1
	mov      r0, r4                   ; 020C9D98 0400a0e1
	bl       MenuSub_020CA0DC         ; 020C9D9C ce0000eb
	mov      r7, #7                   ; 020C9DA0 0770a0e3
	mov      r1, r0                   ; 020C9DA4 0010a0e1
	mov      r0, r4                   ; 020C9DA8 0400a0e1
	mov      r2, r7                   ; 020C9DAC 0720a0e1
	bl       TouchFindRectSmall       ; 020C9DB0 9abbffeb
	mov      r0, r4                   ; 020C9DB4 0400a0e1
	bl       MenuSub_020CA0DC         ; 020C9DB8 c70000eb
	mov      r2, r7                   ; 020C9DBC 0720a0e1
	mov      r7, #1                   ; 020C9DC0 0170a0e3
	mov      r1, r0                   ; 020C9DC4 0010a0e1
	mov      r0, r7                   ; 020C9DC8 0700a0e1
	bl       TouchFindRectSmall       ; 020C9DCC 93bbffeb
	ldr      r1, [r6, #0x8c]          ; 020C9DD0 8c1096e5
	mov      r3, r4                   ; 020C9DD4 0430a0e1
	add      r2, r1, #0x200           ; 020C9DD8 022c81e2
	ldrsh    r2, [r2, #0x1c]          ; 020C9DDC fc21d2e1
	cmp      r0, r2                   ; 020C9DE0 020050e1
	moveq    r3, r7                   ; 020C9DE4 0730a001
	tst      r5, #1                   ; 020C9DE8 010015e3
	bne      .loc_020C9DF8            ; 020C9DEC 0100001a
	cmp      r3, #1                   ; 020C9DF0 010053e3
	bne      .loc_020C9E50            ; 020C9DF4 1500001a
.loc_020C9DF8:
	add      r2, r1, #0x200           ; 020C9DF8 022c81e2
	ldrsh    r0, [r2, #0x10]          ; 020C9DFC f001d2e1
	cmp      r0, #0                   ; 020C9E00 000050e3
	ble      .loc_020C9E64            ; 020C9E04 160000da
	ldrsh    r3, [r2, #0x1a]          ; 020C9E08 fa31d2e1
	ldr      r5, [r1, #0x1c4]         ; 020C9E0C c45191e5
	mov      r0, #0x1c                ; 020C9E10 1c00a0e3
	smlabb   r3, r3, r0, r5           ; 020C9E14 835003e1
	ldrsh    r0, [r3, #4]             ; 020C9E18 f400d3e1
	cmp      r0, #0                   ; 020C9E1C 000050e3
	ble      .loc_020C9E44            ; 020C9E20 070000da
	ldrh     r0, [r3, #6]             ; 020C9E24 b600d3e1
	tst      r0, #1                   ; 020C9E28 010010e3
	bne      .loc_020C9E44            ; 020C9E2C 0400001a
	ldrsh    r2, [r2, #0x18]          ; 020C9E30 f821d2e1
	ldr      r0, [r1, #0x1cc]         ; 020C9E34 cc0191e5
	mov      r1, #0                   ; 020C9E38 0010a0e3
	bl       MenuSub_020C7E30         ; 020C9E3C fbf7ffeb
	b        .loc_020C9E60            ; 020C9E40 060000ea
.loc_020C9E44:
	mov      r0, #3                   ; 020C9E44 0300a0e3
	bl       MenuSub_020B8F60         ; 020C9E48 44bcffeb
	b        .loc_020C9E64            ; 020C9E4C 040000ea
.loc_020C9E50:
	tst      r5, #2                   ; 020C9E50 020015e3
	bne      .loc_020C9E60            ; 020C9E54 0100001a
	cmp      r0, #6                   ; 020C9E58 060050e3
	bne      .loc_020C9E64            ; 020C9E5C 0000001a
.loc_020C9E60:
	mov      r4, #1                   ; 020C9E60 0140a0e3
.loc_020C9E64:
	cmp      r4, #0                   ; 020C9E64 000054e3
	beq      .loc_020C9EC0            ; 020C9E68 1400000a
	ldr      r1, [r6, #0x8c]          ; 020C9E6C 8c1096e5
	cmp      r4, #1                   ; 020C9E70 010054e3
	ldr      r0, [r1, #0x1d4]         ; 020C9E74 d40191e5
	orr      r0, r0, #2               ; 020C9E78 020080e3
	str      r0, [r1, #0x1d4]         ; 020C9E7C d40181e5
	bne      .loc_020C9EC0            ; 020C9E80 0e00001a
	bl       UiFadeOut                ; 020C9E84 22f9ffeb
	ldr      r0, [r6, #0x8c]          ; 020C9E88 8c0096e5
	mov      r1, #0xd                 ; 020C9E8C 0d10a0e3
	str      r1, [r0, #0x1d8]         ; 020C9E90 d81180e5
	ldr      r0, [r6, #0x8c]          ; 020C9E94 8c0096e5
	add      r0, r0, #0x200           ; 020C9E98 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020C9E9C f001d0e1
	cmp      r0, #0                   ; 020C9EA0 000050e3
	bne      .loc_020C9EB0            ; 020C9EA4 0100001a
	mov      r0, #2                   ; 020C9EA8 0200a0e3
	bl       SoundEffectPlay          ; 020C9EAC c808ffeb
.loc_020C9EB0:
	ldr      r1, [r6, #0x8c]          ; 020C9EB0 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020C9EB4 d40191e5
	orr      r0, r0, #4               ; 020C9EB8 040080e3
	str      r0, [r1, #0x1d4]         ; 020C9EBC d40181e5
.loc_020C9EC0:
	ldr      r2, [r6, #0x8c]          ; 020C9EC0 8c2096e5
	add      r0, r2, #0x200           ; 020C9EC4 020c82e2
	ldrsh    r1, [r0, #0x10]          ; 020C9EC8 f011d0e1
	cmp      r1, #0                   ; 020C9ECC 000051e3
	pople    {r3, r4, r5, r6, r7, pc} ; 020C9ED0 f880bdd8
	ldr      r1, [r2, #0x1d4]         ; 020C9ED4 d41192e5
	tst      r1, #2                   ; 020C9ED8 020011e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020C9EDC f880bd08
	ldrsh    r1, [r0, #0x18]          ; 020C9EE0 f811d0e1
	mov      r0, r6                   ; 020C9EE4 0600a0e1
	bl       MenuSub_020C9D2C         ; 020C9EE8 8fffffeb
	ldr      r1, [r6, #0x8c]          ; 020C9EEC 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020C9EF0 d40191e5
	bic      r0, r0, #2               ; 020C9EF4 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020C9EF8 d40181e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020C9EFC f880bde8


MenuSub_020C9F00::
; Uses multiply instructions
; arm at 0x020C9F00, 0x180 bytes
; calls: PadGetPressed, MenuSub_020CA0DC, TouchFindRectSmall, MenuSub_020C7E30, MenuSub_020B8F60, UiFadeOut, SoundEffectPlay, MenuSub_020C9D2C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C9F00 f8402de9
	mov      r6, r0                   ; 020C9F04 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020C9F08 8c0096e5
	mov      r4, #0                   ; 020C9F0C 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020C9F10 d40190e5
	tst      r0, #0x10000000          ; 020C9F14 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020C9F18 f880bd18
	bl       PadGetPressed            ; 020C9F1C 27c1feeb
	mov      r5, r0                   ; 020C9F20 0050a0e1
	mov      r0, r4                   ; 020C9F24 0400a0e1
	bl       MenuSub_020CA0DC         ; 020C9F28 6b0000eb
	mov      r7, #7                   ; 020C9F2C 0770a0e3
	mov      r1, r0                   ; 020C9F30 0010a0e1
	mov      r0, r4                   ; 020C9F34 0400a0e1
	mov      r2, r7                   ; 020C9F38 0720a0e1
	bl       TouchFindRectSmall       ; 020C9F3C 37bbffeb
	mov      r0, r4                   ; 020C9F40 0400a0e1
	bl       MenuSub_020CA0DC         ; 020C9F44 640000eb
	mov      r2, r7                   ; 020C9F48 0720a0e1
	mov      r7, #1                   ; 020C9F4C 0170a0e3
	mov      r1, r0                   ; 020C9F50 0010a0e1
	mov      r0, r7                   ; 020C9F54 0700a0e1
	bl       TouchFindRectSmall       ; 020C9F58 30bbffeb
	ldr      r1, [r6, #0x8c]          ; 020C9F5C 8c1096e5
	mov      r3, r4                   ; 020C9F60 0430a0e1
	add      r2, r1, #0x200           ; 020C9F64 022c81e2
	ldrsh    r2, [r2, #0x1c]          ; 020C9F68 fc21d2e1
	cmp      r0, r2                   ; 020C9F6C 020050e1
	moveq    r3, r7                   ; 020C9F70 0730a001
	tst      r5, #1                   ; 020C9F74 010015e3
	bne      .loc_020C9F84            ; 020C9F78 0100001a
	cmp      r3, #1                   ; 020C9F7C 010053e3
	bne      .loc_020C9FE0            ; 020C9F80 1600001a
.loc_020C9F84:
	add      r2, r1, #0x200           ; 020C9F84 022c81e2
	ldrsh    r0, [r2, #0x10]          ; 020C9F88 f001d2e1
	cmp      r0, #0                   ; 020C9F8C 000050e3
	ble      .loc_020C9FF4            ; 020C9F90 170000da
	ldrsh    r3, [r2, #0x1a]          ; 020C9F94 fa31d2e1
	ldr      r5, [r1, #0x1c4]         ; 020C9F98 c45191e5
	mov      r0, #0x1c                ; 020C9F9C 1c00a0e3
	smlabb   r3, r3, r0, r5           ; 020C9FA0 835003e1
	ldrsh    r0, [r3, #4]             ; 020C9FA4 f400d3e1
	cmp      r0, #0                   ; 020C9FA8 000050e3
	ble      .loc_020C9FD4            ; 020C9FAC 080000da
	ldrh     r0, [r3, #6]             ; 020C9FB0 b600d3e1
	tst      r0, #1                   ; 020C9FB4 010010e3
	bne      .loc_020C9FD4            ; 020C9FB8 0500001a
	ldrsh    r2, [r2, #0x18]          ; 020C9FBC f821d2e1
	mov      r4, #1                   ; 020C9FC0 0140a0e3
	ldr      r0, [r1, #0x1cc]         ; 020C9FC4 cc0191e5
	mov      r1, r4                   ; 020C9FC8 0410a0e1
	bl       MenuSub_020C7E30         ; 020C9FCC 97f7ffeb
	b        .loc_020C9FF4            ; 020C9FD0 070000ea
.loc_020C9FD4:
	mov      r0, #3                   ; 020C9FD4 0300a0e3
	bl       MenuSub_020B8F60         ; 020C9FD8 e0bbffeb
	b        .loc_020C9FF4            ; 020C9FDC 040000ea
.loc_020C9FE0:
	tst      r5, #2                   ; 020C9FE0 020015e3
	bne      .loc_020C9FF0            ; 020C9FE4 0100001a
	cmp      r0, #6                   ; 020C9FE8 060050e3
	bne      .loc_020C9FF4            ; 020C9FEC 0000001a
.loc_020C9FF0:
	mov      r4, #1                   ; 020C9FF0 0140a0e3
.loc_020C9FF4:
	cmp      r4, #0                   ; 020C9FF4 000054e3
	beq      .loc_020CA040            ; 020C9FF8 1000000a
	cmp      r4, #1                   ; 020C9FFC 010054e3
	bne      .loc_020CA040            ; 020CA000 0e00001a
	bl       UiFadeOut                ; 020CA004 c2f8ffeb
	ldr      r0, [r6, #0x8c]          ; 020CA008 8c0096e5
	mov      r1, #0xd                 ; 020CA00C 0d10a0e3
	str      r1, [r0, #0x1d8]         ; 020CA010 d81180e5
	ldr      r0, [r6, #0x8c]          ; 020CA014 8c0096e5
	add      r0, r0, #0x200           ; 020CA018 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020CA01C f001d0e1
	cmp      r0, #0                   ; 020CA020 000050e3
	bne      .loc_020CA030            ; 020CA024 0100001a
	mov      r0, #2                   ; 020CA028 0200a0e3
	bl       SoundEffectPlay          ; 020CA02C 6808ffeb
.loc_020CA030:
	ldr      r1, [r6, #0x8c]          ; 020CA030 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020CA034 d40191e5
	orr      r0, r0, #4               ; 020CA038 040080e3
	str      r0, [r1, #0x1d4]         ; 020CA03C d40181e5
.loc_020CA040:
	ldr      r2, [r6, #0x8c]          ; 020CA040 8c2096e5
	add      r0, r2, #0x200           ; 020CA044 020c82e2
	ldrsh    r1, [r0, #0x10]          ; 020CA048 f011d0e1
	cmp      r1, #0                   ; 020CA04C 000051e3
	pople    {r3, r4, r5, r6, r7, pc} ; 020CA050 f880bdd8
	ldr      r1, [r2, #0x1d4]         ; 020CA054 d41192e5
	tst      r1, #2                   ; 020CA058 020011e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CA05C f880bd08
	ldrsh    r1, [r0, #0x18]          ; 020CA060 f811d0e1
	mov      r0, r6                   ; 020CA064 0600a0e1
	bl       MenuSub_020C9D2C         ; 020CA068 2fffffeb
	ldr      r1, [r6, #0x8c]          ; 020CA06C 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020CA070 d40191e5
	bic      r0, r0, #2               ; 020CA074 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020CA078 d40181e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020CA07C f880bde8


MenuSub_020CA080::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA080, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213F8C8
	ldr      r2, [pc, #8]             ; 020CA080 08209fe5
	mov      r1, #0xa                 ; 020CA084 0a10a0e3
	mla      r0, r1, r0, r2           ; 020CA088 912020e0
	bx       lr                       ; 020CA08C 1eff2fe1
	.word    0x0213F8C8          ; 020CA090


MenuSub_020CA094::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA094, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213F94C
	ldr      r1, [pc, #4]             ; 020CA094 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA098 000281e0
	bx       lr                       ; 020CA09C 1eff2fe1
	.word    0x0213F94C          ; 020CA0A0


MenuSub_020CA0A4::
; Leaf function (calls nothing)
; arm at 0x020CA0A4, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213F926
	ldr      r1, [pc, #8]             ; 020CA0A4 08109fe5
	lsl      r0, r0, #1               ; 020CA0A8 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA0AC f00091e1
	bx       lr                       ; 020CA0B0 1eff2fe1
	.word    0x0213F926          ; 020CA0B4


MenuSub_020CA0B8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA0B8, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213F9BC
	ldr      r1, [pc, #4]             ; 020CA0B8 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA0BC 000281e0
	bx       lr                       ; 020CA0C0 1eff2fe1
	.word    0x0213F9BC          ; 020CA0C4


MenuSub_020CA0C8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA0C8, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213F8EE
	ldr      r2, [pc, #8]             ; 020CA0C8 08209fe5
	mov      r1, #0xe                 ; 020CA0CC 0e10a0e3
	mla      r0, r1, r0, r2           ; 020CA0D0 912020e0
	bx       lr                       ; 020CA0D4 1eff2fe1
	.word    0x0213F8EE          ; 020CA0D8


MenuSub_020CA0DC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA0DC, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213F90A
	ldr      r1, [pc, #4]             ; 020CA0DC 04109fe5
	add      r0, r1, r0               ; 020CA0E0 000081e0
	bx       lr                       ; 020CA0E4 1eff2fe1
	.word    0x0213F90A          ; 020CA0E8


MenuSub_020CA0EC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA0EC, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213F8D2
	ldr      r2, [pc, #8]             ; 020CA0EC 08209fe5
	mov      r1, #6                   ; 020CA0F0 0610a0e3
	mla      r0, r1, r0, r2           ; 020CA0F4 912020e0
	bx       lr                       ; 020CA0F8 1eff2fe1
	.word    0x0213F8D2          ; 020CA0FC


MenuSub_020CA100::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA100, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FA50
	ldr      r2, [pc, #8]             ; 020CA100 08209fe5
	mov      r1, #0xa                 ; 020CA104 0a10a0e3
	mla      r0, r1, r0, r2           ; 020CA108 912020e0
	bx       lr                       ; 020CA10C 1eff2fe1
	.word    0x0213FA50          ; 020CA110


MenuSub_020CA114::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA114, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FA68
	ldr      r1, [pc, #4]             ; 020CA114 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA118 000281e0
	bx       lr                       ; 020CA11C 1eff2fe1
	.word    0x0213FA68          ; 020CA120


MenuSub_020CA124::
; Leaf function (calls nothing)
; arm at 0x020CA124, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FA4C
	ldr      r1, [pc, #8]             ; 020CA124 08109fe5
	lsl      r0, r0, #1               ; 020CA128 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA12C f00091e1
	bx       lr                       ; 020CA130 1eff2fe1
	.word    0x0213FA4C          ; 020CA134


MenuSub_020CA138::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA138, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FAB8
	ldr      r1, [pc, #4]             ; 020CA138 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA13C 000281e0
	bx       lr                       ; 020CA140 1eff2fe1
	.word    0x0213FAB8          ; 020CA144


MenuSub_020CA148::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA148, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FA5A
	ldr      r2, [pc, #8]             ; 020CA148 08209fe5
	mov      r1, #0xe                 ; 020CA14C 0e10a0e3
	mla      r0, r1, r0, r2           ; 020CA150 912020e0
	bx       lr                       ; 020CA154 1eff2fe1
	.word    0x0213FA5A          ; 020CA158


MenuSub_020CA15C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA15C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FB30
	ldr      r2, [pc, #8]             ; 020CA15C 08209fe5
	mov      r1, #0xa                 ; 020CA160 0a10a0e3
	mla      r0, r1, r0, r2           ; 020CA164 912020e0
	bx       lr                       ; 020CA168 1eff2fe1
	.word    0x0213FB30          ; 020CA16C


MenuSub_020CA170::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA170, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FB72
	ldr      r1, [pc, #4]             ; 020CA170 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA174 000281e0
	bx       lr                       ; 020CA178 1eff2fe1
	.word    0x0213FB72          ; 020CA17C


MenuSub_020CA180::
; Leaf function (calls nothing)
; arm at 0x020CA180, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FB92
	ldr      r1, [pc, #8]             ; 020CA180 08109fe5
	lsl      r0, r0, #1               ; 020CA184 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA188 f00091e1
	bx       lr                       ; 020CA18C 1eff2fe1
	.word    0x0213FB92          ; 020CA190


MenuSub_020CA194::
; Leaf function (calls nothing)
; arm at 0x020CA194, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FB28
	ldr      r1, [pc, #8]             ; 020CA194 08109fe5
	lsl      r0, r0, #1               ; 020CA198 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA19C f00091e1
	bx       lr                       ; 020CA1A0 1eff2fe1
	.word    0x0213FB28          ; 020CA1A4


MenuSub_020CA1A8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA1A8, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FB52
	ldr      r1, [pc, #4]             ; 020CA1A8 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA1AC 000281e0
	bx       lr                       ; 020CA1B0 1eff2fe1
	.word    0x0213FB52          ; 020CA1B4


MenuSub_020CA1B8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA1B8, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FBD0
	ldr      r2, [pc, #8]             ; 020CA1B8 08209fe5
	mov      r1, #0xe                 ; 020CA1BC 0e10a0e3
	mla      r0, r1, r0, r2           ; 020CA1C0 912020e0
	bx       lr                       ; 020CA1C4 1eff2fe1
	.word    0x0213FBD0          ; 020CA1C8


MenuSub_020CA1CC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA1CC, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FB3A
	ldr      r1, [pc, #4]             ; 020CA1CC 04109fe5
	add      r0, r1, r0               ; 020CA1D0 000081e0
	bx       lr                       ; 020CA1D4 1eff2fe1
	.word    0x0213FB3A          ; 020CA1D8


MenuSub_020CA1DC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA1DC, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FC18
	ldr      r2, [pc, #8]             ; 020CA1DC 08209fe5
	mov      r1, #0xa                 ; 020CA1E0 0a10a0e3
	mla      r0, r1, r0, r2           ; 020CA1E4 912020e0
	bx       lr                       ; 020CA1E8 1eff2fe1
	.word    0x0213FC18          ; 020CA1EC


Thunk_020CA1F0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA1F0, 0x10 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x0213FD6C
	ldr      r1, [pc, #4]             ; 020CA1F0 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA1F4 000281e0
	bx       lr                       ; 020CA1F8 1eff2fe1
	.word    0x0213FD6C          ; 020CA1FC


MenuSub_020CA200::
; Leaf function (calls nothing)
; arm at 0x020CA200, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FC22
	ldr      r1, [pc, #8]             ; 020CA200 08109fe5
	lsl      r0, r0, #1               ; 020CA204 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA208 f00091e1
	bx       lr                       ; 020CA20C 1eff2fe1
	.word    0x0213FC22          ; 020CA210


Sub_020CA214::
; Leaf function (calls nothing)
; arm at 0x020CA214, 0x14 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x0213FC70
	ldr      r1, [pc, #8]             ; 020CA214 08109fe5
	lsl      r0, r0, #1               ; 020CA218 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA21C f00091e1
	bx       lr                       ; 020CA220 1eff2fe1
	.word    0x0213FC70          ; 020CA224


MenuSub_020CA228::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA228, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FCBC
	ldr      r1, [pc, #4]             ; 020CA228 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA22C 000281e0
	bx       lr                       ; 020CA230 1eff2fe1
	.word    0x0213FCBC          ; 020CA234


MenuSub_020CA238::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA238, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FC46
	ldr      r2, [pc, #8]             ; 020CA238 08209fe5
	mov      r1, #0xe                 ; 020CA23C 0e10a0e3
	mla      r0, r1, r0, r2           ; 020CA240 912020e0
	bx       lr                       ; 020CA244 1eff2fe1
	.word    0x0213FC46          ; 020CA248


MenuSub_020CA24C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA24C, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FC32
	ldr      r1, [pc, #4]             ; 020CA24C 04109fe5
	add      r0, r1, r0               ; 020CA250 000081e0
	bx       lr                       ; 020CA254 1eff2fe1
	.word    0x0213FC32          ; 020CA258


MenuSub_020CA25C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA25C, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FE3C
	ldr      r2, [pc, #8]             ; 020CA25C 08209fe5
	mov      r1, #0xa                 ; 020CA260 0a10a0e3
	mla      r0, r1, r0, r2           ; 020CA264 912020e0
	bx       lr                       ; 020CA268 1eff2fe1
	.word    0x0213FE3C          ; 020CA26C


MenuSub_020CA270::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA270, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FE46
	ldr      r1, [pc, #4]             ; 020CA270 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA274 000281e0
	bx       lr                       ; 020CA278 1eff2fe1
	.word    0x0213FE46          ; 020CA27C


MenuSub_020CA280::
; Leaf function (calls nothing)
; arm at 0x020CA280, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x0213FE66
	ldr      r1, [pc, #8]             ; 020CA280 08109fe5
	lsl      r0, r0, #1               ; 020CA284 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA288 f00091e1
	bx       lr                       ; 020CA28C 1eff2fe1
	.word    0x0213FE66          ; 020CA290


MenuSub_020CA294::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA294, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FEE8
	ldr      r1, [pc, #4]             ; 020CA294 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA298 000281e0
	bx       lr                       ; 020CA29C 1eff2fe1
	.word    0x0213FEE8          ; 020CA2A0


MenuSub_020CA2A4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA2A4, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FE86
	ldr      r2, [pc, #8]             ; 020CA2A4 08209fe5
	mov      r1, #0xe                 ; 020CA2A8 0e10a0e3
	mla      r0, r1, r0, r2           ; 020CA2AC 912020e0
	bx       lr                       ; 020CA2B0 1eff2fe1
	.word    0x0213FE86          ; 020CA2B4


MenuSub_020CA2B8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA2B8, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FEB0
	ldr      r1, [pc, #4]             ; 020CA2B8 04109fe5
	add      r0, r1, r0, lsl #1       ; 020CA2BC 800081e0
	bx       lr                       ; 020CA2C0 1eff2fe1
	.word    0x0213FEB0          ; 020CA2C4


MenuSub_020CA2C8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA2C8, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FF50
	ldr      r2, [pc, #8]             ; 020CA2C8 08209fe5
	mov      r1, #0xa                 ; 020CA2CC 0a10a0e3
	mla      r0, r1, r0, r2           ; 020CA2D0 912020e0
	bx       lr                       ; 020CA2D4 1eff2fe1
	.word    0x0213FF50          ; 020CA2D8


Thunk_020CA2DC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA2DC, 0x10 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x02140064
	ldr      r1, [pc, #4]             ; 020CA2DC 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA2E0 000281e0
	bx       lr                       ; 020CA2E4 1eff2fe1
	.word    0x02140064          ; 020CA2E8


Sub_020CA2EC::
; Leaf function (calls nothing)
; arm at 0x020CA2EC, 0x14 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x0213FF98
	ldr      r1, [pc, #8]             ; 020CA2EC 08109fe5
	lsl      r0, r0, #1               ; 020CA2F0 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA2F4 f00091e1
	bx       lr                       ; 020CA2F8 1eff2fe1
	.word    0x0213FF98          ; 020CA2FC


MenuSub_020CA300::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA300, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FFF4
	ldr      r1, [pc, #4]             ; 020CA300 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA304 000281e0
	bx       lr                       ; 020CA308 1eff2fe1
	.word    0x0213FFF4          ; 020CA30C


MenuSub_020CA310::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA310, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0213FF7A
	ldr      r2, [pc, #8]             ; 020CA310 08209fe5
	mov      r1, #0xe                 ; 020CA314 0e10a0e3
	mla      r0, r1, r0, r2           ; 020CA318 912020e0
	bx       lr                       ; 020CA31C 1eff2fe1
	.word    0x0213FF7A          ; 020CA320


MenuSub_020CA324::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA324, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FF66
	ldr      r2, [pc, #8]             ; 020CA324 08209fe5
	mov      r1, #0xa                 ; 020CA328 0a10a0e3
	mla      r0, r1, r0, r2           ; 020CA32C 912020e0
	bx       lr                       ; 020CA330 1eff2fe1
	.word    0x0213FF66          ; 020CA334


MenuSub_020CA338::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA338, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FF5A
	ldr      r2, [pc, #8]             ; 020CA338 08209fe5
	mov      r1, #6                   ; 020CA33C 0610a0e3
	mla      r0, r1, r0, r2           ; 020CA340 912020e0
	bx       lr                       ; 020CA344 1eff2fe1
	.word    0x0213FF5A          ; 020CA348


MenuSub_020CA34C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA34C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0213FF48
	ldr      r1, [pc, #4]             ; 020CA34C 04109fe5
	add      r0, r1, r0, lsl #1       ; 020CA350 800081e0
	bx       lr                       ; 020CA354 1eff2fe1
	.word    0x0213FF48          ; 020CA358


MenuSub_020CA35C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA35C, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02140118
	ldr      r2, [pc, #8]             ; 020CA35C 08209fe5
	mov      r1, #0xa                 ; 020CA360 0a10a0e3
	mla      r0, r1, r0, r2           ; 020CA364 912020e0
	bx       lr                       ; 020CA368 1eff2fe1
	.word    0x02140118          ; 020CA36C


MenuSub_020CA370::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA370, 0x10 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x021402A4
	ldr      r1, [pc, #4]             ; 020CA370 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA374 000281e0
	bx       lr                       ; 020CA378 1eff2fe1
	.word    0x021402A4          ; 020CA37C


MenuSub_020CA380::
; Leaf function (calls nothing)
; arm at 0x020CA380, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02140122
	ldr      r1, [pc, #8]             ; 020CA380 08109fe5
	lsl      r0, r0, #1               ; 020CA384 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA388 f00091e1
	bx       lr                       ; 020CA38C 1eff2fe1
	.word    0x02140122          ; 020CA390


MenuSub_020CA394::
; Leaf function (calls nothing)
; arm at 0x020CA394, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02140114
	ldr      r1, [pc, #8]             ; 020CA394 08109fe5
	lsl      r0, r0, #1               ; 020CA398 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA39C f00091e1
	bx       lr                       ; 020CA3A0 1eff2fe1
	.word    0x02140114          ; 020CA3A4


MenuSub_020CA3A8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA3A8, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02140204
	ldr      r1, [pc, #4]             ; 020CA3A8 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA3AC 000281e0
	bx       lr                       ; 020CA3B0 1eff2fe1
	.word    0x02140204          ; 020CA3B4


MenuSub_020CA3B8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA3B8, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0214012E
	ldr      r2, [pc, #8]             ; 020CA3B8 08209fe5
	mov      r1, #0xe                 ; 020CA3BC 0e10a0e3
	mla      r0, r1, r0, r2           ; 020CA3C0 912020e0
	bx       lr                       ; 020CA3C4 1eff2fe1
	.word    0x0214012E          ; 020CA3C8


MenuSub_020CA3CC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA3CC, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021401A8
	ldr      r2, [pc, #8]             ; 020CA3CC 08209fe5
	mov      r1, #0xa                 ; 020CA3D0 0a10a0e3
	mla      r0, r1, r0, r2           ; 020CA3D4 912020e0
	bx       lr                       ; 020CA3D8 1eff2fe1
	.word    0x021401A8          ; 020CA3DC


MenuSub_020CA3E0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA3E0, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214014A
	ldr      r2, [pc, #8]             ; 020CA3E0 08209fe5
	mov      r1, #6                   ; 020CA3E4 0610a0e3
	mla      r0, r1, r0, r2           ; 020CA3E8 912020e0
	bx       lr                       ; 020CA3EC 1eff2fe1
	.word    0x0214014A          ; 020CA3F0


MenuSub_020CA3F4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA3F4, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214016E
	ldr      r1, [pc, #4]             ; 020CA3F4 04109fe5
	add      r0, r1, r0, lsl #1       ; 020CA3F8 800081e0
	bx       lr                       ; 020CA3FC 1eff2fe1
	.word    0x0214016E          ; 020CA400


MenuSub_020CA404::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA404, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021403E4
	ldr      r2, [pc, #8]             ; 020CA404 08209fe5
	mov      r1, #0xa                 ; 020CA408 0a10a0e3
	mla      r0, r1, r0, r2           ; 020CA40C 912020e0
	bx       lr                       ; 020CA410 1eff2fe1
	.word    0x021403E4          ; 020CA414


Thunk_020CA418::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA418, 0x10 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x02140744
	ldr      r1, [pc, #4]             ; 020CA418 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA41C 000281e0
	bx       lr                       ; 020CA420 1eff2fe1
	.word    0x02140744          ; 020CA424


Sub_020CA428::
; Leaf function (calls nothing)
; arm at 0x020CA428, 0x14 bytes
; called from 6 known site(s)
	.arm
	; ptr 0x021405B0
	ldr      r1, [pc, #8]             ; 020CA428 08109fe5
	lsl      r0, r0, #1               ; 020CA42C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA430 f00091e1
	bx       lr                       ; 020CA434 1eff2fe1
	.word    0x021405B0          ; 020CA438


Sub_020CA43C::
; Leaf function (calls nothing)
; arm at 0x020CA43C, 0x14 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x02140418
	ldr      r1, [pc, #8]             ; 020CA43C 08109fe5
	lsl      r0, r0, #1               ; 020CA440 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020CA444 f00091e1
	bx       lr                       ; 020CA448 1eff2fe1
	.word    0x02140418          ; 020CA44C


MenuSub_020CA450::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA450, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021404D4
	ldr      r1, [pc, #4]             ; 020CA450 04109fe5
	ldrb     r0, [r1, r0]             ; 020CA454 0000d1e7
	bx       lr                       ; 020CA458 1eff2fe1
	.word    0x021404D4          ; 020CA45C


MenuSub_020CA460::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA460, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02140474
	ldr      r1, [pc, #4]             ; 020CA460 04109fe5
	add      r0, r1, r0, lsl #4       ; 020CA464 000281e0
	bx       lr                       ; 020CA468 1eff2fe1
	.word    0x02140474          ; 020CA46C


MenuSub_020CA470::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA470, 0x14 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x021406B8
	ldr      r2, [pc, #8]             ; 020CA470 08209fe5
	mov      r1, #0xe                 ; 020CA474 0e10a0e3
	mla      r0, r1, r0, r2           ; 020CA478 912020e0
	bx       lr                       ; 020CA47C 1eff2fe1
	.word    0x021406B8          ; 020CA480


MenuSub_020CA484::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA484, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0214062C
	ldr      r2, [pc, #8]             ; 020CA484 08209fe5
	mov      r1, #0xa                 ; 020CA488 0a10a0e3
	mla      r0, r1, r0, r2           ; 020CA48C 912020e0
	bx       lr                       ; 020CA490 1eff2fe1
	.word    0x0214062C          ; 020CA494


MenuSub_020CA498::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CA498, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02140538
	ldr      r2, [pc, #8]             ; 020CA498 08209fe5
	mov      r1, #6                   ; 020CA49C 0610a0e3
	mla      r0, r1, r0, r2           ; 020CA4A0 912020e0
	bx       lr                       ; 020CA4A4 1eff2fe1
	.word    0x02140538          ; 020CA4A8


MenuSub_020CA4AC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CA4AC, 0x10 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x021403EE
	ldr      r1, [pc, #4]             ; 020CA4AC 04109fe5
	add      r0, r1, r0               ; 020CA4B0 000081e0
	bx       lr                       ; 020CA4B4 1eff2fe1
	.word    0x021403EE          ; 020CA4B8


Sub_020CA4BC::
; Contains a loop
; arm at 0x020CA4BC, 0x104 bytes
; calls: Thunk_0207B370, TouchGetFlag, Thunk_0207B3A0, Thunk_0207B390, TouchGetX, TouchGetY
; called from 8 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020CA4BC 70402de9
	mov      r4, r1                   ; 020CA4C0 0140a0e1
	mov      r5, r0                   ; 020CA4C4 0050a0e1
	cmp      r4, #3                   ; 020CA4C8 030054e3
	mov      r6, #0                   ; 020CA4CC 0060a0e3
	bne      .loc_020CA4E8            ; 020CA4D0 0400001a
	bl       Thunk_0207B370           ; 020CA4D4 a5c3feeb
	cmp      r0, #0                   ; 020CA4D8 000050e3
	addne    r0, r6, #1               ; 020CA4DC 01008612
	lslne    r0, r0, #0x10            ; 020CA4E0 0008a011
	asrne    r6, r0, #0x10            ; 020CA4E4 4068a011
.loc_020CA4E8:
	cmp      r4, #2                   ; 020CA4E8 020054e3
	bne      .loc_020CA504            ; 020CA4EC 0400001a
	bl       TouchGetFlag             ; 020CA4F0 9ac3feeb
	cmp      r0, #0                   ; 020CA4F4 000050e3
	addne    r0, r6, #1               ; 020CA4F8 01008612
	lslne    r0, r0, #0x10            ; 020CA4FC 0008a011
	asrne    r6, r0, #0x10            ; 020CA500 4068a011
.loc_020CA504:
	cmp      r4, #1                   ; 020CA504 010054e3
	bne      .loc_020CA520            ; 020CA508 0400001a
	bl       Thunk_0207B3A0           ; 020CA50C a3c3feeb
	cmp      r0, #0                   ; 020CA510 000050e3
	addne    r0, r6, #1               ; 020CA514 01008612
	lslne    r0, r0, #0x10            ; 020CA518 0008a011
	asrne    r6, r0, #0x10            ; 020CA51C 4068a011
.loc_020CA520:
	cmp      r4, #0                   ; 020CA520 000054e3
	bne      .loc_020CA53C            ; 020CA524 0400001a
	bl       Thunk_0207B390           ; 020CA528 98c3feeb
	cmp      r0, #0                   ; 020CA52C 000050e3
	addne    r0, r6, #1               ; 020CA530 01008612
	lslne    r0, r0, #0x10            ; 020CA534 0008a011
	asrne    r6, r0, #0x10            ; 020CA538 4068a011
.loc_020CA53C:
	cmp      r6, #0                   ; 020CA53C 000056e3
	beq      .loc_020CA5B8            ; 020CA540 1c00000a
	bl       TouchGetX                ; 020CA544 99c3feeb
	lsl      r0, r0, #0x10            ; 020CA548 0008a0e1
	asr      r4, r0, #0x10            ; 020CA54C 4048a0e1
	bl       TouchGetY                ; 020CA550 9ac3feeb
	lsl      r0, r0, #0x10            ; 020CA554 0008a0e1
	asr      r6, r0, #0x10            ; 020CA558 4068a0e1
	mov      r0, #0                   ; 020CA55C 0000a0e3
.loc_020CA560:
	lsl      r1, r0, #3               ; 020CA560 8011a0e1
	ldrsh    r2, [r5, r1]             ; 020CA564 f12095e1
	cmp      r2, #0                   ; 020CA568 000052e3
	blt      .loc_020CA5B8            ; 020CA56C 110000ba
	cmp      r4, r2                   ; 020CA570 020054e1
	blt      .loc_020CA5A8            ; 020CA574 0b0000ba
	add      r3, r5, r1               ; 020CA578 013085e0
	ldrsh    r1, [r3, #4]             ; 020CA57C f410d3e1
	add      r1, r2, r1               ; 020CA580 011082e0
	cmp      r4, r1                   ; 020CA584 010054e1
	bge      .loc_020CA5A8            ; 020CA588 060000aa
	ldrsh    r2, [r3, #2]             ; 020CA58C f220d3e1
	cmp      r6, r2                   ; 020CA590 020056e1
	blt      .loc_020CA5A8            ; 020CA594 030000ba
	ldrsh    r1, [r3, #6]             ; 020CA598 f610d3e1
	add      r1, r2, r1               ; 020CA59C 011082e0
	cmp      r6, r1                   ; 020CA5A0 010056e1
	poplt    {r4, r5, r6, pc}         ; 020CA5A4 7080bdb8
.loc_020CA5A8:
	add      r0, r0, #1               ; 020CA5A8 010080e2
	lsl      r0, r0, #0x10            ; 020CA5AC 0008a0e1
	asr      r0, r0, #0x10            ; 020CA5B0 4008a0e1
	b        .loc_020CA560            ; 020CA5B4 e9ffffea
.loc_020CA5B8:
	mvn      r0, #0                   ; 020CA5B8 0000e0e3
	pop      {r4, r5, r6, pc}         ; 020CA5BC 7080bde8


Sub_020CA5C0::
; Contains a loop
; arm at 0x020CA5C0, 0xF4 bytes
; calls: Thunk_0207B390, TouchGetX, TouchGetY, MathSdivSoft
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020CA5C0 f0472de9
	mov      sl, r0                   ; 020CA5C4 00a0a0e1
	mov      sb, r1                   ; 020CA5C8 0190a0e1
	mov      r8, r2                   ; 020CA5CC 0280a0e1
	mov      r7, r3                   ; 020CA5D0 0370a0e1
	ldr      r6, [sp, #0x20]          ; 020CA5D4 20609de5
	bl       Thunk_0207B390           ; 020CA5D8 6cc3feeb
	cmp      r0, #0                   ; 020CA5DC 000050e3
	beq      .loc_020CA6AC            ; 020CA5E0 3100000a
	bl       TouchGetX                ; 020CA5E4 71c3feeb
	lsl      r5, r0, #0x10            ; 020CA5E8 0058a0e1
	asr      r4, r5, #0x10            ; 020CA5EC 4548a0e1
	bl       TouchGetY                ; 020CA5F0 72c3feeb
	lsl      r0, r0, #0x10            ; 020CA5F4 0008a0e1
	cmp      sl, r5, asr #16          ; 020CA5F8 45085ae1
	asr      r5, r0, #0x10            ; 020CA5FC 4058a0e1
	addle    r0, sl, r8               ; 020CA600 08008ad0
	cmple    r4, r0                   ; 020CA604 000054d1
	bge      .loc_020CA6AC            ; 020CA608 270000aa
	cmp      r5, sb                   ; 020CA60C 090055e1
	blt      .loc_020CA690            ; 020CA610 1e0000ba
	add      r0, sb, r7               ; 020CA614 070089e0
	cmp      r5, r0                   ; 020CA618 000055e1
	bge      .loc_020CA690            ; 020CA61C 1b0000aa
	add      r8, r6, #1               ; 020CA620 018086e2
	mov      r0, r7                   ; 020CA624 0700a0e1
	mov      r1, r8                   ; 020CA628 0810a0e1
	mov      r4, #0                   ; 020CA62C 0040a0e3
	bl       MathSdivSoft             ; 020CA630 4c66fdeb
	mov      r1, r4                   ; 020CA634 0410a0e1
	cmp      r8, #0                   ; 020CA638 000058e3
	lsl      r2, r0, #0x10            ; 020CA63C 0028a0e1
	ble      .loc_020CA674            ; 020CA640 0b0000da
	mov      r7, r8                   ; 020CA644 0870a0e1
.loc_020CA648:
	add      r0, r4, sb               ; 020CA648 090084e0
	cmp      r5, r0                   ; 020CA64C 000055e1
	blt      .loc_020CA674            ; 020CA650 070000ba
	add      r3, r4, r2, asr #16      ; 020CA654 423884e0
	add      r0, r1, #1               ; 020CA658 010081e2
	lsl      r1, r0, #0x10            ; 020CA65C 0018a0e1
	lsl      r0, r3, #0x10            ; 020CA660 0308a0e1
	cmp      r7, r1, asr #16          ; 020CA664 410857e1
	asr      r4, r0, #0x10            ; 020CA668 4048a0e1
	asr      r1, r1, #0x10            ; 020CA66C 4118a0e1
	bgt      .loc_020CA648            ; 020CA670 f4ffffca
.loc_020CA674:
	sub      r0, r1, #1               ; 020CA674 010041e2
	lsl      r0, r0, #0x10            ; 020CA678 0008a0e1
	asrs     r0, r0, #0x10            ; 020CA67C 4008b0e1
	movmi    r0, #0                   ; 020CA680 0000a043
	cmp      r0, r6                   ; 020CA684 060050e1
	movgt    r0, r6                   ; 020CA688 0600a0c1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CA68C f087bde8
.loc_020CA690:
	cmp      r5, sb                   ; 020CA690 090055e1
	movlt    r0, #0                   ; 020CA694 0000a0b3
	poplt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CA698 f087bdb8
	add      r0, sb, r7               ; 020CA69C 070089e0
	cmp      r5, r0                   ; 020CA6A0 000055e1
	movgt    r0, r6                   ; 020CA6A4 0600a0c1
	popgt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CA6A8 f087bdc8
.loc_020CA6AC:
	mvn      r0, #0                   ; 020CA6AC 0000e0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CA6B0 f087bde8


Sub_020CA6B4::
; Contains a loop
; arm at 0x020CA6B4, 0xD0 bytes
; calls: Sub_0207F60C
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CA6B4 f04f2de9
	sub      sp, sp, #0xc             ; 020CA6B8 0cd04de2
	; ptr 0x021409E4
	ldr      r4, [pc, #0xbc]          ; 020CA6BC bc409fe5
	mov      sl, r0                   ; 020CA6C0 00a0a0e1
	ldrh     r8, [r4]                 ; 020CA6C4 b080d4e1
	ldrh     r6, [r4, #2]             ; 020CA6C8 b260d4e1
	ldrh     r7, [r4, #4]             ; 020CA6CC b470d4e1
	strh     r8, [sp]                 ; 020CA6D0 b080cde1
	strh     r6, [sp, #2]             ; 020CA6D4 b260cde1
	ldrh     r6, [r4, #6]             ; 020CA6D8 b660d4e1
	mov      sb, r1                   ; 020CA6DC 0190a0e1
	add      r5, sp, #0               ; 020CA6E0 00508de2
	strh     r7, [sp, #4]             ; 020CA6E4 b470cde1
	strh     r6, [sp, #6]             ; 020CA6E8 b660cde1
	ldrh     r1, [r4, #8]             ; 020CA6EC b810d4e1
	ldrh     r0, [r4, #0xa]           ; 020CA6F0 ba00d4e1
	mov      r8, r2                   ; 020CA6F4 0280a0e1
	mov      r7, r3                   ; 020CA6F8 0370a0e1
	strh     r1, [sp, #8]             ; 020CA6FC b810cde1
	strh     r0, [sp, #0xa]           ; 020CA700 ba00cde1
	mov      r6, #0                   ; 020CA704 0060a0e3
	mov      fp, #2                   ; 020CA708 02b0a0e3
	mov      r4, #1                   ; 020CA70C 0140a0e3
.loc_020CA710:
	tst      r8, r4, lsl r6           ; 020CA710 140618e1
	beq      .loc_020CA748            ; 020CA714 0b00000a
	lsl      r0, r6, #1               ; 020CA718 8600a0e1
	add      r1, r0, #6               ; 020CA71C 061080e2
	cmp      r7, #0                   ; 020CA720 000057e3
	mov      r0, sl                   ; 020CA724 0a00a0e1
	add      r1, r1, sb, lsl #4       ; 020CA728 091281e0
	beq      .loc_020CA73C            ; 020CA72C 0200000a
	mov      r2, fp                   ; 020CA730 0b20a0e1
	add      r3, sp, #4               ; 020CA734 04308de2
	b        .loc_020CA760            ; 020CA738 080000ea
.loc_020CA73C:
	mov      r2, #2                   ; 020CA73C 0220a0e3
	mov      r3, r5                   ; 020CA740 0530a0e1
	b        .loc_020CA760            ; 020CA744 050000ea
.loc_020CA748:
	lsl      r0, r6, #1               ; 020CA748 8600a0e1
	add      r1, r0, #6               ; 020CA74C 061080e2
	mov      r0, sl                   ; 020CA750 0a00a0e1
	add      r1, r1, sb, lsl #4       ; 020CA754 091281e0
	mov      r2, #2                   ; 020CA758 0220a0e3
	add      r3, sp, #8               ; 020CA75C 08308de2
.loc_020CA760:
	bl       Sub_0207F60C             ; 020CA760 a9d3feeb
	add      r0, r6, #1               ; 020CA764 010086e2
	lsl      r0, r0, #0x10            ; 020CA768 0008a0e1
	asr      r6, r0, #0x10            ; 020CA76C 4068a0e1
	cmp      r6, #5                   ; 020CA770 050056e3
	blt      .loc_020CA710            ; 020CA774 e5ffffba
	add      sp, sp, #0xc             ; 020CA778 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CA77C f08fbde8
	.word    0x021409E4          ; 020CA780


Memset_020CA784::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020CA784, 0x28 bytes, class: memset
; called from 13 known site(s)
	.arm
	cmp      r2, #0                   ; 020CA784 000052e3
	addne    r3, r1, #1               ; 020CA788 01308112
	cmpne    r0, r3                   ; 020CA78C 03005011
	bxge     lr                       ; 020CA790 1eff2fa1
	mvn      r1, #0                   ; 020CA794 0010e0e3
.loc_020CA798:
	str      r1, [r2, r0, lsl #2]     ; 020CA798 001182e7
	add      r0, r0, #1               ; 020CA79C 010080e2
	cmp      r0, r3                   ; 020CA7A0 030050e1
	blt      .loc_020CA798            ; 020CA7A4 fbffffba
	bx       lr                       ; 020CA7A8 1eff2fe1


Sub_020CA7AC::
; Leaf function (calls nothing)
; arm at 0x020CA7AC, 0x28 bytes
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 020CA7AC 10402de9
	ldr      lr, [sp, #8]             ; 020CA7B0 08e09de5
	mov      r4, #0x65                ; 020CA7B4 6540a0e3
	strb     r2, [r0, #0x19]          ; 020CA7B8 1920c0e5
	strb     r1, [r0, #0x18]          ; 020CA7BC 1810c0e5
	str      r3, [r0, #0x10]          ; 020CA7C0 103080e5
	ldr      ip, [sp, #0xc]           ; 020CA7C4 0cc09de5
	stm      r0, {r4, lr}             ; 020CA7C8 104080e8
	str      ip, [r0, #8]             ; 020CA7CC 08c080e5
	pop      {r4, pc}                 ; 020CA7D0 1080bde8


Sub_020CA7D4::
; General logic (not yet identified)
; arm at 0x020CA7D4, 0x5C bytes
; calls: ObjCreate
; called from 18 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020CA7D4 18402de9
	sub      sp, sp, #4               ; 020CA7D8 04d04de2
	mov      r4, r0                   ; 020CA7DC 0040a0e1
	ldr      r0, [r4]                 ; 020CA7E0 000094e5
	ldr      lr, [sp, #0x14]          ; 020CA7E4 14e09de5
	cmn      r0, #1                   ; 020CA7E8 010070e3
	addne    sp, sp, #4               ; 020CA7EC 04d08d12
	popne    {r3, r4, pc}             ; 020CA7F0 1880bd18
	ldr      ip, [lr]                 ; 020CA7F4 00c09ee5
	mov      r0, r1                   ; 020CA7F8 0100a0e1
	orr      ip, ip, #0x20000         ; 020CA7FC 02c88ce3
	mov      r1, r2                   ; 020CA800 0210a0e1
	mov      r2, r3                   ; 020CA804 0320a0e1
	orr      ip, ip, #0x100           ; 020CA808 01cc8ce3
	ldrb     r3, [sp, #0x10]          ; 020CA80C 1030dde5
	str      ip, [lr]                 ; 020CA810 00c08ee5
	mov      ip, #0                   ; 020CA814 00c0a0e3
	strb     ip, [lr, #0x20]          ; 020CA818 20c0cee5
	str      lr, [sp]                 ; 020CA81C 00e08de5
	bl       ObjCreate                ; 020CA820 61e8feeb
	str      r0, [r4]                 ; 020CA824 000084e5
	add      sp, sp, #4               ; 020CA828 04d08de2
	pop      {r3, r4, pc}             ; 020CA82C 1880bde8


Sub_020CA830::
; General logic (not yet identified)
; arm at 0x020CA830, 0x58 bytes
; calls: ObjCreate
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020CA830 18402de9
	sub      sp, sp, #4               ; 020CA834 04d04de2
	mov      r4, r0                   ; 020CA838 0040a0e1
	ldr      r0, [r4]                 ; 020CA83C 000094e5
	ldr      lr, [sp, #0x14]          ; 020CA840 14e09de5
	cmn      r0, #1                   ; 020CA844 010070e3
	addne    sp, sp, #4               ; 020CA848 04d08d12
	popne    {r3, r4, pc}             ; 020CA84C 1880bd18
	ldr      ip, [lr]                 ; 020CA850 00c09ee5
	mov      r0, r1                   ; 020CA854 0100a0e1
	mov      r1, r2                   ; 020CA858 0210a0e1
	mov      r2, r3                   ; 020CA85C 0320a0e1
	orr      ip, ip, #0x100           ; 020CA860 01cc8ce3
	ldrb     r3, [sp, #0x10]          ; 020CA864 1030dde5
	str      ip, [lr]                 ; 020CA868 00c08ee5
	mov      ip, #2                   ; 020CA86C 02c0a0e3
	strb     ip, [lr, #0x20]          ; 020CA870 20c0cee5
	str      lr, [sp]                 ; 020CA874 00e08de5
	bl       ObjCreate                ; 020CA878 4be8feeb
	str      r0, [r4]                 ; 020CA87C 000084e5
	add      sp, sp, #4               ; 020CA880 04d08de2
	pop      {r3, r4, pc}             ; 020CA884 1880bde8


Sub_020CA888::
; Contains a loop
; arm at 0x020CA888, 0x40 bytes
; calls: ObjDestroy
; called from 26 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020CA888 f8402de9
	movs     r6, r2                   ; 020CA88C 0260b0e1
	mov      r7, r0                   ; 020CA890 0070a0e1
	addne    r5, r1, #1               ; 020CA894 01508112
	cmpne    r7, r5                   ; 020CA898 05005711
	popge    {r3, r4, r5, r6, r7, pc} ; 020CA89C f880bda8
	mvn      r4, #0                   ; 020CA8A0 0040e0e3
.loc_020CA8A4:
	ldr      r0, [r6, r7, lsl #2]     ; 020CA8A4 070196e7
	cmp      r0, r4                   ; 020CA8A8 040050e1
	beq      .loc_020CA8B8            ; 020CA8AC 0100000a
	bl       ObjDestroy               ; 020CA8B0 3be9feeb
	str      r4, [r6, r7, lsl #2]     ; 020CA8B4 074186e7
.loc_020CA8B8:
	add      r7, r7, #1               ; 020CA8B8 017087e2
	cmp      r7, r5                   ; 020CA8BC 050057e1
	blt      .loc_020CA8A4            ; 020CA8C0 f7ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 020CA8C4 f880bde8


Sub_020CA8C8::
; General logic (not yet identified)
; arm at 0x020CA8C8, 0x24 bytes
; calls: ObjDestroy
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CA8C8 38402de9
	movs     r5, r0                   ; 020CA8CC 0050b0e1
	ldrne    r0, [r5]                 ; 020CA8D0 00009515
	mvnne    r4, #0                   ; 020CA8D4 0040e013
	cmpne    r0, r4                   ; 020CA8D8 04005011
	popeq    {r3, r4, r5, pc}         ; 020CA8DC 3880bd08
	bl       ObjDestroy               ; 020CA8E0 2fe9feeb
	str      r4, [r5]                 ; 020CA8E4 004085e5
	pop      {r3, r4, r5, pc}         ; 020CA8E8 3880bde8


Sub_020CA8EC::
; General logic (not yet identified)
; arm at 0x020CA8EC, 0x1C bytes
; calls: ObjSetPosition
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 020CA8EC 08402de9
	cmp      r0, #0                   ; 020CA8F0 000050e3
	ldrne    r0, [r0]                 ; 020CA8F4 00009015
	cmnne    r0, #1                   ; 020CA8F8 01007013
	popeq    {r3, pc}                 ; 020CA8FC 0880bd08
	bl       ObjSetPosition           ; 020CA900 57e9feeb
	pop      {r3, pc}                 ; 020CA904 0880bde8


Sub_020CA908::
; General logic (not yet identified)
; arm at 0x020CA908, 0x28 bytes
; calls: ObjGetPosition
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020CA908 08402de9
	mvn      r3, #0                   ; 020CA90C 0030e0e3
	str      r3, [r1]                 ; 020CA910 003081e5
	str      r3, [r2]                 ; 020CA914 003082e5
	cmp      r0, #0                   ; 020CA918 000050e3
	ldrne    r0, [r0]                 ; 020CA91C 00009015
	cmpne    r0, r3                   ; 020CA920 03005011
	popeq    {r3, pc}                 ; 020CA924 0880bd08
	bl       ObjGetPosition           ; 020CA928 59e9feeb
	pop      {r3, pc}                 ; 020CA92C 0880bde8


Sub_020CA930::
; General logic (not yet identified)
; arm at 0x020CA930, 0x34 bytes
; calls: ObjGetAnim, ObjSetAnim
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CA930 38402de9
	movs     r5, r0                   ; 020CA934 0050b0e1
	ldrne    r0, [r5]                 ; 020CA938 00009515
	mov      r4, r1                   ; 020CA93C 0140a0e1
	cmnne    r0, #1                   ; 020CA940 01007013
	popeq    {r3, r4, r5, pc}         ; 020CA944 3880bd08
	bl       ObjGetAnim               ; 020CA948 7ee9feeb
	cmp      r0, r4                   ; 020CA94C 040050e1
	popeq    {r3, r4, r5, pc}         ; 020CA950 3880bd08
	ldr      r0, [r5]                 ; 020CA954 000095e5
	mov      r1, r4                   ; 020CA958 0410a0e1
	bl       ObjSetAnim               ; 020CA95C 67e9feeb
	pop      {r3, r4, r5, pc}         ; 020CA960 3880bde8


UiObjSetFlag2::
; ui_obj_set_flag2(handle_ptr, clear, ...): sets or clears flag 2 on the
; object a UI handle refers to (the handle holds -1 when empty).
; arm at 0x020CA964, 0x30 bytes
; calls: ObjFlagsSet, ObjFlagsClear
; called from 12 known site(s)
	.arm
	push     {r3, lr}                 ; 020CA964 08402de9
	cmp      r0, #0                   ; 020CA968 000050e3
	ldrne    r0, [r0]                 ; 020CA96C 00009015
	cmnne    r0, #1                   ; 020CA970 01007013
	popeq    {r3, pc}                 ; 020CA974 0880bd08
	cmp      r1, #0                   ; 020CA978 000051e3
	mov      r1, #2                   ; 020CA97C 0210a0e3
	bne      .loc_020CA98C            ; 020CA980 0100001a
	bl       ObjFlagsSet              ; 020CA984 bee9feeb
	pop      {r3, pc}                 ; 020CA988 0880bde8
.loc_020CA98C:
	bl       ObjFlagsClear            ; 020CA98C c6e9feeb
	pop      {r3, pc}                 ; 020CA990 0880bde8


Sub_020CA994::
; General logic (not yet identified)
; arm at 0x020CA994, 0x1C bytes
; calls: Sub_02084ED8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020CA994 08402de9
	cmp      r0, #0                   ; 020CA998 000050e3
	ldrne    r0, [r0]                 ; 020CA99C 00009015
	cmnne    r0, #1                   ; 020CA9A0 01007013
	popeq    {r3, pc}                 ; 020CA9A4 0880bd08
	bl       Sub_02084ED8             ; 020CA9A8 4ae9feeb
	pop      {r3, pc}                 ; 020CA9AC 0880bde8


Sub_020CA9B0::
; General logic (not yet identified)
; arm at 0x020CA9B0, 0x24 bytes
; calls: Sub_0209AC68
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CA9B0 38402de9
	movs     r5, r0                   ; 020CA9B4 0050b0e1
	ldrne    r0, [r5]                 ; 020CA9B8 00009515
	mvnne    r4, #0                   ; 020CA9BC 0040e013
	cmpne    r0, r4                   ; 020CA9C0 04005011
	popeq    {r3, r4, r5, pc}         ; 020CA9C4 3880bd08
	bl       Sub_0209AC68             ; 020CA9C8 a640ffeb
	str      r4, [r5]                 ; 020CA9CC 004085e5
	pop      {r3, r4, r5, pc}         ; 020CA9D0 3880bde8


Sub_020CA9D4::
; General logic (not yet identified)
; arm at 0x020CA9D4, 0x24 bytes
; calls: Sub_0208D7D4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CA9D4 38402de9
	movs     r5, r0                   ; 020CA9D8 0050b0e1
	ldrne    r0, [r5]                 ; 020CA9DC 00009515
	mvnne    r4, #0                   ; 020CA9E0 0040e013
	cmpne    r0, r4                   ; 020CA9E4 04005011
	popeq    {r3, r4, r5, pc}         ; 020CA9E8 3880bd08
	bl       Sub_0208D7D4             ; 020CA9EC 780bffeb
	str      r4, [r5]                 ; 020CA9F0 004085e5
	pop      {r3, r4, r5, pc}         ; 020CA9F4 3880bde8


Sub_020CA9F8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020CA9F8, 0x120 bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020CA9F8 30402de9
	sub      sp, sp, #0x1c            ; 020CA9FC 1cd04de2
	; ptr 0x021409F0
	ldr      r3, [pc, #0x108]         ; 020CAA00 08319fe5
	add      ip, sp, #0               ; 020CAA04 00c08de2
	mov      r5, r0                   ; 020CAA08 0050a0e1
	mov      r4, r1                   ; 020CAA0C 0140a0e1
	mov      r2, #0xc                 ; 020CAA10 0c20a0e3
.loc_020CAA14:
	ldrb     r0, [r3, #1]             ; 020CAA14 0100d3e5
	ldrb     r1, [r3], #2             ; 020CAA18 0210d3e4
	subs     r2, r2, #1               ; 020CAA1C 012052e2
	strb     r0, [ip, #1]             ; 020CAA20 0100cce5
	strb     r1, [ip], #2             ; 020CAA24 0210cce4
	bne      .loc_020CAA14            ; 020CAA28 f9ffff1a
	ldrb     r3, [r3]                 ; 020CAA2C 0030d3e5
	mov      r0, r4                   ; 020CAA30 0400a0e1
	mov      r1, #0                   ; 020CAA34 0010a0e3
	mov      r2, #8                   ; 020CAA38 0820a0e3
	strb     r3, [ip]                 ; 020CAA3C 0030cce5
	bl       MiCpuFill8               ; 020CAA40 50f5fceb
	cmp      r5, #0x63                ; 020CAA44 630055e3
	movgt    r5, #0x63                ; 020CAA48 6350a0c3
	cmp      r5, #0                   ; 020CAA4C 000055e3
	movlt    r5, #0                   ; 020CAA50 0050a0b3
	cmp      r5, #0xa                 ; 020CAA54 0a0055e3
	bge      .loc_020CAAA0            ; 020CAA58 100000aa
	lsl      r1, r5, #1               ; 020CAA5C 8510a0e1
	add      r2, sp, #0               ; 020CAA60 00208de2
	add      r0, r1, #1               ; 020CAA64 010081e2
	ldrsb    lr, [sp, #0x14]          ; 020CAA68 d4e1dde1
	ldrsb    ip, [sp, #0x15]          ; 020CAA6C d5c1dde1
	ldrsb    r5, [sp, #0x16]          ; 020CAA70 d651dde1
	ldrsb    r3, [sp, #0x17]          ; 020CAA74 d731dde1
	ldrsb    r1, [r2, r1]             ; 020CAA78 d11092e1
	ldrsb    r0, [r2, r0]             ; 020CAA7C d00092e1
	add      sp, sp, #0x1c            ; 020CAA80 1cd08de2
	strb     lr, [r4]                 ; 020CAA84 00e0c4e5
	strb     ip, [r4, #1]             ; 020CAA88 01c0c4e5
	strb     r5, [r4, #2]             ; 020CAA8C 0250c4e5
	strb     r3, [r4, #3]             ; 020CAA90 0330c4e5
	strb     r1, [r4, #4]             ; 020CAA94 0410c4e5
	strb     r0, [r4, #5]             ; 020CAA98 0500c4e5
	pop      {r4, r5, pc}             ; 020CAA9C 3080bde8
.loc_020CAAA0:
	ldr      ip, [pc, #0x6c]          ; 020CAAA0 6cc09fe5
	ldrsb    lr, [sp, #0x16]          ; 020CAAA4 d6e1dde1
	smull    r0, r1, ip, r5           ; 020CAAA8 9c05c1e0
	lsr      r3, r5, #0x1f            ; 020CAAAC a53fa0e1
	add      r1, r3, r1, asr #2       ; 020CAAB0 411183e0
	mov      r2, #0xa                 ; 020CAAB4 0a20a0e3
	smull    r1, r0, r2, r1           ; 020CAAB8 9211c0e0
	smull    r0, r2, ip, r5           ; 020CAABC 9c05c2e0
	sub      r1, r5, r1               ; 020CAAC0 011045e0
	add      r2, r3, r2, asr #2       ; 020CAAC4 422183e0
	lsl      r3, r2, #1               ; 020CAAC8 8230a0e1
	lsl      r1, r1, #1               ; 020CAACC 8110a0e1
	ldrsb    ip, [sp, #0x17]          ; 020CAAD0 d7c1dde1
	add      r5, sp, #0               ; 020CAAD4 00508de2
	add      r2, r3, #1               ; 020CAAD8 012083e2
	add      r0, r1, #1               ; 020CAADC 010081e2
	ldrsb    r3, [r5, r3]             ; 020CAAE0 d33095e1
	ldrsb    r2, [r5, r2]             ; 020CAAE4 d22095e1
	ldrsb    r1, [r5, r1]             ; 020CAAE8 d11095e1
	ldrsb    r0, [r5, r0]             ; 020CAAEC d00095e1
	strb     lr, [r4]                 ; 020CAAF0 00e0c4e5
	strb     ip, [r4, #1]             ; 020CAAF4 01c0c4e5
	strb     r3, [r4, #2]             ; 020CAAF8 0230c4e5
	strb     r2, [r4, #3]             ; 020CAAFC 0320c4e5
	strb     r1, [r4, #4]             ; 020CAB00 0410c4e5
	strb     r0, [r4, #5]             ; 020CAB04 0500c4e5
	add      sp, sp, #0x1c            ; 020CAB08 1cd08de2
	pop      {r4, r5, pc}             ; 020CAB0C 3080bde8
	.word    0x021409F0          ; 020CAB10
	.word    0x66666667          ; 020CAB14


Sub_020CAB18::
; General logic (not yet identified)
; arm at 0x020CAB18, 0x8 bytes
; called from 2 known site(s)
	.arm
	mvn      r0, #0                   ; 020CAB18 0000e0e3
	mov      pc, lr                   ; 020CAB1C 0ef0a0e1


Memcpy_020CAB20::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020CAB20, 0x8C bytes, class: memcpy
; called from 0 known site(s)
	.arm
	; ptr 0x02140A0C
	ldr      lr, [pc, #0x80]          ; 020CAB20 80e09fe5
	add      ip, sp, #0               ; 020CAB24 00c08de2
	mov      r3, #0xf2                ; 020CAB28 f230a0e3
.loc_020CAB2C:
	ldrb     r1, [lr, #1]             ; 020CAB2C 0110dee5
	ldrb     r2, [lr], #2             ; 020CAB30 0220dee4
	subs     r3, r3, #1               ; 020CAB34 013053e2
	strb     r1, [ip, #1]             ; 020CAB38 0110cce5
	strb     r2, [ip], #2             ; 020CAB3C 0220cce4
	bne      .loc_020CAB2C            ; 020CAB40 f9ffff1a
	ldrb     r1, [lr]                 ; 020CAB44 0010dee5
	ldrsb    r4, [r0]                 ; 020CAB48 d040d0e1
	mov      lr, #0                   ; 020CAB4C 00e0a0e3
	strb     r1, [ip]                 ; 020CAB50 0010cce5
	add      r3, sp, #0               ; 020CAB54 00308de2
.loc_020CAB58:
	lsl      r1, lr, #1               ; 020CAB58 8e10a0e1
	ldrsb    r5, [r3, r1]             ; 020CAB5C d15093e1
	add      ip, r3, lr, lsl #1       ; 020CAB60 8ec083e0
	cmp      r4, r5                   ; 020CAB64 050054e1
	ldrsbeq  r2, [r0, #1]             ; 020CAB68 d120d001
	ldrsbeq  r1, [ip, #1]             ; 020CAB6C d110dc01
	cmpeq    r2, r1                   ; 020CAB70 01005201
	addeq    sp, sp, #0x1e8           ; 020CAB74 7adf8d02
	moveq    r0, lr                   ; 020CAB78 0e00a001
	popeq    {r3, r4, r5, pc}         ; 020CAB7C 3880bd08
	cmp      r5, #0x81                ; 020CAB80 810055e3
	ldrsbeq  r1, [ip, #1]             ; 020CAB84 d110dc01
	cmpeq    r1, #0x40                ; 020CAB88 40005103
	addne    r1, lr, #1               ; 020CAB8C 01108e12
	lslne    r1, r1, #0x10            ; 020CAB90 0118a011
	asrne    lr, r1, #0x10            ; 020CAB94 41e8a011
	bne      .loc_020CAB58            ; 020CAB98 eeffff1a
	mvn      r0, #0                   ; 020CAB9C 0000e0e3
	add      sp, sp, #0x1e8           ; 020CABA0 7adf8de2
	pop      {r3, r4, r5, pc}         ; 020CABA4 3880bde8
	.word    0x02140A0C          ; 020CABA8


Strlen_020CABAC::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020CABAC, 0x5C bytes, class: strlen
; called from 1 known site(s)
	.arm
	mov      r3, #0                   ; 020CABAC 0030a0e3
.loc_020CABB0:
	ldrb     ip, [r0, r3]             ; 020CABB0 03c0d0e7
	cmp      ip, #0xff                ; 020CABB4 ff005ce3
	ldrbeq   r2, [r1, r3]             ; 020CABB8 0320d107
	cmpeq    r2, #0xff                ; 020CABBC ff005203
	moveq    r0, #0                   ; 020CABC0 0000a003
	bxeq     lr                       ; 020CABC4 1eff2f01
	cmp      ip, #0xff                ; 020CABC8 ff005ce3
	mvneq    r0, #0                   ; 020CABCC 0000e003
	bxeq     lr                       ; 020CABD0 1eff2f01
	ldrb     r2, [r1, r3]             ; 020CABD4 0320d1e7
	cmp      r2, #0xff                ; 020CABD8 ff0052e3
	moveq    r0, #1                   ; 020CABDC 0100a003
	bxeq     lr                       ; 020CABE0 1eff2f01
	cmp      ip, r2                   ; 020CABE4 02005ce1
	mvnlo    r0, #0                   ; 020CABE8 0000e033
	bxlo     lr                       ; 020CABEC 1eff2f31
	movhi    r0, #1                   ; 020CABF0 0100a083
	bxhi     lr                       ; 020CABF4 1eff2f81
	add      r2, r3, #1               ; 020CABF8 012083e2
	lsl      r2, r2, #0x10            ; 020CABFC 0228a0e1
	asr      r3, r2, #0x10            ; 020CAC00 4238a0e1
	b        .loc_020CABB0            ; 020CAC04 e9ffffea


Thunk_020CAC08::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CAC08, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 020CAC08 1eff2fe1


Sub_020CAC0C::
; Uses multiply instructions
; Contains a loop
; arm at 0x020CAC0C, 0x154 bytes
; calls: Sub_020CAB18, Strlen_020CABAC, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CAC0C f04f2de9
	sub      sp, sp, #0x94            ; 020CAC10 94d04de2
	mov      sl, r0                   ; 020CAC14 00a0a0e1
	mov      r0, r1                   ; 020CAC18 0100a0e1
	str      r1, [sp]                 ; 020CAC1C 00108de5
	cmp      r0, #0                   ; 020CAC20 000050e3
	mov      r7, #0                   ; 020CAC24 0070a0e3
	ble      .loc_020CAC80            ; 020CAC28 140000da
	mov      r5, #0xff                ; 020CAC2C ff50a0e3
	mov      r6, r7                   ; 020CAC30 0760a0e1
	mov      r4, #0x8c                ; 020CAC34 8c40a0e3
.loc_020CAC38:
	mla      sb, r7, r4, sl           ; 020CAC38 97a429e0
	mov      r8, r6                   ; 020CAC3C 0680a0e1
.loc_020CAC40:
	lsl      r1, r8, #1               ; 020CAC40 8810a0e1
	ldrsb    r0, [sb, r1]             ; 020CAC44 d10099e1
	cmp      r0, #0                   ; 020CAC48 000050e3
	addeq    r0, sb, r8               ; 020CAC4C 08008900
	strbeq   r5, [r0, #0x60]          ; 020CAC50 6050c005
	beq      .loc_020CAC70            ; 020CAC54 0500000a
	add      r0, sb, r1               ; 020CAC58 010089e0
	bl       Sub_020CAB18             ; 020CAC5C adffffeb
	add      r1, sb, r8               ; 020CAC60 081089e0
	strb     r0, [r1, #0x60]          ; 020CAC64 6000c1e5
	add      r8, r8, #1               ; 020CAC68 018088e2
	b        .loc_020CAC40            ; 020CAC6C f3ffffea
.loc_020CAC70:
	ldr      r0, [sp]                 ; 020CAC70 00009de5
	add      r7, r7, #1               ; 020CAC74 017087e2
	cmp      r7, r0                   ; 020CAC78 000057e1
	blt      .loc_020CAC38            ; 020CAC7C edffffba
.loc_020CAC80:
	ldr      r0, [sp]                 ; 020CAC80 00009de5
	mov      sb, #0                   ; 020CAC84 0090a0e3
	sub      r0, r0, #1               ; 020CAC88 010040e2
	str      r0, [sp, #4]             ; 020CAC8C 04008de5
	cmp      r0, #0                   ; 020CAC90 000050e3
	ble      .loc_020CAD28            ; 020CAC94 230000da
	mov      r5, #0x8c                ; 020CAC98 8c50a0e3
	add      r6, sp, #8               ; 020CAC9C 08608de2
	mov      fp, r5                   ; 020CACA0 05b0a0e1
.loc_020CACA4:
	ldr      r8, [sp, #4]             ; 020CACA4 04809de5
	mov      r0, r8                   ; 020CACA8 0800a0e1
	cmp      r0, sb                   ; 020CACAC 090050e1
	ble      .loc_020CAD18            ; 020CACB0 180000da
.loc_020CACB4:
	mul      r7, r8, fp               ; 020CACB4 980b07e0
	sub      r0, r7, #0x8c            ; 020CACB8 8c0047e2
	add      r0, sl, r0               ; 020CACBC 00008ae0
	add      r1, sl, r7               ; 020CACC0 07108ae0
	add      r0, r0, #0x60            ; 020CACC4 600080e2
	add      r1, r1, #0x60            ; 020CACC8 601081e2
	bl       Strlen_020CABAC          ; 020CACCC b6ffffeb
	cmp      r0, #1                   ; 020CACD0 010050e3
	bne      .loc_020CAD0C            ; 020CACD4 0c00001a
	mov      r1, r6                   ; 020CACD8 0610a0e1
	mov      r2, r5                   ; 020CACDC 0520a0e1
	add      r0, sl, r7               ; 020CACE0 07008ae0
	bl       MiCpuCopy8               ; 020CACE4 05f5fceb
	sub      r4, r7, #0x8c            ; 020CACE8 8c4047e2
	mov      r2, r5                   ; 020CACEC 0520a0e1
	add      r1, sl, r7               ; 020CACF0 07108ae0
	add      r0, sl, r4               ; 020CACF4 04008ae0
	bl       MiCpuCopy8               ; 020CACF8 00f5fceb
	add      r1, sl, r4               ; 020CACFC 04108ae0
	mov      r0, r6                   ; 020CAD00 0600a0e1
	mov      r2, r5                   ; 020CAD04 0520a0e1
	bl       MiCpuCopy8               ; 020CAD08 fcf4fceb
.loc_020CAD0C:
	sub      r8, r8, #1               ; 020CAD0C 018048e2
	cmp      r8, sb                   ; 020CAD10 090058e1
	bgt      .loc_020CACB4            ; 020CAD14 e6ffffca
.loc_020CAD18:
	ldr      r0, [sp, #4]             ; 020CAD18 04009de5
	add      sb, sb, #1               ; 020CAD1C 019089e2
	cmp      sb, r0                   ; 020CAD20 000059e1
	blt      .loc_020CACA4            ; 020CAD24 deffffba
.loc_020CAD28:
	ldr      r0, [sp]                 ; 020CAD28 00009de5
	mov      r2, #0                   ; 020CAD2C 0020a0e3
	cmp      r0, #0                   ; 020CAD30 000050e3
	addle    sp, sp, #0x94            ; 020CAD34 94d08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CAD38 f08fbdd8
	mov      r1, #0x8c                ; 020CAD3C 8c10a0e3
.loc_020CAD40:
	mla      r0, r2, r1, sl           ; 020CAD40 92a120e0
	strh     r2, [r0, #0x7c]          ; 020CAD44 bc27c0e1
	ldr      r0, [sp]                 ; 020CAD48 00009de5
	add      r2, r2, #1               ; 020CAD4C 012082e2
	cmp      r2, r0                   ; 020CAD50 000052e1
	blt      .loc_020CAD40            ; 020CAD54 f9ffffba
	add      sp, sp, #0x94            ; 020CAD58 94d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CAD5C f08fbde8


Sub_020CAD60::
; Uses multiply instructions
; Contains a loop
; arm at 0x020CAD60, 0xC0 bytes
; calls: MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CAD60 f84f2de9
	sub      sp, sp, #0x90            ; 020CAD64 90d04de2
	sub      r1, r1, #1               ; 020CAD68 011041e2
	mov      r4, r0                   ; 020CAD6C 0040a0e1
	mov      r0, r1                   ; 020CAD70 0100a0e1
	str      r1, [sp]                 ; 020CAD74 00108de5
	cmp      r0, #0                   ; 020CAD78 000050e3
	mov      sb, #0                   ; 020CAD7C 0090a0e3
	addle    sp, sp, #0x90            ; 020CAD80 90d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CAD84 f88fbdd8
	mov      r6, #0x8c                ; 020CAD88 8c60a0e3
	add      r7, sp, #4               ; 020CAD8C 04708de2
	mov      fp, r6                   ; 020CAD90 06b0a0e1
.loc_020CAD94:
	ldr      r8, [sp]                 ; 020CAD94 00809de5
	mov      r0, r8                   ; 020CAD98 0800a0e1
	cmp      r0, sb                   ; 020CAD9C 090050e1
	ble      .loc_020CAE08            ; 020CADA0 180000da
.loc_020CADA4:
	mul      r5, r8, fp               ; 020CADA4 980b05e0
	add      sl, r4, r5               ; 020CADA8 05a084e0
	ldr      ip, [sl, #-0x20]         ; 020CADAC 20c01ae5
	ldr      lr, [sl, #-0x1c]         ; 020CADB0 1ce01ae5
	ldr      r0, [sl, #0x70]          ; 020CADB4 70009ae5
	ldr      r2, [sl, #0x6c]          ; 020CADB8 6c209ae5
	cmp      lr, r0                   ; 020CADBC 00005ee1
	cmpeq    ip, r2                   ; 020CADC0 02005c01
	bls      .loc_020CADFC            ; 020CADC4 0c00009a
	mov      r0, sl                   ; 020CADC8 0a00a0e1
	mov      r1, r7                   ; 020CADCC 0710a0e1
	mov      r2, r6                   ; 020CADD0 0620a0e1
	bl       MiCpuCopy8               ; 020CADD4 c9f4fceb
	sub      r5, r5, #0x8c            ; 020CADD8 8c5045e2
	mov      r1, sl                   ; 020CADDC 0a10a0e1
	mov      r2, r6                   ; 020CADE0 0620a0e1
	add      r0, r4, r5               ; 020CADE4 050084e0
	bl       MiCpuCopy8               ; 020CADE8 c4f4fceb
	add      r1, r4, r5               ; 020CADEC 051084e0
	mov      r0, r7                   ; 020CADF0 0700a0e1
	mov      r2, r6                   ; 020CADF4 0620a0e1
	bl       MiCpuCopy8               ; 020CADF8 c0f4fceb
.loc_020CADFC:
	sub      r8, r8, #1               ; 020CADFC 018048e2
	cmp      r8, sb                   ; 020CAE00 090058e1
	bgt      .loc_020CADA4            ; 020CAE04 e6ffffca
.loc_020CAE08:
	ldr      r0, [sp]                 ; 020CAE08 00009de5
	add      sb, sb, #1               ; 020CAE0C 019089e2
	cmp      sb, r0                   ; 020CAE10 000059e1
	blt      .loc_020CAD94            ; 020CAE14 deffffba
	add      sp, sp, #0x90            ; 020CAE18 90d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CAE1C f88fbde8


Sub_020CAE20::
; Uses multiply instructions
; Contains a loop
; arm at 0x020CAE20, 0xC0 bytes
; calls: MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CAE20 f84f2de9
	sub      sp, sp, #0x90            ; 020CAE24 90d04de2
	sub      r1, r1, #1               ; 020CAE28 011041e2
	mov      r4, r0                   ; 020CAE2C 0040a0e1
	mov      r0, r1                   ; 020CAE30 0100a0e1
	str      r1, [sp]                 ; 020CAE34 00108de5
	cmp      r0, #0                   ; 020CAE38 000050e3
	mov      sb, #0                   ; 020CAE3C 0090a0e3
	addle    sp, sp, #0x90            ; 020CAE40 90d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CAE44 f88fbdd8
	mov      r6, #0x8c                ; 020CAE48 8c60a0e3
	add      r7, sp, #4               ; 020CAE4C 04708de2
	mov      fp, r6                   ; 020CAE50 06b0a0e1
.loc_020CAE54:
	ldr      r8, [sp]                 ; 020CAE54 00809de5
	mov      r0, r8                   ; 020CAE58 0800a0e1
	cmp      r0, sb                   ; 020CAE5C 090050e1
	ble      .loc_020CAEC8            ; 020CAE60 180000da
.loc_020CAE64:
	mul      r5, r8, fp               ; 020CAE64 980b05e0
	add      sl, r4, r5               ; 020CAE68 05a084e0
	ldr      ip, [sl, #-0x20]         ; 020CAE6C 20c01ae5
	ldr      lr, [sl, #-0x1c]         ; 020CAE70 1ce01ae5
	ldr      r0, [sl, #0x70]          ; 020CAE74 70009ae5
	ldr      r2, [sl, #0x6c]          ; 020CAE78 6c209ae5
	cmp      lr, r0                   ; 020CAE7C 00005ee1
	cmpeq    ip, r2                   ; 020CAE80 02005c01
	bhs      .loc_020CAEBC            ; 020CAE84 0c00002a
	mov      r0, sl                   ; 020CAE88 0a00a0e1
	mov      r1, r7                   ; 020CAE8C 0710a0e1
	mov      r2, r6                   ; 020CAE90 0620a0e1
	bl       MiCpuCopy8               ; 020CAE94 99f4fceb
	sub      r5, r5, #0x8c            ; 020CAE98 8c5045e2
	mov      r1, sl                   ; 020CAE9C 0a10a0e1
	mov      r2, r6                   ; 020CAEA0 0620a0e1
	add      r0, r4, r5               ; 020CAEA4 050084e0
	bl       MiCpuCopy8               ; 020CAEA8 94f4fceb
	add      r1, r4, r5               ; 020CAEAC 051084e0
	mov      r0, r7                   ; 020CAEB0 0700a0e1
	mov      r2, r6                   ; 020CAEB4 0620a0e1
	bl       MiCpuCopy8               ; 020CAEB8 90f4fceb
.loc_020CAEBC:
	sub      r8, r8, #1               ; 020CAEBC 018048e2
	cmp      r8, sb                   ; 020CAEC0 090058e1
	bgt      .loc_020CAE64            ; 020CAEC4 e6ffffca
.loc_020CAEC8:
	ldr      r0, [sp]                 ; 020CAEC8 00009de5
	add      sb, sb, #1               ; 020CAECC 019089e2
	cmp      sb, r0                   ; 020CAED0 000059e1
	blt      .loc_020CAE54            ; 020CAED4 deffffba
	add      sp, sp, #0x90            ; 020CAED8 90d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CAEDC f88fbde8


Sub_020CAEE0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020CAEE0, 0x428 bytes
; calls: SaveDigimonFindSlot, SaveDigimonGet, SpeciesGetInfo, PartyContains, Sub_020AE4C4, Sub_020AE508, Strcpy, Sub_020CAD60 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CAEE0 f84f2de9
	mov      r8, r1                   ; 020CAEE4 0180a0e1
	mov      sb, r0                   ; 020CAEE8 0090a0e1
	mov      r7, r2                   ; 020CAEEC 0270a0e1
	cmp      r8, #0                   ; 020CAEF0 000058e3
	mov      r5, #0                   ; 020CAEF4 0050a0e3
	ble      .loc_020CB090            ; 020CAEF8 640000da
	mov      fp, r5                   ; 020CAEFC 05b0a0e1
	mvn      sl, #0                   ; 020CAF00 00a0e0e3
.loc_020CAF04:
	mov      r0, #0x8c                ; 020CAF04 8c00a0e3
	mla      r6, r5, r0, sb           ; 020CAF08 959026e0
	ldr      r1, [r6, #0x78]          ; 020CAF0C 781096e5
	ldr      r0, [r6, #0x74]          ; 020CAF10 740096e5
	cmp      r1, #0                   ; 020CAF14 000051e3
	cmpeq    r0, #0                   ; 020CAF18 00005003
	streq    sl, [r6, #0x6c]          ; 020CAF1C 6ca08605
	moveq    r0, #0                   ; 020CAF20 0000a003
	streq    r0, [r6, #0x70]          ; 020CAF24 70008605
	beq      .loc_020CB07C            ; 020CAF28 5300000a
	bl       SaveDigimonFindSlot      ; 020CAF2C b38bffeb
	bl       SaveDigimonGet           ; 020CAF30 cb8bffeb
	mov      r4, r0                   ; 020CAF34 0040a0e1
	ldrsh    r0, [r4, #0xc]           ; 020CAF38 fc00d4e1
	bl       SpeciesGetInfo           ; 020CAF3C 2586ffeb
	cmp      r7, #5                   ; 020CAF40 050057e3
	addls    pc, pc, r7, lsl #2       ; 020CAF44 07f18f90
	b        .loc_020CB07C            ; 020CAF48 4b0000ea
.loc_020CAF4C:
	b        .loc_020CAF64            ; 020CAF4C 040000ea
.loc_020CAF50:
	b        .loc_020CB03C            ; 020CAF50 390000ea
.loc_020CAF54:
	b        .loc_020CB050            ; 020CAF54 3d0000ea
.loc_020CAF58:
	b        .loc_020CB05C            ; 020CAF58 3f0000ea
.loc_020CAF5C:
	b        .loc_020CB06C            ; 020CAF5C 420000ea
.loc_020CAF60:
	b        .loc_020CB07C            ; 020CAF60 450000ea
.loc_020CAF64:
	mov      r0, #6                   ; 020CAF64 0600a0e3
	str      r0, [r6, #0x6c]          ; 020CAF68 6c0086e5
	str      fp, [r6, #0x70]          ; 020CAF6C 70b086e5
	ldr      r0, [r6, #0x74]          ; 020CAF70 740096e5
	ldr      r1, [r6, #0x78]          ; 020CAF74 781096e5
	bl       PartyContains            ; 020CAF78 3b8dffeb
	cmp      r0, #1                   ; 020CAF7C 010050e3
	streq    fp, [r6, #0x6c]          ; 020CAF80 6cb08605
	streq    fp, [r6, #0x70]          ; 020CAF84 70b08605
	ldr      r0, [r6, #0x74]          ; 020CAF88 740096e5
	ldr      r1, [r6, #0x78]          ; 020CAF8C 781096e5
	mov      r2, #0                   ; 020CAF90 0020a0e3
	bl       Sub_020AE4C4             ; 020CAF94 4a8dffeb
	cmp      r0, #1                   ; 020CAF98 010050e3
	moveq    r0, #1                   ; 020CAF9C 0100a003
	streq    r0, [r6, #0x6c]          ; 020CAFA0 6c008605
	moveq    r0, #0                   ; 020CAFA4 0000a003
	streq    r0, [r6, #0x70]          ; 020CAFA8 70008605
	ldr      r0, [r6, #0x74]          ; 020CAFAC 740096e5
	ldr      r1, [r6, #0x78]          ; 020CAFB0 781096e5
	mov      r2, #1                   ; 020CAFB4 0120a0e3
	bl       Sub_020AE4C4             ; 020CAFB8 418dffeb
	cmp      r0, #1                   ; 020CAFBC 010050e3
	moveq    r0, #2                   ; 020CAFC0 0200a003
	streq    r0, [r6, #0x6c]          ; 020CAFC4 6c008605
	moveq    r0, #0                   ; 020CAFC8 0000a003
	streq    r0, [r6, #0x70]          ; 020CAFCC 70008605
	ldr      r0, [r6, #0x74]          ; 020CAFD0 740096e5
	ldr      r1, [r6, #0x78]          ; 020CAFD4 781096e5
	mov      r2, #2                   ; 020CAFD8 0220a0e3
	bl       Sub_020AE4C4             ; 020CAFDC 388dffeb
	cmp      r0, #1                   ; 020CAFE0 010050e3
	moveq    r0, #3                   ; 020CAFE4 0300a003
	streq    r0, [r6, #0x6c]          ; 020CAFE8 6c008605
	moveq    r0, #0                   ; 020CAFEC 0000a003
	streq    r0, [r6, #0x70]          ; 020CAFF0 70008605
	ldr      r0, [r6, #0x74]          ; 020CAFF4 740096e5
	ldr      r1, [r6, #0x78]          ; 020CAFF8 781096e5
	mov      r2, #3                   ; 020CAFFC 0320a0e3
	bl       Sub_020AE4C4             ; 020CB000 2f8dffeb
	cmp      r0, #1                   ; 020CB004 010050e3
	moveq    r0, #4                   ; 020CB008 0400a003
	streq    r0, [r6, #0x6c]          ; 020CB00C 6c008605
	moveq    r0, #0                   ; 020CB010 0000a003
	streq    r0, [r6, #0x70]          ; 020CB014 70008605
	ldr      r0, [r6, #0x74]          ; 020CB018 740096e5
	ldr      r1, [r6, #0x78]          ; 020CB01C 781096e5
	bl       Sub_020AE508             ; 020CB020 388dffeb
	cmp      r0, #1                   ; 020CB024 010050e3
	moveq    r0, #5                   ; 020CB028 0500a003
	streq    r0, [r6, #0x6c]          ; 020CB02C 6c008605
	moveq    r0, #0                   ; 020CB030 0000a003
	streq    r0, [r6, #0x70]          ; 020CB034 70008605
	b        .loc_020CB07C            ; 020CB038 0f0000ea
.loc_020CB03C:
	ldrsb    r0, [r4, #0x3c]          ; 020CB03C dc03d4e1
.loc_020CB040:
	str      r0, [r6, #0x6c]          ; 020CB040 6c0086e5
	asr      r0, r0, #0x1f            ; 020CB044 c00fa0e1
	str      r0, [r6, #0x70]          ; 020CB048 700086e5
	b        .loc_020CB07C            ; 020CB04C 0a0000ea
.loc_020CB050:
	ldr      r0, [r0]                 ; 020CB050 000090e5
	ldrsb    r0, [r0, #3]             ; 020CB054 d300d0e1
	b        .loc_020CB040            ; 020CB058 f8ffffea
.loc_020CB05C:
	mov      r0, r6                   ; 020CB05C 0600a0e1
	add      r1, r4, #0xe             ; 020CB060 0e1084e2
	bl       Strcpy                   ; 020CB064 f43efdeb
	b        .loc_020CB07C            ; 020CB068 030000ea
.loc_020CB06C:
	add      r1, r6, #0x74            ; 020CB06C 741086e2
	add      r0, r6, #0x6c            ; 020CB070 6c0086e2
	ldm      r1, {r2, r3}             ; 020CB074 0c0091e8
	stm      r0, {r2, r3}             ; 020CB078 0c0080e8
.loc_020CB07C:
	add      r0, r5, #1               ; 020CB07C 010085e2
	lsl      r0, r0, #0x10            ; 020CB080 0008a0e1
	cmp      r8, r0, asr #16          ; 020CB084 400858e1
	asr      r5, r0, #0x10            ; 020CB088 4058a0e1
	bgt      .loc_020CAF04            ; 020CB08C 9cffffca
.loc_020CB090:
	cmp      r7, #5                   ; 020CB090 050057e3
	mov      r4, #0x8c                ; 020CB094 8c40a0e3
	addls    pc, pc, r7, lsl #2       ; 020CB098 07f18f90
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB09C f88fbde8
.loc_020CB0A0:
	b        .loc_020CB0B8            ; 020CB0A0 040000ea
.loc_020CB0A4:
	b        .loc_020CB140            ; 020CB0A4 250000ea
.loc_020CB0A8:
	b        .loc_020CB1C8            ; 020CB0A8 460000ea
.loc_020CB0AC:
	b        .loc_020CB250            ; 020CB0AC 670000ea
.loc_020CB0B0:
	b        .loc_020CB2C0            ; 020CB0B0 820000ea
.loc_020CB0B4:
	b        .loc_020CB2F8            ; 020CB0B4 8f0000ea
.loc_020CB0B8:
	mov      r0, sb                   ; 020CB0B8 0900a0e1
	mov      r1, r8                   ; 020CB0BC 0810a0e1
	bl       Sub_020CAD60             ; 020CB0C0 26ffffeb
	cmp      r8, #0                   ; 020CB0C4 000058e3
	mov      r2, #0                   ; 020CB0C8 0020a0e3
	ble      .loc_020CB0EC            ; 020CB0CC 060000da
.loc_020CB0D0:
	smlabb   r1, r2, r4, sb           ; 020CB0D0 829401e1
	add      r0, r2, #1               ; 020CB0D4 010082e2
	lsl      r0, r0, #0x10            ; 020CB0D8 0008a0e1
	strh     r2, [r1, #0x80]          ; 020CB0DC b028c1e1
	cmp      r8, r0, asr #16          ; 020CB0E0 400858e1
	asr      r2, r0, #0x10            ; 020CB0E4 4028a0e1
	bgt      .loc_020CB0D0            ; 020CB0E8 f8ffffca
.loc_020CB0EC:
	sub      r6, r8, #1               ; 020CB0EC 016048e2
	mov      r7, #0                   ; 020CB0F0 0070a0e3
	cmp      r6, #0                   ; 020CB0F4 000056e3
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB0F8 f88fbdd8
	mov      r1, #0x8c                ; 020CB0FC 8c10a0e3
.loc_020CB100:
	smlabb   r3, r7, r1, sb           ; 020CB100 879103e1
	ldr      r4, [r3, #0x6c]          ; 020CB104 6c4093e5
	ldr      r5, [r3, #0x70]          ; 020CB108 705093e5
	ldr      r0, [r3, #0xfc]          ; 020CB10C fc0093e5
	ldr      r2, [r3, #0xf8]          ; 020CB110 f82093e5
	cmp      r5, r0                   ; 020CB114 000055e1
	cmpeq    r4, r2                   ; 020CB118 02005401
	ldrsheq  r2, [r3, #0x80]          ; 020CB11C f028d301
	addeq    r0, r3, #0x100           ; 020CB120 010c8302
	strheq   r2, [r0, #0xc]           ; 020CB124 bc20c001
	add      r0, r7, #1               ; 020CB128 010087e2
	lsl      r0, r0, #0x10            ; 020CB12C 0008a0e1
	cmp      r6, r0, asr #16          ; 020CB130 400856e1
	asr      r7, r0, #0x10            ; 020CB134 4078a0e1
	bgt      .loc_020CB100            ; 020CB138 f0ffffca
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB13C f88fbde8
.loc_020CB140:
	mov      r0, sb                   ; 020CB140 0900a0e1
	mov      r1, r8                   ; 020CB144 0810a0e1
	bl       Sub_020CAE20             ; 020CB148 34ffffeb
	cmp      r8, #0                   ; 020CB14C 000058e3
	mov      r2, #0                   ; 020CB150 0020a0e3
	ble      .loc_020CB174            ; 020CB154 060000da
.loc_020CB158:
	smlabb   r1, r2, r4, sb           ; 020CB158 829401e1
	add      r0, r2, #1               ; 020CB15C 010082e2
	lsl      r0, r0, #0x10            ; 020CB160 0008a0e1
	strh     r2, [r1, #0x7e]          ; 020CB164 be27c1e1
	cmp      r8, r0, asr #16          ; 020CB168 400858e1
	asr      r2, r0, #0x10            ; 020CB16C 4028a0e1
	bgt      .loc_020CB158            ; 020CB170 f8ffffca
.loc_020CB174:
	sub      r6, r8, #1               ; 020CB174 016048e2
	mov      r7, #0                   ; 020CB178 0070a0e3
	cmp      r6, #0                   ; 020CB17C 000056e3
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB180 f88fbdd8
	mov      r1, #0x8c                ; 020CB184 8c10a0e3
.loc_020CB188:
	smlabb   r3, r7, r1, sb           ; 020CB188 879103e1
	ldr      r4, [r3, #0x6c]          ; 020CB18C 6c4093e5
	ldr      r5, [r3, #0x70]          ; 020CB190 705093e5
	ldr      r0, [r3, #0xfc]          ; 020CB194 fc0093e5
	ldr      r2, [r3, #0xf8]          ; 020CB198 f82093e5
	cmp      r5, r0                   ; 020CB19C 000055e1
	cmpeq    r4, r2                   ; 020CB1A0 02005401
	ldrsheq  r2, [r3, #0x7e]          ; 020CB1A4 fe27d301
	addeq    r0, r3, #0x100           ; 020CB1A8 010c8302
	strheq   r2, [r0, #0xa]           ; 020CB1AC ba20c001
	add      r0, r7, #1               ; 020CB1B0 010087e2
	lsl      r0, r0, #0x10            ; 020CB1B4 0008a0e1
	cmp      r6, r0, asr #16          ; 020CB1B8 400856e1
	asr      r7, r0, #0x10            ; 020CB1BC 4078a0e1
	bgt      .loc_020CB188            ; 020CB1C0 f0ffffca
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB1C4 f88fbde8
.loc_020CB1C8:
	mov      r0, sb                   ; 020CB1C8 0900a0e1
	mov      r1, r8                   ; 020CB1CC 0810a0e1
	bl       Sub_020CAD60             ; 020CB1D0 e2feffeb
	cmp      r8, #0                   ; 020CB1D4 000058e3
	mov      r2, #0                   ; 020CB1D8 0020a0e3
	ble      .loc_020CB1FC            ; 020CB1DC 060000da
.loc_020CB1E0:
	smlabb   r1, r2, r4, sb           ; 020CB1E0 829401e1
	add      r0, r2, #1               ; 020CB1E4 010082e2
	lsl      r0, r0, #0x10            ; 020CB1E8 0008a0e1
	strh     r2, [r1, #0x82]          ; 020CB1EC b228c1e1
	cmp      r8, r0, asr #16          ; 020CB1F0 400858e1
	asr      r2, r0, #0x10            ; 020CB1F4 4028a0e1
	bgt      .loc_020CB1E0            ; 020CB1F8 f8ffffca
.loc_020CB1FC:
	sub      r6, r8, #1               ; 020CB1FC 016048e2
	mov      r7, #0                   ; 020CB200 0070a0e3
	cmp      r6, #0                   ; 020CB204 000056e3
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB208 f88fbdd8
	mov      r1, #0x8c                ; 020CB20C 8c10a0e3
.loc_020CB210:
	smlabb   r3, r7, r1, sb           ; 020CB210 879103e1
	ldr      r4, [r3, #0x6c]          ; 020CB214 6c4093e5
	ldr      r5, [r3, #0x70]          ; 020CB218 705093e5
	ldr      r0, [r3, #0xfc]          ; 020CB21C fc0093e5
	ldr      r2, [r3, #0xf8]          ; 020CB220 f82093e5
	cmp      r5, r0                   ; 020CB224 000055e1
	cmpeq    r4, r2                   ; 020CB228 02005401
	ldrsheq  r2, [r3, #0x82]          ; 020CB22C f228d301
	addeq    r0, r3, #0x100           ; 020CB230 010c8302
	strheq   r2, [r0, #0xe]           ; 020CB234 be20c001
	add      r0, r7, #1               ; 020CB238 010087e2
	lsl      r0, r0, #0x10            ; 020CB23C 0008a0e1
	cmp      r6, r0, asr #16          ; 020CB240 400856e1
	asr      r7, r0, #0x10            ; 020CB244 4078a0e1
	bgt      .loc_020CB210            ; 020CB248 f0ffffca
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB24C f88fbde8
.loc_020CB250:
	mov      r0, sb                   ; 020CB250 0900a0e1
	mov      r1, r8                   ; 020CB254 0810a0e1
	bl       Sub_020CAC0C             ; 020CB258 6bfeffeb
	sub      r7, r8, #1               ; 020CB25C 017048e2
	mov      sl, #0                   ; 020CB260 00a0a0e3
	cmp      r7, #0                   ; 020CB264 000057e3
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB268 f88fbdd8
	mov      fp, #0xc                 ; 020CB26C 0cb0a0e3
	mov      r5, r4                   ; 020CB270 0450a0e1
	mov      r6, r4                   ; 020CB274 0460a0e1
.loc_020CB278:
	add      r0, sl, #1               ; 020CB278 01008ae2
	mla      r1, r0, r6, sb           ; 020CB27C 909621e0
	smlabb   r8, sl, r5, sb           ; 020CB280 8a9508e1
	add      r0, r1, #0x60            ; 020CB284 600081e2
	mov      r2, fp                   ; 020CB288 0b20a0e1
	add      r1, r8, #0x60            ; 020CB28C 601088e2
	bl       Strlen_0201C66C          ; 020CB290 f544fdeb
	cmp      r0, #0                   ; 020CB294 000050e3
	mlaeq    r0, sl, r4, sb           ; 020CB298 9a942000
	ldrsheq  r1, [r8, #0x7c]          ; 020CB29C fc17d801
	addeq    r0, r0, #0x100           ; 020CB2A0 010c8002
	strheq   r1, [r0, #8]             ; 020CB2A4 b810c001
	add      r0, sl, #1               ; 020CB2A8 01008ae2
	lsl      r0, r0, #0x10            ; 020CB2AC 0008a0e1
	cmp      r7, r0, asr #16          ; 020CB2B0 400857e1
	asr      sl, r0, #0x10            ; 020CB2B4 40a8a0e1
	bgt      .loc_020CB278            ; 020CB2B8 eeffffca
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB2BC f88fbde8
.loc_020CB2C0:
	mov      r0, sb                   ; 020CB2C0 0900a0e1
	mov      r1, r8                   ; 020CB2C4 0810a0e1
	bl       Sub_020CAD60             ; 020CB2C8 a4feffeb
	cmp      r8, #0                   ; 020CB2CC 000058e3
	mov      r2, #0                   ; 020CB2D0 0020a0e3
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB2D4 f88fbdd8
.loc_020CB2D8:
	smlabb   r1, r2, r4, sb           ; 020CB2D8 829401e1
	add      r0, r2, #1               ; 020CB2DC 010082e2
	lsl      r0, r0, #0x10            ; 020CB2E0 0008a0e1
	strh     r2, [r1, #0x84]          ; 020CB2E4 b428c1e1
	cmp      r8, r0, asr #16          ; 020CB2E8 400858e1
	asr      r2, r0, #0x10            ; 020CB2EC 4028a0e1
	bgt      .loc_020CB2D8            ; 020CB2F0 f8ffffca
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB2F4 f88fbde8
.loc_020CB2F8:
	mov      r0, sb                   ; 020CB2F8 0900a0e1
	mov      r1, r8                   ; 020CB2FC 0810a0e1
	bl       Sub_020CAD60             ; 020CB300 96feffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CB304 f88fbde8


Sub_020CB308::
; Uses multiply instructions
; Contains a loop
; arm at 0x020CB308, 0x26C bytes
; calls: Sub_020CAEE0
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020CB308 f0412de9
	mov      r5, r1                   ; 020CB30C 0150a0e1
	mov      r6, r0                   ; 020CB310 0060a0e1
	mov      r8, r2                   ; 020CB314 0280a0e1
	mov      r7, #0x8c                ; 020CB318 8c70a0e3
	cmp      r5, #1                   ; 020CB31C 010055e3
	pople    {r4, r5, r6, r7, r8, pc} ; 020CB320 f081bdd8
	mov      r2, #3                   ; 020CB324 0320a0e3
	bl       Sub_020CAEE0             ; 020CB328 ecfeffeb
	mov      r4, #0                   ; 020CB32C 0040a0e3
	mov      r0, r6                   ; 020CB330 0600a0e1
	mov      r1, r5                   ; 020CB334 0510a0e1
	mov      r2, r4                   ; 020CB338 0420a0e1
	bl       Sub_020CAEE0             ; 020CB33C e7feffeb
	mov      r0, r6                   ; 020CB340 0600a0e1
	mov      r1, r5                   ; 020CB344 0510a0e1
	mov      r2, #1                   ; 020CB348 0120a0e3
	bl       Sub_020CAEE0             ; 020CB34C e3feffeb
	mov      r0, r6                   ; 020CB350 0600a0e1
	mov      r1, r5                   ; 020CB354 0510a0e1
	mov      r2, #2                   ; 020CB358 0220a0e3
	bl       Sub_020CAEE0             ; 020CB35C dffeffeb
	mov      r0, r6                   ; 020CB360 0600a0e1
	mov      r1, r5                   ; 020CB364 0510a0e1
	mov      r2, #4                   ; 020CB368 0420a0e3
	bl       Sub_020CAEE0             ; 020CB36C dbfeffeb
	cmp      r8, #3                   ; 020CB370 030058e3
	addls    pc, pc, r8, lsl #2       ; 020CB374 08f18f90
	b        .loc_020CB518            ; 020CB378 660000ea
.loc_020CB37C:
	b        .loc_020CB38C            ; 020CB37C 020000ea
.loc_020CB380:
	b        .loc_020CB3F0            ; 020CB380 1a0000ea
.loc_020CB384:
	b        .loc_020CB454            ; 020CB384 320000ea
.loc_020CB388:
	b        .loc_020CB4B8            ; 020CB388 4a0000ea
.loc_020CB38C:
	cmp      r5, #0                   ; 020CB38C 000055e3
	ble      .loc_020CB518            ; 020CB390 600000da
.loc_020CB394:
	smlabb   r1, r4, r7, r6           ; 020CB394 846701e1
	ldrsh    r0, [r1, #0x80]          ; 020CB398 f008d1e1
	ldrsh    lr, [r1, #0x7e]          ; 020CB39C fee7d1e1
	ldrsh    r8, [r1, #0x7c]          ; 020CB3A0 fc87d1e1
	lsl      r0, r0, #0x18            ; 020CB3A4 000ca0e1
	orr      r2, r0, lr, lsl #16      ; 020CB3A8 0e2880e1
	ldrsh    r3, [r1, #0x84]          ; 020CB3AC f438d1e1
	orr      ip, r2, r8, lsl #8       ; 020CB3B0 08c482e1
	add      r2, r4, #1               ; 020CB3B4 012084e2
	lsl      r2, r2, #0x10            ; 020CB3B8 0228a0e1
	orr      r4, ip, r3               ; 020CB3BC 03408ce1
	asr      ip, r0, #0x1f            ; 020CB3C0 c0cfa0e1
	lsl      r0, lr, #0x10            ; 020CB3C4 0e08a0e1
	orr      ip, ip, r0, asr #31      ; 020CB3C8 c0cf8ce1
	lsl      r0, r8, #8               ; 020CB3CC 0804a0e1
	orr      r0, ip, r0, asr #31      ; 020CB3D0 c00f8ce1
	str      r4, [r1, #0x6c]          ; 020CB3D4 6c4081e5
	orr      r0, r0, r3, asr #31      ; 020CB3D8 c30f80e1
	str      r0, [r1, #0x70]          ; 020CB3DC 700081e5
	cmp      r5, r2, asr #16          ; 020CB3E0 420855e1
	asr      r4, r2, #0x10            ; 020CB3E4 4248a0e1
	bgt      .loc_020CB394            ; 020CB3E8 e9ffffca
	b        .loc_020CB518            ; 020CB3EC 490000ea
.loc_020CB3F0:
	cmp      r5, #0                   ; 020CB3F0 000055e3
	ble      .loc_020CB518            ; 020CB3F4 470000da
.loc_020CB3F8:
	smlabb   r1, r4, r7, r6           ; 020CB3F8 846701e1
	ldrsh    r0, [r1, #0x7e]          ; 020CB3FC fe07d1e1
	ldrsh    lr, [r1, #0x7c]          ; 020CB400 fce7d1e1
	ldrsh    r8, [r1, #0x82]          ; 020CB404 f288d1e1
	lsl      r0, r0, #0x18            ; 020CB408 000ca0e1
	orr      r2, r0, lr, lsl #16      ; 020CB40C 0e2880e1
	ldrsh    r3, [r1, #0x84]          ; 020CB410 f438d1e1
	orr      ip, r2, r8, lsl #8       ; 020CB414 08c482e1
	add      r2, r4, #1               ; 020CB418 012084e2
	lsl      r2, r2, #0x10            ; 020CB41C 0228a0e1
	orr      r4, ip, r3               ; 020CB420 03408ce1
	asr      ip, r0, #0x1f            ; 020CB424 c0cfa0e1
	lsl      r0, lr, #0x10            ; 020CB428 0e08a0e1
	orr      ip, ip, r0, asr #31      ; 020CB42C c0cf8ce1
	lsl      r0, r8, #8               ; 020CB430 0804a0e1
	orr      r0, ip, r0, asr #31      ; 020CB434 c00f8ce1
	str      r4, [r1, #0x6c]          ; 020CB438 6c4081e5
	orr      r0, r0, r3, asr #31      ; 020CB43C c30f80e1
	str      r0, [r1, #0x70]          ; 020CB440 700081e5
	cmp      r5, r2, asr #16          ; 020CB444 420855e1
	asr      r4, r2, #0x10            ; 020CB448 4248a0e1
	bgt      .loc_020CB3F8            ; 020CB44C e9ffffca
	b        .loc_020CB518            ; 020CB450 300000ea
.loc_020CB454:
	cmp      r5, #0                   ; 020CB454 000055e3
	ble      .loc_020CB518            ; 020CB458 2e0000da
.loc_020CB45C:
	smlabb   r1, r4, r7, r6           ; 020CB45C 846701e1
	ldrsh    r0, [r1, #0x82]          ; 020CB460 f208d1e1
	ldrsh    lr, [r1, #0x7e]          ; 020CB464 fee7d1e1
	ldrsh    r8, [r1, #0x7c]          ; 020CB468 fc87d1e1
	lsl      r0, r0, #0x18            ; 020CB46C 000ca0e1
	orr      r2, r0, lr, lsl #16      ; 020CB470 0e2880e1
	ldrsh    r3, [r1, #0x84]          ; 020CB474 f438d1e1
	orr      ip, r2, r8, lsl #8       ; 020CB478 08c482e1
	add      r2, r4, #1               ; 020CB47C 012084e2
	lsl      r2, r2, #0x10            ; 020CB480 0228a0e1
	orr      r4, ip, r3               ; 020CB484 03408ce1
	asr      ip, r0, #0x1f            ; 020CB488 c0cfa0e1
	lsl      r0, lr, #0x10            ; 020CB48C 0e08a0e1
	orr      ip, ip, r0, asr #31      ; 020CB490 c0cf8ce1
	lsl      r0, r8, #8               ; 020CB494 0804a0e1
	orr      r0, ip, r0, asr #31      ; 020CB498 c00f8ce1
	str      r4, [r1, #0x6c]          ; 020CB49C 6c4081e5
	orr      r0, r0, r3, asr #31      ; 020CB4A0 c30f80e1
	str      r0, [r1, #0x70]          ; 020CB4A4 700081e5
	cmp      r5, r2, asr #16          ; 020CB4A8 420855e1
	asr      r4, r2, #0x10            ; 020CB4AC 4248a0e1
	bgt      .loc_020CB45C            ; 020CB4B0 e9ffffca
	b        .loc_020CB518            ; 020CB4B4 170000ea
.loc_020CB4B8:
	cmp      r5, #0                   ; 020CB4B8 000055e3
	ble      .loc_020CB518            ; 020CB4BC 150000da
.loc_020CB4C0:
	smlabb   r1, r4, r7, r6           ; 020CB4C0 846701e1
	ldrsh    r0, [r1, #0x7c]          ; 020CB4C4 fc07d1e1
	ldrsh    r8, [r1, #0x7e]          ; 020CB4C8 fe87d1e1
	ldrsh    ip, [r1, #0x80]          ; 020CB4CC f0c8d1e1
	lsl      r0, r0, #0x18            ; 020CB4D0 000ca0e1
	orr      r2, r0, r8, lsl #16      ; 020CB4D4 082880e1
	ldrsh    r3, [r1, #0x84]          ; 020CB4D8 f438d1e1
	orr      lr, r2, ip, lsl #8       ; 020CB4DC 0ce482e1
	add      r2, r4, #1               ; 020CB4E0 012084e2
	lsl      r2, r2, #0x10            ; 020CB4E4 0228a0e1
	orr      r4, lr, r3               ; 020CB4E8 03408ee1
	asr      lr, r0, #0x1f            ; 020CB4EC c0efa0e1
	lsl      r0, r8, #0x10            ; 020CB4F0 0808a0e1
	orr      r8, lr, r0, asr #31      ; 020CB4F4 c08f8ee1
	lsl      r0, ip, #8               ; 020CB4F8 0c04a0e1
	orr      r0, r8, r0, asr #31      ; 020CB4FC c00f88e1
	str      r4, [r1, #0x6c]          ; 020CB500 6c4081e5
	orr      r0, r0, r3, asr #31      ; 020CB504 c30f80e1
	str      r0, [r1, #0x70]          ; 020CB508 700081e5
	cmp      r5, r2, asr #16          ; 020CB50C 420855e1
	asr      r4, r2, #0x10            ; 020CB510 4248a0e1
	bgt      .loc_020CB4C0            ; 020CB514 e9ffffca
.loc_020CB518:
	cmp      r5, #0                   ; 020CB518 000055e3
	mov      r3, #0                   ; 020CB51C 0030a0e3
	ble      .loc_020CB560            ; 020CB520 0e0000da
.loc_020CB524:
	smlabb   r1, r3, r7, r6           ; 020CB524 836701e1
	ldr      r0, [r1, #0x78]          ; 020CB528 780091e5
	ldr      r2, [r1, #0x74]          ; 020CB52C 742091e5
	cmp      r0, #0                   ; 020CB530 000050e3
	cmpeq    r2, #0                   ; 020CB534 00005203
	mvneq    r0, #0                   ; 020CB538 0000e003
	streq    r0, [r1, #0x6c]          ; 020CB53C 6c008105
	moveq    r0, #0                   ; 020CB540 0000a003
	streq    r0, [r1, #0x70]          ; 020CB544 70008105
	beq      .loc_020CB560            ; 020CB548 0400000a
	add      r0, r3, #1               ; 020CB54C 010083e2
	lsl      r0, r0, #0x10            ; 020CB550 0008a0e1
	cmp      r5, r0, asr #16          ; 020CB554 400855e1
	asr      r3, r0, #0x10            ; 020CB558 4038a0e1
	bgt      .loc_020CB524            ; 020CB55C f0ffffca
.loc_020CB560:
	mov      r0, r6                   ; 020CB560 0600a0e1
	mov      r1, r5                   ; 020CB564 0510a0e1
	mov      r2, #5                   ; 020CB568 0520a0e3
	bl       Sub_020CAEE0             ; 020CB56C 5bfeffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 020CB570 f081bde8


MsgCopyStringPack1::
; General logic (not yet identified)
; arm at 0x020CB574, 0x4C bytes
; calls: MsgAllocSlot, MsgLoadPack, MsgGetString, Strcpy, MsgFreeSlot
; called from 18 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020CB574 f8402de9
	mov      r5, r2                   ; 020CB578 0250a0e1
	mov      r7, r0                   ; 020CB57C 0070a0e1
	mov      r6, r1                   ; 020CB580 0160a0e1
	bl       MsgAllocSlot             ; 020CB584 0f69ffeb
	mov      r4, r0                   ; 020CB588 0040a0e1
	mov      r2, r5                   ; 020CB58C 0520a0e1
	mov      r1, #1                   ; 020CB590 0110a0e3
	mov      r3, #0                   ; 020CB594 0030a0e3
	bl       MsgLoadPack              ; 020CB598 2e68ffeb
	mov      r0, r4                   ; 020CB59C 0400a0e1
	mov      r1, r7                   ; 020CB5A0 0710a0e1
	bl       MsgGetString             ; 020CB5A4 b068ffeb
	mov      r1, r0                   ; 020CB5A8 0010a0e1
	mov      r0, r6                   ; 020CB5AC 0600a0e1
	bl       Strcpy                   ; 020CB5B0 a13dfdeb
	mov      r0, r4                   ; 020CB5B4 0400a0e1
	bl       MsgFreeSlot              ; 020CB5B8 9668ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CB5BC f880bde8


Sub_020CB5C0::
; General logic (not yet identified)
; arm at 0x020CB5C0, 0x34 bytes
; calls: MsgAllocSlot, MsgSetupPack3Slot6, Format_021064D8, Strcpy, Thunk_02106530
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CB5C0 38402de9
	mov      r5, r0                   ; 020CB5C4 0050a0e1
	mov      r4, r1                   ; 020CB5C8 0140a0e1
	bl       MsgAllocSlot             ; 020CB5CC fd68ffeb
	mov      r0, r5                   ; 020CB5D0 0500a0e1
	bl       MsgSetupPack3Slot6       ; 020CB5D4 adeb00eb
	mov      r0, r5                   ; 020CB5D8 0500a0e1
	bl       Format_021064D8          ; 020CB5DC bdeb00eb
	mov      r1, r0                   ; 020CB5E0 0010a0e1
	mov      r0, r4                   ; 020CB5E4 0400a0e1
	bl       Strcpy                   ; 020CB5E8 933dfdeb
	bl       Thunk_02106530           ; 020CB5EC cfeb00eb
	pop      {r3, r4, r5, pc}         ; 020CB5F0 3880bde8


Sub_020CB5F4::
; General logic (not yet identified)
; arm at 0x020CB5F4, 0x98 bytes
; calls: PartyContains, Sub_020AE4C4, Sub_020AE508
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020CB5F4 70402de9
	mov      r6, r0                   ; 020CB5F8 0060a0e1
	mov      r5, r1                   ; 020CB5FC 0150a0e1
	mov      r4, #6                   ; 020CB600 0640a0e3
	bl       PartyContains            ; 020CB604 988bffeb
	cmp      r0, #1                   ; 020CB608 010050e3
	mov      r0, r6                   ; 020CB60C 0600a0e1
	mov      r1, r5                   ; 020CB610 0510a0e1
	mov      r2, #0                   ; 020CB614 0020a0e3
	moveq    r4, #0                   ; 020CB618 0040a003
	bl       Sub_020AE4C4             ; 020CB61C a88bffeb
	cmp      r0, #1                   ; 020CB620 010050e3
	mov      r0, r6                   ; 020CB624 0600a0e1
	mov      r1, r5                   ; 020CB628 0510a0e1
	mov      r2, #1                   ; 020CB62C 0120a0e3
	moveq    r4, #1                   ; 020CB630 0140a003
	bl       Sub_020AE4C4             ; 020CB634 a28bffeb
	cmp      r0, #1                   ; 020CB638 010050e3
	mov      r0, r6                   ; 020CB63C 0600a0e1
	mov      r1, r5                   ; 020CB640 0510a0e1
	mov      r2, #2                   ; 020CB644 0220a0e3
	moveq    r4, #2                   ; 020CB648 0240a003
	bl       Sub_020AE4C4             ; 020CB64C 9c8bffeb
	cmp      r0, #1                   ; 020CB650 010050e3
	mov      r0, r6                   ; 020CB654 0600a0e1
	mov      r1, r5                   ; 020CB658 0510a0e1
	mov      r2, #3                   ; 020CB65C 0320a0e3
	moveq    r4, #3                   ; 020CB660 0340a003
	bl       Sub_020AE4C4             ; 020CB664 968bffeb
	cmp      r0, #1                   ; 020CB668 010050e3
	mov      r0, r6                   ; 020CB66C 0600a0e1
	mov      r1, r5                   ; 020CB670 0510a0e1
	moveq    r4, #4                   ; 020CB674 0440a003
	bl       Sub_020AE508             ; 020CB678 a28bffeb
	cmp      r0, #1                   ; 020CB67C 010050e3
	moveq    r4, #5                   ; 020CB680 0540a003
	mov      r0, r4                   ; 020CB684 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020CB688 7080bde8


Sub_020CB68C::
; General logic (not yet identified)
; arm at 0x020CB68C, 0xE8 bytes
; calls: MsgCopyStringPack1, FarmGetName, Sprintf
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 020CB68C 10402de9
	mov      r4, r1                   ; 020CB690 0140a0e1
	cmp      r0, #8                   ; 020CB694 080050e3
	addls    pc, pc, r0, lsl #2       ; 020CB698 00f18f90
	pop      {r4, pc}                 ; 020CB69C 1080bde8
.loc_020CB6A0:
	b        .loc_020CB6C4            ; 020CB6A0 070000ea
.loc_020CB6A4:
	b        .loc_020CB6D4            ; 020CB6A4 0a0000ea
.loc_020CB6A8:
	b        .loc_020CB6EC            ; 020CB6A8 0f0000ea
.loc_020CB6AC:
	b        .loc_020CB704            ; 020CB6AC 140000ea
.loc_020CB6B0:
	b        .loc_020CB71C            ; 020CB6B0 190000ea
.loc_020CB6B4:
	b        .loc_020CB734            ; 020CB6B4 1e0000ea
.loc_020CB6B8:
	b        .loc_020CB744            ; 020CB6B8 210000ea
.loc_020CB6BC:
	b        .loc_020CB754            ; 020CB6BC 240000ea
.loc_020CB6C0:
	b        .loc_020CB764            ; 020CB6C0 270000ea
.loc_020CB6C4:
	mov      r0, #3                   ; 020CB6C4 0300a0e3
	mov      r2, #6                   ; 020CB6C8 0620a0e3
	bl       MsgCopyStringPack1       ; 020CB6CC a8ffffeb
	pop      {r4, pc}                 ; 020CB6D0 1080bde8
.loc_020CB6D4:
	mov      r0, #0                   ; 020CB6D4 0000a0e3
	bl       FarmGetName              ; 020CB6D8 6d8cffeb
	mov      r1, r0                   ; 020CB6DC 0010a0e1
	mov      r0, r4                   ; 020CB6E0 0400a0e1
	bl       Sprintf                  ; 020CB6E4 304cfdeb
	pop      {r4, pc}                 ; 020CB6E8 1080bde8
.loc_020CB6EC:
	mov      r0, #1                   ; 020CB6EC 0100a0e3
	bl       FarmGetName              ; 020CB6F0 678cffeb
	mov      r1, r0                   ; 020CB6F4 0010a0e1
	mov      r0, r4                   ; 020CB6F8 0400a0e1
	bl       Sprintf                  ; 020CB6FC 2a4cfdeb
	pop      {r4, pc}                 ; 020CB700 1080bde8
.loc_020CB704:
	mov      r0, #2                   ; 020CB704 0200a0e3
	bl       FarmGetName              ; 020CB708 618cffeb
	mov      r1, r0                   ; 020CB70C 0010a0e1
	mov      r0, r4                   ; 020CB710 0400a0e1
	bl       Sprintf                  ; 020CB714 244cfdeb
	pop      {r4, pc}                 ; 020CB718 1080bde8
.loc_020CB71C:
	mov      r0, #3                   ; 020CB71C 0300a0e3
	bl       FarmGetName              ; 020CB720 5b8cffeb
	mov      r1, r0                   ; 020CB724 0010a0e1
	mov      r0, r4                   ; 020CB728 0400a0e1
	bl       Sprintf                  ; 020CB72C 1e4cfdeb
	pop      {r4, pc}                 ; 020CB730 1080bde8
.loc_020CB734:
	mov      r0, #5                   ; 020CB734 0500a0e3
	mov      r2, #6                   ; 020CB738 0620a0e3
	bl       MsgCopyStringPack1       ; 020CB73C 8cffffeb
	pop      {r4, pc}                 ; 020CB740 1080bde8
.loc_020CB744:
	mov      r0, #4                   ; 020CB744 0400a0e3
	mov      r2, #6                   ; 020CB748 0620a0e3
	bl       MsgCopyStringPack1       ; 020CB74C 88ffffeb
	pop      {r4, pc}                 ; 020CB750 1080bde8
.loc_020CB754:
	mov      r0, #6                   ; 020CB754 0600a0e3
	mov      r2, r0                   ; 020CB758 0020a0e1
	bl       MsgCopyStringPack1       ; 020CB75C 84ffffeb
	pop      {r4, pc}                 ; 020CB760 1080bde8
.loc_020CB764:
	mov      r0, #0x32                ; 020CB764 3200a0e3
	mov      r2, #6                   ; 020CB768 0620a0e3
	bl       MsgCopyStringPack1       ; 020CB76C 80ffffeb
	pop      {r4, pc}                 ; 020CB770 1080bde8


Sub_020CB774::
; Contains a loop
; arm at 0x020CB774, 0xB8 bytes
; calls: SaveDigimonFindSlot, SaveDigimonGet, SpeciesGetInfo, Sub_020CB5F4, PartyNext
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020CB774 f8402de9
	mov      r6, r0                   ; 020CB778 0060a0e1
	mov      r4, r1                   ; 020CB77C 0140a0e1
	bl       SaveDigimonFindSlot      ; 020CB780 9e89ffeb
	bl       SaveDigimonGet           ; 020CB784 b689ffeb
	mov      r5, r0                   ; 020CB788 0050a0e1
	ldrsh    r0, [r5, #0xc]           ; 020CB78C fc00d5e1
	bl       SpeciesGetInfo           ; 020CB790 1084ffeb
	ldr      r0, [r5, #0x24]          ; 020CB794 240095e5
	tst      r0, #4                   ; 020CB798 040010e3
	movne    r0, #1                   ; 020CB79C 0100a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020CB7A0 f880bd18
	mov      r0, r6                   ; 020CB7A4 0600a0e1
	mov      r1, r4                   ; 020CB7A8 0410a0e1
	bl       Sub_020CB5F4             ; 020CB7AC 90ffffeb
	movs     r7, r0                   ; 020CB7B0 0070b0e1
	bne      .loc_020CB7F8            ; 020CB7B4 0f00001a
	mov      r6, #0                   ; 020CB7B8 0060a0e3
	sub      r0, r6, #1               ; 020CB7BC 010046e2
	bl       PartyNext                ; 020CB7C0 f18affeb
	sub      r1, r6, #1               ; 020CB7C4 011046e2
	cmp      r0, r1                   ; 020CB7C8 010050e1
	beq      .loc_020CB7EC            ; 020CB7CC 0600000a
	mvn      r4, #0                   ; 020CB7D0 0040e0e3
.loc_020CB7D4:
	add      r1, r6, #1               ; 020CB7D4 011086e2
	lsl      r1, r1, #0x10            ; 020CB7D8 0118a0e1
	asr      r6, r1, #0x10            ; 020CB7DC 4168a0e1
	bl       PartyNext                ; 020CB7E0 e98affeb
	cmp      r0, r4                   ; 020CB7E4 040050e1
	bne      .loc_020CB7D4            ; 020CB7E8 f9ffff1a
.loc_020CB7EC:
	cmp      r6, #1                   ; 020CB7EC 010056e3
	moveq    r0, #2                   ; 020CB7F0 0200a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CB7F4 f880bd08
.loc_020CB7F8:
	cmp      r7, #1                   ; 020CB7F8 010057e3
	blt      .loc_020CB824            ; 020CB7FC 080000ba
	cmp      r7, #4                   ; 020CB800 040057e3
	bgt      .loc_020CB824            ; 020CB804 060000ca
	ldr      r0, [r5, #0x24]          ; 020CB808 240095e5
	tst      r0, #2                   ; 020CB80C 020010e3
	movne    r0, #3                   ; 020CB810 0300a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020CB814 f880bd18
	tst      r0, #0x10                ; 020CB818 100010e3
	movne    r0, #4                   ; 020CB81C 0400a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020CB820 f880bd18
.loc_020CB824:
	mov      r0, #0                   ; 020CB824 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020CB828 f880bde8


Sub_020CB82C::
; General logic (not yet identified)
; arm at 0x020CB82C, 0x240 bytes
; calls: SaveDigimonFindSlot, SaveDigimonGet, Sub_020CB5F4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020CB82C f0472de9
	mov      sl, r2                   ; 020CB830 02a0a0e1
	mov      sb, r3                   ; 020CB834 0390a0e1
	mov      r8, r0                   ; 020CB838 0080a0e1
	mov      r7, r1                   ; 020CB83C 0170a0e1
	ldr      r6, [sp, #0x20]          ; 020CB840 20609de5
	bl       SaveDigimonFindSlot      ; 020CB844 6d89ffeb
	bl       SaveDigimonGet           ; 020CB848 8589ffeb
	cmp      sb, #0                   ; 020CB84C 000059e3
	mov      r4, r0                   ; 020CB850 0040a0e1
	cmpeq    sl, #0                   ; 020CB854 00005a03
	mov      r5, #0                   ; 020CB858 0050a0e3
	beq      .loc_020CB874            ; 020CB85C 0400000a
	mov      r0, sl                   ; 020CB860 0a00a0e1
	mov      r1, sb                   ; 020CB864 0910a0e1
	bl       SaveDigimonFindSlot      ; 020CB868 6489ffeb
	bl       SaveDigimonGet           ; 020CB86C 7c89ffeb
	mov      r5, r0                   ; 020CB870 0050a0e1
.loc_020CB874:
	cmp      r5, #0                   ; 020CB874 000055e3
	beq      .loc_020CB88C            ; 020CB878 0300000a
	ldr      r0, [r5, #0x24]          ; 020CB87C 240095e5
	tst      r0, #0x10                ; 020CB880 100010e3
	movne    r0, #0xb                 ; 020CB884 0b00a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB888 f087bd18
.loc_020CB88C:
	ldrsh    r0, [r4, #0xc]           ; 020CB88C fc00d4e1
	cmp      r0, #0x36                ; 020CB890 360050e3
	bge      .loc_020CB908            ; 020CB894 1b0000aa
	cmp      r5, #0                   ; 020CB898 000055e3
	beq      .loc_020CB8BC            ; 020CB89C 0600000a
	ldr      r0, [r5, #0x24]          ; 020CB8A0 240095e5
	tst      r0, #4                   ; 020CB8A4 040010e3
	movne    r0, #5                   ; 020CB8A8 0500a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB8AC f087bd18
	tst      r0, #2                   ; 020CB8B0 020010e3
	movne    r0, #0xa                 ; 020CB8B4 0a00a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB8B8 f087bd18
.loc_020CB8BC:
	cmp      r6, #0                   ; 020CB8BC 000056e3
	moveq    r0, #1                   ; 020CB8C0 0100a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB8C4 f087bd08
	cmp      r6, #5                   ; 020CB8C8 050056e3
	moveq    r0, #2                   ; 020CB8CC 0200a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB8D0 f087bd08
	mov      r0, r8                   ; 020CB8D4 0800a0e1
	mov      r1, r7                   ; 020CB8D8 0710a0e1
	bl       Sub_020CB5F4             ; 020CB8DC 44ffffeb
	cmp      r0, #6                   ; 020CB8E0 060050e3
	bne      .loc_020CB8F8            ; 020CB8E4 0300001a
	cmp      r6, #6                   ; 020CB8E8 060056e3
	bne      .loc_020CBA64            ; 020CB8EC 5c00001a
	mov      r0, #3                   ; 020CB8F0 0300a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB8F4 f087bde8
.loc_020CB8F8:
	cmp      r6, r0                   ; 020CB8F8 000056e1
	bne      .loc_020CBA64            ; 020CB8FC 5800001a
	mov      r0, #4                   ; 020CB900 0400a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB904 f087bde8
.loc_020CB908:
	cmp      r5, #0                   ; 020CB908 000055e3
	beq      .loc_020CB920            ; 020CB90C 0300000a
	ldr      r0, [r5, #0x24]          ; 020CB910 240095e5
	tst      r0, #4                   ; 020CB914 040010e3
	movne    r0, #5                   ; 020CB918 0500a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB91C f087bd18
.loc_020CB920:
	mov      r0, r8                   ; 020CB920 0800a0e1
	mov      r1, r7                   ; 020CB924 0710a0e1
	bl       Sub_020CB5F4             ; 020CB928 31ffffeb
	cmp      r0, #0                   ; 020CB92C 000050e3
	bne      .loc_020CB978            ; 020CB930 1000001a
	cmp      r6, r0                   ; 020CB934 000056e1
	moveq    r0, #6                   ; 020CB938 0600a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB93C f087bd08
	cmp      r5, #0                   ; 020CB940 000055e3
	beq      .loc_020CBA64            ; 020CB944 4600000a
	ldr      r0, [r5, #0x24]          ; 020CB948 240095e5
	tst      r0, #8                   ; 020CB94C 080010e3
	movne    r0, #0xd                 ; 020CB950 0d00a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB954 f087bd18
	tst      r0, #2                   ; 020CB958 020010e3
	movne    r0, #0xa                 ; 020CB95C 0a00a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB960 f087bd18
	ldrsh    r0, [r5, #0xc]           ; 020CB964 fc00d5e1
	cmp      r0, #0x36                ; 020CB968 360050e3
	bge      .loc_020CBA64            ; 020CB96C 3c0000aa
	mov      r0, #7                   ; 020CB970 0700a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB974 f087bde8
.loc_020CB978:
	cmp      r0, #1                   ; 020CB978 010050e3
	blt      .loc_020CB9C8            ; 020CB97C 110000ba
	cmp      r0, #4                   ; 020CB980 040050e3
	bgt      .loc_020CB9C8            ; 020CB984 0f0000ca
	cmp      r6, r0                   ; 020CB988 000056e1
	moveq    r0, #8                   ; 020CB98C 0800a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB990 f087bd08
	ldr      r0, [r4, #0x24]          ; 020CB994 240094e5
	tst      r0, #8                   ; 020CB998 080010e3
	beq      .loc_020CB9AC            ; 020CB99C 0200000a
	cmp      r6, #0                   ; 020CB9A0 000056e3
	moveq    r0, #9                   ; 020CB9A4 0900a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB9A8 f087bd08
.loc_020CB9AC:
	cmp      r5, #0                   ; 020CB9AC 000055e3
	beq      .loc_020CBA64            ; 020CB9B0 2b00000a
	ldr      r0, [r5, #0x24]          ; 020CB9B4 240095e5
	tst      r0, #2                   ; 020CB9B8 020010e3
	beq      .loc_020CBA64            ; 020CB9BC 2800000a
	mov      r0, #0xa                 ; 020CB9C0 0a00a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB9C4 f087bde8
.loc_020CB9C8:
	cmp      r0, #5                   ; 020CB9C8 050050e3
	bne      .loc_020CBA20            ; 020CB9CC 1300001a
	cmp      r6, #5                   ; 020CB9D0 050056e3
	moveq    r0, #0xc                 ; 020CB9D4 0c00a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB9D8 f087bd08
	ldr      r0, [r4, #0x24]          ; 020CB9DC 240094e5
	tst      r0, #8                   ; 020CB9E0 080010e3
	beq      .loc_020CB9F4            ; 020CB9E4 0200000a
	cmp      r6, #0                   ; 020CB9E8 000056e3
	moveq    r0, #0xd                 ; 020CB9EC 0d00a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CB9F0 f087bd08
.loc_020CB9F4:
	cmp      r5, #0                   ; 020CB9F4 000055e3
	beq      .loc_020CBA64            ; 020CB9F8 1900000a
	ldr      r0, [r5, #0x24]          ; 020CB9FC 240095e5
	tst      r0, #2                   ; 020CBA00 020010e3
	movne    r0, #0xa                 ; 020CBA04 0a00a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CBA08 f087bd18
	ldrsh    r0, [r5, #0xc]           ; 020CBA0C fc00d5e1
	cmp      r0, #0x36                ; 020CBA10 360050e3
	bge      .loc_020CBA64            ; 020CBA14 120000aa
	mov      r0, #0xe                 ; 020CBA18 0e00a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CBA1C f087bde8
.loc_020CBA20:
	cmp      r0, #6                   ; 020CBA20 060050e3
	bne      .loc_020CBA64            ; 020CBA24 0e00001a
	cmp      r6, #6                   ; 020CBA28 060056e3
	moveq    r0, #0xf                 ; 020CBA2C 0f00a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CBA30 f087bd08
	ldr      r0, [r4, #0x24]          ; 020CBA34 240094e5
	tst      r0, #8                   ; 020CBA38 080010e3
	beq      .loc_020CBA4C            ; 020CBA3C 0200000a
	cmp      r6, #0                   ; 020CBA40 000056e3
	moveq    r0, #0xd                 ; 020CBA44 0d00a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CBA48 f087bd08
.loc_020CBA4C:
	cmp      r5, #0                   ; 020CBA4C 000055e3
	beq      .loc_020CBA64            ; 020CBA50 0300000a
	ldr      r0, [r5, #0x24]          ; 020CBA54 240095e5
	tst      r0, #2                   ; 020CBA58 020010e3
	movne    r0, #0xa                 ; 020CBA5C 0a00a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CBA60 f087bd18
.loc_020CBA64:
	mov      r0, #0                   ; 020CBA64 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020CBA68 f087bde8


Sub_020CBA6C::
; General logic (not yet identified)
; arm at 0x020CBA6C, 0x60 bytes
; calls: SaveDigimonFindSlot, SaveDigimonGet, Sub_020CB5F4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020CBA6C 70402de9
	mov      r6, r0                   ; 020CBA70 0060a0e1
	mov      r5, r1                   ; 020CBA74 0150a0e1
	bl       SaveDigimonFindSlot      ; 020CBA78 e088ffeb
	bl       SaveDigimonGet           ; 020CBA7C f888ffeb
	mov      r4, r0                   ; 020CBA80 0040a0e1
	mov      r0, r6                   ; 020CBA84 0600a0e1
	mov      r1, r5                   ; 020CBA88 0510a0e1
	bl       Sub_020CB5F4             ; 020CBA8C d8feffeb
	ldrsh    r1, [r4, #0xc]           ; 020CBA90 fc10d4e1
	cmp      r1, #0x36                ; 020CBA94 360051e3
	movlt    r0, #1                   ; 020CBA98 0100a0b3
	poplt    {r4, r5, r6, pc}         ; 020CBA9C 7080bdb8
	ldr      r1, [r4, #0x24]          ; 020CBAA0 241094e5
	tst      r1, #2                   ; 020CBAA4 020011e3
	movne    r0, #2                   ; 020CBAA8 0200a013
	popne    {r4, r5, r6, pc}         ; 020CBAAC 7080bd18
	tst      r1, #0x10                ; 020CBAB0 100011e3
	movne    r0, #3                   ; 020CBAB4 0300a013
	popne    {r4, r5, r6, pc}         ; 020CBAB8 7080bd18
	cmp      r0, #0                   ; 020CBABC 000050e3
	moveq    r0, #4                   ; 020CBAC0 0400a003
	movne    r0, #0                   ; 020CBAC4 0000a013
	pop      {r4, r5, r6, pc}         ; 020CBAC8 7080bde8


Sub_020CBACC::
; General logic (not yet identified)
; arm at 0x020CBACC, 0x54 bytes
; calls: Sub_020AE418, Sub_020AE918, Sub_020AEC58
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020CBACC 08402de9
	mov      ip, r0                   ; 020CBAD0 00c0a0e1
	mov      r3, r1                   ; 020CBAD4 0130a0e1
	cmp      r2, #5                   ; 020CBAD8 050052e3
	addls    pc, pc, r2, lsl #2       ; 020CBADC 02f18f90
	pop      {r3, pc}                 ; 020CBAE0 0880bde8
.loc_020CBAE4:
	b        .loc_020CBAFC            ; 020CBAE4 040000ea
.loc_020CBAE8:
	b        .loc_020CBB04            ; 020CBAE8 050000ea
.loc_020CBAEC:
	b        .loc_020CBB04            ; 020CBAEC 040000ea
.loc_020CBAF0:
	b        .loc_020CBB04            ; 020CBAF0 030000ea
.loc_020CBAF4:
	b        .loc_020CBB04            ; 020CBAF4 020000ea
.loc_020CBAF8:
	b        .loc_020CBB18            ; 020CBAF8 060000ea
.loc_020CBAFC:
	bl       Sub_020AE418             ; 020CBAFC 458affeb
	pop      {r3, pc}                 ; 020CBB00 0880bde8
.loc_020CBB04:
	sub      r0, r2, #1               ; 020CBB04 010042e2
	mov      r1, ip                   ; 020CBB08 0c10a0e1
	mov      r2, r3                   ; 020CBB0C 0320a0e1
	bl       Sub_020AE918             ; 020CBB10 808bffeb
	pop      {r3, pc}                 ; 020CBB14 0880bde8
.loc_020CBB18:
	bl       Sub_020AEC58             ; 020CBB18 4e8cffeb
	pop      {r3, pc}                 ; 020CBB1C 0880bde8


Sub_020CBB20::
; General logic (not yet identified)
; arm at 0x020CBB20, 0x54 bytes
; calls: Sub_020AE3F4, FarmAddDigimon, Sub_020AEC30
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020CBB20 08402de9
	mov      ip, r0                   ; 020CBB24 00c0a0e1
	mov      r3, r1                   ; 020CBB28 0130a0e1
	cmp      r2, #5                   ; 020CBB2C 050052e3
	addls    pc, pc, r2, lsl #2       ; 020CBB30 02f18f90
	pop      {r3, pc}                 ; 020CBB34 0880bde8
.loc_020CBB38:
	b        .loc_020CBB50            ; 020CBB38 040000ea
.loc_020CBB3C:
	b        .loc_020CBB58            ; 020CBB3C 050000ea
.loc_020CBB40:
	b        .loc_020CBB58            ; 020CBB40 040000ea
.loc_020CBB44:
	b        .loc_020CBB58            ; 020CBB44 030000ea
.loc_020CBB48:
	b        .loc_020CBB58            ; 020CBB48 020000ea
.loc_020CBB4C:
	b        .loc_020CBB6C            ; 020CBB4C 060000ea
.loc_020CBB50:
	bl       Sub_020AE3F4             ; 020CBB50 278affeb
	pop      {r3, pc}                 ; 020CBB54 0880bde8
.loc_020CBB58:
	sub      r0, r2, #1               ; 020CBB58 010042e2
	mov      r1, ip                   ; 020CBB5C 0c10a0e1
	mov      r2, r3                   ; 020CBB60 0320a0e1
	bl       FarmAddDigimon           ; 020CBB64 5c8bffeb
	pop      {r3, pc}                 ; 020CBB68 0880bde8
.loc_020CBB6C:
	bl       Sub_020AEC30             ; 020CBB6C 2f8cffeb
	pop      {r3, pc}                 ; 020CBB70 0880bde8


Sub_020CBB74::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CBB74, 0x44 bytes
; called from 0 known site(s)
	.arm
	cmp      r1, #0                   ; 020CBB74 000051e3
	moveq    r0, #0                   ; 020CBB78 0000a003
	bxeq     lr                       ; 020CBB7C 1eff2f01
	cmp      r2, #0                   ; 020CBB80 000052e3
	sub      r2, r1, #1               ; 020CBB84 012041e2
	mov      r1, #0xa                 ; 020CBB88 0a10a0e3
	beq      .loc_020CBBA0            ; 020CBB8C 0300000a
	smlabb   r1, r0, r1, r2           ; 020CBB90 802101e1
	ldr      r0, [pc, #0x14]          ; 020CBB94 14009fe5
	ldr      r0, [r0, r1, lsl #2]     ; 020CBB98 010190e7
	bx       lr                       ; 020CBB9C 1eff2fe1
.loc_020CBBA0:
	smlabb   r1, r0, r1, r2           ; 020CBBA0 802101e1
	ldr      r0, [pc, #8]             ; 020CBBA4 08009fe5
	ldr      r0, [r0, r1, lsl #2]     ; 020CBBA8 010190e7
	bx       lr                       ; 020CBBAC 1eff2fe1
	.word    0x0226163C          ; 020CBBB0
	.word    0x022614D4          ; 020CBBB4


Sub_020CBBB8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CBBB8, 0x2C bytes
; called from 3 known site(s)
	.arm
	cmp      r1, #9                   ; 020CBBB8 090051e3
	movgt    r1, #9                   ; 020CBBBC 0910a0c3
	add      r3, r1, r1, lsl #3       ; 020CBBC0 813181e0
	mov      r1, #0x5a                ; 020CBBC4 5a10a0e3
	smlabb   r0, r0, r1, r3           ; 020CBBC8 803100e1
	add      r1, r2, r0               ; 020CBBCC 001082e0
	ldr      r0, [pc, #8]             ; 020CBBD0 08009fe5
	lsl      r1, r1, #1               ; 020CBBD4 8110a0e1
	ldrsh    r0, [r0, r1]             ; 020CBBD8 f10090e1
	bx       lr                       ; 020CBBDC 1eff2fe1
	.word    0x02261DF8          ; 020CBBE0


Sub_020CBBE4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CBBE4, 0x2C bytes
; called from 3 known site(s)
	.arm
	cmp      r1, #9                   ; 020CBBE4 090051e3
	movgt    r1, #9                   ; 020CBBE8 0910a0c3
	add      r3, r1, r1, lsl #3       ; 020CBBEC 813181e0
	mov      r1, #0x5a                ; 020CBBF0 5a10a0e3
	smlabb   r0, r0, r1, r3           ; 020CBBF4 803100e1
	add      r1, r2, r0               ; 020CBBF8 001082e0
	ldr      r0, [pc, #8]             ; 020CBBFC 08009fe5
	lsl      r1, r1, #1               ; 020CBC00 8110a0e1
	ldrsh    r0, [r0, r1]             ; 020CBC04 f10090e1
	bx       lr                       ; 020CBC08 1eff2fe1
	.word    0x022617A4          ; 020CBC0C


Sub_020CBC10::
; Leaf function (calls nothing)
; arm at 0x020CBC10, 0x18 bytes
; called from 2 known site(s)
	.arm
	add      r2, r0, r0, lsl #1       ; 020CBC10 802080e0
	ldr      r0, [pc, #8]             ; 020CBC14 08009fe5
	add      r1, r1, r2               ; 020CBC18 021081e0
	ldrb     r0, [r0, r1]             ; 020CBC1C 0100d0e7
	bx       lr                       ; 020CBC20 1eff2fe1
	.word    0x022614B8          ; 020CBC24


Thunk_020CBC28::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CBC28, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 020CBC28 04109fe5
	ldrb     r0, [r1, r0]             ; 020CBC2C 0000d1e7
	bx       lr                       ; 020CBC30 1eff2fe1
	.word    0x022614AC          ; 020CBC34


Sub_020CBC38::
; General logic (not yet identified)
; arm at 0x020CBC38, 0x50 bytes
; calls: Sub_020AE8B8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CBC38 38402de9
	mov      r5, r1                   ; 020CBC3C 0150a0e1
	mov      r4, r2                   ; 020CBC40 0240a0e1
	bl       Sub_020AE8B8             ; 020CBC44 1b8bffeb
	cmp      r5, #0                   ; 020CBC48 000055e3
	bne      .loc_020CBC6C            ; 020CBC4C 0600001a
	add      r1, r0, #0xa2            ; 020CBC50 a21080e2
	ldrb     r0, [r1, r4]             ; 020CBC54 0400d1e7
	cmp      r0, #0xa                 ; 020CBC58 0a0050e3
	movhi    r0, #0                   ; 020CBC5C 0000a083
	strbhi   r0, [r1, r4]             ; 020CBC60 0400c187
	ldrsb    r0, [r1, r4]             ; 020CBC64 d40091e1
	pop      {r3, r4, r5, pc}         ; 020CBC68 3880bde8
.loc_020CBC6C:
	add      r1, r0, #0xab            ; 020CBC6C ab1080e2
	ldrb     r0, [r1, r4]             ; 020CBC70 0400d1e7
	cmp      r0, #0xa                 ; 020CBC74 0a0050e3
	movhi    r0, #0                   ; 020CBC78 0000a083
	strbhi   r0, [r1, r4]             ; 020CBC7C 0400c187
	ldrsb    r0, [r1, r4]             ; 020CBC80 d40091e1
	pop      {r3, r4, r5, pc}         ; 020CBC84 3880bde8


Sub_020CBC88::
; General logic (not yet identified)
; arm at 0x020CBC88, 0x28 bytes
; calls: Sub_020AE8B8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020CBC88 70402de9
	mov      r5, r2                   ; 020CBC8C 0250a0e1
	mov      r6, r1                   ; 020CBC90 0160a0e1
	mov      r4, r3                   ; 020CBC94 0340a0e1
	bl       Sub_020AE8B8             ; 020CBC98 068bffeb
	add      r0, r0, r5               ; 020CBC9C 050080e0
	cmp      r6, #0                   ; 020CBCA0 000056e3
	strbeq   r4, [r0, #0xa2]          ; 020CBCA4 a240c005
	strbne   r4, [r0, #0xab]          ; 020CBCA8 ab40c015
	pop      {r4, r5, r6, pc}         ; 020CBCAC 7080bde8


Sub_020CBCB0::
; General logic (not yet identified)
; arm at 0x020CBCB0, 0xC4 bytes
; calls: DigimonUidValid, MiCpuFill8, MiCpuCopy8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020CBCB0 70402de9
	mov      r5, r1                   ; 020CBCB4 0150a0e1
	mov      r6, r0                   ; 020CBCB8 0060a0e1
	mov      r0, r5                   ; 020CBCBC 0500a0e1
	mov      r4, r2                   ; 020CBCC0 0240a0e1
	bl       DigimonUidValid          ; 020CBCC4 6f88ffeb
	cmp      r0, #0                   ; 020CBCC8 000050e3
	bne      .loc_020CBCEC            ; 020CBCCC 0600001a
	mvn      r3, #0                   ; 020CBCD0 0030e0e3
	mov      r0, r6                   ; 020CBCD4 0600a0e1
	mov      r1, #0                   ; 020CBCD8 0010a0e3
	mov      r2, #0x34                ; 020CBCDC 3420a0e3
	strh     r3, [r6]                 ; 020CBCE0 b030c6e1
	bl       MiCpuFill8               ; 020CBCE4 a7f0fceb
	pop      {r4, r5, r6, pc}         ; 020CBCE8 7080bde8
.loc_020CBCEC:
	ldrsh    r3, [r5, #0xc]           ; 020CBCEC fc30d5e1
	add      r0, r5, #0xe             ; 020CBCF0 0e0085e2
	add      r1, r6, #2               ; 020CBCF4 021086e2
	mov      r2, #0x12                ; 020CBCF8 1220a0e3
	strh     r3, [r6]                 ; 020CBCFC b030c6e1
	bl       MiCpuCopy8               ; 020CBD00 fef0fceb
	mov      r0, #0x64                ; 020CBD04 6400a0e3
	strh     r0, [r6, #0x16]          ; 020CBD08 b601c6e1
	ldrsh    r0, [r5, #0x30]          ; 020CBD0C f003d5e1
	strh     r0, [r6, #0x18]          ; 020CBD10 b801c6e1
	ldrsh    r0, [r5, #0x32]          ; 020CBD14 f203d5e1
	strh     r0, [r6, #0x1a]          ; 020CBD18 ba01c6e1
	ldrsh    r0, [r5, #0x34]          ; 020CBD1C f403d5e1
	strh     r0, [r6, #0x1c]          ; 020CBD20 bc01c6e1
	ldrsh    r0, [r5, #0x2a]          ; 020CBD24 fa02d5e1
	str      r0, [r6, #0x20]          ; 020CBD28 200086e5
	ldrsh    r0, [r5, #0x2e]          ; 020CBD2C fe02d5e1
	strh     r0, [r6, #0x24]          ; 020CBD30 b402c6e1
	ldrsh    r0, [r5, #0x46]          ; 020CBD34 f604d5e1
	strh     r0, [r6, #0x26]          ; 020CBD38 b602c6e1
	ldrsh    r0, [r5, #0x48]          ; 020CBD3C f804d5e1
	strh     r0, [r6, #0x28]          ; 020CBD40 b802c6e1
	ldrsh    r0, [r5, #0x4a]          ; 020CBD44 fa04d5e1
	strh     r0, [r6, #0x2a]          ; 020CBD48 ba02c6e1
	ldrsh    r0, [r5, #0x4c]          ; 020CBD4C fc04d5e1
	strh     r0, [r6, #0x2c]          ; 020CBD50 bc02c6e1
	strb     r4, [r6, #0x2e]          ; 020CBD54 2e40c6e5
	ldrsb    r0, [r5, #0x3c]          ; 020CBD58 dc03d5e1
	strb     r0, [r6, #0x2f]          ; 020CBD5C 2f00c6e5
	ldrsh    r0, [r5, #0x4e]          ; 020CBD60 fe04d5e1
	strh     r0, [r6, #0x30]          ; 020CBD64 b003c6e1
	ldrsh    r0, [r5, #0x50]          ; 020CBD68 f005d5e1
	strh     r0, [r6, #0x32]          ; 020CBD6C b203c6e1
	pop      {r4, r5, r6, pc}         ; 020CBD70 7080bde8


QuestSub_020CBD74::
; General logic (not yet identified)
; arm at 0x020CBD74, 0x50 bytes
; calls: HeapAlloc, AllocCountInc, QuestSub_020CD874, QuestSub_020CC7F4, QuestSub_020CC288, QuestSub_020CEA08, QuestSub_020CF204
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020CBD74 10402de9
	ldr      r0, [pc, #0x38]          ; 020CBD78 38009fe5
	ldr      r1, [pc, #0x38]          ; 020CBD7C 38109fe5
	ldr      r0, [r0]                 ; 020CBD80 000090e5
	mov      r2, #4                   ; 020CBD84 0420a0e3
	bl       HeapAlloc                ; 020CBD88 4f72fdeb
	movs     r4, r0                   ; 020CBD8C 0040b0e1
	beq      .loc_020CBD98            ; 020CBD90 0000000a
	bl       AllocCountInc            ; 020CBD94 dfb8feeb
.loc_020CBD98:
	ldr      r0, [pc, #0x20]          ; 020CBD98 20009fe5
	str      r4, [r0]                 ; 020CBD9C 004080e5
	bl       QuestSub_020CD874        ; 020CBDA0 b30600eb
	bl       QuestSub_020CC7F4        ; 020CBDA4 920200eb
	bl       QuestSub_020CC288        ; 020CBDA8 360100eb
	bl       QuestSub_020CEA08        ; 020CBDAC 150b00eb
	bl       QuestSub_020CF204        ; 020CBDB0 130d00eb
	pop      {r4, pc}                 ; 020CBDB4 1080bde8
	.word    0x02173614          ; 020CBDB8
	.word    0x0000059C          ; 020CBDBC
	.word    0x0223AFF0          ; 020CBDC0


Sub_020CBDC4::
; General logic (not yet identified)
; arm at 0x020CBDC4, 0x54 bytes
; calls: Sub_020CD8AC, Thunk_020CC85C, Sub_020CC2C8, Sub_020CEA44, Sub_020CF244, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020CBDC4 10402de9
	bl       Sub_020CD8AC             ; 020CBDC8 b70600eb
	bl       Thunk_020CC85C           ; 020CBDCC a20200eb
	bl       Sub_020CC2C8             ; 020CBDD0 3c0100eb
	bl       Sub_020CEA44             ; 020CBDD4 1a0b00eb
	bl       Sub_020CF244             ; 020CBDD8 190d00eb
	ldr      r0, [pc, #0x2c]          ; 020CBDDC 2c009fe5
	ldr      r4, [r0]                 ; 020CBDE0 004090e5
	cmp      r4, #0                   ; 020CBDE4 000054e3
	beq      .loc_020CBDF0            ; 020CBDE8 0000000a
	bl       AllocCountDec            ; 020CBDEC cfb8feeb
.loc_020CBDF0:
	ldr      r0, [pc, #0x1c]          ; 020CBDF0 1c009fe5
	mov      r1, r4                   ; 020CBDF4 0410a0e1
	ldr      r0, [r0]                 ; 020CBDF8 000090e5
	bl       HeapFree                 ; 020CBDFC 3e72fdeb
	ldr      r0, [pc, #8]             ; 020CBE00 08009fe5
	mov      r1, #0                   ; 020CBE04 0010a0e3
	str      r1, [r0]                 ; 020CBE08 001080e5
	pop      {r4, pc}                 ; 020CBE0C 1080bde8
	.word    0x0223AFF0          ; 020CBE10
	.word    0x02173614          ; 020CBE14


Sub_020CBE18::
; General logic (not yet identified)
; arm at 0x020CBE18, 0x1C bytes
; calls: Sub_020CDD94, Sub_020CCE78, Sub_020CC310, Sub_020CEAA8, Sub_020CF2AC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020CBE18 08402de9
	bl       Sub_020CDD94             ; 020CBE1C dc0700eb
	bl       Sub_020CCE78             ; 020CBE20 140400eb
	bl       Sub_020CC310             ; 020CBE24 390100eb
	bl       Sub_020CEAA8             ; 020CBE28 1e0b00eb
	bl       Sub_020CF2AC             ; 020CBE2C 1e0d00eb
	pop      {r3, pc}                 ; 020CBE30 0880bde8


Format_020CBE34::
; General logic (not yet identified)
; arm at 0x020CBE34, 0x24 bytes, class: format
; calls: QuestDataGet, MsgCopyStringPack1Page12Slot1
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020CBE34 10402de9
	bl       QuestDataGet             ; 020CBE38 462800eb
	ldr      r4, [pc, #0x10]          ; 020CBE3C 10409fe5
	ldr      r0, [r0]                 ; 020CBE40 000090e5
	mov      r1, r4                   ; 020CBE44 0410a0e1
	bl       MsgCopyStringPack1Page12Slot1 ; 020CBE48 ab0000eb
	mov      r0, r4                   ; 020CBE4C 0400a0e1
	pop      {r4, pc}                 ; 020CBE50 1080bde8
	.word    0x0223AFF4          ; 020CBE54


Format_020CBE58::
; General logic (not yet identified)
; arm at 0x020CBE58, 0x24 bytes, class: format
; calls: QuestDataGet, MsgCopyStringPack1Page12Slot1
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020CBE58 10402de9
	bl       QuestDataGet             ; 020CBE5C 3d2800eb
	ldr      r4, [pc, #0x10]          ; 020CBE60 10409fe5
	ldr      r0, [r0, #4]             ; 020CBE64 040090e5
	mov      r1, r4                   ; 020CBE68 0410a0e1
	bl       MsgCopyStringPack1Page12Slot1 ; 020CBE6C a20000eb
	mov      r0, r4                   ; 020CBE70 0400a0e1
	pop      {r4, pc}                 ; 020CBE74 1080bde8
	.word    0x0223B074          ; 020CBE78


Format_020CBE7C::
; General logic (not yet identified)
; arm at 0x020CBE7C, 0x44 bytes, class: format
; calls: QuestDataGet, MsgCopyStringPack1Page12Slot1
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CBE7C 38402de9
	mov      r4, r2                   ; 020CBE80 0240a0e1
	mov      r5, r1                   ; 020CBE84 0150a0e1
	bl       QuestDataGet             ; 020CBE88 322800eb
	add      r0, r0, r4, lsl #2       ; 020CBE8C 040180e0
	ldr      r0, [r0, #0xc8]          ; 020CBE90 c80090e5
	cmp      r0, #0                   ; 020CBE94 000050e3
	; ptr 0x0215AAF4
	ldrlt    r0, [pc, #0x18]          ; 020CBE98 18009fb5
	poplt    {r3, r4, r5, pc}         ; 020CBE9C 3880bdb8
	ldr      r1, [pc, #0x14]          ; 020CBEA0 14109fe5
	add      r4, r1, r5, lsl #7       ; 020CBEA4 854381e0
	mov      r1, r4                   ; 020CBEA8 0410a0e1
	bl       MsgCopyStringPack1Page12Slot1 ; 020CBEAC 920000eb
	mov      r0, r4                   ; 020CBEB0 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020CBEB4 3880bde8
	.word    0x0215AAF4          ; 020CBEB8
	.word    0x0223B0F4          ; 020CBEBC


Sub_020CBEC0::
; General logic (not yet identified)
; arm at 0x020CBEC0, 0x30 bytes
; calls: QuestDataGet, SpeciesGetInfo, MsgGetStringBank7
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020CBEC0 08402de9
	bl       QuestDataGet             ; 020CBEC4 232800eb
	ldr      r0, [r0, #0xb8]          ; 020CBEC8 b80090e5
	cmn      r0, #1                   ; 020CBECC 010070e3
	; ptr 0x0215AAFB
	ldreq    r0, [pc, #0x14]          ; 020CBED0 14009f05
	popeq    {r3, pc}                 ; 020CBED4 0880bd08
	bl       SpeciesGetInfo           ; 020CBED8 3e82ffeb
	ldr      r0, [r0, #4]             ; 020CBEDC 040090e5
	ldrsh    r0, [r0, #0xe]           ; 020CBEE0 fe00d0e1
	bl       MsgGetStringBank7        ; 020CBEE4 62e900eb
	pop      {r3, pc}                 ; 020CBEE8 0880bde8
	.word    0x0215AAFB          ; 020CBEEC


Sub_020CBEF0::
; General logic (not yet identified)
; arm at 0x020CBEF0, 0x10 bytes
; calls: QuestDataGet
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020CBEF0 08402de9
	bl       QuestDataGet             ; 020CBEF4 172800eb
	ldrsb    r0, [r0, #0x18]          ; 020CBEF8 d801d0e1
	pop      {r3, pc}                 ; 020CBEFC 0880bde8


Sub_020CBF00::
; Contains a loop
; arm at 0x020CBF00, 0x7C bytes
; calls: MiCpuFill8, QuestIsShown
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CBF00 38402de9
	ldr      r5, [pc, #0x6c]          ; 020CBF04 6c509fe5
	mov      r4, #0                   ; 020CBF08 0040a0e3
	ldr      r0, [r5]                 ; 020CBF0C 000095e5
	mov      r1, #0xff                ; 020CBF10 ff10a0e3
	add      r0, r0, #0x500           ; 020CBF14 050c80e2
	strh     r4, [r0, #0x98]          ; 020CBF18 b849c0e1
	ldr      r0, [r5]                 ; 020CBF1C 000095e5
	mov      r2, #0x68                ; 020CBF20 6820a0e3
	add      r0, r0, #0x530           ; 020CBF24 530e80e2
	bl       MiCpuFill8               ; 020CBF28 16f0fceb
.loc_020CBF2C:
	mov      r0, r4                   ; 020CBF2C 0400a0e1
	bl       QuestIsShown             ; 020CBF30 e92800eb
	cmp      r0, #0                   ; 020CBF34 000050e3
	beq      .loc_020CBF60            ; 020CBF38 0800000a
	ldr      r0, [r5]                 ; 020CBF3C 000095e5
	add      r0, r0, #0x500           ; 020CBF40 050c80e2
	ldrsh    r2, [r0, #0x98]          ; 020CBF44 f829d0e1
	add      r1, r2, #1               ; 020CBF48 011082e2
	strh     r1, [r0, #0x98]          ; 020CBF4C b819c0e1
	ldr      r0, [r5]                 ; 020CBF50 000095e5
	add      r0, r0, r2, lsl #1       ; 020CBF54 820080e0
	add      r0, r0, #0x500           ; 020CBF58 050c80e2
	strh     r4, [r0, #0x30]          ; 020CBF5C b043c0e1
.loc_020CBF60:
	add      r0, r4, #1               ; 020CBF60 010084e2
	lsl      r0, r0, #0x10            ; 020CBF64 0008a0e1
	asr      r4, r0, #0x10            ; 020CBF68 4048a0e1
	cmp      r4, #0x34                ; 020CBF6C 340054e3
	blt      .loc_020CBF2C            ; 020CBF70 edffffba
	pop      {r3, r4, r5, pc}         ; 020CBF74 3880bde8
	.word    0x0223AFF0          ; 020CBF78


Sub_020CBF7C::
; Leaf function (calls nothing)
; arm at 0x020CBF7C, 0x18 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 020CBF7C 0c009fe5
	ldr      r0, [r0]                 ; 020CBF80 000090e5
	add      r0, r0, #0x500           ; 020CBF84 050c80e2
	ldrsh    r0, [r0, #0x98]          ; 020CBF88 f809d0e1
	bx       lr                       ; 020CBF8C 1eff2fe1
	.word    0x0223AFF0          ; 020CBF90


Sub_020CBF94::
; Leaf function (calls nothing)
; arm at 0x020CBF94, 0x1C bytes
; called from 4 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 020CBF94 10109fe5
	ldr      r1, [r1]                 ; 020CBF98 001091e5
	add      r0, r1, r0, lsl #1       ; 020CBF9C 800081e0
	add      r0, r0, #0x500           ; 020CBFA0 050c80e2
	ldrsh    r0, [r0, #0x30]          ; 020CBFA4 f003d0e1
	bx       lr                       ; 020CBFA8 1eff2fe1
	.word    0x0223AFF0          ; 020CBFAC


Sub_020CBFB0::
; General logic (not yet identified)
; arm at 0x020CBFB0, 0x18 bytes
; calls: QuestDataGet
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020CBFB0 10402de9
	mov      r4, r1                   ; 020CBFB4 0140a0e1
	bl       QuestDataGet             ; 020CBFB8 e62700eb
	add      r0, r0, r4               ; 020CBFBC 040080e0
	ldrsb    r0, [r0, #0xc0]          ; 020CBFC0 d00cd0e1
	pop      {r4, pc}                 ; 020CBFC4 1080bde8


Sub_020CBFC8::
; General logic (not yet identified)
; arm at 0x020CBFC8, 0x2C bytes
; calls: QuestIsFinished
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020CBFC8 08402de9
	ldr      r1, [pc, #0x1c]          ; 020CBFCC 1c109fe5
	ldr      r1, [r1]                 ; 020CBFD0 001091e5
	add      r0, r1, r0, lsl #1       ; 020CBFD4 800081e0
	add      r0, r0, #0x500           ; 020CBFD8 050c80e2
	ldrsh    r0, [r0, #0x30]          ; 020CBFDC f003d0e1
	bl       QuestIsFinished          ; 020CBFE0 4c2800eb
	lsl      r0, r0, #0x10            ; 020CBFE4 0008a0e1
	asr      r0, r0, #0x10            ; 020CBFE8 4008a0e1
	pop      {r3, pc}                 ; 020CBFEC 0880bde8
	.word    0x0223AFF0          ; 020CBFF0


Sub_020CBFF4::
; General logic (not yet identified)
; arm at 0x020CBFF4, 0x3C bytes
; calls: QuestFindActive
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020CBFF4 10402de9
	mov      r4, r0                   ; 020CBFF8 0040a0e1
	bl       QuestFindActive          ; 020CBFFC db2700eb
	ldr      r1, [pc, #0x24]          ; 020CC000 24109fe5
	ldr      r1, [r1]                 ; 020CC004 001091e5
	add      r1, r1, r4, lsl #1       ; 020CC008 841081e0
	add      r1, r1, #0x500           ; 020CC00C 051c81e2
	ldrsh    r1, [r1, #0x30]          ; 020CC010 f013d1e1
	cmp      r0, r1                   ; 020CC014 010050e1
	moveq    r0, #1                   ; 020CC018 0100a003
	movne    r0, #0                   ; 020CC01C 0000a013
	lsl      r0, r0, #0x10            ; 020CC020 0008a0e1
	asr      r0, r0, #0x10            ; 020CC024 4008a0e1
	pop      {r4, pc}                 ; 020CC028 1080bde8
	.word    0x0223AFF0          ; 020CC02C


Sub_020CC030::
; General logic (not yet identified)
; arm at 0x020CC030, 0x48 bytes
; calls: QuestFindActive
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020CC030 10402de9
	mov      r4, r0                   ; 020CC034 0040a0e1
	bl       QuestFindActive          ; 020CC038 cc2700eb
	cmp      r0, #0                   ; 020CC03C 000050e3
	movlt    r0, #0                   ; 020CC040 0000a0b3
	poplt    {r4, pc}                 ; 020CC044 1080bdb8
	ldr      r1, [pc, #0x24]          ; 020CC048 24109fe5
	ldr      r1, [r1]                 ; 020CC04C 001091e5
	add      r1, r1, r4, lsl #1       ; 020CC050 841081e0
	add      r1, r1, #0x500           ; 020CC054 051c81e2
	ldrsh    r1, [r1, #0x30]          ; 020CC058 f013d1e1
	cmp      r0, r1                   ; 020CC05C 010050e1
	movne    r0, #1                   ; 020CC060 0100a013
	moveq    r0, #0                   ; 020CC064 0000a003
	lsl      r0, r0, #0x10            ; 020CC068 0008a0e1
	asr      r0, r0, #0x10            ; 020CC06C 4008a0e1
	pop      {r4, pc}                 ; 020CC070 1080bde8
	.word    0x0223AFF0          ; 020CC074


Sub_020CC078::
; Leaf function (calls nothing)
; arm at 0x020CC078, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 020CC078 14109fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 020CC07C 14c09fe5
	ldr      r1, [r1]                 ; 020CC080 001091e5
	add      r0, r1, r0, lsl #1       ; 020CC084 800081e0
	add      r0, r0, #0x500           ; 020CC088 050c80e2
	ldrsh    r0, [r0, #0x30]          ; 020CC08C f003d0e1
	bx       ip                       ; 020CC090 1cff2fe1
	.word    0x0223AFF0          ; 020CC094
	; func pointer -> QuestAccept
	.word    0x020D5FB8          ; 020CC098


Sub_020CC09C::
; General logic (not yet identified)
; arm at 0x020CC09C, 0x18 bytes
; calls: QuestFindActive, QuestAbandon
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020CC09C 08402de9
	bl       QuestFindActive          ; 020CC0A0 b22700eb
	cmp      r0, #0                   ; 020CC0A4 000050e3
	poplt    {r3, pc}                 ; 020CC0A8 0880bdb8
	bl       QuestAbandon             ; 020CC0AC db2700eb
	pop      {r3, pc}                 ; 020CC0B0 0880bde8


MsgCopyStringPack1Page5Slot0::
; General logic (not yet identified)
; arm at 0x020CC0B4, 0x48 bytes, class: format
; calls: MsgLoadPack, MsgGetString, Strcpy, MsgFreeSlot
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020CC0B4 70402de9
	mov      r4, #0                   ; 020CC0B8 0040a0e3
	mov      r6, r0                   ; 020CC0BC 0060a0e1
	mov      r5, r1                   ; 020CC0C0 0150a0e1
	mov      r0, r4                   ; 020CC0C4 0400a0e1
	mov      r3, r4                   ; 020CC0C8 0430a0e1
	mov      r1, #1                   ; 020CC0CC 0110a0e3
	mov      r2, #5                   ; 020CC0D0 0520a0e3
	bl       MsgLoadPack              ; 020CC0D4 5f65ffeb
	mov      r0, r4                   ; 020CC0D8 0400a0e1
	mov      r1, r6                   ; 020CC0DC 0610a0e1
	bl       MsgGetString             ; 020CC0E0 e165ffeb
	mov      r1, r0                   ; 020CC0E4 0010a0e1
	mov      r0, r5                   ; 020CC0E8 0500a0e1
	bl       Strcpy                   ; 020CC0EC d23afdeb
	mov      r0, r4                   ; 020CC0F0 0400a0e1
	bl       MsgFreeSlot              ; 020CC0F4 c765ffeb
	pop      {r4, r5, r6, pc}         ; 020CC0F8 7080bde8


MsgCopyStringPack1Page12Slot1::
; General logic (not yet identified)
; arm at 0x020CC0FC, 0x48 bytes, class: format
; calls: MsgLoadPack, MsgGetString, Strcpy, MsgFreeSlot
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020CC0FC 70402de9
	mov      r4, #1                   ; 020CC100 0140a0e3
	mov      r6, r0                   ; 020CC104 0060a0e1
	mov      r5, r1                   ; 020CC108 0150a0e1
	mov      r0, r4                   ; 020CC10C 0400a0e1
	mov      r1, r4                   ; 020CC110 0410a0e1
	mov      r2, #0xc                 ; 020CC114 0c20a0e3
	mov      r3, #0                   ; 020CC118 0030a0e3
	bl       MsgLoadPack              ; 020CC11C 4d65ffeb
	mov      r0, r4                   ; 020CC120 0400a0e1
	mov      r1, r6                   ; 020CC124 0610a0e1
	bl       MsgGetString             ; 020CC128 cf65ffeb
	mov      r1, r0                   ; 020CC12C 0010a0e1
	mov      r0, r5                   ; 020CC130 0500a0e1
	bl       Strcpy                   ; 020CC134 c03afdeb
	mov      r0, r4                   ; 020CC138 0400a0e1
	bl       MsgFreeSlot              ; 020CC13C b565ffeb
	pop      {r4, r5, r6, pc}         ; 020CC140 7080bde8

