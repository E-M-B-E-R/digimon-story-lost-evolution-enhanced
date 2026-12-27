; format/format_020C302C.s  0x020C302C-0x020C812C  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


MenuSub_020C302C::
; General logic (not yet identified)
; arm at 0x020C302C, 0x53C bytes
; calls: PadGetPressed, PadGetRepeat, MenuSub_020CA4AC, TouchFindRectSmall, MsgWindowIsClosed, UiObjSetFlag2ByHandle, UiFadeOut, PaletteFlashStart ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C302C f04f2de9
	sub      sp, sp, #0x1c            ; 020C3030 1cd04de2
	mov      sl, r0                   ; 020C3034 00a0a0e1
	ldr      r1, [sl, #0x8c]          ; 020C3038 8c109ae5
	mov      r4, #1                   ; 020C303C 0140a0e3
	ldr      r0, [r1, #0x1d4]         ; 020C3040 d40191e5
	mov      r5, #0                   ; 020C3044 0050a0e3
	tst      r0, #0x10000000          ; 020C3048 010210e3
	addne    sp, sp, #0x1c            ; 020C304C 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C3050 f08fbd18
	add      r0, r1, #0x100           ; 020C3054 010c81e2
	ldrsh    r7, [r0, #0xe8]          ; 020C3058 f87ed0e1
	ldrsh    r8, [r0, #0xea]          ; 020C305C fa8ed0e1
	bl       PadGetPressed            ; 020C3060 d6dcfeeb
	mov      r6, r0                   ; 020C3064 0060a0e1
	bl       PadGetRepeat             ; 020C3068 e0dcfeeb
	mov      sb, r0                   ; 020C306C 0090a0e1
	mov      r0, r5                   ; 020C3070 0500a0e1
	bl       MenuSub_020CA4AC         ; 020C3074 0c1d00eb
	mov      fp, #0xa                 ; 020C3078 0ab0a0e3
	mov      r1, r0                   ; 020C307C 0010a0e1
	mov      r0, r5                   ; 020C3080 0500a0e1
	mov      r2, fp                   ; 020C3084 0b20a0e1
	bl       TouchFindRectSmall       ; 020C3088 e4d6ffeb
	mov      r0, r5                   ; 020C308C 0500a0e1
	bl       MenuSub_020CA4AC         ; 020C3090 051d00eb
	mov      r1, r0                   ; 020C3094 0010a0e1
	mov      r2, fp                   ; 020C3098 0b20a0e1
	mov      r0, r4                   ; 020C309C 0400a0e1
	bl       TouchFindRectSmall       ; 020C30A0 ded6ffeb
	ldr      r2, [sl, #0x8c]          ; 020C30A4 8c209ae5
	ldr      r1, [r2, #0x1d4]         ; 020C30A8 d41192e5
	tst      r1, #1                   ; 020C30AC 010011e3
	beq      .loc_020C31A8            ; 020C30B0 3c00000a
	bl       MsgWindowIsClosed        ; 020C30B4 ab5effeb
	cmp      r0, #1                   ; 020C30B8 010050e3
	addne    sp, sp, #0x1c            ; 020C30BC 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C30C0 f08fbd18
	ldr      r2, [sl, #0x8c]          ; 020C30C4 8c209ae5
	mov      r0, r4                   ; 020C30C8 0400a0e1
	ldr      r1, [r2, #0x1d4]         ; 020C30CC d41192e5
	bic      r1, r1, #1               ; 020C30D0 0110c1e3
	str      r1, [r2, #0x1d4]         ; 020C30D4 d41182e5
	ldr      r1, [sl, #0x8c]          ; 020C30D8 8c109ae5
	ldr      r1, [r1, #0x90]          ; 020C30DC 901091e5
	bl       UiObjSetFlag2ByHandle    ; 020C30E0 5e0d00eb
	ldr      r1, [sl, #0x8c]          ; 020C30E4 8c109ae5
	ldr      r0, [r1, #0x1d0]         ; 020C30E8 d00191e5
	cmp      r0, #0                   ; 020C30EC 000050e3
	bne      .loc_020C310C            ; 020C30F0 0500001a
	bl       UiFadeOut                ; 020C30F4 861400eb
	ldr      r0, [sl, #0x8c]          ; 020C30F8 8c009ae5
	mov      r1, #5                   ; 020C30FC 0510a0e3
	str      r1, [r0, #0x1d8]         ; 020C3100 d81180e5
	add      sp, sp, #0x1c            ; 020C3104 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C3108 f08fbde8
.loc_020C310C:
	cmp      r0, #1                   ; 020C310C 010050e3
	addne    sp, sp, #0x1c            ; 020C3110 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C3114 f08fbd18
	ldr      r0, [r1, #0x1d4]         ; 020C3118 d40191e5
	rsb      r3, r4, #0x8000          ; 020C311C 023964e2
	orr      r0, r0, #4               ; 020C3120 040080e3
	str      r0, [r1, #0x1d4]         ; 020C3124 d40181e5
	ldr      r0, [sl, #0x8c]          ; 020C3128 8c009ae5
	mov      r4, #0x8000              ; 020C312C 0249a0e3
	add      r1, r0, #0x100           ; 020C3130 011c80e2
	ldrsh    r6, [r1, #0xe8]          ; 020C3134 f86ed1e1
	mov      r0, #0x80                ; 020C3138 8000a0e3
	mov      r2, #0x10                ; 020C313C 1020a0e3
	strh     r6, [r1, #0xec]          ; 020C3140 bc6ec1e1
	ldr      r1, [sl, #0x8c]          ; 020C3144 8c109ae5
	add      r1, r1, #0x100           ; 020C3148 011c81e2
	ldrsh    r6, [r1, #0xea]          ; 020C314C fa6ed1e1
	strh     r6, [r1, #0xee]          ; 020C3150 be6ec1e1
	ldr      r8, [sl, #0x8c]          ; 020C3154 8c809ae5
	stm      sp, {r3, r4, r5}         ; 020C3158 38008de8
	add      r1, r8, #0x100           ; 020C315C 011c88e2
	ldrsh    r6, [r1, #0xea]          ; 020C3160 fa6ed1e1
	ldrsh    r7, [r1, #0xe8]          ; 020C3164 f87ed1e1
	ldr      r4, [sl, #0x2c]          ; 020C3168 2c409ae5
	add      r1, r6, r6, lsl #2       ; 020C316C 061186e0
	add      r1, r7, r1               ; 020C3170 011087e0
	add      r1, r8, r1, lsl #1       ; 020C3174 811088e0
	add      r1, r1, #0x200           ; 020C3178 021c81e2
	ldrsh    r1, [r1]                 ; 020C317C f010d1e1
	add      r1, r1, r4               ; 020C3180 041081e0
	lsl      r1, r1, #4               ; 020C3184 0112a0e1
	bl       PaletteFlashStart        ; 020C3188 4c1fffeb
	ldr      r2, [sl, #0x8c]          ; 020C318C 8c209ae5
	mov      r1, r5                   ; 020C3190 0510a0e1
	str      r0, [r2, #0x184]         ; 020C3194 840182e5
	mov      r0, sl                   ; 020C3198 0a00a0e1
	bl       MenuSub_020C3B4C         ; 020C319C 6a0200eb
	add      sp, sp, #0x1c            ; 020C31A0 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C31A4 f08fbde8
.loc_020C31A8:
	add      r1, r2, #0x100           ; 020C31A8 011c82e2
	ldrsh    r3, [r1, #0xea]          ; 020C31AC fa3ed1e1
	mov      r1, #4                   ; 020C31B0 0410a0e3
	mov      r4, r5                   ; 020C31B4 0540a0e1
	cmp      r3, #1                   ; 020C31B8 010053e3
	moveq    r1, #2                   ; 020C31BC 0210a003
	tst      sb, #0x10                ; 020C31C0 100019e3
	beq      .loc_020C31F0            ; 020C31C4 0900000a
	add      r2, r2, #0x100           ; 020C31C8 012c82e2
	ldrsh    r3, [r2, #0xe8]          ; 020C31CC f83ed2e1
	add      r3, r3, #1               ; 020C31D0 013083e2
	strh     r3, [r2, #0xe8]          ; 020C31D4 b83ec2e1
	ldr      r2, [sl, #0x8c]          ; 020C31D8 8c209ae5
	add      r2, r2, #0x100           ; 020C31DC 012c82e2
	ldrsh    r3, [r2, #0xe8]          ; 020C31E0 f83ed2e1
	cmp      r3, r1                   ; 020C31E4 010053e1
	strhge   r1, [r2, #0xe8]          ; 020C31E8 b81ec2a1
	b        .loc_020C3220            ; 020C31EC 0b0000ea
.loc_020C31F0:
	tst      sb, #0x20                ; 020C31F0 200019e3
	mov      r3, #0                   ; 020C31F4 0030a0e3
	beq      .loc_020C3220            ; 020C31F8 0800000a
	add      r1, r2, #0x100           ; 020C31FC 011c82e2
	ldrsh    r2, [r1, #0xe8]          ; 020C3200 f82ed1e1
	sub      r2, r2, #1               ; 020C3204 012042e2
	strh     r2, [r1, #0xe8]          ; 020C3208 b82ec1e1
	ldr      r1, [sl, #0x8c]          ; 020C320C 8c109ae5
	add      r1, r1, #0x100           ; 020C3210 011c81e2
	ldrsh    r2, [r1, #0xe8]          ; 020C3214 f82ed1e1
	cmp      r2, #0                   ; 020C3218 000052e3
	strhle   r3, [r1, #0xe8]          ; 020C321C b83ec1d1
.loc_020C3220:
	tst      sb, #0x40                ; 020C3220 400019e3
	mov      r2, #1                   ; 020C3224 0120a0e3
	mov      r5, #2                   ; 020C3228 0250a0e3
	beq      .loc_020C3290            ; 020C322C 1700000a
	ldr      r1, [sl, #0x8c]          ; 020C3230 8c109ae5
	add      r1, r1, #0x100           ; 020C3234 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020C3238 fa3ed1e1
	cmp      r3, #1                   ; 020C323C 010053e3
	bne      .loc_020C3264            ; 020C3240 0700001a
	ldrsh    r3, [r1, #0xe8]          ; 020C3244 f83ed1e1
	cmp      r3, #0                   ; 020C3248 000053e3
	strhle   r2, [r1, #0xe8]          ; 020C324C b82ec1d1
	ble      .loc_020C3264            ; 020C3250 030000da
	cmp      r3, #2                   ; 020C3254 020053e3
	movge    r2, #3                   ; 020C3258 0320a0a3
	strhge   r2, [r1, #0xe8]          ; 020C325C b82ec1a1
	strhlt   r5, [r1, #0xe8]          ; 020C3260 b85ec1b1
.loc_020C3264:
	ldr      r1, [sl, #0x8c]          ; 020C3264 8c109ae5
	add      r1, r1, #0x100           ; 020C3268 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020C326C fa2ed1e1
	sub      r2, r2, #1               ; 020C3270 012042e2
	strh     r2, [r1, #0xea]          ; 020C3274 ba2ec1e1
	ldr      r1, [sl, #0x8c]          ; 020C3278 8c109ae5
	add      r1, r1, #0x100           ; 020C327C 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020C3280 fa2ed1e1
	cmp      r2, #0                   ; 020C3284 000052e3
	strhle   r4, [r1, #0xea]          ; 020C3288 ba4ec1d1
	b        .loc_020C32F4            ; 020C328C 180000ea
.loc_020C3290:
	tst      sb, #0x80                ; 020C3290 800019e3
	beq      .loc_020C32F4            ; 020C3294 1600000a
	ldr      r1, [sl, #0x8c]          ; 020C3298 8c109ae5
	add      r1, r1, #0x100           ; 020C329C 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020C32A0 fa3ed1e1
	cmp      r3, #0                   ; 020C32A4 000053e3
	bne      .loc_020C32CC            ; 020C32A8 0700001a
	ldrsh    sb, [r1, #0xe8]          ; 020C32AC f89ed1e1
	mov      r3, r2                   ; 020C32B0 0230a0e1
	cmp      sb, #1                   ; 020C32B4 010059e3
	strhle   r4, [r1, #0xe8]          ; 020C32B8 b84ec1d1
	ble      .loc_020C32CC            ; 020C32BC 020000da
	cmp      sb, #3                   ; 020C32C0 030059e3
	strhge   r5, [r1, #0xe8]          ; 020C32C4 b85ec1a1
	strhlt   r3, [r1, #0xe8]          ; 020C32C8 b83ec1b1
.loc_020C32CC:
	ldr      r1, [sl, #0x8c]          ; 020C32CC 8c109ae5
	add      r1, r1, #0x100           ; 020C32D0 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020C32D4 fa3ed1e1
	add      r3, r3, #1               ; 020C32D8 013083e2
	strh     r3, [r1, #0xea]          ; 020C32DC ba3ec1e1
	ldr      r1, [sl, #0x8c]          ; 020C32E0 8c109ae5
	add      r1, r1, #0x100           ; 020C32E4 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020C32E8 fa3ed1e1
	cmp      r3, #1                   ; 020C32EC 010053e3
	strhge   r2, [r1, #0xea]          ; 020C32F0 ba2ec1a1
.loc_020C32F4:
	cmp      r0, #0                   ; 020C32F4 000050e3
	mov      r1, #1                   ; 020C32F8 0110a0e3
	mov      r2, #0                   ; 020C32FC 0020a0e3
	blt      .loc_020C3340            ; 020C3300 0e0000ba
	cmp      r0, #4                   ; 020C3304 040050e3
	bgt      .loc_020C3340            ; 020C3308 0c0000ca
	ldr      r3, [sl, #0x8c]          ; 020C330C 8c309ae5
	add      r3, r3, #0x100           ; 020C3310 013c83e2
	strh     r0, [r3, #0xe8]          ; 020C3314 b80ec3e1
	ldr      r3, [sl, #0x8c]          ; 020C3318 8c309ae5
	add      r3, r3, #0x100           ; 020C331C 013c83e2
	strh     r2, [r3, #0xea]          ; 020C3320 ba2ec3e1
	ldr      r3, [sl, #0x8c]          ; 020C3324 8c309ae5
	add      r3, r3, #0x100           ; 020C3328 013c83e2
	ldrsh    sb, [r3, #0xe8]          ; 020C332C f89ed3e1
	cmp      r7, sb                   ; 020C3330 090057e1
	ldrsheq  r3, [r3, #0xea]          ; 020C3334 fa3ed301
	cmpeq    r8, r3                   ; 020C3338 03005801
	moveq    r2, r1                   ; 020C333C 0120a001
.loc_020C3340:
	cmp      r0, #5                   ; 020C3340 050050e3
	blt      .loc_020C3388            ; 020C3344 0f0000ba
	cmp      r0, #7                   ; 020C3348 070050e3
	bgt      .loc_020C3388            ; 020C334C 0d0000ca
	ldr      r3, [sl, #0x8c]          ; 020C3350 8c309ae5
	sub      sb, r0, #5               ; 020C3354 059040e2
	add      r3, r3, #0x100           ; 020C3358 013c83e2
	strh     sb, [r3, #0xe8]          ; 020C335C b89ec3e1
	ldr      r3, [sl, #0x8c]          ; 020C3360 8c309ae5
	add      r3, r3, #0x100           ; 020C3364 013c83e2
	strh     r1, [r3, #0xea]          ; 020C3368 ba1ec3e1
	ldr      r3, [sl, #0x8c]          ; 020C336C 8c309ae5
	add      r3, r3, #0x100           ; 020C3370 013c83e2
	ldrsh    sb, [r3, #0xe8]          ; 020C3374 f89ed3e1
	cmp      r7, sb                   ; 020C3378 090057e1
	ldrsheq  r3, [r3, #0xea]          ; 020C337C fa3ed301
	cmpeq    r8, r3                   ; 020C3380 03005801
	moveq    r2, r1                   ; 020C3384 0120a001
.loc_020C3388:
	ldr      r3, [sl, #0x8c]          ; 020C3388 8c309ae5
	ldr      r1, [r3, #0x1d4]         ; 020C338C d41193e5
	tst      r1, #4                   ; 020C3390 040011e3
	beq      .loc_020C3414            ; 020C3394 1e00000a
	tst      r6, #1                   ; 020C3398 010016e3
	bne      .loc_020C33A8            ; 020C339C 0100001a
	cmp      r2, #1                   ; 020C33A0 010052e3
	bne      .loc_020C33B4            ; 020C33A4 0200001a
.loc_020C33A8:
	mov      r0, sl                   ; 020C33A8 0a00a0e1
	bl       MenuSub_020C37C4         ; 020C33AC 040100eb
	b        .loc_020C348C            ; 020C33B0 350000ea
.loc_020C33B4:
	tst      r6, #2                   ; 020C33B4 020016e3
	bne      .loc_020C33C4            ; 020C33B8 0100001a
	cmp      r0, #8                   ; 020C33BC 080050e3
	bne      .loc_020C348C            ; 020C33C0 3100001a
.loc_020C33C4:
	ldr      r0, [r3, #0x1d4]         ; 020C33C4 d40193e5
	mov      r1, #2                   ; 020C33C8 0210a0e3
	bic      r0, r0, #4               ; 020C33CC 0400c0e3
	str      r0, [r3, #0x1d4]         ; 020C33D0 d40183e5
	ldr      r0, [sl, #0x8c]          ; 020C33D4 8c009ae5
	ldr      r0, [r0, #0x94]          ; 020C33D8 940090e5
	bl       ObjFlagsSet              ; 020C33DC 2807ffeb
	ldr      r0, [sl, #0x8c]          ; 020C33E0 8c009ae5
	ldr      r0, [r0, #0x184]         ; 020C33E4 840190e5
	cmp      r0, #0                   ; 020C33E8 000050e3
	beq      .loc_020C33FC            ; 020C33EC 0200000a
	bl       PaletteAnimStop          ; 020C33F0 f21effeb
	ldr      r0, [sl, #0x8c]          ; 020C33F4 8c009ae5
	str      r4, [r0, #0x184]         ; 020C33F8 844180e5
.loc_020C33FC:
	mov      r0, r5                   ; 020C33FC 0500a0e1
	bl       SoundEffectPlay          ; 020C3400 7323ffeb
	mov      r0, sl                   ; 020C3404 0a00a0e1
	sub      r1, r5, #3               ; 020C3408 031045e2
	bl       MenuSub_020C3B4C         ; 020C340C ce0100eb
	b        .loc_020C348C            ; 020C3410 1d0000ea
.loc_020C3414:
	tst      r6, #1                   ; 020C3414 010016e3
	bne      .loc_020C3424            ; 020C3418 0100001a
	cmp      r2, #1                   ; 020C341C 010052e3
	bne      .loc_020C3464            ; 020C3420 0f00001a
.loc_020C3424:
	add      r0, r3, #0x100           ; 020C3424 010c83e2
	ldrsh    r1, [r0, #0xea]          ; 020C3428 fa1ed0e1
	ldrsh    r2, [r0, #0xe8]          ; 020C342C f82ed0e1
	add      r0, r1, r1, lsl #2       ; 020C3430 010181e0
	add      r0, r2, r0               ; 020C3434 000082e0
	add      r0, r3, r0, lsl #1       ; 020C3438 800083e0
	add      r0, r0, #0x100           ; 020C343C 010c80e2
	ldrsh    r0, [r0, #0xf0]          ; 020C3440 f00fd0e1
	cmn      r0, #1                   ; 020C3444 010070e3
	beq      .loc_020C3458            ; 020C3448 0200000a
	mov      r0, sl                   ; 020C344C 0a00a0e1
	bl       MenuSub_020C2F40         ; 020C3450 bafeffeb
	b        .loc_020C348C            ; 020C3454 0c0000ea
.loc_020C3458:
	mov      r0, #3                   ; 020C3458 0300a0e3
	bl       MenuSub_020B8F60         ; 020C345C bfd6ffeb
	b        .loc_020C348C            ; 020C3460 090000ea
.loc_020C3464:
	tst      r6, #2                   ; 020C3464 020016e3
	bne      .loc_020C3474            ; 020C3468 0100001a
	cmp      r0, #8                   ; 020C346C 080050e3
	bne      .loc_020C348C            ; 020C3470 0500001a
.loc_020C3474:
	bl       UiFadeOut                ; 020C3474 a61300eb
	ldr      r1, [sl, #0x8c]          ; 020C3478 8c109ae5
	mov      r2, #0x15                ; 020C347C 1520a0e3
	mov      r0, #2                   ; 020C3480 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020C3484 d82181e5
	bl       SoundEffectPlay          ; 020C3488 5123ffeb
.loc_020C348C:
	ldr      r1, [sl, #0x8c]          ; 020C348C 8c109ae5
	add      r0, r1, #0x100           ; 020C3490 010c81e2
	ldrsh    r5, [r0, #0xe8]          ; 020C3494 f85ed0e1
	cmp      r7, r5                   ; 020C3498 050057e1
	ldrsheq  r0, [r0, #0xea]          ; 020C349C fa0ed001
	cmpeq    r8, r0                   ; 020C34A0 00005801
	addeq    sp, sp, #0x1c            ; 020C34A4 1cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C34A8 f08fbd08
	add      r3, r1, #0x100           ; 020C34AC 013c81e2
	ldrsh    r2, [r3, #0xea]          ; 020C34B0 fa2ed3e1
	ldrsh    r0, [r3, #0xee]          ; 020C34B4 fe0ed3e1
	ldr      r6, [sl, #0x1c]          ; 020C34B8 1c609ae5
	add      r2, r2, r2, lsl #2       ; 020C34BC 022182e0
	add      r2, r5, r2               ; 020C34C0 022085e0
	lsl      r2, r2, #0x10            ; 020C34C4 0228a0e1
	asr      r5, r2, #0x10            ; 020C34C8 4258a0e1
	add      r1, r1, r5, lsl #1       ; 020C34CC 851081e0
	add      r1, r1, #0x100           ; 020C34D0 011c81e2
	ldrsh    sb, [r1, #0xf0]          ; 020C34D4 f09fd1e1
	rsb      r1, r6, #1               ; 020C34D8 011066e2
	lsl      r1, r1, #0x10            ; 020C34DC 0118a0e1
	ldrsh    r3, [r3, #0xec]          ; 020C34E0 fc3ed3e1
	ldr      r2, [sl, #0x44]          ; 020C34E4 44209ae5
	add      r0, r0, r0, lsl #2       ; 020C34E8 000180e0
	add      r0, r3, r0               ; 020C34EC 000083e0
	lsl      r6, r0, #0x10            ; 020C34F0 0068a0e1
	add      r0, sp, #0xc             ; 020C34F4 0c008de2
	str      r4, [sp, #0xc]           ; 020C34F8 0c408de5
	strh     sb, [sp, #0x14]          ; 020C34FC b491cde1
	strh     sb, [r2]                 ; 020C3500 b090c2e1
	asr      fp, r1, #0x10            ; 020C3504 41b8a0e1
	sub      sb, sp, #0xc             ; 020C3508 0c904de2
	ldm      r0, {r0, r1, r2, r3}     ; 020C350C 0f0090e8
	stm      sb, {r0, r1, r2, r3}     ; 020C3510 0f0089e8
	mov      r0, fp                   ; 020C3514 0b00a0e1
	asr      r6, r6, #0x10            ; 020C3518 4668a0e1
	ldm      sb, {r1, r2, r3}         ; 020C351C 0e0099e8
	bl       Sub_020BBA54             ; 020C3520 4be1ffeb
	add      r0, r8, r8, lsl #2       ; 020C3524 080188e0
	add      r0, r7, r0               ; 020C3528 000087e0
	lsl      r1, r0, #0x10            ; 020C352C 0018a0e1
	mov      r0, sl                   ; 020C3530 0a00a0e1
	mov      r2, r5                   ; 020C3534 0520a0e1
	asr      r1, r1, #0x10            ; 020C3538 4118a0e1
	bl       MenuSub_020C3568         ; 020C353C 090000eb
	mov      r0, sl                   ; 020C3540 0a00a0e1
	bl       MenuSub_020C39C0         ; 020C3544 1d0100eb
	mov      r0, sl                   ; 020C3548 0a00a0e1
	mov      r1, r6                   ; 020C354C 0610a0e1
	mov      r2, r5                   ; 020C3550 0520a0e1
	bl       MenuSub_020C36C0         ; 020C3554 590000eb
	mov      r0, r4                   ; 020C3558 0400a0e1
	bl       SoundEffectPlay          ; 020C355C 1c23ffeb
	add      sp, sp, #0x1c            ; 020C3560 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C3564 f08fbde8


MenuSub_020C3568::
; General logic (not yet identified)
; arm at 0x020C3568, 0xAC bytes
; calls: MenuSub_020CA470, GfxDrawClipped, ResourceLoadFromTemplate
; called from 4 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020C3568 30402de9
	sub      sp, sp, #0xc             ; 020C356C 0cd04de2
	mov      r5, r0                   ; 020C3570 0050a0e1
	mov      r4, r2                   ; 020C3574 0240a0e1
	cmn      r1, #1                   ; 020C3578 010071e3
	beq      .loc_020C35CC            ; 020C357C 1200000a
	add      r0, r1, #2               ; 020C3580 020081e2
	bl       MenuSub_020CA470         ; 020C3584 b91b00eb
	ldrb     r2, [r0, #0xb]           ; 020C3588 0b20d0e5
	ldrb     r1, [r0, #9]             ; 020C358C 0910d0e5
	ldrb     r3, [r0, #0xc]           ; 020C3590 0c30d0e5
	mov      ip, #0                   ; 020C3594 00c0a0e3
	add      r1, r2, r1               ; 020C3598 011082e0
	lsl      r1, r1, #0x10            ; 020C359C 0118a0e1
	asr      r1, r1, #0x10            ; 020C35A0 4118a0e1
	str      r1, [sp]                 ; 020C35A4 00108de5
	ldrb     r0, [r0, #0xa]           ; 020C35A8 0a00d0e5
	add      r0, r3, r0               ; 020C35AC 000083e0
	lsl      r0, r0, #0x10            ; 020C35B0 0008a0e1
	asr      r0, r0, #0x10            ; 020C35B4 4008a0e1
	stmib    sp, {r0, ip}             ; 020C35B8 01108de9
	ldr      r1, [r5, #0x24]          ; 020C35BC 241095e5
	ldr      r0, [r5, #0x20]          ; 020C35C0 200095e5
	sub      r1, r1, #1               ; 020C35C4 011041e2
	bl       GfxDrawClipped           ; 020C35C8 c9e7feeb
.loc_020C35CC:
	add      r0, r4, #2               ; 020C35CC 020084e2
	bl       MenuSub_020CA470         ; 020C35D0 a61b00eb
	mvn      r1, #0                   ; 020C35D4 0010e0e3
	str      r1, [sp]                 ; 020C35D8 00108de5
	str      r1, [sp, #4]             ; 020C35DC 04108de5
	ldr      r1, [r5, #0x24]          ; 020C35E0 241095e5
	ldr      r4, [r5, #0x20]          ; 020C35E4 204095e5
	ldr      r3, [r5, #0x28]          ; 020C35E8 283095e5
	sub      r2, r1, #1               ; 020C35EC 012041e2
	lsl      r1, r4, #0x10            ; 020C35F0 0418a0e1
	lsl      r2, r2, #0x10            ; 020C35F4 0228a0e1
	lsl      r3, r3, #0x10            ; 020C35F8 0338a0e1
	asr      r1, r1, #0x10            ; 020C35FC 4118a0e1
	asr      r2, r2, #0x10            ; 020C3600 4228a0e1
	asr      r3, r3, #0x10            ; 020C3604 4338a0e1
	bl       ResourceLoadFromTemplate ; 020C3608 87d2ffeb
	add      sp, sp, #0xc             ; 020C360C 0cd08de2
	pop      {r4, r5, pc}             ; 020C3610 3080bde8


MenuSub_020C3614::
; General logic (not yet identified)
; arm at 0x020C3614, 0xAC bytes
; calls: BlendSetPercent
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020C3614 08402de9
	ldr      r2, [r0, #0x8c]          ; 020C3618 8c2090e5
	ldr      r1, [r2, #0x1d4]         ; 020C361C d41192e5
	tst      r1, #2                   ; 020C3620 020011e3
	add      r1, r2, #0x200           ; 020C3624 021c82e2
	ldrsh    r2, [r1, #0x14]          ; 020C3628 f421d1e1
	beq      .loc_020C3664            ; 020C362C 0c00000a
	add      r2, r2, #1               ; 020C3630 012082e2
	strh     r2, [r1, #0x14]          ; 020C3634 b421c1e1
	ldr      r1, [r0, #0x8c]          ; 020C3638 8c1090e5
	add      r1, r1, #0x200           ; 020C363C 021c81e2
	ldrsh    r2, [r1, #0x14]          ; 020C3640 f421d1e1
	cmp      r2, #0x64                ; 020C3644 640052e3
	blt      .loc_020C3698            ; 020C3648 120000ba
	mov      r2, #0x64                ; 020C364C 6420a0e3
	strh     r2, [r1, #0x14]          ; 020C3650 b421c1e1
	ldr      r2, [r0, #0x8c]          ; 020C3654 8c2090e5
	ldr      r1, [r2, #0x1d4]         ; 020C3658 d41192e5
	bic      r1, r1, #2               ; 020C365C 0210c1e3
	b        .loc_020C3694            ; 020C3660 0b0000ea
.loc_020C3664:
	sub      r2, r2, #1               ; 020C3664 012042e2
	strh     r2, [r1, #0x14]          ; 020C3668 b421c1e1
	ldr      r1, [r0, #0x8c]          ; 020C366C 8c1090e5
	add      r1, r1, #0x200           ; 020C3670 021c81e2
	ldrsh    r2, [r1, #0x14]          ; 020C3674 f421d1e1
	cmp      r2, #0x28                ; 020C3678 280052e3
	bgt      .loc_020C3698            ; 020C367C 050000ca
	mov      r2, #0x28                ; 020C3680 2820a0e3
	strh     r2, [r1, #0x14]          ; 020C3684 b421c1e1
	ldr      r2, [r0, #0x8c]          ; 020C3688 8c2090e5
	ldr      r1, [r2, #0x1d4]         ; 020C368C d41192e5
	orr      r1, r1, #2               ; 020C3690 021081e3
.loc_020C3694:
	str      r1, [r2, #0x1d4]         ; 020C3694 d41182e5
.loc_020C3698:
	mov      r1, #0x46                ; 020C3698 4610a0e3
	str      r1, [sp]                 ; 020C369C 00108de5
	ldr      r1, [r0, #0x8c]          ; 020C36A0 8c1090e5
	mov      r0, #0                   ; 020C36A4 0000a0e3
	add      r1, r1, #0x200           ; 020C36A8 021c81e2
	ldrsh    r3, [r1, #0x14]          ; 020C36AC f431d1e1
	mov      r1, #2                   ; 020C36B0 0210a0e3
	mov      r2, #0x3c                ; 020C36B4 3c20a0e3
	bl       BlendSetPercent          ; 020C36B8 01f2feeb
	pop      {r3, pc}                 ; 020C36BC 0880bde8


MenuSub_020C36C0::
; Contains a loop
; arm at 0x020C36C0, 0x104 bytes
; calls: ObjFlagsSet, MenuSub_020CA450, ObjFlagsClear, ObjSetAnim, Sub_020CA428, ObjSetPosition
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020C36C0 f0472de9
	mov      r8, r0                   ; 020C36C4 0080a0e1
	ldr      r3, [r8, #0x8c]          ; 020C36C8 8c3098e5
	mov      r7, r2                   ; 020C36CC 0270a0e1
	ldr      r0, [r3, #0x1d4]         ; 020C36D0 d40193e5
	tst      r0, #8                   ; 020C36D4 080010e3
	bne      .loc_020C36EC            ; 020C36D8 0300001a
	ldr      r0, [r3, #0x94]          ; 020C36DC 940093e5
	mov      r1, #2                   ; 020C36E0 0210a0e3
	bl       ObjFlagsSet              ; 020C36E4 6606ffeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020C36E8 f087bde8
.loc_020C36EC:
	mov      r5, r1                   ; 020C36EC 0150a0e1
	cmp      r1, r7                   ; 020C36F0 070051e1
	movgt    r5, r7                   ; 020C36F4 0750a0c1
	mov      r4, #0                   ; 020C36F8 0040a0e3
	movgt    r7, r1                   ; 020C36FC 0170a0c1
	mov      sl, #0                   ; 020C3700 00a0a0e3
.loc_020C3704:
	lsl      r6, sl, #2               ; 020C3704 0a61a0e1
	mov      r0, r6                   ; 020C3708 0600a0e1
	bl       MenuSub_020CA450         ; 020C370C 4f1b00eb
	mov      sb, r0                   ; 020C3710 0090a0e1
	add      r0, r6, #1               ; 020C3714 010086e2
	bl       MenuSub_020CA450         ; 020C3718 4c1b00eb
	cmp      sb, r5                   ; 020C371C 050059e1
	cmpeq    r0, r7                   ; 020C3720 07005001
	bne      .loc_020C3794            ; 020C3724 1a00001a
	add      r0, r6, #2               ; 020C3728 020086e2
	bl       MenuSub_020CA450         ; 020C372C 471b00eb
	mov      r5, r0                   ; 020C3730 0050a0e1
	add      r0, r6, #3               ; 020C3734 030086e2
	bl       MenuSub_020CA450         ; 020C3738 441b00eb
	ldr      r1, [r8, #0x8c]          ; 020C373C 8c1098e5
	mov      r4, r0                   ; 020C3740 0040a0e1
	ldr      r0, [r1, #0x94]          ; 020C3744 940091e5
	mov      r1, #2                   ; 020C3748 0210a0e3
	bl       ObjFlagsClear            ; 020C374C 5606ffeb
	ldr      r0, [r8, #0x8c]          ; 020C3750 8c0098e5
	mov      r1, r5                   ; 020C3754 0510a0e1
	ldr      r0, [r0, #0x94]          ; 020C3758 940090e5
	bl       ObjSetAnim               ; 020C375C e705ffeb
	lsl      r5, r4, #1               ; 020C3760 8450a0e1
	mov      r0, r5                   ; 020C3764 0500a0e1
	bl       Sub_020CA428             ; 020C3768 2e1b00eb
	mov      r4, r0                   ; 020C376C 0040a0e1
	add      r0, r5, #1               ; 020C3770 010085e2
	bl       Sub_020CA428             ; 020C3774 2b1b00eb
	mov      r1, r4                   ; 020C3778 0410a0e1
	mov      r2, r0                   ; 020C377C 0020a0e1
	ldr      r0, [r8, #0x8c]          ; 020C3780 8c0098e5
	ldr      r0, [r0, #0x94]          ; 020C3784 940090e5
	bl       ObjSetPosition           ; 020C3788 b505ffeb
	mov      r4, #1                   ; 020C378C 0140a0e3
	b        .loc_020C37A8            ; 020C3790 040000ea
.loc_020C3794:
	add      r0, sl, #1               ; 020C3794 01008ae2
	lsl      r0, r0, #0x10            ; 020C3798 0008a0e1
	asr      sl, r0, #0x10            ; 020C379C 40a8a0e1
	cmp      sl, #0x19                ; 020C37A0 19005ae3
	blt      .loc_020C3704            ; 020C37A4 d6ffffba
.loc_020C37A8:
	cmp      r4, #0                   ; 020C37A8 000054e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020C37AC f087bd18
	ldr      r0, [r8, #0x8c]          ; 020C37B0 8c0098e5
	mov      r1, #2                   ; 020C37B4 0210a0e3
	ldr      r0, [r0, #0x94]          ; 020C37B8 940090e5
	bl       ObjFlagsSet              ; 020C37BC 3006ffeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020C37C0 f087bde8


MenuSub_020C37C4::
; General logic (not yet identified)
; arm at 0x020C37C4, 0x168 bytes
; calls: MenuSub_020C392C, ObjFlagsSet, MenuSub_020C2E1C, Sub_020BBA54, PaletteAnimStop, SoundEffectPlay, MenuSub_020C3B4C, ObjFlagsClear ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020C37C4 78402de9
	sub      sp, sp, #0x14            ; 020C37C8 14d04de2
	mov      r6, r0                   ; 020C37CC 0060a0e1
	ldr      r3, [r6, #0x8c]          ; 020C37D0 8c3096e5
	add      r2, r3, #0x100           ; 020C37D4 012c83e2
	ldrsh    r1, [r2, #0xee]          ; 020C37D8 fe1ed2e1
	ldrsh    r4, [r2, #0xea]          ; 020C37DC fa4ed2e1
	ldrsh    r5, [r2, #0xec]          ; 020C37E0 fc5ed2e1
	add      r1, r1, r1, lsl #2       ; 020C37E4 011181e0
	ldr      ip, [r3, #0x1d4]         ; 020C37E8 d4c193e5
	add      r1, r5, r1               ; 020C37EC 011085e0
	lsl      r1, r1, #0x10            ; 020C37F0 0118a0e1
	ldrsh    r5, [r2, #0xe8]          ; 020C37F4 f85ed2e1
	add      r2, r4, r4, lsl #2       ; 020C37F8 042184e0
	tst      ip, #8                   ; 020C37FC 08001ce3
	add      r2, r5, r2               ; 020C3800 022085e0
	lsl      r2, r2, #0x10            ; 020C3804 0228a0e1
	asr      r4, r1, #0x10            ; 020C3808 4148a0e1
	asr      r5, r2, #0x10            ; 020C380C 4258a0e1
	beq      .loc_020C391C            ; 020C3810 4100000a
	bic      ip, ip, #4               ; 020C3814 04c0cce3
	mov      r1, r4                   ; 020C3818 0410a0e1
	mov      r2, r5                   ; 020C381C 0520a0e1
	str      ip, [r3, #0x1d4]         ; 020C3820 d4c183e5
	bl       MenuSub_020C392C         ; 020C3824 400000eb
	ldr      r0, [r6, #0x8c]          ; 020C3828 8c0096e5
	mov      r1, #2                   ; 020C382C 0210a0e3
	add      r2, r0, r5, lsl #1       ; 020C3830 852080e0
	add      r0, r0, r4, lsl #1       ; 020C3834 840080e0
	add      r2, r2, #0x200           ; 020C3838 022c82e2
	add      r0, r0, #0x200           ; 020C383C 020c80e2
	ldrsh    r3, [r2]                 ; 020C3840 f030d2e1
	ldrsh    r0, [r0]                 ; 020C3844 f000d0e1
	strh     r0, [r2]                 ; 020C3848 b000c2e1
	ldr      r0, [r6, #0x8c]          ; 020C384C 8c0096e5
	add      r0, r0, r4, lsl #1       ; 020C3850 840080e0
	add      r0, r0, #0x200           ; 020C3854 020c80e2
	strh     r3, [r0]                 ; 020C3858 b030c0e1
	ldr      r0, [r6, #0x8c]          ; 020C385C 8c0096e5
	ldr      r0, [r0, #0x94]          ; 020C3860 940090e5
	bl       ObjFlagsSet              ; 020C3864 0606ffeb
	mov      r0, r6                   ; 020C3868 0600a0e1
	bl       MenuSub_020C2E1C         ; 020C386C 6afdffeb
	ldr      r1, [r6, #0x1c]          ; 020C3870 1c1096e5
	ldr      r0, [r6, #0x8c]          ; 020C3874 8c0096e5
	rsb      r2, r1, #1               ; 020C3878 012061e2
	add      r1, r0, r5, lsl #1       ; 020C387C 851080e0
	lsl      r0, r2, #0x10            ; 020C3880 0208a0e1
	asr      ip, r0, #0x10            ; 020C3884 40c8a0e1
	add      r0, r1, #0x100           ; 020C3888 010c81e2
	ldrsh    r1, [r0, #0xf0]          ; 020C388C f01fd0e1
	ldr      r0, [r6, #0x44]          ; 020C3890 440096e5
	mov      r5, #0                   ; 020C3894 0050a0e3
	strh     r1, [r0]                 ; 020C3898 b010c0e1
	str      r5, [sp, #4]             ; 020C389C 04508de5
	sub      r4, sp, #0xc             ; 020C38A0 0c404de2
	add      r0, sp, #4               ; 020C38A4 04008de2
	strh     r1, [sp, #0xc]           ; 020C38A8 bc10cde1
	ldm      r0, {r0, r1, r2, r3}     ; 020C38AC 0f0090e8
	stm      r4, {r0, r1, r2, r3}     ; 020C38B0 0f0084e8
	mov      r0, ip                   ; 020C38B4 0c00a0e1
	ldm      r4, {r1, r2, r3}         ; 020C38B8 0e0094e8
	bl       Sub_020BBA54             ; 020C38BC 64e0ffeb
	ldr      r0, [r6, #0x8c]          ; 020C38C0 8c0096e5
	ldr      r0, [r0, #0x184]         ; 020C38C4 840190e5
	cmp      r0, #0                   ; 020C38C8 000050e3
	beq      .loc_020C38DC            ; 020C38CC 0200000a
	bl       PaletteAnimStop          ; 020C38D0 ba1dffeb
	ldr      r0, [r6, #0x8c]          ; 020C38D4 8c0096e5
	str      r5, [r0, #0x184]         ; 020C38D8 845180e5
.loc_020C38DC:
	mov      r4, #1                   ; 020C38DC 0140a0e3
	mov      r0, r4                   ; 020C38E0 0400a0e1
	bl       SoundEffectPlay          ; 020C38E4 3a22ffeb
	mov      r0, r6                   ; 020C38E8 0600a0e1
	sub      r1, r4, #2               ; 020C38EC 021044e2
	bl       MenuSub_020C3B4C         ; 020C38F0 950000eb
	ldr      r1, [r6, #0x8c]          ; 020C38F4 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020C38F8 d40191e5
	tst      r0, #0x100000            ; 020C38FC 010610e3
	addeq    sp, sp, #0x14            ; 020C3900 14d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 020C3904 7880bd08
	ldr      r0, [r1, #0xa8]          ; 020C3908 a80091e5
	mov      r1, #2                   ; 020C390C 0210a0e3
	bl       ObjFlagsClear            ; 020C3910 e505ffeb
	add      sp, sp, #0x14            ; 020C3914 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020C3918 7880bde8
.loc_020C391C:
	mov      r0, #3                   ; 020C391C 0300a0e3
	bl       MenuSub_020B8F60         ; 020C3920 8ed5ffeb
	add      sp, sp, #0x14            ; 020C3924 14d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020C3928 7880bde8


MenuSub_020C392C::
; Contains a loop
; arm at 0x020C392C, 0x94 bytes
; calls: PartySwap, UiGetParty, PartyFind
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020C392C 70402de9
	sub      sp, sp, #0x18            ; 020C3930 18d04de2
	mov      r5, r0                   ; 020C3934 0050a0e1
	mov      r0, r1                   ; 020C3938 0100a0e1
	mov      r1, r2                   ; 020C393C 0210a0e1
	bl       PartySwap                ; 020C3940 a2aaffeb
	add      r0, sp, #0               ; 020C3944 00008de2
	bl       UiGetParty               ; 020C3948 861200eb
	mov      r2, #0                   ; 020C394C 0020a0e3
	mvn      r3, #0                   ; 020C3950 0030e0e3
.loc_020C3954:
	ldr      r1, [r5, #0x8c]          ; 020C3954 8c1095e5
	add      r0, r2, #1               ; 020C3958 010082e2
	add      r2, r1, r2, lsl #1       ; 020C395C 822081e0
	lsl      r1, r0, #0x10            ; 020C3960 0018a0e1
	add      r0, r2, #0x100           ; 020C3964 010c82e2
	asr      r2, r1, #0x10            ; 020C3968 4128a0e1
	strh     r3, [r0, #0xf0]          ; 020C396C b03fc0e1
	cmp      r2, #8                   ; 020C3970 080052e3
	blt      .loc_020C3954            ; 020C3974 f6ffffba
	mov      r6, #0                   ; 020C3978 0060a0e3
	add      r4, sp, #0               ; 020C397C 00408de2
.loc_020C3980:
	ldr      r1, [r4, r6, lsl #2]     ; 020C3980 061194e7
	cmp      r1, #0                   ; 020C3984 000051e3
	beq      .loc_020C39A4            ; 020C3988 0500000a
	ldm      r1, {r0, r1}             ; 020C398C 030091e8
	bl       PartyFind                ; 020C3990 85aaffeb
	ldr      r1, [r5, #0x8c]          ; 020C3994 8c1095e5
	add      r0, r1, r0, lsl #1       ; 020C3998 800081e0
	add      r0, r0, #0x100           ; 020C399C 010c80e2
	strh     r6, [r0, #0xf0]          ; 020C39A0 b06fc0e1
.loc_020C39A4:
	add      r0, r6, #1               ; 020C39A4 010086e2
	lsl      r0, r0, #0x10            ; 020C39A8 0008a0e1
	asr      r6, r0, #0x10            ; 020C39AC 4068a0e1
	cmp      r6, #6                   ; 020C39B0 060056e3
	blt      .loc_020C3980            ; 020C39B4 f1ffffba
	add      sp, sp, #0x18            ; 020C39B8 18d08de2
	pop      {r4, r5, r6, pc}         ; 020C39BC 7080bde8


MenuSub_020C39C0::
; General logic (not yet identified)
; arm at 0x020C39C0, 0xFC bytes
; calls: MenuSub_020C3ABC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C39C0 f8402de9
	mov      r7, r0                   ; 020C39C4 0070a0e1
	ldr      r1, [r7, #0x8c]          ; 020C39C8 8c1097e5
	mov      r5, #0                   ; 020C39CC 0050a0e3
	ldr      r0, [r1, #0x1d4]         ; 020C39D0 d40191e5
	bic      r0, r0, #8               ; 020C39D4 0800c0e3
	str      r0, [r1, #0x1d4]         ; 020C39D8 d40181e5
	ldr      r2, [r7, #0x8c]          ; 020C39DC 8c2097e5
	add      r1, r2, #0x100           ; 020C39E0 011c82e2
	ldrsh    r0, [r1, #0xea]          ; 020C39E4 fa0ed1e1
	ldrsh    r1, [r1, #0xe8]          ; 020C39E8 f81ed1e1
	ldr      r4, [r2, #0x1d4]         ; 020C39EC d44192e5
	add      r3, r0, r0, lsl #2       ; 020C39F0 003180e0
	add      r3, r1, r3               ; 020C39F4 033081e0
	lsl      r3, r3, #0x10            ; 020C39F8 0338a0e1
	tst      r4, #4                   ; 020C39FC 040014e3
	subeq    r5, r5, #1               ; 020C3A00 01504502
	asr      r6, r3, #0x10            ; 020C3A04 4368a0e1
	cmp      r0, #1                   ; 020C3A08 010050e3
	addeq    r3, r2, #0x100           ; 020C3A0C 013c8202
	ldrsheq  r3, [r3, #0xee]          ; 020C3A10 fe3ed301
	cmpeq    r3, #1                   ; 020C3A14 01005303
	add      r3, r2, #0x100           ; 020C3A18 013c82e2
	ldrsh    r4, [r3, #0xec]          ; 020C3A1C fc4ed3e1
	mvneq    r5, #0                   ; 020C3A20 0050e003
	cmp      r1, r4                   ; 020C3A24 040051e1
	ldrsheq  r1, [r3, #0xee]          ; 020C3A28 fe1ed301
	cmpeq    r0, r1                   ; 020C3A2C 01005001
	add      r0, r2, #0x100           ; 020C3A30 010c82e2
	ldrsh    r0, [r0, #0xee]          ; 020C3A34 fe0ed0e1
	mvneq    r5, #0                   ; 020C3A38 0050e003
	cmp      r0, #1                   ; 020C3A3C 010050e3
	bne      .loc_020C3A78            ; 020C3A40 0c00001a
	mov      r4, #0                   ; 020C3A44 0040a0e3
	mov      r0, r7                   ; 020C3A48 0700a0e1
	mov      r1, r4                   ; 020C3A4C 0410a0e1
	bl       MenuSub_020C3ABC         ; 020C3A50 190000eb
	cmp      r0, #3                   ; 020C3A54 030050e3
	blt      .loc_020C3A78            ; 020C3A58 060000ba
	ldr      r0, [r7, #0x8c]          ; 020C3A5C 8c0097e5
	sub      r1, r4, #1               ; 020C3A60 011044e2
	add      r0, r0, r6, lsl #1       ; 020C3A64 860080e0
	add      r0, r0, #0x100           ; 020C3A68 010c80e2
	ldrsh    r0, [r0, #0xf0]          ; 020C3A6C f00fd0e1
	cmp      r0, r1                   ; 020C3A70 010050e1
	moveq    r5, r1                   ; 020C3A74 0150a001
.loc_020C3A78:
	ldr      r2, [r7, #0x8c]          ; 020C3A78 8c2097e5
	add      r0, r2, #0x100           ; 020C3A7C 010c82e2
	ldrsh    r1, [r0, #0xee]          ; 020C3A80 fe1ed0e1
	cmp      r1, #0                   ; 020C3A84 000051e3
	ldrsheq  r0, [r0, #0xea]          ; 020C3A88 fa0ed001
	cmpeq    r0, #1                   ; 020C3A8C 01005003
	addeq    r0, r2, r6, lsl #1       ; 020C3A90 86008200
	addeq    r0, r0, #0x100           ; 020C3A94 010c8002
	ldrsheq  r1, [r0, #0xf0]          ; 020C3A98 f01fd001
	mvneq    r0, #0                   ; 020C3A9C 0000e003
	cmpeq    r1, r0                   ; 020C3AA0 00005101
	moveq    r5, r0                   ; 020C3AA4 0050a001
	cmp      r5, #0                   ; 020C3AA8 000055e3
	ldreq    r0, [r2, #0x1d4]         ; 020C3AAC d4019205
	orreq    r0, r0, #8               ; 020C3AB0 08008003
	streq    r0, [r2, #0x1d4]         ; 020C3AB4 d4018205
	pop      {r3, r4, r5, r6, r7, pc} ; 020C3AB8 f880bde8


MenuSub_020C3ABC::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020C3ABC, 0x90 bytes, class: strlen
; called from 2 known site(s)
	.arm
	cmp      r1, #0                   ; 020C3ABC 000051e3
	mov      r1, #0                   ; 020C3AC0 0010a0e3
	bne      .loc_020C3B08            ; 020C3AC4 0f00001a
	ldr      ip, [r0, #0x8c]          ; 020C3AC8 8cc090e5
	mov      r3, r1                   ; 020C3ACC 0130a0e1
	mvn      r2, #0                   ; 020C3AD0 0020e0e3
.loc_020C3AD4:
	add      r0, ip, r3, lsl #1       ; 020C3AD4 83008ce0
	add      r0, r0, #0x100           ; 020C3AD8 010c80e2
	ldrsh    r0, [r0, #0xf0]          ; 020C3ADC f00fd0e1
	cmp      r0, r2                   ; 020C3AE0 020050e1
	addne    r0, r1, #1               ; 020C3AE4 01008112
	lslne    r0, r0, #0x10            ; 020C3AE8 0008a011
	asrne    r1, r0, #0x10            ; 020C3AEC 4018a011
	add      r0, r3, #1               ; 020C3AF0 010083e2
	lsl      r0, r0, #0x10            ; 020C3AF4 0008a0e1
	asr      r3, r0, #0x10            ; 020C3AF8 4038a0e1
	cmp      r3, #5                   ; 020C3AFC 050053e3
	blt      .loc_020C3AD4            ; 020C3B00 f3ffffba
	b        .loc_020C3B44            ; 020C3B04 0e0000ea
.loc_020C3B08:
	ldr      r3, [r0, #0x8c]          ; 020C3B08 8c3090e5
	mov      ip, r1                   ; 020C3B0C 01c0a0e1
	mvn      r2, #0                   ; 020C3B10 0020e0e3
.loc_020C3B14:
	add      r0, r3, ip, lsl #1       ; 020C3B14 8c0083e0
	add      r0, r0, #0x100           ; 020C3B18 010c80e2
	ldrsh    r0, [r0, #0xfa]          ; 020C3B1C fa0fd0e1
	cmp      r0, r2                   ; 020C3B20 020050e1
	addne    r0, r1, #1               ; 020C3B24 01008112
	lslne    r0, r0, #0x10            ; 020C3B28 0008a011
	asrne    r1, r0, #0x10            ; 020C3B2C 4018a011
	add      r0, ip, #1               ; 020C3B30 01008ce2
	lsl      r0, r0, #0x10            ; 020C3B34 0008a0e1
	asr      ip, r0, #0x10            ; 020C3B38 40c8a0e1
	cmp      ip, #3                   ; 020C3B3C 03005ce3
	blt      .loc_020C3B14            ; 020C3B40 f3ffffba
.loc_020C3B44:
	mov      r0, r1                   ; 020C3B44 0100a0e1
	bx       lr                       ; 020C3B48 1eff2fe1


MenuSub_020C3B4C::
; Contains a loop
; arm at 0x020C3B4C, 0x2F4 bytes
; calls: ObjFlagsSet, UiGetParty, SpeciesGetInfo, MenuSub_020C8B64, Sub_020CA428, ObjDestroy, Thunk_020CA418, ObjCreateFromTemplate ...
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C3B4C f04f2de9
	sub      sp, sp, #0x24            ; 020C3B50 24d04de2
	mvn      r4, #0                   ; 020C3B54 0040e0e3
	mov      sl, r0                   ; 020C3B58 00a0a0e1
	cmp      r1, r4                   ; 020C3B5C 040051e1
	bne      .loc_020C3B9C            ; 020C3B60 0d00001a
	mov      r5, #0                   ; 020C3B64 0050a0e3
	mov      r4, #2                   ; 020C3B68 0240a0e3
.loc_020C3B6C:
	ldr      r0, [sl, #0x8c]          ; 020C3B6C 8c009ae5
	mov      r1, r4                   ; 020C3B70 0410a0e1
	add      r0, r0, r5, lsl #2       ; 020C3B74 050180e0
	ldr      r0, [r0, #0x98]          ; 020C3B78 980090e5
	bl       ObjFlagsSet              ; 020C3B7C 4005ffeb
	add      r0, r5, #1               ; 020C3B80 010085e2
	lsl      r0, r0, #0x10            ; 020C3B84 0008a0e1
	asr      r5, r0, #0x10            ; 020C3B88 4058a0e1
	cmp      r5, #4                   ; 020C3B8C 040055e3
	blt      .loc_020C3B6C            ; 020C3B90 f5ffffba
	add      sp, sp, #0x24            ; 020C3B94 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C3B98 f08fbde8
.loc_020C3B9C:
	ldr      r0, [sl, #0x8c]          ; 020C3B9C 8c009ae5
	add      r0, r0, #0x100           ; 020C3BA0 010c80e2
	ldrsh    r0, [r0, #0xee]          ; 020C3BA4 fe0ed0e1
	cmp      r0, #1                   ; 020C3BA8 010050e3
	bne      .loc_020C3BE8            ; 020C3BAC 0d00001a
	mov      r5, #0                   ; 020C3BB0 0050a0e3
	mov      r4, #2                   ; 020C3BB4 0240a0e3
.loc_020C3BB8:
	ldr      r0, [sl, #0x8c]          ; 020C3BB8 8c009ae5
	mov      r1, r4                   ; 020C3BBC 0410a0e1
	add      r0, r0, r5, lsl #2       ; 020C3BC0 050180e0
	ldr      r0, [r0, #0x98]          ; 020C3BC4 980090e5
	bl       ObjFlagsSet              ; 020C3BC8 2d05ffeb
	add      r0, r5, #1               ; 020C3BCC 010085e2
	lsl      r0, r0, #0x10            ; 020C3BD0 0008a0e1
	asr      r5, r0, #0x10            ; 020C3BD4 4058a0e1
	cmp      r5, #4                   ; 020C3BD8 040055e3
	blt      .loc_020C3BB8            ; 020C3BDC f5ffffba
	add      sp, sp, #0x24            ; 020C3BE0 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C3BE4 f08fbde8
.loc_020C3BE8:
	add      r0, sp, #0xc             ; 020C3BE8 0c008de2
	bl       UiGetParty               ; 020C3BEC dd1100eb
	ldr      r3, [sl, #0x8c]          ; 020C3BF0 8c309ae5
	add      r0, r3, #0x100           ; 020C3BF4 010c83e2
	ldrsh    r1, [r0, #0xee]          ; 020C3BF8 fe1ed0e1
	ldrsh    r2, [r0, #0xec]          ; 020C3BFC fc2ed0e1
	add      r0, r1, r1, lsl #2       ; 020C3C00 010181e0
	add      r0, r2, r0               ; 020C3C04 000082e0
	lsl      r0, r0, #0x10            ; 020C3C08 0008a0e1
	asr      r5, r0, #0x10            ; 020C3C0C 4058a0e1
	add      r0, r3, r5, lsl #1       ; 020C3C10 850083e0
	add      r0, r0, #0x100           ; 020C3C14 010c80e2
	ldrsh    r3, [r0, #0xf0]          ; 020C3C18 f03fd0e1
	cmp      r3, r4                   ; 020C3C1C 040053e1
	addeq    sp, sp, #0x24            ; 020C3C20 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C3C24 f08fbd08
	mov      r6, #0                   ; 020C3C28 0060a0e3
	add      r1, sp, #4               ; 020C3C2C 04108de2
.loc_020C3C30:
	add      r0, r6, #1               ; 020C3C30 010086e2
	lsl      r0, r0, #0x10            ; 020C3C34 0008a0e1
	lsl      r2, r6, #1               ; 020C3C38 8620a0e1
	asr      r6, r0, #0x10            ; 020C3C3C 4068a0e1
	strh     r4, [r1, r2]             ; 020C3C40 b24081e1
	cmp      r6, #4                   ; 020C3C44 040056e3
	blt      .loc_020C3C30            ; 020C3C48 f8ffffba
	add      r0, sp, #0xc             ; 020C3C4C 0c008de2
	ldr      r0, [r0, r3, lsl #2]     ; 020C3C50 030190e7
	ldrsh    r0, [r0, #0xc]           ; 020C3C54 fc00d0e1
	bl       SpeciesGetInfo           ; 020C3C58 dea2ffeb
	ldr      r0, [r0]                 ; 020C3C5C 000090e5
	ldrsh    r0, [r0, #0x14]          ; 020C3C60 f401d0e1
	bl       MenuSub_020C8B64         ; 020C3C64 be1300eb
	cmp      r5, #0                   ; 020C3C68 000055e3
	mov      r6, #0                   ; 020C3C6C 0060a0e3
	cmpne    r5, #5                   ; 020C3C70 05005513
	moveq    r6, #1                   ; 020C3C74 0160a003
	strh     r0, [sp, #4]             ; 020C3C78 b400cde1
	strh     r0, [sp, #6]             ; 020C3C7C b600cde1
	cmp      r6, #0                   ; 020C3C80 000056e3
	bne      .loc_020C3CCC            ; 020C3C84 1000001a
	sub      r0, r5, #1               ; 020C3C88 010045e2
	ldr      r1, [sl, #0x8c]          ; 020C3C8C 8c109ae5
	lsl      r0, r0, #0x10            ; 020C3C90 0008a0e1
	add      r0, r1, r0, asr #15      ; 020C3C94 c00781e0
	add      r0, r0, #0x100           ; 020C3C98 010c80e2
	ldrsh    r1, [r0, #0xf0]          ; 020C3C9C f01fd0e1
	cmp      r1, r4                   ; 020C3CA0 040051e1
	moveq    r6, #1                   ; 020C3CA4 0160a003
	beq      .loc_020C3CCC            ; 020C3CA8 0700000a
	add      r0, sp, #0xc             ; 020C3CAC 0c008de2
	ldr      r0, [r0, r1, lsl #2]     ; 020C3CB0 010190e7
	ldrsh    r0, [r0, #0xc]           ; 020C3CB4 fc00d0e1
	bl       SpeciesGetInfo           ; 020C3CB8 c6a2ffeb
	ldr      r0, [r0]                 ; 020C3CBC 000090e5
	ldrsh    r0, [r0, #0x14]          ; 020C3CC0 f401d0e1
	bl       MenuSub_020C8B64         ; 020C3CC4 a61300eb
	strh     r0, [sp, #8]             ; 020C3CC8 b800cde1
.loc_020C3CCC:
	cmp      r6, #1                   ; 020C3CCC 010056e3
	strheq   r4, [sp, #4]             ; 020C3CD0 b440cd01
	cmp      r5, #4                   ; 020C3CD4 040055e3
	mov      r6, #0                   ; 020C3CD8 0060a0e3
	cmpne    r5, #7                   ; 020C3CDC 07005513
	moveq    r6, #1                   ; 020C3CE0 0160a003
	cmp      r6, #0                   ; 020C3CE4 000056e3
	bne      .loc_020C3D30            ; 020C3CE8 1000001a
	add      r0, r5, #1               ; 020C3CEC 010085e2
	ldr      r1, [sl, #0x8c]          ; 020C3CF0 8c109ae5
	lsl      r0, r0, #0x10            ; 020C3CF4 0008a0e1
	add      r0, r1, r0, asr #15      ; 020C3CF8 c00781e0
	add      r0, r0, #0x100           ; 020C3CFC 010c80e2
	ldrsh    r1, [r0, #0xf0]          ; 020C3D00 f01fd0e1
	cmp      r1, r4                   ; 020C3D04 040051e1
	moveq    r6, #1                   ; 020C3D08 0160a003
	beq      .loc_020C3D30            ; 020C3D0C 0700000a
	add      r0, sp, #0xc             ; 020C3D10 0c008de2
	ldr      r0, [r0, r1, lsl #2]     ; 020C3D14 010190e7
	ldrsh    r0, [r0, #0xc]           ; 020C3D18 fc00d0e1
	bl       SpeciesGetInfo           ; 020C3D1C ada2ffeb
	ldr      r0, [r0]                 ; 020C3D20 000090e5
	ldrsh    r0, [r0, #0x14]          ; 020C3D24 f401d0e1
	bl       MenuSub_020C8B64         ; 020C3D28 8d1300eb
	strh     r0, [sp, #0xa]           ; 020C3D2C ba00cde1
.loc_020C3D30:
	lsl      r5, r5, #1               ; 020C3D30 8550a0e1
	mov      r0, r5                   ; 020C3D34 0500a0e1
	cmp      r6, #1                   ; 020C3D38 010056e3
	strheq   r4, [sp, #6]             ; 020C3D3C b640cd01
	bl       Sub_020CA428             ; 020C3D40 b81900eb
	mov      fp, r0                   ; 020C3D44 00b0a0e1
	add      r0, r5, #1               ; 020C3D48 010085e2
	bl       Sub_020CA428             ; 020C3D4C b51900eb
	str      r0, [sp]                 ; 020C3D50 00008de5
	mov      r7, #0                   ; 020C3D54 0070a0e3
.loc_020C3D58:
	lsl      r1, r7, #1               ; 020C3D58 8710a0e1
	add      r0, sp, #4               ; 020C3D5C 04008de2
	ldrsh    r6, [r0, r1]             ; 020C3D60 f16090e1
	cmp      r6, r4                   ; 020C3D64 040056e1
	beq      .loc_020C3E24            ; 020C3D68 2d00000a
	add      r0, r7, #0x1b            ; 020C3D6C 1b0087e2
	lsl      r5, r0, #1               ; 020C3D70 8050a0e1
	mov      r0, r5                   ; 020C3D74 0500a0e1
	bl       Sub_020CA428             ; 020C3D78 aa1900eb
	mov      sb, r0                   ; 020C3D7C 0090a0e1
	add      r0, r5, #1               ; 020C3D80 010085e2
	bl       Sub_020CA428             ; 020C3D84 a71900eb
	mov      r5, r0                   ; 020C3D88 0050a0e1
	ldr      r0, [sl, #0x8c]          ; 020C3D8C 8c009ae5
	cmp      r7, #0                   ; 020C3D90 000057e3
	add      r0, r0, r7, lsl #2       ; 020C3D94 070180e0
	ldr      r0, [r0, #0x98]          ; 020C3D98 980090e5
	mov      r8, #0                   ; 020C3D9C 0080a0e3
	cmpne    r7, #3                   ; 020C3DA0 03005713
	moveq    r8, #1                   ; 020C3DA4 0180a003
	bl       ObjDestroy               ; 020C3DA8 fd03ffeb
	add      r0, r7, #0x25            ; 020C3DAC 250087e2
	bl       Thunk_020CA418           ; 020C3DB0 981900eb
	ldr      r1, [sl, #0x20]          ; 020C3DB4 20109ae5
	ldr      r2, [sl, #0x2c]          ; 020C3DB8 2c209ae5
	lsl      r1, r1, #0x10            ; 020C3DBC 0118a0e1
	lsl      r2, r2, #0x10            ; 020C3DC0 0228a0e1
	mov      r3, r6                   ; 020C3DC4 0630a0e1
	asr      r1, r1, #0x10            ; 020C3DC8 4118a0e1
	asr      r2, r2, #0x10            ; 020C3DCC 4228a0e1
	bl       ObjCreateFromTemplate    ; 020C3DD0 a5d0ffeb
	ldr      r2, [sl, #0x8c]          ; 020C3DD4 8c209ae5
	mov      r1, r8                   ; 020C3DD8 0810a0e1
	add      r2, r2, r7, lsl #2       ; 020C3DDC 072182e0
	str      r0, [r2, #0x98]          ; 020C3DE0 980082e5
	ldr      r0, [sl, #0x8c]          ; 020C3DE4 8c009ae5
	add      r0, r0, r7, lsl #2       ; 020C3DE8 070180e0
	ldr      r0, [r0, #0x98]          ; 020C3DEC 980090e5
	bl       ObjSetAnim               ; 020C3DF0 4204ffeb
	ldr      r0, [sl, #0x8c]          ; 020C3DF4 8c009ae5
	mov      r1, #2                   ; 020C3DF8 0210a0e3
	add      r0, r0, r7, lsl #2       ; 020C3DFC 070180e0
	ldr      r0, [r0, #0x98]          ; 020C3E00 980090e5
	bl       ObjFlagsClear            ; 020C3E04 a804ffeb
	ldr      r0, [sp]                 ; 020C3E08 00009de5
	add      r1, fp, sb               ; 020C3E0C 09108be0
	add      r2, r0, r5               ; 020C3E10 052080e0
	ldr      r0, [sl, #0x8c]          ; 020C3E14 8c009ae5
	add      r0, r0, r7, lsl #2       ; 020C3E18 070180e0
	ldr      r0, [r0, #0x98]          ; 020C3E1C 980090e5
	bl       ObjSetPosition           ; 020C3E20 0f04ffeb
.loc_020C3E24:
	add      r0, r7, #1               ; 020C3E24 010087e2
	lsl      r0, r0, #0x10            ; 020C3E28 0008a0e1
	asr      r7, r0, #0x10            ; 020C3E2C 4078a0e1
	cmp      r7, #4                   ; 020C3E30 040057e3
	blt      .loc_020C3D58            ; 020C3E34 c7ffffba
	add      sp, sp, #0x24            ; 020C3E38 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C3E3C f08fbde8


MenuSub_020C3E40::
; Contains a loop
; arm at 0x020C3E40, 0x3B4 bytes
; calls: PadGetPressed, PadGetRepeat, MenuSub_020CA4AC, TouchFindRectSmall, UiFadeOut, SoundEffectPlay, MenuSub_020C446C, InventoryAddItem ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020C3E40 f8472de9
	sub      sp, sp, #0x14            ; 020C3E44 14d04de2
	mov      r8, r0                   ; 020C3E48 0080a0e1
	bl       PadGetPressed            ; 020C3E4C 5bd9feeb
	mov      r4, r0                   ; 020C3E50 0040a0e1
	bl       PadGetRepeat             ; 020C3E54 65d9feeb
	ldr      r1, [r8, #0x8c]          ; 020C3E58 8c1098e5
	mov      sb, #0                   ; 020C3E5C 0090a0e3
	add      r1, r1, #0x100           ; 020C3E60 011c81e2
	mov      r7, r0                   ; 020C3E64 0070a0e1
	mov      r0, sb                   ; 020C3E68 0900a0e1
	ldrsh    r5, [r1, #0xe8]          ; 020C3E6C f85ed1e1
	ldrsh    r6, [r1, #0xea]          ; 020C3E70 fa6ed1e1
	bl       MenuSub_020CA4AC         ; 020C3E74 8c1900eb
	mov      r1, r0                   ; 020C3E78 0010a0e1
	mov      r0, sb                   ; 020C3E7C 0900a0e1
	mov      sl, #0xa                 ; 020C3E80 0aa0a0e3
	mov      r2, sl                   ; 020C3E84 0a20a0e1
	bl       TouchFindRectSmall       ; 020C3E88 64d3ffeb
	mov      r0, sb                   ; 020C3E8C 0900a0e1
	bl       MenuSub_020CA4AC         ; 020C3E90 851900eb
	mov      r2, sl                   ; 020C3E94 0a20a0e1
	mov      r1, r0                   ; 020C3E98 0010a0e1
	mov      r0, #1                   ; 020C3E9C 0100a0e3
	bl       TouchFindRectSmall       ; 020C3EA0 5ed3ffeb
	ldr      r3, [r8, #0x8c]          ; 020C3EA4 8c3098e5
	ldr      r1, [r3, #0x1d4]         ; 020C3EA8 d41193e5
	tst      r1, #0x400               ; 020C3EAC 010b11e3
	bne      .loc_020C4138            ; 020C3EB0 a000001a
	add      r1, r3, #0x100           ; 020C3EB4 011c83e2
	ldrsh    r2, [r1, #0xea]          ; 020C3EB8 fa2ed1e1
	mov      r1, #4                   ; 020C3EBC 0410a0e3
	cmp      r2, #1                   ; 020C3EC0 010052e3
	moveq    r1, #2                   ; 020C3EC4 0210a003
	tst      r7, #0x10                ; 020C3EC8 100017e3
	beq      .loc_020C3EF8            ; 020C3ECC 0900000a
	add      r2, r3, #0x100           ; 020C3ED0 012c83e2
	ldrsh    r3, [r2, #0xe8]          ; 020C3ED4 f83ed2e1
	add      r3, r3, #1               ; 020C3ED8 013083e2
	strh     r3, [r2, #0xe8]          ; 020C3EDC b83ec2e1
	ldr      r2, [r8, #0x8c]          ; 020C3EE0 8c2098e5
	add      r2, r2, #0x100           ; 020C3EE4 012c82e2
	ldrsh    r3, [r2, #0xe8]          ; 020C3EE8 f83ed2e1
	cmp      r3, r1                   ; 020C3EEC 010053e1
	strhge   r1, [r2, #0xe8]          ; 020C3EF0 b81ec2a1
	b        .loc_020C3F28            ; 020C3EF4 0b0000ea
.loc_020C3EF8:
	tst      r7, #0x20                ; 020C3EF8 200017e3
	mov      r2, #0                   ; 020C3EFC 0020a0e3
	beq      .loc_020C3F28            ; 020C3F00 0800000a
	add      r1, r3, #0x100           ; 020C3F04 011c83e2
	ldrsh    r3, [r1, #0xe8]          ; 020C3F08 f83ed1e1
	sub      r3, r3, #1               ; 020C3F0C 013043e2
	strh     r3, [r1, #0xe8]          ; 020C3F10 b83ec1e1
	ldr      r1, [r8, #0x8c]          ; 020C3F14 8c1098e5
	add      r1, r1, #0x100           ; 020C3F18 011c81e2
	ldrsh    r3, [r1, #0xe8]          ; 020C3F1C f83ed1e1
	cmp      r3, #0                   ; 020C3F20 000053e3
	strhle   r2, [r1, #0xe8]          ; 020C3F24 b82ec1d1
.loc_020C3F28:
	tst      r7, #0x40                ; 020C3F28 400017e3
	mov      r1, #1                   ; 020C3F2C 0110a0e3
	beq      .loc_020C3F98            ; 020C3F30 1800000a
	ldr      r2, [r8, #0x8c]          ; 020C3F34 8c2098e5
	add      r2, r2, #0x100           ; 020C3F38 012c82e2
	ldrsh    r3, [r2, #0xea]          ; 020C3F3C fa3ed2e1
	cmp      r3, #1                   ; 020C3F40 010053e3
	bne      .loc_020C3F6C            ; 020C3F44 0800001a
	ldrsh    r3, [r2, #0xe8]          ; 020C3F48 f83ed2e1
	cmp      r3, #0                   ; 020C3F4C 000053e3
	strhle   r1, [r2, #0xe8]          ; 020C3F50 b81ec2d1
	ble      .loc_020C3F6C            ; 020C3F54 040000da
	cmp      r3, #2                   ; 020C3F58 020053e3
	movge    r3, #3                   ; 020C3F5C 0330a0a3
	strhge   r3, [r2, #0xe8]          ; 020C3F60 b83ec2a1
	movlt    r3, #2                   ; 020C3F64 0230a0b3
	strhlt   r3, [r2, #0xe8]          ; 020C3F68 b83ec2b1
.loc_020C3F6C:
	ldr      r2, [r8, #0x8c]          ; 020C3F6C 8c2098e5
	add      r2, r2, #0x100           ; 020C3F70 012c82e2
	ldrsh    r3, [r2, #0xea]          ; 020C3F74 fa3ed2e1
	sub      r3, r3, #1               ; 020C3F78 013043e2
	strh     r3, [r2, #0xea]          ; 020C3F7C ba3ec2e1
	ldr      r2, [r8, #0x8c]          ; 020C3F80 8c2098e5
	add      r2, r2, #0x100           ; 020C3F84 012c82e2
	ldrsh    r3, [r2, #0xea]          ; 020C3F88 fa3ed2e1
	cmp      r3, #0                   ; 020C3F8C 000053e3
	strhle   sb, [r2, #0xea]          ; 020C3F90 ba9ec2d1
	b        .loc_020C3FFC            ; 020C3F94 180000ea
.loc_020C3F98:
	tst      r7, #0x80                ; 020C3F98 800017e3
	beq      .loc_020C3FFC            ; 020C3F9C 1600000a
	ldr      r2, [r8, #0x8c]          ; 020C3FA0 8c2098e5
	add      r2, r2, #0x100           ; 020C3FA4 012c82e2
	ldrsh    r3, [r2, #0xea]          ; 020C3FA8 fa3ed2e1
	cmp      r3, #0                   ; 020C3FAC 000053e3
	bne      .loc_020C3FD4            ; 020C3FB0 0700001a
	ldrsh    r3, [r2, #0xe8]          ; 020C3FB4 f83ed2e1
	cmp      r3, #1                   ; 020C3FB8 010053e3
	strhle   sb, [r2, #0xe8]          ; 020C3FBC b89ec2d1
	ble      .loc_020C3FD4            ; 020C3FC0 030000da
	cmp      r3, #3                   ; 020C3FC4 030053e3
	movge    r3, #2                   ; 020C3FC8 0230a0a3
	strhge   r3, [r2, #0xe8]          ; 020C3FCC b83ec2a1
	strhlt   r1, [r2, #0xe8]          ; 020C3FD0 b81ec2b1
.loc_020C3FD4:
	ldr      r2, [r8, #0x8c]          ; 020C3FD4 8c2098e5
	add      r2, r2, #0x100           ; 020C3FD8 012c82e2
	ldrsh    r3, [r2, #0xea]          ; 020C3FDC fa3ed2e1
	add      r3, r3, #1               ; 020C3FE0 013083e2
	strh     r3, [r2, #0xea]          ; 020C3FE4 ba3ec2e1
	ldr      r2, [r8, #0x8c]          ; 020C3FE8 8c2098e5
	add      r2, r2, #0x100           ; 020C3FEC 012c82e2
	ldrsh    r3, [r2, #0xea]          ; 020C3FF0 fa3ed2e1
	cmp      r3, #1                   ; 020C3FF4 010053e3
	strhge   r1, [r2, #0xea]          ; 020C3FF8 ba1ec2a1
.loc_020C3FFC:
	cmp      r0, #0                   ; 020C3FFC 000050e3
	mov      r2, #0                   ; 020C4000 0020a0e3
	blt      .loc_020C4044            ; 020C4004 0e0000ba
	cmp      r0, #4                   ; 020C4008 040050e3
	bgt      .loc_020C4044            ; 020C400C 0c0000ca
	ldr      r3, [r8, #0x8c]          ; 020C4010 8c3098e5
	add      r3, r3, #0x100           ; 020C4014 013c83e2
	strh     r0, [r3, #0xe8]          ; 020C4018 b80ec3e1
	ldr      r3, [r8, #0x8c]          ; 020C401C 8c3098e5
	add      r3, r3, #0x100           ; 020C4020 013c83e2
	strh     r2, [r3, #0xea]          ; 020C4024 ba2ec3e1
	ldr      r3, [r8, #0x8c]          ; 020C4028 8c3098e5
	add      r3, r3, #0x100           ; 020C402C 013c83e2
	ldrsh    r7, [r3, #0xe8]          ; 020C4030 f87ed3e1
	cmp      r5, r7                   ; 020C4034 070055e1
	ldrsheq  r3, [r3, #0xea]          ; 020C4038 fa3ed301
	cmpeq    r6, r3                   ; 020C403C 03005601
	moveq    r2, #1                   ; 020C4040 0120a003
.loc_020C4044:
	cmp      r0, #5                   ; 020C4044 050050e3
	blt      .loc_020C408C            ; 020C4048 0f0000ba
	cmp      r0, #7                   ; 020C404C 070050e3
	bgt      .loc_020C408C            ; 020C4050 0d0000ca
	ldr      r3, [r8, #0x8c]          ; 020C4054 8c3098e5
	sub      r7, r0, #5               ; 020C4058 057040e2
	add      r3, r3, #0x100           ; 020C405C 013c83e2
	strh     r7, [r3, #0xe8]          ; 020C4060 b87ec3e1
	ldr      r3, [r8, #0x8c]          ; 020C4064 8c3098e5
	add      r3, r3, #0x100           ; 020C4068 013c83e2
	strh     r1, [r3, #0xea]          ; 020C406C ba1ec3e1
	ldr      r3, [r8, #0x8c]          ; 020C4070 8c3098e5
	add      r3, r3, #0x100           ; 020C4074 013c83e2
	ldrsh    r7, [r3, #0xe8]          ; 020C4078 f87ed3e1
	cmp      r5, r7                   ; 020C407C 070055e1
	ldrsheq  r3, [r3, #0xea]          ; 020C4080 fa3ed301
	cmpeq    r6, r3                   ; 020C4084 03005601
	moveq    r2, r1                   ; 020C4088 0120a001
.loc_020C408C:
	tst      r4, #2                   ; 020C408C 020014e3
	bne      .loc_020C409C            ; 020C4090 0100001a
	cmp      r0, #8                   ; 020C4094 080050e3
	bne      .loc_020C40B8            ; 020C4098 0600001a
.loc_020C409C:
	bl       UiFadeOut                ; 020C409C 9c1000eb
	ldr      r1, [r8, #0x8c]          ; 020C40A0 8c1098e5
	mov      r2, #0x19                ; 020C40A4 1920a0e3
	mov      r0, #2                   ; 020C40A8 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020C40AC d82181e5
.loc_020C40B0:
	bl       SoundEffectPlay          ; 020C40B0 4720ffeb
	b        .loc_020C4138            ; 020C40B4 1f0000ea
.loc_020C40B8:
	tst      r4, #1                   ; 020C40B8 010014e3
	bne      .loc_020C40C8            ; 020C40BC 0100001a
	cmp      r2, #1                   ; 020C40C0 010052e3
	bne      .loc_020C4138            ; 020C40C4 1b00001a
.loc_020C40C8:
	ldr      r3, [r8, #0x8c]          ; 020C40C8 8c3098e5
	add      r0, r3, #0x100           ; 020C40CC 010c83e2
	ldrsh    r1, [r0, #0xea]          ; 020C40D0 fa1ed0e1
	ldrsh    r2, [r0, #0xe8]          ; 020C40D4 f82ed0e1
	add      r0, r3, #0x200           ; 020C40D8 020c83e2
	add      r1, r1, r1, lsl #2       ; 020C40DC 011181e0
	add      r1, r2, r1               ; 020C40E0 011082e0
	lsl      r2, r1, #0x10            ; 020C40E4 0128a0e1
	ldrsh    r1, [r0, #0x18]          ; 020C40E8 f811d0e1
	mov      r0, r8                   ; 020C40EC 0800a0e1
	mov      r3, sb                   ; 020C40F0 0930a0e1
	asr      r2, r2, #0x10            ; 020C40F4 4228a0e1
	bl       MenuSub_020C446C         ; 020C40F8 db0000eb
	cmp      r0, #0                   ; 020C40FC 000050e3
	bne      .loc_020C4130            ; 020C4100 0a00001a
	ldr      r0, [r8, #0x8c]          ; 020C4104 8c0098e5
	sub      r1, sb, #1               ; 020C4108 011049e2
	add      r0, r0, #0x200           ; 020C410C 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020C4110 f801d0e1
	bl       InventoryAddItem         ; 020C4114 c3a4ffeb
	ldr      r2, [r8, #0x8c]          ; 020C4118 8c2098e5
	mov      r0, #1                   ; 020C411C 0100a0e3
	ldr      r1, [r2, #0x1d4]         ; 020C4120 d41192e5
	orr      r1, r1, #0x200           ; 020C4124 021c81e3
	str      r1, [r2, #0x1d4]         ; 020C4128 d41182e5
	b        .loc_020C40B0            ; 020C412C dfffffea
.loc_020C4130:
	mov      r0, #3                   ; 020C4130 0300a0e3
	bl       MenuSub_020B8F60         ; 020C4134 89d3ffeb
.loc_020C4138:
	ldr      r1, [r8, #0x8c]          ; 020C4138 8c1098e5
	add      r0, r1, #0x100           ; 020C413C 010c81e2
	ldrsh    r2, [r0, #0xe8]          ; 020C4140 f82ed0e1
	cmp      r5, r2                   ; 020C4144 020055e1
	ldrsheq  r0, [r0, #0xea]          ; 020C4148 fa0ed001
	cmpeq    r6, r0                   ; 020C414C 00005601
	beq      .loc_020C418C            ; 020C4150 0d00000a
	add      r0, r1, #0x100           ; 020C4154 010c81e2
	ldrsh    r0, [r0, #0xea]          ; 020C4158 fa0ed0e1
	add      r1, r6, r6, lsl #2       ; 020C415C 061186e0
	add      r1, r5, r1               ; 020C4160 011085e0
	add      r0, r0, r0, lsl #2       ; 020C4164 000180e0
	add      r0, r2, r0               ; 020C4168 000082e0
	lsl      r1, r1, #0x10            ; 020C416C 0118a0e1
	lsl      r2, r0, #0x10            ; 020C4170 0028a0e1
	mov      r0, r8                   ; 020C4174 0800a0e1
	asr      r1, r1, #0x10            ; 020C4178 4118a0e1
	asr      r2, r2, #0x10            ; 020C417C 4228a0e1
	bl       MenuSub_020C3568         ; 020C4180 f8fcffeb
	mov      r0, #0                   ; 020C4184 0000a0e3
	bl       SoundEffectPlay          ; 020C4188 1120ffeb
.loc_020C418C:
	ldr      r1, [r8, #0x8c]          ; 020C418C 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020C4190 d40191e5
	tst      r0, #0x200               ; 020C4194 020c10e3
	addeq    sp, sp, #0x14            ; 020C4198 14d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020C419C f887bd08
	add      r0, r1, #0x200           ; 020C41A0 020c81e2
	ldrsh    r1, [r0, #0x18]          ; 020C41A4 f811d0e1
	mov      r2, #6                   ; 020C41A8 0620a0e3
	add      r0, sp, #4               ; 020C41AC 04008de2
	sub      r4, sp, #0xc             ; 020C41B0 0c404de2
	str      r2, [sp, #4]             ; 020C41B4 04208de5
	strh     r1, [sp, #0xc]           ; 020C41B8 bc10cde1
	ldm      r0, {r0, r1, r2, r3}     ; 020C41BC 0f0090e8
	stm      r4, {r0, r1, r2, r3}     ; 020C41C0 0f0084e8
	ldr      r0, [r8, #0x1c]          ; 020C41C4 1c0098e5
	ldm      r4, {r1, r2, r3}         ; 020C41C8 0e0094e8
	rsb      r0, r0, #1               ; 020C41CC 010060e2
	lsl      r0, r0, #0x10            ; 020C41D0 0008a0e1
	asr      r0, r0, #0x10            ; 020C41D4 4008a0e1
	bl       Sub_020BBA54             ; 020C41D8 1ddeffeb
	ldr      r1, [r8, #0x8c]          ; 020C41DC 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020C41E0 d40191e5
	bic      r0, r0, #0x200           ; 020C41E4 020cc0e3
	str      r0, [r1, #0x1d4]         ; 020C41E8 d40181e5
	add      sp, sp, #0x14            ; 020C41EC 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020C41F0 f887bde8


MenuSub_020C41F4::
; Contains a loop
; arm at 0x020C41F4, 0x278 bytes
; calls: PadGetPressed, PadGetRepeat, MenuSub_020CA4AC, TouchFindRectSmall, UiFadeOut, SoundEffectPlay, MenuSub_020C446C, InventoryAddItem ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020C41F4 f0432de9
	sub      sp, sp, #0x14            ; 020C41F8 14d04de2
	mov      r5, r0                   ; 020C41FC 0050a0e1
	bl       PadGetPressed            ; 020C4200 6ed8feeb
	mov      sb, r0                   ; 020C4204 0090a0e1
	bl       PadGetRepeat             ; 020C4208 78d8feeb
	ldr      r1, [r5, #0x8c]          ; 020C420C 8c1095e5
	mov      r7, #0                   ; 020C4210 0070a0e3
	mov      r8, r0                   ; 020C4214 0080a0e1
	add      r1, r1, #0x100           ; 020C4218 011c81e2
	mov      r0, r7                   ; 020C421C 0700a0e1
	ldrsh    r4, [r1, #0xea]          ; 020C4220 fa4ed1e1
	bl       MenuSub_020CA4AC         ; 020C4224 a01800eb
	mov      r1, r0                   ; 020C4228 0010a0e1
	mov      r0, r7                   ; 020C422C 0700a0e1
	mov      r6, #0xa                 ; 020C4230 0a60a0e3
	mov      r2, r6                   ; 020C4234 0620a0e1
	bl       TouchFindRectSmall       ; 020C4238 78d2ffeb
	mov      r0, r7                   ; 020C423C 0700a0e1
	bl       MenuSub_020CA4AC         ; 020C4240 991800eb
	mov      r2, r6                   ; 020C4244 0620a0e1
	mov      r1, r0                   ; 020C4248 0010a0e1
	mov      r6, #1                   ; 020C424C 0160a0e3
	mov      r0, r6                   ; 020C4250 0600a0e1
	bl       TouchFindRectSmall       ; 020C4254 71d2ffeb
	ldr      r2, [r5, #0x8c]          ; 020C4258 8c2095e5
	ldr      r1, [r2, #0x1d4]         ; 020C425C d41192e5
	tst      r1, #0x400               ; 020C4260 010b11e3
	bne      .loc_020C43DC            ; 020C4264 5c00001a
	tst      r8, #0x40                ; 020C4268 400018e3
	beq      .loc_020C4298            ; 020C426C 0900000a
	add      r1, r2, #0x100           ; 020C4270 011c82e2
	ldrsh    r2, [r1, #0xea]          ; 020C4274 fa2ed1e1
	sub      r2, r2, #1               ; 020C4278 012042e2
	strh     r2, [r1, #0xea]          ; 020C427C ba2ec1e1
	ldr      r1, [r5, #0x8c]          ; 020C4280 8c1095e5
	add      r1, r1, #0x100           ; 020C4284 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020C4288 fa2ed1e1
	cmp      r2, #0                   ; 020C428C 000052e3
	strhle   r7, [r1, #0xea]          ; 020C4290 ba7ec1d1
	b        .loc_020C42C4            ; 020C4294 0a0000ea
.loc_020C4298:
	tst      r8, #0x80                ; 020C4298 800018e3
	beq      .loc_020C42C4            ; 020C429C 0800000a
	add      r1, r2, #0x100           ; 020C42A0 011c82e2
	ldrsh    r2, [r1, #0xea]          ; 020C42A4 fa2ed1e1
	add      r2, r2, #1               ; 020C42A8 012082e2
	strh     r2, [r1, #0xea]          ; 020C42AC ba2ec1e1
	ldr      r1, [r5, #0x8c]          ; 020C42B0 8c1095e5
	add      r1, r1, #0x100           ; 020C42B4 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020C42B8 fa2ed1e1
	cmp      r2, #1                   ; 020C42BC 010052e3
	strhge   r6, [r1, #0xea]          ; 020C42C0 ba6ec1a1
.loc_020C42C4:
	cmp      r0, #0                   ; 020C42C4 000050e3
	mov      r1, #0                   ; 020C42C8 0010a0e3
	blt      .loc_020C42F8            ; 020C42CC 090000ba
	cmp      r0, #4                   ; 020C42D0 040050e3
	bgt      .loc_020C42F8            ; 020C42D4 070000ca
	ldr      r2, [r5, #0x8c]          ; 020C42D8 8c2095e5
	add      r2, r2, #0x100           ; 020C42DC 012c82e2
	strh     r1, [r2, #0xea]          ; 020C42E0 ba1ec2e1
	ldr      r2, [r5, #0x8c]          ; 020C42E4 8c2095e5
	add      r2, r2, #0x100           ; 020C42E8 012c82e2
	ldrsh    r2, [r2, #0xea]          ; 020C42EC fa2ed2e1
	cmp      r4, r2                   ; 020C42F0 020054e1
	moveq    r1, #1                   ; 020C42F4 0110a003
.loc_020C42F8:
	cmp      r0, #5                   ; 020C42F8 050050e3
	blt      .loc_020C432C            ; 020C42FC 0a0000ba
	cmp      r0, #7                   ; 020C4300 070050e3
	bgt      .loc_020C432C            ; 020C4304 080000ca
	ldr      r2, [r5, #0x8c]          ; 020C4308 8c2095e5
	mov      r3, #1                   ; 020C430C 0130a0e3
	add      r2, r2, #0x100           ; 020C4310 012c82e2
	strh     r3, [r2, #0xea]          ; 020C4314 ba3ec2e1
	ldr      r2, [r5, #0x8c]          ; 020C4318 8c2095e5
	add      r2, r2, #0x100           ; 020C431C 012c82e2
	ldrsh    r2, [r2, #0xea]          ; 020C4320 fa2ed2e1
	cmp      r4, r2                   ; 020C4324 020054e1
	moveq    r1, r3                   ; 020C4328 0310a001
.loc_020C432C:
	tst      sb, #2                   ; 020C432C 020019e3
	bne      .loc_020C433C            ; 020C4330 0100001a
	cmp      r0, #8                   ; 020C4334 080050e3
	bne      .loc_020C4358            ; 020C4338 0600001a
.loc_020C433C:
	bl       UiFadeOut                ; 020C433C f40f00eb
	ldr      r1, [r5, #0x8c]          ; 020C4340 8c1095e5
	mov      r2, #0x19                ; 020C4344 1920a0e3
	mov      r0, #2                   ; 020C4348 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020C434C d82181e5
.loc_020C4350:
	bl       SoundEffectPlay          ; 020C4350 9f1fffeb
	b        .loc_020C43DC            ; 020C4354 200000ea
.loc_020C4358:
	tst      sb, #1                   ; 020C4358 010019e3
	bne      .loc_020C4368            ; 020C435C 0100001a
	cmp      r1, #1                   ; 020C4360 010051e3
	bne      .loc_020C43DC            ; 020C4364 1c00001a
.loc_020C4368:
	ldr      r3, [r5, #0x8c]          ; 020C4368 8c3095e5
	mov      r6, #1                   ; 020C436C 0160a0e3
	add      r0, r3, #0x100           ; 020C4370 010c83e2
	ldrsh    r1, [r0, #0xea]          ; 020C4374 fa1ed0e1
	ldrsh    r2, [r0, #0xe8]          ; 020C4378 f82ed0e1
	add      r0, r3, #0x200           ; 020C437C 020c83e2
	add      r1, r1, r1, lsl #2       ; 020C4380 011181e0
	add      r1, r2, r1               ; 020C4384 011082e0
	lsl      r2, r1, #0x10            ; 020C4388 0128a0e1
	ldrsh    r1, [r0, #0x18]          ; 020C438C f811d0e1
	mov      r0, r5                   ; 020C4390 0500a0e1
	mov      r3, r6                   ; 020C4394 0630a0e1
	asr      r2, r2, #0x10            ; 020C4398 4228a0e1
	bl       MenuSub_020C446C         ; 020C439C 320000eb
	cmp      r0, #0                   ; 020C43A0 000050e3
	bne      .loc_020C43D4            ; 020C43A4 0a00001a
	ldr      r0, [r5, #0x8c]          ; 020C43A8 8c0095e5
	sub      r1, r6, #2               ; 020C43AC 021046e2
	add      r0, r0, #0x200           ; 020C43B0 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020C43B4 f801d0e1
	bl       InventoryAddItem         ; 020C43B8 1aa4ffeb
	ldr      r2, [r5, #0x8c]          ; 020C43BC 8c2095e5
	mov      r0, r6                   ; 020C43C0 0600a0e1
	ldr      r1, [r2, #0x1d4]         ; 020C43C4 d41192e5
	orr      r1, r1, #0x200           ; 020C43C8 021c81e3
	str      r1, [r2, #0x1d4]         ; 020C43CC d41182e5
	b        .loc_020C4350            ; 020C43D0 deffffea
.loc_020C43D4:
	mov      r0, #3                   ; 020C43D4 0300a0e3
	bl       MenuSub_020B8F60         ; 020C43D8 e0d2ffeb
.loc_020C43DC:
	ldr      r0, [r5, #0x8c]          ; 020C43DC 8c0095e5
	add      r0, r0, #0x100           ; 020C43E0 010c80e2
	ldrsh    r2, [r0, #0xea]          ; 020C43E4 fa2ed0e1
	cmp      r4, r2                   ; 020C43E8 020054e1
	beq      .loc_020C4404            ; 020C43EC 0400000a
	mov      r0, r5                   ; 020C43F0 0500a0e1
	mov      r1, r4                   ; 020C43F4 0410a0e1
	bl       MenuSub_020C4DA4         ; 020C43F8 690200eb
	mov      r0, #0                   ; 020C43FC 0000a0e3
	bl       SoundEffectPlay          ; 020C4400 731fffeb
.loc_020C4404:
	ldr      r1, [r5, #0x8c]          ; 020C4404 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020C4408 d40191e5
	tst      r0, #0x200               ; 020C440C 020c10e3
	addeq    sp, sp, #0x14            ; 020C4410 14d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 020C4414 f083bd08
	add      r0, r1, #0x200           ; 020C4418 020c81e2
	ldrsh    r1, [r0, #0x18]          ; 020C441C f811d0e1
	mov      r2, #6                   ; 020C4420 0620a0e3
	add      r0, sp, #4               ; 020C4424 04008de2
	sub      r4, sp, #0xc             ; 020C4428 0c404de2
	str      r2, [sp, #4]             ; 020C442C 04208de5
	strh     r1, [sp, #0xc]           ; 020C4430 bc10cde1
	ldm      r0, {r0, r1, r2, r3}     ; 020C4434 0f0090e8
	stm      r4, {r0, r1, r2, r3}     ; 020C4438 0f0084e8
	ldr      r0, [r5, #0x1c]          ; 020C443C 1c0095e5
	ldm      r4, {r1, r2, r3}         ; 020C4440 0e0094e8
	rsb      r0, r0, #1               ; 020C4444 010060e2
	lsl      r0, r0, #0x10            ; 020C4448 0008a0e1
	asr      r0, r0, #0x10            ; 020C444C 4008a0e1
	bl       Sub_020BBA54             ; 020C4450 7fddffeb
	ldr      r1, [r5, #0x8c]          ; 020C4454 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020C4458 d40191e5
	bic      r0, r0, #0x200           ; 020C445C 020cc0e3
	str      r0, [r1, #0x1d4]         ; 020C4460 d40181e5
	add      sp, sp, #0x14            ; 020C4464 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020C4468 f083bde8


MenuSub_020C446C::
; Contains a loop
; arm at 0x020C446C, 0x5A0 bytes
; calls: MenuSub_020C3ABC, ItemGetRecord, InventoryGetCountB, MenuSub_020C4A0C, FloatFromS32, FloatMul, FloatGt, FloatAdd ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C446C f04f2de9
	sub      sp, sp, #0x24            ; 020C4470 24d04de2
	mov      r7, r2                   ; 020C4474 0270a0e1
	add      r5, sp, #0x18            ; 020C4478 18508de2
	add      r4, sp, #0xc             ; 020C447C 0c408de2
	mov      r6, r0                   ; 020C4480 0060a0e1
	str      r1, [sp]                 ; 020C4484 00108de5
	mvn      sl, #0                   ; 020C4488 00a0e0e3
	mov      r2, #0                   ; 020C448C 0020a0e3
.loc_020C4490:
	add      r0, r2, #1               ; 020C4490 010082e2
	lsl      r0, r0, #0x10            ; 020C4494 0008a0e1
	lsl      r1, r2, #1               ; 020C4498 8210a0e1
	asr      r2, r0, #0x10            ; 020C449C 4028a0e1
	strh     sl, [r5, r1]             ; 020C44A0 b1a085e1
	strh     sl, [r4, r1]             ; 020C44A4 b1a084e1
	cmp      r2, #6                   ; 020C44A8 060052e3
	mov      sb, #0                   ; 020C44AC 0090a0e3
	blt      .loc_020C4490            ; 020C44B0 f6ffffba
	cmp      r3, #0                   ; 020C44B4 000053e3
	add      r5, sp, #0x18            ; 020C44B8 18508de2
	add      r4, sp, #0xc             ; 020C44BC 0c408de2
	mvn      r8, #0                   ; 020C44C0 0080e0e3
	bne      .loc_020C44EC            ; 020C44C4 0800001a
	ldr      r0, [r6, #0x8c]          ; 020C44C8 8c0096e5
	add      r0, r0, r7, lsl #1       ; 020C44CC 870080e0
	add      r0, r0, #0x100           ; 020C44D0 010c80e2
	ldrsh    r0, [r0, #0xf0]          ; 020C44D4 f00fd0e1
	cmp      r0, r8                   ; 020C44D8 080050e1
	bne      .loc_020C4510            ; 020C44DC 0b00001a
	add      sp, sp, #0x24            ; 020C44E0 24d08de2
	mov      r0, sl                   ; 020C44E4 0a00a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C44E8 f08fbde8
.loc_020C44EC:
	cmp      r7, #5                   ; 020C44EC 050057e3
	blt      .loc_020C4510            ; 020C44F0 060000ba
	mov      r0, r6                   ; 020C44F4 0600a0e1
	mov      r1, #1                   ; 020C44F8 0110a0e3
	bl       MenuSub_020C3ABC         ; 020C44FC 6efdffeb
	cmp      r0, #0                   ; 020C4500 000050e3
	addeq    sp, sp, #0x24            ; 020C4504 24d08d02
	moveq    r0, sl                   ; 020C4508 0a00a001
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C450C f08fbd08
.loc_020C4510:
	ldr      r0, [sp]                 ; 020C4510 00009de5
	bl       ItemGetRecord            ; 020C4514 f2a0ffeb
	str      r0, [sp, #4]             ; 020C4518 04008de5
	cmp      r0, #0                   ; 020C451C 000050e3
	addeq    sp, sp, #0x24            ; 020C4520 24d08d02
	mvneq    r0, #0                   ; 020C4524 0000e003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C4528 f08fbd08
	ldr      r0, [sp]                 ; 020C452C 00009de5
	bl       InventoryGetCountB       ; 020C4530 a1a3ffeb
	lsl      r0, r0, #0x10            ; 020C4534 0008a0e1
	asr      r0, r0, #0x10            ; 020C4538 4008a0e1
	cmp      r0, #0                   ; 020C453C 000050e3
	addle    sp, sp, #0x24            ; 020C4540 24d08dd2
	mvnle    r0, #0                   ; 020C4544 0000e0d3
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C4548 f08fbdd8
	ldr      r0, [sp, #4]             ; 020C454C 04009de5
	ldr      r0, [r0, #0xc]           ; 020C4550 0c0090e5
	ldrsb    r0, [r0, #4]             ; 020C4554 d400d0e1
	cmp      r0, #1                   ; 020C4558 010050e3
	cmpne    r0, #2                   ; 020C455C 02005013
	cmpne    r0, #8                   ; 020C4560 08005013
	addne    sp, sp, #0x24            ; 020C4564 24d08d12
	mvnne    r0, #1                   ; 020C4568 0100e013
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C456C f08fbd18
	ldr      r0, [sp, #4]             ; 020C4570 04009de5
	strh     sb, [sp, #8]             ; 020C4574 b890cde1
	strh     sb, [sp, #0xa]           ; 020C4578 ba90cde1
	ldr      r0, [r0, #0xc]           ; 020C457C 0c0090e5
	mov      sb, #0                   ; 020C4580 0090a0e3
	ldrsh    r0, [r0, #6]             ; 020C4584 f600d0e1
	lsl      r1, r0, #0x1f            ; 020C4588 801fa0e1
	lsl      r0, r0, #0x10            ; 020C458C 0008a0e1
	asr      r0, r0, #0x11            ; 020C4590 c008a0e1
	asrs     r1, r1, #0x1f            ; 020C4594 c11fb0e1
	strheq   r0, [sp, #8]             ; 020C4598 b800cd01
	strhne   r0, [sp, #0xa]           ; 020C459C ba00cd11
	ldr      r0, [sp, #4]             ; 020C45A0 04009de5
	ldr      r1, [r0, #0xc]           ; 020C45A4 0c1090e5
	ldrh     r0, [r1, #8]             ; 020C45A8 b800d1e1
	ldrh     r2, [r1, #8]             ; 020C45AC b820d1e1
	lsl      r0, r0, #0x10            ; 020C45B0 0008a0e1
	lsr      r0, r0, #0x1f            ; 020C45B4 a00fa0e1
	lsl      r2, r2, #0x11            ; 020C45B8 8228a0e1
	cmp      r0, #1                   ; 020C45BC 010050e3
	mov      r0, #0                   ; 020C45C0 0000a0e3
	lsr      r2, r2, #0x1f            ; 020C45C4 a22fa0e1
	orreq    r0, r0, #1               ; 020C45C8 01008003
	cmp      r2, #1                   ; 020C45CC 010052e3
	ldrh     r2, [r1, #8]             ; 020C45D0 b820d1e1
	orreq    r0, r0, #2               ; 020C45D4 02008003
	lsl      r2, r2, #0x12            ; 020C45D8 0229a0e1
	lsr      r2, r2, #0x1f            ; 020C45DC a22fa0e1
	cmp      r2, #1                   ; 020C45E0 010052e3
	ldrh     r2, [r1, #8]             ; 020C45E4 b820d1e1
	ldrh     r1, [r1, #8]             ; 020C45E8 b810d1e1
	orreq    r0, r0, #4               ; 020C45EC 04008003
	lsl      r2, r2, #0x13            ; 020C45F0 8229a0e1
	lsl      r1, r1, #0x14            ; 020C45F4 011aa0e1
	lsr      r2, r2, #0x1f            ; 020C45F8 a22fa0e1
	cmp      r2, #1                   ; 020C45FC 010052e3
	lsr      r1, r1, #0x1f            ; 020C4600 a11fa0e1
	orreq    r0, r0, #8               ; 020C4604 08008003
	cmp      r1, #1                   ; 020C4608 010051e3
	sub      r1, r7, #2               ; 020C460C 021047e2
	orreq    r0, r0, #0x10            ; 020C4610 10008003
	cmp      r7, #5                   ; 020C4614 050057e3
	lsl      r1, r1, #0x10            ; 020C4618 0118a0e1
	mov      r2, #1                   ; 020C461C 0120a0e3
	bge      .loc_020C4698            ; 020C4620 1c0000aa
	asr      r7, r1, #0x10            ; 020C4624 4178a0e1
	cmp      r0, #0x1f                ; 020C4628 1f0050e3
	moveq    r7, sb                   ; 020C462C 0970a001
	mov      sl, #0                   ; 020C4630 00a0a0e3
.loc_020C4634:
	adds     r3, r7, sl               ; 020C4634 0a3097e0
	bmi      .loc_020C4680            ; 020C4638 1000004a
	cmp      r3, #5                   ; 020C463C 050053e3
	bge      .loc_020C4680            ; 020C4640 0e0000aa
	tst      r0, r2, lsl sl           ; 020C4644 120a10e1
	beq      .loc_020C4680            ; 020C4648 0c00000a
	ldr      r1, [r6, #0x8c]          ; 020C464C 8c1096e5
	add      r1, r1, r7, lsl #1       ; 020C4650 871081e0
	add      r1, r1, sl, lsl #1       ; 020C4654 8a1081e0
	add      r1, r1, #0x100           ; 020C4658 011c81e2
	ldrsh    r1, [r1, #0xf0]          ; 020C465C f01fd1e1
	cmp      r1, r8                   ; 020C4660 080051e1
	beq      .loc_020C4680            ; 020C4664 0500000a
	add      fp, sb, #1               ; 020C4668 01b089e2
	lsl      fp, fp, #0x10            ; 020C466C 0bb8a0e1
	lsl      sb, sb, #1               ; 020C4670 8990a0e1
	strh     r1, [r5, sb]             ; 020C4674 b91085e1
	strh     r3, [r4, sb]             ; 020C4678 b93084e1
	asr      sb, fp, #0x10            ; 020C467C 4b98a0e1
.loc_020C4680:
	add      r1, sl, #1               ; 020C4680 01108ae2
	lsl      r1, r1, #0x10            ; 020C4684 0118a0e1
	asr      sl, r1, #0x10            ; 020C4688 41a8a0e1
	cmp      sl, #5                   ; 020C468C 05005ae3
	blt      .loc_020C4634            ; 020C4690 e7ffffba
	b        .loc_020C470C            ; 020C4694 1c0000ea
.loc_020C4698:
	asr      sl, r1, #0x10            ; 020C4698 41a8a0e1
	cmp      r0, #0x1f                ; 020C469C 1f0050e3
	moveq    sl, #5                   ; 020C46A0 05a0a003
	mov      r7, #0                   ; 020C46A4 0070a0e3
.loc_020C46A8:
	add      r3, sl, r7               ; 020C46A8 07308ae0
	cmp      r3, #5                   ; 020C46AC 050053e3
	blt      .loc_020C46F8            ; 020C46B0 100000ba
	cmp      r3, #8                   ; 020C46B4 080053e3
	bge      .loc_020C46F8            ; 020C46B8 0e0000aa
	tst      r0, r2, lsl r7           ; 020C46BC 120710e1
	beq      .loc_020C46F8            ; 020C46C0 0c00000a
	ldr      r1, [r6, #0x8c]          ; 020C46C4 8c1096e5
	add      r1, r1, sl, lsl #1       ; 020C46C8 8a1081e0
	add      r1, r1, r7, lsl #1       ; 020C46CC 871081e0
	add      r1, r1, #0x100           ; 020C46D0 011c81e2
	ldrsh    r1, [r1, #0xf0]          ; 020C46D4 f01fd1e1
	cmp      r1, r8                   ; 020C46D8 080051e1
	beq      .loc_020C46F8            ; 020C46DC 0500000a
	add      fp, sb, #1               ; 020C46E0 01b089e2
	lsl      fp, fp, #0x10            ; 020C46E4 0bb8a0e1
	lsl      sb, sb, #1               ; 020C46E8 8990a0e1
	strh     r1, [r5, sb]             ; 020C46EC b91085e1
	strh     r3, [r4, sb]             ; 020C46F0 b93084e1
	asr      sb, fp, #0x10            ; 020C46F4 4b98a0e1
.loc_020C46F8:
	add      r1, r7, #1               ; 020C46F8 011087e2
	lsl      r1, r1, #0x10            ; 020C46FC 0118a0e1
	asr      r7, r1, #0x10            ; 020C4700 4178a0e1
	cmp      r7, #5                   ; 020C4704 050057e3
	blt      .loc_020C46A8            ; 020C4708 e6ffffba
.loc_020C470C:
	ldr      r0, [r6, #0x8c]          ; 020C470C 8c0096e5
	mov      sb, #0                   ; 020C4710 0090a0e3
	add      r0, r0, #0x200           ; 020C4714 020c80e2
	mov      r4, sb                   ; 020C4718 0940a0e1
	strh     sb, [r0, #0x1e]          ; 020C471C be91c0e1
	mvn      r3, #0                   ; 020C4720 0030e0e3
.loc_020C4724:
	ldr      r2, [r6, #0x8c]          ; 020C4724 8c2096e5
	add      r0, r4, #1               ; 020C4728 010084e2
	lsl      r0, r0, #0x10            ; 020C472C 0008a0e1
	lsl      r1, r4, #1               ; 020C4730 8410a0e1
	ldr      r2, [r2, #0x220]         ; 020C4734 202292e5
	asr      r4, r0, #0x10            ; 020C4738 4048a0e1
	strh     r3, [r2, r1]             ; 020C473C b13082e1
	cmp      r4, #0xa                 ; 020C4740 0a0054e3
	mvn      r7, #0                   ; 020C4744 0070e0e3
	blt      .loc_020C4724            ; 020C4748 f5ffffba
	ldr      r0, [sp, #4]             ; 020C474C 04009de5
	add      fp, sp, #0x18            ; 020C4750 18b08de2
	ldr      r0, [r0, #0xc]           ; 020C4754 0c0090e5
	ldrsb    r0, [r0, #4]             ; 020C4758 d400d0e1
	cmp      r0, #1                   ; 020C475C 010050e3
	beq      .loc_020C476C            ; 020C4760 0100000a
	cmp      r0, #8                   ; 020C4764 080050e3
	bne      .loc_020C4898            ; 020C4768 4a00001a
.loc_020C476C:
	mov      r5, #0                   ; 020C476C 0050a0e3
.loc_020C4770:
	lsl      r0, r5, #1               ; 020C4770 8500a0e1
	ldrsh    r0, [fp, r0]             ; 020C4774 f0009be1
	cmp      r0, r7                   ; 020C4778 070050e1
	beq      .loc_020C4884            ; 020C477C 4000000a
	add      r0, r6, r0, lsl #2       ; 020C4780 000186e0
	ldr      sl, [r0, #0x74]          ; 020C4784 74a090e5
	mov      r0, r6                   ; 020C4788 0600a0e1
	mov      r1, sl                   ; 020C478C 0a10a0e1
	mov      r2, #0                   ; 020C4790 0020a0e3
	add      r3, sp, #8               ; 020C4794 08308de2
	ldrsh    r8, [sl, #0x28]          ; 020C4798 f882dae1
	bl       MenuSub_020C4A0C         ; 020C479C 9a0000eb
	cmp      sb, #4                   ; 020C47A0 040059e3
	bge      .loc_020C47F8            ; 020C47A4 130000aa
	lsl      r3, r5, #1               ; 020C47A8 8530a0e1
	add      r1, sp, #0xc             ; 020C47AC 0c108de2
	ldrsh    r1, [r1, r3]             ; 020C47B0 f31091e1
	ldr      r3, [r6, #0x8c]          ; 020C47B4 8c3096e5
	lsl      r2, sb, #1               ; 020C47B8 8920a0e1
	ldr      ip, [r3, #0x220]         ; 020C47BC 20c293e5
	lsl      r4, r2, #1               ; 020C47C0 8240a0e1
	add      r3, sb, #1               ; 020C47C4 013089e2
	strh     r1, [ip, r4]             ; 020C47C8 b4108ce1
	lsl      r1, r3, #0x10            ; 020C47CC 0318a0e1
	asr      sb, r1, #0x10            ; 020C47D0 4198a0e1
	ldr      r1, [r6, #0x8c]          ; 020C47D4 8c1096e5
	ldr      r1, [r1, #0x220]         ; 020C47D8 201291e5
	add      r1, r1, r2, lsl #1       ; 020C47DC 821081e0
	strh     r0, [r1, #2]             ; 020C47E0 b200c1e1
	ldr      r0, [r6, #0x8c]          ; 020C47E4 8c0096e5
	add      r0, r0, #0x200           ; 020C47E8 020c80e2
	ldrsh    r1, [r0, #0x1e]          ; 020C47EC fe11d0e1
	orr      r1, r1, #1               ; 020C47F0 011081e3
	strh     r1, [r0, #0x1e]          ; 020C47F4 be11c0e1
.loc_020C47F8:
	ldrsh    r4, [sl, #0x28]          ; 020C47F8 f842dae1
	sub      r0, r4, r8               ; 020C47FC 080044e0
	bl       FloatFromS32             ; 020C4800 2a7dfdeb
	mov      r1, r0                   ; 020C4804 0010a0e1
	ldr      r0, [pc, #0x1f4]         ; 020C4808 f4019fe5
	bl       FloatMul                 ; 020C480C b17ffdeb
	mov      r8, r0                   ; 020C4810 0080a0e1
	mov      r1, #0                   ; 020C4814 0010a0e3
	bl       FloatGt                  ; 020C4818 a17cfdeb
	mov      r1, r8                   ; 020C481C 0810a0e1
	ldr      r0, [pc, #0x1e0]         ; 020C4820 e0019fe5
	bls      .loc_020C483C            ; 020C4824 0400009a
	bl       FloatMul                 ; 020C4828 aa7ffdeb
	mov      r1, r0                   ; 020C482C 0010a0e1
	mov      r0, #0x3f000000          ; 020C4830 3f04a0e3
	bl       FloatAdd                 ; 020C4834 1f80fdeb
	b        .loc_020C4848            ; 020C4838 020000ea
.loc_020C483C:
	bl       FloatMul                 ; 020C483C a57ffdeb
	mov      r1, #0x3f000000          ; 020C4840 3f14a0e3
	bl       FloatSub                 ; 020C4844 a780fdeb
.loc_020C4848:
	lsl      r1, r5, #1               ; 020C4848 8510a0e1
	ldrsh    r8, [fp, r1]             ; 020C484C f1809be1
	bl       FloatToS32               ; 020C4850 c07efdeb
	mov      r1, r4                   ; 020C4854 0410a0e1
	mov      r2, r0                   ; 020C4858 0020a0e1
	ldr      r0, [r6, #0x8c]          ; 020C485C 8c0096e5
	add      r0, r0, r8, lsl #3       ; 020C4860 880180e0
	ldr      r0, [r0, #0xf4]          ; 020C4864 f40090e5
	bl       MenuSub_020B8E50         ; 020C4868 78d1ffeb
	ldr      r0, [r6, #0x8c]          ; 020C486C 8c0096e5
	ldrsh    r1, [sl, #0x28]          ; 020C4870 f812dae1
	add      r0, r0, r8, lsl #2       ; 020C4874 080180e0
	ldr      r0, [r0, #0x13c]         ; 020C4878 3c0190e5
	ldrsh    r2, [sl, #0x2a]          ; 020C487C fa22dae1
	bl       Sub_020B8F10             ; 020C4880 a2d1ffeb
.loc_020C4884:
	add      r0, r5, #1               ; 020C4884 010085e2
	lsl      r0, r0, #0x10            ; 020C4888 0008a0e1
	asr      r5, r0, #0x10            ; 020C488C 4058a0e1
	cmp      r5, #6                   ; 020C4890 060055e3
	blt      .loc_020C4770            ; 020C4894 b5ffffba
.loc_020C4898:
	ldr      r0, [sp, #4]             ; 020C4898 04009de5
	add      fp, sp, #0x18            ; 020C489C 18b08de2
	ldr      r0, [r0, #0xc]           ; 020C48A0 0c0090e5
	mvn      r7, #0                   ; 020C48A4 0070e0e3
	ldrsb    r0, [r0, #4]             ; 020C48A8 d400d0e1
	cmp      r0, #2                   ; 020C48AC 020050e3
	beq      .loc_020C48BC            ; 020C48B0 0100000a
	cmp      r0, #8                   ; 020C48B4 080050e3
	bne      .loc_020C49E8            ; 020C48B8 4a00001a
.loc_020C48BC:
	mov      r4, #0                   ; 020C48BC 0040a0e3
.loc_020C48C0:
	lsl      r0, r4, #1               ; 020C48C0 8400a0e1
	ldrsh    r0, [fp, r0]             ; 020C48C4 f0009be1
	cmp      r0, r7                   ; 020C48C8 070050e1
	beq      .loc_020C49D4            ; 020C48CC 4000000a
	add      r0, r6, r0, lsl #2       ; 020C48D0 000186e0
	ldr      r5, [r0, #0x74]          ; 020C48D4 745090e5
	mov      r0, r6                   ; 020C48D8 0600a0e1
	mov      r1, r5                   ; 020C48DC 0510a0e1
	mov      r2, #1                   ; 020C48E0 0120a0e3
	add      r3, sp, #8               ; 020C48E4 08308de2
	ldrsh    r8, [r5, #0x2c]          ; 020C48E8 fc82d5e1
	bl       MenuSub_020C4A0C         ; 020C48EC 460000eb
	cmp      sb, #4                   ; 020C48F0 040059e3
	bge      .loc_020C4948            ; 020C48F4 130000aa
	lsl      r3, r4, #1               ; 020C48F8 8430a0e1
	add      r1, sp, #0xc             ; 020C48FC 0c108de2
	ldrsh    r1, [r1, r3]             ; 020C4900 f31091e1
	ldr      r3, [r6, #0x8c]          ; 020C4904 8c3096e5
	lsl      r2, sb, #1               ; 020C4908 8920a0e1
	ldr      ip, [r3, #0x220]         ; 020C490C 20c293e5
	lsl      sl, r2, #1               ; 020C4910 82a0a0e1
	add      r3, sb, #1               ; 020C4914 013089e2
	strh     r1, [ip, sl]             ; 020C4918 ba108ce1
	lsl      r1, r3, #0x10            ; 020C491C 0318a0e1
	asr      sb, r1, #0x10            ; 020C4920 4198a0e1
	ldr      r1, [r6, #0x8c]          ; 020C4924 8c1096e5
	ldr      r1, [r1, #0x220]         ; 020C4928 201291e5
	add      r1, r1, r2, lsl #1       ; 020C492C 821081e0
	strh     r0, [r1, #2]             ; 020C4930 b200c1e1
	ldr      r0, [r6, #0x8c]          ; 020C4934 8c0096e5
	add      r0, r0, #0x200           ; 020C4938 020c80e2
	ldrsh    r1, [r0, #0x1e]          ; 020C493C fe11d0e1
	orr      r1, r1, #2               ; 020C4940 021081e3
	strh     r1, [r0, #0x1e]          ; 020C4944 be11c0e1
.loc_020C4948:
	ldrsh    sl, [r5, #0x2c]          ; 020C4948 fca2d5e1
	sub      r0, sl, r8               ; 020C494C 08004ae0
	bl       FloatFromS32             ; 020C4950 d67cfdeb
	mov      r1, r0                   ; 020C4954 0010a0e1
	ldr      r0, [pc, #0xa4]          ; 020C4958 a4009fe5
	bl       FloatMul                 ; 020C495C 5d7ffdeb
	mov      r8, r0                   ; 020C4960 0080a0e1
	mov      r1, #0                   ; 020C4964 0010a0e3
	bl       FloatGt                  ; 020C4968 4d7cfdeb
	mov      r1, r8                   ; 020C496C 0810a0e1
	ldr      r0, [pc, #0x90]          ; 020C4970 90009fe5
	bls      .loc_020C498C            ; 020C4974 0400009a
	bl       FloatMul                 ; 020C4978 567ffdeb
	mov      r1, r0                   ; 020C497C 0010a0e1
	mov      r0, #0x3f000000          ; 020C4980 3f04a0e3
	bl       FloatAdd                 ; 020C4984 cb7ffdeb
	b        .loc_020C4998            ; 020C4988 020000ea
.loc_020C498C:
	bl       FloatMul                 ; 020C498C 517ffdeb
	mov      r1, #0x3f000000          ; 020C4990 3f14a0e3
	bl       FloatSub                 ; 020C4994 5380fdeb
.loc_020C4998:
	lsl      r1, r4, #1               ; 020C4998 8410a0e1
	ldrsh    r8, [fp, r1]             ; 020C499C f1809be1
	bl       FloatToS32               ; 020C49A0 6c7efdeb
	mov      r1, sl                   ; 020C49A4 0a10a0e1
	mov      r2, r0                   ; 020C49A8 0020a0e1
	ldr      r0, [r6, #0x8c]          ; 020C49AC 8c0096e5
	add      r0, r0, r8, lsl #3       ; 020C49B0 880180e0
	ldr      r0, [r0, #0xf8]          ; 020C49B4 f80090e5
	bl       MenuSub_020B8E50         ; 020C49B8 24d1ffeb
	ldr      r0, [r6, #0x8c]          ; 020C49BC 8c0096e5
	ldrsh    r1, [r5, #0x2c]          ; 020C49C0 fc12d5e1
	add      r0, r0, r8, lsl #2       ; 020C49C4 080180e0
	ldr      r0, [r0, #0x154]         ; 020C49C8 540190e5
	ldrsh    r2, [r5, #0x2e]          ; 020C49CC fe22d5e1
	bl       Sub_020B8F10             ; 020C49D0 4ed1ffeb
.loc_020C49D4:
	add      r0, r4, #1               ; 020C49D4 010084e2
	lsl      r0, r0, #0x10            ; 020C49D8 0008a0e1
	asr      r4, r0, #0x10            ; 020C49DC 4048a0e1
	cmp      r4, #6                   ; 020C49E0 060054e3
	blt      .loc_020C48C0            ; 020C49E4 b5ffffba
.loc_020C49E8:
	ldr      r1, [sp]                 ; 020C49E8 00109de5
	add      r2, sp, #0xc             ; 020C49EC 0c208de2
	mov      r0, r6                   ; 020C49F0 0600a0e1
	bl       MenuSub_020C4AC4         ; 020C49F4 320000eb
	mov      r0, #0                   ; 020C49F8 0000a0e3
	add      sp, sp, #0x24            ; 020C49FC 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C4A00 f08fbde8
	.word    0x3C23D70A          ; 020C4A04
	.word    0x45800000          ; 020C4A08


MenuSub_020C4A0C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020C4A0C, 0xB8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020C4A0C 10402de9
	cmp      r2, #0                   ; 020C4A10 000052e3
	bne      .loc_020C4A68            ; 020C4A14 1300001a
	ldrsh    r0, [r3]                 ; 020C4A18 f000d3e1
	ldrsh    lr, [r1, #0x28]          ; 020C4A1C f8e2d1e1
	ldrsh    r4, [r1, #0x2a]          ; 020C4A20 fa42d1e1
	cmp      r0, #0                   ; 020C4A24 000050e3
	bne      .loc_020C4A4C            ; 020C4A28 0700001a
	ldrsh    r0, [r3, #2]             ; 020C4A2C f200d3e1
	ldr      r2, [pc, #0x88]          ; 020C4A30 88209fe5
	smulbb   r3, r4, r0               ; 020C4A34 840063e1
	smull    r0, ip, r2, r3           ; 020C4A38 9203cce0
	lsr      r0, r3, #0x1f            ; 020C4A3C a30fa0e1
	add      ip, r0, ip, asr #5       ; 020C4A40 ccc280e0
	lsl      r0, ip, #0x10            ; 020C4A44 0c08a0e1
	asr      r0, r0, #0x10            ; 020C4A48 4008a0e1
.loc_020C4A4C:
	add      r2, lr, r0               ; 020C4A4C 00208ee0
	lsl      r2, r2, #0x10            ; 020C4A50 0228a0e1
	asr      lr, r2, #0x10            ; 020C4A54 42e8a0e1
	cmp      r4, r2, asr #16          ; 020C4A58 420854e1
	movlt    lr, r4                   ; 020C4A5C 04e0a0b1
	strh     lr, [r1, #0x28]          ; 020C4A60 b8e2c1e1
	pop      {r4, pc}                 ; 020C4A64 1080bde8
.loc_020C4A68:
	cmp      r2, #1                   ; 020C4A68 010052e3
	popne    {r4, pc}                 ; 020C4A6C 1080bd18
	ldrsh    r0, [r3]                 ; 020C4A70 f000d3e1
	ldrsh    r4, [r1, #0x2c]          ; 020C4A74 fc42d1e1
	ldrsh    lr, [r1, #0x2e]          ; 020C4A78 fee2d1e1
	cmp      r0, #0                   ; 020C4A7C 000050e3
	bne      .loc_020C4AA4            ; 020C4A80 0700001a
	ldrsh    r0, [r3, #2]             ; 020C4A84 f200d3e1
	ldr      r2, [pc, #0x30]          ; 020C4A88 30209fe5
	smulbb   r3, lr, r0               ; 020C4A8C 8e0063e1
	smull    r0, ip, r2, r3           ; 020C4A90 9203cce0
	lsr      r0, r3, #0x1f            ; 020C4A94 a30fa0e1
	add      ip, r0, ip, asr #5       ; 020C4A98 ccc280e0
	lsl      r0, ip, #0x10            ; 020C4A9C 0c08a0e1
	asr      r0, r0, #0x10            ; 020C4AA0 4008a0e1
.loc_020C4AA4:
	add      r2, r4, r0               ; 020C4AA4 002084e0
	lsl      r2, r2, #0x10            ; 020C4AA8 0228a0e1
	asr      r4, r2, #0x10            ; 020C4AAC 4248a0e1
	cmp      lr, r2, asr #16          ; 020C4AB0 42085ee1
	movlt    r4, lr                   ; 020C4AB4 0e40a0b1
	strh     r4, [r1, #0x2c]          ; 020C4AB8 bc42c1e1
	pop      {r4, pc}                 ; 020C4ABC 1080bde8
	.word    0x51EB851F          ; 020C4AC0


MenuSub_020C4AC4::
; Contains a loop
; arm at 0x020C4AC4, 0x158 bytes
; calls: ItemGetRecord, Sub_020CA428, MenuSub_020C4C1C, SkillGetRecord, MenuSub_0208EBE4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C4AC4 f84f2de9
	mov      sl, r1                   ; 020C4AC8 01a0a0e1
	str      r0, [sp]                 ; 020C4ACC 00008de5
	mov      r0, sl                   ; 020C4AD0 0a00a0e1
	mov      sb, r2                   ; 020C4AD4 0290a0e1
	bl       ItemGetRecord            ; 020C4AD8 819fffeb
	mov      r6, r0                   ; 020C4ADC 0060a0e1
	ldr      r0, [r6, #0xc]           ; 020C4AE0 0c0096e5
	ldrsh    r1, [r0, #2]             ; 020C4AE4 f210d0e1
	cmn      r1, #1                   ; 020C4AE8 010071e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C4AEC f88fbd08
	ldrh     r1, [r0, #8]             ; 020C4AF0 b810d0e1
	mov      r5, #0                   ; 020C4AF4 0050a0e3
	mov      r8, #0                   ; 020C4AF8 0080a0e3
	lsl      r1, r1, #0x10            ; 020C4AFC 0118a0e1
	lsr      r1, r1, #0x1f            ; 020C4B00 a11fa0e1
	cmp      r1, #1                   ; 020C4B04 010051e3
	ldrh     r1, [r0, #8]             ; 020C4B08 b810d0e1
	orreq    r5, r5, #1               ; 020C4B0C 01508503
	mvn      r4, #0                   ; 020C4B10 0040e0e3
	lsl      r1, r1, #0x11            ; 020C4B14 8118a0e1
	lsr      r1, r1, #0x1f            ; 020C4B18 a11fa0e1
	cmp      r1, #1                   ; 020C4B1C 010051e3
	ldrh     r1, [r0, #8]             ; 020C4B20 b810d0e1
	orreq    r5, r5, #2               ; 020C4B24 02508503
	lsl      r1, r1, #0x12            ; 020C4B28 0119a0e1
	lsr      r1, r1, #0x1f            ; 020C4B2C a11fa0e1
	cmp      r1, #1                   ; 020C4B30 010051e3
	ldrh     r1, [r0, #8]             ; 020C4B34 b810d0e1
	ldrh     r0, [r0, #8]             ; 020C4B38 b800d0e1
	orreq    r5, r5, #4               ; 020C4B3C 04508503
	lsl      r1, r1, #0x13            ; 020C4B40 8119a0e1
	lsr      r1, r1, #0x1f            ; 020C4B44 a11fa0e1
	lsl      r0, r0, #0x14            ; 020C4B48 000aa0e1
	cmp      r1, #1                   ; 020C4B4C 010051e3
	orreq    r5, r5, #8               ; 020C4B50 08508503
	lsr      r0, r0, #0x1f            ; 020C4B54 a00fa0e1
	cmp      r0, #1                   ; 020C4B58 010050e3
	orreq    r5, r5, #0x10            ; 020C4B5C 10508503
.loc_020C4B60:
	lsl      r0, r8, #1               ; 020C4B60 8800a0e1
	ldrsh    r0, [sb, r0]             ; 020C4B64 f00099e1
	cmp      r0, r4                   ; 020C4B68 040050e1
	beq      .loc_020C4C04            ; 020C4B6C 2400000a
	add      r0, r0, #0x13            ; 020C4B70 130080e2
	lsl      r0, r0, #1               ; 020C4B74 8000a0e1
	bl       Sub_020CA428             ; 020C4B78 2a1600eb
	lsl      r1, r8, #1               ; 020C4B7C 8810a0e1
	ldrsh    r1, [sb, r1]             ; 020C4B80 f11099e1
	mov      r7, r0                   ; 020C4B84 0070a0e1
	add      r0, r1, #0x13            ; 020C4B88 130081e2
	lsl      r0, r0, #1               ; 020C4B8C 8000a0e1
	add      r0, r0, #1               ; 020C4B90 010080e2
	bl       Sub_020CA428             ; 020C4B94 231600eb
	mov      fp, r0                   ; 020C4B98 00b0a0e1
	ldr      r0, [r6, #0xc]           ; 020C4B9C 0c0096e5
	cmp      r5, #0x1f                ; 020C4BA0 1f0055e3
	moveq    r7, #0                   ; 020C4BA4 0070a003
	cmp      r5, #0x1f                ; 020C4BA8 1f0055e3
	ldrsh    r0, [r0, #2]             ; 020C4BAC f200d0e1
	bne      .loc_020C4BD4            ; 020C4BB0 0700001a
	lsl      r1, r8, #1               ; 020C4BB4 8810a0e1
	ldrsh    r1, [sb, r1]             ; 020C4BB8 f11099e1
	cmp      r1, #5                   ; 020C4BBC 050051e3
	blt      .loc_020C4BD4            ; 020C4BC0 030000ba
	mov      r0, sl                   ; 020C4BC4 0a00a0e1
	bl       MenuSub_020C4C1C         ; 020C4BC8 130000eb
	cmp      r0, r4                   ; 020C4BCC 040050e1
	beq      .loc_020C4C04            ; 020C4BD0 0b00000a
.loc_020C4BD4:
	bl       SkillGetRecord           ; 020C4BD4 139fffeb
	ldr      r0, [r0]                 ; 020C4BD8 000090e5
	mov      r1, r7                   ; 020C4BDC 0710a0e1
	ldrsh    r0, [r0, #0x18]          ; 020C4BE0 f801d0e1
	mov      r2, fp                   ; 020C4BE4 0b20a0e1
	bl       MenuSub_0208EBE4         ; 020C4BE8 fd27ffeb
	ldr      r0, [sp]                 ; 020C4BEC 00009de5
	ldr      r1, [r0, #0x8c]          ; 020C4BF0 8c1090e5
	ldr      r0, [r1, #0x1d4]         ; 020C4BF4 d40191e5
	orr      r0, r0, #0x400           ; 020C4BF8 010b80e3
	str      r0, [r1, #0x1d4]         ; 020C4BFC d40181e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C4C00 f88fbde8
.loc_020C4C04:
	add      r0, r8, #1               ; 020C4C04 010088e2
	lsl      r0, r0, #0x10            ; 020C4C08 0008a0e1
	asr      r8, r0, #0x10            ; 020C4C0C 4088a0e1
	cmp      r8, #6                   ; 020C4C10 060058e3
	blt      .loc_020C4B60            ; 020C4C14 d1ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C4C18 f88fbde8


MenuSub_020C4C1C::
; General logic (not yet identified)
; arm at 0x020C4C1C, 0x50 bytes
; calls: ItemGetRecord
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020C4C1C 10402de9
	mvn      r4, #0                   ; 020C4C20 0040e0e3
	bl       ItemGetRecord            ; 020C4C24 2e9fffeb
	ldr      r1, [r0, #0xc]           ; 020C4C28 0c1090e5
	ldrsh    r0, [r1, #2]             ; 020C4C2C f200d1e1
	cmp      r0, r4                   ; 020C4C30 040050e1
	moveq    r0, r4                   ; 020C4C34 0400a001
	popeq    {r4, pc}                 ; 020C4C38 1080bd08
	ldrsb    r0, [r1, #4]             ; 020C4C3C d400d1e1
	cmp      r0, #1                   ; 020C4C40 010050e3
	rsbeq    r4, r4, #0x254           ; 020C4C44 954f6402
	beq      .loc_020C4C60            ; 020C4C48 0400000a
	cmp      r0, #2                   ; 020C4C4C 020050e3
	ldreq    r4, [pc, #0x10]          ; 020C4C50 10409f05
	beq      .loc_020C4C60            ; 020C4C54 0100000a
	cmp      r0, #8                   ; 020C4C58 080050e3
	addeq    r4, r4, #0x258           ; 020C4C5C 964f8402
.loc_020C4C60:
	mov      r0, r4                   ; 020C4C60 0400a0e1
	pop      {r4, pc}                 ; 020C4C64 1080bde8
	.word    0x00000256          ; 020C4C68


MenuSub_020C4C6C::
; General logic (not yet identified)
; arm at 0x020C4C6C, 0xA0 bytes
; calls: BtleffScriptRun, MenuSub_0208EC44, MenuSub_020C4F4C, MenuSub_0208ED1C, SoundEffectPlay, BattleNumberIsDone
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020C4C6C 10402de9
	mov      r4, r0                   ; 020C4C70 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020C4C74 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020C4C78 d40190e5
	tst      r0, #0x400               ; 020C4C7C 010b10e3
	popeq    {r4, pc}                 ; 020C4C80 1080bd08
	bl       BtleffScriptRun          ; 020C4C84 2a28ffeb
	bl       MenuSub_0208EC44         ; 020C4C88 ed27ffeb
	cmp      r0, #0                   ; 020C4C8C 000050e3
	bne      .loc_020C4CBC            ; 020C4C90 0900001a
	ldr      r0, [r4, #0x8c]          ; 020C4C94 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020C4C98 d40190e5
	tst      r0, #0x1000              ; 020C4C9C 010a10e3
	bne      .loc_020C4CBC            ; 020C4CA0 0500001a
	mov      r0, r4                   ; 020C4CA4 0400a0e1
	bl       MenuSub_020C4F4C         ; 020C4CA8 a70000eb
	ldr      r1, [r4, #0x8c]          ; 020C4CAC 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020C4CB0 d40191e5
	orr      r0, r0, #0x1000          ; 020C4CB4 010a80e3
	str      r0, [r1, #0x1d4]         ; 020C4CB8 d40181e5
.loc_020C4CBC:
	bl       MenuSub_0208ED1C         ; 020C4CBC 1628ffeb
	cmp      r0, #0                   ; 020C4CC0 000050e3
	; ptr 0x0213F800
	ldrge    r1, [pc, #0x3c]          ; 020C4CC4 3c109fa5
	lslge    r0, r0, #1               ; 020C4CC8 8000a0a1
	ldrshge  r0, [r1, r0]             ; 020C4CCC f00091a1
	cmpge    r0, #0                   ; 020C4CD0 000050a3
	blt      .loc_020C4CDC            ; 020C4CD4 000000ba
	bl       SoundEffectPlay          ; 020C4CD8 3d1dffeb
.loc_020C4CDC:
	ldr      r0, [r4, #0x8c]          ; 020C4CDC 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020C4CE0 d40190e5
	tst      r0, #0x1000              ; 020C4CE4 010a10e3
	popeq    {r4, pc}                 ; 020C4CE8 1080bd08
	bl       BattleNumberIsDone       ; 020C4CEC 093301eb
	cmp      r0, #0                   ; 020C4CF0 000050e3
	ldreq    r1, [r4, #0x8c]          ; 020C4CF4 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020C4CF8 d4019105
	biceq    r0, r0, #0x1400          ; 020C4CFC 050bc003
	streq    r0, [r1, #0x1d4]         ; 020C4D00 d4018105
	pop      {r4, pc}                 ; 020C4D04 1080bde8
	.word    0x0213F800          ; 020C4D08


MenuSub_020C4D0C::
; General logic (not yet identified)
; arm at 0x020C4D0C, 0x98 bytes
; calls: ItemGetRecord
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020C4D0C 10402de9
	mvn      r4, #0                   ; 020C4D10 0040e0e3
	bl       ItemGetRecord            ; 020C4D14 f29effeb
	ldr      r1, [r0, #0xc]           ; 020C4D18 0c1090e5
	ldrsh    r0, [r1, #2]             ; 020C4D1C f200d1e1
	cmp      r0, r4                   ; 020C4D20 040050e1
	moveq    r0, r4                   ; 020C4D24 0400a001
	popeq    {r4, pc}                 ; 020C4D28 1080bd08
	ldrh     r2, [r1, #8]             ; 020C4D2C b820d1e1
	mov      r0, #0                   ; 020C4D30 0000a0e3
	lsl      r2, r2, #0x10            ; 020C4D34 0228a0e1
	lsr      r2, r2, #0x1f            ; 020C4D38 a22fa0e1
	cmp      r2, #1                   ; 020C4D3C 010052e3
	ldrh     r2, [r1, #8]             ; 020C4D40 b820d1e1
	orreq    r0, r0, #1               ; 020C4D44 01008003
	lsl      r2, r2, #0x11            ; 020C4D48 8228a0e1
	lsr      r2, r2, #0x1f            ; 020C4D4C a22fa0e1
	cmp      r2, #1                   ; 020C4D50 010052e3
	ldrh     r2, [r1, #8]             ; 020C4D54 b820d1e1
	orreq    r0, r0, #2               ; 020C4D58 02008003
	lsl      r2, r2, #0x12            ; 020C4D5C 0229a0e1
	lsr      r2, r2, #0x1f            ; 020C4D60 a22fa0e1
	cmp      r2, #1                   ; 020C4D64 010052e3
	ldrh     r2, [r1, #8]             ; 020C4D68 b820d1e1
	ldrh     r1, [r1, #8]             ; 020C4D6C b810d1e1
	orreq    r0, r0, #4               ; 020C4D70 04008003
	lsl      r2, r2, #0x13            ; 020C4D74 8229a0e1
	lsr      r2, r2, #0x1f            ; 020C4D78 a22fa0e1
	lsl      r1, r1, #0x14            ; 020C4D7C 011aa0e1
	cmp      r2, #1                   ; 020C4D80 010052e3
	orreq    r0, r0, #8               ; 020C4D84 08008003
	lsr      r1, r1, #0x1f            ; 020C4D88 a11fa0e1
	cmp      r1, #1                   ; 020C4D8C 010051e3
	orreq    r0, r0, #0x10            ; 020C4D90 10008003
	cmp      r0, #0x1f                ; 020C4D94 1f0050e3
	moveq    r4, #0                   ; 020C4D98 0040a003
	mov      r0, r4                   ; 020C4D9C 0400a0e1
	pop      {r4, pc}                 ; 020C4DA0 1080bde8


MenuSub_020C4DA4::
; Contains a loop
; arm at 0x020C4DA4, 0x1A8 bytes
; calls: MenuSub_020CA470, GfxDrawClipped, ResourceLoadFromTemplate
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020C4DA4 78402de9
	sub      sp, sp, #0xc             ; 020C4DA8 0cd04de2
	cmp      r1, #0                   ; 020C4DAC 000051e3
	mov      r6, r0                   ; 020C4DB0 0060a0e1
	cmpeq    r2, #1                   ; 020C4DB4 01005203
	bne      .loc_020C4E7C            ; 020C4DB8 2f00001a
	mov      r4, #0                   ; 020C4DBC 0040a0e3
	mov      r5, r4                   ; 020C4DC0 0450a0e1
.loc_020C4DC4:
	add      r0, r4, #2               ; 020C4DC4 020084e2
	bl       MenuSub_020CA470         ; 020C4DC8 a81500eb
	ldrb     r2, [r0, #0xb]           ; 020C4DCC 0b20d0e5
	ldrb     r1, [r0, #9]             ; 020C4DD0 0910d0e5
	ldrb     r3, [r0, #0xc]           ; 020C4DD4 0c30d0e5
	add      r1, r2, r1               ; 020C4DD8 011082e0
	lsl      r1, r1, #0x10            ; 020C4DDC 0118a0e1
	asr      r1, r1, #0x10            ; 020C4DE0 4118a0e1
	str      r1, [sp]                 ; 020C4DE4 00108de5
	ldrb     r0, [r0, #0xa]           ; 020C4DE8 0a00d0e5
	add      r0, r3, r0               ; 020C4DEC 000083e0
	lsl      r0, r0, #0x10            ; 020C4DF0 0008a0e1
	asr      r0, r0, #0x10            ; 020C4DF4 4008a0e1
	stmib    sp, {r0, r5}             ; 020C4DF8 21008de9
	ldr      r1, [r6, #0x24]          ; 020C4DFC 241096e5
	ldr      r0, [r6, #0x20]          ; 020C4E00 200096e5
	sub      r1, r1, #1               ; 020C4E04 011041e2
	bl       GfxDrawClipped           ; 020C4E08 b9e1feeb
	add      r0, r4, #1               ; 020C4E0C 010084e2
	lsl      r0, r0, #0x10            ; 020C4E10 0008a0e1
	asr      r4, r0, #0x10            ; 020C4E14 4048a0e1
	cmp      r4, #5                   ; 020C4E18 050054e3
	blt      .loc_020C4DC4            ; 020C4E1C e8ffffba
	mvn      r4, #0                   ; 020C4E20 0040e0e3
.loc_020C4E24:
	add      r0, r5, #7               ; 020C4E24 070085e2
	bl       MenuSub_020CA470         ; 020C4E28 901500eb
	str      r4, [sp]                 ; 020C4E2C 00408de5
	str      r4, [sp, #4]             ; 020C4E30 04408de5
	ldr      r1, [r6, #0x24]          ; 020C4E34 241096e5
	ldr      ip, [r6, #0x20]          ; 020C4E38 20c096e5
	ldr      r3, [r6, #0x28]          ; 020C4E3C 283096e5
	sub      r2, r1, #1               ; 020C4E40 012041e2
	lsl      r1, ip, #0x10            ; 020C4E44 0c18a0e1
	lsl      r2, r2, #0x10            ; 020C4E48 0228a0e1
	lsl      r3, r3, #0x10            ; 020C4E4C 0338a0e1
	asr      r1, r1, #0x10            ; 020C4E50 4118a0e1
	asr      r2, r2, #0x10            ; 020C4E54 4228a0e1
	asr      r3, r3, #0x10            ; 020C4E58 4338a0e1
	bl       ResourceLoadFromTemplate ; 020C4E5C 72ccffeb
	add      r0, r5, #1               ; 020C4E60 010085e2
	lsl      r0, r0, #0x10            ; 020C4E64 0008a0e1
	asr      r5, r0, #0x10            ; 020C4E68 4058a0e1
	cmp      r5, #3                   ; 020C4E6C 030055e3
	blt      .loc_020C4E24            ; 020C4E70 ebffffba
	add      sp, sp, #0xc             ; 020C4E74 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020C4E78 7880bde8
.loc_020C4E7C:
	cmp      r1, #1                   ; 020C4E7C 010051e3
	cmpeq    r2, #0                   ; 020C4E80 00005203
	addne    sp, sp, #0xc             ; 020C4E84 0cd08d12
	popne    {r3, r4, r5, r6, pc}     ; 020C4E88 7880bd18
	mov      r4, #0                   ; 020C4E8C 0040a0e3
	mov      r5, r4                   ; 020C4E90 0450a0e1
.loc_020C4E94:
	add      r0, r4, #7               ; 020C4E94 070084e2
	bl       MenuSub_020CA470         ; 020C4E98 741500eb
	ldrb     r2, [r0, #0xb]           ; 020C4E9C 0b20d0e5
	ldrb     r1, [r0, #9]             ; 020C4EA0 0910d0e5
	ldrb     r3, [r0, #0xc]           ; 020C4EA4 0c30d0e5
	add      r1, r2, r1               ; 020C4EA8 011082e0
	lsl      r1, r1, #0x10            ; 020C4EAC 0118a0e1
	asr      r1, r1, #0x10            ; 020C4EB0 4118a0e1
	str      r1, [sp]                 ; 020C4EB4 00108de5
	ldrb     r0, [r0, #0xa]           ; 020C4EB8 0a00d0e5
	add      r0, r3, r0               ; 020C4EBC 000083e0
	lsl      r0, r0, #0x10            ; 020C4EC0 0008a0e1
	asr      r0, r0, #0x10            ; 020C4EC4 4008a0e1
	stmib    sp, {r0, r5}             ; 020C4EC8 21008de9
	ldr      r1, [r6, #0x24]          ; 020C4ECC 241096e5
	ldr      r0, [r6, #0x20]          ; 020C4ED0 200096e5
	sub      r1, r1, #1               ; 020C4ED4 011041e2
	bl       GfxDrawClipped           ; 020C4ED8 85e1feeb
	add      r0, r4, #1               ; 020C4EDC 010084e2
	lsl      r0, r0, #0x10            ; 020C4EE0 0008a0e1
	asr      r4, r0, #0x10            ; 020C4EE4 4048a0e1
	cmp      r4, #3                   ; 020C4EE8 030054e3
	blt      .loc_020C4E94            ; 020C4EEC e8ffffba
	mvn      r4, #0                   ; 020C4EF0 0040e0e3
.loc_020C4EF4:
	add      r0, r5, #2               ; 020C4EF4 020085e2
	bl       MenuSub_020CA470         ; 020C4EF8 5c1500eb
	str      r4, [sp]                 ; 020C4EFC 00408de5
	str      r4, [sp, #4]             ; 020C4F00 04408de5
	ldr      r1, [r6, #0x24]          ; 020C4F04 241096e5
	ldr      ip, [r6, #0x20]          ; 020C4F08 20c096e5
	ldr      r3, [r6, #0x28]          ; 020C4F0C 283096e5
	sub      r2, r1, #1               ; 020C4F10 012041e2
	lsl      r1, ip, #0x10            ; 020C4F14 0c18a0e1
	lsl      r2, r2, #0x10            ; 020C4F18 0228a0e1
	lsl      r3, r3, #0x10            ; 020C4F1C 0338a0e1
	asr      r1, r1, #0x10            ; 020C4F20 4118a0e1
	asr      r2, r2, #0x10            ; 020C4F24 4228a0e1
	asr      r3, r3, #0x10            ; 020C4F28 4338a0e1
	bl       ResourceLoadFromTemplate ; 020C4F2C 3eccffeb
	add      r0, r5, #1               ; 020C4F30 010085e2
	lsl      r0, r0, #0x10            ; 020C4F34 0008a0e1
	asr      r5, r0, #0x10            ; 020C4F38 4058a0e1
	cmp      r5, #5                   ; 020C4F3C 050055e3
	blt      .loc_020C4EF4            ; 020C4F40 ebffffba
	add      sp, sp, #0xc             ; 020C4F44 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020C4F48 7880bde8


MenuSub_020C4F4C::
; Uses multiply instructions
; Contains a loop
; arm at 0x020C4F4C, 0xB4 bytes
; calls: BattleNumberCreate
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C4F4C f84f2de9
	mov      sl, r0                   ; 020C4F50 00a0a0e1
	ldr      r0, [sl, #0x8c]          ; 020C4F54 8c009ae5
	add      r0, r0, #0x200           ; 020C4F58 020c80e2
	ldrsh    r0, [r0, #0x1e]          ; 020C4F5C fe01d0e1
	cmp      r0, #3                   ; 020C4F60 030050e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C4F64 f88fbd08
	mov      r4, #0x30                ; 020C4F68 3040a0e3
	mov      sb, #0                   ; 020C4F6C 0090a0e3
	mov      r7, #0x98                ; 020C4F70 9870a0e3
	mov      r8, #0x58                ; 020C4F74 5880a0e3
	mov      fp, #0xe                 ; 020C4F78 0eb0a0e3
	mov      r5, r4                   ; 020C4F7C 0450a0e1
	mvn      r6, #0                   ; 020C4F80 0060e0e3
.loc_020C4F84:
	ldr      r0, [sl, #0x8c]          ; 020C4F84 8c009ae5
	lsl      ip, sb, #1               ; 020C4F88 89c0a0e1
	ldr      r1, [r0, #0x220]         ; 020C4F8C 201290e5
	lsl      r0, ip, #1               ; 020C4F90 8c00a0e1
	ldrsh    r0, [r1, r0]             ; 020C4F94 f00091e1
	cmp      r0, r6                   ; 020C4F98 060050e1
	beq      .loc_020C4FE8            ; 020C4F9C 1100000a
	cmp      r0, #5                   ; 020C4FA0 050050e3
	smulbblt r2, r0, r5               ; 020C4FA4 800562b1
	addlt    r2, r2, #0x14            ; 020C4FA8 142082b2
	subge    r2, r0, #5               ; 020C4FAC 052040a2
	mulge    r3, r2, r4               ; 020C4FB0 920403a0
	addge    r2, r3, #0x44            ; 020C4FB4 442083a2
	cmp      r0, #5                   ; 020C4FB8 050050e3
	add      r0, r1, ip, lsl #1       ; 020C4FBC 8c0081e0
	ldrsh    r0, [r0, #2]             ; 020C4FC0 f200d0e1
	lsl      r2, r2, #0x10            ; 020C4FC4 0228a0e1
	mov      r3, r8                   ; 020C4FC8 0830a0e1
	rsb      r0, r0, #0               ; 020C4FCC 000060e2
	str      r0, [sp]                 ; 020C4FD0 00008de5
	ldr      r0, [sl, #0x20]          ; 020C4FD4 20009ae5
	asr      r2, r2, #0x10            ; 020C4FD8 4228a0e1
	movge    r3, r7                   ; 020C4FDC 0730a0a1
	mov      r1, fp                   ; 020C4FE0 0b10a0e1
	bl       BattleNumberCreate       ; 020C4FE4 f43101eb
.loc_020C4FE8:
	add      r0, sb, #1               ; 020C4FE8 010089e2
	lsl      r0, r0, #0x10            ; 020C4FEC 0008a0e1
	asr      sb, r0, #0x10            ; 020C4FF0 4098a0e1
	cmp      sb, #5                   ; 020C4FF4 050059e3
	blt      .loc_020C4F84            ; 020C4FF8 e1ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C4FFC f88fbde8


MenuSub_020C5000::
; General logic (not yet identified)
; arm at 0x020C5000, 0x5F8 bytes
; calls: MenuSub_020FDBA4, ObjFlagsSet, PadGetPressed, PadGetRepeat, MenuSub_020CA4AC, TouchFindRectSmall, MsgWindowIsClosed, ObjFlagsClear ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C5000 f04f2de9
	sub      sp, sp, #0x1c            ; 020C5004 1cd04de2
	mov      sl, r0                   ; 020C5008 00a0a0e1
	ldr      r1, [sl, #0x8c]          ; 020C500C 8c109ae5
	mov      fp, #1                   ; 020C5010 01b0a0e3
	ldr      r0, [r1, #0x1d4]         ; 020C5014 d40191e5
	mov      r4, #0                   ; 020C5018 0040a0e3
	tst      r0, #0x200000            ; 020C501C 020610e3
	addne    sp, sp, #0x1c            ; 020C5020 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C5024 f08fbd18
	tst      r0, #0x10000000          ; 020C5028 010210e3
	addne    sp, sp, #0x1c            ; 020C502C 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C5030 f08fbd18
	add      r0, r1, #0x100           ; 020C5034 010c81e2
	ldrsh    r7, [r0, #0xe8]          ; 020C5038 f87ed0e1
	ldrsh    r8, [r0, #0xea]          ; 020C503C fa8ed0e1
	bl       MenuSub_020FDBA4         ; 020C5040 d7e200eb
	mov      r5, r0                   ; 020C5044 0050a0e1
	ldr      r0, [r5]                 ; 020C5048 000095e5
	tst      r0, #1                   ; 020C504C 010010e3
	beq      .loc_020C506C            ; 020C5050 0500000a
	ldr      r0, [sl, #0x8c]          ; 020C5054 8c009ae5
	mov      r1, #2                   ; 020C5058 0210a0e3
	ldr      r0, [r0, #0xa8]          ; 020C505C a80090e5
	bl       ObjFlagsSet              ; 020C5060 0700ffeb
	add      sp, sp, #0x1c            ; 020C5064 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C5068 f08fbde8
.loc_020C506C:
	bl       PadGetPressed            ; 020C506C d3d4feeb
	mov      r6, r0                   ; 020C5070 0060a0e1
	bl       PadGetRepeat             ; 020C5074 ddd4feeb
	mov      sb, r0                   ; 020C5078 0090a0e1
	mov      r0, r4                   ; 020C507C 0400a0e1
	bl       MenuSub_020CA4AC         ; 020C5080 091500eb
	mov      r1, r0                   ; 020C5084 0010a0e1
	mov      r0, r4                   ; 020C5088 0400a0e1
	mov      r2, #0xa                 ; 020C508C 0a20a0e3
	bl       TouchFindRectSmall       ; 020C5090 e2ceffeb
	mov      r0, r4                   ; 020C5094 0400a0e1
	bl       MenuSub_020CA4AC         ; 020C5098 031500eb
	mov      r1, r0                   ; 020C509C 0010a0e1
	mov      r2, #0xa                 ; 020C50A0 0a20a0e3
	mov      r0, fp                   ; 020C50A4 0b00a0e1
	bl       TouchFindRectSmall       ; 020C50A8 dcceffeb
	ldr      r2, [sl, #0x8c]          ; 020C50AC 8c209ae5
	ldr      r1, [r2, #0x1d4]         ; 020C50B0 d41192e5
	tst      r1, #1                   ; 020C50B4 010011e3
	beq      .loc_020C51C8            ; 020C50B8 4200000a
	mov      r5, #2                   ; 020C50BC 0250a0e3
	bl       MsgWindowIsClosed        ; 020C50C0 a856ffeb
	cmp      r0, #1                   ; 020C50C4 010050e3
	addne    sp, sp, #0x1c            ; 020C50C8 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C50CC f08fbd18
	ldr      r2, [sl, #0x8c]          ; 020C50D0 8c209ae5
	mov      r1, r5                   ; 020C50D4 0510a0e1
	ldr      r0, [r2, #0x1d4]         ; 020C50D8 d40192e5
	bic      r0, r0, #1               ; 020C50DC 0100c0e3
	str      r0, [r2, #0x1d4]         ; 020C50E0 d40182e5
	ldr      r0, [sl, #0x8c]          ; 020C50E4 8c009ae5
	ldr      r0, [r0, #0xa8]          ; 020C50E8 a80090e5
	bl       ObjFlagsClear            ; 020C50EC eefffeeb
	ldr      r1, [sl, #0x8c]          ; 020C50F0 8c109ae5
	ldr      r0, [r1, #0x1d0]         ; 020C50F4 d00191e5
	cmp      r0, #0                   ; 020C50F8 000050e3
	bne      .loc_020C5118            ; 020C50FC 0500001a
	bl       UiFadeOut                ; 020C5100 830c00eb
	ldr      r0, [sl, #0x8c]          ; 020C5104 8c009ae5
	mov      r1, #0x49                ; 020C5108 4910a0e3
	str      r1, [r0, #0x1d8]         ; 020C510C d81180e5
	add      sp, sp, #0x1c            ; 020C5110 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C5114 f08fbde8
.loc_020C5118:
	cmp      r0, #1                   ; 020C5118 010050e3
	addne    sp, sp, #0x1c            ; 020C511C 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C5120 f08fbd18
	ldr      r0, [r1, #0x1d4]         ; 020C5124 d40191e5
	rsb      r3, fp, #0x8000          ; 020C5128 02396be2
	orr      r0, r0, #4               ; 020C512C 040080e3
	str      r0, [r1, #0x1d4]         ; 020C5130 d40181e5
	ldr      r0, [sl, #0x8c]          ; 020C5134 8c009ae5
	mov      r6, #0x8000              ; 020C5138 0269a0e3
	add      r1, r0, #0x100           ; 020C513C 011c80e2
	ldrsh    r7, [r1, #0xe8]          ; 020C5140 f87ed1e1
	mov      r0, #0x80                ; 020C5144 8000a0e3
	mov      r2, #0x10                ; 020C5148 1020a0e3
	strh     r7, [r1, #0xec]          ; 020C514C bc7ec1e1
	ldr      r1, [sl, #0x8c]          ; 020C5150 8c109ae5
	add      r1, r1, #0x100           ; 020C5154 011c81e2
	ldrsh    r7, [r1, #0xea]          ; 020C5158 fa7ed1e1
	strh     r7, [r1, #0xee]          ; 020C515C be7ec1e1
	ldr      r1, [sl, #0x8c]          ; 020C5160 8c109ae5
	stm      sp, {r3, r6}             ; 020C5164 48008de8
	str      r4, [sp, #8]             ; 020C5168 08408de5
	add      r6, r1, #0x100           ; 020C516C 016c81e2
	ldrsh    r7, [r6, #0xea]          ; 020C5170 fa7ed6e1
	ldrsh    r8, [r6, #0xe8]          ; 020C5174 f88ed6e1
	ldr      r6, [sl, #0x2c]          ; 020C5178 2c609ae5
	add      r7, r7, r7, lsl #2       ; 020C517C 077187e0
	add      r7, r8, r7               ; 020C5180 077088e0
	add      r1, r1, r7, lsl #1       ; 020C5184 871081e0
	add      r1, r1, #0x200           ; 020C5188 021c81e2
	ldrsh    r1, [r1]                 ; 020C518C f010d1e1
	add      r1, r1, r6               ; 020C5190 061081e0
	lsl      r1, r1, #4               ; 020C5194 0112a0e1
	bl       PaletteFlashStart        ; 020C5198 4817ffeb
	ldr      r2, [sl, #0x8c]          ; 020C519C 8c209ae5
	mov      r1, r4                   ; 020C51A0 0410a0e1
	str      r0, [r2, #0x184]         ; 020C51A4 840182e5
	mov      r0, sl                   ; 020C51A8 0a00a0e1
	bl       MenuSub_020C3B4C         ; 020C51AC 66faffeb
	ldr      r0, [sl, #0x8c]          ; 020C51B0 8c009ae5
	mov      r1, r5                   ; 020C51B4 0510a0e1
	ldr      r0, [r0, #0xa8]          ; 020C51B8 a80090e5
	bl       ObjFlagsSet              ; 020C51BC b0fffeeb
	add      sp, sp, #0x1c            ; 020C51C0 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C51C4 f08fbde8
.loc_020C51C8:
	tst      r1, #0x400000            ; 020C51C8 010511e3
	mov      r4, #2                   ; 020C51CC 0240a0e3
	beq      .loc_020C5238            ; 020C51D0 1800000a
	bl       MsgWindowIsClosed        ; 020C51D4 6356ffeb
	cmp      r0, #1                   ; 020C51D8 010050e3
	addne    sp, sp, #0x1c            ; 020C51DC 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C51E0 f08fbd18
	ldr      r1, [sl, #0x8c]          ; 020C51E4 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020C51E8 d40191e5
	bic      r0, r0, #0x400000        ; 020C51EC 0105c0e3
	str      r0, [r1, #0x1d4]         ; 020C51F0 d40181e5
	ldr      r1, [sl, #0x8c]          ; 020C51F4 8c109ae5
	ldr      r0, [r1, #0x1d0]         ; 020C51F8 d00191e5
	cmp      r0, #0                   ; 020C51FC 000050e3
	bne      .loc_020C5224            ; 020C5200 0700001a
	ldr      r0, [r1, #0x1d4]         ; 020C5204 d40191e5
	add      sp, sp, #0x1c            ; 020C5208 1cd08de2
	orr      r0, r0, #0x200000        ; 020C520C 020680e3
	str      r0, [r1, #0x1d4]         ; 020C5210 d40181e5
	ldr      r0, [r5]                 ; 020C5214 000095e5
	orr      r0, r0, #1               ; 020C5218 010080e3
	str      r0, [r5]                 ; 020C521C 000085e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C5220 f08fbde8
.loc_020C5224:
	ldr      r0, [r1, #0xa8]          ; 020C5224 a80091e5
	mov      r1, r4                   ; 020C5228 0410a0e1
	bl       ObjFlagsClear            ; 020C522C 9efffeeb
	add      sp, sp, #0x1c            ; 020C5230 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C5234 f08fbde8
.loc_020C5238:
	add      r1, r2, #0x100           ; 020C5238 011c82e2
	ldrsh    r3, [r1, #0xea]          ; 020C523C fa3ed1e1
	mov      r1, #4                   ; 020C5240 0410a0e3
	cmp      r3, #1                   ; 020C5244 010053e3
	moveq    r1, r4                   ; 020C5248 0410a001
	tst      sb, #0x10                ; 020C524C 100019e3
	beq      .loc_020C527C            ; 020C5250 0900000a
	add      r2, r2, #0x100           ; 020C5254 012c82e2
	ldrsh    r3, [r2, #0xe8]          ; 020C5258 f83ed2e1
	add      r3, r3, #1               ; 020C525C 013083e2
	strh     r3, [r2, #0xe8]          ; 020C5260 b83ec2e1
	ldr      r2, [sl, #0x8c]          ; 020C5264 8c209ae5
	add      r2, r2, #0x100           ; 020C5268 012c82e2
	ldrsh    r3, [r2, #0xe8]          ; 020C526C f83ed2e1
	cmp      r3, r1                   ; 020C5270 010053e1
	strhge   r1, [r2, #0xe8]          ; 020C5274 b81ec2a1
	b        .loc_020C52AC            ; 020C5278 0b0000ea
.loc_020C527C:
	tst      sb, #0x20                ; 020C527C 200019e3
	mov      r3, #0                   ; 020C5280 0030a0e3
	beq      .loc_020C52AC            ; 020C5284 0800000a
	add      r1, r2, #0x100           ; 020C5288 011c82e2
	ldrsh    r2, [r1, #0xe8]          ; 020C528C f82ed1e1
	sub      r2, r2, #1               ; 020C5290 012042e2
	strh     r2, [r1, #0xe8]          ; 020C5294 b82ec1e1
	ldr      r1, [sl, #0x8c]          ; 020C5298 8c109ae5
	add      r1, r1, #0x100           ; 020C529C 011c81e2
	ldrsh    r2, [r1, #0xe8]          ; 020C52A0 f82ed1e1
	cmp      r2, #0                   ; 020C52A4 000052e3
	strhle   r3, [r1, #0xe8]          ; 020C52A8 b83ec1d1
.loc_020C52AC:
	tst      sb, #0x40                ; 020C52AC 400019e3
	mov      r2, #1                   ; 020C52B0 0120a0e3
	mov      r5, #0                   ; 020C52B4 0050a0e3
	beq      .loc_020C531C            ; 020C52B8 1700000a
	ldr      r1, [sl, #0x8c]          ; 020C52BC 8c109ae5
	add      r1, r1, #0x100           ; 020C52C0 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020C52C4 fa3ed1e1
	cmp      r3, #1                   ; 020C52C8 010053e3
	bne      .loc_020C52F0            ; 020C52CC 0700001a
	ldrsh    r3, [r1, #0xe8]          ; 020C52D0 f83ed1e1
	cmp      r3, #0                   ; 020C52D4 000053e3
	strhle   r2, [r1, #0xe8]          ; 020C52D8 b82ec1d1
	ble      .loc_020C52F0            ; 020C52DC 030000da
	cmp      r3, #2                   ; 020C52E0 020053e3
	movge    r2, #3                   ; 020C52E4 0320a0a3
	strhge   r2, [r1, #0xe8]          ; 020C52E8 b82ec1a1
	strhlt   r4, [r1, #0xe8]          ; 020C52EC b84ec1b1
.loc_020C52F0:
	ldr      r1, [sl, #0x8c]          ; 020C52F0 8c109ae5
	add      r1, r1, #0x100           ; 020C52F4 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020C52F8 fa2ed1e1
	sub      r2, r2, #1               ; 020C52FC 012042e2
	strh     r2, [r1, #0xea]          ; 020C5300 ba2ec1e1
	ldr      r1, [sl, #0x8c]          ; 020C5304 8c109ae5
	add      r1, r1, #0x100           ; 020C5308 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020C530C fa2ed1e1
	cmp      r2, #0                   ; 020C5310 000052e3
	strhle   r5, [r1, #0xea]          ; 020C5314 ba5ec1d1
	b        .loc_020C5380            ; 020C5318 180000ea
.loc_020C531C:
	tst      sb, #0x80                ; 020C531C 800019e3
	beq      .loc_020C5380            ; 020C5320 1600000a
	ldr      r1, [sl, #0x8c]          ; 020C5324 8c109ae5
	add      r1, r1, #0x100           ; 020C5328 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020C532C fa3ed1e1
	cmp      r3, #0                   ; 020C5330 000053e3
	bne      .loc_020C5358            ; 020C5334 0700001a
	ldrsh    sb, [r1, #0xe8]          ; 020C5338 f89ed1e1
	mov      r3, r2                   ; 020C533C 0230a0e1
	cmp      sb, #1                   ; 020C5340 010059e3
	strhle   r5, [r1, #0xe8]          ; 020C5344 b85ec1d1
	ble      .loc_020C5358            ; 020C5348 020000da
	cmp      sb, #3                   ; 020C534C 030059e3
	strhge   r4, [r1, #0xe8]          ; 020C5350 b84ec1a1
	strhlt   r3, [r1, #0xe8]          ; 020C5354 b83ec1b1
.loc_020C5358:
	ldr      r1, [sl, #0x8c]          ; 020C5358 8c109ae5
	add      r1, r1, #0x100           ; 020C535C 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020C5360 fa3ed1e1
	add      r3, r3, #1               ; 020C5364 013083e2
	strh     r3, [r1, #0xea]          ; 020C5368 ba3ec1e1
	ldr      r1, [sl, #0x8c]          ; 020C536C 8c109ae5
	add      r1, r1, #0x100           ; 020C5370 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020C5374 fa3ed1e1
	cmp      r3, #1                   ; 020C5378 010053e3
	strhge   r2, [r1, #0xea]          ; 020C537C ba2ec1a1
.loc_020C5380:
	cmp      r0, #0                   ; 020C5380 000050e3
	mov      r1, #1                   ; 020C5384 0110a0e3
	mov      r2, #0                   ; 020C5388 0020a0e3
	blt      .loc_020C53CC            ; 020C538C 0e0000ba
	cmp      r0, #4                   ; 020C5390 040050e3
	bgt      .loc_020C53CC            ; 020C5394 0c0000ca
	ldr      r3, [sl, #0x8c]          ; 020C5398 8c309ae5
	add      r3, r3, #0x100           ; 020C539C 013c83e2
	strh     r0, [r3, #0xe8]          ; 020C53A0 b80ec3e1
	ldr      r3, [sl, #0x8c]          ; 020C53A4 8c309ae5
	add      r3, r3, #0x100           ; 020C53A8 013c83e2
	strh     r2, [r3, #0xea]          ; 020C53AC ba2ec3e1
	ldr      r3, [sl, #0x8c]          ; 020C53B0 8c309ae5
	add      r3, r3, #0x100           ; 020C53B4 013c83e2
	ldrsh    sb, [r3, #0xe8]          ; 020C53B8 f89ed3e1
	cmp      r7, sb                   ; 020C53BC 090057e1
	ldrsheq  r3, [r3, #0xea]          ; 020C53C0 fa3ed301
	cmpeq    r8, r3                   ; 020C53C4 03005801
	moveq    r2, r1                   ; 020C53C8 0120a001
.loc_020C53CC:
	cmp      r0, #5                   ; 020C53CC 050050e3
	blt      .loc_020C5414            ; 020C53D0 0f0000ba
	cmp      r0, #7                   ; 020C53D4 070050e3
	bgt      .loc_020C5414            ; 020C53D8 0d0000ca
	ldr      r3, [sl, #0x8c]          ; 020C53DC 8c309ae5
	sub      sb, r0, #5               ; 020C53E0 059040e2
	add      r3, r3, #0x100           ; 020C53E4 013c83e2
	strh     sb, [r3, #0xe8]          ; 020C53E8 b89ec3e1
	ldr      r3, [sl, #0x8c]          ; 020C53EC 8c309ae5
	add      r3, r3, #0x100           ; 020C53F0 013c83e2
	strh     r1, [r3, #0xea]          ; 020C53F4 ba1ec3e1
	ldr      r3, [sl, #0x8c]          ; 020C53F8 8c309ae5
	add      r3, r3, #0x100           ; 020C53FC 013c83e2
	ldrsh    sb, [r3, #0xe8]          ; 020C5400 f89ed3e1
	cmp      r7, sb                   ; 020C5404 090057e1
	ldrsheq  r3, [r3, #0xea]          ; 020C5408 fa3ed301
	cmpeq    r8, r3                   ; 020C540C 03005801
	moveq    r2, r1                   ; 020C5410 0120a001
.loc_020C5414:
	ldr      r1, [sl, #0x8c]          ; 020C5414 8c109ae5
	ldr      r3, [r1, #0x1d4]         ; 020C5418 d43191e5
	tst      r3, #4                   ; 020C541C 040013e3
	beq      .loc_020C54B0            ; 020C5420 2200000a
	tst      r6, #1                   ; 020C5424 010016e3
	bne      .loc_020C5434            ; 020C5428 0100001a
	cmp      r2, #1                   ; 020C542C 010052e3
	bne      .loc_020C5440            ; 020C5430 0200001a
.loc_020C5434:
	mov      r0, sl                   ; 020C5434 0a00a0e1
	bl       MenuSub_020C37C4         ; 020C5438 e1f8ffeb
	b        .loc_020C5518            ; 020C543C 350000ea
.loc_020C5440:
	tst      r6, #2                   ; 020C5440 020016e3
	bne      .loc_020C5450            ; 020C5444 0100001a
	cmp      r0, #8                   ; 020C5448 080050e3
	bne      .loc_020C5518            ; 020C544C 3100001a
.loc_020C5450:
	ldr      r0, [r1, #0x1d4]         ; 020C5450 d40191e5
	bic      r0, r0, #4               ; 020C5454 0400c0e3
	str      r0, [r1, #0x1d4]         ; 020C5458 d40181e5
	ldr      r0, [sl, #0x8c]          ; 020C545C 8c009ae5
	mov      r1, r4                   ; 020C5460 0410a0e1
	ldr      r0, [r0, #0x94]          ; 020C5464 940090e5
	bl       ObjFlagsSet              ; 020C5468 05fffeeb
	ldr      r0, [sl, #0x8c]          ; 020C546C 8c009ae5
	mov      r1, r4                   ; 020C5470 0410a0e1
	ldr      r0, [r0, #0xa8]          ; 020C5474 a80090e5
	bl       ObjFlagsClear            ; 020C5478 0bfffeeb
	ldr      r0, [sl, #0x8c]          ; 020C547C 8c009ae5
	ldr      r0, [r0, #0x184]         ; 020C5480 840190e5
	cmp      r0, #0                   ; 020C5484 000050e3
	beq      .loc_020C5498            ; 020C5488 0200000a
	bl       PaletteAnimStop          ; 020C548C cb16ffeb
	ldr      r0, [sl, #0x8c]          ; 020C5490 8c009ae5
	str      r5, [r0, #0x184]         ; 020C5494 845180e5
.loc_020C5498:
	mov      r0, r4                   ; 020C5498 0400a0e1
	bl       SoundEffectPlay          ; 020C549C 4c1bffeb
	mov      r0, sl                   ; 020C54A0 0a00a0e1
	sub      r1, r4, #3               ; 020C54A4 031044e2
	bl       MenuSub_020C3B4C         ; 020C54A8 a7f9ffeb
	b        .loc_020C5518            ; 020C54AC 190000ea
.loc_020C54B0:
	tst      r6, #1                   ; 020C54B0 010016e3
	bne      .loc_020C54C0            ; 020C54B4 0100001a
	cmp      r2, #1                   ; 020C54B8 010052e3
	bne      .loc_020C5500            ; 020C54BC 0f00001a
.loc_020C54C0:
	add      r0, r1, #0x100           ; 020C54C0 010c81e2
	ldrsh    r2, [r0, #0xea]          ; 020C54C4 fa2ed0e1
	ldrsh    r3, [r0, #0xe8]          ; 020C54C8 f83ed0e1
	add      r0, r2, r2, lsl #2       ; 020C54CC 020182e0
	add      r0, r3, r0               ; 020C54D0 000083e0
	add      r0, r1, r0, lsl #1       ; 020C54D4 800081e0
	add      r0, r0, #0x100           ; 020C54D8 010c80e2
	ldrsh    r0, [r0, #0xf0]          ; 020C54DC f00fd0e1
	cmn      r0, #1                   ; 020C54E0 010070e3
	beq      .loc_020C54F4            ; 020C54E4 0200000a
	mov      r0, sl                   ; 020C54E8 0a00a0e1
	bl       MenuSub_020C55F8         ; 020C54EC 410000eb
	b        .loc_020C5518            ; 020C54F0 080000ea
.loc_020C54F4:
	mov      r0, #3                   ; 020C54F4 0300a0e3
	bl       MenuSub_020B8F60         ; 020C54F8 98ceffeb
	b        .loc_020C5518            ; 020C54FC 050000ea
.loc_020C5500:
	tst      r6, #0x400               ; 020C5500 010b16e3
	bne      .loc_020C5510            ; 020C5504 0100001a
	cmp      r0, #9                   ; 020C5508 090050e3
	bne      .loc_020C5518            ; 020C550C 0100001a
.loc_020C5510:
	mov      r0, sl                   ; 020C5510 0a00a0e1
	bl       MenuSub_020C56F8         ; 020C5514 770000eb
.loc_020C5518:
	ldr      r1, [sl, #0x8c]          ; 020C5518 8c109ae5
	mov      r5, #0                   ; 020C551C 0050a0e3
	add      r0, r1, #0x100           ; 020C5520 010c81e2
	ldrsh    r4, [r0, #0xe8]          ; 020C5524 f84ed0e1
	cmp      r7, r4                   ; 020C5528 040057e1
	ldrsheq  r0, [r0, #0xea]          ; 020C552C fa0ed001
	cmpeq    r8, r0                   ; 020C5530 00005801
	addeq    sp, sp, #0x1c            ; 020C5534 1cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C5538 f08fbd08
	add      r3, r1, #0x100           ; 020C553C 013c81e2
	ldrsh    r2, [r3, #0xea]          ; 020C5540 fa2ed3e1
	ldrsh    r0, [r3, #0xee]          ; 020C5544 fe0ed3e1
	ldr      r6, [sl, #0x1c]          ; 020C5548 1c609ae5
	add      r2, r2, r2, lsl #2       ; 020C554C 022182e0
	add      r2, r4, r2               ; 020C5550 022084e0
	lsl      r2, r2, #0x10            ; 020C5554 0228a0e1
	asr      r4, r2, #0x10            ; 020C5558 4248a0e1
	add      r1, r1, r4, lsl #1       ; 020C555C 841081e0
	add      r1, r1, #0x100           ; 020C5560 011c81e2
	ldrsh    sb, [r1, #0xf0]          ; 020C5564 f09fd1e1
	rsb      r1, r6, #1               ; 020C5568 011066e2
	lsl      r1, r1, #0x10            ; 020C556C 0118a0e1
	ldrsh    r3, [r3, #0xec]          ; 020C5570 fc3ed3e1
	ldr      r2, [sl, #0x44]          ; 020C5574 44209ae5
	add      r0, r0, r0, lsl #2       ; 020C5578 000180e0
	add      r0, r3, r0               ; 020C557C 000083e0
	lsl      r6, r0, #0x10            ; 020C5580 0068a0e1
	add      r0, sp, #0xc             ; 020C5584 0c008de2
	str      r5, [sp, #0xc]           ; 020C5588 0c508de5
	strh     sb, [sp, #0x14]          ; 020C558C b491cde1
	strh     sb, [r2]                 ; 020C5590 b090c2e1
	asr      fp, r1, #0x10            ; 020C5594 41b8a0e1
	sub      sb, sp, #0xc             ; 020C5598 0c904de2
	ldm      r0, {r0, r1, r2, r3}     ; 020C559C 0f0090e8
	stm      sb, {r0, r1, r2, r3}     ; 020C55A0 0f0089e8
	mov      r0, fp                   ; 020C55A4 0b00a0e1
	asr      r6, r6, #0x10            ; 020C55A8 4668a0e1
	ldm      sb, {r1, r2, r3}         ; 020C55AC 0e0099e8
	bl       Sub_020BBA54             ; 020C55B0 27d9ffeb
	add      r0, r8, r8, lsl #2       ; 020C55B4 080188e0
	add      r0, r7, r0               ; 020C55B8 000087e0
	lsl      r1, r0, #0x10            ; 020C55BC 0018a0e1
	mov      r0, sl                   ; 020C55C0 0a00a0e1
	mov      r2, r4                   ; 020C55C4 0420a0e1
	asr      r1, r1, #0x10            ; 020C55C8 4118a0e1
	bl       MenuSub_020C3568         ; 020C55CC e5f7ffeb
	mov      r0, sl                   ; 020C55D0 0a00a0e1
	bl       MenuSub_020C39C0         ; 020C55D4 f9f8ffeb
	mov      r0, sl                   ; 020C55D8 0a00a0e1
	mov      r1, r6                   ; 020C55DC 0610a0e1
	mov      r2, r4                   ; 020C55E0 0420a0e1
	bl       MenuSub_020C36C0         ; 020C55E4 35f8ffeb
	mov      r0, r5                   ; 020C55E8 0500a0e1
	bl       SoundEffectPlay          ; 020C55EC f81affeb
	add      sp, sp, #0x1c            ; 020C55F0 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C55F4 f08fbde8


MenuSub_020C55F8::
; Contains a loop
; arm at 0x020C55F8, 0x100 bytes
; calls: UiGetParty, Sub_020CA43C, UiMsgSlotGetString, Sub_020C651C, UiObjSetFlag2ByHandle, ObjFlagsSet
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020C55F8 f8412de9
	sub      sp, sp, #0x34            ; 020C55FC 34d04de2
	add      r4, sp, #0xc             ; 020C5600 0c408de2
	mov      r8, r0                   ; 020C5604 0080a0e1
	mov      r0, r4                   ; 020C5608 0400a0e1
	bl       UiGetParty               ; 020C560C 550b00eb
	ldr      r3, [r8, #0x8c]          ; 020C5610 8c3098e5
	add      r0, r3, #0x100           ; 020C5614 010c83e2
	ldrsh    r1, [r0, #0xea]          ; 020C5618 fa1ed0e1
	ldrsh    r2, [r0, #0xe8]          ; 020C561C f82ed0e1
	add      r0, r1, r1, lsl #2       ; 020C5620 010181e0
	add      r0, r2, r0               ; 020C5624 000082e0
	add      r0, r3, r0, lsl #1       ; 020C5628 800083e0
	add      r0, r0, #0x100           ; 020C562C 010c80e2
	ldrsh    r0, [r0, #0xf0]          ; 020C5630 f00fd0e1
	cmn      r0, #1                   ; 020C5634 010070e3
	addeq    sp, sp, #0x34            ; 020C5638 34d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020C563C f881bd08
	ldr      r7, [r4, r0, lsl #2]     ; 020C5640 007194e7
	mov      r6, #0                   ; 020C5644 0060a0e3
	mov      r5, #1                   ; 020C5648 0150a0e3
	add      r4, sp, #0x24            ; 020C564C 24408de2
.loc_020C5650:
	add      r0, r6, #0xe             ; 020C5650 0e0086e2
	lsl      r0, r0, #1               ; 020C5654 8000a0e1
	bl       Sub_020CA43C             ; 020C5658 771300eb
	mov      r2, r0                   ; 020C565C 0020a0e1
	mov      r0, r8                   ; 020C5660 0800a0e1
	mov      r1, r5                   ; 020C5664 0510a0e1
	bl       UiMsgSlotGetString       ; 020C5668 b50a00eb
	add      r1, r6, #1               ; 020C566C 011086e2
	add      r2, r4, r6, lsl #2       ; 020C5670 062184e0
	lsl      r1, r1, #0x10            ; 020C5674 0118a0e1
	asr      r6, r1, #0x10            ; 020C5678 4168a0e1
	str      r0, [r2, #4]             ; 020C567C 040082e5
	cmp      r6, #3                   ; 020C5680 030056e3
	blt      .loc_020C5650            ; 020C5684 f1ffffba
	add      r0, r7, #0xe             ; 020C5688 0e0087e2
	str      r0, [sp, #0x24]          ; 020C568C 24008de5
	mov      r0, #0x10000             ; 020C5690 0108a0e3
	str      r0, [sp]                 ; 020C5694 00008de5
	mov      r4, #0                   ; 020C5698 0040a0e3
	str      r4, [sp, #4]             ; 020C569C 04408de5
	ldr      r0, [r8, #0x8c]          ; 020C56A0 8c0098e5
	add      r3, sp, #0x28            ; 020C56A4 28308de2
	ldr      r1, [r0, #0x90]          ; 020C56A8 901090e5
	mov      r0, r8                   ; 020C56AC 0800a0e1
	str      r1, [sp, #8]             ; 020C56B0 08108de5
	ldr      r2, [sp, #0x24]          ; 020C56B4 24209de5
	mov      r1, #3                   ; 020C56B8 0310a0e3
	bl       Sub_020C651C             ; 020C56BC 960300eb
	ldr      r2, [r8, #0x8c]          ; 020C56C0 8c2098e5
	mov      r0, r4                   ; 020C56C4 0400a0e1
	ldr      r1, [r2, #0x1d4]         ; 020C56C8 d41192e5
	orr      r1, r1, #1               ; 020C56CC 011081e3
	str      r1, [r2, #0x1d4]         ; 020C56D0 d41182e5
	ldr      r1, [r8, #0x8c]          ; 020C56D4 8c1098e5
	ldr      r1, [r1, #0x90]          ; 020C56D8 901091e5
	bl       UiObjSetFlag2ByHandle    ; 020C56DC df0300eb
	ldr      r0, [r8, #0x8c]          ; 020C56E0 8c0098e5
	mov      r1, #2                   ; 020C56E4 0210a0e3
	ldr      r0, [r0, #0xa8]          ; 020C56E8 a80090e5
	bl       ObjFlagsSet              ; 020C56EC 64fefeeb
	add      sp, sp, #0x34            ; 020C56F0 34d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020C56F4 f881bde8


MenuSub_020C56F8::
; General logic (not yet identified)
; arm at 0x020C56F8, 0x90 bytes
; calls: MenuSub_020C65D0, UiObjSetFlag2ByHandle, ObjFlagsSet
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020C56F8 70402de9
	sub      sp, sp, #0x18            ; 020C56FC 18d04de2
	mov      r4, r0                   ; 020C5700 0040a0e1
	mov      r0, #0x4c                ; 020C5704 4c00a0e3
	bl       #0x226ae7c               ; 020C5708 db9506eb
	str      r0, [sp, #8]             ; 020C570C 08008de5
	mov      r0, #0x4d                ; 020C5710 4d00a0e3
	bl       #0x226ae7c               ; 020C5714 d89506eb
	str      r0, [sp, #0xc]           ; 020C5718 0c008de5
	mov      r0, #0x4e                ; 020C571C 4e00a0e3
	bl       #0x226ae7c               ; 020C5720 d59506eb
	str      r0, [sp, #0x10]          ; 020C5724 10008de5
	mov      r0, #1                   ; 020C5728 0100a0e3
	str      r0, [sp]                 ; 020C572C 00008de5
	mov      r6, #0                   ; 020C5730 0060a0e3
	str      r6, [sp, #4]             ; 020C5734 04608de5
	mov      r5, #2                   ; 020C5738 0250a0e3
	ldr      r2, [sp, #8]             ; 020C573C 08209de5
	mov      r0, r4                   ; 020C5740 0400a0e1
	mov      r1, r5                   ; 020C5744 0510a0e1
	add      r3, sp, #0xc             ; 020C5748 0c308de2
	bl       MenuSub_020C65D0         ; 020C574C 9f0300eb
	ldr      r2, [r4, #0x8c]          ; 020C5750 8c2094e5
	mov      r0, r6                   ; 020C5754 0600a0e1
	ldr      r1, [r2, #0x1d4]         ; 020C5758 d41192e5
	orr      r1, r1, #0x400000        ; 020C575C 011581e3
	str      r1, [r2, #0x1d4]         ; 020C5760 d41182e5
	ldr      r1, [r4, #0x8c]          ; 020C5764 8c1094e5
	ldr      r1, [r1, #0x90]          ; 020C5768 901091e5
	bl       UiObjSetFlag2ByHandle    ; 020C576C bb0300eb
	ldr      r0, [r4, #0x8c]          ; 020C5770 8c0094e5
	mov      r1, r5                   ; 020C5774 0510a0e1
	ldr      r0, [r0, #0xa8]          ; 020C5778 a80090e5
	bl       ObjFlagsSet              ; 020C577C 40fefeeb
	add      sp, sp, #0x18            ; 020C5780 18d08de2
	pop      {r4, r5, r6, pc}         ; 020C5784 7080bde8


MenuMainStatusStart::
; Contains a loop
; arm at 0x020C5788, 0x20C bytes
; calls: MenuSub_020CA35C, UiBackgroundLoad, MenuSub_020CA3B8, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020CA3A8, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020C5788 70402de9
	sub      sp, sp, #8               ; 020C578C 08d04de2
	mov      r5, #0                   ; 020C5790 0050a0e3
	mov      r6, r0                   ; 020C5794 0060a0e1
	mov      r0, r5                   ; 020C5798 0500a0e1
	bl       MenuSub_020CA35C         ; 020C579C ee1200eb
	mov      r4, #1                   ; 020C57A0 0140a0e3
	mov      r1, r0                   ; 020C57A4 0010a0e1
	mov      r0, r6                   ; 020C57A8 0600a0e1
	mov      r2, r4                   ; 020C57AC 0420a0e1
	bl       UiBackgroundLoad         ; 020C57B0 a60900eb
	mov      r0, r4                   ; 020C57B4 0400a0e1
	bl       MenuSub_020CA3B8         ; 020C57B8 fe1200eb
	sub      r1, r4, #2               ; 020C57BC 021044e2
	str      r1, [sp]                 ; 020C57C0 00108de5
	str      r1, [sp, #4]             ; 020C57C4 04108de5
	ldr      r1, [r6, #0x20]          ; 020C57C8 201096e5
	ldr      r2, [r6, #0x24]          ; 020C57CC 242096e5
	lsl      r1, r1, #0x10            ; 020C57D0 0118a0e1
	asr      r1, r1, #0x10            ; 020C57D4 4118a0e1
	lsl      r2, r2, #0x10            ; 020C57D8 0228a0e1
	asr      r2, r2, #0x10            ; 020C57DC 4228a0e1
	ldr      r3, [r6, #0x28]          ; 020C57E0 283096e5
	lsl      r3, r3, #0x10            ; 020C57E4 0338a0e1
	asr      r3, r3, #0x10            ; 020C57E8 4338a0e1
	bl       ResourceLoadFromTemplate ; 020C57EC 0ecaffeb
	mov      r0, #3                   ; 020C57F0 0300a0e3
	bl       ResourceRefAcquire       ; 020C57F4 4c0dffeb
	mov      r0, r5                   ; 020C57F8 0500a0e1
	bl       ResourceRefAcquire       ; 020C57FC 4a0dffeb
	mov      r0, r4                   ; 020C5800 0400a0e1
	bl       ResourceRefAcquire       ; 020C5804 480dffeb
.loc_020C5808:
	add      r0, r5, #1               ; 020C5808 010085e2
	bl       MenuSub_020CA3A8         ; 020C580C e51200eb
	ldr      r2, [r6, #0x28]          ; 020C5810 282096e5
	mov      r1, r0                   ; 020C5814 0010a0e1
	lsl      r0, r2, #0x10            ; 020C5818 0208a0e1
	asr      r0, r0, #0x10            ; 020C581C 4008a0e1
	str      r0, [sp]                 ; 020C5820 00008de5
	ldr      r0, [r6, #0x24]          ; 020C5824 240096e5
	ldr      r4, [r6, #0x8c]          ; 020C5828 8c4096e5
	ldr      r2, [r6, #0x20]          ; 020C582C 202096e5
	sub      r0, r0, #1               ; 020C5830 010040e2
	lsl      r2, r2, #0x10            ; 020C5834 0228a0e1
	lsl      r3, r0, #0x10            ; 020C5838 0038a0e1
	ldr      r0, [r4, r5, lsl #2]     ; 020C583C 050194e7
	asr      r2, r2, #0x10            ; 020C5840 4228a0e1
	asr      r3, r3, #0x10            ; 020C5844 4338a0e1
	bl       CanvasCreateFromTemplate ; 020C5848 b4caffeb
	ldr      r0, [r6, #0x8c]          ; 020C584C 8c0096e5
	ldr      r0, [r0, r5, lsl #2]     ; 020C5850 050190e7
	bl       CanvasClear              ; 020C5854 9d0effeb
	add      r0, r5, #1               ; 020C5858 010085e2
	lsl      r0, r0, #0x10            ; 020C585C 0008a0e1
	asr      r5, r0, #0x10            ; 020C5860 4058a0e1
	cmp      r5, #9                   ; 020C5864 090055e3
	blt      .loc_020C5808            ; 020C5868 e6ffffba
	mov      r5, #0                   ; 020C586C 0050a0e3
	mov      r0, r6                   ; 020C5870 0600a0e1
	mov      r1, r5                   ; 020C5874 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020C5878 b30400eb
	mov      r0, #7                   ; 020C587C 0700a0e3
	bl       MenuSub_020CA370         ; 020C5880 ba1200eb
	mov      r1, r0                   ; 020C5884 0010a0e1
	mov      r0, r6                   ; 020C5888 0600a0e1
	mov      r2, #0xd                 ; 020C588C 0d20a0e3
	bl       UiCreateObjects          ; 020C5890 220500eb
	mvn      r4, #0                   ; 020C5894 0040e0e3
.loc_020C5898:
	mov      r0, r5                   ; 020C5898 0500a0e1
	bl       MenuSub_020CA3CC         ; 020C589C ca1200eb
	str      r4, [sp]                 ; 020C58A0 00408de5
	ldr      r1, [r6, #0x20]          ; 020C58A4 201096e5
	ldr      r2, [r6, #0x2c]          ; 020C58A8 2c2096e5
	lsl      r1, r1, #0x10            ; 020C58AC 0118a0e1
	lsl      r2, r2, #0x10            ; 020C58B0 0228a0e1
	mov      r3, r4                   ; 020C58B4 0430a0e1
	asr      r1, r1, #0x10            ; 020C58B8 4118a0e1
	asr      r2, r2, #0x10            ; 020C58BC 4228a0e1
	bl       MenuSub_020B8DA8         ; 020C58C0 38cdffeb
	add      r1, r5, #1               ; 020C58C4 011085e2
	ldr      r2, [r6, #0x8c]          ; 020C58C8 8c2096e5
	lsl      r1, r1, #0x10            ; 020C58CC 0118a0e1
	add      r2, r2, r5, lsl #2       ; 020C58D0 052182e0
	asr      r5, r1, #0x10            ; 020C58D4 4158a0e1
	str      r0, [r2, #0xf4]          ; 020C58D8 f40082e5
	cmp      r5, #9                   ; 020C58DC 090055e3
	blt      .loc_020C5898            ; 020C58E0 ecffffba
	mov      r5, #0                   ; 020C58E4 0050a0e3
	mov      r4, r5                   ; 020C58E8 0540a0e1
.loc_020C58EC:
	mov      r0, r5                   ; 020C58EC 0500a0e1
	bl       MenuSub_020CA3E0         ; 020C58F0 ba1200eb
	ldr      r1, [r6, #0x20]          ; 020C58F4 201096e5
	ldr      r2, [r6, #0x2c]          ; 020C58F8 2c2096e5
	lsl      r1, r1, #0x10            ; 020C58FC 0118a0e1
	lsl      r2, r2, #0x10            ; 020C5900 0228a0e1
	mov      r3, r4                   ; 020C5904 0430a0e1
	asr      r1, r1, #0x10            ; 020C5908 4118a0e1
	asr      r2, r2, #0x10            ; 020C590C 4228a0e1
	bl       MenuSub_020B8E74         ; 020C5910 57cdffeb
	add      r1, r5, #1               ; 020C5914 011085e2
	ldr      r2, [r6, #0x8c]          ; 020C5918 8c2096e5
	lsl      r1, r1, #0x10            ; 020C591C 0118a0e1
	add      r2, r2, r5, lsl #2       ; 020C5920 052182e0
	asr      r5, r1, #0x10            ; 020C5924 4158a0e1
	str      r0, [r2, #0x124]         ; 020C5928 240182e5
	cmp      r5, #6                   ; 020C592C 060055e3
	blt      .loc_020C58EC            ; 020C5930 edffffba
.loc_020C5934:
	mov      r0, r6                   ; 020C5934 0600a0e1
	mov      r1, r4                   ; 020C5938 0410a0e1
	bl       MenuSub_020C5A5C         ; 020C593C 460000eb
	add      r0, r4, #1               ; 020C5940 010084e2
	lsl      r0, r0, #0x10            ; 020C5944 0008a0e1
	asr      r4, r0, #0x10            ; 020C5948 4048a0e1
	cmp      r4, #3                   ; 020C594C 030054e3
	blt      .loc_020C5934            ; 020C5950 f7ffffba
	mov      r4, #0                   ; 020C5954 0040a0e3
.loc_020C5958:
	add      r0, r4, #3               ; 020C5958 030084e2
	lsl      r1, r0, #0x10            ; 020C595C 0018a0e1
	mov      r0, r6                   ; 020C5960 0600a0e1
	asr      r1, r1, #0x10            ; 020C5964 4118a0e1
	bl       MenuSub_020C5C80         ; 020C5968 c40000eb
	add      r0, r4, #1               ; 020C596C 010084e2
	lsl      r0, r0, #0x10            ; 020C5970 0008a0e1
	asr      r4, r0, #0x10            ; 020C5974 4048a0e1
	cmp      r4, #3                   ; 020C5978 030054e3
	blt      .loc_020C5958            ; 020C597C f5ffffba
	bl       Format_020B38FC          ; 020C5980 ddb7ffeb
	mov      r0, r6                   ; 020C5984 0600a0e1
	bl       MenuSub_020C5DBC         ; 020C5988 0b0100eb
	add      sp, sp, #8               ; 020C598C 08d08de2
	pop      {r4, r5, r6, pc}         ; 020C5990 7080bde8


MenuMainStatusUpdate::
; Thunk/veneer: forwards control to another routine
; arm at 0x020C5994, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020C5994 00c09fe5
	bx       ip                       ; 020C5998 1cff2fe1
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020C599C


MenuMainStatusEnd::
; Contains a loop
; arm at 0x020C59A0, 0xBC bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, MenuSub_020B8E68, MenuSub_020B8F48, UiBackgroundFree, Sub_020B3940
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020C59A0 70402de9
	bl       TaskGetCurrent           ; 020C59A4 e5cdfeeb
	mov      r4, r0                   ; 020C59A8 0040a0e1
	mov      r5, #0                   ; 020C59AC 0050a0e3
.loc_020C59B0:
	ldr      r0, [r4, #0x8c]          ; 020C59B0 8c0094e5
	ldr      r0, [r0, r5, lsl #2]     ; 020C59B4 050190e7
	bl       CanvasFree               ; 020C59B8 52caffeb
	add      r0, r5, #1               ; 020C59BC 010085e2
	lsl      r0, r0, #0x10            ; 020C59C0 0008a0e1
	asr      r5, r0, #0x10            ; 020C59C4 4058a0e1
	cmp      r5, #9                   ; 020C59C8 090055e3
	blt      .loc_020C59B0            ; 020C59CC f7ffffba
	mov      r0, #3                   ; 020C59D0 0300a0e3
	bl       ResourceRefRelease       ; 020C59D4 f20cffeb
	mov      r6, #0                   ; 020C59D8 0060a0e3
	mov      r0, r6                   ; 020C59DC 0600a0e1
	bl       ResourceRefRelease       ; 020C59E0 ef0cffeb
	mov      r5, #1                   ; 020C59E4 0150a0e3
	mov      r0, r5                   ; 020C59E8 0500a0e1
	bl       ResourceRefRelease       ; 020C59EC ec0cffeb
	mov      r0, r4                   ; 020C59F0 0400a0e1
	mov      r1, r5                   ; 020C59F4 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020C59F8 530400eb
.loc_020C59FC:
	ldr      r0, [r4, #0x8c]          ; 020C59FC 8c0094e5
	add      r0, r0, r6, lsl #2       ; 020C5A00 060180e0
	ldr      r0, [r0, #0xf4]          ; 020C5A04 f40090e5
	bl       MenuSub_020B8E68         ; 020C5A08 16cdffeb
	add      r0, r6, #1               ; 020C5A0C 010086e2
	lsl      r0, r0, #0x10            ; 020C5A10 0008a0e1
	asr      r6, r0, #0x10            ; 020C5A14 4068a0e1
	cmp      r6, #9                   ; 020C5A18 090056e3
	blt      .loc_020C59FC            ; 020C5A1C f6ffffba
	mov      r5, #0                   ; 020C5A20 0050a0e3
.loc_020C5A24:
	ldr      r0, [r4, #0x8c]          ; 020C5A24 8c0094e5
	add      r0, r0, r5, lsl #2       ; 020C5A28 050180e0
	ldr      r0, [r0, #0x124]         ; 020C5A2C 240190e5
	bl       MenuSub_020B8F48         ; 020C5A30 44cdffeb
	add      r0, r5, #1               ; 020C5A34 010085e2
	lsl      r0, r0, #0x10            ; 020C5A38 0008a0e1
	asr      r5, r0, #0x10            ; 020C5A3C 4058a0e1
	cmp      r5, #6                   ; 020C5A40 060055e3
	blt      .loc_020C5A24            ; 020C5A44 f6ffffba
	mov      r0, r4                   ; 020C5A48 0400a0e1
	mov      r1, #1                   ; 020C5A4C 0110a0e3
	bl       UiBackgroundFree         ; 020C5A50 290900eb
	bl       Sub_020B3940             ; 020C5A54 b9b7ffeb
	pop      {r4, r5, r6, pc}         ; 020C5A58 7080bde8


MenuSub_020C5A5C::
; General logic (not yet identified)
; arm at 0x020C5A5C, 0x224 bytes
; calls: ObjFlagsSet, Sub_020B8E2C, CanvasClear, CanvasDrawText, CanvasUpload, Sprintf, Sub_020B8F10, ObjDestroy ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020C5A5C f0432de9
	sub      sp, sp, #0x2c            ; 020C5A60 2cd04de2
	mov      r5, r0                   ; 020C5A64 0050a0e1
	mov      r4, r1                   ; 020C5A68 0140a0e1
	add      r0, r5, r4, lsl #2       ; 020C5A6C 040185e0
	ldr      r7, [r0, #0x74]          ; 020C5A70 747090e5
	ldr      r0, [r5, #0x8c]          ; 020C5A74 8c0095e5
	cmp      r7, #0                   ; 020C5A78 000057e3
	bne      .loc_020C5B08            ; 020C5A7C 2100001a
	add      r0, r0, r4, lsl #2       ; 020C5A80 040180e0
	mov      r6, #2                   ; 020C5A84 0260a0e3
	ldr      r0, [r0, #0x28]          ; 020C5A88 280090e5
	mov      r1, r6                   ; 020C5A8C 0610a0e1
	bl       ObjFlagsSet              ; 020C5A90 7bfdfeeb
	ldr      r1, [r5, #0x8c]          ; 020C5A94 8c1095e5
	add      r0, r4, #3               ; 020C5A98 030084e2
	add      r0, r1, r0, lsl #2       ; 020C5A9C 000181e0
	ldr      r0, [r0, #0x28]          ; 020C5AA0 280090e5
	mov      r1, r6                   ; 020C5AA4 0610a0e1
	bl       ObjFlagsSet              ; 020C5AA8 75fdfeeb
	ldr      r1, [r5, #0x8c]          ; 020C5AAC 8c1095e5
	add      r0, r4, #6               ; 020C5AB0 060084e2
	add      r0, r1, r0, lsl #2       ; 020C5AB4 000181e0
	ldr      r0, [r0, #0x28]          ; 020C5AB8 280090e5
	mov      r1, r6                   ; 020C5ABC 0610a0e1
	bl       ObjFlagsSet              ; 020C5AC0 6ffdfeeb
	mov      r6, #0                   ; 020C5AC4 0060a0e3
	ldr      r0, [r5, #0x8c]          ; 020C5AC8 8c0095e5
	lsl      r4, r4, #1               ; 020C5ACC 8440a0e1
	add      r0, r0, r4, lsl #2       ; 020C5AD0 040180e0
	ldr      r0, [r0, #0xf4]          ; 020C5AD4 f40090e5
	mov      r1, r6                   ; 020C5AD8 0610a0e1
	mov      r2, r6                   ; 020C5ADC 0620a0e1
	bl       Sub_020B8E2C             ; 020C5AE0 d1ccffeb
	ldr      r1, [r5, #0x8c]          ; 020C5AE4 8c1095e5
	add      r0, r4, #1               ; 020C5AE8 010084e2
	add      r0, r1, r0, lsl #2       ; 020C5AEC 000181e0
	ldr      r0, [r0, #0xf4]          ; 020C5AF0 f40090e5
	mov      r1, r6                   ; 020C5AF4 0610a0e1
	mov      r2, r6                   ; 020C5AF8 0620a0e1
	bl       Sub_020B8E2C             ; 020C5AFC caccffeb
	add      sp, sp, #0x2c            ; 020C5B00 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020C5B04 f083bde8
.loc_020C5B08:
	ldr      r0, [r0, r4, lsl #2]     ; 020C5B08 040190e7
	bl       CanvasClear              ; 020C5B0C ef0dffeb
	ldr      r0, [r5, #0x8c]          ; 020C5B10 8c0095e5
	mov      sb, #0                   ; 020C5B14 0090a0e3
	ldr      r8, [r0, r4, lsl #2]     ; 020C5B18 048190e7
	mvn      r6, #0                   ; 020C5B1C 0060e0e3
	str      r6, [sp]                 ; 020C5B20 00608de5
	add      r1, r7, #0xe             ; 020C5B24 0e1087e2
	str      r1, [sp, #4]             ; 020C5B28 04108de5
	mov      r2, sb                   ; 020C5B2C 0920a0e1
	mov      r0, r8                   ; 020C5B30 0800a0e1
	mov      r3, sb                   ; 020C5B34 0930a0e1
	mov      r1, #4                   ; 020C5B38 0410a0e3
	bl       CanvasDrawText           ; 020C5B3C ce0dffeb
	mov      r0, r8                   ; 020C5B40 0800a0e1
	bl       CanvasUpload             ; 020C5B44 d60dffeb
	add      r8, sp, #8               ; 020C5B48 08808de2
	ldrsb    r2, [r7, #0x3c]          ; 020C5B4C dc23d7e1
	; ptr 0x0215AAD4
	ldr      r1, [pc, #0x124]         ; 020C5B50 24119fe5
	mov      r0, r8                   ; 020C5B54 0800a0e1
	bl       Sprintf                  ; 020C5B58 1363fdeb
	ldr      r1, [r5, #0x8c]          ; 020C5B5C 8c1095e5
	add      r0, r4, #5               ; 020C5B60 050084e2
	mov      r3, sb                   ; 020C5B64 0930a0e1
	ldr      sb, [r1, r0, lsl #2]     ; 020C5B68 009191e7
	mov      r1, #2                   ; 020C5B6C 0210a0e3
	stm      sp, {r6, r8}             ; 020C5B70 40018de8
	mov      r0, sb                   ; 020C5B74 0900a0e1
	mov      r2, #8                   ; 020C5B78 0820a0e3
	bl       CanvasDrawText           ; 020C5B7C be0dffeb
	mov      r0, sb                   ; 020C5B80 0900a0e1
	bl       CanvasUpload             ; 020C5B84 c60dffeb
	ldr      r0, [r5, #0x8c]          ; 020C5B88 8c0095e5
	lsl      r8, r4, #1               ; 020C5B8C 8480a0e1
	add      r0, r0, r8, lsl #2       ; 020C5B90 080180e0
	ldrsh    r1, [r7, #0x28]          ; 020C5B94 f812d7e1
	ldrsh    r2, [r7, #0x2a]          ; 020C5B98 fa22d7e1
	ldr      r0, [r0, #0x124]         ; 020C5B9C 240190e5
	bl       Sub_020B8F10             ; 020C5BA0 daccffeb
	ldr      r0, [r5, #0x8c]          ; 020C5BA4 8c0095e5
	add      sb, r8, #1               ; 020C5BA8 019088e2
	add      r0, r0, sb, lsl #2       ; 020C5BAC 090180e0
	ldrsh    r1, [r7, #0x2c]          ; 020C5BB0 fc12d7e1
	ldrsh    r2, [r7, #0x2e]          ; 020C5BB4 fe22d7e1
	ldr      r0, [r0, #0x124]         ; 020C5BB8 240190e5
	bl       Sub_020B8F10             ; 020C5BBC d3ccffeb
	ldr      r0, [r5, #0x8c]          ; 020C5BC0 8c0095e5
	ldrsh    r1, [r7, #0x28]          ; 020C5BC4 f812d7e1
	add      r0, r0, r8, lsl #2       ; 020C5BC8 080180e0
	ldrsh    r2, [r7, #0x2a]          ; 020C5BCC fa22d7e1
	ldr      r0, [r0, #0xf4]          ; 020C5BD0 f40090e5
	bl       Sub_020B8E2C             ; 020C5BD4 94ccffeb
	ldr      r0, [r5, #0x8c]          ; 020C5BD8 8c0095e5
	ldrsh    r1, [r7, #0x2c]          ; 020C5BDC fc12d7e1
	add      r0, r0, sb, lsl #2       ; 020C5BE0 090180e0
	ldrsh    r2, [r7, #0x2e]          ; 020C5BE4 fe22d7e1
	ldr      r0, [r0, #0xf4]          ; 020C5BE8 f40090e5
	bl       Sub_020B8E2C             ; 020C5BEC 8eccffeb
	ldr      r0, [r5, #0x8c]          ; 020C5BF0 8c0095e5
	add      r0, r0, r4, lsl #2       ; 020C5BF4 040180e0
	ldr      r0, [r0, #0x28]          ; 020C5BF8 280090e5
	bl       ObjDestroy               ; 020C5BFC 68fcfeeb
	ldrsh    r0, [r7, #0xc]           ; 020C5C00 fc00d7e1
	bl       SpeciesGetInfo           ; 020C5C04 f39affeb
	mov      r7, r0                   ; 020C5C08 0070a0e1
	ldr      r0, [r7, #4]             ; 020C5C0C 040097e5
	ldrsh    r8, [r0, #4]             ; 020C5C10 f480d0e1
	cmp      r8, r6                   ; 020C5C14 060058e1
	beq      .loc_020C5C48            ; 020C5C18 0a00000a
	add      r0, r4, #7               ; 020C5C1C 070084e2
	bl       MenuSub_020CA370         ; 020C5C20 d21100eb
	ldr      r1, [r5, #0x20]          ; 020C5C24 201095e5
	mov      r2, r6                   ; 020C5C28 0620a0e1
	lsl      r1, r1, #0x10            ; 020C5C2C 0118a0e1
	mov      r3, r8                   ; 020C5C30 0830a0e1
	asr      r1, r1, #0x10            ; 020C5C34 4118a0e1
	bl       ObjCreateFromTemplate    ; 020C5C38 0bc9ffeb
	ldr      r1, [r5, #0x8c]          ; 020C5C3C 8c1095e5
	add      r1, r1, r4, lsl #2       ; 020C5C40 041181e0
	str      r0, [r1, #0x28]          ; 020C5C44 280081e5
.loc_020C5C48:
	ldr      r0, [r7]                 ; 020C5C48 000097e5
	add      r2, sp, #0x10            ; 020C5C4C 10208de2
	ldrsb    r1, [r0, #3]             ; 020C5C50 d310d0e1
	mov      r0, #0                   ; 020C5C54 0000a0e3
	bl       Sub_020C6E30             ; 020C5C58 740400eb
	ldr      r1, [r5, #0x8c]          ; 020C5C5C 8c1095e5
	add      r0, r4, #3               ; 020C5C60 030084e2
	add      r0, r1, r0, lsl #2       ; 020C5C64 000181e0
	ldrsh    r1, [sp, #0x10]          ; 020C5C68 f011dde1
	ldr      r0, [r0, #0x28]          ; 020C5C6C 280090e5
	bl       ObjSetAnim               ; 020C5C70 a2fcfeeb
	add      sp, sp, #0x2c            ; 020C5C74 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020C5C78 f083bde8
	.word    0x0215AAD4          ; 020C5C7C


MenuSub_020C5C80::
; Uses multiply instructions
; arm at 0x020C5C80, 0x13C bytes
; calls: ObjFlagsSet, Sub_020B8E2C, MenuSub_020CA380, CanvasDrawText, CanvasUpload, Sprintf
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C5C80 f84f2de9
	sub      sp, sp, #0x10            ; 020C5C84 10d04de2
	mov      r6, r0                   ; 020C5C88 0060a0e1
	mov      r5, r1                   ; 020C5C8C 0150a0e1
	add      r0, r6, r5, lsl #2       ; 020C5C90 050186e0
	ldr      sl, [r0, #0x74]          ; 020C5C94 74a090e5
	cmp      sl, #0                   ; 020C5C98 00005ae3
	bne      .loc_020C5CDC            ; 020C5C9C 0e00001a
	ldr      r1, [r6, #0x8c]          ; 020C5CA0 8c1096e5
	add      r0, r5, #6               ; 020C5CA4 060085e2
	add      r0, r1, r0, lsl #2       ; 020C5CA8 000181e0
	ldr      r0, [r0, #0x28]          ; 020C5CAC 280090e5
	mov      r1, #2                   ; 020C5CB0 0210a0e3
	bl       ObjFlagsSet              ; 020C5CB4 f2fcfeeb
	ldr      r2, [r6, #0x8c]          ; 020C5CB8 8c2096e5
	add      r0, r5, #3               ; 020C5CBC 030085e2
	add      r0, r2, r0, lsl #2       ; 020C5CC0 000182e0
	mov      r1, #0                   ; 020C5CC4 0010a0e3
	ldr      r0, [r0, #0xf4]          ; 020C5CC8 f40090e5
	mov      r2, r1                   ; 020C5CCC 0120a0e1
	bl       Sub_020B8E2C             ; 020C5CD0 55ccffeb
	add      sp, sp, #0x10            ; 020C5CD4 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C5CD8 f88fbde8
.loc_020C5CDC:
	mov      r0, #2                   ; 020C5CDC 0200a0e3
	bl       MenuSub_020CA380         ; 020C5CE0 a61100eb
	mov      r0, #3                   ; 020C5CE4 0300a0e3
	bl       MenuSub_020CA380         ; 020C5CE8 a41100eb
	mov      r4, r0                   ; 020C5CEC 0040a0e1
	mov      r0, #4                   ; 020C5CF0 0400a0e3
	bl       MenuSub_020CA380         ; 020C5CF4 a11100eb
	mov      r7, #5                   ; 020C5CF8 0570a0e3
	mov      r0, r7                   ; 020C5CFC 0700a0e1
	bl       MenuSub_020CA380         ; 020C5D00 9e1100eb
	mov      sb, r0                   ; 020C5D04 0090a0e1
	sub      r0, r5, #3               ; 020C5D08 030045e2
	mul      r4, r0, r4               ; 020C5D0C 900404e0
	mov      fp, #0                   ; 020C5D10 00b0a0e3
	ldr      r1, [r6, #0x8c]          ; 020C5D14 8c1096e5
	sub      r8, r7, #6               ; 020C5D18 068047e2
	ldr      r7, [r1, #0xc]           ; 020C5D1C 0c7091e5
	add      r0, sl, #0xe             ; 020C5D20 0e008ae2
	str      r8, [sp]                 ; 020C5D24 00808de5
	str      r0, [sp, #4]             ; 020C5D28 04008de5
	mov      r0, r7                   ; 020C5D2C 0700a0e1
	mov      r1, fp                   ; 020C5D30 0b10a0e1
	mov      r2, r4                   ; 020C5D34 0420a0e1
	mov      r3, fp                   ; 020C5D38 0b30a0e1
	bl       CanvasDrawText           ; 020C5D3C 4e0dffeb
	mov      r0, r7                   ; 020C5D40 0700a0e1
	bl       CanvasUpload             ; 020C5D44 560dffeb
	add      r7, sp, #8               ; 020C5D48 08708de2
	ldrsb    r2, [sl, #0x3c]          ; 020C5D4C dc23dae1
	; ptr 0x0215AAD8
	ldr      r1, [pc, #0x60]          ; 020C5D50 60109fe5
	mov      r0, r7                   ; 020C5D54 0700a0e1
	bl       Sprintf                  ; 020C5D58 9362fdeb
	add      r0, sb, r4               ; 020C5D5C 040089e0
	add      r0, r0, #4               ; 020C5D60 040080e2
	lsl      r0, r0, #0x10            ; 020C5D64 0008a0e1
	asr      r2, r0, #0x10            ; 020C5D68 4028a0e1
	ldr      r0, [r6, #0x8c]          ; 020C5D6C 8c0096e5
	mov      r1, fp                   ; 020C5D70 0b10a0e1
	ldr      r4, [r0, #0x20]          ; 020C5D74 204090e5
	mov      r3, fp                   ; 020C5D78 0b30a0e1
	str      r8, [sp]                 ; 020C5D7C 00808de5
	mov      r0, r4                   ; 020C5D80 0400a0e1
	str      r7, [sp, #4]             ; 020C5D84 04708de5
	bl       CanvasDrawText           ; 020C5D88 3b0dffeb
	mov      r0, r4                   ; 020C5D8C 0400a0e1
	bl       CanvasUpload             ; 020C5D90 430dffeb
	ldr      r1, [r6, #0x8c]          ; 020C5D94 8c1096e5
	add      r0, r5, #3               ; 020C5D98 030085e2
	add      r0, r1, r0, lsl #2       ; 020C5D9C 000181e0
	ldrsh    r1, [sl, #0x28]          ; 020C5DA0 f812dae1
	ldrsh    r2, [sl, #0x2a]          ; 020C5DA4 fa22dae1
	ldr      r0, [r0, #0xf4]          ; 020C5DA8 f40090e5
	bl       Sub_020B8E2C             ; 020C5DAC 1eccffeb
	add      sp, sp, #0x10            ; 020C5DB0 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C5DB4 f88fbde8
	.word    0x0215AAD8          ; 020C5DB8


MenuSub_020C5DBC::
; General logic (not yet identified)
; arm at 0x020C5DBC, 0x74 bytes
; calls: BitsGet, CanvasDrawNumber, Sub_020B38B4, CanvasDrawText, CanvasUpload
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020C5DBC 70402de9
	sub      sp, sp, #8               ; 020C5DC0 08d04de2
	mov      r6, r0                   ; 020C5DC4 0060a0e1
	bl       BitsGet                  ; 020C5DC8 969effeb
	mov      r5, #0                   ; 020C5DCC 0050a0e3
	mov      r1, #8                   ; 020C5DD0 0810a0e3
	stm      sp, {r1, r5}             ; 020C5DD4 22008de8
	ldr      r2, [r6, #0x8c]          ; 020C5DD8 8c2096e5
	mov      r1, r0                   ; 020C5DDC 0010a0e1
	mov      r4, #0x28                ; 020C5DE0 2840a0e3
	ldr      r0, [r2, #0x10]          ; 020C5DE4 100092e5
	mov      r2, r4                   ; 020C5DE8 0420a0e1
	mov      r3, r5                   ; 020C5DEC 0530a0e1
	bl       CanvasDrawNumber         ; 020C5DF0 e8c9ffeb
	bl       Sub_020B38B4             ; 020C5DF4 aeb6ffeb
	ldr      r2, [r6, #0x8c]          ; 020C5DF8 8c2096e5
	sub      r1, r4, #0x29            ; 020C5DFC 291044e2
	ldr      r4, [r2, #0x10]          ; 020C5E00 104092e5
	mov      r3, r5                   ; 020C5E04 0530a0e1
	str      r1, [sp]                 ; 020C5E08 00108de5
	str      r0, [sp, #4]             ; 020C5E0C 04008de5
	mov      r0, r4                   ; 020C5E10 0400a0e1
	mov      r1, #0x78                ; 020C5E14 7810a0e3
	mov      r2, #0x10                ; 020C5E18 1020a0e3
	bl       CanvasDrawText           ; 020C5E1C 160dffeb
	mov      r0, r4                   ; 020C5E20 0400a0e1
	bl       CanvasUpload             ; 020C5E24 1e0dffeb
	add      sp, sp, #8               ; 020C5E28 08d08de2
	pop      {r4, r5, r6, pc}         ; 020C5E2C 7080bde8


MenuMainStart::
; Uses multiply instructions
; arm at 0x020C5E30, 0x228 bytes
; calls: MenuSub_020CA35C, UiBackgroundLoad, UiObjSlotsResetOrFree, MenuSub_020CA370, UiCreateObjects, MenuSub_020CA3B8, ResourceLoadFromTemplate, ResourceRefAcquire ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C5E30 f8402de9
	sub      sp, sp, #8               ; 020C5E34 08d04de2
	mov      r7, r0                   ; 020C5E38 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020C5E3C 8c0097e5
	mov      r6, #0                   ; 020C5E40 0060a0e3
	str      r6, [r0, #0x1d4]         ; 020C5E44 d46180e5
	ldr      r0, [r7, #0x4c]          ; 020C5E48 4c0097e5
	ldr      r5, [r7, #0x8c]          ; 020C5E4C 8c5097e5
	ldrsh    r1, [r0]                 ; 020C5E50 f010d0e1
	ldr      r4, [pc, #0x1f8]         ; 020C5E54 f8419fe5
	mov      r3, #3                   ; 020C5E58 0330a0e3
	smull    r0, r2, r4, r1           ; 020C5E5C 9401c2e0
	add      r2, r2, r1, lsr #31      ; 020C5E60 a12f82e0
	smull    r0, r2, r3, r2           ; 020C5E64 9302c2e0
	smull    r2, r3, r4, r1           ; 020C5E68 9421c3e0
	sub      r2, r1, r0               ; 020C5E6C 002041e0
	add      r0, r5, #0x100           ; 020C5E70 010c85e2
	strh     r2, [r0, #0xe8]          ; 020C5E74 b82ec0e1
	ldr      r2, [r7, #0x8c]          ; 020C5E78 8c2097e5
	mov      r0, r6                   ; 020C5E7C 0600a0e1
	add      r3, r3, r1, lsr #31      ; 020C5E80 a13f83e0
	add      r1, r2, #0x100           ; 020C5E84 011c82e2
	strh     r3, [r1, #0xea]          ; 020C5E88 ba3ec1e1
	bl       MenuSub_020CA35C         ; 020C5E8C 321100eb
	mov      r5, #1                   ; 020C5E90 0150a0e3
	mov      r1, r0                   ; 020C5E94 0010a0e1
	mov      r0, r7                   ; 020C5E98 0700a0e1
	mov      r2, r5                   ; 020C5E9C 0520a0e1
	bl       UiBackgroundLoad         ; 020C5EA0 ea0700eb
	mov      r0, r7                   ; 020C5EA4 0700a0e1
	mov      r1, r6                   ; 020C5EA8 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020C5EAC 260300eb
	mov      r0, r6                   ; 020C5EB0 0600a0e1
	bl       MenuSub_020CA370         ; 020C5EB4 2d1100eb
	mov      r1, r0                   ; 020C5EB8 0010a0e1
	mov      r0, r7                   ; 020C5EBC 0700a0e1
	mov      r4, #7                   ; 020C5EC0 0740a0e3
	mov      r2, r4                   ; 020C5EC4 0420a0e1
	bl       UiCreateObjects          ; 020C5EC8 940300eb
	mov      r0, r6                   ; 020C5ECC 0600a0e1
	bl       MenuSub_020CA3B8         ; 020C5ED0 381100eb
	sub      r4, r4, #8               ; 020C5ED4 084044e2
	str      r4, [sp]                 ; 020C5ED8 00408de5
	str      r4, [sp, #4]             ; 020C5EDC 04408de5
	ldr      r1, [r7, #0x20]          ; 020C5EE0 201097e5
	ldr      r2, [r7, #0x24]          ; 020C5EE4 242097e5
	lsl      r1, r1, #0x10            ; 020C5EE8 0118a0e1
	asr      r1, r1, #0x10            ; 020C5EEC 4118a0e1
	lsl      r2, r2, #0x10            ; 020C5EF0 0228a0e1
	asr      r2, r2, #0x10            ; 020C5EF4 4228a0e1
	ldr      r3, [r7, #0x28]          ; 020C5EF8 283097e5
	lsl      r3, r3, #0x10            ; 020C5EFC 0338a0e1
	asr      r3, r3, #0x10            ; 020C5F00 4338a0e1
	bl       ResourceLoadFromTemplate ; 020C5F04 48c8ffeb
	mov      r0, r6                   ; 020C5F08 0600a0e1
	bl       ResourceRefAcquire       ; 020C5F0C 860bffeb
	mov      r0, r6                   ; 020C5F10 0600a0e1
	bl       MenuSub_020CA3A8         ; 020C5F14 231100eb
	mov      r1, r0                   ; 020C5F18 0010a0e1
	ldr      r0, [r7, #0x28]          ; 020C5F1C 280097e5
	lsl      r0, r0, #0x10            ; 020C5F20 0008a0e1
	asr      r0, r0, #0x10            ; 020C5F24 4008a0e1
	str      r0, [sp]                 ; 020C5F28 00008de5
	ldr      r0, [r7, #0x8c]          ; 020C5F2C 8c0097e5
	ldr      r2, [r7, #0x20]          ; 020C5F30 202097e5
	ldr      r0, [r0]                 ; 020C5F34 000090e5
	lsl      r2, r2, #0x10            ; 020C5F38 0228a0e1
	asr      r2, r2, #0x10            ; 020C5F3C 4228a0e1
	ldr      r3, [r7, #0x24]          ; 020C5F40 243097e5
	sub      r3, r3, #1               ; 020C5F44 013043e2
	lsl      r3, r3, #0x10            ; 020C5F48 0338a0e1
	asr      r3, r3, #0x10            ; 020C5F4C 4338a0e1
	bl       CanvasCreateFromTemplate ; 020C5F50 f2c8ffeb
	ldr      r0, [r7, #0x8c]          ; 020C5F54 8c0097e5
	ldr      r0, [r0]                 ; 020C5F58 000090e5
	bl       CanvasClear              ; 020C5F5C db0cffeb
	mov      r0, r7                   ; 020C5F60 0700a0e1
	mov      r1, r5                   ; 020C5F64 0510a0e1
	bl       UiMsgSlotLoad            ; 020C5F68 5b0800eb
	mov      r0, r6                   ; 020C5F6C 0600a0e1
	bl       MenuSub_020CA394         ; 020C5F70 071100eb
	mov      r1, r5                   ; 020C5F74 0510a0e1
	mov      r2, r0                   ; 020C5F78 0020a0e1
	mov      r0, r7                   ; 020C5F7C 0700a0e1
	bl       UiMsgSlotGetString       ; 020C5F80 6f0800eb
	ldr      r2, [r7, #0x8c]          ; 020C5F84 8c2097e5
	mov      r1, r6                   ; 020C5F88 0610a0e1
	ldr      r5, [r2]                 ; 020C5F8C 005092e5
	mov      r2, r6                   ; 020C5F90 0620a0e1
	str      r4, [sp]                 ; 020C5F94 00408de5
	mov      r3, r6                   ; 020C5F98 0630a0e1
	str      r0, [sp, #4]             ; 020C5F9C 04008de5
	mov      r0, r5                   ; 020C5FA0 0500a0e1
	bl       CanvasDrawText           ; 020C5FA4 b40cffeb
	mov      r0, r5                   ; 020C5FA8 0500a0e1
	bl       CanvasUpload             ; 020C5FAC bc0cffeb
	mov      r0, r7                   ; 020C5FB0 0700a0e1
	bl       MenuSub_020C64D8         ; 020C5FB4 470100eb
	ldr      r1, [r7, #0x8c]          ; 020C5FB8 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020C5FBC d40191e5
	tst      r0, #1                   ; 020C5FC0 010010e3
	beq      .loc_020C5FD4            ; 020C5FC4 0200000a
	ldr      r0, [r1, #0x30]          ; 020C5FC8 300091e5
	mov      r1, #2                   ; 020C5FCC 0210a0e3
	bl       ObjSetAnim               ; 020C5FD0 cafbfeeb
.loc_020C5FD4:
	ldr      r1, [r7, #0x8c]          ; 020C5FD4 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020C5FD8 d40191e5
	tst      r0, #2                   ; 020C5FDC 020010e3
	beq      .loc_020C5FF0            ; 020C5FE0 0200000a
	ldr      r0, [r1, #0x34]          ; 020C5FE4 340091e5
	mov      r1, #2                   ; 020C5FE8 0210a0e3
	bl       ObjSetAnim               ; 020C5FEC c3fbfeeb
.loc_020C5FF0:
	ldr      r1, [r7, #0x8c]          ; 020C5FF0 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020C5FF4 d40191e5
	tst      r0, #4                   ; 020C5FF8 040010e3
	beq      .loc_020C600C            ; 020C5FFC 0200000a
	ldr      r0, [r1, #0x3c]          ; 020C6000 3c0091e5
	mov      r1, #2                   ; 020C6004 0210a0e3
	bl       ObjSetAnim               ; 020C6008 bcfbfeeb
.loc_020C600C:
	ldr      r2, [r7, #0x8c]          ; 020C600C 8c2097e5
	mvn      r1, #0                   ; 020C6010 0010e0e3
	add      r0, r2, #0x100           ; 020C6014 010c82e2
	ldrsh    r3, [r0, #0xe8]          ; 020C6018 f83ed0e1
	cmp      r3, #0                   ; 020C601C 000053e3
	ldrsheq  r0, [r0, #0xea]          ; 020C6020 fa0ed001
	cmpeq    r0, #0                   ; 020C6024 00005003
	add      r0, r2, #0x100           ; 020C6028 010c82e2
	ldrsh    r2, [r0, #0xea]          ; 020C602C fa2ed0e1
	movne    r1, #0                   ; 020C6030 0010a013
	mov      r0, r7                   ; 020C6034 0700a0e1
	add      r2, r2, r2, lsl #1       ; 020C6038 822082e0
	add      r2, r3, r2               ; 020C603C 022083e0
	lsl      r2, r2, #0x10            ; 020C6040 0228a0e1
	asr      r2, r2, #0x10            ; 020C6044 4228a0e1
	bl       MenuSub_020C63F4         ; 020C6048 e90000eb
	add      sp, sp, #8               ; 020C604C 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020C6050 f880bde8
	.word    0x55555556          ; 020C6054


MenuMainUpdate::
; General logic (not yet identified)
; arm at 0x020C6058, 0x10 bytes
; calls: TaskGetCurrent, MenuSub_020C60B4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020C6058 08402de9
	bl       TaskGetCurrent           ; 020C605C 37ccfeeb
	bl       MenuSub_020C60B4         ; 020C6060 130000eb
	pop      {r3, pc}                 ; 020C6064 0880bde8


MenuMainEnd::
; General logic (not yet identified)
; arm at 0x020C6068, 0x4C bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C6068 38402de9
	bl       TaskGetCurrent           ; 020C606C 33ccfeeb
	mov      r5, r0                   ; 020C6070 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020C6074 8c0095e5
	ldr      r0, [r0]                 ; 020C6078 000090e5
	bl       CanvasFree               ; 020C607C a1c8ffeb
	mov      r0, #0                   ; 020C6080 0000a0e3
	bl       ResourceRefRelease       ; 020C6084 460bffeb
	mov      r4, #1                   ; 020C6088 0140a0e3
	mov      r0, r5                   ; 020C608C 0500a0e1
	mov      r1, r4                   ; 020C6090 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020C6094 ac0200eb
	mov      r0, r5                   ; 020C6098 0500a0e1
	mov      r1, r4                   ; 020C609C 0410a0e1
	bl       UiBackgroundFree         ; 020C60A0 950700eb
	mov      r0, r5                   ; 020C60A4 0500a0e1
	mov      r1, r4                   ; 020C60A8 0410a0e1
	bl       UiMsgSlotFree            ; 020C60AC 1e0800eb
	pop      {r3, r4, r5, pc}         ; 020C60B0 3880bde8


MenuSub_020C60B4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020C60B4, 0x340 bytes
; calls: PadGetPressed, PadGetRepeat, MenuSub_020CA3F4, TouchFindRect, MenuSub_020B8F60, UiFadeOut, SoundEffectPlay, UiFadeIn ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020C60B4 f0472de9
	mov      r7, r0                   ; 020C60B8 0070a0e1
	ldr      r1, [r7, #0x8c]          ; 020C60BC 8c1097e5
	mov      r8, #1                   ; 020C60C0 0180a0e3
	ldr      r0, [r1, #0x1d4]         ; 020C60C4 d40191e5
	mov      r4, #0                   ; 020C60C8 0040a0e3
	tst      r0, #0x10000000          ; 020C60CC 010210e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020C60D0 f087bd18
	add      r0, r1, #0x100           ; 020C60D4 010c81e2
	ldrsh    r1, [r0, #0xea]          ; 020C60D8 fa1ed0e1
	ldrsh    r2, [r0, #0xe8]          ; 020C60DC f82ed0e1
	add      r0, r1, r1, lsl #1       ; 020C60E0 810081e0
	add      r0, r2, r0               ; 020C60E4 000082e0
	lsl      r0, r0, #0x10            ; 020C60E8 0008a0e1
	asr      r6, r0, #0x10            ; 020C60EC 4068a0e1
	bl       PadGetPressed            ; 020C60F0 b2d0feeb
	mov      r5, r0                   ; 020C60F4 0050a0e1
	bl       PadGetRepeat             ; 020C60F8 bcd0feeb
	mov      sb, r0                   ; 020C60FC 0090a0e1
	mov      r0, r4                   ; 020C6100 0400a0e1
	bl       MenuSub_020CA3F4         ; 020C6104 ba1000eb
	mov      sl, #7                   ; 020C6108 07a0a0e3
	mov      r1, r0                   ; 020C610C 0010a0e1
	mov      r0, r4                   ; 020C6110 0400a0e1
	mov      r2, sl                   ; 020C6114 0a20a0e1
	bl       TouchFindRect            ; 020C6118 7bcaffeb
	mov      r0, r4                   ; 020C611C 0400a0e1
	bl       MenuSub_020CA3F4         ; 020C6120 b31000eb
	mov      r1, r0                   ; 020C6124 0010a0e1
	mov      r2, sl                   ; 020C6128 0a20a0e1
	mov      r0, r8                   ; 020C612C 0800a0e1
	bl       TouchFindRect            ; 020C6130 75caffeb
	tst      sb, #0x10                ; 020C6134 100019e3
	beq      .loc_020C616C            ; 020C6138 0b00000a
	ldr      r1, [r7, #0x8c]          ; 020C613C 8c1097e5
	add      r1, r1, #0x100           ; 020C6140 011c81e2
	ldrsh    r2, [r1, #0xe8]          ; 020C6144 f82ed1e1
	add      r2, r2, #1               ; 020C6148 012082e2
	strh     r2, [r1, #0xe8]          ; 020C614C b82ec1e1
	ldr      r1, [r7, #0x8c]          ; 020C6150 8c1097e5
	add      r1, r1, #0x100           ; 020C6154 011c81e2
	ldrsh    r2, [r1, #0xe8]          ; 020C6158 f82ed1e1
	cmp      r2, #2                   ; 020C615C 020052e3
	movge    r2, #2                   ; 020C6160 0220a0a3
	strhge   r2, [r1, #0xe8]          ; 020C6164 b82ec1a1
	b        .loc_020C619C            ; 020C6168 0b0000ea
.loc_020C616C:
	tst      sb, #0x20                ; 020C616C 200019e3
	beq      .loc_020C619C            ; 020C6170 0900000a
	ldr      r1, [r7, #0x8c]          ; 020C6174 8c1097e5
	add      r1, r1, #0x100           ; 020C6178 011c81e2
	ldrsh    r2, [r1, #0xe8]          ; 020C617C f82ed1e1
	sub      r2, r2, #1               ; 020C6180 012042e2
	strh     r2, [r1, #0xe8]          ; 020C6184 b82ec1e1
	ldr      r1, [r7, #0x8c]          ; 020C6188 8c1097e5
	add      r1, r1, #0x100           ; 020C618C 011c81e2
	ldrsh    r2, [r1, #0xe8]          ; 020C6190 f82ed1e1
	cmp      r2, #0                   ; 020C6194 000052e3
	strhle   r4, [r1, #0xe8]          ; 020C6198 b84ec1d1
.loc_020C619C:
	tst      sb, #0x40                ; 020C619C 400019e3
	beq      .loc_020C61D4            ; 020C61A0 0b00000a
	ldr      r1, [r7, #0x8c]          ; 020C61A4 8c1097e5
	add      r1, r1, #0x100           ; 020C61A8 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020C61AC fa2ed1e1
	sub      r2, r2, #1               ; 020C61B0 012042e2
	strh     r2, [r1, #0xea]          ; 020C61B4 ba2ec1e1
	ldr      r1, [r7, #0x8c]          ; 020C61B8 8c1097e5
	add      r1, r1, #0x100           ; 020C61BC 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020C61C0 fa2ed1e1
	cmp      r2, #0                   ; 020C61C4 000052e3
	movle    r2, #0                   ; 020C61C8 0020a0d3
	strhle   r2, [r1, #0xea]          ; 020C61CC ba2ec1d1
	b        .loc_020C6204            ; 020C61D0 0b0000ea
.loc_020C61D4:
	tst      sb, #0x80                ; 020C61D4 800019e3
	beq      .loc_020C6204            ; 020C61D8 0900000a
	ldr      r1, [r7, #0x8c]          ; 020C61DC 8c1097e5
	add      r1, r1, #0x100           ; 020C61E0 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020C61E4 fa2ed1e1
	add      r2, r2, #1               ; 020C61E8 012082e2
	strh     r2, [r1, #0xea]          ; 020C61EC ba2ec1e1
	ldr      r1, [r7, #0x8c]          ; 020C61F0 8c1097e5
	add      r1, r1, #0x100           ; 020C61F4 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020C61F8 fa2ed1e1
	cmp      r2, #1                   ; 020C61FC 010052e3
	strhge   r8, [r1, #0xea]          ; 020C6200 ba8ec1a1
.loc_020C6204:
	cmp      r0, #0                   ; 020C6204 000050e3
	mov      r8, #0                   ; 020C6208 0080a0e3
	blt      .loc_020C6274            ; 020C620C 180000ba
	cmp      r0, #5                   ; 020C6210 050050e3
	bgt      .loc_020C6274            ; 020C6214 160000ca
	ldr      r1, [pc, #0x1d0]         ; 020C6218 d0119fe5
	mov      ip, #3                   ; 020C621C 03c0a0e3
	smull    r2, sb, r1, r0           ; 020C6220 9120c9e0
	add      sb, sb, r0, lsr #31      ; 020C6224 a09f89e0
	smull    sb, r2, ip, sb           ; 020C6228 9c99c2e0
	smull    ip, r2, r1, r0           ; 020C622C 91c0c2e0
	ldr      r3, [r7, #0x8c]          ; 020C6230 8c3097e5
	sub      sb, r0, sb               ; 020C6234 099040e0
	add      r1, r3, #0x100           ; 020C6238 011c83e2
	strh     sb, [r1, #0xe8]          ; 020C623C b89ec1e1
	ldr      r1, [r7, #0x8c]          ; 020C6240 8c1097e5
	add      r2, r2, r0, lsr #31      ; 020C6244 a02f82e0
	add      r1, r1, #0x100           ; 020C6248 011c81e2
	strh     r2, [r1, #0xea]          ; 020C624C ba2ec1e1
	ldr      r1, [r7, #0x8c]          ; 020C6250 8c1097e5
	add      r1, r1, #0x100           ; 020C6254 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020C6258 fa2ed1e1
	ldrsh    r3, [r1, #0xe8]          ; 020C625C f83ed1e1
	add      r1, r2, r2, lsl #1       ; 020C6260 821082e0
	add      r1, r3, r1               ; 020C6264 011083e0
	lsl      r1, r1, #0x10            ; 020C6268 0118a0e1
	cmp      r6, r1, asr #16          ; 020C626C 410856e1
	moveq    r8, #1                   ; 020C6270 0180a003
.loc_020C6274:
	tst      r5, #1                   ; 020C6274 010015e3
	mvn      sb, #0                   ; 020C6278 0090e0e3
	bne      .loc_020C6288            ; 020C627C 0100001a
	cmp      r8, #1                   ; 020C6280 010058e3
	bne      .loc_020C633C            ; 020C6284 2c00001a
.loc_020C6288:
	ldr      r3, [r7, #0x8c]          ; 020C6288 8c3097e5
	add      r0, r3, #0x100           ; 020C628C 010c83e2
	ldrsh    r1, [r0, #0xea]          ; 020C6290 fa1ed0e1
	ldrsh    r2, [r0, #0xe8]          ; 020C6294 f82ed0e1
	add      r0, r1, r1, lsl #1       ; 020C6298 810081e0
	add      r0, r2, r0               ; 020C629C 000082e0
	lsl      r0, r0, #0x10            ; 020C62A0 0008a0e1
	asrs     r0, r0, #0x10            ; 020C62A4 4008b0e1
	moveq    sb, #1                   ; 020C62A8 0190a003
	moveq    r4, sb                   ; 020C62AC 0940a001
	beq      .loc_020C6350            ; 020C62B0 2600000a
	cmp      r0, #1                   ; 020C62B4 010050e3
	moveq    sb, #0x17                ; 020C62B8 1790a003
	moveq    r4, #1                   ; 020C62BC 0140a003
	beq      .loc_020C6350            ; 020C62C0 2200000a
	cmp      r0, #2                   ; 020C62C4 020050e3
	bne      .loc_020C62EC            ; 020C62C8 0700001a
	ldr      r0, [r3, #0x1d4]         ; 020C62CC d40193e5
	tst      r0, #1                   ; 020C62D0 010010e3
	moveq    sb, #0x27                ; 020C62D4 2790a003
	moveq    r4, #1                   ; 020C62D8 0140a003
	beq      .loc_020C6350            ; 020C62DC 1b00000a
.loc_020C62E0:
	mov      r0, #3                   ; 020C62E0 0300a0e3
	bl       MenuSub_020B8F60         ; 020C62E4 1dcbffeb
	b        .loc_020C6350            ; 020C62E8 180000ea
.loc_020C62EC:
	cmp      r0, #3                   ; 020C62EC 030050e3
	bne      .loc_020C630C            ; 020C62F0 0500001a
	ldr      r0, [r3, #0x1d4]         ; 020C62F4 d40193e5
	tst      r0, #2                   ; 020C62F8 020010e3
	moveq    sb, #0x2b                ; 020C62FC 2b90a003
	moveq    r4, #1                   ; 020C6300 0140a003
	beq      .loc_020C6350            ; 020C6304 1100000a
	b        .loc_020C62E0            ; 020C6308 f4ffffea
.loc_020C630C:
	cmp      r0, #4                   ; 020C630C 040050e3
	moveq    sb, #0x2d                ; 020C6310 2d90a003
	moveq    r4, #1                   ; 020C6314 0140a003
	beq      .loc_020C6350            ; 020C6318 0c00000a
	cmp      r0, #5                   ; 020C631C 050050e3
	bne      .loc_020C6350            ; 020C6320 0a00001a
	ldr      r0, [r3, #0x1d4]         ; 020C6324 d40193e5
	tst      r0, #4                   ; 020C6328 040010e3
	moveq    sb, #0x37                ; 020C632C 3790a003
	moveq    r4, #1                   ; 020C6330 0140a003
	beq      .loc_020C6350            ; 020C6334 0500000a
	b        .loc_020C62E0            ; 020C6338 e8ffffea
.loc_020C633C:
	tst      r5, #2                   ; 020C633C 020015e3
	bne      .loc_020C634C            ; 020C6340 0100001a
	cmp      r0, #6                   ; 020C6344 060050e3
	bne      .loc_020C6350            ; 020C6348 0000001a
.loc_020C634C:
	mov      r4, #2                   ; 020C634C 0240a0e3
.loc_020C6350:
	cmp      r4, #0                   ; 020C6350 000054e3
	beq      .loc_020C63B0            ; 020C6354 1500000a
	cmp      r4, #1                   ; 020C6358 010054e3
	bne      .loc_020C6380            ; 020C635C 0700001a
	cmn      sb, #1                   ; 020C6360 010079e3
	beq      .loc_020C63B0            ; 020C6364 1100000a
	bl       UiFadeOut                ; 020C6368 e90700eb
	ldr      r1, [r7, #0x8c]          ; 020C636C 8c1097e5
	mov      r0, #1                   ; 020C6370 0100a0e3
	str      sb, [r1, #0x1d8]         ; 020C6374 d89181e5
	bl       SoundEffectPlay          ; 020C6378 9517ffeb
	b        .loc_020C63B0            ; 020C637C 0b0000ea
.loc_020C6380:
	bl       UiFadeIn                 ; 020C6380 e90700eb
	ldr      r0, [r7, #0x8c]          ; 020C6384 8c0097e5
	mvn      r1, #0                   ; 020C6388 0010e0e3
	str      r1, [r0, #0x1d8]         ; 020C638C d81180e5
	mov      r0, #2                   ; 020C6390 0200a0e3
	bl       SoundEffectPlay          ; 020C6394 8e17ffeb
	ldr      r0, [r7, #0x40]          ; 020C6398 400097e5
	ldrh     r0, [r0]                 ; 020C639C b000d0e1
	tst      r0, #8                   ; 020C63A0 080010e3
	bne      .loc_020C63B0            ; 020C63A4 0100001a
	mov      r0, #4                   ; 020C63A8 0400a0e3
	bl       MusicStop                ; 020C63AC 4717ffeb
.loc_020C63B0:
	ldr      r0, [r7, #0x8c]          ; 020C63B0 8c0097e5
	add      r0, r0, #0x100           ; 020C63B4 010c80e2
	ldrsh    r1, [r0, #0xea]          ; 020C63B8 fa1ed0e1
	ldrsh    r2, [r0, #0xe8]          ; 020C63BC f82ed0e1
	add      r0, r1, r1, lsl #1       ; 020C63C0 810081e0
	add      r0, r2, r0               ; 020C63C4 000082e0
	lsl      r0, r0, #0x10            ; 020C63C8 0008a0e1
	cmp      r6, r0, asr #16          ; 020C63CC 400856e1
	asr      r2, r0, #0x10            ; 020C63D0 4028a0e1
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020C63D4 f087bd08
	mov      r0, r7                   ; 020C63D8 0700a0e1
	mov      r1, r6                   ; 020C63DC 0610a0e1
	bl       MenuSub_020C63F4         ; 020C63E0 030000eb
	mov      r0, #0                   ; 020C63E4 0000a0e3
	bl       SoundEffectPlay          ; 020C63E8 7917ffeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020C63EC f087bde8
	.word    0x55555556          ; 020C63F0


MenuSub_020C63F4::
; General logic (not yet identified)
; arm at 0x020C63F4, 0xE4 bytes
; calls: ObjSetAnim
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C63F4 38402de9
	mov      r4, r2                   ; 020C63F8 0240a0e1
	mov      r5, r0                   ; 020C63FC 0050a0e1
	cmp      r1, r4                   ; 020C6400 040051e1
	popeq    {r3, r4, r5, pc}         ; 020C6404 3880bd08
	cmn      r1, #1                   ; 020C6408 010071e3
	beq      .loc_020C6470            ; 020C640C 1700000a
	cmp      r1, #2                   ; 020C6410 020051e3
	mov      r2, #0                   ; 020C6414 0020a0e3
	bne      .loc_020C642C            ; 020C6418 0300001a
	ldr      r0, [r5, #0x8c]          ; 020C641C 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020C6420 d40190e5
	tst      r0, #1                   ; 020C6424 010010e3
	b        .loc_020C6458            ; 020C6428 0a0000ea
.loc_020C642C:
	cmp      r1, #3                   ; 020C642C 030051e3
	bne      .loc_020C6444            ; 020C6430 0300001a
	ldr      r0, [r5, #0x8c]          ; 020C6434 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020C6438 d40190e5
	tst      r0, #2                   ; 020C643C 020010e3
	b        .loc_020C6458            ; 020C6440 040000ea
.loc_020C6444:
	cmp      r1, #5                   ; 020C6444 050051e3
	bne      .loc_020C645C            ; 020C6448 0300001a
	ldr      r0, [r5, #0x8c]          ; 020C644C 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020C6450 d40190e5
	tst      r0, #4                   ; 020C6454 040010e3
.loc_020C6458:
	movne    r2, #2                   ; 020C6458 0220a013
.loc_020C645C:
	ldr      r0, [r5, #0x8c]          ; 020C645C 8c0095e5
	add      r0, r0, r1, lsl #2       ; 020C6460 010180e0
	ldr      r0, [r0, #0x28]          ; 020C6464 280090e5
	mov      r1, r2                   ; 020C6468 0210a0e1
	bl       ObjSetAnim               ; 020C646C a3fafeeb
.loc_020C6470:
	cmn      r4, #1                   ; 020C6470 010074e3
	popeq    {r3, r4, r5, pc}         ; 020C6474 3880bd08
	cmp      r4, #2                   ; 020C6478 020054e3
	mov      r1, #1                   ; 020C647C 0110a0e3
	bne      .loc_020C6494            ; 020C6480 0300001a
	ldr      r0, [r5, #0x8c]          ; 020C6484 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020C6488 d40190e5
	tst      r0, #1                   ; 020C648C 010010e3
	b        .loc_020C64C0            ; 020C6490 0a0000ea
.loc_020C6494:
	cmp      r4, #3                   ; 020C6494 030054e3
	bne      .loc_020C64AC            ; 020C6498 0300001a
	ldr      r0, [r5, #0x8c]          ; 020C649C 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020C64A0 d40190e5
	tst      r0, #2                   ; 020C64A4 020010e3
	b        .loc_020C64C0            ; 020C64A8 040000ea
.loc_020C64AC:
	cmp      r4, #5                   ; 020C64AC 050054e3
	bne      .loc_020C64C4            ; 020C64B0 0300001a
	ldr      r0, [r5, #0x8c]          ; 020C64B4 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020C64B8 d40190e5
	tst      r0, #4                   ; 020C64BC 040010e3
.loc_020C64C0:
	movne    r1, #3                   ; 020C64C0 0310a013
.loc_020C64C4:
	ldr      r0, [r5, #0x8c]          ; 020C64C4 8c0095e5
	add      r0, r0, r4, lsl #2       ; 020C64C8 040180e0
	ldr      r0, [r0, #0x28]          ; 020C64CC 280090e5
	bl       ObjSetAnim               ; 020C64D0 8afafeeb
	pop      {r3, r4, r5, pc}         ; 020C64D4 3880bde8


MenuSub_020C64D8::
; General logic (not yet identified)
; arm at 0x020C64D8, 0x44 bytes
; calls: EventFlagTest, FarmGetCount
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020C64D8 10402de9
	mov      r4, r0                   ; 020C64DC 0040a0e1
	ldr      r0, [pc, #0x30]          ; 020C64E0 30009fe5
	bl       EventFlagTest            ; 020C64E4 fc9affeb
	cmp      r0, #0                   ; 020C64E8 000050e3
	ldreq    r1, [r4, #0x8c]          ; 020C64EC 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020C64F0 d4019105
	orreq    r0, r0, #1               ; 020C64F4 01008003
	streq    r0, [r1, #0x1d4]         ; 020C64F8 d4018105
	bl       FarmGetCount             ; 020C64FC c6a0ffeb
	cmp      r0, #0                   ; 020C6500 000050e3
	ldreq    r1, [r4, #0x8c]          ; 020C6504 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020C6508 d4019105
	orreq    r0, r0, #2               ; 020C650C 02008003
	streq    r0, [r1, #0x1d4]         ; 020C6510 d4018105
	pop      {r4, pc}                 ; 020C6514 1080bde8
	.word    0x000004C8          ; 020C6518


Sub_020C651C::
; General logic (not yet identified)
; arm at 0x020C651C, 0xB4 bytes
; calls: MsgWindowOpen
; called from 7 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020C651C 18402de9
	sub      sp, sp, #0x4c            ; 020C6520 4cd04de2
	ldr      r4, [r0, #0x20]          ; 020C6524 204090e5
	mov      lr, #0                   ; 020C6528 00e0a0e3
	sub      ip, lr, #1               ; 020C652C 01c04ee2
	str      ip, [sp, #8]             ; 020C6530 08c08de5
	str      r4, [sp]                 ; 020C6534 00408de5
	str      lr, [sp, #4]             ; 020C6538 04e08de5
	ldr      lr, [r0, #0x28]          ; 020C653C 28e090e5
	ldrsh    ip, [sp, #0x5c]          ; 020C6540 fcc5dde1
	add      lr, lr, #9               ; 020C6544 09e08ee2
	and      lr, lr, #0xff            ; 020C6548 ffe00ee2
	strb     lr, [sp, #0xc]           ; 020C654C 0ce0cde5
	strb     lr, [sp, #0xd]           ; 020C6550 0de0cde5
	strb     lr, [sp, #0xe]           ; 020C6554 0ee0cde5
	str      ip, [sp, #0x14]          ; 020C6558 14c08de5
	ldr      ip, [r0, #0x8c]          ; 020C655C 8cc090e5
	mov      r0, #0x40                ; 020C6560 4000a0e3
	add      ip, ip, #0x1d0           ; 020C6564 1dce8ce2
	str      r0, [sp, #0x28]          ; 020C6568 28008de5
	cmp      r1, #3                   ; 020C656C 030051e3
	moveq    r0, #0x80                ; 020C6570 8000a003
	str      ip, [sp, #0x24]          ; 020C6574 24c08de5
	streq    r0, [sp, #0x28]          ; 020C6578 28008d05
	beq      .loc_020C659C            ; 020C657C 0600000a
	cmp      r1, #4                   ; 020C6580 040051e3
	moveq    r0, #0x100               ; 020C6584 010ca003
	streq    r0, [sp, #0x28]          ; 020C6588 28008d05
	beq      .loc_020C659C            ; 020C658C 0200000a
	cmp      r1, #5                   ; 020C6590 050051e3
	moveq    r0, #0x200               ; 020C6594 020ca003
	streq    r0, [sp, #0x28]          ; 020C6598 28008d05
.loc_020C659C:
	ldr      ip, [sp, #0x28]          ; 020C659C 28c09de5
	ldr      r0, [sp, #0x58]          ; 020C65A0 58009de5
	orr      r0, ip, r0               ; 020C65A4 00008ce1
	str      r0, [sp, #0x28]          ; 020C65A8 28008de5
	tst      r0, #0x10000             ; 020C65AC 010810e3
	subne    r0, r1, #1               ; 020C65B0 01004112
	strne    r0, [sp, #0x18]          ; 020C65B4 18008d15
	mov      r1, r2                   ; 020C65B8 0210a0e1
	add      r0, sp, #0               ; 020C65BC 00008de2
	mov      r2, r3                   ; 020C65C0 0320a0e1
	bl       MsgWindowOpen            ; 020C65C4 3d4affeb
	add      sp, sp, #0x4c            ; 020C65C8 4cd08de2
	pop      {r3, r4, pc}             ; 020C65CC 1880bde8


MenuSub_020C65D0::
; General logic (not yet identified)
; arm at 0x020C65D0, 0x90 bytes
; calls: MsgWindowOpen
; called from 8 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020C65D0 30402de9
	sub      sp, sp, #0x4c            ; 020C65D4 4cd04de2
	ldr      ip, [r0, #0x20]          ; 020C65D8 20c090e5
	mov      r5, #0                   ; 020C65DC 0050a0e3
	sub      r4, r5, #1               ; 020C65E0 014045e2
	str      ip, [sp]                 ; 020C65E4 00c08de5
	str      r5, [sp, #4]             ; 020C65E8 04508de5
	str      r4, [sp, #8]             ; 020C65EC 08408de5
	ldr      lr, [r0, #0x28]          ; 020C65F0 28e090e5
	ldrsh    ip, [sp, #0x58]          ; 020C65F4 f8c5dde1
	add      r5, lr, #9               ; 020C65F8 09508ee2
	add      r4, lr, #0xa             ; 020C65FC 0a408ee2
	add      lr, lr, #0xb             ; 020C6600 0be08ee2
	cmp      r1, #1                   ; 020C6604 010051e3
	strb     r5, [sp, #0xc]           ; 020C6608 0c50cde5
	mov      r1, r2                   ; 020C660C 0210a0e1
	strb     r4, [sp, #0xd]           ; 020C6610 0d40cde5
	strb     lr, [sp, #0xe]           ; 020C6614 0ee0cde5
	str      ip, [sp, #0x14]          ; 020C6618 14c08de5
	ldr      ip, [r0, #0x8c]          ; 020C661C 8cc090e5
	mov      r0, #1                   ; 020C6620 0100a0e3
	str      r0, [sp, #0x28]          ; 020C6624 28008de5
	movle    r0, #0x10                ; 020C6628 1000a0d3
	add      ip, ip, #0x1d0           ; 020C662C 1dce8ce2
	strle    r0, [sp, #0x28]          ; 020C6630 28008dd5
	str      ip, [sp, #0x24]          ; 020C6634 24c08de5
	ldr      ip, [sp, #0x28]          ; 020C6638 28c09de5
	add      r0, sp, #0               ; 020C663C 00008de2
	orr      lr, ip, #0x10000         ; 020C6640 01e88ce3
	mov      ip, #1                   ; 020C6644 01c0a0e3
	mov      r2, r3                   ; 020C6648 0320a0e1
	str      lr, [sp, #0x28]          ; 020C664C 28e08de5
	str      ip, [sp, #0x18]          ; 020C6650 18c08de5
	bl       MsgWindowOpen            ; 020C6654 194affeb
	add      sp, sp, #0x4c            ; 020C6658 4cd08de2
	pop      {r4, r5, pc}             ; 020C665C 3080bde8


UiObjSetFlag2ByHandle::
; General logic (not yet identified)
; arm at 0x020C6660, 0x2C bytes
; calls: ObjFlagsSet, ObjFlagsClear
; called from 20 known site(s)
	.arm
	push     {r3, lr}                 ; 020C6660 08402de9
	cmn      r1, #1                   ; 020C6664 010071e3
	popeq    {r3, pc}                 ; 020C6668 0880bd08
	cmp      r0, #0                   ; 020C666C 000050e3
	mov      r0, r1                   ; 020C6670 0100a0e1
	mov      r1, #2                   ; 020C6674 0210a0e3
	bne      .loc_020C6684            ; 020C6678 0100001a
	bl       ObjFlagsSet              ; 020C667C 80fafeeb
	pop      {r3, pc}                 ; 020C6680 0880bde8
.loc_020C6684:
	bl       ObjFlagsClear            ; 020C6684 88fafeeb
	pop      {r3, pc}                 ; 020C6688 0880bde8


MenuSub_020C668C::
; General logic (not yet identified)
; arm at 0x020C668C, 0x124 bytes
; calls: Sub_02080EF0, Sub_02080F04, Sub_02092E88, Sub_02092ECC, Sub_02092EF8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020C668C f8432de9
	sub      sp, sp, #0x48            ; 020C6690 48d04de2
	mov      r5, r0                   ; 020C6694 0050a0e1
	ldr      r6, [r5, #0x20]          ; 020C6698 206095e5
	mov      r4, r1                   ; 020C669C 0140a0e1
	mov      sb, r2                   ; 020C66A0 0290a0e1
	mov      r8, r3                   ; 020C66A4 0380a0e1
	cmp      r6, #0                   ; 020C66A8 000056e3
	ldr      r0, [r5, #0x24]          ; 020C66AC 240095e5
	bne      .loc_020C66BC            ; 020C66B0 0100001a
	bl       Sub_02080EF0             ; 020C66B4 0deafeeb
	b        .loc_020C66CC            ; 020C66B8 030000ea
.loc_020C66BC:
	cmp      r6, #1                   ; 020C66BC 010056e3
	movne    r7, #0                   ; 020C66C0 0070a013
	bne      .loc_020C66D0            ; 020C66C4 0100001a
	bl       Sub_02080F04             ; 020C66C8 0deafeeb
.loc_020C66CC:
	mov      r7, r0                   ; 020C66CC 0070a0e1
.loc_020C66D0:
	mov      r6, #0x200               ; 020C66D0 026ca0e3
	mov      r0, r6                   ; 020C66D4 0600a0e1
	bl       Sub_02092E88             ; 020C66D8 ea31ffeb
	mov      r1, #0                   ; 020C66DC 0010a0e3
	str      r1, [sp]                 ; 020C66E0 00108de5
	str      r1, [sp, #4]             ; 020C66E4 04108de5
	str      r1, [sp, #8]             ; 020C66E8 08108de5
	ldr      r2, [r5, #0x20]          ; 020C66EC 202095e5
	orr      r0, sb, #0x1000          ; 020C66F0 010a89e3
	str      r2, [sp, #0x10]          ; 020C66F4 10208de5
	ldr      r2, [r5, #0x24]          ; 020C66F8 242095e5
	ldrsh    sb, [sp, #0x70]          ; 020C66FC f097dde1
	sub      ip, r2, #1               ; 020C6700 01c042e2
	rsb      r2, r6, #0x7a            ; 020C6704 7a2066e2
	lsl      r3, r0, #0x10            ; 020C6708 0038a0e1
	str      ip, [sp, #0x14]          ; 020C670C 14c08de5
	strh     r6, [sp, #0x18]          ; 020C6710 b861cde1
	ldr      r0, [r5, #0x28]          ; 020C6714 280095e5
	ldrsh    ip, [sp, #0x68]          ; 020C6718 f8c6dde1
	add      r0, r0, #2               ; 020C671C 020080e2
	strh     r0, [sp, #0x1a]          ; 020C6720 ba01cde1
	ldr      r0, [r5, #0x2c]          ; 020C6724 2c0095e5
	mov      lr, #1                   ; 020C6728 01e0a0e3
	add      r6, r7, r2               ; 020C672C 026087e0
	lsr      r2, r3, #0x10            ; 020C6730 2328a0e1
	mov      r3, #0x40                ; 020C6734 4030a0e3
	strh     r0, [sp, #0x1c]          ; 020C6738 bc01cde1
	strh     r3, [sp, #0x1e]          ; 020C673C be31cde1
	strh     lr, [sp, #0x20]          ; 020C6740 b0e2cde1
	strh     ip, [sp, #0x22]          ; 020C6744 b2c2cde1
	strh     lr, [sp, #0x24]          ; 020C6748 b4e2cde1
	strh     r4, [sp, #0x26]          ; 020C674C b642cde1
	strh     r1, [sp, #0x28]          ; 020C6750 b812cde1
	strh     r1, [sp, #0x2a]          ; 020C6754 ba12cde1
	strh     r8, [sp, #0x2c]          ; 020C6758 bc82cde1
	strh     r6, [sp, #0x34]          ; 020C675C b463cde1
	str      r2, [sp, #0x30]          ; 020C6760 30208de5
	cmp      sb, #1                   ; 020C6764 010059e3
	bne      .loc_020C6784            ; 020C6768 0500001a
	orr      r2, r2, #0x8000          ; 020C676C 022982e3
	mov      r1, #0xe                 ; 020C6770 0e10a0e3
	mov      r0, #2                   ; 020C6774 0200a0e3
	str      r2, [sp, #0x30]          ; 020C6778 30208de5
	strh     r1, [sp, #0x36]          ; 020C677C b613cde1
	strh     r0, [sp, #0x38]          ; 020C6780 b803cde1
.loc_020C6784:
	ldr      r1, [sp, #0x6c]          ; 020C6784 6c109de5
	add      r0, sp, #0               ; 020C6788 00008de2
	str      r1, [sp, #0x3c]          ; 020C678C 3c108de5
	bl       Sub_02092ECC             ; 020C6790 cd31ffeb
	bl       Sub_02092EF8             ; 020C6794 d731ffeb
	ldr      r0, [r5, #0x8c]          ; 020C6798 8c0095e5
	mov      r1, #0                   ; 020C679C 0010a0e3
	add      r0, r0, #0x200           ; 020C67A0 020c80e2
	strh     r1, [r0, #0x12]          ; 020C67A4 b211c0e1
	add      sp, sp, #0x48            ; 020C67A8 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020C67AC f883bde8


MenuSub_020C67B0::
; General logic (not yet identified)
; arm at 0x020C67B0, 0x28 bytes
; calls: MenuSub_020C668C
; called from 6 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020C67B0 18402de9
	sub      sp, sp, #0xc             ; 020C67B4 0cd04de2
	ldrsh    r4, [sp, #0x18]          ; 020C67B8 f841dde1
	ldr      lr, [sp, #0x1c]          ; 020C67BC 1ce09de5
	mov      ip, #0                   ; 020C67C0 00c0a0e3
	stm      sp, {r4, lr}             ; 020C67C4 10408de8
	str      ip, [sp, #8]             ; 020C67C8 08c08de5
	bl       MenuSub_020C668C         ; 020C67CC aeffffeb
	add      sp, sp, #0xc             ; 020C67D0 0cd08de2
	pop      {r3, r4, pc}             ; 020C67D4 1880bde8


MenuSub_020C67D8::
; General logic (not yet identified)
; arm at 0x020C67D8, 0x28 bytes
; calls: MenuSub_020C668C
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020C67D8 18402de9
	sub      sp, sp, #0xc             ; 020C67DC 0cd04de2
	ldrsh    r4, [sp, #0x18]          ; 020C67E0 f841dde1
	ldr      lr, [sp, #0x1c]          ; 020C67E4 1ce09de5
	mov      ip, #1                   ; 020C67E8 01c0a0e3
	stm      sp, {r4, lr}             ; 020C67EC 10408de8
	str      ip, [sp, #8]             ; 020C67F0 08c08de5
	bl       MenuSub_020C668C         ; 020C67F4 a4ffffeb
	add      sp, sp, #0xc             ; 020C67F8 0cd08de2
	pop      {r3, r4, pc}             ; 020C67FC 1880bde8


MenuSub_020C6800::
; General logic (not yet identified)
; arm at 0x020C6800, 0x68 bytes
; calls: MenuSub_020C6868
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020C6800 08402de9
	sub      sp, sp, #8               ; 020C6804 08d04de2
	ldr      r2, [r0, #0x8c]          ; 020C6808 8c2090e5
	mov      ip, #0x1f                ; 020C680C 1fc0a0e3
	add      r2, r2, #0x200           ; 020C6810 022c82e2
	ldrsh    r3, [r2, #0x12]          ; 020C6814 f231d2e1
	add      r3, r3, #1               ; 020C6818 013083e2
	strh     r3, [r2, #0x12]          ; 020C681C b231c2e1
	ldr      r2, [r0, #0x8c]          ; 020C6820 8c2090e5
	add      r2, r2, #0x200           ; 020C6824 022c82e2
	ldrsh    r2, [r2, #0x12]          ; 020C6828 f221d2e1
	asr      r2, r2, #1               ; 020C682C c220a0e1
	and      r3, r2, #0xf             ; 020C6830 0f3002e2
	tst      r2, #0x10                ; 020C6834 100012e3
	rsbne    r2, r3, #0xf             ; 020C6838 0f206312
	lslne    r2, r2, #0x10            ; 020C683C 0228a011
	asrne    r3, r2, #0x10            ; 020C6840 4238a011
	add      r2, r3, #0xf             ; 020C6844 0f2083e2
	lsl      r2, r2, #0x10            ; 020C6848 0228a0e1
	asr      r3, r2, #0x10            ; 020C684C 4238a0e1
	str      r3, [sp]                 ; 020C6850 00308de5
	mov      r2, #1                   ; 020C6854 0120a0e3
	str      ip, [sp, #4]             ; 020C6858 04c08de5
	bl       MenuSub_020C6868         ; 020C685C 010000eb
	add      sp, sp, #8               ; 020C6860 08d08de2
	pop      {r3, pc}                 ; 020C6864 0880bde8


MenuSub_020C6868::
; General logic (not yet identified)
; arm at 0x020C6868, 0xB0 bytes
; calls: Sub_0207EF80
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 020C6868 08402de9
	cmp      r2, #0                   ; 020C686C 000052e3
	bne      .loc_020C689C            ; 020C6870 0900001a
	ldr      r2, [r0, #0x28]          ; 020C6874 282090e5
	ldr      r0, [r0, #0x20]          ; 020C6878 200090e5
	add      r2, r2, #2               ; 020C687C 022082e2
	lsl      r2, r2, #0x14            ; 020C6880 022aa0e1
	add      r1, r1, r2, lsr #16      ; 020C6884 221881e0
	ldr      r3, [pc, #0x80]          ; 020C6888 80309fe5
	add      r1, r1, #1               ; 020C688C 011081e2
	mov      r2, #1                   ; 020C6890 0120a0e3
	bl       Sub_0207EF80             ; 020C6894 b9e1feeb
	pop      {r3, pc}                 ; 020C6898 0880bde8
.loc_020C689C:
	cmp      r2, #1                   ; 020C689C 010052e3
	bne      .loc_020C68E0            ; 020C68A0 0e00001a
	ldrsh    r2, [sp, #8]             ; 020C68A4 f820dde1
	ldr      lr, [r0, #0x28]          ; 020C68A8 28e090e5
	ldrsh    ip, [sp, #0xc]           ; 020C68AC fcc0dde1
	orr      r3, r3, r2, lsl #5       ; 020C68B0 823283e1
	add      lr, lr, #2               ; 020C68B4 02e08ee2
	lsl      r2, lr, #0x14            ; 020C68B8 0e2aa0e1
	add      r1, r1, r2, lsr #16      ; 020C68BC 221881e0
	orr      r3, r3, ip, lsl #10      ; 020C68C0 0c3583e1
	lsl      r2, r3, #0x10            ; 020C68C4 0328a0e1
	lsr      r3, r2, #0x10            ; 020C68C8 2238a0e1
	ldr      r0, [r0, #0x20]          ; 020C68CC 200090e5
	add      r1, r1, #1               ; 020C68D0 011081e2
	mov      r2, #1                   ; 020C68D4 0120a0e3
	bl       Sub_0207EF80             ; 020C68D8 a8e1feeb
	pop      {r3, pc}                 ; 020C68DC 0880bde8
.loc_020C68E0:
	cmp      r2, #2                   ; 020C68E0 020052e3
	popne    {r3, pc}                 ; 020C68E4 0880bd18
	ldr      r2, [r0, #0x28]          ; 020C68E8 282090e5
	ldr      r0, [r0, #0x20]          ; 020C68EC 200090e5
	add      r2, r2, #2               ; 020C68F0 022082e2
	lsl      r2, r2, #0x14            ; 020C68F4 022aa0e1
	add      r1, r1, r2, lsr #16      ; 020C68F8 221881e0
	ldr      r3, [pc, #0x10]          ; 020C68FC 10309fe5
	add      r1, r1, #1               ; 020C6900 011081e2
	mov      r2, #1                   ; 020C6904 0120a0e3
	bl       Sub_0207EF80             ; 020C6908 9ce1feeb
	pop      {r3, pc}                 ; 020C690C 0880bde8
	.word    0x00007DC0          ; 020C6910
	.word    0x00007E65          ; 020C6914


MenuSub_020C6918::
; References strings: "All Digimon"
; arm at 0x020C6918, 0xCC bytes
; calls: Sub_020E2CCC, Sub_020EA104
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020C6918 f0402de9
	sub      sp, sp, #0x3c            ; 020C691C 3cd04de2
	mov      r5, r0                   ; 020C6920 0050a0e1
	ldr      r0, [r5, #0x20]          ; 020C6924 200095e5
	mov      r6, #0xff                ; 020C6928 ff60a0e3
	str      r0, [sp, #0x18]          ; 020C692C 18008de5
	ldr      r7, [r5, #0x24]          ; 020C6930 247095e5
	orr      r6, r6, #0x2000          ; 020C6934 026a86e3
	sub      r0, r7, #1               ; 020C6938 010047e2
	str      r0, [sp, #0x20]          ; 020C693C 20008de5
	str      r7, [sp, #0x1c]          ; 020C6940 1c708de5
	ldr      r7, [r5, #0x28]          ; 020C6944 287095e5
	ldr      r0, [sp, #0x50]          ; 020C6948 50009de5
	add      r7, r7, #1               ; 020C694C 017087e2
	strh     r7, [sp, #0x24]          ; 020C6950 b472cde1
	ldr      r7, [r5, #0x2c]          ; 020C6954 2c7095e5
	orr      r6, r6, r0               ; 020C6958 006086e1
	mov      r4, #0x200               ; 020C695C 024ca0e3
	mov      lr, #0x40                ; 020C6960 40e0a0e3
	mov      ip, #5                   ; 020C6964 05c0a0e3
	strh     r1, [sp, #0x2a]          ; 020C6968 ba12cde1
	add      r1, sp, #0x18            ; 020C696C 18108de2
	mov      r0, r4                   ; 020C6970 0400a0e1
	strh     r7, [sp, #0x26]          ; 020C6974 b672cde1
	strh     lr, [sp, #0x28]          ; 020C6978 b8e2cde1
	strh     r2, [sp, #0x2c]          ; 020C697C bc22cde1
	strh     r3, [sp, #0x2e]          ; 020C6980 be32cde1
	strb     ip, [sp, #0x38]          ; 020C6984 38c0cde5
	str      r6, [sp, #0x34]          ; 020C6988 34608de5
	bl       Sub_020E2CCC             ; 020C698C ce7000eb
	ldr      r0, [r5, #0x20]          ; 020C6990 200095e5
	mov      ip, #1                   ; 020C6994 01c0a0e3
	str      r0, [sp]                 ; 020C6998 00008de5
	ldr      r6, [r5, #0x24]          ; 020C699C 246095e5
	mov      lr, #0xe                 ; 020C69A0 0ee0a0e3
	; string "All Digimon"
	ldr      r2, [pc, #0x34]          ; 020C69A4 34209fe5
	add      r5, ip, #0x3d4           ; 020C69A8 f55f8ce2
	mov      r3, #0                   ; 020C69AC 0030a0e3
	add      r1, sp, #0               ; 020C69B0 00108de2
	mov      r0, r4                   ; 020C69B4 0400a0e1
	str      r6, [sp, #4]             ; 020C69B8 04608de5
	strh     lr, [sp, #8]             ; 020C69BC b8e0cde1
	strh     lr, [sp, #0xa]           ; 020C69C0 bae0cde1
	strh     ip, [sp, #0xc]           ; 020C69C4 bcc0cde1
	strh     r5, [sp, #0xe]           ; 020C69C8 be50cde1
	strh     r3, [sp, #0x10]          ; 020C69CC b031cde1
	str      r2, [sp, #0x14]          ; 020C69D0 14208de5
	bl       Sub_020EA104             ; 020C69D4 ca8d00eb
	add      sp, sp, #0x3c            ; 020C69D8 3cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020C69DC f080bde8
	; ptr to string "All Digimon"
	.word    0x0215AADC          ; 020C69E0


MenuSub_020C69E4::
; General logic (not yet identified)
; arm at 0x020C69E4, 0x10 bytes
; calls: Sub_020E2D64, Sub_020EA1A4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020C69E4 08402de9
	bl       Sub_020E2D64             ; 020C69E8 dd7000eb
	bl       Sub_020EA1A4             ; 020C69EC ec8d00eb
	pop      {r3, pc}                 ; 020C69F0 0880bde8


MenuSub_020C69F4::
; General logic (not yet identified)
; arm at 0x020C69F4, 0x158 bytes
; calls: Sub_020CB68C, Sub_020EA1E0, Sub_020E2FAC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020C69F4 10402de9
	sub      sp, sp, #0x20            ; 020C69F8 20d04de2
	cmp      r0, #7                   ; 020C69FC 070050e3
	add      r4, sp, #0               ; 020C6A00 00408de2
	addls    pc, pc, r0, lsl #2       ; 020C6A04 00f18f90
	b        .loc_020C6B44            ; 020C6A08 4d0000ea
.loc_020C6A0C:
	b        .loc_020C6A2C            ; 020C6A0C 060000ea
.loc_020C6A10:
	b        .loc_020C6A50            ; 020C6A10 0e0000ea
.loc_020C6A14:
	b        .loc_020C6A74            ; 020C6A14 160000ea
.loc_020C6A18:
	b        .loc_020C6A98            ; 020C6A18 1e0000ea
.loc_020C6A1C:
	b        .loc_020C6ABC            ; 020C6A1C 260000ea
.loc_020C6A20:
	b        .loc_020C6AE0            ; 020C6A20 2e0000ea
.loc_020C6A24:
	b        .loc_020C6B04            ; 020C6A24 360000ea
.loc_020C6A28:
	b        .loc_020C6B28            ; 020C6A28 3e0000ea
.loc_020C6A2C:
	mov      r1, r4                   ; 020C6A2C 0410a0e1
	mov      r0, #0                   ; 020C6A30 0000a0e3
	bl       Sub_020CB68C             ; 020C6A34 141300eb
	mov      r0, r4                   ; 020C6A38 0400a0e1
	bl       Sub_020EA1E0             ; 020C6A3C e78d00eb
	mov      r0, #1                   ; 020C6A40 0100a0e3
	bl       Sub_020E2FAC             ; 020C6A44 587100eb
	add      sp, sp, #0x20            ; 020C6A48 20d08de2
	pop      {r4, pc}                 ; 020C6A4C 1080bde8
.loc_020C6A50:
	mov      r1, r4                   ; 020C6A50 0410a0e1
	mov      r0, #1                   ; 020C6A54 0100a0e3
	bl       Sub_020CB68C             ; 020C6A58 0b1300eb
	mov      r0, #2                   ; 020C6A5C 0200a0e3
	bl       Sub_020E2FAC             ; 020C6A60 517100eb
	mov      r0, r4                   ; 020C6A64 0400a0e1
	bl       Sub_020EA1E0             ; 020C6A68 dc8d00eb
	add      sp, sp, #0x20            ; 020C6A6C 20d08de2
	pop      {r4, pc}                 ; 020C6A70 1080bde8
.loc_020C6A74:
	mov      r1, r4                   ; 020C6A74 0410a0e1
	mov      r0, #2                   ; 020C6A78 0200a0e3
	bl       Sub_020CB68C             ; 020C6A7C 021300eb
	mov      r0, #4                   ; 020C6A80 0400a0e3
	bl       Sub_020E2FAC             ; 020C6A84 487100eb
	mov      r0, r4                   ; 020C6A88 0400a0e1
	bl       Sub_020EA1E0             ; 020C6A8C d38d00eb
	add      sp, sp, #0x20            ; 020C6A90 20d08de2
	pop      {r4, pc}                 ; 020C6A94 1080bde8
.loc_020C6A98:
	mov      r1, r4                   ; 020C6A98 0410a0e1
	mov      r0, #3                   ; 020C6A9C 0300a0e3
	bl       Sub_020CB68C             ; 020C6AA0 f91200eb
	mov      r0, #8                   ; 020C6AA4 0800a0e3
	bl       Sub_020E2FAC             ; 020C6AA8 3f7100eb
	mov      r0, r4                   ; 020C6AAC 0400a0e1
	bl       Sub_020EA1E0             ; 020C6AB0 ca8d00eb
	add      sp, sp, #0x20            ; 020C6AB4 20d08de2
	pop      {r4, pc}                 ; 020C6AB8 1080bde8
.loc_020C6ABC:
	mov      r1, r4                   ; 020C6ABC 0410a0e1
	mov      r0, #4                   ; 020C6AC0 0400a0e3
	bl       Sub_020CB68C             ; 020C6AC4 f01200eb
	mov      r0, #0x10                ; 020C6AC8 1000a0e3
	bl       Sub_020E2FAC             ; 020C6ACC 367100eb
	mov      r0, r4                   ; 020C6AD0 0400a0e1
	bl       Sub_020EA1E0             ; 020C6AD4 c18d00eb
	add      sp, sp, #0x20            ; 020C6AD8 20d08de2
	pop      {r4, pc}                 ; 020C6ADC 1080bde8
.loc_020C6AE0:
	mov      r1, r4                   ; 020C6AE0 0410a0e1
	mov      r0, #5                   ; 020C6AE4 0500a0e3
	bl       Sub_020CB68C             ; 020C6AE8 e71200eb
	mov      r0, r4                   ; 020C6AEC 0400a0e1
	bl       Sub_020EA1E0             ; 020C6AF0 ba8d00eb
	mov      r0, #0x20                ; 020C6AF4 2000a0e3
	bl       Sub_020E2FAC             ; 020C6AF8 2b7100eb
	add      sp, sp, #0x20            ; 020C6AFC 20d08de2
	pop      {r4, pc}                 ; 020C6B00 1080bde8
.loc_020C6B04:
	mov      r1, r4                   ; 020C6B04 0410a0e1
	mov      r0, #6                   ; 020C6B08 0600a0e3
	bl       Sub_020CB68C             ; 020C6B0C de1200eb
	mov      r0, r4                   ; 020C6B10 0400a0e1
	bl       Sub_020EA1E0             ; 020C6B14 b18d00eb
	mov      r0, #0x40                ; 020C6B18 4000a0e3
	bl       Sub_020E2FAC             ; 020C6B1C 227100eb
	add      sp, sp, #0x20            ; 020C6B20 20d08de2
	pop      {r4, pc}                 ; 020C6B24 1080bde8
.loc_020C6B28:
	mov      r1, r4                   ; 020C6B28 0410a0e1
	mov      r0, #7                   ; 020C6B2C 0700a0e3
	bl       Sub_020CB68C             ; 020C6B30 d51200eb
	mov      r0, r4                   ; 020C6B34 0400a0e1
	bl       Sub_020EA1E0             ; 020C6B38 a88d00eb
	mov      r0, #0x7f                ; 020C6B3C 7f00a0e3
	bl       Sub_020E2FAC             ; 020C6B40 197100eb
.loc_020C6B44:
	add      sp, sp, #0x20            ; 020C6B44 20d08de2
	pop      {r4, pc}                 ; 020C6B48 1080bde8


UiObjSlotsResetOrFree::
; mode 0: marks all 0x30 object slots of the UI list at ctx+0x8C as empty
; (-1); mode 1: destroys every slot that is in use.
; arm at 0x020C6B4C, 0x7C bytes
; calls: ObjDestroy
; called from 104 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020C6B4C 70402de9
	mov      r4, r0                   ; 020C6B50 0040a0e1
	cmp      r1, #0                   ; 020C6B54 000051e3
	bne      .loc_020C6B88            ; 020C6B58 0a00001a
	mov      r3, #0                   ; 020C6B5C 0030a0e3
	mvn      r2, #0                   ; 020C6B60 0020e0e3
.loc_020C6B64:
	add      r0, r3, #1               ; 020C6B64 010083e2
	ldr      r1, [r4, #0x8c]          ; 020C6B68 8c1094e5
	lsl      r0, r0, #0x10            ; 020C6B6C 0008a0e1
	add      r1, r1, r3, lsl #2       ; 020C6B70 031181e0
	asr      r3, r0, #0x10            ; 020C6B74 4038a0e1
	str      r2, [r1, #0x28]          ; 020C6B78 282081e5
	cmp      r3, #0x30                ; 020C6B7C 300053e3
	blt      .loc_020C6B64            ; 020C6B80 f7ffffba
	pop      {r4, r5, r6, pc}         ; 020C6B84 7080bde8
.loc_020C6B88:
	cmp      r1, #1                   ; 020C6B88 010051e3
	popne    {r4, r5, r6, pc}         ; 020C6B8C 7080bd18
	mov      r6, #0                   ; 020C6B90 0060a0e3
	mvn      r5, #0                   ; 020C6B94 0050e0e3
.loc_020C6B98:
	ldr      r0, [r4, #0x8c]          ; 020C6B98 8c0094e5
	add      r0, r0, r6, lsl #2       ; 020C6B9C 060180e0
	ldr      r0, [r0, #0x28]          ; 020C6BA0 280090e5
	cmp      r0, r5                   ; 020C6BA4 050050e1
	beq      .loc_020C6BB0            ; 020C6BA8 0000000a
	bl       ObjDestroy               ; 020C6BAC 7cf8feeb
.loc_020C6BB0:
	add      r0, r6, #1               ; 020C6BB0 010086e2
	lsl      r0, r0, #0x10            ; 020C6BB4 0008a0e1
	asr      r6, r0, #0x10            ; 020C6BB8 4068a0e1
	cmp      r6, #0x30                ; 020C6BBC 300056e3
	blt      .loc_020C6B98            ; 020C6BC0 f4ffffba
	pop      {r4, r5, r6, pc}         ; 020C6BC4 7080bde8


Sub_020C6BC8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020C6BC8, 0x158 bytes
; calls: ObjFlagsSet, ObjFlagsClear, ObjSetAnim, ObjSetPosition
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C6BC8 f84f2de9
	sub      sp, sp, #0x10            ; 020C6BCC 10d04de2
	mov      r4, r3                   ; 020C6BD0 0340a0e1
	mov      sl, r0                   ; 020C6BD4 00a0a0e1
	mov      sb, r1                   ; 020C6BD8 0190a0e1
	mov      r5, r2                   ; 020C6BDC 0250a0e1
	cmp      r4, #0                   ; 020C6BE0 000054e3
	mov      r7, #0                   ; 020C6BE4 0070a0e3
	ble      .loc_020C6C1C            ; 020C6BE8 0b0000da
	mov      r6, #2                   ; 020C6BEC 0260a0e3
.loc_020C6BF0:
	ldr      r0, [sl, #0x8c]          ; 020C6BF0 8c009ae5
	mov      r1, r6                   ; 020C6BF4 0610a0e1
	add      r0, r0, sb, lsl #2       ; 020C6BF8 090180e0
	add      r0, r0, r7, lsl #2       ; 020C6BFC 070180e0
	ldr      r0, [r0, #0x28]          ; 020C6C00 280090e5
	bl       ObjFlagsSet              ; 020C6C04 1ef9feeb
	add      r0, r7, #1               ; 020C6C08 010087e2
	lsl      r0, r0, #0x10            ; 020C6C0C 0008a0e1
	cmp      r4, r0, asr #16          ; 020C6C10 400854e1
	asr      r7, r0, #0x10            ; 020C6C14 4078a0e1
	bgt      .loc_020C6BF0            ; 020C6C18 f4ffffca
.loc_020C6C1C:
	mov      r8, #0                   ; 020C6C1C 0080a0e3
	mov      fp, r5                   ; 020C6C20 05b0a0e1
	strh     r8, [sp]                 ; 020C6C24 b080cde1
	cmp      r4, #0                   ; 020C6C28 000054e3
	ble      .loc_020C6C84            ; 020C6C2C 140000da
	ldr      r1, [pc, #0xe4]          ; 020C6C30 e4109fe5
	add      r6, sp, #0               ; 020C6C34 00608de2
	mov      r0, #0xa                 ; 020C6C38 0a00a0e3
.loc_020C6C3C:
	cmp      fp, #0                   ; 020C6C3C 00005be3
	beq      .loc_020C6C84            ; 020C6C40 0f00000a
	lsr      r2, fp, #0x1f            ; 020C6C44 ab2fa0e1
	smull    r3, r7, r1, fp           ; 020C6C48 913bc7e0
	add      r7, r2, r7, asr #2       ; 020C6C4C 477182e0
	smull    r3, r2, r0, r7           ; 020C6C50 9037c2e0
	mov      r2, fp                   ; 020C6C54 0b20a0e1
	sub      r7, fp, r3               ; 020C6C58 03704be0
	add      r3, r8, #1               ; 020C6C5C 013088e2
	lsl      r3, r3, #0x10            ; 020C6C60 0338a0e1
	cmp      r4, r3, asr #16          ; 020C6C64 430854e1
	lsl      r8, r8, #1               ; 020C6C68 8880a0e1
	strh     r7, [r6, r8]             ; 020C6C6C b87086e1
	smull    r7, fp, r1, r2           ; 020C6C70 9172cbe0
	lsr      r2, r2, #0x1f            ; 020C6C74 a22fa0e1
	add      fp, r2, fp, asr #2       ; 020C6C78 4bb182e0
	asr      r8, r3, #0x10            ; 020C6C7C 4388a0e1
	bgt      .loc_020C6C3C            ; 020C6C80 edffffca
.loc_020C6C84:
	cmp      r5, #0                   ; 020C6C84 000055e3
	moveq    r8, #1                   ; 020C6C88 0180a003
	cmp      r8, #0                   ; 020C6C8C 000058e3
	mov      r4, #0                   ; 020C6C90 0040a0e3
	addle    sp, sp, #0x10            ; 020C6C94 10d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C6C98 f88fbdd8
	ldrsh    r5, [sp, #0x3c]          ; 020C6C9C fc53dde1
	ldrsh    r6, [sp, #0x40]          ; 020C6CA0 f064dde1
	ldrsh    r7, [sp, #0x38]          ; 020C6CA4 f873dde1
	add      fp, sp, #0               ; 020C6CA8 00b08de2
.loc_020C6CAC:
	ldr      r0, [sl, #0x8c]          ; 020C6CAC 8c009ae5
	mov      r1, #2                   ; 020C6CB0 0210a0e3
	add      r0, r0, sb, lsl #2       ; 020C6CB4 090180e0
	add      r0, r0, r4, lsl #2       ; 020C6CB8 040180e0
	ldr      r0, [r0, #0x28]          ; 020C6CBC 280090e5
	bl       ObjFlagsClear            ; 020C6CC0 f9f8feeb
	ldr      r0, [sl, #0x8c]          ; 020C6CC4 8c009ae5
	lsl      r1, r4, #1               ; 020C6CC8 8410a0e1
	add      r0, r0, sb, lsl #2       ; 020C6CCC 090180e0
	add      r0, r0, r4, lsl #2       ; 020C6CD0 040180e0
	ldrsh    r1, [fp, r1]             ; 020C6CD4 f1109be1
	ldr      r0, [r0, #0x28]          ; 020C6CD8 280090e5
	bl       ObjSetAnim               ; 020C6CDC 87f8feeb
	mul      r1, r6, r4               ; 020C6CE0 960401e0
	ldr      r0, [sl, #0x8c]          ; 020C6CE4 8c009ae5
	sub      r1, r7, r1               ; 020C6CE8 011047e0
	add      r0, r0, sb, lsl #2       ; 020C6CEC 090180e0
	add      r0, r0, r4, lsl #2       ; 020C6CF0 040180e0
	ldr      r0, [r0, #0x28]          ; 020C6CF4 280090e5
	mov      r2, r5                   ; 020C6CF8 0520a0e1
	bl       ObjSetPosition           ; 020C6CFC 58f8feeb
	add      r0, r4, #1               ; 020C6D00 010084e2
	lsl      r0, r0, #0x10            ; 020C6D04 0008a0e1
	cmp      r8, r0, asr #16          ; 020C6D08 400858e1
	asr      r4, r0, #0x10            ; 020C6D0C 4048a0e1
	bgt      .loc_020C6CAC            ; 020C6D10 e5ffffca
	add      sp, sp, #0x10            ; 020C6D14 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C6D18 f88fbde8
	.word    0x66666667          ; 020C6D1C


UiCreateObjects::
; Contains a loop
; arm at 0x020C6D20, 0x78 bytes
; calls: Thunk_020B805C
; called from 52 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020C6D20 f0412de9
	mov      r6, r2                   ; 020C6D24 0260a0e1
	mov      r8, r0                   ; 020C6D28 0080a0e1
	mov      r7, r1                   ; 020C6D2C 0170a0e1
	mov      r4, #0                   ; 020C6D30 0040a0e3
	cmp      r6, #0                   ; 020C6D34 000056e3
	pople    {r4, r5, r6, r7, r8, pc} ; 020C6D38 f081bdd8
	sub      r5, r6, #1               ; 020C6D3C 015046e2
.loc_020C6D40:
	ldrsb    r0, [r7, #0xe]           ; 020C6D40 de00d7e1
	ldr      r1, [r8, #0x20]          ; 020C6D44 201098e5
	cmp      r0, #0                   ; 020C6D48 000050e3
	ldreq    r0, [r8, #0x2c]          ; 020C6D4C 2c009805
	lsl      r1, r1, #0x10            ; 020C6D50 0118a0e1
	ldrne    r0, [r8, #0x30]          ; 020C6D54 30009815
	asr      r1, r1, #0x10            ; 020C6D58 4118a0e1
	lsl      r0, r0, #0x10            ; 020C6D5C 0008a0e1
	asr      r2, r0, #0x10            ; 020C6D60 4028a0e1
	mov      r0, r7                   ; 020C6D64 0700a0e1
	bl       Thunk_020B805C           ; 020C6D68 bbc4ffeb
	ldr      r1, [r8, #0x8c]          ; 020C6D6C 8c1098e5
	cmp      r4, r5                   ; 020C6D70 050054e1
	add      r1, r1, r4, lsl #2       ; 020C6D74 041181e0
	str      r0, [r1, #0x28]          ; 020C6D78 280081e5
	add      r0, r4, #1               ; 020C6D7C 010084e2
	lsl      r0, r0, #0x10            ; 020C6D80 0008a0e1
	addne    r7, r7, #0x10            ; 020C6D84 10708712
	cmp      r6, r0, asr #16          ; 020C6D88 400856e1
	asr      r4, r0, #0x10            ; 020C6D8C 4048a0e1
	bgt      .loc_020C6D40            ; 020C6D90 eaffffca
	pop      {r4, r5, r6, r7, r8, pc} ; 020C6D94 f081bde8


MenuSub_020C6D98::
; Leaf function (calls nothing)
; arm at 0x020C6D98, 0x98 bytes
; called from 2 known site(s)
	.arm
	mvn      r1, #0                   ; 020C6D98 0010e0e3
	cmp      r0, #0                   ; 020C6D9C 000050e3
	moveq    r1, #0                   ; 020C6DA0 0010a003
	beq      .loc_020C6E28            ; 020C6DA4 1f00000a
	cmp      r0, #1                   ; 020C6DA8 010050e3
	moveq    r1, #1                   ; 020C6DAC 0110a003
	beq      .loc_020C6E28            ; 020C6DB0 1c00000a
	cmp      r0, #2                   ; 020C6DB4 020050e3
	moveq    r1, #2                   ; 020C6DB8 0210a003
	beq      .loc_020C6E28            ; 020C6DBC 1900000a
	cmp      r0, #3                   ; 020C6DC0 030050e3
	moveq    r1, #3                   ; 020C6DC4 0310a003
	beq      .loc_020C6E28            ; 020C6DC8 1600000a
	cmp      r0, #4                   ; 020C6DCC 040050e3
	moveq    r1, #4                   ; 020C6DD0 0410a003
	beq      .loc_020C6E28            ; 020C6DD4 1300000a
	cmp      r0, #5                   ; 020C6DD8 050050e3
	moveq    r1, #5                   ; 020C6DDC 0510a003
	beq      .loc_020C6E28            ; 020C6DE0 1000000a
	cmp      r0, #6                   ; 020C6DE4 060050e3
	moveq    r1, #6                   ; 020C6DE8 0610a003
	beq      .loc_020C6E28            ; 020C6DEC 0d00000a
	cmp      r0, #7                   ; 020C6DF0 070050e3
	moveq    r1, #7                   ; 020C6DF4 0710a003
	beq      .loc_020C6E28            ; 020C6DF8 0a00000a
	cmp      r0, #8                   ; 020C6DFC 080050e3
	moveq    r1, #8                   ; 020C6E00 0810a003
	beq      .loc_020C6E28            ; 020C6E04 0700000a
	cmp      r0, #9                   ; 020C6E08 090050e3
	moveq    r1, #9                   ; 020C6E0C 0910a003
	beq      .loc_020C6E28            ; 020C6E10 0400000a
	cmp      r0, #0xa                 ; 020C6E14 0a0050e3
	moveq    r1, #0xa                 ; 020C6E18 0a10a003
	beq      .loc_020C6E28            ; 020C6E1C 0100000a
	cmp      r0, #0xb                 ; 020C6E20 0b0050e3
	moveq    r1, #0xb                 ; 020C6E24 0b10a003
.loc_020C6E28:
	mov      r0, r1                   ; 020C6E28 0100a0e1
	bx       lr                       ; 020C6E2C 1eff2fe1


Sub_020C6E30::
; General logic (not yet identified)
; arm at 0x020C6E30, 0x180 bytes
; calls: Sub_020C6FB0, Sub_020C7014, Sub_020C7064, Sub_020C70C8, Sub_020C712C, Sub_020C717C, Sub_020C71E0, Sub_020C7230
; called from 24 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C6E30 38402de9
	mov      r5, r2                   ; 020C6E34 0250a0e1
	cmp      r0, #4                   ; 020C6E38 040050e3
	mov      r4, #0                   ; 020C6E3C 0040a0e3
	bne      .loc_020C6E70            ; 020C6E40 0a00001a
	mov      r0, r1                   ; 020C6E44 0100a0e1
	add      r1, sp, #0               ; 020C6E48 00108de2
	bl       Sub_020C6FB0             ; 020C6E4C 570000eb
	sub      r1, r4, #1               ; 020C6E50 011044e2
	cmp      r0, r1                   ; 020C6E54 010050e1
	ldrhne   r0, [sp]                 ; 020C6E58 b000dd11
	subeq    r4, r4, #1               ; 020C6E5C 01404402
	strhne   r0, [r5, #0x14]          ; 020C6E60 b401c511
	ldrhne   r0, [sp, #2]             ; 020C6E64 b200dd11
	strhne   r0, [r5, #0x16]          ; 020C6E68 b601c511
	b        .loc_020C6FA8            ; 020C6E6C 4d0000ea
.loc_020C6E70:
	cmp      r0, #3                   ; 020C6E70 030050e3
	bne      .loc_020C6E94            ; 020C6E74 0600001a
	mov      r0, r1                   ; 020C6E78 0100a0e1
	bl       Sub_020C7014             ; 020C6E7C 640000eb
	sub      r1, r4, #1               ; 020C6E80 011044e2
	cmp      r0, r1                   ; 020C6E84 010050e1
	subeq    r4, r4, #1               ; 020C6E88 01404402
	strhne   r0, [r5, #0xc]           ; 020C6E8C bc00c511
	b        .loc_020C6FA8            ; 020C6E90 440000ea
.loc_020C6E94:
	cmp      r0, #0                   ; 020C6E94 000050e3
	bne      .loc_020C6EC8            ; 020C6E98 0a00001a
	mov      r0, r1                   ; 020C6E9C 0100a0e1
	add      r1, sp, #0               ; 020C6EA0 00108de2
	bl       Sub_020C7064             ; 020C6EA4 6e0000eb
	sub      r1, r4, #1               ; 020C6EA8 011044e2
	cmp      r0, r1                   ; 020C6EAC 010050e1
	ldrhne   r0, [sp]                 ; 020C6EB0 b000dd11
	subeq    r4, r4, #1               ; 020C6EB4 01404402
	strhne   r0, [r5]                 ; 020C6EB8 b000c511
	ldrhne   r0, [sp, #2]             ; 020C6EBC b200dd11
	strhne   r0, [r5, #2]             ; 020C6EC0 b200c511
	b        .loc_020C6FA8            ; 020C6EC4 370000ea
.loc_020C6EC8:
	cmp      r0, #2                   ; 020C6EC8 020050e3
	bne      .loc_020C6EFC            ; 020C6ECC 0a00001a
	mov      r0, r1                   ; 020C6ED0 0100a0e1
	add      r1, sp, #0               ; 020C6ED4 00108de2
	bl       Sub_020C70C8             ; 020C6ED8 7a0000eb
	sub      r1, r4, #1               ; 020C6EDC 011044e2
	cmp      r0, r1                   ; 020C6EE0 010050e1
	ldrhne   r0, [sp]                 ; 020C6EE4 b000dd11
	subeq    r4, r4, #1               ; 020C6EE8 01404402
	strhne   r0, [r5, #8]             ; 020C6EEC b800c511
	ldrhne   r0, [sp, #2]             ; 020C6EF0 b200dd11
	strhne   r0, [r5, #0xa]           ; 020C6EF4 ba00c511
	b        .loc_020C6FA8            ; 020C6EF8 2a0000ea
.loc_020C6EFC:
	cmp      r0, #5                   ; 020C6EFC 050050e3
	bne      .loc_020C6F20            ; 020C6F00 0600001a
	mov      r0, r1                   ; 020C6F04 0100a0e1
	bl       Sub_020C712C             ; 020C6F08 870000eb
	sub      r1, r4, #1               ; 020C6F0C 011044e2
	cmp      r0, r1                   ; 020C6F10 010050e1
	subeq    r4, r4, #1               ; 020C6F14 01404402
	strhne   r0, [r5, #0xe]           ; 020C6F18 be00c511
	b        .loc_020C6FA8            ; 020C6F1C 210000ea
.loc_020C6F20:
	cmp      r0, #6                   ; 020C6F20 060050e3
	bne      .loc_020C6F54            ; 020C6F24 0a00001a
	mov      r0, r1                   ; 020C6F28 0100a0e1
	add      r1, sp, #0               ; 020C6F2C 00108de2
	bl       Sub_020C717C             ; 020C6F30 910000eb
	sub      r1, r4, #1               ; 020C6F34 011044e2
	cmp      r0, r1                   ; 020C6F38 010050e1
	ldrhne   r0, [sp]                 ; 020C6F3C b000dd11
	subeq    r4, r4, #1               ; 020C6F40 01404402
	strhne   r0, [r5, #0x10]          ; 020C6F44 b001c511
	ldrhne   r0, [sp, #2]             ; 020C6F48 b200dd11
	strhne   r0, [r5, #0x12]          ; 020C6F4C b201c511
	b        .loc_020C6FA8            ; 020C6F50 140000ea
.loc_020C6F54:
	cmp      r0, #7                   ; 020C6F54 070050e3
	bne      .loc_020C6F78            ; 020C6F58 0600001a
	mov      r0, r1                   ; 020C6F5C 0100a0e1
	bl       Sub_020C71E0             ; 020C6F60 9e0000eb
	sub      r1, r4, #1               ; 020C6F64 011044e2
	cmp      r0, r1                   ; 020C6F68 010050e1
	subeq    r4, r4, #1               ; 020C6F6C 01404402
	strhne   r0, [r5, #0x18]          ; 020C6F70 b801c511
	b        .loc_020C6FA8            ; 020C6F74 0b0000ea
.loc_020C6F78:
	cmp      r0, #1                   ; 020C6F78 010050e3
	bne      .loc_020C6FA8            ; 020C6F7C 0900001a
	mov      r0, r1                   ; 020C6F80 0100a0e1
	add      r1, sp, #0               ; 020C6F84 00108de2
	bl       Sub_020C7230             ; 020C6F88 a80000eb
	sub      r1, r4, #1               ; 020C6F8C 011044e2
	cmp      r0, r1                   ; 020C6F90 010050e1
	ldrhne   r0, [sp]                 ; 020C6F94 b000dd11
	subeq    r4, r4, #1               ; 020C6F98 01404402
	strhne   r0, [r5, #4]             ; 020C6F9C b400c511
	ldrhne   r0, [sp, #2]             ; 020C6FA0 b200dd11
	strhne   r0, [r5, #6]             ; 020C6FA4 b600c511
.loc_020C6FA8:
	mov      r0, r4                   ; 020C6FA8 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020C6FAC 3880bde8


Sub_020C6FB0::
; Contains a loop
; arm at 0x020C6FB0, 0x64 bytes
; calls: Sub_020E0EAC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020C6FB0 f0412de9
	mov      r8, r0                   ; 020C6FB4 0080a0e1
	mov      r7, r1                   ; 020C6FB8 0170a0e1
	mvn      r5, #0                   ; 020C6FBC 0050e0e3
	mov      r4, #0                   ; 020C6FC0 0040a0e3
.loc_020C6FC4:
	lsl      r6, r4, #2               ; 020C6FC4 0461a0e1
	mov      r0, r6                   ; 020C6FC8 0600a0e1
	bl       Sub_020E0EAC             ; 020C6FCC b66700eb
	cmp      r8, r0                   ; 020C6FD0 000058e1
	bne      .loc_020C6FF8            ; 020C6FD4 0700001a
	add      r0, r6, #1               ; 020C6FD8 010086e2
	bl       Sub_020E0EAC             ; 020C6FDC b26700eb
	strh     r0, [r7]                 ; 020C6FE0 b000c7e1
	add      r0, r6, #2               ; 020C6FE4 020086e2
	bl       Sub_020E0EAC             ; 020C6FE8 af6700eb
	strh     r0, [r7, #2]             ; 020C6FEC b200c7e1
	mov      r5, #0                   ; 020C6FF0 0050a0e3
	b        .loc_020C700C            ; 020C6FF4 040000ea
.loc_020C6FF8:
	add      r0, r4, #1               ; 020C6FF8 010084e2
	lsl      r0, r0, #0x10            ; 020C6FFC 0008a0e1
	asr      r4, r0, #0x10            ; 020C7000 4048a0e1
	cmp      r4, #6                   ; 020C7004 060054e3
	blt      .loc_020C6FC4            ; 020C7008 edffffba
.loc_020C700C:
	mov      r0, r5                   ; 020C700C 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020C7010 f081bde8


Sub_020C7014::
; Contains a loop
; arm at 0x020C7014, 0x50 bytes
; calls: Sub_020E0EC0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C7014 f8402de9
	mov      r7, r0                   ; 020C7018 0070a0e1
	mvn      r5, #0                   ; 020C701C 0050e0e3
	mov      r4, #0                   ; 020C7020 0040a0e3
.loc_020C7024:
	lsl      r6, r4, #2               ; 020C7024 0461a0e1
	mov      r0, r6                   ; 020C7028 0600a0e1
	bl       Sub_020E0EC0             ; 020C702C a36700eb
	cmp      r7, r0                   ; 020C7030 000057e1
	bne      .loc_020C7048            ; 020C7034 0300001a
	add      r0, r6, #1               ; 020C7038 010086e2
	bl       Sub_020E0EC0             ; 020C703C 9f6700eb
	mov      r5, r0                   ; 020C7040 0050a0e1
	b        .loc_020C705C            ; 020C7044 040000ea
.loc_020C7048:
	add      r0, r4, #1               ; 020C7048 010084e2
	lsl      r0, r0, #0x10            ; 020C704C 0008a0e1
	asr      r4, r0, #0x10            ; 020C7050 4048a0e1
	cmp      r4, #6                   ; 020C7054 060054e3
	blt      .loc_020C7024            ; 020C7058 f1ffffba
.loc_020C705C:
	mov      r0, r5                   ; 020C705C 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020C7060 f880bde8


Sub_020C7064::
; Contains a loop
; arm at 0x020C7064, 0x64 bytes
; calls: Sub_020E0ED4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020C7064 f0412de9
	mov      r8, r0                   ; 020C7068 0080a0e1
	mov      r7, r1                   ; 020C706C 0170a0e1
	mvn      r5, #0                   ; 020C7070 0050e0e3
	mov      r4, #0                   ; 020C7074 0040a0e3
.loc_020C7078:
	lsl      r6, r4, #2               ; 020C7078 0461a0e1
	mov      r0, r6                   ; 020C707C 0600a0e1
	bl       Sub_020E0ED4             ; 020C7080 936700eb
	cmp      r8, r0                   ; 020C7084 000058e1
	bne      .loc_020C70AC            ; 020C7088 0700001a
	add      r0, r6, #1               ; 020C708C 010086e2
	bl       Sub_020E0ED4             ; 020C7090 8f6700eb
	strh     r0, [r7]                 ; 020C7094 b000c7e1
	add      r0, r6, #2               ; 020C7098 020086e2
	bl       Sub_020E0ED4             ; 020C709C 8c6700eb
	strh     r0, [r7, #2]             ; 020C70A0 b200c7e1
	mov      r5, #0                   ; 020C70A4 0050a0e3
	b        .loc_020C70C0            ; 020C70A8 040000ea
.loc_020C70AC:
	add      r0, r4, #1               ; 020C70AC 010084e2
	lsl      r0, r0, #0x10            ; 020C70B0 0008a0e1
	asr      r4, r0, #0x10            ; 020C70B4 4048a0e1
	cmp      r4, #9                   ; 020C70B8 090054e3
	blt      .loc_020C7078            ; 020C70BC edffffba
.loc_020C70C0:
	mov      r0, r5                   ; 020C70C0 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020C70C4 f081bde8


Sub_020C70C8::
; Contains a loop
; arm at 0x020C70C8, 0x64 bytes
; calls: Sub_020E0EE8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020C70C8 f0412de9
	mov      r8, r0                   ; 020C70CC 0080a0e1
	mov      r7, r1                   ; 020C70D0 0170a0e1
	mvn      r5, #0                   ; 020C70D4 0050e0e3
	mov      r4, #0                   ; 020C70D8 0040a0e3
.loc_020C70DC:
	lsl      r6, r4, #2               ; 020C70DC 0461a0e1
	mov      r0, r6                   ; 020C70E0 0600a0e1
	bl       Sub_020E0EE8             ; 020C70E4 7f6700eb
	cmp      r8, r0                   ; 020C70E8 000058e1
	bne      .loc_020C7110            ; 020C70EC 0700001a
	add      r0, r6, #1               ; 020C70F0 010086e2
	bl       Sub_020E0EE8             ; 020C70F4 7b6700eb
	strh     r0, [r7]                 ; 020C70F8 b000c7e1
	add      r0, r6, #2               ; 020C70FC 020086e2
	bl       Sub_020E0EE8             ; 020C7100 786700eb
	strh     r0, [r7, #2]             ; 020C7104 b200c7e1
	mov      r5, #0                   ; 020C7108 0050a0e3
	b        .loc_020C7124            ; 020C710C 040000ea
.loc_020C7110:
	add      r0, r4, #1               ; 020C7110 010084e2
	lsl      r0, r0, #0x10            ; 020C7114 0008a0e1
	asr      r4, r0, #0x10            ; 020C7118 4048a0e1
	cmp      r4, #7                   ; 020C711C 070054e3
	blt      .loc_020C70DC            ; 020C7120 edffffba
.loc_020C7124:
	mov      r0, r5                   ; 020C7124 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020C7128 f081bde8


Sub_020C712C::
; Contains a loop
; arm at 0x020C712C, 0x50 bytes
; calls: Sub_020E0EFC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C712C f8402de9
	mov      r7, r0                   ; 020C7130 0070a0e1
	mvn      r5, #0                   ; 020C7134 0050e0e3
	mov      r4, #0                   ; 020C7138 0040a0e3
.loc_020C713C:
	lsl      r6, r4, #2               ; 020C713C 0461a0e1
	mov      r0, r6                   ; 020C7140 0600a0e1
	bl       Sub_020E0EFC             ; 020C7144 6c6700eb
	cmp      r7, r0                   ; 020C7148 000057e1
	bne      .loc_020C7160            ; 020C714C 0300001a
	add      r0, r6, #1               ; 020C7150 010086e2
	bl       Sub_020E0EFC             ; 020C7154 686700eb
	mov      r5, r0                   ; 020C7158 0050a0e1
	b        .loc_020C7174            ; 020C715C 040000ea
.loc_020C7160:
	add      r0, r4, #1               ; 020C7160 010084e2
	lsl      r0, r0, #0x10            ; 020C7164 0008a0e1
	asr      r4, r0, #0x10            ; 020C7168 4048a0e1
	cmp      r4, #6                   ; 020C716C 060054e3
	blt      .loc_020C713C            ; 020C7170 f1ffffba
.loc_020C7174:
	mov      r0, r5                   ; 020C7174 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020C7178 f880bde8


Sub_020C717C::
; Contains a loop
; arm at 0x020C717C, 0x64 bytes
; calls: Sub_020E0F10
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020C717C f0412de9
	mov      r8, r0                   ; 020C7180 0080a0e1
	mov      r7, r1                   ; 020C7184 0170a0e1
	mvn      r5, #0                   ; 020C7188 0050e0e3
	mov      r4, #0                   ; 020C718C 0040a0e3
.loc_020C7190:
	lsl      r6, r4, #2               ; 020C7190 0461a0e1
	mov      r0, r6                   ; 020C7194 0600a0e1
	bl       Sub_020E0F10             ; 020C7198 5c6700eb
	cmp      r8, r0                   ; 020C719C 000058e1
	bne      .loc_020C71C4            ; 020C71A0 0700001a
	add      r0, r6, #1               ; 020C71A4 010086e2
	bl       Sub_020E0F10             ; 020C71A8 586700eb
	strh     r0, [r7]                 ; 020C71AC b000c7e1
	add      r0, r6, #2               ; 020C71B0 020086e2
	bl       Sub_020E0F10             ; 020C71B4 556700eb
	strh     r0, [r7, #2]             ; 020C71B8 b200c7e1
	mov      r5, #0                   ; 020C71BC 0050a0e3
	b        .loc_020C71D8            ; 020C71C0 040000ea
.loc_020C71C4:
	add      r0, r4, #1               ; 020C71C4 010084e2
	lsl      r0, r0, #0x10            ; 020C71C8 0008a0e1
	asr      r4, r0, #0x10            ; 020C71CC 4048a0e1
	cmp      r4, #6                   ; 020C71D0 060054e3
	blt      .loc_020C7190            ; 020C71D4 edffffba
.loc_020C71D8:
	mov      r0, r5                   ; 020C71D8 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020C71DC f081bde8


Sub_020C71E0::
; Contains a loop
; arm at 0x020C71E0, 0x50 bytes
; calls: Sub_020E0F24
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C71E0 f8402de9
	mov      r7, r0                   ; 020C71E4 0070a0e1
	mvn      r5, #0                   ; 020C71E8 0050e0e3
	mov      r4, #0                   ; 020C71EC 0040a0e3
.loc_020C71F0:
	lsl      r6, r4, #2               ; 020C71F0 0461a0e1
	mov      r0, r6                   ; 020C71F4 0600a0e1
	bl       Sub_020E0F24             ; 020C71F8 496700eb
	cmp      r7, r0                   ; 020C71FC 000057e1
	bne      .loc_020C7214            ; 020C7200 0300001a
	add      r0, r6, #1               ; 020C7204 010086e2
	bl       Sub_020E0F24             ; 020C7208 456700eb
	mov      r5, r0                   ; 020C720C 0050a0e1
	b        .loc_020C7228            ; 020C7210 040000ea
.loc_020C7214:
	add      r0, r4, #1               ; 020C7214 010084e2
	lsl      r0, r0, #0x10            ; 020C7218 0008a0e1
	asr      r4, r0, #0x10            ; 020C721C 4048a0e1
	cmp      r4, #7                   ; 020C7220 070054e3
	blt      .loc_020C71F0            ; 020C7224 f1ffffba
.loc_020C7228:
	mov      r0, r5                   ; 020C7228 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020C722C f880bde8


Sub_020C7230::
; Contains a loop
; arm at 0x020C7230, 0x64 bytes
; calls: Sub_020E0F38
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020C7230 f0412de9
	mov      r8, r0                   ; 020C7234 0080a0e1
	mov      r7, r1                   ; 020C7238 0170a0e1
	mvn      r5, #0                   ; 020C723C 0050e0e3
	mov      r4, #0                   ; 020C7240 0040a0e3
.loc_020C7244:
	lsl      r6, r4, #2               ; 020C7244 0461a0e1
	mov      r0, r6                   ; 020C7248 0600a0e1
	bl       Sub_020E0F38             ; 020C724C 396700eb
	cmp      r8, r0                   ; 020C7250 000058e1
	bne      .loc_020C7278            ; 020C7254 0700001a
	add      r0, r6, #1               ; 020C7258 010086e2
	bl       Sub_020E0F38             ; 020C725C 356700eb
	strh     r0, [r7]                 ; 020C7260 b000c7e1
	add      r0, r6, #2               ; 020C7264 020086e2
	bl       Sub_020E0F38             ; 020C7268 326700eb
	strh     r0, [r7, #2]             ; 020C726C b200c7e1
	mov      r5, #0                   ; 020C7270 0050a0e3
	b        .loc_020C728C            ; 020C7274 040000ea
.loc_020C7278:
	add      r0, r4, #1               ; 020C7278 010084e2
	lsl      r0, r0, #0x10            ; 020C727C 0008a0e1
	asr      r4, r0, #0x10            ; 020C7280 4048a0e1
	cmp      r4, #0x21                ; 020C7284 210054e3
	blt      .loc_020C7244            ; 020C7288 edffffba
.loc_020C728C:
	mov      r0, r5                   ; 020C728C 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020C7290 f081bde8


UiBuildItemList::
; Uses multiply instructions
; Contains a loop
; arm at 0x020C7294, 0x38C bytes
; calls: InventoryGetCount, InventoryItemIsNew, InventoryGetCountB, HeapAlloc, AllocCountInc, ItemGetRecord, MsgGetStringBank7, Sub_020E9CAC ...
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C7294 f84f2de9
	sub      sp, sp, #0x20            ; 020C7298 20d04de2
	movs     sl, r1                   ; 020C729C 01a0b0e1
	mov      r6, r0                   ; 020C72A0 0060a0e1
	str      r2, [sp]                 ; 020C72A4 00208de5
	moveq    r5, #0                   ; 020C72A8 0050a003
	moveq    fp, #0x18                ; 020C72AC 18b0a003
	beq      .loc_020C7310            ; 020C72B0 1600000a
	cmp      sl, #1                   ; 020C72B4 01005ae3
	moveq    r5, #0x18                ; 020C72B8 1850a003
	moveq    fp, #0x84                ; 020C72BC 84b0a003
	beq      .loc_020C7310            ; 020C72C0 1200000a
	cmp      sl, #2                   ; 020C72C4 02005ae3
	moveq    r5, #0x9c                ; 020C72C8 9c50a003
	moveq    fp, #0x46                ; 020C72CC 46b0a003
	beq      .loc_020C7310            ; 020C72D0 0e00000a
	cmp      sl, #3                   ; 020C72D4 03005ae3
	moveq    r5, #0xe2                ; 020C72D8 e250a003
	moveq    fp, #0x3c                ; 020C72DC 3cb0a003
	beq      .loc_020C7310            ; 020C72E0 0a00000a
	cmp      sl, #4                   ; 020C72E4 04005ae3
	ldreq    r5, [pc, #0x324]         ; 020C72E8 24539f05
	moveq    fp, #0xfd                ; 020C72EC fdb0a003
	beq      .loc_020C7310            ; 020C72F0 0600000a
	cmp      sl, #5                   ; 020C72F4 05005ae3
	ldreq    r5, [pc, #0x318]         ; 020C72F8 18539f05
	moveq    fp, #0xfd                ; 020C72FC fdb0a003
	beq      .loc_020C7310            ; 020C7300 0200000a
	cmp      sl, #6                   ; 020C7304 06005ae3
	moveq    r5, #0x318               ; 020C7308 c65fa003
	moveq    fp, #0xa1                ; 020C730C a1b0a003
.loc_020C7310:
	mov      r0, #0                   ; 020C7310 0000a0e3
	cmp      sl, #4                   ; 020C7314 04005ae3
	str      r0, [sp, #0x18]          ; 020C7318 18008de5
	bne      .loc_020C7374            ; 020C731C 1400001a
	ldr      r4, [sp, #0x18]          ; 020C7320 18409de5
	cmp      fp, #0                   ; 020C7324 00005be3
	ble      .loc_020C73B4            ; 020C7328 210000da
.loc_020C732C:
	add      r0, r5, r4               ; 020C732C 040085e0
	bl       InventoryGetCount        ; 020C7330 7498ffeb
	cmp      r0, #0                   ; 020C7334 000050e3
	ble      .loc_020C735C            ; 020C7338 070000da
	add      r0, r5, r4               ; 020C733C 040085e0
	bl       InventoryItemIsNew       ; 020C7340 9798ffeb
	cmp      r0, #0                   ; 020C7344 000050e3
	ldreq    r0, [sp, #0x18]          ; 020C7348 18009d05
	addeq    r0, r0, #1               ; 020C734C 01008002
	lsleq    r0, r0, #0x10            ; 020C7350 0008a001
	asreq    r0, r0, #0x10            ; 020C7354 4008a001
	streq    r0, [sp, #0x18]          ; 020C7358 18008d05
.loc_020C735C:
	add      r0, r4, #1               ; 020C735C 010084e2
	lsl      r0, r0, #0x10            ; 020C7360 0008a0e1
	cmp      fp, r0, asr #16          ; 020C7364 40085be1
	asr      r4, r0, #0x10            ; 020C7368 4048a0e1
	bgt      .loc_020C732C            ; 020C736C eeffffca
	b        .loc_020C73B4            ; 020C7370 0f0000ea
.loc_020C7374:
	ldr      r4, [sp, #0x18]          ; 020C7374 18409de5
	cmp      fp, #0                   ; 020C7378 00005be3
	ble      .loc_020C73B4            ; 020C737C 0c0000da
.loc_020C7380:
	add      r0, r5, r4               ; 020C7380 040085e0
	bl       InventoryGetCountB       ; 020C7384 0c98ffeb
	cmp      r0, #0                   ; 020C7388 000050e3
	ldrne    r0, [sp, #0x18]          ; 020C738C 18009d15
	addne    r0, r0, #1               ; 020C7390 01008012
	lslne    r0, r0, #0x10            ; 020C7394 0008a011
	asrne    r0, r0, #0x10            ; 020C7398 4008a011
	strne    r0, [sp, #0x18]          ; 020C739C 18008d15
	add      r0, r4, #1               ; 020C73A0 010084e2
	lsl      r0, r0, #0x10            ; 020C73A4 0008a0e1
	cmp      fp, r0, asr #16          ; 020C73A8 40085be1
	asr      r4, r0, #0x10            ; 020C73AC 4048a0e1
	bgt      .loc_020C7380            ; 020C73B0 f2ffffca
.loc_020C73B4:
	ldr      r0, [sp, #0x18]          ; 020C73B4 18009de5
	cmp      r0, #0                   ; 020C73B8 000050e3
	beq      .loc_020C7608            ; 020C73BC 9100000a
	mov      r1, #0x1c                ; 020C73C0 1c10a0e3
	mul      r1, r0, r1               ; 020C73C4 900101e0
	ldr      r0, [pc, #0x24c]         ; 020C73C8 4c029fe5
	mov      r2, #4                   ; 020C73CC 0420a0e3
	ldr      r0, [r0]                 ; 020C73D0 000090e5
	bl       HeapAlloc                ; 020C73D4 bc84fdeb
	str      r0, [sp, #0xc]           ; 020C73D8 0c008de5
	cmp      r0, #0                   ; 020C73DC 000050e3
	beq      .loc_020C73E8            ; 020C73E0 0000000a
	bl       AllocCountInc            ; 020C73E4 4bcbfeeb
.loc_020C73E8:
	ldr      r1, [r6, #0x8c]          ; 020C73E8 8c1096e5
	mov      r8, #0                   ; 020C73EC 0080a0e3
	ldr      r0, [sp, #0xc]           ; 020C73F0 0c009de5
	str      r8, [sp, #0x14]          ; 020C73F4 14808de5
	str      r0, [r1, #0x1c4]         ; 020C73F8 c40181e5
	cmp      fp, #0                   ; 020C73FC 00005be3
	ble      .loc_020C7608            ; 020C7400 800000da
	sub      r0, sl, #1               ; 020C7404 01004ae2
	sub      r1, sl, #4               ; 020C7408 04104ae2
	lsl      r0, r0, #0x10            ; 020C740C 0008a0e1
	lsl      r1, r1, #0x10            ; 020C7410 0118a0e1
	asr      r0, r0, #0x10            ; 020C7414 4008a0e1
	asr      r1, r1, #0x10            ; 020C7418 4118a0e1
	lsl      r0, r0, #0x10            ; 020C741C 0008a0e1
	lsr      r0, r0, #0x10            ; 020C7420 2008a0e1
	lsl      r1, r1, #0x10            ; 020C7424 0118a0e1
	str      r0, [sp, #8]             ; 020C7428 08008de5
	lsr      r0, r1, #0x10            ; 020C742C 2108a0e1
	str      r0, [sp, #4]             ; 020C7430 04008de5
	mvn      r0, #0                   ; 020C7434 0000e0e3
	str      r0, [sp, #0x1c]          ; 020C7438 1c008de5
.loc_020C743C:
	add      r6, r5, r8               ; 020C743C 086085e0
	cmp      sl, #4                   ; 020C7440 04005ae3
	mov      r4, #0                   ; 020C7444 0040a0e3
	mov      r0, r6                   ; 020C7448 0600a0e1
	bne      .loc_020C7474            ; 020C744C 0800001a
	bl       InventoryGetCount        ; 020C7450 2c98ffeb
	mov      sb, r0                   ; 020C7454 0090a0e1
	cmp      sb, #0                   ; 020C7458 000059e3
	ble      .loc_020C7480            ; 020C745C 070000da
	mov      r0, r6                   ; 020C7460 0600a0e1
	bl       InventoryItemIsNew       ; 020C7464 4e98ffeb
	cmp      r0, #0                   ; 020C7468 000050e3
	moveq    r4, #1                   ; 020C746C 0140a003
	b        .loc_020C7480            ; 020C7470 020000ea
.loc_020C7474:
	bl       InventoryGetCountB       ; 020C7474 d097ffeb
	movs     sb, r0                   ; 020C7478 0090b0e1
	movne    r4, #1                   ; 020C747C 0140a013
.loc_020C7480:
	cmp      r4, #1                   ; 020C7480 010054e3
	bne      .loc_020C75F4            ; 020C7484 5a00001a
	ldr      r1, [sp, #0x14]          ; 020C7488 14109de5
	mov      r0, #0x1c                ; 020C748C 1c00a0e3
	mul      r2, r1, r0               ; 020C7490 910002e0
	ldr      r0, [sp, #0xc]           ; 020C7494 0c009de5
	strh     r6, [r0, r2]             ; 020C7498 b26080e1
	add      r7, r0, r2               ; 020C749C 027080e0
	strh     sb, [r7, #2]             ; 020C74A0 b290c7e1
	mov      r0, #0                   ; 020C74A4 0000a0e3
	strh     r0, [r7, #4]             ; 020C74A8 b400c7e1
	strh     r0, [r7, #6]             ; 020C74AC b600c7e1
	strh     r0, [r7, #8]             ; 020C74B0 b800c7e1
	strh     r0, [r7, #0xa]           ; 020C74B4 ba00c7e1
	mov      r0, r6                   ; 020C74B8 0600a0e1
	bl       ItemGetRecord            ; 020C74BC 0895ffeb
	mov      r4, r0                   ; 020C74C0 0040a0e1
	ldrsh    r0, [r4, #4]             ; 020C74C4 f400d4e1
	bl       MsgGetStringBank7        ; 020C74C8 e9fb00eb
	add      r1, r7, #0xe             ; 020C74CC 0e1087e2
	mov      r2, #0xe                 ; 020C74D0 0e20a0e3
	bl       Sub_020E9CAC             ; 020C74D4 f48900eb
	ldr      r0, [sp, #8]             ; 020C74D8 08009de5
	cmp      r0, #1                   ; 020C74DC 010050e3
	bhi      .loc_020C7598            ; 020C74E0 2c00008a
	mov      r0, r6                   ; 020C74E4 0600a0e1
	bl       ItemCountEquipped        ; 020C74E8 eb97ffeb
	lsl      r0, r0, #0x10            ; 020C74EC 0008a0e1
	sub      r0, sb, r0, asr #16      ; 020C74F0 400849e0
	lsl      r0, r0, #0x10            ; 020C74F4 0008a0e1
	asrs     r0, r0, #0x10            ; 020C74F8 4008b0e1
	movmi    r0, #0                   ; 020C74FC 0000a043
	strh     r0, [r7, #4]             ; 020C7500 b400c7e1
	ldr      r1, [sp]                 ; 020C7504 00109de5
	ldr      r0, [sp, #0x1c]          ; 020C7508 1c009de5
	cmp      r1, r0                   ; 020C750C 000051e1
	beq      .loc_020C7558            ; 020C7510 1000000a
	mov      r0, r1                   ; 020C7514 0100a0e1
	bl       SpeciesGetInfo           ; 020C7518 ae94ffeb
	ldr      r0, [r0]                 ; 020C751C 000090e5
	lsl      r1, r6, #0x10            ; 020C7520 0618a0e1
	ldrsb    r0, [r0, #3]             ; 020C7524 d300d0e1
	str      r0, [sp, #0x10]          ; 020C7528 10008de5
	asr      r0, r1, #0x10            ; 020C752C 4108a0e1
	bl       ItemGetRecord            ; 020C7530 eb94ffeb
	mov      r4, r0                   ; 020C7534 0040a0e1
	ldr      r0, [r4, #0xc]           ; 020C7538 0c0094e5
	mov      r1, #1                   ; 020C753C 0110a0e3
	ldrh     r2, [r0, #2]             ; 020C7540 b220d0e1
	ldr      r0, [sp, #0x10]          ; 020C7544 10009de5
	tst      r2, r1, lsl r0           ; 020C7548 110012e1
	ldrheq   r0, [r7, #6]             ; 020C754C b600d701
	orreq    r0, r0, #1               ; 020C7550 01008003
	strheq   r0, [r7, #6]             ; 020C7554 b600c701
.loc_020C7558:
	cmp      sl, #1                   ; 020C7558 01005ae3
	ldr      r0, [r4, #0xc]           ; 020C755C 0c0094e5
	ldrh     r0, [r0]                 ; 020C7560 b000d0e1
	strh     r0, [r7, #8]             ; 020C7564 b800c7e1
	bne      .loc_020C7578            ; 020C7568 0200001a
	ldr      r0, [r4, #0xc]           ; 020C756C 0c0094e5
	ldrh     r0, [r0, #4]             ; 020C7570 b400d0e1
	b        .loc_020C7588            ; 020C7574 030000ea
.loc_020C7578:
	cmp      sl, #2                   ; 020C7578 02005ae3
	bne      .loc_020C7598            ; 020C757C 0500001a
	ldr      r0, [r4, #0xc]           ; 020C7580 0c0094e5
	ldrh     r0, [r0, #6]             ; 020C7584 b600d0e1
.loc_020C7588:
	strh     r0, [r7, #0xa]           ; 020C7588 ba00c7e1
	ldr      r0, [r4, #0xc]           ; 020C758C 0c0094e5
	ldrh     r0, [r0, #0xc]           ; 020C7590 bc00d0e1
	strh     r0, [r7, #0xc]           ; 020C7594 bc00c7e1
.loc_020C7598:
	ldr      r0, [sp, #4]             ; 020C7598 04009de5
	cmp      r0, #1                   ; 020C759C 010050e3
	bhi      .loc_020C75B8            ; 020C75A0 0400008a
	mov      r0, sl                   ; 020C75A4 0a00a0e1
	lsl      r1, r6, #0x10            ; 020C75A8 0618a0e1
	asr      r1, r1, #0x10            ; 020C75AC 4118a0e1
	bl       Sub_020C7620             ; 020C75B0 1a0000eb
	strh     r0, [r7, #6]             ; 020C75B4 b600c7e1
.loc_020C75B8:
	cmp      sl, #3                   ; 020C75B8 03005ae3
	bne      .loc_020C75E0            ; 020C75BC 0700001a
	lsl      r0, r6, #0x10            ; 020C75C0 0608a0e1
	asr      r0, r0, #0x10            ; 020C75C4 4008a0e1
	bl       UiSub_020C8BAC           ; 020C75C8 770500eb
	sub      r0, sb, r0               ; 020C75CC 000049e0
	lsl      r0, r0, #0x10            ; 020C75D0 0008a0e1
	asrs     r0, r0, #0x10            ; 020C75D4 4008b0e1
	movmi    r0, #0                   ; 020C75D8 0000a043
	strh     r0, [r7, #4]             ; 020C75DC b400c7e1
.loc_020C75E0:
	ldr      r0, [sp, #0x14]          ; 020C75E0 14009de5
	add      r0, r0, #1               ; 020C75E4 010080e2
	lsl      r0, r0, #0x10            ; 020C75E8 0008a0e1
	asr      r0, r0, #0x10            ; 020C75EC 4008a0e1
	str      r0, [sp, #0x14]          ; 020C75F0 14008de5
.loc_020C75F4:
	add      r0, r8, #1               ; 020C75F4 010088e2
	lsl      r0, r0, #0x10            ; 020C75F8 0008a0e1
	cmp      fp, r0, asr #16          ; 020C75FC 40085be1
	asr      r8, r0, #0x10            ; 020C7600 4088a0e1
	bgt      .loc_020C743C            ; 020C7604 8cffffca
.loc_020C7608:
	ldr      r0, [sp, #0x18]          ; 020C7608 18009de5
	add      sp, sp, #0x20            ; 020C760C 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C7610 f88fbde8
	.word    0x0000011E          ; 020C7614
	.word    0x0000021B          ; 020C7618
	.word    0x02173614          ; 020C761C


Sub_020C7620::
; General logic (not yet identified)
; arm at 0x020C7620, 0x88 bytes
; calls: Sub_0210CE1C, Sub_0210CD64, ItemGetRecord, InventoryItemIsNew
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C7620 38402de9
	mov      r4, r1                   ; 020C7624 0140a0e1
	cmp      r0, #5                   ; 020C7628 050050e3
	mov      r5, #0                   ; 020C762C 0050a0e3
	bne      .loc_020C7670            ; 020C7630 0e00001a
	mov      r0, r4                   ; 020C7634 0400a0e1
	bl       Sub_0210CE1C             ; 020C7638 f71501eb
	cmp      r0, #1                   ; 020C763C 010050e3
	bne      .loc_020C7668            ; 020C7640 0800001a
	mov      r0, r4                   ; 020C7644 0400a0e1
	bl       Sub_0210CD64             ; 020C7648 c51501eb
	mov      r4, r0                   ; 020C764C 0040a0e1
	bl       ItemGetRecord            ; 020C7650 a394ffeb
	ldr      r0, [r0, #0xc]           ; 020C7654 0c0090e5
	ldrsh    r0, [r0]                 ; 020C7658 f000d0e1
	cmp      r0, #1                   ; 020C765C 010050e3
	bne      .loc_020C76A0            ; 020C7660 0e00001a
	b        .loc_020C7690            ; 020C7664 090000ea
.loc_020C7668:
	orr      r5, r5, #2               ; 020C7668 025085e3
	b        .loc_020C76A0            ; 020C766C 0b0000ea
.loc_020C7670:
	cmp      r0, #4                   ; 020C7670 040050e3
	bne      .loc_020C76A0            ; 020C7674 0900001a
	mov      r0, r4                   ; 020C7678 0400a0e1
	bl       ItemGetRecord            ; 020C767C 9894ffeb
	ldr      r0, [r0, #0xc]           ; 020C7680 0c0090e5
	ldrsh    r0, [r0]                 ; 020C7684 f000d0e1
	cmp      r0, #1                   ; 020C7688 010050e3
	bne      .loc_020C76A0            ; 020C768C 0300001a
.loc_020C7690:
	mov      r0, r4                   ; 020C7690 0400a0e1
	bl       InventoryItemIsNew       ; 020C7694 c297ffeb
	cmp      r0, #1                   ; 020C7698 010050e3
	orrne    r5, r5, #4               ; 020C769C 04508513
.loc_020C76A0:
	mov      r0, r5                   ; 020C76A0 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020C76A4 3880bde8


MenuSub_020C76A8::
; Contains a loop
; arm at 0x020C76A8, 0xBC bytes
; calls: InventoryGetCountB
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C76A8 f8402de9
	cmp      r1, #0                   ; 020C76AC 000051e3
	moveq    r5, #0                   ; 020C76B0 0050a003
	moveq    r4, #0x18                ; 020C76B4 1840a003
	beq      .loc_020C7718            ; 020C76B8 1600000a
	cmp      r1, #1                   ; 020C76BC 010051e3
	moveq    r5, #0x18                ; 020C76C0 1850a003
	moveq    r4, #0x84                ; 020C76C4 8440a003
	beq      .loc_020C7718            ; 020C76C8 1200000a
	cmp      r1, #2                   ; 020C76CC 020051e3
	moveq    r5, #0x9c                ; 020C76D0 9c50a003
	moveq    r4, #0x46                ; 020C76D4 4640a003
	beq      .loc_020C7718            ; 020C76D8 0e00000a
	cmp      r1, #3                   ; 020C76DC 030051e3
	moveq    r5, #0xe2                ; 020C76E0 e250a003
	moveq    r4, #0x3c                ; 020C76E4 3c40a003
	beq      .loc_020C7718            ; 020C76E8 0a00000a
	cmp      r1, #4                   ; 020C76EC 040051e3
	ldreq    r5, [pc, #0x64]          ; 020C76F0 64509f05
	moveq    r4, #0                   ; 020C76F4 0040a003
	beq      .loc_020C7718            ; 020C76F8 0600000a
	cmp      r1, #5                   ; 020C76FC 050051e3
	ldreq    r5, [pc, #0x58]          ; 020C7700 58509f05
	moveq    r4, #0xfd                ; 020C7704 fd40a003
	beq      .loc_020C7718            ; 020C7708 0200000a
	cmp      r1, #6                   ; 020C770C 060051e3
	moveq    r5, #0x318               ; 020C7710 c65fa003
	moveq    r4, #0xa1                ; 020C7714 a140a003
.loc_020C7718:
	mov      r7, #0                   ; 020C7718 0070a0e3
	mov      r6, r7                   ; 020C771C 0760a0e1
	cmp      r4, #0                   ; 020C7720 000054e3
	ble      .loc_020C7754            ; 020C7724 0a0000da
.loc_020C7728:
	add      r0, r5, r6               ; 020C7728 060085e0
	bl       InventoryGetCountB       ; 020C772C 2297ffeb
	cmp      r0, #0                   ; 020C7730 000050e3
	addne    r0, r7, #1               ; 020C7734 01008712
	lslne    r0, r0, #0x10            ; 020C7738 0008a011
	asrne    r7, r0, #0x10            ; 020C773C 4078a011
	add      r0, r6, #1               ; 020C7740 010086e2
	lsl      r0, r0, #0x10            ; 020C7744 0008a0e1
	cmp      r4, r0, asr #16          ; 020C7748 400854e1
	asr      r6, r0, #0x10            ; 020C774C 4068a0e1
	bgt      .loc_020C7728            ; 020C7750 f4ffffca
.loc_020C7754:
	mov      r0, r7                   ; 020C7754 0700a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020C7758 f880bde8
	.word    0x0000011E          ; 020C775C
	.word    0x0000021B          ; 020C7760


Sub_020C7764::
; Leaf function (calls nothing)
; arm at 0x020C7764, 0x24 bytes
; called from 2 known site(s)
	.arm
	ldrsh    r1, [r1]                 ; 020C7764 f010d1e1
	ldrsh    r0, [r0]                 ; 020C7768 f000d0e1
	cmp      r0, r1                   ; 020C776C 010050e1
	movlt    r0, #1                   ; 020C7770 0100a0b3
	bxlt     lr                       ; 020C7774 1eff2fb1
	movgt    r0, #1                   ; 020C7778 0100a0c3
	movle    r0, #0                   ; 020C777C 0000a0d3
	rsb      r0, r0, #0               ; 020C7780 000060e2
	bx       lr                       ; 020C7784 1eff2fe1


Sub_020C7788::
; Leaf function (calls nothing)
; arm at 0x020C7788, 0x14 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 020C7788 08c09fe5
	add      r0, r0, #0xe             ; 020C778C 0e0080e2
	add      r1, r1, #0xe             ; 020C7790 0e1081e2
	bx       ip                       ; 020C7794 1cff2fe1
	; func pointer -> Strlen_020CABAC
	.word    0x020CABAC          ; 020C7798


Sub_020C779C::
; Leaf function (calls nothing)
; arm at 0x020C779C, 0x24 bytes
; called from 3 known site(s)
	.arm
	ldrsh    r1, [r1, #0xa]           ; 020C779C fa10d1e1
	ldrsh    r0, [r0, #0xa]           ; 020C77A0 fa00d0e1
	cmp      r0, r1                   ; 020C77A4 010050e1
	movlt    r0, #1                   ; 020C77A8 0100a0b3
	bxlt     lr                       ; 020C77AC 1eff2fb1
	movgt    r0, #1                   ; 020C77B0 0100a0c3
	movle    r0, #0                   ; 020C77B4 0000a0d3
	rsb      r0, r0, #0               ; 020C77B8 000060e2
	bx       lr                       ; 020C77BC 1eff2fe1


Sub_020C77C0::
; Leaf function (calls nothing)
; arm at 0x020C77C0, 0x24 bytes
; called from 2 known site(s)
	.arm
	ldrsh    r1, [r1, #0xc]           ; 020C77C0 fc10d1e1
	ldrsh    r0, [r0, #0xc]           ; 020C77C4 fc00d0e1
	cmp      r0, r1                   ; 020C77C8 010050e1
	movlt    r0, #1                   ; 020C77CC 0100a0b3
	bxlt     lr                       ; 020C77D0 1eff2fb1
	movgt    r0, #1                   ; 020C77D4 0100a0c3
	movle    r0, #0                   ; 020C77D8 0000a0d3
	rsb      r0, r0, #0               ; 020C77DC 000060e2
	bx       lr                       ; 020C77E0 1eff2fe1


Sub_020C77E4::
; General logic (not yet identified)
; arm at 0x020C77E4, 0x58 bytes
; calls: Sub_020C779C, Sub_020C77C0, Sub_020C7788
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C77E4 38402de9
	mov      r5, r0                   ; 020C77E8 0050a0e1
	mov      r4, r1                   ; 020C77EC 0140a0e1
	ldrsh    r3, [r4, #8]             ; 020C77F0 f830d4e1
	ldrsh    r2, [r5, #8]             ; 020C77F4 f820d5e1
	cmp      r2, r3                   ; 020C77F8 030052e1
	movgt    r0, #1                   ; 020C77FC 0100a0c3
	popgt    {r3, r4, r5, pc}         ; 020C7800 3880bdc8
	mvnlt    r0, #0                   ; 020C7804 0000e0b3
	poplt    {r3, r4, r5, pc}         ; 020C7808 3880bdb8
	bl       Sub_020C779C             ; 020C780C e2ffffeb
	cmp      r0, #0                   ; 020C7810 000050e3
	popne    {r3, r4, r5, pc}         ; 020C7814 3880bd18
	mov      r0, r5                   ; 020C7818 0500a0e1
	mov      r1, r4                   ; 020C781C 0410a0e1
	bl       Sub_020C77C0             ; 020C7820 e6ffffeb
	cmp      r0, #0                   ; 020C7824 000050e3
	popne    {r3, r4, r5, pc}         ; 020C7828 3880bd18
	mov      r0, r5                   ; 020C782C 0500a0e1
	mov      r1, r4                   ; 020C7830 0410a0e1
	bl       Sub_020C7788             ; 020C7834 d3ffffeb
	pop      {r3, r4, r5, pc}         ; 020C7838 3880bde8


Sub_020C783C::
; General logic (not yet identified)
; arm at 0x020C783C, 0x28 bytes
; calls: Sub_020C779C, Sub_020C7764
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C783C 38402de9
	mov      r5, r0                   ; 020C7840 0050a0e1
	mov      r4, r1                   ; 020C7844 0140a0e1
	bl       Sub_020C779C             ; 020C7848 d3ffffeb
	cmp      r0, #0                   ; 020C784C 000050e3
	popne    {r3, r4, r5, pc}         ; 020C7850 3880bd18
	mov      r0, r5                   ; 020C7854 0500a0e1
	mov      r1, r4                   ; 020C7858 0410a0e1
	bl       Sub_020C7764             ; 020C785C c0ffffeb
	pop      {r3, r4, r5, pc}         ; 020C7860 3880bde8


Sub_020C7864::
; General logic (not yet identified)
; arm at 0x020C7864, 0x3C bytes
; calls: Sub_020C779C, Sub_020C77C0, Sub_020C7764
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C7864 38402de9
	mov      r5, r0                   ; 020C7868 0050a0e1
	mov      r4, r1                   ; 020C786C 0140a0e1
	bl       Sub_020C779C             ; 020C7870 c9ffffeb
	cmp      r0, #0                   ; 020C7874 000050e3
	popne    {r3, r4, r5, pc}         ; 020C7878 3880bd18
	mov      r0, r5                   ; 020C787C 0500a0e1
	mov      r1, r4                   ; 020C7880 0410a0e1
	bl       Sub_020C77C0             ; 020C7884 cdffffeb
	cmp      r0, #0                   ; 020C7888 000050e3
	popne    {r3, r4, r5, pc}         ; 020C788C 3880bd18
	mov      r0, r5                   ; 020C7890 0500a0e1
	mov      r1, r4                   ; 020C7894 0410a0e1
	bl       Sub_020C7764             ; 020C7898 b1ffffeb
	pop      {r3, r4, r5, pc}         ; 020C789C 3880bde8


Sub_020C78A0::
; General logic (not yet identified)
; arm at 0x020C78A0, 0x100 bytes
; calls: HeapAlloc, AllocCountInc, Sub_0201A5E8, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020C78A0 f8402de9
	mov      r6, r1                   ; 020C78A4 0160a0e1
	mov      r1, r6                   ; 020C78A8 0610a0e1
	mov      r7, r0                   ; 020C78AC 0070a0e1
	mov      r5, r2                   ; 020C78B0 0250a0e1
	clz      r1, r1                   ; 020C78B4 111f6fe1
	rsb      r0, r1, #0x1f            ; 020C78B8 1f0061e2
	cmp      r0, #0                   ; 020C78BC 000050e3
	bgt      .loc_020C78CC            ; 020C78C0 010000ca
	mov      r1, #4                   ; 020C78C4 0410a0e3
	b        .loc_020C78E4            ; 020C78C8 050000ea
.loc_020C78CC:
	mov      r0, r6                   ; 020C78CC 0600a0e1
	clz      r0, r0                   ; 020C78D0 100f6fe1
	rsb      r0, r0, #0x1f            ; 020C78D4 1f0060e2
	add      r0, r0, #1               ; 020C78D8 010080e2
	lsl      r0, r0, #2               ; 020C78DC 0001a0e1
	lsl      r1, r0, #1               ; 020C78E0 8010a0e1
.loc_020C78E4:
	ldr      r0, [pc, #0xa0]          ; 020C78E4 a0009fe5
	mov      r2, #4                   ; 020C78E8 0420a0e3
	ldr      r0, [r0]                 ; 020C78EC 000090e5
	bl       HeapAlloc                ; 020C78F0 7583fdeb
	movs     r4, r0                   ; 020C78F4 0040b0e1
	beq      .loc_020C7900            ; 020C78F8 0000000a
	bl       AllocCountInc            ; 020C78FC 05cafeeb
.loc_020C7900:
	cmp      r5, #2                   ; 020C7900 020055e3
	bne      .loc_020C7918            ; 020C7904 0300001a
	str      r4, [sp]                 ; 020C7908 00408de5
	ldr      r0, [r7, #0x8c]          ; 020C790C 8c0097e5
	; func pointer
	ldr      r3, [pc, #0x78]          ; 020C7910 78309fe5
	b        .loc_020C795C            ; 020C7914 100000ea
.loc_020C7918:
	cmp      r5, #1                   ; 020C7918 010055e3
	bne      .loc_020C7930            ; 020C791C 0300001a
	str      r4, [sp]                 ; 020C7920 00408de5
	ldr      r0, [r7, #0x8c]          ; 020C7924 8c0097e5
	; func pointer
	ldr      r3, [pc, #0x64]          ; 020C7928 64309fe5
	b        .loc_020C795C            ; 020C792C 0a0000ea
.loc_020C7930:
	cmp      r5, #3                   ; 020C7930 030055e3
	bne      .loc_020C7948            ; 020C7934 0300001a
	str      r4, [sp]                 ; 020C7938 00408de5
	ldr      r0, [r7, #0x8c]          ; 020C793C 8c0097e5
	; func pointer
	ldr      r3, [pc, #0x50]          ; 020C7940 50309fe5
	b        .loc_020C795C            ; 020C7944 040000ea
.loc_020C7948:
	cmp      r5, #4                   ; 020C7948 040055e3
	bne      .loc_020C796C            ; 020C794C 0600001a
	str      r4, [sp]                 ; 020C7950 00408de5
	ldr      r0, [r7, #0x8c]          ; 020C7954 8c0097e5
	; func pointer
	ldr      r3, [pc, #0x3c]          ; 020C7958 3c309fe5
.loc_020C795C:
	ldr      r0, [r0, #0x1c4]         ; 020C795C c40190e5
	mov      r1, r6                   ; 020C7960 0610a0e1
	mov      r2, #0x1c                ; 020C7964 1c20a0e3
	bl       Sub_0201A5E8             ; 020C7968 1e4bfdeb
.loc_020C796C:
	cmp      r4, #0                   ; 020C796C 000054e3
	beq      .loc_020C7978            ; 020C7970 0000000a
	bl       AllocCountDec            ; 020C7974 edc9feeb
.loc_020C7978:
	ldr      r0, [pc, #0xc]           ; 020C7978 0c009fe5
	mov      r1, r4                   ; 020C797C 0410a0e1
	ldr      r0, [r0]                 ; 020C7980 000090e5
	bl       HeapFree                 ; 020C7984 5c83fdeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020C7988 f880bde8
	.word    0x02173614          ; 020C798C
	; func pointer -> Sub_020C77E4
	.word    0x020C77E4          ; 020C7990
	; func pointer -> Sub_020C7788
	.word    0x020C7788          ; 020C7994
	; func pointer -> Sub_020C783C
	.word    0x020C783C          ; 020C7998
	; func pointer -> Sub_020C7864
	.word    0x020C7864          ; 020C799C


MenuSub_020C79A0::
; Leaf function (calls nothing)
; arm at 0x020C79A0, 0x1C bytes
; called from 4 known site(s)
	.arm
	ldr      r3, [r0, #0x8c]          ; 020C79A0 8c3090e5
	mov      r2, r1                   ; 020C79A4 0120a0e1
	add      r1, r3, #0x200           ; 020C79A8 021c83e2
	ldrsh    r1, [r1, #0x10]          ; 020C79AC f011d1e1
	; func pointer
	ldr      ip, [pc]                 ; 020C79B0 00c09fe5
	bx       ip                       ; 020C79B4 1cff2fe1
	; func pointer -> Sub_020C78A0
	.word    0x020C78A0          ; 020C79B8


MenuSub_020C79BC::
; Uses multiply instructions
; Contains a loop
; arm at 0x020C79BC, 0x188 bytes
; calls: UiBuildItemList, MenuSub_020C79A0, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020C79BC f04f2de9
	sub      sp, sp, #0xc             ; 020C79C0 0cd04de2
	ldrsh    r4, [r1, #0x4e]          ; 020C79C4 fe44d1e1
	ldrsh    r3, [r1, #0x50]          ; 020C79C8 f035d1e1
	ldrsh    r1, [r1, #0xc]           ; 020C79CC fc10d1e1
	mov      r7, r0                   ; 020C79D0 0070a0e1
	str      r2, [sp]                 ; 020C79D4 00208de5
	str      r1, [sp, #4]             ; 020C79D8 04108de5
	strh     r4, [sp, #8]             ; 020C79DC b840cde1
	strh     r3, [sp, #0xa]           ; 020C79E0 ba30cde1
	mov      r8, #0                   ; 020C79E4 0080a0e3
.loc_020C79E8:
	add      r0, r8, #1               ; 020C79E8 010088e2
	lsl      r1, r0, #0x10            ; 020C79EC 0018a0e1
	mvn      r5, #0x62                ; 020C79F0 6250e0e3
	ldr      r2, [sp, #4]             ; 020C79F4 04209de5
	mov      r0, r7                   ; 020C79F8 0700a0e1
	asr      r1, r1, #0x10            ; 020C79FC 4118a0e1
	add      r6, r5, #0x62            ; 020C7A00 626085e2
	bl       UiBuildItemList          ; 020C7A04 22feffeb
	mov      r4, r0                   ; 020C7A08 0040a0e1
	ldr      r1, [r7, #0x8c]          ; 020C7A0C 8c1097e5
	cmp      r4, #1                   ; 020C7A10 010054e3
	add      r0, r1, #0x200           ; 020C7A14 020c81e2
	strh     r4, [r0, #0x10]          ; 020C7A18 b041c0e1
	ble      .loc_020C7A3C            ; 020C7A1C 060000da
	cmp      r8, #0                   ; 020C7A20 000058e3
	mov      r0, r7                   ; 020C7A24 0700a0e1
	bne      .loc_020C7A34            ; 020C7A28 0100001a
	mov      r1, #3                   ; 020C7A2C 0310a0e3
	b        .loc_020C7A38            ; 020C7A30 000000ea
.loc_020C7A34:
	mov      r1, #4                   ; 020C7A34 0410a0e3
.loc_020C7A38:
	bl       MenuSub_020C79A0         ; 020C7A38 d8ffffeb
.loc_020C7A3C:
	ldr      r1, [r7, #0x8c]          ; 020C7A3C 8c1097e5
	mov      r2, #0                   ; 020C7A40 0020a0e3
	mov      r0, r2                   ; 020C7A44 0200a0e1
	cmp      r4, #0                   ; 020C7A48 000054e3
	ldr      r3, [r1, #0x1c4]         ; 020C7A4C c43191e5
	ble      .loc_020C7AD4            ; 020C7A50 1f0000da
	add      r1, sp, #8               ; 020C7A54 08108de2
	lsl      sb, r8, #1               ; 020C7A58 8890a0e1
	ldrsh    ip, [r1, sb]             ; 020C7A5C f9c091e1
	mov      fp, r2                   ; 020C7A60 02b0a0e1
	mov      sb, #0x1c                ; 020C7A64 1c90a0e3
.loc_020C7A68:
	mul      sl, r0, sb               ; 020C7A68 90090ae0
	add      lr, r3, sl               ; 020C7A6C 0ae083e0
	ldrsh    sl, [r3, sl]             ; 020C7A70 faa093e1
	mov      r1, fp                   ; 020C7A74 0b10a0e1
	cmp      sl, ip                   ; 020C7A78 0c005ae1
	ldrsheq  sl, [lr, #4]             ; 020C7A7C f4a0de01
	addeq    sl, sl, #1               ; 020C7A80 01a08a02
	strheq   sl, [lr, #4]             ; 020C7A84 b4a0ce01
	ldrsh    sl, [lr, #4]             ; 020C7A88 f4a0dee1
	cmp      sl, #0                   ; 020C7A8C 00005ae3
	beq      .loc_020C7AA0            ; 020C7A90 0200000a
	ldrh     sl, [lr, #6]             ; 020C7A94 b6a0dee1
	tst      sl, #1                   ; 020C7A98 01001ae3
	beq      .loc_020C7AA4            ; 020C7A9C 0000000a
.loc_020C7AA0:
	mov      r1, #1                   ; 020C7AA0 0110a0e3
.loc_020C7AA4:
	cmp      r1, #0                   ; 020C7AA4 000051e3
	bne      .loc_020C7AC0            ; 020C7AA8 0400001a
	ldrsh    r1, [lr, #0xa]           ; 020C7AAC fa10dee1
	cmp      r5, r1                   ; 020C7AB0 010055e1
	ldrshlt  r6, [lr]                 ; 020C7AB4 f060deb1
	movlt    r5, r1                   ; 020C7AB8 0150a0b1
	movlt    r2, #1                   ; 020C7ABC 0120a0b3
.loc_020C7AC0:
	add      r0, r0, #1               ; 020C7AC0 010080e2
	lsl      r0, r0, #0x10            ; 020C7AC4 0008a0e1
	cmp      r4, r0, asr #16          ; 020C7AC8 400854e1
	asr      r0, r0, #0x10            ; 020C7ACC 4008a0e1
	bgt      .loc_020C7A68            ; 020C7AD0 e4ffffca
.loc_020C7AD4:
	cmp      r2, #1                   ; 020C7AD4 010052e3
	ldreq    r0, [sp]                 ; 020C7AD8 00009d05
	lsl      r1, r8, #1               ; 020C7ADC 8810a0e1
	strheq   r6, [r0, r1]             ; 020C7AE0 b1608001
	ldrne    r0, [sp]                 ; 020C7AE4 00009d15
	mvnne    r2, #0                   ; 020C7AE8 0020e013
	strhne   r2, [r0, r1]             ; 020C7AEC b1208011
	ldr      r0, [r7, #0x8c]          ; 020C7AF0 8c0097e5
	ldr      r4, [r0, #0x1c4]         ; 020C7AF4 c44190e5
	cmp      r4, #0                   ; 020C7AF8 000054e3
	beq      .loc_020C7B24            ; 020C7AFC 0800000a
	beq      .loc_020C7B08            ; 020C7B00 0000000a
	bl       AllocCountDec            ; 020C7B04 89c9feeb
.loc_020C7B08:
	ldr      r0, [pc, #0x30]          ; 020C7B08 30009fe5
	mov      r1, r4                   ; 020C7B0C 0410a0e1
	ldr      r0, [r0]                 ; 020C7B10 000090e5
	bl       HeapFree                 ; 020C7B14 f882fdeb
	ldr      r0, [r7, #0x8c]          ; 020C7B18 8c0097e5
	mov      r1, #0                   ; 020C7B1C 0010a0e3
	str      r1, [r0, #0x1c4]         ; 020C7B20 c41180e5
.loc_020C7B24:
	add      r0, r8, #1               ; 020C7B24 010088e2
	lsl      r0, r0, #0x10            ; 020C7B28 0008a0e1
	asr      r8, r0, #0x10            ; 020C7B2C 4088a0e1
	cmp      r8, #2                   ; 020C7B30 020058e3
	blt      .loc_020C79E8            ; 020C7B34 abffffba
	add      sp, sp, #0xc             ; 020C7B38 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020C7B3C f08fbde8
	.word    0x02173614          ; 020C7B40


Sub_020C7B44::
; General logic (not yet identified)
; arm at 0x020C7B44, 0xBC bytes
; calls: ItemGetRecord
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C7B44 38402de9
	movs     r5, r0                   ; 020C7B48 0050b0e1
	mov      r4, r1                   ; 020C7B4C 0140a0e1
	mvneq    r0, #0                   ; 020C7B50 0000e003
	popeq    {r3, r4, r5, pc}         ; 020C7B54 3880bd08
	ldrsh    r0, [r5, #0x30]          ; 020C7B58 f003d5e1
	strh     r0, [r4, #4]             ; 020C7B5C b400c4e1
	ldrsh    r0, [r5, #0x32]          ; 020C7B60 f203d5e1
	strh     r0, [r4, #6]             ; 020C7B64 b600c4e1
	ldrsh    r0, [r5, #0x34]          ; 020C7B68 f403d5e1
	strh     r0, [r4, #8]             ; 020C7B6C b800c4e1
	ldrsh    r0, [r5, #0x4e]          ; 020C7B70 fe04d5e1
	strh     r0, [r4]                 ; 020C7B74 b000c4e1
	cmn      r0, #1                   ; 020C7B78 010070e3
	moveq    r0, #0                   ; 020C7B7C 0000a003
	strheq   r0, [r4, #0xa]           ; 020C7B80 ba00c401
	strheq   r0, [r4, #0xe]           ; 020C7B84 be00c401
	beq      .loc_020C7BB0            ; 020C7B88 0800000a
	bl       ItemGetRecord            ; 020C7B8C 5493ffeb
	ldr      r1, [r0, #0xc]           ; 020C7B90 0c1090e5
	ldrh     r1, [r1, #4]             ; 020C7B94 b410d1e1
	strh     r1, [r4, #0xa]           ; 020C7B98 ba10c4e1
	ldr      r1, [r0, #0xc]           ; 020C7B9C 0c1090e5
	ldrh     r1, [r1, #6]             ; 020C7BA0 b610d1e1
	strh     r1, [r4, #0xe]           ; 020C7BA4 be10c4e1
	ldr      r0, [r0, #0xc]           ; 020C7BA8 0c0090e5
	ldrh     r0, [r0, #8]             ; 020C7BAC b800d0e1
.loc_020C7BB0:
	strh     r0, [r4, #0x12]          ; 020C7BB0 b201c4e1
	ldrsh    r0, [r5, #0x50]          ; 020C7BB4 f005d5e1
	strh     r0, [r4, #2]             ; 020C7BB8 b200c4e1
	cmn      r0, #1                   ; 020C7BBC 010070e3
	moveq    r0, #0                   ; 020C7BC0 0000a003
	strheq   r0, [r4, #0xc]           ; 020C7BC4 bc00c401
	strheq   r0, [r4, #0x10]          ; 020C7BC8 b001c401
	beq      .loc_020C7BF4            ; 020C7BCC 0800000a
	bl       ItemGetRecord            ; 020C7BD0 4393ffeb
	ldr      r1, [r0, #0xc]           ; 020C7BD4 0c1090e5
	ldrh     r1, [r1, #4]             ; 020C7BD8 b410d1e1
	strh     r1, [r4, #0xc]           ; 020C7BDC bc10c4e1
	ldr      r1, [r0, #0xc]           ; 020C7BE0 0c1090e5
	ldrh     r1, [r1, #6]             ; 020C7BE4 b610d1e1
	strh     r1, [r4, #0x10]          ; 020C7BE8 b011c4e1
	ldr      r0, [r0, #0xc]           ; 020C7BEC 0c0090e5
	ldrh     r0, [r0, #8]             ; 020C7BF0 b800d0e1
.loc_020C7BF4:
	strh     r0, [r4, #0x14]          ; 020C7BF4 b401c4e1
	mov      r0, #0                   ; 020C7BF8 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020C7BFC 3880bde8


Sub_020C7C00::
; General logic (not yet identified)
; arm at 0x020C7C00, 0xA4 bytes
; calls: Sub_020CA6B4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020C7C00 08402de9
	mov      ip, #0                   ; 020C7C04 00c0a0e3
	mov      r3, ip                   ; 020C7C08 0c30a0e1
	cmp      r1, #0                   ; 020C7C0C 000051e3
	beq      .loc_020C7C8C            ; 020C7C10 1d00000a
	ldr      r1, [r1]                 ; 020C7C14 001091e5
	ldrh     r3, [r1, #0xe]           ; 020C7C18 be30d1e1
	lsl      r3, r3, #0x10            ; 020C7C1C 0338a0e1
	lsr      r3, r3, #0x1f            ; 020C7C20 a33fa0e1
	cmp      r3, #1                   ; 020C7C24 010053e3
	ldrh     r3, [r1, #0xe]           ; 020C7C28 be30d1e1
	orreq    ip, ip, #1               ; 020C7C2C 01c08c03
	lsl      r3, r3, #0x11            ; 020C7C30 8338a0e1
	lsr      r3, r3, #0x1f            ; 020C7C34 a33fa0e1
	cmp      r3, #1                   ; 020C7C38 010053e3
	ldrh     r3, [r1, #0xe]           ; 020C7C3C be30d1e1
	orreq    ip, ip, #2               ; 020C7C40 02c08c03
	lsl      r3, r3, #0x12            ; 020C7C44 0339a0e1
	lsr      r3, r3, #0x1f            ; 020C7C48 a33fa0e1
	cmp      r3, #1                   ; 020C7C4C 010053e3
	ldrh     r3, [r1, #0xe]           ; 020C7C50 be30d1e1
	orreq    ip, ip, #4               ; 020C7C54 04c08c03
	lsl      r3, r3, #0x13            ; 020C7C58 8339a0e1
	lsr      r3, r3, #0x1f            ; 020C7C5C a33fa0e1
	cmp      r3, #1                   ; 020C7C60 010053e3
	ldrh     r3, [r1, #0xe]           ; 020C7C64 be30d1e1
	ldrh     r1, [r1, #0xe]           ; 020C7C68 be10d1e1
	orreq    ip, ip, #8               ; 020C7C6C 08c08c03
	lsl      r3, r3, #0x14            ; 020C7C70 033aa0e1
	lsl      r1, r1, #0x18            ; 020C7C74 011ca0e1
	lsr      r3, r3, #0x1f            ; 020C7C78 a33fa0e1
	cmp      r3, #1                   ; 020C7C7C 010053e3
	lsr      r1, r1, #0x1c            ; 020C7C80 211ea0e1
	orreq    ip, ip, #0x10            ; 020C7C84 10c08c03
	and      r3, r1, #0xff            ; 020C7C88 ff3001e2
.loc_020C7C8C:
	ldr      r1, [r0, #0x2c]          ; 020C7C8C 2c1090e5
	ldr      r0, [r0, #0x20]          ; 020C7C90 200090e5
	add      r1, r2, r1               ; 020C7C94 011082e0
	mov      r2, ip                   ; 020C7C98 0c20a0e1
	bl       Sub_020CA6B4             ; 020C7C9C 840a00eb
	pop      {r3, pc}                 ; 020C7CA0 0880bde8


Sub_020C7CA4::
; General logic (not yet identified)
; arm at 0x020C7CA4, 0x98 bytes
; calls: Sub_020CA6B4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020C7CA4 08402de9
	ldr      r1, [r1, #0xc]           ; 020C7CA8 0c1091e5
	ldr      lr, [r0, #0x2c]          ; 020C7CAC 2ce090e5
	ldrh     ip, [r1, #8]             ; 020C7CB0 b8c0d1e1
	mov      r3, #0                   ; 020C7CB4 0030a0e3
	ldr      r0, [r0, #0x20]          ; 020C7CB8 200090e5
	lsl      ip, ip, #0x10            ; 020C7CBC 0cc8a0e1
	lsr      ip, ip, #0x1f            ; 020C7CC0 accfa0e1
	cmp      ip, #1                   ; 020C7CC4 01005ce3
	ldrh     ip, [r1, #8]             ; 020C7CC8 b8c0d1e1
	orreq    r3, r3, #1               ; 020C7CCC 01308303
	lsl      ip, ip, #0x11            ; 020C7CD0 8cc8a0e1
	lsr      ip, ip, #0x1f            ; 020C7CD4 accfa0e1
	cmp      ip, #1                   ; 020C7CD8 01005ce3
	ldrh     ip, [r1, #8]             ; 020C7CDC b8c0d1e1
	orreq    r3, r3, #2               ; 020C7CE0 02308303
	lsl      ip, ip, #0x12            ; 020C7CE4 0cc9a0e1
	lsr      ip, ip, #0x1f            ; 020C7CE8 accfa0e1
	cmp      ip, #1                   ; 020C7CEC 01005ce3
	ldrh     ip, [r1, #8]             ; 020C7CF0 b8c0d1e1
	orreq    r3, r3, #4               ; 020C7CF4 04308303
	lsl      ip, ip, #0x13            ; 020C7CF8 8cc9a0e1
	lsr      ip, ip, #0x1f            ; 020C7CFC accfa0e1
	cmp      ip, #1                   ; 020C7D00 01005ce3
	ldrh     ip, [r1, #8]             ; 020C7D04 b8c0d1e1
	ldrh     r1, [r1, #8]             ; 020C7D08 b810d1e1
	orreq    r3, r3, #8               ; 020C7D0C 08308303
	lsl      ip, ip, #0x14            ; 020C7D10 0ccaa0e1
	lsr      ip, ip, #0x1f            ; 020C7D14 accfa0e1
	cmp      ip, #1                   ; 020C7D18 01005ce3
	lsl      r1, r1, #0x18            ; 020C7D1C 011ca0e1
	lsr      ip, r1, #0x1c            ; 020C7D20 21cea0e1
	orreq    r3, r3, #0x10            ; 020C7D24 10308303
	add      r1, r2, lr               ; 020C7D28 0e1082e0
	mov      r2, r3                   ; 020C7D2C 0320a0e1
	and      r3, ip, #0xff            ; 020C7D30 ff300ce2
	bl       Sub_020CA6B4             ; 020C7D34 5e0a00eb
	pop      {r3, pc}                 ; 020C7D38 0880bde8


MenuSub_020C7D3C::
; Contains a loop
; arm at 0x020C7D3C, 0xF4 bytes
; calls: SpeciesGetInfo
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020C7D3C 10402de9
	cmp      r0, #0                   ; 020C7D40 000050e3
	mov      r4, #0                   ; 020C7D44 0040a0e3
	bne      .loc_020C7DD0            ; 020C7D48 2000001a
	cmp      r1, #0                   ; 020C7D4C 000051e3
	bne      .loc_020C7D8C            ; 020C7D50 0d00001a
	mov      r3, r4                   ; 020C7D54 0430a0e1
	mvn      r1, #0                   ; 020C7D58 0010e0e3
.loc_020C7D5C:
	add      r0, r2, r3, lsl #1       ; 020C7D5C 830082e0
	ldrsh    r0, [r0, #0x46]          ; 020C7D60 f604d0e1
	cmp      r0, r1                   ; 020C7D64 010050e1
	addne    r0, r4, #1               ; 020C7D68 01008412
	lslne    r0, r0, #0x10            ; 020C7D6C 0008a011
	asrne    r4, r0, #0x10            ; 020C7D70 4048a011
	add      r0, r3, #1               ; 020C7D74 010083e2
	lsl      r0, r0, #0x10            ; 020C7D78 0008a0e1
	asr      r3, r0, #0x10            ; 020C7D7C 4038a0e1
	cmp      r3, #4                   ; 020C7D80 040053e3
	blt      .loc_020C7D5C            ; 020C7D84 f4ffffba
	b        .loc_020C7E28            ; 020C7D88 260000ea
.loc_020C7D8C:
	mov      r0, r3                   ; 020C7D8C 0300a0e1
	bl       SpeciesGetInfo           ; 020C7D90 9092ffeb
	ldr      r2, [r0]                 ; 020C7D94 002090e5
	mov      r3, r4                   ; 020C7D98 0430a0e1
	mvn      r1, #0                   ; 020C7D9C 0010e0e3
.loc_020C7DA0:
	add      r0, r2, r3, lsl #1       ; 020C7DA0 830082e0
	ldrsh    r0, [r0, #0x1e]          ; 020C7DA4 fe01d0e1
	cmp      r0, r1                   ; 020C7DA8 010050e1
	addne    r0, r4, #1               ; 020C7DAC 01008412
	lslne    r0, r0, #0x10            ; 020C7DB0 0008a011
	asrne    r4, r0, #0x10            ; 020C7DB4 4048a011
	add      r0, r3, #1               ; 020C7DB8 010083e2
	lsl      r0, r0, #0x10            ; 020C7DBC 0008a0e1
	asr      r3, r0, #0x10            ; 020C7DC0 4038a0e1
	cmp      r3, #4                   ; 020C7DC4 040053e3
	blt      .loc_020C7DA0            ; 020C7DC8 f4ffffba
	b        .loc_020C7E28            ; 020C7DCC 150000ea
.loc_020C7DD0:
	cmp      r0, #1                   ; 020C7DD0 010050e3
	bne      .loc_020C7E28            ; 020C7DD4 1300001a
	lsl      r0, r3, #0x10            ; 020C7DD8 0308a0e1
	asr      r0, r0, #0x10            ; 020C7DDC 4008a0e1
	cmp      r1, #0                   ; 020C7DE0 000051e3
	ldrsheq  r0, [r2, #0xc]           ; 020C7DE4 fc00d201
	bl       SpeciesGetInfo           ; 020C7DE8 7a92ffeb
	mov      r4, #0                   ; 020C7DEC 0040a0e3
	ldr      r2, [r0]                 ; 020C7DF0 002090e5
	mov      r3, r4                   ; 020C7DF4 0430a0e1
	mvn      r1, #0                   ; 020C7DF8 0010e0e3
.loc_020C7DFC:
	add      r0, r2, r3, lsl #1       ; 020C7DFC 830082e0
	ldrsh    r0, [r0, #0x16]          ; 020C7E00 f601d0e1
	cmp      r0, r1                   ; 020C7E04 010050e1
	addne    r0, r4, #1               ; 020C7E08 01008412
	lslne    r0, r0, #0x10            ; 020C7E0C 0008a011
	asrne    r4, r0, #0x10            ; 020C7E10 4048a011
	add      r0, r3, #1               ; 020C7E14 010083e2
	lsl      r0, r0, #0x10            ; 020C7E18 0008a0e1
	asr      r3, r0, #0x10            ; 020C7E1C 4038a0e1
	cmp      r3, #4                   ; 020C7E20 040053e3
	blt      .loc_020C7DFC            ; 020C7E24 f4ffffba
.loc_020C7E28:
	mov      r0, r4                   ; 020C7E28 0400a0e1
	pop      {r4, pc}                 ; 020C7E2C 1080bde8


MenuSub_020C7E30::
; Leaf function (calls nothing)
; arm at 0x020C7E30, 0x20 bytes
; called from 3 known site(s)
	.arm
	cmp      r0, #0                   ; 020C7E30 000050e3
	mvneq    r0, #0                   ; 020C7E34 0000e003
	bxeq     lr                       ; 020C7E38 1eff2f01
	cmp      r1, #0                   ; 020C7E3C 000051e3
	strheq   r2, [r0, #0x4e]          ; 020C7E40 be24c001
	strhne   r2, [r0, #0x50]          ; 020C7E44 b025c011
	mov      r0, #0                   ; 020C7E48 0000a0e3
	bx       lr                       ; 020C7E4C 1eff2fe1


UiBackgroundLoad::
; General logic (not yet identified)
; arm at 0x020C7E50, 0xAC bytes
; calls: UiSub_020B8010, Sub_0208AC90
; called from 51 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020C7E50 78402de9
	sub      sp, sp, #4               ; 020C7E54 04d04de2
	mov      r6, r0                   ; 020C7E58 0060a0e1
	ldr      r0, [r6, #0x40]          ; 020C7E5C 400096e5
	mov      r5, r1                   ; 020C7E60 0150a0e1
	ldrh     r1, [r0]                 ; 020C7E64 b010d0e1
	mov      r4, r2                   ; 020C7E68 0240a0e1
	mvn      r0, #0                   ; 020C7E6C 0000e0e3
	tst      r1, #1                   ; 020C7E70 010011e3
	addeq    sp, sp, #4               ; 020C7E74 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 020C7E78 7880bd08
	ldr      r1, [r6, #0x20]          ; 020C7E7C 201096e5
	ldr      r0, [r6, #0x28]          ; 020C7E80 280096e5
	lsl      r1, r1, #0x10            ; 020C7E84 0118a0e1
	lsl      r2, r0, #0x10            ; 020C7E88 0028a0e1
	asr      r3, r2, #0x10            ; 020C7E8C 4238a0e1
	mov      r0, r5                   ; 020C7E90 0500a0e1
	asr      r1, r1, #0x10            ; 020C7E94 4118a0e1
	mov      r2, #3                   ; 020C7E98 0320a0e3
	bl       UiSub_020B8010           ; 020C7E9C 5bc0ffeb
	ldr      r0, [r6, #0x20]          ; 020C7EA0 200096e5
	mov      r2, #0                   ; 020C7EA4 0020a0e3
	cmp      r0, #1                   ; 020C7EA8 010050e3
	ldrsb    r0, [r5, #7]             ; 020C7EAC d700d5e1
	moveq    r2, #2                   ; 020C7EB0 0220a003
	cmp      r0, #0                   ; 020C7EB4 000050e3
	bne      .loc_020C7EF0            ; 020C7EB8 0c00001a
	mov      r0, #0x6000              ; 020C7EBC 060aa0e3
	str      r0, [sp]                 ; 020C7EC0 00008de5
	ldr      r1, [r6, #0x28]          ; 020C7EC4 281096e5
	orr      r0, r2, #4               ; 020C7EC8 040082e3
	lsl      r1, r1, #0x14            ; 020C7ECC 011aa0e1
	lsr      r1, r1, #0x10            ; 020C7ED0 2118a0e1
	add      r1, r1, #8               ; 020C7ED4 081081e2
	mov      r2, #8                   ; 020C7ED8 0820a0e3
	mov      r3, #1                   ; 020C7EDC 0130a0e3
	bl       Sub_0208AC90             ; 020C7EE0 6a0bffeb
	ldr      r1, [r6, #0x8c]          ; 020C7EE4 8c1096e5
	add      r1, r1, r4, lsl #2       ; 020C7EE8 041181e0
	str      r0, [r1, #0x184]         ; 020C7EEC 840181e5
.loc_020C7EF0:
	mov      r0, #0                   ; 020C7EF0 0000a0e3
	add      sp, sp, #4               ; 020C7EF4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020C7EF8 7880bde8


UiBackgroundFree::
; General logic (not yet identified)
; arm at 0x020C7EFC, 0x40 bytes
; calls: PaletteAnimStop
; called from 51 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C7EFC 38402de9
	mov      r5, r0                   ; 020C7F00 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020C7F04 8c0095e5
	mov      r4, r1                   ; 020C7F08 0140a0e1
	add      r0, r0, r4, lsl #2       ; 020C7F0C 040180e0
	ldr      r0, [r0, #0x184]         ; 020C7F10 840190e5
	mvn      r1, #0                   ; 020C7F14 0010e0e3
	cmp      r0, #0                   ; 020C7F18 000050e3
	beq      .loc_020C7F34            ; 020C7F1C 0400000a
	bl       PaletteAnimStop          ; 020C7F20 260cffeb
	ldr      r0, [r5, #0x8c]          ; 020C7F24 8c0095e5
	mov      r1, #0                   ; 020C7F28 0010a0e3
	add      r0, r0, r4, lsl #2       ; 020C7F2C 040180e0
	str      r1, [r0, #0x184]         ; 020C7F30 841180e5
.loc_020C7F34:
	mov      r0, r1                   ; 020C7F34 0100a0e1
	pop      {r3, r4, r5, pc}         ; 020C7F38 3880bde8


MenuSub_020C7F3C::
; General logic (not yet identified)
; arm at 0x020C7F3C, 0x114 bytes
; calls: UiScreenGetTask
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 020C7F3C 08402de9
	cmp      r1, #0                   ; 020C7F40 000051e3
	bne      .loc_020C7F64            ; 020C7F44 0600001a
	bl       UiScreenGetTask          ; 020C7F48 d6ceffeb
	cmp      r0, #0                   ; 020C7F4C 000050e3
	ldrne    r1, [r0, #0x40]          ; 020C7F50 40109015
	ldrhne   r0, [r1]                 ; 020C7F54 b000d111
	orrne    r0, r0, #0x100           ; 020C7F58 010c8013
	strhne   r0, [r1]                 ; 020C7F5C b000c111
	pop      {r3, pc}                 ; 020C7F60 0880bde8
.loc_020C7F64:
	cmp      r1, #1                   ; 020C7F64 010051e3
	bne      .loc_020C7F94            ; 020C7F68 0900001a
	rsb      r0, r0, #1               ; 020C7F6C 010060e2
	lsl      r0, r0, #0x10            ; 020C7F70 0008a0e1
	asr      r0, r0, #0x10            ; 020C7F74 4008a0e1
	bl       UiScreenGetTask          ; 020C7F78 caceffeb
	cmp      r0, #0                   ; 020C7F7C 000050e3
	ldrne    r1, [r0, #0x40]          ; 020C7F80 40109015
	ldrhne   r0, [r1]                 ; 020C7F84 b000d111
	orrne    r0, r0, #0x100           ; 020C7F88 010c8013
	strhne   r0, [r1]                 ; 020C7F8C b000c111
	pop      {r3, pc}                 ; 020C7F90 0880bde8
.loc_020C7F94:
	cmp      r1, #2                   ; 020C7F94 020051e3
	bne      .loc_020C7FC0            ; 020C7F98 0800001a
	bl       UiScreenGetTask          ; 020C7F9C c1ceffeb
	cmp      r0, #0                   ; 020C7FA0 000050e3
	popeq    {r3, pc}                 ; 020C7FA4 0880bd08
	ldr      r2, [r0, #0x40]          ; 020C7FA8 402090e5
	ldr      r0, [pc, #0x98]          ; 020C7FAC 98009fe5
	ldrh     r1, [r2]                 ; 020C7FB0 b010d2e1
	and      r0, r1, r0               ; 020C7FB4 000001e0
	strh     r0, [r2]                 ; 020C7FB8 b000c2e1
	pop      {r3, pc}                 ; 020C7FBC 0880bde8
.loc_020C7FC0:
	cmp      r1, #3                   ; 020C7FC0 030051e3
	bne      .loc_020C7FF8            ; 020C7FC4 0b00001a
	rsb      r0, r0, #1               ; 020C7FC8 010060e2
	lsl      r0, r0, #0x10            ; 020C7FCC 0008a0e1
	asr      r0, r0, #0x10            ; 020C7FD0 4008a0e1
	bl       UiScreenGetTask          ; 020C7FD4 b3ceffeb
	cmp      r0, #0                   ; 020C7FD8 000050e3
	popeq    {r3, pc}                 ; 020C7FDC 0880bd08
	ldr      r2, [r0, #0x40]          ; 020C7FE0 402090e5
	ldr      r0, [pc, #0x60]          ; 020C7FE4 60009fe5
	ldrh     r1, [r2]                 ; 020C7FE8 b010d2e1
	and      r0, r1, r0               ; 020C7FEC 000001e0
	strh     r0, [r2]                 ; 020C7FF0 b000c2e1
	pop      {r3, pc}                 ; 020C7FF4 0880bde8
.loc_020C7FF8:
	cmp      r1, #4                   ; 020C7FF8 040051e3
	bne      .loc_020C801C            ; 020C7FFC 0600001a
	bl       UiScreenGetTask          ; 020C8000 a8ceffeb
	cmp      r0, #0                   ; 020C8004 000050e3
	ldrne    r1, [r0, #0x40]          ; 020C8008 40109015
	ldrhne   r0, [r1]                 ; 020C800C b000d111
	orrne    r0, r0, #0x40            ; 020C8010 40008013
	strhne   r0, [r1]                 ; 020C8014 b000c111
	pop      {r3, pc}                 ; 020C8018 0880bde8
.loc_020C801C:
	cmp      r1, #5                   ; 020C801C 050051e3
	popne    {r3, pc}                 ; 020C8020 0880bd18
	rsb      r0, r0, #1               ; 020C8024 010060e2
	lsl      r0, r0, #0x10            ; 020C8028 0008a0e1
	asr      r0, r0, #0x10            ; 020C802C 4008a0e1
	bl       UiScreenGetTask          ; 020C8030 9cceffeb
	cmp      r0, #0                   ; 020C8034 000050e3
	ldrne    r1, [r0, #0x40]          ; 020C8038 40109015
	ldrhne   r0, [r1]                 ; 020C803C b000d111
	orrne    r0, r0, #0x40            ; 020C8040 40008013
	strhne   r0, [r1]                 ; 020C8044 b000c111
	pop      {r3, pc}                 ; 020C8048 0880bde8
	.word    0x0000FEFF          ; 020C804C


UiSub_020C8050::
; Contains a loop
; arm at 0x020C8050, 0x8C bytes
; calls: UiSub_020E0F4C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020C8050 f0472de9
	mov      r8, r0                   ; 020C8054 0080a0e1
	mov      r7, r1                   ; 020C8058 0170a0e1
	mov      r6, r2                   ; 020C805C 0260a0e1
	mvn      r4, #0                   ; 020C8060 0040e0e3
	mov      sl, #0                   ; 020C8064 00a0a0e3
.loc_020C8068:
	lsl      r5, sl, #2               ; 020C8068 0a51a0e1
	mov      r0, r5                   ; 020C806C 0500a0e1
	bl       UiSub_020E0F4C           ; 020C8070 b56300eb
	mov      sb, r0                   ; 020C8074 0090a0e1
	add      r0, r5, #1               ; 020C8078 010085e2
	bl       UiSub_020E0F4C           ; 020C807C b26300eb
	cmp      sb, r8                   ; 020C8080 080059e1
	cmpeq    r0, r7                   ; 020C8084 07005001
	bne      .loc_020C80B0            ; 020C8088 0800001a
	add      r0, r5, #2               ; 020C808C 020085e2
	bl       UiSub_020E0F4C           ; 020C8090 ad6300eb
	mov      r4, r0                   ; 020C8094 0040a0e1
	add      r0, r5, #3               ; 020C8098 030085e2
	bl       UiSub_020E0F4C           ; 020C809C aa6300eb
	strh     r4, [r6]                 ; 020C80A0 b040c6e1
	strh     r0, [r6, #2]             ; 020C80A4 b200c6e1
	mov      r4, #0                   ; 020C80A8 0040a0e3
	b        .loc_020C80C4            ; 020C80AC 040000ea
.loc_020C80B0:
	add      r0, sl, #1               ; 020C80B0 01008ae2
	lsl      r0, r0, #0x10            ; 020C80B4 0008a0e1
	asr      sl, r0, #0x10            ; 020C80B8 40a8a0e1
	cmp      sl, #0x13                ; 020C80BC 13005ae3
	blt      .loc_020C8068            ; 020C80C0 e8ffffba
.loc_020C80C4:
	cmn      r4, #1                   ; 020C80C4 010074e3
	moveq    r0, #0                   ; 020C80C8 0000a003
	strheq   r0, [r6]                 ; 020C80CC b000c601
	strheq   r0, [r6, #2]             ; 020C80D0 b200c601
	mov      r0, r4                   ; 020C80D4 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020C80D8 f087bde8


UiMsgSlotLoad::
; Allocates a message slot, stores it in the UI context table
; (ctx+0x8C)[+0x18C + index*4], then loads a message pack into it.  Returns 0,
; or -1 when no slot is free.
; arm at 0x020C80DC, 0x50 bytes, class: format
; calls: MsgAllocSlot, MsgLoadPack
; called from 44 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020C80DC 38402de9
	mov      r5, r0                   ; 020C80E0 0050a0e1
	mov      r4, r1                   ; 020C80E4 0140a0e1
	bl       MsgAllocSlot             ; 020C80E8 3676ffeb
	ldr      r1, [r5, #0x8c]          ; 020C80EC 8c1095e5
	add      r1, r1, r4, lsl #2       ; 020C80F0 041181e0
	str      r0, [r1, #0x18c]         ; 020C80F4 8c0181e5
	ldr      r1, [r5, #0x8c]          ; 020C80F8 8c1095e5
	mvn      r0, #0                   ; 020C80FC 0000e0e3
	add      r1, r1, r4, lsl #2       ; 020C8100 041181e0
	ldr      r2, [r1, #0x18c]         ; 020C8104 8c2191e5
	cmp      r2, r0                   ; 020C8108 000052e1
	popeq    {r3, r4, r5, pc}         ; 020C810C 3880bd08
	mov      r1, #1                   ; 020C8110 0110a0e3
	mov      r0, r2                   ; 020C8114 0200a0e1
	mov      r3, r1                   ; 020C8118 0130a0e1
	mov      r2, #0xd                 ; 020C811C 0d20a0e3
	bl       MsgLoadPack              ; 020C8120 4c75ffeb
	mov      r0, #0                   ; 020C8124 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020C8128 3880bde8

