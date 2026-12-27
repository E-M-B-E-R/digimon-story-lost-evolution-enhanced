; display/display_0207BAD0.s  0x0207BAD0-0x0207CB94  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_0207BAD0::
; General logic (not yet identified)
; arm at 0x0207BAD0, 0xA8 bytes, class: display
; calls: Display_020023F8, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207BAD0 f8412de9
	sub      sp, sp, #4               ; 0207BAD4 04d04de2
	mov      r5, r0                   ; 0207BAD8 0050a0e1
	mov      r8, r1                   ; 0207BADC 0180a0e1
	mov      r6, r2                   ; 0207BAE0 0260a0e1
	bl       Display_020023F8         ; 0207BAE4 431afeeb
	and      r7, r6, #1               ; 0207BAE8 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207BAEC 80109fe5
	mov      r4, r0                   ; 0207BAF0 0040a0e1
	and      r5, r5, #0xff            ; 0207BAF4 ff5005e2
	subs     r6, r6, r7               ; 0207BAF8 076056e0
	ldr      r0, [r1]                 ; 0207BAFC 000091e5
	beq      .loc_0207BB48            ; 0207BB00 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207BB04 051485e1
	lsl      r1, r1, #0x10            ; 0207BB08 0118a0e1
	cmn      r0, #1                   ; 0207BB0C 010070e3
	lsr      r2, r1, #0x10            ; 0207BB10 2128a0e1
	beq      .loc_0207BB38            ; 0207BB14 0700000a
	cmp      r6, #0x1c                ; 0207BB18 1c0056e3
	bls      .loc_0207BB38            ; 0207BB1C 0500009a
	mov      ip, #1                   ; 0207BB20 01c0a0e3
	mov      r3, r6                   ; 0207BB24 0630a0e1
	add      r1, r4, r8               ; 0207BB28 081084e0
	str      ip, [sp]                 ; 0207BB2C 00c08de5
	bl       CacheMpu_02007920        ; 0207BB30 7a2ffeeb
	b        .loc_0207BB48            ; 0207BB34 030000ea
.loc_0207BB38:
	mov      r0, r2                   ; 0207BB38 0200a0e1
	mov      r2, r6                   ; 0207BB3C 0620a0e1
	add      r1, r4, r8               ; 0207BB40 081084e0
	bl       Memset_02007E90          ; 0207BB44 d130feeb
.loc_0207BB48:
	cmp      r7, #0                   ; 0207BB48 000057e3
	addeq    sp, sp, #4               ; 0207BB4C 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207BB50 f881bd08
	add      r2, r4, r8               ; 0207BB54 082084e0
	add      r0, r6, #1               ; 0207BB58 010086e2
	mov      r1, r5                   ; 0207BB5C 0510a0e1
	add      r0, r2, r0               ; 0207BB60 000082e0
	mov      r2, #1                   ; 0207BB64 0120a0e3
	bl       MiCpuFill8               ; 0207BB68 0631feeb
	add      sp, sp, #4               ; 0207BB6C 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207BB70 f881bde8
	.word    0x021460E4          ; 0207BB74


Display_0207BB78::
; General logic (not yet identified)
; arm at 0x0207BB78, 0xA8 bytes, class: display
; calls: Display_02002360, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207BB78 f8412de9
	sub      sp, sp, #4               ; 0207BB7C 04d04de2
	mov      r5, r0                   ; 0207BB80 0050a0e1
	mov      r8, r1                   ; 0207BB84 0180a0e1
	mov      r6, r2                   ; 0207BB88 0260a0e1
	bl       Display_02002360         ; 0207BB8C f319feeb
	and      r7, r6, #1               ; 0207BB90 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207BB94 80109fe5
	mov      r4, r0                   ; 0207BB98 0040a0e1
	and      r5, r5, #0xff            ; 0207BB9C ff5005e2
	subs     r6, r6, r7               ; 0207BBA0 076056e0
	ldr      r0, [r1]                 ; 0207BBA4 000091e5
	beq      .loc_0207BBF0            ; 0207BBA8 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207BBAC 051485e1
	lsl      r1, r1, #0x10            ; 0207BBB0 0118a0e1
	cmn      r0, #1                   ; 0207BBB4 010070e3
	lsr      r2, r1, #0x10            ; 0207BBB8 2128a0e1
	beq      .loc_0207BBE0            ; 0207BBBC 0700000a
	cmp      r6, #0x1c                ; 0207BBC0 1c0056e3
	bls      .loc_0207BBE0            ; 0207BBC4 0500009a
	mov      ip, #1                   ; 0207BBC8 01c0a0e3
	mov      r3, r6                   ; 0207BBCC 0630a0e1
	add      r1, r4, r8               ; 0207BBD0 081084e0
	str      ip, [sp]                 ; 0207BBD4 00c08de5
	bl       CacheMpu_02007920        ; 0207BBD8 502ffeeb
	b        .loc_0207BBF0            ; 0207BBDC 030000ea
.loc_0207BBE0:
	mov      r0, r2                   ; 0207BBE0 0200a0e1
	mov      r2, r6                   ; 0207BBE4 0620a0e1
	add      r1, r4, r8               ; 0207BBE8 081084e0
	bl       Memset_02007E90          ; 0207BBEC a730feeb
.loc_0207BBF0:
	cmp      r7, #0                   ; 0207BBF0 000057e3
	addeq    sp, sp, #4               ; 0207BBF4 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207BBF8 f881bd08
	add      r2, r4, r8               ; 0207BBFC 082084e0
	add      r0, r6, #1               ; 0207BC00 010086e2
	mov      r1, r5                   ; 0207BC04 0510a0e1
	add      r0, r2, r0               ; 0207BC08 000082e0
	mov      r2, #1                   ; 0207BC0C 0120a0e3
	bl       MiCpuFill8               ; 0207BC10 dc30feeb
	add      sp, sp, #4               ; 0207BC14 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207BC18 f881bde8
	.word    0x021460E4          ; 0207BC1C


Display_0207BC20::
; General logic (not yet identified)
; arm at 0x0207BC20, 0xA8 bytes, class: display
; calls: Display_020022F0, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207BC20 f8412de9
	sub      sp, sp, #4               ; 0207BC24 04d04de2
	mov      r5, r0                   ; 0207BC28 0050a0e1
	mov      r8, r1                   ; 0207BC2C 0180a0e1
	mov      r6, r2                   ; 0207BC30 0260a0e1
	bl       Display_020022F0         ; 0207BC34 ad19feeb
	and      r7, r6, #1               ; 0207BC38 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207BC3C 80109fe5
	mov      r4, r0                   ; 0207BC40 0040a0e1
	and      r5, r5, #0xff            ; 0207BC44 ff5005e2
	subs     r6, r6, r7               ; 0207BC48 076056e0
	ldr      r0, [r1]                 ; 0207BC4C 000091e5
	beq      .loc_0207BC98            ; 0207BC50 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207BC54 051485e1
	lsl      r1, r1, #0x10            ; 0207BC58 0118a0e1
	cmn      r0, #1                   ; 0207BC5C 010070e3
	lsr      r2, r1, #0x10            ; 0207BC60 2128a0e1
	beq      .loc_0207BC88            ; 0207BC64 0700000a
	cmp      r6, #0x1c                ; 0207BC68 1c0056e3
	bls      .loc_0207BC88            ; 0207BC6C 0500009a
	mov      ip, #1                   ; 0207BC70 01c0a0e3
	mov      r3, r6                   ; 0207BC74 0630a0e1
	add      r1, r4, r8               ; 0207BC78 081084e0
	str      ip, [sp]                 ; 0207BC7C 00c08de5
	bl       CacheMpu_02007920        ; 0207BC80 262ffeeb
	b        .loc_0207BC98            ; 0207BC84 030000ea
.loc_0207BC88:
	mov      r0, r2                   ; 0207BC88 0200a0e1
	mov      r2, r6                   ; 0207BC8C 0620a0e1
	add      r1, r4, r8               ; 0207BC90 081084e0
	bl       Memset_02007E90          ; 0207BC94 7d30feeb
.loc_0207BC98:
	cmp      r7, #0                   ; 0207BC98 000057e3
	addeq    sp, sp, #4               ; 0207BC9C 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207BCA0 f881bd08
	add      r2, r4, r8               ; 0207BCA4 082084e0
	add      r0, r6, #1               ; 0207BCA8 010086e2
	mov      r1, r5                   ; 0207BCAC 0510a0e1
	add      r0, r2, r0               ; 0207BCB0 000082e0
	mov      r2, #1                   ; 0207BCB4 0120a0e3
	bl       MiCpuFill8               ; 0207BCB8 b230feeb
	add      sp, sp, #4               ; 0207BCBC 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207BCC0 f881bde8
	.word    0x021460E4          ; 0207BCC4


Display_0207BCC8::
; General logic (not yet identified)
; arm at 0x0207BCC8, 0xA8 bytes, class: display
; calls: Display_0200229C, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207BCC8 f8412de9
	sub      sp, sp, #4               ; 0207BCCC 04d04de2
	mov      r5, r0                   ; 0207BCD0 0050a0e1
	mov      r8, r1                   ; 0207BCD4 0180a0e1
	mov      r6, r2                   ; 0207BCD8 0260a0e1
	bl       Display_0200229C         ; 0207BCDC 6e19feeb
	and      r7, r6, #1               ; 0207BCE0 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207BCE4 80109fe5
	mov      r4, r0                   ; 0207BCE8 0040a0e1
	and      r5, r5, #0xff            ; 0207BCEC ff5005e2
	subs     r6, r6, r7               ; 0207BCF0 076056e0
	ldr      r0, [r1]                 ; 0207BCF4 000091e5
	beq      .loc_0207BD40            ; 0207BCF8 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207BCFC 051485e1
	lsl      r1, r1, #0x10            ; 0207BD00 0118a0e1
	cmn      r0, #1                   ; 0207BD04 010070e3
	lsr      r2, r1, #0x10            ; 0207BD08 2128a0e1
	beq      .loc_0207BD30            ; 0207BD0C 0700000a
	cmp      r6, #0x1c                ; 0207BD10 1c0056e3
	bls      .loc_0207BD30            ; 0207BD14 0500009a
	mov      ip, #1                   ; 0207BD18 01c0a0e3
	mov      r3, r6                   ; 0207BD1C 0630a0e1
	add      r1, r4, r8               ; 0207BD20 081084e0
	str      ip, [sp]                 ; 0207BD24 00c08de5
	bl       CacheMpu_02007920        ; 0207BD28 fc2efeeb
	b        .loc_0207BD40            ; 0207BD2C 030000ea
.loc_0207BD30:
	mov      r0, r2                   ; 0207BD30 0200a0e1
	mov      r2, r6                   ; 0207BD34 0620a0e1
	add      r1, r4, r8               ; 0207BD38 081084e0
	bl       Memset_02007E90          ; 0207BD3C 5330feeb
.loc_0207BD40:
	cmp      r7, #0                   ; 0207BD40 000057e3
	addeq    sp, sp, #4               ; 0207BD44 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207BD48 f881bd08
	add      r2, r4, r8               ; 0207BD4C 082084e0
	add      r0, r6, #1               ; 0207BD50 010086e2
	mov      r1, r5                   ; 0207BD54 0510a0e1
	add      r0, r2, r0               ; 0207BD58 000082e0
	mov      r2, #1                   ; 0207BD5C 0120a0e3
	bl       MiCpuFill8               ; 0207BD60 8830feeb
	add      sp, sp, #4               ; 0207BD64 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207BD68 f881bde8
	.word    0x021460E4          ; 0207BD6C


Display_0207BD70::
; General logic (not yet identified)
; arm at 0x0207BD70, 0xA8 bytes, class: display
; calls: Display_020023A0, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207BD70 f8412de9
	sub      sp, sp, #4               ; 0207BD74 04d04de2
	mov      r5, r0                   ; 0207BD78 0050a0e1
	mov      r8, r1                   ; 0207BD7C 0180a0e1
	mov      r6, r2                   ; 0207BD80 0260a0e1
	bl       Display_020023A0         ; 0207BD84 8519feeb
	and      r7, r6, #1               ; 0207BD88 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207BD8C 80109fe5
	mov      r4, r0                   ; 0207BD90 0040a0e1
	and      r5, r5, #0xff            ; 0207BD94 ff5005e2
	subs     r6, r6, r7               ; 0207BD98 076056e0
	ldr      r0, [r1]                 ; 0207BD9C 000091e5
	beq      .loc_0207BDE8            ; 0207BDA0 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207BDA4 051485e1
	lsl      r1, r1, #0x10            ; 0207BDA8 0118a0e1
	cmn      r0, #1                   ; 0207BDAC 010070e3
	lsr      r2, r1, #0x10            ; 0207BDB0 2128a0e1
	beq      .loc_0207BDD8            ; 0207BDB4 0700000a
	cmp      r6, #0x1c                ; 0207BDB8 1c0056e3
	bls      .loc_0207BDD8            ; 0207BDBC 0500009a
	mov      ip, #1                   ; 0207BDC0 01c0a0e3
	mov      r3, r6                   ; 0207BDC4 0630a0e1
	add      r1, r4, r8               ; 0207BDC8 081084e0
	str      ip, [sp]                 ; 0207BDCC 00c08de5
	bl       CacheMpu_02007920        ; 0207BDD0 d22efeeb
	b        .loc_0207BDE8            ; 0207BDD4 030000ea
.loc_0207BDD8:
	mov      r0, r2                   ; 0207BDD8 0200a0e1
	mov      r2, r6                   ; 0207BDDC 0620a0e1
	add      r1, r4, r8               ; 0207BDE0 081084e0
	bl       Memset_02007E90          ; 0207BDE4 2930feeb
.loc_0207BDE8:
	cmp      r7, #0                   ; 0207BDE8 000057e3
	addeq    sp, sp, #4               ; 0207BDEC 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207BDF0 f881bd08
	add      r2, r4, r8               ; 0207BDF4 082084e0
	add      r0, r6, #1               ; 0207BDF8 010086e2
	mov      r1, r5                   ; 0207BDFC 0510a0e1
	add      r0, r2, r0               ; 0207BE00 000082e0
	mov      r2, #1                   ; 0207BE04 0120a0e3
	bl       MiCpuFill8               ; 0207BE08 5e30feeb
	add      sp, sp, #4               ; 0207BE0C 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207BE10 f881bde8
	.word    0x021460E4          ; 0207BE14


Display_0207BE18::
; General logic (not yet identified)
; arm at 0x0207BE18, 0xA8 bytes, class: display
; calls: Display_02002310, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207BE18 f8412de9
	sub      sp, sp, #4               ; 0207BE1C 04d04de2
	mov      r5, r0                   ; 0207BE20 0050a0e1
	mov      r8, r1                   ; 0207BE24 0180a0e1
	mov      r6, r2                   ; 0207BE28 0260a0e1
	bl       Display_02002310         ; 0207BE2C 3719feeb
	and      r7, r6, #1               ; 0207BE30 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207BE34 80109fe5
	mov      r4, r0                   ; 0207BE38 0040a0e1
	and      r5, r5, #0xff            ; 0207BE3C ff5005e2
	subs     r6, r6, r7               ; 0207BE40 076056e0
	ldr      r0, [r1]                 ; 0207BE44 000091e5
	beq      .loc_0207BE90            ; 0207BE48 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207BE4C 051485e1
	lsl      r1, r1, #0x10            ; 0207BE50 0118a0e1
	cmn      r0, #1                   ; 0207BE54 010070e3
	lsr      r2, r1, #0x10            ; 0207BE58 2128a0e1
	beq      .loc_0207BE80            ; 0207BE5C 0700000a
	cmp      r6, #0x1c                ; 0207BE60 1c0056e3
	bls      .loc_0207BE80            ; 0207BE64 0500009a
	mov      ip, #1                   ; 0207BE68 01c0a0e3
	mov      r3, r6                   ; 0207BE6C 0630a0e1
	add      r1, r4, r8               ; 0207BE70 081084e0
	str      ip, [sp]                 ; 0207BE74 00c08de5
	bl       CacheMpu_02007920        ; 0207BE78 a82efeeb
	b        .loc_0207BE90            ; 0207BE7C 030000ea
.loc_0207BE80:
	mov      r0, r2                   ; 0207BE80 0200a0e1
	mov      r2, r6                   ; 0207BE84 0620a0e1
	add      r1, r4, r8               ; 0207BE88 081084e0
	bl       Memset_02007E90          ; 0207BE8C ff2ffeeb
.loc_0207BE90:
	cmp      r7, #0                   ; 0207BE90 000057e3
	addeq    sp, sp, #4               ; 0207BE94 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207BE98 f881bd08
	add      r2, r4, r8               ; 0207BE9C 082084e0
	add      r0, r6, #1               ; 0207BEA0 010086e2
	mov      r1, r5                   ; 0207BEA4 0510a0e1
	add      r0, r2, r0               ; 0207BEA8 000082e0
	mov      r2, #1                   ; 0207BEAC 0120a0e3
	bl       MiCpuFill8               ; 0207BEB0 3430feeb
	add      sp, sp, #4               ; 0207BEB4 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207BEB8 f881bde8
	.word    0x021460E4          ; 0207BEBC


Display_0207BEC0::
; General logic (not yet identified)
; arm at 0x0207BEC0, 0xA8 bytes, class: display
; calls: Display_020022BC, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207BEC0 f8412de9
	sub      sp, sp, #4               ; 0207BEC4 04d04de2
	mov      r5, r0                   ; 0207BEC8 0050a0e1
	mov      r8, r1                   ; 0207BECC 0180a0e1
	mov      r6, r2                   ; 0207BED0 0260a0e1
	bl       Display_020022BC         ; 0207BED4 f818feeb
	and      r7, r6, #1               ; 0207BED8 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207BEDC 80109fe5
	mov      r4, r0                   ; 0207BEE0 0040a0e1
	and      r5, r5, #0xff            ; 0207BEE4 ff5005e2
	subs     r6, r6, r7               ; 0207BEE8 076056e0
	ldr      r0, [r1]                 ; 0207BEEC 000091e5
	beq      .loc_0207BF38            ; 0207BEF0 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207BEF4 051485e1
	lsl      r1, r1, #0x10            ; 0207BEF8 0118a0e1
	cmn      r0, #1                   ; 0207BEFC 010070e3
	lsr      r2, r1, #0x10            ; 0207BF00 2128a0e1
	beq      .loc_0207BF28            ; 0207BF04 0700000a
	cmp      r6, #0x1c                ; 0207BF08 1c0056e3
	bls      .loc_0207BF28            ; 0207BF0C 0500009a
	mov      ip, #1                   ; 0207BF10 01c0a0e3
	mov      r3, r6                   ; 0207BF14 0630a0e1
	add      r1, r4, r8               ; 0207BF18 081084e0
	str      ip, [sp]                 ; 0207BF1C 00c08de5
	bl       CacheMpu_02007920        ; 0207BF20 7e2efeeb
	b        .loc_0207BF38            ; 0207BF24 030000ea
.loc_0207BF28:
	mov      r0, r2                   ; 0207BF28 0200a0e1
	mov      r2, r6                   ; 0207BF2C 0620a0e1
	add      r1, r4, r8               ; 0207BF30 081084e0
	bl       Memset_02007E90          ; 0207BF34 d52ffeeb
.loc_0207BF38:
	cmp      r7, #0                   ; 0207BF38 000057e3
	addeq    sp, sp, #4               ; 0207BF3C 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207BF40 f881bd08
	add      r2, r4, r8               ; 0207BF44 082084e0
	add      r0, r6, #1               ; 0207BF48 010086e2
	mov      r1, r5                   ; 0207BF4C 0510a0e1
	add      r0, r2, r0               ; 0207BF50 000082e0
	mov      r2, #1                   ; 0207BF54 0120a0e3
	bl       MiCpuFill8               ; 0207BF58 0a30feeb
	add      sp, sp, #4               ; 0207BF5C 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207BF60 f881bde8
	.word    0x021460E4          ; 0207BF64


Display_0207BF68::
; General logic (not yet identified)
; arm at 0x0207BF68, 0xA8 bytes, class: display
; calls: Display_02002268, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207BF68 f8412de9
	sub      sp, sp, #4               ; 0207BF6C 04d04de2
	mov      r5, r0                   ; 0207BF70 0050a0e1
	mov      r8, r1                   ; 0207BF74 0180a0e1
	mov      r6, r2                   ; 0207BF78 0260a0e1
	bl       Display_02002268         ; 0207BF7C b918feeb
	and      r7, r6, #1               ; 0207BF80 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207BF84 80109fe5
	mov      r4, r0                   ; 0207BF88 0040a0e1
	and      r5, r5, #0xff            ; 0207BF8C ff5005e2
	subs     r6, r6, r7               ; 0207BF90 076056e0
	ldr      r0, [r1]                 ; 0207BF94 000091e5
	beq      .loc_0207BFE0            ; 0207BF98 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207BF9C 051485e1
	lsl      r1, r1, #0x10            ; 0207BFA0 0118a0e1
	cmn      r0, #1                   ; 0207BFA4 010070e3
	lsr      r2, r1, #0x10            ; 0207BFA8 2128a0e1
	beq      .loc_0207BFD0            ; 0207BFAC 0700000a
	cmp      r6, #0x1c                ; 0207BFB0 1c0056e3
	bls      .loc_0207BFD0            ; 0207BFB4 0500009a
	mov      ip, #1                   ; 0207BFB8 01c0a0e3
	mov      r3, r6                   ; 0207BFBC 0630a0e1
	add      r1, r4, r8               ; 0207BFC0 081084e0
	str      ip, [sp]                 ; 0207BFC4 00c08de5
	bl       CacheMpu_02007920        ; 0207BFC8 542efeeb
	b        .loc_0207BFE0            ; 0207BFCC 030000ea
.loc_0207BFD0:
	mov      r0, r2                   ; 0207BFD0 0200a0e1
	mov      r2, r6                   ; 0207BFD4 0620a0e1
	add      r1, r4, r8               ; 0207BFD8 081084e0
	bl       Memset_02007E90          ; 0207BFDC ab2ffeeb
.loc_0207BFE0:
	cmp      r7, #0                   ; 0207BFE0 000057e3
	addeq    sp, sp, #4               ; 0207BFE4 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207BFE8 f881bd08
	add      r2, r4, r8               ; 0207BFEC 082084e0
	add      r0, r6, #1               ; 0207BFF0 010086e2
	mov      r1, r5                   ; 0207BFF4 0510a0e1
	add      r0, r2, r0               ; 0207BFF8 000082e0
	mov      r2, #1                   ; 0207BFFC 0120a0e3
	bl       MiCpuFill8               ; 0207C000 e02ffeeb
	add      sp, sp, #4               ; 0207C004 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207C008 f881bde8
	.word    0x021460E4          ; 0207C00C


Display_0207C010::
; General logic (not yet identified)
; arm at 0x0207C010, 0x74 bytes, class: display
; calls: Display_020021F4, CacheMpu_02007920, Memset_02007E90
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0207C010 78402de9
	sub      sp, sp, #4               ; 0207C014 04d04de2
	mov      r6, r0                   ; 0207C018 0060a0e1
	mov      r5, r1                   ; 0207C01C 0150a0e1
	mov      r4, r2                   ; 0207C020 0240a0e1
	bl       Display_020021F4         ; 0207C024 7218feeb
	lsl      r1, r6, #0x10            ; 0207C028 0618a0e1
	; ptr 0x021460E4
	ldr      r2, [pc, #0x4c]          ; 0207C02C 4c209fe5
	mov      lr, r0                   ; 0207C030 00e0a0e1
	ldr      r0, [r2]                 ; 0207C034 000092e5
	lsr      r2, r1, #0x10            ; 0207C038 2128a0e1
	cmn      r0, #1                   ; 0207C03C 010070e3
	beq      .loc_0207C068            ; 0207C040 0800000a
	cmp      r4, #0x1c                ; 0207C044 1c0054e3
	bls      .loc_0207C068            ; 0207C048 0600009a
	mov      ip, #1                   ; 0207C04C 01c0a0e3
	mov      r3, r4                   ; 0207C050 0430a0e1
	add      r1, lr, r5               ; 0207C054 05108ee0
	str      ip, [sp]                 ; 0207C058 00c08de5
	bl       CacheMpu_02007920        ; 0207C05C 2f2efeeb
	add      sp, sp, #4               ; 0207C060 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C064 7880bde8
.loc_0207C068:
	mov      r0, r2                   ; 0207C068 0200a0e1
	mov      r2, r4                   ; 0207C06C 0420a0e1
	add      r1, lr, r5               ; 0207C070 05108ee0
	bl       Memset_02007E90          ; 0207C074 852ffeeb
	add      sp, sp, #4               ; 0207C078 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C07C 7880bde8
	.word    0x021460E4          ; 0207C080


Display_0207C084::
; General logic (not yet identified)
; arm at 0x0207C084, 0x74 bytes, class: display
; calls: Display_020020FC, CacheMpu_02007920, Memset_02007E90
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0207C084 78402de9
	sub      sp, sp, #4               ; 0207C088 04d04de2
	mov      r6, r0                   ; 0207C08C 0060a0e1
	mov      r5, r1                   ; 0207C090 0150a0e1
	mov      r4, r2                   ; 0207C094 0240a0e1
	bl       Display_020020FC         ; 0207C098 1718feeb
	lsl      r1, r6, #0x10            ; 0207C09C 0618a0e1
	; ptr 0x021460E4
	ldr      r2, [pc, #0x4c]          ; 0207C0A0 4c209fe5
	mov      lr, r0                   ; 0207C0A4 00e0a0e1
	ldr      r0, [r2]                 ; 0207C0A8 000092e5
	lsr      r2, r1, #0x10            ; 0207C0AC 2128a0e1
	cmn      r0, #1                   ; 0207C0B0 010070e3
	beq      .loc_0207C0DC            ; 0207C0B4 0800000a
	cmp      r4, #0x1c                ; 0207C0B8 1c0054e3
	bls      .loc_0207C0DC            ; 0207C0BC 0600009a
	mov      ip, #1                   ; 0207C0C0 01c0a0e3
	mov      r3, r4                   ; 0207C0C4 0430a0e1
	add      r1, lr, r5               ; 0207C0C8 05108ee0
	str      ip, [sp]                 ; 0207C0CC 00c08de5
	bl       CacheMpu_02007920        ; 0207C0D0 122efeeb
	add      sp, sp, #4               ; 0207C0D4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C0D8 7880bde8
.loc_0207C0DC:
	mov      r0, r2                   ; 0207C0DC 0200a0e1
	mov      r2, r4                   ; 0207C0E0 0420a0e1
	add      r1, lr, r5               ; 0207C0E4 05108ee0
	bl       Memset_02007E90          ; 0207C0E8 682ffeeb
	add      sp, sp, #4               ; 0207C0EC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C0F0 7880bde8
	.word    0x021460E4          ; 0207C0F4


Display_0207C0F8::
; General logic (not yet identified)
; arm at 0x0207C0F8, 0x74 bytes, class: display
; calls: Display_02002058, CacheMpu_02007920, Memset_02007E90
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0207C0F8 78402de9
	sub      sp, sp, #4               ; 0207C0FC 04d04de2
	mov      r6, r0                   ; 0207C100 0060a0e1
	mov      r5, r1                   ; 0207C104 0150a0e1
	mov      r4, r2                   ; 0207C108 0240a0e1
	bl       Display_02002058         ; 0207C10C d117feeb
	lsl      r1, r6, #0x10            ; 0207C110 0618a0e1
	; ptr 0x021460E4
	ldr      r2, [pc, #0x4c]          ; 0207C114 4c209fe5
	mov      lr, r0                   ; 0207C118 00e0a0e1
	ldr      r0, [r2]                 ; 0207C11C 000092e5
	lsr      r2, r1, #0x10            ; 0207C120 2128a0e1
	cmn      r0, #1                   ; 0207C124 010070e3
	beq      .loc_0207C150            ; 0207C128 0800000a
	cmp      r4, #0x1c                ; 0207C12C 1c0054e3
	bls      .loc_0207C150            ; 0207C130 0600009a
	mov      ip, #1                   ; 0207C134 01c0a0e3
	mov      r3, r4                   ; 0207C138 0430a0e1
	add      r1, lr, r5               ; 0207C13C 05108ee0
	str      ip, [sp]                 ; 0207C140 00c08de5
	bl       CacheMpu_02007920        ; 0207C144 f52dfeeb
	add      sp, sp, #4               ; 0207C148 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C14C 7880bde8
.loc_0207C150:
	mov      r0, r2                   ; 0207C150 0200a0e1
	mov      r2, r4                   ; 0207C154 0420a0e1
	add      r1, lr, r5               ; 0207C158 05108ee0
	bl       Memset_02007E90          ; 0207C15C 4b2ffeeb
	add      sp, sp, #4               ; 0207C160 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C164 7880bde8
	.word    0x021460E4          ; 0207C168


Display_0207C16C::
; General logic (not yet identified)
; arm at 0x0207C16C, 0x74 bytes, class: display
; calls: Display_02002004, CacheMpu_02007920, Memset_02007E90
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0207C16C 78402de9
	sub      sp, sp, #4               ; 0207C170 04d04de2
	mov      r6, r0                   ; 0207C174 0060a0e1
	mov      r5, r1                   ; 0207C178 0150a0e1
	mov      r4, r2                   ; 0207C17C 0240a0e1
	bl       Display_02002004         ; 0207C180 9f17feeb
	lsl      r1, r6, #0x10            ; 0207C184 0618a0e1
	; ptr 0x021460E4
	ldr      r2, [pc, #0x4c]          ; 0207C188 4c209fe5
	mov      lr, r0                   ; 0207C18C 00e0a0e1
	ldr      r0, [r2]                 ; 0207C190 000092e5
	lsr      r2, r1, #0x10            ; 0207C194 2128a0e1
	cmn      r0, #1                   ; 0207C198 010070e3
	beq      .loc_0207C1C4            ; 0207C19C 0800000a
	cmp      r4, #0x1c                ; 0207C1A0 1c0054e3
	bls      .loc_0207C1C4            ; 0207C1A4 0600009a
	mov      ip, #1                   ; 0207C1A8 01c0a0e3
	mov      r3, r4                   ; 0207C1AC 0430a0e1
	add      r1, lr, r5               ; 0207C1B0 05108ee0
	str      ip, [sp]                 ; 0207C1B4 00c08de5
	bl       CacheMpu_02007920        ; 0207C1B8 d82dfeeb
	add      sp, sp, #4               ; 0207C1BC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C1C0 7880bde8
.loc_0207C1C4:
	mov      r0, r2                   ; 0207C1C4 0200a0e1
	mov      r2, r4                   ; 0207C1C8 0420a0e1
	add      r1, lr, r5               ; 0207C1CC 05108ee0
	bl       Memset_02007E90          ; 0207C1D0 2e2ffeeb
	add      sp, sp, #4               ; 0207C1D4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C1D8 7880bde8
	.word    0x021460E4          ; 0207C1DC


Display_0207C1E0::
; General logic (not yet identified)
; arm at 0x0207C1E0, 0x74 bytes, class: display
; calls: Display_02002170, CacheMpu_02007920, Memset_02007E90
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0207C1E0 78402de9
	sub      sp, sp, #4               ; 0207C1E4 04d04de2
	mov      r6, r0                   ; 0207C1E8 0060a0e1
	mov      r5, r1                   ; 0207C1EC 0150a0e1
	mov      r4, r2                   ; 0207C1F0 0240a0e1
	bl       Display_02002170         ; 0207C1F4 dd17feeb
	lsl      r1, r6, #0x10            ; 0207C1F8 0618a0e1
	; ptr 0x021460E4
	ldr      r2, [pc, #0x4c]          ; 0207C1FC 4c209fe5
	mov      lr, r0                   ; 0207C200 00e0a0e1
	ldr      r0, [r2]                 ; 0207C204 000092e5
	lsr      r2, r1, #0x10            ; 0207C208 2128a0e1
	cmn      r0, #1                   ; 0207C20C 010070e3
	beq      .loc_0207C238            ; 0207C210 0800000a
	cmp      r4, #0x1c                ; 0207C214 1c0054e3
	bls      .loc_0207C238            ; 0207C218 0600009a
	mov      ip, #1                   ; 0207C21C 01c0a0e3
	mov      r3, r4                   ; 0207C220 0430a0e1
	add      r1, lr, r5               ; 0207C224 05108ee0
	str      ip, [sp]                 ; 0207C228 00c08de5
	bl       CacheMpu_02007920        ; 0207C22C bb2dfeeb
	add      sp, sp, #4               ; 0207C230 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C234 7880bde8
.loc_0207C238:
	mov      r0, r2                   ; 0207C238 0200a0e1
	mov      r2, r4                   ; 0207C23C 0420a0e1
	add      r1, lr, r5               ; 0207C240 05108ee0
	bl       Memset_02007E90          ; 0207C244 112ffeeb
	add      sp, sp, #4               ; 0207C248 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C24C 7880bde8
	.word    0x021460E4          ; 0207C250


Display_0207C254::
; General logic (not yet identified)
; arm at 0x0207C254, 0x74 bytes, class: display
; calls: Display_02002078, CacheMpu_02007920, Memset_02007E90
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0207C254 78402de9
	sub      sp, sp, #4               ; 0207C258 04d04de2
	mov      r6, r0                   ; 0207C25C 0060a0e1
	mov      r5, r1                   ; 0207C260 0150a0e1
	mov      r4, r2                   ; 0207C264 0240a0e1
	bl       Display_02002078         ; 0207C268 8217feeb
	lsl      r1, r6, #0x10            ; 0207C26C 0618a0e1
	; ptr 0x021460E4
	ldr      r2, [pc, #0x4c]          ; 0207C270 4c209fe5
	mov      lr, r0                   ; 0207C274 00e0a0e1
	ldr      r0, [r2]                 ; 0207C278 000092e5
	lsr      r2, r1, #0x10            ; 0207C27C 2128a0e1
	cmn      r0, #1                   ; 0207C280 010070e3
	beq      .loc_0207C2AC            ; 0207C284 0800000a
	cmp      r4, #0x1c                ; 0207C288 1c0054e3
	bls      .loc_0207C2AC            ; 0207C28C 0600009a
	mov      ip, #1                   ; 0207C290 01c0a0e3
	mov      r3, r4                   ; 0207C294 0430a0e1
	add      r1, lr, r5               ; 0207C298 05108ee0
	str      ip, [sp]                 ; 0207C29C 00c08de5
	bl       CacheMpu_02007920        ; 0207C2A0 9e2dfeeb
	add      sp, sp, #4               ; 0207C2A4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C2A8 7880bde8
.loc_0207C2AC:
	mov      r0, r2                   ; 0207C2AC 0200a0e1
	mov      r2, r4                   ; 0207C2B0 0420a0e1
	add      r1, lr, r5               ; 0207C2B4 05108ee0
	bl       Memset_02007E90          ; 0207C2B8 f42efeeb
	add      sp, sp, #4               ; 0207C2BC 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C2C0 7880bde8
	.word    0x021460E4          ; 0207C2C4


Display_0207C2C8::
; General logic (not yet identified)
; arm at 0x0207C2C8, 0x74 bytes, class: display
; calls: Display_02002024, CacheMpu_02007920, Memset_02007E90
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0207C2C8 78402de9
	sub      sp, sp, #4               ; 0207C2CC 04d04de2
	mov      r6, r0                   ; 0207C2D0 0060a0e1
	mov      r5, r1                   ; 0207C2D4 0150a0e1
	mov      r4, r2                   ; 0207C2D8 0240a0e1
	bl       Display_02002024         ; 0207C2DC 5017feeb
	lsl      r1, r6, #0x10            ; 0207C2E0 0618a0e1
	; ptr 0x021460E4
	ldr      r2, [pc, #0x4c]          ; 0207C2E4 4c209fe5
	mov      lr, r0                   ; 0207C2E8 00e0a0e1
	ldr      r0, [r2]                 ; 0207C2EC 000092e5
	lsr      r2, r1, #0x10            ; 0207C2F0 2128a0e1
	cmn      r0, #1                   ; 0207C2F4 010070e3
	beq      .loc_0207C320            ; 0207C2F8 0800000a
	cmp      r4, #0x1c                ; 0207C2FC 1c0054e3
	bls      .loc_0207C320            ; 0207C300 0600009a
	mov      ip, #1                   ; 0207C304 01c0a0e3
	mov      r3, r4                   ; 0207C308 0430a0e1
	add      r1, lr, r5               ; 0207C30C 05108ee0
	str      ip, [sp]                 ; 0207C310 00c08de5
	bl       CacheMpu_02007920        ; 0207C314 812dfeeb
	add      sp, sp, #4               ; 0207C318 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C31C 7880bde8
.loc_0207C320:
	mov      r0, r2                   ; 0207C320 0200a0e1
	mov      r2, r4                   ; 0207C324 0420a0e1
	add      r1, lr, r5               ; 0207C328 05108ee0
	bl       Memset_02007E90          ; 0207C32C d72efeeb
	add      sp, sp, #4               ; 0207C330 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C334 7880bde8
	.word    0x021460E4          ; 0207C338


Display_0207C33C::
; General logic (not yet identified)
; arm at 0x0207C33C, 0x74 bytes, class: display
; calls: Display_02001FD0, CacheMpu_02007920, Memset_02007E90
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0207C33C 78402de9
	sub      sp, sp, #4               ; 0207C340 04d04de2
	mov      r6, r0                   ; 0207C344 0060a0e1
	mov      r5, r1                   ; 0207C348 0150a0e1
	mov      r4, r2                   ; 0207C34C 0240a0e1
	bl       Display_02001FD0         ; 0207C350 1e17feeb
	lsl      r1, r6, #0x10            ; 0207C354 0618a0e1
	; ptr 0x021460E4
	ldr      r2, [pc, #0x4c]          ; 0207C358 4c209fe5
	mov      lr, r0                   ; 0207C35C 00e0a0e1
	ldr      r0, [r2]                 ; 0207C360 000092e5
	lsr      r2, r1, #0x10            ; 0207C364 2128a0e1
	cmn      r0, #1                   ; 0207C368 010070e3
	beq      .loc_0207C394            ; 0207C36C 0800000a
	cmp      r4, #0x1c                ; 0207C370 1c0054e3
	bls      .loc_0207C394            ; 0207C374 0600009a
	mov      ip, #1                   ; 0207C378 01c0a0e3
	mov      r3, r4                   ; 0207C37C 0430a0e1
	add      r1, lr, r5               ; 0207C380 05108ee0
	str      ip, [sp]                 ; 0207C384 00c08de5
	bl       CacheMpu_02007920        ; 0207C388 642dfeeb
	add      sp, sp, #4               ; 0207C38C 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C390 7880bde8
.loc_0207C394:
	mov      r0, r2                   ; 0207C394 0200a0e1
	mov      r2, r4                   ; 0207C398 0420a0e1
	add      r1, lr, r5               ; 0207C39C 05108ee0
	bl       Memset_02007E90          ; 0207C3A0 ba2efeeb
	add      sp, sp, #4               ; 0207C3A4 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0207C3A8 7880bde8
	.word    0x021460E4          ; 0207C3AC


Display_0207C3B0::
; General logic (not yet identified)
; arm at 0x0207C3B0, 0xA8 bytes, class: display
; calls: Display_020021F4, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207C3B0 f8412de9
	sub      sp, sp, #4               ; 0207C3B4 04d04de2
	mov      r5, r0                   ; 0207C3B8 0050a0e1
	mov      r8, r1                   ; 0207C3BC 0180a0e1
	mov      r6, r2                   ; 0207C3C0 0260a0e1
	bl       Display_020021F4         ; 0207C3C4 8a17feeb
	and      r7, r6, #1               ; 0207C3C8 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207C3CC 80109fe5
	mov      r4, r0                   ; 0207C3D0 0040a0e1
	and      r5, r5, #0xff            ; 0207C3D4 ff5005e2
	subs     r6, r6, r7               ; 0207C3D8 076056e0
	ldr      r0, [r1]                 ; 0207C3DC 000091e5
	beq      .loc_0207C428            ; 0207C3E0 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207C3E4 051485e1
	lsl      r1, r1, #0x10            ; 0207C3E8 0118a0e1
	cmn      r0, #1                   ; 0207C3EC 010070e3
	lsr      r2, r1, #0x10            ; 0207C3F0 2128a0e1
	beq      .loc_0207C418            ; 0207C3F4 0700000a
	cmp      r6, #0x1c                ; 0207C3F8 1c0056e3
	bls      .loc_0207C418            ; 0207C3FC 0500009a
	mov      ip, #1                   ; 0207C400 01c0a0e3
	mov      r3, r6                   ; 0207C404 0630a0e1
	add      r1, r4, r8               ; 0207C408 081084e0
	str      ip, [sp]                 ; 0207C40C 00c08de5
	bl       CacheMpu_02007920        ; 0207C410 422dfeeb
	b        .loc_0207C428            ; 0207C414 030000ea
.loc_0207C418:
	mov      r0, r2                   ; 0207C418 0200a0e1
	mov      r2, r6                   ; 0207C41C 0620a0e1
	add      r1, r4, r8               ; 0207C420 081084e0
	bl       Memset_02007E90          ; 0207C424 992efeeb
.loc_0207C428:
	cmp      r7, #0                   ; 0207C428 000057e3
	addeq    sp, sp, #4               ; 0207C42C 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207C430 f881bd08
	add      r2, r4, r8               ; 0207C434 082084e0
	add      r0, r6, #1               ; 0207C438 010086e2
	mov      r1, r5                   ; 0207C43C 0510a0e1
	add      r0, r2, r0               ; 0207C440 000082e0
	mov      r2, #1                   ; 0207C444 0120a0e3
	bl       MiCpuFill8               ; 0207C448 ce2efeeb
	add      sp, sp, #4               ; 0207C44C 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207C450 f881bde8
	.word    0x021460E4          ; 0207C454


Display_0207C458::
; General logic (not yet identified)
; arm at 0x0207C458, 0xA8 bytes, class: display
; calls: Display_020020FC, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207C458 f8412de9
	sub      sp, sp, #4               ; 0207C45C 04d04de2
	mov      r5, r0                   ; 0207C460 0050a0e1
	mov      r8, r1                   ; 0207C464 0180a0e1
	mov      r6, r2                   ; 0207C468 0260a0e1
	bl       Display_020020FC         ; 0207C46C 2217feeb
	and      r7, r6, #1               ; 0207C470 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207C474 80109fe5
	mov      r4, r0                   ; 0207C478 0040a0e1
	and      r5, r5, #0xff            ; 0207C47C ff5005e2
	subs     r6, r6, r7               ; 0207C480 076056e0
	ldr      r0, [r1]                 ; 0207C484 000091e5
	beq      .loc_0207C4D0            ; 0207C488 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207C48C 051485e1
	lsl      r1, r1, #0x10            ; 0207C490 0118a0e1
	cmn      r0, #1                   ; 0207C494 010070e3
	lsr      r2, r1, #0x10            ; 0207C498 2128a0e1
	beq      .loc_0207C4C0            ; 0207C49C 0700000a
	cmp      r6, #0x1c                ; 0207C4A0 1c0056e3
	bls      .loc_0207C4C0            ; 0207C4A4 0500009a
	mov      ip, #1                   ; 0207C4A8 01c0a0e3
	mov      r3, r6                   ; 0207C4AC 0630a0e1
	add      r1, r4, r8               ; 0207C4B0 081084e0
	str      ip, [sp]                 ; 0207C4B4 00c08de5
	bl       CacheMpu_02007920        ; 0207C4B8 182dfeeb
	b        .loc_0207C4D0            ; 0207C4BC 030000ea
.loc_0207C4C0:
	mov      r0, r2                   ; 0207C4C0 0200a0e1
	mov      r2, r6                   ; 0207C4C4 0620a0e1
	add      r1, r4, r8               ; 0207C4C8 081084e0
	bl       Memset_02007E90          ; 0207C4CC 6f2efeeb
.loc_0207C4D0:
	cmp      r7, #0                   ; 0207C4D0 000057e3
	addeq    sp, sp, #4               ; 0207C4D4 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207C4D8 f881bd08
	add      r2, r4, r8               ; 0207C4DC 082084e0
	add      r0, r6, #1               ; 0207C4E0 010086e2
	mov      r1, r5                   ; 0207C4E4 0510a0e1
	add      r0, r2, r0               ; 0207C4E8 000082e0
	mov      r2, #1                   ; 0207C4EC 0120a0e3
	bl       MiCpuFill8               ; 0207C4F0 a42efeeb
	add      sp, sp, #4               ; 0207C4F4 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207C4F8 f881bde8
	.word    0x021460E4          ; 0207C4FC


Display_0207C500::
; General logic (not yet identified)
; arm at 0x0207C500, 0xA8 bytes, class: display
; calls: Display_02002058, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207C500 f8412de9
	sub      sp, sp, #4               ; 0207C504 04d04de2
	mov      r5, r0                   ; 0207C508 0050a0e1
	mov      r8, r1                   ; 0207C50C 0180a0e1
	mov      r6, r2                   ; 0207C510 0260a0e1
	bl       Display_02002058         ; 0207C514 cf16feeb
	and      r7, r6, #1               ; 0207C518 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207C51C 80109fe5
	mov      r4, r0                   ; 0207C520 0040a0e1
	and      r5, r5, #0xff            ; 0207C524 ff5005e2
	subs     r6, r6, r7               ; 0207C528 076056e0
	ldr      r0, [r1]                 ; 0207C52C 000091e5
	beq      .loc_0207C578            ; 0207C530 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207C534 051485e1
	lsl      r1, r1, #0x10            ; 0207C538 0118a0e1
	cmn      r0, #1                   ; 0207C53C 010070e3
	lsr      r2, r1, #0x10            ; 0207C540 2128a0e1
	beq      .loc_0207C568            ; 0207C544 0700000a
	cmp      r6, #0x1c                ; 0207C548 1c0056e3
	bls      .loc_0207C568            ; 0207C54C 0500009a
	mov      ip, #1                   ; 0207C550 01c0a0e3
	mov      r3, r6                   ; 0207C554 0630a0e1
	add      r1, r4, r8               ; 0207C558 081084e0
	str      ip, [sp]                 ; 0207C55C 00c08de5
	bl       CacheMpu_02007920        ; 0207C560 ee2cfeeb
	b        .loc_0207C578            ; 0207C564 030000ea
.loc_0207C568:
	mov      r0, r2                   ; 0207C568 0200a0e1
	mov      r2, r6                   ; 0207C56C 0620a0e1
	add      r1, r4, r8               ; 0207C570 081084e0
	bl       Memset_02007E90          ; 0207C574 452efeeb
.loc_0207C578:
	cmp      r7, #0                   ; 0207C578 000057e3
	addeq    sp, sp, #4               ; 0207C57C 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207C580 f881bd08
	add      r2, r4, r8               ; 0207C584 082084e0
	add      r0, r6, #1               ; 0207C588 010086e2
	mov      r1, r5                   ; 0207C58C 0510a0e1
	add      r0, r2, r0               ; 0207C590 000082e0
	mov      r2, #1                   ; 0207C594 0120a0e3
	bl       MiCpuFill8               ; 0207C598 7a2efeeb
	add      sp, sp, #4               ; 0207C59C 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207C5A0 f881bde8
	.word    0x021460E4          ; 0207C5A4


Display_0207C5A8::
; General logic (not yet identified)
; arm at 0x0207C5A8, 0xA8 bytes, class: display
; calls: Display_02002004, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207C5A8 f8412de9
	sub      sp, sp, #4               ; 0207C5AC 04d04de2
	mov      r5, r0                   ; 0207C5B0 0050a0e1
	mov      r8, r1                   ; 0207C5B4 0180a0e1
	mov      r6, r2                   ; 0207C5B8 0260a0e1
	bl       Display_02002004         ; 0207C5BC 9016feeb
	and      r7, r6, #1               ; 0207C5C0 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207C5C4 80109fe5
	mov      r4, r0                   ; 0207C5C8 0040a0e1
	and      r5, r5, #0xff            ; 0207C5CC ff5005e2
	subs     r6, r6, r7               ; 0207C5D0 076056e0
	ldr      r0, [r1]                 ; 0207C5D4 000091e5
	beq      .loc_0207C620            ; 0207C5D8 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207C5DC 051485e1
	lsl      r1, r1, #0x10            ; 0207C5E0 0118a0e1
	cmn      r0, #1                   ; 0207C5E4 010070e3
	lsr      r2, r1, #0x10            ; 0207C5E8 2128a0e1
	beq      .loc_0207C610            ; 0207C5EC 0700000a
	cmp      r6, #0x1c                ; 0207C5F0 1c0056e3
	bls      .loc_0207C610            ; 0207C5F4 0500009a
	mov      ip, #1                   ; 0207C5F8 01c0a0e3
	mov      r3, r6                   ; 0207C5FC 0630a0e1
	add      r1, r4, r8               ; 0207C600 081084e0
	str      ip, [sp]                 ; 0207C604 00c08de5
	bl       CacheMpu_02007920        ; 0207C608 c42cfeeb
	b        .loc_0207C620            ; 0207C60C 030000ea
.loc_0207C610:
	mov      r0, r2                   ; 0207C610 0200a0e1
	mov      r2, r6                   ; 0207C614 0620a0e1
	add      r1, r4, r8               ; 0207C618 081084e0
	bl       Memset_02007E90          ; 0207C61C 1b2efeeb
.loc_0207C620:
	cmp      r7, #0                   ; 0207C620 000057e3
	addeq    sp, sp, #4               ; 0207C624 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207C628 f881bd08
	add      r2, r4, r8               ; 0207C62C 082084e0
	add      r0, r6, #1               ; 0207C630 010086e2
	mov      r1, r5                   ; 0207C634 0510a0e1
	add      r0, r2, r0               ; 0207C638 000082e0
	mov      r2, #1                   ; 0207C63C 0120a0e3
	bl       MiCpuFill8               ; 0207C640 502efeeb
	add      sp, sp, #4               ; 0207C644 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207C648 f881bde8
	.word    0x021460E4          ; 0207C64C


Display_0207C650::
; General logic (not yet identified)
; arm at 0x0207C650, 0xA8 bytes, class: display
; calls: Display_02002170, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207C650 f8412de9
	sub      sp, sp, #4               ; 0207C654 04d04de2
	mov      r5, r0                   ; 0207C658 0050a0e1
	mov      r8, r1                   ; 0207C65C 0180a0e1
	mov      r6, r2                   ; 0207C660 0260a0e1
	bl       Display_02002170         ; 0207C664 c116feeb
	and      r7, r6, #1               ; 0207C668 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207C66C 80109fe5
	mov      r4, r0                   ; 0207C670 0040a0e1
	and      r5, r5, #0xff            ; 0207C674 ff5005e2
	subs     r6, r6, r7               ; 0207C678 076056e0
	ldr      r0, [r1]                 ; 0207C67C 000091e5
	beq      .loc_0207C6C8            ; 0207C680 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207C684 051485e1
	lsl      r1, r1, #0x10            ; 0207C688 0118a0e1
	cmn      r0, #1                   ; 0207C68C 010070e3
	lsr      r2, r1, #0x10            ; 0207C690 2128a0e1
	beq      .loc_0207C6B8            ; 0207C694 0700000a
	cmp      r6, #0x1c                ; 0207C698 1c0056e3
	bls      .loc_0207C6B8            ; 0207C69C 0500009a
	mov      ip, #1                   ; 0207C6A0 01c0a0e3
	mov      r3, r6                   ; 0207C6A4 0630a0e1
	add      r1, r4, r8               ; 0207C6A8 081084e0
	str      ip, [sp]                 ; 0207C6AC 00c08de5
	bl       CacheMpu_02007920        ; 0207C6B0 9a2cfeeb
	b        .loc_0207C6C8            ; 0207C6B4 030000ea
.loc_0207C6B8:
	mov      r0, r2                   ; 0207C6B8 0200a0e1
	mov      r2, r6                   ; 0207C6BC 0620a0e1
	add      r1, r4, r8               ; 0207C6C0 081084e0
	bl       Memset_02007E90          ; 0207C6C4 f12dfeeb
.loc_0207C6C8:
	cmp      r7, #0                   ; 0207C6C8 000057e3
	addeq    sp, sp, #4               ; 0207C6CC 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207C6D0 f881bd08
	add      r2, r4, r8               ; 0207C6D4 082084e0
	add      r0, r6, #1               ; 0207C6D8 010086e2
	mov      r1, r5                   ; 0207C6DC 0510a0e1
	add      r0, r2, r0               ; 0207C6E0 000082e0
	mov      r2, #1                   ; 0207C6E4 0120a0e3
	bl       MiCpuFill8               ; 0207C6E8 262efeeb
	add      sp, sp, #4               ; 0207C6EC 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207C6F0 f881bde8
	.word    0x021460E4          ; 0207C6F4


Display_0207C6F8::
; General logic (not yet identified)
; arm at 0x0207C6F8, 0xA8 bytes, class: display
; calls: Display_02002078, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207C6F8 f8412de9
	sub      sp, sp, #4               ; 0207C6FC 04d04de2
	mov      r5, r0                   ; 0207C700 0050a0e1
	mov      r8, r1                   ; 0207C704 0180a0e1
	mov      r6, r2                   ; 0207C708 0260a0e1
	bl       Display_02002078         ; 0207C70C 5916feeb
	and      r7, r6, #1               ; 0207C710 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207C714 80109fe5
	mov      r4, r0                   ; 0207C718 0040a0e1
	and      r5, r5, #0xff            ; 0207C71C ff5005e2
	subs     r6, r6, r7               ; 0207C720 076056e0
	ldr      r0, [r1]                 ; 0207C724 000091e5
	beq      .loc_0207C770            ; 0207C728 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207C72C 051485e1
	lsl      r1, r1, #0x10            ; 0207C730 0118a0e1
	cmn      r0, #1                   ; 0207C734 010070e3
	lsr      r2, r1, #0x10            ; 0207C738 2128a0e1
	beq      .loc_0207C760            ; 0207C73C 0700000a
	cmp      r6, #0x1c                ; 0207C740 1c0056e3
	bls      .loc_0207C760            ; 0207C744 0500009a
	mov      ip, #1                   ; 0207C748 01c0a0e3
	mov      r3, r6                   ; 0207C74C 0630a0e1
	add      r1, r4, r8               ; 0207C750 081084e0
	str      ip, [sp]                 ; 0207C754 00c08de5
	bl       CacheMpu_02007920        ; 0207C758 702cfeeb
	b        .loc_0207C770            ; 0207C75C 030000ea
.loc_0207C760:
	mov      r0, r2                   ; 0207C760 0200a0e1
	mov      r2, r6                   ; 0207C764 0620a0e1
	add      r1, r4, r8               ; 0207C768 081084e0
	bl       Memset_02007E90          ; 0207C76C c72dfeeb
.loc_0207C770:
	cmp      r7, #0                   ; 0207C770 000057e3
	addeq    sp, sp, #4               ; 0207C774 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207C778 f881bd08
	add      r2, r4, r8               ; 0207C77C 082084e0
	add      r0, r6, #1               ; 0207C780 010086e2
	mov      r1, r5                   ; 0207C784 0510a0e1
	add      r0, r2, r0               ; 0207C788 000082e0
	mov      r2, #1                   ; 0207C78C 0120a0e3
	bl       MiCpuFill8               ; 0207C790 fc2dfeeb
	add      sp, sp, #4               ; 0207C794 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207C798 f881bde8
	.word    0x021460E4          ; 0207C79C


Display_0207C7A0::
; General logic (not yet identified)
; arm at 0x0207C7A0, 0xA8 bytes, class: display
; calls: Display_02002024, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207C7A0 f8412de9
	sub      sp, sp, #4               ; 0207C7A4 04d04de2
	mov      r5, r0                   ; 0207C7A8 0050a0e1
	mov      r8, r1                   ; 0207C7AC 0180a0e1
	mov      r6, r2                   ; 0207C7B0 0260a0e1
	bl       Display_02002024         ; 0207C7B4 1a16feeb
	and      r7, r6, #1               ; 0207C7B8 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207C7BC 80109fe5
	mov      r4, r0                   ; 0207C7C0 0040a0e1
	and      r5, r5, #0xff            ; 0207C7C4 ff5005e2
	subs     r6, r6, r7               ; 0207C7C8 076056e0
	ldr      r0, [r1]                 ; 0207C7CC 000091e5
	beq      .loc_0207C818            ; 0207C7D0 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207C7D4 051485e1
	lsl      r1, r1, #0x10            ; 0207C7D8 0118a0e1
	cmn      r0, #1                   ; 0207C7DC 010070e3
	lsr      r2, r1, #0x10            ; 0207C7E0 2128a0e1
	beq      .loc_0207C808            ; 0207C7E4 0700000a
	cmp      r6, #0x1c                ; 0207C7E8 1c0056e3
	bls      .loc_0207C808            ; 0207C7EC 0500009a
	mov      ip, #1                   ; 0207C7F0 01c0a0e3
	mov      r3, r6                   ; 0207C7F4 0630a0e1
	add      r1, r4, r8               ; 0207C7F8 081084e0
	str      ip, [sp]                 ; 0207C7FC 00c08de5
	bl       CacheMpu_02007920        ; 0207C800 462cfeeb
	b        .loc_0207C818            ; 0207C804 030000ea
.loc_0207C808:
	mov      r0, r2                   ; 0207C808 0200a0e1
	mov      r2, r6                   ; 0207C80C 0620a0e1
	add      r1, r4, r8               ; 0207C810 081084e0
	bl       Memset_02007E90          ; 0207C814 9d2dfeeb
.loc_0207C818:
	cmp      r7, #0                   ; 0207C818 000057e3
	addeq    sp, sp, #4               ; 0207C81C 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207C820 f881bd08
	add      r2, r4, r8               ; 0207C824 082084e0
	add      r0, r6, #1               ; 0207C828 010086e2
	mov      r1, r5                   ; 0207C82C 0510a0e1
	add      r0, r2, r0               ; 0207C830 000082e0
	mov      r2, #1                   ; 0207C834 0120a0e3
	bl       MiCpuFill8               ; 0207C838 d22dfeeb
	add      sp, sp, #4               ; 0207C83C 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207C840 f881bde8
	.word    0x021460E4          ; 0207C844


Display_0207C848::
; General logic (not yet identified)
; arm at 0x0207C848, 0xA8 bytes, class: display
; calls: Display_02001FD0, CacheMpu_02007920, Memset_02007E90, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0207C848 f8412de9
	sub      sp, sp, #4               ; 0207C84C 04d04de2
	mov      r5, r0                   ; 0207C850 0050a0e1
	mov      r8, r1                   ; 0207C854 0180a0e1
	mov      r6, r2                   ; 0207C858 0260a0e1
	bl       Display_02001FD0         ; 0207C85C db15feeb
	and      r7, r6, #1               ; 0207C860 017006e2
	; ptr 0x021460E4
	ldr      r1, [pc, #0x80]          ; 0207C864 80109fe5
	mov      r4, r0                   ; 0207C868 0040a0e1
	and      r5, r5, #0xff            ; 0207C86C ff5005e2
	subs     r6, r6, r7               ; 0207C870 076056e0
	ldr      r0, [r1]                 ; 0207C874 000091e5
	beq      .loc_0207C8C0            ; 0207C878 1000000a
	orr      r1, r5, r5, lsl #8       ; 0207C87C 051485e1
	lsl      r1, r1, #0x10            ; 0207C880 0118a0e1
	cmn      r0, #1                   ; 0207C884 010070e3
	lsr      r2, r1, #0x10            ; 0207C888 2128a0e1
	beq      .loc_0207C8B0            ; 0207C88C 0700000a
	cmp      r6, #0x1c                ; 0207C890 1c0056e3
	bls      .loc_0207C8B0            ; 0207C894 0500009a
	mov      ip, #1                   ; 0207C898 01c0a0e3
	mov      r3, r6                   ; 0207C89C 0630a0e1
	add      r1, r4, r8               ; 0207C8A0 081084e0
	str      ip, [sp]                 ; 0207C8A4 00c08de5
	bl       CacheMpu_02007920        ; 0207C8A8 1c2cfeeb
	b        .loc_0207C8C0            ; 0207C8AC 030000ea
.loc_0207C8B0:
	mov      r0, r2                   ; 0207C8B0 0200a0e1
	mov      r2, r6                   ; 0207C8B4 0620a0e1
	add      r1, r4, r8               ; 0207C8B8 081084e0
	bl       Memset_02007E90          ; 0207C8BC 732dfeeb
.loc_0207C8C0:
	cmp      r7, #0                   ; 0207C8C0 000057e3
	addeq    sp, sp, #4               ; 0207C8C4 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 0207C8C8 f881bd08
	add      r2, r4, r8               ; 0207C8CC 082084e0
	add      r0, r6, #1               ; 0207C8D0 010086e2
	mov      r1, r5                   ; 0207C8D4 0510a0e1
	add      r0, r2, r0               ; 0207C8D8 000082e0
	mov      r2, #1                   ; 0207C8DC 0120a0e3
	bl       MiCpuFill8               ; 0207C8E0 a82dfeeb
	add      sp, sp, #4               ; 0207C8E4 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207C8E8 f881bde8
	.word    0x021460E4          ; 0207C8EC


CacheMpu_0207C8F0::
; General logic (not yet identified)
; arm at 0x0207C8F0, 0x54 bytes, class: cache_mpu
; calls: CacheMpu_02006154
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207C8F0 38402de9
	mov      r5, r0                   ; 0207C8F4 0050a0e1
	ldr      r1, [r5]                 ; 0207C8F8 001095e5
	cmn      r1, #1                   ; 0207C8FC 010071e3
	moveq    r0, #0                   ; 0207C900 0000a003
	popeq    {r3, r4, r5, pc}         ; 0207C904 3880bd08
	; ptr 0x0211D008
	ldr      r0, [pc, #0x30]          ; 0207C908 30009fe5
	ldr      r4, [r0, r1, lsl #2]     ; 0207C90C 014190e7
	cmp      r4, #0                   ; 0207C910 000054e3
	beq      .loc_0207C938            ; 0207C914 0700000a
	cmp      r1, #0x24                ; 0207C918 240051e3
	bge      .loc_0207C92C            ; 0207C91C 020000aa
	ldr      r0, [r5, #4]             ; 0207C920 040095e5
	ldr      r1, [r5, #0xc]           ; 0207C924 0c1095e5
	bl       CacheMpu_02006154        ; 0207C928 0926feeb
.loc_0207C92C:
	ldr      r2, [r5, #0xc]           ; 0207C92C 0c2095e5
	ldmib    r5, {r0, r1}             ; 0207C930 030095e9
	blx      r4                       ; 0207C934 34ff2fe1
.loc_0207C938:
	mov      r0, #1                   ; 0207C938 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0207C93C 3880bde8
	.word    0x0211D008          ; 0207C940


Thunk_0207C944::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine B display regs
; arm at 0x0207C944, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #4]             ; 0207C944 04009fe5
	ldrsh    r0, [r0]                 ; 0207C948 f000d0e1
	bx       lr                       ; 0207C94C 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001008          ; 0207C950


Thunk_0207C954::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0207C954, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #4]             ; 0207C954 04009fe5
	ldrsh    r0, [r0]                 ; 0207C958 f000d0e1
	bx       lr                       ; 0207C95C 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000008          ; 0207C960


Thunk_0207C964::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine B display regs
; arm at 0x0207C964, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #4]             ; 0207C964 04009fe5
	ldrsh    r0, [r0]                 ; 0207C968 f000d0e1
	bx       lr                       ; 0207C96C 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400100A          ; 0207C970


Thunk_0207C974::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0207C974, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #4]             ; 0207C974 04009fe5
	ldrsh    r0, [r0]                 ; 0207C978 f000d0e1
	bx       lr                       ; 0207C97C 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 0207C980


Display_0207C984::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0207C984, 0x24 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #0x18]          ; 0207C984 18009fe5
	; HW: Engine B display regs
	ldrh     r1, [r0]                 ; 0207C988 b010d0e1
	ldrh     r0, [r0]                 ; 0207C98C b000d0e1
	and      r0, r0, #0x80            ; 0207C990 800000e2
	asr      r0, r0, #5               ; 0207C994 c002a0e1
	orr      r0, r0, #0x80            ; 0207C998 800080e3
	and      r0, r1, r0               ; 0207C99C 000001e0
	bx       lr                       ; 0207C9A0 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400100C          ; 0207C9A4


Display_0207C9A8::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x0207C9A8, 0x24 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x18]          ; 0207C9A8 18009fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [r0]                 ; 0207C9AC b010d0e1
	ldrh     r0, [r0]                 ; 0207C9B0 b000d0e1
	and      r0, r0, #0x80            ; 0207C9B4 800000e2
	asr      r0, r0, #5               ; 0207C9B8 c002a0e1
	orr      r0, r0, #0x80            ; 0207C9BC 800080e3
	and      r0, r1, r0               ; 0207C9C0 000001e0
	bx       lr                       ; 0207C9C4 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000C          ; 0207C9C8


Thunk_0207C9CC::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine B display regs
; arm at 0x0207C9CC, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #4]             ; 0207C9CC 04009fe5
	ldrsh    r0, [r0]                 ; 0207C9D0 f000d0e1
	bx       lr                       ; 0207C9D4 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400100C          ; 0207C9D8


Thunk_0207C9DC::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0207C9DC, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #4]             ; 0207C9DC 04009fe5
	ldrsh    r0, [r0]                 ; 0207C9E0 f000d0e1
	bx       lr                       ; 0207C9E4 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000C          ; 0207C9E8


Thunk_0207C9EC::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine B display regs
; arm at 0x0207C9EC, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #4]             ; 0207C9EC 04009fe5
	ldrsh    r0, [r0]                 ; 0207C9F0 f000d0e1
	bx       lr                       ; 0207C9F4 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400100C          ; 0207C9F8


Thunk_0207C9FC::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0207C9FC, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #4]             ; 0207C9FC 04009fe5
	ldrsh    r0, [r0]                 ; 0207CA00 f000d0e1
	bx       lr                       ; 0207CA04 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000C          ; 0207CA08


Thunk_0207CA0C::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine B display regs
; arm at 0x0207CA0C, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #4]             ; 0207CA0C 04009fe5
	ldrsh    r0, [r0]                 ; 0207CA10 f000d0e1
	bx       lr                       ; 0207CA14 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400100C          ; 0207CA18


Thunk_0207CA1C::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0207CA1C, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #4]             ; 0207CA1C 04009fe5
	ldrsh    r0, [r0]                 ; 0207CA20 f000d0e1
	bx       lr                       ; 0207CA24 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000C          ; 0207CA28


Display_0207CA2C::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0207CA2C, 0x24 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #0x18]          ; 0207CA2C 18009fe5
	; HW: Engine B display regs
	ldrh     r1, [r0]                 ; 0207CA30 b010d0e1
	ldrh     r0, [r0]                 ; 0207CA34 b000d0e1
	and      r0, r0, #0x80            ; 0207CA38 800000e2
	asr      r0, r0, #5               ; 0207CA3C c002a0e1
	orr      r0, r0, #0x80            ; 0207CA40 800080e3
	and      r0, r1, r0               ; 0207CA44 000001e0
	bx       lr                       ; 0207CA48 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400100E          ; 0207CA4C


Display_0207CA50::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x0207CA50, 0x24 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x18]          ; 0207CA50 18009fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [r0]                 ; 0207CA54 b010d0e1
	ldrh     r0, [r0]                 ; 0207CA58 b000d0e1
	and      r0, r0, #0x80            ; 0207CA5C 800000e2
	asr      r0, r0, #5               ; 0207CA60 c002a0e1
	orr      r0, r0, #0x80            ; 0207CA64 800080e3
	and      r0, r1, r0               ; 0207CA68 000001e0
	bx       lr                       ; 0207CA6C 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000E          ; 0207CA70


Thunk_0207CA74::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine B display regs
; arm at 0x0207CA74, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #4]             ; 0207CA74 04009fe5
	ldrsh    r0, [r0]                 ; 0207CA78 f000d0e1
	bx       lr                       ; 0207CA7C 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400100E          ; 0207CA80


Thunk_0207CA84::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0207CA84, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #4]             ; 0207CA84 04009fe5
	ldrsh    r0, [r0]                 ; 0207CA88 f000d0e1
	bx       lr                       ; 0207CA8C 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000E          ; 0207CA90


Thunk_0207CA94::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine B display regs
; arm at 0x0207CA94, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #4]             ; 0207CA94 04009fe5
	ldrsh    r0, [r0]                 ; 0207CA98 f000d0e1
	bx       lr                       ; 0207CA9C 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400100E          ; 0207CAA0


Thunk_0207CAA4::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0207CAA4, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #4]             ; 0207CAA4 04009fe5
	ldrsh    r0, [r0]                 ; 0207CAA8 f000d0e1
	bx       lr                       ; 0207CAAC 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000E          ; 0207CAB0


Thunk_0207CAB4::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine B display regs
; arm at 0x0207CAB4, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #4]             ; 0207CAB4 04009fe5
	ldrsh    r0, [r0]                 ; 0207CAB8 f000d0e1
	bx       lr                       ; 0207CABC 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400100E          ; 0207CAC0


Thunk_0207CAC4::
; Thunk/veneer: forwards control to another routine
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0207CAC4, 0x10 bytes, class: display
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #4]             ; 0207CAC4 04009fe5
	ldrsh    r0, [r0]                 ; 0207CAC8 f000d0e1
	bx       lr                       ; 0207CACC 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000E          ; 0207CAD0


Thunk_0207CAD4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207CAD4, 0x4 bytes
; called from 16 known site(s)
	.arm
	bx       lr                       ; 0207CAD4 1eff2fe1


Thunk_0207CAD8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207CAD8, 0xC bytes
; called from 8 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207CAD8 00c09fe5
	bx       ip                       ; 0207CADC 1cff2fe1
	; func pointer -> Display_0207CB94
	.word    0x0207CB94          ; 0207CAE0


Sub_0207CAE4::
; Leaf function (calls nothing)
; arm at 0x0207CAE4, 0x2C bytes
; called from 1 known site(s)
	.arm
	mvn      r1, #0                   ; 0207CAE4 0010e0e3
	cmp      r0, #2                   ; 0207CAE8 020050e3
	movls    r1, #0                   ; 0207CAEC 0010a093
	bls      .loc_0207CB08            ; 0207CAF0 0400009a
	cmp      r0, #3                   ; 0207CAF4 030050e3
	moveq    r1, #1                   ; 0207CAF8 0110a003
	beq      .loc_0207CB08            ; 0207CAFC 0100000a
	cmp      r0, #4                   ; 0207CB00 040050e3
	moveq    r1, #2                   ; 0207CB04 0210a003
.loc_0207CB08:
	mov      r0, r1                   ; 0207CB08 0100a0e1
	bx       lr                       ; 0207CB0C 1eff2fe1


Sub_0207CB10::
; Leaf function (calls nothing)
; arm at 0x0207CB10, 0x28 bytes
; called from 2 known site(s)
	.arm
	mvn      r1, #0                   ; 0207CB10 0010e0e3
	cmp      r0, #0                   ; 0207CB14 000050e3
	moveq    r1, #0                   ; 0207CB18 0010a003
	beq      .loc_0207CB30            ; 0207CB1C 0300000a
	cmp      r0, #0                   ; 0207CB20 000050e3
	ble      .loc_0207CB30            ; 0207CB24 010000da
	cmp      r0, #5                   ; 0207CB28 050050e3
	movlt    r1, #1                   ; 0207CB2C 0110a0b3
.loc_0207CB30:
	mov      r0, r1                   ; 0207CB30 0100a0e1
	bx       lr                       ; 0207CB34 1eff2fe1


Thunk_0207CB38::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207CB38, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207CB38 00c09fe5
	bx       ip                       ; 0207CB3C 1cff2fe1
	; func pointer -> Display_0207CD98
	.word    0x0207CD98          ; 0207CB40


Thunk_0207CB44::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207CB44, 0xC bytes
; called from 8 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207CB44 00c09fe5
	bx       ip                       ; 0207CB48 1cff2fe1
	; func pointer -> Display_0207CF78
	.word    0x0207CF78          ; 0207CB4C


Sub_0207CB50::
; Leaf function (calls nothing)
; arm at 0x0207CB50, 0x14 bytes
; called from 8 known site(s)
	.arm
	; ptr 0x0211D0F8
	ldr      r1, [pc, #8]             ; 0207CB50 08109fe5
	lsl      r0, r0, #2               ; 0207CB54 0001a0e1
	ldrh     r0, [r1, r0]             ; 0207CB58 b00091e1
	bx       lr                       ; 0207CB5C 1eff2fe1
	.word    0x0211D0F8          ; 0207CB60


Sub_0207CB64::
; Leaf function (calls nothing)
; arm at 0x0207CB64, 0x14 bytes
; called from 8 known site(s)
	.arm
	; ptr 0x0211D0FA
	ldr      r1, [pc, #8]             ; 0207CB64 08109fe5
	lsl      r0, r0, #2               ; 0207CB68 0001a0e1
	ldrh     r0, [r1, r0]             ; 0207CB6C b00091e1
	bx       lr                       ; 0207CB70 1eff2fe1
	.word    0x0211D0FA          ; 0207CB74


Sub_0207CB78::
; General logic (not yet identified)
; arm at 0x0207CB78, 0x1C bytes
; calls: Thunk_0207CAD8
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0207CB78 10402de9
	mov      r4, r2                   ; 0207CB7C 0240a0e1
	bl       Thunk_0207CAD8           ; 0207CB80 d4ffffeb
	cmp      r0, r4                   ; 0207CB84 040050e1
	moveq    r0, #1                   ; 0207CB88 0100a003
	movne    r0, #0                   ; 0207CB8C 0000a013
	pop      {r4, pc}                 ; 0207CB90 1080bde8

