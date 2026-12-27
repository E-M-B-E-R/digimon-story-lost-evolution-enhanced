; wifi_net/wifi_net_0205DDBC.s  0x0205DDBC-0x02066414  (wifi_net)
; Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings). Categories are heuristic.

	.text


Sub_0205DDBC::
; Contains a loop
; arm at 0x0205DDBC, 0x54 bytes
; calls: Sub_0201EB5C
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205DDBC 70402de9
	mov      r6, r0                   ; 0205DDC0 0060a0e1
	mov      r5, r1                   ; 0205DDC4 0150a0e1
	mov      r4, #0                   ; 0205DDC8 0040a0e3
.loc_0205DDCC:
	add      r0, r6, r4, lsl #3       ; 0205DDCC 840186e0
	add      r0, r0, #0x1000          ; 0205DDD0 010a80e2
	ldr      r1, [r0, #0xa74]         ; 0205DDD4 741a90e5
	cmp      r1, #0                   ; 0205DDD8 000051e3
	beq      .loc_0205DE08            ; 0205DDDC 0900000a
	mov      r0, r5                   ; 0205DDE0 0500a0e1
	bl       Sub_0201EB5C             ; 0205DDE4 5c03ffeb
	cmp      r0, #0                   ; 0205DDE8 000050e3
	addeq    r0, r6, r4, lsl #3       ; 0205DDEC 84018600
	addeq    r0, r0, #0x1000          ; 0205DDF0 010a8002
	ldreq    r0, [r0, #0xa78]         ; 0205DDF4 780a9005
	popeq    {r4, r5, r6, pc}         ; 0205DDF8 7080bd08
	add      r4, r4, #1               ; 0205DDFC 014084e2
	cmp      r4, #0x20                ; 0205DE00 200054e3
	blt      .loc_0205DDCC            ; 0205DE04 f0ffffba
.loc_0205DE08:
	mov      r0, #0                   ; 0205DE08 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0205DE0C 7080bde8


Sub_0205DE10::
; General logic (not yet identified)
; arm at 0x0205DE10, 0x4C bytes
; calls: Sub_0205DDBC, Strlen, Sub_02060E48
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205DE10 70402de9
	mov      r6, r2                   ; 0205DE14 0260a0e1
	mov      r5, r3                   ; 0205DE18 0350a0e1
	bl       Sub_0205DDBC             ; 0205DE1C e6ffffeb
	movs     r4, r0                   ; 0205DE20 0040b0e1
	moveq    r0, #0                   ; 0205DE24 0000a003
	popeq    {r4, r5, r6, pc}         ; 0205DE28 7080bd08
	bl       Strlen                   ; 0205DE2C f102ffeb
	mov      r1, r0                   ; 0205DE30 0010a0e1
	mov      r0, r4                   ; 0205DE34 0400a0e1
	mov      r2, r6                   ; 0205DE38 0620a0e1
	mov      r3, r5                   ; 0205DE3C 0530a0e1
	bl       Sub_02060E48             ; 0205DE40 000c00eb
	cmn      r0, #1                   ; 0205DE44 010070e3
	popeq    {r4, r5, r6, pc}         ; 0205DE48 7080bd08
	cmp      r0, r5                   ; 0205DE4C 050050e1
	movlo    r1, #0                   ; 0205DE50 0010a033
	strblo   r1, [r6, r0]             ; 0205DE54 0010c637
	pop      {r4, r5, r6, pc}         ; 0205DE58 7080bde8


Sub_0205DE5C::
; General logic (not yet identified)
; arm at 0x0205DE5C, 0x40 bytes
; calls: Sub_0205DDBC, Strlen, Sub_0201EA14
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205DE5C 70402de9
	mov      r6, r2                   ; 0205DE60 0260a0e1
	mov      r5, r3                   ; 0205DE64 0350a0e1
	bl       Sub_0205DDBC             ; 0205DE68 d3ffffeb
	movs     r4, r0                   ; 0205DE6C 0040b0e1
	moveq    r0, #0                   ; 0205DE70 0000a003
	popeq    {r4, r5, r6, pc}         ; 0205DE74 7080bd08
	bl       Strlen                   ; 0205DE78 de02ffeb
	cmp      r0, r5                   ; 0205DE7C 050050e1
	movge    r0, #0                   ; 0205DE80 0000a0a3
	popge    {r4, r5, r6, pc}         ; 0205DE84 7080bda8
	mov      r0, r6                   ; 0205DE88 0600a0e1
	mov      r1, r4                   ; 0205DE8C 0410a0e1
	bl       Sub_0201EA14             ; 0205DE90 df02ffeb
	mov      r0, #1                   ; 0205DE94 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0205DE98 7080bde8


Memcpy_0205DE9C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0205DE9C, 0x78 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0205DE9C f8432de9
	add      r0, r0, #0x1000          ; 0205DEA0 010a80e2
	ldr      r5, [r0, #0x14]          ; 0205DEA4 145090e5
	mov      r7, r2                   ; 0205DEA8 0270a0e1
	mov      r8, r1                   ; 0205DEAC 0180a0e1
	mov      r6, #0                   ; 0205DEB0 0060a0e3
	cmp      r7, #0                   ; 0205DEB4 000057e3
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0205DEB8 f883bdd8
	mov      r4, r6                   ; 0205DEBC 0640a0e1
	mov      sb, r6                   ; 0205DEC0 0690a0e1
.loc_0205DEC4:
	ldr      r1, [r8, r6, lsl #3]     ; 0205DEC4 861198e7
	cmp      r1, #0                   ; 0205DEC8 000051e3
	beq      .loc_0205DEE0            ; 0205DECC 0300000a
	mov      r0, r4                   ; 0205DED0 0400a0e1
	mov      r2, r4                   ; 0205DED4 0420a0e1
	blx      r5                       ; 0205DED8 35ff2fe1
	str      r4, [r8, r6, lsl #3]     ; 0205DEDC 864188e7
.loc_0205DEE0:
	add      r0, r8, r6, lsl #3       ; 0205DEE0 860188e0
	ldr      r1, [r0, #4]             ; 0205DEE4 041090e5
	cmp      r1, #0                   ; 0205DEE8 000051e3
	beq      .loc_0205DF04            ; 0205DEEC 0400000a
	mov      r0, sb                   ; 0205DEF0 0900a0e1
	mov      r2, sb                   ; 0205DEF4 0920a0e1
	blx      r5                       ; 0205DEF8 35ff2fe1
	add      r0, r8, r6, lsl #3       ; 0205DEFC 860188e0
	str      sb, [r0, #4]             ; 0205DF00 049080e5
.loc_0205DF04:
	add      r6, r6, #1               ; 0205DF04 016086e2
	cmp      r6, r7                   ; 0205DF08 070056e1
	blt      .loc_0205DEC4            ; 0205DF0C ecffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0205DF10 f883bde8


Sub_0205DF14::
; General logic (not yet identified)
; arm at 0x0205DF14, 0xD0 bytes
; calls: MiCpuFill8, Sub_02005E68, Sub_0205E188
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0205DF14 f0412de9
	ldr      r7, [pc, #0xb4]          ; 0205DF18 b4709fe5
	mov      r6, r0                   ; 0205DF1C 0060a0e1
	ldr      r0, [r7, #4]             ; 0205DF20 040097e5
	ldr      r5, [r6]                 ; 0205DF24 005096e5
	cmp      r0, #0                   ; 0205DF28 000050e3
	movne    r0, #4                   ; 0205DF2C 0400a013
	popne    {r4, r5, r6, r7, r8, pc} ; 0205DF30 f081bd18
	ldr      r8, [pc, #0x9c]          ; 0205DF34 9c809fe5
	mov      r4, #0                   ; 0205DF38 0040a0e3
	mov      r0, r4                   ; 0205DF3C 0400a0e1
	mov      r1, r8                   ; 0205DF40 0810a0e1
	blx      r5                       ; 0205DF44 35ff2fe1
	str      r0, [r7, #4]             ; 0205DF48 040087e5
	cmp      r0, #0                   ; 0205DF4C 000050e3
	moveq    r0, #4                   ; 0205DF50 0400a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0205DF54 f081bd08
	mov      r1, r4                   ; 0205DF58 0410a0e1
	mov      r2, r8                   ; 0205DF5C 0820a0e1
	bl       MiCpuFill8               ; 0205DF60 08a8feeb
	ldr      r0, [r7, #4]             ; 0205DF64 040097e5
	ldr      r1, [pc, #0x6c]          ; 0205DF68 6c109fe5
	add      r0, r0, #0x1000          ; 0205DF6C 010a80e2
	str      r1, [r0, #4]             ; 0205DF70 041080e5
	ldr      r3, [r7, #4]             ; 0205DF74 043097e5
	ldm      r6, {r0, r1, r2}         ; 0205DF78 070096e8
	add      r3, r3, #0x108           ; 0205DF7C 423f83e2
	add      r3, r3, #0x1000          ; 0205DF80 013a83e2
	stm      r3, {r0, r1, r2}         ; 0205DF84 070083e8
	ldr      r0, [r7]                 ; 0205DF88 000097e5
	cmp      r0, #0                   ; 0205DF8C 000050e3
	movne    r0, #4                   ; 0205DF90 0400a013
	popne    {r4, r5, r6, r7, r8, pc} ; 0205DF94 f081bd18
	ldr      r1, [pc, #0x40]          ; 0205DF98 40109fe5
	mov      r0, r4                   ; 0205DF9C 0400a0e1
	blx      r5                       ; 0205DFA0 35ff2fe1
	str      r0, [r7]                 ; 0205DFA4 000087e5
	cmp      r0, #0                   ; 0205DFA8 000050e3
	moveq    r0, #4                   ; 0205DFAC 0400a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0205DFB0 f081bd08
	str      r4, [r7, #0x14]          ; 0205DFB4 144087e5
	ldr      r0, [r7, #4]             ; 0205DFB8 040097e5
	add      r0, r0, #0x1dc           ; 0205DFBC 770f80e2
	add      r0, r0, #0x1000          ; 0205DFC0 010a80e2
	bl       Sub_02005E68             ; 0205DFC4 a79ffeeb
	bl       Sub_0205E188             ; 0205DFC8 6e0000eb
	mov      r0, r4                   ; 0205DFCC 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0205DFD0 f081bde8
	.word    0x02168E44          ; 0205DFD4
	.word    0x000011F4          ; 0205DFD8
	.word    0xFFFE7961          ; 0205DFDC
	.word    0x00001C50          ; 0205DFE0


Sub_0205DFE4::
; General logic (not yet identified)
; arm at 0x0205DFE4, 0xD0 bytes
; calls: Sub_0205D388, Sub_0205B7D8
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205DFE4 70402de9
	ldr      r5, [pc, #0xc0]          ; 0205DFE8 c0509fe5
	ldm      r5, {r0, r1}             ; 0205DFEC 030095e8
	add      r1, r1, #0x1000          ; 0205DFF0 011a81e2
	cmp      r0, #0                   ; 0205DFF4 000050e3
	ldr      r4, [r1, #0x10c]         ; 0205DFF8 0c4191e5
	beq      .loc_0205E01C            ; 0205DFFC 0600000a
	bl       Sub_0205D388             ; 0205E000 e0fcffeb
	mov      r6, #0                   ; 0205E004 0060a0e3
	ldr      r1, [r5]                 ; 0205E008 001095e5
	mov      r0, r6                   ; 0205E00C 0600a0e1
	mov      r2, r6                   ; 0205E010 0620a0e1
	blx      r4                       ; 0205E014 34ff2fe1
	str      r6, [r5]                 ; 0205E018 006085e5
.loc_0205E01C:
	bl       Sub_0205B7D8             ; 0205E01C edf5ffeb
	ldr      r5, [pc, #0x88]          ; 0205E020 88509fe5
	ldr      r0, [r5, #4]             ; 0205E024 040095e5
	cmp      r0, #0                   ; 0205E028 000050e3
	popeq    {r4, r5, r6, pc}         ; 0205E02C 7080bd08
	add      r0, r0, #0x1000          ; 0205E030 010a80e2
	ldr      r1, [r0, #0x114]         ; 0205E034 141190e5
	cmp      r1, #0                   ; 0205E038 000051e3
	beq      .loc_0205E05C            ; 0205E03C 0600000a
	mov      r6, #0                   ; 0205E040 0060a0e3
	mov      r0, r6                   ; 0205E044 0600a0e1
	mov      r2, r6                   ; 0205E048 0620a0e1
	blx      r4                       ; 0205E04C 34ff2fe1
	ldr      r0, [r5, #4]             ; 0205E050 040095e5
	add      r0, r0, #0x1000          ; 0205E054 010a80e2
	str      r6, [r0, #0x114]         ; 0205E058 146180e5
.loc_0205E05C:
	ldr      r5, [pc, #0x4c]          ; 0205E05C 4c509fe5
	ldr      r0, [r5, #4]             ; 0205E060 040095e5
	add      r0, r0, #0x1000          ; 0205E064 010a80e2
	ldr      r1, [r0, #0x118]         ; 0205E068 181190e5
	cmp      r1, #0                   ; 0205E06C 000051e3
	beq      .loc_0205E090            ; 0205E070 0600000a
	mov      r6, #0                   ; 0205E074 0060a0e3
	mov      r0, r6                   ; 0205E078 0600a0e1
	mov      r2, r6                   ; 0205E07C 0620a0e1
	blx      r4                       ; 0205E080 34ff2fe1
	ldr      r0, [r5, #4]             ; 0205E084 040095e5
	add      r0, r0, #0x1000          ; 0205E088 010a80e2
	str      r6, [r0, #0x118]         ; 0205E08C 186180e5
.loc_0205E090:
	ldr      r5, [pc, #0x18]          ; 0205E090 18509fe5
	mov      r6, #0                   ; 0205E094 0060a0e3
	ldr      r1, [r5, #4]             ; 0205E098 041095e5
	mov      r0, r6                   ; 0205E09C 0600a0e1
	mov      r2, r6                   ; 0205E0A0 0620a0e1
	blx      r4                       ; 0205E0A4 34ff2fe1
	str      r6, [r5, #4]             ; 0205E0A8 046085e5
	pop      {r4, r5, r6, pc}         ; 0205E0AC 7080bde8
	.word    0x02168E44          ; 0205E0B0


Sub_0205E0B4::
; General logic (not yet identified)
; arm at 0x0205E0B4, 0x80 bytes
; calls: Sub_0205CE68, Sub_0205B73C, Sub_02005698, Sub_0200565C
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0205E0B4 10402de9
	ldr      r0, [pc, #0x70]          ; 0205E0B8 70009fe5
	ldr      r1, [r0, #4]             ; 0205E0BC 041090e5
	cmp      r1, #0                   ; 0205E0C0 000051e3
	popeq    {r4, pc}                 ; 0205E0C4 1080bd08
	ldr      r0, [r0]                 ; 0205E0C8 000090e5
	cmp      r0, #0                   ; 0205E0CC 000050e3
	beq      .loc_0205E0D8            ; 0205E0D0 0000000a
	bl       Sub_0205CE68             ; 0205E0D4 63fbffeb
.loc_0205E0D8:
	bl       Sub_0205B73C             ; 0205E0D8 97f5ffeb
	ldr      r4, [pc, #0x4c]          ; 0205E0DC 4c409fe5
	ldr      r1, [r4, #4]             ; 0205E0E0 041094e5
	add      r0, r1, #0x1000          ; 0205E0E4 010a81e2
	ldr      r0, [r0, #0x188]         ; 0205E0E8 880190e5
	cmp      r0, #0                   ; 0205E0EC 000050e3
	beq      .loc_0205E118            ; 0205E0F0 0800000a
	add      r0, r1, #0x11c           ; 0205E0F4 470f81e2
	add      r0, r0, #0x1000          ; 0205E0F8 010a80e2
	bl       Sub_02005698             ; 0205E0FC 659dfeeb
	cmp      r0, #0                   ; 0205E100 000050e3
	bne      .loc_0205E118            ; 0205E104 0300001a
	ldr      r0, [r4, #4]             ; 0205E108 040094e5
	add      r0, r0, #0x11c           ; 0205E10C 470f80e2
	add      r0, r0, #0x1000          ; 0205E110 010a80e2
	bl       Sub_0200565C             ; 0205E114 509dfeeb
.loc_0205E118:
	ldr      r0, [pc, #0x10]          ; 0205E118 10009fe5
	mvn      r1, #6                   ; 0205E11C 0610e0e3
	ldr      r0, [r0, #4]             ; 0205E120 040090e5
	add      r0, r0, #0x1000          ; 0205E124 010a80e2
	str      r1, [r0, #4]             ; 0205E128 041080e5
	pop      {r4, pc}                 ; 0205E12C 1080bde8
	.word    0x02168E44          ; 0205E130


Sub_0205E134::
; General logic (not yet identified)
; arm at 0x0205E134, 0x3C bytes
; calls: Sub_02005E8C, Thunk_02005EDC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205E134 10402de9
	ldr      r4, [pc, #0x2c]          ; 0205E138 2c409fe5
	ldr      r0, [r4, #4]             ; 0205E13C 040094e5
	add      r0, r0, #0x1dc           ; 0205E140 770f80e2
	add      r0, r0, #0x1000          ; 0205E144 010a80e2
	bl       Sub_02005E8C             ; 0205E148 4f9ffeeb
	ldr      r1, [r4, #4]             ; 0205E14C 041094e5
	add      r0, r1, #0x1dc           ; 0205E150 770f81e2
	add      r1, r1, #0x1000          ; 0205E154 011a81e2
	add      r0, r0, #0x1000          ; 0205E158 010a80e2
	ldr      r4, [r1]                 ; 0205E15C 004091e5
	bl       Thunk_02005EDC           ; 0205E160 5d9ffeeb
	mov      r0, r4                   ; 0205E164 0400a0e1
	pop      {r4, pc}                 ; 0205E168 1080bde8
	.word    0x02168E44          ; 0205E16C


Sub_0205E170::
; Leaf function (calls nothing)
; arm at 0x0205E170, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0205E170 0c009fe5
	ldr      r0, [r0, #4]             ; 0205E174 040090e5
	add      r0, r0, #0x1000          ; 0205E178 010a80e2
	ldr      r0, [r0, #4]             ; 0205E17C 040090e5
	bx       lr                       ; 0205E180 1eff2fe1
	.word    0x02168E44          ; 0205E184


Sub_0205E188::
; General logic (not yet identified)
; arm at 0x0205E188, 0x84 bytes
; calls: Sub_02005698, Sub_020053CC, Sub_02005764
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205E188 10402de9
	sub      sp, sp, #8               ; 0205E18C 08d04de2
	ldr      r0, [pc, #0x6c]          ; 0205E190 6c009fe5
	ldr      r1, [r0, #4]             ; 0205E194 041090e5
	add      r0, r1, #0x1000          ; 0205E198 010a81e2
	ldr      r0, [r0, #0x188]         ; 0205E19C 880190e5
	cmp      r0, #0                   ; 0205E1A0 000050e3
	beq      .loc_0205E1C0            ; 0205E1A4 0500000a
	add      r0, r1, #0x11c           ; 0205E1A8 470f81e2
	add      r0, r0, #0x1000          ; 0205E1AC 010a80e2
	bl       Sub_02005698             ; 0205E1B0 389dfeeb
	cmp      r0, #0                   ; 0205E1B4 000050e3
	addeq    sp, sp, #8               ; 0205E1B8 08d08d02
	popeq    {r4, pc}                 ; 0205E1BC 1080bd08
.loc_0205E1C0:
	ldr      r4, [pc, #0x3c]          ; 0205E1C0 3c409fe5
	mov      r0, #0x1000              ; 0205E1C4 010aa0e3
	ldr      r2, [r4, #4]             ; 0205E1C8 042094e5
	mov      r3, #0x10                ; 0205E1CC 1030a0e3
	str      r0, [sp]                 ; 0205E1D0 00008de5
	add      r0, r2, #0x11c           ; 0205E1D4 470f82e2
	; func pointer
	ldr      r1, [pc, #0x28]          ; 0205E1D8 28109fe5
	str      r3, [sp, #4]             ; 0205E1DC 04308de5
	add      r0, r0, #0x1000          ; 0205E1E0 010a80e2
	add      r3, r2, #0x1000          ; 0205E1E4 013a82e2
	bl       Sub_020053CC             ; 0205E1E8 779cfeeb
	ldr      r0, [r4, #4]             ; 0205E1EC 040094e5
	add      r0, r0, #0x11c           ; 0205E1F0 470f80e2
	add      r0, r0, #0x1000          ; 0205E1F4 010a80e2
	bl       Sub_02005764             ; 0205E1F8 599dfeeb
	add      sp, sp, #8               ; 0205E1FC 08d08de2
	pop      {r4, pc}                 ; 0205E200 1080bde8
	.word    0x02168E44          ; 0205E204
	; func pointer -> Gamespy_0205E20C
	.word    0x0205E20C          ; 0205E208


Gamespy_0205E20C::
; References strings: "httpresult" | "https://nas.nintendowifi.net/ac" | "action"
; Uses multiply instructions
; Contains a loop
; arm at 0x0205E20C, 0xC70 bytes, class: wifi_net
; calls: WifiNet_0205CC00, Sub_0205D388, Sub_0205CD10, Thunk_0200592C, Sub_0205CDAC, Sub_02005698, Sub_0200565C, WifiNet_0205DB18 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0205E20C f84f2de9
	sub      sp, sp, #0x290           ; 0205E210 29de4de2
	ldr      r4, [pc, #0xc00]         ; 0205E214 004c9fe5
	mov      r7, #0                   ; 0205E218 0070a0e3
	ldr      r0, [r4, #4]             ; 0205E21C 040094e5
	mov      r8, r7                   ; 0205E220 0780a0e1
	add      r0, r0, #0x1000          ; 0205E224 010a80e2
	ldr      r5, [r0, #0x108]         ; 0205E228 085190e5
	ldr      r6, [r0, #0x10c]         ; 0205E22C 0c6190e5
	mvn      r0, #2                   ; 0205E230 0200e0e3
	str      r0, [sp, #0x14]          ; 0205E234 14008de5
	sub      r0, r0, #1               ; 0205E238 010040e2
	str      r0, [sp, #0x18]          ; 0205E23C 18008de5
	ldr      r0, [sp, #0x14]          ; 0205E240 14009de5
	mov      sb, r7                   ; 0205E244 0790a0e1
	sub      r0, r0, #2               ; 0205E248 020040e2
	str      r0, [sp, #0x1c]          ; 0205E24C 1c008de5
	ldr      r0, [pc, #0xbc8]         ; 0205E250 c80b9fe5
	lsr      r0, r0, #1               ; 0205E254 a000a0e1
	str      r0, [sp, #0xc]           ; 0205E258 0c008de5
	ldr      r0, [sp, #0x14]          ; 0205E25C 14009de5
	add      r0, r0, #1               ; 0205E260 010080e2
	str      r0, [sp, #0x10]          ; 0205E264 10008de5
.loc_0205E268:
	; ptr 0x021504FC
	ldr      r0, [pc, #0xbb4]         ; 0205E268 b40b9fe5
	ldr      r1, [pc, #0xbb4]         ; 0205E26C b41b9fe5
	ldr      r0, [r0, #4]             ; 0205E270 040090e5
	str      r0, [r4, #0x30]          ; 0205E274 300084e5
	mov      r0, #1                   ; 0205E278 0100a0e3
	str      r0, [r4, #0x34]          ; 0205E27C 340084e5
	mov      r0, #0x1000              ; 0205E280 010aa0e3
	str      r0, [r4, #0x38]          ; 0205E284 380084e5
	str      r5, [r4, #0x3c]          ; 0205E288 3c5084e5
	ldr      r0, [sp, #0xc]           ; 0205E28C 0c009de5
	str      r6, [r4, #0x40]          ; 0205E290 406084e5
	str      r0, [r4, #0x48]          ; 0205E294 480084e5
	ldr      r0, [r4, #4]             ; 0205E298 040094e5
	add      r2, r0, #0x1000          ; 0205E29C 012a80e2
	ldr      r0, [sp, #0x10]          ; 0205E2A0 10009de5
	str      r0, [r2, #4]             ; 0205E2A4 040082e5
	ldr      r0, [r4]                 ; 0205E2A8 000094e5
	bl       WifiNet_0205CC00         ; 0205E2AC 53faffeb
	cmp      r0, #0                   ; 0205E2B0 000050e3
	beq      .loc_0205E2CC            ; 0205E2B4 0400000a
.loc_0205E2B8:
	ldr      r0, [pc, #0xb5c]         ; 0205E2B8 5c0b9fe5
	ldr      r0, [r0]                 ; 0205E2BC 000090e5
	bl       Sub_0205D388             ; 0205E2C0 30fcffeb
	mov      r0, #1                   ; 0205E2C4 0100a0e3
	b        .loc_0205E664            ; 0205E2C8 e50000ea
.loc_0205E2CC:
	ldr      r0, [r4]                 ; 0205E2CC 000094e5
	bl       Sub_0205CD10             ; 0205E2D0 8efaffeb
	cmp      r0, #0                   ; 0205E2D4 000050e3
	beq      .loc_0205E2E0            ; 0205E2D8 0000000a
	b        .loc_0205E2B8            ; 0205E2DC f5ffffea
.loc_0205E2E0:
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0xb44]         ; 0205E2E0 440b9fe5
	ldr      r0, [r0, #4]             ; 0205E2E4 040090e5
	bl       Thunk_0200592C           ; 0205E2E8 8f9dfeeb
	sub      r1, r0, #1               ; 0205E2EC 011040e2
	ldr      r0, [r4]                 ; 0205E2F0 000094e5
	bl       Sub_0205CDAC             ; 0205E2F4 acfaffeb
	ldr      r1, [r4]                 ; 0205E2F8 001094e5
	add      r0, r1, #0x1000          ; 0205E2FC 010a81e2
	ldr      r0, [r0, #0xbe0]         ; 0205E300 e00b90e5
	cmp      r0, #0                   ; 0205E304 000050e3
	beq      .loc_0205E330            ; 0205E308 0800000a
	add      r0, r1, #0x374           ; 0205E30C dd0f81e2
	add      r0, r0, #0x1800          ; 0205E310 060b80e2
	bl       Sub_02005698             ; 0205E314 df9cfeeb
	cmp      r0, #0                   ; 0205E318 000050e3
	bne      .loc_0205E330            ; 0205E31C 0300001a
	ldr      r0, [r4]                 ; 0205E320 000094e5
	add      r0, r0, #0x374           ; 0205E324 dd0f80e2
	add      r0, r0, #0x1800          ; 0205E328 060b80e2
	bl       Sub_0200565C             ; 0205E32C ca9cfeeb
.loc_0205E330:
	ldr      r0, [r4]                 ; 0205E330 000094e5
	add      r1, r0, #0x1000          ; 0205E334 011a80e2
	ldr      r1, [r1, #0x20]          ; 0205E338 201091e5
	cmp      r1, #2                   ; 0205E33C 020051e3
	beq      .loc_0205E350            ; 0205E340 0200000a
	cmp      r1, #8                   ; 0205E344 080051e3
	beq      .loc_0205E374            ; 0205E348 0900000a
	b        .loc_0205E364            ; 0205E34C 040000ea
.loc_0205E350:
	ldr      r0, [pc, #0xac4]         ; 0205E350 c40a9fe5
	mvn      r1, #0                   ; 0205E354 0010e0e3
	ldr      r0, [r0, #4]             ; 0205E358 040090e5
	add      r0, r0, #0x1000          ; 0205E35C 010a80e2
	str      r1, [r0, #4]             ; 0205E360 041080e5
.loc_0205E364:
	ldr      r0, [pc, #0xab0]         ; 0205E364 b00a9fe5
	ldr      r0, [r0]                 ; 0205E368 000090e5
	bl       Sub_0205D388             ; 0205E36C 05fcffeb
	b        .loc_0205E5F0            ; 0205E370 9e0000ea
.loc_0205E374:
	mov      r1, #0                   ; 0205E374 0010a0e3
	bl       WifiNet_0205DB18         ; 0205E378 e6fdffeb
	cmp      r0, #1                   ; 0205E37C 010050e3
	beq      .loc_0205E394            ; 0205E380 0300000a
.loc_0205E384:
	ldr      r0, [pc, #0xa90]         ; 0205E384 900a9fe5
	ldr      r0, [r0]                 ; 0205E388 000090e5
.loc_0205E38C:
	bl       Sub_0205D388             ; 0205E38C fdfbffeb
	b        .loc_0205E3B8            ; 0205E390 080000ea
.loc_0205E394:
	ldr      r0, [r4]                 ; 0205E394 000094e5
	; string "httpresult"
	ldr      r1, [pc, #0xa90]         ; 0205E398 901a9fe5
	bl       Sub_0205DDBC             ; 0205E39C 86feffeb
	bl       Sub_020201C0             ; 0205E3A0 8607ffeb
	mov      sl, r0                   ; 0205E3A4 00a0a0e1
	ldr      r0, [pc, #0xa84]         ; 0205E3A8 840a9fe5
	ldr      r0, [r0]                 ; 0205E3AC 000090e5
	cmp      r0, #0x22                ; 0205E3B0 220050e3
	bne      .loc_0205E3C0            ; 0205E3B4 0100001a
.loc_0205E3B8:
	mov      r0, #2                   ; 0205E3B8 0200a0e3
	b        .loc_0205E664            ; 0205E3BC a80000ea
.loc_0205E3C0:
	cmp      sl, #0xc8                ; 0205E3C0 c8005ae3
	beq      .loc_0205E3DC            ; 0205E3C4 0400000a
	ldr      r0, [pc, #0xa68]         ; 0205E3C8 680a9fe5
	cmp      sl, r0                   ; 0205E3CC 00005ae1
	beq      .loc_0205E3F0            ; 0205E3D0 0600000a
	ldr      r0, [pc, #0xa40]         ; 0205E3D4 400a9fe5
	b        .loc_0205E68C            ; 0205E3D8 ab0000ea
.loc_0205E3DC:
	ldr      r0, [r4]                 ; 0205E3DC 000094e5
	add      r0, r0, #0x1000          ; 0205E3E0 010a80e2
	ldr      r0, [r0, #0x12c]         ; 0205E3E4 2c0190e5
	str      r0, [r4, #0xc]           ; 0205E3E8 0c0084e5
	b        .loc_0205E69C            ; 0205E3EC aa0000ea
.loc_0205E3F0:
	mov      r0, #1                   ; 0205E3F0 0100a0e3
	str      r0, [r4, #0x14]          ; 0205E3F4 140084e5
	ldr      r0, [r4, #4]             ; 0205E3F8 040094e5
	add      r0, r0, #0x1000          ; 0205E3FC 010a80e2
	ldr      r1, [r0, #0x118]         ; 0205E400 181190e5
	cmp      r1, #0                   ; 0205E404 000051e3
	beq      .loc_0205E604            ; 0205E408 7d00000a
	ldr      sl, [pc, #0xa08]         ; 0205E40C 08aa9fe5
	mvn      r1, #5                   ; 0205E410 0510e0e3
	str      r1, [r0, #4]             ; 0205E414 041080e5
	ldr      r0, [sl]                 ; 0205E418 00009ae5
	bl       Sub_0205D388             ; 0205E41C d9fbffeb
	; ptr 0x02150180
	ldr      r0, [pc, #0xa14]         ; 0205E420 140a9fe5
	mov      r1, #0                   ; 0205E424 0010a0e3
	ldr      r0, [r0]                 ; 0205E428 000090e5
	mov      r3, #0x200               ; 0205E42C 023ca0e3
	str      r0, [sl, #0x30]          ; 0205E430 30008ae5
	str      r1, [sl, #0x34]          ; 0205E434 34108ae5
	str      r3, [sl, #0x38]          ; 0205E438 38308ae5
	str      r5, [sl, #0x3c]          ; 0205E43C 3c508ae5
	ldr      r2, [pc, #0x9f8]         ; 0205E440 f8299fe5
	str      r6, [sl, #0x40]          ; 0205E444 40608ae5
	; string "https://nas.nintendowifi.net/ac"
	ldr      r1, [pc, #0x9f4]         ; 0205E448 f4199fe5
	str      r2, [sl, #0x48]          ; 0205E44C 48208ae5
	bl       Sub_0201EB5C             ; 0205E450 c101ffeb
	cmp      r0, #0                   ; 0205E454 000050e3
	movne    r0, #1                   ; 0205E458 0100a013
	strne    r0, [sl, #0x44]          ; 0205E45C 44008a15
	ldr      r0, [sl]                 ; 0205E460 00009ae5
	ldr      r1, [pc, #0x9bc]         ; 0205E464 bc199fe5
	mov      r5, #1                   ; 0205E468 0150a0e3
	bl       WifiNet_0205CC00         ; 0205E46C e3f9ffeb
	cmp      r0, #0                   ; 0205E470 000050e3
	beq      .loc_0205E488            ; 0205E474 0300000a
.loc_0205E478:
	ldr      r0, [sl]                 ; 0205E478 00009ae5
	bl       Sub_0205D388             ; 0205E47C c1fbffeb
	mov      r0, r5                   ; 0205E480 0500a0e1
.loc_0205E484:
	b        .loc_0205E664            ; 0205E484 760000ea
.loc_0205E488:
	add      r4, sp, #0x38            ; 0205E488 38408de2
	mov      r0, r4                   ; 0205E48C 0400a0e1
	bl       Sub_0205C5E0             ; 0205E490 52f8ffeb
	cmp      r0, #0                   ; 0205E494 000050e3
	beq      .loc_0205E4B4            ; 0205E498 0500000a
	ldr      r0, [sl]                 ; 0205E49C 00009ae5
	mov      r1, r4                   ; 0205E4A0 0410a0e1
	mov      r2, r5                   ; 0205E4A4 0520a0e1
	bl       WifiNet_0205C8AC         ; 0205E4A8 fff8ffeb
	cmp      r0, #0                   ; 0205E4AC 000050e3
	bne      .loc_0205E4C4            ; 0205E4B0 0300001a
.loc_0205E4B4:
	ldr      r0, [sl]                 ; 0205E4B4 00009ae5
	bl       Sub_0205D388             ; 0205E4B8 b2fbffeb
	mov      r0, #8                   ; 0205E4BC 0800a0e3
	b        .loc_0205E484            ; 0205E4C0 efffffea
.loc_0205E4C4:
	ldr      r0, [sl]                 ; 0205E4C4 00009ae5
	; string "action"
	ldr      r1, [pc, #0x978]         ; 0205E4C8 78199fe5
	; string "message"
	ldr      r2, [pc, #0x978]         ; 0205E4CC 78299fe5
	mov      r3, #7                   ; 0205E4D0 0730a0e3
	bl       Format_0205D5D0          ; 0205E4D4 3dfcffeb
	cmp      r0, #0                   ; 0205E4D8 000050e3
	bne      .loc_0205E510            ; 0205E4DC 0b00001a
	ldr      r0, [sl, #4]             ; 0205E4E0 04009ae5
	add      r0, r0, #0x1000          ; 0205E4E4 010a80e2
	ldr      r4, [r0, #0x118]         ; 0205E4E8 184190e5
	mov      r0, r4                   ; 0205E4EC 0400a0e1
	bl       Strlen                   ; 0205E4F0 4001ffeb
	mov      r3, r0                   ; 0205E4F4 0030a0e1
	ldr      r0, [sl]                 ; 0205E4F8 00009ae5
	; string "HotSpotResponse"
	ldr      r1, [pc, #0x94c]         ; 0205E4FC 4c199fe5
	mov      r2, r4                   ; 0205E500 0420a0e1
	bl       Format_0205D5D0          ; 0205E504 31fcffeb
	cmp      r0, #0                   ; 0205E508 000050e3
	beq      .loc_0205E524            ; 0205E50C 0400000a
.loc_0205E510:
	ldr      r0, [pc, #0x904]         ; 0205E510 04099fe5
	ldr      r0, [r0]                 ; 0205E514 000090e5
	bl       Sub_0205D388             ; 0205E518 9afbffeb
	mov      r0, #8                   ; 0205E51C 0800a0e3
	b        .loc_0205E664            ; 0205E520 4f0000ea
.loc_0205E524:
	ldr      r0, [sl, #4]             ; 0205E524 04009ae5
	mov      r4, #0                   ; 0205E528 0040a0e3
	add      r0, r0, #0x1000          ; 0205E52C 010a80e2
	ldr      r1, [r0, #0x118]         ; 0205E530 181190e5
	mov      r0, r4                   ; 0205E534 0400a0e1
	mov      r2, r4                   ; 0205E538 0420a0e1
	blx      r6                       ; 0205E53C 36ff2fe1
	ldr      r0, [sl, #4]             ; 0205E540 04009ae5
	add      r0, r0, #0x1000          ; 0205E544 010a80e2
	str      r4, [r0, #0x118]         ; 0205E548 184180e5
	ldr      r0, [sl]                 ; 0205E54C 00009ae5
	bl       Sub_0205CD10             ; 0205E550 eef9ffeb
	cmp      r0, #0                   ; 0205E554 000050e3
	beq      .loc_0205E560            ; 0205E558 0000000a
	b        .loc_0205E478            ; 0205E55C c5ffffea
.loc_0205E560:
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x8c4]         ; 0205E560 c4089fe5
	mvn      r5, #0                   ; 0205E564 0050e0e3
	ldr      r0, [r0, #4]             ; 0205E568 040090e5
	ldr      r4, [pc, #0x8a8]         ; 0205E56C a8489fe5
	bl       Thunk_0200592C           ; 0205E570 ed9cfeeb
	mov      r1, r0                   ; 0205E574 0010a0e1
	ldr      r0, [sl]                 ; 0205E578 00009ae5
	sub      r1, r1, #1               ; 0205E57C 011041e2
	bl       Sub_0205CDAC             ; 0205E580 09faffeb
	ldr      r1, [sl]                 ; 0205E584 00109ae5
	add      r0, r1, #0x1000          ; 0205E588 010a81e2
	ldr      r0, [r0, #0xbe0]         ; 0205E58C e00b90e5
	cmp      r0, #0                   ; 0205E590 000050e3
	beq      .loc_0205E5BC            ; 0205E594 0800000a
	add      r0, r1, #0x374           ; 0205E598 dd0f81e2
	add      r0, r0, #0x1800          ; 0205E59C 060b80e2
	bl       Sub_02005698             ; 0205E5A0 3c9cfeeb
	cmp      r0, #0                   ; 0205E5A4 000050e3
	bne      .loc_0205E5BC            ; 0205E5A8 0300001a
	ldr      r0, [sl]                 ; 0205E5AC 00009ae5
	add      r0, r0, #0x374           ; 0205E5B0 dd0f80e2
	add      r0, r0, #0x1800          ; 0205E5B4 060b80e2
	bl       Sub_0200565C             ; 0205E5B8 279cfeeb
.loc_0205E5BC:
	ldr      r0, [r4]                 ; 0205E5BC 000094e5
	add      r1, r0, #0x1000          ; 0205E5C0 011a80e2
	ldr      r1, [r1, #0x20]          ; 0205E5C4 201091e5
	cmp      r1, #2                   ; 0205E5C8 020051e3
	beq      .loc_0205E5DC            ; 0205E5CC 0200000a
	cmp      r1, #8                   ; 0205E5D0 080051e3
	beq      .loc_0205E5F8            ; 0205E5D4 0700000a
	b        .loc_0205E5E8            ; 0205E5D8 020000ea
.loc_0205E5DC:
	ldr      r0, [r4, #4]             ; 0205E5DC 040094e5
	add      r0, r0, #0x1000          ; 0205E5E0 010a80e2
	str      r5, [r0, #4]             ; 0205E5E4 045080e5
.loc_0205E5E8:
	ldr      r0, [r4]                 ; 0205E5E8 000094e5
	bl       Sub_0205D388             ; 0205E5EC 65fbffeb
.loc_0205E5F0:
	mov      r0, #3                   ; 0205E5F0 0300a0e3
	b        .loc_0205E664            ; 0205E5F4 1a0000ea
.loc_0205E5F8:
	bl       Sub_0205D388             ; 0205E5F8 62fbffeb
	mov      r0, #7                   ; 0205E5FC 0700a0e3
	b        .loc_0205E484            ; 0205E600 9fffffea
.loc_0205E604:
	ldr      r0, [r4]                 ; 0205E604 000094e5
	add      r1, r0, #0x1000          ; 0205E608 011a80e2
	ldr      fp, [r1, #0xa44]         ; 0205E60C 44ba91e5
	cmp      fp, #0                   ; 0205E610 00005be3
	bne      .loc_0205E61C            ; 0205E614 0000001a
	b        .loc_0205E38C            ; 0205E618 5bffffea
.loc_0205E61C:
	mov      r0, fp                   ; 0205E61C 0b00a0e1
	bl       Strlen                   ; 0205E620 f400ffeb
	add      r1, r0, #1               ; 0205E624 011080e2
	mov      r0, #0                   ; 0205E628 0000a0e3
	blx      r5                       ; 0205E62C 35ff2fe1
	ldr      r1, [r4, #4]             ; 0205E630 041094e5
	add      r1, r1, #0x1000          ; 0205E634 011a81e2
	str      r0, [r1, #0x114]         ; 0205E638 140181e5
	ldr      r0, [r4, #4]             ; 0205E63C 040094e5
	add      r0, r0, #0x1000          ; 0205E640 010a80e2
	ldr      r0, [r0, #0x114]         ; 0205E644 140190e5
	str      r0, [sp, #4]             ; 0205E648 04008de5
	cmp      r0, #0                   ; 0205E64C 000050e3
	bne      .loc_0205E66C            ; 0205E650 0500001a
.loc_0205E654:
	ldr      r0, [pc, #0x7c0]         ; 0205E654 c0079fe5
	ldr      r0, [r0]                 ; 0205E658 000090e5
	bl       Sub_0205D388             ; 0205E65C 49fbffeb
	mov      r0, #4                   ; 0205E660 0400a0e3
.loc_0205E664:
	bl       GamespySub_0205EE7C      ; 0205E664 040200eb
	b        .loc_0205EDC8            ; 0205E668 d60100ea
.loc_0205E66C:
	mov      r0, fp                   ; 0205E66C 0b00a0e1
	bl       Strlen                   ; 0205E670 e000ffeb
	mov      r2, r0                   ; 0205E674 0020a0e1
	ldr      r0, [sp, #4]             ; 0205E678 04009de5
	mov      r1, fp                   ; 0205E67C 0b10a0e1
	add      r2, r2, #1               ; 0205E680 012082e2
	bl       Memcpy_0201EADC          ; 0205E684 1401ffeb
	b        .loc_0205E69C            ; 0205E688 030000ea
.loc_0205E68C:
	ldr      r0, [r0]                 ; 0205E68C 000090e5
	bl       Sub_0205D388             ; 0205E690 3cfbffeb
	mov      r0, #0xa                 ; 0205E694 0a00a0e3
	b        .loc_0205E484            ; 0205E698 79ffffea
.loc_0205E69C:
	ldr      r0, [r4]                 ; 0205E69C 000094e5
	bl       Sub_0205D388             ; 0205E6A0 38fbffeb
	add      r0, sp, #0x24            ; 0205E6A4 24008de2
	bl       Sub_0205F704             ; 0205E6A8 150400eb
	ldr      r1, [sp, #0x28]          ; 0205E6AC 28109de5
	ldr      r0, [sp, #0x24]          ; 0205E6B0 24009de5
	cmp      r1, #0                   ; 0205E6B4 000051e3
	cmpeq    r0, #0                   ; 0205E6B8 00005003
	bne      .loc_0205E7B4            ; 0205E6BC 3c00001a
	ldr      r1, [r4, #4]             ; 0205E6C0 041094e5
	ldr      r0, [pc, #0x788]         ; 0205E6C4 88079fe5
	add      r2, r1, #0x1000          ; 0205E6C8 012a81e2
	ldr      r1, [sp, #0x14]          ; 0205E6CC 14109de5
	str      r1, [r2, #4]             ; 0205E6D0 041082e5
	mov      r2, #0                   ; 0205E6D4 0020a0e3
	mov      r1, r0                   ; 0205E6D8 0010a0e1
	strh     r2, [r1]                 ; 0205E6DC b020c1e1
	strb     r2, [r1, #0x34]          ; 0205E6E0 3420c1e5
	ldr      r1, [r4, #4]             ; 0205E6E4 041094e5
	add      r2, r1, #0x1000          ; 0205E6E8 012a81e2
	ldr      r3, [r2, #0x108]         ; 0205E6EC 083192e5
	mov      r1, r0                   ; 0205E6F0 0010a0e1
	str      r3, [r1, #0x40]          ; 0205E6F4 403081e5
	ldr      r2, [r2, #0x10c]         ; 0205E6F8 0c2192e5
	str      r2, [r1, #0x44]          ; 0205E6FC 442081e5
	ldr      r1, [r4]                 ; 0205E700 001094e5
	bl       WifiNet_0205B57C         ; 0205E704 9cf3ffeb
	cmp      r0, #0                   ; 0205E708 000050e3
	beq      .loc_0205E718            ; 0205E70C 0100000a
	mov      r0, #5                   ; 0205E710 0500a0e3
	b        .loc_0205E484            ; 0205E714 5affffea
.loc_0205E718:
	bl       GamespySub_0205B828      ; 0205E718 42f4ffeb
	bl       Sub_0205B870             ; 0205E71C 53f4ffeb
	cmp      r0, #0x15                ; 0205E720 150050e3
	beq      .loc_0205E7B0            ; 0205E724 2100000a
	ldr      r4, [pc, #0x6ec]         ; 0205E728 ec469fe5
	mvn      sl, #0                   ; 0205E72C 00a0e0e3
	mov      r5, #0                   ; 0205E730 0050a0e3
	bl       Sub_0205B870             ; 0205E734 4df4ffeb
	cmp      r0, #9                   ; 0205E738 090050e3
	ldreq    r0, [r4, #4]             ; 0205E73C 04009405
	addeq    r0, r0, #0x1000          ; 0205E740 010a8002
	streq    sl, [r0, #4]             ; 0205E744 04a08005
	beq      .loc_0205E7A4            ; 0205E748 1500000a
	add      r0, sp, #0xcc            ; 0205E74C cc008de2
	bl       Sub_0205B8B8             ; 0205E750 58f4ffeb
	ldr      r0, [r4, #0x10]          ; 0205E754 100094e5
	cmp      r0, #1                   ; 0205E758 010050e3
	bne      .loc_0205E794            ; 0205E75C 0c00001a
	ldr      r1, [sp, #0xcc]          ; 0205E760 cc109de5
	ldr      r0, [pc, #0x6ec]         ; 0205E764 ec069fe5
	cmp      r1, r0                   ; 0205E768 000051e1
	beq      .loc_0205E77C            ; 0205E76C 0200000a
	bl       Sub_0205B870             ; 0205E770 3ef4ffeb
	cmp      r0, #0xb                 ; 0205E774 0b0050e3
	bne      .loc_0205E794            ; 0205E778 0500001a
.loc_0205E77C:
	ldr      r0, [r4, #4]             ; 0205E77C 040094e5
	add      r0, r0, #0x1000          ; 0205E780 010a80e2
	str      r5, [r0, #4]             ; 0205E784 045080e5
	bl       Sub_0205B7D8             ; 0205E788 12f4ffeb
	mov      r0, #0xb                 ; 0205E78C 0b00a0e3
	b        .loc_0205E484            ; 0205E790 3bffffea
.loc_0205E794:
	ldr      r0, [r4, #4]             ; 0205E794 040094e5
	ldr      r1, [sp, #0xcc]          ; 0205E798 cc109de5
	add      r0, r0, #0x1000          ; 0205E79C 010a80e2
	str      r1, [r0, #4]             ; 0205E7A0 041080e5
.loc_0205E7A4:
	bl       Sub_0205B7D8             ; 0205E7A4 0bf4ffeb
.loc_0205E7A8:
	mov      r0, #6                   ; 0205E7A8 0600a0e3
	b        .loc_0205E664            ; 0205E7AC acffffea
.loc_0205E7B0:
	bl       Sub_0205B7D8             ; 0205E7B0 08f4ffeb
.loc_0205E7B4:
	cmp      sl, #0xc8                ; 0205E7B4 c8005ae3
	bne      .loc_0205E7D8            ; 0205E7B8 0600001a
	ldr      r0, [pc, #0x658]         ; 0205E7BC 58069fe5
	mov      r2, #0                   ; 0205E7C0 0020a0e3
	ldr      r1, [r0, #4]             ; 0205E7C4 041090e5
	mov      r0, #0xb                 ; 0205E7C8 0b00a0e3
	add      r1, r1, #0x1000          ; 0205E7CC 011a81e2
	str      r2, [r1, #4]             ; 0205E7D0 042081e5
	b        .loc_0205E484            ; 0205E7D4 2affffea
.loc_0205E7D8:
	ldr      r0, [r4, #4]             ; 0205E7D8 040094e5
	; string "https://nas.nintendowifi.net/ac"
	ldr      r1, [pc, #0x660]         ; 0205E7DC 60169fe5
	add      r2, r0, #0x1000          ; 0205E7E0 012a80e2
	ldr      r0, [sp, #0x18]          ; 0205E7E4 18009de5
	str      r0, [r2, #4]             ; 0205E7E8 040082e5
	; ptr 0x02150180
	ldr      r0, [pc, #0x648]         ; 0205E7EC 48069fe5
	mov      r2, #0                   ; 0205E7F0 0020a0e3
	ldr      r0, [r0]                 ; 0205E7F4 000090e5
	str      r0, [r4, #0x30]          ; 0205E7F8 300084e5
	str      r2, [r4, #0x34]          ; 0205E7FC 342084e5
	mov      r2, #0x1000              ; 0205E800 012aa0e3
	str      r2, [r4, #0x38]          ; 0205E804 382084e5
	str      r5, [r4, #0x3c]          ; 0205E808 3c5084e5
	ldr      r2, [pc, #0x60c]         ; 0205E80C 0c269fe5
	str      r6, [r4, #0x40]          ; 0205E810 406084e5
	str      r2, [r4, #0x48]          ; 0205E814 482084e5
	bl       Sub_0201EB5C             ; 0205E818 cf00ffeb
	cmp      r0, #0                   ; 0205E81C 000050e3
	movne    r0, #1                   ; 0205E820 0100a013
	strne    r0, [r4, #0x44]          ; 0205E824 44008415
	ldr      r0, [r4]                 ; 0205E828 000094e5
	ldr      r1, [pc, #0x5f4]         ; 0205E82C f4159fe5
	bl       WifiNet_0205CC00         ; 0205E830 f2f8ffeb
	cmp      r0, #0                   ; 0205E834 000050e3
	beq      .loc_0205E840            ; 0205E838 0000000a
	b        .loc_0205E2B8            ; 0205E83C 9dfeffea
.loc_0205E840:
	add      r0, sp, #0x38            ; 0205E840 38008de2
	bl       Sub_0205C5E0             ; 0205E844 65f7ffeb
	cmp      r0, #0                   ; 0205E848 000050e3
	beq      .loc_0205E868            ; 0205E84C 0500000a
	ldr      r0, [r4]                 ; 0205E850 000094e5
	add      r1, sp, #0x38            ; 0205E854 38108de2
	mov      r2, #1                   ; 0205E858 0120a0e3
	bl       WifiNet_0205C8AC         ; 0205E85C 12f8ffeb
	cmp      r0, #0                   ; 0205E860 000050e3
	bne      .loc_0205E86C            ; 0205E864 0000001a
.loc_0205E868:
	b        .loc_0205E510            ; 0205E868 28ffffea
.loc_0205E86C:
	ldr      r0, [r4]                 ; 0205E86C 000094e5
	; string "action"
	ldr      r1, [pc, #0x5d0]         ; 0205E870 d0159fe5
	; string "parse"
	ldr      r2, [pc, #0x5e0]         ; 0205E874 e0259fe5
	mov      r3, #5                   ; 0205E878 0530a0e3
	bl       Format_0205D5D0          ; 0205E87C 53fbffeb
	cmp      r0, #0                   ; 0205E880 000050e3
	bne      .loc_0205E8B8            ; 0205E884 0b00001a
	ldr      r0, [r4, #4]             ; 0205E888 040094e5
	add      r0, r0, #0x1000          ; 0205E88C 010a80e2
	ldr      sl, [r0, #0x114]         ; 0205E890 14a190e5
	mov      r0, sl                   ; 0205E894 0a00a0e1
	bl       Strlen                   ; 0205E898 5600ffeb
	mov      r3, r0                   ; 0205E89C 0030a0e1
	ldr      r0, [r4]                 ; 0205E8A0 000094e5
	; string "HTML"
	ldr      r1, [pc, #0x5b4]         ; 0205E8A4 b4159fe5
	mov      r2, sl                   ; 0205E8A8 0a20a0e1
	bl       Format_0205D5D0          ; 0205E8AC 47fbffeb
	cmp      r0, #0                   ; 0205E8B0 000050e3
	beq      .loc_0205E8BC            ; 0205E8B4 0000000a
.loc_0205E8B8:
	b        .loc_0205E510            ; 0205E8B8 14ffffea
.loc_0205E8BC:
	ldr      r1, [r4, #4]             ; 0205E8BC 041094e5
	mov      r0, #0                   ; 0205E8C0 0000a0e3
	add      r1, r1, #0x1000          ; 0205E8C4 011a81e2
	ldr      r1, [r1, #0x114]         ; 0205E8C8 141191e5
	mov      r2, r0                   ; 0205E8CC 0020a0e1
	blx      r6                       ; 0205E8D0 36ff2fe1
	ldr      r0, [r4, #4]             ; 0205E8D4 040094e5
	add      r1, r0, #0x1000          ; 0205E8D8 011a80e2
	mov      r0, #0                   ; 0205E8DC 0000a0e3
	str      r0, [r1, #0x114]         ; 0205E8E0 140181e5
	ldr      r0, [r4]                 ; 0205E8E4 000094e5
	bl       Sub_0205CD10             ; 0205E8E8 08f9ffeb
	cmp      r0, #0                   ; 0205E8EC 000050e3
	beq      .loc_0205E8F8            ; 0205E8F0 0000000a
	b        .loc_0205E2B8            ; 0205E8F4 6ffeffea
.loc_0205E8F8:
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x52c]         ; 0205E8F8 2c059fe5
	ldr      r0, [r0, #4]             ; 0205E8FC 040090e5
	bl       Thunk_0200592C           ; 0205E900 099cfeeb
	sub      r1, r0, #1               ; 0205E904 011040e2
	ldr      r0, [r4]                 ; 0205E908 000094e5
	bl       Sub_0205CDAC             ; 0205E90C 26f9ffeb
	ldr      r1, [r4]                 ; 0205E910 001094e5
	add      r0, r1, #0x1000          ; 0205E914 010a81e2
	ldr      r0, [r0, #0xbe0]         ; 0205E918 e00b90e5
	cmp      r0, #0                   ; 0205E91C 000050e3
	beq      .loc_0205E948            ; 0205E920 0800000a
	add      r0, r1, #0x374           ; 0205E924 dd0f81e2
	add      r0, r0, #0x1800          ; 0205E928 060b80e2
	bl       Sub_02005698             ; 0205E92C 599bfeeb
	cmp      r0, #0                   ; 0205E930 000050e3
	bne      .loc_0205E948            ; 0205E934 0300001a
	ldr      r0, [r4]                 ; 0205E938 000094e5
	add      r0, r0, #0x374           ; 0205E93C dd0f80e2
	add      r0, r0, #0x1800          ; 0205E940 060b80e2
	bl       Sub_0200565C             ; 0205E944 449bfeeb
.loc_0205E948:
	ldr      r0, [r4]                 ; 0205E948 000094e5
	add      r1, r0, #0x1000          ; 0205E94C 011a80e2
	ldr      r1, [r1, #0x20]          ; 0205E950 201091e5
	cmp      r1, #2                   ; 0205E954 020051e3
	beq      .loc_0205E9A0            ; 0205E958 1000000a
	cmp      r1, #3                   ; 0205E95C 030051e3
	beq      .loc_0205E970            ; 0205E960 0200000a
	cmp      r1, #8                   ; 0205E964 080051e3
	beq      .loc_0205E9B8            ; 0205E968 1200000a
	b        .loc_0205E9B4            ; 0205E96C 100000ea
.loc_0205E970:
	mov      r4, #0                   ; 0205E970 0040a0e3
	bl       Sub_0205D388             ; 0205E974 83faffeb
	ldr      r0, [pc, #0x49c]         ; 0205E978 9c049fe5
	ldr      r1, [r0, #0x10]          ; 0205E97C 101090e5
	cmp      r1, #1                   ; 0205E980 010051e3
	bne      .loc_0205E99C            ; 0205E984 0400001a
	ldr      r0, [r0, #4]             ; 0205E988 040090e5
	add      r1, r0, #0x1000          ; 0205E98C 011a80e2
	mov      r0, #0xb                 ; 0205E990 0b00a0e3
	str      r4, [r1, #4]             ; 0205E994 044081e5
	b        .loc_0205E484            ; 0205E998 b9feffea
.loc_0205E99C:
	b        .loc_0205E5F0            ; 0205E99C 13ffffea
.loc_0205E9A0:
	ldr      r0, [pc, #0x474]         ; 0205E9A0 74049fe5
	mvn      r1, #0                   ; 0205E9A4 0010e0e3
	ldr      r0, [r0, #4]             ; 0205E9A8 040090e5
	add      r0, r0, #0x1000          ; 0205E9AC 010a80e2
	str      r1, [r0, #4]             ; 0205E9B0 041080e5
.loc_0205E9B4:
	b        .loc_0205E364            ; 0205E9B4 6afeffea
.loc_0205E9B8:
	mov      r1, #0                   ; 0205E9B8 0010a0e3
	bl       WifiNet_0205DB18         ; 0205E9BC 55fcffeb
	cmp      r0, #1                   ; 0205E9C0 010050e3
	beq      .loc_0205E9CC            ; 0205E9C4 0000000a
	b        .loc_0205E384            ; 0205E9C8 6dfeffea
.loc_0205E9CC:
	ldr      r0, [r4]                 ; 0205E9CC 000094e5
	; string "httpresult"
	ldr      r1, [pc, #0x458]         ; 0205E9D0 58149fe5
	bl       Sub_0205DDBC             ; 0205E9D4 f8fcffeb
	bl       Sub_020201C0             ; 0205E9D8 f805ffeb
	mov      sl, r0                   ; 0205E9DC 00a0a0e1
	ldr      r0, [pc, #0x44c]         ; 0205E9E0 4c049fe5
	ldr      r0, [r0]                 ; 0205E9E4 000090e5
	cmp      r0, #0x22                ; 0205E9E8 220050e3
	bne      .loc_0205E9F4            ; 0205E9EC 0000001a
	b        .loc_0205E384            ; 0205E9F0 63feffea
.loc_0205E9F4:
	cmp      sl, #0xc8                ; 0205E9F4 c8005ae3
	beq      .loc_0205EA38            ; 0205E9F8 0e00000a
	ldr      r4, [pc, #0x418]         ; 0205E9FC 18449fe5
	ldr      r0, [r4]                 ; 0205EA00 000094e5
	bl       Sub_0205D388             ; 0205EA04 5ffaffeb
	ldr      r0, [r4, #0x10]          ; 0205EA08 100094e5
	cmp      r0, #1                   ; 0205EA0C 010050e3
	ldreq    r0, [pc, #0x420]         ; 0205EA10 20049f05
	cmpeq    sl, r0                   ; 0205EA14 00005a01
	bne      .loc_0205EA34            ; 0205EA18 0500001a
	ldr      r1, [r4, #4]             ; 0205EA1C 041094e5
	mov      r0, #0xb                 ; 0205EA20 0b00a0e3
.loc_0205EA24:
	add      r2, r1, #0x1000          ; 0205EA24 012a81e2
	mov      r1, #0                   ; 0205EA28 0010a0e3
	str      r1, [r2, #4]             ; 0205EA2C 041082e5
	b        .loc_0205E664            ; 0205EA30 0bffffea
.loc_0205EA34:
	b        .loc_0205E3B8            ; 0205EA34 5ffeffea
.loc_0205EA38:
	ldr      r0, [r4]                 ; 0205EA38 000094e5
	; string "returncd"
	ldr      r1, [pc, #0x420]         ; 0205EA3C 20149fe5
	add      r2, sp, #0x20            ; 0205EA40 20208de2
	mov      r3, #4                   ; 0205EA44 0430a0e3
	bl       Sub_0205DE10             ; 0205EA48 f0fcffeb
	cmp      r0, #0                   ; 0205EA4C 000050e3
	bgt      .loc_0205EA68            ; 0205EA50 040000ca
.loc_0205EA54:
	ldr      r0, [pc, #0x3c0]         ; 0205EA54 c0039fe5
	ldr      r0, [r0]                 ; 0205EA58 000090e5
	bl       Sub_0205D388             ; 0205EA5C 49faffeb
	mov      r0, #9                   ; 0205EA60 0900a0e3
	b        .loc_0205E664            ; 0205EA64 fefeffea
.loc_0205EA68:
	add      r0, sp, #0x20            ; 0205EA68 20008de2
	bl       Sub_020201C0             ; 0205EA6C d305ffeb
	ldr      r1, [pc, #0x3bc]         ; 0205EA70 bc139fe5
	ldr      r1, [r1]                 ; 0205EA74 001091e5
	cmp      r1, #0x22                ; 0205EA78 220051e3
	bne      .loc_0205EA84            ; 0205EA7C 0000001a
	b        .loc_0205EA54            ; 0205EA80 f3ffffea
.loc_0205EA84:
	ldr      r1, [r4, #0x10]          ; 0205EA84 101094e5
	cmp      r1, #1                   ; 0205EA88 010051e3
	cmpeq    r0, #0x72                ; 0205EA8C 72005003
	bne      .loc_0205EAA4            ; 0205EA90 0300001a
	ldr      r1, [pc, #0x380]         ; 0205EA94 80139fe5
	mov      r0, #0xb                 ; 0205EA98 0b00a0e3
	ldr      r1, [r1, #4]             ; 0205EA9C 041091e5
	b        .loc_0205EA24            ; 0205EAA0 dfffffea
.loc_0205EAA4:
	cmp      r0, #0x64                ; 0205EAA4 640050e3
	blt      .loc_0205EABC            ; 0205EAA8 030000ba
	ldr      r0, [pc, #0x368]         ; 0205EAAC 68039fe5
	ldr      r0, [r0]                 ; 0205EAB0 000090e5
	bl       Sub_0205D388             ; 0205EAB4 33faffeb
	b        .loc_0205E7A8            ; 0205EAB8 3affffea
.loc_0205EABC:
	mov      r2, #0                   ; 0205EABC 0020a0e3
	ldr      r0, [r4]                 ; 0205EAC0 000094e5
	; ptr 0x02150590
	ldr      r1, [pc, #0x39c]         ; 0205EAC4 9c139fe5
	mov      r3, r2                   ; 0205EAC8 0230a0e1
	bl       Sub_0205DE10             ; 0205EACC cffcffeb
	str      r0, [sp, #8]             ; 0205EAD0 08008de5
	cmp      r0, #0                   ; 0205EAD4 000050e3
	bgt      .loc_0205EAE0            ; 0205EAD8 000000ca
	b        .loc_0205EA54            ; 0205EADC dcffffea
.loc_0205EAE0:
	mov      r2, #0                   ; 0205EAE0 0020a0e3
	ldr      r0, [r4]                 ; 0205EAE4 000094e5
	; string "data"
	ldr      r1, [pc, #0x37c]         ; 0205EAE8 7c139fe5
	mov      r3, r2                   ; 0205EAEC 0230a0e1
	bl       Sub_0205DE10             ; 0205EAF0 c6fcffeb
	mov      fp, r0                   ; 0205EAF4 00b0a0e1
	cmp      fp, #0                   ; 0205EAF8 00005be3
	bgt      .loc_0205EB04            ; 0205EAFC 000000ca
	b        .loc_0205EA54            ; 0205EB00 d3ffffea
.loc_0205EB04:
	mov      r2, #0                   ; 0205EB04 0020a0e3
	ldr      r0, [r4]                 ; 0205EB08 000094e5
	; string "wait"
	ldr      r1, [pc, #0x35c]         ; 0205EB0C 5c139fe5
	mov      r3, r2                   ; 0205EB10 0230a0e1
	bl       Sub_0205DE10             ; 0205EB14 bdfcffeb
	ldr      r1, [sp, #8]             ; 0205EB18 08109de5
	mov      sl, r0                   ; 0205EB1C 00a0a0e1
	mov      r0, #0                   ; 0205EB20 0000a0e3
	add      r1, r1, #1               ; 0205EB24 011081e2
	blx      r5                       ; 0205EB28 35ff2fe1
	movs     r7, r0                   ; 0205EB2C 0070b0e1
	bne      .loc_0205EB38            ; 0205EB30 0000001a
	b        .loc_0205E654            ; 0205EB34 c6feffea
.loc_0205EB38:
	mov      r0, #0                   ; 0205EB38 0000a0e3
	add      r1, fp, #1               ; 0205EB3C 01108be2
	blx      r5                       ; 0205EB40 35ff2fe1
	movs     r8, r0                   ; 0205EB44 0080b0e1
	bne      .loc_0205EB50            ; 0205EB48 0000001a
	b        .loc_0205E654            ; 0205EB4C c0feffea
.loc_0205EB50:
	cmp      sl, #0                   ; 0205EB50 00005ae3
	ble      .loc_0205EB70            ; 0205EB54 050000da
	mov      r0, #0                   ; 0205EB58 0000a0e3
	add      r1, sl, #1               ; 0205EB5C 01108ae2
	blx      r5                       ; 0205EB60 35ff2fe1
	movs     sb, r0                   ; 0205EB64 0090b0e1
	bne      .loc_0205EB70            ; 0205EB68 0000001a
	b        .loc_0205E654            ; 0205EB6C b8feffea
.loc_0205EB70:
	ldr      r0, [sp, #8]             ; 0205EB70 08009de5
	; ptr 0x02150590
	ldr      r1, [pc, #0x2ec]         ; 0205EB74 ec129fe5
	add      r3, r0, #1               ; 0205EB78 013080e2
	ldr      r0, [r4]                 ; 0205EB7C 000094e5
	mov      r2, r7                   ; 0205EB80 0720a0e1
	bl       Sub_0205DE10             ; 0205EB84 a1fcffeb
	cmp      r0, #0                   ; 0205EB88 000050e3
	bge      .loc_0205EB94            ; 0205EB8C 000000aa
	b        .loc_0205EA54            ; 0205EB90 afffffea
.loc_0205EB94:
	mov      r1, #0                   ; 0205EB94 0010a0e3
	strb     r1, [r7, r0]             ; 0205EB98 0010c7e7
	ldr      r0, [r4]                 ; 0205EB9C 000094e5
	; string "data"
	ldr      r1, [pc, #0x2c4]         ; 0205EBA0 c4129fe5
	add      r3, fp, #1               ; 0205EBA4 01308be2
	mov      r2, r8                   ; 0205EBA8 0820a0e1
	bl       Sub_0205DE10             ; 0205EBAC 97fcffeb
	cmp      r0, #0                   ; 0205EBB0 000050e3
	bge      .loc_0205EBBC            ; 0205EBB4 000000aa
	b        .loc_0205EA54            ; 0205EBB8 a5ffffea
.loc_0205EBBC:
	mov      r1, #0                   ; 0205EBBC 0010a0e3
	strb     r1, [r8, r0]             ; 0205EBC0 0010c8e7
	cmp      sl, #0                   ; 0205EBC4 00005ae3
	mov      fp, r1                   ; 0205EBC8 01b0a0e1
	ble      .loc_0205EC28            ; 0205EBCC 150000da
	ldr      r0, [r4]                 ; 0205EBD0 000094e5
	; string "wait"
	ldr      r1, [pc, #0x294]         ; 0205EBD4 94129fe5
	add      r3, sl, #1               ; 0205EBD8 01308ae2
	mov      r2, sb                   ; 0205EBDC 0920a0e1
	bl       Sub_0205DE10             ; 0205EBE0 8afcffeb
	cmp      r0, #0                   ; 0205EBE4 000050e3
	bge      .loc_0205EBF0            ; 0205EBE8 000000aa
	b        .loc_0205EA54            ; 0205EBEC 98ffffea
.loc_0205EBF0:
	mov      r1, fp                   ; 0205EBF0 0b10a0e1
	strb     r1, [sb, r0]             ; 0205EBF4 0010c9e7
	mov      r0, sb                   ; 0205EBF8 0900a0e1
	bl       Sub_020201C0             ; 0205EBFC 6f05ffeb
	ldr      r1, [pc, #0x22c]         ; 0205EC00 2c129fe5
	ldr      r1, [r1]                 ; 0205EC04 001091e5
	cmp      r1, #0x22                ; 0205EC08 220051e3
	bne      .loc_0205EC14            ; 0205EC0C 0000001a
	b        .loc_0205EA54            ; 0205EC10 8fffffea
.loc_0205EC14:
	mov      r1, #0x3e8               ; 0205EC14 fa1fa0e3
	mul      fp, r0, r1               ; 0205EC18 90010be0
	ldr      r0, [pc, #0x250]         ; 0205EC1C 50029fe5
	cmp      fp, r0                   ; 0205EC20 00005be1
	movgt    fp, r0                   ; 0205EC24 00b0a0c1
.loc_0205EC28:
	ldr      r0, [r4]                 ; 0205EC28 000094e5
	bl       Sub_0205D388             ; 0205EC2C d5f9ffeb
	ldr      r0, [r4, #4]             ; 0205EC30 040094e5
	ldr      r1, [pc, #0x1ec]         ; 0205EC34 ec119fe5
	add      r2, r0, #0x1000          ; 0205EC38 012a80e2
	ldr      r0, [sp, #0x1c]          ; 0205EC3C 1c009de5
	str      r0, [r2, #4]             ; 0205EC40 040082e5
	str      r7, [r4, #0x30]          ; 0205EC44 307084e5
	mov      r0, #0                   ; 0205EC48 0000a0e3
	str      r0, [r4, #0x34]          ; 0205EC4C 340084e5
	mov      r0, #0x1000              ; 0205EC50 010aa0e3
	str      r0, [r4, #0x38]          ; 0205EC54 380084e5
	str      r5, [r4, #0x3c]          ; 0205EC58 3c5084e5
	ldr      r0, [pc, #0x214]         ; 0205EC5C 14029fe5
	str      r6, [r4, #0x40]          ; 0205EC60 406084e5
	str      r0, [r4, #0x48]          ; 0205EC64 480084e5
	ldr      r0, [r4]                 ; 0205EC68 000094e5
	bl       WifiNet_0205CC00         ; 0205EC6C e3f7ffeb
	cmp      r0, #0                   ; 0205EC70 000050e3
	beq      .loc_0205EC7C            ; 0205EC74 0000000a
	b        .loc_0205E2B8            ; 0205EC78 8efdffea
.loc_0205EC7C:
	ldr      r0, [r4]                 ; 0205EC7C 000094e5
	mov      r1, r8                   ; 0205EC80 0810a0e1
	bl       Sub_0205D6D8             ; 0205EC84 93faffeb
	cmp      r0, #0                   ; 0205EC88 000050e3
	beq      .loc_0205EC94            ; 0205EC8C 0000000a
	b        .loc_0205E510            ; 0205EC90 1efeffea
.loc_0205EC94:
	ldr      r0, [r4]                 ; 0205EC94 000094e5
	bl       Sub_0205CD10             ; 0205EC98 1cf8ffeb
	cmp      r0, #0                   ; 0205EC9C 000050e3
	beq      .loc_0205ECA8            ; 0205ECA0 0000000a
	b        .loc_0205E2B8            ; 0205ECA4 83fdffea
.loc_0205ECA8:
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x17c]         ; 0205ECA8 7c019fe5
	ldr      r0, [r0, #4]             ; 0205ECAC 040090e5
	bl       Thunk_0200592C           ; 0205ECB0 1d9bfeeb
	sub      r1, r0, #1               ; 0205ECB4 011040e2
	ldr      r0, [r4]                 ; 0205ECB8 000094e5
	bl       Sub_0205CDAC             ; 0205ECBC 3af8ffeb
	ldr      r1, [r4]                 ; 0205ECC0 001094e5
	add      r0, r1, #0x1000          ; 0205ECC4 010a81e2
	ldr      r0, [r0, #0xbe0]         ; 0205ECC8 e00b90e5
	cmp      r0, #0                   ; 0205ECCC 000050e3
	beq      .loc_0205ECF8            ; 0205ECD0 0800000a
	add      r0, r1, #0x374           ; 0205ECD4 dd0f81e2
	add      r0, r0, #0x1800          ; 0205ECD8 060b80e2
	bl       Sub_02005698             ; 0205ECDC 6d9afeeb
	cmp      r0, #0                   ; 0205ECE0 000050e3
	bne      .loc_0205ECF8            ; 0205ECE4 0300001a
	ldr      r0, [r4]                 ; 0205ECE8 000094e5
	add      r0, r0, #0x374           ; 0205ECEC dd0f80e2
	add      r0, r0, #0x1800          ; 0205ECF0 060b80e2
	bl       Sub_0200565C             ; 0205ECF4 589afeeb
.loc_0205ECF8:
	ldr      r0, [r4]                 ; 0205ECF8 000094e5
	add      r1, r0, #0x1000          ; 0205ECFC 011a80e2
	ldr      r1, [r1, #0x20]          ; 0205ED00 201091e5
	cmp      r1, #2                   ; 0205ED04 020051e3
	beq      .loc_0205ED18            ; 0205ED08 0200000a
	cmp      r1, #8                   ; 0205ED0C 080051e3
	beq      .loc_0205ED30            ; 0205ED10 0600000a
	b        .loc_0205ED2C            ; 0205ED14 040000ea
.loc_0205ED18:
	ldr      r0, [pc, #0xfc]          ; 0205ED18 fc009fe5
	mvn      r1, #0                   ; 0205ED1C 0010e0e3
	ldr      r0, [r0, #4]             ; 0205ED20 040090e5
	add      r0, r0, #0x1000          ; 0205ED24 010a80e2
	str      r1, [r0, #4]             ; 0205ED28 041080e5
.loc_0205ED2C:
	b        .loc_0205E364            ; 0205ED2C 8cfdffea
.loc_0205ED30:
	mov      r1, #1                   ; 0205ED30 0110a0e3
	bl       WifiNet_0205DB18         ; 0205ED34 77fbffeb
	cmp      r0, #1                   ; 0205ED38 010050e3
	beq      .loc_0205ED44            ; 0205ED3C 0000000a
	b        .loc_0205E384            ; 0205ED40 8ffdffea
.loc_0205ED44:
	ldr      r0, [r4]                 ; 0205ED44 000094e5
	add      r1, r0, #0x1000          ; 0205ED48 011a80e2
	ldr      sl, [r1, #0xa44]         ; 0205ED4C 44aa91e5
	cmp      sl, #0                   ; 0205ED50 00005ae3
	bne      .loc_0205ED5C            ; 0205ED54 0000001a
	b        .loc_0205E38C            ; 0205ED58 8bfdffea
.loc_0205ED5C:
	mov      r0, sl                   ; 0205ED5C 0a00a0e1
	bl       Strlen                   ; 0205ED60 24fffeeb
	add      r1, r0, #1               ; 0205ED64 011080e2
	mov      r0, #0                   ; 0205ED68 0000a0e3
	blx      r5                       ; 0205ED6C 35ff2fe1
	ldr      r1, [r4, #4]             ; 0205ED70 041094e5
	add      r1, r1, #0x1000          ; 0205ED74 011a81e2
	str      r0, [r1, #0x118]         ; 0205ED78 180181e5
	ldr      r0, [r4, #4]             ; 0205ED7C 040094e5
	add      r0, r0, #0x1000          ; 0205ED80 010a80e2
	ldr      r0, [r0, #0x118]         ; 0205ED84 180190e5
	str      r0, [sp]                 ; 0205ED88 00008de5
	cmp      r0, #0                   ; 0205ED8C 000050e3
	bne      .loc_0205ED98            ; 0205ED90 0000001a
	b        .loc_0205E654            ; 0205ED94 2efeffea
.loc_0205ED98:
	mov      r0, sl                   ; 0205ED98 0a00a0e1
	bl       Strlen                   ; 0205ED9C 15fffeeb
	mov      r2, r0                   ; 0205EDA0 0020a0e1
	ldr      r0, [sp]                 ; 0205EDA4 00009de5
	mov      r1, sl                   ; 0205EDA8 0a10a0e1
	add      r2, r2, #1               ; 0205EDAC 012082e2
	bl       Memcpy_0201EADC          ; 0205EDB0 49fffeeb
	ldr      r0, [r4]                 ; 0205EDB4 000094e5
	bl       Sub_0205D388             ; 0205EDB8 72f9ffeb
	mov      r0, fp                   ; 0205EDBC 0b00a0e1
	bl       Sub_02005934             ; 0205EDC0 db9afeeb
	b        .loc_0205E268            ; 0205EDC4 27fdffea
.loc_0205EDC8:
	cmp      r7, #0                   ; 0205EDC8 000057e3
	beq      .loc_0205EDE0            ; 0205EDCC 0300000a
	mov      r0, #0                   ; 0205EDD0 0000a0e3
	mov      r1, r7                   ; 0205EDD4 0710a0e1
	mov      r2, r0                   ; 0205EDD8 0020a0e1
	blx      r6                       ; 0205EDDC 36ff2fe1
.loc_0205EDE0:
	cmp      r8, #0                   ; 0205EDE0 000058e3
	beq      .loc_0205EDF8            ; 0205EDE4 0300000a
	mov      r0, #0                   ; 0205EDE8 0000a0e3
	mov      r1, r8                   ; 0205EDEC 0810a0e1
	mov      r2, r0                   ; 0205EDF0 0020a0e1
	blx      r6                       ; 0205EDF4 36ff2fe1
.loc_0205EDF8:
	cmp      sb, #0                   ; 0205EDF8 000059e3
	addeq    sp, sp, #0x290           ; 0205EDFC 29de8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205EE00 f88fbd08
	mov      r0, #0                   ; 0205EE04 0000a0e3
	mov      r1, sb                   ; 0205EE08 0910a0e1
	mov      r2, r0                   ; 0205EE0C 0020a0e1
	blx      r6                       ; 0205EE10 36ff2fe1
	add      sp, sp, #0x290           ; 0205EE14 29de8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205EE18 f88fbde8
	.word    0x02168E44          ; 0205EE1C
	.word    0x00009C40          ; 0205EE20
	.word    0x021504FC          ; 0205EE24
	.word    0x02168E74          ; 0205EE28
	.word    0x0215C1E0          ; 0205EE2C
	; ptr to string "httpresult"
	.word    0x02150528          ; 0205EE30
	.word    0x02160034          ; 0205EE34
	.word    0x0000012E          ; 0205EE38
	.word    0x02150180          ; 0205EE3C
	.word    0x00004E20          ; 0205EE40
	; ptr to string "https://nas.nintendowifi.net/ac"
	.word    0x02150534          ; 0205EE44
	; ptr to string "action"
	.word    0x02150554          ; 0205EE48
	; ptr to string "message"
	.word    0x0215055C          ; 0205EE4C
	; ptr to string "HotSpotResponse"
	.word    0x02150564          ; 0205EE50
	.word    0x02168E90          ; 0205EE54
	.word    0xFFFFA4FA          ; 0205EE58
	; ptr to string "parse"
	.word    0x02150574          ; 0205EE5C
	; ptr to string "HTML"
	.word    0x0215057C          ; 0205EE60
	; ptr to string "returncd"
	.word    0x02150584          ; 0205EE64
	.word    0x02150590          ; 0205EE68
	; ptr to string "data"
	.word    0x02150594          ; 0205EE6C
	; ptr to string "wait"
	.word    0x0215059C          ; 0205EE70
	.word    0x0002BF20          ; 0205EE74
	.word    0x0001D4C0          ; 0205EE78


GamespySub_0205EE7C::
; General logic (not yet identified)
; arm at 0x0205EE7C, 0x40 bytes
; calls: Sub_02005E8C, Thunk_02005EDC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205EE7C 38402de9
	ldr      r4, [pc, #0x30]          ; 0205EE80 30409fe5
	mov      r5, r0                   ; 0205EE84 0050a0e1
	ldr      r0, [r4, #4]             ; 0205EE88 040094e5
	add      r0, r0, #0x1dc           ; 0205EE8C 770f80e2
	add      r0, r0, #0x1000          ; 0205EE90 010a80e2
	bl       Sub_02005E8C             ; 0205EE94 fc9bfeeb
	ldr      r0, [r4, #4]             ; 0205EE98 040094e5
	add      r0, r0, #0x1000          ; 0205EE9C 010a80e2
	str      r5, [r0]                 ; 0205EEA0 005080e5
	ldr      r0, [r4, #4]             ; 0205EEA4 040094e5
	add      r0, r0, #0x1dc           ; 0205EEA8 770f80e2
	add      r0, r0, #0x1000          ; 0205EEAC 010a80e2
	bl       Thunk_02005EDC           ; 0205EEB0 099cfeeb
	pop      {r3, r4, r5, pc}         ; 0205EEB4 3880bde8
	.word    0x02168E44          ; 0205EEB8


Sub_0205EEBC::
; References strings: "wregion" | "wenc" | "UTF-16LE"
; Contains a loop
; arm at 0x0205EEBC, 0x41C bytes
; calls: Strlen_020201D4, MiCpuFill8, Thunk_020612F4, Memcpy_0201EADC, Memcpy_0201ECDC, MiCpuCopy8, WifiNet_0205CC00, Sub_0205C5E0 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0205EEBC f84f2de9
	sub      sp, sp, #0xb0            ; 0205EEC0 b0d04de2
	mov      sb, r1                   ; 0205EEC4 0190a0e1
	movs     sl, r0                   ; 0205EEC8 00a0b0e1
	mov      fp, r2                   ; 0205EECC 02b0a0e1
	mov      r8, r3                   ; 0205EED0 0380a0e1
	ldr      r4, [pc, #0x3bc]         ; 0205EED4 bc439fe5
	mov      r7, #0                   ; 0205EED8 0070a0e3
	cmpne    sb, #0                   ; 0205EEDC 00005913
	ble      .loc_0205EF00            ; 0205EEE0 060000da
	cmp      sb, #0x32                ; 0205EEE4 320059e3
	bgt      .loc_0205EF00            ; 0205EEE8 040000ca
	ldr      r0, [sp, #0xd8]          ; 0205EEEC d8009de5
	cmp      r0, #0                   ; 0205EEF0 000050e3
	ldrne    r0, [sp, #0xdc]          ; 0205EEF4 dc009d15
	cmpne    r0, #0                   ; 0205EEF8 00005013
	bne      .loc_0205EF0C            ; 0205EEFC 0200001a
.loc_0205EF00:
	add      sp, sp, #0xb0            ; 0205EF00 b0d08de2
	mov      r0, #0                   ; 0205EF04 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205EF08 f88fbde8
.loc_0205EF0C:
	mov      r5, r7                   ; 0205EF0C 0750a0e1
	mov      r6, r7                   ; 0205EF10 0760a0e1
	cmp      sb, #0                   ; 0205EF14 000059e3
	ble      .loc_0205EF38            ; 0205EF18 060000da
.loc_0205EF1C:
	ldr      r0, [sl, r6, lsl #2]     ; 0205EF1C 06019ae7
	bl       Strlen_020201D4          ; 0205EF20 ab04ffeb
	add      r0, r0, #1               ; 0205EF24 010080e2
	add      r6, r6, #1               ; 0205EF28 016086e2
	cmp      r6, sb                   ; 0205EF2C 090056e1
	add      r5, r5, r0               ; 0205EF30 005085e0
	blt      .loc_0205EF1C            ; 0205EF34 f8ffffba
.loc_0205EF38:
	sub      r0, r5, #1               ; 0205EF38 010045e2
	cmp      r0, #0                   ; 0205EF3C 000050e3
	ble      .loc_0205EF4C            ; 0205EF40 010000da
	cmp      r0, #0x1f4               ; 0205EF44 7d0f50e3
	ble      .loc_0205EF58            ; 0205EF48 020000da
.loc_0205EF4C:
	add      sp, sp, #0xb0            ; 0205EF4C b0d08de2
	mov      r0, #0                   ; 0205EF50 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205EF54 f88fbde8
.loc_0205EF58:
	ldr      r0, [r4]                 ; 0205EF58 000094e5
	cmp      r0, #0                   ; 0205EF5C 000050e3
	addne    sp, sp, #0xb0            ; 0205EF60 b0d08d12
	movne    r0, #0                   ; 0205EF64 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205EF68 f88fbd18
	ldr      r0, [sp, #0xd8]          ; 0205EF6C d8009de5
	mov      r1, #0                   ; 0205EF70 0010a0e3
	mov      r2, sb                   ; 0205EF74 0920a0e1
	bl       MiCpuFill8               ; 0205EF78 02a4feeb
	ldr      r6, [pc, #0x318]         ; 0205EF7C 18639fe5
	mov      r0, #0                   ; 0205EF80 0000a0e3
	mov      r1, r6                   ; 0205EF84 0610a0e1
	bl       Thunk_020612F4           ; 0205EF88 d90800eb
	str      r0, [r4]                 ; 0205EF8C 000084e5
	cmp      r0, #0                   ; 0205EF90 000050e3
	beq      .loc_0205F238            ; 0205EF94 a700000a
	mov      r1, #0                   ; 0205EF98 0010a0e3
	mov      r2, r6                   ; 0205EF9C 0620a0e1
	bl       MiCpuFill8               ; 0205EFA0 f8a3feeb
	ldr      r1, [r4]                 ; 0205EFA4 001094e5
	add      r0, sp, #0x1c            ; 0205EFA8 1c008de2
	add      r3, r1, #0x1000          ; 0205EFAC 013a81e2
	mov      r1, #0                   ; 0205EFB0 0010a0e3
	mov      r2, r1                   ; 0205EFB4 0120a0e1
	str      r2, [r3, #0xc50]         ; 0205EFB8 502c83e5
	mov      r2, #0x94                ; 0205EFBC 9420a0e3
	bl       MiCpuFill8               ; 0205EFC0 f0a3feeb
	ldr      r0, [r4]                 ; 0205EFC4 000094e5
	ldr      r1, [sp, #0xd8]          ; 0205EFC8 d8109de5
	add      r0, r0, #0x1000          ; 0205EFCC 010a80e2
	str      r1, [r0, #0xd58]         ; 0205EFD0 581d80e5
	ldr      r0, [r4]                 ; 0205EFD4 000094e5
	ldr      r2, [sp, #0xdc]          ; 0205EFD8 dc209de5
	add      r0, r0, #0x1000          ; 0205EFDC 010a80e2
	str      r2, [r0, #0xd5c]         ; 0205EFE0 5c2d80e5
	ldr      r0, [r4]                 ; 0205EFE4 000094e5
	; ptr 0x02150180
	ldr      r1, [pc, #0x2b0]         ; 0205EFE8 b0129fe5
	add      r0, r0, #0x1000          ; 0205EFEC 010a80e2
	str      sb, [r0, #0xd60]         ; 0205EFF0 609d80e5
	ldr      r0, [r4]                 ; 0205EFF4 000094e5
	ldr      r1, [r1]                 ; 0205EFF8 001091e5
	add      r0, r0, #0x54            ; 0205EFFC 540080e2
	mov      r2, #0x100               ; 0205F000 012ca0e3
	add      r0, r0, #0x1c00          ; 0205F004 070b80e2
	bl       Memcpy_0201EADC          ; 0205F008 b3fefeeb
	ldr      r0, [r4]                 ; 0205F00C 000094e5
	; ptr 0x02150600
	ldr      r1, [pc, #0x28c]         ; 0205F010 8c129fe5
	add      r2, r0, #0x1000          ; 0205F014 012a80e2
	mov      r0, #0                   ; 0205F018 0000a0e3
	strb     r0, [r2, #0xd54]         ; 0205F01C 540dc2e5
	ldr      r0, [r4]                 ; 0205F020 000094e5
	add      r0, r0, #0x54            ; 0205F024 540080e2
	add      r0, r0, #0x1c00          ; 0205F028 070b80e2
	bl       Memcpy_0201ECDC          ; 0205F02C 2afffeeb
	movs     r1, r0                   ; 0205F030 0010b0e1
	beq      .loc_0205F238            ; 0205F034 7f00000a
	; ptr 0x02150608
	ldr      r0, [pc, #0x268]         ; 0205F038 68029fe5
	mov      r2, #4                   ; 0205F03C 0420a0e3
	bl       MiCpuCopy8               ; 0205F040 2ea4feeb
	ldr      r0, [r4]                 ; 0205F044 000094e5
	; func pointer
	ldr      r3, [pc, #0x25c]         ; 0205F048 5c329fe5
	add      r1, r0, #0x54            ; 0205F04C 541080e2
	add      r1, r1, #0x1c00          ; 0205F050 071b81e2
	str      r1, [sp]                 ; 0205F054 00108de5
	mov      r1, #0                   ; 0205F058 0010a0e3
	; func pointer
	ldr      r2, [pc, #0x24c]         ; 0205F05C 4c229fe5
	mov      r4, #0x400               ; 0205F060 014ba0e3
	str      r4, [sp, #8]             ; 0205F064 08408de5
	str      r1, [sp, #4]             ; 0205F068 04108de5
	str      r1, [sp, #0x14]          ; 0205F06C 14108de5
	cmp      r8, #0                   ; 0205F070 000058e3
	ldrle    r1, [pc, #0x238]         ; 0205F074 38129fd5
	str      r3, [sp, #0xc]           ; 0205F078 0c308de5
	strle    r1, [sp, #0x18]          ; 0205F07C 18108dd5
	add      r1, sp, #0               ; 0205F080 00108de2
	str      r2, [sp, #0x10]          ; 0205F084 10208de5
	strgt    r8, [sp, #0x18]          ; 0205F088 18808dc5
	ldr      r4, [pc, #0x204]         ; 0205F08C 04429fe5
	bl       WifiNet_0205CC00         ; 0205F090 daf6ffeb
	cmp      r0, #0                   ; 0205F094 000050e3
	bne      .loc_0205F238            ; 0205F098 6600001a
	ldr      r0, [r4]                 ; 0205F09C 000094e5
	add      r8, sp, #0x1c            ; 0205F0A0 1c808de2
	add      r1, r0, #0x1000          ; 0205F0A4 011a80e2
	mov      r6, #1                   ; 0205F0A8 0160a0e3
	mov      r0, r8                   ; 0205F0AC 0800a0e1
	str      r6, [r1, #0xc50]         ; 0205F0B0 506c81e5
	bl       Sub_0205C5E0             ; 0205F0B4 49f5ffeb
	cmp      r0, #0                   ; 0205F0B8 000050e3
	beq      .loc_0205F238            ; 0205F0BC 5d00000a
	ldr      r1, [pc, #0x1f0]         ; 0205F0C0 f0119fe5
	ldr      r0, [r4]                 ; 0205F0C4 000094e5
	ldr      r2, [r1]                 ; 0205F0C8 002091e5
	mov      r1, r8                   ; 0205F0CC 0810a0e1
	bl       WifiNet_0205C8AC         ; 0205F0D0 f5f5ffeb
	cmp      r0, #0                   ; 0205F0D4 000050e3
	beq      .loc_0205F238            ; 0205F0D8 5600000a
	ldr      r0, [r4]                 ; 0205F0DC 000094e5
	ldr      r2, [sp, #0xe0]          ; 0205F0E0 e0209de5
	; string "wregion"
	ldr      r1, [pc, #0x1d0]         ; 0205F0E4 d0119fe5
	mov      r3, r6                   ; 0205F0E8 0630a0e1
	bl       Format_0205D5D0          ; 0205F0EC 37f9ffeb
	cmp      r0, #0                   ; 0205F0F0 000050e3
	bne      .loc_0205F238            ; 0205F0F4 4f00001a
	ldr      r0, [r4]                 ; 0205F0F8 000094e5
	; string "wenc"
	ldr      r1, [pc, #0x1bc]         ; 0205F0FC bc119fe5
	; string "UTF-16LE"
	ldr      r2, [pc, #0x1bc]         ; 0205F100 bc219fe5
	mov      r3, #8                   ; 0205F104 0830a0e3
	bl       Format_0205D5D0          ; 0205F108 30f9ffeb
	cmp      r0, #0                   ; 0205F10C 000050e3
	bne      .loc_0205F238            ; 0205F110 4800001a
	cmp      fp, #0                   ; 0205F114 00005be3
	mov      r6, r4                   ; 0205F118 0460a0e1
	beq      .loc_0205F13C            ; 0205F11C 0600000a
	ldr      r0, [r4]                 ; 0205F120 000094e5
	; string "wtype"
	ldr      r1, [pc, #0x19c]         ; 0205F124 9c119fe5
	mov      r2, fp                   ; 0205F128 0b20a0e1
	mov      r3, #4                   ; 0205F12C 0430a0e3
	bl       Format_0205D5D0          ; 0205F130 26f9ffeb
	cmp      r0, #0                   ; 0205F134 000050e3
	bne      .loc_0205F238            ; 0205F138 3e00001a
.loc_0205F13C:
	ldr      r0, [r6]                 ; 0205F13C 000096e5
	; string "&wtype="
	ldr      r1, [pc, #0x184]         ; 0205F140 84119fe5
	bl       Sub_0205D6D8             ; 0205F144 63f9ffeb
	cmp      r0, #0                   ; 0205F148 000050e3
	bne      .loc_0205F238            ; 0205F14C 3900001a
	mov      r6, #0                   ; 0205F150 0060a0e3
	mov      r0, r6                   ; 0205F154 0600a0e1
	lsl      r1, r5, #1               ; 0205F158 8510a0e1
	bl       Thunk_020612F4           ; 0205F15C 640800eb
	movs     r7, r0                   ; 0205F160 0070b0e1
	beq      .loc_0205F238            ; 0205F164 3300000a
	mov      r8, r6                   ; 0205F168 0680a0e1
	cmp      sb, #0                   ; 0205F16C 000059e3
	ble      .loc_0205F1B4            ; 0205F170 0f0000da
	sub      r4, r5, #1               ; 0205F174 014045e2
	mov      fp, #9                   ; 0205F178 09b0a0e3
.loc_0205F17C:
	ldr      r1, [sl, r8, lsl #2]     ; 0205F17C 08119ae7
	add      r0, r7, r6, lsl #1       ; 0205F180 860087e0
	bl       Memcpy_020201F0          ; 0205F184 1904ffeb
	ldr      r0, [sl, r8, lsl #2]     ; 0205F188 08019ae7
	bl       Strlen_020201D4          ; 0205F18C 1004ffeb
	add      r1, r6, r0               ; 0205F190 001086e0
	cmp      r1, r4                   ; 0205F194 040051e1
	bge      .loc_0205F1B4            ; 0205F198 050000aa
	lsl      r0, r1, #1               ; 0205F19C 8100a0e1
	add      r8, r8, #1               ; 0205F1A0 018088e2
	strh     fp, [r7, r0]             ; 0205F1A4 b0b087e1
	cmp      r8, sb                   ; 0205F1A8 090058e1
	add      r6, r1, #1               ; 0205F1AC 016081e2
	blt      .loc_0205F17C            ; 0205F1B0 f1ffffba
.loc_0205F1B4:
	ldr      r4, [pc, #0xdc]          ; 0205F1B4 dc409fe5
	sub      r3, r5, #1               ; 0205F1B8 013045e2
	ldr      r0, [r4]                 ; 0205F1BC 000094e5
	; string "words"
	ldr      r1, [pc, #0x108]         ; 0205F1C0 08119fe5
	mov      r2, r7                   ; 0205F1C4 0720a0e1
	lsl      r3, r3, #1               ; 0205F1C8 8330a0e1
	mov      r5, #0                   ; 0205F1CC 0050a0e3
	bl       Format_0205D5D0          ; 0205F1D0 fef8ffeb
	cmp      r0, #0                   ; 0205F1D4 000050e3
	bne      .loc_0205F238            ; 0205F1D8 1600001a
	mov      r0, r5                   ; 0205F1DC 0500a0e1
	mov      r1, r7                   ; 0205F1E0 0710a0e1
	mov      r2, r5                   ; 0205F1E4 0520a0e1
	bl       Sub_02061338             ; 0205F1E8 520800eb
	ldr      r0, [r4]                 ; 0205F1EC 000094e5
	mov      r7, r5                   ; 0205F1F0 0570a0e1
	bl       Sub_0205CD10             ; 0205F1F4 c5f6ffeb
	cmp      r0, #0                   ; 0205F1F8 000050e3
	bne      .loc_0205F238            ; 0205F1FC 0d00001a
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0xcc]          ; 0205F200 cc009fe5
	ldr      r0, [r0, #4]             ; 0205F204 040090e5
	bl       Thunk_0200592C           ; 0205F208 c799feeb
	mov      r1, r0                   ; 0205F20C 0010a0e1
	ldr      r0, [r4]                 ; 0205F210 000094e5
	sub      r1, r1, #1               ; 0205F214 011041e2
	bl       Sub_0205CDAC             ; 0205F218 e3f6ffeb
	ldr      r0, [r4]                 ; 0205F21C 000094e5
	add      r0, r0, #0x1000          ; 0205F220 010a80e2
	ldr      r0, [r0, #0xbe0]         ; 0205F224 e00b90e5
	cmp      r0, #0                   ; 0205F228 000050e3
	addne    sp, sp, #0xb0            ; 0205F22C b0d08d12
	movne    r0, #1                   ; 0205F230 0100a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205F234 f88fbd18
.loc_0205F238:
	cmp      r7, #0                   ; 0205F238 000057e3
	ldr      r4, [pc, #0x54]          ; 0205F23C 54409fe5
	mov      r5, #0                   ; 0205F240 0050a0e3
	beq      .loc_0205F258            ; 0205F244 0300000a
	mov      r0, r5                   ; 0205F248 0500a0e1
	mov      r1, r7                   ; 0205F24C 0710a0e1
	mov      r2, r0                   ; 0205F250 0020a0e1
	bl       Sub_02061338             ; 0205F254 370800eb
.loc_0205F258:
	ldr      r0, [r4]                 ; 0205F258 000094e5
	cmp      r0, #0                   ; 0205F25C 000050e3
	beq      .loc_0205F28C            ; 0205F260 0900000a
	add      r1, r0, #0x1000          ; 0205F264 011a80e2
	ldr      r1, [r1, #0xc50]         ; 0205F268 501c91e5
	cmp      r1, #1                   ; 0205F26C 010051e3
	bne      .loc_0205F278            ; 0205F270 0000001a
	bl       Sub_0205D388             ; 0205F274 43f8ffeb
.loc_0205F278:
	ldr      r1, [r4]                 ; 0205F278 001094e5
	mov      r0, r5                   ; 0205F27C 0500a0e1
	mov      r2, r5                   ; 0205F280 0520a0e1
	bl       Sub_02061338             ; 0205F284 2b0800eb
	str      r5, [r4]                 ; 0205F288 005084e5
.loc_0205F28C:
	mov      r0, #0                   ; 0205F28C 0000a0e3
	add      sp, sp, #0xb0            ; 0205F290 b0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205F294 f88fbde8
	.word    0x02168ED8          ; 0205F298
	.word    0x00001D64          ; 0205F29C
	.word    0x02150180          ; 0205F2A0
	.word    0x02150600          ; 0205F2A4
	.word    0x02150608          ; 0205F2A8
	; func pointer -> Thunk_0205F6D0
	.word    0x0205F6D0          ; 0205F2AC
	; func pointer -> Thunk_0205F6E0
	.word    0x0205F6E0          ; 0205F2B0
	.word    0x00002710          ; 0205F2B4
	.word    0x02168E58          ; 0205F2B8
	; ptr to string "wregion"
	.word    0x0215060C          ; 0205F2BC
	; ptr to string "wenc"
	.word    0x02150614          ; 0205F2C0
	; ptr to string "UTF-16LE"
	.word    0x0215061C          ; 0205F2C4
	; ptr to string "wtype"
	.word    0x02150628          ; 0205F2C8
	; ptr to string "&wtype="
	.word    0x02150630          ; 0205F2CC
	; ptr to string "words"
	.word    0x02150638          ; 0205F2D0
	.word    0x0215C1E0          ; 0205F2D4


Sub_0205F2D8::
; General logic (not yet identified)
; arm at 0x0205F2D8, 0x38 bytes
; calls: Sub_0205EEBC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0205F2D8 38402de9
	sub      sp, sp, #0x10            ; 0205F2DC 10d04de2
	ldr      r5, [pc, #0x24]          ; 0205F2E0 24509fe5
	ldr      r4, [sp, #0x20]          ; 0205F2E4 20409de5
	ldrsb    r5, [r5]                 ; 0205F2E8 d050d5e1
	ldr      lr, [sp, #0x24]          ; 0205F2EC 24e09de5
	add      ip, sp, #0xc             ; 0205F2F0 0cc08de2
	strb     r5, [sp, #0xc]           ; 0205F2F4 0c50cde5
	stm      sp, {r4, lr}             ; 0205F2F8 10408de8
	str      ip, [sp, #8]             ; 0205F2FC 08c08de5
	bl       Sub_0205EEBC             ; 0205F300 edfeffeb
	add      sp, sp, #0x10            ; 0205F304 10d08de2
	pop      {r3, r4, r5, pc}         ; 0205F308 3880bde8
	.word    0x02FFFE0F          ; 0205F30C


Sub_0205F310::
; Contains a loop
; arm at 0x0205F310, 0x118 bytes
; calls: Sub_02005698, Sub_020579FC, WifiNet_0205F428, Sub_020610DC, Sub_0205D388, Sub_02061338
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205F310 70402de9
	ldr      r0, [pc, #0xfc]          ; 0205F314 fc009fe5
	ldr      r1, [r0]                 ; 0205F318 001090e5
	cmp      r1, #0                   ; 0205F31C 000051e3
	addne    r0, r1, #0x1000          ; 0205F320 010a8112
	ldrne    r0, [r0, #0xbe0]         ; 0205F324 e00b9015
	cmpne    r0, #0                   ; 0205F328 00005013
	moveq    r0, #0                   ; 0205F32C 0000a003
	popeq    {r4, r5, r6, pc}         ; 0205F330 7080bd08
	add      r0, r1, #0x374           ; 0205F334 dd0f81e2
	add      r0, r0, #0x1800          ; 0205F338 060b80e2
	bl       Sub_02005698             ; 0205F33C d598feeb
	cmp      r0, #1                   ; 0205F340 010050e3
	bne      .loc_0205F3E4            ; 0205F344 2600001a
	bl       Sub_020579FC             ; 0205F348 abe1ffeb
	mov      r2, r0                   ; 0205F34C 0020a0e1
	cmp      r2, #0xff                ; 0205F350 ff0052e3
	beq      .loc_0205F360            ; 0205F354 0100000a
	cmp      r2, #0x63                ; 0205F358 630052e3
	bls      .loc_0205F364            ; 0205F35C 0000009a
.loc_0205F360:
	mov      r2, #0x63                ; 0205F360 6320a0e3
.loc_0205F364:
	ldr      r0, [pc, #0xac]          ; 0205F364 ac009fe5
	ldr      r0, [r0]                 ; 0205F368 000090e5
	add      r0, r0, #0x1000          ; 0205F36C 010a80e2
	ldr      r0, [r0, #0x20]          ; 0205F370 200090e5
	cmp      r0, #8                   ; 0205F374 080050e3
	addls    pc, pc, r0, lsl #2       ; 0205F378 00f18f90
	b        .loc_0205F3DC            ; 0205F37C 160000ea
.loc_0205F380:
	b        .loc_0205F3DC            ; 0205F380 150000ea
.loc_0205F384:
	b        .loc_0205F3DC            ; 0205F384 140000ea
.loc_0205F388:
	b        .loc_0205F3B8            ; 0205F388 0a0000ea
.loc_0205F38C:
	b        .loc_0205F3C8            ; 0205F38C 0d0000ea
.loc_0205F390:
	b        .loc_0205F3C8            ; 0205F390 0c0000ea
.loc_0205F394:
	b        .loc_0205F3DC            ; 0205F394 100000ea
.loc_0205F398:
	b        .loc_0205F3C8            ; 0205F398 0a0000ea
.loc_0205F39C:
	b        .loc_0205F3DC            ; 0205F39C 0e0000ea
.loc_0205F3A0:
	b        .loc_0205F3A4            ; 0205F3A0 ffffffea
.loc_0205F3A4:
	bl       WifiNet_0205F428         ; 0205F3A4 1f0000eb
	cmp      r0, #0                   ; 0205F3A8 000050e3
	moveq    r6, #3                   ; 0205F3AC 0360a003
	movne    r6, #2                   ; 0205F3B0 0260a013
	b        .loc_0205F3EC            ; 0205F3B4 0c0000ea
.loc_0205F3B8:
	ldr      r1, [pc, #0x5c]          ; 0205F3B8 5c109fe5
	mov      r0, #8                   ; 0205F3BC 0800a0e3
	sub      r1, r1, r2               ; 0205F3C0 021041e0
	b        .loc_0205F3D0            ; 0205F3C4 010000ea
.loc_0205F3C8:
	ldr      r1, [pc, #0x50]          ; 0205F3C8 50109fe5
.loc_0205F3CC:
	mov      r0, #0x12                ; 0205F3CC 1200a0e3
.loc_0205F3D0:
	bl       Sub_020610DC             ; 0205F3D0 410700eb
	mov      r6, #3                   ; 0205F3D4 0360a0e3
	b        .loc_0205F3EC            ; 0205F3D8 030000ea
.loc_0205F3DC:
	ldr      r1, [pc, #0x40]          ; 0205F3DC 40109fe5
	b        .loc_0205F3CC            ; 0205F3E0 f9ffffea
.loc_0205F3E4:
	mov      r0, #1                   ; 0205F3E4 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0205F3E8 7080bde8
.loc_0205F3EC:
	ldr      r4, [pc, #0x24]          ; 0205F3EC 24409fe5
	ldr      r0, [r4]                 ; 0205F3F0 000094e5
	bl       Sub_0205D388             ; 0205F3F4 e3f7ffeb
	mov      r5, #0                   ; 0205F3F8 0050a0e3
	ldr      r1, [r4]                 ; 0205F3FC 001094e5
	mov      r0, r5                   ; 0205F400 0500a0e1
	mov      r2, r5                   ; 0205F404 0520a0e1
	bl       Sub_02061338             ; 0205F408 ca0700eb
	mov      r0, r6                   ; 0205F40C 0600a0e1
	str      r5, [r4]                 ; 0205F410 005084e5
	pop      {r4, r5, r6, pc}         ; 0205F414 7080bde8
	.word    0x02168ED8          ; 0205F418
	.word    0xFFFF347C          ; 0205F41C
	.word    0xFFFF7F0E          ; 0205F420
	.word    0xFFFF7EFA          ; 0205F424


WifiNet_0205F428::
; References strings: "Date" | "httpresult" | "returncd"
; Contains a loop
; arm at 0x0205F428, 0x2A8 bytes, class: wifi_net
; calls: WifiNet_0205DB18, Sub_0205DDBC, Sub_02070B74, Sub_020201C0, Sub_0205DE10, Sub_020610DC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0205F428 f84f2de9
	sub      sp, sp, #0x58            ; 0205F42C 58d04de2
	; ptr 0x021505E0
	ldr      r6, [pc, #0x274]         ; 0205F430 74629fe5
	add      r5, sp, #0x38            ; 0205F434 38508de2
	ldm      r6!, {r0, r1, r2, r3}    ; 0205F438 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 0205F43C 0f00a5e8
	ldr      r4, [pc, #0x268]         ; 0205F440 68429fe5
	mov      r8, #0                   ; 0205F444 0080a0e3
	ldm      r6, {r0, r1, r2, r3}     ; 0205F448 0f0096e8
	stm      r5, {r0, r1, r2, r3}     ; 0205F44C 0f0085e8
	ldr      sl, [r4]                 ; 0205F450 00a094e5
	mov      r1, r8                   ; 0205F454 0810a0e1
	mov      r0, sl                   ; 0205F458 0a00a0e1
	mov      fp, r8                   ; 0205F45C 08b0a0e1
	bl       WifiNet_0205DB18         ; 0205F460 acf9ffeb
	cmp      r0, #0                   ; 0205F464 000050e3
	beq      .loc_0205F694            ; 0205F468 8900000a
	; string "Date"
	ldr      r1, [pc, #0x240]         ; 0205F46C 40129fe5
	mov      r0, sl                   ; 0205F470 0a00a0e1
	bl       Sub_0205DDBC             ; 0205F474 50faffeb
	cmp      r0, #0                   ; 0205F478 000050e3
	beq      .loc_0205F484            ; 0205F47C 0000000a
	bl       Sub_02070B74             ; 0205F480 bb4500eb
.loc_0205F484:
	; string "httpresult"
	ldr      r1, [pc, #0x22c]         ; 0205F484 2c129fe5
	mov      r0, sl                   ; 0205F488 0a00a0e1
	bl       Sub_0205DDBC             ; 0205F48C 4afaffeb
	cmp      r0, #0                   ; 0205F490 000050e3
	beq      .loc_0205F694            ; 0205F494 7e00000a
	bl       Sub_020201C0             ; 0205F498 4803ffeb
	ldr      r4, [pc, #0x218]         ; 0205F49C 18429fe5
	ldr      r1, [r4]                 ; 0205F4A0 001094e5
	cmp      r1, #0x22                ; 0205F4A4 220051e3
	beq      .loc_0205F694            ; 0205F4A8 7900000a
	cmp      r0, #0xc8                ; 0205F4AC c80050e3
	bne      .loc_0205F694            ; 0205F4B0 7700001a
	add      r5, sp, #0               ; 0205F4B4 00508de2
	; string "returncd"
	ldr      r1, [pc, #0x200]         ; 0205F4B8 00129fe5
	mov      r0, sl                   ; 0205F4BC 0a00a0e1
	mov      r2, r5                   ; 0205F4C0 0520a0e1
	mov      r3, #4                   ; 0205F4C4 0430a0e3
	bl       Sub_0205DE10             ; 0205F4C8 50faffeb
	cmp      r0, #0                   ; 0205F4CC 000050e3
	ble      .loc_0205F694            ; 0205F4D0 6f0000da
	mov      r0, r5                   ; 0205F4D4 0500a0e1
	bl       Sub_020201C0             ; 0205F4D8 3803ffeb
	ldr      r1, [r4]                 ; 0205F4DC 001094e5
	mov      r2, r0                   ; 0205F4E0 0020a0e1
	cmp      r1, #0x22                ; 0205F4E4 220051e3
	beq      .loc_0205F694            ; 0205F4E8 6900000a
	cmp      r2, #1                   ; 0205F4EC 010052e3
	beq      .loc_0205F500            ; 0205F4F0 0200000a
	cmp      r2, #0x64                ; 0205F4F4 640052e3
	blt      .loc_0205F51C            ; 0205F4F8 070000ba
	beq      .loc_0205F51C            ; 0205F4FC 0600000a
.loc_0205F500:
	ldr      r1, [pc, #0x1bc]         ; 0205F500 bc119fe5
	mov      r0, #0x11                ; 0205F504 1100a0e3
	sub      r1, r1, r2               ; 0205F508 021041e0
	bl       Sub_020610DC             ; 0205F50C f20600eb
	add      sp, sp, #0x58            ; 0205F510 58d08de2
	mov      r0, #0                   ; 0205F514 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205F518 f88fbde8
.loc_0205F51C:
	mov      sb, #0                   ; 0205F51C 0090a0e3
	add      r6, sp, #4               ; 0205F520 04608de2
	mov      r5, #0x33                ; 0205F524 3350a0e3
	mov      r4, #1                   ; 0205F528 0140a0e3
	add      r7, sp, #0x38            ; 0205F52C 38708de2
.loc_0205F530:
	ldr      r1, [r7, sb, lsl #2]     ; 0205F530 091197e7
	cmp      r1, #0                   ; 0205F534 000051e3
	beq      .loc_0205F5BC            ; 0205F538 1f00000a
	mov      r0, sl                   ; 0205F53C 0a00a0e1
	mov      r2, r6                   ; 0205F540 0620a0e1
	mov      r3, r5                   ; 0205F544 0530a0e1
	bl       Sub_0205DE10             ; 0205F548 30faffeb
	cmp      r0, #0                   ; 0205F54C 000050e3
	blt      .loc_0205F694            ; 0205F550 4f0000ba
	beq      .loc_0205F5BC            ; 0205F554 1800000a
	ldr      r1, [pc, #0x150]         ; 0205F558 50119fe5
	mov      r8, r4                   ; 0205F55C 0480a0e1
	ldr      r2, [r1]                 ; 0205F560 002091e5
	add      r3, r2, #0x1000          ; 0205F564 013a82e2
	ldr      ip, [r3, #0xd60]         ; 0205F568 60cd93e5
	cmp      r0, ip                   ; 0205F56C 0c0050e1
	blt      .loc_0205F694            ; 0205F570 470000ba
	mov      r3, fp                   ; 0205F574 0b30a0e1
	cmp      ip, #0                   ; 0205F578 00005ce3
	ble      .loc_0205F5BC            ; 0205F57C 0e0000da
	lsl      r0, r4, sb               ; 0205F580 1409a0e1
	lsl      r0, r0, #0x18            ; 0205F584 000ca0e1
.loc_0205F588:
	ldrsb    ip, [r6, r3]             ; 0205F588 d3c096e1
	cmp      ip, #0x31                ; 0205F58C 31005ce3
	addeq    r2, r2, #0x1000          ; 0205F590 012a8202
	ldreq    r2, [r2, #0xd58]         ; 0205F594 582d9205
	ldrsbeq  ip, [r2, r3]             ; 0205F598 d3c09201
	orreq    ip, ip, r0, asr #24      ; 0205F59C 40cc8c01
	strbeq   ip, [r2, r3]             ; 0205F5A0 03c0c207
	ldr      r2, [r1]                 ; 0205F5A4 002091e5
	add      r3, r3, #1               ; 0205F5A8 013083e2
	add      ip, r2, #0x1000          ; 0205F5AC 01ca82e2
	ldr      ip, [ip, #0xd60]         ; 0205F5B0 60cd9ce5
	cmp      r3, ip                   ; 0205F5B4 0c0053e1
	blt      .loc_0205F588            ; 0205F5B8 f2ffffba
.loc_0205F5BC:
	add      sb, sb, #1               ; 0205F5BC 019089e2
	cmp      sb, #7                   ; 0205F5C0 070059e3
	blo      .loc_0205F530            ; 0205F5C4 d9ffff3a
	add      r4, sp, #4               ; 0205F5C8 04408de2
	; string "prwords"
	ldr      r1, [pc, #0xf4]          ; 0205F5CC f4109fe5
	mov      r0, sl                   ; 0205F5D0 0a00a0e1
	mov      r2, r4                   ; 0205F5D4 0420a0e1
	mov      r3, #0x33                ; 0205F5D8 3330a0e3
	bl       Sub_0205DE10             ; 0205F5DC 0bfaffeb
	cmp      r0, #0                   ; 0205F5E0 000050e3
	blt      .loc_0205F694            ; 0205F5E4 2a0000ba
	beq      .loc_0205F694            ; 0205F5E8 2900000a
	ldr      r3, [pc, #0xbc]          ; 0205F5EC bc309fe5
	ldr      r1, [r3]                 ; 0205F5F0 001093e5
	add      r1, r1, #0x1000          ; 0205F5F4 011a81e2
	ldr      r2, [r1, #0xd60]         ; 0205F5F8 602d91e5
	cmp      r0, r2                   ; 0205F5FC 020050e1
	blt      .loc_0205F694            ; 0205F600 230000ba
	ldr      r1, [r1, #0xd5c]         ; 0205F604 5c1d91e5
	mov      r0, #0                   ; 0205F608 0000a0e3
	str      r0, [r1]                 ; 0205F60C 000081e5
	ldr      r6, [r3]                 ; 0205F610 006093e5
	add      r1, r6, #0x1000          ; 0205F614 011a86e2
	ldr      r1, [r1, #0xd60]         ; 0205F618 601d91e5
	cmp      r1, #0                   ; 0205F61C 000051e3
	ble      .loc_0205F688            ; 0205F620 180000da
	mov      r5, #1                   ; 0205F624 0150a0e3
	mvn      r2, #0x7f                ; 0205F628 7f20e0e3
.loc_0205F62C:
	ldrsb    r1, [r4, r0]             ; 0205F62C d01094e1
	cmp      r1, #0x31                ; 0205F630 310051e3
	bne      .loc_0205F670            ; 0205F634 0d00001a
	add      r1, r6, #0x1000          ; 0205F638 011a86e2
	ldr      r6, [r1, #0xd5c]         ; 0205F63C 5c6d91e5
	cmp      r8, #0                   ; 0205F640 000058e3
	ldr      r1, [r6]                 ; 0205F644 001096e5
	add      r1, r1, #1               ; 0205F648 011081e2
	str      r1, [r6]                 ; 0205F64C 001086e5
	ldr      r1, [r3]                 ; 0205F650 001093e5
	add      r1, r1, #0x1000          ; 0205F654 011a81e2
	ldrne    r6, [r1, #0xd58]         ; 0205F658 586d9115
	ldrsbne  r1, [r6, r0]             ; 0205F65C d0109611
	orrne    r1, r1, r2               ; 0205F660 02108111
	strbne   r1, [r6, r0]             ; 0205F664 0010c617
	ldreq    r1, [r1, #0xd58]         ; 0205F668 581d9105
	strbeq   r5, [r1, r0]             ; 0205F66C 0050c107
.loc_0205F670:
	ldr      r6, [r3]                 ; 0205F670 006093e5
	add      r0, r0, #1               ; 0205F674 010080e2
	add      r1, r6, #0x1000          ; 0205F678 011a86e2
	ldr      r1, [r1, #0xd60]         ; 0205F67C 601d91e5
	cmp      r0, r1                   ; 0205F680 010050e1
	blt      .loc_0205F62C            ; 0205F684 e8ffffba
.loc_0205F688:
	add      sp, sp, #0x58            ; 0205F688 58d08de2
	mov      r0, #1                   ; 0205F68C 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205F690 f88fbde8
.loc_0205F694:
	ldr      r1, [pc, #0x30]          ; 0205F694 30109fe5
	mov      r0, #0x11                ; 0205F698 1100a0e3
	bl       Sub_020610DC             ; 0205F69C 8e0600eb
	mov      r0, #0                   ; 0205F6A0 0000a0e3
	add      sp, sp, #0x58            ; 0205F6A4 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205F6A8 f88fbde8
	.word    0x021505E0          ; 0205F6AC
	.word    0x02168ED8          ; 0205F6B0
	; ptr to string "Date"
	.word    0x02150640          ; 0205F6B4
	; ptr to string "httpresult"
	.word    0x02150648          ; 0205F6B8
	.word    0x02160034          ; 0205F6BC
	; ptr to string "returncd"
	.word    0x02150654          ; 0205F6C0
	.word    0xFFFF7F18          ; 0205F6C4
	; ptr to string "prwords"
	.word    0x02150660          ; 0205F6C8
	.word    0xFFFF7F04          ; 0205F6CC


Thunk_0205F6D0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205F6D0, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0205F6D0 04c09fe5
	mov      r0, #0                   ; 0205F6D4 0000a0e3
	bx       ip                       ; 0205F6D8 1cff2fe1
	; func pointer -> Thunk_020612F4
	.word    0x020612F4          ; 0205F6DC


Thunk_0205F6E0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0205F6E0, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0205F6E0 04c09fe5
	mov      r0, #0                   ; 0205F6E4 0000a0e3
	bx       ip                       ; 0205F6E8 1cff2fe1
	; func pointer -> Sub_02061338
	.word    0x02061338          ; 0205F6EC


Sub_0205F6F0::
; Leaf function (calls nothing)
; arm at 0x0205F6F0, 0x14 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 0205F6F0 08c09fe5
	mov      r1, #0                   ; 0205F6F4 0010a0e3
	mov      r2, #3                   ; 0205F6F8 0320a0e3
	bx       ip                       ; 0205F6FC 1cff2fe1
	; func pointer -> Sub_0205F7C8
	.word    0x0205F7C8          ; 0205F700


Sub_0205F704::
; General logic (not yet identified)
; arm at 0x0205F704, 0xC4 bytes
; calls: MiCpuCopy8
; called from 8 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205F704 70402de9
	mov      r5, r0                   ; 0205F708 0050a0e1
	mov      r4, #6                   ; 0205F70C 0640a0e3
	ldr      r0, [pc, #0x9c]          ; 0205F710 9c009fe5
	mov      r1, r5                   ; 0205F714 0510a0e1
	mov      r2, r4                   ; 0205F718 0420a0e1
	bl       MiCpuCopy8               ; 0205F71C 77a2feeb
	ldr      r6, [pc, #0x90]          ; 0205F720 90609fe5
	ldr      r1, [r5, #4]             ; 0205F724 041095e5
	ldr      r2, [r5]                 ; 0205F728 002095e5
	sub      r0, r6, #0x800           ; 0205F72C 020b46e2
	and      ip, r2, r0               ; 0205F730 00c002e0
	and      lr, r1, r6               ; 0205F734 06e001e0
	ldr      r0, [pc, #0x7c]          ; 0205F738 7c009fe5
	stm      r5, {ip, lr}             ; 0205F73C 005085e8
	mov      r2, r4                   ; 0205F740 0420a0e1
	add      r1, r5, #8               ; 0205F744 081085e2
	bl       MiCpuCopy8               ; 0205F748 6ca2feeb
	ldr      r0, [r5, #8]             ; 0205F74C 080095e5
	ldr      r2, [r5, #0xc]           ; 0205F750 0c2095e5
	lsr      r3, r0, #3               ; 0205F754 a031a0e1
	and      r1, r6, r2, lsr #3       ; 0205F758 a21106e0
	str      r1, [r5, #0xc]           ; 0205F75C 0c1085e5
	orr      r3, r3, r2, lsl #29      ; 0205F760 823e83e1
	sub      r0, r6, #0x800           ; 0205F764 020b46e2
	and      r2, r3, r0               ; 0205F768 002003e0
	mov      r4, #2                   ; 0205F76C 0240a0e3
	str      r2, [r5, #8]             ; 0205F770 082085e5
	ldr      r0, [pc, #0x44]          ; 0205F774 44009fe5
	mov      r2, r4                   ; 0205F778 0420a0e1
	add      r1, r5, #0x10            ; 0205F77C 101085e2
	bl       MiCpuCopy8               ; 0205F780 5ea2feeb
	mov      r2, r4                   ; 0205F784 0420a0e1
	ldrh     r4, [r5, #0x10]          ; 0205F788 b041d5e1
	sub      r3, r6, #0x400           ; 0205F78C 013b46e2
	ldr      r0, [pc, #0x2c]          ; 0205F790 2c009fe5
	asr      r4, r4, #6               ; 0205F794 4443a0e1
	strh     r4, [r5, #0x10]          ; 0205F798 b041c5e1
	ldrh     r4, [r5, #0x10]          ; 0205F79C b041d5e1
	add      r1, r5, #0x12            ; 0205F7A0 121085e2
	and      r3, r4, r3               ; 0205F7A4 033004e0
	strh     r3, [r5, #0x10]          ; 0205F7A8 b031c5e1
	bl       MiCpuCopy8               ; 0205F7AC 53a2feeb
	pop      {r4, r5, r6, pc}         ; 0205F7B0 7080bde8
	.word    0x02168EEC          ; 0205F7B4
	.word    0x000007FF          ; 0205F7B8
	.word    0x02168EF1          ; 0205F7BC
	.word    0x02168EF6          ; 0205F7C0
	.word    0x02168EF8          ; 0205F7C4


Sub_0205F7C8::
; General logic (not yet identified)
; arm at 0x0205F7C8, 0x28 bytes
; calls: Sub_0205FF60
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0205F7C8 08402de9
	ldr      r3, [pc, #0x18]          ; 0205F7CC 18309fe5
	mov      ip, r0                   ; 0205F7D0 00c0a0e1
	ldr      r0, [r3, #8]             ; 0205F7D4 080093e5
	add      r0, r0, r1, lsl #8       ; 0205F7D8 010480e0
	lsl      r1, r2, #8               ; 0205F7DC 0214a0e1
	mov      r2, ip                   ; 0205F7E0 0c20a0e1
	bl       Sub_0205FF60             ; 0205F7E4 dd0100eb
	pop      {r3, pc}                 ; 0205F7E8 0880bde8
	.word    0x02168EE0          ; 0205F7EC


Sub_0205F7F0::
; General logic (not yet identified)
; arm at 0x0205F7F0, 0x40 bytes
; calls: Sub_0205FFF0, Sub_0206006C
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205F7F0 70402de9
	ldr      r3, [pc, #0x30]          ; 0205F7F4 30309fe5
	mov      r5, r1                   ; 0205F7F8 0150a0e1
	ldr      r1, [r3, #8]             ; 0205F7FC 081093e5
	mov      r6, r0                   ; 0205F800 0060a0e1
	mov      r4, r2                   ; 0205F804 0240a0e1
	mov      r2, r6                   ; 0205F808 0620a0e1
	add      r0, r1, r5, lsl #8       ; 0205F80C 050481e0
	mov      r1, #0x100               ; 0205F810 011ca0e3
	bl       Sub_0205FFF0             ; 0205F814 f50100eb
	mov      r0, r6                   ; 0205F818 0600a0e1
	mov      r1, r5                   ; 0205F81C 0510a0e1
	mov      r2, r4                   ; 0205F820 0420a0e1
	bl       Sub_0206006C             ; 0205F824 100200eb
	pop      {r4, r5, r6, pc}         ; 0205F828 7080bde8
	.word    0x02168EE0          ; 0205F82C


Sub_0205F830::
; Contains a loop
; arm at 0x0205F830, 0xB4 bytes
; calls: Sub_02060150, Memcpy_0201A46C, Sub_0205F7C8, CacheMpu_020076A4, MiCpuCopy8, Sub_0201A594, Sub_0205F7F0, Timing_020600B4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0205F830 f8432de9
	mov      sb, r1                   ; 0205F834 0190a0e1
	bl       Sub_02060150             ; 0205F838 440200eb
	ldr      r1, [pc, #0x98]          ; 0205F83C 98109fe5
	add      r0, sb, #0x200           ; 0205F840 020c89e2
	bl       Memcpy_0201A46C          ; 0205F844 08ebfeeb
	ldr      r6, [pc, #0x90]          ; 0205F848 90609fe5
	mov      r8, #0                   ; 0205F84C 0080a0e3
	mov      r5, #0xe                 ; 0205F850 0e50a0e3
	mov      r4, #0xfe                ; 0205F854 fe40a0e3
	mov      r7, #1                   ; 0205F858 0170a0e3
.loc_0205F85C:
	mov      r0, sb                   ; 0205F85C 0900a0e1
	mov      r1, r8                   ; 0205F860 0810a0e1
	mov      r2, r7                   ; 0205F864 0720a0e1
	bl       Sub_0205F7C8             ; 0205F868 d6ffffeb
	cmp      r0, #0                   ; 0205F86C 000050e3
	bne      .loc_0205F880            ; 0205F870 0200001a
	bl       CacheMpu_020076A4        ; 0205F874 8a9ffeeb
	mov      r0, #0                   ; 0205F878 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0205F87C f883bde8
.loc_0205F880:
	mov      r0, r6                   ; 0205F880 0600a0e1
	mov      r2, r5                   ; 0205F884 0520a0e1
	add      r1, sb, #0xf0            ; 0205F888 f01089e2
	bl       MiCpuCopy8               ; 0205F88C 1ba2feeb
	mov      r1, sb                   ; 0205F890 0910a0e1
	mov      r2, r4                   ; 0205F894 0420a0e1
	add      r0, sb, #0x200           ; 0205F898 020c89e2
	bl       Sub_0201A594             ; 0205F89C 3cebfeeb
	strh     r0, [sb, #0xfe]          ; 0205F8A0 be0fc9e1
.loc_0205F8A4:
	mov      r0, sb                   ; 0205F8A4 0900a0e1
	mov      r1, r8                   ; 0205F8A8 0810a0e1
	add      r2, sb, #0x100           ; 0205F8AC 012c89e2
	bl       Sub_0205F7F0             ; 0205F8B0 ceffffeb
	cmp      r0, #0                   ; 0205F8B4 000050e3
	beq      .loc_0205F8A4            ; 0205F8B8 f9ffff0a
	add      r8, r8, #1               ; 0205F8BC 018088e2
	cmp      r8, #2                   ; 0205F8C0 020058e3
	blt      .loc_0205F85C            ; 0205F8C4 e4ffffba
	bl       Timing_020600B4          ; 0205F8C8 f90100eb
	cmp      r0, #0                   ; 0205F8CC 000050e3
	movne    r0, #1                   ; 0205F8D0 0100a013
	moveq    r0, #0                   ; 0205F8D4 0000a003
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0205F8D8 f883bde8
	.word    0x0000A001          ; 0205F8DC
	.word    0x02168EEC          ; 0205F8E0


GamespySub_0205F8E4::
; General logic (not yet identified)
; arm at 0x0205F8E4, 0x44 bytes
; calls: Sub_0205FF60
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0205F8E4 10402de9
	mov      r4, r0                   ; 0205F8E8 0040a0e1
	mov      r0, #0x20                ; 0205F8EC 2000a0e3
	mov      r1, r0                   ; 0205F8F0 0010a0e1
	mov      r2, r4                   ; 0205F8F4 0420a0e1
	bl       Sub_0205FF60             ; 0205F8F8 980100eb
	cmp      r0, #0                   ; 0205F8FC 000050e3
	moveq    r0, #0                   ; 0205F900 0000a003
	popeq    {r4, pc}                 ; 0205F904 1080bd08
	ldrh     r2, [r4]                 ; 0205F908 b020d4e1
	ldr      r1, [pc, #0x10]          ; 0205F90C 10109fe5
	mov      r0, #1                   ; 0205F910 0100a0e3
	lsl      r2, r2, #3               ; 0205F914 8221a0e1
	sub      r2, r2, #0x400           ; 0205F918 012b42e2
	str      r2, [r1, #8]             ; 0205F91C 082081e5
	pop      {r4, pc}                 ; 0205F920 1080bde8
	.word    0x02168EE0          ; 0205F924


GamespySub_0205F928::
; Leaf function (calls nothing)
; arm at 0x0205F928, 0x14 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 0205F928 08c09fe5
	mov      r1, #0                   ; 0205F92C 0010a0e3
	mov      r2, #4                   ; 0205F930 0420a0e3
	bx       ip                       ; 0205F934 1cff2fe1
	; func pointer -> Sub_0205F7C8
	.word    0x0205F7C8          ; 0205F938


Timing_0205F93C::
; Contains a loop
; arm at 0x0205F93C, 0x5C bytes, class: timing
; calls: Sub_0205F7F0, Timing_020600B4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0205F93C f0412de9
	mov      r8, r0                   ; 0205F940 0080a0e1
	mov      r7, r1                   ; 0205F944 0170a0e1
	mov      r6, r2                   ; 0205F948 0260a0e1
	mov      r4, #0                   ; 0205F94C 0040a0e3
.loc_0205F950:
	ldr      r0, [r7, r4, lsl #2]     ; 0205F950 040197e7
	cmp      r0, #0                   ; 0205F954 000050e3
	beq      .loc_0205F978            ; 0205F958 0600000a
	add      r5, r8, r4, lsl #8       ; 0205F95C 045488e0
.loc_0205F960:
	mov      r0, r5                   ; 0205F960 0500a0e1
	mov      r1, r4                   ; 0205F964 0410a0e1
	mov      r2, r6                   ; 0205F968 0620a0e1
	bl       Sub_0205F7F0             ; 0205F96C 9fffffeb
	cmp      r0, #0                   ; 0205F970 000050e3
	beq      .loc_0205F960            ; 0205F974 f9ffff0a
.loc_0205F978:
	add      r4, r4, #1               ; 0205F978 014084e2
	cmp      r4, #4                   ; 0205F97C 040054e3
	blt      .loc_0205F950            ; 0205F980 f2ffffba
	bl       Timing_020600B4          ; 0205F984 ca0100eb
	cmp      r0, #0                   ; 0205F988 000050e3
	movne    r0, #1                   ; 0205F98C 0100a013
	moveq    r0, #0                   ; 0205F990 0000a003
	pop      {r4, r5, r6, r7, r8, pc} ; 0205F994 f081bde8


GamespySub_0205F998::
; Contains a loop
; arm at 0x0205F998, 0x64 bytes, class: timing
; calls: Sub_0201A594, Sub_0205F7F0, Timing_020600B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0205F998 f8402de9
	mov      r7, r0                   ; 0205F99C 0070a0e1
	mov      r5, #0                   ; 0205F9A0 0050a0e3
	mov      r4, #0xfe                ; 0205F9A4 fe40a0e3
.loc_0205F9A8:
	mov      r2, r4                   ; 0205F9A8 0420a0e1
	add      r0, r7, #0x500           ; 0205F9AC 050c87e2
	add      r1, r7, r5, lsl #8       ; 0205F9B0 051487e0
	bl       Sub_0201A594             ; 0205F9B4 f6eafeeb
	add      r1, r7, r5, lsl #8       ; 0205F9B8 051487e0
	strh     r0, [r1, #0xfe]          ; 0205F9BC be0fc1e1
	mov      r6, r1                   ; 0205F9C0 0160a0e1
.loc_0205F9C4:
	mov      r0, r6                   ; 0205F9C4 0600a0e1
	mov      r1, r5                   ; 0205F9C8 0510a0e1
	add      r2, r7, #0x400           ; 0205F9CC 012b87e2
	bl       Sub_0205F7F0             ; 0205F9D0 86ffffeb
	cmp      r0, #0                   ; 0205F9D4 000050e3
	beq      .loc_0205F9C4            ; 0205F9D8 f9ffff0a
	add      r5, r5, #1               ; 0205F9DC 015085e2
	cmp      r5, #4                   ; 0205F9E0 040055e3
	blt      .loc_0205F9A8            ; 0205F9E4 efffffba
	bl       Timing_020600B4          ; 0205F9E8 b10100eb
	cmp      r0, #0                   ; 0205F9EC 000050e3
	movne    r0, #1                   ; 0205F9F0 0100a013
	moveq    r0, #0                   ; 0205F9F4 0000a003
	pop      {r3, r4, r5, r6, r7, pc} ; 0205F9F8 f880bde8


GamespySub_0205F9FC::
; Leaf function (calls nothing)
; arm at 0x0205F9FC, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 0205F9FC 08109fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 0205FA00 08c09fe5
	mov      r2, #0xe                 ; 0205FA04 0e20a0e3
	bx       ip                       ; 0205FA08 1cff2fe1
	.word    0x02168EEC          ; 0205FA0C
	; func pointer -> MiCpuCopy8
	.word    0x02008100          ; 0205FA10


Memcpy_0205FA14::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0205FA14, 0x44 bytes, class: memcpy
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0205FA14 10402de9
	mov      ip, #0                   ; 0205FA18 00c0a0e3
	mov      r3, ip                   ; 0205FA1C 0c30a0e1
	mov      r2, ip                   ; 0205FA20 0c20a0e1
.loc_0205FA24:
	ldrb     r4, [r0, ip]             ; 0205FA24 0c40d0e7
	mov      lr, r2                   ; 0205FA28 02e0a0e1
.loc_0205FA2C:
	asr      r1, r4, lr               ; 0205FA2C 541ea0e1
	tst      r1, #1                   ; 0205FA30 010011e3
	add      lr, lr, #1               ; 0205FA34 01e08ee2
	addne    r3, r3, #1               ; 0205FA38 01308312
	cmp      lr, #8                   ; 0205FA3C 08005ee3
	blt      .loc_0205FA2C            ; 0205FA40 f9ffffba
	add      ip, ip, #1               ; 0205FA44 01c08ce2
	cmp      ip, #4                   ; 0205FA48 04005ce3
	blt      .loc_0205FA24            ; 0205FA4C f4ffffba
	and      r0, r3, #0xff            ; 0205FA50 ff0003e2
	pop      {r4, pc}                 ; 0205FA54 1080bde8


GamespySub_0205FA58::
; Small leaf loop that only stores memory (memset/fill-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0205FA58, 0x2C bytes, class: memset
; called from 1 known site(s)
	.arm
	mvn      r2, #0                   ; 0205FA58 0020e0e3
	eor      r3, r2, r2, lsr r0       ; 0205FA5C 323022e0
	mov      r2, #0                   ; 0205FA60 0020a0e3
.loc_0205FA64:
	lsl      r0, r2, #3               ; 0205FA64 8201a0e1
	rsb      r0, r0, #0x18            ; 0205FA68 180060e2
	lsr      r0, r3, r0               ; 0205FA6C 3300a0e1
	strb     r0, [r1, r2]             ; 0205FA70 0200c1e7
	add      r2, r2, #1               ; 0205FA74 012082e2
	cmp      r2, #4                   ; 0205FA78 040052e3
	blt      .loc_0205FA64            ; 0205FA7C f8ffffba
	bx       lr                       ; 0205FA80 1eff2fe1


GamespySub_0205FA84::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0205FA84, 0x28 bytes, class: strlen
; called from 1 known site(s)
	.arm
	mov      r2, #0                   ; 0205FA84 0020a0e3
.loc_0205FA88:
	ldrb     r1, [r0, r2]             ; 0205FA88 0210d0e7
	cmp      r1, #0                   ; 0205FA8C 000051e3
	movne    r0, #1                   ; 0205FA90 0100a013
	bxne     lr                       ; 0205FA94 1eff2f11
	add      r2, r2, #1               ; 0205FA98 012082e2
	cmp      r2, #0x20                ; 0205FA9C 200052e3
	blt      .loc_0205FA88            ; 0205FAA0 f8ffffba
	mov      r0, #0                   ; 0205FAA4 0000a0e3
	bx       lr                       ; 0205FAA8 1eff2fe1


GamespySub_0205FAAC::
; General logic (not yet identified)
; arm at 0x0205FAAC, 0x68 bytes
; calls: GamespySub_0205FB14, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0205FAAC 70402de9
	sub      sp, sp, #8               ; 0205FAB0 08d04de2
	mov      r6, r0                   ; 0205FAB4 0060a0e1
	mov      r5, r1                   ; 0205FAB8 0150a0e1
	bl       GamespySub_0205FB14      ; 0205FABC 140000eb
	cmp      r0, #0                   ; 0205FAC0 000050e3
	addeq    sp, sp, #8               ; 0205FAC4 08d08d02
	moveq    r0, #0                   ; 0205FAC8 0000a003
	popeq    {r4, r5, r6, pc}         ; 0205FACC 7080bd08
	mov      r4, #4                   ; 0205FAD0 0440a0e3
	add      r1, sp, #4               ; 0205FAD4 04108de2
	mov      r0, r6                   ; 0205FAD8 0600a0e1
	mov      r2, r4                   ; 0205FADC 0420a0e1
	bl       MiCpuCopy8               ; 0205FAE0 86a1feeb
	add      r1, sp, #0               ; 0205FAE4 00108de2
	mov      r0, r5                   ; 0205FAE8 0500a0e1
	mov      r2, r4                   ; 0205FAEC 0420a0e1
	bl       MiCpuCopy8               ; 0205FAF0 82a1feeb
	ldr      r0, [sp]                 ; 0205FAF4 00009de5
	ldr      r1, [sp, #4]             ; 0205FAF8 04109de5
	mvn      r0, r0                   ; 0205FAFC 0000e0e1
	tst      r1, r0                   ; 0205FB00 000011e1
	movne    r0, #1                   ; 0205FB04 0100a013
	moveq    r0, #0                   ; 0205FB08 0000a003
	add      sp, sp, #8               ; 0205FB0C 08d08de2
	pop      {r4, r5, r6, pc}         ; 0205FB10 7080bde8


GamespySub_0205FB14::
; Leaf function (calls nothing)
; arm at 0x0205FB14, 0x2C bytes
; called from 2 known site(s)
	.arm
	ldrb     r0, [r0]                 ; 0205FB14 0000d0e5
	cmp      r0, #0x7f                ; 0205FB18 7f0050e3
	moveq    r0, #0                   ; 0205FB1C 0000a003
	bxeq     lr                       ; 0205FB20 1eff2f01
	cmp      r0, #1                   ; 0205FB24 010050e3
	movlo    r0, #0                   ; 0205FB28 0000a033
	bxlo     lr                       ; 0205FB2C 1eff2f31
	cmp      r0, #0xdf                ; 0205FB30 df0050e3
	movls    r0, #1                   ; 0205FB34 0100a093
	movhi    r0, #0                   ; 0205FB38 0000a083
	bx       lr                       ; 0205FB3C 1eff2fe1


Sub_0205FB40::
; Uses multiply instructions
; Contains a loop
; arm at 0x0205FB40, 0x420 bytes
; calls: Ipc_02009E58, OsGetTick, DcacheInvalidateRange, Thunk_02023F00, BiosWaitbyloop_0200068A
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0205FB40 f04f2de9
	sub      sp, sp, #0x44            ; 0205FB44 44d04de2
	ldr      fp, [pc, #0x3f8]         ; 0205FB48 f8b39fe5
	mov      sb, r0                   ; 0205FB4C 0090a0e1
	lsl      r7, fp, #8               ; 0205FB50 0b74a0e1
	mov      r4, r7                   ; 0205FB54 0740a0e1
	lsr      r4, r4, #0x10            ; 0205FB58 2448a0e1
	orr      r4, r4, #0x10000         ; 0205FB5C 014884e3
	str      r4, [sp, #0x34]          ; 0205FB60 34408de5
	and      r4, r7, #0xff00          ; 0205FB64 ff4c07e2
	orr      r4, r4, #0x20000         ; 0205FB68 024884e3
	str      r4, [sp, #0x38]          ; 0205FB6C 38408de5
	ldr      r5, [pc, #0x3d4]         ; 0205FB70 d4539fe5
	lsr      r6, r3, #0x10            ; 0205FB74 2368a0e1
	lsl      r4, r3, #0x10            ; 0205FB78 0348a0e1
	add      r3, r5, #0x30000         ; 0205FB7C 033885e2
	orr      r3, r3, r4, lsr #16      ; 0205FB80 243883e1
	str      r3, [sp, #0x18]          ; 0205FB84 18308de5
	lsr      r3, r4, #0x10            ; 0205FB88 2438a0e1
	orr      r3, r3, #0x1040000       ; 0205FB8C 413783e3
	; ptr 0x02002200
	ldr      r0, [pc, #0x3b8]         ; 0205FB90 b8039fe5
	str      r3, [sp, #0x2c]          ; 0205FB94 2c308de5
	orr      r3, r0, fp, lsr #24      ; 0205FB98 2b3c80e1
	str      r3, [sp, #0x30]          ; 0205FB9C 30308de5
	ldr      r3, [sp, #0x38]          ; 0205FBA0 38309de5
	mov      r8, #0                   ; 0205FBA4 0080a0e3
	orr      r3, r3, #0x1000000       ; 0205FBA8 013483e3
	str      r3, [sp, #0x38]          ; 0205FBAC 38308de5
	lsr      r3, r1, #0x10            ; 0205FBB0 2138a0e1
	lsl      r1, r1, #0x10            ; 0205FBB4 0118a0e1
	lsr      r1, r1, #0x10            ; 0205FBB8 2118a0e1
	orr      r5, r1, #0x10000         ; 0205FBBC 015881e3
	add      r1, r0, #0x300           ; 0205FBC0 031c80e2
	and      r3, r3, #0xff            ; 0205FBC4 ff3003e2
	add      r0, r0, #0x100           ; 0205FBC8 010c80e2
	orr      r0, r3, r0               ; 0205FBCC 000083e1
	str      r0, [sp, #8]             ; 0205FBD0 08008de5
	orr      r0, r2, #0x20000         ; 0205FBD4 020882e3
	str      r0, [sp, #0x24]          ; 0205FBD8 24008de5
	orr      r0, r6, #0x30000         ; 0205FBDC 030886e3
	str      r0, [sp, #0x28]          ; 0205FBE0 28008de5
	orr      r0, r6, #0x40000         ; 0205FBE4 010786e3
	str      r0, [sp, #0x14]          ; 0205FBE8 14008de5
	ldr      r0, [pc, #0x360]         ; 0205FBEC 60039fe5
	mov      r4, #4                   ; 0205FBF0 0440a0e3
	sub      r0, r0, #0x100           ; 0205FBF4 010c40e2
	str      r0, [sp, #0x1c]          ; 0205FBF8 1c008de5
	lsr      r0, r2, #0x10            ; 0205FBFC 2208a0e1
	orr      r0, r0, #0x20000         ; 0205FC00 020880e3
	str      r0, [sp, #0xc]           ; 0205FC04 0c008de5
	lsl      r0, r2, #0x10            ; 0205FC08 0208a0e1
	lsr      r0, r0, #0x10            ; 0205FC0C 2008a0e1
	orr      r1, r3, r1               ; 0205FC10 011083e1
	orr      r0, r0, #0x30000         ; 0205FC14 030880e3
	str      r1, [sp, #0x20]          ; 0205FC18 20108de5
	mov      r6, r4                   ; 0205FC1C 0460a0e1
	str      r0, [sp, #0x10]          ; 0205FC20 10008de5
	mov      r7, r8                   ; 0205FC24 0870a0e1
.loc_0205FC28:
	cmp      r8, #0                   ; 0205FC28 000058e3
	bne      .loc_0205FE18            ; 0205FC2C 7900001a
	ldr      r0, [pc, #0x320]         ; 0205FC30 20039fe5
	cmp      sb, #7                   ; 0205FC34 070059e3
	str      r7, [r0, #4]             ; 0205FC38 047080e5
	addls    pc, pc, sb, lsl #2       ; 0205FC3C 09f18f90
	b        .loc_0205FC28            ; 0205FC40 f8ffffea
.loc_0205FC44:
	b        .loc_0205FC28            ; 0205FC44 f7ffffea
.loc_0205FC48:
	b        .loc_0205FC64            ; 0205FC48 050000ea
.loc_0205FC4C:
	b        .loc_0205FCFC            ; 0205FC4C 2a0000ea
.loc_0205FC50:
	b        .loc_0205FD08            ; 0205FC50 2c0000ea
.loc_0205FC54:
	b        .loc_0205FDA4            ; 0205FC54 520000ea
.loc_0205FC58:
	b        .loc_0205FDA4            ; 0205FC58 510000ea
.loc_0205FC5C:
	b        .loc_0205FDE8            ; 0205FC5C 610000ea
.loc_0205FC60:
	b        .loc_0205FDF8            ; 0205FC60 640000ea
.loc_0205FC64:
	ldr      r1, [sp, #8]             ; 0205FC64 08109de5
	mov      r0, r6                   ; 0205FC68 0600a0e1
	mov      r2, r7                   ; 0205FC6C 0720a0e1
	bl       Ipc_02009E58             ; 0205FC70 78a8feeb
	cmp      r0, #0                   ; 0205FC74 000050e3
	movlt    r8, r7                   ; 0205FC78 0780a0b1
	blt      .loc_0205FC28            ; 0205FC7C e9ffffba
	mov      r0, r6                   ; 0205FC80 0600a0e1
	mov      r1, r5                   ; 0205FC84 0510a0e1
	mov      r2, r7                   ; 0205FC88 0720a0e1
	bl       Ipc_02009E58             ; 0205FC8C 71a8feeb
	cmp      r0, #0                   ; 0205FC90 000050e3
	movlt    r8, r7                   ; 0205FC94 0780a0b1
	blt      .loc_0205FC28            ; 0205FC98 e2ffffba
	ldr      r1, [sp, #0xc]           ; 0205FC9C 0c109de5
	mov      r0, r6                   ; 0205FCA0 0600a0e1
	mov      r2, r7                   ; 0205FCA4 0720a0e1
	bl       Ipc_02009E58             ; 0205FCA8 6aa8feeb
	cmp      r0, #0                   ; 0205FCAC 000050e3
	movlt    r8, r7                   ; 0205FCB0 0780a0b1
	blt      .loc_0205FC28            ; 0205FCB4 dbffffba
	ldr      r1, [sp, #0x10]          ; 0205FCB8 10109de5
	mov      r0, r6                   ; 0205FCBC 0600a0e1
	mov      r2, r7                   ; 0205FCC0 0720a0e1
	bl       Ipc_02009E58             ; 0205FCC4 63a8feeb
	cmp      r0, #0                   ; 0205FCC8 000050e3
	movlt    r8, r7                   ; 0205FCCC 0780a0b1
	blt      .loc_0205FC28            ; 0205FCD0 d4ffffba
	ldr      r1, [sp, #0x14]          ; 0205FCD4 14109de5
	mov      r0, r6                   ; 0205FCD8 0600a0e1
	mov      r2, r7                   ; 0205FCDC 0720a0e1
	bl       Ipc_02009E58             ; 0205FCE0 5ca8feeb
	cmp      r0, #0                   ; 0205FCE4 000050e3
	movlt    r8, r7                   ; 0205FCE8 0780a0b1
	blt      .loc_0205FC28            ; 0205FCEC cdffffba
	mov      r0, r6                   ; 0205FCF0 0600a0e1
	ldr      r1, [sp, #0x18]          ; 0205FCF4 18109de5
	b        .loc_0205FE00            ; 0205FCF8 400000ea
.loc_0205FCFC:
	mov      r0, #4                   ; 0205FCFC 0400a0e3
	ldr      r1, [sp, #0x1c]          ; 0205FD00 1c109de5
	b        .loc_0205FE00            ; 0205FD04 3d0000ea
.loc_0205FD08:
	ldr      r1, [sp, #0x20]          ; 0205FD08 20109de5
	mov      r0, r4                   ; 0205FD0C 0400a0e1
	mov      r2, r7                   ; 0205FD10 0720a0e1
	bl       Ipc_02009E58             ; 0205FD14 4fa8feeb
	cmp      r0, #0                   ; 0205FD18 000050e3
	movlt    r8, r7                   ; 0205FD1C 0780a0b1
	blt      .loc_0205FD94            ; 0205FD20 1b0000ba
	mov      r0, r4                   ; 0205FD24 0400a0e1
	mov      r1, r5                   ; 0205FD28 0510a0e1
	mov      r2, r7                   ; 0205FD2C 0720a0e1
	bl       Ipc_02009E58             ; 0205FD30 48a8feeb
	cmp      r0, #0                   ; 0205FD34 000050e3
	movlt    r8, r7                   ; 0205FD38 0780a0b1
	blt      .loc_0205FD94            ; 0205FD3C 140000ba
	ldr      r1, [sp, #0x24]          ; 0205FD40 24109de5
	mov      r0, r4                   ; 0205FD44 0400a0e1
	mov      r2, r7                   ; 0205FD48 0720a0e1
	bl       Ipc_02009E58             ; 0205FD4C 41a8feeb
	cmp      r0, #0                   ; 0205FD50 000050e3
	movlt    r8, r7                   ; 0205FD54 0780a0b1
	blt      .loc_0205FD94            ; 0205FD58 0d0000ba
	ldr      r1, [sp, #0x28]          ; 0205FD5C 28109de5
	mov      r0, r4                   ; 0205FD60 0400a0e1
	mov      r2, r7                   ; 0205FD64 0720a0e1
	bl       Ipc_02009E58             ; 0205FD68 3aa8feeb
	cmp      r0, #0                   ; 0205FD6C 000050e3
	movlt    r8, r7                   ; 0205FD70 0780a0b1
	blt      .loc_0205FD94            ; 0205FD74 060000ba
	ldr      r1, [sp, #0x2c]          ; 0205FD78 2c109de5
	mov      r0, r4                   ; 0205FD7C 0400a0e1
	mov      r2, r7                   ; 0205FD80 0720a0e1
	bl       Ipc_02009E58             ; 0205FD84 33a8feeb
	mov      r8, r7                   ; 0205FD88 0780a0e1
	cmp      r0, #0                   ; 0205FD8C 000050e3
	movge    r8, #1                   ; 0205FD90 0180a0a3
.loc_0205FD94:
	bl       OsGetTick                ; 0205FD94 289bfeeb
	str      r0, [sp]                 ; 0205FD98 00008de5
	str      r1, [sp, #0x40]          ; 0205FD9C 40108de5
	b        .loc_0205FC28            ; 0205FDA0 a0ffffea
.loc_0205FDA4:
	ldr      r1, [sp, #0x30]          ; 0205FDA4 30109de5
	mov      r0, #4                   ; 0205FDA8 0400a0e3
	mov      r2, r7                   ; 0205FDAC 0720a0e1
	bl       Ipc_02009E58             ; 0205FDB0 28a8feeb
	cmp      r0, #0                   ; 0205FDB4 000050e3
	movlt    r8, r7                   ; 0205FDB8 0780a0b1
	blt      .loc_0205FC28            ; 0205FDBC 99ffffba
	ldr      r1, [sp, #0x34]          ; 0205FDC0 34109de5
	mov      r0, #4                   ; 0205FDC4 0400a0e3
	mov      r2, r7                   ; 0205FDC8 0720a0e1
	bl       Ipc_02009E58             ; 0205FDCC 21a8feeb
	cmp      r0, #0                   ; 0205FDD0 000050e3
	movlt    r8, r7                   ; 0205FDD4 0780a0b1
	blt      .loc_0205FC28            ; 0205FDD8 92ffffba
	mov      r0, #4                   ; 0205FDDC 0400a0e3
	ldr      r1, [sp, #0x38]          ; 0205FDE0 38109de5
	b        .loc_0205FE00            ; 0205FDE4 050000ea
.loc_0205FDE8:
	ldr      r1, [pc, #0x164]         ; 0205FDE8 64119fe5
	mov      r0, #4                   ; 0205FDEC 0400a0e3
	add      r1, r1, #0xc00           ; 0205FDF0 031b81e2
	b        .loc_0205FE00            ; 0205FDF4 010000ea
.loc_0205FDF8:
	ldr      r1, [pc, #0x154]         ; 0205FDF8 54119fe5
	mov      r0, #4                   ; 0205FDFC 0400a0e3
.loc_0205FE00:
	mov      r2, r7                   ; 0205FE00 0720a0e1
	bl       Ipc_02009E58             ; 0205FE04 13a8feeb
	mov      r8, r7                   ; 0205FE08 0780a0e1
	cmp      r0, #0                   ; 0205FE0C 000050e3
	movge    r8, #1                   ; 0205FE10 0180a0a3
	b        .loc_0205FC28            ; 0205FE14 83ffffea
.loc_0205FE18:
	ldr      r0, [pc, #0x138]         ; 0205FE18 38019fe5
	ldr      r0, [r0, #4]             ; 0205FE1C 040090e5
	cmp      r0, #1                   ; 0205FE20 010050e3
	bne      .loc_0205FC28            ; 0205FE24 7fffff1a
	ldr      r0, [pc, #0x128]         ; 0205FE28 28019fe5
	mov      r8, #0                   ; 0205FE2C 0080a0e3
	ldrh     r0, [r0]                 ; 0205FE30 b000d0e1
	cmp      r0, #0                   ; 0205FE34 000050e3
	bne      .loc_0205FF3C            ; 0205FE38 3f00001a
	cmp      sb, #7                   ; 0205FE3C 070059e3
	addls    pc, pc, sb, lsl #2       ; 0205FE40 09f18f90
	b        .loc_0205FC28            ; 0205FE44 77ffffea
.loc_0205FE48:
	b        .loc_0205FC28            ; 0205FE48 76ffffea
.loc_0205FE4C:
	b        .loc_0205FE68            ; 0205FE4C 050000ea
.loc_0205FE50:
	b        .loc_0205FE74            ; 0205FE50 070000ea
.loc_0205FE54:
	b        .loc_0205FE7C            ; 0205FE54 080000ea
.loc_0205FE58:
	b        .loc_0205FE84            ; 0205FE58 090000ea
.loc_0205FE5C:
	b        .loc_0205FE84            ; 0205FE5C 080000ea
.loc_0205FE60:
	b        .loc_0205FF24            ; 0205FE60 2f0000ea
.loc_0205FE64:
	b        .loc_0205FF30            ; 0205FE64 310000ea
.loc_0205FE68:
	add      sp, sp, #0x44            ; 0205FE68 44d08de2
	mov      r0, #1                   ; 0205FE6C 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205FE70 f08fbde8
.loc_0205FE74:
	mov      sb, #4                   ; 0205FE74 0490a0e3
	b        .loc_0205FC28            ; 0205FE78 6affffea
.loc_0205FE7C:
	mov      sb, #5                   ; 0205FE7C 0590a0e3
	b        .loc_0205FC28            ; 0205FE80 68ffffea
.loc_0205FE84:
	mov      r0, fp                   ; 0205FE84 0b00a0e1
	mov      r1, #1                   ; 0205FE88 0110a0e3
	bl       DcacheInvalidateRange    ; 0205FE8C a298feeb
	cmp      sb, #4                   ; 0205FE90 040059e3
	ldrb     r0, [fp]                 ; 0205FE94 0000dbe5
	bne      .loc_0205FEB4            ; 0205FE98 0500001a
	tst      r0, #2                   ; 0205FE9C 020010e3
	movne    sb, #3                   ; 0205FEA0 0390a013
	bne      .loc_0205FC28            ; 0205FEA4 5fffff1a
	add      sp, sp, #0x44            ; 0205FEA8 44d08de2
	mov      r0, r8                   ; 0205FEAC 0800a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205FEB0 f08fbde8
.loc_0205FEB4:
	tst      r0, #1                   ; 0205FEB4 010010e3
	addeq    sp, sp, #0x44            ; 0205FEB8 44d08d02
	moveq    r0, #1                   ; 0205FEBC 0100a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205FEC0 f08fbd08
	tst      r0, #0x20                ; 0205FEC4 200010e3
	bne      .loc_0205FF10            ; 0205FEC8 1000001a
	bl       OsGetTick                ; 0205FECC da9afeeb
	ldr      r2, [sp]                 ; 0205FED0 00209de5
	mov      ip, r8                   ; 0205FED4 08c0a0e1
	subs     lr, r0, r2               ; 0205FED8 02e050e0
	ldr      r0, [sp, #0x40]          ; 0205FEDC 40009de5
	ldr      r2, [pc, #0x74]          ; 0205FEE0 74209fe5
	sbc      sl, r1, r0               ; 0205FEE4 00a0c1e0
	mov      r0, #0x40                ; 0205FEE8 4000a0e3
	umull    r0, r1, lr, r0           ; 0205FEEC 9e0081e0
	mla      r1, lr, ip, r1           ; 0205FEF0 9e1c21e0
	mov      ip, #0x40                ; 0205FEF4 40c0a0e3
	mla      r1, sl, ip, r1           ; 0205FEF8 9a1c21e0
	mov      r3, r8                   ; 0205FEFC 0830a0e1
	bl       Thunk_02023F00           ; 0205FF00 fe0fffeb
	cmp      r1, #0                   ; 0205FF04 000051e3
	cmpeq    r0, #0xfa0               ; 0205FF08 fa0e5003
	bls      .loc_0205FF18            ; 0205FF0C 0100009a
.loc_0205FF10:
	mov      sb, #6                   ; 0205FF10 0690a0e3
	b        .loc_0205FC28            ; 0205FF14 43ffffea
.loc_0205FF18:
	mov      r0, #0x4000              ; 0205FF18 0109a0e3
	blx      BiosWaitbyloop_0200068A  ; 0205FF1C d981fefb
	b        .loc_0205FC28            ; 0205FF20 40ffffea
.loc_0205FF24:
	add      sp, sp, #0x44            ; 0205FF24 44d08de2
	mov      r0, r8                   ; 0205FF28 0800a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205FF2C f08fbde8
.loc_0205FF30:
	add      sp, sp, #0x44            ; 0205FF30 44d08de2
	mov      r0, #1                   ; 0205FF34 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205FF38 f08fbde8
.loc_0205FF3C:
	mov      r0, r8                   ; 0205FF3C 0800a0e1
	add      sp, sp, #0x44            ; 0205FF40 44d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0205FF44 f08fbde8
	.word    0x02168F00          ; 0205FF48
	.word    0x01020000          ; 0205FF4C
	.word    0x02002200          ; 0205FF50
	.word    0x03002100          ; 0205FF54
	.word    0x02168EE0          ; 0205FF58
	.word    0x000082EA          ; 0205FF5C


Sub_0205FF60::
; Contains a loop
; arm at 0x0205FF60, 0x90 bytes
; calls: DcacheInvalidateRange, Sub_02009E34, Sub_02009DE8, Sub_0205FB40, BiosWaitbyloop_0200068A
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0205FF60 f8432de9
	mov      r4, r2                   ; 0205FF64 0240a0e1
	mov      r6, r0                   ; 0205FF68 0060a0e1
	mov      r0, r4                   ; 0205FF6C 0400a0e1
	mov      r5, r1                   ; 0205FF70 0150a0e1
	bl       DcacheInvalidateRange    ; 0205FF74 6898feeb
	mov      r8, #4                   ; 0205FF78 0480a0e3
	mov      r7, #1                   ; 0205FF7C 0170a0e3
.loc_0205FF80:
	mov      r0, r8                   ; 0205FF80 0800a0e1
	mov      r1, r7                   ; 0205FF84 0710a0e1
	bl       Sub_02009E34             ; 0205FF88 a9a7feeb
	cmp      r0, #0                   ; 0205FF8C 000050e3
	beq      .loc_0205FF80            ; 0205FF90 faffff0a
	; func pointer
	ldr      r1, [pc, #0x50]          ; 0205FF94 50109fe5
	mov      r0, r8                   ; 0205FF98 0800a0e1
	bl       Sub_02009DE8             ; 0205FF9C 91a7feeb
	lsl      r0, r5, #0x10            ; 0205FFA0 0508a0e1
	lsr      r8, r0, #0x10            ; 0205FFA4 2088a0e1
	mov      r7, #0x40000             ; 0205FFA8 0177a0e3
	mov      sb, #1                   ; 0205FFAC 0190a0e3
.loc_0205FFB0:
	mov      r0, sb                   ; 0205FFB0 0900a0e1
	mov      r1, r6                   ; 0205FFB4 0610a0e1
	mov      r2, r8                   ; 0205FFB8 0820a0e1
	mov      r3, r4                   ; 0205FFBC 0430a0e1
	bl       Sub_0205FB40             ; 0205FFC0 defeffeb
	cmp      r0, #1                   ; 0205FFC4 010050e3
	beq      .loc_0205FFD8            ; 0205FFC8 0200000a
	mov      r0, r7                   ; 0205FFCC 0700a0e1
	blx      BiosWaitbyloop_0200068A  ; 0205FFD0 ac81fefb
	b        .loc_0205FFB0            ; 0205FFD4 f5ffffea
.loc_0205FFD8:
	mov      r0, r4                   ; 0205FFD8 0400a0e1
	mov      r1, r5                   ; 0205FFDC 0510a0e1
	bl       DcacheInvalidateRange    ; 0205FFE0 4d98feeb
	mov      r0, sb                   ; 0205FFE4 0900a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0205FFE8 f883bde8
	; func pointer -> Sub_02060120
	.word    0x02060120          ; 0205FFEC


Sub_0205FFF0::
; Contains a loop
; arm at 0x0205FFF0, 0x74 bytes
; calls: Sub_02009E34, Sub_02009DE8, CacheMpu_02006138, Sub_0205FB40, BiosWaitbyloop_0200068A
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0205FFF0 f0412de9
	mov      r8, r0                   ; 0205FFF4 0080a0e1
	mov      r7, r1                   ; 0205FFF8 0170a0e1
	mov      r6, r2                   ; 0205FFFC 0260a0e1
	mov      r5, #4                   ; 02060000 0450a0e3
	mov      r4, #1                   ; 02060004 0140a0e3
.loc_02060008:
	mov      r0, r5                   ; 02060008 0500a0e1
	mov      r1, r4                   ; 0206000C 0410a0e1
	bl       Sub_02009E34             ; 02060010 87a7feeb
	cmp      r0, #0                   ; 02060014 000050e3
	beq      .loc_02060008            ; 02060018 faffff0a
	; func pointer
	ldr      r1, [pc, #0x44]          ; 0206001C 44109fe5
	mov      r0, r5                   ; 02060020 0500a0e1
	bl       Sub_02009DE8             ; 02060024 6fa7feeb
	mov      r0, r6                   ; 02060028 0600a0e1
	mov      r1, r7                   ; 0206002C 0710a0e1
	bl       CacheMpu_02006138        ; 02060030 4098feeb
	mov      r4, #0x40000             ; 02060034 0147a0e3
	mov      r5, #2                   ; 02060038 0250a0e3
.loc_0206003C:
	mov      r0, r5                   ; 0206003C 0500a0e1
	mov      r1, r8                   ; 02060040 0810a0e1
	mov      r2, r7                   ; 02060044 0720a0e1
	mov      r3, r6                   ; 02060048 0630a0e1
	bl       Sub_0205FB40             ; 0206004C bbfeffeb
	cmp      r0, #1                   ; 02060050 010050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02060054 f081bd08
	mov      r0, r4                   ; 02060058 0400a0e1
	blx      BiosWaitbyloop_0200068A  ; 0206005C 8981fefb
	b        .loc_0206003C            ; 02060060 f5ffffea


Sub_02060064::
; General logic (not yet identified)
; arm at 0x02060064, 0x8 bytes
; called from 0 known site(s)
	.arm
	pop      {r4, r5, r6, r7, r8, pc} ; 02060064 f081bde8
	; func pointer -> Sub_02060120
	.word    0x02060120          ; 02060068


Sub_0206006C::
; General logic (not yet identified)
; arm at 0x0206006C, 0x48 bytes
; calls: Sub_0205F7C8, Strlen_0201C66C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0206006C 70402de9
	mov      r5, r2                   ; 02060070 0250a0e1
	mov      r4, #1                   ; 02060074 0140a0e3
	mov      r6, r0                   ; 02060078 0060a0e1
	mov      r0, r5                   ; 0206007C 0500a0e1
	mov      r2, r4                   ; 02060080 0420a0e1
	bl       Sub_0205F7C8             ; 02060084 cffdffeb
	cmp      r0, #0                   ; 02060088 000050e3
	moveq    r0, #0                   ; 0206008C 0000a003
	popeq    {r4, r5, r6, pc}         ; 02060090 7080bd08
	mov      r0, r6                   ; 02060094 0600a0e1
	mov      r1, r5                   ; 02060098 0510a0e1
	mov      r2, #0x100               ; 0206009C 012ca0e3
	bl       Strlen_0201C66C          ; 020600A0 71f1feeb
	cmp      r0, #0                   ; 020600A4 000050e3
	movne    r4, #0                   ; 020600A8 0040a013
	mov      r0, r4                   ; 020600AC 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020600B0 7080bde8


Timing_020600B4::
; Contains a loop
; arm at 0x020600B4, 0x6C bytes, class: timing
; calls: Sub_02009E34, Sub_02009DE8, Sub_0205FB40, BiosWaitbyloop_0200068A
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020600B4 70402de9
	mov      r5, #4                   ; 020600B8 0450a0e3
	mov      r4, #1                   ; 020600BC 0140a0e3
.loc_020600C0:
	mov      r0, r5                   ; 020600C0 0500a0e1
	mov      r1, r4                   ; 020600C4 0410a0e1
	bl       Sub_02009E34             ; 020600C8 59a7feeb
	cmp      r0, #0                   ; 020600CC 000050e3
	beq      .loc_020600C0            ; 020600D0 faffff0a
	; func pointer
	ldr      r1, [pc, #0x40]          ; 020600D4 40109fe5
	mov      r0, r5                   ; 020600D8 0500a0e1
	bl       Sub_02009DE8             ; 020600DC 41a7feeb
	mov      r4, #0x40000             ; 020600E0 0147a0e3
	mov      r6, #7                   ; 020600E4 0760a0e3
	mov      r5, #0                   ; 020600E8 0050a0e3
.loc_020600EC:
	mov      r0, r6                   ; 020600EC 0600a0e1
	mov      r1, r5                   ; 020600F0 0510a0e1
	mov      r2, r5                   ; 020600F4 0520a0e1
	mov      r3, r5                   ; 020600F8 0530a0e1
	bl       Sub_0205FB40             ; 020600FC 8ffeffeb
	cmp      r0, #1                   ; 02060100 010050e3
	beq      .loc_02060114            ; 02060104 0200000a
	mov      r0, r4                   ; 02060108 0400a0e1
	blx      BiosWaitbyloop_0200068A  ; 0206010C 5d81fefb
	b        .loc_020600EC            ; 02060110 f5ffffea
.loc_02060114:
	mov      r0, #1                   ; 02060114 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02060118 7080bde8
	; func pointer -> Sub_02060120
	.word    0x02060120          ; 0206011C


Sub_02060120::
; Leaf function (calls nothing)
; arm at 0x02060120, 0x30 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x24]          ; 02060120 24009fe5
	and      r1, r1, #0xff            ; 02060124 ff1001e2
	strh     r1, [r0]                 ; 02060128 b010c0e1
	mov      r1, #1                   ; 0206012C 0110a0e3
	str      r1, [r0, #4]             ; 02060130 041080e5
	cmp      r2, #0                   ; 02060134 000052e3
	movne    r1, #0xff                ; 02060138 ff10a013
	strhne   r1, [r0]                 ; 0206013C b010c011
	ldr      r0, [pc, #4]             ; 02060140 04009fe5
	ldrh     r0, [r0]                 ; 02060144 b000d0e1
	bx       lr                       ; 02060148 1eff2fe1
	.word    0x02168EE0          ; 0206014C


Sub_02060150::
; General logic (not yet identified)
; arm at 0x02060150, 0xC0 bytes
; calls: MiCpuCopy8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02060150 70402de9
	sub      sp, sp, #8               ; 02060154 08d04de2
	mov      r5, r0                   ; 02060158 0050a0e1
	ldr      r2, [r5, #8]             ; 0206015C 082095e5
	ldr      r4, [pc, #0x98]          ; 02060160 98409fe5
	ldr      r3, [r5, #0xc]           ; 02060164 0c3095e5
	str      r2, [sp]                 ; 02060168 00208de5
	mov      r1, r4                   ; 0206016C 0410a0e1
	mov      r2, #5                   ; 02060170 0520a0e3
	str      r3, [sp, #4]             ; 02060174 04308de5
	bl       MiCpuCopy8               ; 02060178 e09ffeeb
	ldr      r2, [sp]                 ; 0206017C 00209de5
	ldr      r3, [sp, #4]             ; 02060180 04309de5
	lsr      ip, r2, #5               ; 02060184 a2c2a0e1
	lsr      lr, r3, #5               ; 02060188 a3e2a0e1
	orr      ip, ip, r3, lsl #27      ; 0206018C 83cd8ce1
	ldr      r1, [r5, #4]             ; 02060190 041095e5
	mov      r0, #7                   ; 02060194 0700a0e3
	and      r1, r0, r1, lsr #8       ; 02060198 211400e0
	and      r0, r2, #0x1f            ; 0206019C 1f0002e2
	orr      r3, r1, r0, lsl #3       ; 020601A0 803181e1
	ldr      r6, [pc, #0x58]          ; 020601A4 58609fe5
	ldr      r1, [pc, #0x58]          ; 020601A8 58109fe5
	add      r0, sp, #0               ; 020601AC 00008de2
	mov      r2, #4                   ; 020601B0 0420a0e3
	strb     r3, [r6, #0x11]          ; 020601B4 1130c6e5
	str      ip, [sp]                 ; 020601B8 00c08de5
	str      lr, [sp, #4]             ; 020601BC 04e08de5
	bl       MiCpuCopy8               ; 020601C0 ce9ffeeb
	ldr      r2, [sp, #4]             ; 020601C4 04209de5
	ldrh     r0, [r5, #0x10]          ; 020601C8 b001d5e1
	and      r3, r2, #0x3f            ; 020601CC 3f3002e2
	ldr      r1, [pc, #0x34]          ; 020601D0 34109fe5
	lsl      r2, r0, #0x1e            ; 020601D4 002fa0e1
	orr      r2, r3, r2, lsr #24      ; 020601D8 222c83e1
	strb     r2, [r6, #0x16]          ; 020601DC 1620c6e5
	asr      r3, r0, #2               ; 020601E0 4031a0e1
	add      r0, r5, #0x12            ; 020601E4 120085e2
	mov      r2, #2                   ; 020601E8 0220a0e3
	strb     r3, [r6, #0x17]          ; 020601EC 1730c6e5
	bl       MiCpuCopy8               ; 020601F0 c29ffeeb
	mov      r0, r4                   ; 020601F4 0400a0e1
	add      sp, sp, #8               ; 020601F8 08d08de2
	pop      {r4, r5, r6, pc}         ; 020601FC 7080bde8
	.word    0x02168EEC          ; 02060200
	.word    0x02168EE0          ; 02060204
	.word    0x02168EF2          ; 02060208
	.word    0x02168EF8          ; 0206020C


Thunk_02060210::
; Thunk/veneer: forwards control to another routine
; arm at 0x02060210, 0xC bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc]                 ; 02060210 00009fe5
	bx       lr                       ; 02060214 1eff2fe1
	.word    0x02168EEC          ; 02060218


GamespySub_0206021C::
; Contains a loop
; arm at 0x0206021C, 0x304 bytes
; calls: MiCpuFill8, GamespySub_0205F8E4, Memcpy_0201A46C, GamespySub_0205F928, Sub_0201A594, GamespySub_02060520, GamespySub_0205F9FC, GamespySub_02060600 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0206021C f8432de9
	sub      sp, sp, #0x10            ; 02060220 10d04de2
	mov      r6, #0                   ; 02060224 0060a0e3
	mov      r8, r0                   ; 02060228 0080a0e1
	mov      r1, r6                   ; 0206022C 0610a0e1
	mov      r2, #0x700               ; 02060230 072ca0e3
	bl       MiCpuFill8               ; 02060234 539ffeeb
	mov      r0, r8                   ; 02060238 0800a0e1
	bl       GamespySub_0205F8E4      ; 0206023C a8fdffeb
	cmp      r0, #0                   ; 02060240 000050e3
	addeq    sp, sp, #0x10            ; 02060244 10d08d02
	ldreq    r0, [pc, #0x2bc]         ; 02060248 bc029f05
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206024C f883bd08
	ldr      r1, [pc, #0x2b8]         ; 02060250 b8129fe5
	add      r0, r8, #0x500           ; 02060254 050c88e2
	bl       Memcpy_0201A46C          ; 02060258 83e8feeb
	mov      r0, r8                   ; 0206025C 0800a0e1
	bl       GamespySub_0205F928      ; 02060260 b0fdffeb
	cmp      r0, #0                   ; 02060264 000050e3
	addeq    sp, sp, #0x10            ; 02060268 10d08d02
	ldreq    r0, [pc, #0x298]         ; 0206026C 98029f05
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02060270 f883bd08
	add      r5, sp, #0               ; 02060274 00508de2
	mov      r1, r6                   ; 02060278 0610a0e1
	mov      r0, r5                   ; 0206027C 0500a0e1
	mov      r2, #0x10                ; 02060280 1020a0e3
	bl       MiCpuFill8               ; 02060284 3f9ffeeb
	mov      sb, #1                   ; 02060288 0190a0e3
	mov      r4, #0xfe                ; 0206028C fe40a0e3
.loc_02060290:
	add      r7, r8, r6, lsl #8       ; 02060290 067488e0
	mov      r1, r7                   ; 02060294 0710a0e1
	mov      r2, r4                   ; 02060298 0420a0e1
	add      r0, r8, #0x500           ; 0206029C 050c88e2
	bl       Sub_0201A594             ; 020602A0 bbe8feeb
	mov      r1, r7                   ; 020602A4 0710a0e1
	ldrh     r1, [r1, #0xfe]          ; 020602A8 be1fd1e1
	cmp      r0, r1                   ; 020602AC 010050e1
	bne      .loc_020602C4            ; 020602B0 0300001a
	mov      r0, r7                   ; 020602B4 0700a0e1
	bl       GamespySub_02060520      ; 020602B8 980000eb
	cmp      r0, #0                   ; 020602BC 000050e3
	strne    sb, [r5, r6, lsl #2]     ; 020602C0 06918517
.loc_020602C4:
	add      r6, r6, #1               ; 020602C4 016086e2
	cmp      r6, #3                   ; 020602C8 030056e3
	blt      .loc_02060290            ; 020602CC efffffba
	add      r0, r8, #0x500           ; 020602D0 050c88e2
	add      r1, r8, #0x300           ; 020602D4 031c88e2
	mov      r2, #0xfe                ; 020602D8 fe20a0e3
	bl       Sub_0201A594             ; 020602DC ace8feeb
	add      r1, r8, #0x300           ; 020602E0 031c88e2
	ldrh     r1, [r1, #0xfe]          ; 020602E4 be1fd1e1
	cmp      r0, r1                   ; 020602E8 010050e1
	moveq    r0, #1                   ; 020602EC 0100a003
	ldr      r1, [sp]                 ; 020602F0 00109de5
	streq    r0, [sp, #0xc]           ; 020602F4 0c008d05
	cmp      r1, #0                   ; 020602F8 000051e3
	ldrne    r0, [sp, #4]             ; 020602FC 04009d15
	cmpne    r0, #0                   ; 02060300 00005013
	ldrne    r0, [sp, #8]             ; 02060304 08009d15
	cmpne    r0, #0                   ; 02060308 00005013
	ldrne    r0, [sp, #0xc]           ; 0206030C 0c009d15
	cmpne    r0, #0                   ; 02060310 00005013
	beq      .loc_0206032C            ; 02060314 0400000a
	add      r0, r8, #0xf0            ; 02060318 f00088e2
	bl       GamespySub_0205F9FC      ; 0206031C b6fdffeb
	add      sp, sp, #0x10            ; 02060320 10d08de2
	mov      r0, #0                   ; 02060324 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02060328 f883bde8
.loc_0206032C:
	cmp      r1, #0                   ; 0206032C 000051e3
	ldreq    r0, [sp, #4]             ; 02060330 04009d05
	cmpeq    r0, #0                   ; 02060334 00005003
	ldreq    r0, [sp, #8]             ; 02060338 08009d05
	cmpeq    r0, #0                   ; 0206033C 00005003
	ldreq    r0, [sp, #0xc]           ; 02060340 0c009d05
	cmpeq    r0, #0                   ; 02060344 00005003
	bne      .loc_02060370            ; 02060348 0800001a
	mov      r0, r8                   ; 0206034C 0800a0e1
	bl       GamespySub_02060600      ; 02060350 aa0000eb
	mov      r0, r8                   ; 02060354 0800a0e1
	bl       GamespySub_0205F998      ; 02060358 8efdffeb
	cmp      r0, #0                   ; 0206035C 000050e3
	movne    r0, #0                   ; 02060360 0000a013
	add      sp, sp, #0x10            ; 02060364 10d08de2
	ldreq    r0, [pc, #0x1a4]         ; 02060368 a4019f05
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0206036C f883bde8
.loc_02060370:
	cmp      r1, #0                   ; 02060370 000051e3
	beq      .loc_02060384            ; 02060374 0200000a
	ldr      r0, [sp, #4]             ; 02060378 04009de5
	cmp      r0, #0                   ; 0206037C 000050e3
	bne      .loc_020603C0            ; 02060380 0e00001a
.loc_02060384:
	ldr      r0, [sp, #8]             ; 02060384 08009de5
	cmp      r0, #0                   ; 02060388 000050e3
	beq      .loc_0206039C            ; 0206038C 0200000a
	ldr      r0, [sp, #0xc]           ; 02060390 0c009de5
	cmp      r0, #0                   ; 02060394 000050e3
	bne      .loc_020603C0            ; 02060398 0800001a
.loc_0206039C:
	mov      r0, r8                   ; 0206039C 0800a0e1
	bl       GamespySub_02060600      ; 020603A0 960000eb
	mov      r0, r8                   ; 020603A4 0800a0e1
	bl       GamespySub_0205F998      ; 020603A8 7afdffeb
	cmp      r0, #0                   ; 020603AC 000050e3
	movne    r0, #0                   ; 020603B0 0000a013
	add      sp, sp, #0x10            ; 020603B4 10d08de2
	ldreq    r0, [pc, #0x154]         ; 020603B8 54019f05
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020603BC f883bde8
.loc_020603C0:
	cmp      r1, #0                   ; 020603C0 000051e3
	ldreq    r0, [sp, #4]             ; 020603C4 04009d05
	cmpeq    r0, #0                   ; 020603C8 00005003
	bne      .loc_020603F4            ; 020603CC 0800001a
	mov      r0, r8                   ; 020603D0 0800a0e1
	bl       GamespySub_02060600      ; 020603D4 890000eb
	mov      r0, r8                   ; 020603D8 0800a0e1
	bl       GamespySub_0205F998      ; 020603DC 6dfdffeb
	cmp      r0, #0                   ; 020603E0 000050e3
	ldrne    r0, [pc, #0x12c]         ; 020603E4 2c019f15
	add      sp, sp, #0x10            ; 020603E8 10d08de2
	ldreq    r0, [pc, #0x120]         ; 020603EC 20019f05
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020603F0 f883bde8
.loc_020603F4:
	cmp      r1, #0                   ; 020603F4 000051e3
	bne      .loc_02060424            ; 020603F8 0900001a
	mov      r0, r8                   ; 020603FC 0800a0e1
	mov      r1, #0                   ; 02060400 0010a0e3
	bl       GamespySub_02060684      ; 02060404 9e0000eb
	add      r0, r8, #0x1f0           ; 02060408 1f0e88e2
	add      r1, r8, #0xf0            ; 0206040C f01088e2
	mov      r2, #0xe                 ; 02060410 0e20a0e3
	bl       MiCpuCopy8               ; 02060414 399ffeeb
	ldrb     r0, [r8, #0x1ef]         ; 02060418 ef01d8e5
	strb     r0, [r8, #0xef]          ; 0206041C ef00c8e5
	b        .loc_02060454            ; 02060420 0b0000ea
.loc_02060424:
	ldr      r0, [sp, #4]             ; 02060424 04009de5
	cmp      r0, #0                   ; 02060428 000050e3
	bne      .loc_02060454            ; 0206042C 0800001a
	mov      r0, r8                   ; 02060430 0800a0e1
	mov      r1, #1                   ; 02060434 0110a0e3
	bl       GamespySub_02060684      ; 02060438 910000eb
	add      r0, r8, #0xf0            ; 0206043C f00088e2
	add      r1, r8, #0x1f0           ; 02060440 1f1e88e2
	mov      r2, #0xe                 ; 02060444 0e20a0e3
	bl       MiCpuCopy8               ; 02060448 2c9ffeeb
	ldrb     r0, [r8, #0xef]          ; 0206044C ef00d8e5
	strb     r0, [r8, #0x1ef]         ; 02060450 ef01c8e5
.loc_02060454:
	add      r0, r8, #0xf0            ; 02060454 f00088e2
	bl       GamespySub_0205F9FC      ; 02060458 67fdffeb
	ldr      r0, [sp, #8]             ; 0206045C 08009de5
	cmp      r0, #0                   ; 02060460 000050e3
	bne      .loc_02060474            ; 02060464 0200001a
	mov      r0, r8                   ; 02060468 0800a0e1
	mov      r1, #2                   ; 0206046C 0210a0e3
	bl       GamespySub_02060684      ; 02060470 830000eb
.loc_02060474:
	ldr      r0, [sp, #0xc]           ; 02060474 0c009de5
	cmp      r0, #0                   ; 02060478 000050e3
	bne      .loc_02060490            ; 0206047C 0300001a
	add      r1, r8, #0x300           ; 02060480 031c88e2
	mov      r0, #0                   ; 02060484 0000a0e3
	mov      r2, #0x100               ; 02060488 012ca0e3
	bl       Memset_02007E90          ; 0206048C 7f9efeeb
.loc_02060490:
	mov      r4, #0                   ; 02060490 0040a0e3
	mov      r5, r4                   ; 02060494 0450a0e1
	mov      r2, #1                   ; 02060498 0120a0e3
	add      r3, sp, #0               ; 0206049C 00308de2
.loc_020604A0:
	ldr      r0, [r3, r5, lsl #2]     ; 020604A0 050193e7
	cmp      r0, #0                   ; 020604A4 000050e3
	bne      .loc_020604D4            ; 020604A8 0900001a
	ldrb     r0, [r8, #0xef]          ; 020604AC ef00d8e5
	tst      r0, r2, lsl r5           ; 020604B0 120510e1
	beq      .loc_020604D4            ; 020604B4 0600000a
	mvn      r0, r2, lsl r5           ; 020604B8 1205e0e1
	ldrb     r1, [r8, #0xef]          ; 020604BC ef10d8e5
	and      r0, r0, #0xff            ; 020604C0 ff0000e2
	mov      r4, r2                   ; 020604C4 0240a0e1
	and      r0, r1, r0               ; 020604C8 000001e0
	strb     r0, [r8, #0xef]          ; 020604CC ef00c8e5
	strb     r0, [r8, #0x1ef]         ; 020604D0 ef01c8e5
.loc_020604D4:
	add      r5, r5, #1               ; 020604D4 015085e2
	cmp      r5, #3                   ; 020604D8 030055e3
	blt      .loc_020604A0            ; 020604DC efffffba
	mov      r0, r8                   ; 020604E0 0800a0e1
	bl       GamespySub_0205F998      ; 020604E4 2bfdffeb
	cmp      r0, #0                   ; 020604E8 000050e3
	addeq    sp, sp, #0x10            ; 020604EC 10d08d02
	ldreq    r0, [pc, #0x1c]          ; 020604F0 1c009f05
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020604F4 f883bd08
	ldr      r0, [pc, #0x1c]          ; 020604F8 1c009fe5
	cmp      r4, #0                   ; 020604FC 000054e3
	moveq    r0, #0                   ; 02060500 0000a003
	add      sp, sp, #0x10            ; 02060504 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02060508 f883bde8
	.word    0xFFFFD8EF          ; 0206050C
	.word    0x0000A001          ; 02060510
	.word    0xFFFFD8F0          ; 02060514
	.word    0xFFFFD8ED          ; 02060518
	.word    0xFFFFD8EE          ; 0206051C


GamespySub_02060520::
; General logic (not yet identified)
; arm at 0x02060520, 0xE0 bytes
; calls: GamespySub_0205FA84, Strlen_0201C66C, GamespySub_0205FB14, GamespySub_0205FA58, GamespySub_0205FAAC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02060520 38402de9
	mov      r5, r0                   ; 02060524 0050a0e1
	ldrb     r0, [r5, #0xe7]          ; 02060528 e700d5e5
	cmp      r0, #0xff                ; 0206052C ff0050e3
	moveq    r0, #1                   ; 02060530 0100a003
	popeq    {r3, r4, r5, pc}         ; 02060534 3880bd08
	cmp      r0, #2                   ; 02060538 020050e3
	movhi    r0, #0                   ; 0206053C 0000a083
	pophi    {r3, r4, r5, pc}         ; 02060540 3880bd88
	add      r0, r5, #0x40            ; 02060544 400085e2
	bl       GamespySub_0205FA84      ; 02060548 4dfdffeb
	cmp      r0, #0                   ; 0206054C 000050e3
	moveq    r0, #0                   ; 02060550 0000a003
	popeq    {r3, r4, r5, pc}         ; 02060554 3880bd08
	; ptr 0x0211C3C4
	ldr      r1, [pc, #0x9c]          ; 02060558 9c109fe5
	add      r0, r5, #0xc0            ; 0206055C c00085e2
	mov      r2, #4                   ; 02060560 0420a0e3
	bl       Strlen_0201C66C          ; 02060564 40f0feeb
	cmp      r0, #0                   ; 02060568 000050e3
	beq      .loc_020605B8            ; 0206056C 1100000a
	add      r0, r5, #0xc4            ; 02060570 c40085e2
	bl       GamespySub_0205FB14      ; 02060574 66fdffeb
	cmp      r0, #0                   ; 02060578 000050e3
	moveq    r0, #0                   ; 0206057C 0000a003
	popeq    {r3, r4, r5, pc}         ; 02060580 3880bd08
	ldrb     r0, [r5, #0xd0]          ; 02060584 d000d5e5
	cmp      r0, #0x20                ; 02060588 200050e3
	movhi    r0, #0                   ; 0206058C 0000a083
	pophi    {r3, r4, r5, pc}         ; 02060590 3880bd88
	add      r4, sp, #0               ; 02060594 00408de2
	mov      r1, r4                   ; 02060598 0410a0e1
	bl       GamespySub_0205FA58      ; 0206059C 2dfdffeb
	mov      r1, r4                   ; 020605A0 0410a0e1
	add      r0, r5, #0xc0            ; 020605A4 c00085e2
	bl       GamespySub_0205FAAC      ; 020605A8 3ffdffeb
	cmp      r0, #0                   ; 020605AC 000050e3
	moveq    r0, #0                   ; 020605B0 0000a003
	popeq    {r3, r4, r5, pc}         ; 020605B4 3880bd08
.loc_020605B8:
	; ptr 0x0211C3C4
	ldr      r1, [pc, #0x3c]          ; 020605B8 3c109fe5
	add      r0, r5, #0xc8            ; 020605BC c80085e2
	mov      r2, #4                   ; 020605C0 0420a0e3
	bl       Strlen_0201C66C          ; 020605C4 28f0feeb
	cmp      r0, #0                   ; 020605C8 000050e3
	beq      .loc_020605F4            ; 020605CC 0800000a
	add      r0, r5, #0xc8            ; 020605D0 c80085e2
	bl       GamespySub_0205FB14      ; 020605D4 4efdffeb
	cmp      r0, #0                   ; 020605D8 000050e3
	bne      .loc_020605F4            ; 020605DC 0400001a
	add      r0, r5, #0xcc            ; 020605E0 cc0085e2
	bl       GamespySub_0205FB14      ; 020605E4 4afdffeb
	cmp      r0, #0                   ; 020605E8 000050e3
	moveq    r0, #0                   ; 020605EC 0000a003
	popeq    {r3, r4, r5, pc}         ; 020605F0 3880bd08
.loc_020605F4:
	mov      r0, #1                   ; 020605F4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 020605F8 3880bde8
	.word    0x0211C3C4          ; 020605FC


GamespySub_02060600::
; Contains a loop
; arm at 0x02060600, 0x84 bytes
; calls: Memset_02007E90, Sub_02060834, Sub_02060150, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02060600 f0402de9
	sub      sp, sp, #0x14            ; 02060604 14d04de2
	mov      r4, r0                   ; 02060608 0040a0e1
	mov      r5, #0                   ; 0206060C 0050a0e3
	mov      r0, r5                   ; 02060610 0500a0e1
	mov      r1, r4                   ; 02060614 0410a0e1
	mov      r2, #0x400               ; 02060618 012ba0e3
	bl       Memset_02007E90          ; 0206061C 1b9efeeb
	mov      r1, #0xff                ; 02060620 ff10a0e3
.loc_02060624:
	add      r0, r4, r5, lsl #8       ; 02060624 050484e0
	add      r5, r5, #1               ; 02060628 015085e2
	strb     r1, [r0, #0xe7]          ; 0206062C e710c0e5
	cmp      r5, #3                   ; 02060630 030055e3
	blt      .loc_02060624            ; 02060634 faffffba
	add      r5, sp, #0               ; 02060638 00508de2
	mov      r0, r5                   ; 0206063C 0500a0e1
	bl       Sub_02060834             ; 02060640 7b0000eb
	mov      r0, r5                   ; 02060644 0500a0e1
	bl       Sub_02060150             ; 02060648 c0feffeb
	mov      r6, r0                   ; 0206064C 0060a0e1
	mov      r7, #0                   ; 02060650 0070a0e3
	mov      r5, #0xe                 ; 02060654 0e50a0e3
.loc_02060658:
	add      r1, r4, r7, lsl #8       ; 02060658 071484e0
	mov      r0, r6                   ; 0206065C 0600a0e1
	mov      r2, r5                   ; 02060660 0520a0e1
	add      r1, r1, #0xf0            ; 02060664 f01081e2
	bl       MiCpuCopy8               ; 02060668 a49efeeb
	add      r7, r7, #1               ; 0206066C 017087e2
	cmp      r7, #2                   ; 02060670 020057e3
	blt      .loc_02060658            ; 02060674 f7ffffba
	mov      r0, #0                   ; 02060678 0000a0e3
	add      sp, sp, #0x14            ; 0206067C 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 02060680 f080bde8


GamespySub_02060684::
; General logic (not yet identified)
; arm at 0x02060684, 0x2C bytes
; calls: Memset_02007E90
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02060684 38402de9
	mov      r5, r0                   ; 02060688 0050a0e1
	mov      r4, r1                   ; 0206068C 0140a0e1
	add      r1, r5, r4, lsl #8       ; 02060690 041485e0
	mov      r0, #0                   ; 02060694 0000a0e3
	mov      r2, #0x100               ; 02060698 012ca0e3
	bl       Memset_02007E90          ; 0206069C fb9dfeeb
	add      r0, r5, r4, lsl #8       ; 020606A0 040485e0
	mov      r1, #0xff                ; 020606A4 ff10a0e3
	strb     r1, [r0, #0xe7]          ; 020606A8 e710c0e5
	pop      {r3, r4, r5, pc}         ; 020606AC 3880bde8


Sub_020606B0::
; Contains a loop
; arm at 0x020606B0, 0x184 bytes
; calls: MiCpuCopy8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020606B0 f8402de9
	sub      sp, sp, #0x10            ; 020606B4 10d04de2
	ldr      r4, [pc, #0x168]         ; 020606B8 68419fe5
	mov      lr, #0                   ; 020606BC 00e0a0e3
	and      ip, lr, #0               ; 020606C0 00c00ee2
	add      r5, r4, #0xff0000        ; 020606C4 ff5884e2
	and      r2, r2, #1               ; 020606C8 012002e2
	lsl      r6, ip, #2               ; 020606CC 0c61a0e1
	and      r3, r3, #3               ; 020606D0 033003e2
	and      r5, r1, r5               ; 020606D4 055001e0
	orr      r1, r3, r2, lsl #2       ; 020606D8 021183e1
	orr      r6, r6, r2, lsr #30      ; 020606DC 226f86e1
	lsl      r7, ip, #3               ; 020606E0 8c71a0e1
	and      r2, r0, r4               ; 020606E4 042000e0
	orr      r0, r1, r5, lsl #3       ; 020606E8 850181e1
	orr      r4, r0, r2, lsl #27      ; 020606EC 824d80e1
	lsl      r3, ip, #0x1b            ; 020606F0 8c3da0e1
	str      r4, [sp, #8]             ; 020606F4 08408de5
	orr      r7, r7, r5, lsr #29      ; 020606F8 a57e87e1
	orr      r0, ip, r6               ; 020606FC 06008ce1
	orr      r3, r3, r2, lsr #5       ; 02060700 a23283e1
	orr      r0, r7, r0               ; 02060704 000087e1
	orr      r5, r3, r0               ; 02060708 005083e1
	str      r5, [sp, #0xc]           ; 0206070C 0c508de5
	mov      r4, lr                   ; 02060710 0e40a0e1
	add      r1, sp, #8               ; 02060714 08108de2
.loc_02060718:
	ldrb     r0, [r1, lr]             ; 02060718 0e00d1e7
	eor      r0, r0, #0xd6            ; 0206071C d60020e2
	strb     r0, [r1, lr]             ; 02060720 0e00c1e7
	add      lr, lr, #1               ; 02060724 01e08ee2
	cmp      lr, #6                   ; 02060728 06005ee3
	blt      .loc_02060718            ; 0206072C f9ffffba
	; ptr 0x0211C3E0
	ldr      r3, [pc, #0xf4]          ; 02060730 f4309fe5
	mov      r6, #0                   ; 02060734 0060a0e3
	add      r0, sp, #8               ; 02060738 08008de2
.loc_0206073C:
	ldrb     r5, [r0, r6]             ; 0206073C 0650d0e7
	asr      r1, r5, #4               ; 02060740 4512a0e1
	and      r2, r1, #0xf             ; 02060744 0f2001e2
	and      r1, r5, #0xf             ; 02060748 0f1005e2
	ldrb     r2, [r3, r2]             ; 0206074C 0220d3e7
	ldrb     r1, [r3, r1]             ; 02060750 0110d3e7
	orr      r1, r1, r2, lsl #4       ; 02060754 021281e1
	strb     r1, [r0, r6]             ; 02060758 0610c0e7
	add      r6, r6, #1               ; 0206075C 016086e2
	cmp      r6, #5                   ; 02060760 050056e3
	blt      .loc_0206073C            ; 02060764 f4ffffba
	add      r5, sp, #0               ; 02060768 00508de2
	mov      r2, #8                   ; 0206076C 0820a0e3
	mov      r1, r5                   ; 02060770 0510a0e1
	bl       MiCpuCopy8               ; 02060774 619efeeb
	; ptr 0x0211C3C8
	ldr      r2, [pc, #0xb0]          ; 02060778 b0209fe5
	mov      r6, #0                   ; 0206077C 0060a0e3
	add      r0, sp, #8               ; 02060780 08008de2
.loc_02060784:
	ldrb     r3, [r5, r6]             ; 02060784 0630d5e7
	ldrb     r1, [r2, r6]             ; 02060788 0610d2e7
	add      r6, r6, #1               ; 0206078C 016086e2
	cmp      r6, #5                   ; 02060790 050056e3
	strb     r3, [r0, r1]             ; 02060794 0130c0e7
	blt      .loc_02060784            ; 02060798 f9ffffba
	ldrb     r1, [sp, #0xd]           ; 0206079C 0d10dde5
	mov      r0, #0                   ; 020607A0 0000a0e3
	ldr      r2, [sp, #8]             ; 020607A4 08209de5
	and      r1, r1, #7               ; 020607A8 071001e2
	strb     r0, [sp, #0xf]           ; 020607AC 0f00cde5
	strb     r0, [sp, #0xe]           ; 020607B0 0e00cde5
	strb     r1, [sp, #0xd]           ; 020607B4 0d10cde5
	ldr      r1, [sp, #0xc]           ; 020607B8 0c109de5
	lsl      ip, r2, #1               ; 020607BC 82c0a0e1
	lsl      r1, r1, #1               ; 020607C0 8110a0e1
	orr      r1, r1, r2, lsr #31      ; 020607C4 a21f81e1
	str      r1, [sp, #0xc]           ; 020607C8 0c108de5
	ldrb     r1, [sp, #0xd]           ; 020607CC 0d10dde5
	str      ip, [sp, #8]             ; 020607D0 08c08de5
	ldrb     r2, [sp, #8]             ; 020607D4 0820dde5
	asr      r1, r1, #3               ; 020607D8 c111a0e1
	and      r1, r1, #1               ; 020607DC 011001e2
	orr      r1, r2, r1               ; 020607E0 011082e1
	strb     r1, [sp, #8]             ; 020607E4 0810cde5
	add      r2, sp, #8               ; 020607E8 08208de2
.loc_020607EC:
	ldrb     r1, [r2, r0]             ; 020607EC 0010d2e7
	eor      r1, r1, #0x67            ; 020607F0 671021e2
	strb     r1, [r2, r0]             ; 020607F4 0010c2e7
	add      r0, r0, #1               ; 020607F8 010080e2
	cmp      r0, #6                   ; 020607FC 060050e3
	blt      .loc_020607EC            ; 02060800 f9ffffba
	ldrb     r0, [sp, #0xd]           ; 02060804 0d00dde5
	strb     r4, [sp, #0xf]           ; 02060808 0f40cde5
	strb     r4, [sp, #0xe]           ; 0206080C 0e40cde5
	and      r0, r0, #7               ; 02060810 070000e2
	strb     r0, [sp, #0xd]           ; 02060814 0d00cde5
	ldr      r0, [sp, #8]             ; 02060818 08009de5
	ldr      r1, [sp, #0xc]           ; 0206081C 0c109de5
	add      sp, sp, #0x10            ; 02060820 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02060824 f880bde8
	.word    0x0000FFFF          ; 02060828
	.word    0x0211C3E0          ; 0206082C
	.word    0x0211C3C8          ; 02060830


Sub_02060834::
; Uses multiply instructions
; Contains a loop
; arm at 0x02060834, 0x1C8 bytes
; calls: Sub_0205F704, Sub_0200EED0, Sub_0200EFAC, Sub_0200F054, Sub_0200F728, Thunk_020069C4, Sub_0200747C, Sub_020606B0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02060834 f8472de9
	sub      sp, sp, #0x24            ; 02060838 24d04de2
	mov      r5, r0                   ; 0206083C 0050a0e1
	mov      r8, #0                   ; 02060840 0080a0e3
	bl       Sub_0205F704             ; 02060844 aefbffeb
	bl       Sub_0200EED0             ; 02060848 a0b9feeb
	add      r6, sp, #0x14            ; 0206084C 14608de2
	mov      r0, r6                   ; 02060850 0600a0e1
	bl       Sub_0200EFAC             ; 02060854 d4b9feeb
	cmp      r0, #0                   ; 02060858 000050e3
	addne    sp, sp, #0x24            ; 0206085C 24d08d12
	movne    r0, r8                   ; 02060860 0800a011
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02060864 f887bd18
	add      r4, sp, #8               ; 02060868 08408de2
	mov      r0, r4                   ; 0206086C 0400a0e1
	bl       Sub_0200F054             ; 02060870 f7b9feeb
	cmp      r0, #0                   ; 02060874 000050e3
	addne    sp, sp, #0x24            ; 02060878 24d08d12
	movne    r0, r8                   ; 0206087C 0800a011
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02060880 f887bd18
	mov      r0, r6                   ; 02060884 0600a0e1
	mov      r1, r4                   ; 02060888 0410a0e1
	bl       Sub_0200F728             ; 0206088C a5bbfeeb
	mov      sb, r0                   ; 02060890 0090a0e1
	mov      r0, r8                   ; 02060894 0800a0e1
	subs     r2, sb, r0               ; 02060898 002059e0
	sbcs     r2, r1, r0               ; 0206089C 0020d1e0
	addlt    sp, sp, #0x24            ; 020608A0 24d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020608A4 f887bdb8
	bl       Thunk_020069C4           ; 020608A8 4598feeb
	cmp      r0, #0                   ; 020608AC 000050e3
	beq      .loc_020608BC            ; 020608B0 0100000a
	; func pointer
	ldr      r0, [pc, #0x130]         ; 020608B4 30019fe5
	adds     sb, sb, r0               ; 020608B8 009099e0
.loc_020608BC:
	add      r0, sp, #0               ; 020608BC 00008de2
	bl       Sub_0200747C             ; 020608C0 ed9afeeb
	ldrb     r0, [sp, #1]             ; 020608C4 0100dde5
	ldr      r6, [pc, #0x120]         ; 020608C8 20619fe5
	ldr      r7, [pc, #0x120]         ; 020608CC 20719fe5
	ldrb     r1, [sp]                 ; 020608D0 0010dde5
	lsl      r0, r0, #8               ; 020608D4 0004a0e1
	mla      r4, sb, r6, r7           ; 020608D8 997624e0
	orr      r1, r0, r1, lsl #16      ; 020608DC 011880e1
	ldrb     r2, [sp, #2]             ; 020608E0 0220dde5
	ldrb     sl, [sp, #4]             ; 020608E4 04a0dde5
	ldr      r0, [pc, #0x108]         ; 020608E8 08019fe5
	orr      r1, r2, r1               ; 020608EC 011082e1
	cmp      r1, r0                   ; 020608F0 000051e1
	movne    r1, #1                   ; 020608F4 0110a013
	lsr      r2, r4, #0x10            ; 020608F8 2428a0e1
	mov      r0, #0x3e8               ; 020608FC fa0fa0e3
	mul      r3, r2, r0               ; 02060900 920003e0
	ldrb     ip, [sp, #3]             ; 02060904 03c0dde5
	ldrb     r0, [sp, #5]             ; 02060908 0500dde5
	lsl      sb, sl, #8               ; 0206090C 0a94a0e1
	orr      sl, sb, ip, lsl #16      ; 02060910 0ca889e1
	moveq    r1, #0                   ; 02060914 0010a003
	ldrh     r2, [r5, #0x12]          ; 02060918 b221d5e1
	lsr      r3, r3, #0x10            ; 0206091C 2338a0e1
	strh     r3, [r5, #0x10]          ; 02060920 b031c5e1
	str      r8, [r5]                 ; 02060924 008085e5
	str      r8, [r5, #4]             ; 02060928 048085e5
	cmp      r2, #0                   ; 0206092C 000052e3
	and      sb, r1, #0xff            ; 02060930 ff9001e2
	orr      sl, r0, sl               ; 02060934 0aa080e1
	bne      .loc_02060998            ; 02060938 1600001a
	cmp      r8, r8                   ; 0206093C 080058e1
	str      r8, [r5, #8]             ; 02060940 088085e5
	str      r8, [r5, #0xc]           ; 02060944 0c8085e5
	cmpeq    r8, r8                   ; 02060948 08005801
	bne      .loc_020609E0            ; 0206094C 2300001a
.loc_02060950:
	mul      r0, r4, r6               ; 02060950 940600e0
	adds     r4, r0, r7               ; 02060954 074090e0
	bne      .loc_02060968            ; 02060958 0200001a
.loc_0206095C:
	mul      r0, r4, r6               ; 0206095C 940600e0
	adds     r4, r0, r7               ; 02060960 074090e0
	beq      .loc_0206095C            ; 02060964 fcffff0a
.loc_02060968:
	strh     r4, [r5, #0x12]          ; 02060968 b241c5e1
	ldrh     r0, [r5, #0x12]          ; 0206096C b201d5e1
	mov      r1, sl                   ; 02060970 0a10a0e1
	mov      r2, sb                   ; 02060974 0920a0e1
	mov      r3, r8                   ; 02060978 0830a0e1
	bl       Sub_020606B0             ; 0206097C 4bffffeb
	cmp      r1, #0                   ; 02060980 000051e3
	str      r0, [r5, #8]             ; 02060984 080085e5
	str      r1, [r5, #0xc]           ; 02060988 0c1085e5
	cmpeq    r0, #0                   ; 0206098C 00005003
	beq      .loc_02060950            ; 02060990 eeffff0a
	b        .loc_020609E0            ; 02060994 110000ea
.loc_02060998:
	cmp      r8, r8                   ; 02060998 080058e1
	str      r8, [r5, #8]             ; 0206099C 088085e5
	str      r8, [r5, #0xc]           ; 020609A0 0c8085e5
	cmpeq    r8, r8                   ; 020609A4 08005801
	bne      .loc_020609E0            ; 020609A8 0c00001a
.loc_020609AC:
	ldrh     r0, [r5, #0x12]          ; 020609AC b201d5e1
	mov      r1, sl                   ; 020609B0 0a10a0e1
	mov      r2, sb                   ; 020609B4 0920a0e1
	add      r0, r0, #1               ; 020609B8 010080e2
	strh     r0, [r5, #0x12]          ; 020609BC b201c5e1
	ldrh     r0, [r5, #0x12]          ; 020609C0 b201d5e1
	mov      r3, r8                   ; 020609C4 0830a0e1
	bl       Sub_020606B0             ; 020609C8 38ffffeb
	cmp      r1, #0                   ; 020609CC 000051e3
	str      r0, [r5, #8]             ; 020609D0 080085e5
	str      r1, [r5, #0xc]           ; 020609D4 0c1085e5
	cmpeq    r0, #0                   ; 020609D8 00005003
	beq      .loc_020609AC            ; 020609DC f2ffff0a
.loc_020609E0:
	mov      r0, #1                   ; 020609E0 0100a0e3
	add      sp, sp, #0x24            ; 020609E4 24d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020609E8 f887bde8
	; func pointer -> OsGetTick
	.word    0x02006A3C          ; 020609EC
	.word    0x5D588B65          ; 020609F0
	.word    0x00269EC3          ; 020609F4
	.word    0x000009BF          ; 020609F8


Sub_020609FC::
; General logic (not yet identified)
; arm at 0x020609FC, 0x48 bytes
; calls: Sub_02060834, Sub_0205F830
; called from 2 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020609FC 30402de9
	sub      sp, sp, #0x14            ; 02060A00 14d04de2
	add      r4, sp, #0               ; 02060A04 00408de2
	mov      r5, r0                   ; 02060A08 0050a0e1
	mov      r0, r4                   ; 02060A0C 0400a0e1
	bl       Sub_02060834             ; 02060A10 87ffffeb
	cmp      r0, #0                   ; 02060A14 000050e3
	addeq    sp, sp, #0x14            ; 02060A18 14d08d02
	moveq    r0, #0                   ; 02060A1C 0000a003
	popeq    {r4, r5, pc}             ; 02060A20 3080bd08
	mov      r0, r4                   ; 02060A24 0400a0e1
	mov      r1, r5                   ; 02060A28 0510a0e1
	bl       Sub_0205F830             ; 02060A2C 7ffbffeb
	cmp      r0, #0                   ; 02060A30 000050e3
	movne    r0, #1                   ; 02060A34 0100a013
	moveq    r0, #0                   ; 02060A38 0000a003
	add      sp, sp, #0x14            ; 02060A3C 14d08de2
	pop      {r4, r5, pc}             ; 02060A40 3080bde8


Sub_02060A44::
; General logic (not yet identified)
; arm at 0x02060A44, 0x50 bytes
; calls: Sub_0205F704, Sub_0205F830
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02060A44 30402de9
	sub      sp, sp, #0x14            ; 02060A48 14d04de2
	mov      r5, r0                   ; 02060A4C 0050a0e1
	add      r0, sp, #0               ; 02060A50 00008de2
	mov      r4, r1                   ; 02060A54 0140a0e1
	bl       Sub_0205F704             ; 02060A58 29fbffeb
	add      ip, r5, #8               ; 02060A5C 08c085e2
	ldm      ip, {r2, r3}             ; 02060A60 0c009ce8
	stm      r5, {r2, r3}             ; 02060A64 0c0085e8
	add      r1, sp, #8               ; 02060A68 08108de2
	ldm      r1, {r2, r3}             ; 02060A6C 0c0091e8
	mov      r0, r5                   ; 02060A70 0500a0e1
	mov      r1, r4                   ; 02060A74 0410a0e1
	stm      ip, {r2, r3}             ; 02060A78 0c008ce8
	bl       Sub_0205F830             ; 02060A7C 6bfbffeb
	cmp      r0, #0                   ; 02060A80 000050e3
	movne    r0, #1                   ; 02060A84 0100a013
	moveq    r0, #0                   ; 02060A88 0000a003
	add      sp, sp, #0x14            ; 02060A8C 14d08de2
	pop      {r4, r5, pc}             ; 02060A90 3080bde8


Sub_02060A94::
; Uses multiply instructions
; Contains a loop
; arm at 0x02060A94, 0x194 bytes
; calls: Sub_0205F704, Sub_0200EED0, Sub_0200EFAC, Sub_0200F054, Sub_0200F728, Thunk_020069C4, Sub_0200747C, Sub_020606B0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02060A94 f8472de9
	sub      sp, sp, #0x24            ; 02060A98 24d04de2
	add      r1, sp, #0               ; 02060A9C 00108de2
	mov      r7, #0                   ; 02060AA0 0070a0e3
	mov      r5, r0                   ; 02060AA4 0050a0e1
	strb     r7, [r1]                 ; 02060AA8 0070c1e5
	strb     r7, [r1, #1]             ; 02060AAC 0170c1e5
	strb     r7, [r1, #2]             ; 02060AB0 0270c1e5
	strb     r7, [r1, #3]             ; 02060AB4 0370c1e5
	strb     r7, [r1, #4]             ; 02060AB8 0470c1e5
	strb     r7, [r1, #5]             ; 02060ABC 0570c1e5
	bl       Sub_0205F704             ; 02060AC0 0ffbffeb
	bl       Sub_0200EED0             ; 02060AC4 01b9feeb
	add      r6, sp, #0x14            ; 02060AC8 14608de2
	mov      r0, r6                   ; 02060ACC 0600a0e1
	bl       Sub_0200EFAC             ; 02060AD0 35b9feeb
	cmp      r0, #0                   ; 02060AD4 000050e3
	addne    sp, sp, #0x24            ; 02060AD8 24d08d12
	movne    r0, r7                   ; 02060ADC 0700a011
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02060AE0 f887bd18
	add      r4, sp, #8               ; 02060AE4 08408de2
	mov      r0, r4                   ; 02060AE8 0400a0e1
	bl       Sub_0200F054             ; 02060AEC 58b9feeb
	cmp      r0, #0                   ; 02060AF0 000050e3
	addne    sp, sp, #0x24            ; 02060AF4 24d08d12
	movne    r0, r7                   ; 02060AF8 0700a011
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02060AFC f887bd18
	mov      r0, r6                   ; 02060B00 0600a0e1
	mov      r1, r4                   ; 02060B04 0410a0e1
	bl       Sub_0200F728             ; 02060B08 06bbfeeb
	mov      r8, r0                   ; 02060B0C 0080a0e1
	subs     r0, r8, r7               ; 02060B10 070058e0
	sbcs     r0, r1, r7               ; 02060B14 0700d1e0
	addlt    sp, sp, #0x24            ; 02060B18 24d08db2
	movlt    r0, r7                   ; 02060B1C 0700a0b1
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02060B20 f887bdb8
	bl       Thunk_020069C4           ; 02060B24 a697feeb
	cmp      r0, #0                   ; 02060B28 000050e3
	beq      .loc_02060B38            ; 02060B2C 0100000a
	; func pointer
	ldr      r0, [pc, #0xe0]          ; 02060B30 e0009fe5
	adds     r8, r8, r0               ; 02060B34 008098e0
.loc_02060B38:
	add      r0, sp, #0               ; 02060B38 00008de2
	bl       Sub_0200747C             ; 02060B3C 4e9afeeb
	ldrb     r0, [sp, #1]             ; 02060B40 0100dde5
	ldr      r6, [pc, #0xd0]          ; 02060B44 d0609fe5
	ldr      r7, [pc, #0xd0]          ; 02060B48 d0709fe5
	ldrb     r1, [sp]                 ; 02060B4C 0010dde5
	lsl      r0, r0, #8               ; 02060B50 0004a0e1
	mla      r4, r8, r6, r7           ; 02060B54 987624e0
	orr      r1, r0, r1, lsl #16      ; 02060B58 011880e1
	ldrb     r2, [sp, #2]             ; 02060B5C 0220dde5
	ldrb     sb, [sp, #4]             ; 02060B60 0490dde5
	ldr      r0, [pc, #0xb8]          ; 02060B64 b8009fe5
	orr      r1, r2, r1               ; 02060B68 011082e1
	cmp      r1, r0                   ; 02060B6C 000051e1
	movne    r1, #1                   ; 02060B70 0110a013
	lsr      r2, r4, #0x10            ; 02060B74 2428a0e1
	mov      r0, #0x3e8               ; 02060B78 fa0fa0e3
	mul      r3, r2, r0               ; 02060B7C 920003e0
	ldrb     sl, [sp, #3]             ; 02060B80 03a0dde5
	lsl      r8, sb, #8               ; 02060B84 0984a0e1
	moveq    r1, #0                   ; 02060B88 0010a003
	mov      r2, #0                   ; 02060B8C 0020a0e3
	ldrb     r0, [sp, #5]             ; 02060B90 0500dde5
	orr      r8, r8, sl, lsl #16      ; 02060B94 0a8888e1
	lsr      r3, r3, #0x10            ; 02060B98 2338a0e1
	cmp      r2, #0                   ; 02060B9C 000052e3
	strh     r3, [r5, #0x10]          ; 02060BA0 b031c5e1
	str      r2, [r5, #8]             ; 02060BA4 082085e5
	str      r2, [r5, #0xc]           ; 02060BA8 0c2085e5
	cmpeq    r2, #0                   ; 02060BAC 00005203
	and      sb, r1, #0xff            ; 02060BB0 ff9001e2
	orr      sl, r0, r8               ; 02060BB4 08a080e1
	bne      .loc_02060C0C            ; 02060BB8 1300001a
	mov      r8, r2                   ; 02060BBC 0280a0e1
.loc_02060BC0:
	b        .loc_02060BC4            ; 02060BC0 ffffffea
.loc_02060BC4:
	mla      r4, r6, r4, r7           ; 02060BC4 967424e0
	cmp      r4, #0                   ; 02060BC8 000054e3
	ldrhne   r2, [r5, #0x12]          ; 02060BCC b221d511
	lslne    r0, r4, #0x10            ; 02060BD0 0408a011
	lsrne    r1, r0, #0x10            ; 02060BD4 2018a011
	cmpne    r2, r0, lsr #16          ; 02060BD8 20085211
	beq      .loc_02060BC4            ; 02060BDC f8ffff0a
	strh     r1, [r5, #0x12]          ; 02060BE0 b211c5e1
	ldrh     r0, [r5, #0x12]          ; 02060BE4 b201d5e1
	mov      r1, sl                   ; 02060BE8 0a10a0e1
	mov      r2, sb                   ; 02060BEC 0920a0e1
	mov      r3, r8                   ; 02060BF0 0830a0e1
	bl       Sub_020606B0             ; 02060BF4 adfeffeb
	cmp      r1, #0                   ; 02060BF8 000051e3
	str      r0, [r5, #8]             ; 02060BFC 080085e5
	str      r1, [r5, #0xc]           ; 02060C00 0c1085e5
	cmpeq    r0, #0                   ; 02060C04 00005003
	beq      .loc_02060BC0            ; 02060C08 ecffff0a
.loc_02060C0C:
	mov      r0, #1                   ; 02060C0C 0100a0e3
	add      sp, sp, #0x24            ; 02060C10 24d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02060C14 f887bde8
	; func pointer -> OsGetTick
	.word    0x02006A3C          ; 02060C18
	.word    0x5D588B65          ; 02060C1C
	.word    0x00269EC3          ; 02060C20
	.word    0x000009BF          ; 02060C24


Sub_02060C28::
; General logic (not yet identified)
; arm at 0x02060C28, 0x54 bytes
; calls: Sub_0205F704
; called from 5 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02060C28 30402de9
	sub      sp, sp, #0x14            ; 02060C2C 14d04de2
	add      r5, sp, #0               ; 02060C30 00508de2
	mov      r4, r0                   ; 02060C34 0040a0e1
	mov      r0, r5                   ; 02060C38 0500a0e1
	bl       Sub_0205F704             ; 02060C3C b0faffeb
	ldm      r5, {r2, r3}             ; 02060C40 0c0095e8
	stm      r4, {r2, r3}             ; 02060C44 0c0084e8
	add      r1, sp, #8               ; 02060C48 08108de2
	add      r0, r4, #8               ; 02060C4C 080084e2
	ldm      r1, {r2, r3}             ; 02060C50 0c0091e8
	stm      r0, {r2, r3}             ; 02060C54 0c0080e8
	ldr      r0, [sp, #4]             ; 02060C58 04009de5
	ldr      r2, [sp]                 ; 02060C5C 00209de5
	cmp      r0, #0                   ; 02060C60 000050e3
	mov      r0, #0                   ; 02060C64 0000a0e3
	cmpeq    r2, #0                   ; 02060C68 00005203
	movne    r0, #1                   ; 02060C6C 0100a013
	str      r0, [r4, #0x10]          ; 02060C70 100084e5
	add      sp, sp, #0x14            ; 02060C74 14d08de2
	pop      {r4, r5, pc}             ; 02060C78 3080bde8


GamespySub_02060C7C::
; General logic (not yet identified)
; arm at 0x02060C7C, 0x50 bytes
; calls: Sub_0205F704
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 02060C7C 00402de9
	sub      sp, sp, #0x14            ; 02060C80 14d04de2
	add      r0, sp, #0               ; 02060C84 00008de2
	bl       Sub_0205F704             ; 02060C88 9dfaffeb
	ldr      r0, [sp, #0xc]           ; 02060C8C 0c009de5
	ldr      r2, [sp, #8]             ; 02060C90 08209de5
	cmp      r0, #0                   ; 02060C94 000050e3
	cmpeq    r2, #0                   ; 02060C98 00005203
	mov      r0, #0                   ; 02060C9C 0000a0e3
	bne      .loc_02060CC0            ; 02060CA0 0600001a
	ldr      r1, [sp, #4]             ; 02060CA4 04109de5
	ldr      r2, [sp]                 ; 02060CA8 00209de5
	cmp      r1, r0                   ; 02060CAC 000051e1
	cmpeq    r2, r0                   ; 02060CB0 00005201
	addeq    sp, sp, #0x14            ; 02060CB4 14d08d02
	moveq    r0, #1                   ; 02060CB8 0100a003
	ldmeq    sp!, {pc}                ; 02060CBC 0080bd08
.loc_02060CC0:
	mov      r0, #0                   ; 02060CC0 0000a0e3
	add      sp, sp, #0x14            ; 02060CC4 14d08de2
	ldm      sp!, {pc}                ; 02060CC8 0080bde8


Sub_02060CCC::
; Uses multiply instructions
; Contains a loop
; arm at 0x02060CCC, 0x17C bytes
; calls: MiCpuFill8, MiCpuCopy8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02060CCC f84f2de9
	sub      sp, sp, #8               ; 02060CD0 08d04de2
	ldr      r4, [pc, #0x164]         ; 02060CD4 64419fe5
	mov      r6, #3                   ; 02060CD8 0360a0e3
	umull    r4, r5, r1, r4           ; 02060CDC 914485e0
	lsr      r5, r5, #1               ; 02060CE0 a550a0e1
	umull    r4, r5, r6, r5           ; 02060CE4 964585e0
	subs     r5, r1, r4               ; 02060CE8 045051e0
	movne    r5, #4                   ; 02060CEC 0450a013
	str      r2, [sp]                 ; 02060CF0 00208de5
	mov      sl, r0                   ; 02060CF4 00a0a0e1
	ldr      r4, [pc, #0x140]         ; 02060CF8 40419fe5
	ldr      r0, [sp]                 ; 02060CFC 00009de5
	moveq    r5, #0                   ; 02060D00 0050a003
	cmp      r0, #0                   ; 02060D04 000050e3
	umull    r0, r2, r1, r4           ; 02060D08 910482e0
	lsr      r2, r2, #1               ; 02060D0C a220a0e1
	addeq    sp, sp, #8               ; 02060D10 08d08d02
	add      r0, r5, r2, lsl #2       ; 02060D14 020185e0
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02060D18 f88fbd08
	cmp      r3, r0                   ; 02060D1C 000053e1
	addlo    sp, sp, #8               ; 02060D20 08d08d32
	mvnlo    r0, #0                   ; 02060D24 0000e033
	poplo    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02060D28 f88fbd38
	add      r7, sl, r1               ; 02060D2C 01708ae0
	ldr      r8, [sp]                 ; 02060D30 00809de5
	cmp      sl, r7                   ; 02060D34 07005ae1
	beq      .loc_02060E30            ; 02060D38 3c00000a
	; ptr 0x021513A8
	ldr      r5, [pc, #0x100]         ; 02060D3C 00519fe5
	add      fp, sp, #4               ; 02060D40 04b08de2
.loc_02060D44:
	sub      sb, r7, sl               ; 02060D44 0a9047e0
	lsl      r0, sb, #3               ; 02060D48 8901a0e1
	umull    r1, r2, r0, r4           ; 02060D4C 901482e0
	lsr      r2, r2, #2               ; 02060D50 2221a0e1
	mov      r1, #6                   ; 02060D54 0610a0e3
	umull    r2, r3, r1, r2           ; 02060D58 912283e0
	subs     r2, r0, r2               ; 02060D5C 022050e0
	umull    r1, r2, r0, r4           ; 02060D60 901482e0
	movne    r3, #1                   ; 02060D64 0130a013
	moveq    r3, #0                   ; 02060D68 0030a003
	add      r6, r3, r2, lsr #2       ; 02060D6C 226183e0
	cmp      sb, #3                   ; 02060D70 030059e3
	movge    sb, #3                   ; 02060D74 0390a0a3
	mov      r0, fp                   ; 02060D78 0b00a0e1
	mov      r1, #0                   ; 02060D7C 0010a0e3
	mov      r2, #3                   ; 02060D80 0320a0e3
	bl       MiCpuFill8               ; 02060D84 7f9cfeeb
	mov      r0, sl                   ; 02060D88 0a00a0e1
	mov      r1, fp                   ; 02060D8C 0b10a0e1
	mov      r2, sb                   ; 02060D90 0920a0e1
	bl       MiCpuCopy8               ; 02060D94 d99cfeeb
	ldrb     r0, [sp, #4]             ; 02060D98 0400dde5
	ldr      r1, [r5]                 ; 02060D9C 001095e5
	cmp      r6, #2                   ; 02060DA0 020056e3
	asr      r0, r0, #2               ; 02060DA4 4001a0e1
	ldrsb    r0, [r1, r0]             ; 02060DA8 d00091e1
	strb     r0, [r8]                 ; 02060DAC 0000c8e5
	movlo    r0, #0x2a                ; 02060DB0 2a00a033
	blo      .loc_02060DD4            ; 02060DB4 0600003a
	ldrb     r2, [sp, #4]             ; 02060DB8 0420dde5
	ldrb     r1, [sp, #5]             ; 02060DBC 0510dde5
	ldr      r0, [r5]                 ; 02060DC0 000095e5
	lsl      r2, r2, #4               ; 02060DC4 0222a0e1
	and      r2, r2, #0x3f            ; 02060DC8 3f2002e2
	orr      r1, r2, r1, asr #4       ; 02060DCC 411282e1
	ldrsb    r0, [r0, r1]             ; 02060DD0 d10090e1
.loc_02060DD4:
	strb     r0, [r8, #1]             ; 02060DD4 0100c8e5
	cmp      r6, #3                   ; 02060DD8 030056e3
	movlo    r0, #0x2a                ; 02060DDC 2a00a033
	blo      .loc_02060E00            ; 02060DE0 0600003a
	ldrb     r2, [sp, #5]             ; 02060DE4 0520dde5
	ldrb     r1, [sp, #6]             ; 02060DE8 0610dde5
	ldr      r0, [r5]                 ; 02060DEC 000095e5
	lsl      r2, r2, #2               ; 02060DF0 0221a0e1
	and      r2, r2, #0x3f            ; 02060DF4 3f2002e2
	orr      r1, r2, r1, asr #6       ; 02060DF8 411382e1
	ldrsb    r0, [r0, r1]             ; 02060DFC d10090e1
.loc_02060E00:
	strb     r0, [r8, #2]             ; 02060E00 0200c8e5
	cmp      r6, #4                   ; 02060E04 040056e3
	ldrbhs   r0, [sp, #6]             ; 02060E08 0600dd25
	ldrhs    r1, [r5]                 ; 02060E0C 00109525
	add      sl, sl, sb               ; 02060E10 09a08ae0
	andhs    r0, r0, #0x3f            ; 02060E14 3f000022
	ldrsbhs  r0, [r1, r0]             ; 02060E18 d0009121
	movlo    r0, #0x2a                ; 02060E1C 2a00a033
	strb     r0, [r8, #3]             ; 02060E20 0300c8e5
	cmp      sl, r7                   ; 02060E24 07005ae1
	add      r8, r8, #4               ; 02060E28 048088e2
	bne      .loc_02060D44            ; 02060E2C c4ffff1a
.loc_02060E30:
	ldr      r0, [sp]                 ; 02060E30 00009de5
	sub      r0, r8, r0               ; 02060E34 000048e0
	add      sp, sp, #8               ; 02060E38 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02060E3C f88fbde8
	.word    0xAAAAAAAB          ; 02060E40
	.word    0x021513A8          ; 02060E44


Sub_02060E48::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02060E48, 0x15C bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02060E48 f8402de9
	tst      r1, #3                   ; 02060E4C 030011e3
	mvnne    r0, #0                   ; 02060E50 0000e013
	popne    {r3, r4, r5, r6, r7, pc} ; 02060E54 f880bd18
	mov      r5, #0                   ; 02060E58 0050a0e3
	mov      r6, r5                   ; 02060E5C 0560a0e1
	cmp      r1, #0                   ; 02060E60 000051e3
	ble      .loc_02060E80            ; 02060E64 050000da
.loc_02060E68:
	ldrsb    r4, [r0, r6]             ; 02060E68 d64090e1
	add      r6, r6, #1               ; 02060E6C 016086e2
	cmp      r4, #0x2a                ; 02060E70 2a0054e3
	addne    r5, r5, #6               ; 02060E74 06508512
	cmp      r6, r1                   ; 02060E78 010056e1
	blt      .loc_02060E68            ; 02060E7C f9ffffba
.loc_02060E80:
	asr      ip, r5, #2               ; 02060E80 45c1a0e1
	add      ip, r5, ip, lsr #29      ; 02060E84 acce85e0
	asr      ip, ip, #3               ; 02060E88 ccc1a0e1
	cmp      r2, #0                   ; 02060E8C 000052e3
	moveq    r0, ip                   ; 02060E90 0c00a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 02060E94 f880bd08
	cmp      r3, ip                   ; 02060E98 0c0053e1
	mvnlo    r0, #0                   ; 02060E9C 0000e033
	poplo    {r3, r4, r5, r6, r7, pc} ; 02060EA0 f880bd38
	cmp      r1, #0                   ; 02060EA4 000051e3
	moveq    r0, #0                   ; 02060EA8 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02060EAC f880bd08
	mov      r1, r2                   ; 02060EB0 0210a0e1
.loc_02060EB4:
	mov      r7, #0                   ; 02060EB4 0070a0e3
	mov      r3, r7                   ; 02060EB8 0730a0e1
	add      r6, sp, #0               ; 02060EBC 00608de2
	mov      r4, #0x3f                ; 02060EC0 3f40a0e3
	mov      r5, #0x3e                ; 02060EC4 3e50a0e3
.loc_02060EC8:
	ldrsb    lr, [r0, r7]             ; 02060EC8 d7e090e1
	cmp      lr, #0x41                ; 02060ECC 41005ee3
	blt      .loc_02060EE4            ; 02060ED0 030000ba
	cmp      lr, #0x5a                ; 02060ED4 5a005ee3
	suble    lr, lr, #0x41            ; 02060ED8 41e04ed2
	strble   lr, [r6, r7]             ; 02060EDC 07e0c6d7
	ble      .loc_02060F2C            ; 02060EE0 110000da
.loc_02060EE4:
	cmp      lr, #0x61                ; 02060EE4 61005ee3
	blt      .loc_02060EFC            ; 02060EE8 030000ba
	cmp      lr, #0x7a                ; 02060EEC 7a005ee3
	suble    lr, lr, #0x47            ; 02060EF0 47e04ed2
	strble   lr, [r6, r7]             ; 02060EF4 07e0c6d7
	ble      .loc_02060F2C            ; 02060EF8 0b0000da
.loc_02060EFC:
	cmp      lr, #0x30                ; 02060EFC 30005ee3
	blt      .loc_02060F14            ; 02060F00 030000ba
	cmp      lr, #0x39                ; 02060F04 39005ee3
	addle    lr, lr, #4               ; 02060F08 04e08ed2
	strble   lr, [r6, r7]             ; 02060F0C 07e0c6d7
	ble      .loc_02060F2C            ; 02060F10 050000da
.loc_02060F14:
	cmp      lr, #0x2e                ; 02060F14 2e005ee3
	strbeq   r5, [r6, r7]             ; 02060F18 0750c607
	beq      .loc_02060F2C            ; 02060F1C 0200000a
	cmp      lr, #0x2d                ; 02060F20 2d005ee3
	strbeq   r4, [r6, r7]             ; 02060F24 0740c607
	strbne   r3, [r6, r7]             ; 02060F28 0730c617
.loc_02060F2C:
	add      r7, r7, #1               ; 02060F2C 017087e2
	cmp      r7, #4                   ; 02060F30 040057e3
	blt      .loc_02060EC8            ; 02060F34 e3ffffba
	ldrsb    r5, [sp, #1]             ; 02060F38 d150dde1
	ldrsb    r4, [sp]                 ; 02060F3C d040dde1
	add      r3, r1, #1               ; 02060F40 013081e2
	asr      lr, r5, #4               ; 02060F44 45e2a0e1
	orr      r4, lr, r4, lsl #2       ; 02060F48 04418ee1
	sub      r6, r3, r2               ; 02060F4C 026043e0
	strb     r4, [r1]                 ; 02060F50 0040c1e5
	cmp      r6, ip                   ; 02060F54 0c0056e1
	add      r0, r0, #4               ; 02060F58 040080e2
	bge      .loc_02060F9C            ; 02060F5C 0e0000aa
	ldrsb    lr, [sp, #2]             ; 02060F60 d2e0dde1
	add      r3, r1, #2               ; 02060F64 023081e2
	sub      r6, r3, r2               ; 02060F68 026043e0
	asr      r3, lr, #2               ; 02060F6C 4e31a0e1
	orr      r3, r3, r5, lsl #4       ; 02060F70 053283e1
	strb     r3, [r1, #1]             ; 02060F74 0130c1e5
	cmp      r6, ip                   ; 02060F78 0c0056e1
	bge      .loc_02060F9C            ; 02060F7C 060000aa
	ldrsb    r3, [sp, #3]             ; 02060F80 d330dde1
	orr      r3, r3, lr, lsl #6       ; 02060F84 0e3383e1
	strb     r3, [r1, #2]             ; 02060F88 0230c1e5
	add      r1, r1, #3               ; 02060F8C 031081e2
	sub      r6, r1, r2               ; 02060F90 026041e0
	cmp      r6, ip                   ; 02060F94 0c0056e1
	blt      .loc_02060EB4            ; 02060F98 c5ffffba
.loc_02060F9C:
	mov      r0, r6                   ; 02060F9C 0600a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02060FA0 f880bde8


Sub_02060FA4::
; Leaf function (calls nothing)
; arm at 0x02060FA4, 0x20 bytes
; called from 0 known site(s)
	.arm
	cmp      r0, #0                   ; 02060FA4 000050e3
	ldrne    r1, [pc, #0x10]          ; 02060FA8 10109f15
	ldrne    r1, [r1, #4]             ; 02060FAC 04109115
	strne    r1, [r0]                 ; 02060FB0 00108015
	ldr      r0, [pc, #4]             ; 02060FB4 04009fe5
	ldr      r0, [r0]                 ; 02060FB8 000090e5
	bx       lr                       ; 02060FBC 1eff2fe1
	.word    0x02168F20          ; 02060FC0


Sub_02060FC4::
; Leaf function (calls nothing)
; arm at 0x02060FC4, 0xDC bytes
; called from 0 known site(s)
	.arm
	cmp      r0, #0                   ; 02060FC4 000050e3
	ldrne    r2, [pc, #0xcc]          ; 02060FC8 cc209f15
	ldrne    r2, [r2, #4]             ; 02060FCC 04209215
	strne    r2, [r0]                 ; 02060FD0 00208015
	cmp      r1, #0                   ; 02060FD4 000051e3
	beq      .loc_02061090            ; 02060FD8 2c00000a
	ldr      r0, [pc, #0xb8]          ; 02060FDC b8009fe5
	ldr      r0, [r0]                 ; 02060FE0 000090e5
	cmp      r0, #0x15                ; 02060FE4 150050e3
	addls    pc, pc, r0, lsl #2       ; 02060FE8 00f18f90
	b        .loc_02061088            ; 02060FEC 250000ea
.loc_02060FF0:
	b        .loc_02061088            ; 02060FF0 240000ea
.loc_02060FF4:
	b        .loc_02061068            ; 02060FF4 1b0000ea
.loc_02060FF8:
	b        .loc_02061048            ; 02060FF8 120000ea
.loc_02060FFC:
	b        .loc_02061048            ; 02060FFC 110000ea
.loc_02061000:
	b        .loc_02061048            ; 02061000 100000ea
.loc_02061004:
	b        .loc_02061048            ; 02061004 0f0000ea
.loc_02061008:
	b        .loc_0206104C            ; 02061008 0f0000ea
.loc_0206100C:
	b        .loc_02061058            ; 0206100C 110000ea
.loc_02061010:
	b        .loc_02061048            ; 02061010 0c0000ea
.loc_02061014:
	b        .loc_02061068            ; 02061014 130000ea
.loc_02061018:
	b        .loc_02061060            ; 02061018 100000ea
.loc_0206101C:
	b        .loc_02061060            ; 0206101C 0f0000ea
.loc_02061020:
	b        .loc_02061060            ; 02061020 0e0000ea
.loc_02061024:
	b        .loc_02061070            ; 02061024 110000ea
.loc_02061028:
	b        .loc_02061078            ; 02061028 120000ea
.loc_0206102C:
	b        .loc_02061080            ; 0206102C 130000ea
.loc_02061030:
	b        .loc_02061078            ; 02061030 100000ea
.loc_02061034:
	b        .loc_02061080            ; 02061034 110000ea
.loc_02061038:
	b        .loc_02061078            ; 02061038 0e0000ea
.loc_0206103C:
	b        .loc_02061080            ; 0206103C 0f0000ea
.loc_02061040:
	b        .loc_02061060            ; 02061040 060000ea
.loc_02061044:
	b        .loc_02061054            ; 02061044 020000ea
.loc_02061048:
	b        .loc_02061078            ; 02061048 0a0000ea
.loc_0206104C:
	mov      r0, #3                   ; 0206104C 0300a0e3
	b        .loc_0206108C            ; 02061050 0d0000ea
.loc_02061054:
	b        .loc_02061080            ; 02061054 090000ea
.loc_02061058:
	mov      r0, #4                   ; 02061058 0400a0e3
	b        .loc_0206108C            ; 0206105C 0a0000ea
.loc_02061060:
	mov      r0, #1                   ; 02061060 0100a0e3
	b        .loc_0206108C            ; 02061064 080000ea
.loc_02061068:
	mov      r0, #7                   ; 02061068 0700a0e3
	b        .loc_0206108C            ; 0206106C 060000ea
.loc_02061070:
	mov      r0, #5                   ; 02061070 0500a0e3
	b        .loc_0206108C            ; 02061074 040000ea
.loc_02061078:
	mov      r0, #6                   ; 02061078 0600a0e3
	b        .loc_0206108C            ; 0206107C 020000ea
.loc_02061080:
	mov      r0, #2                   ; 02061080 0200a0e3
	b        .loc_0206108C            ; 02061084 000000ea
.loc_02061088:
	mov      r0, #0                   ; 02061088 0000a0e3
.loc_0206108C:
	str      r0, [r1]                 ; 0206108C 000081e5
.loc_02061090:
	ldr      r0, [pc, #4]             ; 02061090 04009fe5
	ldr      r0, [r0]                 ; 02061094 000090e5
	bx       lr                       ; 02061098 1eff2fe1
	.word    0x02168F20          ; 0206109C


Sub_020610A0::
; Leaf function (calls nothing)
; arm at 0x020610A0, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 020610A0 14009fe5
	ldr      r1, [r0]                 ; 020610A4 001090e5
	cmp      r1, #9                   ; 020610A8 090051e3
	movne    r1, #0                   ; 020610AC 0010a013
	strne    r1, [r0]                 ; 020610B0 00108015
	strne    r1, [r0, #4]             ; 020610B4 04108015
	bx       lr                       ; 020610B8 1eff2fe1
	.word    0x02168F20          ; 020610BC


Sub_020610C0::
; Leaf function (calls nothing)
; arm at 0x020610C0, 0x1C bytes
; called from 13 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020610C0 10009fe5
	ldr      r0, [r0]                 ; 020610C4 000090e5
	cmp      r0, #0                   ; 020610C8 000050e3
	movne    r0, #1                   ; 020610CC 0100a013
	moveq    r0, #0                   ; 020610D0 0000a003
	bx       lr                       ; 020610D4 1eff2fe1
	.word    0x02168F20          ; 020610D8


Sub_020610DC::
; Leaf function (calls nothing)
; arm at 0x020610DC, 0x18 bytes
; called from 16 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 020610DC 0c209fe5
	ldr      r3, [r2]                 ; 020610E0 003092e5
	cmp      r3, #9                   ; 020610E4 090053e3
	stmne    r2, {r0, r1}             ; 020610E8 03008218
	bx       lr                       ; 020610EC 1eff2fe1
	.word    0x02168F20          ; 020610F0


WifiNet_020610F4::
; References strings: "[SDK+NINTENDO:DWC5.3.30001.20091029.2351"
; arm at 0x020610F4, 0x3C bytes, class: wifi_net
; calls: Thunk_02000B64, Gamespy_02061130
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020610F4 f8402de9
	mov      r7, r0                   ; 020610F8 0070a0e1
	; string "[SDK+NINTENDO:DWC5.3.30001.20091029.2351_TWLDWC_"
	ldr      r0, [pc, #0x28]          ; 020610FC 28009fe5
	mov      r6, r1                   ; 02061100 0160a0e1
	mov      r5, r2                   ; 02061104 0250a0e1
	mov      r4, r3                   ; 02061108 0340a0e1
	bl       Thunk_02000B64           ; 0206110C 947efeeb
	mov      r1, r7                   ; 02061110 0710a0e1
	mov      r2, r6                   ; 02061114 0620a0e1
	mov      r3, r5                   ; 02061118 0530a0e1
	mov      r0, #1                   ; 0206111C 0100a0e3
	str      r4, [sp]                 ; 02061120 00408de5
	bl       Gamespy_02061130         ; 02061124 010000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02061128 f880bde8
	; ptr to string "[SDK+NINTENDO:DWC5.3.30001.20091029.2351_TWLDWC_"
	.word    0x02000BDC          ; 0206112C


Gamespy_02061130::
; References strings: "gamestats.gs.nintendowifi.net" | "sdkdev.gamespy.com"
; Contains a loop
; arm at 0x02061130, 0x164 bytes, class: wifi_net
; calls: GamespySub_020612E0, Timer_02006954, Irq_02006B74, Sub_0200EED0, Thunk_020612F4, GamespySub_0206021C, GamespySub_02060C7C, Sub_020609FC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02061130 f84f2de9
	mov      sb, r1                   ; 02061134 0190a0e1
	mov      sl, r0                   ; 02061138 00a0a0e1
	ldr      r1, [sp, #0x28]          ; 0206113C 28109de5
	mov      r0, r3                   ; 02061140 0300a0e1
	mov      r8, r2                   ; 02061144 0280a0e1
	mov      r6, #0                   ; 02061148 0060a0e3
	bl       GamespySub_020612E0      ; 0206114C 630000eb
	bl       Timer_02006954           ; 02061150 ff95feeb
	bl       Irq_02006B74             ; 02061154 8696feeb
	bl       Sub_0200EED0             ; 02061158 5cb7feeb
	mov      r0, #2                   ; 0206115C 0200a0e3
	mov      r1, #0x700               ; 02061160 071ca0e3
	bl       Thunk_020612F4           ; 02061164 620000eb
	movs     r7, r0                   ; 02061168 0070b0e1
	moveq    r0, #4                   ; 0206116C 0400a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02061170 f88fbd08
	bl       GamespySub_0206021C      ; 02061174 28fcffeb
	mov      r4, r0                   ; 02061178 0040a0e1
	bl       GamespySub_02060C7C      ; 0206117C befeffeb
	cmp      r0, #0                   ; 02061180 000050e3
	beq      .loc_02061194            ; 02061184 0200000a
	mov      r0, r7                   ; 02061188 0700a0e1
	bl       Sub_020609FC             ; 0206118C 1afeffeb
	mov      r6, #1                   ; 02061190 0160a0e3
.loc_02061194:
	mov      r5, #2                   ; 02061194 0250a0e3
	mov      fp, #0                   ; 02061198 00b0a0e3
	mov      r0, r5                   ; 0206119C 0500a0e1
	mov      r1, r7                   ; 020611A0 0710a0e1
	mov      r2, fp                   ; 020611A4 0b20a0e1
	bl       Sub_02061338             ; 020611A8 620000eb
	cmp      r4, #0                   ; 020611AC 000054e3
	bge      .loc_020611C0            ; 020611B0 020000aa
	cmp      r6, #0                   ; 020611B4 000056e3
	moveq    r5, #3                   ; 020611B8 0350a003
	b        .loc_020611CC            ; 020611BC 020000ea
.loc_020611C0:
	mov      r5, #1                   ; 020611C0 0150a0e3
	cmp      r6, #0                   ; 020611C4 000056e3
	moveq    r5, fp                   ; 020611C8 0b50a001
.loc_020611CC:
	mov      r0, sl                   ; 020611CC 0a00a0e1
	bl       Gamespy_0205C31C         ; 020611D0 51ecffeb
	ldr      r4, [pc, #0x94]          ; 020611D4 94409fe5
	; func pointer
	ldr      r0, [pc, #0x94]          ; 020611D8 94009fe5
	; func pointer
	ldr      r1, [pc, #0x94]          ; 020611DC 94109fe5
	; func pointer
	ldr      r2, [pc, #0x94]          ; 020611E0 94209fe5
	; func pointer
	ldr      r3, [pc, #0x94]          ; 020611E4 94309fe5
	str      r8, [r4]                 ; 020611E8 008084e5
	bl       GamespySub_02035F98      ; 020611EC 6953ffeb
	cmp      sb, #0                   ; 020611F0 000059e3
	beq      .loc_02061204            ; 020611F4 0200000a
	ldr      r0, [pc, #0x84]          ; 020611F8 84009fe5
	mov      r1, sb                   ; 020611FC 0910a0e1
	bl       Sub_0201EA14             ; 02061200 03f6feeb
.loc_02061204:
	cmp      sl, #0                   ; 02061204 00005ae3
	bne      .loc_0206123C            ; 02061208 0b00001a
	; string "gamestats.gs.nintendowifi.net"
	ldr      r4, [pc, #0x74]          ; 0206120C 74409fe5
	; string "sdkdev.gamespy.com"
	ldr      r3, [pc, #0x74]          ; 02061210 74309fe5
	mov      r2, #9                   ; 02061214 0920a0e3
.loc_02061218:
	ldrb     r0, [r3, #1]             ; 02061218 0100d3e5
	ldrb     r1, [r3], #2             ; 0206121C 0210d3e4
	subs     r2, r2, #1               ; 02061220 012052e2
	strb     r0, [r4, #1]             ; 02061224 0100c4e5
	strb     r1, [r4], #2             ; 02061228 0210c4e4
	bne      .loc_02061218            ; 0206122C f9ffff1a
	ldrb     r0, [r3]                 ; 02061230 0000d3e5
	strb     r0, [r4]                 ; 02061234 0000c4e5
	b        .loc_02061260            ; 02061238 080000ea
.loc_0206123C:
	; string "gamestats.gs.nintendowifi.net"
	ldr      r4, [pc, #0x44]          ; 0206123C 44409fe5
	; string "gamestats.gs.nintendowifi.net"
	ldr      r3, [pc, #0x48]          ; 02061240 48309fe5
	mov      r2, #0xf                 ; 02061244 0f20a0e3
.loc_02061248:
	ldrb     r0, [r3, #1]             ; 02061248 0100d3e5
	ldrb     r1, [r3], #2             ; 0206124C 0210d3e4
	subs     r2, r2, #1               ; 02061250 012052e2
	strb     r0, [r4, #1]             ; 02061254 0100c4e5
	strb     r1, [r4], #2             ; 02061258 0210c4e4
	bne      .loc_02061248            ; 0206125C f9ffff1a
.loc_02061260:
	mov      r0, #1                   ; 02061260 0100a0e3
	bl       GamespySub_020612A4      ; 02061264 0e0000eb
	mov      r0, r5                   ; 02061268 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206126C f88fbde8
	.word    0x02168F28          ; 02061270
	; func pointer -> Sub_020613F4
	.word    0x020613F4          ; 02061274
	; func pointer -> Sub_02061424
	.word    0x02061424          ; 02061278
	; func pointer -> Sub_02061408
	.word    0x02061408          ; 0206127C
	; func pointer -> Sub_0206143C
	.word    0x0206143C          ; 02061280
	.word    0x02164458          ; 02061284
	; ptr to string "gamestats.gs.nintendowifi.net"
	.word    0x0214E0F8          ; 02061288
	; ptr to string "sdkdev.gamespy.com"
	.word    0x021513F0          ; 0206128C
	; ptr to string "gamestats.gs.nintendowifi.net"
	.word    0x02151404          ; 02061290


Thunk_02061294::
; Thunk/veneer: forwards control to another routine
; arm at 0x02061294, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02061294 04009fe5
	ldr      r0, [r0]                 ; 02061298 000090e5
	bx       lr                       ; 0206129C 1eff2fe1
	.word    0x02168F28          ; 020612A0


GamespySub_020612A4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020612A4, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 020612A4 04109fe5
	str      r0, [r1, #4]             ; 020612A8 040081e5
	bx       lr                       ; 020612AC 1eff2fe1
	.word    0x02168F28          ; 020612B0


Thunk_020612B4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020612B4, 0x8 bytes
; called from 2 known site(s)
	.arm
	sub      r0, r0, #0x20            ; 020612B4 200040e2
	bx       lr                       ; 020612B8 1eff2fe1


Sub_020612BC::
; Leaf function (calls nothing)
; arm at 0x020612BC, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 020612BC 08209fe5
	str      r1, [r0, #4]             ; 020612C0 041080e5
	str      r2, [r0], #0x20          ; 020612C4 202080e4
	bx       lr                       ; 020612C8 1eff2fe1
	.word    0x4457434D          ; 020612CC


Sub_020612D0::
; General logic (not yet identified)
; arm at 0x020612D0, 0x10 bytes
; calls: Thunk_020612B4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020612D0 08402de9
	bl       Thunk_020612B4           ; 020612D4 f6ffffeb
	ldr      r0, [r0, #4]             ; 020612D8 040090e5
	pop      {r3, pc}                 ; 020612DC 0880bde8


GamespySub_020612E0::
; Leaf function (calls nothing)
; arm at 0x020612E0, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #8]             ; 020612E0 08209fe5
	str      r0, [r2, #4]             ; 020612E4 040082e5
	str      r1, [r2]                 ; 020612E8 001082e5
	bx       lr                       ; 020612EC 1eff2fe1
	.word    0x02168F30          ; 020612F0


Thunk_020612F4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020612F4, 0x10 bytes
; called from 12 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020612F4 04c09fe5
	mov      r2, #0x20                ; 020612F8 2020a0e3
	bx       ip                       ; 020612FC 1cff2fe1
	; func pointer -> Sub_02061304
	.word    0x02061304          ; 02061300


Sub_02061304::
; General logic (not yet identified)
; arm at 0x02061304, 0x34 bytes
; calls: Sub_020612BC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02061304 10402de9
	ldr      r3, [pc, #0x24]          ; 02061308 24309fe5
	mov      r4, r1                   ; 0206130C 0140a0e1
	ldr      r3, [r3, #4]             ; 02061310 043093e5
	add      r1, r4, #0x20            ; 02061314 201084e2
	blx      r3                       ; 02061318 33ff2fe1
	cmp      r0, #0                   ; 0206131C 000050e3
	moveq    r0, #0                   ; 02061320 0000a003
	popeq    {r4, pc}                 ; 02061324 1080bd08
	mov      r1, r4                   ; 02061328 0410a0e1
	bl       Sub_020612BC             ; 0206132C e2ffffeb
	pop      {r4, pc}                 ; 02061330 1080bde8
	.word    0x02168F30          ; 02061334


Sub_02061338::
; General logic (not yet identified)
; arm at 0x02061338, 0x3C bytes
; calls: Thunk_020612B4
; called from 20 known site(s)
	.arm
	push     {r4, lr}                 ; 02061338 10402de9
	mov      r4, r0                   ; 0206133C 0040a0e1
	cmp      r1, #0                   ; 02061340 000051e3
	popeq    {r4, pc}                 ; 02061344 1080bd08
	mov      r0, r1                   ; 02061348 0100a0e1
	bl       Thunk_020612B4           ; 0206134C d8ffffeb
	mov      r1, r0                   ; 02061350 0010a0e1
	ldr      r0, [pc, #0x14]          ; 02061354 14009fe5
	ldr      r2, [r1, #4]             ; 02061358 042091e5
	ldr      r3, [r0]                 ; 0206135C 003090e5
	mov      r0, r4                   ; 02061360 0400a0e1
	add      r2, r2, #0x20            ; 02061364 202082e2
	blx      r3                       ; 02061368 33ff2fe1
	pop      {r4, pc}                 ; 0206136C 1080bde8
	.word    0x02168F30          ; 02061370


Sub_02061374::
; General logic (not yet identified)
; arm at 0x02061374, 0x14 bytes
; calls: Sub_02061388
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02061374 08402de9
	mov      ip, #0x20                ; 02061378 20c0a0e3
	str      ip, [sp]                 ; 0206137C 00c08de5
	bl       Sub_02061388             ; 02061380 000000eb
	pop      {r3, pc}                 ; 02061384 0880bde8


Sub_02061388::
; General logic (not yet identified)
; arm at 0x02061388, 0x6C bytes
; calls: Sub_02061304, Sub_020612D0, MiCpuCopy8, Sub_02061338
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02061388 f0412de9
	mov      r5, r3                   ; 0206138C 0350a0e1
	mov      r7, r1                   ; 02061390 0170a0e1
	ldr      r2, [sp, #0x18]          ; 02061394 18209de5
	mov      r1, r5                   ; 02061398 0510a0e1
	mov      r8, r0                   ; 0206139C 0080a0e1
	bl       Sub_02061304             ; 020613A0 d7ffffeb
	movs     r4, r0                   ; 020613A4 0040b0e1
	moveq    r0, #0                   ; 020613A8 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 020613AC f081bd08
	cmp      r7, #0                   ; 020613B0 000057e3
	beq      .loc_020613EC            ; 020613B4 0c00000a
	mov      r0, r7                   ; 020613B8 0700a0e1
	bl       Sub_020612D0             ; 020613BC c3ffffeb
	mov      r6, r0                   ; 020613C0 0060a0e1
	cmp      r6, r5                   ; 020613C4 050056e1
	movls    r5, r6                   ; 020613C8 0650a091
	mov      r0, r7                   ; 020613CC 0700a0e1
	mov      r1, r4                   ; 020613D0 0410a0e1
	mov      r2, r5                   ; 020613D4 0520a0e1
	bl       MiCpuCopy8               ; 020613D8 489bfeeb
	mov      r0, r8                   ; 020613DC 0800a0e1
	mov      r1, r7                   ; 020613E0 0710a0e1
	mov      r2, r6                   ; 020613E4 0620a0e1
	bl       Sub_02061338             ; 020613E8 d2ffffeb
.loc_020613EC:
	mov      r0, r4                   ; 020613EC 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 020613F0 f081bde8


Sub_020613F4::
; Leaf function (calls nothing)
; arm at 0x020613F4, 0x14 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 020613F4 08c09fe5
	mov      r1, r0                   ; 020613F8 0010a0e1
	mov      r0, #9                   ; 020613FC 0900a0e3
	bx       ip                       ; 02061400 1cff2fe1
	; func pointer -> Thunk_020612F4
	.word    0x020612F4          ; 02061404


Sub_02061408::
; Leaf function (calls nothing)
; arm at 0x02061408, 0x1C bytes
; called from 0 known site(s)
	.arm
	mov      r2, r1                   ; 02061408 0120a0e1
	mov      r1, r0                   ; 0206140C 0010a0e1
	; func pointer
	ldr      ip, [pc, #8]             ; 02061410 08c09fe5
	mov      r3, r2                   ; 02061414 0230a0e1
	mov      r0, #9                   ; 02061418 0900a0e3
	bx       ip                       ; 0206141C 1cff2fe1
	; func pointer -> Sub_02061374
	.word    0x02061374          ; 02061420


Sub_02061424::
; Leaf function (calls nothing)
; arm at 0x02061424, 0x18 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #0xc]           ; 02061424 0cc09fe5
	mov      r1, r0                   ; 02061428 0010a0e1
	mov      r0, #9                   ; 0206142C 0900a0e3
	mov      r2, #0                   ; 02061430 0020a0e3
	bx       ip                       ; 02061434 1cff2fe1
	; func pointer -> Sub_02061338
	.word    0x02061338          ; 02061438


Sub_0206143C::
; Leaf function (calls nothing)
; arm at 0x0206143C, 0x14 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 0206143C 08c09fe5
	mov      r2, r0                   ; 02061440 0020a0e1
	mov      r0, #9                   ; 02061444 0900a0e3
	bx       ip                       ; 02061448 1cff2fe1
	; func pointer -> Sub_02061304
	.word    0x02061304          ; 0206144C


Format_02061450::
; References strings: "%c%s%c%s"
; arm at 0x02061450, 0x38 bytes, class: format
; calls: Sub_02004F8C, Strlen
; called from 2 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02061450 18402de9
	sub      sp, sp, #0xc             ; 02061454 0cd04de2
	stm      sp, {r0, r3}             ; 02061458 09008de8
	mov      r4, r2                   ; 0206145C 0240a0e1
	str      r1, [sp, #8]             ; 02061460 08108de5
	; string "%c%s%c%s"
	ldr      r2, [pc, #0x18]          ; 02061464 18209fe5
	mov      r0, r4                   ; 02061468 0400a0e1
	mov      r1, #0x1000              ; 0206146C 011aa0e3
	bl       Sub_02004F8C             ; 02061470 c58efeeb
	mov      r0, r4                   ; 02061474 0400a0e1
	bl       Strlen                   ; 02061478 5ef5feeb
	add      sp, sp, #0xc             ; 0206147C 0cd08de2
	pop      {r3, r4, pc}             ; 02061480 1880bde8
	; ptr to string "%c%s%c%s"
	.word    0x02151424          ; 02061484


Format_02061488::
; General logic (not yet identified)
; arm at 0x02061488, 0x40 bytes, class: format
; calls: Strlen_0201ECA4, Format_02061450, Strlen
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02061488 f8402de9
	mov      r5, r2                   ; 0206148C 0250a0e1
	mov      r7, r0                   ; 02061490 0070a0e1
	mov      r6, r1                   ; 02061494 0160a0e1
	mov      r4, r3                   ; 02061498 0340a0e1
	mov      r0, r5                   ; 0206149C 0500a0e1
	mov      r1, #0                   ; 020614A0 0010a0e3
	bl       Strlen_0201ECA4          ; 020614A4 fef5feeb
	mov      r2, r0                   ; 020614A8 0020a0e1
	mov      r0, r7                   ; 020614AC 0700a0e1
	mov      r1, r6                   ; 020614B0 0610a0e1
	mov      r3, r4                   ; 020614B4 0430a0e1
	bl       Format_02061450          ; 020614B8 e4ffffeb
	mov      r0, r5                   ; 020614BC 0500a0e1
	bl       Strlen                   ; 020614C0 4cf5feeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020614C4 f880bde8


Sub_020614C8::
; Contains a loop
; arm at 0x020614C8, 0x100 bytes
; calls: Strlen_0201ECA4, Strlen, Strlen_0201EC70, Memcpy_0201EADC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020614C8 f8402de9
	mov      r6, r3                   ; 020614CC 0360a0e1
	mov      r7, r0                   ; 020614D0 0070a0e1
	mov      r4, r1                   ; 020614D4 0140a0e1
	mov      r0, r2                   ; 020614D8 0200a0e1
	mov      r1, r6                   ; 020614DC 0610a0e1
	bl       Strlen_0201ECA4          ; 020614E0 eff5feeb
	movs     r5, r0                   ; 020614E4 0050b0e1
	mvneq    r0, #0                   ; 020614E8 0000e003
	popeq    {r3, r4, r5, r6, r7, pc} ; 020614EC f880bd08
.loc_020614F0:
	mov      r0, r7                   ; 020614F0 0700a0e1
	bl       Strlen                   ; 020614F4 3ff5feeb
	mov      r2, r0                   ; 020614F8 0020a0e1
	mov      r1, r7                   ; 020614FC 0710a0e1
	add      r0, r5, #1               ; 02061500 010085e2
	bl       Strlen_0201EC70          ; 02061504 d9f5feeb
	cmp      r0, #0                   ; 02061508 000050e3
	bne      .loc_02061528            ; 0206150C 0500001a
	mov      r0, r7                   ; 02061510 0700a0e1
	bl       Strlen                   ; 02061514 37f5feeb
	add      r0, r0, r5               ; 02061518 050080e0
	ldrsb    r0, [r0, #1]             ; 0206151C d100d0e1
	cmp      r6, r0                   ; 02061520 000056e1
	beq      .loc_0206155C            ; 02061524 0c00000a
.loc_02061528:
	mov      r1, r6                   ; 02061528 0610a0e1
	add      r0, r5, #1               ; 0206152C 010085e2
	bl       Strlen_0201ECA4          ; 02061530 dbf5feeb
	cmp      r0, #0                   ; 02061534 000050e3
	mvneq    r0, #0                   ; 02061538 0000e003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0206153C f880bd08
	mov      r1, r6                   ; 02061540 0610a0e1
	add      r0, r0, #1               ; 02061544 010080e2
	bl       Strlen_0201ECA4          ; 02061548 d5f5feeb
	movs     r5, r0                   ; 0206154C 0050b0e1
	bne      .loc_020614F0            ; 02061550 e6ffff1a
	mvn      r0, #0                   ; 02061554 0000e0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02061558 f880bde8
.loc_0206155C:
	mov      r1, r6                   ; 0206155C 0610a0e1
	add      r0, r5, #1               ; 02061560 010085e2
	bl       Strlen_0201ECA4          ; 02061564 cef5feeb
	movs     r5, r0                   ; 02061568 0050b0e1
	mvneq    r0, #0                   ; 0206156C 0000e003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02061570 f880bd08
	mov      r1, r6                   ; 02061574 0610a0e1
	add      r0, r5, #1               ; 02061578 010085e2
	bl       Strlen_0201ECA4          ; 0206157C c8f5feeb
	cmp      r0, #0                   ; 02061580 000050e3
	addne    r1, r5, #1               ; 02061584 01108512
	subne    r6, r0, r1               ; 02061588 01604010
	bne      .loc_0206159C            ; 0206158C 0200001a
	add      r0, r5, #1               ; 02061590 010085e2
	bl       Strlen                   ; 02061594 17f5feeb
	mov      r6, r0                   ; 02061598 0060a0e1
.loc_0206159C:
	cmp      r4, #0                   ; 0206159C 000054e3
	moveq    r0, r6                   ; 020615A0 0600a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 020615A4 f880bd08
	mov      r0, r4                   ; 020615A8 0400a0e1
	mov      r2, r6                   ; 020615AC 0620a0e1
	add      r1, r5, #1               ; 020615B0 011085e2
	bl       Memcpy_0201EADC          ; 020615B4 48f5feeb
	mov      r1, #0                   ; 020615B8 0010a0e3
	mov      r0, r6                   ; 020615BC 0600a0e1
	strb     r1, [r4, r6]             ; 020615C0 0610c4e7
	pop      {r3, r4, r5, r6, r7, pc} ; 020615C4 f880bde8


Timer_020615C8::
; Uses multiply instructions
; arm at 0x020615C8, 0x114 bytes, class: timer
; calls: Sub_0200747C, OsGetTick
; called from 10 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020615C8 f8402de9
	sub      sp, sp, #8               ; 020615CC 08d04de2
	ldr      r6, [pc, #0xf0]          ; 020615D0 f0609fe5
	mov      r5, r0                   ; 020615D4 0050a0e1
	ldr      r0, [r6, #4]             ; 020615D8 040096e5
	ldr      r2, [r6]                 ; 020615DC 002096e5
	cmp      r0, #0                   ; 020615E0 000050e3
	cmpeq    r2, #0                   ; 020615E4 00005203
	mov      r7, #0                   ; 020615E8 0070a0e3
	bne      .loc_02061684            ; 020615EC 2400001a
	ldr      r0, [r6, #0xc]           ; 020615F0 0c0096e5
	ldr      r2, [r6, #8]             ; 020615F4 082096e5
	cmp      r0, r7                   ; 020615F8 070050e1
	cmpeq    r2, r7                   ; 020615FC 07005201
	bne      .loc_02061684            ; 02061600 1f00001a
	ldr      r0, [r6, #0x14]          ; 02061604 140096e5
	ldr      r2, [r6, #0x10]          ; 02061608 102096e5
	cmp      r0, r7                   ; 0206160C 070050e1
	cmpeq    r2, r7                   ; 02061610 07005201
	bne      .loc_02061684            ; 02061614 1a00001a
	add      r4, sp, #0               ; 02061618 00408de2
	mov      r0, r4                   ; 0206161C 0400a0e1
	bl       Sub_0200747C             ; 02061620 9597feeb
	bl       OsGetTick                ; 02061624 0495feeb
	ldr      r2, [sp]                 ; 02061628 00209de5
	ldr      r3, [sp, #4]             ; 0206162C 04309de5
	lsr      ip, r2, #0x18            ; 02061630 22cca0e1
	lsl      r2, r1, #0x18            ; 02061634 012ca0e1
	orr      ip, ip, r3, lsl #8       ; 02061638 03c48ce1
	mvn      r1, #0xff000000          ; 0206163C ff14e0e3
	and      r1, ip, r1               ; 02061640 01100ce0
	orr      ip, r1, r0, lsl #24      ; 02061644 00cc81e1
	and      r3, r7, r3, lsr #24      ; 02061648 233c07e0
	orr      r2, r2, r0, lsr #8       ; 0206164C 202482e1
	orr      r0, r3, r2               ; 02061650 020083e1
	str      r0, [sp, #4]             ; 02061654 04008de5
	str      ip, [sp]                 ; 02061658 00c08de5
	ldr      r0, [pc, #0x68]          ; 0206165C 68009fe5
	ldm      r4, {r2, r3}             ; 02061660 0c0094e8
	stm      r0, {r2, r3}             ; 02061664 0c0080e8
	ldr      r0, [pc, #0x60]          ; 02061668 60009fe5
	ldr      r1, [pc, #0x60]          ; 0206166C 60109fe5
	str      r0, [r6, #8]             ; 02061670 080086e5
	ldr      r0, [pc, #0x5c]          ; 02061674 5c009fe5
	str      r1, [r6, #0xc]           ; 02061678 0c1086e5
	str      r0, [r6, #0x10]          ; 0206167C 100086e5
	str      r7, [r6, #0x14]          ; 02061680 147086e5
.loc_02061684:
	ldr      r1, [pc, #0x3c]          ; 02061684 3c109fe5
	ldm      r1, {r0, r2, r4}         ; 02061688 150091e8
	umull    r6, r3, r4, r0           ; 0206168C 946083e0
	mla      r3, r4, r2, r3           ; 02061690 943223e0
	ldr      r2, [r1, #0xc]           ; 02061694 0c2091e5
	ldr      r4, [r1, #0x10]          ; 02061698 104091e5
	mla      r3, r2, r0, r3           ; 0206169C 923023e0
	ldr      r0, [r1, #0x14]          ; 020616A0 140091e5
	adds     r2, r4, r6               ; 020616A4 062094e0
	adc      r0, r0, r3               ; 020616A8 0300a0e0
	str      r2, [r1]                 ; 020616AC 002081e5
	str      r0, [r1, #4]             ; 020616B0 040081e5
	cmp      r5, #0                   ; 020616B4 000055e3
	umullne  r2, r1, r0, r5           ; 020616B8 90258110
	movne    r0, r1                   ; 020616BC 0100a011
	add      sp, sp, #8               ; 020616C0 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020616C4 f880bde8
	.word    0x02168F38          ; 020616C8
	.word    0x02168F38          ; 020616CC
	.word    0x6C078965          ; 020616D0
	.word    0x5D588B65          ; 020616D4
	.word    0x00269EC3          ; 020616D8


Strlen_020616DC::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020616DC, 0x2C bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0]                 ; 020616DC b010d0e1
	mov      r2, #0                   ; 020616E0 0020a0e3
	cmp      r1, #0                   ; 020616E4 000051e3
	beq      .loc_02061700            ; 020616E8 0400000a
.loc_020616EC:
	add      r2, r2, #1               ; 020616EC 012082e2
	lsl      r1, r2, #1               ; 020616F0 8210a0e1
	ldrh     r1, [r0, r1]             ; 020616F4 b11090e1
	cmp      r1, #0                   ; 020616F8 000051e3
	bne      .loc_020616EC            ; 020616FC faffff1a
.loc_02061700:
	mov      r0, r2                   ; 02061700 0200a0e1
	bx       lr                       ; 02061704 1eff2fe1


Sub_02061708::
; Leaf function (calls nothing)
; arm at 0x02061708, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r3, r1                   ; 02061708 0130a0e1
	mov      r1, #0                   ; 0206170C 0010a0e3
	; func pointer
	ldr      ip, [pc, #4]             ; 02061710 04c09fe5
	mov      r2, r1                   ; 02061714 0120a0e1
	bx       ip                       ; 02061718 1cff2fe1
	; func pointer -> Sub_02061720
	.word    0x02061720          ; 0206171C


Sub_02061720::
; General logic (not yet identified)
; arm at 0x02061720, 0x124 bytes
; calls: Sub_020627B4, Sub_020614C8, Sub_02020068, Sub_0201EA14, Sub_0206F7DC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02061720 f0412de9
	sub      sp, sp, #0x218           ; 02061724 86df4de2
	mov      r8, r1                   ; 02061728 0180a0e1
	add      r1, sp, #4               ; 0206172C 04108de2
	mov      r7, r2                   ; 02061730 0270a0e1
	mov      r6, r3                   ; 02061734 0360a0e1
	mov      r5, #0                   ; 02061738 0050a0e3
	bl       Sub_020627B4             ; 0206173C 1c0400eb
	cmp      r0, #0                   ; 02061740 000050e3
	beq      .loc_02061820            ; 02061744 3500000a
	ldr      r0, [sp, #8]             ; 02061748 08009de5
	cmp      r0, #6                   ; 0206174C 060050e3
	bne      .loc_020617D8            ; 02061750 2000001a
	cmp      r8, #0                   ; 02061754 000058e3
	beq      .loc_02061794            ; 02061758 0d00000a
	add      r4, sp, #0               ; 0206175C 00408de2
	; ptr 0x02151430
	ldr      r0, [pc, #0xd4]          ; 02061760 d4009fe5
	add      r2, sp, #0xc             ; 02061764 0c208de2
	mov      r1, r4                   ; 02061768 0410a0e1
	mov      r3, #0x2f                ; 0206176C 2f30a0e3
	bl       Sub_020614C8             ; 02061770 54ffffeb
	cmp      r0, #0                   ; 02061774 000050e3
	strble   r5, [r8]                 ; 02061778 0050c8d5
	ble      .loc_02061794            ; 0206177C 040000da
	mov      r0, r4                   ; 02061780 0400a0e1
	mov      r1, r5                   ; 02061784 0510a0e1
	mov      r2, #0xa                 ; 02061788 0a20a0e3
	bl       Sub_02020068             ; 0206178C 35fafeeb
	strb     r0, [r8]                 ; 02061790 0000c8e5
.loc_02061794:
	cmp      r7, #0                   ; 02061794 000057e3
	beq      .loc_020617E8            ; 02061798 1200000a
	add      r4, sp, #0               ; 0206179C 00408de2
	; ptr 0x02151434
	ldr      r0, [pc, #0x98]          ; 020617A0 98009fe5
	add      r2, sp, #0xc             ; 020617A4 0c208de2
	mov      r1, r4                   ; 020617A8 0410a0e1
	mov      r3, #0x2f                ; 020617AC 2f30a0e3
	bl       Sub_020614C8             ; 020617B0 44ffffeb
	cmp      r0, #0                   ; 020617B4 000050e3
	strble   r5, [r7]                 ; 020617B8 0050c7d5
	ble      .loc_020617E8            ; 020617BC 090000da
	mov      r0, r4                   ; 020617C0 0400a0e1
	mov      r1, #0                   ; 020617C4 0010a0e3
	mov      r2, #0xa                 ; 020617C8 0a20a0e3
	bl       Sub_02020068             ; 020617CC 25fafeeb
	strb     r0, [r7]                 ; 020617D0 0000c7e5
	b        .loc_020617E8            ; 020617D4 030000ea
.loc_020617D8:
	cmp      r8, #0                   ; 020617D8 000058e3
	strbne   r5, [r8]                 ; 020617DC 0050c815
	cmp      r7, #0                   ; 020617E0 000057e3
	strbne   r5, [r7]                 ; 020617E4 0050c715
.loc_020617E8:
	cmp      r6, #0                   ; 020617E8 000056e3
	beq      .loc_020617FC            ; 020617EC 0200000a
	add      r1, sp, #0x10c           ; 020617F0 431f8de2
	mov      r0, r6                   ; 020617F4 0600a0e1
	bl       Sub_0201EA14             ; 020617F8 85f4feeb
.loc_020617FC:
	ldr      r1, [sp, #8]             ; 020617FC 08109de5
	add      r0, sp, #4               ; 02061800 04008de2
	and      r4, r1, #0xff            ; 02061804 ff4001e2
	bl       Sub_0206F7DC             ; 02061808 f33700eb
	cmp      r0, #0                   ; 0206180C 000050e3
	movne    r4, #2                   ; 02061810 0240a013
	add      sp, sp, #0x218           ; 02061814 86df8de2
	mov      r0, r4                   ; 02061818 0400a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0206181C f081bde8
.loc_02061820:
	cmp      r8, #0                   ; 02061820 000058e3
	strbne   r5, [r8]                 ; 02061824 0050c815
	cmp      r7, #0                   ; 02061828 000057e3
	strbne   r5, [r7]                 ; 0206182C 0050c715
	mov      r0, #0                   ; 02061830 0000a0e3
	add      sp, sp, #0x218           ; 02061834 86df8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02061838 f081bde8
	.word    0x02151430          ; 0206183C
	.word    0x02151434          ; 02061840


Sub_02061844::
; General logic (not yet identified)
; arm at 0x02061844, 0x54 bytes
; calls: Sub_02063A18, Sub_02062078
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02061844 38402de9
	ldr      r1, [pc, #0x44]          ; 02061848 44109fe5
	mov      r5, r0                   ; 0206184C 0050a0e1
	ldr      r0, [r1, #0xc]           ; 02061850 0c0091e5
	cmp      r0, #0                   ; 02061854 000050e3
	beq      .loc_02061868            ; 02061858 0200000a
	bl       Sub_02063A18             ; 0206185C 6d0800eb
	cmp      r0, #0                   ; 02061860 000050e3
	bne      .loc_02061870            ; 02061864 0100001a
.loc_02061868:
	mov      r0, #0                   ; 02061868 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0206186C 3880bde8
.loc_02061870:
	mov      r4, #0                   ; 02061870 0040a0e3
	mov      r1, r4                   ; 02061874 0410a0e1
	mov      r2, r5                   ; 02061878 0520a0e1
	mvn      r0, #0                   ; 0206187C 0000e0e3
	bl       Sub_02062078             ; 02061880 fc0100eb
	cmp      r0, #0                   ; 02061884 000050e3
	moveq    r4, #1                   ; 02061888 0140a003
	mov      r0, r4                   ; 0206188C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02061890 3880bde8
	.word    0x02168F50          ; 02061894


Sub_02061898::
; General logic (not yet identified)
; arm at 0x02061898, 0xB0 bytes
; calls: Sub_02063A18, Sub_02063344, Sub_0205B260, Sub_020381F4, Sub_0203826C, MiCpuFill8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02061898 70402de9
	ldr      r4, [pc, #0x78]          ; 0206189C 78409fe5
	mov      r6, r0                   ; 020618A0 0060a0e1
	ldr      r0, [r4, #0xc]           ; 020618A4 0c0094e5
	cmp      r0, #0                   ; 020618A8 000050e3
	beq      .loc_02061908            ; 020618AC 1500000a
	bl       Sub_02063A18             ; 020618B0 580800eb
	cmp      r0, #0                   ; 020618B4 000050e3
	beq      .loc_02061908            ; 020618B8 1200000a
	bl       Sub_02063344             ; 020618BC a00600eb
	cmp      r0, #0                   ; 020618C0 000050e3
	beq      .loc_02061908            ; 020618C4 0f00000a
	bl       Sub_02063344             ; 020618C8 9d0600eb
	mov      r1, r6                   ; 020618CC 0610a0e1
	bl       Sub_0205B260             ; 020618D0 62e6ffeb
	movs     r5, r0                   ; 020618D4 0050b0e1
	cmnne    r5, #1                   ; 020618D8 01007513
	beq      .loc_02061908            ; 020618DC 0900000a
	ldr      r0, [r4, #0xc]           ; 020618E0 0c0094e5
	mov      r1, r5                   ; 020618E4 0510a0e1
	ldr      r0, [r0, #4]             ; 020618E8 040090e5
	bl       Sub_020381F4             ; 020618EC 405affeb
	cmp      r0, #0                   ; 020618F0 000050e3
	beq      .loc_02061908            ; 020618F4 0300000a
	ldr      r0, [r4, #0xc]           ; 020618F8 0c0094e5
	mov      r1, r5                   ; 020618FC 0510a0e1
	ldr      r0, [r0, #4]             ; 02061900 040090e5
	bl       Sub_0203826C             ; 02061904 585affeb
.loc_02061908:
	mov      r0, r6                   ; 02061908 0600a0e1
	mov      r1, #0                   ; 0206190C 0010a0e3
	mov      r2, #0xc                 ; 02061910 0c20a0e3
	bl       MiCpuFill8               ; 02061914 9b99feeb
	pop      {r4, r5, r6, pc}         ; 02061918 7080bde8
	.word    0x02168F50          ; 0206191C
	.word    0xE59F201C          ; 02061920
	.word    0xE592300C          ; 02061924
	.word    0xE3530000          ; 02061928
	.word    0x03A00000          ; 0206192C
	.word    0x15830044          ; 02061930
	.word    0x1592200C          ; 02061934
	.word    0x13A00001          ; 02061938
	.word    0x15821048          ; 0206193C
	.word    0xE12FFF1E          ; 02061940
	.word    0x02168F50          ; 02061944


Sub_02061948::
; Uses multiply instructions
; Contains a loop
; arm at 0x02061948, 0x118 bytes
; calls: Sub_0205AC1C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02061948 f0412de9
	ldr      r7, [pc, #0x108]         ; 0206194C 08719fe5
	ldr      r5, [sp, #0x18]          ; 02061950 18509de5
	str      r0, [r7, #0xc]           ; 02061954 0c0087e5
	mov      r4, #0                   ; 02061958 0040a0e3
	str      r4, [r0]                 ; 0206195C 004080e5
	ldr      r0, [r7, #0xc]           ; 02061960 0c0097e5
	cmp      r5, #0                   ; 02061964 000055e3
	str      r1, [r0, #4]             ; 02061968 041080e5
	ldr      r0, [r7, #0xc]           ; 0206196C 0c0097e5
	str      r4, [r0, #8]             ; 02061970 084080e5
	ldr      r0, [r7, #0xc]           ; 02061974 0c0097e5
	str      r4, [r0, #0xc]           ; 02061978 0c4080e5
	str      r4, [r0, #0x10]          ; 0206197C 104080e5
	str      r5, [r0, #0x14]          ; 02061980 145080e5
	ldr      r0, [r7, #0xc]           ; 02061984 0c0097e5
	str      r3, [r0, #0x18]          ; 02061988 183080e5
	ldr      r0, [r7, #0xc]           ; 0206198C 0c0097e5
	strb     r4, [r0, #0x1c]          ; 02061990 1c40c0e5
	ldr      r0, [r7, #0xc]           ; 02061994 0c0097e5
	strb     r4, [r0, #0x1d]          ; 02061998 1d40c0e5
	ldr      r0, [r7, #0xc]           ; 0206199C 0c0097e5
	strb     r4, [r0, #0x1e]          ; 020619A0 1e40c0e5
	ldr      r0, [r7, #0xc]           ; 020619A4 0c0097e5
	strb     r4, [r0, #0x1f]          ; 020619A8 1f40c0e5
	ldr      r0, [r7, #0xc]           ; 020619AC 0c0097e5
	str      r4, [r0, #0x20]          ; 020619B0 204080e5
	ldr      r0, [r7, #0xc]           ; 020619B4 0c0097e5
	str      r4, [r0, #0x24]          ; 020619B8 244080e5
	ldr      r0, [r7, #0xc]           ; 020619BC 0c0097e5
	str      r2, [r0, #0x28]          ; 020619C0 282080e5
	ldr      r0, [r7, #0xc]           ; 020619C4 0c0097e5
	str      r4, [r0, #0x2c]          ; 020619C8 2c4080e5
	ldr      r0, [r7, #0xc]           ; 020619CC 0c0097e5
	str      r4, [r0, #0x30]          ; 020619D0 304080e5
	ldr      r0, [r7, #0xc]           ; 020619D4 0c0097e5
	str      r4, [r0, #0x34]          ; 020619D8 344080e5
	ldr      r0, [r7, #0xc]           ; 020619DC 0c0097e5
	str      r4, [r0, #0x38]          ; 020619E0 384080e5
	ldr      r0, [r7, #0xc]           ; 020619E4 0c0097e5
	str      r4, [r0, #0x3c]          ; 020619E8 3c4080e5
	ldr      r0, [r7, #0xc]           ; 020619EC 0c0097e5
	str      r4, [r0, #0x40]          ; 020619F0 404080e5
	ldr      r0, [r7, #0xc]           ; 020619F4 0c0097e5
	str      r4, [r0, #0x44]          ; 020619F8 444080e5
	ldr      r0, [r7, #0xc]           ; 020619FC 0c0097e5
	str      r4, [r0, #0x48]          ; 02061A00 484080e5
	ldr      r0, [r7, #0xc]           ; 02061A04 0c0097e5
	str      r4, [r0, #0x4c]          ; 02061A08 4c4080e5
	ldr      r0, [r7, #0xc]           ; 02061A0C 0c0097e5
	str      r4, [r0, #0x50]          ; 02061A10 504080e5
	ldr      r0, [r7, #0xc]           ; 02061A14 0c0097e5
	str      r4, [r0, #0x54]          ; 02061A18 544080e5
	ldr      r0, [r7, #0xc]           ; 02061A1C 0c0097e5
	str      r4, [r0, #0x58]          ; 02061A20 584080e5
	ldr      r0, [r7, #0xc]           ; 02061A24 0c0097e5
	str      r4, [r0, #0x5c]          ; 02061A28 5c4080e5
	pople    {r4, r5, r6, r7, r8, pc} ; 02061A2C f081bdd8
	mov      r8, r4                   ; 02061A30 0480a0e1
	mov      r6, #0xc                 ; 02061A34 0c60a0e3
.loc_02061A38:
	ldr      r0, [r7, #0xc]           ; 02061A38 0c0097e5
	mov      r1, r8                   ; 02061A3C 0810a0e1
	ldr      r0, [r0, #0x18]          ; 02061A40 180090e5
	mla      r0, r4, r6, r0           ; 02061A44 940620e0
	bl       Sub_0205AC1C             ; 02061A48 73e4ffeb
	add      r4, r4, #1               ; 02061A4C 014084e2
	cmp      r4, r5                   ; 02061A50 050054e1
	blt      .loc_02061A38            ; 02061A54 f7ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 02061A58 f081bde8
	.word    0x02168F50          ; 02061A5C


Sub_02061A60::
; Uses multiply instructions
; Contains a loop
; arm at 0x02061A60, 0x2A8 bytes
; calls: Sub_020610C0, Timer_020621B8, Sub_02062F8C, Sub_0204511C, Sub_02045138, Sub_020450B8, Sub_0206226C, Thunk_0205AB48 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02061A60 f0472de9
	sub      sp, sp, #8               ; 02061A64 08d04de2
	ldr      r4, [pc, #0x28c]         ; 02061A68 8c429fe5
	mov      r5, #0                   ; 02061A6C 0050a0e3
	ldr      r0, [r4, #0xc]           ; 02061A70 0c0094e5
	cmp      r0, #0                   ; 02061A74 000050e3
	addeq    sp, sp, #8               ; 02061A78 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02061A7C f087bd08
	bl       Sub_020610C0             ; 02061A80 8efdffeb
	cmp      r0, #0                   ; 02061A84 000050e3
	addne    sp, sp, #8               ; 02061A88 08d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02061A8C f087bd18
	ldr      r1, [r4, #0xc]           ; 02061A90 0c1094e5
	ldr      r0, [r1, #0x18]          ; 02061A94 180091e5
	cmp      r0, #0                   ; 02061A98 000050e3
	bne      .loc_02061AC4            ; 02061A9C 0800001a
	ldr      r0, [r1, #4]             ; 02061AA0 040091e5
	cmp      r0, #0                   ; 02061AA4 000050e3
	ldrne    r0, [r0]                 ; 02061AA8 00009015
	cmpne    r0, #0                   ; 02061AAC 00005013
	addeq    sp, sp, #8               ; 02061AB0 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02061AB4 f087bd08
	bl       Timer_020621B8           ; 02061AB8 be0100eb
	add      sp, sp, #8               ; 02061ABC 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02061AC0 f087bde8
.loc_02061AC4:
	bl       Sub_02062F8C             ; 02061AC4 300500eb
	cmp      r0, #0                   ; 02061AC8 000050e3
	bne      .loc_02061ADC            ; 02061ACC 0200001a
	bl       Sub_0204511C             ; 02061AD0 918dffeb
	cmp      r0, #0                   ; 02061AD4 000050e3
	beq      .loc_02061B04            ; 02061AD8 0900000a
.loc_02061ADC:
	mov      r0, #1                   ; 02061ADC 0100a0e3
	str      r0, [r4, #4]             ; 02061AE0 040084e5
	str      r5, [r4]                 ; 02061AE4 005084e5
	bl       Sub_02045138             ; 02061AE8 928dffeb
	str      r5, [r4, #4]             ; 02061AEC 045084e5
	ldr      r0, [r4]                 ; 02061AF0 000094e5
	cmp      r0, #1                   ; 02061AF4 010050e3
	bne      .loc_02061B04            ; 02061AF8 0100001a
	str      r5, [r4]                 ; 02061AFC 005084e5
	bl       Sub_020450B8             ; 02061B00 6c8dffeb
.loc_02061B04:
	ldr      r0, [r4, #0xc]           ; 02061B04 0c0094e5
	ldr      r0, [r0, #4]             ; 02061B08 040090e5
	cmp      r0, #0                   ; 02061B0C 000050e3
	ldrne    r0, [r0]                 ; 02061B10 00009015
	cmpne    r0, #0                   ; 02061B14 00005013
	beq      .loc_02061B9C            ; 02061B18 1f00000a
	bl       Timer_020621B8           ; 02061B1C a50100eb
	cmp      r0, #0                   ; 02061B20 000050e3
	addne    sp, sp, #8               ; 02061B24 08d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02061B28 f087bd18
	ldr      r3, [r4, #0xc]           ; 02061B2C 0c3094e5
	ldr      r0, [r3]                 ; 02061B30 000093e5
	cmp      r0, #0                   ; 02061B34 000050e3
	addeq    sp, sp, #8               ; 02061B38 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02061B3C f087bd08
	ldr      r0, [r3, #0x18]          ; 02061B40 180093e5
	cmp      r0, #0                   ; 02061B44 000050e3
	ldrbne   r2, [r3, #0x1e]          ; 02061B48 1e20d315
	cmpne    r2, #3                   ; 02061B4C 03005213
	beq      .loc_02061B9C            ; 02061B50 1100000a
	ldr      r1, [r3, #8]             ; 02061B54 081093e5
	cmp      r1, #7                   ; 02061B58 070051e3
	bls      .loc_02061B9C            ; 02061B5C 0e00009a
	cmp      r2, #1                   ; 02061B60 010052e3
	bhi      .loc_02061B70            ; 02061B64 0100008a
	ldr      r1, [r3, #0x14]          ; 02061B68 141093e5
	bl       Sub_0206226C             ; 02061B6C be0100eb
.loc_02061B70:
	ldr      r2, [r4, #0xc]           ; 02061B70 0c2094e5
	ldrb     r1, [r2, #0x1c]          ; 02061B74 1c10d2e5
	ldr      r0, [r2, #0x14]          ; 02061B78 140092e5
	cmp      r1, r0                   ; 02061B7C 000051e1
	blt      .loc_02061B9C            ; 02061B80 050000ba
	mov      r0, #3                   ; 02061B84 0300a0e3
	strb     r0, [r2, #0x1e]          ; 02061B88 1e00c2e5
	ldr      r1, [r4, #0xc]           ; 02061B8C 0c1094e5
	ldrb     r0, [r1, #0x1f]          ; 02061B90 1f00d1e5
	add      r0, r0, #1               ; 02061B94 010080e2
	strb     r0, [r1, #0x1f]          ; 02061B98 1f00c1e5
.loc_02061B9C:
	ldr      r1, [r4, #0xc]           ; 02061B9C 0c1094e5
	ldrb     r0, [r1, #0x1f]          ; 02061BA0 1f00d1e5
	cmp      r0, #2                   ; 02061BA4 020050e3
	addlo    sp, sp, #8               ; 02061BA8 08d08d32
	poplo    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02061BAC f087bd38
	ldr      r0, [r1, #4]             ; 02061BB0 040091e5
	cmp      r0, #0                   ; 02061BB4 000050e3
	ldrne    r0, [r0]                 ; 02061BB8 00009015
	cmpne    r0, #0                   ; 02061BBC 00005013
	beq      .loc_02061CEC            ; 02061BC0 4900000a
	ldr      r0, [r1, #0x14]          ; 02061BC4 140091e5
	mov      r7, #0                   ; 02061BC8 0070a0e3
	mov      r8, r7                   ; 02061BCC 0780a0e1
	mov      r6, r7                   ; 02061BD0 0760a0e1
	cmp      r0, #0                   ; 02061BD4 000050e3
	ble      .loc_02061C08            ; 02061BD8 0a0000da
	mov      sb, #0xc                 ; 02061BDC 0c90a0e3
.loc_02061BE0:
	ldr      r0, [r1, #0x18]          ; 02061BE0 180091e5
	mla      r0, r6, sb, r0           ; 02061BE4 960920e0
	bl       Thunk_0205AB48           ; 02061BE8 d6e3ffeb
	cmp      r0, #3                   ; 02061BEC 030050e3
	ldr      r1, [r4, #0xc]           ; 02061BF0 0c1094e5
	add      r6, r6, #1               ; 02061BF4 016086e2
	ldr      r0, [r1, #0x14]          ; 02061BF8 140091e5
	addeq    r8, r8, #1               ; 02061BFC 01808802
	cmp      r6, r0                   ; 02061C00 000056e1
	blt      .loc_02061BE0            ; 02061C04 f5ffffba
.loc_02061C08:
	cmp      r8, #0                   ; 02061C08 000058e3
	bne      .loc_02061C20            ; 02061C0C 0300001a
	strb     r5, [r1, #0x1f]          ; 02061C10 1f50c1e5
	bl       Sub_02062510             ; 02061C14 3d0200eb
	add      sp, sp, #8               ; 02061C18 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02061C1C f087bde8
.loc_02061C20:
	lsl      r1, r8, #2               ; 02061C20 0811a0e1
	mov      r0, #4                   ; 02061C24 0400a0e3
	bl       Thunk_020612F4           ; 02061C28 b1fdffeb
	ldr      r1, [r4, #0xc]           ; 02061C2C 0c1094e5
	str      r0, [r1, #0x5c]          ; 02061C30 5c0081e5
	ldr      r1, [r4, #0xc]           ; 02061C34 0c1094e5
	ldr      r0, [r1, #0x5c]          ; 02061C38 5c0091e5
	cmp      r0, #0                   ; 02061C3C 000050e3
	bne      .loc_02061C58            ; 02061C40 0400001a
	ldr      r1, [pc, #0xb4]          ; 02061C44 b4109fe5
	mov      r0, #9                   ; 02061C48 0900a0e3
	bl       Sub_02061DDC             ; 02061C4C 620000eb
	add      sp, sp, #8               ; 02061C50 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02061C54 f087bde8
.loc_02061C58:
	ldr      r0, [r1, #0x14]          ; 02061C58 140091e5
	mov      sb, #0                   ; 02061C5C 0090a0e3
	cmp      r0, #0                   ; 02061C60 000050e3
	ble      .loc_02061CBC            ; 02061C64 140000da
	mov      sl, #0xc                 ; 02061C68 0ca0a0e3
.loc_02061C6C:
	mul      r6, sb, sl               ; 02061C6C 990a06e0
	ldr      r0, [r1, #0x18]          ; 02061C70 180091e5
	add      r0, r0, r6               ; 02061C74 060080e0
	bl       Thunk_0205AB48           ; 02061C78 b2e3ffeb
	cmp      r0, #3                   ; 02061C7C 030050e3
	bne      .loc_02061CA8            ; 02061C80 0800001a
	bl       Sub_02063344             ; 02061C84 ae0500eb
	ldr      r1, [r4, #0xc]           ; 02061C88 0c1094e5
	ldr      r1, [r1, #0x18]          ; 02061C8C 181091e5
	add      r1, r1, r6               ; 02061C90 061081e0
	bl       Sub_0205B260             ; 02061C94 71e5ffeb
	ldr      r1, [r4, #0xc]           ; 02061C98 0c1094e5
	ldr      r1, [r1, #0x5c]          ; 02061C9C 5c1091e5
	str      r0, [r1, r7, lsl #2]     ; 02061CA0 070181e7
	add      r7, r7, #1               ; 02061CA4 017087e2
.loc_02061CA8:
	ldr      r1, [r4, #0xc]           ; 02061CA8 0c1094e5
	add      sb, sb, #1               ; 02061CAC 019089e2
	ldr      r0, [r1, #0x14]          ; 02061CB0 140091e5
	cmp      sb, r0                   ; 02061CB4 000059e1
	blt      .loc_02061C6C            ; 02061CB8 ebffffba
.loc_02061CBC:
	ldr      r1, [r4, #0xc]           ; 02061CBC 0c1094e5
	; func pointer
	ldr      r0, [pc, #0x3c]          ; 02061CC0 3c009fe5
	mov      r3, #0                   ; 02061CC4 0030a0e3
	stm      sp, {r0, r3}             ; 02061CC8 09008de8
	ldr      r0, [r1, #4]             ; 02061CCC 040091e5
	ldr      r1, [r1, #0x5c]          ; 02061CD0 5c1091e5
	mov      r2, r8                   ; 02061CD4 0820a0e1
	bl       WifiNet_020385B0         ; 02061CD8 345affeb
	bl       Sub_02062868             ; 02061CDC e10200eb
	cmp      r0, #0                   ; 02061CE0 000050e3
	addne    sp, sp, #8               ; 02061CE4 08d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02061CE8 f087bd18
.loc_02061CEC:
	ldr      r0, [r4, #0xc]           ; 02061CEC 0c0094e5
	strb     r5, [r0, #0x1f]          ; 02061CF0 1f50c0e5
	add      sp, sp, #8               ; 02061CF4 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02061CF8 f087bde8
	.word    0x02168F50          ; 02061CFC
	.word    0xFFFEEE8F          ; 02061D00
	; func pointer -> Sub_02062FC8
	.word    0x02062FC8          ; 02061D04


Sub_02061D08::
; Leaf function (calls nothing)
; arm at 0x02061D08, 0x28 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x1c]          ; 02061D08 1c109fe5
	mov      r0, #0                   ; 02061D0C 0000a0e3
	ldr      r1, [r1, #0xc]           ; 02061D10 0c1091e5
	cmp      r1, #0                   ; 02061D14 000051e3
	bxeq     lr                       ; 02061D18 1eff2f01
	ldr      r1, [r1]                 ; 02061D1C 001091e5
	cmp      r1, #1                   ; 02061D20 010051e3
	moveq    r0, #1                   ; 02061D24 0100a003
	bx       lr                       ; 02061D28 1eff2fe1
	.word    0x02168F50          ; 02061D2C


Sub_02061D30::
; Leaf function (calls nothing)
; arm at 0x02061D30, 0xAC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02061D30 38402de9
	ldr      r0, [pc, #0x9c]          ; 02061D34 9c009fe5
	ldr      r5, [sp, #0x10]          ; 02061D38 10509de5
	ldr      r1, [r0, #0xc]           ; 02061D3C 0c1090e5
	ldr      r4, [sp, #0x14]          ; 02061D40 14409de5
	str      r2, [r1, #0x2c]          ; 02061D44 2c2081e5
	ldr      r1, [r0, #0xc]           ; 02061D48 0c1090e5
	ldr      lr, [sp, #0x18]          ; 02061D4C 18e09de5
	str      r3, [r1, #0x30]          ; 02061D50 303081e5
	ldr      r1, [r0, #0xc]           ; 02061D54 0c1090e5
	ldr      ip, [sp, #0x1c]          ; 02061D58 1cc09de5
	str      r5, [r1, #0x34]          ; 02061D5C 345081e5
	ldr      r1, [r0, #0xc]           ; 02061D60 0c1090e5
	mov      r3, #0                   ; 02061D64 0030a0e3
	str      r4, [r1, #0x38]          ; 02061D68 384081e5
	ldr      r1, [r0, #0xc]           ; 02061D6C 0c1090e5
	mov      r2, #1                   ; 02061D70 0120a0e3
	str      lr, [r1, #0x3c]          ; 02061D74 3ce081e5
	ldr      r1, [r0, #0xc]           ; 02061D78 0c1090e5
	str      ip, [r1, #0x40]          ; 02061D7C 40c081e5
	ldr      r1, [r0, #0xc]           ; 02061D80 0c1090e5
	strb     r3, [r1, #0x1d]          ; 02061D84 1d30c1e5
	ldr      r1, [r0, #0xc]           ; 02061D88 0c1090e5
	strb     r3, [r1, #0x1e]          ; 02061D8C 1e30c1e5
	ldr      r1, [r0, #0xc]           ; 02061D90 0c1090e5
	strb     r3, [r1, #0x1f]          ; 02061D94 1f30c1e5
	ldr      r1, [r0, #0xc]           ; 02061D98 0c1090e5
	strb     r3, [r1, #0x1c]          ; 02061D9C 1c30c1e5
	ldr      r1, [r0, #0xc]           ; 02061DA0 0c1090e5
	str      r2, [r1]                 ; 02061DA4 002081e5
	ldr      r1, [r0, #0xc]           ; 02061DA8 0c1090e5
	ldr      r0, [r1, #0x18]          ; 02061DAC 180091e5
	cmp      r0, #0                   ; 02061DB0 000050e3
	ldrbeq   r0, [r1, #0x1f]          ; 02061DB4 1f00d105
	addeq    r0, r0, #1               ; 02061DB8 01008002
	strbeq   r0, [r1, #0x1f]          ; 02061DBC 1f00c105
	ldr      r0, [pc, #0x10]          ; 02061DC0 10009fe5
	ldr      r1, [r0, #0xc]           ; 02061DC4 0c1090e5
	ldrb     r0, [r1, #0x1f]          ; 02061DC8 1f00d1e5
	add      r0, r0, #1               ; 02061DCC 010080e2
	strb     r0, [r1, #0x1f]          ; 02061DD0 1f00c1e5
	pop      {r3, r4, r5, pc}         ; 02061DD4 3880bde8
	.word    0x02168F50          ; 02061DD8


Sub_02061DDC::
; General logic (not yet identified)
; arm at 0x02061DDC, 0x7C bytes
; calls: Sub_020610DC, Sub_02061D08, Sub_02061338, Sub_0206223C
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02061DDC 70402de9
	ldr      r4, [pc, #0x6c]          ; 02061DE0 6c409fe5
	mov      r6, r0                   ; 02061DE4 0060a0e1
	ldr      r2, [r4, #0xc]           ; 02061DE8 0c2094e5
	cmp      r2, #0                   ; 02061DEC 000052e3
	cmpne    r6, #0                   ; 02061DF0 00005613
	popeq    {r4, r5, r6, pc}         ; 02061DF4 7080bd08
	bl       Sub_020610DC             ; 02061DF8 b7fcffeb
	bl       Sub_02061D08             ; 02061DFC c1ffffeb
	cmp      r0, #0                   ; 02061E00 000050e3
	beq      .loc_02061E4C            ; 02061E04 1000000a
	ldr      r0, [r4, #0xc]           ; 02061E08 0c0094e5
	ldr      r1, [r0, #0x5c]          ; 02061E0C 5c1090e5
	cmp      r1, #0                   ; 02061E10 000051e3
	beq      .loc_02061E30            ; 02061E14 0500000a
	mov      r5, #0                   ; 02061E18 0050a0e3
	mov      r2, r5                   ; 02061E1C 0520a0e1
	mov      r0, #4                   ; 02061E20 0400a0e3
	bl       Sub_02061338             ; 02061E24 43fdffeb
	ldr      r0, [r4, #0xc]           ; 02061E28 0c0094e5
	str      r5, [r0, #0x5c]          ; 02061E2C 5c5080e5
.loc_02061E30:
	ldr      r1, [pc, #0x1c]          ; 02061E30 1c109fe5
	mov      r0, r6                   ; 02061E34 0600a0e1
	ldr      r3, [r1, #0xc]           ; 02061E38 0c3091e5
	ldrb     r1, [r3, #0x1d]          ; 02061E3C 1d10d3e5
	ldr      r2, [r3, #0x30]          ; 02061E40 302093e5
	ldr      r3, [r3, #0x2c]          ; 02061E44 2c3093e5
	blx      r3                       ; 02061E48 33ff2fe1
.loc_02061E4C:
	bl       Sub_0206223C             ; 02061E4C fa0000eb
	pop      {r4, r5, r6, pc}         ; 02061E50 7080bde8
	.word    0x02168F50          ; 02061E54


Sub_02061E58::
; General logic (not yet identified)
; arm at 0x02061E58, 0x4C bytes
; calls: Sub_02037BE8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02061E58 08402de9
	sub      sp, sp, #8               ; 02061E5C 08d04de2
	ldr      r2, [pc, #0x34]          ; 02061E60 34209fe5
	ldr      r2, [r2, #0xc]           ; 02061E64 0c2092e5
	ldr      r2, [r2, #0x18]          ; 02061E68 182092e5
	cmp      r2, #0                   ; 02061E6C 000052e3
	addeq    sp, sp, #8               ; 02061E70 08d08d02
	popeq    {r3, pc}                 ; 02061E74 0880bd08
	; func pointer
	ldr      r3, [pc, #0x20]          ; 02061E78 20309fe5
	mov      r2, #0                   ; 02061E7C 0020a0e3
	str      r3, [sp]                 ; 02061E80 00308de5
	str      r2, [sp, #4]             ; 02061E84 04208de5
	ldr      r1, [r1]                 ; 02061E88 001091e5
	mov      r3, r2                   ; 02061E8C 0230a0e1
	bl       Sub_02037BE8             ; 02061E90 5457ffeb
	add      sp, sp, #8               ; 02061E94 08d08de2
	pop      {r3, pc}                 ; 02061E98 0880bde8
	.word    0x02168F50          ; 02061E9C
	; func pointer -> Sub_02062B58
	.word    0x02062B58          ; 02061EA0


Sub_02061EA4::
; General logic (not yet identified)
; arm at 0x02061EA4, 0x34 bytes
; calls: Sub_02037BE8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02061EA4 08402de9
	sub      sp, sp, #8               ; 02061EA8 08d04de2
	; func pointer
	ldr      r3, [pc, #0x20]          ; 02061EAC 20309fe5
	mov      r2, #0                   ; 02061EB0 0020a0e3
	str      r3, [sp]                 ; 02061EB4 00308de5
	str      r2, [sp, #4]             ; 02061EB8 04208de5
	ldr      r1, [r1]                 ; 02061EBC 001091e5
	mov      r3, r2                   ; 02061EC0 0230a0e1
	bl       Sub_02037BE8             ; 02061EC4 4757ffeb
	mov      r0, #1                   ; 02061EC8 0100a0e3
	add      sp, sp, #8               ; 02061ECC 08d08de2
	pop      {r3, pc}                 ; 02061ED0 0880bde8
	; func pointer -> Sub_02062DC0
	.word    0x02062DC0          ; 02061ED4


Sub_02061ED8::
; General logic (not yet identified)
; arm at 0x02061ED8, 0xA4 bytes
; calls: Sub_02061FE0, Sub_020381F4, Sub_0203826C, Sub_02037FD0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02061ED8 f0402de9
	sub      sp, sp, #0x214           ; 02061EDC 85df4de2
	mov      r6, r1                   ; 02061EE0 0160a0e1
	mov      r7, r0                   ; 02061EE4 0070a0e1
	ldr      r0, [r6]                 ; 02061EE8 000096e5
	bl       Sub_02061FE0             ; 02061EEC 3b0000eb
	mov      r5, r0                   ; 02061EF0 0050a0e1
	cmn      r5, #1                   ; 02061EF4 010075e3
	bne      .loc_02061F28            ; 02061EF8 0a00001a
	ldr      r1, [r6]                 ; 02061EFC 001096e5
	mov      r0, r7                   ; 02061F00 0700a0e1
	bl       Sub_020381F4             ; 02061F04 ba58ffeb
	cmp      r0, #0                   ; 02061F08 000050e3
	addeq    sp, sp, #0x214           ; 02061F0C 85df8d02
	popeq    {r4, r5, r6, r7, pc}     ; 02061F10 f080bd08
	ldr      r1, [r6]                 ; 02061F14 001096e5
	mov      r0, r7                   ; 02061F18 0700a0e1
	bl       Sub_0203826C             ; 02061F1C d258ffeb
	add      sp, sp, #0x214           ; 02061F20 85df8de2
	pop      {r4, r5, r6, r7, pc}     ; 02061F24 f080bde8
.loc_02061F28:
	ldr      r4, [pc, #0x48]          ; 02061F28 48409fe5
	ldr      r0, [r4, #0xc]           ; 02061F2C 0c0094e5
	ldr      r0, [r0, #0x34]          ; 02061F30 340090e5
	cmp      r0, #0                   ; 02061F34 000050e3
	addeq    sp, sp, #0x214           ; 02061F38 85df8d02
	popeq    {r4, r5, r6, r7, pc}     ; 02061F3C f080bd08
	ldr      r1, [r6, #8]             ; 02061F40 081096e5
	add      r2, sp, #0               ; 02061F44 00208de2
	mov      r0, r7                   ; 02061F48 0700a0e1
	bl       Sub_02037FD0             ; 02061F4C 1f58ffeb
	ldr      r0, [r4, #0xc]           ; 02061F50 0c0094e5
	ldr      r1, [sp, #4]             ; 02061F54 04109de5
	ldr      r3, [r0, #0x38]          ; 02061F58 383090e5
	ldr      r4, [r0, #0x34]          ; 02061F5C 344090e5
	add      r2, sp, #0x108           ; 02061F60 422f8de2
	mov      r0, r5                   ; 02061F64 0500a0e1
	and      r1, r1, #0xff            ; 02061F68 ff1001e2
	blx      r4                       ; 02061F6C 34ff2fe1
	add      sp, sp, #0x214           ; 02061F70 85df8de2
	pop      {r4, r5, r6, r7, pc}     ; 02061F74 f080bde8
	.word    0x02168F50          ; 02061F78


Sub_02061F7C::
; Leaf function (calls nothing)
; arm at 0x02061F7C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02061F7C 10009fe5
	ldr      r0, [r0, #0xc]           ; 02061F80 0c0090e5
	cmp      r0, #0                   ; 02061F84 000050e3
	ldrne    r0, [r0, #0x14]          ; 02061F88 14009015
	moveq    r0, #0                   ; 02061F8C 0000a003
	bx       lr                       ; 02061F90 1eff2fe1
	.word    0x02168F50          ; 02061F94


Sub_02061F98::
; Uses multiply instructions
; arm at 0x02061F98, 0x48 bytes
; calls: Sub_02063344, Sub_0205B260
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02061F98 70402de9
	ldr      r1, [pc, #0x38]          ; 02061F9C 38109fe5
	mov      r6, r0                   ; 02061FA0 0060a0e1
	ldr      r0, [r1, #0xc]           ; 02061FA4 0c0091e5
	ldr      r5, [r0, #0x18]          ; 02061FA8 185090e5
	cmp      r5, #0                   ; 02061FAC 000055e3
	moveq    r0, #0                   ; 02061FB0 0000a003
	popeq    {r4, r5, r6, pc}         ; 02061FB4 7080bd08
	bl       Sub_02063344             ; 02061FB8 e10400eb
	mov      r4, #0xc                 ; 02061FBC 0c40a0e3
	mla      r1, r6, r4, r5           ; 02061FC0 965421e0
	bl       Sub_0205B260             ; 02061FC4 a5e4ffeb
	cmp      r0, #0                   ; 02061FC8 000050e3
	subne    r1, r4, #0xd             ; 02061FCC 0d104412
	cmpne    r0, r1                   ; 02061FD0 01005011
	moveq    r0, #0                   ; 02061FD4 0000a003
	pop      {r4, r5, r6, pc}         ; 02061FD8 7080bde8
	.word    0x02168F50          ; 02061FDC


Sub_02061FE0::
; Contains a loop
; arm at 0x02061FE0, 0x64 bytes
; calls: Sub_02061F98
; called from 8 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02061FE0 70402de9
	ldr      r4, [pc, #0x54]          ; 02061FE4 54409fe5
	mov      r6, r0                   ; 02061FE8 0060a0e1
	ldr      r0, [r4, #0xc]           ; 02061FEC 0c0094e5
	cmp      r0, #0                   ; 02061FF0 000050e3
	cmpne    r6, #0                   ; 02061FF4 00005613
	mvneq    r0, #0                   ; 02061FF8 0000e003
	popeq    {r4, r5, r6, pc}         ; 02061FFC 7080bd08
	ldr      r0, [r0, #0x14]          ; 02062000 140090e5
	mov      r5, #0                   ; 02062004 0050a0e3
	cmp      r0, #0                   ; 02062008 000050e3
	ble      .loc_02062038            ; 0206200C 090000da
.loc_02062010:
	mov      r0, r5                   ; 02062010 0500a0e1
	bl       Sub_02061F98             ; 02062014 dfffffeb
	cmp      r6, r0                   ; 02062018 000056e1
	moveq    r0, r5                   ; 0206201C 0500a001
	popeq    {r4, r5, r6, pc}         ; 02062020 7080bd08
	ldr      r0, [r4, #0xc]           ; 02062024 0c0094e5
	add      r5, r5, #1               ; 02062028 015085e2
	ldr      r0, [r0, #0x14]          ; 0206202C 140090e5
	cmp      r5, r0                   ; 02062030 000055e1
	blt      .loc_02062010            ; 02062034 f5ffffba
.loc_02062038:
	mvn      r0, #0                   ; 02062038 0000e0e3
	pop      {r4, r5, r6, pc}         ; 0206203C 7080bde8
	.word    0x02168F50          ; 02062040


Timer_02062044::
; General logic (not yet identified)
; arm at 0x02062044, 0x34 bytes, class: timer
; calls: OsGetTick
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02062044 10402de9
	ldr      r4, [pc, #0x24]          ; 02062048 24409fe5
	ldr      r1, [r4, #0xc]           ; 0206204C 0c1094e5
	cmp      r1, #0                   ; 02062050 000051e3
	popeq    {r4, pc}                 ; 02062054 1080bd08
	mov      r0, #0                   ; 02062058 0000a0e3
	str      r0, [r1, #8]             ; 0206205C 080081e5
	bl       OsGetTick                ; 02062060 7592feeb
	ldr      r2, [r4, #0xc]           ; 02062064 0c2094e5
	str      r0, [r2, #0xc]           ; 02062068 0c0082e5
	str      r1, [r2, #0x10]          ; 0206206C 101082e5
	pop      {r4, pc}                 ; 02062070 1080bde8
	.word    0x02168F50          ; 02062074


Sub_02062078::
; General logic (not yet identified)
; arm at 0x02062078, 0xA4 bytes
; calls: Sub_02063A18, Gamespy_020382C8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02062078 f8402de9
	ldr      r7, [pc, #0x94]          ; 0206207C 94709fe5
	mov      r6, r0                   ; 02062080 0060a0e1
	ldr      r0, [r7, #0xc]           ; 02062084 0c0097e5
	mov      r5, r1                   ; 02062088 0150a0e1
	mov      r4, r2                   ; 0206208C 0240a0e1
	cmp      r0, #0                   ; 02062090 000050e3
	beq      .loc_020620A4            ; 02062094 0200000a
	bl       Sub_02063A18             ; 02062098 5e0600eb
	cmp      r0, #0                   ; 0206209C 000050e3
	bne      .loc_020620AC            ; 020620A0 0100001a
.loc_020620A4:
	mov      r0, #0                   ; 020620A4 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020620A8 f880bde8
.loc_020620AC:
	cmn      r6, #1                   ; 020620AC 010076e3
	ldreq    r0, [r7, #0xc]           ; 020620B0 0c009705
	ldreq    r0, [r0, #4]             ; 020620B4 04009005
	ldreq    r0, [r0]                 ; 020620B8 00009005
	ldreq    r6, [r0, #0x23c]         ; 020620BC 3c629005
	cmp      r5, #0                   ; 020620C0 000055e3
	ldreq    r0, [pc, #0x4c]          ; 020620C4 4c009f05
	ldreq    r0, [r0, #0xc]           ; 020620C8 0c009005
	ldreq    r0, [r0, #4]             ; 020620CC 04009005
	ldreq    r0, [r0]                 ; 020620D0 00009005
	addeq    r5, r0, #0x3b8           ; 020620D4 ee5f8002
	cmp      r4, #0                   ; 020620D8 000054e3
	bne      .loc_020620F8            ; 020620DC 0500001a
	ldr      r0, [pc, #0x30]          ; 020620E0 30009fe5
	ldr      r0, [r0, #0xc]           ; 020620E4 0c0090e5
	ldr      r0, [r0, #4]             ; 020620E8 040090e5
	ldr      r0, [r0]                 ; 020620EC 000090e5
	add      r0, r0, #0xb8            ; 020620F0 b80080e2
	add      r4, r0, #0x400           ; 020620F4 014b80e2
.loc_020620F8:
	ldr      r0, [pc, #0x18]          ; 020620F8 18009fe5
	mov      r1, r6                   ; 020620FC 0610a0e1
	ldr      r0, [r0, #0xc]           ; 02062100 0c0090e5
	mov      r2, r5                   ; 02062104 0520a0e1
	ldr      r0, [r0, #4]             ; 02062108 040090e5
	mov      r3, r4                   ; 0206210C 0430a0e1
	bl       Gamespy_020382C8         ; 02062110 6c58ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02062114 f880bde8
	.word    0x02168F50          ; 02062118


Sub_0206211C::
; Uses multiply instructions
; arm at 0x0206211C, 0x88 bytes
; calls: Sub_02061708
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0206211C 78402de9
	sub      sp, sp, #0x214           ; 02062120 85df4de2
	ldr      r1, [pc, #0x74]          ; 02062124 74109fe5
	mov      r4, r0                   ; 02062128 0040a0e1
	ldr      r3, [r1, #0xc]           ; 0206212C 0c3091e5
	ldr      r2, [r3, #0x44]          ; 02062130 442093e5
	cmp      r2, #0                   ; 02062134 000052e3
	ldrne    r1, [r3]                 ; 02062138 00109315
	cmpne    r1, #1                   ; 0206213C 01005113
	beq      .loc_0206214C            ; 02062140 0100000a
	ldr      r1, [r3, #0x48]          ; 02062144 481093e5
	blx      r2                       ; 02062148 32ff2fe1
.loc_0206214C:
	ldr      r5, [pc, #0x4c]          ; 0206214C 4c509fe5
	ldr      r1, [r5, #0xc]           ; 02062150 0c1095e5
	ldr      r0, [r1, #0x34]          ; 02062154 340091e5
	cmp      r0, #0                   ; 02062158 000050e3
	addeq    sp, sp, #0x214           ; 0206215C 85df8d02
	popeq    {r3, r4, r5, r6, pc}     ; 02062160 7880bd08
	ldr      r1, [r1, #0x18]          ; 02062164 181091e5
	mov      r0, #0xc                 ; 02062168 0c00a0e3
	mla      r0, r4, r0, r1           ; 0206216C 941020e0
	add      r6, sp, #0x108           ; 02062170 426f8de2
	mov      r1, r6                   ; 02062174 0610a0e1
	bl       Sub_02061708             ; 02062178 62fdffeb
	ldr      r2, [r5, #0xc]           ; 0206217C 0c2095e5
	mov      r1, r0                   ; 02062180 0010a0e1
	ldr      r3, [r2, #0x38]          ; 02062184 383092e5
	ldr      r5, [r2, #0x34]          ; 02062188 345092e5
	mov      r0, r4                   ; 0206218C 0400a0e1
	mov      r2, r6                   ; 02062190 0620a0e1
	blx      r5                       ; 02062194 35ff2fe1
	add      sp, sp, #0x214           ; 02062198 85df8de2
	pop      {r3, r4, r5, r6, pc}     ; 0206219C 7880bde8
	.word    0x02168F50          ; 020621A0


Sub_020621A4::
; Leaf function (calls nothing)
; arm at 0x020621A4, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020621A4 08009fe5
	mov      r1, #0                   ; 020621A8 0010a0e3
	str      r1, [r0, #0xc]           ; 020621AC 0c1080e5
	bx       lr                       ; 020621B0 1eff2fe1
	.word    0x02168F50          ; 020621B4


Timer_020621B8::
; General logic (not yet identified)
; arm at 0x020621B8, 0x84 bytes, class: timer
; calls: OsGetTick, Thunk_02023F00, Sub_02037968
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020621B8 70402de9
	mov      r4, #0                   ; 020621BC 0040a0e3
	bl       OsGetTick                ; 020621C0 1d92feeb
	ldr      r6, [pc, #0x68]          ; 020621C4 68609fe5
	ldr      r2, [pc, #0x68]          ; 020621C8 68209fe5
	ldr      r5, [r6, #0xc]           ; 020621CC 0c5096e5
	mov      r3, r4                   ; 020621D0 0430a0e1
	ldr      ip, [r5, #0xc]           ; 020621D4 0cc095e5
	ldr      lr, [r5, #0x10]          ; 020621D8 10e095e5
	subs     ip, r0, ip               ; 020621DC 0cc050e0
	sbc      r0, r1, lr               ; 020621E0 0e00c1e0
	lsl      r1, r0, #6               ; 020621E4 0013a0e1
	orr      r1, r1, ip, lsr #26      ; 020621E8 2c1d81e1
	lsl      r0, ip, #6               ; 020621EC 0c03a0e1
	bl       Thunk_02023F00           ; 020621F0 4207ffeb
	cmp      r1, #0                   ; 020621F4 000051e3
	cmpeq    r0, #0x12c               ; 020621F8 4b0f5003
	blo      .loc_0206222C            ; 020621FC 0a00003a
	ldr      r0, [r5, #8]             ; 02062200 080095e5
	add      r0, r0, #1               ; 02062204 010080e2
	str      r0, [r5, #8]             ; 02062208 080085e5
	ldr      r0, [r6, #0xc]           ; 0206220C 0c0096e5
	ldr      r0, [r0, #4]             ; 02062210 040090e5
	bl       Sub_02037968             ; 02062214 d355ffeb
	mov      r4, r0                   ; 02062218 0040a0e1
	bl       OsGetTick                ; 0206221C 0692feeb
	ldr      r2, [r6, #0xc]           ; 02062220 0c2096e5
	str      r0, [r2, #0xc]           ; 02062224 0c0082e5
	str      r1, [r2, #0x10]          ; 02062228 101082e5
.loc_0206222C:
	mov      r0, r4                   ; 0206222C 0400a0e1
	pop      {r4, r5, r6, pc}         ; 02062230 7080bde8
	.word    0x02168F50          ; 02062234
	.word    0x000082EA          ; 02062238


Sub_0206223C::
; Leaf function (calls nothing)
; arm at 0x0206223C, 0x30 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x24]          ; 0206223C 24009fe5
	ldr      r1, [r0, #0xc]           ; 02062240 0c1090e5
	cmp      r1, #0                   ; 02062244 000051e3
	bxeq     lr                       ; 02062248 1eff2f01
	mov      r2, #0                   ; 0206224C 0020a0e3
	str      r2, [r1]                 ; 02062250 002081e5
	ldr      r1, [r0, #0xc]           ; 02062254 0c1090e5
	strb     r2, [r1, #0x1e]          ; 02062258 1e20c1e5
	ldr      r0, [r0, #0xc]           ; 0206225C 0c0090e5
	strb     r2, [r0, #0x1f]          ; 02062260 1f20c0e5
	bx       lr                       ; 02062264 1eff2fe1
	.word    0x02168F50          ; 02062268


Sub_0206226C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0206226C, 0x2A4 bytes
; calls: Sub_02037FA0, Sub_02062868, Sub_02037FD0, Sub_02061F98, Sub_0205AAD8, Sub_0205B384, Sub_0205AB90, Sub_0205AAA8 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0206226C f04f2de9
	sub      sp, sp, #0x24c           ; 02062270 93df4de2
	ldr      r6, [pc, #0x28c]         ; 02062274 8c629fe5
	mov      sl, r0                   ; 02062278 00a0a0e1
	ldr      r2, [r6, #0xc]           ; 0206227C 0c2096e5
	mov      sb, r1                   ; 02062280 0190a0e1
	ldrb     r0, [r2, #0x1e]          ; 02062284 1e00d2e5
	mov      r5, #0xc                 ; 02062288 0c50a0e3
	cmp      r0, #0                   ; 0206228C 000050e3
	bne      .loc_020623B4            ; 02062290 4700001a
	ldr      r0, [r2, #4]             ; 02062294 040092e5
	add      r1, sp, #0x1c            ; 02062298 1c108de2
	bl       Sub_02037FA0             ; 0206229C 3f57ffeb
	bl       Sub_02062868             ; 020622A0 700100eb
	ldr      r0, [sp, #0x1c]          ; 020622A4 1c009de5
	mov      r1, #0                   ; 020622A8 0010a0e3
	str      r1, [sp, #0x18]          ; 020622AC 18108de5
	cmp      r0, #0                   ; 020622B0 000050e3
	ble      .loc_020623A8            ; 020622B4 3b0000da
.loc_020622B8:
	ldr      r0, [r6, #0xc]           ; 020622B8 0c0096e5
	add      r2, sp, #0x38            ; 020622BC 38208de2
	ldr      r0, [r0, #4]             ; 020622C0 040090e5
	bl       Sub_02037FD0             ; 020622C4 4157ffeb
	bl       Sub_02062868             ; 020622C8 660100eb
	cmp      sb, #0                   ; 020622CC 000059e3
	mov      r4, #0                   ; 020622D0 0040a0e3
	ble      .loc_0206235C            ; 020622D4 200000da
.loc_020622D8:
	mov      r0, r4                   ; 020622D8 0400a0e1
	bl       Sub_02061F98             ; 020622DC 2dffffeb
	ldr      r1, [sp, #0x38]          ; 020622E0 38109de5
	cmp      r1, r0                   ; 020622E4 000051e1
	bne      .loc_02062350            ; 020622E8 1800001a
	mul      r7, r4, r5               ; 020622EC 940507e0
	add      r0, sl, r7               ; 020622F0 07008ae0
	bl       Sub_0205AAD8             ; 020622F4 f7e1ffeb
	cmp      r0, #0                   ; 020622F8 000050e3
	bne      .loc_0206235C            ; 020622FC 1600001a
	ldr      r1, [sp, #0x38]          ; 02062300 38109de5
	add      r0, sl, r7               ; 02062304 07008ae0
	bl       Sub_0205B384             ; 02062308 1de4ffeb
	add      r0, sl, r7               ; 0206230C 07008ae0
	bl       Sub_0205AB90             ; 02062310 1ee2ffeb
	ldr      r0, [r6, #0xc]           ; 02062314 0c0096e5
	ldr      r0, [r0, #0x18]          ; 02062318 180090e5
	add      r0, r0, r7               ; 0206231C 070080e0
	bl       Sub_0205AAA8             ; 02062320 e0e1ffeb
	cmp      r0, #0                   ; 02062324 000050e3
	beq      .loc_02062340            ; 02062328 0400000a
	ldr      r0, [r6, #0xc]           ; 0206232C 0c0096e5
	mov      r1, #1                   ; 02062330 0110a0e3
	ldr      r0, [r0, #0x18]          ; 02062334 180090e5
	add      r0, r0, r7               ; 02062338 070080e0
	bl       Sub_0205ABEC             ; 0206233C 2ae2ffeb
.loc_02062340:
	ldr      r0, [r6, #0xc]           ; 02062340 0c0096e5
	mov      r1, #1                   ; 02062344 0110a0e3
	strb     r1, [r0, #0x1d]          ; 02062348 1d10c0e5
	b        .loc_0206235C            ; 0206234C 020000ea
.loc_02062350:
	add      r4, r4, #1               ; 02062350 014084e2
	cmp      r4, sb                   ; 02062354 090054e1
	blt      .loc_020622D8            ; 02062358 deffffba
.loc_0206235C:
	cmp      r4, sb                   ; 0206235C 090054e1
	bne      .loc_02062390            ; 02062360 0a00001a
	ldr      r0, [r6, #0xc]           ; 02062364 0c0096e5
	ldr      r1, [sp, #0x38]          ; 02062368 38109de5
	ldr      r0, [r0, #4]             ; 0206236C 040090e5
	bl       Sub_0203826C             ; 02062370 bd57ffeb
	bl       Sub_02062868             ; 02062374 3b0100eb
	ldr      r1, [sp, #0x1c]          ; 02062378 1c109de5
	ldr      r0, [sp, #0x18]          ; 0206237C 18009de5
	sub      r2, r1, #1               ; 02062380 012041e2
	sub      r1, r0, #1               ; 02062384 011040e2
	str      r2, [sp, #0x1c]          ; 02062388 1c208de5
	str      r1, [sp, #0x18]          ; 0206238C 18108de5
.loc_02062390:
	ldr      r1, [sp, #0x18]          ; 02062390 18109de5
	ldr      r0, [sp, #0x1c]          ; 02062394 1c009de5
	add      r1, r1, #1               ; 02062398 011081e2
	str      r1, [sp, #0x18]          ; 0206239C 18108de5
	cmp      r1, r0                   ; 020623A0 000051e1
	blt      .loc_020622B8            ; 020623A4 c3ffffba
.loc_020623A8:
	ldr      r0, [r6, #0xc]           ; 020623A8 0c0096e5
	mov      r1, #1                   ; 020623AC 0110a0e3
	strb     r1, [r0, #0x1e]          ; 020623B0 1e10c0e5
.loc_020623B4:
	ldr      r0, [r6, #0xc]           ; 020623B4 0c0096e5
	ldrb     r1, [r0, #0x1c]          ; 020623B8 1c10d0e5
	cmp      r1, sb                   ; 020623BC 090051e1
	addge    sp, sp, #0x24c           ; 020623C0 93df8da2
	popge    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020623C4 f08fbda8
	mov      fp, #1                   ; 020623C8 01b0a0e3
	add      r7, sp, #0x18            ; 020623CC 18708de2
	mvn      r4, #0                   ; 020623D0 0040e0e3
.loc_020623D4:
	mla      r0, r1, r5, sl           ; 020623D4 91a520e0
	bl       Sub_0205AB2C             ; 020623D8 d3e1ffeb
	cmp      r0, #0                   ; 020623DC 000050e3
	bne      .loc_020624E0            ; 020623E0 3e00001a
	ldr      r0, [r6, #0xc]           ; 020623E4 0c0096e5
	ldrb     r0, [r0, #0x1c]          ; 020623E8 1c00d0e5
	bl       Sub_02061F98             ; 020623EC e9feffeb
	movs     r8, r0                   ; 020623F0 0080b0e1
	beq      .loc_02062458            ; 020623F4 1700000a
	ldr      r1, [r6, #0xc]           ; 020623F8 0c1096e5
	mov      r0, sl                   ; 020623FC 0a00a0e1
	ldrb     r1, [r1, #0x1c]          ; 02062400 1c10d1e5
	mov      r2, r8                   ; 02062404 0820a0e1
	bl       Sub_02062598             ; 02062408 620000eb
	cmp      r0, #0                   ; 0206240C 000050e3
	bne      .loc_020624E0            ; 02062410 3200001a
	ldr      r0, [r6, #0xc]           ; 02062414 0c0096e5
	mov      r1, r8                   ; 02062418 0810a0e1
	ldr      r0, [r0, #4]             ; 0206241C 040090e5
	mov      r2, r7                   ; 02062420 0720a0e1
	bl       Sub_02038154             ; 02062424 4a57ffeb
	bl       Sub_02062868             ; 02062428 0e0100eb
	ldr      r0, [sp, #0x18]          ; 0206242C 18009de5
	cmp      r0, r4                   ; 02062430 040050e1
	bne      .loc_020624E0            ; 02062434 2900001a
	mov      r0, r8                   ; 02062438 0800a0e1
	bl       Sub_02062780             ; 0206243C cf0000eb
	ldr      r0, [r6, #0xc]           ; 02062440 0c0096e5
	mov      r1, fp                   ; 02062444 0b10a0e1
	ldrb     r2, [r0, #0x1c]          ; 02062448 1c20d0e5
	mla      r0, r2, r5, sl           ; 0206244C 92a520e0
	bl       Sub_0205AC1C             ; 02062450 f1e1ffeb
	b        .loc_020624E0            ; 02062454 210000ea
.loc_02062458:
	bl       Sub_02063344             ; 02062458 b90300eb
	ldr      r1, [r6, #0xc]           ; 0206245C 0c1096e5
	ldrb     r2, [r1, #0x1c]          ; 02062460 1c20d1e5
	mla      r1, r2, r5, sl           ; 02062464 92a521e0
	bl       Sub_0205B260             ; 02062468 7ce3ffeb
	cmp      r0, r4                   ; 0206246C 040050e1
	bne      .loc_020624E0            ; 02062470 1a00001a
	bl       Sub_02063344             ; 02062474 b20300eb
	ldr      r4, [pc, #0x88]          ; 02062478 88409fe5
	mov      r1, #0xc                 ; 0206247C 0c10a0e3
	ldr      r2, [r4, #0xc]           ; 02062480 0c2094e5
	add      r6, sp, #0x20            ; 02062484 20608de2
	ldrb     r3, [r2, #0x1c]          ; 02062488 1c30d2e5
	mov      r2, r6                   ; 0206248C 0620a0e1
	mla      r1, r3, r1, sl           ; 02062490 93a121e0
	bl       Sub_0205B3B8             ; 02062494 c7e3ffeb
	mov      r1, #0                   ; 02062498 0010a0e3
	ldr      r5, [r4, #0xc]           ; 0206249C 0c5094e5
	; func pointer
	ldr      r0, [pc, #0x64]          ; 020624A0 64009fe5
	stm      sp, {r1, r6}             ; 020624A4 42008de8
	str      r1, [sp, #8]             ; 020624A8 08108de5
	str      r1, [sp, #0xc]           ; 020624AC 0c108de5
	str      r0, [sp, #0x10]          ; 020624B0 10008de5
	ldrb     r0, [r5, #0x1c]          ; 020624B4 1c00d5e5
	mov      r2, r1                   ; 020624B8 0120a0e1
	mov      r3, r1                   ; 020624BC 0130a0e1
	str      r0, [sp, #0x14]          ; 020624C0 14008de5
	ldr      r0, [r5, #4]             ; 020624C4 040095e5
	bl       Sub_02037B20             ; 020624C8 9455ffeb
	ldr      r0, [r4, #0xc]           ; 020624CC 0c0094e5
	mov      r1, #2                   ; 020624D0 0210a0e3
	strb     r1, [r0, #0x1e]          ; 020624D4 1e10c0e5
	add      sp, sp, #0x24c           ; 020624D8 93df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020624DC f08fbde8
.loc_020624E0:
	ldr      r1, [r6, #0xc]           ; 020624E0 0c1096e5
	ldrb     r0, [r1, #0x1c]          ; 020624E4 1c00d1e5
	add      r0, r0, #1               ; 020624E8 010080e2
	strb     r0, [r1, #0x1c]          ; 020624EC 1c00c1e5
	ldr      r0, [r6, #0xc]           ; 020624F0 0c0096e5
	ldrb     r1, [r0, #0x1c]          ; 020624F4 1c10d0e5
	cmp      r1, sb                   ; 020624F8 090051e1
	blt      .loc_020623D4            ; 020624FC b4ffffba
	add      sp, sp, #0x24c           ; 02062500 93df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062504 f08fbde8
	.word    0x02168F50          ; 02062508
	; func pointer -> Sub_020628DC
	.word    0x020628DC          ; 0206250C


Sub_02062510::
; Leaf function (calls nothing)
; arm at 0x02062510, 0x34 bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02062510 10402de9
	ldr      r4, [pc, #0x24]          ; 02062514 24409fe5
	mov      r0, #0                   ; 02062518 0000a0e3
	ldr      r3, [r4, #0xc]           ; 0206251C 0c3094e5
	ldrb     r1, [r3, #0x1d]          ; 02062520 1d10d3e5
	ldr      r2, [r3, #0x30]          ; 02062524 302093e5
	ldr      r3, [r3, #0x2c]          ; 02062528 2c3093e5
	blx      r3                       ; 0206252C 33ff2fe1
	ldr      r0, [r4, #0xc]           ; 02062530 0c0094e5
	mov      r1, #2                   ; 02062534 0210a0e3
	str      r1, [r0]                 ; 02062538 001080e5
	pop      {r4, pc}                 ; 0206253C 1080bde8
	.word    0x02168F50          ; 02062540


Sub_02062544::
; Uses multiply instructions
; arm at 0x02062544, 0x54 bytes
; calls: MiCpuFill8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02062544 70402de9
	ldr      r4, [pc, #0x44]          ; 02062548 44409fe5
	mov      r6, r1                   ; 0206254C 0160a0e1
	ldr      r1, [r4, #0xc]           ; 02062550 0c1094e5
	mov      r5, r2                   ; 02062554 0250a0e1
	cmp      r1, #0                   ; 02062558 000051e3
	popeq    {r4, r5, r6, pc}         ; 0206255C 7080bd08
	mov      r2, #0xc                 ; 02062560 0c20a0e3
	mla      r0, r6, r2, r0           ; 02062564 960220e0
	mov      r1, #0                   ; 02062568 0010a0e3
	bl       MiCpuFill8               ; 0206256C 8596feeb
	ldr      r0, [r4, #0xc]           ; 02062570 0c0094e5
	ldr      r3, [r0, #0x3c]          ; 02062574 3c3090e5
	cmp      r3, #0                   ; 02062578 000053e3
	popeq    {r4, r5, r6, pc}         ; 0206257C 7080bd08
	ldr      r2, [r0, #0x40]          ; 02062580 402090e5
	mov      r0, r6                   ; 02062584 0600a0e1
	mov      r1, r5                   ; 02062588 0510a0e1
	blx      r3                       ; 0206258C 33ff2fe1
	pop      {r4, r5, r6, pc}         ; 02062590 7080bde8
	.word    0x02168F50          ; 02062594


Sub_02062598::
; Uses multiply instructions
; Contains a loop
; arm at 0x02062598, 0xC0 bytes
; calls: Thunk_0205AB48, Sub_02061F98, Sub_0205AAD8, Sub_02062544
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02062598 f0412de9
	mov      r7, r1                   ; 0206259C 0170a0e1
	mov      r1, #0xc                 ; 020625A0 0c10a0e3
	mul      r4, r7, r1               ; 020625A4 970104e0
	mov      r8, r0                   ; 020625A8 0080a0e1
	add      r0, r8, r4               ; 020625AC 040088e0
	mov      r6, r2                   ; 020625B0 0260a0e1
	bl       Thunk_0205AB48           ; 020625B4 63e1ffeb
	cmp      r0, #1                   ; 020625B8 010050e3
	moveq    r0, #0                   ; 020625BC 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 020625C0 f081bd08
	cmp      r7, #0                   ; 020625C4 000057e3
	mov      r5, #0                   ; 020625C8 0050a0e3
	ble      .loc_0206264C            ; 020625CC 1e0000da
.loc_020625D0:
	mov      r0, r5                   ; 020625D0 0500a0e1
	bl       Sub_02061F98             ; 020625D4 6ffeffeb
	cmp      r0, #0                   ; 020625D8 000050e3
	beq      .loc_02062640            ; 020625DC 1700000a
	cmp      r0, r6                   ; 020625E0 060050e1
	bne      .loc_02062640            ; 020625E4 1500001a
	add      r0, r8, r4               ; 020625E8 040088e0
	bl       Sub_0205AAD8             ; 020625EC 39e1ffeb
	cmp      r0, #0                   ; 020625F0 000050e3
	beq      .loc_0206261C            ; 020625F4 0800000a
	mov      r0, #0xc                 ; 020625F8 0c00a0e3
	mla      r0, r5, r0, r8           ; 020625FC 958020e0
	bl       Sub_0205AAD8             ; 02062600 34e1ffeb
	cmp      r0, #0                   ; 02062604 000050e3
	bne      .loc_0206261C            ; 02062608 0300001a
	mov      r0, r8                   ; 0206260C 0800a0e1
	mov      r1, r5                   ; 02062610 0510a0e1
	mov      r2, r7                   ; 02062614 0720a0e1
	b        .loc_02062628            ; 02062618 020000ea
.loc_0206261C:
	mov      r0, r8                   ; 0206261C 0800a0e1
	mov      r1, r7                   ; 02062620 0710a0e1
	mov      r2, r5                   ; 02062624 0520a0e1
.loc_02062628:
	bl       Sub_02062544             ; 02062628 c5ffffeb
	ldr      r1, [pc, #0x20]          ; 0206262C 20109fe5
	mov      r0, #1                   ; 02062630 0100a0e3
	ldr      r1, [r1, #0xc]           ; 02062634 0c1091e5
	strb     r0, [r1, #0x1d]          ; 02062638 1d00c1e5
	pop      {r4, r5, r6, r7, r8, pc} ; 0206263C f081bde8
.loc_02062640:
	add      r5, r5, #1               ; 02062640 015085e2
	cmp      r5, r7                   ; 02062644 070055e1
	blt      .loc_020625D0            ; 02062648 e0ffffba
.loc_0206264C:
	mov      r0, #0                   ; 0206264C 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02062650 f081bde8
	.word    0x02168F50          ; 02062654


Sub_02062658::
; Uses multiply instructions
; Contains a loop
; arm at 0x02062658, 0x128 bytes
; calls: Sub_02061F98, Thunk_0205AB48, Sub_0205B384, Sub_0205AAD8, Sub_0205AB90, Sub_0205AAA8, Sub_0205ABEC, Sub_02062544
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02062658 f84f2de9
	sub      sp, sp, #8               ; 0206265C 08d04de2
	mov      sb, r1                   ; 02062660 0190a0e1
	mov      sl, r0                   ; 02062664 00a0a0e1
	mvn      r0, #0                   ; 02062668 0000e0e3
	str      r2, [sp]                 ; 0206266C 00208de5
	cmp      sb, #0                   ; 02062670 000059e3
	str      r0, [sp, #4]             ; 02062674 04008de5
	mov      r6, #0                   ; 02062678 0060a0e3
	ble      .loc_02062770            ; 0206267C 3b0000da
.loc_02062680:
	mov      r0, r6                   ; 02062680 0600a0e1
	bl       Sub_02061F98             ; 02062684 43feffeb
	movs     r5, r0                   ; 02062688 0050b0e1
	beq      .loc_02062764            ; 0206268C 3400000a
	ldr      r0, [sp]                 ; 02062690 00009de5
	add      r7, r6, #1               ; 02062694 017086e2
	cmp      r5, r0                   ; 02062698 000055e1
	streq    r6, [sp, #4]             ; 0206269C 04608d05
	cmp      r7, sb                   ; 020626A0 090057e1
	bge      .loc_02062764            ; 020626A4 2e0000aa
	mov      r0, #0xc                 ; 020626A8 0c00a0e3
	mul      r8, r6, r0               ; 020626AC 960008e0
	ldr      r4, [pc, #0xc4]          ; 020626B0 c4409fe5
	mov      fp, #1                   ; 020626B4 01b0a0e3
.loc_020626B8:
	mov      r0, r7                   ; 020626B8 0700a0e1
	bl       Sub_02061F98             ; 020626BC 35feffeb
	cmp      r5, r0                   ; 020626C0 000055e1
	bne      .loc_02062758            ; 020626C4 2300001a
	add      r0, sl, r8               ; 020626C8 08008ae0
	bl       Thunk_0205AB48           ; 020626CC 1de1ffeb
	cmp      r0, #2                   ; 020626D0 020050e3
	bne      .loc_020626F8            ; 020626D4 0700001a
	mov      r0, #0xc                 ; 020626D8 0c00a0e3
	mla      r0, r7, r0, sl           ; 020626DC 97a020e0
	bl       Thunk_0205AB48           ; 020626E0 18e1ffeb
	cmp      r0, #3                   ; 020626E4 030050e3
	bne      .loc_020626F8            ; 020626E8 0200001a
	mov      r1, r5                   ; 020626EC 0510a0e1
	add      r0, sl, r8               ; 020626F0 08008ae0
	bl       Sub_0205B384             ; 020626F4 22e3ffeb
.loc_020626F8:
	mov      r0, #0xc                 ; 020626F8 0c00a0e3
	mla      r0, r7, r0, sl           ; 020626FC 97a020e0
	bl       Sub_0205AAD8             ; 02062700 f4e0ffeb
	cmp      r0, #0                   ; 02062704 000050e3
	beq      .loc_02062740            ; 02062708 0c00000a
	add      r0, sl, r8               ; 0206270C 08008ae0
	bl       Sub_0205AB90             ; 02062710 1ee1ffeb
	ldr      r0, [r4, #0xc]           ; 02062714 0c0094e5
	ldr      r0, [r0, #0x18]          ; 02062718 180090e5
	add      r0, r0, r8               ; 0206271C 080080e0
	bl       Sub_0205AAA8             ; 02062720 e0e0ffeb
	cmp      r0, #0                   ; 02062724 000050e3
	beq      .loc_02062740            ; 02062728 0400000a
	ldr      r0, [r4, #0xc]           ; 0206272C 0c0094e5
	mov      r1, #1                   ; 02062730 0110a0e3
	ldr      r0, [r0, #0x18]          ; 02062734 180090e5
	add      r0, r0, r8               ; 02062738 080080e0
	bl       Sub_0205ABEC             ; 0206273C 2ae1ffeb
.loc_02062740:
	mov      r0, sl                   ; 02062740 0a00a0e1
	mov      r1, r7                   ; 02062744 0710a0e1
	mov      r2, r6                   ; 02062748 0620a0e1
	bl       Sub_02062544             ; 0206274C 7cffffeb
	ldr      r0, [r4, #0xc]           ; 02062750 0c0094e5
	strb     fp, [r0, #0x1d]          ; 02062754 1db0c0e5
.loc_02062758:
	add      r7, r7, #1               ; 02062758 017087e2
	cmp      r7, sb                   ; 0206275C 090057e1
	blt      .loc_020626B8            ; 02062760 d4ffffba
.loc_02062764:
	add      r6, r6, #1               ; 02062764 016086e2
	cmp      r6, sb                   ; 02062768 090056e1
	blt      .loc_02062680            ; 0206276C c3ffffba
.loc_02062770:
	ldr      r0, [sp, #4]             ; 02062770 04009de5
	add      sp, sp, #8               ; 02062774 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062778 f88fbde8
	.word    0x02168F50          ; 0206277C


Sub_02062780::
; General logic (not yet identified)
; arm at 0x02062780, 0x34 bytes
; calls: Sub_02037D14, Sub_02062868
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02062780 10402de9
	ldr      r2, [pc, #0x20]          ; 02062784 20209fe5
	mov      r1, r0                   ; 02062788 0010a0e1
	ldr      r0, [r2, #0xc]           ; 0206278C 0c0092e5
	; ptr 0x02151438
	ldr      r2, [pc, #0x18]          ; 02062790 18209fe5
	ldr      r0, [r0, #4]             ; 02062794 040090e5
	bl       Sub_02037D14             ; 02062798 5d55ffeb
	mov      r4, r0                   ; 0206279C 0040a0e1
	bl       Sub_02062868             ; 020627A0 300000eb
	mov      r0, r4                   ; 020627A4 0400a0e1
	pop      {r4, pc}                 ; 020627A8 1080bde8
	.word    0x02168F50          ; 020627AC
	.word    0x02151438          ; 020627B0


Sub_020627B4::
; General logic (not yet identified)
; arm at 0x020627B4, 0xB4 bytes
; calls: Sub_02063A18, Sub_02063344, Sub_0205B260, Sub_02038154, Sub_02037FD0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020627B4 f8402de9
	ldr      r4, [pc, #0xa4]          ; 020627B8 a4409fe5
	mov      r5, #0                   ; 020627BC 0050a0e3
	ldr      r2, [r4, #0xc]           ; 020627C0 0c2094e5
	mov      r6, r0                   ; 020627C4 0060a0e1
	mov      r7, r1                   ; 020627C8 0170a0e1
	str      r5, [sp]                 ; 020627CC 00508de5
	cmp      r2, #0                   ; 020627D0 000052e3
	beq      .loc_020627E4            ; 020627D4 0200000a
	bl       Sub_02063A18             ; 020627D8 8e0400eb
	cmp      r0, #0                   ; 020627DC 000050e3
	bne      .loc_020627EC            ; 020627E0 0100001a
.loc_020627E4:
	mov      r0, #0                   ; 020627E4 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020627E8 f880bde8
.loc_020627EC:
	bl       Sub_02063344             ; 020627EC d40200eb
	mov      r1, r6                   ; 020627F0 0610a0e1
	bl       Sub_0205B260             ; 020627F4 99e2ffeb
	mov      r6, r0                   ; 020627F8 0060a0e1
	cmp      r6, #0                   ; 020627FC 000056e3
	ble      .loc_02062820            ; 02062800 060000da
	ldr      r0, [r4, #0xc]           ; 02062804 0c0094e5
	add      r2, sp, #0               ; 02062808 00208de2
	ldr      r0, [r0, #4]             ; 0206280C 040090e5
	mov      r1, r6                   ; 02062810 0610a0e1
	bl       Sub_02038154             ; 02062814 4e56ffeb
	cmp      r0, #0                   ; 02062818 000050e3
	bne      .loc_0206285C            ; 0206281C 0e00001a
.loc_02062820:
	cmp      r6, #0                   ; 02062820 000056e3
	ble      .loc_02062834            ; 02062824 020000da
	ldr      r1, [sp]                 ; 02062828 00109de5
	cmn      r1, #1                   ; 0206282C 010071e3
	bne      .loc_0206283C            ; 02062830 0100001a
.loc_02062834:
	mov      r5, #0                   ; 02062834 0050a0e3
	b        .loc_0206285C            ; 02062838 070000ea
.loc_0206283C:
	ldr      r0, [pc, #0x20]          ; 0206283C 20009fe5
	mov      r2, r7                   ; 02062840 0720a0e1
	ldr      r0, [r0, #0xc]           ; 02062844 0c0090e5
	ldr      r0, [r0, #4]             ; 02062848 040090e5
	bl       Sub_02037FD0             ; 0206284C df55ffeb
	mov      r5, #0                   ; 02062850 0050a0e3
	cmp      r0, #0                   ; 02062854 000050e3
	moveq    r5, #1                   ; 02062858 0150a003
.loc_0206285C:
	mov      r0, r5                   ; 0206285C 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02062860 f880bde8
	.word    0x02168F50          ; 02062864


Sub_02062868::
; General logic (not yet identified)
; arm at 0x02062868, 0x74 bytes
; calls: Sub_02061DDC
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 02062868 10402de9
	movs     r4, r0                   ; 0206286C 0040b0e1
	moveq    r0, #0                   ; 02062870 0000a003
	popeq    {r4, pc}                 ; 02062874 1080bd08
	cmp      r4, #4                   ; 02062878 040054e3
	addls    pc, pc, r4, lsl #2       ; 0206287C 04f18f90
	b        .loc_020628C4            ; 02062880 0f0000ea
.loc_02062884:
	b        .loc_020628C4            ; 02062884 0e0000ea
.loc_02062888:
	b        .loc_02062898            ; 02062888 020000ea
.loc_0206288C:
	b        .loc_020628A4            ; 0206288C 040000ea
.loc_02062890:
	b        .loc_020628B0            ; 02062890 060000ea
.loc_02062894:
	b        .loc_020628BC            ; 02062894 080000ea
.loc_02062898:
	mov      r0, #9                   ; 02062898 0900a0e3
	sub      r2, r0, #0xa             ; 0206289C 0a2040e2
	b        .loc_020628C4            ; 020628A0 070000ea
.loc_020628A4:
	mov      r0, #9                   ; 020628A4 0900a0e3
	sub      r2, r0, #0xb             ; 020628A8 0b2040e2
	b        .loc_020628C4            ; 020628AC 040000ea
.loc_020628B0:
	mov      r0, #6                   ; 020628B0 0600a0e3
	sub      r2, r0, #0x10            ; 020628B4 102040e2
	b        .loc_020628C4            ; 020628B8 010000ea
.loc_020628BC:
	mov      r0, #6                   ; 020628BC 0600a0e3
	sub      r2, r0, #0x1a            ; 020628C0 1a2040e2
.loc_020628C4:
	ldr      r1, [pc, #0xc]           ; 020628C4 0c109fe5
	add      r1, r2, r1               ; 020628C8 011082e0
	bl       Sub_02061DDC             ; 020628CC 42fdffeb
	mov      r0, r4                   ; 020628D0 0400a0e1
	pop      {r4, pc}                 ; 020628D4 1080bde8
	.word    0xFFFEEAA8          ; 020628D8


Sub_020628DC::
; Uses multiply instructions
; Contains a loop
; arm at 0x020628DC, 0x27C bytes
; calls: Thunk_0205AB48, Sub_02062598, Sub_02038154, Sub_02062868, Sub_02062780, Sub_0205AC1C, Sub_0205B384, Sub_0205AB90 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020628DC f84f2de9
	mov      sb, r1                   ; 020628E0 0190a0e1
	ldr      r1, [sb]                 ; 020628E4 001099e5
	mov      sl, r0                   ; 020628E8 00a0a0e1
	mov      r8, r2                   ; 020628EC 0280a0e1
	cmp      r1, #0                   ; 020628F0 000051e3
	ldr      fp, [pc, #0x258]         ; 020628F4 58b29fe5
	bne      .loc_02062AF8            ; 020628F8 7e00001a
	ldr      r0, [sb, #4]             ; 020628FC 040099e5
	cmp      r0, #0                   ; 02062900 000050e3
	beq      .loc_02062AF8            ; 02062904 7b00000a
	mov      r0, #0xc                 ; 02062908 0c00a0e3
	mul      r6, r8, r0               ; 0206290C 980006e0
	ldr      r0, [fp, #0xc]           ; 02062910 0c009be5
	ldr      r0, [r0, #0x18]          ; 02062914 180090e5
	add      r0, r0, r6               ; 02062918 060080e0
	bl       Thunk_0205AB48           ; 0206291C 89e0ffeb
	cmp      r0, #0                   ; 02062920 000050e3
	beq      .loc_02062AF8            ; 02062924 7300000a
	ldr      r0, [fp, #0xc]           ; 02062928 0c009be5
	ldr      r0, [r0]                 ; 0206292C 000090e5
	cmp      r0, #1                   ; 02062930 010050e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062934 f88fbd18
	ldr      r0, [sb, #4]             ; 02062938 040099e5
	mov      r4, #0                   ; 0206293C 0040a0e3
	cmp      r0, #0                   ; 02062940 000050e3
	ble      .loc_020629AC            ; 02062944 180000da
	mov      r5, #0xac                ; 02062948 ac50a0e3
.loc_0206294C:
	mul      r1, r4, r5               ; 0206294C 940501e0
	ldr      r0, [fp, #0xc]           ; 02062950 0c009be5
	ldr      r2, [sb, #0xc]           ; 02062954 0c2099e5
	ldr      r0, [r0, #0x18]          ; 02062958 180090e5
	ldr      r2, [r2, r1]             ; 0206295C 012092e7
	mov      r1, r8                   ; 02062960 0810a0e1
	bl       Sub_02062598             ; 02062964 0bffffeb
	cmp      r0, #0                   ; 02062968 000050e3
	beq      .loc_0206299C            ; 0206296C 0a00000a
	ldr      r0, [pc, #0x1dc]         ; 02062970 dc019fe5
	mov      r2, #1                   ; 02062974 0120a0e3
	ldr      r4, [r0, #0xc]           ; 02062978 0c4090e5
	add      r1, r2, #0x600           ; 0206297C 061c82e2
	ldrb     r3, [r4, #0x1c]          ; 02062980 1c30d4e5
	add      r3, r3, #1               ; 02062984 013083e2
	strb     r3, [r4, #0x1c]          ; 02062988 1c30c4e5
	ldr      r0, [r0, #0xc]           ; 0206298C 0c0090e5
	strb     r2, [r0, #0x1e]          ; 02062990 1e20c0e5
	str      r1, [sb, #8]             ; 02062994 081089e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062998 f88fbde8
.loc_0206299C:
	ldr      r0, [sb, #4]             ; 0206299C 040099e5
	add      r4, r4, #1               ; 020629A0 014084e2
	cmp      r4, r0                   ; 020629A4 000054e1
	blt      .loc_0206294C            ; 020629A8 e7ffffba
.loc_020629AC:
	cmp      r0, #0                   ; 020629AC 000050e3
	mov      r7, #0                   ; 020629B0 0070a0e3
	ble      .loc_02062ACC            ; 020629B4 440000da
	mvn      r4, #0                   ; 020629B8 0040e0e3
.loc_020629BC:
	mov      r0, #0xac                ; 020629BC ac00a0e3
	mul      r5, r7, r0               ; 020629C0 970005e0
	ldr      r1, [sb, #0xc]           ; 020629C4 0c1099e5
	mov      r0, sl                   ; 020629C8 0a00a0e1
	ldr      r1, [r1, r5]             ; 020629CC 051091e7
	add      r2, sp, #0               ; 020629D0 00208de2
	bl       Sub_02038154             ; 020629D4 de55ffeb
	bl       Sub_02062868             ; 020629D8 a2ffffeb
	ldr      r0, [sp]                 ; 020629DC 00009de5
	cmp      r0, r4                   ; 020629E0 040050e1
	bne      .loc_02062A10            ; 020629E4 0900001a
	ldr      r0, [sb, #0xc]           ; 020629E8 0c0099e5
	ldr      r0, [r0, r5]             ; 020629EC 050090e7
	bl       Sub_02062780             ; 020629F0 62ffffeb
	ldr      r0, [pc, #0x158]         ; 020629F4 58019fe5
	mov      r1, #1                   ; 020629F8 0110a0e3
	ldr      r0, [r0, #0xc]           ; 020629FC 0c0090e5
	ldr      r0, [r0, #0x18]          ; 02062A00 180090e5
	add      r0, r0, r6               ; 02062A04 060080e0
	bl       Sub_0205AC1C             ; 02062A08 83e0ffeb
	b        .loc_02062ABC            ; 02062A0C 2a0000ea
.loc_02062A10:
	mov      r0, #0xc                 ; 02062A10 0c00a0e3
	ldr      r7, [pc, #0x138]         ; 02062A14 38719fe5
	mul      r5, r8, r0               ; 02062A18 980005e0
	ldr      r1, [r7, #0xc]           ; 02062A1C 0c1097e5
	ldr      r0, [sb, #0xc]           ; 02062A20 0c0099e5
	ldr      r2, [r1, #0x18]          ; 02062A24 182091e5
	ldr      r1, [r0]                 ; 02062A28 001090e5
	add      r0, r2, r5               ; 02062A2C 050082e0
	bl       Sub_0205B384             ; 02062A30 53e2ffeb
	ldr      r0, [r7, #0xc]           ; 02062A34 0c0097e5
	ldr      r0, [r0, #0x18]          ; 02062A38 180090e5
	add      r0, r0, r5               ; 02062A3C 050080e0
	bl       Sub_0205AB90             ; 02062A40 52e0ffeb
	ldr      r0, [r7, #0xc]           ; 02062A44 0c0097e5
	mov      r4, #1                   ; 02062A48 0140a0e3
	ldr      r0, [r0, #0x18]          ; 02062A4C 180090e5
	mov      r1, r4                   ; 02062A50 0410a0e1
	add      r0, r0, r5               ; 02062A54 050080e0
	bl       Sub_0205ABBC             ; 02062A58 57e0ffeb
	ldr      r0, [r7, #0xc]           ; 02062A5C 0c0097e5
	ldr      r0, [r0, #0x18]          ; 02062A60 180090e5
	add      r0, r0, r5               ; 02062A64 050080e0
	bl       Sub_0205AAA8             ; 02062A68 0ee0ffeb
	cmp      r0, #0                   ; 02062A6C 000050e3
	beq      .loc_02062A88            ; 02062A70 0400000a
	ldr      r0, [r7, #0xc]           ; 02062A74 0c0097e5
	mov      r1, r4                   ; 02062A78 0410a0e1
	ldr      r0, [r0, #0x18]          ; 02062A7C 180090e5
	add      r0, r0, r6               ; 02062A80 060080e0
	bl       Sub_0205ABEC             ; 02062A84 58e0ffeb
.loc_02062A88:
	mov      r0, r8                   ; 02062A88 0800a0e1
	bl       Sub_0206211C             ; 02062A8C a2fdffeb
	ldr      r2, [r7, #0xc]           ; 02062A90 0c2097e5
	add      r0, r4, #0x600           ; 02062A94 060c84e2
	ldrb     r1, [r2, #0x1c]          ; 02062A98 1c10d2e5
	add      r1, r1, #1               ; 02062A9C 011081e2
	strb     r1, [r2, #0x1c]          ; 02062AA0 1c10c2e5
	ldr      r1, [r7, #0xc]           ; 02062AA4 0c1097e5
	strb     r4, [r1, #0x1e]          ; 02062AA8 1e40c1e5
	str      r0, [sb, #8]             ; 02062AAC 080089e5
	ldr      r0, [r7, #0xc]           ; 02062AB0 0c0097e5
	strb     r4, [r0, #0x1d]          ; 02062AB4 1d40c0e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062AB8 f88fbde8
.loc_02062ABC:
	ldr      r0, [sb, #4]             ; 02062ABC 040099e5
	add      r7, r7, #1               ; 02062AC0 017087e2
	cmp      r7, r0                   ; 02062AC4 000057e1
	blt      .loc_020629BC            ; 02062AC8 bbffffba
.loc_02062ACC:
	ldr      r0, [sb, #8]             ; 02062ACC 080099e5
	cmp      r0, #0x600               ; 02062AD0 060c50e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062AD4 f88fbd08
	ldr      r1, [fp, #0xc]           ; 02062AD8 0c109be5
	ldrb     r0, [r1, #0x1c]          ; 02062ADC 1c00d1e5
	add      r0, r0, #1               ; 02062AE0 010080e2
	strb     r0, [r1, #0x1c]          ; 02062AE4 1c00c1e5
	ldr      r1, [fp, #0xc]           ; 02062AE8 0c109be5
	mov      r0, #1                   ; 02062AEC 0100a0e3
	strb     r0, [r1, #0x1e]          ; 02062AF0 1e00c1e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062AF4 f88fbde8
.loc_02062AF8:
	ldr      r0, [sb]                 ; 02062AF8 000099e5
	cmp      r0, #0                   ; 02062AFC 000050e3
	beq      .loc_02062B0C            ; 02062B00 0100000a
	bl       Sub_02062868             ; 02062B04 57ffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062B08 f88fbde8
.loc_02062B0C:
	ldr      r1, [fp, #0xc]           ; 02062B0C 0c109be5
	ldr      r0, [r1]                 ; 02062B10 000091e5
	cmp      r0, #1                   ; 02062B14 010050e3
	beq      .loc_02062B34            ; 02062B18 0500000a
	ldr      r1, [r1, #0x18]          ; 02062B1C 181091e5
	mov      r0, #0xc                 ; 02062B20 0c00a0e3
	mla      r0, r8, r0, r1           ; 02062B24 981020e0
	bl       Thunk_0205AB48           ; 02062B28 06e0ffeb
	cmp      r0, #0                   ; 02062B2C 000050e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062B30 f88fbd18
.loc_02062B34:
	ldr      r1, [fp, #0xc]           ; 02062B34 0c109be5
	ldrb     r0, [r1, #0x1c]          ; 02062B38 1c00d1e5
	add      r0, r0, #1               ; 02062B3C 010080e2
	strb     r0, [r1, #0x1c]          ; 02062B40 1c00c1e5
	ldr      r1, [fp, #0xc]           ; 02062B44 0c109be5
	mov      r0, #1                   ; 02062B48 0100a0e3
	strb     r0, [r1, #0x1e]          ; 02062B4C 1e00c1e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062B50 f88fbde8
	.word    0x02168F50          ; 02062B54


Sub_02062B58::
; References strings: "%c%c%c%c"
; Uses multiply instructions
; Contains a loop
; arm at 0x02062B58, 0x268 bytes
; calls: Thunk_0205AB48, Sub_02063344, Sub_0205B3B8, Sub_0201EB5C, Sub_0205AAA8, Sub_02037E90, Sub_0205B384, Sub_02004F8C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02062B58 f84f2de9
	sub      sp, sp, #0x28            ; 02062B5C 28d04de2
	mov      sb, r1                   ; 02062B60 0190a0e1
	ldr      r1, [sb]                 ; 02062B64 001099e5
	mov      r7, #0                   ; 02062B68 0070a0e3
	cmp      r1, #0                   ; 02062B6C 000051e3
	mov      sl, r0                   ; 02062B70 00a0a0e1
	mov      fp, r7                   ; 02062B74 07b0a0e1
	mov      r5, #1                   ; 02062B78 0150a0e3
	addne    sp, sp, #0x28            ; 02062B7C 28d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062B80 f88fbd18
	ldr      r4, [pc, #0x22c]         ; 02062B84 2c429fe5
	mov      r6, r7                   ; 02062B88 0760a0e1
	ldr      r1, [r4, #0xc]           ; 02062B8C 0c1094e5
	ldr      r0, [r1, #0x14]          ; 02062B90 140091e5
	cmp      r0, #0                   ; 02062B94 000050e3
	ble      .loc_02062D04            ; 02062B98 590000da
.loc_02062B9C:
	mov      r0, #0xc                 ; 02062B9C 0c00a0e3
	mul      r8, r6, r0               ; 02062BA0 960008e0
	ldr      r1, [r1, #0x18]          ; 02062BA4 181091e5
	add      r0, r1, r8               ; 02062BA8 080081e0
	bl       Thunk_0205AB48           ; 02062BAC e5dfffeb
	cmp      r0, #1                   ; 02062BB0 010050e3
	bne      .loc_02062C20            ; 02062BB4 1900001a
	bl       Sub_02063344             ; 02062BB8 e10100eb
	ldr      r1, [r4, #0xc]           ; 02062BBC 0c1094e5
	add      r2, sp, #0x11            ; 02062BC0 11208de2
	ldr      r1, [r1, #0x18]          ; 02062BC4 181091e5
	add      r1, r1, r8               ; 02062BC8 081081e0
	bl       Sub_0205B3B8             ; 02062BCC f9e1ffeb
	add      r0, sp, #0x11            ; 02062BD0 11008de2
	add      r1, sb, #0x8e            ; 02062BD4 8e1089e2
	bl       Sub_0201EB5C             ; 02062BD8 dfeffeeb
	cmp      r0, #0                   ; 02062BDC 000050e3
	bne      .loc_02062CF0            ; 02062BE0 4200001a
	ldr      r0, [r4, #0xc]           ; 02062BE4 0c0094e5
	ldr      r0, [r0, #0x18]          ; 02062BE8 180090e5
	add      r0, r0, r8               ; 02062BEC 080080e0
	bl       Sub_0205AAA8             ; 02062BF0 acdfffeb
	cmp      r0, #0                   ; 02062BF4 000050e3
	ldr      r1, [sb, #4]             ; 02062BF8 041099e5
	mov      r0, sl                   ; 02062BFC 0a00a0e1
	movne    fp, r5                   ; 02062C00 05b0a011
	bl       Sub_02037E90             ; 02062C04 a154ffeb
	ldr      r0, [r4, #0xc]           ; 02062C08 0c0094e5
	ldr      r1, [sb, #4]             ; 02062C0C 041099e5
	ldr      r0, [r0, #0x18]          ; 02062C10 180090e5
	add      r0, r0, r8               ; 02062C14 080080e0
	bl       Sub_0205B384             ; 02062C18 d9e1ffeb
	b        .loc_02062CEC            ; 02062C1C 320000ea
.loc_02062C20:
	ldr      r0, [r4, #0xc]           ; 02062C20 0c0094e5
	ldr      r0, [r0, #0x18]          ; 02062C24 180090e5
	add      r0, r0, r8               ; 02062C28 080080e0
	bl       Thunk_0205AB48           ; 02062C2C c5dfffeb
	cmp      r0, #3                   ; 02062C30 030050e3
	beq      .loc_02062C50            ; 02062C34 0500000a
	ldr      r0, [r4, #0xc]           ; 02062C38 0c0094e5
	ldr      r0, [r0, #0x18]          ; 02062C3C 180090e5
	add      r0, r0, r8               ; 02062C40 080080e0
	bl       Thunk_0205AB48           ; 02062C44 bfdfffeb
	cmp      r0, #2                   ; 02062C48 020050e3
	bne      .loc_02062CF0            ; 02062C4C 2700001a
.loc_02062C50:
	bl       Sub_02063344             ; 02062C50 bb0100eb
	ldr      r1, [r0, #0x24]          ; 02062C54 241090e5
	add      r0, sp, #0xc             ; 02062C58 0c008de2
	lsr      r2, r1, #0x10            ; 02062C5C 2128a0e1
	and      r2, r2, #0xff            ; 02062C60 ff2002e2
	str      r2, [sp]                 ; 02062C64 00208de5
	lsr      r2, r1, #8               ; 02062C68 2124a0e1
	and      r2, r2, #0xff            ; 02062C6C ff2002e2
	str      r2, [sp, #4]             ; 02062C70 04208de5
	and      r2, r1, #0xff            ; 02062C74 ff2001e2
	str      r2, [sp, #8]             ; 02062C78 08208de5
	lsr      r1, r1, #0x18            ; 02062C7C 211ca0e1
	and      r3, r1, #0xff            ; 02062C80 ff3001e2
	; string "%c%c%c%c"
	ldr      r2, [pc, #0x130]         ; 02062C84 30219fe5
	mov      r1, #5                   ; 02062C88 0510a0e3
	bl       Sub_02004F8C             ; 02062C8C be88feeb
	bl       Sub_02063344             ; 02062C90 ab0100eb
	ldr      r1, [r4, #0xc]           ; 02062C94 0c1094e5
	ldr      r1, [r1, #0x18]          ; 02062C98 181091e5
	add      r1, r1, r8               ; 02062C9C 081081e0
	bl       Sub_0205B260             ; 02062CA0 6ee1ffeb
	ldr      r1, [sb, #4]             ; 02062CA4 041099e5
	cmp      r1, r0                   ; 02062CA8 000051e1
	bne      .loc_02062CF0            ; 02062CAC 0f00001a
	add      r0, sp, #0xc             ; 02062CB0 0c008de2
	add      r1, sb, #0x97            ; 02062CB4 971089e2
	mov      r2, #4                   ; 02062CB8 0420a0e3
	bl       Strlen_0201C66C          ; 02062CBC 6ae6feeb
	cmp      r0, #0                   ; 02062CC0 000050e3
	bne      .loc_02062CF0            ; 02062CC4 0900001a
	ldr      r0, [r4, #0xc]           ; 02062CC8 0c0094e5
	ldr      r0, [r0, #0x18]          ; 02062CCC 180090e5
	add      r0, r0, r8               ; 02062CD0 080080e0
	bl       Sub_0205AAA8             ; 02062CD4 73dfffeb
	cmp      r0, #0                   ; 02062CD8 000050e3
	ldr      r1, [sb, #4]             ; 02062CDC 041099e5
	mov      r0, sl                   ; 02062CE0 0a00a0e1
	movne    fp, r5                   ; 02062CE4 05b0a011
	bl       Sub_02037E90             ; 02062CE8 6854ffeb
.loc_02062CEC:
	mov      r7, r5                   ; 02062CEC 0570a0e1
.loc_02062CF0:
	add      r6, r6, #1               ; 02062CF0 016086e2
	ldr      r1, [r4, #0xc]           ; 02062CF4 0c1094e5
	ldr      r0, [r1, #0x14]          ; 02062CF8 140091e5
	cmp      r6, r0                   ; 02062CFC 000056e1
	blt      .loc_02062B9C            ; 02062D00 a5ffffba
.loc_02062D04:
	cmp      r7, #0                   ; 02062D04 000057e3
	mov      r4, #1                   ; 02062D08 0140a0e3
	beq      .loc_02062DA4            ; 02062D0C 2400000a
	ldr      r0, [sb, #4]             ; 02062D10 040099e5
	bl       Sub_02062780             ; 02062D14 99feffeb
	ldr      r7, [pc, #0x98]          ; 02062D18 98709fe5
	ldr      r2, [sb, #4]             ; 02062D1C 042099e5
	ldr      r1, [r7, #0xc]           ; 02062D20 0c1097e5
	ldr      r0, [r1, #0x18]          ; 02062D24 180091e5
	ldr      r1, [r1, #0x14]          ; 02062D28 141091e5
	bl       Sub_02062658             ; 02062D2C 49feffeb
	mov      r5, r0                   ; 02062D30 0050a0e1
	mov      r0, #0xc                 ; 02062D34 0c00a0e3
	mul      r6, r5, r0               ; 02062D38 950006e0
	ldr      r1, [r7, #0xc]           ; 02062D3C 0c1097e5
	ldr      r0, [r1, #0x18]          ; 02062D40 180091e5
	mov      r1, r4                   ; 02062D44 0410a0e1
	add      r0, r0, r6               ; 02062D48 060080e0
	bl       Sub_0205ABBC             ; 02062D4C 9adfffeb
	ldr      r0, [r7, #0xc]           ; 02062D50 0c0097e5
	ldr      r0, [r0, #0x18]          ; 02062D54 180090e5
	add      r0, r0, r6               ; 02062D58 060080e0
	bl       Sub_0205AAA8             ; 02062D5C 51dfffeb
	cmp      r0, #0                   ; 02062D60 000050e3
	addeq    sp, sp, #0x28            ; 02062D64 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062D68 f88fbd08
	ldr      r0, [r7, #0xc]           ; 02062D6C 0c0097e5
	mov      r1, r4                   ; 02062D70 0410a0e1
	ldr      r0, [r0, #0x18]          ; 02062D74 180090e5
	add      r0, r0, r6               ; 02062D78 060080e0
	bl       Sub_0205ABEC             ; 02062D7C 9adfffeb
	cmp      fp, #0                   ; 02062D80 00005be3
	addne    sp, sp, #0x28            ; 02062D84 28d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062D88 f88fbd18
	mov      r0, r5                   ; 02062D8C 0500a0e1
	bl       Sub_0206211C             ; 02062D90 e1fcffeb
	ldr      r0, [r7, #0xc]           ; 02062D94 0c0097e5
	add      sp, sp, #0x28            ; 02062D98 28d08de2
	strb     r4, [r0, #0x1d]          ; 02062D9C 1d40c0e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062DA0 f88fbde8
.loc_02062DA4:
	ldr      r1, [sb, #4]             ; 02062DA4 041099e5
	mov      r0, sl                   ; 02062DA8 0a00a0e1
	bl       Sub_02037EE0             ; 02062DAC 4b54ffeb
	add      sp, sp, #0x28            ; 02062DB0 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062DB4 f88fbde8
	.word    0x02168F50          ; 02062DB8
	; ptr to string "%c%c%c%c"
	.word    0x0215143C          ; 02062DBC


Sub_02062DC0::
; Uses multiply instructions
; Contains a loop
; arm at 0x02062DC0, 0x1CC bytes
; calls: Thunk_0205AB48, Sub_02063344, Sub_0205B3B8, Sub_0201EB5C, Sub_0205B260, Sub_0205AAD8, Sub_0205B384, Sub_0205AB90 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02062DC0 f84f2de9
	sub      sp, sp, #0x18            ; 02062DC4 18d04de2
	mov      sl, r1                   ; 02062DC8 01a0a0e1
	ldr      r0, [sl]                 ; 02062DCC 00009ae5
	mov      r8, #0                   ; 02062DD0 0080a0e3
	cmp      r0, #0                   ; 02062DD4 000050e3
	mov      fp, r8                   ; 02062DD8 08b0a0e1
	mov      r5, #1                   ; 02062DDC 0150a0e3
	addne    sp, sp, #0x18            ; 02062DE0 18d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062DE4 f88fbd18
	ldr      r4, [pc, #0x198]         ; 02062DE8 98419fe5
	mov      r7, r8                   ; 02062DEC 0870a0e1
	ldr      r2, [r4, #0xc]           ; 02062DF0 0c2094e5
	ldr      r1, [r2, #0x14]          ; 02062DF4 141092e5
	cmp      r1, #0                   ; 02062DF8 000051e3
	ble      .loc_02062EF8            ; 02062DFC 3d0000da
	add      r6, sp, #0               ; 02062E00 00608de2
.loc_02062E04:
	mov      r0, #0xc                 ; 02062E04 0c00a0e3
	mul      sb, r7, r0               ; 02062E08 970009e0
	ldr      r0, [r2, #0x18]          ; 02062E0C 180092e5
	add      r0, r0, sb               ; 02062E10 090080e0
	bl       Thunk_0205AB48           ; 02062E14 4bdfffeb
	cmp      r0, #1                   ; 02062E18 010050e3
	bne      .loc_02062E50            ; 02062E1C 0b00001a
	bl       Sub_02063344             ; 02062E20 470100eb
	ldr      r1, [r4, #0xc]           ; 02062E24 0c1094e5
	mov      r2, r6                   ; 02062E28 0620a0e1
	ldr      r1, [r1, #0x18]          ; 02062E2C 181091e5
	add      r1, r1, sb               ; 02062E30 091081e0
	bl       Sub_0205B3B8             ; 02062E34 5fe1ffeb
	mov      r0, r6                   ; 02062E38 0600a0e1
	add      r1, sl, #0x8e            ; 02062E3C 8e108ae2
	bl       Sub_0201EB5C             ; 02062E40 45effeeb
	cmp      r0, #0                   ; 02062E44 000050e3
	bne      .loc_02062EE4            ; 02062E48 2500001a
	b        .loc_02062EBC            ; 02062E4C 1a0000ea
.loc_02062E50:
	ldr      r0, [r4, #0xc]           ; 02062E50 0c0094e5
	ldr      r0, [r0, #0x18]          ; 02062E54 180090e5
	add      r0, r0, sb               ; 02062E58 090080e0
	bl       Thunk_0205AB48           ; 02062E5C 39dfffeb
	cmp      r0, #3                   ; 02062E60 030050e3
	beq      .loc_02062E80            ; 02062E64 0500000a
	ldr      r0, [r4, #0xc]           ; 02062E68 0c0094e5
	ldr      r0, [r0, #0x18]          ; 02062E6C 180090e5
	add      r0, r0, sb               ; 02062E70 090080e0
	bl       Thunk_0205AB48           ; 02062E74 33dfffeb
	cmp      r0, #2                   ; 02062E78 020050e3
	bne      .loc_02062EE4            ; 02062E7C 1800001a
.loc_02062E80:
	bl       Sub_02063344             ; 02062E80 2f0100eb
	ldr      r1, [r4, #0xc]           ; 02062E84 0c1094e5
	ldr      r1, [r1, #0x18]          ; 02062E88 181091e5
	add      r1, r1, sb               ; 02062E8C 091081e0
	bl       Sub_0205B260             ; 02062E90 f2e0ffeb
	ldr      r1, [sl, #4]             ; 02062E94 04109ae5
	cmp      r1, r0                   ; 02062E98 000051e1
	bne      .loc_02062EE4            ; 02062E9C 1000001a
	ldr      r0, [r4, #0xc]           ; 02062EA0 0c0094e5
	ldr      r0, [r0, #0x18]          ; 02062EA4 180090e5
	add      r0, r0, sb               ; 02062EA8 090080e0
	bl       Sub_0205AAD8             ; 02062EAC 09dfffeb
	cmp      r0, #1                   ; 02062EB0 010050e3
	moveq    fp, r5                   ; 02062EB4 05b0a001
	beq      .loc_02062EE4            ; 02062EB8 0900000a
.loc_02062EBC:
	ldr      r0, [r4, #0xc]           ; 02062EBC 0c0094e5
	ldr      r1, [sl, #4]             ; 02062EC0 04109ae5
	ldr      r0, [r0, #0x18]          ; 02062EC4 180090e5
	add      r0, r0, sb               ; 02062EC8 090080e0
	bl       Sub_0205B384             ; 02062ECC 2ce1ffeb
	ldr      r0, [r4, #0xc]           ; 02062ED0 0c0094e5
	ldr      r0, [r0, #0x18]          ; 02062ED4 180090e5
	add      r0, r0, sb               ; 02062ED8 090080e0
	bl       Sub_0205AB90             ; 02062EDC 2bdfffeb
	mov      r8, r5                   ; 02062EE0 0580a0e1
.loc_02062EE4:
	ldr      r2, [r4, #0xc]           ; 02062EE4 0c2094e5
	add      r7, r7, #1               ; 02062EE8 017087e2
	ldr      r1, [r2, #0x14]          ; 02062EEC 141092e5
	cmp      r7, r1                   ; 02062EF0 010057e1
	blt      .loc_02062E04            ; 02062EF4 c2ffffba
.loc_02062EF8:
	cmp      r8, #0                   ; 02062EF8 000058e3
	mov      r4, #1                   ; 02062EFC 0140a0e3
	addeq    sp, sp, #0x18            ; 02062F00 18d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062F04 f88fbd08
	ldr      r0, [r2, #0x18]          ; 02062F08 180092e5
	ldr      r2, [sl, #4]             ; 02062F0C 04209ae5
	bl       Sub_02062658             ; 02062F10 d0fdffeb
	mov      r5, r0                   ; 02062F14 0050a0e1
	cmp      fp, #0                   ; 02062F18 00005be3
	bne      .loc_02062F74            ; 02062F1C 1400001a
	mov      r0, #0xc                 ; 02062F20 0c00a0e3
	ldr      r7, [pc, #0x5c]          ; 02062F24 5c709fe5
	mul      r6, r5, r0               ; 02062F28 950006e0
	ldr      r0, [r7, #0xc]           ; 02062F2C 0c0097e5
	mov      r1, r4                   ; 02062F30 0410a0e1
	ldr      r0, [r0, #0x18]          ; 02062F34 180090e5
	add      r0, r0, r6               ; 02062F38 060080e0
	bl       Sub_0205ABBC             ; 02062F3C 1edfffeb
	ldr      r0, [r7, #0xc]           ; 02062F40 0c0097e5
	ldr      r0, [r0, #0x18]          ; 02062F44 180090e5
	add      r0, r0, r6               ; 02062F48 060080e0
	bl       Sub_0205AAA8             ; 02062F4C d5deffeb
	cmp      r0, #0                   ; 02062F50 000050e3
	beq      .loc_02062F6C            ; 02062F54 0400000a
	ldr      r0, [r7, #0xc]           ; 02062F58 0c0097e5
	mov      r1, r4                   ; 02062F5C 0410a0e1
	ldr      r0, [r0, #0x18]          ; 02062F60 180090e5
	add      r0, r0, r6               ; 02062F64 060080e0
	bl       Sub_0205ABEC             ; 02062F68 1fdfffeb
.loc_02062F6C:
	mov      r0, r5                   ; 02062F6C 0500a0e1
	bl       Sub_0206211C             ; 02062F70 69fcffeb
.loc_02062F74:
	ldr      r0, [pc, #0xc]           ; 02062F74 0c009fe5
	ldr      r0, [r0, #0xc]           ; 02062F78 0c0090e5
	strb     r4, [r0, #0x1d]          ; 02062F7C 1d40c0e5
	add      sp, sp, #0x18            ; 02062F80 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062F84 f88fbde8
	.word    0x02168F50          ; 02062F88


Sub_02062F8C::
; Leaf function (calls nothing)
; arm at 0x02062F8C, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02062F8C 08009fe5
	ldr      r0, [r0, #0xc]           ; 02062F90 0c0090e5
	ldr      r0, [r0, #0x20]          ; 02062F94 200090e5
	bx       lr                       ; 02062F98 1eff2fe1
	.word    0x02168F50          ; 02062F9C


Sub_02062FA0::
; Leaf function (calls nothing)
; arm at 0x02062FA0, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02062FA0 08009fe5
	mov      r1, #1                   ; 02062FA4 0110a0e3
	str      r1, [r0, #0x10]          ; 02062FA8 101080e5
	bx       lr                       ; 02062FAC 1eff2fe1
	.word    0x02168F50          ; 02062FB0


Sub_02062FB4::
; Leaf function (calls nothing)
; arm at 0x02062FB4, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02062FB4 08009fe5
	mov      r1, #0                   ; 02062FB8 0010a0e3
	str      r1, [r0, #0x10]          ; 02062FBC 101080e5
	bx       lr                       ; 02062FC0 1eff2fe1
	.word    0x02168F50          ; 02062FC4


Sub_02062FC8::
; Uses multiply instructions
; Contains a loop
; arm at 0x02062FC8, 0x1D4 bytes
; calls: Sub_02061D08, Sub_02061338, Sub_02062510, Thunk_0205AB48, Sub_02063344, Sub_0205B260, Sub_0205AB10, Sub_0205ABBC ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02062FC8 f84f2de9
	ldr      r5, [pc, #0x1c4]         ; 02062FCC c4519fe5
	mov      sl, r1                   ; 02062FD0 01a0a0e1
	bl       Sub_02061D08             ; 02062FD4 4bfbffeb
	cmp      r0, #0                   ; 02062FD8 000050e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02062FDC f88fbd08
	ldr      r0, [r5, #0xc]           ; 02062FE0 0c0095e5
	ldr      r1, [r0, #0x5c]          ; 02062FE4 5c1090e5
	cmp      r1, #0                   ; 02062FE8 000051e3
	beq      .loc_02063008            ; 02062FEC 0500000a
	mov      r4, #0                   ; 02062FF0 0040a0e3
	mov      r2, r4                   ; 02062FF4 0420a0e1
	mov      r0, #4                   ; 02062FF8 0400a0e3
	bl       Sub_02061338             ; 02062FFC cdf8ffeb
	ldr      r0, [r5, #0xc]           ; 02063000 0c0095e5
	str      r4, [r0, #0x5c]          ; 02063004 5c4080e5
.loc_02063008:
	ldr      r0, [sl]                 ; 02063008 00009ae5
	cmp      r0, #0                   ; 0206300C 000050e3
	beq      .loc_0206301C            ; 02063010 0100000a
	bl       Sub_02062510             ; 02063014 3dfdffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02063018 f88fbde8
.loc_0206301C:
	ldr      r1, [r5, #0xc]           ; 0206301C 0c1095e5
	mov      sb, #0                   ; 02063020 0090a0e3
	ldr      r0, [r1, #0x14]          ; 02063024 140091e5
	cmp      r0, #0                   ; 02063028 000050e3
	ble      .loc_02063190            ; 0206302C 570000da
.loc_02063030:
	mov      r0, #0xc                 ; 02063030 0c00a0e3
	mul      r8, sb, r0               ; 02063034 990008e0
	ldr      r0, [r1, #0x18]          ; 02063038 180091e5
	add      r0, r0, r8               ; 0206303C 080080e0
	bl       Thunk_0205AB48           ; 02063040 c0deffeb
	cmp      r0, #3                   ; 02063044 030050e3
	bne      .loc_0206317C            ; 02063048 4b00001a
	ldr      r0, [sl, #4]             ; 0206304C 04009ae5
	mov      r6, #0                   ; 02063050 0060a0e3
	cmp      r0, #0                   ; 02063054 000050e3
	ble      .loc_0206310C            ; 02063058 2b0000da
	ldr      r4, [pc, #0x134]         ; 0206305C 34419fe5
	mov      r7, #0x1c                ; 02063060 1c70a0e3
.loc_02063064:
	bl       Sub_02063344             ; 02063064 b60000eb
	ldr      r1, [r4, #0xc]           ; 02063068 0c1094e5
	ldr      r1, [r1, #0x18]          ; 0206306C 181091e5
	add      r1, r1, r8               ; 02063070 081081e0
	bl       Sub_0205B260             ; 02063074 79e0ffeb
	mul      r1, r6, r7               ; 02063078 960701e0
	ldr      r2, [sl, #8]             ; 0206307C 08209ae5
	ldr      r1, [r2, r1]             ; 02063080 011092e7
	cmp      r1, r0                   ; 02063084 000051e1
	bne      .loc_020630FC            ; 02063088 1b00001a
	ldr      r0, [r4, #0xc]           ; 0206308C 0c0094e5
	ldr      r0, [r0, #0x18]          ; 02063090 180090e5
	add      r0, r0, r8               ; 02063094 080080e0
	bl       Sub_0205AB10             ; 02063098 9cdeffeb
	cmp      r0, #0                   ; 0206309C 000050e3
	bne      .loc_0206310C            ; 020630A0 1900001a
	mov      r0, #0xc                 ; 020630A4 0c00a0e3
	mov      fp, #1                   ; 020630A8 01b0a0e3
	ldr      r1, [r4, #0xc]           ; 020630AC 0c1094e5
	mul      r7, sb, r0               ; 020630B0 990007e0
	strb     fp, [r1, #0x1d]          ; 020630B4 1db0c1e5
	ldr      r0, [r4, #0xc]           ; 020630B8 0c0094e5
	mov      r1, fp                   ; 020630BC 0b10a0e1
	ldr      r0, [r0, #0x18]          ; 020630C0 180090e5
	add      r0, r0, r7               ; 020630C4 070080e0
	bl       Sub_0205ABBC             ; 020630C8 bbdeffeb
	ldr      r0, [r4, #0xc]           ; 020630CC 0c0094e5
	ldr      r0, [r0, #0x18]          ; 020630D0 180090e5
	add      r0, r0, r7               ; 020630D4 070080e0
	bl       Sub_0205AAA8             ; 020630D8 72deffeb
	cmp      r0, #0                   ; 020630DC 000050e3
	beq      .loc_0206310C            ; 020630E0 0900000a
	ldr      r0, [r4, #0xc]           ; 020630E4 0c0094e5
	mov      r1, fp                   ; 020630E8 0b10a0e1
	ldr      r0, [r0, #0x18]          ; 020630EC 180090e5
	add      r0, r0, r8               ; 020630F0 080080e0
	bl       Sub_0205ABEC             ; 020630F4 bcdeffeb
	b        .loc_0206310C            ; 020630F8 030000ea
.loc_020630FC:
	ldr      r0, [sl, #4]             ; 020630FC 04009ae5
	add      r6, r6, #1               ; 02063100 016086e2
	cmp      r6, r0                   ; 02063104 000056e1
	blt      .loc_02063064            ; 02063108 d5ffffba
.loc_0206310C:
	ldr      r0, [sl, #4]             ; 0206310C 04009ae5
	cmp      r6, r0                   ; 02063110 000056e1
	bne      .loc_02063150            ; 02063114 0d00001a
	ldr      r0, [r5, #0xc]           ; 02063118 0c0095e5
	ldr      r0, [r0, #0x18]          ; 0206311C 180090e5
	add      r0, r0, r8               ; 02063120 080080e0
	bl       Sub_0205AB10             ; 02063124 79deffeb
	cmp      r0, #1                   ; 02063128 010050e3
	bne      .loc_02063150            ; 0206312C 0700001a
	ldr      r0, [r5, #0xc]           ; 02063130 0c0095e5
	mov      r1, #1                   ; 02063134 0110a0e3
	strb     r1, [r0, #0x1d]          ; 02063138 1d10c0e5
	ldr      r0, [r5, #0xc]           ; 0206313C 0c0095e5
	mov      r1, #0                   ; 02063140 0010a0e3
	ldr      r0, [r0, #0x18]          ; 02063144 180090e5
	add      r0, r0, r8               ; 02063148 080080e0
	bl       Sub_0205ABBC             ; 0206314C 9adeffeb
.loc_02063150:
	ldr      r0, [r5, #0xc]           ; 02063150 0c0095e5
	ldr      r0, [r0, #0x18]          ; 02063154 180090e5
	add      r0, r0, r8               ; 02063158 080080e0
	bl       Sub_0205AAA8             ; 0206315C 51deffeb
	cmp      r0, #0                   ; 02063160 000050e3
	beq      .loc_0206317C            ; 02063164 0400000a
	ldr      r0, [r5, #0xc]           ; 02063168 0c0095e5
	mov      r1, #1                   ; 0206316C 0110a0e3
	ldr      r0, [r0, #0x18]          ; 02063170 180090e5
	add      r0, r0, r8               ; 02063174 080080e0
	bl       Sub_0205ABEC             ; 02063178 9bdeffeb
.loc_0206317C:
	ldr      r1, [r5, #0xc]           ; 0206317C 0c1095e5
	add      sb, sb, #1               ; 02063180 019089e2
	ldr      r0, [r1, #0x14]          ; 02063184 140091e5
	cmp      sb, r0                   ; 02063188 000059e1
	blt      .loc_02063030            ; 0206318C a7ffffba
.loc_02063190:
	bl       Sub_02062510             ; 02063190 defcffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02063194 f88fbde8
	.word    0x02168F50          ; 02063198


Sub_0206319C::
; General logic (not yet identified)
; arm at 0x0206319C, 0x84 bytes
; calls: MiCpuFill8, Sub_0205C5C4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0206319C f0412de9
	ldr      r7, [pc, #0x74]          ; 020631A0 74709fe5
	mov      r4, #0                   ; 020631A4 0040a0e3
	mov      r6, r1                   ; 020631A8 0160a0e1
	mov      r8, r2                   ; 020631AC 0280a0e1
	mov      r1, r4                   ; 020631B0 0410a0e1
	str      r0, [r7]                 ; 020631B4 000087e5
	mov      r2, #0x260               ; 020631B8 262ea0e3
	mov      r5, r3                   ; 020631BC 0350a0e1
	bl       MiCpuFill8               ; 020631C0 7093feeb
	ldr      r0, [r7]                 ; 020631C4 000097e5
	ldr      ip, [sp, #0x18]          ; 020631C8 18c09de5
	str      r8, [r0]                 ; 020631CC 008080e5
	ldr      r0, [r7]                 ; 020631D0 000097e5
	ldr      r3, [sp, #0x1c]          ; 020631D4 1c309de5
	str      r4, [r0, #4]             ; 020631D8 044080e5
	ldr      r0, [r7]                 ; 020631DC 000097e5
	ldr      r2, [sp, #0x20]          ; 020631E0 20209de5
	str      r5, [r0, #8]             ; 020631E4 085080e5
	ldr      r0, [r7]                 ; 020631E8 000097e5
	ldr      r1, [sp, #0x24]          ; 020631EC 24109de5
	str      ip, [r0, #0xc]           ; 020631F0 0cc080e5
	ldr      r0, [r7]                 ; 020631F4 000097e5
	str      r3, [r0, #0x10]          ; 020631F8 103080e5
	ldr      r0, [r7]                 ; 020631FC 000097e5
	str      r2, [r0, #0x14]          ; 02063200 142080e5
	ldr      r0, [r7]                 ; 02063204 000097e5
	str      r1, [r0, #0x18]          ; 02063208 181080e5
	ldr      r0, [r7]                 ; 0206320C 000097e5
	str      r6, [r0, #0x1c]          ; 02063210 1c6080e5
	bl       Sub_0205C5C4             ; 02063214 eae4ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02063218 f081bde8
	.word    0x02168F64          ; 0206321C


Sub_02063220::
; General logic (not yet identified)
; arm at 0x02063220, 0x38 bytes
; calls: Sub_0206369C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02063220 08402de9
	bl       Sub_0206369C             ; 02063224 1c0100eb
	cmp      r0, #0                   ; 02063228 000050e3
	moveq    r0, #0                   ; 0206322C 0000a003
	popeq    {r3, pc}                 ; 02063230 0880bd08
	ldr      r1, [pc, #0x18]          ; 02063234 18109fe5
	mov      r0, #1                   ; 02063238 0100a0e3
	ldr      r3, [r1]                 ; 0206323C 003091e5
	mov      r2, #0                   ; 02063240 0020a0e3
	str      r0, [r3, #4]             ; 02063244 040083e5
	ldr      r1, [r1]                 ; 02063248 001091e5
	str      r2, [r1, #0x30]          ; 0206324C 302081e5
	pop      {r3, pc}                 ; 02063250 0880bde8
	.word    0x02168F64          ; 02063254


Sub_02063258::
; General logic (not yet identified)
; arm at 0x02063258, 0xEC bytes
; calls: Sub_020610C0, Sub_020637E0, Sub_02037968, OsGetTick, Thunk_02023F00, Sub_02063360
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02063258 38402de9
	ldr      r4, [pc, #0xd0]          ; 0206325C d0409fe5
	ldr      r0, [r4]                 ; 02063260 000094e5
	cmp      r0, #0                   ; 02063264 000050e3
	popeq    {r3, r4, r5, pc}         ; 02063268 3880bd08
	bl       Sub_020610C0             ; 0206326C 93f7ffeb
	cmp      r0, #0                   ; 02063270 000050e3
	popne    {r3, r4, r5, pc}         ; 02063274 3880bd18
	ldr      r1, [r4]                 ; 02063278 001094e5
	ldr      r0, [r1, #4]             ; 0206327C 040091e5
	cmp      r0, #5                   ; 02063280 050050e3
	addls    pc, pc, r0, lsl #2       ; 02063284 00f18f90
	pop      {r3, r4, r5, pc}         ; 02063288 3880bde8
.loc_0206328C:
	pop      {r3, r4, r5, pc}         ; 0206328C 3880bde8
.loc_02063290:
	b        .loc_020632A4            ; 02063290 030000ea
.loc_02063294:
	b        .loc_020632AC            ; 02063294 040000ea
.loc_02063298:
	b        .loc_020632AC            ; 02063298 030000ea
.loc_0206329C:
	b        .loc_020632AC            ; 0206329C 020000ea
.loc_020632A0:
	pop      {r3, r4, r5, pc}         ; 020632A0 3880bde8
.loc_020632A4:
	bl       Sub_020637E0             ; 020632A4 4d0100eb
	pop      {r3, r4, r5, pc}         ; 020632A8 3880bde8
.loc_020632AC:
	ldr      r0, [r1]                 ; 020632AC 000091e5
	cmp      r0, #0                   ; 020632B0 000050e3
	ldrne    r1, [r0]                 ; 020632B4 00109015
	cmpne    r1, #0                   ; 020632B8 00005113
	beq      .loc_020632C4            ; 020632BC 0000000a
	bl       Sub_02037968             ; 020632C0 a851ffeb
.loc_020632C4:
	ldr      r4, [pc, #0x68]          ; 020632C4 68409fe5
	ldr      r0, [r4]                 ; 020632C8 000094e5
	ldr      r0, [r0, #0x30]          ; 020632CC 300090e5
	cmp      r0, #0                   ; 020632D0 000050e3
	popeq    {r3, r4, r5, pc}         ; 020632D4 3880bd08
	bl       OsGetTick                ; 020632D8 d78dfeeb
	ldr      r3, [r4]                 ; 020632DC 003094e5
	mov      r5, #0                   ; 020632E0 0050a0e3
	ldr      r2, [r3, #0x34]          ; 020632E4 342093e5
	ldr      r3, [r3, #0x38]          ; 020632E8 383093e5
	subs     ip, r0, r2               ; 020632EC 02c050e0
	sbc      r0, r1, r3               ; 020632F0 0300c1e0
	lsl      r1, r0, #6               ; 020632F4 0013a0e1
	ldr      r2, [pc, #0x38]          ; 020632F8 38209fe5
	mov      r3, r5                   ; 020632FC 0530a0e1
	orr      r1, r1, ip, lsr #26      ; 02063300 2c1d81e1
	lsl      r0, ip, #6               ; 02063304 0c03a0e1
	bl       Thunk_02023F00           ; 02063308 fc02ffeb
	ldr      r2, [pc, #0x28]          ; 0206330C 28209fe5
	cmp      r1, #0                   ; 02063310 000051e3
	cmpeq    r0, r2                   ; 02063314 02005001
	popls    {r3, r4, r5, pc}         ; 02063318 3880bd98
	ldr      r1, [pc, #0x1c]          ; 0206331C 1c109fe5
	mov      r0, #6                   ; 02063320 0600a0e3
	bl       Sub_02063360             ; 02063324 0d0000eb
	ldr      r0, [r4]                 ; 02063328 000094e5
	str      r5, [r0, #0x30]          ; 0206332C 305080e5
	pop      {r3, r4, r5, pc}         ; 02063330 3880bde8
	.word    0x02168F64          ; 02063334
	.word    0x000082EA          ; 02063338
	.word    0x0000EA60          ; 0206333C
	.word    0xFFFF1172          ; 02063340


Sub_02063344::
; Leaf function (calls nothing)
; arm at 0x02063344, 0x1C bytes
; called from 9 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02063344 10009fe5
	ldr      r0, [r0]                 ; 02063348 000090e5
	cmp      r0, #0                   ; 0206334C 000050e3
	ldrne    r0, [r0, #0x1c]          ; 02063350 1c009015
	moveq    r0, #0                   ; 02063354 0000a003
	bx       lr                       ; 02063358 1eff2fe1
	.word    0x02168F64          ; 0206335C


Sub_02063360::
; General logic (not yet identified)
; arm at 0x02063360, 0x4C bytes
; calls: Sub_020610DC, Sub_020633D4
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02063360 38402de9
	ldr      r4, [pc, #0x3c]          ; 02063364 3c409fe5
	mov      r5, r0                   ; 02063368 0050a0e1
	ldr      r2, [r4]                 ; 0206336C 002094e5
	cmp      r2, #0                   ; 02063370 000052e3
	cmpne    r5, #0                   ; 02063374 00005513
	popeq    {r3, r4, r5, pc}         ; 02063378 3880bd08
	bl       Sub_020610DC             ; 0206337C 56f7ffeb
	ldr      r0, [r4]                 ; 02063380 000094e5
	ldr      r3, [r0, #0x14]          ; 02063384 143090e5
	cmp      r3, #0                   ; 02063388 000053e3
	beq      .loc_020633A0            ; 0206338C 0300000a
	ldr      r2, [r0, #0x18]          ; 02063390 182090e5
	mov      r0, r5                   ; 02063394 0500a0e1
	mov      r1, #0                   ; 02063398 0010a0e3
	blx      r3                       ; 0206339C 33ff2fe1
.loc_020633A0:
	bl       Sub_020633D4             ; 020633A0 0b0000eb
	pop      {r3, r4, r5, pc}         ; 020633A4 3880bde8
	.word    0x02168F64          ; 020633A8


Sub_020633AC::
; General logic (not yet identified)
; arm at 0x020633AC, 0x28 bytes
; calls: Thunk_0205C504, Sub_0205C438
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020633AC 08402de9
	bl       Thunk_0205C504           ; 020633B0 53e4ffeb
	cmp      r0, #0                   ; 020633B4 000050e3
	bne      .loc_020633C0            ; 020633B8 0000001a
	bl       Sub_0205C438             ; 020633BC 1de4ffeb
.loc_020633C0:
	ldr      r0, [pc, #8]             ; 020633C0 08009fe5
	mov      r1, #0                   ; 020633C4 0010a0e3
	str      r1, [r0]                 ; 020633C8 001080e5
	pop      {r3, pc}                 ; 020633CC 0880bde8
	.word    0x02168F64          ; 020633D0


Sub_020633D4::
; General logic (not yet identified)
; arm at 0x020633D4, 0x34 bytes
; calls: Thunk_0205C588
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020633D4 10402de9
	ldr      r4, [pc, #0x24]          ; 020633D8 24409fe5
	ldr      r0, [r4]                 ; 020633DC 000094e5
	cmp      r0, #0                   ; 020633E0 000050e3
	popeq    {r4, pc}                 ; 020633E4 1080bd08
	bl       Thunk_0205C588           ; 020633E8 66e4ffeb
	ldr      r0, [r4]                 ; 020633EC 000094e5
	mov      r1, #0                   ; 020633F0 0010a0e3
	str      r1, [r0, #4]             ; 020633F4 041080e5
	ldr      r0, [r4]                 ; 020633F8 000094e5
	str      r1, [r0, #0x30]          ; 020633FC 301080e5
	pop      {r4, pc}                 ; 02063400 1080bde8
	.word    0x02168F64          ; 02063404


Sub_02063408::
; General logic (not yet identified)
; arm at 0x02063408, 0x74 bytes
; calls: Sub_02063360
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02063408 10402de9
	movs     r4, r0                   ; 0206340C 0040b0e1
	moveq    r0, #0                   ; 02063410 0000a003
	popeq    {r4, pc}                 ; 02063414 1080bd08
	cmp      r4, #4                   ; 02063418 040054e3
	addls    pc, pc, r4, lsl #2       ; 0206341C 04f18f90
	b        .loc_02063464            ; 02063420 0f0000ea
.loc_02063424:
	b        .loc_02063464            ; 02063424 0e0000ea
.loc_02063428:
	b        .loc_02063438            ; 02063428 020000ea
.loc_0206342C:
	b        .loc_02063444            ; 0206342C 040000ea
.loc_02063430:
	b        .loc_02063450            ; 02063430 060000ea
.loc_02063434:
	b        .loc_0206345C            ; 02063434 080000ea
.loc_02063438:
	mov      r0, #9                   ; 02063438 0900a0e3
	sub      r2, r0, #0xa             ; 0206343C 0a2040e2
	b        .loc_02063464            ; 02063440 070000ea
.loc_02063444:
	mov      r0, #9                   ; 02063444 0900a0e3
	sub      r2, r0, #0xb             ; 02063448 0b2040e2
	b        .loc_02063464            ; 0206344C 040000ea
.loc_02063450:
	mov      r0, #6                   ; 02063450 0600a0e3
	sub      r2, r0, #0x10            ; 02063454 102040e2
	b        .loc_02063464            ; 02063458 010000ea
.loc_0206345C:
	mov      r0, #6                   ; 0206345C 0600a0e3
	sub      r2, r0, #0x1a            ; 02063460 1a2040e2
.loc_02063464:
	ldr      r1, [pc, #0xc]           ; 02063464 0c109fe5
	add      r1, r2, r1               ; 02063468 011082e0
	bl       Sub_02063360             ; 0206346C bbffffeb
	mov      r0, r4                   ; 02063470 0400a0e1
	pop      {r4, pc}                 ; 02063474 1080bde8
	.word    0xFFFF11B8          ; 02063478


Format_0206347C::
; References strings: "%s:%016llu"
; arm at 0x0206347C, 0x1B8 bytes, class: format
; calls: Thunk_02070D84, Thunk_02070D78, Sub_02004F8C, Sub_02037CC4, Sub_02063408, Sub_0205C594, Memcpy_0205ADA4, Sub_02070D90 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0206347C f0432de9
	sub      sp, sp, #0x5c            ; 02063480 5cd04de2
	ldr      r7, [pc, #0x194]         ; 02063484 94719fe5
	mov      r4, #0                   ; 02063488 0040a0e3
	ldr      r2, [r7]                 ; 0206348C 002097e5
	mov      r6, r0                   ; 02063490 0060a0e1
	mov      r5, r1                   ; 02063494 0150a0e1
	str      r4, [r2, #0x30]          ; 02063498 304082e5
	bl       Thunk_02070D84           ; 0206349C 383600eb
	mov      r8, r0                   ; 020634A0 0080a0e1
	bl       Thunk_02070D78           ; 020634A4 333600eb
	mov      r3, r8                   ; 020634A8 0830a0e1
	stm      sp, {r0, r1}             ; 020634AC 03008de8
	add      r8, sp, #0x3b            ; 020634B0 3b808de2
	; string "%s:%016llu"
	ldr      r2, [pc, #0x168]         ; 020634B4 68219fe5
	mov      r1, #0x1f                ; 020634B8 1f10a0e3
	mov      r0, r8                   ; 020634BC 0800a0e1
	bl       Sub_02004F8C             ; 020634C0 b186feeb
	ldr      sb, [pc, #0x15c]         ; 020634C4 5c919fe5
	mov      r2, r8                   ; 020634C8 0820a0e1
	mov      r0, r6                   ; 020634CC 0600a0e1
	mov      r1, sb                   ; 020634D0 0910a0e1
	bl       Sub_02037CC4             ; 020634D4 fa51ffeb
	bl       Sub_02063408             ; 020634D8 caffffeb
	cmp      r0, #0                   ; 020634DC 000050e3
	addne    sp, sp, #0x5c            ; 020634E0 5cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 020634E4 f083bd18
	bl       Sub_0205C594             ; 020634E8 29e4ffeb
	add      r8, sp, #8               ; 020634EC 08808de2
	mov      r2, #0x2b                ; 020634F0 2b20a0e3
	mov      r3, r8                   ; 020634F4 0830a0e1
	bl       Memcpy_0205ADA4          ; 020634F8 29deffeb
	mov      r0, r6                   ; 020634FC 0600a0e1
	mov      r2, r8                   ; 02063500 0820a0e1
	add      r1, sb, #0x13            ; 02063504 131089e2
	bl       Sub_02037CC4             ; 02063508 ed51ffeb
	bl       Sub_02063408             ; 0206350C bdffffeb
	cmp      r0, #0                   ; 02063510 000050e3
	addne    sp, sp, #0x5c            ; 02063514 5cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 02063518 f083bd18
	bl       Sub_02070D90             ; 0206351C 1b3600eb
	mov      r2, r0                   ; 02063520 0020a0e1
	mov      r0, r6                   ; 02063524 0600a0e1
	add      r1, sb, #4               ; 02063528 041089e2
	bl       Sub_02037CC4             ; 0206352C e451ffeb
	bl       Sub_02063408             ; 02063530 b4ffffeb
	cmp      r0, #0                   ; 02063534 000050e3
	addne    sp, sp, #0x5c            ; 02063538 5cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0206353C f083bd18
	ldr      r0, [r5]                 ; 02063540 000095e5
	cmp      r0, #0                   ; 02063544 000050e3
	bne      .loc_02063614            ; 02063548 3100001a
	ldr      r2, [r7]                 ; 0206354C 002097e5
	ldr      r0, [r2, #4]             ; 02063550 040092e5
	cmp      r0, #2                   ; 02063554 020050e3
	bne      .loc_020635E0            ; 02063558 2000001a
	ldr      r1, [r2, #0x1c]          ; 0206355C 1c1092e5
	ldr      r0, [r5, #4]             ; 02063560 040095e5
	ldr      r1, [r1, #0x1c]          ; 02063564 1c1091e5
	cmp      r1, r0                   ; 02063568 000051e1
	bne      .loc_020635CC            ; 0206356C 1600001a
	mov      r1, #5                   ; 02063570 0510a0e3
	mov      r0, #1                   ; 02063574 0100a0e3
	str      r1, [r2, #4]             ; 02063578 041082e5
	bl       Sub_020680A0             ; 0206357C c71200eb
	bl       Sub_02063408             ; 02063580 a0ffffeb
	cmp      r0, #0                   ; 02063584 000050e3
	addne    sp, sp, #0x5c            ; 02063588 5cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0206358C f083bd18
	ldr      r0, [r7]                 ; 02063590 000097e5
	ldr      r1, [r5, #4]             ; 02063594 041095e5
	ldr      r2, [r0, #0x18]          ; 02063598 182090e5
	ldr      r3, [r0, #0x14]          ; 0206359C 143090e5
	mov      r0, r4                   ; 020635A0 0400a0e1
	blx      r3                       ; 020635A4 33ff2fe1
	bl       Sub_0206484C             ; 020635A8 a70400eb
	cmp      r0, #0                   ; 020635AC 000050e3
	addne    sp, sp, #0x5c            ; 020635B0 5cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 020635B4 f083bd18
	ldr      r0, [r5, #4]             ; 020635B8 040095e5
	bl       Sub_0206F900             ; 020635BC cf3000eb
	bl       WifiNet_0206F914         ; 020635C0 d33000eb
	add      sp, sp, #0x5c            ; 020635C4 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020635C8 f083bde8
.loc_020635CC:
	ldr      r1, [pc, #0x58]          ; 020635CC 58109fe5
	mov      r0, #6                   ; 020635D0 0600a0e3
	bl       Sub_02063360             ; 020635D4 61ffffeb
	add      sp, sp, #0x5c            ; 020635D8 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020635DC f083bde8
.loc_020635E0:
	cmp      r0, #3                   ; 020635E0 030050e3
	addne    sp, sp, #0x5c            ; 020635E4 5cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 020635E8 f083bd18
	; func pointer
	ldr      r1, [pc, #0x3c]          ; 020635EC 3c109fe5
	mov      r0, r6                   ; 020635F0 0600a0e1
	stm      sp, {r1, r4}             ; 020635F4 12008de8
	ldr      r1, [r5, #4]             ; 020635F8 041095e5
	mov      r2, r4                   ; 020635FC 0420a0e1
	mov      r3, r4                   ; 02063600 0430a0e1
	bl       Sub_02037BE8             ; 02063604 7751ffeb
	bl       Sub_02063408             ; 02063608 7effffeb
	add      sp, sp, #0x5c            ; 0206360C 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02063610 f083bde8
.loc_02063614:
	bl       Sub_02063408             ; 02063614 7bffffeb
	add      sp, sp, #0x5c            ; 02063618 5cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0206361C f083bde8
	.word    0x02168F64          ; 02063620
	; ptr to string "%s:%016llu"
	.word    0x02151448          ; 02063624
	.word    0x00000704          ; 02063628
	.word    0xFFFF15A0          ; 0206362C
	; func pointer -> Sub_0206389C
	.word    0x0206389C          ; 02063630


Timer_02063634::
; General logic (not yet identified)
; arm at 0x02063634, 0x68 bytes, class: timer
; calls: OsGetTick, Sub_020379E0, Sub_02063408
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02063634 78402de9
	sub      sp, sp, #0xc             ; 02063638 0cd04de2
	mov      r6, r0                   ; 0206363C 0060a0e1
	mov      r5, r1                   ; 02063640 0150a0e1
	bl       OsGetTick                ; 02063644 fc8cfeeb
	ldr      r4, [pc, #0x48]          ; 02063648 48409fe5
	mov      r3, #1                   ; 0206364C 0130a0e3
	ldr      ip, [r4]                 ; 02063650 00c094e5
	mov      r2, #0                   ; 02063654 0020a0e3
	str      r0, [ip, #0x34]          ; 02063658 34008ce5
	str      r1, [ip, #0x38]          ; 0206365C 38108ce5
	str      r3, [ip, #0x30]          ; 02063660 30308ce5
	ldr      ip, [r4]                 ; 02063664 00c094e5
	stm      sp, {r2, r6}             ; 02063668 44008de8
	str      r2, [sp, #8]             ; 0206366C 08208de5
	ldr      r0, [ip]                 ; 02063670 00009ce5
	add      r1, ip, #0x48            ; 02063674 48108ce2
	add      r2, ip, #0x148           ; 02063678 522f8ce2
	bl       Sub_020379E0             ; 0206367C d750ffeb
	bl       Sub_02063408             ; 02063680 60ffffeb
	cmp      r0, #0                   ; 02063684 000050e3
	ldreq    r0, [r4]                 ; 02063688 00009405
	streq    r5, [r0, #4]             ; 0206368C 04508005
	add      sp, sp, #0xc             ; 02063690 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02063694 7880bde8
	.word    0x02168F64          ; 02063698


Sub_0206369C::
; Uses multiply instructions
; arm at 0x0206369C, 0x144 bytes
; calls: Thunk_0205B064, Format_0205AE10, Sub_0205AA00, Sub_0205B04C, Sub_0205AFE0, Sub_0205AF24, OsGetTick, Thunk_0205AA6C ...
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0206369C 10402de9
	sub      sp, sp, #8               ; 020636A0 08d04de2
	ldr      r4, [pc, #0x11c]         ; 020636A4 1c419fe5
	ldr      r0, [r4]                 ; 020636A8 000094e5
	ldr      r0, [r0, #0x1c]          ; 020636AC 1c0090e5
	bl       Thunk_0205B064           ; 020636B0 6bdeffeb
	cmp      r0, #0                   ; 020636B4 000050e3
	beq      .loc_020636F0            ; 020636B8 0c00000a
	ldr      r1, [r4]                 ; 020636BC 001094e5
	ldr      r0, [r1, #0x1c]          ; 020636C0 1c0091e5
	add      r2, r1, #0x248           ; 020636C4 922f81e2
	ldr      r1, [r0, #0x24]          ; 020636C8 241090e5
	add      r0, r0, #0x10            ; 020636CC 100080e2
	bl       Format_0205AE10          ; 020636D0 ceddffeb
	ldr      r0, [r4]                 ; 020636D4 000094e5
	ldr      r0, [r0, #0x1c]          ; 020636D8 1c0090e5
	add      r0, r0, #0x10            ; 020636DC 100080e2
	bl       Sub_0205AA00             ; 020636E0 c6dcffeb
	mov      r2, r0                   ; 020636E4 0020a0e1
	mov      r3, r1                   ; 020636E8 0130a0e1
	b        .loc_02063798            ; 020636EC 290000ea
.loc_020636F0:
	ldr      r0, [r4]                 ; 020636F0 000094e5
	add      r0, r0, #0x3c            ; 020636F4 3c0080e2
	bl       Sub_0205B04C             ; 020636F8 53deffeb
	cmp      r0, #0                   ; 020636FC 000050e3
	bne      .loc_02063748            ; 02063700 1000001a
	ldr      r0, [r4]                 ; 02063704 000094e5
	ldr      r0, [r0, #0x1c]          ; 02063708 1c0090e5
	add      r0, r0, #4               ; 0206370C 040080e2
	bl       Sub_0205AFE0             ; 02063710 32deffeb
	cmp      r0, #0                   ; 02063714 000050e3
	beq      .loc_02063738            ; 02063718 0600000a
	ldr      r1, [r4]                 ; 0206371C 001094e5
	ldr      r0, [r1, #0x1c]          ; 02063720 1c0091e5
	add      r3, r1, #0x3c            ; 02063724 3c3081e2
	add      r0, r0, #4               ; 02063728 040080e2
	ldm      r0, {r0, r1, r2}         ; 0206372C 070090e8
	stm      r3, {r0, r1, r2}         ; 02063730 070083e8
	b        .loc_02063778            ; 02063734 0f0000ea
.loc_02063738:
	ldr      r0, [r4]                 ; 02063738 000094e5
	add      r0, r0, #0x3c            ; 0206373C 3c0080e2
	bl       Sub_0205AF24             ; 02063740 f7ddffeb
	b        .loc_02063778            ; 02063744 0b0000ea
.loc_02063748:
	bl       OsGetTick                ; 02063748 bb8cfeeb
	ldr      r2, [pc, #0x78]          ; 0206374C 78209fe5
	ldr      r3, [pc, #0x78]          ; 02063750 78309fe5
	umull    lr, ip, r0, r2           ; 02063754 90e28ce0
	mla      ip, r0, r3, ip           ; 02063758 90c32ce0
	ldr      r0, [pc, #0x70]          ; 0206375C 70009fe5
	mla      ip, r1, r2, ip           ; 02063760 91c22ce0
	adds     r0, lr, r0               ; 02063764 00009ee0
	ldr      r3, [r4]                 ; 02063768 003094e5
	adc      r1, ip, #0               ; 0206376C 0010ace2
	add      r0, r3, #0x3c            ; 02063770 3c0083e2
	bl       Thunk_0205AA6C           ; 02063774 bcdcffeb
.loc_02063778:
	ldr      r0, [pc, #0x48]          ; 02063778 48009fe5
	ldr      r2, [r0]                 ; 0206377C 002090e5
	ldr      r1, [r2, #0xc]           ; 02063780 0c1092e5
	add      r0, r2, #0x3c            ; 02063784 3c0082e2
	add      r2, r2, #0x248           ; 02063788 922f82e2
	bl       Format_0205AE10          ; 0206378C 9fddffeb
	mov      r2, #0                   ; 02063790 0020a0e3
	mov      r3, r2                   ; 02063794 0230a0e1
.loc_02063798:
	ldr      r0, [pc, #0x28]          ; 02063798 28009fe5
	; func pointer
	ldr      r1, [pc, #0x34]          ; 0206379C 34109fe5
	ldr      r4, [r0]                 ; 020637A0 004090e5
	; func pointer
	ldr      r0, [pc, #0x30]          ; 020637A4 30009fe5
	str      r1, [sp]                 ; 020637A8 00108de5
	str      r0, [sp, #4]             ; 020637AC 04008de5
	add      r1, r4, #0x51            ; 020637B0 511084e2
	ldr      r0, [r4, #0x10]          ; 020637B4 100094e5
	add      r1, r1, #0x200           ; 020637B8 021c81e2
	bl       Sub_0205C3A8             ; 020637BC f9e2ffeb
	add      sp, sp, #8               ; 020637C0 08d08de2
	pop      {r4, pc}                 ; 020637C4 1080bde8
	.word    0x02168F64          ; 020637C8
	.word    0x6C078965          ; 020637CC
	.word    0x5D588B65          ; 020637D0
	.word    0x00269EC3          ; 020637D4
	; func pointer -> Thunk_020612F4
	.word    0x020612F4          ; 020637D8
	; func pointer -> Sub_02061338
	.word    0x02061338          ; 020637DC


Sub_020637E0::
; General logic (not yet identified)
; arm at 0x020637E0, 0xBC bytes
; calls: Sub_0205C448, Thunk_0205C504, Thunk_0205C514, Sub_0205C534, Thunk_0205C588, Thunk_0205B064, Timer_02063634, Sub_0205C594 ...
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020637E0 10402de9
	bl       Sub_0205C448             ; 020637E4 17e3ffeb
	bl       Thunk_0205C504           ; 020637E8 45e3ffeb
	cmp      r0, #0                   ; 020637EC 000050e3
	popeq    {r4, pc}                 ; 020637F0 1080bd08
	bl       Thunk_0205C514           ; 020637F4 46e3ffeb
	cmp      r0, #0                   ; 020637F8 000050e3
	beq      .loc_02063864            ; 020637FC 1800000a
	ldr      r4, [pc, #0x88]          ; 02063800 88409fe5
	ldr      r1, [r4]                 ; 02063804 001094e5
	add      r0, r1, #0x48            ; 02063808 480081e2
	add      r1, r1, #0x148           ; 0206380C 521f81e2
	bl       Sub_0205C534             ; 02063810 47e3ffeb
	bl       Thunk_0205C588           ; 02063814 5be3ffeb
	ldr      r0, [r4]                 ; 02063818 000094e5
	ldr      r0, [r0, #0x1c]          ; 0206381C 1c0090e5
	bl       Thunk_0205B064           ; 02063820 0fdeffeb
	cmp      r0, #0                   ; 02063824 000050e3
	beq      .loc_0206383C            ; 02063828 0300000a
	; func pointer
	ldr      r0, [pc, #0x60]          ; 0206382C 60009fe5
	mov      r1, #2                   ; 02063830 0210a0e3
	bl       Timer_02063634           ; 02063834 7effffeb
	pop      {r4, pc}                 ; 02063838 1080bde8
.loc_0206383C:
	bl       Sub_0205C594             ; 0206383C 54e3ffeb
	mov      r2, r1                   ; 02063840 0120a0e1
	ldr      r3, [r4]                 ; 02063844 003094e5
	mov      r1, r0                   ; 02063848 0010a0e1
	add      r0, r3, #0x3c            ; 0206384C 3c0083e2
	bl       Sub_0205AA44             ; 02063850 7bdcffeb
	; func pointer
	ldr      r0, [pc, #0x38]          ; 02063854 38009fe5
	mov      r1, #3                   ; 02063858 0310a0e3
	bl       Timer_02063634           ; 0206385C 74ffffeb
	pop      {r4, pc}                 ; 02063860 1080bde8
.loc_02063864:
	bl       Thunk_0205C524           ; 02063864 2ee3ffeb
	ldr      r2, [pc, #0x28]          ; 02063868 28209fe5
	mov      r1, r0                   ; 0206386C 0010a0e1
	cmp      r1, r2                   ; 02063870 020051e1
	bgt      .loc_02063884            ; 02063874 020000ca
	mov      r0, #9                   ; 02063878 0900a0e3
	bl       Sub_02063360             ; 0206387C b7feffeb
	pop      {r4, pc}                 ; 02063880 1080bde8
.loc_02063884:
	mov      r0, #2                   ; 02063884 0200a0e3
	bl       Sub_02063360             ; 02063888 b4feffeb
	pop      {r4, pc}                 ; 0206388C 1080bde8
	.word    0x02168F64          ; 02063890
	; func pointer -> Format_0206347C
	.word    0x0206347C          ; 02063894
	.word    0xFFFF8EB8          ; 02063898


Sub_0206389C::
; General logic (not yet identified)
; arm at 0x0206389C, 0x17C bytes
; calls: Format_0205AE10, Sub_02037CC4, Sub_02063408, Sub_02037BE8, Sub_02037AEC, Sub_0206369C, Sub_0201EB5C, Sub_0205B18C ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0206389C f8402de9
	sub      sp, sp, #0x48            ; 020638A0 48d04de2
	mov      r4, r1                   ; 020638A4 0140a0e1
	ldr      r1, [r4]                 ; 020638A8 001094e5
	mov      r5, r0                   ; 020638AC 0050a0e1
	cmp      r1, #0                   ; 020638B0 000051e3
	addne    sp, sp, #0x48            ; 020638B4 48d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 020638B8 f880bd18
	ldr      r6, [pc, #0x144]         ; 020638BC 44619fe5
	ldr      r2, [r6]                 ; 020638C0 002096e5
	ldr      r1, [r2, #4]             ; 020638C4 041092e5
	cmp      r1, #3                   ; 020638C8 030051e3
	bne      .loc_02063964            ; 020638CC 2400001a
	ldrsb    r1, [r4, #0x8e]          ; 020638D0 de18d4e1
	cmp      r1, #0                   ; 020638D4 000051e3
	bne      .loc_02063948            ; 020638D8 1a00001a
	ldr      r0, [r2, #0x1c]          ; 020638DC 1c0092e5
	add      r7, sp, #0x32            ; 020638E0 32708de2
	ldr      r1, [r2, #0xc]           ; 020638E4 0c1092e5
	mov      r2, r7                   ; 020638E8 0720a0e1
	add      r0, r0, #4               ; 020638EC 040080e2
	bl       Format_0205AE10          ; 020638F0 46ddffeb
	ldr      r1, [pc, #0x110]         ; 020638F4 10119fe5
	mov      r0, r5                   ; 020638F8 0500a0e1
	mov      r2, r7                   ; 020638FC 0720a0e1
	bl       Sub_02037CC4             ; 02063900 ef50ffeb
	bl       Sub_02063408             ; 02063904 bffeffeb
	cmp      r0, #0                   ; 02063908 000050e3
	addne    sp, sp, #0x48            ; 0206390C 48d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 02063910 f880bd18
	ldr      r1, [r6]                 ; 02063914 001096e5
	mov      r2, #4                   ; 02063918 0420a0e3
	str      r2, [r1, #4]             ; 0206391C 042081e5
	mov      r2, #0                   ; 02063920 0020a0e3
	; func pointer
	ldr      r0, [pc, #0xe4]          ; 02063924 e4009fe5
	mov      r3, r2                   ; 02063928 0230a0e1
	stm      sp, {r0, r2}             ; 0206392C 05008de8
	ldr      r1, [r4, #4]             ; 02063930 041094e5
	mov      r0, r5                   ; 02063934 0500a0e1
	bl       Sub_02037BE8             ; 02063938 aa50ffeb
	bl       Sub_02063408             ; 0206393C b1feffeb
	add      sp, sp, #0x48            ; 02063940 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02063944 f880bde8
.loc_02063948:
	bl       Sub_02037AEC             ; 02063948 6750ffeb
	bl       Sub_0206369C             ; 0206394C 52ffffeb
	ldr      r0, [r6]                 ; 02063950 000096e5
	mov      r1, #1                   ; 02063954 0110a0e3
	str      r1, [r0, #4]             ; 02063958 041080e5
	add      sp, sp, #0x48            ; 0206395C 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02063960 f880bde8
.loc_02063964:
	cmp      r1, #4                   ; 02063964 040051e3
	addne    sp, sp, #0x48            ; 02063968 48d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 0206396C f880bd18
	ldr      r0, [r2, #0x1c]          ; 02063970 1c0092e5
	add      r7, sp, #0x1d            ; 02063974 1d708de2
	ldr      r1, [r2, #0xc]           ; 02063978 0c1092e5
	mov      r2, r7                   ; 0206397C 0720a0e1
	add      r0, r0, #4               ; 02063980 040080e2
	bl       Format_0205AE10          ; 02063984 21ddffeb
	mov      r1, r7                   ; 02063988 0710a0e1
	add      r0, r4, #0x8e            ; 0206398C 8e0084e2
	bl       Sub_0201EB5C             ; 02063990 71ecfeeb
	cmp      r0, #0                   ; 02063994 000050e3
	bne      .loc_020639E0            ; 02063998 1000001a
	ldr      r0, [r6]                 ; 0206399C 000096e5
	add      r2, sp, #8               ; 020639A0 08208de2
	ldr      r1, [r0, #0xc]           ; 020639A4 0c1090e5
	add      r0, r0, #0x3c            ; 020639A8 3c0080e2
	bl       Format_0205AE10          ; 020639AC 17ddffeb
	ldr      r1, [r6]                 ; 020639B0 001096e5
	ldr      r2, [r4, #4]             ; 020639B4 042094e5
	ldr      r0, [r1, #0x1c]          ; 020639B8 1c0091e5
	add      r1, r1, #0x3c            ; 020639BC 3c1081e2
	bl       Sub_0205B18C             ; 020639C0 f1ddffeb
	mov      r0, r5                   ; 020639C4 0500a0e1
	bl       Sub_02037AEC             ; 020639C8 4750ffeb
	; func pointer
	ldr      r0, [pc, #0x40]          ; 020639CC 40009fe5
	mov      r1, #2                   ; 020639D0 0210a0e3
	bl       Timer_02063634           ; 020639D4 16ffffeb
	add      sp, sp, #0x48            ; 020639D8 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020639DC f880bde8
.loc_020639E0:
	; func pointer
	ldr      r0, [pc, #0x28]          ; 020639E0 28009fe5
	mov      r2, #0                   ; 020639E4 0020a0e3
	stm      sp, {r0, r2}             ; 020639E8 05008de8
	ldr      r1, [r4, #4]             ; 020639EC 041094e5
	mov      r0, r5                   ; 020639F0 0500a0e1
	mov      r3, r2                   ; 020639F4 0230a0e1
	bl       Sub_02037BE8             ; 020639F8 7a50ffeb
	bl       Sub_02063408             ; 020639FC 81feffeb
	add      sp, sp, #0x48            ; 02063A00 48d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02063A04 f880bde8
	.word    0x02168F64          ; 02063A08
	.word    0x00000705          ; 02063A0C
	; func pointer -> Sub_0206389C
	.word    0x0206389C          ; 02063A10
	; func pointer -> Format_0206347C
	.word    0x0206347C          ; 02063A14


Sub_02063A18::
; Leaf function (calls nothing)
; arm at 0x02063A18, 0x2C bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02063A18 20009fe5
	ldr      r0, [r0]                 ; 02063A1C 000090e5
	cmp      r0, #0                   ; 02063A20 000050e3
	beq      .loc_02063A38            ; 02063A24 0300000a
	ldr      r0, [r0, #4]             ; 02063A28 040090e5
	cmp      r0, #5                   ; 02063A2C 050050e3
	moveq    r0, #1                   ; 02063A30 0100a003
	bxeq     lr                       ; 02063A34 1eff2f01
.loc_02063A38:
	mov      r0, #0                   ; 02063A38 0000a0e3
	bx       lr                       ; 02063A3C 1eff2fe1
	.word    0x02168F64          ; 02063A40


Sub_02063A44::
; General logic (not yet identified)
; arm at 0x02063A44, 0x230 bytes
; calls: Thunk_020612F4, MiCpuFill8, Sub_020610A0, Sub_02064998, Sub_0206319C, Sub_02061948, Sub_02065A50, Sub_0206FF94 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02063A44 f0472de9
	sub      sp, sp, #0x10            ; 02063A48 10d04de2
	ldr      sl, [pc, #0x1fc]         ; 02063A4C fca19fe5
	mov      sb, r0                   ; 02063A50 0090a0e1
	mov      r8, r1                   ; 02063A54 0180a0e1
	mov      r1, sl                   ; 02063A58 0a10a0e1
	mov      r0, #4                   ; 02063A5C 0400a0e3
	mov      r7, r2                   ; 02063A60 0270a0e1
	mov      r5, r3                   ; 02063A64 0350a0e1
	bl       Thunk_020612F4           ; 02063A68 21f6ffeb
	ldr      r6, [pc, #0x1e0]         ; 02063A6C e0619fe5
	mov      r4, #0                   ; 02063A70 0040a0e3
	mov      r1, r4                   ; 02063A74 0410a0e1
	mov      r2, sl                   ; 02063A78 0a20a0e1
	str      r0, [r6, #4]             ; 02063A7C 040086e5
	bl       MiCpuFill8               ; 02063A80 4091feeb
	bl       Sub_020610A0             ; 02063A84 85f5ffeb
	ldr      r0, [r6, #4]             ; 02063A88 040096e5
	cmp      r5, #0                   ; 02063A8C 000055e3
	str      r4, [r0]                 ; 02063A90 004080e5
	; func pointer
	ldr      r2, [pc, #0x1bc]         ; 02063A94 bc219fe5
	ldr      r0, [r6, #4]             ; 02063A98 040096e5
	; func pointer
	ldr      r1, [pc, #0x1b8]         ; 02063A9C b8119fe5
	str      r2, [r0, #4]             ; 02063AA0 042080e5
	ldr      r0, [r6, #4]             ; 02063AA4 040096e5
	; func pointer
	ldr      r2, [pc, #0x1b0]         ; 02063AA8 b0219fe5
	str      r1, [r0, #8]             ; 02063AAC 081080e5
	ldr      r0, [r6, #4]             ; 02063AB0 040096e5
	; func pointer
	ldr      r1, [pc, #0x1a8]         ; 02063AB4 a8119fe5
	str      r2, [r0, #0xc]           ; 02063AB8 0c2080e5
	ldr      r0, [r6, #4]             ; 02063ABC 040096e5
	ldr      sl, [pc, #0x18c]         ; 02063AC0 8ca19fe5
	str      r1, [r0, #0x10]          ; 02063AC4 101080e5
	ldr      r0, [pc, #0x184]         ; 02063AC8 84019fe5
	moveq    r5, #0x2000              ; 02063ACC 025aa003
	ldr      r0, [r0, #4]             ; 02063AD0 040090e5
	ldr      r1, [sp, #0x30]          ; 02063AD4 30109de5
	str      r5, [r0, #0x14]          ; 02063AD8 145080e5
	cmp      r1, #0                   ; 02063ADC 000051e3
	ldr      r0, [sl, #4]             ; 02063AE0 04009ae5
	moveq    r1, #0x2000              ; 02063AE4 021aa003
	str      r1, [r0, #0x18]          ; 02063AE8 181080e5
	ldr      r0, [sl, #4]             ; 02063AEC 04009ae5
	mov      r6, #0                   ; 02063AF0 0060a0e3
	str      r6, [r0, #0x1c]          ; 02063AF4 1c6080e5
	ldr      r0, [sl, #4]             ; 02063AF8 04009ae5
	ldr      r5, [pc, #0x164]         ; 02063AFC 64519fe5
	str      sb, [r0, #0x20]          ; 02063B00 209080e5
	ldr      r0, [sl, #4]             ; 02063B04 04009ae5
	ldr      r4, [pc, #0x15c]         ; 02063B08 5c419fe5
	str      r6, [r0, #0x24]          ; 02063B0C 246080e5
	ldr      r0, [sl, #4]             ; 02063B10 04009ae5
	str      r6, [r0, #0x28]          ; 02063B14 286080e5
	ldr      r0, [sl, #4]             ; 02063B18 04009ae5
	strb     r6, [r0, #0x2d]          ; 02063B1C 2d60c0e5
	ldr      r0, [sl, #4]             ; 02063B20 04009ae5
	str      r6, [r0, #0x64]          ; 02063B24 646080e5
	ldr      r0, [sl, #4]             ; 02063B28 04009ae5
	str      r5, [r0, #0x68]          ; 02063B2C 685080e5
	ldr      r0, [sl, #4]             ; 02063B30 04009ae5
	str      r4, [r0, #0x6c]          ; 02063B34 6c4080e5
	ldr      r0, [sl, #4]             ; 02063B38 04009ae5
	str      r6, [r0, #0x70]          ; 02063B3C 706080e5
	ldr      r0, [sl, #4]             ; 02063B40 04009ae5
	str      r6, [r0, #0x74]          ; 02063B44 746080e5
	ldr      r0, [sl, #4]             ; 02063B48 04009ae5
	str      r6, [r0, #0x78]          ; 02063B4C 786080e5
	ldr      r0, [sl, #4]             ; 02063B50 04009ae5
	str      r6, [r0, #0x7c]          ; 02063B54 7c6080e5
	ldr      r0, [sl, #4]             ; 02063B58 04009ae5
	str      r6, [r0, #0x80]          ; 02063B5C 806080e5
	ldr      r0, [sl, #4]             ; 02063B60 04009ae5
	str      r6, [r0, #0x84]          ; 02063B64 846080e5
	ldr      r0, [sl, #4]             ; 02063B68 04009ae5
	str      r6, [r0, #0x88]          ; 02063B6C 886080e5
	ldr      r0, [sl, #4]             ; 02063B70 04009ae5
	str      r6, [r0, #0x8c]          ; 02063B74 8c6080e5
	bl       Sub_02064998             ; 02063B78 860300eb
	ldr      r2, [sl, #4]             ; 02063B7C 04209ae5
	ldr      r0, [sb, #0x24]          ; 02063B80 240099e5
	add      r1, r2, #0x30            ; 02063B84 301082e2
	str      r0, [sp]                 ; 02063B88 00008de5
	str      r1, [sp, #4]             ; 02063B8C 04108de5
	; func pointer
	ldr      r0, [pc, #0xd8]          ; 02063B90 d8009fe5
	mov      r1, sb                   ; 02063B94 0910a0e1
	str      r0, [sp, #8]             ; 02063B98 08008de5
	add      r0, r2, #0x90            ; 02063B9C 900082e2
	mov      r3, r8                   ; 02063BA0 0830a0e1
	str      r6, [sp, #0xc]           ; 02063BA4 0c608de5
	add      r2, r2, #0x1c            ; 02063BA8 1c2082e2
	bl       Sub_0206319C             ; 02063BAC 7afdffeb
	ldr      r2, [sl, #4]             ; 02063BB0 04209ae5
	ldr      r1, [sp, #0x38]          ; 02063BB4 38109de5
	ldr      r3, [sp, #0x34]          ; 02063BB8 34309de5
	str      r1, [sp]                 ; 02063BBC 00108de5
	add      r0, r2, #0x2f0           ; 02063BC0 2f0e82e2
	add      r1, r2, #0x1c            ; 02063BC4 1c1082e2
	add      r2, r2, #0x30            ; 02063BC8 302082e2
	bl       Sub_02061948             ; 02063BCC 5df7ffeb
	ldr      r2, [sl, #4]             ; 02063BD0 04209ae5
	ldr      r0, [sp, #0x34]          ; 02063BD4 34009de5
	str      r5, [sp]                 ; 02063BD8 00508de5
	str      r4, [sp, #4]             ; 02063BDC 04408de5
	str      r0, [sp, #8]             ; 02063BE0 08008de5
	ldr      r1, [sp, #0x38]          ; 02063BE4 38109de5
	add      r0, r2, #0x350           ; 02063BE8 350e82e2
	str      r1, [sp, #0xc]           ; 02063BEC 0c108de5
	add      r1, r2, #0x1c            ; 02063BF0 1c1082e2
	add      r3, r2, #4               ; 02063BF4 043082e2
	bl       Sub_02065A50             ; 02063BF8 940700eb
	ldr      r0, [sl, #4]             ; 02063BFC 04009ae5
	add      r0, r0, #0x328           ; 02063C00 ca0f80e2
	add      r0, r0, #0x800           ; 02063C04 020b80e2
	bl       Sub_0206FF94             ; 02063C08 e13000eb
	mov      r0, r7                   ; 02063C0C 0700a0e1
	bl       Strlen                   ; 02063C10 78ebfeeb
	cmp      r0, #0x100               ; 02063C14 010c50e3
	movhs    r5, #0xff                ; 02063C18 ff50a023
	bhs      .loc_02063C2C            ; 02063C1C 0200002a
	mov      r0, r7                   ; 02063C20 0700a0e1
	bl       Strlen                   ; 02063C24 73ebfeeb
	mov      r5, r0                   ; 02063C28 0050a0e1
.loc_02063C2C:
	ldr      r4, [pc, #0x38]          ; 02063C2C 38409fe5
	mov      r0, r7                   ; 02063C30 0700a0e1
	mov      r1, r4                   ; 02063C34 0410a0e1
	mov      r2, r5                   ; 02063C38 0520a0e1
	bl       MiCpuCopy8               ; 02063C3C 2f91feeb
	mov      r0, #0                   ; 02063C40 0000a0e3
	strb     r0, [r4, r5]             ; 02063C44 0500c4e7
	add      sp, sp, #0x10            ; 02063C48 10d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02063C4C f087bde8
	.word    0x00001250          ; 02063C50
	.word    0x02168F68          ; 02063C54
	; func pointer -> Sub_020676C8
	.word    0x020676C8          ; 02063C58
	; func pointer -> Thunk_02065024
	.word    0x02065024          ; 02063C5C
	; func pointer -> Sub_02065588
	.word    0x02065588          ; 02063C60
	; func pointer -> Thunk_0206559C
	.word    0x0206559C          ; 02063C64
	.word    0x02164458          ; 02063C68
	.word    0x02164558          ; 02063C6C
	; func pointer -> Timer_02064D38
	.word    0x02064D38          ; 02063C70


Sub_02063C74::
; General logic (not yet identified)
; arm at 0x02063C74, 0x138 bytes
; calls: Sub_0204C1F4, Sub_02030F30, Sub_02065658, Sub_02062FA0, Sub_020450B8, Sub_02062FB4, Sub_0203799C, Sub_02037968 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02063C74 38402de9
	ldr      r5, [pc, #0x128]         ; 02063C78 28519fe5
	mov      r4, #0                   ; 02063C7C 0040a0e3
	ldr      r0, [r5, #4]             ; 02063C80 040095e5
	cmp      r0, #0                   ; 02063C84 000050e3
	popeq    {r3, r4, r5, pc}         ; 02063C88 3880bd08
	ldr      r0, [r0, #0x360]         ; 02063C8C 600390e5
	cmp      r0, #0                   ; 02063C90 000050e3
	beq      .loc_02063CA4            ; 02063C94 0200000a
	bl       Sub_0204C1F4             ; 02063C98 55a1ffeb
	ldr      r0, [r5, #4]             ; 02063C9C 040095e5
	str      r4, [r0, #0x360]         ; 02063CA0 604380e5
.loc_02063CA4:
	ldr      r0, [r5, #4]             ; 02063CA4 040095e5
	strb     r4, [r0, #0x39c]         ; 02063CA8 9c43c0e5
	ldr      r0, [r5, #4]             ; 02063CAC 040095e5
	ldr      r0, [r0, #0x930]         ; 02063CB0 300990e5
	cmp      r0, #0                   ; 02063CB4 000050e3
	beq      .loc_02063CC8            ; 02063CB8 0200000a
	bl       Sub_02030F30             ; 02063CBC 9b34ffeb
	ldr      r0, [r5, #4]             ; 02063CC0 040095e5
	str      r4, [r0, #0x930]         ; 02063CC4 304980e5
.loc_02063CC8:
	bl       Sub_02065658             ; 02063CC8 620600eb
	bl       Sub_02062FA0             ; 02063CCC b3fcffeb
	bl       Sub_020450B8             ; 02063CD0 f884ffeb
	bl       Sub_02062FB4             ; 02063CD4 b6fcffeb
	ldr      ip, [r5, #4]             ; 02063CD8 04c095e5
	ldr      r0, [ip, #0x1c]          ; 02063CDC 1c009ce5
	cmp      r0, #0                   ; 02063CE0 000050e3
	beq      .loc_02063D64            ; 02063CE4 1e00000a
	mov      r1, r4                   ; 02063CE8 0410a0e1
	mov      r2, r4                   ; 02063CEC 0420a0e1
	mov      r3, r4                   ; 02063CF0 0430a0e1
	add      r0, ip, #0x1c            ; 02063CF4 1c008ce2
	bl       Sub_0203799C             ; 02063CF8 274fffeb
	ldr      r0, [r5, #4]             ; 02063CFC 040095e5
	mov      r2, r4                   ; 02063D00 0420a0e1
	mov      r3, r4                   ; 02063D04 0430a0e1
	add      r0, r0, #0x1c            ; 02063D08 1c0080e2
	mov      r1, #3                   ; 02063D0C 0310a0e3
	bl       Sub_0203799C             ; 02063D10 214fffeb
	ldr      r0, [r5, #4]             ; 02063D14 040095e5
	mov      r2, r4                   ; 02063D18 0420a0e1
	mov      r3, r4                   ; 02063D1C 0430a0e1
	add      r0, r0, #0x1c            ; 02063D20 1c0080e2
	mov      r1, #1                   ; 02063D24 0110a0e3
	bl       Sub_0203799C             ; 02063D28 1b4fffeb
	ldr      r0, [r5, #4]             ; 02063D2C 040095e5
	mov      r1, #2                   ; 02063D30 0210a0e3
	add      r0, r0, #0x1c            ; 02063D34 1c0080e2
	mov      r2, r4                   ; 02063D38 0420a0e1
	mov      r3, r4                   ; 02063D3C 0430a0e1
	bl       Sub_0203799C             ; 02063D40 154fffeb
	ldr      r0, [r5, #4]             ; 02063D44 040095e5
	add      r0, r0, #0x1c            ; 02063D48 1c0080e2
	bl       Sub_02037968             ; 02063D4C 054fffeb
	ldr      r0, [r5, #4]             ; 02063D50 040095e5
	add      r0, r0, #0x1c            ; 02063D54 1c0080e2
	bl       Sub_0203794C             ; 02063D58 fb4effeb
	ldr      r0, [r5, #4]             ; 02063D5C 040095e5
	str      r4, [r0, #0x1c]          ; 02063D60 1c4080e5
.loc_02063D64:
	bl       Sub_020633AC             ; 02063D64 90fdffeb
	bl       Sub_020621A4             ; 02063D68 0df9ffeb
	bl       Timer_020681C8           ; 02063D6C 151100eb
	bl       Sub_020703C8             ; 02063D70 943100eb
	ldr      r0, [r5, #4]             ; 02063D74 040095e5
	ldr      r0, [r0]                 ; 02063D78 000090e5
	cmp      r0, #0                   ; 02063D7C 000050e3
	beq      .loc_02063D90            ; 02063D80 0200000a
	bl       Sub_02046E90             ; 02063D84 418cffeb
	ldr      r0, [r5, #4]             ; 02063D88 040095e5
	str      r4, [r0]                 ; 02063D8C 004080e5
.loc_02063D90:
	ldr      r1, [r5, #4]             ; 02063D90 041095e5
	mov      r2, r4                   ; 02063D94 0420a0e1
	mov      r0, #4                   ; 02063D98 0400a0e3
	bl       Sub_02061338             ; 02063D9C 65f5ffeb
	str      r4, [r5, #4]             ; 02063DA0 044085e5
	pop      {r3, r4, r5, pc}         ; 02063DA4 3880bde8
	.word    0x02168F68          ; 02063DA8


Sub_02063DAC::
; General logic (not yet identified)
; arm at 0x02063DAC, 0x258 bytes
; calls: Sub_020587A4, Sub_020610C0, Sub_0203626C, Sub_0203791C, Sub_02064B04, Sub_0203799C, Sub_02064A84, Sub_02063220 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02063DAC 38402de9
	mov      r4, #0                   ; 02063DB0 0040a0e3
	bl       Sub_020587A4             ; 02063DB4 7ad2ffeb
	ldr      r5, [pc, #0x220]         ; 02063DB8 20529fe5
	ldr      r0, [r5, #4]             ; 02063DBC 040095e5
	cmp      r0, #0                   ; 02063DC0 000050e3
	ldrne    r0, [r0, #0x24]          ; 02063DC4 24009015
	cmpne    r0, #0                   ; 02063DC8 00005013
	popeq    {r3, r4, r5, pc}         ; 02063DCC 3880bd08
	bl       Sub_020610C0             ; 02063DD0 baf4ffeb
	cmp      r0, #0                   ; 02063DD4 000050e3
	popne    {r3, r4, r5, pc}         ; 02063DD8 3880bd18
	ldr      r0, [r5, #4]             ; 02063DDC 040095e5
	ldr      r0, [r0, #0x24]          ; 02063DE0 240090e5
	cmp      r0, #5                   ; 02063DE4 050050e3
	addls    pc, pc, r0, lsl #2       ; 02063DE8 00f18f90
	b        .loc_02063FA4            ; 02063DEC 6c0000ea
.loc_02063DF0:
	b        .loc_02063FA4            ; 02063DF0 6b0000ea
.loc_02063DF4:
	b        .loc_02063E08            ; 02063DF4 030000ea
.loc_02063DF8:
	b        .loc_02063F48            ; 02063DF8 520000ea
.loc_02063DFC:
	b        .loc_02063F50            ; 02063DFC 530000ea
.loc_02063E00:
	b        .loc_02063F58            ; 02063E00 540000ea
.loc_02063E04:
	b        .loc_02063F68            ; 02063E04 570000ea
.loc_02063E08:
	bl       Sub_0203626C             ; 02063E08 1749ffeb
	cmp      r0, #1                   ; 02063E0C 010050e3
	beq      .loc_02063E28            ; 02063E10 0400000a
	cmp      r0, #2                   ; 02063E14 020050e3
	beq      .loc_02063F28            ; 02063E18 4200000a
	cmp      r0, #3                   ; 02063E1C 030050e3
	beq      .loc_02063F38            ; 02063E20 4400000a
	b        .loc_02063FA4            ; 02063E24 5e0000ea
.loc_02063E28:
	ldr      r0, [r5, #4]             ; 02063E28 040095e5
	mov      r2, #0x10                ; 02063E2C 1020a0e3
	ldr      r1, [r0, #0x98]          ; 02063E30 981090e5
	add      r0, r0, #0x1c            ; 02063E34 1c0080e2
	mov      r3, #0xb                 ; 02063E38 0b30a0e3
	bl       Sub_0203791C             ; 02063E3C b64effeb
	bl       Sub_02064B04             ; 02063E40 2f0300eb
	cmp      r0, #0                   ; 02063E44 000050e3
	popne    {r3, r4, r5, pc}         ; 02063E48 3880bd18
	ldr      r0, [r5, #4]             ; 02063E4C 040095e5
	; func pointer
	ldr      r2, [pc, #0x18c]         ; 02063E50 8c219fe5
	mov      r1, r4                   ; 02063E54 0410a0e1
	mov      r3, r4                   ; 02063E58 0430a0e1
	add      r0, r0, #0x1c            ; 02063E5C 1c0080e2
	bl       Sub_0203799C             ; 02063E60 cd4effeb
	bl       Sub_02064B04             ; 02063E64 260300eb
	cmp      r0, #0                   ; 02063E68 000050e3
	popne    {r3, r4, r5, pc}         ; 02063E6C 3880bd18
	ldr      r0, [r5, #4]             ; 02063E70 040095e5
	; func pointer
	ldr      r2, [pc, #0x16c]         ; 02063E74 6c219fe5
	mov      r3, r4                   ; 02063E78 0430a0e1
	add      r0, r0, #0x1c            ; 02063E7C 1c0080e2
	mov      r1, #3                   ; 02063E80 0310a0e3
	bl       Sub_0203799C             ; 02063E84 c44effeb
	bl       Sub_02064B04             ; 02063E88 1d0300eb
	cmp      r0, #0                   ; 02063E8C 000050e3
	popne    {r3, r4, r5, pc}         ; 02063E90 3880bd18
	ldr      r0, [r5, #4]             ; 02063E94 040095e5
	; func pointer
	ldr      r2, [pc, #0x14c]         ; 02063E98 4c219fe5
	mov      r3, r4                   ; 02063E9C 0430a0e1
	add      r0, r0, #0x1c            ; 02063EA0 1c0080e2
	mov      r1, #7                   ; 02063EA4 0710a0e3
	bl       Sub_0203799C             ; 02063EA8 bb4effeb
	bl       Sub_02064B04             ; 02063EAC 140300eb
	cmp      r0, #0                   ; 02063EB0 000050e3
	popne    {r3, r4, r5, pc}         ; 02063EB4 3880bd18
	ldr      r0, [r5, #4]             ; 02063EB8 040095e5
	; func pointer
	ldr      r2, [pc, #0x12c]         ; 02063EBC 2c219fe5
	mov      r3, r4                   ; 02063EC0 0430a0e1
	add      r0, r0, #0x1c            ; 02063EC4 1c0080e2
	mov      r1, #1                   ; 02063EC8 0110a0e3
	bl       Sub_0203799C             ; 02063ECC b24effeb
	bl       Sub_02064B04             ; 02063ED0 0b0300eb
	cmp      r0, #0                   ; 02063ED4 000050e3
	popne    {r3, r4, r5, pc}         ; 02063ED8 3880bd18
	ldr      r0, [r5, #4]             ; 02063EDC 040095e5
	mov      r5, #2                   ; 02063EE0 0250a0e3
	; func pointer
	ldr      r2, [pc, #0x108]         ; 02063EE4 08219fe5
	mov      r1, r5                   ; 02063EE8 0510a0e1
	mov      r3, r4                   ; 02063EEC 0430a0e1
	add      r0, r0, #0x1c            ; 02063EF0 1c0080e2
	bl       Sub_0203799C             ; 02063EF4 a84effeb
	bl       Sub_02064B04             ; 02063EF8 010300eb
	cmp      r0, #0                   ; 02063EFC 000050e3
	popne    {r3, r4, r5, pc}         ; 02063F00 3880bd18
	mov      r0, r5                   ; 02063F04 0500a0e1
	bl       Sub_02064A84             ; 02063F08 dd0200eb
	bl       Sub_02063220             ; 02063F0C c3fcffeb
	cmp      r0, #0                   ; 02063F10 000050e3
	bne      .loc_02063FA4            ; 02063F14 2200001a
	ldr      r1, [pc, #0xd8]          ; 02063F18 d8109fe5
	mov      r0, r5                   ; 02063F1C 0500a0e1
	bl       Sub_02063360             ; 02063F20 0efdffeb
	b        .loc_02063FA4            ; 02063F24 1e0000ea
.loc_02063F28:
	ldr      r1, [pc, #0xcc]          ; 02063F28 cc109fe5
	mov      r0, #3                   ; 02063F2C 0300a0e3
	bl       Sub_02063360             ; 02063F30 0afdffeb
	pop      {r3, r4, r5, pc}         ; 02063F34 3880bde8
.loc_02063F38:
	ldr      r1, [pc, #0xc0]          ; 02063F38 c0109fe5
	mov      r0, #4                   ; 02063F3C 0400a0e3
	bl       Sub_02063360             ; 02063F40 06fdffeb
	pop      {r3, r4, r5, pc}         ; 02063F44 3880bde8
.loc_02063F48:
	bl       Sub_02063258             ; 02063F48 c2fcffeb
	b        .loc_02063FA4            ; 02063F4C 140000ea
.loc_02063F50:
	bl       Sub_02061A60             ; 02063F50 c2f6ffeb
	b        .loc_02063F9C            ; 02063F54 100000ea
.loc_02063F58:
	mov      r0, #1                   ; 02063F58 0100a0e3
	bl       Sub_02066414             ; 02063F5C 2c0900eb
	bl       Sub_02061A60             ; 02063F60 bef6ffeb
	b        .loc_02063FA4            ; 02063F64 0e0000ea
.loc_02063F68:
	bl       Sub_02070074             ; 02063F68 413000eb
	bl       Sub_02061A60             ; 02063F6C bbf6ffeb
	ldr      r1, [r5, #4]             ; 02063F70 041095e5
	ldrb     r0, [r1, #0x364]         ; 02063F74 6403d1e5
	cmp      r0, #2                   ; 02063F78 020050e3
	ldrbne   r0, [r1, #0x364]         ; 02063F7C 6403d115
	cmpne    r0, #3                   ; 02063F80 03005013
	bne      .loc_02063F90            ; 02063F84 0100001a
	mov      r0, #1                   ; 02063F88 0100a0e3
	b        .loc_02063FA0            ; 02063F8C 030000ea
.loc_02063F90:
	ldr      r0, [r1]                 ; 02063F90 000091e5
	cmp      r0, #0                   ; 02063F94 000050e3
	beq      .loc_02063FA4            ; 02063F98 0100000a
.loc_02063F9C:
	mov      r0, r4                   ; 02063F9C 0400a0e1
.loc_02063FA0:
	bl       Sub_02066414             ; 02063FA0 1b0900eb
.loc_02063FA4:
	ldr      r5, [pc, #0x34]          ; 02063FA4 34509fe5
	ldr      r1, [r5, #4]             ; 02063FA8 041095e5
	ldrb     r0, [r1, #0x39c]         ; 02063FAC 9c03d1e5
	cmp      r0, #1                   ; 02063FB0 010050e3
	popne    {r3, r4, r5, pc}         ; 02063FB4 3880bd18
	ldr      r0, [r1, #0x360]         ; 02063FB8 600391e5
	cmp      r0, #0                   ; 02063FBC 000050e3
	beq      .loc_02063FD0            ; 02063FC0 0200000a
	bl       Sub_0204C1F4             ; 02063FC4 8aa0ffeb
	ldr      r0, [r5, #4]             ; 02063FC8 040095e5
	str      r4, [r0, #0x360]         ; 02063FCC 604380e5
.loc_02063FD0:
	ldr      r0, [pc, #8]             ; 02063FD0 08009fe5
	ldr      r0, [r0, #4]             ; 02063FD4 040090e5
	strb     r4, [r0, #0x39c]         ; 02063FD8 9c43c0e5
	pop      {r3, r4, r5, pc}         ; 02063FDC 3880bde8
	.word    0x02168F68          ; 02063FE0
	; func pointer -> Sub_02064E8C
	.word    0x02064E8C          ; 02063FE4
	; func pointer -> Sub_02064EC4
	.word    0x02064EC4          ; 02063FE8
	; func pointer -> Sub_02061EA4
	.word    0x02061EA4          ; 02063FEC
	; func pointer -> Sub_02061E58
	.word    0x02061E58          ; 02063FF0
	; func pointer -> Sub_02061ED8
	.word    0x02061ED8          ; 02063FF4
	.word    0xFFFFB17C          ; 02063FF8
	.word    0xFFFFB172          ; 02063FFC
	.word    0xFFFFB17B          ; 02064000


Sub_02064004::
; General logic (not yet identified)
; arm at 0x02064004, 0x100 bytes
; calls: Sub_020610C0, Memset_02007E90, Strlen_020616DC, Memcpy_02007EA8, Sub_02058430, Sub_02063360, Sub_02064A84, Gamespy_020360C4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02064004 f8402de9
	movs     r4, r0                   ; 02064008 0040b0e1
	mov      r5, #0                   ; 0206400C 0050a0e3
	mov      r7, r2                   ; 02064010 0270a0e1
	mov      r6, r3                   ; 02064014 0360a0e1
	moveq    r0, r5                   ; 02064018 0500a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 0206401C f880bd08
	bl       Sub_020610C0             ; 02064020 26f4ffeb
	cmp      r0, #0                   ; 02064024 000050e3
	ldreq    r0, [pc, #0xcc]          ; 02064028 cc009f05
	ldreq    r2, [r0, #4]             ; 0206402C 04209005
	ldreq    r1, [r2, #0x24]          ; 02064030 24109205
	cmpeq    r1, #0                   ; 02064034 00005103
	movne    r0, #0                   ; 02064038 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0206403C f880bd18
	str      r7, [r2, #0x70]          ; 02064040 707082e5
	ldr      r1, [r0, #4]             ; 02064044 041090e5
	cmp      r4, #0                   ; 02064048 000054e3
	str      r6, [r1, #0x74]          ; 0206404C 746081e5
	ldrhne   r1, [r4]                 ; 02064050 b010d411
	cmpne    r1, #0                   ; 02064054 00005113
	moveq    r6, #0                   ; 02064058 0060a003
	beq      .loc_020640AC            ; 0206405C 1200000a
	ldr      r1, [r0, #4]             ; 02064060 041090e5
	mov      r0, r5                   ; 02064064 0500a0e1
	add      r1, r1, #0x30            ; 02064068 301081e2
	mov      r2, #0x34                ; 0206406C 3420a0e3
	bl       Memset_02007E90          ; 02064070 868ffeeb
	mov      r0, r4                   ; 02064074 0400a0e1
	bl       Strlen_020616DC          ; 02064078 97f5ffeb
	cmp      r0, #0x19                ; 0206407C 190050e3
	movhi    r6, #0x19                ; 02064080 1960a083
	bhi      .loc_02064094            ; 02064084 0200008a
	mov      r0, r4                   ; 02064088 0400a0e1
	bl       Strlen_020616DC          ; 0206408C 92f5ffeb
	mov      r6, r0                   ; 02064090 0060a0e1
.loc_02064094:
	ldr      r1, [pc, #0x60]          ; 02064094 60109fe5
	mov      r0, r4                   ; 02064098 0400a0e1
	ldr      r1, [r1, #4]             ; 0206409C 041091e5
	lsl      r2, r6, #1               ; 020640A0 8620a0e1
	add      r1, r1, #0x30            ; 020640A4 301081e2
	bl       Memcpy_02007EA8          ; 020640A8 7e8ffeeb
.loc_020640AC:
	ldr      r4, [pc, #0x48]          ; 020640AC 48409fe5
	ldr      r0, [r4, #4]             ; 020640B0 040094e5
	add      r0, r0, r6, lsl #1       ; 020640B4 860080e0
	strh     r5, [r0, #0x30]          ; 020640B8 b053c0e1
	bl       Sub_02058430             ; 020640BC dbd0ffeb
	cmp      r0, #4                   ; 020640C0 040050e3
	beq      .loc_020640DC            ; 020640C4 0400000a
	ldr      r1, [pc, #0x30]          ; 020640C8 30109fe5
	mov      r0, #2                   ; 020640CC 0200a0e3
	bl       Sub_02063360             ; 020640D0 a2fcffeb
	mov      r0, r5                   ; 020640D4 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020640D8 f880bde8
.loc_020640DC:
	mov      r5, #1                   ; 020640DC 0150a0e3
	mov      r0, r5                   ; 020640E0 0500a0e1
	bl       Sub_02064A84             ; 020640E4 660200eb
	ldr      r0, [r4, #4]             ; 020640E8 040094e5
	ldr      r0, [r0, #0x68]          ; 020640EC 680090e5
	bl       Gamespy_020360C4         ; 020640F0 f347ffeb
	mov      r0, r5                   ; 020640F4 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020640F8 f880bde8
	.word    0x02168F68          ; 020640FC
	.word    0xFFFF1596          ; 02064100


Sub_02064104::
; General logic (not yet identified)
; arm at 0x02064104, 0xA4 bytes
; calls: Sub_020610C0, Sub_02061D08, Sub_02061D30
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02064104 f8402de9
	sub      sp, sp, #0x10            ; 02064108 10d04de2
	mov      r6, r1                   ; 0206410C 0160a0e1
	mov      r5, r2                   ; 02064110 0250a0e1
	mov      r4, r3                   ; 02064114 0340a0e1
	bl       Sub_020610C0             ; 02064118 e8f3ffeb
	cmp      r0, #0                   ; 0206411C 000050e3
	bne      .loc_02064144            ; 02064120 0700001a
	ldr      r7, [pc, #0x74]          ; 02064124 74709fe5
	ldr      r0, [r7, #4]             ; 02064128 040097e5
	ldr      r0, [r0, #0x24]          ; 0206412C 240090e5
	cmp      r0, #3                   ; 02064130 030050e3
	blt      .loc_02064144            ; 02064134 020000ba
	bl       Sub_02061D08             ; 02064138 f2f6ffeb
	cmp      r0, #0                   ; 0206413C 000050e3
	beq      .loc_02064150            ; 02064140 0200000a
.loc_02064144:
	add      sp, sp, #0x10            ; 02064144 10d08de2
	mov      r0, #0                   ; 02064148 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0206414C f880bde8
.loc_02064150:
	ldr      r0, [r7, #4]             ; 02064150 040097e5
	ldr      r1, [sp, #0x28]          ; 02064154 28109de5
	str      r6, [r0, #0x78]          ; 02064158 786080e5
	ldr      r2, [r7, #4]             ; 0206415C 042097e5
	ldr      r0, [sp, #0x2c]          ; 02064160 2c009de5
	str      r5, [r2, #0x7c]          ; 02064164 7c5082e5
	ldr      r3, [r7, #4]             ; 02064168 043097e5
	ldr      r5, [sp, #0x30]          ; 0206416C 30509de5
	str      r4, [sp]                 ; 02064170 00408de5
	str      r1, [sp, #4]             ; 02064174 04108de5
	str      r0, [sp, #8]             ; 02064178 08008de5
	; func pointer
	ldr      r2, [pc, #0x20]          ; 0206417C 20209fe5
	add      r0, r3, #0xd8            ; 02064180 d80083e2
	add      r1, r3, #0x1d8           ; 02064184 761f83e2
	mov      r3, #0                   ; 02064188 0030a0e3
	str      r5, [sp, #0xc]           ; 0206418C 0c508de5
	bl       Sub_02061D30             ; 02064190 e6f6ffeb
	mov      r0, #1                   ; 02064194 0100a0e3
	add      sp, sp, #0x10            ; 02064198 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0206419C f880bde8
	.word    0x02168F68          ; 020641A0
	; func pointer -> Sub_02064D98
	.word    0x02064D98          ; 020641A4


Sub_020641A8::
; General logic (not yet identified)
; arm at 0x020641A8, 0xD0 bytes
; calls: Sub_020610C0, Sub_02064998, Sub_02064A84, Sub_020655E0, Sub_02065D44
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020641A8 f0412de9
	sub      sp, sp, #0x20            ; 020641AC 20d04de2
	mov      r7, r0                   ; 020641B0 0070a0e1
	mov      r6, r1                   ; 020641B4 0160a0e1
	mov      r5, r2                   ; 020641B8 0250a0e1
	mov      r4, r3                   ; 020641BC 0340a0e1
	bl       Sub_020610C0             ; 020641C0 bef3ffeb
	cmp      r0, #0                   ; 020641C4 000050e3
	ldreq    r8, [pc, #0xa0]          ; 020641C8 a0809f05
	ldreq    r0, [r8, #4]             ; 020641CC 04009805
	ldreq    r0, [r0, #0x24]          ; 020641D0 24009005
	cmpeq    r0, #3                   ; 020641D4 03005003
	addne    sp, sp, #0x20            ; 020641D8 20d08d12
	movne    r0, #0                   ; 020641DC 0000a013
	popne    {r4, r5, r6, r7, r8, pc} ; 020641E0 f081bd18
	bl       Sub_02064998             ; 020641E4 eb0100eb
	ldr      r0, [r8, #4]             ; 020641E8 040098e5
	ldr      r2, [sp, #0x38]          ; 020641EC 38209de5
	str      r4, [r0, #0x80]          ; 020641F0 804080e5
	ldr      r1, [r8, #4]             ; 020641F4 041098e5
	mov      r0, #4                   ; 020641F8 0400a0e3
	str      r2, [r1, #0x84]          ; 020641FC 842081e5
	bl       Sub_02064A84             ; 02064200 1f0200eb
	mov      r4, #0                   ; 02064204 0040a0e3
	mov      r0, r4                   ; 02064208 0400a0e1
	bl       Sub_020655E0             ; 0206420C f30400eb
	str      r4, [sp]                 ; 02064210 00408de5
	mov      r0, r7                   ; 02064214 0700a0e1
	sub      r1, r6, #1               ; 02064218 011046e2
	and      r1, r1, #0xff            ; 0206421C ff1001e2
	mov      r2, r5                   ; 02064220 0520a0e1
	ldr      r4, [sp, #0x3c]          ; 02064224 3c409de5
	ldr      r3, [sp, #0x40]          ; 02064228 40309de5
	str      r4, [sp, #4]             ; 0206422C 04408de5
	str      r3, [sp, #8]             ; 02064230 08308de5
	ldr      r4, [sp, #0x44]          ; 02064234 44409de5
	ldr      r3, [sp, #0x48]          ; 02064238 48309de5
	str      r4, [sp, #0xc]           ; 0206423C 0c408de5
	str      r3, [sp, #0x10]          ; 02064240 10308de5
	ldr      r4, [sp, #0x4c]          ; 02064244 4c409de5
	ldr      r3, [sp, #0x50]          ; 02064248 50309de5
	str      r4, [sp, #0x14]          ; 0206424C 14408de5
	str      r3, [sp, #0x18]          ; 02064250 18308de5
	ldr      r4, [sp, #0x54]          ; 02064254 54409de5
	; func pointer
	ldr      r3, [pc, #0x14]          ; 02064258 14309fe5
	str      r4, [sp, #0x1c]          ; 0206425C 1c408de5
	bl       Sub_02065D44             ; 02064260 b70600eb
	mov      r0, #1                   ; 02064264 0100a0e3
	add      sp, sp, #0x20            ; 02064268 20d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0206426C f081bde8
	.word    0x02168F68          ; 02064270
	; func pointer -> Sub_02064DB8
	.word    0x02064DB8          ; 02064274


Sub_02064278::
; Contains a loop
; arm at 0x02064278, 0x208 bytes
; calls: Sub_020610C0, Sub_02064998, Sub_02064A84, Sub_020655E0, Sub_02061F7C, Timer_020615C8, Sub_02065F58
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02064278 f04f2de9
	sub      sp, sp, #0xa4            ; 0206427C a4d04de2
	mov      sl, r0                   ; 02064280 00a0a0e1
	mov      r4, r1                   ; 02064284 0140a0e1
	mov      sb, r2                   ; 02064288 0290a0e1
	mov      r8, r3                   ; 0206428C 0380a0e1
	mov      fp, #0                   ; 02064290 00b0a0e3
	bl       Sub_020610C0             ; 02064294 89f3ffeb
	cmp      r0, #0                   ; 02064298 000050e3
	ldreq    r5, [pc, #0x1ac]         ; 0206429C ac519f05
	ldreq    r0, [r5, #4]             ; 020642A0 04009505
	ldreq    r0, [r0, #0x24]          ; 020642A4 24009005
	cmpeq    r0, #3                   ; 020642A8 03005003
	addne    sp, sp, #0xa4            ; 020642AC a4d08d12
	movne    r0, #0                   ; 020642B0 0000a013
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020642B4 f08fbd18
	bl       Sub_02064998             ; 020642B8 b60100eb
	ldr      r1, [sp, #0xc8]          ; 020642BC c8109de5
	ldr      r0, [r5, #4]             ; 020642C0 040095e5
	ldr      r2, [sp, #0xcc]          ; 020642C4 cc209de5
	str      r1, [r0, #0x80]          ; 020642C8 801080e5
	ldr      r1, [r5, #4]             ; 020642CC 041095e5
	mov      r0, #4                   ; 020642D0 0400a0e3
	str      r2, [r1, #0x84]          ; 020642D4 842081e5
	bl       Sub_02064A84             ; 020642D8 e90100eb
	mov      r0, #1                   ; 020642DC 0100a0e3
	bl       Sub_020655E0             ; 020642E0 be0400eb
	cmp      r4, #0                   ; 020642E4 000054e3
	beq      .loc_02064344            ; 020642E8 1500000a
	; func pointer
	ldr      r0, [pc, #0x160]         ; 020642EC 60019fe5
	sub      r3, r8, #1               ; 020642F0 013048e2
	stm      sp, {r0, fp}             ; 020642F4 01088de8
	ldr      r1, [sp, #0xd0]          ; 020642F8 d0109de5
	ldr      r0, [sp, #0xd4]          ; 020642FC d4009de5
	str      r1, [sp, #8]             ; 02064300 08108de5
	str      r0, [sp, #0xc]           ; 02064304 0c008de5
	ldr      r1, [sp, #0xd8]          ; 02064308 d8109de5
	ldr      r0, [sp, #0xdc]          ; 0206430C dc009de5
	str      r1, [sp, #0x10]          ; 02064310 10108de5
	str      r0, [sp, #0x14]          ; 02064314 14008de5
	ldr      r1, [sp, #0xe0]          ; 02064318 e0109de5
	ldr      r0, [sp, #0xe4]          ; 0206431C e4009de5
	str      r1, [sp, #0x18]          ; 02064320 18108de5
	str      r0, [sp, #0x1c]          ; 02064324 1c008de5
	ldr      r5, [sp, #0xe8]          ; 02064328 e8509de5
	mov      r0, sl                   ; 0206432C 0a00a0e1
	mov      r1, r4                   ; 02064330 0410a0e1
	mov      r2, sb                   ; 02064334 0920a0e1
	and      r3, r3, #0xff            ; 02064338 ff3003e2
	str      r5, [sp, #0x20]          ; 0206433C 20508de5
	b        .loc_02064440            ; 02064340 3e0000ea
.loc_02064344:
	mov      sb, fp                   ; 02064344 0b90a0e1
	mov      r5, sb                   ; 02064348 0950a0e1
	bl       Sub_02061F7C             ; 0206434C 0af7ffeb
	cmp      r0, #0                   ; 02064350 000050e3
	ble      .loc_02064370            ; 02064354 050000da
	add      r4, sp, #0x24            ; 02064358 24408de2
.loc_0206435C:
	strb     r5, [r4, r5]             ; 0206435C 0550c4e7
	add      r5, r5, #1               ; 02064360 015085e2
	bl       Sub_02061F7C             ; 02064364 04f7ffeb
	cmp      r5, r0                   ; 02064368 000055e1
	blt      .loc_0206435C            ; 0206436C faffffba
.loc_02064370:
	mov      r7, #0                   ; 02064370 0070a0e3
	bl       Sub_02061F7C             ; 02064374 00f7ffeb
	cmp      r0, #0                   ; 02064378 000050e3
	ble      .loc_020643EC            ; 0206437C 1a0000da
	add      r5, sp, #0x24            ; 02064380 24508de2
	add      r4, sp, #0x64            ; 02064384 64408de2
.loc_02064388:
	bl       Sub_02061F7C             ; 02064388 fbf6ffeb
	sub      r0, r0, r7               ; 0206438C 070040e0
	bl       Timer_020615C8           ; 02064390 8cf4ffeb
	mov      r6, r0                   ; 02064394 0060a0e1
	ldrb     r0, [r5, r6]             ; 02064398 0600d5e7
	add      sb, sb, #1               ; 0206439C 019089e2
	strb     r0, [r4, r7]             ; 020643A0 0700c4e7
	bl       Sub_02061F7C             ; 020643A4 f4f6ffeb
	sub      r0, r0, r7               ; 020643A8 070040e0
	sub      r0, r0, #1               ; 020643AC 010040e2
	cmp      r6, r0                   ; 020643B0 000056e1
	bge      .loc_020643DC            ; 020643B4 080000aa
.loc_020643B8:
	add      r0, r5, r6               ; 020643B8 060085e0
	ldrb     r0, [r0, #1]             ; 020643BC 0100d0e5
	strb     r0, [r5, r6]             ; 020643C0 0600c5e7
	add      r6, r6, #1               ; 020643C4 016086e2
	bl       Sub_02061F7C             ; 020643C8 ebf6ffeb
	sub      r0, r0, r7               ; 020643CC 070040e0
	sub      r0, r0, #1               ; 020643D0 010040e2
	cmp      r6, r0                   ; 020643D4 000056e1
	blt      .loc_020643B8            ; 020643D8 f6ffffba
.loc_020643DC:
	add      r7, r7, #1               ; 020643DC 017087e2
	bl       Sub_02061F7C             ; 020643E0 e5f6ffeb
	cmp      r7, r0                   ; 020643E4 000057e1
	blt      .loc_02064388            ; 020643E8 e6ffffba
.loc_020643EC:
	; func pointer
	ldr      r0, [pc, #0x60]          ; 020643EC 60009fe5
	sub      r3, r8, #1               ; 020643F0 013048e2
	stm      sp, {r0, fp}             ; 020643F4 01088de8
	ldr      r1, [sp, #0xd0]          ; 020643F8 d0109de5
	ldr      r0, [sp, #0xd4]          ; 020643FC d4009de5
	str      r1, [sp, #8]             ; 02064400 08108de5
	str      r0, [sp, #0xc]           ; 02064404 0c008de5
	ldr      r1, [sp, #0xd8]          ; 02064408 d8109de5
	ldr      r0, [sp, #0xdc]          ; 0206440C dc009de5
	str      r1, [sp, #0x10]          ; 02064410 10108de5
	str      r0, [sp, #0x14]          ; 02064414 14008de5
	ldr      r1, [sp, #0xe0]          ; 02064418 e0109de5
	ldr      r0, [sp, #0xe4]          ; 0206441C e4009de5
	str      r1, [sp, #0x18]          ; 02064420 18108de5
	str      r0, [sp, #0x1c]          ; 02064424 1c008de5
	ldr      r4, [sp, #0xe8]          ; 02064428 e8409de5
	add      r1, sp, #0x64            ; 0206442C 64108de2
	mov      r0, sl                   ; 02064430 0a00a0e1
	mov      r2, sb                   ; 02064434 0920a0e1
	and      r3, r3, #0xff            ; 02064438 ff3003e2
	str      r4, [sp, #0x20]          ; 0206443C 20408de5
.loc_02064440:
	bl       Sub_02065F58             ; 02064440 c40600eb
	mov      r0, #1                   ; 02064444 0100a0e3
	add      sp, sp, #0xa4            ; 02064448 a4d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206444C f08fbde8
	.word    0x02168F68          ; 02064450
	; func pointer -> Sub_02064DB8
	.word    0x02064DB8          ; 02064454
	.word    0xE59F201C          ; 02064458
	.word    0xE5923004          ; 0206445C
	.word    0xE3530000          ; 02064460
	.word    0x03A00000          ; 02064464
	.word    0x15830088          ; 02064468
	.word    0x15922004          ; 0206446C
	.word    0x13A00001          ; 02064470
	.word    0x1582108C          ; 02064474
	.word    0xE12FFF1E          ; 02064478
	.word    0x02168F68          ; 0206447C


Sub_02064480::
; Contains a loop
; arm at 0x02064480, 0x184 bytes
; calls: Sub_02065680, Sub_020610C0, GameGetContextField50, Sub_020680A0, Sub_02065658, Sub_02064A84, Sub_02067AAC, Sub_0206EE74 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02064480 f8402de9
	ldr      r7, [pc, #0x170]         ; 02064484 70719fe5
	mov      r4, #0                   ; 02064488 0040a0e3
	ldr      r0, [r7, #4]             ; 0206448C 040097e5
	mov      r5, #1                   ; 02064490 0150a0e3
	mov      r6, r4                   ; 02064494 0460a0e1
	strb     r5, [r0, #0xb05]         ; 02064498 055bc0e5
	bl       Sub_02065680             ; 0206449C 770400eb
	cmp      r0, #0                   ; 020644A0 000050e3
	movne    r0, r5                   ; 020644A4 0500a011
	popne    {r3, r4, r5, r6, r7, pc} ; 020644A8 f880bd18
	ldr      r0, [r7, #4]             ; 020644AC 040097e5
	cmp      r0, #0                   ; 020644B0 000050e3
	beq      .loc_020644D8            ; 020644B4 0700000a
	bl       Sub_020610C0             ; 020644B8 00f3ffeb
	cmp      r0, #0                   ; 020644BC 000050e3
	bne      .loc_020644D8            ; 020644C0 0400001a
	ldr      r3, [r7, #4]             ; 020644C4 043097e5
	ldr      r0, [r3, #0x24]          ; 020644C8 240093e5
	cmp      r0, #4                   ; 020644CC 040050e3
	cmpne    r0, #5                   ; 020644D0 05005013
	beq      .loc_020644E0            ; 020644D4 0100000a
.loc_020644D8:
	mvn      r0, #0                   ; 020644D8 0000e0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020644DC f880bde8
.loc_020644E0:
	ldr      r1, [pc, #0x118]         ; 020644E0 18119fe5
	mov      r2, #0                   ; 020644E4 0020a0e3
.loc_020644E8:
	ldr      r0, [r1, r2, lsl #2]     ; 020644E8 020191e7
	cmp      r0, #0                   ; 020644EC 000050e3
	movne    r6, #1                   ; 020644F0 0160a013
	bne      .loc_02064504            ; 020644F4 0200001a
	add      r2, r2, #1               ; 020644F8 012082e2
	cmp      r2, #0x20                ; 020644FC 200052e3
	blt      .loc_020644E8            ; 02064500 f8ffffba
.loc_02064504:
	cmp      r6, #0                   ; 02064504 000056e3
	bne      .loc_02064540            ; 02064508 0c00001a
	bl       GameGetContextField50    ; 0206450C 602a00eb
	mov      r0, r5                   ; 02064510 0500a0e1
	bl       Sub_020680A0             ; 02064514 e10e00eb
	bl       Sub_02065658             ; 02064518 4e0400eb
	mov      r0, #3                   ; 0206451C 0300a0e3
	bl       Sub_02064A84             ; 02064520 570100eb
	bl       Sub_02067AAC             ; 02064524 600d00eb
	bl       Sub_0206EE74             ; 02064528 512a00eb
	mov      r0, #0                   ; 0206452C 0000a0e3
	bl       GameSetScene             ; 02064530 1b2a00eb
	bl       Sub_02068554             ; 02064534 061000eb
	mov      r0, r5                   ; 02064538 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0206453C f880bde8
.loc_02064540:
	ldr      r6, [pc, #0xb4]          ; 02064540 b4609fe5
	strb     r5, [r3, #0x2d]          ; 02064544 2d50c3e5
	ldr      r0, [r6, #4]             ; 02064548 040096e5
	ldr      r0, [r0]                 ; 0206454C 000090e5
	bl       Sub_0204719C             ; 02064550 118bffeb
	bl       GameGetContextField50    ; 02064554 4e2a00eb
	cmp      r0, #1                   ; 02064558 010050e3
	ble      .loc_020645BC            ; 0206455C 160000da
.loc_02064560:
	mov      r7, r4                   ; 02064560 0470a0e1
	bl       GameGetContextField50    ; 02064564 4a2a00eb
	cmp      r0, #0                   ; 02064568 000050e3
	ble      .loc_020645B0            ; 0206456C 0f0000da
.loc_02064570:
	mov      r0, r7                   ; 02064570 0700a0e1
	bl       Sub_0206F1D4             ; 02064574 162b00eb
	ldr      r1, [r6, #4]             ; 02064578 041096e5
	ldr      r2, [r0]                 ; 0206457C 002090e5
	ldr      r1, [r1, #0x64]          ; 02064580 641091e5
	cmp      r2, r1                   ; 02064584 010052e1
	beq      .loc_020645A0            ; 02064588 0400000a
	ldrb     r3, [r0, #0x16]          ; 0206458C 1630d0e5
	mov      r0, r4                   ; 02064590 0400a0e1
	mov      r1, r4                   ; 02064594 0410a0e1
	mov      r2, r5                   ; 02064598 0520a0e1
	bl       Sub_02065030             ; 0206459C a30200eb
.loc_020645A0:
	add      r7, r7, #1               ; 020645A0 017087e2
	bl       GameGetContextField50    ; 020645A4 3a2a00eb
	cmp      r7, r0                   ; 020645A8 000057e1
	blt      .loc_02064570            ; 020645AC efffffba
.loc_020645B0:
	bl       GameGetContextField50    ; 020645B0 372a00eb
	cmp      r0, #1                   ; 020645B4 010050e3
	bgt      .loc_02064560            ; 020645B8 e8ffffca
.loc_020645BC:
	ldr      r0, [pc, #0x38]          ; 020645BC 38009fe5
	ldr      r0, [r0, #4]             ; 020645C0 040090e5
	strb     r4, [r0, #0x2d]          ; 020645C4 2d40c0e5
	bl       Sub_0206EE74             ; 020645C8 292a00eb
	mov      r0, r4                   ; 020645CC 0400a0e1
	bl       GameSetScene             ; 020645D0 f32900eb
	bl       Sub_02068554             ; 020645D4 de0f00eb
	bl       Sub_02064794             ; 020645D8 6d0000eb
	cmp      r0, #3                   ; 020645DC 030050e3
	beq      .loc_020645F4            ; 020645E0 0300000a
	bl       Sub_02065658             ; 020645E4 1b0400eb
	mov      r0, #3                   ; 020645E8 0300a0e3
	bl       Sub_02064A84             ; 020645EC 240100eb
	bl       Sub_02067AAC             ; 020645F0 2d0d00eb
.loc_020645F4:
	mov      r0, #0                   ; 020645F4 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020645F8 f880bde8
	.word    0x02168F68          ; 020645FC
	.word    0x02168F90          ; 02064600


Sub_02064604::
; General logic (not yet identified)
; arm at 0x02064604, 0x34 bytes
; calls: Sub_0206562C, GameGetContextField50
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02064604 08402de9
	ldr      r0, [pc, #0x24]          ; 02064608 24009fe5
	ldr      r0, [r0, #4]             ; 0206460C 040090e5
	cmp      r0, #0                   ; 02064610 000050e3
	beq      .loc_02064624            ; 02064614 0200000a
	bl       Sub_0206562C             ; 02064618 030400eb
	cmp      r0, #0                   ; 0206461C 000050e3
	bne      .loc_0206462C            ; 02064620 0100001a
.loc_02064624:
	mov      r0, #0                   ; 02064624 0000a0e3
	pop      {r3, pc}                 ; 02064628 0880bde8
.loc_0206462C:
	bl       GameGetContextField50    ; 0206462C 182a00eb
	pop      {r3, pc}                 ; 02064630 0880bde8
	.word    0x02168F68          ; 02064634


Sub_02064638::
; General logic (not yet identified)
; arm at 0x02064638, 0x48 bytes
; calls: Sub_0206562C, Sub_0206F204
; called from 7 known site(s)
	.arm
	push     {r4, lr}                 ; 02064638 10402de9
	ldr      r4, [pc, #0x38]          ; 0206463C 38409fe5
	ldr      r0, [r4, #4]             ; 02064640 040094e5
	cmp      r0, #0                   ; 02064644 000050e3
	beq      .loc_02064658            ; 02064648 0200000a
	bl       Sub_0206562C             ; 0206464C f60300eb
	cmp      r0, #0                   ; 02064650 000050e3
	bne      .loc_02064660            ; 02064654 0100001a
.loc_02064658:
	mov      r0, #0xff                ; 02064658 ff00a0e3
	pop      {r4, pc}                 ; 0206465C 1080bde8
.loc_02064660:
	ldr      r0, [r4, #4]             ; 02064660 040094e5
	ldr      r0, [r0, #0x64]          ; 02064664 640090e5
	bl       Sub_0206F204             ; 02064668 e52a00eb
	cmp      r0, #0                   ; 0206466C 000050e3
	moveq    r0, #0xff                ; 02064670 ff00a003
	ldrbne   r0, [r0, #0x16]          ; 02064674 1600d015
	pop      {r4, pc}                 ; 02064678 1080bde8
	.word    0x02168F68          ; 0206467C


Sub_02064680::
; Contains a loop
; arm at 0x02064680, 0x88 bytes
; calls: Sub_0206562C, MiCpuFill8, GameGetContextField50, Sub_0206F1D4
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02064680 70402de9
	ldr      r1, [pc, #0x74]          ; 02064684 74109fe5
	mov      r6, r0                   ; 02064688 0060a0e1
	ldr      r0, [r1, #4]             ; 0206468C 040091e5
	cmp      r0, #0                   ; 02064690 000050e3
	beq      .loc_020646A4            ; 02064694 0200000a
	bl       Sub_0206562C             ; 02064698 e30300eb
	cmp      r0, #0                   ; 0206469C 000050e3
	bne      .loc_020646AC            ; 020646A0 0100001a
.loc_020646A4:
	mov      r0, #0                   ; 020646A4 0000a0e3
	pop      {r4, r5, r6, pc}         ; 020646A8 7080bde8
.loc_020646AC:
	ldr      r4, [pc, #0x50]          ; 020646AC 50409fe5
	mov      r5, #0                   ; 020646B0 0050a0e3
	mov      r0, r4                   ; 020646B4 0400a0e1
	mov      r1, r5                   ; 020646B8 0510a0e1
	mov      r2, #0x20                ; 020646BC 2020a0e3
	bl       MiCpuFill8               ; 020646C0 308efeeb
	bl       GameGetContextField50    ; 020646C4 f22900eb
	cmp      r0, #0                   ; 020646C8 000050e3
	ble      .loc_020646F0            ; 020646CC 070000da
.loc_020646D0:
	mov      r0, r5                   ; 020646D0 0500a0e1
	bl       Sub_0206F1D4             ; 020646D4 be2a00eb
	ldrb     r0, [r0, #0x16]          ; 020646D8 1600d0e5
	strb     r0, [r4, r5]             ; 020646DC 0500c4e7
	add      r5, r5, #1               ; 020646E0 015085e2
	bl       GameGetContextField50    ; 020646E4 ea2900eb
	cmp      r5, r0                   ; 020646E8 000055e1
	blt      .loc_020646D0            ; 020646EC f7ffffba
.loc_020646F0:
	ldr      r0, [pc, #0xc]           ; 020646F0 0c009fe5
	str      r0, [r6]                 ; 020646F4 000086e5
	bl       GameGetContextField50    ; 020646F8 e52900eb
	pop      {r4, r5, r6, pc}         ; 020646FC 7080bde8
	.word    0x02168F68          ; 02064700
	.word    0x02168F70          ; 02064704


Sub_02064708::
; General logic (not yet identified)
; arm at 0x02064708, 0x44 bytes
; calls: Sub_0206562C, Sub_02064680, Memcpy_02064AD0
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 02064708 08402de9
	ldr      r0, [pc, #0x34]          ; 0206470C 34009fe5
	ldr      r0, [r0, #4]             ; 02064710 040090e5
	cmp      r0, #0                   ; 02064714 000050e3
	beq      .loc_02064728            ; 02064718 0200000a
	bl       Sub_0206562C             ; 0206471C c20300eb
	cmp      r0, #0                   ; 02064720 000050e3
	bne      .loc_02064730            ; 02064724 0100001a
.loc_02064728:
	mov      r0, #0                   ; 02064728 0000a0e3
	pop      {r3, pc}                 ; 0206472C 0880bde8
.loc_02064730:
	add      r0, sp, #0               ; 02064730 00008de2
	bl       Sub_02064680             ; 02064734 d1ffffeb
	mov      r1, r0                   ; 02064738 0010a0e1
	ldr      r0, [sp]                 ; 0206473C 00009de5
	bl       Memcpy_02064AD0          ; 02064740 e20000eb
	pop      {r3, pc}                 ; 02064744 0880bde8
	.word    0x02168F68          ; 02064748


Sub_0206474C::
; General logic (not yet identified)
; arm at 0x0206474C, 0x48 bytes
; calls: Sub_02064638, Sub_0206F268
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0206474C 10402de9
	ldr      r1, [pc, #0x38]          ; 02064750 38109fe5
	mov      r4, r0                   ; 02064754 0040a0e1
	ldr      r0, [r1, #4]             ; 02064758 040091e5
	cmp      r0, #0                   ; 0206475C 000050e3
	moveq    r0, #0                   ; 02064760 0000a003
	popeq    {r4, pc}                 ; 02064764 1080bd08
	bl       Sub_02064638             ; 02064768 b2ffffeb
	cmp      r4, r0                   ; 0206476C 000054e1
	moveq    r0, #0                   ; 02064770 0000a003
	popeq    {r4, pc}                 ; 02064774 1080bd08
	mov      r0, r4                   ; 02064778 0400a0e1
	bl       Sub_0206F268             ; 0206477C b92a00eb
	cmp      r0, #0                   ; 02064780 000050e3
	movne    r0, #1                   ; 02064784 0100a013
	moveq    r0, #0                   ; 02064788 0000a003
	pop      {r4, pc}                 ; 0206478C 1080bde8
	.word    0x02168F68          ; 02064790


Sub_02064794::
; Leaf function (calls nothing)
; arm at 0x02064794, 0x1C bytes
; called from 10 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02064794 10009fe5
	ldr      r0, [r0, #4]             ; 02064798 040090e5
	cmp      r0, #0                   ; 0206479C 000050e3
	ldrne    r0, [r0, #0x24]          ; 020647A0 24009015
	moveq    r0, #0                   ; 020647A4 0000a003
	bx       lr                       ; 020647A8 1eff2fe1
	.word    0x02168F68          ; 020647AC


Sub_020647B0::
; General logic (not yet identified)
; arm at 0x020647B0, 0x58 bytes
; calls: Sub_0206F1D4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020647B0 08402de9
	ldr      r0, [pc, #0x48]          ; 020647B4 48009fe5
	ldr      r1, [r0, #4]             ; 020647B8 041090e5
	cmp      r1, #0                   ; 020647BC 000051e3
	ldrne    r0, [r1, #0x96c]         ; 020647C0 6c099115
	cmpne    r0, #0                   ; 020647C4 00005013
	cmpne    r0, #9                   ; 020647C8 09005013
	cmpne    r0, #0xa                 ; 020647CC 0a005013
	cmpne    r0, #0xb                 ; 020647D0 0b005013
	ldrbne   r0, [r1, #0x35d]         ; 020647D4 5d03d115
	cmpne    r0, #0                   ; 020647D8 00005013
	ldrbne   r0, [r1, #0x366]         ; 020647DC 6603d115
	cmpne    r0, #0                   ; 020647E0 00005013
	moveq    r0, #0xff                ; 020647E4 ff00a003
	popeq    {r3, pc}                 ; 020647E8 0880bd08
	mov      r0, #0                   ; 020647EC 0000a0e3
	bl       Sub_0206F1D4             ; 020647F0 772a00eb
	cmp      r0, #0                   ; 020647F4 000050e3
	moveq    r0, #0xff                ; 020647F8 ff00a003
	ldrbne   r0, [r0, #0x16]          ; 020647FC 1600d015
	pop      {r3, pc}                 ; 02064800 0880bde8
	.word    0x02168F68          ; 02064804


Sub_02064808::
; General logic (not yet identified)
; arm at 0x02064808, 0x44 bytes
; calls: Sub_020647B0
; called from 9 known site(s)
	.arm
	push     {r4, lr}                 ; 02064808 10402de9
	ldr      r4, [pc, #0x34]          ; 0206480C 34409fe5
	ldr      r0, [r4, #4]             ; 02064810 040094e5
	cmp      r0, #0                   ; 02064814 000050e3
	moveq    r0, #0                   ; 02064818 0000a003
	popeq    {r4, pc}                 ; 0206481C 1080bd08
	bl       Sub_020647B0             ; 02064820 e2ffffeb
	cmp      r0, #0xff                ; 02064824 ff0050e3
	moveq    r0, #0                   ; 02064828 0000a003
	popeq    {r4, pc}                 ; 0206482C 1080bd08
	ldr      r0, [r4, #4]             ; 02064830 040094e5
	ldrb     r0, [r0, #0x366]         ; 02064834 6603d0e5
	cmp      r0, #2                   ; 02064838 020050e3
	moveq    r0, #1                   ; 0206483C 0100a003
	movne    r0, #0                   ; 02064840 0000a013
	pop      {r4, pc}                 ; 02064844 1080bde8
	.word    0x02168F68          ; 02064848


Sub_0206484C::
; General logic (not yet identified)
; arm at 0x0206484C, 0xA8 bytes
; calls: Timer_020615C8, Format_02049A20, Sub_02046E6C, Sub_02064C00, Thunk_02046ED8, Thunk_02047244
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0206484C 38402de9
	ldr      r4, [pc, #0x8c]          ; 02064850 8c409fe5
	ldr      r0, [r4, #4]             ; 02064854 040094e5
	ldr      r0, [r0]                 ; 02064858 000090e5
	cmp      r0, #0                   ; 0206485C 000050e3
	movne    r0, #0                   ; 02064860 0000a013
	popne    {r3, r4, r5, pc}         ; 02064864 3880bd18
	mov      r0, #0x4000              ; 02064868 0109a0e3
	bl       Timer_020615C8           ; 0206486C 55f3ffeb
	add      r0, r0, #0xc000          ; 02064870 030980e2
	lsl      r1, r0, #0x10            ; 02064874 0018a0e1
	mov      r0, #0                   ; 02064878 0000a0e3
	mov      r2, r0                   ; 0206487C 0020a0e1
	lsr      r1, r1, #0x10            ; 02064880 2118a0e1
	ldr      r5, [r4, #4]             ; 02064884 045094e5
	bl       Format_02049A20          ; 02064888 6494ffeb
	; func pointer
	ldr      r2, [pc, #0x54]          ; 0206488C 54209fe5
	mov      r1, r0                   ; 02064890 0010a0e1
	str      r2, [sp]                 ; 02064894 00208de5
	ldr      r0, [r4, #4]             ; 02064898 040094e5
	ldr      r2, [r5, #0x14]          ; 0206489C 142095e5
	ldr      r3, [r5, #0x18]          ; 020648A0 183095e5
	bl       Sub_02046E6C             ; 020648A4 7089ffeb
	mov      r5, r0                   ; 020648A8 0050a0e1
	bl       Sub_02064C00             ; 020648AC d30000eb
	cmp      r0, #0                   ; 020648B0 000050e3
	movne    r0, r5                   ; 020648B4 0500a011
	popne    {r3, r4, r5, pc}         ; 020648B8 3880bd18
	ldr      r0, [r4, #4]             ; 020648BC 040094e5
	; func pointer
	ldr      r1, [pc, #0x24]          ; 020648C0 24109fe5
	ldr      r0, [r0]                 ; 020648C4 000090e5
	bl       Thunk_02046ED8           ; 020648C8 8289ffeb
	ldr      r0, [r4, #4]             ; 020648CC 040094e5
	; func pointer
	ldr      r1, [pc, #0x18]          ; 020648D0 18109fe5
	ldr      r0, [r0]                 ; 020648D4 000090e5
	bl       Thunk_02047244           ; 020648D8 598affeb
	mov      r0, r5                   ; 020648DC 0500a0e1
	pop      {r3, r4, r5, pc}         ; 020648E0 3880bde8
	.word    0x02168F68          ; 020648E4
	; func pointer -> Sub_020655A8
	.word    0x020655A8          ; 020648E8
	; func pointer -> Sub_02067444
	.word    0x02067444          ; 020648EC
	; func pointer -> Sub_02067354
	.word    0x02067354          ; 020648F0


Sub_020648F4::
; Contains a loop
; arm at 0x020648F4, 0x60 bytes
; calls: Thunk_02047254
; called from 9 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020648F4 70402de9
	ldr      r1, [pc, #0x4c]          ; 020648F8 4c109fe5
	mov      r6, r0                   ; 020648FC 0060a0e1
	ldr      r0, [r1, #4]             ; 02064900 040091e5
	cmp      r0, #0                   ; 02064904 000050e3
	moveq    r0, #0                   ; 02064908 0000a003
	popeq    {r4, r5, r6, pc}         ; 0206490C 7080bd08
	ldr      r4, [pc, #0x38]          ; 02064910 38409fe5
	mov      r5, #0                   ; 02064914 0050a0e3
.loc_02064918:
	ldr      r0, [r4, r5, lsl #2]     ; 02064918 050194e7
	cmp      r0, #0                   ; 0206491C 000050e3
	beq      .loc_02064938            ; 02064920 0400000a
	bl       Thunk_02047254           ; 02064924 4a8affeb
	ldrb     r0, [r0, #1]             ; 02064928 0100d0e5
	cmp      r6, r0                   ; 0206492C 000056e1
	ldreq    r0, [r4, r5, lsl #2]     ; 02064930 05019407
	popeq    {r4, r5, r6, pc}         ; 02064934 7080bd08
.loc_02064938:
	add      r5, r5, #1               ; 02064938 015085e2
	cmp      r5, #0x20                ; 0206493C 200055e3
	blt      .loc_02064918            ; 02064940 f4ffffba
	mov      r0, #0                   ; 02064944 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02064948 7080bde8
	.word    0x02168F68          ; 0206494C
	.word    0x02168F90          ; 02064950


Sub_02064954::
; General logic (not yet identified)
; arm at 0x02064954, 0x18 bytes
; calls: Thunk_02047254
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 02064954 08402de9
	bl       Thunk_02047254           ; 02064958 3d8affeb
	cmp      r0, #0                   ; 0206495C 000050e3
	ldrbne   r0, [r0, #1]             ; 02064960 0100d015
	moveq    r0, #0xff                ; 02064964 ff00a003
	pop      {r3, pc}                 ; 02064968 0880bde8


Strlen_0206496C::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0206496C, 0x2C bytes, class: strlen
; called from 3 known site(s)
	.arm
	ldr      r2, [pc, #0x20]          ; 0206496C 20209fe5
	mov      r0, #0                   ; 02064970 0000a0e3
.loc_02064974:
	ldr      r1, [r2, r0, lsl #2]     ; 02064974 001192e7
	cmp      r1, #0                   ; 02064978 000051e3
	bxeq     lr                       ; 0206497C 1eff2f01
	add      r0, r0, #1               ; 02064980 010080e2
	cmp      r0, #0x20                ; 02064984 200050e3
	blt      .loc_02064974            ; 02064988 f9ffffba
	mvn      r0, #0                   ; 0206498C 0000e0e3
	bx       lr                       ; 02064990 1eff2fe1
	.word    0x02168F90          ; 02064994


Sub_02064998::
; General logic (not yet identified)
; arm at 0x02064998, 0x34 bytes
; calls: Memset_02007EC4
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02064998 10402de9
	mov      r4, #0                   ; 0206499C 0040a0e3
	ldr      r1, [pc, #0x1c]          ; 020649A0 1c109fe5
	mov      r0, r4                   ; 020649A4 0400a0e1
	mov      r2, #0x80                ; 020649A8 8020a0e3
	bl       Memset_02007EC4          ; 020649AC 448dfeeb
	ldr      r1, [pc, #0x10]          ; 020649B0 10109fe5
	mov      r0, r4                   ; 020649B4 0400a0e1
	mov      r2, #0x100               ; 020649B8 012ca0e3
	bl       Memset_02007EC4          ; 020649BC 408dfeeb
	pop      {r4, pc}                 ; 020649C0 1080bde8
	.word    0x02168F90          ; 020649C4
	.word    0x02169010          ; 020649C8


Thunk_020649CC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020649CC, 0x10 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 020649CC 04109fe5
	add      r0, r1, r0, lsl #2       ; 020649D0 000181e0
	bx       lr                       ; 020649D4 1eff2fe1
	.word    0x02168F90          ; 020649D8


Sub_020649DC::
; Contains a loop
; arm at 0x020649DC, 0x50 bytes
; calls: Thunk_02047254, Thunk_020649CC
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020649DC 70402de9
	ldr      r4, [pc, #0x40]          ; 020649E0 40409fe5
	mov      r6, r0                   ; 020649E4 0060a0e1
	mov      r5, #0                   ; 020649E8 0050a0e3
.loc_020649EC:
	ldr      r0, [r4, r5, lsl #2]     ; 020649EC 050194e7
	cmp      r0, #0                   ; 020649F0 000050e3
	beq      .loc_02064A14            ; 020649F4 0600000a
	bl       Thunk_02047254           ; 020649F8 158affeb
	ldr      r0, [r0, #4]             ; 020649FC 040090e5
	cmp      r6, r0                   ; 02064A00 000056e1
	bne      .loc_02064A14            ; 02064A04 0200001a
	mov      r0, r5                   ; 02064A08 0500a0e1
	bl       Thunk_020649CC           ; 02064A0C eeffffeb
	pop      {r4, r5, r6, pc}         ; 02064A10 7080bde8
.loc_02064A14:
	add      r5, r5, #1               ; 02064A14 015085e2
	cmp      r5, #0x20                ; 02064A18 200055e3
	blt      .loc_020649EC            ; 02064A1C f2ffffba
	mov      r0, #0                   ; 02064A20 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02064A24 7080bde8
	.word    0x02168F90          ; 02064A28


Thunk_02064A2C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02064A2C, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 02064A2C 04109fe5
	add      r0, r1, r0, lsl #3       ; 02064A30 800181e0
	bx       lr                       ; 02064A34 1eff2fe1
	.word    0x02169010          ; 02064A38


Sub_02064A3C::
; Contains a loop
; arm at 0x02064A3C, 0x48 bytes
; calls: Thunk_02047254
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02064A3C 70402de9
	ldr      r4, [pc, #0x38]          ; 02064A40 38409fe5
	mov      r6, r0                   ; 02064A44 0060a0e1
	mov      r5, #0                   ; 02064A48 0050a0e3
.loc_02064A4C:
	ldr      r0, [r4, r5, lsl #2]     ; 02064A4C 050194e7
	cmp      r0, #0                   ; 02064A50 000050e3
	beq      .loc_02064A6C            ; 02064A54 0400000a
	bl       Thunk_02047254           ; 02064A58 fd89ffeb
	ldrb     r0, [r0, #1]             ; 02064A5C 0100d0e5
	cmp      r6, r0                   ; 02064A60 000056e1
	moveq    r0, #1                   ; 02064A64 0100a003
	popeq    {r4, r5, r6, pc}         ; 02064A68 7080bd08
.loc_02064A6C:
	add      r5, r5, #1               ; 02064A6C 015085e2
	cmp      r5, #0x20                ; 02064A70 200055e3
	blt      .loc_02064A4C            ; 02064A74 f4ffffba
	mov      r0, #0                   ; 02064A78 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02064A7C 7080bde8
	.word    0x02168F90          ; 02064A80


Sub_02064A84::
; Leaf function (calls nothing)
; arm at 0x02064A84, 0x20 bytes
; called from 8 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 02064A84 14109fe5
	ldr      r3, [r1, #4]             ; 02064A88 043091e5
	ldr      r2, [r3, #0x24]          ; 02064A8C 242093e5
	str      r2, [r3, #0x28]          ; 02064A90 282083e5
	ldr      r1, [r1, #4]             ; 02064A94 041091e5
	str      r0, [r1, #0x24]          ; 02064A98 240081e5
	bx       lr                       ; 02064A9C 1eff2fe1
	.word    0x02168F68          ; 02064AA0


Sub_02064AA4::
; General logic (not yet identified)
; arm at 0x02064AA4, 0x2C bytes
; calls: Sub_0206F268, Sub_0206EFBC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02064AA4 38402de9
	mov      r5, r0                   ; 02064AA8 0050a0e1
	bl       Sub_0206F268             ; 02064AAC ed2900eb
	cmp      r0, #0                   ; 02064AB0 000050e3
	moveq    r0, #0                   ; 02064AB4 0000a003
	popeq    {r3, r4, r5, pc}         ; 02064AB8 3880bd08
	ldr      r4, [r0]                 ; 02064ABC 004090e5
	mov      r0, r5                   ; 02064AC0 0500a0e1
	bl       Sub_0206EFBC             ; 02064AC4 3c2900eb
	mov      r0, r4                   ; 02064AC8 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02064ACC 3880bde8


Memcpy_02064AD0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02064AD0, 0x34 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02064AD0 08402de9
	mov      ip, #0                   ; 02064AD4 00c0a0e3
	mov      lr, ip                   ; 02064AD8 0ce0a0e1
	cmp      r1, #0                   ; 02064ADC 000051e3
	ble      .loc_02064AFC            ; 02064AE0 050000da
	mov      r3, #1                   ; 02064AE4 0130a0e3
.loc_02064AE8:
	ldrb     r2, [r0, lr]             ; 02064AE8 0e20d0e7
	add      lr, lr, #1               ; 02064AEC 01e08ee2
	cmp      lr, r1                   ; 02064AF0 01005ee1
	orr      ip, ip, r3, lsl r2       ; 02064AF4 13c28ce1
	blt      .loc_02064AE8            ; 02064AF8 faffffba
.loc_02064AFC:
	mov      r0, ip                   ; 02064AFC 0c00a0e1
	pop      {r3, pc}                 ; 02064B00 0880bde8


Sub_02064B04::
; Contains a loop
; arm at 0x02064B04, 0xFC bytes
; calls: Sub_02063360, Sub_020679FC, Sub_02061DDC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02064B04 70402de9
	movs     r6, r0                   ; 02064B08 0060b0e1
	moveq    r0, #0                   ; 02064B0C 0000a003
	popeq    {r4, r5, r6, pc}         ; 02064B10 7080bd08
	cmp      r6, #4                   ; 02064B14 040056e3
	addls    pc, pc, r6, lsl #2       ; 02064B18 06f18f90
	b        .loc_02064B60            ; 02064B1C 0f0000ea
.loc_02064B20:
	b        .loc_02064B60            ; 02064B20 0e0000ea
.loc_02064B24:
	b        .loc_02064B34            ; 02064B24 020000ea
.loc_02064B28:
	b        .loc_02064B40            ; 02064B28 040000ea
.loc_02064B2C:
	b        .loc_02064B4C            ; 02064B2C 060000ea
.loc_02064B30:
	b        .loc_02064B58            ; 02064B30 080000ea
.loc_02064B34:
	mov      r5, #9                   ; 02064B34 0950a0e3
	sub      r4, r5, #0xa             ; 02064B38 0a4045e2
	b        .loc_02064B60            ; 02064B3C 070000ea
.loc_02064B40:
	mov      r5, #9                   ; 02064B40 0950a0e3
	sub      r4, r5, #0xb             ; 02064B44 0b4045e2
	b        .loc_02064B60            ; 02064B48 040000ea
.loc_02064B4C:
	mov      r5, #6                   ; 02064B4C 0650a0e3
	sub      r4, r5, #0x10            ; 02064B50 104045e2
	b        .loc_02064B60            ; 02064B54 010000ea
.loc_02064B58:
	mov      r5, #6                   ; 02064B58 0650a0e3
	sub      r4, r5, #0x1a            ; 02064B5C 1a4045e2
.loc_02064B60:
	ldr      r0, [pc, #0x88]          ; 02064B60 88009fe5
	ldr      r1, [r0, #4]             ; 02064B64 041090e5
	ldr      r0, [r1, #0x24]          ; 02064B68 240091e5
	cmp      r0, #1                   ; 02064B6C 010050e3
	beq      .loc_02064B88            ; 02064B70 0400000a
	cmp      r0, #2                   ; 02064B74 020050e3
	beq      .loc_02064BA0            ; 02064B78 0800000a
	cmp      r0, #4                   ; 02064B7C 040050e3
	beq      .loc_02064BBC            ; 02064B80 0d00000a
	b        .loc_02064BD4            ; 02064B84 120000ea
.loc_02064B88:
	ldr      r1, [pc, #0x64]          ; 02064B88 64109fe5
	mov      r0, r5                   ; 02064B8C 0500a0e1
	add      r4, r4, r1               ; 02064B90 014084e0
.loc_02064B94:
	mov      r1, r4                   ; 02064B94 0410a0e1
	bl       Sub_02063360             ; 02064B98 f0f9ffeb
	b        .loc_02064BDC            ; 02064B9C 0e0000ea
.loc_02064BA0:
	ldr      r1, [r1, #0x94]          ; 02064BA0 941091e5
	ldr      r0, [pc, #0x48]          ; 02064BA4 48009fe5
	cmp      r1, #1                   ; 02064BA8 010051e3
	add      r4, r4, r0               ; 02064BAC 004084e0
	bge      .loc_02064BDC            ; 02064BB0 090000aa
	mov      r0, r5                   ; 02064BB4 0500a0e1
	b        .loc_02064B94            ; 02064BB8 f5ffffea
.loc_02064BBC:
	ldr      r1, [pc, #0x34]          ; 02064BBC 34109fe5
	mov      r0, r5                   ; 02064BC0 0500a0e1
	add      r4, r4, r1               ; 02064BC4 014084e0
	mov      r1, r4                   ; 02064BC8 0410a0e1
	bl       Sub_020679FC             ; 02064BCC 8a0b00eb
	b        .loc_02064BDC            ; 02064BD0 010000ea
.loc_02064BD4:
	ldr      r0, [pc, #0x20]          ; 02064BD4 20009fe5
	add      r4, r4, r0               ; 02064BD8 004084e0
.loc_02064BDC:
	mov      r0, r5                   ; 02064BDC 0500a0e1
	mov      r1, r4                   ; 02064BE0 0410a0e1
	bl       Sub_02061DDC             ; 02064BE4 7cf4ffeb
	mov      r0, r6                   ; 02064BE8 0600a0e1
	pop      {r4, r5, r6, pc}         ; 02064BEC 7080bde8
	.word    0x02168F68          ; 02064BF0
	.word    0xFFFF11B8          ; 02064BF4
	.word    0xFFFEC398          ; 02064BF8
	.word    0xFFFE9C88          ; 02064BFC


Sub_02064C00::
; General logic (not yet identified)
; arm at 0x02064C00, 0xA4 bytes
; calls: Sub_02063360
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02064C00 10402de9
	movs     r4, r0                   ; 02064C04 0040b0e1
	moveq    r0, #0                   ; 02064C08 0000a003
	popeq    {r4, pc}                 ; 02064C0C 1080bd08
	cmp      r4, #7                   ; 02064C10 070054e3
	addls    pc, pc, r4, lsl #2       ; 02064C14 04f18f90
	b        .loc_02064C84            ; 02064C18 190000ea
.loc_02064C1C:
	b        .loc_02064C84            ; 02064C1C 180000ea
.loc_02064C20:
	b        .loc_02064C3C            ; 02064C20 050000ea
.loc_02064C24:
	b        .loc_02064C48            ; 02064C24 070000ea
.loc_02064C28:
	b        .loc_02064C58            ; 02064C28 0a0000ea
.loc_02064C2C:
	b        .loc_02064C64            ; 02064C2C 0c0000ea
.loc_02064C30:
	b        .loc_02064C48            ; 02064C30 040000ea
.loc_02064C34:
	b        .loc_02064C70            ; 02064C34 0d0000ea
.loc_02064C38:
	b        .loc_02064C7C            ; 02064C38 0f0000ea
.loc_02064C3C:
	mov      r0, #9                   ; 02064C3C 0900a0e3
	sub      r2, r0, #0xa             ; 02064C40 0a2040e2
	b        .loc_02064C84            ; 02064C44 0e0000ea
.loc_02064C48:
	mov      r0, #0                   ; 02064C48 0000a0e3
	mov      r2, r0                   ; 02064C4C 0020a0e1
	mov      r4, r0                   ; 02064C50 0040a0e1
	b        .loc_02064C84            ; 02064C54 0a0000ea
.loc_02064C58:
	mov      r0, #6                   ; 02064C58 0600a0e3
	sub      r2, r0, #0x10            ; 02064C5C 102040e2
	b        .loc_02064C84            ; 02064C60 070000ea
.loc_02064C64:
	mov      r0, #6                   ; 02064C64 0600a0e3
	sub      r2, r0, #0x24            ; 02064C68 242040e2
	b        .loc_02064C84            ; 02064C6C 040000ea
.loc_02064C70:
	mov      r0, #6                   ; 02064C70 0600a0e3
	sub      r2, r0, #0x4c            ; 02064C74 4c2040e2
	b        .loc_02064C84            ; 02064C78 010000ea
.loc_02064C7C:
	mov      r0, #6                   ; 02064C7C 0600a0e3
	sub      r2, r0, #0x56            ; 02064C80 562040e2
.loc_02064C84:
	cmp      r0, #0                   ; 02064C84 000050e3
	beq      .loc_02064C98            ; 02064C88 0200000a
	ldr      r1, [pc, #0xc]           ; 02064C8C 0c109fe5
	add      r1, r2, r1               ; 02064C90 011082e0
	bl       Sub_02063360             ; 02064C94 b1f9ffeb
.loc_02064C98:
	mov      r0, r4                   ; 02064C98 0400a0e1
	pop      {r4, pc}                 ; 02064C9C 1080bde8
	.word    0xFFFEFA48          ; 02064CA0


Sub_02064CA4::
; General logic (not yet identified)
; arm at 0x02064CA4, 0x94 bytes
; calls: Sub_020610C0, Sub_020648F4, Sub_0206F268, Sub_02065030, Thunk_0204717C
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02064CA4 38402de9
	ldr      r4, [pc, #0x84]          ; 02064CA8 84409fe5
	mov      r5, r0                   ; 02064CAC 0050a0e1
	ldr      r0, [r4, #4]             ; 02064CB0 040094e5
	cmp      r0, #0                   ; 02064CB4 000050e3
	beq      .loc_02064CDC            ; 02064CB8 0700000a
	bl       Sub_020610C0             ; 02064CBC fff0ffeb
	cmp      r0, #0                   ; 02064CC0 000050e3
	bne      .loc_02064CDC            ; 02064CC4 0400001a
	ldr      r0, [r4, #4]             ; 02064CC8 040094e5
	ldr      r0, [r0, #0x24]          ; 02064CCC 240090e5
	cmp      r0, #4                   ; 02064CD0 040050e3
	cmpne    r0, #5                   ; 02064CD4 05005013
	beq      .loc_02064CE4            ; 02064CD8 0100000a
.loc_02064CDC:
	mvn      r0, #0                   ; 02064CDC 0000e0e3
	pop      {r3, r4, r5, pc}         ; 02064CE0 3880bde8
.loc_02064CE4:
	mov      r0, r5                   ; 02064CE4 0500a0e1
	bl       Sub_020648F4             ; 02064CE8 01ffffeb
	cmp      r0, #0                   ; 02064CEC 000050e3
	bne      .loc_02064D28            ; 02064CF0 0c00001a
	mov      r0, r5                   ; 02064CF4 0500a0e1
	bl       Sub_0206F268             ; 02064CF8 5a2900eb
	cmp      r0, #0                   ; 02064CFC 000050e3
	mvneq    r0, #1                   ; 02064D00 0100e003
	popeq    {r3, r4, r5, pc}         ; 02064D04 3880bd08
	ldrb     r3, [r0, #0x16]          ; 02064D08 1630d0e5
	mov      r4, #0                   ; 02064D0C 0040a0e3
	mov      r0, r4                   ; 02064D10 0400a0e1
	mov      r1, r4                   ; 02064D14 0410a0e1
	mov      r2, #1                   ; 02064D18 0120a0e3
	bl       Sub_02065030             ; 02064D1C c30000eb
	mov      r0, r4                   ; 02064D20 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02064D24 3880bde8
.loc_02064D28:
	bl       Thunk_0204717C           ; 02064D28 1389ffeb
	mov      r0, #0                   ; 02064D2C 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02064D30 3880bde8
	.word    0x02168F68          ; 02064D34


Timer_02064D38::
; General logic (not yet identified)
; arm at 0x02064D38, 0x60 bytes, class: timer
; calls: Sub_02064A84, Timer_02062044
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02064D38 38402de9
	movs     r5, r0                   ; 02064D3C 0050b0e1
	mov      r4, r1                   ; 02064D40 0140a0e1
	bne      .loc_02064D64            ; 02064D44 0600001a
	ldr      r1, [pc, #0x44]          ; 02064D48 44109fe5
	mov      r0, #3                   ; 02064D4C 0300a0e3
	ldr      r1, [r1, #4]             ; 02064D50 041091e5
	str      r4, [r1, #0x64]          ; 02064D54 644081e5
	bl       Sub_02064A84             ; 02064D58 49ffffeb
	bl       Timer_02062044           ; 02064D5C b8f4ffeb
	b        .loc_02064D6C            ; 02064D60 010000ea
.loc_02064D64:
	mov      r0, #0                   ; 02064D64 0000a0e3
	bl       Sub_02064A84             ; 02064D68 45ffffeb
.loc_02064D6C:
	ldr      r0, [pc, #0x20]          ; 02064D6C 20009fe5
	ldr      r0, [r0, #4]             ; 02064D70 040090e5
	ldr      r3, [r0, #0x70]          ; 02064D74 703090e5
	cmp      r3, #0                   ; 02064D78 000053e3
	popeq    {r3, r4, r5, pc}         ; 02064D7C 3880bd08
	ldr      r2, [r0, #0x74]          ; 02064D80 742090e5
	mov      r0, r5                   ; 02064D84 0500a0e1
	mov      r1, r4                   ; 02064D88 0410a0e1
	blx      r3                       ; 02064D8C 33ff2fe1
	pop      {r3, r4, r5, pc}         ; 02064D90 3880bde8
	.word    0x02168F68          ; 02064D94


Sub_02064D98::
; Leaf function (calls nothing)
; arm at 0x02064D98, 0x20 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02064D98 08402de9
	ldr      r2, [pc, #0x10]          ; 02064D9C 10209fe5
	ldr      r3, [r2, #4]             ; 02064DA0 043092e5
	ldr      r2, [r3, #0x7c]          ; 02064DA4 7c2093e5
	ldr      r3, [r3, #0x78]          ; 02064DA8 783093e5
	blx      r3                       ; 02064DAC 33ff2fe1
	pop      {r3, pc}                 ; 02064DB0 0880bde8
	.word    0x02168F68          ; 02064DB4


Sub_02064DB8::
; General logic (not yet identified)
; arm at 0x02064DB8, 0xD4 bytes
; calls: Sub_02064A84, Sub_02067AAC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02064DB8 f8402de9
	sub      sp, sp, #8               ; 02064DBC 08d04de2
	movs     r7, r0                   ; 02064DC0 0070b0e1
	mov      r6, r1                   ; 02064DC4 0160a0e1
	mov      r5, r2                   ; 02064DC8 0250a0e1
	mov      r4, r3                   ; 02064DCC 0340a0e1
	bne      .loc_02064E00            ; 02064DD0 0a00001a
	cmp      r6, #0                   ; 02064DD4 000056e3
	beq      .loc_02064E00            ; 02064DD8 0800000a
	ldr      r0, [pc, #0xa4]          ; 02064DDC a4009fe5
	ldr      r0, [r0, #4]             ; 02064DE0 040090e5
	ldr      r0, [r0, #0x96c]         ; 02064DE4 6c0990e5
	cmp      r0, #0                   ; 02064DE8 000050e3
	bne      .loc_02064E10            ; 02064DEC 0700001a
	mov      r0, #3                   ; 02064DF0 0300a0e3
	bl       Sub_02064A84             ; 02064DF4 22ffffeb
	bl       Sub_02067AAC             ; 02064DF8 2b0b00eb
	b        .loc_02064E10            ; 02064DFC 030000ea
.loc_02064E00:
	cmp      r7, #0                   ; 02064E00 000057e3
	bne      .loc_02064E10            ; 02064E04 0100001a
	mov      r0, #5                   ; 02064E08 0500a0e3
	bl       Sub_02064A84             ; 02064E0C 1cffffeb
.loc_02064E10:
	ldr      r0, [pc, #0x70]          ; 02064E10 70009fe5
	ldr      r3, [r0, #4]             ; 02064E14 043090e5
	ldrb     r0, [r3, #0xb05]         ; 02064E18 050bd3e5
	cmp      r0, #0                   ; 02064E1C 000050e3
	bne      .loc_02064E4C            ; 02064E20 0900001a
	ldr      r1, [sp, #0x20]          ; 02064E24 20109de5
	mov      r0, r7                   ; 02064E28 0700a0e1
	str      r1, [sp]                 ; 02064E2C 00108de5
	ldr      r2, [r3, #0x84]          ; 02064E30 842093e5
	mov      r1, r6                   ; 02064E34 0610a0e1
	str      r2, [sp, #4]             ; 02064E38 04208de5
	ldr      r6, [r3, #0x80]          ; 02064E3C 806093e5
	mov      r2, r5                   ; 02064E40 0520a0e1
	mov      r3, r4                   ; 02064E44 0430a0e1
	blx      r6                       ; 02064E48 36ff2fe1
.loc_02064E4C:
	cmp      r7, #0                   ; 02064E4C 000057e3
	ldrne    r0, [pc, #0x30]          ; 02064E50 30009f15
	ldrne    r0, [r0, #4]             ; 02064E54 04009015
	cmpne    r0, #0                   ; 02064E58 00005013
	addeq    sp, sp, #8               ; 02064E5C 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02064E60 f880bd08
	ldr      r0, [r0, #0x24]          ; 02064E64 240090e5
	sub      r0, r0, #4               ; 02064E68 040040e2
	cmp      r0, #1                   ; 02064E6C 010050e3
	addhi    sp, sp, #8               ; 02064E70 08d08d82
	pophi    {r3, r4, r5, r6, r7, pc} ; 02064E74 f880bd88
	mov      r0, #3                   ; 02064E78 0300a0e3
	bl       Sub_02064A84             ; 02064E7C 00ffffeb
	add      sp, sp, #8               ; 02064E80 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02064E84 f880bde8
	.word    0x02168F68          ; 02064E88


Sub_02064E8C::
; General logic (not yet identified)
; arm at 0x02064E8C, 0x38 bytes
; calls: Sub_02064B04
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02064E8C 08402de9
	ldr      r1, [r1, #4]             ; 02064E90 041091e5
	ldr      r0, [pc, #0x20]          ; 02064E94 20009fe5
	cmp      r1, r0                   ; 02064E98 000051e1
	ldrne    r0, [pc, #0x1c]          ; 02064E9C 1c009f15
	cmpne    r1, r0                   ; 02064EA0 00005111
	addne    r0, r0, #0x200           ; 02064EA4 020c8012
	cmpne    r1, r0                   ; 02064EA8 00005111
	popeq    {r3, pc}                 ; 02064EAC 0880bd08
	mov      r0, #3                   ; 02064EB0 0300a0e3
	bl       Sub_02064B04             ; 02064EB4 12ffffeb
	pop      {r3, pc}                 ; 02064EB8 0880bde8
	.word    0x00000603          ; 02064EBC
	.word    0x00000901          ; 02064EC0


Sub_02064EC4::
; References strings: "GPCM"
; arm at 0x02064EC4, 0x160 bytes
; calls: Strlen, Strlen_0201C66C, Strlen_0201ECA4, Memcpy_0201EADC, Sub_02020068, Sub_0206794C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02064EC4 f8472de9
	sub      sp, sp, #0xc             ; 02064EC8 0cd04de2
	add      sb, sp, #0               ; 02064ECC 00908de2
	mov      r8, #0                   ; 02064ED0 0080a0e3
	mov      r5, r1                   ; 02064ED4 0150a0e1
	strb     r8, [sb]                 ; 02064ED8 0080c9e5
	strb     r8, [sb, #1]             ; 02064EDC 0180c9e5
	strb     r8, [sb, #2]             ; 02064EE0 0280c9e5
	strb     r8, [sb, #3]             ; 02064EE4 0380c9e5
	strb     r8, [sb, #4]             ; 02064EE8 0480c9e5
	strb     r8, [sb, #5]             ; 02064EEC 0580c9e5
	strb     r8, [sb, #6]             ; 02064EF0 0680c9e5
	strb     r8, [sb, #7]             ; 02064EF4 0780c9e5
	strb     r8, [sb, #8]             ; 02064EF8 0880c9e5
	strb     r8, [sb, #9]             ; 02064EFC 0980c9e5
	strb     r8, [sb, #0xa]           ; 02064F00 0a80c9e5
	strb     r8, [sb, #0xb]           ; 02064F04 0b80c9e5
	; string "GPCM"
	ldr      r7, [pc, #0x108]         ; 02064F08 08719fe5
	mov      r6, r0                   ; 02064F0C 0060a0e1
	ldr      r4, [r5, #8]             ; 02064F10 084095e5
	mov      r0, r7                   ; 02064F14 0700a0e1
	bl       Strlen                   ; 02064F18 b6e6feeb
	mov      r2, r0                   ; 02064F1C 0020a0e1
	mov      r0, r4                   ; 02064F20 0400a0e1
	mov      r1, r7                   ; 02064F24 0710a0e1
	bl       Strlen_0201C66C          ; 02064F28 cfddfeeb
	cmp      r0, #0                   ; 02064F2C 000050e3
	addne    sp, sp, #0xc             ; 02064F30 0cd08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02064F34 f887bd18
	mov      r0, r7                   ; 02064F38 0700a0e1
	bl       Strlen                   ; 02064F3C ade6feeb
	add      r4, r4, r0               ; 02064F40 004084e0
	mov      r0, r4                   ; 02064F44 0400a0e1
	mov      r1, #0x76                ; 02064F48 7610a0e3
	bl       Strlen_0201ECA4          ; 02064F4C 54e7feeb
	sub      sl, r0, r4               ; 02064F50 04a040e0
	mov      r0, sb                   ; 02064F54 0900a0e1
	mov      r1, r4                   ; 02064F58 0410a0e1
	mov      r2, sl                   ; 02064F5C 0a20a0e1
	bl       Memcpy_0201EADC          ; 02064F60 dde6feeb
	cmp      sl, #0xa                 ; 02064F64 0a005ae3
	addhi    sp, sp, #0xc             ; 02064F68 0cd08d82
	pophi    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02064F6C f887bd88
	mov      r0, sb                   ; 02064F70 0900a0e1
	mov      r1, r8                   ; 02064F74 0810a0e1
	mov      r2, #0xa                 ; 02064F78 0a20a0e3
	bl       Sub_02020068             ; 02064F7C 39ecfeeb
	cmp      r0, #0x5a                ; 02064F80 5a0050e3
	addne    sp, sp, #0xc             ; 02064F84 0cd08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02064F88 f887bd18
	; ptr 0x0215145C
	ldr      r7, [pc, #0x88]          ; 02064F8C 88709fe5
	add      r1, sl, #1               ; 02064F90 01108ae2
	mov      r0, r7                   ; 02064F94 0700a0e1
	add      r4, r4, r1               ; 02064F98 014084e0
	bl       Strlen                   ; 02064F9C 95e6feeb
	mov      r2, r0                   ; 02064FA0 0020a0e1
	mov      r0, r4                   ; 02064FA4 0400a0e1
	mov      r1, r7                   ; 02064FA8 0710a0e1
	bl       Strlen_0201C66C          ; 02064FAC aeddfeeb
	cmp      r0, #0                   ; 02064FB0 000050e3
	addne    sp, sp, #0xc             ; 02064FB4 0cd08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02064FB8 f887bd18
	ldr      r0, [pc, #0x5c]          ; 02064FBC 5c009fe5
	ldr      r1, [r0, #4]             ; 02064FC0 041090e5
	ldr      r0, [r1, #0x24]          ; 02064FC4 240091e5
	cmp      r0, #4                   ; 02064FC8 040050e3
	beq      .loc_02064FF4            ; 02064FCC 0800000a
	cmp      r0, #5                   ; 02064FD0 050050e3
	addne    sp, sp, #0xc             ; 02064FD4 0cd08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02064FD8 f887bd18
	ldrb     r0, [r1, #0x364]         ; 02064FDC 6403d1e5
	cmp      r0, #2                   ; 02064FE0 020050e3
	ldrbne   r0, [r1, #0x364]         ; 02064FE4 6403d115
	cmpne    r0, #3                   ; 02064FE8 03005013
	addne    sp, sp, #0xc             ; 02064FEC 0cd08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02064FF0 f887bd18
.loc_02064FF4:
	; ptr 0x0215145C
	ldr      r0, [pc, #0x20]          ; 02064FF4 20009fe5
	bl       Strlen                   ; 02064FF8 7ee6feeb
	mov      r2, r0                   ; 02064FFC 0020a0e1
	ldr      r1, [r5]                 ; 02065000 001095e5
	mov      r0, r6                   ; 02065004 0600a0e1
	add      r2, r4, r2               ; 02065008 022084e0
	bl       Sub_0206794C             ; 0206500C 4e0a00eb
	add      sp, sp, #0xc             ; 02065010 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02065014 f887bde8
	; ptr to string "GPCM"
	.word    0x02151454          ; 02065018
	.word    0x0215145C          ; 0206501C
	.word    0x02168F68          ; 02065020


Thunk_02065024::
; Thunk/veneer: forwards control to another routine
; arm at 0x02065024, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02065024 00c09fe5
	bx       ip                       ; 02065028 1cff2fe1
	; func pointer -> Timer_0206FFDC
	.word    0x0206FFDC          ; 0206502C


Sub_02065030::
; Contains a loop
; arm at 0x02065030, 0x558 bytes
; calls: Sub_02068204, Thunk_02047254, Sub_0206F268, Sub_0207033C, Sub_0206F1B0, Sub_02064AA4, Sub_0206E354, Sub_020648F4 ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02065030 f84f2de9
	sub      sp, sp, #0x18            ; 02065034 18d04de2
	mov      r4, #0                   ; 02065038 0040a0e3
	str      r4, [sp, #0x10]          ; 0206503C 10408de5
	ldr      fp, [sp, #0x10]          ; 02065040 10b09de5
	mov      sl, r0                   ; 02065044 00a0a0e1
	mov      r4, r1                   ; 02065048 0140a0e1
	mov      r8, r2                   ; 0206504C 0280a0e1
	mov      r6, r3                   ; 02065050 0360a0e1
	bl       Sub_02068204             ; 02065054 6a0c00eb
	cmp      r0, #0                   ; 02065058 000050e3
	addne    sp, sp, #0x18            ; 0206505C 18d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02065060 f88fbd18
	cmp      r4, #4                   ; 02065064 040054e3
	addls    pc, pc, r4, lsl #2       ; 02065068 04f18f90
	b        .loc_020650AC            ; 0206506C 0e0000ea
.loc_02065070:
	b        .loc_02065084            ; 02065070 030000ea
.loc_02065074:
	b        .loc_02065084            ; 02065074 020000ea
.loc_02065078:
	b        .loc_02065094            ; 02065078 050000ea
.loc_0206507C:
	b        .loc_02065094            ; 0206507C 040000ea
.loc_02065080:
	b        .loc_020650A0            ; 02065080 060000ea
.loc_02065084:
	ldr      r7, [sp, #0x10]          ; 02065084 10709de5
	mov      r0, r7                   ; 02065088 0700a0e1
.loc_0206508C:
	str      r0, [sp, #0xc]           ; 0206508C 0c008de5
	b        .loc_020650AC            ; 02065090 050000ea
.loc_02065094:
	mov      r7, #6                   ; 02065094 0670a0e3
	ldr      r0, [pc, #0x4d4]         ; 02065098 d4049fe5
	b        .loc_0206508C            ; 0206509C faffffea
.loc_020650A0:
	ldr      r0, [pc, #0x4d0]         ; 020650A0 d0049fe5
	mov      r7, #9                   ; 020650A4 0970a0e3
	str      r0, [sp, #0xc]           ; 020650A8 0c008de5
.loc_020650AC:
	cmp      r7, #0                   ; 020650AC 000057e3
	bne      .loc_020651B0            ; 020650B0 3e00001a
	cmp      r8, #0                   ; 020650B4 000058e3
	ldr      sb, [pc, #0x4bc]         ; 020650B8 bc949fe5
	bne      .loc_020650E0            ; 020650BC 0700001a
	mov      r0, sl                   ; 020650C0 0a00a0e1
	bl       Thunk_02047254           ; 020650C4 6288ffeb
	movs     r5, r0                   ; 020650C8 0050b0e1
	addeq    sp, sp, #0x18            ; 020650CC 18d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020650D0 f88fbd08
	ldrb     r0, [r5, #1]             ; 020650D4 0100d5e5
	str      r0, [sp, #0x14]          ; 020650D8 14008de5
	b        .loc_020650E4            ; 020650DC 000000ea
.loc_020650E0:
	str      r6, [sp, #0x14]          ; 020650E0 14608de5
.loc_020650E4:
	ldr      r0, [sp, #0x14]          ; 020650E4 14009de5
	bl       Sub_0206F268             ; 020650E8 5e2800eb
	cmp      r0, #0                   ; 020650EC 000050e3
	movne    r0, #1                   ; 020650F0 0100a013
	strne    r0, [sp, #8]             ; 020650F4 08008d15
	moveq    r0, #0                   ; 020650F8 0000a003
	streq    r0, [sp, #8]             ; 020650FC 08008d05
	cmp      r8, #0                   ; 02065100 000058e3
	bne      .loc_02065110            ; 02065104 0100001a
	ldr      r0, [sp, #0x14]          ; 02065108 14009de5
	bl       Sub_0207033C             ; 0206510C 8a2c00eb
.loc_02065110:
	bl       Sub_0206F1B0             ; 02065110 262800eb
	cmp      r0, #0                   ; 02065114 000050e3
	beq      .loc_02065130            ; 02065118 0400000a
	bl       Sub_0206F1B0             ; 0206511C 232800eb
	ldrb     r1, [r0, #0x16]          ; 02065120 1610d0e5
	ldr      r0, [sp, #0x14]          ; 02065124 14009de5
	cmp      r0, r1                   ; 02065128 010050e1
	moveq    fp, #1                   ; 0206512C 01b0a003
.loc_02065130:
	ldr      r0, [sp, #0x14]          ; 02065130 14009de5
	bl       Sub_02064AA4             ; 02065134 5afeffeb
	ldr      r3, [sb, #4]             ; 02065138 043099e5
	ldr      r1, [sp, #0x14]          ; 0206513C 14109de5
	mov      r6, #1                   ; 02065140 0160a0e3
	mvn      r1, r6, lsl r1           ; 02065144 1611e0e1
	ldr      r2, [r3, #0x36c]         ; 02065148 6c2393e5
	str      r0, [sp, #0x10]          ; 0206514C 10008de5
	and      r0, r2, r1               ; 02065150 010002e0
	str      r0, [r3, #0x36c]         ; 02065154 6c0383e5
	ldr      r0, [sb, #4]             ; 02065158 040099e5
	ldr      r0, [r0, #0x398]         ; 0206515C 980390e5
	cmp      r0, #0                   ; 02065160 000050e3
	cmpne    fp, #0                   ; 02065164 00005b13
	beq      .loc_0206517C            ; 02065168 0300000a
	bl       Sub_0206E354             ; 0206516C 782400eb
	cmp      r0, #0                   ; 02065170 000050e3
	ldreq    r0, [sb, #4]             ; 02065174 04009905
	streq    r6, [r0, #0x394]         ; 02065178 94638005
.loc_0206517C:
	ldr      r0, [sp, #0x10]          ; 0206517C 10009de5
	mov      r6, #0                   ; 02065180 0060a0e3
	cmp      r0, #0                   ; 02065184 000050e3
	bne      .loc_020651A0            ; 02065188 0400001a
	ldr      r0, [sp, #0x14]          ; 0206518C 14009de5
	bl       Sub_020648F4             ; 02065190 d7fdffeb
	bl       Thunk_02047254           ; 02065194 2e88ffeb
	ldr      r0, [r0, #4]             ; 02065198 040090e5
	str      r0, [sp, #0x10]          ; 0206519C 10008de5
.loc_020651A0:
	cmp      r8, #0                   ; 020651A0 000058e3
	ldrbeq   r1, [r5]                 ; 020651A4 0010d505
	ldreq    r0, [pc, #0x3d0]         ; 020651A8 d0039f05
	streq    r6, [r0, r1, lsl #2]     ; 020651AC 01618007
.loc_020651B0:
	ldr      r5, [pc, #0x3c4]         ; 020651B0 c4539fe5
	ldr      r0, [r5, #4]             ; 020651B4 040095e5
	ldr      r0, [r0, #0xb14]         ; 020651B8 140b90e5
	cmp      r0, #1                   ; 020651BC 010050e3
	bne      .loc_020651DC            ; 020651C0 0500001a
	mov      r6, #1                   ; 020651C4 0160a0e3
	bl       Sub_02064808             ; 020651C8 8efdffeb
	cmp      r0, #0                   ; 020651CC 000050e3
	ldrne    r0, [r5, #4]             ; 020651D0 04009515
	strne    r6, [r0, #0xb14]         ; 020651D4 146b8015
	bne      .loc_02065218            ; 020651D8 0e00001a
.loc_020651DC:
	ldr      r1, [r5, #4]             ; 020651DC 041095e5
	ldrb     r0, [r1, #0x365]         ; 020651E0 6503d1e5
	cmp      r0, #3                   ; 020651E4 030050e3
	ldrbne   r0, [r1, #0x365]         ; 020651E8 6503d115
	cmpne    r0, #2                   ; 020651EC 02005013
	moveq    r0, #0                   ; 020651F0 0000a003
	streq    r0, [r1, #0xb14]         ; 020651F4 140b8105
	beq      .loc_02065218            ; 020651F8 0600000a
	mov      r6, #1                   ; 020651FC 0160a0e3
	bl       Sub_02064604             ; 02065200 fffcffeb
	cmp      r0, #1                   ; 02065204 010050e3
	ldr      r0, [r5, #4]             ; 02065208 040095e5
	movne    r1, #0                   ; 0206520C 0010a013
	streq    r6, [r0, #0xb14]         ; 02065210 146b8005
	strne    r1, [r0, #0xb14]         ; 02065214 141b8015
.loc_02065218:
	ldr      r5, [pc, #0x35c]         ; 02065218 5c539fe5
	bl       Sub_0206E354             ; 0206521C 4c2400eb
	cmp      r0, #0                   ; 02065220 000050e3
	beq      .loc_020652F8            ; 02065224 3300000a
	ldr      r0, [r5, #4]             ; 02065228 040095e5
	mov      r6, #0                   ; 0206522C 0060a0e3
	str      r6, [r0, #0xadc]         ; 02065230 dc6a80e5
	bl       GameGetContextField50    ; 02065234 162700eb
	cmp      r0, #0                   ; 02065238 000050e3
	ble      .loc_020652F8            ; 0206523C 2d0000da
.loc_02065240:
	mov      r0, r6                   ; 02065240 0600a0e1
	bl       Sub_0206F1D4             ; 02065244 e22700eb
	ldr      r1, [r5, #4]             ; 02065248 041095e5
	mov      r8, r0                   ; 0206524C 0080a0e1
	ldr      r0, [r1, #0x9c8]         ; 02065250 c80991e5
	ldr      r1, [r8]                 ; 02065254 001098e5
	cmp      r1, r0                   ; 02065258 000051e1
	beq      .loc_020652C8            ; 0206525C 1900000a
	ldrb     r0, [r8, #0x16]          ; 02065260 1600d8e5
	bl       Sub_020648F4             ; 02065264 a2fdffeb
	cmp      r0, #0                   ; 02065268 000050e3
	bne      .loc_020652C8            ; 0206526C 1500001a
	ldr      sb, [r5, #4]             ; 02065270 049095e5
	ldr      r0, [sb, #0x88]          ; 02065274 880099e5
	cmp      r0, #0                   ; 02065278 000050e3
	beq      .loc_020652BC            ; 0206527C 0e00000a
	ldr      r0, [r8]                 ; 02065280 000098e5
	mov      sl, #1                   ; 02065284 01a0a0e3
	cmp      r4, #0                   ; 02065288 000054e3
	movne    sl, #0                   ; 0206528C 00a0a013
	bl       Sub_02061FE0             ; 02065290 52f3ffeb
	str      r0, [sp]                 ; 02065294 00008de5
	ldr      r2, [sb, #0x8c]          ; 02065298 8c2099e5
	mov      r1, sl                   ; 0206529C 0a10a0e1
	str      r2, [sp, #4]             ; 020652A0 04208de5
	ldr      sb, [r5, #4]             ; 020652A4 049095e5
	ldrb     r3, [r8, #0x16]          ; 020652A8 1630d8e5
	ldr      sb, [sb, #0x88]          ; 020652AC 889099e5
	mov      r0, r7                   ; 020652B0 0700a0e1
	mov      r2, fp                   ; 020652B4 0b20a0e1
	blx      sb                       ; 020652B8 39ff2fe1
.loc_020652BC:
	ldrb     r0, [r8, #0x16]          ; 020652BC 1600d8e5
	bl       Sub_02064AA4             ; 020652C0 f7fdffeb
	b        .loc_020652EC            ; 020652C4 080000ea
.loc_020652C8:
	mov      r0, r6                   ; 020652C8 0600a0e1
	bl       Sub_0206F1D4             ; 020652CC c02700eb
	ldr      r3, [r5, #4]             ; 020652D0 043095e5
	ldrb     r1, [r0, #0x16]          ; 020652D4 1610d0e5
	ldr      r2, [r3, #0xadc]         ; 020652D8 dc2a93e5
	mov      r0, #1                   ; 020652DC 0100a0e3
	orr      r0, r2, r0, lsl r1       ; 020652E0 100182e1
	add      r6, r6, #1               ; 020652E4 016086e2
	str      r0, [r3, #0xadc]         ; 020652E8 dc0a83e5
.loc_020652EC:
	bl       GameGetContextField50    ; 020652EC e82600eb
	cmp      r6, r0                   ; 020652F0 000056e1
	blt      .loc_02065240            ; 020652F4 d1ffffba
.loc_020652F8:
	cmp      r4, #0                   ; 020652F8 000054e3
	mov      r6, #0                   ; 020652FC 0060a0e3
	ldr      r5, [pc, #0x274]         ; 02065300 74529fe5
	beq      .loc_02065348            ; 02065304 0f00000a
	bl       Sub_02064808             ; 02065308 3efdffeb
	cmp      r0, #1                   ; 0206530C 010050e3
	bne      .loc_02065348            ; 02065310 0c00001a
	ldr      r0, [r5, #4]             ; 02065314 040095e5
	str      r6, [r0, #0xaf0]         ; 02065318 f06a80e5
	str      r6, [r0, #0xaf4]         ; 0206531C f46a80e5
	bl       Sub_0206F7B4             ; 02065320 232900eb
	cmp      r0, #0                   ; 02065324 000050e3
	beq      .loc_02065348            ; 02065328 0600000a
	ldr      r1, [r5, #4]             ; 0206532C 041095e5
	ldr      r0, [r1, #0x96c]         ; 02065330 6c0991e5
	cmp      r0, #0x10                ; 02065334 100050e3
	ldrbeq   r0, [r1, #0xa28]         ; 02065338 280ad105
	cmpeq    r0, #8                   ; 0206533C 08005003
	streq    r6, [r1, #0xab8]         ; 02065340 b86a8105
	streq    r6, [r1, #0xabc]         ; 02065344 bc6a8105
.loc_02065348:
	ldr      r1, [r5, #4]             ; 02065348 041095e5
	ldrb     r0, [r1, #0x2d]          ; 0206534C 2d00d1e5
	cmp      r0, #0                   ; 02065350 000050e3
	ldreq    r0, [r1, #0x24]          ; 02065354 24009105
	cmpeq    r0, #5                   ; 02065358 05005003
	ldreq    r0, [sp, #8]             ; 0206535C 08009d05
	cmpeq    r0, #0                   ; 02065360 00005003
	bne      .loc_02065394            ; 02065364 0a00001a
	ldrb     r0, [r1, #0x364]         ; 02065368 6403d1e5
	cmp      r0, #2                   ; 0206536C 020050e3
	cmpeq    r7, #0                   ; 02065370 00005703
	addne    sp, sp, #0x18            ; 02065374 18d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02065378 f88fbd18
	mvn      r0, #0                   ; 0206537C 0000e0e3
	bl       Sub_020680A0             ; 02065380 460b00eb
	ldr      r0, [sp, #0x10]          ; 02065384 10009de5
	bl       Sub_0206807C             ; 02065388 3b0b00eb
	add      sp, sp, #0x18            ; 0206538C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02065390 f88fbde8
.loc_02065394:
	ldr      r1, [sp, #0xc]           ; 02065394 0c109de5
	ldr      r2, [sp, #0x10]          ; 02065398 10209de5
	mov      r0, r7                   ; 0206539C 0700a0e1
	bl       Sub_02067F34             ; 020653A0 e30a00eb
	cmp      r0, #0                   ; 020653A4 000050e3
	addne    sp, sp, #0x18            ; 020653A8 18d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020653AC f88fbd18
	cmp      r7, #0                   ; 020653B0 000057e3
	mov      r6, #0                   ; 020653B4 0060a0e3
	ldr      r5, [pc, #0x1bc]         ; 020653B8 bc519fe5
	beq      .loc_020653DC            ; 020653BC 0600000a
	ldr      r2, [pc, #0x1bc]         ; 020653C0 bc219fe5
	ldr      r1, [sp, #0xc]           ; 020653C4 0c109de5
	mov      r0, r7                   ; 020653C8 0700a0e1
	add      r1, r1, r2               ; 020653CC 021081e0
	bl       Sub_020610DC             ; 020653D0 41efffeb
	add      sp, sp, #0x18            ; 020653D4 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020653D8 f88fbde8
.loc_020653DC:
	ldr      r1, [r5, #4]             ; 020653DC 041095e5
	ldrb     r0, [r1, #0x364]         ; 020653E0 6403d1e5
	cmp      r0, #2                   ; 020653E4 020050e3
	bne      .loc_02065410            ; 020653E8 0800001a
	ldrb     r0, [r1, #0x2d]          ; 020653EC 2d00d1e5
	cmp      r0, #0                   ; 020653F0 000050e3
	bne      .loc_02065400            ; 020653F4 0100001a
	mvn      r0, #0                   ; 020653F8 0000e0e3
	b        .loc_02065420            ; 020653FC 070000ea
.loc_02065400:
	bl       GameGetContextField50    ; 02065400 a32600eb
	cmp      r0, #1                   ; 02065404 010050e3
	bne      .loc_02065424            ; 02065408 0500001a
	b        .loc_0206541C            ; 0206540C 020000ea
.loc_02065410:
	bl       GameGetContextField50    ; 02065410 9f2600eb
	cmp      r0, #1                   ; 02065414 010050e3
	bne      .loc_02065424            ; 02065418 0100001a
.loc_0206541C:
	mov      r0, #1                   ; 0206541C 0100a0e3
.loc_02065420:
	bl       Sub_020680A0             ; 02065420 1e0b00eb
.loc_02065424:
	ldr      r1, [r5, #4]             ; 02065424 041095e5
	ldrb     r0, [r1, #0x366]         ; 02065428 6603d1e5
	cmp      r0, #2                   ; 0206542C 020050e3
	bne      .loc_0206543C            ; 02065430 0100001a
	ldr      r0, [r1, #0x360]         ; 02065434 600391e5
	bl       Sub_0204C144             ; 02065438 419bffeb
.loc_0206543C:
	ldr      r8, [r5, #4]             ; 0206543C 048095e5
	ldr      r0, [r8, #0x88]          ; 02065440 880098e5
	cmp      r0, #0                   ; 02065444 000050e3
	ldrne    r0, [sp, #8]             ; 02065448 08009d15
	cmpne    r0, #0                   ; 0206544C 00005013
	beq      .loc_02065490            ; 02065450 0e00000a
	ldr      r0, [sp, #0x10]          ; 02065454 10009de5
	cmp      r4, #0                   ; 02065458 000054e3
	moveq    r4, #1                   ; 0206545C 0140a003
	movne    r4, #0                   ; 02065460 0040a013
	bl       Sub_02061FE0             ; 02065464 ddf2ffeb
	str      r0, [sp]                 ; 02065468 00008de5
	ldr      r0, [r8, #0x8c]          ; 0206546C 8c0098e5
	mov      r2, fp                   ; 02065470 0b20a0e1
	str      r0, [sp, #4]             ; 02065474 04008de5
	ldr      r1, [r5, #4]             ; 02065478 041095e5
	mov      r0, r7                   ; 0206547C 0700a0e1
	ldr      r7, [r1, #0x88]          ; 02065480 887091e5
	ldr      r3, [sp, #0x14]          ; 02065484 14309de5
	mov      r1, r4                   ; 02065488 0410a0e1
	blx      r7                       ; 0206548C 37ff2fe1
.loc_02065490:
	ldr      r1, [r5, #4]             ; 02065490 041095e5
	ldrb     r0, [r1, #0x2d]          ; 02065494 2d00d1e5
	cmp      r0, #0                   ; 02065498 000050e3
	bne      .loc_020654B0            ; 0206549C 0300001a
	ldrb     r0, [r1, #0x364]         ; 020654A0 6403d1e5
	cmp      r0, #2                   ; 020654A4 020050e3
	addeq    sp, sp, #0x18            ; 020654A8 18d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020654AC f88fbd08
.loc_020654B0:
	bl       Sub_0206F4CC             ; 020654B0 052800eb
	cmp      r0, #1                   ; 020654B4 010050e3
	bne      .loc_020654C4            ; 020654B8 0100001a
	mov      r0, #1                   ; 020654BC 0100a0e3
	bl       GameSetScene             ; 020654C0 372600eb
.loc_020654C4:
	bl       GameGetContextField50    ; 020654C4 722600eb
	cmp      r0, #1                   ; 020654C8 010050e3
	ldr      r0, [r5, #4]             ; 020654CC 040095e5
	bne      .loc_02065510            ; 020654D0 0e00001a
	ldrb     r0, [r0, #0x2d]          ; 020654D4 2d00d0e5
	cmp      r0, #0                   ; 020654D8 000050e3
	beq      .loc_02065500            ; 020654DC 0700000a
	bl       Sub_02065658             ; 020654E0 5c0000eb
	mov      r0, #3                   ; 020654E4 0300a0e3
	bl       Sub_02064A84             ; 020654E8 65fdffeb
	bl       Sub_02067AAC             ; 020654EC 6e0900eb
	ldr      r0, [r5, #4]             ; 020654F0 040095e5
	add      sp, sp, #0x18            ; 020654F4 18d08de2
	strb     r6, [r0, #0x366]         ; 020654F8 6663c0e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020654FC f88fbde8
.loc_02065500:
	mov      r0, #0xb                 ; 02065500 0b00a0e3
	bl       GameSetScene             ; 02065504 262600eb
	add      sp, sp, #0x18            ; 02065508 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206550C f88fbde8
.loc_02065510:
	ldrb     r0, [r0, #0x364]         ; 02065510 6403d0e5
	cmp      r0, #3                   ; 02065514 030050e3
	addne    sp, sp, #0x18            ; 02065518 18d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0206551C f88fbd18
	cmp      fp, #0                   ; 02065520 00005be3
	addeq    sp, sp, #0x18            ; 02065524 18d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02065528 f88fbd08
	bl       GameGetContextField50    ; 0206552C 582600eb
	cmp      r0, #1                   ; 02065530 010050e3
	addlt    sp, sp, #0x18            ; 02065534 18d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02065538 f88fbdb8
	bl       GameGetContextField50    ; 0206553C 542600eb
	cmp      r0, #1                   ; 02065540 010050e3
	bne      .loc_02065564            ; 02065544 0600001a
	bl       Sub_0206EE20             ; 02065548 342600eb
	cmp      r0, #0                   ; 0206554C 000050e3
	beq      .loc_02065564            ; 02065550 0300000a
	mov      r0, #0xb                 ; 02065554 0b00a0e3
	bl       GameSetScene             ; 02065558 112600eb
	add      sp, sp, #0x18            ; 0206555C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02065560 f88fbde8
.loc_02065564:
	mov      r0, #9                   ; 02065564 0900a0e3
	bl       GameSetScene             ; 02065568 0d2600eb
	add      sp, sp, #0x18            ; 0206556C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02065570 f88fbde8
	.word    0xFFFFE250          ; 02065574
	.word    0xFFFFE24F          ; 02065578
	.word    0x02168F68          ; 0206557C
	.word    0x02168F90          ; 02065580
	.word    0xFFFEC780          ; 02065584


Sub_02065588::
; Leaf function (calls nothing)
; arm at 0x02065588, 0x14 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 02065588 08c09fe5
	mov      r2, #0                   ; 0206558C 0020a0e3
	mov      r3, #0xff                ; 02065590 ff30a0e3
	bx       ip                       ; 02065594 1cff2fe1
	; func pointer -> Sub_02065030
	.word    0x02065030          ; 02065598


Thunk_0206559C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0206559C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0206559C 00c09fe5
	bx       ip                       ; 020655A0 1cff2fe1
	; func pointer -> Sub_02070034
	.word    0x02070034          ; 020655A4


Sub_020655A8::
; General logic (not yet identified)
; arm at 0x020655A8, 0x38 bytes
; calls: Thunk_0204723C, Thunk_020354D0, Sub_020610DC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020655A8 10402de9
	bl       Thunk_0204723C           ; 020655AC 2287ffeb
	bl       Thunk_020354D0           ; 020655B0 c63fffeb
	ldr      r4, [pc, #0x1c]          ; 020655B4 1c409fe5
	ldr      r1, [pc, #0x1c]          ; 020655B8 1c109fe5
	str      r0, [r4]                 ; 020655BC 000084e5
	mov      r0, #9                   ; 020655C0 0900a0e3
	bl       Sub_020610DC             ; 020655C4 c4eeffeb
	ldr      r0, [r4, #4]             ; 020655C8 040094e5
	mov      r1, #0                   ; 020655CC 0010a0e3
	str      r1, [r0]                 ; 020655D0 001080e5
	pop      {r4, pc}                 ; 020655D4 1080bde8
	.word    0x02168F68          ; 020655D8
	.word    0xFFFE8515          ; 020655DC


Sub_020655E0::
; Leaf function (calls nothing)
; arm at 0x020655E0, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 020655E0 14109fe5
	mov      r2, #0                   ; 020655E4 0020a0e3
	ldr      r3, [r1, #4]             ; 020655E8 043091e5
	strb     r0, [r3, #0x365]         ; 020655EC 6503c3e5
	ldr      r0, [r1, #4]             ; 020655F0 040091e5
	str      r2, [r0, #0xae8]         ; 020655F4 e82a80e5
	bx       lr                       ; 020655F8 1eff2fe1
	.word    0x02168F68          ; 020655FC


Sub_02065600::
; General logic (not yet identified)
; arm at 0x02065600, 0x2C bytes
; calls: Sub_020647B0, Sub_0206F1D4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02065600 10402de9
	bl       Sub_020647B0             ; 02065604 69fcffeb
	mov      r4, r0                   ; 02065608 0040a0e1
	cmp      r4, #0xff                ; 0206560C ff0054e3
	bne      .loc_02065624            ; 02065610 0300001a
	mov      r0, #0                   ; 02065614 0000a0e3
	bl       Sub_0206F1D4             ; 02065618 ed2600eb
	cmp      r0, #0                   ; 0206561C 000050e3
	ldrbne   r4, [r0, #0x16]          ; 02065620 1640d015
.loc_02065624:
	mov      r0, r4                   ; 02065624 0400a0e1
	pop      {r4, pc}                 ; 02065628 1080bde8


Sub_0206562C::
; Leaf function (calls nothing)
; arm at 0x0206562C, 0x2C bytes
; called from 4 known site(s)
	.arm
	ldr      r1, [pc, #0x20]          ; 0206562C 20109fe5
	mov      r0, #1                   ; 02065630 0100a0e3
	ldr      r2, [r1, #4]             ; 02065634 042091e5
	ldrb     r1, [r2, #0x365]         ; 02065638 6513d2e5
	cmp      r1, #2                   ; 0206563C 020051e3
	bxeq     lr                       ; 02065640 1eff2f01
	ldrb     r1, [r2, #0x35d]         ; 02065644 5d13d2e5
	cmp      r1, #0                   ; 02065648 000051e3
	moveq    r0, #0                   ; 0206564C 0000a003
	bx       lr                       ; 02065650 1eff2fe1
	.word    0x02168F68          ; 02065654


Sub_02065658::
; General logic (not yet identified)
; arm at 0x02065658, 0x28 bytes
; calls: Sub_0204A5B0
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 02065658 08402de9
	ldr      r0, [pc, #0x18]          ; 0206565C 18009fe5
	ldr      r1, [r0]                 ; 02065660 001090e5
	cmp      r1, #0                   ; 02065664 000051e3
	movne    r1, #1                   ; 02065668 0110a013
	strne    r1, [r0, #8]             ; 0206566C 08108015
	popne    {r3, pc}                 ; 02065670 0880bd18
	bl       Sub_0204A5B0             ; 02065674 cd93ffeb
	pop      {r3, pc}                 ; 02065678 0880bde8
	.word    0x02169110          ; 0206567C


Sub_02065680::
; General logic (not yet identified)
; arm at 0x02065680, 0x38 bytes
; calls: Sub_020656B8, Sub_0206B724, GameGetContext
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02065680 10402de9
	bl       Sub_020656B8             ; 02065684 0b0000eb
	cmp      r0, #0                   ; 02065688 000050e3
	beq      .loc_0206569C            ; 0206568C 0200000a
	bl       Sub_0206B724             ; 02065690 231800eb
	mov      r4, #1                   ; 02065694 0140a0e3
	b        .loc_020656A4            ; 02065698 010000ea
.loc_0206569C:
	bl       GameGetContext           ; 0206569C bc2500eb
	mov      r4, #0                   ; 020656A0 0040a0e3
.loc_020656A4:
	bl       GameGetContext           ; 020656A4 ba2500eb
	mov      r1, #0                   ; 020656A8 0010a0e3
	strb     r1, [r0, #0x7b5]         ; 020656AC b517c0e5
	mov      r0, r4                   ; 020656B0 0400a0e1
	pop      {r4, pc}                 ; 020656B4 1080bde8


Sub_020656B8::
; General logic (not yet identified)
; arm at 0x020656B8, 0x4C bytes
; calls: Sub_020610C0, GameGetContext, Sub_02064794
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020656B8 08402de9
	bl       Sub_020610C0             ; 020656BC 7feeffeb
	cmp      r0, #0                   ; 020656C0 000050e3
	movne    r0, #0                   ; 020656C4 0000a013
	popne    {r3, pc}                 ; 020656C8 0880bd18
	bl       GameGetContext           ; 020656CC b02500eb
	cmp      r0, #0                   ; 020656D0 000050e3
	beq      .loc_020656F4            ; 020656D4 0600000a
	bl       Sub_02064794             ; 020656D8 2dfcffeb
	cmp      r0, #4                   ; 020656DC 040050e3
	bne      .loc_020656F4            ; 020656E0 0300001a
	bl       GameGetContext           ; 020656E4 aa2500eb
	ldrb     r0, [r0, #0x62a]         ; 020656E8 2a06d0e5
	cmp      r0, #0                   ; 020656EC 000050e3
	beq      .loc_020656FC            ; 020656F0 0100000a
.loc_020656F4:
	mov      r0, #0                   ; 020656F4 0000a0e3
	pop      {r3, pc}                 ; 020656F8 0880bde8
.loc_020656FC:
	mov      r0, #1                   ; 020656FC 0100a0e3
	pop      {r3, pc}                 ; 02065700 0880bde8


Sub_02065704::
; Uses multiply instructions
; arm at 0x02065704, 0x128 bytes
; calls: Sub_0201EB5C, Strlen_0206C944, Sub_02061338, Strlen, Thunk_020612F4, Sub_020679FC, Sub_0201EA14, Sub_0204DCA4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02065704 f0412de9
	movs     r6, r1                   ; 02065708 0160b0e1
	mov      r5, r2                   ; 0206570C 0250a0e1
	mov      r7, r0                   ; 02065710 0070a0e1
	cmpne    r5, #0                   ; 02065714 00005513
	moveq    r0, #0                   ; 02065718 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0206571C f081bd08
	cmp      r7, #0x64                ; 02065720 640057e3
	blo      .loc_02065768            ; 02065724 0f00003a
	sub      r2, r7, #0x64            ; 02065728 642047e2
	mov      r0, #0xc                 ; 0206572C 0c00a0e3
	mul      r3, r2, r0               ; 02065730 920003e0
	ldr      r0, [pc, #0xd8]          ; 02065734 d8009fe5
	ldrb     r0, [r0, r3]             ; 02065738 0300d0e7
	cmp      r0, #0                   ; 0206573C 000050e3
	beq      .loc_02065768            ; 02065740 0800000a
	ldr      r0, [pc, #0xcc]          ; 02065744 cc009fe5
	ldr      r0, [r0, r3]             ; 02065748 030090e7
	cmp      r0, #0                   ; 0206574C 000050e3
	beq      .loc_02065778            ; 02065750 0800000a
	bl       Sub_0201EB5C             ; 02065754 00e5feeb
	cmp      r0, #0                   ; 02065758 000050e3
	beq      .loc_02065778            ; 0206575C 0500000a
	mov      r0, #0                   ; 02065760 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02065764 f081bde8
.loc_02065768:
	bl       Strlen_0206C944          ; 02065768 751c00eb
	movs     r7, r0                   ; 0206576C 0070b0e1
	moveq    r0, #0                   ; 02065770 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02065774 f081bd08
.loc_02065778:
	sub      r1, r7, #0x64            ; 02065778 641047e2
	mov      r0, #0xc                 ; 0206577C 0c00a0e3
	mul      r4, r1, r0               ; 02065780 910004e0
	ldr      r1, [pc, #0x88]          ; 02065784 88109fe5
	ldr      r0, [pc, #0x8c]          ; 02065788 8c009fe5
	strb     r7, [r1, r4]             ; 0206578C 0470c1e7
	mov      r2, #0                   ; 02065790 0020a0e3
	ldr      r1, [pc, #0x84]          ; 02065794 84109fe5
	strb     r2, [r0, r4]             ; 02065798 0420c0e7
	ldr      r0, [pc, #0x74]          ; 0206579C 74009fe5
	strh     r2, [r1, r4]             ; 020657A0 b42081e1
	ldr      r1, [r0, r4]             ; 020657A4 041090e7
	cmp      r1, #0                   ; 020657A8 000051e3
	beq      .loc_020657B8            ; 020657AC 0100000a
	mov      r0, #4                   ; 020657B0 0400a0e3
	bl       Sub_02061338             ; 020657B4 dfeeffeb
.loc_020657B8:
	mov      r0, r6                   ; 020657B8 0600a0e1
	ldr      r8, [pc, #0x54]          ; 020657BC 54809fe5
	bl       Strlen                   ; 020657C0 8ce4feeb
	add      r1, r0, #1               ; 020657C4 011080e2
	mov      r0, #4                   ; 020657C8 0400a0e3
	bl       Thunk_020612F4           ; 020657CC c8eeffeb
	str      r0, [r8, r4]             ; 020657D0 040088e7
	cmp      r0, #0                   ; 020657D4 000050e3
	bne      .loc_020657F0            ; 020657D8 0400001a
	ldr      r1, [pc, #0x40]          ; 020657DC 40109fe5
	mov      r0, #9                   ; 020657E0 0900a0e3
	bl       Sub_020679FC             ; 020657E4 840800eb
	mov      r0, #0                   ; 020657E8 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020657EC f081bde8
.loc_020657F0:
	mov      r1, r6                   ; 020657F0 0610a0e1
	bl       Sub_0201EA14             ; 020657F4 86e4feeb
	ldr      r1, [pc, #0x28]          ; 020657F8 28109fe5
	mov      r0, r7                   ; 020657FC 0700a0e1
	str      r5, [r1, r4]             ; 02065800 045081e7
	ldr      r1, [r8, r4]             ; 02065804 041098e7
	bl       Sub_0204DCA4             ; 02065808 25a1ffeb
	mov      r0, r7                   ; 0206580C 0700a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02065810 f081bde8
	.word    0x02169130          ; 02065814
	.word    0x02169134          ; 02065818
	.word    0x02169131          ; 0206581C
	.word    0x02169132          ; 02065820
	.word    0xFFFEC77F          ; 02065824
	.word    0x02169138          ; 02065828


Sub_0206582C::
; Uses multiply instructions
; arm at 0x0206582C, 0x12C bytes
; calls: Sub_0201EB5C, Strlen_0206C944, Sub_02061338, Strlen, Thunk_020612F4, Sub_020679FC, Sub_0201EA14, Sub_0204DCA4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0206582C f0412de9
	movs     r6, r1                   ; 02065830 0160b0e1
	mov      r5, r2                   ; 02065834 0250a0e1
	mov      r7, r0                   ; 02065838 0070a0e1
	cmpne    r5, #0                   ; 0206583C 00005513
	moveq    r0, #0                   ; 02065840 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02065844 f081bd08
	cmp      r7, #0x64                ; 02065848 640057e3
	blo      .loc_02065890            ; 0206584C 0f00003a
	sub      r2, r7, #0x64            ; 02065850 642047e2
	mov      r0, #0xc                 ; 02065854 0c00a0e3
	mul      r3, r2, r0               ; 02065858 920003e0
	ldr      r0, [pc, #0xdc]          ; 0206585C dc009fe5
	ldrb     r0, [r0, r3]             ; 02065860 0300d0e7
	cmp      r0, #0                   ; 02065864 000050e3
	beq      .loc_02065890            ; 02065868 0800000a
	ldr      r0, [pc, #0xd0]          ; 0206586C d0009fe5
	ldr      r0, [r0, r3]             ; 02065870 030090e7
	cmp      r0, #0                   ; 02065874 000050e3
	beq      .loc_020658A0            ; 02065878 0800000a
	bl       Sub_0201EB5C             ; 0206587C b6e4feeb
	cmp      r0, #0                   ; 02065880 000050e3
	beq      .loc_020658A0            ; 02065884 0500000a
	mov      r0, #0                   ; 02065888 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0206588C f081bde8
.loc_02065890:
	bl       Strlen_0206C944          ; 02065890 2b1c00eb
	movs     r7, r0                   ; 02065894 0070b0e1
	moveq    r0, #0                   ; 02065898 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0206589C f081bd08
.loc_020658A0:
	sub      r1, r7, #0x64            ; 020658A0 641047e2
	mov      r0, #0xc                 ; 020658A4 0c00a0e3
	mul      r4, r1, r0               ; 020658A8 910004e0
	ldr      r1, [pc, #0x8c]          ; 020658AC 8c109fe5
	ldr      r0, [pc, #0x90]          ; 020658B0 90009fe5
	strb     r7, [r1, r4]             ; 020658B4 0470c1e7
	mov      r2, #1                   ; 020658B8 0120a0e3
	ldr      r1, [pc, #0x88]          ; 020658BC 88109fe5
	strb     r2, [r0, r4]             ; 020658C0 0420c0e7
	mov      r2, #0                   ; 020658C4 0020a0e3
	ldr      r0, [pc, #0x74]          ; 020658C8 74009fe5
	strh     r2, [r1, r4]             ; 020658CC b42081e1
	ldr      r1, [r0, r4]             ; 020658D0 041090e7
	cmp      r1, #0                   ; 020658D4 000051e3
	beq      .loc_020658E4            ; 020658D8 0100000a
	mov      r0, #4                   ; 020658DC 0400a0e3
	bl       Sub_02061338             ; 020658E0 94eeffeb
.loc_020658E4:
	mov      r0, r6                   ; 020658E4 0600a0e1
	ldr      r8, [pc, #0x54]          ; 020658E8 54809fe5
	bl       Strlen                   ; 020658EC 41e4feeb
	add      r1, r0, #1               ; 020658F0 011080e2
	mov      r0, #4                   ; 020658F4 0400a0e3
	bl       Thunk_020612F4           ; 020658F8 7deeffeb
	str      r0, [r8, r4]             ; 020658FC 040088e7
	cmp      r0, #0                   ; 02065900 000050e3
	bne      .loc_0206591C            ; 02065904 0400001a
	ldr      r1, [pc, #0x40]          ; 02065908 40109fe5
	mov      r0, #9                   ; 0206590C 0900a0e3
	bl       Sub_020679FC             ; 02065910 390800eb
	mov      r0, #0                   ; 02065914 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02065918 f081bde8
.loc_0206591C:
	mov      r1, r6                   ; 0206591C 0610a0e1
	bl       Sub_0201EA14             ; 02065920 3be4feeb
	ldr      r1, [pc, #0x28]          ; 02065924 28109fe5
	mov      r0, r7                   ; 02065928 0700a0e1
	str      r5, [r1, r4]             ; 0206592C 045081e7
	ldr      r1, [r8, r4]             ; 02065930 041098e7
	bl       Sub_0204DCA4             ; 02065934 daa0ffeb
	mov      r0, r7                   ; 02065938 0700a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0206593C f081bde8
	.word    0x02169130          ; 02065940
	.word    0x02169134          ; 02065944
	.word    0x02169131          ; 02065948
	.word    0x02169132          ; 0206594C
	.word    0xFFFEC77F          ; 02065950
	.word    0x02169138          ; 02065954


Sub_02065958::
; General logic (not yet identified)
; arm at 0x02065958, 0x60 bytes
; calls: GameGetContext, Sub_020610C0, Thunk_020311F8, Sub_0203030C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02065958 70402de9
	mov      r6, r0                   ; 0206595C 0060a0e1
	mov      r5, r1                   ; 02065960 0150a0e1
	mov      r4, r2                   ; 02065964 0240a0e1
	bl       GameGetContext           ; 02065968 092500eb
	cmp      r0, #0                   ; 0206596C 000050e3
	beq      .loc_02065980            ; 02065970 0200000a
	bl       Sub_020610C0             ; 02065974 d1edffeb
	cmp      r0, #0                   ; 02065978 000050e3
	beq      .loc_02065988            ; 0206597C 0100000a
.loc_02065980:
	mov      r0, r4                   ; 02065980 0400a0e1
	pop      {r4, r5, r6, pc}         ; 02065984 7080bde8
.loc_02065988:
	bl       GameGetContext           ; 02065988 012500eb
	ldr      r0, [r0, #0x5e0]         ; 0206598C e00590e5
	mov      r1, r6                   ; 02065990 0610a0e1
	bl       Thunk_020311F8           ; 02065994 172effeb
	cmp      r0, #0                   ; 02065998 000050e3
	beq      .loc_020659B0            ; 0206599C 0300000a
	mov      r1, r5                   ; 020659A0 0510a0e1
	mov      r2, r4                   ; 020659A4 0420a0e1
	bl       Sub_0203030C             ; 020659A8 572affeb
	mov      r4, r0                   ; 020659AC 0040a0e1
.loc_020659B0:
	mov      r0, r4                   ; 020659B0 0400a0e1
	pop      {r4, r5, r6, pc}         ; 020659B4 7080bde8


Sub_020659B8::
; General logic (not yet identified)
; arm at 0x020659B8, 0x98 bytes
; calls: GameGetContext, Sub_0206EE10, Sub_02064708, Sub_0206ED0C, Sub_02064638
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020659B8 38402de9
	mvn      r4, #0                   ; 020659BC 0040e0e3
	bl       GameGetContext           ; 020659C0 f32400eb
	cmp      r0, #0                   ; 020659C4 000050e3
	moveq    r0, #0                   ; 020659C8 0000a003
	popeq    {r3, r4, r5, pc}         ; 020659CC 3880bd08
	bl       Sub_0206EE10             ; 020659D0 0e2500eb
	cmp      r0, #0                   ; 020659D4 000050e3
	moveq    r0, #0                   ; 020659D8 0000a003
	popeq    {r3, r4, r5, pc}         ; 020659DC 3880bd08
	bl       GameGetContext           ; 020659E0 eb2400eb
	ldr      r5, [r0, #0x1c]          ; 020659E4 1c5090e5
	bl       Sub_02064708             ; 020659E8 46fbffeb
	and      r5, r5, r0               ; 020659EC 005005e0
	bl       Sub_0206ED0C             ; 020659F0 c52400eb
	cmp      r0, #0                   ; 020659F4 000050e3
	bne      .loc_02065A0C            ; 020659F8 0300001a
	bl       Sub_02064638             ; 020659FC 0dfbffeb
	mov      r1, #1                   ; 02065A00 0110a0e3
	mvn      r0, r1, lsl r0           ; 02065A04 1100e0e1
	and      r5, r5, r0               ; 02065A08 005005e0
.loc_02065A0C:
	bl       Sub_02064708             ; 02065A0C 3dfbffeb
	teq      r5, r0                   ; 02065A10 000035e1
	moveq    r4, #1                   ; 02065A14 0140a003
	beq      .loc_02065A28            ; 02065A18 0200000a
	bl       Sub_02064708             ; 02065A1C 39fbffeb
	tst      r5, r0                   ; 02065A20 000015e1
	moveq    r4, #0                   ; 02065A24 0040a003
.loc_02065A28:
	cmn      r4, #1                   ; 02065A28 010074e3
	beq      .loc_02065A44            ; 02065A2C 0400000a
	bl       GameGetContext           ; 02065A30 d72400eb
	mov      r1, #1                   ; 02065A34 0110a0e3
	cmp      r4, #1                   ; 02065A38 010054e3
	movne    r1, #0                   ; 02065A3C 0010a013
	str      r1, [r0, #0x28]          ; 02065A40 281080e5
.loc_02065A44:
	bl       GameGetContext           ; 02065A44 d22400eb
	ldr      r0, [r0, #0x28]          ; 02065A48 280090e5
	pop      {r3, r4, r5, pc}         ; 02065A4C 3880bde8


Sub_02065A50::
; General logic (not yet identified)
; arm at 0x02065A50, 0x164 bytes
; calls: Timer_0206ED74, GameGetContext, GameSetScene, MiCpuFill8, Sub_0206EE74, Sub_0206F394, Sub_0206C984, Sub_0206821C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02065A50 70402de9
	mov      r6, r1                   ; 02065A54 0160a0e1
	mov      r5, r2                   ; 02065A58 0250a0e1
	mov      r4, r3                   ; 02065A5C 0340a0e1
	bl       Timer_0206ED74           ; 02065A60 c32400eb
	bl       GameGetContext           ; 02065A64 ca2400eb
	str      r6, [r0]                 ; 02065A68 006080e5
	bl       GameGetContext           ; 02065A6C c82400eb
	str      r5, [r0, #4]             ; 02065A70 045080e5
	bl       GameGetContext           ; 02065A74 c62400eb
	str      r4, [r0, #8]             ; 02065A78 084080e5
	bl       GameGetContext           ; 02065A7C c42400eb
	mov      r4, #0                   ; 02065A80 0040a0e3
	str      r4, [r0, #0x10]          ; 02065A84 104080e5
	bl       GameGetContext           ; 02065A88 c12400eb
	str      r4, [r0, #0x5d8]         ; 02065A8C d84580e5
	bl       GameGetContext           ; 02065A90 bf2400eb
	add      r0, r0, #0x500           ; 02065A94 050c80e2
	strh     r4, [r0, #0xd4]          ; 02065A98 b44dc0e1
	bl       GameGetContext           ; 02065A9C bc2400eb
	str      r4, [r0, #0x5e0]         ; 02065AA0 e04580e5
	mov      r0, r4                   ; 02065AA4 0400a0e1
	bl       GameSetScene             ; 02065AA8 bd2400eb
	bl       GameGetContext           ; 02065AAC b82400eb
	strb     r4, [r0, #0x19]          ; 02065AB0 1940c0e5
	bl       GameGetContext           ; 02065AB4 b62400eb
	str      r4, [r0, #0x678]         ; 02065AB8 784680e5
	bl       GameGetContext           ; 02065ABC b42400eb
	ldr      r1, [sp, #0x10]          ; 02065AC0 10109de5
	str      r1, [r0, #0x684]         ; 02065AC4 841680e5
	bl       GameGetContext           ; 02065AC8 b12400eb
	ldr      r1, [sp, #0x14]          ; 02065ACC 14109de5
	str      r1, [r0, #0x688]         ; 02065AD0 881680e5
	bl       GameGetContext           ; 02065AD4 ae2400eb
	ldr      r1, [sp, #0x18]          ; 02065AD8 18109de5
	str      r1, [r0, #0x68c]         ; 02065ADC 8c1680e5
	bl       GameGetContext           ; 02065AE0 ab2400eb
	ldr      r1, [sp, #0x1c]          ; 02065AE4 1c109de5
	str      r1, [r0, #0x690]         ; 02065AE8 901680e5
	bl       GameGetContext           ; 02065AEC a82400eb
	add      r0, r0, #0x294           ; 02065AF0 a50f80e2
	add      r0, r0, #0x400           ; 02065AF4 010b80e2
	mov      r1, r4                   ; 02065AF8 0410a0e1
	mov      r2, #0x40                ; 02065AFC 4020a0e3
	bl       MiCpuFill8               ; 02065B00 2089feeb
	bl       GameGetContext           ; 02065B04 a22400eb
	str      r4, [r0, #0x6d4]         ; 02065B08 d44680e5
	bl       GameGetContext           ; 02065B0C a02400eb
	str      r4, [r0, #0x770]         ; 02065B10 704780e5
	bl       GameGetContext           ; 02065B14 9e2400eb
	str      r4, [r0, #0x774]         ; 02065B18 744780e5
	bl       GameGetContext           ; 02065B1C 9c2400eb
	str      r4, [r0, #0x780]         ; 02065B20 804780e5
	bl       GameGetContext           ; 02065B24 9a2400eb
	str      r4, [r0, #0x784]         ; 02065B28 844780e5
	bl       GameGetContext           ; 02065B2C 982400eb
	str      r4, [r0, #0x788]         ; 02065B30 884780e5
	bl       GameGetContext           ; 02065B34 962400eb
	str      r4, [r0, #0x78c]         ; 02065B38 8c4780e5
	bl       GameGetContext           ; 02065B3C 942400eb
	str      r4, [r0, #0x790]         ; 02065B40 904780e5
	bl       GameGetContext           ; 02065B44 922400eb
	strb     r4, [r0, #0x794]         ; 02065B48 9447c0e5
	bl       GameGetContext           ; 02065B4C 902400eb
	str      r4, [r0, #0x798]         ; 02065B50 984780e5
	bl       GameGetContext           ; 02065B54 8e2400eb
	strb     r4, [r0, #0x15]          ; 02065B58 1540c0e5
	bl       GameGetContext           ; 02065B5C 8c2400eb
	strb     r4, [r0, #0x16]          ; 02065B60 1640c0e5
	bl       GameGetContext           ; 02065B64 8a2400eb
	str      r4, [r0, #0x5f0]         ; 02065B68 f04580e5
	str      r4, [r0, #0x5f4]         ; 02065B6C f44580e5
	bl       GameGetContext           ; 02065B70 872400eb
	str      r4, [r0, #0x7c8]         ; 02065B74 c84780e5
	bl       GameGetContext           ; 02065B78 852400eb
	mov      r1, #1                   ; 02065B7C 0110a0e3
	str      r1, [r0, #0x7d4]         ; 02065B80 d41780e5
	bl       GameGetContext           ; 02065B84 822400eb
	strb     r4, [r0, #0x7b5]         ; 02065B88 b547c0e5
	bl       GameGetContext           ; 02065B8C 802400eb
	strb     r4, [r0, #0x7b6]         ; 02065B90 b647c0e5
	bl       GameGetContext           ; 02065B94 7e2400eb
	str      r4, [r0, #0x7b0]         ; 02065B98 b04780e5
	bl       Sub_0206EE74             ; 02065B9C b42400eb
	bl       Sub_0206F394             ; 02065BA0 fb2500eb
	bl       Sub_0206C984             ; 02065BA4 761b00eb
	mov      r0, r4                   ; 02065BA8 0400a0e1
	bl       Sub_0206821C             ; 02065BAC 9a0900eb
	pop      {r4, r5, r6, pc}         ; 02065BB0 7080bde8


Sub_02065BB4::
; Contains a loop
; arm at 0x02065BB4, 0x190 bytes
; calls: GameGetContext, Thunk_0204723C, Thunk_0204721C, Gamespy_0204BB9C, Sub_0204C1F4, Sub_0206CC9C, Sub_0204BE80, Sub_0204BE08 ...
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02065BB4 f84f2de9
	sub      sp, sp, #0x28            ; 02065BB8 28d04de2
	bl       GameGetContext           ; 02065BBC 742400eb
	ldr      r0, [r0, #0x10]          ; 02065BC0 100090e5
	cmp      r0, #0                   ; 02065BC4 000050e3
	addne    sp, sp, #0x28            ; 02065BC8 28d08d12
	movne    r0, #0                   ; 02065BCC 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02065BD0 f88fbd18
	mov      sl, #0                   ; 02065BD4 00a0a0e3
	; func pointer
	ldr      fp, [pc, #0x140]         ; 02065BD8 40b19fe5
	mov      r5, #1                   ; 02065BDC 0150a0e3
	mov      r4, sl                   ; 02065BE0 0a40a0e1
.loc_02065BE4:
	bl       GameGetContext           ; 02065BE4 6a2400eb
	mov      sb, r0                   ; 02065BE8 0090a0e1
	bl       GameGetContext           ; 02065BEC 682400eb
	ldr      r0, [r0, #4]             ; 02065BF0 040090e5
	ldr      r0, [r0]                 ; 02065BF4 000090e5
	bl       Thunk_0204723C           ; 02065BF8 8f85ffeb
	mov      r8, r0                   ; 02065BFC 0080a0e1
	bl       GameGetContext           ; 02065C00 632400eb
	ldr      r0, [r0, #4]             ; 02065C04 040090e5
	ldr      r0, [r0]                 ; 02065C08 000090e5
	bl       Thunk_0204721C           ; 02065C0C 8285ffeb
	mov      r7, r0                   ; 02065C10 0070a0e1
	bl       GameGetContext           ; 02065C14 5e2400eb
	mov      r6, r0                   ; 02065C18 0060a0e1
	bl       GameGetContext           ; 02065C1C 5c2400eb
	ldr      r3, [r0, #0x688]         ; 02065C20 883690e5
	mov      r1, r8                   ; 02065C24 0810a0e1
	stm      sp, {r3, r5}             ; 02065C28 28008de8
	str      r5, [sp, #8]             ; 02065C2C 08508de5
	; func pointer
	ldr      r3, [pc, #0xec]          ; 02065C30 ec309fe5
	str      fp, [sp, #0xc]           ; 02065C34 0cb08de5
	str      r3, [sp, #0x10]          ; 02065C38 10308de5
	; func pointer
	ldr      r3, [pc, #0xe4]          ; 02065C3C e4309fe5
	mov      r2, r7                   ; 02065C40 0720a0e1
	str      r3, [sp, #0x14]          ; 02065C44 14308de5
	; func pointer
	ldr      r3, [pc, #0xdc]          ; 02065C48 dc309fe5
	add      r0, sb, #0x10            ; 02065C4C 100089e2
	str      r3, [sp, #0x18]          ; 02065C50 18308de5
	; func pointer
	ldr      r3, [pc, #0xd4]          ; 02065C54 d4309fe5
	str      r3, [sp, #0x1c]          ; 02065C58 1c308de5
	; func pointer
	ldr      r3, [pc, #0xd0]          ; 02065C5C d0309fe5
	str      r3, [sp, #0x20]          ; 02065C60 20308de5
	str      r4, [sp, #0x24]          ; 02065C64 24408de5
	ldr      r3, [r6, #0x684]         ; 02065C68 843696e5
	bl       Gamespy_0204BB9C         ; 02065C6C ca97ffeb
	movs     r6, r0                   ; 02065C70 0060b0e1
	beq      .loc_02065CBC            ; 02065C74 1000000a
	bl       GameGetContext           ; 02065C78 452400eb
	ldr      r0, [r0, #0x10]          ; 02065C7C 100090e5
	bl       Sub_0204C1F4             ; 02065C80 5b99ffeb
	bl       GameGetContext           ; 02065C84 422400eb
	str      r4, [r0, #0x10]          ; 02065C88 104080e5
	cmp      r6, #3                   ; 02065C8C 030056e3
	bne      .loc_02065C9C            ; 02065C90 0100001a
	cmp      sl, #0                   ; 02065C94 00005ae3
	bne      .loc_02065CB0            ; 02065C98 0400001a
.loc_02065C9C:
	mov      r0, r6                   ; 02065C9C 0600a0e1
	bl       Sub_0206CC9C             ; 02065CA0 fd1b00eb
	add      sp, sp, #0x28            ; 02065CA4 28d08de2
	mov      r0, r6                   ; 02065CA8 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02065CAC f88fbde8
.loc_02065CB0:
	add      sl, sl, #1               ; 02065CB0 01a08ae2
	cmp      sl, #1                   ; 02065CB4 01005ae3
	blt      .loc_02065BE4            ; 02065CB8 c9ffffba
.loc_02065CBC:
	bl       GameGetContext           ; 02065CBC 342400eb
	mov      r4, #0                   ; 02065CC0 0040a0e3
	str      r4, [r0, #0x5d8]         ; 02065CC4 d84580e5
	bl       GameGetContext           ; 02065CC8 312400eb
	add      r0, r0, #0x500           ; 02065CCC 050c80e2
	strh     r4, [r0, #0xd4]          ; 02065CD0 b44dc0e1
	bl       GameGetContext           ; 02065CD4 2e2400eb
	ldr      r0, [r0, #0x10]          ; 02065CD8 100090e5
	; func pointer
	ldr      r1, [pc, #0x54]          ; 02065CDC 54109fe5
	bl       Sub_0204BE80             ; 02065CE0 6698ffeb
	bl       GameGetContext           ; 02065CE4 2a2400eb
	ldr      r0, [r0, #0x10]          ; 02065CE8 100090e5
	; func pointer
	ldr      r1, [pc, #0x48]          ; 02065CEC 48109fe5
	bl       Sub_0204BE08             ; 02065CF0 4498ffeb
	bl       GameGetContext           ; 02065CF4 262400eb
	ldr      r0, [r0, #0x10]          ; 02065CF8 100090e5
	; func pointer
	ldr      r1, [pc, #0x3c]          ; 02065CFC 3c109fe5
	bl       Sub_0204BE44             ; 02065D00 4f98ffeb
	bl       WifiNet_0206F914         ; 02065D04 022700eb
	bl       GameGetContext           ; 02065D08 212400eb
	ldr      r0, [r0, #0x10]          ; 02065D0C 100090e5
	bl       Sub_0204C144             ; 02065D10 0b99ffeb
	mov      r0, r6                   ; 02065D14 0600a0e1
	add      sp, sp, #0x28            ; 02065D18 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02065D1C f88fbde8
	; func pointer -> Sub_0206D90C
	.word    0x0206D90C          ; 02065D20
	; func pointer -> Thunk_0206DA98
	.word    0x0206DA98          ; 02065D24
	; func pointer -> Thunk_0206DA9C
	.word    0x0206DA9C          ; 02065D28
	; func pointer -> Sub_0206DAA0
	.word    0x0206DAA0          ; 02065D2C
	; func pointer -> Thunk_0206DB5C
	.word    0x0206DB5C          ; 02065D30
	; func pointer -> Thunk_0206DB64
	.word    0x0206DB64          ; 02065D34
	; func pointer -> Sub_0206DB70
	.word    0x0206DB70          ; 02065D38
	; func pointer -> Sub_0206DB94
	.word    0x0206DB94          ; 02065D3C
	; func pointer -> Sub_0206DD3C
	.word    0x0206DD3C          ; 02065D40


Sub_02065D44::
; References strings: " and ()"
; arm at 0x02065D44, 0x214 bytes
; calls: Sub_02061338, WifiNet_02068950, Strlen, Thunk_020612F4, Sub_020679FC, MiCpuCopy8, Sub_02068490, GameGetContext ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02065D44 f0432de9
	sub      sp, sp, #0x114           ; 02065D48 45df4de2
	ldr      r4, [pc, #0x1f4]         ; 02065D4C f4419fe5
	mov      r8, r1                   ; 02065D50 0180a0e1
	ldr      r1, [r4, #0xc]           ; 02065D54 0c1094e5
	mov      sb, r0                   ; 02065D58 0090a0e1
	mov      r6, r2                   ; 02065D5C 0260a0e1
	mov      r5, r3                   ; 02065D60 0350a0e1
	cmp      r1, #0                   ; 02065D64 000051e3
	beq      .loc_02065D80            ; 02065D68 0400000a
	mov      r7, #0                   ; 02065D6C 0070a0e3
	mov      r2, r7                   ; 02065D70 0720a0e1
	mov      r0, #4                   ; 02065D74 0400a0e3
	bl       Sub_02061338             ; 02065D78 6eedffeb
	str      r7, [r4, #0xc]           ; 02065D7C 0c7084e5
.loc_02065D80:
	cmp      r6, #0                   ; 02065D80 000056e3
	beq      .loc_02065E00            ; 02065D84 1d00000a
	mov      r3, #3                   ; 02065D88 0330a0e3
	add      r0, sp, #0x14            ; 02065D8C 14008de2
	sub      r1, r3, #4               ; 02065D90 041043e2
	mov      r2, #0x20                ; 02065D94 2020a0e3
	str      r3, [sp]                 ; 02065D98 00308de5
	bl       WifiNet_02068950         ; 02065D9C eb0a00eb
	mov      r4, r0                   ; 02065DA0 0040a0e1
	; string " and ()"
	ldr      r0, [pc, #0x1a0]         ; 02065DA4 a0019fe5
	bl       Strlen                   ; 02065DA8 12e3feeb
	rsb      r1, r4, #0x100           ; 02065DAC 011c64e2
	sub      r4, r1, r0               ; 02065DB0 004041e0
	mov      r1, r4                   ; 02065DB4 0410a0e1
	mov      r0, #4                   ; 02065DB8 0400a0e3
	bl       Thunk_020612F4           ; 02065DBC 4cedffeb
	ldr      r7, [pc, #0x180]         ; 02065DC0 80719fe5
	movs     r1, r0                   ; 02065DC4 0010b0e1
	str      r1, [r7, #0xc]           ; 02065DC8 0c1087e5
	bne      .loc_02065DE4            ; 02065DCC 0400001a
	ldr      r1, [pc, #0x178]         ; 02065DD0 78119fe5
	mov      r0, #9                   ; 02065DD4 0900a0e3
	bl       Sub_020679FC             ; 02065DD8 070700eb
	add      sp, sp, #0x114           ; 02065DDC 45df8de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02065DE0 f083bde8
.loc_02065DE4:
	mov      r0, r6                   ; 02065DE4 0600a0e1
	mov      r2, r4                   ; 02065DE8 0420a0e1
	bl       MiCpuCopy8               ; 02065DEC c388feeb
	ldr      r0, [r7, #0xc]           ; 02065DF0 0c0097e5
	mov      r1, #0                   ; 02065DF4 0010a0e3
	add      r0, r0, r4               ; 02065DF8 040080e0
	strb     r1, [r0, #-1]            ; 02065DFC 011040e5
.loc_02065E00:
	mov      r7, #0                   ; 02065E00 0070a0e3
	ldr      r3, [sp, #0x130]         ; 02065E04 30319de5
	mov      r0, r7                   ; 02065E08 0700a0e1
	mov      r1, r8                   ; 02065E0C 0810a0e1
	mov      r2, r5                   ; 02065E10 0520a0e1
	bl       Sub_02068490             ; 02065E14 9d0900eb
	bl       GameGetContext           ; 02065E18 dd2300eb
	ldr      r1, [sp, #0x134]         ; 02065E1C 34119de5
	str      r1, [r0, #0x778]         ; 02065E20 781780e5
	bl       GameGetContext           ; 02065E24 da2300eb
	ldr      r1, [sp, #0x138]         ; 02065E28 38119de5
	str      r1, [r0, #0x77c]         ; 02065E2C 7c1780e5
	bl       GameGetContext           ; 02065E30 d72300eb
	ldr      r1, [sp, #0x13c]         ; 02065E34 3c119de5
	str      r1, [r0, #0x780]         ; 02065E38 801780e5
	bl       GameGetContext           ; 02065E3C d42300eb
	ldr      r1, [sp, #0x140]         ; 02065E40 40119de5
	str      r1, [r0, #0x784]         ; 02065E44 841780e5
	bl       GameGetContext           ; 02065E48 d12300eb
	str      sb, [r0, #0x7b0]         ; 02065E4C b09780e5
	ldr      r0, [sp, #0x144]         ; 02065E50 44019de5
	ldr      r1, [sp, #0x148]         ; 02065E54 48119de5
	ldr      r2, [sp, #0x14c]         ; 02065E58 4c219de5
	bl       Sub_0206E3B8             ; 02065E5C 552100eb
	mov      r0, #0x16                ; 02065E60 1600a0e3
	bl       GameSetScene             ; 02065E64 ce2300eb
	bl       GameGetContext           ; 02065E68 c92300eb
	ldr      r0, [r0, #0x5e0]         ; 02065E6C e00590e5
	cmp      r0, #0                   ; 02065E70 000050e3
	bne      .loc_02065ECC            ; 02065E74 1400001a
	bl       GameGetContext           ; 02065E78 c52300eb
	mov      r6, r0                   ; 02065E7C 0060a0e1
	bl       GameGetContext           ; 02065E80 c32300eb
	mov      r5, r0                   ; 02065E84 0050a0e1
	bl       GameGetContext           ; 02065E88 c12300eb
	mov      r4, r0                   ; 02065E8C 0040a0e1
	bl       GameGetContext           ; 02065E90 bf2300eb
	mov      r2, r0                   ; 02065E94 0020a0e1
	mov      r0, #0x14                ; 02065E98 1400a0e3
	str      r0, [sp]                 ; 02065E9C 00008de5
	mov      r0, #1                   ; 02065EA0 0100a0e3
	stmib    sp, {r0, r7}             ; 02065EA4 81008de9
	; func pointer
	ldr      r0, [pc, #0xa4]          ; 02065EA8 a4009fe5
	mov      r3, r7                   ; 02065EAC 0730a0e1
	str      r0, [sp, #0xc]           ; 02065EB0 0c008de5
	str      r7, [sp, #0x10]          ; 02065EB4 10708de5
	ldr      r0, [r5, #0x684]         ; 02065EB8 840695e5
	ldr      r1, [r4, #0x684]         ; 02065EBC 841694e5
	ldr      r2, [r2, #0x688]         ; 02065EC0 882692e5
	bl       Sub_02030E60             ; 02065EC4 e52bffeb
	str      r0, [r6, #0x5e0]         ; 02065EC8 e00586e5
.loc_02065ECC:
	bl       GameGetContext           ; 02065ECC b02300eb
	ldr      r0, [r0, #0x5e0]         ; 02065ED0 e00590e5
	cmp      r0, #0                   ; 02065ED4 000050e3
	bne      .loc_02065EF0            ; 02065ED8 0400001a
	mov      r0, #5                   ; 02065EDC 0500a0e3
	bl       Sub_0206CC08             ; 02065EE0 481b00eb
	cmp      r0, #0                   ; 02065EE4 000050e3
	addne    sp, sp, #0x114           ; 02065EE8 45df8d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 02065EEC f083bd18
.loc_02065EF0:
	mov      r0, #3                   ; 02065EF0 0300a0e3
	bl       Sub_020680A0             ; 02065EF4 690800eb
	bl       GameGetContext           ; 02065EF8 a52300eb
	ldr      r0, [r0, #0x10]          ; 02065EFC 100090e5
	cmp      r0, #0                   ; 02065F00 000050e3
	bne      .loc_02065F24            ; 02065F04 0600001a
	bl       GameGetContext           ; 02065F08 a12300eb
	ldr      r0, [r0, #0x678]         ; 02065F0C 780690e5
	bl       Sub_02065BB4             ; 02065F10 27ffffeb
	cmp      r0, #0                   ; 02065F14 000050e3
	beq      .loc_02065F30            ; 02065F18 0400000a
	add      sp, sp, #0x114           ; 02065F1C 45df8de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02065F20 f083bde8
.loc_02065F24:
	bl       GameGetContext           ; 02065F24 9a2300eb
	ldr      r0, [r0, #0x10]          ; 02065F28 100090e5
	bl       Sub_0204C144             ; 02065F2C 8498ffeb
.loc_02065F30:
	bl       GameGetContext           ; 02065F30 972300eb
	ldr      r0, [r0, #0x678]         ; 02065F34 780690e5
	bl       Format_02068604          ; 02065F38 b10900eb
	bl       Sub_0206CC08             ; 02065F3C 311b00eb
	add      sp, sp, #0x114           ; 02065F40 45df8de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02065F44 f083bde8
	.word    0x02169110          ; 02065F48
	; ptr to string " and ()"
	.word    0x02151468          ; 02065F4C
	.word    0xFFFEC77F          ; 02065F50
	; func pointer -> WifiNet_0206CEC4
	.word    0x0206CEC4          ; 02065F54


Sub_02065F58::
; General logic (not yet identified)
; arm at 0x02065F58, 0x1BC bytes
; calls: Sub_02068490, GameGetContext, Sub_0206E3B8, MiCpuCopy8, Sub_020679FC, GameSetScene, Sub_02030E60, Sub_0206CC08 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02065F58 f0402de9
	sub      sp, sp, #0x14            ; 02065F5C 14d04de2
	mov      r6, r1                   ; 02065F60 0160a0e1
	mov      r5, r2                   ; 02065F64 0250a0e1
	mov      r1, r3                   ; 02065F68 0310a0e1
	ldr      r2, [sp, #0x28]          ; 02065F6C 28209de5
	ldr      r3, [sp, #0x2c]          ; 02065F70 2c309de5
	mov      r4, #1                   ; 02065F74 0140a0e3
	mov      r7, r0                   ; 02065F78 0070a0e1
	mov      r0, r4                   ; 02065F7C 0400a0e1
	bl       Sub_02068490             ; 02065F80 420900eb
	bl       GameGetContext           ; 02065F84 822300eb
	ldr      r1, [sp, #0x38]          ; 02065F88 38109de5
	str      r1, [r0, #0x780]         ; 02065F8C 801780e5
	bl       GameGetContext           ; 02065F90 7f2300eb
	str      r4, [r0, #0x624]         ; 02065F94 244680e5
	bl       GameGetContext           ; 02065F98 7d2300eb
	ldr      r1, [sp, #0x3c]          ; 02065F9C 3c109de5
	str      r1, [r0, #0x784]         ; 02065FA0 841780e5
	bl       GameGetContext           ; 02065FA4 7a2300eb
	ldr      r1, [sp, #0x30]          ; 02065FA8 30109de5
	str      r1, [r0, #0x778]         ; 02065FAC 781780e5
	bl       GameGetContext           ; 02065FB0 772300eb
	ldr      r1, [sp, #0x34]          ; 02065FB4 34109de5
	str      r1, [r0, #0x77c]         ; 02065FB8 7c1780e5
	bl       GameGetContext           ; 02065FBC 742300eb
	str      r7, [r0, #0x7b0]         ; 02065FC0 b07780e5
	ldr      r0, [sp, #0x40]          ; 02065FC4 40009de5
	ldr      r1, [sp, #0x44]          ; 02065FC8 44109de5
	ldr      r2, [sp, #0x48]          ; 02065FCC 48209de5
	bl       Sub_0206E3B8             ; 02065FD0 f82000eb
	bl       GameGetContext           ; 02065FD4 6e2300eb
	add      r1, r0, #0x294           ; 02065FD8 a51f80e2
	mov      r0, r6                   ; 02065FDC 0600a0e1
	add      r1, r1, #0x400           ; 02065FE0 011b81e2
	mov      r2, r5                   ; 02065FE4 0520a0e1
	bl       MiCpuCopy8               ; 02065FE8 4488feeb
	bl       GameGetContext           ; 02065FEC 682300eb
	str      r5, [r0, #0x6d4]         ; 02065FF0 d45680e5
	cmp      r5, #0                   ; 02065FF4 000055e3
	bne      .loc_02066010            ; 02065FF8 0400001a
	mov      r0, #0xa                 ; 02065FFC 0a00a0e3
	mov      r1, #0                   ; 02066000 0010a0e3
	bl       Sub_020679FC             ; 02066004 7c0600eb
	add      sp, sp, #0x14            ; 02066008 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 0206600C f080bde8
.loc_02066010:
	mov      r0, #0x16                ; 02066010 1600a0e3
	bl       GameSetScene             ; 02066014 622300eb
	bl       GameGetContext           ; 02066018 5d2300eb
	ldr      r0, [r0, #0x5e0]         ; 0206601C e00590e5
	cmp      r0, #0                   ; 02066020 000050e3
	bne      .loc_02066078            ; 02066024 1300001a
	bl       GameGetContext           ; 02066028 592300eb
	mov      r7, r0                   ; 0206602C 0070a0e1
	bl       GameGetContext           ; 02066030 572300eb
	mov      r6, r0                   ; 02066034 0060a0e1
	bl       GameGetContext           ; 02066038 552300eb
	mov      r5, r0                   ; 0206603C 0050a0e1
	bl       GameGetContext           ; 02066040 532300eb
	mov      r2, r0                   ; 02066044 0020a0e1
	mov      r0, #0x14                ; 02066048 1400a0e3
	stm      sp, {r0, r4}             ; 0206604C 11008de8
	mov      r3, #0                   ; 02066050 0030a0e3
	; func pointer
	ldr      r0, [pc, #0xb4]          ; 02066054 b4009fe5
	str      r3, [sp, #8]             ; 02066058 08308de5
	str      r0, [sp, #0xc]           ; 0206605C 0c008de5
	str      r3, [sp, #0x10]          ; 02066060 10308de5
	ldr      r0, [r6, #0x684]         ; 02066064 840696e5
	ldr      r1, [r5, #0x684]         ; 02066068 841695e5
	ldr      r2, [r2, #0x688]         ; 0206606C 882692e5
	bl       Sub_02030E60             ; 02066070 7a2bffeb
	str      r0, [r7, #0x5e0]         ; 02066074 e00587e5
.loc_02066078:
	bl       GameGetContext           ; 02066078 452300eb
	ldr      r0, [r0, #0x5e0]         ; 0206607C e00590e5
	cmp      r0, #0                   ; 02066080 000050e3
	bne      .loc_0206609C            ; 02066084 0400001a
	mov      r0, #5                   ; 02066088 0500a0e3
	bl       Sub_0206CC08             ; 0206608C dd1a00eb
	cmp      r0, #0                   ; 02066090 000050e3
	addne    sp, sp, #0x14            ; 02066094 14d08d12
	popne    {r4, r5, r6, r7, pc}     ; 02066098 f080bd18
.loc_0206609C:
	mov      r0, #4                   ; 0206609C 0400a0e3
	bl       Sub_020680A0             ; 020660A0 fe0700eb
	bl       Sub_0206CB94             ; 020660A4 ba1a00eb
	cmp      r0, #0                   ; 020660A8 000050e3
	addne    sp, sp, #0x14            ; 020660AC 14d08d12
	popne    {r4, r5, r6, r7, pc}     ; 020660B0 f080bd18
	bl       GameGetContext           ; 020660B4 362300eb
	mov      r1, #3                   ; 020660B8 0310a0e3
	strb     r1, [r0, #0x14]          ; 020660BC 1410c0e5
	bl       GameGetContext           ; 020660C0 332300eb
	ldr      r0, [r0, #0x10]          ; 020660C4 100090e5
	cmp      r0, #0                   ; 020660C8 000050e3
	bne      .loc_020660EC            ; 020660CC 0600001a
	bl       GameGetContext           ; 020660D0 2f2300eb
	ldr      r0, [r0, #0x678]         ; 020660D4 780690e5
	bl       Sub_02065BB4             ; 020660D8 b5feffeb
	cmp      r0, #0                   ; 020660DC 000050e3
	beq      .loc_020660F8            ; 020660E0 0400000a
	add      sp, sp, #0x14            ; 020660E4 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020660E8 f080bde8
.loc_020660EC:
	bl       GameGetContext           ; 020660EC 282300eb
	ldr      r0, [r0, #0x10]          ; 020660F0 100090e5
	bl       Sub_0204C144             ; 020660F4 1298ffeb
.loc_020660F8:
	bl       GameGetContext           ; 020660F8 252300eb
	ldr      r0, [r0, #0x678]         ; 020660FC 780690e5
	bl       Format_02068604          ; 02066100 3f0900eb
	bl       Sub_0206CC08             ; 02066104 bf1a00eb
	add      sp, sp, #0x14            ; 02066108 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 0206610C f080bde8
	; func pointer -> WifiNet_0206CEC4
	.word    0x0206CEC4          ; 02066110


Sub_02066114::
; General logic (not yet identified)
; arm at 0x02066114, 0x2C4 bytes
; calls: GameGetContext, Sub_0206F19C, Sub_02068490, MiCpuFill8, Sub_0206F394, Sub_0206EEA4, MiCpuCopy8, Sub_0206E3B8 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02066114 f0432de9
	sub      sp, sp, #0x8c            ; 02066118 8cd04de2
	mov      r8, r0                   ; 0206611C 0080a0e1
	mov      r7, r1                   ; 02066120 0170a0e1
	mov      r6, r2                   ; 02066124 0260a0e1
	mov      r5, r3                   ; 02066128 0350a0e1
	bl       GameGetContext           ; 0206612C 182300eb
	ldr      r0, [r0, #0x798]         ; 02066130 980790e5
	cmp      r0, #0                   ; 02066134 000050e3
	beq      .loc_02066190            ; 02066138 1400000a
	bl       GameGetContext           ; 0206613C 142300eb
	add      r0, r0, #0x154           ; 02066140 550f80e2
	add      sb, r0, #0x400           ; 02066144 019b80e2
	add      r4, sp, #0x64            ; 02066148 64408de2
	ldm      sb!, {r0, r1, r2, r3}    ; 0206614C 0f00b9e8
	stm      r4!, {r0, r1, r2, r3}    ; 02066150 0f00a4e8
	ldm      sb!, {r0, r1, r2, r3}    ; 02066154 0f00b9e8
	stm      r4!, {r0, r1, r2, r3}    ; 02066158 0f00a4e8
	ldm      sb, {r0, r1}             ; 0206615C 030099e8
	stm      r4, {r0, r1}             ; 02066160 030084e8
	bl       Sub_0206F19C             ; 02066164 0c2400eb
	mov      sb, r0                   ; 02066168 0090a0e1
	add      r4, sp, #0x3c            ; 0206616C 3c408de2
	ldm      sb!, {r0, r1, r2, r3}    ; 02066170 0f00b9e8
	stm      r4!, {r0, r1, r2, r3}    ; 02066174 0f00a4e8
	ldm      sb!, {r0, r1, r2, r3}    ; 02066178 0f00b9e8
	stm      r4!, {r0, r1, r2, r3}    ; 0206617C 0f00a4e8
	ldm      sb, {r0, r1}             ; 02066180 030099e8
	stm      r4, {r0, r1}             ; 02066184 030084e8
	bl       GameGetContext           ; 02066188 012300eb
	ldrb     r4, [r0, #0x62b]         ; 0206618C 2b46d0e5
.loc_02066190:
	mov      sb, #0                   ; 02066190 0090a0e3
	mov      r1, sb                   ; 02066194 0910a0e1
	mov      r2, r6                   ; 02066198 0620a0e1
	mov      r3, r5                   ; 0206619C 0530a0e1
	mov      r0, #3                   ; 020661A0 0300a0e3
	bl       Sub_02068490             ; 020661A4 b90800eb
	bl       GameGetContext           ; 020661A8 f92200eb
	str      r8, [r0, #0x7b0]         ; 020661AC b08780e5
	bl       GameGetContext           ; 020661B0 f72200eb
	ldr      r0, [r0, #0x798]         ; 020661B4 980790e5
	cmp      r0, #0                   ; 020661B8 000050e3
	bne      .loc_020661EC            ; 020661BC 0a00001a
	add      r0, sp, #0x14            ; 020661C0 14008de2
	mov      r1, sb                   ; 020661C4 0910a0e1
	mov      r2, #0x28                ; 020661C8 2820a0e3
	bl       MiCpuFill8               ; 020661CC 6d87feeb
	bl       Sub_0206F394             ; 020661D0 6f2400eb
	bl       GameGetContext           ; 020661D4 ee2200eb
	mov      r1, #0xff                ; 020661D8 ff10a0e3
	strb     r1, [r0, #0x56a]         ; 020661DC 6a15c0e5
	bl       GameGetContext           ; 020661E0 eb2200eb
	str      r7, [r0, #0x554]         ; 020661E4 547580e5
	b        .loc_0206623C            ; 020661E8 130000ea
.loc_020661EC:
	bl       GameGetContext           ; 020661EC e82200eb
	add      r0, r0, #0x154           ; 020661F0 550f80e2
	add      r6, sp, #0x64            ; 020661F4 64608de2
	add      r5, r0, #0x400           ; 020661F8 015b80e2
	ldm      r6!, {r0, r1, r2, r3}    ; 020661FC 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 02066200 0f00a5e8
	ldm      r6!, {r0, r1, r2, r3}    ; 02066204 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 02066208 0f00a5e8
	ldm      r6, {r0, r1}             ; 0206620C 030096e8
	stm      r5, {r0, r1}             ; 02066210 030085e8
	add      r0, sp, #0x3c            ; 02066214 3c008de2
	bl       Sub_0206EEA4             ; 02066218 212300eb
	bl       GameGetContext           ; 0206621C dc2200eb
	add      r0, r0, #0x3bc           ; 02066220 ef0f80e2
	add      r1, r0, #0x400           ; 02066224 011b80e2
	add      r0, sp, #0x60            ; 02066228 60008de2
	mov      r2, #4                   ; 0206622C 0420a0e3
	bl       MiCpuCopy8               ; 02066230 b287feeb
	bl       GameGetContext           ; 02066234 d62200eb
	strb     r4, [r0, #0x62b]         ; 02066238 2b46c0e5
.loc_0206623C:
	bl       GameGetContext           ; 0206623C d42200eb
	ldr      r1, [sp, #0xa8]          ; 02066240 a8109de5
	str      r1, [r0, #0x778]         ; 02066244 781780e5
	bl       GameGetContext           ; 02066248 d12200eb
	ldr      r2, [sp, #0xac]          ; 0206624C ac209de5
	ldr      r1, [sp, #0xb4]          ; 02066250 b4109de5
	str      r2, [r0, #0x77c]         ; 02066254 7c2780e5
	ldr      r0, [sp, #0xb0]          ; 02066258 b0009de5
	ldr      r2, [sp, #0xb8]          ; 0206625C b8209de5
	bl       Sub_0206E3B8             ; 02066260 542000eb
	bl       GameGetContext           ; 02066264 ca2200eb
	mov      r5, #1                   ; 02066268 0150a0e3
	strb     r5, [r0, #0x18]          ; 0206626C 1850c0e5
	bl       GameGetContext           ; 02066270 c72200eb
	mov      r4, r0                   ; 02066274 0040a0e1
	bl       GameGetContext           ; 02066278 c52200eb
	ldr      r1, [r0, #0x678]         ; 0206627C 781690e5
	mov      r0, r5                   ; 02066280 0500a0e1
	str      r1, [r4, #0x5dc]         ; 02066284 dc1584e5
	bl       Sub_0206EDDC             ; 02066288 d32200eb
	bl       GameGetContext           ; 0206628C c02200eb
	ldr      r0, [r0, #0x798]         ; 02066290 980790e5
	cmp      r0, #0                   ; 02066294 000050e3
	bne      .loc_020662A4            ; 02066298 0100001a
	mov      r0, #0x16                ; 0206629C 1600a0e3
	bl       GameSetScene             ; 020662A0 bf2200eb
.loc_020662A4:
	bl       GameGetContext           ; 020662A4 ba2200eb
	ldr      r0, [r0, #0x5e0]         ; 020662A8 e00590e5
	cmp      r0, #0                   ; 020662AC 000050e3
	bne      .loc_0206630C            ; 020662B0 1500001a
	bl       GameGetContext           ; 020662B4 b62200eb
	mov      r6, r0                   ; 020662B8 0060a0e1
	bl       GameGetContext           ; 020662BC b42200eb
	mov      r5, r0                   ; 020662C0 0050a0e1
	bl       GameGetContext           ; 020662C4 b22200eb
	mov      r4, r0                   ; 020662C8 0040a0e1
	bl       GameGetContext           ; 020662CC b02200eb
	mov      r2, r0                   ; 020662D0 0020a0e1
	mov      r0, #0x14                ; 020662D4 1400a0e3
	str      r0, [sp]                 ; 020662D8 00008de5
	mov      r0, #1                   ; 020662DC 0100a0e3
	str      r0, [sp, #4]             ; 020662E0 04008de5
	mov      r3, #0                   ; 020662E4 0030a0e3
	str      r3, [sp, #8]             ; 020662E8 08308de5
	; func pointer
	ldr      r0, [pc, #0xe0]          ; 020662EC e0009fe5
	str      r0, [sp, #0xc]           ; 020662F0 0c008de5
	str      r3, [sp, #0x10]          ; 020662F4 10308de5
	ldr      r0, [r5, #0x684]         ; 020662F8 840695e5
	ldr      r1, [r4, #0x684]         ; 020662FC 841694e5
	ldr      r2, [r2, #0x688]         ; 02066300 882692e5
	bl       Sub_02030E60             ; 02066304 d52affeb
	str      r0, [r6, #0x5e0]         ; 02066308 e00586e5
.loc_0206630C:
	bl       GameGetContext           ; 0206630C a02200eb
	ldr      r0, [r0, #0x5e0]         ; 02066310 e00590e5
	cmp      r0, #0                   ; 02066314 000050e3
	bne      .loc_02066330            ; 02066318 0400001a
	mov      r0, #5                   ; 0206631C 0500a0e3
	bl       Sub_0206CC08             ; 02066320 381a00eb
	cmp      r0, #0                   ; 02066324 000050e3
	addne    sp, sp, #0x8c            ; 02066328 8cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0206632C f083bd18
.loc_02066330:
	mov      r0, #5                   ; 02066330 0500a0e3
	bl       Sub_020680A0             ; 02066334 590700eb
	bl       Sub_0206CB94             ; 02066338 151a00eb
	cmp      r0, #0                   ; 0206633C 000050e3
	addne    sp, sp, #0x8c            ; 02066340 8cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 02066344 f083bd18
	bl       GameGetContext           ; 02066348 912200eb
	ldr      r0, [r0, #0x10]          ; 0206634C 100090e5
	cmp      r0, #0                   ; 02066350 000050e3
	bne      .loc_02066374            ; 02066354 0600001a
	bl       GameGetContext           ; 02066358 8d2200eb
	ldr      r0, [r0, #0x678]         ; 0206635C 780690e5
	bl       Sub_02065BB4             ; 02066360 13feffeb
	cmp      r0, #0                   ; 02066364 000050e3
	beq      .loc_02066380            ; 02066368 0400000a
	add      sp, sp, #0x8c            ; 0206636C 8cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02066370 f083bde8
.loc_02066374:
	bl       GameGetContext           ; 02066374 862200eb
	ldr      r0, [r0, #0x10]          ; 02066378 100090e5
	bl       Sub_0204C144             ; 0206637C 7097ffeb
.loc_02066380:
	bl       GameGetContext           ; 02066380 832200eb
	ldr      r0, [r0, #0x798]         ; 02066384 980790e5
	cmp      r0, #0                   ; 02066388 000050e3
	bne      .loc_020663A8            ; 0206638C 0500001a
	bl       GameGetContext           ; 02066390 7f2200eb
	ldr      r0, [r0, #0x678]         ; 02066394 780690e5
	bl       Format_02068604          ; 02066398 990800eb
	bl       Sub_0206CC08             ; 0206639C 191a00eb
	add      sp, sp, #0x8c            ; 020663A0 8cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020663A4 f083bde8
.loc_020663A8:
	bl       GameGetContext           ; 020663A8 792200eb
	ldr      r0, [r0, #0x10]          ; 020663AC 100090e5
	bl       Sub_0204C144             ; 020663B0 6397ffeb
	mov      r0, #3                   ; 020663B4 0300a0e3
	bl       GameSetScene             ; 020663B8 792200eb
	mov      r0, r7                   ; 020663BC 0700a0e1
	mov      r1, #0                   ; 020663C0 0010a0e3
	bl       Sub_0206A838             ; 020663C4 1b1100eb
	bl       Sub_0206A80C             ; 020663C8 0f1100eb
	add      sp, sp, #0x8c            ; 020663CC 8cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020663D0 f083bde8
	; func pointer -> WifiNet_0206CEC4
	.word    0x0206CEC4          ; 020663D4


Filesys_020663D8::
; General logic (not yet identified)
; arm at 0x020663D8, 0x3C bytes, class: filesys
; calls: Filesys_0204BEBC, GameGetContext
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020663D8 10402de9
	movs     r4, r0                   ; 020663DC 0040b0e1
	popeq    {r4, pc}                 ; 020663E0 1080bd08
	bl       Filesys_0204BEBC         ; 020663E4 b496ffeb
	ldr      r0, [r4, #0xb4]          ; 020663E8 b40094e5
	cmp      r0, #0                   ; 020663EC 000050e3
	popne    {r4, pc}                 ; 020663F0 1080bd18
	bl       GameGetContext           ; 020663F4 662200eb
	ldrb     r0, [r0, #0x14]          ; 020663F8 1400d0e5
	cmp      r0, #0                   ; 020663FC 000050e3
	cmpne    r0, #2                   ; 02066400 02005013
	cmpne    r0, #3                   ; 02066404 03005013
	popne    {r4, pc}                 ; 02066408 1080bd18
	bl       GameGetContext           ; 0206640C 602200eb
	pop      {r4, pc}                 ; 02066410 1080bde8

