; display/display_020EE21C.s  0x020EE21C-0x020F58FC  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Sub_020EE21C::
; General logic (not yet identified)
; arm at 0x020EE21C, 0x18 bytes
; calls: Sub_020EE258
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 020EE21C 08402de9
	bl       Sub_020EE258             ; 020EE220 0c0000eb
	cmp      r0, #0                   ; 020EE224 000050e3
	moveq    r0, #1                   ; 020EE228 0100a003
	movne    r0, #0                   ; 020EE22C 0000a013
	pop      {r3, pc}                 ; 020EE230 0880bde8


Sub_020EE234::
; General logic (not yet identified)
; arm at 0x020EE234, 0x24 bytes
; calls: Sub_020EE1AC
; called from 6 known site(s)
	.arm
	push     {r3, lr}                 ; 020EE234 08402de9
	bl       Sub_020EE1AC             ; 020EE238 dbffffeb
	cmp      r0, #0                   ; 020EE23C 000050e3
	moveq    r0, #0                   ; 020EE240 0000a003
	ldrne    r1, [r0, #0x34]          ; 020EE244 34109015
	orrne    r1, r1, #0x80000000      ; 020EE248 02118113
	strne    r1, [r0, #0x34]          ; 020EE24C 34108015
	movne    r0, #1                   ; 020EE250 0100a013
	pop      {r3, pc}                 ; 020EE254 0880bde8


Sub_020EE258::
; Leaf function (calls nothing)
; arm at 0x020EE258, 0x1C bytes
; called from 7 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020EE258 10009fe5
	ldr      r0, [r0]                 ; 020EE25C 000090e5
	cmp      r0, #0                   ; 020EE260 000050e3
	moveq    r0, #1                   ; 020EE264 0100a003
	movne    r0, #0                   ; 020EE268 0000a013
	bx       lr                       ; 020EE26C 1eff2fe1
	.word    0x0223B554          ; 020EE270


Sub_020EE274::
; General logic (not yet identified)
; arm at 0x020EE274, 0x64 bytes
; calls: Sub_020EE1AC, SpeciesGetInfo
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EE274 38402de9
	mov      r5, r0                   ; 020EE278 0050a0e1
	bl       Sub_020EE1AC             ; 020EE27C caffffeb
	movs     r4, r0                   ; 020EE280 0040b0e1
	moveq    r0, #0                   ; 020EE284 0000a003
	popeq    {r3, r4, r5, pc}         ; 020EE288 3880bd08
	ldr      r0, [r4, #0x34]          ; 020EE28C 340094e5
	cmp      r5, #0                   ; 020EE290 000055e3
	bic      r0, r0, #0xe             ; 020EE294 0e00c0e3
	str      r0, [r4, #0x34]          ; 020EE298 340084e5
	ldrlt    r1, [r4, #0x34]          ; 020EE29C 341094b5
	movlt    r0, #1                   ; 020EE2A0 0100a0b3
	orrlt    r1, r1, #8               ; 020EE2A4 081081b3
	strlt    r1, [r4, #0x34]          ; 020EE2A8 341084b5
	poplt    {r3, r4, r5, pc}         ; 020EE2AC 3880bdb8
	mov      r0, r5                   ; 020EE2B0 0500a0e1
	bl       SpeciesGetInfo           ; 020EE2B4 47f9feeb
	cmp      r0, #0                   ; 020EE2B8 000050e3
	ldr      r0, [r4, #0x34]          ; 020EE2BC 340094e5
	orreq    r0, r0, #8               ; 020EE2C0 08008003
	orrne    r0, r0, #2               ; 020EE2C4 02008013
	str      r0, [r4, #0x34]          ; 020EE2C8 340084e5
	str      r5, [r4, #0x38]          ; 020EE2CC 385084e5
	mov      r0, #1                   ; 020EE2D0 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020EE2D4 3880bde8


Sub_020EE2D8::
; General logic (not yet identified)
; arm at 0x020EE2D8, 0x64 bytes
; calls: Sub_020EE1AC, DigimonUidValid
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020EE2D8 38402de9
	mov      r5, r0                   ; 020EE2DC 0050a0e1
	bl       Sub_020EE1AC             ; 020EE2E0 b1ffffeb
	movs     r4, r0                   ; 020EE2E4 0040b0e1
	moveq    r0, #0                   ; 020EE2E8 0000a003
	popeq    {r3, r4, r5, pc}         ; 020EE2EC 3880bd08
	ldr      r0, [r4, #0x34]          ; 020EE2F0 340094e5
	cmp      r5, #0                   ; 020EE2F4 000055e3
	bic      r0, r0, #0xe             ; 020EE2F8 0e00c0e3
	str      r0, [r4, #0x34]          ; 020EE2FC 340084e5
	ldreq    r1, [r4, #0x34]          ; 020EE300 34109405
	moveq    r0, #1                   ; 020EE304 0100a003
	orreq    r1, r1, #8               ; 020EE308 08108103
	streq    r1, [r4, #0x34]          ; 020EE30C 34108405
	popeq    {r3, r4, r5, pc}         ; 020EE310 3880bd08
	mov      r0, r5                   ; 020EE314 0500a0e1
	bl       DigimonUidValid          ; 020EE318 dafefeeb
	cmp      r0, #0                   ; 020EE31C 000050e3
	ldr      r0, [r4, #0x34]          ; 020EE320 340094e5
	orreq    r0, r0, #8               ; 020EE324 08008003
	orrne    r0, r0, #4               ; 020EE328 04008013
	str      r0, [r4, #0x34]          ; 020EE32C 340084e5
	str      r5, [r4, #0x38]          ; 020EE330 385084e5
	mov      r0, #1                   ; 020EE334 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020EE338 3880bde8


Sub_020EE33C::
; General logic (not yet identified)
; arm at 0x020EE33C, 0x10 bytes
; calls: DigimonFindByUid, Sub_020EE2D8
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020EE33C 08402de9
	bl       DigimonFindByUid         ; 020EE340 d9fefeeb
	bl       Sub_020EE2D8             ; 020EE344 e3ffffeb
	pop      {r3, pc}                 ; 020EE348 0880bde8


Sub_020EE34C::
; General logic (not yet identified)
; arm at 0x020EE34C, 0x10 bytes
; calls: TaskGetCurrent, Sub_020EE588
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EE34C 08402de9
	bl       TaskGetCurrent           ; 020EE350 7a2bfeeb
	bl       Sub_020EE588             ; 020EE354 8b0000eb
	pop      {r3, pc}                 ; 020EE358 0880bde8


Sub_020EE35C::
; Leaf function (calls nothing)
; arm at 0x020EE35C, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020EE35C 08009fe5
	mov      r1, #0                   ; 020EE360 0010a0e3
	str      r1, [r0]                 ; 020EE364 001080e5
	bx       lr                       ; 020EE368 1eff2fe1
	.word    0x0223B554          ; 020EE36C


Sub_020EE370::
; Contains a loop
; arm at 0x020EE370, 0x218 bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8, ResourceRefAcquire, Thunk_02088138, Sub_02088154, Sub_02087A48, Sub_020881FC ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020EE370 f0412de9
	sub      sp, sp, #0x58            ; 020EE374 58d04de2
	ldr      r2, [pc, #0x200]         ; 020EE378 00229fe5
	mov      r8, r0                   ; 020EE37C 0080a0e1
	ldr      r0, [r2]                 ; 020EE380 000092e5
	mov      r6, r1                   ; 020EE384 0160a0e1
	mov      r1, #0xc8                ; 020EE388 c810a0e3
	mov      r2, #4                   ; 020EE38C 0420a0e3
	bl       HeapAlloc                ; 020EE390 cde8fceb
	movs     r7, r0                   ; 020EE394 0070b0e1
	beq      .loc_020EE3A0            ; 020EE398 0000000a
	bl       AllocCountInc            ; 020EE39C 5d2ffeeb
.loc_020EE3A0:
	mov      r5, #0                   ; 020EE3A0 0050a0e3
	str      r7, [r8, #0x3c]          ; 020EE3A4 3c7088e5
	str      r5, [r8, #0x34]          ; 020EE3A8 345088e5
	add      r4, r8, #0x1c            ; 020EE3AC 1c4088e2
	ldm      r6!, {r0, r1, r2, r3}    ; 020EE3B0 0f00b6e8
	stm      r4!, {r0, r1, r2, r3}    ; 020EE3B4 0f00a4e8
	ldm      r6, {r0, r1}             ; 020EE3B8 030096e8
	stm      r4, {r0, r1}             ; 020EE3BC 030084e8
	mov      r0, r7                   ; 020EE3C0 0700a0e1
	mov      r1, r5                   ; 020EE3C4 0510a0e1
	mov      r2, #0xc8                ; 020EE3C8 c820a0e3
	bl       MiCpuFill8               ; 020EE3CC ed66fceb
	mov      r0, r5                   ; 020EE3D0 0500a0e1
	bl       ResourceRefAcquire       ; 020EE3D4 546afeeb
	mvn      r1, #0                   ; 020EE3D8 0010e0e3
.loc_020EE3DC:
	add      r0, r7, r5, lsl #3       ; 020EE3DC 850187e0
	str      r1, [r0, #0x30]          ; 020EE3E0 301080e5
	add      r5, r5, #1               ; 020EE3E4 015085e2
	str      r1, [r0, #0x34]          ; 020EE3E8 341080e5
	cmp      r5, #5                   ; 020EE3EC 050055e3
	blt      .loc_020EE3DC            ; 020EE3F0 f9ffffba
	; ptr 0x02144A34
	ldr      r1, [pc, #0x188]         ; 020EE3F4 88119fe5
	mov      r4, #0x33                ; 020EE3F8 3340a0e3
	ldrh     r3, [r1]                 ; 020EE3FC b030d1e1
	ldrh     r2, [r1, #2]             ; 020EE400 b220d1e1
	mov      r0, r4                   ; 020EE404 0400a0e1
	strh     r3, [sp, #0xc]           ; 020EE408 bc30cde1
	strh     r2, [sp, #0xe]           ; 020EE40C be20cde1
	ldrh     r2, [r1, #4]             ; 020EE410 b420d1e1
	ldrh     r1, [r1, #6]             ; 020EE414 b610d1e1
	add      r5, sp, #0xc             ; 020EE418 0c508de2
	strh     r2, [sp, #0x10]          ; 020EE41C b021cde1
	strh     r1, [sp, #0x12]          ; 020EE420 b211cde1
	bl       Thunk_02088138           ; 020EE424 4367feeb
	mov      r0, r4                   ; 020EE428 0400a0e1
	bl       Sub_02088154             ; 020EE42C 4867feeb
	ldrb     r2, [r8, #0x28]          ; 020EE430 2820d8e5
	add      r1, r8, #0x24            ; 020EE434 241088e2
	mov      r6, r0                   ; 020EE438 0060a0e1
	stm      sp, {r2, r5}             ; 020EE43C 24008de8
	str      r1, [sp, #8]             ; 020EE440 08108de5
	ldrh     r3, [r8, #0x2c]          ; 020EE444 bc32d8e1
	ldr      r0, [r8, #0x1c]          ; 020EE448 1c0098e5
	ldr      r1, [r8, #0x20]          ; 020EE44C 201098e5
	mov      r2, r4                   ; 020EE450 0420a0e1
	bl       Sub_02087A48             ; 020EE454 7b65feeb
	mov      r0, r4                   ; 020EE458 0400a0e1
	bl       Sub_020881FC             ; 020EE45C 6667feeb
	ldr      r0, [r8, #0x1c]          ; 020EE460 1c0098e5
	mov      r5, #0                   ; 020EE464 0050a0e3
	str      r0, [sp, #0x28]          ; 020EE468 28008de5
	ldr      r1, [r8, #0x20]          ; 020EE46C 201098e5
	mov      r0, #8                   ; 020EE470 0800a0e3
	str      r0, [sp, #0x34]          ; 020EE474 34008de5
	str      r5, [sp, #0x30]          ; 020EE478 30508de5
	str      r1, [sp, #0x2c]          ; 020EE47C 2c108de5
	ldrb     r1, [r8, #0x28]          ; 020EE480 2810d8e5
	mov      r0, #0xf                 ; 020EE484 0f00a0e3
	mov      r4, #1                   ; 020EE488 0140a0e3
	add      r1, r1, #3               ; 020EE48C 031081e2
	str      r1, [sp, #0x38]          ; 020EE490 38108de5
	str      r0, [sp, #0x40]          ; 020EE494 40008de5
	strh     r0, [sp, #0x48]          ; 020EE498 b804cde1
	mov      r0, #0xa                 ; 020EE49C 0a00a0e3
	strh     r0, [sp, #0x4a]          ; 020EE4A0 ba04cde1
	str      r6, [sp, #0x44]          ; 020EE4A4 44608de5
	str      r4, [sp, #0x3c]          ; 020EE4A8 3c408de5
	ldrsh    r2, [r8, #0x24]          ; 020EE4AC f422d8e1
	add      r0, r7, #0x5c            ; 020EE4B0 5c0087e2
	add      r1, sp, #0x28            ; 020EE4B4 28108de2
	add      r2, r2, #1               ; 020EE4B8 012082e2
	strh     r2, [sp, #0x4c]          ; 020EE4BC bc24cde1
	ldrsh    r2, [r8, #0x26]          ; 020EE4C0 f622d8e1
	add      r2, r2, #5               ; 020EE4C4 052082e2
	strh     r2, [sp, #0x4e]          ; 020EE4C8 be24cde1
	strh     r5, [sp, #0x50]          ; 020EE4CC b055cde1
	bl       Thunk_02088E5C           ; 020EE4D0 616afeeb
	add      r0, r8, #0x1c            ; 020EE4D4 1c0088e2
	mov      r6, #0xd                 ; 020EE4D8 0d60a0e3
	str      r0, [r7, #0xac]          ; 020EE4DC ac0087e5
	mov      r0, r4                   ; 020EE4E0 0400a0e1
	mov      r1, r6                   ; 020EE4E4 0610a0e1
	bl       Memcpy_020A5950          ; 020EE4E8 18ddfeeb
	sub      r1, r6, #0xe             ; 020EE4EC 0e1046e2
	str      r0, [r7, #0x58]          ; 020EE4F0 580087e5
	cmp      r0, r1                   ; 020EE4F4 010050e1
	bne      .loc_020EE520            ; 020EE4F8 0800001a
	bl       MsgAllocSlot             ; 020EE4FC 31ddfeeb
	mov      r1, r4                   ; 020EE500 0410a0e1
	mov      r2, r6                   ; 020EE504 0620a0e1
	mov      r3, r5                   ; 020EE508 0530a0e1
	str      r0, [r7, #0x58]          ; 020EE50C 580087e5
	bl       MsgLoadPack              ; 020EE510 50dcfeeb
	ldr      r0, [r8, #0x34]          ; 020EE514 340098e5
	orr      r0, r0, #0x10            ; 020EE518 100080e3
	str      r0, [r8, #0x34]          ; 020EE51C 340088e5
.loc_020EE520:
	ldr      r1, [r8, #0x1c]          ; 020EE520 1c1098e5
	mov      r0, #0                   ; 020EE524 0000a0e3
	str      r1, [sp, #0x14]          ; 020EE528 14108de5
	str      r0, [sp, #0x18]          ; 020EE52C 18008de5
	ldrsh    r2, [r8, #0x24]          ; 020EE530 f422d8e1
	add      r1, sp, #0x14            ; 020EE534 14108de2
	mov      r0, r7                   ; 020EE538 0700a0e1
	lsl      r2, r2, #3               ; 020EE53C 8221a0e1
	add      r2, r2, #8               ; 020EE540 082082e2
	str      r2, [sp, #0x1c]          ; 020EE544 1c208de5
	ldrsh    r2, [r8, #0x26]          ; 020EE548 f622d8e1
	lsl      r2, r2, #3               ; 020EE54C 8221a0e1
	add      r2, r2, #8               ; 020EE550 082082e2
	str      r2, [sp, #0x20]          ; 020EE554 20208de5
	ldrb     r2, [r8, #0x29]          ; 020EE558 2920d8e5
	strb     r2, [sp, #0x24]          ; 020EE55C 2420cde5
	ldrb     r2, [r8, #0x2a]          ; 020EE560 2a20d8e5
	strb     r2, [sp, #0x25]          ; 020EE564 2520cde5
	ldrb     r2, [r8, #0x2b]          ; 020EE568 2b20d8e5
	strb     r2, [sp, #0x26]          ; 020EE56C 2620cde5
	bl       Sub_020F8B30             ; 020EE570 6e2900eb
	mov      r0, #1                   ; 020EE574 0100a0e3
	add      sp, sp, #0x58            ; 020EE578 58d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020EE57C f081bde8
	.word    0x02173614          ; 020EE580
	.word    0x02144A34          ; 020EE584


Sub_020EE588::
; General logic (not yet identified)
; arm at 0x020EE588, 0xC4 bytes
; calls: Sub_020EE64C, TaskDelete, Sub_020EE708, Sub_020EE854, Sub_020EEA84
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020EE588 10402de9
	mov      r4, r0                   ; 020EE58C 0040a0e1
	ldr      r1, [r4, #0x34]          ; 020EE590 341094e5
	tst      r1, #0x80000000          ; 020EE594 020111e3
	beq      .loc_020EE5B0            ; 020EE598 0400000a
	bl       Sub_020EE64C             ; 020EE59C 2a0000eb
	mov      r0, r4                   ; 020EE5A0 0400a0e1
	bl       TaskDelete               ; 020EE5A4 db2afeeb
	mov      r0, #1                   ; 020EE5A8 0100a0e3
	pop      {r4, pc}                 ; 020EE5AC 1080bde8
.loc_020EE5B0:
	ldr      r0, [r4, #0x40]          ; 020EE5B0 400094e5
	cmp      r0, #0                   ; 020EE5B4 000050e3
	subgt    r0, r0, #1               ; 020EE5B8 010040c2
	strgt    r0, [r4, #0x40]          ; 020EE5BC 400084c5
	movgt    r0, #1                   ; 020EE5C0 0100a0c3
	popgt    {r4, pc}                 ; 020EE5C4 1080bdc8
	tst      r1, #2                   ; 020EE5C8 020011e3
	beq      .loc_020EE5F0            ; 020EE5CC 0700000a
	ldr      r0, [r4, #0x3c]          ; 020EE5D0 3c0094e5
	ldr      r1, [r4, #0x38]          ; 020EE5D4 381094e5
	bl       Sub_020EE708             ; 020EE5D8 4a0000eb
	ldr      r1, [r4, #0x34]          ; 020EE5DC 341094e5
	mov      r0, #0xf                 ; 020EE5E0 0f00a0e3
	bic      r1, r1, #2               ; 020EE5E4 0210c1e3
	str      r1, [r4, #0x34]          ; 020EE5E8 341084e5
	str      r0, [r4, #0x40]          ; 020EE5EC 400084e5
.loc_020EE5F0:
	ldr      r0, [r4, #0x34]          ; 020EE5F0 340094e5
	tst      r0, #4                   ; 020EE5F4 040010e3
	beq      .loc_020EE61C            ; 020EE5F8 0700000a
	ldr      r0, [r4, #0x3c]          ; 020EE5FC 3c0094e5
	ldr      r1, [r4, #0x38]          ; 020EE600 381094e5
	bl       Sub_020EE854             ; 020EE604 920000eb
	ldr      r1, [r4, #0x34]          ; 020EE608 341094e5
	mov      r0, #0xf                 ; 020EE60C 0f00a0e3
	bic      r1, r1, #4               ; 020EE610 0410c1e3
	str      r1, [r4, #0x34]          ; 020EE614 341084e5
	str      r0, [r4, #0x40]          ; 020EE618 400084e5
.loc_020EE61C:
	ldr      r0, [r4, #0x34]          ; 020EE61C 340094e5
	tst      r0, #8                   ; 020EE620 080010e3
	beq      .loc_020EE644            ; 020EE624 0600000a
	ldr      r0, [r4, #0x3c]          ; 020EE628 3c0094e5
	bl       Sub_020EEA84             ; 020EE62C 140100eb
	ldr      r1, [r4, #0x34]          ; 020EE630 341094e5
	mov      r0, #0xf                 ; 020EE634 0f00a0e3
	bic      r1, r1, #8               ; 020EE638 0810c1e3
	str      r1, [r4, #0x34]          ; 020EE63C 341084e5
	str      r0, [r4, #0x40]          ; 020EE640 400084e5
.loc_020EE644:
	mov      r0, #1                   ; 020EE644 0100a0e3
	pop      {r4, pc}                 ; 020EE648 1080bde8


Sub_020EE64C::
; General logic (not yet identified)
; arm at 0x020EE64C, 0xBC bytes
; calls: Sub_020EEA84, Sub_020F8F1C, GfxResourceFree, Sub_0207B7B0, GfxDrawClipped, MsgFreeSlot, AllocCountDec, HeapFree ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020EE64C 78402de9
	sub      sp, sp, #0xc             ; 020EE650 0cd04de2
	mov      r4, r0                   ; 020EE654 0040a0e1
	ldr      r6, [r4, #0x3c]          ; 020EE658 3c6094e5
	mov      r0, r6                   ; 020EE65C 0600a0e1
	bl       Sub_020EEA84             ; 020EE660 070100eb
	mov      r0, r6                   ; 020EE664 0600a0e1
	bl       Sub_020F8F1C             ; 020EE668 2b2a00eb
	add      r0, r6, #0x5c            ; 020EE66C 5c0086e2
	bl       GfxResourceFree          ; 020EE670 e86afeeb
	mov      r5, #0                   ; 020EE674 0050a0e3
	mov      r0, #0x20                ; 020EE678 2000a0e3
	str      r0, [sp]                 ; 020EE67C 00008de5
	ldr      r0, [r4, #0x1c]          ; 020EE680 1c0094e5
	ldr      r1, [r4, #0x20]          ; 020EE684 201094e5
	mov      r2, r5                   ; 020EE688 0520a0e1
	mov      r3, r5                   ; 020EE68C 0530a0e1
	bl       Sub_0207B7B0             ; 020EE690 4634feeb
	mov      r0, #0x11                ; 020EE694 1100a0e3
	str      r0, [sp]                 ; 020EE698 00008de5
	mov      r0, #0x10                ; 020EE69C 1000a0e3
	stmib    sp, {r0, r5}             ; 020EE6A0 21008de9
	ldrsh    r2, [r4, #0x24]          ; 020EE6A4 f422d4e1
	ldrsh    r3, [r4, #0x26]          ; 020EE6A8 f632d4e1
	ldr      r0, [r4, #0x1c]          ; 020EE6AC 1c0094e5
	ldr      r1, [r4, #0x20]          ; 020EE6B0 201094e5
	bl       GfxDrawClipped           ; 020EE6B4 8e3bfeeb
	ldr      r0, [r4, #0x34]          ; 020EE6B8 340094e5
	tst      r0, #0x10                ; 020EE6BC 100010e3
	beq      .loc_020EE6CC            ; 020EE6C0 0100000a
	ldr      r0, [r6, #0x58]          ; 020EE6C4 580096e5
	bl       MsgFreeSlot              ; 020EE6C8 52dcfeeb
.loc_020EE6CC:
	ldr      r5, [r4, #0x3c]          ; 020EE6CC 3c5094e5
	cmp      r5, #0                   ; 020EE6D0 000055e3
	beq      .loc_020EE6DC            ; 020EE6D4 0000000a
	bl       AllocCountDec            ; 020EE6D8 942efeeb
.loc_020EE6DC:
	ldr      r0, [pc, #0x20]          ; 020EE6DC 20009fe5
	mov      r1, r5                   ; 020EE6E0 0510a0e1
	ldr      r0, [r0]                 ; 020EE6E4 000090e5
	bl       HeapFree                 ; 020EE6E8 03e8fceb
	mov      r0, #0                   ; 020EE6EC 0000a0e3
	str      r0, [r4, #0x3c]          ; 020EE6F0 3c0084e5
	bl       ResourceRefRelease       ; 020EE6F4 aa69feeb
	mov      r0, #1                   ; 020EE6F8 0100a0e3
	add      sp, sp, #0xc             ; 020EE6FC 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020EE700 7880bde8
	.word    0x02173614          ; 020EE704


Sub_020EE708::
; Contains a loop
; arm at 0x020EE708, 0x14C bytes
; calls: SpeciesGetInfo, Sub_020EEAD8, Sub_020EEAA4, Sub_020F8FB8
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020EE708 30402de9
	sub      sp, sp, #0x24            ; 020EE70C 24d04de2
	mov      r4, r1                   ; 020EE710 0140a0e1
	mov      r5, r0                   ; 020EE714 0050a0e1
	mov      r0, r4                   ; 020EE718 0400a0e1
	bl       SpeciesGetInfo           ; 020EE71C 2df8feeb
	ldr      r2, [r0]                 ; 020EE720 002090e5
	mvn      r1, #0                   ; 020EE724 0010e0e3
	ldrsb    ip, [r2, #0x11]          ; 020EE728 d1c1d2e1
	mov      r3, #0x64                ; 020EE72C 6430a0e3
	mov      r2, #0                   ; 020EE730 0020a0e3
	strh     ip, [sp]                 ; 020EE734 b0c0cde1
	ldr      ip, [r0]                 ; 020EE738 00c090e5
	ldrsh    ip, [ip, #6]             ; 020EE73C f6c0dce1
	strh     ip, [sp, #2]             ; 020EE740 b2c0cde1
	ldr      ip, [r0]                 ; 020EE744 00c090e5
	ldrsh    ip, [ip, #6]             ; 020EE748 f6c0dce1
	strh     ip, [sp, #4]             ; 020EE74C b4c0cde1
	ldr      ip, [r0]                 ; 020EE750 00c090e5
	ldrsh    ip, [ip, #8]             ; 020EE754 f8c0dce1
	strh     ip, [sp, #6]             ; 020EE758 b6c0cde1
	ldr      ip, [r0]                 ; 020EE75C 00c090e5
	ldrsh    ip, [ip, #8]             ; 020EE760 f8c0dce1
	strh     ip, [sp, #8]             ; 020EE764 b8c0cde1
	ldr      ip, [r0]                 ; 020EE768 00c090e5
	ldrsh    ip, [ip, #0xa]           ; 020EE76C fac0dce1
	strh     ip, [sp, #0xa]           ; 020EE770 bac0cde1
	ldr      ip, [r0]                 ; 020EE774 00c090e5
	ldrsh    ip, [ip, #0xc]           ; 020EE778 fcc0dce1
	strh     ip, [sp, #0xc]           ; 020EE77C bcc0cde1
	ldr      ip, [r0]                 ; 020EE780 00c090e5
	ldrsh    ip, [ip, #0xe]           ; 020EE784 fec0dce1
	strh     ip, [sp, #0xe]           ; 020EE788 bec0cde1
	strh     r1, [sp, #0x10]          ; 020EE78C b011cde1
	strh     r1, [sp, #0x12]          ; 020EE790 b211cde1
	strh     r3, [sp, #0x14]          ; 020EE794 b431cde1
	ldr      r3, [r0]                 ; 020EE798 003090e5
	ldr      r3, [r3, #0x2c]          ; 020EE79C 2c3093e5
	ldrsb    r3, [r3]                 ; 020EE7A0 d030d3e1
	strb     r3, [sp, #0x16]          ; 020EE7A4 1630cde5
	ldr      r3, [r0]                 ; 020EE7A8 003090e5
	ldr      r3, [r3, #0x2c]          ; 020EE7AC 2c3093e5
	ldrsb    r3, [r3, #1]             ; 020EE7B0 d130d3e1
	strb     r3, [sp, #0x17]          ; 020EE7B4 1730cde5
	ldr      r3, [r0]                 ; 020EE7B8 003090e5
	ldr      r3, [r3, #0x2c]          ; 020EE7BC 2c3093e5
	ldrsb    r3, [r3, #2]             ; 020EE7C0 d230d3e1
	strb     r3, [sp, #0x18]          ; 020EE7C4 1830cde5
	ldr      r3, [r0]                 ; 020EE7C8 003090e5
	ldr      r3, [r3, #0x2c]          ; 020EE7CC 2c3093e5
	ldrsb    r3, [r3, #3]             ; 020EE7D0 d330d3e1
	strb     r3, [sp, #0x19]          ; 020EE7D4 1930cde5
	ldr      r3, [r0]                 ; 020EE7D8 003090e5
	ldrh     r3, [r3, #0x12]          ; 020EE7DC b231d3e1
	lsl      r3, r3, #0x1d            ; 020EE7E0 833ea0e1
	lsr      r3, r3, #0x1d            ; 020EE7E4 a33ea0e1
	strb     r3, [sp, #0x1a]          ; 020EE7E8 1a30cde5
	strb     r2, [sp, #0x1b]          ; 020EE7EC 1b20cde5
	strb     r1, [sp, #0x1c]          ; 020EE7F0 1c10cde5
	strh     r2, [sp, #0x1e]          ; 020EE7F4 be21cde1
	strh     r2, [sp, #0x20]          ; 020EE7F8 b022cde1
	strh     r2, [sp, #0x22]          ; 020EE7FC b222cde1
.loc_020EE800:
	ldr      r1, [r0]                 ; 020EE800 001090e5
	add      r1, r1, r2, lsl #1       ; 020EE804 821081e0
	ldrsh    r1, [r1, #0x16]          ; 020EE808 f611d1e1
	add      r2, r2, #1               ; 020EE80C 012082e2
	cmp      r1, #0                   ; 020EE810 000051e3
	ldrsbge  r1, [sp, #0x1b]          ; 020EE814 db11dda1
	addge    r1, r1, #1               ; 020EE818 011081a2
	strbge   r1, [sp, #0x1b]          ; 020EE81C 1b10cda5
	cmp      r2, #4                   ; 020EE820 040052e3
	blt      .loc_020EE800            ; 020EE824 f5ffffba
	mov      r0, r5                   ; 020EE828 0500a0e1
	bl       Sub_020EEAD8             ; 020EE82C a90000eb
	add      r1, sp, #0               ; 020EE830 00108de2
	mov      r0, r5                   ; 020EE834 0500a0e1
	bl       Sub_020EEAA4             ; 020EE838 990000eb
	mov      r0, r5                   ; 020EE83C 0500a0e1
	mov      r2, r4                   ; 020EE840 0420a0e1
	mov      r1, #0                   ; 020EE844 0010a0e3
	bl       Sub_020F8FB8             ; 020EE848 da2900eb
	add      sp, sp, #0x24            ; 020EE84C 24d08de2
	pop      {r4, r5, pc}             ; 020EE850 3080bde8


Sub_020EE854::
; Contains a loop
; arm at 0x020EE854, 0x230 bytes
; calls: SpeciesGetInfo, ItemGetRecord, Sub_020EEAD8, Sub_020EEAA4, Sub_020F8FB8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020EE854 f8472de9
	sub      sp, sp, #0x24            ; 020EE858 24d04de2
	mov      r4, r1                   ; 020EE85C 0140a0e1
	mov      r5, r0                   ; 020EE860 0050a0e1
	ldrsh    r0, [r4, #0xc]           ; 020EE864 fc00d4e1
	bl       SpeciesGetInfo           ; 020EE868 daf7feeb
	ldrsb    r1, [r4, #0x3d]          ; 020EE86C dd13d4e1
	ldrsh    sl, [r4, #0x28]          ; 020EE870 f8a2d4e1
	ldrsh    sb, [r4, #0x2a]          ; 020EE874 fa92d4e1
	ldrsh    r8, [r4, #0x2c]          ; 020EE878 fc82d4e1
	ldrsh    r7, [r4, #0x2e]          ; 020EE87C fe72d4e1
	ldrsh    r6, [r4, #0x30]          ; 020EE880 f063d4e1
	ldrsh    lr, [r4, #0x32]          ; 020EE884 f2e3d4e1
	ldrsh    ip, [r4, #0x34]          ; 020EE888 f4c3d4e1
	ldrsb    r3, [r4, #0x3a]          ; 020EE88C da33d4e1
	ldrsh    r2, [r4, #0x36]          ; 020EE890 f623d4e1
	strh     r1, [sp]                 ; 020EE894 b010cde1
	ldrsh    r1, [r4, #0x38]          ; 020EE898 f813d4e1
	strh     r2, [sp, #0x12]          ; 020EE89C b221cde1
	strh     sl, [sp, #2]             ; 020EE8A0 b2a0cde1
	strh     sb, [sp, #4]             ; 020EE8A4 b490cde1
	strh     r8, [sp, #6]             ; 020EE8A8 b680cde1
	strh     r7, [sp, #8]             ; 020EE8AC b870cde1
	strh     r6, [sp, #0xa]           ; 020EE8B0 ba60cde1
	strh     lr, [sp, #0xc]           ; 020EE8B4 bce0cde1
	strh     ip, [sp, #0xe]           ; 020EE8B8 bec0cde1
	strh     r3, [sp, #0x10]          ; 020EE8BC b031cde1
	strh     r1, [sp, #0x14]          ; 020EE8C0 b411cde1
	ldr      r1, [r0]                 ; 020EE8C4 001090e5
	ldrsb    r2, [r4, #0x20]          ; 020EE8C8 d022d4e1
	ldr      r3, [r1, #0x2c]          ; 020EE8CC 2c3091e5
	mov      r1, #0                   ; 020EE8D0 0010a0e3
	ldrsb    r3, [r3]                 ; 020EE8D4 d030d3e1
	strb     r3, [sp, #0x16]          ; 020EE8D8 1630cde5
	ldr      r3, [r0]                 ; 020EE8DC 003090e5
	ldr      r3, [r3, #0x2c]          ; 020EE8E0 2c3093e5
	ldrsb    r3, [r3, #1]             ; 020EE8E4 d130d3e1
	strb     r3, [sp, #0x17]          ; 020EE8E8 1730cde5
	ldr      r3, [r0]                 ; 020EE8EC 003090e5
	ldr      r3, [r3, #0x2c]          ; 020EE8F0 2c3093e5
	ldrsb    r3, [r3, #2]             ; 020EE8F4 d230d3e1
	strb     r3, [sp, #0x18]          ; 020EE8F8 1830cde5
	ldr      r3, [r0]                 ; 020EE8FC 003090e5
	ldr      r3, [r3, #0x2c]          ; 020EE900 2c3093e5
	ldrsb    r3, [r3, #3]             ; 020EE904 d330d3e1
	strb     r3, [sp, #0x19]          ; 020EE908 1930cde5
	ldr      r3, [r0]                 ; 020EE90C 003090e5
	ldrh     r3, [r3, #0x12]          ; 020EE910 b231d3e1
	lsl      r3, r3, #0x1d            ; 020EE914 833ea0e1
	lsr      r3, r3, #0x1d            ; 020EE918 a33ea0e1
	strb     r3, [sp, #0x1a]          ; 020EE91C 1a30cde5
	strb     r1, [sp, #0x1b]          ; 020EE920 1b10cde5
	strb     r2, [sp, #0x1c]          ; 020EE924 1c20cde5
	strh     r1, [sp, #0x1e]          ; 020EE928 be11cde1
	strh     r1, [sp, #0x20]          ; 020EE92C b012cde1
	strh     r1, [sp, #0x22]          ; 020EE930 b212cde1
.loc_020EE934:
	ldr      r2, [r0]                 ; 020EE934 002090e5
	add      r2, r2, r1, lsl #1       ; 020EE938 812082e0
	ldrsh    r2, [r2, #0x16]          ; 020EE93C f621d2e1
	add      r1, r1, #1               ; 020EE940 011081e2
	cmp      r2, #0                   ; 020EE944 000052e3
	ldrsbge  r2, [sp, #0x1b]          ; 020EE948 db21dda1
	addge    r2, r2, #1               ; 020EE94C 012082a2
	strbge   r2, [sp, #0x1b]          ; 020EE950 1b20cda5
	cmp      r1, #4                   ; 020EE954 040051e3
	blt      .loc_020EE934            ; 020EE958 f5ffffba
	ldrsh    r0, [r4, #0x4e]          ; 020EE95C fe04d4e1
	cmp      r0, #0                   ; 020EE960 000050e3
	blt      .loc_020EE9A8            ; 020EE964 0f0000ba
	bl       ItemGetRecord            ; 020EE968 ddf7feeb
	ldr      r1, [r0, #0xc]           ; 020EE96C 0c1090e5
	ldrsh    ip, [sp, #0x1e]          ; 020EE970 fec1dde1
	ldrsh    r2, [r1, #4]             ; 020EE974 f420d1e1
	ldrsh    r3, [sp, #0x20]          ; 020EE978 f032dde1
	ldrsh    r1, [sp, #0x22]          ; 020EE97C f212dde1
	add      r2, ip, r2               ; 020EE980 02208ce0
	strh     r2, [sp, #0x1e]          ; 020EE984 be21cde1
	ldr      r2, [r0, #0xc]           ; 020EE988 0c2090e5
	ldrsh    r2, [r2, #6]             ; 020EE98C f620d2e1
	add      r2, r3, r2               ; 020EE990 022083e0
	strh     r2, [sp, #0x20]          ; 020EE994 b022cde1
	ldr      r0, [r0, #0xc]           ; 020EE998 0c0090e5
	ldrsh    r0, [r0, #8]             ; 020EE99C f800d0e1
	add      r0, r1, r0               ; 020EE9A0 000081e0
	strh     r0, [sp, #0x22]          ; 020EE9A4 b202cde1
.loc_020EE9A8:
	ldrsh    r0, [r4, #0x50]          ; 020EE9A8 f005d4e1
	cmp      r0, #0                   ; 020EE9AC 000050e3
	blt      .loc_020EE9F4            ; 020EE9B0 0f0000ba
	bl       ItemGetRecord            ; 020EE9B4 caf7feeb
	ldr      r1, [r0, #0xc]           ; 020EE9B8 0c1090e5
	ldrsh    ip, [sp, #0x1e]          ; 020EE9BC fec1dde1
	ldrsh    r2, [r1, #4]             ; 020EE9C0 f420d1e1
	ldrsh    r3, [sp, #0x20]          ; 020EE9C4 f032dde1
	ldrsh    r1, [sp, #0x22]          ; 020EE9C8 f212dde1
	add      r2, ip, r2               ; 020EE9CC 02208ce0
	strh     r2, [sp, #0x1e]          ; 020EE9D0 be21cde1
	ldr      r2, [r0, #0xc]           ; 020EE9D4 0c2090e5
	ldrsh    r2, [r2, #6]             ; 020EE9D8 f620d2e1
	add      r2, r3, r2               ; 020EE9DC 022083e0
	strh     r2, [sp, #0x20]          ; 020EE9E0 b022cde1
	ldr      r0, [r0, #0xc]           ; 020EE9E4 0c0090e5
	ldrsh    r0, [r0, #8]             ; 020EE9E8 f800d0e1
	add      r0, r1, r0               ; 020EE9EC 000081e0
	strh     r0, [sp, #0x22]          ; 020EE9F0 b202cde1
.loc_020EE9F4:
	ldrsh    r1, [sp, #0x1e]          ; 020EE9F4 fe11dde1
	ldr      r0, [pc, #0x80]          ; 020EE9F8 80009fe5
	cmp      r1, r0                   ; 020EE9FC 000051e1
	strhgt   r0, [sp, #0x1e]          ; 020EEA00 be01cdc1
	bgt      .loc_020EEA14            ; 020EEA04 020000ca
	cmp      r1, #0                   ; 020EEA08 000051e3
	movlt    r0, #0                   ; 020EEA0C 0000a0b3
	strhlt   r0, [sp, #0x1e]          ; 020EEA10 be01cdb1
.loc_020EEA14:
	ldrsh    r1, [sp, #0x20]          ; 020EEA14 f012dde1
	ldr      r0, [pc, #0x60]          ; 020EEA18 60009fe5
	cmp      r1, r0                   ; 020EEA1C 000051e1
	strhgt   r0, [sp, #0x20]          ; 020EEA20 b002cdc1
	bgt      .loc_020EEA34            ; 020EEA24 020000ca
	cmp      r1, #0                   ; 020EEA28 000051e3
	movlt    r0, #0                   ; 020EEA2C 0000a0b3
	strhlt   r0, [sp, #0x20]          ; 020EEA30 b002cdb1
.loc_020EEA34:
	ldrsh    r1, [sp, #0x22]          ; 020EEA34 f212dde1
	ldr      r0, [pc, #0x40]          ; 020EEA38 40009fe5
	cmp      r1, r0                   ; 020EEA3C 000051e1
	strhgt   r0, [sp, #0x22]          ; 020EEA40 b202cdc1
	bgt      .loc_020EEA54            ; 020EEA44 020000ca
	cmp      r1, #0                   ; 020EEA48 000051e3
	movlt    r0, #0                   ; 020EEA4C 0000a0b3
	strhlt   r0, [sp, #0x22]          ; 020EEA50 b202cdb1
.loc_020EEA54:
	mov      r0, r5                   ; 020EEA54 0500a0e1
	bl       Sub_020EEAD8             ; 020EEA58 1e0000eb
	add      r1, sp, #0               ; 020EEA5C 00108de2
	mov      r0, r5                   ; 020EEA60 0500a0e1
	bl       Sub_020EEAA4             ; 020EEA64 0e0000eb
	mov      r0, r5                   ; 020EEA68 0500a0e1
	mov      r1, r4                   ; 020EEA6C 0410a0e1
	mvn      r2, #0                   ; 020EEA70 0020e0e3
	bl       Sub_020F8FB8             ; 020EEA74 4f2900eb
	add      sp, sp, #0x24            ; 020EEA78 24d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020EEA7C f887bde8
	.word    0x000003E7          ; 020EEA80


Sub_020EEA84::
; General logic (not yet identified)
; arm at 0x020EEA84, 0x20 bytes
; calls: Sub_020EEAD8, Sub_020F8FB8
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020EEA84 10402de9
	mov      r4, r0                   ; 020EEA88 0040a0e1
	bl       Sub_020EEAD8             ; 020EEA8C 110000eb
	mov      r1, #0                   ; 020EEA90 0010a0e3
	mov      r0, r4                   ; 020EEA94 0400a0e1
	sub      r2, r1, #1               ; 020EEA98 012041e2
	bl       Sub_020F8FB8             ; 020EEA9C 452900eb
	pop      {r4, pc}                 ; 020EEAA0 1080bde8


Sub_020EEAA4::
; Contains a loop
; arm at 0x020EEAA4, 0x34 bytes
; calls: Sub_020EEAD8, Sub_020EEB3C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020EEAA4 70402de9
	mov      r6, r0                   ; 020EEAA8 0060a0e1
	mov      r5, r1                   ; 020EEAAC 0150a0e1
	bl       Sub_020EEAD8             ; 020EEAB0 080000eb
	mov      r4, #0                   ; 020EEAB4 0040a0e3
.loc_020EEAB8:
	mov      r0, r6                   ; 020EEAB8 0600a0e1
	mov      r1, r4                   ; 020EEABC 0410a0e1
	mov      r2, r5                   ; 020EEAC0 0520a0e1
	bl       Sub_020EEB3C             ; 020EEAC4 1c0000eb
	add      r4, r4, #1               ; 020EEAC8 014084e2
	cmp      r4, #5                   ; 020EEACC 050054e3
	blt      .loc_020EEAB8            ; 020EEAD0 f8ffffba
	pop      {r4, r5, r6, pc}         ; 020EEAD4 7080bde8


Sub_020EEAD8::
; Contains a loop
; arm at 0x020EEAD8, 0x64 bytes
; calls: CanvasClear, CanvasUpload, ObjDestroy
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020EEAD8 f8432de9
	mov      r8, r0                   ; 020EEADC 0080a0e1
	add      r0, r8, #0x5c            ; 020EEAE0 5c0088e2
	bl       CanvasClear              ; 020EEAE4 f969feeb
	add      r0, r8, #0x5c            ; 020EEAE8 5c0088e2
	bl       CanvasUpload             ; 020EEAEC ec69feeb
	mov      r7, #0                   ; 020EEAF0 0070a0e3
	mvn      sb, #0                   ; 020EEAF4 0090e0e3
	mov      r5, r7                   ; 020EEAF8 0750a0e1
.loc_020EEAFC:
	mov      r6, r5                   ; 020EEAFC 0560a0e1
	add      r4, r8, r7, lsl #3       ; 020EEB00 874188e0
.loc_020EEB04:
	add      r0, r4, r6, lsl #2       ; 020EEB04 060184e0
	ldr      r0, [r0, #0x30]          ; 020EEB08 300090e5
	cmp      r0, sb                   ; 020EEB0C 090050e1
	beq      .loc_020EEB20            ; 020EEB10 0200000a
	bl       ObjDestroy               ; 020EEB14 a258feeb
	add      r0, r4, r6, lsl #2       ; 020EEB18 060184e0
	str      sb, [r0, #0x30]          ; 020EEB1C 309080e5
.loc_020EEB20:
	add      r6, r6, #1               ; 020EEB20 016086e2
	cmp      r6, #2                   ; 020EEB24 020056e3
	blt      .loc_020EEB04            ; 020EEB28 f5ffffba
	add      r7, r7, #1               ; 020EEB2C 017087e2
	cmp      r7, #5                   ; 020EEB30 050057e3
	blt      .loc_020EEAFC            ; 020EEB34 f0ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EEB38 f883bde8


Sub_020EEB3C::
; References strings: "%3d/%3d" | "---/---"
; arm at 0x020EEB3C, 0xB10 bytes
; calls: Sub_02089268, MsgGetString, CanvasDrawText, CanvasUpload, Sub_0201B7F0, Sub_020E9B74, ObjCreate, Memcpy_021060B8 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020EEB3C f04f2de9
	sub      sp, sp, #0x5c            ; 020EEB40 5cd04de2
	; ptr 0x02144A3C
	ldr      r3, [pc, #0xad0]         ; 020EEB44 d03a9fe5
	movs     sl, r1                   ; 020EEB48 01a0b0e1
	ldrh     fp, [r3]                 ; 020EEB4C b0b0d3e1
	ldrh     r7, [r3, #2]             ; 020EEB50 b270d3e1
	ldrh     r6, [r3, #4]             ; 020EEB54 b460d3e1
	ldrh     r5, [r3, #6]             ; 020EEB58 b650d3e1
	ldrh     r4, [r3, #8]             ; 020EEB5C b840d3e1
	ldrh     r1, [r3, #0xa]           ; 020EEB60 ba10d3e1
	strh     fp, [sp, #0x50]          ; 020EEB64 b0b5cde1
	strh     r5, [sp, #0x56]          ; 020EEB68 b655cde1
	strh     r4, [sp, #0x58]          ; 020EEB6C b845cde1
	mov      sb, r0                   ; 020EEB70 0090a0e1
	mov      r8, r2                   ; 020EEB74 0280a0e1
	strh     r7, [sp, #0x52]          ; 020EEB78 b275cde1
	strh     r6, [sp, #0x54]          ; 020EEB7C b465cde1
	strh     r1, [sp, #0x5a]          ; 020EEB80 ba15cde1
	mov      r5, #0x10                ; 020EEB84 1050a0e3
	mov      fp, #8                   ; 020EEB88 08b0a0e3
	mov      r4, #1                   ; 020EEB8C 0140a0e3
	addmi    sp, sp, #0x5c            ; 020EEB90 5cd08d42
	popmi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EEB94 f08fbd48
	cmp      sl, #5                   ; 020EEB98 05005ae3
	addge    sp, sp, #0x5c            ; 020EEB9C 5cd08da2
	popge    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EEBA0 f08fbda8
	ldr      r0, [sb, #0xac]          ; 020EEBA4 ac0099e5
	lsl      r6, sl, #4               ; 020EEBA8 0a62a0e1
	add      r0, r0, sl               ; 020EEBAC 0a0080e0
	ldrb     r0, [r0, #0x12]          ; 020EEBB0 1200d0e5
	mov      r7, #0                   ; 020EEBB4 0070a0e3
	cmp      r0, #1                   ; 020EEBB8 010050e3
	bne      .loc_020EECC0            ; 020EEBBC 3f00001a
	add      r0, sb, #0x5c            ; 020EEBC0 5c0089e2
	mov      r1, #9                   ; 020EEBC4 0910a0e3
	bl       Sub_02089268             ; 020EEBC8 a669feeb
	ldr      r0, [sb, #0x58]          ; 020EEBCC 580099e5
	mov      r1, r5                   ; 020EEBD0 0510a0e1
	bl       MsgGetString             ; 020EEBD4 24dbfeeb
	sub      sl, r5, #0x11            ; 020EEBD8 11a045e2
	str      sl, [sp]                 ; 020EEBDC 00a08de5
	str      r0, [sp, #4]             ; 020EEBE0 04008de5
	add      r0, sb, #0x5c            ; 020EEBE4 5c0089e2
	mov      r1, r7                   ; 020EEBE8 0710a0e1
	mov      r2, r6                   ; 020EEBEC 0620a0e1
	mov      r3, r7                   ; 020EEBF0 0730a0e1
	bl       CanvasDrawText           ; 020EEBF4 a069feeb
	add      r0, sb, #0x5c            ; 020EEBF8 5c0089e2
	bl       CanvasUpload             ; 020EEBFC a869feeb
	add      r0, sb, #0x5c            ; 020EEC00 5c0089e2
	mov      r1, r4                   ; 020EEC04 0410a0e1
	bl       Sub_02089268             ; 020EEC08 9669feeb
	ldrsh    r3, [r8, #0xa]           ; 020EEC0C fa30d8e1
	; ptr 0x0215B02C
	ldr      r2, [pc, #0xa08]         ; 020EEC10 082a9fe5
	add      r0, sb, #0xb0            ; 020EEC14 b00089e2
	mov      r1, fp                   ; 020EEC18 0b10a0e1
	bl       Sub_0201B7F0             ; 020EEC1C f3b2fceb
	mov      r0, r4                   ; 020EEC20 0400a0e1
	add      r1, sb, #0xb0            ; 020EEC24 b01089e2
	add      r2, sb, #0xb8            ; 020EEC28 b82089e2
	mov      r3, r5                   ; 020EEC2C 0530a0e1
	bl       Sub_020E9B74             ; 020EEC30 cfebffeb
	str      sl, [sp]                 ; 020EEC34 00a08de5
	add      r0, sb, #0xb8            ; 020EEC38 b80089e2
	str      r0, [sp, #4]             ; 020EEC3C 04008de5
	add      r0, sb, #0x5c            ; 020EEC40 5c0089e2
	mov      r1, #0x40                ; 020EEC44 4010a0e3
	mov      r2, r6                   ; 020EEC48 0620a0e1
	mov      r3, r7                   ; 020EEC4C 0730a0e1
	bl       CanvasDrawText           ; 020EEC50 8969feeb
	add      r0, sb, #0x5c            ; 020EEC54 5c0089e2
	bl       CanvasUpload             ; 020EEC58 9169feeb
	ldrsh    r3, [r8, #0x1e]          ; 020EEC5C fe31d8e1
	cmp      r3, #0                   ; 020EEC60 000053e3
	addle    sp, sp, #0x5c            ; 020EEC64 5cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EEC68 f08fbdd8
	; ptr 0x0215B030
	ldr      r2, [pc, #0x9b0]         ; 020EEC6C b0299fe5
	mov      r1, fp                   ; 020EEC70 0b10a0e1
	add      r0, sb, #0xb0            ; 020EEC74 b00089e2
	bl       Sub_0201B7F0             ; 020EEC78 dcb2fceb
	mov      r0, r4                   ; 020EEC7C 0400a0e1
	mov      r3, r5                   ; 020EEC80 0530a0e1
	add      r1, sb, #0xb0            ; 020EEC84 b01089e2
	add      r2, sb, #0xb8            ; 020EEC88 b82089e2
	bl       Sub_020E9B74             ; 020EEC8C b8ebffeb
	mov      r2, r6                   ; 020EEC90 0620a0e1
	mov      r3, r7                   ; 020EEC94 0730a0e1
	str      sl, [sp]                 ; 020EEC98 00a08de5
	add      r4, sb, #0xb8            ; 020EEC9C b84089e2
	add      r0, sb, #0x5c            ; 020EECA0 5c0089e2
	mov      r1, #0x58                ; 020EECA4 5810a0e3
	str      r4, [sp, #4]             ; 020EECA8 04408de5
	bl       CanvasDrawText           ; 020EECAC 7269feeb
	add      r0, sb, #0x5c            ; 020EECB0 5c0089e2
	bl       CanvasUpload             ; 020EECB4 7a69feeb
	add      sp, sp, #0x5c            ; 020EECB8 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EECBC f08fbde8
.loc_020EECC0:
	cmp      r0, #2                   ; 020EECC0 020050e3
	bne      .loc_020EEDCC            ; 020EECC4 4000001a
	add      r0, sb, #0x5c            ; 020EECC8 5c0089e2
	mov      r1, #9                   ; 020EECCC 0910a0e3
	bl       Sub_02089268             ; 020EECD0 6469feeb
	mov      sl, #0x11                ; 020EECD4 11a0a0e3
	ldr      r0, [sb, #0x58]          ; 020EECD8 580099e5
	mov      r1, sl                   ; 020EECDC 0a10a0e1
	bl       MsgGetString             ; 020EECE0 e1dafeeb
	sub      sl, sl, #0x12            ; 020EECE4 12a04ae2
	str      sl, [sp]                 ; 020EECE8 00a08de5
	str      r0, [sp, #4]             ; 020EECEC 04008de5
	add      r0, sb, #0x5c            ; 020EECF0 5c0089e2
	mov      r1, r7                   ; 020EECF4 0710a0e1
	mov      r2, r6                   ; 020EECF8 0620a0e1
	mov      r3, r7                   ; 020EECFC 0730a0e1
	bl       CanvasDrawText           ; 020EED00 5d69feeb
	add      r0, sb, #0x5c            ; 020EED04 5c0089e2
	bl       CanvasUpload             ; 020EED08 6569feeb
	add      r0, sb, #0x5c            ; 020EED0C 5c0089e2
	mov      r1, r4                   ; 020EED10 0410a0e1
	bl       Sub_02089268             ; 020EED14 5369feeb
	ldrsh    r3, [r8, #0xc]           ; 020EED18 fc30d8e1
	; ptr 0x0215B034
	ldr      r2, [pc, #0x904]         ; 020EED1C 04299fe5
	add      r0, sb, #0xb0            ; 020EED20 b00089e2
	mov      r1, fp                   ; 020EED24 0b10a0e1
	bl       Sub_0201B7F0             ; 020EED28 b0b2fceb
	mov      r0, r4                   ; 020EED2C 0400a0e1
	add      r1, sb, #0xb0            ; 020EED30 b01089e2
	add      r2, sb, #0xb8            ; 020EED34 b82089e2
	mov      r3, r5                   ; 020EED38 0530a0e1
	bl       Sub_020E9B74             ; 020EED3C 8cebffeb
	str      sl, [sp]                 ; 020EED40 00a08de5
	add      r0, sb, #0xb8            ; 020EED44 b80089e2
	str      r0, [sp, #4]             ; 020EED48 04008de5
	add      r0, sb, #0x5c            ; 020EED4C 5c0089e2
	mov      r1, #0x40                ; 020EED50 4010a0e3
	mov      r2, r6                   ; 020EED54 0620a0e1
	mov      r3, r7                   ; 020EED58 0730a0e1
	bl       CanvasDrawText           ; 020EED5C 4669feeb
	add      r0, sb, #0x5c            ; 020EED60 5c0089e2
	bl       CanvasUpload             ; 020EED64 4e69feeb
	ldrsh    r3, [r8, #0x20]          ; 020EED68 f032d8e1
	cmp      r3, #0                   ; 020EED6C 000053e3
	addle    sp, sp, #0x5c            ; 020EED70 5cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EED74 f08fbdd8
	; ptr 0x0215B038
	ldr      r2, [pc, #0x8ac]         ; 020EED78 ac289fe5
	mov      r1, fp                   ; 020EED7C 0b10a0e1
	add      r0, sb, #0xb0            ; 020EED80 b00089e2
	bl       Sub_0201B7F0             ; 020EED84 99b2fceb
	mov      r0, r4                   ; 020EED88 0400a0e1
	mov      r3, r5                   ; 020EED8C 0530a0e1
	add      r1, sb, #0xb0            ; 020EED90 b01089e2
	add      r2, sb, #0xb8            ; 020EED94 b82089e2
	bl       Sub_020E9B74             ; 020EED98 75ebffeb
	mov      r2, r6                   ; 020EED9C 0620a0e1
	mov      r3, r7                   ; 020EEDA0 0730a0e1
	str      sl, [sp]                 ; 020EEDA4 00a08de5
	add      r4, sb, #0xb8            ; 020EEDA8 b84089e2
	add      r0, sb, #0x5c            ; 020EEDAC 5c0089e2
	mov      r1, #0x58                ; 020EEDB0 5810a0e3
	str      r4, [sp, #4]             ; 020EEDB4 04408de5
	bl       CanvasDrawText           ; 020EEDB8 2f69feeb
	add      r0, sb, #0x5c            ; 020EEDBC 5c0089e2
	bl       CanvasUpload             ; 020EEDC0 3769feeb
	add      sp, sp, #0x5c            ; 020EEDC4 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EEDC8 f08fbde8
.loc_020EEDCC:
	cmp      r0, #3                   ; 020EEDCC 030050e3
	bne      .loc_020EEED8            ; 020EEDD0 4000001a
	add      r0, sb, #0x5c            ; 020EEDD4 5c0089e2
	mov      r1, #9                   ; 020EEDD8 0910a0e3
	bl       Sub_02089268             ; 020EEDDC 2169feeb
	mov      sl, #0x12                ; 020EEDE0 12a0a0e3
	ldr      r0, [sb, #0x58]          ; 020EEDE4 580099e5
	mov      r1, sl                   ; 020EEDE8 0a10a0e1
	bl       MsgGetString             ; 020EEDEC 9edafeeb
	sub      sl, sl, #0x13            ; 020EEDF0 13a04ae2
	str      sl, [sp]                 ; 020EEDF4 00a08de5
	str      r0, [sp, #4]             ; 020EEDF8 04008de5
	add      r0, sb, #0x5c            ; 020EEDFC 5c0089e2
	mov      r1, r7                   ; 020EEE00 0710a0e1
	mov      r2, r6                   ; 020EEE04 0620a0e1
	mov      r3, r7                   ; 020EEE08 0730a0e1
	bl       CanvasDrawText           ; 020EEE0C 1a69feeb
	add      r0, sb, #0x5c            ; 020EEE10 5c0089e2
	bl       CanvasUpload             ; 020EEE14 2269feeb
	add      r0, sb, #0x5c            ; 020EEE18 5c0089e2
	mov      r1, r4                   ; 020EEE1C 0410a0e1
	bl       Sub_02089268             ; 020EEE20 1069feeb
	ldrsh    r3, [r8, #0xe]           ; 020EEE24 fe30d8e1
	; ptr 0x0215B03C
	ldr      r2, [pc, #0x800]         ; 020EEE28 00289fe5
	add      r0, sb, #0xb0            ; 020EEE2C b00089e2
	mov      r1, fp                   ; 020EEE30 0b10a0e1
	bl       Sub_0201B7F0             ; 020EEE34 6db2fceb
	mov      r0, r4                   ; 020EEE38 0400a0e1
	add      r1, sb, #0xb0            ; 020EEE3C b01089e2
	add      r2, sb, #0xb8            ; 020EEE40 b82089e2
	mov      r3, r5                   ; 020EEE44 0530a0e1
	bl       Sub_020E9B74             ; 020EEE48 49ebffeb
	str      sl, [sp]                 ; 020EEE4C 00a08de5
	add      r0, sb, #0xb8            ; 020EEE50 b80089e2
	str      r0, [sp, #4]             ; 020EEE54 04008de5
	add      r0, sb, #0x5c            ; 020EEE58 5c0089e2
	mov      r1, #0x40                ; 020EEE5C 4010a0e3
	mov      r2, r6                   ; 020EEE60 0620a0e1
	mov      r3, r7                   ; 020EEE64 0730a0e1
	bl       CanvasDrawText           ; 020EEE68 0369feeb
	add      r0, sb, #0x5c            ; 020EEE6C 5c0089e2
	bl       CanvasUpload             ; 020EEE70 0b69feeb
	ldrsh    r3, [r8, #0x22]          ; 020EEE74 f232d8e1
	cmp      r3, #0                   ; 020EEE78 000053e3
	addle    sp, sp, #0x5c            ; 020EEE7C 5cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EEE80 f08fbdd8
	; ptr 0x0215B040
	ldr      r2, [pc, #0x7a8]         ; 020EEE84 a8279fe5
	mov      r1, fp                   ; 020EEE88 0b10a0e1
	add      r0, sb, #0xb0            ; 020EEE8C b00089e2
	bl       Sub_0201B7F0             ; 020EEE90 56b2fceb
	mov      r0, r4                   ; 020EEE94 0400a0e1
	mov      r3, r5                   ; 020EEE98 0530a0e1
	add      r1, sb, #0xb0            ; 020EEE9C b01089e2
	add      r2, sb, #0xb8            ; 020EEEA0 b82089e2
	bl       Sub_020E9B74             ; 020EEEA4 32ebffeb
	mov      r2, r6                   ; 020EEEA8 0620a0e1
	mov      r3, r7                   ; 020EEEAC 0730a0e1
	str      sl, [sp]                 ; 020EEEB0 00a08de5
	add      r4, sb, #0xb8            ; 020EEEB4 b84089e2
	add      r0, sb, #0x5c            ; 020EEEB8 5c0089e2
	mov      r1, #0x58                ; 020EEEBC 5810a0e3
	str      r4, [sp, #4]             ; 020EEEC0 04408de5
	bl       CanvasDrawText           ; 020EEEC4 ec68feeb
	add      r0, sb, #0x5c            ; 020EEEC8 5c0089e2
	bl       CanvasUpload             ; 020EEECC f468feeb
	add      sp, sp, #0x5c            ; 020EEED0 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EEED4 f08fbde8
.loc_020EEED8:
	cmp      r0, #4                   ; 020EEED8 040050e3
	bne      .loc_020EEFA4            ; 020EEEDC 3000001a
	add      r0, sb, #0x5c            ; 020EEEE0 5c0089e2
	mov      r1, #9                   ; 020EEEE4 0910a0e3
	bl       Sub_02089268             ; 020EEEE8 de68feeb
	mov      r4, #0x13                ; 020EEEEC 1340a0e3
	ldr      r0, [sb, #0x58]          ; 020EEEF0 580099e5
	mov      r1, r4                   ; 020EEEF4 0410a0e1
	bl       MsgGetString             ; 020EEEF8 5bdafeeb
	sub      r1, r4, #0x14            ; 020EEEFC 141044e2
	str      r1, [sp]                 ; 020EEF00 00108de5
	str      r0, [sp, #4]             ; 020EEF04 04008de5
	mov      r1, r7                   ; 020EEF08 0710a0e1
	mov      r3, r7                   ; 020EEF0C 0730a0e1
	add      r0, sb, #0x5c            ; 020EEF10 5c0089e2
	mov      r2, r6                   ; 020EEF14 0620a0e1
	bl       CanvasDrawText           ; 020EEF18 d768feeb
	add      r0, sb, #0x5c            ; 020EEF1C 5c0089e2
	bl       CanvasUpload             ; 020EEF20 df68feeb
	add      r0, sb, #0x5c            ; 020EEF24 5c0089e2
	mov      r1, #1                   ; 020EEF28 0110a0e3
	bl       Sub_02089268             ; 020EEF2C cd68feeb
	ldrsh    r3, [r8, #0x12]          ; 020EEF30 f231d8e1
	ldrsh    r4, [r8, #0x14]          ; 020EEF34 f441d8e1
	cmp      r3, #0                   ; 020EEF38 000053e3
	blt      .loc_020EEF48            ; 020EEF3C 010000ba
	; string "%3d/%3d"
	ldr      r2, [pc, #0x6f0]         ; 020EEF40 f0269fe5
	b        .loc_020EEF4C            ; 020EEF44 000000ea
.loc_020EEF48:
	; string "---/---"
	ldr      r2, [pc, #0x6ec]         ; 020EEF48 ec269fe5
.loc_020EEF4C:
	add      r0, sb, #0xb0            ; 020EEF4C b00089e2
	mov      r1, fp                   ; 020EEF50 0b10a0e1
	str      r4, [sp]                 ; 020EEF54 00408de5
	bl       Sub_0201B7F0             ; 020EEF58 24b2fceb
	mov      r3, r5                   ; 020EEF5C 0530a0e1
	add      r1, sb, #0xb0            ; 020EEF60 b01089e2
	add      r2, sb, #0xb8            ; 020EEF64 b82089e2
	mov      r0, #1                   ; 020EEF68 0100a0e3
	bl       Sub_020E9B74             ; 020EEF6C 00ebffeb
	sub      r0, r5, #0x11            ; 020EEF70 110045e2
	str      r0, [sp]                 ; 020EEF74 00008de5
	add      r4, sb, #0xb8            ; 020EEF78 b84089e2
	mov      r2, r6                   ; 020EEF7C 0620a0e1
	add      r0, sb, #0x5c            ; 020EEF80 5c0089e2
	mov      r1, #0x40                ; 020EEF84 4010a0e3
	mov      r3, #0                   ; 020EEF88 0030a0e3
	str      r4, [sp, #4]             ; 020EEF8C 04408de5
	bl       CanvasDrawText           ; 020EEF90 b968feeb
	add      r0, sb, #0x5c            ; 020EEF94 5c0089e2
	bl       CanvasUpload             ; 020EEF98 c168feeb
	add      sp, sp, #0x5c            ; 020EEF9C 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EEFA0 f08fbde8
.loc_020EEFA4:
	cmp      r0, #5                   ; 020EEFA4 050050e3
	bne      .loc_020EF054            ; 020EEFA8 2900001a
	add      r0, sb, #0x5c            ; 020EEFAC 5c0089e2
	mov      r1, #9                   ; 020EEFB0 0910a0e3
	bl       Sub_02089268             ; 020EEFB4 ab68feeb
	mov      r5, #0x14                ; 020EEFB8 1450a0e3
	ldr      r0, [sb, #0x58]          ; 020EEFBC 580099e5
	mov      r1, r5                   ; 020EEFC0 0510a0e1
	bl       MsgGetString             ; 020EEFC4 28dafeeb
	sub      r5, r5, #0x15            ; 020EEFC8 155045e2
	str      r5, [sp]                 ; 020EEFCC 00508de5
	str      r0, [sp, #4]             ; 020EEFD0 04008de5
	add      r0, sb, #0x5c            ; 020EEFD4 5c0089e2
	mov      r1, r7                   ; 020EEFD8 0710a0e1
	mov      r2, r6                   ; 020EEFDC 0620a0e1
	mov      r3, r7                   ; 020EEFE0 0730a0e1
	bl       CanvasDrawText           ; 020EEFE4 a468feeb
	add      r0, sb, #0x5c            ; 020EEFE8 5c0089e2
	bl       CanvasUpload             ; 020EEFEC ac68feeb
	add      r0, sb, #0x5c            ; 020EEFF0 5c0089e2
	mov      r1, r4                   ; 020EEFF4 0410a0e1
	bl       Sub_02089268             ; 020EEFF8 9a68feeb
	ldrsh    r3, [r8]                 ; 020EEFFC f030d8e1
	; ptr 0x0215B054
	ldr      r2, [pc, #0x638]         ; 020EF000 38269fe5
	add      r0, sb, #0xb0            ; 020EF004 b00089e2
	mov      r1, fp                   ; 020EF008 0b10a0e1
	bl       Sub_0201B7F0             ; 020EF00C f7b1fceb
	mov      r0, r4                   ; 020EF010 0400a0e1
	add      r1, sb, #0xb0            ; 020EF014 b01089e2
	add      r2, sb, #0xb8            ; 020EF018 b82089e2
	mov      r3, #0x10                ; 020EF01C 1030a0e3
	bl       Sub_020E9B74             ; 020EF020 d3eaffeb
	str      r5, [sp]                 ; 020EF024 00508de5
	add      r0, sb, #0xb8            ; 020EF028 b80089e2
	str      r0, [sp, #4]             ; 020EF02C 04008de5
	mov      r2, r6                   ; 020EF030 0620a0e1
	mov      r3, r7                   ; 020EF034 0730a0e1
	add      r0, sb, #0x5c            ; 020EF038 5c0089e2
	mov      r1, #0x40                ; 020EF03C 4010a0e3
	bl       CanvasDrawText           ; 020EF040 8d68feeb
	add      r0, sb, #0x5c            ; 020EF044 5c0089e2
	bl       CanvasUpload             ; 020EF048 9568feeb
	add      sp, sp, #0x5c            ; 020EF04C 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF050 f08fbde8
.loc_020EF054:
	cmp      r0, #6                   ; 020EF054 060050e3
	bne      .loc_020EF118            ; 020EF058 2e00001a
	add      r0, sb, #0x5c            ; 020EF05C 5c0089e2
	mov      r1, #9                   ; 020EF060 0910a0e3
	bl       Sub_02089268             ; 020EF064 7f68feeb
	mov      r4, #0x15                ; 020EF068 1540a0e3
	ldr      r0, [sb, #0x58]          ; 020EF06C 580099e5
	mov      r1, r4                   ; 020EF070 0410a0e1
	bl       MsgGetString             ; 020EF074 fcd9feeb
	sub      r1, r4, #0x16            ; 020EF078 161044e2
	str      r1, [sp]                 ; 020EF07C 00108de5
	str      r0, [sp, #4]             ; 020EF080 04008de5
	mov      r1, r7                   ; 020EF084 0710a0e1
	mov      r3, r7                   ; 020EF088 0730a0e1
	add      r0, sb, #0x5c            ; 020EF08C 5c0089e2
	mov      r2, r6                   ; 020EF090 0620a0e1
	bl       CanvasDrawText           ; 020EF094 7868feeb
	add      r0, sb, #0x5c            ; 020EF098 5c0089e2
	bl       CanvasUpload             ; 020EF09C 8068feeb
	add      r0, sb, #0x5c            ; 020EF0A0 5c0089e2
	mov      r1, #1                   ; 020EF0A4 0110a0e3
	bl       Sub_02089268             ; 020EF0A8 6e68feeb
	ldrsh    r3, [r8, #0x10]          ; 020EF0AC f031d8e1
	cmp      r3, #0                   ; 020EF0B0 000053e3
	ble      .loc_020EF0C0            ; 020EF0B4 010000da
	; ptr 0x0215B058
	ldr      r2, [pc, #0x584]         ; 020EF0B8 84259fe5
	b        .loc_020EF0C4            ; 020EF0BC 000000ea
.loc_020EF0C0:
	; ptr 0x0215B05C
	ldr      r2, [pc, #0x580]         ; 020EF0C0 80259fe5
.loc_020EF0C4:
	add      r0, sb, #0xb0            ; 020EF0C4 b00089e2
	mov      r1, fp                   ; 020EF0C8 0b10a0e1
	bl       Sub_0201B7F0             ; 020EF0CC c7b1fceb
	mov      r3, r5                   ; 020EF0D0 0530a0e1
	add      r1, sb, #0xb0            ; 020EF0D4 b01089e2
	add      r2, sb, #0xb8            ; 020EF0D8 b82089e2
	mov      r0, #3                   ; 020EF0DC 0300a0e3
	bl       Sub_020E9B74             ; 020EF0E0 a3eaffeb
	sub      r0, r5, #0x11            ; 020EF0E4 110045e2
	str      r0, [sp]                 ; 020EF0E8 00008de5
	add      r4, sb, #0xb8            ; 020EF0EC b84089e2
	mov      r2, r6                   ; 020EF0F0 0620a0e1
	add      r0, sb, #0x5c            ; 020EF0F4 5c0089e2
	mov      r1, #0x40                ; 020EF0F8 4010a0e3
	mov      r3, #0                   ; 020EF0FC 0030a0e3
	str      r4, [sp, #4]             ; 020EF100 04408de5
	bl       CanvasDrawText           ; 020EF104 5c68feeb
	add      r0, sb, #0x5c            ; 020EF108 5c0089e2
	bl       CanvasUpload             ; 020EF10C 6468feeb
	add      sp, sp, #0x5c            ; 020EF110 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF114 f08fbde8
.loc_020EF118:
	cmp      r0, #7                   ; 020EF118 070050e3
	bne      .loc_020EF2A8            ; 020EF11C 6100001a
	add      r0, sb, #0x5c            ; 020EF120 5c0089e2
	mov      r1, #9                   ; 020EF124 0910a0e3
	bl       Sub_02089268             ; 020EF128 4e68feeb
	mov      r5, #0x19                ; 020EF12C 1950a0e3
	ldr      r0, [sb, #0x58]          ; 020EF130 580099e5
	mov      r1, r5                   ; 020EF134 0510a0e1
	bl       MsgGetString             ; 020EF138 cbd9feeb
	sub      r1, r5, #0x1a            ; 020EF13C 1a1045e2
	str      r1, [sp]                 ; 020EF140 00108de5
	str      r0, [sp, #4]             ; 020EF144 04008de5
	add      r0, sb, #0x5c            ; 020EF148 5c0089e2
	mov      r1, r7                   ; 020EF14C 0710a0e1
	mov      r2, r6                   ; 020EF150 0620a0e1
	mov      r3, r7                   ; 020EF154 0730a0e1
	bl       CanvasDrawText           ; 020EF158 4768feeb
	add      r0, sb, #0x5c            ; 020EF15C 5c0089e2
	bl       CanvasUpload             ; 020EF160 4f68feeb
	add      r0, sb, #0x5c            ; 020EF164 5c0089e2
	mov      r1, r4                   ; 020EF168 0410a0e1
	add      r5, r7, #0x40            ; 020EF16C 405087e2
	bl       Sub_02089268             ; 020EF170 3c68feeb
	mov      r0, #0x61                ; 020EF174 6100a0e3
	str      r0, [sp, #0x2c]          ; 020EF178 2c008de5
	ldr      r0, [sb, #0xac]          ; 020EF17C ac0099e5
	ldrsb    r1, [r8, #0x16]          ; 020EF180 d611d8e1
	ldrb     r2, [r0, #0xf]           ; 020EF184 0f20d0e5
	cmp      r1, #0                   ; 020EF188 000051e3
	strb     r2, [sp, #0x44]          ; 020EF18C 4420cde5
	ldrb     r2, [r0, #0xe]           ; 020EF190 0e20d0e5
	strb     r2, [sp, #0x45]          ; 020EF194 4520cde5
	blt      .loc_020EF214            ; 020EF198 1d0000ba
	cmp      r1, #5                   ; 020EF19C 050051e3
	bgt      .loc_020EF214            ; 020EF1A0 1b0000ca
	ldrsh    r1, [r0, #8]             ; 020EF1A4 f810d0e1
	ldrsb    r2, [r8, #0x16]          ; 020EF1A8 d621d8e1
	lsl      r1, r1, #3               ; 020EF1AC 8111a0e1
	add      r1, r1, #0x10            ; 020EF1B0 101081e2
	add      r1, r5, r1               ; 020EF1B4 011085e0
	str      r1, [sp, #0x30]          ; 020EF1B8 30108de5
	ldrsh    r1, [r0, #0xa]           ; 020EF1BC fa10d0e1
	lsl      r3, r2, #1               ; 020EF1C0 8230a0e1
	lsl      r1, r1, #3               ; 020EF1C4 8111a0e1
	add      r1, r1, #0x38            ; 020EF1C8 381081e2
	add      r1, r6, r1               ; 020EF1CC 011086e0
	str      r1, [sp, #0x34]          ; 020EF1D0 34108de5
	ldr      r1, [r0]                 ; 020EF1D4 001090e5
	cmp      r1, #0                   ; 020EF1D8 000051e3
	add      r1, sp, #0x2c            ; 020EF1DC 2c108de2
	str      r1, [sp]                 ; 020EF1E0 00108de5
	ldrb     r0, [r0, #0xd]           ; 020EF1E4 0d00d0e5
	add      r1, sp, #0x50            ; 020EF1E8 50108de2
	movne    r7, r4                   ; 020EF1EC 0470a011
	add      r2, r0, #4               ; 020EF1F0 042080e2
	ldrsh    r0, [r1, r3]             ; 020EF1F4 f30091e1
	mov      r1, r7                   ; 020EF1F8 0710a0e1
	and      r2, r2, #0xff            ; 020EF1FC ff2002e2
	mov      r3, #0                   ; 020EF200 0030a0e3
	bl       ObjCreate                ; 020EF204 e855feeb
	add      r1, sb, sl, lsl #3       ; 020EF208 8a1189e0
	str      r0, [r1, #0x30]          ; 020EF20C 300081e5
	add      r5, r5, #0x10            ; 020EF210 105085e2
.loc_020EF214:
	ldrsb    r0, [r8, #0x17]          ; 020EF214 d701d8e1
	cmp      r0, #0                   ; 020EF218 000050e3
	addlt    sp, sp, #0x5c            ; 020EF21C 5cd08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF220 f08fbdb8
	cmp      r0, #5                   ; 020EF224 050050e3
	addgt    sp, sp, #0x5c            ; 020EF228 5cd08dc2
	popgt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF22C f08fbdc8
	ldr      r0, [sb, #0xac]          ; 020EF230 ac0099e5
	ldrsb    r2, [r8, #0x17]          ; 020EF234 d721d8e1
	ldrsh    r1, [r0, #8]             ; 020EF238 f810d0e1
	add      r3, sp, #0x2c            ; 020EF23C 2c308de2
	lsl      r4, r2, #1               ; 020EF240 8240a0e1
	lsl      r1, r1, #3               ; 020EF244 8111a0e1
	add      r1, r1, #0x10            ; 020EF248 101081e2
	add      r1, r5, r1               ; 020EF24C 011085e0
	str      r1, [sp, #0x30]          ; 020EF250 30108de5
	ldrsh    r1, [r0, #0xa]           ; 020EF254 fa10d0e1
	lsl      r1, r1, #3               ; 020EF258 8111a0e1
	add      r1, r1, #0x38            ; 020EF25C 381081e2
	add      r1, r6, r1               ; 020EF260 011086e0
	str      r1, [sp, #0x34]          ; 020EF264 34108de5
	ldr      r1, [r0]                 ; 020EF268 001090e5
	str      r3, [sp]                 ; 020EF26C 00308de5
	ldrb     r0, [r0, #0xd]           ; 020EF270 0d00d0e5
	add      r3, sp, #0x50            ; 020EF274 50308de2
	cmp      r1, #0                   ; 020EF278 000051e3
	add      r2, r0, #4               ; 020EF27C 042080e2
	ldrsh    r0, [r3, r4]             ; 020EF280 f40093e1
	moveq    r1, #0                   ; 020EF284 0010a003
	movne    r1, #1                   ; 020EF288 0110a013
	and      r2, r2, #0xff            ; 020EF28C ff2002e2
	mov      r3, #0                   ; 020EF290 0030a0e3
	bl       ObjCreate                ; 020EF294 c455feeb
	add      r1, sb, sl, lsl #3       ; 020EF298 8a1189e0
	str      r0, [r1, #0x34]          ; 020EF29C 340081e5
	add      sp, sp, #0x5c            ; 020EF2A0 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF2A4 f08fbde8
.loc_020EF2A8:
	cmp      r0, #8                   ; 020EF2A8 080050e3
	bne      .loc_020EF438            ; 020EF2AC 6100001a
	add      r0, sb, #0x5c            ; 020EF2B0 5c0089e2
	mov      r1, #9                   ; 020EF2B4 0910a0e3
	bl       Sub_02089268             ; 020EF2B8 ea67feeb
	mov      r5, #0x1a                ; 020EF2BC 1a50a0e3
	ldr      r0, [sb, #0x58]          ; 020EF2C0 580099e5
	mov      r1, r5                   ; 020EF2C4 0510a0e1
	bl       MsgGetString             ; 020EF2C8 67d9feeb
	sub      r1, r5, #0x1b            ; 020EF2CC 1b1045e2
	str      r1, [sp]                 ; 020EF2D0 00108de5
	str      r0, [sp, #4]             ; 020EF2D4 04008de5
	add      r0, sb, #0x5c            ; 020EF2D8 5c0089e2
	mov      r1, r7                   ; 020EF2DC 0710a0e1
	mov      r2, r6                   ; 020EF2E0 0620a0e1
	mov      r3, r7                   ; 020EF2E4 0730a0e1
	bl       CanvasDrawText           ; 020EF2E8 e367feeb
	add      r0, sb, #0x5c            ; 020EF2EC 5c0089e2
	bl       CanvasUpload             ; 020EF2F0 eb67feeb
	add      r0, sb, #0x5c            ; 020EF2F4 5c0089e2
	mov      r1, r4                   ; 020EF2F8 0410a0e1
	add      r5, r7, #0x40            ; 020EF2FC 405087e2
	bl       Sub_02089268             ; 020EF300 d867feeb
	mov      r0, #0x61                ; 020EF304 6100a0e3
	str      r0, [sp, #8]             ; 020EF308 08008de5
	ldr      r0, [sb, #0xac]          ; 020EF30C ac0099e5
	ldrsb    r1, [r8, #0x18]          ; 020EF310 d811d8e1
	ldrb     r2, [r0, #0xf]           ; 020EF314 0f20d0e5
	cmp      r1, #0                   ; 020EF318 000051e3
	strb     r2, [sp, #0x20]          ; 020EF31C 2020cde5
	ldrb     r2, [r0, #0xe]           ; 020EF320 0e20d0e5
	strb     r2, [sp, #0x21]          ; 020EF324 2120cde5
	blt      .loc_020EF3A4            ; 020EF328 1d0000ba
	cmp      r1, #5                   ; 020EF32C 050051e3
	bgt      .loc_020EF3A4            ; 020EF330 1b0000ca
	ldrsh    r1, [r0, #8]             ; 020EF334 f810d0e1
	ldrsb    r2, [r8, #0x18]          ; 020EF338 d821d8e1
	lsl      r1, r1, #3               ; 020EF33C 8111a0e1
	add      r1, r1, #0x10            ; 020EF340 101081e2
	add      r1, r5, r1               ; 020EF344 011085e0
	str      r1, [sp, #0xc]           ; 020EF348 0c108de5
	ldrsh    r1, [r0, #0xa]           ; 020EF34C fa10d0e1
	lsl      r3, r2, #1               ; 020EF350 8230a0e1
	lsl      r1, r1, #3               ; 020EF354 8111a0e1
	add      r1, r1, #0x38            ; 020EF358 381081e2
	add      r1, r6, r1               ; 020EF35C 011086e0
	str      r1, [sp, #0x10]          ; 020EF360 10108de5
	ldr      r1, [r0]                 ; 020EF364 001090e5
	cmp      r1, #0                   ; 020EF368 000051e3
	add      r1, sp, #8               ; 020EF36C 08108de2
	str      r1, [sp]                 ; 020EF370 00108de5
	ldrb     r0, [r0, #0xd]           ; 020EF374 0d00d0e5
	add      r1, sp, #0x50            ; 020EF378 50108de2
	movne    r7, r4                   ; 020EF37C 0470a011
	add      r2, r0, #4               ; 020EF380 042080e2
	ldrsh    r0, [r1, r3]             ; 020EF384 f30091e1
	mov      r1, r7                   ; 020EF388 0710a0e1
	and      r2, r2, #0xff            ; 020EF38C ff2002e2
	mov      r3, #0                   ; 020EF390 0030a0e3
	bl       ObjCreate                ; 020EF394 8455feeb
	add      r1, sb, sl, lsl #3       ; 020EF398 8a1189e0
	str      r0, [r1, #0x30]          ; 020EF39C 300081e5
	add      r5, r5, #0x10            ; 020EF3A0 105085e2
.loc_020EF3A4:
	ldrsb    r0, [r8, #0x19]          ; 020EF3A4 d901d8e1
	cmp      r0, #0                   ; 020EF3A8 000050e3
	addlt    sp, sp, #0x5c            ; 020EF3AC 5cd08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF3B0 f08fbdb8
	cmp      r0, #5                   ; 020EF3B4 050050e3
	addgt    sp, sp, #0x5c            ; 020EF3B8 5cd08dc2
	popgt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF3BC f08fbdc8
	ldr      r0, [sb, #0xac]          ; 020EF3C0 ac0099e5
	ldrsb    r2, [r8, #0x19]          ; 020EF3C4 d921d8e1
	ldrsh    r1, [r0, #8]             ; 020EF3C8 f810d0e1
	add      r3, sp, #8               ; 020EF3CC 08308de2
	lsl      r4, r2, #1               ; 020EF3D0 8240a0e1
	lsl      r1, r1, #3               ; 020EF3D4 8111a0e1
	add      r1, r1, #0x10            ; 020EF3D8 101081e2
	add      r1, r5, r1               ; 020EF3DC 011085e0
	str      r1, [sp, #0xc]           ; 020EF3E0 0c108de5
	ldrsh    r1, [r0, #0xa]           ; 020EF3E4 fa10d0e1
	lsl      r1, r1, #3               ; 020EF3E8 8111a0e1
	add      r1, r1, #0x38            ; 020EF3EC 381081e2
	add      r1, r6, r1               ; 020EF3F0 011086e0
	str      r1, [sp, #0x10]          ; 020EF3F4 10108de5
	ldr      r1, [r0]                 ; 020EF3F8 001090e5
	str      r3, [sp]                 ; 020EF3FC 00308de5
	ldrb     r0, [r0, #0xd]           ; 020EF400 0d00d0e5
	add      r3, sp, #0x50            ; 020EF404 50308de2
	cmp      r1, #0                   ; 020EF408 000051e3
	add      r2, r0, #4               ; 020EF40C 042080e2
	ldrsh    r0, [r3, r4]             ; 020EF410 f40093e1
	moveq    r1, #0                   ; 020EF414 0010a003
	movne    r1, #1                   ; 020EF418 0110a013
	and      r2, r2, #0xff            ; 020EF41C ff2002e2
	mov      r3, #0                   ; 020EF420 0030a0e3
	bl       ObjCreate                ; 020EF424 6055feeb
	add      r1, sb, sl, lsl #3       ; 020EF428 8a1189e0
	str      r0, [r1, #0x34]          ; 020EF42C 340081e5
	add      sp, sp, #0x5c            ; 020EF430 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF434 f08fbde8
.loc_020EF438:
	cmp      r0, #9                   ; 020EF438 090050e3
	bne      .loc_020EF4CC            ; 020EF43C 2200001a
	add      r0, sb, #0x5c            ; 020EF440 5c0089e2
	mov      r1, #9                   ; 020EF444 0910a0e3
	bl       Sub_02089268             ; 020EF448 8667feeb
	mov      r4, #0x18                ; 020EF44C 1840a0e3
	ldr      r0, [sb, #0x58]          ; 020EF450 580099e5
	mov      r1, r4                   ; 020EF454 0410a0e1
	bl       MsgGetString             ; 020EF458 03d9feeb
	sub      r4, r4, #0x19            ; 020EF45C 194044e2
	str      r4, [sp]                 ; 020EF460 00408de5
	str      r0, [sp, #4]             ; 020EF464 04008de5
	mov      r1, r7                   ; 020EF468 0710a0e1
	add      r0, sb, #0x5c            ; 020EF46C 5c0089e2
	mov      r2, r6                   ; 020EF470 0620a0e1
	mov      r3, r7                   ; 020EF474 0730a0e1
	bl       CanvasDrawText           ; 020EF478 7f67feeb
	add      r0, sb, #0x5c            ; 020EF47C 5c0089e2
	bl       CanvasUpload             ; 020EF480 8767feeb
	add      r0, sb, #0x5c            ; 020EF484 5c0089e2
	mov      r1, #1                   ; 020EF488 0110a0e3
	bl       Sub_02089268             ; 020EF48C 7567feeb
	ldrsb    r1, [r8, #0x1a]          ; 020EF490 da11d8e1
	mov      r0, #4                   ; 020EF494 0400a0e3
	bl       Memcpy_021060B8          ; 020EF498 065b00eb
	bl       MsgGetStringBank7        ; 020EF49C f45b00eb
	str      r4, [sp]                 ; 020EF4A0 00408de5
	str      r0, [sp, #4]             ; 020EF4A4 04008de5
	mov      r2, r6                   ; 020EF4A8 0620a0e1
	mov      r3, r7                   ; 020EF4AC 0730a0e1
	add      r0, sb, #0x5c            ; 020EF4B0 5c0089e2
	mov      r1, #0x40                ; 020EF4B4 4010a0e3
	bl       CanvasDrawText           ; 020EF4B8 6f67feeb
	add      r0, sb, #0x5c            ; 020EF4BC 5c0089e2
	bl       CanvasUpload             ; 020EF4C0 7767feeb
	add      sp, sp, #0x5c            ; 020EF4C4 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF4C8 f08fbde8
.loc_020EF4CC:
	cmp      r0, #0xa                 ; 020EF4CC 0a0050e3
	bne      .loc_020EF584            ; 020EF4D0 2b00001a
	add      r0, sb, #0x5c            ; 020EF4D4 5c0089e2
	mov      r1, #9                   ; 020EF4D8 0910a0e3
	bl       Sub_02089268             ; 020EF4DC 6167feeb
	mov      r5, #0x16                ; 020EF4E0 1650a0e3
	ldr      r0, [sb, #0x58]          ; 020EF4E4 580099e5
	mov      r1, r5                   ; 020EF4E8 0510a0e1
	bl       MsgGetString             ; 020EF4EC ded8feeb
	sub      r5, r5, #0x17            ; 020EF4F0 175045e2
	str      r5, [sp]                 ; 020EF4F4 00508de5
	str      r0, [sp, #4]             ; 020EF4F8 04008de5
	add      r0, sb, #0x5c            ; 020EF4FC 5c0089e2
	mov      r1, r7                   ; 020EF500 0710a0e1
	mov      r2, r6                   ; 020EF504 0620a0e1
	mov      r3, r7                   ; 020EF508 0730a0e1
	bl       CanvasDrawText           ; 020EF50C 5a67feeb
	add      r0, sb, #0x5c            ; 020EF510 5c0089e2
	bl       CanvasUpload             ; 020EF514 6267feeb
	add      r0, sb, #0x5c            ; 020EF518 5c0089e2
	mov      r1, r4                   ; 020EF51C 0410a0e1
	bl       Sub_02089268             ; 020EF520 5067feeb
	ldrsb    r1, [r8, #0x1b]          ; 020EF524 db11d8e1
	mov      r3, r4                   ; 020EF528 0430a0e1
	str      r7, [sp]                 ; 020EF52C 00708de5
	mov      r0, r7                   ; 020EF530 0700a0e1
	asr      r2, r1, #0x1f            ; 020EF534 c12fa0e1
	bl       Sub_020A5168             ; 020EF538 0ad7feeb
	ldr      r0, [sb, #0x58]          ; 020EF53C 580099e5
	mov      r1, #0x2b                ; 020EF540 2b10a0e3
	bl       MsgGetString             ; 020EF544 c8d8feeb
	add      r1, sb, #0xb8            ; 020EF548 b81089e2
	mov      r2, fp                   ; 020EF54C 0b20a0e1
	bl       MsgExpandEscapes         ; 020EF550 fad4feeb
	str      r5, [sp]                 ; 020EF554 00508de5
	add      r0, sb, #0xb8            ; 020EF558 b80089e2
	str      r0, [sp, #4]             ; 020EF55C 04008de5
	mov      r2, r6                   ; 020EF560 0620a0e1
	mov      r3, r7                   ; 020EF564 0730a0e1
	add      r0, sb, #0x5c            ; 020EF568 5c0089e2
	mov      r1, #0x40                ; 020EF56C 4010a0e3
	bl       CanvasDrawText           ; 020EF570 4167feeb
	add      r0, sb, #0x5c            ; 020EF574 5c0089e2
	bl       CanvasUpload             ; 020EF578 4967feeb
	add      sp, sp, #0x5c            ; 020EF57C 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF580 f08fbde8
.loc_020EF584:
	cmp      r0, #0xb                 ; 020EF584 0b0050e3
	addne    sp, sp, #0x5c            ; 020EF588 5cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF58C f08fbd18
	add      r0, sb, #0x5c            ; 020EF590 5c0089e2
	mov      r1, #9                   ; 020EF594 0910a0e3
	bl       Sub_02089268             ; 020EF598 3267feeb
	mov      r5, #0x17                ; 020EF59C 1750a0e3
	ldr      r0, [sb, #0x58]          ; 020EF5A0 580099e5
	mov      r1, r5                   ; 020EF5A4 0510a0e1
	bl       MsgGetString             ; 020EF5A8 afd8feeb
	sub      r5, r5, #0x18            ; 020EF5AC 185045e2
	str      r5, [sp]                 ; 020EF5B0 00508de5
	str      r0, [sp, #4]             ; 020EF5B4 04008de5
	add      r0, sb, #0x5c            ; 020EF5B8 5c0089e2
	mov      r1, r7                   ; 020EF5BC 0710a0e1
	mov      r2, r6                   ; 020EF5C0 0620a0e1
	mov      r3, r7                   ; 020EF5C4 0730a0e1
	bl       CanvasDrawText           ; 020EF5C8 2b67feeb
	add      r0, sb, #0x5c            ; 020EF5CC 5c0089e2
	bl       CanvasUpload             ; 020EF5D0 3367feeb
	add      r0, sb, #0x5c            ; 020EF5D4 5c0089e2
	mov      r1, r4                   ; 020EF5D8 0410a0e1
	bl       Sub_02089268             ; 020EF5DC 2167feeb
	ldrsb    r1, [r8, #0x1c]          ; 020EF5E0 dc11d8e1
	mov      r0, r4                   ; 020EF5E4 0400a0e1
	bl       Memcpy_021060B8          ; 020EF5E8 b25a00eb
	bl       MsgGetStringBank7        ; 020EF5EC a05b00eb
	str      r5, [sp]                 ; 020EF5F0 00508de5
	str      r0, [sp, #4]             ; 020EF5F4 04008de5
	mov      r2, r6                   ; 020EF5F8 0620a0e1
	mov      r3, r7                   ; 020EF5FC 0730a0e1
	add      r0, sb, #0x5c            ; 020EF600 5c0089e2
	mov      r1, #0x40                ; 020EF604 4010a0e3
	bl       CanvasDrawText           ; 020EF608 1b67feeb
	add      r0, sb, #0x5c            ; 020EF60C 5c0089e2
	bl       CanvasUpload             ; 020EF610 2367feeb
	add      sp, sp, #0x5c            ; 020EF614 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020EF618 f08fbde8
	.word    0x02144A3C          ; 020EF61C
	.word    0x0215B02C          ; 020EF620
	.word    0x0215B030          ; 020EF624
	.word    0x0215B034          ; 020EF628
	.word    0x0215B038          ; 020EF62C
	.word    0x0215B03C          ; 020EF630
	.word    0x0215B040          ; 020EF634
	; ptr to string "%3d/%3d"
	.word    0x0215B044          ; 020EF638
	; ptr to string "---/---"
	.word    0x0215B04C          ; 020EF63C
	.word    0x0215B054          ; 020EF640
	.word    0x0215B058          ; 020EF644
	.word    0x0215B05C          ; 020EF648


Sub_020EF64C::
; General logic (not yet identified)
; arm at 0x020EF64C, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020EF64C 08402de9
	ldr      r0, [pc, #0x14]          ; 020EF650 14009fe5
	ldr      r0, [r0]                 ; 020EF654 000090e5
	cmp      r0, #0                   ; 020EF658 000050e3
	moveq    r0, #0                   ; 020EF65C 0000a003
	popeq    {r3, pc}                 ; 020EF660 0880bd08
	bl       TaskFindById             ; 020EF664 bc26feeb
	pop      {r3, pc}                 ; 020EF668 0880bde8
	.word    0x0223B558          ; 020EF66C


Sub_020EF670::
; General logic (not yet identified)
; arm at 0x020EF670, 0xA8 bytes
; calls: ModeChange, CacheMpu_02079040, Memcpy_020A5950, MsgAllocSlot, MsgLoadPack
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020EF670 f8402de9
	ldr      r5, [pc, #0x90]          ; 020EF674 90509fe5
	ldr      r0, [r5]                 ; 020EF678 000095e5
	cmp      r0, #0                   ; 020EF67C 000050e3
	movne    r0, #0                   ; 020EF680 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020EF684 f880bd18
	mov      r0, #0xa                 ; 020EF688 0a00a0e3
	bl       ModeChange               ; 020EF68C 1e51feeb
	; func pointer
	ldr      r0, [pc, #0x78]          ; 020EF690 78009fe5
	; func pointer
	ldr      r1, [pc, #0x78]          ; 020EF694 78109fe5
	mov      r2, #0x200               ; 020EF698 022ca0e3
	bl       CacheMpu_02079040        ; 020EF69C 6726feeb
	mov      r4, r0                   ; 020EF6A0 0040a0e1
	ldr      r0, [r4, #0x14]          ; 020EF6A4 140094e5
	mov      r7, #1                   ; 020EF6A8 0170a0e3
	mov      r6, #8                   ; 020EF6AC 0860a0e3
	str      r0, [r5]                 ; 020EF6B0 000085e5
	mov      r5, #0                   ; 020EF6B4 0050a0e3
	str      r5, [r4, #0x20]          ; 020EF6B8 205084e5
	str      r5, [r4, #0x24]          ; 020EF6BC 245084e5
	mov      r0, r7                   ; 020EF6C0 0700a0e1
	mov      r1, r6                   ; 020EF6C4 0610a0e1
	str      r5, [r4, #0x28]          ; 020EF6C8 285084e5
	bl       Memcpy_020A5950          ; 020EF6CC 9fd8feeb
	sub      r1, r6, #9               ; 020EF6D0 091046e2
	str      r0, [r4, #0x1c]          ; 020EF6D4 1c0084e5
	cmp      r0, r1                   ; 020EF6D8 010050e1
	bne      .loc_020EF704            ; 020EF6DC 0800001a
	bl       MsgAllocSlot             ; 020EF6E0 b8d8feeb
	mov      r1, r7                   ; 020EF6E4 0710a0e1
	mov      r2, r6                   ; 020EF6E8 0620a0e1
	mov      r3, r5                   ; 020EF6EC 0530a0e1
	str      r0, [r4, #0x1c]          ; 020EF6F0 1c0084e5
	bl       MsgLoadPack              ; 020EF6F4 d7d7feeb
	ldr      r0, [r4, #0x20]          ; 020EF6F8 200094e5
	orr      r0, r0, #4               ; 020EF6FC 040080e3
	str      r0, [r4, #0x20]          ; 020EF700 200084e5
.loc_020EF704:
	mov      r0, #1                   ; 020EF704 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020EF708 f880bde8
	.word    0x0223B558          ; 020EF70C
	; func pointer -> Sub_020EF770
	.word    0x020EF770          ; 020EF710
	; func pointer -> Display_020EFB80
	.word    0x020EFB80          ; 020EF714


Sub_020EF718::
; General logic (not yet identified)
; arm at 0x020EF718, 0x18 bytes
; calls: Sub_020EF64C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EF718 08402de9
	bl       Sub_020EF64C             ; 020EF71C caffffeb
	cmp      r0, #0                   ; 020EF720 000050e3
	ldrne    r0, [r0, #0x24]          ; 020EF724 24009015
	mvneq    r0, #0                   ; 020EF728 0000e003
	pop      {r3, pc}                 ; 020EF72C 0880bde8


Sub_020EF730::
; General logic (not yet identified)
; arm at 0x020EF730, 0x24 bytes
; calls: Sub_020EF64C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EF730 08402de9
	bl       Sub_020EF64C             ; 020EF734 c4ffffeb
	cmp      r0, #0                   ; 020EF738 000050e3
	moveq    r0, #0                   ; 020EF73C 0000a003
	ldrne    r1, [r0, #0x20]          ; 020EF740 20109015
	orrne    r1, r1, #1               ; 020EF744 01108113
	strne    r1, [r0, #0x20]          ; 020EF748 20108015
	movne    r0, #1                   ; 020EF74C 0100a013
	pop      {r3, pc}                 ; 020EF750 0880bde8


Sub_020EF754::
; Leaf function (calls nothing)
; arm at 0x020EF754, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020EF754 10009fe5
	ldr      r0, [r0]                 ; 020EF758 000090e5
	cmp      r0, #0                   ; 020EF75C 000050e3
	moveq    r0, #1                   ; 020EF760 0100a003
	movne    r0, #0                   ; 020EF764 0000a013
	bx       lr                       ; 020EF768 1eff2fe1
	.word    0x0223B558          ; 020EF76C


Sub_020EF770::
; General logic (not yet identified)
; arm at 0x020EF770, 0x410 bytes
; calls: TaskGetCurrent, Sub_0210EAD4, Sub_0210D05C, CacheMpu_0210EAF4, Sub_020F0C98, ScreenEffectStart, Sub_0210EB5C, ScreenEffectIsIdle ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020EF770 f0402de9
	sub      sp, sp, #0xc             ; 020EF774 0cd04de2
	mov      r4, #0                   ; 020EF778 0040a0e3
	bl       TaskGetCurrent           ; 020EF77C 6f26feeb
	; ptr 0x02144A48
	ldr      r1, [pc, #0x3ec]         ; 020EF780 ec139fe5
	mov      r7, r0                   ; 020EF784 0070a0e1
	ldr      r2, [r1, #4]             ; 020EF788 042091e5
	ldr      r1, [r1]                 ; 020EF78C 001091e5
	str      r2, [sp, #8]             ; 020EF790 08208de5
	str      r1, [sp, #4]             ; 020EF794 04108de5
	ldr      r1, [r7, #0x28]          ; 020EF798 281097e5
	ldr      r5, [pc, #0x3d4]         ; 020EF79C d4539fe5
	add      r6, sp, #4               ; 020EF7A0 04608de2
	cmp      r1, r5                   ; 020EF7A4 050051e1
	bgt      .loc_020EF814            ; 020EF7A8 190000ca
	bge      .loc_020EF9E4            ; 020EF7AC 8c0000aa
	sub      r0, r5, #0x3e8           ; 020EF7B0 fa0f45e2
	cmp      r1, r0                   ; 020EF7B4 000051e1
	bgt      .loc_020EF7E4            ; 020EF7B8 090000ca
	bge      .loc_020EF8FC            ; 020EF7BC 4e0000aa
	cmp      r1, #0                   ; 020EF7C0 000051e3
	bgt      .loc_020EF7D4            ; 020EF7C4 020000ca
	beq      .loc_020EF8A0            ; 020EF7C8 3400000a
	add      sp, sp, #0xc             ; 020EF7CC 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020EF7D0 f080bde8
.loc_020EF7D4:
	cmp      r1, #0x3e8               ; 020EF7D4 fa0f51e3
	beq      .loc_020EF8C0            ; 020EF7D8 3800000a
	add      sp, sp, #0xc             ; 020EF7DC 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020EF7E0 f080bde8
.loc_020EF7E4:
	sub      r0, r5, #0x320           ; 020EF7E4 320e45e2
	cmp      r1, r0                   ; 020EF7E8 000051e1
	bgt      .loc_020EF804            ; 020EF7EC 040000ca
	bge      .loc_020EF960            ; 020EF7F0 5a0000aa
	cmp      r1, #0x4b0               ; 020EF7F4 4b0e51e3
	beq      .loc_020EF934            ; 020EF7F8 4d00000a
	add      sp, sp, #0xc             ; 020EF7FC 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020EF800 f080bde8
.loc_020EF804:
	cmp      r1, #0x7d0               ; 020EF804 7d0e51e3
	beq      .loc_020EF9A4            ; 020EF808 6500000a
	add      sp, sp, #0xc             ; 020EF80C 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020EF810 f080bde8
.loc_020EF814:
	add      r2, r5, #0x3e8           ; 020EF814 fa2f85e2
	cmp      r1, r2                   ; 020EF818 020051e1
	bgt      .loc_020EF864            ; 020EF81C 100000ca
	mov      r0, r2                   ; 020EF820 0200a0e1
	cmp      r1, r0                   ; 020EF824 000051e1
	bge      .loc_020EFAD8            ; 020EF828 aa0000aa
	add      r0, r5, #0xc8            ; 020EF82C c80085e2
	cmp      r1, r0                   ; 020EF830 000051e1
	bgt      .loc_020EF850            ; 020EF834 050000ca
	bge      .loc_020EFA48            ; 020EF838 820000aa
	add      r0, r5, #0x64            ; 020EF83C 640085e2
	cmp      r1, r0                   ; 020EF840 000051e1
	beq      .loc_020EFA1C            ; 020EF844 7400000a
	add      sp, sp, #0xc             ; 020EF848 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020EF84C f080bde8
.loc_020EF850:
	add      r0, r5, #0x384           ; 020EF850 e10f85e2
	cmp      r1, r0                   ; 020EF854 000051e1
	beq      .loc_020EFA8C            ; 020EF858 8b00000a
	add      sp, sp, #0xc             ; 020EF85C 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020EF860 f080bde8
.loc_020EF864:
	add      r2, r5, #0x4b0           ; 020EF864 4b2e85e2
	cmp      r1, r2                   ; 020EF868 020051e1
	bgt      .loc_020EF88C            ; 020EF86C 060000ca
	mov      r0, r2                   ; 020EF870 0200a0e1
	cmp      r1, r0                   ; 020EF874 000051e1
	bge      .loc_020EFB3C            ; 020EF878 af0000aa
	cmp      r1, #0xc80               ; 020EF87C 320d51e3
	beq      .loc_020EFB10            ; 020EF880 a200000a
	add      sp, sp, #0xc             ; 020EF884 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020EF888 f080bde8
.loc_020EF88C:
	ldr      r2, [pc, #0x2e8]         ; 020EF88C e8229fe5
	cmp      r1, r2                   ; 020EF890 020051e1
	beq      .loc_020EFB50            ; 020EF894 ad00000a
	add      sp, sp, #0xc             ; 020EF898 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020EF89C f080bde8
.loc_020EF8A0:
	add      r0, r7, #0x30            ; 020EF8A0 300087e2
	bl       Sub_0210EAD4             ; 020EF8A4 8a7c00eb
	add      r0, r7, #0x40            ; 020EF8A8 400087e2
	bl       Sub_0210D05C             ; 020EF8AC ea7500eb
	mov      r0, #0x3e8               ; 020EF8B0 fa0fa0e3
	add      sp, sp, #0xc             ; 020EF8B4 0cd08de2
	str      r0, [r7, #0x28]          ; 020EF8B8 280087e5
	pop      {r4, r5, r6, r7, pc}     ; 020EF8BC f080bde8
.loc_020EF8C0:
	ldr      r0, [r7, #0x1c]          ; 020EF8C0 1c0097e5
	add      r1, r7, #0x30            ; 020EF8C4 301087e2
	bl       CacheMpu_0210EAF4        ; 020EF8C8 897c00eb
	mov      r0, r6                   ; 020EF8CC 0600a0e1
	mov      r1, r6                   ; 020EF8D0 0610a0e1
	bl       Sub_020F0C98             ; 020EF8D4 ef0400eb
	mov      r1, r4                   ; 020EF8D8 0410a0e1
	mov      r2, r1                   ; 020EF8DC 0120a0e1
	sub      r3, r1, #1               ; 020EF8E0 013041e2
	mov      r0, #3                   ; 020EF8E4 0300a0e3
	bl       ScreenEffectStart        ; 020EF8E8 bf27feeb
	sub      r0, r5, #0x3e8           ; 020EF8EC fa0f45e2
	add      sp, sp, #0xc             ; 020EF8F0 0cd08de2
	str      r0, [r7, #0x28]          ; 020EF8F4 280087e5
	pop      {r4, r5, r6, r7, pc}     ; 020EF8F8 f080bde8
.loc_020EF8FC:
	bl       Sub_0210EB5C             ; 020EF8FC 967c00eb
	cmp      r0, #0                   ; 020EF900 000050e3
	addeq    sp, sp, #0xc             ; 020EF904 0cd08d02
	str      r0, [r7, #0x2c]          ; 020EF908 2c0087e5
	popeq    {r4, r5, r6, r7, pc}     ; 020EF90C f080bd08
	mov      r2, r4                   ; 020EF910 0420a0e1
	sub      r3, r2, #1               ; 020EF914 013042e2
	mov      r0, #3                   ; 020EF918 0300a0e3
	mov      r1, #1                   ; 020EF91C 0110a0e3
	bl       ScreenEffectStart        ; 020EF920 b127feeb
	mov      r0, #0x4b0               ; 020EF924 4b0ea0e3
	add      sp, sp, #0xc             ; 020EF928 0cd08de2
	str      r0, [r7, #0x28]          ; 020EF92C 280087e5
	pop      {r4, r5, r6, r7, pc}     ; 020EF930 f080bde8
.loc_020EF934:
	mov      r0, #3                   ; 020EF934 0300a0e3
	bl       ScreenEffectIsIdle       ; 020EF938 f827feeb
	cmp      r0, #0                   ; 020EF93C 000050e3
	addeq    sp, sp, #0xc             ; 020EF940 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020EF944 f080bd08
	bl       Sub_0210EB74             ; 020EF948 897c00eb
	bl       Sub_020F0D50             ; 020EF94C ff0400eb
	sub      r0, r5, #0x320           ; 020EF950 320e45e2
	add      sp, sp, #0xc             ; 020EF954 0cd08de2
	str      r0, [r7, #0x28]          ; 020EF958 280087e5
	pop      {r4, r5, r6, r7, pc}     ; 020EF95C f080bde8
.loc_020EF960:
	bl       Sub_0210EB98             ; 020EF960 8c7c00eb
	cmp      r0, #0                   ; 020EF964 000050e3
	addeq    sp, sp, #0xc             ; 020EF968 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020EF96C f080bd08
	ldr      r0, [r7, #0x2c]          ; 020EF970 2c0097e5
	cmp      r0, #1                   ; 020EF974 010050e3
	ldreq    r0, [pc, #0x1fc]         ; 020EF978 fc019f05
	addeq    sp, sp, #0xc             ; 020EF97C 0cd08d02
	streq    r0, [r7, #0x28]          ; 020EF980 28008705
	popeq    {r4, r5, r6, r7, pc}     ; 020EF984 f080bd08
	cmp      r0, #2                   ; 020EF988 020050e3
	moveq    r0, #0x7d0               ; 020EF98C 7d0ea003
	streq    r0, [r7, #0x28]          ; 020EF990 28008705
	ldrne    r0, [pc, #0x1e0]         ; 020EF994 e0019f15
	add      sp, sp, #0xc             ; 020EF998 0cd08de2
	strne    r0, [r7, #0x28]          ; 020EF99C 28008715
	pop      {r4, r5, r6, r7, pc}     ; 020EF9A0 f080bde8
.loc_020EF9A4:
	ldr      r0, [r7, #0x1c]          ; 020EF9A4 1c0097e5
	ldr      r2, [r7, #0x30]          ; 020EF9A8 302097e5
	ldr      r3, [r7, #0x34]          ; 020EF9AC 343097e5
	add      r1, r7, #0x40            ; 020EF9B0 401087e2
	bl       CacheMpu_0210D07C        ; 020EF9B4 b07500eb
	mov      r0, r6                   ; 020EF9B8 0600a0e1
	mov      r1, r6                   ; 020EF9BC 0610a0e1
	bl       Sub_020F0C98             ; 020EF9C0 b40400eb
	mov      r1, r4                   ; 020EF9C4 0410a0e1
	mov      r2, r1                   ; 020EF9C8 0120a0e1
	sub      r3, r1, #1               ; 020EF9CC 013041e2
	mov      r0, #3                   ; 020EF9D0 0300a0e3
	bl       ScreenEffectStart        ; 020EF9D4 8427feeb
	add      sp, sp, #0xc             ; 020EF9D8 0cd08de2
	str      r5, [r7, #0x28]          ; 020EF9DC 285087e5
	pop      {r4, r5, r6, r7, pc}     ; 020EF9E0 f080bde8
.loc_020EF9E4:
	bl       Sub_0210D0F4             ; 020EF9E4 c27500eb
	cmp      r0, #0                   ; 020EF9E8 000050e3
	addeq    sp, sp, #0xc             ; 020EF9EC 0cd08d02
	str      r0, [r7, #0x2c]          ; 020EF9F0 2c0087e5
	popeq    {r4, r5, r6, r7, pc}     ; 020EF9F4 f080bd08
	mov      r2, r4                   ; 020EF9F8 0420a0e1
	sub      r3, r2, #1               ; 020EF9FC 013042e2
	mov      r0, #3                   ; 020EFA00 0300a0e3
	mov      r1, #1                   ; 020EFA04 0110a0e3
	bl       ScreenEffectStart        ; 020EFA08 7727feeb
	add      r0, r5, #0x64            ; 020EFA0C 640085e2
	add      sp, sp, #0xc             ; 020EFA10 0cd08de2
	str      r0, [r7, #0x28]          ; 020EFA14 280087e5
	pop      {r4, r5, r6, r7, pc}     ; 020EFA18 f080bde8
.loc_020EFA1C:
	mov      r0, #3                   ; 020EFA1C 0300a0e3
	bl       ScreenEffectIsIdle       ; 020EFA20 be27feeb
	cmp      r0, #0                   ; 020EFA24 000050e3
	addeq    sp, sp, #0xc             ; 020EFA28 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020EFA2C f080bd08
	bl       Sub_0210D10C             ; 020EFA30 b57500eb
	bl       Sub_020F0D50             ; 020EFA34 c50400eb
	add      r0, r5, #0xc8            ; 020EFA38 c80085e2
	add      sp, sp, #0xc             ; 020EFA3C 0cd08de2
	str      r0, [r7, #0x28]          ; 020EFA40 280087e5
	pop      {r4, r5, r6, r7, pc}     ; 020EFA44 f080bde8
.loc_020EFA48:
	bl       Sub_0210D130             ; 020EFA48 b87500eb
	cmp      r0, #0                   ; 020EFA4C 000050e3
	addeq    sp, sp, #0xc             ; 020EFA50 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020EFA54 f080bd08
	ldr      r0, [r7, #0x2c]          ; 020EFA58 2c0097e5
	cmp      r0, #1                   ; 020EFA5C 010050e3
	moveq    r0, #0x3e8               ; 020EFA60 fa0fa003
	addeq    sp, sp, #0xc             ; 020EFA64 0cd08d02
	streq    r0, [r7, #0x28]          ; 020EFA68 28008705
	popeq    {r4, r5, r6, r7, pc}     ; 020EFA6C f080bd08
	cmp      r0, #2                   ; 020EFA70 020050e3
	addeq    r0, r5, #0x384           ; 020EFA74 e10f8502
	streq    r0, [r7, #0x28]          ; 020EFA78 28008705
	ldrne    r0, [pc, #0xf8]          ; 020EFA7C f8009f15
	add      sp, sp, #0xc             ; 020EFA80 0cd08de2
	strne    r0, [r7, #0x28]          ; 020EFA84 28008715
	pop      {r4, r5, r6, r7, pc}     ; 020EFA88 f080bde8
.loc_020EFA8C:
	ldr      r3, [r7, #0x40]          ; 020EFA8C 403097e5
	ldr      r4, [r7, #0x44]          ; 020EFA90 444097e5
	str      r4, [sp]                 ; 020EFA94 00408de5
	ldr      r0, [r7, #0x1c]          ; 020EFA98 1c0097e5
	ldr      r1, [r7, #0x30]          ; 020EFA9C 301097e5
	ldr      r2, [r7, #0x34]          ; 020EFAA0 342097e5
	bl       Display_0210DEE0         ; 020EFAA4 0d7900eb
	mov      r0, r6                   ; 020EFAA8 0600a0e1
	mov      r1, r6                   ; 020EFAAC 0610a0e1
	bl       Sub_020F0C98             ; 020EFAB0 780400eb
	mov      r1, #0                   ; 020EFAB4 0010a0e3
	mov      r2, r1                   ; 020EFAB8 0120a0e1
	sub      r3, r1, #1               ; 020EFABC 013041e2
	mov      r0, #3                   ; 020EFAC0 0300a0e3
	bl       ScreenEffectStart        ; 020EFAC4 4827feeb
	add      r0, r5, #0x3e8           ; 020EFAC8 fa0f85e2
	add      sp, sp, #0xc             ; 020EFACC 0cd08de2
	str      r0, [r7, #0x28]          ; 020EFAD0 280087e5
	pop      {r4, r5, r6, r7, pc}     ; 020EFAD4 f080bde8
.loc_020EFAD8:
	bl       Sub_0210DF5C             ; 020EFAD8 1f7900eb
	cmp      r0, #0                   ; 020EFADC 000050e3
	addeq    sp, sp, #0xc             ; 020EFAE0 0cd08d02
	str      r0, [r7, #0x2c]          ; 020EFAE4 2c0087e5
	popeq    {r4, r5, r6, r7, pc}     ; 020EFAE8 f080bd08
	mov      r2, r4                   ; 020EFAEC 0420a0e1
	sub      r3, r2, #1               ; 020EFAF0 013042e2
	mov      r0, #3                   ; 020EFAF4 0300a0e3
	mov      r1, #1                   ; 020EFAF8 0110a0e3
	bl       ScreenEffectStart        ; 020EFAFC 3a27feeb
	mov      r0, #0xc80               ; 020EFB00 320da0e3
	add      sp, sp, #0xc             ; 020EFB04 0cd08de2
	str      r0, [r7, #0x28]          ; 020EFB08 280087e5
	pop      {r4, r5, r6, r7, pc}     ; 020EFB0C f080bde8
.loc_020EFB10:
	mov      r0, #3                   ; 020EFB10 0300a0e3
	bl       ScreenEffectIsIdle       ; 020EFB14 8127feeb
	cmp      r0, #0                   ; 020EFB18 000050e3
	addeq    sp, sp, #0xc             ; 020EFB1C 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020EFB20 f080bd08
	bl       Sub_0210DF74             ; 020EFB24 127900eb
	bl       Sub_020F0D50             ; 020EFB28 880400eb
	add      r0, r5, #0x4b0           ; 020EFB2C 4b0e85e2
	add      sp, sp, #0xc             ; 020EFB30 0cd08de2
	str      r0, [r7, #0x28]          ; 020EFB34 280087e5
	pop      {r4, r5, r6, r7, pc}     ; 020EFB38 f080bde8
.loc_020EFB3C:
	bl       Sub_0210DF98             ; 020EFB3C 157900eb
	cmp      r0, #0                   ; 020EFB40 000050e3
	add      sp, sp, #0xc             ; 020EFB44 0cd08de2
	strne    r4, [r7, #0x28]          ; 020EFB48 28408715
	pop      {r4, r5, r6, r7, pc}     ; 020EFB4C f080bde8
.loc_020EFB50:
	mov      r1, #1                   ; 020EFB50 0110a0e3
	str      r1, [r7, #0x24]          ; 020EFB54 241087e5
	ldr      r1, [r7, #0x20]          ; 020EFB58 201097e5
	tst      r1, #1                   ; 020EFB5C 010011e3
	addeq    sp, sp, #0xc             ; 020EFB60 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 020EFB64 f080bd08
	bl       TaskDelete               ; 020EFB68 6a25feeb
	add      sp, sp, #0xc             ; 020EFB6C 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020EFB70 f080bde8
	.word    0x02144A48          ; 020EFB74
	.word    0x00000834          ; 020EFB78
	.word    0x00002328          ; 020EFB7C


Display_020EFB80::
; General logic (not yet identified)
; arm at 0x020EFB80, 0x34 bytes, class: display
; calls: TaskGetCurrent, MsgFreeSlot, Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020EFB80 08402de9
	bl       TaskGetCurrent           ; 020EFB84 6d25feeb
	ldr      r1, [r0, #0x20]          ; 020EFB88 201090e5
	tst      r1, #4                   ; 020EFB8C 040011e3
	beq      .loc_020EFB9C            ; 020EFB90 0100000a
	ldr      r0, [r0, #0x1c]          ; 020EFB94 1c0090e5
	bl       MsgFreeSlot              ; 020EFB98 1ed7feeb
.loc_020EFB9C:
	bl       Display_02083B54         ; 020EFB9C ec4ffeeb
	ldr      r0, [pc, #8]             ; 020EFBA0 08009fe5
	mov      r1, #0                   ; 020EFBA4 0010a0e3
	str      r1, [r0]                 ; 020EFBA8 001080e5
	pop      {r3, pc}                 ; 020EFBAC 0880bde8
	.word    0x0223B558          ; 020EFBB0


Sub_020EFBB4::
; General logic (not yet identified)
; arm at 0x020EFBB4, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020EFBB4 08402de9
	ldr      r0, [pc, #0x14]          ; 020EFBB8 14009fe5
	ldr      r0, [r0]                 ; 020EFBBC 000090e5
	cmp      r0, #0                   ; 020EFBC0 000050e3
	moveq    r0, #0                   ; 020EFBC4 0000a003
	popeq    {r3, pc}                 ; 020EFBC8 0880bd08
	bl       TaskFindById             ; 020EFBCC 6225feeb
	pop      {r3, pc}                 ; 020EFBD0 0880bde8
	.word    0x0223B55C          ; 020EFBD4


Sub_020EFBD8::
; General logic (not yet identified)
; arm at 0x020EFBD8, 0xA8 bytes
; calls: ModeChange, CacheMpu_02079040, Memcpy_020A5950, MsgAllocSlot, MsgLoadPack
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020EFBD8 f8402de9
	ldr      r5, [pc, #0x90]          ; 020EFBDC 90509fe5
	ldr      r0, [r5]                 ; 020EFBE0 000095e5
	cmp      r0, #0                   ; 020EFBE4 000050e3
	movne    r0, #0                   ; 020EFBE8 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020EFBEC f880bd18
	mov      r0, #0xa                 ; 020EFBF0 0a00a0e3
	bl       ModeChange               ; 020EFBF4 c44ffeeb
	; func pointer
	ldr      r0, [pc, #0x78]          ; 020EFBF8 78009fe5
	; func pointer
	ldr      r1, [pc, #0x78]          ; 020EFBFC 78109fe5
	mov      r2, #0x200               ; 020EFC00 022ca0e3
	bl       CacheMpu_02079040        ; 020EFC04 0d25feeb
	mov      r4, r0                   ; 020EFC08 0040a0e1
	ldr      r0, [r4, #0x14]          ; 020EFC0C 140094e5
	mov      r7, #1                   ; 020EFC10 0170a0e3
	mov      r6, #8                   ; 020EFC14 0860a0e3
	str      r0, [r5]                 ; 020EFC18 000085e5
	mov      r5, #0                   ; 020EFC1C 0050a0e3
	str      r5, [r4, #0x20]          ; 020EFC20 205084e5
	str      r5, [r4, #0x28]          ; 020EFC24 285084e5
	mov      r0, r7                   ; 020EFC28 0700a0e1
	mov      r1, r6                   ; 020EFC2C 0610a0e1
	str      r5, [r4, #0x24]          ; 020EFC30 245084e5
	bl       Memcpy_020A5950          ; 020EFC34 45d7feeb
	sub      r1, r6, #9               ; 020EFC38 091046e2
	str      r0, [r4, #0x1c]          ; 020EFC3C 1c0084e5
	cmp      r0, r1                   ; 020EFC40 010050e1
	bne      .loc_020EFC6C            ; 020EFC44 0800001a
	bl       MsgAllocSlot             ; 020EFC48 5ed7feeb
	mov      r1, r7                   ; 020EFC4C 0710a0e1
	mov      r2, r6                   ; 020EFC50 0620a0e1
	mov      r3, r5                   ; 020EFC54 0530a0e1
	str      r0, [r4, #0x1c]          ; 020EFC58 1c0084e5
	bl       MsgLoadPack              ; 020EFC5C 7dd6feeb
	ldr      r0, [r4, #0x20]          ; 020EFC60 200094e5
	orr      r0, r0, #4               ; 020EFC64 040080e3
	str      r0, [r4, #0x20]          ; 020EFC68 200084e5
.loc_020EFC6C:
	mov      r0, #1                   ; 020EFC6C 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020EFC70 f880bde8
	.word    0x0223B55C          ; 020EFC74
	; func pointer -> Sub_020EFCD8
	.word    0x020EFCD8          ; 020EFC78
	; func pointer -> Display_020F01CC
	.word    0x020F01CC          ; 020EFC7C


Sub_020EFC80::
; General logic (not yet identified)
; arm at 0x020EFC80, 0x18 bytes
; calls: Sub_020EFBB4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EFC80 08402de9
	bl       Sub_020EFBB4             ; 020EFC84 caffffeb
	cmp      r0, #0                   ; 020EFC88 000050e3
	ldrne    r0, [r0, #0x28]          ; 020EFC8C 28009015
	mvneq    r0, #0                   ; 020EFC90 0000e003
	pop      {r3, pc}                 ; 020EFC94 0880bde8


Sub_020EFC98::
; General logic (not yet identified)
; arm at 0x020EFC98, 0x24 bytes
; calls: Sub_020EFBB4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020EFC98 08402de9
	bl       Sub_020EFBB4             ; 020EFC9C c4ffffeb
	cmp      r0, #0                   ; 020EFCA0 000050e3
	moveq    r0, #0                   ; 020EFCA4 0000a003
	ldrne    r1, [r0, #0x20]          ; 020EFCA8 20109015
	orrne    r1, r1, #1               ; 020EFCAC 01108113
	strne    r1, [r0, #0x20]          ; 020EFCB0 20108015
	movne    r0, #1                   ; 020EFCB4 0100a013
	pop      {r3, pc}                 ; 020EFCB8 0880bde8


Sub_020EFCBC::
; Leaf function (calls nothing)
; arm at 0x020EFCBC, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020EFCBC 10009fe5
	ldr      r0, [r0]                 ; 020EFCC0 000090e5
	cmp      r0, #0                   ; 020EFCC4 000050e3
	moveq    r0, #1                   ; 020EFCC8 0100a003
	movne    r0, #0                   ; 020EFCCC 0000a013
	bx       lr                       ; 020EFCD0 1eff2fe1
	.word    0x0223B55C          ; 020EFCD4


Sub_020EFCD8::
; General logic (not yet identified)
; arm at 0x020EFCD8, 0x4F4 bytes
; calls: TaskGetCurrent, Sub_021088BC, CacheMpu_021088DC, Sub_020F0C98, ScreenEffectStart, Sub_02108944, ScreenEffectIsIdle, Sub_0210895C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020EFCD8 f8432de9
	sub      sp, sp, #0x10            ; 020EFCDC 10d04de2
	mov      r5, #1                   ; 020EFCE0 0150a0e3
	mov      r4, #0                   ; 020EFCE4 0040a0e3
	mov      r8, #3                   ; 020EFCE8 0380a0e3
	bl       TaskGetCurrent           ; 020EFCEC 1325feeb
	; ptr 0x02144A50
	ldr      r1, [pc, #0x4b8]         ; 020EFCF0 b8149fe5
	mov      r7, r0                   ; 020EFCF4 0070a0e1
	ldr      r2, [r1, #4]             ; 020EFCF8 042091e5
	ldr      r1, [r1]                 ; 020EFCFC 001091e5
	str      r2, [sp, #0xc]           ; 020EFD00 0c208de5
	str      r1, [sp, #8]             ; 020EFD04 08108de5
	ldr      r1, [r7, #0x24]          ; 020EFD08 241097e5
	ldr      r6, [pc, #0x4a0]         ; 020EFD0C a0649fe5
	add      sb, sp, #8               ; 020EFD10 08908de2
	cmp      r1, r6                   ; 020EFD14 060051e1
	bgt      .loc_020EFD90            ; 020EFD18 1c0000ca
	bge      .loc_020EFF94            ; 020EFD1C 9c0000aa
	cmp      r1, #0x4b0               ; 020EFD20 4b0e51e3
	bgt      .loc_020EFD5C            ; 020EFD24 0c0000ca
	bge      .loc_020EFEB4            ; 020EFD28 610000aa
	cmp      r1, #0x3e8               ; 020EFD2C fa0f51e3
	bgt      .loc_020EFD48            ; 020EFD30 040000ca
	bge      .loc_020EFE40            ; 020EFD34 410000aa
	cmp      r1, #0                   ; 020EFD38 000051e3
	beq      .loc_020EFE28            ; 020EFD3C 3900000a
	add      sp, sp, #0x10            ; 020EFD40 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFD44 f883bde8
.loc_020EFD48:
	ldr      r0, [pc, #0x468]         ; 020EFD48 68049fe5
	cmp      r1, r0                   ; 020EFD4C 000051e1
	beq      .loc_020EFE7C            ; 020EFD50 4900000a
	add      sp, sp, #0x10            ; 020EFD54 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFD58 f883bde8
.loc_020EFD5C:
	cmp      r1, #0x7d0               ; 020EFD5C 7d0e51e3
	bgt      .loc_020EFD7C            ; 020EFD60 050000ca
	bge      .loc_020EFF30            ; 020EFD64 710000aa
	ldr      r0, [pc, #0x44c]         ; 020EFD68 4c049fe5
	cmp      r1, r0                   ; 020EFD6C 000051e1
	beq      .loc_020EFEE0            ; 020EFD70 5a00000a
	add      sp, sp, #0x10            ; 020EFD74 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFD78 f883bde8
.loc_020EFD7C:
	sub      r0, r6, #0x384           ; 020EFD7C e10f46e2
	cmp      r1, r0                   ; 020EFD80 000051e1
	beq      .loc_020EFF6C            ; 020EFD84 7800000a
	add      sp, sp, #0x10            ; 020EFD88 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFD8C f883bde8
.loc_020EFD90:
	cmp      r1, #0xfa0               ; 020EFD90 fa0e51e3
	bgt      .loc_020EFDD0            ; 020EFD94 0d0000ca
	bge      .loc_020F0094            ; 020EFD98 bd0000aa
	cmp      r1, #0xc80               ; 020EFD9C 320d51e3
	bgt      .loc_020EFDBC            ; 020EFDA0 050000ca
	bge      .loc_020F000C            ; 020EFDA4 980000aa
	add      r0, r6, #0x64            ; 020EFDA8 640086e2
	cmp      r1, r0                   ; 020EFDAC 000051e1
	beq      .loc_020EFFD4            ; 020EFDB0 8700000a
	add      sp, sp, #0x10            ; 020EFDB4 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFDB8 f883bde8
.loc_020EFDBC:
	add      r0, r6, #0x12c           ; 020EFDBC 4b0f86e2
	cmp      r1, r0                   ; 020EFDC0 000051e1
	beq      .loc_020F0038            ; 020EFDC4 9b00000a
	add      sp, sp, #0x10            ; 020EFDC8 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFDCC f883bde8
.loc_020EFDD0:
	add      r2, r6, #0x4b0           ; 020EFDD0 4b2e86e2
	cmp      r1, r2                   ; 020EFDD4 020051e1
	bgt      .loc_020EFDFC            ; 020EFDD8 070000ca
	mov      r0, r2                   ; 020EFDDC 0200a0e1
	cmp      r1, r0                   ; 020EFDE0 000051e1
	bge      .loc_020F0114            ; 020EFDE4 ca0000aa
	ldr      r4, [pc, #0x3d0]         ; 020EFDE8 d0439fe5
	cmp      r1, r4                   ; 020EFDEC 040051e1
	beq      .loc_020F00DC            ; 020EFDF0 b900000a
	add      sp, sp, #0x10            ; 020EFDF4 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFDF8 f883bde8
.loc_020EFDFC:
	ldr      r2, [pc, #0x3c0]         ; 020EFDFC c0239fe5
	cmp      r1, r2                   ; 020EFE00 020051e1
	bgt      .loc_020EFE14            ; 020EFE04 020000ca
	beq      .loc_020F0140            ; 020EFE08 cc00000a
	add      sp, sp, #0x10            ; 020EFE0C 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFE10 f883bde8
.loc_020EFE14:
	ldr      r2, [pc, #0x3ac]         ; 020EFE14 ac239fe5
	cmp      r1, r2                   ; 020EFE18 020051e1
	beq      .loc_020F0190            ; 020EFE1C db00000a
	add      sp, sp, #0x10            ; 020EFE20 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFE24 f883bde8
.loc_020EFE28:
	add      r0, r7, #0x30            ; 020EFE28 300087e2
	bl       Sub_021088BC             ; 020EFE2C a26200eb
	mov      r0, #0x3e8               ; 020EFE30 fa0fa0e3
	add      sp, sp, #0x10            ; 020EFE34 10d08de2
	str      r0, [r7, #0x24]          ; 020EFE38 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFE3C f883bde8
.loc_020EFE40:
	ldr      r0, [r7, #0x1c]          ; 020EFE40 1c0097e5
	add      r1, r7, #0x30            ; 020EFE44 301087e2
	bl       CacheMpu_021088DC        ; 020EFE48 a36200eb
	mov      r0, sb                   ; 020EFE4C 0900a0e1
	mov      r1, sb                   ; 020EFE50 0910a0e1
	bl       Sub_020F0C98             ; 020EFE54 8f0300eb
	mov      r1, r4                   ; 020EFE58 0410a0e1
	mov      r2, r1                   ; 020EFE5C 0120a0e1
	sub      r3, r1, #1               ; 020EFE60 013041e2
	mov      r0, r8                   ; 020EFE64 0800a0e1
	bl       ScreenEffectStart        ; 020EFE68 5f26feeb
	ldr      r0, [pc, #0x344]         ; 020EFE6C 44039fe5
	add      sp, sp, #0x10            ; 020EFE70 10d08de2
	str      r0, [r7, #0x24]          ; 020EFE74 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFE78 f883bde8
.loc_020EFE7C:
	bl       Sub_02108944             ; 020EFE7C b06200eb
	cmp      r0, #0                   ; 020EFE80 000050e3
	addeq    sp, sp, #0x10            ; 020EFE84 10d08d02
	str      r0, [r7, #0x2c]          ; 020EFE88 2c0087e5
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFE8C f883bd08
	mov      r2, r4                   ; 020EFE90 0420a0e1
	sub      r3, r2, #1               ; 020EFE94 013042e2
	mov      r0, r8                   ; 020EFE98 0800a0e1
	mov      r1, r5                   ; 020EFE9C 0510a0e1
	bl       ScreenEffectStart        ; 020EFEA0 5126feeb
	mov      r0, #0x4b0               ; 020EFEA4 4b0ea0e3
	add      sp, sp, #0x10            ; 020EFEA8 10d08de2
	str      r0, [r7, #0x24]          ; 020EFEAC 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFEB0 f883bde8
.loc_020EFEB4:
	mov      r0, r8                   ; 020EFEB4 0800a0e1
	bl       ScreenEffectIsIdle       ; 020EFEB8 9826feeb
	cmp      r0, #0                   ; 020EFEBC 000050e3
	addeq    sp, sp, #0x10            ; 020EFEC0 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFEC4 f883bd08
	bl       Sub_0210895C             ; 020EFEC8 a36200eb
	bl       Sub_020F0D50             ; 020EFECC 9f0300eb
	ldr      r0, [pc, #0x2e4]         ; 020EFED0 e4029fe5
	add      sp, sp, #0x10            ; 020EFED4 10d08de2
	str      r0, [r7, #0x24]          ; 020EFED8 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFEDC f883bde8
.loc_020EFEE0:
	bl       Sub_02108980             ; 020EFEE0 a66200eb
	cmp      r0, #0                   ; 020EFEE4 000050e3
	addeq    sp, sp, #0x10            ; 020EFEE8 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFEEC f883bd08
	ldr      r0, [r7, #0x2c]          ; 020EFEF0 2c0097e5
	cmp      r0, #2                   ; 020EFEF4 020050e3
	moveq    r0, #0x7d0               ; 020EFEF8 7d0ea003
	addeq    sp, sp, #0x10            ; 020EFEFC 10d08d02
	streq    r0, [r7, #0x24]          ; 020EFF00 24008705
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFF04 f883bd08
	cmp      r0, #3                   ; 020EFF08 030050e3
	ldrne    r0, [pc, #0x2b4]         ; 020EFF0C b4029f15
	addne    sp, sp, #0x10            ; 020EFF10 10d08d12
	strne    r0, [r7, #0x24]          ; 020EFF14 24008715
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFF18 f883bd18
	add      r0, r7, #0x40            ; 020EFF1C 400087e2
	bl       Sub_0210A000             ; 020EFF20 366800eb
	add      sp, sp, #0x10            ; 020EFF24 10d08de2
	str      r6, [r7, #0x24]          ; 020EFF28 246087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFF2C f883bde8
.loc_020EFF30:
	bl       Display_02083B54         ; 020EFF30 074ffeeb
	str      r5, [sp]                 ; 020EFF34 00508de5
	ldr      r0, [r7, #0x30]          ; 020EFF38 300097e5
	bl       Sub_0210CDB0             ; 020EFF3C 9b7300eb
	ldr      r1, [sp]                 ; 020EFF40 00109de5
	strh     r0, [sp, #4]             ; 020EFF44 b400cde1
	orr      r1, r1, #0x10            ; 020EFF48 101081e3
	add      r0, sp, #0               ; 020EFF4C 00008de2
	str      r1, [sp]                 ; 020EFF50 00108de5
	strh     r8, [sp, #6]             ; 020EFF54 b680cde1
	bl       Sub_020E285C             ; 020EFF58 3fcaffeb
	sub      r0, r6, #0x384           ; 020EFF5C e10f46e2
	add      sp, sp, #0x10            ; 020EFF60 10d08de2
	str      r0, [r7, #0x24]          ; 020EFF64 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFF68 f883bde8
.loc_020EFF6C:
	bl       Sub_020E2CB0             ; 020EFF6C 4fcbffeb
	cmp      r0, #0                   ; 020EFF70 000050e3
	addeq    sp, sp, #0x10            ; 020EFF74 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFF78 f883bd08
	mov      r0, #0xa                 ; 020EFF7C 0a00a0e3
	bl       ModeChange               ; 020EFF80 e14efeeb
	mov      r0, #0x3e8               ; 020EFF84 fa0fa0e3
	add      sp, sp, #0x10            ; 020EFF88 10d08de2
	str      r0, [r7, #0x24]          ; 020EFF8C 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFF90 f883bde8
.loc_020EFF94:
	ldr      r0, [r7, #0x1c]          ; 020EFF94 1c0097e5
	add      r1, r7, #0x40            ; 020EFF98 401087e2
	mov      r2, r5                   ; 020EFF9C 0520a0e1
	bl       CacheMpu_0210A01C        ; 020EFFA0 1d6800eb
	mov      r0, sb                   ; 020EFFA4 0900a0e1
	mov      r1, sb                   ; 020EFFA8 0910a0e1
	bl       Sub_020F0C98             ; 020EFFAC 390300eb
	mov      r1, r4                   ; 020EFFB0 0410a0e1
	mov      r2, r1                   ; 020EFFB4 0120a0e1
	sub      r3, r1, #1               ; 020EFFB8 013041e2
	mov      r0, r8                   ; 020EFFBC 0800a0e1
	bl       ScreenEffectStart        ; 020EFFC0 0926feeb
	add      r0, r6, #0x64            ; 020EFFC4 640086e2
	add      sp, sp, #0x10            ; 020EFFC8 10d08de2
	str      r0, [r7, #0x24]          ; 020EFFCC 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFFD0 f883bde8
.loc_020EFFD4:
	bl       Sub_0210A0A4             ; 020EFFD4 326800eb
	cmp      r0, #0                   ; 020EFFD8 000050e3
	addeq    sp, sp, #0x10            ; 020EFFDC 10d08d02
	str      r0, [r7, #0x2c]          ; 020EFFE0 2c0087e5
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020EFFE4 f883bd08
	mov      r2, r4                   ; 020EFFE8 0420a0e1
	sub      r3, r2, #1               ; 020EFFEC 013042e2
	mov      r0, r8                   ; 020EFFF0 0800a0e1
	mov      r1, r5                   ; 020EFFF4 0510a0e1
	bl       ScreenEffectStart        ; 020EFFF8 fb25feeb
	mov      r0, #0xc80               ; 020EFFFC 320da0e3
	add      sp, sp, #0x10            ; 020F0000 10d08de2
	str      r0, [r7, #0x24]          ; 020F0004 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F0008 f883bde8
.loc_020F000C:
	mov      r0, r8                   ; 020F000C 0800a0e1
	bl       ScreenEffectIsIdle       ; 020F0010 4226feeb
	cmp      r0, #0                   ; 020F0014 000050e3
	addeq    sp, sp, #0x10            ; 020F0018 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F001C f883bd08
	bl       Sub_0210A0BC             ; 020F0020 256800eb
	bl       Sub_020F0D50             ; 020F0024 490300eb
	add      r0, r6, #0x12c           ; 020F0028 4b0f86e2
	add      sp, sp, #0x10            ; 020F002C 10d08de2
	str      r0, [r7, #0x24]          ; 020F0030 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F0034 f883bde8
.loc_020F0038:
	bl       Sub_0210A0E0             ; 020F0038 286800eb
	cmp      r0, #0                   ; 020F003C 000050e3
	addeq    sp, sp, #0x10            ; 020F0040 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F0044 f883bd08
	ldr      r0, [r7, #0x2c]          ; 020F0048 2c0097e5
	cmp      r0, #1                   ; 020F004C 010050e3
	moveq    r0, #0x3e8               ; 020F0050 fa0fa003
	addeq    sp, sp, #0x10            ; 020F0054 10d08d02
	streq    r0, [r7, #0x24]          ; 020F0058 24008705
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F005C f883bd08
	cmp      r0, #2                   ; 020F0060 020050e3
	movne    r0, #0x7d0               ; 020F0064 7d0ea013
	addne    sp, sp, #0x10            ; 020F0068 10d08d12
	strne    r0, [r7, #0x24]          ; 020F006C 24008715
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F0070 f883bd18
	ldr      r1, [r7, #0x40]          ; 020F0074 401097e5
	add      r0, r7, #0x50            ; 020F0078 500087e2
	bl       Sub_02106D00             ; 020F007C 1f5b00eb
	bl       Sub_0208C0BC             ; 020F0080 0d70feeb
	mov      r0, #0xfa0               ; 020F0084 fa0ea0e3
	add      sp, sp, #0x10            ; 020F0088 10d08de2
	str      r0, [r7, #0x24]          ; 020F008C 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F0090 f883bde8
.loc_020F0094:
	bl       Display_02083B54         ; 020F0094 ae4efeeb
	mov      r0, #5                   ; 020F0098 0500a0e3
	bl       ModeChange               ; 020F009C 9a4efeeb
	ldr      r0, [r7, #0x1c]          ; 020F00A0 1c0097e5
	ldr      r2, [r7, #0x30]          ; 020F00A4 302097e5
	add      r1, r7, #0x50            ; 020F00A8 501087e2
	bl       CacheMpu_02106D2C        ; 020F00AC 1e5b00eb
	mov      r0, #0x2b                ; 020F00B0 2b00a0e3
	bl       MusicPlay                ; 020F00B4 c96ffeeb
	mov      r1, r4                   ; 020F00B8 0410a0e1
	mov      r0, r8                   ; 020F00BC 0800a0e1
	mov      r2, r1                   ; 020F00C0 0120a0e1
	sub      r3, r1, #1               ; 020F00C4 013041e2
	bl       ScreenEffectStart        ; 020F00C8 c725feeb
	ldr      r0, [pc, #0xec]          ; 020F00CC ec009fe5
	add      sp, sp, #0x10            ; 020F00D0 10d08de2
	str      r0, [r7, #0x24]          ; 020F00D4 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F00D8 f883bde8
.loc_020F00DC:
	bl       Sub_02106DC4             ; 020F00DC 385b00eb
	cmp      r0, #0                   ; 020F00E0 000050e3
	addeq    sp, sp, #0x10            ; 020F00E4 10d08d02
	str      r0, [r7, #0x2c]          ; 020F00E8 2c0087e5
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F00EC f883bd08
	mov      r2, #0                   ; 020F00F0 0020a0e3
	sub      r3, r2, #1               ; 020F00F4 013042e2
	mov      r0, r8                   ; 020F00F8 0800a0e1
	mov      r1, r5                   ; 020F00FC 0510a0e1
	bl       ScreenEffectStart        ; 020F0100 b925feeb
	add      r0, r4, #0x64            ; 020F0104 640084e2
	add      sp, sp, #0x10            ; 020F0108 10d08de2
	str      r0, [r7, #0x24]          ; 020F010C 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F0110 f883bde8
.loc_020F0114:
	mov      r0, r8                   ; 020F0114 0800a0e1
	bl       ScreenEffectIsIdle       ; 020F0118 0026feeb
	cmp      r0, #0                   ; 020F011C 000050e3
	addeq    sp, sp, #0x10            ; 020F0120 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F0124 f883bd08
	bl       Sub_02106DDC             ; 020F0128 2b5b00eb
	bl       Sub_0208C0BC             ; 020F012C e26ffeeb
	ldr      r0, [pc, #0x8c]          ; 020F0130 8c009fe5
	add      sp, sp, #0x10            ; 020F0134 10d08de2
	str      r0, [r7, #0x24]          ; 020F0138 240087e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F013C f883bde8
.loc_020F0140:
	bl       Sub_02106E00             ; 020F0140 2e5b00eb
	cmp      r0, #0                   ; 020F0144 000050e3
	addeq    sp, sp, #0x10            ; 020F0148 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F014C f883bd08
	bl       Display_02083B54         ; 020F0150 7f4efeeb
	mov      r0, #0xa                 ; 020F0154 0a00a0e3
	bl       ModeChange               ; 020F0158 6b4efeeb
	mov      r0, r4                   ; 020F015C 0400a0e1
	bl       MusicPlay                ; 020F0160 9e6ffeeb
	ldr      r0, [r7, #0x2c]          ; 020F0164 2c0097e5
	cmp      r0, #1                   ; 020F0168 010050e3
	addeq    sp, sp, #0x10            ; 020F016C 10d08d02
	streq    r6, [r7, #0x24]          ; 020F0170 24608705
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F0174 f883bd08
	cmp      r0, #2                   ; 020F0178 020050e3
	streq    r4, [r7, #0x24]          ; 020F017C 24408705
	movne    r0, #0x3e8               ; 020F0180 fa0fa013
	add      sp, sp, #0x10            ; 020F0184 10d08de2
	strne    r0, [r7, #0x24]          ; 020F0188 24008715
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F018C f883bde8
.loc_020F0190:
	str      r5, [r7, #0x28]          ; 020F0190 285087e5
	ldr      r1, [r7, #0x20]          ; 020F0194 201097e5
	tst      r1, #1                   ; 020F0198 010011e3
	addeq    sp, sp, #0x10            ; 020F019C 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F01A0 f883bd08
	bl       TaskDelete               ; 020F01A4 db23feeb
	add      sp, sp, #0x10            ; 020F01A8 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F01AC f883bde8
	.word    0x02144A50          ; 020F01B0
	.word    0x00000BB8          ; 020F01B4
	.word    0x0000044C          ; 020F01B8
	.word    0x00000514          ; 020F01BC
	.word    0x00001004          ; 020F01C0
	.word    0x000010CC          ; 020F01C4
	.word    0x00002328          ; 020F01C8


Display_020F01CC::
; General logic (not yet identified)
; arm at 0x020F01CC, 0x34 bytes, class: display
; calls: TaskGetCurrent, MsgFreeSlot, Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F01CC 08402de9
	bl       TaskGetCurrent           ; 020F01D0 da23feeb
	ldr      r1, [r0, #0x20]          ; 020F01D4 201090e5
	tst      r1, #4                   ; 020F01D8 040011e3
	beq      .loc_020F01E8            ; 020F01DC 0100000a
	ldr      r0, [r0, #0x1c]          ; 020F01E0 1c0090e5
	bl       MsgFreeSlot              ; 020F01E4 8bd5feeb
.loc_020F01E8:
	bl       Display_02083B54         ; 020F01E8 594efeeb
	ldr      r0, [pc, #8]             ; 020F01EC 08009fe5
	mov      r1, #0                   ; 020F01F0 0010a0e3
	str      r1, [r0]                 ; 020F01F4 001080e5
	pop      {r3, pc}                 ; 020F01F8 0880bde8
	.word    0x0223B55C          ; 020F01FC


Sub_020F0200::
; General logic (not yet identified)
; arm at 0x020F0200, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F0200 08402de9
	ldr      r0, [pc, #0x14]          ; 020F0204 14009fe5
	ldr      r0, [r0]                 ; 020F0208 000090e5
	cmp      r0, #0                   ; 020F020C 000050e3
	moveq    r0, #0                   ; 020F0210 0000a003
	popeq    {r3, pc}                 ; 020F0214 0880bd08
	bl       TaskFindById             ; 020F0218 cf23feeb
	pop      {r3, pc}                 ; 020F021C 0880bde8
	.word    0x0223B560          ; 020F0220


Sub_020F0224::
; General logic (not yet identified)
; arm at 0x020F0224, 0xB8 bytes
; calls: ModeChange, CacheMpu_02079040, Sub_021053FC, Memcpy_020A5950, MsgAllocSlot, MsgLoadPack
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F0224 f8402de9
	ldr      r5, [pc, #0xa0]          ; 020F0228 a0509fe5
	ldr      r0, [r5]                 ; 020F022C 000095e5
	cmp      r0, #0                   ; 020F0230 000050e3
	movne    r0, #0                   ; 020F0234 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020F0238 f880bd18
	mov      r0, #0xa                 ; 020F023C 0a00a0e3
	bl       ModeChange               ; 020F0240 314efeeb
	; func pointer
	ldr      r0, [pc, #0x88]          ; 020F0244 88009fe5
	; func pointer
	ldr      r1, [pc, #0x88]          ; 020F0248 88109fe5
	mov      r2, #0x200               ; 020F024C 022ca0e3
	bl       CacheMpu_02079040        ; 020F0250 7a23feeb
	mov      r4, r0                   ; 020F0254 0040a0e1
	ldr      r0, [r4, #0x14]          ; 020F0258 140094e5
	mov      r7, #0                   ; 020F025C 0070a0e3
	str      r0, [r5]                 ; 020F0260 000085e5
	str      r7, [r4, #0x20]          ; 020F0264 207084e5
	str      r7, [r4, #0x24]          ; 020F0268 247084e5
	sub      r0, r7, #1               ; 020F026C 010047e2
	str      r0, [r4, #0x28]          ; 020F0270 280084e5
	add      r0, r4, #0x30            ; 020F0274 300084e2
	str      r7, [r4, #0x2c]          ; 020F0278 2c7084e5
	bl       Sub_021053FC             ; 020F027C 5e5400eb
	mov      r6, #1                   ; 020F0280 0160a0e3
	mov      r5, #8                   ; 020F0284 0850a0e3
	mov      r0, r6                   ; 020F0288 0600a0e1
	mov      r1, r5                   ; 020F028C 0510a0e1
	bl       Memcpy_020A5950          ; 020F0290 aed5feeb
	sub      r1, r5, #9               ; 020F0294 091045e2
	str      r0, [r4, #0x1c]          ; 020F0298 1c0084e5
	cmp      r0, r1                   ; 020F029C 010050e1
	bne      .loc_020F02C8            ; 020F02A0 0800001a
	bl       MsgAllocSlot             ; 020F02A4 c7d5feeb
	mov      r1, r6                   ; 020F02A8 0610a0e1
	mov      r2, r5                   ; 020F02AC 0520a0e1
	mov      r3, r7                   ; 020F02B0 0730a0e1
	str      r0, [r4, #0x1c]          ; 020F02B4 1c0084e5
	bl       MsgLoadPack              ; 020F02B8 e6d4feeb
	ldr      r0, [r4, #0x20]          ; 020F02BC 200094e5
	orr      r0, r0, #4               ; 020F02C0 040080e3
	str      r0, [r4, #0x20]          ; 020F02C4 200084e5
.loc_020F02C8:
	mov      r0, #1                   ; 020F02C8 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020F02CC f880bde8
	.word    0x0223B560          ; 020F02D0
	; func pointer -> Format_020F0334
	.word    0x020F0334          ; 020F02D4
	; func pointer -> Display_020F0624
	.word    0x020F0624          ; 020F02D8


Sub_020F02DC::
; General logic (not yet identified)
; arm at 0x020F02DC, 0x18 bytes
; calls: Sub_020F0200
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F02DC 08402de9
	bl       Sub_020F0200             ; 020F02E0 c6ffffeb
	cmp      r0, #0                   ; 020F02E4 000050e3
	ldrne    r0, [r0, #0x24]          ; 020F02E8 24009015
	mvneq    r0, #0                   ; 020F02EC 0000e003
	pop      {r3, pc}                 ; 020F02F0 0880bde8


Sub_020F02F4::
; General logic (not yet identified)
; arm at 0x020F02F4, 0x24 bytes
; calls: Sub_020F0200
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F02F4 08402de9
	bl       Sub_020F0200             ; 020F02F8 c0ffffeb
	cmp      r0, #0                   ; 020F02FC 000050e3
	moveq    r0, #0                   ; 020F0300 0000a003
	ldrne    r1, [r0, #0x20]          ; 020F0304 20109015
	orrne    r1, r1, #1               ; 020F0308 01108113
	strne    r1, [r0, #0x20]          ; 020F030C 20108015
	movne    r0, #1                   ; 020F0310 0100a013
	pop      {r3, pc}                 ; 020F0314 0880bde8


Sub_020F0318::
; Leaf function (calls nothing)
; arm at 0x020F0318, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F0318 10009fe5
	ldr      r0, [r0]                 ; 020F031C 000090e5
	cmp      r0, #0                   ; 020F0320 000050e3
	moveq    r0, #1                   ; 020F0324 0100a003
	movne    r0, #0                   ; 020F0328 0000a013
	bx       lr                       ; 020F032C 1eff2fe1
	.word    0x0223B560          ; 020F0330


Format_020F0334::
; References strings: "RepairStep=%d"
; arm at 0x020F0334, 0x2F0 bytes, class: format
; calls: TaskGetCurrent, Thunk_0207B40C, CacheMpu_0210541C, Sub_020F0C98, ScreenEffectStart, Sub_02105484, ScreenEffectIsIdle, Sub_0210549C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F0334 f8402de9
	sub      sp, sp, #0x10            ; 020F0338 10d04de2
	bl       TaskGetCurrent           ; 020F033C 7f23feeb
	; ptr 0x02144A58
	ldr      r1, [pc, #0x2cc]         ; 020F0340 cc129fe5
	mov      r5, r0                   ; 020F0344 0050a0e1
	ldr      r0, [r1, #4]             ; 020F0348 040091e5
	ldr      r1, [r1]                 ; 020F034C 001091e5
	str      r0, [sp, #0xc]           ; 020F0350 0c008de5
	str      r1, [sp, #8]             ; 020F0354 08108de5
	mov      r6, #0                   ; 020F0358 0060a0e3
	mov      r4, #4                   ; 020F035C 0440a0e3
	ldr      r3, [r5, #0x2c]          ; 020F0360 2c3095e5
	; string "RepairStep=%d"
	ldr      r2, [pc, #0x2ac]         ; 020F0364 ac229fe5
	mov      r0, r6                   ; 020F0368 0600a0e1
	mov      r1, r4                   ; 020F036C 0410a0e1
	add      r7, sp, #8               ; 020F0370 08708de2
	bl       Thunk_0207B40C           ; 020F0374 242cfeeb
	ldr      r1, [r5, #0x2c]          ; 020F0378 2c1095e5
	cmp      r1, #0x3e8               ; 020F037C fa0f51e3
	bgt      .loc_020F03C8            ; 020F0380 100000ca
	bge      .loc_020F0520            ; 020F0384 650000aa
	cmp      r1, #0x64                ; 020F0388 640051e3
	bgt      .loc_020F03A4            ; 020F038C 040000ca
	bge      .loc_020F0450            ; 020F0390 2e0000aa
	cmp      r1, #0                   ; 020F0394 000051e3
	beq      .loc_020F0414            ; 020F0398 1d00000a
	add      sp, sp, #0x10            ; 020F039C 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F03A0 f880bde8
.loc_020F03A4:
	cmp      r1, #0xc8                ; 020F03A4 c80051e3
	bgt      .loc_020F03B8            ; 020F03A8 020000ca
	beq      .loc_020F0488            ; 020F03AC 3500000a
	add      sp, sp, #0x10            ; 020F03B0 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F03B4 f880bde8
.loc_020F03B8:
	cmp      r1, #0x12c               ; 020F03B8 4b0f51e3
	beq      .loc_020F04B4            ; 020F03BC 3c00000a
	add      sp, sp, #0x10            ; 020F03C0 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F03C4 f880bde8
.loc_020F03C8:
	cmp      r1, #0x7d0               ; 020F03C8 7d0e51e3
	bgt      .loc_020F03E8            ; 020F03CC 050000ca
	bge      .loc_020F058C            ; 020F03D0 6d0000aa
	rsb      r0, r4, #0x450           ; 020F03D4 450e64e2
	cmp      r1, r0                   ; 020F03D8 000051e1
	beq      .loc_020F0554            ; 020F03DC 5c00000a
	add      sp, sp, #0x10            ; 020F03E0 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F03E4 f880bde8
.loc_020F03E8:
	add      r0, r4, #0x830           ; 020F03E8 830e84e2
	cmp      r1, r0                   ; 020F03EC 000051e1
	bgt      .loc_020F0400            ; 020F03F0 020000ca
	beq      .loc_020F05C8            ; 020F03F4 7300000a
	add      sp, sp, #0x10            ; 020F03F8 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F03FC f880bde8
.loc_020F0400:
	ldr      r0, [pc, #0x214]         ; 020F0400 14029fe5
	cmp      r1, r0                   ; 020F0404 000051e1
	beq      .loc_020F05EC            ; 020F0408 7700000a
	add      sp, sp, #0x10            ; 020F040C 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F0410 f880bde8
.loc_020F0414:
	ldr      r0, [r5, #0x1c]          ; 020F0414 1c0095e5
	add      r1, r5, #0x30            ; 020F0418 301085e2
	bl       CacheMpu_0210541C        ; 020F041C fe5300eb
	mov      r0, r7                   ; 020F0420 0700a0e1
	mov      r1, r7                   ; 020F0424 0710a0e1
	bl       Sub_020F0C98             ; 020F0428 1a0200eb
	mov      r0, #3                   ; 020F042C 0300a0e3
	mov      r1, r6                   ; 020F0430 0610a0e1
	mov      r2, r6                   ; 020F0434 0620a0e1
	sub      r3, r0, #4               ; 020F0438 043040e2
	bl       ScreenEffectStart        ; 020F043C ea24feeb
	mov      r0, #0x64                ; 020F0440 6400a0e3
	add      sp, sp, #0x10            ; 020F0444 10d08de2
	str      r0, [r5, #0x2c]          ; 020F0448 2c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020F044C f880bde8
.loc_020F0450:
	bl       Sub_02105484             ; 020F0450 0b5400eb
	cmp      r0, #0                   ; 020F0454 000050e3
	addeq    sp, sp, #0x10            ; 020F0458 10d08d02
	str      r0, [r5, #0x28]          ; 020F045C 280085e5
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F0460 f880bd08
	mov      r1, #1                   ; 020F0464 0110a0e3
	mov      r2, r6                   ; 020F0468 0620a0e1
	sub      r3, r1, #2               ; 020F046C 023041e2
	mov      r0, #3                   ; 020F0470 0300a0e3
	bl       ScreenEffectStart        ; 020F0474 dc24feeb
	mov      r0, #0xc8                ; 020F0478 c800a0e3
	add      sp, sp, #0x10            ; 020F047C 10d08de2
	str      r0, [r5, #0x2c]          ; 020F0480 2c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020F0484 f880bde8
.loc_020F0488:
	mov      r0, #3                   ; 020F0488 0300a0e3
	bl       ScreenEffectIsIdle       ; 020F048C 2325feeb
	cmp      r0, #0                   ; 020F0490 000050e3
	addeq    sp, sp, #0x10            ; 020F0494 10d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F0498 f880bd08
	bl       Sub_0210549C             ; 020F049C fe5300eb
	bl       Sub_020F0D50             ; 020F04A0 2a0200eb
	mov      r0, #0x12c               ; 020F04A4 4b0fa0e3
	add      sp, sp, #0x10            ; 020F04A8 10d08de2
	str      r0, [r5, #0x2c]          ; 020F04AC 2c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020F04B0 f880bde8
.loc_020F04B4:
	bl       Sub_021054C0             ; 020F04B4 015400eb
	cmp      r0, #0                   ; 020F04B8 000050e3
	addeq    sp, sp, #0x10            ; 020F04BC 10d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F04C0 f880bd08
	ldr      r0, [r5, #0x28]          ; 020F04C4 280095e5
	cmp      r0, #1                   ; 020F04C8 010050e3
	ldreq    r0, [pc, #0x148]         ; 020F04CC 48019f05
	addeq    sp, sp, #0x10            ; 020F04D0 10d08d02
	streq    r0, [r5, #0x2c]          ; 020F04D4 2c008505
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F04D8 f880bd08
	cmp      r0, #3                   ; 020F04DC 030050e3
	moveq    r0, #0x3e8               ; 020F04E0 fa0fa003
	addeq    sp, sp, #0x10            ; 020F04E4 10d08d02
	streq    r0, [r5, #0x2c]          ; 020F04E8 2c008505
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F04EC f880bd08
	cmp      r0, #4                   ; 020F04F0 040050e3
	moveq    r0, #0x3e8               ; 020F04F4 fa0fa003
	addeq    sp, sp, #0x10            ; 020F04F8 10d08d02
	streq    r0, [r5, #0x2c]          ; 020F04FC 2c008505
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F0500 f880bd08
	cmp      r0, #2                   ; 020F0504 020050e3
	moveq    r0, #0x7d0               ; 020F0508 7d0ea003
	streq    r0, [r5, #0x2c]          ; 020F050C 2c008505
	ldrne    r0, [pc, #0x104]         ; 020F0510 04019f15
	add      sp, sp, #0x10            ; 020F0514 10d08de2
	strne    r0, [r5, #0x2c]          ; 020F0518 2c008515
	pop      {r3, r4, r5, r6, r7, pc} ; 020F051C f880bde8
.loc_020F0520:
	bl       Sub_0208C0BC             ; 020F0520 e56efeeb
	bl       Thunk_020EC7C8           ; 020F0524 a7f0ffeb
	bl       Display_02083B54         ; 020F0528 894dfeeb
	ldr      r0, [r5, #0x28]          ; 020F052C 280095e5
	cmp      r0, #4                   ; 020F0530 040050e3
	moveq    r6, #0x100000            ; 020F0534 0166a003
	ldr      r0, [r5, #0x30]          ; 020F0538 300095e5
	mov      r1, r6                   ; 020F053C 0610a0e1
	bl       #0x2255b50               ; 020F0540 829505eb
	ldr      r0, [pc, #0xd4]          ; 020F0544 d4009fe5
	add      sp, sp, #0x10            ; 020F0548 10d08de2
	str      r0, [r5, #0x2c]          ; 020F054C 2c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020F0550 f880bde8
.loc_020F0554:
	bl       #0x2257480               ; 020F0554 c99b05eb
	cmp      r0, #0                   ; 020F0558 000050e3
	addeq    sp, sp, #0x10            ; 020F055C 10d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F0560 f880bd08
	mov      r0, #0xa                 ; 020F0564 0a00a0e3
	bl       ModeChange               ; 020F0568 674dfeeb
	bl       Sub_020EC760             ; 020F056C 7bf0ffeb
	add      r0, r5, #0x30            ; 020F0570 300085e2
	bl       Sub_021053FC             ; 020F0574 a05300eb
	mov      r0, r6                   ; 020F0578 0600a0e1
	bl       MusicPlay                ; 020F057C 976efeeb
	add      sp, sp, #0x10            ; 020F0580 10d08de2
	str      r6, [r5, #0x2c]          ; 020F0584 2c6085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020F0588 f880bde8
.loc_020F058C:
	bl       Display_02083B54         ; 020F058C 704dfeeb
	mov      r0, #0xf                 ; 020F0590 0f00a0e3
	str      r0, [sp]                 ; 020F0594 00008de5
	ldr      r3, [r5, #0x30]          ; 020F0598 303095e5
	orr      r2, r0, #0x10            ; 020F059C 102080e3
	mov      r1, #2                   ; 020F05A0 0210a0e3
	add      r0, sp, #0               ; 020F05A4 00008de2
	strh     r3, [sp, #4]             ; 020F05A8 b430cde1
	str      r2, [sp]                 ; 020F05AC 00208de5
	strh     r1, [sp, #6]             ; 020F05B0 b610cde1
	bl       Sub_020E285C             ; 020F05B4 a8c8ffeb
	add      r0, r4, #0x830           ; 020F05B8 830e84e2
	add      sp, sp, #0x10            ; 020F05BC 10d08de2
	str      r0, [r5, #0x2c]          ; 020F05C0 2c0085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020F05C4 f880bde8
.loc_020F05C8:
	bl       Sub_020E2CB0             ; 020F05C8 b8c9ffeb
	cmp      r0, #0                   ; 020F05CC 000050e3
	addeq    sp, sp, #0x10            ; 020F05D0 10d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F05D4 f880bd08
	mov      r0, #0xa                 ; 020F05D8 0a00a0e3
	bl       ModeChange               ; 020F05DC 4a4dfeeb
	add      sp, sp, #0x10            ; 020F05E0 10d08de2
	str      r6, [r5, #0x2c]          ; 020F05E4 2c6085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020F05E8 f880bde8
.loc_020F05EC:
	mov      r0, #1                   ; 020F05EC 0100a0e3
	str      r0, [r5, #0x24]          ; 020F05F0 240085e5
	ldr      r0, [r5, #0x20]          ; 020F05F4 200095e5
	tst      r0, #1                   ; 020F05F8 010010e3
	addeq    sp, sp, #0x10            ; 020F05FC 10d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F0600 f880bd08
	mov      r0, r5                   ; 020F0604 0500a0e1
	bl       TaskDelete               ; 020F0608 c222feeb
	add      sp, sp, #0x10            ; 020F060C 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F0610 f880bde8
	.word    0x02144A58          ; 020F0614
	; ptr to string "RepairStep=%d"
	.word    0x0215B060          ; 020F0618
	.word    0x00002328          ; 020F061C
	.word    0x0000044C          ; 020F0620


Display_020F0624::
; General logic (not yet identified)
; arm at 0x020F0624, 0x34 bytes, class: display
; calls: TaskGetCurrent, MsgFreeSlot, Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F0624 08402de9
	bl       TaskGetCurrent           ; 020F0628 c422feeb
	ldr      r1, [r0, #0x20]          ; 020F062C 201090e5
	tst      r1, #4                   ; 020F0630 040011e3
	beq      .loc_020F0640            ; 020F0634 0100000a
	ldr      r0, [r0, #0x1c]          ; 020F0638 1c0090e5
	bl       MsgFreeSlot              ; 020F063C 75d4feeb
.loc_020F0640:
	bl       Display_02083B54         ; 020F0640 434dfeeb
	ldr      r0, [pc, #8]             ; 020F0644 08009fe5
	mov      r1, #0                   ; 020F0648 0010a0e3
	str      r1, [r0]                 ; 020F064C 001080e5
	pop      {r3, pc}                 ; 020F0650 0880bde8
	.word    0x0223B560          ; 020F0654


Sub_020F0658::
; General logic (not yet identified)
; arm at 0x020F0658, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F0658 08402de9
	ldr      r0, [pc, #0x14]          ; 020F065C 14009fe5
	ldr      r0, [r0]                 ; 020F0660 000090e5
	cmp      r0, #0                   ; 020F0664 000050e3
	moveq    r0, #0                   ; 020F0668 0000a003
	popeq    {r3, pc}                 ; 020F066C 0880bd08
	bl       TaskFindById             ; 020F0670 b922feeb
	pop      {r3, pc}                 ; 020F0674 0880bde8
	.word    0x0223B564          ; 020F0678


Sub_020F067C::
; General logic (not yet identified)
; arm at 0x020F067C, 0xB0 bytes
; calls: ModeChange, CacheMpu_02079040, Sub_0210A000, Memcpy_020A5950, MsgAllocSlot, MsgLoadPack
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F067C f8402de9
	ldr      r5, [pc, #0x98]          ; 020F0680 98509fe5
	ldr      r0, [r5]                 ; 020F0684 000095e5
	cmp      r0, #0                   ; 020F0688 000050e3
	movne    r0, #0                   ; 020F068C 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020F0690 f880bd18
	mov      r0, #0xa                 ; 020F0694 0a00a0e3
	bl       ModeChange               ; 020F0698 1b4dfeeb
	; func pointer
	ldr      r0, [pc, #0x80]          ; 020F069C 80009fe5
	; func pointer
	ldr      r1, [pc, #0x80]          ; 020F06A0 80109fe5
	mov      r2, #0x200               ; 020F06A4 022ca0e3
	bl       CacheMpu_02079040        ; 020F06A8 6422feeb
	mov      r4, r0                   ; 020F06AC 0040a0e1
	ldr      r0, [r4, #0x14]          ; 020F06B0 140094e5
	mov      r7, #0                   ; 020F06B4 0070a0e3
	str      r0, [r5]                 ; 020F06B8 000085e5
	str      r7, [r4, #0x20]          ; 020F06BC 207084e5
	str      r7, [r4, #0x24]          ; 020F06C0 247084e5
	add      r0, r4, #0x30            ; 020F06C4 300084e2
	str      r7, [r4, #0x28]          ; 020F06C8 287084e5
	bl       Sub_0210A000             ; 020F06CC 4b6600eb
	mov      r6, #1                   ; 020F06D0 0160a0e3
	mov      r5, #8                   ; 020F06D4 0850a0e3
	mov      r0, r6                   ; 020F06D8 0600a0e1
	mov      r1, r5                   ; 020F06DC 0510a0e1
	bl       Memcpy_020A5950          ; 020F06E0 9ad4feeb
	sub      r1, r5, #9               ; 020F06E4 091045e2
	str      r0, [r4, #0x1c]          ; 020F06E8 1c0084e5
	cmp      r0, r1                   ; 020F06EC 010050e1
	bne      .loc_020F0718            ; 020F06F0 0800001a
	bl       MsgAllocSlot             ; 020F06F4 b3d4feeb
	mov      r1, r6                   ; 020F06F8 0610a0e1
	mov      r2, r5                   ; 020F06FC 0520a0e1
	mov      r3, r7                   ; 020F0700 0730a0e1
	str      r0, [r4, #0x1c]          ; 020F0704 1c0084e5
	bl       MsgLoadPack              ; 020F0708 d2d3feeb
	ldr      r0, [r4, #0x20]          ; 020F070C 200094e5
	orr      r0, r0, #4               ; 020F0710 040080e3
	str      r0, [r4, #0x20]          ; 020F0714 200084e5
.loc_020F0718:
	mov      r0, #1                   ; 020F0718 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020F071C f880bde8
	.word    0x0223B564          ; 020F0720
	; func pointer -> Sub_020F0784
	.word    0x020F0784          ; 020F0724
	; func pointer -> Display_020F0C64
	.word    0x020F0C64          ; 020F0728


Sub_020F072C::
; General logic (not yet identified)
; arm at 0x020F072C, 0x18 bytes
; calls: Sub_020F0658
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F072C 08402de9
	bl       Sub_020F0658             ; 020F0730 c8ffffeb
	cmp      r0, #0                   ; 020F0734 000050e3
	ldrne    r0, [r0, #0x24]          ; 020F0738 24009015
	mvneq    r0, #0                   ; 020F073C 0000e003
	pop      {r3, pc}                 ; 020F0740 0880bde8


Sub_020F0744::
; General logic (not yet identified)
; arm at 0x020F0744, 0x24 bytes
; calls: Sub_020F0658
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F0744 08402de9
	bl       Sub_020F0658             ; 020F0748 c2ffffeb
	cmp      r0, #0                   ; 020F074C 000050e3
	moveq    r0, #0                   ; 020F0750 0000a003
	ldrne    r1, [r0, #0x20]          ; 020F0754 20109015
	orrne    r1, r1, #1               ; 020F0758 01108113
	strne    r1, [r0, #0x20]          ; 020F075C 20108015
	movne    r0, #1                   ; 020F0760 0100a013
	pop      {r3, pc}                 ; 020F0764 0880bde8


Sub_020F0768::
; Leaf function (calls nothing)
; arm at 0x020F0768, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F0768 10009fe5
	ldr      r0, [r0]                 ; 020F076C 000090e5
	cmp      r0, #0                   ; 020F0770 000050e3
	moveq    r0, #1                   ; 020F0774 0100a003
	movne    r0, #0                   ; 020F0778 0000a013
	bx       lr                       ; 020F077C 1eff2fe1
	.word    0x0223B564          ; 020F0780


Sub_020F0784::
; Contains a loop
; arm at 0x020F0784, 0x4E0 bytes
; calls: TaskGetCurrent, CacheMpu_0210A01C, Sub_020F0C98, ScreenEffectStart, Sub_0210A0A4, ScreenEffectIsIdle, Sub_0210A0BC, Sub_020F0D50 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020F0784 f8472de9
	sub      sp, sp, #0xd4            ; 020F0788 d4d04de2
	mov      r4, #1                   ; 020F078C 0140a0e3
	mov      r5, #3                   ; 020F0790 0350a0e3
	mov      r7, #0                   ; 020F0794 0070a0e3
	bl       TaskGetCurrent           ; 020F0798 6822feeb
	; ptr 0x02144A60
	ldr      r1, [pc, #0x4a8]         ; 020F079C a8149fe5
	mov      r8, r0                   ; 020F07A0 0080a0e1
	ldr      r2, [r1, #4]             ; 020F07A4 042091e5
	ldr      r1, [r1]                 ; 020F07A8 001091e5
	str      r2, [sp, #0x64]          ; 020F07AC 64208de5
	str      r1, [sp, #0x60]          ; 020F07B0 60108de5
	ldr      r1, [r8, #0x28]          ; 020F07B4 281098e5
	add      r6, sp, #0x60            ; 020F07B8 60608de2
	cmp      r1, #0x7d0               ; 020F07BC 7d0e51e3
	bgt      .loc_020F0828            ; 020F07C0 180000ca
	bge      .loc_020F09A0            ; 020F07C4 750000aa
	ldr      r4, [pc, #0x480]         ; 020F07C8 80449fe5
	cmp      r1, r4                   ; 020F07CC 040051e1
	bgt      .loc_020F0800            ; 020F07D0 0a0000ca
	bge      .loc_020F08E0            ; 020F07D4 410000aa
	cmp      r1, #0                   ; 020F07D8 000051e3
	bgt      .loc_020F07F0            ; 020F07DC 030000ca
	moveq    r0, #0x3e8               ; 020F07E0 fa0fa003
	add      sp, sp, #0xd4            ; 020F07E4 d4d08de2
	streq    r0, [r8, #0x28]          ; 020F07E8 28008805
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F07EC f887bde8
.loc_020F07F0:
	cmp      r1, #0x3e8               ; 020F07F0 fa0f51e3
	beq      .loc_020F08A4            ; 020F07F4 2a00000a
	add      sp, sp, #0xd4            ; 020F07F8 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F07FC f887bde8
.loc_020F0800:
	cmp      r1, #0x4b0               ; 020F0800 4b0e51e3
	bgt      .loc_020F0814            ; 020F0804 020000ca
	beq      .loc_020F0918            ; 020F0808 4200000a
	add      sp, sp, #0xd4            ; 020F080C d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0810 f887bde8
.loc_020F0814:
	add      r0, r4, #0xc8            ; 020F0814 c80084e2
	cmp      r1, r0                   ; 020F0818 000051e1
	beq      .loc_020F0944            ; 020F081C 4800000a
	add      sp, sp, #0xd4            ; 020F0820 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0824 f887bde8
.loc_020F0828:
	ldr      r6, [pc, #0x424]         ; 020F0828 24649fe5
	cmp      r1, r6                   ; 020F082C 060051e1
	bgt      .loc_020F0864            ; 020F0830 0b0000ca
	bge      .loc_020F0A40            ; 020F0834 810000aa
	sub      r0, r6, #0xc8            ; 020F0838 c80046e2
	cmp      r1, r0                   ; 020F083C 000051e1
	bgt      .loc_020F0850            ; 020F0840 020000ca
	beq      .loc_020F09E4            ; 020F0844 6600000a
	add      sp, sp, #0xd4            ; 020F0848 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F084C f887bde8
.loc_020F0850:
	sub      r0, r6, #0x64            ; 020F0850 640046e2
	cmp      r1, r0                   ; 020F0854 000051e1
	beq      .loc_020F0A1C            ; 020F0858 6f00000a
	add      sp, sp, #0xd4            ; 020F085C d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0860 f887bde8
.loc_020F0864:
	add      r2, r6, #0x320           ; 020F0864 322e86e2
	cmp      r1, r2                   ; 020F0868 020051e1
	bgt      .loc_020F0890            ; 020F086C 070000ca
	mov      r0, r2                   ; 020F0870 0200a0e1
	cmp      r1, r0                   ; 020F0874 000051e1
	bge      .loc_020F0C04            ; 020F0878 e10000aa
	add      r0, r6, #0x2bc           ; 020F087C af0f86e2
	cmp      r1, r0                   ; 020F0880 000051e1
	beq      .loc_020F0ABC            ; 020F0884 8c00000a
	add      sp, sp, #0xd4            ; 020F0888 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F088C f887bde8
.loc_020F0890:
	ldr      r2, [pc, #0x3c0]         ; 020F0890 c0239fe5
	cmp      r1, r2                   ; 020F0894 020051e1
	beq      .loc_020F0C2C            ; 020F0898 e300000a
	add      sp, sp, #0xd4            ; 020F089C d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F08A0 f887bde8
.loc_020F08A4:
	ldr      r0, [r8, #0x1c]          ; 020F08A4 1c0098e5
	mov      r2, r7                   ; 020F08A8 0720a0e1
	add      r1, r8, #0x30            ; 020F08AC 301088e2
	bl       CacheMpu_0210A01C        ; 020F08B0 d96500eb
	mov      r0, r6                   ; 020F08B4 0600a0e1
	mov      r1, r6                   ; 020F08B8 0610a0e1
	bl       Sub_020F0C98             ; 020F08BC f50000eb
	mov      r0, r5                   ; 020F08C0 0500a0e1
	mov      r1, r7                   ; 020F08C4 0710a0e1
	mov      r2, r7                   ; 020F08C8 0720a0e1
	sub      r3, r0, #4               ; 020F08CC 043040e2
	bl       ScreenEffectStart        ; 020F08D0 c523feeb
	add      sp, sp, #0xd4            ; 020F08D4 d4d08de2
	str      r4, [r8, #0x28]          ; 020F08D8 284088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F08DC f887bde8
.loc_020F08E0:
	bl       Sub_0210A0A4             ; 020F08E0 ef6500eb
	cmp      r0, #0                   ; 020F08E4 000050e3
	addeq    sp, sp, #0xd4            ; 020F08E8 d4d08d02
	str      r0, [r8, #0x2c]          ; 020F08EC 2c0088e5
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F08F0 f887bd08
	mov      r2, r7                   ; 020F08F4 0720a0e1
	sub      r3, r2, #1               ; 020F08F8 013042e2
	mov      r0, r5                   ; 020F08FC 0500a0e1
	mov      r1, #1                   ; 020F0900 0110a0e3
	bl       ScreenEffectStart        ; 020F0904 b823feeb
	mov      r0, #0x4b0               ; 020F0908 4b0ea0e3
	add      sp, sp, #0xd4            ; 020F090C d4d08de2
	str      r0, [r8, #0x28]          ; 020F0910 280088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0914 f887bde8
.loc_020F0918:
	mov      r0, r5                   ; 020F0918 0500a0e1
	bl       ScreenEffectIsIdle       ; 020F091C ff23feeb
	cmp      r0, #0                   ; 020F0920 000050e3
	addeq    sp, sp, #0xd4            ; 020F0924 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0928 f887bd08
	bl       Sub_0210A0BC             ; 020F092C e26500eb
	bl       Sub_020F0D50             ; 020F0930 060100eb
	add      r0, r4, #0xc8            ; 020F0934 c80084e2
	add      sp, sp, #0xd4            ; 020F0938 d4d08de2
	str      r0, [r8, #0x28]          ; 020F093C 280088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0940 f887bde8
.loc_020F0944:
	bl       Sub_0210A0E0             ; 020F0944 e56500eb
	cmp      r0, #0                   ; 020F0948 000050e3
	addeq    sp, sp, #0xd4            ; 020F094C d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0950 f887bd08
	ldr      r0, [r8, #0x2c]          ; 020F0954 2c0098e5
	cmp      r0, #1                   ; 020F0958 010050e3
	ldreq    r0, [pc, #0x2f4]         ; 020F095C f4029f05
	addeq    sp, sp, #0xd4            ; 020F0960 d4d08d02
	streq    r0, [r8, #0x28]          ; 020F0964 28008805
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0968 f887bd08
	cmp      r0, #2                   ; 020F096C 020050e3
	ldrne    r0, [pc, #0x2e0]         ; 020F0970 e0029f15
	addne    sp, sp, #0xd4            ; 020F0974 d4d08d12
	strne    r0, [r8, #0x28]          ; 020F0978 28008815
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F097C f887bd18
	ldr      r1, [r8, #0x30]          ; 020F0980 301098e5
	add      r0, r8, #0x44            ; 020F0984 440088e2
	bl       Sub_021092C4             ; 020F0988 4d6200eb
	bl       Sub_0208C0BC             ; 020F098C ca6dfeeb
	mov      r0, #0x7d0               ; 020F0990 7d0ea0e3
	add      sp, sp, #0xd4            ; 020F0994 d4d08de2
	str      r0, [r8, #0x28]          ; 020F0998 280088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F099C f887bde8
.loc_020F09A0:
	bl       Display_02083B54         ; 020F09A0 6b4cfeeb
	mov      r0, #5                   ; 020F09A4 0500a0e3
	bl       ModeChange               ; 020F09A8 574cfeeb
	ldr      r0, [r8, #0x1c]          ; 020F09AC 1c0098e5
	add      r1, r8, #0x44            ; 020F09B0 441088e2
	bl       CacheMpu_021092F0        ; 020F09B4 4d6200eb
	mov      r0, #0x2b                ; 020F09B8 2b00a0e3
	bl       MusicPlay                ; 020F09BC 876dfeeb
	mov      r1, r7                   ; 020F09C0 0710a0e1
	mov      r0, r5                   ; 020F09C4 0500a0e1
	mov      r2, r1                   ; 020F09C8 0120a0e1
	sub      r3, r1, #1               ; 020F09CC 013041e2
	bl       ScreenEffectStart        ; 020F09D0 8523feeb
	ldr      r0, [pc, #0x280]         ; 020F09D4 80029fe5
	add      sp, sp, #0xd4            ; 020F09D8 d4d08de2
	str      r0, [r8, #0x28]          ; 020F09DC 280088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F09E0 f887bde8
.loc_020F09E4:
	bl       Sub_02109364             ; 020F09E4 5e6200eb
	cmp      r0, #0                   ; 020F09E8 000050e3
	addeq    sp, sp, #0xd4            ; 020F09EC d4d08d02
	str      r0, [r8, #0x2c]          ; 020F09F0 2c0088e5
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F09F4 f887bd08
	mov      r2, r7                   ; 020F09F8 0720a0e1
	sub      r3, r2, #1               ; 020F09FC 013042e2
	mov      r0, r5                   ; 020F0A00 0500a0e1
	mov      r1, r4                   ; 020F0A04 0410a0e1
	bl       ScreenEffectStart        ; 020F0A08 7723feeb
	sub      r0, r6, #0x64            ; 020F0A0C 640046e2
	add      sp, sp, #0xd4            ; 020F0A10 d4d08de2
	str      r0, [r8, #0x28]          ; 020F0A14 280088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0A18 f887bde8
.loc_020F0A1C:
	mov      r0, r5                   ; 020F0A1C 0500a0e1
	bl       ScreenEffectIsIdle       ; 020F0A20 be23feeb
	cmp      r0, #0                   ; 020F0A24 000050e3
	addeq    sp, sp, #0xd4            ; 020F0A28 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0A2C f887bd08
	bl       Sub_0210937C             ; 020F0A30 516200eb
	add      sp, sp, #0xd4            ; 020F0A34 d4d08de2
	str      r6, [r8, #0x28]          ; 020F0A38 286088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0A3C f887bde8
.loc_020F0A40:
	bl       Sub_021093A0             ; 020F0A40 566200eb
	cmp      r0, #0                   ; 020F0A44 000050e3
	addeq    sp, sp, #0xd4            ; 020F0A48 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0A4C f887bd08
	bl       Display_02083B54         ; 020F0A50 3f4cfeeb
	mov      r0, #0xa                 ; 020F0A54 0a00a0e3
	bl       ModeChange               ; 020F0A58 2b4cfeeb
	ldr      r0, [r8, #0x2c]          ; 020F0A5C 2c0098e5
	cmp      r0, #1                   ; 020F0A60 010050e3
	bne      .loc_020F0A84            ; 020F0A64 0600001a
	bl       Sub_0208C0BC             ; 020F0A68 936dfeeb
	mov      r0, r7                   ; 020F0A6C 0700a0e1
	bl       MusicPlay                ; 020F0A70 5a6dfeeb
	mov      r0, #0x3e8               ; 020F0A74 fa0fa0e3
	add      sp, sp, #0xd4            ; 020F0A78 d4d08de2
	str      r0, [r8, #0x28]          ; 020F0A7C 280088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0A80 f887bde8
.loc_020F0A84:
	cmp      r0, #2                   ; 020F0A84 020050e3
	bne      .loc_020F0AA0            ; 020F0A88 0400001a
	bl       Sub_0208C0BC             ; 020F0A8C 8a6dfeeb
	add      r0, r6, #0x2bc           ; 020F0A90 af0f86e2
	add      sp, sp, #0xd4            ; 020F0A94 d4d08de2
	str      r0, [r8, #0x28]          ; 020F0A98 280088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0A9C f887bde8
.loc_020F0AA0:
	cmp      r0, #3                   ; 020F0AA0 030050e3
	moveq    r0, #0x7d0               ; 020F0AA4 7d0ea003
	streq    r0, [r8, #0x28]          ; 020F0AA8 28008805
	movne    r0, #0x3e8               ; 020F0AAC fa0fa013
	add      sp, sp, #0xd4            ; 020F0AB0 d4d08de2
	strne    r0, [r8, #0x28]          ; 020F0AB4 28008815
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0AB8 f887bde8
.loc_020F0ABC:
	bl       Display_02083B54         ; 020F0ABC 244cfeeb
	strh     r7, [r8, #0x50]          ; 020F0AC0 b075c8e1
	sub      r1, r7, #2               ; 020F0AC4 021047e2
	str      r1, [r8, #0x4c]          ; 020F0AC8 4c1088e5
	ldrsh    r0, [r8, #0x4a]          ; 020F0ACC fa04d8e1
	add      sb, r8, #0x4c            ; 020F0AD0 4c9088e2
	add      r3, r8, #0x54            ; 020F0AD4 543088e2
	strh     r0, [r8, #0x52]          ; 020F0AD8 b205c8e1
	strh     r5, [r8, #0x54]          ; 020F0ADC b455c8e1
	strh     r7, [r8, #0x56]          ; 020F0AE0 b675c8e1
	strh     r7, [r8, #0x5c]          ; 020F0AE4 bc75c8e1
	str      r1, [r8, #0x58]          ; 020F0AE8 581088e5
	ldrsh    r0, [r8, #0x4a]          ; 020F0AEC fa04d8e1
	add      r2, r8, #0x50            ; 020F0AF0 502088e2
	add      r1, r8, #0x52            ; 020F0AF4 521088e2
	strh     r0, [r8, #0x5e]          ; 020F0AF8 be05c8e1
	strh     r5, [r8, #0x60]          ; 020F0AFC b056c8e1
	add      r0, r8, #0x56            ; 020F0B00 560088e2
	sub      lr, sp, #0xc             ; 020F0B04 0ce04de2
	mov      sl, #2                   ; 020F0B08 02a0a0e3
	mov      r5, #0x3a                ; 020F0B0C 3a50a0e3
	str      r5, [sp, #0x7c]          ; 020F0B10 7c508de5
	add      ip, sp, #0x68            ; 020F0B14 68c08de2
	mov      r6, lr                   ; 020F0B18 0e60a0e1
	strh     r7, [r8, #0x62]          ; 020F0B1C b276c8e1
	str      r4, [sp, #0x68]          ; 020F0B20 68408de5
	str      sl, [sp, #0x6c]          ; 020F0B24 6ca08de5
	str      r7, [sp, #0x70]          ; 020F0B28 70708de5
	str      r7, [sp, #0x74]          ; 020F0B2C 74708de5
	str      r7, [sp, #0x78]          ; 020F0B30 78708de5
	str      sb, [sp, #0x84]          ; 020F0B34 84908de5
	str      r3, [sp, #0x88]          ; 020F0B38 88308de5
	str      r2, [sp, #0x8c]          ; 020F0B3C 8c208de5
	str      r1, [sp, #0x90]          ; 020F0B40 90108de5
	str      r0, [sp, #0x94]          ; 020F0B44 94008de5
	mov      r5, #6                   ; 020F0B48 0650a0e3
.loc_020F0B4C:
	ldm      ip!, {r0, r1, r2, r3}    ; 020F0B4C 0f00bce8
	stm      r6!, {r0, r1, r2, r3}    ; 020F0B50 0f00a6e8
	subs     r5, r5, #1               ; 020F0B54 015055e2
	mov      r4, #0                   ; 020F0B58 0040a0e3
	bne      .loc_020F0B4C            ; 020F0B5C faffff1a
	ldm      ip, {r0, r1, r2}         ; 020F0B60 07009ce8
	stm      r6, {r0, r1, r2}         ; 020F0B64 070086e8
	mov      r0, r4                   ; 020F0B68 0400a0e1
	ldm      lr, {r1, r2, r3}         ; 020F0B6C 0e009ee8
	bl       Sub_020BAAD0             ; 020F0B70 d627ffeb
	add      ip, r8, #0x58            ; 020F0B74 58c088e2
	add      r3, r8, #0x60            ; 020F0B78 603088e2
	add      r2, r8, #0x5c            ; 020F0B7C 5c2088e2
	add      r1, r8, #0x5e            ; 020F0B80 5e1088e2
	add      r0, r8, #0x62            ; 020F0B84 620088e2
	mov      r5, #2                   ; 020F0B88 0250a0e3
	mov      lr, #0x3b                ; 020F0B8C 3be0a0e3
	sub      r7, sp, #0xc             ; 020F0B90 0c704de2
	str      r5, [sp, #0x6c]          ; 020F0B94 6c508de5
	add      r6, sp, #0x68            ; 020F0B98 68608de2
	mov      r5, r7                   ; 020F0B9C 0750a0e1
	str      lr, [sp, #0x7c]          ; 020F0BA0 7ce08de5
	str      r4, [sp, #0x68]          ; 020F0BA4 68408de5
	str      r4, [sp, #0x70]          ; 020F0BA8 70408de5
	str      r4, [sp, #0x74]          ; 020F0BAC 74408de5
	str      r4, [sp, #0x78]          ; 020F0BB0 78408de5
	str      ip, [sp, #0x84]          ; 020F0BB4 84c08de5
	str      r3, [sp, #0x88]          ; 020F0BB8 88308de5
	str      r2, [sp, #0x8c]          ; 020F0BBC 8c208de5
	str      r1, [sp, #0x90]          ; 020F0BC0 90108de5
	str      r0, [sp, #0x94]          ; 020F0BC4 94008de5
	mov      r4, #6                   ; 020F0BC8 0640a0e3
.loc_020F0BCC:
	ldm      r6!, {r0, r1, r2, r3}    ; 020F0BCC 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 020F0BD0 0f00a5e8
	subs     r4, r4, #1               ; 020F0BD4 014054e2
	bne      .loc_020F0BCC            ; 020F0BD8 fbffff1a
	ldm      r6, {r0, r1, r2}         ; 020F0BDC 070096e8
	stm      r5, {r0, r1, r2}         ; 020F0BE0 070085e8
	ldm      r7, {r1, r2, r3}         ; 020F0BE4 0e0097e8
	mov      r0, #1                   ; 020F0BE8 0100a0e3
	bl       Sub_020BAAD0             ; 020F0BEC b727ffeb
	bl       Sub_020BAA78             ; 020F0BF0 a027ffeb
	ldr      r0, [pc, #0x64]          ; 020F0BF4 64009fe5
	add      sp, sp, #0xd4            ; 020F0BF8 d4d08de2
	str      r0, [r8, #0x28]          ; 020F0BFC 280088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0C00 f887bde8
.loc_020F0C04:
	bl       Sub_020BAAB4             ; 020F0C04 aa27ffeb
	cmp      r0, #0                   ; 020F0C08 000050e3
	addeq    sp, sp, #0xd4            ; 020F0C0C d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0C10 f887bd08
	mov      r0, #0xa                 ; 020F0C14 0a00a0e3
	bl       ModeChange               ; 020F0C18 bb4bfeeb
	mov      r0, #0x7d0               ; 020F0C1C 7d0ea0e3
	add      sp, sp, #0xd4            ; 020F0C20 d4d08de2
	str      r0, [r8, #0x28]          ; 020F0C24 280088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0C28 f887bde8
.loc_020F0C2C:
	str      r4, [r8, #0x24]          ; 020F0C2C 244088e5
	ldr      r1, [r8, #0x20]          ; 020F0C30 201098e5
	tst      r1, #1                   ; 020F0C34 010011e3
	addeq    sp, sp, #0xd4            ; 020F0C38 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0C3C f887bd08
	bl       TaskDelete               ; 020F0C40 3421feeb
	add      sp, sp, #0xd4            ; 020F0C44 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0C48 f887bde8
	.word    0x02144A60          ; 020F0C4C
	.word    0x0000044C          ; 020F0C50
	.word    0x000008FC          ; 020F0C54
	.word    0x00002328          ; 020F0C58
	.word    0x00000834          ; 020F0C5C
	.word    0x00000C1C          ; 020F0C60


Display_020F0C64::
; General logic (not yet identified)
; arm at 0x020F0C64, 0x34 bytes, class: display
; calls: TaskGetCurrent, MsgFreeSlot, Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F0C64 08402de9
	bl       TaskGetCurrent           ; 020F0C68 3421feeb
	ldr      r1, [r0, #0x20]          ; 020F0C6C 201090e5
	tst      r1, #4                   ; 020F0C70 040011e3
	beq      .loc_020F0C80            ; 020F0C74 0100000a
	ldr      r0, [r0, #0x1c]          ; 020F0C78 1c0090e5
	bl       MsgFreeSlot              ; 020F0C7C e5d2feeb
.loc_020F0C80:
	bl       Display_02083B54         ; 020F0C80 b34bfeeb
	ldr      r0, [pc, #8]             ; 020F0C84 08009fe5
	mov      r1, #0                   ; 020F0C88 0010a0e3
	str      r1, [r0]                 ; 020F0C8C 001080e5
	pop      {r3, pc}                 ; 020F0C90 0880bde8
	.word    0x0223B564          ; 020F0C94


Sub_020F0C98::
; General logic (not yet identified)
; arm at 0x020F0C98, 0xB8 bytes
; calls: Sub_021061D0
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F0C98 f8402de9
	sub      sp, sp, #0x18            ; 020F0C9C 18d04de2
	cmp      r0, #0                   ; 020F0CA0 000050e3
	mov      r2, #0                   ; 020F0CA4 0020a0e3
	beq      .loc_020F0CE0            ; 020F0CA8 0c00000a
	mov      ip, #0x32                ; 020F0CAC 32c0a0e3
	ldr      lr, [r0]                 ; 020F0CB0 00e090e5
	ldr      r6, [r0, #4]             ; 020F0CB4 046090e5
	sub      r5, ip, #0x33            ; 020F0CB8 33504ce2
	mov      r4, #0xc                 ; 020F0CBC 0c40a0e3
	mov      r3, #6                   ; 020F0CC0 0630a0e3
	add      r2, sp, #0xc             ; 020F0CC4 0c208de2
	str      lr, [sp, #0xc]           ; 020F0CC8 0ce08de5
	strh     ip, [sp, #0x10]          ; 020F0CCC b0c1cde1
	strb     r6, [sp, #0x12]          ; 020F0CD0 1260cde5
	strb     r5, [sp, #0x13]          ; 020F0CD4 1350cde5
	strb     r4, [sp, #0x14]          ; 020F0CD8 1440cde5
	strb     r3, [sp, #0x15]          ; 020F0CDC 1530cde5
.loc_020F0CE0:
	cmp      r1, #0                   ; 020F0CE0 000051e3
	mov      r7, #0                   ; 020F0CE4 0070a0e3
	beq      .loc_020F0D20            ; 020F0CE8 0c00000a
	mov      r5, #0x32                ; 020F0CEC 3250a0e3
	ldr      r6, [r1]                 ; 020F0CF0 006091e5
	ldr      r4, [r1, #4]             ; 020F0CF4 044091e5
	sub      lr, r5, #0x33            ; 020F0CF8 33e045e2
	mov      ip, #0xc                 ; 020F0CFC 0cc0a0e3
	mov      r3, #6                   ; 020F0D00 0630a0e3
	add      r7, sp, #0               ; 020F0D04 00708de2
	str      r6, [sp]                 ; 020F0D08 00608de5
	strh     r5, [sp, #4]             ; 020F0D0C b450cde1
	strb     r4, [sp, #6]             ; 020F0D10 0640cde5
	strb     lr, [sp, #7]             ; 020F0D14 07e0cde5
	strb     ip, [sp, #8]             ; 020F0D18 08c0cde5
	strb     r3, [sp, #9]             ; 020F0D1C 0930cde5
.loc_020F0D20:
	cmp      r0, #0                   ; 020F0D20 000050e3
	cmpeq    r1, #0                   ; 020F0D24 00005103
	addeq    sp, sp, #0x18            ; 020F0D28 18d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F0D2C f880bd08
	mov      r0, r2                   ; 020F0D30 0200a0e1
	mov      r1, r7                   ; 020F0D34 0710a0e1
	bl       Sub_021061D0             ; 020F0D38 245500eb
	ldr      r1, [pc, #8]             ; 020F0D3C 08109fe5
	str      r0, [r1]                 ; 020F0D40 000081e5
	add      sp, sp, #0x18            ; 020F0D44 18d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F0D48 f880bde8
	.word    0x0223B568          ; 020F0D4C


Sub_020F0D50::
; General logic (not yet identified)
; arm at 0x020F0D50, 0x28 bytes
; calls: Sub_02106358
; called from 7 known site(s)
	.arm
	push     {r4, lr}                 ; 020F0D50 10402de9
	ldr      r4, [pc, #0x18]          ; 020F0D54 18409fe5
	ldr      r0, [r4]                 ; 020F0D58 000094e5
	cmp      r0, #0                   ; 020F0D5C 000050e3
	popeq    {r4, pc}                 ; 020F0D60 1080bd08
	bl       Sub_02106358             ; 020F0D64 7b5500eb
	mov      r0, #0                   ; 020F0D68 0000a0e3
	str      r0, [r4]                 ; 020F0D6C 000084e5
	pop      {r4, pc}                 ; 020F0D70 1080bde8
	.word    0x0223B568          ; 020F0D74


Sub_020F0D78::
; General logic (not yet identified)
; arm at 0x020F0D78, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F0D78 08402de9
	ldr      r0, [pc, #0x14]          ; 020F0D7C 14009fe5
	ldr      r0, [r0]                 ; 020F0D80 000090e5
	cmp      r0, #0                   ; 020F0D84 000050e3
	moveq    r0, #0                   ; 020F0D88 0000a003
	popeq    {r3, pc}                 ; 020F0D8C 0880bd08
	bl       TaskFindById             ; 020F0D90 f120feeb
	pop      {r3, pc}                 ; 020F0D94 0880bde8
	.word    0x0223B56C          ; 020F0D98


Sub_020F0D9C::
; Leaf function (calls nothing)
; arm at 0x020F0D9C, 0x20 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 020F0D9C 0010a0e3
	mvn      r2, #0                   ; 020F0DA0 0020e0e3
	str      r2, [r0]                 ; 020F0DA4 002080e5
	strh     r1, [r0, #8]             ; 020F0DA8 b810c0e1
	strh     r1, [r0, #0xa]           ; 020F0DAC ba10c0e1
	strh     r1, [r0, #0xc]           ; 020F0DB0 bc10c0e1
	strh     r1, [r0, #0xe]           ; 020F0DB4 be10c0e1
	bx       lr                       ; 020F0DB8 1eff2fe1


CacheMpu_020F0DBC::
; General logic (not yet identified)
; arm at 0x020F0DBC, 0x8C bytes, class: cache_mpu
; calls: CacheMpu_02079040, MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020F0DBC f0412de9
	ldr      r4, [pc, #0x74]          ; 020F0DC0 74409fe5
	mov      r8, r0                   ; 020F0DC4 0080a0e1
	ldr      r0, [r4]                 ; 020F0DC8 000094e5
	mov      r7, r1                   ; 020F0DCC 0170a0e1
	cmp      r0, #0                   ; 020F0DD0 000050e3
	movne    r0, #0                   ; 020F0DD4 0000a013
	popne    {r4, r5, r6, r7, r8, pc} ; 020F0DD8 f081bd18
	; func pointer
	ldr      r0, [pc, #0x5c]          ; 020F0DDC 5c009fe5
	; func pointer
	ldr      r1, [pc, #0x5c]          ; 020F0DE0 5c109fe5
	mov      r2, #0x200               ; 020F0DE4 022ca0e3
	bl       CacheMpu_02079040        ; 020F0DE8 9420feeb
	mov      r6, r0                   ; 020F0DEC 0060a0e1
	ldr      r0, [r6, #0x14]          ; 020F0DF0 140096e5
	mov      r5, #0                   ; 020F0DF4 0050a0e3
	str      r0, [r4]                 ; 020F0DF8 000084e5
	str      r5, [r6, #0x20]          ; 020F0DFC 205086e5
	str      r5, [r6, #0x24]          ; 020F0E00 245086e5
	mov      r1, r5                   ; 020F0E04 0510a0e1
	add      r0, r6, #0x34            ; 020F0E08 340086e2
	mov      r2, #8                   ; 020F0E0C 0820a0e3
	str      r5, [r6, #0x2c]          ; 020F0E10 2c5086e5
	bl       MiCpuFill8               ; 020F0E14 5b5cfceb
	mov      r1, r5                   ; 020F0E18 0510a0e1
	add      r0, r6, #0x3c            ; 020F0E1C 3c0086e2
	mov      r2, #0x90                ; 020F0E20 9020a0e3
	bl       MiCpuFill8               ; 020F0E24 575cfceb
	str      r7, [r6, #0x28]          ; 020F0E28 287086e5
	str      r5, [r6, #0x1c]          ; 020F0E2C 1c5086e5
	str      r8, [r6, #0x30]          ; 020F0E30 308086e5
	mov      r0, #1                   ; 020F0E34 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020F0E38 f081bde8
	.word    0x0223B56C          ; 020F0E3C
	; func pointer -> Sub_020F0EA0
	.word    0x020F0EA0          ; 020F0E40
	; func pointer -> Sub_020F15AC
	.word    0x020F15AC          ; 020F0E44


Sub_020F0E48::
; General logic (not yet identified)
; arm at 0x020F0E48, 0x18 bytes
; calls: Sub_020F0D78
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F0E48 08402de9
	bl       Sub_020F0D78             ; 020F0E4C c9ffffeb
	cmp      r0, #0                   ; 020F0E50 000050e3
	ldrne    r0, [r0, #0x20]          ; 020F0E54 20009015
	mvneq    r0, #0                   ; 020F0E58 0000e003
	pop      {r3, pc}                 ; 020F0E5C 0880bde8


Sub_020F0E60::
; General logic (not yet identified)
; arm at 0x020F0E60, 0x24 bytes
; calls: Sub_020F0D78
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F0E60 08402de9
	bl       Sub_020F0D78             ; 020F0E64 c3ffffeb
	cmp      r0, #0                   ; 020F0E68 000050e3
	moveq    r0, #0                   ; 020F0E6C 0000a003
	ldrne    r1, [r0, #0x1c]          ; 020F0E70 1c109015
	orrne    r1, r1, #1               ; 020F0E74 01108113
	strne    r1, [r0, #0x1c]          ; 020F0E78 1c108015
	movne    r0, #1                   ; 020F0E7C 0100a013
	pop      {r3, pc}                 ; 020F0E80 0880bde8


Sub_020F0E84::
; Leaf function (calls nothing)
; arm at 0x020F0E84, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F0E84 10009fe5
	ldr      r0, [r0]                 ; 020F0E88 000090e5
	cmp      r0, #0                   ; 020F0E8C 000050e3
	moveq    r0, #1                   ; 020F0E90 0100a003
	movne    r0, #0                   ; 020F0E94 0000a013
	bx       lr                       ; 020F0E98 1eff2fe1
	.word    0x0223B56C          ; 020F0E9C


Sub_020F0EA0::
; Uses multiply instructions
; arm at 0x020F0EA0, 0x70C bytes
; calls: TaskGetCurrent, CacheMpu_020F15C0, Sub_020F1840, Sub_020F1C3C, Sub_020E01E0, ScreenEffectIsIdle, Sub_020930A8, Sub_020931C0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020F0EA0 f8472de9
	sub      sp, sp, #0x104           ; 020F0EA4 41df4de2
	mov      r7, #0                   ; 020F0EA8 0070a0e3
	mov      r6, #1                   ; 020F0EAC 0160a0e3
	bl       TaskGetCurrent           ; 020F0EB0 a220feeb
	mov      r8, r0                   ; 020F0EB4 0080a0e1
	ldr      r1, [r8, #0x2c]          ; 020F0EB8 2c1098e5
	ldr      r4, [pc, #0x6e0]         ; 020F0EBC e0469fe5
	cmp      r1, r4                   ; 020F0EC0 040051e1
	bgt      .loc_020F0F10            ; 020F0EC4 110000ca
	bge      .loc_020F1390            ; 020F0EC8 300100aa
	cmp      r1, #0x3e8               ; 020F0ECC fa0f51e3
	bgt      .loc_020F0EE8            ; 020F0ED0 040000ca
	bge      .loc_020F0FB4            ; 020F0ED4 360000aa
	cmp      r1, #0                   ; 020F0ED8 000051e3
	beq      .loc_020F0F5C            ; 020F0EDC 1e00000a
	add      sp, sp, #0x104           ; 020F0EE0 41df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0EE4 f887bde8
.loc_020F0EE8:
	sub      r0, r4, #0xc8            ; 020F0EE8 c80044e2
	cmp      r1, r0                   ; 020F0EEC 000051e1
	bgt      .loc_020F0F00            ; 020F0EF0 020000ca
	beq      .loc_020F0FF4            ; 020F0EF4 3e00000a
	add      sp, sp, #0x104           ; 020F0EF8 41df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0EFC f887bde8
.loc_020F0F00:
	cmp      r1, #0x4b0               ; 020F0F00 4b0e51e3
	beq      .loc_020F1364            ; 020F0F04 1601000a
	add      sp, sp, #0x104           ; 020F0F08 41df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0F0C f887bde8
.loc_020F0F10:
	add      r0, r4, #0x320           ; 020F0F10 320e84e2
	cmp      r1, r0                   ; 020F0F14 000051e1
	bgt      .loc_020F0F30            ; 020F0F18 040000ca
	bge      .loc_020F14BC            ; 020F0F1C 660100aa
	cmp      r1, #0x7d0               ; 020F0F20 7d0e51e3
	beq      .loc_020F13D4            ; 020F0F24 2a01000a
	add      sp, sp, #0x104           ; 020F0F28 41df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0F2C f887bde8
.loc_020F0F30:
	ldr      r4, [pc, #0x670]         ; 020F0F30 70469fe5
	cmp      r1, r4                   ; 020F0F34 040051e1
	bgt      .loc_020F0F48            ; 020F0F38 020000ca
	beq      .loc_020F1530            ; 020F0F3C 7b01000a
	add      sp, sp, #0x104           ; 020F0F40 41df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0F44 f887bde8
.loc_020F0F48:
	add      r0, r4, #0x64            ; 020F0F48 640084e2
	cmp      r1, r0                   ; 020F0F4C 000051e1
	beq      .loc_020F1564            ; 020F0F50 8301000a
	add      sp, sp, #0x104           ; 020F0F54 41df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0F58 f887bde8
.loc_020F0F5C:
	add      r0, r8, #0x34            ; 020F0F5C 340088e2
	bl       CacheMpu_020F15C0        ; 020F0F60 960100eb
	ldr      r0, [r8, #0x1c]          ; 020F0F64 1c0098e5
	ldr      r1, [r8, #0x30]          ; 020F0F68 301098e5
	tst      r0, #2                   ; 020F0F6C 020010e3
	movne    r2, r6                   ; 020F0F70 0620a011
	moveq    r2, r7                   ; 020F0F74 0720a001
	add      r0, r8, #0x3c            ; 020F0F78 3c0088e2
	bl       Sub_020F1840             ; 020F0F7C 2f0200eb
	ldr      r1, [r8, #0x28]          ; 020F0F80 281098e5
	add      r0, r8, #0x3c            ; 020F0F84 3c0088e2
	bl       Sub_020F1C3C             ; 020F0F88 2b0300eb
	ldr      r0, [r8, #0xb8]          ; 020F0F8C b80098e5
	mvn      r1, #0                   ; 020F0F90 0010e0e3
	mov      r2, #1                   ; 020F0F94 0120a0e3
	bl       Sub_020E01E0             ; 020F0F98 90bcffeb
	mov      r0, #0xf                 ; 020F0F9C 0f00a0e3
	str      r0, [r8, #0xd0]          ; 020F0FA0 d00088e5
	mov      r0, #0x3e8               ; 020F0FA4 fa0fa0e3
	add      sp, sp, #0x104           ; 020F0FA8 41df8de2
	str      r0, [r8, #0x2c]          ; 020F0FAC 2c0088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0FB0 f887bde8
.loc_020F0FB4:
	mov      r0, #3                   ; 020F0FB4 0300a0e3
	bl       ScreenEffectIsIdle       ; 020F0FB8 5822feeb
	cmp      r0, #0                   ; 020F0FBC 000050e3
	addeq    sp, sp, #0x104           ; 020F0FC0 41df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F0FC4 f887bd08
	mov      r0, r7                   ; 020F0FC8 0700a0e1
	bl       Sub_020930A8             ; 020F0FCC 3588feeb
	ldr      r0, [r8, #0xb8]          ; 020F0FD0 b80098e5
	mvn      r1, #0                   ; 020F0FD4 0010e0e3
	mov      r2, r6                   ; 020F0FD8 0620a0e1
	bl       Sub_020E01E0             ; 020F0FDC 7fbcffeb
	ldr      r1, [r8, #0x1c]          ; 020F0FE0 1c1098e5
	sub      r0, r4, #0xc8            ; 020F0FE4 c80044e2
	bic      r1, r1, #4               ; 020F0FE8 0410c1e3
	str      r1, [r8, #0x1c]          ; 020F0FEC 1c1088e5
	str      r0, [r8, #0x2c]          ; 020F0FF0 2c0088e5
.loc_020F0FF4:
	bl       Sub_020931C0             ; 020F0FF4 7188feeb
	mov      sb, r0                   ; 020F0FF8 0090a0e1
	ldr      r0, [r8, #0x28]          ; 020F0FFC 280098e5
	ldr      r1, [r8, #0x40]          ; 020F1000 401098e5
	ldr      r2, [r8, #0x3c]          ; 020F1004 3c2098e5
	bl       Sub_020F1DBC             ; 020F1008 6b0300eb
	bl       Thunk_0207B370           ; 020F100C d728feeb
	cmp      r0, #0                   ; 020F1010 000050e3
	beq      .loc_020F1070            ; 020F1014 1500000a
	bl       TouchGetX                ; 020F1018 e428feeb
	mov      r4, r0                   ; 020F101C 0040a0e1
	bl       TouchGetY                ; 020F1020 e628feeb
	mov      r3, r0                   ; 020F1024 0030a0e1
	mov      r2, r4                   ; 020F1028 0420a0e1
	ldr      r0, [r8, #0xb8]          ; 020F102C b80098e5
	mvn      r1, #0                   ; 020F1030 0010e0e3
	bl       CacheMpu_020E00F0        ; 020F1034 2dbcffeb
	cmp      r0, #0                   ; 020F1038 000050e3
	bne      .loc_020F1050            ; 020F103C 0300001a
	mov      r0, #2                   ; 020F1040 0200a0e3
	mvn      sb, #1                   ; 020F1044 0190e0e3
	bl       SoundEffectPlay          ; 020F1048 616cfeeb
	b        .loc_020F1070            ; 020F104C 070000ea
.loc_020F1050:
	cmp      r0, #1                   ; 020F1050 010050e3
	bne      .loc_020F1070            ; 020F1054 0500001a
	ldr      r0, [r8, #0x3c]          ; 020F1058 3c0098e5
	cmp      r0, #0                   ; 020F105C 000050e3
	ldrgt    r0, [r8, #0x1c]          ; 020F1060 1c0098c5
	mvngt    sb, #1                   ; 020F1064 0190e0c3
	orrgt    r0, r0, #4               ; 020F1068 040080c3
	strgt    r0, [r8, #0x1c]          ; 020F106C 1c0088c5
.loc_020F1070:
	bl       Sub_020931F0             ; 020F1070 5e88feeb
	cmp      r0, #0                   ; 020F1074 000050e3
	ldrne    r0, [r8, #0x3c]          ; 020F1078 3c009815
	cmpne    r0, #0                   ; 020F107C 00005013
	ldrgt    r0, [r8, #0x1c]          ; 020F1080 1c0098c5
	mvngt    sb, #1                   ; 020F1084 0190e0c3
	orrgt    r0, r0, #4               ; 020F1088 040080c3
	strgt    r0, [r8, #0x1c]          ; 020F108C 1c0088c5
	bl       PadGetHeld               ; 020F1090 c624feeb
	tst      r0, #0xf0                ; 020F1094 f00010e3
	bne      .loc_020F10C0            ; 020F1098 0800001a
	bl       Sub_020936E4             ; 020F109C 9089feeb
	cmp      r0, #0                   ; 020F10A0 000050e3
	bne      .loc_020F10C0            ; 020F10A4 0500001a
	bl       Sub_020EE21C             ; 020F10A8 5bf4ffeb
	cmp      r0, #0                   ; 020F10AC 000050e3
	beq      .loc_020F10C0            ; 020F10B0 0200000a
	bl       Sub_020ECFF8             ; 020F10B4 cfefffeb
	cmp      r0, #0                   ; 020F10B8 000050e3
	bne      .loc_020F10C8            ; 020F10BC 0100001a
.loc_020F10C0:
	str      r7, [r8, #0xd0]          ; 020F10C0 d07088e5
	b        .loc_020F10D8            ; 020F10C4 030000ea
.loc_020F10C8:
	ldr      r0, [r8, #0xd0]          ; 020F10C8 d00098e5
	cmp      r0, #0xf                 ; 020F10CC 0f0050e3
	addlt    r0, r0, #1               ; 020F10D0 010080b2
	strlt    r0, [r8, #0xd0]          ; 020F10D4 d00088b5
.loc_020F10D8:
	cmn      sb, #3                   ; 020F10D8 030079e3
	movne    r0, #0xf                 ; 020F10DC 0f00a013
	strne    r0, [r8, #0xd0]          ; 020F10E0 d0008815
	ldr      r0, [r8, #0x3c]          ; 020F10E4 3c0098e5
	cmp      r0, #0                   ; 020F10E8 000050e3
	ble      .loc_020F1120            ; 020F10EC 0b0000da
	ldr      r0, [r8, #0xd0]          ; 020F10F0 d00098e5
	cmp      r0, #0xf                 ; 020F10F4 0f0050e3
	bne      .loc_020F1120            ; 020F10F8 0800001a
	ldr      r0, [r8, #0x28]          ; 020F10FC 280098e5
	ldr      r1, [r8, #0x38]          ; 020F1100 381098e5
	ldr      r0, [r0]                 ; 020F1104 000090e5
	cmp      r1, r0                   ; 020F1108 000051e1
	beq      .loc_020F1120            ; 020F110C 0300000a
	str      r0, [r8, #0x38]          ; 020F1110 380088e5
	bl       Sub_020EE274             ; 020F1114 56f4ffeb
	ldr      r0, [r8, #0x38]          ; 020F1118 380098e5
	bl       Sub_020ED050             ; 020F111C cbefffeb
.loc_020F1120:
	cmn      sb, #3                   ; 020F1120 030079e3
	addeq    sp, sp, #0x104           ; 020F1124 41df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F1128 f887bd08
	mov      r0, r6                   ; 020F112C 0600a0e1
	bl       Sub_020930A8             ; 020F1130 dc87feeb
	sub      r0, r6, #3               ; 020F1134 030046e2
	cmp      sb, r0                   ; 020F1138 000059e1
	bne      .loc_020F1164            ; 020F113C 0800001a
	ldr      r0, [r8, #0x1c]          ; 020F1140 1c0098e5
	add      sp, sp, #0x104           ; 020F1144 41df8de2
	tst      r0, #4                   ; 020F1148 040010e3
	movne    r0, #0x7d0               ; 020F114C 7d0ea013
	strne    r0, [r8, #0x2c]          ; 020F1150 2c008815
	ldreq    r0, [pc, #0x44c]         ; 020F1154 4c049f05
	streq    r6, [r8, #0x24]          ; 020F1158 24608805
	streq    r0, [r8, #0x2c]          ; 020F115C 2c008805
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F1160 f887bde8
.loc_020F1164:
	sub      r5, r6, #2               ; 020F1164 025046e2
	mov      r4, #0                   ; 020F1168 0040a0e3
	ldr      r0, [r8, #0xb8]          ; 020F116C b80098e5
	mov      r1, r5                   ; 020F1170 0510a0e1
	mov      r2, r4                   ; 020F1174 0420a0e1
	bl       Sub_020E01E0             ; 020F1178 18bcffeb
	mov      r0, r6                   ; 020F117C 0600a0e1
	str      sb, [r8, #0xb0]          ; 020F1180 b09088e5
	bl       Sub_02080E98             ; 020F1184 433ffeeb
	mov      r1, #0x12                ; 020F1188 1210a0e3
	str      r0, [r8, #0xcc]          ; 020F118C cc0088e5
	mul      sl, sb, r1               ; 020F1190 99010ae0
	ldr      r0, [r8, #0x40]          ; 020F1194 400098e5
	add      r0, r0, sl               ; 020F1198 0a0080e0
	ldrb     r0, [r0, #7]             ; 020F119C 0700d0e5
	cmp      r0, #0                   ; 020F11A0 000050e3
	beq      .loc_020F12C0            ; 020F11A4 4500000a
	str      r4, [sp, #8]             ; 020F11A8 08408de5
	ldr      r0, [r8, #0x40]          ; 020F11AC 400098e5
	add      r0, r0, sl               ; 020F11B0 0a0080e0
	ldrb     r0, [r0, #7]             ; 020F11B4 0700d0e5
	tst      r0, #4                   ; 020F11B8 040010e3
	beq      .loc_020F11D4            ; 020F11BC 0400000a
	ldr      r0, [r8, #0x30]          ; 020F11C0 300098e5
	mov      r1, #0x14                ; 020F11C4 1410a0e3
	bl       MsgGetString             ; 020F11C8 a7d1feeb
	mov      r4, r0                   ; 020F11CC 0040a0e1
	str      r4, [sp, #8]             ; 020F11D0 08408de5
.loc_020F11D4:
	ldr      r0, [r8, #0x40]          ; 020F11D4 400098e5
	add      r0, r0, sl               ; 020F11D8 0a0080e0
	ldrb     r0, [r0, #7]             ; 020F11DC 0700d0e5
	tst      r0, #2                   ; 020F11E0 020010e3
	beq      .loc_020F11FC            ; 020F11E4 0400000a
	ldr      r0, [r8, #0x30]          ; 020F11E8 300098e5
	mov      r1, #0x13                ; 020F11EC 1310a0e3
	bl       MsgGetString             ; 020F11F0 9dd1feeb
	mov      r4, r0                   ; 020F11F4 0040a0e1
	str      r4, [sp, #8]             ; 020F11F8 08408de5
.loc_020F11FC:
	ldr      r0, [r8, #0x40]          ; 020F11FC 400098e5
	add      r0, r0, sl               ; 020F1200 0a0080e0
	ldrb     r0, [r0, #7]             ; 020F1204 0700d0e5
	tst      r0, #1                   ; 020F1208 010010e3
	beq      .loc_020F1224            ; 020F120C 0400000a
	ldr      r0, [r8, #0x30]          ; 020F1210 300098e5
	mov      r1, #0x12                ; 020F1214 1210a0e3
	bl       MsgGetString             ; 020F1218 93d1feeb
	mov      r4, r0                   ; 020F121C 0040a0e1
	str      r4, [sp, #8]             ; 020F1220 08408de5
.loc_020F1224:
	cmp      r4, #0                   ; 020F1224 000054e3
	bne      .loc_020F123C            ; 020F1228 0300001a
	mov      r0, #0                   ; 020F122C 0000a0e3
	bl       MsgGetStringBank7        ; 020F1230 8f5400eb
	mov      r4, r0                   ; 020F1234 0040a0e1
	str      r4, [sp, #8]             ; 020F1238 08408de5
.loc_020F123C:
	mov      r0, #0x10                ; 020F123C 1000a0e3
	orr      r5, r0, #0x200000        ; 020F1240 025680e3
	sub      r4, r7, #1               ; 020F1244 014047e2
	mov      sl, #0xb                 ; 020F1248 0ba0a0e3
	mov      sb, #0xc                 ; 020F124C 0c90a0e3
	mov      r6, #0xd                 ; 020F1250 0d60a0e3
	mov      r3, #0xf                 ; 020F1254 0f30a0e3
	add      r0, sp, #0xb8            ; 020F1258 b8008de2
	add      r2, sp, #8               ; 020F125C 08208de2
	mov      r1, r7                   ; 020F1260 0710a0e1
	str      r7, [sp, #0xb8]          ; 020F1264 b8708de5
	str      r7, [sp, #0xbc]          ; 020F1268 bc708de5
	str      r4, [sp, #0xc0]          ; 020F126C c0408de5
	strb     sl, [sp, #0xc4]          ; 020F1270 c4a0cde5
	strb     sb, [sp, #0xc5]          ; 020F1274 c590cde5
	strb     r6, [sp, #0xc6]          ; 020F1278 c660cde5
	str      r7, [sp, #0xc8]          ; 020F127C c8708de5
	str      r7, [sp, #0xcc]          ; 020F1280 cc708de5
	str      r7, [sp, #0xdc]          ; 020F1284 dc708de5
	str      r7, [sp, #0xe4]          ; 020F1288 e4708de5
	str      r5, [sp, #0xe0]          ; 020F128C e0508de5
	strb     r3, [sp, #0xec]          ; 020F1290 ec30cde5
	bl       MsgWindowOpen            ; 020F1294 099ffeeb
	ldr      r0, [r8, #0xb8]          ; 020F1298 b80098e5
	mov      r1, r4                   ; 020F129C 0410a0e1
	mov      r2, r7                   ; 020F12A0 0720a0e1
	bl       Sub_020E01E0             ; 020F12A4 cdbbffeb
	mov      r0, #3                   ; 020F12A8 0300a0e3
	bl       SoundEffectPlay          ; 020F12AC c86bfeeb
	mov      r0, #0x4b0               ; 020F12B0 4b0ea0e3
	add      sp, sp, #0x104           ; 020F12B4 41df8de2
	str      r0, [r8, #0x2c]          ; 020F12B8 2c0088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F12BC f887bde8
.loc_020F12C0:
	ldr      r0, [r8, #0x30]          ; 020F12C0 300098e5
	mov      r1, #0x15                ; 020F12C4 1510a0e3
	bl       MsgGetString             ; 020F12C8 67d1feeb
	mov      r7, r0                   ; 020F12CC 0070a0e1
	ldr      r0, [r8, #0x30]          ; 020F12D0 300098e5
	mov      r1, #0x16                ; 020F12D4 1610a0e3
	bl       MsgGetString             ; 020F12D8 63d1feeb
	str      r0, [sp]                 ; 020F12DC 00008de5
	ldr      r0, [r8, #0x30]          ; 020F12E0 300098e5
	mov      r1, #0x17                ; 020F12E4 1710a0e3
	bl       MsgGetString             ; 020F12E8 5fd1feeb
	str      r0, [sp, #4]             ; 020F12EC 04008de5
	orr      r0, r6, #0x10000         ; 020F12F0 010886e3
	str      r0, [sp, #0x94]          ; 020F12F4 94008de5
	add      r0, r8, #0xb4            ; 020F12F8 b40088e2
	str      r0, [sp, #0x90]          ; 020F12FC 90008de5
	mov      r0, #0xb                 ; 020F1300 0b00a0e3
	str      r6, [sp, #0x84]          ; 020F1304 84608de5
	strb     r0, [sp, #0x78]          ; 020F1308 7800cde5
	mov      r6, #0xc                 ; 020F130C 0c60a0e3
	mov      r0, #0xd                 ; 020F1310 0d00a0e3
	strb     r0, [sp, #0x7a]          ; 020F1314 7a00cde5
	mov      r1, r7                   ; 020F1318 0710a0e1
	str      r4, [sp, #0x6c]          ; 020F131C 6c408de5
	str      r4, [sp, #0x70]          ; 020F1320 70408de5
	str      r5, [sp, #0x74]          ; 020F1324 74508de5
	str      r4, [sp, #0x7c]          ; 020F1328 7c408de5
	str      r4, [sp, #0x80]          ; 020F132C 80408de5
	str      r4, [sp, #0x98]          ; 020F1330 98408de5
	strb     r6, [sp, #0x79]          ; 020F1334 7960cde5
	add      r0, sp, #0x6c            ; 020F1338 6c008de2
	add      r2, sp, #0               ; 020F133C 00208de2
	bl       MsgWindowOpen            ; 020F1340 de9efeeb
	ldr      r0, [r8, #0xb8]          ; 020F1344 b80098e5
	mov      r1, r5                   ; 020F1348 0510a0e1
	mov      r2, r4                   ; 020F134C 0420a0e1
	bl       Sub_020E01E0             ; 020F1350 a2bbffeb
	rsb      r0, r6, #0x520           ; 020F1354 520e66e2
	add      sp, sp, #0x104           ; 020F1358 41df8de2
	str      r0, [r8, #0x2c]          ; 020F135C 2c0088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F1360 f887bde8
.loc_020F1364:
	bl       MsgWindowIsClosed        ; 020F1364 ffa5feeb
	cmp      r0, #0                   ; 020F1368 000050e3
	addeq    sp, sp, #0x104           ; 020F136C 41df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F1370 f887bd08
	ldr      r1, [r8, #0xcc]          ; 020F1374 cc1098e5
	mov      r0, r6                   ; 020F1378 0600a0e1
	bl       Sub_02080EC0             ; 020F137C cf3efeeb
	mov      r0, #0x3e8               ; 020F1380 fa0fa0e3
	add      sp, sp, #0x104           ; 020F1384 41df8de2
	str      r0, [r8, #0x2c]          ; 020F1388 2c0088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F138C f887bde8
.loc_020F1390:
	bl       MsgWindowIsClosed        ; 020F1390 f4a5feeb
	cmp      r0, #0                   ; 020F1394 000050e3
	addeq    sp, sp, #0x104           ; 020F1398 41df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F139C f887bd08
	ldr      r1, [r8, #0xcc]          ; 020F13A0 cc1098e5
	mov      r0, r6                   ; 020F13A4 0600a0e1
	bl       Sub_02080EC0             ; 020F13A8 c43efeeb
	ldr      r0, [r8, #0xb4]          ; 020F13AC b40098e5
	add      sp, sp, #0x104           ; 020F13B0 41df8de2
	cmp      r0, #1                   ; 020F13B4 010050e3
	moveq    r0, #0x3e8               ; 020F13B8 fa0fa003
	streq    r0, [r8, #0x2c]          ; 020F13BC 2c008805
	movne    r1, #2                   ; 020F13C0 0210a013
	ldrne    r0, [pc, #0x1dc]         ; 020F13C4 dc019f15
	strne    r1, [r8, #0x24]          ; 020F13C8 24108815
	strne    r0, [r8, #0x2c]          ; 020F13CC 2c008815
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F13D0 f887bde8
.loc_020F13D4:
	mov      r6, #0xc                 ; 020F13D4 0c60a0e3
	ldr      r0, [r8, #0x30]          ; 020F13D8 300098e5
	mov      r1, r6                   ; 020F13DC 0610a0e1
	bl       MsgGetString             ; 020F13E0 21d1feeb
	mov      r5, r0                   ; 020F13E4 0050a0e1
	mov      r4, #0xd                 ; 020F13E8 0d40a0e3
	ldr      r0, [r8, #0x30]          ; 020F13EC 300098e5
	mov      r1, r4                   ; 020F13F0 0410a0e1
	bl       MsgGetString             ; 020F13F4 1cd1feeb
	str      r0, [sp, #0xc]           ; 020F13F8 0c008de5
	ldr      r0, [r8, #0x30]          ; 020F13FC 300098e5
	mov      r1, #0xe                 ; 020F1400 0e10a0e3
	bl       MsgGetString             ; 020F1404 18d1feeb
	str      r0, [sp, #0x10]          ; 020F1408 10008de5
	ldr      r0, [r8, #0x30]          ; 020F140C 300098e5
	mov      r1, #0xf                 ; 020F1410 0f10a0e3
	bl       MsgGetString             ; 020F1414 14d1feeb
	str      r0, [sp, #0x14]          ; 020F1418 14008de5
	ldr      r0, [r8, #0x30]          ; 020F141C 300098e5
	mov      r1, #0x10                ; 020F1420 1010a0e3
	bl       MsgGetString             ; 020F1424 10d1feeb
	str      r0, [sp, #0x18]          ; 020F1428 18008de5
	ldr      r0, [r8, #0x30]          ; 020F142C 300098e5
	mov      r1, #0x11                ; 020F1430 1110a0e3
	bl       MsgGetString             ; 020F1434 0cd1feeb
	strb     r4, [sp, #0x2e]          ; 020F1438 2e40cde5
	sub      r4, r7, #1               ; 020F143C 014047e2
	str      r0, [sp, #0x1c]          ; 020F1440 1c008de5
	mov      r0, #0xb                 ; 020F1444 0b00a0e3
	mov      r1, r5                   ; 020F1448 0510a0e1
	strb     r6, [sp, #0x2d]          ; 020F144C 2d60cde5
	str      r7, [sp, #0x20]          ; 020F1450 20708de5
	str      r7, [sp, #0x24]          ; 020F1454 24708de5
	str      r7, [sp, #0x30]          ; 020F1458 30708de5
	str      r4, [sp, #0x28]          ; 020F145C 28408de5
	strb     r0, [sp, #0x2c]          ; 020F1460 2c00cde5
	ldr      r0, [r8, #0x28]          ; 020F1464 280098e5
	add      r2, r8, #0xb4            ; 020F1468 b42088e2
	ldrsh    r3, [r0, #8]             ; 020F146C f830d0e1
	mov      r0, #0x200               ; 020F1470 020ca0e3
	orr      r0, r0, #0x10000         ; 020F1474 010880e3
	mov      r5, #4                   ; 020F1478 0450a0e3
	str      r2, [sp, #0x44]          ; 020F147C 44208de5
	str      r0, [sp, #0x48]          ; 020F1480 48008de5
	str      r3, [sp, #0x34]          ; 020F1484 34308de5
	str      r7, [sp, #0x4c]          ; 020F1488 4c708de5
	str      r5, [sp, #0x38]          ; 020F148C 38508de5
	add      r0, sp, #0x20            ; 020F1490 20008de2
	add      r2, sp, #0xc             ; 020F1494 0c208de2
	bl       MsgWindowOpen            ; 020F1498 889efeeb
	ldr      r0, [r8, #0xb8]          ; 020F149C b80098e5
	mov      r1, r4                   ; 020F14A0 0410a0e1
	mov      r2, r7                   ; 020F14A4 0720a0e1
	bl       Sub_020E01E0             ; 020F14A8 4cbbffeb
	add      r0, r5, #0x830           ; 020F14AC 830e85e2
	add      sp, sp, #0x104           ; 020F14B0 41df8de2
	str      r0, [r8, #0x2c]          ; 020F14B4 2c0088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F14B8 f887bde8
.loc_020F14BC:
	bl       MsgWindowIsClosed        ; 020F14BC a9a5feeb
	cmp      r0, #0                   ; 020F14C0 000050e3
	addeq    sp, sp, #0x104           ; 020F14C4 41df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F14C8 f887bd08
	ldr      r2, [r8, #0xb4]          ; 020F14CC b42098e5
	cmp      r2, #4                   ; 020F14D0 040052e3
	bge      .loc_020F1510            ; 020F14D4 0d0000aa
	ldr      r1, [r8, #0x28]          ; 020F14D8 281098e5
	ldrsh    r0, [r1, #8]             ; 020F14DC f800d1e1
	cmp      r0, r2                   ; 020F14E0 020050e1
	beq      .loc_020F1510            ; 020F14E4 0900000a
	strh     r2, [r1, #8]             ; 020F14E8 b820c1e1
	ldr      r1, [r8, #0x28]          ; 020F14EC 281098e5
	ldr      r0, [r8, #0x40]          ; 020F14F0 400098e5
	ldrsh    r2, [r1, #8]             ; 020F14F4 f820d1e1
	ldr      r1, [r8, #0x3c]          ; 020F14F8 3c1098e5
	bl       Sub_020F1E24             ; 020F14FC 480200eb
	ldr      r0, [r8, #0x3c]          ; 020F1500 3c0098e5
	lsl      r0, r0, #0x10            ; 020F1504 0008a0e1
	asr      r0, r0, #0x10            ; 020F1508 4008a0e1
	bl       Sub_02092F8C             ; 020F150C 9e86feeb
.loc_020F1510:
	ldr      r0, [r8, #0xb8]          ; 020F1510 b80098e5
	mvn      r1, #0                   ; 020F1514 0010e0e3
	mov      r2, #1                   ; 020F1518 0120a0e3
	bl       Sub_020E01E0             ; 020F151C 2fbbffeb
	mov      r0, #0x3e8               ; 020F1520 fa0fa0e3
	add      sp, sp, #0x104           ; 020F1524 41df8de2
	str      r0, [r8, #0x2c]          ; 020F1528 2c0088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F152C f887bde8
.loc_020F1530:
	ldr      r0, [r8, #0x24]          ; 020F1530 240098e5
	str      r0, [r8, #0x20]          ; 020F1534 200088e5
	ldr      r0, [r8, #0x1c]          ; 020F1538 1c0098e5
	tst      r0, #1                   ; 020F153C 010010e3
	addeq    sp, sp, #0x104           ; 020F1540 41df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F1544 f887bd08
	bl       Sub_020F1CFC             ; 020F1548 eb0100eb
	bl       Sub_020EE234             ; 020F154C 38f3ffeb
	bl       Sub_020ED010             ; 020F1550 aeeeffeb
	add      r0, r4, #0x64            ; 020F1554 640084e2
	add      sp, sp, #0x104           ; 020F1558 41df8de2
	str      r0, [r8, #0x2c]          ; 020F155C 2c0088e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F1560 f887bde8
.loc_020F1564:
	bl       Sub_020EE258             ; 020F1564 3bf3ffeb
	cmp      r0, #0                   ; 020F1568 000050e3
	addeq    sp, sp, #0x104           ; 020F156C 41df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F1570 f887bd08
	bl       Sub_020ED034             ; 020F1574 aeeeffeb
	cmp      r0, #0                   ; 020F1578 000050e3
	addeq    sp, sp, #0x104           ; 020F157C 41df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F1580 f887bd08
	add      r0, r8, #0x34            ; 020F1584 340088e2
	bl       Sub_020F1D14             ; 020F1588 e10100eb
	add      r0, r8, #0x3c            ; 020F158C 3c0088e2
	bl       Sub_020F1D38             ; 020F1590 e80100eb
	mov      r0, r8                   ; 020F1594 0800a0e1
	bl       TaskDelete               ; 020F1598 de1efeeb
	add      sp, sp, #0x104           ; 020F159C 41df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F15A0 f887bde8
	.word    0x00000514          ; 020F15A4
	.word    0x00002328          ; 020F15A8


Sub_020F15AC::
; Leaf function (calls nothing)
; arm at 0x020F15AC, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020F15AC 08009fe5
	mov      r1, #0                   ; 020F15B0 0010a0e3
	str      r1, [r0]                 ; 020F15B4 001080e5
	bx       lr                       ; 020F15B8 1eff2fe1
	.word    0x0223B56C          ; 020F15BC


CacheMpu_020F15C0::
; General logic (not yet identified)
; arm at 0x020F15C0, 0xF4 bytes, class: cache_mpu
; calls: ObjCreate, CacheMpu_020EE1D0, CacheMpu_020ECFAC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F15C0 f8402de9
	sub      sp, sp, #0x58            ; 020F15C4 58d04de2
	mov      r7, #0                   ; 020F15C8 0070a0e3
	mov      r2, #0x61                ; 020F15CC 6120a0e3
	mov      r1, #0x14                ; 020F15D0 1410a0e3
	mov      r6, #3                   ; 020F15D4 0360a0e3
	mov      r4, r0                   ; 020F15D8 0040a0e1
	str      r2, [sp, #0x34]          ; 020F15DC 34208de5
	mov      r5, #1                   ; 020F15E0 0150a0e3
	strb     r1, [sp, #0x4c]          ; 020F15E4 4c10cde5
	add      r0, sp, #0x34            ; 020F15E8 34008de2
	str      r7, [sp, #0x38]          ; 020F15EC 38708de5
	str      r7, [sp, #0x3c]          ; 020F15F0 3c708de5
	strb     r6, [sp, #0x4d]          ; 020F15F4 4d60cde5
	str      r0, [sp]                 ; 020F15F8 00008de5
	mov      r1, r5                   ; 020F15FC 0510a0e1
	mov      r2, r7                   ; 020F1600 0720a0e1
	mov      r3, r7                   ; 020F1604 0730a0e1
	mov      r0, #0x1a                ; 020F1608 1a00a0e3
	bl       ObjCreate                ; 020F160C e64cfeeb
	str      r0, [r4]                 ; 020F1610 000084e5
	sub      r0, r5, #2               ; 020F1614 020045e2
	str      r0, [r4, #4]             ; 020F1618 040084e5
	mov      lr, #2                   ; 020F161C 02e0a0e3
	mov      ip, #6                   ; 020F1620 06c0a0e3
	mov      r4, #0xa                 ; 020F1624 0a40a0e3
	mov      r3, #0xb                 ; 020F1628 0b30a0e3
	mov      r2, #7                   ; 020F162C 0720a0e3
	mov      r1, #8                   ; 020F1630 0810a0e3
	add      r0, sp, #0x1c            ; 020F1634 1c008de2
	str      r5, [sp, #0x1c]          ; 020F1638 1c508de5
	str      lr, [sp, #0x20]          ; 020F163C 20e08de5
	strh     r5, [sp, #0x24]          ; 020F1640 b452cde1
	strh     ip, [sp, #0x26]          ; 020F1644 b6c2cde1
	strb     r4, [sp, #0x28]          ; 020F1648 2840cde5
	strb     r3, [sp, #0x29]          ; 020F164C 2930cde5
	strb     lr, [sp, #0x2a]          ; 020F1650 2ae0cde5
	strb     r7, [sp, #0x2b]          ; 020F1654 2b70cde5
	strh     r5, [sp, #0x2c]          ; 020F1658 bc52cde1
	strb     r5, [sp, #0x2e]          ; 020F165C 2e50cde5
	strb     lr, [sp, #0x2f]          ; 020F1660 2fe0cde5
	strb     r6, [sp, #0x30]          ; 020F1664 3060cde5
	strb     r2, [sp, #0x31]          ; 020F1668 3120cde5
	strb     r1, [sp, #0x32]          ; 020F166C 3210cde5
	bl       CacheMpu_020EE1D0        ; 020F1670 d6f2ffeb
	mov      r2, #0xc8                ; 020F1674 c820a0e3
	mov      r1, #0x98                ; 020F1678 9810a0e3
	add      r0, sp, #4               ; 020F167C 04008de2
	str      r5, [sp, #4]             ; 020F1680 04508de5
	str      r7, [sp, #8]             ; 020F1684 08708de5
	str      r2, [sp, #0xc]           ; 020F1688 0c208de5
	str      r1, [sp, #0x10]          ; 020F168C 10108de5
	strb     r4, [sp, #0x14]          ; 020F1690 1440cde5
	strb     r7, [sp, #0x15]          ; 020F1694 1570cde5
	strb     r6, [sp, #0x16]          ; 020F1698 1660cde5
	strb     r7, [sp, #0x18]          ; 020F169C 1870cde5
	strb     r6, [sp, #0x17]          ; 020F16A0 1760cde5
	strb     r4, [sp, #0x19]          ; 020F16A4 1940cde5
	bl       CacheMpu_020ECFAC        ; 020F16A8 3feeffeb
	add      sp, sp, #0x58            ; 020F16AC 58d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F16B0 f880bde8


Sub_020F16B4::
; References strings: "%03d"
; Uses multiply instructions
; Contains a loop
; arm at 0x020F16B4, 0x18C bytes
; calls: Sub_02093754, Sub_0209310C, SpeciesGetInfo, Sub_0209320C, MsgGetStringBank7, Sub_02093398, Sub_0201B7F0, Sub_020E9B74
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F16B4 f84f2de9
	sub      sp, sp, #0x18            ; 020F16B8 18d04de2
	bl       Sub_02093754             ; 020F16BC 2488feeb
	mov      r8, r0                   ; 020F16C0 0080a0e1
	add      r0, sp, #0xc             ; 020F16C4 0c008de2
	add      r1, sp, #0xa             ; 020F16C8 0a108de2
	add      r2, sp, #8               ; 020F16CC 08208de2
	bl       Sub_0209310C             ; 020F16D0 8d86feeb
	ldrsh    r0, [sp, #0xc]           ; 020F16D4 fc00dde1
	mov      r5, #0                   ; 020F16D8 0050a0e3
	cmp      r0, #0                   ; 020F16DC 000050e3
	addle    sp, sp, #0x18            ; 020F16E0 18d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F16E4 f88fbdd8
	add      r0, r8, #0x3e            ; 020F16E8 3e0088e2
	add      fp, r8, #8               ; 020F16EC 08b088e2
	str      r0, [sp, #4]             ; 020F16F0 04008de5
	add      r4, sp, #0xe             ; 020F16F4 0e408de2
.loc_020F16F8:
	ldrsh    r0, [sp, #0xa]           ; 020F16F8 fa00dde1
	ldr      r2, [r8, #4]             ; 020F16FC 042098e5
	add      r1, r5, r0               ; 020F1700 001085e0
	mov      r0, #0x12                ; 020F1704 1200a0e3
	mul      r0, r1, r0               ; 020F1708 910000e0
	add      r6, r2, r0               ; 020F170C 006082e0
	ldrsh    r0, [r2, r0]             ; 020F1710 f00092e1
	bl       SpeciesGetInfo           ; 020F1714 2fecfeeb
	mov      sb, r0                   ; 020F1718 0090a0e1
	ldrb     r0, [r6, #7]             ; 020F171C 0700d6e5
	ldr      r1, [sb]                 ; 020F1720 001099e5
	cmp      r0, #0                   ; 020F1724 000050e3
	movne    r0, #1                   ; 020F1728 0100a013
	moveq    r0, #0                   ; 020F172C 0000a003
	lsl      r0, r0, #0x10            ; 020F1730 0008a0e1
	asr      r7, r0, #0x10            ; 020F1734 4078a0e1
	ldrsb    r1, [r1, #3]             ; 020F1738 d310d1e1
	mov      r0, r5                   ; 020F173C 0500a0e1
	bl       Sub_0209320C             ; 020F1740 b186feeb
	ldr      r0, [sb, #4]             ; 020F1744 040099e5
	ldrsh    r0, [r0, #0xe]           ; 020F1748 fe00d0e1
	bl       MsgGetStringBank7        ; 020F174C 485300eb
	str      r0, [sp]                 ; 020F1750 00008de5
	mov      r0, r5                   ; 020F1754 0500a0e1
	mov      r1, #0                   ; 020F1758 0010a0e3
	mov      r2, #0x18                ; 020F175C 1820a0e3
	mov      r3, r7                   ; 020F1760 0730a0e1
	bl       Sub_02093398             ; 020F1764 0b87feeb
	; ptr 0x0215B090
	ldr      r0, [pc, #0xc4]          ; 020F1768 c4009fe5
	mov      r1, #1                   ; 020F176C 0110a0e3
	str      r0, [sp]                 ; 020F1770 00008de5
	mov      r0, r5                   ; 020F1774 0500a0e1
	mov      r2, #0x68                ; 020F1778 6820a0e3
	mov      r3, r7                   ; 020F177C 0730a0e1
	bl       Sub_02093398             ; 020F1780 0487feeb
	ldrsh    r3, [r6, #2]             ; 020F1784 f230d6e1
	; string "%03d"
	ldr      r2, [pc, #0xa8]          ; 020F1788 a8209fe5
	mov      r0, r4                   ; 020F178C 0400a0e1
	mov      r1, #8                   ; 020F1790 0810a0e3
	bl       Sub_0201B7F0             ; 020F1794 15a8fceb
	add      sb, r5, r5, lsl #3       ; 020F1798 859185e0
	add      sl, fp, sb               ; 020F179C 09a08be0
	mov      r0, #1                   ; 020F17A0 0100a0e3
	mov      r1, r4                   ; 020F17A4 0410a0e1
	mov      r2, sl                   ; 020F17A8 0a20a0e1
	mov      r3, #9                   ; 020F17AC 0930a0e3
	bl       Sub_020E9B74             ; 020F17B0 efe0ffeb
	str      sl, [sp]                 ; 020F17B4 00a08de5
	mov      r0, r5                   ; 020F17B8 0500a0e1
	mov      r1, #2                   ; 020F17BC 0210a0e3
	mov      r2, #0x78                ; 020F17C0 7820a0e3
	mov      r3, r7                   ; 020F17C4 0730a0e1
	bl       Sub_02093398             ; 020F17C8 f286feeb
	ldrsh    r3, [r6, #4]             ; 020F17CC f430d6e1
	; ptr 0x0215B0A0
	ldr      r2, [pc, #0x64]          ; 020F17D0 64209fe5
	mov      r0, r4                   ; 020F17D4 0400a0e1
	mov      r1, #8                   ; 020F17D8 0810a0e3
	bl       Sub_0201B7F0             ; 020F17DC 03a8fceb
	ldr      r0, [sp, #4]             ; 020F17E0 04009de5
	mov      r1, r4                   ; 020F17E4 0410a0e1
	add      r6, r0, sb               ; 020F17E8 096080e0
	mov      r0, #3                   ; 020F17EC 0300a0e3
	mov      r2, r6                   ; 020F17F0 0620a0e1
	mov      r3, #9                   ; 020F17F4 0930a0e3
	bl       Sub_020E9B74             ; 020F17F8 dde0ffeb
	str      r6, [sp]                 ; 020F17FC 00608de5
	mov      r3, r7                   ; 020F1800 0730a0e1
	mov      r0, r5                   ; 020F1804 0500a0e1
	mov      r1, #3                   ; 020F1808 0310a0e3
	mov      r2, #0xb0                ; 020F180C b020a0e3
	bl       Sub_02093398             ; 020F1810 e086feeb
	add      r0, r5, #1               ; 020F1814 010085e2
	lsl      r0, r0, #0x10            ; 020F1818 0008a0e1
	ldrsh    r1, [sp, #0xc]           ; 020F181C fc10dde1
	asr      r5, r0, #0x10            ; 020F1820 4058a0e1
	cmp      r1, r0, asr #16          ; 020F1824 400851e1
	bgt      .loc_020F16F8            ; 020F1828 b2ffffca
	add      sp, sp, #0x18            ; 020F182C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F1830 f88fbde8
	.word    0x0215B090          ; 020F1834
	; ptr to string "%03d"
	.word    0x0215B098          ; 020F1838
	.word    0x0215B0A0          ; 020F183C


Sub_020F1840::
; References strings: "%2d/%2d"
; Uses multiply instructions
; Contains a loop
; arm at 0x020F1840, 0x3FC bytes
; calls: StorageCount, SpeciesGetInfo, Sub_020AE670, HeapAlloc, AllocCountInc, DexGetScanRate, Sub_020AD664, MsgGetStringBank7 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F1840 f04f2de9
	sub      sp, sp, #0x34            ; 020F1844 34d04de2
	mov      sl, r0                   ; 020F1848 00a0a0e1
	str      r1, [sp, #0xc]           ; 020F184C 0c108de5
	mov      sb, r2                   ; 020F1850 0290a0e1
	mov      fp, #0                   ; 020F1854 00b0a0e3
	bl       StorageCount             ; 020F1858 3af2feeb
	mov      r4, r0                   ; 020F185C 0040a0e1
	mov      r6, fp                   ; 020F1860 0b60a0e1
	mov      r5, #0x36                ; 020F1864 3650a0e3
.loc_020F1868:
	mov      r0, r5                   ; 020F1868 0500a0e1
	bl       SpeciesGetInfo           ; 020F186C d9ebfeeb
	ldr      r0, [r0]                 ; 020F1870 000090e5
	cmp      sb, #0                   ; 020F1874 000059e3
	ldrsh    r0, [r0]                 ; 020F1878 f000d0e1
	beq      .loc_020F1884            ; 020F187C 0000000a
	b        .loc_020F1894            ; 020F1880 030000ea
.loc_020F1884:
	cmp      r0, #0                   ; 020F1884 000050e3
	ble      .loc_020F189C            ; 020F1888 030000da
	mov      r0, r5                   ; 020F188C 0500a0e1
	bl       Sub_020AE670             ; 020F1890 76f3feeb
.loc_020F1894:
	cmp      r0, #0                   ; 020F1894 000050e3
	addgt    r6, r6, #1               ; 020F1898 016086c2
.loc_020F189C:
	add      r5, r5, #1               ; 020F189C 015085e2
	cmp      r5, #0x170               ; 020F18A0 170e55e3
	blt      .loc_020F1868            ; 020F18A4 efffffba
	str      fp, [sl]                 ; 020F18A8 00b08ae5
	str      fp, [sl, #4]             ; 020F18AC 04b08ae5
	cmp      r6, #0                   ; 020F18B0 000056e3
	ble      .loc_020F1A84            ; 020F18B4 720000da
	mov      r0, #0x12                ; 020F18B8 1200a0e3
	mul      r1, r6, r0               ; 020F18BC 960001e0
	ldr      r0, [pc, #0x368]         ; 020F18C0 68039fe5
	str      r6, [sl]                 ; 020F18C4 00608ae5
	ldr      r0, [r0]                 ; 020F18C8 000090e5
	mov      r2, #4                   ; 020F18CC 0420a0e3
	bl       HeapAlloc                ; 020F18D0 7ddbfceb
	movs     r5, r0                   ; 020F18D4 0050b0e1
	beq      .loc_020F18E0            ; 020F18D8 0000000a
	bl       AllocCountInc            ; 020F18DC 0d22feeb
.loc_020F18E0:
	str      r5, [sl, #4]             ; 020F18E0 04508ae5
	mov      r6, #0                   ; 020F18E4 0060a0e3
	mov      r7, #0x36                ; 020F18E8 3670a0e3
.loc_020F18EC:
	mov      r0, r7                   ; 020F18EC 0700a0e1
	bl       SpeciesGetInfo           ; 020F18F0 b8ebfeeb
	mov      r8, r0                   ; 020F18F4 0080a0e1
	ldr      r0, [r8]                 ; 020F18F8 000098e5
	cmp      sb, #0                   ; 020F18FC 000059e3
	ldrsh    r0, [r0]                 ; 020F1900 f000d0e1
	beq      .loc_020F1914            ; 020F1904 0200000a
	cmp      r0, #0                   ; 020F1908 000050e3
	ble      .loc_020F1988            ; 020F190C 1d0000da
	b        .loc_020F192C            ; 020F1910 050000ea
.loc_020F1914:
	cmp      r0, #0                   ; 020F1914 000050e3
	ble      .loc_020F1988            ; 020F1918 1a0000da
	mov      r0, r7                   ; 020F191C 0700a0e1
	bl       Sub_020AE670             ; 020F1920 52f3feeb
	cmp      r0, #0                   ; 020F1924 000050e3
	ble      .loc_020F1988            ; 020F1928 160000da
.loc_020F192C:
	mov      r0, #0x12                ; 020F192C 1200a0e3
	mul      r5, r6, r0               ; 020F1930 960005e0
	ldr      r1, [sl, #4]             ; 020F1934 04109ae5
	mov      r0, r7                   ; 020F1938 0700a0e1
	strh     r7, [r1, r5]             ; 020F193C b57081e1
	ldr      r2, [r8]                 ; 020F1940 002098e5
	ldr      r1, [sl, #4]             ; 020F1944 04109ae5
	ldrsh    r2, [r2]                 ; 020F1948 f020d2e1
	add      r1, r1, r5               ; 020F194C 051081e0
	strh     r2, [r1, #2]             ; 020F1950 b220c1e1
	bl       DexGetScanRate           ; 020F1954 6bf3feeb
	ldr      r1, [sl, #4]             ; 020F1958 04109ae5
	add      r6, r6, #1               ; 020F195C 016086e2
	add      r1, r1, r5               ; 020F1960 051081e0
	strh     r0, [r1, #4]             ; 020F1964 b400c1e1
	ldr      r1, [r8]                 ; 020F1968 001098e5
	ldr      r0, [sl, #4]             ; 020F196C 04009ae5
	ldrsb    r1, [r1, #3]             ; 020F1970 d310d1e1
	add      r0, r0, r5               ; 020F1974 050080e0
	strb     r1, [r0, #6]             ; 020F1978 0610c0e5
	ldr      r0, [sl, #4]             ; 020F197C 04009ae5
	add      r0, r0, r5               ; 020F1980 050080e0
	strb     fp, [r0, #7]             ; 020F1984 07b0c0e5
.loc_020F1988:
	add      r7, r7, #1               ; 020F1988 017087e2
	cmp      r7, #0x170               ; 020F198C 170e57e3
	blt      .loc_020F18EC            ; 020F1990 d5ffffba
	ldr      r0, [sl]                 ; 020F1994 00009ae5
	mov      r8, #0                   ; 020F1998 0080a0e3
	cmp      r0, #0                   ; 020F199C 000050e3
	ble      .loc_020F1A84            ; 020F19A0 370000da
	mov      fp, #9                   ; 020F19A4 09b0a0e3
	mov      r5, #0x12                ; 020F19A8 1250a0e3
.loc_020F19AC:
	mul      r7, r8, r5               ; 020F19AC 980507e0
	ldr      r0, [sl, #4]             ; 020F19B0 04009ae5
	ldrsh    r0, [r0, r7]             ; 020F19B4 f70090e1
	bl       SpeciesGetInfo           ; 020F19B8 86ebfeeb
	mov      r6, r0                   ; 020F19BC 0060a0e1
	cmp      r4, #0x28                ; 020F19C0 280054e3
	ldrge    r0, [sl, #4]             ; 020F19C4 04009aa5
	addge    r1, r0, r7               ; 020F19C8 071080a0
	ldrbge   r0, [r1, #7]             ; 020F19CC 0700d1a5
	orrge    r0, r0, #1               ; 020F19D0 010080a3
	strbge   r0, [r1, #7]             ; 020F19D4 0700c1a5
	ldr      r0, [sl, #4]             ; 020F19D8 04009ae5
	ldrsh    r0, [r0, r7]             ; 020F19DC f70090e1
	bl       Sub_020AD664             ; 020F19E0 1feffeeb
	cmp      r0, #0                   ; 020F19E4 000050e3
	ldrgt    r0, [sl, #4]             ; 020F19E8 04009ac5
	addgt    r1, r0, r7               ; 020F19EC 071080c0
	ldrbgt   r0, [r1, #7]             ; 020F19F0 0700d1c5
	orrgt    r0, r0, #2               ; 020F19F4 020080c3
	strbgt   r0, [r1, #7]             ; 020F19F8 0700c1c5
	ldr      r0, [sl, #4]             ; 020F19FC 04009ae5
	ldrsh    r0, [r0, r7]             ; 020F1A00 f70090e1
	bl       DexGetScanRate           ; 020F1A04 3ff3feeb
	cmp      r0, #0x64                ; 020F1A08 640050e3
	ldrlt    r0, [sl, #4]             ; 020F1A0C 04009ab5
	mov      r2, #0                   ; 020F1A10 0020a0e3
	addlt    r1, r0, r7               ; 020F1A14 071080b0
	ldrblt   r0, [r1, #7]             ; 020F1A18 0700d1b5
	orrlt    r0, r0, #4               ; 020F1A1C 040080b3
	strblt   r0, [r1, #7]             ; 020F1A20 0700c1b5
	cmp      sb, #0                   ; 020F1A24 000059e3
	ldrne    r0, [sl, #4]             ; 020F1A28 04009a15
	addne    r1, r0, r7               ; 020F1A2C 07108010
	movne    r0, #0                   ; 020F1A30 0000a013
	strbne   r0, [r1, #7]             ; 020F1A34 0700c115
	cmp      r6, #0                   ; 020F1A38 000056e3
	ldrne    r0, [r6, #4]             ; 020F1A3C 04009615
	cmpne    r0, #0                   ; 020F1A40 00005013
	beq      .loc_020F1A5C            ; 020F1A44 0400000a
	ldrsh    r0, [r0, #0xe]           ; 020F1A48 fe00d0e1
	cmp      r0, #0                   ; 020F1A4C 000050e3
	blt      .loc_020F1A5C            ; 020F1A50 010000ba
	bl       MsgGetStringBank7        ; 020F1A54 865200eb
	mov      r2, r0                   ; 020F1A58 0020a0e1
.loc_020F1A5C:
	ldr      r1, [sl, #4]             ; 020F1A5C 04109ae5
	mov      r0, r2                   ; 020F1A60 0200a0e1
	add      r1, r1, r7               ; 020F1A64 071081e0
	mov      r2, fp                   ; 020F1A68 0b20a0e1
	add      r1, r1, #8               ; 020F1A6C 081081e2
	bl       Sub_020E9CAC             ; 020F1A70 8de0ffeb
	ldr      r0, [sl]                 ; 020F1A74 00009ae5
	add      r8, r8, #1               ; 020F1A78 018088e2
	cmp      r8, r0                   ; 020F1A7C 000058e1
	blt      .loc_020F19AC            ; 020F1A80 c9ffffba
.loc_020F1A84:
	mov      r5, #0                   ; 020F1A84 0050a0e3
	; ptr 0x0215B070
	ldr      r1, [pc, #0x1a4]         ; 020F1A88 a4119fe5
	mov      r0, r5                   ; 020F1A8C 0500a0e1
	mov      r3, r5                   ; 020F1A90 0530a0e1
	mov      r2, #2                   ; 020F1A94 0220a0e3
	str      r5, [sp]                 ; 020F1A98 00508de5
	bl       Sub_020DFEAC             ; 020F1A9C 02b9ffeb
	mov      r6, #1                   ; 020F1AA0 0160a0e3
	str      r0, [sl, #0x7c]          ; 020F1AA4 7c008ae5
	sub      r0, r6, #2               ; 020F1AA8 020046e2
	str      r0, [sp]                 ; 020F1AAC 00008de5
	mov      r4, #7                   ; 020F1AB0 0740a0e3
	stmib    sp, {r4, r5}             ; 020F1AB4 30008de9
	mov      r0, r5                   ; 020F1AB8 0500a0e1
	mov      r1, r6                   ; 020F1ABC 0610a0e1
	mov      r2, r6                   ; 020F1AC0 0620a0e1
	mov      r3, r5                   ; 020F1AC4 0530a0e1
	bl       Sub_020ECC44             ; 020F1AC8 5decffeb
	str      r0, [sl, #0x80]          ; 020F1ACC 80008ae5
	ldrh     r2, [r0, #0x12]          ; 020F1AD0 b221d0e1
	mov      r1, #9                   ; 020F1AD4 0910a0e3
	orr      r2, r2, #3               ; 020F1AD8 032082e3
	strh     r2, [r0, #0x12]          ; 020F1ADC b221c0e1
	ldr      r0, [sp, #0xc]           ; 020F1AE0 0c009de5
	bl       MsgGetString             ; 020F1AE4 60cffeeb
	mov      r1, r0                   ; 020F1AE8 0010a0e1
	ldr      r0, [sl, #0x80]          ; 020F1AEC 80009ae5
	bl       Sub_020ECEE0             ; 020F1AF0 faecffeb
	ldr      r0, [sl, #0x80]          ; 020F1AF4 80009ae5
	mov      r1, r6                   ; 020F1AF8 0610a0e1
	ldrh     r6, [r0, #0x64]          ; 020F1AFC b466d0e1
	mov      r3, #0x15                ; 020F1B00 1530a0e3
	mov      r2, #3                   ; 020F1B04 0320a0e3
	stm      sp, {r3, r4}             ; 020F1B08 18008de8
	str      r2, [sp, #8]             ; 020F1B0C 08208de5
	add      r2, r6, #1               ; 020F1B10 012086e2
	lsl      r2, r2, #0x10            ; 020F1B14 0228a0e1
	mov      r0, r5                   ; 020F1B18 0500a0e1
	lsr      r2, r2, #0x10            ; 020F1B1C 2228a0e1
	mov      r3, #0xb                 ; 020F1B20 0b30a0e3
	bl       Sub_020ECC44             ; 020F1B24 46ecffeb
	str      r0, [sl, #0x8c]          ; 020F1B28 8c008ae5
	ldr      r0, [pc, #0xfc]          ; 020F1B2C fc009fe5
	mov      r1, #0x10                ; 020F1B30 1010a0e3
	ldr      r0, [r0]                 ; 020F1B34 000090e5
	sub      r2, r1, #0x14            ; 020F1B38 142041e2
	bl       HeapAlloc                ; 020F1B3C e2dafceb
	movs     r4, r0                   ; 020F1B40 0040b0e1
	beq      .loc_020F1B4C            ; 020F1B44 0000000a
	bl       AllocCountInc            ; 020F1B48 7221feeb
.loc_020F1B4C:
	bl       StorageCount             ; 020F1B4C 7df1feeb
	mov      r1, #0x28                ; 020F1B50 2810a0e3
	mov      r3, r0                   ; 020F1B54 0030a0e1
	str      r1, [sp]                 ; 020F1B58 00108de5
	; string "%2d/%2d"
	ldr      r2, [pc, #0xd4]          ; 020F1B5C d4209fe5
	mov      r0, r4                   ; 020F1B60 0400a0e1
	mov      r1, #0x10                ; 020F1B64 1010a0e3
	bl       Sub_020E9FC8             ; 020F1B68 16e1ffeb
	ldr      r0, [sl, #0x8c]          ; 020F1B6C 8c009ae5
	mov      r1, r4                   ; 020F1B70 0410a0e1
	bl       Sub_020ECEE0             ; 020F1B74 d9ecffeb
	cmp      r4, #0                   ; 020F1B78 000054e3
	beq      .loc_020F1B84            ; 020F1B7C 0000000a
	bl       AllocCountDec            ; 020F1B80 6a21feeb
.loc_020F1B84:
	ldr      r0, [pc, #0xa4]          ; 020F1B84 a4009fe5
	mov      r1, r4                   ; 020F1B88 0410a0e1
	ldr      r0, [r0]                 ; 020F1B8C 000090e5
	bl       HeapFree                 ; 020F1B90 d9dafceb
	add      r4, sp, #0x10            ; 020F1B94 10408de2
	mov      r8, #5                   ; 020F1B98 0580a0e3
	mov      r7, #4                   ; 020F1B9C 0470a0e3
	mov      r3, #2                   ; 020F1BA0 0230a0e3
	mov      r2, #0xe                 ; 020F1BA4 0e20a0e3
	mov      r1, #0x74                ; 020F1BA8 7410a0e3
	mov      r6, #0x28                ; 020F1BAC 2860a0e3
	mov      r0, r4                   ; 020F1BB0 0400a0e1
	str      r5, [sp, #0x10]          ; 020F1BB4 10508de5
	str      r5, [sp, #0x14]          ; 020F1BB8 14508de5
	str      r8, [sp, #0x18]          ; 020F1BBC 18808de5
	str      r7, [sp, #0x1c]          ; 020F1BC0 1c708de5
	str      r5, [sp, #0x28]          ; 020F1BC4 28508de5
	str      r3, [sp, #0x2c]          ; 020F1BC8 2c308de5
	str      r2, [sp, #0x30]          ; 020F1BCC 30208de5
	str      r1, [sp, #0x20]          ; 020F1BD0 20108de5
	str      r6, [sp, #0x24]          ; 020F1BD4 24608de5
	bl       Sub_0208D780             ; 020F1BD8 e86efeeb
	str      r0, [sl, #0x84]          ; 020F1BDC 84008ae5
	ldr      r0, [sp, #0xc]           ; 020F1BE0 0c009de5
	mov      r1, #0xa                 ; 020F1BE4 0a10a0e3
	bl       MsgGetString             ; 020F1BE8 1fcffeeb
	mov      r1, r0                   ; 020F1BEC 0010a0e1
	ldr      r0, [sl, #0x84]          ; 020F1BF0 84009ae5
	bl       Sub_0208D950             ; 020F1BF4 556ffeeb
	mov      r1, #0xb8                ; 020F1BF8 b810a0e3
	mov      r0, r4                   ; 020F1BFC 0400a0e1
	str      r1, [sp, #0x20]          ; 020F1C00 20108de5
	str      r6, [sp, #0x24]          ; 020F1C04 24608de5
	bl       Sub_0208D780             ; 020F1C08 dc6efeeb
	str      r0, [sl, #0x88]          ; 020F1C0C 88008ae5
	ldr      r0, [sp, #0xc]           ; 020F1C10 0c009de5
	mov      r1, #0xb                 ; 020F1C14 0b10a0e3
	bl       MsgGetString             ; 020F1C18 13cffeeb
	mov      r1, r0                   ; 020F1C1C 0010a0e1
	ldr      r0, [sl, #0x88]          ; 020F1C20 88009ae5
	bl       Sub_0208D950             ; 020F1C24 496ffeeb
	add      sp, sp, #0x34            ; 020F1C28 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F1C2C f08fbde8
	.word    0x02173614          ; 020F1C30
	.word    0x0215B070          ; 020F1C34
	; ptr to string "%2d/%2d"
	.word    0x0215B0A4          ; 020F1C38


Sub_020F1C3C::
; General logic (not yet identified)
; arm at 0x020F1C3C, 0xC0 bytes
; calls: Sub_02092E88, Sub_020F1E24, Sub_02092ECC, Sub_02092EF8, Sub_020930A8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F1C3C f8402de9
	sub      sp, sp, #0x48            ; 020F1C40 48d04de2
	mov      r7, #0x200               ; 020F1C44 027ca0e3
	mov      r6, r0                   ; 020F1C48 0060a0e1
	mov      r0, r7                   ; 020F1C4C 0700a0e1
	mov      r5, r1                   ; 020F1C50 0150a0e1
	bl       Sub_02092E88             ; 020F1C54 8b84feeb
	mov      r2, #0                   ; 020F1C58 0020a0e3
	mov      r0, #2                   ; 020F1C5C 0200a0e3
	mov      r4, #1                   ; 020F1C60 0140a0e3
	; func pointer
	ldr      r1, [pc, #0x8c]          ; 020F1C64 8c109fe5
	str      r2, [sp]                 ; 020F1C68 00208de5
	str      r2, [sp, #8]             ; 020F1C6C 08208de5
	str      r2, [sp, #0x10]          ; 020F1C70 10208de5
	str      r6, [sp, #0xc]           ; 020F1C74 0c608de5
	str      r0, [sp, #0x14]          ; 020F1C78 14008de5
	strh     r0, [sp, #0x20]          ; 020F1C7C b002cde1
	strh     r7, [sp, #0x18]          ; 020F1C80 b871cde1
	strh     r4, [sp, #0x1a]          ; 020F1C84 ba41cde1
	strh     r4, [sp, #0x1c]          ; 020F1C88 bc41cde1
	str      r1, [sp, #4]             ; 020F1C8C 04108de5
	ldr      r1, [r6]                 ; 020F1C90 001096e5
	mov      r0, #4                   ; 020F1C94 0400a0e3
	strh     r0, [sp, #0x26]          ; 020F1C98 b602cde1
	strh     r1, [sp, #0x22]          ; 020F1C9C b212cde1
	strh     r4, [sp, #0x24]          ; 020F1CA0 b442cde1
	ldrsh    r3, [r5, #0xa]           ; 020F1CA4 fa30d5e1
	mov      r0, #0xc                 ; 020F1CA8 0c00a0e3
	mov      r2, #0x8000              ; 020F1CAC 0229a0e3
	strh     r3, [sp, #0x28]          ; 020F1CB0 b832cde1
	ldrsh    r3, [r5, #0xc]           ; 020F1CB4 fc30d5e1
	strh     r3, [sp, #0x2a]          ; 020F1CB8 ba32cde1
	strh     r4, [sp, #0x2c]          ; 020F1CBC bc42cde1
	strh     r4, [sp, #0x34]          ; 020F1CC0 b443cde1
	strh     r0, [sp, #0x36]          ; 020F1CC4 b603cde1
	strh     r4, [sp, #0x38]          ; 020F1CC8 b843cde1
	str      r2, [sp, #0x30]          ; 020F1CCC 30208de5
	ldrsh    r2, [r5, #8]             ; 020F1CD0 f820d5e1
	ldr      r0, [r6, #4]             ; 020F1CD4 040096e5
	bl       Sub_020F1E24             ; 020F1CD8 510000eb
	add      r0, sp, #0               ; 020F1CDC 00008de2
	bl       Sub_02092ECC             ; 020F1CE0 7984feeb
	bl       Sub_02092EF8             ; 020F1CE4 8384feeb
	mov      r0, r4                   ; 020F1CE8 0400a0e1
	bl       Sub_020930A8             ; 020F1CEC ed84feeb
	add      sp, sp, #0x48            ; 020F1CF0 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F1CF4 f880bde8
	; func pointer -> Sub_020F16B4
	.word    0x020F16B4          ; 020F1CF8


Sub_020F1CFC::
; General logic (not yet identified)
; arm at 0x020F1CFC, 0x18 bytes
; calls: Thunk_020930E4, Sub_02092F3C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F1CFC 08402de9
	bl       Thunk_020930E4           ; 020F1D00 f784feeb
	cmp      r0, #0                   ; 020F1D04 000050e3
	popeq    {r3, pc}                 ; 020F1D08 0880bd08
	bl       Sub_02092F3C             ; 020F1D0C 8a84feeb
	pop      {r3, pc}                 ; 020F1D10 0880bde8


Sub_020F1D14::
; General logic (not yet identified)
; arm at 0x020F1D14, 0x24 bytes
; calls: ObjDestroy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F1D14 38402de9
	mov      r5, r0                   ; 020F1D18 0050a0e1
	ldr      r0, [r5]                 ; 020F1D1C 000095e5
	mvn      r4, #0                   ; 020F1D20 0040e0e3
	cmp      r0, r4                   ; 020F1D24 040050e1
	popeq    {r3, r4, r5, pc}         ; 020F1D28 3880bd08
	bl       ObjDestroy               ; 020F1D2C 1c4cfeeb
	str      r4, [r5]                 ; 020F1D30 004085e5
	pop      {r3, r4, r5, pc}         ; 020F1D34 3880bde8


Sub_020F1D38::
; General logic (not yet identified)
; arm at 0x020F1D38, 0x84 bytes
; calls: Sub_020ECE34, Sub_020DFFD8, AllocCountDec, HeapFree, Sub_0208D7D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F1D38 38402de9
	mov      r5, r0                   ; 020F1D3C 0050a0e1
	ldr      r0, [r5, #0x80]          ; 020F1D40 800095e5
	bl       Sub_020ECE34             ; 020F1D44 3aecffeb
	ldr      r0, [r5, #0x8c]          ; 020F1D48 8c0095e5
	bl       Sub_020ECE34             ; 020F1D4C 38ecffeb
	ldr      r0, [r5, #0x7c]          ; 020F1D50 7c0095e5
	bl       Sub_020DFFD8             ; 020F1D54 9fb8ffeb
	ldr      r4, [r5, #4]             ; 020F1D58 044095e5
	cmp      r4, #0                   ; 020F1D5C 000054e3
	beq      .loc_020F1D84            ; 020F1D60 0700000a
	beq      .loc_020F1D6C            ; 020F1D64 0000000a
	bl       AllocCountDec            ; 020F1D68 f020feeb
.loc_020F1D6C:
	ldr      r0, [pc, #0x44]          ; 020F1D6C 44009fe5
	mov      r1, r4                   ; 020F1D70 0410a0e1
	ldr      r0, [r0]                 ; 020F1D74 000090e5
	bl       HeapFree                 ; 020F1D78 5fdafceb
	mov      r0, #0                   ; 020F1D7C 0000a0e3
	str      r0, [r5, #4]             ; 020F1D80 040085e5
.loc_020F1D84:
	ldr      r0, [r5, #0x84]          ; 020F1D84 840095e5
	cmp      r0, #0                   ; 020F1D88 000050e3
	beq      .loc_020F1D9C            ; 020F1D8C 0200000a
	bl       Sub_0208D7D4             ; 020F1D90 8f6efeeb
	mov      r0, #0                   ; 020F1D94 0000a0e3
	str      r0, [r5, #0x84]          ; 020F1D98 840085e5
.loc_020F1D9C:
	ldr      r0, [r5, #0x88]          ; 020F1D9C 880095e5
	cmp      r0, #0                   ; 020F1DA0 000050e3
	popeq    {r3, r4, r5, pc}         ; 020F1DA4 3880bd08
	bl       Sub_0208D7D4             ; 020F1DA8 896efeeb
	mov      r0, #0                   ; 020F1DAC 0000a0e3
	str      r0, [r5, #0x88]          ; 020F1DB0 880085e5
	pop      {r3, r4, r5, pc}         ; 020F1DB4 3880bde8
	.word    0x02173614          ; 020F1DB8


Sub_020F1DBC::
; Uses multiply instructions
; arm at 0x020F1DBC, 0x68 bytes
; calls: Sub_0209310C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F1DBC 38402de9
	mov      r4, r0                   ; 020F1DC0 0040a0e1
	mov      r5, r1                   ; 020F1DC4 0150a0e1
	cmp      r2, #0                   ; 020F1DC8 000052e3
	bne      .loc_020F1DF4            ; 020F1DCC 0800001a
	mov      r0, #0                   ; 020F1DD0 0000a0e3
	mvn      r2, #0                   ; 020F1DD4 0020e0e3
	mov      r1, #1                   ; 020F1DD8 0110a0e3
	str      r2, [r4]                 ; 020F1DDC 002084e5
	strh     r1, [r4, #8]             ; 020F1DE0 b810c4e1
	strh     r0, [r4, #0xc]           ; 020F1DE4 bc00c4e1
	strh     r0, [r4, #0xa]           ; 020F1DE8 ba00c4e1
	strh     r0, [r4, #0xe]           ; 020F1DEC be00c4e1
	pop      {r3, r4, r5, pc}         ; 020F1DF0 3880bde8
.loc_020F1DF4:
	add      r0, r4, #0xe             ; 020F1DF4 0e0084e2
	add      r1, r4, #0xc             ; 020F1DF8 0c1084e2
	add      r2, r4, #0xa             ; 020F1DFC 0a2084e2
	bl       Sub_0209310C             ; 020F1E00 c184feeb
	ldrsh    r2, [r4, #0xc]           ; 020F1E04 fc20d4e1
	ldrsh    r1, [r4, #0xa]           ; 020F1E08 fa10d4e1
	mov      r0, #0x12                ; 020F1E0C 1200a0e3
	add      r1, r2, r1               ; 020F1E10 011082e0
	mul      r0, r1, r0               ; 020F1E14 910000e0
	ldrsh    r0, [r5, r0]             ; 020F1E18 f00095e1
	str      r0, [r4]                 ; 020F1E1C 000084e5
	pop      {r3, r4, r5, pc}         ; 020F1E20 3880bde8


Sub_020F1E24::
; General logic (not yet identified)
; arm at 0x020F1E24, 0xEC bytes
; calls: HeapAlloc, AllocCountInc, Sub_0201A5E8, AllocCountDec, HeapFree
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F1E24 f8402de9
	movs     r6, r0                   ; 020F1E28 0060b0e1
	mov      r5, r1                   ; 020F1E2C 0150a0e1
	mov      r4, r2                   ; 020F1E30 0240a0e1
	cmpne    r5, #0                   ; 020F1E34 00005513
	pople    {r3, r4, r5, r6, r7, pc} ; 020F1E38 f880bdd8
	mov      r0, r5                   ; 020F1E3C 0500a0e1
	clz      r0, r0                   ; 020F1E40 100f6fe1
	rsb      r0, r0, #0x1f            ; 020F1E44 1f0060e2
	cmp      r0, #0                   ; 020F1E48 000050e3
	bgt      .loc_020F1E58            ; 020F1E4C 010000ca
	mov      r1, #4                   ; 020F1E50 0410a0e3
	b        .loc_020F1E70            ; 020F1E54 050000ea
.loc_020F1E58:
	mov      r0, r5                   ; 020F1E58 0500a0e1
	clz      r0, r0                   ; 020F1E5C 100f6fe1
	rsb      r0, r0, #0x1f            ; 020F1E60 1f0060e2
	add      r0, r0, #1               ; 020F1E64 010080e2
	lsl      r0, r0, #2               ; 020F1E68 0001a0e1
	lsl      r1, r0, #1               ; 020F1E6C 8010a0e1
.loc_020F1E70:
	ldr      r0, [pc, #0x84]          ; 020F1E70 84009fe5
	mov      r2, #4                   ; 020F1E74 0420a0e3
	ldr      r0, [r0]                 ; 020F1E78 000090e5
	bl       HeapAlloc                ; 020F1E7C 12dafceb
	movs     r7, r0                   ; 020F1E80 0070b0e1
	beq      .loc_020F1E8C            ; 020F1E84 0000000a
	bl       AllocCountInc            ; 020F1E88 a220feeb
.loc_020F1E8C:
	cmp      r4, #0                   ; 020F1E8C 000054e3
	bne      .loc_020F1E9C            ; 020F1E90 0100001a
	; func pointer
	ldr      r3, [pc, #0x64]          ; 020F1E94 64309fe5
	b        .loc_020F1EC8            ; 020F1E98 0a0000ea
.loc_020F1E9C:
	cmp      r4, #1                   ; 020F1E9C 010054e3
	bne      .loc_020F1EAC            ; 020F1EA0 0100001a
	; func pointer
	ldr      r3, [pc, #0x58]          ; 020F1EA4 58309fe5
	b        .loc_020F1EC8            ; 020F1EA8 060000ea
.loc_020F1EAC:
	cmp      r4, #2                   ; 020F1EAC 020054e3
	bne      .loc_020F1EBC            ; 020F1EB0 0100001a
	; func pointer
	ldr      r3, [pc, #0x4c]          ; 020F1EB4 4c309fe5
	b        .loc_020F1EC8            ; 020F1EB8 020000ea
.loc_020F1EBC:
	cmp      r4, #3                   ; 020F1EBC 030054e3
	bne      .loc_020F1EDC            ; 020F1EC0 0500001a
	; func pointer
	ldr      r3, [pc, #0x40]          ; 020F1EC4 40309fe5
.loc_020F1EC8:
	mov      r0, r6                   ; 020F1EC8 0600a0e1
	mov      r1, r5                   ; 020F1ECC 0510a0e1
	mov      r2, #0x12                ; 020F1ED0 1220a0e3
	str      r7, [sp]                 ; 020F1ED4 00708de5
	bl       Sub_0201A5E8             ; 020F1ED8 c2a1fceb
.loc_020F1EDC:
	cmp      r7, #0                   ; 020F1EDC 000057e3
	beq      .loc_020F1EE8            ; 020F1EE0 0000000a
	bl       AllocCountDec            ; 020F1EE4 9120feeb
.loc_020F1EE8:
	ldr      r0, [pc, #0xc]           ; 020F1EE8 0c009fe5
	mov      r1, r7                   ; 020F1EEC 0710a0e1
	ldr      r0, [r0]                 ; 020F1EF0 000090e5
	bl       HeapFree                 ; 020F1EF4 00dafceb
	pop      {r3, r4, r5, r6, r7, pc} ; 020F1EF8 f880bde8
	.word    0x02173614          ; 020F1EFC
	; func pointer -> Sub_020F1F10
	.word    0x020F1F10          ; 020F1F00
	; func pointer -> Thunk_020F1F60
	.word    0x020F1F60          ; 020F1F04
	; func pointer -> Sub_020F1F6C
	.word    0x020F1F6C          ; 020F1F08
	; func pointer -> Sub_020F1FBC
	.word    0x020F1FBC          ; 020F1F0C


Sub_020F1F10::
; General logic (not yet identified)
; arm at 0x020F1F10, 0x50 bytes
; calls: Sub_020F202C, Sub_020F2050, Sub_020F2064, Sub_020F200C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F1F10 38402de9
	mov      r5, r0                   ; 020F1F14 0050a0e1
	mov      r4, r1                   ; 020F1F18 0140a0e1
	bl       Sub_020F202C             ; 020F1F1C 420000eb
	cmp      r0, #0                   ; 020F1F20 000050e3
	popne    {r3, r4, r5, pc}         ; 020F1F24 3880bd18
	mov      r0, r5                   ; 020F1F28 0500a0e1
	mov      r1, r4                   ; 020F1F2C 0410a0e1
	bl       Sub_020F2050             ; 020F1F30 460000eb
	cmp      r0, #0                   ; 020F1F34 000050e3
	popne    {r3, r4, r5, pc}         ; 020F1F38 3880bd18
	mov      r0, r5                   ; 020F1F3C 0500a0e1
	mov      r1, r4                   ; 020F1F40 0410a0e1
	bl       Sub_020F2064             ; 020F1F44 460000eb
	cmp      r0, #0                   ; 020F1F48 000050e3
	popne    {r3, r4, r5, pc}         ; 020F1F4C 3880bd18
	mov      r0, r5                   ; 020F1F50 0500a0e1
	mov      r1, r4                   ; 020F1F54 0410a0e1
	bl       Sub_020F200C             ; 020F1F58 2b0000eb
	pop      {r3, r4, r5, pc}         ; 020F1F5C 3880bde8


Thunk_020F1F60::
; Thunk/veneer: forwards control to another routine
; arm at 0x020F1F60, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020F1F60 00c09fe5
	bx       ip                       ; 020F1F64 1cff2fe1
	; func pointer -> Sub_020F200C
	.word    0x020F200C          ; 020F1F68


Sub_020F1F6C::
; General logic (not yet identified)
; arm at 0x020F1F6C, 0x50 bytes
; calls: Sub_020F2050, Sub_020F202C, Sub_020F2064, Sub_020F200C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F1F6C 38402de9
	mov      r5, r0                   ; 020F1F70 0050a0e1
	mov      r4, r1                   ; 020F1F74 0140a0e1
	bl       Sub_020F2050             ; 020F1F78 340000eb
	cmp      r0, #0                   ; 020F1F7C 000050e3
	popne    {r3, r4, r5, pc}         ; 020F1F80 3880bd18
	mov      r0, r5                   ; 020F1F84 0500a0e1
	mov      r1, r4                   ; 020F1F88 0410a0e1
	bl       Sub_020F202C             ; 020F1F8C 260000eb
	cmp      r0, #0                   ; 020F1F90 000050e3
	popne    {r3, r4, r5, pc}         ; 020F1F94 3880bd18
	mov      r0, r5                   ; 020F1F98 0500a0e1
	mov      r1, r4                   ; 020F1F9C 0410a0e1
	bl       Sub_020F2064             ; 020F1FA0 2f0000eb
	cmp      r0, #0                   ; 020F1FA4 000050e3
	popne    {r3, r4, r5, pc}         ; 020F1FA8 3880bd18
	mov      r0, r5                   ; 020F1FAC 0500a0e1
	mov      r1, r4                   ; 020F1FB0 0410a0e1
	bl       Sub_020F200C             ; 020F1FB4 140000eb
	pop      {r3, r4, r5, pc}         ; 020F1FB8 3880bde8


Sub_020F1FBC::
; General logic (not yet identified)
; arm at 0x020F1FBC, 0x50 bytes
; calls: Sub_020F2064, Sub_020F202C, Sub_020F2050, Sub_020F200C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F1FBC 38402de9
	mov      r5, r0                   ; 020F1FC0 0050a0e1
	mov      r4, r1                   ; 020F1FC4 0140a0e1
	bl       Sub_020F2064             ; 020F1FC8 250000eb
	cmp      r0, #0                   ; 020F1FCC 000050e3
	popne    {r3, r4, r5, pc}         ; 020F1FD0 3880bd18
	mov      r0, r5                   ; 020F1FD4 0500a0e1
	mov      r1, r4                   ; 020F1FD8 0410a0e1
	bl       Sub_020F202C             ; 020F1FDC 120000eb
	cmp      r0, #0                   ; 020F1FE0 000050e3
	popne    {r3, r4, r5, pc}         ; 020F1FE4 3880bd18
	mov      r0, r5                   ; 020F1FE8 0500a0e1
	mov      r1, r4                   ; 020F1FEC 0410a0e1
	bl       Sub_020F2050             ; 020F1FF0 160000eb
	cmp      r0, #0                   ; 020F1FF4 000050e3
	popne    {r3, r4, r5, pc}         ; 020F1FF8 3880bd18
	mov      r0, r5                   ; 020F1FFC 0500a0e1
	mov      r1, r4                   ; 020F2000 0410a0e1
	bl       Sub_020F200C             ; 020F2004 000000eb
	pop      {r3, r4, r5, pc}         ; 020F2008 3880bde8


Sub_020F200C::
; Leaf function (calls nothing)
; arm at 0x020F200C, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldrsh    r1, [r1, #2]             ; 020F200C f210d1e1
	ldrsh    r0, [r0, #2]             ; 020F2010 f200d0e1
	cmp      r0, r1                   ; 020F2014 010050e1
	mvnlt    r0, #0                   ; 020F2018 0000e0b3
	bxlt     lr                       ; 020F201C 1eff2fb1
	movgt    r0, #1                   ; 020F2020 0100a0c3
	movle    r0, #0                   ; 020F2024 0000a0d3
	bx       lr                       ; 020F2028 1eff2fe1


Sub_020F202C::
; Leaf function (calls nothing)
; arm at 0x020F202C, 0x24 bytes
; called from 3 known site(s)
	.arm
	ldrsh    r1, [r1, #4]             ; 020F202C f410d1e1
	ldrsh    r0, [r0, #4]             ; 020F2030 f400d0e1
	cmp      r0, r1                   ; 020F2034 010050e1
	movlt    r0, #1                   ; 020F2038 0100a0b3
	bxlt     lr                       ; 020F203C 1eff2fb1
	movgt    r0, #1                   ; 020F2040 0100a0c3
	movle    r0, #0                   ; 020F2044 0000a0d3
	rsb      r0, r0, #0               ; 020F2048 000060e2
	bx       lr                       ; 020F204C 1eff2fe1


Sub_020F2050::
; Leaf function (calls nothing)
; arm at 0x020F2050, 0x14 bytes
; called from 3 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 020F2050 08c09fe5
	add      r0, r0, #8               ; 020F2054 080080e2
	add      r1, r1, #8               ; 020F2058 081081e2
	bx       ip                       ; 020F205C 1cff2fe1
	; func pointer -> Strlen_020CABAC
	.word    0x020CABAC          ; 020F2060


Sub_020F2064::
; Leaf function (calls nothing)
; arm at 0x020F2064, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldrsb    r1, [r1, #6]             ; 020F2064 d610d1e1
	ldrsb    r0, [r0, #6]             ; 020F2068 d600d0e1
	cmp      r0, r1                   ; 020F206C 010050e1
	mvnlt    r0, #0                   ; 020F2070 0000e0b3
	bxlt     lr                       ; 020F2074 1eff2fb1
	movgt    r0, #1                   ; 020F2078 0100a0c3
	movle    r0, #0                   ; 020F207C 0000a0d3
	bx       lr                       ; 020F2080 1eff2fe1


Sub_020F2084::
; General logic (not yet identified)
; arm at 0x020F2084, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F2084 08402de9
	ldr      r0, [pc, #0x14]          ; 020F2088 14009fe5
	ldr      r0, [r0]                 ; 020F208C 000090e5
	cmp      r0, #0                   ; 020F2090 000050e3
	moveq    r0, #0                   ; 020F2094 0000a003
	popeq    {r3, pc}                 ; 020F2098 0880bd08
	bl       TaskFindById             ; 020F209C 2e1cfeeb
	pop      {r3, pc}                 ; 020F20A0 0880bde8
	.word    0x0223B570          ; 020F20A4


Sub_020F20A8::
; General logic (not yet identified)
; arm at 0x020F20A8, 0x118 bytes
; calls: CacheMpu_02079040, ObjCreate, Sub_020ECC44, MsgGetString, Sub_020ECEE0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020F20A8 f0412de9
	sub      sp, sp, #0x30            ; 020F20AC 30d04de2
	ldr      r8, [pc, #0xfc]          ; 020F20B0 fc809fe5
	mov      r7, r0                   ; 020F20B4 0070a0e1
	ldr      r0, [r8]                 ; 020F20B8 000098e5
	mov      r6, r1                   ; 020F20BC 0160a0e1
	cmp      r0, #0                   ; 020F20C0 000050e3
	mov      r5, r2                   ; 020F20C4 0250a0e1
	addne    sp, sp, #0x30            ; 020F20C8 30d08d12
	movne    r0, #0                   ; 020F20CC 0000a013
	popne    {r4, r5, r6, r7, r8, pc} ; 020F20D0 f081bd18
	; func pointer
	ldr      r0, [pc, #0xdc]          ; 020F20D4 dc009fe5
	; func pointer
	ldr      r1, [pc, #0xdc]          ; 020F20D8 dc109fe5
	mov      r2, #0x200               ; 020F20DC 022ca0e3
	bl       CacheMpu_02079040        ; 020F20E0 d61bfeeb
	mov      r4, r0                   ; 020F20E4 0040a0e1
	ldr      r1, [r4, #0x14]          ; 020F20E8 141094e5
	mov      r0, #0                   ; 020F20EC 0000a0e3
	str      r1, [r8]                 ; 020F20F0 001088e5
	str      r7, [r4, #0x1c]          ; 020F20F4 1c7084e5
	str      r6, [r4, #0x20]          ; 020F20F8 206084e5
	str      r0, [r4, #0x24]          ; 020F20FC 240084e5
	str      r0, [r4, #0x28]          ; 020F2100 280084e5
	str      r0, [r4, #0x2c]          ; 020F2104 2c0084e5
	sub      r0, r0, #1               ; 020F2108 010040e2
	str      r0, [r4, #0x30]          ; 020F210C 300084e5
	str      r0, [r4, #0x40]          ; 020F2110 400084e5
	mov      r0, #2                   ; 020F2114 0200a0e3
	str      r0, [r4, #0x34]          ; 020F2118 340084e5
	cmp      r5, #2                   ; 020F211C 020055e3
	blt      .loc_020F2130            ; 020F2120 020000ba
	cmp      r5, #7                   ; 020F2124 070055e3
	suble    r0, r5, #2               ; 020F2128 020045d2
	strle    r0, [r4, #0x34]          ; 020F212C 340084d5
.loc_020F2130:
	mov      r5, #0                   ; 020F2130 0050a0e3
	mov      r6, #1                   ; 020F2134 0160a0e3
	add      r0, sp, #0xc             ; 020F2138 0c008de2
	str      r6, [sp, #0xc]           ; 020F213C 0c608de5
	str      r5, [sp, #0x10]          ; 020F2140 10508de5
	str      r5, [sp, #0x14]          ; 020F2144 14508de5
	str      r0, [sp]                 ; 020F2148 00008de5
	mov      r1, r6                   ; 020F214C 0610a0e1
	mov      r3, r5                   ; 020F2150 0530a0e1
	mov      r0, #0x15                ; 020F2154 1500a0e3
	mov      r2, #0xf                 ; 020F2158 0f20a0e3
	bl       ObjCreate                ; 020F215C 124afeeb
	str      r0, [r4, #0x40]          ; 020F2160 400084e5
	mov      r0, #0xe                 ; 020F2164 0e00a0e3
	str      r0, [sp]                 ; 020F2168 00008de5
	mov      r0, #0xa                 ; 020F216C 0a00a0e3
	str      r0, [sp, #4]             ; 020F2170 04008de5
	mov      r0, r6                   ; 020F2174 0600a0e1
	mov      r2, r6                   ; 020F2178 0620a0e1
	mov      r3, r5                   ; 020F217C 0530a0e1
	str      r5, [sp, #8]             ; 020F2180 08508de5
	mov      r1, #2                   ; 020F2184 0210a0e3
	bl       Sub_020ECC44             ; 020F2188 adeaffeb
	str      r0, [r4, #0x44]          ; 020F218C 440084e5
	ldr      r0, [r4, #0x1c]          ; 020F2190 1c0094e5
	ldr      r1, [r4, #0x34]          ; 020F2194 341094e5
	bl       MsgGetString             ; 020F2198 b3cdfeeb
	mov      r1, r0                   ; 020F219C 0010a0e1
	ldr      r0, [r4, #0x44]          ; 020F21A0 440094e5
	bl       Sub_020ECEE0             ; 020F21A4 4debffeb
	mov      r0, r6                   ; 020F21A8 0600a0e1
	add      sp, sp, #0x30            ; 020F21AC 30d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020F21B0 f081bde8
	.word    0x0223B570          ; 020F21B4
	; func pointer -> Sub_020F2228
	.word    0x020F2228          ; 020F21B8
	; func pointer -> Sub_020F2884
	.word    0x020F2884          ; 020F21BC


Sub_020F21C0::
; General logic (not yet identified)
; arm at 0x020F21C0, 0x18 bytes
; calls: Sub_020F2084
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F21C0 08402de9
	bl       Sub_020F2084             ; 020F21C4 aeffffeb
	cmp      r0, #0                   ; 020F21C8 000050e3
	ldrne    r0, [r0, #0x28]          ; 020F21CC 28009015
	moveq    r0, #0                   ; 020F21D0 0000a003
	pop      {r3, pc}                 ; 020F21D4 0880bde8


Sub_020F21D8::
; General logic (not yet identified)
; arm at 0x020F21D8, 0x20 bytes
; calls: Sub_020F2084
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F21D8 08402de9
	bl       Sub_020F2084             ; 020F21DC a8ffffeb
	cmp      r0, #0                   ; 020F21E0 000050e3
	moveq    r0, #0                   ; 020F21E4 0000a003
	movne    r1, #1                   ; 020F21E8 0110a013
	strne    r1, [r0, #0x24]          ; 020F21EC 24108015
	movne    r0, r1                   ; 020F21F0 0100a011
	pop      {r3, pc}                 ; 020F21F4 0880bde8


Sub_020F21F8::
; Leaf function (calls nothing)
; arm at 0x020F21F8, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F21F8 10009fe5
	ldr      r0, [r0]                 ; 020F21FC 000090e5
	cmp      r0, #0                   ; 020F2200 000050e3
	moveq    r0, #1                   ; 020F2204 0100a003
	movne    r0, #0                   ; 020F2208 0000a013
	bx       lr                       ; 020F220C 1eff2fe1
	.word    0x0223B570          ; 020F2210


Sub_020F2214::
; Leaf function (calls nothing)
; arm at 0x020F2214, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      r2, #1                   ; 020F2214 0120a0e3
	tst      r0, r2, lsl r1           ; 020F2218 120110e1
	movne    r2, #0                   ; 020F221C 0020a013
	mov      r0, r2                   ; 020F2220 0200a0e1
	bx       lr                       ; 020F2224 1eff2fe1


Sub_020F2228::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F2228, 0x65C bytes
; calls: TaskGetCurrent, Sub_020DFEAC, Sub_020E01AC, Sub_020DFF38, Sub_020DFF58, ScreenEffectIsIdle, PadGetPressed, Thunk_0207B370 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F2228 f84f2de9
	sub      sp, sp, #0x58            ; 020F222C 58d04de2
	ldr      r5, [pc, #0x640]         ; 020F2230 40569fe5
	mov      r4, #6                   ; 020F2234 0640a0e3
	mov      fp, #1                   ; 020F2238 01b0a0e3
	bl       TaskGetCurrent           ; 020F223C bf1bfeeb
	mov      r6, r0                   ; 020F2240 0060a0e1
	ldr      r0, [r6, #0x2c]          ; 020F2244 2c0096e5
	mov      r8, #0                   ; 020F2248 0080a0e3
	mov      sb, r8                   ; 020F224C 0890a0e1
	cmp      r0, #0x14                ; 020F2250 140050e3
	ldr      r7, [r6, #0x34]          ; 020F2254 347096e5
	bgt      .loc_020F2288            ; 020F2258 0a0000ca
	cmp      r0, #0x14                ; 020F225C 140050e3
	bge      .loc_020F26CC            ; 020F2260 190100aa
	cmp      r0, #0                   ; 020F2264 000050e3
	bgt      .loc_020F2278            ; 020F2268 020000ca
	beq      .loc_020F22B4            ; 020F226C 1000000a
	add      sp, sp, #0x58            ; 020F2270 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2274 f88fbde8
.loc_020F2278:
	cmp      r0, #0xa                 ; 020F2278 0a0050e3
	beq      .loc_020F2320            ; 020F227C 2700000a
	add      sp, sp, #0x58            ; 020F2280 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2284 f88fbde8
.loc_020F2288:
	cmp      r0, #0x28                ; 020F2288 280050e3
	bgt      .loc_020F22A4            ; 020F228C 040000ca
	bge      .loc_020F27F4            ; 020F2290 570100aa
	cmp      r0, #0x1e                ; 020F2294 1e0050e3
	beq      .loc_020F276C            ; 020F2298 3301000a
	add      sp, sp, #0x58            ; 020F229C 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F22A0 f88fbde8
.loc_020F22A4:
	cmp      r0, #0x64                ; 020F22A4 640050e3
	beq      .loc_020F282C            ; 020F22A8 5f01000a
	add      sp, sp, #0x58            ; 020F22AC 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F22B0 f88fbde8
.loc_020F22B4:
	; ptr 0x02144A68
	ldr      r1, [pc, #0x5c0]         ; 020F22B4 c0159fe5
	mov      r0, r8                   ; 020F22B8 0800a0e1
	mov      r3, r8                   ; 020F22BC 0830a0e1
	str      r8, [sp]                 ; 020F22C0 00808de5
	mov      r2, #8                   ; 020F22C4 0820a0e3
	bl       Sub_020DFEAC             ; 020F22C8 f7b6ffeb
	str      r0, [r6, #0x30]          ; 020F22CC 300086e5
	ldr      r2, [r6, #0x20]          ; 020F22D0 202096e5
	mov      r1, r8                   ; 020F22D4 0810a0e1
	bl       Sub_020E01AC             ; 020F22D8 b3b7ffeb
	ldr      r0, [r6, #0x30]          ; 020F22DC 300096e5
	ldr      r2, [r6, #0x34]          ; 020F22E0 342096e5
	mov      r1, fp                   ; 020F22E4 0b10a0e1
	bl       Sub_020E01AC             ; 020F22E8 afb7ffeb
	ldr      r0, [r6, #0x30]          ; 020F22EC 300096e5
	; ptr 0x02144AE8
	ldr      r1, [pc, #0x588]         ; 020F22F0 88159fe5
	bl       Sub_020DFF38             ; 020F22F4 0fb7ffeb
	ldr      r0, [r6, #0x30]          ; 020F22F8 300096e5
	mov      r1, r8                   ; 020F22FC 0810a0e1
	bl       Sub_020DFF58             ; 020F2300 14b7ffeb
	ldr      r0, [r6, #0x30]          ; 020F2304 300096e5
	mov      r1, fp                   ; 020F2308 0b10a0e1
	bl       Sub_020DFF58             ; 020F230C 11b7ffeb
	mov      r0, #0xa                 ; 020F2310 0a00a0e3
	add      sp, sp, #0x58            ; 020F2314 58d08de2
	str      r0, [r6, #0x2c]          ; 020F2318 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F231C f88fbde8
.loc_020F2320:
	mov      r0, #3                   ; 020F2320 0300a0e3
	bl       ScreenEffectIsIdle       ; 020F2324 7d1dfeeb
	cmp      r0, #0                   ; 020F2328 000050e3
	addeq    sp, sp, #0x58            ; 020F232C 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2330 f88fbd08
	ldr      r0, [r6, #0x24]          ; 020F2334 240096e5
	cmp      r0, #1                   ; 020F2338 010050e3
	moveq    r0, #0x64                ; 020F233C 6400a003
	addeq    sp, sp, #0x58            ; 020F2340 58d08d02
	streq    r0, [r6, #0x2c]          ; 020F2344 2c008605
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2348 f88fbd08
	bl       PadGetPressed            ; 020F234C 1b20feeb
	tst      r0, #2                   ; 020F2350 020010e3
	movne    sb, fp                   ; 020F2354 0b90a011
	bl       PadGetPressed            ; 020F2358 1820feeb
	tst      r0, #1                   ; 020F235C 010010e3
	movne    r8, #1                   ; 020F2360 0180a013
	bl       Thunk_0207B370           ; 020F2364 0124feeb
	cmp      r0, #0                   ; 020F2368 000050e3
	beq      .loc_020F23C0            ; 020F236C 1300000a
	bl       TouchGetX                ; 020F2370 0e24feeb
	mov      r4, r0                   ; 020F2374 0040a0e1
	bl       TouchGetY                ; 020F2378 1024feeb
	mov      r3, r0                   ; 020F237C 0030a0e1
	ldr      r0, [r6, #0x30]          ; 020F2380 300096e5
	mov      r2, r4                   ; 020F2384 0420a0e1
	mvn      r1, #0                   ; 020F2388 0010e0e3
	bl       CacheMpu_020E00F0        ; 020F238C 57b7ffeb
	cmp      r0, #7                   ; 020F2390 070050e3
	moveq    sb, #1                   ; 020F2394 0190a003
	beq      .loc_020F25C8            ; 020F2398 8a00000a
	cmp      r0, #0                   ; 020F239C 000050e3
	blt      .loc_020F25C8            ; 020F23A0 880000ba
	cmp      r0, #5                   ; 020F23A4 050050e3
	bgt      .loc_020F25C8            ; 020F23A8 860000ca
	ldr      r1, [r6, #0x34]          ; 020F23AC 341096e5
	cmp      r0, r1                   ; 020F23B0 010050e1
	movne    r7, r0                   ; 020F23B4 0070a011
	moveq    r8, #1                   ; 020F23B8 0180a003
	b        .loc_020F25C8            ; 020F23BC 810000ea
.loc_020F23C0:
	bl       PadGetPressed            ; 020F23C0 fe1ffeeb
	tst      r0, #0x40                ; 020F23C4 400010e3
	beq      .loc_020F23E8            ; 020F23C8 0600000a
	ldr      r0, [r6, #0x34]          ; 020F23CC 340096e5
	add      r2, r0, #3               ; 020F23D0 032080e2
.loc_020F23D4:
	smull    r0, r7, r5, r2           ; 020F23D4 9502c7e0
	add      r7, r7, r2, lsr #31      ; 020F23D8 a27f87e0
	smull    r0, r1, r4, r7           ; 020F23DC 9407c1e0
	sub      r7, r2, r0               ; 020F23E0 007042e0
	b        .loc_020F25C8            ; 020F23E4 770000ea
.loc_020F23E8:
	bl       PadGetPressed            ; 020F23E8 f41ffeeb
	tst      r0, #0x80                ; 020F23EC 800010e3
	ldr      r0, [r6, #0x34]          ; 020F23F0 340096e5
	beq      .loc_020F2400            ; 020F23F4 0100000a
	add      r2, r0, #9               ; 020F23F8 092080e2
	b        .loc_020F23D4            ; 020F23FC f4ffffea
.loc_020F2400:
	cmp      r0, #0                   ; 020F2400 000050e3
	blt      .loc_020F24E8            ; 020F2404 370000ba
	cmp      r0, #2                   ; 020F2408 020050e3
	bgt      .loc_020F24E8            ; 020F240C 350000ca
	mov      sl, #1                   ; 020F2410 01a0a0e3
	cmp      r0, #0                   ; 020F2414 000050e3
	movne    sl, #0                   ; 020F2418 00a0a013
	bl       PadGetRepeat             ; 020F241C f31ffeeb
	and      r0, r0, #0x20            ; 020F2420 200000e2
	cmp      r0, #0x20                ; 020F2424 200050e3
	bne      .loc_020F244C            ; 020F2428 0700001a
	cmp      sl, #0                   ; 020F242C 00005ae3
	moveq    r0, #1                   ; 020F2430 0100a003
	beq      .loc_020F2450            ; 020F2434 0500000a
	bl       PadGetPressed            ; 020F2438 e01ffeeb
	and      r0, r0, #0x20            ; 020F243C 200000e2
	cmp      r0, #0x20                ; 020F2440 200050e3
	moveq    r0, #1                   ; 020F2444 0100a003
	beq      .loc_020F2450            ; 020F2448 0000000a
.loc_020F244C:
	mov      r0, #0                   ; 020F244C 0000a0e3
.loc_020F2450:
	cmp      r0, #0                   ; 020F2450 000050e3
	ldr      r0, [r6, #0x34]          ; 020F2454 340096e5
	beq      .loc_020F247C            ; 020F2458 0700000a
	add      r2, r0, #5               ; 020F245C 052080e2
	smull    r0, r7, r5, r2           ; 020F2460 9502c7e0
	add      r7, r7, r2, lsr #31      ; 020F2464 a27f87e0
	smull    r0, r1, r4, r7           ; 020F2468 9407c1e0
	sub      r7, r2, r0               ; 020F246C 007042e0
	cmp      r7, #5                   ; 020F2470 050057e3
	moveq    r7, #2                   ; 020F2474 0270a003
	b        .loc_020F25C8            ; 020F2478 520000ea
.loc_020F247C:
	mov      sl, #1                   ; 020F247C 01a0a0e3
	cmp      r0, #2                   ; 020F2480 020050e3
	movne    sl, #0                   ; 020F2484 00a0a013
	bl       PadGetRepeat             ; 020F2488 d81ffeeb
	and      r0, r0, #0x10            ; 020F248C 100000e2
	cmp      r0, #0x10                ; 020F2490 100050e3
	bne      .loc_020F24B8            ; 020F2494 0700001a
	cmp      sl, #0                   ; 020F2498 00005ae3
	moveq    r0, #1                   ; 020F249C 0100a003
	beq      .loc_020F24BC            ; 020F24A0 0500000a
	bl       PadGetPressed            ; 020F24A4 c51ffeeb
	and      r0, r0, #0x10            ; 020F24A8 100000e2
	cmp      r0, #0x10                ; 020F24AC 100050e3
	moveq    r0, #1                   ; 020F24B0 0100a003
	beq      .loc_020F24BC            ; 020F24B4 0000000a
.loc_020F24B8:
	mov      r0, #0                   ; 020F24B8 0000a0e3
.loc_020F24BC:
	cmp      r0, #0                   ; 020F24BC 000050e3
	beq      .loc_020F25C8            ; 020F24C0 4000000a
	ldr      r0, [r6, #0x34]          ; 020F24C4 340096e5
	add      r2, r0, #7               ; 020F24C8 072080e2
	smull    r0, r7, r5, r2           ; 020F24CC 9502c7e0
	add      r7, r7, r2, lsr #31      ; 020F24D0 a27f87e0
	smull    r0, r1, r4, r7           ; 020F24D4 9407c1e0
	sub      r7, r2, r0               ; 020F24D8 007042e0
	cmp      r7, #3                   ; 020F24DC 030057e3
	moveq    r7, #0                   ; 020F24E0 0070a003
	b        .loc_020F25C8            ; 020F24E4 370000ea
.loc_020F24E8:
	cmp      r0, #3                   ; 020F24E8 030050e3
	blt      .loc_020F25C8            ; 020F24EC 350000ba
	cmp      r0, #5                   ; 020F24F0 050050e3
	bgt      .loc_020F25C8            ; 020F24F4 330000ca
	mov      sl, #1                   ; 020F24F8 01a0a0e3
	cmp      r0, #3                   ; 020F24FC 030050e3
	movne    sl, #0                   ; 020F2500 00a0a013
	bl       PadGetRepeat             ; 020F2504 b91ffeeb
	and      r0, r0, #0x20            ; 020F2508 200000e2
	cmp      r0, #0x20                ; 020F250C 200050e3
	bne      .loc_020F2534            ; 020F2510 0700001a
	cmp      sl, #0                   ; 020F2514 00005ae3
	moveq    r0, #1                   ; 020F2518 0100a003
	beq      .loc_020F2538            ; 020F251C 0500000a
	bl       PadGetPressed            ; 020F2520 a61ffeeb
	and      r0, r0, #0x20            ; 020F2524 200000e2
	cmp      r0, #0x20                ; 020F2528 200050e3
	moveq    r0, #1                   ; 020F252C 0100a003
	beq      .loc_020F2538            ; 020F2530 0000000a
.loc_020F2534:
	mov      r0, #0                   ; 020F2534 0000a0e3
.loc_020F2538:
	cmp      r0, #0                   ; 020F2538 000050e3
	ldr      r0, [r6, #0x34]          ; 020F253C 340096e5
	beq      .loc_020F2564            ; 020F2540 0700000a
	add      r2, r0, #5               ; 020F2544 052080e2
	smull    r0, r7, r5, r2           ; 020F2548 9502c7e0
	add      r7, r7, r2, lsr #31      ; 020F254C a27f87e0
	smull    r0, r1, r4, r7           ; 020F2550 9407c1e0
	sub      r7, r2, r0               ; 020F2554 007042e0
	cmp      r7, #2                   ; 020F2558 020057e3
	moveq    r7, #5                   ; 020F255C 0570a003
	b        .loc_020F25C8            ; 020F2560 180000ea
.loc_020F2564:
	mov      sl, #1                   ; 020F2564 01a0a0e3
	cmp      r0, #5                   ; 020F2568 050050e3
	movne    sl, #0                   ; 020F256C 00a0a013
	bl       PadGetRepeat             ; 020F2570 9e1ffeeb
	and      r0, r0, #0x10            ; 020F2574 100000e2
	cmp      r0, #0x10                ; 020F2578 100050e3
	bne      .loc_020F25A0            ; 020F257C 0700001a
	cmp      sl, #0                   ; 020F2580 00005ae3
	moveq    r0, #1                   ; 020F2584 0100a003
	beq      .loc_020F25A4            ; 020F2588 0500000a
	bl       PadGetPressed            ; 020F258C 8b1ffeeb
	and      r0, r0, #0x10            ; 020F2590 100000e2
	cmp      r0, #0x10                ; 020F2594 100050e3
	moveq    r0, #1                   ; 020F2598 0100a003
	beq      .loc_020F25A4            ; 020F259C 0000000a
.loc_020F25A0:
	mov      r0, #0                   ; 020F25A0 0000a0e3
.loc_020F25A4:
	cmp      r0, #0                   ; 020F25A4 000050e3
	beq      .loc_020F25C8            ; 020F25A8 0600000a
	ldr      r0, [r6, #0x34]          ; 020F25AC 340096e5
	add      r2, r0, #7               ; 020F25B0 072080e2
	smull    r0, r7, r5, r2           ; 020F25B4 9502c7e0
	add      r7, r7, r2, lsr #31      ; 020F25B8 a27f87e0
	smull    r0, r1, r4, r7           ; 020F25BC 9407c1e0
	subs     r7, r2, r0               ; 020F25C0 007052e0
	moveq    r7, #3                   ; 020F25C4 0370a003
.loc_020F25C8:
	cmp      sb, #0                   ; 020F25C8 000059e3
	beq      .loc_020F2618            ; 020F25CC 1100000a
	ldr      r0, [r6, #0x30]          ; 020F25D0 300096e5
	mov      r1, fp                   ; 020F25D4 0b10a0e1
	sub      r2, fp, #2               ; 020F25D8 02204be2
	bl       Sub_020E01AC             ; 020F25DC f2b6ffeb
	ldr      r0, [r6, #0x30]          ; 020F25E0 300096e5
	mov      r1, fp                   ; 020F25E4 0b10a0e1
	bl       Sub_020DFF58             ; 020F25E8 5ab6ffeb
	ldr      r0, [r6, #0x30]          ; 020F25EC 300096e5
	mov      r1, #0x1e                ; 020F25F0 1e10a0e3
	bl       Sub_020DFF58             ; 020F25F4 57b6ffeb
	mov      r0, #2                   ; 020F25F8 0200a0e3
	bl       SoundEffectPlay          ; 020F25FC f466feeb
	ldr      r0, [r6, #0x44]          ; 020F2600 440096e5
	bl       Sub_020ECF6C             ; 020F2604 58eaffeb
	mov      r0, #0x14                ; 020F2608 1400a0e3
	add      sp, sp, #0x58            ; 020F260C 58d08de2
	str      r0, [r6, #0x2c]          ; 020F2610 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2614 f88fbde8
.loc_020F2618:
	cmp      r8, #0                   ; 020F2618 000058e3
	beq      .loc_020F2660            ; 020F261C 0f00000a
	ldr      r0, [r6, #0x20]          ; 020F2620 200096e5
	ldr      r1, [r6, #0x34]          ; 020F2624 341096e5
	bl       Sub_020F2214             ; 020F2628 f9feffeb
	cmp      r0, #0                   ; 020F262C 000050e3
	beq      .loc_020F2658            ; 020F2630 0800000a
	ldr      r0, [r6, #0x30]          ; 020F2634 300096e5
	mov      r1, #0x14                ; 020F2638 1410a0e3
	bl       Sub_020DFF58             ; 020F263C 45b6ffeb
	mov      r0, #1                   ; 020F2640 0100a0e3
	bl       SoundEffectPlay          ; 020F2644 e266feeb
	mov      r0, #0x28                ; 020F2648 2800a0e3
	add      sp, sp, #0x58            ; 020F264C 58d08de2
	str      r0, [r6, #0x2c]          ; 020F2650 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2654 f88fbde8
.loc_020F2658:
	mov      r0, #3                   ; 020F2658 0300a0e3
	bl       SoundEffectPlay          ; 020F265C dc66feeb
.loc_020F2660:
	ldr      r0, [r6, #0x34]          ; 020F2660 340096e5
	cmp      r7, r0                   ; 020F2664 000057e1
	addeq    sp, sp, #0x58            ; 020F2668 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F266C f88fbd08
	str      r7, [r6, #0x34]          ; 020F2670 347086e5
	ldr      r0, [r6, #0x30]          ; 020F2674 300096e5
	mov      r1, fp                   ; 020F2678 0b10a0e1
	mov      r2, r7                   ; 020F267C 0720a0e1
	bl       Sub_020E01AC             ; 020F2680 c9b6ffeb
	ldr      r0, [r6, #0x30]          ; 020F2684 300096e5
	mov      r1, fp                   ; 020F2688 0b10a0e1
	bl       Sub_020DFF58             ; 020F268C 31b6ffeb
	ldr      r0, [r6, #0x30]          ; 020F2690 300096e5
	mov      r1, #0xa                 ; 020F2694 0a10a0e3
	bl       Sub_020DFF58             ; 020F2698 2eb6ffeb
	mov      r0, #0                   ; 020F269C 0000a0e3
	bl       SoundEffectStop          ; 020F26A0 0d67feeb
	mov      r0, #0                   ; 020F26A4 0000a0e3
	bl       SoundEffectPlay          ; 020F26A8 c966feeb
	ldr      r0, [r6, #0x1c]          ; 020F26AC 1c0096e5
	ldr      r1, [r6, #0x34]          ; 020F26B0 341096e5
	bl       MsgGetString             ; 020F26B4 6cccfeeb
	mov      r1, r0                   ; 020F26B8 0010a0e1
	ldr      r0, [r6, #0x44]          ; 020F26BC 440096e5
	bl       Sub_020ECEE0             ; 020F26C0 06eaffeb
	add      sp, sp, #0x58            ; 020F26C4 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F26C8 f88fbde8
.loc_020F26CC:
	mov      r0, r8                   ; 020F26CC 0800a0e1
	bl       Sub_02080E98             ; 020F26D0 f039feeb
	str      r0, [r6, #0x38]          ; 020F26D4 380086e5
	ldr      r0, [r6, #0x1c]          ; 020F26D8 1c0096e5
	mov      r1, r4                   ; 020F26DC 0410a0e1
	bl       MsgGetString             ; 020F26E0 61ccfeeb
	mov      r5, r0                   ; 020F26E4 0050a0e1
	ldr      r0, [r6, #0x1c]          ; 020F26E8 1c0096e5
	mov      r1, #7                   ; 020F26EC 0710a0e3
	bl       MsgGetString             ; 020F26F0 5dccfeeb
	str      r0, [sp, #4]             ; 020F26F4 04008de5
	mov      r4, #8                   ; 020F26F8 0840a0e3
	ldr      r0, [r6, #0x1c]          ; 020F26FC 1c0096e5
	mov      r1, r4                   ; 020F2700 0410a0e1
	bl       MsgGetString             ; 020F2704 58ccfeeb
	str      r0, [sp, #8]             ; 020F2708 08008de5
	mov      r0, #0xb                 ; 020F270C 0b00a0e3
	strb     r0, [sp, #0x18]          ; 020F2710 1800cde5
	mov      r0, #0xc                 ; 020F2714 0c00a0e3
	strb     r0, [sp, #0x19]          ; 020F2718 1900cde5
	mov      r0, #0xd                 ; 020F271C 0d00a0e3
	sub      r1, r4, #9               ; 020F2720 091044e2
	strb     r0, [sp, #0x1a]          ; 020F2724 1a00cde5
	add      r0, r6, #0x3c            ; 020F2728 3c0086e2
	str      r1, [sp, #0x14]          ; 020F272C 14108de5
	str      r0, [sp, #0x30]          ; 020F2730 30008de5
	mov      r1, r5                   ; 020F2734 0510a0e1
	add      r0, sp, #0xc             ; 020F2738 0c008de2
	add      r2, sp, #4               ; 020F273C 04208de2
	str      r8, [sp, #0xc]           ; 020F2740 0c808de5
	str      r8, [sp, #0x10]          ; 020F2744 10808de5
	str      r8, [sp, #0x1c]          ; 020F2748 1c808de5
	str      r8, [sp, #0x38]          ; 020F274C 38808de5
	str      fp, [sp, #0x20]          ; 020F2750 20b08de5
	str      fp, [sp, #0x34]          ; 020F2754 34b08de5
	bl       MsgWindowOpen            ; 020F2758 d899feeb
	mov      r0, #0x1e                ; 020F275C 1e00a0e3
	add      sp, sp, #0x58            ; 020F2760 58d08de2
	str      r0, [r6, #0x2c]          ; 020F2764 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2768 f88fbde8
.loc_020F276C:
	bl       MsgWindowIsClosed        ; 020F276C fda0feeb
	cmp      r0, #0                   ; 020F2770 000050e3
	addeq    sp, sp, #0x58            ; 020F2774 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2778 f88fbd08
	ldr      r1, [r6, #0x38]          ; 020F277C 381096e5
	mov      r0, r8                   ; 020F2780 0800a0e1
	bl       Sub_02080EC0             ; 020F2784 cd39feeb
	ldr      r0, [r6, #0x3c]          ; 020F2788 3c0096e5
	cmp      r0, #0                   ; 020F278C 000050e3
	streq    fp, [r6, #0x28]          ; 020F2790 28b08605
	moveq    r0, #0x64                ; 020F2794 6400a003
	addeq    sp, sp, #0x58            ; 020F2798 58d08d02
	streq    r0, [r6, #0x2c]          ; 020F279C 2c008605
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F27A0 f88fbd08
	ldr      r0, [r6, #0x30]          ; 020F27A4 300096e5
	ldr      r2, [r6, #0x34]          ; 020F27A8 342096e5
	mov      r1, fp                   ; 020F27AC 0b10a0e1
	bl       Sub_020E01AC             ; 020F27B0 7db6ffeb
	ldr      r0, [r6, #0x30]          ; 020F27B4 300096e5
	mov      r1, fp                   ; 020F27B8 0b10a0e1
	bl       Sub_020DFF58             ; 020F27BC e5b5ffeb
	ldr      r0, [r6, #0x30]          ; 020F27C0 300096e5
	mov      r1, #0x28                ; 020F27C4 2810a0e3
	bl       Sub_020DFF58             ; 020F27C8 e2b5ffeb
	ldr      r0, [r6, #0x1c]          ; 020F27CC 1c0096e5
	ldr      r1, [r6, #0x34]          ; 020F27D0 341096e5
	bl       MsgGetString             ; 020F27D4 24ccfeeb
	mov      r1, r0                   ; 020F27D8 0010a0e1
	ldr      r0, [r6, #0x44]          ; 020F27DC 440096e5
	bl       Sub_020ECEE0             ; 020F27E0 bee9ffeb
	mov      r0, #0xa                 ; 020F27E4 0a00a0e3
	add      sp, sp, #0x58            ; 020F27E8 58d08de2
	str      r0, [r6, #0x2c]          ; 020F27EC 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F27F0 f88fbde8
.loc_020F27F4:
	ldr      r0, [r6, #0x30]          ; 020F27F4 300096e5
	mov      r1, r4                   ; 020F27F8 0410a0e1
	mov      r2, #0x10                ; 020F27FC 1020a0e3
	bl       Sub_020E0014             ; 020F2800 03b6ffeb
	cmp      r0, #0                   ; 020F2804 000050e3
	addeq    sp, sp, #0x58            ; 020F2808 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F280C f88fbd08
	ldr      r1, [r6, #0x34]          ; 020F2810 341096e5
	mov      r0, #0x64                ; 020F2814 6400a0e3
	add      r1, r1, #2               ; 020F2818 021081e2
	str      r1, [r6, #0x28]          ; 020F281C 281086e5
	add      sp, sp, #0x58            ; 020F2820 58d08de2
	str      r0, [r6, #0x2c]          ; 020F2824 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2828 f88fbde8
.loc_020F282C:
	ldr      r0, [r6, #0x24]          ; 020F282C 240096e5
	cmp      r0, #0                   ; 020F2830 000050e3
	addeq    sp, sp, #0x58            ; 020F2834 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2838 f88fbd08
	ldr      r0, [r6, #0x30]          ; 020F283C 300096e5
	bl       Sub_020DFFD8             ; 020F2840 e4b5ffeb
	ldr      r0, [r6, #0x40]          ; 020F2844 400096e5
	sub      r1, r8, #1               ; 020F2848 011048e2
	cmp      r0, r1                   ; 020F284C 010050e1
	beq      .loc_020F2860            ; 020F2850 0200000a
	bl       ObjDestroy               ; 020F2854 5249feeb
	sub      r0, r8, #1               ; 020F2858 010048e2
	str      r0, [r6, #0x40]          ; 020F285C 400086e5
.loc_020F2860:
	ldr      r0, [r6, #0x44]          ; 020F2860 440096e5
	bl       Sub_020ECE34             ; 020F2864 72e9ffeb
	mov      r0, r6                   ; 020F2868 0600a0e1
	bl       TaskDelete               ; 020F286C 291afeeb
	add      sp, sp, #0x58            ; 020F2870 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2874 f88fbde8
	.word    0x2AAAAAAB          ; 020F2878
	.word    0x02144A68          ; 020F287C
	.word    0x02144AE8          ; 020F2880


Sub_020F2884::
; Leaf function (calls nothing)
; arm at 0x020F2884, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020F2884 08009fe5
	mov      r1, #0                   ; 020F2888 0010a0e3
	str      r1, [r0]                 ; 020F288C 001080e5
	bx       lr                       ; 020F2890 1eff2fe1
	.word    0x0223B570          ; 020F2894


Sub_020F2898::
; General logic (not yet identified)
; arm at 0x020F2898, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F2898 08402de9
	ldr      r0, [pc, #0x14]          ; 020F289C 14009fe5
	ldr      r0, [r0]                 ; 020F28A0 000090e5
	cmp      r0, #0                   ; 020F28A4 000050e3
	moveq    r0, #0                   ; 020F28A8 0000a003
	popeq    {r3, pc}                 ; 020F28AC 0880bd08
	bl       TaskFindById             ; 020F28B0 291afeeb
	pop      {r3, pc}                 ; 020F28B4 0880bde8
	.word    0x0223B574          ; 020F28B8


CacheMpu_020F28BC::
; General logic (not yet identified)
; arm at 0x020F28BC, 0x4C bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020F29F4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F28BC 38402de9
	ldr      r4, [pc, #0x34]          ; 020F28C0 34409fe5
	mov      r5, r0                   ; 020F28C4 0050a0e1
	ldr      r0, [r4]                 ; 020F28C8 000094e5
	cmp      r0, #0                   ; 020F28CC 000050e3
	movne    r0, #0                   ; 020F28D0 0000a013
	popne    {r3, r4, r5, pc}         ; 020F28D4 3880bd18
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020F28D8 20009fe5
	; func pointer
	ldr      r1, [pc, #0x20]          ; 020F28DC 20109fe5
	mov      r2, #0x200               ; 020F28E0 022ca0e3
	bl       CacheMpu_02079040        ; 020F28E4 d519feeb
	ldr      r2, [r0, #0x14]          ; 020F28E8 142090e5
	mov      r1, r5                   ; 020F28EC 0510a0e1
	str      r2, [r4]                 ; 020F28F0 002084e5
	bl       Sub_020F29F4             ; 020F28F4 3e0000eb
	pop      {r3, r4, r5, pc}         ; 020F28F8 3880bde8
	.word    0x0223B574          ; 020F28FC
	; func pointer -> Sub_020F29D0
	.word    0x020F29D0          ; 020F2900
	; func pointer -> Sub_020F29E0
	.word    0x020F29E0          ; 020F2904


Sub_020F2908::
; General logic (not yet identified)
; arm at 0x020F2908, 0x18 bytes
; calls: Sub_020F2944
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F2908 08402de9
	bl       Sub_020F2944             ; 020F290C 0c0000eb
	cmp      r0, #0                   ; 020F2910 000050e3
	moveq    r0, #1                   ; 020F2914 0100a003
	movne    r0, #0                   ; 020F2918 0000a013
	pop      {r3, pc}                 ; 020F291C 0880bde8


Sub_020F2920::
; General logic (not yet identified)
; arm at 0x020F2920, 0x24 bytes
; calls: Sub_020F2898
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F2920 08402de9
	bl       Sub_020F2898             ; 020F2924 dbffffeb
	cmp      r0, #0                   ; 020F2928 000050e3
	moveq    r0, #0                   ; 020F292C 0000a003
	ldrne    r1, [r0, #0x2c]          ; 020F2930 2c109015
	orrne    r1, r1, #0x80000000      ; 020F2934 02118113
	strne    r1, [r0, #0x2c]          ; 020F2938 2c108015
	movne    r0, #1                   ; 020F293C 0100a013
	pop      {r3, pc}                 ; 020F2940 0880bde8


Sub_020F2944::
; Leaf function (calls nothing)
; arm at 0x020F2944, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F2944 10009fe5
	ldr      r0, [r0]                 ; 020F2948 000090e5
	cmp      r0, #0                   ; 020F294C 000050e3
	moveq    r0, #1                   ; 020F2950 0100a003
	movne    r0, #0                   ; 020F2954 0000a013
	bx       lr                       ; 020F2958 1eff2fe1
	.word    0x0223B574          ; 020F295C


Sub_020F2960::
; General logic (not yet identified)
; arm at 0x020F2960, 0x70 bytes
; calls: Sub_020F2898, SpeciesGetInfo
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020F2960 70402de9
	mov      r6, r0                   ; 020F2964 0060a0e1
	mov      r5, r1                   ; 020F2968 0150a0e1
	bl       Sub_020F2898             ; 020F296C c9ffffeb
	movs     r4, r0                   ; 020F2970 0040b0e1
	moveq    r0, #0                   ; 020F2974 0000a003
	popeq    {r4, r5, r6, pc}         ; 020F2978 7080bd08
	ldr      r0, [r4, #0x2c]          ; 020F297C 2c0094e5
	cmp      r6, #0                   ; 020F2980 000056e3
	bic      r0, r0, #6               ; 020F2984 0600c0e3
	str      r0, [r4, #0x2c]          ; 020F2988 2c0084e5
	blt      .loc_020F29A0            ; 020F298C 030000ba
	mov      r0, r6                   ; 020F2990 0600a0e1
	bl       SpeciesGetInfo           ; 020F2994 8fe7feeb
	cmp      r0, #0                   ; 020F2998 000050e3
	bne      .loc_020F29B4            ; 020F299C 0400001a
.loc_020F29A0:
	ldr      r1, [r4, #0x2c]          ; 020F29A0 2c1094e5
	mov      r0, #1                   ; 020F29A4 0100a0e3
	orr      r1, r1, #4               ; 020F29A8 041081e3
	str      r1, [r4, #0x2c]          ; 020F29AC 2c1084e5
	pop      {r4, r5, r6, pc}         ; 020F29B0 7080bde8
.loc_020F29B4:
	ldr      r1, [r4, #0x2c]          ; 020F29B4 2c1094e5
	mov      r0, #1                   ; 020F29B8 0100a0e3
	orr      r1, r1, #2               ; 020F29BC 021081e3
	str      r1, [r4, #0x2c]          ; 020F29C0 2c1084e5
	str      r6, [r4, #0x30]          ; 020F29C4 306084e5
	str      r5, [r4, #0x34]          ; 020F29C8 345084e5
	pop      {r4, r5, r6, pc}         ; 020F29CC 7080bde8


Sub_020F29D0::
; General logic (not yet identified)
; arm at 0x020F29D0, 0x10 bytes
; calls: TaskGetCurrent, Sub_020F2D4C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F29D0 08402de9
	bl       TaskGetCurrent           ; 020F29D4 d919feeb
	bl       Sub_020F2D4C             ; 020F29D8 db0000eb
	pop      {r3, pc}                 ; 020F29DC 0880bde8


Sub_020F29E0::
; Leaf function (calls nothing)
; arm at 0x020F29E0, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020F29E0 08009fe5
	mov      r1, #0                   ; 020F29E4 0010a0e3
	str      r1, [r0]                 ; 020F29E8 001080e5
	bx       lr                       ; 020F29EC 1eff2fe1
	.word    0x0223B574          ; 020F29F0


Sub_020F29F4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F29F4, 0x358 bytes
; calls: ResourceRefAcquire, Thunk_02088138, Sub_02087A48, Sub_02088154, Sub_020881FC, HeapAlloc, AllocCountInc, Thunk_02088E5C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F29F4 f04f2de9
	sub      sp, sp, #0x5c            ; 020F29F8 5cd04de2
	mov      sl, r0                   ; 020F29FC 00a0a0e1
	add      r4, sl, #0x1c            ; 020F2A00 1c408ae2
	ldm      r1, {r0, r1, r2, r3}     ; 020F2A04 0f0091e8
	mov      r6, #0                   ; 020F2A08 0060a0e3
	stm      r4, {r0, r1, r2, r3}     ; 020F2A0C 0f0084e8
	mov      r0, r6                   ; 020F2A10 0600a0e1
	bl       ResourceRefAcquire       ; 020F2A14 c458feeb
	mov      r5, #6                   ; 020F2A18 0650a0e3
	mov      r0, r5                   ; 020F2A1C 0500a0e1
	bl       ResourceRefAcquire       ; 020F2A20 c158feeb
	mov      r4, #0x33                ; 020F2A24 3340a0e3
	mov      r0, r4                   ; 020F2A28 0400a0e1
	bl       Thunk_02088138           ; 020F2A2C c155feeb
	; ptr 0x02144DC8
	ldr      r2, [pc, #0x308]         ; 020F2A30 08239fe5
	; ptr 0x02144DC4
	ldr      r1, [pc, #0x308]         ; 020F2A34 08139fe5
	ldrh     r8, [r2]                 ; 020F2A38 b080d2e1
	ldrh     r3, [r2, #2]             ; 020F2A3C b230d2e1
	add      r0, sp, #0x10            ; 020F2A40 10008de2
	strh     r8, [sp, #0x10]          ; 020F2A44 b081cde1
	strh     r3, [sp, #0x12]          ; 020F2A48 b231cde1
	ldrh     sb, [r2, #4]             ; 020F2A4C b490d2e1
	ldrh     r8, [r2, #6]             ; 020F2A50 b680d2e1
	ldrh     r3, [r1]                 ; 020F2A54 b030d1e1
	add      r7, sp, #0xc             ; 020F2A58 0c708de2
	strh     sb, [sp, #0x14]          ; 020F2A5C b491cde1
	strh     r8, [sp, #0x16]          ; 020F2A60 b681cde1
	ldrh     r1, [r1, #2]             ; 020F2A64 b210d1e1
	mov      r2, r4                   ; 020F2A68 0420a0e1
	strh     r3, [sp, #0xc]           ; 020F2A6C bc30cde1
	strh     r1, [sp, #0xe]           ; 020F2A70 be10cde1
	ldrb     r1, [sl, #0x24]          ; 020F2A74 2410dae5
	str      r1, [sp]                 ; 020F2A78 00108de5
	stmib    sp, {r0, r7}             ; 020F2A7C 81008de9
	ldrh     r3, [sl, #0x2a]          ; 020F2A80 ba32dae1
	ldr      r0, [sl, #0x1c]          ; 020F2A84 1c009ae5
	ldr      r1, [sl, #0x20]          ; 020F2A88 20109ae5
	bl       Sub_02087A48             ; 020F2A8C ed53feeb
	mov      r0, r4                   ; 020F2A90 0400a0e1
	bl       Sub_02088154             ; 020F2A94 ae55feeb
	add      r0, r0, #0               ; 020F2A98 000080e2
	lsl      r0, r0, #0x10            ; 020F2A9C 0008a0e1
	lsr      r8, r0, #0x10            ; 020F2AA0 2088a0e1
	mov      r0, r4                   ; 020F2AA4 0400a0e1
	bl       Sub_020881FC             ; 020F2AA8 d355feeb
	ldr      r1, [sl, #0x1c]          ; 020F2AAC 1c109ae5
	mov      r0, #7                   ; 020F2AB0 0700a0e3
	str      r1, [sp, #0x2c]          ; 020F2AB4 2c108de5
	ldr      r1, [sl, #0x20]          ; 020F2AB8 20109ae5
	mov      r2, #0xb                 ; 020F2ABC 0b20a0e3
	str      r1, [sp, #0x30]          ; 020F2AC0 30108de5
	str      r0, [sp, #0x38]          ; 020F2AC4 38008de5
	str      r5, [sp, #0x34]          ; 020F2AC8 34508de5
	ldrb     r3, [sl, #0x24]          ; 020F2ACC 2430dae5
	mov      r0, #0x1c                ; 020F2AD0 1c00a0e3
	mov      r1, #0xe                 ; 020F2AD4 0e10a0e3
	strh     r0, [sp, #0x4c]          ; 020F2AD8 bc04cde1
	add      r0, r3, #3               ; 020F2ADC 030083e2
	str      r0, [sp, #0x3c]          ; 020F2AE0 3c008de5
	mov      r0, #2                   ; 020F2AE4 0200a0e3
	str      r2, [sp, #0x40]          ; 020F2AE8 40208de5
	str      r1, [sp, #0x44]          ; 020F2AEC 44108de5
	strh     r0, [sp, #0x4e]          ; 020F2AF0 be04cde1
	strh     r0, [sp, #0x50]          ; 020F2AF4 b005cde1
	mov      r0, #9                   ; 020F2AF8 0900a0e3
	strh     r0, [sp, #0x52]          ; 020F2AFC b205cde1
	ldr      r0, [pc, #0x240]         ; 020F2B00 40029fe5
	mov      r1, #0x50                ; 020F2B04 5010a0e3
	ldr      r0, [r0]                 ; 020F2B08 000090e5
	mov      r2, #4                   ; 020F2B0C 0420a0e3
	str      r8, [sp, #0x48]          ; 020F2B10 48808de5
	strh     r6, [sp, #0x54]          ; 020F2B14 b465cde1
	bl       HeapAlloc                ; 020F2B18 ebd6fceb
	movs     r4, r0                   ; 020F2B1C 0040b0e1
	beq      .loc_020F2B28            ; 020F2B20 0000000a
	bl       AllocCountInc            ; 020F2B24 7b1dfeeb
.loc_020F2B28:
	add      r1, sp, #0x2c            ; 020F2B28 2c108de2
	mov      r0, r4                   ; 020F2B2C 0400a0e1
	str      r4, [sl, #0x3c]          ; 020F2B30 3c408ae5
	bl       Thunk_02088E5C           ; 020F2B34 c858feeb
	ldr      r0, [pc, #0x208]         ; 020F2B38 08029fe5
	ldrsh    r3, [sp, #0x4c]          ; 020F2B3C fc34dde1
	ldrsh    r2, [sp, #0x4e]          ; 020F2B40 fe24dde1
	ldr      r0, [r0]                 ; 020F2B44 000090e5
	mov      r1, #0x190               ; 020F2B48 191ea0e3
	smulbb   r2, r3, r2               ; 020F2B4C 830262e1
	lsl      r2, r2, #0x11            ; 020F2B50 8228a0e1
	add      r2, r8, r2, lsr #16      ; 020F2B54 222888e0
	lsl      r3, r2, #0x10            ; 020F2B58 0238a0e1
	mov      r2, #4                   ; 020F2B5C 0420a0e3
	lsr      r8, r3, #0x10            ; 020F2B60 2388a0e1
	bl       HeapAlloc                ; 020F2B64 d8d6fceb
	movs     r4, r0                   ; 020F2B68 0040b0e1
	beq      .loc_020F2B74            ; 020F2B6C 0000000a
	bl       AllocCountInc            ; 020F2B70 681dfeeb
.loc_020F2B74:
	mov      r7, #0                   ; 020F2B74 0070a0e3
	mov      r0, r4                   ; 020F2B78 0400a0e1
	mov      r1, r7                   ; 020F2B7C 0710a0e1
	mov      r2, #0x190               ; 020F2B80 192ea0e3
	str      r4, [sl, #0x40]          ; 020F2B84 40408ae5
	bl       MiCpuFill8               ; 020F2B88 fe54fceb
	mov      fp, #0x1c                ; 020F2B8C 1cb0a0e3
	mov      sb, r7                   ; 020F2B90 0790a0e1
	mvn      r5, #0                   ; 020F2B94 0050e0e3
	mov      r4, #1                   ; 020F2B98 0140a0e3
.loc_020F2B9C:
	ldr      r0, [sl, #0x1c]          ; 020F2B9C 1c009ae5
	lsr      r1, r7, #0x1f            ; 020F2BA0 a71fa0e1
	str      r0, [sp, #0x2c]          ; 020F2BA4 2c008de5
	ldr      r2, [sl, #0x20]          ; 020F2BA8 20209ae5
	rsb      r0, r1, r7, lsl #31      ; 020F2BAC 870f61e0
	adds     r0, r1, r0, ror #31      ; 020F2BB0 e00f91e0
	str      r2, [sp, #0x30]          ; 020F2BB4 30208de5
	str      r6, [sp, #0x34]          ; 020F2BB8 34608de5
	str      r5, [sp, #0x38]          ; 020F2BBC 38508de5
	ldrb     r0, [sl, #0x24]          ; 020F2BC0 2400dae5
	add      r0, r0, #3               ; 020F2BC4 030080e2
	str      r0, [sp, #0x3c]          ; 020F2BC8 3c008de5
	movne    r0, #0xe                 ; 020F2BCC 0e00a013
	moveq    r0, #0xf                 ; 020F2BD0 0f00a003
	str      r0, [sp, #0x44]          ; 020F2BD4 44008de5
	lsl      r0, r7, #1               ; 020F2BD8 8700a0e1
	add      r0, r0, #0xb             ; 020F2BDC 0b0080e2
	strh     r0, [sp, #0x52]          ; 020F2BE0 b205cde1
	mov      r0, #2                   ; 020F2BE4 0200a0e3
	strh     fp, [sp, #0x4c]          ; 020F2BE8 bcb4cde1
	strh     r0, [sp, #0x4e]          ; 020F2BEC be04cde1
	strh     r0, [sp, #0x50]          ; 020F2BF0 b005cde1
	str      r4, [sp, #0x40]          ; 020F2BF4 40408de5
	str      r8, [sp, #0x48]          ; 020F2BF8 48808de5
	strh     sb, [sp, #0x54]          ; 020F2BFC b495cde1
	ldr      r1, [sl, #0x40]          ; 020F2C00 40109ae5
	mov      r0, #0x50                ; 020F2C04 5000a0e3
	mla      r0, r7, r0, r1           ; 020F2C08 971020e0
	ldrsh    r2, [sp, #0x4c]          ; 020F2C0C fc24dde1
	ldrsh    r3, [sp, #0x4e]          ; 020F2C10 fe34dde1
	add      r1, sp, #0x2c            ; 020F2C14 2c108de2
	smulbb   r2, r2, r3               ; 020F2C18 820362e1
	lsl      r2, r2, #0x11            ; 020F2C1C 8228a0e1
	add      r2, r8, r2, lsr #16      ; 020F2C20 222888e0
	lsl      r2, r2, #0x10            ; 020F2C24 0228a0e1
	lsr      r8, r2, #0x10            ; 020F2C28 2288a0e1
	bl       Thunk_02088E5C           ; 020F2C2C 8a58feeb
	add      r7, r7, #1               ; 020F2C30 017087e2
	cmp      r7, #5                   ; 020F2C34 050057e3
	blt      .loc_020F2B9C            ; 020F2C38 d7ffffba
	ldr      r1, [sl, #0x1c]          ; 020F2C3C 1c109ae5
	mov      r5, #1                   ; 020F2C40 0150a0e3
	mov      r0, #0x10                ; 020F2C44 1000a0e3
	mov      r4, #0x28                ; 020F2C48 2840a0e3
	str      r1, [sp, #0x18]          ; 020F2C4C 18108de5
	str      r0, [sp, #0x20]          ; 020F2C50 20008de5
	str      r5, [sp, #0x1c]          ; 020F2C54 1c508de5
	str      r4, [sp, #0x24]          ; 020F2C58 24408de5
	ldrb     r2, [sl, #0x25]          ; 020F2C5C 2520dae5
	add      r1, sp, #0x18            ; 020F2C60 18108de2
	add      r0, sl, #0x48            ; 020F2C64 48008ae2
	strb     r2, [sp, #0x28]          ; 020F2C68 2820cde5
	ldrb     r2, [sl, #0x27]          ; 020F2C6C 2720dae5
	mov      r6, #0                   ; 020F2C70 0060a0e3
	strb     r2, [sp, #0x29]          ; 020F2C74 2920cde5
	ldrb     r2, [sl, #0x28]          ; 020F2C78 2820dae5
	strb     r2, [sp, #0x2a]          ; 020F2C7C 2a20cde5
	bl       Sub_020F8B30             ; 020F2C80 aa1700eb
	sub      r3, r4, #0x29            ; 020F2C84 293044e2
	mov      r7, #8                   ; 020F2C88 0870a0e3
	add      r2, sl, #0x1c            ; 020F2C8C 1c208ae2
	mov      r0, r5                   ; 020F2C90 0500a0e1
	mov      r1, r7                   ; 020F2C94 0710a0e1
	str      r3, [sl, #0x78]          ; 020F2C98 78308ae5
	str      r3, [sl, #0x7c]          ; 020F2C9C 7c308ae5
	str      r2, [sl, #0x44]          ; 020F2CA0 44208ae5
	bl       Memcpy_020A5950          ; 020F2CA4 29cbfeeb
	mov      r4, r0                   ; 020F2CA8 0040a0e1
	sub      r0, r7, #9               ; 020F2CAC 090047e2
	cmp      r4, r0                   ; 020F2CB0 000054e1
	bne      .loc_020F2CD4            ; 020F2CB4 0600001a
	bl       MsgAllocSlot             ; 020F2CB8 42cbfeeb
	mov      r1, r5                   ; 020F2CBC 0510a0e1
	mov      r2, r7                   ; 020F2CC0 0720a0e1
	mov      r3, sb                   ; 020F2CC4 0930a0e1
	mov      r4, r0                   ; 020F2CC8 0040a0e1
	bl       MsgLoadPack              ; 020F2CCC 61cafeeb
	mov      sb, r5                   ; 020F2CD0 0590a0e1
.loc_020F2CD4:
	mov      r5, #0x22                ; 020F2CD4 2250a0e3
	mov      r0, r4                   ; 020F2CD8 0400a0e1
	mov      r1, r5                   ; 020F2CDC 0510a0e1
	bl       MsgGetString             ; 020F2CE0 e1cafeeb
	mov      r1, #0                   ; 020F2CE4 0010a0e3
	ldr      r7, [sl, #0x3c]          ; 020F2CE8 3c709ae5
	sub      r2, r5, #0x23            ; 020F2CEC 232045e2
	str      r2, [sp]                 ; 020F2CF0 00208de5
	str      r0, [sp, #4]             ; 020F2CF4 04008de5
	mov      r0, r7                   ; 020F2CF8 0700a0e1
	mov      r2, r1                   ; 020F2CFC 0120a0e1
	mov      r3, r1                   ; 020F2D00 0130a0e1
	bl       CanvasDrawText           ; 020F2D04 5c59feeb
	mov      r0, r7                   ; 020F2D08 0700a0e1
	bl       CanvasUpload             ; 020F2D0C 6459feeb
	cmp      sb, #0                   ; 020F2D10 000059e3
	beq      .loc_020F2D20            ; 020F2D14 0100000a
	mov      r0, r4                   ; 020F2D18 0400a0e1
	bl       MsgFreeSlot              ; 020F2D1C bdcafeeb
.loc_020F2D20:
	bl       MsgAllocSlot             ; 020F2D20 28cbfeeb
	mov      r1, #0x36                ; 020F2D24 3610a0e3
	str      r0, [sl, #0x38]          ; 020F2D28 38008ae5
	bl       MsgSetupPack4            ; 020F2D2C 084e00eb
	str      r6, [sl, #0x80]          ; 020F2D30 80608ae5
	mov      r0, #1                   ; 020F2D34 0100a0e3
	add      sp, sp, #0x5c            ; 020F2D38 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F2D3C f08fbde8
	.word    0x02144DC8          ; 020F2D40
	.word    0x02144DC4          ; 020F2D44
	.word    0x02173614          ; 020F2D48


Sub_020F2D4C::
; General logic (not yet identified)
; arm at 0x020F2D4C, 0x9C bytes
; calls: Sub_020F2DE8, TaskDelete, Sub_020F2F58, Sub_020F2ED4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020F2D4C 10402de9
	mov      r4, r0                   ; 020F2D50 0040a0e1
	ldr      r1, [r4, #0x2c]          ; 020F2D54 2c1094e5
	tst      r1, #0x80000000          ; 020F2D58 020111e3
	beq      .loc_020F2D74            ; 020F2D5C 0400000a
	bl       Sub_020F2DE8             ; 020F2D60 200000eb
	mov      r0, r4                   ; 020F2D64 0400a0e1
	bl       TaskDelete               ; 020F2D68 ea18feeb
	mov      r0, #1                   ; 020F2D6C 0100a0e3
	pop      {r4, pc}                 ; 020F2D70 1080bde8
.loc_020F2D74:
	ldr      r0, [r4, #0x80]          ; 020F2D74 800094e5
	cmp      r0, #0                   ; 020F2D78 000050e3
	subgt    r0, r0, #1               ; 020F2D7C 010040c2
	strgt    r0, [r4, #0x80]          ; 020F2D80 800084c5
	movgt    r0, #1                   ; 020F2D84 0100a0c3
	popgt    {r4, pc}                 ; 020F2D88 1080bdc8
	tst      r1, #2                   ; 020F2D8C 020011e3
	beq      .loc_020F2DB8            ; 020F2D90 0800000a
	ldr      r1, [r4, #0x30]          ; 020F2D94 301094e5
	ldr      r2, [r4, #0x34]          ; 020F2D98 342094e5
	add      r0, r4, #0x38            ; 020F2D9C 380084e2
	bl       Sub_020F2F58             ; 020F2DA0 6c0000eb
	ldr      r1, [r4, #0x2c]          ; 020F2DA4 2c1094e5
	mov      r0, #0xf                 ; 020F2DA8 0f00a0e3
	bic      r1, r1, #2               ; 020F2DAC 0210c1e3
	str      r1, [r4, #0x2c]          ; 020F2DB0 2c1084e5
	str      r0, [r4, #0x80]          ; 020F2DB4 800084e5
.loc_020F2DB8:
	ldr      r0, [r4, #0x2c]          ; 020F2DB8 2c0094e5
	tst      r0, #4                   ; 020F2DBC 040010e3
	beq      .loc_020F2DE0            ; 020F2DC0 0600000a
	add      r0, r4, #0x38            ; 020F2DC4 380084e2
	bl       Sub_020F2ED4             ; 020F2DC8 410000eb
	ldr      r1, [r4, #0x2c]          ; 020F2DCC 2c1094e5
	mov      r0, #0xf                 ; 020F2DD0 0f00a0e3
	bic      r1, r1, #4               ; 020F2DD4 0410c1e3
	str      r1, [r4, #0x2c]          ; 020F2DD8 2c1084e5
	str      r0, [r4, #0x80]          ; 020F2DDC 800084e5
.loc_020F2DE0:
	mov      r0, #1                   ; 020F2DE0 0100a0e3
	pop      {r4, pc}                 ; 020F2DE4 1080bde8


Sub_020F2DE8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F2DE8, 0xEC bytes
; calls: Sub_020F2ED4, Sub_020F8F1C, GfxResourceFree, AllocCountDec, HeapFree, Sub_0207B7B0, GfxDrawClipped, MsgFreeSlot_021065F0 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020F2DE8 78402de9
	sub      sp, sp, #0xc             ; 020F2DEC 0cd04de2
	mov      r4, r0                   ; 020F2DF0 0040a0e1
	add      r0, r4, #0x38            ; 020F2DF4 380084e2
	bl       Sub_020F2ED4             ; 020F2DF8 350000eb
	add      r0, r4, #0x48            ; 020F2DFC 480084e2
	bl       Sub_020F8F1C             ; 020F2E00 451800eb
	ldr      r0, [r4, #0x3c]          ; 020F2E04 3c0094e5
	bl       GfxResourceFree          ; 020F2E08 0259feeb
	ldr      r5, [r4, #0x3c]          ; 020F2E0C 3c5094e5
	cmp      r5, #0                   ; 020F2E10 000055e3
	beq      .loc_020F2E1C            ; 020F2E14 0000000a
	bl       AllocCountDec            ; 020F2E18 c41cfeeb
.loc_020F2E1C:
	ldr      r0, [pc, #0xac]          ; 020F2E1C ac009fe5
	mov      r1, r5                   ; 020F2E20 0510a0e1
	ldr      r0, [r0]                 ; 020F2E24 000090e5
	bl       HeapFree                 ; 020F2E28 33d6fceb
	mov      r6, #0                   ; 020F2E2C 0060a0e3
	mov      r5, #0x50                ; 020F2E30 5050a0e3
.loc_020F2E34:
	ldr      r0, [r4, #0x40]          ; 020F2E34 400094e5
	mla      r0, r6, r5, r0           ; 020F2E38 960520e0
	bl       GfxResourceFree          ; 020F2E3C f558feeb
	add      r6, r6, #1               ; 020F2E40 016086e2
	cmp      r6, #5                   ; 020F2E44 050056e3
	blt      .loc_020F2E34            ; 020F2E48 f9ffffba
	ldr      r5, [r4, #0x40]          ; 020F2E4C 405094e5
	cmp      r5, #0                   ; 020F2E50 000055e3
	beq      .loc_020F2E5C            ; 020F2E54 0000000a
	bl       AllocCountDec            ; 020F2E58 b41cfeeb
.loc_020F2E5C:
	ldr      r0, [pc, #0x6c]          ; 020F2E5C 6c009fe5
	mov      r1, r5                   ; 020F2E60 0510a0e1
	ldr      r0, [r0]                 ; 020F2E64 000090e5
	bl       HeapFree                 ; 020F2E68 23d6fceb
	mov      r5, #0                   ; 020F2E6C 0050a0e3
	mov      r6, #0x20                ; 020F2E70 2060a0e3
	str      r6, [sp]                 ; 020F2E74 00608de5
	ldr      r0, [r4, #0x1c]          ; 020F2E78 1c0094e5
	ldr      r1, [r4, #0x20]          ; 020F2E7C 201094e5
	mov      r2, r5                   ; 020F2E80 0520a0e1
	mov      r3, r5                   ; 020F2E84 0530a0e1
	bl       Sub_0207B7B0             ; 020F2E88 4822feeb
	str      r6, [sp]                 ; 020F2E8C 00608de5
	mov      r0, #0x18                ; 020F2E90 1800a0e3
	stmib    sp, {r0, r5}             ; 020F2E94 21008de9
	ldr      r0, [r4, #0x1c]          ; 020F2E98 1c0094e5
	ldr      r1, [r4, #0x20]          ; 020F2E9C 201094e5
	mov      r2, r5                   ; 020F2EA0 0520a0e1
	mov      r3, r5                   ; 020F2EA4 0530a0e1
	bl       GfxDrawClipped           ; 020F2EA8 9129feeb
	ldr      r0, [r4, #0x38]          ; 020F2EAC 380094e5
	bl       MsgFreeSlot_021065F0     ; 020F2EB0 ce4d00eb
	mov      r0, r5                   ; 020F2EB4 0500a0e1
	bl       ResourceRefRelease       ; 020F2EB8 b957feeb
	mov      r0, #6                   ; 020F2EBC 0600a0e3
	bl       ResourceRefRelease       ; 020F2EC0 b757feeb
	mov      r0, #1                   ; 020F2EC4 0100a0e3
	add      sp, sp, #0xc             ; 020F2EC8 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020F2ECC 7880bde8
	.word    0x02173614          ; 020F2ED0


Sub_020F2ED4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F2ED4, 0x84 bytes
; calls: Sub_020F8FB8, ObjDestroy, CanvasClear, CanvasUpload
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F2ED4 f8402de9
	mov      r6, #0                   ; 020F2ED8 0060a0e3
	mov      r4, r0                   ; 020F2EDC 0040a0e1
	sub      r5, r6, #1               ; 020F2EE0 015046e2
	mov      r1, r6                   ; 020F2EE4 0610a0e1
	mov      r2, r5                   ; 020F2EE8 0520a0e1
	add      r0, r4, #0x10            ; 020F2EEC 100084e2
	bl       Sub_020F8FB8             ; 020F2EF0 301800eb
	ldr      r0, [r4, #0x40]          ; 020F2EF4 400094e5
	mov      r1, r5                   ; 020F2EF8 0510a0e1
	cmp      r0, r1                   ; 020F2EFC 010050e1
	beq      .loc_020F2F0C            ; 020F2F00 0100000a
	bl       ObjDestroy               ; 020F2F04 a647feeb
	str      r5, [r4, #0x40]          ; 020F2F08 405084e5
.loc_020F2F0C:
	ldr      r0, [r4, #0x44]          ; 020F2F0C 440094e5
	mvn      r5, #0                   ; 020F2F10 0050e0e3
	cmp      r0, r5                   ; 020F2F14 050050e1
	beq      .loc_020F2F24            ; 020F2F18 0100000a
	bl       ObjDestroy               ; 020F2F1C a047feeb
	str      r5, [r4, #0x44]          ; 020F2F20 445084e5
.loc_020F2F24:
	mov      r6, #0                   ; 020F2F24 0060a0e3
	mov      r5, #0x50                ; 020F2F28 5050a0e3
.loc_020F2F2C:
	mul      r7, r6, r5               ; 020F2F2C 960507e0
	ldr      r0, [r4, #8]             ; 020F2F30 080094e5
	add      r0, r0, r7               ; 020F2F34 070080e0
	bl       CanvasClear              ; 020F2F38 e458feeb
	ldr      r0, [r4, #8]             ; 020F2F3C 080094e5
	add      r0, r0, r7               ; 020F2F40 070080e0
	bl       CanvasUpload             ; 020F2F44 d658feeb
	add      r6, r6, #1               ; 020F2F48 016086e2
	cmp      r6, #5                   ; 020F2F4C 050056e3
	blt      .loc_020F2F2C            ; 020F2F50 f5ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 020F2F54 f880bde8


Sub_020F2F58::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F2F58, 0x2A4 bytes
; calls: Sub_020F8FB8, ObjDestroy, SpeciesGetInfo, ObjCreate, MsgGetStringBank7, CanvasDrawText, CanvasUpload, Format_0210659C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F2F58 f04f2de9
	sub      sp, sp, #0x2c            ; 020F2F5C 2cd04de2
	mov      sl, r0                   ; 020F2F60 00a0a0e1
	mov      r4, r1                   ; 020F2F64 0140a0e1
	mov      sb, r2                   ; 020F2F68 0290a0e1
	mov      r1, #0                   ; 020F2F6C 0010a0e3
	mov      r2, r4                   ; 020F2F70 0420a0e1
	add      r0, sl, #0x10            ; 020F2F74 10008ae2
	bl       Sub_020F8FB8             ; 020F2F78 0e1800eb
	mov      r1, #0                   ; 020F2F7C 0010a0e3
	ldr      r0, [sl, #0x40]          ; 020F2F80 40009ae5
	sub      r1, r1, #1               ; 020F2F84 011041e2
	cmp      r0, r1                   ; 020F2F88 010050e1
	beq      .loc_020F2FA0            ; 020F2F8C 0300000a
	bl       ObjDestroy               ; 020F2F90 8347feeb
	mov      r0, #0                   ; 020F2F94 0000a0e3
	sub      r0, r0, #1               ; 020F2F98 010040e2
	str      r0, [sl, #0x40]          ; 020F2F9C 40008ae5
.loc_020F2FA0:
	mov      r0, r4                   ; 020F2FA0 0400a0e1
	bl       SpeciesGetInfo           ; 020F2FA4 0be6feeb
	movs     r4, r0                   ; 020F2FA8 0040b0e1
	ldrne    r0, [r4]                 ; 020F2FAC 00009415
	cmpne    r0, #0                   ; 020F2FB0 00005013
	beq      .loc_020F302C            ; 020F2FB4 1c00000a
	ldr      r0, [r4, #4]             ; 020F2FB8 040094e5
	ldrsh    r0, [r0]                 ; 020F2FBC f000d0e1
	cmp      r0, #0                   ; 020F2FC0 000050e3
	blt      .loc_020F302C            ; 020F2FC4 180000ba
	mov      r3, #0x65                ; 020F2FC8 6530a0e3
	mov      r1, #0x34                ; 020F2FCC 3410a0e3
	mov      r0, #5                   ; 020F2FD0 0500a0e3
	mov      r2, #0xe0                ; 020F2FD4 e020a0e3
	str      r3, [sp, #8]             ; 020F2FD8 08308de5
	str      r1, [sp, #0x10]          ; 020F2FDC 10108de5
	str      r0, [sp, #0x18]          ; 020F2FE0 18008de5
	str      r2, [sp, #0xc]           ; 020F2FE4 0c208de5
	ldr      r2, [sl, #0xc]           ; 020F2FE8 0c209ae5
	mov      r1, #0                   ; 020F2FEC 0010a0e3
	ldrb     r0, [r2, #0xc]           ; 020F2FF0 0c00d2e5
	mov      r3, #0                   ; 020F2FF4 0030a0e3
	strb     r0, [sp, #0x20]          ; 020F2FF8 2000cde5
	ldrb     r0, [r2, #0xb]           ; 020F2FFC 0b00d2e5
	strb     r0, [sp, #0x21]          ; 020F3000 2100cde5
	ldr      r0, [r2]                 ; 020F3004 000092e5
	cmp      r0, #0                   ; 020F3008 000050e3
	add      r0, sp, #8               ; 020F300C 08008de2
	str      r0, [sp]                 ; 020F3010 00008de5
	ldr      r0, [r4, #4]             ; 020F3014 040094e5
	ldrb     r2, [r2, #0xa]           ; 020F3018 0a20d2e5
	ldrsh    r0, [r0]                 ; 020F301C f000d0e1
	movne    r1, #1                   ; 020F3020 0110a013
	bl       ObjCreate                ; 020F3024 6046feeb
	str      r0, [sl, #0x40]          ; 020F3028 40008ae5
.loc_020F302C:
	ldr      r0, [sl, #0x44]          ; 020F302C 44009ae5
	mvn      r5, #0                   ; 020F3030 0050e0e3
	cmp      r0, r5                   ; 020F3034 050050e1
	beq      .loc_020F3044            ; 020F3038 0100000a
	bl       ObjDestroy               ; 020F303C 5847feeb
	str      r5, [sl, #0x44]          ; 020F3040 44508ae5
.loc_020F3044:
	mov      r2, #0x65                ; 020F3044 6520a0e3
	mov      r1, #0xa8                ; 020F3048 a810a0e3
	mov      r0, #0x20                ; 020F304C 2000a0e3
	str      r1, [sp, #0xc]           ; 020F3050 0c108de5
	str      r0, [sp, #0x10]          ; 020F3054 10008de5
	str      r2, [sp, #8]             ; 020F3058 08208de5
	ldr      r3, [sl, #0xc]           ; 020F305C 0c309ae5
	ldrb     r1, [sb]                 ; 020F3060 0010d9e5
	ldrb     r2, [r3, #0xc]           ; 020F3064 0c20d3e5
	ldrb     r0, [sb, #1]             ; 020F3068 0100d9e5
	mov      r8, #0                   ; 020F306C 0080a0e3
	strb     r2, [sp, #0x20]          ; 020F3070 2020cde5
	ldrb     r2, [r3, #0xb]           ; 020F3074 0b20d3e5
	cmp      r1, r0                   ; 020F3078 000051e1
	moveq    r0, #1                   ; 020F307C 0100a003
	movne    r0, #0                   ; 020F3080 0000a013
	str      r0, [sp, #0x18]          ; 020F3084 18008de5
	strb     r2, [sp, #0x21]          ; 020F3088 2120cde5
	ldr      r2, [sl, #0xc]           ; 020F308C 0c209ae5
	mov      r1, #0                   ; 020F3090 0010a0e3
	ldr      r0, [r2]                 ; 020F3094 000092e5
	mov      r3, r8                   ; 020F3098 0830a0e1
	cmp      r0, #0                   ; 020F309C 000050e3
	add      r0, sp, #8               ; 020F30A0 08008de2
	str      r0, [sp]                 ; 020F30A4 00008de5
	ldrb     r2, [r2, #9]             ; 020F30A8 0920d2e5
	movne    r1, #1                   ; 020F30AC 0110a013
	mov      r0, #0x33                ; 020F30B0 3300a0e3
	add      r2, r2, #4               ; 020F30B4 042082e2
	and      r2, r2, #0xff            ; 020F30B8 ff2002e2
	bl       ObjCreate                ; 020F30BC 3a46feeb
	str      r0, [sl, #0x44]          ; 020F30C0 44008ae5
	ldr      r0, [r4]                 ; 020F30C4 000094e5
	ldr      r0, [r0, #0x30]          ; 020F30C8 300090e5
	cmp      r0, #0                   ; 020F30CC 000050e3
	beq      .loc_020F30E0            ; 020F30D0 0200000a
	ldrsh    r1, [r0]                 ; 020F30D4 f010d0e1
	cmp      r1, #0                   ; 020F30D8 000051e3
	bge      .loc_020F3120            ; 020F30DC 0f0000aa
.loc_020F30E0:
	mov      r0, #0                   ; 020F30E0 0000a0e3
	bl       MsgGetStringBank7        ; 020F30E4 e24c00eb
	mov      r1, #0                   ; 020F30E8 0010a0e3
	ldr      r4, [sl, #8]             ; 020F30EC 08409ae5
	sub      r1, r1, #1               ; 020F30F0 011041e2
	str      r1, [sp]                 ; 020F30F4 00108de5
	mov      r1, #0                   ; 020F30F8 0010a0e3
	str      r0, [sp, #4]             ; 020F30FC 04008de5
	mov      r0, r4                   ; 020F3100 0400a0e1
	mov      r2, r1                   ; 020F3104 0120a0e1
	mov      r3, r1                   ; 020F3108 0130a0e1
	bl       CanvasDrawText           ; 020F310C 5a58feeb
	mov      r0, r4                   ; 020F3110 0400a0e1
	bl       CanvasUpload             ; 020F3114 6258feeb
	add      sp, sp, #0x2c            ; 020F3118 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F311C f08fbde8
.loc_020F3120:
	ldr      r0, [sl]                 ; 020F3120 00009ae5
	bl       Format_0210659C          ; 020F3124 1c4d00eb
	mov      r5, r0                   ; 020F3128 0050a0e1
	bl       Sub_020E9E28             ; 020F312C 3ddbffeb
	mov      r4, #0x1e                ; 020F3130 1e40a0e3
	mov      r6, r0                   ; 020F3134 0060a0e1
	mov      r1, r4                   ; 020F3138 0410a0e1
	bl       Sub_020A5494             ; 020F313C d4c8feeb
	mov      r1, r5                   ; 020F3140 0510a0e1
	mov      r2, r4                   ; 020F3144 0420a0e1
	mov      r3, r6                   ; 020F3148 0630a0e1
	mov      fp, r0                   ; 020F314C 00b0a0e1
	bl       Sub_020E9E70             ; 020F3150 46dbffeb
	mvn      r4, #0                   ; 020F3154 0040e0e3
.loc_020F3158:
	mov      r0, #0x50                ; 020F3158 5000a0e3
	mul      r5, r8, r0               ; 020F315C 980005e0
	ldr      r0, [sl, #8]             ; 020F3160 08009ae5
	add      r0, r0, r5               ; 020F3164 050080e0
	bl       CanvasClear              ; 020F3168 5858feeb
	cmp      r8, r6                   ; 020F316C 060058e1
	bge      .loc_020F31D4            ; 020F3170 170000aa
	ldrb     r1, [sb, #1]             ; 020F3174 0110d9e5
	mov      r0, #1                   ; 020F3178 0100a0e3
	tst      r1, r0, lsl r8           ; 020F317C 100811e1
	movne    r1, r0                   ; 020F3180 0010a011
	mov      r0, #0x50                ; 020F3184 5000a0e3
	mul      r7, r8, r0               ; 020F3188 980007e0
	ldr      r0, [sl, #8]             ; 020F318C 08009ae5
	moveq    r1, #3                   ; 020F3190 0310a003
	and      r1, r1, #0xff            ; 020F3194 ff1001e2
	add      r0, r0, r7               ; 020F3198 070080e0
	bl       Sub_02089268             ; 020F319C 3158feeb
	mov      r0, fp                   ; 020F31A0 0b00a0e1
	mov      r1, r8                   ; 020F31A4 0810a0e1
	bl       Thunk_020A55F8           ; 020F31A8 12c9feeb
	mov      r1, #0                   ; 020F31AC 0010a0e3
	ldr      r5, [sl, #8]             ; 020F31B0 08509ae5
	mov      r2, r1                   ; 020F31B4 0120a0e1
	str      r4, [sp]                 ; 020F31B8 00408de5
	str      r0, [sp, #4]             ; 020F31BC 04008de5
	add      r0, r5, r7               ; 020F31C0 070085e0
	mov      r3, r1                   ; 020F31C4 0130a0e1
	bl       CanvasDrawText           ; 020F31C8 2b58feeb
	add      r0, r5, r7               ; 020F31CC 070085e0
	b        .loc_020F31DC            ; 020F31D0 010000ea
.loc_020F31D4:
	ldr      r0, [sl, #8]             ; 020F31D4 08009ae5
	add      r0, r0, r5               ; 020F31D8 050080e0
.loc_020F31DC:
	bl       CanvasUpload             ; 020F31DC 3058feeb
	add      r8, r8, #1               ; 020F31E0 018088e2
	cmp      r8, #5                   ; 020F31E4 050058e3
	blt      .loc_020F3158            ; 020F31E8 daffffba
	mov      r0, fp                   ; 020F31EC 0b00a0e1
	bl       Sub_020A5530             ; 020F31F0 cec8feeb
	add      sp, sp, #0x2c            ; 020F31F4 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F31F8 f08fbde8


Sub_020F31FC::
; General logic (not yet identified)
; arm at 0x020F31FC, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F31FC 08402de9
	ldr      r0, [pc, #0x14]          ; 020F3200 14009fe5
	ldr      r0, [r0]                 ; 020F3204 000090e5
	cmp      r0, #0                   ; 020F3208 000050e3
	moveq    r0, #0                   ; 020F320C 0000a003
	popeq    {r3, pc}                 ; 020F3210 0880bd08
	bl       TaskFindById             ; 020F3214 d017feeb
	pop      {r3, pc}                 ; 020F3218 0880bde8
	.word    0x0223B578          ; 020F321C


Sub_020F3220::
; General logic (not yet identified)
; arm at 0x020F3220, 0xD4 bytes
; calls: ModeChange, CacheMpu_02079040, Sub_020F581C, Memcpy_020A5950, MsgAllocSlot, MsgLoadPack
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F3220 f8402de9
	ldr      r7, [pc, #0xbc]          ; 020F3224 bc709fe5
	mov      r5, r0                   ; 020F3228 0050a0e1
	ldr      r0, [r7]                 ; 020F322C 000097e5
	mov      r6, r1                   ; 020F3230 0160a0e1
	cmp      r0, #0                   ; 020F3234 000050e3
	movne    r0, #0                   ; 020F3238 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020F323C f880bd18
	mov      r0, #0xa                 ; 020F3240 0a00a0e3
	bl       ModeChange               ; 020F3244 3042feeb
	; func pointer
	ldr      r0, [pc, #0x9c]          ; 020F3248 9c009fe5
	; func pointer
	ldr      r1, [pc, #0x9c]          ; 020F324C 9c109fe5
	mov      r2, #0x200               ; 020F3250 022ca0e3
	bl       CacheMpu_02079040        ; 020F3254 7917feeb
	mov      r4, r0                   ; 020F3258 0040a0e1
	ldr      r0, [r4, #0x14]          ; 020F325C 140094e5
	mov      r1, #0                   ; 020F3260 0010a0e3
	str      r0, [r7]                 ; 020F3264 000087e5
	str      r1, [r4, #0x20]          ; 020F3268 201084e5
	str      r1, [r4, #0x24]          ; 020F326C 241084e5
	add      r0, r4, #0x30            ; 020F3270 300084e2
	str      r1, [r4, #0x2c]          ; 020F3274 2c1084e5
	bl       Sub_020F581C             ; 020F3278 670900eb
	cmp      r6, #0                   ; 020F327C 000056e3
	cmpeq    r5, #0                   ; 020F3280 00005503
	ldrne    r0, [r4, #0x20]          ; 020F3284 20009415
	orrne    r0, r0, #8               ; 020F3288 08008013
	strne    r0, [r4, #0x20]          ; 020F328C 20008415
	strne    r5, [r4, #0x30]          ; 020F3290 30508415
	strne    r6, [r4, #0x34]          ; 020F3294 34608415
	mov      r6, #1                   ; 020F3298 0160a0e3
	mov      r5, #8                   ; 020F329C 0850a0e3
	mov      r0, r6                   ; 020F32A0 0600a0e1
	mov      r1, r5                   ; 020F32A4 0510a0e1
	bl       Memcpy_020A5950          ; 020F32A8 a8c9feeb
	sub      r1, r5, #9               ; 020F32AC 091045e2
	str      r0, [r4, #0x1c]          ; 020F32B0 1c0084e5
	cmp      r0, r1                   ; 020F32B4 010050e1
	bne      .loc_020F32E0            ; 020F32B8 0800001a
	bl       MsgAllocSlot             ; 020F32BC c1c9feeb
	mov      r1, r6                   ; 020F32C0 0610a0e1
	mov      r2, r5                   ; 020F32C4 0520a0e1
	str      r0, [r4, #0x1c]          ; 020F32C8 1c0084e5
	mov      r3, #0                   ; 020F32CC 0030a0e3
	bl       MsgLoadPack              ; 020F32D0 e0c8feeb
	ldr      r0, [r4, #0x20]          ; 020F32D4 200094e5
	orr      r0, r0, #4               ; 020F32D8 040080e3
	str      r0, [r4, #0x20]          ; 020F32DC 200084e5
.loc_020F32E0:
	mov      r0, #1                   ; 020F32E0 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020F32E4 f880bde8
	.word    0x0223B578          ; 020F32E8
	; func pointer -> Sub_020F334C
	.word    0x020F334C          ; 020F32EC
	; func pointer -> Display_020F3AA8
	.word    0x020F3AA8          ; 020F32F0


Sub_020F32F4::
; General logic (not yet identified)
; arm at 0x020F32F4, 0x18 bytes
; calls: Sub_020F31FC
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F32F4 08402de9
	bl       Sub_020F31FC             ; 020F32F8 bfffffeb
	cmp      r0, #0                   ; 020F32FC 000050e3
	ldrne    r0, [r0, #0x24]          ; 020F3300 24009015
	mvneq    r0, #0                   ; 020F3304 0000e003
	pop      {r3, pc}                 ; 020F3308 0880bde8


Sub_020F330C::
; General logic (not yet identified)
; arm at 0x020F330C, 0x24 bytes
; calls: Sub_020F31FC
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F330C 08402de9
	bl       Sub_020F31FC             ; 020F3310 b9ffffeb
	cmp      r0, #0                   ; 020F3314 000050e3
	moveq    r0, #0                   ; 020F3318 0000a003
	ldrne    r1, [r0, #0x20]          ; 020F331C 20109015
	orrne    r1, r1, #1               ; 020F3320 01108113
	strne    r1, [r0, #0x20]          ; 020F3324 20108015
	movne    r0, #1                   ; 020F3328 0100a013
	pop      {r3, pc}                 ; 020F332C 0880bde8


Sub_020F3330::
; Leaf function (calls nothing)
; arm at 0x020F3330, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F3330 10009fe5
	ldr      r0, [r0]                 ; 020F3334 000090e5
	cmp      r0, #0                   ; 020F3338 000050e3
	moveq    r0, #1                   ; 020F333C 0100a003
	movne    r0, #0                   ; 020F3340 0000a013
	bx       lr                       ; 020F3344 1eff2fe1
	.word    0x0223B578          ; 020F3348


Sub_020F334C::
; Contains a loop
; arm at 0x020F334C, 0x75C bytes
; calls: TaskGetCurrent, CacheMpu_020F583C, Sub_020F0C98, ScreenEffectStart, Sub_020F58A4, ScreenEffectIsIdle, Sub_020F58BC, Sub_020F0D50 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020F334C f8472de9
	sub      sp, sp, #0xd4            ; 020F3350 d4d04de2
	ldr      r4, [pc, #0x730]         ; 020F3354 30479fe5
	mov      sb, #1                   ; 020F3358 0190a0e3
	mov      sl, #0                   ; 020F335C 00a0a0e3
	mov      r8, #3                   ; 020F3360 0380a0e3
	bl       TaskGetCurrent           ; 020F3364 7517feeb
	; ptr 0x02144DD0
	ldr      r1, [pc, #0x720]         ; 020F3368 20179fe5
	mov      r6, r0                   ; 020F336C 0060a0e1
	ldr      r2, [r1, #4]             ; 020F3370 042091e5
	ldr      r1, [r1]                 ; 020F3374 001091e5
	str      r2, [sp, #0x64]          ; 020F3378 64208de5
	str      r1, [sp, #0x60]          ; 020F337C 60108de5
	ldr      r1, [r6, #0x2c]          ; 020F3380 2c1096e5
	ldr      r7, [pc, #0x708]         ; 020F3384 08779fe5
	add      r5, sp, #0x60            ; 020F3388 60508de2
	cmp      r1, r7                   ; 020F338C 070051e1
	bgt      .loc_020F3438            ; 020F3390 280000ca
	bge      .loc_020F3730            ; 020F3394 e50000aa
	ldr      r8, [pc, #0x6f8]         ; 020F3398 f8869fe5
	cmp      r1, r8                   ; 020F339C 080051e1
	bgt      .loc_020F33EC            ; 020F33A0 110000ca
	bge      .loc_020F35C4            ; 020F33A4 860000aa
	cmp      r1, #0x3e8               ; 020F33A8 fa0f51e3
	bgt      .loc_020F33C4            ; 020F33AC 040000ca
	bge      .loc_020F3528            ; 020F33B0 5c0000aa
	cmp      r1, #0                   ; 020F33B4 000051e3
	beq      .loc_020F3508            ; 020F33B8 5200000a
	add      sp, sp, #0xd4            ; 020F33BC d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F33C0 f887bde8
.loc_020F33C4:
	sub      r0, r8, #0xc8            ; 020F33C4 c80048e2
	cmp      r1, r0                   ; 020F33C8 000051e1
	bgt      .loc_020F33DC            ; 020F33CC 020000ca
	beq      .loc_020F3564            ; 020F33D0 6300000a
	add      sp, sp, #0xd4            ; 020F33D4 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F33D8 f887bde8
.loc_020F33DC:
	cmp      r1, #0x4b0               ; 020F33DC 4b0e51e3
	beq      .loc_020F359C            ; 020F33E0 6d00000a
	add      sp, sp, #0xd4            ; 020F33E4 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F33E8 f887bde8
.loc_020F33EC:
	add      r0, r8, #0x320           ; 020F33EC 320e88e2
	cmp      r1, r0                   ; 020F33F0 000051e1
	bgt      .loc_020F340C            ; 020F33F4 040000ca
	bge      .loc_020F3654            ; 020F33F8 950000aa
	cmp      r1, #0x7d0               ; 020F33FC 7d0e51e3
	beq      .loc_020F3608            ; 020F3400 8000000a
	add      sp, sp, #0xd4            ; 020F3404 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3408 f887bde8
.loc_020F340C:
	add      r0, r8, #0x384           ; 020F340C e10f88e2
	cmp      r1, r0                   ; 020F3410 000051e1
	bgt      .loc_020F3424            ; 020F3414 020000ca
	beq      .loc_020F368C            ; 020F3418 9b00000a
	add      sp, sp, #0xd4            ; 020F341C d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3420 f887bde8
.loc_020F3424:
	add      r0, r8, #0x3e8           ; 020F3424 fa0f88e2
	cmp      r1, r0                   ; 020F3428 000051e1
	beq      .loc_020F36C0            ; 020F342C a300000a
	add      sp, sp, #0xd4            ; 020F3430 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3434 f887bde8
.loc_020F3438:
	ldr      r7, [pc, #0x65c]         ; 020F3438 5c769fe5
	cmp      r1, r7                   ; 020F343C 070051e1
	bgt      .loc_020F3494            ; 020F3440 130000ca
	bge      .loc_020F3958            ; 020F3444 430100aa
	cmp      r1, #0xfa0               ; 020F3448 fa0e51e3
	bgt      .loc_020F3468            ; 020F344C 050000ca
	bge      .loc_020F38A4            ; 020F3450 130100aa
	sub      r0, r7, #0x4b0           ; 020F3454 4b0e47e2
	cmp      r1, r0                   ; 020F3458 000051e1
	beq      .loc_020F387C            ; 020F345C 0601000a
	add      sp, sp, #0xd4            ; 020F3460 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3464 f887bde8
.loc_020F3468:
	sub      r0, r7, #0xc8            ; 020F3468 c80047e2
	cmp      r1, r0                   ; 020F346C 000051e1
	bgt      .loc_020F3480            ; 020F3470 020000ca
	beq      .loc_020F38F8            ; 020F3474 1f01000a
	add      sp, sp, #0xd4            ; 020F3478 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F347C f887bde8
.loc_020F3480:
	sub      r0, r7, #0x64            ; 020F3480 640047e2
	cmp      r1, r0                   ; 020F3484 000051e1
	beq      .loc_020F392C            ; 020F3488 2701000a
	add      sp, sp, #0xd4            ; 020F348C d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3490 f887bde8
.loc_020F3494:
	add      r2, r7, #0x384           ; 020F3494 e12f87e2
	cmp      r1, r2                   ; 020F3498 020051e1
	bgt      .loc_020F34D8            ; 020F349C 0d0000ca
	mov      r0, r2                   ; 020F34A0 0200a0e1
	cmp      r1, r0                   ; 020F34A4 000051e1
	bge      .loc_020F3A04            ; 020F34A8 550100aa
	add      r0, r7, #0x2bc           ; 020F34AC af0f87e2
	cmp      r1, r0                   ; 020F34B0 000051e1
	bgt      .loc_020F34C4            ; 020F34B4 020000ca
	beq      .loc_020F3994            ; 020F34B8 3501000a
	add      sp, sp, #0xd4            ; 020F34BC d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F34C0 f887bde8
.loc_020F34C4:
	add      r0, r7, #0x320           ; 020F34C4 320e87e2
	cmp      r1, r0                   ; 020F34C8 000051e1
	beq      .loc_020F39D0            ; 020F34CC 3f01000a
	add      sp, sp, #0xd4            ; 020F34D0 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F34D4 f887bde8
.loc_020F34D8:
	add      r2, r7, #0x3e8           ; 020F34D8 fa2f87e2
	cmp      r1, r2                   ; 020F34DC 020051e1
	bgt      .loc_020F34F8            ; 020F34E0 040000ca
	mov      r0, r2                   ; 020F34E4 0200a0e1
	cmp      r1, r0                   ; 020F34E8 000051e1
	beq      .loc_020F3A30            ; 020F34EC 4f01000a
	add      sp, sp, #0xd4            ; 020F34F0 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F34F4 f887bde8
.loc_020F34F8:
	cmp      r1, r4                   ; 020F34F8 040051e1
	beq      .loc_020F3A6C            ; 020F34FC 5a01000a
	add      sp, sp, #0xd4            ; 020F3500 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3504 f887bde8
.loc_020F3508:
	ldr      r0, [r6, #0x20]          ; 020F3508 200096e5
	add      sp, sp, #0xd4            ; 020F350C d4d08de2
	tst      r0, #8                   ; 020F3510 080010e3
	movne    r0, #0x7d0               ; 020F3514 7d0ea013
	strne    r0, [r6, #0x2c]          ; 020F3518 2c008615
	moveq    r0, #0x3e8               ; 020F351C fa0fa003
	streq    r0, [r6, #0x2c]          ; 020F3520 2c008605
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3524 f887bde8
.loc_020F3528:
	ldr      r0, [r6, #0x1c]          ; 020F3528 1c0096e5
	add      r1, r6, #0x30            ; 020F352C 301086e2
	bl       CacheMpu_020F583C        ; 020F3530 c10800eb
	mov      r0, r5                   ; 020F3534 0500a0e1
	mov      r1, r5                   ; 020F3538 0510a0e1
	bl       Sub_020F0C98             ; 020F353C d5f5ffeb
	mov      r1, sl                   ; 020F3540 0a10a0e1
	mov      r2, r1                   ; 020F3544 0120a0e1
	sub      r3, r1, #1               ; 020F3548 013041e2
	mov      r0, #3                   ; 020F354C 0300a0e3
	bl       ScreenEffectStart        ; 020F3550 a518feeb
	sub      r0, r8, #0xc8            ; 020F3554 c80048e2
	add      sp, sp, #0xd4            ; 020F3558 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F355C 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3560 f887bde8
.loc_020F3564:
	bl       Sub_020F58A4             ; 020F3564 ce0800eb
	cmp      r0, #0                   ; 020F3568 000050e3
	addeq    sp, sp, #0xd4            ; 020F356C d4d08d02
	str      r0, [r6, #0x28]          ; 020F3570 280086e5
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3574 f887bd08
	mov      r2, sl                   ; 020F3578 0a20a0e1
	sub      r3, r2, #1               ; 020F357C 013042e2
	mov      r0, #3                   ; 020F3580 0300a0e3
	mov      r1, sb                   ; 020F3584 0910a0e1
	bl       ScreenEffectStart        ; 020F3588 9718feeb
	mov      r0, #0x4b0               ; 020F358C 4b0ea0e3
	add      sp, sp, #0xd4            ; 020F3590 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F3594 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3598 f887bde8
.loc_020F359C:
	mov      r0, #3                   ; 020F359C 0300a0e3
	bl       ScreenEffectIsIdle       ; 020F35A0 de18feeb
	cmp      r0, #0                   ; 020F35A4 000050e3
	addeq    sp, sp, #0xd4            ; 020F35A8 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F35AC f887bd08
	bl       Sub_020F58BC             ; 020F35B0 c10800eb
	bl       Sub_020F0D50             ; 020F35B4 e5f5ffeb
	add      sp, sp, #0xd4            ; 020F35B8 d4d08de2
	str      r8, [r6, #0x2c]          ; 020F35BC 2c8086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F35C0 f887bde8
.loc_020F35C4:
	bl       Sub_020F58E0             ; 020F35C4 c50800eb
	cmp      r0, #0                   ; 020F35C8 000050e3
	addeq    sp, sp, #0xd4            ; 020F35CC d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F35D0 f887bd08
	ldr      r0, [r6, #0x28]          ; 020F35D4 280096e5
	cmp      r0, #1                   ; 020F35D8 010050e3
	addeq    sp, sp, #0xd4            ; 020F35DC d4d08d02
	streq    r4, [r6, #0x2c]          ; 020F35E0 2c408605
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F35E4 f887bd08
	cmp      r0, #2                   ; 020F35E8 020050e3
	mvneq    r0, #0                   ; 020F35EC 0000e003
	streq    r0, [r6, #0x40]          ; 020F35F0 40008605
	moveq    r0, #0x7d0               ; 020F35F4 7d0ea003
	streq    r0, [r6, #0x2c]          ; 020F35F8 2c008605
	add      sp, sp, #0xd4            ; 020F35FC d4d08de2
	strne    r4, [r6, #0x2c]          ; 020F3600 2c408615
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3604 f887bde8
.loc_020F3608:
	ldr      r0, [r6, #0x30]          ; 020F3608 300096e5
	ldr      r1, [r6, #0x34]          ; 020F360C 341096e5
	bl       DigimonFindByUid         ; 020F3610 25eafeeb
	mov      r1, r0                   ; 020F3614 0010a0e1
	ldr      r0, [r6, #0x1c]          ; 020F3618 1c0096e5
	ldr      r2, [r6, #0x40]          ; 020F361C 402096e5
	bl       Sub_020F3B34             ; 020F3620 430100eb
	mov      r0, r5                   ; 020F3624 0500a0e1
	mov      r1, r5                   ; 020F3628 0510a0e1
	bl       Sub_020F0C98             ; 020F362C 99f5ffeb
	mov      r1, sl                   ; 020F3630 0a10a0e1
	mov      r0, #3                   ; 020F3634 0300a0e3
	mov      r2, r1                   ; 020F3638 0120a0e1
	sub      r3, r1, #1               ; 020F363C 013041e2
	bl       ScreenEffectStart        ; 020F3640 6918feeb
	add      r0, r8, #0x320           ; 020F3644 320e88e2
	add      sp, sp, #0xd4            ; 020F3648 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F364C 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3650 f887bde8
.loc_020F3654:
	bl       Sub_020F3CF4             ; 020F3654 a60100eb
	cmp      r0, #0                   ; 020F3658 000050e3
	addeq    sp, sp, #0xd4            ; 020F365C d4d08d02
	str      r0, [r6, #0x28]          ; 020F3660 280086e5
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3664 f887bd08
	mov      r2, sl                   ; 020F3668 0a20a0e1
	sub      r3, r2, #1               ; 020F366C 013042e2
	mov      r0, #3                   ; 020F3670 0300a0e3
	mov      r1, sb                   ; 020F3674 0910a0e1
	bl       ScreenEffectStart        ; 020F3678 5b18feeb
	add      r0, r8, #0x384           ; 020F367C e10f88e2
	add      sp, sp, #0xd4            ; 020F3680 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F3684 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3688 f887bde8
.loc_020F368C:
	mov      r0, #3                   ; 020F368C 0300a0e3
	bl       ScreenEffectIsIdle       ; 020F3690 a218feeb
	cmp      r0, #0                   ; 020F3694 000050e3
	addeq    sp, sp, #0xd4            ; 020F3698 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F369C f887bd08
	bl       Sub_020F3D0C             ; 020F36A0 990100eb
	str      r0, [r6, #0x40]          ; 020F36A4 400086e5
	bl       Sub_020F3D24             ; 020F36A8 9d0100eb
	bl       Sub_020F0D50             ; 020F36AC a7f5ffeb
	add      r0, r8, #0x3e8           ; 020F36B0 fa0f88e2
	add      sp, sp, #0xd4            ; 020F36B4 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F36B8 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F36BC f887bde8
.loc_020F36C0:
	bl       Sub_020F3D48             ; 020F36C0 a00100eb
	cmp      r0, #0                   ; 020F36C4 000050e3
	addeq    sp, sp, #0xd4            ; 020F36C8 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F36CC f887bd08
	ldr      r0, [r6, #0x28]          ; 020F36D0 280096e5
	cmp      r0, #1                   ; 020F36D4 010050e3
	bne      .loc_020F36F8            ; 020F36D8 0600001a
	ldr      r0, [r6, #0x20]          ; 020F36DC 200096e5
	add      sp, sp, #0xd4            ; 020F36E0 d4d08de2
	tst      r0, #8                   ; 020F36E4 080010e3
	strne    r4, [r6, #0x2c]          ; 020F36E8 2c408615
	moveq    r0, #0x3e8               ; 020F36EC fa0fa003
	streq    r0, [r6, #0x2c]          ; 020F36F0 2c008605
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F36F4 f887bde8
.loc_020F36F8:
	cmp      r0, #2                   ; 020F36F8 020050e3
	bne      .loc_020F371C            ; 020F36FC 0600001a
	bl       MusicGetCurrent          ; 020F3700 8462feeb
	str      r0, [r6, #0x44]          ; 020F3704 440086e5
	bl       Sub_0208C0BC             ; 020F3708 6b62feeb
	mov      r0, #0xfa0               ; 020F370C fa0ea0e3
	add      sp, sp, #0xd4            ; 020F3710 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F3714 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3718 f887bde8
.loc_020F371C:
	cmp      r0, #3                   ; 020F371C 030050e3
	streq    r7, [r6, #0x2c]          ; 020F3720 2c708605
	add      sp, sp, #0xd4            ; 020F3724 d4d08de2
	strne    r4, [r6, #0x2c]          ; 020F3728 2c408615
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F372C f887bde8
.loc_020F3730:
	bl       Display_02083B54         ; 020F3730 0741feeb
	strh     sl, [r6, #0x4c]          ; 020F3734 bca4c6e1
	sub      r2, sl, #2               ; 020F3738 02204ae2
	str      r2, [r6, #0x48]          ; 020F373C 482086e5
	ldr      r0, [r6, #0x40]          ; 020F3740 400096e5
	mov      r1, #0xf                 ; 020F3744 0f10a0e3
	strh     r0, [r6, #0x4e]          ; 020F3748 be04c6e1
	strh     r1, [r6, #0x50]          ; 020F374C b015c6e1
	strh     sl, [r6, #0x52]          ; 020F3750 b2a5c6e1
	strh     sl, [r6, #0x58]          ; 020F3754 b8a5c6e1
	str      r2, [r6, #0x54]          ; 020F3758 542086e5
	ldr      r0, [r6, #0x40]          ; 020F375C 400096e5
	add      r4, r6, #0x48            ; 020F3760 484086e2
	strh     r0, [r6, #0x5a]          ; 020F3764 ba05c6e1
	strh     r1, [r6, #0x5c]          ; 020F3768 bc15c6e1
	add      r3, r6, #0x50            ; 020F376C 503086e2
	add      r2, r6, #0x4c            ; 020F3770 4c2086e2
	add      r1, r6, #0x4e            ; 020F3774 4e1086e2
	add      r0, r6, #0x52            ; 020F3778 520086e2
	sub      ip, sp, #0xc             ; 020F377C 0cc04de2
	mov      lr, #2                   ; 020F3780 02e0a0e3
	mov      r5, #4                   ; 020F3784 0450a0e3
	str      r5, [sp, #0x7c]          ; 020F3788 7c508de5
	add      r8, sp, #0x68            ; 020F378C 68808de2
	mov      r7, ip                   ; 020F3790 0c70a0e1
	strh     sl, [r6, #0x5e]          ; 020F3794 bea5c6e1
	str      sb, [sp, #0x68]          ; 020F3798 68908de5
	str      lr, [sp, #0x6c]          ; 020F379C 6ce08de5
	str      sl, [sp, #0x70]          ; 020F37A0 70a08de5
	str      sl, [sp, #0x74]          ; 020F37A4 74a08de5
	str      sl, [sp, #0x78]          ; 020F37A8 78a08de5
	str      r4, [sp, #0x84]          ; 020F37AC 84408de5
	str      r3, [sp, #0x88]          ; 020F37B0 88308de5
	str      r2, [sp, #0x8c]          ; 020F37B4 8c208de5
	str      r1, [sp, #0x90]          ; 020F37B8 90108de5
	str      r0, [sp, #0x94]          ; 020F37BC 94008de5
	mov      r5, #6                   ; 020F37C0 0650a0e3
.loc_020F37C4:
	ldm      r8!, {r0, r1, r2, r3}    ; 020F37C4 0f00b8e8
	stm      r7!, {r0, r1, r2, r3}    ; 020F37C8 0f00a7e8
	subs     r5, r5, #1               ; 020F37CC 015055e2
	mov      r4, #0                   ; 020F37D0 0040a0e3
	bne      .loc_020F37C4            ; 020F37D4 faffff1a
	ldm      r8, {r0, r1, r2}         ; 020F37D8 070098e8
	stm      r7, {r0, r1, r2}         ; 020F37DC 070087e8
	mov      r0, r4                   ; 020F37E0 0400a0e1
	ldm      ip, {r1, r2, r3}         ; 020F37E4 0e009ce8
	bl       Sub_020BAAD0             ; 020F37E8 b81cffeb
	add      sb, r6, #0x54            ; 020F37EC 549086e2
	add      r3, r6, #0x5c            ; 020F37F0 5c3086e2
	add      r2, r6, #0x58            ; 020F37F4 582086e2
	add      r1, r6, #0x5a            ; 020F37F8 5a1086e2
	add      r0, r6, #0x5e            ; 020F37FC 5e0086e2
	mov      r5, #2                   ; 020F3800 0250a0e3
	mov      sl, #5                   ; 020F3804 05a0a0e3
	sub      r8, sp, #0xc             ; 020F3808 0c804de2
	str      r5, [sp, #0x6c]          ; 020F380C 6c508de5
	add      r7, sp, #0x68            ; 020F3810 68708de2
	mov      r5, r8                   ; 020F3814 0850a0e1
	str      sl, [sp, #0x7c]          ; 020F3818 7ca08de5
	str      r4, [sp, #0x68]          ; 020F381C 68408de5
	str      r4, [sp, #0x70]          ; 020F3820 70408de5
	str      r4, [sp, #0x74]          ; 020F3824 74408de5
	str      r4, [sp, #0x78]          ; 020F3828 78408de5
	str      sb, [sp, #0x84]          ; 020F382C 84908de5
	str      r3, [sp, #0x88]          ; 020F3830 88308de5
	str      r2, [sp, #0x8c]          ; 020F3834 8c208de5
	str      r1, [sp, #0x90]          ; 020F3838 90108de5
	str      r0, [sp, #0x94]          ; 020F383C 94008de5
	mov      r4, #6                   ; 020F3840 0640a0e3
.loc_020F3844:
	ldm      r7!, {r0, r1, r2, r3}    ; 020F3844 0f00b7e8
	stm      r5!, {r0, r1, r2, r3}    ; 020F3848 0f00a5e8
	subs     r4, r4, #1               ; 020F384C 014054e2
	bne      .loc_020F3844            ; 020F3850 fbffff1a
	ldm      r7, {r0, r1, r2}         ; 020F3854 070097e8
	stm      r5, {r0, r1, r2}         ; 020F3858 070085e8
	ldm      r8, {r1, r2, r3}         ; 020F385C 0e0098e8
	mov      r0, #1                   ; 020F3860 0100a0e3
	bl       Sub_020BAAD0             ; 020F3864 991cffeb
	bl       Sub_020BAA78             ; 020F3868 821cffeb
	ldr      r0, [pc, #0x22c]         ; 020F386C 2c029fe5
	add      sp, sp, #0xd4            ; 020F3870 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F3874 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3878 f887bde8
.loc_020F387C:
	bl       Sub_020BAAB4             ; 020F387C 8c1cffeb
	cmp      r0, #0                   ; 020F3880 000050e3
	addeq    sp, sp, #0xd4            ; 020F3884 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3888 f887bd08
	mov      r0, #0xa                 ; 020F388C 0a00a0e3
	bl       ModeChange               ; 020F3890 9d40feeb
	mov      r0, #0x7d0               ; 020F3894 7d0ea0e3
	add      sp, sp, #0xd4            ; 020F3898 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F389C 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F38A0 f887bde8
.loc_020F38A4:
	bl       Display_02083B54         ; 020F38A4 aa40feeb
	mov      r0, #0xb                 ; 020F38A8 0b00a0e3
	bl       ModeChange               ; 020F38AC 9640feeb
	mov      r0, sl                   ; 020F38B0 0a00a0e1
	mov      r1, r5                   ; 020F38B4 0510a0e1
	bl       Sub_020F0C98             ; 020F38B8 f6f4ffeb
	mov      r0, r8                   ; 020F38BC 0800a0e1
	bl       MusicPlay                ; 020F38C0 c661feeb
	ldr      r0, [r6, #0x30]          ; 020F38C4 300096e5
	ldr      r1, [r6, #0x34]          ; 020F38C8 341096e5
	ldr      r2, [r6, #0x40]          ; 020F38CC 402096e5
	bl       CacheMpu_020F500C        ; 020F38D0 cd0500eb
	mov      r0, r8                   ; 020F38D4 0800a0e1
	sub      r3, r8, #4               ; 020F38D8 043048e2
	mov      r1, sl                   ; 020F38DC 0a10a0e1
	mov      r2, sl                   ; 020F38E0 0a20a0e1
	bl       ScreenEffectStart        ; 020F38E4 c017feeb
	sub      r0, r7, #0xc8            ; 020F38E8 c80047e2
	add      sp, sp, #0xd4            ; 020F38EC d4d08de2
	str      r0, [r6, #0x2c]          ; 020F38F0 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F38F4 f887bde8
.loc_020F38F8:
	bl       Sub_020F5074             ; 020F38F8 dd0500eb
	cmp      r0, #0                   ; 020F38FC 000050e3
	addeq    sp, sp, #0xd4            ; 020F3900 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3904 f887bd08
	mov      r2, sl                   ; 020F3908 0a20a0e1
	sub      r3, r2, #1               ; 020F390C 013042e2
	mov      r0, r8                   ; 020F3910 0800a0e1
	mov      r1, sb                   ; 020F3914 0910a0e1
	bl       ScreenEffectStart        ; 020F3918 b317feeb
	sub      r0, r7, #0x64            ; 020F391C 640047e2
	add      sp, sp, #0xd4            ; 020F3920 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F3924 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3928 f887bde8
.loc_020F392C:
	mov      r0, r8                   ; 020F392C 0800a0e1
	bl       ScreenEffectIsIdle       ; 020F3930 fa17feeb
	cmp      r0, #0                   ; 020F3934 000050e3
	addeq    sp, sp, #0xd4            ; 020F3938 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F393C f887bd08
	bl       Sub_0208C0BC             ; 020F3940 dd61feeb
	bl       Sub_020F0D50             ; 020F3944 01f5ffeb
	bl       Sub_020F508C             ; 020F3948 cf0500eb
	add      sp, sp, #0xd4            ; 020F394C d4d08de2
	str      r7, [r6, #0x2c]          ; 020F3950 2c7086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3954 f887bde8
.loc_020F3958:
	bl       Sub_020F50B0             ; 020F3958 d40500eb
	cmp      r0, #0                   ; 020F395C 000050e3
	addeq    sp, sp, #0xd4            ; 020F3960 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3964 f887bd08
	bl       Display_02083B54         ; 020F3968 7940feeb
	mov      r0, #0xa                 ; 020F396C 0a00a0e3
	bl       ModeChange               ; 020F3970 6540feeb
	ldr      r0, [r6, #0x44]          ; 020F3974 440096e5
	cmp      r0, #0                   ; 020F3978 000050e3
	blt      .loc_020F3984            ; 020F397C 000000ba
	bl       MusicPlay                ; 020F3980 9661feeb
.loc_020F3984:
	ldr      r0, [pc, #0x118]         ; 020F3984 18019fe5
	add      sp, sp, #0xd4            ; 020F3988 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F398C 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3990 f887bde8
.loc_020F3994:
	ldr      r0, [r6, #0x30]          ; 020F3994 300096e5
	ldr      r1, [r6, #0x34]          ; 020F3998 341096e5
	bl       CacheMpu_020F545C        ; 020F399C ae0600eb
	mov      r0, r5                   ; 020F39A0 0500a0e1
	mov      r1, r5                   ; 020F39A4 0510a0e1
	bl       Sub_020F0C98             ; 020F39A8 baf4ffeb
	mov      r1, sl                   ; 020F39AC 0a10a0e1
	mov      r2, r1                   ; 020F39B0 0120a0e1
	sub      r3, r1, #1               ; 020F39B4 013041e2
	mov      r0, r8                   ; 020F39B8 0800a0e1
	bl       ScreenEffectStart        ; 020F39BC 8a17feeb
	add      r0, r7, #0x320           ; 020F39C0 320e87e2
	add      sp, sp, #0xd4            ; 020F39C4 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F39C8 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F39CC f887bde8
.loc_020F39D0:
	bl       Sub_020F54B4             ; 020F39D0 b70600eb
	cmp      r0, #0                   ; 020F39D4 000050e3
	addeq    sp, sp, #0xd4            ; 020F39D8 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F39DC f887bd08
	mov      r2, sl                   ; 020F39E0 0a20a0e1
	sub      r3, r2, #1               ; 020F39E4 013042e2
	mov      r0, r8                   ; 020F39E8 0800a0e1
	mov      r1, sb                   ; 020F39EC 0910a0e1
	bl       ScreenEffectStart        ; 020F39F0 7d17feeb
	add      r0, r7, #0x384           ; 020F39F4 e10f87e2
	add      sp, sp, #0xd4            ; 020F39F8 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F39FC 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3A00 f887bde8
.loc_020F3A04:
	mov      r0, r8                   ; 020F3A04 0800a0e1
	bl       ScreenEffectIsIdle       ; 020F3A08 c417feeb
	cmp      r0, #0                   ; 020F3A0C 000050e3
	addeq    sp, sp, #0xd4            ; 020F3A10 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3A14 f887bd08
	bl       Sub_020F0D50             ; 020F3A18 ccf4ffeb
	bl       Sub_020F54CC             ; 020F3A1C aa0600eb
	add      r0, r7, #0x3e8           ; 020F3A20 fa0f87e2
	add      sp, sp, #0xd4            ; 020F3A24 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F3A28 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3A2C f887bde8
.loc_020F3A30:
	bl       Sub_020F54EC             ; 020F3A30 ad0600eb
	cmp      r0, #0                   ; 020F3A34 000050e3
	addeq    sp, sp, #0xd4            ; 020F3A38 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3A3C f887bd08
	ldr      r0, [r6, #0x20]          ; 020F3A40 200096e5
	tst      r0, #8                   ; 020F3A44 080010e3
	addne    sp, sp, #0xd4            ; 020F3A48 d4d08d12
	strne    r4, [r6, #0x2c]          ; 020F3A4C 2c408615
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3A50 f887bd18
	add      r0, r6, #0x30            ; 020F3A54 300086e2
	bl       Sub_020F581C             ; 020F3A58 6f0700eb
	mov      r0, #0x3e8               ; 020F3A5C fa0fa0e3
	add      sp, sp, #0xd4            ; 020F3A60 d4d08de2
	str      r0, [r6, #0x2c]          ; 020F3A64 2c0086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3A68 f887bde8
.loc_020F3A6C:
	str      sb, [r6, #0x24]          ; 020F3A6C 249086e5
	ldr      r1, [r6, #0x20]          ; 020F3A70 201096e5
	tst      r1, #1                   ; 020F3A74 010011e3
	addeq    sp, sp, #0xd4            ; 020F3A78 d4d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3A7C f887bd08
	bl       TaskDelete               ; 020F3A80 a415feeb
	add      sp, sp, #0xd4            ; 020F3A84 d4d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3A88 f887bde8
	.word    0x00002328          ; 020F3A8C
	.word    0x02144DD0          ; 020F3A90
	.word    0x00000BB8          ; 020F3A94
	.word    0x00000514          ; 020F3A98
	.word    0x000010CC          ; 020F3A9C
	.word    0x00000C1C          ; 020F3AA0
	.word    0x00001388          ; 020F3AA4


Display_020F3AA8::
; General logic (not yet identified)
; arm at 0x020F3AA8, 0x38 bytes, class: display
; calls: TaskGetCurrent, MsgFreeSlot, Thunk_0207B41C, Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F3AA8 08402de9
	bl       TaskGetCurrent           ; 020F3AAC a315feeb
	ldr      r1, [r0, #0x20]          ; 020F3AB0 201090e5
	tst      r1, #4                   ; 020F3AB4 040011e3
	beq      .loc_020F3AC4            ; 020F3AB8 0100000a
	ldr      r0, [r0, #0x1c]          ; 020F3ABC 1c0090e5
	bl       MsgFreeSlot              ; 020F3AC0 54c7feeb
.loc_020F3AC4:
	bl       Thunk_0207B41C           ; 020F3AC4 541efeeb
	bl       Display_02083B54         ; 020F3AC8 2140feeb
	ldr      r0, [pc, #8]             ; 020F3ACC 08009fe5
	mov      r1, #0                   ; 020F3AD0 0010a0e3
	str      r1, [r0]                 ; 020F3AD4 001080e5
	pop      {r3, pc}                 ; 020F3AD8 0880bde8
	.word    0x0223B578          ; 020F3ADC


Sub_020F3AE0::
; General logic (not yet identified)
; arm at 0x020F3AE0, 0x24 bytes
; calls: TaskFindById
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020F3AE0 08402de9
	ldr      r0, [pc, #0x14]          ; 020F3AE4 14009fe5
	ldr      r0, [r0]                 ; 020F3AE8 000090e5
	cmp      r0, #0                   ; 020F3AEC 000050e3
	moveq    r0, #0                   ; 020F3AF0 0000a003
	popeq    {r3, pc}                 ; 020F3AF4 0880bd08
	bl       TaskFindById             ; 020F3AF8 9715feeb
	pop      {r3, pc}                 ; 020F3AFC 0880bde8
	.word    0x0223B57C          ; 020F3B00


Sub_020F3B04::
; General logic (not yet identified)
; arm at 0x020F3B04, 0x30 bytes
; calls: SpeciesGetInfo, MsgGetStringBank7
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F3B04 08402de9
	bl       SpeciesGetInfo           ; 020F3B08 32e3feeb
	cmp      r0, #0                   ; 020F3B0C 000050e3
	ldrne    r0, [r0, #4]             ; 020F3B10 04009015
	cmpne    r0, #0                   ; 020F3B14 00005013
	bne      .loc_020F3B28            ; 020F3B18 0200001a
	mov      r0, #0                   ; 020F3B1C 0000a0e3
	bl       MsgGetStringBank7        ; 020F3B20 534a00eb
	pop      {r3, pc}                 ; 020F3B24 0880bde8
.loc_020F3B28:
	ldrsh    r0, [r0, #0xe]           ; 020F3B28 fe00d0e1
	bl       MsgGetStringBank7        ; 020F3B2C 504a00eb
	pop      {r3, pc}                 ; 020F3B30 0880bde8


Sub_020F3B34::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F3B34, 0x1C0 bytes
; calls: CacheMpu_02079040, Sub_0210C354, Sub_0210C764, Sub_0210C5F4, Sub_020F4F10
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020F3B34 f0472de9
	ldr      r8, [pc, #0x1a4]         ; 020F3B38 a4819fe5
	mov      r7, r0                   ; 020F3B3C 0070a0e1
	ldr      r0, [r8]                 ; 020F3B40 000098e5
	mov      r6, r1                   ; 020F3B44 0160a0e1
	mov      sb, r2                   ; 020F3B48 0290a0e1
	mov      r4, #0                   ; 020F3B4C 0040a0e3
	cmp      r0, #0                   ; 020F3B50 000050e3
	movne    r0, r4                   ; 020F3B54 0400a011
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3B58 f087bd18
	; func pointer
	ldr      r0, [pc, #0x184]         ; 020F3B5C 84019fe5
	; func pointer
	ldr      r1, [pc, #0x184]         ; 020F3B60 84119fe5
	mov      r2, #0x200               ; 020F3B64 022ca0e3
	bl       CacheMpu_02079040        ; 020F3B68 3415feeb
	mov      r5, r0                   ; 020F3B6C 0050a0e1
	ldr      r0, [r5, #0x14]          ; 020F3B70 140095e5
	cmp      r6, #0                   ; 020F3B74 000056e3
	str      r0, [r8]                 ; 020F3B78 000088e5
	str      r7, [r5, #0x1c]          ; 020F3B7C 1c7085e5
	str      r6, [r5, #0x20]          ; 020F3B80 206085e5
	moveq    r0, #0x95                ; 020F3B84 9500a003
	ldrshne  r0, [r6, #0xc]           ; 020F3B88 fc00d611
	mov      r6, #0                   ; 020F3B8C 0060a0e3
	add      r1, r5, #0x48            ; 020F3B90 481085e2
	str      r0, [r5, #0x24]          ; 020F3B94 240085e5
	str      r6, [r5, #0x28]          ; 020F3B98 286085e5
	str      r6, [r5, #0x2c]          ; 020F3B9C 2c6085e5
	sub      r0, r6, #1               ; 020F3BA0 010046e2
	str      r0, [r5, #0x30]          ; 020F3BA4 300085e5
	str      r6, [r5, #0x34]          ; 020F3BA8 346085e5
	str      r0, [r5, #0x38]          ; 020F3BAC 380085e5
	ldr      r0, [r5, #0x24]          ; 020F3BB0 240095e5
	bl       Sub_0210C354             ; 020F3BB4 e66100eb
	mov      r7, r0                   ; 020F3BB8 0070a0e1
	cmp      r7, #0                   ; 020F3BBC 000057e3
	ble      .loc_020F3BE8            ; 020F3BC0 080000da
	add      r8, r5, #0x54            ; 020F3BC4 548085e2
.loc_020F3BC8:
	add      r0, r5, r6, lsl #2       ; 020F3BC8 060185e0
	ldrsh    r0, [r0, #0x48]          ; 020F3BCC f804d0e1
	ldr      r1, [r5, #0x20]          ; 020F3BD0 201095e5
	add      r2, r8, r6, lsl #1       ; 020F3BD4 862088e0
	bl       Sub_0210C764             ; 020F3BD8 e16200eb
	add      r6, r6, #1               ; 020F3BDC 016086e2
	cmp      r6, r7                   ; 020F3BE0 070056e1
	blt      .loc_020F3BC8            ; 020F3BE4 f7ffffba
.loc_020F3BE8:
	ldr      r0, [r5, #0x24]          ; 020F3BE8 240095e5
	add      r1, r5, #0x3c            ; 020F3BEC 3c1085e2
	bl       Sub_0210C5F4             ; 020F3BF0 7f6200eb
	mov      r6, r0                   ; 020F3BF4 0060a0e1
	cmp      r6, #0                   ; 020F3BF8 000056e3
	mov      r8, #0                   ; 020F3BFC 0080a0e3
	ble      .loc_020F3C28            ; 020F3C00 080000da
	add      sl, r5, #0x44            ; 020F3C04 44a085e2
.loc_020F3C08:
	add      r0, r5, r8, lsl #2       ; 020F3C08 080185e0
	ldrsh    r0, [r0, #0x3c]          ; 020F3C0C fc03d0e1
	ldr      r1, [r5, #0x20]          ; 020F3C10 201095e5
	add      r2, sl, r8, lsl #1       ; 020F3C14 88208ae0
	bl       Sub_0210C764             ; 020F3C18 d16200eb
	add      r8, r8, #1               ; 020F3C1C 018088e2
	cmp      r8, r6                   ; 020F3C20 060058e1
	blt      .loc_020F3C08            ; 020F3C24 f7ffffba
.loc_020F3C28:
	strb     r6, [r5, #0x5a]          ; 020F3C28 5a60c5e5
	mov      r6, #1                   ; 020F3C2C 0160a0e3
	strb     r6, [r5, #0x5b]          ; 020F3C30 5b60c5e5
	mov      r0, r5                   ; 020F3C34 0500a0e1
	strb     r7, [r5, #0x5c]          ; 020F3C38 5c70c5e5
	bl       Sub_020F4F10             ; 020F3C3C b30400eb
	strb     r6, [r5, #0x64]          ; 020F3C40 6460c5e5
	mov      r6, #0                   ; 020F3C44 0060a0e3
	strb     r6, [r5, #0x65]          ; 020F3C48 6560c5e5
	cmp      sb, #0                   ; 020F3C4C 000059e3
	blt      .loc_020F3CAC            ; 020F3C50 150000ba
	mov      r3, r6                   ; 020F3C54 0630a0e1
	mov      r0, #0x18                ; 020F3C58 1800a0e3
.loc_020F3C5C:
	ldr      sl, [r5, #0x60]          ; 020F3C5C 60a095e5
	mov      r7, r3                   ; 020F3C60 0370a0e1
	add      r8, r6, r6, lsl #1       ; 020F3C64 868086e0
.loc_020F3C68:
	add      r1, r7, r8               ; 020F3C68 081087e0
	mul      r2, r1, r0               ; 020F3C6C 910002e0
	ldr      r1, [sl, r2]             ; 020F3C70 02109ae7
	add      r2, sl, r2               ; 020F3C74 02208ae0
	tst      r1, #1                   ; 020F3C78 010011e3
	beq      .loc_020F3C94            ; 020F3C7C 0400000a
	ldr      r1, [r2, #8]             ; 020F3C80 081092e5
	cmp      r1, sb                   ; 020F3C84 090051e1
	strbeq   r6, [r5, #0x64]          ; 020F3C88 6460c505
	strbeq   r7, [r5, #0x65]          ; 020F3C8C 6570c505
	beq      .loc_020F3CA0            ; 020F3C90 0200000a
.loc_020F3C94:
	add      r7, r7, #1               ; 020F3C94 017087e2
	cmp      r7, #3                   ; 020F3C98 030057e3
	blt      .loc_020F3C68            ; 020F3C9C f1ffffba
.loc_020F3CA0:
	add      r6, r6, #1               ; 020F3CA0 016086e2
	cmp      r6, #3                   ; 020F3CA4 030056e3
	blt      .loc_020F3C5C            ; 020F3CA8 ebffffba
.loc_020F3CAC:
	ldrsb    r0, [r5, #0x64]          ; 020F3CAC d406d5e1
	; ptr 0x02144DD8
	ldr      r1, [pc, #0x38]          ; 020F3CB0 38109fe5
	strb     r0, [r5, #0x66]          ; 020F3CB4 6600c5e5
	ldrsb    r2, [r5, #0x65]          ; 020F3CB8 d526d5e1
	mov      r0, #1                   ; 020F3CBC 0100a0e3
	strb     r2, [r5, #0x67]          ; 020F3CC0 6720c5e5
	ldrsb    r3, [r5, #0x65]          ; 020F3CC4 d536d5e1
	ldrsb    r2, [r5, #0x64]          ; 020F3CC8 d426d5e1
	add      r3, r3, r3, lsl #1       ; 020F3CCC 833083e0
	add      r1, r1, r3               ; 020F3CD0 031081e0
	ldrsb    r1, [r2, r1]             ; 020F3CD4 d11092e1
	str      r1, [r5, #0x68]          ; 020F3CD8 681085e5
	str      r4, [r5, #0x6c]          ; 020F3CDC 6c4085e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020F3CE0 f087bde8
	.word    0x0223B57C          ; 020F3CE4
	; func pointer -> Sub_020F3FF4
	.word    0x020F3FF4          ; 020F3CE8
	; func pointer -> Sub_020F49D4
	.word    0x020F49D4          ; 020F3CEC
	.word    0x02144DD8          ; 020F3CF0


Sub_020F3CF4::
; General logic (not yet identified)
; arm at 0x020F3CF4, 0x18 bytes
; calls: Sub_020F3AE0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F3CF4 08402de9
	bl       Sub_020F3AE0             ; 020F3CF8 78ffffeb
	cmp      r0, #0                   ; 020F3CFC 000050e3
	ldrne    r0, [r0, #0x2c]          ; 020F3D00 2c009015
	mvneq    r0, #0                   ; 020F3D04 0000e003
	pop      {r3, pc}                 ; 020F3D08 0880bde8


Sub_020F3D0C::
; General logic (not yet identified)
; arm at 0x020F3D0C, 0x18 bytes
; calls: Sub_020F3AE0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F3D0C 08402de9
	bl       Sub_020F3AE0             ; 020F3D10 72ffffeb
	cmp      r0, #0                   ; 020F3D14 000050e3
	ldrne    r0, [r0, #0x30]          ; 020F3D18 30009015
	mvneq    r0, #0                   ; 020F3D1C 0000e003
	pop      {r3, pc}                 ; 020F3D20 0880bde8


Sub_020F3D24::
; General logic (not yet identified)
; arm at 0x020F3D24, 0x24 bytes
; calls: Sub_020F3AE0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F3D24 08402de9
	bl       Sub_020F3AE0             ; 020F3D28 6cffffeb
	cmp      r0, #0                   ; 020F3D2C 000050e3
	moveq    r0, #0                   ; 020F3D30 0000a003
	ldrne    r1, [r0, #0x28]          ; 020F3D34 28109015
	orrne    r1, r1, #1               ; 020F3D38 01108113
	strne    r1, [r0, #0x28]          ; 020F3D3C 28108015
	movne    r0, #1                   ; 020F3D40 0100a013
	pop      {r3, pc}                 ; 020F3D44 0880bde8


Sub_020F3D48::
; Leaf function (calls nothing)
; arm at 0x020F3D48, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F3D48 10009fe5
	ldr      r0, [r0]                 ; 020F3D4C 000090e5
	cmp      r0, #0                   ; 020F3D50 000050e3
	moveq    r0, #1                   ; 020F3D54 0100a003
	movne    r0, #0                   ; 020F3D58 0000a013
	bx       lr                       ; 020F3D5C 1eff2fe1
	.word    0x0223B57C          ; 020F3D60


CacheMpu_020F3D64::
; General logic (not yet identified)
; arm at 0x020F3D64, 0x150 bytes, class: cache_mpu
; calls: TouchGetX, TouchGetY, CacheMpu_020E00F0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020F3D64 f8432de9
	mov      r8, r0                   ; 020F3D68 0080a0e1
	mov      r7, r1                   ; 020F3D6C 0170a0e1
	mov      r6, r2                   ; 020F3D70 0260a0e1
	mov      r5, #0                   ; 020F3D74 0050a0e3
	mov      r4, #1                   ; 020F3D78 0140a0e3
	bl       TouchGetX                ; 020F3D7C 8b1dfeeb
	mov      sb, r0                   ; 020F3D80 0090a0e1
	bl       TouchGetY                ; 020F3D84 8d1dfeeb
	mov      r3, r0                   ; 020F3D88 0030a0e1
	ldr      r0, [r8, #0x38]          ; 020F3D8C 380098e5
	mov      r2, sb                   ; 020F3D90 0920a0e1
	mvn      r1, #0                   ; 020F3D94 0010e0e3
	bl       CacheMpu_020E00F0        ; 020F3D98 d4b0ffeb
	cmp      r0, #9                   ; 020F3D9C 090050e3
	addls    pc, pc, r0, lsl #2       ; 020F3DA0 00f18f90
	b        .loc_020F3EAC            ; 020F3DA4 400000ea
.loc_020F3DA8:
	b        .loc_020F3EAC            ; 020F3DA8 3f0000ea
.loc_020F3DAC:
	b        .loc_020F3EAC            ; 020F3DAC 3e0000ea
.loc_020F3DB0:
	b        .loc_020F3EAC            ; 020F3DB0 3d0000ea
.loc_020F3DB4:
	b        .loc_020F3EA4            ; 020F3DB4 3a0000ea
.loc_020F3DB8:
	b        .loc_020F3E10            ; 020F3DB8 140000ea
.loc_020F3DBC:
	b        .loc_020F3DD0            ; 020F3DBC 030000ea
.loc_020F3DC0:
	b        .loc_020F3DF0            ; 020F3DC0 0a0000ea
.loc_020F3DC4:
	b        .loc_020F3E2C            ; 020F3DC4 180000ea
.loc_020F3DC8:
	b        .loc_020F3E54            ; 020F3DC8 210000ea
.loc_020F3DCC:
	b        .loc_020F3E7C            ; 020F3DCC 2a0000ea
.loc_020F3DD0:
	ldr      r0, [r8, #0x68]          ; 020F3DD0 680098e5
	cmp      r0, #1                   ; 020F3DD4 010050e3
	moveq    r0, r4                   ; 020F3DD8 0400a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F3DDC f883bd08
	ldrsb    r0, [r8, #0x5a]          ; 020F3DE0 da05d8e1
	cmp      r0, #1                   ; 020F3DE4 010050e3
	strge    r5, [r7]                 ; 020F3DE8 005087a5
	b        .loc_020F3E4C            ; 020F3DEC 160000ea
.loc_020F3DF0:
	ldr      r0, [r8, #0x68]          ; 020F3DF0 680098e5
	cmp      r0, #2                   ; 020F3DF4 020050e3
	moveq    r0, r4                   ; 020F3DF8 0400a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F3DFC f883bd08
	ldrsb    r0, [r8, #0x5a]          ; 020F3E00 da05d8e1
	cmp      r0, #2                   ; 020F3E04 020050e3
	strge    r5, [r7]                 ; 020F3E08 005087a5
	b        .loc_020F3E74            ; 020F3E0C 180000ea
.loc_020F3E10:
	ldr      r0, [r8, #0x68]          ; 020F3E10 680098e5
	cmp      r0, #0                   ; 020F3E14 000050e3
	moveq    r0, r4                   ; 020F3E18 0400a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F3E1C f883bd08
	str      r4, [r7]                 ; 020F3E20 004087e5
	str      r5, [r6]                 ; 020F3E24 005086e5
	b        .loc_020F3EAC            ; 020F3E28 1f0000ea
.loc_020F3E2C:
	ldr      r0, [r8, #0x68]          ; 020F3E2C 680098e5
	cmp      r0, #3                   ; 020F3E30 030050e3
	moveq    r0, r4                   ; 020F3E34 0400a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F3E38 f883bd08
	ldrsb    r0, [r8, #0x5c]          ; 020F3E3C dc05d8e1
	cmp      r0, #1                   ; 020F3E40 010050e3
	movge    r0, #2                   ; 020F3E44 0200a0a3
	strge    r0, [r7]                 ; 020F3E48 000087a5
.loc_020F3E4C:
	strge    r5, [r6]                 ; 020F3E4C 005086a5
	b        .loc_020F3EAC            ; 020F3E50 150000ea
.loc_020F3E54:
	ldr      r0, [r8, #0x68]          ; 020F3E54 680098e5
	cmp      r0, #4                   ; 020F3E58 040050e3
	moveq    r0, r4                   ; 020F3E5C 0400a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F3E60 f883bd08
	ldrsb    r0, [r8, #0x5c]          ; 020F3E64 dc05d8e1
	cmp      r0, #2                   ; 020F3E68 020050e3
	movge    r0, #2                   ; 020F3E6C 0200a0a3
	strge    r0, [r7]                 ; 020F3E70 000087a5
.loc_020F3E74:
	strge    r4, [r6]                 ; 020F3E74 004086a5
	b        .loc_020F3EAC            ; 020F3E78 0b0000ea
.loc_020F3E7C:
	ldr      r0, [r8, #0x68]          ; 020F3E7C 680098e5
	cmp      r0, #5                   ; 020F3E80 050050e3
	moveq    r0, r4                   ; 020F3E84 0400a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F3E88 f883bd08
	ldrsb    r0, [r8, #0x5c]          ; 020F3E8C dc05d8e1
	cmp      r0, #3                   ; 020F3E90 030050e3
	movge    r0, #2                   ; 020F3E94 0200a0a3
	strge    r0, [r7]                 ; 020F3E98 000087a5
	strge    r0, [r6]                 ; 020F3E9C 000086a5
	b        .loc_020F3EAC            ; 020F3EA0 010000ea
.loc_020F3EA4:
	mov      r0, #2                   ; 020F3EA4 0200a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F3EA8 f883bde8
.loc_020F3EAC:
	mov      r0, #0                   ; 020F3EAC 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020F3EB0 f883bde8


CacheMpu_020F3EB4::
; General logic (not yet identified)
; arm at 0x020F3EB4, 0xE8 bytes, class: cache_mpu
; calls: PadGetPressed, MathSdivSoft
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020F3EB4 70402de9
	mov      r6, r0                   ; 020F3EB8 0060a0e1
	mov      r5, r1                   ; 020F3EBC 0150a0e1
	mov      r4, r2                   ; 020F3EC0 0240a0e1
	bl       PadGetPressed            ; 020F3EC4 3d19feeb
	tst      r0, #2                   ; 020F3EC8 020010e3
	movne    r0, #2                   ; 020F3ECC 0200a013
	popne    {r4, r5, r6, pc}         ; 020F3ED0 7080bd18
	bl       PadGetPressed            ; 020F3ED4 3919feeb
	tst      r0, #1                   ; 020F3ED8 010010e3
	movne    r0, #1                   ; 020F3EDC 0100a013
	popne    {r4, r5, r6, pc}         ; 020F3EE0 7080bd18
	bl       PadGetPressed            ; 020F3EE4 3519feeb
	tst      r0, #0x20                ; 020F3EE8 200010e3
	ldrsbne  r0, [r6, #0x64]          ; 020F3EEC d406d611
	cmpne    r0, #0                   ; 020F3EF0 00005013
	ble      .loc_020F3F00            ; 020F3EF4 010000da
	sub      r1, r0, #1               ; 020F3EF8 011040e2
	b        .loc_020F3F18            ; 020F3EFC 050000ea
.loc_020F3F00:
	bl       PadGetPressed            ; 020F3F00 2e19feeb
	tst      r0, #0x10                ; 020F3F04 100010e3
	ldrsbne  r0, [r6, #0x64]          ; 020F3F08 d406d611
	cmpne    r0, #2                   ; 020F3F0C 02005013
	bge      .loc_020F3F34            ; 020F3F10 070000aa
	add      r1, r0, #1               ; 020F3F14 011080e2
.loc_020F3F18:
	add      r0, r6, r1               ; 020F3F18 010086e0
	ldrsb    r0, [r0, #0x5a]          ; 020F3F1C da05d0e1
	cmp      r0, #0                   ; 020F3F20 000050e3
	strgt    r1, [r5]                 ; 020F3F24 001085c5
	movgt    r0, #0                   ; 020F3F28 0000a0c3
	strgt    r0, [r4]                 ; 020F3F2C 000084c5
	b        .loc_020F3F94            ; 020F3F30 170000ea
.loc_020F3F34:
	bl       PadGetPressed            ; 020F3F34 2119feeb
	tst      r0, #0x40                ; 020F3F38 400010e3
	beq      .loc_020F3F64            ; 020F3F3C 0800000a
	ldrsb    r1, [r6, #0x64]          ; 020F3F40 d416d6e1
	add      r0, r6, #0x5a            ; 020F3F44 5a0086e2
	ldrsb    r1, [r0, r1]             ; 020F3F48 d11090e1
	cmp      r1, #0                   ; 020F3F4C 000051e3
	ble      .loc_020F3F94            ; 020F3F50 0f0000da
	ldrsb    r0, [r6, #0x65]          ; 020F3F54 d506d6e1
	add      r0, r0, r1               ; 020F3F58 010080e0
	sub      r0, r0, #1               ; 020F3F5C 010040e2
	b        .loc_020F3F8C            ; 020F3F60 090000ea
.loc_020F3F64:
	bl       PadGetPressed            ; 020F3F64 1519feeb
	tst      r0, #0x80                ; 020F3F68 800010e3
	ldrsbne  r1, [r6, #0x64]          ; 020F3F6C d416d611
	addne    r0, r6, #0x5a            ; 020F3F70 5a008612
	ldrsbne  r1, [r0, r1]             ; 020F3F74 d1109011
	cmpne    r1, #0                   ; 020F3F78 00005113
	ble      .loc_020F3F94            ; 020F3F7C 040000da
	ldrsb    r0, [r6, #0x65]          ; 020F3F80 d506d6e1
	add      r0, r0, r1               ; 020F3F84 010080e0
	add      r0, r0, #1               ; 020F3F88 010080e2
.loc_020F3F8C:
	bl       MathSdivSoft             ; 020F3F8C f5bffceb
	str      r1, [r4]                 ; 020F3F90 001084e5
.loc_020F3F94:
	mov      r0, #0                   ; 020F3F94 0000a0e3
	pop      {r4, r5, r6, pc}         ; 020F3F98 7080bde8


CacheMpu_020F3F9C::
; General logic (not yet identified)
; arm at 0x020F3F9C, 0x58 bytes, class: cache_mpu
; calls: Thunk_0207B370, CacheMpu_020F3D64, CacheMpu_020F3EB4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020F3F9C 10402de9
	sub      sp, sp, #8               ; 020F3FA0 08d04de2
	mov      r4, r0                   ; 020F3FA4 0040a0e1
	ldrsb    r0, [r4, #0x64]          ; 020F3FA8 d406d4e1
	str      r0, [sp, #4]             ; 020F3FAC 04008de5
	ldrsb    r0, [r4, #0x65]          ; 020F3FB0 d506d4e1
	str      r0, [sp]                 ; 020F3FB4 00008de5
	bl       Thunk_0207B370           ; 020F3FB8 ec1cfeeb
	cmp      r0, #0                   ; 020F3FBC 000050e3
	add      r1, sp, #4               ; 020F3FC0 04108de2
	add      r2, sp, #0               ; 020F3FC4 00208de2
	mov      r0, r4                   ; 020F3FC8 0400a0e1
	beq      .loc_020F3FD8            ; 020F3FCC 0100000a
	bl       CacheMpu_020F3D64        ; 020F3FD0 63ffffeb
	b        .loc_020F3FDC            ; 020F3FD4 000000ea
.loc_020F3FD8:
	bl       CacheMpu_020F3EB4        ; 020F3FD8 b5ffffeb
.loc_020F3FDC:
	ldr      r1, [sp, #4]             ; 020F3FDC 04109de5
	strb     r1, [r4, #0x66]          ; 020F3FE0 6610c4e5
	ldr      r1, [sp]                 ; 020F3FE4 00109de5
	strb     r1, [r4, #0x67]          ; 020F3FE8 6710c4e5
	add      sp, sp, #8               ; 020F3FEC 08d08de2
	pop      {r4, pc}                 ; 020F3FF0 1080bde8


Sub_020F3FF4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F3FF4, 0x9E0 bytes
; calls: TaskGetCurrent, Sub_020F49E8, Sub_020DFEAC, Sub_020DFF38, Sub_020E01AC, Sub_020DFF58, Sub_020F4CD0, Sub_020F4C2C ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F3FF4 f04f2de9
	sub      sp, sp, #0x10c           ; 020F3FF8 43df4de2
	mov      r4, #0x18                ; 020F3FFC 1840a0e3
	mov      r7, #0                   ; 020F4000 0070a0e3
	mov      sl, #1                   ; 020F4004 01a0a0e3
	bl       TaskGetCurrent           ; 020F4008 4c14feeb
	mov      r8, r0                   ; 020F400C 0080a0e1
	ldr      r1, [r8, #0x34]          ; 020F4010 341098e5
	ldr      r6, [pc, #0x98c]         ; 020F4014 8c699fe5
	cmp      r1, r6                   ; 020F4018 060051e1
	bgt      .loc_020F40B0            ; 020F401C 230000ca
	bge      .loc_020F459C            ; 020F4020 5d0100aa
	cmp      r1, #0x7d0               ; 020F4024 7d0e51e3
	bgt      .loc_020F406C            ; 020F4028 0f0000ca
	bge      .loc_020F439C            ; 020F402C da0000aa
	cmp      r1, #0x3e8               ; 020F4030 fa0f51e3
	bgt      .loc_020F4048            ; 020F4034 030000ca
	bge      .loc_020F4288            ; 020F4038 920000aa
	cmp      r1, #0                   ; 020F403C 000051e3
	beq      .loc_020F4150            ; 020F4040 4200000a
	b        .loc_020F4948            ; 020F4044 3f0200ea
.loc_020F4048:
	ldr      r0, [pc, #0x95c]         ; 020F4048 5c099fe5
	cmp      r1, r0                   ; 020F404C 000051e1
	bgt      .loc_020F405C            ; 020F4050 010000ca
	beq      .loc_020F42A4            ; 020F4054 9200000a
	b        .loc_020F4948            ; 020F4058 3a0200ea
.loc_020F405C:
	add      r0, r0, #0x5a            ; 020F405C 5a0080e2
	cmp      r1, r0                   ; 020F4060 000051e1
	beq      .loc_020F42BC            ; 020F4064 9400000a
	b        .loc_020F4948            ; 020F4068 360200ea
.loc_020F406C:
	sub      r0, r6, #0x1e            ; 020F406C 1e0046e2
	cmp      r1, r0                   ; 020F4070 000051e1
	bgt      .loc_020F408C            ; 020F4074 040000ca
	bge      .loc_020F4528            ; 020F4078 2a0100aa
	ldr      r0, [pc, #0x92c]         ; 020F407C 2c099fe5
	cmp      r1, r0                   ; 020F4080 000051e1
	beq      .loc_020F44C0            ; 020F4084 0d01000a
	b        .loc_020F4948            ; 020F4088 2e0200ea
.loc_020F408C:
	sub      r0, r6, #0x14            ; 020F408C 140046e2
	cmp      r1, r0                   ; 020F4090 000051e1
	bgt      .loc_020F40A0            ; 020F4094 010000ca
	beq      .loc_020F4544            ; 020F4098 2901000a
	b        .loc_020F4948            ; 020F409C 290200ea
.loc_020F40A0:
	sub      r0, r6, #0xa             ; 020F40A0 0a0046e2
	cmp      r1, r0                   ; 020F40A4 000051e1
	beq      .loc_020F4560            ; 020F40A8 2c01000a
	b        .loc_020F4948            ; 020F40AC 250200ea
.loc_020F40B0:
	ldr      r5, [pc, #0x8fc]         ; 020F40B0 fc589fe5
	cmp      r1, r5                   ; 020F40B4 050051e1
	bgt      .loc_020F40FC            ; 020F40B8 0f0000ca
	bge      .loc_020F483C            ; 020F40BC de0100aa
	cmp      r1, #0xc80               ; 020F40C0 320d51e3
	bgt      .loc_020F40DC            ; 020F40C4 040000ca
	bge      .loc_020F46B0            ; 020F40C8 780100aa
	add      r0, r6, #0x46            ; 020F40CC 460086e2
	cmp      r1, r0                   ; 020F40D0 000051e1
	beq      .loc_020F45B4            ; 020F40D4 3601000a
	b        .loc_020F4948            ; 020F40D8 1a0200ea
.loc_020F40DC:
	cmp      r1, #0xfa0               ; 020F40DC fa0e51e3
	bgt      .loc_020F40EC            ; 020F40E0 010000ca
	beq      .loc_020F4704            ; 020F40E4 8601000a
	b        .loc_020F4948            ; 020F40E8 160200ea
.loc_020F40EC:
	sub      r0, r5, #0x384           ; 020F40EC e10f45e2
	cmp      r1, r0                   ; 020F40F0 000051e1
	beq      .loc_020F4800            ; 020F40F4 c101000a
	b        .loc_020F4948            ; 020F40F8 120200ea
.loc_020F40FC:
	cmp      r1, #0x1f40              ; 020F40FC 7d0d51e3
	bgt      .loc_020F412C            ; 020F4100 090000ca
	bge      .loc_020F48A4            ; 020F4104 e60100aa
	add      r0, r5, #0xa             ; 020F4108 0a0085e2
	cmp      r1, r0                   ; 020F410C 000051e1
	bgt      .loc_020F411C            ; 020F4110 010000ca
	beq      .loc_020F4858            ; 020F4114 cf01000a
	b        .loc_020F4948            ; 020F4118 0a0200ea
.loc_020F411C:
	add      r0, r5, #0x14            ; 020F411C 140085e2
	cmp      r1, r0                   ; 020F4120 000051e1
	beq      .loc_020F4874            ; 020F4124 d201000a
	b        .loc_020F4948            ; 020F4128 060200ea
.loc_020F412C:
	add      r0, r5, #0xfa0           ; 020F412C fa0e85e2
	cmp      r1, r0                   ; 020F4130 000051e1
	bgt      .loc_020F4140            ; 020F4134 010000ca
	beq      .loc_020F48D4            ; 020F4138 e501000a
	b        .loc_020F4948            ; 020F413C 010200ea
.loc_020F4140:
	ldr      r0, [pc, #0x870]         ; 020F4140 70089fe5
	cmp      r1, r0                   ; 020F4144 000051e1
	beq      .loc_020F4918            ; 020F4148 f201000a
	b        .loc_020F4948            ; 020F414C fd0100ea
.loc_020F4150:
	bl       Sub_020F49E8             ; 020F4150 240200eb
	mov      r5, r7                   ; 020F4154 0750a0e1
	; ptr 0x02144DE4
	ldr      r1, [pc, #0x85c]         ; 020F4158 5c189fe5
	mov      r0, r5                   ; 020F415C 0500a0e1
	mov      r3, r5                   ; 020F4160 0530a0e1
	mov      r2, #0x10                ; 020F4164 1020a0e3
	str      r5, [sp]                 ; 020F4168 00508de5
	bl       Sub_020DFEAC             ; 020F416C 4eafffeb
	; ptr 0x02144EE4
	ldr      r1, [pc, #0x848]         ; 020F4170 48189fe5
	str      r0, [r8, #0x38]          ; 020F4174 380088e5
	bl       Sub_020DFF38             ; 020F4178 6eafffeb
	mov      sb, r7                   ; 020F417C 0790a0e1
.loc_020F4180:
	mul      r1, r5, r4               ; 020F4180 950401e0
	ldrsb    r0, [r8, #0x5a]          ; 020F4184 da05d8e1
	mov      r2, sl                   ; 020F4188 0a20a0e1
	cmp      r5, r0                   ; 020F418C 000055e1
	ldr      r0, [r8, #0x60]          ; 020F4190 600098e5
	movge    r2, r7                   ; 020F4194 0720a0a1
	ldr      r0, [r0, r1]             ; 020F4198 010090e7
	mov      r1, sb                   ; 020F419C 0910a0e1
	tst      r0, #2                   ; 020F41A0 020010e3
	movne    r6, sl                   ; 020F41A4 0a60a011
	ldr      r0, [r8, #0x38]          ; 020F41A8 380098e5
	moveq    r6, r7                   ; 020F41AC 0760a001
	bl       Sub_020E01AC             ; 020F41B0 fdafffeb
	ldr      r0, [r8, #0x38]          ; 020F41B4 380098e5
	mov      r2, r6                   ; 020F41B8 0620a0e1
	mov      r1, sl                   ; 020F41BC 0a10a0e1
	bl       Sub_020E01AC             ; 020F41C0 f9afffeb
	ldr      r0, [r8, #0x38]          ; 020F41C4 380098e5
	add      r1, r5, #0x64            ; 020F41C8 641085e2
	bl       Sub_020DFF58             ; 020F41CC 61afffeb
	add      r5, r5, #1               ; 020F41D0 015085e2
	cmp      r5, #2                   ; 020F41D4 020055e3
	blt      .loc_020F4180            ; 020F41D8 e8ffffba
	mov      r6, #0                   ; 020F41DC 0060a0e3
	mov      r7, #1                   ; 020F41E0 0170a0e3
	mov      fp, r6                   ; 020F41E4 06b0a0e1
	mov      r5, r7                   ; 020F41E8 0750a0e1
	mov      r4, #0x18                ; 020F41EC 1840a0e3
.loc_020F41F0:
	add      r1, sb, #6               ; 020F41F0 061089e2
	mul      r3, r1, r4               ; 020F41F4 910403e0
	ldrsb    r0, [r8, #0x5c]          ; 020F41F8 dc05d8e1
	mov      r2, r7                   ; 020F41FC 0720a0e1
	mov      r1, #0                   ; 020F4200 0010a0e3
	cmp      sb, r0                   ; 020F4204 000059e1
	ldr      r0, [r8, #0x60]          ; 020F4208 600098e5
	movge    r2, r6                   ; 020F420C 0620a0a1
	ldr      r0, [r0, r3]             ; 020F4210 030090e7
	tst      r0, #2                   ; 020F4214 020010e3
	movne    sl, r5                   ; 020F4218 05a0a011
	ldr      r0, [r8, #0x38]          ; 020F421C 380098e5
	moveq    sl, fp                   ; 020F4220 0ba0a001
	bl       Sub_020E01AC             ; 020F4224 e0afffeb
	ldr      r0, [r8, #0x38]          ; 020F4228 380098e5
	mov      r2, sl                   ; 020F422C 0a20a0e1
	mov      r1, #1                   ; 020F4230 0110a0e3
	bl       Sub_020E01AC             ; 020F4234 dcafffeb
	ldr      r0, [r8, #0x38]          ; 020F4238 380098e5
	add      r1, sb, #0xc8            ; 020F423C c81089e2
	bl       Sub_020DFF58             ; 020F4240 44afffeb
	add      sb, sb, #1               ; 020F4244 019089e2
	cmp      sb, #3                   ; 020F4248 030059e3
	blt      .loc_020F41F0            ; 020F424C e7ffffba
	ldr      r0, [r8, #0x38]          ; 020F4250 380098e5
	ldr      r1, [r8, #0x68]          ; 020F4254 681098e5
	bl       Sub_020DFF58             ; 020F4258 3eafffeb
	mov      r0, r8                   ; 020F425C 0800a0e1
	bl       Sub_020F4CD0             ; 020F4260 9a0200eb
	mov      r0, r8                   ; 020F4264 0800a0e1
	bl       Sub_020F4C2C             ; 020F4268 6f0200eb
	ldr      r1, [r8, #0x78]          ; 020F426C 781098e5
	add      r0, r8, #0x88            ; 020F4270 880088e2
	str      r1, [r8, #0x70]          ; 020F4274 701088e5
	ldr      r1, [r8, #0x7c]          ; 020F4278 7c1098e5
	str      r1, [r8, #0x74]          ; 020F427C 741088e5
	bl       CacheMpu_020F28BC        ; 020F4280 8df9ffeb
	b        .loc_020F489C            ; 020F4284 840100ea
.loc_020F4288:
	ldr      r0, [r8, #0x38]          ; 020F4288 380098e5
	mov      r1, #0x33                ; 020F428C 3310a0e3
	bl       Sub_020DFF58             ; 020F4290 30afffeb
	mov      r0, r8                   ; 020F4294 0800a0e1
	bl       Sub_020F4D68             ; 020F4298 b20200eb
	ldr      r0, [pc, #0x708]         ; 020F429C 08079fe5
	str      r0, [r8, #0x34]          ; 020F42A0 340088e5
.loc_020F42A4:
	mov      r0, #3                   ; 020F42A4 0300a0e3
	bl       ScreenEffectIsIdle       ; 020F42A8 9c15feeb
	cmp      r0, #0                   ; 020F42AC 000050e3
	beq      .loc_020F4948            ; 020F42B0 a401000a
	ldr      r0, [pc, #0x708]         ; 020F42B4 08079fe5
	str      r0, [r8, #0x34]          ; 020F42B8 340088e5
.loc_020F42BC:
	mov      r0, r8                   ; 020F42BC 0800a0e1
	bl       CacheMpu_020F3F9C        ; 020F42C0 35ffffeb
	ldrsb    r2, [r8, #0x66]          ; 020F42C4 d626d8e1
	ldrsb    r1, [r8, #0x64]          ; 020F42C8 d416d8e1
	mov      r5, r0                   ; 020F42CC 0050a0e1
	cmp      r1, r2                   ; 020F42D0 020051e1
	bne      .loc_020F42E8            ; 020F42D4 0300001a
	ldrsb    r1, [r8, #0x65]          ; 020F42D8 d516d8e1
	ldrsb    r0, [r8, #0x67]          ; 020F42DC d706d8e1
	cmp      r1, r0                   ; 020F42E0 000051e1
	beq      .loc_020F4344            ; 020F42E4 1600000a
.loc_020F42E8:
	strb     r2, [r8, #0x64]          ; 020F42E8 6420c8e5
	ldrsb    r1, [r8, #0x67]          ; 020F42EC d716d8e1
	; ptr 0x02144DD8
	ldr      r0, [pc, #0x6d0]         ; 020F42F0 d0069fe5
	strb     r1, [r8, #0x65]          ; 020F42F4 6510c8e5
	ldrsb    r2, [r8, #0x64]          ; 020F42F8 d426d8e1
	add      r1, r1, r1, lsl #1       ; 020F42FC 811081e0
	add      r1, r0, r1               ; 020F4300 011080e0
	ldrsb    r1, [r2, r1]             ; 020F4304 d11092e1
	ldr      r0, [r8, #0x68]          ; 020F4308 680098e5
	cmp      r0, r1                   ; 020F430C 010050e1
	beq      .loc_020F4344            ; 020F4310 0b00000a
	str      r1, [r8, #0x68]          ; 020F4314 681088e5
	ldr      r0, [r8, #0x38]          ; 020F4318 380098e5
	add      r1, r1, #0xa             ; 020F431C 0a1081e2
	bl       Sub_020DFF58             ; 020F4320 0cafffeb
	mov      r0, r8                   ; 020F4324 0800a0e1
	bl       Sub_020F4C2C             ; 020F4328 3f0200eb
	mov      r0, r8                   ; 020F432C 0800a0e1
	bl       Sub_020F4CD0             ; 020F4330 660200eb
	mov      r0, r8                   ; 020F4334 0800a0e1
	bl       Sub_020F4D68             ; 020F4338 8a0200eb
	mov      r0, #0                   ; 020F433C 0000a0e3
	bl       SoundEffectPlay          ; 020F4340 a35ffeeb
.loc_020F4344:
	cmp      r5, #2                   ; 020F4344 020055e3
	bne      .loc_020F4368            ; 020F4348 0600001a
	str      sl, [r8, #0x2c]          ; 020F434C 2ca088e5
	sub      r1, sl, #2               ; 020F4350 02104ae2
	mov      r0, #2                   ; 020F4354 0200a0e3
	str      r1, [r8, #0x30]          ; 020F4358 301088e5
	bl       SoundEffectPlay          ; 020F435C 9c5ffeeb
	ldr      r0, [pc, #0x664]         ; 020F4360 64069fe5
	b        .loc_020F4834            ; 020F4364 320100ea
.loc_020F4368:
	cmp      r5, #1                   ; 020F4368 010055e3
	bne      .loc_020F4948            ; 020F436C 7501001a
	ldrsb    r0, [r8, #0x64]          ; 020F4370 d406d8e1
	ldrsb    r1, [r8, #0x65]          ; 020F4374 d516d8e1
	add      r0, r0, r0, lsl #1       ; 020F4378 800080e0
	add      r0, r1, r0               ; 020F437C 000081e0
	mul      r1, r0, r4               ; 020F4380 900401e0
	ldr      r0, [r8, #0x60]          ; 020F4384 600098e5
	ldr      r0, [r0, r1]             ; 020F4388 010090e7
	tst      r0, #8                   ; 020F438C 080010e3
	movne    r0, #0x7d0               ; 020F4390 7d0ea013
	strne    r0, [r8, #0x34]          ; 020F4394 34008815
	b        .loc_020F4948            ; 020F4398 6a0100ea
.loc_020F439C:
	mov      r2, #0xb                 ; 020F439C 0b20a0e3
	sub      r3, sl, #2               ; 020F43A0 02304ae2
	add      r1, r8, #0x84            ; 020F43A4 841088e2
	mov      r0, #0x80                ; 020F43A8 8000a0e3
	str      r7, [sp, #0xc0]          ; 020F43AC c0708de5
	str      sl, [sp, #0xc4]          ; 020F43B0 c4a08de5
	str      r3, [sp, #0xc8]          ; 020F43B4 c8308de5
	strb     r2, [sp, #0xcc]          ; 020F43B8 cc20cde5
	strb     r2, [sp, #0xcd]          ; 020F43BC cd20cde5
	strb     r2, [sp, #0xce]          ; 020F43C0 ce20cde5
	str      r7, [sp, #0xd0]          ; 020F43C4 d0708de5
	str      r7, [sp, #0xd4]          ; 020F43C8 d4708de5
	str      r1, [sp, #0xe4]          ; 020F43CC e4108de5
	str      r7, [sp, #0xec]          ; 020F43D0 ec708de5
	str      r0, [sp, #0xe8]          ; 020F43D4 e8008de5
	ldrsb    r0, [r8, #0x64]          ; 020F43D8 d406d8e1
	ldrsb    r1, [r8, #0x65]          ; 020F43DC d516d8e1
	ldr      r2, [r8, #0x60]          ; 020F43E0 602098e5
	add      r0, r0, r0, lsl #1       ; 020F43E4 800080e0
	add      r1, r1, r0               ; 020F43E8 001081e0
	mla      r0, r1, r4, r2           ; 020F43EC 912420e0
	ldr      r0, [r0, #8]             ; 020F43F0 080090e5
	bl       Sub_020F3B04             ; 020F43F4 c2fdffeb
	mov      r5, r0                   ; 020F43F8 0050a0e1
	ldr      r0, [r8, #0x1c]          ; 020F43FC 1c0098e5
	mov      r1, #0x24                ; 020F4400 2410a0e3
	bl       MsgGetString             ; 020F4404 18c5feeb
	str      r0, [sp, #0x1c]          ; 020F4408 1c008de5
	mov      r0, r7                   ; 020F440C 0700a0e1
	bl       MsgGetStringBank7        ; 020F4410 174800eb
	str      r0, [sp, #0x20]          ; 020F4414 20008de5
	ldrsb    r0, [r8, #0x64]          ; 020F4418 d406d8e1
	cmp      r0, #0                   ; 020F441C 000050e3
	bne      .loc_020F4434            ; 020F4420 0300001a
	ldr      r0, [r8, #0x1c]          ; 020F4424 1c0098e5
	mov      r1, #0x26                ; 020F4428 2610a0e3
	bl       MsgGetString             ; 020F442C 0ec5feeb
	str      r0, [sp, #0x20]          ; 020F4430 20008de5
.loc_020F4434:
	ldrsb    r0, [r8, #0x64]          ; 020F4434 d406d8e1
	cmp      r0, #2                   ; 020F4438 020050e3
	bne      .loc_020F4450            ; 020F443C 0300001a
	ldr      r0, [r8, #0x1c]          ; 020F4440 1c0098e5
	mov      r1, #0x25                ; 020F4444 2510a0e3
	bl       MsgGetString             ; 020F4448 07c5feeb
	str      r0, [sp, #0x20]          ; 020F444C 20008de5
.loc_020F4450:
	ldr      r0, [r8, #0x1c]          ; 020F4450 1c0098e5
	mov      r1, #0x11                ; 020F4454 1110a0e3
	bl       MsgGetString             ; 020F4458 03c5feeb
	ldr      r2, [sp, #0xe8]          ; 020F445C e8209de5
	mov      r1, #2                   ; 020F4460 0210a0e3
	orr      r2, r2, #0x10000         ; 020F4464 012882e3
	str      r2, [sp, #0xe8]          ; 020F4468 e8208de5
	str      r1, [sp, #0xd8]          ; 020F446C d8108de5
	str      r0, [sp, #0x24]          ; 020F4470 24008de5
	ldrsb    r0, [r8, #0x64]          ; 020F4474 d406d8e1
	ldrsb    r1, [r8, #0x65]          ; 020F4478 d516d8e1
	add      r0, r0, r0, lsl #1       ; 020F447C 800080e0
	add      r0, r1, r0               ; 020F4480 000081e0
	mul      r1, r0, r4               ; 020F4484 900401e0
	ldr      r0, [r8, #0x60]          ; 020F4488 600098e5
	ldr      r0, [r0, r1]             ; 020F448C 010090e7
	mov      r1, r5                   ; 020F4490 0510a0e1
	tst      r0, #4                   ; 020F4494 040010e3
	orreq    r0, r2, #0x1000          ; 020F4498 010a8203
	streq    r0, [sp, #0xe8]          ; 020F449C e8008d05
	add      r0, sp, #0xc0            ; 020F44A0 c0008de2
	add      r2, sp, #0x1c            ; 020F44A4 1c208de2
	bl       MsgWindowOpen            ; 020F44A8 8492feeb
	ldr      r0, [r8, #0x38]          ; 020F44AC 380098e5
	mov      r1, #0x32                ; 020F44B0 3210a0e3
	bl       Sub_020DFF58             ; 020F44B4 a7aeffeb
	ldr      r0, [pc, #0x4f0]         ; 020F44B8 f0049fe5
	b        .loc_020F4834            ; 020F44BC dc0000ea
.loc_020F44C0:
	bl       MsgWindowIsClosed        ; 020F44C0 a899feeb
	cmp      r0, #0                   ; 020F44C4 000050e3
	beq      .loc_020F4948            ; 020F44C8 1e01000a
	ldrsb    r0, [r8, #0x64]          ; 020F44CC d406d8e1
	ldrsb    r1, [r8, #0x65]          ; 020F44D0 d516d8e1
	ldr      r2, [r8, #0x60]          ; 020F44D4 602098e5
	add      r0, r0, r0, lsl #1       ; 020F44D8 800080e0
	add      r1, r1, r0               ; 020F44DC 001081e0
	mla      r0, r1, r4, r2           ; 020F44E0 912420e0
	ldr      r0, [r0, #8]             ; 020F44E4 080090e5
	str      r0, [r8, #0x30]          ; 020F44E8 300088e5
	ldr      r0, [r8, #0x84]          ; 020F44EC 840098e5
	cmp      r0, #2                   ; 020F44F0 020050e3
	moveq    r0, #0x3e8               ; 020F44F4 fa0fa003
	streq    r0, [r8, #0x34]          ; 020F44F8 34008805
	beq      .loc_020F4948            ; 020F44FC 1101000a
	cmp      r0, #1                   ; 020F4500 010050e3
	addeq    r0, r4, #0xba0           ; 020F4504 ba0e8402
	streq    r0, [r8, #0x34]          ; 020F4508 34008805
	beq      .loc_020F4948            ; 020F450C 0d01000a
	cmp      r0, #0                   ; 020F4510 000050e3
	moveq    r0, #3                   ; 020F4514 0300a003
	streq    r0, [r8, #0x2c]          ; 020F4518 2c008805
	rsbeq    r0, r4, #0x2340          ; 020F451C 8d0d6402
	streq    r0, [r8, #0x34]          ; 020F4520 34008805
	b        .loc_020F4948            ; 020F4524 070100ea
.loc_020F4528:
	mov      r0, sl                   ; 020F4528 0a00a0e1
	mov      r2, r7                   ; 020F452C 0720a0e1
	mov      r1, r0                   ; 020F4530 0010a0e1
	sub      r3, r2, #1               ; 020F4534 013042e2
	bl       ScreenEffectStart        ; 020F4538 ab14feeb
	sub      r0, r6, #0x14            ; 020F453C 140046e2
	b        .loc_020F4834            ; 020F4540 bb0000ea
.loc_020F4544:
	mov      r0, sl                   ; 020F4544 0a00a0e1
	bl       ScreenEffectIsIdle       ; 020F4548 f414feeb
	cmp      r0, #0                   ; 020F454C 000050e3
	beq      .loc_020F4948            ; 020F4550 fc00000a
	bl       Sub_020F2920             ; 020F4554 f1f8ffeb
	sub      r0, r6, #0xa             ; 020F4558 0a0046e2
	b        .loc_020F4834            ; 020F455C b40000ea
.loc_020F4560:
	bl       Sub_020F2944             ; 020F4560 f7f8ffeb
	cmp      r0, #0                   ; 020F4564 000050e3
	beq      .loc_020F4948            ; 020F4568 f600000a
	add      r0, r8, #0x98            ; 020F456C 980088e2
	bl       CacheMpu_020F6B2C        ; 020F4570 6d0900eb
	ldr      r0, [r8, #0x30]          ; 020F4574 300098e5
	ldr      r1, [r8, #0x20]          ; 020F4578 201098e5
	bl       Sub_020F6C00             ; 020F457C 9f0900eb
	mov      r1, r7                   ; 020F4580 0710a0e1
	mov      r2, r1                   ; 020F4584 0120a0e1
	sub      r3, r1, #1               ; 020F4588 013041e2
	mov      r0, sl                   ; 020F458C 0a00a0e1
	bl       ScreenEffectStart        ; 020F4590 9514feeb
	str      r6, [r8, #0x34]          ; 020F4594 346088e5
	b        .loc_020F4948            ; 020F4598 ea0000ea
.loc_020F459C:
	mov      r0, sl                   ; 020F459C 0a00a0e1
	bl       ScreenEffectIsIdle       ; 020F45A0 de14feeb
	cmp      r0, #0                   ; 020F45A4 000050e3
	beq      .loc_020F4948            ; 020F45A8 e600000a
	add      r0, r6, #0x46            ; 020F45AC 460086e2
	str      r0, [r8, #0x34]          ; 020F45B0 340088e5
.loc_020F45B4:
	sub      r4, sl, #2               ; 020F45B4 02404ae2
	mov      r3, #0xb                 ; 020F45B8 0b30a0e3
	mov      r2, #0xc                 ; 020F45BC 0c20a0e3
	mov      r1, #0xd                 ; 020F45C0 0d10a0e3
	add      r0, r8, #0x84            ; 020F45C4 840088e2
	str      r7, [sp, #0x74]          ; 020F45C8 74708de5
	str      sl, [sp, #0x78]          ; 020F45CC 78a08de5
	str      r4, [sp, #0x7c]          ; 020F45D0 7c408de5
	strb     r3, [sp, #0x80]          ; 020F45D4 8030cde5
	strb     r2, [sp, #0x81]          ; 020F45D8 8120cde5
	strb     r1, [sp, #0x82]          ; 020F45DC 8210cde5
	str      r7, [sp, #0x84]          ; 020F45E0 84708de5
	str      sl, [sp, #0x88]          ; 020F45E4 88a08de5
	str      sl, [sp, #0x9c]          ; 020F45E8 9ca08de5
	str      r7, [sp, #0xa0]          ; 020F45EC a0708de5
	str      r0, [sp, #0x98]          ; 020F45F0 98008de5
	ldrsb    r0, [r8, #0x64]          ; 020F45F4 d406d8e1
	cmp      r0, #2                   ; 020F45F8 020050e3
	bne      .loc_020F462C            ; 020F45FC 0a00001a
	ldr      r0, [r8, #0x1c]          ; 020F4600 1c0098e5
	mov      r1, #0x27                ; 020F4604 2710a0e3
	bl       MsgGetString             ; 020F4608 97c4feeb
	mov      r4, r0                   ; 020F460C 0040a0e1
	ldr      r0, [r8, #0x1c]          ; 020F4610 1c0098e5
	mov      r1, #0x28                ; 020F4614 2810a0e3
	bl       MsgGetString             ; 020F4618 93c4feeb
	str      r0, [sp, #0x10]          ; 020F461C 10008de5
	ldr      r0, [r8, #0x1c]          ; 020F4620 1c0098e5
	mov      r1, #0x29                ; 020F4624 2910a0e3
	b        .loc_020F465C            ; 020F4628 0b0000ea
.loc_020F462C:
	cmp      r0, #0                   ; 020F462C 000050e3
	bne      .loc_020F4664            ; 020F4630 0b00001a
	ldr      r0, [r8, #0x1c]          ; 020F4634 1c0098e5
	mov      r1, #0x2a                ; 020F4638 2a10a0e3
	bl       MsgGetString             ; 020F463C 8ac4feeb
	mov      r4, r0                   ; 020F4640 0040a0e1
	ldr      r0, [r8, #0x1c]          ; 020F4644 1c0098e5
	mov      r1, #0x2b                ; 020F4648 2b10a0e3
	bl       MsgGetString             ; 020F464C 86c4feeb
	str      r0, [sp, #0x10]          ; 020F4650 10008de5
	ldr      r0, [r8, #0x1c]          ; 020F4654 1c0098e5
	mov      r1, #0x2c                ; 020F4658 2c10a0e3
.loc_020F465C:
	bl       MsgGetString             ; 020F465C 82c4feeb
	b        .loc_020F4684            ; 020F4660 070000ea
.loc_020F4664:
	mov      r0, r7                   ; 020F4664 0700a0e1
	bl       MsgGetStringBank7        ; 020F4668 814700eb
	mov      r4, r0                   ; 020F466C 0040a0e1
	mov      r0, r7                   ; 020F4670 0700a0e1
	bl       MsgGetStringBank7        ; 020F4674 7e4700eb
	str      r0, [sp, #0x10]          ; 020F4678 10008de5
	mov      r0, r7                   ; 020F467C 0700a0e1
	bl       MsgGetStringBank7        ; 020F4680 7b4700eb
.loc_020F4684:
	str      r0, [sp, #0x14]          ; 020F4684 14008de5
	ldr      r1, [sp, #0x9c]          ; 020F4688 9c109de5
	add      r0, sp, #0x74            ; 020F468C 74008de2
	orr      r3, r1, #0x10000         ; 020F4690 013881e3
	add      r2, sp, #0x10            ; 020F4694 10208de2
	mov      r1, r4                   ; 020F4698 0410a0e1
	str      r3, [sp, #0x9c]          ; 020F469C 9c308de5
	str      sl, [sp, #0x8c]          ; 020F46A0 8ca08de5
	bl       MsgWindowOpen            ; 020F46A4 0592feeb
	mov      r0, #0xc80               ; 020F46A8 320da0e3
	b        .loc_020F4834            ; 020F46AC 600000ea
.loc_020F46B0:
	bl       MsgWindowIsClosed        ; 020F46B0 2c99feeb
	cmp      r0, #0                   ; 020F46B4 000050e3
	beq      .loc_020F4948            ; 020F46B8 a200000a
	ldr      r0, [r8, #0x84]          ; 020F46BC 840098e5
	cmp      r0, #0                   ; 020F46C0 000050e3
	bne      .loc_020F46FC            ; 020F46C4 0c00001a
	ldr      r1, [r8, #0x20]          ; 020F46C8 201098e5
	ldrsh    r0, [r1, #0x4e]          ; 020F46CC fe04d1e1
	cmp      r0, #0                   ; 020F46D0 000050e3
	ldrshlt  r0, [r1, #0x50]          ; 020F46D4 f005d1b1
	cmplt    r0, #0                   ; 020F46D8 000050b3
	bge      .loc_020F46EC            ; 020F46DC 020000aa
	ldr      r0, [r8, #0x28]          ; 020F46E0 280098e5
	tst      r0, #2                   ; 020F46E4 020010e3
	beq      .loc_020F46F4            ; 020F46E8 0100000a
.loc_020F46EC:
	mov      r0, #0xfa0               ; 020F46EC fa0ea0e3
	b        .loc_020F4834            ; 020F46F0 4f0000ea
.loc_020F46F4:
	mov      r0, #0x1f40              ; 020F46F4 7d0da0e3
	b        .loc_020F4834            ; 020F46F8 4d0000ea
.loc_020F46FC:
	str      r5, [r8, #0x34]          ; 020F46FC 345088e5
	b        .loc_020F4948            ; 020F4700 900000ea
.loc_020F4704:
	sub      r4, sl, #2               ; 020F4704 02404ae2
	mov      r3, #0xb                 ; 020F4708 0b30a0e3
	mov      r2, #0xc                 ; 020F470C 0c20a0e3
	mov      r1, #0xd                 ; 020F4710 0d10a0e3
	add      r0, r8, #0x84            ; 020F4714 840088e2
	str      r7, [sp, #0x28]          ; 020F4718 28708de5
	str      sl, [sp, #0x2c]          ; 020F471C 2ca08de5
	str      r4, [sp, #0x30]          ; 020F4720 30408de5
	strb     r3, [sp, #0x34]          ; 020F4724 3430cde5
	strb     r2, [sp, #0x35]          ; 020F4728 3520cde5
	strb     r1, [sp, #0x36]          ; 020F472C 3610cde5
	str      r7, [sp, #0x38]          ; 020F4730 38708de5
	str      sl, [sp, #0x3c]          ; 020F4734 3ca08de5
	str      sl, [sp, #0x50]          ; 020F4738 50a08de5
	str      r7, [sp, #0x54]          ; 020F473C 54708de5
	str      r0, [sp, #0x4c]          ; 020F4740 4c008de5
	ldrsb    r0, [r8, #0x64]          ; 020F4744 d406d8e1
	cmp      r0, #2                   ; 020F4748 020050e3
	bne      .loc_020F477C            ; 020F474C 0a00001a
	ldr      r0, [r8, #0x1c]          ; 020F4750 1c0098e5
	mov      r1, #0x2d                ; 020F4754 2d10a0e3
	bl       MsgGetString             ; 020F4758 43c4feeb
	mov      r4, r0                   ; 020F475C 0040a0e1
	ldr      r0, [r8, #0x1c]          ; 020F4760 1c0098e5
	mov      r1, #0x2e                ; 020F4764 2e10a0e3
	bl       MsgGetString             ; 020F4768 3fc4feeb
	str      r0, [sp, #4]             ; 020F476C 04008de5
	ldr      r0, [r8, #0x1c]          ; 020F4770 1c0098e5
	mov      r1, #0x2f                ; 020F4774 2f10a0e3
	b        .loc_020F47AC            ; 020F4778 0b0000ea
.loc_020F477C:
	cmp      r0, #0                   ; 020F477C 000050e3
	bne      .loc_020F47B4            ; 020F4780 0b00001a
	ldr      r0, [r8, #0x1c]          ; 020F4784 1c0098e5
	mov      r1, #0x30                ; 020F4788 3010a0e3
	bl       MsgGetString             ; 020F478C 36c4feeb
	mov      r4, r0                   ; 020F4790 0040a0e1
	ldr      r0, [r8, #0x1c]          ; 020F4794 1c0098e5
	mov      r1, #0x31                ; 020F4798 3110a0e3
	bl       MsgGetString             ; 020F479C 32c4feeb
	str      r0, [sp, #4]             ; 020F47A0 04008de5
	ldr      r0, [r8, #0x1c]          ; 020F47A4 1c0098e5
	mov      r1, #0x32                ; 020F47A8 3210a0e3
.loc_020F47AC:
	bl       MsgGetString             ; 020F47AC 2ec4feeb
	b        .loc_020F47D4            ; 020F47B0 070000ea
.loc_020F47B4:
	mov      r0, r7                   ; 020F47B4 0700a0e1
	bl       MsgGetStringBank7        ; 020F47B8 2d4700eb
	mov      r4, r0                   ; 020F47BC 0040a0e1
	mov      r0, r7                   ; 020F47C0 0700a0e1
	bl       MsgGetStringBank7        ; 020F47C4 2a4700eb
	str      r0, [sp, #4]             ; 020F47C8 04008de5
	mov      r0, r7                   ; 020F47CC 0700a0e1
	bl       MsgGetStringBank7        ; 020F47D0 274700eb
.loc_020F47D4:
	str      r0, [sp, #8]             ; 020F47D4 08008de5
	ldr      r1, [sp, #0x50]          ; 020F47D8 50109de5
	add      r0, sp, #0x28            ; 020F47DC 28008de2
	orr      r3, r1, #0x10000         ; 020F47E0 013881e3
	add      r2, sp, #4               ; 020F47E4 04208de2
	mov      r1, r4                   ; 020F47E8 0410a0e1
	str      r3, [sp, #0x50]          ; 020F47EC 50308de5
	str      sl, [sp, #0x40]          ; 020F47F0 40a08de5
	bl       MsgWindowOpen            ; 020F47F4 b191feeb
	ldr      r0, [pc, #0x1d0]         ; 020F47F8 d0019fe5
	b        .loc_020F4834            ; 020F47FC 0c0000ea
.loc_020F4800:
	bl       MsgWindowIsClosed        ; 020F4800 d898feeb
	cmp      r0, #0                   ; 020F4804 000050e3
	beq      .loc_020F4948            ; 020F4808 4e00000a
	ldr      r0, [r8, #0x84]          ; 020F480C 840098e5
	cmp      r0, #0                   ; 020F4810 000050e3
	strne    r5, [r8, #0x34]          ; 020F4814 34508815
	bne      .loc_020F4948            ; 020F4818 4a00001a
	ldr      r0, [r8, #0x20]          ; 020F481C 200098e5
	mvn      r2, #0                   ; 020F4820 0020e0e3
	strh     r2, [r0, #0x4e]          ; 020F4824 be24c0e1
	ldr      r1, [r8, #0x20]          ; 020F4828 201098e5
	mov      r0, #0x1f40              ; 020F482C 7d0da0e3
	strh     r2, [r1, #0x50]          ; 020F4830 b025c1e1
.loc_020F4834:
	str      r0, [r8, #0x34]          ; 020F4834 340088e5
	b        .loc_020F4948            ; 020F4838 420000ea
.loc_020F483C:
	mov      r0, sl                   ; 020F483C 0a00a0e1
	mov      r2, r7                   ; 020F4840 0720a0e1
	mov      r1, r0                   ; 020F4844 0010a0e1
	sub      r3, r2, #1               ; 020F4848 013042e2
	bl       ScreenEffectStart        ; 020F484C e613feeb
	add      r0, r5, #0xa             ; 020F4850 0a0085e2
	b        .loc_020F4834            ; 020F4854 f6ffffea
.loc_020F4858:
	mov      r0, sl                   ; 020F4858 0a00a0e1
	bl       ScreenEffectIsIdle       ; 020F485C 2f14feeb
	cmp      r0, #0                   ; 020F4860 000050e3
	beq      .loc_020F4948            ; 020F4864 3700000a
	bl       Sub_020F6BC0             ; 020F4868 d40800eb
	add      r0, r5, #0x14            ; 020F486C 140085e2
	b        .loc_020F4834            ; 020F4870 efffffea
.loc_020F4874:
	bl       Sub_020F6BE4             ; 020F4874 da0800eb
	cmp      r0, #0                   ; 020F4878 000050e3
	beq      .loc_020F4948            ; 020F487C 3100000a
	add      r0, r8, #0x88            ; 020F4880 880088e2
	bl       CacheMpu_020F28BC        ; 020F4884 0cf8ffeb
	mov      r1, r7                   ; 020F4888 0710a0e1
	mov      r2, r1                   ; 020F488C 0120a0e1
	sub      r3, r1, #1               ; 020F4890 013041e2
	mov      r0, sl                   ; 020F4894 0a00a0e1
	bl       ScreenEffectStart        ; 020F4898 d313feeb
.loc_020F489C:
	mov      r0, #0x3e8               ; 020F489C fa0fa0e3
	b        .loc_020F4834            ; 020F48A0 e3ffffea
.loc_020F48A4:
	ldrsb    r0, [r8, #0x64]          ; 020F48A4 d406d8e1
	ldrsb    r1, [r8, #0x65]          ; 020F48A8 d516d8e1
	ldr      r2, [r8, #0x60]          ; 020F48AC 602098e5
	add      r0, r0, r0, lsl #1       ; 020F48B0 800080e0
	add      r1, r1, r0               ; 020F48B4 001081e0
	mla      r0, r1, r4, r2           ; 020F48B8 912420e0
	ldr      r1, [r0, #8]             ; 020F48BC 081090e5
	mov      r0, #2                   ; 020F48C0 0200a0e3
	str      r1, [r8, #0x30]          ; 020F48C4 301088e5
	str      r0, [r8, #0x2c]          ; 020F48C8 2c0088e5
	rsb      r0, r4, #0x2340          ; 020F48CC 8d0d64e2
	b        .loc_020F4834            ; 020F48D0 d7ffffea
.loc_020F48D4:
	ldr      r0, [r8, #0x28]          ; 020F48D4 280098e5
	tst      r0, #1                   ; 020F48D8 010010e3
	beq      .loc_020F4948            ; 020F48DC 1900000a
	ldr      r0, [r8, #0x38]          ; 020F48E0 380098e5
	bl       Sub_020DFFD8             ; 020F48E4 bbadffeb
	mvn      r0, #0                   ; 020F48E8 0000e0e3
	str      r0, [r8, #0x38]          ; 020F48EC 380088e5
	bl       Sub_020F2908             ; 020F48F0 04f8ffeb
	cmp      r0, #0                   ; 020F48F4 000050e3
	beq      .loc_020F4900            ; 020F48F8 0000000a
	bl       Sub_020F2920             ; 020F48FC 07f8ffeb
.loc_020F4900:
	bl       Sub_020F6BA8             ; 020F4900 a80800eb
	cmp      r0, #0                   ; 020F4904 000050e3
	beq      .loc_020F4910            ; 020F4908 0000000a
	bl       Sub_020F6BC0             ; 020F490C ab0800eb
.loc_020F4910:
	ldr      r0, [pc, #0xa0]          ; 020F4910 a0009fe5
	b        .loc_020F4834            ; 020F4914 c6ffffea
.loc_020F4918:
	bl       Sub_020F2944             ; 020F4918 09f8ffeb
	cmp      r0, #0                   ; 020F491C 000050e3
	beq      .loc_020F4948            ; 020F4920 0800000a
	bl       Sub_020F6BE4             ; 020F4924 ae0800eb
	cmp      r0, #0                   ; 020F4928 000050e3
	beq      .loc_020F4948            ; 020F492C 0500000a
	mov      r0, r8                   ; 020F4930 0800a0e1
	bl       Sub_020F4BA4             ; 020F4934 9a0000eb
	mov      r0, r8                   ; 020F4938 0800a0e1
	bl       Sub_020F4FBC             ; 020F493C 9e0100eb
	mov      r0, r8                   ; 020F4940 0800a0e1
	bl       TaskDelete               ; 020F4944 f311feeb
.loc_020F4948:
	ldr      r0, [r8, #0x6c]          ; 020F4948 6c0098e5
	cmp      r0, #0                   ; 020F494C 000050e3
	addeq    sp, sp, #0x10c           ; 020F4950 43df8d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F4954 f08fbd08
	mov      r4, #0x1000              ; 020F4958 014aa0e3
	rsb      r4, r4, #0               ; 020F495C 004064e2
	ldr      r0, [r8, #0x70]          ; 020F4960 700098e5
	ldr      r1, [r8, #0x78]          ; 020F4964 781098e5
	mov      r2, r4                   ; 020F4968 0420a0e1
	bl       Sub_02079BE8             ; 020F496C 9d14feeb
	str      r0, [r8, #0x70]          ; 020F4970 700088e5
	ldr      r0, [r8, #0x74]          ; 020F4974 740098e5
	ldr      r1, [r8, #0x7c]          ; 020F4978 7c1098e5
	mov      r2, r4                   ; 020F497C 0420a0e1
	bl       Sub_02079BE8             ; 020F4980 9814feeb
	mov      r2, r0                   ; 020F4984 0020a0e1
	str      r2, [r8, #0x74]          ; 020F4988 742088e5
	ldr      r1, [r8, #0x70]          ; 020F498C 701098e5
	ldr      r0, [r8, #0x6c]          ; 020F4990 6c0098e5
	asr      r1, r1, #0xc             ; 020F4994 4116a0e1
	asr      r2, r2, #0xc             ; 020F4998 4226a0e1
	bl       Sub_0208D814             ; 020F499C 9c63feeb
	add      sp, sp, #0x10c           ; 020F49A0 43df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F49A4 f08fbde8
	.word    0x00000BD6          ; 020F49A8
	.word    0x000003F2          ; 020F49AC
	.word    0x00000834          ; 020F49B0
	.word    0x00001388          ; 020F49B4
	.word    0x0000238C          ; 020F49B8
	.word    0x02144DE4          ; 020F49BC
	.word    0x02144EE4          ; 020F49C0
	.word    0x0000044C          ; 020F49C4
	.word    0x02144DD8          ; 020F49C8
	.word    0x00002328          ; 020F49CC
	.word    0x00001004          ; 020F49D0


Sub_020F49D4::
; Leaf function (calls nothing)
; arm at 0x020F49D4, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020F49D4 08009fe5
	mov      r1, #0                   ; 020F49D8 0010a0e3
	str      r1, [r0]                 ; 020F49DC 001080e5
	bx       lr                       ; 020F49E0 1eff2fe1
	.word    0x0223B57C          ; 020F49E4


Sub_020F49E8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F49E8, 0x1BC bytes
; calls: ObjCreate, Sub_0207F5D8, Sub_0208D780
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F49E8 f04f2de9
	sub      sp, sp, #0x74            ; 020F49EC 74d04de2
	mov      r6, #0                   ; 020F49F0 0060a0e3
	mov      sl, r0                   ; 020F49F4 00a0a0e1
	mov      r1, #1                   ; 020F49F8 0110a0e3
	mov      r4, #2                   ; 020F49FC 0240a0e3
	mov      r2, #0xa                 ; 020F4A00 0a20a0e3
	mov      r0, #0xb                 ; 020F4A04 0b00a0e3
	str      r1, [sl, #0x88]          ; 020F4A08 88108ae5
	str      r4, [sl, #0x8c]          ; 020F4A0C 8c408ae5
	strb     r2, [sl, #0x90]          ; 020F4A10 9020cae5
	strb     r2, [sl, #0xa0]          ; 020F4A14 a020cae5
	strb     r0, [sl, #0x91]          ; 020F4A18 9100cae5
	strb     r0, [sl, #0xa1]          ; 020F4A1C a100cae5
	strb     r6, [sl, #0x92]          ; 020F4A20 9260cae5
	strb     r4, [sl, #0x93]          ; 020F4A24 9340cae5
	strb     r6, [sl, #0x94]          ; 020F4A28 9460cae5
	strh     r1, [sl, #0x96]          ; 020F4A2C b619cae1
	str      r1, [sl, #0x98]          ; 020F4A30 98108ae5
	str      r1, [sl, #0x9c]          ; 020F4A34 9c108ae5
	strb     r1, [sl, #0xa2]          ; 020F4A38 a210cae5
	strb     r6, [sl, #0xa3]          ; 020F4A3C a360cae5
	strh     r1, [sl, #0xa4]          ; 020F4A40 b41acae1
	mov      r0, #0x41                ; 020F4A44 4100a0e3
	str      r0, [sp, #0x2c]          ; 020F4A48 2c008de5
	add      r5, sp, #0x2c            ; 020F4A4C 2c508de2
	mov      r2, r6                   ; 020F4A50 0620a0e1
	mov      r3, r6                   ; 020F4A54 0630a0e1
	str      r6, [sp, #0x30]          ; 020F4A58 30608de5
	str      r6, [sp, #0x34]          ; 020F4A5C 34608de5
	strb     r1, [sp, #0x45]          ; 020F4A60 4510cde5
	mov      r0, #0x1b                ; 020F4A64 1b00a0e3
	str      r5, [sp]                 ; 020F4A68 00508de5
	bl       ObjCreate                ; 020F4A6C ce3ffeeb
	str      r0, [sl, #0x80]          ; 020F4A70 80008ae5
	mov      r2, #0x65                ; 020F4A74 6520a0e3
	mov      r1, #5                   ; 020F4A78 0510a0e3
	mov      r0, #3                   ; 020F4A7C 0300a0e3
	strb     r4, [sp, #0x68]          ; 020F4A80 6840cde5
	str      r6, [sp, #4]             ; 020F4A84 04608de5
	str      r2, [sp, #0x50]          ; 020F4A88 50208de5
	str      r6, [sp, #0x54]          ; 020F4A8C 54608de5
	str      r6, [sp, #0x58]          ; 020F4A90 58608de5
	str      r1, [sp, #0x60]          ; 020F4A94 60108de5
	strb     r0, [sp, #0x69]          ; 020F4A98 6900cde5
	add      fp, sp, #0x50            ; 020F4A9C 50b08de2
	mov      r4, r6                   ; 020F4AA0 0640a0e1
.loc_020F4AA4:
	ldr      r0, [sp, #4]             ; 020F4AA4 04009de5
	mov      r1, #0x54                ; 020F4AA8 5410a0e3
	mul      r1, r0, r1               ; 020F4AAC 900101e0
	mov      r5, #0                   ; 020F4AB0 0050a0e3
	add      r8, r0, r0, lsl #1       ; 020F4AB4 808080e0
	add      sb, r1, #0x2c            ; 020F4AB8 2c9081e2
.loc_020F4ABC:
	ldr      r2, [sl, #0x60]          ; 020F4ABC 60209ae5
	add      r1, r5, r8               ; 020F4AC0 081085e0
	mov      r0, #0x18                ; 020F4AC4 1800a0e3
	mla      r7, r1, r0, r2           ; 020F4AC8 912027e0
	ldr      r0, [r7, #0xc]           ; 020F4ACC 0c0097e5
	cmp      r0, #0                   ; 020F4AD0 000050e3
	ble      .loc_020F4B30            ; 020F4AD4 150000da
	mov      r0, #0x30                ; 020F4AD8 3000a0e3
	mul      r0, r5, r0               ; 020F4ADC 950000e0
	add      r0, r0, #0x3c            ; 020F4AE0 3c0080e2
	str      sb, [sp, #0x54]          ; 020F4AE4 54908de5
	str      r0, [sp, #0x58]          ; 020F4AE8 58008de5
	str      fp, [sp]                 ; 020F4AEC 00b08de5
	ldr      r0, [r7, #0xc]           ; 020F4AF0 0c0097e5
	mov      r1, r4                   ; 020F4AF4 0410a0e1
	mov      r2, r4                   ; 020F4AF8 0420a0e1
	and      r3, r6, #0xff            ; 020F4AFC ff3006e2
	bl       ObjCreate                ; 020F4B00 a93ffeeb
	str      r0, [r7, #4]             ; 020F4B04 040087e5
	ldr      r0, [r7]                 ; 020F4B08 000097e5
	tst      r0, #2                   ; 020F4B0C 020010e3
	bne      .loc_020F4B2C            ; 020F4B10 0500001a
	lsl      r0, r6, #4               ; 020F4B14 0602a0e1
	add      r1, r0, #0x100           ; 020F4B18 011c80e2
	ldr      r3, [pc, #0x7c]          ; 020F4B1C 7c309fe5
	mov      r0, r4                   ; 020F4B20 0400a0e1
	mov      r2, #0x20                ; 020F4B24 2020a0e3
	bl       Sub_0207F5D8             ; 020F4B28 aa2afeeb
.loc_020F4B2C:
	add      r6, r6, #2               ; 020F4B2C 026086e2
.loc_020F4B30:
	add      r5, r5, #1               ; 020F4B30 015085e2
	cmp      r5, #3                   ; 020F4B34 030055e3
	blt      .loc_020F4ABC            ; 020F4B38 dfffffba
	ldr      r0, [sp, #4]             ; 020F4B3C 04009de5
	add      r0, r0, #1               ; 020F4B40 010080e2
	str      r0, [sp, #4]             ; 020F4B44 04008de5
	cmp      r0, #3                   ; 020F4B48 030050e3
	blt      .loc_020F4AA4            ; 020F4B4C d4ffffba
	mov      r4, #8                   ; 020F4B50 0840a0e3
	mov      r6, #0                   ; 020F4B54 0060a0e3
	mov      r5, #2                   ; 020F4B58 0250a0e3
	sub      r3, r4, #0x104           ; 020F4B5C 413f44e2
	sub      r2, r4, #0xc4            ; 020F4B60 c42044e2
	mov      r1, #0xf                 ; 020F4B64 0f10a0e3
	add      r0, sp, #8               ; 020F4B68 08008de2
	str      r6, [sp, #8]             ; 020F4B6C 08608de5
	str      r6, [sp, #0xc]           ; 020F4B70 0c608de5
	str      r5, [sp, #0x10]          ; 020F4B74 10508de5
	str      r4, [sp, #0x14]          ; 020F4B78 14408de5
	str      r3, [sp, #0x18]          ; 020F4B7C 18308de5
	str      r2, [sp, #0x1c]          ; 020F4B80 1c208de5
	str      r6, [sp, #0x20]          ; 020F4B84 20608de5
	str      r5, [sp, #0x24]          ; 020F4B88 24508de5
	str      r1, [sp, #0x28]          ; 020F4B8C 28108de5
	bl       Sub_0208D780             ; 020F4B90 fa62feeb
	str      r0, [sl, #0x6c]          ; 020F4B94 6c008ae5
	add      sp, sp, #0x74            ; 020F4B98 74d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F4B9C f08fbde8
	.word    0x00002208          ; 020F4BA0


Sub_020F4BA4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F4BA4, 0x88 bytes
; calls: ObjDestroy, Sub_0208D7D4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020F4BA4 f0472de9
	mov      r8, r0                   ; 020F4BA8 0080a0e1
	ldr      r0, [r8, #0x80]          ; 020F4BAC 800098e5
	mvn      r4, #0                   ; 020F4BB0 0040e0e3
	cmp      r0, r4                   ; 020F4BB4 040050e1
	beq      .loc_020F4BC4            ; 020F4BB8 0100000a
	bl       ObjDestroy               ; 020F4BBC 7840feeb
	str      r4, [r8, #0x80]          ; 020F4BC0 804088e5
.loc_020F4BC4:
	ldr      r0, [r8, #0x6c]          ; 020F4BC4 6c0098e5
	cmp      r0, #0                   ; 020F4BC8 000050e3
	beq      .loc_020F4BDC            ; 020F4BCC 0200000a
	bl       Sub_0208D7D4             ; 020F4BD0 ff62feeb
	mov      r0, #0                   ; 020F4BD4 0000a0e3
	str      r0, [r8, #0x6c]          ; 020F4BD8 6c0088e5
.loc_020F4BDC:
	mov      r5, #0                   ; 020F4BDC 0050a0e3
	mov      r4, r5                   ; 020F4BE0 0540a0e1
	mov      sb, #0x18                ; 020F4BE4 1890a0e3
	mvn      sl, #0                   ; 020F4BE8 00a0e0e3
.loc_020F4BEC:
	mov      r6, r4                   ; 020F4BEC 0460a0e1
	add      r7, r5, r5, lsl #1       ; 020F4BF0 857085e0
.loc_020F4BF4:
	ldr      r0, [r8, #0x60]          ; 020F4BF4 600098e5
	add      r1, r6, r7               ; 020F4BF8 071086e0
	mla      r0, r1, sb, r0           ; 020F4BFC 910920e0
	ldr      r0, [r0, #4]             ; 020F4C00 040090e5
	cmp      r0, sl                   ; 020F4C04 0a0050e1
	beq      .loc_020F4C10            ; 020F4C08 0000000a
	bl       ObjDestroy               ; 020F4C0C 6440feeb
.loc_020F4C10:
	add      r6, r6, #1               ; 020F4C10 016086e2
	cmp      r6, #3                   ; 020F4C14 030056e3
	blt      .loc_020F4BF4            ; 020F4C18 f5ffffba
	add      r5, r5, #1               ; 020F4C1C 015085e2
	cmp      r5, #3                   ; 020F4C20 030055e3
	blt      .loc_020F4BEC            ; 020F4C24 f0ffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020F4C28 f087bde8


Sub_020F4C2C::
; Uses multiply instructions
; arm at 0x020F4C2C, 0xA4 bytes
; calls: MsgGetString, Sub_0208D950, Sub_0208D870, Sub_020DFF58, Sub_020E0180
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F4C2C 38402de9
	mov      r4, r0                   ; 020F4C30 0040a0e1
	ldrsb    r1, [r4, #0x64]          ; 020F4C34 d416d4e1
	ldrsb    r2, [r4, #0x65]          ; 020F4C38 d526d4e1
	mov      r0, #0x18                ; 020F4C3C 1800a0e3
	add      r1, r1, r1, lsl #1       ; 020F4C40 811081e0
	add      r1, r2, r1               ; 020F4C44 011082e0
	mul      r2, r1, r0               ; 020F4C48 910002e0
	ldr      r3, [r4, #0x60]          ; 020F4C4C 603094e5
	ldr      r1, [r3, r2]             ; 020F4C50 021093e7
	add      r2, r3, r2               ; 020F4C54 022083e0
	tst      r1, #2                   ; 020F4C58 020011e3
	ldr      r1, [r2, #8]             ; 020F4C5C 081092e5
	subeq    r1, r0, #0x19            ; 020F4C60 19104002
	cmn      r1, #1                   ; 020F4C64 010071e3
	bne      .loc_020F4C88            ; 020F4C68 0600001a
	ldr      r0, [r4, #0x1c]          ; 020F4C6C 1c0094e5
	mov      r1, #0x23                ; 020F4C70 2310a0e3
	bl       MsgGetString             ; 020F4C74 fcc2feeb
	mov      r1, r0                   ; 020F4C78 0010a0e1
	ldr      r0, [r4, #0x6c]          ; 020F4C7C 6c0094e5
	bl       Sub_0208D950             ; 020F4C80 3263feeb
	b        .loc_020F4C90            ; 020F4C84 010000ea
.loc_020F4C88:
	ldr      r0, [r4, #0x6c]          ; 020F4C88 6c0094e5
	bl       Sub_0208D870             ; 020F4C8C f762feeb
.loc_020F4C90:
	ldr      r1, [r4, #0x68]          ; 020F4C90 681094e5
	ldr      r0, [r4, #0x38]          ; 020F4C94 380094e5
	add      r1, r1, #0x14            ; 020F4C98 141081e2
	bl       Sub_020DFF58             ; 020F4C9C adacffeb
	ldr      r0, [r4, #0x38]          ; 020F4CA0 380094e5
	mov      r1, #0                   ; 020F4CA4 0010a0e3
	bl       Sub_020E0180             ; 020F4CA8 34adffeb
	mov      r5, r0                   ; 020F4CAC 0050a0e1
	ldr      r0, [r4, #0x38]          ; 020F4CB0 380094e5
	mov      r1, #1                   ; 020F4CB4 0110a0e3
	bl       Sub_020E0180             ; 020F4CB8 30adffeb
	lsl      r1, r5, #0xc             ; 020F4CBC 0516a0e1
	lsl      r0, r0, #0xc             ; 020F4CC0 0006a0e1
	str      r1, [r4, #0x78]          ; 020F4CC4 781084e5
	str      r0, [r4, #0x7c]          ; 020F4CC8 7c0084e5
	pop      {r3, r4, r5, pc}         ; 020F4CCC 3880bde8


Sub_020F4CD0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F4CD0, 0x98 bytes
; calls: ObjGetAnim, ObjSetAnim
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F4CD0 f84f2de9
	mov      r5, #0                   ; 020F4CD4 0050a0e3
	mov      sl, r0                   ; 020F4CD8 00a0a0e1
	mov      fp, r5                   ; 020F4CDC 05b0a0e1
.loc_020F4CE0:
	mov      r6, #0                   ; 020F4CE0 0060a0e3
	add      sb, r5, r5, lsl #1       ; 020F4CE4 859085e0
	mvn      r4, #0                   ; 020F4CE8 0040e0e3
.loc_020F4CEC:
	ldr      r2, [sl, #0x60]          ; 020F4CEC 60209ae5
	add      r1, r6, sb               ; 020F4CF0 091086e0
	mov      r0, #0x18                ; 020F4CF4 1800a0e3
	mla      r8, r1, r0, r2           ; 020F4CF8 912028e0
	ldr      r0, [r8, #4]             ; 020F4CFC 040098e5
	cmp      r0, r4                   ; 020F4D00 040050e1
	beq      .loc_020F4D4C            ; 020F4D04 1000000a
	ldrsb    r1, [sl, #0x64]          ; 020F4D08 d416dae1
	cmp      r5, r1                   ; 020F4D0C 010055e1
	ldrsbeq  r1, [sl, #0x65]          ; 020F4D10 d516da01
	cmpeq    r6, r1                   ; 020F4D14 01005601
	moveq    r7, fp                   ; 020F4D18 0b70a001
	ldr      r1, [r8]                 ; 020F4D1C 001098e5
	movne    r7, #5                   ; 020F4D20 0570a013
	tst      r1, #2                   ; 020F4D24 020011e3
	moveq    r7, #5                   ; 020F4D28 0570a003
	tst      r1, #8                   ; 020F4D2C 080011e3
	moveq    r7, #5                   ; 020F4D30 0570a003
	bl       ObjGetAnim               ; 020F4D34 8340feeb
	cmp      r7, r0                   ; 020F4D38 000057e1
	beq      .loc_020F4D4C            ; 020F4D3C 0200000a
	ldr      r0, [r8, #4]             ; 020F4D40 040098e5
	mov      r1, r7                   ; 020F4D44 0710a0e1
	bl       ObjSetAnim               ; 020F4D48 6c40feeb
.loc_020F4D4C:
	add      r6, r6, #1               ; 020F4D4C 016086e2
	cmp      r6, #3                   ; 020F4D50 030056e3
	blt      .loc_020F4CEC            ; 020F4D54 e4ffffba
	add      r5, r5, #1               ; 020F4D58 015085e2
	cmp      r5, #3                   ; 020F4D5C 030055e3
	blt      .loc_020F4CE0            ; 020F4D60 deffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F4D64 f88fbde8


Sub_020F4D68::
; Uses multiply instructions
; arm at 0x020F4D68, 0x68 bytes
; calls: Sub_020F2908, Sub_020F2960
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020F4D68 10402de9
	mov      r4, r0                   ; 020F4D6C 0040a0e1
	bl       Sub_020F2908             ; 020F4D70 e4f6ffeb
	cmp      r0, #0                   ; 020F4D74 000050e3
	popeq    {r4, pc}                 ; 020F4D78 1080bd08
	ldrsb    r0, [r4, #0x64]          ; 020F4D7C d406d4e1
	ldrsb    r1, [r4, #0x65]          ; 020F4D80 d516d4e1
	mvn      r3, #0                   ; 020F4D84 0030e0e3
	add      r0, r0, r0, lsl #1       ; 020F4D88 800080e0
	add      r1, r1, r0               ; 020F4D8C 001081e0
	mov      r0, #0x18                ; 020F4D90 1800a0e3
	mul      r2, r1, r0               ; 020F4D94 910002e0
	ldr      r1, [r4, #0x60]          ; 020F4D98 601094e5
	mov      r0, r3                   ; 020F4D9C 0300a0e1
	adds     r2, r1, r2               ; 020F4DA0 022091e0
	beq      .loc_020F4DC4            ; 020F4DA4 0600000a
	ldr      r1, [r2, #0x14]          ; 020F4DA8 141092e5
	ldr      r0, [r2, #8]             ; 020F4DAC 080092e5
	cmp      r1, #0                   ; 020F4DB0 000051e3
	ldr      r1, [r2]                 ; 020F4DB4 001092e5
	moveq    r0, r3                   ; 020F4DB8 0300a001
	tst      r1, #2                   ; 020F4DBC 020011e3
	mvneq    r0, #0                   ; 020F4DC0 0000e003
.loc_020F4DC4:
	ldr      r1, [r2, #0x14]          ; 020F4DC4 141092e5
	bl       Sub_020F2960             ; 020F4DC8 e4f6ffeb
	pop      {r4, pc}                 ; 020F4DCC 1080bde8


Sub_020F4DD0::
; General logic (not yet identified)
; arm at 0x020F4DD0, 0x140 bytes
; calls: SpeciesGetInfo
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F4DD0 f8402de9
	mov      r4, r3                   ; 020F4DD4 0340a0e1
	ldr      r3, [r4]                 ; 020F4DD8 003094e5
	movs     r6, r1                   ; 020F4DDC 0160b0e1
	orr      r1, r3, #1               ; 020F4DE0 011083e3
	mov      r7, r0                   ; 020F4DE4 0070a0e1
	mov      r5, r2                   ; 020F4DE8 0250a0e1
	str      r1, [r4]                 ; 020F4DEC 001084e5
	bne      .loc_020F4E08            ; 020F4DF0 0400001a
	add      r0, r7, r5, lsl #2       ; 020F4DF4 050187e0
	ldrsh    r2, [r0, #0x3c]          ; 020F4DF8 fc23d0e1
	add      r1, r7, #0x3c            ; 020F4DFC 3c1087e2
	add      r0, r7, #0x44            ; 020F4E00 440087e2
	b        .loc_020F4E3C            ; 020F4E04 0c0000ea
.loc_020F4E08:
	cmp      r6, #1                   ; 020F4E08 010056e3
	bne      .loc_020F4E24            ; 020F4E0C 0400001a
	ldr      r1, [r7, #0x24]          ; 020F4E10 241097e5
	mov      r0, #0                   ; 020F4E14 0000a0e3
	str      r1, [r4, #8]             ; 020F4E18 081084e5
	str      r0, [r4, #0x10]          ; 020F4E1C 100084e5
	b        .loc_020F4E4C            ; 020F4E20 090000ea
.loc_020F4E24:
	cmp      r6, #2                   ; 020F4E24 020056e3
	bne      .loc_020F4E50            ; 020F4E28 0800001a
	add      r0, r7, r5, lsl #2       ; 020F4E2C 050187e0
	ldrsh    r2, [r0, #0x48]          ; 020F4E30 f824d0e1
	add      r1, r7, #0x48            ; 020F4E34 481087e2
	add      r0, r7, #0x54            ; 020F4E38 540087e2
.loc_020F4E3C:
	add      r1, r1, r5, lsl #2       ; 020F4E3C 051181e0
	add      r0, r0, r5, lsl #1       ; 020F4E40 850080e0
	str      r2, [r4, #8]             ; 020F4E44 082084e5
	str      r1, [r4, #0x10]          ; 020F4E48 101084e5
.loc_020F4E4C:
	str      r0, [r4, #0x14]          ; 020F4E4C 140084e5
.loc_020F4E50:
	ldr      r0, [r4, #8]             ; 020F4E50 080094e5
	bl       SpeciesGetInfo           ; 020F4E54 5fdefeeb
	cmp      r0, #0                   ; 020F4E58 000050e3
	ldrne    r0, [r0, #4]             ; 020F4E5C 04009015
	cmpne    r0, #0                   ; 020F4E60 00005013
	ldrshne  r0, [r0]                 ; 020F4E64 f000d011
	strne    r0, [r4, #0xc]           ; 020F4E68 0c008415
	ldr      r0, [r4, #0x10]          ; 020F4E6C 100094e5
	cmp      r0, #0                   ; 020F4E70 000050e3
	beq      .loc_020F4E8C            ; 020F4E74 0400000a
	ldrsh    r0, [r0, #2]             ; 020F4E78 f200d0e1
	cmp      r0, #1                   ; 020F4E7C 010050e3
	ldreq    r0, [r4]                 ; 020F4E80 00009405
	orreq    r0, r0, #2               ; 020F4E84 02008003
	streq    r0, [r4]                 ; 020F4E88 00008405
.loc_020F4E8C:
	cmp      r6, #1                   ; 020F4E8C 010056e3
	cmpeq    r5, #0                   ; 020F4E90 00005503
	ldreq    r0, [r4]                 ; 020F4E94 00009405
	orreq    r0, r0, #2               ; 020F4E98 02008003
	streq    r0, [r4]                 ; 020F4E9C 00008405
	ldr      r0, [r4, #0x14]          ; 020F4EA0 140094e5
	cmp      r0, #0                   ; 020F4EA4 000050e3
	beq      .loc_020F4EC4            ; 020F4EA8 0500000a
	ldrb     r1, [r0]                 ; 020F4EAC 0010d0e5
	ldrb     r0, [r0, #1]             ; 020F4EB0 0100d0e5
	cmp      r1, r0                   ; 020F4EB4 000051e1
	ldreq    r0, [r4]                 ; 020F4EB8 00009405
	orreq    r0, r0, #4               ; 020F4EBC 04008003
	streq    r0, [r4]                 ; 020F4EC0 00008405
.loc_020F4EC4:
	ldr      r0, [r4, #0x10]          ; 020F4EC4 100094e5
	cmp      r0, #0                   ; 020F4EC8 000050e3
	beq      .loc_020F4EE4            ; 020F4ECC 0400000a
	ldrsh    r0, [r0, #2]             ; 020F4ED0 f200d0e1
	cmp      r0, #1                   ; 020F4ED4 010050e3
	ldreq    r0, [r4]                 ; 020F4ED8 00009405
	orreq    r0, r0, #8               ; 020F4EDC 08008003
	streq    r0, [r4]                 ; 020F4EE0 00008405
.loc_020F4EE4:
	ldr      r0, [r7, #0x28]          ; 020F4EE4 280097e5
	tst      r0, #2                   ; 020F4EE8 020010e3
	ldrne    r0, [r4]                 ; 020F4EEC 00009415
	orrne    r0, r0, #0xe             ; 020F4EF0 0e008013
	strne    r0, [r4]                 ; 020F4EF4 00008415
	cmp      r6, #1                   ; 020F4EF8 010056e3
	cmpeq    r5, #0                   ; 020F4EFC 00005503
	ldreq    r0, [r4]                 ; 020F4F00 00009405
	biceq    r0, r0, #8               ; 020F4F04 0800c003
	streq    r0, [r4]                 ; 020F4F08 00008405
	pop      {r3, r4, r5, r6, r7, pc} ; 020F4F0C f880bde8


Sub_020F4F10::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F4F10, 0xAC bytes
; calls: HeapAlloc, AllocCountInc, Sub_020F4DD0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F4F10 f84f2de9
	ldr      r1, [pc, #0x9c]          ; 020F4F14 9c109fe5
	mov      sl, r0                   ; 020F4F18 00a0a0e1
	ldr      r0, [r1]                 ; 020F4F1C 000091e5
	mov      r1, #0xd8                ; 020F4F20 d810a0e3
	mov      r2, #4                   ; 020F4F24 0420a0e3
	bl       HeapAlloc                ; 020F4F28 e7cdfceb
	movs     r4, r0                   ; 020F4F2C 0040b0e1
	beq      .loc_020F4F38            ; 020F4F30 0000000a
	bl       AllocCountInc            ; 020F4F34 7714feeb
.loc_020F4F38:
	mov      sb, #0                   ; 020F4F38 0090a0e3
	str      r4, [sl, #0x60]          ; 020F4F3C 60408ae5
	mov      r5, sb                   ; 020F4F40 0950a0e1
	mvn      r4, #0                   ; 020F4F44 0040e0e3
	mov      fp, #0x18                ; 020F4F48 18b0a0e3
.loc_020F4F4C:
	mov      r6, #0                   ; 020F4F4C 0060a0e3
	add      r7, sb, sb, lsl #1       ; 020F4F50 897089e0
	add      r8, sl, sb               ; 020F4F54 09808ae0
.loc_020F4F58:
	add      r0, r6, r7               ; 020F4F58 070086e0
	mul      r1, r0, fp               ; 020F4F5C 900b01e0
	ldr      r0, [sl, #0x60]          ; 020F4F60 60009ae5
	str      r5, [r0, r1]             ; 020F4F64 015080e7
	add      r3, r0, r1               ; 020F4F68 013080e0
	str      r4, [r3, #4]             ; 020F4F6C 044083e5
	str      r4, [r3, #8]             ; 020F4F70 084083e5
	str      r4, [r3, #0xc]           ; 020F4F74 0c4083e5
	str      r5, [r3, #0x10]          ; 020F4F78 105083e5
	str      r5, [r3, #0x14]          ; 020F4F7C 145083e5
	ldrsb    r0, [r8, #0x5a]          ; 020F4F80 da05d8e1
	cmp      r6, r0                   ; 020F4F84 000056e1
	bge      .loc_020F4F9C            ; 020F4F88 030000aa
	mov      r0, sl                   ; 020F4F8C 0a00a0e1
	mov      r1, sb                   ; 020F4F90 0910a0e1
	mov      r2, r6                   ; 020F4F94 0620a0e1
	bl       Sub_020F4DD0             ; 020F4F98 8cffffeb
.loc_020F4F9C:
	add      r6, r6, #1               ; 020F4F9C 016086e2
	cmp      r6, #3                   ; 020F4FA0 030056e3
	blt      .loc_020F4F58            ; 020F4FA4 ebffffba
	add      sb, sb, #1               ; 020F4FA8 019089e2
	cmp      sb, #3                   ; 020F4FAC 030059e3
	blt      .loc_020F4F4C            ; 020F4FB0 e5ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F4FB4 f88fbde8
	.word    0x02173614          ; 020F4FB8


Sub_020F4FBC::
; General logic (not yet identified)
; arm at 0x020F4FBC, 0x2C bytes
; calls: AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020F4FBC 10402de9
	ldr      r4, [r0, #0x60]          ; 020F4FC0 604090e5
	cmp      r4, #0                   ; 020F4FC4 000054e3
	beq      .loc_020F4FD0            ; 020F4FC8 0000000a
	bl       AllocCountDec            ; 020F4FCC 5714feeb
.loc_020F4FD0:
	ldr      r0, [pc, #0xc]           ; 020F4FD0 0c009fe5
	mov      r1, r4                   ; 020F4FD4 0410a0e1
	ldr      r0, [r0]                 ; 020F4FD8 000090e5
	bl       HeapFree                 ; 020F4FDC c6cdfceb
	pop      {r4, pc}                 ; 020F4FE0 1080bde8
	.word    0x02173614          ; 020F4FE4


Sub_020F4FE8::
; General logic (not yet identified)
; arm at 0x020F4FE8, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F4FE8 08402de9
	ldr      r0, [pc, #0x14]          ; 020F4FEC 14009fe5
	ldr      r0, [r0]                 ; 020F4FF0 000090e5
	cmp      r0, #0                   ; 020F4FF4 000050e3
	moveq    r0, #0                   ; 020F4FF8 0000a003
	popeq    {r3, pc}                 ; 020F4FFC 0880bd08
	bl       TaskFindById             ; 020F5000 5510feeb
	pop      {r3, pc}                 ; 020F5004 0880bde8
	.word    0x0223B580          ; 020F5008


CacheMpu_020F500C::
; General logic (not yet identified)
; arm at 0x020F500C, 0x68 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020F530C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F500C f8402de9
	ldr      r4, [pc, #0x50]          ; 020F5010 50409fe5
	mov      r7, r0                   ; 020F5014 0070a0e1
	ldr      r0, [r4]                 ; 020F5018 000094e5
	mov      r6, r1                   ; 020F501C 0160a0e1
	cmp      r0, #0                   ; 020F5020 000050e3
	mov      r5, r2                   ; 020F5024 0250a0e1
	movne    r0, #0                   ; 020F5028 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020F502C f880bd18
	; func pointer
	ldr      r0, [pc, #0x34]          ; 020F5030 34009fe5
	; func pointer
	ldr      r1, [pc, #0x34]          ; 020F5034 34109fe5
	mov      r2, #0x200               ; 020F5038 022ca0e3
	bl       CacheMpu_02079040        ; 020F503C ff0ffeeb
	ldr      ip, [r0, #0x14]          ; 020F5040 14c090e5
	mov      r1, r7                   ; 020F5044 0710a0e1
	mov      r2, r6                   ; 020F5048 0620a0e1
	mov      r3, r5                   ; 020F504C 0530a0e1
	str      ip, [r4]                 ; 020F5050 00c084e5
	mov      r4, #0                   ; 020F5054 0040a0e3
	str      r4, [r0, #0x20]          ; 020F5058 204080e5
	bl       Sub_020F530C             ; 020F505C aa0000eb
	mov      r0, #1                   ; 020F5060 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020F5064 f880bde8
	.word    0x0223B580          ; 020F5068
	; func pointer -> Sub_020F50CC
	.word    0x020F50CC          ; 020F506C
	; func pointer -> Sub_020F52F8
	.word    0x020F52F8          ; 020F5070


Sub_020F5074::
; General logic (not yet identified)
; arm at 0x020F5074, 0x18 bytes
; calls: Sub_020F4FE8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F5074 08402de9
	bl       Sub_020F4FE8             ; 020F5078 daffffeb
	cmp      r0, #0                   ; 020F507C 000050e3
	ldrne    r0, [r0, #0x20]          ; 020F5080 20009015
	mvneq    r0, #0                   ; 020F5084 0000e003
	pop      {r3, pc}                 ; 020F5088 0880bde8


Sub_020F508C::
; General logic (not yet identified)
; arm at 0x020F508C, 0x24 bytes
; calls: Sub_020F4FE8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F508C 08402de9
	bl       Sub_020F4FE8             ; 020F5090 d4ffffeb
	cmp      r0, #0                   ; 020F5094 000050e3
	moveq    r0, #0                   ; 020F5098 0000a003
	ldrne    r1, [r0, #0x1c]          ; 020F509C 1c109015
	orrne    r1, r1, #1               ; 020F50A0 01108113
	strne    r1, [r0, #0x1c]          ; 020F50A4 1c108015
	movne    r0, #1                   ; 020F50A8 0100a013
	pop      {r3, pc}                 ; 020F50AC 0880bde8


Sub_020F50B0::
; Leaf function (calls nothing)
; arm at 0x020F50B0, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F50B0 10009fe5
	ldr      r0, [r0]                 ; 020F50B4 000090e5
	cmp      r0, #0                   ; 020F50B8 000050e3
	moveq    r0, #1                   ; 020F50BC 0100a003
	movne    r0, #0                   ; 020F50C0 0000a013
	bx       lr                       ; 020F50C4 1eff2fe1
	.word    0x0223B580          ; 020F50C8


Sub_020F50CC::
; General logic (not yet identified)
; arm at 0x020F50CC, 0x22C bytes
; calls: TaskGetCurrent, Sub_020F60E8, CacheMpu_020F6B2C, Sub_020F6C00, Sub_020F6AA4, Sub_020F6ACC, Sub_020F6BC0, Sub_020F6AEC ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020F50CC 30402de9
	sub      sp, sp, #0x24            ; 020F50D0 24d04de2
	bl       TaskGetCurrent           ; 020F50D4 1910feeb
	mov      r4, r0                   ; 020F50D8 0040a0e1
	ldr      r1, [r4, #0x24]          ; 020F50DC 241094e5
	cmp      r1, #0x3fc               ; 020F50E0 ff0f51e3
	bgt      .loc_020F511C            ; 020F50E4 0c0000ca
	bge      .loc_020F5244            ; 020F50E8 550000aa
	cmp      r1, #0x3e8               ; 020F50EC fa0f51e3
	bgt      .loc_020F5108            ; 020F50F0 040000ca
	bge      .loc_020F5204            ; 020F50F4 420000aa
	cmp      r1, #0                   ; 020F50F8 000051e3
	beq      .loc_020F5150            ; 020F50FC 1300000a
	add      sp, sp, #0x24            ; 020F5100 24d08de2
	pop      {r4, r5, pc}             ; 020F5104 3080bde8
.loc_020F5108:
	ldr      r0, [pc, #0x1dc]         ; 020F5108 dc019fe5
	cmp      r1, r0                   ; 020F510C 000051e1
	beq      .loc_020F5224            ; 020F5110 4300000a
	add      sp, sp, #0x24            ; 020F5114 24d08de2
	pop      {r4, r5, pc}             ; 020F5118 3080bde8
.loc_020F511C:
	ldr      r5, [pc, #0x1cc]         ; 020F511C cc519fe5
	cmp      r1, r5                   ; 020F5120 050051e1
	bgt      .loc_020F513C            ; 020F5124 040000ca
	bge      .loc_020F5290            ; 020F5128 580000aa
	cmp      r1, #0x7d0               ; 020F512C 7d0e51e3
	beq      .loc_020F525C            ; 020F5130 4900000a
	add      sp, sp, #0x24            ; 020F5134 24d08de2
	pop      {r4, r5, pc}             ; 020F5138 3080bde8
.loc_020F513C:
	ldr      r0, [pc, #0x1b0]         ; 020F513C b0019fe5
	cmp      r1, r0                   ; 020F5140 000051e1
	beq      .loc_020F52C8            ; 020F5144 5f00000a
	add      sp, sp, #0x24            ; 020F5148 24d08de2
	pop      {r4, r5, pc}             ; 020F514C 3080bde8
.loc_020F5150:
	ldr      r0, [r4, #0x1c]          ; 020F5150 1c0094e5
	tst      r0, #2                   ; 020F5154 020010e3
	ldrne    r0, [pc, #0x194]         ; 020F5158 94019f15
	addne    sp, sp, #0x24            ; 020F515C 24d08d12
	strne    r0, [r4, #0x24]          ; 020F5160 24008415
	popne    {r4, r5, pc}             ; 020F5164 3080bd18
	ldr      r0, [r4, #0x30]          ; 020F5168 300094e5
	mov      r5, #0                   ; 020F516C 0050a0e3
	cmp      r0, #0                   ; 020F5170 000050e3
	ldrshne  r2, [r0, #0xc]           ; 020F5174 fc20d011
	ldr      r0, [r4, #0x2c]          ; 020F5178 2c0094e5
	mov      r1, #3                   ; 020F517C 0310a0e3
	moveq    r2, #0                   ; 020F5180 0020a003
	cmp      r0, #0                   ; 020F5184 000050e3
	ldrshne  r3, [r0, #0xc]           ; 020F5188 fc30d011
	mov      r0, #0xc                 ; 020F518C 0c00a0e3
	str      r5, [sp]                 ; 020F5190 00508de5
	stmib    sp, {r0, r5}             ; 020F5194 21008de9
	str      r1, [sp, #0xc]           ; 020F5198 0c108de5
	moveq    r3, #0                   ; 020F519C 0030a003
	mov      r0, r5                   ; 020F51A0 0500a0e1
	str      r5, [sp, #0x10]          ; 020F51A4 10508de5
	bl       Sub_020F60E8             ; 020F51A8 ce0300eb
	mov      r2, #1                   ; 020F51AC 0120a0e3
	mov      r1, #0xa                 ; 020F51B0 0a10a0e3
	add      r0, sp, #0x14            ; 020F51B4 14008de2
	str      r2, [sp, #0x14]          ; 020F51B8 14208de5
	str      r2, [sp, #0x18]          ; 020F51BC 18208de5
	strb     r1, [sp, #0x1c]          ; 020F51C0 1c10cde5
	strb     r1, [sp, #0x1d]          ; 020F51C4 1d10cde5
	strb     r2, [sp, #0x1e]          ; 020F51C8 1e20cde5
	strb     r5, [sp, #0x1f]          ; 020F51CC 1f50cde5
	strh     r2, [sp, #0x20]          ; 020F51D0 b022cde1
	bl       CacheMpu_020F6B2C        ; 020F51D4 540600eb
	ldr      r0, [r4, #0x2c]          ; 020F51D8 2c0094e5
	cmp      r0, #0                   ; 020F51DC 000050e3
	ldrne    r1, [r4, #0x30]          ; 020F51E0 30109415
	cmpne    r1, #0                   ; 020F51E4 00005113
	beq      .loc_020F51F4            ; 020F51E8 0100000a
	ldrsh    r0, [r0, #0xc]           ; 020F51EC fc00d0e1
	bl       Sub_020F6C00             ; 020F51F0 820600eb
.loc_020F51F4:
	mov      r0, #0x3e8               ; 020F51F4 fa0fa0e3
	add      sp, sp, #0x24            ; 020F51F8 24d08de2
	str      r0, [r4, #0x24]          ; 020F51FC 240084e5
	pop      {r4, r5, pc}             ; 020F5200 3080bde8
.loc_020F5204:
	bl       Sub_020F6AA4             ; 020F5204 260600eb
	cmp      r0, #0                   ; 020F5208 000050e3
	movne    r1, #0x64                ; 020F520C 6410a013
	ldrne    r0, [pc, #0xd4]          ; 020F5210 d4009f15
	strne    r1, [r4, #0x28]          ; 020F5214 28108415
	add      sp, sp, #0x24            ; 020F5218 24d08de2
	strne    r0, [r4, #0x24]          ; 020F521C 24008415
	pop      {r4, r5, pc}             ; 020F5220 3080bde8
.loc_020F5224:
	ldr      r0, [r4, #0x28]          ; 020F5224 280094e5
	sub      r0, r0, #1               ; 020F5228 010040e2
	cmp      r0, #0                   ; 020F522C 000050e3
	addgt    sp, sp, #0x24            ; 020F5230 24d08dc2
	str      r0, [r4, #0x28]          ; 020F5234 280084e5
	popgt    {r4, r5, pc}             ; 020F5238 3080bdc8
	mov      r0, #0x3fc               ; 020F523C ff0fa0e3
	str      r0, [r4, #0x24]          ; 020F5240 240084e5
.loc_020F5244:
	mov      r0, #1                   ; 020F5244 0100a0e3
	str      r0, [r4, #0x20]          ; 020F5248 200084e5
	mov      r0, #0x7d0               ; 020F524C 7d0ea0e3
	add      sp, sp, #0x24            ; 020F5250 24d08de2
	str      r0, [r4, #0x24]          ; 020F5254 240084e5
	pop      {r4, r5, pc}             ; 020F5258 3080bde8
.loc_020F525C:
	ldr      r0, [r4, #0x1c]          ; 020F525C 1c0094e5
	tst      r0, #1                   ; 020F5260 010010e3
	addeq    sp, sp, #0x24            ; 020F5264 24d08d02
	popeq    {r4, r5, pc}             ; 020F5268 3080bd08
	tst      r0, #2                   ; 020F526C 020010e3
	addne    sp, sp, #0x24            ; 020F5270 24d08d12
	strne    r5, [r4, #0x24]          ; 020F5274 24508415
	popne    {r4, r5, pc}             ; 020F5278 3080bd18
	bl       Sub_020F6ACC             ; 020F527C 120600eb
	bl       Sub_020F6BC0             ; 020F5280 4e0600eb
	add      sp, sp, #0x24            ; 020F5284 24d08de2
	str      r5, [r4, #0x24]          ; 020F5288 245084e5
	pop      {r4, r5, pc}             ; 020F528C 3080bde8
.loc_020F5290:
	bl       Sub_020F6AEC             ; 020F5290 150600eb
	cmp      r0, #0                   ; 020F5294 000050e3
	addeq    sp, sp, #0x24            ; 020F5298 24d08d02
	popeq    {r4, r5, pc}             ; 020F529C 3080bd08
	bl       Sub_020F6BE4             ; 020F52A0 4f0600eb
	cmp      r0, #0                   ; 020F52A4 000050e3
	addeq    sp, sp, #0x24            ; 020F52A8 24d08d02
	popeq    {r4, r5, pc}             ; 020F52AC 3080bd08
	mov      r0, r4                   ; 020F52B0 0400a0e1
	bl       Sub_020F53E4             ; 020F52B4 4a0000eb
	mov      r0, r4                   ; 020F52B8 0400a0e1
	bl       TaskDelete               ; 020F52BC 950ffeeb
	add      sp, sp, #0x24            ; 020F52C0 24d08de2
	pop      {r4, r5, pc}             ; 020F52C4 3080bde8
.loc_020F52C8:
	mov      r0, #3                   ; 020F52C8 0300a0e3
	bl       ScreenEffectIsIdle       ; 020F52CC 9311feeb
	cmp      r0, #0                   ; 020F52D0 000050e3
	movne    r0, #1                   ; 020F52D4 0100a013
	strne    r0, [r4, #0x20]          ; 020F52D8 20008415
	movne    r0, #0x7d0               ; 020F52DC 7d0ea013
	strne    r0, [r4, #0x24]          ; 020F52E0 24008415
	add      sp, sp, #0x24            ; 020F52E4 24d08de2
	pop      {r4, r5, pc}             ; 020F52E8 3080bde8
	.word    0x000003F2          ; 020F52EC
	.word    0x000007DA          ; 020F52F0
	.word    0x00000BB8          ; 020F52F4


Sub_020F52F8::
; Leaf function (calls nothing)
; arm at 0x020F52F8, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020F52F8 08009fe5
	mov      r1, #0                   ; 020F52FC 0010a0e3
	str      r1, [r0]                 ; 020F5300 001080e5
	bx       lr                       ; 020F5304 1eff2fe1
	.word    0x0223B580          ; 020F5308


Sub_020F530C::
; Contains a loop
; arm at 0x020F530C, 0xD8 bytes
; calls: DigimonFindByUid, HeapAlloc, AllocCountInc, DigimonEvolve, ObjCreate
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F530C f8402de9
	sub      sp, sp, #0x28            ; 020F5310 28d04de2
	mov      r4, r0                   ; 020F5314 0040a0e1
	mov      r5, #0                   ; 020F5318 0050a0e3
	mov      r0, r1                   ; 020F531C 0100a0e1
	mov      r1, r2                   ; 020F5320 0210a0e1
	mov      r7, r3                   ; 020F5324 0370a0e1
	str      r5, [r4, #0x1c]          ; 020F5328 1c5084e5
	str      r5, [r4, #0x20]          ; 020F532C 205084e5
	str      r5, [r4, #0x24]          ; 020F5330 245084e5
	bl       DigimonFindByUid         ; 020F5334 dce2feeb
	movs     r6, r0                   ; 020F5338 0060b0e1
	beq      .loc_020F5388            ; 020F533C 1100000a
	ldr      r0, [pc, #0x98]          ; 020F5340 98009fe5
	str      r6, [r4, #0x2c]          ; 020F5344 2c6084e5
	ldr      r0, [r0]                 ; 020F5348 000090e5
	mov      r1, #0x78                ; 020F534C 7810a0e3
	mov      r2, #4                   ; 020F5350 0420a0e3
	bl       HeapAlloc                ; 020F5354 dcccfceb
	movs     r5, r0                   ; 020F5358 0050b0e1
	beq      .loc_020F5364            ; 020F535C 0000000a
	bl       AllocCountInc            ; 020F5360 6c13feeb
.loc_020F5364:
	str      r5, [r4, #0x30]          ; 020F5364 305084e5
	mov      ip, #7                   ; 020F5368 07c0a0e3
.loc_020F536C:
	ldm      r6!, {r0, r1, r2, r3}    ; 020F536C 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 020F5370 0f00a5e8
	subs     ip, ip, #1               ; 020F5374 01c05ce2
	bne      .loc_020F536C            ; 020F5378 fbffff1a
	ldm      r6, {r0, r1}             ; 020F537C 030096e8
	stm      r5, {r0, r1}             ; 020F5380 030085e8
	b        .loc_020F5390            ; 020F5384 010000ea
.loc_020F5388:
	str      r5, [r4, #0x2c]          ; 020F5388 2c5084e5
	str      r5, [r4, #0x30]          ; 020F538C 305084e5
.loc_020F5390:
	ldr      r0, [r4, #0x2c]          ; 020F5390 2c0094e5
	cmp      r0, #0                   ; 020F5394 000050e3
	beq      .loc_020F53A4            ; 020F5398 0100000a
	mov      r1, r7                   ; 020F539C 0710a0e1
	bl       DigimonEvolve            ; 020F53A0 70e3feeb
.loc_020F53A4:
	mov      r2, #0                   ; 020F53A4 0020a0e3
	mov      r0, #0x41                ; 020F53A8 4100a0e3
	mov      r1, #1                   ; 020F53AC 0110a0e3
	str      r0, [sp, #4]             ; 020F53B0 04008de5
	add      ip, sp, #4               ; 020F53B4 04c08de2
	mov      r3, r2                   ; 020F53B8 0230a0e1
	str      r2, [sp, #8]             ; 020F53BC 08208de5
	str      r2, [sp, #0xc]           ; 020F53C0 0c208de5
	strb     r1, [sp, #0x1d]          ; 020F53C4 1d10cde5
	mov      r0, #0x1b                ; 020F53C8 1b00a0e3
	str      ip, [sp]                 ; 020F53CC 00c08de5
	bl       ObjCreate                ; 020F53D0 753dfeeb
	str      r0, [r4, #0x34]          ; 020F53D4 340084e5
	add      sp, sp, #0x28            ; 020F53D8 28d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F53DC f880bde8
	.word    0x02173614          ; 020F53E0


Sub_020F53E4::
; General logic (not yet identified)
; arm at 0x020F53E4, 0x54 bytes
; calls: ObjDestroy, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F53E4 38402de9
	mov      r5, r0                   ; 020F53E8 0050a0e1
	ldr      r0, [r5, #0x34]          ; 020F53EC 340095e5
	mvn      r4, #0                   ; 020F53F0 0040e0e3
	cmp      r0, r4                   ; 020F53F4 040050e1
	beq      .loc_020F5404            ; 020F53F8 0100000a
	bl       ObjDestroy               ; 020F53FC 683efeeb
	str      r4, [r5, #0x34]          ; 020F5400 344085e5
.loc_020F5404:
	ldr      r4, [r5, #0x30]          ; 020F5404 304095e5
	cmp      r4, #0                   ; 020F5408 000054e3
	popeq    {r3, r4, r5, pc}         ; 020F540C 3880bd08
	beq      .loc_020F5418            ; 020F5410 0000000a
	bl       AllocCountDec            ; 020F5414 4513feeb
.loc_020F5418:
	ldr      r0, [pc, #0x14]          ; 020F5418 14009fe5
	mov      r1, r4                   ; 020F541C 0410a0e1
	ldr      r0, [r0]                 ; 020F5420 000090e5
	bl       HeapFree                 ; 020F5424 b4ccfceb
	mov      r0, #0                   ; 020F5428 0000a0e3
	str      r0, [r5, #0x30]          ; 020F542C 300085e5
	pop      {r3, r4, r5, pc}         ; 020F5430 3880bde8
	.word    0x02173614          ; 020F5434


Sub_020F5438::
; General logic (not yet identified)
; arm at 0x020F5438, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F5438 08402de9
	ldr      r0, [pc, #0x14]          ; 020F543C 14009fe5
	ldr      r0, [r0]                 ; 020F5440 000090e5
	cmp      r0, #0                   ; 020F5444 000050e3
	moveq    r0, #0                   ; 020F5448 0000a003
	popeq    {r3, pc}                 ; 020F544C 0880bd08
	bl       TaskFindById             ; 020F5450 410ffeeb
	pop      {r3, pc}                 ; 020F5454 0880bde8
	.word    0x0223B584          ; 020F5458


CacheMpu_020F545C::
; General logic (not yet identified)
; arm at 0x020F545C, 0x58 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020F56D4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020F545C 70402de9
	ldr      r4, [pc, #0x40]          ; 020F5460 40409fe5
	mov      r6, r0                   ; 020F5464 0060a0e1
	ldr      r0, [r4]                 ; 020F5468 000094e5
	mov      r5, r1                   ; 020F546C 0150a0e1
	cmp      r0, #0                   ; 020F5470 000050e3
	movne    r0, #0                   ; 020F5474 0000a013
	popne    {r4, r5, r6, pc}         ; 020F5478 7080bd18
	; func pointer
	ldr      r0, [pc, #0x28]          ; 020F547C 28009fe5
	; func pointer
	ldr      r1, [pc, #0x28]          ; 020F5480 28109fe5
	mov      r2, #0x200               ; 020F5484 022ca0e3
	bl       CacheMpu_02079040        ; 020F5488 ec0efeeb
	ldr      r3, [r0, #0x14]          ; 020F548C 143090e5
	mov      r1, r6                   ; 020F5490 0610a0e1
	mov      r2, r5                   ; 020F5494 0520a0e1
	str      r3, [r4]                 ; 020F5498 003084e5
	bl       Sub_020F56D4             ; 020F549C 8c0000eb
	mov      r0, #1                   ; 020F54A0 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020F54A4 7080bde8
	.word    0x0223B584          ; 020F54A8
	; func pointer -> Sub_020F5508
	.word    0x020F5508          ; 020F54AC
	; func pointer -> Sub_020F56C0
	.word    0x020F56C0          ; 020F54B0


Sub_020F54B4::
; General logic (not yet identified)
; arm at 0x020F54B4, 0x18 bytes
; calls: Sub_020F5438
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F54B4 08402de9
	bl       Sub_020F5438             ; 020F54B8 deffffeb
	cmp      r0, #0                   ; 020F54BC 000050e3
	ldrne    r0, [r0, #0x20]          ; 020F54C0 20009015
	mvneq    r0, #0                   ; 020F54C4 0000e003
	pop      {r3, pc}                 ; 020F54C8 0880bde8


Sub_020F54CC::
; General logic (not yet identified)
; arm at 0x020F54CC, 0x20 bytes
; calls: Sub_020F5438
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F54CC 08402de9
	bl       Sub_020F5438             ; 020F54D0 d8ffffeb
	cmp      r0, #0                   ; 020F54D4 000050e3
	moveq    r0, #0                   ; 020F54D8 0000a003
	movne    r1, #1                   ; 020F54DC 0110a013
	strne    r1, [r0, #0x1c]          ; 020F54E0 1c108015
	movne    r0, r1                   ; 020F54E4 0100a011
	pop      {r3, pc}                 ; 020F54E8 0880bde8


Sub_020F54EC::
; Leaf function (calls nothing)
; arm at 0x020F54EC, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F54EC 10009fe5
	ldr      r0, [r0]                 ; 020F54F0 000090e5
	cmp      r0, #0                   ; 020F54F4 000050e3
	moveq    r0, #1                   ; 020F54F8 0100a003
	movne    r0, #0                   ; 020F54FC 0000a013
	bx       lr                       ; 020F5500 1eff2fe1
	.word    0x0223B584          ; 020F5504


Sub_020F5508::
; Contains a loop
; arm at 0x020F5508, 0x1B8 bytes
; calls: TaskGetCurrent, MsgGetStringBank7, Sub_020E9B74, Sub_020B6F9C, Sub_020B6F64, Sub_020B7084, Sub_020ED094, Sub_020ED010 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F5508 f8402de9
	sub      sp, sp, #0xd0            ; 020F550C d0d04de2
	bl       TaskGetCurrent           ; 020F5510 0a0ffeeb
	mov      r5, r0                   ; 020F5514 0050a0e1
	ldr      r1, [r5, #0x24]          ; 020F5518 241095e5
	cmp      r1, #0xa                 ; 020F551C 0a0051e3
	bgt      .loc_020F5538            ; 020F5520 040000ca
	bge      .loc_020F5628            ; 020F5524 3f0000aa
	cmp      r1, #0                   ; 020F5528 000051e3
	beq      .loc_020F5560            ; 020F552C 0b00000a
	add      sp, sp, #0xd0            ; 020F5530 d0d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F5534 f880bde8
.loc_020F5538:
	cmp      r1, #0x3e8               ; 020F5538 fa0f51e3
	bgt      .loc_020F554C            ; 020F553C 020000ca
	beq      .loc_020F5670            ; 020F5540 4a00000a
	add      sp, sp, #0xd0            ; 020F5544 d0d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F5548 f880bde8
.loc_020F554C:
	ldr      r0, [pc, #0x168]         ; 020F554C 68019fe5
	cmp      r1, r0                   ; 020F5550 000051e1
	beq      .loc_020F5694            ; 020F5554 4e00000a
	add      sp, sp, #0xd0            ; 020F5558 d0d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F555C f880bde8
.loc_020F5560:
	ldr      r0, [r5, #0x50]          ; 020F5560 500095e5
	ldr      r0, [r0, #4]             ; 020F5564 040090e5
	ldrsh    r0, [r0, #0xe]           ; 020F5568 fe00d0e1
	bl       MsgGetStringBank7        ; 020F556C c04300eb
	mov      r7, #1                   ; 020F5570 0170a0e3
	mov      r4, #0                   ; 020F5574 0040a0e3
	mov      r3, #8                   ; 020F5578 0830a0e3
	mov      lr, #0xb                 ; 020F557C 0be0a0e3
	mov      ip, #0xd                 ; 020F5580 0dc0a0e3
	mov      r1, r0                   ; 020F5584 0010a0e1
	mov      r6, #0x1c                ; 020F5588 1c60a0e3
	str      r3, [sp, #0x6c]          ; 020F558C 6c308de5
	add      r2, sp, #0x78            ; 020F5590 78208de2
	mov      r0, r4                   ; 020F5594 0400a0e1
	mov      r3, r6                   ; 020F5598 0630a0e1
	str      lr, [sp, #0x70]          ; 020F559C 70e08de5
	str      r4, [sp, #0x60]          ; 020F55A0 60408de5
	str      r7, [sp, #0x64]          ; 020F55A4 64708de5
	str      r7, [sp, #0x68]          ; 020F55A8 68708de5
	str      ip, [sp, #0x74]          ; 020F55AC 74c08de5
	bl       Sub_020E9B74             ; 020F55B0 6fd1ffeb
	ldr      r1, [r5, #0x4c]          ; 020F55B4 4c1095e5
	add      r2, sp, #0x94            ; 020F55B8 94208de2
	mov      r0, r4                   ; 020F55BC 0400a0e1
	add      r1, r1, #0xe             ; 020F55C0 0e1081e2
	mov      r3, r6                   ; 020F55C4 0630a0e1
	bl       Sub_020E9B74             ; 020F55C8 69d1ffeb
	ldr      r1, [r5, #0x4c]          ; 020F55CC 4c1095e5
	mov      r0, r4                   ; 020F55D0 0400a0e1
	mov      r3, r6                   ; 020F55D4 0630a0e1
	add      r2, sp, #0xb0            ; 020F55D8 b0208de2
	add      r1, r1, #0xe             ; 020F55DC 0e1081e2
	bl       Sub_020E9B74             ; 020F55E0 63d1ffeb
	add      r0, r5, #0x30            ; 020F55E4 300085e2
	sub      r6, sp, #0x10            ; 020F55E8 10604de2
	str      r0, [sp, #0xcc]          ; 020F55EC cc008de5
	add      lr, sp, #0x60            ; 020F55F0 60e08de2
	mov      ip, r6                   ; 020F55F4 06c0a0e1
	mov      r4, #7                   ; 020F55F8 0740a0e3
.loc_020F55FC:
	ldm      lr!, {r0, r1, r2, r3}    ; 020F55FC 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 020F5600 0f00ace8
	subs     r4, r4, #1               ; 020F5604 014054e2
	bne      .loc_020F55FC            ; 020F5608 fbffff1a
	ldm      r6, {r0, r1, r2, r3}     ; 020F560C 0f0096e8
	bl       Sub_020B6F9C             ; 020F5610 6106ffeb
	bl       Sub_020B6F64             ; 020F5614 5206ffeb
	mov      r0, #0xa                 ; 020F5618 0a00a0e3
	add      sp, sp, #0xd0            ; 020F561C d0d08de2
	str      r0, [r5, #0x24]          ; 020F5620 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020F5624 f880bde8
.loc_020F5628:
	bl       Sub_020B7084             ; 020F5628 9506ffeb
	cmp      r0, #0                   ; 020F562C 000050e3
	addeq    sp, sp, #0xd0            ; 020F5630 d0d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F5634 f880bd08
	ldr      r0, [r5, #0x4c]          ; 020F5638 4c0095e5
	add      r1, r5, #0x30            ; 020F563C 301085e2
	add      r2, r0, #0xe             ; 020F5640 0e2080e2
	mov      r0, #0                   ; 020F5644 0000a0e3
	mov      r3, #0x12                ; 020F5648 1230a0e3
	bl       Sub_020E9B74             ; 020F564C 48d1ffeb
	ldr      r0, [r5, #0x4c]          ; 020F5650 4c0095e5
	bl       Sub_020ED094             ; 020F5654 8edeffeb
	mov      r0, #1                   ; 020F5658 0100a0e3
	str      r0, [r5, #0x20]          ; 020F565C 200085e5
	mov      r0, #0x3e8               ; 020F5660 fa0fa0e3
	add      sp, sp, #0xd0            ; 020F5664 d0d08de2
	str      r0, [r5, #0x24]          ; 020F5668 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020F566C f880bde8
.loc_020F5670:
	ldr      r0, [r5, #0x1c]          ; 020F5670 1c0095e5
	cmp      r0, #0                   ; 020F5674 000050e3
	addeq    sp, sp, #0xd0            ; 020F5678 d0d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F567C f880bd08
	bl       Sub_020ED010             ; 020F5680 62deffeb
	ldr      r0, [pc, #0x30]          ; 020F5684 30009fe5
	add      sp, sp, #0xd0            ; 020F5688 d0d08de2
	str      r0, [r5, #0x24]          ; 020F568C 240085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020F5690 f880bde8
.loc_020F5694:
	bl       Sub_020ED034             ; 020F5694 66deffeb
	cmp      r0, #0                   ; 020F5698 000050e3
	addeq    sp, sp, #0xd0            ; 020F569C d0d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020F56A0 f880bd08
	mov      r0, r5                   ; 020F56A4 0500a0e1
	bl       Sub_020F57A0             ; 020F56A8 3c0000eb
	mov      r0, r5                   ; 020F56AC 0500a0e1
	bl       TaskDelete               ; 020F56B0 980efeeb
	add      sp, sp, #0xd0            ; 020F56B4 d0d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F56B8 f880bde8
	.word    0x000003F2          ; 020F56BC


Sub_020F56C0::
; Leaf function (calls nothing)
; arm at 0x020F56C0, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020F56C0 08009fe5
	mov      r1, #0                   ; 020F56C4 0010a0e3
	str      r1, [r0]                 ; 020F56C8 001080e5
	bx       lr                       ; 020F56CC 1eff2fe1
	.word    0x0223B584          ; 020F56D0


Sub_020F56D4::
; General logic (not yet identified)
; arm at 0x020F56D4, 0xCC bytes
; calls: DigimonFindByUid, SpeciesGetInfo, ObjCreate, CacheMpu_020ECFAC, Sub_020ED094
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F56D4 f8402de9
	sub      sp, sp, #0x40            ; 020F56D8 40d04de2
	mov      r4, r0                   ; 020F56DC 0040a0e1
	mov      r7, #0                   ; 020F56E0 0070a0e3
	mov      r0, r1                   ; 020F56E4 0100a0e1
	str      r1, [r4, #0x28]          ; 020F56E8 281084e5
	mov      r1, r2                   ; 020F56EC 0210a0e1
	str      r7, [r4, #0x1c]          ; 020F56F0 1c7084e5
	str      r7, [r4, #0x20]          ; 020F56F4 207084e5
	str      r7, [r4, #0x24]          ; 020F56F8 247084e5
	str      r2, [r4, #0x2c]          ; 020F56FC 2c2084e5
	bl       DigimonFindByUid         ; 020F5700 e9e1feeb
	str      r0, [r4, #0x4c]          ; 020F5704 4c0084e5
	ldrsh    r0, [r0, #0xc]           ; 020F5708 fc00d0e1
	bl       SpeciesGetInfo           ; 020F570C 31dcfeeb
	str      r0, [r4, #0x50]          ; 020F5710 500084e5
	mov      r0, #0x61                ; 020F5714 6100a0e3
	str      r0, [sp, #0x1c]          ; 020F5718 1c008de5
	mov      r0, #0x14                ; 020F571C 1400a0e3
	mov      r6, #3                   ; 020F5720 0360a0e3
	strb     r0, [sp, #0x34]          ; 020F5724 3400cde5
	str      r7, [sp, #0x20]          ; 020F5728 20708de5
	str      r7, [sp, #0x24]          ; 020F572C 24708de5
	strb     r6, [sp, #0x35]          ; 020F5730 3560cde5
	add      r1, sp, #0x1c            ; 020F5734 1c108de2
	mov      r5, #1                   ; 020F5738 0150a0e3
	str      r1, [sp]                 ; 020F573C 00108de5
	mov      r0, #0x1b                ; 020F5740 1b00a0e3
	mov      r1, r5                   ; 020F5744 0510a0e1
	mov      r2, r7                   ; 020F5748 0720a0e1
	mov      r3, r7                   ; 020F574C 0730a0e1
	bl       ObjCreate                ; 020F5750 953cfeeb
	str      r0, [r4, #0x54]          ; 020F5754 540084e5
	mov      r0, #0xa                 ; 020F5758 0a00a0e3
	strb     r0, [sp, #0x14]          ; 020F575C 1400cde5
	strb     r0, [sp, #0x19]          ; 020F5760 1900cde5
	mov      r0, #0x80                ; 020F5764 8000a0e3
	str      r0, [sp, #0xc]           ; 020F5768 0c008de5
	mov      r0, #0x98                ; 020F576C 9800a0e3
	str      r0, [sp, #0x10]          ; 020F5770 10008de5
	str      r5, [sp, #4]             ; 020F5774 04508de5
	strb     r7, [sp, #0x15]          ; 020F5778 1570cde5
	strb     r7, [sp, #0x18]          ; 020F577C 1870cde5
	strb     r6, [sp, #0x16]          ; 020F5780 1660cde5
	strb     r6, [sp, #0x17]          ; 020F5784 1760cde5
	add      r0, sp, #4               ; 020F5788 04008de2
	bl       CacheMpu_020ECFAC        ; 020F578C 06deffeb
	ldr      r0, [r4, #0x4c]          ; 020F5790 4c0094e5
	bl       Sub_020ED094             ; 020F5794 3edeffeb
	add      sp, sp, #0x40            ; 020F5798 40d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020F579C f880bde8


Sub_020F57A0::
; General logic (not yet identified)
; arm at 0x020F57A0, 0x24 bytes
; calls: ObjDestroy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F57A0 38402de9
	mov      r5, r0                   ; 020F57A4 0050a0e1
	ldr      r0, [r5, #0x54]          ; 020F57A8 540095e5
	mvn      r4, #0                   ; 020F57AC 0040e0e3
	cmp      r0, r4                   ; 020F57B0 040050e1
	popeq    {r3, r4, r5, pc}         ; 020F57B4 3880bd08
	bl       ObjDestroy               ; 020F57B8 793dfeeb
	str      r4, [r5, #0x54]          ; 020F57BC 544085e5
	pop      {r3, r4, r5, pc}         ; 020F57C0 3880bde8


Sub_020F57C4::
; General logic (not yet identified)
; arm at 0x020F57C4, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F57C4 08402de9
	ldr      r0, [pc, #0x14]          ; 020F57C8 14009fe5
	ldr      r0, [r0]                 ; 020F57CC 000090e5
	cmp      r0, #0                   ; 020F57D0 000050e3
	moveq    r0, #0                   ; 020F57D4 0000a003
	popeq    {r3, pc}                 ; 020F57D8 0880bd08
	bl       TaskFindById             ; 020F57DC 5e0efeeb
	pop      {r3, pc}                 ; 020F57E0 0880bde8
	.word    0x0223B588          ; 020F57E4


Sub_020F57E8::
; Leaf function (calls nothing)
; arm at 0x020F57E8, 0x34 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [r0, #0x24]          ; 020F57E8 241090e5
	mov      r0, #0                   ; 020F57EC 0000a0e3
	tst      r1, #1                   ; 020F57F0 010011e3
	orrne    r0, r0, #1               ; 020F57F4 01008013
	tst      r1, #2                   ; 020F57F8 020011e3
	orrne    r0, r0, #2               ; 020F57FC 02008013
	tst      r1, #4                   ; 020F5800 040011e3
	orrne    r0, r0, #4               ; 020F5804 04008013
	tst      r1, #8                   ; 020F5808 080011e3
	orrne    r0, r0, #8               ; 020F580C 08008013
	tst      r1, #0x10                ; 020F5810 100011e3
	orrne    r0, r0, #0x10            ; 020F5814 10008013
	bx       lr                       ; 020F5818 1eff2fe1


Sub_020F581C::
; Leaf function (calls nothing)
; arm at 0x020F581C, 0x20 bytes
; called from 2 known site(s)
	.arm
	mov      r2, #0                   ; 020F581C 0020a0e3
	str      r2, [r0]                 ; 020F5820 002080e5
	str      r2, [r0, #4]             ; 020F5824 042080e5
	strh     r2, [r0, #8]             ; 020F5828 b820c0e1
	strh     r2, [r0, #0xa]           ; 020F582C ba20c0e1
	strh     r2, [r0, #0xc]           ; 020F5830 bc20c0e1
	strh     r2, [r0, #0xe]           ; 020F5834 be20c0e1
	bx       lr                       ; 020F5838 1eff2fe1


CacheMpu_020F583C::
; General logic (not yet identified)
; arm at 0x020F583C, 0x68 bytes, class: cache_mpu
; calls: CacheMpu_02079040
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020F583C 70402de9
	ldr      r4, [pc, #0x50]          ; 020F5840 50409fe5
	mov      r6, r0                   ; 020F5844 0060a0e1
	ldr      r0, [r4]                 ; 020F5848 000094e5
	mov      r5, r1                   ; 020F584C 0150a0e1
	cmp      r0, #0                   ; 020F5850 000050e3
	movne    r0, #0                   ; 020F5854 0000a013
	popne    {r4, r5, r6, pc}         ; 020F5858 7080bd18
	; func pointer
	ldr      r0, [pc, #0x38]          ; 020F585C 38009fe5
	; func pointer
	ldr      r1, [pc, #0x38]          ; 020F5860 38109fe5
	mov      r2, #0x200               ; 020F5864 022ca0e3
	bl       CacheMpu_02079040        ; 020F5868 f40dfeeb
	ldr      r2, [r0, #0x14]          ; 020F586C 142090e5
	mov      r1, #0                   ; 020F5870 0010a0e3
	str      r2, [r4]                 ; 020F5874 002084e5
	str      r1, [r0, #0x30]          ; 020F5878 301080e5
	str      r1, [r0, #0x34]          ; 020F587C 341080e5
	str      r1, [r0, #0x2c]          ; 020F5880 2c1080e5
	str      r5, [r0, #0x24]          ; 020F5884 245080e5
	str      r6, [r0, #0x1c]          ; 020F5888 1c6080e5
	str      r1, [r0, #0x20]          ; 020F588C 201080e5
	mov      r0, #1                   ; 020F5890 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020F5894 7080bde8
	.word    0x0223B588          ; 020F5898
	; func pointer -> Format_020F58FC
	.word    0x020F58FC          ; 020F589C
	; func pointer -> Sub_020F5D5C
	.word    0x020F5D5C          ; 020F58A0


Sub_020F58A4::
; General logic (not yet identified)
; arm at 0x020F58A4, 0x18 bytes
; calls: Sub_020F57C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F58A4 08402de9
	bl       Sub_020F57C4             ; 020F58A8 c5ffffeb
	cmp      r0, #0                   ; 020F58AC 000050e3
	ldrne    r0, [r0, #0x30]          ; 020F58B0 30009015
	mvneq    r0, #0                   ; 020F58B4 0000e003
	pop      {r3, pc}                 ; 020F58B8 0880bde8


Sub_020F58BC::
; General logic (not yet identified)
; arm at 0x020F58BC, 0x24 bytes
; calls: Sub_020F57C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F58BC 08402de9
	bl       Sub_020F57C4             ; 020F58C0 bfffffeb
	cmp      r0, #0                   ; 020F58C4 000050e3
	moveq    r0, #0                   ; 020F58C8 0000a003
	ldrne    r1, [r0, #0x20]          ; 020F58CC 20109015
	orrne    r1, r1, #1               ; 020F58D0 01108113
	strne    r1, [r0, #0x20]          ; 020F58D4 20108015
	movne    r0, #1                   ; 020F58D8 0100a013
	pop      {r3, pc}                 ; 020F58DC 0880bde8


Sub_020F58E0::
; Leaf function (calls nothing)
; arm at 0x020F58E0, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F58E0 10009fe5
	ldr      r0, [r0]                 ; 020F58E4 000090e5
	cmp      r0, #0                   ; 020F58E8 000050e3
	moveq    r0, #1                   ; 020F58EC 0100a003
	movne    r0, #0                   ; 020F58F0 0000a013
	bx       lr                       ; 020F58F4 1eff2fe1
	.word    0x0223B588          ; 020F58F8

