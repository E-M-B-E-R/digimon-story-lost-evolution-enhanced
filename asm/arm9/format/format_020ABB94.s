; format/format_020ABB94.s  0x020ABB94-0x020AF4A0  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Sub_020ABB94::
; General logic (not yet identified)
; arm at 0x020ABB94, 0x38 bytes
; calls: TaskFindById, Sub_020A61C8
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020ABB94 08402de9
	ldr      r1, [pc, #0x28]          ; 020ABB98 28109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020ABB9C 000191e7
	cmp      r0, #0                   ; 020ABBA0 000050e3
	moveq    r0, #0                   ; 020ABBA4 0000a003
	beq      .loc_020ABBB0            ; 020ABBA8 0000000a
	bl       TaskFindById             ; 020ABBAC 6a35ffeb
.loc_020ABBB0:
	cmp      r0, #0                   ; 020ABBB0 000050e3
	moveq    r0, #0                   ; 020ABBB4 0000a003
	popeq    {r3, pc}                 ; 020ABBB8 0880bd08
	ldr      r0, [r0, #0x40]          ; 020ABBBC 400090e5
	bl       Sub_020A61C8             ; 020ABBC0 80e9ffeb
	pop      {r3, pc}                 ; 020ABBC4 0880bde8
	.word    0x022366E0          ; 020ABBC8


CameraFollowActor::
; General logic (not yet identified)
; arm at 0x020ABBCC, 0x50 bytes
; calls: TaskFindById, Sub_020A5FB4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020ABBCC 10402de9
	ldr      r2, [pc, #0x40]          ; 020ABBD0 40209fe5
	mov      r4, r1                   ; 020ABBD4 0140a0e1
	ldr      r0, [r2, r0, lsl #2]     ; 020ABBD8 000192e7
	cmp      r0, #0                   ; 020ABBDC 000050e3
	moveq    r0, #0                   ; 020ABBE0 0000a003
	beq      .loc_020ABBEC            ; 020ABBE4 0000000a
	bl       TaskFindById             ; 020ABBE8 5b35ffeb
.loc_020ABBEC:
	cmp      r0, #0                   ; 020ABBEC 000050e3
	moveq    r0, #0                   ; 020ABBF0 0000a003
	popeq    {r4, pc}                 ; 020ABBF4 1080bd08
	ldr      r0, [r0, #0x40]          ; 020ABBF8 400090e5
	cmp      r0, #0                   ; 020ABBFC 000050e3
	moveq    r0, #0                   ; 020ABC00 0000a003
	popeq    {r4, pc}                 ; 020ABC04 1080bd08
	mov      r1, r4                   ; 020ABC08 0410a0e1
	bl       Sub_020A5FB4             ; 020ABC0C e8e8ffeb
	mov      r0, #1                   ; 020ABC10 0100a0e3
	pop      {r4, pc}                 ; 020ABC14 1080bde8
	.word    0x022366E0          ; 020ABC18


Sub_020ABC1C::
; General logic (not yet identified)
; arm at 0x020ABC1C, 0x44 bytes
; calls: TaskFindById, Sub_020A61EC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020ABC1C 08402de9
	ldr      r1, [pc, #0x34]          ; 020ABC20 34109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020ABC24 000191e7
	cmp      r0, #0                   ; 020ABC28 000050e3
	moveq    r0, #0                   ; 020ABC2C 0000a003
	beq      .loc_020ABC38            ; 020ABC30 0000000a
	bl       TaskFindById             ; 020ABC34 4835ffeb
.loc_020ABC38:
	cmp      r0, #0                   ; 020ABC38 000050e3
	moveq    r0, #0                   ; 020ABC3C 0000a003
	popeq    {r3, pc}                 ; 020ABC40 0880bd08
	ldr      r0, [r0, #0x40]          ; 020ABC44 400090e5
	cmp      r0, #0                   ; 020ABC48 000050e3
	moveq    r0, #0                   ; 020ABC4C 0000a003
	popeq    {r3, pc}                 ; 020ABC50 0880bd08
	bl       Sub_020A61EC             ; 020ABC54 64e9ffeb
	pop      {r3, pc}                 ; 020ABC58 0880bde8
	.word    0x022366E0          ; 020ABC5C


ScriptSub_020ABC60::
; General logic (not yet identified)
; arm at 0x020ABC60, 0x64 bytes
; calls: TaskFindById, ScriptSub_020A9F3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020ABC60 78402de9
	sub      sp, sp, #4               ; 020ABC64 04d04de2
	ldr      ip, [pc, #0x50]          ; 020ABC68 50c09fe5
	mov      r6, r1                   ; 020ABC6C 0160a0e1
	ldr      r0, [ip, r0, lsl #2]     ; 020ABC70 00019ce7
	mov      r5, r2                   ; 020ABC74 0250a0e1
	cmp      r0, #0                   ; 020ABC78 000050e3
	mov      r4, r3                   ; 020ABC7C 0340a0e1
	moveq    r0, #0                   ; 020ABC80 0000a003
	beq      .loc_020ABC8C            ; 020ABC84 0000000a
	bl       TaskFindById             ; 020ABC88 3335ffeb
.loc_020ABC8C:
	cmp      r0, #0                   ; 020ABC8C 000050e3
	addeq    sp, sp, #4               ; 020ABC90 04d08d02
	moveq    r0, #0                   ; 020ABC94 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 020ABC98 7880bd08
	ldr      r2, [sp, #0x18]          ; 020ABC9C 18209de5
	mov      r1, r6                   ; 020ABCA0 0610a0e1
	str      r2, [sp]                 ; 020ABCA4 00208de5
	ldr      r0, [r0, #0x44]          ; 020ABCA8 440090e5
	mov      r2, r5                   ; 020ABCAC 0520a0e1
	mov      r3, r4                   ; 020ABCB0 0430a0e1
	bl       ScriptSub_020A9F3C       ; 020ABCB4 a0f8ffeb
	add      sp, sp, #4               ; 020ABCB8 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020ABCBC 7880bde8
	.word    0x022366E0          ; 020ABCC0


ScriptEncounterZoneSet::
; Finds the map object task for a slot and calls
; field_encounter_zone_set(handler, h0, h1) on its +0x44 object.  Called from
; script op 99 with the stage table's first two header words.
; arm at 0x020ABCC4, 0x50 bytes
; calls: TaskFindById, FieldEncounterZoneSet
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020ABCC4 70402de9
	ldr      ip, [pc, #0x40]          ; 020ABCC8 40c09fe5
	mov      r6, r1                   ; 020ABCCC 0160a0e1
	ldr      r0, [ip, r0, lsl #2]     ; 020ABCD0 00019ce7
	mov      r5, r2                   ; 020ABCD4 0250a0e1
	cmp      r0, #0                   ; 020ABCD8 000050e3
	mov      r4, r3                   ; 020ABCDC 0340a0e1
	moveq    r0, #0                   ; 020ABCE0 0000a003
	beq      .loc_020ABCEC            ; 020ABCE4 0000000a
	bl       TaskFindById             ; 020ABCE8 1b35ffeb
.loc_020ABCEC:
	cmp      r0, #0                   ; 020ABCEC 000050e3
	moveq    r0, #0                   ; 020ABCF0 0000a003
	popeq    {r4, r5, r6, pc}         ; 020ABCF4 7080bd08
	ldr      r0, [r0, #0x44]          ; 020ABCF8 440090e5
	mov      r1, r6                   ; 020ABCFC 0610a0e1
	mov      r2, r5                   ; 020ABD00 0520a0e1
	mov      r3, r4                   ; 020ABD04 0430a0e1
	bl       FieldEncounterZoneSet    ; 020ABD08 b6f8ffeb
	pop      {r4, r5, r6, pc}         ; 020ABD0C 7080bde8
	.word    0x022366E0          ; 020ABD10


ScriptSub_020ABD14::
; General logic (not yet identified)
; arm at 0x020ABD14, 0x44 bytes
; calls: TaskFindById, FieldEncounterZoneSet
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020ABD14 08402de9
	ldr      r1, [pc, #0x34]          ; 020ABD18 34109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020ABD1C 000191e7
	cmp      r0, #0                   ; 020ABD20 000050e3
	moveq    r0, #0                   ; 020ABD24 0000a003
	beq      .loc_020ABD30            ; 020ABD28 0000000a
	bl       TaskFindById             ; 020ABD2C 0a35ffeb
.loc_020ABD30:
	cmp      r0, #0                   ; 020ABD30 000050e3
	moveq    r0, #0                   ; 020ABD34 0000a003
	popeq    {r3, pc}                 ; 020ABD38 0880bd08
	mov      r1, #0                   ; 020ABD3C 0010a0e3
	ldr      r0, [r0, #0x44]          ; 020ABD40 440090e5
	mov      r2, r1                   ; 020ABD44 0120a0e1
	mov      r3, r1                   ; 020ABD48 0130a0e1
	bl       FieldEncounterZoneSet    ; 020ABD4C a5f8ffeb
	pop      {r3, pc}                 ; 020ABD50 0880bde8
	.word    0x022366E0          ; 020ABD54


MenuScriptSet::
; General logic (not yet identified)
; arm at 0x020ABD58, 0x40 bytes
; calls: TaskFindById, MenuSub_020AA088
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020ABD58 10402de9
	ldr      r2, [pc, #0x30]          ; 020ABD5C 30209fe5
	mov      r4, r1                   ; 020ABD60 0140a0e1
	ldr      r0, [r2, r0, lsl #2]     ; 020ABD64 000192e7
	cmp      r0, #0                   ; 020ABD68 000050e3
	moveq    r0, #0                   ; 020ABD6C 0000a003
	beq      .loc_020ABD78            ; 020ABD70 0000000a
	bl       TaskFindById             ; 020ABD74 f834ffeb
.loc_020ABD78:
	cmp      r0, #0                   ; 020ABD78 000050e3
	moveq    r0, #0                   ; 020ABD7C 0000a003
	popeq    {r4, pc}                 ; 020ABD80 1080bd08
	ldr      r0, [r0, #0x44]          ; 020ABD84 440090e5
	mov      r1, r4                   ; 020ABD88 0410a0e1
	bl       MenuSub_020AA088         ; 020ABD8C bdf8ffeb
	pop      {r4, pc}                 ; 020ABD90 1080bde8
	.word    0x022366E0          ; 020ABD94


ScriptSub_020ABD98::
; General logic (not yet identified)
; arm at 0x020ABD98, 0x48 bytes
; calls: TaskFindById, ScriptSub_020A9FA4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ABD98 38402de9
	ldr      r3, [pc, #0x38]          ; 020ABD9C 38309fe5
	mov      r5, r1                   ; 020ABDA0 0150a0e1
	ldr      r0, [r3, r0, lsl #2]     ; 020ABDA4 000193e7
	mov      r4, r2                   ; 020ABDA8 0240a0e1
	cmp      r0, #0                   ; 020ABDAC 000050e3
	moveq    r0, #0                   ; 020ABDB0 0000a003
	beq      .loc_020ABDBC            ; 020ABDB4 0000000a
	bl       TaskFindById             ; 020ABDB8 e734ffeb
.loc_020ABDBC:
	cmp      r0, #0                   ; 020ABDBC 000050e3
	moveq    r0, #0                   ; 020ABDC0 0000a003
	popeq    {r3, r4, r5, pc}         ; 020ABDC4 3880bd08
	ldr      r0, [r0, #0x44]          ; 020ABDC8 440090e5
	mov      r1, r5                   ; 020ABDCC 0510a0e1
	mov      r2, r4                   ; 020ABDD0 0420a0e1
	bl       ScriptSub_020A9FA4       ; 020ABDD4 72f8ffeb
	pop      {r3, r4, r5, pc}         ; 020ABDD8 3880bde8
	.word    0x022366E0          ; 020ABDDC


ScriptSub_020ABDE0::
; General logic (not yet identified)
; arm at 0x020ABDE0, 0x48 bytes
; calls: TaskFindById, ScriptSub_020A70D8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ABDE0 38402de9
	ldr      r3, [pc, #0x38]          ; 020ABDE4 38309fe5
	mov      r5, r1                   ; 020ABDE8 0150a0e1
	ldr      r0, [r3, r0, lsl #2]     ; 020ABDEC 000193e7
	mov      r4, r2                   ; 020ABDF0 0240a0e1
	cmp      r0, #0                   ; 020ABDF4 000050e3
	moveq    r0, #0                   ; 020ABDF8 0000a003
	beq      .loc_020ABE04            ; 020ABDFC 0000000a
	bl       TaskFindById             ; 020ABE00 d534ffeb
.loc_020ABE04:
	cmp      r0, #0                   ; 020ABE04 000050e3
	moveq    r0, #0                   ; 020ABE08 0000a003
	popeq    {r3, r4, r5, pc}         ; 020ABE0C 3880bd08
	ldr      r0, [r0, #0x3c]          ; 020ABE10 3c0090e5
	mov      r1, r5                   ; 020ABE14 0510a0e1
	mov      r2, r4                   ; 020ABE18 0420a0e1
	bl       ScriptSub_020A70D8       ; 020ABE1C adecffeb
	pop      {r3, r4, r5, pc}         ; 020ABE20 3880bde8
	.word    0x022366E0          ; 020ABE24


Sub_020ABE28::
; General logic (not yet identified)
; arm at 0x020ABE28, 0x10 bytes
; calls: TaskGetCurrent, Sub_020ABF44
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020ABE28 08402de9
	bl       TaskGetCurrent           ; 020ABE2C c334ffeb
	bl       Sub_020ABF44             ; 020ABE30 430000eb
	pop      {r3, pc}                 ; 020ABE34 0880bde8


Sub_020ABE38::
; General logic (not yet identified)
; arm at 0x020ABE38, 0x28 bytes
; calls: TaskGetCurrent, Sub_020ABEF4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020ABE38 10402de9
	bl       TaskGetCurrent           ; 020ABE3C bf34ffeb
	mov      r4, r0                   ; 020ABE40 0040a0e1
	bl       Sub_020ABEF4             ; 020ABE44 2a0000eb
	ldr      r1, [r4, #0x20]          ; 020ABE48 201094e5
	ldr      r0, [pc, #8]             ; 020ABE4C 08009fe5
	mov      r2, #0                   ; 020ABE50 0020a0e3
	str      r2, [r0, r1, lsl #2]     ; 020ABE54 012180e7
	pop      {r4, pc}                 ; 020ABE58 1080bde8
	.word    0x022366E0          ; 020ABE5C


Sub_020ABE60::
; General logic (not yet identified)
; arm at 0x020ABE60, 0x94 bytes
; calls: ObjCreate, Sub_020AA6B8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020ABE60 70402de9
	sub      sp, sp, #0x28            ; 020ABE64 28d04de2
	ldr      r3, [pc, #0x80]          ; 020ABE68 80309fe5
	mov      r4, r0                   ; 020ABE6C 0040a0e1
	str      r2, [r4, #0x24]          ; 020ABE70 242084e5
	str      r1, [r4, #0x20]          ; 020ABE74 201084e5
	rsb      r2, r3, #0x81            ; 020ABE78 812063e2
	rsb      r0, r3, #0xa1            ; 020ABE7C a10063e2
	mov      ip, #0                   ; 020ABE80 00c0a0e3
	str      r0, [sp, #0xc]           ; 020ABE84 0c008de5
	str      r3, [sp, #4]             ; 020ABE88 04308de5
	mov      r5, #8                   ; 020ABE8C 0850a0e3
	str      r2, [sp, #8]             ; 020ABE90 08208de5
	mov      r6, #0                   ; 020ABE94 0060a0e3
	strb     ip, [sp, #0x24]          ; 020ABE98 24c0cde5
	cmp      r1, #0                   ; 020ABE9C 000051e3
	movne    ip, #1                   ; 020ABEA0 01c0a013
	add      r0, sp, #4               ; 020ABEA4 04008de2
	str      r0, [sp]                 ; 020ABEA8 00008de5
	mov      r1, ip                   ; 020ABEAC 0c10a0e1
	mov      r2, r6                   ; 020ABEB0 0620a0e1
	mov      r3, r5                   ; 020ABEB4 0530a0e1
	mov      r0, #0xc2                ; 020ABEB8 c200a0e3
	bl       ObjCreate                ; 020ABEBC ba62ffeb
	str      r0, [r4, #0x4c]          ; 020ABEC0 4c0084e5
	ldr      r0, [r4, #0x20]          ; 020ABEC4 200094e5
	ldr      r1, [r4, #0x24]          ; 020ABEC8 241094e5
	bl       Sub_020AA6B8             ; 020ABECC f9f9ffeb
	sub      r0, r5, #9               ; 020ABED0 090045e2
	str      r0, [r4, #0x30]          ; 020ABED4 300084e5
	str      r0, [r4, #0x54]          ; 020ABED8 540084e5
	str      r6, [r4, #0x58]          ; 020ABEDC 586084e5
	str      r6, [r4, #0x5c]          ; 020ABEE0 5c6084e5
	mov      r0, #1                   ; 020ABEE4 0100a0e3
	add      sp, sp, #0x28            ; 020ABEE8 28d08de2
	pop      {r4, r5, r6, pc}         ; 020ABEEC 7080bde8
	.word    0x00000101          ; 020ABEF0


Sub_020ABEF4::
; General logic (not yet identified)
; arm at 0x020ABEF4, 0x50 bytes
; calls: ObjDestroy, Sub_020AA794
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ABEF4 38402de9
	mov      r5, r0                   ; 020ABEF8 0050a0e1
	ldr      r0, [r5, #0x4c]          ; 020ABEFC 4c0095e5
	mvn      r4, #0                   ; 020ABF00 0040e0e3
	cmp      r0, r4                   ; 020ABF04 040050e1
	beq      .loc_020ABF14            ; 020ABF08 0100000a
	bl       ObjDestroy               ; 020ABF0C a463ffeb
	str      r4, [r5, #0x4c]          ; 020ABF10 4c4085e5
.loc_020ABF14:
	ldr      r0, [r5, #0x1c]          ; 020ABF14 1c0095e5
	tst      r0, #1                   ; 020ABF18 010010e3
	bne      .loc_020ABF34            ; 020ABF1C 0400001a
	ldr      r0, [r5, #0x20]          ; 020ABF20 200095e5
	bl       Sub_020AA794             ; 020ABF24 1afaffeb
	ldr      r0, [r5, #0x1c]          ; 020ABF28 1c0095e5
	orr      r0, r0, #1               ; 020ABF2C 010080e3
	str      r0, [r5, #0x1c]          ; 020ABF30 1c0085e5
.loc_020ABF34:
	mvn      r0, #0                   ; 020ABF34 0000e0e3
	str      r0, [r5, #0x24]          ; 020ABF38 240085e5
	mov      r0, #1                   ; 020ABF3C 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020ABF40 3880bde8


Sub_020ABF44::
; General logic (not yet identified)
; arm at 0x020ABF44, 0xBC bytes
; calls: Sub_020AA794, Sub_0209D36C, Sub_0209D358
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ABF44 38402de9
	mov      r4, r0                   ; 020ABF48 0040a0e1
	ldr      r0, [r4, #0x1c]          ; 020ABF4C 1c0094e5
	tst      r0, #2                   ; 020ABF50 020010e3
	movne    r0, #4                   ; 020ABF54 0400a013
	strne    r0, [r4, #0x2c]          ; 020ABF58 2c008415
	bne      .loc_020ABF84            ; 020ABF5C 0800001a
	ldr      r2, [r4, #0x30]          ; 020ABF60 302094e5
	mvn      r1, #0                   ; 020ABF64 0010e0e3
	cmp      r2, r1                   ; 020ABF68 010052e1
	ldrne    r0, [r4, #0x2c]          ; 020ABF6C 2c009415
	cmpne    r0, #4                   ; 020ABF70 04005013
	movne    r0, #0                   ; 020ABF74 0000a013
	strne    r2, [r4, #0x2c]          ; 020ABF78 2c208415
	strne    r1, [r4, #0x30]          ; 020ABF7C 30108415
	strne    r0, [r4, #0x5c]          ; 020ABF80 5c008415
.loc_020ABF84:
	ldr      r1, [r4, #0x34]          ; 020ABF84 341094e5
	cmp      r1, #0                   ; 020ABF88 000051e3
	beq      .loc_020ABFBC            ; 020ABF8C 0a00000a
	ldr      r0, [r4, #0x1c]          ; 020ABF90 1c0094e5
	tst      r0, #1                   ; 020ABF94 010010e3
	bne      .loc_020ABFBC            ; 020ABF98 0700001a
	ldr      r0, [r1, #0x18]          ; 020ABF9C 180091e5
	tst      r0, #2                   ; 020ABFA0 020010e3
	beq      .loc_020ABFBC            ; 020ABFA4 0400000a
	ldr      r0, [r4, #0x20]          ; 020ABFA8 200094e5
	bl       Sub_020AA794             ; 020ABFAC f8f9ffeb
	ldr      r0, [r4, #0x1c]          ; 020ABFB0 1c0094e5
	orr      r0, r0, #1               ; 020ABFB4 010080e3
	str      r0, [r4, #0x1c]          ; 020ABFB8 1c0084e5
.loc_020ABFBC:
	ldr      r2, [r4, #0x2c]          ; 020ABFBC 2c2094e5
	; ptr 0x0215371C
	ldr      r1, [pc, #0x34]          ; 020ABFC0 34109fe5
	mov      r0, r4                   ; 020ABFC4 0400a0e1
	ldr      r1, [r1, r2, lsl #2]     ; 020ABFC8 021191e7
	blx      r1                       ; 020ABFCC 31ff2fe1
	movs     r5, r0                   ; 020ABFD0 0050b0e1
	beq      .loc_020ABFF4            ; 020ABFD4 0600000a
	bl       Sub_0209D36C             ; 020ABFD8 e3c4ffeb
	cmp      r0, #0                   ; 020ABFDC 000050e3
	beq      .loc_020ABFF4            ; 020ABFE0 0300000a
	mov      r1, #0                   ; 020ABFE4 0010a0e3
	mov      r0, r5                   ; 020ABFE8 0500a0e1
	str      r1, [r4, #0x30]          ; 020ABFEC 301084e5
	bl       Sub_0209D358             ; 020ABFF0 d8c4ffeb
.loc_020ABFF4:
	mov      r0, #1                   ; 020ABFF4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020ABFF8 3880bde8
	.word    0x0215371C          ; 020ABFFC


Sub_020AC000::
; General logic (not yet identified)
; arm at 0x020AC000, 0x1A8 bytes
; calls: Sub_020AA7E0, Sub_020AA828, Sub_020AA804, Sub_020A942C, Sub_020A8450, Sub_020A6890, FieldObjectsLoad, Sub_020A5F14 ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020AC000 f8432de9
	sub      sp, sp, #8               ; 020AC004 08d04de2
	mov      sb, r0                   ; 020AC008 0090a0e1
	ldr      r0, [sb, #0x20]          ; 020AC00C 200099e5
	mov      r8, r1                   ; 020AC010 0180a0e1
	mov      r7, r2                   ; 020AC014 0270a0e1
	mov      r6, r3                   ; 020AC018 0360a0e1
	bl       Sub_020AA7E0             ; 020AC01C eff9ffeb
	mov      r4, r0                   ; 020AC020 0040a0e1
	ldr      r0, [sb, #0x20]          ; 020AC024 200099e5
	bl       Sub_020AA828             ; 020AC028 fef9ffeb
	mov      r5, r0                   ; 020AC02C 0050a0e1
	ldr      r0, [sb, #0x20]          ; 020AC030 200099e5
	bl       Sub_020AA804             ; 020AC034 f2f9ffeb
	mov      r2, r5                   ; 020AC038 0520a0e1
	mov      r5, r0                   ; 020AC03C 0050a0e1
	ldr      r0, [sb, #0x20]          ; 020AC040 200099e5
	mov      r1, r4                   ; 020AC044 0410a0e1
	bl       Sub_020A942C             ; 020AC048 f7f4ffeb
	str      r0, [sb, #0x34]          ; 020AC04C 340089e5
	ldrsh    r2, [r4, #0xc]           ; 020AC050 fc20d4e1
	mvn      r0, #0                   ; 020AC054 0000e0e3
	mov      r3, r5                   ; 020AC058 0530a0e1
	cmp      r2, r0                   ; 020AC05C 000052e1
	ldrsheq  r1, [r4, #0xe]           ; 020AC060 fe10d401
	cmpeq    r1, r0                   ; 020AC064 00005101
	moveq    r0, #0                   ; 020AC068 0000a003
	strheq   r0, [sb, #0x28]          ; 020AC06C b802c901
	strhne   r2, [sb, #0x28]          ; 020AC070 b822c911
	strheq   r0, [sb, #0x2a]          ; 020AC074 ba02c901
	ldrshne  r0, [r4, #0xe]           ; 020AC078 fe00d411
	ldr      r2, [sb, #0x34]          ; 020AC07C 342099e5
	strhne   r0, [sb, #0x2a]          ; 020AC080 ba02c911
	ldrsb    r0, [r4, #9]             ; 020AC084 d900d4e1
	cmp      r0, #0                   ; 020AC088 000050e3
	moveq    r0, #0                   ; 020AC08C 0000a003
	movne    r0, #1                   ; 020AC090 0100a013
	str      r0, [sb, #0x50]          ; 020AC094 500089e5
	ldrsh    r1, [r2, #4]             ; 020AC098 f410d2e1
	ldrsh    r2, [r2, #6]             ; 020AC09C f620d2e1
	ldr      r0, [sb, #0x20]          ; 020AC0A0 200099e5
	bl       Sub_020A8450             ; 020AC0A4 e9f0ffeb
	mov      r2, r0                   ; 020AC0A8 0020a0e1
	str      r2, [sb, #0x38]          ; 020AC0AC 382089e5
	cmp      r6, #0                   ; 020AC0B0 000056e3
	bne      .loc_020AC130            ; 020AC0B4 1d00001a
	ldr      r0, [sb, #0x20]          ; 020AC0B8 200099e5
	bl       Sub_020A6890             ; 020AC0BC f3e9ffeb
	ldr      r1, [sb, #0x50]          ; 020AC0C0 501099e5
	str      r0, [sb, #0x3c]          ; 020AC0C4 3c0089e5
	str      r1, [sp]                 ; 020AC0C8 00108de5
	ldr      r0, [sb, #0x3c]          ; 020AC0CC 3c0099e5
	ldr      r1, [r4, #0x1c]          ; 020AC0D0 1c1094e5
	ldr      r2, [r4, #0x18]          ; 020AC0D4 182094e5
	ldr      r3, [sb, #0x38]          ; 020AC0D8 383099e5
	bl       FieldObjectsLoad         ; 020AC0DC 14ebffeb
	ldr      r1, [sb, #0x34]          ; 020AC0E0 341099e5
	str      r0, [sb, #0x48]          ; 020AC0E4 480089e5
	ldrsh    r0, [r1, #4]             ; 020AC0E8 f400d1e1
	mov      r2, r8                   ; 020AC0EC 0820a0e1
	mov      r3, r7                   ; 020AC0F0 0730a0e1
	str      r0, [sp]                 ; 020AC0F4 00008de5
	ldrsh    r0, [r1, #6]             ; 020AC0F8 f600d1e1
	str      r0, [sp, #4]             ; 020AC0FC 04008de5
	ldr      r0, [sb, #0x20]          ; 020AC100 200099e5
	ldr      r1, [sb, #0x3c]          ; 020AC104 3c1099e5
	bl       Sub_020A5F14             ; 020AC108 81e7ffeb
	str      r0, [sb, #0x40]          ; 020AC10C 400089e5
	ldr      r0, [sb, #0x20]          ; 020AC110 200099e5
	ldr      r1, [sb, #0x3c]          ; 020AC114 3c1099e5
	bl       Sub_020A9EA4             ; 020AC118 61f7ffeb
	str      r0, [sb, #0x44]          ; 020AC11C 440089e5
	ldr      r0, [sb, #0x40]          ; 020AC120 400099e5
	mvn      r1, #0                   ; 020AC124 0010e0e3
	bl       Sub_020A5FB4             ; 020AC128 a1e7ffeb
	b        .loc_020AC19C            ; 020AC12C 1a0000ea
.loc_020AC130:
	ldr      r1, [r6]                 ; 020AC130 001096e5
	ldr      r0, [sb, #0x20]          ; 020AC134 200099e5
	str      r1, [sb, #0x24]          ; 020AC138 241089e5
	ldr      r1, [r6, #4]             ; 020AC13C 041096e5
	ldr      r3, [sb, #0x50]          ; 020AC140 503099e5
	str      r1, [sb, #0x48]          ; 020AC144 481089e5
	ldr      r4, [r6, #8]             ; 020AC148 084096e5
	add      r1, r6, #0xc             ; 020AC14C 0c1086e2
	str      r4, [sb, #0x54]          ; 020AC150 544089e5
	bl       Sub_020A6FD0             ; 020AC154 9debffeb
	ldr      r3, [sb, #0x34]          ; 020AC158 343099e5
	str      r0, [sb, #0x3c]          ; 020AC15C 3c0089e5
	ldrsh    r1, [r3, #6]             ; 020AC160 f610d3e1
	add      r0, r6, #0x33c           ; 020AC164 cf0f86e2
	add      r2, r0, #0xc00           ; 020AC168 032b80e2
	str      r1, [sp]                 ; 020AC16C 00108de5
	ldrsh    r3, [r3, #4]             ; 020AC170 f430d3e1
	ldr      r0, [sb, #0x20]          ; 020AC174 200099e5
	ldr      r1, [sb, #0x3c]          ; 020AC178 3c1099e5
	bl       Sub_020A6264             ; 020AC17C 38e8ffeb
	str      r0, [sb, #0x40]          ; 020AC180 400089e5
	add      r2, r6, #0x34c           ; 020AC184 d32f86e2
	ldr      r0, [sb, #0x20]          ; 020AC188 200099e5
	ldr      r1, [sb, #0x3c]          ; 020AC18C 3c1099e5
	add      r2, r2, #0xc00           ; 020AC190 032b82e2
	bl       Sub_020AA1C4             ; 020AC194 0af8ffeb
	str      r0, [sb, #0x44]          ; 020AC198 440089e5
.loc_020AC19C:
	mov      r0, #1                   ; 020AC19C 0100a0e3
	add      sp, sp, #8               ; 020AC1A0 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020AC1A4 f883bde8


Sub_020AC1A8::
; General logic (not yet identified)
; arm at 0x020AC1A8, 0xD0 bytes
; calls: FieldActorsUpdate, Sub_020A61A4, Sub_020A6204, Sub_020A621C, Sub_020A6D14, Sub_020A9970
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020AC1A8 10402de9
	mov      r4, r0                   ; 020AC1AC 0040a0e1
	ldr      r1, [r4, #0x34]          ; 020AC1B0 341094e5
	ldr      r0, [r4, #0x3c]          ; 020AC1B4 3c0094e5
	ldrsh    r2, [r1, #4]             ; 020AC1B8 f420d1e1
	ldrsh    r3, [r1, #6]             ; 020AC1BC f630d1e1
	ldr      r1, [r4, #0x2c]          ; 020AC1C0 2c1094e5
	bl       FieldActorsUpdate        ; 020AC1C4 e2e9ffeb
	ldr      r0, [r4, #0x40]          ; 020AC1C8 400094e5
	ldr      r1, [r4, #0x2c]          ; 020AC1CC 2c1094e5
	bl       Sub_020A61A4             ; 020AC1D0 f3e7ffeb
	ldr      r0, [r4, #0x40]          ; 020AC1D4 400094e5
	bl       Sub_020A6204             ; 020AC1D8 09e8ffeb
	ldr      r1, [r4, #0x34]          ; 020AC1DC 341094e5
	strh     r0, [r1, #0x1c]          ; 020AC1E0 bc01c1e1
	ldr      r0, [r4, #0x40]          ; 020AC1E4 400094e5
	bl       Sub_020A621C             ; 020AC1E8 0be8ffeb
	ldr      r1, [r4, #0x34]          ; 020AC1EC 341094e5
	strh     r0, [r1, #0x1e]          ; 020AC1F0 be01c1e1
	ldr      r2, [r4, #0x34]          ; 020AC1F4 342094e5
	ldrsh    r0, [r2, #4]             ; 020AC1F8 f400d2e1
	ldrsh    r1, [r2, #0x1c]          ; 020AC1FC fc11d2e1
	sub      r0, r0, #0x100           ; 020AC200 010c40e2
	lsl      r0, r0, #0x10            ; 020AC204 0008a0e1
	cmp      r1, r0, asr #16          ; 020AC208 400851e1
	asr      r0, r0, #0x10            ; 020AC20C 4008a0e1
	strhgt   r0, [r2, #0x1c]          ; 020AC210 bc01c2c1
	bgt      .loc_020AC224            ; 020AC214 020000ca
	cmp      r1, #0                   ; 020AC218 000051e3
	movlt    r0, #0                   ; 020AC21C 0000a0b3
	strhlt   r0, [r2, #0x1c]          ; 020AC220 bc01c2b1
.loc_020AC224:
	ldr      r2, [r4, #0x34]          ; 020AC224 342094e5
	ldrsh    r0, [r2, #6]             ; 020AC228 f600d2e1
	ldrsh    r1, [r2, #0x1e]          ; 020AC22C fe11d2e1
	sub      r0, r0, #0xc0            ; 020AC230 c00040e2
	lsl      r0, r0, #0x10            ; 020AC234 0008a0e1
	cmp      r1, r0, asr #16          ; 020AC238 400851e1
	asr      r0, r0, #0x10            ; 020AC23C 4008a0e1
	strhgt   r0, [r2, #0x1e]          ; 020AC240 be01c2c1
	bgt      .loc_020AC254            ; 020AC244 020000ca
	cmp      r1, #0                   ; 020AC248 000051e3
	movlt    r0, #0                   ; 020AC24C 0000a0b3
	strhlt   r0, [r2, #0x1e]          ; 020AC250 be01c2b1
.loc_020AC254:
	ldr      r2, [r4, #0x34]          ; 020AC254 342094e5
	ldr      r0, [r4, #0x3c]          ; 020AC258 3c0094e5
	ldrsh    r1, [r2, #0x1c]          ; 020AC25C fc11d2e1
	ldrsh    r2, [r2, #0x1e]          ; 020AC260 fe21d2e1
	bl       Sub_020A6D14             ; 020AC264 aaeaffeb
	ldr      r0, [r4, #0x34]          ; 020AC268 340094e5
	bl       Sub_020A9970             ; 020AC26C bff5ffeb
	mov      r0, #0                   ; 020AC270 0000a0e3
	pop      {r4, pc}                 ; 020AC274 1080bde8


Sub_020AC278::
; General logic (not yet identified)
; arm at 0x020AC278, 0x138 bytes
; calls: FieldActorsUpdate, Sub_020A61A4, Sub_020A6204, Sub_020A621C, Sub_020A6D14, Sub_020A9970, Sub_020AA094, TouchGetFlag ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AC278 38402de9
	mov      r5, r0                   ; 020AC27C 0050a0e1
	ldr      r1, [r5, #0x34]          ; 020AC280 341095e5
	ldr      r0, [r5, #0x3c]          ; 020AC284 3c0095e5
	ldrsh    r2, [r1, #4]             ; 020AC288 f420d1e1
	ldrsh    r3, [r1, #6]             ; 020AC28C f630d1e1
	ldr      r1, [r5, #0x2c]          ; 020AC290 2c1095e5
	bl       FieldActorsUpdate        ; 020AC294 aee9ffeb
	ldr      r0, [r5, #0x40]          ; 020AC298 400095e5
	ldr      r1, [r5, #0x2c]          ; 020AC29C 2c1095e5
	bl       Sub_020A61A4             ; 020AC2A0 bfe7ffeb
	ldr      r0, [r5, #0x40]          ; 020AC2A4 400095e5
	bl       Sub_020A6204             ; 020AC2A8 d5e7ffeb
	ldr      r1, [r5, #0x34]          ; 020AC2AC 341095e5
	strh     r0, [r1, #0x1c]          ; 020AC2B0 bc01c1e1
	ldr      r0, [r5, #0x40]          ; 020AC2B4 400095e5
	bl       Sub_020A621C             ; 020AC2B8 d7e7ffeb
	ldr      r1, [r5, #0x34]          ; 020AC2BC 341095e5
	strh     r0, [r1, #0x1e]          ; 020AC2C0 be01c1e1
	ldr      r2, [r5, #0x34]          ; 020AC2C4 342095e5
	ldrsh    r0, [r2, #4]             ; 020AC2C8 f400d2e1
	ldrsh    r1, [r2, #0x1c]          ; 020AC2CC fc11d2e1
	sub      r0, r0, #0x100           ; 020AC2D0 010c40e2
	lsl      r0, r0, #0x10            ; 020AC2D4 0008a0e1
	cmp      r1, r0, asr #16          ; 020AC2D8 400851e1
	asr      r0, r0, #0x10            ; 020AC2DC 4008a0e1
	strhgt   r0, [r2, #0x1c]          ; 020AC2E0 bc01c2c1
	bgt      .loc_020AC2F4            ; 020AC2E4 020000ca
	cmp      r1, #0                   ; 020AC2E8 000051e3
	movlt    r0, #0                   ; 020AC2EC 0000a0b3
	strhlt   r0, [r2, #0x1c]          ; 020AC2F0 bc01c2b1
.loc_020AC2F4:
	ldr      r2, [r5, #0x34]          ; 020AC2F4 342095e5
	ldrsh    r0, [r2, #6]             ; 020AC2F8 f600d2e1
	ldrsh    r1, [r2, #0x1e]          ; 020AC2FC fe11d2e1
	sub      r0, r0, #0xc0            ; 020AC300 c00040e2
	lsl      r0, r0, #0x10            ; 020AC304 0008a0e1
	cmp      r1, r0, asr #16          ; 020AC308 400851e1
	asr      r0, r0, #0x10            ; 020AC30C 4008a0e1
	strhgt   r0, [r2, #0x1e]          ; 020AC310 be01c2c1
	bgt      .loc_020AC324            ; 020AC314 020000ca
	cmp      r1, #0                   ; 020AC318 000051e3
	movlt    r0, #0                   ; 020AC31C 0000a0b3
	strhlt   r0, [r2, #0x1e]          ; 020AC320 be01c2b1
.loc_020AC324:
	ldr      r2, [r5, #0x34]          ; 020AC324 342095e5
	ldr      r0, [r5, #0x3c]          ; 020AC328 3c0095e5
	ldrsh    r1, [r2, #0x1c]          ; 020AC32C fc11d2e1
	ldrsh    r2, [r2, #0x1e]          ; 020AC330 fe21d2e1
	bl       Sub_020A6D14             ; 020AC334 76eaffeb
	ldr      r0, [r5, #0x34]          ; 020AC338 340095e5
	bl       Sub_020A9970             ; 020AC33C 8bf5ffeb
	ldr      r0, [r5, #0x44]          ; 020AC340 440095e5
	ldr      r1, [r5, #0x54]          ; 020AC344 541095e5
	bl       Sub_020AA094             ; 020AC348 51f7ffeb
	movs     r4, r0                   ; 020AC34C 0040b0e1
	bne      .loc_020AC3A8            ; 020AC350 1400001a
	bl       TouchGetFlag             ; 020AC354 013cffeb
	cmp      r0, #0                   ; 020AC358 000050e3
	ldrne    r0, [r5, #0x5c]          ; 020AC35C 5c009515
	addne    r0, r0, #1               ; 020AC360 01008012
	moveq    r0, #0                   ; 020AC364 0000a003
	str      r0, [r5, #0x5c]          ; 020AC368 5c0085e5
	mov      r0, r0                   ; 020AC36C 0000a0e1
	cmp      r0, #3                   ; 020AC370 030050e3
	blt      .loc_020AC3A8            ; 020AC374 0b0000ba
	ldr      r1, [r5, #0x34]          ; 020AC378 341095e5
	ldr      r0, [r5, #0x20]          ; 020AC37C 200095e5
	ldrsh    r2, [r1, #0x1c]          ; 020AC380 fc21d1e1
	ldrsh    r3, [r1, #0x1e]          ; 020AC384 fe31d1e1
	mov      r1, #0xe                 ; 020AC388 0e10a0e3
	bl       CacheMpu_020A5A10        ; 020AC38C 9fe5ffeb
	mov      r1, #3                   ; 020AC390 0310a0e3
	mov      r0, #0x6a                ; 020AC394 6a00a0e3
	str      r1, [r5, #0x30]          ; 020AC398 301085e5
	bl       EventFlagSet             ; 020AC39C 2e0300eb
	mov      r0, #0                   ; 020AC3A0 0000a0e3
	str      r0, [r5, #0x5c]          ; 020AC3A4 5c0085e5
.loc_020AC3A8:
	mov      r0, r4                   ; 020AC3A8 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020AC3AC 3880bde8


Sub_020AC3B0::
; General logic (not yet identified)
; arm at 0x020AC3B0, 0xE4 bytes
; calls: Sub_020A5A84, Sub_020A6D14, Sub_020A9970, Sub_020A5AE0, EventFlagClear
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020AC3B0 18402de9
	sub      sp, sp, #4               ; 020AC3B4 04d04de2
	mov      r4, r0                   ; 020AC3B8 0040a0e1
	add      r0, sp, #2               ; 020AC3BC 02008de2
	add      r1, sp, #0               ; 020AC3C0 00108de2
	bl       Sub_020A5A84             ; 020AC3C4 aee5ffeb
	cmp      r0, #0                   ; 020AC3C8 000050e3
	beq      .loc_020AC464            ; 020AC3CC 2400000a
	ldrsh    r1, [sp, #2]             ; 020AC3D0 f210dde1
	ldr      r0, [r4, #0x34]          ; 020AC3D4 340094e5
	strh     r1, [r0, #0x1c]          ; 020AC3D8 bc11c0e1
	ldrsh    r1, [sp]                 ; 020AC3DC f010dde1
	ldr      r0, [r4, #0x34]          ; 020AC3E0 340094e5
	strh     r1, [r0, #0x1e]          ; 020AC3E4 be11c0e1
	ldr      r2, [r4, #0x34]          ; 020AC3E8 342094e5
	ldrsh    r0, [r2, #4]             ; 020AC3EC f400d2e1
	ldrsh    r1, [r2, #0x1c]          ; 020AC3F0 fc11d2e1
	sub      r0, r0, #0x100           ; 020AC3F4 010c40e2
	lsl      r0, r0, #0x10            ; 020AC3F8 0008a0e1
	cmp      r1, r0, asr #16          ; 020AC3FC 400851e1
	asr      r0, r0, #0x10            ; 020AC400 4008a0e1
	strhgt   r0, [r2, #0x1c]          ; 020AC404 bc01c2c1
	bgt      .loc_020AC418            ; 020AC408 020000ca
	cmp      r1, #0                   ; 020AC40C 000051e3
	movlt    r0, #0                   ; 020AC410 0000a0b3
	strhlt   r0, [r2, #0x1c]          ; 020AC414 bc01c2b1
.loc_020AC418:
	ldr      r2, [r4, #0x34]          ; 020AC418 342094e5
	ldrsh    r0, [r2, #6]             ; 020AC41C f600d2e1
	ldrsh    r1, [r2, #0x1e]          ; 020AC420 fe11d2e1
	sub      r0, r0, #0xc0            ; 020AC424 c00040e2
	lsl      r0, r0, #0x10            ; 020AC428 0008a0e1
	cmp      r1, r0, asr #16          ; 020AC42C 400851e1
	asr      r0, r0, #0x10            ; 020AC430 4008a0e1
	strhgt   r0, [r2, #0x1e]          ; 020AC434 be01c2c1
	bgt      .loc_020AC448            ; 020AC438 020000ca
	cmp      r1, #0                   ; 020AC43C 000051e3
	movlt    r0, #0                   ; 020AC440 0000a0b3
	strhlt   r0, [r2, #0x1e]          ; 020AC444 be01c2b1
.loc_020AC448:
	ldr      r2, [r4, #0x34]          ; 020AC448 342094e5
	ldr      r0, [r4, #0x3c]          ; 020AC44C 3c0094e5
	ldrsh    r1, [r2, #0x1c]          ; 020AC450 fc11d2e1
	ldrsh    r2, [r2, #0x1e]          ; 020AC454 fe21d2e1
	bl       Sub_020A6D14             ; 020AC458 2deaffeb
	ldr      r0, [r4, #0x34]          ; 020AC45C 340094e5
	bl       Sub_020A9970             ; 020AC460 42f5ffeb
.loc_020AC464:
	bl       Sub_020A5AE0             ; 020AC464 9de5ffeb
	cmp      r0, #0                   ; 020AC468 000050e3
	beq      .loc_020AC488            ; 020AC46C 0500000a
	mov      r2, #0                   ; 020AC470 0020a0e3
	mov      r1, #1                   ; 020AC474 0110a0e3
	mov      r0, #0x6a                ; 020AC478 6a00a0e3
	str      r2, [r4, #0x5c]          ; 020AC47C 5c2084e5
	str      r1, [r4, #0x30]          ; 020AC480 301084e5
	bl       EventFlagClear           ; 020AC484 040300eb
.loc_020AC488:
	mov      r0, #0                   ; 020AC488 0000a0e3
	add      sp, sp, #4               ; 020AC48C 04d08de2
	pop      {r3, r4, pc}             ; 020AC490 1880bde8


Thunk_020AC494::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AC494, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #0                   ; 020AC494 0000a0e3
	bx       lr                       ; 020AC498 1eff2fe1


Sub_020AC49C::
; General logic (not yet identified)
; arm at 0x020AC49C, 0x48 bytes
; calls: Sub_020A9F00, Sub_020A5F8C, Sub_020A85A8, Sub_020A6E50, Sub_020A68B4, Sub_020A97E8, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020AC49C 10402de9
	mov      r4, r0                   ; 020AC4A0 0040a0e1
	ldr      r0, [r4, #0x44]          ; 020AC4A4 440094e5
	bl       Sub_020A9F00             ; 020AC4A8 94f6ffeb
	ldr      r0, [r4, #0x40]          ; 020AC4AC 400094e5
	bl       Sub_020A5F8C             ; 020AC4B0 b5e6ffeb
	ldr      r0, [r4, #0x38]          ; 020AC4B4 380094e5
	bl       Sub_020A85A8             ; 020AC4B8 3af0ffeb
	ldr      r0, [r4, #0x3c]          ; 020AC4BC 3c0094e5
	bl       Sub_020A6E50             ; 020AC4C0 62eaffeb
	ldr      r0, [r4, #0x3c]          ; 020AC4C4 3c0094e5
	bl       Sub_020A68B4             ; 020AC4C8 f9e8ffeb
	ldr      r0, [r4, #0x34]          ; 020AC4CC 340094e5
	bl       Sub_020A97E8             ; 020AC4D0 c4f4ffeb
	mov      r0, r4                   ; 020AC4D4 0400a0e1
	bl       TaskDelete               ; 020AC4D8 0e33ffeb
	mov      r0, #0                   ; 020AC4DC 0000a0e3
	pop      {r4, pc}                 ; 020AC4E0 1080bde8


Sub_020AC4E4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020AC4E4, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0212301C
	ldr      r2, [pc, #8]             ; 020AC4E4 08209fe5
	mov      r1, #0xa                 ; 020AC4E8 0a10a0e3
	mla      r0, r1, r0, r2           ; 020AC4EC 912020e0
	bx       lr                       ; 020AC4F0 1eff2fe1
	.word    0x0212301C          ; 020AC4F4


Thunk_020AC4F8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AC4F8, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02123600
	ldr      r1, [pc, #4]             ; 020AC4F8 04109fe5
	add      r0, r1, r0, lsl #4       ; 020AC4FC 000281e0
	bx       lr                       ; 020AC500 1eff2fe1
	.word    0x02123600          ; 020AC504


Sub_020AC508::
; Leaf function (calls nothing)
; arm at 0x020AC508, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02122FD0
	ldr      r1, [pc, #8]             ; 020AC508 08109fe5
	lsl      r0, r0, #1               ; 020AC50C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC510 f00091e1
	bx       lr                       ; 020AC514 1eff2fe1
	.word    0x02122FD0          ; 020AC518


Sub_020AC51C::
; Leaf function (calls nothing)
; arm at 0x020AC51C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02122FC4
	ldr      r1, [pc, #8]             ; 020AC51C 08109fe5
	lsl      r0, r0, #1               ; 020AC520 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC524 f00091e1
	bx       lr                       ; 020AC528 1eff2fe1
	.word    0x02122FC4          ; 020AC52C


Sub_020AC530::
; Leaf function (calls nothing)
; arm at 0x020AC530, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02122FDC
	ldr      r1, [pc, #8]             ; 020AC530 08109fe5
	lsl      r0, r0, #1               ; 020AC534 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC538 f00091e1
	bx       lr                       ; 020AC53C 1eff2fe1
	.word    0x02122FDC          ; 020AC540


Sub_020AC544::
; Leaf function (calls nothing)
; arm at 0x020AC544, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02122FEC
	ldr      r1, [pc, #8]             ; 020AC544 08109fe5
	lsl      r0, r0, #1               ; 020AC548 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC54C f00091e1
	bx       lr                       ; 020AC550 1eff2fe1
	.word    0x02122FEC          ; 020AC554


Thunk_020AC558::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AC558, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02122FFC
	ldr      r1, [pc, #4]             ; 020AC558 04109fe5
	add      r0, r1, r0, lsl #4       ; 020AC55C 000281e0
	bx       lr                       ; 020AC560 1eff2fe1
	.word    0x02122FFC          ; 020AC564


Sub_020AC568::
; Leaf function (calls nothing)
; arm at 0x020AC568, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02123304
	ldr      r1, [pc, #8]             ; 020AC568 08109fe5
	lsl      r0, r0, #1               ; 020AC56C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC570 f00091e1
	bx       lr                       ; 020AC574 1eff2fe1
	.word    0x02123304          ; 020AC578


Sub_020AC57C::
; Leaf function (calls nothing)
; arm at 0x020AC57C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021233AC
	ldr      r1, [pc, #8]             ; 020AC57C 08109fe5
	lsl      r0, r0, #1               ; 020AC580 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC584 f00091e1
	bx       lr                       ; 020AC588 1eff2fe1
	.word    0x021233AC          ; 020AC58C


Sub_020AC590::
; Leaf function (calls nothing)
; arm at 0x020AC590, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02123064
	ldr      r1, [pc, #8]             ; 020AC590 08109fe5
	lsl      r0, r0, #1               ; 020AC594 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC598 f00091e1
	bx       lr                       ; 020AC59C 1eff2fe1
	.word    0x02123064          ; 020AC5A0


Sub_020AC5A4::
; Leaf function (calls nothing)
; arm at 0x020AC5A4, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0212310C
	ldr      r1, [pc, #8]             ; 020AC5A4 08109fe5
	lsl      r0, r0, #1               ; 020AC5A8 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC5AC f00091e1
	bx       lr                       ; 020AC5B0 1eff2fe1
	.word    0x0212310C          ; 020AC5B4


Sub_020AC5B8::
; Leaf function (calls nothing)
; arm at 0x020AC5B8, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0212325C
	ldr      r1, [pc, #8]             ; 020AC5B8 08109fe5
	lsl      r0, r0, #1               ; 020AC5BC 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC5C0 f00091e1
	bx       lr                       ; 020AC5C4 1eff2fe1
	.word    0x0212325C          ; 020AC5C8


Sub_020AC5CC::
; Leaf function (calls nothing)
; arm at 0x020AC5CC, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02123454
	ldr      r1, [pc, #8]             ; 020AC5CC 08109fe5
	lsl      r0, r0, #1               ; 020AC5D0 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC5D4 f00091e1
	bx       lr                       ; 020AC5D8 1eff2fe1
	.word    0x02123454          ; 020AC5DC


Sub_020AC5E0::
; Leaf function (calls nothing)
; arm at 0x020AC5E0, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021231B4
	ldr      r1, [pc, #8]             ; 020AC5E0 08109fe5
	lsl      r0, r0, #1               ; 020AC5E4 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC5E8 f00091e1
	bx       lr                       ; 020AC5EC 1eff2fe1
	.word    0x021231B4          ; 020AC5F0


Sub_020AC5F4::
; Leaf function (calls nothing)
; arm at 0x020AC5F4, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02123730
	ldr      r1, [pc, #8]             ; 020AC5F4 08109fe5
	lsl      r0, r0, #1               ; 020AC5F8 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC5FC f00091e1
	bx       lr                       ; 020AC600 1eff2fe1
	.word    0x02123730          ; 020AC604


Sub_020AC608::
; Leaf function (calls nothing)
; arm at 0x020AC608, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x021234FC
	ldr      r1, [pc, #8]             ; 020AC608 08109fe5
	lsl      r0, r0, #1               ; 020AC60C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC610 f00091e1
	bx       lr                       ; 020AC614 1eff2fe1
	.word    0x021234FC          ; 020AC618


Sub_020AC61C::
; General logic (not yet identified)
; arm at 0x020AC61C, 0x9C bytes
; calls: Sub_020AC568, Sub_020AC57C, Sub_020AC590, Sub_020AC5A4, Sub_020AC5B8, Sub_020AC5CC, Sub_020AC5E0
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020AC61C 08402de9
	cmp      r0, #0                   ; 020AC620 000050e3
	mov      r2, #0                   ; 020AC624 0020a0e3
	bne      .loc_020AC638            ; 020AC628 0200001a
	mov      r0, r1                   ; 020AC62C 0100a0e1
	bl       Sub_020AC568             ; 020AC630 ccffffeb
	b        .loc_020AC6AC            ; 020AC634 1c0000ea
.loc_020AC638:
	cmp      r0, #1                   ; 020AC638 010050e3
	bne      .loc_020AC64C            ; 020AC63C 0200001a
	mov      r0, r1                   ; 020AC640 0100a0e1
	bl       Sub_020AC57C             ; 020AC644 ccffffeb
	b        .loc_020AC6AC            ; 020AC648 170000ea
.loc_020AC64C:
	cmp      r0, #2                   ; 020AC64C 020050e3
	bne      .loc_020AC660            ; 020AC650 0200001a
	mov      r0, r1                   ; 020AC654 0100a0e1
	bl       Sub_020AC590             ; 020AC658 ccffffeb
	b        .loc_020AC6AC            ; 020AC65C 120000ea
.loc_020AC660:
	cmp      r0, #3                   ; 020AC660 030050e3
	bne      .loc_020AC674            ; 020AC664 0200001a
	mov      r0, r1                   ; 020AC668 0100a0e1
	bl       Sub_020AC5A4             ; 020AC66C ccffffeb
	b        .loc_020AC6AC            ; 020AC670 0d0000ea
.loc_020AC674:
	cmp      r0, #4                   ; 020AC674 040050e3
	bne      .loc_020AC688            ; 020AC678 0200001a
	mov      r0, r1                   ; 020AC67C 0100a0e1
	bl       Sub_020AC5B8             ; 020AC680 ccffffeb
	b        .loc_020AC6AC            ; 020AC684 080000ea
.loc_020AC688:
	cmp      r0, #5                   ; 020AC688 050050e3
	bne      .loc_020AC69C            ; 020AC68C 0200001a
	mov      r0, r1                   ; 020AC690 0100a0e1
	bl       Sub_020AC5CC             ; 020AC694 ccffffeb
	b        .loc_020AC6AC            ; 020AC698 030000ea
.loc_020AC69C:
	cmp      r0, #6                   ; 020AC69C 060050e3
	bne      .loc_020AC6B0            ; 020AC6A0 0200001a
	mov      r0, r1                   ; 020AC6A4 0100a0e1
	bl       Sub_020AC5E0             ; 020AC6A8 ccffffeb
.loc_020AC6AC:
	mov      r2, r0                   ; 020AC6AC 0020a0e1
.loc_020AC6B0:
	mov      r0, r2                   ; 020AC6B0 0200a0e1
	pop      {r3, pc}                 ; 020AC6B4 0880bde8


Sub_020AC6B8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020AC6B8, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02123CD0
	ldr      r2, [pc, #8]             ; 020AC6B8 08209fe5
	mov      r1, #0xa                 ; 020AC6BC 0a10a0e3
	mla      r0, r1, r0, r2           ; 020AC6C0 912020e0
	bx       lr                       ; 020AC6C4 1eff2fe1
	.word    0x02123CD0          ; 020AC6C8


Thunk_020AC6CC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AC6CC, 0x10 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02123FA8
	ldr      r1, [pc, #4]             ; 020AC6CC 04109fe5
	add      r0, r1, r0, lsl #4       ; 020AC6D0 000281e0
	bx       lr                       ; 020AC6D4 1eff2fe1
	.word    0x02123FA8          ; 020AC6D8


Sub_020AC6DC::
; Leaf function (calls nothing)
; arm at 0x020AC6DC, 0x14 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x02123C18
	ldr      r1, [pc, #8]             ; 020AC6DC 08109fe5
	lsl      r0, r0, #1               ; 020AC6E0 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC6E4 f00091e1
	bx       lr                       ; 020AC6E8 1eff2fe1
	.word    0x02123C18          ; 020AC6EC


Sub_020AC6F0::
; Leaf function (calls nothing)
; arm at 0x020AC6F0, 0x14 bytes
; called from 7 known site(s)
	.arm
	; ptr 0x02123C28
	ldr      r1, [pc, #8]             ; 020AC6F0 08109fe5
	lsl      r0, r0, #1               ; 020AC6F4 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC6F8 f00091e1
	bx       lr                       ; 020AC6FC 1eff2fe1
	.word    0x02123C28          ; 020AC700


Sub_020AC704::
; Leaf function (calls nothing)
; arm at 0x020AC704, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02123C70
	ldr      r1, [pc, #8]             ; 020AC704 08109fe5
	lsl      r0, r0, #1               ; 020AC708 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC70C f00091e1
	bx       lr                       ; 020AC710 1eff2fe1
	.word    0x02123C70          ; 020AC714


Sub_020AC718::
; Leaf function (calls nothing)
; arm at 0x020AC718, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02123E58
	ldr      r1, [pc, #8]             ; 020AC718 08109fe5
	lsl      r0, r0, #1               ; 020AC71C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC720 f00091e1
	bx       lr                       ; 020AC724 1eff2fe1
	.word    0x02123E58          ; 020AC728


Sub_020AC72C::
; Leaf function (calls nothing)
; arm at 0x020AC72C, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02123D20
	ldr      r1, [pc, #8]             ; 020AC72C 08109fe5
	lsl      r0, r0, #1               ; 020AC730 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC734 f00091e1
	bx       lr                       ; 020AC738 1eff2fe1
	.word    0x02123D20          ; 020AC73C


Thunk_020AC740::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AC740, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02123CA0
	ldr      r1, [pc, #4]             ; 020AC740 04109fe5
	add      r0, r1, r0, lsl #4       ; 020AC744 000281e0
	bx       lr                       ; 020AC748 1eff2fe1
	.word    0x02123CA0          ; 020AC74C


WorldSub_020AC750::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020AC750, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02124404
	ldr      r2, [pc, #8]             ; 020AC750 08209fe5
	mov      r1, #0xa                 ; 020AC754 0a10a0e3
	mla      r0, r1, r0, r2           ; 020AC758 912020e0
	bx       lr                       ; 020AC75C 1eff2fe1
	.word    0x02124404          ; 020AC760


WorldSub_020AC764::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AC764, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02124438
	ldr      r1, [pc, #4]             ; 020AC764 04109fe5
	add      r0, r1, r0, lsl #4       ; 020AC768 000281e0
	bx       lr                       ; 020AC76C 1eff2fe1
	.word    0x02124438          ; 020AC770


WorldSub_020AC774::
; Leaf function (calls nothing)
; arm at 0x020AC774, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0212441E
	ldr      r1, [pc, #8]             ; 020AC774 08109fe5
	lsl      r0, r0, #1               ; 020AC778 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC77C f00091e1
	bx       lr                       ; 020AC780 1eff2fe1
	.word    0x0212441E          ; 020AC784


Sub_020AC788::
; Leaf function (calls nothing)
; arm at 0x020AC788, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021243E8
	ldr      r1, [pc, #8]             ; 020AC788 08109fe5
	lsl      r0, r0, #1               ; 020AC78C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC790 f00091e1
	bx       lr                       ; 020AC794 1eff2fe1
	.word    0x021243E8          ; 020AC798


Sub_020AC79C::
; Leaf function (calls nothing)
; arm at 0x020AC79C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021243FC
	ldr      r1, [pc, #8]             ; 020AC79C 08109fe5
	lsl      r0, r0, #1               ; 020AC7A0 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020AC7A4 f00091e1
	bx       lr                       ; 020AC7A8 1eff2fe1
	.word    0x021243FC          ; 020AC7AC


WorldSub_020AC7B0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AC7B0, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0212440E
	ldr      r1, [pc, #4]             ; 020AC7B0 04109fe5
	add      r0, r1, r0, lsl #4       ; 020AC7B4 000281e0
	bx       lr                       ; 020AC7B8 1eff2fe1
	.word    0x0212440E          ; 020AC7BC


DataTablesInit::
; General logic (not yet identified)
; arm at 0x020AC7C0, 0x18 bytes
; calls: SpeciesTablesInit, SkillPointersInit, TraitPointersInit, ItemEffectPointersInit
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020AC7C0 08402de9
	bl       SpeciesTablesInit        ; 020AC7C4 520000eb
	bl       SkillPointersInit        ; 020AC7C8 8b0000eb
	bl       TraitPointersInit        ; 020AC7CC a80000eb
	bl       ItemEffectPointersInit   ; 020AC7D0 0d0100eb
	pop      {r3, pc}                 ; 020AC7D4 0880bde8


SpeciesGetInfo::
; species_get_info(species_id): returns a pointer to an 8-byte pair
; {stat_record*, text_record*} for ids 0..742, or 0 if out of range.  First
; use runs species_tables_init.  stat_record (0x38 bytes) holds base stats,
; the attribute/growth class and the first skill; text_record (0x14 bytes)
; holds the name message id at +0xE.  See tools/species_table.py.
; arm at 0x020AC7D8, 0x50 bytes
; calls: SpeciesTablesInit
; called from 102 known site(s)
	.arm
	push     {r4, lr}                 ; 020AC7D8 10402de9
	ldr      r1, [pc, #0x38]          ; 020AC7DC 38109fe5
	mov      r4, r0                   ; 020AC7E0 0040a0e1
	ldr      r0, [r1]                 ; 020AC7E4 000091e5
	tst      r0, #1                   ; 020AC7E8 010010e3
	bne      .loc_020AC7F4            ; 020AC7EC 0000001a
	bl       SpeciesTablesInit        ; 020AC7F0 470000eb
.loc_020AC7F4:
	cmp      r4, #0                   ; 020AC7F4 000054e3
	blt      .loc_020AC808            ; 020AC7F8 020000ba
	ldr      r0, [pc, #0x1c]          ; 020AC7FC 1c009fe5
	cmp      r4, r0                   ; 020AC800 000054e1
	blt      .loc_020AC810            ; 020AC804 010000ba
.loc_020AC808:
	mov      r0, #0                   ; 020AC808 0000a0e3
	pop      {r4, pc}                 ; 020AC80C 1080bde8
.loc_020AC810:
	; ptr 0x02154278
	ldr      r0, [pc, #0xc]           ; 020AC810 0c009fe5
	add      r0, r0, r4, lsl #3       ; 020AC814 840180e0
	pop      {r4, pc}                 ; 020AC818 1080bde8
	.word    0x022366E8          ; 020AC81C
	.word    0x000002E7          ; 020AC820
	.word    0x02154278          ; 020AC824


SkillGetRecord::
; General logic (not yet identified)
; arm at 0x020AC828, 0x50 bytes
; calls: SkillPointersInit
; called from 9 known site(s)
	.arm
	push     {r4, lr}                 ; 020AC828 10402de9
	ldr      r1, [pc, #0x38]          ; 020AC82C 38109fe5
	mov      r4, r0                   ; 020AC830 0040a0e1
	ldr      r0, [r1]                 ; 020AC834 000091e5
	tst      r0, #2                   ; 020AC838 020010e3
	bne      .loc_020AC844            ; 020AC83C 0000001a
	bl       SkillPointersInit        ; 020AC840 6d0000eb
.loc_020AC844:
	cmp      r4, #0                   ; 020AC844 000054e3
	blt      .loc_020AC858            ; 020AC848 020000ba
	ldr      r0, [pc, #0x1c]          ; 020AC84C 1c009fe5
	cmp      r4, r0                   ; 020AC850 000054e1
	blt      .loc_020AC860            ; 020AC854 010000ba
.loc_020AC858:
	mov      r0, #0                   ; 020AC858 0000a0e3
	pop      {r4, pc}                 ; 020AC85C 1080bde8
.loc_020AC860:
	; ptr 0x02153850
	ldr      r0, [pc, #0xc]           ; 020AC860 0c009fe5
	add      r0, r0, r4, lsl #2       ; 020AC864 040180e0
	pop      {r4, pc}                 ; 020AC868 1080bde8
	.word    0x022366E8          ; 020AC86C
	.word    0x0000028A          ; 020AC870
	.word    0x02153850          ; 020AC874


TraitGetRecord::
; General logic (not yet identified)
; arm at 0x020AC878, 0x38 bytes
; calls: TraitPointersInit
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 020AC878 10402de9
	ldr      r1, [pc, #0x24]          ; 020AC87C 24109fe5
	mov      r4, r0                   ; 020AC880 0040a0e1
	ldr      r0, [r1]                 ; 020AC884 000091e5
	tst      r0, #4                   ; 020AC888 040010e3
	bne      .loc_020AC894            ; 020AC88C 0000001a
	bl       TraitPointersInit        ; 020AC890 770000eb
.loc_020AC894:
	cmp      r4, #0x48                ; 020AC894 480054e3
	movhs    r0, #0                   ; 020AC898 0000a023
	; ptr 0x02153730
	ldrlo    r0, [pc, #8]             ; 020AC89C 08009f35
	addlo    r0, r0, r4, lsl #2       ; 020AC8A0 04018030
	pop      {r4, pc}                 ; 020AC8A4 1080bde8
	.word    0x022366E8          ; 020AC8A8
	.word    0x02153730          ; 020AC8AC


EnemyGetRecord::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020AC8B0, 0x34 bytes
; called from 0 known site(s)
	.arm
	cmp      r0, #0                   ; 020AC8B0 000050e3
	blt      .loc_020AC8C4            ; 020AC8B4 020000ba
	ldr      r1, [pc, #0x1c]          ; 020AC8B8 1c109fe5
	cmp      r0, r1                   ; 020AC8BC 010050e1
	blt      .loc_020AC8CC            ; 020AC8C0 010000ba
.loc_020AC8C4:
	mov      r0, #0                   ; 020AC8C4 0000a0e3
	bx       lr                       ; 020AC8C8 1eff2fe1
.loc_020AC8CC:
	; ptr 0x0213782C
	ldr      r2, [pc, #0xc]           ; 020AC8CC 0c209fe5
	mov      r1, #0x38                ; 020AC8D0 3810a0e3
	mla      r0, r1, r0, r2           ; 020AC8D4 912020e0
	bx       lr                       ; 020AC8D8 1eff2fe1
	.word    0x00000246          ; 020AC8DC
	.word    0x0213782C          ; 020AC8E0


ItemGetRecord::
; Leaf function (calls nothing)
; arm at 0x020AC8E4, 0x30 bytes
; called from 67 known site(s)
	.arm
	cmp      r0, #0                   ; 020AC8E4 000050e3
	blt      .loc_020AC8F8            ; 020AC8E8 020000ba
	ldr      r1, [pc, #0x18]          ; 020AC8EC 18109fe5
	cmp      r0, r1                   ; 020AC8F0 010050e1
	blt      .loc_020AC900            ; 020AC8F4 010000ba
.loc_020AC8F8:
	mov      r0, #0                   ; 020AC8F8 0000a0e3
	bx       lr                       ; 020AC8FC 1eff2fe1
.loc_020AC900:
	; ptr 0x021559B0
	ldr      r1, [pc, #8]             ; 020AC900 08109fe5
	add      r0, r1, r0, lsl #4       ; 020AC904 000281e0
	bx       lr                       ; 020AC908 1eff2fe1
	.word    0x000003B9          ; 020AC90C
	.word    0x021559B0          ; 020AC910


SpeciesTablesInit::
; species_tables_init: one-time setup of the species tables.  Fixes up all 376
; stat records, then converts each of the 743 index entries (id -> record
; numbers) at 0x02154278 from record numbers into real pointers (-1 stays 0).
; arm at 0x020AC914, 0xE8 bytes
; calls: SpeciesSub_020ACAE4, SpeciesSub_020ACB48, SpeciesSub_020ACB94
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020AC914 f84f2de9
	ldr      r0, [pc, #0xcc]          ; 020AC918 cc009fe5
	ldr      r0, [r0]                 ; 020AC91C 000090e5
	tst      r0, #1                   ; 020AC920 010010e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020AC924 f88fbd18
	mov      sl, #0                   ; 020AC928 00a0a0e3
	; ptr 0x021325EC
	ldr      r5, [pc, #0xbc]          ; 020AC92C bc509fe5
	mov      r4, #0x38                ; 020AC930 3840a0e3
	b        .loc_020AC944            ; 020AC934 020000ea
.loc_020AC938:
	mla      r0, sl, r4, r5           ; 020AC938 9a5420e0
	bl       SpeciesSub_020ACAE4      ; 020AC93C 680000eb
	add      sl, sl, #1               ; 020AC940 01a08ae2
.loc_020AC944:
	cmp      sl, #0x178               ; 020AC944 5e0f5ae3
	blo      .loc_020AC938            ; 020AC948 faffff3a
	mvn      r6, #0                   ; 020AC94C 0060e0e3
	mov      sl, #0                   ; 020AC950 00a0a0e3
	add      r4, r6, #0x2e8           ; 020AC954 ba4f86e2
	; ptr 0x02154278
	ldr      sb, [pc, #0x94]          ; 020AC958 94909fe5
	; ptr 0x021325EC
	ldr      r8, [pc, #0x8c]          ; 020AC95C 8c809fe5
	; ptr 0x02129FC8
	ldr      r7, [pc, #0x90]          ; 020AC960 90709fe5
	mov      r5, #0x38                ; 020AC964 3850a0e3
	mov      fp, #0x14                ; 020AC968 14b0a0e3
	b        .loc_020AC9D0            ; 020AC96C 170000ea
.loc_020AC970:
	ldr      r1, [sb, sl, lsl #3]     ; 020AC970 8a1199e7
	add      r0, sb, sl, lsl #3       ; 020AC974 8a0189e0
	mov      r2, #0                   ; 020AC978 0020a0e3
	cmp      r1, r6                   ; 020AC97C 060051e1
	mlane    r2, r1, r5, r8           ; 020AC980 91852210
	ldr      r0, [r0, #4]             ; 020AC984 040090e5
	mov      r1, #0                   ; 020AC988 0010a0e3
	cmp      r0, r6                   ; 020AC98C 060050e1
	mlane    r1, r0, fp, r7           ; 020AC990 907b2110
	str      r2, [sb, sl, lsl #3]     ; 020AC994 8a2189e7
	add      r0, sb, sl, lsl #3       ; 020AC998 8a0189e0
	str      r1, [r0, #4]             ; 020AC99C 041080e5
	ldr      r0, [sb, sl, lsl #3]     ; 020AC9A0 8a0199e7
	cmp      r0, #0                   ; 020AC9A4 000050e3
	beq      .loc_020AC9CC            ; 020AC9A8 0700000a
	mov      r0, sl                   ; 020AC9AC 0a00a0e1
	bl       SpeciesSub_020ACB48      ; 020AC9B0 640000eb
	mov      r1, #0x38                ; 020AC9B4 3810a0e3
	ldr      r2, [sb, sl, lsl #3]     ; 020AC9B8 8a2199e7
	mla      r1, sl, r1, r8           ; 020AC9BC 9a8121e0
	str      r0, [r2, #0x30]          ; 020AC9C0 300082e5
	mov      r0, sl                   ; 020AC9C4 0a00a0e1
	bl       SpeciesSub_020ACB94      ; 020AC9C8 710000eb
.loc_020AC9CC:
	add      sl, sl, #1               ; 020AC9CC 01a08ae2
.loc_020AC9D0:
	cmp      sl, r4                   ; 020AC9D0 04005ae1
	blt      .loc_020AC970            ; 020AC9D4 e5ffffba
	ldr      r0, [pc, #0xc]           ; 020AC9D8 0c009fe5
	ldr      r1, [r0]                 ; 020AC9DC 001090e5
	orr      r1, r1, #1               ; 020AC9E0 011081e3
	str      r1, [r0]                 ; 020AC9E4 001080e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020AC9E8 f88fbde8
	.word    0x022366E8          ; 020AC9EC
	.word    0x021325EC          ; 020AC9F0
	.word    0x02154278          ; 020AC9F4
	.word    0x02129FC8          ; 020AC9F8


SkillPointersInit::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020AC9FC, 0x78 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020AC9FC 70402de9
	ldr      r0, [pc, #0x5c]          ; 020ACA00 5c009fe5
	ldr      r0, [r0]                 ; 020ACA04 000090e5
	tst      r0, #2                   ; 020ACA08 020010e3
	popne    {r4, r5, r6, pc}         ; 020ACA0C 7080bd18
	mov      r5, #0                   ; 020ACA10 0050a0e3
	; ptr 0x02153850
	ldr      r4, [pc, #0x4c]          ; 020ACA14 4c409fe5
	; ptr 0x0212D9C0
	ldr      r3, [pc, #0x4c]          ; 020ACA18 4c309fe5
	mov      ip, r5                   ; 020ACA1C 05c0a0e1
	mvn      r2, #0                   ; 020ACA20 0020e0e3
	mov      r1, #0x1e                ; 020ACA24 1e10a0e3
	ldr      r0, [pc, #0x40]          ; 020ACA28 40009fe5
	b        .loc_020ACA48            ; 020ACA2C 050000ea
.loc_020ACA30:
	ldr      lr, [r4, r5, lsl #2]     ; 020ACA30 05e194e7
	mov      r6, ip                   ; 020ACA34 0c60a0e1
	cmp      lr, r2                   ; 020ACA38 02005ee1
	mlane    r6, lr, r1, r3           ; 020ACA3C 9e312610
	str      r6, [r4, r5, lsl #2]     ; 020ACA40 056184e7
	add      r5, r5, #1               ; 020ACA44 015085e2
.loc_020ACA48:
	cmp      r5, r0                   ; 020ACA48 000055e1
	blt      .loc_020ACA30            ; 020ACA4C f7ffffba
	ldr      r0, [pc, #0xc]           ; 020ACA50 0c009fe5
	ldr      r1, [r0]                 ; 020ACA54 001090e5
	orr      r1, r1, #2               ; 020ACA58 021081e3
	str      r1, [r0]                 ; 020ACA5C 001080e5
	pop      {r4, r5, r6, pc}         ; 020ACA60 7080bde8
	.word    0x022366E8          ; 020ACA64
	.word    0x02153850          ; 020ACA68
	.word    0x0212D9C0          ; 020ACA6C
	.word    0x0000028A          ; 020ACA70


TraitPointersInit::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020ACA74, 0x70 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ACA74 38402de9
	ldr      r0, [pc, #0x58]          ; 020ACA78 58009fe5
	ldr      r0, [r0]                 ; 020ACA7C 000090e5
	tst      r0, #4                   ; 020ACA80 040010e3
	popne    {r3, r4, r5, pc}         ; 020ACA84 3880bd18
	mov      r4, #0                   ; 020ACA88 0040a0e3
	; ptr 0x02153730
	ldr      lr, [pc, #0x48]          ; 020ACA8C 48e09fe5
	; ptr 0x02124948
	ldr      r2, [pc, #0x48]          ; 020ACA90 48209fe5
	mov      r3, r4                   ; 020ACA94 0430a0e1
	mvn      r1, #0                   ; 020ACA98 0010e0e3
	mov      r0, #0xa                 ; 020ACA9C 0a00a0e3
	b        .loc_020ACABC            ; 020ACAA0 050000ea
.loc_020ACAA4:
	ldr      ip, [lr, r4, lsl #2]     ; 020ACAA4 04c19ee7
	mov      r5, r3                   ; 020ACAA8 0350a0e1
	cmp      ip, r1                   ; 020ACAAC 01005ce1
	mlane    r5, ip, r0, r2           ; 020ACAB0 9c202510
	str      r5, [lr, r4, lsl #2]     ; 020ACAB4 04518ee7
	add      r4, r4, #1               ; 020ACAB8 014084e2
.loc_020ACABC:
	cmp      r4, #0x48                ; 020ACABC 480054e3
	blt      .loc_020ACAA4            ; 020ACAC0 f7ffffba
	ldr      r0, [pc, #0xc]           ; 020ACAC4 0c009fe5
	ldr      r1, [r0]                 ; 020ACAC8 001090e5
	orr      r1, r1, #4               ; 020ACACC 041081e3
	str      r1, [r0]                 ; 020ACAD0 001080e5
	pop      {r3, r4, r5, pc}         ; 020ACAD4 3880bde8
	.word    0x022366E8          ; 020ACAD8
	.word    0x02153730          ; 020ACADC
	.word    0x02124948          ; 020ACAE0


SpeciesSub_020ACAE4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020ACAE4, 0x64 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ACAE4 38402de9
	cmp      r0, #0                   ; 020ACAE8 000050e3
	popeq    {r3, r4, r5, pc}         ; 020ACAEC 3880bd08
	ldrsb    r4, [r0, #3]             ; 020ACAF0 d340d0e1
	ldrsb    r5, [r0, #4]             ; 020ACAF4 d450d0e1
	mov      lr, #0                   ; 020ACAF8 00e0a0e3
	; ptr 0x02124568
	ldr      ip, [pc, #0x40]          ; 020ACAFC 40c09fe5
	mov      r1, #6                   ; 020ACB00 0610a0e3
	b        .loc_020ACB2C            ; 020ACB04 080000ea
.loc_020ACB08:
	mul      r3, lr, r1               ; 020ACB08 9e0103e0
	ldrsb    r2, [ip, r3]             ; 020ACB0C d3209ce1
	add      lr, lr, #1               ; 020ACB10 01e08ee2
	cmp      r4, r2                   ; 020ACB14 020054e1
	addeq    r3, ip, r3               ; 020ACB18 03308c00
	ldrsbeq  r2, [r3, #1]             ; 020ACB1C d120d301
	cmpeq    r5, r2                   ; 020ACB20 02005501
	addeq    r2, r3, #2               ; 020ACB24 02208302
	streq    r2, [r0, #0x2c]          ; 020ACB28 2c208005
.loc_020ACB2C:
	cmp      lr, #0x3a                ; 020ACB2C 3a005ee3
	popge    {r3, r4, r5, pc}         ; 020ACB30 3880bda8
	ldr      r2, [r0, #0x2c]          ; 020ACB34 2c2090e5
	cmp      r2, #0                   ; 020ACB38 000052e3
	beq      .loc_020ACB08            ; 020ACB3C f1ffff0a
	pop      {r3, r4, r5, pc}         ; 020ACB40 3880bde8
	.word    0x02124568          ; 020ACB44


SpeciesSub_020ACB48::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020ACB48, 0x4C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020ACB48 10402de9
	ldr      r4, [pc, #0x38]          ; 020ACB4C 38409fe5
	mov      lr, #0                   ; 020ACB50 00e0a0e3
	; ptr 0x02127D70
	ldr      r3, [pc, #0x34]          ; 020ACB54 34309fe5
	mov      r1, #0x1c                ; 020ACB58 1c10a0e3
	b        .loc_020ACB7C            ; 020ACB5C 060000ea
.loc_020ACB60:
	mul      ip, lr, r1               ; 020ACB60 9e010ce0
	ldrsh    r2, [r3, ip]             ; 020ACB64 fc2093e1
	cmp      r0, r2                   ; 020ACB68 020050e1
	addeq    r0, r3, ip               ; 020ACB6C 0c008300
	addeq    r0, r0, #4               ; 020ACB70 04008002
	popeq    {r4, pc}                 ; 020ACB74 1080bd08
	add      lr, lr, #1               ; 020ACB78 01e08ee2
.loc_020ACB7C:
	cmp      lr, r4                   ; 020ACB7C 04005ee1
	blt      .loc_020ACB60            ; 020ACB80 f6ffffba
	mov      r0, #0                   ; 020ACB84 0000a0e3
	pop      {r4, pc}                 ; 020ACB88 1080bde8
	.word    0x0000013A          ; 020ACB8C
	.word    0x02127D70          ; 020ACB90


SpeciesSub_020ACB94::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020ACB94, 0x78 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ACB94 38402de9
	cmp      r1, #0                   ; 020ACB98 000051e3
	popeq    {r3, r4, r5, pc}         ; 020ACB9C 3880bd08
	cmp      r0, #0x36                ; 020ACBA0 360050e3
	mvn      r4, #0                   ; 020ACBA4 0040e0e3
	mov      r5, #0                   ; 020ACBA8 0050a0e3
	bge      .loc_020ACBE4            ; 020ACBAC 0c0000aa
	mov      r2, #0x2c                ; 020ACBB0 2c20a0e3
	; ptr 0x02126274
	ldr      lr, [pc, #0x4c]          ; 020ACBB4 4ce09fe5
	mov      r3, r2                   ; 020ACBB8 0230a0e1
.loc_020ACBBC:
	mul      ip, r5, r3               ; 020ACBBC 95030ce0
	ldrsh    ip, [lr, ip]             ; 020ACBC0 fcc09ee1
	cmp      r0, ip                   ; 020ACBC4 0c0050e1
	moveq    r4, r5                   ; 020ACBC8 0540a001
	beq      .loc_020ACBE4            ; 020ACBCC 0400000a
	add      r5, r5, #1               ; 020ACBD0 015085e2
	mul      ip, r5, r2               ; 020ACBD4 95020ce0
	ldrsh    ip, [lr, ip]             ; 020ACBD8 fcc09ee1
	cmp      ip, #0                   ; 020ACBDC 00005ce3
	bge      .loc_020ACBBC            ; 020ACBE0 f5ffffaa
.loc_020ACBE4:
	cmp      r4, #0                   ; 020ACBE4 000054e3
	movlt    r0, #0                   ; 020ACBE8 0000a0b3
	strlt    r0, [r1, #0x34]          ; 020ACBEC 340081b5
	; ptr 0x02126274
	ldrge    r2, [pc, #0x10]          ; 020ACBF0 10209fa5
	movge    r0, #0x2c                ; 020ACBF4 2c00a0a3
	mlage    r0, r4, r0, r2           ; 020ACBF8 942020a0
	addge    r0, r0, #2               ; 020ACBFC 020080a2
	strge    r0, [r1, #0x34]          ; 020ACC00 340081a5
	pop      {r3, r4, r5, pc}         ; 020ACC04 3880bde8
	.word    0x02126274          ; 020ACC08


ItemEffectPointersInit::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020ACC0C, 0x128 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020ACC0C f84f2de9
	ldr      r0, [pc, #0xf4]          ; 020ACC10 f4009fe5
	ldr      r0, [r0]                 ; 020ACC14 000090e5
	tst      r0, #8                   ; 020ACC18 080010e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020ACC1C f88fbd18
	mov      sb, #0                   ; 020ACC20 0090a0e3
	; ptr 0x021559B0
	ldr      r8, [pc, #0xe4]          ; 020ACC24 e4809fe5
	; ptr 0x021246C4
	ldr      r0, [pc, #0xe4]          ; 020ACC28 e4009fe5
	; ptr 0x02124C18
	ldr      r1, [pc, #0xe4]          ; 020ACC2C e4109fe5
	; ptr 0x0212500C
	ldr      r2, [pc, #0xe4]          ; 020ACC30 e4209fe5
	; ptr 0x02125400
	ldr      r3, [pc, #0xe4]          ; 020ACC34 e4309fe5
	; ptr 0x02125928
	ldr      ip, [pc, #0xe4]          ; 020ACC38 e4c09fe5
	; ptr 0x02126BE8
	ldr      lr, [pc, #0xe4]          ; 020ACC3C e4e09fe5
	; ptr 0x02124478
	ldr      r4, [pc, #0xe4]          ; 020ACC40 e4409fe5
	mov      fp, sb                   ; 020ACC44 09b0a0e1
	mov      r5, sb                   ; 020ACC48 0950a0e1
.loc_020ACC4C:
	add      r7, r8, sb, lsl #4       ; 020ACC4C 097288e0
	ldr      r6, [r7, #0xc]           ; 020ACC50 0c6097e5
	lsl      sl, sb, #4               ; 020ACC54 09a2a0e1
	cmp      r6, #0                   ; 020ACC58 000056e3
	strlt    r5, [r7, #0xc]           ; 020ACC5C 0c5087b5
	blt      .loc_020ACCE8            ; 020ACC60 200000ba
	ldrsb    sl, [r8, sl]             ; 020ACC64 daa098e1
	cmp      sl, #6                   ; 020ACC68 06005ae3
	addls    pc, pc, sl, lsl #2       ; 020ACC6C 0af18f90
	b        .loc_020ACCE0            ; 020ACC70 1a0000ea
.loc_020ACC74:
	b        .loc_020ACC90            ; 020ACC74 050000ea
.loc_020ACC78:
	b        .loc_020ACCA0            ; 020ACC78 080000ea
.loc_020ACC7C:
	b        .loc_020ACCAC            ; 020ACC7C 0a0000ea
.loc_020ACC80:
	b        .loc_020ACCB8            ; 020ACC80 0c0000ea
.loc_020ACC84:
	b        .loc_020ACCC4            ; 020ACC84 0e0000ea
.loc_020ACC88:
	b        .loc_020ACCD0            ; 020ACC88 100000ea
.loc_020ACC8C:
	b        .loc_020ACCD8            ; 020ACC8C 110000ea
.loc_020ACC90:
	mov      sl, #0xa                 ; 020ACC90 0aa0a0e3
	mla      sl, r6, sl, r4           ; 020ACC94 964a2ae0
.loc_020ACC98:
	str      sl, [r7, #0xc]           ; 020ACC98 0ca087e5
	b        .loc_020ACCE8            ; 020ACC9C 110000ea
.loc_020ACCA0:
	mov      sl, #0x22                ; 020ACCA0 22a0a0e3
	mla      sl, r6, sl, lr           ; 020ACCA4 96ea2ae0
	b        .loc_020ACC98            ; 020ACCA8 faffffea
.loc_020ACCAC:
	mov      sl, #0x22                ; 020ACCAC 22a0a0e3
	mla      sl, r6, sl, ip           ; 020ACCB0 96ca2ae0
	b        .loc_020ACC98            ; 020ACCB4 f7ffffea
.loc_020ACCB8:
	mov      sl, #0x16                ; 020ACCB8 16a0a0e3
	mla      sl, r6, sl, r3           ; 020ACCBC 963a2ae0
	b        .loc_020ACC98            ; 020ACCC0 f4ffffea
.loc_020ACCC4:
	add      r6, r2, r6, lsl #2       ; 020ACCC4 066182e0
.loc_020ACCC8:
	str      r6, [r7, #0xc]           ; 020ACCC8 0c6087e5
	b        .loc_020ACCE8            ; 020ACCCC 050000ea
.loc_020ACCD0:
	add      r6, r1, r6, lsl #2       ; 020ACCD0 066181e0
	b        .loc_020ACCC8            ; 020ACCD4 fbffffea
.loc_020ACCD8:
	add      r6, r0, r6, lsl #2       ; 020ACCD8 066180e0
	b        .loc_020ACCC8            ; 020ACCDC f9ffffea
.loc_020ACCE0:
	add      r6, r8, sb, lsl #4       ; 020ACCE0 096288e0
	str      fp, [r6, #0xc]           ; 020ACCE4 0cb086e5
.loc_020ACCE8:
	ldr      r6, [pc, #0x40]          ; 020ACCE8 40609fe5
	add      sb, sb, #1               ; 020ACCEC 019089e2
	cmp      sb, r6                   ; 020ACCF0 060059e1
	blt      .loc_020ACC4C            ; 020ACCF4 d4ffffba
	ldr      r0, [pc, #0xc]           ; 020ACCF8 0c009fe5
	ldr      r1, [r0]                 ; 020ACCFC 001090e5
	orr      r1, r1, #8               ; 020ACD00 081081e3
	str      r1, [r0]                 ; 020ACD04 001080e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020ACD08 f88fbde8
	.word    0x022366E8          ; 020ACD0C
	.word    0x021559B0          ; 020ACD10
	.word    0x021246C4          ; 020ACD14
	.word    0x02124C18          ; 020ACD18
	.word    0x0212500C          ; 020ACD1C
	.word    0x02125400          ; 020ACD20
	.word    0x02125928          ; 020ACD24
	.word    0x02126BE8          ; 020ACD28
	.word    0x02124478          ; 020ACD2C
	.word    0x000003B9          ; 020ACD30


NewGameInit::
; New-game init: zero-fills the save block and initialises the inventory
; container; the epilogue at 0x020ACE4C is where starting items can be added.
; arm at 0x020ACD34, 0x128 bytes
; calls: MiCpuFill8, NewSub_020ACFF0, NewSub_020AD01C, PartyInit, DexInit, EggGalleryInit, FarmInit, DigibankInit ...
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020ACD34 70402de9
	; ptr 0x02159540
	ldr      r5, [pc, #0x110]         ; 020ACD38 10519fe5
	mov      r6, r0                   ; 020ACD3C 0060a0e1
	mov      r4, #0                   ; 020ACD40 0040a0e3
	ldr      r0, [r5]                 ; 020ACD44 000095e5
	ldr      r2, [pc, #0x104]         ; 020ACD48 04219fe5
	mov      r1, r4                   ; 020ACD4C 0410a0e1
	bl       MiCpuFill8               ; 020ACD50 8c6cfdeb
	ldr      r0, [r5]                 ; 020ACD54 000095e5
	mov      r1, r4                   ; 020ACD58 0410a0e1
	add      r0, r0, #0xa8            ; 020ACD5C a80080e2
	mov      r2, #0x304               ; 020ACD60 c12fa0e3
	bl       MiCpuFill8               ; 020ACD64 876cfdeb
	ldr      r0, [pc, #0xe8]          ; 020ACD68 e8009fe5
	bl       NewSub_020ACFF0          ; 020ACD6C 9f0000eb
	mov      r0, r6                   ; 020ACD70 0600a0e1
	bl       NewSub_020AD01C          ; 020ACD74 a80000eb
	ldr      r0, [r5]                 ; 020ACD78 000095e5
	str      r4, [r0, #0xc]           ; 020ACD7C 0c4080e5
	ldr      r0, [r5]                 ; 020ACD80 000095e5
	add      r0, r0, #0x3ac           ; 020ACD84 eb0f80e2
	bl       PartyInit                ; 020ACD88 0a0b00eb
	ldr      r0, [r5]                 ; 020ACD8C 000095e5
	add      r0, r0, #0x460           ; 020ACD90 460e80e2
	bl       DexInit                  ; 020ACD94 4b1800eb
	ldr      r0, [r5]                 ; 020ACD98 000095e5
	add      r0, r0, #0x20            ; 020ACD9C 200080e2
	add      r0, r0, #0x1000          ; 020ACDA0 010a80e2
	bl       EggGalleryInit           ; 020ACDA4 6af900eb
	ldr      r0, [r5]                 ; 020ACDA8 000095e5
	add      r0, r0, #0x1d0           ; 020ACDAC 1d0e80e2
	add      r0, r0, #0x1000          ; 020ACDB0 010a80e2
	bl       FarmInit                 ; 020ACDB4 65f600eb
	ldr      r0, [r5]                 ; 020ACDB8 000095e5
	add      r0, r0, #0x17c           ; 020ACDBC 5f0f80e2
	add      r0, r0, #0x1400          ; 020ACDC0 050b80e2
	bl       DigibankInit             ; 020ACDC4 7bf900eb
	ldr      r0, [r5]                 ; 020ACDC8 000095e5
	add      r0, r0, #0x830           ; 020ACDCC 830e80e2
	add      r0, r0, #0x1000          ; 020ACDD0 010a80e2
	bl       DigimonPoolInit          ; 020ACDD4 590c00eb
	ldr      r0, [r5]                 ; 020ACDD8 000095e5
	add      r0, r0, #0xaf0           ; 020ACDDC af0e80e2
	add      r0, r0, #0x2000          ; 020ACDE0 020a80e2
	bl       BagInit                  ; 020ACDE4 4d1200eb
	ldr      r0, [r5]                 ; 020ACDE8 000095e5
	mov      ip, r4                   ; 020ACDEC 04c0a0e1
	ldr      lr, [r0, #0x3ac]         ; 020ACDF0 ace390e5
	add      r1, r0, #0x4000          ; 020ACDF4 011980e2
	str      lr, [r1, #0x70]          ; 020ACDF8 70e081e5
	add      r0, r0, #0x70            ; 020ACDFC 700080e2
	str      ip, [r1, #0x74]          ; 020ACE00 74c081e5
	add      r2, r0, #0x4000          ; 020ACE04 012980e2
	str      ip, [r1, #0x70]          ; 020ACE08 70c081e5
	str      lr, [r2, #4]             ; 020ACE0C 04e082e5
	ldr      r0, [r1, #0x70]          ; 020ACE10 700091e5
	ldr      r1, [r1, #0x74]          ; 020ACE14 741091e5
	cmp      r1, #0                   ; 020ACE18 000051e3
	cmpeq    r0, #0                   ; 020ACE1C 00005003
	bne      .loc_020ACE38            ; 020ACE20 0400001a
	ldm      r2, {r0, r1}             ; 020ACE24 030092e8
	adds     r0, r0, #1               ; 020ACE28 010090e2
	str      r0, [r2]                 ; 020ACE2C 000082e5
	adc      r0, r1, r4               ; 020ACE30 0400a1e0
	str      r0, [r2, #4]             ; 020ACE34 040082e5
.loc_020ACE38:
	mov      r4, #0                   ; 020ACE38 0040a0e3
	mov      r0, r4                   ; 020ACE3C 0400a0e1
	bl       WorldUnlock              ; 020ACE40 a20300eb
	mov      r0, r4                   ; 020ACE44 0400a0e1
	bl       AreaUnlock               ; 020ACE48 8f0300eb
	pop      {r4, r5, r6, pc}         ; 020ACE4C 7080bde8
	.word    0x02159540          ; 020ACE50
	.word    0x0000407C          ; 020ACE54
	.word    0x00002717          ; 020ACE58


SaveDataStore::
; save_data_store(buffer, mode, setup): modes 0 and 1 copy the game's data
; into the buffer, mode 2 creates a new game there; then time, save counter
; and checksum.
; arm at 0x020ACE5C, 0x128 bytes
; calls: Memcpy_02007EA8, BitsetClear, ClockGetSeconds, SaveSub_0209BC58, SaveChecksumClear, SaveChecksumCalc, SaveDataSetAddress, NewGameInit
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020ACE5C 70402de9
	cmp      r1, #0                   ; 020ACE60 000051e3
	mov      r4, r0                   ; 020ACE64 0040a0e1
	mov      r5, r2                   ; 020ACE68 0250a0e1
	cmpne    r1, #1                   ; 020ACE6C 01005113
	beq      .loc_020ACE80            ; 020ACE70 0200000a
	cmp      r1, #2                   ; 020ACE74 020051e3
	beq      .loc_020ACF14            ; 020ACE78 2500000a
	pop      {r4, r5, r6, pc}         ; 020ACE7C 7080bde8
.loc_020ACE80:
	; ptr 0x02159540
	ldr      r0, [pc, #0xec]          ; 020ACE80 ec009fe5
	ldr      r1, [pc, #0xec]          ; 020ACE84 ec109fe5
	ldr      r3, [r0]                 ; 020ACE88 003090e5
	ldr      r2, [r3, #0xc]           ; 020ACE8C 0c2093e5
	add      r2, r2, #1               ; 020ACE90 012082e2
	str      r2, [r3, #0xc]           ; 020ACE94 0c2083e5
	ldr      r2, [r0]                 ; 020ACE98 002090e5
	ldr      r0, [r2, #0xc]           ; 020ACE9C 0c0092e5
	cmp      r0, r1                   ; 020ACEA0 010050e1
	strgt    r1, [r2, #0xc]           ; 020ACEA4 0c1082c5
	; ptr 0x02159540
	ldr      r0, [pc, #0xc4]          ; 020ACEA8 c4009fe5
	ldr      r2, [pc, #0xc8]          ; 020ACEAC c8209fe5
	ldr      r0, [r0]                 ; 020ACEB0 000090e5
	mov      r1, r4                   ; 020ACEB4 0410a0e1
	bl       Memcpy_02007EA8          ; 020ACEB8 fa6bfdeb
	mov      r6, #0x64                ; 020ACEBC 6460a0e3
	add      r5, r4, #0x1bc           ; 020ACEC0 6f5f84e2
.loc_020ACEC4:
	mov      r0, r6                   ; 020ACEC4 0600a0e1
	add      r1, r5, #0x1400          ; 020ACEC8 051b85e2
	bl       BitsetClear              ; 020ACECC 4c74ffeb
	add      r6, r6, #1               ; 020ACED0 016086e2
	cmp      r6, #0x95                ; 020ACED4 950056e3
	ble      .loc_020ACEC4            ; 020ACED8 f9ffffda
	bl       ClockGetSeconds          ; 020ACEDC a90000eb
	str      r0, [r4, #0x14]          ; 020ACEE0 140084e5
	str      r1, [r4, #0x18]          ; 020ACEE4 181084e5
	bl       SaveSub_0209BC58         ; 020ACEE8 5abbffeb
	add      r1, r0, #1               ; 020ACEEC 011080e2
	mov      r0, r4                   ; 020ACEF0 0400a0e1
	str      r1, [r4, #0x24]          ; 020ACEF4 241084e5
	bl       SaveChecksumClear        ; 020ACEF8 030100eb
	ldr      r1, [pc, #0x7c]          ; 020ACEFC 7c109fe5
	mov      r0, r4                   ; 020ACF00 0400a0e1
	bl       SaveChecksumCalc         ; 020ACF04 070100eb
	add      r1, r4, #0x4000          ; 020ACF08 011984e2
	str      r0, [r1, #0x78]          ; 020ACF0C 780081e5
	pop      {r4, r5, r6, pc}         ; 020ACF10 7080bde8
.loc_020ACF14:
	bl       SaveDataSetAddress       ; 020ACF14 2c0000eb
	mov      r0, r5                   ; 020ACF18 0500a0e1
	bl       NewGameInit              ; 020ACF1C 84ffffeb
	mov      r0, #1                   ; 020ACF20 0100a0e3
	str      r0, [r4, #0xc]           ; 020ACF24 0c0084e5
	bl       ClockGetSeconds          ; 020ACF28 960000eb
	str      r0, [r4, #0x14]          ; 020ACF2C 140084e5
	str      r1, [r4, #0x18]          ; 020ACF30 181084e5
	bl       ClockGetSeconds          ; 020ACF34 930000eb
	str      r0, [r4, #0x1c]          ; 020ACF38 1c0084e5
	str      r1, [r4, #0x20]          ; 020ACF3C 201084e5
	bl       SaveSub_0209BC58         ; 020ACF40 44bbffeb
	add      r1, r0, #1               ; 020ACF44 011080e2
	mov      r0, r4                   ; 020ACF48 0400a0e1
	str      r1, [r4, #0x24]          ; 020ACF4C 241084e5
	bl       SaveChecksumClear        ; 020ACF50 ed0000eb
	ldr      r1, [pc, #0x24]          ; 020ACF54 24109fe5
	mov      r0, r4                   ; 020ACF58 0400a0e1
	bl       SaveChecksumCalc         ; 020ACF5C f10000eb
	add      r1, r4, #0x4000          ; 020ACF60 011984e2
	str      r0, [r1, #0x78]          ; 020ACF64 780081e5
	mov      r0, #0                   ; 020ACF68 0000a0e3
	bl       SaveDataSetAddress       ; 020ACF6C 160000eb
	pop      {r4, r5, r6, pc}         ; 020ACF70 7080bde8
	.word    0x02159540          ; 020ACF74
	.word    0x0098967F          ; 020ACF78
	.word    0x0000407C          ; 020ACF7C
	.word    0x00007FE0          ; 020ACF80


SaveDataRestore::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020ACF84, 0x3C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020ACF84 10402de9
	; ptr 0x02159540
	ldr      r1, [pc, #0x28]          ; 020ACF88 28109fe5
	ldr      ip, [pc, #0x28]          ; 020ACF8C 28c09fe5
	ldr      lr, [r1]                 ; 020ACF90 00e091e5
	mov      r4, r0                   ; 020ACF94 0040a0e1
.loc_020ACF98:
	ldm      r4!, {r0, r1, r2, r3}    ; 020ACF98 0f00b4e8
	stm      lr!, {r0, r1, r2, r3}    ; 020ACF9C 0f00aee8
	subs     ip, ip, #1               ; 020ACFA0 01c05ce2
	bne      .loc_020ACF98            ; 020ACFA4 fbffff1a
	ldm      r4, {r0, r1, r2}         ; 020ACFA8 070094e8
	stm      lr, {r0, r1, r2}         ; 020ACFAC 07008ee8
	mov      r0, #1                   ; 020ACFB0 0100a0e3
	pop      {r4, pc}                 ; 020ACFB4 1080bde8
	.word    0x02159540          ; 020ACFB8
	.word    0x00000407          ; 020ACFBC


SaveDataGetSize::
; Thunk/veneer: forwards control to another routine
; arm at 0x020ACFC0, 0xC bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc]                 ; 020ACFC0 00009fe5
	bx       lr                       ; 020ACFC4 1eff2fe1
	.word    0x0000407C          ; 020ACFC8


SaveDataSetAddress::
; Leaf function (calls nothing)
; arm at 0x020ACFCC, 0x24 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 020ACFCC 000050e3
	ldreq    r1, [pc, #0x10]          ; 020ACFD0 10109f05
	; ptr 0x02159540
	ldreq    r0, [pc, #0x10]          ; 020ACFD4 10009f05
	streq    r1, [r0]                 ; 020ACFD8 00108005
	; ptr 0x02159540
	ldrne    r1, [pc, #8]             ; 020ACFDC 08109f15
	strne    r0, [r1]                 ; 020ACFE0 00008115
	bx       lr                       ; 020ACFE4 1eff2fe1
	.word    0x022366EC          ; 020ACFE8
	.word    0x02159540          ; 020ACFEC


NewSub_020ACFF0::
; Leaf function (calls nothing)
; arm at 0x020ACFF0, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r1, [pc, #8]             ; 020ACFF0 08109fe5
	ldr      r1, [r1]                 ; 020ACFF4 001091e5
	str      r0, [r1]                 ; 020ACFF8 000081e5
	bx       lr                       ; 020ACFFC 1eff2fe1
	.word    0x02159540          ; 020AD000


SaveGetFieldState::
; Leaf function (calls nothing)
; arm at 0x020AD004, 0x18 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0xc]           ; 020AD004 0c009fe5
	ldr      r0, [r0]                 ; 020AD008 000090e5
	add      r0, r0, #0x30c           ; 020AD00C c30f80e2
	add      r0, r0, #0x2c00          ; 020AD010 0b0b80e2
	bx       lr                       ; 020AD014 1eff2fe1
	.word    0x02159540          ; 020AD018


NewSub_020AD01C::
; Leaf function (calls nothing)
; arm at 0x020AD01C, 0x2C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 020AD01C 000050e3
	movlt    r0, #0                   ; 020AD020 0000a0b3
	; ptr 0x02159540
	ldr      r1, [pc, #0x18]          ; 020AD024 18109fe5
	cmp      r0, #1                   ; 020AD028 010050e3
	movge    r0, #0                   ; 020AD02C 0000a0a3
	lsl      r0, r0, #0x10            ; 020AD030 0008a0e1
	ldr      r1, [r1]                 ; 020AD034 001091e5
	asr      r0, r0, #0x10            ; 020AD038 4008a0e1
	str      r0, [r1, #4]             ; 020AD03C 040081e5
	bx       lr                       ; 020AD040 1eff2fe1
	.word    0x02159540          ; 020AD044


SaveSub_020AD048::
; Leaf function (calls nothing)
; arm at 0x020AD048, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #8]             ; 020AD048 08009fe5
	ldr      r0, [r0]                 ; 020AD04C 000090e5
	ldr      r0, [r0, #4]             ; 020AD050 040090e5
	bx       lr                       ; 020AD054 1eff2fe1
	.word    0x02159540          ; 020AD058


EventFlagSet::
; General logic (not yet identified)
; arm at 0x020AD05C, 0x40 bytes
; calls: BitsetSet
; called from 22 known site(s)
	.arm
	push     {r3, lr}                 ; 020AD05C 08402de9
	cmp      r0, #0                   ; 020AD060 000050e3
	blt      .loc_020AD074            ; 020AD064 020000ba
	ldr      r1, [pc, #0x24]          ; 020AD068 24109fe5
	cmp      r0, r1                   ; 020AD06C 010050e1
	blt      .loc_020AD07C            ; 020AD070 010000ba
.loc_020AD074:
	mov      r0, #0                   ; 020AD074 0000a0e3
	pop      {r3, pc}                 ; 020AD078 0880bde8
.loc_020AD07C:
	; ptr 0x02159540
	ldr      r1, [pc, #0x14]          ; 020AD07C 14109fe5
	ldr      r1, [r1]                 ; 020AD080 001091e5
	add      r1, r1, #0x1bc           ; 020AD084 6f1f81e2
	add      r1, r1, #0x1400          ; 020AD088 051b81e2
	bl       BitsetSet                ; 020AD08C c873ffeb
	pop      {r3, pc}                 ; 020AD090 0880bde8
	.word    0x00001388          ; 020AD094
	.word    0x02159540          ; 020AD098


EventFlagClear::
; General logic (not yet identified)
; arm at 0x020AD09C, 0x40 bytes
; calls: BitsetClear
; called from 12 known site(s)
	.arm
	push     {r3, lr}                 ; 020AD09C 08402de9
	cmp      r0, #0                   ; 020AD0A0 000050e3
	blt      .loc_020AD0B4            ; 020AD0A4 020000ba
	ldr      r1, [pc, #0x24]          ; 020AD0A8 24109fe5
	cmp      r0, r1                   ; 020AD0AC 010050e1
	blt      .loc_020AD0BC            ; 020AD0B0 010000ba
.loc_020AD0B4:
	mov      r0, #0                   ; 020AD0B4 0000a0e3
	pop      {r3, pc}                 ; 020AD0B8 0880bde8
.loc_020AD0BC:
	; ptr 0x02159540
	ldr      r1, [pc, #0x14]          ; 020AD0BC 14109fe5
	ldr      r1, [r1]                 ; 020AD0C0 001091e5
	add      r1, r1, #0x1bc           ; 020AD0C4 6f1f81e2
	add      r1, r1, #0x1400          ; 020AD0C8 051b81e2
	bl       BitsetClear              ; 020AD0CC cc73ffeb
	pop      {r3, pc}                 ; 020AD0D0 0880bde8
	.word    0x00001388          ; 020AD0D4
	.word    0x02159540          ; 020AD0D8


EventFlagTest::
; General logic (not yet identified)
; arm at 0x020AD0DC, 0x40 bytes
; calls: BitsetTest
; called from 41 known site(s)
	.arm
	push     {r3, lr}                 ; 020AD0DC 08402de9
	cmp      r0, #0                   ; 020AD0E0 000050e3
	blt      .loc_020AD0F4            ; 020AD0E4 020000ba
	ldr      r1, [pc, #0x24]          ; 020AD0E8 24109fe5
	cmp      r0, r1                   ; 020AD0EC 010050e1
	blt      .loc_020AD0FC            ; 020AD0F0 010000ba
.loc_020AD0F4:
	mov      r0, #0                   ; 020AD0F4 0000a0e3
	pop      {r3, pc}                 ; 020AD0F8 0880bde8
.loc_020AD0FC:
	; ptr 0x02159540
	ldr      r1, [pc, #0x14]          ; 020AD0FC 14109fe5
	ldr      r1, [r1]                 ; 020AD100 001091e5
	add      r1, r1, #0x1bc           ; 020AD104 6f1f81e2
	add      r1, r1, #0x1400          ; 020AD108 051b81e2
	bl       BitsetTest               ; 020AD10C d173ffeb
	pop      {r3, pc}                 ; 020AD110 0880bde8
	.word    0x00001388          ; 020AD114
	.word    0x02159540          ; 020AD118


SaveDataGet::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AD11C, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #4]             ; 020AD11C 04009fe5
	ldr      r0, [r0]                 ; 020AD120 000090e5
	bx       lr                       ; 020AD124 1eff2fe1
	.word    0x02159540          ; 020AD128


SaveSub_020AD12C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AD12C, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 020AD12C 1eff2fe1


PlayTimeTick::
; Adds one frame to the play time and stops at 999:59:59.
; arm at 0x020AD130, 0x40 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x30]          ; 020AD130 30009fe5
	ldr      r1, [pc, #0x30]          ; 020AD134 30109fe5
	ldr      r3, [r0]                 ; 020AD138 003090e5
	ldr      r2, [r3, #0x10]          ; 020AD13C 102093e5
	add      r2, r2, #1               ; 020AD140 012082e2
	str      r2, [r3, #0x10]          ; 020AD144 102083e5
	ldr      r2, [r0]                 ; 020AD148 002090e5
	ldr      r0, [r2, #0x10]          ; 020AD14C 100092e5
	cmp      r0, r1                   ; 020AD150 010050e1
	; ptr 0x02159540
	ldr      r0, [pc, #0xc]           ; 020AD154 0c009fe5
	strgt    r1, [r2, #0x10]          ; 020AD158 101082c5
	ldr      r0, [r0]                 ; 020AD15C 000090e5
	ldr      r0, [r0, #0x10]          ; 020AD160 100090e5
	bx       lr                       ; 020AD164 1eff2fe1
	.word    0x02159540          ; 020AD168
	.word    0x0CDFE5C4          ; 020AD16C


ClockSub_020AD170::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AD170, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020AD170 00c09fe5
	bx       ip                       ; 020AD174 1cff2fe1
	; func pointer -> Sub_0200F728
	.word    0x0200F728          ; 020AD178


Thunk_020AD17C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AD17C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020AD17C 00c09fe5
	bx       ip                       ; 020AD180 1cff2fe1
	; func pointer -> Sub_0200F904
	.word    0x0200F904          ; 020AD184


ClockGetSeconds::
; General logic (not yet identified)
; arm at 0x020AD188, 0x54 bytes
; calls: Sub_0200F054, Sub_0200EFAC, ClockSub_020AD170
; called from 2 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020AD188 30402de9
	sub      sp, sp, #0x1c            ; 020AD18C 1cd04de2
	add      r5, sp, #0               ; 020AD190 00508de2
	mov      r0, r5                   ; 020AD194 0500a0e1
	bl       Sub_0200F054             ; 020AD198 ad87fdeb
	cmp      r0, #0                   ; 020AD19C 000050e3
	bne      .loc_020AD1CC            ; 020AD1A0 0900001a
	add      r4, sp, #0xc             ; 020AD1A4 0c408de2
	mov      r0, r4                   ; 020AD1A8 0400a0e1
	bl       Sub_0200EFAC             ; 020AD1AC 7e87fdeb
	cmp      r0, #0                   ; 020AD1B0 000050e3
	bne      .loc_020AD1CC            ; 020AD1B4 0400001a
	mov      r0, r4                   ; 020AD1B8 0400a0e1
	mov      r1, r5                   ; 020AD1BC 0510a0e1
	bl       ClockSub_020AD170        ; 020AD1C0 eaffffeb
	add      sp, sp, #0x1c            ; 020AD1C4 1cd08de2
	pop      {r4, r5, pc}             ; 020AD1C8 3080bde8
.loc_020AD1CC:
	mov      r0, #0                   ; 020AD1CC 0000a0e3
	mov      r1, r0                   ; 020AD1D0 0010a0e1
	add      sp, sp, #0x1c            ; 020AD1D4 1cd08de2
	pop      {r4, r5, pc}             ; 020AD1D8 3080bde8


Sub_020AD1DC::
; Leaf function (calls nothing)
; arm at 0x020AD1DC, 0x20 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x10]          ; 020AD1DC 10209fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AD1E0 10c09fe5
	ldr      r3, [r2]                 ; 020AD1E4 003092e5
	ldr      r2, [r3, #0x14]          ; 020AD1E8 142093e5
	ldr      r3, [r3, #0x18]          ; 020AD1EC 183093e5
	bx       ip                       ; 020AD1F0 1cff2fe1
	.word    0x02159540          ; 020AD1F4
	; func pointer -> Thunk_020AD17C
	.word    0x020AD17C          ; 020AD1F8


SaveTimeSet::
; General logic (not yet identified)
; arm at 0x020AD1FC, 0x20 bytes
; calls: ClockGetSeconds
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020AD1FC 08402de9
	bl       ClockGetSeconds          ; 020AD200 e0ffffeb
	; ptr 0x02159540
	ldr      r2, [pc, #0xc]           ; 020AD204 0c209fe5
	ldr      r2, [r2]                 ; 020AD208 002092e5
	str      r0, [r2, #0x14]          ; 020AD20C 140082e5
	str      r1, [r2, #0x18]          ; 020AD210 181082e5
	pop      {r3, pc}                 ; 020AD214 0880bde8
	.word    0x02159540          ; 020AD218


PlayTimeSplit::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020AD21C, 0xB8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020AD21C 70402de9
	cmp      r3, #0                   ; 020AD220 000053e3
	beq      .loc_020AD260            ; 020AD224 0d00000a
	ldr      lr, [pc, #0x94]          ; 020AD228 94e09fe5
	lsr      r4, r0, #0x1f            ; 020AD22C a04fa0e1
	smull    ip, r5, lr, r0           ; 020AD230 9ec0c5e0
	add      r5, r0, r5               ; 020AD234 055080e0
	add      r5, r4, r5, asr #11      ; 020AD238 c55584e0
	mov      r4, #0xe10               ; 020AD23C e14ea0e3
	smull    ip, lr, r4, r5           ; 020AD240 94c5cee0
	sub      r5, r0, ip               ; 020AD244 0c5040e0
	ldr      lr, [pc, #0x78]          ; 020AD248 78e09fe5
	lsr      r4, r5, #0x1f            ; 020AD24C a54fa0e1
	smull    ip, r6, lr, r5           ; 020AD250 9ec5c6e0
	add      r6, r5, r6               ; 020AD254 066085e0
	add      r6, r4, r6, asr #5       ; 020AD258 c66284e0
	str      r6, [r3]                 ; 020AD25C 006083e5
.loc_020AD260:
	cmp      r2, #0                   ; 020AD260 000052e3
	beq      .loc_020AD2A0            ; 020AD264 0d00000a
	ldr      lr, [pc, #0x5c]          ; 020AD268 5ce09fe5
	lsr      r3, r0, #0x1f            ; 020AD26C a03fa0e1
	smull    ip, r4, lr, r0           ; 020AD270 9ec0c4e0
	add      r4, r0, r4               ; 020AD274 044080e0
	ldr      lr, [pc, #0x50]          ; 020AD278 50e09fe5
	add      r4, r3, r4, asr #17      ; 020AD27C c44883e0
	smull    r3, ip, lr, r4           ; 020AD280 9e34cce0
	sub      r4, r0, r3               ; 020AD284 034040e0
	ldr      lr, [pc, #0x34]          ; 020AD288 34e09fe5
	lsr      r3, r4, #0x1f            ; 020AD28C a43fa0e1
	smull    ip, r5, lr, r4           ; 020AD290 9ec4c5e0
	add      r5, r4, r5               ; 020AD294 055084e0
	add      r5, r3, r5, asr #11      ; 020AD298 c55583e0
	str      r5, [r2]                 ; 020AD29C 005082e5
.loc_020AD2A0:
	cmp      r1, #0                   ; 020AD2A0 000051e3
	popeq    {r4, r5, r6, pc}         ; 020AD2A4 7080bd08
	ldr      ip, [pc, #0x1c]          ; 020AD2A8 1cc09fe5
	lsr      r2, r0, #0x1f            ; 020AD2AC a02fa0e1
	smull    r3, r4, ip, r0           ; 020AD2B0 9c30c4e0
	add      r4, r0, r4               ; 020AD2B4 044080e0
	add      r4, r2, r4, asr #17      ; 020AD2B8 c44882e0
	str      r4, [r1]                 ; 020AD2BC 004081e5
	pop      {r4, r5, r6, pc}         ; 020AD2C0 7080bde8
	.word    0x91A2B3C5          ; 020AD2C4
	.word    0x88888889          ; 020AD2C8
	.word    0x9B583739          ; 020AD2CC
	.word    0x00034BC0          ; 020AD2D0


PlayTimeGet::
; General logic (not yet identified)
; arm at 0x020AD2D4, 0x38 bytes
; calls: PlayTimeSplit
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020AD2D4 10402de9
	; ptr 0x02159540
	ldr      r3, [pc, #0x28]          ; 020AD2D8 28309fe5
	mov      lr, r0                   ; 020AD2DC 00e0a0e1
	ldr      r0, [r3]                 ; 020AD2E0 000093e5
	mov      ip, r1                   ; 020AD2E4 01c0a0e1
	ldr      r4, [r0, #0x10]          ; 020AD2E8 104090e5
	mov      r3, r2                   ; 020AD2EC 0230a0e1
	mov      r0, r4                   ; 020AD2F0 0400a0e1
	mov      r1, lr                   ; 020AD2F4 0e10a0e1
	mov      r2, ip                   ; 020AD2F8 0c20a0e1
	bl       PlayTimeSplit            ; 020AD2FC c6ffffeb
	mov      r0, r4                   ; 020AD300 0400a0e1
	pop      {r4, pc}                 ; 020AD304 1080bde8
	.word    0x02159540          ; 020AD308


SaveChecksumClear::
; Leaf function (calls nothing)
; arm at 0x020AD30C, 0x10 bytes
; called from 2 known site(s)
	.arm
	add      r0, r0, #0x4000          ; 020AD30C 010980e2
	mvn      r1, #0                   ; 020AD310 0010e0e3
	str      r1, [r0, #0x78]          ; 020AD314 781080e5
	bx       lr                       ; 020AD318 1eff2fe1


SaveChecksumGet::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AD31C, 0xC bytes
; called from 1 known site(s)
	.arm
	add      r0, r0, #0x4000          ; 020AD31C 010980e2
	ldr      r0, [r0, #0x78]          ; 020AD320 780090e5
	bx       lr                       ; 020AD324 1eff2fe1


SaveChecksumCalc::
; save_checksum_calc(buffer, size): exclusive or of all 32-bit words.
; arm at 0x020AD328, 0x34 bytes, class: strlen
; called from 2 known site(s)
	.arm
	asr      r2, r1, #1               ; 020AD328 c120a0e1
	add      r1, r1, r2, lsr #30      ; 020AD32C 221f81e0
	mov      r2, #0                   ; 020AD330 0020a0e3
	mov      ip, r2                   ; 020AD334 02c0a0e1
	asrs     r3, r1, #2               ; 020AD338 4131b0e1
	beq      .loc_020AD354            ; 020AD33C 0400000a
.loc_020AD340:
	ldr      r1, [r0, ip, lsl #2]     ; 020AD340 0c1190e7
	add      ip, ip, #1               ; 020AD344 01c08ce2
	cmp      ip, r3                   ; 020AD348 03005ce1
	eor      r2, r2, r1               ; 020AD34C 012022e0
	blo      .loc_020AD340            ; 020AD350 faffff3a
.loc_020AD354:
	mov      r0, r2                   ; 020AD354 0200a0e1
	bx       lr                       ; 020AD358 1eff2fe1


DigimonUidGenerate::
; Generates the next unique 64-bit Digimon id from the counter object at save
; +0x4070.  Returns it in r0:r1.
; arm at 0x020AD35C, 0x20 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AD35C 10009fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AD360 10c09fe5
	ldr      r0, [r0]                 ; 020AD364 000090e5
	add      r0, r0, #0x70            ; 020AD368 700080e2
	add      r0, r0, #0x4000          ; 020AD36C 010980e2
	bx       ip                       ; 020AD370 1cff2fe1
	.word    0x02159540          ; 020AD374
	; func pointer -> Sub_020AD37C
	.word    0x020AD37C          ; 020AD378


Sub_020AD37C::
; Leaf function (calls nothing)
; arm at 0x020AD37C, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      ip, [r0]                 ; 020AD37C 00c090e5
	ldr      r1, [r0, #4]             ; 020AD380 041090e5
	adds     r2, ip, #1               ; 020AD384 01209ce2
	adc      r3, r1, #0               ; 020AD388 0030a1e2
	stm      r0, {r2, r3}             ; 020AD38C 0c0080e8
	mov      r0, ip                   ; 020AD390 0c00a0e1
	bx       lr                       ; 020AD394 1eff2fe1


Sub_020AD398::
; Leaf function (calls nothing)
; arm at 0x020AD398, 0x14 bytes
; called from 6 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #8]             ; 020AD398 08009fe5
	ldr      r0, [r0]                 ; 020AD39C 000090e5
	add      r0, r0, #0xa8            ; 020AD3A0 a80080e2
	bx       lr                       ; 020AD3A4 1eff2fe1
	.word    0x02159540          ; 020AD3A8


ItemGetClass::
; General logic (not yet identified)
; arm at 0x020AD3AC, 0x10 bytes
; calls: ItemGetRecord
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 020AD3AC 08402de9
	bl       ItemGetRecord            ; 020AD3B0 4bfdffeb
	ldrsb    r0, [r0]                 ; 020AD3B4 d000d0e1
	pop      {r3, pc}                 ; 020AD3B8 0880bde8


InventoryGetCountB::
; Leaf function (calls nothing)
; arm at 0x020AD3BC, 0x24 bytes
; called from 11 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AD3BC 14209fe5
	mov      r1, r0                   ; 020AD3C0 0010a0e1
	ldr      r0, [r2]                 ; 020AD3C4 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AD3C8 0cc09fe5
	add      r0, r0, #0xaf0           ; 020AD3CC af0e80e2
	add      r0, r0, #0x2000          ; 020AD3D0 020a80e2
	bx       ip                       ; 020AD3D4 1cff2fe1
	.word    0x02159540          ; 020AD3D8
	; func pointer -> BagGetCount
	.word    0x020B1738          ; 020AD3DC


InventorySetCount::
; General logic (not yet identified)
; arm at 0x020AD3E0, 0x48 bytes
; calls: ItemGetClass, ItemCountEquipped, BagSetCount
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AD3E0 38402de9
	mov      r5, r0                   ; 020AD3E4 0050a0e1
	mov      r4, r1                   ; 020AD3E8 0140a0e1
	bl       ItemGetClass             ; 020AD3EC eeffffeb
	sub      r0, r0, #1               ; 020AD3F0 010040e2
	cmp      r0, #1                   ; 020AD3F4 010050e3
	bhi      .loc_020AD404            ; 020AD3F8 0100008a
	mov      r0, r5                   ; 020AD3FC 0500a0e1
	bl       ItemCountEquipped        ; 020AD400 250000eb
.loc_020AD404:
	; ptr 0x02159540
	ldr      r0, [pc, #0x18]          ; 020AD404 18009fe5
	mov      r1, r5                   ; 020AD408 0510a0e1
	ldr      r0, [r0]                 ; 020AD40C 000090e5
	mov      r2, r4                   ; 020AD410 0420a0e1
	add      r0, r0, #0xaf0           ; 020AD414 af0e80e2
	add      r0, r0, #0x2000          ; 020AD418 020a80e2
	bl       BagSetCount              ; 020AD41C e01000eb
	pop      {r3, r4, r5, pc}         ; 020AD420 3880bde8
	.word    0x02159540          ; 020AD424


InventoryAddItem::
; inventory_add_item(item_id, quantity): adds items to the bag (container at
; save +0x2AF0) and returns the new count.  The battle result screen uses it
; for item drops.
; arm at 0x020AD428, 0x74 bytes
; calls: ItemGetClass, InventorySub_020B1864, ItemCountEquipped, BagItemMarkNew
; called from 8 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020AD428 70402de9
	mov      r4, r0                   ; 020AD42C 0040a0e1
	mov      r6, r1                   ; 020AD430 0160a0e1
	bl       ItemGetClass             ; 020AD434 dcffffeb
	; ptr 0x02159540
	ldr      r1, [pc, #0x58]          ; 020AD438 58109fe5
	mov      r5, r0                   ; 020AD43C 0050a0e1
	ldr      r0, [r1]                 ; 020AD440 000091e5
	mov      r1, r4                   ; 020AD444 0410a0e1
	add      r0, r0, #0xaf0           ; 020AD448 af0e80e2
	mov      r2, r6                   ; 020AD44C 0620a0e1
	add      r0, r0, #0x2000          ; 020AD450 020a80e2
	bl       InventorySub_020B1864    ; 020AD454 021100eb
	sub      r1, r5, #1               ; 020AD458 011045e2
	mov      r5, r0                   ; 020AD45C 0050a0e1
	cmp      r1, #1                   ; 020AD460 010051e3
	bhi      .loc_020AD470            ; 020AD464 0100008a
	mov      r0, r4                   ; 020AD468 0400a0e1
	bl       ItemCountEquipped        ; 020AD46C 0a0000eb
.loc_020AD470:
	cmp      r5, #1                   ; 020AD470 010055e3
	blt      .loc_020AD490            ; 020AD474 050000ba
	; ptr 0x02159540
	ldr      r0, [pc, #0x18]          ; 020AD478 18009fe5
	mov      r1, r4                   ; 020AD47C 0410a0e1
	ldr      r0, [r0]                 ; 020AD480 000090e5
	add      r0, r0, #0xaf0           ; 020AD484 af0e80e2
	add      r0, r0, #0x2000          ; 020AD488 020a80e2
	bl       BagItemMarkNew           ; 020AD48C 271100eb
.loc_020AD490:
	mov      r0, r5                   ; 020AD490 0500a0e1
	pop      {r4, r5, r6, pc}         ; 020AD494 7080bde8
	.word    0x02159540          ; 020AD498


ItemCountEquipped::
; Leaf function (calls nothing)
; arm at 0x020AD49C, 0x24 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AD49C 14209fe5
	mov      r1, r0                   ; 020AD4A0 0010a0e1
	ldr      r0, [r2]                 ; 020AD4A4 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AD4A8 0cc09fe5
	add      r0, r0, #0x830           ; 020AD4AC 830e80e2
	add      r0, r0, #0x1000          ; 020AD4B0 010a80e2
	bx       ip                       ; 020AD4B4 1cff2fe1
	.word    0x02159540          ; 020AD4B8
	; func pointer -> Memcpy_020B0060
	.word    0x020B0060          ; 020AD4BC


Sub_020AD4C0::
; Leaf function (calls nothing)
; arm at 0x020AD4C0, 0x24 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AD4C0 14209fe5
	mov      r1, r0                   ; 020AD4C4 0010a0e1
	ldr      r0, [r2]                 ; 020AD4C8 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AD4CC 0cc09fe5
	add      r0, r0, #0xaf0           ; 020AD4D0 af0e80e2
	add      r0, r0, #0x2000          ; 020AD4D4 020a80e2
	bx       ip                       ; 020AD4D8 1cff2fe1
	.word    0x02159540          ; 020AD4DC
	; func pointer -> Sub_020B19F0
	.word    0x020B19F0          ; 020AD4E0


ScriptSub_020AD4E4::
; Leaf function (calls nothing)
; arm at 0x020AD4E4, 0x24 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AD4E4 14209fe5
	mov      r1, r0                   ; 020AD4E8 0010a0e1
	ldr      r0, [r2]                 ; 020AD4EC 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AD4F0 0cc09fe5
	add      r0, r0, #0xaf0           ; 020AD4F4 af0e80e2
	add      r0, r0, #0x2000          ; 020AD4F8 020a80e2
	bx       ip                       ; 020AD4FC 1cff2fe1
	.word    0x02159540          ; 020AD500
	; func pointer -> MenuSub_020B19DC
	.word    0x020B19DC          ; 020AD504


InventoryGetCount::
; inventory_get_count(item): how many of an item are in the bag; for Key Items
; 1 or 0 from the event flag.
; arm at 0x020AD508, 0x24 bytes
; called from 9 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AD508 14209fe5
	mov      r1, r0                   ; 020AD50C 0010a0e1
	ldr      r0, [r2]                 ; 020AD510 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AD514 0cc09fe5
	add      r0, r0, #0xaf0           ; 020AD518 af0e80e2
	add      r0, r0, #0x2000          ; 020AD51C 020a80e2
	bx       ip                       ; 020AD520 1cff2fe1
	.word    0x02159540          ; 020AD524
	; func pointer -> BagGetCount
	.word    0x020B1738          ; 020AD528


InventoryRaiseCount::
; General logic (not yet identified)
; arm at 0x020AD52C, 0x54 bytes
; calls: BagGetCount, BagSetCount
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020AD52C 70402de9
	; ptr 0x02159540
	ldr      r4, [pc, #0x44]          ; 020AD530 44409fe5
	mov      r6, r0                   ; 020AD534 0060a0e1
	ldr      r0, [r4]                 ; 020AD538 000094e5
	mov      r5, r1                   ; 020AD53C 0150a0e1
	add      r0, r0, #0xaf0           ; 020AD540 af0e80e2
	mov      r1, r6                   ; 020AD544 0610a0e1
	add      r0, r0, #0x2000          ; 020AD548 020a80e2
	bl       BagGetCount              ; 020AD54C 791000eb
	cmp      r0, r5                   ; 020AD550 050050e1
	movge    r0, #0                   ; 020AD554 0000a0a3
	popge    {r4, r5, r6, pc}         ; 020AD558 7080bda8
	ldr      r0, [r4]                 ; 020AD55C 000094e5
	mov      r1, r6                   ; 020AD560 0610a0e1
	add      r0, r0, #0xaf0           ; 020AD564 af0e80e2
	mov      r2, r5                   ; 020AD568 0520a0e1
	add      r0, r0, #0x2000          ; 020AD56C 020a80e2
	bl       BagSetCount              ; 020AD570 8b1000eb
	mov      r0, #1                   ; 020AD574 0100a0e3
	pop      {r4, r5, r6, pc}         ; 020AD578 7080bde8
	.word    0x02159540          ; 020AD57C


InventoryItemMarkNew::
; Leaf function (calls nothing)
; arm at 0x020AD580, 0x24 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AD580 14209fe5
	mov      r1, r0                   ; 020AD584 0010a0e1
	ldr      r0, [r2]                 ; 020AD588 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AD58C 0cc09fe5
	add      r0, r0, #0xaf0           ; 020AD590 af0e80e2
	add      r0, r0, #0x2000          ; 020AD594 020a80e2
	bx       ip                       ; 020AD598 1cff2fe1
	.word    0x02159540          ; 020AD59C
	; func pointer -> BagItemMarkNew
	.word    0x020B1930          ; 020AD5A0


InventoryItemIsNew::
; Leaf function (calls nothing)
; arm at 0x020AD5A4, 0x24 bytes
; called from 15 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AD5A4 14209fe5
	mov      r1, r0                   ; 020AD5A8 0010a0e1
	ldr      r0, [r2]                 ; 020AD5AC 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AD5B0 0cc09fe5
	add      r0, r0, #0xaf0           ; 020AD5B4 af0e80e2
	add      r0, r0, #0x2000          ; 020AD5B8 020a80e2
	bx       ip                       ; 020AD5BC 1cff2fe1
	.word    0x02159540          ; 020AD5C0
	; func pointer -> BagItemIsNew
	.word    0x020B198C          ; 020AD5C4


Sub_020AD5C8::
; Contains a loop
; arm at 0x020AD5C8, 0x44 bytes
; calls: SpeciesGetInfo
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020AD5C8 08402de9
	bl       SpeciesGetInfo           ; 020AD5CC 81fcffeb
	cmp      r0, #0                   ; 020AD5D0 000050e3
	ldrne    r3, [r0]                 ; 020AD5D4 00309015
	cmpne    r3, #0                   ; 020AD5D8 00005313
	mvneq    r0, #0                   ; 020AD5DC 0000e003
	popeq    {r3, pc}                 ; 020AD5E0 0880bd08
	mov      r0, #0                   ; 020AD5E4 0000a0e3
	mov      r2, r0                   ; 020AD5E8 0020a0e1
.loc_020AD5EC:
	add      r1, r3, r2, lsl #1       ; 020AD5EC 821083e0
	ldrsh    r1, [r1, #0x26]          ; 020AD5F0 f612d1e1
	add      r2, r2, #1               ; 020AD5F4 012082e2
	cmp      r1, #0                   ; 020AD5F8 000051e3
	addge    r0, r0, #1               ; 020AD5FC 010080a2
	cmp      r2, #2                   ; 020AD600 020052e3
	blt      .loc_020AD5EC            ; 020AD604 f8ffffba
	pop      {r3, pc}                 ; 020AD608 0880bde8


Sub_020AD60C::
; Contains a loop
; arm at 0x020AD60C, 0x58 bytes
; calls: SpeciesGetInfo, InventoryItemIsNew
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020AD60C 70402de9
	bl       SpeciesGetInfo           ; 020AD610 70fcffeb
	movs     r4, r0                   ; 020AD614 0040b0e1
	ldrne    r0, [r4]                 ; 020AD618 00009415
	cmpne    r0, #0                   ; 020AD61C 00005013
	mvneq    r0, #0                   ; 020AD620 0000e003
	popeq    {r4, r5, r6, pc}         ; 020AD624 7080bd08
	mov      r5, #0                   ; 020AD628 0050a0e3
	mov      r6, r5                   ; 020AD62C 0560a0e1
.loc_020AD630:
	ldr      r0, [r4]                 ; 020AD630 000094e5
	add      r0, r0, r6, lsl #1       ; 020AD634 860080e0
	ldrsh    r0, [r0, #0x26]          ; 020AD638 f602d0e1
	cmp      r0, #0                   ; 020AD63C 000050e3
	blt      .loc_020AD650            ; 020AD640 020000ba
	bl       InventoryItemIsNew       ; 020AD644 d6ffffeb
	cmp      r0, #0                   ; 020AD648 000050e3
	addne    r5, r5, #1               ; 020AD64C 01508512
.loc_020AD650:
	add      r6, r6, #1               ; 020AD650 016086e2
	cmp      r6, #2                   ; 020AD654 020056e3
	blt      .loc_020AD630            ; 020AD658 f4ffffba
	mov      r0, r5                   ; 020AD65C 0500a0e1
	pop      {r4, r5, r6, pc}         ; 020AD660 7080bde8


Sub_020AD664::
; General logic (not yet identified)
; arm at 0x020AD664, 0x2C bytes
; calls: Sub_020AD5C8, Sub_020AD60C
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AD664 38402de9
	mov      r5, r0                   ; 020AD668 0050a0e1
	bl       Sub_020AD5C8             ; 020AD66C d5ffffeb
	mov      r4, r0                   ; 020AD670 0040a0e1
	mov      r0, r5                   ; 020AD674 0500a0e1
	bl       Sub_020AD60C             ; 020AD678 e3ffffeb
	cmp      r4, #0                   ; 020AD67C 000054e3
	cmpge    r0, #0                   ; 020AD680 000050a3
	mvnlt    r0, #0                   ; 020AD684 0000e0b3
	subge    r0, r4, r0               ; 020AD688 000044a0
	pop      {r3, r4, r5, pc}         ; 020AD68C 3880bde8


Sub_020AD690::
; Contains a loop
; arm at 0x020AD690, 0xD8 bytes
; calls: SpeciesGetInfo, InventoryGetCount, InventoryItemIsNew
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020AD690 f8432de9
	sub      sp, sp, #8               ; 020AD694 08d04de2
	bl       SpeciesGetInfo           ; 020AD698 4efcffeb
	movs     r6, r0                   ; 020AD69C 0060b0e1
	ldrne    r0, [r6]                 ; 020AD6A0 00009615
	cmpne    r0, #0                   ; 020AD6A4 00005013
	addeq    sp, sp, #8               ; 020AD6A8 08d08d02
	moveq    r0, #0x64                ; 020AD6AC 6400a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020AD6B0 f883bd08
	mov      r7, #0                   ; 020AD6B4 0070a0e3
	mvn      r8, #0                   ; 020AD6B8 0080e0e3
	mov      sb, r7                   ; 020AD6BC 0790a0e1
	mov      r5, #0x64                ; 020AD6C0 6450a0e3
	add      r4, sp, #0               ; 020AD6C4 00408de2
.loc_020AD6C8:
	ldr      r0, [r6]                 ; 020AD6C8 000096e5
	str      r5, [r4, r7, lsl #2]     ; 020AD6CC 075184e7
	add      r0, r0, r7, lsl #1       ; 020AD6D0 870080e0
	ldrsh    r0, [r0, #0x26]          ; 020AD6D4 f602d0e1
	cmp      r0, #0                   ; 020AD6D8 000050e3
	blt      .loc_020AD704            ; 020AD6DC 080000ba
	bl       InventoryGetCount        ; 020AD6E0 88ffffeb
	ldr      r1, [r6]                 ; 020AD6E4 001096e5
	str      r0, [r4, r7, lsl #2]     ; 020AD6E8 070184e7
	add      r0, r1, r7, lsl #1       ; 020AD6EC 870081e0
	ldrsh    r0, [r0, #0x26]          ; 020AD6F0 f602d0e1
	bl       InventoryItemIsNew       ; 020AD6F4 aaffffeb
	cmp      r0, #0                   ; 020AD6F8 000050e3
	streq    sb, [r4, r7, lsl #2]     ; 020AD6FC 07918407
	b        .loc_020AD708            ; 020AD700 000000ea
.loc_020AD704:
	str      r8, [r4, r7, lsl #2]     ; 020AD704 078184e7
.loc_020AD708:
	add      r7, r7, #1               ; 020AD708 017087e2
	cmp      r7, #2                   ; 020AD70C 020057e3
	blt      .loc_020AD6C8            ; 020AD710 ecffffba
	ldr      r0, [sp]                 ; 020AD714 00009de5
	mvn      r1, #0                   ; 020AD718 0010e0e3
	cmp      r0, r1                   ; 020AD71C 010050e1
	addeq    sp, sp, #8               ; 020AD720 08d08d02
	moveq    r0, #0x64                ; 020AD724 6400a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020AD728 f883bd08
	ldr      r3, [sp, #4]             ; 020AD72C 04309de5
	cmp      r3, r1                   ; 020AD730 010053e1
	addeq    sp, sp, #8               ; 020AD734 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020AD738 f883bd08
	add      r2, r3, r3, lsr #31      ; 020AD73C a32f83e0
	add      r1, r0, r0, lsr #31      ; 020AD740 a01f80e0
	asr      r2, r2, #1               ; 020AD744 c220a0e1
	adds     r1, r2, r1, asr #1       ; 020AD748 c11092e0
	bne      .loc_020AD75C            ; 020AD74C 0200001a
	cmp      r0, #0                   ; 020AD750 000050e3
	cmple    r3, #0                   ; 020AD754 000053d3
	movgt    r1, #1                   ; 020AD758 0110a0c3
.loc_020AD75C:
	mov      r0, r1                   ; 020AD75C 0100a0e1
	add      sp, sp, #8               ; 020AD760 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020AD764 f883bde8


Sub_020AD768::
; General logic (not yet identified)
; arm at 0x020AD768, 0x60 bytes
; calls: Sub_020AD690
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 020AD768 08402de9
	mov      r1, #0x3e8               ; 020AD76C fa1fa0e3
	rsb      r1, r1, #0               ; 020AD770 001061e2
	cmp      r0, r1                   ; 020AD774 010050e1
	addle    r0, r0, #0x3e8           ; 020AD778 fa0f80d2
	rsble    r0, r0, #0               ; 020AD77C 000060d2
	ble      .loc_020AD788            ; 020AD780 000000da
	bl       Sub_020AD690             ; 020AD784 c1ffffeb
.loc_020AD788:
	cmp      r0, #0x64                ; 020AD788 640050e3
	moveq    r0, #5                   ; 020AD78C 0500a003
	popeq    {r3, pc}                 ; 020AD790 0880bd08
	cmp      r0, #0x5a                ; 020AD794 5a0050e3
	movge    r0, #4                   ; 020AD798 0400a0a3
	popge    {r3, pc}                 ; 020AD79C 0880bda8
	cmp      r0, #0x50                ; 020AD7A0 500050e3
	movge    r0, #3                   ; 020AD7A4 0300a0a3
	popge    {r3, pc}                 ; 020AD7A8 0880bda8
	cmp      r0, #0x46                ; 020AD7AC 460050e3
	movge    r0, #2                   ; 020AD7B0 0200a0a3
	popge    {r3, pc}                 ; 020AD7B4 0880bda8
	cmp      r0, #0x32                ; 020AD7B8 320050e3
	movge    r0, #1                   ; 020AD7BC 0100a0a3
	movlt    r0, #0                   ; 020AD7C0 0000a0b3
	pop      {r3, pc}                 ; 020AD7C4 0880bde8


Sub_020AD7C8::
; Contains a loop
; arm at 0x020AD7C8, 0x60 bytes
; calls: SpeciesGetInfo, InventoryRaiseCount, InventoryItemMarkNew
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020AD7C8 f8402de9
	bl       SpeciesGetInfo           ; 020AD7CC 01fcffeb
	movs     r4, r0                   ; 020AD7D0 0040b0e1
	ldrne    r0, [r4]                 ; 020AD7D4 00009415
	cmpne    r0, #0                   ; 020AD7D8 00005013
	popeq    {r3, r4, r5, r6, r7, pc} ; 020AD7DC f880bd08
	mov      r5, #0                   ; 020AD7E0 0050a0e3
	mov      r7, #1                   ; 020AD7E4 0170a0e3
	mvn      r6, #0                   ; 020AD7E8 0060e0e3
.loc_020AD7EC:
	ldr      r0, [r4]                 ; 020AD7EC 000094e5
	add      r0, r0, r5, lsl #1       ; 020AD7F0 850080e0
	ldrsh    r0, [r0, #0x26]          ; 020AD7F4 f602d0e1
	cmp      r0, r6                   ; 020AD7F8 060050e1
	beq      .loc_020AD818            ; 020AD7FC 0500000a
	mov      r1, r7                   ; 020AD800 0710a0e1
	bl       InventoryRaiseCount      ; 020AD804 48ffffeb
	ldr      r0, [r4]                 ; 020AD808 000094e5
	add      r0, r0, r5, lsl #1       ; 020AD80C 850080e0
	ldrsh    r0, [r0, #0x26]          ; 020AD810 f602d0e1
	bl       InventoryItemMarkNew     ; 020AD814 59ffffeb
.loc_020AD818:
	add      r5, r5, #1               ; 020AD818 015085e2
	cmp      r5, #2                   ; 020AD81C 020055e3
	blt      .loc_020AD7EC            ; 020AD820 f1ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 020AD824 f880bde8


BitsGet::
; Returns the player's Bits (money).  Save struct +0x414, a u32.
; arm at 0x020AD828, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #8]             ; 020AD828 08009fe5
	ldr      r0, [r0]                 ; 020AD82C 000090e5
	ldr      r0, [r0, #0x414]         ; 020AD830 140490e5
	bx       lr                       ; 020AD834 1eff2fe1
	.word    0x02159540          ; 020AD838


BitsAdd::
; Adds a signed amount to Bits and clamps the result to 0..999,999.  Called by
; script op 122, quest rewards, item effect 0x10, shops and the battle result
; screen.
; arm at 0x020AD83C, 0x48 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r1, [pc, #0x38]          ; 020AD83C 38109fe5
	ldr      r2, [pc, #0x38]          ; 020AD840 38209fe5
	ldr      r3, [r1]                 ; 020AD844 003091e5
	ldr      r1, [r3, #0x414]         ; 020AD848 141493e5
	add      r0, r1, r0               ; 020AD84C 000081e0
	cmp      r0, r2                   ; 020AD850 020050e1
	strgt    r2, [r3, #0x414]         ; 020AD854 142483c5
	bgt      .loc_020AD86C            ; 020AD858 030000ca
	cmp      r0, #0                   ; 020AD85C 000050e3
	movlt    r0, #0                   ; 020AD860 0000a0b3
	strlt    r0, [r3, #0x414]         ; 020AD864 140483b5
	strge    r0, [r3, #0x414]         ; 020AD868 140483a5
.loc_020AD86C:
	; ptr 0x02159540
	ldr      r0, [pc, #8]             ; 020AD86C 08009fe5
	ldr      r0, [r0]                 ; 020AD870 000090e5
	ldr      r0, [r0, #0x414]         ; 020AD874 140490e5
	bx       lr                       ; 020AD878 1eff2fe1
	.word    0x02159540          ; 020AD87C
	.word    0x000F423F          ; 020AD880


TamerPointsGet::
; Returns the player's Tamer Points.  Save struct +0x418, a u32.
; arm at 0x020AD884, 0x64 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #8]             ; 020AD884 08009fe5
	ldr      r0, [r0]                 ; 020AD888 000090e5
	ldr      r0, [r0, #0x418]         ; 020AD88C 180490e5
	bx       lr                       ; 020AD890 1eff2fe1
	.word    0x02159540          ; 020AD894
	.word    0xE59F1040          ; 020AD898
	.word    0xE1500001          ; 020AD89C
	.word    0xC59F003C          ; 020AD8A0
	.word    0xC5900000          ; 020AD8A4
	.word    0xC5801418          ; 020AD8A8
	.word    0xCA000007          ; 020AD8AC
	.word    0xE3500000          ; 020AD8B0
	.word    0xB59F0028          ; 020AD8B4
	.word    0xB3A01000          ; 020AD8B8
	.word    0xB5900000          ; 020AD8BC
	.word    0xB5801418          ; 020AD8C0
	.word    0xA59F1018          ; 020AD8C4
	.word    0xA5911000          ; 020AD8C8
	.word    0xA5810418          ; 020AD8CC
	.word    0xE59F000C          ; 020AD8D0
	.word    0xE5900000          ; 020AD8D4
	.word    0xE5900418          ; 020AD8D8
	.word    0xE12FFF1E          ; 020AD8DC
	.word    0x000F423F          ; 020AD8E0
	.word    0x02159540          ; 020AD8E4


TamerPointsAdd::
; Adds a signed amount to Tamer Points (same clamp scheme as bits_add).
; Script op 123 and quest rewards call it.
; arm at 0x020AD8E8, 0x48 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r1, [pc, #0x38]          ; 020AD8E8 38109fe5
	ldr      r2, [pc, #0x38]          ; 020AD8EC 38209fe5
	ldr      r3, [r1]                 ; 020AD8F0 003091e5
	ldr      r1, [r3, #0x418]         ; 020AD8F4 181493e5
	add      r0, r1, r0               ; 020AD8F8 000081e0
	cmp      r0, r2                   ; 020AD8FC 020050e1
	strgt    r2, [r3, #0x418]         ; 020AD900 182483c5
	bgt      .loc_020AD918            ; 020AD904 030000ca
	cmp      r0, #0                   ; 020AD908 000050e3
	movlt    r0, #0                   ; 020AD90C 0000a0b3
	strlt    r0, [r3, #0x418]         ; 020AD910 180483b5
	strge    r0, [r3, #0x418]         ; 020AD914 180483a5
.loc_020AD918:
	; ptr 0x02159540
	ldr      r0, [pc, #8]             ; 020AD918 08009fe5
	ldr      r0, [r0]                 ; 020AD91C 000090e5
	ldr      r0, [r0, #0x418]         ; 020AD920 180490e5
	bx       lr                       ; 020AD924 1eff2fe1
	.word    0x02159540          ; 020AD928
	.word    0x000F423F          ; 020AD92C


TamerRankGet::
; General logic (not yet identified)
; arm at 0x020AD930, 0x74 bytes
; calls: EventFlagTest
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020AD930 10402de9
	ldr      r4, [pc, #0x64]          ; 020AD934 64409fe5
	mov      r0, r4                   ; 020AD938 0400a0e1
	bl       EventFlagTest            ; 020AD93C e6fdffeb
	cmp      r0, #0                   ; 020AD940 000050e3
	movne    r0, #5                   ; 020AD944 0500a013
	popne    {r4, pc}                 ; 020AD948 1080bd18
	sub      r0, r4, #1               ; 020AD94C 010044e2
	bl       EventFlagTest            ; 020AD950 e1fdffeb
	cmp      r0, #0                   ; 020AD954 000050e3
	movne    r0, #4                   ; 020AD958 0400a013
	popne    {r4, pc}                 ; 020AD95C 1080bd18
	sub      r0, r4, #2               ; 020AD960 020044e2
	bl       EventFlagTest            ; 020AD964 dcfdffeb
	cmp      r0, #0                   ; 020AD968 000050e3
	movne    r0, #3                   ; 020AD96C 0300a013
	popne    {r4, pc}                 ; 020AD970 1080bd18
	sub      r0, r4, #3               ; 020AD974 030044e2
	bl       EventFlagTest            ; 020AD978 d7fdffeb
	cmp      r0, #0                   ; 020AD97C 000050e3
	movne    r0, #2                   ; 020AD980 0200a013
	popne    {r4, pc}                 ; 020AD984 1080bd18
	sub      r0, r4, #4               ; 020AD988 040044e2
	bl       EventFlagTest            ; 020AD98C d2fdffeb
	cmp      r0, #0                   ; 020AD990 000050e3
	movne    r0, #1                   ; 020AD994 0100a013
	moveq    r0, #0                   ; 020AD998 0000a003
	pop      {r4, pc}                 ; 020AD99C 1080bde8
	.word    0x00000465          ; 020AD9A0


PlatesGetHandedIn::
; Leaf function (calls nothing)
; arm at 0x020AD9A4, 0x18 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0xc]           ; 020AD9A4 0c009fe5
	ldr      r0, [r0]                 ; 020AD9A8 000090e5
	add      r0, r0, #0x400           ; 020AD9AC 010b80e2
	ldrsh    r0, [r0, #0x1e]          ; 020AD9B0 fe01d0e1
	bx       lr                       ; 020AD9B4 1eff2fe1
	.word    0x02159540          ; 020AD9B8


PlatesHandIn::
; Leaf function (calls nothing)
; arm at 0x020AD9BC, 0x50 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r1, [pc, #0x40]          ; 020AD9BC 40109fe5
	cmp      r0, #0                   ; 020AD9C0 000050e3
	ldr      r1, [r1]                 ; 020AD9C4 001091e5
	movlt    r0, #0                   ; 020AD9C8 0000a0b3
	add      r1, r1, #0x400           ; 020AD9CC 011b81e2
	ldrsh    r3, [r1, #0x1e]          ; 020AD9D0 fe31d1e1
	ldr      r2, [pc, #0x2c]          ; 020AD9D4 2c209fe5
	add      ip, r3, r0               ; 020AD9D8 00c083e0
	cmp      ip, r2                   ; 020AD9DC 02005ce1
	lslle    r0, r0, #0x10            ; 020AD9E0 0008a0d1
	strhgt   r2, [r1, #0x1e]          ; 020AD9E4 be21c1c1
	addle    r0, r3, r0, asr #16      ; 020AD9E8 400883d0
	strhle   r0, [r1, #0x1e]          ; 020AD9EC be01c1d1
	; ptr 0x02159540
	ldr      r0, [pc, #0xc]           ; 020AD9F0 0c009fe5
	ldr      r0, [r0]                 ; 020AD9F4 000090e5
	add      r0, r0, #0x400           ; 020AD9F8 010b80e2
	ldrsh    r0, [r0, #0x1e]          ; 020AD9FC fe01d0e1
	bx       lr                       ; 020ADA00 1eff2fe1
	.word    0x02159540          ; 020ADA04
	.word    0x000003E7          ; 020ADA08


MsgSub_020ADA0C::
; Leaf function (calls nothing)
; arm at 0x020ADA0C, 0x1C bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0xc]           ; 020ADA0C 0c009fe5
	ldr      ip, [pc, #0xc]           ; 020ADA10 0cc09fe5
	ldr      r0, [r0]                 ; 020ADA14 000090e5
	add      r0, r0, #0xa8            ; 020ADA18 a80080e2
	bx       ip                       ; 020ADA1C 1cff2fe1
	.word    0x02159540          ; 020ADA20
	.word    0x02266258          ; 020ADA24


Sub_020ADA28::
; General logic (not yet identified)
; arm at 0x020ADA28, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020ADA28 0f002de9


Sub_020ADA2C::
; Contains a loop
; arm at 0x020ADA2C, 0x5C bytes
; calls: TextNextChar
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020ADA2C 70402de9
	; ptr 0x02159540
	ldr      r0, [pc, #0x5c]          ; 020ADA30 5c009fe5
	mov      r6, #0                   ; 020ADA34 0060a0e3
	ldr      r0, [r0]                 ; 020ADA38 000090e5
	add      r4, sp, #0x10            ; 020ADA3C 10408de2
	add      r5, r0, #0x3b4           ; 020ADA40 ed5f80e2
.loc_020ADA44:
	mov      r0, r4                   ; 020ADA44 0400a0e1
	bl       TextNextChar             ; 020ADA48 f803feeb
	cmp      r0, #0                   ; 020ADA4C 000050e3
	asreq    r1, r0, #8               ; 020ADA50 4014a001
	strbeq   r1, [r5, r6]             ; 020ADA54 0610c507
	addeq    r1, r5, r6               ; 020ADA58 06108500
	strbeq   r0, [r1, #1]             ; 020ADA5C 0100c105
	popeq    {r4, r5, r6, lr}         ; 020ADA60 7040bd08
	addeq    sp, sp, #0x10            ; 020ADA64 10d08d02
	bxeq     lr                       ; 020ADA68 1eff2f01
	tst      r0, #0xff00              ; 020ADA6C ff0c10e3
	asrne    r1, r0, #8               ; 020ADA70 4014a011
	strbne   r1, [r5, r6]             ; 020ADA74 0610c517
	addne    r6, r6, #1               ; 020ADA78 01608612
	strb     r0, [r5, r6]             ; 020ADA7C 0600c5e7
	add      r6, r6, #1               ; 020ADA80 016086e2
	b        .loc_020ADA44            ; 020ADA84 eeffffea


Thunk_020ADA88::
; Thunk/veneer: forwards control to another routine
; arm at 0x020ADA88, 0x10 bytes
; called from 0 known site(s)
	.arm
	pop      {r4, r5, r6, lr}         ; 020ADA88 7040bde8
	add      sp, sp, #0x10            ; 020ADA8C 10d08de2
	bx       lr                       ; 020ADA90 1eff2fe1
	.word    0x02159540          ; 020ADA94


GetPlayerNamePtr::
; Leaf function (calls nothing)
; arm at 0x020ADA98, 0x14 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #8]             ; 020ADA98 08009fe5
	ldr      r0, [r0]                 ; 020ADA9C 000090e5
	add      r0, r0, #0x3b4           ; 020ADAA0 ed0f80e2
	bx       lr                       ; 020ADAA4 1eff2fe1
	.word    0x02159540          ; 020ADAA8


Sub_020ADAAC::
; Leaf function (calls nothing)
; arm at 0x020ADAAC, 0x14 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #8]             ; 020ADAAC 08009fe5
	ldr      r0, [r0]                 ; 020ADAB0 000090e5
	ldr      r0, [r0, #0x3ac]         ; 020ADAB4 ac0390e5
	bx       lr                       ; 020ADAB8 1eff2fe1
	.word    0x02159540          ; 020ADABC


PlayerSetGirl::
; General logic (not yet identified)
; arm at 0x020ADAC0, 0x20 bytes
; calls: EventFlagSet, EventFlagClear
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020ADAC0 08402de9
	cmp      r0, #1                   ; 020ADAC4 010050e3
	mov      r0, #0x97                ; 020ADAC8 9700a0e3
	bne      .loc_020ADAD8            ; 020ADACC 0100001a
	bl       EventFlagSet             ; 020ADAD0 61fdffeb
	pop      {r3, pc}                 ; 020ADAD4 0880bde8
.loc_020ADAD8:
	bl       EventFlagClear           ; 020ADAD8 6ffdffeb
	pop      {r3, pc}                 ; 020ADADC 0880bde8


PlayerIsGirl::
; Thunk/veneer: forwards control to another routine
; arm at 0x020ADAE0, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020ADAE0 04c09fe5
	mov      r0, #0x97                ; 020ADAE4 9700a0e3
	bx       ip                       ; 020ADAE8 1cff2fe1
	; func pointer -> EventFlagTest
	.word    0x020AD0DC          ; 020ADAEC


StoryGetPart::
; General logic (not yet identified)
; arm at 0x020ADAF0, 0x60 bytes
; calls: EventFlagTest
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020ADAF0 10402de9
	ldr      r4, [pc, #0x50]          ; 020ADAF4 50409fe5
	mov      r0, r4                   ; 020ADAF8 0400a0e1
	bl       EventFlagTest            ; 020ADAFC 76fdffeb
	cmp      r0, #0                   ; 020ADB00 000050e3
	movne    r0, #4                   ; 020ADB04 0400a013
	popne    {r4, pc}                 ; 020ADB08 1080bd18
	sub      r0, r4, #1               ; 020ADB0C 010044e2
	bl       EventFlagTest            ; 020ADB10 71fdffeb
	cmp      r0, #0                   ; 020ADB14 000050e3
	movne    r0, #3                   ; 020ADB18 0300a013
	popne    {r4, pc}                 ; 020ADB1C 1080bd18
	sub      r0, r4, #2               ; 020ADB20 020044e2
	bl       EventFlagTest            ; 020ADB24 6cfdffeb
	cmp      r0, #0                   ; 020ADB28 000050e3
	movne    r0, #2                   ; 020ADB2C 0200a013
	popne    {r4, pc}                 ; 020ADB30 1080bd18
	mov      r0, #0x450               ; 020ADB34 450ea0e3
	bl       EventFlagTest            ; 020ADB38 67fdffeb
	cmp      r0, #0                   ; 020ADB3C 000050e3
	movne    r0, #1                   ; 020ADB40 0100a013
	moveq    r0, #0                   ; 020ADB44 0000a003
	pop      {r4, pc}                 ; 020ADB48 1080bde8
	.word    0x00000453          ; 020ADB4C


AreaSub_020ADB50::
; General logic (not yet identified)
; arm at 0x020ADB50, 0x48 bytes
; calls: QuestDataOpen, QuestFindActive, QuestDataGet, EventFlagTest, QuestDataClose
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ADB50 38402de9
	mvn      r4, #0                   ; 020ADB54 0040e0e3
	mov      r5, r4                   ; 020ADB58 0450a0e1
	bl       QuestDataOpen            ; 020ADB5C d9a000eb
	bl       QuestFindActive          ; 020ADB60 02a100eb
	cmp      r0, #0                   ; 020ADB64 000050e3
	blt      .loc_020ADB8C            ; 020ADB68 070000ba
	bl       QuestDataGet             ; 020ADB6C f9a000eb
	cmp      r0, #0                   ; 020ADB70 000050e3
	beq      .loc_020ADB8C            ; 020ADB74 0400000a
	ldr      r5, [r0, #0xb0]          ; 020ADB78 b05090e5
	ldr      r0, [r0, #0x34]          ; 020ADB7C 340090e5
	bl       EventFlagTest            ; 020ADB80 55fdffeb
	cmp      r0, #0                   ; 020ADB84 000050e3
	moveq    r5, r4                   ; 020ADB88 0450a001
.loc_020ADB8C:
	bl       QuestDataClose           ; 020ADB8C dca000eb
	mov      r0, r5                   ; 020ADB90 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020ADB94 3880bde8


AreaGetOpen::
; Contains a loop
; arm at 0x020ADB98, 0x34 bytes
; calls: AreaIsOpen
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020ADB98 70402de9
	mov      r6, #0                   ; 020ADB9C 0060a0e3
	mov      r5, r6                   ; 020ADBA0 0650a0e1
	mov      r4, #1                   ; 020ADBA4 0140a0e3
.loc_020ADBA8:
	mov      r0, r5                   ; 020ADBA8 0500a0e1
	bl       AreaIsOpen               ; 020ADBAC 0e0000eb
	cmp      r0, #0                   ; 020ADBB0 000050e3
	orrne    r6, r6, r4, lsl r5       ; 020ADBB4 14658611
	add      r5, r5, #1               ; 020ADBB8 015085e2
	cmp      r5, #0x19                ; 020ADBBC 190055e3
	ble      .loc_020ADBA8            ; 020ADBC0 f8ffffda
	mov      r0, r6                   ; 020ADBC4 0600a0e1
	pop      {r4, r5, r6, pc}         ; 020ADBC8 7080bde8


AreaSetOpen::
; General logic (not yet identified)
; arm at 0x020ADBCC, 0x20 bytes
; calls: EventFlagSet
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020ADBCC 08402de9
	cmp      r0, #0                   ; 020ADBD0 000050e3
	poplt    {r3, pc}                 ; 020ADBD4 0880bdb8
	cmp      r0, #0x19                ; 020ADBD8 190050e3
	popgt    {r3, pc}                 ; 020ADBDC 0880bdc8
	add      r0, r0, #0x12c           ; 020ADBE0 4b0f80e2
	bl       EventFlagSet             ; 020ADBE4 1cfdffeb
	pop      {r3, pc}                 ; 020ADBE8 0880bde8


AreaIsOpen::
; Thunk/veneer: forwards control to another routine
; arm at 0x020ADBEC, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020ADBEC 04c09fe5
	add      r0, r0, #0x12c           ; 020ADBF0 4b0f80e2
	bx       ip                       ; 020ADBF4 1cff2fe1
	; func pointer -> EventFlagTest
	.word    0x020AD0DC          ; 020ADBF8


AreaGetNew::
; Contains a loop
; arm at 0x020ADBFC, 0x34 bytes
; calls: AreaIsNew
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020ADBFC 70402de9
	mov      r6, #0                   ; 020ADC00 0060a0e3
	mov      r5, r6                   ; 020ADC04 0650a0e1
	mov      r4, #1                   ; 020ADC08 0140a0e3
.loc_020ADC0C:
	mov      r0, r5                   ; 020ADC0C 0500a0e1
	bl       AreaIsNew                ; 020ADC10 180000eb
	cmp      r0, #0                   ; 020ADC14 000050e3
	orrne    r6, r6, r4, lsl r5       ; 020ADC18 14658611
	add      r5, r5, #1               ; 020ADC1C 015085e2
	cmp      r5, #0x19                ; 020ADC20 190055e3
	ble      .loc_020ADC0C            ; 020ADC24 f8ffffda
	mov      r0, r6                   ; 020ADC28 0600a0e1
	pop      {r4, r5, r6, pc}         ; 020ADC2C 7080bde8


AreaSetNew::
; General logic (not yet identified)
; arm at 0x020ADC30, 0x24 bytes
; calls: EventFlagSet
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020ADC30 08402de9
	cmp      r0, #0                   ; 020ADC34 000050e3
	poplt    {r3, pc}                 ; 020ADC38 0880bdb8
	cmp      r0, #0x19                ; 020ADC3C 190050e3
	popgt    {r3, pc}                 ; 020ADC40 0880bdc8
	add      r0, r0, #0x4a            ; 020ADC44 4a0080e2
	add      r0, r0, #0x100           ; 020ADC48 010c80e2
	bl       EventFlagSet             ; 020ADC4C 02fdffeb
	pop      {r3, pc}                 ; 020ADC50 0880bde8


AreaClearNew::
; General logic (not yet identified)
; arm at 0x020ADC54, 0x24 bytes
; calls: EventFlagClear
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020ADC54 08402de9
	cmp      r0, #0                   ; 020ADC58 000050e3
	poplt    {r3, pc}                 ; 020ADC5C 0880bdb8
	cmp      r0, #0x19                ; 020ADC60 190050e3
	popgt    {r3, pc}                 ; 020ADC64 0880bdc8
	add      r0, r0, #0x4a            ; 020ADC68 4a0080e2
	add      r0, r0, #0x100           ; 020ADC6C 010c80e2
	bl       EventFlagClear           ; 020ADC70 09fdffeb
	pop      {r3, pc}                 ; 020ADC74 0880bde8


AreaIsNew::
; Leaf function (calls nothing)
; arm at 0x020ADC78, 0x14 bytes
; called from 1 known site(s)
	.arm
	add      r0, r0, #0x4a            ; 020ADC78 4a0080e2
	; func pointer
	ldr      ip, [pc, #4]             ; 020ADC7C 04c09fe5
	add      r0, r0, #0x100           ; 020ADC80 010c80e2
	bx       ip                       ; 020ADC84 1cff2fe1
	; func pointer -> EventFlagTest
	.word    0x020AD0DC          ; 020ADC88


AreaUnlock::
; Contains a loop
; arm at 0x020ADC8C, 0x44 bytes
; calls: AreaClearNew, EventFlagTest, AreaSetOpen, AreaSetNew
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ADC8C 38402de9
	mov      r5, r0                   ; 020ADC90 0050a0e1
	mov      r4, #0                   ; 020ADC94 0040a0e3
.loc_020ADC98:
	mov      r0, r4                   ; 020ADC98 0400a0e1
	bl       AreaClearNew             ; 020ADC9C ecffffeb
	add      r4, r4, #1               ; 020ADCA0 014084e2
	cmp      r4, #0x1a                ; 020ADCA4 1a0054e3
	blt      .loc_020ADC98            ; 020ADCA8 faffffba
	add      r0, r5, #0x12c           ; 020ADCAC 4b0f85e2
	bl       EventFlagTest            ; 020ADCB0 09fdffeb
	cmp      r0, #0                   ; 020ADCB4 000050e3
	popne    {r3, r4, r5, pc}         ; 020ADCB8 3880bd18
	mov      r0, r5                   ; 020ADCBC 0500a0e1
	bl       AreaSetOpen              ; 020ADCC0 c1ffffeb
	mov      r0, r5                   ; 020ADCC4 0500a0e1
	bl       AreaSetNew               ; 020ADCC8 d8ffffeb
	pop      {r3, r4, r5, pc}         ; 020ADCCC 3880bde8


WorldUnlock::
; General logic (not yet identified)
; arm at 0x020ADCD0, 0x48 bytes
; calls: EventFlagSet
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020ADCD0 08402de9
	cmp      r0, #0                   ; 020ADCD4 000050e3
	bne      .loc_020ADCE8            ; 020ADCD8 0200001a
	mov      r0, #0x168               ; 020ADCDC 5a0fa0e3
	bl       EventFlagSet             ; 020ADCE0 ddfcffeb
	pop      {r3, pc}                 ; 020ADCE4 0880bde8
.loc_020ADCE8:
	cmp      r0, #1                   ; 020ADCE8 010050e3
	bne      .loc_020ADCFC            ; 020ADCEC 0200001a
	ldr      r0, [pc, #0x18]          ; 020ADCF0 18009fe5
	bl       EventFlagSet             ; 020ADCF4 d8fcffeb
	pop      {r3, pc}                 ; 020ADCF8 0880bde8
.loc_020ADCFC:
	cmp      r0, #2                   ; 020ADCFC 020050e3
	popne    {r3, pc}                 ; 020ADD00 0880bd18
	ldr      r0, [pc, #8]             ; 020ADD04 08009fe5
	bl       EventFlagSet             ; 020ADD08 d3fcffeb
	pop      {r3, pc}                 ; 020ADD0C 0880bde8
	.word    0x00000169          ; 020ADD10
	.word    0x0000016A          ; 020ADD14


WorldGetUnlocked::
; General logic (not yet identified)
; arm at 0x020ADD18, 0x48 bytes
; calls: EventFlagTest
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020ADD18 10402de9
	mov      r0, #0x168               ; 020ADD1C 5a0fa0e3
	mov      r4, #0                   ; 020ADD20 0040a0e3
	bl       EventFlagTest            ; 020ADD24 ecfcffeb
	cmp      r0, #0                   ; 020ADD28 000050e3
	ldr      r0, [pc, #0x24]          ; 020ADD2C 24009fe5
	orrne    r4, r4, #1               ; 020ADD30 01408413
	bl       EventFlagTest            ; 020ADD34 e8fcffeb
	cmp      r0, #0                   ; 020ADD38 000050e3
	ldr      r0, [pc, #0x18]          ; 020ADD3C 18009fe5
	orrne    r4, r4, #2               ; 020ADD40 02408413
	bl       EventFlagTest            ; 020ADD44 e4fcffeb
	cmp      r0, #0                   ; 020ADD48 000050e3
	orrne    r4, r4, #4               ; 020ADD4C 04408413
	mov      r0, r4                   ; 020ADD50 0400a0e1
	pop      {r4, pc}                 ; 020ADD54 1080bde8
	.word    0x00000169          ; 020ADD58
	.word    0x0000016A          ; 020ADD5C


WorldSetCurrent::
; Leaf function (calls nothing)
; arm at 0x020ADD60, 0x18 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r1, [pc, #0xc]           ; 020ADD60 0c109fe5
	ldr      r1, [r1]                 ; 020ADD64 001091e5
	add      r1, r1, #0x400           ; 020ADD68 011b81e2
	strh     r0, [r1, #8]             ; 020ADD6C b800c1e1
	bx       lr                       ; 020ADD70 1eff2fe1
	.word    0x02159540          ; 020ADD74


WorldGetCurrent::
; Leaf function (calls nothing)
; arm at 0x020ADD78, 0x18 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0xc]           ; 020ADD78 0c009fe5
	ldr      r0, [r0]                 ; 020ADD7C 000090e5
	add      r0, r0, #0x400           ; 020ADD80 010b80e2
	ldrsh    r0, [r0, #8]             ; 020ADD84 f800d0e1
	bx       lr                       ; 020ADD88 1eff2fe1
	.word    0x02159540          ; 020ADD8C


AreaSub_020ADD90::
; Leaf function (calls nothing)
; arm at 0x020ADD90, 0x18 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r1, [pc, #0xc]           ; 020ADD90 0c109fe5
	ldr      r1, [r1]                 ; 020ADD94 001091e5
	add      r1, r1, #0x400           ; 020ADD98 011b81e2
	strh     r0, [r1, #0xa]           ; 020ADD9C ba00c1e1
	bx       lr                       ; 020ADDA0 1eff2fe1
	.word    0x02159540          ; 020ADDA4


SaveSetMap::
; Leaf function (calls nothing)
; arm at 0x020ADDA8, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r1, [pc, #8]             ; 020ADDA8 08109fe5
	ldr      r1, [r1]                 ; 020ADDAC 001091e5
	str      r0, [r1, #0x40c]         ; 020ADDB0 0c0481e5
	bx       lr                       ; 020ADDB4 1eff2fe1
	.word    0x02159540          ; 020ADDB8


SaveGetMap::
; Leaf function (calls nothing)
; arm at 0x020ADDBC, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #8]             ; 020ADDBC 08009fe5
	ldr      r0, [r0]                 ; 020ADDC0 000090e5
	ldr      r0, [r0, #0x40c]         ; 020ADDC4 0c0490e5
	bx       lr                       ; 020ADDC8 1eff2fe1
	.word    0x02159540          ; 020ADDCC


SaveSetMapCopy::
; Leaf function (calls nothing)
; arm at 0x020ADDD0, 0x18 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r1, [pc, #0xc]           ; 020ADDD0 0c109fe5
	ldr      r1, [r1]                 ; 020ADDD4 001091e5
	add      r1, r1, #0x400           ; 020ADDD8 011b81e2
	strh     r0, [r1, #0x10]          ; 020ADDDC b001c1e1
	bx       lr                       ; 020ADDE0 1eff2fe1
	.word    0x02159540          ; 020ADDE4


SaveGetMapCopy::
; Leaf function (calls nothing)
; arm at 0x020ADDE8, 0x18 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0xc]           ; 020ADDE8 0c009fe5
	ldr      r0, [r0]                 ; 020ADDEC 000090e5
	add      r0, r0, #0x400           ; 020ADDF0 010b80e2
	ldrsh    r0, [r0, #0x10]          ; 020ADDF4 f001d0e1
	bx       lr                       ; 020ADDF8 1eff2fe1
	.word    0x02159540          ; 020ADDFC


SaveDigimonFindSlot::
; Looks up a Digimon in the save's Digimon pool by 64-bit uid (r0:r1).
; Returns the slot number or -1.  Thin wrapper around
; digimon_pool_find_by_uid.
; arm at 0x020ADE00, 0x28 bytes
; called from 27 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020ADE00 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020ADE04 18c09fe5
	ldr      r3, [r2]                 ; 020ADE08 003092e5
	mov      r2, r1                   ; 020ADE0C 0120a0e1
	add      r3, r3, #0x830           ; 020ADE10 833e83e2
	mov      r1, r0                   ; 020ADE14 0010a0e1
	add      r0, r3, #0x1000          ; 020ADE18 010a83e2
	bx       ip                       ; 020ADE1C 1cff2fe1
	.word    0x02159540          ; 020ADE20
	; func pointer -> DigimonPoolFindByUid
	.word    0x020B000C          ; 020ADE24


Sub_020ADE28::
; General logic (not yet identified)
; arm at 0x020ADE28, 0x3C bytes
; calls: DigimonPoolGet
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020ADE28 08402de9
	; ptr 0x02159540
	ldr      r2, [pc, #0x2c]          ; 020ADE2C 2c209fe5
	mov      r1, r0                   ; 020ADE30 0010a0e1
	ldr      r0, [r2]                 ; 020ADE34 000092e5
	add      r0, r0, #0x830           ; 020ADE38 830e80e2
	add      r0, r0, #0x1000          ; 020ADE3C 010a80e2
	bl       DigimonPoolGet           ; 020ADE40 810800eb
	cmp      r0, #0                   ; 020ADE44 000050e3
	ldrne    r2, [r0]                 ; 020ADE48 00209015
	ldrne    r1, [r0, #4]             ; 020ADE4C 04109015
	moveq    r2, #0                   ; 020ADE50 0020a003
	moveq    r1, r2                   ; 020ADE54 0210a001
	mov      r0, r2                   ; 020ADE58 0200a0e1
	pop      {r3, pc}                 ; 020ADE5C 0880bde8
	.word    0x02159540          ; 020ADE60


SaveDigimonGet::
; Returns a pointer to pool slot n of the save's Digimon pool (0..0x27), or 0.
; Wrapper around digimon_pool_get.
; arm at 0x020ADE64, 0x24 bytes
; called from 45 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020ADE64 14209fe5
	mov      r1, r0                   ; 020ADE68 0010a0e1
	ldr      r0, [r2]                 ; 020ADE6C 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020ADE70 0cc09fe5
	add      r0, r0, #0x830           ; 020ADE74 830e80e2
	add      r0, r0, #0x1000          ; 020ADE78 010a80e2
	bx       ip                       ; 020ADE7C 1cff2fe1
	.word    0x02159540          ; 020ADE80
	; func pointer -> DigimonPoolGet
	.word    0x020B004C          ; 020ADE84


DigimonUidValid::
; Returns true when the 64-bit uid pointed to by r0 is not zero (zero = empty
; slot / no Digimon).
; arm at 0x020ADE88, 0x24 bytes
; called from 20 known site(s)
	.arm
	cmp      r0, #0                   ; 020ADE88 000050e3
	moveq    r0, #0                   ; 020ADE8C 0000a003
	bxeq     lr                       ; 020ADE90 1eff2f01
	ldm      r0, {r2, r3}             ; 020ADE94 0c0090e8
	mov      r0, #0                   ; 020ADE98 0000a0e3
	cmp      r3, r0                   ; 020ADE9C 000053e1
	cmpeq    r2, r0                   ; 020ADEA0 00005201
	movne    r0, #1                   ; 020ADEA4 0100a013
	bx       lr                       ; 020ADEA8 1eff2fe1


DigimonFindByUid::
; Finds a Digimon record by 64-bit uid (r0:r1) in the save pool.  Returns the
; record pointer or 0.
; arm at 0x020ADEAC, 0x5C bytes
; calls: DigimonPoolFindByUid, DigimonPoolGet
; called from 44 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020ADEAC 38402de9
	mov      r2, r1                   ; 020ADEB0 0120a0e1
	cmp      r2, #0                   ; 020ADEB4 000052e3
	mov      r5, #0                   ; 020ADEB8 0050a0e3
	cmpeq    r0, #0                   ; 020ADEBC 00005003
	moveq    r0, r5                   ; 020ADEC0 0500a001
	popeq    {r3, r4, r5, pc}         ; 020ADEC4 3880bd08
	; ptr 0x02159540
	ldr      r4, [pc, #0x34]          ; 020ADEC8 34409fe5
	mov      r1, r0                   ; 020ADECC 0010a0e1
	ldr      r0, [r4]                 ; 020ADED0 000094e5
	add      r0, r0, #0x830           ; 020ADED4 830e80e2
	add      r0, r0, #0x1000          ; 020ADED8 010a80e2
	bl       DigimonPoolFindByUid     ; 020ADEDC 4a0800eb
	movs     r1, r0                   ; 020ADEE0 0010b0e1
	bmi      .loc_020ADEFC            ; 020ADEE4 0400004a
	ldr      r0, [r4]                 ; 020ADEE8 000094e5
	add      r0, r0, #0x830           ; 020ADEEC 830e80e2
	add      r0, r0, #0x1000          ; 020ADEF0 010a80e2
	bl       DigimonPoolGet           ; 020ADEF4 540800eb
	mov      r5, r0                   ; 020ADEF8 0050a0e1
.loc_020ADEFC:
	mov      r0, r5                   ; 020ADEFC 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020ADF00 3880bde8
	.word    0x02159540          ; 020ADF04


PartyCreateDigimon::
; party_create_digimon(species_id, scan_rate, level): the "give a Digimon to
; the player" routine.  Clamps level to 1..99 and scan_rate to 100..255 (if a
; flag byte returned by species_get_info is 0 - meaning unverified - both are
; forced to 1 / 100), claims a free pool slot, fills it with
; digimon_init_record, marks the record flag 0x40, raises level, learns level-
; up skills, and registers the species in the dex.  Returns the new Digimon's
; uid in r0:r1, or 0 when the pool (40 slots) is full.  Called by script op
; 143 and by overlay 0.
; arm at 0x020ADF08, 0x1A4 bytes
; calls: SpeciesGetInfo, DigimonPoolFindFree, DigimonPoolGet, DigimonInitRecord, PartySub_020B0650, Sub_020AE72C, Sub_020AE7AC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020ADF08 f8432de9
	mov      r6, r0                   ; 020ADF0C 0060a0e1
	mov      r5, r1                   ; 020ADF10 0150a0e1
	mov      r4, r2                   ; 020ADF14 0240a0e1
	mov      r7, #0                   ; 020ADF18 0070a0e3
	bl       SpeciesGetInfo           ; 020ADF1C 2dfaffeb
	ldr      r0, [r0]                 ; 020ADF20 000090e5
	ldrsb    r0, [r0, #2]             ; 020ADF24 d200d0e1
	cmp      r0, #0                   ; 020ADF28 000050e3
	moveq    r4, #1                   ; 020ADF2C 0140a003
	moveq    r5, #0x64                ; 020ADF30 6450a003
	cmp      r4, #0x63                ; 020ADF34 630054e3
	movgt    r4, #0x63                ; 020ADF38 6340a0c3
	bgt      .loc_020ADF48            ; 020ADF3C 010000ca
	cmp      r4, #1                   ; 020ADF40 010054e3
	movlt    r4, #1                   ; 020ADF44 0140a0b3
.loc_020ADF48:
	cmp      r5, #0xff                ; 020ADF48 ff0055e3
	movgt    r5, #0xff                ; 020ADF4C ff50a0c3
	bgt      .loc_020ADF5C            ; 020ADF50 010000ca
	cmp      r5, #0x64                ; 020ADF54 640055e3
	movlt    r5, #0x64                ; 020ADF58 6450a0b3
.loc_020ADF5C:
	; ptr 0x02159540
	ldr      r8, [pc, #0x144]         ; 020ADF5C 44819fe5
	ldr      r0, [r8]                 ; 020ADF60 000098e5
	add      r0, r0, #0x830           ; 020ADF64 830e80e2
	add      r0, r0, #0x1000          ; 020ADF68 010a80e2
	bl       DigimonPoolFindFree      ; 020ADF6C 060800eb
	mov      r1, r0                   ; 020ADF70 0010a0e1
	cmn      r1, #1                   ; 020ADF74 010071e3
	moveq    r0, #0                   ; 020ADF78 0000a003
	moveq    r1, r0                   ; 020ADF7C 0010a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020ADF80 f883bd08
	ldr      r0, [r8]                 ; 020ADF84 000098e5
	add      r0, r0, #0x830           ; 020ADF88 830e80e2
	add      r0, r0, #0x1000          ; 020ADF8C 010a80e2
	bl       DigimonPoolGet           ; 020ADF90 2d0800eb
	ldr      r2, [r8]                 ; 020ADF94 002098e5
	mov      r1, r6                   ; 020ADF98 0610a0e1
	ldr      r3, [r2, #0x3ac]         ; 020ADF9C ac3392e5
	mov      r2, r5                   ; 020ADFA0 0520a0e1
	mov      r8, r0                   ; 020ADFA4 0080a0e1
	bl       DigimonInitRecord        ; 020ADFA8 540800eb
	mov      sb, r0                   ; 020ADFAC 0090a0e1
	mov      r5, r1                   ; 020ADFB0 0150a0e1
	mov      r0, #0                   ; 020ADFB4 0000a0e3
	cmp      r5, r0                   ; 020ADFB8 000055e1
	cmpeq    sb, r0                   ; 020ADFBC 00005901
	moveq    r1, r0                   ; 020ADFC0 0010a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020ADFC4 f883bd08
	ldr      r0, [r8, #0x24]          ; 020ADFC8 240098e5
	cmp      r4, #1                   ; 020ADFCC 010054e3
	orr      r0, r0, #0x40            ; 020ADFD0 400080e3
	str      r0, [r8, #0x24]          ; 020ADFD4 240088e5
	ble      .loc_020AE088            ; 020ADFD8 2a0000da
	ldrsb    r0, [r8, #0x3d]          ; 020ADFDC dd03d8e1
	mov      r1, r4                   ; 020ADFE0 0410a0e1
	cmp      r0, r4                   ; 020ADFE4 040050e1
	strblt   r4, [r8, #0x3d]          ; 020ADFE8 3d40c8b5
	mov      r0, r8                   ; 020ADFEC 0800a0e1
	bl       PartySub_020B0650        ; 020ADFF0 960900eb
	ldrb     r0, [r8, #0x21]          ; 020ADFF4 2100d8e5
	cmp      r0, #0                   ; 020ADFF8 000050e3
	beq      .loc_020AE088            ; 020ADFFC 2100000a
	mov      r4, #0                   ; 020AE000 0040a0e3
	mvn      r0, #0                   ; 020AE004 0000e0e3
.loc_020AE008:
	add      r1, r8, r4, lsl #1       ; 020AE008 841088e0
	ldrsh    r1, [r1, #0x46]          ; 020AE00C f614d1e1
	cmp      r1, r0                   ; 020AE010 000051e1
	beq      .loc_020AE024            ; 020AE014 0200000a
	add      r4, r4, #1               ; 020AE018 014084e2
	cmp      r4, #4                   ; 020AE01C 040054e3
	blt      .loc_020AE008            ; 020AE020 f8ffffba
.loc_020AE024:
	cmp      r4, #4                   ; 020AE024 040054e3
	moveq    r0, sb                   ; 020AE028 0900a001
	moveq    r1, r5                   ; 020AE02C 0510a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020AE030 f883bd08
	ldrsh    r0, [r8, #0xc]           ; 020AE034 fc00d8e1
	bl       SpeciesGetInfo           ; 020AE038 e6f9ffeb
	mov      r2, #0                   ; 020AE03C 0020a0e3
	mov      r1, #1                   ; 020AE040 0110a0e3
.loc_020AE044:
	cmp      r4, #4                   ; 020AE044 040054e3
	moveq    r0, sb                   ; 020AE048 0900a001
	moveq    r1, r5                   ; 020AE04C 0510a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020AE050 f883bd08
	ldrb     r3, [r8, #0x21]          ; 020AE054 2130d8e5
	tst      r3, r1, lsl r2           ; 020AE058 110213e1
	beq      .loc_020AE078            ; 020AE05C 0500000a
	ldr      ip, [r0]                 ; 020AE060 00c090e5
	add      r3, r8, r4, lsl #1       ; 020AE064 843088e0
	add      ip, ip, r2, lsl #1       ; 020AE068 82c08ce0
	ldrsh    ip, [ip, #0x1e]          ; 020AE06C fec1dce1
	add      r4, r4, #1               ; 020AE070 014084e2
	strh     ip, [r3, #0x46]          ; 020AE074 b6c4c3e1
.loc_020AE078:
	add      r2, r2, #1               ; 020AE078 012082e2
	cmp      r2, #4                   ; 020AE07C 040052e3
	blt      .loc_020AE044            ; 020AE080 efffffba
	strb     r7, [r8, #0x21]          ; 020AE084 2170c8e5
.loc_020AE088:
	mov      r0, r6                   ; 020AE088 0600a0e1
	mov      r1, #0                   ; 020AE08C 0010a0e3
	bl       Sub_020AE72C             ; 020AE090 a50100eb
	mov      r0, r6                   ; 020AE094 0600a0e1
	bl       Sub_020AE7AC             ; 020AE098 c30100eb
	mov      r0, sb                   ; 020AE09C 0900a0e1
	mov      r1, r5                   ; 020AE0A0 0510a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020AE0A4 f883bde8
	.word    0x02159540          ; 020AE0A8


DigimonRelease::
; digimon_release(slot): removes the Digimon in the given pool slot from the
; party/farm lists and clears its 0x78-byte record.  Returns 1 on success.
; arm at 0x020AE0AC, 0x70 bytes
; calls: DigimonPoolGet, DigimonUidValid, DigimonSub_020AE314, Sub_020AE918, Sub_020AEC58, Sub_020AED28, DigimonSub_020B04D4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AE0AC 38402de9
	; ptr 0x02159540
	ldr      r2, [pc, #0x60]          ; 020AE0B0 60209fe5
	mov      r1, r0                   ; 020AE0B4 0010a0e1
	ldr      r0, [r2]                 ; 020AE0B8 000092e5
	add      r0, r0, #0x830           ; 020AE0BC 830e80e2
	add      r0, r0, #0x1000          ; 020AE0C0 010a80e2
	bl       DigimonPoolGet           ; 020AE0C4 e00700eb
	mov      r5, r0                   ; 020AE0C8 0050a0e1
	bl       DigimonUidValid          ; 020AE0CC 6dffffeb
	cmp      r0, #0                   ; 020AE0D0 000050e3
	moveq    r0, #0                   ; 020AE0D4 0000a003
	popeq    {r3, r4, r5, pc}         ; 020AE0D8 3880bd08
	mov      r4, #0                   ; 020AE0DC 0040a0e3
	mov      r2, r4                   ; 020AE0E0 0420a0e1
	ldm      r5, {r0, r1}             ; 020AE0E4 030095e8
	bl       DigimonSub_020AE314      ; 020AE0E8 890000eb
	sub      r0, r4, #1               ; 020AE0EC 010044e2
	ldm      r5, {r1, r2}             ; 020AE0F0 060095e8
	bl       Sub_020AE918             ; 020AE0F4 070200eb
	ldm      r5, {r0, r1}             ; 020AE0F8 030095e8
	bl       Sub_020AEC58             ; 020AE0FC d50200eb
	ldm      r5, {r0, r1}             ; 020AE100 030095e8
	bl       Sub_020AED28             ; 020AE104 070300eb
	mov      r0, r5                   ; 020AE108 0500a0e1
	bl       DigimonSub_020B04D4      ; 020AE10C f00800eb
	mov      r0, #1                   ; 020AE110 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020AE114 3880bde8
	.word    0x02159540          ; 020AE118


Sub_020AE11C::
; General logic (not yet identified)
; arm at 0x020AE11C, 0x2C bytes
; calls: DigimonPoolFindByUid, DigimonRelease
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020AE11C 08402de9
	; ptr 0x02159540
	ldr      r2, [pc, #0x1c]          ; 020AE120 1c209fe5
	ldr      r3, [r2]                 ; 020AE124 003092e5
	mov      r2, r1                   ; 020AE128 0120a0e1
	add      r3, r3, #0x830           ; 020AE12C 833e83e2
	mov      r1, r0                   ; 020AE130 0010a0e1
	add      r0, r3, #0x1000          ; 020AE134 010a83e2
	bl       DigimonPoolFindByUid     ; 020AE138 b30700eb
	bl       DigimonRelease           ; 020AE13C daffffeb
	pop      {r3, pc}                 ; 020AE140 0880bde8
	.word    0x02159540          ; 020AE144


StorageCount::
; Leaf function (calls nothing)
; arm at 0x020AE148, 0x20 bytes
; called from 7 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AE148 10009fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AE14C 10c09fe5
	ldr      r0, [r0]                 ; 020AE150 000090e5
	add      r0, r0, #0x830           ; 020AE154 830e80e2
	add      r0, r0, #0x1000          ; 020AE158 010a80e2
	bx       ip                       ; 020AE15C 1cff2fe1
	.word    0x02159540          ; 020AE160
	; func pointer -> StorageCountUsed
	.word    0x020AFFCC          ; 020AE164


DigimonEvolve::
; General logic (not yet identified)
; arm at 0x020AE168, 0x28 bytes
; calls: DigimonChangeSpecies, Sub_020AE7AC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020AE168 10402de9
	mov      r4, r1                   ; 020AE16C 0140a0e1
	bl       DigimonChangeSpecies     ; 020AE170 420900eb
	cmp      r0, #0                   ; 020AE174 000050e3
	moveq    r0, #0                   ; 020AE178 0000a003
	popeq    {r4, pc}                 ; 020AE17C 1080bd08
	mov      r0, r4                   ; 020AE180 0400a0e1
	bl       Sub_020AE7AC             ; 020AE184 880100eb
	mov      r0, #1                   ; 020AE188 0100a0e3
	pop      {r4, pc}                 ; 020AE18C 1080bde8


Thunk_020AE190::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AE190, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020AE190 00c09fe5
	bx       ip                       ; 020AE194 1cff2fe1
	; func pointer -> Sub_020B0788
	.word    0x020B0788          ; 020AE198


Sub_020AE19C::
; General logic (not yet identified)
; arm at 0x020AE19C, 0x28 bytes
; calls: Sub_020B0978, Sub_020AE7AC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020AE19C 10402de9
	mov      r4, r1                   ; 020AE1A0 0140a0e1
	bl       Sub_020B0978             ; 020AE1A4 f30900eb
	cmp      r0, #0                   ; 020AE1A8 000050e3
	moveq    r0, #0                   ; 020AE1AC 0000a003
	popeq    {r4, pc}                 ; 020AE1B0 1080bd08
	mov      r0, r4                   ; 020AE1B4 0400a0e1
	bl       Sub_020AE7AC             ; 020AE1B8 7b0100eb
	mov      r0, #1                   ; 020AE1BC 0100a0e3
	pop      {r4, pc}                 ; 020AE1C0 1080bde8


DigimonAddExp::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AE1C4, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020AE1C4 00c09fe5
	bx       ip                       ; 020AE1C8 1cff2fe1
	; func pointer -> DigimonAddExpImpl
	.word    0x020B0510          ; 020AE1CC


DigimonAddFriendshipByUid::
; General logic (not yet identified)
; arm at 0x020AE1D0, 0x18 bytes
; calls: DigimonFindByUid, DigimonAddFriendshipImpl
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020AE1D0 10402de9
	mov      r4, r2                   ; 020AE1D4 0240a0e1
	bl       DigimonFindByUid         ; 020AE1D8 33ffffeb
	mov      r1, r4                   ; 020AE1DC 0410a0e1
	bl       DigimonAddFriendshipImpl ; 020AE1E0 5a0900eb
	pop      {r4, pc}                 ; 020AE1E4 1080bde8


DigimonAddFriendship::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AE1E8, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020AE1E8 00c09fe5
	bx       ip                       ; 020AE1EC 1cff2fe1
	; func pointer -> DigimonAddFriendshipImpl
	.word    0x020B0750          ; 020AE1F0


ScriptSub_020AE1F4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AE1F4, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020AE1F4 00c09fe5
	bx       ip                       ; 020AE1F8 1cff2fe1
	; func pointer -> DigimonRestoreHpMp
	.word    0x020B04FC          ; 020AE1FC


Sub_020AE200::
; Leaf function (calls nothing)
; arm at 0x020AE200, 0x24 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AE200 14209fe5
	mov      r1, r0                   ; 020AE204 0010a0e1
	ldr      r0, [r2]                 ; 020AE208 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AE20C 0cc09fe5
	add      r0, r0, #0x830           ; 020AE210 830e80e2
	add      r0, r0, #0x1000          ; 020AE214 010a80e2
	bx       ip                       ; 020AE218 1cff2fe1
	.word    0x02159540          ; 020AE21C
	; func pointer -> Memcpy_020B00B4
	.word    0x020B00B4          ; 020AE220


StorageFindFree::
; Contains a loop
; arm at 0x020AE224, 0x4C bytes
; calls: SaveDigimonGet, DigimonUidValid, MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AE224 38402de9
	mov      r5, #0                   ; 020AE228 0050a0e3
.loc_020AE22C:
	mov      r0, r5                   ; 020AE22C 0500a0e1
	bl       SaveDigimonGet           ; 020AE230 0bffffeb
	mov      r4, r0                   ; 020AE234 0040a0e1
	bl       DigimonUidValid          ; 020AE238 12ffffeb
	cmp      r0, #0                   ; 020AE23C 000050e3
	bne      .loc_020AE25C            ; 020AE240 0500001a
	mov      r0, r4                   ; 020AE244 0400a0e1
	mov      r1, #0                   ; 020AE248 0010a0e3
	mov      r2, #0x78                ; 020AE24C 7820a0e3
	bl       MiCpuFill8               ; 020AE250 4c67fdeb
	mov      r0, r4                   ; 020AE254 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020AE258 3880bde8
.loc_020AE25C:
	add      r5, r5, #1               ; 020AE25C 015085e2
	cmp      r5, #0x28                ; 020AE260 280055e3
	blt      .loc_020AE22C            ; 020AE264 f0ffffba
	mov      r0, #0                   ; 020AE268 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020AE26C 3880bde8


PartySetUid::
; General logic (not yet identified)
; arm at 0x020AE270, 0x2C bytes
; calls: PartySub_020AFAAC
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020AE270 08402de9
	; ptr 0x02159540
	ldr      r3, [pc, #0x1c]          ; 020AE274 1c309fe5
	mov      lr, r1                   ; 020AE278 01e0a0e1
	ldr      ip, [r3]                 ; 020AE27C 00c093e5
	mov      r3, r2                   ; 020AE280 0230a0e1
	mov      r1, r0                   ; 020AE284 0010a0e1
	mov      r2, lr                   ; 020AE288 0e20a0e1
	add      r0, ip, #0x3ac           ; 020AE28C eb0f8ce2
	bl       PartySub_020AFAAC        ; 020AE290 050600eb
	pop      {r3, pc}                 ; 020AE294 0880bde8
	.word    0x02159540          ; 020AE298


PartyClearSlot::
; General logic (not yet identified)
; arm at 0x020AE29C, 0x78 bytes
; calls: PartySub_020AFBC8, PartySub_020AFAC8, DigimonFindByUid
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020AE29C f0412de9
	; ptr 0x02159540
	ldr      r4, [pc, #0x68]          ; 020AE2A0 68409fe5
	mov      r8, r0                   ; 020AE2A4 0080a0e1
	ldr      r0, [r4]                 ; 020AE2A8 000094e5
	mov      r1, r8                   ; 020AE2AC 0810a0e1
	add      r0, r0, #0x3ac           ; 020AE2B0 eb0f80e2
	bl       PartySub_020AFBC8        ; 020AE2B4 430600eb
	mov      r7, r1                   ; 020AE2B8 0170a0e1
	mov      r6, r0                   ; 020AE2BC 0060a0e1
	cmp      r7, #0                   ; 020AE2C0 000057e3
	mov      r5, #0                   ; 020AE2C4 0050a0e3
	cmpeq    r6, #0                   ; 020AE2C8 00005603
	moveq    r0, r5                   ; 020AE2CC 0500a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 020AE2D0 f081bd08
	ldr      r0, [r4]                 ; 020AE2D4 000094e5
	mov      r1, r8                   ; 020AE2D8 0810a0e1
	add      r0, r0, #0x3ac           ; 020AE2DC eb0f80e2
	bl       PartySub_020AFAC8        ; 020AE2E0 f80500eb
	cmp      r0, #0                   ; 020AE2E4 000050e3
	moveq    r0, r5                   ; 020AE2E8 0500a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 020AE2EC f081bd08
	mov      r0, r6                   ; 020AE2F0 0600a0e1
	mov      r1, r7                   ; 020AE2F4 0710a0e1
	bl       DigimonFindByUid         ; 020AE2F8 ebfeffeb
	sub      r1, r5, #1               ; 020AE2FC 011045e2
	strh     r1, [r0, #0x4e]          ; 020AE300 be14c0e1
	strh     r1, [r0, #0x50]          ; 020AE304 b015c0e1
	mov      r0, #1                   ; 020AE308 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020AE30C f081bde8
	.word    0x02159540          ; 020AE310


DigimonSub_020AE314::
; General logic (not yet identified)
; arm at 0x020AE314, 0x58 bytes
; calls: DigimonSub_020AFAE8, DigimonFindByUid
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AE314 38402de9
	; ptr 0x02159540
	ldr      r3, [pc, #0x48]          ; 020AE318 48309fe5
	mov      r5, r0                   ; 020AE31C 0050a0e1
	ldr      r0, [r3]                 ; 020AE320 000093e5
	mov      r4, r1                   ; 020AE324 0140a0e1
	mov      r3, r2                   ; 020AE328 0230a0e1
	mov      r1, r5                   ; 020AE32C 0510a0e1
	mov      r2, r4                   ; 020AE330 0420a0e1
	add      r0, r0, #0x3ac           ; 020AE334 eb0f80e2
	bl       DigimonSub_020AFAE8      ; 020AE338 ea0500eb
	cmp      r0, #0                   ; 020AE33C 000050e3
	moveq    r0, #0                   ; 020AE340 0000a003
	popeq    {r3, r4, r5, pc}         ; 020AE344 3880bd08
	mov      r0, r5                   ; 020AE348 0500a0e1
	mov      r1, r4                   ; 020AE34C 0410a0e1
	bl       DigimonFindByUid         ; 020AE350 d5feffeb
	mvn      r1, #0                   ; 020AE354 0010e0e3
	strh     r1, [r0, #0x4e]          ; 020AE358 be14c0e1
	strh     r1, [r0, #0x50]          ; 020AE35C b015c0e1
	mov      r0, #1                   ; 020AE360 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020AE364 3880bde8
	.word    0x02159540          ; 020AE368


PartyGetUid::
; Leaf function (calls nothing)
; arm at 0x020AE36C, 0x20 bytes
; called from 10 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x10]          ; 020AE36C 10209fe5
	mov      r1, r0                   ; 020AE370 0010a0e1
	ldr      r0, [r2]                 ; 020AE374 000092e5
	; func pointer
	ldr      ip, [pc, #8]             ; 020AE378 08c09fe5
	add      r0, r0, #0x3ac           ; 020AE37C eb0f80e2
	bx       ip                       ; 020AE380 1cff2fe1
	.word    0x02159540          ; 020AE384
	; func pointer -> PartySub_020AFBC8
	.word    0x020AFBC8          ; 020AE388


PartyNext::
; Leaf function (calls nothing)
; arm at 0x020AE38C, 0x20 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x10]          ; 020AE38C 10209fe5
	mov      r1, r0                   ; 020AE390 0010a0e1
	ldr      r0, [r2]                 ; 020AE394 000092e5
	; func pointer
	ldr      ip, [pc, #8]             ; 020AE398 08c09fe5
	add      r0, r0, #0x3ac           ; 020AE39C eb0f80e2
	bx       ip                       ; 020AE3A0 1cff2fe1
	.word    0x02159540          ; 020AE3A4
	; func pointer -> Strlen_020AFBE4
	.word    0x020AFBE4          ; 020AE3A8


PartyFind::
; Leaf function (calls nothing)
; arm at 0x020AE3AC, 0x24 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AE3AC 14209fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 020AE3B0 14c09fe5
	ldr      r3, [r2]                 ; 020AE3B4 003092e5
	mov      r2, r1                   ; 020AE3B8 0120a0e1
	mov      r1, r0                   ; 020AE3BC 0010a0e1
	add      r0, r3, #0x3ac           ; 020AE3C0 eb0f83e2
	bx       ip                       ; 020AE3C4 1cff2fe1
	.word    0x02159540          ; 020AE3C8
	; func pointer -> Memcpy_020AFC54
	.word    0x020AFC54          ; 020AE3CC


PartySwap::
; Leaf function (calls nothing)
; arm at 0x020AE3D0, 0x24 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AE3D0 14209fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 020AE3D4 14c09fe5
	ldr      r3, [r2]                 ; 020AE3D8 003092e5
	mov      r2, r1                   ; 020AE3DC 0120a0e1
	mov      r1, r0                   ; 020AE3E0 0010a0e1
	add      r0, r3, #0x3ac           ; 020AE3E4 eb0f83e2
	bx       ip                       ; 020AE3E8 1cff2fe1
	.word    0x02159540          ; 020AE3EC
	; func pointer -> Sub_020AFC90
	.word    0x020AFC90          ; 020AE3F0


Sub_020AE3F4::
; Leaf function (calls nothing)
; arm at 0x020AE3F4, 0x24 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AE3F4 14209fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 020AE3F8 14c09fe5
	ldr      r3, [r2]                 ; 020AE3FC 003092e5
	mov      r2, r1                   ; 020AE400 0120a0e1
	mov      r1, r0                   ; 020AE404 0010a0e1
	add      r0, r3, #0x3ac           ; 020AE408 eb0f83e2
	bx       ip                       ; 020AE40C 1cff2fe1
	.word    0x02159540          ; 020AE410
	; func pointer -> Sub_020AFCE8
	.word    0x020AFCE8          ; 020AE414


Sub_020AE418::
; General logic (not yet identified)
; arm at 0x020AE418, 0x54 bytes
; calls: Thunk_020AFDB8, DigimonFindByUid
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AE418 38402de9
	; ptr 0x02159540
	ldr      r2, [pc, #0x44]          ; 020AE41C 44209fe5
	mov      r4, r1                   ; 020AE420 0140a0e1
	ldr      r3, [r2]                 ; 020AE424 003092e5
	mov      r5, r0                   ; 020AE428 0050a0e1
	mov      r1, r5                   ; 020AE42C 0510a0e1
	mov      r2, r4                   ; 020AE430 0420a0e1
	add      r0, r3, #0x3ac           ; 020AE434 eb0f83e2
	bl       Thunk_020AFDB8           ; 020AE438 5e0600eb
	cmp      r0, #0                   ; 020AE43C 000050e3
	moveq    r0, #0                   ; 020AE440 0000a003
	popeq    {r3, r4, r5, pc}         ; 020AE444 3880bd08
	mov      r0, r5                   ; 020AE448 0500a0e1
	mov      r1, r4                   ; 020AE44C 0410a0e1
	bl       DigimonFindByUid         ; 020AE450 95feffeb
	mvn      r1, #0                   ; 020AE454 0010e0e3
	strh     r1, [r0, #0x4e]          ; 020AE458 be14c0e1
	strh     r1, [r0, #0x50]          ; 020AE45C b015c0e1
	mov      r0, #1                   ; 020AE460 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020AE464 3880bde8
	.word    0x02159540          ; 020AE468


PartyContains::
; Contains a loop
; arm at 0x020AE46C, 0x58 bytes
; calls: PartyNext, PartyGetUid
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020AE46C f8402de9
	mvn      r4, #0                   ; 020AE470 0040e0e3
	mov      r7, r0                   ; 020AE474 0070a0e1
	mov      r0, r4                   ; 020AE478 0400a0e1
	mov      r6, r1                   ; 020AE47C 0160a0e1
	bl       PartyNext                ; 020AE480 c1ffffeb
	mov      r5, r0                   ; 020AE484 0050a0e1
	cmp      r5, r4                   ; 020AE488 040055e1
	beq      .loc_020AE4BC            ; 020AE48C 0a00000a
.loc_020AE490:
	mov      r0, r5                   ; 020AE490 0500a0e1
	bl       PartyGetUid              ; 020AE494 b4ffffeb
	cmp      r6, r1                   ; 020AE498 010056e1
	cmpeq    r7, r0                   ; 020AE49C 00005701
	moveq    r0, #1                   ; 020AE4A0 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 020AE4A4 f880bd08
	mov      r0, r5                   ; 020AE4A8 0500a0e1
	bl       PartyNext                ; 020AE4AC b6ffffeb
	mov      r5, r0                   ; 020AE4B0 0050a0e1
	cmp      r5, r4                   ; 020AE4B4 040055e1
	bne      .loc_020AE490            ; 020AE4B8 f4ffff1a
.loc_020AE4BC:
	mov      r0, #0                   ; 020AE4BC 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020AE4C0 f880bde8


Sub_020AE4C4::
; Contains a loop
; arm at 0x020AE4C4, 0x44 bytes
; calls: Sub_020AE948
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020AE4C4 f8402de9
	mov      r7, r0                   ; 020AE4C8 0070a0e1
	mov      r6, r1                   ; 020AE4CC 0160a0e1
	mov      r5, r2                   ; 020AE4D0 0250a0e1
	mov      r4, #0                   ; 020AE4D4 0040a0e3
.loc_020AE4D8:
	mov      r0, r5                   ; 020AE4D8 0500a0e1
	mov      r1, r4                   ; 020AE4DC 0410a0e1
	bl       Sub_020AE948             ; 020AE4E0 180100eb
	cmp      r6, r1                   ; 020AE4E4 010056e1
	cmpeq    r7, r0                   ; 020AE4E8 00005701
	moveq    r0, #1                   ; 020AE4EC 0100a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 020AE4F0 f880bd08
	add      r4, r4, #1               ; 020AE4F4 014084e2
	cmp      r4, #8                   ; 020AE4F8 080054e3
	blt      .loc_020AE4D8            ; 020AE4FC f5ffffba
	mov      r0, #0                   ; 020AE500 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020AE504 f880bde8


Sub_020AE508::
; Contains a loop
; arm at 0x020AE508, 0x3C bytes
; calls: Sub_020AEC80
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020AE508 70402de9
	mov      r6, r0                   ; 020AE50C 0060a0e1
	mov      r5, r1                   ; 020AE510 0150a0e1
	mov      r4, #0                   ; 020AE514 0040a0e3
.loc_020AE518:
	mov      r0, r4                   ; 020AE518 0400a0e1
	bl       Sub_020AEC80             ; 020AE51C d70100eb
	cmp      r5, r1                   ; 020AE520 010055e1
	cmpeq    r6, r0                   ; 020AE524 00005601
	moveq    r0, #1                   ; 020AE528 0100a003
	popeq    {r4, r5, r6, pc}         ; 020AE52C 7080bd08
	add      r4, r4, #1               ; 020AE530 014084e2
	cmp      r4, #8                   ; 020AE534 080054e3
	blt      .loc_020AE518            ; 020AE538 f6ffffba
	mov      r0, #0                   ; 020AE53C 0000a0e3
	pop      {r4, r5, r6, pc}         ; 020AE540 7080bde8


Sub_020AE544::
; Contains a loop
; arm at 0x020AE544, 0x68 bytes
; calls: SaveDigimonGet, DigimonUidValid, PartyContains
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020AE544 f8402de9
	mov      r6, #0                   ; 020AE548 0060a0e3
	mov      r7, r6                   ; 020AE54C 0670a0e1
	mov      r5, r6                   ; 020AE550 0650a0e1
.loc_020AE554:
	mov      r0, r5                   ; 020AE554 0500a0e1
	bl       SaveDigimonGet           ; 020AE558 41feffeb
	mov      r4, r0                   ; 020AE55C 0040a0e1
	bl       DigimonUidValid          ; 020AE560 48feffeb
	cmp      r0, #0                   ; 020AE564 000050e3
	beq      .loc_020AE590            ; 020AE568 0800000a
	ldr      r0, [r4, #0x24]          ; 020AE56C 240094e5
	add      r6, r6, #1               ; 020AE570 016086e2
	tst      r0, #0x1f                ; 020AE574 1f0010e3
	addne    r7, r7, #1               ; 020AE578 01708712
	bne      .loc_020AE590            ; 020AE57C 0300001a
	ldm      r4, {r0, r1}             ; 020AE580 030094e8
	bl       PartyContains            ; 020AE584 b8ffffeb
	cmp      r0, #0                   ; 020AE588 000050e3
	addne    r7, r7, #1               ; 020AE58C 01708712
.loc_020AE590:
	add      r5, r5, #1               ; 020AE590 015085e2
	cmp      r5, #0x28                ; 020AE594 280055e3
	blt      .loc_020AE554            ; 020AE598 edffffba
	mov      r0, #1                   ; 020AE59C 0100a0e3
	cmp      r7, r6                   ; 020AE5A0 060057e1
	movne    r0, #0                   ; 020AE5A4 0000a013
	pop      {r3, r4, r5, r6, r7, pc} ; 020AE5A8 f880bde8


Sub_020AE5AC::
; Contains a loop
; arm at 0x020AE5AC, 0x80 bytes
; calls: SaveDigimonGet, DigimonUidValid, PartyContains
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020AE5AC f8402de9
	mov      r6, #0                   ; 020AE5B0 0060a0e3
	mov      r7, r6                   ; 020AE5B4 0670a0e1
	mov      r5, r6                   ; 020AE5B8 0650a0e1
.loc_020AE5BC:
	mov      r0, r5                   ; 020AE5BC 0500a0e1
	bl       SaveDigimonGet           ; 020AE5C0 27feffeb
	mov      r4, r0                   ; 020AE5C4 0040a0e1
	bl       DigimonUidValid          ; 020AE5C8 2efeffeb
	cmp      r0, #0                   ; 020AE5CC 000050e3
	beq      .loc_020AE604            ; 020AE5D0 0b00000a
	ldr      r0, [r4, #0x24]          ; 020AE5D4 240094e5
	add      r6, r6, #1               ; 020AE5D8 016086e2
	tst      r0, #8                   ; 020AE5DC 080010e3
	movne    r0, #1                   ; 020AE5E0 0100a013
	popne    {r3, r4, r5, r6, r7, pc} ; 020AE5E4 f880bd18
	tst      r0, #0x1f                ; 020AE5E8 1f0010e3
	addne    r7, r7, #1               ; 020AE5EC 01708712
	bne      .loc_020AE604            ; 020AE5F0 0300001a
	ldm      r4, {r0, r1}             ; 020AE5F4 030094e8
	bl       PartyContains            ; 020AE5F8 9bffffeb
	cmp      r0, #0                   ; 020AE5FC 000050e3
	addne    r7, r7, #1               ; 020AE600 01708712
.loc_020AE604:
	add      r5, r5, #1               ; 020AE604 015085e2
	cmp      r5, #0x28                ; 020AE608 280055e3
	blt      .loc_020AE5BC            ; 020AE60C eaffffba
	cmp      r6, #0x28                ; 020AE610 280056e3
	moveq    r0, #2                   ; 020AE614 0200a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 020AE618 f880bd08
	mov      r0, #3                   ; 020AE61C 0300a0e3
	cmp      r7, r6                   ; 020AE620 060057e1
	movne    r0, #0                   ; 020AE624 0000a013
	pop      {r3, r4, r5, r6, r7, pc} ; 020AE628 f880bde8


Sub_020AE62C::
; Contains a loop
; arm at 0x020AE62C, 0x44 bytes
; calls: SaveDigimonGet, DigimonUidValid
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AE62C 38402de9
	mov      r5, #0                   ; 020AE630 0050a0e3
.loc_020AE634:
	mov      r0, r5                   ; 020AE634 0500a0e1
	bl       SaveDigimonGet           ; 020AE638 09feffeb
	mov      r4, r0                   ; 020AE63C 0040a0e1
	bl       DigimonUidValid          ; 020AE640 10feffeb
	cmp      r0, #0                   ; 020AE644 000050e3
	beq      .loc_020AE65C            ; 020AE648 0300000a
	ldr      r0, [r4, #0x24]          ; 020AE64C 240094e5
	tst      r0, #8                   ; 020AE650 080010e3
	movne    r0, #0                   ; 020AE654 0000a013
	popne    {r3, r4, r5, pc}         ; 020AE658 3880bd18
.loc_020AE65C:
	add      r5, r5, #1               ; 020AE65C 015085e2
	cmp      r5, #0x28                ; 020AE660 280055e3
	blt      .loc_020AE634            ; 020AE664 f2ffffba
	mov      r0, #0                   ; 020AE668 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020AE66C 3880bde8


Sub_020AE670::
; Leaf function (calls nothing)
; arm at 0x020AE670, 0x24 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AE670 14209fe5
	mov      r1, r0                   ; 020AE674 0010a0e1
	ldr      r0, [r2]                 ; 020AE678 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AE67C 0cc09fe5
	mov      r2, #0                   ; 020AE680 0020a0e3
	add      r0, r0, #0x460           ; 020AE684 460e80e2
	bx       ip                       ; 020AE688 1cff2fe1
	.word    0x02159540          ; 020AE68C
	; func pointer -> DexGetField
	.word    0x020B2EE8          ; 020AE690


Sub_020AE694::
; Leaf function (calls nothing)
; arm at 0x020AE694, 0x28 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AE694 18209fe5
	mov      r3, r1                   ; 020AE698 0130a0e1
	ldr      r2, [r2]                 ; 020AE69C 002092e5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AE6A0 10c09fe5
	mov      r1, r0                   ; 020AE6A4 0010a0e1
	add      r0, r2, #0x460           ; 020AE6A8 460e82e2
	mov      r2, #0                   ; 020AE6AC 0020a0e3
	bx       ip                       ; 020AE6B0 1cff2fe1
	.word    0x02159540          ; 020AE6B4
	; func pointer -> Sub_020B30D4
	.word    0x020B30D4          ; 020AE6B8


Sub_020AE6BC::
; Leaf function (calls nothing)
; arm at 0x020AE6BC, 0x24 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AE6BC 14209fe5
	mov      r1, r0                   ; 020AE6C0 0010a0e1
	ldr      r0, [r2]                 ; 020AE6C4 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AE6C8 0cc09fe5
	mov      r2, #1                   ; 020AE6CC 0120a0e3
	add      r0, r0, #0x460           ; 020AE6D0 460e80e2
	bx       ip                       ; 020AE6D4 1cff2fe1
	.word    0x02159540          ; 020AE6D8
	; func pointer -> DexGetField
	.word    0x020B2EE8          ; 020AE6DC


Sub_020AE6E0::
; Leaf function (calls nothing)
; arm at 0x020AE6E0, 0x28 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AE6E0 18209fe5
	mov      r3, r1                   ; 020AE6E4 0130a0e1
	ldr      r2, [r2]                 ; 020AE6E8 002092e5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AE6EC 10c09fe5
	mov      r1, r0                   ; 020AE6F0 0010a0e1
	add      r0, r2, #0x460           ; 020AE6F4 460e82e2
	mov      r2, #1                   ; 020AE6F8 0120a0e3
	bx       ip                       ; 020AE6FC 1cff2fe1
	.word    0x02159540          ; 020AE700
	; func pointer -> Sub_020B30D4
	.word    0x020B30D4          ; 020AE704


DexGetScanRate::
; dex_get_scan_rate(species_id): reads the player's scan data percentage for
; that species from the dex object at save +0x460 (value field 2).  This is
; the "Scan Rate" shown in the DigiLab; 100 is enough to convert it into a
; Digimon.
; arm at 0x020AE708, 0x24 bytes
; called from 6 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AE708 14209fe5
	mov      r1, r0                   ; 020AE70C 0010a0e1
	ldr      r0, [r2]                 ; 020AE710 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AE714 0cc09fe5
	mov      r2, #2                   ; 020AE718 0220a0e3
	add      r0, r0, #0x460           ; 020AE71C 460e80e2
	bx       ip                       ; 020AE720 1cff2fe1
	.word    0x02159540          ; 020AE724
	; func pointer -> DexGetField
	.word    0x020B2EE8          ; 020AE728


Sub_020AE72C::
; Leaf function (calls nothing)
; arm at 0x020AE72C, 0x28 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AE72C 18209fe5
	mov      r3, r1                   ; 020AE730 0130a0e1
	ldr      r2, [r2]                 ; 020AE734 002092e5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AE738 10c09fe5
	mov      r1, r0                   ; 020AE73C 0010a0e1
	add      r0, r2, #0x460           ; 020AE740 460e82e2
	mov      r2, #2                   ; 020AE744 0220a0e3
	bx       ip                       ; 020AE748 1cff2fe1
	.word    0x02159540          ; 020AE74C
	; func pointer -> DexSetField
	.word    0x020B2F78          ; 020AE750


DexSetScanRate::
; dex_set_scan_rate(species_id, percent): writes the scan percentage for a
; species.  Script op 142 calls it.
; arm at 0x020AE754, 0x28 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AE754 18209fe5
	mov      r3, r1                   ; 020AE758 0130a0e1
	ldr      r2, [r2]                 ; 020AE75C 002092e5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AE760 10c09fe5
	mov      r1, r0                   ; 020AE764 0010a0e1
	add      r0, r2, #0x460           ; 020AE768 460e82e2
	mov      r2, #2                   ; 020AE76C 0220a0e3
	bx       ip                       ; 020AE770 1cff2fe1
	.word    0x02159540          ; 020AE774
	; func pointer -> Sub_020B30D4
	.word    0x020B30D4          ; 020AE778


Sub_020AE77C::
; General logic (not yet identified)
; arm at 0x020AE77C, 0x30 bytes
; calls: DexGetField
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020AE77C 08402de9
	; ptr 0x02159540
	ldr      r2, [pc, #0x20]          ; 020AE780 20209fe5
	mov      r1, r0                   ; 020AE784 0010a0e1
	ldr      r0, [r2]                 ; 020AE788 000092e5
	mov      r2, #3                   ; 020AE78C 0320a0e3
	add      r0, r0, #0x460           ; 020AE790 460e80e2
	bl       DexGetField              ; 020AE794 d31100eb
	cmp      r0, #0                   ; 020AE798 000050e3
	movne    r0, #1                   ; 020AE79C 0100a013
	moveq    r0, #0                   ; 020AE7A0 0000a003
	pop      {r3, pc}                 ; 020AE7A4 0880bde8
	.word    0x02159540          ; 020AE7A8


Sub_020AE7AC::
; General logic (not yet identified)
; arm at 0x020AE7AC, 0x4C bytes
; calls: DexSetField, Sub_020AE670, Sub_020AE694
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AE7AC 38402de9
	; ptr 0x02159540
	ldr      r1, [pc, #0x3c]          ; 020AE7B0 3c109fe5
	mov      r5, r0                   ; 020AE7B4 0050a0e1
	ldr      r0, [r1]                 ; 020AE7B8 000091e5
	mov      r4, #1                   ; 020AE7BC 0140a0e3
	mov      r1, r5                   ; 020AE7C0 0510a0e1
	mov      r3, r4                   ; 020AE7C4 0430a0e1
	add      r0, r0, #0x460           ; 020AE7C8 460e80e2
	mov      r2, #3                   ; 020AE7CC 0320a0e3
	bl       DexSetField              ; 020AE7D0 e81100eb
	mov      r0, r5                   ; 020AE7D4 0500a0e1
	bl       Sub_020AE670             ; 020AE7D8 a4ffffeb
	cmp      r0, #0                   ; 020AE7DC 000050e3
	popne    {r3, r4, r5, pc}         ; 020AE7E0 3880bd18
	mov      r0, r5                   ; 020AE7E4 0500a0e1
	mov      r1, r4                   ; 020AE7E8 0410a0e1
	bl       Sub_020AE694             ; 020AE7EC a8ffffeb
	pop      {r3, r4, r5, pc}         ; 020AE7F0 3880bde8
	.word    0x02159540          ; 020AE7F4


Sub_020AE7F8::
; Leaf function (calls nothing)
; arm at 0x020AE7F8, 0x24 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AE7F8 14209fe5
	mov      r1, r0                   ; 020AE7FC 0010a0e1
	ldr      r0, [r2]                 ; 020AE800 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AE804 0cc09fe5
	add      r0, r0, #0x20            ; 020AE808 200080e2
	add      r0, r0, #0x1000          ; 020AE80C 010a80e2
	bx       ip                       ; 020AE810 1cff2fe1
	.word    0x02159540          ; 020AE814
	; func pointer -> EggGalleryGet
	.word    0x020EB38C          ; 020AE818


FarmGetCount::
; Leaf function (calls nothing)
; arm at 0x020AE81C, 0x20 bytes
; called from 17 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AE81C 10009fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AE820 10c09fe5
	ldr      r0, [r0]                 ; 020AE824 000090e5
	add      r0, r0, #0x1d0           ; 020AE828 1d0e80e2
	add      r0, r0, #0x1000          ; 020AE82C 010a80e2
	bx       ip                       ; 020AE830 1cff2fe1
	.word    0x02159540          ; 020AE834
	; func pointer -> Thunk_020EA814
	.word    0x020EA814          ; 020AE838


FarmCreate::
; Leaf function (calls nothing)
; arm at 0x020AE83C, 0x20 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AE83C 10009fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AE840 10c09fe5
	ldr      r0, [r0]                 ; 020AE844 000090e5
	add      r0, r0, #0x1d0           ; 020AE848 1d0e80e2
	add      r0, r0, #0x1000          ; 020AE84C 010a80e2
	bx       ip                       ; 020AE850 1cff2fe1
	.word    0x02159540          ; 020AE854
	; func pointer -> Sub_020EA81C
	.word    0x020EA81C          ; 020AE858


Sub_020AE85C::
; General logic (not yet identified)
; arm at 0x020AE85C, 0x38 bytes
; calls: Sub_020EA8F8, MsgExpandEscapes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020AE85C 10402de9
	; ptr 0x02159540
	ldr      r2, [pc, #0x28]          ; 020AE860 28209fe5
	mov      r4, r1                   ; 020AE864 0140a0e1
	ldr      r2, [r2]                 ; 020AE868 002092e5
	mov      r1, r0                   ; 020AE86C 0010a0e1
	add      r2, r2, #0x1d0           ; 020AE870 1d2e82e2
	add      r0, r2, #0x1000          ; 020AE874 010a82e2
	bl       Sub_020EA8F8             ; 020AE878 1ef000eb
	mov      r1, r0                   ; 020AE87C 0010a0e1
	mov      r0, r4                   ; 020AE880 0400a0e1
	mov      r2, #9                   ; 020AE884 0920a0e3
	bl       MsgExpandEscapes         ; 020AE888 2cd8ffeb
	pop      {r4, pc}                 ; 020AE88C 1080bde8
	.word    0x02159540          ; 020AE890


FarmGetName::
; Leaf function (calls nothing)
; arm at 0x020AE894, 0x24 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AE894 14209fe5
	mov      r1, r0                   ; 020AE898 0010a0e1
	ldr      r0, [r2]                 ; 020AE89C 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AE8A0 0cc09fe5
	add      r0, r0, #0x1d0           ; 020AE8A4 1d0e80e2
	add      r0, r0, #0x1000          ; 020AE8A8 010a80e2
	bx       ip                       ; 020AE8AC 1cff2fe1
	.word    0x02159540          ; 020AE8B0
	; func pointer -> Sub_020EA8F8
	.word    0x020EA8F8          ; 020AE8B4


Sub_020AE8B8::
; Leaf function (calls nothing)
; arm at 0x020AE8B8, 0x24 bytes
; called from 9 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AE8B8 14209fe5
	mov      r1, r0                   ; 020AE8BC 0010a0e1
	ldr      r0, [r2]                 ; 020AE8C0 000092e5
	; ptr 0x020EAAC4
	ldr      ip, [pc, #0xc]           ; 020AE8C4 0cc09fe5
	add      r0, r0, #0x1d0           ; 020AE8C8 1d0e80e2
	add      r0, r0, #0x1000          ; 020AE8CC 010a80e2
	bx       ip                       ; 020AE8D0 1cff2fe1
	.word    0x02159540          ; 020AE8D4
	.word    0x020EAAC4          ; 020AE8D8


FarmAddDigimon::
; General logic (not yet identified)
; arm at 0x020AE8DC, 0x3C bytes
; calls: FarmSub_020EA928
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020AE8DC 08402de9
	; ptr 0x02159540
	ldr      r3, [pc, #0x2c]          ; 020AE8E0 2c309fe5
	mov      lr, r1                   ; 020AE8E4 01e0a0e1
	ldr      r3, [r3]                 ; 020AE8E8 003093e5
	mov      r1, r0                   ; 020AE8EC 0010a0e1
	add      ip, r3, #0x1d0           ; 020AE8F0 1dce83e2
	mov      r3, r2                   ; 020AE8F4 0230a0e1
	mov      r2, lr                   ; 020AE8F8 0e20a0e1
	add      r0, ip, #0x1000          ; 020AE8FC 010a8ce2
	bl       FarmSub_020EA928         ; 020AE900 08f000eb
	cmp      r0, #0                   ; 020AE904 000050e3
	movne    r0, #1                   ; 020AE908 0100a013
	moveq    r0, #0                   ; 020AE90C 0000a003
	pop      {r3, pc}                 ; 020AE910 0880bde8
	.word    0x02159540          ; 020AE914


Sub_020AE918::
; General logic (not yet identified)
; arm at 0x020AE918, 0x30 bytes
; calls: Sub_020EA994
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020AE918 08402de9
	; ptr 0x02159540
	ldr      r3, [pc, #0x20]          ; 020AE91C 20309fe5
	mov      lr, r1                   ; 020AE920 01e0a0e1
	ldr      r3, [r3]                 ; 020AE924 003093e5
	mov      r1, r0                   ; 020AE928 0010a0e1
	add      ip, r3, #0x1d0           ; 020AE92C 1dce83e2
	mov      r3, r2                   ; 020AE930 0230a0e1
	mov      r2, lr                   ; 020AE934 0e20a0e1
	add      r0, ip, #0x1000          ; 020AE938 010a8ce2
	bl       Sub_020EA994             ; 020AE93C 14f000eb
	pop      {r3, pc}                 ; 020AE940 0880bde8
	.word    0x02159540          ; 020AE944


Sub_020AE948::
; Leaf function (calls nothing)
; arm at 0x020AE948, 0x28 bytes
; called from 7 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AE948 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AE94C 18c09fe5
	ldr      r3, [r2]                 ; 020AE950 003092e5
	mov      r2, r1                   ; 020AE954 0120a0e1
	add      r3, r3, #0x1d0           ; 020AE958 1d3e83e2
	mov      r1, r0                   ; 020AE95C 0010a0e1
	add      r0, r3, #0x1000          ; 020AE960 010a83e2
	bx       ip                       ; 020AE964 1cff2fe1
	.word    0x02159540          ; 020AE968
	; func pointer -> Sub_020EAA5C
	.word    0x020EAA5C          ; 020AE96C


Thunk_020AE970::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AE970, 0xC bytes
; called from 2 known site(s)
	.arm
	; ptr 0x020EAAA8
	ldr      ip, [pc]                 ; 020AE970 00c09fe5
	bx       ip                       ; 020AE974 1cff2fe1
	.word    0x020EAAA8          ; 020AE978


Sub_020AE97C::
; Contains a loop
; arm at 0x020AE97C, 0x3C bytes
; calls: Sub_020AE948
; called from 6 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020AE97C 70402de9
	mov      r5, #0                   ; 020AE980 0050a0e3
	mov      r6, r0                   ; 020AE984 0060a0e1
	mov      r4, r5                   ; 020AE988 0540a0e1
.loc_020AE98C:
	mov      r0, r6                   ; 020AE98C 0600a0e1
	mov      r1, r4                   ; 020AE990 0410a0e1
	bl       Sub_020AE948             ; 020AE994 ebffffeb
	cmp      r1, #0                   ; 020AE998 000051e3
	cmpeq    r0, #0                   ; 020AE99C 00005003
	add      r4, r4, #1               ; 020AE9A0 014084e2
	addne    r5, r5, #1               ; 020AE9A4 01508512
	cmp      r4, #8                   ; 020AE9A8 080054e3
	blt      .loc_020AE98C            ; 020AE9AC f6ffffba
	mov      r0, r5                   ; 020AE9B0 0500a0e1
	pop      {r4, r5, r6, pc}         ; 020AE9B4 7080bde8


ScriptSub_020AE9B8::
; Contains a loop
; arm at 0x020AE9B8, 0x88 bytes
; calls: Sub_020AE948
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020AE9B8 f8432de9
	; ptr 0x02159540
	ldr      r8, [pc, #0x78]          ; 020AE9BC 78809fe5
	mov      r7, r0                   ; 020AE9C0 0070a0e1
	ldr      r0, [r8]                 ; 020AE9C4 000098e5
	mov      r6, r1                   ; 020AE9C8 0160a0e1
	add      r0, r0, #0x1000          ; 020AE9CC 010a80e2
	ldr      r0, [r0, #0x1d0]         ; 020AE9D0 d00190e5
	mov      r5, #0                   ; 020AE9D4 0050a0e3
	cmp      r0, #0                   ; 020AE9D8 000050e3
	ble      .loc_020AEA34            ; 020AE9DC 140000da
	mov      r4, r5                   ; 020AE9E0 0540a0e1
.loc_020AE9E4:
	mov      sb, r4                   ; 020AE9E4 0490a0e1
.loc_020AE9E8:
	mov      r0, r5                   ; 020AE9E8 0500a0e1
	mov      r1, sb                   ; 020AE9EC 0910a0e1
	bl       Sub_020AE948             ; 020AE9F0 d4ffffeb
	cmp      r1, #0                   ; 020AE9F4 000051e3
	cmpeq    r0, #0                   ; 020AE9F8 00005003
	beq      .loc_020AEA1C            ; 020AE9FC 0600000a
	cmp      r1, r6                   ; 020AEA00 060051e1
	cmpeq    r0, r7                   ; 020AEA04 07005001
	moveq    r0, r5                   ; 020AEA08 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020AEA0C f883bd08
	add      sb, sb, #1               ; 020AEA10 019089e2
	cmp      sb, #8                   ; 020AEA14 080059e3
	blt      .loc_020AE9E8            ; 020AEA18 f2ffffba
.loc_020AEA1C:
	ldr      r0, [r8]                 ; 020AEA1C 000098e5
	add      r5, r5, #1               ; 020AEA20 015085e2
	add      r0, r0, #0x1000          ; 020AEA24 010a80e2
	ldr      r0, [r0, #0x1d0]         ; 020AEA28 d00190e5
	cmp      r5, r0                   ; 020AEA2C 000055e1
	blt      .loc_020AE9E4            ; 020AEA30 ebffffba
.loc_020AEA34:
	mvn      r0, #0                   ; 020AEA34 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020AEA38 f883bde8
	.word    0x02159540          ; 020AEA3C


Sub_020AEA40::
; Contains a loop
; arm at 0x020AEA40, 0xB0 bytes
; calls: Sub_020AE948, DigimonFindByUid
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020AEA40 f84f2de9
	; ptr 0x02159540
	ldr      r4, [pc, #0xa0]          ; 020AEA44 a0409fe5
	mov      sl, r0                   ; 020AEA48 00a0a0e1
	ldr      r0, [r4]                 ; 020AEA4C 000094e5
	mov      sb, r1                   ; 020AEA50 0190a0e1
	add      r0, r0, #0x1000          ; 020AEA54 010a80e2
	ldr      r0, [r0, #0x1d0]         ; 020AEA58 d00190e5
	mov      r7, #0                   ; 020AEA5C 0070a0e3
	cmp      r0, #0                   ; 020AEA60 000050e3
	ble      .loc_020AEAE0            ; 020AEA64 1d0000da
	mov      fp, r7                   ; 020AEA68 07b0a0e1
.loc_020AEA6C:
	mov      r6, fp                   ; 020AEA6C 0b60a0e1
.loc_020AEA70:
	mov      r0, r7                   ; 020AEA70 0700a0e1
	mov      r1, r6                   ; 020AEA74 0610a0e1
	bl       Sub_020AE948             ; 020AEA78 b2ffffeb
	mov      r8, r1                   ; 020AEA7C 0180a0e1
	mov      r5, r0                   ; 020AEA80 0050a0e1
	cmp      r8, #0                   ; 020AEA84 000058e3
	cmpeq    r5, #0                   ; 020AEA88 00005503
	beq      .loc_020AEAC8            ; 020AEA8C 0d00000a
	bl       DigimonFindByUid         ; 020AEA90 05fdffeb
	ldrsh    r1, [r0, #0xc]           ; 020AEA94 fc10d0e1
	cmp      r1, sl                   ; 020AEA98 0a0051e1
	ldrsbeq  r1, [r0, #0x20]          ; 020AEA9C d012d001
	cmpeq    r1, sb                   ; 020AEAA0 09005101
	bne      .loc_020AEABC            ; 020AEAA4 0400001a
	ldr      r0, [r0, #0x24]          ; 020AEAA8 240090e5
	tst      r0, #0x1d                ; 020AEAAC 1d0010e3
	moveq    r0, r5                   ; 020AEAB0 0500a001
	moveq    r1, r8                   ; 020AEAB4 0810a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020AEAB8 f88fbd08
.loc_020AEABC:
	add      r6, r6, #1               ; 020AEABC 016086e2
	cmp      r6, #8                   ; 020AEAC0 080056e3
	blt      .loc_020AEA70            ; 020AEAC4 e9ffffba
.loc_020AEAC8:
	ldr      r0, [r4]                 ; 020AEAC8 000094e5
	add      r7, r7, #1               ; 020AEACC 017087e2
	add      r0, r0, #0x1000          ; 020AEAD0 010a80e2
	ldr      r0, [r0, #0x1d0]         ; 020AEAD4 d00190e5
	cmp      r7, r0                   ; 020AEAD8 000057e1
	blt      .loc_020AEA6C            ; 020AEADC e2ffffba
.loc_020AEAE0:
	mov      r0, #0                   ; 020AEAE0 0000a0e3
	mov      r1, r0                   ; 020AEAE4 0010a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020AEAE8 f88fbde8
	.word    0x02159540          ; 020AEAEC


ScriptSub_020AEAF0::
; General logic (not yet identified)
; arm at 0x020AEAF0, 0x1C bytes
; calls: DigimonFindByUid
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020AEAF0 10402de9
	mov      r4, r2                   ; 020AEAF4 0240a0e1
	bl       DigimonFindByUid         ; 020AEAF8 ebfcffeb
	ldrh     r1, [r0, #0x6c]          ; 020AEAFC bc16d0e1
	orr      r1, r1, r4               ; 020AEB00 041081e1
	strh     r1, [r0, #0x6c]          ; 020AEB04 bc16c0e1
	pop      {r4, pc}                 ; 020AEB08 1080bde8


Sub_020AEB0C::
; General logic (not yet identified)
; arm at 0x020AEB0C, 0x24 bytes
; calls: DigimonFindByUid
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020AEB0C 10402de9
	mov      r4, r2                   ; 020AEB10 0240a0e1
	bl       DigimonFindByUid         ; 020AEB14 e4fcffeb
	mvn      r1, r4                   ; 020AEB18 0410e0e1
	ldrh     r2, [r0, #0x6c]          ; 020AEB1C bc26d0e1
	lsl      r1, r1, #0x10            ; 020AEB20 0118a0e1
	and      r1, r2, r1, lsr #16      ; 020AEB24 211802e0
	strh     r1, [r0, #0x6c]          ; 020AEB28 bc16c0e1
	pop      {r4, pc}                 ; 020AEB2C 1080bde8


ScriptSub_020AEB30::
; General logic (not yet identified)
; arm at 0x020AEB30, 0x18 bytes
; calls: DigimonFindByUid
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020AEB30 10402de9
	mov      r4, r2                   ; 020AEB34 0240a0e1
	bl       DigimonFindByUid         ; 020AEB38 dbfcffeb
	ldrh     r0, [r0, #0x6c]          ; 020AEB3C bc06d0e1
	and      r0, r0, r4               ; 020AEB40 040000e0
	pop      {r4, pc}                 ; 020AEB44 1080bde8


ScriptSub_020AEB48::
; Leaf function (calls nothing)
; arm at 0x020AEB48, 0x28 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AEB48 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AEB4C 18c09fe5
	ldr      r3, [r2]                 ; 020AEB50 003092e5
	mov      r2, r1                   ; 020AEB54 0120a0e1
	add      r3, r3, #0x1d0           ; 020AEB58 1d3e83e2
	mov      r1, r0                   ; 020AEB5C 0010a0e1
	add      r0, r3, #0x1000          ; 020AEB60 010a83e2
	bx       ip                       ; 020AEB64 1cff2fe1
	.word    0x02159540          ; 020AEB68
	; func pointer -> Sub_020EAADC
	.word    0x020EAADC          ; 020AEB6C


Sub_020AEB70::
; Leaf function (calls nothing)
; arm at 0x020AEB70, 0x24 bytes
; called from 7 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AEB70 14209fe5
	mov      r1, r0                   ; 020AEB74 0010a0e1
	ldr      r0, [r2]                 ; 020AEB78 000092e5
	; ptr 0x020EAB18
	ldr      ip, [pc, #0xc]           ; 020AEB7C 0cc09fe5
	add      r0, r0, #0x1d0           ; 020AEB80 1d0e80e2
	add      r0, r0, #0x1000          ; 020AEB84 010a80e2
	bx       ip                       ; 020AEB88 1cff2fe1
	.word    0x02159540          ; 020AEB8C
	.word    0x020EAB18          ; 020AEB90


Sub_020AEB94::
; Leaf function (calls nothing)
; arm at 0x020AEB94, 0x28 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AEB94 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AEB98 18c09fe5
	ldr      r3, [r2]                 ; 020AEB9C 003092e5
	mov      r2, r1                   ; 020AEBA0 0120a0e1
	add      r3, r3, #0x1d0           ; 020AEBA4 1d3e83e2
	mov      r1, r0                   ; 020AEBA8 0010a0e1
	add      r0, r3, #0x1000          ; 020AEBAC 010a83e2
	bx       ip                       ; 020AEBB0 1cff2fe1
	.word    0x02159540          ; 020AEBB4
	; func pointer -> Sub_020EAB44
	.word    0x020EAB44          ; 020AEBB8


ScriptSub_020AEBBC::
; Leaf function (calls nothing)
; arm at 0x020AEBBC, 0x28 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AEBBC 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AEBC0 18c09fe5
	ldr      r3, [r2]                 ; 020AEBC4 003092e5
	mov      r2, r1                   ; 020AEBC8 0120a0e1
	add      r3, r3, #0x1d0           ; 020AEBCC 1d3e83e2
	mov      r1, r0                   ; 020AEBD0 0010a0e1
	add      r0, r3, #0x1000          ; 020AEBD4 010a83e2
	bx       ip                       ; 020AEBD8 1cff2fe1
	.word    0x02159540          ; 020AEBDC
	; func pointer -> Sub_020EAB58
	.word    0x020EAB58          ; 020AEBE0


Sub_020AEBE4::
; Leaf function (calls nothing)
; arm at 0x020AEBE4, 0x24 bytes
; called from 6 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AEBE4 14209fe5
	mov      r1, r0                   ; 020AEBE8 0010a0e1
	ldr      r0, [r2]                 ; 020AEBEC 000092e5
	; ptr 0x020EAB94
	ldr      ip, [pc, #0xc]           ; 020AEBF0 0cc09fe5
	add      r0, r0, #0x1d0           ; 020AEBF4 1d0e80e2
	add      r0, r0, #0x1000          ; 020AEBF8 010a80e2
	bx       ip                       ; 020AEBFC 1cff2fe1
	.word    0x02159540          ; 020AEC00
	.word    0x020EAB94          ; 020AEC04


Sub_020AEC08::
; Leaf function (calls nothing)
; arm at 0x020AEC08, 0x28 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AEC08 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AEC0C 18c09fe5
	ldr      r3, [r2]                 ; 020AEC10 003092e5
	mov      r2, r1                   ; 020AEC14 0120a0e1
	add      r3, r3, #0x1d0           ; 020AEC18 1d3e83e2
	mov      r1, r0                   ; 020AEC1C 0010a0e1
	add      r0, r3, #0x1000          ; 020AEC20 010a83e2
	bx       ip                       ; 020AEC24 1cff2fe1
	.word    0x02159540          ; 020AEC28
	; func pointer -> Sub_020EABC0
	.word    0x020EABC0          ; 020AEC2C


Sub_020AEC30::
; Leaf function (calls nothing)
; arm at 0x020AEC30, 0x28 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AEC30 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AEC34 18c09fe5
	ldr      r3, [r2]                 ; 020AEC38 003092e5
	mov      r2, r1                   ; 020AEC3C 0120a0e1
	add      r3, r3, #0x17c           ; 020AEC40 5f3f83e2
	mov      r1, r0                   ; 020AEC44 0010a0e1
	add      r0, r3, #0x1400          ; 020AEC48 050b83e2
	bx       ip                       ; 020AEC4C 1cff2fe1
	.word    0x02159540          ; 020AEC50
	; func pointer -> DigibankAdd
	.word    0x020EB3E0          ; 020AEC54


Sub_020AEC58::
; Leaf function (calls nothing)
; arm at 0x020AEC58, 0x28 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AEC58 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AEC5C 18c09fe5
	ldr      r3, [r2]                 ; 020AEC60 003092e5
	mov      r2, r1                   ; 020AEC64 0120a0e1
	add      r3, r3, #0x17c           ; 020AEC68 5f3f83e2
	mov      r1, r0                   ; 020AEC6C 0010a0e1
	add      r0, r3, #0x1400          ; 020AEC70 050b83e2
	bx       ip                       ; 020AEC74 1cff2fe1
	.word    0x02159540          ; 020AEC78
	; func pointer -> DigibankRemove
	.word    0x020EB41C          ; 020AEC7C


Sub_020AEC80::
; Leaf function (calls nothing)
; arm at 0x020AEC80, 0x24 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AEC80 14209fe5
	mov      r1, r0                   ; 020AEC84 0010a0e1
	ldr      r0, [r2]                 ; 020AEC88 000092e5
	; ptr 0x020EB460
	ldr      ip, [pc, #0xc]           ; 020AEC8C 0cc09fe5
	add      r0, r0, #0x17c           ; 020AEC90 5f0f80e2
	add      r0, r0, #0x1400          ; 020AEC94 050b80e2
	bx       ip                       ; 020AEC98 1cff2fe1
	.word    0x02159540          ; 020AEC9C
	.word    0x020EB460          ; 020AECA0


Sub_020AECA4::
; Leaf function (calls nothing)
; arm at 0x020AECA4, 0x20 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AECA4 10009fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AECA8 10c09fe5
	ldr      r0, [r0]                 ; 020AECAC 000090e5
	add      r0, r0, #0x1d0           ; 020AECB0 1d0e80e2
	add      r0, r0, #0x1000          ; 020AECB4 010a80e2
	bx       ip                       ; 020AECB8 1cff2fe1
	.word    0x02159540          ; 020AECBC
	; func pointer -> NewSub_020EABD4
	.word    0x020EABD4          ; 020AECC0


Sub_020AECC4::
; General logic (not yet identified)
; arm at 0x020AECC4, 0x40 bytes
; calls: Sub_020EAC08
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020AECC4 08402de9
	sub      sp, sp, #8               ; 020AECC8 08d04de2
	str      r3, [sp]                 ; 020AECCC 00308de5
	ldr      ip, [sp, #0x10]          ; 020AECD0 10c09de5
	; ptr 0x02159540
	ldr      r3, [pc, #0x24]          ; 020AECD4 24309fe5
	str      ip, [sp, #4]             ; 020AECD8 04c08de5
	ldr      ip, [r3]                 ; 020AECDC 00c093e5
	mov      r3, r2                   ; 020AECE0 0230a0e1
	mov      r2, r1                   ; 020AECE4 0120a0e1
	add      ip, ip, #0x1d0           ; 020AECE8 1dce8ce2
	mov      r1, r0                   ; 020AECEC 0010a0e1
	add      r0, ip, #0x1000          ; 020AECF0 010a8ce2
	bl       Sub_020EAC08             ; 020AECF4 c3ef00eb
	add      sp, sp, #8               ; 020AECF8 08d08de2
	pop      {r3, pc}                 ; 020AECFC 0880bde8
	.word    0x02159540          ; 020AED00


Sub_020AED04::
; Leaf function (calls nothing)
; arm at 0x020AED04, 0x24 bytes
; called from 5 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AED04 14209fe5
	mov      r1, r0                   ; 020AED08 0010a0e1
	ldr      r0, [r2]                 ; 020AED0C 000092e5
	; ptr 0x020EAC8C
	ldr      ip, [pc, #0xc]           ; 020AED10 0cc09fe5
	add      r0, r0, #0x1d0           ; 020AED14 1d0e80e2
	add      r0, r0, #0x1000          ; 020AED18 010a80e2
	bx       ip                       ; 020AED1C 1cff2fe1
	.word    0x02159540          ; 020AED20
	.word    0x020EAC8C          ; 020AED24


Sub_020AED28::
; Leaf function (calls nothing)
; arm at 0x020AED28, 0x28 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AED28 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AED2C 18c09fe5
	ldr      r3, [r2]                 ; 020AED30 003092e5
	mov      r2, r1                   ; 020AED34 0120a0e1
	add      r3, r3, #0x1d0           ; 020AED38 1d3e83e2
	mov      r1, r0                   ; 020AED3C 0010a0e1
	add      r0, r3, #0x1000          ; 020AED40 010a83e2
	bx       ip                       ; 020AED44 1cff2fe1
	.word    0x02159540          ; 020AED48
	; func pointer -> Sub_020EACA4
	.word    0x020EACA4          ; 020AED4C


Sub_020AED50::
; Leaf function (calls nothing)
; arm at 0x020AED50, 0x28 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AED50 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AED54 18c09fe5
	ldr      r3, [r2]                 ; 020AED58 003092e5
	mov      r2, r1                   ; 020AED5C 0120a0e1
	add      r3, r3, #0x1d0           ; 020AED60 1d3e83e2
	mov      r1, r0                   ; 020AED64 0010a0e1
	add      r0, r3, #0x1000          ; 020AED68 010a83e2
	bx       ip                       ; 020AED6C 1cff2fe1
	.word    0x02159540          ; 020AED70
	; func pointer -> Memcpy_020EAD60
	.word    0x020EAD60          ; 020AED74


Sub_020AED78::
; Leaf function (calls nothing)
; arm at 0x020AED78, 0x24 bytes
; called from 4 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AED78 14209fe5
	mov      r1, r0                   ; 020AED7C 0010a0e1
	ldr      r0, [r2]                 ; 020AED80 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AED84 0cc09fe5
	add      r0, r0, #0x1d0           ; 020AED88 1d0e80e2
	add      r0, r0, #0x1000          ; 020AED8C 010a80e2
	bx       ip                       ; 020AED90 1cff2fe1
	.word    0x02159540          ; 020AED94
	; func pointer -> Memcpy_020EAE80
	.word    0x020EAE80          ; 020AED98


Thunk_020AED9C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AED9C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020AED9C 00c09fe5
	bx       ip                       ; 020AEDA0 1cff2fe1
	; func pointer -> Memcpy_020EAEBC
	.word    0x020EAEBC          ; 020AEDA4


Sub_020AEDA8::
; Leaf function (calls nothing)
; arm at 0x020AEDA8, 0x24 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x14]          ; 020AEDA8 14209fe5
	mov      r1, r0                   ; 020AEDAC 0010a0e1
	ldr      r0, [r2]                 ; 020AEDB0 000092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AEDB4 0cc09fe5
	add      r0, r0, #0x1d0           ; 020AEDB8 1d0e80e2
	add      r0, r0, #0x1000          ; 020AEDBC 010a80e2
	bx       ip                       ; 020AEDC0 1cff2fe1
	.word    0x02159540          ; 020AEDC4
	; func pointer -> Memcpy_020EAEF4
	.word    0x020EAEF4          ; 020AEDC8


Thunk_020AEDCC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AEDCC, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020AEDCC 00c09fe5
	bx       ip                       ; 020AEDD0 1cff2fe1
	; func pointer -> Sub_020EAF50
	.word    0x020EAF50          ; 020AEDD4


Sub_020AEDD8::
; Leaf function (calls nothing)
; arm at 0x020AEDD8, 0x28 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AEDD8 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AEDDC 18c09fe5
	ldr      r3, [r2]                 ; 020AEDE0 003092e5
	mov      r2, r1                   ; 020AEDE4 0120a0e1
	add      r3, r3, #0x1d0           ; 020AEDE8 1d3e83e2
	mov      r1, r0                   ; 020AEDEC 0010a0e1
	add      r0, r3, #0x1000          ; 020AEDF0 010a83e2
	bx       ip                       ; 020AEDF4 1cff2fe1
	.word    0x02159540          ; 020AEDF8
	; func pointer -> Sub_020EAF94
	.word    0x020EAF94          ; 020AEDFC


Sub_020AEE00::
; General logic (not yet identified)
; arm at 0x020AEE00, 0x78 bytes
; calls: Memcpy_020EB114, DigimonFindByUid, Sub_020EAFAC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AEE00 38402de9
	; ptr 0x02159540
	ldr      r2, [pc, #0x68]          ; 020AEE04 68209fe5
	mov      r4, r1                   ; 020AEE08 0140a0e1
	ldr      r1, [r2]                 ; 020AEE0C 001092e5
	mov      r5, r0                   ; 020AEE10 0050a0e1
	add      r0, r1, #0x1d0           ; 020AEE14 1d0e81e2
	mov      r1, r5                   ; 020AEE18 0510a0e1
	mov      r2, r4                   ; 020AEE1C 0420a0e1
	add      r0, r0, #0x1000          ; 020AEE20 010a80e2
	bl       Memcpy_020EB114          ; 020AEE24 baf000eb
	cmp      r0, #0                   ; 020AEE28 000050e3
	beq      .loc_020AEE54            ; 020AEE2C 0800000a
	ldr      r1, [r0, #8]             ; 020AEE30 081090e5
	ldr      r0, [r0, #4]             ; 020AEE34 040090e5
	cmp      r1, #0                   ; 020AEE38 000051e3
	cmpeq    r0, #0                   ; 020AEE3C 00005003
	beq      .loc_020AEE54            ; 020AEE40 0300000a
	bl       DigimonFindByUid         ; 020AEE44 18fcffeb
	ldr      r1, [r0, #0x24]          ; 020AEE48 241090e5
	bic      r1, r1, #0x10            ; 020AEE4C 1010c1e3
	str      r1, [r0, #0x24]          ; 020AEE50 241080e5
.loc_020AEE54:
	; ptr 0x02159540
	ldr      r0, [pc, #0x18]          ; 020AEE54 18009fe5
	mov      r1, r5                   ; 020AEE58 0510a0e1
	ldr      r0, [r0]                 ; 020AEE5C 000090e5
	mov      r2, r4                   ; 020AEE60 0420a0e1
	add      r0, r0, #0x1d0           ; 020AEE64 1d0e80e2
	add      r0, r0, #0x1000          ; 020AEE68 010a80e2
	bl       Sub_020EAFAC             ; 020AEE6C 4ef000eb
	pop      {r3, r4, r5, pc}         ; 020AEE70 3880bde8
	.word    0x02159540          ; 020AEE74


Sub_020AEE78::
; General logic (not yet identified)
; arm at 0x020AEE78, 0x78 bytes
; calls: Sub_020EB160, DigimonFindByUid, Memcpy_020EB04C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020AEE78 38402de9
	; ptr 0x02159540
	ldr      r2, [pc, #0x68]          ; 020AEE7C 68209fe5
	mov      r4, r1                   ; 020AEE80 0140a0e1
	ldr      r1, [r2]                 ; 020AEE84 001092e5
	mov      r5, r0                   ; 020AEE88 0050a0e1
	add      r0, r1, #0x1d0           ; 020AEE8C 1d0e81e2
	mov      r1, r5                   ; 020AEE90 0510a0e1
	mov      r2, r4                   ; 020AEE94 0420a0e1
	add      r0, r0, #0x1000          ; 020AEE98 010a80e2
	bl       Sub_020EB160             ; 020AEE9C aff000eb
	cmp      r0, #0                   ; 020AEEA0 000050e3
	beq      .loc_020AEECC            ; 020AEEA4 0800000a
	ldr      r1, [r0, #8]             ; 020AEEA8 081090e5
	ldr      r0, [r0, #4]             ; 020AEEAC 040090e5
	cmp      r1, #0                   ; 020AEEB0 000051e3
	cmpeq    r0, #0                   ; 020AEEB4 00005003
	beq      .loc_020AEECC            ; 020AEEB8 0300000a
	bl       DigimonFindByUid         ; 020AEEBC fafbffeb
	ldr      r1, [r0, #0x24]          ; 020AEEC0 241090e5
	bic      r1, r1, #0x10            ; 020AEEC4 1010c1e3
	str      r1, [r0, #0x24]          ; 020AEEC8 241080e5
.loc_020AEECC:
	; ptr 0x02159540
	ldr      r0, [pc, #0x18]          ; 020AEECC 18009fe5
	mov      r1, r5                   ; 020AEED0 0510a0e1
	ldr      r0, [r0]                 ; 020AEED4 000090e5
	mov      r2, r4                   ; 020AEED8 0420a0e1
	add      r0, r0, #0x1d0           ; 020AEEDC 1d0e80e2
	add      r0, r0, #0x1000          ; 020AEEE0 010a80e2
	bl       Memcpy_020EB04C          ; 020AEEE4 58f000eb
	pop      {r3, r4, r5, pc}         ; 020AEEE8 3880bde8
	.word    0x02159540          ; 020AEEEC


Sub_020AEEF0::
; General logic (not yet identified)
; arm at 0x020AEEF0, 0x38 bytes
; calls: Sub_020EB1C0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020AEEF0 08402de9
	cmp      r2, #0                   ; 020AEEF4 000052e3
	mov      r3, #0                   ; 020AEEF8 0030a0e3
	beq      .loc_020AEF20            ; 020AEEFC 0700000a
	ldr      r3, [r2, #0x24]          ; 020AEF00 243092e5
	ldr      ip, [r2]                 ; 020AEF04 00c092e5
	orr      lr, r3, #0x10            ; 020AEF08 10e083e3
	ldr      r3, [r2, #4]             ; 020AEF0C 043092e5
	str      lr, [r2, #0x24]          ; 020AEF10 24e082e5
	mov      r2, ip                   ; 020AEF14 0c20a0e1
	bl       Sub_020EB1C0             ; 020AEF18 a8f000eb
	mov      r3, r0                   ; 020AEF1C 0030a0e1
.loc_020AEF20:
	mov      r0, r3                   ; 020AEF20 0300a0e1
	pop      {r3, pc}                 ; 020AEF24 0880bde8


Sub_020AEF28::
; Leaf function (calls nothing)
; arm at 0x020AEF28, 0x28 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AEF28 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AEF2C 18c09fe5
	ldr      r3, [r2]                 ; 020AEF30 003092e5
	mov      r2, r1                   ; 020AEF34 0120a0e1
	add      r3, r3, #0x1d0           ; 020AEF38 1d3e83e2
	mov      r1, r0                   ; 020AEF3C 0010a0e1
	add      r0, r3, #0x1000          ; 020AEF40 010a83e2
	bx       ip                       ; 020AEF44 1cff2fe1
	.word    0x02159540          ; 020AEF48
	; func pointer -> Memcpy_020EADFC
	.word    0x020EADFC          ; 020AEF4C


Sub_020AEF50::
; General logic (not yet identified)
; arm at 0x020AEF50, 0x6C bytes
; calls: Memcpy_020EB0D8, Sub_020EB224
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020AEF50 f8402de9
	mov      r7, r0                   ; 020AEF54 0070a0e1
	mov      r6, r1                   ; 020AEF58 0160a0e1
	mov      r5, r2                   ; 020AEF5C 0250a0e1
	mov      r4, #0                   ; 020AEF60 0040a0e3
	bl       Memcpy_020EB0D8          ; 020AEF64 5bf000eb
	cmp      r0, #0                   ; 020AEF68 000050e3
	beq      .loc_020AEFB4            ; 020AEF6C 1000000a
	ldr      r1, [r0, #8]             ; 020AEF70 081090e5
	ldr      ip, [r0, #4]             ; 020AEF74 04c090e5
	cmp      r1, r4                   ; 020AEF78 040051e1
	cmpeq    ip, r4                   ; 020AEF7C 04005c01
	beq      .loc_020AEFB4            ; 020AEF80 0b00000a
	ldr      r0, [r5, #4]             ; 020AEF84 040095e5
	ldr      r2, [r5]                 ; 020AEF88 002095e5
	cmp      r0, r1                   ; 020AEF8C 010050e1
	cmpeq    r2, ip                   ; 020AEF90 0c005201
	bne      .loc_020AEFB4            ; 020AEF94 0600001a
	ldr      r1, [r5, #0x24]          ; 020AEF98 241095e5
	mov      r0, r7                   ; 020AEF9C 0700a0e1
	bic      r2, r1, #0x10            ; 020AEFA0 1020c1e3
	mov      r1, r6                   ; 020AEFA4 0610a0e1
	str      r2, [r5, #0x24]          ; 020AEFA8 242085e5
	bl       Sub_020EB224             ; 020AEFAC 9cf000eb
	mov      r4, r0                   ; 020AEFB0 0040a0e1
.loc_020AEFB4:
	mov      r0, r4                   ; 020AEFB4 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020AEFB8 f880bde8


Thunk_020AEFBC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AEFBC, 0xC bytes
; called from 3 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020AEFBC 00c09fe5
	bx       ip                       ; 020AEFC0 1cff2fe1
	; func pointer -> Sub_020EB288
	.word    0x020EB288          ; 020AEFC4


Sub_020AEFC8::
; Leaf function (calls nothing)
; arm at 0x020AEFC8, 0x28 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AEFC8 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AEFCC 18c09fe5
	ldr      r3, [r2]                 ; 020AEFD0 003092e5
	mov      r2, r1                   ; 020AEFD4 0120a0e1
	add      r3, r3, #0x1d0           ; 020AEFD8 1d3e83e2
	mov      r1, r0                   ; 020AEFDC 0010a0e1
	add      r0, r3, #0x1000          ; 020AEFE0 010a83e2
	bx       ip                       ; 020AEFE4 1cff2fe1
	.word    0x02159540          ; 020AEFE8
	; func pointer -> Sub_020EB2AC
	.word    0x020EB2AC          ; 020AEFEC


Sub_020AEFF0::
; Leaf function (calls nothing)
; arm at 0x020AEFF0, 0x20 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AEFF0 10009fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AEFF4 10c09fe5
	ldr      r0, [r0]                 ; 020AEFF8 000090e5
	add      r0, r0, #0x1d0           ; 020AEFFC 1d0e80e2
	add      r0, r0, #0x1000          ; 020AF000 010a80e2
	bx       ip                       ; 020AF004 1cff2fe1
	.word    0x02159540          ; 020AF008
	; func pointer -> NewSub_020EB2D0
	.word    0x020EB2D0          ; 020AF00C


Sub_020AF010::
; Leaf function (calls nothing)
; arm at 0x020AF010, 0x20 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AF010 10009fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 020AF014 10c09fe5
	ldr      r0, [r0]                 ; 020AF018 000090e5
	add      r0, r0, #0x1d0           ; 020AF01C 1d0e80e2
	add      r0, r0, #0x1000          ; 020AF020 010a80e2
	bx       ip                       ; 020AF024 1cff2fe1
	.word    0x02159540          ; 020AF028
	; func pointer -> Sub_020EB2E8
	.word    0x020EB2E8          ; 020AF02C


Sub_020AF030::
; Leaf function (calls nothing)
; arm at 0x020AF030, 0x20 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AF030 10009fe5
	; ptr 0x020EB330
	ldr      ip, [pc, #0x10]          ; 020AF034 10c09fe5
	ldr      r0, [r0]                 ; 020AF038 000090e5
	add      r0, r0, #0x1d0           ; 020AF03C 1d0e80e2
	add      r0, r0, #0x1000          ; 020AF040 010a80e2
	bx       ip                       ; 020AF044 1cff2fe1
	.word    0x02159540          ; 020AF048
	.word    0x020EB330          ; 020AF04C


Sub_020AF050::
; Leaf function (calls nothing)
; arm at 0x020AF050, 0x20 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AF050 10009fe5
	; ptr 0x020EB34C
	ldr      ip, [pc, #0x10]          ; 020AF054 10c09fe5
	ldr      r0, [r0]                 ; 020AF058 000090e5
	add      r0, r0, #0x1d0           ; 020AF05C 1d0e80e2
	add      r0, r0, #0x1000          ; 020AF060 010a80e2
	bx       ip                       ; 020AF064 1cff2fe1
	.word    0x02159540          ; 020AF068
	.word    0x020EB34C          ; 020AF06C


Sub_020AF070::
; Leaf function (calls nothing)
; arm at 0x020AF070, 0x28 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AF070 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AF074 18c09fe5
	ldr      r3, [r2]                 ; 020AF078 003092e5
	mov      r2, r1                   ; 020AF07C 0120a0e1
	add      r3, r3, #0x1d0           ; 020AF080 1d3e83e2
	mov      r1, r0                   ; 020AF084 0010a0e1
	add      r0, r3, #0x1000          ; 020AF088 010a83e2
	bx       ip                       ; 020AF08C 1cff2fe1
	.word    0x02159540          ; 020AF090
	; func pointer -> Memcpy_020EB114
	.word    0x020EB114          ; 020AF094


UiSub_020AF098::
; Leaf function (calls nothing)
; arm at 0x020AF098, 0x28 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r2, [pc, #0x18]          ; 020AF098 18209fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 020AF09C 18c09fe5
	ldr      r3, [r2]                 ; 020AF0A0 003092e5
	mov      r2, r1                   ; 020AF0A4 0120a0e1
	add      r3, r3, #0x1d0           ; 020AF0A8 1d3e83e2
	mov      r1, r0                   ; 020AF0AC 0010a0e1
	add      r0, r3, #0x1000          ; 020AF0B0 010a83e2
	bx       ip                       ; 020AF0B4 1cff2fe1
	.word    0x02159540          ; 020AF0B8
	; func pointer -> Sub_020EB160
	.word    0x020EB160          ; 020AF0BC


Thunk_020AF0C0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AF0C0, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020AF0C0 00c09fe5
	bx       ip                       ; 020AF0C4 1cff2fe1
	; func pointer -> Memcpy_020EB178
	.word    0x020EB178          ; 020AF0C8


Sub_020AF0CC::
; Leaf function (calls nothing)
; arm at 0x020AF0CC, 0x20 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AF0CC 10009fe5
	; ptr 0x020AFDC8
	ldr      ip, [pc, #0x10]          ; 020AF0D0 10c09fe5
	ldr      r0, [r0]                 ; 020AF0D4 000090e5
	mov      r1, #2                   ; 020AF0D8 0210a0e3
	add      r0, r0, #0x3ac           ; 020AF0DC eb0f80e2
	bx       ip                       ; 020AF0E0 1cff2fe1
	.word    0x02159540          ; 020AF0E4
	.word    0x020AFDC8          ; 020AF0E8


Sub_020AF0EC::
; Leaf function (calls nothing)
; arm at 0x020AF0EC, 0x20 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AF0EC 10009fe5
	; ptr 0x020AFDC8
	ldr      ip, [pc, #0x10]          ; 020AF0F0 10c09fe5
	ldr      r0, [r0]                 ; 020AF0F4 000090e5
	mov      r1, #3                   ; 020AF0F8 0310a0e3
	add      r0, r0, #0x3ac           ; 020AF0FC eb0f80e2
	bx       ip                       ; 020AF100 1cff2fe1
	.word    0x02159540          ; 020AF104
	.word    0x020AFDC8          ; 020AF108


Sub_020AF10C::
; Leaf function (calls nothing)
; arm at 0x020AF10C, 0x20 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AF10C 10009fe5
	; ptr 0x020AFDC8
	ldr      ip, [pc, #0x10]          ; 020AF110 10c09fe5
	ldr      r0, [r0]                 ; 020AF114 000090e5
	mov      r1, #4                   ; 020AF118 0410a0e3
	add      r0, r0, #0x3ac           ; 020AF11C eb0f80e2
	bx       ip                       ; 020AF120 1cff2fe1
	.word    0x02159540          ; 020AF124
	.word    0x020AFDC8          ; 020AF128


Sub_020AF12C::
; Leaf function (calls nothing)
; arm at 0x020AF12C, 0x24 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x14]          ; 020AF12C 14009fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 020AF130 14c09fe5
	ldr      r0, [r0]                 ; 020AF134 000090e5
	mov      r1, #2                   ; 020AF138 0210a0e3
	mov      r2, #1                   ; 020AF13C 0120a0e3
	add      r0, r0, #0x3ac           ; 020AF140 eb0f80e2
	bx       ip                       ; 020AF144 1cff2fe1
	.word    0x02159540          ; 020AF148
	; func pointer -> Sub_020AFE08
	.word    0x020AFE08          ; 020AF14C


Sub_020AF150::
; Leaf function (calls nothing)
; arm at 0x020AF150, 0x24 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x14]          ; 020AF150 14009fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 020AF154 14c09fe5
	ldr      r0, [r0]                 ; 020AF158 000090e5
	mov      r1, #3                   ; 020AF15C 0310a0e3
	mov      r2, #1                   ; 020AF160 0120a0e3
	add      r0, r0, #0x3ac           ; 020AF164 eb0f80e2
	bx       ip                       ; 020AF168 1cff2fe1
	.word    0x02159540          ; 020AF16C
	; func pointer -> Sub_020AFE08
	.word    0x020AFE08          ; 020AF170


Sub_020AF174::
; Leaf function (calls nothing)
; arm at 0x020AF174, 0x24 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x14]          ; 020AF174 14009fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 020AF178 14c09fe5
	ldr      r0, [r0]                 ; 020AF17C 000090e5
	mov      r1, #4                   ; 020AF180 0410a0e3
	mov      r2, #1                   ; 020AF184 0120a0e3
	add      r0, r0, #0x3ac           ; 020AF188 eb0f80e2
	bx       ip                       ; 020AF18C 1cff2fe1
	.word    0x02159540          ; 020AF190
	; func pointer -> Sub_020AFE08
	.word    0x020AFE08          ; 020AF194


ScriptSub_020AF198::
; Leaf function (calls nothing)
; arm at 0x020AF198, 0x24 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x14]          ; 020AF198 14009fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 020AF19C 14c09fe5
	ldr      r0, [r0]                 ; 020AF1A0 000090e5
	mov      r1, #0                   ; 020AF1A4 0010a0e3
	mov      r2, #1                   ; 020AF1A8 0120a0e3
	add      r0, r0, #0x3ac           ; 020AF1AC eb0f80e2
	bx       ip                       ; 020AF1B0 1cff2fe1
	.word    0x02159540          ; 020AF1B4
	; func pointer -> Sub_020AFEC8
	.word    0x020AFEC8          ; 020AF1B8


Sub_020AF1BC::
; Leaf function (calls nothing)
; arm at 0x020AF1BC, 0x24 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x14]          ; 020AF1BC 14009fe5
	mov      r1, #1                   ; 020AF1C0 0110a0e3
	ldr      r0, [r0]                 ; 020AF1C4 000090e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020AF1C8 0cc09fe5
	mov      r2, r1                   ; 020AF1CC 0120a0e1
	add      r0, r0, #0x3ac           ; 020AF1D0 eb0f80e2
	bx       ip                       ; 020AF1D4 1cff2fe1
	.word    0x02159540          ; 020AF1D8
	; func pointer -> Sub_020AFEC8
	.word    0x020AFEC8          ; 020AF1DC


Sub_020AF1E0::
; Leaf function (calls nothing)
; arm at 0x020AF1E0, 0x24 bytes
; called from 0 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x14]          ; 020AF1E0 14009fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 020AF1E4 14c09fe5
	ldr      r0, [r0]                 ; 020AF1E8 000090e5
	mov      r1, #2                   ; 020AF1EC 0210a0e3
	mov      r2, #1                   ; 020AF1F0 0120a0e3
	add      r0, r0, #0x3ac           ; 020AF1F4 eb0f80e2
	bx       ip                       ; 020AF1F8 1cff2fe1
	.word    0x02159540          ; 020AF1FC
	; func pointer -> Sub_020AFEC8
	.word    0x020AFEC8          ; 020AF200


MenuSub_020AF204::
; Uses multiply instructions
; arm at 0x020AF204, 0x58 bytes
; calls: DexCount, MathSdivSoft
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020AF204 10402de9
	sub      sp, sp, #8               ; 020AF208 08d04de2
	; ptr 0x02159540
	ldr      r0, [pc, #0x44]          ; 020AF20C 44009fe5
	add      r1, sp, #4               ; 020AF210 04108de2
	ldr      r0, [r0]                 ; 020AF214 000090e5
	add      r2, sp, #0               ; 020AF218 00208de2
	add      r0, r0, #0x460           ; 020AF21C 460e80e2
	bl       DexCount                 ; 020AF220 0e1000eb
	ldr      r4, [sp, #4]             ; 020AF224 04409de5
	mov      r0, #0x64                ; 020AF228 6400a0e3
	mul      r0, r4, r0               ; 020AF22C 940000e0
	ldr      r1, [sp]                 ; 020AF230 00109de5
	bl       MathSdivSoft             ; 020AF234 4bd3fdeb
	cmp      r4, #0                   ; 020AF238 000054e3
	ble      .loc_020AF248            ; 020AF23C 010000da
	cmp      r0, #0                   ; 020AF240 000050e3
	moveq    r0, #1                   ; 020AF244 0100a003
.loc_020AF248:
	lsl      r0, r0, #0x10            ; 020AF248 0008a0e1
	lsr      r0, r0, #0x10            ; 020AF24C 2008a0e1
	add      sp, sp, #8               ; 020AF250 08d08de2
	pop      {r4, pc}                 ; 020AF254 1080bde8
	.word    0x02159540          ; 020AF258


MenuSub_020AF25C::
; General logic (not yet identified)
; arm at 0x020AF25C, 0x14 bytes
; calls: MenuSub_020D624C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020AF25C 08402de9
	bl       MenuSub_020D624C         ; 020AF260 f99b00eb
	lsl      r0, r0, #0x10            ; 020AF264 0008a0e1
	lsr      r0, r0, #0x10            ; 020AF268 2008a0e1
	pop      {r3, pc}                 ; 020AF26C 0880bde8


MenuSub_020AF270::
; Uses multiply instructions
; Contains a loop
; arm at 0x020AF270, 0x6C bytes
; calls: InventoryItemIsNew
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020AF270 70402de9
	ldr      r6, [pc, #0x58]          ; 020AF274 58609fe5
	mov      r4, #0                   ; 020AF278 0040a0e3
	add      r5, r6, #0xfc            ; 020AF27C fc5086e2
.loc_020AF280:
	mov      r0, r6                   ; 020AF280 0600a0e1
	bl       InventoryItemIsNew       ; 020AF284 c6f8ffeb
	cmp      r0, #0                   ; 020AF288 000050e3
	add      r6, r6, #1               ; 020AF28C 016086e2
	addne    r4, r4, #1               ; 020AF290 01408412
	cmp      r6, r5                   ; 020AF294 050056e1
	ble      .loc_020AF280            ; 020AF298 f8ffffda
	mov      r0, #0x64                ; 020AF29C 6400a0e3
	mul      r3, r4, r0               ; 020AF2A0 940003e0
	ldr      r2, [pc, #0x2c]          ; 020AF2A4 2c209fe5
	lsr      r0, r3, #0x1f            ; 020AF2A8 a30fa0e1
	smull    r1, r5, r2, r3           ; 020AF2AC 9213c5e0
	add      r5, r3, r5               ; 020AF2B0 055083e0
	cmp      r4, #0                   ; 020AF2B4 000054e3
	add      r5, r0, r5, asr #7       ; 020AF2B8 c55380e0
	ble      .loc_020AF2C8            ; 020AF2BC 010000da
	cmp      r5, #0                   ; 020AF2C0 000055e3
	moveq    r5, #1                   ; 020AF2C4 0150a003
.loc_020AF2C8:
	lsl      r0, r5, #0x10            ; 020AF2C8 0508a0e1
	lsr      r0, r0, #0x10            ; 020AF2CC 2008a0e1
	pop      {r4, r5, r6, pc}         ; 020AF2D0 7080bde8
	.word    0x0000011E          ; 020AF2D4
	.word    0x81848DA9          ; 020AF2D8


MenuSub_020AF2DC::
; General logic (not yet identified)
; arm at 0x020AF2DC, 0x2C bytes
; calls: MenuSub_020B19DC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020AF2DC 08402de9
	; ptr 0x02159540
	ldr      r0, [pc, #0x1c]          ; 020AF2E0 1c009fe5
	mvn      r1, #0                   ; 020AF2E4 0010e0e3
	ldr      r0, [r0]                 ; 020AF2E8 000090e5
	add      r0, r0, #0xaf0           ; 020AF2EC af0e80e2
	add      r0, r0, #0x2000          ; 020AF2F0 020a80e2
	bl       MenuSub_020B19DC         ; 020AF2F4 b80900eb
	lsl      r0, r0, #0x10            ; 020AF2F8 0008a0e1
	lsr      r0, r0, #0x10            ; 020AF2FC 2008a0e1
	pop      {r3, pc}                 ; 020AF300 0880bde8
	.word    0x02159540          ; 020AF304


MenuSub_020AF308::
; Leaf function (calls nothing)
; arm at 0x020AF308, 0x20 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AF308 10009fe5
	; ptr 0x020AFEA0
	ldr      ip, [pc, #0x10]          ; 020AF30C 10c09fe5
	ldr      r0, [r0]                 ; 020AF310 000090e5
	mov      r1, #0                   ; 020AF314 0010a0e3
	add      r0, r0, #0x3ac           ; 020AF318 eb0f80e2
	bx       ip                       ; 020AF31C 1cff2fe1
	.word    0x02159540          ; 020AF320
	.word    0x020AFEA0          ; 020AF324


MenuSub_020AF328::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AF328, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020AF328 00c09fe5
	bx       ip                       ; 020AF32C 1cff2fe1
	; func pointer -> Sub_020AF10C
	.word    0x020AF10C          ; 020AF330


MenuSub_020AF334::
; Leaf function (calls nothing)
; arm at 0x020AF334, 0x20 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AF334 10009fe5
	; ptr 0x020AFEA0
	ldr      ip, [pc, #0x10]          ; 020AF338 10c09fe5
	ldr      r0, [r0]                 ; 020AF33C 000090e5
	mov      r1, #1                   ; 020AF340 0110a0e3
	add      r0, r0, #0x3ac           ; 020AF344 eb0f80e2
	bx       ip                       ; 020AF348 1cff2fe1
	.word    0x02159540          ; 020AF34C
	.word    0x020AFEA0          ; 020AF350


MenuSub_020AF354::
; Leaf function (calls nothing)
; arm at 0x020AF354, 0x20 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02159540
	ldr      r0, [pc, #0x10]          ; 020AF354 10009fe5
	; ptr 0x020AFEA0
	ldr      ip, [pc, #0x10]          ; 020AF358 10c09fe5
	ldr      r0, [r0]                 ; 020AF35C 000090e5
	mov      r1, #2                   ; 020AF360 0210a0e3
	add      r0, r0, #0x3ac           ; 020AF364 eb0f80e2
	bx       ip                       ; 020AF368 1cff2fe1
	.word    0x02159540          ; 020AF36C
	.word    0x020AFEA0          ; 020AF370


Sub_020AF374::
; General logic (not yet identified)
; arm at 0x020AF374, 0x28 bytes
; calls: DexCount
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020AF374 08402de9
	; ptr 0x02159540
	ldr      r0, [pc, #0x18]          ; 020AF378 18009fe5
	add      r1, sp, #0               ; 020AF37C 00108de2
	ldr      r0, [r0]                 ; 020AF380 000090e5
	mov      r2, #0                   ; 020AF384 0020a0e3
	add      r0, r0, #0x460           ; 020AF388 460e80e2
	bl       DexCount                 ; 020AF38C b30f00eb
	ldr      r0, [sp]                 ; 020AF390 00009de5
	pop      {r3, pc}                 ; 020AF394 0880bde8
	.word    0x02159540          ; 020AF398


Sub_020AF39C::
; General logic (not yet identified)
; arm at 0x020AF39C, 0x28 bytes
; calls: DexCount
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020AF39C 08402de9
	; ptr 0x02159540
	ldr      r0, [pc, #0x18]          ; 020AF3A0 18009fe5
	add      r2, sp, #0               ; 020AF3A4 00208de2
	ldr      r0, [r0]                 ; 020AF3A8 000090e5
	mov      r1, #0                   ; 020AF3AC 0010a0e3
	add      r0, r0, #0x460           ; 020AF3B0 460e80e2
	bl       DexCount                 ; 020AF3B4 a90f00eb
	ldr      r0, [sp]                 ; 020AF3B8 00009de5
	pop      {r3, pc}                 ; 020AF3BC 0880bde8
	.word    0x02159540          ; 020AF3C0


PasswordScreenStart::
; General logic (not yet identified)
; arm at 0x020AF3C4, 0x38 bytes, class: format
; calls: TaskCreate, PasswordSub_020AF4A0
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020AF3C4 08402de9
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020AF3C8 20009fe5
	mov      r1, #0x200               ; 020AF3CC 021ca0e3
	bl       TaskCreate               ; 020AF3D0 1527ffeb
	; func pointer
	ldr      r2, [pc, #0x18]          ; 020AF3D4 18209fe5
	ldr      r1, [pc, #0x18]          ; 020AF3D8 18109fe5
	str      r2, [r0, #0x10]          ; 020AF3DC 102080e5
	ldr      r0, [r0, #0x14]          ; 020AF3E0 140090e5
	str      r0, [r1]                 ; 020AF3E4 000081e5
	bl       PasswordSub_020AF4A0     ; 020AF3E8 2c0000eb
	pop      {r3, pc}                 ; 020AF3EC 0880bde8
	; func pointer -> PasswordScreenUpdate
	.word    0x020AF504          ; 020AF3F0
	; func pointer -> PasswordScreenEnd
	.word    0x020AF5BC          ; 020AF3F4
	.word    0x0223A768          ; 020AF3F8


Sub_020AF3FC::
; General logic (not yet identified)
; arm at 0x020AF3FC, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020AF3FC 0f002de9


Memcpy_020AF400::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020AF400, 0x78 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020AF400 08402de9
	ldr      r0, [sp, #8]             ; 020AF404 08009de5
	ldr      r2, [pc, #0x64]          ; 020AF408 64209fe5
	ldr      r1, [sp, #0xc]           ; 020AF40C 0c109de5
	str      r0, [r2, #0x2c]          ; 020AF410 2c0082e5
	str      r1, [r2, #0x30]          ; 020AF414 301082e5
	ldr      r0, [sp, #0x10]          ; 020AF418 10009de5
	ldr      r1, [sp, #0x14]          ; 020AF41C 14109de5
	str      r0, [r2, #0x34]          ; 020AF420 340082e5
	ldr      r0, [sp, #0x18]          ; 020AF424 18009de5
	str      r1, [r2, #0x38]          ; 020AF428 381082e5
	str      r0, [r2, #0x3c]          ; 020AF42C 3c0082e5
	mov      lr, #0                   ; 020AF430 00e0a0e3
	add      ip, sp, #8               ; 020AF434 08c08de2
.loc_020AF438:
	add      r1, ip, lr, lsl #1       ; 020AF438 8e108ce0
	add      r0, lr, #1               ; 020AF43C 01008ee2
	ldrh     r3, [r1, #0x14]          ; 020AF440 b431d1e1
	add      r1, r2, lr, lsl #1       ; 020AF444 8e1082e0
	lsl      r0, r0, #0x10            ; 020AF448 0008a0e1
	asr      lr, r0, #0x10            ; 020AF44C 40e8a0e1
	strh     r3, [r1, #0x40]          ; 020AF450 b034c1e1
	cmp      lr, #0xe                 ; 020AF454 0e005ee3
	blt      .loc_020AF438            ; 020AF458 f6ffffba
	ldr      r1, [sp, #0x38]          ; 020AF45C 38109de5
	ldr      r0, [pc, #0xc]           ; 020AF460 0c009fe5
	str      r1, [r0, #0x5c]          ; 020AF464 5c1080e5
	pop      {r3, lr}                 ; 020AF468 0840bde8
	add      sp, sp, #0x10            ; 020AF46C 10d08de2
	bx       lr                       ; 020AF470 1eff2fe1
	.word    0x0223A76C          ; 020AF474


PasswordScreenIsClosed::
; Leaf function (calls nothing)
; arm at 0x020AF478, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020AF478 10009fe5
	ldr      r0, [r0]                 ; 020AF47C 000090e5
	cmp      r0, #0                   ; 020AF480 000050e3
	moveq    r0, #1                   ; 020AF484 0100a003
	movne    r0, #0                   ; 020AF488 0000a013
	bx       lr                       ; 020AF48C 1eff2fe1
	.word    0x0223A768          ; 020AF490


Thunk_020AF494::
; Thunk/veneer: forwards control to another routine
; arm at 0x020AF494, 0xC bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc]                 ; 020AF494 00009fe5
	bx       lr                       ; 020AF498 1eff2fe1
	.word    0x0223A77C          ; 020AF49C

