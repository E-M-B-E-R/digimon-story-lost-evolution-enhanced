; display/display_020CC144.s  0x020CC144-0x020CE0C4  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Sub_020CC144::
; Leaf function (calls nothing)
; arm at 0x020CC144, 0x50 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x44]          ; 020CC144 44109fe5
	ldr      r0, [r1]                 ; 020CC148 000091e5
	add      r0, r0, #0x300           ; 020CC14C 030c80e2
	ldrsh    r2, [r0, #0x88]          ; 020CC150 f828d0e1
	cmp      r2, #0                   ; 020CC154 000052e3
	bxne     lr                       ; 020CC158 1eff2f11
	mov      r2, #0x64                ; 020CC15C 6420a0e3
	strh     r2, [r0, #0x88]          ; 020CC160 b828c0e1
	ldr      r0, [r1]                 ; 020CC164 000091e5
	mov      r2, #0                   ; 020CC168 0020a0e3
	add      r0, r0, #0x300           ; 020CC16C 030c80e2
	strh     r2, [r0, #0x8c]          ; 020CC170 bc28c0e1
	ldr      r0, [r1]                 ; 020CC174 000091e5
	add      r0, r0, #0x300           ; 020CC178 030c80e2
	strh     r2, [r0, #0x90]          ; 020CC17C b029c0e1
	ldr      r0, [r1]                 ; 020CC180 000091e5
	add      r0, r0, #0x300           ; 020CC184 030c80e2
	strh     r2, [r0, #0x8e]          ; 020CC188 be28c0e1
	bx       lr                       ; 020CC18C 1eff2fe1
	.word    0x0223AFF0          ; 020CC190


Sub_020CC194::
; General logic (not yet identified)
; arm at 0x020CC194, 0xC4 bytes
; calls: CanvasClear, GfxResourceFree, GfxDrawClipped
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020CC194 78402de9
	sub      sp, sp, #0xc             ; 020CC198 0cd04de2
	ldr      r5, [pc, #0xb0]          ; 020CC19C b0509fe5
	ldr      r0, [r5]                 ; 020CC1A0 000095e5
	add      r0, r0, #0x300           ; 020CC1A4 030c80e2
	ldrsh    r1, [r0, #0x88]          ; 020CC1A8 f818d0e1
	cmp      r1, #0                   ; 020CC1AC 000051e3
	addeq    sp, sp, #0xc             ; 020CC1B0 0cd08d02
	popeq    {r3, r4, r5, r6, pc}     ; 020CC1B4 7880bd08
	mov      r4, #0                   ; 020CC1B8 0040a0e3
	strh     r4, [r0, #0x88]          ; 020CC1BC b848c0e1
	ldr      r0, [r5]                 ; 020CC1C0 000095e5
	add      r0, r0, #0x300           ; 020CC1C4 030c80e2
	strh     r4, [r0, #0x8c]          ; 020CC1C8 bc48c0e1
	ldr      r1, [r5]                 ; 020CC1CC 001095e5
	add      r0, r1, #0x300           ; 020CC1D0 030c81e2
	ldrsh    r0, [r0, #0x8a]          ; 020CC1D4 fa08d0e1
	cmp      r0, #0                   ; 020CC1D8 000050e3
	beq      .loc_020CC200            ; 020CC1DC 0700000a
	add      r0, r1, #0x338           ; 020CC1E0 ce0f81e2
	bl       CanvasClear              ; 020CC1E4 39f4feeb
	ldr      r0, [r5]                 ; 020CC1E8 000095e5
	add      r0, r0, #0x338           ; 020CC1EC ce0f80e2
	bl       GfxResourceFree          ; 020CC1F0 08f4feeb
	ldr      r0, [r5]                 ; 020CC1F4 000095e5
	add      r0, r0, #0x300           ; 020CC1F8 030c80e2
	strh     r4, [r0, #0x8a]          ; 020CC1FC ba48c0e1
.loc_020CC200:
	mov      r6, #0x20                ; 020CC200 2060a0e3
	str      r6, [sp]                 ; 020CC204 00608de5
	mov      r4, #0                   ; 020CC208 0040a0e3
	mov      r5, #0x18                ; 020CC20C 1850a0e3
	str      r5, [sp, #4]             ; 020CC210 04508de5
	mov      r0, r4                   ; 020CC214 0400a0e1
	mov      r2, r4                   ; 020CC218 0420a0e1
	mov      r3, r4                   ; 020CC21C 0430a0e1
	str      r4, [sp, #8]             ; 020CC220 08408de5
	mov      r1, #1                   ; 020CC224 0110a0e3
	bl       GfxDrawClipped           ; 020CC228 b1c4feeb
	str      r6, [sp]                 ; 020CC22C 00608de5
	str      r5, [sp, #4]             ; 020CC230 04508de5
	mov      r0, r4                   ; 020CC234 0400a0e1
	mov      r1, r4                   ; 020CC238 0410a0e1
	mov      r2, r4                   ; 020CC23C 0420a0e1
	mov      r3, r4                   ; 020CC240 0430a0e1
	str      r4, [sp, #8]             ; 020CC244 08408de5
	bl       GfxDrawClipped           ; 020CC248 a9c4feeb
	add      sp, sp, #0xc             ; 020CC24C 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020CC250 7880bde8
	.word    0x0223AFF0          ; 020CC254


Sub_020CC258::
; Leaf function (calls nothing)
; arm at 0x020CC258, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 020CC258 0c009fe5
	ldr      r0, [r0]                 ; 020CC25C 000090e5
	add      r0, r0, #0x300           ; 020CC260 030c80e2
	ldrsh    r0, [r0, #0x90]          ; 020CC264 f009d0e1
	bx       lr                       ; 020CC268 1eff2fe1
	.word    0x0223AFF0          ; 020CC26C


Sub_020CC270::
; Leaf function (calls nothing)
; arm at 0x020CC270, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 020CC270 0c009fe5
	ldr      r0, [r0]                 ; 020CC274 000090e5
	add      r0, r0, #0x300           ; 020CC278 030c80e2
	ldrsh    r0, [r0, #0x8e]          ; 020CC27C fe08d0e1
	bx       lr                       ; 020CC280 1eff2fe1
	.word    0x0223AFF0          ; 020CC284


QuestSub_020CC288::
; Leaf function (calls nothing)
; arm at 0x020CC288, 0x40 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x34]          ; 020CC288 34109fe5
	mov      r2, #0                   ; 020CC28C 0020a0e3
	ldr      r0, [r1]                 ; 020CC290 000091e5
	add      r0, r0, #0x300           ; 020CC294 030c80e2
	strh     r2, [r0, #0x88]          ; 020CC298 b828c0e1
	ldr      r0, [r1]                 ; 020CC29C 000091e5
	add      r0, r0, #0x300           ; 020CC2A0 030c80e2
	strh     r2, [r0, #0x8a]          ; 020CC2A4 ba28c0e1
	ldr      r0, [r1]                 ; 020CC2A8 000091e5
	add      r0, r0, #0x300           ; 020CC2AC 030c80e2
	strh     r2, [r0, #0x8c]          ; 020CC2B0 bc28c0e1
	ldr      r0, [r1]                 ; 020CC2B4 000091e5
	add      r0, r0, #0x300           ; 020CC2B8 030c80e2
	strh     r2, [r0, #0x8e]          ; 020CC2BC be28c0e1
	bx       lr                       ; 020CC2C0 1eff2fe1
	.word    0x0223AFF0          ; 020CC2C4


Sub_020CC2C8::
; General logic (not yet identified)
; arm at 0x020CC2C8, 0x48 bytes
; calls: CanvasClear, GfxResourceFree
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020CC2C8 10402de9
	ldr      r4, [pc, #0x38]          ; 020CC2CC 38409fe5
	ldr      r1, [r4]                 ; 020CC2D0 001094e5
	add      r0, r1, #0x300           ; 020CC2D4 030c81e2
	ldrsh    r0, [r0, #0x8a]          ; 020CC2D8 fa08d0e1
	cmp      r0, #0                   ; 020CC2DC 000050e3
	popeq    {r4, pc}                 ; 020CC2E0 1080bd08
	add      r0, r1, #0x338           ; 020CC2E4 ce0f81e2
	bl       CanvasClear              ; 020CC2E8 f8f3feeb
	ldr      r0, [r4]                 ; 020CC2EC 000094e5
	add      r0, r0, #0x338           ; 020CC2F0 ce0f80e2
	bl       GfxResourceFree          ; 020CC2F4 c7f3feeb
	ldr      r0, [r4]                 ; 020CC2F8 000094e5
	mov      r1, #0                   ; 020CC2FC 0010a0e3
	add      r0, r0, #0x300           ; 020CC300 030c80e2
	strh     r1, [r0, #0x8a]          ; 020CC304 ba18c0e1
	pop      {r4, pc}                 ; 020CC308 1080bde8
	.word    0x0223AFF0          ; 020CC30C


Sub_020CC310::
; Uses multiply instructions
; Contains a loop
; arm at 0x020CC310, 0x4E4 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC, Thunk_02088E5C, MsgCopyStringPack1Page5Slot0, CanvasDrawText, CanvasUpload, Sub_020CA4BC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CC310 f84f2de9
	sub      sp, sp, #0x70            ; 020CC314 70d04de2
	ldr      r4, [pc, #0x4c4]         ; 020CC318 c4449fe5
	; ptr 0x02140BF4
	ldr      r5, [pc, #0x4c4]         ; 020CC31C c4549fe5
	add      r3, sp, #0x18            ; 020CC320 18308de2
	mov      r8, #1                   ; 020CC324 0180a0e3
	mov      r7, #0                   ; 020CC328 0070a0e3
	mov      r2, #0xa                 ; 020CC32C 0a20a0e3
.loc_020CC330:
	ldrh     r0, [r5, #2]             ; 020CC330 b200d5e1
	ldrh     r1, [r5], #4             ; 020CC334 b410d5e0
	subs     r2, r2, #1               ; 020CC338 012052e2
	strh     r0, [r3, #2]             ; 020CC33C b200c3e1
	strh     r1, [r3], #4             ; 020CC340 b410c3e0
	bne      .loc_020CC330            ; 020CC344 f9ffff1a
	ldr      r0, [r4]                 ; 020CC348 000094e5
	mov      r6, #0                   ; 020CC34C 0060a0e3
	add      r0, r0, #0x300           ; 020CC350 030c80e2
	ldrsh    r1, [r0, #0x88]          ; 020CC354 f818d0e1
	mov      sb, r6                   ; 020CC358 0690a0e1
	mov      fp, r6                   ; 020CC35C 06b0a0e1
	cmp      r1, #0x64                ; 020CC360 640051e3
	beq      .loc_020CC380            ; 020CC364 0500000a
	cmp      r1, #0xc8                ; 020CC368 c80051e3
	beq      .loc_020CC4F8            ; 020CC36C 6100000a
	cmp      r1, #0xc9                ; 020CC370 c90051e3
	beq      .loc_020CC738            ; 020CC374 ef00000a
	add      sp, sp, #0x70            ; 020CC378 70d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CC37C f88fbde8
.loc_020CC380:
	mov      sb, #0x3d                ; 020CC380 3d90a0e3
	mov      r0, sb                   ; 020CC384 0900a0e1
	bl       ImageLoad                ; 020CC388 66effeeb
	mov      r3, #0x1f                ; 020CC38C 1f30a0e3
	mov      r2, #0x1a                ; 020CC390 1a20a0e3
	mov      r1, #0xa                 ; 020CC394 0a10a0e3
	mov      r5, #2                   ; 020CC398 0250a0e3
	mov      r0, #6                   ; 020CC39C 0600a0e3
	strh     r3, [sp, #0x12]          ; 020CC3A0 b231cde1
	strh     r2, [sp, #0x14]          ; 020CC3A4 b421cde1
	strh     r1, [sp, #0x16]          ; 020CC3A8 b611cde1
	strh     r0, [sp, #0xe]           ; 020CC3AC be00cde1
	strh     r6, [sp, #0x10]          ; 020CC3B0 b061cde1
	strh     r5, [sp, #0xc]           ; 020CC3B4 bc50cde1
	add      r0, sp, #0x10            ; 020CC3B8 10008de2
	str      r5, [sp]                 ; 020CC3BC 00508de5
	str      r0, [sp, #4]             ; 020CC3C0 04008de5
	add      r3, sp, #0xc             ; 020CC3C4 0c308de2
	str      r3, [sp, #8]             ; 020CC3C8 08308de5
	mov      r0, r6                   ; 020CC3CC 0600a0e1
	mov      r1, r8                   ; 020CC3D0 0810a0e1
	mov      r2, sb                   ; 020CC3D4 0920a0e1
	mov      r3, r6                   ; 020CC3D8 0630a0e1
	bl       Sub_02087A48             ; 020CC3DC 99edfeeb
	mov      r0, sb                   ; 020CC3E0 0900a0e1
	bl       Sub_020881FC             ; 020CC3E4 84effeeb
	ldr      fp, [r4]                 ; 020CC3E8 00b094e5
	add      r0, fp, #0x300           ; 020CC3EC 030c8be2
	ldrsh    r0, [r0, #0x8a]          ; 020CC3F0 fa08d0e1
	cmp      r0, #0                   ; 020CC3F4 000050e3
	bne      .loc_020CC458            ; 020CC3F8 1600001a
	mov      sl, #3                   ; 020CC3FC 03a0a0e3
	mov      sb, #0x18                ; 020CC400 1890a0e3
	mov      r3, #8                   ; 020CC404 0830a0e3
	mov      r2, #7                   ; 020CC408 0720a0e3
	add      r1, sp, #0x40            ; 020CC40C 40108de2
	add      r0, fp, #0x338           ; 020CC410 ce0f8be2
	str      r6, [sp, #0x40]          ; 020CC414 40608de5
	str      r6, [sp, #0x44]          ; 020CC418 44608de5
	str      r6, [sp, #0x48]          ; 020CC41C 48608de5
	str      r8, [sp, #0x4c]          ; 020CC420 4c808de5
	str      r8, [sp, #0x50]          ; 020CC424 50808de5
	str      sl, [sp, #0x54]          ; 020CC428 54a08de5
	str      r8, [sp, #0x5c]          ; 020CC42C 5c808de5
	str      r6, [sp, #0x58]          ; 020CC430 58608de5
	strh     sb, [sp, #0x60]          ; 020CC434 b096cde1
	strh     r3, [sp, #0x62]          ; 020CC438 b236cde1
	strh     sl, [sp, #0x64]          ; 020CC43C b4a6cde1
	strh     r2, [sp, #0x66]          ; 020CC440 b626cde1
	strh     r5, [sp, #0x68]          ; 020CC444 b856cde1
	bl       Thunk_02088E5C           ; 020CC448 83f2feeb
	ldr      r0, [r4]                 ; 020CC44C 000094e5
	add      r0, r0, #0x300           ; 020CC450 030c80e2
	strh     r8, [r0, #0x8a]          ; 020CC454 ba88c0e1
.loc_020CC458:
	ldr      r4, [pc, #0x384]         ; 020CC458 84439fe5
	mov      r8, #0                   ; 020CC45C 0080a0e3
	mvn      r5, #0                   ; 020CC460 0050e0e3
	mov      sl, #0x32                ; 020CC464 32a0a0e3
.loc_020CC468:
	ldr      r0, [r4]                 ; 020CC468 000094e5
	smulbb   sb, r8, sl               ; 020CC46C 880a69e1
	add      r1, r0, #0x398           ; 020CC470 e61f80e2
	add      r0, r8, #6               ; 020CC474 060088e2
	add      r1, r1, sb               ; 020CC478 091081e0
	bl       MsgCopyStringPack1Page5Slot0 ; 020CC47C 0cffffeb
	ldr      r6, [r4]                 ; 020CC480 006094e5
	mov      r1, r7                   ; 020CC484 0710a0e1
	add      r0, r6, #0x398           ; 020CC488 e60f86e2
	mov      r3, r7                   ; 020CC48C 0730a0e1
	add      r2, r0, sb               ; 020CC490 092080e0
	str      r5, [sp]                 ; 020CC494 00508de5
	add      r0, r6, #0x338           ; 020CC498 ce0f86e2
	str      r2, [sp, #4]             ; 020CC49C 04208de5
	lsl      r2, r8, #4               ; 020CC4A0 0822a0e1
	bl       CanvasDrawText           ; 020CC4A4 74f3feeb
	add      r0, r6, #0x338           ; 020CC4A8 ce0f86e2
	bl       CanvasUpload             ; 020CC4AC 7cf3feeb
	add      r0, r8, #1               ; 020CC4B0 010088e2
	lsl      r0, r0, #0x10            ; 020CC4B4 0008a0e1
	asr      r8, r0, #0x10            ; 020CC4B8 4088a0e1
	cmp      r8, #4                   ; 020CC4BC 040058e3
	blt      .loc_020CC468            ; 020CC4C0 e8ffffba
	ldr      r1, [pc, #0x318]         ; 020CC4C4 18139fe5
	mov      r2, #0xc8                ; 020CC4C8 c820a0e3
	ldr      r0, [r1]                 ; 020CC4CC 000091e5
	add      sp, sp, #0x70            ; 020CC4D0 70d08de2
	add      r0, r0, #0x300           ; 020CC4D4 030c80e2
	strh     r2, [r0, #0x88]          ; 020CC4D8 b828c0e1
	ldr      r0, [r1]                 ; 020CC4DC 000091e5
	add      r0, r0, #0x300           ; 020CC4E0 030c80e2
	strh     r7, [r0, #0x8c]          ; 020CC4E4 bc78c0e1
	ldr      r0, [r1]                 ; 020CC4E8 000091e5
	add      r0, r0, #0x300           ; 020CC4EC 030c80e2
	strh     r7, [r0, #0x96]          ; 020CC4F0 b679c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CC4F4 f88fbde8
.loc_020CC4F8:
	strh     r6, [r0, #0x90]          ; 020CC4F8 b069c0e1
	ldr      r0, [r4]                 ; 020CC4FC 000094e5
	add      sl, sp, #0x18            ; 020CC500 18a08de2
	add      r0, r0, #0x300           ; 020CC504 030c80e2
	strh     r6, [r0, #0x92]          ; 020CC508 b269c0e1
	ldr      r1, [r4]                 ; 020CC50C 001094e5
	mov      r0, sl                   ; 020CC510 0a00a0e1
	add      r2, r1, #0x300           ; 020CC514 032c81e2
	mov      r1, #2                   ; 020CC518 0210a0e3
	strh     r6, [r2, #0x94]          ; 020CC51C b469c2e1
	bl       Sub_020CA4BC             ; 020CC520 e5f7ffeb
	mov      r5, r0                   ; 020CC524 0050a0e1
	mov      r0, sl                   ; 020CC528 0a00a0e1
	mov      r1, #3                   ; 020CC52C 0310a0e3
	bl       Sub_020CA4BC             ; 020CC530 e1f7ffeb
	ldr      r1, [r4]                 ; 020CC534 001094e5
	add      r2, r1, #0x300           ; 020CC538 032c81e2
	ldrsh    r2, [r2, #0x8e]          ; 020CC53C fe28d2e1
	cmp      r0, r2                   ; 020CC540 020050e1
	addeq    r0, r6, #1               ; 020CC544 01008602
	lsleq    r0, r0, #0x10            ; 020CC548 0008a001
	asreq    r6, r0, #0x10            ; 020CC54C 4068a001
	moveq    fp, r6                   ; 020CC550 06b0a001
	cmn      r5, #1                   ; 020CC554 010075e3
	cmpne    r2, r5                   ; 020CC558 05005211
	addne    r0, r1, #0x300           ; 020CC55C 030c8112
	addne    r2, r6, #1               ; 020CC560 01208612
	lslne    r1, r2, #0x10            ; 020CC564 0218a011
	asrne    r6, r1, #0x10            ; 020CC568 4168a011
	strhne   r5, [r0, #0x8e]          ; 020CC56C be58c011
	cmp      r6, #0                   ; 020CC570 000056e3
	ldreq    r0, [r4]                 ; 020CC574 00009405
	addeq    r0, r0, #0x300           ; 020CC578 030c8002
	ldrsheq  r0, [r0, #0x8c]          ; 020CC57C fc08d001
	cmpeq    r0, #0                   ; 020CC580 00005003
	bne      .loc_020CC610            ; 020CC584 2100001a
	bl       Thunk_0207A3E0           ; 020CC588 94b7feeb
	tst      r0, #0x40                ; 020CC58C 400010e3
	beq      .loc_020CC5BC            ; 020CC590 0900000a
	ldr      r0, [r4]                 ; 020CC594 000094e5
	add      r1, r0, #0x300           ; 020CC598 031c80e2
	ldrsh    r0, [r1, #0x8e]          ; 020CC59C fe08d1e1
	cmp      r0, #0                   ; 020CC5A0 000050e3
	beq      .loc_020CC610            ; 020CC5A4 1900000a
	sub      r2, r0, #1               ; 020CC5A8 012040e2
.loc_020CC5AC:
	mov      r0, #0                   ; 020CC5AC 0000a0e3
	strh     r2, [r1, #0x8e]          ; 020CC5B0 be28c1e1
	bl       SoundEffectPlay          ; 020CC5B4 06fffeeb
	b        .loc_020CC610            ; 020CC5B8 140000ea
.loc_020CC5BC:
	bl       Thunk_0207A3E0           ; 020CC5BC 87b7feeb
	tst      r0, #0x80                ; 020CC5C0 800010e3
	beq      .loc_020CC5E4            ; 020CC5C4 0600000a
	ldr      r0, [r4]                 ; 020CC5C8 000094e5
	add      r1, r0, #0x300           ; 020CC5CC 031c80e2
	ldrsh    r0, [r1, #0x8e]          ; 020CC5D0 fe08d1e1
	cmp      r0, #3                   ; 020CC5D4 030050e3
	bge      .loc_020CC610            ; 020CC5D8 0c0000aa
	add      r2, r0, #1               ; 020CC5DC 012080e2
	b        .loc_020CC5AC            ; 020CC5E0 f1ffffea
.loc_020CC5E4:
	bl       PadGetPressed            ; 020CC5E4 75b7feeb
	tst      r0, #1                   ; 020CC5E8 010010e3
	addne    r0, fp, #1               ; 020CC5EC 01008b12
	lslne    r0, r0, #0x10            ; 020CC5F0 0008a011
	asrne    fp, r0, #0x10            ; 020CC5F4 40b8a011
	bne      .loc_020CC610            ; 020CC5F8 0400001a
	bl       PadGetPressed            ; 020CC5FC 6fb7feeb
	tst      r0, #2                   ; 020CC600 020010e3
	addne    r0, sb, #1               ; 020CC604 01008912
	lslne    r0, r0, #0x10            ; 020CC608 0008a011
	asrne    sb, r0, #0x10            ; 020CC60C 4098a011
.loc_020CC610:
	ldr      r0, [r4]                 ; 020CC610 000094e5
	ldr      r5, [pc, #0x1d0]         ; 020CC614 d0519fe5
	add      r0, r0, #0x300           ; 020CC618 030c80e2
	ldrsh    r1, [r0, #0x96]          ; 020CC61C f619d0e1
	mov      sl, #0                   ; 020CC620 00a0a0e3
	add      r1, r1, #1               ; 020CC624 011081e2
	strh     r1, [r0, #0x96]          ; 020CC628 b619c0e1
	ldr      r0, [r4]                 ; 020CC62C 000094e5
	add      r0, r0, #0x300           ; 020CC630 030c80e2
	ldrsh    r0, [r0, #0x96]          ; 020CC634 f609d0e1
	asr      r0, r0, #1               ; 020CC638 c000a0e1
	and      r1, r0, #0xf             ; 020CC63C 0f1000e2
	tst      r0, #0x10                ; 020CC640 100010e3
	rsbne    r0, r1, #0xf             ; 020CC644 0f006112
	lslne    r0, r0, #0x10            ; 020CC648 0008a011
	asrne    r1, r0, #0x10            ; 020CC64C 4018a011
	add      r0, r1, #0xf             ; 020CC650 0f0081e2
	orr      r0, r0, r0, lsl #5       ; 020CC654 800280e1
	orr      r0, r0, #0x7c00          ; 020CC658 1f0b80e3
	lsl      r0, r0, #0x10            ; 020CC65C 0008a0e1
	lsr      r6, r0, #0x10            ; 020CC660 2068a0e1
.loc_020CC664:
	ldr      r0, [r4]                 ; 020CC664 000094e5
	mov      r2, r8                   ; 020CC668 0820a0e1
	add      r0, r0, #0x300           ; 020CC66C 030c80e2
	ldrsh    r0, [r0, #0x8e]          ; 020CC670 fe08d0e1
	cmp      sl, r0                   ; 020CC674 00005ae1
	mov      r0, r7                   ; 020CC678 0700a0e1
	bne      .loc_020CC688            ; 020CC67C 0100001a
	mov      r3, r6                   ; 020CC680 0630a0e1
	b        .loc_020CC68C            ; 020CC684 000000ea
.loc_020CC688:
	mov      r3, r5                   ; 020CC688 0530a0e1
.loc_020CC68C:
	add      r1, sl, #0x31            ; 020CC68C 31108ae2
	bl       Sub_0207EF80             ; 020CC690 3acafeeb
	add      r0, sl, #1               ; 020CC694 01008ae2
	lsl      r0, r0, #0x10            ; 020CC698 0008a0e1
	asr      sl, r0, #0x10            ; 020CC69C 40a8a0e1
	cmp      sl, #4                   ; 020CC6A0 04005ae3
	blt      .loc_020CC664            ; 020CC6A4 eeffffba
	cmp      sb, #0                   ; 020CC6A8 000059e3
	ldr      r4, [pc, #0x130]         ; 020CC6AC 30419fe5
	beq      .loc_020CC6F8            ; 020CC6B0 1000000a
	ldr      r0, [r4]                 ; 020CC6B4 000094e5
	mvn      r1, #0                   ; 020CC6B8 0010e0e3
	add      r0, r0, #0x300           ; 020CC6BC 030c80e2
	strh     r1, [r0, #0x92]          ; 020CC6C0 b219c0e1
	ldr      r0, [r4]                 ; 020CC6C4 000094e5
	mov      r1, #3                   ; 020CC6C8 0310a0e3
	add      r0, r0, #0x300           ; 020CC6CC 030c80e2
	strh     r1, [r0, #0x8e]          ; 020CC6D0 be18c0e1
	mov      r0, #2                   ; 020CC6D4 0200a0e3
	bl       SoundEffectPlay          ; 020CC6D8 bdfefeeb
	ldr      r0, [r4]                 ; 020CC6DC 000094e5
	add      sp, sp, #0x70            ; 020CC6E0 70d08de2
	add      r0, r0, #0x300           ; 020CC6E4 030c80e2
	ldrsh    r1, [r0, #0x88]          ; 020CC6E8 f818d0e1
	add      r1, r1, #1               ; 020CC6EC 011081e2
	strh     r1, [r0, #0x88]          ; 020CC6F0 b818c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CC6F4 f88fbde8
.loc_020CC6F8:
	cmp      fp, #0                   ; 020CC6F8 00005be3
	addeq    sp, sp, #0x70            ; 020CC6FC 70d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CC700 f88fbd08
	ldr      r0, [r4]                 ; 020CC704 000094e5
	mvn      r1, #1                   ; 020CC708 0110e0e3
	add      r0, r0, #0x300           ; 020CC70C 030c80e2
	strh     r1, [r0, #0x92]          ; 020CC710 b219c0e1
	ldr      r1, [r4]                 ; 020CC714 001094e5
	mov      r0, #1                   ; 020CC718 0100a0e3
	add      r1, r1, #0x300           ; 020CC71C 031c81e2
	ldrsh    r2, [r1, #0x88]          ; 020CC720 f828d1e1
	add      r2, r2, #1               ; 020CC724 012082e2
	strh     r2, [r1, #0x88]          ; 020CC728 b828c1e1
	bl       SoundEffectPlay          ; 020CC72C a8fefeeb
	add      sp, sp, #0x70            ; 020CC730 70d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CC734 f88fbde8
.loc_020CC738:
	ldrsh    r1, [r0, #0x94]          ; 020CC738 f419d0e1
	add      r1, r1, #1               ; 020CC73C 011081e2
	strh     r1, [r0, #0x94]          ; 020CC740 b419c0e1
	ldr      r0, [r4]                 ; 020CC744 000094e5
	add      r0, r0, #0x300           ; 020CC748 030c80e2
	ldrsh    r1, [r0, #0x94]          ; 020CC74C f419d0e1
	cmp      r1, #0x10                ; 020CC750 100051e3
	ble      .loc_020CC774            ; 020CC754 060000da
	ldrsh    r1, [r0, #0x92]          ; 020CC758 f219d0e1
	strh     r1, [r0, #0x90]          ; 020CC75C b019c0e1
	ldr      r0, [r4]                 ; 020CC760 000094e5
	add      r0, r0, #0x300           ; 020CC764 030c80e2
	ldrsh    r1, [r0, #0x88]          ; 020CC768 f818d0e1
	add      r1, r1, #1               ; 020CC76C 011081e2
	strh     r1, [r0, #0x88]          ; 020CC770 b818c0e1
.loc_020CC774:
	ldr      r5, [pc, #0x70]          ; 020CC774 70509fe5
	ldr      r6, [pc, #0x70]          ; 020CC778 70609fe5
	mov      sb, #0                   ; 020CC77C 0090a0e3
.loc_020CC780:
	ldr      r0, [r4]                 ; 020CC780 000094e5
	add      r0, r0, #0x300           ; 020CC784 030c80e2
	ldrsh    r1, [r0, #0x8e]          ; 020CC788 fe18d0e1
	cmp      sb, r1                   ; 020CC78C 010059e1
	bne      .loc_020CC7B4            ; 020CC790 0700001a
	ldrsh    r0, [r0, #0x94]          ; 020CC794 f409d0e1
	asr      r0, r0, #2               ; 020CC798 4001a0e1
	tst      r0, #1                   ; 020CC79C 010010e3
	beq      .loc_020CC7B4            ; 020CC7A0 0300000a
	mov      r0, r7                   ; 020CC7A4 0700a0e1
	mov      r2, r8                   ; 020CC7A8 0820a0e1
	mov      r3, r6                   ; 020CC7AC 0630a0e1
	b        .loc_020CC7C0            ; 020CC7B0 020000ea
.loc_020CC7B4:
	mov      r0, r7                   ; 020CC7B4 0700a0e1
	mov      r2, r8                   ; 020CC7B8 0820a0e1
	mov      r3, r5                   ; 020CC7BC 0530a0e1
.loc_020CC7C0:
	add      r1, sb, #0x31            ; 020CC7C0 311089e2
	bl       Sub_0207EF80             ; 020CC7C4 edc9feeb
	add      r0, sb, #1               ; 020CC7C8 010089e2
	lsl      r0, r0, #0x10            ; 020CC7CC 0008a0e1
	asr      sb, r0, #0x10            ; 020CC7D0 4098a0e1
	cmp      sb, #4                   ; 020CC7D4 040059e3
	blt      .loc_020CC780            ; 020CC7D8 e8ffffba
	add      sp, sp, #0x70            ; 020CC7DC 70d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CC7E0 f88fbde8
	.word    0x0223AFF0          ; 020CC7E4
	.word    0x02140BF4          ; 020CC7E8
	.word    0x00006920          ; 020CC7EC
	.word    0x00007FFF          ; 020CC7F0


QuestSub_020CC7F4::
; Contains a loop
; arm at 0x020CC7F4, 0x68 bytes
; calls: Memset_020CA784
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020CC7F4 08402de9
	ldr      r3, [pc, #0x58]          ; 020CC7F8 58309fe5
	mov      ip, #0                   ; 020CC7FC 00c0a0e3
	ldr      r0, [r3]                 ; 020CC800 000093e5
	add      r0, r0, #0x300           ; 020CC804 030c80e2
	strh     ip, [r0, #0x28]          ; 020CC808 b8c2c0e1
	ldr      r0, [r3]                 ; 020CC80C 000093e5
	add      r0, r0, #0x300           ; 020CC810 030c80e2
	strh     ip, [r0, #0x2a]          ; 020CC814 bac2c0e1
	mov      r0, ip                   ; 020CC818 0c00a0e1
.loc_020CC81C:
	ldr      r2, [r3]                 ; 020CC81C 002093e5
	add      r1, ip, #1               ; 020CC820 01108ce2
	add      ip, r2, ip, lsl #1       ; 020CC824 8cc082e0
	lsl      r2, r1, #0x10            ; 020CC828 0128a0e1
	add      r1, ip, #0x300           ; 020CC82C 031c8ce2
	asr      ip, r2, #0x10            ; 020CC830 42c8a0e1
	strh     r0, [r1, #0x18]          ; 020CC834 b801c1e1
	cmp      ip, #8                   ; 020CC838 08005ce3
	blt      .loc_020CC81C            ; 020CC83C f6ffffba
	ldr      r2, [pc, #0x10]          ; 020CC840 10209fe5
	mov      r1, #0xa                 ; 020CC844 0a10a0e3
	ldr      r2, [r2]                 ; 020CC848 002092e5
	add      r2, r2, #0x6c            ; 020CC84C 6c2082e2
	bl       Memset_020CA784          ; 020CC850 cbf7ffeb
	pop      {r3, pc}                 ; 020CC854 0880bde8
	.word    0x0223AFF0          ; 020CC858


Thunk_020CC85C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CC85C, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020CC85C 00c09fe5
	bx       ip                       ; 020CC860 1cff2fe1
	; func pointer -> Sub_020CC868
	.word    0x020CC868          ; 020CC864


Sub_020CC868::
; Uses multiply instructions
; Contains a loop
; arm at 0x020CC868, 0x9C bytes
; calls: Sub_020CA888, CanvasClear, GfxResourceFree
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020CC868 f0412de9
	ldr      r4, [pc, #0x8c]          ; 020CC86C 8c409fe5
	mov      r7, #0                   ; 020CC870 0070a0e3
	ldr      r1, [r4]                 ; 020CC874 001094e5
	mov      r0, r7                   ; 020CC878 0700a0e1
	add      r2, r1, #0x6c            ; 020CC87C 6c2081e2
	mov      r1, #0xa                 ; 020CC880 0a10a0e3
	bl       Sub_020CA888             ; 020CC884 fff7ffeb
	mov      r5, r7                   ; 020CC888 0750a0e1
	mov      r8, #0x50                ; 020CC88C 5080a0e3
.loc_020CC890:
	ldr      r1, [r4]                 ; 020CC890 001094e5
	add      r0, r1, r7, lsl #1       ; 020CC894 870081e0
	add      r0, r0, #0x300           ; 020CC898 030c80e2
	ldrsh    r0, [r0, #0x18]          ; 020CC89C f801d0e1
	cmp      r0, #0                   ; 020CC8A0 000050e3
	beq      .loc_020CC8C8            ; 020CC8A4 0700000a
	mul      r6, r7, r8               ; 020CC8A8 970806e0
	add      r0, r1, #0x98            ; 020CC8AC 980081e2
	add      r0, r0, r6               ; 020CC8B0 060080e0
	bl       CanvasClear              ; 020CC8B4 85f2feeb
	ldr      r0, [r4]                 ; 020CC8B8 000094e5
	add      r0, r0, #0x98            ; 020CC8BC 980080e2
	add      r0, r0, r6               ; 020CC8C0 060080e0
	bl       GfxResourceFree          ; 020CC8C4 53f2feeb
.loc_020CC8C8:
	ldr      r1, [r4]                 ; 020CC8C8 001094e5
	add      r0, r7, #1               ; 020CC8CC 010087e2
	add      r2, r1, r7, lsl #1       ; 020CC8D0 872081e0
	lsl      r1, r0, #0x10            ; 020CC8D4 0018a0e1
	add      r0, r2, #0x300           ; 020CC8D8 030c82e2
	asr      r7, r1, #0x10            ; 020CC8DC 4178a0e1
	strh     r5, [r0, #0x18]          ; 020CC8E0 b851c0e1
	cmp      r7, #8                   ; 020CC8E4 080057e3
	blt      .loc_020CC890            ; 020CC8E8 e8ffffba
	ldr      r0, [pc, #0xc]           ; 020CC8EC 0c009fe5
	ldr      r0, [r0]                 ; 020CC8F0 000090e5
	add      r0, r0, #0x300           ; 020CC8F4 030c80e2
	strh     r5, [r0, #0x28]          ; 020CC8F8 b852c0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020CC8FC f081bde8
	.word    0x0223AFF0          ; 020CC900


Sub_020CC904::
; Leaf function (calls nothing)
; arm at 0x020CC904, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 020CC904 18009fe5
	ldr      r0, [r0]                 ; 020CC908 000090e5
	add      r0, r0, #0x300           ; 020CC90C 030c80e2
	ldrsh    r1, [r0, #0x28]          ; 020CC910 f812d0e1
	cmp      r1, #0                   ; 020CC914 000051e3
	moveq    r1, #0x64                ; 020CC918 6410a003
	strheq   r1, [r0, #0x28]          ; 020CC91C b812c001
	bx       lr                       ; 020CC920 1eff2fe1
	.word    0x0223AFF0          ; 020CC924


Sub_020CC928::
; Leaf function (calls nothing)
; arm at 0x020CC928, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 020CC928 0c009fe5
	ldr      r0, [r0]                 ; 020CC92C 000090e5
	add      r0, r0, #0x300           ; 020CC930 030c80e2
	ldrsh    r0, [r0, #0x32]          ; 020CC934 f203d0e1
	bx       lr                       ; 020CC938 1eff2fe1
	.word    0x0223AFF0          ; 020CC93C


Sub_020CC940::
; Leaf function (calls nothing)
; arm at 0x020CC940, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 020CC940 1c009fe5
	ldr      r0, [r0]                 ; 020CC944 000090e5
	add      r0, r0, #0x300           ; 020CC948 030c80e2
	ldrsh    r1, [r0, #0x2c]          ; 020CC94C fc12d0e1
	ldrsh    r0, [r0, #0x2e]          ; 020CC950 fe02d0e1
	add      r0, r1, r0               ; 020CC954 000081e0
	lsl      r0, r0, #0x10            ; 020CC958 0008a0e1
	asr      r0, r0, #0x10            ; 020CC95C 4008a0e1
	bx       lr                       ; 020CC960 1eff2fe1
	.word    0x0223AFF0          ; 020CC964


Sub_020CC968::
; Leaf function (calls nothing)
; arm at 0x020CC968, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 020CC968 0c109fe5
	ldr      r1, [r1]                 ; 020CC96C 001091e5
	add      r1, r1, #0x300           ; 020CC970 031c81e2
	strh     r0, [r1, #0x34]          ; 020CC974 b403c1e1
	bx       lr                       ; 020CC978 1eff2fe1
	.word    0x0223AFF0          ; 020CC97C


Sub_020CC980::
; Leaf function (calls nothing)
; arm at 0x020CC980, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020CC980 10009fe5
	mov      r1, #1                   ; 020CC984 0110a0e3
	ldr      r0, [r0]                 ; 020CC988 000090e5
	add      r0, r0, #0x300           ; 020CC98C 030c80e2
	strh     r1, [r0, #0x2a]          ; 020CC990 ba12c0e1
	bx       lr                       ; 020CC994 1eff2fe1
	.word    0x0223AFF0          ; 020CC998


Sub_020CC99C::
; Uses multiply instructions
; Contains a loop
; arm at 0x020CC99C, 0x4DC bytes
; calls: CanvasClear, GfxResourceFree, ImageLoad, Sub_020CBF94, QuestCanAccept, QuestIsFinished, Sub_02087A48, Sub_020881FC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CC99C f84f2de9
	sub      sp, sp, #0x48            ; 020CC9A0 48d04de2
	ldr      r4, [pc, #0x4c8]         ; 020CC9A4 c8449fe5
	mov      sb, #0                   ; 020CC9A8 0090a0e3
	ldr      r0, [r4]                 ; 020CC9AC 000094e5
	mov      fp, #0x50                ; 020CC9B0 50b0a0e3
	add      r0, r0, #0x300           ; 020CC9B4 030c80e2
	ldrsh    r7, [r0, #0x30]          ; 020CC9B8 f073d0e1
	mov      r8, #2                   ; 020CC9BC 0280a0e3
	mov      r5, #0                   ; 020CC9C0 0050a0e3
	cmp      r7, #4                   ; 020CC9C4 040057e3
	movgt    r7, #4                   ; 020CC9C8 0470a0c3
	mov      sl, sb                   ; 020CC9CC 09a0a0e1
.loc_020CC9D0:
	ldr      r1, [r4]                 ; 020CC9D0 001094e5
	add      r0, r1, sb, lsl #1       ; 020CC9D4 890081e0
	add      r0, r0, #0x300           ; 020CC9D8 030c80e2
	ldrsh    r0, [r0, #0x18]          ; 020CC9DC f801d0e1
	cmp      r0, #0                   ; 020CC9E0 000050e3
	beq      .loc_020CCA08            ; 020CC9E4 0700000a
	mul      r6, sb, fp               ; 020CC9E8 990b06e0
	add      r0, r1, #0x98            ; 020CC9EC 980081e2
	add      r0, r0, r6               ; 020CC9F0 060080e0
	bl       CanvasClear              ; 020CC9F4 35f2feeb
	ldr      r0, [r4]                 ; 020CC9F8 000094e5
	add      r0, r0, #0x98            ; 020CC9FC 980080e2
	add      r0, r0, r6               ; 020CCA00 060080e0
	bl       GfxResourceFree          ; 020CCA04 03f2feeb
.loc_020CCA08:
	ldr      r1, [r4]                 ; 020CCA08 001094e5
	add      r0, sb, #1               ; 020CCA0C 010089e2
	add      r2, r1, sb, lsl #1       ; 020CCA10 892081e0
	lsl      r1, r0, #0x10            ; 020CCA14 0018a0e1
	add      r0, r2, #0x300           ; 020CCA18 030c82e2
	asr      sb, r1, #0x10            ; 020CCA1C 4198a0e1
	strh     sl, [r0, #0x18]          ; 020CCA20 b8a1c0e1
	cmp      sb, #8                   ; 020CCA24 080059e3
	blt      .loc_020CC9D0            ; 020CCA28 e8ffffba
	mov      r0, #0x3d                ; 020CCA2C 3d00a0e3
	bl       ImageLoad                ; 020CCA30 bcedfeeb
	cmp      r7, #0                   ; 020CCA34 000057e3
	ble      .loc_020CCAF0            ; 020CCA38 2c0000da
	add      r6, sp, #0x10            ; 020CCA3C 10608de2
	add      fp, sp, #0xc             ; 020CCA40 0cb08de2
.loc_020CCA44:
	ldr      r0, [r4]                 ; 020CCA44 000094e5
	add      r0, r0, #0x300           ; 020CCA48 030c80e2
	ldrsh    r0, [r0, #0x2e]          ; 020CCA4C fe02d0e1
	add      r0, r0, sl               ; 020CCA50 0a0080e0
	lsl      r0, r0, #0x10            ; 020CCA54 0008a0e1
	asr      r0, r0, #0x10            ; 020CCA58 4008a0e1
	bl       Sub_020CBF94             ; 020CCA5C 4cfdffeb
	movs     sb, r0                   ; 020CCA60 0090b0e1
	bmi      .loc_020CCADC            ; 020CCA64 1c00004a
	strh     r8, [sp, #0xc]           ; 020CCA68 bc80cde1
	add      r1, sl, sl, lsl #2       ; 020CCA6C 0a118ae0
	add      r1, r1, #1               ; 020CCA70 011081e2
	strh     r1, [sp, #0xe]           ; 020CCA74 be10cde1
	bl       QuestCanAccept           ; 020CCA78 292600eb
	cmp      r0, #1                   ; 020CCA7C 010050e3
	beq      .loc_020CCA94            ; 020CCA80 0300000a
	mov      r0, sb                   ; 020CCA84 0900a0e1
	bl       QuestIsFinished          ; 020CCA88 a22500eb
	cmp      r0, #0                   ; 020CCA8C 000050e3
	beq      .loc_020CCAA4            ; 020CCA90 0300000a
.loc_020CCA94:
	mov      r0, #1                   ; 020CCA94 0100a0e3
	strh     r0, [sp, #0x10]          ; 020CCA98 b001cde1
	mov      r0, #0xb                 ; 020CCA9C 0b00a0e3
	b        .loc_020CCAAC            ; 020CCAA0 010000ea
.loc_020CCAA4:
	strh     r5, [sp, #0x10]          ; 020CCAA4 b051cde1
	mov      r0, #0x29                ; 020CCAA8 2900a0e3
.loc_020CCAAC:
	strh     r0, [sp, #0x12]          ; 020CCAAC b201cde1
	mov      r0, #0x1b                ; 020CCAB0 1b00a0e3
	strh     r0, [sp, #0x14]          ; 020CCAB4 b401cde1
	mov      r0, #4                   ; 020CCAB8 0400a0e3
	strh     r0, [sp, #0x16]          ; 020CCABC b601cde1
	str      r8, [sp]                 ; 020CCAC0 00808de5
	mov      r0, r5                   ; 020CCAC4 0500a0e1
	mov      r1, r8                   ; 020CCAC8 0810a0e1
	mov      r2, #0x3d                ; 020CCACC 3d20a0e3
	mov      r3, r5                   ; 020CCAD0 0530a0e1
	stmib    sp, {r6, fp}             ; 020CCAD4 40088de9
	bl       Sub_02087A48             ; 020CCAD8 daebfeeb
.loc_020CCADC:
	add      r0, sl, #1               ; 020CCADC 01008ae2
	lsl      r0, r0, #0x10            ; 020CCAE0 0008a0e1
	cmp      r7, r0, asr #16          ; 020CCAE4 400857e1
	asr      sl, r0, #0x10            ; 020CCAE8 40a8a0e1
	bgt      .loc_020CCA44            ; 020CCAEC d4ffffca
.loc_020CCAF0:
	mov      r0, #0x3d                ; 020CCAF0 3d00a0e3
	mov      fp, #0                   ; 020CCAF4 00b0a0e3
	mov      r6, #2                   ; 020CCAF8 0260a0e3
	ldr      r4, [pc, #0x370]         ; 020CCAFC 70439fe5
	bl       Sub_020881FC             ; 020CCB00 bdedfeeb
	cmp      r7, #0                   ; 020CCB04 000057e3
	mov      sb, #0x80                ; 020CCB08 8090a0e3
	mov      sl, fp                   ; 020CCB0C 0ba0a0e1
	ble      .loc_020CCC20            ; 020CCB10 420000da
	mvn      r5, #0                   ; 020CCB14 0050e0e3
.loc_020CCB18:
	ldr      r1, [r4]                 ; 020CCB18 001094e5
	add      r0, r1, sl, lsl #1       ; 020CCB1C 8a0081e0
	add      r0, r0, #0x300           ; 020CCB20 030c80e2
	ldrsh    r0, [r0, #0x18]          ; 020CCB24 f801d0e1
	cmp      r0, #0                   ; 020CCB28 000050e3
	bne      .loc_020CCC0C            ; 020CCB2C 3600001a
	add      r0, r1, #0x300           ; 020CCB30 030c81e2
	ldrsh    r0, [r0, #0x2e]          ; 020CCB34 fe02d0e1
	add      r0, r0, sl               ; 020CCB38 0a0080e0
	lsl      r0, r0, #0x10            ; 020CCB3C 0008a0e1
	asr      r0, r0, #0x10            ; 020CCB40 4008a0e1
	bl       Sub_020CBF94             ; 020CCB44 12fdffeb
	movs     r8, r0                   ; 020CCB48 0080b0e1
	bmi      .loc_020CCC0C            ; 020CCB4C 2e00004a
	str      fp, [sp, #0x18]          ; 020CCB50 18b08de5
	str      r6, [sp, #0x1c]          ; 020CCB54 1c608de5
	str      fp, [sp, #0x20]          ; 020CCB58 20b08de5
	str      r5, [sp, #0x24]          ; 020CCB5C 24508de5
	bl       QuestCanAccept           ; 020CCB60 ef2500eb
	cmp      r0, #1                   ; 020CCB64 010050e3
	beq      .loc_020CCB7C            ; 020CCB68 0300000a
	mov      r0, r8                   ; 020CCB6C 0800a0e1
	bl       QuestIsFinished          ; 020CCB70 682500eb
	cmp      r0, #0                   ; 020CCB74 000050e3
	beq      .loc_020CCB84            ; 020CCB78 0100000a
.loc_020CCB7C:
	mov      r0, #6                   ; 020CCB7C 0600a0e3
	b        .loc_020CCB88            ; 020CCB80 000000ea
.loc_020CCB84:
	mov      r0, #5                   ; 020CCB84 0500a0e3
.loc_020CCB88:
	str      r0, [sp, #0x28]          ; 020CCB88 28008de5
	mov      r0, #7                   ; 020CCB8C 0700a0e3
	str      r0, [sp, #0x2c]          ; 020CCB90 2c008de5
	mov      r0, #0xf                 ; 020CCB94 0f00a0e3
	str      r0, [sp, #0x30]          ; 020CCB98 30008de5
	mov      r0, #0xc                 ; 020CCB9C 0c00a0e3
	strh     r0, [sp, #0x38]          ; 020CCBA0 b803cde1
	mov      r0, #0                   ; 020CCBA4 0000a0e3
	strh     r0, [sp, #0x40]          ; 020CCBA8 b004cde1
	add      r0, sl, sl, lsl #2       ; 020CCBAC 0a018ae0
	add      r0, r0, #1               ; 020CCBB0 010080e2
	strh     r0, [sp, #0x3e]          ; 020CCBB4 be03cde1
	ldr      r0, [r4]                 ; 020CCBB8 000094e5
	strh     r6, [sp, #0x3a]          ; 020CCBBC ba63cde1
	add      r2, r0, #0x98            ; 020CCBC0 982080e2
	mov      r0, #0x50                ; 020CCBC4 5000a0e3
	mla      r0, sl, r0, r2           ; 020CCBC8 9a2020e0
	add      r1, sp, #0x18            ; 020CCBCC 18108de2
	str      sb, [sp, #0x34]          ; 020CCBD0 34908de5
	strh     r6, [sp, #0x3c]          ; 020CCBD4 bc63cde1
	bl       Thunk_02088E5C           ; 020CCBD8 9ff0feeb
	ldrsh    r2, [sp, #0x38]          ; 020CCBDC f823dde1
	ldrsh    r0, [sp, #0x3a]          ; 020CCBE0 fa03dde1
	ldr      r1, [r4]                 ; 020CCBE4 001094e5
	smulbb   r0, r2, r0               ; 020CCBE8 820060e1
	lsl      r0, r0, #0x10            ; 020CCBEC 0008a0e1
	add      r0, sb, r0, asr #16      ; 020CCBF0 400889e0
	lsl      r0, r0, #0x10            ; 020CCBF4 0008a0e1
	asr      sb, r0, #0x10            ; 020CCBF8 4098a0e1
	add      r0, r1, sl, lsl #1       ; 020CCBFC 8a0081e0
	add      r1, r0, #0x300           ; 020CCC00 031c80e2
	mov      r0, #1                   ; 020CCC04 0100a0e3
	strh     r0, [r1, #0x18]          ; 020CCC08 b801c1e1
.loc_020CCC0C:
	add      r0, sl, #1               ; 020CCC0C 01008ae2
	lsl      r0, r0, #0x10            ; 020CCC10 0008a0e1
	cmp      r7, r0, asr #16          ; 020CCC14 400857e1
	asr      sl, r0, #0x10            ; 020CCC18 40a8a0e1
	bgt      .loc_020CCB18            ; 020CCC1C bdffffca
.loc_020CCC20:
	mov      r6, #0                   ; 020CCC20 0060a0e3
	cmp      r7, #0                   ; 020CCC24 000057e3
	mov      fp, #2                   ; 020CCC28 02b0a0e3
	ldr      r4, [pc, #0x240]         ; 020CCC2C 40429fe5
	mov      sl, r6                   ; 020CCC30 06a0a0e1
	ble      .loc_020CCD4C            ; 020CCC34 440000da
	mvn      r5, #0                   ; 020CCC38 0050e0e3
.loc_020CCC3C:
	ldr      r1, [r4]                 ; 020CCC3C 001094e5
	add      r0, r1, sl, lsl #1       ; 020CCC40 8a0081e0
	add      r0, r0, #0x300           ; 020CCC44 030c80e2
	ldrsh    r0, [r0, #0x20]          ; 020CCC48 f002d0e1
	cmp      r0, #0                   ; 020CCC4C 000050e3
	bne      .loc_020CCD38            ; 020CCC50 3800001a
	add      r0, r1, #0x300           ; 020CCC54 030c81e2
	ldrsh    r0, [r0, #0x2e]          ; 020CCC58 fe02d0e1
	add      r0, r0, sl               ; 020CCC5C 0a0080e0
	lsl      r0, r0, #0x10            ; 020CCC60 0008a0e1
	asr      r0, r0, #0x10            ; 020CCC64 4008a0e1
	bl       Sub_020CBF94             ; 020CCC68 c9fcffeb
	movs     r8, r0                   ; 020CCC6C 0080b0e1
	bmi      .loc_020CCD38            ; 020CCC70 3000004a
	str      r6, [sp, #0x18]          ; 020CCC74 18608de5
	str      fp, [sp, #0x1c]          ; 020CCC78 1cb08de5
	str      r6, [sp, #0x20]          ; 020CCC7C 20608de5
	str      r5, [sp, #0x24]          ; 020CCC80 24508de5
	bl       QuestCanAccept           ; 020CCC84 a62500eb
	cmp      r0, #1                   ; 020CCC88 010050e3
	beq      .loc_020CCCA0            ; 020CCC8C 0300000a
	mov      r0, r8                   ; 020CCC90 0800a0e1
	bl       QuestIsFinished          ; 020CCC94 1f2500eb
	cmp      r0, #0                   ; 020CCC98 000050e3
	beq      .loc_020CCCA8            ; 020CCC9C 0100000a
.loc_020CCCA0:
	mov      r0, #6                   ; 020CCCA0 0600a0e3
	b        .loc_020CCCAC            ; 020CCCA4 000000ea
.loc_020CCCA8:
	mov      r0, #5                   ; 020CCCA8 0500a0e3
.loc_020CCCAC:
	str      r0, [sp, #0x28]          ; 020CCCAC 28008de5
	mov      r0, #7                   ; 020CCCB0 0700a0e3
	str      r0, [sp, #0x2c]          ; 020CCCB4 2c008de5
	mov      r0, #0xb                 ; 020CCCB8 0b00a0e3
	str      r0, [sp, #0x30]          ; 020CCCBC 30008de5
	mov      r0, #4                   ; 020CCCC0 0400a0e3
	strh     r0, [sp, #0x3a]          ; 020CCCC4 ba03cde1
	mov      r0, #0xe                 ; 020CCCC8 0e00a0e3
	strh     r0, [sp, #0x38]          ; 020CCCCC b803cde1
	strh     r0, [sp, #0x3c]          ; 020CCCD0 bc03cde1
	mov      r0, #0                   ; 020CCCD4 0000a0e3
	strh     r0, [sp, #0x40]          ; 020CCCD8 b004cde1
	add      r0, sl, sl, lsl #2       ; 020CCCDC 0a018ae0
	add      r0, r0, #1               ; 020CCCE0 010080e2
	strh     r0, [sp, #0x3e]          ; 020CCCE4 be03cde1
	ldr      r0, [r4]                 ; 020CCCE8 000094e5
	add      r1, sl, #4               ; 020CCCEC 04108ae2
	add      r2, r0, #0x98            ; 020CCCF0 982080e2
	mov      r0, #0x50                ; 020CCCF4 5000a0e3
	mla      r0, r1, r0, r2           ; 020CCCF8 912020e0
	add      r1, sp, #0x18            ; 020CCCFC 18108de2
	str      sb, [sp, #0x34]          ; 020CCD00 34908de5
	bl       Thunk_02088E5C           ; 020CCD04 54f0feeb
	ldrsh    r2, [sp, #0x38]          ; 020CCD08 f823dde1
	ldrsh    r0, [sp, #0x3a]          ; 020CCD0C fa03dde1
	ldr      r1, [r4]                 ; 020CCD10 001094e5
	smulbb   r0, r2, r0               ; 020CCD14 820060e1
	lsl      r0, r0, #0x10            ; 020CCD18 0008a0e1
	add      r0, sb, r0, asr #16      ; 020CCD1C 400889e0
	lsl      r0, r0, #0x10            ; 020CCD20 0008a0e1
	asr      sb, r0, #0x10            ; 020CCD24 4098a0e1
	add      r0, r1, sl, lsl #1       ; 020CCD28 8a0081e0
	add      r1, r0, #0x300           ; 020CCD2C 031c80e2
	mov      r0, #1                   ; 020CCD30 0100a0e3
	strh     r0, [r1, #0x20]          ; 020CCD34 b002c1e1
.loc_020CCD38:
	add      r0, sl, #1               ; 020CCD38 01008ae2
	lsl      r0, r0, #0x10            ; 020CCD3C 0008a0e1
	cmp      r7, r0, asr #16          ; 020CCD40 400857e1
	asr      sl, r0, #0x10            ; 020CCD44 40a8a0e1
	bgt      .loc_020CCC3C            ; 020CCD48 bbffffca
.loc_020CCD4C:
	mov      fp, #0                   ; 020CCD4C 00b0a0e3
	cmp      r7, #0                   ; 020CCD50 000057e3
	ldr      r4, [pc, #0x118]         ; 020CCD54 18419fe5
	mov      sl, fp                   ; 020CCD58 0ba0a0e1
	addle    sp, sp, #0x48            ; 020CCD5C 48d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CCD60 f88fbdd8
	mvn      r5, #0                   ; 020CCD64 0050e0e3
.loc_020CCD68:
	ldr      r0, [r4]                 ; 020CCD68 000094e5
	add      r0, r0, #0x300           ; 020CCD6C 030c80e2
	ldrsh    r0, [r0, #0x2e]          ; 020CCD70 fe02d0e1
	add      r0, r0, sl               ; 020CCD74 0a0080e0
	lsl      r0, r0, #0x10            ; 020CCD78 0008a0e1
	asr      r0, r0, #0x10            ; 020CCD7C 4008a0e1
	bl       Sub_020CBF94             ; 020CCD80 83fcffeb
	cmp      r0, #0                   ; 020CCD84 000050e3
	blt      .loc_020CCE58            ; 020CCD88 320000ba
	mov      r0, #0x50                ; 020CCD8C 5000a0e3
	ldr      r1, [r4]                 ; 020CCD90 001094e5
	smulbb   r8, sl, r0               ; 020CCD94 8a0068e1
	add      r0, r1, #0x98            ; 020CCD98 980081e2
	add      r0, r0, r8               ; 020CCD9C 080080e0
	bl       CanvasClear              ; 020CCDA0 4af1feeb
	add      r2, sl, #4               ; 020CCDA4 04208ae2
	mov      r0, #0x50                ; 020CCDA8 5000a0e3
	mul      sb, r2, r0               ; 020CCDAC 920009e0
	ldr      r1, [r4]                 ; 020CCDB0 001094e5
	add      r0, r1, #0x98            ; 020CCDB4 980081e2
	add      r0, r0, sb               ; 020CCDB8 090080e0
	bl       CanvasClear              ; 020CCDBC 43f1feeb
	ldr      r0, [r4]                 ; 020CCDC0 000094e5
	add      r0, r0, #0x300           ; 020CCDC4 030c80e2
	ldrsh    r0, [r0, #0x2e]          ; 020CCDC8 fe02d0e1
	add      r0, r0, sl               ; 020CCDCC 0a0080e0
	lsl      r0, r0, #0x10            ; 020CCDD0 0008a0e1
	asr      r0, r0, #0x10            ; 020CCDD4 4008a0e1
	bl       Sub_020CBF94             ; 020CCDD8 6dfcffeb
	bl       Sub_020CBEC0             ; 020CCDDC 37fcffeb
	ldr      r2, [r4]                 ; 020CCDE0 002094e5
	mov      r1, fp                   ; 020CCDE4 0b10a0e1
	add      r6, r2, #0x98            ; 020CCDE8 986082e2
	str      r5, [sp]                 ; 020CCDEC 00508de5
	str      r0, [sp, #4]             ; 020CCDF0 04008de5
	add      r0, r6, r8               ; 020CCDF4 080086e0
	mov      r2, fp                   ; 020CCDF8 0b20a0e1
	mov      r3, fp                   ; 020CCDFC 0b30a0e1
	bl       CanvasDrawText           ; 020CCE00 1df1feeb
	add      r0, r6, r8               ; 020CCE04 080086e0
	bl       CanvasUpload             ; 020CCE08 25f1feeb
	ldr      r0, [r4]                 ; 020CCE0C 000094e5
	add      r0, r0, #0x300           ; 020CCE10 030c80e2
	ldrsh    r0, [r0, #0x2e]          ; 020CCE14 fe02d0e1
	add      r0, r0, sl               ; 020CCE18 0a0080e0
	lsl      r0, r0, #0x10            ; 020CCE1C 0008a0e1
	asr      r0, r0, #0x10            ; 020CCE20 4008a0e1
	bl       Sub_020CBF94             ; 020CCE24 5afcffeb
	bl       Format_020CBE34          ; 020CCE28 01fcffeb
	ldr      r2, [r4]                 ; 020CCE2C 002094e5
	mov      r1, fp                   ; 020CCE30 0b10a0e1
	add      r6, r2, #0x98            ; 020CCE34 986082e2
	str      r5, [sp]                 ; 020CCE38 00508de5
	str      r0, [sp, #4]             ; 020CCE3C 04008de5
	add      r0, r6, sb               ; 020CCE40 090086e0
	mov      r2, fp                   ; 020CCE44 0b20a0e1
	mov      r3, fp                   ; 020CCE48 0b30a0e1
	bl       CanvasDrawText           ; 020CCE4C 0af1feeb
	add      r0, r6, sb               ; 020CCE50 090086e0
	bl       CanvasUpload             ; 020CCE54 12f1feeb
.loc_020CCE58:
	add      r0, sl, #1               ; 020CCE58 01008ae2
	lsl      r0, r0, #0x10            ; 020CCE5C 0008a0e1
	cmp      r7, r0, asr #16          ; 020CCE60 400857e1
	asr      sl, r0, #0x10            ; 020CCE64 40a8a0e1
	bgt      .loc_020CCD68            ; 020CCE68 beffffca
	add      sp, sp, #0x48            ; 020CCE6C 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CCE70 f88fbde8
	.word    0x0223AFF0          ; 020CCE74


Sub_020CCE78::
; Uses multiply instructions
; Contains a loop
; arm at 0x020CCE78, 0x9FC bytes
; calls: Sub_020CBF7C, ImageLoad, Sub_02087A48, Sub_020881FC, Sub_020CC99C, Sub_020CBF94, Sub_020CA7D4, Sub_020CBFC8 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CCE78 f04f2de9
	sub      sp, sp, #0x6c            ; 020CCE7C 6cd04de2
	ldr      sb, [pc, #0x9d8]         ; 020CCE80 d8999fe5
	; ptr 0x02140C1C
	ldr      r6, [pc, #0x9d8]         ; 020CCE84 d8699fe5
	add      r3, sp, #0x18            ; 020CCE88 18308de2
	mov      r5, #1                   ; 020CCE8C 0150a0e3
	mov      r4, #0                   ; 020CCE90 0040a0e3
	mov      r2, #0xc                 ; 020CCE94 0c20a0e3
.loc_020CCE98:
	ldrh     r0, [r6, #2]             ; 020CCE98 b200d6e1
	ldrh     r1, [r6], #4             ; 020CCE9C b410d6e0
	subs     r2, r2, #1               ; 020CCEA0 012052e2
	strh     r0, [r3, #2]             ; 020CCEA4 b200c3e1
	strh     r1, [r3], #4             ; 020CCEA8 b410c3e0
	bne      .loc_020CCE98            ; 020CCEAC f9ffff1a
	ldr      r0, [sb]                 ; 020CCEB0 000099e5
	mov      r6, #0                   ; 020CCEB4 0060a0e3
	add      r0, r0, #0x300           ; 020CCEB8 030c80e2
	ldrsh    r1, [r0, #0x28]          ; 020CCEBC f812d0e1
	mov      fp, r6                   ; 020CCEC0 06b0a0e1
	cmp      r1, #0x64                ; 020CCEC4 640051e3
	beq      .loc_020CCEDC            ; 020CCEC8 0300000a
	cmp      r1, #0xc8                ; 020CCECC c80051e3
	beq      .loc_020CD254            ; 020CCED0 df00000a
	add      sp, sp, #0x6c            ; 020CCED4 6cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CCED8 f08fbde8
.loc_020CCEDC:
	strh     r6, [r0, #0x2c]          ; 020CCEDC bc62c0e1
	ldr      r0, [sb]                 ; 020CCEE0 000099e5
	add      r0, r0, #0x300           ; 020CCEE4 030c80e2
	strh     r6, [r0, #0x2e]          ; 020CCEE8 be62c0e1
	bl       Sub_020CBF7C             ; 020CCEEC 22fcffeb
	ldr      r1, [sb]                 ; 020CCEF0 001099e5
	mov      r7, #0x3f                ; 020CCEF4 3f70a0e3
	add      r1, r1, #0x300           ; 020CCEF8 031c81e2
	strh     r0, [r1, #0x30]          ; 020CCEFC b003c1e1
	mov      r0, r7                   ; 020CCF00 0700a0e1
	bl       ImageLoad                ; 020CCF04 87ecfeeb
	str      r6, [sp]                 ; 020CCF08 00608de5
	str      r6, [sp, #4]             ; 020CCF0C 04608de5
	mov      r0, r6                   ; 020CCF10 0600a0e1
	mov      r1, #3                   ; 020CCF14 0310a0e3
	mov      r2, r7                   ; 020CCF18 0720a0e1
	mov      r3, r6                   ; 020CCF1C 0630a0e1
	str      r6, [sp, #8]             ; 020CCF20 08608de5
	bl       Sub_02087A48             ; 020CCF24 c7eafeeb
	mov      r0, r7                   ; 020CCF28 0700a0e1
	bl       Sub_020881FC             ; 020CCF2C b2ecfeeb
	mov      r8, #0x3d                ; 020CCF30 3d80a0e3
	mov      r0, r8                   ; 020CCF34 0800a0e1
	bl       ImageLoad                ; 020CCF38 7aecfeeb
	mov      r0, #0xa                 ; 020CCF3C 0a00a0e3
	strh     r0, [sp, #0x12]          ; 020CCF40 b201cde1
	mov      r7, #0x20                ; 020CCF44 2070a0e3
	mov      r0, #0x15                ; 020CCF48 1500a0e3
	strh     r5, [sp, #0xc]           ; 020CCF4C bc50cde1
	strh     r0, [sp, #0x16]          ; 020CCF50 b601cde1
	strh     r6, [sp, #0x10]          ; 020CCF54 b061cde1
	strh     r6, [sp, #0xe]           ; 020CCF58 be60cde1
	strh     r7, [sp, #0x14]          ; 020CCF5C b471cde1
	mov      r5, #2                   ; 020CCF60 0250a0e3
	str      r5, [sp]                 ; 020CCF64 00508de5
	add      r1, sp, #0x10            ; 020CCF68 10108de2
	str      r1, [sp, #4]             ; 020CCF6C 04108de5
	add      r0, sp, #0xc             ; 020CCF70 0c008de2
	str      r0, [sp, #8]             ; 020CCF74 08008de5
	mov      r0, r6                   ; 020CCF78 0600a0e1
	mov      r3, r6                   ; 020CCF7C 0630a0e1
	mov      r1, r5                   ; 020CCF80 0510a0e1
	mov      r2, r8                   ; 020CCF84 0820a0e1
	bl       Sub_02087A48             ; 020CCF88 aeeafeeb
	mov      r0, r8                   ; 020CCF8C 0800a0e1
	bl       Sub_020881FC             ; 020CCF90 99ecfeeb
	bl       Sub_020CC99C             ; 020CCF94 80feffeb
	ldr      r0, [sb]                 ; 020CCF98 000099e5
	mov      r1, #0x61                ; 020CCF9C 6110a0e3
	str      r1, [sp, #0x48]          ; 020CCFA0 48108de5
	mov      r1, #0xd0                ; 020CCFA4 d010a0e3
	strb     r5, [sp, #0x61]          ; 020CCFA8 6150cde5
	add      r0, r0, #0x300           ; 020CCFAC 030c80e2
	str      r1, [sp, #0x4c]          ; 020CCFB0 4c108de5
	strb     r7, [sp, #0x60]          ; 020CCFB4 6070cde5
	ldrsh    r7, [r0, #0x30]          ; 020CCFB8 f073d0e1
	mov      sl, #1                   ; 020CCFBC 01a0a0e3
	mov      r6, #0                   ; 020CCFC0 0060a0e3
	cmp      r7, #4                   ; 020CCFC4 040057e3
	movgt    r7, #4                   ; 020CCFC8 0470a0c3
	cmp      r7, #0                   ; 020CCFCC 000057e3
	ble      .loc_020CD0E4            ; 020CCFD0 430000da
	add      r5, sp, #0x48            ; 020CCFD4 48508de2
	mov      fp, #0x28                ; 020CCFD8 28b0a0e3
.loc_020CCFDC:
	ldr      r0, [sb]                 ; 020CCFDC 000099e5
	add      r0, r0, #0x300           ; 020CCFE0 030c80e2
	ldrsh    r0, [r0, #0x2e]          ; 020CCFE4 fe02d0e1
	add      r0, r0, r6               ; 020CCFE8 060080e0
	lsl      r0, r0, #0x10            ; 020CCFEC 0008a0e1
	asr      r0, r0, #0x10            ; 020CCFF0 4008a0e1
	bl       Sub_020CBF94             ; 020CCFF4 e6fbffeb
	cmp      r0, #0                   ; 020CCFF8 000050e3
	blt      .loc_020CD0D0            ; 020CCFFC 330000ba
	mul      r0, r6, fp               ; 020CD000 960b00e0
	add      r0, r0, #0x18            ; 020CD004 180080e2
	str      r0, [sp, #0x50]          ; 020CD008 50008de5
	stm      sp, {r4, r5}             ; 020CD00C 30008de8
	ldr      r0, [sb]                 ; 020CD010 000099e5
	add      r8, r6, #4               ; 020CD014 048086e2
	add      r0, r0, #0x6c            ; 020CD018 6c0080e2
	ldr      r1, [pc, #0x844]         ; 020CD01C 44189fe5
	mov      r2, r4                   ; 020CD020 0420a0e1
	mov      r3, r4                   ; 020CD024 0430a0e1
	add      r0, r0, r8, lsl #2       ; 020CD028 080180e0
	bl       Sub_020CA7D4             ; 020CD02C e8f5ffeb
	ldr      r0, [sb]                 ; 020CD030 000099e5
	add      r0, r0, #0x300           ; 020CD034 030c80e2
	ldrsh    r0, [r0, #0x2e]          ; 020CD038 fe02d0e1
	add      r0, r0, r6               ; 020CD03C 060080e0
	lsl      r0, r0, #0x10            ; 020CD040 0008a0e1
	asr      r0, r0, #0x10            ; 020CD044 4008a0e1
	bl       Sub_020CBFC8             ; 020CD048 defbffeb
	cmp      r0, #0                   ; 020CD04C 000050e3
	ldr      r0, [sb]                 ; 020CD050 000099e5
	beq      .loc_020CD080            ; 020CD054 0900000a
	add      r0, r0, #0x6c            ; 020CD058 6c0080e2
	mov      r1, sl                   ; 020CD05C 0a10a0e1
	add      r0, r0, r8, lsl #2       ; 020CD060 080180e0
	bl       UiObjSetFlag2            ; 020CD064 3ef6ffeb
	ldr      r0, [sb]                 ; 020CD068 000099e5
	mov      r1, sl                   ; 020CD06C 0a10a0e1
.loc_020CD070:
	add      r0, r0, #0x6c            ; 020CD070 6c0080e2
	add      r0, r0, r8, lsl #2       ; 020CD074 080180e0
	bl       Sub_020CA930             ; 020CD078 2cf6ffeb
	b        .loc_020CD0D0            ; 020CD07C 130000ea
.loc_020CD080:
	add      r0, r0, #0x300           ; 020CD080 030c80e2
	ldrsh    r0, [r0, #0x2e]          ; 020CD084 fe02d0e1
	add      r0, r0, r6               ; 020CD088 060080e0
	lsl      r0, r0, #0x10            ; 020CD08C 0008a0e1
	asr      r0, r0, #0x10            ; 020CD090 4008a0e1
	bl       Sub_020CBFF4             ; 020CD094 d6fbffeb
	cmp      r0, #0                   ; 020CD098 000050e3
	ldr      r0, [sb]                 ; 020CD09C 000099e5
	beq      .loc_020CD0C0            ; 020CD0A0 0600000a
	add      r0, r0, #0x6c            ; 020CD0A4 6c0080e2
	mov      r1, sl                   ; 020CD0A8 0a10a0e1
	add      r0, r0, r8, lsl #2       ; 020CD0AC 080180e0
	bl       UiObjSetFlag2            ; 020CD0B0 2bf6ffeb
	ldr      r0, [sb]                 ; 020CD0B4 000099e5
	mov      r1, r4                   ; 020CD0B8 0410a0e1
	b        .loc_020CD070            ; 020CD0BC ebffffea
.loc_020CD0C0:
	add      r0, r0, #0x6c            ; 020CD0C0 6c0080e2
	mov      r1, r4                   ; 020CD0C4 0410a0e1
	add      r0, r0, r8, lsl #2       ; 020CD0C8 080180e0
	bl       UiObjSetFlag2            ; 020CD0CC 24f6ffeb
.loc_020CD0D0:
	add      r0, r6, #1               ; 020CD0D0 010086e2
	lsl      r0, r0, #0x10            ; 020CD0D4 0008a0e1
	cmp      r7, r0, asr #16          ; 020CD0D8 400857e1
	asr      r6, r0, #0x10            ; 020CD0DC 4068a0e1
	bgt      .loc_020CCFDC            ; 020CD0E0 bdffffca
.loc_020CD0E4:
	mov      r0, #0x10                ; 020CD0E4 1000a0e3
	mov      sb, #0                   ; 020CD0E8 0090a0e3
	str      r0, [sp, #0x4c]          ; 020CD0EC 4c008de5
	cmp      r7, #0                   ; 020CD0F0 000057e3
	mov      fp, #1                   ; 020CD0F4 01b0a0e3
	ldr      r5, [pc, #0x760]         ; 020CD0F8 60579fe5
	mov      sl, sb                   ; 020CD0FC 09a0a0e1
	ble      .loc_020CD18C            ; 020CD100 210000da
	ldr      r6, [pc, #0x760]         ; 020CD104 60679fe5
	add      r8, sp, #0x48            ; 020CD108 48808de2
	mov      r4, #0x28                ; 020CD10C 2840a0e3
.loc_020CD110:
	mul      r0, sl, r4               ; 020CD110 9a0400e0
	add      r0, r0, #0x18            ; 020CD114 180080e2
	str      r0, [sp, #0x50]          ; 020CD118 50008de5
	str      sb, [sp]                 ; 020CD11C 00908de5
	str      r8, [sp, #4]             ; 020CD120 04808de5
	ldr      r0, [r5]                 ; 020CD124 000095e5
	mov      r1, r6                   ; 020CD128 0610a0e1
	add      r0, r0, #0x6c            ; 020CD12C 6c0080e2
	mov      r2, sb                   ; 020CD130 0920a0e1
	mov      r3, fp                   ; 020CD134 0b30a0e1
	add      r0, r0, sl, lsl #2       ; 020CD138 0a0180e0
	bl       Sub_020CA7D4             ; 020CD13C a4f5ffeb
	ldr      r0, [r5]                 ; 020CD140 000095e5
	add      r0, r0, #0x300           ; 020CD144 030c80e2
	ldrsh    r0, [r0, #0x2e]          ; 020CD148 fe02d0e1
	add      r0, r0, sl               ; 020CD14C 0a0080e0
	lsl      r0, r0, #0x10            ; 020CD150 0008a0e1
	asr      r0, r0, #0x10            ; 020CD154 4008a0e1
	bl       Sub_020CBF94             ; 020CD158 8dfbffeb
	bl       Sub_020CBEF0             ; 020CD15C 63fbffeb
	ldr      r1, [r5]                 ; 020CD160 001095e5
	mov      r2, r0                   ; 020CD164 0020a0e1
	add      r0, r1, #0x6c            ; 020CD168 6c0081e2
	add      r0, r0, sl, lsl #2       ; 020CD16C 0a0180e0
	sub      r1, r2, #1               ; 020CD170 011042e2
	bl       Sub_020CA930             ; 020CD174 edf5ffeb
	add      r0, sl, #1               ; 020CD178 01008ae2
	lsl      r0, r0, #0x10            ; 020CD17C 0008a0e1
	cmp      r7, r0, asr #16          ; 020CD180 400857e1
	asr      sl, r0, #0x10            ; 020CD184 40a8a0e1
	bgt      .loc_020CD110            ; 020CD188 e0ffffca
.loc_020CD18C:
	mov      r1, #0x18                ; 020CD18C 1810a0e3
	mov      r0, #0x74                ; 020CD190 7400a0e3
	mov      r6, #0                   ; 020CD194 0060a0e3
	strb     r1, [sp, #0x60]          ; 020CD198 6010cde5
	str      r1, [sp, #0x50]          ; 020CD19C 50108de5
	str      r0, [sp, #0x4c]          ; 020CD1A0 4c008de5
	mov      r4, #1                   ; 020CD1A4 0140a0e3
	add      r5, sp, #0x48            ; 020CD1A8 48508de2
	str      r6, [sp]                 ; 020CD1AC 00608de5
	ldr      r7, [pc, #0x6a8]         ; 020CD1B0 a8769fe5
	str      r5, [sp, #4]             ; 020CD1B4 04508de5
	ldr      r0, [r7]                 ; 020CD1B8 000097e5
	ldr      r1, [pc, #0x6ac]         ; 020CD1BC ac169fe5
	mov      r2, r6                   ; 020CD1C0 0620a0e1
	mov      r3, r4                   ; 020CD1C4 0430a0e1
	add      r0, r0, #0x8c            ; 020CD1C8 8c0080e2
	bl       Sub_020CA7D4             ; 020CD1CC 80f5ffeb
	mov      r1, #0xe3                ; 020CD1D0 e310a0e3
	mov      r0, #4                   ; 020CD1D4 0400a0e3
	str      r1, [sp, #0x4c]          ; 020CD1D8 4c108de5
	str      r0, [sp, #0x50]          ; 020CD1DC 50008de5
	str      r6, [sp]                 ; 020CD1E0 00608de5
	str      r5, [sp, #4]             ; 020CD1E4 04508de5
	ldr      r0, [r7]                 ; 020CD1E8 000097e5
	mov      r2, r6                   ; 020CD1EC 0620a0e1
	add      r0, r0, #0x90            ; 020CD1F0 900080e2
	mov      r1, #0xb40               ; 020CD1F4 2d1da0e3
	mov      r3, #3                   ; 020CD1F8 0330a0e3
	bl       Sub_020CA7D4             ; 020CD1FC 74f5ffeb
	mov      r1, #8                   ; 020CD200 0810a0e3
	mov      r0, #0xa8                ; 020CD204 a800a0e3
	str      r1, [sp, #0x4c]          ; 020CD208 4c108de5
	str      r0, [sp, #0x50]          ; 020CD20C 50008de5
	str      r6, [sp]                 ; 020CD210 00608de5
	str      r5, [sp, #4]             ; 020CD214 04508de5
	ldr      r0, [r7]                 ; 020CD218 000097e5
	mov      r2, r6                   ; 020CD21C 0620a0e1
	add      r0, r0, #0x94            ; 020CD220 940080e2
	rsb      r1, r4, #0x710           ; 020CD224 711e64e2
	mov      r3, #5                   ; 020CD228 0530a0e3
	bl       Sub_020CA7D4             ; 020CD22C 68f5ffeb
	ldr      r0, [r7]                 ; 020CD230 000097e5
	mov      r1, #0xc8                ; 020CD234 c810a0e3
	add      r0, r0, #0x300           ; 020CD238 030c80e2
	strh     r1, [r0, #0x28]          ; 020CD23C b812c0e1
	ldr      r0, [r7]                 ; 020CD240 000097e5
	add      sp, sp, #0x6c            ; 020CD244 6cd08de2
	add      r0, r0, #0x300           ; 020CD248 030c80e2
	strh     r6, [r0, #0x34]          ; 020CD24C b463c0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CD250 f08fbde8
.loc_020CD254:
	strh     r6, [r0, #0x32]          ; 020CD254 b263c0e1
	ldr      r2, [sb]                 ; 020CD258 002099e5
	add      r0, r2, #0x300           ; 020CD25C 030c82e2
	ldrsh    r0, [r0, #0x30]          ; 020CD260 f003d0e1
	cmp      r0, #4                   ; 020CD264 040050e3
	bgt      .loc_020CD278            ; 020CD268 020000ca
	mov      r1, r6                   ; 020CD26C 0610a0e1
	add      r0, r2, #0x90            ; 020CD270 900082e2
	b        .loc_020CD280            ; 020CD274 010000ea
.loc_020CD278:
	add      r0, r2, #0x90            ; 020CD278 900082e2
	mov      r1, #1                   ; 020CD27C 0110a0e3
.loc_020CD280:
	bl       UiObjSetFlag2            ; 020CD280 b7f5ffeb
	ldr      r1, [sb]                 ; 020CD284 001099e5
	add      r0, r1, #0x300           ; 020CD288 030c81e2
	ldrsh    sl, [r0, #0x30]          ; 020CD28C f0a3d0e1
	add      r0, r1, #0x300           ; 020CD290 030c81e2
	ldrsh    r0, [r0, #0x34]          ; 020CD294 f403d0e1
	cmp      sl, #4                   ; 020CD298 04005ae3
	movgt    sl, #4                   ; 020CD29C 04a0a0c3
	cmp      r0, #0                   ; 020CD2A0 000050e3
	bne      .loc_020CD61C            ; 020CD2A4 dc00001a
	add      r0, sp, #0x18            ; 020CD2A8 18008de2
	mov      r1, #3                   ; 020CD2AC 0310a0e3
	mov      r7, #0                   ; 020CD2B0 0070a0e3
	bl       Sub_020CA4BC             ; 020CD2B4 80f4ffeb
	cmp      sl, r0                   ; 020CD2B8 00005ae1
	ble      .loc_020CD2F0            ; 020CD2BC 0b0000da
	cmp      r0, #0                   ; 020CD2C0 000050e3
	ldrge    r1, [sb]                 ; 020CD2C4 001099a5
	addge    r1, r1, #0x300           ; 020CD2C8 031c81a2
	ldrshge  r1, [r1, #0x2c]          ; 020CD2CC fc12d1a1
	cmpge    r0, r1                   ; 020CD2D0 010050a1
	bne      .loc_020CD2F0            ; 020CD2D4 0500001a
	add      r0, r7, #1               ; 020CD2D8 010087e2
	add      r1, fp, #1               ; 020CD2DC 01108be2
	lsl      r0, r0, #0x10            ; 020CD2E0 0008a0e1
	lsl      r1, r1, #0x10            ; 020CD2E4 0118a0e1
	asr      r7, r0, #0x10            ; 020CD2E8 4078a0e1
	asr      fp, r1, #0x10            ; 020CD2EC 41b8a0e1
.loc_020CD2F0:
	mov      r8, #2                   ; 020CD2F0 0280a0e3
	add      r0, sp, #0x18            ; 020CD2F4 18008de2
	mov      r1, r8                   ; 020CD2F8 0810a0e1
	bl       Sub_020CA4BC             ; 020CD2FC 6ef4ffeb
	sub      r1, r8, #3               ; 020CD300 031048e2
	cmp      r0, r1                   ; 020CD304 010050e1
	beq      .loc_020CD368            ; 020CD308 1600000a
	cmp      r0, #4                   ; 020CD30C 040050e3
	bne      .loc_020CD330            ; 020CD310 0600001a
	add      r0, r6, #1               ; 020CD314 010086e2
	add      r1, r7, #1               ; 020CD318 011087e2
	lsl      r0, r0, #0x10            ; 020CD31C 0008a0e1
	lsl      r1, r1, #0x10            ; 020CD320 0118a0e1
	asr      r6, r0, #0x10            ; 020CD324 4068a0e1
	asr      r7, r1, #0x10            ; 020CD328 4178a0e1
	b        .loc_020CD368            ; 020CD32C 0d0000ea
.loc_020CD330:
	ldr      r1, [sb]                 ; 020CD330 001099e5
	add      r2, r1, #0x300           ; 020CD334 032c81e2
	ldrsh    r1, [r2, #0x2c]          ; 020CD338 fc12d2e1
	cmp      r0, r1                   ; 020CD33C 010050e1
	beq      .loc_020CD368            ; 020CD340 0800000a
	ldrsh    r3, [r2, #0x2a]          ; 020CD344 fa32d2e1
	add      r1, r7, #1               ; 020CD348 011087e2
	lsl      r1, r1, #0x10            ; 020CD34C 0118a0e1
	asr      r7, r1, #0x10            ; 020CD350 4178a0e1
	add      r1, r3, #1               ; 020CD354 011083e2
	strh     r1, [r2, #0x2a]          ; 020CD358 ba12c2e1
	ldr      r1, [sb]                 ; 020CD35C 001099e5
	add      r1, r1, #0x300           ; 020CD360 031c81e2
	strh     r0, [r1, #0x2c]          ; 020CD364 bc02c1e1
.loc_020CD368:
	cmp      r7, #0                   ; 020CD368 000057e3
	bne      .loc_020CD444            ; 020CD36C 3400001a
	ldr      r0, [sb]                 ; 020CD370 000099e5
	add      r0, r0, #0x300           ; 020CD374 030c80e2
	ldrsh    r0, [r0, #0x30]          ; 020CD378 f003d0e1
	cmp      r0, #4                   ; 020CD37C 040050e3
	ble      .loc_020CD444            ; 020CD380 2f0000da
	sub      r0, r0, #4               ; 020CD384 040040e2
	lsl      r0, r0, #0x10            ; 020CD388 0008a0e1
	asr      r1, r0, #0x10            ; 020CD38C 4018a0e1
	str      r1, [sp]                 ; 020CD390 00108de5
	mov      r3, #0x97                ; 020CD394 9730a0e3
	mov      r0, #0xe8                ; 020CD398 e800a0e3
	mov      r1, #8                   ; 020CD39C 0810a0e3
	mov      r2, #0x10                ; 020CD3A0 1020a0e3
	bl       Sub_020CA5C0             ; 020CD3A4 85f4ffeb
	mov      r8, r0                   ; 020CD3A8 0080a0e1
	bl       Thunk_0207B390           ; 020CD3AC f7b7feeb
	cmp      r0, #0                   ; 020CD3B0 000050e3
	beq      .loc_020CD3C8            ; 020CD3B4 0300000a
	bl       TouchGetY                ; 020CD3B8 00b8feeb
	cmp      r0, #0xa0                ; 020CD3BC a00050e3
	movhi    r0, #0x97                ; 020CD3C0 9700a083
	subhi    r8, r0, #0x98            ; 020CD3C4 98804082
.loc_020CD3C8:
	cmp      r8, #0                   ; 020CD3C8 000058e3
	blt      .loc_020CD444            ; 020CD3CC 1c0000ba
	ldr      r0, [sb]                 ; 020CD3D0 000099e5
	add      r1, r0, #0x300           ; 020CD3D4 031c80e2
	ldrsh    r2, [r1, #0x2e]          ; 020CD3D8 fe22d1e1
	cmp      r2, r8                   ; 020CD3DC 080052e1
	beq      .loc_020CD444            ; 020CD3E0 1700000a
	bge      .loc_020CD400            ; 020CD3E4 050000aa
	ldrsh    r0, [r1, #0x30]          ; 020CD3E8 f003d1e1
	sub      r0, r0, #4               ; 020CD3EC 040040e2
	cmp      r2, r0                   ; 020CD3F0 000052e1
	bge      .loc_020CD444            ; 020CD3F4 120000aa
	add      r2, r2, #1               ; 020CD3F8 012082e2
	b        .loc_020CD410            ; 020CD3FC 030000ea
.loc_020CD400:
	ble      .loc_020CD444            ; 020CD400 0f0000da
	cmp      r2, #0                   ; 020CD404 000052e3
	beq      .loc_020CD444            ; 020CD408 0d00000a
	sub      r2, r2, #1               ; 020CD40C 012042e2
.loc_020CD410:
	mov      r0, #0                   ; 020CD410 0000a0e3
	strh     r2, [r1, #0x2e]          ; 020CD414 be22c1e1
	bl       SoundEffectStop          ; 020CD418 affbfeeb
	mov      r0, #0                   ; 020CD41C 0000a0e3
	bl       SoundEffectPlay          ; 020CD420 6bfbfeeb
	ldr      r0, [sb]                 ; 020CD424 000099e5
	add      r1, r7, #1               ; 020CD428 011087e2
	add      r0, r0, #0x300           ; 020CD42C 030c80e2
	lsl      r1, r1, #0x10            ; 020CD430 0118a0e1
	ldrsh    r2, [r0, #0x2a]          ; 020CD434 fa22d0e1
	asr      r7, r1, #0x10            ; 020CD438 4178a0e1
	add      r1, r2, #1               ; 020CD43C 011082e2
	strh     r1, [r0, #0x2a]          ; 020CD440 ba12c0e1
.loc_020CD444:
	cmp      r7, #0                   ; 020CD444 000057e3
	bne      .loc_020CD61C            ; 020CD448 7300001a
	bl       Thunk_0207A3E0           ; 020CD44C e3b3feeb
	tst      r0, #0x40                ; 020CD450 400010e3
	beq      .loc_020CD4B8            ; 020CD454 1700000a
	ldr      r0, [sb]                 ; 020CD458 000099e5
	add      r1, r0, #0x300           ; 020CD45C 031c80e2
	ldrsh    r0, [r1, #0x2c]          ; 020CD460 fc02d1e1
	cmp      r0, #0                   ; 020CD464 000050e3
	beq      .loc_020CD47C            ; 020CD468 0300000a
	sub      r2, r0, #1               ; 020CD46C 012040e2
.loc_020CD470:
	mov      r0, r4                   ; 020CD470 0400a0e1
	strh     r2, [r1, #0x2c]          ; 020CD474 bc22c1e1
	b        .loc_020CD494            ; 020CD478 050000ea
.loc_020CD47C:
	ldrsh    r0, [r1, #0x2e]          ; 020CD47C fe02d1e1
	cmp      r0, #0                   ; 020CD480 000050e3
	beq      .loc_020CD61C            ; 020CD484 6400000a
	sub      r2, r0, #1               ; 020CD488 012040e2
.loc_020CD48C:
	mov      r0, r4                   ; 020CD48C 0400a0e1
	strh     r2, [r1, #0x2e]          ; 020CD490 be22c1e1
.loc_020CD494:
	bl       SoundEffectStop          ; 020CD494 90fbfeeb
	mov      r0, r4                   ; 020CD498 0400a0e1
	bl       SoundEffectPlay          ; 020CD49C 4cfbfeeb
	ldr      r0, [sb]                 ; 020CD4A0 000099e5
	add      r0, r0, #0x300           ; 020CD4A4 030c80e2
	ldrsh    r1, [r0, #0x2a]          ; 020CD4A8 fa12d0e1
	add      r1, r1, #1               ; 020CD4AC 011081e2
	strh     r1, [r0, #0x2a]          ; 020CD4B0 ba12c0e1
	b        .loc_020CD61C            ; 020CD4B4 580000ea
.loc_020CD4B8:
	bl       Thunk_0207A3E0           ; 020CD4B8 c8b3feeb
	tst      r0, #0x80                ; 020CD4BC 800010e3
	beq      .loc_020CD500            ; 020CD4C0 0e00000a
	ldr      r1, [sb]                 ; 020CD4C4 001099e5
	sub      r0, sl, #1               ; 020CD4C8 01004ae2
	add      r1, r1, #0x300           ; 020CD4CC 031c81e2
	ldrsh    r2, [r1, #0x2c]          ; 020CD4D0 fc22d1e1
	cmp      r2, r0                   ; 020CD4D4 000052e1
	bge      .loc_020CD4E4            ; 020CD4D8 010000aa
	add      r2, r2, #1               ; 020CD4DC 012082e2
	b        .loc_020CD470            ; 020CD4E0 e2ffffea
.loc_020CD4E4:
	ldrsh    r0, [r1, #0x30]          ; 020CD4E4 f003d1e1
	ldrsh    r2, [r1, #0x2e]          ; 020CD4E8 fe22d1e1
	sub      r0, r0, #4               ; 020CD4EC 040040e2
	cmp      r2, r0                   ; 020CD4F0 000052e1
	bge      .loc_020CD61C            ; 020CD4F4 480000aa
	add      r2, r2, #1               ; 020CD4F8 012082e2
	b        .loc_020CD48C            ; 020CD4FC e2ffffea
.loc_020CD500:
	bl       Thunk_0207A3E0           ; 020CD500 b6b3feeb
	tst      r0, #0x20                ; 020CD504 200010e3
	beq      .loc_020CD578            ; 020CD508 1a00000a
	ldr      r0, [sb]                 ; 020CD50C 000099e5
	add      r0, r0, #0x300           ; 020CD510 030c80e2
	ldrsh    r2, [r0, #0x2c]          ; 020CD514 fc22d0e1
	ldrsh    r1, [r0, #0x2e]          ; 020CD518 fe12d0e1
	adds     r1, r2, r1               ; 020CD51C 011092e0
	beq      .loc_020CD61C            ; 020CD520 3d00000a
	strh     r4, [r0, #0x2c]          ; 020CD524 bc42c0e1
	ldr      r0, [sb]                 ; 020CD528 000099e5
	add      r0, r0, #0x300           ; 020CD52C 030c80e2
	ldrsh    r1, [r0, #0x2e]          ; 020CD530 fe12d0e1
	sub      r1, r1, #4               ; 020CD534 041041e2
	strh     r1, [r0, #0x2e]          ; 020CD538 be12c0e1
	ldr      r0, [sb]                 ; 020CD53C 000099e5
	add      r0, r0, #0x300           ; 020CD540 030c80e2
	ldrsh    r1, [r0, #0x2e]          ; 020CD544 fe12d0e1
	cmp      r1, #0                   ; 020CD548 000051e3
	strhlt   r4, [r0, #0x2e]          ; 020CD54C be42c0b1
.loc_020CD550:
	ldr      r0, [sb]                 ; 020CD550 000099e5
	add      r1, r0, #0x300           ; 020CD554 031c80e2
	ldrsh    r2, [r1, #0x2a]          ; 020CD558 fa22d1e1
	mov      r0, r4                   ; 020CD55C 0400a0e1
	add      r2, r2, #1               ; 020CD560 012082e2
	strh     r2, [r1, #0x2a]          ; 020CD564 ba22c1e1
	bl       SoundEffectStop          ; 020CD568 5bfbfeeb
	mov      r0, r4                   ; 020CD56C 0400a0e1
	bl       SoundEffectPlay          ; 020CD570 17fbfeeb
	b        .loc_020CD61C            ; 020CD574 280000ea
.loc_020CD578:
	bl       Thunk_0207A3E0           ; 020CD578 98b3feeb
	tst      r0, #0x10                ; 020CD57C 100010e3
	beq      .loc_020CD5F0            ; 020CD580 1a00000a
	ldr      r0, [sb]                 ; 020CD584 000099e5
	add      r0, r0, #0x300           ; 020CD588 030c80e2
	ldrsh    r1, [r0, #0x30]          ; 020CD58C f013d0e1
	ldrsh    r3, [r0, #0x2c]          ; 020CD590 fc32d0e1
	ldrsh    r2, [r0, #0x2e]          ; 020CD594 fe22d0e1
	sub      r1, r1, #1               ; 020CD598 011041e2
	add      r2, r3, r2               ; 020CD59C 022083e0
	cmp      r2, r1                   ; 020CD5A0 010052e1
	bge      .loc_020CD61C            ; 020CD5A4 1c0000aa
	sub      r1, sl, #1               ; 020CD5A8 01104ae2
	strh     r1, [r0, #0x2c]          ; 020CD5AC bc12c0e1
	ldr      r0, [sb]                 ; 020CD5B0 000099e5
	add      r0, r0, #0x300           ; 020CD5B4 030c80e2
	ldrsh    r1, [r0, #0x30]          ; 020CD5B8 f013d0e1
	cmp      r1, #4                   ; 020CD5BC 040051e3
	ble      .loc_020CD5EC            ; 020CD5C0 090000da
	ldrsh    r1, [r0, #0x2e]          ; 020CD5C4 fe12d0e1
	add      r1, r1, #4               ; 020CD5C8 041081e2
	strh     r1, [r0, #0x2e]          ; 020CD5CC be12c0e1
	ldr      r0, [sb]                 ; 020CD5D0 000099e5
	add      r0, r0, #0x300           ; 020CD5D4 030c80e2
	ldrsh    r2, [r0, #0x30]          ; 020CD5D8 f023d0e1
	ldrsh    r1, [r0, #0x2e]          ; 020CD5DC fe12d0e1
	sub      r2, r2, #4               ; 020CD5E0 042042e2
	cmp      r1, r2                   ; 020CD5E4 020051e1
	strhge   r2, [r0, #0x2e]          ; 020CD5E8 be22c0a1
.loc_020CD5EC:
	b        .loc_020CD550            ; 020CD5EC d7ffffea
.loc_020CD5F0:
	bl       PadGetPressed            ; 020CD5F0 72b3feeb
	tst      r0, #1                   ; 020CD5F4 010010e3
	addne    r0, fp, #1               ; 020CD5F8 01008b12
	lslne    r0, r0, #0x10            ; 020CD5FC 0008a011
	asrne    fp, r0, #0x10            ; 020CD600 40b8a011
	bne      .loc_020CD61C            ; 020CD604 0400001a
	bl       PadGetPressed            ; 020CD608 6cb3feeb
	tst      r0, #2                   ; 020CD60C 020010e3
	addne    r0, r6, #1               ; 020CD610 01008612
	lslne    r0, r0, #0x10            ; 020CD614 0008a011
	asrne    r6, r0, #0x10            ; 020CD618 4068a011
.loc_020CD61C:
	ldr      r1, [sb]                 ; 020CD61C 001099e5
	mov      r2, #0x28                ; 020CD620 2820a0e3
	add      r0, r1, #0x300           ; 020CD624 030c81e2
	ldrsh    r3, [r0, #0x2c]          ; 020CD628 fc32d0e1
	add      r0, r1, #0x8c            ; 020CD62C 8c0081e2
	mov      r1, #0x7c                ; 020CD630 7c10a0e3
	smulbb   r2, r3, r2               ; 020CD634 830262e1
	add      r2, r2, #0x18            ; 020CD638 182082e2
	bl       Sub_020CA8EC             ; 020CD63C aaf4ffeb
	ldr      r7, [sb]                 ; 020CD640 007099e5
	add      r0, r7, #0x300           ; 020CD644 030c87e2
	ldrsh    r1, [r0, #0x30]          ; 020CD648 f013d0e1
	cmp      r1, #4                   ; 020CD64C 040051e3
	ble      .loc_020CD67C            ; 020CD650 090000da
	ldrsh    r2, [r0, #0x2e]          ; 020CD654 fe22d0e1
	mov      r0, #0x8f                ; 020CD658 8f00a0e3
	sub      r1, r1, #4               ; 020CD65C 041041e2
	smulbb   r0, r2, r0               ; 020CD660 820060e1
	bl       MathSdivSoft             ; 020CD664 3f5afdeb
	mov      r1, r0                   ; 020CD668 0010a0e1
	add      r0, r7, #0x90            ; 020CD66C 900087e2
	add      r2, r1, #4               ; 020CD670 042081e2
	mov      r1, #0xeb                ; 020CD674 eb10a0e3
	bl       Sub_020CA8EC             ; 020CD678 9bf4ffeb
.loc_020CD67C:
	ldr      r1, [sb]                 ; 020CD67C 001099e5
	add      r0, r1, #0x300           ; 020CD680 030c81e2
	ldrsh    r0, [r0, #0x34]          ; 020CD684 f403d0e1
	cmp      r0, #0                   ; 020CD688 000050e3
	add      r0, r1, #0x94            ; 020CD68C 940081e2
	beq      .loc_020CD69C            ; 020CD690 0100000a
	mov      r1, #0                   ; 020CD694 0010a0e3
	b        .loc_020CD6A0            ; 020CD698 000000ea
.loc_020CD69C:
	mov      r1, #1                   ; 020CD69C 0110a0e3
.loc_020CD6A0:
	bl       UiObjSetFlag2            ; 020CD6A0 aff4ffeb
	ldr      r0, [sb]                 ; 020CD6A4 000099e5
	add      r0, r0, #0x300           ; 020CD6A8 030c80e2
	ldrsh    r0, [r0, #0x2a]          ; 020CD6AC fa02d0e1
	cmp      r0, #0                   ; 020CD6B0 000050e3
	beq      .loc_020CD80C            ; 020CD6B4 5400000a
	mov      r0, r4                   ; 020CD6B8 0400a0e1
	bl       SoundEffectStop          ; 020CD6BC 06fbfeeb
	mov      r0, r4                   ; 020CD6C0 0400a0e1
	bl       SoundEffectPlay          ; 020CD6C4 c2fafeeb
	bl       Sub_020CC99C             ; 020CD6C8 b3fcffeb
	ldr      r0, [sb]                 ; 020CD6CC 000099e5
	mov      r8, #0                   ; 020CD6D0 0080a0e3
	add      r0, r0, #0x300           ; 020CD6D4 030c80e2
	ldrsh    r7, [r0, #0x30]          ; 020CD6D8 f073d0e1
	cmp      r7, #4                   ; 020CD6DC 040057e3
	movgt    r7, #4                   ; 020CD6E0 0470a0c3
	cmp      r7, #0                   ; 020CD6E4 000057e3
	ble      .loc_020CD7E8            ; 020CD6E8 3e0000da
.loc_020CD6EC:
	ldr      r0, [sb]                 ; 020CD6EC 000099e5
	add      r0, r0, #0x300           ; 020CD6F0 030c80e2
	ldrsh    r0, [r0, #0x2e]          ; 020CD6F4 fe02d0e1
	add      r0, r0, r8               ; 020CD6F8 080080e0
	lsl      r0, r0, #0x10            ; 020CD6FC 0008a0e1
	asr      r0, r0, #0x10            ; 020CD700 4008a0e1
	bl       Sub_020CBFC8             ; 020CD704 2ffaffeb
	cmp      r0, #0                   ; 020CD708 000050e3
	ldr      r0, [sb]                 ; 020CD70C 000099e5
	beq      .loc_020CD740            ; 020CD710 0a00000a
	add      sl, r8, #4               ; 020CD714 04a088e2
	add      r0, r0, #0x6c            ; 020CD718 6c0080e2
	mov      r1, r5                   ; 020CD71C 0510a0e1
	add      r0, r0, sl, lsl #2       ; 020CD720 0a0180e0
	bl       UiObjSetFlag2            ; 020CD724 8ef4ffeb
	ldr      r0, [sb]                 ; 020CD728 000099e5
	mov      r1, r5                   ; 020CD72C 0510a0e1
.loc_020CD730:
	add      r0, r0, #0x6c            ; 020CD730 6c0080e2
	add      r0, r0, sl, lsl #2       ; 020CD734 0a0180e0
	bl       Sub_020CA930             ; 020CD738 7cf4ffeb
	b        .loc_020CD79C            ; 020CD73C 160000ea
.loc_020CD740:
	add      r0, r0, #0x300           ; 020CD740 030c80e2
	ldrsh    r0, [r0, #0x2e]          ; 020CD744 fe02d0e1
	add      r0, r0, r8               ; 020CD748 080080e0
	lsl      r0, r0, #0x10            ; 020CD74C 0008a0e1
	asr      r0, r0, #0x10            ; 020CD750 4008a0e1
	bl       Sub_020CBFF4             ; 020CD754 26faffeb
	cmp      r0, #0                   ; 020CD758 000050e3
	beq      .loc_020CD784            ; 020CD75C 0800000a
	ldr      r0, [sb]                 ; 020CD760 000099e5
	add      sl, r8, #4               ; 020CD764 04a088e2
	add      r0, r0, #0x6c            ; 020CD768 6c0080e2
	mov      r1, r5                   ; 020CD76C 0510a0e1
	add      r0, r0, sl, lsl #2       ; 020CD770 0a0180e0
	bl       UiObjSetFlag2            ; 020CD774 7af4ffeb
	ldr      r0, [sb]                 ; 020CD778 000099e5
	mov      r1, r4                   ; 020CD77C 0410a0e1
	b        .loc_020CD730            ; 020CD780 eaffffea
.loc_020CD784:
	ldr      r1, [sb]                 ; 020CD784 001099e5
	add      r0, r8, #4               ; 020CD788 040088e2
	add      r2, r1, #0x6c            ; 020CD78C 6c2081e2
	mov      r1, r4                   ; 020CD790 0410a0e1
	add      r0, r2, r0, lsl #2       ; 020CD794 000182e0
	bl       UiObjSetFlag2            ; 020CD798 71f4ffeb
.loc_020CD79C:
	ldr      r0, [sb]                 ; 020CD79C 000099e5
	add      r0, r0, #0x300           ; 020CD7A0 030c80e2
	ldrsh    r0, [r0, #0x2e]          ; 020CD7A4 fe02d0e1
	add      r0, r0, r8               ; 020CD7A8 080080e0
	lsl      r0, r0, #0x10            ; 020CD7AC 0008a0e1
	asr      r0, r0, #0x10            ; 020CD7B0 4008a0e1
	bl       Sub_020CBF94             ; 020CD7B4 f6f9ffeb
	bl       Sub_020CBEF0             ; 020CD7B8 ccf9ffeb
	ldr      r1, [sb]                 ; 020CD7BC 001099e5
	mov      r2, r0                   ; 020CD7C0 0020a0e1
	add      r0, r1, #0x6c            ; 020CD7C4 6c0081e2
	add      r0, r0, r8, lsl #2       ; 020CD7C8 080180e0
	sub      r1, r2, #1               ; 020CD7CC 011042e2
	bl       Sub_020CA930             ; 020CD7D0 56f4ffeb
	add      r0, r8, #1               ; 020CD7D4 010088e2
	lsl      r0, r0, #0x10            ; 020CD7D8 0008a0e1
	cmp      r7, r0, asr #16          ; 020CD7DC 400857e1
	asr      r8, r0, #0x10            ; 020CD7E0 4088a0e1
	bgt      .loc_020CD6EC            ; 020CD7E4 c0ffffca
.loc_020CD7E8:
	ldr      r1, [pc, #0x70]          ; 020CD7E8 70109fe5
	mov      r3, #0                   ; 020CD7EC 0030a0e3
	ldr      r0, [r1]                 ; 020CD7F0 000091e5
	sub      r2, r3, #3               ; 020CD7F4 032043e2
	add      r0, r0, #0x300           ; 020CD7F8 030c80e2
	strh     r3, [r0, #0x2a]          ; 020CD7FC ba32c0e1
	ldr      r0, [r1]                 ; 020CD800 000091e5
	add      r0, r0, #0x300           ; 020CD804 030c80e2
	strh     r2, [r0, #0x32]          ; 020CD808 b223c0e1
.loc_020CD80C:
	cmp      r6, #0                   ; 020CD80C 000056e3
	beq      .loc_020CD834            ; 020CD810 0700000a
	ldr      r0, [sb]                 ; 020CD814 000099e5
	mvn      r2, #0                   ; 020CD818 0020e0e3
	add      r1, r0, #0x300           ; 020CD81C 031c80e2
	mov      r0, #2                   ; 020CD820 0200a0e3
	strh     r2, [r1, #0x32]          ; 020CD824 b223c1e1
	bl       SoundEffectPlay          ; 020CD828 69fafeeb
	add      sp, sp, #0x6c            ; 020CD82C 6cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CD830 f08fbde8
.loc_020CD834:
	cmp      fp, #0                   ; 020CD834 00005be3
	addeq    sp, sp, #0x6c            ; 020CD838 6cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CD83C f08fbd08
	ldr      r0, [sb]                 ; 020CD840 000099e5
	mvn      r2, #1                   ; 020CD844 0120e0e3
	add      r1, r0, #0x300           ; 020CD848 031c80e2
	mov      r0, #1                   ; 020CD84C 0100a0e3
	strh     r2, [r1, #0x32]          ; 020CD850 b223c1e1
	bl       SoundEffectPlay          ; 020CD854 5efafeeb
	add      sp, sp, #0x6c            ; 020CD858 6cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CD85C f08fbde8
	.word    0x0223AFF0          ; 020CD860
	.word    0x02140C1C          ; 020CD864
	.word    0x00000BA4          ; 020CD868
	.word    0x00000BA5          ; 020CD86C
	.word    0x00000BA6          ; 020CD870


QuestSub_020CD874::
; Leaf function (calls nothing)
; arm at 0x020CD874, 0x38 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x28]          ; 020CD874 28209fe5
	mov      r0, #0                   ; 020CD878 0000a0e3
	ldr      r3, [r2]                 ; 020CD87C 003092e5
	; func pointer
	ldr      ip, [pc, #0x20]          ; 020CD880 20c09fe5
	strh     r0, [r3, #0x66]          ; 020CD884 b606c3e1
	ldr      r3, [r2]                 ; 020CD888 003092e5
	mov      r1, #4                   ; 020CD88C 0410a0e3
	strh     r0, [r3, #0x64]          ; 020CD890 b406c3e1
	ldr      r3, [r2]                 ; 020CD894 003092e5
	strh     r0, [r3, #0x68]          ; 020CD898 b806c3e1
	ldr      r2, [r2]                 ; 020CD89C 002092e5
	bx       ip                       ; 020CD8A0 1cff2fe1
	.word    0x0223AFF0          ; 020CD8A4
	; func pointer -> Memset_020CA784
	.word    0x020CA784          ; 020CD8A8


Sub_020CD8AC::
; General logic (not yet identified)
; arm at 0x020CD8AC, 0x54 bytes
; calls: CanvasClear, GfxResourceFree, Sub_020CA888
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020CD8AC 10402de9
	ldr      r4, [pc, #0x44]          ; 020CD8B0 44409fe5
	ldr      r1, [r4]                 ; 020CD8B4 001094e5
	ldrsh    r0, [r1, #0x64]          ; 020CD8B8 f406d1e1
	cmp      r0, #0                   ; 020CD8BC 000050e3
	beq      .loc_020CD8E4            ; 020CD8C0 0700000a
	add      r0, r1, #0x14            ; 020CD8C4 140081e2
	bl       CanvasClear              ; 020CD8C8 80eefeeb
	ldr      r0, [r4]                 ; 020CD8CC 000094e5
	add      r0, r0, #0x14            ; 020CD8D0 140080e2
	bl       GfxResourceFree          ; 020CD8D4 4feefeeb
	ldr      r0, [r4]                 ; 020CD8D8 000094e5
	mov      r1, #0                   ; 020CD8DC 0010a0e3
	strh     r1, [r0, #0x64]          ; 020CD8E0 b416c0e1
.loc_020CD8E4:
	ldr      r1, [pc, #0x10]          ; 020CD8E4 10109fe5
	mov      r0, #0                   ; 020CD8E8 0000a0e3
	ldr      r2, [r1]                 ; 020CD8EC 002091e5
	mov      r1, #4                   ; 020CD8F0 0410a0e3
	bl       Sub_020CA888             ; 020CD8F4 e3f3ffeb
	pop      {r4, pc}                 ; 020CD8F8 1080bde8
	.word    0x0223AFF0          ; 020CD8FC


Sub_020CD900::
; Leaf function (calls nothing)
; arm at 0x020CD900, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 020CD900 14109fe5
	mov      r3, #0x64                ; 020CD904 6430a0e3
	ldr      r2, [r1]                 ; 020CD908 002091e5
	strh     r3, [r2, #0x66]          ; 020CD90C b636c2e1
	ldr      r1, [r1]                 ; 020CD910 001091e5
	strh     r0, [r1, #0x6a]          ; 020CD914 ba06c1e1
	bx       lr                       ; 020CD918 1eff2fe1
	.word    0x0223AFF0          ; 020CD91C


Sub_020CD920::
; General logic (not yet identified)
; arm at 0x020CD920, 0x28 bytes
; calls: Sub_020CBF94
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020CD920 08402de9
	bl       Sub_020CBF94             ; 020CD924 9af9ffeb
	ldr      r1, [pc, #0x14]          ; 020CD928 14109fe5
	mov      r2, #1                   ; 020CD92C 0120a0e3
	ldr      r3, [r1]                 ; 020CD930 003091e5
	strh     r0, [r3, #0x6a]          ; 020CD934 ba06c3e1
	ldr      r0, [r1]                 ; 020CD938 000091e5
	strh     r2, [r0, #0x68]          ; 020CD93C b826c0e1
	pop      {r3, pc}                 ; 020CD940 0880bde8
	.word    0x0223AFF0          ; 020CD944


Sub_020CD948::
; Contains a loop
; arm at 0x020CD948, 0x44C bytes
; calls: CanvasClear, Format_020CBE58, CanvasDrawText, CanvasUpload, UiObjSetFlag2, QuestIsFinished, Sub_020CBFB0, Format_020CBE7C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CD948 f04f2de9
	sub      sp, sp, #0x4c            ; 020CD94C 4cd04de2
	ldr      r6, [pc, #0x438]         ; 020CD950 38649fe5
	add      fp, sp, #0x2c            ; 020CD954 2cb08de2
	ldr      r0, [r6]                 ; 020CD958 000096e5
	mov      r5, #0                   ; 020CD95C 0050a0e3
	add      r0, r0, #0x14            ; 020CD960 140080e2
	bl       CanvasClear              ; 020CD964 59eefeeb
	ldr      r0, [r6]                 ; 020CD968 000096e5
	ldrsh    r0, [r0, #0x6a]          ; 020CD96C fa06d0e1
	bl       Format_020CBE58          ; 020CD970 38f9ffeb
	mov      r4, r5                   ; 020CD974 0540a0e1
	ldr      r7, [r6]                 ; 020CD978 007096e5
	mvn      r1, #0                   ; 020CD97C 0010e0e3
	str      r1, [sp]                 ; 020CD980 00108de5
	str      r0, [sp, #4]             ; 020CD984 04008de5
	add      r0, r7, #0x14            ; 020CD988 140087e2
	mov      r1, #0x48                ; 020CD98C 4810a0e3
	mov      r2, #8                   ; 020CD990 0820a0e3
	mov      r3, r4                   ; 020CD994 0430a0e1
	bl       CanvasDrawText           ; 020CD998 37eefeeb
	add      r0, r7, #0x14            ; 020CD99C 140087e2
	bl       CanvasUpload             ; 020CD9A0 3feefeeb
	mov      sl, r5                   ; 020CD9A4 05a0a0e1
.loc_020CD9A8:
	ldr      r0, [r6]                 ; 020CD9A8 000096e5
	mov      r1, sl                   ; 020CD9AC 0a10a0e1
	add      r0, r0, r4, lsl #2       ; 020CD9B0 040180e0
	bl       UiObjSetFlag2            ; 020CD9B4 eaf3ffeb
	add      r0, r4, #1               ; 020CD9B8 010084e2
	lsl      r0, r0, #0x10            ; 020CD9BC 0008a0e1
	asr      r4, r0, #0x10            ; 020CD9C0 4048a0e1
	cmp      r4, #4                   ; 020CD9C4 040054e3
	blt      .loc_020CD9A8            ; 020CD9C8 f6ffffba
	ldr      r4, [pc, #0x3bc]         ; 020CD9CC bc439fe5
	ldr      r0, [r4]                 ; 020CD9D0 000094e5
	ldrsh    r0, [r0, #0x6a]          ; 020CD9D4 fa06d0e1
	bl       QuestIsFinished          ; 020CD9D8 ce2100eb
	cmp      r0, #0                   ; 020CD9DC 000050e3
	beq      .loc_020CDAF0            ; 020CD9E0 4200000a
	mov      r7, sl                   ; 020CD9E4 0a70a0e1
	add      r6, sp, #0x3c            ; 020CD9E8 3c608de2
.loc_020CD9EC:
	ldr      r0, [r4]                 ; 020CD9EC 000094e5
	mov      r1, r7                   ; 020CD9F0 0710a0e1
	ldrsh    r0, [r0, #0x6a]          ; 020CD9F4 fa06d0e1
	bl       Sub_020CBFB0             ; 020CD9F8 6cf9ffeb
	lsl      r1, r7, #1               ; 020CD9FC 8710a0e1
	strh     r0, [r6, r1]             ; 020CDA00 b10086e1
	ldrsh    r0, [r6, r1]             ; 020CDA04 f10096e1
	cmp      r0, #0                   ; 020CDA08 000050e3
	addge    r0, sl, #1               ; 020CDA0C 01008aa2
	lslge    r0, r0, #0x10            ; 020CDA10 0008a0a1
	asrge    sl, r0, #0x10            ; 020CDA14 40a8a0a1
	add      r0, r7, #1               ; 020CDA18 010087e2
	lsl      r0, r0, #0x10            ; 020CDA1C 0008a0e1
	asr      r7, r0, #0x10            ; 020CDA20 4078a0e1
	cmp      r7, #8                   ; 020CDA24 080057e3
	blt      .loc_020CD9EC            ; 020CDA28 efffffba
	sub      r0, sl, #4               ; 020CDA2C 04004ae2
	lsl      r0, r0, #0x10            ; 020CDA30 0008a0e1
	asrs     sl, r0, #0x10            ; 020CDA34 40a8b0e1
	movmi    sl, #0                   ; 020CDA38 00a0a043
	add      r0, sp, #0x3c            ; 020CDA3C 3c008de2
	ldr      r4, [pc, #0x348]         ; 020CDA40 48439fe5
	mov      sb, #0                   ; 020CDA44 0090a0e3
	add      r8, r0, sl, lsl #1       ; 020CDA48 8a8080e0
	mvn      r6, #0                   ; 020CDA4C 0060e0e3
	mov      fp, #0x40                ; 020CDA50 40b0a0e3
.loc_020CDA54:
	lsl      r0, sb, #1               ; 020CDA54 8900a0e1
	ldrsh    r0, [r0, r8]             ; 020CDA58 f80090e1
	cmp      r0, #0                   ; 020CDA5C 000050e3
	bge      .loc_020CDA6C            ; 020CDA60 010000aa
	cmp      sb, #0                   ; 020CDA64 000059e3
	bne      .loc_020CDAD4            ; 020CDA68 1900001a
.loc_020CDA6C:
	ldr      r0, [r4]                 ; 020CDA6C 000094e5
	add      r1, sl, sb               ; 020CDA70 09108ae0
	ldrsh    r0, [r0, #0x6a]          ; 020CDA74 fa06d0e1
	lsl      r2, r1, #0x10            ; 020CDA78 0128a0e1
	mov      r1, sb                   ; 020CDA7C 0910a0e1
	asr      r2, r2, #0x10            ; 020CDA80 4228a0e1
	bl       Format_020CBE7C          ; 020CDA84 fcf8ffeb
	ldr      r7, [r4]                 ; 020CDA88 007094e5
	lsl      r2, sb, #5               ; 020CDA8C 8922a0e1
	str      r6, [sp]                 ; 020CDA90 00608de5
	str      r0, [sp, #4]             ; 020CDA94 04008de5
	mov      r1, fp                   ; 020CDA98 0b10a0e1
	add      r0, r7, #0x14            ; 020CDA9C 140087e2
	add      r2, r2, #0x38            ; 020CDAA0 382082e2
	mov      r3, r5                   ; 020CDAA4 0530a0e1
	bl       CanvasDrawText           ; 020CDAA8 f3edfeeb
	add      r0, r7, #0x14            ; 020CDAAC 140087e2
	bl       CanvasUpload             ; 020CDAB0 fbedfeeb
	ldr      r0, [r4]                 ; 020CDAB4 000094e5
	mov      r1, #1                   ; 020CDAB8 0110a0e3
	add      r0, r0, sb, lsl #2       ; 020CDABC 090180e0
	bl       UiObjSetFlag2            ; 020CDAC0 a7f3ffeb
	ldr      r0, [r4]                 ; 020CDAC4 000094e5
	mov      r1, #3                   ; 020CDAC8 0310a0e3
	add      r0, r0, sb, lsl #2       ; 020CDACC 090180e0
	bl       Sub_020CA930             ; 020CDAD0 96f3ffeb
.loc_020CDAD4:
	add      r0, sb, #1               ; 020CDAD4 010089e2
	lsl      r0, r0, #0x10            ; 020CDAD8 0008a0e1
	asr      sb, r0, #0x10            ; 020CDADC 4098a0e1
	cmp      sb, #4                   ; 020CDAE0 040059e3
	blt      .loc_020CDA54            ; 020CDAE4 daffffba
	add      sp, sp, #0x4c            ; 020CDAE8 4cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CDAEC f08fbde8
.loc_020CDAF0:
	ldr      r0, [r4]                 ; 020CDAF0 000094e5
	mov      r1, sl                   ; 020CDAF4 0a10a0e1
	ldrsh    r0, [r0, #0x6a]          ; 020CDAF8 fa06d0e1
	bl       QuestGetStep             ; 020CDAFC 342200eb
	mov      r8, r0                   ; 020CDB00 0080a0e1
	bl       QuestDataOpen            ; 020CDB04 ef2000eb
	ldr      r0, [r4]                 ; 020CDB08 000094e5
	ldrsh    r0, [r0, #0x6a]          ; 020CDB0C fa06d0e1
	bl       QuestDataGet             ; 020CDB10 102100eb
	mov      r6, r0                   ; 020CDB14 0060a0e1
	str      sl, [sp, #8]             ; 020CDB18 08a08de5
	mov      sb, sl                   ; 020CDB1C 0a90a0e1
	add      r4, sp, #0x1c            ; 020CDB20 1c408de2
.loc_020CDB24:
	add      r7, r6, sb               ; 020CDB24 097086e0
	add      r0, r6, sb, lsl #2       ; 020CDB28 090186e0
	ldr      r0, [r0, #0xe8]          ; 020CDB2C e80090e5
	ldrsb    r2, [r7, #0xc0]          ; 020CDB30 d02cd7e1
	lsl      r1, sb, #1               ; 020CDB34 8910a0e1
	cmp      r0, #0                   ; 020CDB38 000050e3
	strh     r2, [fp, r1]             ; 020CDB3C b1208be1
	strhlt   r5, [r4, r1]             ; 020CDB40 b15084b1
	blt      .loc_020CDB54            ; 020CDB44 020000ba
	bl       EventFlagTest            ; 020CDB48 637dffeb
	lsl      r1, sb, #1               ; 020CDB4C 8910a0e1
	strh     r0, [r4, r1]             ; 020CDB50 b10084e1
.loc_020CDB54:
	ldrsb    r0, [r7, #0xc0]          ; 020CDB54 d00cd7e1
	add      r7, sp, #0x2c            ; 020CDB58 2c708de2
	cmp      r0, #0                   ; 020CDB5C 000050e3
	addge    r0, sl, #1               ; 020CDB60 01008aa2
	lslge    r0, r0, #0x10            ; 020CDB64 0008a0a1
	asrge    sl, r0, #0x10            ; 020CDB68 40a8a0a1
	add      r0, sb, #1               ; 020CDB6C 010089e2
	lsl      r0, r0, #0x10            ; 020CDB70 0008a0e1
	asr      sb, r0, #0x10            ; 020CDB74 4098a0e1
	cmp      sb, #8                   ; 020CDB78 080059e3
	blt      .loc_020CDB24            ; 020CDB7C e8ffffba
	bl       QuestDataClose           ; 020CDB80 df2000eb
	mov      sb, #1                   ; 020CDB84 0190a0e3
	mov      r3, #0                   ; 020CDB88 0030a0e3
	add      r1, sp, #0x1c            ; 020CDB8C 1c108de2
.loc_020CDB90:
	lsl      r2, r3, #1               ; 020CDB90 8320a0e1
	ldrsh    r0, [r7, r2]             ; 020CDB94 f20097e1
	cmp      r0, #0                   ; 020CDB98 000050e3
	blt      .loc_020CDBC4            ; 020CDB9C 080000ba
	cmp      r0, r8                   ; 020CDBA0 080050e1
	ldrshle  r0, [r1, r2]             ; 020CDBA4 f20091d1
	cmple    r0, #0                   ; 020CDBA8 000050d3
	add      r0, r3, #1               ; 020CDBAC 010083e2
	lsl      r0, r0, #0x10            ; 020CDBB0 0008a0e1
	asr      r3, r0, #0x10            ; 020CDBB4 4038a0e1
	moveq    sb, #0                   ; 020CDBB8 0090a003
	cmp      r3, #8                   ; 020CDBBC 080053e3
	blt      .loc_020CDB90            ; 020CDBC0 f2ffffba
.loc_020CDBC4:
	cmp      sb, #0                   ; 020CDBC4 000059e3
	add      r2, sp, #0x2c            ; 020CDBC8 2c208de2
	mov      r1, #0                   ; 020CDBCC 0010a0e3
	bne      .loc_020CDC00            ; 020CDBD0 0a00001a
	mov      r3, r1                   ; 020CDBD4 0130a0e1
.loc_020CDBD8:
	lsl      r0, r3, #1               ; 020CDBD8 8300a0e1
	ldrsh    r0, [r2, r0]             ; 020CDBDC f00092e1
	cmp      r8, r0                   ; 020CDBE0 000058e1
	add      r0, r3, #1               ; 020CDBE4 010083e2
	lsl      r0, r0, #0x10            ; 020CDBE8 0008a0e1
	moveq    r1, r3                   ; 020CDBEC 0310a001
	asr      r3, r0, #0x10            ; 020CDBF0 4038a0e1
	cmp      r3, #8                   ; 020CDBF4 080053e3
	blt      .loc_020CDBD8            ; 020CDBF8 f6ffffba
	b        .loc_020CDC2C            ; 020CDBFC 0a0000ea
.loc_020CDC00:
	mov      r4, r1                   ; 020CDC00 0140a0e1
	add      r3, r8, #1               ; 020CDC04 013088e2
.loc_020CDC08:
	lsl      r0, r4, #1               ; 020CDC08 8400a0e1
	ldrsh    r0, [r2, r0]             ; 020CDC0C f00092e1
	cmp      r3, r0                   ; 020CDC10 000053e1
	add      r0, r4, #1               ; 020CDC14 010084e2
	lsl      r0, r0, #0x10            ; 020CDC18 0008a0e1
	moveq    r1, r4                   ; 020CDC1C 0410a001
	asr      r4, r0, #0x10            ; 020CDC20 4048a0e1
	cmp      r4, #8                   ; 020CDC24 080054e3
	blt      .loc_020CDC08            ; 020CDC28 f6ffffba
.loc_020CDC2C:
	cmp      sl, #4                   ; 020CDC2C 04005ae3
	movgt    sl, #4                   ; 020CDC30 04a0a0c3
	cmp      r1, #3                   ; 020CDC34 030051e3
	subge    r1, r1, #3               ; 020CDC38 031041a2
	lslge    r1, r1, #0x10            ; 020CDC3C 0118a0a1
	asrge    r1, r1, #0x10            ; 020CDC40 4118a0a1
	strge    r1, [sp, #8]             ; 020CDC44 08108da5
	add      r0, sp, #0x2c            ; 020CDC48 2c008de2
	cmp      sl, #0                   ; 020CDC4C 00005ae3
	mov      r5, #0                   ; 020CDC50 0050a0e3
	addle    sp, sp, #0x4c            ; 020CDC54 4cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CDC58 f08fbdd8
	add      r1, r8, sb               ; 020CDC5C 091088e0
	str      r1, [sp, #0xc]           ; 020CDC60 0c108de5
	ldr      r1, [sp, #8]             ; 020CDC64 08109de5
	add      r2, sp, #0x1c            ; 020CDC68 1c208de2
	add      r1, r2, r1, lsl #1       ; 020CDC6C 811082e0
	str      r1, [sp, #0x18]          ; 020CDC70 18108de5
	ldr      r1, [sp, #8]             ; 020CDC74 08109de5
	ldr      r6, [pc, #0x110]         ; 020CDC78 10619fe5
	add      r0, r0, r1, lsl #1       ; 020CDC7C 810080e0
	str      r0, [sp, #0x10]          ; 020CDC80 10008de5
	mvn      r0, #0                   ; 020CDC84 0000e0e3
	add      fp, r8, #1               ; 020CDC88 01b088e2
	str      r0, [sp, #0x14]          ; 020CDC8C 14008de5
.loc_020CDC90:
	ldr      r0, [sp, #0x10]          ; 020CDC90 10009de5
	lsl      r1, r5, #1               ; 020CDC94 8510a0e1
	ldrsh    r4, [r1, r0]             ; 020CDC98 f04091e1
	ldr      r0, [sp, #0xc]           ; 020CDC9C 0c009de5
	cmp      r4, r0                   ; 020CDCA0 000054e1
	bgt      .loc_020CDCF8            ; 020CDCA4 130000ca
	ldr      r0, [r6]                 ; 020CDCA8 000096e5
	ldr      r2, [sp, #8]             ; 020CDCAC 08209de5
	ldrsh    r0, [r0, #0x6a]          ; 020CDCB0 fa06d0e1
	add      r2, r2, r5               ; 020CDCB4 052082e0
	lsl      r2, r2, #0x10            ; 020CDCB8 0228a0e1
	mov      r1, r5                   ; 020CDCBC 0510a0e1
	asr      r2, r2, #0x10            ; 020CDCC0 4228a0e1
	bl       Format_020CBE7C          ; 020CDCC4 6cf8ffeb
	ldr      r7, [r6]                 ; 020CDCC8 007096e5
	ldr      r2, [sp, #0x14]          ; 020CDCCC 14209de5
	mov      r1, #0x40                ; 020CDCD0 4010a0e3
	str      r2, [sp]                 ; 020CDCD4 00208de5
	lsl      r2, r5, #5               ; 020CDCD8 8522a0e1
	str      r0, [sp, #4]             ; 020CDCDC 04008de5
	add      r0, r7, #0x14            ; 020CDCE0 140087e2
	add      r2, r2, #0x38            ; 020CDCE4 382082e2
	mov      r3, #0                   ; 020CDCE8 0030a0e3
	bl       CanvasDrawText           ; 020CDCEC 62edfeeb
	add      r0, r7, #0x14            ; 020CDCF0 140087e2
	bl       CanvasUpload             ; 020CDCF4 6aedfeeb
.loc_020CDCF8:
	ldr      r0, [sp, #0x18]          ; 020CDCF8 18009de5
	lsl      r1, r5, #1               ; 020CDCFC 8510a0e1
	ldrsh    r0, [r1, r0]             ; 020CDD00 f00091e1
	cmp      r0, #0                   ; 020CDD04 000050e3
	beq      .loc_020CDD28            ; 020CDD08 0600000a
	ldr      r0, [r6]                 ; 020CDD0C 000096e5
	mov      r1, #1                   ; 020CDD10 0110a0e3
	add      r0, r0, r5, lsl #2       ; 020CDD14 050180e0
	bl       UiObjSetFlag2            ; 020CDD18 11f3ffeb
	ldr      r0, [r6]                 ; 020CDD1C 000096e5
	mov      r1, #3                   ; 020CDD20 0310a0e3
	b        .loc_020CDD6C            ; 020CDD24 100000ea
.loc_020CDD28:
	ldr      r7, [r6]                 ; 020CDD28 007096e5
	bl       QuestFindActive          ; 020CDD2C 8f2000eb
	ldrsh    r1, [r7, #0x6a]          ; 020CDD30 fa16d7e1
	cmp      r1, r0                   ; 020CDD34 000051e1
	bne      .loc_020CDD74            ; 020CDD38 0d00001a
	cmp      sb, #0                   ; 020CDD3C 000059e3
	bne      .loc_020CDD50            ; 020CDD40 0200001a
	cmp      r8, r4                   ; 020CDD44 040058e1
	bne      .loc_020CDD74            ; 020CDD48 0900001a
	b        .loc_020CDD58            ; 020CDD4C 010000ea
.loc_020CDD50:
	cmp      fp, r4                   ; 020CDD50 04005be1
	bne      .loc_020CDD74            ; 020CDD54 0600001a
.loc_020CDD58:
	add      r0, r7, r5, lsl #2       ; 020CDD58 050187e0
	mov      r1, #1                   ; 020CDD5C 0110a0e3
	bl       UiObjSetFlag2            ; 020CDD60 fff2ffeb
	ldr      r0, [r6]                 ; 020CDD64 000096e5
	mov      r1, #4                   ; 020CDD68 0410a0e3
.loc_020CDD6C:
	add      r0, r0, r5, lsl #2       ; 020CDD6C 050180e0
	bl       Sub_020CA930             ; 020CDD70 eef2ffeb
.loc_020CDD74:
	add      r0, r5, #1               ; 020CDD74 010085e2
	lsl      r0, r0, #0x10            ; 020CDD78 0008a0e1
	cmp      sl, r0, asr #16          ; 020CDD7C 40085ae1
	asr      r5, r0, #0x10            ; 020CDD80 4058a0e1
	bgt      .loc_020CDC90            ; 020CDD84 c1ffffca
	add      sp, sp, #0x4c            ; 020CDD88 4cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CDD8C f08fbde8
	.word    0x0223AFF0          ; 020CDD90


Sub_020CDD94::
; Contains a loop
; arm at 0x020CDD94, 0x184 bytes
; calls: ImageLoad, Sub_02087A48, Sub_020881FC, Sub_020CA7D4, Thunk_02088E5C, Sub_020CD948
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020CDD94 f8432de9
	sub      sp, sp, #0x60            ; 020CDD98 60d04de2
	ldr      sb, [pc, #0x16c]         ; 020CDD9C 6c919fe5
	ldr      r1, [sb]                 ; 020CDDA0 001099e5
	ldrsh    r0, [r1, #0x66]          ; 020CDDA4 f606d1e1
	cmp      r0, #0x64                ; 020CDDA8 640050e3
	beq      .loc_020CDDC0            ; 020CDDAC 0300000a
	cmp      r0, #0xc8                ; 020CDDB0 c80050e3
	beq      .loc_020CDEE8            ; 020CDDB4 4b00000a
	add      sp, sp, #0x60            ; 020CDDB8 60d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020CDDBC f883bde8
.loc_020CDDC0:
	mov      r5, #0x3e                ; 020CDDC0 3e50a0e3
	mov      r0, r5                   ; 020CDDC4 0500a0e1
	bl       ImageLoad                ; 020CDDC8 d6e8feeb
	mov      r8, #0                   ; 020CDDCC 0080a0e3
	str      r8, [sp]                 ; 020CDDD0 00808de5
	mov      r4, #1                   ; 020CDDD4 0140a0e3
	str      r8, [sp, #4]             ; 020CDDD8 04808de5
	mov      r0, r4                   ; 020CDDDC 0400a0e1
	mov      r2, r5                   ; 020CDDE0 0520a0e1
	mov      r3, r8                   ; 020CDDE4 0830a0e1
	mov      r1, #3                   ; 020CDDE8 0310a0e3
	str      r8, [sp, #8]             ; 020CDDEC 08808de5
	bl       Sub_02087A48             ; 020CDDF0 14e7feeb
	mov      r0, r5                   ; 020CDDF4 0500a0e1
	bl       Sub_020881FC             ; 020CDDF8 ffe8feeb
	mov      r2, #0x61                ; 020CDDFC 6120a0e3
	mov      r1, #0x20                ; 020CDE00 2010a0e3
	mov      r0, #0x30                ; 020CDE04 3000a0e3
	ldr      r5, [pc, #0x104]         ; 020CDE08 04519fe5
	str      r2, [sp, #0xc]           ; 020CDE0C 0c208de5
	strb     r4, [sp, #0x25]          ; 020CDE10 2540cde5
	strb     r1, [sp, #0x24]          ; 020CDE14 2410cde5
	str      r0, [sp, #0x10]          ; 020CDE18 10008de5
	mov      r7, r8                   ; 020CDE1C 0870a0e1
	add      r6, sp, #0xc             ; 020CDE20 0c608de2
.loc_020CDE24:
	lsl      r0, r8, #5               ; 020CDE24 8802a0e1
	add      r0, r0, #0x48            ; 020CDE28 480080e2
	str      r0, [sp, #0x14]          ; 020CDE2C 14008de5
	str      r7, [sp]                 ; 020CDE30 00708de5
	str      r6, [sp, #4]             ; 020CDE34 04608de5
	ldr      r0, [sb]                 ; 020CDE38 000099e5
	mov      r1, r5                   ; 020CDE3C 0510a0e1
	mov      r2, r4                   ; 020CDE40 0420a0e1
	mov      r3, r4                   ; 020CDE44 0430a0e1
	add      r0, r0, r8, lsl #2       ; 020CDE48 080180e0
	bl       Sub_020CA7D4             ; 020CDE4C 60f2ffeb
	add      r0, r8, #1               ; 020CDE50 010088e2
	lsl      r0, r0, #0x10            ; 020CDE54 0008a0e1
	asr      r8, r0, #0x10            ; 020CDE58 4088a0e1
	cmp      r8, #4                   ; 020CDE5C 040058e3
	blt      .loc_020CDE24            ; 020CDE60 efffffba
	ldr      r5, [pc, #0xa4]          ; 020CDE64 a4509fe5
	ldr      r8, [r5]                 ; 020CDE68 008095e5
	ldrsh    r0, [r8, #0x64]          ; 020CDE6C f406d8e1
	cmp      r0, #0                   ; 020CDE70 000050e3
	bne      .loc_020CDECC            ; 020CDE74 1400001a
	mov      r6, #3                   ; 020CDE78 0360a0e3
	mov      r3, #0x20                ; 020CDE7C 2030a0e3
	mov      r2, #0x18                ; 020CDE80 1820a0e3
	add      r1, sp, #0x30            ; 020CDE84 30108de2
	add      r0, r8, #0x14            ; 020CDE88 140088e2
	str      r4, [sp, #0x30]          ; 020CDE8C 30408de5
	str      r4, [sp, #0x34]          ; 020CDE90 34408de5
	str      r7, [sp, #0x38]          ; 020CDE94 38708de5
	str      r4, [sp, #0x3c]          ; 020CDE98 3c408de5
	str      r4, [sp, #0x40]          ; 020CDE9C 40408de5
	str      r6, [sp, #0x44]          ; 020CDEA0 44608de5
	str      r4, [sp, #0x4c]          ; 020CDEA4 4c408de5
	str      r7, [sp, #0x48]          ; 020CDEA8 48708de5
	strh     r3, [sp, #0x50]          ; 020CDEAC b035cde1
	strh     r2, [sp, #0x52]          ; 020CDEB0 b225cde1
	strh     r7, [sp, #0x54]          ; 020CDEB4 b475cde1
	strh     r7, [sp, #0x56]          ; 020CDEB8 b675cde1
	strh     r7, [sp, #0x58]          ; 020CDEBC b875cde1
	bl       Thunk_02088E5C           ; 020CDEC0 e5ebfeeb
	ldr      r0, [r5]                 ; 020CDEC4 000095e5
	strh     r4, [r0, #0x64]          ; 020CDEC8 b446c0e1
.loc_020CDECC:
	bl       Sub_020CD948             ; 020CDECC 9dfeffeb
	ldr      r0, [pc, #0x38]          ; 020CDED0 38009fe5
	mov      r1, #0xc8                ; 020CDED4 c810a0e3
	ldr      r0, [r0]                 ; 020CDED8 000090e5
	add      sp, sp, #0x60            ; 020CDEDC 60d08de2
	strh     r1, [r0, #0x66]          ; 020CDEE0 b616c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020CDEE4 f883bde8
.loc_020CDEE8:
	ldrsh    r0, [r1, #0x68]          ; 020CDEE8 f806d1e1
	cmp      r0, #0                   ; 020CDEEC 000050e3
	addeq    sp, sp, #0x60            ; 020CDEF0 60d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020CDEF4 f883bd08
	bl       Sub_020CD948             ; 020CDEF8 92feffeb
	ldr      r0, [sb]                 ; 020CDEFC 000099e5
	mov      r1, #0                   ; 020CDF00 0010a0e3
	strh     r1, [r0, #0x68]          ; 020CDF04 b816c0e1
	add      sp, sp, #0x60            ; 020CDF08 60d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020CDF0C f883bde8
	.word    0x0223AFF0          ; 020CDF10
	.word    0x00000BA4          ; 020CDF14


QuestSub_020CDF18::
; General logic (not yet identified)
; arm at 0x020CDF18, 0x40 bytes, class: display
; calls: TaskCreate, ModeChange, QuestSub_020CDF68
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020CDF18 08402de9
	; func pointer
	ldr      r0, [pc, #0x24]          ; 020CDF1C 24009fe5
	ldr      r1, [pc, #0x24]          ; 020CDF20 24109fe5
	bl       TaskCreate               ; 020CDF24 40acfeeb
	ldr      r1, [pc, #0x20]          ; 020CDF28 20109fe5
	; func pointer
	ldr      r2, [pc, #0x20]          ; 020CDF2C 20209fe5
	str      r0, [r1, #4]             ; 020CDF30 040081e5
	str      r2, [r0, #0x10]          ; 020CDF34 102080e5
	mov      r0, #0xf                 ; 020CDF38 0f00a0e3
	bl       ModeChange               ; 020CDF3C f2d6feeb
	bl       QuestSub_020CDF68        ; 020CDF40 080000eb
	pop      {r3, pc}                 ; 020CDF44 0880bde8
	; func pointer -> Sub_020CE08C
	.word    0x020CE08C          ; 020CDF48
	.word    0x00000203          ; 020CDF4C
	.word    0x0223B2F4          ; 020CDF50
	; func pointer -> Sub_020CE024
	.word    0x020CE024          ; 020CDF54


QuestSub_020CDF58::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CDF58, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 020CDF58 04009fe5
	ldr      r0, [r0]                 ; 020CDF5C 000090e5
	bx       lr                       ; 020CDF60 1eff2fe1
	.word    0x0223B2F4          ; 020CDF64


QuestSub_020CDF68::
; General logic (not yet identified)
; arm at 0x020CDF68, 0xBC bytes
; calls: Sub_0207EC24, HeapAlloc, AllocCountInc, MiCpuFill8, EventFlagSet, ResourceRefAcquire, MusicPlay, QuestSub_020CBD74 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020CDF68 f8402de9
	ldr      r4, [pc, #0xa4]          ; 020CDF6C a4409fe5
	mov      r0, #0                   ; 020CDF70 0000a0e3
	mov      r1, r4                   ; 020CDF74 0410a0e1
	bl       Sub_0207EC24             ; 020CDF78 29c3feeb
	mov      r1, r4                   ; 020CDF7C 0410a0e1
	mov      r0, #1                   ; 020CDF80 0100a0e3
	bl       Sub_0207EC24             ; 020CDF84 26c3feeb
	ldr      r0, [pc, #0x8c]          ; 020CDF88 8c009fe5
	mov      r1, #0x1f0               ; 020CDF8C 1f1ea0e3
	ldr      r0, [r0]                 ; 020CDF90 000090e5
	mov      r2, #4                   ; 020CDF94 0420a0e3
	bl       HeapAlloc                ; 020CDF98 cb69fdeb
	movs     r7, r0                   ; 020CDF9C 0070b0e1
	beq      .loc_020CDFA8            ; 020CDFA0 0000000a
	bl       AllocCountInc            ; 020CDFA4 5bb0feeb
.loc_020CDFA8:
	ldr      r4, [pc, #0x70]          ; 020CDFA8 70409fe5
	mov      r6, #0                   ; 020CDFAC 0060a0e3
	ldr      r0, [r4, #4]             ; 020CDFB0 040094e5
	mov      r5, #0x1f0               ; 020CDFB4 1f5ea0e3
	str      r7, [r0, #0x1c]          ; 020CDFB8 1c7080e5
	ldr      r0, [r4, #4]             ; 020CDFBC 040094e5
	mov      r1, r6                   ; 020CDFC0 0610a0e1
	ldr      r0, [r0, #0x1c]          ; 020CDFC4 1c0090e5
	mov      r2, r5                   ; 020CDFC8 0520a0e1
	bl       MiCpuFill8               ; 020CDFCC ede7fceb
	ldr      r1, [r4, #4]             ; 020CDFD0 041094e5
	add      r0, r5, #0x2d8           ; 020CDFD4 b60f85e2
	ldr      r1, [r1, #0x1c]          ; 020CDFD8 1c1091e5
	mov      r2, #0x64                ; 020CDFDC 6420a0e3
	add      r1, r1, #0x100           ; 020CDFE0 011c81e2
	strh     r2, [r1, #0xe8]          ; 020CDFE4 b82ec1e1
	bl       EventFlagSet             ; 020CDFE8 1b7cffeb
	mov      r0, r6                   ; 020CDFEC 0600a0e1
	bl       ResourceRefAcquire       ; 020CDFF0 4debfeeb
	mov      r0, #6                   ; 020CDFF4 0600a0e3
	bl       ResourceRefAcquire       ; 020CDFF8 4bebfeeb
	mov      r0, r6                   ; 020CDFFC 0600a0e1
	bl       MusicPlay                ; 020CE000 f6f7feeb
	bl       QuestSub_020CBD74        ; 020CE004 5af7ffeb
	mov      r0, #1                   ; 020CE008 0100a0e3
	str      r0, [r4]                 ; 020CE00C 000084e5
	bl       QuestDataOpen            ; 020CE010 ac1f00eb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE014 f880bde8
	.word    0x00007FFF          ; 020CE018
	.word    0x02173614          ; 020CE01C
	.word    0x0223B2F4          ; 020CE020


Sub_020CE024::
; General logic (not yet identified)
; arm at 0x020CE024, 0x68 bytes
; calls: Sub_020CBDC4, QuestDataClose, MusicStop, AllocCountDec, HeapFree, Display_02083B54, ResourceRefRelease
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020CE024 10402de9
	bl       Sub_020CBDC4             ; 020CE028 65f7ffeb
	bl       QuestDataClose           ; 020CE02C b41f00eb
	mvn      r0, #0                   ; 020CE030 0000e0e3
	bl       MusicStop                ; 020CE034 25f8feeb
	ldr      r0, [pc, #0x44]          ; 020CE038 44009fe5
	ldr      r0, [r0, #4]             ; 020CE03C 040090e5
	ldr      r4, [r0, #0x1c]          ; 020CE040 1c4090e5
	cmp      r4, #0                   ; 020CE044 000054e3
	beq      .loc_020CE050            ; 020CE048 0000000a
	bl       AllocCountDec            ; 020CE04C 37b0feeb
.loc_020CE050:
	ldr      r0, [pc, #0x30]          ; 020CE050 30009fe5
	mov      r1, r4                   ; 020CE054 0410a0e1
	ldr      r0, [r0]                 ; 020CE058 000090e5
	bl       HeapFree                 ; 020CE05C a669fdeb
	bl       Display_02083B54         ; 020CE060 bbd6feeb
	mov      r0, #6                   ; 020CE064 0600a0e3
	bl       ResourceRefRelease       ; 020CE068 4debfeeb
	mov      r4, #0                   ; 020CE06C 0040a0e3
	mov      r0, r4                   ; 020CE070 0400a0e1
	bl       ResourceRefRelease       ; 020CE074 4aebfeeb
	ldr      r0, [pc, #4]             ; 020CE078 04009fe5
	str      r4, [r0]                 ; 020CE07C 004080e5
	pop      {r4, pc}                 ; 020CE080 1080bde8
	.word    0x0223B2F4          ; 020CE084
	.word    0x02173614          ; 020CE088


Sub_020CE08C::
; General logic (not yet identified)
; arm at 0x020CE08C, 0x38 bytes
; calls: Sub_020CE1D0, Sub_020CBE18, TaskGetCurrent, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020CE08C 08402de9
	bl       Sub_020CE1D0             ; 020CE090 4e0000eb
	bl       Sub_020CBE18             ; 020CE094 5ff7ffeb
	ldr      r0, [pc, #0x20]          ; 020CE098 20009fe5
	ldr      r0, [r0, #4]             ; 020CE09C 040090e5
	ldr      r0, [r0, #0x1c]          ; 020CE0A0 1c0090e5
	add      r0, r0, #0x100           ; 020CE0A4 010c80e2
	ldrsh    r0, [r0, #0xe8]          ; 020CE0A8 f80ed0e1
	cmp      r0, #0                   ; 020CE0AC 000050e3
	popne    {r3, pc}                 ; 020CE0B0 0880bd18
	bl       TaskGetCurrent           ; 020CE0B4 21acfeeb
	bl       TaskDelete               ; 020CE0B8 16acfeeb
	pop      {r3, pc}                 ; 020CE0BC 0880bde8
	.word    0x0223B2F4          ; 020CE0C0

