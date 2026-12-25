; display/display_020D3048.s  0x020D3048-0x020DC7A0  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_020D3048::
; General logic (not yet identified)
; arm at 0x020D3048, 0x50 bytes, class: display
; calls: Thunk_0207B41C, Display_02083B54, Sub_020E285C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D3048 10402de9
	sub      sp, sp, #8               ; 020D304C 08d04de2
	mov      r4, r0                   ; 020D3050 0040a0e1
	ldr      r0, [r4, #0x40]          ; 020D3054 400094e5
	ldrh     r0, [r0]                 ; 020D3058 b000d0e1
	tst      r0, #0x8000              ; 020D305C 020910e3
	beq      .loc_020D3068            ; 020D3060 0000000a
	bl       Thunk_0207B41C           ; 020D3064 eca0feeb
.loc_020D3068:
	bl       Display_02083B54         ; 020D3068 b9c2feeb
	mov      r0, #0x1f                ; 020D306C 1f00a0e3
	str      r0, [sp]                 ; 020D3070 00008de5
	ldr      r1, [r4, #0x4c]          ; 020D3074 4c1094e5
	add      r0, sp, #0               ; 020D3078 00008de2
	ldrsh    r2, [r1]                 ; 020D307C f020d1e1
	mov      r1, #0                   ; 020D3080 0010a0e3
	strh     r2, [sp, #4]             ; 020D3084 b420cde1
	strh     r1, [sp, #6]             ; 020D3088 b610cde1
	bl       Sub_020E285C             ; 020D308C f23d00eb
	add      sp, sp, #8               ; 020D3090 08d08de2
	pop      {r4, pc}                 ; 020D3094 1080bde8


Display_020D3098::
; General logic (not yet identified)
; arm at 0x020D3098, 0x24 bytes, class: display
; calls: TaskGetCurrent, Sub_020E2CB0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D3098 10402de9
	bl       TaskGetCurrent           ; 020D309C 2798feeb
	mov      r4, r0                   ; 020D30A0 0040a0e1
	bl       Sub_020E2CB0             ; 020D30A4 013f00eb
	cmp      r0, #1                   ; 020D30A8 010050e3
	ldreq    r0, [r4, #0x8c]          ; 020D30AC 8c009405
	moveq    r1, #0x21                ; 020D30B0 2110a003
	streq    r1, [r0, #0x1d8]         ; 020D30B4 d8118005
	pop      {r4, pc}                 ; 020D30B8 1080bde8


Display_020D30BC::
; General logic (not yet identified)
; arm at 0x020D30BC, 0x48 bytes, class: display
; calls: TaskGetCurrent, ModeChange, Thunk_0207B418
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D30BC 10402de9
	bl       TaskGetCurrent           ; 020D30C0 1e98feeb
	mov      r4, r0                   ; 020D30C4 0040a0e1
	mov      r0, #9                   ; 020D30C8 0900a0e3
	bl       ModeChange               ; 020D30CC 8ec2feeb
	ldr      r0, [r4, #0x40]          ; 020D30D0 400094e5
	ldrh     r0, [r0]                 ; 020D30D4 b000d0e1
	tst      r0, #0x8000              ; 020D30D8 020910e3
	beq      .loc_020D30F0            ; 020D30DC 0300000a
	mov      r0, #0                   ; 020D30E0 0000a0e3
	mov      r2, r0                   ; 020D30E4 0020a0e1
	mov      r1, #0xf                 ; 020D30E8 0f10a0e3
	bl       Thunk_0207B418           ; 020D30EC c9a0feeb
.loc_020D30F0:
	ldr      r1, [r4, #0x40]          ; 020D30F0 401094e5
	ldrh     r0, [r1]                 ; 020D30F4 b000d1e1
	orr      r0, r0, #0x200           ; 020D30F8 020c80e3
	strh     r0, [r1]                 ; 020D30FC b000c1e1
	pop      {r4, pc}                 ; 020D3100 1080bde8


Display_020D3104::
; General logic (not yet identified)
; arm at 0x020D3104, 0x64 bytes, class: display
; calls: Thunk_0207B41C, Display_02083B54, Sub_0210CDB0, Sub_020E285C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D3104 10402de9
	sub      sp, sp, #8               ; 020D3108 08d04de2
	mov      r4, r0                   ; 020D310C 0040a0e1
	ldr      r0, [r4, #0x40]          ; 020D3110 400094e5
	ldrh     r0, [r0]                 ; 020D3114 b000d0e1
	tst      r0, #0x8000              ; 020D3118 020910e3
	beq      .loc_020D3124            ; 020D311C 0000000a
	bl       Thunk_0207B41C           ; 020D3120 bda0feeb
.loc_020D3124:
	bl       Display_02083B54         ; 020D3124 8ac2feeb
	ldr      r0, [r4, #0x4c]          ; 020D3128 4c0094e5
	ldrsh    r0, [r0]                 ; 020D312C f000d0e1
	bl       Sub_0210CDB0             ; 020D3130 1ee700eb
	mov      r2, #0x11                ; 020D3134 1120a0e3
	mov      r1, #1                   ; 020D3138 0110a0e3
	str      r2, [sp]                 ; 020D313C 00208de5
	strh     r1, [sp, #6]             ; 020D3140 b610cde1
	strh     r0, [sp, #4]             ; 020D3144 b400cde1
	ldr      r0, [r4, #0x34]          ; 020D3148 340094e5
	cmp      r0, #0x43                ; 020D314C 430050e3
	moveq    r0, #4                   ; 020D3150 0400a003
	strheq   r0, [sp, #6]             ; 020D3154 b600cd01
	add      r0, sp, #0               ; 020D3158 00008de2
	bl       Sub_020E285C             ; 020D315C be3d00eb
	add      sp, sp, #8               ; 020D3160 08d08de2
	pop      {r4, pc}                 ; 020D3164 1080bde8


Display_020D3168::
; General logic (not yet identified)
; arm at 0x020D3168, 0x38 bytes, class: display
; calls: TaskGetCurrent, Sub_020E2CB0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D3168 10402de9
	bl       TaskGetCurrent           ; 020D316C f397feeb
	mov      r4, r0                   ; 020D3170 0040a0e1
	bl       Sub_020E2CB0             ; 020D3174 cd3e00eb
	cmp      r0, #1                   ; 020D3178 010050e3
	popne    {r4, pc}                 ; 020D317C 1080bd18
	ldr      r0, [r4, #0x34]          ; 020D3180 340094e5
	cmp      r0, #0x41                ; 020D3184 410050e3
	ldr      r0, [r4, #0x8c]          ; 020D3188 8c0094e5
	moveq    r1, #0x23                ; 020D318C 2310a003
	streq    r1, [r0, #0x1d8]         ; 020D3190 d8118005
	movne    r1, #0x3b                ; 020D3194 3b10a013
	strne    r1, [r0, #0x1d8]         ; 020D3198 d8118015
	pop      {r4, pc}                 ; 020D319C 1080bde8


Display_020D31A0::
; General logic (not yet identified)
; arm at 0x020D31A0, 0x48 bytes, class: display
; calls: TaskGetCurrent, ModeChange, Thunk_0207B418
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D31A0 10402de9
	bl       TaskGetCurrent           ; 020D31A4 e597feeb
	mov      r4, r0                   ; 020D31A8 0040a0e1
	mov      r0, #9                   ; 020D31AC 0900a0e3
	bl       ModeChange               ; 020D31B0 55c2feeb
	ldr      r0, [r4, #0x40]          ; 020D31B4 400094e5
	ldrh     r0, [r0]                 ; 020D31B8 b000d0e1
	tst      r0, #0x8000              ; 020D31BC 020910e3
	beq      .loc_020D31D4            ; 020D31C0 0300000a
	mov      r0, #0                   ; 020D31C4 0000a0e3
	mov      r2, r0                   ; 020D31C8 0020a0e1
	mov      r1, #0xf                 ; 020D31CC 0f10a0e3
	bl       Thunk_0207B418           ; 020D31D0 90a0feeb
.loc_020D31D4:
	ldr      r1, [r4, #0x40]          ; 020D31D4 401094e5
	ldrh     r0, [r1]                 ; 020D31D8 b000d1e1
	orr      r0, r0, #0x200           ; 020D31DC 020c80e3
	strh     r0, [r1]                 ; 020D31E0 b000c1e1
	pop      {r4, pc}                 ; 020D31E4 1080bde8


Sub_020D31E8::
; General logic (not yet identified)
; arm at 0x020D31E8, 0x54 bytes
; calls: Sub_020D5CA0, Sub_020C7E50, UiObjSlotsResetOrFree, Thunk_020D5CB4, Sub_020C6D20
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020D31E8 70402de9
	mov      r5, #0                   ; 020D31EC 0050a0e3
	mov      r6, r0                   ; 020D31F0 0060a0e1
	mov      r0, r5                   ; 020D31F4 0500a0e1
	bl       Sub_020D5CA0             ; 020D31F8 a80a00eb
	mov      r4, #1                   ; 020D31FC 0140a0e3
	mov      r1, r0                   ; 020D3200 0010a0e1
	mov      r0, r6                   ; 020D3204 0600a0e1
	mov      r2, r4                   ; 020D3208 0420a0e1
	bl       Sub_020C7E50             ; 020D320C 0fd3ffeb
	mov      r0, r6                   ; 020D3210 0600a0e1
	mov      r1, r5                   ; 020D3214 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020D3218 4bceffeb
	mov      r0, #2                   ; 020D321C 0200a0e3
	bl       Thunk_020D5CB4           ; 020D3220 a30a00eb
	mov      r2, r4                   ; 020D3224 0420a0e1
	mov      r1, r0                   ; 020D3228 0010a0e1
	mov      r0, r6                   ; 020D322C 0600a0e1
	bl       Sub_020C6D20             ; 020D3230 baceffeb
	pop      {r4, r5, r6, pc}         ; 020D3234 7080bde8
	.word    0xE12FFF1E          ; 020D3238


Sub_020D323C::
; General logic (not yet identified)
; arm at 0x020D323C, 0x28 bytes
; calls: TaskGetCurrent, UiObjSlotsResetOrFree, Sub_020C7EFC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D323C 38402de9
	bl       TaskGetCurrent           ; 020D3240 be97feeb
	mov      r4, #1                   ; 020D3244 0140a0e3
	mov      r5, r0                   ; 020D3248 0050a0e1
	mov      r1, r4                   ; 020D324C 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D3250 3dceffeb
	mov      r0, r5                   ; 020D3254 0500a0e1
	mov      r1, r4                   ; 020D3258 0410a0e1
	bl       Sub_020C7EFC             ; 020D325C 26d3ffeb
	pop      {r3, r4, r5, pc}         ; 020D3260 3880bde8


Sub_020D3264::
; General logic (not yet identified)
; arm at 0x020D3264, 0xD4 bytes
; calls: Sub_020D5CA0, Sub_020C7E50, Sub_020D5CE8, Sub_020B802C, ResourceRefAcquire
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020D3264 f8432de9
	sub      sp, sp, #8               ; 020D3268 08d04de2
	mov      r7, r0                   ; 020D326C 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D3270 8c0097e5
	mov      r6, #0                   ; 020D3274 0060a0e3
	str      r6, [r0, #0x1d4]         ; 020D3278 d46180e5
	ldr      r2, [r7, #0x8c]          ; 020D327C 8c2097e5
	mov      r0, r6                   ; 020D3280 0600a0e1
	ldr      r1, [r2, #0x1d4]         ; 020D3284 d41192e5
	orr      r1, r1, #2               ; 020D3288 021081e3
	str      r1, [r2, #0x1d4]         ; 020D328C d41182e5
	ldr      r2, [r7, #0x4c]          ; 020D3290 4c2097e5
	ldr      r1, [r7, #0x8c]          ; 020D3294 8c1097e5
	ldrsh    r2, [r2]                 ; 020D3298 f020d2e1
	add      r1, r1, #0x100           ; 020D329C 011c81e2
	strh     r2, [r1, #0xea]          ; 020D32A0 ba2ec1e1
	bl       Sub_020D5CA0             ; 020D32A4 7d0a00eb
	mov      r5, #1                   ; 020D32A8 0150a0e3
	mov      r1, r0                   ; 020D32AC 0010a0e1
	mov      r0, r7                   ; 020D32B0 0700a0e1
	mov      r2, r5                   ; 020D32B4 0520a0e1
	bl       Sub_020C7E50             ; 020D32B8 e4d2ffeb
	mov      r0, r6                   ; 020D32BC 0600a0e1
	bl       Sub_020D5CE8             ; 020D32C0 880a00eb
	sub      r4, r5, #2               ; 020D32C4 024045e2
	str      r4, [sp]                 ; 020D32C8 00408de5
	str      r4, [sp, #4]             ; 020D32CC 04408de5
	ldr      r1, [r7, #0x20]          ; 020D32D0 201097e5
	ldr      r2, [r7, #0x24]          ; 020D32D4 242097e5
	lsl      r1, r1, #0x10            ; 020D32D8 0118a0e1
	asr      r1, r1, #0x10            ; 020D32DC 4118a0e1
	lsl      r2, r2, #0x10            ; 020D32E0 0228a0e1
	asr      r2, r2, #0x10            ; 020D32E4 4228a0e1
	ldr      r3, [r7, #0x28]          ; 020D32E8 283097e5
	lsl      r3, r3, #0x10            ; 020D32EC 0338a0e1
	asr      r3, r3, #0x10            ; 020D32F0 4338a0e1
	bl       Sub_020B802C             ; 020D32F4 4c93ffeb
	mov      r0, r5                   ; 020D32F8 0500a0e1
	bl       Sub_020D5CE8             ; 020D32FC 790a00eb
	str      r4, [sp]                 ; 020D3300 00408de5
	str      r4, [sp, #4]             ; 020D3304 04408de5
	ldr      r1, [r7, #0x20]          ; 020D3308 201097e5
	ldr      r2, [r7, #0x24]          ; 020D330C 242097e5
	lsl      r1, r1, #0x10            ; 020D3310 0118a0e1
	asr      r1, r1, #0x10            ; 020D3314 4118a0e1
	lsl      r2, r2, #0x10            ; 020D3318 0228a0e1
	asr      r2, r2, #0x10            ; 020D331C 4228a0e1
	ldr      r3, [r7, #0x28]          ; 020D3320 283097e5
	lsl      r3, r3, #0x10            ; 020D3324 0338a0e1
	asr      r3, r3, #0x10            ; 020D3328 4338a0e1
	bl       Sub_020B802C             ; 020D332C 3e93ffeb
	mov      r0, r6                   ; 020D3330 0600a0e1
	bl       ResourceRefAcquire       ; 020D3334 7cd6feeb


Sub_020D3338::
; General logic (not yet identified)
; arm at 0x020D3338, 0xEC bytes
; calls: Thunk_020D5CD8, Sub_020B8320, Sub_020892D0, Sub_020D3338, UiObjSlotsResetOrFree, Thunk_020D5CB4, Sub_020C6D20, UiMsgSlotLoad ...
; called from 1 known site(s)
	.arm
	mov      r0, r6                   ; 020D3338 0600a0e1
	bl       Thunk_020D5CD8           ; 020D333C 650a00eb
	ldr      r2, [r7, #0x28]          ; 020D3340 282097e5
	mov      r1, r0                   ; 020D3344 0010a0e1
	lsl      r0, r2, #0x10            ; 020D3348 0208a0e1
	asr      r0, r0, #0x10            ; 020D334C 4008a0e1
	str      r0, [sp]                 ; 020D3350 00008de5
	ldr      r0, [r7, #0x24]          ; 020D3354 240097e5
	ldr      r4, [r7, #0x8c]          ; 020D3358 8c4097e5
	ldr      r2, [r7, #0x20]          ; 020D335C 202097e5
	sub      r0, r0, #1               ; 020D3360 010040e2
	lsl      r2, r2, #0x10            ; 020D3364 0228a0e1
	lsl      r3, r0, #0x10            ; 020D3368 0038a0e1
	ldr      r0, [r4, r6, lsl #2]     ; 020D336C 060194e7
	asr      r2, r2, #0x10            ; 020D3370 4228a0e1
	asr      r3, r3, #0x10            ; 020D3374 4338a0e1
	bl       Sub_020B8320             ; 020D3378 e893ffeb
	ldr      r0, [r7, #0x8c]          ; 020D337C 8c0097e5
	ldr      r0, [r0, r6, lsl #2]     ; 020D3380 060190e7
	bl       Sub_020892D0             ; 020D3384 d1d7feeb
	add      r0, r6, #1               ; 020D3388 010086e2
	lsl      r0, r0, #0x10            ; 020D338C 0008a0e1
	asr      r6, r0, #0x10            ; 020D3390 4068a0e1
	cmp      r6, #2                   ; 020D3394 020056e3
	blt      Sub_020D3338             ; 020D3398 e6ffffba
	mov      r6, #0                   ; 020D339C 0060a0e3
	mov      r0, r7                   ; 020D33A0 0700a0e1
	mov      r1, r6                   ; 020D33A4 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020D33A8 e7cdffeb
	mov      r0, r6                   ; 020D33AC 0600a0e1
	bl       Thunk_020D5CB4           ; 020D33B0 3f0a00eb
	mov      r1, r0                   ; 020D33B4 0010a0e1
	mov      r0, r7                   ; 020D33B8 0700a0e1
	mov      r2, #2                   ; 020D33BC 0220a0e3
	bl       Sub_020C6D20             ; 020D33C0 56ceffeb
	mov      r0, r7                   ; 020D33C4 0700a0e1
	mov      r4, #1                   ; 020D33C8 0140a0e3
	mov      r1, r4                   ; 020D33CC 0410a0e1
	bl       UiMsgSlotLoad            ; 020D33D0 41d3ffeb
	mov      r0, r6                   ; 020D33D4 0600a0e1
	bl       Sub_020D5CC4             ; 020D33D8 390a00eb
	mov      r2, r0                   ; 020D33DC 0020a0e1
	mov      r0, r7                   ; 020D33E0 0700a0e1
	mov      r1, r4                   ; 020D33E4 0410a0e1
	bl       UiMsgSlotGetString       ; 020D33E8 55d3ffeb
	sub      r5, r4, #2               ; 020D33EC 025044e2
	ldr      r2, [r7, #0x8c]          ; 020D33F0 8c2097e5
	mov      r1, r6                   ; 020D33F4 0610a0e1
	ldr      r4, [r2]                 ; 020D33F8 004092e5
	mov      r2, r6                   ; 020D33FC 0620a0e1
	str      r5, [sp]                 ; 020D3400 00508de5
	str      r0, [sp, #4]             ; 020D3404 04008de5
	mov      r0, r4                   ; 020D3408 0400a0e1
	mov      r3, r6                   ; 020D340C 0630a0e1
	bl       Sub_0208927C             ; 020D3410 99d7feeb
	mov      r0, r4                   ; 020D3414 0400a0e1
	bl       Sub_020892A4             ; 020D3418 a1d7feeb
	mov      r4, #1                   ; 020D341C 0140a0e3
	mov      r8, r6                   ; 020D3420 0680a0e1


Sub_020D3424::
; General logic (not yet identified)
; arm at 0x020D3424, 0x64 bytes
; calls: Sub_020D5CC4, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020D3424
; called from 1 known site(s)
	.arm
	add      r0, r6, #1               ; 020D3424 010086e2
	lsl      r0, r0, #1               ; 020D3428 8000a0e1
	bl       Sub_020D5CC4             ; 020D342C 240a00eb
	mov      r2, r0                   ; 020D3430 0020a0e1
	mov      r0, r7                   ; 020D3434 0700a0e1
	mov      r1, r4                   ; 020D3438 0410a0e1
	bl       UiMsgSlotGetString       ; 020D343C 40d3ffeb
	ldr      r2, [r7, #0x8c]          ; 020D3440 8c2097e5
	mov      r1, r8                   ; 020D3444 0810a0e1
	ldr      sb, [r2, #4]             ; 020D3448 049092e5
	lsl      r2, r6, #4               ; 020D344C 0622a0e1
	str      r5, [sp]                 ; 020D3450 00508de5
	str      r0, [sp, #4]             ; 020D3454 04008de5
	mov      r0, sb                   ; 020D3458 0900a0e1
	mov      r3, r8                   ; 020D345C 0830a0e1
	bl       Sub_0208927C             ; 020D3460 85d7feeb
	mov      r0, sb                   ; 020D3464 0900a0e1
	bl       Sub_020892A4             ; 020D3468 8dd7feeb
	add      r0, r6, #1               ; 020D346C 010086e2
	lsl      r0, r0, #0x10            ; 020D3470 0008a0e1
	asr      r6, r0, #0x10            ; 020D3474 4068a0e1
	cmp      r6, #7                   ; 020D3478 070056e3
	blt      Sub_020D3424             ; 020D347C e8ffffba
	add      sp, sp, #8               ; 020D3480 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020D3484 f883bde8


Sub_020D3488::
; General logic (not yet identified)
; arm at 0x020D3488, 0x10 bytes
; calls: TaskGetCurrent, Sub_020D34FC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D3488 08402de9
	bl       TaskGetCurrent           ; 020D348C 2b97feeb
	bl       Sub_020D34FC             ; 020D3490 190000eb
	pop      {r3, pc}                 ; 020D3494 0880bde8


Sub_020D3498::
; General logic (not yet identified)
; arm at 0x020D3498, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D3498 38402de9
	bl       TaskGetCurrent           ; 020D349C 2797feeb
	mov      r5, r0                   ; 020D34A0 0050a0e1
	mov      r4, #0                   ; 020D34A4 0040a0e3


Sub_020D34A8::
; General logic (not yet identified)
; arm at 0x020D34A8, 0x54 bytes
; calls: Sub_020B8308, Sub_020D34A8, ResourceRefRelease, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020D34A8 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D34AC 040190e7
	bl       Sub_020B8308             ; 020D34B0 9493ffeb
	add      r0, r4, #1               ; 020D34B4 010084e2
	lsl      r0, r0, #0x10            ; 020D34B8 0008a0e1
	asr      r4, r0, #0x10            ; 020D34BC 4048a0e1
	cmp      r4, #2                   ; 020D34C0 020054e3
	blt      Sub_020D34A8             ; 020D34C4 f7ffffba
	mov      r0, #0                   ; 020D34C8 0000a0e3
	bl       ResourceRefRelease       ; 020D34CC 34d6feeb
	mov      r4, #1                   ; 020D34D0 0140a0e3
	mov      r0, r5                   ; 020D34D4 0500a0e1
	mov      r1, r4                   ; 020D34D8 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D34DC 9acdffeb
	mov      r0, r5                   ; 020D34E0 0500a0e1
	mov      r1, r4                   ; 020D34E4 0410a0e1
	bl       Sub_020C7EFC             ; 020D34E8 83d2ffeb
	mov      r0, r5                   ; 020D34EC 0500a0e1
	mov      r1, r4                   ; 020D34F0 0410a0e1
	bl       UiMsgSlotFree            ; 020D34F4 0cd3ffeb
	pop      {r3, r4, r5, pc}         ; 020D34F8 3880bde8


Sub_020D34FC::
; General logic (not yet identified)
; arm at 0x020D34FC, 0x10C bytes
; calls: Thunk_0207A3C0, Thunk_0207A3F0, Thunk_020D5CFC, Sub_020B8B0C, Sub_020D3608
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020D34FC f8432de9
	mov      r8, r0                   ; 020D3500 0080a0e1
	ldr      r1, [r8, #0x8c]          ; 020D3504 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020D3508 d40191e5
	tst      r0, #0x10000000          ; 020D350C 010210e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020D3510 f883bd18
	add      r0, r1, #0x100           ; 020D3514 010c81e2
	ldrsh    r7, [r0, #0xea]          ; 020D3518 fa7ed0e1
	bl       Thunk_0207A3C0           ; 020D351C a79bfeeb
	mov      r6, r0                   ; 020D3520 0060a0e1
	bl       Thunk_0207A3F0           ; 020D3524 b19bfeeb
	mov      r4, #0                   ; 020D3528 0040a0e3
	mov      r5, r0                   ; 020D352C 0050a0e1
	mov      r0, r4                   ; 020D3530 0400a0e1
	bl       Thunk_020D5CFC           ; 020D3534 f00900eb
	mov      r1, r0                   ; 020D3538 0010a0e1
	mov      r0, r4                   ; 020D353C 0400a0e1
	mov      sb, #8                   ; 020D3540 0890a0e3
	mov      r2, sb                   ; 020D3544 0920a0e1
	bl       Sub_020B8B0C             ; 020D3548 6f95ffeb
	mov      r0, r4                   ; 020D354C 0400a0e1
	bl       Thunk_020D5CFC           ; 020D3550 e90900eb
	mov      r2, sb                   ; 020D3554 0920a0e1
	mov      r1, r0                   ; 020D3558 0010a0e1
	mov      r0, #1                   ; 020D355C 0100a0e3
	bl       Sub_020B8B0C             ; 020D3560 6995ffeb
	ldr      r2, [r8, #0x8c]          ; 020D3564 8c2098e5
	ldr      r1, [r2, #0x1d4]         ; 020D3568 d41192e5
	tst      r1, #1                   ; 020D356C 010011e3
	bne      .loc_020D365C            ; 020D3570 3900001a
	tst      r5, #0x80                ; 020D3574 800015e3
	beq      .loc_020D35A8            ; 020D3578 0a00000a
	add      r1, r2, #0x100           ; 020D357C 011c82e2
	ldrsh    r2, [r1, #0xea]          ; 020D3580 fa2ed1e1
	add      r2, r2, #1               ; 020D3584 012082e2
	strh     r2, [r1, #0xea]          ; 020D3588 ba2ec1e1
	ldr      r1, [r8, #0x8c]          ; 020D358C 8c1098e5
	add      r1, r1, #0x100           ; 020D3590 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020D3594 fa2ed1e1
	cmp      r2, #6                   ; 020D3598 060052e3
	movge    r2, #6                   ; 020D359C 0620a0a3
	strhge   r2, [r1, #0xea]          ; 020D35A0 ba2ec1a1
	b        .loc_020D35D4            ; 020D35A4 0a0000ea
.loc_020D35A8:
	tst      r5, #0x40                ; 020D35A8 400015e3
	beq      .loc_020D35D4            ; 020D35AC 0800000a
	add      r1, r2, #0x100           ; 020D35B0 011c82e2
	ldrsh    r2, [r1, #0xea]          ; 020D35B4 fa2ed1e1
	sub      r2, r2, #1               ; 020D35B8 012042e2
	strh     r2, [r1, #0xea]          ; 020D35BC ba2ec1e1
	ldr      r1, [r8, #0x8c]          ; 020D35C0 8c1098e5
	add      r1, r1, #0x100           ; 020D35C4 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020D35C8 fa2ed1e1
	cmp      r2, #0                   ; 020D35CC 000052e3
	strhle   r4, [r1, #0xea]          ; 020D35D0 ba4ec1d1
.loc_020D35D4:
	cmp      r0, #0                   ; 020D35D4 000050e3
	mov      r2, #0                   ; 020D35D8 0020a0e3
	blt      Sub_020D3608             ; 020D35DC 090000ba
	cmp      r0, #6                   ; 020D35E0 060050e3
	bgt      Sub_020D3608             ; 020D35E4 070000ca
	ldr      r1, [r8, #0x8c]          ; 020D35E8 8c1098e5
	add      r1, r1, #0x100           ; 020D35EC 011c81e2
	strh     r0, [r1, #0xea]          ; 020D35F0 ba0ec1e1
	ldr      r1, [r8, #0x8c]          ; 020D35F4 8c1098e5
	add      r1, r1, #0x100           ; 020D35F8 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020D35FC fa1ed1e1
	cmp      r7, r1                   ; 020D3600 010057e1
	moveq    r2, #1                   ; 020D3604 0120a003


Sub_020D3608::
; Contains a loop
; arm at 0x020D3608, 0x17C bytes
; calls: Sub_020D3784, Sub_0208C1D4, Sub_020C8314, ObjSetPosition
; called from 1 known site(s)
	.arm
	tst      r6, #1                   ; 020D3608 010016e3
	bne      .loc_020D3618            ; 020D360C 0100001a
	cmp      r2, #1                   ; 020D3610 010052e3
	bne      .loc_020D3634            ; 020D3614 0600001a
.loc_020D3618:
	mov      r4, #1                   ; 020D3618 0140a0e3
	mov      r0, r8                   ; 020D361C 0800a0e1
	mov      r1, r4                   ; 020D3620 0410a0e1
	bl       Sub_020D3784             ; 020D3624 560000eb
	mov      r0, r4                   ; 020D3628 0400a0e1
.loc_020D362C:
	bl       Sub_0208C1D4             ; 020D362C e8e2feeb
	b        .loc_020D3724            ; 020D3630 3b0000ea
.loc_020D3634:
	tst      r6, #2                   ; 020D3634 020016e3
	bne      .loc_020D3644            ; 020D3638 0100001a
	cmp      r0, #7                   ; 020D363C 070050e3
	bne      .loc_020D3724            ; 020D3640 3700001a
.loc_020D3644:
	bl       Sub_020C8314             ; 020D3644 32d3ffeb
	ldr      r1, [r8, #0x8c]          ; 020D3648 8c1098e5
	mov      r2, #0x15                ; 020D364C 1520a0e3
	mov      r0, #2                   ; 020D3650 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020D3654 d82181e5
	b        .loc_020D362C            ; 020D3658 f3ffffea
.loc_020D365C:
	mov      r0, r8                   ; 020D365C 0800a0e1
	mov      r1, #2                   ; 020D3660 0210a0e3
	bl       Sub_020D3784             ; 020D3664 460000eb
	cmp      r0, #1                   ; 020D3668 010050e3
	bne      .loc_020D3724            ; 020D366C 2c00001a
	ldr      r0, [r8, #0x8c]          ; 020D3670 8c0098e5
	add      r0, r0, #0x100           ; 020D3674 010c80e2
	ldrsh    r0, [r0, #0xea]          ; 020D3678 fa0ed0e1
	cmp      r0, #0                   ; 020D367C 000050e3
	bne      .loc_020D3694            ; 020D3680 0300001a
	bl       Sub_020C8314             ; 020D3684 22d3ffeb
	ldr      r0, [r8, #0x8c]          ; 020D3688 8c0098e5
	mov      r1, #0x19                ; 020D368C 1910a0e3
	b        .loc_020D3720            ; 020D3690 220000ea
.loc_020D3694:
	cmp      r0, #1                   ; 020D3694 010050e3
	bne      .loc_020D36AC            ; 020D3698 0300001a
	bl       Sub_020C8314             ; 020D369C 1cd3ffeb
	ldr      r0, [r8, #0x8c]          ; 020D36A0 8c0098e5
	mov      r1, #0x1b                ; 020D36A4 1b10a0e3
	b        .loc_020D3720            ; 020D36A8 1c0000ea
.loc_020D36AC:
	cmp      r0, #2                   ; 020D36AC 020050e3
	bne      .loc_020D36C4            ; 020D36B0 0300001a
	bl       Sub_020C8314             ; 020D36B4 16d3ffeb
	ldr      r0, [r8, #0x8c]          ; 020D36B8 8c0098e5
	mov      r1, #0x1d                ; 020D36BC 1d10a0e3
	b        .loc_020D3720            ; 020D36C0 160000ea
.loc_020D36C4:
	cmp      r0, #3                   ; 020D36C4 030050e3
	bne      .loc_020D36DC            ; 020D36C8 0300001a
	bl       Sub_020C8314             ; 020D36CC 10d3ffeb
	ldr      r0, [r8, #0x8c]          ; 020D36D0 8c0098e5
	mov      r1, #0x1f                ; 020D36D4 1f10a0e3
	b        .loc_020D3720            ; 020D36D8 100000ea
.loc_020D36DC:
	cmp      r0, #4                   ; 020D36DC 040050e3
	bne      .loc_020D36F4            ; 020D36E0 0300001a
	bl       Sub_020C8314             ; 020D36E4 0ad3ffeb
	ldr      r0, [r8, #0x8c]          ; 020D36E8 8c0098e5
	mov      r1, #0x21                ; 020D36EC 2110a0e3
	b        .loc_020D3720            ; 020D36F0 0a0000ea
.loc_020D36F4:
	cmp      r0, #5                   ; 020D36F4 050050e3
	bne      .loc_020D370C            ; 020D36F8 0300001a
	bl       Sub_020C8314             ; 020D36FC 04d3ffeb
	ldr      r0, [r8, #0x8c]          ; 020D3700 8c0098e5
	mov      r1, #0x23                ; 020D3704 2310a0e3
	b        .loc_020D3720            ; 020D3708 040000ea
.loc_020D370C:
	cmp      r0, #6                   ; 020D370C 060050e3
	bne      .loc_020D3724            ; 020D3710 0300001a
	bl       Sub_020C8314             ; 020D3714 fed2ffeb
	ldr      r0, [r8, #0x8c]          ; 020D3718 8c0098e5
	mov      r1, #0x25                ; 020D371C 2510a0e3
.loc_020D3720:
	str      r1, [r0, #0x1d8]         ; 020D3720 d81180e5
.loc_020D3724:
	ldr      r2, [r8, #0x8c]          ; 020D3724 8c2098e5
	add      r0, r2, #0x100           ; 020D3728 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020D372C fa1ed0e1
	cmp      r7, r1                   ; 020D3730 010057e1
	bne      .loc_020D3744            ; 020D3734 0200001a
	ldr      r0, [r2, #0x1d4]         ; 020D3738 d40192e5
	tst      r0, #2                   ; 020D373C 020010e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020D3740 f883bd08
.loc_020D3744:
	lsl      r1, r1, #4               ; 020D3744 0112a0e1
	ldr      r0, [r2, #0x2c]          ; 020D3748 2c0092e5
	add      r2, r1, #0x30            ; 020D374C 302081e2
	mov      r1, #0x30                ; 020D3750 3010a0e3
	bl       ObjSetPosition           ; 020D3754 c2c5feeb
	ldr      r0, [r8, #0x8c]          ; 020D3758 8c0098e5
	ldr      r0, [r0, #0x1d4]         ; 020D375C d40190e5
	tst      r0, #2                   ; 020D3760 020010e3
	bne      .loc_020D3770            ; 020D3764 0100001a
	mov      r0, #0                   ; 020D3768 0000a0e3
	bl       Sub_0208C1D4             ; 020D376C 98e2feeb
.loc_020D3770:
	ldr      r1, [r8, #0x8c]          ; 020D3770 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020D3774 d40191e5
	bic      r0, r0, #2               ; 020D3778 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020D377C d40181e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020D3780 f883bde8


Sub_020D3784::
; General logic (not yet identified)
; arm at 0x020D3784, 0xA0 bytes
; calls: ObjFlagsSet, Sub_02084F00, Sub_02084F48, Sub_020850D8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020D3784 70402de9
	mov      r5, r0                   ; 020D3788 0050a0e1
	cmp      r1, #0                   ; 020D378C 000051e3
	mov      r4, #0                   ; 020D3790 0040a0e3
	bne      .loc_020D37AC            ; 020D3794 0400001a
	ldr      r0, [r5, #0x8c]          ; 020D3798 8c0095e5
	mov      r1, #2                   ; 020D379C 0210a0e3
	ldr      r0, [r0, #0x2c]          ; 020D37A0 2c0090e5
	bl       ObjFlagsSet              ; 020D37A4 36c6feeb
	b        .loc_020D381C            ; 020D37A8 1b0000ea
.loc_020D37AC:
	cmp      r1, #1                   ; 020D37AC 010051e3
	bne      .loc_020D37D8            ; 020D37B0 0800001a
	ldr      r2, [r5, #0x8c]          ; 020D37B4 8c2095e5
	mov      r1, #1                   ; 020D37B8 0110a0e3
	ldr      r0, [r2, #0x1d4]         ; 020D37BC d40192e5
	orr      r0, r0, #1               ; 020D37C0 010080e3
	str      r0, [r2, #0x1d4]         ; 020D37C4 d40182e5
	ldr      r0, [r5, #0x8c]          ; 020D37C8 8c0095e5
	ldr      r0, [r0, #0x2c]          ; 020D37CC 2c0090e5
	bl       Sub_02084F00             ; 020D37D0 cac5feeb
	b        .loc_020D381C            ; 020D37D4 100000ea
.loc_020D37D8:
	cmp      r1, #2                   ; 020D37D8 020051e3
	bne      .loc_020D381C            ; 020D37DC 0e00001a
	ldr      r0, [r5, #0x8c]          ; 020D37E0 8c0095e5
	ldr      r0, [r0, #0x2c]          ; 020D37E4 2c0090e5
	bl       Sub_02084F48             ; 020D37E8 d6c5feeb
	ldr      r1, [r5, #0x8c]          ; 020D37EC 8c1095e5
	mov      r6, r0                   ; 020D37F0 0060a0e1
	ldr      r0, [r1, #0x2c]          ; 020D37F4 2c0091e5
	bl       Sub_020850D8             ; 020D37F8 36c6feeb
	cmp      r6, #1                   ; 020D37FC 010056e3
	bne      .loc_020D381C            ; 020D3800 0500001a
	tst      r0, #0x40                ; 020D3804 400010e3
	ldrne    r1, [r5, #0x8c]          ; 020D3808 8c109515
	movne    r4, #1                   ; 020D380C 0140a013
	ldrne    r0, [r1, #0x1d4]         ; 020D3810 d4019115
	bicne    r0, r0, #1               ; 020D3814 0100c013
	strne    r0, [r1, #0x1d4]         ; 020D3818 d4018115
.loc_020D381C:
	mov      r0, r4                   ; 020D381C 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020D3820 7080bde8


Sub_020D3824::
; General logic (not yet identified)
; arm at 0x020D3824, 0x9C bytes
; calls: Sub_020D5D0C, Sub_020C7E50, Sub_020D5D68, Sub_020B802C, ResourceRefAcquire
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D3824 f8402de9
	sub      sp, sp, #8               ; 020D3828 08d04de2
	mov      r5, r0                   ; 020D382C 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020D3830 8c0095e5
	mov      r1, #0                   ; 020D3834 0010a0e3
	str      r1, [r0, #0x1d4]         ; 020D3838 d41180e5
	ldr      r0, [r5, #0x34]          ; 020D383C 340095e5
	mov      r4, #0                   ; 020D3840 0040a0e3
	cmp      r0, #0x3c                ; 020D3844 3c0050e3
	ldreq    r1, [r5, #0x8c]          ; 020D3848 8c109505
	ldreq    r0, [r1, #0x1d4]         ; 020D384C d4019105
	orreq    r0, r0, #1               ; 020D3850 01008003
	streq    r0, [r1, #0x1d4]         ; 020D3854 d4018105
	mov      r0, r4                   ; 020D3858 0400a0e1
	bl       Sub_020D5D0C             ; 020D385C 2a0900eb
	mov      r6, #1                   ; 020D3860 0160a0e3
	mov      r1, r0                   ; 020D3864 0010a0e1
	mov      r0, r5                   ; 020D3868 0500a0e1
	mov      r2, r6                   ; 020D386C 0620a0e1
	bl       Sub_020C7E50             ; 020D3870 76d1ffeb
	mov      r0, r4                   ; 020D3874 0400a0e1
	bl       Sub_020D5D68             ; 020D3878 3a0900eb
	sub      r1, r6, #2               ; 020D387C 021046e2
	str      r1, [sp]                 ; 020D3880 00108de5
	str      r1, [sp, #4]             ; 020D3884 04108de5
	ldr      r1, [r5, #0x20]          ; 020D3888 201095e5
	ldr      r2, [r5, #0x24]          ; 020D388C 242095e5
	ldr      r3, [r5, #0x28]          ; 020D3890 283095e5
	lsl      r1, r1, #0x10            ; 020D3894 0118a0e1
	lsl      r2, r2, #0x10            ; 020D3898 0228a0e1
	lsl      r3, r3, #0x10            ; 020D389C 0338a0e1
	asr      r1, r1, #0x10            ; 020D38A0 4118a0e1
	asr      r2, r2, #0x10            ; 020D38A4 4228a0e1
	asr      r3, r3, #0x10            ; 020D38A8 4338a0e1
	bl       Sub_020B802C             ; 020D38AC de91ffeb
	mov      r0, r4                   ; 020D38B0 0400a0e1
	bl       ResourceRefAcquire       ; 020D38B4 1cd5feeb
	mov      r0, #3                   ; 020D38B8 0300a0e3
	bl       ResourceRefAcquire       ; 020D38BC 1ad5feeb


Sub_020D38C0::
; General logic (not yet identified)
; arm at 0x020D38C0, 0x130 bytes
; calls: Thunk_020D5D58, Sub_020B8320, Sub_020892D0, Sub_020D38C0, Sub_020C83D8, MsgAllocSlot, MsgSetupPack4, UiObjSlotsResetOrFree ...
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020D38C0 0400a0e1
	bl       Thunk_020D5D58           ; 020D38C4 230900eb
	ldr      r2, [r5, #0x28]          ; 020D38C8 282095e5
	mov      r1, r0                   ; 020D38CC 0010a0e1
	lsl      r0, r2, #0x10            ; 020D38D0 0208a0e1
	asr      r0, r0, #0x10            ; 020D38D4 4008a0e1
	str      r0, [sp]                 ; 020D38D8 00008de5
	ldr      r0, [r5, #0x24]          ; 020D38DC 240095e5
	ldr      r6, [r5, #0x8c]          ; 020D38E0 8c6095e5
	ldr      r2, [r5, #0x20]          ; 020D38E4 202095e5
	sub      r0, r0, #1               ; 020D38E8 010040e2
	lsl      r2, r2, #0x10            ; 020D38EC 0228a0e1
	lsl      r3, r0, #0x10            ; 020D38F0 0038a0e1
	ldr      r0, [r6, r4, lsl #2]     ; 020D38F4 040196e7
	asr      r2, r2, #0x10            ; 020D38F8 4228a0e1
	asr      r3, r3, #0x10            ; 020D38FC 4338a0e1
	bl       Sub_020B8320             ; 020D3900 8692ffeb
	ldr      r0, [r5, #0x8c]          ; 020D3904 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D3908 040190e7
	bl       Sub_020892D0             ; 020D390C 6fd6feeb
	add      r0, r4, #1               ; 020D3910 010084e2
	lsl      r0, r0, #0x10            ; 020D3914 0008a0e1
	asr      r4, r0, #0x10            ; 020D3918 4048a0e1
	cmp      r4, #6                   ; 020D391C 060054e3
	blt      Sub_020D38C0             ; 020D3920 e6ffffba
	mov      r0, r5                   ; 020D3924 0500a0e1
	mov      r1, #3                   ; 020D3928 0310a0e3
	mov      r2, #7                   ; 020D392C 0720a0e3
	bl       Sub_020C83D8             ; 020D3930 a8d2ffeb
	bl       MsgAllocSlot             ; 020D3934 2348ffeb
	ldr      r1, [r5, #0x8c]          ; 020D3938 8c1095e5
	mov      r6, #0                   ; 020D393C 0060a0e3
	str      r0, [r1, #0x18c]         ; 020D3940 8c0181e5
	ldr      r0, [r5, #0x8c]          ; 020D3944 8c0095e5
	mov      r1, r6                   ; 020D3948 0610a0e1
	ldr      r0, [r0, #0x18c]         ; 020D394C 8c0190e5
	bl       MsgSetupPack4            ; 020D3950 ffca00eb
	mov      r0, r5                   ; 020D3954 0500a0e1
	mov      r1, r6                   ; 020D3958 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020D395C 7accffeb
	mov      r0, r6                   ; 020D3960 0600a0e1
	bl       Thunk_020D5D20           ; 020D3964 ed0800eb
	mov      r1, r0                   ; 020D3968 0010a0e1
	mov      r0, r5                   ; 020D396C 0500a0e1
	mov      r2, #4                   ; 020D3970 0420a0e3
	bl       Sub_020C6D20             ; 020D3974 e9ccffeb
	mov      r0, r5                   ; 020D3978 0500a0e1
	mov      r4, #1                   ; 020D397C 0140a0e3
	mov      r1, r4                   ; 020D3980 0410a0e1
	bl       UiMsgSlotLoad            ; 020D3984 d4d1ffeb
	mov      r0, r6                   ; 020D3988 0600a0e1
	bl       Sub_020D5D30             ; 020D398C e70800eb
	mov      r2, r0                   ; 020D3990 0020a0e1
	mov      r0, r5                   ; 020D3994 0500a0e1
	mov      r1, r4                   ; 020D3998 0410a0e1
	bl       UiMsgSlotGetString       ; 020D399C e8d1ffeb
	sub      r4, r4, #2               ; 020D39A0 024044e2
	ldr      r2, [r5, #0x8c]          ; 020D39A4 8c2095e5
	mov      r1, r6                   ; 020D39A8 0610a0e1
	ldr      r7, [r2, #8]             ; 020D39AC 087092e5
	mov      r2, r6                   ; 020D39B0 0620a0e1
	mov      r3, r6                   ; 020D39B4 0630a0e1
	str      r4, [sp]                 ; 020D39B8 00408de5
	str      r0, [sp, #4]             ; 020D39BC 04008de5
	mov      r0, r7                   ; 020D39C0 0700a0e1
	bl       Sub_0208927C             ; 020D39C4 2cd6feeb
	mov      r0, r7                   ; 020D39C8 0700a0e1
	bl       Sub_020892A4             ; 020D39CC 34d6feeb
	mov      r0, r5                   ; 020D39D0 0500a0e1
	mov      r1, r4                   ; 020D39D4 0410a0e1
	bl       Sub_020D3A98             ; 020D39D8 2e0000eb
	add      sp, sp, #8               ; 020D39DC 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020D39E0 f880bde8
	.word    0xE59FC000          ; 020D39E4
	.word    0xE12FFF1C          ; 020D39E8
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020D39EC


Sub_020D39F0::
; General logic (not yet identified)
; arm at 0x020D39F0, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D39F0 38402de9
	bl       TaskGetCurrent           ; 020D39F4 d195feeb
	mov      r5, r0                   ; 020D39F8 0050a0e1
	mov      r4, #0                   ; 020D39FC 0040a0e3


Sub_020D3A00::
; General logic (not yet identified)
; arm at 0x020D3A00, 0x6C bytes
; calls: Sub_020B8308, Sub_020D3A00, ResourceRefRelease, MsgFreeSlot_021065F0, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020D3A00 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D3A04 040190e7
	bl       Sub_020B8308             ; 020D3A08 3e92ffeb
	add      r0, r4, #1               ; 020D3A0C 010084e2
	lsl      r0, r0, #0x10            ; 020D3A10 0008a0e1
	asr      r4, r0, #0x10            ; 020D3A14 4048a0e1
	cmp      r4, #6                   ; 020D3A18 060054e3
	blt      Sub_020D3A00             ; 020D3A1C f7ffffba
	mov      r0, #0                   ; 020D3A20 0000a0e3
	bl       ResourceRefRelease       ; 020D3A24 ded4feeb
	mov      r0, #3                   ; 020D3A28 0300a0e3
	bl       ResourceRefRelease       ; 020D3A2C dcd4feeb
	ldr      r0, [r5, #0x8c]          ; 020D3A30 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020D3A34 8c0190e5
	bl       MsgFreeSlot_021065F0     ; 020D3A38 ecca00eb
	mov      r4, #1                   ; 020D3A3C 0140a0e3
	mov      r0, r5                   ; 020D3A40 0500a0e1
	mov      r1, r4                   ; 020D3A44 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D3A48 3fccffeb
	mov      r0, r5                   ; 020D3A4C 0500a0e1
	mov      r1, r4                   ; 020D3A50 0410a0e1
	bl       Sub_020C7EFC             ; 020D3A54 28d1ffeb
	mov      r0, r5                   ; 020D3A58 0500a0e1
	mov      r1, r4                   ; 020D3A5C 0410a0e1
	bl       UiMsgSlotFree            ; 020D3A60 b1d1ffeb
	pop      {r3, r4, r5, pc}         ; 020D3A64 3880bde8
	.word    0xE92D000F          ; 020D3A68


Sub_020D3A6C::
; General logic (not yet identified)
; arm at 0x020D3A6C, 0x2C bytes
; calls: Sub_020D3A98
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D3A6C 08402de9
	ldr      r1, [sp, #0xc]           ; 020D3A70 0c109de5
	cmp      r1, #6                   ; 020D3A74 060051e3
	popne    {r3, lr}                 ; 020D3A78 0840bd18
	addne    sp, sp, #0x10            ; 020D3A7C 10d08d12
	bxne     lr                       ; 020D3A80 1eff2f11
	ldrsh    r1, [sp, #0x14]          ; 020D3A84 f411dde1
	bl       Sub_020D3A98             ; 020D3A88 020000eb
	pop      {r3, lr}                 ; 020D3A8C 0840bde8
	add      sp, sp, #0x10            ; 020D3A90 10d08de2
	bx       lr                       ; 020D3A94 1eff2fe1


Sub_020D3A98::
; Leaf function (calls nothing)
; arm at 0x020D3A98, 0x20 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D3A98 f84f2de9
	sub      sp, sp, #0x28            ; 020D3A9C 28d04de2
	mov      r5, #0                   ; 020D3AA0 0050a0e3
	; ptr 0x0215AE58
	ldr      r7, [pc, #0x38c]         ; 020D3AA4 8c739fe5
	mov      sl, r0                   ; 020D3AA8 00a0a0e1
	mov      r4, r1                   ; 020D3AAC 0140a0e1
	mov      r8, r5                   ; 020D3AB0 0580a0e1
	mvn      r6, #0                   ; 020D3AB4 0060e0e3


Sub_020D3AB8::
; General logic (not yet identified)
; arm at 0x020D3AB8, 0xFC bytes
; calls: Sub_020892D0, Sub_0208927C, Sub_020892A4, Sub_020D3AB8, ObjFlagsSet, Sub_020AC8E4, MsgGetStringBank7, Format_0210659C
; called from 1 known site(s)
	.arm
	cmp      r8, #2                   ; 020D3AB8 020058e3
	beq      .loc_020D3AF4            ; 020D3ABC 0c00000a
	ldr      r0, [sl, #0x8c]          ; 020D3AC0 8c009ae5
	ldr      r0, [r0, r8, lsl #2]     ; 020D3AC4 080190e7
	bl       Sub_020892D0             ; 020D3AC8 00d6feeb
	ldr      r0, [sl, #0x8c]          ; 020D3ACC 8c009ae5
	mov      r1, r5                   ; 020D3AD0 0510a0e1
	ldr      sb, [r0, r8, lsl #2]     ; 020D3AD4 089190e7
	mov      r2, r5                   ; 020D3AD8 0520a0e1
	mov      r0, sb                   ; 020D3ADC 0900a0e1
	mov      r3, r5                   ; 020D3AE0 0530a0e1
	stm      sp, {r6, r7}             ; 020D3AE4 c0008de8
	bl       Sub_0208927C             ; 020D3AE8 e3d5feeb
	mov      r0, sb                   ; 020D3AEC 0900a0e1
	bl       Sub_020892A4             ; 020D3AF0 ebd5feeb
.loc_020D3AF4:
	add      r0, r8, #1               ; 020D3AF4 010088e2
	lsl      r0, r0, #0x10            ; 020D3AF8 0008a0e1
	asr      r8, r0, #0x10            ; 020D3AFC 4088a0e1
	cmp      r8, #6                   ; 020D3B00 060058e3
	blt      Sub_020D3AB8             ; 020D3B04 ebffffba
	ldr      r0, [sl, #0x8c]          ; 020D3B08 8c009ae5
	mov      r5, #2                   ; 020D3B0C 0250a0e3
	ldr      r0, [r0, #0x2c]          ; 020D3B10 2c0090e5
	mov      r1, r5                   ; 020D3B14 0510a0e1
	bl       ObjFlagsSet              ; 020D3B18 59c5feeb
	ldr      r0, [sl, #0x8c]          ; 020D3B1C 8c009ae5
	mov      r1, r5                   ; 020D3B20 0510a0e1
	ldr      r0, [r0, #0x30]          ; 020D3B24 300090e5
	bl       ObjFlagsSet              ; 020D3B28 55c5feeb
	ldr      r0, [sl, #0x8c]          ; 020D3B2C 8c009ae5
	mov      r1, r5                   ; 020D3B30 0510a0e1
	ldr      r0, [r0, #0x34]          ; 020D3B34 340090e5
	bl       ObjFlagsSet              ; 020D3B38 51c5feeb
	sub      r0, r5, #3               ; 020D3B3C 030045e2
	cmp      r4, r0                   ; 020D3B40 000054e1
	addeq    sp, sp, #0x28            ; 020D3B44 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D3B48 f88fbd08
	mov      r5, #0                   ; 020D3B4C 0050a0e3
	mov      r0, r4                   ; 020D3B50 0400a0e1
	mov      r7, r5                   ; 020D3B54 0570a0e1
	bl       Sub_020AC8E4             ; 020D3B58 6163ffeb
	str      r0, [sp, #8]             ; 020D3B5C 08008de5
	cmp      r0, #0                   ; 020D3B60 000050e3
	addeq    sp, sp, #0x28            ; 020D3B64 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D3B68 f88fbd08
	ldrsb    r0, [r0]                 ; 020D3B6C d000d0e1
	cmp      r0, #0                   ; 020D3B70 000050e3
	bne      .loc_020D3BA0            ; 020D3B74 0900001a
	ldr      r0, [sp, #8]             ; 020D3B78 08009de5
	ldrsh    r0, [r0, #4]             ; 020D3B7C f400d0e1
	bl       MsgGetStringBank7        ; 020D3B80 3bca00eb
	mov      r5, r0                   ; 020D3B84 0050a0e1
	ldr      r0, [sp, #8]             ; 020D3B88 08009de5
	ldr      r2, [sl, #0x8c]          ; 020D3B8C 8c209ae5
	ldrsh    r1, [r0, #6]             ; 020D3B90 f610d0e1
	ldr      r0, [r2, #0x18c]         ; 020D3B94 8c0192e5
	bl       Format_0210659C          ; 020D3B98 7fca00eb
	mov      r7, r0                   ; 020D3B9C 0070a0e1
.loc_020D3BA0:
	cmp      r5, #0                   ; 020D3BA0 000055e3
	cmpne    r7, #0                   ; 020D3BA4 00005713
	addeq    sp, sp, #0x28            ; 020D3BA8 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D3BAC f88fbd08
	mov      r6, #0                   ; 020D3BB0 0060a0e3


Sub_020D3BB4::
; General logic (not yet identified)
; arm at 0x020D3BB4, 0xEC bytes
; calls: Sub_020892D0, Sub_020D3BB4, Sub_0208927C, Sub_020892A4, Sub_020D5D30, UiMsgSlotGetString
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x8c]          ; 020D3BB4 8c009ae5
	ldr      r0, [r0, r6, lsl #2]     ; 020D3BB8 060190e7
	bl       Sub_020892D0             ; 020D3BBC c3d5feeb
	add      r0, r6, #1               ; 020D3BC0 010086e2
	lsl      r0, r0, #0x10            ; 020D3BC4 0008a0e1
	asr      r6, r0, #0x10            ; 020D3BC8 4068a0e1
	cmp      r6, #2                   ; 020D3BCC 020056e3
	blt      Sub_020D3BB4             ; 020D3BD0 f7ffffba
	ldr      r0, [sl, #0x8c]          ; 020D3BD4 8c009ae5
	mov      sb, #0                   ; 020D3BD8 0090a0e3
	ldr      r8, [r0]                 ; 020D3BDC 008090e5
	mvn      r6, #0                   ; 020D3BE0 0060e0e3
	str      r6, [sp]                 ; 020D3BE4 00608de5
	mov      r0, r8                   ; 020D3BE8 0800a0e1
	mov      r1, sb                   ; 020D3BEC 0910a0e1
	mov      r2, sb                   ; 020D3BF0 0920a0e1
	mov      r3, sb                   ; 020D3BF4 0930a0e1
	str      r5, [sp, #4]             ; 020D3BF8 04508de5
	bl       Sub_0208927C             ; 020D3BFC 9ed5feeb
	mov      r0, r8                   ; 020D3C00 0800a0e1
	bl       Sub_020892A4             ; 020D3C04 a6d5feeb
	ldr      r0, [sl, #0x8c]          ; 020D3C08 8c009ae5
	mov      r1, sb                   ; 020D3C0C 0910a0e1
	ldr      r5, [r0, #4]             ; 020D3C10 045090e5
	mov      r2, sb                   ; 020D3C14 0920a0e1
	stm      sp, {r6, r7}             ; 020D3C18 c0008de8
	mov      r0, r5                   ; 020D3C1C 0500a0e1
	mov      r3, sb                   ; 020D3C20 0930a0e1
	bl       Sub_0208927C             ; 020D3C24 94d5feeb
	mov      r0, r5                   ; 020D3C28 0500a0e1
	bl       Sub_020892A4             ; 020D3C2C 9cd5feeb
	ldr      r0, [sl, #0x8c]          ; 020D3C30 8c009ae5
	ldr      r0, [r0, #0x10]          ; 020D3C34 100090e5
	bl       Sub_020892D0             ; 020D3C38 a4d5feeb
	ldr      r0, [sl, #0x8c]          ; 020D3C3C 8c009ae5
	ldr      r0, [r0, #0x14]          ; 020D3C40 140090e5
	bl       Sub_020892D0             ; 020D3C44 a1d5feeb
	mov      r0, #2                   ; 020D3C48 0200a0e3
	bl       Sub_020D5D30             ; 020D3C4C 370800eb
	mov      r5, #1                   ; 020D3C50 0150a0e3
	mov      r2, r0                   ; 020D3C54 0020a0e1
	mov      r0, sl                   ; 020D3C58 0a00a0e1
	mov      r1, r5                   ; 020D3C5C 0510a0e1
	bl       UiMsgSlotGetString       ; 020D3C60 37d1ffeb
	ldr      r2, [sl, #0x8c]          ; 020D3C64 8c209ae5
	mov      r1, sb                   ; 020D3C68 0910a0e1
	ldr      r7, [r2, #0xc]           ; 020D3C6C 0c7092e5
	mov      r2, sb                   ; 020D3C70 0920a0e1
	str      r6, [sp]                 ; 020D3C74 00608de5
	str      r0, [sp, #4]             ; 020D3C78 04008de5
	mov      r0, r7                   ; 020D3C7C 0700a0e1
	mov      r3, sb                   ; 020D3C80 0930a0e1
	bl       Sub_0208927C             ; 020D3C84 7cd5feeb
	mov      r0, r7                   ; 020D3C88 0700a0e1
	bl       Sub_020892A4             ; 020D3C8C 84d5feeb
	ldr      r0, [sl, #0x8c]          ; 020D3C90 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D3C94 d40190e5
	tst      r0, #1                   ; 020D3C98 010010e3
	bne      .loc_020D3D58            ; 020D3C9C 2d00001a


Sub_020D3CA0::
; General logic (not yet identified)
; arm at 0x020D3CA0, 0x19C bytes
; calls: Sub_020D5D44, Sub_020D5D30, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020D3CA0, Sub_020AD3BC, Sub_020B8598 ...
; called from 1 known site(s)
	.arm
	add      r7, sb, #2               ; 020D3CA0 027089e2
	lsl      r8, r7, #2               ; 020D3CA4 0781a0e1
	mov      r0, r8                   ; 020D3CA8 0800a0e1
	bl       Sub_020D5D44             ; 020D3CAC 240800eb
	mov      r5, r0                   ; 020D3CB0 0050a0e1
	add      r0, r8, #1               ; 020D3CB4 010088e2
	bl       Sub_020D5D44             ; 020D3CB8 210800eb
	mov      r4, r0                   ; 020D3CBC 0040a0e1
	add      r0, r8, #2               ; 020D3CC0 020088e2
	bl       Sub_020D5D44             ; 020D3CC4 1e0800eb
	mov      fp, r0                   ; 020D3CC8 00b0a0e1
	add      r0, r8, #3               ; 020D3CCC 030088e2
	bl       Sub_020D5D44             ; 020D3CD0 1b0800eb
	lsl      r0, r7, #1               ; 020D3CD4 8700a0e1
	bl       Sub_020D5D30             ; 020D3CD8 140800eb
	mov      r2, r0                   ; 020D3CDC 0020a0e1
	mov      r0, sl                   ; 020D3CE0 0a00a0e1
	mov      r1, #1                   ; 020D3CE4 0110a0e3
	bl       UiMsgSlotGetString       ; 020D3CE8 15d1ffeb
	mov      r1, r4                   ; 020D3CEC 0410a0e1
	ldr      r4, [sl, #0x8c]          ; 020D3CF0 8c409ae5
	mov      r2, fp                   ; 020D3CF4 0b20a0e1
	ldr      r4, [r4, r5, lsl #2]     ; 020D3CF8 054194e7
	mov      r3, #0                   ; 020D3CFC 0030a0e3
	str      r6, [sp]                 ; 020D3D00 00608de5
	str      r0, [sp, #4]             ; 020D3D04 04008de5
	mov      r0, r4                   ; 020D3D08 0400a0e1
	bl       Sub_0208927C             ; 020D3D0C 5ad5feeb
	mov      r0, r4                   ; 020D3D10 0400a0e1
	bl       Sub_020892A4             ; 020D3D14 62d5feeb
	add      r0, sb, #1               ; 020D3D18 010089e2
	lsl      r0, r0, #0x10            ; 020D3D1C 0008a0e1
	asr      sb, r0, #0x10            ; 020D3D20 4098a0e1
	cmp      sb, #2                   ; 020D3D24 020059e3
	blt      Sub_020D3CA0             ; 020D3D28 dcffffba
	mov      r0, #8                   ; 020D3D2C 0800a0e3
	str      r0, [sp]                 ; 020D3D30 00008de5
	mov      r0, #0                   ; 020D3D34 0000a0e3
	str      r0, [sp, #4]             ; 020D3D38 04008de5
	ldr      r0, [sp, #8]             ; 020D3D3C 08009de5
	ldr      r2, [sl, #0x8c]          ; 020D3D40 8c209ae5
	ldr      r1, [r0, #8]             ; 020D3D44 081090e5
	ldr      r0, [r2, #0x14]          ; 020D3D48 140092e5
	mov      r3, #0                   ; 020D3D4C 0030a0e3
	mov      r2, #0x30                ; 020D3D50 3020a0e3
	b        .loc_020D3DC4            ; 020D3D54 1a0000ea
.loc_020D3D58:
	mov      r7, #8                   ; 020D3D58 0870a0e3
	mov      r0, r7                   ; 020D3D5C 0700a0e1
	bl       Sub_020D5D30             ; 020D3D60 f20700eb
	mov      r2, r0                   ; 020D3D64 0020a0e1
	mov      r0, sl                   ; 020D3D68 0a00a0e1
	mov      r1, r5                   ; 020D3D6C 0510a0e1
	bl       UiMsgSlotGetString       ; 020D3D70 f3d0ffeb
	ldr      r2, [sl, #0x8c]          ; 020D3D74 8c209ae5
	mov      r1, #0x20                ; 020D3D78 2010a0e3
	ldr      r5, [r2, #0x10]          ; 020D3D7C 105092e5
	mov      r2, sb                   ; 020D3D80 0920a0e1
	str      r6, [sp]                 ; 020D3D84 00608de5
	str      r0, [sp, #4]             ; 020D3D88 04008de5
	mov      r0, r5                   ; 020D3D8C 0500a0e1
	mov      r3, sb                   ; 020D3D90 0930a0e1
	bl       Sub_0208927C             ; 020D3D94 38d5feeb
	mov      r0, r5                   ; 020D3D98 0500a0e1
	bl       Sub_020892A4             ; 020D3D9C 40d5feeb
	mov      r0, r4                   ; 020D3DA0 0400a0e1
	bl       Sub_020AD3BC             ; 020D3DA4 8465ffeb
	lsl      r0, r0, #0x10            ; 020D3DA8 0008a0e1
	stm      sp, {r7, sb}             ; 020D3DAC 80028de8
	asr      r1, r0, #0x10            ; 020D3DB0 4018a0e1
	ldr      r0, [sl, #0x8c]          ; 020D3DB4 8c009ae5
	mov      r3, sb                   ; 020D3DB8 0930a0e1
	ldr      r0, [r0, #0x14]          ; 020D3DBC 140090e5
	mov      r2, #0x30                ; 020D3DC0 3020a0e3
.loc_020D3DC4:
	bl       Sub_020B8598             ; 020D3DC4 f391ffeb
	ldr      r0, [sl, #0x8c]          ; 020D3DC8 8c009ae5
	mov      r4, #2                   ; 020D3DCC 0240a0e3
	ldr      r0, [r0, #0x2c]          ; 020D3DD0 2c0090e5
	mov      r1, r4                   ; 020D3DD4 0410a0e1
	bl       ObjFlagsClear            ; 020D3DD8 b3c4feeb
	ldr      r0, [sl, #0x8c]          ; 020D3DDC 8c009ae5
	mov      r1, r4                   ; 020D3DE0 0410a0e1
	ldr      r0, [r0, #0x30]          ; 020D3DE4 300090e5
	bl       ObjFlagsClear            ; 020D3DE8 afc4feeb
	ldr      r0, [sl, #0x8c]          ; 020D3DEC 8c009ae5
	mov      r1, r4                   ; 020D3DF0 0410a0e1
	ldr      r0, [r0, #0x34]          ; 020D3DF4 340090e5
	bl       ObjFlagsClear            ; 020D3DF8 abc4feeb
	ldr      r0, [sp, #8]             ; 020D3DFC 08009de5
	add      r2, sp, #0xc             ; 020D3E00 0c208de2
	ldrsb    r1, [r0, #2]             ; 020D3E04 d210d0e1
	mov      r0, #7                   ; 020D3E08 0700a0e3
	bl       Sub_020C6E30             ; 020D3E0C 07ccffeb
	ldr      r0, [sl, #0x8c]          ; 020D3E10 8c009ae5
	ldrh     r1, [sp, #0x24]          ; 020D3E14 b412dde1
	ldr      r0, [r0, #0x34]          ; 020D3E18 340090e5
	bl       Sub_02084F00             ; 020D3E1C 37c4feeb
	ldr      r1, [sp, #8]             ; 020D3E20 08109de5
	mov      r0, sl                   ; 020D3E24 0a00a0e1
	mov      r2, r4                   ; 020D3E28 0420a0e1
	bl       Sub_020C7CA4             ; 020D3E2C 9ccfffeb
	add      sp, sp, #0x28            ; 020D3E30 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D3E34 f88fbde8
	.word    0x0215AE58          ; 020D3E38


Sub_020D3E3C::
; General logic (not yet identified)
; arm at 0x020D3E3C, 0x26C bytes
; calls: Sub_020D5D0C, Sub_020C7E50, Sub_020D5D68, Sub_020B802C, ResourceRefAcquire, Thunk_020D5D58, Sub_020B8320, Sub_020892D0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D3E3C f8402de9
	sub      sp, sp, #8               ; 020D3E40 08d04de2
	mov      r7, r0                   ; 020D3E44 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D3E48 8c0097e5
	mov      r6, #0                   ; 020D3E4C 0060a0e3
	add      r0, r0, #0x200           ; 020D3E50 020c80e2
	strh     r6, [r0, #0x18]          ; 020D3E54 b861c0e1
	ldr      r1, [r7, #0x8c]          ; 020D3E58 8c1097e5
	mov      r0, r6                   ; 020D3E5C 0600a0e1
	add      r1, r1, #0x200           ; 020D3E60 021c81e2
	strh     r6, [r1, #0x1a]          ; 020D3E64 ba61c1e1
	bl       Sub_020D5D0C             ; 020D3E68 a70700eb
	mov      r5, #1                   ; 020D3E6C 0150a0e3
	mov      r1, r0                   ; 020D3E70 0010a0e1
	mov      r0, r7                   ; 020D3E74 0700a0e1
	mov      r2, r5                   ; 020D3E78 0520a0e1
	bl       Sub_020C7E50             ; 020D3E7C f3cfffeb
	mov      r0, r5                   ; 020D3E80 0500a0e1
	bl       Sub_020D5D68             ; 020D3E84 b70700eb
	sub      r4, r5, #2               ; 020D3E88 024045e2
	str      r4, [sp]                 ; 020D3E8C 00408de5
	str      r4, [sp, #4]             ; 020D3E90 04408de5
	ldr      r1, [r7, #0x20]          ; 020D3E94 201097e5
	ldr      r2, [r7, #0x24]          ; 020D3E98 242097e5
	lsl      r1, r1, #0x10            ; 020D3E9C 0118a0e1
	asr      r1, r1, #0x10            ; 020D3EA0 4118a0e1
	lsl      r2, r2, #0x10            ; 020D3EA4 0228a0e1
	asr      r2, r2, #0x10            ; 020D3EA8 4228a0e1
	ldr      r3, [r7, #0x28]          ; 020D3EAC 283097e5
	lsl      r3, r3, #0x10            ; 020D3EB0 0338a0e1
	asr      r3, r3, #0x10            ; 020D3EB4 4338a0e1
	bl       Sub_020B802C             ; 020D3EB8 5b90ffeb
	mov      r0, r6                   ; 020D3EBC 0600a0e1
	bl       ResourceRefAcquire       ; 020D3EC0 99d3feeb
	mov      r0, #6                   ; 020D3EC4 0600a0e3
	bl       Thunk_020D5D58           ; 020D3EC8 a20700eb
	mov      r1, r0                   ; 020D3ECC 0010a0e1
	ldr      r0, [r7, #0x28]          ; 020D3ED0 280097e5
	lsl      r0, r0, #0x10            ; 020D3ED4 0008a0e1
	asr      r0, r0, #0x10            ; 020D3ED8 4008a0e1
	str      r0, [sp]                 ; 020D3EDC 00008de5
	ldr      r0, [r7, #0x8c]          ; 020D3EE0 8c0097e5
	ldr      r2, [r7, #0x20]          ; 020D3EE4 202097e5
	ldr      r0, [r0]                 ; 020D3EE8 000090e5
	lsl      r2, r2, #0x10            ; 020D3EEC 0228a0e1
	asr      r2, r2, #0x10            ; 020D3EF0 4228a0e1
	ldr      r3, [r7, #0x24]          ; 020D3EF4 243097e5
	sub      r3, r3, #1               ; 020D3EF8 013043e2
	lsl      r3, r3, #0x10            ; 020D3EFC 0338a0e1
	asr      r3, r3, #0x10            ; 020D3F00 4338a0e1
	bl       Sub_020B8320             ; 020D3F04 0591ffeb
	ldr      r0, [r7, #0x8c]          ; 020D3F08 8c0097e5
	ldr      r0, [r0]                 ; 020D3F0C 000090e5
	bl       Sub_020892D0             ; 020D3F10 eed4feeb
	mov      r0, r7                   ; 020D3F14 0700a0e1
	mov      r1, r5                   ; 020D3F18 0510a0e1
	bl       UiMsgSlotLoad            ; 020D3F1C 6ed0ffeb
	mov      r2, r4                   ; 020D3F20 0420a0e1
	mov      r0, r7                   ; 020D3F24 0700a0e1
	mov      r1, r6                   ; 020D3F28 0610a0e1
	bl       Sub_020C7294             ; 020D3F2C d8ccffeb
	ldr      r2, [r7, #0x8c]          ; 020D3F30 8c2097e5
	mov      r1, r5                   ; 020D3F34 0510a0e1
	add      r2, r2, #0x200           ; 020D3F38 022c82e2
	strh     r0, [r2, #0x10]          ; 020D3F3C b001c2e1
	mov      r0, r7                   ; 020D3F40 0700a0e1
	mov      r2, #0x47                ; 020D3F44 4720a0e3
	bl       UiMsgSlotGetString       ; 020D3F48 7dd0ffeb
	ldr      r2, [r7, #0x8c]          ; 020D3F4C 8c2097e5
	mov      r1, #4                   ; 020D3F50 0410a0e3
	add      r2, r2, #0x200           ; 020D3F54 022c82e2
	ldrsh    r4, [r2, #0x10]          ; 020D3F58 f041d2e1
	mov      r2, r6                   ; 020D3F5C 0620a0e1
	mov      r3, r6                   ; 020D3F60 0630a0e1
	str      r4, [sp]                 ; 020D3F64 00408de5
	str      r0, [sp, #4]             ; 020D3F68 04008de5
	mov      r0, r7                   ; 020D3F6C 0700a0e1
	bl       Sub_020C67B0             ; 020D3F70 0ecaffeb
	ldr      r0, [r7, #0x8c]          ; 020D3F74 8c0097e5
	add      r0, r0, #0x200           ; 020D3F78 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D3F7C f001d0e1
	cmp      r0, #0                   ; 020D3F80 000050e3
	bne      .loc_020D3F90            ; 020D3F84 0100001a
	mov      r0, r5                   ; 020D3F88 0500a0e1
	b        .loc_020D3F94            ; 020D3F8C 000000ea
.loc_020D3F90:
	mov      r0, r6                   ; 020D3F90 0600a0e1
.loc_020D3F94:
	bl       Thunk_020930A8           ; 020D3F94 43fcfeeb
	mov      r5, #0                   ; 020D3F98 0050a0e3
	mov      r0, r7                   ; 020D3F9C 0700a0e1
	mov      r1, r5                   ; 020D3FA0 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020D3FA4 e8caffeb
	mov      r0, #4                   ; 020D3FA8 0400a0e3
	bl       Thunk_020D5D20           ; 020D3FAC 5b0700eb
	mov      r4, #1                   ; 020D3FB0 0140a0e3
	mov      r1, r0                   ; 020D3FB4 0010a0e1
	mov      r0, r7                   ; 020D3FB8 0700a0e1
	mov      r2, r4                   ; 020D3FBC 0420a0e1
	bl       Sub_020C6D20             ; 020D3FC0 56cbffeb
	mov      r0, r5                   ; 020D3FC4 0500a0e1
	bl       Sub_020D5D8C             ; 020D3FC8 6f0700eb
	ldr      r1, [r7, #0x20]          ; 020D3FCC 201097e5
	ldr      r2, [r7, #0x2c]          ; 020D3FD0 2c2097e5
	lsl      r1, r1, #0x10            ; 020D3FD4 0118a0e1
	asr      r1, r1, #0x10            ; 020D3FD8 4118a0e1
	lsl      r2, r2, #0x10            ; 020D3FDC 0228a0e1
	asr      r2, r2, #0x10            ; 020D3FE0 4228a0e1
	mov      r3, #5                   ; 020D3FE4 0530a0e3
	bl       Sub_020B8E74             ; 020D3FE8 a193ffeb
	ldr      r2, [r7, #0x8c]          ; 020D3FEC 8c2097e5
	mov      r1, r4                   ; 020D3FF0 0410a0e1
	str      r0, [r2, #0x124]         ; 020D3FF4 240182e5
	mov      r0, r7                   ; 020D3FF8 0700a0e1
	mov      r2, #0x37                ; 020D3FFC 3720a0e3
	bl       UiMsgSlotGetString       ; 020D4000 4fd0ffeb
	mov      r1, r0                   ; 020D4004 0010a0e1
	ldr      r0, [r7, #0x8c]          ; 020D4008 8c0097e5
	ldr      r0, [r0, #0x124]         ; 020D400C 240190e5
	bl       Thunk_020B8F30           ; 020D4010 c693ffeb
	mov      r6, #0xa                 ; 020D4014 0a60a0e3
	mov      r0, r6                   ; 020D4018 0600a0e1
	bl       Sub_020D5D30             ; 020D401C 430700eb
	mov      r1, r4                   ; 020D4020 0410a0e1
	mov      r2, r0                   ; 020D4024 0020a0e1
	mov      r0, r7                   ; 020D4028 0700a0e1
	bl       UiMsgSlotGetString       ; 020D402C 44d0ffeb
	sub      r4, r6, #0xb             ; 020D4030 0b4046e2
	ldr      r2, [r7, #0x8c]          ; 020D4034 8c2097e5
	mov      r1, r5                   ; 020D4038 0510a0e1
	ldr      r6, [r2]                 ; 020D403C 006092e5
	mov      r2, r5                   ; 020D4040 0520a0e1
	str      r4, [sp]                 ; 020D4044 00408de5
	str      r0, [sp, #4]             ; 020D4048 04008de5
	mov      r0, r6                   ; 020D404C 0600a0e1
	mov      r3, r5                   ; 020D4050 0530a0e1
	bl       Sub_0208927C             ; 020D4054 88d4feeb
	mov      r0, r6                   ; 020D4058 0600a0e1
	bl       Sub_020892A4             ; 020D405C 90d4feeb
	mov      r0, r7                   ; 020D4060 0700a0e1
	bl       Sub_020C879C             ; 020D4064 ccd1ffeb
	mov      r2, r5                   ; 020D4068 0520a0e1
	mov      r3, r4                   ; 020D406C 0430a0e1
	ldr      r0, [r7, #0x8c]          ; 020D4070 8c0097e5
	mov      r1, #0xf                 ; 020D4074 0f10a0e3
	add      r0, r0, #0x19c           ; 020D4078 670f80e2
	bl       Sub_020B8A78             ; 020D407C 7d92ffeb
	ldr      r1, [r7, #0x8c]          ; 020D4080 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D4084 d40191e5
	orr      r0, r0, #2               ; 020D4088 020080e3
	str      r0, [r1, #0x1d4]         ; 020D408C d40181e5
	ldr      r1, [r7, #0x8c]          ; 020D4090 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D4094 d40191e5
	orr      r0, r0, #4               ; 020D4098 040080e3
	str      r0, [r1, #0x1d4]         ; 020D409C d40181e5
	add      sp, sp, #8               ; 020D40A0 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020D40A4 f880bde8


Sub_020D40A8::
; General logic (not yet identified)
; arm at 0x020D40A8, 0x2C bytes
; calls: TaskGetCurrent, Sub_020D435C, FieldItemMenuStateMachine
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D40A8 10402de9
	bl       TaskGetCurrent           ; 020D40AC 2394feeb
	mov      r4, r0                   ; 020D40B0 0040a0e1
	ldr      r1, [r4, #0x8c]          ; 020D40B4 8c1094e5
	ldr      r1, [r1, #0x1d4]         ; 020D40B8 d41191e5
	tst      r1, #0x10                ; 020D40BC 100011e3
	popne    {r4, pc}                 ; 020D40C0 1080bd18
	bl       Sub_020D435C             ; 020D40C4 a40000eb
	mov      r0, r4                   ; 020D40C8 0400a0e1
	bl       FieldItemMenuStateMachine ; 020D40CC 170000eb
	pop      {r4, pc}                 ; 020D40D0 1080bde8


Sub_020D40D4::
; General logic (not yet identified)
; arm at 0x020D40D4, 0x5C bytes
; calls: TaskGetCurrent, Sub_020B8308, ResourceRefRelease, Thunk_02092F3C, UiObjSlotsResetOrFree, Thunk_020B8F48, Sub_020C7EFC, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D40D4 38402de9
	bl       TaskGetCurrent           ; 020D40D8 1894feeb
	mov      r5, r0                   ; 020D40DC 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020D40E0 8c0095e5
	ldr      r0, [r0]                 ; 020D40E4 000090e5
	bl       Sub_020B8308             ; 020D40E8 8690ffeb
	mov      r0, #0                   ; 020D40EC 0000a0e3
	bl       ResourceRefRelease       ; 020D40F0 2bd3feeb
	bl       Thunk_02092F3C           ; 020D40F4 90fbfeeb
	mov      r4, #1                   ; 020D40F8 0140a0e3
	mov      r0, r5                   ; 020D40FC 0500a0e1
	mov      r1, r4                   ; 020D4100 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D4104 90caffeb
	ldr      r0, [r5, #0x8c]          ; 020D4108 8c0095e5
	ldr      r0, [r0, #0x124]         ; 020D410C 240190e5
	bl       Thunk_020B8F48           ; 020D4110 8c93ffeb
	mov      r0, r5                   ; 020D4114 0500a0e1
	mov      r1, r4                   ; 020D4118 0410a0e1
	bl       Sub_020C7EFC             ; 020D411C 76cfffeb
	mov      r0, r5                   ; 020D4120 0500a0e1
	mov      r1, r4                   ; 020D4124 0410a0e1
	bl       UiMsgSlotFree            ; 020D4128 ffcfffeb
	pop      {r3, r4, r5, pc}         ; 020D412C 3880bde8


FieldItemMenuStateMachine::
; Field item-menu state machine; selected item id is the s16 at
; [[ctx+0x8c]+0x218].
; arm at 0x020D4130, 0x1EC bytes
; calls: Thunk_0207A3C0, Thunk_020D5D7C, Sub_020B8B0C, Sub_0209AB68, Sub_020C6660, ItemIsInstantUse, Sub_020C832C, ItemUseGateDisk ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020D4130 f0412de9
	mov      r8, r0                   ; 020D4134 0080a0e1
	ldr      r0, [r8, #0x8c]          ; 020D4138 8c0098e5
	mov      r6, #0                   ; 020D413C 0060a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D4140 d40190e5
	tst      r0, #0x10000000          ; 020D4144 010210e3
	popne    {r4, r5, r6, r7, r8, pc} ; 020D4148 f081bd18
	bl       Thunk_0207A3C0           ; 020D414C 9b98feeb
	mov      r5, r0                   ; 020D4150 0050a0e1
	mov      r0, r6                   ; 020D4154 0600a0e1
	bl       Thunk_020D5D7C           ; 020D4158 070700eb
	mov      r4, #7                   ; 020D415C 0740a0e3
	mov      r1, r0                   ; 020D4160 0010a0e1
	mov      r0, r6                   ; 020D4164 0600a0e1
	mov      r2, r4                   ; 020D4168 0420a0e1
	bl       Sub_020B8B0C             ; 020D416C 6692ffeb
	mov      r0, r6                   ; 020D4170 0600a0e1
	bl       Thunk_020D5D7C           ; 020D4174 000700eb
	mov      r2, r4                   ; 020D4178 0420a0e1
	mov      r1, r0                   ; 020D417C 0010a0e1
	mov      r4, #1                   ; 020D4180 0140a0e3
	mov      r0, r4                   ; 020D4184 0400a0e1
	bl       Sub_020B8B0C             ; 020D4188 5f92ffeb
	mov      r7, r0                   ; 020D418C 0070a0e1
	ldr      r1, [r8, #0x8c]          ; 020D4190 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020D4194 d40191e5
	tst      r0, #1                   ; 020D4198 010010e3
	beq      .loc_020D4254            ; 020D419C 2c00000a
	bl       Sub_0209AB68             ; 020D41A0 701affeb
	cmp      r0, #1                   ; 020D41A4 010050e3
	bne      Sub_020D431C             ; 020D41A8 5b00001a
	ldr      r2, [r8, #0x8c]          ; 020D41AC 8c2098e5
	mov      r0, r4                   ; 020D41B0 0400a0e1
	ldr      r1, [r2, #0x1d4]         ; 020D41B4 d41192e5
	bic      r1, r1, #1               ; 020D41B8 0110c1e3
	str      r1, [r2, #0x1d4]         ; 020D41BC d41182e5
	ldr      r1, [r8, #0x8c]          ; 020D41C0 8c1098e5
	ldr      r1, [r1, #0x28]          ; 020D41C4 281091e5
	bl       Sub_020C6660             ; 020D41C8 24c9ffeb
	ldr      r1, [r8, #0x8c]          ; 020D41CC 8c1098e5
	ldr      r0, [r1, #0x1d0]         ; 020D41D0 d00191e5
	cmp      r0, #0                   ; 020D41D4 000050e3
	bne      .loc_020D4244            ; 020D41D8 1900001a
	add      r0, r1, #0x200           ; 020D41DC 020c81e2
	ldrsh    r0, [r0, #0x18]          ; 020D41E0 f801d0e1
	bl       ItemIsInstantUse         ; 020D41E4 2d0100eb
	cmp      r0, #0                   ; 020D41E8 000050e3
	bne      .loc_020D420C            ; 020D41EC 0600001a
	bl       Sub_020C832C             ; 020D41F0 4dd0ffeb
	ldr      r1, [r8, #0x8c]          ; 020D41F4 8c1098e5
	sub      r2, r4, #2               ; 020D41F8 022044e2
	mov      r0, r8                   ; 020D41FC 0800a0e1
	str      r2, [r1, #0x1d8]         ; 020D4200 d82181e5
	bl       ItemUseGateDisk          ; 020D4204 3e0100eb
	b        Sub_020D431C             ; 020D4208 430000ea
.loc_020D420C:
	bl       Sub_020C8314             ; 020D420C 40d0ffeb
	ldr      r0, [r8, #0x8c]          ; 020D4210 8c0098e5
	mov      r1, #0x3d                ; 020D4214 3d10a0e3
	str      r1, [r0, #0x1d8]         ; 020D4218 d81180e5
	ldr      r1, [r8, #0x40]          ; 020D421C 401098e5
	ldrh     r0, [r1]                 ; 020D4220 b000d1e1
	orr      r0, r0, #0x80            ; 020D4224 800080e3
	strh     r0, [r1]                 ; 020D4228 b000c1e1
	ldr      r0, [r8, #0x8c]          ; 020D422C 8c0098e5
	ldr      r1, [r8, #0x4c]          ; 020D4230 4c1098e5
	add      r0, r0, #0x200           ; 020D4234 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D4238 f801d0e1
	strh     r0, [r1]                 ; 020D423C b000c1e1
	b        Sub_020D431C             ; 020D4240 350000ea
.loc_020D4244:
	cmp      r0, #1                   ; 020D4244 010050e3
	bne      Sub_020D431C             ; 020D4248 3300001a
	mov      r0, r6                   ; 020D424C 0600a0e1
	b        .loc_020D4318            ; 020D4250 300000ea
.loc_020D4254:
	tst      r5, #1                   ; 020D4254 010015e3
	bne      .loc_020D426C            ; 020D4258 0300001a
	add      r0, r1, #0x200           ; 020D425C 020c81e2
	ldrsh    r0, [r0, #0x1a]          ; 020D4260 fa01d0e1
	cmp      r7, r0                   ; 020D4264 000057e1
	bne      .loc_020D4274            ; 020D4268 0100001a
.loc_020D426C:
	mov      r6, #2                   ; 020D426C 0260a0e3
	b        .loc_020D4288            ; 020D4270 040000ea
.loc_020D4274:
	tst      r5, #2                   ; 020D4274 020015e3
	bne      .loc_020D4284            ; 020D4278 0100001a
	cmp      r7, #6                   ; 020D427C 060057e3
	bne      .loc_020D4288            ; 020D4280 0000001a
.loc_020D4284:
	mov      r6, #1                   ; 020D4284 0160a0e3
.loc_020D4288:
	cmp      r6, #0                   ; 020D4288 000056e3
	beq      Sub_020D431C             ; 020D428C 2200000a
	ldr      r0, [r1, #0x1d4]         ; 020D4290 d40191e5
	cmp      r6, #1                   ; 020D4294 010056e3
	orr      r0, r0, #4               ; 020D4298 040080e3
	str      r0, [r1, #0x1d4]         ; 020D429C d40181e5
	bne      .loc_020D42F0            ; 020D42A0 1200001a
	bl       Sub_020C8314             ; 020D42A4 1ad0ffeb
	ldr      r0, [r8, #0x8c]          ; 020D42A8 8c0098e5
	mov      r1, #0x17                ; 020D42AC 1710a0e3
	str      r1, [r0, #0x1d8]         ; 020D42B0 d81180e5
	ldr      r0, [r8, #0x8c]          ; 020D42B4 8c0098e5
	add      r0, r0, #0x200           ; 020D42B8 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D42BC f001d0e1
	cmp      r0, #0                   ; 020D42C0 000050e3
	bne      .loc_020D42CC            ; 020D42C4 0000001a
	b        .loc_020D42D4            ; 020D42C8 010000ea
.loc_020D42CC:
	cmp      r7, #6                   ; 020D42CC 060057e3
	bne      .loc_020D42DC            ; 020D42D0 0100001a
.loc_020D42D4:
	mov      r0, #2                   ; 020D42D4 0200a0e3
	bl       Sub_0208C1D4             ; 020D42D8 bddffeeb
.loc_020D42DC:
	ldr      r1, [r8, #0x8c]          ; 020D42DC 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020D42E0 d40191e5
	orr      r0, r0, #0x10            ; 020D42E4 100080e3
	str      r0, [r1, #0x1d4]         ; 020D42E8 d40181e5
	b        Sub_020D431C             ; 020D42EC 0a0000ea
.loc_020D42F0:
	cmp      r6, #2                   ; 020D42F0 020056e3
	bne      Sub_020D431C             ; 020D42F4 0800001a
	ldr      r0, [r8, #0x8c]          ; 020D42F8 8c0098e5
	add      r0, r0, #0x200           ; 020D42FC 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D4300 f001d0e1
	cmp      r0, #0                   ; 020D4304 000050e3
	ble      Sub_020D431C             ; 020D4308 030000da
	mov      r0, r8                   ; 020D430C 0800a0e1
	bl       Sub_020D4568             ; 020D4310 940000eb
	mov      r0, #1                   ; 020D4314 0100a0e3
.loc_020D4318:
	bl       Thunk_020930A8           ; 020D4318 62fbfeeb


Sub_020D431C::
; General logic (not yet identified)
; arm at 0x020D431C, 0x40 bytes
; calls: Sub_020D4520
; called from 1 known site(s)
	.arm
	ldr      r2, [r8, #0x8c]          ; 020D431C 8c2098e5
	add      r0, r2, #0x200           ; 020D4320 020c82e2
	ldrsh    r1, [r0, #0x10]          ; 020D4324 f011d0e1
	cmp      r1, #0                   ; 020D4328 000051e3
	pople    {r4, r5, r6, r7, r8, pc} ; 020D432C f081bdd8
	ldr      r1, [r2, #0x1d4]         ; 020D4330 d41192e5
	tst      r1, #4                   ; 020D4334 040011e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020D4338 f081bd08
	ldrsh    r1, [r0, #0x18]          ; 020D433C f811d0e1
	mov      r0, r8                   ; 020D4340 0800a0e1
	bl       Sub_020D4520             ; 020D4344 750000eb
	ldr      r1, [r8, #0x8c]          ; 020D4348 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020D434C d40191e5
	bic      r0, r0, #4               ; 020D4350 0400c0e3
	str      r0, [r1, #0x1d4]         ; 020D4354 d40181e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020D4358 f081bde8


Sub_020D435C::
; Uses multiply instructions
; Contains a loop
; arm at 0x020D435C, 0x158 bytes
; calls: Sub_020B8A98, Sub_0209310C, Sub_020936E4, Sub_020D44B4, Sub_020AC8E4, MsgGetStringBank7, Sub_02093398, Thunk_0209320C ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D435C f84f2de9
	sub      sp, sp, #0x10            ; 020D4360 10d04de2
	mov      sl, r0                   ; 020D4364 00a0a0e1
	ldr      r1, [sl, #0x8c]          ; 020D4368 8c109ae5
	add      r0, r1, #0x200           ; 020D436C 020c81e2
	ldrsh    r0, [r0, #0x10]          ; 020D4370 f001d0e1
	cmp      r0, #0                   ; 020D4374 000050e3
	addle    sp, sp, #0x10            ; 020D4378 10d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D437C f88fbdd8
	add      r0, r1, #0x19c           ; 020D4380 670f81e2
	bl       Sub_020B8A98             ; 020D4384 c391ffeb
	ldr      r1, [sl, #0x8c]          ; 020D4388 8c109ae5
	add      r2, sp, #8               ; 020D438C 08208de2
	add      r0, r1, #0x100           ; 020D4390 010c81e2
	ldrsh    r0, [r0, #0xa2]          ; 020D4394 f20ad0e1
	cmp      r0, #1                   ; 020D4398 010050e3
	ldreq    r0, [r1, #0x1d4]         ; 020D439C d4019105
	orreq    r0, r0, #4               ; 020D43A0 04008003
	streq    r0, [r1, #0x1d4]         ; 020D43A4 d4018105
	add      r0, sp, #0xc             ; 020D43A8 0c008de2
	add      r1, sp, #0xa             ; 020D43AC 0a108de2
	bl       Sub_0209310C             ; 020D43B0 55fbfeeb
	bl       Sub_020936E4             ; 020D43B4 cafcfeeb
	cmp      r0, #1                   ; 020D43B8 010050e3
	beq      .loc_020D43D4            ; 020D43BC 0400000a
	ldr      r0, [sl, #0x8c]          ; 020D43C0 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D43C4 d40190e5
	tst      r0, #2                   ; 020D43C8 020010e3
	addeq    sp, sp, #0x10            ; 020D43CC 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D43D0 f88fbd08
.loc_020D43D4:
	ldr      r2, [sl, #0x8c]          ; 020D43D4 8c209ae5
	ldrsh    r1, [sp, #0xc]           ; 020D43D8 fc10dde1
	add      r0, r2, #0x200           ; 020D43DC 020c82e2
	ldrsh    r0, [r0, #0x10]          ; 020D43E0 f001d0e1
	ldr      r8, [r2, #0x1c4]         ; 020D43E4 c48192e5
	cmp      r1, #0                   ; 020D43E8 000051e3
	str      r0, [sp, #4]             ; 020D43EC 04008de5
	mov      r7, #0                   ; 020D43F0 0070a0e3
	ble      Sub_020D44B4             ; 020D43F4 2e0000da
	mov      r6, r7                   ; 020D43F8 0760a0e1
	mov      r5, #1                   ; 020D43FC 0150a0e3
	mov      fp, #0xa                 ; 020D4400 0ab0a0e3
	mov      r4, #0x1c                ; 020D4404 1c40a0e3
.loc_020D4408:
	ldrsh    r0, [sp, #0xa]           ; 020D4408 fa00dde1
	add      r1, r7, r0               ; 020D440C 001087e0
	mov      r0, #0x1c                ; 020D4410 1c00a0e3
	mul      r0, r1, r0               ; 020D4414 910000e0
	ldrsh    r0, [r8, r0]             ; 020D4418 f00098e1
	bl       Sub_020AC8E4             ; 020D441C 3061ffeb
	ldrsh    r0, [r0, #4]             ; 020D4420 f400d0e1
	bl       MsgGetStringBank7        ; 020D4424 12c800eb
	str      r0, [sp]                 ; 020D4428 00008de5
	mov      r0, r7                   ; 020D442C 0700a0e1
	mov      r1, r6                   ; 020D4430 0610a0e1
	mov      r2, #0x20                ; 020D4434 2020a0e3
	mov      r3, r6                   ; 020D4438 0630a0e1
	bl       Sub_02093398             ; 020D443C d5fbfeeb
	mov      r0, r7                   ; 020D4440 0700a0e1
	mov      r1, #0xb                 ; 020D4444 0b10a0e3
	bl       Thunk_0209320C           ; 020D4448 6ffbfeeb
	ldr      r0, [sl, #0x8c]          ; 020D444C 8c009ae5
	mov      r1, r6                   ; 020D4450 0610a0e1
	ldr      r0, [r0, #0x224]         ; 020D4454 240290e5
	mov      r2, #0xa                 ; 020D4458 0a20a0e3
	mla      sb, r7, fp, r0           ; 020D445C 970b29e0
	mov      r0, sb                   ; 020D4460 0900a0e1
	bl       MiCpuFill8               ; 020D4464 c7cefceb
	ldrsh    r0, [sp, #0xa]           ; 020D4468 fa00dde1
	mov      r1, sb                   ; 020D446C 0910a0e1
	mov      r2, r5                   ; 020D4470 0520a0e1
	add      r3, r7, r0               ; 020D4474 003087e0
	mla      r0, r3, r4, r8           ; 020D4478 938420e0
	ldrsh    r0, [r0, #2]             ; 020D447C f200d0e1
	bl       Sub_02093534             ; 020D4480 2bfcfeeb
	str      sb, [sp]                 ; 020D4484 00908de5
	mov      r0, r7                   ; 020D4488 0700a0e1
	mov      r1, r5                   ; 020D448C 0510a0e1
	mov      r2, #0x80                ; 020D4490 8020a0e3
	mov      r3, r6                   ; 020D4494 0630a0e1
	bl       Sub_02093398             ; 020D4498 befbfeeb
	add      r0, r7, #1               ; 020D449C 010087e2
	lsl      r0, r0, #0x10            ; 020D44A0 0008a0e1
	ldrsh    r1, [sp, #0xc]           ; 020D44A4 fc10dde1
	asr      r7, r0, #0x10            ; 020D44A8 4078a0e1
	cmp      r1, r0, asr #16          ; 020D44AC 400851e1
	bgt      .loc_020D4408            ; 020D44B0 d4ffffca


Sub_020D44B4::
; Uses multiply instructions
; arm at 0x020D44B4, 0x6C bytes
; calls: Sub_02092F8C, Sub_020B8A78
; called from 1 known site(s)
	.arm
	ldr      r0, [sp, #4]             ; 020D44B4 04009de5
	bl       Sub_02092F8C             ; 020D44B8 b3fafeeb
	ldr      r3, [sl, #0x8c]          ; 020D44BC 8c309ae5
	mov      r0, #0x1c                ; 020D44C0 1c00a0e3
	ldr      r1, [r3, #0x1d4]         ; 020D44C4 d41193e5
	mov      r2, #0                   ; 020D44C8 0020a0e3
	bic      r1, r1, #2               ; 020D44CC 0210c1e3
	str      r1, [r3, #0x1d4]         ; 020D44D0 d41183e5
	ldrsh    r5, [sp, #0xa]           ; 020D44D4 fa50dde1
	ldrsh    r4, [sp, #8]             ; 020D44D8 f840dde1
	ldr      r1, [sl, #0x8c]          ; 020D44DC 8c109ae5
	sub      r3, r2, #1               ; 020D44E0 013042e2
	add      r4, r5, r4               ; 020D44E4 044085e0
	mul      r0, r4, r0               ; 020D44E8 940000e0
	ldrsh    r4, [r8, r0]             ; 020D44EC f04098e1
	add      r0, r1, #0x200           ; 020D44F0 020c81e2
	mov      r1, #0xf                 ; 020D44F4 0f10a0e3
	strh     r4, [r0, #0x18]          ; 020D44F8 b841c0e1
	ldr      r0, [sl, #0x8c]          ; 020D44FC 8c009ae5
	ldrsh    r4, [sp, #8]             ; 020D4500 f840dde1
	add      r0, r0, #0x200           ; 020D4504 020c80e2
	strh     r4, [r0, #0x1a]          ; 020D4508 ba41c0e1
	ldr      r0, [sl, #0x8c]          ; 020D450C 8c009ae5
	add      r0, r0, #0x19c           ; 020D4510 670f80e2
	bl       Sub_020B8A78             ; 020D4514 5791ffeb
	add      sp, sp, #0x10            ; 020D4518 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D451C f88fbde8


Sub_020D4520::
; General logic (not yet identified)
; arm at 0x020D4520, 0x48 bytes
; calls: Sub_020BBA54
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020D4520 00402de9
	sub      sp, sp, #0x14            ; 020D4524 14d04de2
	mov      r3, #6                   ; 020D4528 0630a0e3
	add      r2, sp, #4               ; 020D452C 04208de2
	sub      ip, sp, #0xc             ; 020D4530 0cc04de2
	mov      lr, r0                   ; 020D4534 00e0a0e1
	str      r3, [sp, #4]             ; 020D4538 04308de5
	strh     r1, [sp, #0xc]           ; 020D453C bc10cde1
	ldm      r2, {r0, r1, r2, r3}     ; 020D4540 0f0092e8
	stm      ip, {r0, r1, r2, r3}     ; 020D4544 0f008ce8
	ldr      r0, [lr, #0x1c]          ; 020D4548 1c009ee5
	ldm      ip, {r1, r2, r3}         ; 020D454C 0e009ce8
	rsb      r0, r0, #1               ; 020D4550 010060e2
	lsl      r0, r0, #0x10            ; 020D4554 0008a0e1
	asr      r0, r0, #0x10            ; 020D4558 4008a0e1
	bl       Sub_020BBA54             ; 020D455C 3c9dffeb
	add      sp, sp, #0x14            ; 020D4560 14d08de2
	ldm      sp!, {pc}                ; 020D4564 0080bde8


Sub_020D4568::
; General logic (not yet identified)
; arm at 0x020D4568, 0x38 bytes
; calls: Sub_020AC8E4, MsgGetStringBank7
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020D4568 f0412de9
	sub      sp, sp, #0x18            ; 020D456C 18d04de2
	mov      r8, r0                   ; 020D4570 0080a0e1
	ldr      r0, [r8, #0x8c]          ; 020D4574 8c0098e5
	mov      r7, #0                   ; 020D4578 0070a0e3
	add      r0, r0, #0x200           ; 020D457C 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D4580 f801d0e1
	bl       Sub_020AC8E4             ; 020D4584 d660ffeb
	ldrsh    r0, [r0, #4]             ; 020D4588 f400d0e1
	bl       MsgGetStringBank7        ; 020D458C b8c700eb
	mov      r6, r7                   ; 020D4590 0760a0e1
	str      r0, [sp, #0xc]           ; 020D4594 0c008de5
	mov      r5, #1                   ; 020D4598 0150a0e3
	add      r4, sp, #0xc             ; 020D459C 0c408de2


Sub_020D45A0::
; General logic (not yet identified)
; arm at 0x020D45A0, 0xA0 bytes
; calls: Sub_020D5D30, UiMsgSlotGetString, Sub_020D45A0, Sub_020D4640, Sub_020C651C, Sub_020C6660
; called from 1 known site(s)
	.arm
	add      r0, r6, #6               ; 020D45A0 060086e2
	lsl      r0, r0, #1               ; 020D45A4 8000a0e1
	bl       Sub_020D5D30             ; 020D45A8 e00500eb
	mov      r2, r0                   ; 020D45AC 0020a0e1
	mov      r0, r8                   ; 020D45B0 0800a0e1
	mov      r1, r5                   ; 020D45B4 0510a0e1
	bl       UiMsgSlotGetString       ; 020D45B8 e1ceffeb
	add      r1, r6, #1               ; 020D45BC 011086e2
	add      r2, r4, r6, lsl #2       ; 020D45C0 062184e0
	lsl      r1, r1, #0x10            ; 020D45C4 0118a0e1
	asr      r6, r1, #0x10            ; 020D45C8 4168a0e1
	str      r0, [r2, #4]             ; 020D45CC 040082e5
	cmp      r6, #2                   ; 020D45D0 020056e3
	blt      Sub_020D45A0             ; 020D45D4 f1ffffba
	mov      r0, r8                   ; 020D45D8 0800a0e1
	orr      r7, r7, #0x10000         ; 020D45DC 017887e3
	bl       Sub_020D4640             ; 020D45E0 160000eb
	cmp      r0, #0                   ; 020D45E4 000050e3
	orrne    r7, r7, #0x800           ; 020D45E8 027b8713
	str      r7, [sp]                 ; 020D45EC 00708de5
	mov      r4, #0                   ; 020D45F0 0040a0e3
	str      r4, [sp, #4]             ; 020D45F4 04408de5
	ldr      r0, [r8, #0x8c]          ; 020D45F8 8c0098e5
	add      r3, sp, #0x10            ; 020D45FC 10308de2
	ldr      r1, [r0, #0x28]          ; 020D4600 281090e5
	mov      r0, r8                   ; 020D4604 0800a0e1
	str      r1, [sp, #8]             ; 020D4608 08108de5
	ldr      r2, [sp, #0xc]           ; 020D460C 0c209de5
	mov      r1, #2                   ; 020D4610 0210a0e3
	bl       Sub_020C651C             ; 020D4614 c0c7ffeb
	ldr      r2, [r8, #0x8c]          ; 020D4618 8c2098e5
	mov      r0, r4                   ; 020D461C 0400a0e1
	ldr      r1, [r2, #0x1d4]         ; 020D4620 d41192e5
	orr      r1, r1, #1               ; 020D4624 011081e3
	str      r1, [r2, #0x1d4]         ; 020D4628 d41182e5
	ldr      r1, [r8, #0x8c]          ; 020D462C 8c1098e5
	ldr      r1, [r1, #0x28]          ; 020D4630 281091e5
	bl       Sub_020C6660             ; 020D4634 09c8ffeb
	add      sp, sp, #0x18            ; 020D4638 18d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020D463C f081bde8


Sub_020D4640::
; General logic (not yet identified)
; arm at 0x020D4640, 0x60 bytes
; calls: Sub_020AC8E4, Sub_020D46D8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020D4640 10402de9
	mov      r4, r0                   ; 020D4644 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020D4648 8c0094e5
	add      r0, r0, #0x200           ; 020D464C 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D4650 f801d0e1
	bl       Sub_020AC8E4             ; 020D4654 a260ffeb
	cmp      r0, #0                   ; 020D4658 000050e3
	mvneq    r0, #0                   ; 020D465C 0000e003
	popeq    {r4, pc}                 ; 020D4660 1080bd08
	ldr      r1, [r0, #0xc]           ; 020D4664 0c1090e5
	ldrb     r0, [r1, #1]             ; 020D4668 0100d1e5
	tst      r0, #2                   ; 020D466C 020010e3
	mvneq    r0, #0                   ; 020D4670 0000e003
	popeq    {r4, pc}                 ; 020D4674 1080bd08
	ldrsb    r0, [r1, #4]             ; 020D4678 d400d1e1
	cmp      r0, #0xa                 ; 020D467C 0a0050e3
	bne      .loc_020D4698            ; 020D4680 0400001a
	mov      r0, r4                   ; 020D4684 0400a0e1
	bl       Sub_020D46D8             ; 020D4688 120000eb
	cmp      r0, #0                   ; 020D468C 000050e3
	mvnne    r0, #0                   ; 020D4690 0000e013
	popne    {r4, pc}                 ; 020D4694 1080bd18
.loc_020D4698:
	mov      r0, #0                   ; 020D4698 0000a0e3
	pop      {r4, pc}                 ; 020D469C 1080bde8


ItemIsInstantUse::
; Returns 0 when the item's effect kind ([effect+4]) is 10 (Gate Disk: used
; immediately, no Digimon target), else -1 (go to the Digimon select state
; 0x3D).
; arm at 0x020D46A0, 0x38 bytes
; calls: Sub_020AC8E4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020D46A0 08402de9
	bl       Sub_020AC8E4             ; 020D46A4 8e60ffeb
	cmp      r0, #0                   ; 020D46A8 000050e3
	mvneq    r0, #0                   ; 020D46AC 0000e003
	popeq    {r3, pc}                 ; 020D46B0 0880bd08
	ldr      r0, [r0, #0xc]           ; 020D46B4 0c0090e5
	ldrsb    r0, [r0, #4]             ; 020D46B8 d400d0e1
	cmp      r0, #0xa                 ; 020D46BC 0a0050e3
	movne    r0, #1                   ; 020D46C0 0100a013
	moveq    r0, #0                   ; 020D46C4 0000a003
	lsl      r0, r0, #0x10            ; 020D46C8 0008a0e1
	asr      r0, r0, #0x10            ; 020D46CC 4008a0e1
	rsb      r0, r0, #0               ; 020D46D0 000060e2
	pop      {r3, pc}                 ; 020D46D4 0880bde8


Sub_020D46D8::
; General logic (not yet identified)
; arm at 0x020D46D8, 0x2C bytes
; calls: StageDataOpen, Sub_020ADDBC, StageMapRecordGet, StageDataClose
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020D46D8 10402de9
	mvn      r4, #0                   ; 020D46DC 0040e0e3
	bl       StageDataOpen            ; 020D46E0 047bffeb
	bl       Sub_020ADDBC             ; 020D46E4 b465ffeb
	bl       StageMapRecordGet        ; 020D46E8 287bffeb
	ldr      r0, [r0, #0x20]          ; 020D46EC 200090e5
	tst      r0, #8                   ; 020D46F0 080010e3
	movne    r4, #0                   ; 020D46F4 0040a013
	bl       StageDataClose           ; 020D46F8 0e7bffeb
	mov      r0, r4                   ; 020D46FC 0400a0e1
	pop      {r4, pc}                 ; 020D4700 1080bde8


ItemUseGateDisk::
; Gate Disk use: removes one of the selected item and sets event flag 0x77
; (DigiBase teleport event).
; arm at 0x020D4704, 0x24 bytes
; calls: InventoryAddItem, EventFlagSet
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020D4704 08402de9
	ldr      r0, [r0, #0x8c]          ; 020D4708 8c0090e5
	mvn      r1, #0                   ; 020D470C 0010e0e3
	add      r0, r0, #0x200           ; 020D4710 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D4714 f801d0e1
	bl       InventoryAddItem         ; 020D4718 4263ffeb
	mov      r0, #0x77                ; 020D471C 7700a0e3
	bl       EventFlagSet             ; 020D4720 4d62ffeb
	pop      {r3, pc}                 ; 020D4724 0880bde8


Sub_020D4728::
; General logic (not yet identified)
; arm at 0x020D4728, 0x90 bytes
; calls: Sub_020D5DA0, Sub_020C7E50, Sub_020D5DFC, Sub_020B802C, ResourceRefAcquire
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020D4728 f0472de9
	sub      sp, sp, #8               ; 020D472C 08d04de2
	mov      r8, r0                   ; 020D4730 0080a0e1
	ldr      r0, [r8, #0x8c]          ; 020D4734 8c0098e5
	mov      r5, #0                   ; 020D4738 0050a0e3
	str      r5, [r0, #0x1d4]         ; 020D473C d45180e5
	ldr      r0, [r8, #0x34]          ; 020D4740 340098e5
	mov      r4, #0                   ; 020D4744 0040a0e3
	cmp      r0, #0x1c                ; 020D4748 1c0050e3
	mov      r0, r4                   ; 020D474C 0400a0e1
	moveq    r5, #1                   ; 020D4750 0150a003
	bl       Sub_020D5DA0             ; 020D4754 910500eb
	mov      r6, #1                   ; 020D4758 0160a0e3
	mov      r1, r0                   ; 020D475C 0010a0e1
	mov      r0, r8                   ; 020D4760 0800a0e1
	mov      r2, r6                   ; 020D4764 0620a0e1
	bl       Sub_020C7E50             ; 020D4768 b8cdffeb
	mov      r0, r4                   ; 020D476C 0400a0e1
	bl       Sub_020D5DFC             ; 020D4770 a10500eb
	sub      r1, r6, #2               ; 020D4774 021046e2
	str      r1, [sp]                 ; 020D4778 00108de5
	str      r1, [sp, #4]             ; 020D477C 04108de5
	ldr      r1, [r8, #0x20]          ; 020D4780 201098e5
	ldr      r2, [r8, #0x24]          ; 020D4784 242098e5
	ldr      r3, [r8, #0x28]          ; 020D4788 283098e5
	lsl      r1, r1, #0x10            ; 020D478C 0118a0e1
	lsl      r2, r2, #0x10            ; 020D4790 0228a0e1
	lsl      r3, r3, #0x10            ; 020D4794 0338a0e1
	asr      r1, r1, #0x10            ; 020D4798 4118a0e1
	asr      r2, r2, #0x10            ; 020D479C 4228a0e1
	asr      r3, r3, #0x10            ; 020D47A0 4338a0e1
	bl       Sub_020B802C             ; 020D47A4 208effeb
	mov      r0, r4                   ; 020D47A8 0400a0e1
	bl       ResourceRefAcquire       ; 020D47AC 5ed1feeb
	mov      r0, #3                   ; 020D47B0 0300a0e3
	bl       ResourceRefAcquire       ; 020D47B4 5cd1feeb


Sub_020D47B8::
; General logic (not yet identified)
; arm at 0x020D47B8, 0x1CC bytes
; calls: Thunk_020D5DEC, Sub_020B8320, Sub_020892D0, Sub_020D47B8, Sub_020C83D8, MsgAllocSlot, MsgSetupPack4, UiObjSlotsResetOrFree ...
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020D47B8 0400a0e1
	bl       Thunk_020D5DEC           ; 020D47BC 8a0500eb
	ldr      r2, [r8, #0x28]          ; 020D47C0 282098e5
	mov      r1, r0                   ; 020D47C4 0010a0e1
	lsl      r0, r2, #0x10            ; 020D47C8 0208a0e1
	asr      r0, r0, #0x10            ; 020D47CC 4008a0e1
	str      r0, [sp]                 ; 020D47D0 00008de5
	ldr      r0, [r8, #0x24]          ; 020D47D4 240098e5
	ldr      r6, [r8, #0x8c]          ; 020D47D8 8c6098e5
	ldr      r2, [r8, #0x20]          ; 020D47DC 202098e5
	sub      r0, r0, #1               ; 020D47E0 010040e2
	lsl      r2, r2, #0x10            ; 020D47E4 0228a0e1
	lsl      r3, r0, #0x10            ; 020D47E8 0038a0e1
	ldr      r0, [r6, r4, lsl #2]     ; 020D47EC 040196e7
	asr      r2, r2, #0x10            ; 020D47F0 4228a0e1
	asr      r3, r3, #0x10            ; 020D47F4 4338a0e1
	bl       Sub_020B8320             ; 020D47F8 c88effeb
	ldr      r0, [r8, #0x8c]          ; 020D47FC 8c0098e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D4800 040190e7
	bl       Sub_020892D0             ; 020D4804 b1d2feeb
	add      r0, r4, #1               ; 020D4808 010084e2
	lsl      r0, r0, #0x10            ; 020D480C 0008a0e1
	asr      r4, r0, #0x10            ; 020D4810 4048a0e1
	cmp      r4, #7                   ; 020D4814 070054e3
	blt      Sub_020D47B8             ; 020D4818 e6ffffba
	mov      r4, #7                   ; 020D481C 0740a0e3
	mov      r0, r8                   ; 020D4820 0800a0e1
	mov      r2, r4                   ; 020D4824 0420a0e1
	mov      r1, #3                   ; 020D4828 0310a0e3
	bl       Sub_020C83D8             ; 020D482C e9ceffeb
	bl       MsgAllocSlot             ; 020D4830 6444ffeb
	ldr      r1, [r8, #0x8c]          ; 020D4834 8c1098e5
	mov      r7, #0                   ; 020D4838 0070a0e3
	str      r0, [r1, #0x18c]         ; 020D483C 8c0181e5
	ldr      r0, [r8, #0x8c]          ; 020D4840 8c0098e5
	mov      r1, r7                   ; 020D4844 0710a0e1
	ldr      r0, [r0, #0x18c]         ; 020D4848 8c0190e5
	bl       MsgSetupPack4            ; 020D484C 40c700eb
	mov      r0, r8                   ; 020D4850 0800a0e1
	mov      r1, r7                   ; 020D4854 0710a0e1
	bl       UiObjSlotsResetOrFree    ; 020D4858 bbc8ffeb
	mov      r0, r7                   ; 020D485C 0700a0e1
	bl       Thunk_020D5DB4           ; 020D4860 530500eb
	mov      r2, r4                   ; 020D4864 0420a0e1
	mov      r1, r0                   ; 020D4868 0010a0e1
	mov      r0, r8                   ; 020D486C 0800a0e1
	bl       Sub_020C6D20             ; 020D4870 2ac9ffeb
	mov      r0, r8                   ; 020D4874 0800a0e1
	mov      r6, #1                   ; 020D4878 0160a0e3
	mov      r1, r6                   ; 020D487C 0610a0e1
	bl       UiMsgSlotLoad            ; 020D4880 15ceffeb
	add      r0, r5, #4               ; 020D4884 040085e2
	lsl      r0, r0, #1               ; 020D4888 8000a0e1
	bl       Sub_020D5DC4             ; 020D488C 4c0500eb
	mov      r2, r0                   ; 020D4890 0020a0e1
	mov      r0, r8                   ; 020D4894 0800a0e1
	mov      r1, r6                   ; 020D4898 0610a0e1
	bl       UiMsgSlotGetString       ; 020D489C 28ceffeb
	ldr      r1, [r8, #0x8c]          ; 020D48A0 8c1098e5
	sub      r5, r6, #2               ; 020D48A4 025046e2
	ldr      r4, [r1]                 ; 020D48A8 004091e5
	mov      r1, r7                   ; 020D48AC 0710a0e1
	str      r5, [sp]                 ; 020D48B0 00508de5
	str      r0, [sp, #4]             ; 020D48B4 04008de5
	mov      r0, r4                   ; 020D48B8 0400a0e1
	mov      r2, r7                   ; 020D48BC 0720a0e1
	mov      r3, r7                   ; 020D48C0 0730a0e1
	bl       Sub_0208927C             ; 020D48C4 6cd2feeb
	mov      r0, r4                   ; 020D48C8 0400a0e1
	bl       Sub_020892A4             ; 020D48CC 74d2feeb
	mov      r0, r8                   ; 020D48D0 0800a0e1
	bl       Sub_020C879C             ; 020D48D4 b0cfffeb
	mov      r0, r7                   ; 020D48D8 0700a0e1
	bl       Sub_020D5DD8             ; 020D48DC 3d0500eb
	mov      r4, r0                   ; 020D48E0 0040a0e1
	mov      r0, r6                   ; 020D48E4 0600a0e1
	bl       Sub_020D5DD8             ; 020D48E8 3a0500eb
	mov      sl, r0                   ; 020D48EC 00a0a0e1
	mov      r0, #2                   ; 020D48F0 0200a0e3
	bl       Sub_020D5DD8             ; 020D48F4 370500eb
	mov      sb, r0                   ; 020D48F8 0090a0e1
	mov      r0, r7                   ; 020D48FC 0700a0e1
	bl       Sub_020D5DC4             ; 020D4900 2f0500eb
	mov      r1, r6                   ; 020D4904 0610a0e1
	mov      r2, r0                   ; 020D4908 0020a0e1
	mov      r0, r8                   ; 020D490C 0800a0e1
	bl       UiMsgSlotGetString       ; 020D4910 0bceffeb
	mov      r1, sl                   ; 020D4914 0a10a0e1
	mov      r2, sb                   ; 020D4918 0920a0e1
	mov      r3, r7                   ; 020D491C 0730a0e1
	ldr      r6, [r8, #0x8c]          ; 020D4920 8c6098e5
	ldr      r4, [r6, r4, lsl #2]     ; 020D4924 044196e7
	str      r5, [sp]                 ; 020D4928 00508de5
	str      r0, [sp, #4]             ; 020D492C 04008de5
	mov      r0, r4                   ; 020D4930 0400a0e1
	bl       Sub_0208927C             ; 020D4934 50d2feeb
	mov      r0, r4                   ; 020D4938 0400a0e1
	bl       Sub_020892A4             ; 020D493C 58d2feeb
	ldr      r0, [r8, #0x34]          ; 020D4940 340098e5
	cmp      r0, #0x1a                ; 020D4944 1a0050e3
	bne      .loc_020D4960            ; 020D4948 0400001a
	mov      r0, r8                   ; 020D494C 0800a0e1
	mov      r1, r5                   ; 020D4950 0510a0e1
	bl       Sub_020D4A2C             ; 020D4954 340000eb
	add      sp, sp, #8               ; 020D4958 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D495C f087bde8
.loc_020D4960:
	cmp      r0, #0x1c                ; 020D4960 1c0050e3
	addne    sp, sp, #8               ; 020D4964 08d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D4968 f087bd18
	mov      r0, r8                   ; 020D496C 0800a0e1
	mov      r1, r5                   ; 020D4970 0510a0e1
	bl       Sub_020D4A2C             ; 020D4974 2c0000eb
	add      sp, sp, #8               ; 020D4978 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D497C f087bde8
	.word    0xE12FFF1E          ; 020D4980


Sub_020D4984::
; General logic (not yet identified)
; arm at 0x020D4984, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D4984 38402de9
	bl       TaskGetCurrent           ; 020D4988 ec91feeb
	mov      r5, r0                   ; 020D498C 0050a0e1
	mov      r4, #0                   ; 020D4990 0040a0e3


Sub_020D4994::
; General logic (not yet identified)
; arm at 0x020D4994, 0x6C bytes
; calls: Sub_020B8308, Sub_020D4994, ResourceRefRelease, MsgFreeSlot_021065F0, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020D4994 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D4998 040190e7
	bl       Sub_020B8308             ; 020D499C 598effeb
	add      r0, r4, #1               ; 020D49A0 010084e2
	lsl      r0, r0, #0x10            ; 020D49A4 0008a0e1
	asr      r4, r0, #0x10            ; 020D49A8 4048a0e1
	cmp      r4, #7                   ; 020D49AC 070054e3
	blt      Sub_020D4994             ; 020D49B0 f7ffffba
	mov      r0, #0                   ; 020D49B4 0000a0e3
	bl       ResourceRefRelease       ; 020D49B8 f9d0feeb
	mov      r0, #3                   ; 020D49BC 0300a0e3
	bl       ResourceRefRelease       ; 020D49C0 f7d0feeb
	ldr      r0, [r5, #0x8c]          ; 020D49C4 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020D49C8 8c0190e5
	bl       MsgFreeSlot_021065F0     ; 020D49CC 07c700eb
	mov      r4, #1                   ; 020D49D0 0140a0e3
	mov      r0, r5                   ; 020D49D4 0500a0e1
	mov      r1, r4                   ; 020D49D8 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D49DC 5ac8ffeb
	mov      r0, r5                   ; 020D49E0 0500a0e1
	mov      r1, r4                   ; 020D49E4 0410a0e1
	bl       Sub_020C7EFC             ; 020D49E8 43cdffeb
	mov      r0, r5                   ; 020D49EC 0500a0e1
	mov      r1, r4                   ; 020D49F0 0410a0e1
	bl       UiMsgSlotFree            ; 020D49F4 cccdffeb
	pop      {r3, r4, r5, pc}         ; 020D49F8 3880bde8
	.word    0xE92D000F          ; 020D49FC


Sub_020D4A00::
; General logic (not yet identified)
; arm at 0x020D4A00, 0x2C bytes
; calls: Sub_020D4A2C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D4A00 08402de9
	ldr      r1, [sp, #0xc]           ; 020D4A04 0c109de5
	cmp      r1, #5                   ; 020D4A08 050051e3
	popne    {r3, lr}                 ; 020D4A0C 0840bd18
	addne    sp, sp, #0x10            ; 020D4A10 10d08d12
	bxne     lr                       ; 020D4A14 1eff2f11
	ldrsh    r1, [sp, #0x14]          ; 020D4A18 f411dde1
	bl       Sub_020D4A2C             ; 020D4A1C 020000eb
	pop      {r3, lr}                 ; 020D4A20 0840bde8
	add      sp, sp, #0x10            ; 020D4A24 10d08de2
	bx       lr                       ; 020D4A28 1eff2fe1


Sub_020D4A2C::
; Leaf function (calls nothing)
; arm at 0x020D4A2C, 0x20 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D4A2C f04f2de9
	sub      sp, sp, #0x24            ; 020D4A30 24d04de2
	; ptr 0x0215AE5C
	ldr      r8, [pc, #0x3c8]         ; 020D4A34 c8839fe5
	mov      r5, r0                   ; 020D4A38 0050a0e1
	mov      r4, r1                   ; 020D4A3C 0140a0e1
	mov      r7, #1                   ; 020D4A40 0170a0e3
	mvn      r6, #0                   ; 020D4A44 0060e0e3
	mov      sb, #0                   ; 020D4A48 0090a0e3


Sub_020D4A4C::
; General logic (not yet identified)
; arm at 0x020D4A4C, 0x6C bytes
; calls: Sub_020892D0, Sub_0208927C, Sub_020892A4, Sub_020D4A4C, ObjFlagsSet
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020D4A4C 8c0095e5
	ldr      r0, [r0, r7, lsl #2]     ; 020D4A50 070190e7
	bl       Sub_020892D0             ; 020D4A54 1dd2feeb
	ldr      r0, [r5, #0x8c]          ; 020D4A58 8c0095e5
	mov      r1, sb                   ; 020D4A5C 0910a0e1
	ldr      sl, [r0, r7, lsl #2]     ; 020D4A60 07a190e7
	mov      r2, sb                   ; 020D4A64 0920a0e1
	mov      r0, sl                   ; 020D4A68 0a00a0e1
	mov      r3, sb                   ; 020D4A6C 0930a0e1
	stm      sp, {r6, r8}             ; 020D4A70 40018de8
	bl       Sub_0208927C             ; 020D4A74 00d2feeb
	mov      r0, sl                   ; 020D4A78 0a00a0e1
	bl       Sub_020892A4             ; 020D4A7C 08d2feeb
	add      r0, r7, #1               ; 020D4A80 010087e2
	lsl      r0, r0, #0x10            ; 020D4A84 0008a0e1
	asr      r7, r0, #0x10            ; 020D4A88 4078a0e1
	cmp      r7, #7                   ; 020D4A8C 070057e3
	blt      Sub_020D4A4C             ; 020D4A90 edffffba
	ldr      r0, [r5, #0x8c]          ; 020D4A94 8c0095e5
	mov      r6, #2                   ; 020D4A98 0260a0e3
	ldr      r0, [r0, #0x2c]          ; 020D4A9C 2c0090e5
	mov      r1, r6                   ; 020D4AA0 0610a0e1
	bl       ObjFlagsSet              ; 020D4AA4 76c1feeb
	ldr      r0, [r5, #0x8c]          ; 020D4AA8 8c0095e5
	mov      r1, r6                   ; 020D4AAC 0610a0e1
	ldr      r0, [r0, #0x30]          ; 020D4AB0 300090e5
	bl       ObjFlagsSet              ; 020D4AB4 72c1feeb


Sub_020D4AB8::
; General logic (not yet identified)
; arm at 0x020D4AB8, 0x130 bytes
; calls: ObjFlagsSet, Sub_020D4AB8, Sub_020AC8E4, MsgGetStringBank7, Format_0210659C, Sub_0208927C, Sub_020892A4, Sub_02090718 ...
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020D4AB8 8c0095e5
	mov      r1, r6                   ; 020D4ABC 0610a0e1
	add      r0, r0, sb, lsl #2       ; 020D4AC0 090180e0
	ldr      r0, [r0, #0x34]          ; 020D4AC4 340090e5
	bl       ObjFlagsSet              ; 020D4AC8 6dc1feeb
	add      r0, sb, #1               ; 020D4ACC 010089e2
	lsl      r0, r0, #0x10            ; 020D4AD0 0008a0e1
	asr      sb, r0, #0x10            ; 020D4AD4 4098a0e1
	cmp      sb, #4                   ; 020D4AD8 040059e3
	blt      Sub_020D4AB8             ; 020D4ADC f5ffffba
	mvn      sb, #0                   ; 020D4AE0 0090e0e3
	cmp      r4, sb                   ; 020D4AE4 090054e1
	addeq    sp, sp, #0x24            ; 020D4AE8 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D4AEC f08fbd08
	mov      r0, r4                   ; 020D4AF0 0400a0e1
	bl       Sub_020AC8E4             ; 020D4AF4 7a5fffeb
	movs     sl, r0                   ; 020D4AF8 00a0b0e1
	addeq    sp, sp, #0x24            ; 020D4AFC 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D4B00 f08fbd08
	ldrsh    r0, [sl, #4]             ; 020D4B04 f400dae1
	bl       MsgGetStringBank7        ; 020D4B08 59c600eb
	ldr      r2, [r5, #0x8c]          ; 020D4B0C 8c2095e5
	mov      r7, r0                   ; 020D4B10 0070a0e1
	ldrsh    r1, [sl, #6]             ; 020D4B14 f610dae1
	ldr      r0, [r2, #0x18c]         ; 020D4B18 8c0192e5
	bl       Format_0210659C          ; 020D4B1C 9ec600eb
	mov      r6, r0                   ; 020D4B20 0060a0e1
	cmp      r7, #0                   ; 020D4B24 000057e3
	cmpne    r6, #0                   ; 020D4B28 00005613
	addeq    sp, sp, #0x24            ; 020D4B2C 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D4B30 f08fbd08
	ldr      r0, [r5, #0x8c]          ; 020D4B34 8c0095e5
	mov      r4, #0                   ; 020D4B38 0040a0e3
	ldr      r8, [r0, #4]             ; 020D4B3C 048090e5
	mov      r1, r4                   ; 020D4B40 0410a0e1
	str      sb, [sp]                 ; 020D4B44 00908de5
	mov      r0, r8                   ; 020D4B48 0800a0e1
	mov      r2, r4                   ; 020D4B4C 0420a0e1
	mov      r3, r4                   ; 020D4B50 0430a0e1
	str      r7, [sp, #4]             ; 020D4B54 04708de5
	bl       Sub_0208927C             ; 020D4B58 c7d1feeb
	mov      r0, r8                   ; 020D4B5C 0800a0e1
	bl       Sub_020892A4             ; 020D4B60 cfd1feeb
	ldr      r1, [r5, #0x8c]          ; 020D4B64 8c1095e5
	mov      r0, r6                   ; 020D4B68 0600a0e1
	ldr      r7, [r1, #0x224]         ; 020D4B6C 247291e5
	mov      r1, r7                   ; 020D4B70 0710a0e1
	add      r2, r7, #0x40            ; 020D4B74 402087e2
	bl       Sub_02090718             ; 020D4B78 e6eefeeb
	ldr      r0, [r5, #0x8c]          ; 020D4B7C 8c0095e5
	mov      r1, r4                   ; 020D4B80 0410a0e1
	ldr      r6, [r0, #8]             ; 020D4B84 086090e5
	mov      r2, r4                   ; 020D4B88 0420a0e1
	str      sb, [sp]                 ; 020D4B8C 00908de5
	str      r7, [sp, #4]             ; 020D4B90 04708de5
	mov      r0, r6                   ; 020D4B94 0600a0e1
	mov      r3, r4                   ; 020D4B98 0430a0e1
	bl       Sub_0208927C             ; 020D4B9C b6d1feeb
	mov      r0, r6                   ; 020D4BA0 0600a0e1
	bl       Sub_020892A4             ; 020D4BA4 bed1feeb
	add      r0, r7, #0x40            ; 020D4BA8 400087e2
	ldr      r2, [r5, #0x8c]          ; 020D4BAC 8c2095e5
	mov      r1, #0x70                ; 020D4BB0 7010a0e3
	ldr      r6, [r2, #8]             ; 020D4BB4 086092e5
	mov      r2, r4                   ; 020D4BB8 0420a0e1
	str      sb, [sp]                 ; 020D4BBC 00908de5
	str      r0, [sp, #4]             ; 020D4BC0 04008de5
	mov      r0, r6                   ; 020D4BC4 0600a0e1
	mov      r3, r4                   ; 020D4BC8 0430a0e1
	bl       Sub_0208927C             ; 020D4BCC aad1feeb
	mov      r0, r6                   ; 020D4BD0 0600a0e1
	bl       Sub_020892A4             ; 020D4BD4 b2d1feeb
	ldr      r0, [r5, #0x8c]          ; 020D4BD8 8c0095e5
	ldr      r0, [r0, #0x10]          ; 020D4BDC 100090e5
	bl       Sub_020892D0             ; 020D4BE0 bad1feeb
	mov      fp, r4                   ; 020D4BE4 04b0a0e1


Sub_020D4BE8::
; General logic (not yet identified)
; arm at 0x020D4BE8, 0x120 bytes
; calls: Sub_020D5DD8, Sub_020D5DC4, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020D4BE8, Sub_020B8598, ObjFlagsClear ...
; called from 1 known site(s)
	.arm
	lsl      r6, r4, #2               ; 020D4BE8 0461a0e1
	mov      r0, r6                   ; 020D4BEC 0600a0e1
	bl       Sub_020D5DD8             ; 020D4BF0 780400eb
	mov      r8, r0                   ; 020D4BF4 0080a0e1
	add      r0, r6, #1               ; 020D4BF8 010086e2
	bl       Sub_020D5DD8             ; 020D4BFC 750400eb
	mov      r7, r0                   ; 020D4C00 0070a0e1
	add      r0, r6, #2               ; 020D4C04 020086e2
	bl       Sub_020D5DD8             ; 020D4C08 720400eb
	mov      r6, r0                   ; 020D4C0C 0060a0e1
	lsl      r0, r4, #1               ; 020D4C10 8400a0e1
	bl       Sub_020D5DC4             ; 020D4C14 6a0400eb
	mov      r2, r0                   ; 020D4C18 0020a0e1
	mov      r0, r5                   ; 020D4C1C 0500a0e1
	mov      r1, #1                   ; 020D4C20 0110a0e3
	bl       UiMsgSlotGetString       ; 020D4C24 46cdffeb
	mov      r2, r6                   ; 020D4C28 0620a0e1
	ldr      r6, [r5, #0x8c]          ; 020D4C2C 8c6095e5
	mov      r1, r7                   ; 020D4C30 0710a0e1
	ldr      r6, [r6, r8, lsl #2]     ; 020D4C34 086196e7
	mov      r3, fp                   ; 020D4C38 0b30a0e1
	str      sb, [sp]                 ; 020D4C3C 00908de5
	str      r0, [sp, #4]             ; 020D4C40 04008de5
	mov      r0, r6                   ; 020D4C44 0600a0e1
	bl       Sub_0208927C             ; 020D4C48 8bd1feeb
	mov      r0, r6                   ; 020D4C4C 0600a0e1
	bl       Sub_020892A4             ; 020D4C50 93d1feeb
	add      r0, r4, #1               ; 020D4C54 010084e2
	lsl      r0, r0, #0x10            ; 020D4C58 0008a0e1
	asr      r4, r0, #0x10            ; 020D4C5C 4048a0e1
	cmp      r4, #3                   ; 020D4C60 030054e3
	blt      Sub_020D4BE8             ; 020D4C64 dfffffba
	mov      r0, #8                   ; 020D4C68 0800a0e3
	stm      sp, {r0, fp}             ; 020D4C6C 01088de8
	ldr      r0, [r5, #0x8c]          ; 020D4C70 8c0095e5
	ldr      r1, [sl, #8]             ; 020D4C74 08109ae5
	ldr      r0, [r0, #0x14]          ; 020D4C78 140090e5
	mov      r3, fp                   ; 020D4C7C 0b30a0e1
	mov      r2, #0x30                ; 020D4C80 3020a0e3
	mov      r4, #0                   ; 020D4C84 0040a0e3
	bl       Sub_020B8598             ; 020D4C88 428effeb
	ldr      r0, [r5, #0x8c]          ; 020D4C8C 8c0095e5
	mov      r7, #2                   ; 020D4C90 0270a0e3
	ldr      r0, [r0, #0x2c]          ; 020D4C94 2c0090e5
	mov      r1, r7                   ; 020D4C98 0710a0e1
	bl       ObjFlagsClear            ; 020D4C9C 02c1feeb
	ldr      r0, [r5, #0x8c]          ; 020D4CA0 8c0095e5
	mov      r1, r7                   ; 020D4CA4 0710a0e1
	ldr      r0, [r0, #0x30]          ; 020D4CA8 300090e5
	bl       ObjFlagsClear            ; 020D4CAC fec0feeb
	ldr      r0, [sl, #0xc]           ; 020D4CB0 0c009ae5
	ldrsh    r0, [r0]                 ; 020D4CB4 f000d0e1
	bl       Sub_020C8200             ; 020D4CB8 50cdffeb
	mov      r1, r0                   ; 020D4CBC 0010a0e1
	sub      r0, r7, #3               ; 020D4CC0 030047e2
	cmp      r1, r0                   ; 020D4CC4 000051e1
	beq      .loc_020D4CD8            ; 020D4CC8 0200000a
	ldr      r0, [r5, #0x8c]          ; 020D4CCC 8c0095e5
	ldr      r0, [r0, #0x2c]          ; 020D4CD0 2c0090e5
	bl       Sub_02084F00             ; 020D4CD4 89c0feeb
.loc_020D4CD8:
	ldrsb    r1, [sl, #2]             ; 020D4CD8 d210dae1
	add      fp, sp, #8               ; 020D4CDC 08b08de2
	mov      r2, fp                   ; 020D4CE0 0b20a0e1
	mov      r0, #7                   ; 020D4CE4 0700a0e3
	bl       Sub_020C6E30             ; 020D4CE8 50c8ffeb
	ldr      r0, [r5, #0x8c]          ; 020D4CEC 8c0095e5
	ldrh     r1, [sp, #0x20]          ; 020D4CF0 b012dde1
	ldr      r0, [r0, #0x30]          ; 020D4CF4 300090e5
	bl       Sub_02084F00             ; 020D4CF8 80c0feeb
	mov      r8, #0                   ; 020D4CFC 0080a0e3
	mov      sb, r8                   ; 020D4D00 0890a0e1
	mov      r6, #1                   ; 020D4D04 0160a0e3


Sub_020D4D08::
; General logic (not yet identified)
; arm at 0x020D4D08, 0x80 bytes
; calls: Sub_020C6E30, Sub_02084F00, ObjFlagsClear, Sub_020D4D08
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0xc]           ; 020D4D08 0c009ae5
	ldrh     r0, [r0, #2]             ; 020D4D0C b200d0e1
	tst      r0, r6, lsl sb           ; 020D4D10 160910e1
	beq      .loc_020D4D64            ; 020D4D14 1200000a
	cmp      r8, #4                   ; 020D4D18 040058e3
	bge      .loc_020D4D58            ; 020D4D1C 0d0000aa
	mov      r0, r4                   ; 020D4D20 0400a0e1
	mov      r1, sb                   ; 020D4D24 0910a0e1
	mov      r2, fp                   ; 020D4D28 0b20a0e1
	bl       Sub_020C6E30             ; 020D4D2C 3fc8ffeb
	ldr      r0, [r5, #0x8c]          ; 020D4D30 8c0095e5
	ldrsh    r1, [sp, #8]             ; 020D4D34 f810dde1
	add      r0, r0, r8, lsl #2       ; 020D4D38 080180e0
	ldr      r0, [r0, #0x34]          ; 020D4D3C 340090e5
	bl       Sub_02084F00             ; 020D4D40 6ec0feeb
	ldr      r0, [r5, #0x8c]          ; 020D4D44 8c0095e5
	mov      r1, r7                   ; 020D4D48 0710a0e1
	add      r0, r0, r8, lsl #2       ; 020D4D4C 080180e0
	ldr      r0, [r0, #0x34]          ; 020D4D50 340090e5
	bl       ObjFlagsClear            ; 020D4D54 d4c0feeb
.loc_020D4D58:
	add      r0, r8, #1               ; 020D4D58 010088e2
	lsl      r0, r0, #0x10            ; 020D4D5C 0008a0e1
	asr      r8, r0, #0x10            ; 020D4D60 4088a0e1
.loc_020D4D64:
	add      r0, sb, #1               ; 020D4D64 010089e2
	lsl      r0, r0, #0x10            ; 020D4D68 0008a0e1
	asr      sb, r0, #0x10            ; 020D4D6C 4098a0e1
	cmp      sb, #9                   ; 020D4D70 090059e3
	blt      Sub_020D4D08             ; 020D4D74 e3ffffba
	cmp      r8, #9                   ; 020D4D78 090058e3
	addlt    sp, sp, #0x24            ; 020D4D7C 24d08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D4D80 f08fbdb8
	mov      r4, #0                   ; 020D4D84 0040a0e3


Sub_020D4D88::
; General logic (not yet identified)
; arm at 0x020D4D88, 0x80 bytes
; calls: ObjFlagsSet, Sub_020D4D88, Sub_020D5DC4, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020D4D88 8c0095e5
	mov      r1, r7                   ; 020D4D8C 0710a0e1
	add      r0, r0, r4, lsl #2       ; 020D4D90 040180e0
	ldr      r0, [r0, #0x34]          ; 020D4D94 340090e5
	bl       ObjFlagsSet              ; 020D4D98 b9c0feeb
	add      r0, r4, #1               ; 020D4D9C 010084e2
	lsl      r0, r0, #0x10            ; 020D4DA0 0008a0e1
	asr      r4, r0, #0x10            ; 020D4DA4 4048a0e1
	cmp      r4, #4                   ; 020D4DA8 040054e3
	blt      Sub_020D4D88             ; 020D4DAC f5ffffba
	mov      r0, #6                   ; 020D4DB0 0600a0e3
	bl       Sub_020D5DC4             ; 020D4DB4 020400eb
	mov      r4, #1                   ; 020D4DB8 0140a0e3
	mov      r2, r0                   ; 020D4DBC 0020a0e1
	mov      r0, r5                   ; 020D4DC0 0500a0e1
	mov      r1, r4                   ; 020D4DC4 0410a0e1
	bl       UiMsgSlotGetString       ; 020D4DC8 ddccffeb
	mov      r1, #0                   ; 020D4DCC 0010a0e3
	ldr      r2, [r5, #0x8c]          ; 020D4DD0 8c2095e5
	sub      r3, r4, #2               ; 020D4DD4 023044e2
	ldr      r4, [r2, #0x18]          ; 020D4DD8 184092e5
	mov      r2, r1                   ; 020D4DDC 0120a0e1
	str      r3, [sp]                 ; 020D4DE0 00308de5
	str      r0, [sp, #4]             ; 020D4DE4 04008de5
	mov      r0, r4                   ; 020D4DE8 0400a0e1
	mov      r3, r1                   ; 020D4DEC 0130a0e1
	bl       Sub_0208927C             ; 020D4DF0 21d1feeb
	mov      r0, r4                   ; 020D4DF4 0400a0e1
	bl       Sub_020892A4             ; 020D4DF8 29d1feeb
	add      sp, sp, #0x24            ; 020D4DFC 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D4E00 f08fbde8
	.word    0x0215AE5C          ; 020D4E04


Sub_020D4E08::
; General logic (not yet identified)
; arm at 0x020D4E08, 0x140 bytes
; calls: Sub_020D5DA0, Sub_020C7E50, Sub_020D5DFC, Sub_020B802C, ResourceRefAcquire, Thunk_020D5DEC, Sub_020B8320, Sub_020892D0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020D4E08 f8432de9
	sub      sp, sp, #8               ; 020D4E0C 08d04de2
	mov      r4, r0                   ; 020D4E10 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020D4E14 8c0094e5
	mov      r8, #0                   ; 020D4E18 0080a0e3
	add      r0, r0, #0x200           ; 020D4E1C 020c80e2
	strh     r8, [r0, #0x18]          ; 020D4E20 b881c0e1
	ldr      r0, [r4, #0x34]          ; 020D4E24 340094e5
	mov      r5, r8                   ; 020D4E28 0850a0e1
	cmp      r0, #0x1d                ; 020D4E2C 1d0050e3
	ldreq    r1, [r4, #0x8c]          ; 020D4E30 8c109405
	mov      r7, #1                   ; 020D4E34 0170a0e3
	ldreq    r0, [r1, #0x1d4]         ; 020D4E38 d4019105
	moveq    r8, r7                   ; 020D4E3C 0780a001
	orreq    r0, r0, #4               ; 020D4E40 04008003
	streq    r0, [r1, #0x1d4]         ; 020D4E44 d4018105
	mov      r0, r5                   ; 020D4E48 0500a0e1
	bl       Sub_020D5DA0             ; 020D4E4C d30300eb
	mov      r6, #1                   ; 020D4E50 0160a0e3
	mov      r1, r0                   ; 020D4E54 0010a0e1
	mov      r0, r4                   ; 020D4E58 0400a0e1
	mov      r2, r6                   ; 020D4E5C 0620a0e1
	bl       Sub_020C7E50             ; 020D4E60 facbffeb
	mov      r0, r6                   ; 020D4E64 0600a0e1
	bl       Sub_020D5DFC             ; 020D4E68 e30300eb
	sub      r1, r6, #2               ; 020D4E6C 021046e2
	str      r1, [sp]                 ; 020D4E70 00108de5
	str      r1, [sp, #4]             ; 020D4E74 04108de5
	ldr      r1, [r4, #0x20]          ; 020D4E78 201094e5
	ldr      r2, [r4, #0x24]          ; 020D4E7C 242094e5
	ldr      r3, [r4, #0x28]          ; 020D4E80 283094e5
	lsl      r1, r1, #0x10            ; 020D4E84 0118a0e1
	lsl      r2, r2, #0x10            ; 020D4E88 0228a0e1
	lsl      r3, r3, #0x10            ; 020D4E8C 0338a0e1
	asr      r1, r1, #0x10            ; 020D4E90 4118a0e1
	asr      r2, r2, #0x10            ; 020D4E94 4228a0e1
	asr      r3, r3, #0x10            ; 020D4E98 4338a0e1
	bl       Sub_020B802C             ; 020D4E9C 628cffeb
	mov      r0, r5                   ; 020D4EA0 0500a0e1
	bl       ResourceRefAcquire       ; 020D4EA4 a0cffeeb
	mov      r0, #7                   ; 020D4EA8 0700a0e3
	bl       Thunk_020D5DEC           ; 020D4EAC ce0300eb
	mov      r1, r0                   ; 020D4EB0 0010a0e1
	ldr      r0, [r4, #0x28]          ; 020D4EB4 280094e5
	lsl      r0, r0, #0x10            ; 020D4EB8 0008a0e1
	asr      r0, r0, #0x10            ; 020D4EBC 4008a0e1
	str      r0, [sp]                 ; 020D4EC0 00008de5
	ldr      r3, [r4, #0x24]          ; 020D4EC4 243094e5
	ldr      r0, [r4, #0x8c]          ; 020D4EC8 8c0094e5
	ldr      r2, [r4, #0x20]          ; 020D4ECC 202094e5
	sub      r3, r3, #1               ; 020D4ED0 013043e2
	lsl      r2, r2, #0x10            ; 020D4ED4 0228a0e1
	lsl      r3, r3, #0x10            ; 020D4ED8 0338a0e1
	ldr      r0, [r0]                 ; 020D4EDC 000090e5
	asr      r2, r2, #0x10            ; 020D4EE0 4228a0e1
	asr      r3, r3, #0x10            ; 020D4EE4 4338a0e1
	bl       Sub_020B8320             ; 020D4EE8 0c8dffeb
	ldr      r0, [r4, #0x8c]          ; 020D4EEC 8c0094e5
	ldr      r0, [r0]                 ; 020D4EF0 000090e5
	bl       Sub_020892D0             ; 020D4EF4 f5d0feeb
	mov      r0, r4                   ; 020D4EF8 0400a0e1
	mov      r1, r6                   ; 020D4EFC 0610a0e1
	bl       UiMsgSlotLoad            ; 020D4F00 75ccffeb
	cmp      r8, #1                   ; 020D4F04 010058e3
	moveq    r6, #2                   ; 020D4F08 0260a003
	mov      r0, r4                   ; 020D4F0C 0400a0e1
	mov      r1, r6                   ; 020D4F10 0610a0e1
	mvn      r2, #0                   ; 020D4F14 0020e0e3
	bl       Sub_020C7294             ; 020D4F18 ddc8ffeb
	ldr      r1, [r4, #0x8c]          ; 020D4F1C 8c1094e5
	add      r1, r1, #0x200           ; 020D4F20 021c81e2
	strh     r0, [r1, #0x10]          ; 020D4F24 b001c1e1
	ldr      r0, [r4, #0x8c]          ; 020D4F28 8c0094e5
	add      r0, r0, #0x200           ; 020D4F2C 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D4F30 f001d0e1
	cmp      r0, #1                   ; 020D4F34 010050e3
	ble      Sub_020D4F48             ; 020D4F38 020000da
	mov      r0, r4                   ; 020D4F3C 0400a0e1
	mov      r1, #2                   ; 020D4F40 0210a0e3
	bl       Sub_020C79A0             ; 020D4F44 95caffeb


Sub_020D4F48::
; General logic (not yet identified)
; arm at 0x020D4F48, 0x88 bytes
; calls: UiMsgSlotGetString, Sub_020C67B0, Thunk_020930A8, UiObjSlotsResetOrFree, Thunk_020D5DB4, Sub_020C6D20
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020D4F48 0400a0e1
	mov      r1, r7                   ; 020D4F4C 0710a0e1
	mov      r2, #0x47                ; 020D4F50 4720a0e3
	bl       UiMsgSlotGetString       ; 020D4F54 7accffeb
	ldr      r1, [r4, #0x8c]          ; 020D4F58 8c1094e5
	mov      r2, r5                   ; 020D4F5C 0520a0e1
	add      r1, r1, #0x200           ; 020D4F60 021c81e2
	ldrsh    r1, [r1, #0x10]          ; 020D4F64 f011d1e1
	mov      r3, r5                   ; 020D4F68 0530a0e1
	str      r1, [sp]                 ; 020D4F6C 00108de5
	str      r0, [sp, #4]             ; 020D4F70 04008de5
	mov      r0, r4                   ; 020D4F74 0400a0e1
	mov      r1, #4                   ; 020D4F78 0410a0e3
	bl       Sub_020C67B0             ; 020D4F7C 0bc6ffeb
	ldr      r0, [r4, #0x8c]          ; 020D4F80 8c0094e5
	add      r0, r0, #0x200           ; 020D4F84 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D4F88 f001d0e1
	cmp      r0, #0                   ; 020D4F8C 000050e3
	bne      .loc_020D4F9C            ; 020D4F90 0100001a
	mov      r0, r7                   ; 020D4F94 0700a0e1
	b        .loc_020D4FA0            ; 020D4F98 000000ea
.loc_020D4F9C:
	mov      r0, r5                   ; 020D4F9C 0500a0e1
.loc_020D4FA0:
	bl       Thunk_020930A8           ; 020D4FA0 40f8feeb
	mov      sb, #0                   ; 020D4FA4 0090a0e3
	mov      r0, r4                   ; 020D4FA8 0400a0e1
	mov      r1, sb                   ; 020D4FAC 0910a0e1
	bl       UiObjSlotsResetOrFree    ; 020D4FB0 e5c6ffeb
	mov      r0, #7                   ; 020D4FB4 0700a0e3
	bl       Thunk_020D5DB4           ; 020D4FB8 7d0300eb
	mov      r1, r0                   ; 020D4FBC 0010a0e1
	mov      r0, r4                   ; 020D4FC0 0400a0e1
	mov      r2, #1                   ; 020D4FC4 0120a0e3
	bl       Sub_020C6D20             ; 020D4FC8 54c7ffeb
	mov      r6, #5                   ; 020D4FCC 0560a0e3


Sub_020D4FD0::
; General logic (not yet identified)
; arm at 0x020D4FD0, 0x124 bytes
; calls: Sub_020D5E20, Sub_020B8E74, Sub_020D4FD0, UiMsgSlotGetString, Thunk_020B8F30, Sub_020D5DC4, Sub_0208927C, Sub_020892A4 ...
; called from 1 known site(s)
	.arm
	mov      r0, sb                   ; 020D4FD0 0900a0e1
	mov      r5, #0                   ; 020D4FD4 0050a0e3
	bl       Sub_020D5E20             ; 020D4FD8 900300eb
	ldr      r1, [r4, #0x20]          ; 020D4FDC 201094e5
	ldr      r2, [r4, #0x2c]          ; 020D4FE0 2c2094e5
	lsl      r1, r1, #0x10            ; 020D4FE4 0118a0e1
	lsl      r2, r2, #0x10            ; 020D4FE8 0228a0e1
	mov      r3, r6                   ; 020D4FEC 0630a0e1
	asr      r1, r1, #0x10            ; 020D4FF0 4118a0e1
	asr      r2, r2, #0x10            ; 020D4FF4 4228a0e1
	bl       Sub_020B8E74             ; 020D4FF8 9d8fffeb
	add      r1, sb, #1               ; 020D4FFC 011089e2
	ldr      r2, [r4, #0x8c]          ; 020D5000 8c2094e5
	lsl      r1, r1, #0x10            ; 020D5004 0118a0e1
	add      r2, r2, sb, lsl #2       ; 020D5008 092182e0
	asr      sb, r1, #0x10            ; 020D500C 4198a0e1
	str      r0, [r2, #0x124]         ; 020D5010 240182e5
	cmp      sb, #2                   ; 020D5014 020059e3
	blt      Sub_020D4FD0             ; 020D5018 ecffffba
	mov      r0, r4                   ; 020D501C 0400a0e1
	mov      r1, r7                   ; 020D5020 0710a0e1
	mov      r2, #0x38                ; 020D5024 3820a0e3
	bl       UiMsgSlotGetString       ; 020D5028 45ccffeb
	ldr      r2, [r4, #0x8c]          ; 020D502C 8c2094e5
	mov      r1, r0                   ; 020D5030 0010a0e1
	ldr      r0, [r2, #0x124]         ; 020D5034 240192e5
	bl       Thunk_020B8F30           ; 020D5038 bc8fffeb
	mov      r6, #0x37                ; 020D503C 3760a0e3
	mov      r0, r4                   ; 020D5040 0400a0e1
	mov      r1, r7                   ; 020D5044 0710a0e1
	mov      r2, r6                   ; 020D5048 0620a0e1
	bl       UiMsgSlotGetString       ; 020D504C 3cccffeb
	mov      r1, r0                   ; 020D5050 0010a0e1
	ldr      r0, [r4, #0x8c]          ; 020D5054 8c0094e5
	ldr      r0, [r0, #0x128]         ; 020D5058 280190e5
	bl       Thunk_020B8F30           ; 020D505C b38fffeb
	add      r0, r8, #6               ; 020D5060 060088e2
	lsl      r0, r0, #1               ; 020D5064 8000a0e1
	bl       Sub_020D5DC4             ; 020D5068 550300eb
	mov      r2, r0                   ; 020D506C 0020a0e1
	mov      r1, r7                   ; 020D5070 0710a0e1
	mov      r0, r4                   ; 020D5074 0400a0e1
	bl       UiMsgSlotGetString       ; 020D5078 31ccffeb
	ldr      r2, [r4, #0x8c]          ; 020D507C 8c2094e5
	sub      r6, r6, #0x38            ; 020D5080 386046e2
	ldr      r7, [r2]                 ; 020D5084 007092e5
	mov      r1, r5                   ; 020D5088 0510a0e1
	str      r6, [sp]                 ; 020D508C 00608de5
	str      r0, [sp, #4]             ; 020D5090 04008de5
	mov      r2, r5                   ; 020D5094 0520a0e1
	mov      r0, r7                   ; 020D5098 0700a0e1
	mov      r3, r5                   ; 020D509C 0530a0e1
	bl       Sub_0208927C             ; 020D50A0 75d0feeb
	mov      r0, r7                   ; 020D50A4 0700a0e1
	bl       Sub_020892A4             ; 020D50A8 7dd0feeb
	mov      r0, r4                   ; 020D50AC 0400a0e1
	bl       Sub_020C879C             ; 020D50B0 b9cdffeb
	ldr      r0, [r4, #0x8c]          ; 020D50B4 8c0094e5
	mov      r2, r5                   ; 020D50B8 0520a0e1
	mov      r3, r6                   ; 020D50BC 0630a0e1
	mov      r1, #0xf                 ; 020D50C0 0f10a0e3
	add      r0, r0, #0x19c           ; 020D50C4 670f80e2
	bl       Sub_020B8A78             ; 020D50C8 6a8effeb
	ldr      r1, [r4, #0x8c]          ; 020D50CC 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D50D0 d40191e5
	orr      r0, r0, #1               ; 020D50D4 010080e3
	str      r0, [r1, #0x1d4]         ; 020D50D8 d40181e5
	ldr      r1, [r4, #0x8c]          ; 020D50DC 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D50E0 d40191e5
	orr      r0, r0, #2               ; 020D50E4 020080e3
	str      r0, [r1, #0x1d4]         ; 020D50E8 d40181e5
	add      sp, sp, #8               ; 020D50EC 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020D50F0 f883bde8


Sub_020D50F4::
; General logic (not yet identified)
; arm at 0x020D50F4, 0x1C bytes
; calls: TaskGetCurrent, KeyItemsListDraw, KeyItemsScreenUpdate
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D50F4 10402de9
	bl       TaskGetCurrent           ; 020D50F8 1090feeb
	mov      r4, r0                   ; 020D50FC 0040a0e1
	bl       KeyItemsListDraw         ; 020D5100 200000eb
	mov      r0, r4                   ; 020D5104 0400a0e1
	bl       KeyItemsScreenUpdate     ; 020D5108 c50000eb
	pop      {r4, pc}                 ; 020D510C 1080bde8


Sub_020D5110::
; General logic (not yet identified)
; arm at 0x020D5110, 0x34 bytes
; calls: TaskGetCurrent, Sub_020B8308, ResourceRefRelease, Thunk_02092F3C, UiObjSlotsResetOrFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D5110 38402de9
	bl       TaskGetCurrent           ; 020D5114 0990feeb
	mov      r4, r0                   ; 020D5118 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020D511C 8c0094e5
	ldr      r0, [r0]                 ; 020D5120 000090e5
	bl       Sub_020B8308             ; 020D5124 778cffeb
	mov      r5, #0                   ; 020D5128 0050a0e3
	mov      r0, r5                   ; 020D512C 0500a0e1
	bl       ResourceRefRelease       ; 020D5130 1bcffeeb
	bl       Thunk_02092F3C           ; 020D5134 80f7feeb
	mov      r0, r4                   ; 020D5138 0400a0e1
	mov      r1, #1                   ; 020D513C 0110a0e3
	bl       UiObjSlotsResetOrFree    ; 020D5140 81c6ffeb


Sub_020D5144::
; General logic (not yet identified)
; arm at 0x020D5144, 0x44 bytes
; calls: Thunk_020B8F48, Sub_020D5144, Sub_020C7EFC, UiMsgSlotFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 020D5144 8c0094e5
	add      r0, r0, r5, lsl #2       ; 020D5148 050180e0
	ldr      r0, [r0, #0x124]         ; 020D514C 240190e5
	bl       Thunk_020B8F48           ; 020D5150 7c8fffeb
	add      r0, r5, #1               ; 020D5154 010085e2
	lsl      r0, r0, #0x10            ; 020D5158 0008a0e1
	asr      r5, r0, #0x10            ; 020D515C 4058a0e1
	cmp      r5, #2                   ; 020D5160 020055e3
	blt      Sub_020D5144             ; 020D5164 f6ffffba
	mov      r5, #1                   ; 020D5168 0150a0e3
	mov      r0, r4                   ; 020D516C 0400a0e1
	mov      r1, r5                   ; 020D5170 0510a0e1
	bl       Sub_020C7EFC             ; 020D5174 60cbffeb
	mov      r0, r4                   ; 020D5178 0400a0e1
	mov      r1, r5                   ; 020D517C 0510a0e1
	bl       UiMsgSlotFree            ; 020D5180 e9cbffeb
	pop      {r3, r4, r5, pc}         ; 020D5184 3880bde8


KeyItemsListDraw::
; Uses multiply instructions
; Contains a loop
; arm at 0x020D5188, 0x1C4 bytes
; calls: Sub_020B8A98, Sub_0209310C, Sub_020936E4, Sub_020D534C, Sub_020AC8E4, MsgGetStringBank7, Sub_02093398, Sub_020C6D98 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D5188 f84f2de9
	sub      sp, sp, #0x10            ; 020D518C 10d04de2
	mov      sl, r0                   ; 020D5190 00a0a0e1
	ldr      r1, [sl, #0x8c]          ; 020D5194 8c109ae5
	add      r0, r1, #0x200           ; 020D5198 020c81e2
	ldrsh    r0, [r0, #0x10]          ; 020D519C f001d0e1
	cmp      r0, #0                   ; 020D51A0 000050e3
	addle    sp, sp, #0x10            ; 020D51A4 10d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D51A8 f88fbdd8
	add      r0, r1, #0x19c           ; 020D51AC 670f81e2
	bl       Sub_020B8A98             ; 020D51B0 388effeb
	ldr      r1, [sl, #0x8c]          ; 020D51B4 8c109ae5
	add      r2, sp, #8               ; 020D51B8 08208de2
	add      r0, r1, #0x100           ; 020D51BC 010c81e2
	ldrsh    r0, [r0, #0xa2]          ; 020D51C0 f20ad0e1
	cmp      r0, #1                   ; 020D51C4 010050e3
	ldreq    r0, [r1, #0x1d4]         ; 020D51C8 d4019105
	orreq    r0, r0, #2               ; 020D51CC 02008003
	streq    r0, [r1, #0x1d4]         ; 020D51D0 d4018105
	add      r0, sp, #0xc             ; 020D51D4 0c008de2
	add      r1, sp, #0xa             ; 020D51D8 0a108de2
	bl       Sub_0209310C             ; 020D51DC caf7feeb
	bl       Sub_020936E4             ; 020D51E0 3ff9feeb
	cmp      r0, #1                   ; 020D51E4 010050e3
	beq      .loc_020D51FC            ; 020D51E8 0300000a
	ldr      r0, [sl, #0x8c]          ; 020D51EC 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D51F0 d40190e5
	tst      r0, #1                   ; 020D51F4 010010e3
	beq      .loc_020D53A0            ; 020D51F8 6800000a
.loc_020D51FC:
	ldr      r2, [sl, #0x8c]          ; 020D51FC 8c209ae5
	ldrsh    r1, [sp, #0xc]           ; 020D5200 fc10dde1
	add      r0, r2, #0x200           ; 020D5204 020c82e2
	ldrsh    r0, [r0, #0x10]          ; 020D5208 f001d0e1
	ldr      r7, [r2, #0x1c4]         ; 020D520C c47192e5
	cmp      r1, #0                   ; 020D5210 000051e3
	str      r0, [sp, #4]             ; 020D5214 04008de5
	mov      r6, #0                   ; 020D5218 0060a0e3
	ble      Sub_020D534C             ; 020D521C 4a0000da
	mov      r5, r6                   ; 020D5220 0650a0e1
	mov      fp, #0xa                 ; 020D5224 0ab0a0e3
	mov      r4, #1                   ; 020D5228 0140a0e3
.loc_020D522C:
	ldrsh    r0, [sp, #0xa]           ; 020D522C fa00dde1
	add      r1, r6, r0               ; 020D5230 001086e0
	mov      r0, #0x1c                ; 020D5234 1c00a0e3
	mul      r0, r1, r0               ; 020D5238 910000e0
	ldrsh    r0, [r7, r0]             ; 020D523C f00097e1
	bl       Sub_020AC8E4             ; 020D5240 a75dffeb
	mov      r8, r0                   ; 020D5244 0080a0e1
	ldrsh    r0, [r8, #4]             ; 020D5248 f400d8e1
	bl       MsgGetStringBank7        ; 020D524C 88c400eb
	str      r0, [sp]                 ; 020D5250 00008de5
	mov      r0, r6                   ; 020D5254 0600a0e1
	mov      r1, r5                   ; 020D5258 0510a0e1
	mov      r2, #0x20                ; 020D525C 2020a0e3
	mov      r3, r5                   ; 020D5260 0530a0e1
	bl       Sub_02093398             ; 020D5264 4bf8feeb
	ldr      r0, [r8, #0xc]           ; 020D5268 0c0098e5
	ldrh     r0, [r0]                 ; 020D526C b000d0e1
	bl       Sub_020C6D98             ; 020D5270 c8c6ffeb
	mov      r1, r0                   ; 020D5274 0010a0e1
	mov      r0, r6                   ; 020D5278 0600a0e1
	bl       Thunk_0209320C           ; 020D527C e2f7feeb
	mov      r0, #0xa                 ; 020D5280 0a00a0e3
	mul      r8, r6, r0               ; 020D5284 960008e0
	ldr      r1, [sl, #0x8c]          ; 020D5288 8c109ae5
	mov      r2, fp                   ; 020D528C 0b20a0e1
	ldr      r0, [r1, #0x224]         ; 020D5290 240291e5
	mov      r1, r5                   ; 020D5294 0510a0e1
	add      sb, r0, r8               ; 020D5298 089080e0
	mov      r0, sb                   ; 020D529C 0900a0e1
	bl       MiCpuFill8               ; 020D52A0 38cbfceb
	ldrsh    r0, [sp, #0xa]           ; 020D52A4 fa00dde1
	mov      r1, sb                   ; 020D52A8 0910a0e1
	mov      r2, r4                   ; 020D52AC 0420a0e1
	add      r3, r6, r0               ; 020D52B0 003086e0
	mov      r0, #0x1c                ; 020D52B4 1c00a0e3
	mla      r0, r3, r0, r7           ; 020D52B8 937020e0
	ldrsh    r0, [r0, #4]             ; 020D52BC f400d0e1
	bl       Sub_02093534             ; 020D52C0 9bf8feeb
	str      sb, [sp]                 ; 020D52C4 00908de5
	mov      r0, r6                   ; 020D52C8 0600a0e1
	mov      r1, r4                   ; 020D52CC 0410a0e1
	mov      r2, #0x80                ; 020D52D0 8020a0e3
	mov      r3, r5                   ; 020D52D4 0530a0e1
	bl       Sub_02093398             ; 020D52D8 2ef8feeb
	ldr      r2, [sl, #0x8c]          ; 020D52DC 8c209ae5
	add      r0, r8, #0x3c            ; 020D52E0 3c0088e2
	ldr      r3, [r2, #0x224]         ; 020D52E4 243292e5
	mov      r1, r5                   ; 020D52E8 0510a0e1
	add      r8, r3, r0               ; 020D52EC 008083e0
	mov      r2, fp                   ; 020D52F0 0b20a0e1
	mov      r0, r8                   ; 020D52F4 0800a0e1
	bl       MiCpuFill8               ; 020D52F8 22cbfceb
	ldrsh    r0, [sp, #0xa]           ; 020D52FC fa00dde1
	mov      r1, r8                   ; 020D5300 0810a0e1
	mov      r2, r4                   ; 020D5304 0420a0e1
	add      r3, r6, r0               ; 020D5308 003086e0
	mov      r0, #0x1c                ; 020D530C 1c00a0e3
	mla      r0, r3, r0, r7           ; 020D5310 937020e0
	ldrsh    r0, [r0, #2]             ; 020D5314 f200d0e1
	bl       Sub_02093534             ; 020D5318 85f8feeb
	str      r8, [sp]                 ; 020D531C 00808de5
	mov      r0, r6                   ; 020D5320 0600a0e1
	mov      r1, #2                   ; 020D5324 0210a0e3
	mov      r2, #0xb8                ; 020D5328 b820a0e3
	mov      r3, r5                   ; 020D532C 0530a0e1
	bl       Sub_02093398             ; 020D5330 18f8feeb
	add      r0, r6, #1               ; 020D5334 010086e2
	lsl      r0, r0, #0x10            ; 020D5338 0008a0e1
	ldrsh    r1, [sp, #0xc]           ; 020D533C fc10dde1
	asr      r6, r0, #0x10            ; 020D5340 4068a0e1
	cmp      r1, r0, asr #16          ; 020D5344 400851e1
	bgt      .loc_020D522C            ; 020D5348 b7ffffca


Sub_020D534C::
; Uses multiply instructions
; arm at 0x020D534C, 0x90 bytes
; calls: Sub_02092F8C, Sub_020B8A78, Sub_020D53DC
; called from 1 known site(s)
	.arm
	ldr      r0, [sp, #4]             ; 020D534C 04009de5
	bl       Sub_02092F8C             ; 020D5350 0df7feeb
	ldr      r3, [sl, #0x8c]          ; 020D5354 8c309ae5
	mov      r0, #0x1c                ; 020D5358 1c00a0e3
	ldr      r1, [r3, #0x1d4]         ; 020D535C d41193e5
	mov      r2, #0                   ; 020D5360 0020a0e3
	bic      r1, r1, #1               ; 020D5364 0110c1e3
	str      r1, [r3, #0x1d4]         ; 020D5368 d41183e5
	ldrsh    r5, [sp, #0xa]           ; 020D536C fa50dde1
	ldrsh    r4, [sp, #8]             ; 020D5370 f840dde1
	ldr      r1, [sl, #0x8c]          ; 020D5374 8c109ae5
	sub      r3, r2, #1               ; 020D5378 013042e2
	add      r4, r5, r4               ; 020D537C 044085e0
	mul      r0, r4, r0               ; 020D5380 940000e0
	ldrsh    r4, [r7, r0]             ; 020D5384 f04097e1
	add      r0, r1, #0x200           ; 020D5388 020c81e2
	mov      r1, #0xf                 ; 020D538C 0f10a0e3
	strh     r4, [r0, #0x18]          ; 020D5390 b841c0e1
	ldr      r0, [sl, #0x8c]          ; 020D5394 8c009ae5
	add      r0, r0, #0x19c           ; 020D5398 670f80e2
	bl       Sub_020B8A78             ; 020D539C b58dffeb
.loc_020D53A0:
	ldr      r1, [sl, #0x8c]          ; 020D53A0 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020D53A4 d40191e5
	tst      r0, #2                   ; 020D53A8 020010e3
	addeq    sp, sp, #0x10            ; 020D53AC 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D53B0 f88fbd08
	add      r0, r1, #0x200           ; 020D53B4 020c81e2
	ldrsh    r1, [r0, #0x18]          ; 020D53B8 f811d0e1
	mov      r0, sl                   ; 020D53BC 0a00a0e1
	bl       Sub_020D53DC             ; 020D53C0 050000eb
	ldr      r1, [sl, #0x8c]          ; 020D53C4 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020D53C8 d40191e5
	bic      r0, r0, #2               ; 020D53CC 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020D53D0 d40181e5
	add      sp, sp, #0x10            ; 020D53D4 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D53D8 f88fbde8


Sub_020D53DC::
; General logic (not yet identified)
; arm at 0x020D53DC, 0x48 bytes
; calls: Sub_020BBA54
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020D53DC 00402de9
	sub      sp, sp, #0x14            ; 020D53E0 14d04de2
	mov      r3, #5                   ; 020D53E4 0530a0e3
	add      r2, sp, #4               ; 020D53E8 04208de2
	sub      ip, sp, #0xc             ; 020D53EC 0cc04de2
	mov      lr, r0                   ; 020D53F0 00e0a0e1
	str      r3, [sp, #4]             ; 020D53F4 04308de5
	strh     r1, [sp, #0xc]           ; 020D53F8 bc10cde1
	ldm      r2, {r0, r1, r2, r3}     ; 020D53FC 0f0092e8
	stm      ip, {r0, r1, r2, r3}     ; 020D5400 0f008ce8
	ldr      r0, [lr, #0x1c]          ; 020D5404 1c009ee5
	ldm      ip, {r1, r2, r3}         ; 020D5408 0e009ce8
	rsb      r0, r0, #1               ; 020D540C 010060e2
	lsl      r0, r0, #0x10            ; 020D5410 0008a0e1
	asr      r0, r0, #0x10            ; 020D5414 4008a0e1
	bl       Sub_020BBA54             ; 020D5418 8d99ffeb
	add      sp, sp, #0x14            ; 020D541C 14d08de2
	ldm      sp!, {pc}                ; 020D5420 0080bde8


KeyItemsScreenUpdate::
; Key Items screen per-frame handler: r6 = ctx, r7 = pressed keys; only B (bit
; 1, or touching Back) leaves the screen. The highlighted id is at
; [[ctx+0x8c]+0x218].
; arm at 0x020D5424, 0xD4 bytes
; calls: Thunk_0207A3C0, Thunk_020D5E10, Sub_020B8B0C, Sub_020C8314, Sub_0208C1D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D5424 f8402de9
	mov      r6, r0                   ; 020D5428 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020D542C 8c0096e5
	mov      r4, #0                   ; 020D5430 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D5434 d40190e5
	tst      r0, #0x10000000          ; 020D5438 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D543C f880bd18
	bl       Thunk_0207A3C0           ; 020D5440 de93feeb
	mov      r7, r0                   ; 020D5444 0070a0e1
	mov      r0, r4                   ; 020D5448 0400a0e1
	bl       Thunk_020D5E10           ; 020D544C 6f0200eb
	mov      r5, #1                   ; 020D5450 0150a0e3
	mov      r1, r0                   ; 020D5454 0010a0e1
	mov      r0, r4                   ; 020D5458 0400a0e1
	mov      r2, r5                   ; 020D545C 0520a0e1
	bl       Sub_020B8B0C             ; 020D5460 a98dffeb
	mov      r0, r4                   ; 020D5464 0400a0e1
	bl       Thunk_020D5E10           ; 020D5468 680200eb
	mov      r1, r0                   ; 020D546C 0010a0e1
	mov      r0, r5                   ; 020D5470 0500a0e1
	mov      r2, r5                   ; 020D5474 0520a0e1
	bl       Sub_020B8B0C             ; 020D5478 a38dffeb
	tst      r7, #2                   ; 020D547C 020017e3
	mov      r5, r0                   ; 020D5480 0050a0e1
	bne      .loc_020D5490            ; 020D5484 0100001a
	cmp      r5, #0                   ; 020D5488 000055e3
	bne      .loc_020D5494            ; 020D548C 0000001a
.loc_020D5490:
	mov      r4, #1                   ; 020D5490 0140a0e3
.loc_020D5494:
	cmp      r4, #0                   ; 020D5494 000054e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D5498 f880bd08
	ldr      r1, [r6, #0x8c]          ; 020D549C 8c1096e5
	cmp      r4, #1                   ; 020D54A0 010054e3
	ldr      r0, [r1, #0x1d4]         ; 020D54A4 d40191e5
	orr      r0, r0, #2               ; 020D54A8 020080e3
	str      r0, [r1, #0x1d4]         ; 020D54AC d40181e5
	popne    {r3, r4, r5, r6, r7, pc} ; 020D54B0 f880bd18
	bl       Sub_020C8314             ; 020D54B4 96cbffeb
	ldr      r0, [r6, #0x8c]          ; 020D54B8 8c0096e5
	mov      r1, #0x17                ; 020D54BC 1710a0e3
	str      r1, [r0, #0x1d8]         ; 020D54C0 d81180e5
	ldr      r0, [r6, #0x8c]          ; 020D54C4 8c0096e5
	add      r0, r0, #0x200           ; 020D54C8 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D54CC f001d0e1
	cmp      r0, #0                   ; 020D54D0 000050e3
	bne      .loc_020D54E4            ; 020D54D4 0200001a
	mov      r0, #2                   ; 020D54D8 0200a0e3
	bl       Sub_0208C1D4             ; 020D54DC 3cdbfeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020D54E0 f880bde8
.loc_020D54E4:
	cmp      r5, #0                   ; 020D54E4 000055e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D54E8 f880bd18
	mov      r0, #2                   ; 020D54EC 0200a0e3
	bl       Sub_0208C1D4             ; 020D54F0 37dbfeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020D54F4 f880bde8


Sub_020D54F8::
; General logic (not yet identified)
; arm at 0x020D54F8, 0x78 bytes
; calls: Sub_020D5E34, Sub_020C7E50, Sub_020D5EA4, Sub_020B802C, ResourceRefAcquire
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020D54F8 70402de9
	sub      sp, sp, #8               ; 020D54FC 08d04de2
	mov      r5, r0                   ; 020D5500 0050a0e1
	mov      r4, #0                   ; 020D5504 0040a0e3
	ldr      r1, [r5, #0x8c]          ; 020D5508 8c1095e5
	mov      r0, r4                   ; 020D550C 0400a0e1
	str      r4, [r1, #0x1d4]         ; 020D5510 d44181e5
	bl       Sub_020D5E34             ; 020D5514 460200eb
	mov      r6, #1                   ; 020D5518 0160a0e3
	mov      r1, r0                   ; 020D551C 0010a0e1
	mov      r0, r5                   ; 020D5520 0500a0e1
	mov      r2, r6                   ; 020D5524 0620a0e1
	bl       Sub_020C7E50             ; 020D5528 48caffeb
	mov      r0, r4                   ; 020D552C 0400a0e1
	bl       Sub_020D5EA4             ; 020D5530 5b0200eb
	sub      r1, r6, #2               ; 020D5534 021046e2
	str      r1, [sp]                 ; 020D5538 00108de5
	str      r1, [sp, #4]             ; 020D553C 04108de5
	ldr      r1, [r5, #0x20]          ; 020D5540 201095e5
	ldr      r2, [r5, #0x24]          ; 020D5544 242095e5
	lsl      r1, r1, #0x10            ; 020D5548 0118a0e1
	asr      r1, r1, #0x10            ; 020D554C 4118a0e1
	lsl      r2, r2, #0x10            ; 020D5550 0228a0e1
	asr      r2, r2, #0x10            ; 020D5554 4228a0e1
	ldr      r3, [r5, #0x28]          ; 020D5558 283095e5
	lsl      r3, r3, #0x10            ; 020D555C 0338a0e1
	asr      r3, r3, #0x10            ; 020D5560 4338a0e1
	bl       Sub_020B802C             ; 020D5564 b08affeb
	mov      r0, r4                   ; 020D5568 0400a0e1
	bl       ResourceRefAcquire       ; 020D556C eecdfeeb


Sub_020D5570::
; General logic (not yet identified)
; arm at 0x020D5570, 0xF4 bytes
; calls: Thunk_020D5E94, Sub_020B8320, Sub_020892D0, Sub_020D5570, UiObjSlotsResetOrFree, Thunk_020D5E48, Sub_020C6D20, MsgAllocSlot ...
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020D5570 0400a0e1
	bl       Thunk_020D5E94           ; 020D5574 460200eb
	ldr      r2, [r5, #0x28]          ; 020D5578 282095e5
	mov      r1, r0                   ; 020D557C 0010a0e1
	lsl      r0, r2, #0x10            ; 020D5580 0208a0e1
	asr      r0, r0, #0x10            ; 020D5584 4008a0e1
	str      r0, [sp]                 ; 020D5588 00008de5
	ldr      r0, [r5, #0x24]          ; 020D558C 240095e5
	ldr      r6, [r5, #0x8c]          ; 020D5590 8c6095e5
	ldr      r2, [r5, #0x20]          ; 020D5594 202095e5
	sub      r0, r0, #1               ; 020D5598 010040e2
	lsl      r2, r2, #0x10            ; 020D559C 0228a0e1
	lsl      r3, r0, #0x10            ; 020D55A0 0038a0e1
	ldr      r0, [r6, r4, lsl #2]     ; 020D55A4 040196e7
	asr      r2, r2, #0x10            ; 020D55A8 4228a0e1
	asr      r3, r3, #0x10            ; 020D55AC 4338a0e1
	bl       Sub_020B8320             ; 020D55B0 5a8bffeb
	ldr      r0, [r5, #0x8c]          ; 020D55B4 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D55B8 040190e7
	bl       Sub_020892D0             ; 020D55BC 43cffeeb
	add      r0, r4, #1               ; 020D55C0 010084e2
	lsl      r0, r0, #0x10            ; 020D55C4 0008a0e1
	asr      r4, r0, #0x10            ; 020D55C8 4048a0e1
	cmp      r4, #4                   ; 020D55CC 040054e3
	blt      Sub_020D5570             ; 020D55D0 e6ffffba
	mov      r4, #0                   ; 020D55D4 0040a0e3
	mov      r0, r5                   ; 020D55D8 0500a0e1
	mov      r1, r4                   ; 020D55DC 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D55E0 59c5ffeb
	mov      r0, r4                   ; 020D55E4 0400a0e1
	bl       Thunk_020D5E48           ; 020D55E8 160200eb
	mov      r1, r0                   ; 020D55EC 0010a0e1
	mov      r0, r5                   ; 020D55F0 0500a0e1
	mov      r2, #5                   ; 020D55F4 0520a0e3
	bl       Sub_020C6D20             ; 020D55F8 c8c5ffeb
	bl       MsgAllocSlot             ; 020D55FC f140ffeb
	ldr      r1, [r5, #0x8c]          ; 020D5600 8c1095e5
	mov      r3, r4                   ; 020D5604 0430a0e1
	str      r0, [r1, #0x18c]         ; 020D5608 8c0181e5
	ldr      r0, [r5, #0x8c]          ; 020D560C 8c0095e5
	mov      r6, #1                   ; 020D5610 0160a0e3
	mov      r4, #0xc                 ; 020D5614 0c40a0e3
	ldr      r0, [r0, #0x18c]         ; 020D5618 8c0190e5
	mov      r1, r6                   ; 020D561C 0610a0e1
	mov      r2, r4                   ; 020D5620 0420a0e1
	bl       MsgLoadPack              ; 020D5624 0b40ffeb
	mov      r1, r6                   ; 020D5628 0610a0e1
	mov      r0, r5                   ; 020D562C 0500a0e1
	bl       UiMsgSlotLoad            ; 020D5630 a9caffeb
	bl       Sub_020D5EC8             ; 020D5634 230200eb
	bl       Sub_020D5F70             ; 020D5638 4c0200eb
	sub      r1, r4, #0xd             ; 020D563C 0d1044e2
	cmp      r0, r1                   ; 020D5640 010050e1
	moveq    r0, r1                   ; 020D5644 0100a001
	ldr      r1, [r5, #0x8c]          ; 020D5648 8c1095e5
	add      r1, r1, #0x200           ; 020D564C 021c81e2
	strh     r0, [r1, #0x18]          ; 020D5650 b801c1e1
	mov      r0, r5                   ; 020D5654 0500a0e1
	bl       Sub_020D56E8             ; 020D5658 220000eb
	add      sp, sp, #8               ; 020D565C 08d08de2
	pop      {r4, r5, r6, pc}         ; 020D5660 7080bde8


Sub_020D5664::
; General logic (not yet identified)
; arm at 0x020D5664, 0x10 bytes
; calls: TaskGetCurrent, Sub_020D5A08
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D5664 08402de9
	bl       TaskGetCurrent           ; 020D5668 b48efeeb
	bl       Sub_020D5A08             ; 020D566C e50000eb
	pop      {r3, pc}                 ; 020D5670 0880bde8


Sub_020D5674::
; General logic (not yet identified)
; arm at 0x020D5674, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D5674 38402de9
	bl       TaskGetCurrent           ; 020D5678 b08efeeb
	mov      r5, r0                   ; 020D567C 0050a0e1
	mov      r4, #0                   ; 020D5680 0040a0e3


Sub_020D5684::
; General logic (not yet identified)
; arm at 0x020D5684, 0x64 bytes
; calls: Sub_020B8308, Sub_020D5684, ResourceRefRelease, UiObjSlotsResetOrFree, Sub_020C7EFC, MsgFreeSlot, UiMsgSlotFree, Sub_020D5F04
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020D5684 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D5688 040190e7
	bl       Sub_020B8308             ; 020D568C 1d8bffeb
	add      r0, r4, #1               ; 020D5690 010084e2
	lsl      r0, r0, #0x10            ; 020D5694 0008a0e1
	asr      r4, r0, #0x10            ; 020D5698 4048a0e1
	cmp      r4, #4                   ; 020D569C 040054e3
	blt      Sub_020D5684             ; 020D56A0 f7ffffba
	mov      r0, #0                   ; 020D56A4 0000a0e3
	bl       ResourceRefRelease       ; 020D56A8 bdcdfeeb
	mov      r4, #1                   ; 020D56AC 0140a0e3
	mov      r0, r5                   ; 020D56B0 0500a0e1
	mov      r1, r4                   ; 020D56B4 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D56B8 23c5ffeb
	mov      r0, r5                   ; 020D56BC 0500a0e1
	mov      r1, r4                   ; 020D56C0 0410a0e1
	bl       Sub_020C7EFC             ; 020D56C4 0ccaffeb
	ldr      r0, [r5, #0x8c]          ; 020D56C8 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020D56CC 8c0190e5
	bl       MsgFreeSlot              ; 020D56D0 5040ffeb
	mov      r0, r5                   ; 020D56D4 0500a0e1
	mov      r1, r4                   ; 020D56D8 0410a0e1
	bl       UiMsgSlotFree            ; 020D56DC 92caffeb
	bl       Sub_020D5F04             ; 020D56E0 070200eb
	pop      {r3, r4, r5, pc}         ; 020D56E4 3880bde8


Sub_020D56E8::
; General logic (not yet identified)
; arm at 0x020D56E8, 0x30 bytes
; calls: Sub_020D5F58
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D56E8 f84f2de9
	sub      sp, sp, #0x10            ; 020D56EC 10d04de2
	mov      r5, r0                   ; 020D56F0 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020D56F4 8c0095e5
	add      r0, r0, #0x200           ; 020D56F8 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D56FC f801d0e1
	cmn      r0, #1                   ; 020D5700 010070e3
	addeq    sp, sp, #0x10            ; 020D5704 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D5708 f88fbd08
	bl       Sub_020D5F58             ; 020D570C 110200eb
	mov      sl, r0                   ; 020D5710 00a0a0e1
	mov      r4, #0                   ; 020D5714 0040a0e3


Sub_020D5718::
; General logic (not yet identified)
; arm at 0x020D5718, 0xE0 bytes
; calls: Sub_020D590C, Sub_020AC8E4, Sub_020D5E6C, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, MsgGetStringBank7, Sub_020B8530 ...
; called from 1 known site(s)
	.arm
	add      r0, sl, r4, lsl #1       ; 020D5718 84008ae0
	ldrsh    r0, [r0, #0x1c]          ; 020D571C fc01d0e1
	cmp      r0, #0                   ; 020D5720 000050e3
	blt      Sub_020D590C             ; 020D5724 780000ba
	bl       Sub_020AC8E4             ; 020D5728 6d5cffeb
	movs     r8, r0                   ; 020D572C 0080b0e1
	beq      Sub_020D590C             ; 020D5730 7500000a
	ldrsb    r0, [r8]                 ; 020D5734 d000d8e1
	lsl      r0, r0, #1               ; 020D5738 8000a0e1
	bl       Sub_020D5E6C             ; 020D573C ca0100eb
	mov      r6, #1                   ; 020D5740 0160a0e3
	mov      r2, r0                   ; 020D5744 0020a0e1
	mov      r0, r5                   ; 020D5748 0500a0e1
	mov      r1, r6                   ; 020D574C 0610a0e1
	bl       UiMsgSlotGetString       ; 020D5750 7bcaffeb
	mov      r7, #0                   ; 020D5754 0070a0e3
	sub      r6, r6, #2               ; 020D5758 026046e2
	ldr      r2, [r5, #0x8c]          ; 020D575C 8c2095e5
	mov      r1, r7                   ; 020D5760 0710a0e1
	ldr      sb, [r2, r4, lsl #2]     ; 020D5764 049192e7
	mov      r2, r7                   ; 020D5768 0720a0e1
	str      r6, [sp]                 ; 020D576C 00608de5
	str      r0, [sp, #4]             ; 020D5770 04008de5
	mov      r0, sb                   ; 020D5774 0900a0e1
	mov      r3, r7                   ; 020D5778 0730a0e1
	bl       Sub_0208927C             ; 020D577C becefeeb
	mov      r0, sb                   ; 020D5780 0900a0e1
	bl       Sub_020892A4             ; 020D5784 c6cefeeb
	ldrsh    r0, [r8, #4]             ; 020D5788 f400d8e1
	bl       MsgGetStringBank7        ; 020D578C 38c300eb
	ldr      r2, [r5, #0x8c]          ; 020D5790 8c2095e5
	mov      r1, #0x48                ; 020D5794 4810a0e3
	ldr      sb, [r2, r4, lsl #2]     ; 020D5798 049192e7
	mov      fp, #0x10                ; 020D579C 10b0a0e3
	str      r6, [sp]                 ; 020D57A0 00608de5
	str      r0, [sp, #4]             ; 020D57A4 04008de5
	mov      r0, sb                   ; 020D57A8 0900a0e1
	mov      r2, fp                   ; 020D57AC 0b20a0e1
	mov      r3, r7                   ; 020D57B0 0730a0e1
	bl       Sub_0208927C             ; 020D57B4 b0cefeeb
	mov      r0, sb                   ; 020D57B8 0900a0e1
	bl       Sub_020892A4             ; 020D57BC b8cefeeb
	ldr      r0, [r5, #0x8c]          ; 020D57C0 8c0095e5
	add      r1, sl, r4, lsl #1       ; 020D57C4 84108ae0
	ldr      r0, [r0, r4, lsl #2]     ; 020D57C8 040190e7
	ldrsh    r1, [r1, #0x22]          ; 020D57CC f212d1e1
	mov      r2, #0xb0                ; 020D57D0 b020a0e3
	mov      r3, fp                   ; 020D57D4 0b30a0e1
	bl       Sub_020B8530             ; 020D57D8 548bffeb
	mov      r3, fp                   ; 020D57DC 0b30a0e1
	ldr      r0, [r5, #0x8c]          ; 020D57E0 8c0095e5
	mov      r1, #0x11                ; 020D57E4 1110a0e3
	ldr      r0, [r0, r4, lsl #2]     ; 020D57E8 040190e7
	mov      r2, #0xa8                ; 020D57EC a820a0e3
	bl       Sub_020B8868             ; 020D57F0 1c8cffeb
	add      r6, sp, #8               ; 020D57F4 08608de2


Sub_020D57F8::
; General logic (not yet identified)
; arm at 0x020D57F8, 0x114 bytes
; calls: Sub_020D5E80, Sub_020D57F8, ObjDestroy, Thunk_020D5E48, Sub_020B806C, ObjFlagsClear, Sub_02084F00, Sub_020D5E58 ...
; called from 1 known site(s)
	.arm
	ldrsb    r0, [r8]                 ; 020D57F8 d000d8e1
	add      r0, r7, r0, lsl #2       ; 020D57FC 000187e0
	bl       Sub_020D5E80             ; 020D5800 9e0100eb
	add      r1, r7, #1               ; 020D5804 011087e2
	lsl      r2, r7, #1               ; 020D5808 8720a0e1
	lsl      r1, r1, #0x10            ; 020D580C 0118a0e1
	asr      r7, r1, #0x10            ; 020D5810 4178a0e1
	strh     r0, [r6, r2]             ; 020D5814 b20086e1
	cmp      r7, #4                   ; 020D5818 040057e3
	blt      Sub_020D57F8             ; 020D581C f5ffffba
	ldr      r0, [r5, #0x8c]          ; 020D5820 8c0095e5
	add      r0, r0, r4, lsl #2       ; 020D5824 040180e0
	ldr      r0, [r0, #0x30]          ; 020D5828 300090e5
	bl       ObjDestroy               ; 020D582C 5cbdfeeb
	add      r0, r4, #2               ; 020D5830 020084e2
	bl       Thunk_020D5E48           ; 020D5834 830100eb
	ldr      r1, [r5, #0x20]          ; 020D5838 201095e5
	ldr      r2, [r5, #0x2c]          ; 020D583C 2c2095e5
	lsl      r1, r1, #0x10            ; 020D5840 0118a0e1
	lsl      r2, r2, #0x10            ; 020D5844 0228a0e1
	ldrsh    r3, [sp, #8]             ; 020D5848 f830dde1
	asr      r1, r1, #0x10            ; 020D584C 4118a0e1
	asr      r2, r2, #0x10            ; 020D5850 4228a0e1
	bl       Sub_020B806C             ; 020D5854 048affeb
	ldr      r2, [r5, #0x8c]          ; 020D5858 8c2095e5
	mov      r1, #2                   ; 020D585C 0210a0e3
	add      r2, r2, r4, lsl #2       ; 020D5860 042182e0
	str      r0, [r2, #0x30]          ; 020D5864 300082e5
	ldr      r0, [r5, #0x8c]          ; 020D5868 8c0095e5
	add      r0, r0, r4, lsl #2       ; 020D586C 040180e0
	ldr      r0, [r0, #0x30]          ; 020D5870 300090e5
	bl       ObjFlagsClear            ; 020D5874 0cbefeeb
	ldrsb    r0, [r8]                 ; 020D5878 d000d8e1
	mov      r1, #0                   ; 020D587C 0010a0e3
	cmp      r0, #6                   ; 020D5880 060050e3
	addls    pc, pc, r0, lsl #2       ; 020D5884 00f18f90
	b        .loc_020D58C0            ; 020D5888 0c0000ea
	.word    0xEA000005          ; 020D588C
	.word    0xEA000006          ; 020D5890
	.word    0xEA000005          ; 020D5894
	.word    0xEA000008          ; 020D5898
	.word    0xEA000007          ; 020D589C
	.word    0xEA000006          ; 020D58A0
	.word    0xEAFFFFFF          ; 020D58A4
	.word    0xE3A0100B          ; 020D58A8
	.word    0xEA000003          ; 020D58AC
	.word    0xE598000C          ; 020D58B0
	.word    0xE1D000F0          ; 020D58B4
	.word    0xEBFFCA50          ; 020D58B8
	.word    0xE1A01000          ; 020D58BC
.loc_020D58C0:
	ldr      r0, [r5, #0x8c]          ; 020D58C0 8c0095e5
	add      r0, r0, r4, lsl #2       ; 020D58C4 040180e0
	ldr      r0, [r0, #0x30]          ; 020D58C8 300090e5
	bl       Sub_02084F00             ; 020D58CC 8bbdfeeb
	lsl      r7, r4, #1               ; 020D58D0 8470a0e1
	mov      r0, r7                   ; 020D58D4 0700a0e1
	bl       Sub_020D5E58             ; 020D58D8 5e0100eb
	mov      r6, r0                   ; 020D58DC 0060a0e1
	add      r0, r7, #1               ; 020D58E0 010087e2
	bl       Sub_020D5E58             ; 020D58E4 5b0100eb
	ldr      r1, [r5, #0x8c]          ; 020D58E8 8c1095e5
	mov      r3, r0                   ; 020D58EC 0030a0e1
	add      r0, r1, r4, lsl #2       ; 020D58F0 040181e0
	ldr      r0, [r0, #0x30]          ; 020D58F4 300090e5
	ldrsh    r1, [sp, #0xa]           ; 020D58F8 fa10dde1
	ldrsh    r2, [sp, #0xc]           ; 020D58FC fc20dde1
	add      r1, r6, r1               ; 020D5900 011086e0
	add      r2, r3, r2               ; 020D5904 022083e0
	bl       ObjSetPosition           ; 020D5908 55bdfeeb


Sub_020D590C::
; General logic (not yet identified)
; arm at 0x020D590C, 0xFC bytes
; calls: Sub_020D5718, Sub_020B8598, Sub_020D5E6C, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4
; called from 1 known site(s)
	.arm
	add      r0, r4, #1               ; 020D590C 010084e2
	lsl      r0, r0, #0x10            ; 020D5910 0008a0e1
	asr      r4, r0, #0x10            ; 020D5914 4048a0e1
	cmp      r4, #3                   ; 020D5918 030054e3
	blt      Sub_020D5718             ; 020D591C 7dffffba
	mov      r8, #8                   ; 020D5920 0880a0e3
	mov      r7, #0                   ; 020D5924 0070a0e3
	str      r8, [sp]                 ; 020D5928 00808de5
	str      r7, [sp, #4]             ; 020D592C 04708de5
	ldr      r0, [r5, #0x8c]          ; 020D5930 8c0095e5
	mov      fp, #0xa8                ; 020D5934 a8b0a0e3
	ldr      r0, [r0, #0xc]           ; 020D5938 0c0090e5
	ldr      r1, [sl, #0x28]          ; 020D593C 28109ae5
	mov      r2, fp                   ; 020D5940 0b20a0e1
	mov      r3, r7                   ; 020D5944 0730a0e1
	bl       Sub_020B8598             ; 020D5948 128bffeb
	mov      r0, #0xe                 ; 020D594C 0e00a0e3
	bl       Sub_020D5E6C             ; 020D5950 450100eb
	mov      r6, #1                   ; 020D5954 0160a0e3
	mov      r2, r0                   ; 020D5958 0020a0e1
	mov      r0, r5                   ; 020D595C 0500a0e1
	mov      r1, r6                   ; 020D5960 0610a0e1
	bl       UiMsgSlotGetString       ; 020D5964 f6c9ffeb
	ldr      r1, [r5, #0x8c]          ; 020D5968 8c1095e5
	sub      r4, r6, #2               ; 020D596C 024046e2
	ldr      sb, [r1, #0xc]           ; 020D5970 0c9091e5
	mov      r1, r7                   ; 020D5974 0710a0e1
	str      r4, [sp]                 ; 020D5978 00408de5
	str      r0, [sp, #4]             ; 020D597C 04008de5
	mov      r0, sb                   ; 020D5980 0900a0e1
	mov      r2, r7                   ; 020D5984 0720a0e1
	mov      r3, r7                   ; 020D5988 0730a0e1
	bl       Sub_0208927C             ; 020D598C 3acefeeb
	mov      r0, sb                   ; 020D5990 0900a0e1
	bl       Sub_020892A4             ; 020D5994 42cefeeb
	str      r8, [sp]                 ; 020D5998 00808de5
	mov      r2, fp                   ; 020D599C 0b20a0e1
	str      r7, [sp, #4]             ; 020D59A0 04708de5
	ldr      r1, [sl, #0x2c]          ; 020D59A4 2c109ae5
	ldr      r0, [r5, #0x8c]          ; 020D59A8 8c0095e5
	mov      r8, #0x10                ; 020D59AC 1080a0e3
	ldr      r0, [r0, #0xc]           ; 020D59B0 0c0090e5
	mov      r3, r8                   ; 020D59B4 0830a0e1
	bl       Sub_020B8598             ; 020D59B8 f68affeb
	mov      r0, r8                   ; 020D59BC 0800a0e1
	bl       Sub_020D5E6C             ; 020D59C0 290100eb
	mov      r1, r6                   ; 020D59C4 0610a0e1
	mov      r2, r0                   ; 020D59C8 0020a0e1
	mov      r0, r5                   ; 020D59CC 0500a0e1
	bl       UiMsgSlotGetString       ; 020D59D0 dbc9ffeb
	ldr      r1, [r5, #0x8c]          ; 020D59D4 8c1095e5
	mov      r2, r8                   ; 020D59D8 0820a0e1
	ldr      r5, [r1, #0xc]           ; 020D59DC 0c5091e5
	mov      r1, r7                   ; 020D59E0 0710a0e1
	str      r4, [sp]                 ; 020D59E4 00408de5
	mov      r3, r7                   ; 020D59E8 0730a0e1
	str      r0, [sp, #4]             ; 020D59EC 04008de5
	mov      r0, r5                   ; 020D59F0 0500a0e1
	bl       Sub_0208927C             ; 020D59F4 20cefeeb
	mov      r0, r5                   ; 020D59F8 0500a0e1
	bl       Sub_020892A4             ; 020D59FC 28cefeeb
	add      sp, sp, #0x10            ; 020D5A00 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D5A04 f88fbde8


Sub_020D5A08::
; General logic (not yet identified)
; arm at 0x020D5A08, 0x98 bytes
; calls: Thunk_0207A3C0, Thunk_020D5EB8, Sub_020B8B0C, Sub_020C8314, Sub_0208C1D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D5A08 f8402de9
	mov      r7, r0                   ; 020D5A0C 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D5A10 8c0097e5
	mov      r6, #0                   ; 020D5A14 0060a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D5A18 d40190e5
	tst      r0, #0x10000000          ; 020D5A1C 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D5A20 f880bd18
	bl       Thunk_0207A3C0           ; 020D5A24 6592feeb
	mov      r5, r0                   ; 020D5A28 0050a0e1
	mov      r0, r6                   ; 020D5A2C 0600a0e1
	bl       Thunk_020D5EB8           ; 020D5A30 200100eb
	mov      r4, #1                   ; 020D5A34 0140a0e3
	mov      r1, r0                   ; 020D5A38 0010a0e1
	mov      r0, r6                   ; 020D5A3C 0600a0e1
	mov      r2, r4                   ; 020D5A40 0420a0e1
	bl       Sub_020B8B0C             ; 020D5A44 308cffeb
	mov      r0, r6                   ; 020D5A48 0600a0e1
	bl       Thunk_020D5EB8           ; 020D5A4C 190100eb
	mov      r1, r0                   ; 020D5A50 0010a0e1
	mov      r0, r4                   ; 020D5A54 0400a0e1
	mov      r2, r4                   ; 020D5A58 0420a0e1
	bl       Sub_020B8B0C             ; 020D5A5C 2a8cffeb
	tst      r5, #2                   ; 020D5A60 020015e3
	bne      .loc_020D5A70            ; 020D5A64 0100001a
	cmp      r0, #0                   ; 020D5A68 000050e3
	bne      .loc_020D5A74            ; 020D5A6C 0000001a
.loc_020D5A70:
	mov      r6, #1                   ; 020D5A70 0160a0e3
.loc_020D5A74:
	cmp      r6, #0                   ; 020D5A74 000056e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D5A78 f880bd08
	cmp      r6, #1                   ; 020D5A7C 010056e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D5A80 f880bd18
	bl       Sub_020C8314             ; 020D5A84 22caffeb
	ldr      r1, [r7, #0x8c]          ; 020D5A88 8c1097e5
	mov      r2, #0x27                ; 020D5A8C 2720a0e3
	mov      r0, #2                   ; 020D5A90 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020D5A94 d82181e5
	bl       Sub_0208C1D4             ; 020D5A98 cdd9feeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020D5A9C f880bde8


Sub_020D5AA0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5AA0, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0214242C
	ldr      r2, [pc, #8]             ; 020D5AA0 08209fe5
	mov      r1, #0xa                 ; 020D5AA4 0a10a0e3
	mla      r0, r1, r0, r2           ; 020D5AA8 912020e0
	bx       lr                       ; 020D5AAC 1eff2fe1
	.word    0x0214242C          ; 020D5AB0


Thunk_020D5AB4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5AB4, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021424D4
	ldr      r1, [pc, #4]             ; 020D5AB4 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5AB8 000281e0
	bx       lr                       ; 020D5ABC 1eff2fe1
	.word    0x021424D4          ; 020D5AC0


Sub_020D5AC4::
; Leaf function (calls nothing)
; arm at 0x020D5AC4, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142446
	ldr      r1, [pc, #8]             ; 020D5AC4 08109fe5
	lsl      r0, r0, #1               ; 020D5AC8 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5ACC f00091e1
	bx       lr                       ; 020D5AD0 1eff2fe1
	.word    0x02142446          ; 020D5AD4


Sub_020D5AD8::
; Leaf function (calls nothing)
; arm at 0x020D5AD8, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142456
	ldr      r1, [pc, #8]             ; 020D5AD8 08109fe5
	lsl      r0, r0, #1               ; 020D5ADC 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5AE0 f00091e1
	bx       lr                       ; 020D5AE4 1eff2fe1
	.word    0x02142456          ; 020D5AE8


Thunk_020D5AEC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5AEC, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142544
	ldr      r1, [pc, #4]             ; 020D5AEC 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5AF0 000281e0
	bx       lr                       ; 020D5AF4 1eff2fe1
	.word    0x02142544          ; 020D5AF8


Sub_020D5AFC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5AFC, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142470
	ldr      r2, [pc, #8]             ; 020D5AFC 08209fe5
	mov      r1, #0xe                 ; 020D5B00 0e10a0e3
	mla      r0, r1, r0, r2           ; 020D5B04 912020e0
	bx       lr                       ; 020D5B08 1eff2fe1
	.word    0x02142470          ; 020D5B0C


Thunk_020D5B10::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5B10, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142436
	ldr      r1, [pc, #4]             ; 020D5B10 04109fe5
	add      r0, r1, r0, lsl #1       ; 020D5B14 800081e0
	bx       lr                       ; 020D5B18 1eff2fe1
	.word    0x02142436          ; 020D5B1C


Sub_020D5B20::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5B20, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021425DC
	ldr      r2, [pc, #8]             ; 020D5B20 08209fe5
	mov      r1, #0xa                 ; 020D5B24 0a10a0e3
	mla      r0, r1, r0, r2           ; 020D5B28 912020e0
	bx       lr                       ; 020D5B2C 1eff2fe1
	.word    0x021425DC          ; 020D5B30


Thunk_020D5B34::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5B34, 0x10 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x0214266C
	ldr      r1, [pc, #4]             ; 020D5B34 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5B38 000281e0
	bx       lr                       ; 020D5B3C 1eff2fe1
	.word    0x0214266C          ; 020D5B40


Sub_020D5B44::
; Leaf function (calls nothing)
; arm at 0x020D5B44, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02142636
	ldr      r1, [pc, #8]             ; 020D5B44 08109fe5
	lsl      r0, r0, #1               ; 020D5B48 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5B4C f00091e1
	bx       lr                       ; 020D5B50 1eff2fe1
	.word    0x02142636          ; 020D5B54


Sub_020D5B58::
; Leaf function (calls nothing)
; arm at 0x020D5B58, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0214260E
	ldr      r1, [pc, #8]             ; 020D5B58 08109fe5
	lsl      r0, r0, #1               ; 020D5B5C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5B60 f00091e1
	bx       lr                       ; 020D5B64 1eff2fe1
	.word    0x0214260E          ; 020D5B68


Thunk_020D5B6C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5B6C, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021426DC
	ldr      r1, [pc, #4]             ; 020D5B6C 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5B70 000281e0
	bx       lr                       ; 020D5B74 1eff2fe1
	.word    0x021426DC          ; 020D5B78


Sub_020D5B7C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5B7C, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021425F2
	ldr      r2, [pc, #8]             ; 020D5B7C 08209fe5
	mov      r1, #0xe                 ; 020D5B80 0e10a0e3
	mla      r0, r1, r0, r2           ; 020D5B84 912020e0
	bx       lr                       ; 020D5B88 1eff2fe1
	.word    0x021425F2          ; 020D5B8C


Thunk_020D5B90::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5B90, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021425D4
	ldr      r1, [pc, #4]             ; 020D5B90 04109fe5
	add      r0, r1, r0, lsl #1       ; 020D5B94 800081e0
	bx       lr                       ; 020D5B98 1eff2fe1
	.word    0x021425D4          ; 020D5B9C


Sub_020D5BA0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5BA0, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021425E6
	ldr      r2, [pc, #8]             ; 020D5BA0 08209fe5
	mov      r1, #6                   ; 020D5BA4 0610a0e3
	mla      r0, r1, r0, r2           ; 020D5BA8 912020e0
	bx       lr                       ; 020D5BAC 1eff2fe1
	.word    0x021425E6          ; 020D5BB0


Sub_020D5BB4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5BB4, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142784
	ldr      r2, [pc, #8]             ; 020D5BB4 08209fe5
	mov      r1, #0xa                 ; 020D5BB8 0a10a0e3
	mla      r0, r1, r0, r2           ; 020D5BBC 912020e0
	bx       lr                       ; 020D5BC0 1eff2fe1
	.word    0x02142784          ; 020D5BC4


Thunk_020D5BC8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5BC8, 0x10 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x021427B6
	ldr      r1, [pc, #4]             ; 020D5BC8 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5BCC 000281e0
	bx       lr                       ; 020D5BD0 1eff2fe1
	.word    0x021427B6          ; 020D5BD4


Sub_020D5BD8::
; Leaf function (calls nothing)
; arm at 0x020D5BD8, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x0214278E
	ldr      r1, [pc, #8]             ; 020D5BD8 08109fe5
	lsl      r0, r0, #1               ; 020D5BDC 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5BE0 f00091e1
	bx       lr                       ; 020D5BE4 1eff2fe1
	.word    0x0214278E          ; 020D5BE8


Thunk_020D5BEC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5BEC, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021427E8
	ldr      r1, [pc, #4]             ; 020D5BEC 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5BF0 000281e0
	bx       lr                       ; 020D5BF4 1eff2fe1
	.word    0x021427E8          ; 020D5BF8


Sub_020D5BFC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5BFC, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0214279A
	ldr      r2, [pc, #8]             ; 020D5BFC 08209fe5
	mov      r1, #0xe                 ; 020D5C00 0e10a0e3
	mla      r0, r1, r0, r2           ; 020D5C04 912020e0
	bx       lr                       ; 020D5C08 1eff2fe1
	.word    0x0214279A          ; 020D5C0C


Thunk_020D5C10::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5C10, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214277C
	ldr      r1, [pc, #4]             ; 020D5C10 04109fe5
	add      r0, r1, r0, lsl #1       ; 020D5C14 800081e0
	bx       lr                       ; 020D5C18 1eff2fe1
	.word    0x0214277C          ; 020D5C1C


Sub_020D5C20::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5C20, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0214283E
	ldr      r2, [pc, #8]             ; 020D5C20 08209fe5
	mov      r1, #0xa                 ; 020D5C24 0a10a0e3
	mla      r0, r1, r0, r2           ; 020D5C28 912020e0
	bx       lr                       ; 020D5C2C 1eff2fe1
	.word    0x0214283E          ; 020D5C30


Thunk_020D5C34::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5C34, 0x10 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x021428A0
	ldr      r1, [pc, #4]             ; 020D5C34 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5C38 000281e0
	bx       lr                       ; 020D5C3C 1eff2fe1
	.word    0x021428A0          ; 020D5C40


Sub_020D5C44::
; Leaf function (calls nothing)
; arm at 0x020D5C44, 0x14 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x0214286E
	ldr      r1, [pc, #8]             ; 020D5C44 08109fe5
	lsl      r0, r0, #1               ; 020D5C48 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5C4C f00091e1
	bx       lr                       ; 020D5C50 1eff2fe1
	.word    0x0214286E          ; 020D5C54


Thunk_020D5C58::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5C58, 0x10 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02142900
	ldr      r1, [pc, #4]             ; 020D5C58 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5C5C 000281e0
	bx       lr                       ; 020D5C60 1eff2fe1
	.word    0x02142900          ; 020D5C64


Sub_020D5C68::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5C68, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142852
	ldr      r2, [pc, #8]             ; 020D5C68 08209fe5
	mov      r1, #0xe                 ; 020D5C6C 0e10a0e3
	mla      r0, r1, r0, r2           ; 020D5C70 912020e0
	bx       lr                       ; 020D5C74 1eff2fe1
	.word    0x02142852          ; 020D5C78


Thunk_020D5C7C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5C7C, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0214282E
	ldr      r1, [pc, #4]             ; 020D5C7C 04109fe5
	add      r0, r1, r0, lsl #1       ; 020D5C80 800081e0
	bx       lr                       ; 020D5C84 1eff2fe1
	.word    0x0214282E          ; 020D5C88


Sub_020D5C8C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5C8C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142828
	ldr      r2, [pc, #8]             ; 020D5C8C 08209fe5
	mov      r1, #6                   ; 020D5C90 0610a0e3
	mla      r0, r1, r0, r2           ; 020D5C94 912020e0
	bx       lr                       ; 020D5C98 1eff2fe1
	.word    0x02142828          ; 020D5C9C


Sub_020D5CA0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5CA0, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142970
	ldr      r2, [pc, #8]             ; 020D5CA0 08209fe5
	mov      r1, #0xa                 ; 020D5CA4 0a10a0e3
	mla      r0, r1, r0, r2           ; 020D5CA8 912020e0
	bx       lr                       ; 020D5CAC 1eff2fe1
	.word    0x02142970          ; 020D5CB0


Thunk_020D5CB4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5CB4, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021429D6
	ldr      r1, [pc, #4]             ; 020D5CB4 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5CB8 000281e0
	bx       lr                       ; 020D5CBC 1eff2fe1
	.word    0x021429D6          ; 020D5CC0


Sub_020D5CC4::
; Leaf function (calls nothing)
; arm at 0x020D5CC4, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021429B6
	ldr      r1, [pc, #8]             ; 020D5CC4 08109fe5
	lsl      r0, r0, #1               ; 020D5CC8 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5CCC f00091e1
	bx       lr                       ; 020D5CD0 1eff2fe1
	.word    0x021429B6          ; 020D5CD4


Thunk_020D5CD8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5CD8, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142996
	ldr      r1, [pc, #4]             ; 020D5CD8 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5CDC 000281e0
	bx       lr                       ; 020D5CE0 1eff2fe1
	.word    0x02142996          ; 020D5CE4


Sub_020D5CE8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5CE8, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214297A
	ldr      r2, [pc, #8]             ; 020D5CE8 08209fe5
	mov      r1, #0xe                 ; 020D5CEC 0e10a0e3
	mla      r0, r1, r0, r2           ; 020D5CF0 912020e0
	bx       lr                       ; 020D5CF4 1eff2fe1
	.word    0x0214297A          ; 020D5CF8


Thunk_020D5CFC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5CFC, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142A08
	ldr      r1, [pc, #4]             ; 020D5CFC 04109fe5
	add      r0, r1, r0, lsl #1       ; 020D5D00 800081e0
	bx       lr                       ; 020D5D04 1eff2fe1
	.word    0x02142A08          ; 020D5D08


Sub_020D5D0C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5D0C, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142A4E
	ldr      r2, [pc, #8]             ; 020D5D0C 08209fe5
	mov      r1, #0xa                 ; 020D5D10 0a10a0e3
	mla      r0, r1, r0, r2           ; 020D5D14 912020e0
	bx       lr                       ; 020D5D18 1eff2fe1
	.word    0x02142A4E          ; 020D5D1C


Thunk_020D5D20::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5D20, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142AF4
	ldr      r1, [pc, #4]             ; 020D5D20 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5D24 000281e0
	bx       lr                       ; 020D5D28 1eff2fe1
	.word    0x02142AF4          ; 020D5D2C


Sub_020D5D30::
; Leaf function (calls nothing)
; arm at 0x020D5D30, 0x14 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x02142A74
	ldr      r1, [pc, #8]             ; 020D5D30 08109fe5
	lsl      r0, r0, #1               ; 020D5D34 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5D38 f00091e1
	bx       lr                       ; 020D5D3C 1eff2fe1
	.word    0x02142A74          ; 020D5D40


Sub_020D5D44::
; Leaf function (calls nothing)
; arm at 0x020D5D44, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142A94
	ldr      r1, [pc, #8]             ; 020D5D44 08109fe5
	lsl      r0, r0, #1               ; 020D5D48 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5D4C f00091e1
	bx       lr                       ; 020D5D50 1eff2fe1
	.word    0x02142A94          ; 020D5D54


Thunk_020D5D58::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5D58, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142B44
	ldr      r1, [pc, #4]             ; 020D5D58 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5D5C 000281e0
	bx       lr                       ; 020D5D60 1eff2fe1
	.word    0x02142B44          ; 020D5D64


Sub_020D5D68::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5D68, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142A58
	ldr      r2, [pc, #8]             ; 020D5D68 08209fe5
	mov      r1, #0xe                 ; 020D5D6C 0e10a0e3
	mla      r0, r1, r0, r2           ; 020D5D70 912020e0
	bx       lr                       ; 020D5D74 1eff2fe1
	.word    0x02142A58          ; 020D5D78


Thunk_020D5D7C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5D7C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142ABC
	ldr      r1, [pc, #4]             ; 020D5D7C 04109fe5
	add      r0, r1, r0, lsl #1       ; 020D5D80 800081e0
	bx       lr                       ; 020D5D84 1eff2fe1
	.word    0x02142ABC          ; 020D5D88


Sub_020D5D8C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5D8C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142A48
	ldr      r2, [pc, #8]             ; 020D5D8C 08209fe5
	mov      r1, #6                   ; 020D5D90 0610a0e3
	mla      r0, r1, r0, r2           ; 020D5D94 912020e0
	bx       lr                       ; 020D5D98 1eff2fe1
	.word    0x02142A48          ; 020D5D9C


Sub_020D5DA0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5DA0, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142BBC
	ldr      r2, [pc, #8]             ; 020D5DA0 08209fe5
	mov      r1, #0xa                 ; 020D5DA4 0a10a0e3
	mla      r0, r1, r0, r2           ; 020D5DA8 912020e0
	bx       lr                       ; 020D5DAC 1eff2fe1
	.word    0x02142BBC          ; 020D5DB0


Thunk_020D5DB4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5DB4, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142C28
	ldr      r1, [pc, #4]             ; 020D5DB4 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5DB8 000281e0
	bx       lr                       ; 020D5DBC 1eff2fe1
	.word    0x02142C28          ; 020D5DC0


Sub_020D5DC4::
; Leaf function (calls nothing)
; arm at 0x020D5DC4, 0x14 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x02142C06
	ldr      r1, [pc, #8]             ; 020D5DC4 08109fe5
	lsl      r0, r0, #1               ; 020D5DC8 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5DCC f00091e1
	bx       lr                       ; 020D5DD0 1eff2fe1
	.word    0x02142C06          ; 020D5DD4


Sub_020D5DD8::
; Leaf function (calls nothing)
; arm at 0x020D5DD8, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142BD2
	ldr      r1, [pc, #8]             ; 020D5DD8 08109fe5
	lsl      r0, r0, #1               ; 020D5DDC 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5DE0 f00091e1
	bx       lr                       ; 020D5DE4 1eff2fe1
	.word    0x02142BD2          ; 020D5DE8


Thunk_020D5DEC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5DEC, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142CA8
	ldr      r1, [pc, #4]             ; 020D5DEC 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5DF0 000281e0
	bx       lr                       ; 020D5DF4 1eff2fe1
	.word    0x02142CA8          ; 020D5DF8


Sub_020D5DFC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5DFC, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142BEA
	ldr      r2, [pc, #8]             ; 020D5DFC 08209fe5
	mov      r1, #0xe                 ; 020D5E00 0e10a0e3
	mla      r0, r1, r0, r2           ; 020D5E04 912020e0
	bx       lr                       ; 020D5E08 1eff2fe1
	.word    0x02142BEA          ; 020D5E0C


Thunk_020D5E10::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5E10, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142BB4
	ldr      r1, [pc, #4]             ; 020D5E10 04109fe5
	add      r0, r1, r0, lsl #1       ; 020D5E14 800081e0
	bx       lr                       ; 020D5E18 1eff2fe1
	.word    0x02142BB4          ; 020D5E1C


Sub_020D5E20::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5E20, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142BC6
	ldr      r2, [pc, #8]             ; 020D5E20 08209fe5
	mov      r1, #6                   ; 020D5E24 0610a0e3
	mla      r0, r1, r0, r2           ; 020D5E28 912020e0
	bx       lr                       ; 020D5E2C 1eff2fe1
	.word    0x02142BC6          ; 020D5E30


Sub_020D5E34::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5E34, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142D30
	ldr      r2, [pc, #8]             ; 020D5E34 08209fe5
	mov      r1, #0xa                 ; 020D5E38 0a10a0e3
	mla      r0, r1, r0, r2           ; 020D5E3C 912020e0
	bx       lr                       ; 020D5E40 1eff2fe1
	.word    0x02142D30          ; 020D5E44


Thunk_020D5E48::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5E48, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142DF0
	ldr      r1, [pc, #4]             ; 020D5E48 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5E4C 000281e0
	bx       lr                       ; 020D5E50 1eff2fe1
	.word    0x02142DF0          ; 020D5E54


Sub_020D5E58::
; Leaf function (calls nothing)
; arm at 0x020D5E58, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142D3A
	ldr      r1, [pc, #8]             ; 020D5E58 08109fe5
	lsl      r0, r0, #1               ; 020D5E5C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5E60 f00091e1
	bx       lr                       ; 020D5E64 1eff2fe1
	.word    0x02142D3A          ; 020D5E68


Sub_020D5E6C::
; Leaf function (calls nothing)
; arm at 0x020D5E6C, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142D54
	ldr      r1, [pc, #8]             ; 020D5E6C 08109fe5
	lsl      r0, r0, #1               ; 020D5E70 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5E74 f00091e1
	bx       lr                       ; 020D5E78 1eff2fe1
	.word    0x02142D54          ; 020D5E7C


Sub_020D5E80::
; Leaf function (calls nothing)
; arm at 0x020D5E80, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142D78
	ldr      r1, [pc, #8]             ; 020D5E80 08109fe5
	lsl      r0, r0, #1               ; 020D5E84 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020D5E88 f00091e1
	bx       lr                       ; 020D5E8C 1eff2fe1
	.word    0x02142D78          ; 020D5E90


Thunk_020D5E94::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5E94, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142DB0
	ldr      r1, [pc, #4]             ; 020D5E94 04109fe5
	add      r0, r1, r0, lsl #4       ; 020D5E98 000281e0
	bx       lr                       ; 020D5E9C 1eff2fe1
	.word    0x02142DB0          ; 020D5EA0


Sub_020D5EA4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5EA4, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142D46
	ldr      r2, [pc, #8]             ; 020D5EA4 08209fe5
	mov      r1, #0xe                 ; 020D5EA8 0e10a0e3
	mla      r0, r1, r0, r2           ; 020D5EAC 912020e0
	bx       lr                       ; 020D5EB0 1eff2fe1
	.word    0x02142D46          ; 020D5EB4


Thunk_020D5EB8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D5EB8, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142D28
	ldr      r1, [pc, #4]             ; 020D5EB8 04109fe5
	add      r0, r1, r0, lsl #1       ; 020D5EBC 800081e0
	bx       lr                       ; 020D5EC0 1eff2fe1
	.word    0x02142D28          ; 020D5EC4


Sub_020D5EC8::
; References strings: "SUBQUEST.PAK"
; arm at 0x020D5EC8, 0x3C bytes
; calls: FsLoadFile
; called from 20 known site(s)
	.arm
	push     {r4, lr}                 ; 020D5EC8 10402de9
	ldr      r4, [pc, #0x28]          ; 020D5ECC 28409fe5
	ldr      r0, [r4, #4]             ; 020D5ED0 040094e5
	add      r0, r0, #1               ; 020D5ED4 010080e2
	str      r0, [r4, #4]             ; 020D5ED8 040084e5
	ldr      r0, [r4]                 ; 020D5EDC 000094e5
	cmp      r0, #0                   ; 020D5EE0 000050e3
	popne    {r4, pc}                 ; 020D5EE4 1080bd18
	; string "SUBQUEST.PAK"
	ldr      r0, [pc, #0x10]          ; 020D5EE8 10009fe5
	mov      r1, #0                   ; 020D5EEC 0010a0e3
	bl       FsLoadFile               ; 020D5EF0 aed0feeb
	str      r0, [r4]                 ; 020D5EF4 000084e5
	pop      {r4, pc}                 ; 020D5EF8 1080bde8
	.word    0x0223B39C          ; 020D5EFC
	; ptr to string "SUBQUEST.PAK"
	.word    0x0215AE60          ; 020D5F00


Sub_020D5F04::
; General logic (not yet identified)
; arm at 0x020D5F04, 0x54 bytes
; calls: AllocCountDec, HeapFree
; called from 20 known site(s)
	.arm
	push     {r4, lr}                 ; 020D5F04 10402de9
	ldr      r0, [pc, #0x40]          ; 020D5F08 40009fe5
	ldr      r1, [r0, #4]             ; 020D5F0C 041090e5
	subs     r1, r1, #1               ; 020D5F10 011051e2
	str      r1, [r0, #4]             ; 020D5F14 041080e5
	popne    {r4, pc}                 ; 020D5F18 1080bd18
	ldr      r4, [r0]                 ; 020D5F1C 004090e5
	cmp      r4, #0                   ; 020D5F20 000054e3
	popeq    {r4, pc}                 ; 020D5F24 1080bd08
	beq      .loc_020D5F30            ; 020D5F28 0000000a
	bl       AllocCountDec            ; 020D5F2C 7f90feeb
.loc_020D5F30:
	ldr      r0, [pc, #0x1c]          ; 020D5F30 1c009fe5
	mov      r1, r4                   ; 020D5F34 0410a0e1
	ldr      r0, [r0]                 ; 020D5F38 000090e5
	bl       HeapFree                 ; 020D5F3C ee49fdeb
	ldr      r0, [pc, #8]             ; 020D5F40 08009fe5
	mov      r1, #0                   ; 020D5F44 0010a0e3
	str      r1, [r0]                 ; 020D5F48 001080e5
	pop      {r4, pc}                 ; 020D5F4C 1080bde8
	.word    0x0223B39C          ; 020D5F50
	.word    0x02173614          ; 020D5F54


Sub_020D5F58::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D5F58, 0x18 bytes
; called from 27 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 020D5F58 0c209fe5
	mov      r1, #0x108               ; 020D5F5C 421fa0e3
	ldr      r2, [r2]                 ; 020D5F60 002092e5
	smlabb   r0, r0, r1, r2           ; 020D5F64 802100e1
	bx       lr                       ; 020D5F68 1eff2fe1
	.word    0x0223B39C          ; 020D5F6C


Sub_020D5F70::
; General logic (not yet identified)
; arm at 0x020D5F70, 0x10 bytes
; calls: Sub_020D5EC8
; called from 14 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D5F70 38402de9
	bl       Sub_020D5EC8             ; 020D5F74 d3ffffeb
	mvn      r4, #0                   ; 020D5F78 0040e0e3
	mov      r5, #0                   ; 020D5F7C 0050a0e3


Sub_020D5F80::
; General logic (not yet identified)
; arm at 0x020D5F80, 0x38 bytes
; calls: Sub_020D5F58, EventFlagTest, Sub_020D5F80, Sub_020D5F04
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 020D5F80 0500a0e1
	bl       Sub_020D5F58             ; 020D5F84 f3ffffeb
	ldr      r0, [r0, #0x30]          ; 020D5F88 300090e5
	bl       EventFlagTest            ; 020D5F8C 525cffeb
	cmp      r0, #1                   ; 020D5F90 010050e3
	add      r0, r5, #1               ; 020D5F94 010085e2
	lsl      r0, r0, #0x10            ; 020D5F98 0008a0e1
	moveq    r4, r5                   ; 020D5F9C 0540a001
	asr      r5, r0, #0x10            ; 020D5FA0 4058a0e1
	cmp      r5, #0x34                ; 020D5FA4 340055e3
	blt      Sub_020D5F80             ; 020D5FA8 f4ffffba
	bl       Sub_020D5F04             ; 020D5FAC d4ffffeb
	mov      r0, r4                   ; 020D5FB0 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020D5FB4 3880bde8


Sub_020D5FB8::
; General logic (not yet identified)
; arm at 0x020D5FB8, 0x68 bytes
; calls: Sub_020D5F70, Sub_020D5EC8, Sub_020D5F58, EventFlagSet, Sub_020AEA40, SaveDigimonFindSlot, SaveDigimonGet, Sub_020D5F04
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D5FB8 38402de9
	mov      r5, r0                   ; 020D5FBC 0050a0e1
	bl       Sub_020D5F70             ; 020D5FC0 eaffffeb
	mvn      r4, #0                   ; 020D5FC4 0040e0e3
	cmp      r0, r4                   ; 020D5FC8 040050e1
	movne    r0, #0                   ; 020D5FCC 0000a013
	popne    {r3, r4, r5, pc}         ; 020D5FD0 3880bd18
	bl       Sub_020D5EC8             ; 020D5FD4 bbffffeb
	mov      r0, r5                   ; 020D5FD8 0500a0e1
	bl       Sub_020D5F58             ; 020D5FDC ddffffeb
	mov      r5, r0                   ; 020D5FE0 0050a0e1
	ldr      r0, [r5, #0x30]          ; 020D5FE4 300095e5
	bl       EventFlagSet             ; 020D5FE8 1b5cffeb
	ldr      r0, [r5, #0x9c]          ; 020D5FEC 9c0095e5
	cmp      r0, r4                   ; 020D5FF0 040050e1
	beq      .loc_020D6014            ; 020D5FF4 0600000a
	ldrh     r1, [r5, #0xaa]          ; 020D5FF8 ba1ad5e1
	bl       Sub_020AEA40             ; 020D5FFC 8f62ffeb
	bl       SaveDigimonFindSlot      ; 020D6000 7e5fffeb
	bl       SaveDigimonGet           ; 020D6004 965fffeb
	ldr      r1, [r0, #0x24]          ; 020D6008 241090e5
	orr      r1, r1, #2               ; 020D600C 021081e3
	str      r1, [r0, #0x24]          ; 020D6010 241080e5
.loc_020D6014:
	bl       Sub_020D5F04             ; 020D6014 baffffeb
	mov      r0, #1                   ; 020D6018 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020D601C 3880bde8


Sub_020D6020::
; General logic (not yet identified)
; arm at 0x020D6020, 0x34 bytes
; calls: Sub_020D5F70, Sub_020D5EC8, Sub_020D5F58, EventFlagClear
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020D6020 70402de9
	mov      r4, r0                   ; 020D6024 0040a0e1
	bl       Sub_020D5F70             ; 020D6028 d0ffffeb
	cmp      r4, r0                   ; 020D602C 000054e1
	movne    r0, #0                   ; 020D6030 0000a013
	popne    {r4, r5, r6, pc}         ; 020D6034 7080bd18
	bl       Sub_020D5EC8             ; 020D6038 a2ffffeb
	mov      r0, r4                   ; 020D603C 0400a0e1
	bl       Sub_020D5F58             ; 020D6040 c4ffffeb
	mov      r4, r0                   ; 020D6044 0040a0e1
	ldr      r0, [r4, #0x30]          ; 020D6048 300094e5
	bl       EventFlagClear           ; 020D604C 125cffeb
	mov      r5, #0                   ; 020D6050 0050a0e3


Sub_020D6054::
; General logic (not yet identified)
; arm at 0x020D6054, 0x14 bytes
; calls: Sub_020D6068, EventFlagClear
; called from 1 known site(s)
	.arm
	add      r0, r4, r5, lsl #2       ; 020D6054 050184e0
	ldr      r0, [r0, #0xe8]          ; 020D6058 e80090e5
	cmp      r0, #0                   ; 020D605C 000050e3
	blt      Sub_020D6068             ; 020D6060 000000ba
	bl       EventFlagClear           ; 020D6064 0c5cffeb


Sub_020D6068::
; General logic (not yet identified)
; arm at 0x020D6068, 0x18 bytes
; calls: Sub_020D6054
; called from 1 known site(s)
	.arm
	add      r0, r5, #1               ; 020D6068 010085e2
	lsl      r0, r0, #0x10            ; 020D606C 0008a0e1
	asr      r5, r0, #0x10            ; 020D6070 4058a0e1
	cmp      r5, #8                   ; 020D6074 080055e3
	blt      Sub_020D6054             ; 020D6078 f5ffffba
	mov      r5, #0                   ; 020D607C 0050a0e3


Sub_020D6080::
; General logic (not yet identified)
; arm at 0x020D6080, 0x14 bytes
; calls: Sub_020D6094, EventFlagClear
; called from 1 known site(s)
	.arm
	add      r0, r4, r5, lsl #2       ; 020D6080 050184e0
	ldr      r0, [r0, #0x5c]          ; 020D6084 5c0090e5
	cmp      r0, #0                   ; 020D6088 000050e3
	blt      Sub_020D6094             ; 020D608C 000000ba
	bl       EventFlagClear           ; 020D6090 015cffeb


Sub_020D6094::
; General logic (not yet identified)
; arm at 0x020D6094, 0x24 bytes
; calls: Sub_020D6080, EventFlagClear
; called from 1 known site(s)
	.arm
	add      r0, r5, #1               ; 020D6094 010085e2
	lsl      r0, r0, #0x10            ; 020D6098 0008a0e1
	asr      r5, r0, #0x10            ; 020D609C 4058a0e1
	cmp      r5, #0x10                ; 020D60A0 100055e3
	blt      Sub_020D6080             ; 020D60A4 f5ffffba
	ldr      r0, [r4, #0x38]          ; 020D60A8 380094e5
	bl       EventFlagClear           ; 020D60AC fa5bffeb
	mov      r6, #0                   ; 020D60B0 0060a0e3
	mvn      r5, #0                   ; 020D60B4 0050e0e3


Sub_020D60B8::
; General logic (not yet identified)
; arm at 0x020D60B8, 0x18 bytes
; calls: Sub_020D60D0, InventoryAddItem
; called from 1 known site(s)
	.arm
	add      r0, r4, r6, lsl #1       ; 020D60B8 860084e0
	ldrsh    r0, [r0, #0x3c]          ; 020D60BC fc03d0e1
	cmp      r0, #0                   ; 020D60C0 000050e3
	blt      Sub_020D60D0             ; 020D60C4 010000ba
	mov      r1, r5                   ; 020D60C8 0510a0e1
	bl       InventoryAddItem         ; 020D60CC d55cffeb


Sub_020D60D0::
; General logic (not yet identified)
; arm at 0x020D60D0, 0x48 bytes
; calls: Sub_020D60B8, Sub_020AEA40, SaveDigimonFindSlot, SaveDigimonGet, Sub_020D5F04
; called from 1 known site(s)
	.arm
	add      r0, r6, #1               ; 020D60D0 010086e2
	lsl      r0, r0, #0x10            ; 020D60D4 0008a0e1
	asr      r6, r0, #0x10            ; 020D60D8 4068a0e1
	cmp      r6, #0x10                ; 020D60DC 100056e3
	blt      Sub_020D60B8             ; 020D60E0 f4ffffba
	ldr      r0, [r4, #0x9c]          ; 020D60E4 9c0094e5
	cmn      r0, #1                   ; 020D60E8 010070e3
	beq      .loc_020D610C            ; 020D60EC 0600000a
	ldrh     r1, [r4, #0xaa]          ; 020D60F0 ba1ad4e1
	bl       Sub_020AEA40             ; 020D60F4 5162ffeb
	bl       SaveDigimonFindSlot      ; 020D60F8 405fffeb
	bl       SaveDigimonGet           ; 020D60FC 585fffeb
	ldr      r1, [r0, #0x24]          ; 020D6100 241090e5
	bic      r1, r1, #2               ; 020D6104 0210c1e3
	str      r1, [r0, #0x24]          ; 020D6108 241080e5
.loc_020D610C:
	bl       Sub_020D5F04             ; 020D610C 7cffffeb
	mov      r0, #1                   ; 020D6110 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020D6114 7080bde8


Sub_020D6118::
; General logic (not yet identified)
; arm at 0x020D6118, 0x34 bytes
; calls: Sub_020D5EC8, Sub_020D5F58, EventFlagTest, Sub_020D5F04
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D6118 38402de9
	mov      r5, r0                   ; 020D611C 0050a0e1
	mov      r4, #0                   ; 020D6120 0040a0e3
	bl       Sub_020D5EC8             ; 020D6124 67ffffeb
	mov      r0, r5                   ; 020D6128 0500a0e1
	bl       Sub_020D5F58             ; 020D612C 89ffffeb
	ldr      r0, [r0, #0x38]          ; 020D6130 380090e5
	bl       EventFlagTest            ; 020D6134 e85bffeb
	cmp      r0, #0                   ; 020D6138 000050e3
	movne    r4, #1                   ; 020D613C 0140a013
	bl       Sub_020D5F04             ; 020D6140 6fffffeb
	mov      r0, r4                   ; 020D6144 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020D6148 3880bde8


ScriptSub_020D614C::
; General logic (not yet identified)
; arm at 0x020D614C, 0x24 bytes
; calls: Sub_020D5EC8, Sub_020D5F58, EventFlagClear
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D614C 38402de9
	mov      r4, r0                   ; 020D6150 0040a0e1
	bl       Sub_020D5EC8             ; 020D6154 5bffffeb
	mov      r0, r4                   ; 020D6158 0400a0e1
	bl       Sub_020D5F58             ; 020D615C 7dffffeb
	mov      r4, r0                   ; 020D6160 0040a0e1
	ldr      r0, [r4, #0x30]          ; 020D6164 300094e5
	bl       EventFlagClear           ; 020D6168 cb5bffeb
	mov      r5, #0                   ; 020D616C 0050a0e3


Sub_020D6170::
; General logic (not yet identified)
; arm at 0x020D6170, 0x14 bytes
; calls: Sub_020D6184, EventFlagClear
; called from 1 known site(s)
	.arm
	add      r0, r4, r5, lsl #2       ; 020D6170 050184e0
	ldr      r0, [r0, #0xe8]          ; 020D6174 e80090e5
	cmp      r0, #0                   ; 020D6178 000050e3
	blt      Sub_020D6184             ; 020D617C 000000ba
	bl       EventFlagClear           ; 020D6180 c55bffeb


Sub_020D6184::
; General logic (not yet identified)
; arm at 0x020D6184, 0x18 bytes
; calls: Sub_020D6170
; called from 1 known site(s)
	.arm
	add      r0, r5, #1               ; 020D6184 010085e2
	lsl      r0, r0, #0x10            ; 020D6188 0008a0e1
	asr      r5, r0, #0x10            ; 020D618C 4058a0e1
	cmp      r5, #8                   ; 020D6190 080055e3
	blt      Sub_020D6170             ; 020D6194 f5ffffba
	mov      r5, #0                   ; 020D6198 0050a0e3


Sub_020D619C::
; General logic (not yet identified)
; arm at 0x020D619C, 0x14 bytes
; calls: Sub_020D61B0, EventFlagClear
; called from 1 known site(s)
	.arm
	add      r0, r4, r5, lsl #2       ; 020D619C 050184e0
	ldr      r0, [r0, #0x5c]          ; 020D61A0 5c0090e5
	cmp      r0, #0                   ; 020D61A4 000050e3
	blt      Sub_020D61B0             ; 020D61A8 000000ba
	bl       EventFlagClear           ; 020D61AC ba5bffeb


Sub_020D61B0::
; General logic (not yet identified)
; arm at 0x020D61B0, 0x4C bytes
; calls: Sub_020D619C, EventFlagSet, Sub_020AEA40, SaveDigimonFindSlot, SaveDigimonGet, Sub_020D5F04
; called from 1 known site(s)
	.arm
	add      r0, r5, #1               ; 020D61B0 010085e2
	lsl      r0, r0, #0x10            ; 020D61B4 0008a0e1
	asr      r5, r0, #0x10            ; 020D61B8 4058a0e1
	cmp      r5, #0x10                ; 020D61BC 100055e3
	blt      Sub_020D619C             ; 020D61C0 f5ffffba
	ldr      r0, [r4, #0x38]          ; 020D61C4 380094e5
	bl       EventFlagSet             ; 020D61C8 a35bffeb
	ldr      r0, [r4, #0x9c]          ; 020D61CC 9c0094e5
	cmn      r0, #1                   ; 020D61D0 010070e3
	beq      .loc_020D61F4            ; 020D61D4 0600000a
	ldrh     r1, [r4, #0xaa]          ; 020D61D8 ba1ad4e1
	bl       Sub_020AEA40             ; 020D61DC 1762ffeb
	bl       SaveDigimonFindSlot      ; 020D61E0 065fffeb
	bl       SaveDigimonGet           ; 020D61E4 1e5fffeb
	ldr      r1, [r0, #0x24]          ; 020D61E8 241090e5
	bic      r1, r1, #2               ; 020D61EC 0210c1e3
	str      r1, [r0, #0x24]          ; 020D61F0 241080e5
.loc_020D61F4:
	bl       Sub_020D5F04             ; 020D61F4 42ffffeb
	pop      {r3, r4, r5, pc}         ; 020D61F8 3880bde8


Sub_020D61FC::
; General logic (not yet identified)
; arm at 0x020D61FC, 0x10 bytes
; calls: Sub_020D5EC8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D61FC 38402de9
	bl       Sub_020D5EC8             ; 020D6200 30ffffeb
	mov      r5, #0                   ; 020D6204 0050a0e3
	mov      r4, r5                   ; 020D6208 0540a0e1


Sub_020D620C::
; General logic (not yet identified)
; arm at 0x020D620C, 0x40 bytes
; calls: Sub_020D5F58, EventFlagTest, Sub_020D620C, Sub_020D5F04
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020D620C 0400a0e1
	bl       Sub_020D5F58             ; 020D6210 50ffffeb
	ldr      r0, [r0, #0x38]          ; 020D6214 380090e5
	bl       EventFlagTest            ; 020D6218 af5bffeb
	cmp      r0, #1                   ; 020D621C 010050e3
	addeq    r0, r5, #1               ; 020D6220 01008502
	lsleq    r0, r0, #0x10            ; 020D6224 0008a001
	asreq    r5, r0, #0x10            ; 020D6228 4058a001
	add      r0, r4, #1               ; 020D622C 010084e2
	lsl      r0, r0, #0x10            ; 020D6230 0008a0e1
	asr      r4, r0, #0x10            ; 020D6234 4048a0e1
	cmp      r4, #0x34                ; 020D6238 340054e3
	blt      Sub_020D620C             ; 020D623C f2ffffba
	bl       Sub_020D5F04             ; 020D6240 2fffffeb
	mov      r0, r5                   ; 020D6244 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020D6248 3880bde8


Sub_020D624C::
; Uses multiply instructions
; arm at 0x020D624C, 0x30 bytes
; calls: Sub_020D61FC
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020D624C 08402de9
	bl       Sub_020D61FC             ; 020D6250 e9ffffeb
	mov      r1, #0x64                ; 020D6254 6410a0e3
	mul      r1, r0, r1               ; 020D6258 900101e0
	ldr      r2, [pc, #0x14]          ; 020D625C 14209fe5
	lsr      r0, r1, #0x1f            ; 020D6260 a10fa0e1
	smull    r1, r3, r2, r1           ; 020D6264 9211c3e0
	add      r3, r0, r3, asr #4       ; 020D6268 433280e0
	lsl      r0, r3, #0x10            ; 020D626C 0308a0e1
	asr      r0, r0, #0x10            ; 020D6270 4008a0e1
	pop      {r3, pc}                 ; 020D6274 0880bde8
	.word    0x4EC4EC4F          ; 020D6278


QuestGiveRewards::
; quest_give_rewards(record): pays a SUBQUEST.PAK record on turn-in: item
; ids/counts at +0x1C/+0x22 via the inventory add (0x020AD428), Bits u32 at
; +0x28 via bits_add, Tamer Points u32 at +0x2C via tamer_points_add.
; arm at 0x020D627C, 0x1C bytes
; calls: Sub_020D5EC8, Sub_020D5F58
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D627C 38402de9
	mov      r4, r0                   ; 020D6280 0040a0e1
	bl       Sub_020D5EC8             ; 020D6284 0fffffeb
	mov      r0, r4                   ; 020D6288 0400a0e1
	bl       Sub_020D5F58             ; 020D628C 31ffffeb
	mov      r4, r0                   ; 020D6290 0040a0e1
	mov      r5, #0                   ; 020D6294 0050a0e3


Sub_020D6298::
; General logic (not yet identified)
; arm at 0x020D6298, 0x18 bytes
; calls: Sub_020D62B0, InventoryAddItem
; called from 1 known site(s)
	.arm
	add      r1, r4, r5, lsl #1       ; 020D6298 851084e0
	ldrsh    r0, [r1, #0x1c]          ; 020D629C fc01d1e1
	cmp      r0, #0                   ; 020D62A0 000050e3
	blt      Sub_020D62B0             ; 020D62A4 010000ba
	ldrsh    r1, [r1, #0x22]          ; 020D62A8 f212d1e1
	bl       InventoryAddItem         ; 020D62AC 5d5cffeb


Sub_020D62B0::
; General logic (not yet identified)
; arm at 0x020D62B0, 0x2C bytes
; calls: Sub_020D6298, BitsAdd, TamerPointsAdd, Sub_020D5F04
; called from 1 known site(s)
	.arm
	add      r0, r5, #1               ; 020D62B0 010085e2
	lsl      r0, r0, #0x10            ; 020D62B4 0008a0e1
	asr      r5, r0, #0x10            ; 020D62B8 4058a0e1
	cmp      r5, #3                   ; 020D62BC 030055e3
	blt      Sub_020D6298             ; 020D62C0 f4ffffba
	ldr      r0, [r4, #0x28]          ; 020D62C4 280094e5
	bl       BitsAdd                  ; 020D62C8 5b5dffeb
	ldr      r0, [r4, #0x2c]          ; 020D62CC 2c0094e5
	bl       TamerPointsAdd           ; 020D62D0 845dffeb
	bl       Sub_020D5F04             ; 020D62D4 0affffeb
	pop      {r3, r4, r5, pc}         ; 020D62D8 3880bde8


Sub_020D62DC::
; General logic (not yet identified)
; arm at 0x020D62DC, 0x48 bytes
; calls: Sub_020D5EC8, Sub_020D5F58, EventFlagTest, Sub_020D5F04
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D62DC 38402de9
	mov      r5, r0                   ; 020D62E0 0050a0e1
	mov      r4, #0                   ; 020D62E4 0040a0e3
	bl       Sub_020D5EC8             ; 020D62E8 f6feffeb
	mov      r0, r5                   ; 020D62EC 0500a0e1
	bl       Sub_020D5F58             ; 020D62F0 18ffffeb
	ldr      r0, [r0, #0xac]          ; 020D62F4 ac0090e5
	sub      r1, r4, #1               ; 020D62F8 011044e2
	cmp      r0, r1                   ; 020D62FC 010050e1
	beq      .loc_020D6314            ; 020D6300 0300000a
	bl       EventFlagTest            ; 020D6304 745bffeb
	cmp      r0, #1                   ; 020D6308 010050e3
	moveq    r4, #1                   ; 020D630C 0140a003
	b        .loc_020D6318            ; 020D6310 000000ea
.loc_020D6314:
	mov      r4, #1                   ; 020D6314 0140a0e3
.loc_020D6318:
	bl       Sub_020D5F04             ; 020D6318 f9feffeb
	mov      r0, r4                   ; 020D631C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020D6320 3880bde8


Sub_020D6324::
; General logic (not yet identified)
; arm at 0x020D6324, 0xB0 bytes
; calls: Sub_020D5EC8, Sub_020D5F58, Sub_020AEA40, SaveDigimonFindSlot, SaveDigimonGet, EventFlagTest, Sub_020D61FC, Sub_020D5F04
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020D6324 70402de9
	mov      r4, r0                   ; 020D6328 0040a0e1
	mov      r6, #1                   ; 020D632C 0160a0e3
	bl       Sub_020D5EC8             ; 020D6330 e4feffeb
	mov      r0, r4                   ; 020D6334 0400a0e1
	bl       Sub_020D5F58             ; 020D6338 06ffffeb
	mov      r5, r0                   ; 020D633C 0050a0e1
	ldr      r0, [r5, #0x9c]          ; 020D6340 9c0095e5
	sub      r1, r6, #2               ; 020D6344 021046e2
	cmp      r0, r1                   ; 020D6348 010050e1
	beq      .loc_020D6388            ; 020D634C 0d00000a
	ldrh     r1, [r5, #0xaa]          ; 020D6350 ba1ad5e1
	bl       Sub_020AEA40             ; 020D6354 b961ffeb
	cmp      r1, #0                   ; 020D6358 000051e3
	mov      r4, #0                   ; 020D635C 0040a0e3
	cmpeq    r0, #0                   ; 020D6360 00005003
	moveq    r6, r4                   ; 020D6364 0460a001
	beq      .loc_020D6388            ; 020D6368 0600000a
	bl       SaveDigimonFindSlot      ; 020D636C a35effeb
	bl       SaveDigimonGet           ; 020D6370 bb5effeb
	cmp      r0, #0                   ; 020D6374 000050e3
	beq      .loc_020D6388            ; 020D6378 0200000a
	ldr      r0, [r0, #0x24]          ; 020D637C 240090e5
	tst      r0, #0xc                 ; 020D6380 0c0010e3
	movne    r6, r4                   ; 020D6384 0460a011
.loc_020D6388:
	ldr      r0, [r5, #0xa0]          ; 020D6388 a00095e5
	cmn      r0, #1                   ; 020D638C 010070e3
	beq      .loc_020D63A0            ; 020D6390 0200000a
	bl       EventFlagTest            ; 020D6394 505bffeb
	cmp      r0, #0                   ; 020D6398 000050e3
	moveq    r6, #0                   ; 020D639C 0060a003
.loc_020D63A0:
	ldr      r0, [r5, #0xa4]          ; 020D63A0 a40095e5
	cmn      r0, #1                   ; 020D63A4 010070e3
	beq      .loc_020D63B8            ; 020D63A8 0200000a
	bl       EventFlagTest            ; 020D63AC 4a5bffeb
	cmp      r0, #0                   ; 020D63B0 000050e3
	moveq    r6, #0                   ; 020D63B4 0060a003
.loc_020D63B8:
	bl       Sub_020D61FC             ; 020D63B8 8fffffeb
	ldrsh    r1, [r5, #0xa8]          ; 020D63BC f81ad5e1
	cmp      r0, r1                   ; 020D63C0 010050e1
	movlt    r6, #0                   ; 020D63C4 0060a0b3
	bl       Sub_020D5F04             ; 020D63C8 cdfeffeb
	mov      r0, r6                   ; 020D63CC 0600a0e1
	pop      {r4, r5, r6, pc}         ; 020D63D0 7080bde8


Sub_020D63D4::
; General logic (not yet identified)
; arm at 0x020D63D4, 0x2C bytes
; calls: Sub_020D5EC8, Sub_020D5F58
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D63D4 f84f2de9
	mov      r4, r0                   ; 020D63D8 0040a0e1
	mov      fp, r1                   ; 020D63DC 01b0a0e1
	mov      r7, #0                   ; 020D63E0 0070a0e3
	bl       Sub_020D5EC8             ; 020D63E4 b7feffeb
	mov      r0, r4                   ; 020D63E8 0400a0e1
	bl       Sub_020D5F58             ; 020D63EC d9feffeb
	mov      r6, r0                   ; 020D63F0 0060a0e1
	mov      r8, r7                   ; 020D63F4 0780a0e1
	mov      r4, r7                   ; 020D63F8 0740a0e1
	mov      r5, #1                   ; 020D63FC 0150a0e3


Sub_020D6400::
; General logic (not yet identified)
; arm at 0x020D6400, 0x40 bytes
; calls: Sub_020D6460, Sub_020D6440, EventFlagTest
; called from 1 known site(s)
	.arm
	add      r0, r6, r8               ; 020D6400 080086e0
	ldrsb    sl, [r0, #0xc0]          ; 020D6404 d0acd0e1
	cmp      sl, #0                   ; 020D6408 00005ae3
	blt      Sub_020D6460             ; 020D640C 130000ba
	mov      sb, r5                   ; 020D6410 0590a0e1
.loc_020D6414:
	add      r1, r6, r8               ; 020D6414 081086e0
	ldrsb    r0, [r1, #0xc0]          ; 020D6418 d00cd1e1
	cmp      sl, r0                   ; 020D641C 00005ae1
	bne      .loc_020D6450            ; 020D6420 0a00001a
	add      r0, r6, r8, lsl #2       ; 020D6424 080186e0
	ldr      r0, [r0, #0xe8]          ; 020D6428 e80090e5
	cmp      r0, #0                   ; 020D642C 000050e3
	blt      Sub_020D6440             ; 020D6430 020000ba
	bl       EventFlagTest            ; 020D6434 285bffeb
	cmp      r0, #0                   ; 020D6438 000050e3
	moveq    sb, r4                   ; 020D643C 0490a001


Sub_020D6440::
; General logic (not yet identified)
; arm at 0x020D6440, 0x20 bytes
; calls: Sub_020D6400
; called from 1 known site(s)
	.arm
	add      r0, r8, #1               ; 020D6440 010088e2
	lsl      r0, r0, #0x10            ; 020D6444 0008a0e1
	asr      r8, r0, #0x10            ; 020D6448 4088a0e1
	b        .loc_020D6414            ; 020D644C f0ffffea
.loc_020D6450:
	cmp      sb, #0                   ; 020D6450 000059e3
	ldrsbne  r7, [r1, #0xbf]          ; 020D6454 df7bd111
	cmp      r8, #8                   ; 020D6458 080058e3
	blt      Sub_020D6400             ; 020D645C e7ffffba


Sub_020D6460::
; General logic (not yet identified)
; arm at 0x020D6460, 0x18 bytes
; calls: Sub_020D5F04
; called from 1 known site(s)
	.arm
	cmp      fp, #0                   ; 020D6460 00005be3
	ldrsbne  r0, [r6, #0x1b]          ; 020D6464 db01d611
	strhne   r0, [fp]                 ; 020D6468 b000cb11
	bl       Sub_020D5F04             ; 020D646C a4feffeb
	mov      r0, r7                   ; 020D6470 0700a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D6474 f88fbde8


Sub_020D6478::
; General logic (not yet identified)
; arm at 0x020D6478, 0x68 bytes
; calls: Sub_020D5EC8, Sub_020D5F58, Sub_020AEA40, SaveDigimonFindSlot, SaveDigimonGet, Sub_020D5F04
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D6478 38402de9
	mov      r5, r0                   ; 020D647C 0050a0e1
	mov      r4, #0                   ; 020D6480 0040a0e3
	bl       Sub_020D5EC8             ; 020D6484 8ffeffeb
	mov      r0, r5                   ; 020D6488 0500a0e1
	bl       Sub_020D5F58             ; 020D648C b1feffeb
	mov      r2, r0                   ; 020D6490 0020a0e1
	ldr      r0, [r2, #0x9c]          ; 020D6494 9c0092e5
	sub      r1, r4, #1               ; 020D6498 011044e2
	cmp      r0, r1                   ; 020D649C 010050e1
	beq      .loc_020D64D0            ; 020D64A0 0a00000a
	ldrh     r1, [r2, #0xaa]          ; 020D64A4 ba1ad2e1
	bl       Sub_020AEA40             ; 020D64A8 6461ffeb
	cmp      r1, r4                   ; 020D64AC 040051e1
	cmpeq    r0, r4                   ; 020D64B0 04005001
	beq      .loc_020D64D4            ; 020D64B4 0600000a
	bl       SaveDigimonFindSlot      ; 020D64B8 505effeb
	bl       SaveDigimonGet           ; 020D64BC 685effeb
	ldr      r0, [r0, #0x24]          ; 020D64C0 240090e5
	tst      r0, #0x10                ; 020D64C4 100010e3
	moveq    r4, #1                   ; 020D64C8 0140a003
	b        .loc_020D64D4            ; 020D64CC 000000ea
.loc_020D64D0:
	mov      r4, #1                   ; 020D64D0 0140a0e3
.loc_020D64D4:
	bl       Sub_020D5F04             ; 020D64D4 8afeffeb
	mov      r0, r4                   ; 020D64D8 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020D64DC 3880bde8


Sub_020D64E0::
; General logic (not yet identified)
; arm at 0x020D64E0, 0x78 bytes
; calls: Sub_020DC3F8, Sub_020C7E50, Sub_020DC454, Sub_020B802C, ResourceRefAcquire
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020D64E0 f0472de9
	sub      sp, sp, #8               ; 020D64E4 08d04de2
	mov      r4, #0                   ; 020D64E8 0040a0e3
	mov      r8, r0                   ; 020D64EC 0080a0e1
	mov      r0, r4                   ; 020D64F0 0400a0e1
	bl       Sub_020DC3F8             ; 020D64F4 bf1700eb
	mov      r5, #1                   ; 020D64F8 0150a0e3
	mov      r1, r0                   ; 020D64FC 0010a0e1
	mov      r0, r8                   ; 020D6500 0800a0e1
	mov      r2, r5                   ; 020D6504 0520a0e1
	bl       Sub_020C7E50             ; 020D6508 50c6ffeb
	mov      r0, r4                   ; 020D650C 0400a0e1
	bl       Sub_020DC454             ; 020D6510 cf1700eb
	sub      r1, r5, #2               ; 020D6514 021045e2
	str      r1, [sp]                 ; 020D6518 00108de5
	str      r1, [sp, #4]             ; 020D651C 04108de5
	ldr      r1, [r8, #0x20]          ; 020D6520 201098e5
	ldr      r2, [r8, #0x24]          ; 020D6524 242098e5
	lsl      r1, r1, #0x10            ; 020D6528 0118a0e1
	asr      r1, r1, #0x10            ; 020D652C 4118a0e1
	lsl      r2, r2, #0x10            ; 020D6530 0228a0e1
	asr      r2, r2, #0x10            ; 020D6534 4228a0e1
	ldr      r3, [r8, #0x28]          ; 020D6538 283098e5
	lsl      r3, r3, #0x10            ; 020D653C 0338a0e1
	asr      r3, r3, #0x10            ; 020D6540 4338a0e1
	bl       Sub_020B802C             ; 020D6544 b886ffeb
	mov      r0, #3                   ; 020D6548 0300a0e3
	bl       ResourceRefAcquire       ; 020D654C f6c9feeb
	mov      r0, r4                   ; 020D6550 0400a0e1
	bl       ResourceRefAcquire       ; 020D6554 f4c9feeb


Sub_020D6558::
; General logic (not yet identified)
; arm at 0x020D6558, 0x104 bytes
; calls: Thunk_020DC444, Sub_020B8320, Sub_020892D0, Sub_020D6558, Sub_020C83D8, UiObjSlotsResetOrFree, Thunk_020DC40C, Sub_020C6D20 ...
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020D6558 0400a0e1
	bl       Thunk_020DC444           ; 020D655C b81700eb
	ldr      r2, [r8, #0x28]          ; 020D6560 282098e5
	mov      r1, r0                   ; 020D6564 0010a0e1
	lsl      r0, r2, #0x10            ; 020D6568 0208a0e1
	asr      r0, r0, #0x10            ; 020D656C 4008a0e1
	str      r0, [sp]                 ; 020D6570 00008de5
	ldr      r0, [r8, #0x24]          ; 020D6574 240098e5
	ldr      r5, [r8, #0x8c]          ; 020D6578 8c5098e5
	ldr      r2, [r8, #0x20]          ; 020D657C 202098e5
	sub      r0, r0, #1               ; 020D6580 010040e2
	lsl      r2, r2, #0x10            ; 020D6584 0228a0e1
	lsl      r3, r0, #0x10            ; 020D6588 0038a0e1
	ldr      r0, [r5, r4, lsl #2]     ; 020D658C 040195e7
	asr      r2, r2, #0x10            ; 020D6590 4228a0e1
	asr      r3, r3, #0x10            ; 020D6594 4338a0e1
	bl       Sub_020B8320             ; 020D6598 6087ffeb
	ldr      r0, [r8, #0x8c]          ; 020D659C 8c0098e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D65A0 040190e7
	bl       Sub_020892D0             ; 020D65A4 49cbfeeb
	add      r0, r4, #1               ; 020D65A8 010084e2
	lsl      r0, r0, #0x10            ; 020D65AC 0008a0e1
	asr      r4, r0, #0x10            ; 020D65B0 4048a0e1
	cmp      r4, #7                   ; 020D65B4 070054e3
	blt      Sub_020D6558             ; 020D65B8 e6ffffba
	mov      r0, r8                   ; 020D65BC 0800a0e1
	mov      r1, #3                   ; 020D65C0 0310a0e3
	mov      r2, #8                   ; 020D65C4 0820a0e3
	bl       Sub_020C83D8             ; 020D65C8 82c7ffeb
	mov      r7, #0                   ; 020D65CC 0070a0e3
	mov      r0, r8                   ; 020D65D0 0800a0e1
	mov      r1, r7                   ; 020D65D4 0710a0e1
	bl       UiObjSlotsResetOrFree    ; 020D65D8 5bc1ffeb
	mov      r0, r7                   ; 020D65DC 0700a0e1
	bl       Thunk_020DC40C           ; 020D65E0 891700eb
	mov      r1, r0                   ; 020D65E4 0010a0e1
	mov      r0, r8                   ; 020D65E8 0800a0e1
	mov      r5, #2                   ; 020D65EC 0250a0e3
	mov      r2, r5                   ; 020D65F0 0520a0e1
	bl       Sub_020C6D20             ; 020D65F4 c9c1ffeb
	mov      r0, r8                   ; 020D65F8 0800a0e1
	mov      r4, #1                   ; 020D65FC 0140a0e3
	mov      r1, r4                   ; 020D6600 0410a0e1
	bl       UiMsgSlotLoad            ; 020D6604 b4c6ffeb
	mov      r0, r5                   ; 020D6608 0500a0e1
	bl       Sub_020DC41C             ; 020D660C 821700eb
	mov      r2, r0                   ; 020D6610 0020a0e1
	mov      r0, r8                   ; 020D6614 0800a0e1
	mov      r1, r4                   ; 020D6618 0410a0e1
	bl       UiMsgSlotGetString       ; 020D661C c8c6ffeb
	sub      r6, r4, #2               ; 020D6620 026044e2
	ldr      r2, [r8, #0x8c]          ; 020D6624 8c2098e5
	mov      r1, r7                   ; 020D6628 0710a0e1
	ldr      r4, [r2, #4]             ; 020D662C 044092e5
	mov      r2, r7                   ; 020D6630 0720a0e1
	str      r6, [sp]                 ; 020D6634 00608de5
	str      r0, [sp, #4]             ; 020D6638 04008de5
	mov      r0, r4                   ; 020D663C 0400a0e1
	mov      r3, r7                   ; 020D6640 0730a0e1
	bl       Sub_0208927C             ; 020D6644 0ccbfeeb
	mov      r0, r4                   ; 020D6648 0400a0e1
	bl       Sub_020892A4             ; 020D664C 14cbfeeb
	mov      r5, #1                   ; 020D6650 0150a0e3
	mov      r4, r7                   ; 020D6654 0740a0e1
	mov      sb, #0x38                ; 020D6658 3890a0e3


Sub_020D665C::
; Uses multiply instructions
; arm at 0x020D665C, 0x94 bytes
; calls: Sub_020DC41C, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020D665C, MsgAllocSlot, MsgSetupPack4, Sub_020D679C
; called from 1 known site(s)
	.arm
	add      r0, r7, #2               ; 020D665C 020087e2
	lsl      r0, r0, #1               ; 020D6660 8000a0e1
	bl       Sub_020DC41C             ; 020D6664 6c1700eb
	mov      r2, r0                   ; 020D6668 0020a0e1
	mov      r0, r8                   ; 020D666C 0800a0e1
	mov      r1, r5                   ; 020D6670 0510a0e1
	bl       UiMsgSlotGetString       ; 020D6674 b2c6ffeb
	ldr      r2, [r8, #0x8c]          ; 020D6678 8c2098e5
	mul      r1, r7, sb               ; 020D667C 970901e0
	ldr      sl, [r2, #0xc]           ; 020D6680 0ca092e5
	mov      r2, r4                   ; 020D6684 0420a0e1
	str      r6, [sp]                 ; 020D6688 00608de5
	str      r0, [sp, #4]             ; 020D668C 04008de5
	mov      r0, sl                   ; 020D6690 0a00a0e1
	mov      r3, r4                   ; 020D6694 0430a0e1
	bl       Sub_0208927C             ; 020D6698 f7cafeeb
	mov      r0, sl                   ; 020D669C 0a00a0e1
	bl       Sub_020892A4             ; 020D66A0 ffcafeeb
	add      r0, r7, #1               ; 020D66A4 010087e2
	lsl      r0, r0, #0x10            ; 020D66A8 0008a0e1
	asr      r7, r0, #0x10            ; 020D66AC 4078a0e1
	cmp      r7, #2                   ; 020D66B0 020057e3
	blt      Sub_020D665C             ; 020D66B4 e8ffffba
	bl       MsgAllocSlot             ; 020D66B8 c23cffeb
	ldr      r2, [r8, #0x8c]          ; 020D66BC 8c2098e5
	mov      r1, r4                   ; 020D66C0 0410a0e1
	str      r0, [r2, #0x18c]         ; 020D66C4 8c0182e5
	ldr      r0, [r8, #0x8c]          ; 020D66C8 8c0098e5
	ldr      r0, [r0, #0x18c]         ; 020D66CC 8c0190e5
	bl       MsgSetupPack4            ; 020D66D0 9fbf00eb
	mov      r0, r8                   ; 020D66D4 0800a0e1
	mov      r1, r4                   ; 020D66D8 0410a0e1
	mov      r2, r4                   ; 020D66DC 0420a0e1
	bl       Sub_020D679C             ; 020D66E0 2d0000eb
	add      sp, sp, #8               ; 020D66E4 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D66E8 f087bde8
	.word    0xE12FFF1E          ; 020D66EC


Sub_020D66F0::
; General logic (not yet identified)
; arm at 0x020D66F0, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D66F0 38402de9
	bl       TaskGetCurrent           ; 020D66F4 918afeeb
	mov      r5, r0                   ; 020D66F8 0050a0e1
	mov      r4, #0                   ; 020D66FC 0040a0e3


Sub_020D6700::
; General logic (not yet identified)
; arm at 0x020D6700, 0x6C bytes
; calls: Sub_020B8308, Sub_020D6700, ResourceRefRelease, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree, MsgFreeSlot_021065F0
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020D6700 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D6704 040190e7
	bl       Sub_020B8308             ; 020D6708 fe86ffeb
	add      r0, r4, #1               ; 020D670C 010084e2
	lsl      r0, r0, #0x10            ; 020D6710 0008a0e1
	asr      r4, r0, #0x10            ; 020D6714 4048a0e1
	cmp      r4, #7                   ; 020D6718 070054e3
	blt      Sub_020D6700             ; 020D671C f7ffffba
	mov      r0, #3                   ; 020D6720 0300a0e3
	bl       ResourceRefRelease       ; 020D6724 9ec9feeb
	mov      r0, #0                   ; 020D6728 0000a0e3
	bl       ResourceRefRelease       ; 020D672C 9cc9feeb
	mov      r4, #1                   ; 020D6730 0140a0e3
	mov      r0, r5                   ; 020D6734 0500a0e1
	mov      r1, r4                   ; 020D6738 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D673C 02c1ffeb
	mov      r0, r5                   ; 020D6740 0500a0e1
	mov      r1, r4                   ; 020D6744 0410a0e1
	bl       Sub_020C7EFC             ; 020D6748 ebc5ffeb
	mov      r0, r5                   ; 020D674C 0500a0e1
	mov      r1, r4                   ; 020D6750 0410a0e1
	bl       UiMsgSlotFree            ; 020D6754 74c6ffeb
	ldr      r0, [r5, #0x8c]          ; 020D6758 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020D675C 8c0190e5
	bl       MsgFreeSlot_021065F0     ; 020D6760 a2bf00eb
	pop      {r3, r4, r5, pc}         ; 020D6764 3880bde8
	.word    0xE92D000F          ; 020D6768


Sub_020D676C::
; General logic (not yet identified)
; arm at 0x020D676C, 0x30 bytes
; calls: Sub_020D679C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D676C 08402de9
	ldr      r1, [sp, #0xc]           ; 020D6770 0c109de5
	cmp      r1, #9                   ; 020D6774 090051e3
	popne    {r3, lr}                 ; 020D6778 0840bd18
	addne    sp, sp, #0x10            ; 020D677C 10d08d12
	bxne     lr                       ; 020D6780 1eff2f11
	ldrsh    r1, [sp, #0x14]          ; 020D6784 f411dde1
	ldrsh    r2, [sp, #0x16]          ; 020D6788 f621dde1
	bl       Sub_020D679C             ; 020D678C 020000eb
	pop      {r3, lr}                 ; 020D6790 0840bde8
	add      sp, sp, #0x10            ; 020D6794 10d08de2
	bx       lr                       ; 020D6798 1eff2fe1


Sub_020D679C::
; Leaf function (calls nothing)
; arm at 0x020D679C, 0x24 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D679C f84f2de9
	sub      sp, sp, #0x10            ; 020D67A0 10d04de2
	str      r1, [sp, #8]             ; 020D67A4 08108de5
	mov      r4, #0                   ; 020D67A8 0040a0e3
	; ptr 0x0215AE70
	ldr      r6, [pc, #0x400]         ; 020D67AC 00649fe5
	mov      sl, r0                   ; 020D67B0 00a0a0e1
	str      r2, [sp, #0xc]           ; 020D67B4 0c208de5
	mov      r7, r4                   ; 020D67B8 0470a0e1
	mvn      r5, #0                   ; 020D67BC 0050e0e3


Sub_020D67C0::
; General logic (not yet identified)
; arm at 0x020D67C0, 0x240 bytes
; calls: Sub_020892D0, Sub_0208927C, Sub_020892A4, Sub_020D67C0, ObjFlagsSet, Sub_020AE7F8, SpeciesGetInfo, Sub_020D747C ...
; called from 1 known site(s)
	.arm
	cmp      r7, #1                   ; 020D67C0 010057e3
	cmpne    r7, #3                   ; 020D67C4 03005713
	beq      .loc_020D6800            ; 020D67C8 0c00000a
	ldr      r0, [sl, #0x8c]          ; 020D67CC 8c009ae5
	ldr      r0, [r0, r7, lsl #2]     ; 020D67D0 070190e7
	bl       Sub_020892D0             ; 020D67D4 bdcafeeb
	ldr      r0, [sl, #0x8c]          ; 020D67D8 8c009ae5
	mov      r1, r4                   ; 020D67DC 0410a0e1
	ldr      r8, [r0, r7, lsl #2]     ; 020D67E0 078190e7
	mov      r2, r4                   ; 020D67E4 0420a0e1
	mov      r0, r8                   ; 020D67E8 0800a0e1
	mov      r3, r4                   ; 020D67EC 0430a0e1
	stm      sp, {r5, r6}             ; 020D67F0 60008de8
	bl       Sub_0208927C             ; 020D67F4 a0cafeeb
	mov      r0, r8                   ; 020D67F8 0800a0e1
	bl       Sub_020892A4             ; 020D67FC a8cafeeb
.loc_020D6800:
	add      r0, r7, #1               ; 020D6800 010087e2
	lsl      r0, r0, #0x10            ; 020D6804 0008a0e1
	asr      r7, r0, #0x10            ; 020D6808 4078a0e1
	cmp      r7, #7                   ; 020D680C 070057e3
	blt      Sub_020D67C0             ; 020D6810 eaffffba
	ldr      r0, [sl, #0x8c]          ; 020D6814 8c009ae5
	mov      r4, #2                   ; 020D6818 0240a0e3
	ldr      r0, [r0, #0x28]          ; 020D681C 280090e5
	mov      r1, r4                   ; 020D6820 0410a0e1
	bl       ObjFlagsSet              ; 020D6824 16bafeeb
	ldr      r0, [sp, #8]             ; 020D6828 08009de5
	sub      r1, r4, #3               ; 020D682C 031044e2
	cmp      r0, r1                   ; 020D6830 010050e1
	addeq    sp, sp, #0x10            ; 020D6834 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D6838 f88fbd08
	bl       Sub_020AE7F8             ; 020D683C ed5fffeb
	mov      r7, r0                   ; 020D6840 0070a0e1
	ldr      r0, [sp, #8]             ; 020D6844 08009de5
	bl       SpeciesGetInfo           ; 020D6848 e257ffeb
	movs     r8, r0                   ; 020D684C 0080b0e1
	addeq    sp, sp, #0x10            ; 020D6850 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D6854 f88fbd08
	ldr      r0, [sp, #8]             ; 020D6858 08009de5
	bl       Sub_020D747C             ; 020D685C 060300eb
	ldr      r1, [r8, #4]             ; 020D6860 041098e5
	mov      fp, r0                   ; 020D6864 00b0a0e1
	cmp      r1, #0                   ; 020D6868 000051e3
	beq      .loc_020D6958            ; 020D686C 3900000a
	ldr      r0, [sp, #0xc]           ; 020D6870 0c009de5
	cmp      r0, #1                   ; 020D6874 010050e3
	bne      .loc_020D6904            ; 020D6878 2100001a
	ldrsh    r0, [r1, #0xe]           ; 020D687C fe00d1e1
	sub      r1, r4, #3               ; 020D6880 031044e2
	cmp      r0, r1                   ; 020D6884 010050e1
	beq      .loc_020D68C0            ; 020D6888 0c00000a
	bl       MsgGetStringBank7        ; 020D688C f8be00eb
	ldr      r2, [sl, #0x8c]          ; 020D6890 8c209ae5
	mov      r1, #0                   ; 020D6894 0010a0e3
	ldr      r5, [r2, #0x18]          ; 020D6898 185092e5
	sub      r2, r4, #3               ; 020D689C 032044e2
	str      r2, [sp]                 ; 020D68A0 00208de5
	str      r0, [sp, #4]             ; 020D68A4 04008de5
	mov      r0, r5                   ; 020D68A8 0500a0e1
	mov      r2, r1                   ; 020D68AC 0120a0e1
	mov      r3, r1                   ; 020D68B0 0130a0e1
	bl       Sub_0208927C             ; 020D68B4 70cafeeb
	mov      r0, r5                   ; 020D68B8 0500a0e1
	bl       Sub_020892A4             ; 020D68BC 78cafeeb
.loc_020D68C0:
	ldr      r0, [r8]                 ; 020D68C0 000098e5
	mvn      r4, #0                   ; 020D68C4 0040e0e3
	ldr      r0, [r0, #0x34]          ; 020D68C8 340090e5
	ldrsh    r1, [r0, #6]             ; 020D68CC f610d0e1
	cmp      r1, r4                   ; 020D68D0 040051e1
	beq      .loc_020D6958            ; 020D68D4 1f00000a
	ldr      r0, [sl, #0x8c]          ; 020D68D8 8c009ae5
	ldr      r0, [r0, #0x18c]         ; 020D68DC 8c0190e5
	bl       Format_0210659C          ; 020D68E0 2dbf00eb
	ldr      r2, [sl, #0x8c]          ; 020D68E4 8c209ae5
	mov      r1, #0                   ; 020D68E8 0010a0e3
	ldr      r5, [r2]                 ; 020D68EC 005092e5
	mov      r2, r1                   ; 020D68F0 0120a0e1
	str      r4, [sp]                 ; 020D68F4 00408de5
	str      r0, [sp, #4]             ; 020D68F8 04008de5
	mov      r0, r5                   ; 020D68FC 0500a0e1
	b        .loc_020D6948            ; 020D6900 100000ea
.loc_020D6904:
	ldr      r1, [r8]                 ; 020D6904 001098e5
	sub      r0, r4, #3               ; 020D6908 030044e2
	ldr      r1, [r1, #0x34]          ; 020D690C 341091e5
	ldrsh    r1, [r1, #4]             ; 020D6910 f410d1e1
	cmp      r1, r0                   ; 020D6914 000051e1
	beq      .loc_020D6958            ; 020D6918 0e00000a
	ldr      r0, [sl, #0x8c]          ; 020D691C 8c009ae5
	ldr      r0, [r0, #0x18c]         ; 020D6920 8c0190e5
	bl       Format_0210659C          ; 020D6924 1cbf00eb
	ldr      r2, [sl, #0x8c]          ; 020D6928 8c209ae5
	mov      r1, #0                   ; 020D692C 0010a0e3
	ldr      r5, [r2]                 ; 020D6930 005092e5
	sub      r2, r4, #3               ; 020D6934 032044e2
	str      r2, [sp]                 ; 020D6938 00208de5
	str      r0, [sp, #4]             ; 020D693C 04008de5
	mov      r0, r5                   ; 020D6940 0500a0e1
	mov      r2, r1                   ; 020D6944 0120a0e1
.loc_020D6948:
	mov      r3, r1                   ; 020D6948 0130a0e1
	bl       Sub_0208927C             ; 020D694C 4acafeeb
	mov      r0, r5                   ; 020D6950 0500a0e1
	bl       Sub_020892A4             ; 020D6954 52cafeeb
.loc_020D6958:
	ldr      r0, [sp, #0xc]           ; 020D6958 0c009de5
	cmp      r0, #1                   ; 020D695C 010050e3
	bne      Sub_020D6A44             ; 020D6960 3700001a
	cmp      fp, #0                   ; 020D6964 00005be3
	mov      sb, #0                   ; 020D6968 0090a0e3
	ble      Sub_020D6A44             ; 020D696C 340000da
.loc_020D6970:
	ldrb     r0, [r7]                 ; 020D6970 0000d7e5
	mov      r4, #1                   ; 020D6974 0140a0e3
	tst      r0, r4, lsl sb           ; 020D6978 140910e1
	beq      .loc_020D69EC            ; 020D697C 1a00000a
	ldr      r0, [r8]                 ; 020D6980 000098e5
	ldr      r0, [r0, #0x34]          ; 020D6984 340090e5
	cmp      r0, #0                   ; 020D6988 000050e3
	addne    r0, r0, sb, lsl #2       ; 020D698C 09018010
	ldrshne  r0, [r0, #0x12]          ; 020D6990 f201d011
	subne    r1, r4, #2               ; 020D6994 02104412
	cmpne    r0, r1                   ; 020D6998 01005011
	beq      .loc_020D6A30            ; 020D699C 2300000a
	bl       SpeciesGetInfo           ; 020D69A0 8c57ffeb
	cmp      r0, #0                   ; 020D69A4 000050e3
	beq      .loc_020D6A30            ; 020D69A8 2000000a
	ldr      r0, [r0, #4]             ; 020D69AC 040090e5
	ldrsh    r0, [r0, #0xe]           ; 020D69B0 fe00d0e1
	bl       MsgGetStringBank7        ; 020D69B4 aebe00eb
	ldr      r1, [sl, #0x8c]          ; 020D69B8 8c109ae5
	sub      r2, r4, #2               ; 020D69BC 022044e2
	ldr      r4, [r1, #8]             ; 020D69C0 084091e5
	mov      r1, #0                   ; 020D69C4 0010a0e3
	str      r2, [sp]                 ; 020D69C8 00208de5
	str      r0, [sp, #4]             ; 020D69CC 04008de5
	mov      r0, r4                   ; 020D69D0 0400a0e1
	lsl      r2, sb, #4               ; 020D69D4 0922a0e1
	mov      r3, r1                   ; 020D69D8 0130a0e1
	bl       Sub_0208927C             ; 020D69DC 26cafeeb
	mov      r0, r4                   ; 020D69E0 0400a0e1
	bl       Sub_020892A4             ; 020D69E4 2ecafeeb
	b        .loc_020D6A30            ; 020D69E8 100000ea
.loc_020D69EC:
	lsl      r0, sb, #4               ; 020D69EC 0902a0e1
	lsl      r0, r0, #0x10            ; 020D69F0 0008a0e1
	mov      r6, #0                   ; 020D69F4 0060a0e3
	asr      r4, r0, #0x10            ; 020D69F8 4048a0e1
	mov      r5, #0x10                ; 020D69FC 1050a0e3


Sub_020D6A00::
; General logic (not yet identified)
; arm at 0x020D6A00, 0x44 bytes
; calls: Sub_020B8868, Sub_020D6A00
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x8c]          ; 020D6A00 8c009ae5
	lsl      r2, r6, #0x13            ; 020D6A04 8629a0e1
	ldr      r0, [r0, #8]             ; 020D6A08 080090e5
	mov      r1, r5                   ; 020D6A0C 0510a0e1
	mov      r3, r4                   ; 020D6A10 0430a0e1
	asr      r2, r2, #0x10            ; 020D6A14 4228a0e1
	bl       Sub_020B8868             ; 020D6A18 9287ffeb
	add      r0, r6, #1               ; 020D6A1C 010086e2
	lsl      r0, r0, #0x10            ; 020D6A20 0008a0e1
	asr      r6, r0, #0x10            ; 020D6A24 4068a0e1
	cmp      r6, #8                   ; 020D6A28 080056e3
	blt      Sub_020D6A00             ; 020D6A2C f3ffffba
.loc_020D6A30:
	add      r0, sb, #1               ; 020D6A30 010089e2
	lsl      r0, r0, #0x10            ; 020D6A34 0008a0e1
	cmp      fp, r0, asr #16          ; 020D6A38 40085be1
	asr      sb, r0, #0x10            ; 020D6A3C 4098a0e1
	bgt      .loc_020D6970            ; 020D6A40 caffffca


Sub_020D6A44::
; Uses multiply instructions
; arm at 0x020D6A44, 0x178 bytes
; calls: Sub_020DC41C, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020B8530, Sub_020B8598, Sub_020D6BBC, ObjFlagsSet ...
; called from 1 known site(s)
	.arm
	mov      r5, #8                   ; 020D6A44 0850a0e3
	mov      r0, r5                   ; 020D6A48 0500a0e1
	bl       Sub_020DC41C             ; 020D6A4C 721600eb
	mov      r4, #1                   ; 020D6A50 0140a0e3
	mov      r2, r0                   ; 020D6A54 0020a0e1
	mov      r0, sl                   ; 020D6A58 0a00a0e1
	mov      r1, r4                   ; 020D6A5C 0410a0e1
	bl       UiMsgSlotGetString       ; 020D6A60 b7c5ffeb
	ldr      r3, [sl, #0x8c]          ; 020D6A64 8c309ae5
	sub      r2, r4, #2               ; 020D6A68 022044e2
	ldr      r6, [r3, #0x14]          ; 020D6A6C 146093e5
	mov      r4, #0                   ; 020D6A70 0040a0e3
	str      r2, [sp]                 ; 020D6A74 00208de5
	str      r0, [sp, #4]             ; 020D6A78 04008de5
	mov      r1, #4                   ; 020D6A7C 0410a0e3
	mov      r0, r6                   ; 020D6A80 0600a0e1
	mov      r2, r4                   ; 020D6A84 0420a0e1
	mov      r3, r4                   ; 020D6A88 0430a0e1
	bl       Sub_0208927C             ; 020D6A8C fac9feeb
	mov      r0, r6                   ; 020D6A90 0600a0e1
	bl       Sub_020892A4             ; 020D6A94 02cafeeb
	ldr      r0, [sp, #8]             ; 020D6A98 08009de5
	ldr      r2, [sl, #0x8c]          ; 020D6A9C 8c209ae5
	add      r1, r0, #1               ; 020D6AA0 011080e2
	ldr      r0, [r2, #0x14]          ; 020D6AA4 140092e5
	lsl      r1, r1, #0x10            ; 020D6AA8 0118a0e1
	asr      r1, r1, #0x10            ; 020D6AAC 4118a0e1
	mov      r2, #0x14                ; 020D6AB0 1420a0e3
	mov      r3, r4                   ; 020D6AB4 0430a0e1
	bl       Sub_020B8530             ; 020D6AB8 9c86ffeb
	ldr      r0, [sp, #0xc]           ; 020D6ABC 0c009de5
	mov      r2, #0x20                ; 020D6AC0 2020a0e3
	str      r5, [sp]                 ; 020D6AC4 00508de5
	str      r4, [sp, #4]             ; 020D6AC8 04408de5
	cmp      r0, #0                   ; 020D6ACC 000050e3
	ldr      r0, [sl, #0x8c]          ; 020D6AD0 8c009ae5
	bne      .loc_020D6B0C            ; 020D6AD4 0c00001a
	ldr      r0, [r0, #0x10]          ; 020D6AD8 100090e5
	mov      r1, r4                   ; 020D6ADC 0410a0e1
	mov      r3, r4                   ; 020D6AE0 0430a0e1
	bl       Sub_020B8598             ; 020D6AE4 ab86ffeb
	mov      r0, sl                   ; 020D6AE8 0a00a0e1
	mov      r1, r4                   ; 020D6AEC 0410a0e1
	bl       Sub_020D6BBC             ; 020D6AF0 310000eb
	ldr      r0, [sl, #0x8c]          ; 020D6AF4 8c009ae5
	mov      r1, #2                   ; 020D6AF8 0210a0e3
	ldr      r0, [r0, #0x28]          ; 020D6AFC 280090e5
	bl       ObjFlagsSet              ; 020D6B00 5fb9feeb
	add      sp, sp, #0x10            ; 020D6B04 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D6B08 f88fbde8
.loc_020D6B0C:
	ldrb     r1, [r7, #1]             ; 020D6B0C 0110d7e5
	ldr      r0, [r0, #0x10]          ; 020D6B10 100090e5
	mov      r3, r4                   ; 020D6B14 0430a0e1
	bl       Sub_020B8598             ; 020D6B18 9e86ffeb
	ldrsh    r1, [r7, #6]             ; 020D6B1C f610d7e1
	mov      r0, sl                   ; 020D6B20 0a00a0e1
	bl       Sub_020D6BBC             ; 020D6B24 240000eb
	ldr      r0, [sp, #8]             ; 020D6B28 08009de5
	ldr      r1, [pc, #0x84]          ; 020D6B2C 84109fe5
	lsr      r2, r0, #0x1f            ; 020D6B30 a02fa0e1
	smull    r0, r5, r1, r0           ; 020D6B34 9100c5e0
	ldr      r0, [sp, #8]             ; 020D6B38 08009de5
	add      r5, r2, r5, asr #2       ; 020D6B3C 455182e0
	smull    r0, r3, r1, r0           ; 020D6B40 9100c3e0
	add      r3, r2, r3, asr #2       ; 020D6B44 433182e0
	lsl      r1, r3, #0x10            ; 020D6B48 0318a0e1
	mov      r3, #0x12                ; 020D6B4C 1230a0e3
	smull    r2, r0, r3, r5           ; 020D6B50 9325c0e0
	ldr      r0, [sp, #8]             ; 020D6B54 08009de5
	sub      r5, r0, r2               ; 020D6B58 025040e0
	lsl      r0, r5, #0x10            ; 020D6B5C 0508a0e1
	asr      r0, r0, #0xe             ; 020D6B60 4007a0e1
	add      r0, r0, r1, asr #16      ; 020D6B64 410880e0
	bl       Sub_020DC430             ; 020D6B68 301600eb
	mov      r5, r0                   ; 020D6B6C 0050a0e1
	ldr      r0, [sl, #0x8c]          ; 020D6B70 8c009ae5
	ldr      r0, [r0, #0x28]          ; 020D6B74 280090e5
	bl       ObjDestroy               ; 020D6B78 89b8feeb
	mov      r0, r4                   ; 020D6B7C 0400a0e1
	bl       Thunk_020DC40C           ; 020D6B80 211600eb
	ldr      r1, [sl, #0x20]          ; 020D6B84 20109ae5
	ldr      r2, [sl, #0x30]          ; 020D6B88 30209ae5
	lsl      r1, r1, #0x10            ; 020D6B8C 0118a0e1
	lsl      r2, r2, #0x10            ; 020D6B90 0228a0e1
	mov      r3, r5                   ; 020D6B94 0530a0e1
	asr      r1, r1, #0x10            ; 020D6B98 4118a0e1
	asr      r2, r2, #0x10            ; 020D6B9C 4228a0e1
	bl       Sub_020B806C             ; 020D6BA0 3185ffeb
	ldr      r1, [sl, #0x8c]          ; 020D6BA4 8c109ae5
	str      r0, [r1, #0x28]          ; 020D6BA8 280081e5
	add      sp, sp, #0x10            ; 020D6BAC 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D6BB0 f88fbde8
	.word    0x0215AE70          ; 020D6BB4
	.word    0x38E38E39          ; 020D6BB8


Sub_020D6BBC::
; Uses multiply instructions
; arm at 0x020D6BBC, 0xE4 bytes
; calls: Sub_020B8598, Sub_020B8868, Sub_0208927C, Sub_020892A4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020D6BBC f0412de9
	sub      sp, sp, #8               ; 020D6BC0 08d04de2
	ldr      r4, [pc, #0xcc]          ; 020D6BC4 cc409fe5
	mov      r7, r1                   ; 020D6BC8 0170a0e1
	smull    r2, r8, r4, r7           ; 020D6BCC 9427c8e0
	lsr      r1, r7, #0x1f            ; 020D6BD0 a71fa0e1
	add      r8, r1, r8, asr #2       ; 020D6BD4 488181e0
	mov      r3, #0xa                 ; 020D6BD8 0a30a0e3
	smull    r1, r2, r3, r8           ; 020D6BDC 9318c2e0
	mov      r6, #8                   ; 020D6BE0 0860a0e3
	mov      r5, #0                   ; 020D6BE4 0050a0e3
	str      r6, [sp]                 ; 020D6BE8 00608de5
	sub      r8, r7, r1               ; 020D6BEC 018047e0
	lsl      r1, r8, #0x10            ; 020D6BF0 0818a0e1
	mov      r8, r0                   ; 020D6BF4 0080a0e1
	str      r5, [sp, #4]             ; 020D6BF8 04508de5
	ldr      r0, [r8, #0x8c]          ; 020D6BFC 8c0098e5
	mov      r3, r5                   ; 020D6C00 0530a0e1
	ldr      r0, [r0, #0x10]          ; 020D6C04 100090e5
	asr      r1, r1, #0x10            ; 020D6C08 4118a0e1
	mov      r2, #0x59                ; 020D6C0C 5920a0e3
	bl       Sub_020B8598             ; 020D6C10 6086ffeb
	str      r6, [sp]                 ; 020D6C14 00608de5
	str      r5, [sp, #4]             ; 020D6C18 04508de5
	smull    r1, r2, r4, r7           ; 020D6C1C 9417c2e0
	lsr      r0, r7, #0x1f            ; 020D6C20 a70fa0e1
	add      r2, r0, r2, asr #2       ; 020D6C24 422180e0
	lsl      r1, r2, #0x10            ; 020D6C28 0218a0e1
	ldr      r3, [r8, #0x8c]          ; 020D6C2C 8c3098e5
	asr      r1, r1, #0x10            ; 020D6C30 4118a0e1
	ldr      r0, [r3, #0x10]          ; 020D6C34 100093e5
	mov      r3, r5                   ; 020D6C38 0530a0e1
	mov      r2, #0x4c                ; 020D6C3C 4c20a0e3
	bl       Sub_020B8598             ; 020D6C40 5486ffeb
	ldr      r0, [r8, #0x8c]          ; 020D6C44 8c0098e5
	mov      r4, #0x54                ; 020D6C48 5440a0e3
	ldr      r0, [r0, #0x10]          ; 020D6C4C 100090e5
	mov      r1, #0xf                 ; 020D6C50 0f10a0e3
	mov      r2, r4                   ; 020D6C54 0420a0e1
	mov      r3, r5                   ; 020D6C58 0530a0e1
	bl       Sub_020B8868             ; 020D6C5C 0187ffeb
	ldr      r1, [r8, #0x8c]          ; 020D6C60 8c1098e5
	sub      r0, r4, #0x55            ; 020D6C64 550044e2
	ldr      r4, [r1, #0x10]          ; 020D6C68 104091e5
	; ptr 0x0215AE74
	ldr      r1, [pc, #0x28]          ; 020D6C6C 28109fe5
	mov      r2, r5                   ; 020D6C70 0520a0e1
	stm      sp, {r0, r1}             ; 020D6C74 03008de8
	mov      r0, r4                   ; 020D6C78 0400a0e1
	mov      r1, #0x62                ; 020D6C7C 6210a0e3
	mov      r3, r5                   ; 020D6C80 0530a0e1
	bl       Sub_0208927C             ; 020D6C84 7cc9feeb
	mov      r0, r4                   ; 020D6C88 0400a0e1
	bl       Sub_020892A4             ; 020D6C8C 84c9feeb
	add      sp, sp, #8               ; 020D6C90 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020D6C94 f081bde8
	.word    0x66666667          ; 020D6C98
	.word    0x0215AE74          ; 020D6C9C


Sub_020D6CA0::
; General logic (not yet identified)
; arm at 0x020D6CA0, 0x16C bytes
; calls: Sub_020DC3F8, Sub_020C7E50, Sub_020DC454, Sub_020B802C, ResourceRefAcquire, Thunk_020DC444, Sub_020B8320, Sub_020892D0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D6CA0 f8402de9
	sub      sp, sp, #8               ; 020D6CA4 08d04de2
	mov      r7, r0                   ; 020D6CA8 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D6CAC 8c0097e5
	mov      r1, #0                   ; 020D6CB0 0010a0e3
	str      r1, [r0, #0x1d4]         ; 020D6CB4 d41180e5
	ldr      r0, [r7, #0x8c]          ; 020D6CB8 8c0097e5
	mov      r6, #0                   ; 020D6CBC 0060a0e3
	add      r0, r0, #0x100           ; 020D6CC0 010c80e2
	strh     r1, [r0, #0xe8]          ; 020D6CC4 b81ec0e1
	ldr      r0, [r7, #0x8c]          ; 020D6CC8 8c0097e5
	add      r0, r0, #0x100           ; 020D6CCC 010c80e2
	strh     r1, [r0, #0xea]          ; 020D6CD0 ba1ec0e1
	ldr      r0, [r7, #0x8c]          ; 020D6CD4 8c0097e5
	add      r0, r0, #0x200           ; 020D6CD8 020c80e2
	strh     r1, [r0, #0x18]          ; 020D6CDC b811c0e1
	ldr      r0, [r7, #0x34]          ; 020D6CE0 340097e5
	cmp      r0, #0x67                ; 020D6CE4 670050e3
	ldreq    r1, [r7, #0x8c]          ; 020D6CE8 8c109705
	ldreq    r0, [r1, #0x1d4]         ; 020D6CEC d4019105
	orreq    r0, r0, #2               ; 020D6CF0 02008003
	streq    r0, [r1, #0x1d4]         ; 020D6CF4 d4018105
	mov      r0, r6                   ; 020D6CF8 0600a0e1
	bl       Sub_020DC3F8             ; 020D6CFC bd1500eb
	mov      r4, #1                   ; 020D6D00 0140a0e3
	mov      r1, r0                   ; 020D6D04 0010a0e1
	mov      r0, r7                   ; 020D6D08 0700a0e1
	mov      r2, r4                   ; 020D6D0C 0420a0e1
	bl       Sub_020C7E50             ; 020D6D10 4ec4ffeb
	mov      r0, r4                   ; 020D6D14 0400a0e1
	bl       Sub_020DC454             ; 020D6D18 cd1500eb
	sub      r5, r4, #2               ; 020D6D1C 025044e2
	str      r5, [sp]                 ; 020D6D20 00508de5
	str      r5, [sp, #4]             ; 020D6D24 04508de5
	ldr      r1, [r7, #0x20]          ; 020D6D28 201097e5
	ldr      r2, [r7, #0x24]          ; 020D6D2C 242097e5
	ldr      r3, [r7, #0x28]          ; 020D6D30 283097e5
	lsl      r1, r1, #0x10            ; 020D6D34 0118a0e1
	lsl      r2, r2, #0x10            ; 020D6D38 0228a0e1
	lsl      r3, r3, #0x10            ; 020D6D3C 0338a0e1
	asr      r1, r1, #0x10            ; 020D6D40 4118a0e1
	asr      r2, r2, #0x10            ; 020D6D44 4228a0e1
	asr      r3, r3, #0x10            ; 020D6D48 4338a0e1
	bl       Sub_020B802C             ; 020D6D4C b684ffeb
	mov      r4, #2                   ; 020D6D50 0240a0e3
	mov      r0, r4                   ; 020D6D54 0400a0e1
	bl       Sub_020DC454             ; 020D6D58 bd1500eb
	str      r5, [sp]                 ; 020D6D5C 00508de5
	str      r5, [sp, #4]             ; 020D6D60 04508de5
	ldr      r1, [r7, #0x20]          ; 020D6D64 201097e5
	ldr      r2, [r7, #0x24]          ; 020D6D68 242097e5
	ldr      r3, [r7, #0x28]          ; 020D6D6C 283097e5
	lsl      r1, r1, #0x10            ; 020D6D70 0118a0e1
	lsl      r2, r2, #0x10            ; 020D6D74 0228a0e1
	lsl      r3, r3, #0x10            ; 020D6D78 0338a0e1
	asr      r1, r1, #0x10            ; 020D6D7C 4118a0e1
	asr      r2, r2, #0x10            ; 020D6D80 4228a0e1
	asr      r3, r3, #0x10            ; 020D6D84 4338a0e1
	bl       Sub_020B802C             ; 020D6D88 a784ffeb
	mov      r0, r6                   ; 020D6D8C 0600a0e1
	bl       ResourceRefAcquire       ; 020D6D90 e5c7feeb
	mov      r0, #7                   ; 020D6D94 0700a0e3
	bl       Thunk_020DC444           ; 020D6D98 a91500eb
	mov      r1, r0                   ; 020D6D9C 0010a0e1
	ldr      r0, [r7, #0x28]          ; 020D6DA0 280097e5
	lsl      r0, r0, #0x10            ; 020D6DA4 0008a0e1
	asr      r0, r0, #0x10            ; 020D6DA8 4008a0e1
	str      r0, [sp]                 ; 020D6DAC 00008de5
	ldr      r3, [r7, #0x24]          ; 020D6DB0 243097e5
	ldr      r0, [r7, #0x8c]          ; 020D6DB4 8c0097e5
	ldr      r2, [r7, #0x20]          ; 020D6DB8 202097e5
	sub      r3, r3, #1               ; 020D6DBC 013043e2
	lsl      r2, r2, #0x10            ; 020D6DC0 0228a0e1
	lsl      r3, r3, #0x10            ; 020D6DC4 0338a0e1
	ldr      r0, [r0]                 ; 020D6DC8 000090e5
	asr      r2, r2, #0x10            ; 020D6DCC 4228a0e1
	asr      r3, r3, #0x10            ; 020D6DD0 4338a0e1
	bl       Sub_020B8320             ; 020D6DD4 5185ffeb
	ldr      r0, [r7, #0x8c]          ; 020D6DD8 8c0097e5
	ldr      r0, [r0]                 ; 020D6DDC 000090e5
	bl       Sub_020892D0             ; 020D6DE0 3ac9feeb
	mov      r0, r7                   ; 020D6DE4 0700a0e1
	mov      r1, r6                   ; 020D6DE8 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020D6DEC 56bfffeb
	mov      r0, r4                   ; 020D6DF0 0400a0e1
	bl       Thunk_020DC40C           ; 020D6DF4 841500eb
	mov      r1, r0                   ; 020D6DF8 0010a0e1
	mov      r0, r7                   ; 020D6DFC 0700a0e1
	mov      r2, #0x17                ; 020D6E00 1720a0e3
	bl       Sub_020C6D20             ; 020D6E04 c5bfffeb
	mov      r4, r6                   ; 020D6E08 0640a0e1


Sub_020D6E0C::
; General logic (not yet identified)
; arm at 0x020D6E0C, 0xC8 bytes
; calls: Sub_020DC468, Sub_020B8E74, Sub_020D6E0C, UiMsgSlotLoad, Sub_020DC41C, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4 ...
; called from 1 known site(s)
	.arm
	mov      r0, r6                   ; 020D6E0C 0600a0e1
	bl       Sub_020DC468             ; 020D6E10 941500eb
	ldr      r1, [r7, #0x20]          ; 020D6E14 201097e5
	ldr      r2, [r7, #0x2c]          ; 020D6E18 2c2097e5
	lsl      r1, r1, #0x10            ; 020D6E1C 0118a0e1
	lsl      r2, r2, #0x10            ; 020D6E20 0228a0e1
	mov      r3, r4                   ; 020D6E24 0430a0e1
	asr      r1, r1, #0x10            ; 020D6E28 4118a0e1
	asr      r2, r2, #0x10            ; 020D6E2C 4228a0e1
	bl       Sub_020B8E74             ; 020D6E30 0f88ffeb
	add      r1, r6, #1               ; 020D6E34 011086e2
	ldr      r2, [r7, #0x8c]          ; 020D6E38 8c2097e5
	lsl      r1, r1, #0x10            ; 020D6E3C 0118a0e1
	add      r2, r2, r6, lsl #2       ; 020D6E40 062182e0
	asr      r6, r1, #0x10            ; 020D6E44 4168a0e1
	str      r0, [r2, #0x124]         ; 020D6E48 240182e5
	cmp      r6, #0x12                ; 020D6E4C 120056e3
	blt      Sub_020D6E0C             ; 020D6E50 edffffba
	ldr      r3, [r7, #0x8c]          ; 020D6E54 8c3097e5
	mov      r5, #1                   ; 020D6E58 0150a0e3
	ldr      r1, [r3, #0x1d4]         ; 020D6E5C d41193e5
	mov      r0, r7                   ; 020D6E60 0700a0e1
	orr      r2, r1, #1               ; 020D6E64 012081e3
	mov      r1, r5                   ; 020D6E68 0510a0e1
	str      r2, [r3, #0x1d4]         ; 020D6E6C d42183e5
	bl       UiMsgSlotLoad            ; 020D6E70 99c4ffeb
	mov      r0, r4                   ; 020D6E74 0400a0e1
	bl       Sub_020DC41C             ; 020D6E78 671500eb
	mov      r2, r0                   ; 020D6E7C 0020a0e1
	mov      r0, r7                   ; 020D6E80 0700a0e1
	mov      r1, r5                   ; 020D6E84 0510a0e1
	bl       UiMsgSlotGetString       ; 020D6E88 adc4ffeb
	sub      r3, r5, #2               ; 020D6E8C 023045e2
	ldr      r2, [r7, #0x8c]          ; 020D6E90 8c2097e5
	mov      r1, r4                   ; 020D6E94 0410a0e1
	ldr      r5, [r2]                 ; 020D6E98 005092e5
	mov      r2, r4                   ; 020D6E9C 0420a0e1
	str      r3, [sp]                 ; 020D6EA0 00308de5
	mov      r3, r4                   ; 020D6EA4 0430a0e1
	str      r0, [sp, #4]             ; 020D6EA8 04008de5
	mov      r0, r5                   ; 020D6EAC 0500a0e1
	bl       Sub_0208927C             ; 020D6EB0 f1c8feeb
	mov      r0, r5                   ; 020D6EB4 0500a0e1
	bl       Sub_020892A4             ; 020D6EB8 f9c8feeb
	mov      r0, r7                   ; 020D6EBC 0700a0e1
	bl       Sub_020D7318             ; 020D6EC0 140100eb
	mov      r0, r7                   ; 020D6EC4 0700a0e1
	bl       Sub_020D741C             ; 020D6EC8 530100eb
	add      sp, sp, #8               ; 020D6ECC 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020D6ED0 f880bde8


Sub_020D6ED4::
; General logic (not yet identified)
; arm at 0x020D6ED4, 0x10 bytes
; calls: TaskGetCurrent, Sub_020D6F58
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D6ED4 08402de9
	bl       TaskGetCurrent           ; 020D6ED8 9888feeb
	bl       Sub_020D6F58             ; 020D6EDC 1d0000eb
	pop      {r3, pc}                 ; 020D6EE0 0880bde8


Sub_020D6EE4::
; General logic (not yet identified)
; arm at 0x020D6EE4, 0x30 bytes
; calls: TaskGetCurrent, Sub_020B8308, ResourceRefRelease, UiObjSlotsResetOrFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D6EE4 38402de9
	bl       TaskGetCurrent           ; 020D6EE8 9488feeb
	mov      r4, r0                   ; 020D6EEC 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020D6EF0 8c0094e5
	ldr      r0, [r0]                 ; 020D6EF4 000090e5
	bl       Sub_020B8308             ; 020D6EF8 0285ffeb
	mov      r5, #0                   ; 020D6EFC 0050a0e3
	mov      r0, r5                   ; 020D6F00 0500a0e1
	bl       ResourceRefRelease       ; 020D6F04 a6c7feeb
	mov      r0, r4                   ; 020D6F08 0400a0e1
	mov      r1, #1                   ; 020D6F0C 0110a0e3
	bl       UiObjSlotsResetOrFree    ; 020D6F10 0dbfffeb


Sub_020D6F14::
; General logic (not yet identified)
; arm at 0x020D6F14, 0x44 bytes
; calls: Thunk_020B8F48, Sub_020D6F14, Sub_020C7EFC, UiMsgSlotFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 020D6F14 8c0094e5
	add      r0, r0, r5, lsl #2       ; 020D6F18 050180e0
	ldr      r0, [r0, #0x124]         ; 020D6F1C 240190e5
	bl       Thunk_020B8F48           ; 020D6F20 0888ffeb
	add      r0, r5, #1               ; 020D6F24 010085e2
	lsl      r0, r0, #0x10            ; 020D6F28 0008a0e1
	asr      r5, r0, #0x10            ; 020D6F2C 4058a0e1
	cmp      r5, #0x12                ; 020D6F30 120055e3
	blt      Sub_020D6F14             ; 020D6F34 f6ffffba
	mov      r5, #1                   ; 020D6F38 0150a0e3
	mov      r0, r4                   ; 020D6F3C 0400a0e1
	mov      r1, r5                   ; 020D6F40 0510a0e1
	bl       Sub_020C7EFC             ; 020D6F44 ecc3ffeb
	mov      r0, r4                   ; 020D6F48 0400a0e1
	mov      r1, r5                   ; 020D6F4C 0510a0e1
	bl       UiMsgSlotFree            ; 020D6F50 75c4ffeb
	pop      {r3, r4, r5, pc}         ; 020D6F54 3880bde8


Sub_020D6F58::
; Uses multiply instructions
; arm at 0x020D6F58, 0x234 bytes
; calls: Thunk_0207A3C0, Thunk_0207A3F0, Thunk_020DC47C, Sub_020B8B0C, Sub_020D718C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020D6F58 f8472de9
	sub      sp, sp, #0x14            ; 020D6F5C 14d04de2
	mov      r8, r0                   ; 020D6F60 0080a0e1
	ldr      r2, [r8, #0x8c]          ; 020D6F64 8c2098e5
	ldr      r0, [r2, #0x1d4]         ; 020D6F68 d40192e5
	tst      r0, #0x10000000          ; 020D6F6C 010210e3
	addne    sp, sp, #0x14            ; 020D6F70 14d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020D6F74 f887bd18
	add      r1, r2, #0x100           ; 020D6F78 011c82e2
	ldrsh    r3, [r1, #0xea]          ; 020D6F7C fa3ed1e1
	add      r0, r2, #0x200           ; 020D6F80 020c82e2
	mov      r2, #6                   ; 020D6F84 0620a0e3
	ldrsh    r7, [r0, #0x18]          ; 020D6F88 f871d0e1
	smulbb   r2, r3, r2               ; 020D6F8C 830262e1
	mov      r0, #0x12                ; 020D6F90 1200a0e3
	ldrsh    r1, [r1, #0xe8]          ; 020D6F94 f81ed1e1
	smlabb   r0, r7, r0, r2           ; 020D6F98 872000e1
	add      r0, r1, r0               ; 020D6F9C 000081e0
	lsl      r0, r0, #0x10            ; 020D6FA0 0008a0e1
	asr      r6, r0, #0x10            ; 020D6FA4 4068a0e1
	bl       Thunk_0207A3C0           ; 020D6FA8 048dfeeb
	mov      r5, r0                   ; 020D6FAC 0050a0e1
	bl       Thunk_0207A3F0           ; 020D6FB0 0e8dfeeb
	mov      r4, #0                   ; 020D6FB4 0040a0e3
	mov      sb, r0                   ; 020D6FB8 0090a0e1
	mov      r0, r4                   ; 020D6FBC 0400a0e1
	bl       Thunk_020DC47C           ; 020D6FC0 2d1500eb
	mov      r1, r0                   ; 020D6FC4 0010a0e1
	mov      r0, r4                   ; 020D6FC8 0400a0e1
	mov      sl, #0x16                ; 020D6FCC 16a0a0e3
	mov      r2, sl                   ; 020D6FD0 0a20a0e1
	bl       Sub_020B8B0C             ; 020D6FD4 cc86ffeb
	mov      r0, r4                   ; 020D6FD8 0400a0e1
	bl       Thunk_020DC47C           ; 020D6FDC 261500eb
	mov      r2, sl                   ; 020D6FE0 0a20a0e1
	mov      r1, r0                   ; 020D6FE4 0010a0e1
	mov      r0, #1                   ; 020D6FE8 0100a0e3
	bl       Sub_020B8B0C             ; 020D6FEC c686ffeb
	tst      sb, #0x100               ; 020D6FF0 010c19e3
	bne      .loc_020D7000            ; 020D6FF4 0100001a
	cmp      r0, #0x13                ; 020D6FF8 130050e3
	bne      .loc_020D7030            ; 020D6FFC 0b00001a
.loc_020D7000:
	ldr      r1, [r8, #0x8c]          ; 020D7000 8c1098e5
	mov      r2, #0                   ; 020D7004 0020a0e3
	add      r1, r1, #0x200           ; 020D7008 021c81e2
	ldrsh    r3, [r1, #0x18]          ; 020D700C f831d1e1
	add      r3, r3, #1               ; 020D7010 013083e2
	strh     r3, [r1, #0x18]          ; 020D7014 b831c1e1
	ldr      r1, [r8, #0x8c]          ; 020D7018 8c1098e5
	add      r1, r1, #0x200           ; 020D701C 021c81e2
	ldrsh    r3, [r1, #0x18]          ; 020D7020 f831d1e1
	cmp      r3, #2                   ; 020D7024 020053e3
	strhgt   r2, [r1, #0x18]          ; 020D7028 b821c1c1
	b        .loc_020D706C            ; 020D702C 0e0000ea
.loc_020D7030:
	tst      sb, #0x200               ; 020D7030 020c19e3
	bne      .loc_020D7040            ; 020D7034 0100001a
	cmp      r0, #0x12                ; 020D7038 120050e3
	bne      .loc_020D706C            ; 020D703C 0a00001a
.loc_020D7040:
	ldr      r1, [r8, #0x8c]          ; 020D7040 8c1098e5
	add      r1, r1, #0x200           ; 020D7044 021c81e2
	ldrsh    r2, [r1, #0x18]          ; 020D7048 f821d1e1
	sub      r2, r2, #1               ; 020D704C 012042e2
	strh     r2, [r1, #0x18]          ; 020D7050 b821c1e1
	ldr      r1, [r8, #0x8c]          ; 020D7054 8c1098e5
	add      r1, r1, #0x200           ; 020D7058 021c81e2
	ldrsh    r2, [r1, #0x18]          ; 020D705C f821d1e1
	cmp      r2, #0                   ; 020D7060 000052e3
	movlt    r2, #2                   ; 020D7064 0220a0b3
	strhlt   r2, [r1, #0x18]          ; 020D7068 b821c1b1
.loc_020D706C:
	tst      sb, #0x40                ; 020D706C 400019e3
	mov      r2, #0                   ; 020D7070 0020a0e3
	beq      .loc_020D70A4            ; 020D7074 0a00000a
	ldr      r1, [r8, #0x8c]          ; 020D7078 8c1098e5
	add      r1, r1, #0x100           ; 020D707C 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020D7080 fa3ed1e1
	sub      r3, r3, #1               ; 020D7084 013043e2
	strh     r3, [r1, #0xea]          ; 020D7088 ba3ec1e1
	ldr      r1, [r8, #0x8c]          ; 020D708C 8c1098e5
	add      r1, r1, #0x100           ; 020D7090 011c81e2
	ldrsh    r3, [r1, #0xea]          ; 020D7094 fa3ed1e1
	cmp      r3, #0                   ; 020D7098 000053e3
	strhlt   r2, [r1, #0xea]          ; 020D709C ba2ec1b1
	b        .loc_020D70D8            ; 020D70A0 0c0000ea
.loc_020D70A4:
	tst      sb, #0x80                ; 020D70A4 800019e3
	beq      .loc_020D70D8            ; 020D70A8 0a00000a
	ldr      r1, [r8, #0x8c]          ; 020D70AC 8c1098e5
	add      r1, r1, #0x100           ; 020D70B0 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020D70B4 fa2ed1e1
	add      r2, r2, #1               ; 020D70B8 012082e2
	strh     r2, [r1, #0xea]          ; 020D70BC ba2ec1e1
	ldr      r1, [r8, #0x8c]          ; 020D70C0 8c1098e5
	add      r1, r1, #0x100           ; 020D70C4 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020D70C8 fa2ed1e1
	cmp      r2, #2                   ; 020D70CC 020052e3
	movge    r2, #2                   ; 020D70D0 0220a0a3
	strhge   r2, [r1, #0xea]          ; 020D70D4 ba2ec1a1
.loc_020D70D8:
	tst      sb, #0x20                ; 020D70D8 200019e3
	mov      r2, #0                   ; 020D70DC 0020a0e3
	beq      .loc_020D7110            ; 020D70E0 0a00000a
	ldr      r1, [r8, #0x8c]          ; 020D70E4 8c1098e5
	add      r1, r1, #0x100           ; 020D70E8 011c81e2
	ldrsh    r3, [r1, #0xe8]          ; 020D70EC f83ed1e1
	sub      r3, r3, #1               ; 020D70F0 013043e2
	strh     r3, [r1, #0xe8]          ; 020D70F4 b83ec1e1
	ldr      r1, [r8, #0x8c]          ; 020D70F8 8c1098e5
	add      r1, r1, #0x100           ; 020D70FC 011c81e2
	ldrsh    r3, [r1, #0xe8]          ; 020D7100 f83ed1e1
	cmp      r3, #0                   ; 020D7104 000053e3
	strhlt   r2, [r1, #0xe8]          ; 020D7108 b82ec1b1
	b        .loc_020D7144            ; 020D710C 0c0000ea
.loc_020D7110:
	tst      sb, #0x10                ; 020D7110 100019e3
	beq      .loc_020D7144            ; 020D7114 0a00000a
	ldr      r1, [r8, #0x8c]          ; 020D7118 8c1098e5
	add      r1, r1, #0x100           ; 020D711C 011c81e2
	ldrsh    r2, [r1, #0xe8]          ; 020D7120 f82ed1e1
	add      r2, r2, #1               ; 020D7124 012082e2
	strh     r2, [r1, #0xe8]          ; 020D7128 b82ec1e1
	ldr      r1, [r8, #0x8c]          ; 020D712C 8c1098e5
	add      r1, r1, #0x100           ; 020D7130 011c81e2
	ldrsh    r2, [r1, #0xe8]          ; 020D7134 f82ed1e1
	cmp      r2, #5                   ; 020D7138 050052e3
	movge    r2, #5                   ; 020D713C 0520a0a3
	strhge   r2, [r1, #0xe8]          ; 020D7140 b82ec1a1
.loc_020D7144:
	cmp      r0, #0                   ; 020D7144 000050e3
	blt      Sub_020D718C             ; 020D7148 0f0000ba
	cmp      r0, #0x11                ; 020D714C 110050e3
	bgt      Sub_020D718C             ; 020D7150 0d0000ca
	ldr      ip, [pc, #0x1b8]         ; 020D7154 b8c19fe5
	ldr      r2, [r8, #0x8c]          ; 020D7158 8c2098e5
	smull    r1, r3, ip, r0           ; 020D715C 9c10c3e0
	smull    sb, r1, ip, r0           ; 020D7160 9c90c1e0
	add      r3, r3, r0, lsr #31      ; 020D7164 a03f83e0
	mov      ip, #6                   ; 020D7168 06c0a0e3
	smull    r3, sb, ip, r3           ; 020D716C 9c33c9e0
	sub      r3, r0, r3               ; 020D7170 033040e0
	add      r2, r2, #0x100           ; 020D7174 012c82e2
	strh     r3, [r2, #0xe8]          ; 020D7178 b83ec2e1
	ldr      r2, [r8, #0x8c]          ; 020D717C 8c2098e5
	add      r1, r1, r0, lsr #31      ; 020D7180 a01f81e0
	add      r2, r2, #0x100           ; 020D7184 012c82e2
	strh     r1, [r2, #0xea]          ; 020D7188 ba1ec2e1


Sub_020D718C::
; Uses multiply instructions
; arm at 0x020D718C, 0x18C bytes
; calls: Sub_020C8314, Sub_0208C1D4, Sub_020D7318, Sub_020D745C, Sub_020BBA54, Sub_020D741C
; called from 1 known site(s)
	.arm
	tst      r5, #0x800               ; 020D718C 020b15e3
	bne      .loc_020D719C            ; 020D7190 0100001a
	cmp      r0, #0x14                ; 020D7194 140050e3
	bne      .loc_020D71A4            ; 020D7198 0100001a
.loc_020D719C:
	mov      r4, #2                   ; 020D719C 0240a0e3
	b        .loc_020D71B8            ; 020D71A0 040000ea
.loc_020D71A4:
	tst      r5, #2                   ; 020D71A4 020015e3
	bne      .loc_020D71B4            ; 020D71A8 0100001a
	cmp      r0, #0x15                ; 020D71AC 150050e3
	bne      .loc_020D71B8            ; 020D71B0 0000001a
.loc_020D71B4:
	mov      r4, #1                   ; 020D71B4 0140a0e3
.loc_020D71B8:
	cmp      r4, #0                   ; 020D71B8 000054e3
	beq      .loc_020D7224            ; 020D71BC 1800000a
	cmp      r4, #1                   ; 020D71C0 010054e3
	bne      .loc_020D71F4            ; 020D71C4 0a00001a
	bl       Sub_020C8314             ; 020D71C8 51c4ffeb
	mov      r4, #2                   ; 020D71CC 0240a0e3
	mov      r0, r4                   ; 020D71D0 0400a0e1
	bl       Sub_0208C1D4             ; 020D71D4 fed3feeb
	ldr      r1, [r8, #0x8c]          ; 020D71D8 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020D71DC d40191e5
	tst      r0, #2                   ; 020D71E0 020010e3
	subne    r0, r4, #3               ; 020D71E4 03004412
	strne    r0, [r1, #0x1d8]         ; 020D71E8 d8018115
	moveq    r0, #0x2d                ; 020D71EC 2d00a003
	b        .loc_020D7220            ; 020D71F0 0a0000ea
.loc_020D71F4:
	cmp      r4, #2                   ; 020D71F4 020054e3
	bne      .loc_020D7224            ; 020D71F8 0900001a
	bl       Sub_020C8314             ; 020D71FC 44c4ffeb
	mov      r0, #1                   ; 020D7200 0100a0e3
	bl       Sub_0208C1D4             ; 020D7204 f2d3feeb
	ldr      r1, [r8, #0x8c]          ; 020D7208 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020D720C d40191e5
	tst      r0, #2                   ; 020D7210 020010e3
	movne    r0, #0x69                ; 020D7214 6900a013
	strne    r0, [r1, #0x1d8]         ; 020D7218 d8018115
	moveq    r0, #0x33                ; 020D721C 3300a003
.loc_020D7220:
	streq    r0, [r1, #0x1d8]         ; 020D7220 d8018105
.loc_020D7224:
	ldr      r0, [r8, #0x8c]          ; 020D7224 8c0098e5
	mov      r2, #6                   ; 020D7228 0620a0e3
	add      r1, r0, #0x100           ; 020D722C 011c80e2
	ldrsh    r3, [r1, #0xea]          ; 020D7230 fa3ed1e1
	add      r0, r0, #0x200           ; 020D7234 020c80e2
	ldrsh    r4, [r0, #0x18]          ; 020D7238 f841d0e1
	smulbb   r2, r3, r2               ; 020D723C 830262e1
	mov      r0, #0x12                ; 020D7240 1200a0e3
	smlabb   r0, r4, r0, r2           ; 020D7244 842000e1
	ldrsh    r1, [r1, #0xe8]          ; 020D7248 f81ed1e1
	cmp      r7, r4                   ; 020D724C 040057e1
	mov      r4, #0                   ; 020D7250 0040a0e3
	add      r0, r1, r0               ; 020D7254 000081e0
	lsl      r0, r0, #0x10            ; 020D7258 0008a0e1
	asr      r5, r0, #0x10            ; 020D725C 4058a0e1
	beq      .loc_020D7278            ; 020D7260 0400000a
	mov      r0, r8                   ; 020D7264 0800a0e1
	bl       Sub_020D7318             ; 020D7268 2a0000eb
	mov      r0, #8                   ; 020D726C 0800a0e3
	bl       Sub_0208C1D4             ; 020D7270 d7d3feeb
	mov      r4, #1                   ; 020D7274 0140a0e3
.loc_020D7278:
	cmp      r6, r5                   ; 020D7278 050056e1
	bne      .loc_020D7294            ; 020D727C 0400001a
	ldr      r0, [r8, #0x8c]          ; 020D7280 8c0098e5
	ldr      r0, [r0, #0x1d4]         ; 020D7284 d40190e5
	tst      r0, #1                   ; 020D7288 010010e3
	addeq    sp, sp, #0x14            ; 020D728C 14d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020D7290 f887bd08
.loc_020D7294:
	ldr      r0, [r8, #0x1c]          ; 020D7294 1c0098e5
	mov      r2, #9                   ; 020D7298 0920a0e3
	rsb      r0, r0, #1               ; 020D729C 010060e2
	lsl      r1, r0, #0x10            ; 020D72A0 0018a0e1
	mov      r0, r5                   ; 020D72A4 0500a0e1
	str      r2, [sp, #4]             ; 020D72A8 04208de5
	strh     r5, [sp, #0xc]           ; 020D72AC bc50cde1
	asr      r6, r1, #0x10            ; 020D72B0 4168a0e1
	bl       Sub_020D745C             ; 020D72B4 680000eb
	add      r1, sp, #4               ; 020D72B8 04108de2
	strh     r0, [sp, #0xe]           ; 020D72BC be00cde1
	sub      r5, sp, #0xc             ; 020D72C0 0c504de2
	ldm      r1, {r0, r1, r2, r3}     ; 020D72C4 0f0091e8
	stm      r5, {r0, r1, r2, r3}     ; 020D72C8 0f0085e8
	mov      r0, r6                   ; 020D72CC 0600a0e1
	ldm      r5, {r1, r2, r3}         ; 020D72D0 0e0095e8
	bl       Sub_020BBA54             ; 020D72D4 de91ffeb
	mov      r0, r8                   ; 020D72D8 0800a0e1
	bl       Sub_020D741C             ; 020D72DC 4e0000eb
	ldr      r0, [r8, #0x8c]          ; 020D72E0 8c0098e5
	ldr      r0, [r0, #0x1d4]         ; 020D72E4 d40190e5
	tst      r0, #1                   ; 020D72E8 010010e3
	cmpeq    r4, #0                   ; 020D72EC 00005403
	bne      .loc_020D72FC            ; 020D72F0 0100001a
	mov      r0, #0                   ; 020D72F4 0000a0e3
	bl       Sub_0208C1D4             ; 020D72F8 b5d3feeb
.loc_020D72FC:
	ldr      r1, [r8, #0x8c]          ; 020D72FC 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020D7300 d40191e5
	bic      r0, r0, #1               ; 020D7304 0100c0e3
	str      r0, [r1, #0x1d4]         ; 020D7308 d40181e5
	add      sp, sp, #0x14            ; 020D730C 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020D7310 f887bde8
	.word    0x2AAAAAAB          ; 020D7314


Sub_020D7318::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D7318, 0x24 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020D7318 f0412de9
	mov      r7, r0                   ; 020D731C 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D7320 8c0097e5
	mov      r1, #0x12                ; 020D7324 1210a0e3
	add      r0, r0, #0x200           ; 020D7328 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D732C f801d0e1
	mov      r5, #0                   ; 020D7330 0050a0e3
	smulbb   r0, r0, r1               ; 020D7334 800160e1
	lsl      r4, r0, #0x10            ; 020D7338 0048a0e1


Sub_020D733C::
; General logic (not yet identified)
; arm at 0x020D733C, 0x3C bytes
; calls: Sub_020B8EF8, Sub_020D733C
; called from 1 known site(s)
	.arm
	ldr      r1, [r7, #0x8c]          ; 020D733C 8c1097e5
	add      r0, r5, r4, asr #16      ; 020D7340 440885e0
	add      r2, r1, r5, lsl #2       ; 020D7344 052181e0
	add      r0, r0, #1               ; 020D7348 010080e2
	lsl      r1, r0, #0x10            ; 020D734C 0018a0e1
	ldr      r0, [r2, #0x124]         ; 020D7350 240192e5
	asr      r1, r1, #0x10            ; 020D7354 4118a0e1
	bl       Sub_020B8EF8             ; 020D7358 e686ffeb
	add      r0, r5, #1               ; 020D735C 010085e2
	lsl      r0, r0, #0x10            ; 020D7360 0008a0e1
	asr      r5, r0, #0x10            ; 020D7364 4058a0e1
	cmp      r5, #0x12                ; 020D7368 120055e3
	blt      Sub_020D733C             ; 020D736C f2ffffba
	mov      r6, #0                   ; 020D7370 0060a0e3
	mov      r5, #2                   ; 020D7374 0250a0e3


Sub_020D7378::
; General logic (not yet identified)
; arm at 0x020D7378, 0xA4 bytes
; calls: Sub_020AE7F8, ObjFlagsSet, Sub_020DC430, ObjDestroy, Thunk_020DC40C, Sub_020B806C, Sub_020D7378
; called from 1 known site(s)
	.arm
	add      r0, r6, r4, asr #16      ; 020D7378 440886e0
	lsl      r0, r0, #0x10            ; 020D737C 0008a0e1
	asr      r0, r0, #0x10            ; 020D7380 4008a0e1
	bl       Sub_020AE7F8             ; 020D7384 1b5dffeb
	ldrb     r0, [r0, #1]             ; 020D7388 0100d0e5
	cmp      r0, #0                   ; 020D738C 000050e3
	ldr      r0, [r7, #0x8c]          ; 020D7390 8c0097e5
	bne      .loc_020D73AC            ; 020D7394 0400001a
	add      r0, r0, r6, lsl #2       ; 020D7398 060180e0
	ldr      r0, [r0, #0x3c]          ; 020D739C 3c0090e5
	mov      r1, r5                   ; 020D73A0 0510a0e1
	bl       ObjFlagsSet              ; 020D73A4 36b7feeb
	b        .loc_020D7404            ; 020D73A8 150000ea
.loc_020D73AC:
	add      r0, r0, #0x200           ; 020D73AC 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D73B0 f801d0e1
	add      r0, r0, r6, lsl #2       ; 020D73B4 060180e0
	bl       Sub_020DC430             ; 020D73B8 1c1400eb
	ldr      r1, [r7, #0x8c]          ; 020D73BC 8c1097e5
	mov      r8, r0                   ; 020D73C0 0080a0e1
	add      r0, r1, r6, lsl #2       ; 020D73C4 060181e0
	ldr      r0, [r0, #0x3c]          ; 020D73C8 3c0090e5
	bl       ObjDestroy               ; 020D73CC 74b6feeb
	add      r0, r6, #7               ; 020D73D0 070086e2
	bl       Thunk_020DC40C           ; 020D73D4 0c1400eb
	ldr      r1, [r7, #0x20]          ; 020D73D8 201097e5
	ldr      r2, [r7, #0x30]          ; 020D73DC 302097e5
	lsl      r1, r1, #0x10            ; 020D73E0 0118a0e1
	lsl      r2, r2, #0x10            ; 020D73E4 0228a0e1
	mov      r3, r8                   ; 020D73E8 0830a0e1
	asr      r1, r1, #0x10            ; 020D73EC 4118a0e1
	asr      r2, r2, #0x10            ; 020D73F0 4228a0e1
	bl       Sub_020B806C             ; 020D73F4 1c83ffeb
	ldr      r1, [r7, #0x8c]          ; 020D73F8 8c1097e5
	add      r1, r1, r6, lsl #2       ; 020D73FC 061181e0
	str      r0, [r1, #0x3c]          ; 020D7400 3c0081e5
.loc_020D7404:
	add      r0, r6, #1               ; 020D7404 010086e2
	lsl      r0, r0, #0x10            ; 020D7408 0008a0e1
	asr      r6, r0, #0x10            ; 020D740C 4068a0e1
	cmp      r6, #0x12                ; 020D7410 120056e3
	blt      Sub_020D7378             ; 020D7414 d7ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 020D7418 f081bde8


Sub_020D741C::
; Uses multiply instructions
; arm at 0x020D741C, 0x40 bytes
; calls: ObjSetPosition
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020D741C 08402de9
	ldr      ip, [r0, #0x8c]          ; 020D7420 8cc090e5
	mov      r1, #0x28                ; 020D7424 2810a0e3
	add      r0, ip, #0x100           ; 020D7428 010c8ce2
	ldrsh    r2, [r0, #0xea]          ; 020D742C fa2ed0e1
	ldrsh    r3, [r0, #0xe8]          ; 020D7430 f83ed0e1
	ldr      r0, [ip, #0x38]          ; 020D7434 38009ce5
	smulbb   r2, r2, r1               ; 020D7438 820162e1
	lsl      r1, r3, #0x15            ; 020D743C 831aa0e1
	lsl      r2, r2, #0x10            ; 020D7440 0228a0e1
	asr      r1, r1, #0x10            ; 020D7444 4118a0e1
	asr      r2, r2, #0x10            ; 020D7448 4228a0e1
	add      r1, r1, #0x30            ; 020D744C 301081e2
	add      r2, r2, #0x30            ; 020D7450 302082e2
	bl       ObjSetPosition           ; 020D7454 82b6feeb
	pop      {r3, pc}                 ; 020D7458 0880bde8


Sub_020D745C::
; General logic (not yet identified)
; arm at 0x020D745C, 0x20 bytes
; calls: Sub_020AE7F8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020D745C 10402de9
	mov      r4, #0                   ; 020D7460 0040a0e3
	bl       Sub_020AE7F8             ; 020D7464 e35cffeb
	ldrb     r0, [r0, #1]             ; 020D7468 0100d0e5
	cmp      r0, #0                   ; 020D746C 000050e3
	movne    r4, #1                   ; 020D7470 0140a013
	mov      r0, r4                   ; 020D7474 0400a0e1
	pop      {r4, pc}                 ; 020D7478 1080bde8


Sub_020D747C::
; General logic (not yet identified)
; arm at 0x020D747C, 0x30 bytes
; calls: SpeciesGetInfo
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020D747C 08402de9
	bl       SpeciesGetInfo           ; 020D7480 d454ffeb
	cmp      r0, #0                   ; 020D7484 000050e3
	moveq    r0, #0                   ; 020D7488 0000a003
	popeq    {r3, pc}                 ; 020D748C 0880bd08
	ldr      r1, [r0]                 ; 020D7490 001090e5
	mov      r0, #0                   ; 020D7494 0000a0e3
	ldr      ip, [r1, #0x34]          ; 020D7498 34c091e5
	cmp      ip, #0                   ; 020D749C 00005ce3
	popeq    {r3, pc}                 ; 020D74A0 0880bd08
	mov      r3, r0                   ; 020D74A4 0030a0e1
	mvn      r2, #0                   ; 020D74A8 0020e0e3


Sub_020D74AC::
; General logic (not yet identified)
; arm at 0x020D74AC, 0x30 bytes
; calls: Sub_020D74AC
; called from 1 known site(s)
	.arm
	add      r1, ip, r3, lsl #2       ; 020D74AC 03118ce0
	ldrsh    r1, [r1, #0x12]          ; 020D74B0 f211d1e1
	cmp      r1, r2                   ; 020D74B4 020051e1
	add      r1, r3, #1               ; 020D74B8 011083e2
	addne    r0, r0, #1               ; 020D74BC 01008012
	lsl      r1, r1, #0x10            ; 020D74C0 0118a0e1
	lslne    r0, r0, #0x10            ; 020D74C4 0008a011
	asr      r3, r1, #0x10            ; 020D74C8 4138a0e1
	asrne    r0, r0, #0x10            ; 020D74CC 4008a011
	cmp      r3, #4                   ; 020D74D0 040053e3
	blt      Sub_020D74AC             ; 020D74D4 f4ffffba
	pop      {r3, pc}                 ; 020D74D8 0880bde8


Sub_020D74DC::
; General logic (not yet identified)
; arm at 0x020D74DC, 0x1B0 bytes
; calls: Sub_020DC48C, Sub_020C7E50, Sub_020DC4D4, Sub_020B802C, ResourceRefAcquire, Thunk_020DC4C4, Sub_020B8320, UiObjSlotsResetOrFree ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020D74DC f0412de9
	sub      sp, sp, #8               ; 020D74E0 08d04de2
	mov      r8, r0                   ; 020D74E4 0080a0e1
	ldr      r0, [r8, #0x8c]          ; 020D74E8 8c0098e5
	mov      r6, #1                   ; 020D74EC 0160a0e3
	add      r0, r0, #0x200           ; 020D74F0 020c80e2
	mov      r7, #0                   ; 020D74F4 0070a0e3
	strh     r7, [r0, #0x18]          ; 020D74F8 b871c0e1
	ldr      r1, [r8, #0x8c]          ; 020D74FC 8c1098e5
	mov      r0, r6                   ; 020D7500 0600a0e1
	add      r1, r1, #0x200           ; 020D7504 021c81e2
	strh     r7, [r1, #0x1a]          ; 020D7508 ba71c1e1
	bl       Sub_020DC48C             ; 020D750C de1300eb
	mov      r1, r0                   ; 020D7510 0010a0e1
	mov      r0, r8                   ; 020D7514 0800a0e1
	mov      r2, r6                   ; 020D7518 0620a0e1
	bl       Sub_020C7E50             ; 020D751C 4bc2ffeb
	mov      r5, #3                   ; 020D7520 0350a0e3
	mov      r0, r5                   ; 020D7524 0500a0e1
	bl       Sub_020DC4D4             ; 020D7528 e91300eb
	sub      r4, r5, #4               ; 020D752C 044045e2
	str      r4, [sp]                 ; 020D7530 00408de5
	str      r4, [sp, #4]             ; 020D7534 04408de5
	ldr      r1, [r8, #0x20]          ; 020D7538 201098e5
	ldr      r2, [r8, #0x24]          ; 020D753C 242098e5
	lsl      r1, r1, #0x10            ; 020D7540 0118a0e1
	asr      r1, r1, #0x10            ; 020D7544 4118a0e1
	lsl      r2, r2, #0x10            ; 020D7548 0228a0e1
	asr      r2, r2, #0x10            ; 020D754C 4228a0e1
	ldr      r3, [r8, #0x28]          ; 020D7550 283098e5
	lsl      r3, r3, #0x10            ; 020D7554 0338a0e1
	asr      r3, r3, #0x10            ; 020D7558 4338a0e1
	bl       Sub_020B802C             ; 020D755C b282ffeb
	mov      r0, #4                   ; 020D7560 0400a0e3
	bl       Sub_020DC4D4             ; 020D7564 da1300eb
	str      r4, [sp]                 ; 020D7568 00408de5
	str      r4, [sp, #4]             ; 020D756C 04408de5
	ldr      r1, [r8, #0x20]          ; 020D7570 201098e5
	ldr      r2, [r8, #0x24]          ; 020D7574 242098e5
	lsl      r1, r1, #0x10            ; 020D7578 0118a0e1
	asr      r1, r1, #0x10            ; 020D757C 4118a0e1
	lsl      r2, r2, #0x10            ; 020D7580 0228a0e1
	asr      r2, r2, #0x10            ; 020D7584 4228a0e1
	ldr      r3, [r8, #0x28]          ; 020D7588 283098e5
	lsl      r3, r3, #0x10            ; 020D758C 0338a0e1
	asr      r3, r3, #0x10            ; 020D7590 4338a0e1
	bl       Sub_020B802C             ; 020D7594 a482ffeb
	mov      r0, r7                   ; 020D7598 0700a0e1
	bl       ResourceRefAcquire       ; 020D759C e2c5feeb
	mov      r0, r5                   ; 020D75A0 0500a0e1
	bl       ResourceRefAcquire       ; 020D75A4 e0c5feeb
	mov      r0, r6                   ; 020D75A8 0600a0e1
	bl       ResourceRefAcquire       ; 020D75AC dec5feeb
	mov      r0, #5                   ; 020D75B0 0500a0e3
	bl       Thunk_020DC4C4           ; 020D75B4 c21300eb
	mov      r1, r0                   ; 020D75B8 0010a0e1
	ldr      r0, [r8, #0x28]          ; 020D75BC 280098e5
	lsl      r0, r0, #0x10            ; 020D75C0 0008a0e1
	asr      r0, r0, #0x10            ; 020D75C4 4008a0e1
	str      r0, [sp]                 ; 020D75C8 00008de5
	ldr      r0, [r8, #0x8c]          ; 020D75CC 8c0098e5
	ldr      r2, [r8, #0x20]          ; 020D75D0 202098e5
	ldr      r0, [r0, #8]             ; 020D75D4 080090e5
	lsl      r2, r2, #0x10            ; 020D75D8 0228a0e1
	asr      r2, r2, #0x10            ; 020D75DC 4228a0e1
	ldr      r3, [r8, #0x24]          ; 020D75E0 243098e5
	sub      r3, r3, #1               ; 020D75E4 013043e2
	lsl      r3, r3, #0x10            ; 020D75E8 0338a0e1
	asr      r3, r3, #0x10            ; 020D75EC 4338a0e1
	bl       Sub_020B8320             ; 020D75F0 4a83ffeb
	mov      r0, #6                   ; 020D75F4 0600a0e3
	bl       Thunk_020DC4C4           ; 020D75F8 b11300eb
	mov      r1, r0                   ; 020D75FC 0010a0e1
	ldr      r0, [r8, #0x28]          ; 020D7600 280098e5
	lsl      r0, r0, #0x10            ; 020D7604 0008a0e1
	asr      r0, r0, #0x10            ; 020D7608 4008a0e1
	str      r0, [sp]                 ; 020D760C 00008de5
	ldr      r0, [r8, #0x8c]          ; 020D7610 8c0098e5
	ldr      r2, [r8, #0x20]          ; 020D7614 202098e5
	ldr      r0, [r0, #0xc]           ; 020D7618 0c0090e5
	lsl      r2, r2, #0x10            ; 020D761C 0228a0e1
	asr      r2, r2, #0x10            ; 020D7620 4228a0e1
	ldr      r3, [r8, #0x24]          ; 020D7624 243098e5
	sub      r3, r3, #1               ; 020D7628 013043e2
	lsl      r3, r3, #0x10            ; 020D762C 0338a0e1
	asr      r3, r3, #0x10            ; 020D7630 4338a0e1
	bl       Sub_020B8320             ; 020D7634 3983ffeb
	mov      r0, r8                   ; 020D7638 0800a0e1
	mov      r1, r7                   ; 020D763C 0710a0e1
	bl       UiObjSlotsResetOrFree    ; 020D7640 41bdffeb
	mov      r0, #0xb                 ; 020D7644 0b00a0e3
	bl       Thunk_020DC4A0           ; 020D7648 941300eb
	mov      r1, r0                   ; 020D764C 0010a0e1
	mov      r0, r8                   ; 020D7650 0800a0e1
	mov      r2, #0x1a                ; 020D7654 1a20a0e3
	bl       Sub_020C6D20             ; 020D7658 b0bdffeb
	mov      r0, r8                   ; 020D765C 0800a0e1
	mov      r1, r6                   ; 020D7660 0610a0e1
	bl       UiMsgSlotLoad            ; 020D7664 9cc2ffeb
	mov      r0, r8                   ; 020D7668 0800a0e1
	bl       Sub_020C879C             ; 020D766C 4ac4ffeb
	mov      r0, r8                   ; 020D7670 0800a0e1
	mov      r1, r7                   ; 020D7674 0710a0e1
	mov      r2, r6                   ; 020D7678 0620a0e1
	bl       Sub_020D77B0             ; 020D767C 4b0000eb
	add      sp, sp, #8               ; 020D7680 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020D7684 f081bde8
	.word    0xE12FFF1E          ; 020D7688


Sub_020D768C::
; General logic (not yet identified)
; arm at 0x020D768C, 0xC0 bytes
; calls: TaskGetCurrent, Sub_020B8308, ResourceRefRelease, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D768C 38402de9
	bl       TaskGetCurrent           ; 020D7690 aa86feeb
	mov      r4, r0                   ; 020D7694 0040a0e1
	ldr      r1, [r4, #0x8c]          ; 020D7698 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D769C d40191e5
	tst      r0, #1                   ; 020D76A0 010010e3
	beq      .loc_020D76D4            ; 020D76A4 0a00000a
	ldr      r0, [r1]                 ; 020D76A8 000091e5
	bl       Sub_020B8308             ; 020D76AC 1583ffeb
	ldr      r0, [r4, #0x8c]          ; 020D76B0 8c0094e5
	ldr      r0, [r0, #0x10]          ; 020D76B4 100090e5
	bl       Sub_020B8308             ; 020D76B8 1283ffeb
	ldr      r0, [r4, #0x8c]          ; 020D76BC 8c0094e5
	ldr      r0, [r0, #0x14]          ; 020D76C0 140090e5
	bl       Sub_020B8308             ; 020D76C4 0f83ffeb
	ldr      r0, [r4, #0x8c]          ; 020D76C8 8c0094e5
	ldr      r0, [r0, #0x18]          ; 020D76CC 180090e5
	bl       Sub_020B8308             ; 020D76D0 0c83ffeb
.loc_020D76D4:
	ldr      r1, [r4, #0x8c]          ; 020D76D4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D76D8 d40191e5
	tst      r0, #2                   ; 020D76DC 020010e3
	beq      .loc_020D76EC            ; 020D76E0 0100000a
	ldr      r0, [r1, #4]             ; 020D76E4 040091e5
	bl       Sub_020B8308             ; 020D76E8 0683ffeb
.loc_020D76EC:
	ldr      r0, [r4, #0x8c]          ; 020D76EC 8c0094e5
	ldr      r0, [r0, #8]             ; 020D76F0 080090e5
	bl       Sub_020B8308             ; 020D76F4 0383ffeb
	ldr      r0, [r4, #0x8c]          ; 020D76F8 8c0094e5
	ldr      r0, [r0, #0xc]           ; 020D76FC 0c0090e5
	bl       Sub_020B8308             ; 020D7700 0083ffeb
	mov      r0, #0                   ; 020D7704 0000a0e3
	bl       ResourceRefRelease       ; 020D7708 a5c5feeb
	mov      r0, #3                   ; 020D770C 0300a0e3
	bl       ResourceRefRelease       ; 020D7710 a3c5feeb
	mov      r5, #1                   ; 020D7714 0150a0e3
	mov      r0, r5                   ; 020D7718 0500a0e1
	bl       ResourceRefRelease       ; 020D771C a0c5feeb
	mov      r0, r4                   ; 020D7720 0400a0e1
	mov      r1, r5                   ; 020D7724 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020D7728 07bdffeb
	mov      r0, r4                   ; 020D772C 0400a0e1
	mov      r1, r5                   ; 020D7730 0510a0e1
	bl       Sub_020C7EFC             ; 020D7734 f0c1ffeb
	mov      r0, r4                   ; 020D7738 0400a0e1
	mov      r1, r5                   ; 020D773C 0510a0e1
	bl       UiMsgSlotFree            ; 020D7740 79c2ffeb
	pop      {r3, r4, r5, pc}         ; 020D7744 3880bde8
	.word    0xE92D000F          ; 020D7748


Sub_020D774C::
; General logic (not yet identified)
; arm at 0x020D774C, 0x64 bytes
; calls: Sub_020D77B0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D774C 08402de9
	ldr      r1, [sp, #0xc]           ; 020D7750 0c109de5
	ldrsh    ip, [sp, #0x16]          ; 020D7754 f6c1dde1
	cmp      r1, #7                   ; 020D7758 070051e3
	ldrsh    r1, [sp, #0x14]          ; 020D775C f411dde1
	popne    {r3, lr}                 ; 020D7760 0840bd18
	addne    sp, sp, #0x10            ; 020D7764 10d08d12
	bxne     lr                       ; 020D7768 1eff2f11
	ldr      r3, [r0, #0x8c]          ; 020D776C 8c3090e5
	mov      r2, #0                   ; 020D7770 0020a0e3
	add      r3, r3, #0x200           ; 020D7774 023c83e2
	strh     ip, [r3, #0x18]          ; 020D7778 b8c1c3e1
	ldr      r3, [r0, #0x8c]          ; 020D777C 8c3090e5
	add      r3, r3, #0x200           ; 020D7780 023c83e2
	ldrsh    ip, [r3, #0x1a]          ; 020D7784 fac1d3e1
	strh     r1, [r3, #0x1a]          ; 020D7788 ba11c3e1
	ldr      r3, [r0, #0x8c]          ; 020D778C 8c3090e5
	add      r3, r3, #0x200           ; 020D7790 023c83e2
	ldrsh    r3, [r3, #0x1a]          ; 020D7794 fa31d3e1
	cmp      ip, r3                   ; 020D7798 03005ce1
	movne    r2, #1                   ; 020D779C 0120a013
	bl       Sub_020D77B0             ; 020D77A0 020000eb
	pop      {r3, lr}                 ; 020D77A4 0840bde8
	add      sp, sp, #0x10            ; 020D77A8 10d08de2
	bx       lr                       ; 020D77AC 1eff2fe1


Sub_020D77B0::
; Leaf function (calls nothing)
; arm at 0x020D77B0, 0x20 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020D77B0 f0432de9
	sub      sp, sp, #0xc             ; 020D77B4 0cd04de2
	mov      r8, #0                   ; 020D77B8 0080a0e3
	mov      r6, r0                   ; 020D77BC 0060a0e1
	mov      r5, r1                   ; 020D77C0 0150a0e1
	mov      r4, r2                   ; 020D77C4 0240a0e1
	mov      sb, r8                   ; 020D77C8 0890a0e1
	mov      r7, #2                   ; 020D77CC 0270a0e3


Sub_020D77D0::
; General logic (not yet identified)
; arm at 0x020D77D0, 0x30 bytes
; calls: ObjFlagsSet, Sub_020D77D0
; called from 1 known site(s)
	.arm
	ldr      r0, [r6, #0x8c]          ; 020D77D0 8c0096e5
	mov      r1, r7                   ; 020D77D4 0710a0e1
	add      r0, r0, sb, lsl #2       ; 020D77D8 090180e0
	ldr      r0, [r0, #0x28]          ; 020D77DC 280090e5
	bl       ObjFlagsSet              ; 020D77E0 27b6feeb
	add      r0, sb, #1               ; 020D77E4 010089e2
	lsl      r0, r0, #0x10            ; 020D77E8 0008a0e1
	asr      sb, r0, #0x10            ; 020D77EC 4098a0e1
	cmp      sb, #0xa                 ; 020D77F0 0a0059e3
	blt      Sub_020D77D0             ; 020D77F4 f5ffffba
	mov      sb, #0                   ; 020D77F8 0090a0e3
	mov      r7, #2                   ; 020D77FC 0270a0e3


Sub_020D7800::
; General logic (not yet identified)
; arm at 0x020D7800, 0x5E4 bytes
; calls: ObjFlagsSet, Sub_020D7800, Sub_020AE81C, Sub_020A513C, Sub_020B8308, GfxDrawClipped, Thunk_020DC4C4, Sub_020B8320 ...
; called from 1 known site(s)
	.arm
	ldr      r0, [r6, #0x8c]          ; 020D7800 8c0096e5
	mov      r1, r7                   ; 020D7804 0710a0e1
	add      r0, r0, sb, lsl #2       ; 020D7808 090180e0
	ldr      r0, [r0, #0x50]          ; 020D780C 500090e5
	bl       ObjFlagsSet              ; 020D7810 1bb6feeb
	ldr      r0, [r6, #0x8c]          ; 020D7814 8c0096e5
	mov      r1, r7                   ; 020D7818 0710a0e1
	add      r0, r0, sb, lsl #2       ; 020D781C 090180e0
	ldr      r0, [r0, #0x70]          ; 020D7820 700090e5
	bl       ObjFlagsSet              ; 020D7824 16b6feeb
	add      r0, sb, #1               ; 020D7828 010089e2
	lsl      r0, r0, #0x10            ; 020D782C 0008a0e1
	asr      sb, r0, #0x10            ; 020D7830 4098a0e1
	cmp      sb, #8                   ; 020D7834 080059e3
	blt      Sub_020D7800             ; 020D7838 f0ffffba
	bl       Sub_020AE81C             ; 020D783C f65bffeb
	cmp      r0, #0                   ; 020D7840 000050e3
	addeq    sp, sp, #0xc             ; 020D7844 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 020D7848 f083bd08
	; ptr 0x0215AE7C
	ldr      r1, [pc, #0x570]         ; 020D784C 70159fe5
	mov      r0, r8                   ; 020D7850 0800a0e1
	bl       Sub_020A513C             ; 020D7854 3836ffeb
	ldr      r1, [r6, #0x8c]          ; 020D7858 8c1096e5
	cmp      r5, #0                   ; 020D785C 000055e3
	ldr      r0, [r1, #0x1d4]         ; 020D7860 d40191e5
	bne      .loc_020D7B28            ; 020D7864 af00001a
	tst      r0, #2                   ; 020D7868 020010e3
	beq      .loc_020D78B0            ; 020D786C 0f00000a
	ldr      r0, [r1, #4]             ; 020D7870 040091e5
	bl       Sub_020B8308             ; 020D7874 a382ffeb
	ldr      r3, [r6, #0x8c]          ; 020D7878 8c3096e5
	mov      r1, #0x1c                ; 020D787C 1c10a0e3
	ldr      r2, [r3, #0x1d4]         ; 020D7880 d42193e5
	mov      r0, #0xa                 ; 020D7884 0a00a0e3
	bic      r2, r2, #2               ; 020D7888 0220c2e3
	str      r2, [r3, #0x1d4]         ; 020D788C d42183e5
	str      r1, [sp]                 ; 020D7890 00108de5
	stmib    sp, {r0, r8}             ; 020D7894 01018de9
	ldr      r1, [r6, #0x24]          ; 020D7898 241096e5
	ldr      r0, [r6, #0x20]          ; 020D789C 200096e5
	mov      r2, r7                   ; 020D78A0 0720a0e1
	sub      r1, r1, #1               ; 020D78A4 011041e2
	mov      r3, #7                   ; 020D78A8 0730a0e3
	bl       GfxDrawClipped           ; 020D78AC 1097feeb
.loc_020D78B0:
	ldr      r0, [r6, #0x8c]          ; 020D78B0 8c0096e5
	ldr      r0, [r0, #0x1d4]         ; 020D78B4 d40190e5
	tst      r0, #1                   ; 020D78B8 010010e3
	bne      .loc_020D79E0            ; 020D78BC 4700001a
	mov      r0, #3                   ; 020D78C0 0300a0e3
	bl       Thunk_020DC4C4           ; 020D78C4 fe1200eb
	ldr      r2, [r6, #0x28]          ; 020D78C8 282096e5
	mov      r1, r0                   ; 020D78CC 0010a0e1
	lsl      r0, r2, #0x10            ; 020D78D0 0208a0e1
	asr      r0, r0, #0x10            ; 020D78D4 4008a0e1
	str      r0, [sp]                 ; 020D78D8 00008de5
	ldr      r0, [r6, #0x24]          ; 020D78DC 240096e5
	ldr      r7, [r6, #0x8c]          ; 020D78E0 8c7096e5
	ldr      r2, [r6, #0x20]          ; 020D78E4 202096e5
	sub      r0, r0, #1               ; 020D78E8 010040e2
	lsl      r2, r2, #0x10            ; 020D78EC 0228a0e1
	lsl      r3, r0, #0x10            ; 020D78F0 0038a0e1
	ldr      r0, [r7]                 ; 020D78F4 000097e5
	asr      r2, r2, #0x10            ; 020D78F8 4228a0e1
	asr      r3, r3, #0x10            ; 020D78FC 4338a0e1
	bl       Sub_020B8320             ; 020D7900 8682ffeb
	mov      r0, #7                   ; 020D7904 0700a0e3
	bl       Thunk_020DC4C4           ; 020D7908 ed1200eb
	mov      r1, r0                   ; 020D790C 0010a0e1
	ldr      r0, [r6, #0x28]          ; 020D7910 280096e5
	lsl      r0, r0, #0x10            ; 020D7914 0008a0e1
	asr      r0, r0, #0x10            ; 020D7918 4008a0e1
	str      r0, [sp]                 ; 020D791C 00008de5
	ldr      r0, [r6, #0x8c]          ; 020D7920 8c0096e5
	ldr      r2, [r6, #0x20]          ; 020D7924 202096e5
	ldr      r0, [r0, #0x10]          ; 020D7928 100090e5
	lsl      r2, r2, #0x10            ; 020D792C 0228a0e1
	asr      r2, r2, #0x10            ; 020D7930 4228a0e1
	ldr      r3, [r6, #0x24]          ; 020D7934 243096e5
	sub      r3, r3, #1               ; 020D7938 013043e2
	lsl      r3, r3, #0x10            ; 020D793C 0338a0e1
	asr      r3, r3, #0x10            ; 020D7940 4338a0e1
	bl       Sub_020B8320             ; 020D7944 7582ffeb
	mov      r0, #8                   ; 020D7948 0800a0e3
	bl       Thunk_020DC4C4           ; 020D794C dc1200eb
	mov      r1, r0                   ; 020D7950 0010a0e1
	ldr      r0, [r6, #0x28]          ; 020D7954 280096e5
	lsl      r0, r0, #0x10            ; 020D7958 0008a0e1
	asr      r0, r0, #0x10            ; 020D795C 4008a0e1
	str      r0, [sp]                 ; 020D7960 00008de5
	ldr      r0, [r6, #0x8c]          ; 020D7964 8c0096e5
	ldr      r2, [r6, #0x20]          ; 020D7968 202096e5
	ldr      r0, [r0, #0x14]          ; 020D796C 140090e5
	lsl      r2, r2, #0x10            ; 020D7970 0228a0e1
	asr      r2, r2, #0x10            ; 020D7974 4228a0e1
	ldr      r3, [r6, #0x24]          ; 020D7978 243096e5
	sub      r3, r3, #1               ; 020D797C 013043e2
	lsl      r3, r3, #0x10            ; 020D7980 0338a0e1
	asr      r3, r3, #0x10            ; 020D7984 4338a0e1
	bl       Sub_020B8320             ; 020D7988 6482ffeb
	mov      r0, #9                   ; 020D798C 0900a0e3
	bl       Thunk_020DC4C4           ; 020D7990 cb1200eb
	mov      r1, r0                   ; 020D7994 0010a0e1
	ldr      r0, [r6, #0x28]          ; 020D7998 280096e5
	lsl      r0, r0, #0x10            ; 020D799C 0008a0e1
	asr      r0, r0, #0x10            ; 020D79A0 4008a0e1
	str      r0, [sp]                 ; 020D79A4 00008de5
	ldr      r0, [r6, #0x8c]          ; 020D79A8 8c0096e5
	ldr      r2, [r6, #0x20]          ; 020D79AC 202096e5
	ldr      r0, [r0, #0x18]          ; 020D79B0 180090e5
	lsl      r2, r2, #0x10            ; 020D79B4 0228a0e1
	asr      r2, r2, #0x10            ; 020D79B8 4228a0e1
	ldr      r3, [r6, #0x24]          ; 020D79BC 243096e5
	sub      r3, r3, #1               ; 020D79C0 013043e2
	lsl      r3, r3, #0x10            ; 020D79C4 0338a0e1
	asr      r3, r3, #0x10            ; 020D79C8 4338a0e1
	bl       Sub_020B8320             ; 020D79CC 5382ffeb
	ldr      r1, [r6, #0x8c]          ; 020D79D0 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020D79D4 d40191e5
	orr      r0, r0, #1               ; 020D79D8 010080e3
	str      r0, [r1, #0x1d4]         ; 020D79DC d40181e5
.loc_020D79E0:
	ldr      r0, [r6, #0x8c]          ; 020D79E0 8c0096e5
	ldr      r0, [r0]                 ; 020D79E4 000090e5
	bl       Sub_020892D0             ; 020D79E8 38c6feeb
	ldr      r0, [r6, #0x8c]          ; 020D79EC 8c0096e5
	ldr      r0, [r0, #8]             ; 020D79F0 080090e5
	bl       Sub_020892D0             ; 020D79F4 35c6feeb
	ldr      r0, [r6, #0x8c]          ; 020D79F8 8c0096e5
	ldr      r0, [r0, #0xc]           ; 020D79FC 0c0090e5
	bl       Sub_020892D0             ; 020D7A00 32c6feeb
	ldr      r0, [r6, #0x8c]          ; 020D7A04 8c0096e5
	ldr      r0, [r0, #0x10]          ; 020D7A08 100090e5
	bl       Sub_020892D0             ; 020D7A0C 2fc6feeb
	ldr      r0, [r6, #0x8c]          ; 020D7A10 8c0096e5
	ldr      r0, [r0, #0x14]          ; 020D7A14 140090e5
	bl       Sub_020892D0             ; 020D7A18 2cc6feeb
	ldr      r0, [r6, #0x8c]          ; 020D7A1C 8c0096e5
	ldr      r0, [r0, #0x18]          ; 020D7A20 180090e5
	bl       Sub_020892D0             ; 020D7A24 29c6feeb
	ldr      r0, [r6, #0x8c]          ; 020D7A28 8c0096e5
	; ptr 0x0215AE80
	ldr      r2, [pc, #0x394]         ; 020D7A2C 94239fe5
	ldr      sb, [r0]                 ; 020D7A30 009090e5
	mvn      r7, #0                   ; 020D7A34 0070e0e3
	str      r7, [sp]                 ; 020D7A38 00708de5
	str      r2, [sp, #4]             ; 020D7A3C 04208de5
	mov      r1, r8                   ; 020D7A40 0810a0e1
	mov      r0, sb                   ; 020D7A44 0900a0e1
	mov      r2, r8                   ; 020D7A48 0820a0e1
	mov      r3, r8                   ; 020D7A4C 0830a0e1
	bl       Sub_0208927C             ; 020D7A50 09c6feeb
	mov      r0, sb                   ; 020D7A54 0900a0e1
	bl       Sub_020892A4             ; 020D7A58 11c6feeb
	ldr      r0, [r6, #0x8c]          ; 020D7A5C 8c0096e5
	; ptr 0x0215AE84
	ldr      r3, [pc, #0x364]         ; 020D7A60 64339fe5
	ldr      sb, [r0, #0xc]           ; 020D7A64 0c9090e5
	mov      r1, r8                   ; 020D7A68 0810a0e1
	str      r7, [sp]                 ; 020D7A6C 00708de5
	str      r3, [sp, #4]             ; 020D7A70 04308de5
	mov      r2, r8                   ; 020D7A74 0820a0e1
	mov      r0, sb                   ; 020D7A78 0900a0e1
	mov      r3, r8                   ; 020D7A7C 0830a0e1
	bl       Sub_0208927C             ; 020D7A80 fdc5feeb
	mov      r0, sb                   ; 020D7A84 0900a0e1
	bl       Sub_020892A4             ; 020D7A88 05c6feeb
	ldr      r0, [r6, #0x8c]          ; 020D7A8C 8c0096e5
	; ptr 0x0215AE88
	ldr      r3, [pc, #0x338]         ; 020D7A90 38339fe5
	ldr      sb, [r0, #0x10]          ; 020D7A94 109090e5
	mov      r1, r8                   ; 020D7A98 0810a0e1
	str      r7, [sp]                 ; 020D7A9C 00708de5
	str      r3, [sp, #4]             ; 020D7AA0 04308de5
	mov      r2, r8                   ; 020D7AA4 0820a0e1
	mov      r0, sb                   ; 020D7AA8 0900a0e1
	mov      r3, r8                   ; 020D7AAC 0830a0e1
	bl       Sub_0208927C             ; 020D7AB0 f1c5feeb
	mov      r0, sb                   ; 020D7AB4 0900a0e1
	bl       Sub_020892A4             ; 020D7AB8 f9c5feeb
	ldr      r0, [r6, #0x8c]          ; 020D7ABC 8c0096e5
	; ptr 0x0215AE8C
	ldr      r3, [pc, #0x30c]         ; 020D7AC0 0c339fe5
	ldr      sb, [r0, #0x14]          ; 020D7AC4 149090e5
	mov      r1, r8                   ; 020D7AC8 0810a0e1
	str      r7, [sp]                 ; 020D7ACC 00708de5
	str      r3, [sp, #4]             ; 020D7AD0 04308de5
	mov      r2, r8                   ; 020D7AD4 0820a0e1
	mov      r0, sb                   ; 020D7AD8 0900a0e1
	mov      r3, r8                   ; 020D7ADC 0830a0e1
	bl       Sub_0208927C             ; 020D7AE0 e5c5feeb
	mov      r0, sb                   ; 020D7AE4 0900a0e1
	bl       Sub_020892A4             ; 020D7AE8 edc5feeb
	ldr      r0, [r6, #0x8c]          ; 020D7AEC 8c0096e5
	; ptr 0x0215AE90
	ldr      r3, [pc, #0x2e0]         ; 020D7AF0 e0329fe5
	ldr      sb, [r0, #0x18]          ; 020D7AF4 189090e5
	mov      r1, r8                   ; 020D7AF8 0810a0e1
	str      r7, [sp]                 ; 020D7AFC 00708de5
	str      r3, [sp, #4]             ; 020D7B00 04308de5
	mov      r2, r8                   ; 020D7B04 0820a0e1
	mov      r3, r8                   ; 020D7B08 0830a0e1
	mov      r0, sb                   ; 020D7B0C 0900a0e1
	bl       Sub_0208927C             ; 020D7B10 d9c5feeb
	mov      r0, sb                   ; 020D7B14 0900a0e1
	bl       Sub_020892A4             ; 020D7B18 e1c5feeb
	mov      r0, r6                   ; 020D7B1C 0600a0e1
	bl       Sub_020D7DE4             ; 020D7B20 af0000eb
	b        .loc_020D7CCC            ; 020D7B24 680000ea
.loc_020D7B28:
	tst      r0, #1                   ; 020D7B28 010010e3
	beq      .loc_020D7B94            ; 020D7B2C 1800000a
	ldr      r0, [r1]                 ; 020D7B30 000091e5
	bl       Sub_020B8308             ; 020D7B34 f381ffeb
	ldr      r0, [r6, #0x8c]          ; 020D7B38 8c0096e5
	ldr      r0, [r0, #0x10]          ; 020D7B3C 100090e5
	bl       Sub_020B8308             ; 020D7B40 f081ffeb
	ldr      r0, [r6, #0x8c]          ; 020D7B44 8c0096e5
	ldr      r0, [r0, #0x14]          ; 020D7B48 140090e5
	bl       Sub_020B8308             ; 020D7B4C ed81ffeb
	ldr      r0, [r6, #0x8c]          ; 020D7B50 8c0096e5
	ldr      r0, [r0, #0x18]          ; 020D7B54 180090e5
	bl       Sub_020B8308             ; 020D7B58 ea81ffeb
	mov      r2, r7                   ; 020D7B5C 0720a0e1
	ldr      r7, [r6, #0x8c]          ; 020D7B60 8c7096e5
	mov      r1, #0x1c                ; 020D7B64 1c10a0e3
	ldr      r3, [r7, #0x1d4]         ; 020D7B68 d43197e5
	mov      r0, #0xa                 ; 020D7B6C 0a00a0e3
	bic      r3, r3, #1               ; 020D7B70 0130c3e3
	str      r3, [r7, #0x1d4]         ; 020D7B74 d43187e5
	str      r1, [sp]                 ; 020D7B78 00108de5
	stmib    sp, {r0, r8}             ; 020D7B7C 01018de9
	ldr      r1, [r6, #0x24]          ; 020D7B80 241096e5
	ldr      r0, [r6, #0x20]          ; 020D7B84 200096e5
	mov      r3, #7                   ; 020D7B88 0730a0e3
	sub      r1, r1, #1               ; 020D7B8C 011041e2
	bl       GfxDrawClipped           ; 020D7B90 5796feeb
.loc_020D7B94:
	ldr      r0, [r6, #0x8c]          ; 020D7B94 8c0096e5
	ldr      r0, [r0, #0x1d4]         ; 020D7B98 d40190e5
	tst      r0, #2                   ; 020D7B9C 020010e3
	bne      .loc_020D7BF8            ; 020D7BA0 1400001a
	mov      r0, #4                   ; 020D7BA4 0400a0e3
	bl       Thunk_020DC4C4           ; 020D7BA8 451200eb
	ldr      r2, [r6, #0x28]          ; 020D7BAC 282096e5
	mov      r1, r0                   ; 020D7BB0 0010a0e1
	lsl      r0, r2, #0x10            ; 020D7BB4 0208a0e1
	asr      r0, r0, #0x10            ; 020D7BB8 4008a0e1
	str      r0, [sp]                 ; 020D7BBC 00008de5
	ldr      r0, [r6, #0x24]          ; 020D7BC0 240096e5
	ldr      r7, [r6, #0x8c]          ; 020D7BC4 8c7096e5
	ldr      r2, [r6, #0x20]          ; 020D7BC8 202096e5
	sub      r0, r0, #1               ; 020D7BCC 010040e2
	lsl      r2, r2, #0x10            ; 020D7BD0 0228a0e1
	lsl      r3, r0, #0x10            ; 020D7BD4 0038a0e1
	ldr      r0, [r7, #4]             ; 020D7BD8 040097e5
	asr      r2, r2, #0x10            ; 020D7BDC 4228a0e1
	asr      r3, r3, #0x10            ; 020D7BE0 4338a0e1
	bl       Sub_020B8320             ; 020D7BE4 cd81ffeb
	ldr      r1, [r6, #0x8c]          ; 020D7BE8 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020D7BEC d40191e5
	orr      r0, r0, #2               ; 020D7BF0 020080e3
	str      r0, [r1, #0x1d4]         ; 020D7BF4 d40181e5
.loc_020D7BF8:
	ldr      r0, [r6, #0x8c]          ; 020D7BF8 8c0096e5
	ldr      r0, [r0, #4]             ; 020D7BFC 040090e5
	bl       Sub_020892D0             ; 020D7C00 b2c5feeb
	ldr      r0, [r6, #0x8c]          ; 020D7C04 8c0096e5
	ldr      r0, [r0, #8]             ; 020D7C08 080090e5
	bl       Sub_020892D0             ; 020D7C0C afc5feeb
	ldr      r0, [r6, #0x8c]          ; 020D7C10 8c0096e5
	ldr      r0, [r0, #0xc]           ; 020D7C14 0c0090e5
	bl       Sub_020892D0             ; 020D7C18 acc5feeb
	ldr      r0, [r6, #0x8c]          ; 020D7C1C 8c0096e5
	; ptr 0x0215AE94
	ldr      r2, [pc, #0x1b4]         ; 020D7C20 b4219fe5
	ldr      sb, [r0, #4]             ; 020D7C24 049090e5
	mvn      r7, #0                   ; 020D7C28 0070e0e3
	str      r7, [sp]                 ; 020D7C2C 00708de5
	str      r2, [sp, #4]             ; 020D7C30 04208de5
	mov      r1, r8                   ; 020D7C34 0810a0e1
	mov      r0, sb                   ; 020D7C38 0900a0e1
	mov      r2, r8                   ; 020D7C3C 0820a0e1
	mov      r3, r8                   ; 020D7C40 0830a0e1
	bl       Sub_0208927C             ; 020D7C44 8cc5feeb
	mov      r0, sb                   ; 020D7C48 0900a0e1
	bl       Sub_020892A4             ; 020D7C4C 94c5feeb
	ldr      r0, [r6, #0x8c]          ; 020D7C50 8c0096e5
	; ptr 0x0215AE98
	ldr      r3, [pc, #0x184]         ; 020D7C54 84319fe5
	ldr      sb, [r0, #0xc]           ; 020D7C58 0c9090e5
	mov      r1, r8                   ; 020D7C5C 0810a0e1
	str      r7, [sp]                 ; 020D7C60 00708de5
	str      r3, [sp, #4]             ; 020D7C64 04308de5
	mov      r2, r8                   ; 020D7C68 0820a0e1
	mov      r3, r8                   ; 020D7C6C 0830a0e1
	mov      r0, sb                   ; 020D7C70 0900a0e1
	bl       Sub_0208927C             ; 020D7C74 80c5feeb
	mov      r0, sb                   ; 020D7C78 0900a0e1
	bl       Sub_020892A4             ; 020D7C7C 88c5feeb
	cmp      r5, #1                   ; 020D7C80 010055e3
	bne      .loc_020D7C94            ; 020D7C84 0200001a
	mov      r0, r6                   ; 020D7C88 0600a0e1
	bl       Sub_020D7F68             ; 020D7C8C b50000eb
	b        .loc_020D7CCC            ; 020D7C90 0d0000ea
.loc_020D7C94:
	cmp      r5, #2                   ; 020D7C94 020055e3
	bne      .loc_020D7CA8            ; 020D7C98 0200001a
	mov      r0, r6                   ; 020D7C9C 0600a0e1
	bl       Sub_020D8068             ; 020D7CA0 f00000eb
	b        .loc_020D7CCC            ; 020D7CA4 080000ea
.loc_020D7CA8:
	cmp      r5, #3                   ; 020D7CA8 030055e3
	bne      .loc_020D7CBC            ; 020D7CAC 0200001a
	mov      r0, r6                   ; 020D7CB0 0600a0e1
	bl       Sub_020D8270             ; 020D7CB4 6d0100eb
	b        .loc_020D7CCC            ; 020D7CB8 030000ea
.loc_020D7CBC:
	cmp      r5, #4                   ; 020D7CBC 040055e3
	bne      .loc_020D7CCC            ; 020D7CC0 0100001a
	mov      r0, r6                   ; 020D7CC4 0600a0e1
	bl       Sub_020D847C             ; 020D7CC8 eb0100eb
.loc_020D7CCC:
	cmp      r4, #1                   ; 020D7CCC 010054e3
	bne      .loc_020D7D58            ; 020D7CD0 2000001a
	sub      r0, r5, #2               ; 020D7CD4 020045e2
	lsl      r0, r0, #0x10            ; 020D7CD8 0008a0e1
	asr      r0, r0, #0x10            ; 020D7CDC 4008a0e1
	lsl      r0, r0, #0x10            ; 020D7CE0 0008a0e1
	lsr      r0, r0, #0x10            ; 020D7CE4 2008a0e1
	cmp      r0, #1                   ; 020D7CE8 010050e3
	bhi      .loc_020D7D34            ; 020D7CEC 1000008a
	mov      r4, #5                   ; 020D7CF0 0540a0e3
	mov      r0, r4                   ; 020D7CF4 0400a0e1
	bl       Sub_020DC4D4             ; 020D7CF8 f51100eb
	sub      r1, r4, #6               ; 020D7CFC 061044e2
	str      r1, [sp]                 ; 020D7D00 00108de5
	str      r1, [sp, #4]             ; 020D7D04 04108de5
	ldr      r1, [r6, #0x20]          ; 020D7D08 201096e5
	ldr      r2, [r6, #0x24]          ; 020D7D0C 242096e5
	ldr      r3, [r6, #0x28]          ; 020D7D10 283096e5
	lsl      r1, r1, #0x10            ; 020D7D14 0118a0e1
	lsl      r2, r2, #0x10            ; 020D7D18 0228a0e1
	lsl      r3, r3, #0x10            ; 020D7D1C 0338a0e1
	asr      r1, r1, #0x10            ; 020D7D20 4118a0e1
	asr      r2, r2, #0x10            ; 020D7D24 4228a0e1
	asr      r3, r3, #0x10            ; 020D7D28 4338a0e1
	bl       Sub_020B802C             ; 020D7D2C be80ffeb
	b        .loc_020D7D58            ; 020D7D30 080000ea
.loc_020D7D34:
	mov      r0, #0x20                ; 020D7D34 2000a0e3
	str      r0, [sp]                 ; 020D7D38 00008de5
	mov      r2, #0                   ; 020D7D3C 0020a0e3
	mov      r0, #5                   ; 020D7D40 0500a0e3
	stmib    sp, {r0, r2}             ; 020D7D44 05008de9
	ldr      r0, [r6, #0x20]          ; 020D7D48 200096e5
	ldr      r1, [r6, #0x24]          ; 020D7D4C 241096e5
	mov      r3, r2                   ; 020D7D50 0230a0e1
	bl       GfxDrawClipped           ; 020D7D54 e695feeb
.loc_020D7D58:
	add      r0, r5, #0xe             ; 020D7D58 0e0085e2
	lsl      r0, r0, #1               ; 020D7D5C 8000a0e1
	bl       Sub_020DC4B0             ; 020D7D60 d21100eb
	mov      r2, r0                   ; 020D7D64 0020a0e1
	mov      r0, r6                   ; 020D7D68 0600a0e1
	mov      r1, #1                   ; 020D7D6C 0110a0e3
	bl       UiMsgSlotGetString       ; 020D7D70 f3c0ffeb
	ldr      r1, [r6, #0x8c]          ; 020D7D74 8c1096e5
	mov      r4, #0x80                ; 020D7D78 8040a0e3
	ldr      r1, [r1, #0x224]         ; 020D7D7C 241291e5
	mov      r2, r4                   ; 020D7D80 0420a0e1
	bl       MsgExpandEscapes         ; 020D7D84 ed32ffeb
	mov      r1, #0                   ; 020D7D88 0010a0e3
	ldr      r3, [r6, #0x8c]          ; 020D7D8C 8c3096e5
	sub      r0, r4, #0x81            ; 020D7D90 810044e2
	ldr      r4, [r3, #8]             ; 020D7D94 084093e5
	mov      r2, r1                   ; 020D7D98 0120a0e1
	str      r0, [sp]                 ; 020D7D9C 00008de5
	ldr      r3, [r3, #0x224]         ; 020D7DA0 243293e5
	mov      r0, r4                   ; 020D7DA4 0400a0e1
	str      r3, [sp, #4]             ; 020D7DA8 04308de5
	mov      r3, r1                   ; 020D7DAC 0130a0e1
	bl       Sub_0208927C             ; 020D7DB0 31c5feeb
	mov      r0, r4                   ; 020D7DB4 0400a0e1
	bl       Sub_020892A4             ; 020D7DB8 39c5feeb
	add      sp, sp, #0xc             ; 020D7DBC 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020D7DC0 f083bde8
	.word    0x0215AE7C          ; 020D7DC4
	.word    0x0215AE80          ; 020D7DC8
	.word    0x0215AE84          ; 020D7DCC
	.word    0x0215AE88          ; 020D7DD0
	.word    0x0215AE8C          ; 020D7DD4
	.word    0x0215AE90          ; 020D7DD8
	.word    0x0215AE94          ; 020D7DDC
	.word    0x0215AE98          ; 020D7DE0


Sub_020D7DE4::
; Contains a loop
; arm at 0x020D7DE4, 0x184 bytes
; calls: Sub_020AE97C, ObjFlagsClear, Sub_020AE948, DigimonFindByUid, SpeciesGetInfo, Sub_020C6E30, Sub_02084F00, Sub_0208927C ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D7DE4 f84f2de9
	sub      sp, sp, #0x30            ; 020D7DE8 30d04de2
	mov      sl, r0                   ; 020D7DEC 00a0a0e1
	ldr      r0, [sl, #0x8c]          ; 020D7DF0 8c009ae5
	add      r0, r0, #0x200           ; 020D7DF4 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D7DF8 f801d0e1
	bl       Sub_020AE97C             ; 020D7DFC de5affeb
	str      r0, [sp, #8]             ; 020D7E00 08008de5
	cmp      r0, #0                   ; 020D7E04 000050e3
	mov      r8, #0                   ; 020D7E08 0080a0e3
	addle    sp, sp, #0x30            ; 020D7E0C 30d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D7E10 f88fbdd8
	mvn      r5, #0                   ; 020D7E14 0050e0e3
	mov      r4, r8                   ; 020D7E18 0840a0e1
.loc_020D7E1C:
	ldr      r0, [sl, #0x8c]          ; 020D7E1C 8c009ae5
	mov      r1, #2                   ; 020D7E20 0210a0e3
	add      r0, r0, r8, lsl #2       ; 020D7E24 080180e0
	ldr      r0, [r0, #0x28]          ; 020D7E28 280090e5
	bl       ObjFlagsClear            ; 020D7E2C 9eb4feeb
	ldr      r0, [sl, #0x8c]          ; 020D7E30 8c009ae5
	mov      r1, r8                   ; 020D7E34 0810a0e1
	add      r0, r0, #0x200           ; 020D7E38 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D7E3C f801d0e1
	bl       Sub_020AE948             ; 020D7E40 c05affeb
	bl       DigimonFindByUid         ; 020D7E44 1858ffeb
	mov      r6, r0                   ; 020D7E48 0060a0e1
	ldrsh    r0, [r6, #0xc]           ; 020D7E4C fc00d6e1
	bl       SpeciesGetInfo           ; 020D7E50 6052ffeb
	cmp      r0, #0                   ; 020D7E54 000050e3
	beq      .loc_020D7E84            ; 020D7E58 0900000a
	ldr      r1, [r0]                 ; 020D7E5C 001090e5
	mov      r0, #0                   ; 020D7E60 0000a0e3
	ldrsb    r1, [r1, #3]             ; 020D7E64 d310d1e1
	add      r2, sp, #0x14            ; 020D7E68 14208de2
	bl       Sub_020C6E30             ; 020D7E6C efbbffeb
	ldr      r0, [sl, #0x8c]          ; 020D7E70 8c009ae5
	ldrsh    r1, [sp, #0x14]          ; 020D7E74 f411dde1
	add      r0, r0, r8, lsl #2       ; 020D7E78 080180e0
	ldr      r0, [r0, #0x28]          ; 020D7E7C 280090e5
	bl       Sub_02084F00             ; 020D7E80 1eb4feeb
.loc_020D7E84:
	lsr      r1, r8, #0x1f            ; 020D7E84 a81fa0e1
	rsb      r0, r1, r8, lsl #31      ; 020D7E88 880f61e0
	add      r0, r1, r0, ror #31      ; 020D7E8C e00f81e0
	lsl      r0, r0, #0x10            ; 020D7E90 0008a0e1
	asr      fp, r0, #0x10            ; 020D7E94 40b8a0e1
	add      r0, r8, r8, lsr #31      ; 020D7E98 a80f88e0
	lsl      r0, r0, #0xf             ; 020D7E9C 8007a0e1
	asr      r0, r0, #0x10            ; 020D7EA0 4008a0e1
	lsl      sb, r0, #4               ; 020D7EA4 0092a0e1
	mov      r2, #0                   ; 020D7EA8 0020a0e3
	cmp      fp, #1                   ; 020D7EAC 01005be3
	ldr      r1, [sl, #0x8c]          ; 020D7EB0 8c109ae5
	moveq    r2, #4                   ; 020D7EB4 0420a003
	ldr      r7, [r1, r2, lsl #2]     ; 020D7EB8 027191e7
	add      r0, r6, #0xe             ; 020D7EBC 0e0086e2
	str      r5, [sp]                 ; 020D7EC0 00508de5
	str      r0, [sp, #4]             ; 020D7EC4 04008de5
	mov      r1, r4                   ; 020D7EC8 0410a0e1
	mov      r0, r7                   ; 020D7ECC 0700a0e1
	mov      r2, sb                   ; 020D7ED0 0920a0e1
	mov      r3, r4                   ; 020D7ED4 0430a0e1
	bl       Sub_0208927C             ; 020D7ED8 e7c4feeb
	mov      r0, r7                   ; 020D7EDC 0700a0e1
	bl       Sub_020892A4             ; 020D7EE0 efc4feeb
	ldr      r0, [sl, #0x8c]          ; 020D7EE4 8c009ae5
	mov      r1, #2                   ; 020D7EE8 0210a0e3
	add      r0, r0, r8, lsl #2       ; 020D7EEC 080180e0
	ldr      r0, [r0, #0x70]          ; 020D7EF0 700090e5
	bl       ObjFlagsClear            ; 020D7EF4 6cb4feeb
	ldrsb    r2, [r6, #0x3c]          ; 020D7EF8 dc23d6e1
	; ptr 0x0215AE9C
	ldr      r1, [pc, #0x60]          ; 020D7EFC 60109fe5
	add      r0, sp, #0xc             ; 020D7F00 0c008de2
	bl       Sprintf                  ; 020D7F04 281afdeb
	add      r0, sb, #4               ; 020D7F08 040089e2
	lsl      r0, r0, #0x10            ; 020D7F0C 0008a0e1
	asr      r2, r0, #0x10            ; 020D7F10 4028a0e1
	ldr      r0, [sl, #0x8c]          ; 020D7F14 8c009ae5
	mov      r1, r4                   ; 020D7F18 0410a0e1
	add      r0, r0, fp, lsl #2       ; 020D7F1C 0b0180e0
	ldr      r6, [r0, #0x14]          ; 020D7F20 146090e5
	add      r0, sp, #0xc             ; 020D7F24 0c008de2
	str      r5, [sp]                 ; 020D7F28 00508de5
	str      r0, [sp, #4]             ; 020D7F2C 04008de5
	mov      r3, r4                   ; 020D7F30 0430a0e1
	mov      r0, r6                   ; 020D7F34 0600a0e1
	bl       Sub_0208927C             ; 020D7F38 cfc4feeb
	mov      r0, r6                   ; 020D7F3C 0600a0e1
	bl       Sub_020892A4             ; 020D7F40 d7c4feeb
	add      r0, r8, #1               ; 020D7F44 010088e2
	lsl      r1, r0, #0x10            ; 020D7F48 0018a0e1
	ldr      r0, [sp, #8]             ; 020D7F4C 08009de5
	asr      r8, r1, #0x10            ; 020D7F50 4188a0e1
	cmp      r0, r1, asr #16          ; 020D7F54 410850e1
	bgt      .loc_020D7E1C            ; 020D7F58 afffffca
	add      sp, sp, #0x30            ; 020D7F5C 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D7F60 f88fbde8
	.word    0x0215AE9C          ; 020D7F64


Sub_020D7F68::
; General logic (not yet identified)
; arm at 0x020D7F68, 0x40 bytes
; calls: Sub_020AE8B8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D7F68 f84f2de9
	sub      sp, sp, #8               ; 020D7F6C 08d04de2
	mov      sl, r0                   ; 020D7F70 00a0a0e1
	ldr      r0, [sl, #0x8c]          ; 020D7F74 8c009ae5
	add      r0, r0, #0x200           ; 020D7F78 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D7F7C f801d0e1
	cmp      r0, #0                   ; 020D7F80 000050e3
	addlt    sp, sp, #8               ; 020D7F84 08d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D7F88 f88fbdb8
	bl       Sub_020AE8B8             ; 020D7F8C 495affeb
	mov      r7, #0                   ; 020D7F90 0070a0e3
	mov      r8, r0                   ; 020D7F94 0080a0e1
	mov      r6, r7                   ; 020D7F98 0760a0e1
	mvn      r5, #0                   ; 020D7F9C 0050e0e3
	mov      fp, #0x70                ; 020D7FA0 70b0a0e3
	mov      r4, #0xc                 ; 020D7FA4 0c40a0e3


Sub_020D7FA8::
; Uses multiply instructions
; arm at 0x020D7FA8, 0xA4 bytes
; calls: Sub_020D804C, Sub_020AC8E4, MsgGetStringBank7, Sub_0208927C, Sub_020892A4, ObjFlagsClear
; called from 1 known site(s)
	.arm
	smlabb   r0, r6, r4, r8           ; 020D7FA8 868400e1
	ldrsh    r0, [r0, #0x5a]          ; 020D7FAC fa05d0e1
	cmp      r0, #0                   ; 020D7FB0 000050e3
	ble      Sub_020D804C             ; 020D7FB4 240000da
	bl       Sub_020AC8E4             ; 020D7FB8 4952ffeb
	cmp      r0, #0                   ; 020D7FBC 000050e3
	beq      Sub_020D804C             ; 020D7FC0 2100000a
	ldrsb    r1, [r0]                 ; 020D7FC4 d010d0e1
	cmp      r1, #3                   ; 020D7FC8 030051e3
	bne      Sub_020D804C             ; 020D7FCC 1e00001a
	ldrsh    r0, [r0, #4]             ; 020D7FD0 f400d0e1
	bl       MsgGetStringBank7        ; 020D7FD4 26b900eb
	ldr      r1, [sl, #0x8c]          ; 020D7FD8 8c109ae5
	lsr      r2, r7, #0x1f            ; 020D7FDC a72fa0e1
	ldr      sb, [r1, #4]             ; 020D7FE0 049091e5
	rsb      r1, r2, r7, lsl #31      ; 020D7FE4 871f62e0
	add      r1, r2, r1, ror #31      ; 020D7FE8 e11f82e0
	smulbb   r1, r1, fp               ; 020D7FEC 810b61e1
	add      r2, r7, r7, lsr #31      ; 020D7FF0 a72f87e0
	lsl      r2, r2, #0xf             ; 020D7FF4 8227a0e1
	add      r1, r1, #0x14            ; 020D7FF8 141081e2
	asr      r2, r2, #0x10            ; 020D7FFC 4228a0e1
	lsl      r1, r1, #0x10            ; 020D8000 0118a0e1
	str      r5, [sp]                 ; 020D8004 00508de5
	lsl      r2, r2, #0x14            ; 020D8008 022aa0e1
	str      r0, [sp, #4]             ; 020D800C 04008de5
	asr      r1, r1, #0x10            ; 020D8010 4118a0e1
	mov      r0, sb                   ; 020D8014 0900a0e1
	asr      r2, r2, #0x10            ; 020D8018 4228a0e1
	mov      r3, #0                   ; 020D801C 0030a0e3
	bl       Sub_0208927C             ; 020D8020 95c4feeb
	mov      r0, sb                   ; 020D8024 0900a0e1
	bl       Sub_020892A4             ; 020D8028 9dc4feeb
	ldr      r0, [sl, #0x8c]          ; 020D802C 8c009ae5
	mov      r1, #2                   ; 020D8030 0210a0e3
	add      r0, r0, r7, lsl #2       ; 020D8034 070180e0
	ldr      r0, [r0, #0x50]          ; 020D8038 500090e5
	bl       ObjFlagsClear            ; 020D803C 1ab4feeb
	add      r0, r7, #1               ; 020D8040 010087e2
	lsl      r0, r0, #0x10            ; 020D8044 0008a0e1
	asr      r7, r0, #0x10            ; 020D8048 4078a0e1


Sub_020D804C::
; General logic (not yet identified)
; arm at 0x020D804C, 0x1C bytes
; calls: Sub_020D7FA8
; called from 1 known site(s)
	.arm
	add      r0, r6, #1               ; 020D804C 010086e2
	lsl      r0, r0, #0x10            ; 020D8050 0008a0e1
	asr      r6, r0, #0x10            ; 020D8054 4068a0e1
	cmp      r6, #6                   ; 020D8058 060056e3
	blt      Sub_020D7FA8             ; 020D805C d1ffffba
	add      sp, sp, #8               ; 020D8060 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D8064 f88fbde8


Sub_020D8068::
; Uses multiply instructions
; arm at 0x020D8068, 0x12C bytes
; calls: Sub_020AEB70, Sub_020DC4B0, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020AEB94, Sub_020B8530
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020D8068 f0472de9
	sub      sp, sp, #8               ; 020D806C 08d04de2
	mov      r6, r0                   ; 020D8070 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020D8074 8c0096e5
	mov      r5, #0                   ; 020D8078 0050a0e3
	add      r0, r0, #0x200           ; 020D807C 020c80e2
	ldrsh    r4, [r0, #0x18]          ; 020D8080 f841d0e1
	cmp      r4, #0                   ; 020D8084 000054e3
	addlt    sp, sp, #8               ; 020D8088 08d08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D808C f087bdb8
	mov      r0, r4                   ; 020D8090 0400a0e1
	bl       Sub_020AEB70             ; 020D8094 b55affeb
	movs     sb, r0                   ; 020D8098 0090b0e1
	mov      r0, #0x26                ; 020D809C 2600a0e3
	movmi    sb, r5                   ; 020D80A0 0590a041
	bl       Sub_020DC4B0             ; 020D80A4 011100eb
	mov      r8, #1                   ; 020D80A8 0180a0e3
	mov      r2, r0                   ; 020D80AC 0020a0e1
	mov      r0, r6                   ; 020D80B0 0600a0e1
	mov      r1, r8                   ; 020D80B4 0810a0e1
	bl       UiMsgSlotGetString       ; 020D80B8 21c0ffeb
	ldr      r1, [r6, #0x8c]          ; 020D80BC 8c1096e5
	sub      r7, r8, #2               ; 020D80C0 027048e2
	ldr      sl, [r1, #0xc]           ; 020D80C4 0ca091e5
	mov      r1, r5                   ; 020D80C8 0510a0e1
	str      r7, [sp]                 ; 020D80CC 00708de5
	str      r0, [sp, #4]             ; 020D80D0 04008de5
	mov      r0, sl                   ; 020D80D4 0a00a0e1
	mov      r2, r5                   ; 020D80D8 0520a0e1
	mov      r3, r5                   ; 020D80DC 0530a0e1
	bl       Sub_0208927C             ; 020D80E0 65c4feeb
	mov      r0, sl                   ; 020D80E4 0a00a0e1
	bl       Sub_020892A4             ; 020D80E8 6dc4feeb
	mov      r0, r4                   ; 020D80EC 0400a0e1
	mov      r1, sb                   ; 020D80F0 0910a0e1
	bl       Sub_020AEB94             ; 020D80F4 a65affeb
	mov      sl, r0                   ; 020D80F8 00a0a0e1
	cmp      sl, #0xa                 ; 020D80FC 0a005ae3
	bne      .loc_020D814C            ; 020D8100 1100001a
	mov      r0, #0x28                ; 020D8104 2800a0e3
	bl       Sub_020DC4B0             ; 020D8108 e81000eb
	mov      r2, r0                   ; 020D810C 0020a0e1
	mov      r0, r6                   ; 020D8110 0600a0e1
	mov      r1, r8                   ; 020D8114 0810a0e1
	bl       UiMsgSlotGetString       ; 020D8118 09c0ffeb
	ldr      r2, [r6, #0x8c]          ; 020D811C 8c2096e5
	mov      r1, #0x78                ; 020D8120 7810a0e3
	ldr      r8, [r2, #0xc]           ; 020D8124 0c8092e5
	mov      r2, r5                   ; 020D8128 0520a0e1
	str      r7, [sp]                 ; 020D812C 00708de5
	mov      r3, r5                   ; 020D8130 0530a0e1
	str      r0, [sp, #4]             ; 020D8134 04008de5
	mov      r0, r8                   ; 020D8138 0800a0e1
	bl       Sub_0208927C             ; 020D813C 4ec4feeb
	mov      r0, r8                   ; 020D8140 0800a0e1
	bl       Sub_020892A4             ; 020D8144 56c4feeb
	b        .loc_020D8164            ; 020D8148 050000ea
.loc_020D814C:
	ldr      r0, [r6, #0x8c]          ; 020D814C 8c0096e5
	mov      r1, sl                   ; 020D8150 0a10a0e1
	ldr      r0, [r0, #0xc]           ; 020D8154 0c0090e5
	mov      r3, r5                   ; 020D8158 0530a0e1
	mov      r2, #0x78                ; 020D815C 7820a0e3
	bl       Sub_020B8530             ; 020D8160 f280ffeb
.loc_020D8164:
	sub      r0, sl, #1               ; 020D8164 01004ae2
	lsl      r0, r0, #0x10            ; 020D8168 0008a0e1
	asr      r0, r0, #0x10            ; 020D816C 4008a0e1
	cmp      r0, #0                   ; 020D8170 000050e3
	movle    r0, #0                   ; 020D8174 0000a0d3
	add      r1, r0, r0, lsl #3       ; 020D8178 801180e0
	mov      r0, #0x5a                ; 020D817C 5a00a0e3
	mla      r5, sb, r0, r1           ; 020D8180 991025e0
	ldr      r8, [pc, #0xe0]          ; 020D8184 e0809fe5
	mov      sl, #0                   ; 020D8188 00a0a0e3
	mov      sb, #2                   ; 020D818C 0290a0e3
	mov      r7, #0x70                ; 020D8190 7070a0e3


Sub_020D8194::
; Uses multiply instructions
; arm at 0x020D8194, 0xDC bytes
; calls: Sub_020DC4B0, Sub_02084F00, ObjFlagsClear, Sub_020B8788, Sub_020D8194, Sub_020AEB70, Sub_020C88B4, MsgGetStringBank7 ...
; called from 1 known site(s)
	.arm
	lsl      r0, sl, #1               ; 020D8194 8a00a0e1
	bl       Sub_020DC4B0             ; 020D8198 c41000eb
	ldr      r2, [r6, #0x8c]          ; 020D819C 8c2096e5
	mov      r1, r0                   ; 020D81A0 0010a0e1
	add      r0, r2, sl, lsl #2       ; 020D81A4 0a0182e0
	ldr      r0, [r0, #0x28]          ; 020D81A8 280090e5
	bl       Sub_02084F00             ; 020D81AC 53b3feeb
	ldr      r0, [r6, #0x8c]          ; 020D81B0 8c0096e5
	mov      r1, sb                   ; 020D81B4 0910a0e1
	add      r0, r0, sl, lsl #2       ; 020D81B8 0a0180e0
	ldr      r0, [r0, #0x28]          ; 020D81BC 280090e5
	bl       ObjFlagsClear            ; 020D81C0 b9b3feeb
	ldr      r0, [r6, #0x8c]          ; 020D81C4 8c0096e5
	add      r1, sl, r5               ; 020D81C8 05108ae0
	ldr      r0, [r0, #4]             ; 020D81CC 040090e5
	lsl      r1, r1, #0x10            ; 020D81D0 0118a0e1
	asr      r1, r1, #0xf             ; 020D81D4 c117a0e1
	ldrsh    r1, [r8, r1]             ; 020D81D8 f11098e1
	lsr      r3, sl, #0x1f            ; 020D81DC aa3fa0e1
	rsb      r2, r3, sl, lsl #31      ; 020D81E0 8a2f63e0
	add      r2, r3, r2, ror #31      ; 020D81E4 e22f83e0
	smulbb   r2, r2, r7               ; 020D81E8 820762e1
	add      r2, r2, #0x14            ; 020D81EC 142082e2
	lsl      r2, r2, #0x10            ; 020D81F0 0228a0e1
	asr      r2, r2, #0x10            ; 020D81F4 4228a0e1
	add      r3, sl, sl, lsr #31      ; 020D81F8 aa3f8ae0
	lsl      r3, r3, #0xf             ; 020D81FC 8337a0e1
	asr      r3, r3, #0x10            ; 020D8200 4338a0e1
	lsl      r3, r3, #0x14            ; 020D8204 033aa0e1
	asr      r3, r3, #0x10            ; 020D8208 4338a0e1
	bl       Sub_020B8788             ; 020D820C 5d81ffeb
	add      r0, sl, #1               ; 020D8210 01008ae2
	lsl      r0, r0, #0x10            ; 020D8214 0008a0e1
	asr      sl, r0, #0x10            ; 020D8218 40a8a0e1
	cmp      sl, #9                   ; 020D821C 09005ae3
	blt      Sub_020D8194             ; 020D8220 dbffffba
	mov      r0, r4                   ; 020D8224 0400a0e1
	bl       Sub_020AEB70             ; 020D8228 505affeb
	mov      r1, r0                   ; 020D822C 0010a0e1
	mvn      r4, #0                   ; 020D8230 0040e0e3
	cmp      r1, r4                   ; 020D8234 040051e1
	addeq    sp, sp, #8               ; 020D8238 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D823C f087bd08
	mov      r0, #1                   ; 020D8240 0100a0e3
	bl       Sub_020C88B4             ; 020D8244 9ac1ffeb
	cmp      r0, r4                   ; 020D8248 040050e1
	addeq    sp, sp, #8               ; 020D824C 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D8250 f087bd08
	bl       MsgGetStringBank7        ; 020D8254 86b800eb
	mov      r1, r0                   ; 020D8258 0010a0e1
	mov      r0, #0                   ; 020D825C 0000a0e3
	bl       Sub_020A513C             ; 020D8260 b533ffeb
	add      sp, sp, #8               ; 020D8264 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D8268 f087bde8
	.word    0x02261DF8          ; 020D826C


Sub_020D8270::
; Uses multiply instructions
; arm at 0x020D8270, 0x12C bytes
; calls: Sub_020AEBE4, Sub_020DC4B0, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020AEC08, Sub_020B8530
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020D8270 f0472de9
	sub      sp, sp, #8               ; 020D8274 08d04de2
	mov      r6, r0                   ; 020D8278 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020D827C 8c0096e5
	mov      r5, #0                   ; 020D8280 0050a0e3
	add      r0, r0, #0x200           ; 020D8284 020c80e2
	ldrsh    r4, [r0, #0x18]          ; 020D8288 f841d0e1
	cmp      r4, #0                   ; 020D828C 000054e3
	addlt    sp, sp, #8               ; 020D8290 08d08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D8294 f087bdb8
	mov      r0, r4                   ; 020D8298 0400a0e1
	bl       Sub_020AEBE4             ; 020D829C 505affeb
	movs     sb, r0                   ; 020D82A0 0090b0e1
	mov      r0, #0x26                ; 020D82A4 2600a0e3
	movmi    sb, r5                   ; 020D82A8 0590a041
	bl       Sub_020DC4B0             ; 020D82AC 7f1000eb
	mov      r8, #1                   ; 020D82B0 0180a0e3
	mov      r2, r0                   ; 020D82B4 0020a0e1
	mov      r0, r6                   ; 020D82B8 0600a0e1
	mov      r1, r8                   ; 020D82BC 0810a0e1
	bl       UiMsgSlotGetString       ; 020D82C0 9fbfffeb
	ldr      r1, [r6, #0x8c]          ; 020D82C4 8c1096e5
	sub      r7, r8, #2               ; 020D82C8 027048e2
	ldr      sl, [r1, #0xc]           ; 020D82CC 0ca091e5
	mov      r1, r5                   ; 020D82D0 0510a0e1
	str      r7, [sp]                 ; 020D82D4 00708de5
	str      r0, [sp, #4]             ; 020D82D8 04008de5
	mov      r0, sl                   ; 020D82DC 0a00a0e1
	mov      r2, r5                   ; 020D82E0 0520a0e1
	mov      r3, r5                   ; 020D82E4 0530a0e1
	bl       Sub_0208927C             ; 020D82E8 e3c3feeb
	mov      r0, sl                   ; 020D82EC 0a00a0e1
	bl       Sub_020892A4             ; 020D82F0 ebc3feeb
	mov      r0, r4                   ; 020D82F4 0400a0e1
	mov      r1, sb                   ; 020D82F8 0910a0e1
	bl       Sub_020AEC08             ; 020D82FC 415affeb
	mov      sl, r0                   ; 020D8300 00a0a0e1
	cmp      sl, #0xa                 ; 020D8304 0a005ae3
	bne      .loc_020D8354            ; 020D8308 1100001a
	mov      r0, #0x28                ; 020D830C 2800a0e3
	bl       Sub_020DC4B0             ; 020D8310 661000eb
	mov      r2, r0                   ; 020D8314 0020a0e1
	mov      r0, r6                   ; 020D8318 0600a0e1
	mov      r1, r8                   ; 020D831C 0810a0e1
	bl       UiMsgSlotGetString       ; 020D8320 87bfffeb
	ldr      r2, [r6, #0x8c]          ; 020D8324 8c2096e5
	mov      r1, #0x78                ; 020D8328 7810a0e3
	ldr      r8, [r2, #0xc]           ; 020D832C 0c8092e5
	mov      r2, r5                   ; 020D8330 0520a0e1
	str      r7, [sp]                 ; 020D8334 00708de5
	mov      r3, r5                   ; 020D8338 0530a0e1
	str      r0, [sp, #4]             ; 020D833C 04008de5
	mov      r0, r8                   ; 020D8340 0800a0e1
	bl       Sub_0208927C             ; 020D8344 ccc3feeb
	mov      r0, r8                   ; 020D8348 0800a0e1
	bl       Sub_020892A4             ; 020D834C d4c3feeb
	b        .loc_020D836C            ; 020D8350 050000ea
.loc_020D8354:
	ldr      r0, [r6, #0x8c]          ; 020D8354 8c0096e5
	mov      r1, sl                   ; 020D8358 0a10a0e1
	ldr      r0, [r0, #0xc]           ; 020D835C 0c0090e5
	mov      r3, r5                   ; 020D8360 0530a0e1
	mov      r2, #0x78                ; 020D8364 7820a0e3
	bl       Sub_020B8530             ; 020D8368 7080ffeb
.loc_020D836C:
	sub      r0, sl, #1               ; 020D836C 01004ae2
	lsl      r0, r0, #0x10            ; 020D8370 0008a0e1
	asr      r0, r0, #0x10            ; 020D8374 4008a0e1
	cmp      r0, #0                   ; 020D8378 000050e3
	movle    r0, #0                   ; 020D837C 0000a0d3
	add      r1, r0, r0, lsl #3       ; 020D8380 801180e0
	mov      r0, #0x5a                ; 020D8384 5a00a0e3
	mla      r5, sb, r0, r1           ; 020D8388 991025e0
	ldr      r8, [pc, #0xe4]          ; 020D838C e4809fe5
	mov      sl, #0                   ; 020D8390 00a0a0e3
	mov      sb, #2                   ; 020D8394 0290a0e3
	mov      r7, #0x70                ; 020D8398 7070a0e3


Sub_020D839C::
; Uses multiply instructions
; arm at 0x020D839C, 0xE0 bytes
; calls: Sub_020DC4B0, Sub_02084F00, ObjFlagsClear, Sub_020B8788, Sub_020D839C, Sub_020AEBE4, Sub_020C88B4, MsgGetStringBank7 ...
; called from 1 known site(s)
	.arm
	lsl      r0, sl, #1               ; 020D839C 8a00a0e1
	bl       Sub_020DC4B0             ; 020D83A0 421000eb
	ldr      r2, [r6, #0x8c]          ; 020D83A4 8c2096e5
	mov      r1, r0                   ; 020D83A8 0010a0e1
	add      r0, r2, sl, lsl #2       ; 020D83AC 0a0182e0
	ldr      r0, [r0, #0x28]          ; 020D83B0 280090e5
	bl       Sub_02084F00             ; 020D83B4 d1b2feeb
	ldr      r0, [r6, #0x8c]          ; 020D83B8 8c0096e5
	mov      r1, sb                   ; 020D83BC 0910a0e1
	add      r0, r0, sl, lsl #2       ; 020D83C0 0a0180e0
	ldr      r0, [r0, #0x28]          ; 020D83C4 280090e5
	bl       ObjFlagsClear            ; 020D83C8 37b3feeb
	ldr      r0, [r6, #0x8c]          ; 020D83CC 8c0096e5
	add      r1, sl, r5               ; 020D83D0 05108ae0
	ldr      r0, [r0, #4]             ; 020D83D4 040090e5
	lsl      r1, r1, #0x10            ; 020D83D8 0118a0e1
	asr      r1, r1, #0xf             ; 020D83DC c117a0e1
	ldrsh    r1, [r8, r1]             ; 020D83E0 f11098e1
	lsr      r3, sl, #0x1f            ; 020D83E4 aa3fa0e1
	rsb      r2, r3, sl, lsl #31      ; 020D83E8 8a2f63e0
	add      r2, r3, r2, ror #31      ; 020D83EC e22f83e0
	smulbb   r2, r2, r7               ; 020D83F0 820762e1
	add      r2, r2, #0x14            ; 020D83F4 142082e2
	lsl      r2, r2, #0x10            ; 020D83F8 0228a0e1
	asr      r2, r2, #0x10            ; 020D83FC 4228a0e1
	add      r3, sl, sl, lsr #31      ; 020D8400 aa3f8ae0
	lsl      r3, r3, #0xf             ; 020D8404 8337a0e1
	asr      r3, r3, #0x10            ; 020D8408 4338a0e1
	lsl      r3, r3, #0x14            ; 020D840C 033aa0e1
	asr      r3, r3, #0x10            ; 020D8410 4338a0e1
	bl       Sub_020B8788             ; 020D8414 db80ffeb
	add      r0, sl, #1               ; 020D8418 01008ae2
	lsl      r0, r0, #0x10            ; 020D841C 0008a0e1
	asr      sl, r0, #0x10            ; 020D8420 40a8a0e1
	cmp      sl, #9                   ; 020D8424 09005ae3
	blt      Sub_020D839C             ; 020D8428 dbffffba
	mov      r0, r4                   ; 020D842C 0400a0e1
	mov      r5, #0                   ; 020D8430 0050a0e3
	bl       Sub_020AEBE4             ; 020D8434 ea59ffeb
	mov      r1, r0                   ; 020D8438 0010a0e1
	mvn      r4, #0                   ; 020D843C 0040e0e3
	cmp      r1, r4                   ; 020D8440 040051e1
	addeq    sp, sp, #8               ; 020D8444 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D8448 f087bd08
	mov      r0, r5                   ; 020D844C 0500a0e1
	bl       Sub_020C88B4             ; 020D8450 17c1ffeb
	cmp      r0, r4                   ; 020D8454 040050e1
	addeq    sp, sp, #8               ; 020D8458 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D845C f087bd08
	bl       MsgGetStringBank7        ; 020D8460 03b800eb
	mov      r1, r0                   ; 020D8464 0010a0e1
	mov      r0, r5                   ; 020D8468 0500a0e1
	bl       Sub_020A513C             ; 020D846C 3233ffeb
	add      sp, sp, #8               ; 020D8470 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D8474 f087bde8
	.word    0x022617A4          ; 020D8478


Sub_020D847C::
; General logic (not yet identified)
; arm at 0x020D847C, 0x54 bytes
; calls: Sub_020AE8B8, Sub_020AEB70, Sub_020D84D0, Sub_020D84D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020D847C f8412de9
	sub      sp, sp, #0x1c            ; 020D8480 1cd04de2
	mov      r4, r0                   ; 020D8484 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020D8488 8c0094e5
	add      r0, r0, #0x200           ; 020D848C 020c80e2
	ldrsh    r5, [r0, #0x18]          ; 020D8490 f851d0e1
	cmp      r5, #0                   ; 020D8494 000055e3
	addlt    sp, sp, #0x1c            ; 020D8498 1cd08db2
	poplt    {r3, r4, r5, r6, r7, r8, pc} ; 020D849C f881bdb8
	mov      r0, r5                   ; 020D84A0 0500a0e1
	bl       Sub_020AE8B8             ; 020D84A4 0359ffeb
	mov      r6, r0                   ; 020D84A8 0060a0e1
	mov      r0, r5                   ; 020D84AC 0500a0e1
	bl       Sub_020AEB70             ; 020D84B0 ae59ffeb
	mov      r7, r0                   ; 020D84B4 0070a0e1
	add      r0, r6, r7               ; 020D84B8 070086e0
	ldrb     r8, [r0, #0xa2]          ; 020D84BC a280d0e5
	cmp      r8, #0                   ; 020D84C0 000058e3
	blt      Sub_020D84D0             ; 020D84C4 010000ba
	cmp      r8, #0xa                 ; 020D84C8 0a0058e3
	ble      Sub_020D84D4             ; 020D84CC 000000da


Sub_020D84D0::
; General logic (not yet identified)
; arm at 0x020D84D0, 0x4 bytes
; called from 1 known site(s)
	.arm
	mov      r8, #0                   ; 020D84D0 0080a0e3


Sub_020D84D4::
; General logic (not yet identified)
; arm at 0x020D84D4, 0x34 bytes
; calls: Sub_020AEBE4, Sub_020D8508, Sub_020D850C
; called from 1 known site(s)
	.arm
	sub      r0, r8, #1               ; 020D84D4 010048e2
	lsl      r0, r0, #0x10            ; 020D84D8 0008a0e1
	asrs     r8, r0, #0x10            ; 020D84DC 4088b0e1
	mov      r0, r5                   ; 020D84E0 0500a0e1
	movmi    r8, #0                   ; 020D84E4 0080a043
	bl       Sub_020AEBE4             ; 020D84E8 bd59ffeb
	mov      r3, r0                   ; 020D84EC 0030a0e1
	add      r0, r6, r3               ; 020D84F0 030086e0
	ldrb     r0, [r0, #0xa2]          ; 020D84F4 a200d0e5
	cmp      r0, #0                   ; 020D84F8 000050e3
	blt      Sub_020D8508             ; 020D84FC 010000ba
	cmp      r0, #0xa                 ; 020D8500 0a0050e3
	ble      Sub_020D850C             ; 020D8504 000000da


Sub_020D8508::
; General logic (not yet identified)
; arm at 0x020D8508, 0x4 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #0                   ; 020D8508 0000a0e3


Sub_020D850C::
; General logic (not yet identified)
; arm at 0x020D850C, 0x38 bytes
; calls: Sub_020D85D4
; called from 1 known site(s)
	.arm
	sub      r0, r0, #1               ; 020D850C 010040e2
	lsl      r0, r0, #0x10            ; 020D8510 0008a0e1
	asrs     r0, r0, #0x10            ; 020D8514 4008b0e1
	movmi    r0, #0                   ; 020D8518 0000a043
	str      r0, [sp]                 ; 020D851C 00008de5
	add      r6, sp, #8               ; 020D8520 08608de2
	mov      r1, r7                   ; 020D8524 0710a0e1
	mov      r2, r8                   ; 020D8528 0820a0e1
	mov      r0, #2                   ; 020D852C 0200a0e3
	str      r6, [sp, #4]             ; 020D8530 04608de5
	bl       Sub_020D85D4             ; 020D8534 260000eb
	mov      r7, #0                   ; 020D8538 0070a0e3
	mov      r5, #2                   ; 020D853C 0250a0e3
	mov      r8, #0x70                ; 020D8540 7080a0e3


Sub_020D8544::
; Uses multiply instructions
; arm at 0x020D8544, 0x90 bytes
; calls: Sub_020DC4B0, Sub_02084F00, ObjFlagsClear, Sub_020B8788, Sub_020D8544
; called from 1 known site(s)
	.arm
	lsl      r0, r7, #1               ; 020D8544 8700a0e1
	bl       Sub_020DC4B0             ; 020D8548 d80f00eb
	ldr      r2, [r4, #0x8c]          ; 020D854C 8c2094e5
	mov      r1, r0                   ; 020D8550 0010a0e1
	add      r0, r2, r7, lsl #2       ; 020D8554 070182e0
	ldr      r0, [r0, #0x28]          ; 020D8558 280090e5
	bl       Sub_02084F00             ; 020D855C 67b2feeb
	ldr      r0, [r4, #0x8c]          ; 020D8560 8c0094e5
	mov      r1, r5                   ; 020D8564 0510a0e1
	add      r0, r0, r7, lsl #2       ; 020D8568 070180e0
	ldr      r0, [r0, #0x28]          ; 020D856C 280090e5
	bl       ObjFlagsClear            ; 020D8570 cdb2feeb
	ldr      r0, [r4, #0x8c]          ; 020D8574 8c0094e5
	lsl      r1, r7, #1               ; 020D8578 8710a0e1
	ldr      r0, [r0, #4]             ; 020D857C 040090e5
	ldrsh    r1, [r6, r1]             ; 020D8580 f11096e1
	lsr      r3, r7, #0x1f            ; 020D8584 a73fa0e1
	rsb      r2, r3, r7, lsl #31      ; 020D8588 872f63e0
	add      r2, r3, r2, ror #31      ; 020D858C e22f83e0
	smulbb   r2, r2, r8               ; 020D8590 820862e1
	add      r2, r2, #0x14            ; 020D8594 142082e2
	lsl      r2, r2, #0x10            ; 020D8598 0228a0e1
	asr      r2, r2, #0x10            ; 020D859C 4228a0e1
	add      r3, r7, r7, lsr #31      ; 020D85A0 a73f87e0
	lsl      r3, r3, #0xf             ; 020D85A4 8337a0e1
	asr      r3, r3, #0x10            ; 020D85A8 4338a0e1
	lsl      r3, r3, #0x14            ; 020D85AC 033aa0e1
	asr      r3, r3, #0x10            ; 020D85B0 4338a0e1
	bl       Sub_020B8788             ; 020D85B4 7380ffeb
	add      r0, r7, #1               ; 020D85B8 010087e2
	lsl      r0, r0, #0x10            ; 020D85BC 0008a0e1
	asr      r7, r0, #0x10            ; 020D85C0 4078a0e1
	cmp      r7, #9                   ; 020D85C4 090057e3
	blt      Sub_020D8544             ; 020D85C8 ddffffba
	add      sp, sp, #0x1c            ; 020D85CC 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020D85D0 f881bde8


Sub_020D85D4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020D85D4, 0x24 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D85D4 f8402de9
	cmp      r0, #0                   ; 020D85D8 000050e3
	ldr      ip, [sp, #0x1c]          ; 020D85DC 1cc09de5
	bne      .loc_020D8628            ; 020D85E0 1000001a
	add      r2, r2, r2, lsl #3       ; 020D85E4 822182e0
	mov      r0, #0x5a                ; 020D85E8 5a00a0e3
	smlabb   r5, r1, r0, r2           ; 020D85EC 812005e1
	ldr      r3, [pc, #0xf0]          ; 020D85F0 f0309fe5
	mov      r4, #0                   ; 020D85F4 0040a0e3


Sub_020D85F8::
; Uses multiply instructions
; arm at 0x020D85F8, 0x50 bytes
; calls: Sub_020D85F8
; called from 1 known site(s)
	.arm
	add      r0, r4, r5               ; 020D85F8 050084e0
	lsl      r0, r0, #0x10            ; 020D85FC 0008a0e1
	asr      r1, r0, #0xf             ; 020D8600 c017a0e1
	add      r0, r4, #1               ; 020D8604 010084e2
	ldrh     r2, [r3, r1]             ; 020D8608 b12093e1
	lsl      r1, r4, #1               ; 020D860C 8410a0e1
	lsl      r0, r0, #0x10            ; 020D8610 0008a0e1
	asr      r4, r0, #0x10            ; 020D8614 4048a0e1
	strh     r2, [ip, r1]             ; 020D8618 b1208ce1
	cmp      r4, #9                   ; 020D861C 090054e3
	blt      Sub_020D85F8             ; 020D8620 f4ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 020D8624 f880bde8
.loc_020D8628:
	cmp      r0, #1                   ; 020D8628 010050e3
	bne      .loc_020D8678            ; 020D862C 1100001a
	ldrsh    r1, [sp, #0x18]          ; 020D8630 f811dde1
	mov      r0, #0x5a                ; 020D8634 5a00a0e3
	mov      r5, #0                   ; 020D8638 0050a0e3
	add      r1, r1, r1, lsl #3       ; 020D863C 811181e0
	smlabb   r4, r3, r0, r1           ; 020D8640 831004e1
	ldr      r3, [pc, #0xa0]          ; 020D8644 a0309fe5


Sub_020D8648::
; Uses multiply instructions
; arm at 0x020D8648, 0x5C bytes
; calls: Sub_020D8648
; called from 1 known site(s)
	.arm
	add      r0, r5, r4               ; 020D8648 040085e0
	lsl      r0, r0, #0x10            ; 020D864C 0008a0e1
	asr      r1, r0, #0xf             ; 020D8650 c017a0e1
	add      r0, r5, #1               ; 020D8654 010085e2
	ldrh     r2, [r3, r1]             ; 020D8658 b12093e1
	lsl      r1, r5, #1               ; 020D865C 8510a0e1
	lsl      r0, r0, #0x10            ; 020D8660 0008a0e1
	asr      r5, r0, #0x10            ; 020D8664 4058a0e1
	strh     r2, [ip, r1]             ; 020D8668 b1208ce1
	cmp      r5, #9                   ; 020D866C 090055e3
	blt      Sub_020D8648             ; 020D8670 f4ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 020D8674 f880bde8
.loc_020D8678:
	cmp      r0, #2                   ; 020D8678 020050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D867C f880bd18
	ldrsh    r5, [sp, #0x18]          ; 020D8680 f851dde1
	add      r4, r2, r2, lsl #3       ; 020D8684 824182e0
	mov      r0, #0x5a                ; 020D8688 5a00a0e3
	add      r2, r5, r5, lsl #3       ; 020D868C 852185e0
	smlabb   r2, r3, r0, r2           ; 020D8690 832002e1
	smlabb   r1, r1, r0, r4           ; 020D8694 814001e1
	ldr      r0, [pc, #0x48]          ; 020D8698 48009fe5
	ldr      r6, [pc, #0x48]          ; 020D869C 48609fe5
	mov      r3, #0                   ; 020D86A0 0030a0e3


Sub_020D86A4::
; General logic (not yet identified)
; arm at 0x020D86A4, 0x4C bytes
; calls: Sub_020D86A4
; called from 1 known site(s)
	.arm
	add      r5, r3, r1               ; 020D86A4 015083e0
	add      r4, r3, r2               ; 020D86A8 024083e0
	lsl      lr, r5, #0x10            ; 020D86AC 05e8a0e1
	lsl      r4, r4, #0x10            ; 020D86B0 0448a0e1
	asr      r7, lr, #0xf             ; 020D86B4 ce77a0e1
	asr      r5, r4, #0xf             ; 020D86B8 c457a0e1
	add      r4, r3, #1               ; 020D86BC 014083e2
	ldrsh    r7, [r0, r7]             ; 020D86C0 f77090e1
	ldrsh    r5, [r6, r5]             ; 020D86C4 f55096e1
	lsl      r4, r4, #0x10            ; 020D86C8 0448a0e1
	lsl      lr, r3, #1               ; 020D86CC 83e0a0e1
	add      r5, r7, r5               ; 020D86D0 055087e0
	asr      r3, r4, #0x10            ; 020D86D4 4438a0e1
	strh     r5, [ip, lr]             ; 020D86D8 be508ce1
	cmp      r3, #9                   ; 020D86DC 090053e3
	blt      Sub_020D86A4             ; 020D86E0 efffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 020D86E4 f880bde8
	.word    0x02261DF8          ; 020D86E8
	.word    0x022617A4          ; 020D86EC


Sub_020D86F0::
; Leaf function (calls nothing)
; arm at 0x020D86F0, 0x7C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020D86F0 f8432de9
	sub      sp, sp, #8               ; 020D86F4 08d04de2
	mov      r7, r0                   ; 020D86F8 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D86FC 8c0097e5
	mov      r5, #0                   ; 020D8700 0050a0e3
	add      r0, r0, #0x200           ; 020D8704 020c80e2
	strh     r5, [r0, #0x18]          ; 020D8708 b851c0e1
	ldrsh    r0, [r7, #0x38]          ; 020D870C f803d7e1
	cmp      r0, #1                   ; 020D8710 010050e3
	bne      .loc_020D8738            ; 020D8714 0700001a
	ldr      r1, [r7, #0x8c]          ; 020D8718 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D871C d40191e5
	orr      r0, r0, #2               ; 020D8720 020080e3
	str      r0, [r1, #0x1d4]         ; 020D8724 d40181e5
	ldr      r0, [r7, #0x8c]          ; 020D8728 8c0097e5
	ldrsh    r1, [r7, #0x3a]          ; 020D872C fa13d7e1
	add      r0, r0, #0x200           ; 020D8730 020c80e2
	strh     r1, [r0, #0x18]          ; 020D8734 b811c0e1
.loc_020D8738:
	ldrsh    r0, [r7, #0x38]          ; 020D8738 f803d7e1
	cmp      r0, #2                   ; 020D873C 020050e3
	bne      .loc_020D8764            ; 020D8740 0700001a
	ldr      r1, [r7, #0x8c]          ; 020D8744 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D8748 d40191e5
	orr      r0, r0, #4               ; 020D874C 040080e3
	str      r0, [r1, #0x1d4]         ; 020D8750 d40181e5
	ldr      r0, [r7, #0x8c]          ; 020D8754 8c0097e5
	ldrsh    r1, [r7, #0x3a]          ; 020D8758 fa13d7e1
	add      r0, r0, #0x200           ; 020D875C 020c80e2
	strh     r1, [r0, #0x18]          ; 020D8760 b811c0e1
.loc_020D8764:
	mov      r6, #0                   ; 020D8764 0060a0e3
	mvn      r4, #0                   ; 020D8768 0040e0e3


Sub_020D876C::
; General logic (not yet identified)
; arm at 0x020D876C, 0x74 bytes
; calls: Sub_020DC4D4, Sub_020B802C, Sub_020D876C, Sub_020DC48C, Sub_020C7E50, ResourceRefAcquire
; called from 1 known site(s)
	.arm
	mov      r0, r6                   ; 020D876C 0600a0e1
	bl       Sub_020DC4D4             ; 020D8770 570f00eb
	str      r4, [sp]                 ; 020D8774 00408de5
	str      r4, [sp, #4]             ; 020D8778 04408de5
	ldr      r1, [r7, #0x20]          ; 020D877C 201097e5
	ldr      r2, [r7, #0x24]          ; 020D8780 242097e5
	ldr      r3, [r7, #0x28]          ; 020D8784 283097e5
	lsl      r1, r1, #0x10            ; 020D8788 0118a0e1
	lsl      r2, r2, #0x10            ; 020D878C 0228a0e1
	lsl      r3, r3, #0x10            ; 020D8790 0338a0e1
	asr      r1, r1, #0x10            ; 020D8794 4118a0e1
	asr      r2, r2, #0x10            ; 020D8798 4228a0e1
	asr      r3, r3, #0x10            ; 020D879C 4338a0e1
	bl       Sub_020B802C             ; 020D87A0 217effeb
	add      r0, r6, #1               ; 020D87A4 010086e2
	lsl      r0, r0, #0x10            ; 020D87A8 0008a0e1
	asr      r6, r0, #0x10            ; 020D87AC 4068a0e1
	cmp      r6, #3                   ; 020D87B0 030056e3
	blt      Sub_020D876C             ; 020D87B4 ecffffba
	mov      r4, #1                   ; 020D87B8 0140a0e3
	mov      r0, r4                   ; 020D87BC 0400a0e1
	bl       Sub_020DC48C             ; 020D87C0 310f00eb
	mov      r1, r0                   ; 020D87C4 0010a0e1
	mov      r0, r7                   ; 020D87C8 0700a0e1
	mov      r2, r4                   ; 020D87CC 0420a0e1
	bl       Sub_020C7E50             ; 020D87D0 9ebdffeb
	mov      r4, #0                   ; 020D87D4 0040a0e3
	mov      r0, r4                   ; 020D87D8 0400a0e1
	bl       ResourceRefAcquire       ; 020D87DC 52c1feeb


Sub_020D87E0::
; General logic (not yet identified)
; arm at 0x020D87E0, 0x7C bytes
; calls: Thunk_020DC4C4, Sub_020B8320, Sub_020892D0, Sub_020D87E0, UiMsgSlotLoad
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020D87E0 0400a0e1
	bl       Thunk_020DC4C4           ; 020D87E4 360f00eb
	ldr      r2, [r7, #0x28]          ; 020D87E8 282097e5
	mov      r1, r0                   ; 020D87EC 0010a0e1
	lsl      r0, r2, #0x10            ; 020D87F0 0208a0e1
	asr      r0, r0, #0x10            ; 020D87F4 4008a0e1
	str      r0, [sp]                 ; 020D87F8 00008de5
	ldr      r0, [r7, #0x24]          ; 020D87FC 240097e5
	ldr      r2, [r7, #0x20]          ; 020D8800 202097e5
	sub      r0, r0, #1               ; 020D8804 010040e2
	lsl      r2, r2, #0x10            ; 020D8808 0228a0e1
	lsl      r3, r0, #0x10            ; 020D880C 0038a0e1
	ldr      r6, [r7, #0x8c]          ; 020D8810 8c6097e5
	asr      r2, r2, #0x10            ; 020D8814 4228a0e1
	ldr      r0, [r6, r4, lsl #2]     ; 020D8818 040196e7
	asr      r3, r3, #0x10            ; 020D881C 4338a0e1
	bl       Sub_020B8320             ; 020D8820 be7effeb
	ldr      r0, [r7, #0x8c]          ; 020D8824 8c0097e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D8828 040190e7
	bl       Sub_020892D0             ; 020D882C a7c2feeb
	add      r0, r4, #1               ; 020D8830 010084e2
	lsl      r0, r0, #0x10            ; 020D8834 0008a0e1
	asr      r4, r0, #0x10            ; 020D8838 4048a0e1
	cmp      r4, #3                   ; 020D883C 030054e3
	blt      Sub_020D87E0             ; 020D8840 e6ffffba
	mov      r0, r7                   ; 020D8844 0700a0e1
	mov      r1, #1                   ; 020D8848 0110a0e3
	bl       UiMsgSlotLoad            ; 020D884C 22beffeb
	mov      r6, #0                   ; 020D8850 0060a0e3
	mov      r4, #1                   ; 020D8854 0140a0e3
	mvn      r8, #0                   ; 020D8858 0080e0e3


Sub_020D885C::
; General logic (not yet identified)
; arm at 0x020D885C, 0xA0 bytes
; calls: Sub_020DC4B0, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020D885C, UiObjSlotsResetOrFree, Thunk_020DC4A0, Sub_020C6D20 ...
; called from 1 known site(s)
	.arm
	add      r0, r6, #9               ; 020D885C 090086e2
	lsl      r0, r0, #1               ; 020D8860 8000a0e1
	bl       Sub_020DC4B0             ; 020D8864 110f00eb
	mov      r2, r0                   ; 020D8868 0020a0e1
	mov      r0, r7                   ; 020D886C 0700a0e1
	mov      r1, r4                   ; 020D8870 0410a0e1
	bl       UiMsgSlotGetString       ; 020D8874 32beffeb
	ldr      r2, [r7, #0x8c]          ; 020D8878 8c2097e5
	mov      r1, r5                   ; 020D887C 0510a0e1
	ldr      sb, [r2, #4]             ; 020D8880 049092e5
	lsl      r2, r6, #4               ; 020D8884 0622a0e1
	str      r8, [sp]                 ; 020D8888 00808de5
	str      r0, [sp, #4]             ; 020D888C 04008de5
	mov      r0, sb                   ; 020D8890 0900a0e1
	mov      r3, r5                   ; 020D8894 0530a0e1
	bl       Sub_0208927C             ; 020D8898 77c2feeb
	mov      r0, sb                   ; 020D889C 0900a0e1
	bl       Sub_020892A4             ; 020D88A0 7fc2feeb
	add      r0, r6, #1               ; 020D88A4 010086e2
	lsl      r0, r0, #0x10            ; 020D88A8 0008a0e1
	asr      r6, r0, #0x10            ; 020D88AC 4068a0e1
	cmp      r6, #5                   ; 020D88B0 050056e3
	blt      Sub_020D885C             ; 020D88B4 e8ffffba
	mov      r0, r7                   ; 020D88B8 0700a0e1
	mov      r1, r5                   ; 020D88BC 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020D88C0 a1b8ffeb
	mov      r0, r5                   ; 020D88C4 0500a0e1
	bl       Thunk_020DC4A0           ; 020D88C8 f40e00eb
	mov      r1, r0                   ; 020D88CC 0010a0e1
	mov      r0, r7                   ; 020D88D0 0700a0e1
	mov      r2, #0xb                 ; 020D88D4 0b20a0e3
	bl       Sub_020C6D20             ; 020D88D8 10b9ffeb
	mov      r0, r7                   ; 020D88DC 0700a0e1
	bl       Sub_020D8970             ; 020D88E0 220000eb
	ldr      r1, [r7, #0x8c]          ; 020D88E4 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D88E8 d40191e5
	orr      r0, r0, #1               ; 020D88EC 010080e3
	str      r0, [r1, #0x1d4]         ; 020D88F0 d40181e5
	add      sp, sp, #8               ; 020D88F4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020D88F8 f883bde8


Sub_020D88FC::
; General logic (not yet identified)
; arm at 0x020D88FC, 0x10 bytes
; calls: TaskGetCurrent, Sub_020D8DC0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D88FC 08402de9
	bl       TaskGetCurrent           ; 020D8900 0e82feeb
	bl       Sub_020D8DC0             ; 020D8904 2d0100eb
	pop      {r3, pc}                 ; 020D8908 0880bde8


Sub_020D890C::
; General logic (not yet identified)
; arm at 0x020D890C, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D890C 38402de9
	bl       TaskGetCurrent           ; 020D8910 0a82feeb
	mov      r5, r0                   ; 020D8914 0050a0e1
	mov      r4, #0                   ; 020D8918 0040a0e3


Sub_020D891C::
; General logic (not yet identified)
; arm at 0x020D891C, 0x54 bytes
; calls: Sub_020B8308, Sub_020D891C, ResourceRefRelease, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020D891C 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D8920 040190e7
	bl       Sub_020B8308             ; 020D8924 777effeb
	add      r0, r4, #1               ; 020D8928 010084e2
	lsl      r0, r0, #0x10            ; 020D892C 0008a0e1
	asr      r4, r0, #0x10            ; 020D8930 4048a0e1
	cmp      r4, #3                   ; 020D8934 030054e3
	blt      Sub_020D891C             ; 020D8938 f7ffffba
	mov      r0, #0                   ; 020D893C 0000a0e3
	bl       ResourceRefRelease       ; 020D8940 17c1feeb
	mov      r4, #1                   ; 020D8944 0140a0e3
	mov      r0, r5                   ; 020D8948 0500a0e1
	mov      r1, r4                   ; 020D894C 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D8950 7db8ffeb
	mov      r0, r5                   ; 020D8954 0500a0e1
	mov      r1, r4                   ; 020D8958 0410a0e1
	bl       Sub_020C7EFC             ; 020D895C 66bdffeb
	mov      r0, r5                   ; 020D8960 0500a0e1
	mov      r1, r4                   ; 020D8964 0410a0e1
	bl       UiMsgSlotFree            ; 020D8968 efbdffeb
	pop      {r3, r4, r5, pc}         ; 020D896C 3880bde8


Sub_020D8970::
; General logic (not yet identified)
; arm at 0x020D8970, 0x184 bytes
; calls: Sub_020AE81C, Sub_020892D0, Sub_020AE894, Sub_0208927C, Sub_020892A4, Sub_020AE97C, Sub_020B8598, Sub_020AEB70 ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D8970 f04f2de9
	sub      sp, sp, #0x44            ; 020D8974 44d04de2
	mov      r4, r0                   ; 020D8978 0040a0e1
	mov      fp, #0                   ; 020D897C 00b0a0e3
	bl       Sub_020AE81C             ; 020D8980 a557ffeb
	cmp      r0, #0                   ; 020D8984 000050e3
	addeq    sp, sp, #0x44            ; 020D8988 44d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D898C f08fbd08
	ldr      r0, [r4, #0x8c]          ; 020D8990 8c0094e5
	ldr      r0, [r0]                 ; 020D8994 000090e5
	bl       Sub_020892D0             ; 020D8998 4cc2feeb
	ldr      r0, [r4, #0x8c]          ; 020D899C 8c0094e5
	ldr      r0, [r0, #8]             ; 020D89A0 080090e5
	bl       Sub_020892D0             ; 020D89A4 49c2feeb
	ldr      r0, [r4, #0x8c]          ; 020D89A8 8c0094e5
	add      r0, r0, #0x200           ; 020D89AC 020c80e2
	ldrsh    sb, [r0, #0x18]          ; 020D89B0 f891d0e1
	mov      r0, sb                   ; 020D89B4 0900a0e1
	bl       Sub_020AE894             ; 020D89B8 b557ffeb
	ldr      r1, [r4, #0x8c]          ; 020D89BC 8c1094e5
	mvn      r5, #0                   ; 020D89C0 0050e0e3
	ldr      r6, [r1]                 ; 020D89C4 006091e5
	mov      r1, fp                   ; 020D89C8 0b10a0e1
	str      r5, [sp]                 ; 020D89CC 00508de5
	str      r0, [sp, #4]             ; 020D89D0 04008de5
	mov      r0, r6                   ; 020D89D4 0600a0e1
	mov      r2, fp                   ; 020D89D8 0b20a0e1
	mov      r3, fp                   ; 020D89DC 0b30a0e1
	bl       Sub_0208927C             ; 020D89E0 25c2feeb
	mov      r0, r6                   ; 020D89E4 0600a0e1
	bl       Sub_020892A4             ; 020D89E8 2dc2feeb
	mov      r0, sb                   ; 020D89EC 0900a0e1
	bl       Sub_020AE97C             ; 020D89F0 e157ffeb
	mov      r1, r0                   ; 020D89F4 0010a0e1
	mov      r0, #8                   ; 020D89F8 0800a0e3
	stm      sp, {r0, fp}             ; 020D89FC 01088de8
	ldr      r0, [r4, #0x8c]          ; 020D8A00 8c0094e5
	mov      r2, #0x48                ; 020D8A04 4820a0e3
	ldr      r0, [r0, #8]             ; 020D8A08 080090e5
	mov      r3, fp                   ; 020D8A0C 0b30a0e1
	bl       Sub_020B8598             ; 020D8A10 e07effeb
	mov      r0, sb                   ; 020D8A14 0900a0e1
	bl       Sub_020AEB70             ; 020D8A18 5458ffeb
	strh     r0, [sp, #0x2e]          ; 020D8A1C be02cde1
	ldrsh    r1, [sp, #0x2e]          ; 020D8A20 fe12dde1
	cmp      r1, r5                   ; 020D8A24 050051e1
	beq      .loc_020D8A74            ; 020D8A28 1100000a
	mov      r0, #1                   ; 020D8A2C 0100a0e3
	bl       Sub_020C88B4             ; 020D8A30 9fbfffeb
	strh     r0, [sp, #0x30]          ; 020D8A34 b003cde1
	ldrsh    r0, [sp, #0x30]          ; 020D8A38 f003dde1
	cmp      r0, r5                   ; 020D8A3C 050050e1
	beq      .loc_020D8A74            ; 020D8A40 0b00000a
	bl       MsgGetStringBank7        ; 020D8A44 8ab600eb
	ldr      r2, [r4, #0x8c]          ; 020D8A48 8c2094e5
	mov      r1, fp                   ; 020D8A4C 0b10a0e1
	ldr      r6, [r2, #8]             ; 020D8A50 086092e5
	mov      r3, fp                   ; 020D8A54 0b30a0e1
	str      r5, [sp]                 ; 020D8A58 00508de5
	str      r0, [sp, #4]             ; 020D8A5C 04008de5
	mov      r0, r6                   ; 020D8A60 0600a0e1
	mov      r2, #0x20                ; 020D8A64 2020a0e3
	bl       Sub_0208927C             ; 020D8A68 03c2feeb
	mov      r0, r6                   ; 020D8A6C 0600a0e1
	bl       Sub_020892A4             ; 020D8A70 0bc2feeb
.loc_020D8A74:
	mov      r0, sb                   ; 020D8A74 0900a0e1
	mov      r8, #2                   ; 020D8A78 0280a0e3
	bl       Sub_020AEBE4             ; 020D8A7C 5858ffeb
	strh     r0, [sp, #0x2e]          ; 020D8A80 be02cde1
	ldrsh    r1, [sp, #0x2e]          ; 020D8A84 fe12dde1
	mvn      r5, #0                   ; 020D8A88 0050e0e3
	cmp      r1, r5                   ; 020D8A8C 050051e1
	beq      .loc_020D8ADC            ; 020D8A90 1100000a
	mov      r0, fp                   ; 020D8A94 0b00a0e1
	bl       Sub_020C88B4             ; 020D8A98 85bfffeb
	strh     r0, [sp, #0x30]          ; 020D8A9C b003cde1
	ldrsh    r0, [sp, #0x30]          ; 020D8AA0 f003dde1
	cmp      r0, r5                   ; 020D8AA4 050050e1
	beq      .loc_020D8ADC            ; 020D8AA8 0b00000a
	bl       MsgGetStringBank7        ; 020D8AAC 70b600eb
	ldr      r2, [r4, #0x8c]          ; 020D8AB0 8c2094e5
	mov      r1, fp                   ; 020D8AB4 0b10a0e1
	ldr      r6, [r2, #8]             ; 020D8AB8 086092e5
	mov      r3, fp                   ; 020D8ABC 0b30a0e1
	str      r5, [sp]                 ; 020D8AC0 00508de5
	str      r0, [sp, #4]             ; 020D8AC4 04008de5
	mov      r0, r6                   ; 020D8AC8 0600a0e1
	mov      r2, #0x30                ; 020D8ACC 3020a0e3
	bl       Sub_0208927C             ; 020D8AD0 e9c1feeb
	mov      r0, r6                   ; 020D8AD4 0600a0e1
	bl       Sub_020892A4             ; 020D8AD8 f1c1feeb
.loc_020D8ADC:
	mov      r0, sb                   ; 020D8ADC 0900a0e1
	bl       Sub_020AE8B8             ; 020D8AE0 7457ffeb
	mov      r7, #0                   ; 020D8AE4 0070a0e3
	mov      sl, r0                   ; 020D8AE8 00a0a0e1
	mov      r6, r7                   ; 020D8AEC 0760a0e1
	mov      r5, #0xc                 ; 020D8AF0 0c50a0e3


Sub_020D8AF4::
; Uses multiply instructions
; arm at 0x020D8AF4, 0x30 bytes
; calls: Sub_020D8B24, Sub_020AC8E4
; called from 1 known site(s)
	.arm
	smlabb   r0, r6, r5, sl           ; 020D8AF4 86a500e1
	ldrsh    r0, [r0, #0x5a]          ; 020D8AF8 fa05d0e1
	cmp      r0, #0                   ; 020D8AFC 000050e3
	ble      Sub_020D8B24             ; 020D8B00 070000da
	bl       Sub_020AC8E4             ; 020D8B04 764fffeb
	cmp      r0, #0                   ; 020D8B08 000050e3
	beq      Sub_020D8B24             ; 020D8B0C 0400000a
	ldrsb    r0, [r0]                 ; 020D8B10 d000d0e1
	cmp      r0, #3                   ; 020D8B14 030050e3
	addeq    r0, r7, #1               ; 020D8B18 01008702
	lsleq    r0, r0, #0x10            ; 020D8B1C 0008a001
	asreq    r7, r0, #0x10            ; 020D8B20 4078a001


Sub_020D8B24::
; General logic (not yet identified)
; arm at 0x020D8B24, 0x58 bytes
; calls: Sub_020D8AF4, Sub_020B8598, Sub_020AEB70, Sub_020D8B7C, Sub_020D8B80
; called from 1 known site(s)
	.arm
	add      r0, r6, #1               ; 020D8B24 010086e2
	lsl      r0, r0, #0x10            ; 020D8B28 0008a0e1
	asr      r6, r0, #0x10            ; 020D8B2C 4068a0e1
	cmp      r6, #6                   ; 020D8B30 060056e3
	blt      Sub_020D8AF4             ; 020D8B34 eeffffba
	mov      r0, #8                   ; 020D8B38 0800a0e3
	stm      sp, {r0, fp}             ; 020D8B3C 01088de8
	ldr      r0, [r4, #0x8c]          ; 020D8B40 8c0094e5
	mov      r1, r7                   ; 020D8B44 0710a0e1
	ldr      r0, [r0, #8]             ; 020D8B48 080090e5
	mov      r2, #0x48                ; 020D8B4C 4820a0e3
	mov      r3, #0x10                ; 020D8B50 1030a0e3
	bl       Sub_020B8598             ; 020D8B54 8f7effeb
	mov      r0, sb                   ; 020D8B58 0900a0e1
	bl       Sub_020AEB70             ; 020D8B5C 0358ffeb
	str      r0, [sp, #8]             ; 020D8B60 08008de5
	add      r0, sl, r0               ; 020D8B64 00008ae0
	ldrb     r5, [r0, #0xa2]          ; 020D8B68 a250d0e5
	cmp      r5, #0                   ; 020D8B6C 000055e3
	blt      Sub_020D8B7C             ; 020D8B70 010000ba
	cmp      r5, #0xa                 ; 020D8B74 0a0055e3
	ble      Sub_020D8B80             ; 020D8B78 000000da


Sub_020D8B7C::
; General logic (not yet identified)
; arm at 0x020D8B7C, 0x4 bytes
; called from 1 known site(s)
	.arm
	mov      r5, #0                   ; 020D8B7C 0050a0e3


Sub_020D8B80::
; General logic (not yet identified)
; arm at 0x020D8B80, 0x34 bytes
; calls: Sub_020AEBE4, Sub_020D8BB4, Sub_020D8BB8
; called from 1 known site(s)
	.arm
	sub      r0, r5, #1               ; 020D8B80 010045e2
	lsl      r0, r0, #0x10            ; 020D8B84 0008a0e1
	asrs     r5, r0, #0x10            ; 020D8B88 4058b0e1
	mov      r0, sb                   ; 020D8B8C 0900a0e1
	movmi    r5, #0                   ; 020D8B90 0050a043
	bl       Sub_020AEBE4             ; 020D8B94 1258ffeb
	mov      r3, r0                   ; 020D8B98 0030a0e1
	add      r0, sl, r3               ; 020D8B9C 03008ae0
	ldrb     r0, [r0, #0xa2]          ; 020D8BA0 a200d0e5
	cmp      r0, #0                   ; 020D8BA4 000050e3
	blt      Sub_020D8BB4             ; 020D8BA8 010000ba
	cmp      r0, #0xa                 ; 020D8BAC 0a0050e3
	ble      Sub_020D8BB8             ; 020D8BB0 000000da


Sub_020D8BB4::
; General logic (not yet identified)
; arm at 0x020D8BB4, 0x4 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #0                   ; 020D8BB4 0000a0e3


Sub_020D8BB8::
; General logic (not yet identified)
; arm at 0x020D8BB8, 0x4C bytes
; calls: Sub_020D85D4, Sub_020D90FC
; called from 1 known site(s)
	.arm
	sub      r0, r0, #1               ; 020D8BB8 010040e2
	lsl      r0, r0, #0x10            ; 020D8BBC 0008a0e1
	asrs     r0, r0, #0x10            ; 020D8BC0 4008b0e1
	movmi    r0, #0                   ; 020D8BC4 0000a043
	str      r0, [sp]                 ; 020D8BC8 00008de5
	ldr      r1, [sp, #8]             ; 020D8BCC 08109de5
	add      r6, sp, #0x2e            ; 020D8BD0 2e608de2
	mov      r2, r5                   ; 020D8BD4 0520a0e1
	mov      r0, #2                   ; 020D8BD8 0200a0e3
	str      r6, [sp, #4]             ; 020D8BDC 04608de5
	bl       Sub_020D85D4             ; 020D8BE0 7bfeffeb
	add      sb, sp, #0xc             ; 020D8BE4 0c908de2
	mov      r0, r6                   ; 020D8BE8 0600a0e1
	mov      r2, sb                   ; 020D8BEC 0920a0e1
	mov      r1, #9                   ; 020D8BF0 0910a0e3
	bl       Sub_020D90FC             ; 020D8BF4 400100eb
	mov      sl, #0                   ; 020D8BF8 00a0a0e3
	add      r7, sp, #0x14            ; 020D8BFC 14708de2
	mvn      r5, #0                   ; 020D8C00 0050e0e3


Sub_020D8C04::
; General logic (not yet identified)
; arm at 0x020D8C04, 0xAC bytes
; calls: ObjFlagsSet, Sub_020C6E30, Sub_02084F00, ObjFlagsClear, Sub_020D8C04, Sub_020AE81C, Sub_020D8CB0
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 020D8C04 8c0094e5
	mov      r1, r8                   ; 020D8C08 0810a0e1
	add      r0, r0, sl, lsl #2       ; 020D8C0C 0a0180e0
	ldr      r0, [r0, #0x34]          ; 020D8C10 340090e5
	bl       ObjFlagsSet              ; 020D8C14 1ab1feeb
	lsl      r0, sl, #1               ; 020D8C18 8a00a0e1
	ldrsh    r1, [sb, r0]             ; 020D8C1C f01099e1
	cmp      r1, r5                   ; 020D8C20 050051e1
	beq      .loc_020D8C5C            ; 020D8C24 0c00000a
	mov      r0, fp                   ; 020D8C28 0b00a0e1
	mov      r2, r7                   ; 020D8C2C 0720a0e1
	bl       Sub_020C6E30             ; 020D8C30 7eb8ffeb
	ldr      r0, [r4, #0x8c]          ; 020D8C34 8c0094e5
	ldrsh    r1, [sp, #0x14]          ; 020D8C38 f411dde1
	add      r0, r0, sl, lsl #2       ; 020D8C3C 0a0180e0
	ldr      r0, [r0, #0x34]          ; 020D8C40 340090e5
	bl       Sub_02084F00             ; 020D8C44 adb0feeb
	ldr      r0, [r4, #0x8c]          ; 020D8C48 8c0094e5
	mov      r1, r8                   ; 020D8C4C 0810a0e1
	add      r0, r0, sl, lsl #2       ; 020D8C50 0a0180e0
	ldr      r0, [r0, #0x34]          ; 020D8C54 340090e5
	bl       ObjFlagsClear            ; 020D8C58 13b1feeb
.loc_020D8C5C:
	add      r0, sl, #1               ; 020D8C5C 01008ae2
	lsl      r0, r0, #0x10            ; 020D8C60 0008a0e1
	asr      sl, r0, #0x10            ; 020D8C64 40a8a0e1
	cmp      sl, #4                   ; 020D8C68 04005ae3
	mov      r6, #2                   ; 020D8C6C 0260a0e3
	blt      Sub_020D8C04             ; 020D8C70 e3ffffba
	ldr      r0, [r4, #0x8c]          ; 020D8C74 8c0094e5
	add      r1, r0, #0x200           ; 020D8C78 021c80e2
	ldr      r0, [sp, #8]             ; 020D8C7C 08009de5
	strh     r0, [r1, #0x1a]          ; 020D8C80 ba01c1e1
	ldr      r1, [r4, #0x8c]          ; 020D8C84 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D8C88 d40191e5
	orr      r0, r0, #8               ; 020D8C8C 080080e3
	str      r0, [r1, #0x1d4]         ; 020D8C90 d40181e5
	bl       Sub_020AE81C             ; 020D8C94 e056ffeb
	cmp      r0, #1                   ; 020D8C98 010050e3
	ble      Sub_020D8CB0             ; 020D8C9C 030000da
	ldr      r0, [r4, #0x8c]          ; 020D8CA0 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020D8CA4 d40190e5
	tst      r0, #4                   ; 020D8CA8 040010e3
	beq      .loc_020D8CDC            ; 020D8CAC 0a00000a


Sub_020D8CB0::
; General logic (not yet identified)
; arm at 0x020D8CB0, 0x4 bytes
; called from 1 known site(s)
	.arm
	mov      r5, #0                   ; 020D8CB0 0050a0e3


Sub_020D8CB4::
; General logic (not yet identified)
; arm at 0x020D8CB4, 0x5C bytes
; calls: ObjFlagsSet, Sub_020D8CB4, ObjFlagsClear
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 020D8CB4 8c0094e5
	mov      r1, r6                   ; 020D8CB8 0610a0e1
	add      r0, r0, r5, lsl #2       ; 020D8CBC 050180e0
	ldr      r0, [r0, #0x48]          ; 020D8CC0 480090e5
	bl       ObjFlagsSet              ; 020D8CC4 eeb0feeb
	add      r0, r5, #1               ; 020D8CC8 010085e2
	lsl      r0, r0, #0x10            ; 020D8CCC 0008a0e1
	asr      r5, r0, #0x10            ; 020D8CD0 4058a0e1
	cmp      r5, #2                   ; 020D8CD4 020055e3
	blt      Sub_020D8CB4             ; 020D8CD8 f5ffffba
.loc_020D8CDC:
	ldr      r1, [r4, #0x8c]          ; 020D8CDC 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D8CE0 d40191e5
	tst      r0, #2                   ; 020D8CE4 020010e3
	beq      .loc_020D8CF8            ; 020D8CE8 0200000a
	ldr      r0, [r1, #0x50]          ; 020D8CEC 500091e5
	mov      r1, #2                   ; 020D8CF0 0210a0e3
	bl       ObjFlagsClear            ; 020D8CF4 ecb0feeb
.loc_020D8CF8:
	ldr      r0, [r4, #0x8c]          ; 020D8CF8 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020D8CFC d40190e5
	tst      r0, #2                   ; 020D8D00 020010e3
	addeq    sp, sp, #0x44            ; 020D8D04 44d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D8D08 f08fbd08
	mov      r5, #0                   ; 020D8D0C 0050a0e3


Sub_020D8D10::
; General logic (not yet identified)
; arm at 0x020D8D10, 0x30 bytes
; calls: ObjFlagsSet, Sub_020D8D10
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 020D8D10 8c0094e5
	mov      r1, r6                   ; 020D8D14 0610a0e1
	add      r0, r0, r5, lsl #2       ; 020D8D18 050180e0
	ldr      r0, [r0, #0x28]          ; 020D8D1C 280090e5
	bl       ObjFlagsSet              ; 020D8D20 d7b0feeb
	add      r0, r5, #1               ; 020D8D24 010085e2
	lsl      r0, r0, #0x10            ; 020D8D28 0008a0e1
	asr      r5, r0, #0x10            ; 020D8D2C 4058a0e1
	cmp      r5, #2                   ; 020D8D30 020055e3
	blt      Sub_020D8D10             ; 020D8D34 f5ffffba
	add      sp, sp, #0x44            ; 020D8D38 44d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D8D3C f08fbde8


Sub_020D8D40::
; General logic (not yet identified)
; arm at 0x020D8D40, 0x80 bytes
; calls: Sub_020DC4B0, ObjDestroy, Thunk_020DC4A0, Sub_020B806C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D8D40 38402de9
	mov      r4, r0                   ; 020D8D44 0040a0e1
	ldr      r1, [r4, #0x8c]          ; 020D8D48 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D8D4C d40191e5
	tst      r0, #8                   ; 020D8D50 080010e3
	popeq    {r3, r4, r5, pc}         ; 020D8D54 3880bd08
	add      r0, r1, #0x200           ; 020D8D58 020c81e2
	ldrsh    r0, [r0, #0x1a]          ; 020D8D5C fa01d0e1
	add      r0, r0, #0x15            ; 020D8D60 150080e2
	lsl      r0, r0, #1               ; 020D8D64 8000a0e1
	bl       Sub_020DC4B0             ; 020D8D68 d00d00eb
	ldr      r1, [r4, #0x8c]          ; 020D8D6C 8c1094e5
	mov      r5, r0                   ; 020D8D70 0050a0e1
	ldr      r0, [r1, #0x44]          ; 020D8D74 440091e5
	bl       ObjDestroy               ; 020D8D78 09b0feeb
	mov      r0, #7                   ; 020D8D7C 0700a0e3
	bl       Thunk_020DC4A0           ; 020D8D80 c60d00eb
	mov      r3, r5                   ; 020D8D84 0530a0e1
	ldr      r1, [r4, #0x20]          ; 020D8D88 201094e5
	ldr      r2, [r4, #0x30]          ; 020D8D8C 302094e5
	lsl      r1, r1, #0x10            ; 020D8D90 0118a0e1
	asr      r1, r1, #0x10            ; 020D8D94 4118a0e1
	lsl      r2, r2, #0x10            ; 020D8D98 0228a0e1
	asr      r2, r2, #0x10            ; 020D8D9C 4228a0e1
	bl       Sub_020B806C             ; 020D8DA0 b17cffeb
	ldr      r1, [r4, #0x8c]          ; 020D8DA4 8c1094e5
	str      r0, [r1, #0x44]          ; 020D8DA8 440081e5
	ldr      r1, [r4, #0x8c]          ; 020D8DAC 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D8DB0 d40191e5
	bic      r0, r0, #8               ; 020D8DB4 0800c0e3
	str      r0, [r1, #0x1d4]         ; 020D8DB8 d40181e5
	pop      {r3, r4, r5, pc}         ; 020D8DBC 3880bde8


Sub_020D8DC0::
; General logic (not yet identified)
; arm at 0x020D8DC0, 0x184 bytes
; calls: Thunk_0207A3C0, Thunk_0207A3F0, Thunk_020DC4E8, Sub_020B8B0C, Sub_020AE81C, Sub_020D8F44
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020D8DC0 f0432de9
	sub      sp, sp, #0x14            ; 020D8DC4 14d04de2
	mov      sb, r0                   ; 020D8DC8 0090a0e1
	ldr      r1, [sb, #0x8c]          ; 020D8DCC 8c1099e5
	mov      r4, #0                   ; 020D8DD0 0040a0e3
	ldr      r0, [r1, #0x1d4]         ; 020D8DD4 d40191e5
	tst      r0, #0x10000000          ; 020D8DD8 010210e3
	addne    sp, sp, #0x14            ; 020D8DDC 14d08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 020D8DE0 f083bd18
	add      r0, r1, #0x100           ; 020D8DE4 010c81e2
	ldrsh    r7, [r0, #0xea]          ; 020D8DE8 fa7ed0e1
	bl       Thunk_0207A3C0           ; 020D8DEC 7385feeb
	mov      r5, r0                   ; 020D8DF0 0050a0e1
	bl       Thunk_0207A3F0           ; 020D8DF4 7d85feeb
	mov      r6, r0                   ; 020D8DF8 0060a0e1
	mov      r0, r4                   ; 020D8DFC 0400a0e1
	bl       Thunk_020DC4E8           ; 020D8E00 b80d00eb
	mov      r1, r0                   ; 020D8E04 0010a0e1
	mov      r0, r4                   ; 020D8E08 0400a0e1
	mov      r8, #9                   ; 020D8E0C 0980a0e3
	mov      r2, r8                   ; 020D8E10 0820a0e1
	bl       Sub_020B8B0C             ; 020D8E14 3c7fffeb
	mov      r0, r4                   ; 020D8E18 0400a0e1
	bl       Thunk_020DC4E8           ; 020D8E1C b10d00eb
	mov      r2, r8                   ; 020D8E20 0820a0e1
	mov      r1, r0                   ; 020D8E24 0010a0e1
	mov      r0, #1                   ; 020D8E28 0100a0e3
	bl       Sub_020B8B0C             ; 020D8E2C 367fffeb
	mov      r8, r0                   ; 020D8E30 0080a0e1
	ldr      r1, [sb, #0x8c]          ; 020D8E34 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020D8E38 d40191e5
	tst      r0, #2                   ; 020D8E3C 020010e3
	bne      .loc_020D8EA4            ; 020D8E40 1700001a
	tst      r6, #0x40                ; 020D8E44 400016e3
	beq      .loc_020D8E74            ; 020D8E48 0900000a
	add      r0, r1, #0x100           ; 020D8E4C 010c81e2
	ldrsh    r1, [r0, #0xea]          ; 020D8E50 fa1ed0e1
	sub      r1, r1, #1               ; 020D8E54 011041e2
	strh     r1, [r0, #0xea]          ; 020D8E58 ba1ec0e1
	ldr      r0, [sb, #0x8c]          ; 020D8E5C 8c0099e5
	add      r0, r0, #0x100           ; 020D8E60 010c80e2
	ldrsh    r1, [r0, #0xea]          ; 020D8E64 fa1ed0e1
	cmp      r1, #0                   ; 020D8E68 000051e3
	strhle   r4, [r0, #0xea]          ; 020D8E6C ba4ec0d1
	b        .loc_020D8EA4            ; 020D8E70 0b0000ea
.loc_020D8E74:
	tst      r6, #0x80                ; 020D8E74 800016e3
	beq      .loc_020D8EA4            ; 020D8E78 0900000a
	add      r0, r1, #0x100           ; 020D8E7C 010c81e2
	ldrsh    r1, [r0, #0xea]          ; 020D8E80 fa1ed0e1
	add      r1, r1, #1               ; 020D8E84 011081e2
	strh     r1, [r0, #0xea]          ; 020D8E88 ba1ec0e1
	ldr      r0, [sb, #0x8c]          ; 020D8E8C 8c0099e5
	add      r0, r0, #0x100           ; 020D8E90 010c80e2
	ldrsh    r1, [r0, #0xea]          ; 020D8E94 fa1ed0e1
	cmp      r1, #4                   ; 020D8E98 040051e3
	movge    r1, #4                   ; 020D8E9C 0410a0a3
	strhge   r1, [r0, #0xea]          ; 020D8EA0 ba1ec0a1
.loc_020D8EA4:
	bl       Sub_020AE81C             ; 020D8EA4 5c56ffeb
	cmp      r0, #1                   ; 020D8EA8 010050e3
	ble      Sub_020D8F44             ; 020D8EAC 240000da
	ldr      r2, [sb, #0x8c]          ; 020D8EB0 8c2099e5
	ldr      r1, [r2, #0x1d4]         ; 020D8EB4 d41192e5
	tst      r1, #4                   ; 020D8EB8 040011e3
	bne      Sub_020D8F44             ; 020D8EBC 2000001a
	tst      r6, #0x10                ; 020D8EC0 100016e3
	bne      .loc_020D8ED0            ; 020D8EC4 0100001a
	cmp      r8, #7                   ; 020D8EC8 070058e3
	bne      .loc_020D8EFC            ; 020D8ECC 0a00001a
.loc_020D8ED0:
	add      r1, r2, #0x200           ; 020D8ED0 021c82e2
	ldrsh    r2, [r1, #0x18]          ; 020D8ED4 f821d1e1
	add      r2, r2, #1               ; 020D8ED8 012082e2
	strh     r2, [r1, #0x18]          ; 020D8EDC b821c1e1
	ldr      r1, [sb, #0x8c]          ; 020D8EE0 8c1099e5
	add      r1, r1, #0x200           ; 020D8EE4 021c81e2
	ldrsh    r2, [r1, #0x18]          ; 020D8EE8 f821d1e1
	cmp      r2, r0                   ; 020D8EEC 000052e1
	movge    r0, #0                   ; 020D8EF0 0000a0a3
	strhge   r0, [r1, #0x18]          ; 020D8EF4 b801c1a1
	b        .loc_020D8F34            ; 020D8EF8 0d0000ea
.loc_020D8EFC:
	tst      r6, #0x20                ; 020D8EFC 200016e3
	bne      .loc_020D8F0C            ; 020D8F00 0100001a
	cmp      r8, #6                   ; 020D8F04 060058e3
	bne      Sub_020D8F44             ; 020D8F08 0d00001a
.loc_020D8F0C:
	add      r1, r2, #0x200           ; 020D8F0C 021c82e2
	ldrsh    r2, [r1, #0x18]          ; 020D8F10 f821d1e1
	sub      r2, r2, #1               ; 020D8F14 012042e2
	strh     r2, [r1, #0x18]          ; 020D8F18 b821c1e1
	ldr      r1, [sb, #0x8c]          ; 020D8F1C 8c1099e5
	add      r1, r1, #0x200           ; 020D8F20 021c81e2
	ldrsh    r2, [r1, #0x18]          ; 020D8F24 f821d1e1
	cmp      r2, #0                   ; 020D8F28 000052e3
	sublt    r0, r0, #1               ; 020D8F2C 010040b2
	strhlt   r0, [r1, #0x18]          ; 020D8F30 b801c1b1
.loc_020D8F34:
	ldr      r1, [sb, #0x8c]          ; 020D8F34 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020D8F38 d40191e5
	orr      r0, r0, #1               ; 020D8F3C 010080e3
	str      r0, [r1, #0x1d4]         ; 020D8F40 d40181e5


Sub_020D8F44::
; General logic (not yet identified)
; arm at 0x020D8F44, 0x24 bytes
; calls: Sub_020D8F68
; called from 1 known site(s)
	.arm
	cmp      r8, #0                   ; 020D8F44 000058e3
	blt      Sub_020D8F68             ; 020D8F48 060000ba
	cmp      r8, #4                   ; 020D8F4C 040058e3
	bgt      Sub_020D8F68             ; 020D8F50 040000ca
	ldr      r1, [sb, #0x8c]          ; 020D8F54 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020D8F58 d40191e5
	tst      r0, #2                   ; 020D8F5C 020010e3
	addeq    r0, r1, #0x100           ; 020D8F60 010c8102
	strheq   r8, [r0, #0xea]          ; 020D8F64 ba8ec001


Sub_020D8F68::
; General logic (not yet identified)
; arm at 0x020D8F68, 0x194 bytes
; calls: Sub_020C8314, Sub_0208C1D4, Sub_020D8970, Sub_020D8D40, ObjSetPosition, Sub_020BBA54
; called from 1 known site(s)
	.arm
	tst      r5, #2                   ; 020D8F68 020015e3
	bne      .loc_020D8F78            ; 020D8F6C 0100001a
	cmp      r8, #5                   ; 020D8F70 050058e3
	bne      .loc_020D8F80            ; 020D8F74 0100001a
.loc_020D8F78:
	mov      r4, #1                   ; 020D8F78 0140a0e3
	b        .loc_020D8FA0            ; 020D8F7C 070000ea
.loc_020D8F80:
	tst      r5, #1                   ; 020D8F80 010015e3
	bne      .loc_020D8F90            ; 020D8F84 0100001a
	cmp      r8, #8                   ; 020D8F88 080058e3
	bne      .loc_020D8FA0            ; 020D8F8C 0300001a
.loc_020D8F90:
	ldr      r0, [sb, #0x8c]          ; 020D8F90 8c0099e5
	ldr      r0, [r0, #0x1d4]         ; 020D8F94 d40190e5
	tst      r0, #2                   ; 020D8F98 020010e3
	movne    r4, #2                   ; 020D8F9C 0240a013
.loc_020D8FA0:
	cmp      r4, #0                   ; 020D8FA0 000054e3
	beq      .loc_020D9024            ; 020D8FA4 1e00000a
	cmp      r4, #1                   ; 020D8FA8 010054e3
	bne      .loc_020D8FF4            ; 020D8FAC 1000001a
	ldr      r2, [sb, #0x8c]          ; 020D8FB0 8c2099e5
	ldr      r0, [r2, #0x1d4]         ; 020D8FB4 d40192e5
	tst      r0, #2                   ; 020D8FB8 020010e3
	bne      .loc_020D8FC8            ; 020D8FBC 0100001a
	tst      r0, #4                   ; 020D8FC0 040010e3
	beq      .loc_020D8FDC            ; 020D8FC4 0400000a
.loc_020D8FC8:
	mvn      r1, #0                   ; 020D8FC8 0010e0e3
	str      r1, [r2, #0x1d8]         ; 020D8FCC d81182e5
	ldr      r0, [sb, #0x70]          ; 020D8FD0 700099e5
	str      r1, [r0]                 ; 020D8FD4 001080e5
	b        .loc_020D9024            ; 020D8FD8 110000ea
.loc_020D8FDC:
	bl       Sub_020C8314             ; 020D8FDC ccbcffeb
	ldr      r1, [sb, #0x8c]          ; 020D8FE0 8c1099e5
	mov      r2, #0x15                ; 020D8FE4 1520a0e3
	mov      r0, #2                   ; 020D8FE8 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020D8FEC d82181e5
	b        .loc_020D9020            ; 020D8FF0 0a0000ea
.loc_020D8FF4:
	cmp      r4, #2                   ; 020D8FF4 020054e3
	bne      .loc_020D9024            ; 020D8FF8 0900001a
	ldr      r0, [sb, #0x8c]          ; 020D8FFC 8c0099e5
	mvn      r1, #0                   ; 020D9000 0010e0e3
	str      r1, [r0, #0x1d8]         ; 020D9004 d81180e5
	ldr      r0, [sb, #0x8c]          ; 020D9008 8c0099e5
	ldr      r1, [sb, #0x70]          ; 020D900C 701099e5
	add      r0, r0, #0x200           ; 020D9010 020c80e2
	ldrsh    r2, [r0, #0x18]          ; 020D9014 f821d0e1
	mov      r0, #1                   ; 020D9018 0100a0e3
	str      r2, [r1]                 ; 020D901C 002081e5
.loc_020D9020:
	bl       Sub_0208C1D4             ; 020D9020 6bccfeeb
.loc_020D9024:
	ldr      r0, [sb, #0x8c]          ; 020D9024 8c0099e5
	ldr      r0, [r0, #0x1d4]         ; 020D9028 d40190e5
	tst      r0, #1                   ; 020D902C 010010e3
	mov      r0, sb                   ; 020D9030 0900a0e1
	beq      .loc_020D9040            ; 020D9034 0100000a
	bl       Sub_020D8970             ; 020D9038 4cfeffeb
	b        .loc_020D9044            ; 020D903C 000000ea
.loc_020D9040:
	bl       Sub_020D8D40             ; 020D9040 3effffeb
.loc_020D9044:
	ldr      r2, [sb, #0x8c]          ; 020D9044 8c2099e5
	add      r0, r2, #0x100           ; 020D9048 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020D904C fa1ed0e1
	cmp      r7, r1                   ; 020D9050 010057e1
	bne      .loc_020D9068            ; 020D9054 0300001a
	ldr      r0, [r2, #0x1d4]         ; 020D9058 d40192e5
	tst      r0, #1                   ; 020D905C 010010e3
	addeq    sp, sp, #0x14            ; 020D9060 14d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 020D9064 f083bd08
.loc_020D9068:
	lsl      r4, r1, #4               ; 020D9068 0142a0e1
	ldr      r0, [r2, #0x28]          ; 020D906C 280092e5
	add      r2, r4, #0x48            ; 020D9070 482084e2
	mov      r1, #0x18                ; 020D9074 1810a0e3
	bl       ObjSetPosition           ; 020D9078 79affeeb
	ldr      r0, [sb, #0x8c]          ; 020D907C 8c0099e5
	add      r2, r4, #0x48            ; 020D9080 482084e2
	ldr      r0, [r0, #0x2c]          ; 020D9084 2c0090e5
	mov      r1, #0xe8                ; 020D9088 e810a0e3
	bl       ObjSetPosition           ; 020D908C 74affeeb
	ldr      r1, [sb, #0x8c]          ; 020D9090 8c1099e5
	mov      r3, #7                   ; 020D9094 0730a0e3
	add      r0, r1, #0x100           ; 020D9098 010c81e2
	ldrsh    r2, [r0, #0xea]          ; 020D909C fa2ed0e1
	add      r1, r1, #0x200           ; 020D90A0 021c81e2
	ldrsh    r1, [r1, #0x18]          ; 020D90A4 f811d1e1
	add      r0, sp, #4               ; 020D90A8 04008de2
	sub      r4, sp, #0xc             ; 020D90AC 0c404de2
	str      r3, [sp, #4]             ; 020D90B0 04308de5
	strh     r2, [sp, #0xc]           ; 020D90B4 bc20cde1
	strh     r1, [sp, #0xe]           ; 020D90B8 be10cde1
	ldm      r0, {r0, r1, r2, r3}     ; 020D90BC 0f0090e8
	stm      r4, {r0, r1, r2, r3}     ; 020D90C0 0f0084e8
	ldr      r0, [sb, #0x1c]          ; 020D90C4 1c0099e5
	ldm      r4, {r1, r2, r3}         ; 020D90C8 0e0094e8
	rsb      r0, r0, #1               ; 020D90CC 010060e2
	lsl      r0, r0, #0x10            ; 020D90D0 0008a0e1
	asr      r0, r0, #0x10            ; 020D90D4 4008a0e1
	bl       Sub_020BBA54             ; 020D90D8 5d8affeb
	mov      r0, #0                   ; 020D90DC 0000a0e3
	bl       Sub_0208C1D4             ; 020D90E0 3bccfeeb
	ldr      r1, [sb, #0x8c]          ; 020D90E4 8c1099e5
	ldr      r0, [r1, #0x1d4]         ; 020D90E8 d40191e5
	bic      r0, r0, #1               ; 020D90EC 0100c0e3
	str      r0, [r1, #0x1d4]         ; 020D90F0 d40181e5
	add      sp, sp, #0x14            ; 020D90F4 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020D90F8 f083bde8


Sub_020D90FC::
; Contains a loop
; arm at 0x020D90FC, 0x7C bytes
; calls: HeapAlloc, AllocCountInc, Sub_020D9178
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D90FC f04f2de9
	sub      sp, sp, #0x14            ; 020D9100 14d04de2
	ldr      r3, [pc, #0x1a8]         ; 020D9104 a8319fe5
	mov      sl, r0                   ; 020D9108 00a0a0e1
	mov      r8, r1                   ; 020D910C 0180a0e1
	mov      r7, r2                   ; 020D9110 0270a0e1
	ldr      r0, [r3]                 ; 020D9114 000093e5
	lsl      r1, r8, #3               ; 020D9118 8811a0e1
	mov      r2, #4                   ; 020D911C 0420a0e3
	mov      sb, #0                   ; 020D9120 0090a0e3
	mvn      r4, #0                   ; 020D9124 0040e0e3
	mov      r5, #0x63                ; 020D9128 6350a0e3
	bl       HeapAlloc                ; 020D912C 663dfdeb
	movs     r6, r0                   ; 020D9130 0060b0e1
	beq      .loc_020D913C            ; 020D9134 0000000a
	bl       AllocCountInc            ; 020D9138 f683feeb
.loc_020D913C:
	cmp      r8, #0                   ; 020D913C 000058e3
	mov      r3, #0                   ; 020D9140 0030a0e3
	ble      Sub_020D9178             ; 020D9144 0b0000da
.loc_020D9148:
	lsl      r0, r3, #3               ; 020D9148 8301a0e1
	strh     r3, [r6, r0]             ; 020D914C b03086e1
	lsl      r0, r3, #1               ; 020D9150 8300a0e1
	ldrsh    r2, [sl, r0]             ; 020D9154 f0209ae1
	add      r1, r6, r3, lsl #3       ; 020D9158 831186e0
	add      r0, r3, #1               ; 020D915C 010083e2
	lsl      r0, r0, #0x10            ; 020D9160 0008a0e1
	strh     r2, [r1, #2]             ; 020D9164 b220c1e1
	strh     sb, [r1, #4]             ; 020D9168 b490c1e1
	cmp      r8, r0, asr #16          ; 020D916C 400858e1
	asr      r3, r0, #0x10            ; 020D9170 4038a0e1
	bgt      .loc_020D9148            ; 020D9174 f3ffffca


Sub_020D9178::
; General logic (not yet identified)
; arm at 0x020D9178, 0xC bytes
; called from 1 known site(s)
	.arm
	mov      r3, #0                   ; 020D9178 0030a0e3
	mov      sb, r3                   ; 020D917C 0390a0e1
	add      r1, sp, #0               ; 020D9180 00108de2


Sub_020D9184::
; General logic (not yet identified)
; arm at 0x020D9184, 0x2C bytes
; calls: Sub_020D9184
; called from 1 known site(s)
	.arm
	add      r0, r3, #1               ; 020D9184 010083e2
	lsl      r0, r0, #0x10            ; 020D9188 0008a0e1
	lsl      r2, r3, #1               ; 020D918C 8320a0e1
	asr      r3, r0, #0x10            ; 020D9190 4038a0e1
	strh     sb, [r1, r2]             ; 020D9194 b29081e1
	cmp      r3, #5                   ; 020D9198 050053e3
	blt      Sub_020D9184             ; 020D919C f8ffffba
	add      r2, sp, #0xa             ; 020D91A0 0a208de2
	mov      r1, #1                   ; 020D91A4 0110a0e3
	add      fp, sp, #0               ; 020D91A8 00b08de2
	mvn      r0, #0                   ; 020D91AC 0000e0e3


Sub_020D91B0::
; General logic (not yet identified)
; arm at 0x020D91B0, 0x48 bytes
; calls: Sub_020D920C, Sub_020D91F8
; called from 1 known site(s)
	.arm
	mov      sl, #0                   ; 020D91B0 00a0a0e3
	cmp      r8, #0                   ; 020D91B4 000058e3
	ble      Sub_020D920C             ; 020D91B8 130000da
.loc_020D91BC:
	add      ip, r6, sl, lsl #3       ; 020D91BC 8ac186e0
	lsl      lr, sl, #3               ; 020D91C0 8ae1a0e1
	ldrh     r3, [ip, #4]             ; 020D91C4 b430dce1
	cmp      r3, #1                   ; 020D91C8 010053e3
	beq      Sub_020D91F8             ; 020D91CC 0900000a
	ldrsh    r3, [ip, #2]             ; 020D91D0 f230dce1
	cmp      r4, r3                   ; 020D91D4 030054e1
	movlt    r4, r3                   ; 020D91D8 0340a0b1
	ldrshlt  r5, [r6, lr]             ; 020D91DC fe5096b1
	blt      Sub_020D91F8             ; 020D91E0 040000ba
	bne      Sub_020D91F8             ; 020D91E4 0300001a
	ldrsh    ip, [r6, lr]             ; 020D91E8 fec096e1
	cmp      ip, r5                   ; 020D91EC 05005ce1
	movlt    r4, r3                   ; 020D91F0 0340a0b1
	movlt    r5, ip                   ; 020D91F4 0c50a0b1


Sub_020D91F8::
; Leaf function (calls nothing)
; arm at 0x020D91F8, 0x14 bytes
; called from 1 known site(s)
	.arm
	add      r3, sl, #1               ; 020D91F8 01308ae2
	lsl      r3, r3, #0x10            ; 020D91FC 0338a0e1
	cmp      r8, r3, asr #16          ; 020D9200 430858e1
	asr      sl, r3, #0x10            ; 020D9204 43a8a0e1
	bgt      .loc_020D91BC            ; 020D9208 ebffffca


Sub_020D920C::
; Contains a loop
; arm at 0x020D920C, 0x74 bytes
; calls: Sub_020D91B0, Sub_020D9280
; called from 1 known site(s)
	.arm
	add      r3, sb, #1               ; 020D920C 013089e2
	lsl      r3, r3, #0x10            ; 020D9210 0338a0e1
	lsl      sl, sb, #1               ; 020D9214 89a0a0e1
	asr      sb, r3, #0x10            ; 020D9218 4398a0e1
	add      r3, r6, r5, lsl #3       ; 020D921C 853186e0
	strh     r5, [r2, sl]             ; 020D9220 ba5082e1
	strh     r4, [fp, sl]             ; 020D9224 ba408be1
	strh     r1, [r3, #4]             ; 020D9228 b410c3e1
	mov      r4, r0                   ; 020D922C 0040a0e1
	cmp      sb, #5                   ; 020D9230 050059e3
	mov      r5, #0x63                ; 020D9234 6350a0e3
	blt      Sub_020D91B0             ; 020D9238 dcffffba
	ldrsh    r1, [sp, #6]             ; 020D923C f610dde1
	ldrsh    r0, [sp, #8]             ; 020D9240 f800dde1
	mov      r4, #4                   ; 020D9244 0440a0e3
	cmp      r1, r0                   ; 020D9248 000051e1
	moveq    r4, #3                   ; 020D924C 0340a003
	cmp      r4, #0                   ; 020D9250 000054e3
	mov      r0, #0                   ; 020D9254 0000a0e3
	ble      Sub_020D9280             ; 020D9258 080000da
	add      r2, sp, #0xa             ; 020D925C 0a208de2
.loc_020D9260:
	lsl      r3, r0, #1               ; 020D9260 8030a0e1
	ldrsh    r1, [r2, r3]             ; 020D9264 f31092e1
	add      r0, r0, #1               ; 020D9268 010080e2
	lsl      r0, r0, #0x10            ; 020D926C 0008a0e1
	strh     r1, [r7, r3]             ; 020D9270 b31087e1
	cmp      r4, r0, asr #16          ; 020D9274 400854e1
	asr      r0, r0, #0x10            ; 020D9278 4008a0e1
	bgt      .loc_020D9260            ; 020D927C f7ffffca


Sub_020D9280::
; General logic (not yet identified)
; arm at 0x020D9280, 0x38 bytes
; calls: AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	cmp      r4, #3                   ; 020D9280 030054e3
	lsleq    r0, r4, #1               ; 020D9284 8400a001
	mvneq    r1, #0                   ; 020D9288 0010e003
	strheq   r1, [r7, r0]             ; 020D928C b0108701
	cmp      r6, #0                   ; 020D9290 000056e3
	beq      .loc_020D929C            ; 020D9294 0000000a
	bl       AllocCountDec            ; 020D9298 a483feeb
.loc_020D929C:
	ldr      r0, [pc, #0x10]          ; 020D929C 10009fe5
	mov      r1, r6                   ; 020D92A0 0610a0e1
	ldr      r0, [r0]                 ; 020D92A4 000090e5
	bl       HeapFree                 ; 020D92A8 133dfdeb
	add      sp, sp, #0x14            ; 020D92AC 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D92B0 f08fbde8
	.word    0x02173614          ; 020D92B4


Sub_020D92B8::
; General logic (not yet identified)
; arm at 0x020D92B8, 0x80 bytes
; calls: Sub_020DC4F8, Sub_020C7E50, Sub_020DC554, Sub_020B802C, ResourceRefAcquire
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D92B8 f84f2de9
	sub      sp, sp, #8               ; 020D92BC 08d04de2
	mov      r5, r0                   ; 020D92C0 0050a0e1
	mov      r4, #0                   ; 020D92C4 0040a0e3
	ldr      r1, [r5, #0x8c]          ; 020D92C8 8c1095e5
	mov      r0, r4                   ; 020D92CC 0400a0e1
	str      r4, [r1, #0x1d4]         ; 020D92D0 d44181e5
	bl       Sub_020DC4F8             ; 020D92D4 870c00eb
	mov      r6, #1                   ; 020D92D8 0160a0e3
	mov      r1, r0                   ; 020D92DC 0010a0e1
	mov      r0, r5                   ; 020D92E0 0500a0e1
	mov      r2, r6                   ; 020D92E4 0620a0e1
	bl       Sub_020C7E50             ; 020D92E8 d8baffeb
	mov      r0, r4                   ; 020D92EC 0400a0e1
	bl       Sub_020DC554             ; 020D92F0 970c00eb
	sub      r1, r6, #2               ; 020D92F4 021046e2
	str      r1, [sp]                 ; 020D92F8 00108de5
	str      r1, [sp, #4]             ; 020D92FC 04108de5
	ldr      r1, [r5, #0x20]          ; 020D9300 201095e5
	ldr      r2, [r5, #0x24]          ; 020D9304 242095e5
	lsl      r1, r1, #0x10            ; 020D9308 0118a0e1
	asr      r1, r1, #0x10            ; 020D930C 4118a0e1
	lsl      r2, r2, #0x10            ; 020D9310 0228a0e1
	asr      r2, r2, #0x10            ; 020D9314 4228a0e1
	ldr      r3, [r5, #0x28]          ; 020D9318 283095e5
	lsl      r3, r3, #0x10            ; 020D931C 0338a0e1
	asr      r3, r3, #0x10            ; 020D9320 4338a0e1
	bl       Sub_020B802C             ; 020D9324 407bffeb
	mov      r0, r4                   ; 020D9328 0400a0e1
	bl       ResourceRefAcquire       ; 020D932C 7ebefeeb
	mov      r0, #3                   ; 020D9330 0300a0e3
	bl       ResourceRefAcquire       ; 020D9334 7cbefeeb


Sub_020D9338::
; General logic (not yet identified)
; arm at 0x020D9338, 0x80 bytes
; calls: Thunk_020DC544, Sub_020B8320, Sub_020892D0, Sub_020D9338, Sub_020C83D8
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020D9338 0400a0e1
	bl       Thunk_020DC544           ; 020D933C 800c00eb
	ldr      r2, [r5, #0x28]          ; 020D9340 282095e5
	mov      r1, r0                   ; 020D9344 0010a0e1
	lsl      r0, r2, #0x10            ; 020D9348 0208a0e1
	asr      r0, r0, #0x10            ; 020D934C 4008a0e1
	str      r0, [sp]                 ; 020D9350 00008de5
	ldr      r0, [r5, #0x24]          ; 020D9354 240095e5
	ldr      r6, [r5, #0x8c]          ; 020D9358 8c6095e5
	ldr      r2, [r5, #0x20]          ; 020D935C 202095e5
	sub      r0, r0, #1               ; 020D9360 010040e2
	lsl      r2, r2, #0x10            ; 020D9364 0228a0e1
	lsl      r3, r0, #0x10            ; 020D9368 0038a0e1
	ldr      r0, [r6, r4, lsl #2]     ; 020D936C 040196e7
	asr      r2, r2, #0x10            ; 020D9370 4228a0e1
	asr      r3, r3, #0x10            ; 020D9374 4338a0e1
	bl       Sub_020B8320             ; 020D9378 e87bffeb
	ldr      r0, [r5, #0x8c]          ; 020D937C 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D9380 040190e7
	bl       Sub_020892D0             ; 020D9384 d1bffeeb
	add      r0, r4, #1               ; 020D9388 010084e2
	lsl      r0, r0, #0x10            ; 020D938C 0008a0e1
	asr      r4, r0, #0x10            ; 020D9390 4048a0e1
	cmp      r4, #5                   ; 020D9394 050054e3
	blt      Sub_020D9338             ; 020D9398 e6ffffba
	mov      r0, r5                   ; 020D939C 0500a0e1
	mov      r1, #3                   ; 020D93A0 0310a0e3
	mov      r2, #7                   ; 020D93A4 0720a0e3
	bl       Sub_020C83D8             ; 020D93A8 0abcffeb
	mov      r4, #0                   ; 020D93AC 0040a0e3
	mov      r0, r5                   ; 020D93B0 0500a0e1
	mov      r1, r4                   ; 020D93B4 0410a0e1


Sub_020D93B8::
; General logic (not yet identified)
; thumb at 0x020D93B8, 0xF0 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r1, r5, r6, r7, lr} ; 020D93B8 e3b5
	.hword   0xEBFF              ; 020D93BA
	.word    0xE1A00004          ; 020D93BC
	.word    0xEB000C51          ; 020D93C0
	.word    0xE3A06001          ; 020D93C4
	.word    0xE1A01000          ; 020D93C8
	.word    0xE1A00005          ; 020D93CC
	.word    0xE1A02006          ; 020D93D0
	.word    0xEBFFB651          ; 020D93D4
	.word    0xE1A01006          ; 020D93D8
	.word    0xE1A00005          ; 020D93DC
	.word    0xEBFFBB3D          ; 020D93E0
	.word    0xE1A07006          ; 020D93E4
	.word    0xE3E06000          ; 020D93E8
	.word    0xE1A0B004          ; 020D93EC
	.word    0xE1A08104          ; 020D93F0
	.word    0xE1A00008          ; 020D93F4
	.word    0xEB000C4C          ; 020D93F8
	.word    0xE1A0A000          ; 020D93FC
	.word    0xE2880001          ; 020D9400
	.word    0xEB000C49          ; 020D9404
	.word    0xE1A09000          ; 020D9408
	.word    0xE2880002          ; 020D940C
	.word    0xEB000C46          ; 020D9410
	.word    0xE1A08000          ; 020D9414
	.word    0xE1A00084          ; 020D9418
	.word    0xEB000C3E          ; 020D941C
	.word    0xE1A02000          ; 020D9420
	.word    0xE1A00005          ; 020D9424
	.word    0xE1A01007          ; 020D9428
	.word    0xEBFFBB44          ; 020D942C
	.word    0xE1A01009          ; 020D9430
	.word    0xE1A02008          ; 020D9434
	.word    0xE595808C          ; 020D9438
	.word    0xE1A0300B          ; 020D943C
	.word    0xE798810A          ; 020D9440
	.word    0xE58D6000          ; 020D9444
	.word    0xE58D0004          ; 020D9448
	.word    0xE1A00008          ; 020D944C
	.word    0xEBFEBF89          ; 020D9450
	.word    0xE1A00008          ; 020D9454
	.word    0xEBFEBF91          ; 020D9458
	.word    0xE2840001          ; 020D945C
	.word    0xE1A00800          ; 020D9460
	.word    0xE1A04840          ; 020D9464
	.word    0xE3540004          ; 020D9468
	.word    0xBAFFFFDF          ; 020D946C
	.word    0xEBFF3154          ; 020D9470
	.word    0xE595208C          ; 020D9474
	.word    0xE1A01007          ; 020D9478
	.word    0xE582018C          ; 020D947C
	.word    0xE595008C          ; 020D9480
	.word    0xE1A0300B          ; 020D9484
	.word    0xE590018C          ; 020D9488
	.word    0xE3A02003          ; 020D948C
	.word    0xEBFF3070          ; 020D9490
	.word    0xE1A00005          ; 020D9494
	.word    0xEB00002C          ; 020D9498
	.word    0xE28DD008          ; 020D949C
	.word    0xE8BD8FF8          ; 020D94A0
	.word    0xE12FFF1E          ; 020D94A4


Sub_020D94A8::
; General logic (not yet identified)
; arm at 0x020D94A8, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020D94A8 70402de9
	bl       TaskGetCurrent           ; 020D94AC 237ffeeb
	mov      r6, r0                   ; 020D94B0 0060a0e1
	mov      r4, #0                   ; 020D94B4 0040a0e3


Sub_020D94B8::
; General logic (not yet identified)
; arm at 0x020D94B8, 0x40 bytes
; calls: Sub_020B8308, Sub_020D94B8, ResourceRefRelease
; called from 1 known site(s)
	.arm
	ldr      r0, [r6, #0x8c]          ; 020D94B8 8c0096e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D94BC 040190e7
	bl       Sub_020B8308             ; 020D94C0 907bffeb
	add      r0, r4, #1               ; 020D94C4 010084e2
	lsl      r0, r0, #0x10            ; 020D94C8 0008a0e1
	asr      r4, r0, #0x10            ; 020D94CC 4048a0e1
	cmp      r4, #5                   ; 020D94D0 050054e3
	blt      Sub_020D94B8             ; 020D94D4 f7ffffba
	mov      r5, #0                   ; 020D94D8 0050a0e3
	mov      r0, r5                   ; 020D94DC 0500a0e1
	bl       ResourceRefRelease       ; 020D94E0 2fbefeeb
	mov      r0, #3                   ; 020D94E4 0300a0e3
	bl       ResourceRefRelease       ; 020D94E8 2dbefeeb
	mov      r4, #1                   ; 020D94EC 0140a0e3
	mov      r0, r6                   ; 020D94F0 0600a0e1
	mov      r1, r4                   ; 020D94F4 0410a0e1


Sub_020D94F8::
; General logic (not yet identified)
; thumb at 0x020D94F8, 0x30 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r1, r4, r7, lr}     ; 020D94F8 93b5
	.hword   0xEBFF              ; 020D94FA
	.word    0xE1A00006          ; 020D94FC
	.word    0xE1A01004          ; 020D9500
	.word    0xEBFFBA7C          ; 020D9504
	.word    0xE1A00006          ; 020D9508
	.word    0xE1A01004          ; 020D950C
	.word    0xEBFFBB05          ; 020D9510
	.word    0xE1A00006          ; 020D9514
	.word    0xE1A01005          ; 020D9518
	.word    0xEBFFBB02          ; 020D951C
	.word    0xE8BD8070          ; 020D9520
	.word    0xE92D000F          ; 020D9524


Sub_020D9528::
; General logic (not yet identified)
; arm at 0x020D9528, 0x28 bytes
; calls: Sub_020D9550
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D9528 08402de9
	ldr      r1, [sp, #0xc]           ; 020D952C 0c109de5
	cmp      r1, #0xf                 ; 020D9530 0f0051e3
	popne    {r3, lr}                 ; 020D9534 0840bd18
	addne    sp, sp, #0x10            ; 020D9538 10d08d12
	bxne     lr                       ; 020D953C 1eff2f11
	bl       Sub_020D9550             ; 020D9540 020000eb
	pop      {r3, lr}                 ; 020D9544 0840bde8
	add      sp, sp, #0x10            ; 020D9548 10d08de2
	bx       lr                       ; 020D954C 1eff2fe1


Sub_020D9550::
; General logic (not yet identified)
; arm at 0x020D9550, 0x348 bytes
; calls: Sub_020892D0, Thunk_020AD11C, Sub_020B86B4, Sub_020AD1DC, Sub_020B8530, Sub_020B8720, Sub_020B8868, Sub_020F96AC ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020D9550 f0412de9
	sub      sp, sp, #0x38            ; 020D9554 38d04de2
	mov      r7, r0                   ; 020D9558 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D955C 8c0097e5
	mov      r4, #0                   ; 020D9560 0040a0e3
	ldr      r0, [r0, #0xc]           ; 020D9564 0c0090e5
	bl       Sub_020892D0             ; 020D9568 58bffeeb
	ldr      r0, [r7, #0x8c]          ; 020D956C 8c0097e5
	ldr      r0, [r0, #0x10]          ; 020D9570 100090e5
	bl       Sub_020892D0             ; 020D9574 55bffeeb
	mov      r5, r4                   ; 020D9578 0450a0e1
	bl       Thunk_020AD11C           ; 020D957C e64effeb
	ldr      r0, [r0, #0xc]           ; 020D9580 0c0090e5
	mov      r6, #2                   ; 020D9584 0260a0e3
	cmp      r0, #0                   ; 020D9588 000050e3
	movgt    r5, #1                   ; 020D958C 0150a0c3
	cmp      r5, #0                   ; 020D9590 000055e3
	bne      .loc_020D9614            ; 020D9594 1e00001a
	ldr      r0, [r7, #0x8c]          ; 020D9598 8c0097e5
	mov      r2, r4                   ; 020D959C 0420a0e1
	ldr      r0, [r0, #0xc]           ; 020D95A0 0c0090e5
	mov      r3, r4                   ; 020D95A4 0430a0e1
	mov      r1, #4                   ; 020D95A8 0410a0e3
	bl       Sub_020B86B4             ; 020D95AC 407cffeb
	ldr      r0, [r7, #0x8c]          ; 020D95B0 8c0097e5
	mov      r1, r6                   ; 020D95B4 0610a0e1
	ldr      r0, [r0, #0xc]           ; 020D95B8 0c0090e5
	mov      r3, r4                   ; 020D95BC 0430a0e1
	mov      r2, #0x28                ; 020D95C0 2820a0e3
	bl       Sub_020B86B4             ; 020D95C4 3a7cffeb
	ldr      r0, [r7, #0x8c]          ; 020D95C8 8c0097e5
	mov      r1, r6                   ; 020D95CC 0610a0e1
	ldr      r0, [r0, #0xc]           ; 020D95D0 0c0090e5
	mov      r2, #0x40                ; 020D95D4 4020a0e3
	mov      r3, r4                   ; 020D95D8 0430a0e1
	bl       Sub_020B86B4             ; 020D95DC 347cffeb
	ldr      r0, [r7, #0x8c]          ; 020D95E0 8c0097e5
	mov      r1, r6                   ; 020D95E4 0610a0e1
	ldr      r0, [r0, #0xc]           ; 020D95E8 0c0090e5
	mov      r2, #0x58                ; 020D95EC 5820a0e3
	mov      r3, r4                   ; 020D95F0 0430a0e1
	bl       Sub_020B86B4             ; 020D95F4 2e7cffeb
	ldr      r0, [r7, #0x8c]          ; 020D95F8 8c0097e5
	mov      r1, r6                   ; 020D95FC 0610a0e1
	ldr      r0, [r0, #0xc]           ; 020D9600 0c0090e5
	mov      r3, r4                   ; 020D9604 0430a0e1
	mov      r2, #0x70                ; 020D9608 7020a0e3
	bl       Sub_020B86B4             ; 020D960C 287cffeb
	b        .loc_020D96AC            ; 020D9610 250000ea
.loc_020D9614:
	add      r0, sp, #0x28            ; 020D9614 28008de2
	add      r1, sp, #0x1c            ; 020D9618 1c108de2
	bl       Sub_020AD1DC             ; 020D961C ee4effeb
	ldr      r0, [r7, #0x8c]          ; 020D9620 8c0097e5
	ldr      r1, [sp, #0x28]          ; 020D9624 28109de5
	ldr      r0, [r0, #0xc]           ; 020D9628 0c0090e5
	mov      r2, r4                   ; 020D962C 0420a0e1
	mov      r3, r4                   ; 020D9630 0430a0e1
	add      r1, r1, #0x7d0           ; 020D9634 7d1e81e2
	bl       Sub_020B8530             ; 020D9638 bc7bffeb
	str      r6, [sp]                 ; 020D963C 00608de5
	ldr      r0, [r7, #0x8c]          ; 020D9640 8c0097e5
	ldr      r1, [sp, #0x2c]          ; 020D9644 2c109de5
	ldr      r0, [r0, #0xc]           ; 020D9648 0c0090e5
	mov      r2, #0x28                ; 020D964C 2820a0e3
	mov      r3, r4                   ; 020D9650 0430a0e1
	bl       Sub_020B8720             ; 020D9654 317cffeb
	str      r6, [sp]                 ; 020D9658 00608de5
	ldr      r0, [r7, #0x8c]          ; 020D965C 8c0097e5
	ldr      r1, [sp, #0x30]          ; 020D9660 30109de5
	ldr      r0, [r0, #0xc]           ; 020D9664 0c0090e5
	mov      r2, #0x40                ; 020D9668 4020a0e3
	mov      r3, r4                   ; 020D966C 0430a0e1
	bl       Sub_020B8720             ; 020D9670 2a7cffeb
	str      r6, [sp]                 ; 020D9674 00608de5
	ldr      r0, [r7, #0x8c]          ; 020D9678 8c0097e5
	ldr      r1, [sp, #0x1c]          ; 020D967C 1c109de5
	ldr      r0, [r0, #0xc]           ; 020D9680 0c0090e5
	mov      r2, #0x58                ; 020D9684 5820a0e3
	mov      r3, r4                   ; 020D9688 0430a0e1
	bl       Sub_020B8720             ; 020D968C 237cffeb
	str      r6, [sp]                 ; 020D9690 00608de5
	ldr      r0, [r7, #0x8c]          ; 020D9694 8c0097e5
	ldr      r1, [sp, #0x20]          ; 020D9698 20109de5
	ldr      r0, [r0, #0xc]           ; 020D969C 0c0090e5
	mov      r3, r4                   ; 020D96A0 0430a0e1
	mov      r2, #0x70                ; 020D96A4 7020a0e3
	bl       Sub_020B8720             ; 020D96A8 1c7cffeb
.loc_020D96AC:
	ldr      r0, [r7, #0x8c]          ; 020D96AC 8c0097e5
	mov      r6, #0xd                 ; 020D96B0 0d60a0e3
	ldr      r0, [r0, #0xc]           ; 020D96B4 0c0090e5
	mov      r1, r6                   ; 020D96B8 0610a0e1
	mov      r3, r4                   ; 020D96BC 0430a0e1
	mov      r2, #0x20                ; 020D96C0 2020a0e3
	bl       Sub_020B8868             ; 020D96C4 677cffeb
	ldr      r0, [r7, #0x8c]          ; 020D96C8 8c0097e5
	mov      r1, r6                   ; 020D96CC 0610a0e1
	ldr      r0, [r0, #0xc]           ; 020D96D0 0c0090e5
	mov      r3, r4                   ; 020D96D4 0430a0e1
	mov      r2, #0x38                ; 020D96D8 3820a0e3
	bl       Sub_020B8868             ; 020D96DC 617cffeb
	ldr      r0, [r7, #0x8c]          ; 020D96E0 8c0097e5
	mov      r6, #0x68                ; 020D96E4 6860a0e3
	ldr      r0, [r0, #0xc]           ; 020D96E8 0c0090e5
	mov      r2, r6                   ; 020D96EC 0620a0e1
	mov      r1, #0xe                 ; 020D96F0 0e10a0e3
	mov      r3, r4                   ; 020D96F4 0430a0e1
	bl       Sub_020B8868             ; 020D96F8 5a7cffeb
	cmp      r5, #0                   ; 020D96FC 000055e3
	bne      .loc_020D9720            ; 020D9700 0600001a
	ldr      r0, [r7, #0x8c]          ; 020D9704 8c0097e5
	mov      r1, #8                   ; 020D9708 0810a0e3
	ldr      r0, [r0, #0x10]          ; 020D970C 100090e5
	mov      r2, r1                   ; 020D9710 0120a0e1
	mov      r3, r4                   ; 020D9714 0430a0e1
	bl       Sub_020B86B4             ; 020D9718 e57bffeb
	b        .loc_020D9780            ; 020D971C 170000ea
.loc_020D9720:
	add      r0, sp, #8               ; 020D9720 08008de2
	bl       Sub_020F96AC             ; 020D9724 e07f00eb
	bl       StageDataOpen            ; 020D9728 f266ffeb
	ldr      r0, [sp, #0x14]          ; 020D972C 14009de5
	bl       StageMapRecordGet        ; 020D9730 1667ffeb
	cmp      r0, #0                   ; 020D9734 000050e3
	beq      .loc_020D977C            ; 020D9738 0f00000a
	ldr      r2, [r0, #0x14]          ; 020D973C 142090e5
	mov      r0, r7                   ; 020D9740 0700a0e1
	mov      r1, r4                   ; 020D9744 0410a0e1
	bl       UiMsgSlotGetString       ; 020D9748 7dbaffeb
	ldr      r2, [r7, #0x8c]          ; 020D974C 8c2097e5
	sub      r1, r6, #0x69            ; 020D9750 691046e2
	ldr      r6, [r2, #0x10]          ; 020D9754 106092e5
	mov      r2, r4                   ; 020D9758 0420a0e1
	str      r1, [sp]                 ; 020D975C 00108de5
	str      r0, [sp, #4]             ; 020D9760 04008de5
	mov      r0, r6                   ; 020D9764 0600a0e1
	mov      r3, r4                   ; 020D9768 0430a0e1
	mov      r1, #8                   ; 020D976C 0810a0e3
	bl       Sub_0208927C             ; 020D9770 c1befeeb
	mov      r0, r6                   ; 020D9774 0600a0e1
	bl       Sub_020892A4             ; 020D9778 c9befeeb
.loc_020D977C:
	bl       StageDataClose           ; 020D977C ed66ffeb
.loc_020D9780:
	cmp      r5, #0                   ; 020D9780 000055e3
	mov      r2, #0x10                ; 020D9784 1020a0e3
	bne      .loc_020D97DC            ; 020D9788 1300001a
	ldr      r0, [r7, #0x8c]          ; 020D978C 8c0097e5
	mov      r5, #0x20                ; 020D9790 2050a0e3
	ldr      r0, [r0, #0x10]          ; 020D9794 100090e5
	mov      r3, r5                   ; 020D9798 0530a0e1
	mov      r1, #1                   ; 020D979C 0110a0e3
	bl       Sub_020B86B4             ; 020D97A0 c37bffeb
	ldr      r0, [r7, #0x8c]          ; 020D97A4 8c0097e5
	mov      r4, #2                   ; 020D97A8 0240a0e3
	ldr      r0, [r0, #0x10]          ; 020D97AC 100090e5
	mov      r1, r4                   ; 020D97B0 0410a0e1
	mov      r2, r5                   ; 020D97B4 0520a0e1
	mov      r3, r5                   ; 020D97B8 0530a0e1
	bl       Sub_020B86B4             ; 020D97BC bc7bffeb
	ldr      r0, [r7, #0x8c]          ; 020D97C0 8c0097e5
	mov      r1, r4                   ; 020D97C4 0410a0e1
	ldr      r0, [r0, #0x10]          ; 020D97C8 100090e5
	mov      r3, r5                   ; 020D97CC 0530a0e1
	mov      r2, #0x38                ; 020D97D0 3820a0e3
	bl       Sub_020B86B4             ; 020D97D4 b67bffeb
	b        .loc_020D9854            ; 020D97D8 1d0000ea
.loc_020D97DC:
	ldr      r1, [sp, #8]             ; 020D97DC 08109de5
	ldr      r0, [pc, #0xac]          ; 020D97E0 ac009fe5
	ldr      r5, [sp, #0xc]           ; 020D97E4 0c509de5
	cmp      r1, r0                   ; 020D97E8 000051e1
	movgt    r1, r0                   ; 020D97EC 0010a0c1
	mov      r8, #0x20                ; 020D97F0 2080a0e3
	ldr      r6, [sp, #0x10]          ; 020D97F4 10609de5
	mov      r0, #8                   ; 020D97F8 0800a0e3
	stm      sp, {r0, r4}             ; 020D97FC 11008de8
	ldr      r0, [r7, #0x8c]          ; 020D9800 8c0097e5
	movgt    r5, #0x3b                ; 020D9804 3b50a0c3
	ldr      r0, [r0, #0x10]          ; 020D9808 100090e5
	mov      r3, r8                   ; 020D980C 0830a0e1
	movgt    r6, r5                   ; 020D9810 0560a0c1
	bl       Sub_020B8598             ; 020D9814 5f7bffeb
	mov      r4, #2                   ; 020D9818 0240a0e3
	str      r4, [sp]                 ; 020D981C 00408de5
	ldr      r0, [r7, #0x8c]          ; 020D9820 8c0097e5
	mov      r1, r5                   ; 020D9824 0510a0e1
	ldr      r0, [r0, #0x10]          ; 020D9828 100090e5
	mov      r2, r8                   ; 020D982C 0820a0e1
	mov      r3, r8                   ; 020D9830 0830a0e1
	bl       Sub_020B8720             ; 020D9834 b97bffeb
	str      r4, [sp]                 ; 020D9838 00408de5
	ldr      r0, [r7, #0x8c]          ; 020D983C 8c0097e5
	mov      r1, r6                   ; 020D9840 0610a0e1
	ldr      r0, [r0, #0x10]          ; 020D9844 100090e5
	mov      r3, r8                   ; 020D9848 0830a0e1
	mov      r2, #0x38                ; 020D984C 3820a0e3
	bl       Sub_020B8720             ; 020D9850 b27bffeb
.loc_020D9854:
	ldr      r0, [r7, #0x8c]          ; 020D9854 8c0097e5
	mov      r5, #0xe                 ; 020D9858 0e50a0e3
	mov      r4, #0x20                ; 020D985C 2040a0e3
	ldr      r0, [r0, #0x10]          ; 020D9860 100090e5
	mov      r1, r5                   ; 020D9864 0510a0e1
	mov      r3, r4                   ; 020D9868 0430a0e1
	mov      r2, #0x18                ; 020D986C 1820a0e3
	bl       Sub_020B8868             ; 020D9870 fc7bffeb
	ldr      r0, [r7, #0x8c]          ; 020D9874 8c0097e5
	mov      r1, r5                   ; 020D9878 0510a0e1
	ldr      r0, [r0, #0x10]          ; 020D987C 100090e5
	mov      r3, r4                   ; 020D9880 0430a0e1
	mov      r2, #0x30                ; 020D9884 3020a0e3
	bl       Sub_020B8868             ; 020D9888 f67bffeb
	add      sp, sp, #0x38            ; 020D988C 38d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020D9890 f081bde8
	.word    0x000003E7          ; 020D9894


Sub_020D9898::
; General logic (not yet identified)
; arm at 0x020D9898, 0x54 bytes
; calls: Sub_020DC4F8, Sub_020C7E50, ResourceRefAcquire, UiObjSlotsResetOrFree, Thunk_020DC50C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020D9898 78402de9
	sub      sp, sp, #4               ; 020D989C 04d04de2
	mov      r6, #0                   ; 020D98A0 0060a0e3
	mov      r5, r0                   ; 020D98A4 0050a0e1
	mov      r0, r6                   ; 020D98A8 0600a0e1
	bl       Sub_020DC4F8             ; 020D98AC 110b00eb
	mov      r4, #1                   ; 020D98B0 0140a0e3
	mov      r1, r0                   ; 020D98B4 0010a0e1
	mov      r0, r5                   ; 020D98B8 0500a0e1
	mov      r2, r4                   ; 020D98BC 0420a0e1
	bl       Sub_020C7E50             ; 020D98C0 62b9ffeb
	mov      r0, r6                   ; 020D98C4 0600a0e1
	bl       ResourceRefAcquire       ; 020D98C8 17bdfeeb
	mov      r1, r6                   ; 020D98CC 0610a0e1
	mov      r0, r5                   ; 020D98D0 0500a0e1
	bl       UiObjSlotsResetOrFree    ; 020D98D4 9cb4ffeb
	mov      r0, r4                   ; 020D98D8 0400a0e1
	bl       Thunk_020DC50C           ; 020D98DC 0a0b00eb
	mov      r1, r0                   ; 020D98E0 0010a0e1
	mov      r0, r5                   ; 020D98E4 0500a0e1
	mov      r2, r4                   ; 020D98E8 0420a0e1


Sub_020D98EC::
; General logic (not yet identified)
; thumb at 0x020D98EC, 0x74 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r1, r3, lr}         ; 020D98EC 0bb5
	.hword   0xEBFF              ; 020D98EE
	.word    0xE3A00005          ; 020D98F0
	.word    0xEB000B12          ; 020D98F4
	.word    0xE1A01000          ; 020D98F8
	.word    0xE5950028          ; 020D98FC
	.word    0xE1A00800          ; 020D9900
	.word    0xE1A00840          ; 020D9904
	.word    0xE58D0000          ; 020D9908
	.word    0xE595008C          ; 020D990C
	.word    0xE5952020          ; 020D9910
	.word    0xE5900000          ; 020D9914
	.word    0xE1A02802          ; 020D9918
	.word    0xE1A02842          ; 020D991C
	.word    0xE5953024          ; 020D9920
	.word    0xE2433001          ; 020D9924
	.word    0xE1A03803          ; 020D9928
	.word    0xE1A03843          ; 020D992C
	.word    0xEBFF7A7A          ; 020D9930
	.word    0xE595008C          ; 020D9934
	.word    0xE5900000          ; 020D9938
	.word    0xEBFEBE63          ; 020D993C
	.word    0xE1A01004          ; 020D9940
	.word    0xE1A00005          ; 020D9944
	.word    0xEBFFB9E3          ; 020D9948
	.word    0xEB000125          ; 020D994C
	.word    0xE1A00005          ; 020D9950
	.word    0xEB000052          ; 020D9954
	.word    0xE28DD004          ; 020D9958
	.word    0xE8BD8078          ; 020D995C


Sub_020D9960::
; General logic (not yet identified)
; arm at 0x020D9960, 0x2C bytes
; calls: TaskGetCurrent, Sub_020D99D8, Sub_020D9B28, Sub_020D9C0C, Sub_020D9D70
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D9960 10402de9
	bl       TaskGetCurrent           ; 020D9964 f57dfeeb
	mov      r4, r0                   ; 020D9968 0040a0e1
	bl       Sub_020D99D8             ; 020D996C 190000eb
	mov      r0, r4                   ; 020D9970 0400a0e1
	bl       Sub_020D9B28             ; 020D9974 6b0000eb
	mov      r0, r4                   ; 020D9978 0400a0e1
	bl       Sub_020D9C0C             ; 020D997C a20000eb
	mov      r0, r4                   ; 020D9980 0400a0e1
	bl       Sub_020D9D70             ; 020D9984 f90000eb
	pop      {r4, pc}                 ; 020D9988 1080bde8


Sub_020D998C::
; General logic (not yet identified)
; arm at 0x020D998C, 0x4C bytes
; calls: TaskGetCurrent, UiObjSlotsResetOrFree, Sub_020B8308, ResourceRefRelease, Thunk_020D9E70, Sub_020C7EFC, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D998C 38402de9
	bl       TaskGetCurrent           ; 020D9990 ea7dfeeb
	mov      r4, #1                   ; 020D9994 0140a0e3
	mov      r5, r0                   ; 020D9998 0050a0e1
	mov      r1, r4                   ; 020D999C 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D99A0 69b4ffeb
	ldr      r0, [r5, #0x8c]          ; 020D99A4 8c0095e5
	ldr      r0, [r0]                 ; 020D99A8 000090e5
	bl       Sub_020B8308             ; 020D99AC 557affeb
	mov      r0, #0                   ; 020D99B0 0000a0e3
	bl       ResourceRefRelease       ; 020D99B4 fabcfeeb
	bl       Thunk_020D9E70           ; 020D99B8 2c0100eb
	mov      r0, r5                   ; 020D99BC 0500a0e1
	mov      r1, r4                   ; 020D99C0 0410a0e1
	bl       Sub_020C7EFC             ; 020D99C4 4cb9ffeb
	mov      r0, r5                   ; 020D99C8 0500a0e1
	mov      r1, r4                   ; 020D99CC 0410a0e1
	bl       UiMsgSlotFree            ; 020D99D0 d5b9ffeb
	pop      {r3, r4, r5, pc}         ; 020D99D4 3880bde8


Sub_020D99D8::
; General logic (not yet identified)
; arm at 0x020D99D8, 0xCC bytes
; calls: Thunk_0207A3C0, Thunk_020DC568, Sub_020B8B0C, Sub_020B8A98, Thunk_0207B3A0, Sub_020C8314
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D99D8 f8402de9
	mov      r6, r0                   ; 020D99DC 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020D99E0 8c0096e5
	mov      r4, #0                   ; 020D99E4 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D99E8 d40190e5
	tst      r0, #0x10000000          ; 020D99EC 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D99F0 f880bd18
	bl       Thunk_0207A3C0           ; 020D99F4 7182feeb
	mov      r5, r0                   ; 020D99F8 0050a0e1
	mov      r0, r4                   ; 020D99FC 0400a0e1
	bl       Thunk_020DC568           ; 020D9A00 d80a00eb
	mov      r7, #1                   ; 020D9A04 0170a0e3
	mov      r1, r0                   ; 020D9A08 0010a0e1
	mov      r0, r4                   ; 020D9A0C 0400a0e1
	mov      r2, r7                   ; 020D9A10 0720a0e1
	bl       Sub_020B8B0C             ; 020D9A14 3c7cffeb
	mov      r0, r4                   ; 020D9A18 0400a0e1
	bl       Thunk_020DC568           ; 020D9A1C d10a00eb
	mov      r1, r0                   ; 020D9A20 0010a0e1
	mov      r0, r7                   ; 020D9A24 0700a0e1
	mov      r2, r7                   ; 020D9A28 0720a0e1
	bl       Sub_020B8B0C             ; 020D9A2C 367cffeb
	ldr      r1, [r6, #0x8c]          ; 020D9A30 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020D9A34 d40191e5
	tst      r0, #0x200               ; 020D9A38 020c10e3
	beq      .loc_020D9A50            ; 020D9A3C 0300000a
	add      r0, r1, #0x19c           ; 020D9A40 670f81e2
	bl       Sub_020B8A98             ; 020D9A44 137cffeb
	cmp      r0, #1                   ; 020D9A48 010050e3
	moveq    r4, r7                   ; 020D9A4C 0740a001
.loc_020D9A50:
	ldr      r0, [r6, #0x8c]          ; 020D9A50 8c0096e5
	ldr      r0, [r0, #0x1d4]         ; 020D9A54 d40190e5
	tst      r0, #8                   ; 020D9A58 080010e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D9A5C f880bd08
	tst      r0, #0x100               ; 020D9A60 010c10e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D9A64 f880bd18
	tst      r5, #3                   ; 020D9A68 030015e3
	bne      .loc_020D9A7C            ; 020D9A6C 0200001a
	bl       Thunk_0207B3A0           ; 020D9A70 4a86feeb
	cmp      r0, #1                   ; 020D9A74 010050e3
	bne      .loc_020D9A80            ; 020D9A78 0000001a
.loc_020D9A7C:
	mov      r4, #1                   ; 020D9A7C 0140a0e3
.loc_020D9A80:
	cmp      r4, #0                   ; 020D9A80 000054e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D9A84 f880bd08
	cmp      r4, #1                   ; 020D9A88 010054e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D9A8C f880bd18
	bl       Sub_020C8314             ; 020D9A90 1fbaffeb
	ldr      r0, [r6, #0x8c]          ; 020D9A94 8c0096e5
	mov      r1, #0x15                ; 020D9A98 1510a0e3
	str      r1, [r0, #0x1d8]         ; 020D9A9C d81180e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020D9AA0 f880bde8


Sub_020D9AA4::
; Leaf function (calls nothing)
; arm at 0x020D9AA4, 0x18 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020D9AA4 f0402de9
	sub      sp, sp, #0x14            ; 020D9AA8 14d04de2
	mov      r4, r0                   ; 020D9AAC 0040a0e1
	mov      r7, #0                   ; 020D9AB0 0070a0e3
	mov      r6, #1                   ; 020D9AB4 0160a0e3
	add      r5, sp, #8               ; 020D9AB8 08508de2


Sub_020D9ABC::
; General logic (not yet identified)
; arm at 0x020D9ABC, 0x6C bytes
; calls: Sub_020DC51C, UiMsgSlotGetString, Sub_020D9ABC, Sub_020C65D0
; called from 1 known site(s)
	.arm
	add      r0, r7, #4               ; 020D9ABC 040087e2
	lsl      r0, r0, #1               ; 020D9AC0 8000a0e1
	bl       Sub_020DC51C             ; 020D9AC4 940a00eb
	mov      r2, r0                   ; 020D9AC8 0020a0e1
	mov      r0, r4                   ; 020D9ACC 0400a0e1
	mov      r1, r6                   ; 020D9AD0 0610a0e1
	bl       UiMsgSlotGetString       ; 020D9AD4 9ab9ffeb
	add      r1, r7, #1               ; 020D9AD8 011087e2
	lsl      r1, r1, #0x10            ; 020D9ADC 0118a0e1
	str      r0, [r5, r7, lsl #2]     ; 020D9AE0 070185e7
	asr      r7, r1, #0x10            ; 020D9AE4 4178a0e1
	cmp      r7, #3                   ; 020D9AE8 030057e3
	blt      Sub_020D9ABC             ; 020D9AEC f2ffffba
	str      r6, [sp]                 ; 020D9AF0 00608de5
	mvn      r0, #0                   ; 020D9AF4 0000e0e3
	str      r0, [sp, #4]             ; 020D9AF8 04008de5
	ldr      r2, [sp, #8]             ; 020D9AFC 08209de5
	add      r3, sp, #0xc             ; 020D9B00 0c308de2
	mov      r0, r4                   ; 020D9B04 0400a0e1
	mov      r1, #2                   ; 020D9B08 0210a0e3
	bl       Sub_020C65D0             ; 020D9B0C afb2ffeb
	ldr      r1, [r4, #0x8c]          ; 020D9B10 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D9B14 d40191e5
	orr      r0, r0, #1               ; 020D9B18 010080e3
	str      r0, [r1, #0x1d4]         ; 020D9B1C d40181e5
	add      sp, sp, #0x14            ; 020D9B20 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020D9B24 f080bde8


Sub_020D9B28::
; General logic (not yet identified)
; arm at 0x020D9B28, 0x9C bytes
; calls: Sub_0209AB68, Sub_020D9BC4, Sub_020D9E18, Sub_020B8A78
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020D9B28 10402de9
	mov      r4, r0                   ; 020D9B2C 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020D9B30 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020D9B34 d40190e5
	tst      r0, #2                   ; 020D9B38 020010e3
	popne    {r4, pc}                 ; 020D9B3C 1080bd18
	tst      r0, #1                   ; 020D9B40 010010e3
	popeq    {r4, pc}                 ; 020D9B44 1080bd08
	bl       Sub_0209AB68             ; 020D9B48 0604ffeb
	cmp      r0, #1                   ; 020D9B4C 010050e3
	popne    {r4, pc}                 ; 020D9B50 1080bd18
	ldr      r1, [r4, #0x8c]          ; 020D9B54 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D9B58 d40191e5
	orr      r0, r0, #2               ; 020D9B5C 020080e3
	str      r0, [r1, #0x1d4]         ; 020D9B60 d40181e5
	ldr      r1, [r4, #0x8c]          ; 020D9B64 8c1094e5
	ldr      r0, [r1, #0x1d0]         ; 020D9B68 d00191e5
	cmp      r0, #0                   ; 020D9B6C 000050e3
	bne      .loc_020D9B8C            ; 020D9B70 0500001a
	mov      r0, r4                   ; 020D9B74 0400a0e1
	bl       Sub_020D9BC4             ; 020D9B78 110000eb
	mov      r0, r4                   ; 020D9B7C 0400a0e1
	mov      r1, #0                   ; 020D9B80 0010a0e3
	bl       Sub_020D9E18             ; 020D9B84 a30000eb
	pop      {r4, pc}                 ; 020D9B88 1080bde8
.loc_020D9B8C:
	ldr      r0, [r1, #0x1d4]         ; 020D9B8C d40191e5
	mov      r2, #0                   ; 020D9B90 0020a0e3
	orr      r0, r0, #8               ; 020D9B94 080080e3
	str      r0, [r1, #0x1d4]         ; 020D9B98 d40181e5
	ldr      ip, [r4, #0x8c]          ; 020D9B9C 8cc094e5
	sub      r3, r2, #1               ; 020D9BA0 013042e2
	ldr      r0, [ip, #0x1d4]         ; 020D9BA4 d4019ce5
	mov      r1, #0xa                 ; 020D9BA8 0a10a0e3
	orr      r0, r0, #0x200           ; 020D9BAC 020c80e3
	str      r0, [ip, #0x1d4]         ; 020D9BB0 d4018ce5
	ldr      r0, [r4, #0x8c]          ; 020D9BB4 8c0094e5
	add      r0, r0, #0x19c           ; 020D9BB8 670f80e2
	bl       Sub_020B8A78             ; 020D9BBC ad7bffeb
	pop      {r4, pc}                 ; 020D9BC0 1080bde8


Sub_020D9BC4::
; General logic (not yet identified)
; arm at 0x020D9BC4, 0x48 bytes
; calls: Sub_020B8F88, Sub_020F93E0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020D9BC4 10402de9
	sub      sp, sp, #8               ; 020D9BC8 08d04de2
	ldr      r2, [r0, #0x8c]          ; 020D9BCC 8c2090e5
	mov      r4, #0                   ; 020D9BD0 0040a0e3
	ldr      r1, [r2, #0x1d4]         ; 020D9BD4 d41192e5
	mov      r0, r4                   ; 020D9BD8 0400a0e1
	orr      r1, r1, #4               ; 020D9BDC 041081e3
	str      r1, [r2, #0x1d4]         ; 020D9BE0 d41182e5
	bl       Sub_020B8F88             ; 020D9BE4 e77cffeb
	ldr      r1, [pc, #0x18]          ; 020D9BE8 18109fe5
	add      r0, sp, #0               ; 020D9BEC 00008de2
	str      r4, [sp]                 ; 020D9BF0 00408de5
	str      r1, [sp, #4]             ; 020D9BF4 04108de5
	ldm      r0, {r0, r1}             ; 020D9BF8 030090e8
	bl       Sub_020F93E0             ; 020D9BFC f77d00eb
	add      sp, sp, #8               ; 020D9C00 08d08de2
	pop      {r4, pc}                 ; 020D9C04 1080bde8
	.word    0x0223B3A4          ; 020D9C08


Sub_020D9C0C::
; General logic (not yet identified)
; arm at 0x020D9C0C, 0x80 bytes
; calls: Thunk_020F9644, Sub_020B8F88, Thunk_020D9E70, Sub_020D9C8C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020D9C0C 10402de9
	mov      r4, r0                   ; 020D9C10 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020D9C14 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020D9C18 d40190e5
	tst      r0, #8                   ; 020D9C1C 080010e3
	popne    {r4, pc}                 ; 020D9C20 1080bd18
	tst      r0, #4                   ; 020D9C24 040010e3
	popeq    {r4, pc}                 ; 020D9C28 1080bd08
	tst      r0, #0x10                ; 020D9C2C 100010e3
	popne    {r4, pc}                 ; 020D9C30 1080bd18
	bl       Thunk_020F9644           ; 020D9C34 827e00eb
	cmp      r0, #1                   ; 020D9C38 010050e3
	popne    {r4, pc}                 ; 020D9C3C 1080bd18
	ldr      r0, [pc, #0x40]          ; 020D9C40 40009fe5
	ldr      r0, [r0]                 ; 020D9C44 000090e5
	cmp      r0, #0                   ; 020D9C48 000050e3
	ldrne    r1, [r4, #0x8c]          ; 020D9C4C 8c109415
	ldrne    r0, [r1, #0x1d4]         ; 020D9C50 d4019115
	orrne    r0, r0, #0x80            ; 020D9C54 80008013
	strne    r0, [r1, #0x1d4]         ; 020D9C58 d4018115
	bne      .loc_020D9C78            ; 020D9C5C 0500001a
	ldr      r2, [r4, #0x8c]          ; 020D9C60 8c2094e5
	mov      r0, #1                   ; 020D9C64 0100a0e3
	ldr      r1, [r2, #0x1d4]         ; 020D9C68 d41192e5
	orr      r1, r1, #0x40            ; 020D9C6C 401081e3
	str      r1, [r2, #0x1d4]         ; 020D9C70 d41182e5
	bl       Sub_020B8F88             ; 020D9C74 c37cffeb
.loc_020D9C78:
	bl       Thunk_020D9E70           ; 020D9C78 7c0000eb
	mov      r0, r4                   ; 020D9C7C 0400a0e1
	bl       Sub_020D9C8C             ; 020D9C80 010000eb
	pop      {r4, pc}                 ; 020D9C84 1080bde8
	.word    0x0223B3A4          ; 020D9C88


Sub_020D9C8C::
; General logic (not yet identified)
; arm at 0x020D9C8C, 0xE4 bytes
; calls: Sub_020FA504, Thunk_020FA4CC, Sub_020D9E18, Sub_020BBA54
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020D9C8C 18402de9
	sub      sp, sp, #0x24            ; 020D9C90 24d04de2
	mov      r4, r0                   ; 020D9C94 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020D9C98 8c0094e5
	mov      r1, #0                   ; 020D9C9C 0010a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D9CA0 d40190e5
	tst      r0, #0x40                ; 020D9CA4 400010e3
	moveq    r1, #1                   ; 020D9CA8 0110a003
	cmp      r1, #1                   ; 020D9CAC 010051e3
	bne      .loc_020D9D08            ; 020D9CB0 1400001a
	mov      r3, #0                   ; 020D9CB4 0030a0e3
	mov      r2, #1                   ; 020D9CB8 0120a0e3
	mov      r1, #8                   ; 020D9CBC 0810a0e3
	add      r0, sp, #4               ; 020D9CC0 04008de2
	str      r3, [sp, #4]             ; 020D9CC4 04308de5
	str      r3, [sp, #8]             ; 020D9CC8 08308de5
	str      r2, [sp, #0xc]           ; 020D9CCC 0c208de5
	str      r1, [sp, #0x10]          ; 020D9CD0 10108de5
	ldm      r0, {r0, r1, r2, r3}     ; 020D9CD4 0f0090e8
	bl       Sub_020FA504             ; 020D9CD8 098200eb
	bl       Thunk_020FA4CC           ; 020D9CDC fa8100eb
	ldr      r1, [r4, #0x8c]          ; 020D9CE0 8c1094e5
	add      sp, sp, #0x24            ; 020D9CE4 24d08de2
	ldr      r0, [r1, #0x1d4]         ; 020D9CE8 d40191e5
	orr      r0, r0, #0x38            ; 020D9CEC 380080e3
	str      r0, [r1, #0x1d4]         ; 020D9CF0 d40181e5
	ldr      r1, [r4, #0x8c]          ; 020D9CF4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D9CF8 d40191e5
	orr      r0, r0, #0x100           ; 020D9CFC 010c80e3
	str      r0, [r1, #0x1d4]         ; 020D9D00 d40181e5
	pop      {r3, r4, pc}             ; 020D9D04 1880bde8
.loc_020D9D08:
	mov      r0, r4                   ; 020D9D08 0400a0e1
	mov      r1, #1                   ; 020D9D0C 0110a0e3
	bl       Sub_020D9E18             ; 020D9D10 400000eb
	ldr      r1, [r4, #0x8c]          ; 020D9D14 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020D9D18 d40191e5
	orr      r0, r0, #0x10            ; 020D9D1C 100080e3
	str      r0, [r1, #0x1d4]         ; 020D9D20 d40181e5
	ldr      r0, [r4, #0x8c]          ; 020D9D24 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020D9D28 d40190e5
	tst      r0, #0x40                ; 020D9D2C 400010e3
	addeq    sp, sp, #0x24            ; 020D9D30 24d08d02
	popeq    {r3, r4, pc}             ; 020D9D34 1880bd08
	mov      r1, #0xf                 ; 020D9D38 0f10a0e3
	add      r0, sp, #0x14            ; 020D9D3C 14008de2
	str      r1, [sp, #0x14]          ; 020D9D40 14108de5
	sub      ip, sp, #0xc             ; 020D9D44 0cc04de2
	ldm      r0, {r0, r1, r2, r3}     ; 020D9D48 0f0090e8
	stm      ip, {r0, r1, r2, r3}     ; 020D9D4C 0f008ce8
	ldr      r0, [r4, #0x1c]          ; 020D9D50 1c0094e5
	ldm      ip, {r1, r2, r3}         ; 020D9D54 0e009ce8
	rsb      r0, r0, #1               ; 020D9D58 010060e2
	lsl      r0, r0, #0x10            ; 020D9D5C 0008a0e1
	asr      r0, r0, #0x10            ; 020D9D60 4008a0e1
	bl       Sub_020BBA54             ; 020D9D64 3a87ffeb
	add      sp, sp, #0x24            ; 020D9D68 24d08de2
	pop      {r3, r4, pc}             ; 020D9D6C 1880bde8


Sub_020D9D70::
; General logic (not yet identified)
; arm at 0x020D9D70, 0x78 bytes
; calls: Sub_02111304, Sub_020B8A78
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020D9D70 10402de9
	mov      r4, r0                   ; 020D9D74 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020D9D78 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020D9D7C d40190e5
	tst      r0, #0x20                ; 020D9D80 200010e3
	popne    {r4, pc}                 ; 020D9D84 1080bd18
	tst      r0, #0x10                ; 020D9D88 100010e3
	popeq    {r4, pc}                 ; 020D9D8C 1080bd08
	bl       Sub_02111304             ; 020D9D90 5bdd00eb
	cmp      r0, #1                   ; 020D9D94 010050e3
	popne    {r4, pc}                 ; 020D9D98 1080bd18
	ldr      r1, [r4, #0x8c]          ; 020D9D9C 8c1094e5
	mov      r2, #0                   ; 020D9DA0 0020a0e3
	ldr      r0, [r1, #0x1d4]         ; 020D9DA4 d40191e5
	sub      r3, r2, #1               ; 020D9DA8 013042e2
	orr      r0, r0, #0x20            ; 020D9DAC 200080e3
	str      r0, [r1, #0x1d4]         ; 020D9DB0 d40181e5
	ldr      ip, [r4, #0x8c]          ; 020D9DB4 8cc094e5
	mov      r1, #0xa                 ; 020D9DB8 0a10a0e3
	ldr      r0, [ip, #0x1d4]         ; 020D9DBC d4019ce5
	orr      r0, r0, #8               ; 020D9DC0 080080e3
	str      r0, [ip, #0x1d4]         ; 020D9DC4 d4018ce5
	ldr      ip, [r4, #0x8c]          ; 020D9DC8 8cc094e5
	ldr      r0, [ip, #0x1d4]         ; 020D9DCC d4019ce5
	orr      r0, r0, #0x200           ; 020D9DD0 020c80e3
	str      r0, [ip, #0x1d4]         ; 020D9DD4 d4018ce5
	ldr      r0, [r4, #0x8c]          ; 020D9DD8 8c0094e5
	add      r0, r0, #0x19c           ; 020D9DDC 670f80e2
	bl       Sub_020B8A78             ; 020D9DE0 247bffeb
	pop      {r4, pc}                 ; 020D9DE4 1080bde8


Sub_020D9DE8::
; General logic (not yet identified)
; arm at 0x020D9DE8, 0x30 bytes
; calls: Sub_02111110, Sub_02111140
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D9DE8 08402de9
	bl       Sub_02111110             ; 020D9DEC c7dc00eb
	mov      r3, #0xa                 ; 020D9DF0 0a30a0e3
	mov      r2, #0                   ; 020D9DF4 0020a0e3
	mov      r1, #0x20                ; 020D9DF8 2010a0e3
	add      r0, sp, #0               ; 020D9DFC 00008de2
	strb     r3, [sp]                 ; 020D9E00 0030cde5
	strb     r3, [sp, #1]             ; 020D9E04 0130cde5
	strb     r2, [sp, #2]             ; 020D9E08 0220cde5
	strb     r1, [sp, #3]             ; 020D9E0C 0310cde5
	bl       Sub_02111140             ; 020D9E10 cadc00eb
	pop      {r3, pc}                 ; 020D9E14 0880bde8


Sub_020D9E18::
; General logic (not yet identified)
; arm at 0x020D9E18, 0x58 bytes
; calls: Sub_020DC51C, UiMsgSlotGetString, Sub_021111B0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D9E18 38402de9
	mov      r5, r0                   ; 020D9E1C 0050a0e1
	cmp      r1, #0                   ; 020D9E20 000051e3
	bne      .loc_020D9E34            ; 020D9E24 0200001a
	mov      r0, #0x12                ; 020D9E28 1200a0e3
	mov      r4, #2                   ; 020D9E2C 0240a0e3
	b        .loc_020D9E3C            ; 020D9E30 010000ea
.loc_020D9E34:
	mov      r0, #0xe                 ; 020D9E34 0e00a0e3
	ldr      r4, [pc, #0x2c]          ; 020D9E38 2c409fe5
.loc_020D9E3C:
	bl       Sub_020DC51C             ; 020D9E3C b60900eb
	mov      r2, r0                   ; 020D9E40 0020a0e1
	mov      r0, r5                   ; 020D9E44 0500a0e1
	mov      r1, #1                   ; 020D9E48 0110a0e3
	bl       UiMsgSlotGetString       ; 020D9E4C bcb8ffeb
	str      r0, [sp]                 ; 020D9E50 00008de5
	mov      r1, #0                   ; 020D9E54 0010a0e3
	ldr      r0, [r5, #0x20]          ; 020D9E58 200095e5
	mov      r2, r1                   ; 020D9E5C 0120a0e1
	mov      r3, r4                   ; 020D9E60 0430a0e1
	bl       Sub_021111B0             ; 020D9E64 d1dc00eb
	pop      {r3, r4, r5, pc}         ; 020D9E68 3880bde8
	.word    0x00000401          ; 020D9E6C


Thunk_020D9E70::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D9E70, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020D9E70 00c09fe5
	bx       ip                       ; 020D9E74 1cff2fe1
	; func pointer -> Sub_0211129C
	.word    0x0211129C          ; 020D9E78


Sub_020D9E7C::
; General logic (not yet identified)
; arm at 0x020D9E7C, 0x130 bytes
; calls: Sub_020DC578, Sub_020C7E50, Sub_020DC5C0, Sub_020B802C, ResourceRefAcquire, Thunk_020DC5B0, Sub_020B8320, Sub_020892D0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D9E7C f8402de9
	sub      sp, sp, #8               ; 020D9E80 08d04de2
	mov      r6, #0                   ; 020D9E84 0060a0e3
	mov      r7, r0                   ; 020D9E88 0070a0e1
	mov      r0, r6                   ; 020D9E8C 0600a0e1
	bl       Sub_020DC578             ; 020D9E90 b80900eb
	mov      r5, #1                   ; 020D9E94 0150a0e3
	mov      r1, r0                   ; 020D9E98 0010a0e1
	mov      r0, r7                   ; 020D9E9C 0700a0e1
	mov      r2, r5                   ; 020D9EA0 0520a0e1
	bl       Sub_020C7E50             ; 020D9EA4 e9b7ffeb
	mov      r0, r6                   ; 020D9EA8 0600a0e1
	bl       Sub_020DC5C0             ; 020D9EAC c30900eb
	sub      r4, r5, #2               ; 020D9EB0 024045e2
	str      r4, [sp]                 ; 020D9EB4 00408de5
	str      r4, [sp, #4]             ; 020D9EB8 04408de5
	ldr      r1, [r7, #0x20]          ; 020D9EBC 201097e5
	ldr      r2, [r7, #0x24]          ; 020D9EC0 242097e5
	lsl      r1, r1, #0x10            ; 020D9EC4 0118a0e1
	asr      r1, r1, #0x10            ; 020D9EC8 4118a0e1
	lsl      r2, r2, #0x10            ; 020D9ECC 0228a0e1
	asr      r2, r2, #0x10            ; 020D9ED0 4228a0e1
	ldr      r3, [r7, #0x28]          ; 020D9ED4 283097e5
	lsl      r3, r3, #0x10            ; 020D9ED8 0338a0e1
	asr      r3, r3, #0x10            ; 020D9EDC 4338a0e1
	bl       Sub_020B802C             ; 020D9EE0 5178ffeb
	mov      r0, r6                   ; 020D9EE4 0600a0e1
	bl       ResourceRefAcquire       ; 020D9EE8 8fbbfeeb
	mov      r0, r6                   ; 020D9EEC 0600a0e1
	bl       Thunk_020DC5B0           ; 020D9EF0 ae0900eb
	mov      r1, r0                   ; 020D9EF4 0010a0e1
	ldr      r0, [r7, #0x28]          ; 020D9EF8 280097e5
	lsl      r0, r0, #0x10            ; 020D9EFC 0008a0e1
	asr      r0, r0, #0x10            ; 020D9F00 4008a0e1
	str      r0, [sp]                 ; 020D9F04 00008de5
	ldr      r0, [r7, #0x8c]          ; 020D9F08 8c0097e5
	ldr      r2, [r7, #0x20]          ; 020D9F0C 202097e5
	ldr      r0, [r0]                 ; 020D9F10 000090e5
	lsl      r2, r2, #0x10            ; 020D9F14 0228a0e1
	asr      r2, r2, #0x10            ; 020D9F18 4228a0e1
	ldr      r3, [r7, #0x24]          ; 020D9F1C 243097e5
	sub      r3, r3, #1               ; 020D9F20 013043e2
	lsl      r3, r3, #0x10            ; 020D9F24 0338a0e1
	asr      r3, r3, #0x10            ; 020D9F28 4338a0e1
	bl       Sub_020B8320             ; 020D9F2C fb78ffeb
	ldr      r0, [r7, #0x8c]          ; 020D9F30 8c0097e5
	ldr      r0, [r0]                 ; 020D9F34 000090e5
	bl       Sub_020892D0             ; 020D9F38 e4bcfeeb
	mov      r0, r7                   ; 020D9F3C 0700a0e1
	mov      r1, r6                   ; 020D9F40 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020D9F44 00b3ffeb
	mov      r0, r6                   ; 020D9F48 0600a0e1
	bl       Thunk_020DC58C           ; 020D9F4C 8e0900eb
	mov      r1, r0                   ; 020D9F50 0010a0e1
	mov      r0, r7                   ; 020D9F54 0700a0e1
	mov      r2, #3                   ; 020D9F58 0320a0e3
	bl       Sub_020C6D20             ; 020D9F5C 6fb3ffeb
	mov      r0, r7                   ; 020D9F60 0700a0e1
	mov      r1, r5                   ; 020D9F64 0510a0e1
	bl       UiMsgSlotLoad            ; 020D9F68 5bb8ffeb
	mov      r0, r6                   ; 020D9F6C 0600a0e1
	bl       Sub_020C89B4             ; 020D9F70 8fbaffeb
	ldr      r1, [r7, #0x8c]          ; 020D9F74 8c1097e5
	add      r1, r1, #0x200           ; 020D9F78 021c81e2
	strh     r0, [r1, #0x18]          ; 020D9F7C b801c1e1
	mov      r0, r5                   ; 020D9F80 0500a0e1
	bl       Sub_020C89B4             ; 020D9F84 8abaffeb
	mov      r1, r4                   ; 020D9F88 0410a0e1
	ldr      r2, [r7, #0x8c]          ; 020D9F8C 8c2097e5
	add      r2, r2, #0x200           ; 020D9F90 022c82e2
	strh     r0, [r2, #0x1a]          ; 020D9F94 ba01c2e1
	mov      r0, r7                   ; 020D9F98 0700a0e1
	bl       Sub_020DA048             ; 020D9F9C 290000eb
	add      sp, sp, #8               ; 020D9FA0 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020D9FA4 f880bde8
	.word    0xE12FFF1E          ; 020D9FA8


Sub_020D9FAC::
; General logic (not yet identified)
; arm at 0x020D9FAC, 0x50 bytes
; calls: TaskGetCurrent, Sub_020B8308, ResourceRefRelease, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D9FAC 38402de9
	bl       TaskGetCurrent           ; 020D9FB0 627cfeeb
	mov      r5, r0                   ; 020D9FB4 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020D9FB8 8c0095e5
	ldr      r0, [r0]                 ; 020D9FBC 000090e5
	bl       Sub_020B8308             ; 020D9FC0 d078ffeb
	mov      r0, #0                   ; 020D9FC4 0000a0e3
	bl       ResourceRefRelease       ; 020D9FC8 75bbfeeb
	mov      r4, #1                   ; 020D9FCC 0140a0e3
	mov      r0, r5                   ; 020D9FD0 0500a0e1
	mov      r1, r4                   ; 020D9FD4 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D9FD8 dbb2ffeb
	mov      r0, r5                   ; 020D9FDC 0500a0e1
	mov      r1, r4                   ; 020D9FE0 0410a0e1
	bl       Sub_020C7EFC             ; 020D9FE4 c4b7ffeb
	mov      r0, r5                   ; 020D9FE8 0500a0e1
	mov      r1, r4                   ; 020D9FEC 0410a0e1
	bl       UiMsgSlotFree            ; 020D9FF0 4db8ffeb
	pop      {r3, r4, r5, pc}         ; 020D9FF4 3880bde8
	.word    0xE92D000F          ; 020D9FF8


Sub_020D9FFC::
; General logic (not yet identified)
; arm at 0x020D9FFC, 0x4C bytes
; calls: Sub_020DA048
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D9FFC 38402de9
	ldrsh    r4, [sp, #0x1c]          ; 020DA000 fc41dde1
	ldr      r1, [sp, #0x14]          ; 020DA004 14109de5
	mov      r5, r0                   ; 020DA008 0050a0e1
	cmp      r1, #8                   ; 020DA00C 080051e3
	ldrsh    r0, [sp, #0x1e]          ; 020DA010 fe01dde1
	popne    {r3, r4, r5, lr}         ; 020DA014 3840bd18
	addne    sp, sp, #0x10            ; 020DA018 10d08d12
	bxne     lr                       ; 020DA01C 1eff2f11
	mov      r1, r4                   ; 020DA020 0410a0e1
	tst      r0, #1                   ; 020DA024 010010e3
	mvnne    r1, #0                   ; 020DA028 0010e013
	mov      r0, r5                   ; 020DA02C 0500a0e1
	bl       Sub_020DA048             ; 020DA030 040000eb
	ldr      r0, [r5, #0x48]          ; 020DA034 480095e5
	strh     r4, [r0]                 ; 020DA038 b040c0e1
	pop      {r3, r4, r5, lr}         ; 020DA03C 3840bde8
	add      sp, sp, #0x10            ; 020DA040 10d08de2
	bx       lr                       ; 020DA044 1eff2fe1


Sub_020DA048::
; Leaf function (calls nothing)
; arm at 0x020DA048, 0x24 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DA048 f04f2de9
	sub      sp, sp, #0x14            ; 020DA04C 14d04de2
	mov      r8, #0                   ; 020DA050 0080a0e3
	mov      sl, r0                   ; 020DA054 00a0a0e1
	mov      fp, r1                   ; 020DA058 01b0a0e1
	mov      r7, #1                   ; 020DA05C 0170a0e3
	mvn      r6, #0                   ; 020DA060 0060e0e3
	mov      r5, r8                   ; 020DA064 0850a0e1
	mov      r4, #0x28                ; 020DA068 2840a0e3


Sub_020DA06C::
; Uses multiply instructions
; arm at 0x020DA06C, 0x234 bytes
; calls: Sub_020DC59C, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020DA06C, Sub_020B8868, Sub_020B8598, Sub_020C89B4 ...
; called from 1 known site(s)
	.arm
	lsl      r0, r8, #1               ; 020DA06C 8800a0e1
	bl       Sub_020DC59C             ; 020DA070 490900eb
	strh     r0, [sp, #0x10]          ; 020DA074 b001cde1
	ldrsh    r2, [sp, #0x10]          ; 020DA078 f021dde1
	mov      r0, sl                   ; 020DA07C 0a00a0e1
	mov      r1, r7                   ; 020DA080 0710a0e1
	bl       UiMsgSlotGetString       ; 020DA084 2eb8ffeb
	ldr      r2, [sl, #0x8c]          ; 020DA088 8c209ae5
	mov      r1, r5                   ; 020DA08C 0510a0e1
	ldr      sb, [r2]                 ; 020DA090 009092e5
	mul      r2, r8, r4               ; 020DA094 980402e0
	str      r6, [sp]                 ; 020DA098 00608de5
	str      r0, [sp, #4]             ; 020DA09C 04008de5
	mov      r0, sb                   ; 020DA0A0 0900a0e1
	mov      r3, r5                   ; 020DA0A4 0530a0e1
	bl       Sub_0208927C             ; 020DA0A8 73bcfeeb
	mov      r0, sb                   ; 020DA0AC 0900a0e1
	bl       Sub_020892A4             ; 020DA0B0 7bbcfeeb
	add      r0, r8, #1               ; 020DA0B4 010088e2
	lsl      r0, r0, #0x10            ; 020DA0B8 0008a0e1
	asr      r8, r0, #0x10            ; 020DA0BC 4088a0e1
	cmp      r8, #2                   ; 020DA0C0 020058e3
	blt      Sub_020DA06C             ; 020DA0C4 e8ffffba
	ldr      r0, [sl, #0x8c]          ; 020DA0C8 8c009ae5
	mov      r4, #0xd                 ; 020DA0CC 0d40a0e3
	mov      r8, #0x38                ; 020DA0D0 3880a0e3
	mov      r7, #0x10                ; 020DA0D4 1070a0e3
	ldr      r0, [r0]                 ; 020DA0D8 000090e5
	mov      r1, r4                   ; 020DA0DC 0410a0e1
	mov      r2, r8                   ; 020DA0E0 0820a0e1
	mov      r3, r7                   ; 020DA0E4 0730a0e1
	bl       Sub_020B8868             ; 020DA0E8 de79ffeb
	ldr      r0, [sl, #0x8c]          ; 020DA0EC 8c009ae5
	mov      r1, r4                   ; 020DA0F0 0410a0e1
	ldr      r0, [r0]                 ; 020DA0F4 000090e5
	mov      r2, r8                   ; 020DA0F8 0820a0e1
	mov      r3, r8                   ; 020DA0FC 0830a0e1
	bl       Sub_020B8868             ; 020DA100 d879ffeb
	ldr      r1, [sl, #0x8c]          ; 020DA104 8c109ae5
	mov      r6, #8                   ; 020DA108 0860a0e3
	str      r6, [sp]                 ; 020DA10C 00608de5
	str      r5, [sp, #4]             ; 020DA110 04508de5
	ldr      r0, [r1]                 ; 020DA114 000091e5
	add      r1, r1, #0x200           ; 020DA118 021c81e2
	ldrsh    r1, [r1, #0x18]          ; 020DA11C f811d1e1
	mov      r4, #0x30                ; 020DA120 3040a0e3
	mov      r2, r4                   ; 020DA124 0420a0e1
	mov      r3, r7                   ; 020DA128 0730a0e1
	bl       Sub_020B8598             ; 020DA12C 1979ffeb
	mov      sb, #2                   ; 020DA130 0290a0e3
	mov      r0, sb                   ; 020DA134 0900a0e1
	bl       Sub_020C89B4             ; 020DA138 1dbaffeb
	mov      r3, r7                   ; 020DA13C 0730a0e1
	strh     r0, [sp, #0x10]          ; 020DA140 b001cde1
	ldr      r0, [sl, #0x8c]          ; 020DA144 8c009ae5
	ldrsh    r1, [sp, #0x10]          ; 020DA148 f011dde1
	ldr      r0, [r0]                 ; 020DA14C 000090e5
	mov      r7, #0x40                ; 020DA150 4070a0e3
	mov      r2, r7                   ; 020DA154 0720a0e1
	bl       Sub_020B8530             ; 020DA158 f478ffeb
	mov      r2, r4                   ; 020DA15C 0420a0e1
	ldr      r1, [sl, #0x8c]          ; 020DA160 8c109ae5
	mov      r3, r8                   ; 020DA164 0830a0e1
	str      r6, [sp]                 ; 020DA168 00608de5
	str      r5, [sp, #4]             ; 020DA16C 04508de5
	ldr      r0, [r1]                 ; 020DA170 000091e5
	add      r1, r1, #0x200           ; 020DA174 021c81e2
	ldrsh    r1, [r1, #0x1a]          ; 020DA178 fa11d1e1
	bl       Sub_020B8598             ; 020DA17C 0579ffeb
	mov      r4, #3                   ; 020DA180 0340a0e3
	mov      r0, r4                   ; 020DA184 0400a0e1
	bl       Sub_020C89B4             ; 020DA188 09baffeb
	mov      r2, r7                   ; 020DA18C 0720a0e1
	mov      r3, r8                   ; 020DA190 0830a0e1
	strh     r0, [sp, #0x10]          ; 020DA194 b001cde1
	ldr      r0, [sl, #0x8c]          ; 020DA198 8c009ae5
	ldrsh    r1, [sp, #0x10]          ; 020DA19C f011dde1
	ldr      r0, [r0]                 ; 020DA1A0 000090e5
	bl       Sub_020B8530             ; 020DA1A4 e178ffeb
	sub      r0, r4, #4               ; 020DA1A8 040044e2
	cmp      fp, r0                   ; 020DA1AC 00005be1
	beq      .loc_020DA288            ; 020DA1B0 3400000a
	mov      r0, fp                   ; 020DA1B4 0b00a0e1
	bl       SpeciesGetInfo           ; 020DA1B8 8649ffeb
	movs     r6, r0                   ; 020DA1BC 0060b0e1
	ldrne    r1, [r6, #4]             ; 020DA1C0 04109615
	subne    r0, r4, #4               ; 020DA1C4 04004412
	ldrshne  r1, [r1, #6]             ; 020DA1C8 f610d111
	cmpne    r1, r0                   ; 020DA1CC 00005111
	addeq    sp, sp, #0x14            ; 020DA1D0 14d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DA1D4 f08fbd08
	ldr      r0, [sl, #0x8c]          ; 020DA1D8 8c009ae5
	ldr      r0, [r0, #0x28]          ; 020DA1DC 280090e5
	bl       ObjDestroy               ; 020DA1E0 efaafeeb
	mov      r0, r5                   ; 020DA1E4 0500a0e1
	bl       Thunk_020DC58C           ; 020DA1E8 e70800eb
	ldr      r3, [r6, #4]             ; 020DA1EC 043096e5
	ldr      r1, [sl, #0x20]          ; 020DA1F0 20109ae5
	ldr      r2, [sl, #0x30]          ; 020DA1F4 30209ae5
	lsl      r1, r1, #0x10            ; 020DA1F8 0118a0e1
	lsl      r2, r2, #0x10            ; 020DA1FC 0228a0e1
	ldrsh    r3, [r3, #6]             ; 020DA200 f630d3e1
	asr      r1, r1, #0x10            ; 020DA204 4118a0e1
	asr      r2, r2, #0x10            ; 020DA208 4228a0e1
	bl       Sub_020B806C             ; 020DA20C 9677ffeb
	ldr      r2, [sl, #0x8c]          ; 020DA210 8c209ae5
	mov      r1, sb                   ; 020DA214 0910a0e1
	str      r0, [r2, #0x28]          ; 020DA218 280082e5
	ldr      r0, [sl, #0x8c]          ; 020DA21C 8c009ae5
	ldr      r0, [r0, #0x28]          ; 020DA220 280090e5
	bl       ObjFlagsClear            ; 020DA224 a0abfeeb
	add      r1, sp, #0x10            ; 020DA228 10108de2
	mov      r0, fp                   ; 020DA22C 0b00a0e1
	bl       Sub_020C8590             ; 020DA230 d6b8ffeb
	cmp      r0, #0                   ; 020DA234 000050e3
	addne    sp, sp, #0x14            ; 020DA238 14d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DA23C f08fbd18
	ldr      r0, [sl, #0x8c]          ; 020DA240 8c009ae5
	add      r1, sp, #8               ; 020DA244 08108de2
	ldr      r0, [r0, #0x28]          ; 020DA248 280090e5
	add      r2, sp, #0xc             ; 020DA24C 0c208de2
	bl       Sub_02084E94             ; 020DA250 0fabfeeb
	ldrsh    r1, [sp, #0x10]          ; 020DA254 f011dde1
	ldr      r3, [sp, #8]             ; 020DA258 08309de5
	ldrsh    r0, [sp, #0x12]          ; 020DA25C f201dde1
	ldr      r2, [sp, #0xc]           ; 020DA260 0c209de5
	add      r1, r3, r1               ; 020DA264 011083e0
	add      r2, r2, r0               ; 020DA268 002082e0
	str      r1, [sp, #8]             ; 020DA26C 08108de5
	str      r2, [sp, #0xc]           ; 020DA270 0c208de5
	ldr      r0, [sl, #0x8c]          ; 020DA274 8c009ae5
	ldr      r0, [r0, #0x28]          ; 020DA278 280090e5
	bl       ObjSetPosition           ; 020DA27C f8aafeeb
	add      sp, sp, #0x14            ; 020DA280 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DA284 f08fbde8
.loc_020DA288:
	ldr      r0, [sl, #0x8c]          ; 020DA288 8c009ae5
	mov      r1, sb                   ; 020DA28C 0910a0e1
	ldr      r0, [r0, #0x28]          ; 020DA290 280090e5
	bl       ObjFlagsSet              ; 020DA294 7aabfeeb
	add      sp, sp, #0x14            ; 020DA298 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DA29C f08fbde8


Sub_020DA2A0::
; General logic (not yet identified)
; arm at 0x020DA2A0, 0x1AC bytes
; calls: Sub_020DC578, Sub_020C7E50, Sub_020DC5C0, Sub_020B802C, ResourceRefAcquire, Thunk_020DC5B0, Sub_020B8320, Sub_020892D0 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020DA2A0 f0402de9
	sub      sp, sp, #0xc             ; 020DA2A4 0cd04de2
	mov      r7, r0                   ; 020DA2A8 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020DA2AC 8c0097e5
	mov      r6, #0                   ; 020DA2B0 0060a0e3
	str      r6, [r0, #0x1d4]         ; 020DA2B4 d46180e5
	ldr      r0, [r7, #0x8c]          ; 020DA2B8 8c0097e5
	sub      r5, r6, #1               ; 020DA2BC 015046e2
	add      r0, r0, #0x200           ; 020DA2C0 020c80e2
	strh     r5, [r0, #0x18]          ; 020DA2C4 b851c0e1
	ldr      r1, [r7, #0x8c]          ; 020DA2C8 8c1097e5
	mov      r0, r6                   ; 020DA2CC 0600a0e1
	add      r1, r1, #0x200           ; 020DA2D0 021c81e2
	strh     r6, [r1, #0x1a]          ; 020DA2D4 ba61c1e1
	ldr      r1, [r7, #0x8c]          ; 020DA2D8 8c1097e5
	add      r1, r1, #0x200           ; 020DA2DC 021c81e2
	strh     r6, [r1, #0x1c]          ; 020DA2E0 bc61c1e1
	ldr      r1, [r7, #0x8c]          ; 020DA2E4 8c1097e5
	add      r1, r1, #0x200           ; 020DA2E8 021c81e2
	strh     r6, [r1, #0x1e]          ; 020DA2EC be61c1e1
	bl       Sub_020DC578             ; 020DA2F0 a00800eb
	mov      r4, #1                   ; 020DA2F4 0140a0e3
	mov      r1, r0                   ; 020DA2F8 0010a0e1
	mov      r0, r7                   ; 020DA2FC 0700a0e1
	mov      r2, r4                   ; 020DA300 0420a0e1
	bl       Sub_020C7E50             ; 020DA304 d1b6ffeb
	mov      r0, r4                   ; 020DA308 0400a0e1
	bl       Sub_020DC5C0             ; 020DA30C ab0800eb
	str      r5, [sp]                 ; 020DA310 00508de5
	str      r5, [sp, #4]             ; 020DA314 04508de5
	ldr      r1, [r7, #0x20]          ; 020DA318 201097e5
	ldr      r2, [r7, #0x24]          ; 020DA31C 242097e5
	lsl      r1, r1, #0x10            ; 020DA320 0118a0e1
	asr      r1, r1, #0x10            ; 020DA324 4118a0e1
	lsl      r2, r2, #0x10            ; 020DA328 0228a0e1
	asr      r2, r2, #0x10            ; 020DA32C 4228a0e1
	ldr      r3, [r7, #0x28]          ; 020DA330 283097e5
	lsl      r3, r3, #0x10            ; 020DA334 0338a0e1
	asr      r3, r3, #0x10            ; 020DA338 4338a0e1
	bl       Sub_020B802C             ; 020DA33C 3a77ffeb
	mov      r0, r6                   ; 020DA340 0600a0e1
	bl       ResourceRefAcquire       ; 020DA344 78bafeeb
	mov      r0, r4                   ; 020DA348 0400a0e1
	bl       Thunk_020DC5B0           ; 020DA34C 970800eb
	mov      r1, r0                   ; 020DA350 0010a0e1
	ldr      r0, [r7, #0x28]          ; 020DA354 280097e5
	lsl      r0, r0, #0x10            ; 020DA358 0008a0e1
	asr      r0, r0, #0x10            ; 020DA35C 4008a0e1
	str      r0, [sp]                 ; 020DA360 00008de5
	ldr      r0, [r7, #0x8c]          ; 020DA364 8c0097e5
	ldr      r2, [r7, #0x20]          ; 020DA368 202097e5
	ldr      r0, [r0]                 ; 020DA36C 000090e5
	lsl      r2, r2, #0x10            ; 020DA370 0228a0e1
	asr      r2, r2, #0x10            ; 020DA374 4228a0e1
	ldr      r3, [r7, #0x24]          ; 020DA378 243097e5
	sub      r3, r3, #1               ; 020DA37C 013043e2
	lsl      r3, r3, #0x10            ; 020DA380 0338a0e1
	asr      r3, r3, #0x10            ; 020DA384 4338a0e1
	bl       Sub_020B8320             ; 020DA388 e477ffeb
	ldr      r0, [r7, #0x8c]          ; 020DA38C 8c0097e5
	ldr      r0, [r0]                 ; 020DA390 000090e5
	bl       Sub_020892D0             ; 020DA394 cdbbfeeb
	mov      r0, r7                   ; 020DA398 0700a0e1
	mov      r1, r4                   ; 020DA39C 0410a0e1
	bl       UiMsgSlotLoad            ; 020DA3A0 4db7ffeb
	mov      r0, r7                   ; 020DA3A4 0700a0e1
	mov      r1, r4                   ; 020DA3A8 0410a0e1
	mov      r2, #0x47                ; 020DA3AC 4720a0e3
	bl       UiMsgSlotGetString       ; 020DA3B0 63b7ffeb
	mov      r1, #0x63                ; 020DA3B4 6310a0e3
	str      r1, [sp]                 ; 020DA3B8 00108de5
	str      r0, [sp, #4]             ; 020DA3BC 04008de5
	mov      r0, r7                   ; 020DA3C0 0700a0e1
	mov      r1, #4                   ; 020DA3C4 0410a0e3
	mov      r2, r6                   ; 020DA3C8 0620a0e1
	mov      r3, r4                   ; 020DA3CC 0430a0e1
	bl       Sub_020C67D8             ; 020DA3D0 00b1ffeb
	mov      r0, r7                   ; 020DA3D4 0700a0e1
	bl       Sub_020C8498             ; 020DA3D8 2eb8ffeb
	mov      r0, r7                   ; 020DA3DC 0700a0e1
	mov      r1, r6                   ; 020DA3E0 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020DA3E4 d8b1ffeb
	mov      r0, #3                   ; 020DA3E8 0300a0e3
	bl       Thunk_020DC58C           ; 020DA3EC 660800eb
	mov      r1, r0                   ; 020DA3F0 0010a0e1
	mov      r0, r7                   ; 020DA3F4 0700a0e1
	mov      r2, #2                   ; 020DA3F8 0220a0e3
	bl       Sub_020C6D20             ; 020DA3FC 47b2ffeb
	mov      r0, #0x10                ; 020DA400 1000a0e3
	bl       Sub_020DC59C             ; 020DA404 640800eb
	mov      r1, r4                   ; 020DA408 0410a0e1
	strh     r0, [sp, #8]             ; 020DA40C b800cde1
	mov      r0, r7                   ; 020DA410 0700a0e1
	ldrsh    r2, [sp, #8]             ; 020DA414 f820dde1
	bl       UiMsgSlotGetString       ; 020DA418 49b7ffeb
	ldr      r2, [r7, #0x8c]          ; 020DA41C 8c2097e5
	mov      r1, r6                   ; 020DA420 0610a0e1
	ldr      r4, [r2]                 ; 020DA424 004092e5
	mov      r2, r6                   ; 020DA428 0620a0e1
	str      r5, [sp]                 ; 020DA42C 00508de5
	str      r0, [sp, #4]             ; 020DA430 04008de5
	mov      r0, r4                   ; 020DA434 0400a0e1
	mov      r3, r6                   ; 020DA438 0630a0e1
	bl       Sub_0208927C             ; 020DA43C 8ebbfeeb
	mov      r0, r4                   ; 020DA440 0400a0e1
	bl       Sub_020892A4             ; 020DA444 96bbfeeb
	mov      r4, #5                   ; 020DA448 0540a0e3


Sub_020DA44C::
; General logic (not yet identified)
; arm at 0x020DA44C, 0x170 bytes
; calls: Sub_020DC5E4, Sub_020B8E74, Sub_020DA44C, UiMsgSlotGetString, Thunk_020B8F30, Sub_020C879C, Sub_0209316C, Sub_020C8784 ...
; called from 1 known site(s)
	.arm
	mov      r0, r6                   ; 020DA44C 0600a0e1
	bl       Sub_020DC5E4             ; 020DA450 630800eb
	ldr      r1, [r7, #0x20]          ; 020DA454 201097e5
	ldr      r2, [r7, #0x2c]          ; 020DA458 2c2097e5
	lsl      r1, r1, #0x10            ; 020DA45C 0118a0e1
	lsl      r2, r2, #0x10            ; 020DA460 0228a0e1
	mov      r3, r4                   ; 020DA464 0430a0e1
	asr      r1, r1, #0x10            ; 020DA468 4118a0e1
	asr      r2, r2, #0x10            ; 020DA46C 4228a0e1
	bl       Sub_020B8E74             ; 020DA470 7f7affeb
	add      r1, r6, #1               ; 020DA474 011086e2
	ldr      r2, [r7, #0x8c]          ; 020DA478 8c2097e5
	lsl      r1, r1, #0x10            ; 020DA47C 0118a0e1
	add      r2, r2, r6, lsl #2       ; 020DA480 062182e0
	asr      r6, r1, #0x10            ; 020DA484 4168a0e1
	str      r0, [r2, #0x124]         ; 020DA488 240182e5
	cmp      r6, #2                   ; 020DA48C 020056e3
	blt      Sub_020DA44C             ; 020DA490 edffffba
	mov      r4, #1                   ; 020DA494 0140a0e3
	mov      r0, r7                   ; 020DA498 0700a0e1
	mov      r1, r4                   ; 020DA49C 0410a0e1
	mov      r2, #0x59                ; 020DA4A0 5920a0e3
	bl       UiMsgSlotGetString       ; 020DA4A4 26b7ffeb
	ldr      r2, [r7, #0x8c]          ; 020DA4A8 8c2097e5
	mov      r1, r0                   ; 020DA4AC 0010a0e1
	ldr      r0, [r2, #0x124]         ; 020DA4B0 240192e5
	bl       Thunk_020B8F30           ; 020DA4B4 9d7affeb
	mov      r0, r7                   ; 020DA4B8 0700a0e1
	mov      r1, r4                   ; 020DA4BC 0410a0e1
	mov      r2, #0x5a                ; 020DA4C0 5a20a0e3
	bl       UiMsgSlotGetString       ; 020DA4C4 1eb7ffeb
	ldr      r2, [r7, #0x8c]          ; 020DA4C8 8c2097e5
	mov      r1, r0                   ; 020DA4CC 0010a0e1
	ldr      r0, [r2, #0x128]         ; 020DA4D0 280192e5
	bl       Thunk_020B8F30           ; 020DA4D4 957affeb
	mov      r0, r7                   ; 020DA4D8 0700a0e1
	bl       Sub_020C879C             ; 020DA4DC aeb8ffeb
	ldr      r0, [r7, #0x40]          ; 020DA4E0 400097e5
	ldrh     r0, [r0]                 ; 020DA4E4 b000d0e1
	tst      r0, #0x200               ; 020DA4E8 020c10e3
	beq      .loc_020DA57C            ; 020DA4EC 2200000a
	ldr      r5, [r7, #0x50]          ; 020DA4F0 505097e5
	add      r0, sp, #0xa             ; 020DA4F4 0a008de2
	ldrsh    r2, [r5]                 ; 020DA4F8 f020d5e1
	add      r1, sp, #8               ; 020DA4FC 08108de2
	strh     r2, [sp, #8]             ; 020DA500 b820cde1
	ldrsh    r3, [r5, #2]             ; 020DA504 f230d5e1
	ldrsh    r2, [r5]                 ; 020DA508 f020d5e1
	sub      r2, r3, r2               ; 020DA50C 022043e0
	strh     r2, [sp, #0xa]           ; 020DA510 ba20cde1
	bl       Sub_0209316C             ; 020DA514 14e3feeb
	ldr      r1, [r7, #0x50]          ; 020DA518 501097e5
	ldr      r0, [r7, #0x8c]          ; 020DA51C 8c0097e5
	ldrsh    r1, [r1]                 ; 020DA520 f010d1e1
	add      r0, r0, #0x200           ; 020DA524 020c80e2
	rsb      r2, r4, #0xfe00          ; 020DA528 fe2c64e2
	strh     r1, [r0, #0x1a]          ; 020DA52C ba11c0e1
	ldr      r1, [r7, #0x50]          ; 020DA530 501097e5
	ldr      r0, [r7, #0x8c]          ; 020DA534 8c0097e5
	ldrsh    r3, [r1, #2]             ; 020DA538 f230d1e1
	add      r1, r0, #0x200           ; 020DA53C 021c80e2
	mov      r0, r7                   ; 020DA540 0700a0e1
	strh     r3, [r1, #0x1c]          ; 020DA544 bc31c1e1
	ldr      r3, [r7, #0x54]          ; 020DA548 543097e5
	ldr      r1, [r7, #0x8c]          ; 020DA54C 8c1097e5
	ldrsh    r3, [r3]                 ; 020DA550 f030d3e1
	add      r1, r1, #0x200           ; 020DA554 021c81e2
	strh     r3, [r1, #0x1e]          ; 020DA558 be31c1e1
	ldr      r3, [r7, #0x40]          ; 020DA55C 403097e5
	ldrh     r1, [r3]                 ; 020DA560 b010d3e1
	and      r1, r1, r2               ; 020DA564 021001e0
	strh     r1, [r3]                 ; 020DA568 b010c3e1
	ldr      r1, [r7, #0x8c]          ; 020DA56C 8c1097e5
	add      r1, r1, #0x200           ; 020DA570 021c81e2
	ldrsh    r1, [r1, #0x1e]          ; 020DA574 fe11d1e1
	bl       Sub_020C8784             ; 020DA578 81b8ffeb
.loc_020DA57C:
	ldr      r0, [r7, #0x8c]          ; 020DA57C 8c0097e5
	mov      r2, #0                   ; 020DA580 0020a0e3
	add      r0, r0, #0x19c           ; 020DA584 670f80e2
	sub      r3, r2, #1               ; 020DA588 013042e2
	mov      r1, #0xf                 ; 020DA58C 0f10a0e3
	bl       Sub_020B8A78             ; 020DA590 3879ffeb
	ldr      r1, [r7, #0x8c]          ; 020DA594 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020DA598 d40191e5
	orr      r0, r0, #2               ; 020DA59C 020080e3
	str      r0, [r1, #0x1d4]         ; 020DA5A0 d40181e5
	ldr      r1, [r7, #0x8c]          ; 020DA5A4 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020DA5A8 d40191e5
	orr      r0, r0, #8               ; 020DA5AC 080080e3
	str      r0, [r1, #0x1d4]         ; 020DA5B0 d40181e5
	add      sp, sp, #0xc             ; 020DA5B4 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020DA5B8 f080bde8


Sub_020DA5BC::
; General logic (not yet identified)
; arm at 0x020DA5BC, 0x2C bytes
; calls: TaskGetCurrent, Sub_020DA93C, Sub_020DA660
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020DA5BC 10402de9
	bl       TaskGetCurrent           ; 020DA5C0 de7afeeb
	mov      r4, r0                   ; 020DA5C4 0040a0e1
	ldr      r1, [r4, #0x8c]          ; 020DA5C8 8c1094e5
	ldr      r1, [r1, #0x1d4]         ; 020DA5CC d41191e5
	tst      r1, #0x10                ; 020DA5D0 100011e3
	popne    {r4, pc}                 ; 020DA5D4 1080bd18
	bl       Sub_020DA93C             ; 020DA5D8 d70000eb
	mov      r0, r4                   ; 020DA5DC 0400a0e1
	bl       Sub_020DA660             ; 020DA5E0 1e0000eb
	pop      {r4, pc}                 ; 020DA5E4 1080bde8


Sub_020DA5E8::
; General logic (not yet identified)
; arm at 0x020DA5E8, 0x34 bytes
; calls: TaskGetCurrent, Sub_020B8308, ResourceRefRelease, Thunk_02092F3C, UiObjSlotsResetOrFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020DA5E8 38402de9
	bl       TaskGetCurrent           ; 020DA5EC d37afeeb
	mov      r4, r0                   ; 020DA5F0 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020DA5F4 8c0094e5
	ldr      r0, [r0]                 ; 020DA5F8 000090e5
	bl       Sub_020B8308             ; 020DA5FC 4177ffeb
	mov      r5, #0                   ; 020DA600 0050a0e3
	mov      r0, r5                   ; 020DA604 0500a0e1
	bl       ResourceRefRelease       ; 020DA608 e5b9feeb
	bl       Thunk_02092F3C           ; 020DA60C 4ae2feeb
	mov      r0, r4                   ; 020DA610 0400a0e1
	mov      r1, #1                   ; 020DA614 0110a0e3
	bl       UiObjSlotsResetOrFree    ; 020DA618 4bb1ffeb


Sub_020DA61C::
; General logic (not yet identified)
; arm at 0x020DA61C, 0x44 bytes
; calls: Thunk_020B8F48, Sub_020DA61C, Sub_020C7EFC, UiMsgSlotFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 020DA61C 8c0094e5
	add      r0, r0, r5, lsl #2       ; 020DA620 050180e0
	ldr      r0, [r0, #0x124]         ; 020DA624 240190e5
	bl       Thunk_020B8F48           ; 020DA628 467affeb
	add      r0, r5, #1               ; 020DA62C 010085e2
	lsl      r0, r0, #0x10            ; 020DA630 0008a0e1
	asr      r5, r0, #0x10            ; 020DA634 4058a0e1
	cmp      r5, #2                   ; 020DA638 020055e3
	blt      Sub_020DA61C             ; 020DA63C f6ffffba
	mov      r5, #1                   ; 020DA640 0150a0e3
	mov      r0, r4                   ; 020DA644 0400a0e1
	mov      r1, r5                   ; 020DA648 0510a0e1
	bl       Sub_020C7EFC             ; 020DA64C 2ab6ffeb
	mov      r0, r4                   ; 020DA650 0400a0e1
	mov      r1, r5                   ; 020DA654 0510a0e1
	bl       UiMsgSlotFree            ; 020DA658 b3b6ffeb
	pop      {r3, r4, r5, pc}         ; 020DA65C 3880bde8


Sub_020DA660::
; Uses multiply instructions
; Contains a loop
; arm at 0x020DA660, 0x2DC bytes
; calls: Thunk_0207A3C0, Thunk_020DC5D4, Sub_020B8B0C, Sub_0209AB68, Sub_020C8784, Sub_020C6660, Sub_020C8314, Sub_0208C1D4 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020DA660 f0412de9
	mov      r4, r0                   ; 020DA664 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020DA668 8c0094e5
	mov      r6, #1                   ; 020DA66C 0160a0e3
	ldr      r0, [r0, #0x1d4]         ; 020DA670 d40190e5
	mov      r7, #0                   ; 020DA674 0070a0e3
	tst      r0, #0x10000000          ; 020DA678 010210e3
	popne    {r4, r5, r6, r7, r8, pc} ; 020DA67C f081bd18
	bl       Thunk_0207A3C0           ; 020DA680 4e7ffeeb
	mov      r5, r0                   ; 020DA684 0050a0e1
	mov      r0, r7                   ; 020DA688 0700a0e1
	bl       Thunk_020DC5D4           ; 020DA68C d00700eb
	mov      r8, #8                   ; 020DA690 0880a0e3
	mov      r1, r0                   ; 020DA694 0010a0e1
	mov      r0, r7                   ; 020DA698 0700a0e1
	mov      r2, r8                   ; 020DA69C 0820a0e1
	bl       Sub_020B8B0C             ; 020DA6A0 1979ffeb
	mov      r0, r7                   ; 020DA6A4 0700a0e1
	bl       Thunk_020DC5D4           ; 020DA6A8 c90700eb
	mov      r1, r0                   ; 020DA6AC 0010a0e1
	mov      r2, r8                   ; 020DA6B0 0820a0e1
	mov      r0, r6                   ; 020DA6B4 0600a0e1
	bl       Sub_020B8B0C             ; 020DA6B8 1379ffeb
	ldr      r1, [r4, #0x8c]          ; 020DA6BC 8c1094e5
	mov      r8, r0                   ; 020DA6C0 0080a0e1
	ldr      r0, [r1, #0x1d4]         ; 020DA6C4 d40191e5
	tst      r0, #1                   ; 020DA6C8 010010e3
	bne      .loc_020DA6D8            ; 020DA6CC 0100001a
	tst      r0, #4                   ; 020DA6D0 040010e3
	beq      .loc_020DA7B8            ; 020DA6D4 3700000a
.loc_020DA6D8:
	bl       Sub_0209AB68             ; 020DA6D8 2201ffeb
	cmp      r0, #1                   ; 020DA6DC 010050e3
	bne      .loc_020DA8F4            ; 020DA6E0 8300001a
	ldr      r1, [r4, #0x8c]          ; 020DA6E4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020DA6E8 d40191e5
	tst      r0, #4                   ; 020DA6EC 040010e3
	bne      .loc_020DA780            ; 020DA6F0 2200001a
	ldr      r0, [r1, #0x1d0]         ; 020DA6F4 d00191e5
	cmp      r0, #0                   ; 020DA6F8 000050e3
	bne      .loc_020DA708            ; 020DA6FC 0100001a
	mov      r5, #0                   ; 020DA700 0050a0e3
	b        .loc_020DA758            ; 020DA704 130000ea
.loc_020DA708:
	cmp      r0, #1                   ; 020DA708 010050e3
	bne      .loc_020DA73C            ; 020DA70C 0a00001a
	mov      r0, r4                   ; 020DA710 0400a0e1
	mov      r1, r6                   ; 020DA714 0610a0e1
	bl       Sub_020C8784             ; 020DA718 19b8ffeb
	ldr      r1, [r4, #0x8c]          ; 020DA71C 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020DA720 d40191e5
	orr      r0, r0, #2               ; 020DA724 020080e3
	str      r0, [r1, #0x1d4]         ; 020DA728 d40181e5
	ldr      r0, [r4, #0x8c]          ; 020DA72C 8c0094e5
	add      r0, r0, #0x200           ; 020DA730 020c80e2
	strh     r6, [r0, #0x1e]          ; 020DA734 be61c0e1
	b        .loc_020DA780            ; 020DA738 100000ea
.loc_020DA73C:
	cmp      r0, #2                   ; 020DA73C 020050e3
	bne      .loc_020DA74C            ; 020DA740 0100001a
	mov      r5, #2                   ; 020DA744 0250a0e3
	b        .loc_020DA758            ; 020DA748 020000ea
.loc_020DA74C:
	cmp      r0, #3                   ; 020DA74C 030050e3
	bne      .loc_020DA780            ; 020DA750 0a00001a
	mov      r5, #3                   ; 020DA754 0350a0e3
.loc_020DA758:
	mov      r0, r4                   ; 020DA758 0400a0e1
	mov      r1, r5                   ; 020DA75C 0510a0e1
	bl       Sub_020C8784             ; 020DA760 07b8ffeb
	ldr      r1, [r4, #0x8c]          ; 020DA764 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020DA768 d40191e5
	orr      r0, r0, #2               ; 020DA76C 020080e3
	str      r0, [r1, #0x1d4]         ; 020DA770 d40181e5
	ldr      r0, [r4, #0x8c]          ; 020DA774 8c0094e5
	add      r0, r0, #0x200           ; 020DA778 020c80e2
	strh     r5, [r0, #0x1e]          ; 020DA77C be51c0e1
.loc_020DA780:
	ldr      r2, [r4, #0x8c]          ; 020DA780 8c2094e5
	mov      r0, r6                   ; 020DA784 0600a0e1
	ldr      r1, [r2, #0x1d4]         ; 020DA788 d41192e5
	bic      r1, r1, #5               ; 020DA78C 0510c1e3
	str      r1, [r2, #0x1d4]         ; 020DA790 d41182e5
	ldr      r1, [r4, #0x8c]          ; 020DA794 8c1094e5
	ldr      r1, [r1, #0x28]          ; 020DA798 281091e5
	bl       Sub_020C6660             ; 020DA79C afafffeb
	ldr      r1, [r4, #0x8c]          ; 020DA7A0 8c1094e5
	mov      r0, r6                   ; 020DA7A4 0600a0e1
	ldr      r1, [r1, #0x2c]          ; 020DA7A8 2c1091e5
	bl       Sub_020C6660             ; 020DA7AC abafffeb
	mov      r0, #0                   ; 020DA7B0 0000a0e3
	b        .loc_020DA858            ; 020DA7B4 270000ea
.loc_020DA7B8:
	tst      r5, #1                   ; 020DA7B8 010015e3
	bne      .loc_020DA7D0            ; 020DA7BC 0300001a
	add      r0, r1, #0x200           ; 020DA7C0 020c81e2
	ldrsh    r0, [r0, #0x1a]          ; 020DA7C4 fa01d0e1
	cmp      r8, r0                   ; 020DA7C8 000058e1
	bne      .loc_020DA7D8            ; 020DA7CC 0100001a
.loc_020DA7D0:
	mov      r7, #3                   ; 020DA7D0 0370a0e3
	b        .loc_020DA804            ; 020DA7D4 0a0000ea
.loc_020DA7D8:
	tst      r5, #0x400               ; 020DA7D8 010b15e3
	bne      .loc_020DA7E8            ; 020DA7DC 0100001a
	cmp      r8, #6                   ; 020DA7E0 060058e3
	bne      .loc_020DA7F0            ; 020DA7E4 0100001a
.loc_020DA7E8:
	mov      r7, #2                   ; 020DA7E8 0270a0e3
	b        .loc_020DA804            ; 020DA7EC 040000ea
.loc_020DA7F0:
	tst      r5, #2                   ; 020DA7F0 020015e3
	bne      .loc_020DA800            ; 020DA7F4 0100001a
	cmp      r8, #7                   ; 020DA7F8 070058e3
	bne      .loc_020DA804            ; 020DA7FC 0000001a
.loc_020DA800:
	mov      r7, #1                   ; 020DA800 0170a0e3
.loc_020DA804:
	cmp      r7, #0                   ; 020DA804 000057e3
	beq      .loc_020DA8F4            ; 020DA808 3900000a
	ldr      r0, [r1, #0x1d4]         ; 020DA80C d40191e5
	cmp      r7, #1                   ; 020DA810 010057e3
	orr      r0, r0, #8               ; 020DA814 080080e3
	str      r0, [r1, #0x1d4]         ; 020DA818 d40181e5
	bne      .loc_020DA844            ; 020DA81C 0800001a
	bl       Sub_020C8314             ; 020DA820 bbb6ffeb
	ldr      r0, [r4, #0x8c]          ; 020DA824 8c0094e5
	mov      r1, #0x2d                ; 020DA828 2d10a0e3
	str      r1, [r0, #0x1d8]         ; 020DA82C d81180e5
	cmp      r8, #7                   ; 020DA830 070058e3
	bne      .loc_020DA840            ; 020DA834 0100001a
	mov      r0, #2                   ; 020DA838 0200a0e3
	bl       Sub_0208C1D4             ; 020DA83C 64c6feeb
.loc_020DA840:
	b        .loc_020DA8E4            ; 020DA840 270000ea
.loc_020DA844:
	cmp      r7, #2                   ; 020DA844 020057e3
	bne      .loc_020DA860            ; 020DA848 0400001a
	mov      r0, r4                   ; 020DA84C 0400a0e1
	bl       Sub_020DAC24             ; 020DA850 f30000eb
.loc_020DA854:
	mov      r0, #1                   ; 020DA854 0100a0e3
.loc_020DA858:
	bl       Thunk_020930A8           ; 020DA858 12e2feeb
	b        .loc_020DA8F4            ; 020DA85C 240000ea
.loc_020DA860:
	cmp      r7, #3                   ; 020DA860 030057e3
	bne      .loc_020DA8F4            ; 020DA864 2200001a
	mov      r0, r4                   ; 020DA868 0400a0e1
	bl       Sub_020DAD6C             ; 020DA86C 3e0100eb
	cmn      r0, #1                   ; 020DA870 010070e3
	bne      .loc_020DA884            ; 020DA874 0200001a
	mov      r0, r4                   ; 020DA878 0400a0e1
	bl       Sub_020DACE0             ; 020DA87C 170100eb
	b        .loc_020DA854            ; 020DA880 f3ffffea
.loc_020DA884:
	bl       Sub_020C8314             ; 020DA884 a2b6ffeb
	ldr      r0, [r4, #0x8c]          ; 020DA888 8c0094e5
	mov      r1, #0x3b                ; 020DA88C 3b10a0e3
	str      r1, [r0, #0x1d8]         ; 020DA890 d81180e5
	ldr      r0, [r4, #0x8c]          ; 020DA894 8c0094e5
	ldr      r1, [r4, #0x48]          ; 020DA898 481094e5
	add      r0, r0, #0x200           ; 020DA89C 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020DA8A0 f801d0e1
	strh     r0, [r1]                 ; 020DA8A4 b000c1e1
	ldr      r0, [r4, #0x8c]          ; 020DA8A8 8c0094e5
	ldr      r1, [r4, #0x50]          ; 020DA8AC 501094e5
	add      r0, r0, #0x200           ; 020DA8B0 020c80e2
	ldrsh    r0, [r0, #0x1a]          ; 020DA8B4 fa01d0e1
	strh     r0, [r1]                 ; 020DA8B8 b000c1e1
	ldr      r0, [r4, #0x8c]          ; 020DA8BC 8c0094e5
	ldr      r1, [r4, #0x50]          ; 020DA8C0 501094e5
	add      r0, r0, #0x200           ; 020DA8C4 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020DA8C8 fc01d0e1
	strh     r0, [r1, #2]             ; 020DA8CC b200c1e1
	ldr      r0, [r4, #0x8c]          ; 020DA8D0 8c0094e5
	ldr      r1, [r4, #0x54]          ; 020DA8D4 541094e5
	add      r0, r0, #0x200           ; 020DA8D8 020c80e2
	ldrsh    r0, [r0, #0x1e]          ; 020DA8DC fe01d0e1
	strh     r0, [r1]                 ; 020DA8E0 b000c1e1
.loc_020DA8E4:
	ldr      r1, [r4, #0x8c]          ; 020DA8E4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020DA8E8 d40191e5
	orr      r0, r0, #0x10            ; 020DA8EC 100080e3
	str      r0, [r1, #0x1d4]         ; 020DA8F0 d40181e5
.loc_020DA8F4:
	ldr      r1, [r4, #0x8c]          ; 020DA8F4 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020DA8F8 d40191e5
	tst      r0, #8                   ; 020DA8FC 080010e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020DA900 f081bd08
	add      r0, r1, #0x200           ; 020DA904 020c81e2
	ldrsh    r2, [r0, #0x1c]          ; 020DA908 fc21d0e1
	ldr      r3, [r1, #0x1c8]         ; 020DA90C c83191e5
	mov      r1, #0x12                ; 020DA910 1210a0e3
	smlabb   r2, r2, r1, r3           ; 020DA914 823102e1
	ldrsh    r1, [r0, #0x18]          ; 020DA918 f811d0e1
	ldrsh    r2, [r2, #4]             ; 020DA91C f420d2e1
	mov      r0, r4                   ; 020DA920 0400a0e1
	bl       Sub_020DABD8             ; 020DA924 ab0000eb
	ldr      r1, [r4, #0x8c]          ; 020DA928 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020DA92C d40191e5
	bic      r0, r0, #8               ; 020DA930 0800c0e3
	str      r0, [r1, #0x1d4]         ; 020DA934 d40181e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020DA938 f081bde8


Sub_020DA93C::
; Uses multiply instructions
; arm at 0x020DA93C, 0x124 bytes
; calls: Sub_020B8A98, Sub_0209310C, Sub_020936E4, Sub_020DAB48, SpeciesGetInfo, MsgGetStringBank7, Sub_02093398
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DA93C f04f2de9
	sub      sp, sp, #0x24            ; 020DA940 24d04de2
	mov      sl, r0                   ; 020DA944 00a0a0e1
	ldr      r0, [sl, #0x8c]          ; 020DA948 8c009ae5
	mov      r4, #0                   ; 020DA94C 0040a0e3
	add      r0, r0, #0x19c           ; 020DA950 670f80e2
	bl       Sub_020B8A98             ; 020DA954 4f78ffeb
	ldr      r1, [sl, #0x8c]          ; 020DA958 8c109ae5
	add      r2, sp, #4               ; 020DA95C 04208de2
	add      r0, r1, #0x100           ; 020DA960 010c81e2
	ldrsh    r0, [r0, #0xa2]          ; 020DA964 f20ad0e1
	cmp      r0, #1                   ; 020DA968 010050e3
	ldreq    r0, [r1, #0x1d4]         ; 020DA96C d4019105
	orreq    r0, r0, #8               ; 020DA970 08008003
	streq    r0, [r1, #0x1d4]         ; 020DA974 d4018105
	add      r0, sp, #8               ; 020DA978 08008de2
	add      r1, sp, #6               ; 020DA97C 06108de2
	bl       Sub_0209310C             ; 020DA980 e1e1feeb
	bl       Sub_020936E4             ; 020DA984 56e3feeb
	cmp      r0, #1                   ; 020DA988 010050e3
	beq      .loc_020DA9A4            ; 020DA98C 0400000a
	ldr      r0, [sl, #0x8c]          ; 020DA990 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020DA994 d40190e5
	tst      r0, #2                   ; 020DA998 020010e3
	addeq    sp, sp, #0x24            ; 020DA99C 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DA9A0 f08fbd08
.loc_020DA9A4:
	ldrsh    r0, [sp, #8]             ; 020DA9A4 f800dde1
	mov      r7, #0                   ; 020DA9A8 0070a0e3
	cmp      r0, #0                   ; 020DA9AC 000050e3
	ble      Sub_020DAB48             ; 020DA9B0 640000da
	mvn      fp, #0                   ; 020DA9B4 00b0e0e3
.loc_020DA9B8:
	ldrsh    r0, [sp, #6]             ; 020DA9B8 f600dde1
	ldr      r1, [sl, #0x8c]          ; 020DA9BC 8c109ae5
	add      r2, r7, r0               ; 020DA9C0 002087e0
	mov      r0, #0x12                ; 020DA9C4 1200a0e3
	smulbb   r6, r2, r0               ; 020DA9C8 820066e1
	ldr      r0, [r1, #0x1c8]         ; 020DA9CC c80191e5
	ldrsh    r0, [r0, r6]             ; 020DA9D0 f60090e1
	bl       SpeciesGetInfo           ; 020DA9D4 7f47ffeb
	movs     r5, r0                   ; 020DA9D8 0050b0e1
	beq      .loc_020DAB30            ; 020DA9DC 5300000a
	ldr      r0, [sl, #0x8c]          ; 020DA9E0 8c009ae5
	ldr      r0, [r0, #0x1c8]         ; 020DA9E4 c80190e5
	add      r0, r0, r6               ; 020DA9E8 060080e0
	ldrh     r0, [r0, #4]             ; 020DA9EC b400d0e1
	tst      r0, #1                   ; 020DA9F0 010010e3
	beq      .loc_020DAA00            ; 020DA9F4 0100000a
	mov      r0, #0x3c                ; 020DA9F8 3c00a0e3
	b        .loc_020DAA08            ; 020DA9FC 010000ea
.loc_020DAA00:
	ldr      r0, [r5, #4]             ; 020DAA00 040095e5
	ldrsh    r0, [r0, #0xe]           ; 020DAA04 fe00d0e1
.loc_020DAA08:
	bl       MsgGetStringBank7        ; 020DAA08 99ae00eb
	str      r0, [sp]                 ; 020DAA0C 00008de5
	mov      r0, r7                   ; 020DAA10 0700a0e1
	mov      r1, r4                   ; 020DAA14 0410a0e1
	mov      r2, #0x20                ; 020DAA18 2020a0e3
	mov      r3, r4                   ; 020DAA1C 0430a0e1
	bl       Sub_02093398             ; 020DAA20 5ce2feeb
	; ptr 0x0215AEA0
	ldr      r0, [pc, #0x1a4]         ; 020DAA24 a4019fe5
	mov      r1, #1                   ; 020DAA28 0110a0e3
	str      r0, [sp]                 ; 020DAA2C 00008de5
	mov      r0, r7                   ; 020DAA30 0700a0e1
	mov      r2, #0x78                ; 020DAA34 7820a0e3
	mov      r3, r4                   ; 020DAA38 0430a0e1
	bl       Sub_02093398             ; 020DAA3C 55e2feeb
	mov      r0, #0xa                 ; 020DAA40 0a00a0e3
	mul      r8, r7, r0               ; 020DAA44 970008e0
	ldr      r1, [sl, #0x8c]          ; 020DAA48 8c109ae5
	mov      r2, #0xa                 ; 020DAA4C 0a20a0e3
	ldr      r0, [r1, #0x224]         ; 020DAA50 240291e5
	mov      r1, r4                   ; 020DAA54 0410a0e1
	add      sb, r0, r8               ; 020DAA58 089080e0
	mov      r0, sb                   ; 020DAA5C 0900a0e1


Sub_020DAA60::
; General logic (not yet identified)
; thumb at 0x020DAA60, 0x98 bytes
; called from 0 known site(s)
	.thumb
	push     {r3, r6, lr}             ; 020DAA60 48b5
	.hword   0xEBFC              ; 020DAA62
	.word    0xE5951000          ; 020DAA64
	.word    0xE1A00004          ; 020DAA68
	.word    0xE1D110F0          ; 020DAA6C
	.word    0xE3A02003          ; 020DAA70
	.word    0xE1A03009          ; 020DAA74
	.word    0xE151000B          ; 020DAA78
	.word    0x11A00001          ; 020DAA7C
	.word    0xE3A01001          ; 020DAA80
	.word    0xE58D1000          ; 020DAA84
	.word    0xE1A01FC0          ; 020DAA88
	.word    0xEBFF29C9          ; 020DAA8C
	.word    0xE58D9000          ; 020DAA90
	.word    0xE1A00007          ; 020DAA94
	.word    0xE3A01002          ; 020DAA98
	.word    0xE3A02080          ; 020DAA9C
	.word    0xE1A03004          ; 020DAAA0
	.word    0xEBFEE23B          ; 020DAAA4
	.word    0xE5951000          ; 020DAAA8
	.word    0xE1A00004          ; 020DAAAC
	.word    0xE1D110D3          ; 020DAAB0
	.word    0xE28D200A          ; 020DAAB4
	.word    0xEBFFB0DC          ; 020DAAB8
	.word    0xE150000B          ; 020DAABC
	.word    0xE1A01004          ; 020DAAC0
	.word    0x11DD10FA          ; 020DAAC4
	.word    0xE1A00007          ; 020DAAC8
	.word    0xEBFEE1CE          ; 020DAACC
	.word    0xE59A208C          ; 020DAAD0
	.word    0xE288003C          ; 020DAAD4
	.word    0xE59231C8          ; 020DAAD8
	.word    0xE5922224          ; 020DAADC
	.word    0xE0833006          ; 020DAAE0
	.word    0xE0825000          ; 020DAAE4
	.word    0xE1D360F2          ; 020DAAE8
	.word    0xE1A01004          ; 020DAAEC
	.word    0xE1A00005          ; 020DAAF0
	.word    0xE3A0200A          ; 020DAAF4


Sub_020DAAF8::
; Leaf function (calls nothing)
; thumb at 0x020DAAF8, 0x50 bytes
; called from 0 known site(s)
	.thumb
	push     {r1, r5, lr}             ; 020DAAF8 22b5
	.hword   0xEBFC              ; 020DAAFA
	.word    0xE3A00002          ; 020DAAFC
	.word    0xE58D0000          ; 020DAB00
	.word    0xE1A01FC6          ; 020DAB04
	.word    0xE1A00006          ; 020DAB08
	.word    0xE3A02003          ; 020DAB0C
	.word    0xE1A03005          ; 020DAB10
	.word    0xEBFF29A7          ; 020DAB14
	.word    0xE1A00007          ; 020DAB18
	.word    0xE3A01003          ; 020DAB1C
	.word    0xE3A020B8          ; 020DAB20
	.word    0xE1A03004          ; 020DAB24
	.word    0xE58D5000          ; 020DAB28
	.word    0xEBFEE219          ; 020DAB2C
	.arm
.loc_020DAB30:
	add      r0, r7, #1               ; 020DAB30 010087e2
	lsl      r0, r0, #0x10            ; 020DAB34 0008a0e1
	asr      r7, r0, #0x10            ; 020DAB38 4078a0e1
	ldrsh    r1, [sp, #8]             ; 020DAB3C f810dde1
	cmp      r1, r0, asr #16          ; 020DAB40 400851e1
	bgt      .loc_020DA9B8            ; 020DAB44 9bffffca


Sub_020DAB48::
; Uses multiply instructions
; arm at 0x020DAB48, 0x90 bytes
; calls: Sub_02092F8C, Sub_020B8A78
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x84]          ; 020DAB48 84009fe5
	bl       Sub_02092F8C             ; 020DAB4C 0ee1feeb
	ldr      r3, [sl, #0x8c]          ; 020DAB50 8c309ae5
	mov      r2, #0                   ; 020DAB54 0020a0e3
	ldr      r1, [r3, #0x1d4]         ; 020DAB58 d41193e5
	mov      r0, #0x12                ; 020DAB5C 1200a0e3
	bic      r1, r1, #2               ; 020DAB60 0210c1e3
	str      r1, [r3, #0x1d4]         ; 020DAB64 d41183e5
	ldrsh    r4, [sp, #6]             ; 020DAB68 f640dde1
	ldrsh    r1, [sp, #4]             ; 020DAB6C f410dde1
	ldr      r5, [sl, #0x8c]          ; 020DAB70 8c509ae5
	sub      r3, r2, #1               ; 020DAB74 013042e2
	add      r1, r4, r1               ; 020DAB78 011084e0
	mul      r4, r1, r0               ; 020DAB7C 910004e0
	ldr      r1, [r5, #0x1c8]         ; 020DAB80 c81195e5
	add      r0, r5, #0x200           ; 020DAB84 020c85e2
	ldrsh    r4, [r1, r4]             ; 020DAB88 f44091e1
	mov      r1, #0xf                 ; 020DAB8C 0f10a0e3
	strh     r4, [r0, #0x18]          ; 020DAB90 b841c0e1
	ldr      r0, [sl, #0x8c]          ; 020DAB94 8c009ae5
	ldrsh    r4, [sp, #4]             ; 020DAB98 f440dde1
	add      r0, r0, #0x200           ; 020DAB9C 020c80e2
	strh     r4, [r0, #0x1a]          ; 020DABA0 ba41c0e1
	ldr      r0, [sl, #0x8c]          ; 020DABA4 8c009ae5
	ldrsh    r5, [sp, #6]             ; 020DABA8 f650dde1
	ldrsh    r4, [sp, #4]             ; 020DABAC f440dde1
	add      r0, r0, #0x200           ; 020DABB0 020c80e2
	add      r4, r5, r4               ; 020DABB4 044085e0
	strh     r4, [r0, #0x1c]          ; 020DABB8 bc41c0e1
	ldr      r0, [sl, #0x8c]          ; 020DABBC 8c009ae5
	add      r0, r0, #0x19c           ; 020DABC0 670f80e2
	bl       Sub_020B8A78             ; 020DABC4 ab77ffeb
	add      sp, sp, #0x24            ; 020DABC8 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DABCC f08fbde8
	.word    0x0215AEA0          ; 020DABD0
	.word    0x0000013A          ; 020DABD4


Sub_020DABD8::
; General logic (not yet identified)
; arm at 0x020DABD8, 0x4C bytes
; calls: Sub_020BBA54
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020DABD8 00402de9
	sub      sp, sp, #0x14            ; 020DABDC 14d04de2
	mov      ip, #8                   ; 020DABE0 08c0a0e3
	str      ip, [sp, #4]             ; 020DABE4 04c08de5
	add      r3, sp, #4               ; 020DABE8 04308de2
	sub      ip, sp, #0xc             ; 020DABEC 0cc04de2
	mov      lr, r0                   ; 020DABF0 00e0a0e1
	strh     r1, [sp, #0xc]           ; 020DABF4 bc10cde1
	strh     r2, [sp, #0xe]           ; 020DABF8 be20cde1
	ldm      r3, {r0, r1, r2, r3}     ; 020DABFC 0f0093e8
	stm      ip, {r0, r1, r2, r3}     ; 020DAC00 0f008ce8
	ldr      r0, [lr, #0x1c]          ; 020DAC04 1c009ee5
	ldm      ip, {r1, r2, r3}         ; 020DAC08 0e009ce8
	rsb      r0, r0, #1               ; 020DAC0C 010060e2
	lsl      r0, r0, #0x10            ; 020DAC10 0008a0e1
	asr      r0, r0, #0x10            ; 020DAC14 4008a0e1
	bl       Sub_020BBA54             ; 020DAC18 8d83ffeb
	add      sp, sp, #0x14            ; 020DAC1C 14d08de2
	ldm      sp!, {pc}                ; 020DAC20 0080bde8


Sub_020DAC24::
; General logic (not yet identified)
; arm at 0x020DAC24, 0x30 bytes
; calls: Sub_020DC59C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020DAC24 f0402de9
	sub      sp, sp, #0x24            ; 020DAC28 24d04de2
	mov      r4, r0                   ; 020DAC2C 0040a0e1
	mov      r7, #0                   ; 020DAC30 0070a0e3
	mov      r6, #1                   ; 020DAC34 0160a0e3
	add      r5, sp, #0xc             ; 020DAC38 0c508de2
	add      r0, r7, #2               ; 020DAC3C 020087e2
	lsl      r0, r0, #1               ; 020DAC40 8000a0e1
	bl       Sub_020DC59C             ; 020DAC44 540600eb
	mov      r2, r0                   ; 020DAC48 0020a0e1
	mov      r0, r4                   ; 020DAC4C 0400a0e1
	mov      r1, r6                   ; 020DAC50 0610a0e1


Sub_020DAC54::
; General logic (not yet identified)
; thumb at 0x020DAC54, 0x8C bytes
; called from 0 known site(s)
	.thumb
	push     {r1, r3, r4, r5, lr}     ; 020DAC54 3ab5
	.hword   0xEBFF              ; 020DAC56
	.word    0xE2871001          ; 020DAC58
	.word    0xE1A01801          ; 020DAC5C
	.word    0xE7850107          ; 020DAC60
	.word    0xE1A07841          ; 020DAC64
	.word    0xE3570006          ; 020DAC68
	.word    0xBAFFFFF2          ; 020DAC6C
	.word    0xE594208C          ; 020DAC70
	.word    0xE3A00801          ; 020DAC74
	.word    0xE58D0000          ; 020DAC78
	.word    0xE2820C02          ; 020DAC7C
	.word    0xE1D011FE          ; 020DAC80
	.word    0xE28D3010          ; 020DAC84
	.word    0xE1A00004          ; 020DAC88
	.word    0xE58D1004          ; 020DAC8C
	.word    0xE5922028          ; 020DAC90
	.word    0xE3A01005          ; 020DAC94
	.word    0xE58D2008          ; 020DAC98
	.word    0xE59D200C          ; 020DAC9C
	.word    0xEBFFAE1D          ; 020DACA0
	.word    0xE594208C          ; 020DACA4
	.word    0xE3A05000          ; 020DACA8
	.word    0xE59211D4          ; 020DACAC
	.word    0xE1A00005          ; 020DACB0
	.word    0xE3811001          ; 020DACB4
	.word    0xE58211D4          ; 020DACB8
	.word    0xE594108C          ; 020DACBC
	.word    0xE5911028          ; 020DACC0
	.word    0xEBFFAE65          ; 020DACC4
	.word    0xE594108C          ; 020DACC8
	.word    0xE1A00005          ; 020DACCC
	.word    0xE591102C          ; 020DACD0
	.word    0xEBFFAE61          ; 020DACD4
	.word    0xE28DD024          ; 020DACD8
	.word    0xE8BD80F0          ; 020DACDC


Sub_020DACE0::
; General logic (not yet identified)
; arm at 0x020DACE0, 0x24 bytes
; calls: Sub_020DC59C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020DACE0 70402de9
	sub      sp, sp, #0x10            ; 020DACE4 10d04de2
	mov      r5, r0                   ; 020DACE8 0050a0e1
	mov      r0, #0x12                ; 020DACEC 1200a0e3
	bl       Sub_020DC59C             ; 020DACF0 290600eb
	mov      r6, #1                   ; 020DACF4 0160a0e3
	mov      r2, r0                   ; 020DACF8 0020a0e1
	mov      r0, r5                   ; 020DACFC 0500a0e1
	mov      r1, r6                   ; 020DAD00 0610a0e1


Sub_020DAD04::
; General logic (not yet identified)
; thumb at 0x020DAD04, 0x68 bytes
; called from 0 known site(s)
	.thumb
	push     {r1, r2, r3, lr}         ; 020DAD04 0eb5
	.hword   0xEBFF              ; 020DAD06
	.word    0xE3A04000          ; 020DAD08
	.word    0xE58D0008          ; 020DAD0C
	.word    0xE58D4000          ; 020DAD10
	.word    0xE595008C          ; 020DAD14
	.word    0xE28D3008          ; 020DAD18
	.word    0xE5900028          ; 020DAD1C
	.word    0xE1A01006          ; 020DAD20
	.word    0xE58D0004          ; 020DAD24
	.word    0xE1A00005          ; 020DAD28
	.word    0xE1A02004          ; 020DAD2C
	.word    0xEBFFAE26          ; 020DAD30
	.word    0xE595208C          ; 020DAD34
	.word    0xE1A00004          ; 020DAD38
	.word    0xE59211D4          ; 020DAD3C
	.word    0xE3811004          ; 020DAD40
	.word    0xE58211D4          ; 020DAD44
	.word    0xE595108C          ; 020DAD48
	.word    0xE5911028          ; 020DAD4C
	.word    0xEBFFAE42          ; 020DAD50
	.word    0xE595108C          ; 020DAD54
	.word    0xE1A00004          ; 020DAD58
	.word    0xE591102C          ; 020DAD5C
	.word    0xEBFFAE3E          ; 020DAD60
	.word    0xE28DD010          ; 020DAD64
	.word    0xE8BD8070          ; 020DAD68


Sub_020DAD6C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DAD6C, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0, #0x8c]          ; 020DAD6C 8c3090e5
	mov      r1, #0x12                ; 020DAD70 1210a0e3
	add      r0, r3, #0x200           ; 020DAD74 020c83e2
	ldrsh    r2, [r0, #0x1c]          ; 020DAD78 fc21d0e1
	ldr      r3, [r3, #0x1c8]         ; 020DAD7C c83193e5
	mov      r0, #0                   ; 020DAD80 0000a0e3
	smlabb   r2, r2, r1, r3           ; 020DAD84 823102e1
	ldrh     r2, [r2, #4]             ; 020DAD88 b420d2e1
	tst      r2, #1                   ; 020DAD8C 010012e3
	subne    r0, r1, #0x13            ; 020DAD90 13004112
	bx       lr                       ; 020DAD94 1eff2fe1


Sub_020DAD98::
; General logic (not yet identified)
; arm at 0x020DAD98, 0x80 bytes
; calls: Sub_020DC5F8, Sub_020C7E50, Sub_020DC640, Sub_020B802C, ResourceRefAcquire
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DAD98 f84f2de9
	sub      sp, sp, #8               ; 020DAD9C 08d04de2
	mov      sl, r0                   ; 020DADA0 00a0a0e1
	mov      r4, #0                   ; 020DADA4 0040a0e3
	ldr      r1, [sl, #0x8c]          ; 020DADA8 8c109ae5
	mov      r0, r4                   ; 020DADAC 0400a0e1
	str      r4, [r1, #0x1d4]         ; 020DADB0 d44181e5
	bl       Sub_020DC5F8             ; 020DADB4 0f0600eb
	mov      r5, #1                   ; 020DADB8 0150a0e3
	mov      r1, r0                   ; 020DADBC 0010a0e1
	mov      r0, sl                   ; 020DADC0 0a00a0e1
	mov      r2, r5                   ; 020DADC4 0520a0e1
	bl       Sub_020C7E50             ; 020DADC8 20b4ffeb
	mov      r0, r4                   ; 020DADCC 0400a0e1
	bl       Sub_020DC640             ; 020DADD0 1a0600eb
	sub      r1, r5, #2               ; 020DADD4 021045e2
	str      r1, [sp]                 ; 020DADD8 00108de5
	str      r1, [sp, #4]             ; 020DADDC 04108de5
	ldr      r1, [sl, #0x20]          ; 020DADE0 20109ae5
	ldr      r2, [sl, #0x24]          ; 020DADE4 24209ae5
	lsl      r1, r1, #0x10            ; 020DADE8 0118a0e1
	asr      r1, r1, #0x10            ; 020DADEC 4118a0e1
	lsl      r2, r2, #0x10            ; 020DADF0 0228a0e1
	asr      r2, r2, #0x10            ; 020DADF4 4228a0e1
	ldr      r3, [sl, #0x28]          ; 020DADF8 28309ae5
	lsl      r3, r3, #0x10            ; 020DADFC 0338a0e1
	asr      r3, r3, #0x10            ; 020DAE00 4338a0e1
	bl       Sub_020B802C             ; 020DAE04 8874ffeb
	mov      r0, r4                   ; 020DAE08 0400a0e1
	bl       ResourceRefAcquire       ; 020DAE0C c6b7feeb
	mov      r0, #6                   ; 020DAE10 0600a0e3
	bl       ResourceRefAcquire       ; 020DAE14 c4b7feeb


Sub_020DAE18::
; General logic (not yet identified)
; arm at 0x020DAE18, 0xAC bytes
; calls: Thunk_020DC630, Sub_020B8320, Sub_020892D0, Sub_020DAE18, UiObjSlotsResetOrFree, Thunk_020DC60C, Sub_020C6D20, UiMsgSlotLoad
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020DAE18 0400a0e1
	bl       Thunk_020DC630           ; 020DAE1C 030600eb
	ldr      r2, [sl, #0x28]          ; 020DAE20 28209ae5
	mov      r1, r0                   ; 020DAE24 0010a0e1
	lsl      r0, r2, #0x10            ; 020DAE28 0208a0e1
	asr      r0, r0, #0x10            ; 020DAE2C 4008a0e1
	str      r0, [sp]                 ; 020DAE30 00008de5
	ldr      r0, [sl, #0x24]          ; 020DAE34 24009ae5
	ldr      r5, [sl, #0x8c]          ; 020DAE38 8c509ae5
	ldr      r2, [sl, #0x20]          ; 020DAE3C 20209ae5
	sub      r0, r0, #1               ; 020DAE40 010040e2
	lsl      r2, r2, #0x10            ; 020DAE44 0228a0e1
	lsl      r3, r0, #0x10            ; 020DAE48 0038a0e1
	ldr      r0, [r5, r4, lsl #2]     ; 020DAE4C 040195e7
	asr      r2, r2, #0x10            ; 020DAE50 4228a0e1
	asr      r3, r3, #0x10            ; 020DAE54 4338a0e1
	bl       Sub_020B8320             ; 020DAE58 3075ffeb
	ldr      r0, [sl, #0x8c]          ; 020DAE5C 8c009ae5
	ldr      r0, [r0, r4, lsl #2]     ; 020DAE60 040190e7
	bl       Sub_020892D0             ; 020DAE64 19b9feeb
	add      r0, r4, #1               ; 020DAE68 010084e2
	lsl      r0, r0, #0x10            ; 020DAE6C 0008a0e1
	asr      r4, r0, #0x10            ; 020DAE70 4048a0e1
	cmp      r4, #2                   ; 020DAE74 020054e3
	blt      Sub_020DAE18             ; 020DAE78 e6ffffba
	mov      sb, #0                   ; 020DAE7C 0090a0e3
	mov      r0, sl                   ; 020DAE80 0a00a0e1
	mov      r1, sb                   ; 020DAE84 0910a0e1
	bl       UiObjSlotsResetOrFree    ; 020DAE88 2fafffeb
	mov      r0, sb                   ; 020DAE8C 0900a0e1
	bl       Thunk_020DC60C           ; 020DAE90 dd0500eb
	mov      r4, #1                   ; 020DAE94 0140a0e3
	mov      r1, r0                   ; 020DAE98 0010a0e1
	mov      r0, sl                   ; 020DAE9C 0a00a0e1
	mov      r2, r4                   ; 020DAEA0 0420a0e1
	bl       Sub_020C6D20             ; 020DAEA4 9dafffeb
	mov      r0, sl                   ; 020DAEA8 0a00a0e1
	mov      r1, r4                   ; 020DAEAC 0410a0e1
	bl       UiMsgSlotLoad            ; 020DAEB0 89b4ffeb
	mov      fp, #0x32                ; 020DAEB4 32b0a0e3
	mvn      r5, #0                   ; 020DAEB8 0050e0e3
	mov      r4, sb                   ; 020DAEBC 0940a0e1
	mov      r6, #1                   ; 020DAEC0 0160a0e3


Sub_020DAEC4::
; General logic (not yet identified)
; arm at 0x020DAEC4, 0x84 bytes
; calls: Sub_020DC61C, UiMsgSlotGetString, Sub_020DB1F4, MsgGetStringBank7, Sub_0208927C, Sub_020892A4, Sub_020DAEC4, Sub_020DAFC4
; called from 1 known site(s)
	.arm
	lsl      r0, sb, #1               ; 020DAEC4 8900a0e1
	bl       Sub_020DC61C             ; 020DAEC8 d30500eb
	mov      r2, r0                   ; 020DAECC 0020a0e1
	mov      r0, sl                   ; 020DAED0 0a00a0e1
	mov      r1, r6                   ; 020DAED4 0610a0e1
	bl       UiMsgSlotGetString       ; 020DAED8 99b4ffeb
	mov      r8, r0                   ; 020DAEDC 0080a0e1
	mov      r0, sb                   ; 020DAEE0 0900a0e1
	bl       Sub_020DB1F4             ; 020DAEE4 c20000eb
	cmp      r0, r5                   ; 020DAEE8 050050e1
	bne      .loc_020DAEFC            ; 020DAEEC 0200001a
	mov      r0, fp                   ; 020DAEF0 0b00a0e1
	bl       MsgGetStringBank7        ; 020DAEF4 5ead00eb
	mov      r8, r0                   ; 020DAEF8 0080a0e1
.loc_020DAEFC:
	ldr      r0, [sl, #0x8c]          ; 020DAEFC 8c009ae5
	mov      r1, r4                   ; 020DAF00 0410a0e1
	ldr      r7, [r0]                 ; 020DAF04 007090e5
	mov      r3, r4                   ; 020DAF08 0430a0e1
	mov      r0, r7                   ; 020DAF0C 0700a0e1
	lsl      r2, sb, #4               ; 020DAF10 0922a0e1
	stm      sp, {r5, r8}             ; 020DAF14 20018de8
	bl       Sub_0208927C             ; 020DAF18 d7b8feeb
	mov      r0, r7                   ; 020DAF1C 0700a0e1
	bl       Sub_020892A4             ; 020DAF20 dfb8feeb
	add      r0, sb, #1               ; 020DAF24 010089e2
	lsl      r0, r0, #0x10            ; 020DAF28 0008a0e1
	asr      sb, r0, #0x10            ; 020DAF2C 4098a0e1
	cmp      sb, #8                   ; 020DAF30 080059e3
	blt      Sub_020DAEC4             ; 020DAF34 e2ffffba
	mov      r0, sl                   ; 020DAF38 0a00a0e1
	bl       Sub_020DAFC4             ; 020DAF3C 200000eb
	add      sp, sp, #8               ; 020DAF40 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DAF44 f88fbde8


Sub_020DAF48::
; General logic (not yet identified)
; arm at 0x020DAF48, 0x10 bytes
; calls: TaskGetCurrent, Sub_020DB15C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020DAF48 08402de9
	bl       TaskGetCurrent           ; 020DAF4C 7b78feeb
	bl       Sub_020DB15C             ; 020DAF50 810000eb
	pop      {r3, pc}                 ; 020DAF54 0880bde8


Sub_020DAF58::
; General logic (not yet identified)
; arm at 0x020DAF58, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020DAF58 38402de9
	bl       TaskGetCurrent           ; 020DAF5C 7778feeb
	mov      r5, r0                   ; 020DAF60 0050a0e1
	mov      r4, #0                   ; 020DAF64 0040a0e3


Sub_020DAF68::
; General logic (not yet identified)
; arm at 0x020DAF68, 0x5C bytes
; calls: Sub_020B8308, Sub_020DAF68, ResourceRefRelease, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020DAF68 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020DAF6C 040190e7
	bl       Sub_020B8308             ; 020DAF70 e474ffeb
	add      r0, r4, #1               ; 020DAF74 010084e2
	lsl      r0, r0, #0x10            ; 020DAF78 0008a0e1
	asr      r4, r0, #0x10            ; 020DAF7C 4048a0e1
	cmp      r4, #2                   ; 020DAF80 020054e3
	blt      Sub_020DAF68             ; 020DAF84 f7ffffba
	mov      r0, #0                   ; 020DAF88 0000a0e3
	bl       ResourceRefRelease       ; 020DAF8C 84b7feeb
	mov      r0, #6                   ; 020DAF90 0600a0e3
	bl       ResourceRefRelease       ; 020DAF94 82b7feeb
	mov      r4, #1                   ; 020DAF98 0140a0e3
	mov      r0, r5                   ; 020DAF9C 0500a0e1
	mov      r1, r4                   ; 020DAFA0 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020DAFA4 e8aeffeb
	mov      r0, r5                   ; 020DAFA8 0500a0e1
	mov      r1, r4                   ; 020DAFAC 0410a0e1
	bl       Sub_020C7EFC             ; 020DAFB0 d1b3ffeb
	mov      r0, r5                   ; 020DAFB4 0500a0e1
	mov      r1, r4                   ; 020DAFB8 0410a0e1
	bl       UiMsgSlotFree            ; 020DAFBC 5ab4ffeb
	pop      {r3, r4, r5, pc}         ; 020DAFC0 3880bde8


Sub_020DAFC4::
; General logic (not yet identified)
; arm at 0x020DAFC4, 0x198 bytes
; calls: Sub_020AF204, Sub_020B8598, Sub_020B8868, Sub_020AF25C, Sub_020AF270, Sub_020AF2DC, Sub_020AF308, Thunk_020AF328 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020DAFC4 f0472de9
	sub      sp, sp, #8               ; 020DAFC8 08d04de2
	mov      sb, r0                   ; 020DAFCC 0090a0e1
	bl       Sub_020AF204             ; 020DAFD0 8b50ffeb
	mov      r8, #8                   ; 020DAFD4 0880a0e3
	mov      r7, #0                   ; 020DAFD8 0070a0e3
	str      r8, [sp]                 ; 020DAFDC 00808de5
	str      r7, [sp, #4]             ; 020DAFE0 04708de5
	mov      r6, #0x30                ; 020DAFE4 3060a0e3
	ldr      r2, [sb, #0x8c]          ; 020DAFE8 8c2099e5
	mov      r1, r0                   ; 020DAFEC 0010a0e1
	ldr      r0, [r2, #4]             ; 020DAFF0 040092e5
	mov      r2, r6                   ; 020DAFF4 0620a0e1
	mov      r3, r7                   ; 020DAFF8 0730a0e1
	bl       Sub_020B8598             ; 020DAFFC 6575ffeb
	ldr      r0, [sb, #0x8c]          ; 020DB000 8c0099e5
	mov      r5, #0xc                 ; 020DB004 0c50a0e3
	ldr      r0, [r0, #4]             ; 020DB008 040090e5
	mov      r1, r5                   ; 020DB00C 0510a0e1
	mov      r4, #0x38                ; 020DB010 3840a0e3
	mov      r2, r4                   ; 020DB014 0420a0e1
	mov      r3, r7                   ; 020DB018 0730a0e1
	bl       Sub_020B8868             ; 020DB01C 1176ffeb
	bl       Sub_020AF25C             ; 020DB020 8d50ffeb
	str      r8, [sp]                 ; 020DB024 00808de5
	str      r7, [sp, #4]             ; 020DB028 04708de5
	mov      r1, r0                   ; 020DB02C 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 020DB030 8c0099e5
	mov      r2, r6                   ; 020DB034 0620a0e1
	ldr      r0, [r0, #4]             ; 020DB038 040090e5
	mov      sl, #0x10                ; 020DB03C 10a0a0e3
	mov      r3, sl                   ; 020DB040 0a30a0e1
	bl       Sub_020B8598             ; 020DB044 5375ffeb
	mov      r3, sl                   ; 020DB048 0a30a0e1
	ldr      r0, [sb, #0x8c]          ; 020DB04C 8c0099e5
	mov      r1, r5                   ; 020DB050 0510a0e1
	ldr      r0, [r0, #4]             ; 020DB054 040090e5
	mov      r2, r4                   ; 020DB058 0420a0e1
	bl       Sub_020B8868             ; 020DB05C 0176ffeb
	bl       Sub_020AF270             ; 020DB060 8250ffeb
	str      r8, [sp]                 ; 020DB064 00808de5
	str      r7, [sp, #4]             ; 020DB068 04708de5
	mov      r1, r0                   ; 020DB06C 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 020DB070 8c0099e5
	mov      r2, r6                   ; 020DB074 0620a0e1
	ldr      r0, [r0, #4]             ; 020DB078 040090e5
	mov      sl, #0x20                ; 020DB07C 20a0a0e3
	mov      r3, sl                   ; 020DB080 0a30a0e1
	bl       Sub_020B8598             ; 020DB084 4375ffeb
	mov      r1, r5                   ; 020DB088 0510a0e1
	mov      r2, r4                   ; 020DB08C 0420a0e1
	mov      r3, sl                   ; 020DB090 0a30a0e1
	ldr      r0, [sb, #0x8c]          ; 020DB094 8c0099e5
	ldr      r0, [r0, #4]             ; 020DB098 040090e5
	bl       Sub_020B8868             ; 020DB09C f175ffeb
	bl       Sub_020AF2DC             ; 020DB0A0 8d50ffeb
	str      r8, [sp]                 ; 020DB0A4 00808de5
	str      r7, [sp, #4]             ; 020DB0A8 04708de5
	mov      r1, r0                   ; 020DB0AC 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 020DB0B0 8c0099e5
	mov      r2, r6                   ; 020DB0B4 0620a0e1
	ldr      r0, [r0, #4]             ; 020DB0B8 040090e5
	mov      r3, r6                   ; 020DB0BC 0630a0e1
	bl       Sub_020B8598             ; 020DB0C0 3475ffeb
	bl       Sub_020AF308             ; 020DB0C4 8f50ffeb
	str      r8, [sp]                 ; 020DB0C8 00808de5
	str      r7, [sp, #4]             ; 020DB0CC 04708de5
	mov      r1, r0                   ; 020DB0D0 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 020DB0D4 8c0099e5
	mov      r2, r6                   ; 020DB0D8 0620a0e1
	ldr      r0, [r0, #4]             ; 020DB0DC 040090e5
	mov      r3, #0x40                ; 020DB0E0 4030a0e3
	bl       Sub_020B8598             ; 020DB0E4 2b75ffeb
	bl       Thunk_020AF328           ; 020DB0E8 8e50ffeb
	str      r8, [sp]                 ; 020DB0EC 00808de5
	str      r7, [sp, #4]             ; 020DB0F0 04708de5
	mov      r1, r0                   ; 020DB0F4 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 020DB0F8 8c0099e5
	mov      r2, r6                   ; 020DB0FC 0620a0e1
	ldr      r0, [r0, #4]             ; 020DB100 040090e5
	mov      r3, #0x50                ; 020DB104 5030a0e3
	bl       Sub_020B8598             ; 020DB108 2275ffeb
	bl       Sub_020AF334             ; 020DB10C 8850ffeb
	str      r8, [sp]                 ; 020DB110 00808de5
	str      r7, [sp, #4]             ; 020DB114 04708de5
	mov      r1, r0                   ; 020DB118 0010a0e1
	ldr      r0, [sb, #0x8c]          ; 020DB11C 8c0099e5
	mov      r2, r6                   ; 020DB120 0620a0e1
	ldr      r0, [r0, #4]             ; 020DB124 040090e5
	mov      r3, #0x60                ; 020DB128 6030a0e3
	bl       Sub_020B8598             ; 020DB12C 1975ffeb
	bl       Sub_020AF354             ; 020DB130 8750ffeb
	str      r8, [sp]                 ; 020DB134 00808de5
	str      r7, [sp, #4]             ; 020DB138 04708de5
	ldr      r3, [sb, #0x8c]          ; 020DB13C 8c3099e5
	mov      r2, r6                   ; 020DB140 0620a0e1
	mov      r1, r0                   ; 020DB144 0010a0e1
	ldr      r0, [r3, #4]             ; 020DB148 040093e5
	mov      r3, #0x70                ; 020DB14C 7030a0e3
	bl       Sub_020B8598             ; 020DB150 1075ffeb
	add      sp, sp, #8               ; 020DB154 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020DB158 f087bde8


Sub_020DB15C::
; General logic (not yet identified)
; arm at 0x020DB15C, 0x98 bytes
; calls: Thunk_0207A3C0, Thunk_020DC654, Sub_020B8B0C, Sub_020C8314, Sub_0208C1D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020DB15C f8402de9
	mov      r7, r0                   ; 020DB160 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020DB164 8c0097e5
	mov      r6, #0                   ; 020DB168 0060a0e3
	ldr      r0, [r0, #0x1d4]         ; 020DB16C d40190e5
	tst      r0, #0x10000000          ; 020DB170 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020DB174 f880bd18
	bl       Thunk_0207A3C0           ; 020DB178 907cfeeb
	mov      r5, r0                   ; 020DB17C 0050a0e1
	mov      r0, r6                   ; 020DB180 0600a0e1
	bl       Thunk_020DC654           ; 020DB184 320500eb
	mov      r4, #1                   ; 020DB188 0140a0e3
	mov      r1, r0                   ; 020DB18C 0010a0e1
	mov      r0, r6                   ; 020DB190 0600a0e1
	mov      r2, r4                   ; 020DB194 0420a0e1
	bl       Sub_020B8B0C             ; 020DB198 5b76ffeb
	mov      r0, r6                   ; 020DB19C 0600a0e1
	bl       Thunk_020DC654           ; 020DB1A0 2b0500eb
	mov      r1, r0                   ; 020DB1A4 0010a0e1
	mov      r0, r4                   ; 020DB1A8 0400a0e1
	mov      r2, r4                   ; 020DB1AC 0420a0e1
	bl       Sub_020B8B0C             ; 020DB1B0 5576ffeb
	tst      r5, #2                   ; 020DB1B4 020015e3
	bne      .loc_020DB1C4            ; 020DB1B8 0100001a
	cmp      r0, #0                   ; 020DB1BC 000050e3
	bne      .loc_020DB1C8            ; 020DB1C0 0000001a
.loc_020DB1C4:
	mov      r6, #1                   ; 020DB1C4 0160a0e3
.loc_020DB1C8:
	cmp      r6, #0                   ; 020DB1C8 000056e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020DB1CC f880bd08
	cmp      r6, #1                   ; 020DB1D0 010056e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020DB1D4 f880bd18
	bl       Sub_020C8314             ; 020DB1D8 4db4ffeb
	ldr      r1, [r7, #0x8c]          ; 020DB1DC 8c1097e5
	mov      r2, #0x2d                ; 020DB1E0 2d20a0e3
	mov      r0, #2                   ; 020DB1E4 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020DB1E8 d82181e5
	bl       Sub_0208C1D4             ; 020DB1EC f8c3feeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020DB1F0 f880bde8


Sub_020DB1F4::
; General logic (not yet identified)
; arm at 0x020DB1F4, 0x54 bytes
; calls: EventFlagTest
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020DB1F4 10402de9
	cmp      r0, #1                   ; 020DB1F8 010050e3
	mov      r4, #0                   ; 020DB1FC 0040a0e3
	bne      .loc_020DB20C            ; 020DB200 0100001a
	ldr      r0, [pc, #0x34]          ; 020DB204 34009fe5
	b        .loc_020DB22C            ; 020DB208 070000ea
.loc_020DB20C:
	sub      r0, r0, #2               ; 020DB20C 020040e2
	lsl      r0, r0, #0x10            ; 020DB210 0008a0e1
	asr      r0, r0, #0x10            ; 020DB214 4008a0e1
	lsl      r0, r0, #0x10            ; 020DB218 0008a0e1
	lsr      r0, r0, #0x10            ; 020DB21C 2008a0e1
	cmp      r0, #2                   ; 020DB220 020050e3
	bhi      .loc_020DB238            ; 020DB224 0300008a
	ldr      r0, [pc, #0x14]          ; 020DB228 14009fe5
.loc_020DB22C:
	bl       EventFlagTest            ; 020DB22C aa47ffeb
	cmp      r0, #0                   ; 020DB230 000050e3
	subeq    r4, r4, #1               ; 020DB234 01404402
.loc_020DB238:
	mov      r0, r4                   ; 020DB238 0400a0e1
	pop      {r4, pc}                 ; 020DB23C 1080bde8
	.word    0x000004C8          ; 020DB240
	.word    0x000004B9          ; 020DB244


Sub_020DB248::
; General logic (not yet identified)
; arm at 0x020DB248, 0x64 bytes
; calls: Sub_020C8D34, Sub_020C8DB4, Sub_020DC664, Sub_020C7E50
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020DB248 70402de9
	sub      sp, sp, #8               ; 020DB24C 08d04de2
	mov      r6, r0                   ; 020DB250 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020DB254 8c0096e5
	mov      r1, #0                   ; 020DB258 0010a0e3
	add      r0, r0, #0x200           ; 020DB25C 020c80e2
	strh     r1, [r0, #0x18]          ; 020DB260 b811c0e1
	ldr      r0, [r6, #0x34]          ; 020DB264 340096e5
	cmp      r0, #0x69                ; 020DB268 690050e3
	ldreq    r1, [r6, #0x8c]          ; 020DB26C 8c109605
	ldreq    r0, [r1, #0x1d4]         ; 020DB270 d4019105
	orreq    r0, r0, #1               ; 020DB274 01008003
	streq    r0, [r1, #0x1d4]         ; 020DB278 d4018105
	mov      r0, r6                   ; 020DB27C 0600a0e1
	bl       Sub_020C8D34             ; 020DB280 abb6ffeb
	mov      r0, r6                   ; 020DB284 0600a0e1
	bl       Sub_020C8DB4             ; 020DB288 c9b6ffeb
	mov      r5, #0                   ; 020DB28C 0050a0e3
	mov      r0, r5                   ; 020DB290 0500a0e1
	bl       Sub_020DC664             ; 020DB294 f20400eb
	mov      r1, r0                   ; 020DB298 0010a0e1
	mov      r0, r6                   ; 020DB29C 0600a0e1
	mov      r2, #1                   ; 020DB2A0 0120a0e3
	bl       Sub_020C7E50             ; 020DB2A4 e9b2ffeb
	mvn      r4, #0                   ; 020DB2A8 0040e0e3


Sub_020DB2AC::
; General logic (not yet identified)
; arm at 0x020DB2AC, 0x98 bytes
; calls: Sub_020DC688, Sub_020B802C, Sub_020DB2AC, UiObjSlotsResetOrFree, Thunk_020DC678, Sub_020C6D20, Sub_020DB5C8
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 020DB2AC 0500a0e1
	bl       Sub_020DC688             ; 020DB2B0 f40400eb
	str      r4, [sp]                 ; 020DB2B4 00408de5
	str      r4, [sp, #4]             ; 020DB2B8 04408de5
	ldr      r1, [r6, #0x20]          ; 020DB2BC 201096e5
	ldr      r2, [r6, #0x24]          ; 020DB2C0 242096e5
	ldr      r3, [r6, #0x28]          ; 020DB2C4 283096e5
	lsl      r1, r1, #0x10            ; 020DB2C8 0118a0e1
	lsl      r2, r2, #0x10            ; 020DB2CC 0228a0e1
	lsl      r3, r3, #0x10            ; 020DB2D0 0338a0e1
	asr      r1, r1, #0x10            ; 020DB2D4 4118a0e1
	asr      r2, r2, #0x10            ; 020DB2D8 4228a0e1
	asr      r3, r3, #0x10            ; 020DB2DC 4338a0e1
	bl       Sub_020B802C             ; 020DB2E0 5173ffeb
	add      r0, r5, #1               ; 020DB2E4 010085e2
	lsl      r0, r0, #0x10            ; 020DB2E8 0008a0e1
	asr      r5, r0, #0x10            ; 020DB2EC 4058a0e1
	cmp      r5, #4                   ; 020DB2F0 040055e3
	blt      Sub_020DB2AC             ; 020DB2F4 ecffffba
	mov      r4, #0                   ; 020DB2F8 0040a0e3
	mov      r0, r6                   ; 020DB2FC 0600a0e1
	mov      r1, r4                   ; 020DB300 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020DB304 10aeffeb
	mov      r0, r4                   ; 020DB308 0400a0e1
	bl       Thunk_020DC678           ; 020DB30C d90400eb
	mov      r1, r0                   ; 020DB310 0010a0e1
	mov      r0, r6                   ; 020DB314 0600a0e1
	mov      r2, #0x21                ; 020DB318 2120a0e3
	bl       Sub_020C6D20             ; 020DB31C 7faeffeb
	mov      r0, r6                   ; 020DB320 0600a0e1
	mov      r1, r4                   ; 020DB324 0410a0e1
	bl       Sub_020DB5C8             ; 020DB328 a60000eb
	ldr      r1, [r6, #0x8c]          ; 020DB32C 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020DB330 d40191e5
	orr      r0, r0, #2               ; 020DB334 020080e3
	str      r0, [r1, #0x1d4]         ; 020DB338 d40181e5
	add      sp, sp, #8               ; 020DB33C 08d08de2
	pop      {r4, r5, r6, pc}         ; 020DB340 7080bde8


Sub_020DB344::
; General logic (not yet identified)
; arm at 0x020DB344, 0x10 bytes
; calls: TaskGetCurrent, Sub_020DB37C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020DB344 08402de9
	bl       TaskGetCurrent           ; 020DB348 7c77feeb
	bl       Sub_020DB37C             ; 020DB34C 0a0000eb
	pop      {r3, pc}                 ; 020DB350 0880bde8


Sub_020DB354::
; General logic (not yet identified)
; arm at 0x020DB354, 0x28 bytes
; calls: TaskGetCurrent, UiObjSlotsResetOrFree, Sub_020C7EFC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020DB354 38402de9
	bl       TaskGetCurrent           ; 020DB358 7877feeb
	mov      r4, #1                   ; 020DB35C 0140a0e3
	mov      r5, r0                   ; 020DB360 0050a0e1
	mov      r1, r4                   ; 020DB364 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020DB368 f7adffeb
	mov      r0, r5                   ; 020DB36C 0500a0e1
	mov      r1, r4                   ; 020DB370 0410a0e1
	bl       Sub_020C7EFC             ; 020DB374 e0b2ffeb
	pop      {r3, r4, r5, pc}         ; 020DB378 3880bde8


Sub_020DB37C::
; General logic (not yet identified)
; arm at 0x020DB37C, 0x24C bytes
; calls: Thunk_0207A3C0, Thunk_0207A3F0, Thunk_020DC69C, Sub_020B8B0C, Sub_020C8314, Sub_0208C1D4, Sub_020DB5C8, Sub_020DB9FC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DB37C f84f2de9
	mov      sl, r0                   ; 020DB380 00a0a0e1
	ldr      r1, [sl, #0x8c]          ; 020DB384 8c109ae5
	mov      r5, #0                   ; 020DB388 0050a0e3
	ldr      r0, [r1, #0x1d4]         ; 020DB38C d40191e5
	mov      r6, r5                   ; 020DB390 0560a0e1
	tst      r0, #0x10000000          ; 020DB394 010210e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DB398 f88fbd18
	add      r0, r1, #0x100           ; 020DB39C 010c81e2
	add      r1, r1, #0x200           ; 020DB3A0 021c81e2
	ldrsh    r8, [r0, #0xea]          ; 020DB3A4 fa8ed0e1
	ldrsh    sb, [r1, #0x18]          ; 020DB3A8 f891d1e1
	bl       Thunk_0207A3C0           ; 020DB3AC 037cfeeb
	mov      r7, r0                   ; 020DB3B0 0070a0e1
	bl       Thunk_0207A3F0           ; 020DB3B4 0d7cfeeb
	mov      r4, r0                   ; 020DB3B8 0040a0e1
	mov      r0, r5                   ; 020DB3BC 0500a0e1
	bl       Thunk_020DC69C           ; 020DB3C0 b50400eb
	mov      r1, r0                   ; 020DB3C4 0010a0e1
	mov      r0, r5                   ; 020DB3C8 0500a0e1
	mov      fp, #3                   ; 020DB3CC 03b0a0e3
	mov      r2, fp                   ; 020DB3D0 0b20a0e1
	bl       Sub_020B8B0C             ; 020DB3D4 cc75ffeb
	mov      r0, r5                   ; 020DB3D8 0500a0e1
	bl       Thunk_020DC69C           ; 020DB3DC ae0400eb
	mov      r2, fp                   ; 020DB3E0 0b20a0e1
	mov      r1, r0                   ; 020DB3E4 0010a0e1
	mov      r0, #1                   ; 020DB3E8 0100a0e3
	bl       Sub_020B8B0C             ; 020DB3EC c675ffeb
	tst      r4, #0x40                ; 020DB3F0 400014e3
	bne      .loc_020DB400            ; 020DB3F4 0100001a
	cmp      r0, #0                   ; 020DB3F8 000050e3
	bne      .loc_020DB468            ; 020DB3FC 1900001a
.loc_020DB400:
	ldr      r1, [sl, #0x8c]          ; 020DB400 8c109ae5
	add      r1, r1, #0x200           ; 020DB404 021c81e2
	ldrsh    r2, [r1, #0x18]          ; 020DB408 f821d1e1
	sub      r2, r2, #1               ; 020DB40C 012042e2
	strh     r2, [r1, #0x18]          ; 020DB410 b821c1e1
	ldr      r1, [sl, #0x8c]          ; 020DB414 8c109ae5
	add      r1, r1, #0x200           ; 020DB418 021c81e2
	ldrsh    r2, [r1, #0x18]          ; 020DB41C f821d1e1
	cmp      r2, #0                   ; 020DB420 000052e3
	movlt    r2, #0                   ; 020DB424 0020a0b3
	movlt    r6, #1                   ; 020DB428 0160a0b3
	strhlt   r2, [r1, #0x18]          ; 020DB42C b821c1b1
	cmp      r6, #1                   ; 020DB430 010056e3
	bne      .loc_020DB4DC            ; 020DB434 2800001a
	ldr      r1, [sl, #0x8c]          ; 020DB438 8c109ae5
	add      r1, r1, #0x100           ; 020DB43C 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020DB440 fa2ed1e1
	sub      r2, r2, #1               ; 020DB444 012042e2
	strh     r2, [r1, #0xea]          ; 020DB448 ba2ec1e1
	ldr      r1, [sl, #0x8c]          ; 020DB44C 8c109ae5
	add      r1, r1, #0x100           ; 020DB450 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020DB454 fa2ed1e1
	cmp      r2, #0                   ; 020DB458 000052e3
	movle    r2, #0                   ; 020DB45C 0020a0d3
	strhle   r2, [r1, #0xea]          ; 020DB460 ba2ec1d1
	b        .loc_020DB4DC            ; 020DB464 1c0000ea
.loc_020DB468:
	tst      r4, #0x80                ; 020DB468 800014e3
	bne      .loc_020DB478            ; 020DB46C 0100001a
	cmp      r0, #1                   ; 020DB470 010050e3
	bne      .loc_020DB4DC            ; 020DB474 1800001a
.loc_020DB478:
	ldr      r1, [sl, #0x8c]          ; 020DB478 8c109ae5
	add      r1, r1, #0x200           ; 020DB47C 021c81e2
	ldrsh    r2, [r1, #0x18]          ; 020DB480 f821d1e1
	add      r2, r2, #1               ; 020DB484 012082e2
	strh     r2, [r1, #0x18]          ; 020DB488 b821c1e1
	ldr      r1, [sl, #0x8c]          ; 020DB48C 8c109ae5
	add      r1, r1, #0x200           ; 020DB490 021c81e2
	ldrsh    r2, [r1, #0x18]          ; 020DB494 f821d1e1
	cmp      r2, #2                   ; 020DB498 020052e3
	movgt    r2, #2                   ; 020DB49C 0220a0c3
	movgt    r6, #1                   ; 020DB4A0 0160a0c3
	strhgt   r2, [r1, #0x18]          ; 020DB4A4 b821c1c1
	cmp      r6, #1                   ; 020DB4A8 010056e3
	bne      .loc_020DB4DC            ; 020DB4AC 0a00001a
	ldr      r1, [sl, #0x8c]          ; 020DB4B0 8c109ae5
	add      r1, r1, #0x100           ; 020DB4B4 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020DB4B8 fa2ed1e1
	add      r2, r2, #1               ; 020DB4BC 012082e2
	strh     r2, [r1, #0xea]          ; 020DB4C0 ba2ec1e1
	ldr      r1, [sl, #0x8c]          ; 020DB4C4 8c109ae5
	add      r1, r1, #0x100           ; 020DB4C8 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020DB4CC fa2ed1e1
	cmp      r2, #7                   ; 020DB4D0 070052e3
	movge    r2, #7                   ; 020DB4D4 0720a0a3
	strhge   r2, [r1, #0xea]          ; 020DB4D8 ba2ec1a1
.loc_020DB4DC:
	tst      r7, #2                   ; 020DB4DC 020017e3
	bne      .loc_020DB4EC            ; 020DB4E0 0100001a
	cmp      r0, #2                   ; 020DB4E4 020050e3
	bne      .loc_020DB4F0            ; 020DB4E8 0000001a
.loc_020DB4EC:
	mov      r5, #1                   ; 020DB4EC 0150a0e3
.loc_020DB4F0:
	cmp      r5, #0                   ; 020DB4F0 000055e3
	beq      .loc_020DB524            ; 020DB4F4 0a00000a
	cmp      r5, #1                   ; 020DB4F8 010055e3
	bne      .loc_020DB524            ; 020DB4FC 0800001a
	bl       Sub_020C8314             ; 020DB500 83b3ffeb
	ldr      r1, [sl, #0x8c]          ; 020DB504 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020DB508 d40191e5
	tst      r0, #1                   ; 020DB50C 010010e3
	movne    r0, #0x67                ; 020DB510 6700a013
	moveq    r0, #0x31                ; 020DB514 3100a003
	str      r0, [r1, #0x1d8]         ; 020DB518 d80181e5
	mov      r0, #2                   ; 020DB51C 0200a0e3
	bl       Sub_0208C1D4             ; 020DB520 2bc3feeb
.loc_020DB524:
	ldr      r2, [sl, #0x8c]          ; 020DB524 8c209ae5
	add      r0, r2, #0x100           ; 020DB528 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020DB52C fa1ed0e1
	cmp      r8, r1                   ; 020DB530 010058e1
	addeq    r0, r2, #0x200           ; 020DB534 020c8202
	ldrsheq  r0, [r0, #0x18]          ; 020DB538 f801d001
	cmpeq    sb, r0                   ; 020DB53C 00005901
	bne      .loc_020DB550            ; 020DB540 0200001a
	ldr      r0, [r2, #0x1d4]         ; 020DB544 d40192e5
	tst      r0, #2                   ; 020DB548 020010e3
	beq      .loc_020DB5A8            ; 020DB54C 1500000a
.loc_020DB550:
	mov      r0, sl                   ; 020DB550 0a00a0e1
	bl       Sub_020DB5C8             ; 020DB554 1b0000eb
	ldr      r0, [sl, #0x8c]          ; 020DB558 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020DB55C d40190e5
	tst      r0, #2                   ; 020DB560 020010e3
	bne      .loc_020DB570            ; 020DB564 0100001a
	mov      r0, #0                   ; 020DB568 0000a0e3
	bl       Sub_0208C1D4             ; 020DB56C 18c3feeb
.loc_020DB570:
	ldr      r2, [sl, #0x8c]          ; 020DB570 8c209ae5
	mov      r0, sl                   ; 020DB574 0a00a0e1
	add      r1, r2, #0x200           ; 020DB578 021c82e2
	add      r2, r2, #0x100           ; 020DB57C 012c82e2
	ldrsh    r3, [r1, #0x18]          ; 020DB580 f831d1e1
	ldrsh    r1, [r2, #0xea]          ; 020DB584 fa1ed2e1
	add      r1, r3, r1               ; 020DB588 011083e0
	lsl      r1, r1, #0x10            ; 020DB58C 0118a0e1
	asr      r1, r1, #0x10            ; 020DB590 4118a0e1
	bl       Sub_020DB9FC             ; 020DB594 180100eb
	ldr      r1, [sl, #0x8c]          ; 020DB598 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020DB59C d40191e5
	bic      r0, r0, #2               ; 020DB5A0 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020DB5A4 d40181e5
.loc_020DB5A8:
	ldr      r0, [sl, #0x8c]          ; 020DB5A8 8c009ae5
	add      r0, r0, #0x200           ; 020DB5AC 020c80e2
	ldrsh    r1, [r0, #0x18]          ; 020DB5B0 f811d0e1
	cmp      sb, r1                   ; 020DB5B4 010059e1
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DB5B8 f88fbd08
	mov      r0, sl                   ; 020DB5BC 0a00a0e1
	bl       Sub_020DB680             ; 020DB5C0 2e0000eb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DB5C4 f88fbde8


Sub_020DB5C8::
; Leaf function (calls nothing)
; arm at 0x020DB5C8, 0x20 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020DB5C8 70402de9
	mov      r5, r1                   ; 020DB5CC 0150a0e1
	cmp      r5, #0                   ; 020DB5D0 000055e3
	movle    r5, #0                   ; 020DB5D4 0050a0d3
	cmp      r5, #7                   ; 020DB5D8 070055e3
	mov      r6, r0                   ; 020DB5DC 0060a0e1
	movge    r5, #7                   ; 020DB5E0 0750a0a3
	mov      r4, #0                   ; 020DB5E4 0040a0e3


Sub_020DB5E8::
; General logic (not yet identified)
; arm at 0x020DB5E8, 0x98 bytes
; calls: Sub_020DB70C, Sub_020DB5E8, ObjFlagsSet, ObjFlagsClear
; called from 1 known site(s)
	.arm
	add      r0, r5, r4               ; 020DB5E8 040085e0
	add      r0, r0, #1               ; 020DB5EC 010080e2
	lsl      r1, r0, #0x10            ; 020DB5F0 0018a0e1
	mov      r0, r6                   ; 020DB5F4 0600a0e1
	mov      r2, r4                   ; 020DB5F8 0420a0e1
	asr      r1, r1, #0x10            ; 020DB5FC 4118a0e1
	bl       Sub_020DB70C             ; 020DB600 410000eb
	add      r0, r4, #1               ; 020DB604 010084e2
	lsl      r0, r0, #0x10            ; 020DB608 0008a0e1
	asr      r4, r0, #0x10            ; 020DB60C 4048a0e1
	cmp      r4, #3                   ; 020DB610 030054e3
	blt      Sub_020DB5E8             ; 020DB614 f3ffffba
	ldr      r0, [r6, #0x8c]          ; 020DB618 8c0096e5
	mov      r4, #2                   ; 020DB61C 0240a0e3
	ldr      r0, [r0, #0x2c]          ; 020DB620 2c0090e5
	mov      r1, r4                   ; 020DB624 0410a0e1
	bl       ObjFlagsSet              ; 020DB628 95a6feeb
	ldr      r0, [r6, #0x8c]          ; 020DB62C 8c0096e5
	mov      r1, r4                   ; 020DB630 0410a0e1
	ldr      r0, [r0, #0x30]          ; 020DB634 300090e5
	bl       ObjFlagsSet              ; 020DB638 91a6feeb
	ldr      r1, [r6, #0x8c]          ; 020DB63C 8c1096e5
	add      r0, r1, #0x200           ; 020DB640 020c81e2
	ldrsh    r0, [r0, #0x18]          ; 020DB644 f801d0e1
	add      r0, r5, r0               ; 020DB648 000085e0
	lsl      r0, r0, #0x10            ; 020DB64C 0008a0e1
	asrs     r5, r0, #0x10            ; 020DB650 4058b0e1
	beq      .loc_020DB664            ; 020DB654 0200000a
	ldr      r0, [r1, #0x2c]          ; 020DB658 2c0091e5
	mov      r1, r4                   ; 020DB65C 0410a0e1
	bl       ObjFlagsClear            ; 020DB660 91a6feeb
.loc_020DB664:
	cmp      r5, #9                   ; 020DB664 090055e3
	popeq    {r4, r5, r6, pc}         ; 020DB668 7080bd08
	ldr      r0, [r6, #0x8c]          ; 020DB66C 8c0096e5
	mov      r1, #2                   ; 020DB670 0210a0e3
	ldr      r0, [r0, #0x30]          ; 020DB674 300090e5
	bl       ObjFlagsClear            ; 020DB678 8ba6feeb
	pop      {r4, r5, r6, pc}         ; 020DB67C 7080bde8


Sub_020DB680::
; Leaf function (calls nothing)
; arm at 0x020DB680, 0x20 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020DB680 f8432de9
	sub      sp, sp, #8               ; 020DB684 08d04de2
	mov      r7, #0                   ; 020DB688 0070a0e3
	mov      sb, r0                   ; 020DB68C 0090a0e1
	mov      r8, r1                   ; 020DB690 0180a0e1
	mov      r5, #1                   ; 020DB694 0150a0e3
	mov      r4, r7                   ; 020DB698 0740a0e1
	mov      r6, #2                   ; 020DB69C 0260a0e3


Sub_020DB6A0::
; General logic (not yet identified)
; arm at 0x020DB6A0, 0x6C bytes
; calls: Sub_020DC688, Sub_020B802C, Sub_020DB6A0
; called from 1 known site(s)
	.arm
	mov      r0, r6                   ; 020DB6A0 0600a0e1
	cmp      r7, r8                   ; 020DB6A4 080057e1
	moveq    r0, r5                   ; 020DB6A8 0500a001
	bl       Sub_020DC688             ; 020DB6AC f50300eb
	add      r1, r7, r7, lsl #2       ; 020DB6B0 071187e0
	add      r1, r1, #6               ; 020DB6B4 061081e2
	lsl      r1, r1, #0x10            ; 020DB6B8 0118a0e1
	str      r4, [sp]                 ; 020DB6BC 00408de5
	asr      r1, r1, #0x10            ; 020DB6C0 4118a0e1
	str      r1, [sp, #4]             ; 020DB6C4 04108de5
	ldr      r1, [sb, #0x20]          ; 020DB6C8 201099e5
	ldr      r2, [sb, #0x24]          ; 020DB6CC 242099e5
	ldr      r3, [sb, #0x28]          ; 020DB6D0 283099e5
	lsl      r1, r1, #0x10            ; 020DB6D4 0118a0e1
	lsl      r2, r2, #0x10            ; 020DB6D8 0228a0e1
	lsl      r3, r3, #0x10            ; 020DB6DC 0338a0e1
	asr      r1, r1, #0x10            ; 020DB6E0 4118a0e1
	asr      r2, r2, #0x10            ; 020DB6E4 4228a0e1
	asr      r3, r3, #0x10            ; 020DB6E8 4338a0e1
	bl       Sub_020B802C             ; 020DB6EC 4e72ffeb
	add      r0, r7, #1               ; 020DB6F0 010087e2
	lsl      r0, r0, #0x10            ; 020DB6F4 0008a0e1
	asr      r7, r0, #0x10            ; 020DB6F8 4078a0e1
	cmp      r7, #3                   ; 020DB6FC 030057e3
	blt      Sub_020DB6A0             ; 020DB700 e6ffffba
	add      sp, sp, #8               ; 020DB704 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020DB708 f883bde8


Sub_020DB70C::
; Uses multiply instructions
; arm at 0x020DB70C, 0x1D4 bytes
; calls: Sub_02084F00, Sub_020AE7F8, Sub_020C6BC8, ObjDestroy, Thunk_020DC678, Sub_020B806C, ObjFlagsSet
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DB70C f84f2de9
	sub      sp, sp, #0x30            ; 020DB710 30d04de2
	mov      r4, r0                   ; 020DB714 0040a0e1
	mov      r7, r2                   ; 020DB718 0270a0e1
	ldr      r2, [r4, #0x8c]          ; 020DB71C 8c2094e5
	add      r0, r7, #0xc             ; 020DB720 0c0087e2
	add      r0, r2, r0, lsl #2       ; 020DB724 000182e0
	ldr      r0, [r0, #0x28]          ; 020DB728 280090e5
	mov      r5, r1                   ; 020DB72C 0150a0e1
	mov      r8, #0                   ; 020DB730 0080a0e3
	bl       Sub_02084F00             ; 020DB734 f1a5feeb
	sub      r2, r5, #1               ; 020DB738 012045e2
	mov      r0, #0x12                ; 020DB73C 1200a0e3
	mul      r6, r2, r0               ; 020DB740 920006e0
	ldr      r1, [r4, #0x8c]          ; 020DB744 8c1094e5
	mov      r5, r8                   ; 020DB748 0850a0e1
	ldr      r2, [r1, #0x1c8]         ; 020DB74C c82191e5
	add      r1, r2, r6               ; 020DB750 061082e0
	ldrsh    r1, [r1, #2]             ; 020DB754 f210d1e1
	cmp      r1, #0                   ; 020DB758 000051e3
	subeq    r5, r0, #0x13            ; 020DB75C 13504002
	cmp      r5, #0                   ; 020DB760 000055e3
	mov      r0, #0                   ; 020DB764 0000a0e3
	bne      .loc_020DB774            ; 020DB768 0100001a
	ldrsh    r0, [r2, r6]             ; 020DB76C f60092e1
	bl       Sub_020AE7F8             ; 020DB770 204cffeb
.loc_020DB774:
	sub      r1, r8, #1               ; 020DB774 011048e2
	strh     r8, [sp, #0xc]           ; 020DB778 bc80cde1
	strh     r8, [sp, #0xe]           ; 020DB77C be80cde1
	strh     r1, [sp, #0x10]          ; 020DB780 b011cde1
	strh     r1, [sp, #0x12]          ; 020DB784 b211cde1
	cmp      r5, #0                   ; 020DB788 000055e3
	bne      .loc_020DB7D0            ; 020DB78C 0f00001a
	ldrsh    r8, [r0, #6]             ; 020DB790 f680d0e1
	ldr      fp, [pc, #0x25c]         ; 020DB794 5cb29fe5
	ldrsh    r1, [r0, #2]             ; 020DB798 f210d0e1
	lsr      sl, r8, #0x1f            ; 020DB79C a8afa0e1
	smull    r3, r2, fp, r8           ; 020DB7A0 9b38c2e0
	smull    sb, r3, fp, r8           ; 020DB7A4 9b98c3e0
	ldrsh    fp, [r0, #4]             ; 020DB7A8 f4b0d0e1
	add      r3, sl, r3, asr #2       ; 020DB7AC 43318ae0
	add      r2, sl, r2, asr #2       ; 020DB7B0 42218ae0
	mov      sb, #0xa                 ; 020DB7B4 0a90a0e3
	smull    r0, r2, sb, r2           ; 020DB7B8 9902c2e0
	sub      r2, r8, r0               ; 020DB7BC 002048e0
	strh     r3, [sp, #0xc]           ; 020DB7C0 bc30cde1
	strh     r2, [sp, #0xe]           ; 020DB7C4 be20cde1
	strh     r1, [sp, #0x10]          ; 020DB7C8 b011cde1
	strh     fp, [sp, #0x12]          ; 020DB7CC b2b1cde1
.loc_020DB7D0:
	add      r1, r7, #1               ; 020DB7D0 011087e2
	mov      r0, #0x28                ; 020DB7D4 2800a0e3
	mul      sb, r1, r0               ; 020DB7D8 910009e0
	lsl      sl, r7, #2               ; 020DB7DC 07a1a0e1
	lsl      r0, sb, #0x10            ; 020DB7E0 0908a0e1
	add      r1, sl, #0xf             ; 020DB7E4 0f108ae2
	mov      r3, #0x58                ; 020DB7E8 5830a0e3
	lsl      r1, r1, #0x10            ; 020DB7EC 0118a0e1
	ldrsh    r2, [sp, #0xc]           ; 020DB7F0 fc20dde1
	str      r3, [sp]                 ; 020DB7F4 00308de5
	asr      r3, r0, #0x10            ; 020DB7F8 4038a0e1
	mov      r0, r4                   ; 020DB7FC 0400a0e1
	str      r3, [sp, #4]             ; 020DB800 04308de5
	mov      r8, #0x10                ; 020DB804 1080a0e3
	asr      r1, r1, #0x10            ; 020DB808 4118a0e1
	mov      r3, #3                   ; 020DB80C 0330a0e3
	str      r8, [sp, #8]             ; 020DB810 08808de5
	bl       Sub_020C6BC8             ; 020DB814 ebacffeb
	lsl      r0, sb, #0x10            ; 020DB818 0908a0e1
	add      r1, sl, #0x12            ; 020DB81C 12108ae2
	mov      r3, #0x6f                ; 020DB820 6f30a0e3
	lsl      r1, r1, #0x10            ; 020DB824 0118a0e1
	ldrsh    r2, [sp, #0xe]           ; 020DB828 fe20dde1
	str      r3, [sp]                 ; 020DB82C 00308de5
	asr      r0, r0, #0x10            ; 020DB830 4008a0e1
	str      r0, [sp, #4]             ; 020DB834 04008de5
	mov      r0, r4                   ; 020DB838 0400a0e1
	asr      r1, r1, #0x10            ; 020DB83C 4118a0e1
	mov      r3, #1                   ; 020DB840 0130a0e3
	str      r8, [sp, #8]             ; 020DB844 08808de5
	bl       Sub_020C6BC8             ; 020DB848 deacffeb
	cmp      r5, #0                   ; 020DB84C 000055e3
	bne      .loc_020DB8B0            ; 020DB850 1600001a
	ldr      r0, [r4, #0x8c]          ; 020DB854 8c0094e5
	add      r5, r7, #3               ; 020DB858 035087e2
	ldr      r1, [r0, #0x1c8]         ; 020DB85C c81190e5
	add      r0, r0, r5, lsl #2       ; 020DB860 050180e0
	ldrsh    r1, [r1, r6]             ; 020DB864 f61091e1
	ldr      r0, [r0, #0x28]          ; 020DB868 280090e5
	add      r1, r1, #0x1a4           ; 020DB86C 691f81e2
	strh     r1, [sp, #0xc]           ; 020DB870 bc10cde1
	bl       ObjDestroy               ; 020DB874 4aa5feeb
	mov      r0, r5                   ; 020DB878 0500a0e1
	bl       Thunk_020DC678           ; 020DB87C 7d0300eb
	ldr      r1, [r4, #0x20]          ; 020DB880 201094e5
	ldr      r2, [r4, #0x30]          ; 020DB884 302094e5
	lsl      r1, r1, #0x10            ; 020DB888 0118a0e1
	lsl      r2, r2, #0x10            ; 020DB88C 0228a0e1
	ldrsh    r3, [sp, #0xc]           ; 020DB890 fc30dde1
	asr      r1, r1, #0x10            ; 020DB894 4118a0e1
	asr      r2, r2, #0x10            ; 020DB898 4228a0e1
	bl       Sub_020B806C             ; 020DB89C f271ffeb
	ldr      r1, [r4, #0x8c]          ; 020DB8A0 8c1094e5
	add      r1, r1, r5, lsl #2       ; 020DB8A4 051181e0
	str      r0, [r1, #0x28]          ; 020DB8A8 280081e5
	b        .loc_020DB8C8            ; 020DB8AC 050000ea
.loc_020DB8B0:
	ldr      r1, [r4, #0x8c]          ; 020DB8B0 8c1094e5
	add      r0, r7, #3               ; 020DB8B4 030087e2
	add      r0, r1, r0, lsl #2       ; 020DB8B8 000181e0
	ldr      r0, [r0, #0x28]          ; 020DB8BC 280090e5
	mov      r1, #2                   ; 020DB8C0 0210a0e3
	bl       ObjFlagsSet              ; 020DB8C4 eea5feeb
.loc_020DB8C8:
	mov      fp, #0                   ; 020DB8C8 00b0a0e3
	lsl      sl, r7, #1               ; 020DB8CC 87a0a0e1
	mov      sb, fp                   ; 020DB8D0 0b90a0e1
	mov      r8, #2                   ; 020DB8D4 0280a0e3
	add      r7, sp, #0xc             ; 020DB8D8 0c708de2
	mvn      r5, #0                   ; 020DB8DC 0050e0e3


Sub_020DB8E0::
; General logic (not yet identified)
; arm at 0x020DB8E0, 0x11C bytes
; calls: ObjFlagsSet, ObjFlagsClear, SpeciesGetInfo, Sub_020C6E30, Sub_02084F00, ObjDestroy, Thunk_020DC678, Sub_020B806C ...
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 020DB8E0 8c0094e5
	mov      r1, r8                   ; 020DB8E4 0810a0e1
	add      r0, r0, sl, lsl #2       ; 020DB8E8 0a0180e0
	add      r0, r0, sb, lsl #2       ; 020DB8EC 090180e0
	ldr      r0, [r0, #0x40]          ; 020DB8F0 400090e5
	bl       ObjFlagsSet              ; 020DB8F4 e2a5feeb
	ldr      r0, [r4, #0x8c]          ; 020DB8F8 8c0094e5
	mov      r1, r8                   ; 020DB8FC 0810a0e1
	add      r0, r0, sl, lsl #2       ; 020DB900 0a0180e0
	add      r0, r0, sb, lsl #2       ; 020DB904 090180e0
	ldr      r0, [r0, #0x94]          ; 020DB908 940090e5
	bl       ObjFlagsSet              ; 020DB90C dca5feeb
	add      r0, r7, sb, lsl #1       ; 020DB910 890087e0
	ldrsh    r6, [r0, #4]             ; 020DB914 f460d0e1
	cmp      r6, r5                   ; 020DB918 050056e1
	beq      .loc_020DB9DC            ; 020DB91C 2e00000a
	ldr      r0, [r4, #0x8c]          ; 020DB920 8c0094e5
	mov      r1, r8                   ; 020DB924 0810a0e1
	add      r0, r0, sl, lsl #2       ; 020DB928 0a0180e0
	add      r0, r0, sb, lsl #2       ; 020DB92C 090180e0
	ldr      r0, [r0, #0x40]          ; 020DB930 400090e5
	bl       ObjFlagsClear            ; 020DB934 dca5feeb
	ldr      r0, [r4, #0x8c]          ; 020DB938 8c0094e5
	mov      r1, r8                   ; 020DB93C 0810a0e1
	add      r0, r0, sl, lsl #2       ; 020DB940 0a0180e0
	add      r0, r0, sb, lsl #2       ; 020DB944 090180e0
	ldr      r0, [r0, #0x94]          ; 020DB948 940090e5
	bl       ObjFlagsClear            ; 020DB94C d6a5feeb
	mov      r0, r6                   ; 020DB950 0600a0e1
	bl       SpeciesGetInfo           ; 020DB954 9f43ffeb
	mov      r6, r0                   ; 020DB958 0060a0e1
	ldr      r1, [r6]                 ; 020DB95C 001096e5
	mov      r0, fp                   ; 020DB960 0b00a0e1
	ldrsb    r1, [r1, #3]             ; 020DB964 d310d1e1
	add      r2, sp, #0x14            ; 020DB968 14208de2
	bl       Sub_020C6E30             ; 020DB96C 2fadffeb
	ldr      r0, [r4, #0x8c]          ; 020DB970 8c0094e5
	ldrsh    r1, [sp, #0x14]          ; 020DB974 f411dde1
	add      r0, r0, sl, lsl #2       ; 020DB978 0a0180e0
	add      r0, r0, sb, lsl #2       ; 020DB97C 090180e0
	ldr      r0, [r0, #0x40]          ; 020DB980 400090e5
	bl       Sub_02084F00             ; 020DB984 5da5feeb
	ldr      r0, [r4, #0x8c]          ; 020DB988 8c0094e5
	add      r0, r0, sl, lsl #2       ; 020DB98C 0a0180e0
	add      r0, r0, sb, lsl #2       ; 020DB990 090180e0
	ldr      r0, [r0, #0x94]          ; 020DB994 940090e5
	bl       ObjDestroy               ; 020DB998 01a5feeb
	add      r0, sb, sl               ; 020DB99C 0a0089e0
	add      r0, r0, #0x1b            ; 020DB9A0 1b0080e2
	bl       Thunk_020DC678           ; 020DB9A4 330300eb
	ldr      r1, [r6, #4]             ; 020DB9A8 041096e5
	ldr      r2, [r4, #0x20]          ; 020DB9AC 202094e5
	ldrsh    r3, [r1]                 ; 020DB9B0 f030d1e1
	lsl      r1, r2, #0x10            ; 020DB9B4 0218a0e1
	ldr      r2, [r4, #0x30]          ; 020DB9B8 302094e5
	asr      r1, r1, #0x10            ; 020DB9BC 4118a0e1
	lsl      r2, r2, #0x10            ; 020DB9C0 0228a0e1
	asr      r2, r2, #0x10            ; 020DB9C4 4228a0e1
	bl       Sub_020B806C             ; 020DB9C8 a771ffeb
	ldr      r1, [r4, #0x8c]          ; 020DB9CC 8c1094e5
	add      r1, r1, sl, lsl #2       ; 020DB9D0 0a1181e0
	add      r1, r1, sb, lsl #2       ; 020DB9D4 091181e0
	str      r0, [r1, #0x94]          ; 020DB9D8 940081e5
.loc_020DB9DC:
	add      r0, sb, #1               ; 020DB9DC 010089e2
	lsl      r0, r0, #0x10            ; 020DB9E0 0008a0e1
	asr      sb, r0, #0x10            ; 020DB9E4 4098a0e1
	cmp      sb, #2                   ; 020DB9E8 020059e3
	blt      Sub_020DB8E0             ; 020DB9EC bbffffba
	add      sp, sp, #0x30            ; 020DB9F0 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DB9F4 f88fbde8
	.word    0x66666667          ; 020DB9F8


Sub_020DB9FC::
; Uses multiply instructions
; arm at 0x020DB9FC, 0x74 bytes
; calls: Sub_020BBA54
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020DB9FC 00402de9
	sub      sp, sp, #0x14            ; 020DBA00 14d04de2
	mov      ip, r0                   ; 020DBA04 00c0a0e1
	ldr      r2, [ip, #0x8c]          ; 020DBA08 8c209ce5
	mov      r0, #0x12                ; 020DBA0C 1200a0e3
	smulbb   r3, r1, r0               ; 020DBA10 810063e1
	ldr      r2, [r2, #0x1c8]         ; 020DBA14 c82192e5
	sub      lr, sp, #0xc             ; 020DBA18 0ce04de2
	add      r1, r2, r3               ; 020DBA1C 031082e0
	ldrsh    r1, [r1, #2]             ; 020DBA20 f210d1e1
	ldrsh    r3, [r2, r3]             ; 020DBA24 f33092e1
	mov      r2, #9                   ; 020DBA28 0920a0e3
	cmp      r1, #0                   ; 020DBA2C 000051e3
	subeq    r3, r0, #0x13            ; 020DBA30 13304002
	mov      r1, #1                   ; 020DBA34 0110a0e3
	add      r0, sp, #4               ; 020DBA38 04008de2
	str      r2, [sp, #4]             ; 020DBA3C 04208de5
	strh     r3, [sp, #0xc]           ; 020DBA40 bc30cde1
	strh     r1, [sp, #0xe]           ; 020DBA44 be10cde1
	ldm      r0, {r0, r1, r2, r3}     ; 020DBA48 0f0090e8
	stm      lr, {r0, r1, r2, r3}     ; 020DBA4C 0f008ee8
	ldr      r0, [ip, #0x1c]          ; 020DBA50 1c009ce5
	ldm      lr, {r1, r2, r3}         ; 020DBA54 0e009ee8
	rsb      r0, r0, #1               ; 020DBA58 010060e2
	lsl      r0, r0, #0x10            ; 020DBA5C 0008a0e1
	asr      r0, r0, #0x10            ; 020DBA60 4008a0e1
	bl       Sub_020BBA54             ; 020DBA64 fa7fffeb
	add      sp, sp, #0x14            ; 020DBA68 14d08de2
	ldm      sp!, {pc}                ; 020DBA6C 0080bde8


Sub_020DBA70::
; General logic (not yet identified)
; arm at 0x020DBA70, 0xC4 bytes
; calls: Sub_020DC6AC, Sub_020C7E50, Sub_020DC708, Sub_020B802C, ResourceRefAcquire, Thunk_020DC6F8, Sub_020B8320
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DBA70 f84f2de9
	sub      sp, sp, #8               ; 020DBA74 08d04de2
	mov      r4, #0                   ; 020DBA78 0040a0e3
	mov      r5, r0                   ; 020DBA7C 0050a0e1
	mov      r0, r4                   ; 020DBA80 0400a0e1
	bl       Sub_020DC6AC             ; 020DBA84 080300eb
	mov      r6, #1                   ; 020DBA88 0160a0e3
	mov      r1, r0                   ; 020DBA8C 0010a0e1
	mov      r0, r5                   ; 020DBA90 0500a0e1
	mov      r2, r6                   ; 020DBA94 0620a0e1
	bl       Sub_020C7E50             ; 020DBA98 ecb0ffeb
	mov      r0, r4                   ; 020DBA9C 0400a0e1
	bl       Sub_020DC708             ; 020DBAA0 180300eb
	sub      r1, r6, #2               ; 020DBAA4 021046e2
	str      r1, [sp]                 ; 020DBAA8 00108de5
	str      r1, [sp, #4]             ; 020DBAAC 04108de5
	ldr      r1, [r5, #0x20]          ; 020DBAB0 201095e5
	ldr      r2, [r5, #0x24]          ; 020DBAB4 242095e5
	lsl      r1, r1, #0x10            ; 020DBAB8 0118a0e1
	asr      r1, r1, #0x10            ; 020DBABC 4118a0e1
	lsl      r2, r2, #0x10            ; 020DBAC0 0228a0e1
	asr      r2, r2, #0x10            ; 020DBAC4 4228a0e1
	ldr      r3, [r5, #0x28]          ; 020DBAC8 283095e5
	lsl      r3, r3, #0x10            ; 020DBACC 0338a0e1
	asr      r3, r3, #0x10            ; 020DBAD0 4338a0e1
	bl       Sub_020B802C             ; 020DBAD4 5471ffeb
	mov      r0, r4                   ; 020DBAD8 0400a0e1
	bl       ResourceRefAcquire       ; 020DBADC 92b4feeb
	mov      r0, #3                   ; 020DBAE0 0300a0e3
	bl       ResourceRefAcquire       ; 020DBAE4 90b4feeb
	mov      r0, r4                   ; 020DBAE8 0400a0e1
	bl       Thunk_020DC6F8           ; 020DBAEC 010300eb
	ldr      r2, [r5, #0x28]          ; 020DBAF0 282095e5
	mov      r1, r0                   ; 020DBAF4 0010a0e1
	lsl      r0, r2, #0x10            ; 020DBAF8 0208a0e1
	asr      r0, r0, #0x10            ; 020DBAFC 4008a0e1
	str      r0, [sp]                 ; 020DBB00 00008de5
	ldr      r0, [r5, #0x24]          ; 020DBB04 240095e5
	ldr      r6, [r5, #0x8c]          ; 020DBB08 8c6095e5
	ldr      r2, [r5, #0x20]          ; 020DBB0C 202095e5
	sub      r0, r0, #1               ; 020DBB10 010040e2
	lsl      r2, r2, #0x10            ; 020DBB14 0228a0e1
	lsl      r3, r0, #0x10            ; 020DBB18 0038a0e1
	ldr      r0, [r6, r4, lsl #2]     ; 020DBB1C 040196e7
	asr      r2, r2, #0x10            ; 020DBB20 4228a0e1
	asr      r3, r3, #0x10            ; 020DBB24 4338a0e1
	bl       Sub_020B8320             ; 020DBB28 fc71ffeb
	ldr      r0, [r5, #0x8c]          ; 020DBB2C 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020DBB30 040190e7


Sub_020DBB34::
; General logic (not yet identified)
; thumb at 0x020DBB34, 0xCC bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r2, r5, r6, r7, lr} ; 020DBB34 e5b5
	.hword   0xEBFE              ; 020DBB36
	.word    0xE2840001          ; 020DBB38
	.word    0xE1A00800          ; 020DBB3C
	.word    0xE1A04840          ; 020DBB40
	.word    0xE3540006          ; 020DBB44
	.word    0xBAFFFFE6          ; 020DBB48
	.word    0xE3A06003          ; 020DBB4C
	.word    0xE1A00005          ; 020DBB50
	.word    0xE1A01006          ; 020DBB54
	.word    0xE3A02007          ; 020DBB58
	.word    0xEBFFB21D          ; 020DBB5C
	.word    0xE3A04000          ; 020DBB60
	.word    0xE1A00005          ; 020DBB64
	.word    0xE1A01004          ; 020DBB68
	.word    0xEBFFABF6          ; 020DBB6C
	.word    0xE1A00004          ; 020DBB70
	.word    0xEB0002D1          ; 020DBB74
	.word    0xE1A01000          ; 020DBB78
	.word    0xE1A00005          ; 020DBB7C
	.word    0xE1A02006          ; 020DBB80
	.word    0xEBFFAC65          ; 020DBB84
	.word    0xE1A00005          ; 020DBB88
	.word    0xE3A01001          ; 020DBB8C
	.word    0xEBFFB151          ; 020DBB90
	.word    0xE3A07001          ; 020DBB94
	.word    0xE3E06000          ; 020DBB98
	.word    0xE1A0B004          ; 020DBB9C
	.word    0xE1A08104          ; 020DBBA0
	.word    0xE1A00008          ; 020DBBA4
	.word    0xEB0002CD          ; 020DBBA8
	.word    0xE1A0A000          ; 020DBBAC
	.word    0xE2880001          ; 020DBBB0
	.word    0xEB0002CA          ; 020DBBB4
	.word    0xE1A09000          ; 020DBBB8
	.word    0xE2880002          ; 020DBBBC
	.word    0xEB0002C7          ; 020DBBC0
	.word    0xE1A08000          ; 020DBBC4
	.word    0xE1A00084          ; 020DBBC8
	.word    0xEB0002BF          ; 020DBBCC
	.word    0xE1A02000          ; 020DBBD0
	.word    0xE1A00005          ; 020DBBD4
	.word    0xE1A01007          ; 020DBBD8
	.word    0xEBFFB158          ; 020DBBDC
	.word    0xE1A01009          ; 020DBBE0
	.word    0xE1A02008          ; 020DBBE4
	.word    0xE595808C          ; 020DBBE8
	.word    0xE1A0300B          ; 020DBBEC
	.word    0xE798810A          ; 020DBBF0
	.word    0xE58D6000          ; 020DBBF4
	.word    0xE58D0004          ; 020DBBF8
	.word    0xE1A00008          ; 020DBBFC


Sub_020DBC00::
; General logic (not yet identified)
; thumb at 0x020DBC00, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r2, r3, r4, r7, lr} ; 020DBC00 9db5
	.hword   0xEBFE              ; 020DBC02
	.word    0xE1A00008          ; 020DBC04


Sub_020DBC08::
; General logic (not yet identified)
; thumb at 0x020DBC08, 0x30 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r2, r5, r7, lr}     ; 020DBC08 a5b5
	.hword   0xEBFE              ; 020DBC0A
	.word    0xE2840001          ; 020DBC0C
	.word    0xE1A00800          ; 020DBC10
	.word    0xE1A04840          ; 020DBC14
	.word    0xE3540005          ; 020DBC18
	.word    0xBAFFFFDF          ; 020DBC1C
	.word    0xEBFF5F35          ; 020DBC20
	.word    0xE1A00005          ; 020DBC24
	.word    0xEB00001E          ; 020DBC28
	.word    0xE28DD008          ; 020DBC2C
	.word    0xE8BD8FF8          ; 020DBC30
	.word    0xE12FFF1E          ; 020DBC34


Sub_020DBC38::
; General logic (not yet identified)
; arm at 0x020DBC38, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020DBC38 38402de9
	bl       TaskGetCurrent           ; 020DBC3C 3f75feeb
	mov      r5, r0                   ; 020DBC40 0050a0e1
	mov      r4, #0                   ; 020DBC44 0040a0e3


Sub_020DBC48::
; General logic (not yet identified)
; arm at 0x020DBC48, 0x60 bytes
; calls: Sub_020B8308, Sub_020DBC48, ResourceRefRelease, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree, Sub_020B3940
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020DBC48 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020DBC4C 040190e7
	bl       Sub_020B8308             ; 020DBC50 ac71ffeb
	add      r0, r4, #1               ; 020DBC54 010084e2
	lsl      r0, r0, #0x10            ; 020DBC58 0008a0e1
	asr      r4, r0, #0x10            ; 020DBC5C 4048a0e1
	cmp      r4, #6                   ; 020DBC60 060054e3
	blt      Sub_020DBC48             ; 020DBC64 f7ffffba
	mov      r0, #0                   ; 020DBC68 0000a0e3
	bl       ResourceRefRelease       ; 020DBC6C 4cb4feeb
	mov      r0, #3                   ; 020DBC70 0300a0e3
	bl       ResourceRefRelease       ; 020DBC74 4ab4feeb
	mov      r4, #1                   ; 020DBC78 0140a0e3
	mov      r0, r5                   ; 020DBC7C 0500a0e1
	mov      r1, r4                   ; 020DBC80 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020DBC84 b0abffeb
	mov      r0, r5                   ; 020DBC88 0500a0e1
	mov      r1, r4                   ; 020DBC8C 0410a0e1
	bl       Sub_020C7EFC             ; 020DBC90 99b0ffeb
	mov      r0, r5                   ; 020DBC94 0500a0e1
	mov      r1, r4                   ; 020DBC98 0410a0e1
	bl       UiMsgSlotFree            ; 020DBC9C 22b1ffeb
	bl       Sub_020B3940             ; 020DBCA0 265fffeb
	pop      {r3, r4, r5, pc}         ; 020DBCA4 3880bde8


Sub_020DBCA8::
; General logic (not yet identified)
; arm at 0x020DBCA8, 0x38 bytes
; calls: GetPlayerNamePtr
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020DBCA8 70402de9
	sub      sp, sp, #8               ; 020DBCAC 08d04de2
	mov      r5, r0                   ; 020DBCB0 0050a0e1
	bl       GetPlayerNamePtr         ; 020DBCB4 7747ffeb
	ldr      r1, [r5, #0x8c]          ; 020DBCB8 8c1095e5
	mov      r4, #0                   ; 020DBCBC 0040a0e3
	ldr      r6, [r1, #0x10]          ; 020DBCC0 106091e5
	mvn      r1, #0                   ; 020DBCC4 0010e0e3
	str      r1, [sp]                 ; 020DBCC8 00108de5
	str      r0, [sp, #4]             ; 020DBCCC 04008de5
	mov      r0, r6                   ; 020DBCD0 0600a0e1
	mov      r1, r4                   ; 020DBCD4 0410a0e1
	mov      r2, r4                   ; 020DBCD8 0420a0e1
	mov      r3, r4                   ; 020DBCDC 0430a0e1


Sub_020DBCE0::
; General logic (not yet identified)
; thumb at 0x020DBCE0, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r2, r5, r6, lr}     ; 020DBCE0 65b5
	.hword   0xEBFE              ; 020DBCE2
	.word    0xE1A00006          ; 020DBCE4


Sub_020DBCE8::
; General logic (not yet identified)
; thumb at 0x020DBCE8, 0x54 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r2, r3, r5, r6, lr} ; 020DBCE8 6db5
	.hword   0xEBFE              ; 020DBCEA
	.word    0xEBFF477B          ; 020DBCEC
	.word    0xE3500000          ; 020DBCF0
	.word    0x03A04001          ; 020DBCF4
	.word    0xE2840009          ; 020DBCF8
	.word    0xE1A00080          ; 020DBCFC
	.word    0xEB000272          ; 020DBD00
	.word    0xE3A06001          ; 020DBD04
	.word    0xE1A02000          ; 020DBD08
	.word    0xE1A00005          ; 020DBD0C
	.word    0xE1A01006          ; 020DBD10
	.word    0xEBFFB10A          ; 020DBD14
	.word    0xE595208C          ; 020DBD18
	.word    0xE2463002          ; 020DBD1C
	.word    0xE5926014          ; 020DBD20
	.word    0xE3A01000          ; 020DBD24
	.word    0xE58D3000          ; 020DBD28
	.word    0xE58D0004          ; 020DBD2C
	.word    0xE1A02001          ; 020DBD30
	.word    0xE1A00006          ; 020DBD34
	.word    0xE1A03001          ; 020DBD38


Sub_020DBD3C::
; General logic (not yet identified)
; thumb at 0x020DBD3C, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r1, r2, r3, r6, lr}     ; 020DBD3C 4eb5
	.hword   0xEBFE              ; 020DBD3E
	.word    0xE1A00006          ; 020DBD40


Sub_020DBD44::
; General logic (not yet identified)
; thumb at 0x020DBD44, 0x64 bytes
; called from 0 known site(s)
	.thumb
	push     {r1, r2, r4, r6, lr}     ; 020DBD44 56b5
	.hword   0xEBFE              ; 020DBD46
	.word    0xE3540000          ; 020DBD48
	.word    0xE595008C          ; 020DBD4C
	.word    0xE3A01002          ; 020DBD50
	.word    0x1A000001          ; 020DBD54
	.word    0xE590002C          ; 020DBD58
	.word    0xEA000000          ; 020DBD5C
	.word    0xE5900030          ; 020DBD60
	.word    0xEBFEA4D0          ; 020DBD64
	.word    0xEBFF46F0          ; 020DBD68
	.word    0xE1A00800          ; 020DBD6C
	.word    0xE1A00840          ; 020DBD70
	.word    0xEBFFB0F9          ; 020DBD74
	.word    0xE3E04000          ; 020DBD78
	.word    0xE1500004          ; 020DBD7C
	.word    0x0A00000B          ; 020DBD80
	.word    0xEB00A9BA          ; 020DBD84
	.word    0xE595208C          ; 020DBD88
	.word    0xE3A01000          ; 020DBD8C
	.word    0xE5926004          ; 020DBD90
	.word    0xE1A03001          ; 020DBD94
	.word    0xE58D4000          ; 020DBD98
	.word    0xE58D0004          ; 020DBD9C
	.word    0xE1A00006          ; 020DBDA0
	.word    0xE3A02004          ; 020DBDA4


Sub_020DBDA8::
; General logic (not yet identified)
; thumb at 0x020DBDA8, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r1, r4, r5, lr}     ; 020DBDA8 33b5
	.hword   0xEBFE              ; 020DBDAA
	.word    0xE1A00006          ; 020DBDAC


Sub_020DBDB0::
; General logic (not yet identified)
; thumb at 0x020DBDB0, 0x30 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r1, r3, r4, r5, lr} ; 020DBDB0 3bb5
	.hword   0xEBFE              ; 020DBDB2
	.word    0xEBFF5EBE          ; 020DBDB4
	.word    0xE595108C          ; 020DBDB8
	.word    0xE3A04000          ; 020DBDBC
	.word    0xE5916004          ; 020DBDC0
	.word    0xE3E01000          ; 020DBDC4
	.word    0xE58D1000          ; 020DBDC8
	.word    0xE58D0004          ; 020DBDCC
	.word    0xE1A00006          ; 020DBDD0
	.word    0xE1A01004          ; 020DBDD4
	.word    0xE1A03004          ; 020DBDD8
	.word    0xE3A02044          ; 020DBDDC


Sub_020DBDE0::
; General logic (not yet identified)
; thumb at 0x020DBDE0, 0x8 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r2, r5, lr}         ; 020DBDE0 25b5
	.hword   0xEBFE              ; 020DBDE2
	.word    0xE1A00006          ; 020DBDE4


Sub_020DBDE8::
; General logic (not yet identified)
; thumb at 0x020DBDE8, 0x28 bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r2, r3, r5, lr}     ; 020DBDE8 2db5
	.hword   0xEBFE              ; 020DBDEA
	.word    0xEBFF46A4          ; 020DBDEC
	.word    0xE595308C          ; 020DBDF0
	.word    0xE1A02004          ; 020DBDF4
	.word    0xE1A01000          ; 020DBDF8
	.word    0xE5930004          ; 020DBDFC
	.word    0xE3A03024          ; 020DBE00
	.word    0xEBFF71C9          ; 020DBE04
	.word    0xE28DD008          ; 020DBE08
	.word    0xE8BD8070          ; 020DBE0C


Sub_020DBE10::
; General logic (not yet identified)
; arm at 0x020DBE10, 0xE4 bytes
; calls: Sub_020DC3CC, Sub_020DC6AC, Sub_020C7E50, Sub_020DC708, Sub_020B802C, ResourceRefAcquire
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020DBE10 f84f2de9
	sub      sp, sp, #8               ; 020DBE14 08d04de2
	mov      r5, r0                   ; 020DBE18 0050a0e1
	ldr      r2, [r5, #0x8c]          ; 020DBE1C 8c2095e5
	ldr      r1, [r2, #0x1d4]         ; 020DBE20 d41192e5
	orr      r1, r1, #2               ; 020DBE24 021081e3
	str      r1, [r2, #0x1d4]         ; 020DBE28 d41182e5
	ldr      r2, [r5, #0x4c]          ; 020DBE2C 4c2095e5
	ldr      r1, [r5, #0x8c]          ; 020DBE30 8c1095e5
	ldrsh    r2, [r2]                 ; 020DBE34 f020d2e1
	add      r1, r1, #0x100           ; 020DBE38 011c81e2
	strh     r2, [r1, #0xea]          ; 020DBE3C ba2ec1e1
	bl       Sub_020DC3CC             ; 020DBE40 610100eb
	mov      r0, #0                   ; 020DBE44 0000a0e3
	bl       Sub_020DC6AC             ; 020DBE48 170200eb
	mov      r4, #1                   ; 020DBE4C 0140a0e3
	mov      r1, r0                   ; 020DBE50 0010a0e1
	mov      r0, r5                   ; 020DBE54 0500a0e1
	mov      r2, r4                   ; 020DBE58 0420a0e1
	bl       Sub_020C7E50             ; 020DBE5C fbafffeb
	mov      r0, r4                   ; 020DBE60 0400a0e1
	bl       Sub_020DC708             ; 020DBE64 270200eb
	sub      r1, r4, #2               ; 020DBE68 021044e2
	str      r1, [sp]                 ; 020DBE6C 00108de5
	str      r1, [sp, #4]             ; 020DBE70 04108de5
	ldr      r1, [r5, #0x20]          ; 020DBE74 201095e5
	ldr      r2, [r5, #0x24]          ; 020DBE78 242095e5
	ldr      r3, [r5, #0x28]          ; 020DBE7C 283095e5
	lsl      r1, r1, #0x10            ; 020DBE80 0118a0e1
	lsl      r2, r2, #0x10            ; 020DBE84 0228a0e1
	lsl      r3, r3, #0x10            ; 020DBE88 0338a0e1
	asr      r1, r1, #0x10            ; 020DBE8C 4118a0e1
	asr      r2, r2, #0x10            ; 020DBE90 4228a0e1
	asr      r3, r3, #0x10            ; 020DBE94 4338a0e1
	bl       Sub_020B802C             ; 020DBE98 6370ffeb
	ldr      r1, [r5, #0x8c]          ; 020DBE9C 8c1095e5
	mov      r0, #2                   ; 020DBEA0 0200a0e3
	ldr      r1, [r1, #0x1d4]         ; 020DBEA4 d41191e5
	tst      r1, #4                   ; 020DBEA8 040011e3
	movne    r0, #3                   ; 020DBEAC 0300a013
	bl       Sub_020DC708             ; 020DBEB0 140200eb
	mvn      r1, #0                   ; 020DBEB4 0010e0e3
	str      r1, [sp]                 ; 020DBEB8 00108de5
	str      r1, [sp, #4]             ; 020DBEBC 04108de5
	ldr      r1, [r5, #0x20]          ; 020DBEC0 201095e5
	ldr      r2, [r5, #0x24]          ; 020DBEC4 242095e5
	ldr      r3, [r5, #0x28]          ; 020DBEC8 283095e5
	lsl      r1, r1, #0x10            ; 020DBECC 0118a0e1
	lsl      r2, r2, #0x10            ; 020DBED0 0228a0e1
	lsl      r3, r3, #0x10            ; 020DBED4 0338a0e1
	asr      r1, r1, #0x10            ; 020DBED8 4118a0e1
	asr      r2, r2, #0x10            ; 020DBEDC 4228a0e1
	asr      r3, r3, #0x10            ; 020DBEE0 4338a0e1
	bl       Sub_020B802C             ; 020DBEE4 5070ffeb
	mov      r4, #0                   ; 020DBEE8 0040a0e3
	mov      r0, r4                   ; 020DBEEC 0400a0e1
	bl       ResourceRefAcquire       ; 020DBEF0 8db3feeb


Sub_020DBEF4::
; General logic (not yet identified)
; arm at 0x020DBEF4, 0xA0 bytes
; calls: Thunk_020DC6F8, Sub_020B8320, Sub_020892D0, Sub_020DBEF4, UiObjSlotsResetOrFree, Thunk_020DC6C0, Sub_020C6D20, UiMsgSlotLoad
; called from 1 known site(s)
	.arm
	add      r0, r4, #6               ; 020DBEF4 060084e2
	bl       Thunk_020DC6F8           ; 020DBEF8 fe0100eb
	ldr      r2, [r5, #0x28]          ; 020DBEFC 282095e5
	mov      r1, r0                   ; 020DBF00 0010a0e1
	lsl      r0, r2, #0x10            ; 020DBF04 0208a0e1
	asr      r0, r0, #0x10            ; 020DBF08 4008a0e1
	str      r0, [sp]                 ; 020DBF0C 00008de5
	ldr      r0, [r5, #0x24]          ; 020DBF10 240095e5
	ldr      r6, [r5, #0x8c]          ; 020DBF14 8c6095e5
	ldr      r2, [r5, #0x20]          ; 020DBF18 202095e5
	sub      r0, r0, #1               ; 020DBF1C 010040e2
	lsl      r2, r2, #0x10            ; 020DBF20 0228a0e1
	lsl      r3, r0, #0x10            ; 020DBF24 0038a0e1
	ldr      r0, [r6, r4, lsl #2]     ; 020DBF28 040196e7
	asr      r2, r2, #0x10            ; 020DBF2C 4228a0e1
	asr      r3, r3, #0x10            ; 020DBF30 4338a0e1
	bl       Sub_020B8320             ; 020DBF34 f970ffeb
	ldr      r0, [r5, #0x8c]          ; 020DBF38 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020DBF3C 040190e7
	bl       Sub_020892D0             ; 020DBF40 e2b4feeb
	add      r0, r4, #1               ; 020DBF44 010084e2
	lsl      r0, r0, #0x10            ; 020DBF48 0008a0e1
	asr      r4, r0, #0x10            ; 020DBF4C 4048a0e1
	cmp      r4, #2                   ; 020DBF50 020054e3
	blt      Sub_020DBEF4             ; 020DBF54 e6ffffba
	mov      r4, #0                   ; 020DBF58 0040a0e3
	mov      r0, r5                   ; 020DBF5C 0500a0e1
	mov      r1, r4                   ; 020DBF60 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020DBF64 f8aaffeb
	mov      r0, #3                   ; 020DBF68 0300a0e3
	bl       Thunk_020DC6C0           ; 020DBF6C d30100eb
	mov      r1, r0                   ; 020DBF70 0010a0e1
	mov      r0, r5                   ; 020DBF74 0500a0e1
	mov      r2, #2                   ; 020DBF78 0220a0e3
	bl       Sub_020C6D20             ; 020DBF7C 67abffeb
	mov      r0, r5                   ; 020DBF80 0500a0e1
	mov      r1, #1                   ; 020DBF84 0110a0e3
	bl       UiMsgSlotLoad            ; 020DBF88 53b0ffeb
	mov      fp, #1                   ; 020DBF8C 01b0a0e3
	mvn      r6, #0                   ; 020DBF90 0060e0e3


Sub_020DBF94::
; General logic (not yet identified)
; arm at 0x020DBF94, 0xD0 bytes
; calls: Sub_020DC6E4, Sub_020DC6D0, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020DBF94
; called from 1 known site(s)
	.arm
	add      sl, r4, #5               ; 020DBF94 05a084e2
	lsl      r7, sl, #2               ; 020DBF98 0a71a0e1
	mov      r0, r7                   ; 020DBF9C 0700a0e1
	bl       Sub_020DC6E4             ; 020DBFA0 cf0100eb
	mov      sb, r0                   ; 020DBFA4 0090a0e1
	add      r0, r7, #1               ; 020DBFA8 010087e2
	bl       Sub_020DC6E4             ; 020DBFAC cc0100eb
	mov      r8, r0                   ; 020DBFB0 0080a0e1
	add      r0, r7, #2               ; 020DBFB4 020087e2
	bl       Sub_020DC6E4             ; 020DBFB8 c90100eb
	mov      r7, r0                   ; 020DBFBC 0070a0e1
	lsl      r0, sl, #1               ; 020DBFC0 8a00a0e1
	bl       Sub_020DC6D0             ; 020DBFC4 c10100eb
	mov      r2, r0                   ; 020DBFC8 0020a0e1
	mov      r0, r5                   ; 020DBFCC 0500a0e1
	mov      r1, fp                   ; 020DBFD0 0b10a0e1
	bl       UiMsgSlotGetString       ; 020DBFD4 5ab0ffeb
	mov      r2, r7                   ; 020DBFD8 0720a0e1
	ldr      r7, [r5, #0x8c]          ; 020DBFDC 8c7095e5
	mov      r1, r8                   ; 020DBFE0 0810a0e1
	ldr      r7, [r7, sb, lsl #2]     ; 020DBFE4 097197e7
	mov      r3, #0                   ; 020DBFE8 0030a0e3
	str      r6, [sp]                 ; 020DBFEC 00608de5
	str      r0, [sp, #4]             ; 020DBFF0 04008de5
	mov      r0, r7                   ; 020DBFF4 0700a0e1
	bl       Sub_0208927C             ; 020DBFF8 9fb4feeb
	mov      r0, r7                   ; 020DBFFC 0700a0e1
	bl       Sub_020892A4             ; 020DC000 a7b4feeb
	add      r0, r4, #1               ; 020DC004 010084e2
	lsl      r0, r0, #0x10            ; 020DC008 0008a0e1
	asr      r4, r0, #0x10            ; 020DC00C 4048a0e1
	cmp      r4, #4                   ; 020DC010 040054e3
	blt      Sub_020DBF94             ; 020DC014 deffffba
	mov      r0, #0x16                ; 020DC018 1600a0e3
	bl       Sub_020DC6D0             ; 020DC01C ab0100eb
	mov      r2, r0                   ; 020DC020 0020a0e1
	mov      r0, r5                   ; 020DC024 0500a0e1
	mov      r1, fp                   ; 020DC028 0b10a0e1
	bl       UiMsgSlotGetString       ; 020DC02C 44b0ffeb
	ldr      r2, [r5, #0x8c]          ; 020DC030 8c2095e5
	mov      r1, #0                   ; 020DC034 0010a0e3
	ldr      r4, [r2, #4]             ; 020DC038 044092e5
	mov      r3, r1                   ; 020DC03C 0130a0e1
	str      r6, [sp]                 ; 020DC040 00608de5
	str      r0, [sp, #4]             ; 020DC044 04008de5
	mov      r0, r4                   ; 020DC048 0400a0e1
	mov      r2, #0x18                ; 020DC04C 1820a0e3
	bl       Sub_0208927C             ; 020DC050 89b4feeb
	mov      r0, r4                   ; 020DC054 0400a0e1
	bl       Sub_020892A4             ; 020DC058 91b4feeb
	add      sp, sp, #8               ; 020DC05C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020DC060 f88fbde8


Sub_020DC064::
; General logic (not yet identified)
; arm at 0x020DC064, 0x10 bytes
; calls: TaskGetCurrent, Sub_020DC0D8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020DC064 08402de9
	bl       TaskGetCurrent           ; 020DC068 3474feeb
	bl       Sub_020DC0D8             ; 020DC06C 190000eb
	pop      {r3, pc}                 ; 020DC070 0880bde8


Sub_020DC074::
; General logic (not yet identified)
; arm at 0x020DC074, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020DC074 38402de9
	bl       TaskGetCurrent           ; 020DC078 3074feeb
	mov      r5, r0                   ; 020DC07C 0050a0e1
	mov      r4, #0                   ; 020DC080 0040a0e3


Sub_020DC084::
; General logic (not yet identified)
; arm at 0x020DC084, 0x54 bytes
; calls: Sub_020B8308, Sub_020DC084, ResourceRefRelease, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 020DC084 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020DC088 040190e7
	bl       Sub_020B8308             ; 020DC08C 9d70ffeb
	add      r0, r4, #1               ; 020DC090 010084e2
	lsl      r0, r0, #0x10            ; 020DC094 0008a0e1
	asr      r4, r0, #0x10            ; 020DC098 4048a0e1
	cmp      r4, #2                   ; 020DC09C 020054e3
	blt      Sub_020DC084             ; 020DC0A0 f7ffffba
	mov      r0, #0                   ; 020DC0A4 0000a0e3
	bl       ResourceRefRelease       ; 020DC0A8 3db3feeb
	mov      r4, #1                   ; 020DC0AC 0140a0e3
	mov      r0, r5                   ; 020DC0B0 0500a0e1
	mov      r1, r4                   ; 020DC0B4 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020DC0B8 a3aaffeb
	mov      r0, r5                   ; 020DC0BC 0500a0e1
	mov      r1, r4                   ; 020DC0C0 0410a0e1
	bl       Sub_020C7EFC             ; 020DC0C4 8cafffeb
	mov      r0, r5                   ; 020DC0C8 0500a0e1
	mov      r1, r4                   ; 020DC0CC 0410a0e1
	bl       UiMsgSlotFree            ; 020DC0D0 15b0ffeb
	pop      {r3, r4, r5, pc}         ; 020DC0D4 3880bde8


Sub_020DC0D8::
; General logic (not yet identified)
; arm at 0x020DC0D8, 0x10C bytes
; calls: Thunk_0207A3C0, Thunk_0207A3F0, Thunk_020DC71C, Sub_020B8B0C, Sub_020DC1E4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020DC0D8 f8432de9
	mov      r8, r0                   ; 020DC0DC 0080a0e1
	ldr      r1, [r8, #0x8c]          ; 020DC0E0 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020DC0E4 d40191e5
	tst      r0, #0x10000000          ; 020DC0E8 010210e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020DC0EC f883bd18
	add      r0, r1, #0x100           ; 020DC0F0 010c81e2
	ldrsh    r7, [r0, #0xea]          ; 020DC0F4 fa7ed0e1
	bl       Thunk_0207A3C0           ; 020DC0F8 b078feeb
	mov      r6, r0                   ; 020DC0FC 0060a0e1
	bl       Thunk_0207A3F0           ; 020DC100 ba78feeb
	mov      r4, #0                   ; 020DC104 0040a0e3
	mov      r5, r0                   ; 020DC108 0050a0e1
	mov      r0, r4                   ; 020DC10C 0400a0e1
	bl       Thunk_020DC71C           ; 020DC110 810100eb
	mov      r1, r0                   ; 020DC114 0010a0e1
	mov      r0, r4                   ; 020DC118 0400a0e1
	mov      sb, #5                   ; 020DC11C 0590a0e3
	mov      r2, sb                   ; 020DC120 0920a0e1
	bl       Sub_020B8B0C             ; 020DC124 7872ffeb
	mov      r0, r4                   ; 020DC128 0400a0e1
	bl       Thunk_020DC71C           ; 020DC12C 7a0100eb
	mov      r2, sb                   ; 020DC130 0920a0e1
	mov      r1, r0                   ; 020DC134 0010a0e1
	mov      r0, #1                   ; 020DC138 0100a0e3
	bl       Sub_020B8B0C             ; 020DC13C 7272ffeb
	ldr      r2, [r8, #0x8c]          ; 020DC140 8c2098e5
	ldr      r1, [r2, #0x1d4]         ; 020DC144 d41192e5
	tst      r1, #1                   ; 020DC148 010011e3
	bne      .loc_020DC264            ; 020DC14C 4400001a
	tst      r5, #0x40                ; 020DC150 400015e3
	beq      .loc_020DC180            ; 020DC154 0900000a
	add      r1, r2, #0x100           ; 020DC158 011c82e2
	ldrsh    r2, [r1, #0xea]          ; 020DC15C fa2ed1e1
	sub      r2, r2, #1               ; 020DC160 012042e2
	strh     r2, [r1, #0xea]          ; 020DC164 ba2ec1e1
	ldr      r1, [r8, #0x8c]          ; 020DC168 8c1098e5
	add      r1, r1, #0x100           ; 020DC16C 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020DC170 fa2ed1e1
	cmp      r2, #0                   ; 020DC174 000052e3
	strhle   r4, [r1, #0xea]          ; 020DC178 ba4ec1d1
	b        .loc_020DC1B0            ; 020DC17C 0b0000ea
.loc_020DC180:
	tst      r5, #0x80                ; 020DC180 800015e3
	beq      .loc_020DC1B0            ; 020DC184 0900000a
	add      r1, r2, #0x100           ; 020DC188 011c82e2
	ldrsh    r2, [r1, #0xea]          ; 020DC18C fa2ed1e1
	add      r2, r2, #1               ; 020DC190 012082e2
	strh     r2, [r1, #0xea]          ; 020DC194 ba2ec1e1
	ldr      r1, [r8, #0x8c]          ; 020DC198 8c1098e5
	add      r1, r1, #0x100           ; 020DC19C 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020DC1A0 fa2ed1e1
	cmp      r2, #3                   ; 020DC1A4 030052e3
	movge    r2, #3                   ; 020DC1A8 0320a0a3
	strhge   r2, [r1, #0xea]          ; 020DC1AC ba2ec1a1
.loc_020DC1B0:
	cmp      r0, #0                   ; 020DC1B0 000050e3
	mov      r2, #0                   ; 020DC1B4 0020a0e3
	blt      Sub_020DC1E4             ; 020DC1B8 090000ba
	cmp      r0, #3                   ; 020DC1BC 030050e3
	bgt      Sub_020DC1E4             ; 020DC1C0 070000ca
	ldr      r1, [r8, #0x8c]          ; 020DC1C4 8c1098e5
	add      r1, r1, #0x100           ; 020DC1C8 011c81e2
	strh     r0, [r1, #0xea]          ; 020DC1CC ba0ec1e1
	ldr      r1, [r8, #0x8c]          ; 020DC1D0 8c1098e5
	add      r1, r1, #0x100           ; 020DC1D4 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020DC1D8 fa1ed1e1
	cmp      r7, r1                   ; 020DC1DC 010057e1
	moveq    r2, #1                   ; 020DC1E0 0120a003


Sub_020DC1E4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020DC1E4, 0x164 bytes
; calls: Sub_020B8F60, Sub_020DC348, Sub_0208C1D4, Sub_020C8314, ObjSetPosition
; called from 1 known site(s)
	.arm
	tst      r6, #1                   ; 020DC1E4 010016e3
	bne      .loc_020DC1F4            ; 020DC1E8 0100001a
	cmp      r2, #1                   ; 020DC1EC 010052e3
	bne      .loc_020DC23C            ; 020DC1F0 1100001a
.loc_020DC1F4:
	ldr      r1, [r8, #0x8c]          ; 020DC1F4 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020DC1F8 d40191e5
	tst      r0, #4                   ; 020DC1FC 040010e3
	beq      .loc_020DC220            ; 020DC200 0600000a
	add      r0, r1, #0x100           ; 020DC204 010c81e2
	ldrsh    r0, [r0, #0xea]          ; 020DC208 fa0ed0e1
	cmp      r0, #3                   ; 020DC20C 030050e3
	bne      .loc_020DC220            ; 020DC210 0200001a
	mov      r0, #3                   ; 020DC214 0300a0e3
	bl       Sub_020B8F60             ; 020DC218 5073ffeb
	b        .loc_020DC2E4            ; 020DC21C 300000ea
.loc_020DC220:
	mov      r4, #1                   ; 020DC220 0140a0e3
	mov      r0, r8                   ; 020DC224 0800a0e1
	mov      r1, r4                   ; 020DC228 0410a0e1
	bl       Sub_020DC348             ; 020DC22C 450000eb
	mov      r0, r4                   ; 020DC230 0400a0e1
.loc_020DC234:
	bl       Sub_0208C1D4             ; 020DC234 e6bffeeb
	b        .loc_020DC2E4            ; 020DC238 290000ea
.loc_020DC23C:
	tst      r6, #2                   ; 020DC23C 020016e3
	bne      .loc_020DC24C            ; 020DC240 0100001a
	cmp      r0, #4                   ; 020DC244 040050e3
	bne      .loc_020DC2E4            ; 020DC248 2500001a
.loc_020DC24C:
	bl       Sub_020C8314             ; 020DC24C 30b0ffeb
	ldr      r1, [r8, #0x8c]          ; 020DC250 8c1098e5
	mov      r2, #0x15                ; 020DC254 1520a0e3
	mov      r0, #2                   ; 020DC258 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020DC25C d82181e5
	b        .loc_020DC234            ; 020DC260 f3ffffea
.loc_020DC264:
	mov      r0, r8                   ; 020DC264 0800a0e1
	mov      r1, #2                   ; 020DC268 0210a0e3
	bl       Sub_020DC348             ; 020DC26C 350000eb
	cmp      r0, #1                   ; 020DC270 010050e3
	bne      .loc_020DC2E4            ; 020DC274 1a00001a
	ldr      r0, [r8, #0x8c]          ; 020DC278 8c0098e5
	add      r0, r0, #0x100           ; 020DC27C 010c80e2
	ldrsh    r0, [r0, #0xea]          ; 020DC280 fa0ed0e1
	cmp      r0, #0                   ; 020DC284 000050e3
	bne      .loc_020DC29C            ; 020DC288 0300001a
	bl       Sub_020C8314             ; 020DC28C 20b0ffeb
	ldr      r0, [r8, #0x8c]          ; 020DC290 8c0098e5
	mov      r1, #0x2f                ; 020DC294 2f10a0e3
	b        .loc_020DC2E0            ; 020DC298 100000ea
.loc_020DC29C:
	cmp      r0, #1                   ; 020DC29C 010050e3
	bne      .loc_020DC2B4            ; 020DC2A0 0300001a
	bl       Sub_020C8314             ; 020DC2A4 1ab0ffeb
	ldr      r0, [r8, #0x8c]          ; 020DC2A8 8c0098e5
	mov      r1, #0x6d                ; 020DC2AC 6d10a0e3
	b        .loc_020DC2E0            ; 020DC2B0 0a0000ea
.loc_020DC2B4:
	cmp      r0, #2                   ; 020DC2B4 020050e3
	bne      .loc_020DC2CC            ; 020DC2B8 0300001a
	bl       Sub_020C8314             ; 020DC2BC 14b0ffeb
	ldr      r0, [r8, #0x8c]          ; 020DC2C0 8c0098e5
	mov      r1, #0x31                ; 020DC2C4 3110a0e3
	b        .loc_020DC2E0            ; 020DC2C8 040000ea
.loc_020DC2CC:
	cmp      r0, #3                   ; 020DC2CC 030050e3
	bne      .loc_020DC2E4            ; 020DC2D0 0300001a
	bl       Sub_020C8314             ; 020DC2D4 0eb0ffeb
	ldr      r0, [r8, #0x8c]          ; 020DC2D8 8c0098e5
	mov      r1, #0x35                ; 020DC2DC 3510a0e3
.loc_020DC2E0:
	str      r1, [r0, #0x1d8]         ; 020DC2E0 d81180e5
.loc_020DC2E4:
	ldr      r2, [r8, #0x8c]          ; 020DC2E4 8c2098e5
	add      r0, r2, #0x100           ; 020DC2E8 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020DC2EC fa1ed0e1
	cmp      r7, r1                   ; 020DC2F0 010057e1
	bne      .loc_020DC304            ; 020DC2F4 0200001a
	ldr      r0, [r2, #0x1d4]         ; 020DC2F8 d40192e5
	tst      r0, #2                   ; 020DC2FC 020010e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020DC300 f883bd08
.loc_020DC304:
	mov      r0, #0x18                ; 020DC304 1800a0e3
	smulbb   r1, r1, r0               ; 020DC308 810061e1
	ldr      r0, [r2, #0x2c]          ; 020DC30C 2c0092e5
	add      r2, r1, #0x38            ; 020DC310 382081e2
	mov      r1, #0x30                ; 020DC314 3010a0e3
	bl       ObjSetPosition           ; 020DC318 d1a2feeb
	ldr      r0, [r8, #0x8c]          ; 020DC31C 8c0098e5
	ldr      r0, [r0, #0x1d4]         ; 020DC320 d40190e5
	tst      r0, #2                   ; 020DC324 020010e3
	bne      .loc_020DC334            ; 020DC328 0100001a
	mov      r0, #0                   ; 020DC32C 0000a0e3
	bl       Sub_0208C1D4             ; 020DC330 a7bffeeb
.loc_020DC334:
	ldr      r1, [r8, #0x8c]          ; 020DC334 8c1098e5
	ldr      r0, [r1, #0x1d4]         ; 020DC338 d40191e5
	bic      r0, r0, #2               ; 020DC33C 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020DC340 d40181e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020DC344 f883bde8


Sub_020DC348::
; General logic (not yet identified)
; arm at 0x020DC348, 0x84 bytes
; calls: Sub_02084F00, Sub_02084F48, Sub_020850D8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020DC348 70402de9
	mov      r5, r0                   ; 020DC34C 0050a0e1
	cmp      r1, #1                   ; 020DC350 010051e3
	mov      r4, #0                   ; 020DC354 0040a0e3
	bne      .loc_020DC380            ; 020DC358 0800001a
	ldr      r2, [r5, #0x8c]          ; 020DC35C 8c2095e5
	mov      r1, #1                   ; 020DC360 0110a0e3
	ldr      r0, [r2, #0x1d4]         ; 020DC364 d40192e5
	orr      r0, r0, #1               ; 020DC368 010080e3
	str      r0, [r2, #0x1d4]         ; 020DC36C d40182e5
	ldr      r0, [r5, #0x8c]          ; 020DC370 8c0095e5
	ldr      r0, [r0, #0x2c]          ; 020DC374 2c0090e5
	bl       Sub_02084F00             ; 020DC378 e0a2feeb
	b        .loc_020DC3C4            ; 020DC37C 100000ea
.loc_020DC380:
	cmp      r1, #2                   ; 020DC380 020051e3
	bne      .loc_020DC3C4            ; 020DC384 0e00001a
	ldr      r0, [r5, #0x8c]          ; 020DC388 8c0095e5
	ldr      r0, [r0, #0x2c]          ; 020DC38C 2c0090e5
	bl       Sub_02084F48             ; 020DC390 eca2feeb
	ldr      r1, [r5, #0x8c]          ; 020DC394 8c1095e5
	mov      r6, r0                   ; 020DC398 0060a0e1
	ldr      r0, [r1, #0x2c]          ; 020DC39C 2c0091e5
	bl       Sub_020850D8             ; 020DC3A0 4ca3feeb
	cmp      r6, #1                   ; 020DC3A4 010056e3
	bne      .loc_020DC3C4            ; 020DC3A8 0500001a
	tst      r0, #0x40                ; 020DC3AC 400010e3
	ldrne    r1, [r5, #0x8c]          ; 020DC3B0 8c109515
	movne    r4, #1                   ; 020DC3B4 0140a013
	ldrne    r0, [r1, #0x1d4]         ; 020DC3B8 d4019115
	bicne    r0, r0, #1               ; 020DC3BC 0100c013
	strne    r0, [r1, #0x1d4]         ; 020DC3C0 d4018115
.loc_020DC3C4:
	mov      r0, r4                   ; 020DC3C4 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020DC3C8 7080bde8


Sub_020DC3CC::
; General logic (not yet identified)
; arm at 0x020DC3CC, 0x2C bytes
; calls: EventFlagTest
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020DC3CC 10402de9
	mov      r4, r0                   ; 020DC3D0 0040a0e1
	ldr      r0, [pc, #0x18]          ; 020DC3D4 18009fe5
	bl       EventFlagTest            ; 020DC3D8 3f43ffeb
	cmp      r0, #0                   ; 020DC3DC 000050e3
	ldreq    r1, [r4, #0x8c]          ; 020DC3E0 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 020DC3E4 d4019105
	orreq    r0, r0, #4               ; 020DC3E8 04008003
	streq    r0, [r1, #0x1d4]         ; 020DC3EC d4018105
	pop      {r4, pc}                 ; 020DC3F0 1080bde8
	.word    0x000004B9          ; 020DC3F4


Sub_020DC3F8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC3F8, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142E40
	ldr      r2, [pc, #8]             ; 020DC3F8 08209fe5
	mov      r1, #0xa                 ; 020DC3FC 0a10a0e3
	mla      r0, r1, r0, r2           ; 020DC400 912020e0
	bx       lr                       ; 020DC404 1eff2fe1
	.word    0x02142E40          ; 020DC408


Thunk_020DC40C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC40C, 0x10 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x021430B4
	ldr      r1, [pc, #4]             ; 020DC40C 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC410 000281e0
	bx       lr                       ; 020DC414 1eff2fe1
	.word    0x021430B4          ; 020DC418


Sub_020DC41C::
; Leaf function (calls nothing)
; arm at 0x020DC41C, 0x14 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x02142E4A
	ldr      r1, [pc, #8]             ; 020DC41C 08109fe5
	lsl      r0, r0, #1               ; 020DC420 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020DC424 f00091e1
	bx       lr                       ; 020DC428 1eff2fe1
	.word    0x02142E4A          ; 020DC42C


Sub_020DC430::
; Leaf function (calls nothing)
; arm at 0x020DC430, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142F74
	ldr      r1, [pc, #8]             ; 020DC430 08109fe5
	lsl      r0, r0, #1               ; 020DC434 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020DC438 f00091e1
	bx       lr                       ; 020DC43C 1eff2fe1
	.word    0x02142F74          ; 020DC440


Thunk_020DC444::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC444, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142EF4
	ldr      r1, [pc, #4]             ; 020DC444 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC448 000281e0
	bx       lr                       ; 020DC44C 1eff2fe1
	.word    0x02142EF4          ; 020DC450


Sub_020DC454::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC454, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02142E5E
	ldr      r2, [pc, #8]             ; 020DC454 08209fe5
	mov      r1, #0xe                 ; 020DC458 0e10a0e3
	mla      r0, r1, r0, r2           ; 020DC45C 912020e0
	bx       lr                       ; 020DC460 1eff2fe1
	.word    0x02142E5E          ; 020DC464


Sub_020DC468::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC468, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02142E88
	ldr      r2, [pc, #8]             ; 020DC468 08209fe5
	mov      r1, #6                   ; 020DC46C 0610a0e3
	mla      r0, r1, r0, r2           ; 020DC470 912020e0
	bx       lr                       ; 020DC474 1eff2fe1
	.word    0x02142E88          ; 020DC478


Thunk_020DC47C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC47C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143004
	ldr      r1, [pc, #4]             ; 020DC47C 04109fe5
	add      r0, r1, r0, lsl #1       ; 020DC480 800081e0
	bx       lr                       ; 020DC484 1eff2fe1
	.word    0x02143004          ; 020DC488


Sub_020DC48C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC48C, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02143244
	ldr      r2, [pc, #8]             ; 020DC48C 08209fe5
	mov      r1, #0xa                 ; 020DC490 0a10a0e3
	mla      r0, r1, r0, r2           ; 020DC494 912020e0
	bx       lr                       ; 020DC498 1eff2fe1
	.word    0x02143244          ; 020DC49C


Thunk_020DC4A0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC4A0, 0x10 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x0214340C
	ldr      r1, [pc, #4]             ; 020DC4A0 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC4A4 000281e0
	bx       lr                       ; 020DC4A8 1eff2fe1
	.word    0x0214340C          ; 020DC4AC


Sub_020DC4B0::
; Leaf function (calls nothing)
; arm at 0x020DC4B0, 0x14 bytes
; called from 8 known site(s)
	.arm
	; ptr 0x021432F4
	ldr      r1, [pc, #8]             ; 020DC4B0 08109fe5
	lsl      r0, r0, #1               ; 020DC4B4 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020DC4B8 f00091e1
	bx       lr                       ; 020DC4BC 1eff2fe1
	.word    0x021432F4          ; 020DC4C0


Thunk_020DC4C4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC4C4, 0x10 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x0214336C
	ldr      r1, [pc, #4]             ; 020DC4C4 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC4C8 000281e0
	bx       lr                       ; 020DC4CC 1eff2fe1
	.word    0x0214336C          ; 020DC4D0


Sub_020DC4D4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC4D4, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x021432A0
	ldr      r2, [pc, #8]             ; 020DC4D4 08209fe5
	mov      r1, #0xe                 ; 020DC4D8 0e10a0e3
	mla      r0, r1, r0, r2           ; 020DC4DC 912020e0
	bx       lr                       ; 020DC4E0 1eff2fe1
	.word    0x021432A0          ; 020DC4E4


Thunk_020DC4E8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC4E8, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143258
	ldr      r1, [pc, #4]             ; 020DC4E8 04109fe5
	add      r0, r1, r0, lsl #1       ; 020DC4EC 800081e0
	bx       lr                       ; 020DC4F0 1eff2fe1
	.word    0x02143258          ; 020DC4F4


Sub_020DC4F8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC4F8, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02143664
	ldr      r2, [pc, #8]             ; 020DC4F8 08209fe5
	mov      r1, #0xa                 ; 020DC4FC 0a10a0e3
	mla      r0, r1, r0, r2           ; 020DC500 912020e0
	bx       lr                       ; 020DC504 1eff2fe1
	.word    0x02143664          ; 020DC508


Thunk_020DC50C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC50C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214368A
	ldr      r1, [pc, #4]             ; 020DC50C 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC510 000281e0
	bx       lr                       ; 020DC514 1eff2fe1
	.word    0x0214368A          ; 020DC518


Sub_020DC51C::
; Leaf function (calls nothing)
; arm at 0x020DC51C, 0x28 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021436CA
	ldr      r1, [pc, #8]             ; 020DC51C 08109fe5
	lsl      r0, r0, #1               ; 020DC520 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020DC524 f00091e1
	bx       lr                       ; 020DC528 1eff2fe1
	.word    0x021436CA          ; 020DC52C
	.word    0xE59F1008          ; 020DC530
	.word    0xE1A00080          ; 020DC534
	.word    0xE19100F0          ; 020DC538
	.word    0xE12FFF1E          ; 020DC53C
	.word    0x021436AA          ; 020DC540


Thunk_020DC544::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC544, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021436F4
	ldr      r1, [pc, #4]             ; 020DC544 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC548 000281e0
	bx       lr                       ; 020DC54C 1eff2fe1
	.word    0x021436F4          ; 020DC550


Sub_020DC554::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC554, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214366E
	ldr      r2, [pc, #8]             ; 020DC554 08209fe5
	mov      r1, #0xe                 ; 020DC558 0e10a0e3
	mla      r0, r1, r0, r2           ; 020DC55C 912020e0
	bx       lr                       ; 020DC560 1eff2fe1
	.word    0x0214366E          ; 020DC564


Thunk_020DC568::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC568, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214365C
	ldr      r1, [pc, #4]             ; 020DC568 04109fe5
	add      r0, r1, r0, lsl #1       ; 020DC56C 800081e0
	bx       lr                       ; 020DC570 1eff2fe1
	.word    0x0214365C          ; 020DC574


Sub_020DC578::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC578, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02143754
	ldr      r2, [pc, #8]             ; 020DC578 08209fe5
	mov      r1, #0xa                 ; 020DC57C 0a10a0e3
	mla      r0, r1, r0, r2           ; 020DC580 912020e0
	bx       lr                       ; 020DC584 1eff2fe1
	.word    0x02143754          ; 020DC588


Thunk_020DC58C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC58C, 0x10 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02143810
	ldr      r1, [pc, #4]             ; 020DC58C 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC590 000281e0
	bx       lr                       ; 020DC594 1eff2fe1
	.word    0x02143810          ; 020DC598


Sub_020DC59C::
; Leaf function (calls nothing)
; arm at 0x020DC59C, 0x14 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x021437A6
	ldr      r1, [pc, #8]             ; 020DC59C 08109fe5
	lsl      r0, r0, #1               ; 020DC5A0 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020DC5A4 f00091e1
	bx       lr                       ; 020DC5A8 1eff2fe1
	.word    0x021437A6          ; 020DC5AC


Thunk_020DC5B0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC5B0, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02143786
	ldr      r1, [pc, #4]             ; 020DC5B0 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC5B4 000281e0
	bx       lr                       ; 020DC5B8 1eff2fe1
	.word    0x02143786          ; 020DC5BC


Sub_020DC5C0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC5C0, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0214376A
	ldr      r2, [pc, #8]             ; 020DC5C0 08209fe5
	mov      r1, #0xe                 ; 020DC5C4 0e10a0e3
	mla      r0, r1, r0, r2           ; 020DC5C8 912020e0
	bx       lr                       ; 020DC5CC 1eff2fe1
	.word    0x0214376A          ; 020DC5D0


Thunk_020DC5D4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC5D4, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021437D0
	ldr      r1, [pc, #4]             ; 020DC5D4 04109fe5
	add      r0, r1, r0, lsl #1       ; 020DC5D8 800081e0
	bx       lr                       ; 020DC5DC 1eff2fe1
	.word    0x021437D0          ; 020DC5E0


Sub_020DC5E4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC5E4, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0214375E
	ldr      r2, [pc, #8]             ; 020DC5E4 08209fe5
	mov      r1, #6                   ; 020DC5E8 0610a0e3
	mla      r0, r1, r0, r2           ; 020DC5EC 912020e0
	bx       lr                       ; 020DC5F0 1eff2fe1
	.word    0x0214375E          ; 020DC5F4


Sub_020DC5F8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC5F8, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143868
	ldr      r2, [pc, #8]             ; 020DC5F8 08209fe5
	mov      r1, #0xa                 ; 020DC5FC 0a10a0e3
	mla      r0, r1, r0, r2           ; 020DC600 912020e0
	bx       lr                       ; 020DC604 1eff2fe1
	.word    0x02143868          ; 020DC608


Thunk_020DC60C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC60C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143880
	ldr      r1, [pc, #4]             ; 020DC60C 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC610 000281e0
	bx       lr                       ; 020DC614 1eff2fe1
	.word    0x02143880          ; 020DC618


Sub_020DC61C::
; Leaf function (calls nothing)
; arm at 0x020DC61C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021438B0
	ldr      r1, [pc, #8]             ; 020DC61C 08109fe5
	lsl      r0, r0, #1               ; 020DC620 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020DC624 f00091e1
	bx       lr                       ; 020DC628 1eff2fe1
	.word    0x021438B0          ; 020DC62C


Thunk_020DC630::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC630, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143890
	ldr      r1, [pc, #4]             ; 020DC630 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC634 000281e0
	bx       lr                       ; 020DC638 1eff2fe1
	.word    0x02143890          ; 020DC63C


Sub_020DC640::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC640, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143872
	ldr      r2, [pc, #8]             ; 020DC640 08209fe5
	mov      r1, #0xe                 ; 020DC644 0e10a0e3
	mla      r0, r1, r0, r2           ; 020DC648 912020e0
	bx       lr                       ; 020DC64C 1eff2fe1
	.word    0x02143872          ; 020DC650


Thunk_020DC654::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC654, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143860
	ldr      r1, [pc, #4]             ; 020DC654 04109fe5
	add      r0, r1, r0, lsl #1       ; 020DC658 800081e0
	bx       lr                       ; 020DC65C 1eff2fe1
	.word    0x02143860          ; 020DC660


Sub_020DC664::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC664, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021438D0
	ldr      r2, [pc, #8]             ; 020DC664 08209fe5
	mov      r1, #0xa                 ; 020DC668 0a10a0e3
	mla      r0, r1, r0, r2           ; 020DC66C 912020e0
	bx       lr                       ; 020DC670 1eff2fe1
	.word    0x021438D0          ; 020DC674


Thunk_020DC678::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC678, 0x10 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x0214394C
	ldr      r1, [pc, #4]             ; 020DC678 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC67C 000281e0
	bx       lr                       ; 020DC680 1eff2fe1
	.word    0x0214394C          ; 020DC684


Sub_020DC688::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC688, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02143912
	ldr      r2, [pc, #8]             ; 020DC688 08209fe5
	mov      r1, #0xe                 ; 020DC68C 0e10a0e3
	mla      r0, r1, r0, r2           ; 020DC690 912020e0
	bx       lr                       ; 020DC694 1eff2fe1
	.word    0x02143912          ; 020DC698


Thunk_020DC69C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC69C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021438DA
	ldr      r1, [pc, #4]             ; 020DC69C 04109fe5
	add      r0, r1, r0, lsl #1       ; 020DC6A0 800081e0
	bx       lr                       ; 020DC6A4 1eff2fe1
	.word    0x021438DA          ; 020DC6A8


Sub_020DC6AC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC6AC, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02143B5C
	ldr      r2, [pc, #8]             ; 020DC6AC 08209fe5
	mov      r1, #0xa                 ; 020DC6B0 0a10a0e3
	mla      r0, r1, r0, r2           ; 020DC6B4 912020e0
	bx       lr                       ; 020DC6B8 1eff2fe1
	.word    0x02143B5C          ; 020DC6BC


Thunk_020DC6C0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC6C0, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143C40
	ldr      r1, [pc, #4]             ; 020DC6C0 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC6C4 000281e0
	bx       lr                       ; 020DC6C8 1eff2fe1
	.word    0x02143C40          ; 020DC6CC


Sub_020DC6D0::
; Leaf function (calls nothing)
; arm at 0x020DC6D0, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143B8E
	ldr      r1, [pc, #8]             ; 020DC6D0 08109fe5
	lsl      r0, r0, #1               ; 020DC6D4 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020DC6D8 f00091e1
	bx       lr                       ; 020DC6DC 1eff2fe1
	.word    0x02143B8E          ; 020DC6E0


Sub_020DC6E4::
; Leaf function (calls nothing)
; arm at 0x020DC6E4, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143BF8
	ldr      r1, [pc, #8]             ; 020DC6E4 08109fe5
	lsl      r0, r0, #1               ; 020DC6E8 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020DC6EC f00091e1
	bx       lr                       ; 020DC6F0 1eff2fe1
	.word    0x02143BF8          ; 020DC6F4


Thunk_020DC6F8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC6F8, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02143C90
	ldr      r1, [pc, #4]             ; 020DC6F8 04109fe5
	add      r0, r1, r0, lsl #4       ; 020DC6FC 000281e0
	bx       lr                       ; 020DC700 1eff2fe1
	.word    0x02143C90          ; 020DC704


Sub_020DC708::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020DC708, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02143BBE
	ldr      r2, [pc, #8]             ; 020DC708 08209fe5
	mov      r1, #0xe                 ; 020DC70C 0e10a0e3
	mla      r0, r1, r0, r2           ; 020DC710 912020e0
	bx       lr                       ; 020DC714 1eff2fe1
	.word    0x02143BBE          ; 020DC718


Thunk_020DC71C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020DC71C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02143B66
	ldr      r1, [pc, #4]             ; 020DC71C 04109fe5
	add      r0, r1, r0, lsl #1       ; 020DC720 800081e0
	bx       lr                       ; 020DC724 1eff2fe1
	.word    0x02143B66          ; 020DC728


Sub_020DC72C::
; General logic (not yet identified)
; arm at 0x020DC72C, 0x2C bytes
; calls: Sub_020DCA54, Sub_02112AA4, Sub_020DD570, Sub_020DD3C4, Sub_020DCCA0, Thunk_020E1280
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020DC72C 08402de9
	bl       Sub_020DCA54             ; 020DC730 c70000eb
	bl       Sub_02112AA4             ; 020DC734 dad800eb
	bl       #0x22483d0               ; 020DC738 24af05eb
	bl       Sub_020DD570             ; 020DC73C 8b0300eb
	bl       Sub_020DD3C4             ; 020DC740 1f0300eb
	bl       Sub_020DCCA0             ; 020DC744 550100eb
	bl       #0x22485d8               ; 020DC748 a2af05eb
	mov      r0, #1                   ; 020DC74C 0100a0e3
	bl       Thunk_020E1280           ; 020DC750 ca1200eb
	pop      {r3, pc}                 ; 020DC754 0880bde8


Display_020DC758::
; General logic (not yet identified)
; arm at 0x020DC758, 0x48 bytes, class: display
; calls: TaskCreate, ModeChange, Sub_020DC7B0, Sub_020DD6A4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020DC758 08402de9
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 020DC75C 2c009fe5
	ldr      r1, [pc, #0x2c]          ; 020DC760 2c109fe5
	bl       TaskCreate               ; 020DC764 3072feeb
	ldr      r1, [pc, #0x28]          ; 020DC768 28109fe5
	; func pointer
	ldr      r2, [pc, #0x28]          ; 020DC76C 28209fe5
	str      r0, [r1]                 ; 020DC770 000081e5
	str      r2, [r0, #0x10]          ; 020DC774 102080e5
	mov      r0, #8                   ; 020DC778 0800a0e3
	bl       ModeChange               ; 020DC77C e29cfeeb
	bl       #0x22483d0               ; 020DC780 12af05eb
	bl       Sub_020DC7B0             ; 020DC784 090000eb
	bl       Sub_020DD6A4             ; 020DC788 c50300eb
	pop      {r3, pc}                 ; 020DC78C 0880bde8
	; func pointer -> Sub_020DC8CC
	.word    0x020DC8CC          ; 020DC790
	.word    0x00000203          ; 020DC794
	.word    0x0223B3A8          ; 020DC798
	; func pointer -> Sub_020DC860
	.word    0x020DC860          ; 020DC79C

