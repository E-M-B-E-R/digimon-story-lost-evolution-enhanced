; timer/timer_020549C4.s  0x020549C4-0x020555AC  (timer)
; Hardware timers. Categories are heuristic.

	.text


Timer_020549C4::
; Contains a loop
; arm at 0x020549C4, 0x208 bytes, class: timer
; calls: OsGetTick, Sub_02054988, Sub_02050C04
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020549C4 f04f2de9
	sub      sp, sp, #0x14            ; 020549C8 14d04de2
	mov      r4, #0                   ; 020549CC 0040a0e3
	mov      fp, r0                   ; 020549D0 00b0a0e1
	ldr      r8, [sp, #0x38]          ; 020549D4 38809de5
	mov      r0, r4                   ; 020549D8 0400a0e1
	str      r4, [sp, #0x10]          ; 020549DC 10408de5
	mov      sl, r1                   ; 020549E0 01a0a0e1
	mov      sb, r2                   ; 020549E4 0290a0e1
	str      r3, [sp, #8]             ; 020549E8 08308de5
	mov      r6, r4                   ; 020549EC 0460a0e1
	str      r0, [r8, #0x40]          ; 020549F0 400088e5
	bl       OsGetTick                ; 020549F4 10c8feeb
	lsr      r0, r0, #0x10            ; 020549F8 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 020549FC 010880e1
	str      r0, [sp, #0xc]           ; 02054A00 0c008de5
	b        .loc_02054B7C            ; 02054A04 5c0000ea
.loc_02054A08:
	ldr      r7, [r8, #0x34]          ; 02054A08 347098e5
	ldr      r3, [sp, #8]             ; 02054A0C 08309de5
	str      r8, [sp]                 ; 02054A10 00808de5
	mov      r0, fp                   ; 02054A14 0b00a0e1
	mov      r1, sl                   ; 02054A18 0a10a0e1
	mov      r2, sb                   ; 02054A1C 0920a0e1
	str      r6, [sp, #4]             ; 02054A20 04608de5
	bl       Sub_02054988             ; 02054A24 d7ffffeb
	bl       OsGetTick                ; 02054A28 03c8feeb
	lsr      r5, r0, #0x10            ; 02054A2C 2058a0e1
	ldr      r4, [pc, #0x190]         ; 02054A30 90419fe5
	orr      r5, r5, r1, lsl #16      ; 02054A34 015885e1
.loc_02054A38:
	bl       Sub_02050C04             ; 02054A38 71f0ffeb
	ldr      r0, [r4, #0x18]          ; 02054A3C 180094e5
	blx      r0                       ; 02054A40 30ff2fe1
	cmp      r0, #0                   ; 02054A44 000050e3
	beq      .loc_02054A90            ; 02054A48 1000000a
	ldrb     r0, [r8, #8]             ; 02054A4C 0800d8e5
	cmp      r0, #4                   ; 02054A50 040050e3
	bne      .loc_02054A90            ; 02054A54 0d00001a
	ldr      r1, [r8, #0x34]          ; 02054A58 341098e5
	ldr      r0, [r8, #0x3c]          ; 02054A5C 3c0098e5
	cmp      r1, r0                   ; 02054A60 000051e1
	beq      .loc_02054A90            ; 02054A64 0900000a
	bl       OsGetTick                ; 02054A68 f3c7feeb
	lsr      r0, r0, #0x10            ; 02054A6C 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 02054A70 010880e1
	sub      r0, r0, r5               ; 02054A74 050040e0
	cmp      r0, #0xf                 ; 02054A78 0f0050e3
	bge      .loc_02054A90            ; 02054A7C 030000aa
	cmp      r6, #0                   ; 02054A80 000056e3
	ldrhne   r0, [r8, #0x38]          ; 02054A84 b803d811
	cmpne    r0, #0                   ; 02054A88 00005013
	beq      .loc_02054A38            ; 02054A8C e9ffff0a
.loc_02054A90:
	ldr      r1, [r8, #0x3c]          ; 02054A90 3c1098e5
	ldr      r0, [r8, #0x34]          ; 02054A94 340098e5
	sub      r5, r1, r7               ; 02054A98 075041e0
	sub      r0, r0, r7               ; 02054A9C 070040e0
	cmp      r5, r0                   ; 02054AA0 000055e1
	movhi    r5, #0                   ; 02054AA4 0050a083
	ldr      r0, [sp, #0x10]          ; 02054AA8 10009de5
	cmp      r5, #0                   ; 02054AAC 000055e3
	add      r0, r0, r5               ; 02054AB0 050080e0
	str      r0, [sp, #0x10]          ; 02054AB4 10008de5
	beq      .loc_02054ACC            ; 02054AB8 0300000a
	bl       OsGetTick                ; 02054ABC dec7feeb
	lsr      r0, r0, #0x10            ; 02054AC0 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 02054AC4 010880e1
	str      r0, [sp, #0xc]           ; 02054AC8 0c008de5
.loc_02054ACC:
	ldr      r0, [r8, #0x3c]          ; 02054ACC 3c0098e5
	str      r0, [r8, #0x34]          ; 02054AD0 340088e5
	ldrb     r0, [r8, #8]             ; 02054AD4 0800d8e5
	cmp      r0, #4                   ; 02054AD8 040050e3
	ldrheq   r0, [r8, #0x38]          ; 02054ADC b803d801
	cmpeq    r0, #0                   ; 02054AE0 00005003
	cmpeq    r5, #0                   ; 02054AE4 00005503
	bne      .loc_02054B50            ; 02054AE8 1800001a
	cmp      r6, #0                   ; 02054AEC 000056e3
	bne      .loc_02054B54            ; 02054AF0 1700001a
	bl       OsGetTick                ; 02054AF4 d0c7feeb
	lsr      r7, r0, #0x10            ; 02054AF8 2078a0e1
	orr      r7, r7, r1, lsl #16      ; 02054AFC 017887e1
	ldr      r4, [pc, #0xc0]          ; 02054B00 c0409fe5
	b        .loc_02054B18            ; 02054B04 030000ea
.loc_02054B08:
	bl       Sub_02050C04             ; 02054B08 3df0ffeb
	ldrh     r0, [r8, #0x38]          ; 02054B0C b803d8e1
	cmp      r0, #0                   ; 02054B10 000050e3
	bne      .loc_02054B40            ; 02054B14 0900001a
.loc_02054B18:
	ldr      r0, [r4, #0x18]          ; 02054B18 180094e5
	blx      r0                       ; 02054B1C 30ff2fe1
	cmp      r0, #0                   ; 02054B20 000050e3
	beq      .loc_02054B40            ; 02054B24 0500000a
	bl       OsGetTick                ; 02054B28 c3c7feeb
	lsr      r0, r0, #0x10            ; 02054B2C 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 02054B30 010880e1
	sub      r0, r0, r7               ; 02054B34 070040e0
	cmp      r0, #0xf                 ; 02054B38 0f0050e3
	blt      .loc_02054B08            ; 02054B3C f1ffffba
.loc_02054B40:
	ldrh     r0, [r8, #0x38]          ; 02054B40 b803d8e1
	cmp      r0, #0                   ; 02054B44 000050e3
	moveq    r6, #1                   ; 02054B48 0160a003
	b        .loc_02054B54            ; 02054B4C 000000ea
.loc_02054B50:
	mov      r6, #0                   ; 02054B50 0060a0e3
.loc_02054B54:
	cmp      r5, sl                   ; 02054B54 0a0055e1
	addlo    fp, fp, r5               ; 02054B58 05b08b30
	sublo    sl, sl, r5               ; 02054B5C 05a04a30
	blo      .loc_02054B7C            ; 02054B60 0500003a
	sub      r1, r5, sl               ; 02054B64 0a1045e0
	ldr      r0, [sp, #8]             ; 02054B68 08009de5
	add      fp, sb, r1               ; 02054B6C 01b089e0
	mov      sb, #0                   ; 02054B70 0090a0e3
	sub      sl, r0, r1               ; 02054B74 01a040e0
	str      sb, [sp, #8]             ; 02054B78 08908de5
.loc_02054B7C:
	ldr      r0, [pc, #0x44]          ; 02054B7C 44009fe5
	ldr      r0, [r0, #0x18]          ; 02054B80 180090e5
	blx      r0                       ; 02054B84 30ff2fe1
	cmp      r0, #0                   ; 02054B88 000050e3
	cmpne    sl, #0                   ; 02054B8C 00005a13
	beq      .loc_02054BBC            ; 02054B90 0900000a
	ldrb     r0, [r8, #8]             ; 02054B94 0800d8e5
	cmp      r0, #4                   ; 02054B98 040050e3
	bne      .loc_02054BBC            ; 02054B9C 0600001a
	bl       OsGetTick                ; 02054BA0 a5c7feeb
	lsr      r2, r0, #0x10            ; 02054BA4 2028a0e1
	ldr      r0, [sp, #0xc]           ; 02054BA8 0c009de5
	orr      r2, r2, r1, lsl #16      ; 02054BAC 012882e1
	sub      r0, r2, r0               ; 02054BB0 000042e0
	cmp      r0, #0x9f                ; 02054BB4 9f0050e3
	blt      .loc_02054A08            ; 02054BB8 92ffffba
.loc_02054BBC:
	ldr      r0, [sp, #0x10]          ; 02054BBC 10009de5
	add      sp, sp, #0x14            ; 02054BC0 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02054BC4 f08fbde8
	.word    0x02164F88          ; 02054BC8


Timer_02054BCC::
; Contains a loop
; arm at 0x02054BCC, 0xD0 bytes, class: timer
; calls: Sub_02051E4C, Sub_02051D98, Timer_02076D40, Timer_020549C4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02054BCC f8402de9
	; ptr 0x0215C1E0
	ldr      ip, [pc, #0xbc]          ; 02054BD0 bcc09fe5
	mov      r7, r1                   ; 02054BD4 0170a0e1
	ldr      ip, [ip, #4]             ; 02054BD8 04c09ce5
	mov      r6, r2                   ; 02054BDC 0260a0e1
	ldr      r4, [ip, #0xa4]          ; 02054BE0 a4409ce5
	mov      r5, r3                   ; 02054BE4 0350a0e1
	cmp      r4, #0                   ; 02054BE8 000054e3
	beq      .loc_02054C8C            ; 02054BEC 2600000a
	ldrb     ip, [r4, #8]             ; 02054BF0 08c0d4e5
	cmp      ip, #0xa                 ; 02054BF4 0a005ce3
	bne      .loc_02054C2C            ; 02054BF8 0b00001a
	cmp      r7, #0                   ; 02054BFC 000057e3
	beq      .loc_02054C0C            ; 02054C00 0100000a
	mov      r2, r4                   ; 02054C04 0420a0e1
	bl       Sub_02051E4C             ; 02054C08 8ff4ffeb
.loc_02054C0C:
	cmp      r5, #0                   ; 02054C0C 000055e3
	beq      .loc_02054C24            ; 02054C10 0300000a
	mov      r0, r6                   ; 02054C14 0600a0e1
	mov      r1, r5                   ; 02054C18 0510a0e1
	mov      r2, r4                   ; 02054C1C 0420a0e1
	bl       Sub_02051E4C             ; 02054C20 89f4ffeb
.loc_02054C24:
	add      r0, r7, r5               ; 02054C24 050087e0
	b        .loc_02054C7C            ; 02054C28 130000ea
.loc_02054C2C:
	cmp      ip, #0xb                 ; 02054C2C 0b005ce3
	bne      .loc_02054C60            ; 02054C30 0a00001a
	cmp      r7, #0                   ; 02054C34 000057e3
	beq      .loc_02054C44            ; 02054C38 0100000a
	mov      r2, r4                   ; 02054C3C 0420a0e1
	bl       Sub_02051D98             ; 02054C40 54f4ffeb
.loc_02054C44:
	cmp      r5, #0                   ; 02054C44 000055e3
	beq      .loc_02054C5C            ; 02054C48 0300000a
	mov      r0, r6                   ; 02054C4C 0600a0e1
	mov      r1, r5                   ; 02054C50 0510a0e1
	mov      r2, r4                   ; 02054C54 0420a0e1
	bl       Sub_02051D98             ; 02054C58 4ef4ffeb
.loc_02054C5C:
	b        .loc_02054C24            ; 02054C5C f0ffffea
.loc_02054C60:
	ldrb     ip, [r4, #9]             ; 02054C60 09c0d4e5
	cmp      ip, #0                   ; 02054C64 00005ce3
	str      r4, [sp]                 ; 02054C68 00408de5
	beq      .loc_02054C78            ; 02054C6C 0100000a
	bl       Timer_02076D40           ; 02054C70 328800eb
	b        .loc_02054C7C            ; 02054C74 000000ea
.loc_02054C78:
	bl       Timer_020549C4           ; 02054C78 51ffffeb
.loc_02054C7C:
	ldr      r1, [pc, #0x14]          ; 02054C7C 14109fe5
	ldrb     r1, [r1]                 ; 02054C80 0010d1e5
	cmp      r1, #0                   ; 02054C84 000051e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02054C88 f880bd08
.loc_02054C8C:
	mov      r0, #0                   ; 02054C8C 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02054C90 f880bde8
	.word    0x0215C1E0          ; 02054C94
	.word    0x02164F88          ; 02054C98


Timer_02054C9C::
; General logic (not yet identified)
; arm at 0x02054C9C, 0x94 bytes, class: timer
; calls: Timer_02054BCC, Sub_02008550
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02054C9C 38402de9
	; ptr 0x0215C1E0
	ldr      r3, [pc, #0x84]          ; 02054CA0 84309fe5
	mov      r2, r0                   ; 02054CA4 0020a0e1
	ldr      r4, [r3, #4]             ; 02054CA8 044093e5
	mov      r3, r1                   ; 02054CAC 0130a0e1
	ldr      r5, [r4, #0xa4]          ; 02054CB0 a45094e5
	cmp      r5, #0                   ; 02054CB4 000055e3
	beq      .loc_02054D24            ; 02054CB8 1900000a
	ldr      r4, [r5, #0x6c]          ; 02054CBC 6c4095e5
	cmp      r4, #0                   ; 02054CC0 000054e3
	beq      .loc_02054D14            ; 02054CC4 1200000a
	ldr      r0, [r5, #0x68]          ; 02054CC8 680095e5
	mov      r1, r4                   ; 02054CCC 0410a0e1
	bl       Timer_02054BCC           ; 02054CD0 bdffffeb
	ldr      r2, [r5, #0x6c]          ; 02054CD4 6c2095e5
	mov      r4, r0                   ; 02054CD8 0040a0e1
	cmp      r4, r2                   ; 02054CDC 020054e1
	movhs    r0, #0                   ; 02054CE0 0000a023
	strhs    r0, [r5, #0x6c]          ; 02054CE4 6c008525
	subhs    r0, r4, r2               ; 02054CE8 02004420
	pophs    {r3, r4, r5, pc}         ; 02054CEC 3880bd28
	ldr      r1, [r5, #0x68]          ; 02054CF0 681095e5
	sub      r2, r2, r4               ; 02054CF4 042042e0
	add      r0, r1, r4               ; 02054CF8 040081e0
	bl       Sub_02008550             ; 02054CFC 13cefeeb
	ldr      r1, [r5, #0x6c]          ; 02054D00 6c1095e5
	mov      r0, #0                   ; 02054D04 0000a0e3
	sub      r1, r1, r4               ; 02054D08 041041e0
	str      r1, [r5, #0x6c]          ; 02054D0C 6c1085e5
	pop      {r3, r4, r5, pc}         ; 02054D10 3880bde8
.loc_02054D14:
	mov      r2, #0                   ; 02054D14 0020a0e3
	mov      r3, r2                   ; 02054D18 0230a0e1
	bl       Timer_02054BCC           ; 02054D1C aaffffeb
	pop      {r3, r4, r5, pc}         ; 02054D20 3880bde8
.loc_02054D24:
	mov      r0, #0                   ; 02054D24 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02054D28 3880bde8
	.word    0x0215C1E0          ; 02054D2C


Timer_02054D30::
; General logic (not yet identified)
; arm at 0x02054D30, 0x80 bytes, class: timer
; calls: Timer_02052C78, Sub_02076CC8
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02054D30 10402de9
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x70]          ; 02054D34 70009fe5
	ldr      r0, [r0, #4]             ; 02054D38 040090e5
	ldr      r4, [r0, #0xa4]          ; 02054D3C a44090e5
	cmp      r4, #0                   ; 02054D40 000054e3
	beq      .loc_02054DA4            ; 02054D44 1600000a
	ldrb     r0, [r4, #8]             ; 02054D48 0800d4e5
	cmp      r0, #4                   ; 02054D4C 040050e3
	bne      .loc_02054D60            ; 02054D50 0200001a
	mov      r0, r4                   ; 02054D54 0400a0e1
	mov      r1, #1                   ; 02054D58 0110a0e3
	bl       Timer_02052C78           ; 02054D5C c5f7ffeb
.loc_02054D60:
	ldrb     r0, [r4, #9]             ; 02054D60 0900d4e5
	cmp      r0, #0                   ; 02054D64 000050e3
	beq      .loc_02054D78            ; 02054D68 0200000a
	mov      r0, r4                   ; 02054D6C 0400a0e1
	bl       Sub_02076CC8             ; 02054D70 d48700eb
	pop      {r4, pc}                 ; 02054D74 1080bde8
.loc_02054D78:
	ldr      r0, [r4, #0x50]          ; 02054D78 500094e5
	cmp      r0, #0                   ; 02054D7C 000050e3
	popne    {r4, pc}                 ; 02054D80 1080bd18
	ldrb     r1, [r4, #8]             ; 02054D84 0810d4e5
	cmp      r1, #4                   ; 02054D88 040051e3
	popeq    {r4, pc}                 ; 02054D8C 1080bd08
	add      r1, r1, #0xf6            ; 02054D90 f61081e2
	and      r1, r1, #0xff            ; 02054D94 ff1001e2
	cmp      r1, #1                   ; 02054D98 010051e3
	mvnhi    r0, #0                   ; 02054D9C 0000e083
	pop      {r4, pc}                 ; 02054DA0 1080bde8
.loc_02054DA4:
	mov      r0, #0                   ; 02054DA4 0000a0e3
	pop      {r4, pc}                 ; 02054DA8 1080bde8
	.word    0x0215C1E0          ; 02054DAC


Timer_02054DB0::
; General logic (not yet identified)
; arm at 0x02054DB0, 0x40 bytes, class: timer
; calls: Timer_02054BCC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02054DB0 38402de9
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x30]          ; 02054DB4 30009fe5
	ldr      r0, [r0, #4]             ; 02054DB8 040090e5
	ldr      r5, [r0, #0xa4]          ; 02054DBC a45090e5
	cmp      r5, #0                   ; 02054DC0 000055e3
	ldrne    r1, [r5, #0x6c]          ; 02054DC4 6c109515
	cmpne    r1, #0                   ; 02054DC8 00005113
	popeq    {r3, r4, r5, pc}         ; 02054DCC 3880bd08
	mov      r4, #0                   ; 02054DD0 0040a0e3
	ldr      r0, [r5, #0x68]          ; 02054DD4 680095e5
	mov      r2, r4                   ; 02054DD8 0420a0e1
	mov      r3, r4                   ; 02054DDC 0430a0e1
	bl       Timer_02054BCC           ; 02054DE0 79ffffeb
	str      r4, [r5, #0x6c]          ; 02054DE4 6c4085e5
	pop      {r3, r4, r5, pc}         ; 02054DE8 3880bde8
	.word    0x0215C1E0          ; 02054DEC


Timer_02054DF0::
; Contains a loop
; arm at 0x02054DF0, 0x80 bytes, class: timer
; calls: Sub_020516C8, Sub_02005934, OsGetTick
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02054DF0 70402de9
	ldr      r4, [pc, #0x70]          ; 02054DF4 70409fe5
	ldr      r0, [r4, #0x50]          ; 02054DF8 500094e5
	bl       Sub_020516C8             ; 02054DFC 31f2ffeb
	mov      r0, #0x64                ; 02054E00 6400a0e3
	bl       Sub_02005934             ; 02054E04 cac2feeb
	ldr      r0, [r4, #0x50]          ; 02054E08 500094e5
	bl       Sub_020516C8             ; 02054E0C 2df2ffeb
	bl       OsGetTick                ; 02054E10 09c7feeb
	lsr      r6, r0, #0x10            ; 02054E14 2068a0e1
	orr      r6, r6, r1, lsl #16      ; 02054E18 016886e1
	mov      r5, #0x64                ; 02054E1C 6450a0e3
	b        .loc_02054E3C            ; 02054E20 050000ea
.loc_02054E24:
	ldrb     r0, [r4, #1]             ; 02054E24 0100d4e5
	cmp      r0, #0                   ; 02054E28 000050e3
	movne    r0, #0                   ; 02054E2C 0000a013
	popne    {r4, r5, r6, pc}         ; 02054E30 7080bd18
	mov      r0, r5                   ; 02054E34 0500a0e1
	bl       Sub_02005934             ; 02054E38 bdc2feeb
.loc_02054E3C:
	ldr      r0, [r4, #0x18]          ; 02054E3C 180094e5
	blx      r0                       ; 02054E40 30ff2fe1
	cmp      r0, #0                   ; 02054E44 000050e3
	beq      .loc_02054E64            ; 02054E48 0500000a
	bl       OsGetTick                ; 02054E4C fac6feeb
	lsr      r0, r0, #0x10            ; 02054E50 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 02054E54 010880e1
	sub      r0, r0, r6               ; 02054E58 060040e0
	cmp      r0, #0x17                ; 02054E5C 170050e3
	blt      .loc_02054E24            ; 02054E60 efffffba
.loc_02054E64:
	mov      r0, #1                   ; 02054E64 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02054E68 7080bde8
	.word    0x02164F88          ; 02054E6C


Timer_02054E70::
; General logic (not yet identified)
; arm at 0x02054E70, 0x38 bytes, class: timer
; calls: Timer_02054DF0, Sub_02050B04
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02054E70 10402de9
	ldr      r4, [pc, #0x28]          ; 02054E74 28409fe5
	ldr      r0, [r4, #0x28]          ; 02054E78 280094e5
	blx      r0                       ; 02054E7C 30ff2fe1
	ldr      r0, [r4, #0x50]          ; 02054E80 500094e5
	cmp      r0, #0                   ; 02054E84 000050e3
	popeq    {r4, pc}                 ; 02054E88 1080bd08
	bl       Timer_02054DF0           ; 02054E8C d7ffffeb
	cmp      r0, #0                   ; 02054E90 000050e3
	popne    {r4, pc}                 ; 02054E94 1080bd18
	mov      r0, #4                   ; 02054E98 0400a0e3
	bl       Sub_02050B04             ; 02054E9C 18efffeb
	pop      {r4, pc}                 ; 02054EA0 1080bde8
	.word    0x02164F88          ; 02054EA4


Sub_02054EA8::
; Uses multiply instructions
; Contains a loop
; arm at 0x02054EA8, 0x444 bytes
; calls: MiCpuFill8, Sub_02054288, Sub_02005934, OsGetTick, Timer_02054E70, Sub_02055B18, Sub_02055B70, Sub_02050B04 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02054EA8 f84f2de9
	sub      sp, sp, #8               ; 02054EAC 08d04de2
	ldr      r4, [pc, #0x414]         ; 02054EB0 14449fe5
	mov      r5, #0                   ; 02054EB4 0050a0e3
	ldr      r3, [pc, #0x410]         ; 02054EB8 10349fe5
	mov      r0, r4                   ; 02054EBC 0400a0e1
	mov      r1, r5                   ; 02054EC0 0510a0e1
	mov      r2, #0xa0                ; 02054EC4 a020a0e3
	str      r5, [r3, #0x58]          ; 02054EC8 585083e5
	bl       MiCpuFill8               ; 02054ECC 2dccfeeb
	mov      r2, #0x180               ; 02054ED0 062da0e3
	ldr      r0, [pc, #0x3f8]         ; 02054ED4 f8039fe5
	str      r2, [r4, #0x48]          ; 02054ED8 482084e5
	str      r0, [r4, #0x4c]          ; 02054EDC 4c0084e5
	ldr      r1, [pc, #0x3f0]         ; 02054EE0 f0139fe5
	str      r2, [r4, #0x54]          ; 02054EE4 542084e5
	mov      r0, r4                   ; 02054EE8 0400a0e1
	str      r1, [r4, #0x58]          ; 02054EEC 581084e5
	bl       Sub_02054288             ; 02054EF0 e4fcffeb
	mov      r6, #1                   ; 02054EF4 0160a0e3
	ldr      r0, [pc, #0x3d0]         ; 02054EF8 d0039fe5
	str      r6, [sp, #4]             ; 02054EFC 04608de5
	str      r6, [sp]                 ; 02054F00 00608de5
	str      r6, [r0, #0x4c]          ; 02054F04 4c6080e5
.loc_02054F08:
	mov      r0, #0x3e8               ; 02054F08 fa0fa0e3
	bl       Sub_02005934             ; 02054F0C 88c2feeb
	ldr      r0, [pc, #0x3b8]         ; 02054F10 b8039fe5
	ldr      r0, [r0, #0x58]          ; 02054F14 580090e5
	cmp      r0, #0                   ; 02054F18 000050e3
	bne      .loc_020552A4            ; 02054F1C e000001a
	bl       OsGetTick                ; 02054F20 c5c6feeb
	lsr      r7, r0, #0x10            ; 02054F24 2078a0e1
	ldr      r0, [pc, #0x3a0]         ; 02054F28 a0039fe5
	orr      r7, r7, r1, lsl #16      ; 02054F2C 017887e1
	ldr      r0, [r0, #0x18]          ; 02054F30 180090e5
	blx      r0                       ; 02054F34 30ff2fe1
	cmp      r0, #0                   ; 02054F38 000050e3
	beq      .loc_02055108            ; 02054F3C 7100000a
	ldr      r0, [sp, #4]             ; 02054F40 04009de5
	subs     r0, r0, #1               ; 02054F44 010050e2
	str      r0, [sp, #4]             ; 02054F48 04008de5
	bne      .loc_0205511C            ; 02054F4C 7200001a
	ldr      r0, [pc, #0x378]         ; 02054F50 78039fe5
	ldr      r0, [r0, #0xc]           ; 02054F54 0c0090e5
	tst      r0, #1                   ; 02054F58 010010e3
	beq      .loc_02054F74            ; 02054F5C 0400000a
	cmp      r5, #0                   ; 02054F60 000055e3
	bne      .loc_0205511C            ; 02054F64 6c00001a
	bl       Timer_02054E70           ; 02054F68 c0ffffeb
	mov      r5, #1                   ; 02054F6C 0150a0e3
	b        .loc_0205511C            ; 02054F70 690000ea
.loc_02054F74:
	cmp      r5, #3                   ; 02054F74 030055e3
	addls    pc, pc, r5, lsl #2       ; 02054F78 05f18f90
	b        .loc_0205511C            ; 02054F7C 660000ea
.loc_02054F80:
	b        .loc_02054F90            ; 02054F80 020000ea
.loc_02054F84:
	b        .loc_02055028            ; 02054F84 270000ea
.loc_02054F88:
	b        .loc_02055090            ; 02054F88 400000ea
.loc_02054F8C:
	b        .loc_0205511C            ; 02054F8C 620000ea
.loc_02054F90:
	ldr      r0, [sp]                 ; 02054F90 00009de5
	cmp      r0, #0                   ; 02054F94 000050e3
	ldrne    r0, [pc, #0x330]         ; 02054F98 30039f15
	movne    r1, #2                   ; 02054F9C 0210a013
	strne    r1, [r0, #0x4c]          ; 02054FA0 4c108015
	movne    r0, #0                   ; 02054FA4 0000a013
	strne    r0, [sp]                 ; 02054FA8 00008d15
	bl       Sub_02055B18             ; 02054FAC d90200eb
	cmp      r0, #0                   ; 02054FB0 000050e3
	beq      .loc_02054FD0            ; 02054FB4 0500000a
	mov      r4, #0                   ; 02054FB8 0040a0e3
	add      r0, sp, #4               ; 02054FBC 04008de2
	mov      r1, r4                   ; 02054FC0 0410a0e1
	bl       Sub_02055B70             ; 02054FC4 e90200eb
	cmp      r0, #0                   ; 02054FC8 000050e3
	bne      .loc_02054FD4            ; 02054FCC 0000001a
.loc_02054FD0:
	b        .loc_02055000            ; 02054FD0 0a0000ea
.loc_02054FD4:
	ldr      r0, [pc, #0x2f4]         ; 02054FD4 f4029fe5
	ldr      r0, [r0, #0x48]          ; 02054FD8 480090e5
	cmp      r0, #0                   ; 02054FDC 000050e3
	beq      .loc_02054FF0            ; 02054FE0 0200000a
	blx      r0                       ; 02054FE4 30ff2fe1
	cmp      r0, #0                   ; 02054FE8 000050e3
	moveq    r4, #1                   ; 02054FEC 0140a003
.loc_02054FF0:
	cmp      r4, #0                   ; 02054FF0 000054e3
	beq      .loc_0205500C            ; 02054FF4 0400000a
.loc_02054FF8:
	mov      r0, #5                   ; 02054FF8 0500a0e3
	bl       Sub_02050B04             ; 02054FFC c0eeffeb
.loc_02055000:
	bl       Timer_02054E70           ; 02055000 9affffeb
.loc_02055004:
	mov      r5, #3                   ; 02055004 0350a0e3
	b        .loc_0205511C            ; 02055008 430000ea
.loc_0205500C:
	mov      r5, #1                   ; 0205500C 0150a0e3
	bl       Timer_02054DF0           ; 02055010 76ffffeb
	cmp      r0, #0                   ; 02055014 000050e3
	bne      .loc_0205511C            ; 02055018 3f00001a
.loc_0205501C:
	mov      r0, #4                   ; 0205501C 0400a0e3
	bl       Sub_02050B04             ; 02055020 b7eeffeb
	b        .loc_02055004            ; 02055024 f6ffffea
.loc_02055028:
	add      r0, sp, #4               ; 02055028 04008de2
	mov      r1, #1                   ; 0205502C 0110a0e3
	bl       Sub_02055B70             ; 02055030 ce0200eb
	cmp      r0, #0                   ; 02055034 000050e3
	bne      .loc_0205504C            ; 02055038 0300001a
	ldr      r0, [sp, #4]             ; 0205503C 04009de5
	cmp      r0, #0x3c                ; 02055040 3c0050e3
	movlo    r5, #2                   ; 02055044 0250a033
	blo      .loc_0205511C            ; 02055048 3300003a
.loc_0205504C:
	ldr      r0, [pc, #0x27c]         ; 0205504C 7c029fe5
	ldr      r0, [r0, #0x48]          ; 02055050 480090e5
	cmp      r0, #0                   ; 02055054 000050e3
	beq      .loc_02055070            ; 02055058 0400000a
	blx      r0                       ; 0205505C 30ff2fe1
	cmp      r0, #0                   ; 02055060 000050e3
	moveq    r0, #1                   ; 02055064 0100a003
	movne    r0, #0                   ; 02055068 0000a013
	b        .loc_02055074            ; 0205506C 000000ea
.loc_02055070:
	mov      r0, #0                   ; 02055070 0000a0e3
.loc_02055074:
	cmp      r0, #0                   ; 02055074 000050e3
	beq      .loc_02055080            ; 02055078 0000000a
	b        .loc_02054FF8            ; 0205507C ddffffea
.loc_02055080:
	bl       Timer_02054DF0           ; 02055080 5affffeb
	cmp      r0, #0                   ; 02055084 000050e3
	bne      .loc_0205511C            ; 02055088 2300001a
	b        .loc_0205501C            ; 0205508C e2ffffea
.loc_02055090:
	add      r0, sp, #4               ; 02055090 04008de2
	mov      r1, #2                   ; 02055094 0210a0e3
	bl       Sub_02055B70             ; 02055098 b40200eb
	cmp      r0, #0                   ; 0205509C 000050e3
	beq      .loc_020550EC            ; 020550A0 1100000a
	ldr      r0, [pc, #0x224]         ; 020550A4 24029fe5
	ldr      r0, [r0, #0x48]          ; 020550A8 480090e5
	cmp      r0, #0                   ; 020550AC 000050e3
	beq      .loc_020550C8            ; 020550B0 0400000a
	blx      r0                       ; 020550B4 30ff2fe1
	cmp      r0, #0                   ; 020550B8 000050e3
	moveq    r0, #1                   ; 020550BC 0100a003
	movne    r0, #0                   ; 020550C0 0000a013
	b        .loc_020550CC            ; 020550C4 000000ea
.loc_020550C8:
	mov      r0, #0                   ; 020550C8 0000a0e3
.loc_020550CC:
	cmp      r0, #0                   ; 020550CC 000050e3
	beq      .loc_020550D8            ; 020550D0 0000000a
	b        .loc_02054FF8            ; 020550D4 c7ffffea
.loc_020550D8:
	mov      r5, #1                   ; 020550D8 0150a0e3
	bl       Timer_02054DF0           ; 020550DC 43ffffeb
	cmp      r0, #0                   ; 020550E0 000050e3
	bne      .loc_0205511C            ; 020550E4 0c00001a
	b        .loc_0205501C            ; 020550E8 cbffffea
.loc_020550EC:
	ldr      r0, [sp, #4]             ; 020550EC 04009de5
	cmp      r0, #0x3c                ; 020550F0 3c0050e3
	bhs      .loc_0205511C            ; 020550F4 0800002a
	mov      r0, #3                   ; 020550F8 0300a0e3
	bl       Sub_02050B04             ; 020550FC 80eeffeb
	mov      r6, #1                   ; 02055100 0160a0e3
	b        .loc_02055114            ; 02055104 020000ea
.loc_02055108:
	mov      r6, #1                   ; 02055108 0160a0e3
	mov      r0, r6                   ; 0205510C 0600a0e1
	bl       Sub_02050B04             ; 02055110 7beeffeb
.loc_02055114:
	str      r6, [sp, #4]             ; 02055114 04608de5
	mov      r5, #0                   ; 02055118 0050a0e3
.loc_0205511C:
	ldr      r0, [pc, #0x1b8]         ; 0205511C b8019fe5
	ldr      r4, [pc, #0x1b8]         ; 02055120 b8419fe5
	mov      r2, #0                   ; 02055124 0020a0e3
	mov      r8, #0xc                 ; 02055128 0c80a0e3
.loc_0205512C:
	mul      r1, r2, r8               ; 0205512C 920801e0
	ldr      r3, [r0, r1]             ; 02055130 013090e7
	add      r1, r0, r1               ; 02055134 011080e0
	cmp      r3, #0                   ; 02055138 000053e3
	ldrhne   r3, [r1, #0xa]           ; 0205513C ba30d111
	add      r2, r2, #1               ; 02055140 012082e2
	subne    r3, r7, r3               ; 02055144 03304710
	lslne    r3, r3, #0x10            ; 02055148 0338a011
	cmpne    r4, r3, asr #16          ; 0205514C 43085411
	movlt    r3, #0                   ; 02055150 0030a0b3
	strlt    r3, [r1]                 ; 02055154 003081b5
	cmp      r2, #8                   ; 02055158 080052e3
	blt      .loc_0205512C            ; 0205515C f2ffffba
	ldr      r0, [pc, #0x168]         ; 02055160 68019fe5
	mov      sb, #1                   ; 02055164 0190a0e3
	ldr      r0, [r0, #0x2c]          ; 02055168 2c0090e5
	mov      r8, #0                   ; 0205516C 0080a0e3
	cmp      r0, #0                   ; 02055170 000050e3
	beq      .loc_02055188            ; 02055174 0300000a
	subs     r6, r6, #1               ; 02055178 016056e2
	bne      .loc_02055188            ; 0205517C 0100001a
	bl       Sub_020516C8             ; 02055180 50f1ffeb
	mov      r6, #0x69                ; 02055184 6960a0e3
.loc_02055188:
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x154]         ; 02055188 54019fe5
	ldr      r4, [r0, #8]             ; 0205518C 084090e5
	cmp      r4, #0                   ; 02055190 000054e3
	beq      .loc_02055238            ; 02055194 2700000a
.loc_02055198:
	ldr      r0, [r4, #0xa4]          ; 02055198 a40094e5
	cmp      r0, #0                   ; 0205519C 000050e3
	ldrne    r1, [r0]                 ; 020551A0 00109015
	cmpne    r1, #0                   ; 020551A4 00005113
	beq      .loc_0205522C            ; 020551A8 1f00000a
	ldrb     r2, [r0, #8]             ; 020551AC 0820d0e5
	cmp      r2, #3                   ; 020551B0 030052e3
	bne      .loc_020551E0            ; 020551B4 0900001a
	ldr      r1, [r0, #0x10]          ; 020551B8 101090e5
	sub      r1, r7, r1               ; 020551BC 011047e0
	cmp      r1, #0x27                ; 020551C0 270051e3
	ble      .loc_020551E0            ; 020551C4 050000da
	strb     sb, [r0, #8]             ; 020551C8 0890c0e5
	ldrh     r1, [r0, #0x1a]          ; 020551CC ba11d0e1
	strh     r1, [r0, #0x18]          ; 020551D0 b811c0e1
	ldr      r1, [r0, #0x20]          ; 020551D4 201090e5
	str      r1, [r0, #0x1c]          ; 020551D8 1c1080e5
	b        .loc_0205522C            ; 020551DC 120000ea
.loc_020551E0:
	cmp      r2, #2                   ; 020551E0 020052e3
	bne      .loc_0205520C            ; 020551E4 0800001a
	ldr      r1, [r0, #0x10]          ; 020551E8 101090e5
	sub      r1, r7, r1               ; 020551EC 011047e0
	cmp      r1, #0x27                ; 020551F0 270051e3
	ble      .loc_0205520C            ; 020551F4 040000da
	ldr      r1, [r0, #4]             ; 020551F8 041090e5
	cmp      r1, #1                   ; 020551FC 010051e3
	bne      .loc_0205522C            ; 02055200 0900001a
	strb     r8, [r0, #8]             ; 02055204 0880c0e5
	b        .loc_02055220            ; 02055208 040000ea
.loc_0205520C:
	cmp      r2, #4                   ; 0205520C 040052e3
	beq      .loc_0205522C            ; 02055210 0500000a
	ldr      r1, [r0, #4]             ; 02055214 041090e5
	cmp      r1, #2                   ; 02055218 020051e3
	bne      .loc_0205522C            ; 0205521C 0200001a
.loc_02055220:
	str      r8, [r0, #4]             ; 02055220 048080e5
	ldr      r0, [r0]                 ; 02055224 000090e5
	bl       Sub_02005764             ; 02055228 4dc1feeb
.loc_0205522C:
	ldr      r4, [r4, #0x68]          ; 0205522C 684094e5
	cmp      r4, #0                   ; 02055230 000054e3
	bne      .loc_02055198            ; 02055234 d7ffff1a
.loc_02055238:
	mov      sl, #0                   ; 02055238 00a0a0e3
	ldr      fp, [pc, #0x8c]          ; 0205523C 8cb09fe5
	ldr      r4, [pc, #0xa0]          ; 02055240 a0409fe5
	mov      sb, sl                   ; 02055244 0a90a0e1
.loc_02055248:
	mov      r0, #0x38                ; 02055248 3800a0e3
	mla      r8, sb, r0, r4           ; 0205524C 994028e0
	ldrh     r0, [r8, #4]             ; 02055250 b400d8e1
	cmp      r0, #0                   ; 02055254 000050e3
	ldrne    r0, [r8, #0x2c]          ; 02055258 2c009815
	subne    r0, r7, r0               ; 0205525C 00004710
	cmpne    r0, #0xef                ; 02055260 ef005013
	ble      .loc_02055278            ; 02055264 030000da
	ldr      r0, [r8, #0x34]          ; 02055268 340098e5
	ldr      r1, [fp, #0x44]          ; 0205526C 44109be5
	blx      r1                       ; 02055270 31ff2fe1
	strh     sl, [r8, #4]             ; 02055274 b4a0c8e1
.loc_02055278:
	add      sb, sb, #1               ; 02055278 019089e2
	cmp      sb, #8                   ; 0205527C 080059e3
	blt      .loc_02055248            ; 02055280 f0ffffba
	mov      r0, r7                   ; 02055284 0700a0e1
	bl       Sub_02076F64             ; 02055288 358700eb
	ldr      r0, [pc, #0x3c]          ; 0205528C 3c009fe5
	ldr      r0, [r0, #0x34]          ; 02055290 340090e5
	cmp      r0, #0                   ; 02055294 000050e3
	beq      .loc_02054F08            ; 02055298 1affff0a
	blx      r0                       ; 0205529C 30ff2fe1
	b        .loc_02054F08            ; 020552A0 18ffffea
.loc_020552A4:
	ldr      r0, [pc, #0x24]          ; 020552A4 24009fe5
	ldr      r0, [r0, #0xc]           ; 020552A8 0c0090e5
	tst      r0, #1                   ; 020552AC 010010e3
	bne      .loc_020552C0            ; 020552B0 0200001a
	cmp      r5, #3                   ; 020552B4 030055e3
	beq      .loc_020552C0            ; 020552B8 0000000a
	bl       Sub_02055C6C             ; 020552BC 6a0200eb
.loc_020552C0:
	bl       Sub_0205429C             ; 020552C0 f5fbffeb
	add      sp, sp, #8               ; 020552C4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020552C8 f88fbde8
	.word    0x02165100          ; 020552CC
	.word    0x02164F88          ; 020552D0
	.word    0x02165600          ; 020552D4
	.word    0x02165480          ; 020552D8
	.word    0x021650A0          ; 020552DC
	.word    0x000003BD          ; 020552E0
	.word    0x0215C1E0          ; 020552E4
	.word    0x02165780          ; 020552E8


Sub_020552EC::
; Contains a loop
; arm at 0x020552EC, 0xF0 bytes
; calls: OsDisableIrq, OsGetTick, Timer_02052C78, Timer_02006D64, Timer_02006CF8, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020552EC f8472de9
	sub      sp, sp, #4               ; 020552F0 04d04de2
	mvn      r5, #0                   ; 020552F4 0050e0e3
	bl       OsDisableIrq             ; 020552F8 fdc7feeb
	mov      r7, r0                   ; 020552FC 0070a0e1
	bl       OsGetTick                ; 02055300 cdc5feeb
	; ptr 0x0215C1E0
	ldr      r1, [pc, #0xc0]          ; 02055304 c0109fe5
	mov      r8, r0                   ; 02055308 0080a0e1
	ldr      r6, [r1, #8]             ; 0205530C 086091e5
	cmp      r6, #0                   ; 02055310 000056e3
	beq      .loc_0205538C            ; 02055314 1c00000a
	ldr      sl, [pc, #0xb0]          ; 02055318 b0a09fe5
	mov      r4, #1                   ; 0205531C 0140a0e3
	mov      sb, #0                   ; 02055320 0090a0e3
.loc_02055324:
	ldr      r0, [r6, #0xa4]          ; 02055324 a40096e5
	cmp      r0, #0                   ; 02055328 000050e3
	ldrne    r1, [r0]                 ; 0205532C 00109015
	cmpne    r1, #0                   ; 02055330 00005113
	beq      .loc_02055380            ; 02055334 1100000a
	ldrb     r1, [r0, #8]             ; 02055338 0810d0e5
	cmp      r1, #4                   ; 0205533C 040051e3
	bne      .loc_02055380            ; 02055340 0e00001a
	ldrb     r1, [r0, #0x32]          ; 02055344 3210d0e5
	cmp      r1, #0                   ; 02055348 000051e3
	beq      .loc_02055380            ; 0205534C 0b00000a
	ldr      r1, [r0, #0x2c]          ; 02055350 2c1090e5
	sub      r2, r8, r1               ; 02055354 012048e0
	cmp      r2, sl                   ; 02055358 0a0052e1
	blo      .loc_0205536C            ; 0205535C 0200003a
	mov      r1, r4                   ; 02055360 0410a0e1
	bl       Timer_02052C78           ; 02055364 43f6ffeb
	b        .loc_02055380            ; 02055368 040000ea
.loc_0205536C:
	subs     r1, sl, r2               ; 0205536C 02105ae0
	rsc      r0, sb, #0               ; 02055370 0000e9e2
	cmp      r0, #0                   ; 02055374 000050e3
	cmpeq    r1, r5                   ; 02055378 05005101
	sublo    r5, sl, r2               ; 0205537C 02504a30
.loc_02055380:
	ldr      r6, [r6, #0x68]          ; 02055380 686096e5
	cmp      r6, #0                   ; 02055384 000056e3
	bne      .loc_02055324            ; 02055388 e5ffff1a
.loc_0205538C:
	cmn      r5, #1                   ; 0205538C 010075e3
	beq      .loc_020553BC            ; 02055390 0900000a
	ldr      r6, [pc, #0x38]          ; 02055394 38609fe5
	mov      r0, r6                   ; 02055398 0600a0e1
	bl       Timer_02006D64           ; 0205539C 70c6feeb
	mov      r4, #0                   ; 020553A0 0040a0e3
	; func pointer
	ldr      r3, [pc, #0x2c]          ; 020553A4 2c309fe5
	mov      r0, r6                   ; 020553A8 0600a0e1
	mov      r1, r5                   ; 020553AC 0510a0e1
	mov      r2, #0                   ; 020553B0 0020a0e3
	str      r4, [sp]                 ; 020553B4 00408de5
	bl       Timer_02006CF8           ; 020553B8 4ec6feeb
.loc_020553BC:
	mov      r0, r7                   ; 020553BC 0700a0e1
	bl       OsRestoreIrq             ; 020553C0 d0c7feeb
	add      sp, sp, #4               ; 020553C4 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020553C8 f887bde8
	.word    0x0215C1E0          ; 020553CC
	.word    0x0001991B          ; 020553D0
	.word    0x02165018          ; 020553D4
	; func pointer -> Thunk_0205541C
	.word    0x0205541C          ; 020553D8


Sub_020553DC::
; Contains a loop
; arm at 0x020553DC, 0x40 bytes
; calls: Sub_02005698, Sub_020552EC, Sub_020056AC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020553DC 38402de9
	ldr      r5, [pc, #0x30]          ; 020553E0 30509fe5
	mov      r0, r5                   ; 020553E4 0500a0e1
	bl       Sub_02005698             ; 020553E8 aac0feeb
	cmp      r0, #0                   ; 020553EC 000050e3
	popne    {r3, r4, r5, pc}         ; 020553F0 3880bd18
	mov      r4, #0                   ; 020553F4 0040a0e3
.loc_020553F8:
	bl       Sub_020552EC             ; 020553F8 bbffffeb
	mov      r0, r4                   ; 020553FC 0400a0e1
	bl       Sub_020056AC             ; 02055400 a9c0feeb
	mov      r0, r5                   ; 02055404 0500a0e1
	bl       Sub_02005698             ; 02055408 a2c0feeb
	cmp      r0, #0                   ; 0205540C 000050e3
	beq      .loc_020553F8            ; 02055410 f8ffff0a
	pop      {r3, r4, r5, pc}         ; 02055414 3880bde8
	.word    0x02165300          ; 02055418


Thunk_0205541C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205541C, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0205541C 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 02055420 04c09fe5
	bx       ip                       ; 02055424 1cff2fe1
	.word    0x02165240          ; 02055428
	; func pointer -> Sub_02005764
	.word    0x02005764          ; 0205542C


Sub_02055430::
; References strings: "NintendoDS"
; arm at 0x02055430, 0x148 bytes
; calls: MiCpuFill8, Sub_02008260
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02055430 f0412de9
	mov      r6, #0xec                ; 02055434 ec60a0e3
	mov      r7, r1                   ; 02055438 0170a0e1
	mov      r2, r6                   ; 0205543C 0620a0e1
	mov      r1, #0                   ; 02055440 0010a0e3
	mov      r8, r0                   ; 02055444 0080a0e1
	bl       MiCpuFill8               ; 02055448 cecafeeb
	mov      r5, #6                   ; 0205544C 0650a0e3
	add      r0, r6, #0x15            ; 02055450 150086e2
	ldr      r3, [pc, #0x108]         ; 02055454 08319fe5
	strh     r0, [r8]                 ; 02055458 b000c8e1
	strb     r5, [r8, #2]             ; 0205545C 0250c8e5
	ldr      r0, [r3, #0x30]          ; 02055460 300093e5
	ldr      r4, [pc, #0xfc]          ; 02055464 fc409fe5
	lsr      r0, r0, #0x10            ; 02055468 2008a0e1
	lsl      r0, r0, #0x10            ; 0205546C 0008a0e1
	lsr      r1, r0, #0x10            ; 02055470 2018a0e1
	lsl      r0, r1, #8               ; 02055474 0104a0e1
	orr      r0, r0, r1, asr #8       ; 02055478 410480e1
	strh     r0, [r8, #4]             ; 0205547C b400c8e1
	ldr      r1, [r3, #0x30]          ; 02055480 301093e5
	mov      r0, r4                   ; 02055484 0400a0e1
	lsl      r1, r1, #0x10            ; 02055488 0118a0e1
	lsr      r2, r1, #0x10            ; 0205548C 2128a0e1
	lsl      r1, r2, #8               ; 02055490 0214a0e1
	orr      r1, r1, r2, asr #8       ; 02055494 421481e1
	strh     r1, [r8, #6]             ; 02055498 b610c8e1
	ldr      r1, [r3, #0x50]          ; 0205549C 501093e5
	mov      r2, r5                   ; 020554A0 0520a0e1
	lsr      r1, r1, #0x10            ; 020554A4 2118a0e1
	lsl      r1, r1, #0x10            ; 020554A8 0118a0e1
	lsr      ip, r1, #0x10            ; 020554AC 21c8a0e1
	lsl      r1, ip, #8               ; 020554B0 0c14a0e1
	orr      r1, r1, ip, asr #8       ; 020554B4 4c1481e1
	strh     r1, [r8, #0xc]           ; 020554B8 bc10c8e1
	ldr      r3, [r3, #0x50]          ; 020554BC 503093e5
	add      r1, r8, #0x1c            ; 020554C0 1c1088e2
	lsl      r3, r3, #0x10            ; 020554C4 0338a0e1
	lsr      ip, r3, #0x10            ; 020554C8 23c8a0e1
	lsl      r3, ip, #8               ; 020554CC 0c34a0e1
	orr      r3, r3, ip, asr #8       ; 020554D0 4c3483e1
	strh     r3, [r8, #0xe]           ; 020554D4 be30c8e1
	bl       Sub_02008260             ; 020554D8 60cbfeeb
	ldr      r0, [pc, #0x88]          ; 020554DC 88009fe5
	ldr      r2, [pc, #0x88]          ; 020554E0 88209fe5
	strh     r0, [r8, #0xec]          ; 020554E4 bc0ec8e1
	add      r0, r6, #0x49            ; 020554E8 490086e2
	mov      r1, #0x3d                ; 020554EC 3d10a0e3
	strh     r2, [r8, #0xee]          ; 020554F0 be2ec8e1
	mov      r3, #7                   ; 020554F4 0730a0e3
	strh     r0, [r8, #0xf0]          ; 020554F8 b00fc8e1
	mov      r6, #1                   ; 020554FC 0160a0e3
	strb     r7, [r8, #0xf2]          ; 02055500 f270c8e5
	mov      r0, r4                   ; 02055504 0400a0e1
	mov      r2, r5                   ; 02055508 0520a0e1
	strb     r1, [r8, #0xf3]          ; 0205550C f310c8e5
	add      r1, r8, #0xf6            ; 02055510 f61088e2
	strb     r3, [r8, #0xf4]          ; 02055514 f430c8e5
	strb     r6, [r8, #0xf5]          ; 02055518 f560c8e5
	bl       Sub_02008260             ; 0205551C 4fcbfeeb
	mov      r0, #0xc                 ; 02055520 0c00a0e3
	strb     r0, [r8, #0xfc]          ; 02055524 fc00c8e5
	mov      r2, #0xa                 ; 02055528 0a20a0e3
	strb     r2, [r8, #0xfd]          ; 0205552C fd20c8e5
	; string "NintendoDS"
	ldr      r0, [pc, #0x3c]          ; 02055530 3c009fe5
	add      r1, r8, #0xfe            ; 02055534 fe1088e2
	bl       Sub_02008260             ; 02055538 48cbfeeb
	strb     r6, [r8, #0x10a]         ; 0205553C 0a61c8e5
	mov      r1, #3                   ; 02055540 0310a0e3
	strb     r5, [r8, #0x10c]         ; 02055544 0c51c8e5
	add      r0, r8, #0xd             ; 02055548 0d0088e2
	add      r0, r0, #0x100           ; 0205554C 010c80e2
	strb     r1, [r8, #0x109]         ; 02055550 0911c8e5
	strb     r1, [r8, #0x10b]         ; 02055554 0b11c8e5
	mov      r1, #0x37                ; 02055558 3710a0e3
	strb     r1, [r8, #0x108]         ; 0205555C 0811c8e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02055560 f081bde8
	.word    0x02164F88          ; 02055564
	.word    0x02164FF0          ; 02055568
	.word    0x00008263          ; 0205556C
	.word    0x00006353          ; 02055570
	; ptr to string "NintendoDS"
	.word    0x0215009C          ; 02055574


Sub_02055578::
; General logic (not yet identified)
; arm at 0x02055578, 0x34 bytes
; calls: MiCpuFill8
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02055578 38402de9
	mov      ip, r0                   ; 0205557C 00c0a0e1
	mov      r5, r2                   ; 02055580 0250a0e1
	cmp      r3, r1                   ; 02055584 010053e1
	bhs      .loc_020555A4            ; 02055588 0500002a
	sub      r4, r1, r3               ; 0205558C 034041e0
	mov      r0, r5                   ; 02055590 0500a0e1
	mov      r1, ip                   ; 02055594 0c10a0e1
	mov      r2, r4                   ; 02055598 0420a0e1
	bl       MiCpuFill8               ; 0205559C 79cafeeb
	add      r5, r5, r4               ; 020555A0 045085e0
.loc_020555A4:
	mov      r0, r5                   ; 020555A4 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020555A8 3880bde8

