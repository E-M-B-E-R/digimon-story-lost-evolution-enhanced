; format/format_02265114.s  0x02265114-0x02265608  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


WHStateInStartChildKeyShare::
; References strings: "WH_StateInStartChildKeyShare failed\n" | "WH_StateOutStartChildMP : WM_StartDataSh" | "unknown indicate, state = %d\n"
; arm at 0x02265114, 0x174 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition, WhSub_02265288, WHFinalize
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02265114 38402de9
	mov      r4, r0                   ; 02265118 0040a0e1
	ldrh     r0, [r4, #2]             ; 0226511C b200d4e1
	cmp      r0, #0                   ; 02265120 000050e3
	beq      .loc_02265148            ; 02265124 0700000a
	cmp      r0, #0xf                 ; 02265128 0f0050e3
	cmpne    r0, #9                   ; 0226512C 09005013
	cmpne    r0, #0xd                 ; 02265130 0d005013
	popeq    {r3, r4, r5, pc}         ; 02265134 3880bd08
	bl       Format_022641C4          ; 02265138 21fcffeb
	mov      r0, #9                   ; 0226513C 0900a0e3
	bl       WhLogStateTransition     ; 02265140 fffbffeb
	pop      {r3, r4, r5, pc}         ; 02265144 3880bde8
.loc_02265148:
	ldrh     r0, [r4, #4]             ; 02265148 b400d4e1
	sub      r0, r0, #0xa             ; 0226514C 0a0040e2
	cmp      r0, #3                   ; 02265150 030050e3
	addls    pc, pc, r0, lsl #2       ; 02265154 00f18f90
	b        .loc_02265250            ; 02265158 3c0000ea
.loc_0226515C:
	b        .loc_0226516C            ; 0226515C 020000ea
.loc_02265160:
	b        .loc_02265250            ; 02265160 3a0000ea
.loc_02265164:
	pop      {r3, r4, r5, pc}         ; 02265164 3880bde8
.loc_02265168:
	pop      {r3, r4, r5, pc}         ; 02265168 3880bde8
.loc_0226516C:
	ldr      r5, [pc, #0xfc]          ; 0226516C fc509fe5
	ldr      r0, [r5, #0x34]          ; 02265170 340095e5
	cmp      r0, #3                   ; 02265174 030050e3
	bne      .loc_022651B8            ; 02265178 0e00001a
	ldr      r0, [r5, #0x4c]          ; 0226517C 4c0095e5
	cmp      r0, #6                   ; 02265180 060050e3
	popeq    {r3, r4, r5, pc}         ; 02265184 3880bd08
	cmp      r0, #4                   ; 02265188 040050e3
	bne      .loc_0226522C            ; 0226518C 2600001a
	bl       WhSub_02265288           ; 02265190 3c0000eb
	cmp      r0, #0                   ; 02265194 000050e3
	popne    {r3, r4, r5, pc}         ; 02265198 3880bd18
	ldr      r1, [r5, #0x24]          ; 0226519C 241095e5
	cmp      r1, #0                   ; 022651A0 000051e3
	beq      .loc_022651B0            ; 022651A4 0100000a
	; string "WH_StateInStartChildKeyShare failed\n"
	ldr      r0, [pc, #0xc4]          ; 022651A8 c4009fe5
	blx      r1                       ; 022651AC 31ff2fe1
.loc_022651B0:
	bl       WHFinalize               ; 022651B0 0a0300eb
	pop      {r3, r4, r5, pc}         ; 022651B4 3880bde8
.loc_022651B8:
	cmp      r0, #5                   ; 022651B8 050050e3
	bne      .loc_0226522C            ; 022651BC 1a00001a
	; ptr 0x02274BA0
	ldr      r1, [pc, #0xb0]          ; 022651C0 b0109fe5
	ldr      r0, [pc, #0xb0]          ; 022651C4 b0009fe5
	ldr      ip, [r1]                 ; 022651C8 00c091e5
	mov      r2, #3                   ; 022651CC 0320a0e3
	mov      r1, #0xd                 ; 022651D0 0d10a0e3
	mov      r3, #0x80                ; 022651D4 8030a0e3
	str      ip, [sp]                 ; 022651D8 00c08de5
	bl       Sub_020131E8             ; 022651DC 01b8f6eb
	cmp      r0, #0                   ; 022651E0 000050e3
	beq      .loc_022651F4            ; 022651E4 0200000a
	bl       Format_022641C4          ; 022651E8 f5fbffeb
	bl       WHFinalize               ; 022651EC fb0200eb
	pop      {r3, r4, r5, pc}         ; 022651F0 3880bde8
.loc_022651F4:
	ldr      r1, [r5, #0x24]          ; 022651F4 241095e5
	cmp      r1, #0                   ; 022651F8 000051e3
	beq      .loc_02265208            ; 022651FC 0100000a
	; string "WH_StateOutStartChildMP : WM_StartDataSharing OK"
	ldr      r0, [pc, #0x78]          ; 02265200 78009fe5
	blx      r1                       ; 02265204 31ff2fe1
.loc_02265208:
	mov      r0, #5                   ; 02265208 0500a0e3
	bl       WhLogStateTransition     ; 0226520C ccfbffeb
	ldr      r0, [pc, #0x58]          ; 02265210 58009fe5
	ldr      r1, [r0, #0x3c]          ; 02265214 3c1090e5
	cmp      r1, #0                   ; 02265218 000051e3
	popeq    {r3, r4, r5, pc}         ; 0226521C 3880bd08
	mov      r0, r4                   ; 02265220 0400a0e1
	blx      r1                       ; 02265224 31ff2fe1
	pop      {r3, r4, r5, pc}         ; 02265228 3880bde8
.loc_0226522C:
	mov      r0, #4                   ; 0226522C 0400a0e3
	bl       WhLogStateTransition     ; 02265230 c3fbffeb
	ldr      r0, [pc, #0x34]          ; 02265234 34009fe5
	ldr      r1, [r0, #0x3c]          ; 02265238 3c1090e5
	cmp      r1, #0                   ; 0226523C 000051e3
	popeq    {r3, r4, r5, pc}         ; 02265240 3880bd08
	mov      r0, r4                   ; 02265244 0400a0e1
	blx      r1                       ; 02265248 31ff2fe1
	pop      {r3, r4, r5, pc}         ; 0226524C 3880bde8
.loc_02265250:
	ldr      r0, [pc, #0x18]          ; 02265250 18009fe5
	ldr      r2, [r0, #0x24]          ; 02265254 242090e5
	cmp      r2, #0                   ; 02265258 000052e3
	popeq    {r3, r4, r5, pc}         ; 0226525C 3880bd08
	ldrh     r1, [r4, #4]             ; 02265260 b410d4e1
	; string "unknown indicate, state = %d\n"
	ldr      r0, [pc, #0x18]          ; 02265264 18009fe5
	blx      r2                       ; 02265268 32ff2fe1
	pop      {r3, r4, r5, pc}         ; 0226526C 3880bde8
	.word    0x022759C0          ; 02265270
	; ptr to string "WH_StateInStartChildKeyShare failed\n"
	.word    0x02275558          ; 02265274
	.word    0x02274BA0          ; 02265278
	.word    0x02276B80          ; 0226527C
	; ptr to string "WH_StateOutStartChildMP : WM_StartDataSharing OK"
	.word    0x02275580          ; 02265280
	; ptr to string "unknown indicate, state = %d\n"
	.word    0x022755B4          ; 02265284


WhSub_02265288::
; General logic (not yet identified)
; arm at 0x02265288, 0x58 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02265288 08402de9
	ldr      r0, [pc, #0x44]          ; 0226528C 44009fe5
	ldr      r0, [r0, #0x4c]          ; 02265290 4c0090e5
	cmp      r0, #6                   ; 02265294 060050e3
	moveq    r0, #1                   ; 02265298 0100a003
	popeq    {r3, pc}                 ; 0226529C 0880bd08
	cmp      r0, #4                   ; 022652A0 040050e3
	movne    r0, #0                   ; 022652A4 0000a013
	popne    {r3, pc}                 ; 022652A8 0880bd18
	mov      r0, #6                   ; 022652AC 0600a0e3
	bl       WhLogStateTransition     ; 022652B0 a3fbffeb
	ldr      r0, [pc, #0x20]          ; 022652B4 20009fe5
	mov      r1, #0xd                 ; 022652B8 0d10a0e3
	bl       Sub_02013D38             ; 022652BC 9dbaf6eb
	cmp      r0, #0                   ; 022652C0 000050e3
	moveq    r0, #1                   ; 022652C4 0100a003
	popeq    {r3, pc}                 ; 022652C8 0880bd08
	bl       Format_022641C4          ; 022652CC bcfbffeb
	mov      r0, #0                   ; 022652D0 0000a0e3
	pop      {r3, pc}                 ; 022652D4 0880bde8
	.word    0x022759C0          ; 022652D8
	.word    0x02276360          ; 022652DC


WhSub_022652E0::
; General logic (not yet identified)
; arm at 0x022652E0, 0x58 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4, WhSub_02265338
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022652E0 08402de9
	ldr      r0, [pc, #0x44]          ; 022652E4 44009fe5
	ldr      r0, [r0, #0x4c]          ; 022652E8 4c0090e5
	cmp      r0, #6                   ; 022652EC 060050e3
	movne    r0, #0                   ; 022652F0 0000a013
	popne    {r3, pc}                 ; 022652F4 0880bd18
	mov      r0, #3                   ; 022652F8 0300a0e3
	bl       WhLogStateTransition     ; 022652FC 90fbffeb
	ldr      r0, [pc, #0x2c]          ; 02265300 2c009fe5
	bl       Thunk_02013D54           ; 02265304 92baf6eb
	cmp      r0, #0                   ; 02265308 000050e3
	beq      .loc_0226531C            ; 0226530C 0200000a
	bl       Format_022641C4          ; 02265310 abfbffeb
	mov      r0, #0                   ; 02265314 0000a0e3
	pop      {r3, pc}                 ; 02265318 0880bde8
.loc_0226531C:
	bl       WhSub_02265338           ; 0226531C 050000eb
	cmp      r0, #0                   ; 02265320 000050e3
	moveq    r0, #0                   ; 02265324 0000a003
	movne    r0, #1                   ; 02265328 0100a013
	pop      {r3, pc}                 ; 0226532C 0880bde8
	.word    0x022759C0          ; 02265330
	.word    0x02276360          ; 02265334


WhSub_02265338::
; General logic (not yet identified)
; arm at 0x02265338, 0x30 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02265338 08402de9
	mov      r0, #3                   ; 0226533C 0300a0e3
	bl       WhLogStateTransition     ; 02265340 7ffbffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02265344 18009fe5
	bl       Sub_02012F88             ; 02265348 0eb7f6eb
	cmp      r0, #2                   ; 0226534C 020050e3
	moveq    r0, #1                   ; 02265350 0100a003
	popeq    {r3, pc}                 ; 02265354 0880bd08
	bl       Format_022641C4          ; 02265358 99fbffeb
	mov      r0, #0                   ; 0226535C 0000a0e3
	pop      {r3, pc}                 ; 02265360 0880bde8
	; func pointer -> Format_02265368
	.word    0x02265368          ; 02265364


Format_02265368::
; General logic (not yet identified)
; arm at 0x02265368, 0x34 bytes, class: format
; calls: Format_022641C4, WHFinalize, Format_0226539C, WhLogStateTransition
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02265368 08402de9
	ldrh     r0, [r0, #2]             ; 0226536C b200d0e1
	cmp      r0, #0                   ; 02265370 000050e3
	beq      .loc_02265384            ; 02265374 0200000a
	bl       Format_022641C4          ; 02265378 91fbffeb
	bl       WHFinalize               ; 0226537C 970200eb
	pop      {r3, pc}                 ; 02265380 0880bde8
.loc_02265384:
	bl       Format_0226539C          ; 02265384 040000eb
	cmp      r0, #0                   ; 02265388 000050e3
	popne    {r3, pc}                 ; 0226538C 0880bd18
	mov      r0, #9                   ; 02265390 0900a0e3
	bl       WhLogStateTransition     ; 02265394 6afbffeb
	pop      {r3, pc}                 ; 02265398 0880bde8


Format_0226539C::
; General logic (not yet identified)
; arm at 0x0226539C, 0x3C bytes, class: format
; calls: WhLogStateTransition, Format_022641C4, Format_02265D98
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0226539C 10402de9
	mov      r0, #3                   ; 022653A0 0300a0e3
	bl       WhLogStateTransition     ; 022653A4 66fbffeb
	mov      r4, #0                   ; 022653A8 0040a0e3
	; func pointer
	ldr      r0, [pc, #0x20]          ; 022653AC 20009fe5
	mov      r1, r4                   ; 022653B0 0410a0e1
	bl       Sub_02012AD4             ; 022653B4 c6b5f6eb
	cmp      r0, #2                   ; 022653B8 020050e3
	moveq    r0, #1                   ; 022653BC 0100a003
	popeq    {r4, pc}                 ; 022653C0 1080bd08
	bl       Format_022641C4          ; 022653C4 7efbffeb
	bl       Format_02265D98          ; 022653C8 720200eb
	mov      r0, r4                   ; 022653CC 0400a0e1
	pop      {r4, pc}                 ; 022653D0 1080bde8
	; func pointer -> Format_022653D8
	.word    0x022653D8          ; 022653D4


Format_022653D8::
; General logic (not yet identified)
; arm at 0x022653D8, 0x24 bytes, class: format
; calls: Format_022641C4, WhLogStateTransition
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022653D8 08402de9
	ldrh     r0, [r0, #2]             ; 022653DC b200d0e1
	cmp      r0, #0                   ; 022653E0 000050e3
	beq      .loc_022653F0            ; 022653E4 0100000a
	bl       Format_022641C4          ; 022653E8 75fbffeb
	pop      {r3, pc}                 ; 022653EC 0880bde8
.loc_022653F0:
	mov      r0, #1                   ; 022653F0 0100a0e3
	bl       WhLogStateTransition     ; 022653F4 52fbffeb
	pop      {r3, pc}                 ; 022653F8 0880bde8


Format_022653FC::
; General logic (not yet identified)
; arm at 0x022653FC, 0x30 bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022653FC 08402de9
	mov      r0, #3                   ; 02265400 0300a0e3
	bl       WhLogStateTransition     ; 02265404 4efbffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 02265408 18009fe5
	bl       CacheMpu_0201260C        ; 0226540C 7eb4f6eb
	cmp      r0, #2                   ; 02265410 020050e3
	moveq    r0, #1                   ; 02265414 0100a003
	popeq    {r3, pc}                 ; 02265418 0880bd08
	bl       Format_022641C4          ; 0226541C 68fbffeb
	mov      r0, #0                   ; 02265420 0000a0e3
	pop      {r3, pc}                 ; 02265424 0880bde8
	; func pointer -> Format_0226542C
	.word    0x0226542C          ; 02265428


Format_0226542C::
; General logic (not yet identified)
; arm at 0x0226542C, 0x4C bytes, class: format
; calls: WhLogStateTransition, Format_022641C4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0226542C 10402de9
	mov      r4, r0                   ; 02265430 0040a0e1
	ldrh     r1, [r4, #2]             ; 02265434 b210d4e1
	cmp      r1, #0                   ; 02265438 000051e3
	beq      .loc_02265454            ; 0226543C 0400000a
	mov      r0, #9                   ; 02265440 0900a0e3
	bl       WhLogStateTransition     ; 02265444 3efbffeb
	ldrh     r0, [r4, #2]             ; 02265448 b200d4e1
	bl       Format_022641C4          ; 0226544C 5cfbffeb
	pop      {r4, pc}                 ; 02265450 1080bde8
.loc_02265454:
	ldr      r1, [pc, #0x18]          ; 02265454 18109fe5
	ldr      r1, [r1, #0x3c]          ; 02265458 3c1091e5
	cmp      r1, #0                   ; 0226545C 000051e3
	beq      .loc_02265468            ; 02265460 0000000a
	blx      r1                       ; 02265464 31ff2fe1
.loc_02265468:
	mov      r0, #1                   ; 02265468 0100a0e3
	bl       WhLogStateTransition     ; 0226546C 34fbffeb
	pop      {r4, pc}                 ; 02265470 1080bde8
	.word    0x022759C0          ; 02265474


Format_02265478::
; References strings: "WH_StateInSetMPData failed - %s\n"
; arm at 0x02265478, 0xA4 bytes, class: format
; calls: Sub_02264100
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02265478 f0402de9
	sub      sp, sp, #0xc             ; 0226547C 0cd04de2
	ldr      r4, [pc, #0x80]          ; 02265480 80409fe5
	mov      r7, r0                   ; 02265484 0070a0e1
	mov      r6, r1                   ; 02265488 0160a0e1
	ldr      r1, [r4, #0x18]          ; 0226548C 181094e5
	ldr      r0, [pc, #0x74]          ; 02265490 74009fe5
	mov      r5, r2                   ; 02265494 0250a0e1
	bl       CacheMpu_02006154        ; 02265498 2d83f6eb
	ldr      r0, [pc, #0x6c]          ; 0226549C 6c009fe5
	mov      ip, #0xe                 ; 022654A0 0ec0a0e3
	str      r0, [sp]                 ; 022654A4 00008de5
	; func pointer
	ldr      r0, [pc, #0x64]          ; 022654A8 64009fe5
	mov      r1, r5                   ; 022654AC 0510a0e1
	mov      r2, r7                   ; 022654B0 0720a0e1
	mov      r3, r6                   ; 022654B4 0630a0e1
	str      ip, [sp, #4]             ; 022654B8 04c08de5
	mov      ip, #2                   ; 022654BC 02c0a0e3
	str      ip, [sp, #8]             ; 022654C0 08c08de5
	bl       Sub_02012E50             ; 022654C4 61b6f6eb
	cmp      r0, #2                   ; 022654C8 020050e3
	beq      .loc_022654FC            ; 022654CC 0a00000a
	ldr      r1, [r4, #0x24]          ; 022654D0 241094e5
	cmp      r1, #0                   ; 022654D4 000051e3
	beq      .loc_022654F0            ; 022654D8 0400000a
	bl       Sub_02264100             ; 022654DC 07fbffeb
	mov      r1, r0                   ; 022654E0 0010a0e1
	ldr      r2, [r4, #0x24]          ; 022654E4 242094e5
	; string "WH_StateInSetMPData failed - %s\n"
	ldr      r0, [pc, #0x28]          ; 022654E8 28009fe5
	blx      r2                       ; 022654EC 32ff2fe1
.loc_022654F0:
	add      sp, sp, #0xc             ; 022654F0 0cd08de2
	mov      r0, #0                   ; 022654F4 0000a0e3
	pop      {r4, r5, r6, r7, pc}     ; 022654F8 f080bde8
.loc_022654FC:
	mov      r0, #1                   ; 022654FC 0100a0e3
	add      sp, sp, #0xc             ; 02265500 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02265504 f080bde8
	.word    0x022759C0          ; 02265508
	.word    0x02275BC0          ; 0226550C
	.word    0x0000FFFF          ; 02265510
	; func pointer -> Sub_0226551C
	.word    0x0226551C          ; 02265514
	; ptr to string "WH_StateInSetMPData failed - %s\n"
	.word    0x022755D4          ; 02265518


Sub_0226551C::
; General logic (not yet identified)
; arm at 0x0226551C, 0x58 bytes
; calls: Format_022641C4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0226551C 10402de9
	ldr      r1, [pc, #0x48]          ; 02265520 48109fe5
	mov      r4, r0                   ; 02265524 0040a0e1
	ldr      r1, [r1, #0x3c]          ; 02265528 3c1091e5
	cmp      r1, #0                   ; 0226552C 000051e3
	beq      .loc_02265538            ; 02265530 0000000a
	blx      r1                       ; 02265534 31ff2fe1
.loc_02265538:
	ldrh     r0, [r4, #2]             ; 02265538 b200d4e1
	cmp      r0, #0                   ; 0226553C 000050e3
	cmpne    r0, #0xf                 ; 02265540 0f005013
	beq      .loc_02265550            ; 02265544 0100000a
	bl       Format_022641C4          ; 02265548 1dfbffeb
	pop      {r4, pc}                 ; 0226554C 1080bde8
.loc_02265550:
	ldr      r1, [r4, #0x20]          ; 02265550 201094e5
	cmp      r1, #0                   ; 02265554 000051e3
	popeq    {r4, pc}                 ; 02265558 1080bd08
	cmp      r0, #0                   ; 0226555C 000050e3
	moveq    r0, #1                   ; 02265560 0100a003
	movne    r0, #0                   ; 02265564 0000a013
	blx      r1                       ; 02265568 31ff2fe1
	pop      {r4, pc}                 ; 0226556C 1080bde8
	.word    0x022759C0          ; 02265570


Sub_02265574::
; General logic (not yet identified)
; arm at 0x02265574, 0x6C bytes
; calls: Format_022641C4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02265574 08402de9
	mov      r1, r0                   ; 02265578 0010a0e1
	ldrh     r0, [r1, #2]             ; 0226557C b200d1e1
	cmp      r0, #0                   ; 02265580 000050e3
	beq      .loc_02265590            ; 02265584 0100000a
	bl       Format_022641C4          ; 02265588 0dfbffeb
	pop      {r3, pc}                 ; 0226558C 0880bde8
.loc_02265590:
	ldr      r0, [pc, #0x44]          ; 02265590 44009fe5
	ldr      r3, [r0, #0x40]          ; 02265594 403090e5
	cmp      r3, #0                   ; 02265598 000053e3
	popeq    {r3, pc}                 ; 0226559C 0880bd08
	ldrh     r0, [r1, #4]             ; 022655A0 b400d1e1
	cmp      r0, #0x15                ; 022655A4 150050e3
	bne      .loc_022655C0            ; 022655A8 0400001a
	ldrh     r0, [r1, #0x12]          ; 022655AC b201d1e1
	ldrh     r2, [r1, #0x10]          ; 022655B0 b021d1e1
	ldr      r1, [r1, #0xc]           ; 022655B4 0c1091e5
	blx      r3                       ; 022655B8 33ff2fe1
	pop      {r3, pc}                 ; 022655BC 0880bde8
.loc_022655C0:
	cmp      r0, #9                   ; 022655C0 090050e3
	popne    {r3, pc}                 ; 022655C4 0880bd18
	ldrh     r0, [r1, #0x12]          ; 022655C8 b201d1e1
	mov      r1, #0                   ; 022655CC 0010a0e3
	mov      r2, r1                   ; 022655D0 0120a0e1
	blx      r3                       ; 022655D4 33ff2fe1
	pop      {r3, pc}                 ; 022655D8 0880bde8
	.word    0x022759C0          ; 022655DC


Format_022655E0::
; General logic (not yet identified)
; arm at 0x022655E0, 0x28 bytes, class: format
; calls: WhLogStateTransition
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022655E0 08402de9
	ldrh     r0, [r0, #2]             ; 022655E4 b200d0e1
	cmp      r0, #0                   ; 022655E8 000050e3
	beq      .loc_022655FC            ; 022655EC 0200000a
	mov      r0, #0xa                 ; 022655F0 0a00a0e3
	bl       WhLogStateTransition     ; 022655F4 d2faffeb
	pop      {r3, pc}                 ; 022655F8 0880bde8
.loc_022655FC:
	mov      r0, #0                   ; 022655FC 0000a0e3
	bl       WhLogStateTransition     ; 02265600 cffaffeb
	pop      {r3, pc}                 ; 02265604 0880bde8

