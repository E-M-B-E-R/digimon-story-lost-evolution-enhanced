; display/display_02266000.s  0x02266000-0x0226765C  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_02266000::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x02266000, 0xF4 bytes, class: display
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02266000 70402de9
	bl       TaskGetCurrent           ; 02266004 4d4cf8eb
	mov      r4, r0                   ; 02266008 0040a0e1
	ldr      r0, [r4, #0x1c]          ; 0226600C 1c0094e5
	cmp      r0, #0                   ; 02266010 000050e3
	beq      .loc_0226602C            ; 02266014 0400000a
	cmp      r0, #0x64                ; 02266018 640050e3
	beq      .loc_02266084            ; 0226601C 1800000a
	cmp      r0, #0xc8                ; 02266020 c80050e3
	beq      .loc_022660D0            ; 02266024 2900000a
	pop      {r4, r5, r6, pc}         ; 02266028 7080bde8
.loc_0226602C:
	ldr      r0, [r4, #0x20]          ; 0226602C 200094e5
	sub      r0, r0, #1               ; 02266030 010040e2
	str      r0, [r4, #0x20]          ; 02266034 200084e5
	cmp      r0, #0                   ; 02266038 000050e3
	popgt    {r4, r5, r6, pc}         ; 0226603C 7080bdc8
	mov      r0, #1                   ; 02266040 0100a0e3
	bl       OverlayLoad              ; 02266044 7392f8eb
	add      r0, r4, #0x28            ; 02266048 280084e2
	bl       Irq_02079688             ; 0226604C 8d4df8eb
	mov      r5, #0                   ; 02266050 0050a0e3
	ldr      r0, [r4, #0x24]          ; 02266054 240094e5
	mov      r1, #1                   ; 02266058 0110a0e3
	mov      r2, #0                   ; 0226605C 0020a0e3
	bl       #0x22463c0               ; 02266060 d680ffeb
	str      r0, [r4, #0x30]          ; 02266064 300084e5
	add      r0, r4, #0x28            ; 02266068 280084e2
	bl       Irq_020796D0             ; 0226606C 974df8eb
	bl       CacheMpu_0207AD00        ; 02266070 2253f8eb
	str      r5, [r4, #0x20]          ; 02266074 205084e5
	mov      r0, #0x64                ; 02266078 6400a0e3
	str      r0, [r4, #0x1c]          ; 0226607C 1c0084e5
	pop      {r4, r5, r6, pc}         ; 02266080 7080bde8
.loc_02266084:
	ldr      r0, [r4, #0x20]          ; 02266084 200094e5
	add      r0, r0, #1               ; 02266088 010080e2
	str      r0, [r4, #0x20]          ; 0226608C 200084e5
	cmp      r0, #0xa                 ; 02266090 0a0050e3
	poplt    {r4, r5, r6, pc}         ; 02266094 7080bdb8
	mov      r6, #0                   ; 02266098 0060a0e3
	mov      r0, r6                   ; 0226609C 0600a0e1
	bl       OverlayLoad              ; 022660A0 5c92f8eb
	mov      r5, #1                   ; 022660A4 0150a0e3
	mov      r0, r5                   ; 022660A8 0500a0e1
	bl       Power_0200EBBC           ; 022660AC c2a2f6eb
	mov      r1, r5                   ; 022660B0 0510a0e1
	mov      r2, r5                   ; 022660B4 0520a0e1
	mov      r3, r6                   ; 022660B8 0630a0e1
	mov      r0, #3                   ; 022660BC 0300a0e3
	bl       ScreenEffectStart        ; 022660C0 c94df8eb
	mov      r0, #0xc8                ; 022660C4 c800a0e3
	str      r0, [r4, #0x1c]          ; 022660C8 1c0084e5
	pop      {r4, r5, r6, pc}         ; 022660CC 7080bde8
.loc_022660D0:
	bl       Display_02001974         ; 022660D0 276ef6eb
	; HW: Engine B display regs
	ldr      r2, [pc, #0x14]          ; 022660D4 14209fe5
	mov      r0, r4                   ; 022660D8 0400a0e1
	; HW: Engine B display regs
	ldr      r1, [r2]                 ; 022660DC 001092e5
	orr      r1, r1, #0x10000         ; 022660E0 011881e3
	; HW: Engine B display regs
	str      r1, [r2]                 ; 022660E4 001082e5
	bl       TaskDelete               ; 022660E8 0a4cf8eb
	pop      {r4, r5, r6, pc}         ; 022660EC 7080bde8
	; HW: Engine B display regs
	.word    0x04001000          ; 022660F0


Sub_022660F4::
; General logic (not yet identified)
; arm at 0x022660F4, 0x38 bytes
; calls: Sub_022670C8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 022660F4 10402de9
	bl       TaskGetCurrent           ; 022660F8 104cf8eb
	mov      r4, r0                   ; 022660FC 0040a0e1
	ldr      r0, [r4, #0x24]          ; 02266100 240094e5
	bl       Sub_022670C8             ; 02266104 ef0300eb
	ldr      r0, [pc, #0x18]          ; 02266108 18009fe5
	mov      r1, #0                   ; 0226610C 0010a0e3
	str      r1, [r0]                 ; 02266110 001080e5
	ldr      r0, [r4, #0x34]          ; 02266114 340094e5
	cmp      r0, #0                   ; 02266118 000050e3
	poplt    {r4, pc}                 ; 0226611C 1080bdb8
	bl       MusicPlay                ; 02266120 ae97f8eb
	pop      {r4, pc}                 ; 02266124 1080bde8
	.word    0x022782A0          ; 02266128


Sub_0226612C::
; General logic (not yet identified)
; arm at 0x0226612C, 0x80 bytes
; calls: Sub_022661AC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226612C 38402de9
	mov      r5, r0                   ; 02266130 0050a0e1
	mov      r4, r1                   ; 02266134 0140a0e1
	bl       Sub_022661AC             ; 02266138 1b0000eb
	cmp      r0, #0                   ; 0226613C 000050e3
	beq      .loc_0226615C            ; 02266140 0500000a
	cmp      r4, #0                   ; 02266144 000054e3
	bne      .loc_0226615C            ; 02266148 0300001a
	add      r0, r5, #4               ; 0226614C 040085e2
	bl       Sub_0205B53C             ; 02266150 f9d4f7eb
	mov      r0, #0                   ; 02266154 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02266158 3880bde8
.loc_0226615C:
	add      r0, r5, #4               ; 0226615C 040085e2
	bl       Sub_0205B098             ; 02266160 ccd3f7eb
	add      r0, r5, #4               ; 02266164 040085e2
	bl       Sub_0205B53C             ; 02266168 f3d4f7eb
	add      r0, r5, #4               ; 0226616C 040085e2
	bl       Thunk_0205B20C           ; 02266170 25d4f7eb
	mov      r4, #0                   ; 02266174 0040a0e3
	mov      r1, r4                   ; 02266178 0410a0e1
	add      r0, r5, #0x44            ; 0226617C 440085e2
	mov      r2, #0xc0                ; 02266180 c020a0e3
	bl       MiCpuFill8               ; 02266184 7f87f6eb
	mov      r1, r4                   ; 02266188 0410a0e1
	add      r0, r5, #0x104           ; 0226618C 410f85e2
	mov      r2, #0x180               ; 02266190 062da0e3
	bl       MiCpuFill8               ; 02266194 7b87f6eb
	ldr      r1, [r5]                 ; 02266198 001095e5
	mov      r0, #1                   ; 0226619C 0100a0e3
	orr      r1, r1, #0x80000000      ; 022661A0 021181e3
	str      r1, [r5]                 ; 022661A4 001085e5
	pop      {r3, r4, r5, pc}         ; 022661A8 3880bde8


Sub_022661AC::
; Leaf function (calls nothing)
; arm at 0x022661AC, 0x2C bytes
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 022661AC 10402de9
	mov      r4, r0                   ; 022661B0 0040a0e1
	ldr      r0, [r4]                 ; 022661B4 000094e5
	tst      r0, #0x80000000          ; 022661B8 020110e3
	moveq    r0, #0                   ; 022661BC 0000a003
	popeq    {r4, pc}                 ; 022661C0 1080bd08
	add      r0, r4, #4               ; 022661C4 040084e2
	bl       Thunk_0205B1E8           ; 022661C8 06d4f7eb
	add      r0, r4, #4               ; 022661CC 040084e2
	bl       Sub_0205B0B4             ; 022661D0 b7d3f7eb
	pop      {r4, pc}                 ; 022661D4 1080bde8


Thunk_022661D8::
; Thunk/veneer: forwards control to another routine
; arm at 0x022661D8, 0x10 bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 022661D8 04c09fe5
	mov      r1, #0                   ; 022661DC 0010a0e3
	bx       ip                       ; 022661E0 1cff2fe1
	; func pointer -> Sub_0226612C
	.word    0x0226612C          ; 022661E4


NetSub_022661E8::
; Thunk/veneer: forwards control to another routine
; arm at 0x022661E8, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 022661E8 04c09fe5
	mov      r1, #1                   ; 022661EC 0110a0e3
	bx       ip                       ; 022661F0 1cff2fe1
	; func pointer -> Sub_0226612C
	.word    0x0226612C          ; 022661F4


NetSub_022661F8::
; General logic (not yet identified)
; arm at 0x022661F8, 0x30 bytes
; calls: Sub_022661AC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022661F8 10402de9
	mov      r4, r0                   ; 022661FC 0040a0e1
	bl       Sub_022661AC             ; 02266200 e9ffffeb
	cmp      r0, #0                   ; 02266204 000050e3
	moveq    r0, #0                   ; 02266208 0000a003
	popeq    {r4, pc}                 ; 0226620C 1080bd08
	add      r0, r4, #4               ; 02266210 040084e2
	bl       Sub_0205B164             ; 02266214 d2d3f7eb
	cmp      r0, #0                   ; 02266218 000050e3
	moveq    r0, #1                   ; 0226621C 0100a003
	movne    r0, #0                   ; 02266220 0000a013
	pop      {r4, pc}                 ; 02266224 1080bde8


NetSub_02266228::
; General logic (not yet identified)
; arm at 0x02266228, 0x30 bytes
; calls: Sub_022661AC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02266228 10402de9
	mov      r4, r0                   ; 0226622C 0040a0e1
	bl       Sub_022661AC             ; 02266230 ddffffeb
	cmp      r0, #0                   ; 02266234 000050e3
	moveq    r0, #0                   ; 02266238 0000a003
	popeq    {r4, pc}                 ; 0226623C 1080bd08
	add      r0, r4, #4               ; 02266240 040084e2
	bl       Sub_0205B0FC             ; 02266244 acd3f7eb
	cmp      r0, #0                   ; 02266248 000050e3
	movne    r0, #1                   ; 0226624C 0100a013
	moveq    r0, #0                   ; 02266250 0000a003
	pop      {r4, pc}                 ; 02266254 1080bde8


Sub_02266258::
; General logic (not yet identified)
; arm at 0x02266258, 0x28 bytes
; calls: Sub_022661AC
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02266258 10402de9
	mov      r4, r0                   ; 0226625C 0040a0e1
	bl       Sub_022661AC             ; 02266260 d1ffffeb
	cmp      r0, #0                   ; 02266264 000050e3
	moveq    r0, #0                   ; 02266268 0000a003
	moveq    r1, r0                   ; 0226626C 0010a001
	popeq    {r4, pc}                 ; 02266270 1080bd08
	add      r0, r4, #4               ; 02266274 040084e2
	bl       Sub_0205B2C0             ; 02266278 10d4f7eb
	pop      {r4, pc}                 ; 0226627C 1080bde8


Sub_02266280::
; Leaf function (calls nothing)
; arm at 0x02266280, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r0]                 ; 02266280 001090e5
	tst      r1, #0x80000000          ; 02266284 020111e3
	moveq    r0, #0                   ; 02266288 0000a003
	orrne    r1, r1, #1               ; 0226628C 01108113
	strne    r1, [r0]                 ; 02266290 00108015
	movne    r0, #1                   ; 02266294 0100a013
	bx       lr                       ; 02266298 1eff2fe1


Sub_0226629C::
; Leaf function (calls nothing)
; arm at 0x0226629C, 0x40 bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0226629C 10402de9
	mov      r4, r0                   ; 022662A0 0040a0e1
	ldr      r0, [r4]                 ; 022662A4 000094e5
	tst      r0, #0x80000000          ; 022662A8 020110e3
	moveq    r0, #0                   ; 022662AC 0000a003
	popeq    {r4, pc}                 ; 022662B0 1080bd08
	add      r0, r4, #4               ; 022662B4 040084e2
	bl       Thunk_0205B1E8           ; 022662B8 cad3f7eb
	cmp      r0, #0                   ; 022662BC 000050e3
	movne    r0, #1                   ; 022662C0 0100a013
	popne    {r4, pc}                 ; 022662C4 1080bd18
	ldr      r0, [r4]                 ; 022662C8 000094e5
	tst      r0, #1                   ; 022662CC 010010e3
	movne    r0, #1                   ; 022662D0 0100a013
	moveq    r0, #0                   ; 022662D4 0000a003
	pop      {r4, pc}                 ; 022662D8 1080bde8


Sub_022662DC::
; Leaf function (calls nothing)
; arm at 0x022662DC, 0x2C bytes
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 022662DC 10402de9
	mov      r4, r0                   ; 022662E0 0040a0e1
	ldr      r0, [r4]                 ; 022662E4 000094e5
	tst      r0, #0x80000000          ; 022662E8 020110e3
	popeq    {r4, pc}                 ; 022662EC 1080bd08
	add      r0, r4, #4               ; 022662F0 040084e2
	bl       Thunk_0205B20C           ; 022662F4 c4d3f7eb
	ldr      r0, [r4]                 ; 022662F8 000094e5
	bic      r0, r0, #1               ; 022662FC 0100c0e3
	str      r0, [r4]                 ; 02266300 000084e5
	pop      {r4, pc}                 ; 02266304 1080bde8


Sub_02266308::
; Uses multiply instructions
; Contains a loop
; arm at 0x02266308, 0xEC bytes
; calls: Sub_02266258
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02266308 f0432de9
	sub      sp, sp, #0xc             ; 0226630C 0cd04de2
	mov      r6, r0                   ; 02266310 0060a0e1
	mov      r5, r1                   ; 02266314 0150a0e1
	mov      r4, r2                   ; 02266318 0240a0e1
	bl       Sub_02266258             ; 0226631C cdffffeb
	cmp      r1, #0                   ; 02266320 000051e3
	cmpeq    r0, #0                   ; 02266324 00005003
	mov      r2, #0                   ; 02266328 0020a0e3
	beq      .loc_02266344            ; 0226632C 0400000a
	cmp      r4, r1                   ; 02266330 010054e1
	cmpeq    r5, r0                   ; 02266334 00005501
	addeq    sp, sp, #0xc             ; 02266338 0cd08d02
	subeq    r0, r2, #5               ; 0226633C 05004202
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02266340 f083bd08
.loc_02266344:
	mov      r1, r5                   ; 02266344 0510a0e1
	mov      r2, r4                   ; 02266348 0420a0e1
	add      r0, r6, #4               ; 0226634C 040086e2
	bl       Sub_0205ACD0             ; 02266350 5ed2f7eb
	cmp      r0, #0                   ; 02266354 000050e3
	addeq    sp, sp, #0xc             ; 02266358 0cd08d02
	mvneq    r0, #2                   ; 0226635C 0200e003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02266360 f083bd08
	add      r7, sp, #0               ; 02266364 00708de2
	mov      r1, r5                   ; 02266368 0510a0e1
	mov      r0, r7                   ; 0226636C 0700a0e1
	mov      r2, r4                   ; 02266370 0420a0e1
	bl       Sub_0205B2F4             ; 02266374 ded3f7eb
	mov      r0, r7                   ; 02266378 0700a0e1
	bl       Sub_0205B074             ; 0226637C 3cd3f7eb
	cmp      r0, #0                   ; 02266380 000050e3
	addeq    sp, sp, #0xc             ; 02266384 0cd08d02
	mvneq    r0, #3                   ; 02266388 0300e003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 0226638C f083bd08
	mov      sb, #0                   ; 02266390 0090a0e3
	mov      r8, sb                   ; 02266394 0980a0e1
	add      r6, r6, #0x44            ; 02266398 446086e2
	mov      r4, #0xc                 ; 0226639C 0c40a0e3
.loc_022663A0:
	mul      r5, r8, r4               ; 022663A0 980405e0
	add      r0, r6, r5               ; 022663A4 050086e0
	bl       Sub_0205B074             ; 022663A8 31d3f7eb
	cmp      r0, #0                   ; 022663AC 000050e3
	beq      .loc_022663D4            ; 022663B0 0700000a
	mov      r1, r7                   ; 022663B4 0710a0e1
	add      r0, r6, r5               ; 022663B8 050086e0
	add      sb, sb, #1               ; 022663BC 019089e2
	bl       Sub_0205B3D0             ; 022663C0 02d4f7eb
	cmp      r0, #1                   ; 022663C4 010050e3
	addeq    sp, sp, #0xc             ; 022663C8 0cd08d02
	mvneq    r0, #0                   ; 022663CC 0000e003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 022663D0 f083bd08
.loc_022663D4:
	add      r8, r8, #1               ; 022663D4 018088e2
	cmp      r8, #0x10                ; 022663D8 100058e3
	blt      .loc_022663A0            ; 022663DC efffffba
	mvn      r0, #1                   ; 022663E0 0100e0e3
	cmp      sb, #0x10                ; 022663E4 100059e3
	movne    r0, #0                   ; 022663E8 0000a013
	add      sp, sp, #0xc             ; 022663EC 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 022663F0 f083bde8


Sub_022663F4::
; General logic (not yet identified)
; arm at 0x022663F4, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 022663F4 0f002de9


Sub_022663F8::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022663F8, 0x168 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022663F8 f84f2de9
	add      fp, sp, #0x2c            ; 022663FC 2cb08de2
	mov      sl, r0                   ; 02266400 00a0a0e1
	mov      r0, fp                   ; 02266404 0b00a0e1
	bl       Sub_0205B074             ; 02266408 19d3f7eb
	cmp      r0, #0                   ; 0226640C 000050e3
	mvneq    r0, #3                   ; 02266410 0300e003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02266414 f84fbd08
	addeq    sp, sp, #0x10            ; 02266418 10d08d02
	bxeq     lr                       ; 0226641C 1eff2f01
	mvn      sb, #0                   ; 02266420 0090e0e3
	mov      r8, #0                   ; 02266424 0080a0e3
	mov      r4, sb                   ; 02266428 0940a0e1
	add      r7, sl, #0x44            ; 0226642C 44708ae2
	mov      r5, #0xc                 ; 02266430 0c50a0e3
.loc_02266434:
	mul      r6, r8, r5               ; 02266434 980506e0
	add      r0, r7, r6               ; 02266438 060087e0
	bl       Sub_0205B074             ; 0226643C 0cd3f7eb
	cmp      r0, #0                   ; 02266440 000050e3
	beq      .loc_022664C0            ; 02266444 1d00000a
	mov      r1, fp                   ; 02266448 0b10a0e1
	add      r0, r7, r6               ; 0226644C 060087e0
	bl       Sub_0205B3D0             ; 02266450 ded3f7eb
	cmp      r0, #1                   ; 02266454 010050e3
	bne      .loc_022664C8            ; 02266458 1a00001a
	add      r0, sl, #0x104           ; 0226645C 410f8ae2
	adds     r5, r0, r8, lsl #5       ; 02266460 885290e0
	beq      .loc_022664B0            ; 02266464 1100000a
	mov      r4, #0x1a                ; 02266468 1a40a0e3
	ldr      r1, [sp, #0x38]          ; 0226646C 38109de5
	mov      r0, r5                   ; 02266470 0500a0e1
	mov      r2, r4                   ; 02266474 0420a0e1
	bl       Strlen_0201AF04          ; 02266478 a1d2f6eb
	cmp      r0, #0                   ; 0226647C 000050e3
	beq      .loc_022664B0            ; 02266480 0a00000a
	mov      r0, r5                   ; 02266484 0500a0e1
	mov      r1, #0                   ; 02266488 0010a0e3
	mov      r2, #0x20                ; 0226648C 2020a0e3
	bl       MiCpuFill8               ; 02266490 bc86f6eb
	ldr      r1, [sp, #0x38]          ; 02266494 38109de5
	mov      r0, r5                   ; 02266498 0500a0e1
	mov      r2, r4                   ; 0226649C 0420a0e1
	bl       Sub_0201AC70             ; 022664A0 f2d1f6eb
	ldr      r0, [sl]                 ; 022664A4 00009ae5
	orr      r0, r0, #1               ; 022664A8 010080e3
	str      r0, [sl]                 ; 022664AC 00008ae5
.loc_022664B0:
	mvn      r0, #0                   ; 022664B0 0000e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022664B4 f84fbde8
	add      sp, sp, #0x10            ; 022664B8 10d08de2
	bx       lr                       ; 022664BC 1eff2fe1
.loc_022664C0:
	cmp      sb, r4                   ; 022664C0 040059e1
	moveq    sb, r8                   ; 022664C4 0890a001
.loc_022664C8:
	add      r8, r8, #1               ; 022664C8 018088e2
	cmp      r8, #0x10                ; 022664CC 100058e3
	blt      .loc_02266434            ; 022664D0 d7ffffba
	mvn      r0, #0                   ; 022664D4 0000e0e3
	cmp      sb, r0                   ; 022664D8 000059e1
	subeq    r0, r0, #1               ; 022664DC 01004002
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022664E0 f84fbd08
	addeq    sp, sp, #0x10            ; 022664E4 10d08d02
	bxeq     lr                       ; 022664E8 1eff2f01
	mov      r4, #0xc                 ; 022664EC 0c40a0e3
	mul      r6, sb, r4               ; 022664F0 990406e0
	add      r7, sl, #0x44            ; 022664F4 44708ae2
	mov      r5, #0                   ; 022664F8 0050a0e3
	mov      r1, r5                   ; 022664FC 0510a0e1
	mov      r2, r4                   ; 02266500 0420a0e1
	add      r0, r7, r6               ; 02266504 060087e0
	bl       MiCpuFill8               ; 02266508 9e86f6eb
	add      r0, sp, #0x2c            ; 0226650C 2c008de2
	mov      r2, r4                   ; 02266510 0420a0e1
	add      r1, r7, r6               ; 02266514 061087e0
	bl       MiCpuCopy8               ; 02266518 f886f6eb
	add      r0, sl, #0x104           ; 0226651C 410f8ae2
	add      r4, r0, sb, lsl #5       ; 02266520 894280e0
	mov      r0, r4                   ; 02266524 0400a0e1
	mov      r1, r5                   ; 02266528 0510a0e1
	mov      r2, #0x20                ; 0226652C 2020a0e3
	bl       MiCpuFill8               ; 02266530 9486f6eb
	ldr      r1, [sp, #0x38]          ; 02266534 38109de5
	mov      r0, r4                   ; 02266538 0400a0e1
	mov      r2, #0x1a                ; 0226653C 1a20a0e3
	bl       Sub_0201AC70             ; 02266540 cad1f6eb
	ldr      r1, [sl]                 ; 02266544 00109ae5
	mov      r0, sb                   ; 02266548 0900a0e1
	orr      r1, r1, #1               ; 0226654C 011081e3
	str      r1, [sl]                 ; 02266550 00108ae5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02266554 f84fbde8
	add      sp, sp, #0x10            ; 02266558 10d08de2
	bx       lr                       ; 0226655C 1eff2fe1


Sub_02266560::
; General logic (not yet identified)
; arm at 0x02266560, 0x8C bytes
; calls: Sub_02266258, Sub_022663F4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02266560 f0412de9
	sub      sp, sp, #0x10            ; 02266564 10d04de2
	mov      r8, r0                   ; 02266568 0080a0e1
	mov      r7, r1                   ; 0226656C 0170a0e1
	mov      r6, r2                   ; 02266570 0260a0e1
	mov      r5, r3                   ; 02266574 0350a0e1
	bl       Sub_02266258             ; 02266578 36ffffeb
	cmp      r1, #0                   ; 0226657C 000051e3
	cmpeq    r0, #0                   ; 02266580 00005003
	mov      r2, #0                   ; 02266584 0020a0e3
	beq      .loc_022665A0            ; 02266588 0400000a
	cmp      r6, r1                   ; 0226658C 010056e1
	cmpeq    r7, r0                   ; 02266590 00005701
	addeq    sp, sp, #0x10            ; 02266594 10d08d02
	subeq    r0, r2, #5               ; 02266598 05004202
	popeq    {r4, r5, r6, r7, r8, pc} ; 0226659C f081bd08
.loc_022665A0:
	mov      r1, r7                   ; 022665A0 0710a0e1
	mov      r2, r6                   ; 022665A4 0620a0e1
	add      r0, r8, #4               ; 022665A8 040088e2
	bl       Sub_0205ACD0             ; 022665AC c7d1f7eb
	cmp      r0, #0                   ; 022665B0 000050e3
	addeq    sp, sp, #0x10            ; 022665B4 10d08d02
	mvneq    r0, #2                   ; 022665B8 0200e003
	popeq    {r4, r5, r6, r7, r8, pc} ; 022665BC f081bd08
	add      r4, sp, #4               ; 022665C0 04408de2
	mov      r1, r7                   ; 022665C4 0710a0e1
	mov      r0, r4                   ; 022665C8 0400a0e1
	mov      r2, r6                   ; 022665CC 0620a0e1
	bl       Sub_0205B2F4             ; 022665D0 47d3f7eb
	str      r5, [sp]                 ; 022665D4 00508de5
	mov      r0, r8                   ; 022665D8 0800a0e1
	ldm      r4, {r1, r2, r3}         ; 022665DC 0e0094e8
	bl       Sub_022663F4             ; 022665E0 83ffffeb
	add      sp, sp, #0x10            ; 022665E4 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 022665E8 f081bde8


Memcpy_022665EC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022665EC, 0x38 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022665EC f8402de9
	mov      r7, #0                   ; 022665F0 0070a0e3
	mov      r6, r7                   ; 022665F4 0760a0e1
	add      r5, r0, #0x44            ; 022665F8 445080e2
	mov      r4, #0xc                 ; 022665FC 0c40a0e3
.loc_02266600:
	mla      r0, r7, r4, r5           ; 02266600 975420e0
	bl       Sub_0205B074             ; 02266604 9ad2f7eb
	cmp      r0, #0                   ; 02266608 000050e3
	add      r7, r7, #1               ; 0226660C 017087e2
	addne    r6, r6, #1               ; 02266610 01608612
	cmp      r7, #0x10                ; 02266614 100057e3
	blt      .loc_02266600            ; 02266618 f8ffffba
	mov      r0, r6                   ; 0226661C 0600a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02266620 f880bde8


Sub_02266624::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02266624, 0xD0 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02266624 f0472de9
	movs     r4, r1                   ; 02266628 0140b0e1
	mov      r5, r0                   ; 0226662C 0050a0e1
	mov      r8, #0xc                 ; 02266630 0c80a0e3
	bmi      .loc_02266640            ; 02266634 0100004a
	cmp      r4, #0x10                ; 02266638 100054e3
	blt      .loc_02266648            ; 0226663C 010000ba
.loc_02266640:
	mov      r0, #0                   ; 02266640 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02266644 f087bde8
.loc_02266648:
	mul      r6, r4, r8               ; 02266648 940806e0
	add      r0, r5, #0x44            ; 0226664C 440085e2
	add      r0, r0, r6               ; 02266650 060080e0
	bl       Sub_0205B074             ; 02266654 86d2f7eb
	cmp      r0, #0                   ; 02266658 000050e3
	moveq    r0, #0                   ; 0226665C 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02266660 f087bd08
	add      r0, r5, #0x44            ; 02266664 440085e2
	add      r0, r0, r6               ; 02266668 060080e0
	bl       Sub_02061898             ; 0226666C 89ecf7eb
	cmp      r4, #0xf                 ; 02266670 0f0054e3
	bge      .loc_022666B4            ; 02266674 0e0000aa
	add      sb, r5, #0x44            ; 02266678 449085e2
	add      r7, r5, #0x104           ; 0226667C 417f85e2
	mov      r6, #0x20                ; 02266680 2060a0e3
.loc_02266684:
	add      sl, r4, #1               ; 02266684 01a084e2
	mla      r0, sl, r8, sb           ; 02266688 9a9820e0
	mla      r1, r4, r8, sb           ; 0226668C 949821e0
	mov      r2, r8                   ; 02266690 0820a0e1
	bl       MiCpuCopy8               ; 02266694 9986f6eb
	mov      r2, r6                   ; 02266698 0620a0e1
	add      r0, r7, sl, lsl #5       ; 0226669C 8a0287e0
	add      r1, r7, r4, lsl #5       ; 022666A0 841287e0
	bl       MiCpuCopy8               ; 022666A4 9586f6eb
	add      r4, r4, #1               ; 022666A8 014084e2
	cmp      r4, #0xf                 ; 022666AC 0f0054e3
	blt      .loc_02266684            ; 022666B0 f3ffffba
.loc_022666B4:
	add      r0, r5, #0x44            ; 022666B4 440085e2
	mov      r2, #0xc                 ; 022666B8 0c20a0e3
	mla      r0, r4, r2, r0           ; 022666BC 940220e0
	mov      r6, #0                   ; 022666C0 0060a0e3
	mov      r1, r6                   ; 022666C4 0610a0e1
	bl       MiCpuFill8               ; 022666C8 2e86f6eb
	add      r0, r5, #0x104           ; 022666CC 410f85e2
	mov      r1, r6                   ; 022666D0 0610a0e1
	add      r0, r0, r4, lsl #5       ; 022666D4 840280e0
	mov      r2, #0x20                ; 022666D8 2020a0e3
	bl       MiCpuFill8               ; 022666DC 2986f6eb
	ldr      r1, [r5]                 ; 022666E0 001095e5
	mov      r0, #1                   ; 022666E4 0100a0e3
	orr      r1, r1, #1               ; 022666E8 011081e3
	str      r1, [r5]                 ; 022666EC 001085e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 022666F0 f087bde8


Sub_022666F4::
; Leaf function (calls nothing)
; arm at 0x022666F4, 0x14 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 022666F4 08402de9
	add      r0, r0, #4               ; 022666F8 040080e2
	bl       Sub_0205B330             ; 022666FC 0bd3f7eb
	mov      r0, #1                   ; 02266700 0100a0e3
	pop      {r3, pc}                 ; 02266704 0880bde8


Sub_02266708::
; Leaf function (calls nothing)
; arm at 0x02266708, 0x14 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #0x10                ; 02266708 100051e3
	movhs    r0, #0                   ; 0226670C 0000a023
	addlo    r0, r0, #0x104           ; 02266710 410f8032
	addlo    r0, r0, r1, lsl #5       ; 02266714 81028030
	bx       lr                       ; 02266718 1eff2fe1


Sub_0226671C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0226671C, 0x7C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0226671C 70402de9
	movs     r5, r1                   ; 02266720 0150b0e1
	mov      r4, r0                   ; 02266724 0040a0e1
	mov      r6, r2                   ; 02266728 0260a0e1
	bmi      .loc_02266738            ; 0226672C 0100004a
	cmp      r5, #0x10                ; 02266730 100055e3
	blt      .loc_02266740            ; 02266734 010000ba
.loc_02266738:
	mov      r0, #0                   ; 02266738 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0226673C 7080bde8
.loc_02266740:
	add      r1, r4, #0x44            ; 02266740 441084e2
	mov      r0, #0xc                 ; 02266744 0c00a0e3
	mla      r0, r5, r0, r1           ; 02266748 951020e0
	bl       Sub_0205B074             ; 0226674C 48d2f7eb
	cmp      r0, #0                   ; 02266750 000050e3
	moveq    r0, #0                   ; 02266754 0000a003
	popeq    {r4, r5, r6, pc}         ; 02266758 7080bd08
	add      r0, r4, #0x104           ; 0226675C 410f84e2
	add      r5, r0, r5, lsl #5       ; 02266760 855280e0
	mov      r0, r5                   ; 02266764 0500a0e1
	mov      r1, #0                   ; 02266768 0010a0e3
	mov      r2, #0x20                ; 0226676C 2020a0e3
	bl       MiCpuFill8               ; 02266770 0486f6eb
	mov      r0, r5                   ; 02266774 0500a0e1
	mov      r1, r6                   ; 02266778 0610a0e1
	mov      r2, #0x1a                ; 0226677C 1a20a0e3
	bl       Sub_0201AC70             ; 02266780 3ad1f6eb
	ldr      r1, [r4]                 ; 02266784 001094e5
	mov      r0, #1                   ; 02266788 0100a0e3
	orr      r1, r1, #1               ; 0226678C 011081e3
	str      r1, [r4]                 ; 02266790 001084e5
	pop      {r4, r5, r6, pc}         ; 02266794 7080bde8


Sub_02266798::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02266798, 0x78 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02266798 70402de9
	mvn      r6, #0                   ; 0226679C 0060e0e3
	cmp      r1, #0x10                ; 022667A0 100051e3
	mvnhs    r0, #0                   ; 022667A4 0000e023
	pophs    {r4, r5, r6, pc}         ; 022667A8 7080bd28
	mov      r2, #0xc                 ; 022667AC 0c20a0e3
	mul      r4, r1, r2               ; 022667B0 910204e0
	add      r5, r0, #0x44            ; 022667B4 445080e2
	add      r0, r5, r4               ; 022667B8 040085e0
	bl       Thunk_0205AB48           ; 022667BC e1d0f7eb
	cmp      r0, #3                   ; 022667C0 030050e3
	addls    pc, pc, r0, lsl #2       ; 022667C4 00f18f90
	b        .loc_02266808            ; 022667C8 0e0000ea
.loc_022667CC:
	b        .loc_022667DC            ; 022667CC 020000ea
.loc_022667D0:
	b        .loc_022667E4            ; 022667D0 030000ea
.loc_022667D4:
	b        .loc_022667EC            ; 022667D4 040000ea
.loc_022667D8:
	b        .loc_022667F4            ; 022667D8 050000ea
.loc_022667DC:
	mov      r6, #0                   ; 022667DC 0060a0e3
	b        .loc_02266808            ; 022667E0 080000ea
.loc_022667E4:
	mov      r6, #1                   ; 022667E4 0160a0e3
	b        .loc_02266808            ; 022667E8 060000ea
.loc_022667EC:
	mov      r6, #2                   ; 022667EC 0260a0e3
	b        .loc_02266808            ; 022667F0 040000ea
.loc_022667F4:
	add      r0, r5, r4               ; 022667F4 040085e0
	bl       Sub_0205AAA8             ; 022667F8 aad0f7eb
	mov      r6, #4                   ; 022667FC 0460a0e3
	cmp      r0, #0                   ; 02266800 000050e3
	moveq    r6, #3                   ; 02266804 0360a003
.loc_02266808:
	mov      r0, r6                   ; 02266808 0600a0e1
	pop      {r4, r5, r6, pc}         ; 0226680C 7080bde8


Sub_02266810::
; Uses multiply instructions
; Contains a loop
; arm at 0x02266810, 0x18C bytes
; calls: Sub_022666F4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02266810 f04f2de9
	sub      sp, sp, #0x14            ; 02266814 14d04de2
	mov      r6, #0                   ; 02266818 0060a0e3
	add      r1, sp, #8               ; 0226681C 08108de2
	mov      r5, r0                   ; 02266820 0050a0e1
	mov      fp, r6                   ; 02266824 06b0a0e1
	mov      r4, #0xc                 ; 02266828 0c40a0e3
	bl       Sub_022666F4             ; 0226682C b0ffffeb
	mov      sb, r6                   ; 02266830 0690a0e1
	add      r8, r5, #0x44            ; 02266834 448085e2
	add      r7, r5, #0x104           ; 02266838 417f85e2
.loc_0226683C:
	mul      sl, sb, r4               ; 0226683C 99040ae0
	add      r0, r8, sl               ; 02266840 0a0088e0
	bl       Sub_0205B074             ; 02266844 0ad2f7eb
	cmp      r0, #0                   ; 02266848 000050e3
	bne      .loc_02266860            ; 0226684C 0300001a
	mov      r1, fp                   ; 02266850 0b10a0e1
	mov      r2, #0x20                ; 02266854 2020a0e3
	add      r0, r7, sb, lsl #5       ; 02266858 890287e0
	b        .loc_02266890            ; 0226685C 0b0000ea
.loc_02266860:
	add      r1, sp, #8               ; 02266860 08108de2
	add      r0, r8, sl               ; 02266864 0a0088e0
	bl       Sub_0205B3D0             ; 02266868 d8d2f7eb
	cmp      r0, #1                   ; 0226686C 010050e3
	bne      .loc_02266894            ; 02266870 0700001a
	mov      r1, r6                   ; 02266874 0610a0e1
	mov      r2, r4                   ; 02266878 0420a0e1
	add      r0, r8, sl               ; 0226687C 0a0088e0
	bl       MiCpuFill8               ; 02266880 c085f6eb
	add      r0, r7, sb, lsl #5       ; 02266884 890287e0
	mov      r1, r6                   ; 02266888 0610a0e1
	mov      r2, #0x20                ; 0226688C 2020a0e3
.loc_02266890:
	bl       MiCpuFill8               ; 02266890 bc85f6eb
.loc_02266894:
	add      sb, sb, #1               ; 02266894 019089e2
	cmp      sb, #0x10                ; 02266898 100059e3
	blt      .loc_0226683C            ; 0226689C e6ffffba
	mov      r0, #0                   ; 022668A0 0000a0e3
	str      r0, [sp, #4]             ; 022668A4 04008de5
	str      r0, [sp]                 ; 022668A8 00008de5
	mov      fp, r0                   ; 022668AC 00b0a0e1
	mov      r6, #0xc                 ; 022668B0 0c60a0e3
	b        .loc_02266978            ; 022668B4 2f0000ea
.loc_022668B8:
	ldr      r0, [sp]                 ; 022668B8 00009de5
	mul      r4, r0, r6               ; 022668BC 900604e0
	add      r0, r5, #0x44            ; 022668C0 440085e2
	add      r0, r0, r4               ; 022668C4 040080e0
	bl       Sub_0205B074             ; 022668C8 e9d1f7eb
	cmp      r0, #0                   ; 022668CC 000050e3
	bne      .loc_0226696C            ; 022668D0 2500001a
	ldr      r0, [sp]                 ; 022668D4 00009de5
	add      sb, r0, #1               ; 022668D8 019080e2
	cmp      sb, #0x10                ; 022668DC 100059e3
	bge      .loc_02266960            ; 022668E0 1e0000aa
	add      r7, r5, #0x104           ; 022668E4 417f85e2
	add      r8, r5, #0x44            ; 022668E8 448085e2
	add      sl, r7, r0, lsl #5       ; 022668EC 80a287e0
.loc_022668F0:
	add      r0, r8, r4               ; 022668F0 040088e0
	bl       Sub_0205B074             ; 022668F4 ded1f7eb
	cmp      r0, #1                   ; 022668F8 010050e3
	bne      .loc_02266954            ; 022668FC 1400001a
	mla      r0, sb, r6, r8           ; 02266900 998620e0
	add      r1, r8, r4               ; 02266904 041088e0
	mov      r2, r6                   ; 02266908 0620a0e1
	bl       MiCpuCopy8               ; 0226690C fb85f6eb
	add      sb, r7, sb, lsl #5       ; 02266910 899287e0
	mov      r0, sb                   ; 02266914 0900a0e1
	mov      r1, sl                   ; 02266918 0a10a0e1
	mov      r2, #0x20                ; 0226691C 2020a0e3
	bl       MiCpuCopy8               ; 02266920 f685f6eb
	add      r0, r8, r4               ; 02266924 040088e0
	mov      r1, fp                   ; 02266928 0b10a0e1
	mov      r2, r6                   ; 0226692C 0620a0e1
	bl       MiCpuFill8               ; 02266930 9485f6eb
	mov      r0, sb                   ; 02266934 0900a0e1
	mov      r1, fp                   ; 02266938 0b10a0e1
	mov      r2, #0x20                ; 0226693C 2020a0e3
	bl       MiCpuFill8               ; 02266940 9085f6eb
	ldr      r0, [r5]                 ; 02266944 000095e5
	mov      sb, #0x11                ; 02266948 1190a0e3
	orr      r0, r0, #1               ; 0226694C 010080e3
	str      r0, [r5]                 ; 02266950 000085e5
.loc_02266954:
	add      sb, sb, #1               ; 02266954 019089e2
	cmp      sb, #0x10                ; 02266958 100059e3
	blt      .loc_022668F0            ; 0226695C e3ffffba
.loc_02266960:
	cmp      sb, #0x10                ; 02266960 100059e3
	moveq    r0, #1                   ; 02266964 0100a003
	streq    r0, [sp, #4]             ; 02266968 04008d05
.loc_0226696C:
	ldr      r0, [sp]                 ; 0226696C 00009de5
	add      r0, r0, #1               ; 02266970 010080e2
	str      r0, [sp]                 ; 02266974 00008de5
.loc_02266978:
	ldr      r0, [sp]                 ; 02266978 00009de5
	cmp      r0, #0x10                ; 0226697C 100050e3
	addge    sp, sp, #0x14            ; 02266980 14d08da2
	popge    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02266984 f08fbda8
	ldr      r0, [sp, #4]             ; 02266988 04009de5
	cmp      r0, #0                   ; 0226698C 000050e3
	beq      .loc_022668B8            ; 02266990 c8ffff0a
	add      sp, sp, #0x14            ; 02266994 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02266998 f08fbde8


Thunk_0226699C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0226699C, 0x8 bytes
; called from 1 known site(s)
	.arm
	add      r0, r0, #4               ; 0226699C 040080e2
	bx       lr                       ; 022669A0 1eff2fe1


Sub_022669A4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x022669A4, 0x18 bytes
; called from 2 known site(s)
	.arm
	cmp      r1, #0x10                ; 022669A4 100051e3
	movhs    r0, #0                   ; 022669A8 0000a023
	addlo    r2, r0, #0x44            ; 022669AC 44208032
	movlo    r0, #0xc                 ; 022669B0 0c00a033
	mlalo    r0, r1, r0, r2           ; 022669B4 91202030
	bx       lr                       ; 022669B8 1eff2fe1


Sub_022669BC::
; General logic (not yet identified)
; arm at 0x022669BC, 0x4C bytes
; calls: Sub_02266A38
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 022669BC 10402de9
	bl       Sub_02266A38             ; 022669C0 1c0000eb
	; func pointer
	ldr      r0, [pc, #0x28]          ; 022669C4 28009fe5
	ldr      r1, [pc, #0x28]          ; 022669C8 28109fe5
	bl       TaskCreate               ; 022669CC 9649f8eb
	bl       Sub_0207919C             ; 022669D0 f149f8eb
	ldr      r4, [pc, #0x20]          ; 022669D4 20409fe5
	ldr      r1, [pc, #0x20]          ; 022669D8 20109fe5
	str      r0, [r4]                 ; 022669DC 000084e5
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 022669E0 1c009fe5
	bl       TaskCreate               ; 022669E4 9049f8eb
	bl       Sub_0207919C             ; 022669E8 eb49f8eb
	str      r0, [r4, #4]             ; 022669EC 040084e5
	pop      {r4, pc}                 ; 022669F0 1080bde8
	; func pointer -> Sub_02266A58
	.word    0x02266A58          ; 022669F4
	.word    0x00000603          ; 022669F8
	.word    0x022782A4          ; 022669FC
	.word    0x0000F005          ; 02266A00
	; func pointer -> Sub_02266A8C
	.word    0x02266A8C          ; 02266A04


Sub_02266A08::
; General logic (not yet identified)
; arm at 0x02266A08, 0x30 bytes
; calls: Sub_02266AC0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02266A08 10402de9
	ldr      r4, [pc, #0x20]          ; 02266A0C 20409fe5
	ldr      r0, [r4]                 ; 02266A10 000094e5
	bl       TaskDeleteById           ; 02266A14 c349f8eb
	ldr      r0, [r4, #4]             ; 02266A18 040094e5
	bl       TaskDeleteById           ; 02266A1C c149f8eb
	mov      r0, #0                   ; 02266A20 0000a0e3
	str      r0, [r4]                 ; 02266A24 000084e5
	str      r0, [r4, #4]             ; 02266A28 040084e5
	bl       Sub_02266AC0             ; 02266A2C 230000eb
	pop      {r4, pc}                 ; 02266A30 1080bde8
	.word    0x022782A4          ; 02266A34


Sub_02266A38::
; General logic (not yet identified)
; arm at 0x02266A38, 0x20 bytes
; calls: Sub_022670F0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02266A38 10402de9
	mov      r4, r0                   ; 02266A3C 0040a0e1
	bl       Sub_022670F0             ; 02266A40 aa0100eb
	ldr      r1, [pc, #8]             ; 02266A44 08109fe5
	str      r0, [r1]                 ; 02266A48 000081e5
	str      r4, [r0, #0x30]          ; 02266A4C 304080e5
	pop      {r4, pc}                 ; 02266A50 1080bde8
	.word    0x022782AC          ; 02266A54


Sub_02266A58::
; Leaf function (calls nothing)
; arm at 0x02266A58, 0x34 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02266A58 08402de9
	; ptr 0x02275710
	ldr      r0, [pc, #0x20]          ; 02266A5C 20009fe5
	ldr      r0, [r0]                 ; 02266A60 000090e5
	cmp      r0, #0                   ; 02266A64 000050e3
	ldrne    r1, [r0]                 ; 02266A68 00109015
	cmpne    r1, #0                   ; 02266A6C 00005113
	popeq    {r3, pc}                 ; 02266A70 0880bd08
	ldr      r0, [pc, #0xc]           ; 02266A74 0c009fe5
	ldr      r0, [r0]                 ; 02266A78 000090e5
	blx      r1                       ; 02266A7C 31ff2fe1
	pop      {r3, pc}                 ; 02266A80 0880bde8
	.word    0x02275710          ; 02266A84
	.word    0x022782AC          ; 02266A88


Sub_02266A8C::
; Leaf function (calls nothing)
; arm at 0x02266A8C, 0x34 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02266A8C 08402de9
	; ptr 0x02275710
	ldr      r0, [pc, #0x20]          ; 02266A90 20009fe5
	ldr      r0, [r0]                 ; 02266A94 000090e5
	cmp      r0, #0                   ; 02266A98 000050e3
	ldrne    r1, [r0, #4]             ; 02266A9C 04109015
	cmpne    r1, #0                   ; 02266AA0 00005113
	popeq    {r3, pc}                 ; 02266AA4 0880bd08
	ldr      r0, [pc, #0xc]           ; 02266AA8 0c009fe5
	ldr      r0, [r0]                 ; 02266AAC 000090e5
	blx      r1                       ; 02266AB0 31ff2fe1
	pop      {r3, pc}                 ; 02266AB4 0880bde8
	.word    0x02275710          ; 02266AB8
	.word    0x022782AC          ; 02266ABC


Sub_02266AC0::
; General logic (not yet identified)
; arm at 0x02266AC0, 0x34 bytes
; calls: Sub_022671B4, Sub_02267158
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02266AC0 10402de9
	ldr      r4, [pc, #0x20]          ; 02266AC4 20409fe5
	ldr      r0, [r4]                 ; 02266AC8 000094e5
	bl       Sub_022671B4             ; 02266ACC b80100eb
	ldr      r0, [r4]                 ; 02266AD0 000094e5
	bl       Sub_02267158             ; 02266AD4 9f0100eb
	mov      r1, #0                   ; 02266AD8 0010a0e3
	; ptr 0x02275710
	ldr      r0, [pc, #0xc]           ; 02266ADC 0c009fe5
	str      r1, [r4]                 ; 02266AE0 001084e5
	str      r1, [r0]                 ; 02266AE4 001080e5
	pop      {r4, pc}                 ; 02266AE8 1080bde8
	.word    0x022782AC          ; 02266AEC
	.word    0x02275710          ; 02266AF0


NetSub_02266AF4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02266AF4, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02266AF4 00c09fe5
	bx       ip                       ; 02266AF8 1cff2fe1
	; func pointer -> Sub_02268BDC
	.word    0x02268BDC          ; 02266AFC


Sub_02266B00::
; General logic (not yet identified)
; arm at 0x02266B00, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02266B00 0f002de9


Sub_02266B04::
; Leaf function (calls nothing)
; arm at 0x02266B04, 0x38 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02266B04 18402de9
	sub      sp, sp, #4               ; 02266B08 04d04de2
	mov      r4, #0                   ; 02266B0C 0040a0e3
	add      r1, sp, #0x14            ; 02266B10 14108de2
	mov      r3, r4                   ; 02266B14 0430a0e1
	str      r4, [sp]                 ; 02266B18 00408de5
	bl       Sub_0201BFF4             ; 02266B1C 34d5f6eb
	cmp      r0, #0                   ; 02266B20 000050e3
	subne    r0, r4, #1               ; 02266B24 01004412
	ldreq    r0, [sp, #0x14]          ; 02266B28 14009d05
	add      sp, sp, #4               ; 02266B2C 04d08de2
	pop      {r3, r4, lr}             ; 02266B30 1840bde8
	add      sp, sp, #0x10            ; 02266B34 10d08de2
	bx       lr                       ; 02266B38 1eff2fe1


Sub_02266B3C::
; General logic (not yet identified)
; arm at 0x02266B3C, 0xE0 bytes
; calls: Sub_022671B4, Sub_02267174, Thunk_02267650, Thunk_02268C08
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 02266B3C 10402de9
	ldr      r4, [pc, #0xcc]          ; 02266B40 cc409fe5
	mov      ip, #0                   ; 02266B44 00c0a0e3
	ldr      lr, [r4]                 ; 02266B48 00e094e5
	; ptr 0x02275710
	ldr      r3, [pc, #0xc4]          ; 02266B4C c4309fe5
	str      r2, [lr, #4]             ; 02266B50 04208ee5
	ldr      r2, [r4]                 ; 02266B54 002094e5
	cmp      r0, #0                   ; 02266B58 000050e3
	str      ip, [r2, #8]             ; 02266B5C 08c082e5
	ldr      r2, [r4]                 ; 02266B60 002094e5
	str      ip, [r2, #0x20]          ; 02266B64 20c082e5
	str      ip, [r3]                 ; 02266B68 00c083e5
	bne      .loc_02266B80            ; 02266B6C 0300001a
	ldr      r0, [r4]                 ; 02266B70 000094e5
	bl       Sub_022671B4             ; 02266B74 8e0100eb
	mov      r0, #1                   ; 02266B78 0100a0e3
	pop      {r4, pc}                 ; 02266B7C 1080bde8
.loc_02266B80:
	cmp      r0, #2                   ; 02266B80 020050e3
	ldreq    r3, [r4]                 ; 02266B84 00309405
	ldr      r4, [pc, #0x84]          ; 02266B88 84409fe5
	ldreq    r2, [r3]                 ; 02266B8C 00209305
	orreq    r2, r2, #2               ; 02266B90 02208203
	streq    r2, [r3]                 ; 02266B94 00208305
	cmp      r0, #1                   ; 02266B98 010050e3
	ldreq    r0, [pc, #0x70]          ; 02266B9C 70009f05
	ldreq    r2, [r0]                 ; 02266BA0 00209005
	ldreq    r0, [r2]                 ; 02266BA4 00009205
	orreq    r0, r0, #4               ; 02266BA8 04008003
	streq    r0, [r2]                 ; 02266BAC 00008205
	ldr      r0, [r4]                 ; 02266BB0 000094e5
	bl       Sub_02267174             ; 02266BB4 6e0100eb
	ldr      r0, [r4]                 ; 02266BB8 000094e5
	ldr      r0, [r0]                 ; 02266BBC 000090e5
	tst      r0, #4                   ; 02266BC0 040010e3
	beq      .loc_02266BE0            ; 02266BC4 0500000a
	bl       Thunk_02267650           ; 02266BC8 a00200eb
	; ptr 0x02275710
	ldr      r1, [pc, #0x44]          ; 02266BCC 44109fe5
	ldr      r2, [r4]                 ; 02266BD0 002094e5
	str      r0, [r1]                 ; 02266BD4 000081e5
	mov      r0, #0                   ; 02266BD8 0000a0e3
	str      r0, [r2, #0x20]          ; 02266BDC 200082e5
.loc_02266BE0:
	ldr      r4, [pc, #0x2c]          ; 02266BE0 2c409fe5
	ldr      r0, [r4]                 ; 02266BE4 000094e5
	ldr      r0, [r0]                 ; 02266BE8 000090e5
	tst      r0, #2                   ; 02266BEC 020010e3
	beq      .loc_02266C0C            ; 02266BF0 0500000a
	bl       Thunk_02268C08           ; 02266BF4 030800eb
	; ptr 0x02275710
	ldr      r1, [pc, #0x18]          ; 02266BF8 18109fe5
	ldr      r2, [r4]                 ; 02266BFC 002094e5
	str      r0, [r1]                 ; 02266C00 000081e5
	mov      r0, #0                   ; 02266C04 0000a0e3
	str      r0, [r2, #0x20]          ; 02266C08 200082e5
.loc_02266C0C:
	mov      r0, #1                   ; 02266C0C 0100a0e3
	pop      {r4, pc}                 ; 02266C10 1080bde8
	.word    0x022782AC          ; 02266C14
	.word    0x02275710          ; 02266C18


NetSub_02266C1C::
; Leaf function (calls nothing)
; arm at 0x02266C1C, 0x40 bytes
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 02266C1C 08402de9
	; ptr 0x02275710
	ldr      r2, [pc, #0x2c]          ; 02266C20 2c209fe5
	ldr      r3, [r2]                 ; 02266C24 003092e5
	mov      r2, r1                   ; 02266C28 0120a0e1
	cmp      r3, #0                   ; 02266C2C 000053e3
	ldrne    ip, [r3, #0xc]           ; 02266C30 0cc09315
	cmpne    ip, #0                   ; 02266C34 00005c13
	moveq    r0, #0                   ; 02266C38 0000a003
	popeq    {r3, pc}                 ; 02266C3C 0880bd08
	ldr      r3, [pc, #0x10]          ; 02266C40 10309fe5
	mov      r1, r0                   ; 02266C44 0010a0e1
	ldr      r0, [r3]                 ; 02266C48 000093e5
	blx      ip                       ; 02266C4C 3cff2fe1
	pop      {r3, pc}                 ; 02266C50 0880bde8
	.word    0x02275710          ; 02266C54
	.word    0x022782AC          ; 02266C58


NetSub_02266C5C::
; Leaf function (calls nothing)
; arm at 0x02266C5C, 0x14 bytes
; called from 7 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02266C5C 08009fe5
	ldr      r0, [r0]                 ; 02266C60 000090e5
	ldr      r0, [r0, #0x20]          ; 02266C64 200090e5
	bx       lr                       ; 02266C68 1eff2fe1
	.word    0x022782AC          ; 02266C6C


Sub_02266C70::
; Leaf function (calls nothing)
; arm at 0x02266C70, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02266C70 08402de9
	; ptr 0x02275710
	ldr      r0, [pc, #0x24]          ; 02266C74 24009fe5
	ldr      r0, [r0]                 ; 02266C78 000090e5
	cmp      r0, #0                   ; 02266C7C 000050e3
	ldrne    r1, [r0, #0x10]          ; 02266C80 10109015
	cmpne    r1, #0                   ; 02266C84 00005113
	mvneq    r0, #0                   ; 02266C88 0000e003
	popeq    {r3, pc}                 ; 02266C8C 0880bd08
	ldr      r0, [pc, #0xc]           ; 02266C90 0c009fe5
	ldr      r0, [r0]                 ; 02266C94 000090e5
	blx      r1                       ; 02266C98 31ff2fe1
	pop      {r3, pc}                 ; 02266C9C 0880bde8
	.word    0x02275710          ; 02266CA0
	.word    0x022782AC          ; 02266CA4


NetSub_02266CA8::
; Leaf function (calls nothing)
; arm at 0x02266CA8, 0x40 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02266CA8 08402de9
	; ptr 0x02275710
	ldr      r2, [pc, #0x2c]          ; 02266CAC 2c209fe5
	mov      r1, r0                   ; 02266CB0 0010a0e1
	ldr      r0, [r2]                 ; 02266CB4 000092e5
	cmp      r0, #0                   ; 02266CB8 000050e3
	ldrne    r2, [r0, #0x14]          ; 02266CBC 14209015
	cmpne    r2, #0                   ; 02266CC0 00005213
	moveq    r0, #0                   ; 02266CC4 0000a003
	popeq    {r3, pc}                 ; 02266CC8 0880bd08
	ldr      r0, [pc, #0x10]          ; 02266CCC 10009fe5
	ldr      r0, [r0]                 ; 02266CD0 000090e5
	blx      r2                       ; 02266CD4 32ff2fe1
	mov      r0, #1                   ; 02266CD8 0100a0e3
	pop      {r3, pc}                 ; 02266CDC 0880bde8
	.word    0x02275710          ; 02266CE0
	.word    0x022782AC          ; 02266CE4


NetSub_02266CE8::
; Leaf function (calls nothing)
; arm at 0x02266CE8, 0x4C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02266CE8 38402de9
	ldr      r4, [pc, #0x3c]          ; 02266CEC 3c409fe5
	mov      r5, r0                   ; 02266CF0 0050a0e1
	ldr      r0, [r4]                 ; 02266CF4 000094e5
	cmp      r0, #0                   ; 02266CF8 000050e3
	moveq    r0, #0                   ; 02266CFC 0000a003
	popeq    {r3, r4, r5, pc}         ; 02266D00 3880bd08
	add      r0, r0, #0x34            ; 02266D04 340080e2
	mov      r1, #0                   ; 02266D08 0010a0e3
	mov      r2, #0x10                ; 02266D0C 1020a0e3
	bl       MiCpuFill8               ; 02266D10 9c84f6eb
	ldr      r0, [r4]                 ; 02266D14 000094e5
	mov      r1, r5                   ; 02266D18 0510a0e1
	add      r0, r0, #0x34            ; 02266D1C 340080e2
	mov      r2, #0xe                 ; 02266D20 0e20a0e3
	bl       Sub_0201AC70             ; 02266D24 d1cff6eb
	mov      r0, #1                   ; 02266D28 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02266D2C 3880bde8
	.word    0x022782AC          ; 02266D30


NetSub_02266D34::
; Leaf function (calls nothing)
; arm at 0x02266D34, 0x38 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02266D34 08402de9
	; ptr 0x02275710
	ldr      r0, [pc, #0x24]          ; 02266D38 24009fe5
	ldr      r0, [r0]                 ; 02266D3C 000090e5
	cmp      r0, #0                   ; 02266D40 000050e3
	ldrne    r1, [r0, #0x18]          ; 02266D44 18109015
	cmpne    r1, #0                   ; 02266D48 00005113
	moveq    r0, #0                   ; 02266D4C 0000a003
	popeq    {r3, pc}                 ; 02266D50 0880bd08
	ldr      r0, [pc, #0xc]           ; 02266D54 0c009fe5
	ldr      r0, [r0]                 ; 02266D58 000090e5
	blx      r1                       ; 02266D5C 31ff2fe1
	pop      {r3, pc}                 ; 02266D60 0880bde8
	.word    0x02275710          ; 02266D64
	.word    0x022782AC          ; 02266D68


NetSub_02266D6C::
; Leaf function (calls nothing)
; arm at 0x02266D6C, 0x40 bytes
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02266D6C 08402de9
	; ptr 0x02275710
	ldr      r2, [pc, #0x2c]          ; 02266D70 2c209fe5
	ldr      r3, [r2]                 ; 02266D74 003092e5
	mov      r2, r1                   ; 02266D78 0120a0e1
	cmp      r3, #0                   ; 02266D7C 000053e3
	ldrne    ip, [r3, #0x1c]          ; 02266D80 1cc09315
	cmpne    ip, #0                   ; 02266D84 00005c13
	moveq    r0, #0                   ; 02266D88 0000a003
	popeq    {r3, pc}                 ; 02266D8C 0880bd08
	ldr      r3, [pc, #0x10]          ; 02266D90 10309fe5
	mov      r1, r0                   ; 02266D94 0010a0e1
	ldr      r0, [r3]                 ; 02266D98 000093e5
	blx      ip                       ; 02266D9C 3cff2fe1
	pop      {r3, pc}                 ; 02266DA0 0880bde8
	.word    0x02275710          ; 02266DA4
	.word    0x022782AC          ; 02266DA8


NetSub_02266DAC::
; Leaf function (calls nothing)
; arm at 0x02266DAC, 0x3C bytes
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 02266DAC 08402de9
	; ptr 0x02275710
	ldr      r2, [pc, #0x28]          ; 02266DB0 28209fe5
	mov      r1, r0                   ; 02266DB4 0010a0e1
	ldr      r0, [r2]                 ; 02266DB8 000092e5
	cmp      r0, #0                   ; 02266DBC 000050e3
	ldrne    r2, [r0, #8]             ; 02266DC0 08209015
	cmpne    r2, #0                   ; 02266DC4 00005213
	moveq    r0, #0                   ; 02266DC8 0000a003
	popeq    {r3, pc}                 ; 02266DCC 0880bd08
	ldr      r0, [pc, #0xc]           ; 02266DD0 0c009fe5
	ldr      r0, [r0]                 ; 02266DD4 000090e5
	blx      r2                       ; 02266DD8 32ff2fe1
	pop      {r3, pc}                 ; 02266DDC 0880bde8
	.word    0x02275710          ; 02266DE0
	.word    0x022782AC          ; 02266DE4


Sub_02266DE8::
; Leaf function (calls nothing)
; arm at 0x02266DE8, 0x2C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02266DE8 20009fe5
	ldr      r0, [r0]                 ; 02266DEC 000090e5
	cmp      r0, #0                   ; 02266DF0 000050e3
	moveq    r0, #0                   ; 02266DF4 0000a003
	bxeq     lr                       ; 02266DF8 1eff2f01
	ldr      r0, [r0]                 ; 02266DFC 000090e5
	tst      r0, #2                   ; 02266E00 020010e3
	movne    r0, #1                   ; 02266E04 0100a013
	moveq    r0, #0                   ; 02266E08 0000a003
	bx       lr                       ; 02266E0C 1eff2fe1
	.word    0x022782AC          ; 02266E10


Sub_02266E14::
; Leaf function (calls nothing)
; arm at 0x02266E14, 0x2C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02266E14 20009fe5
	ldr      r0, [r0]                 ; 02266E18 000090e5
	cmp      r0, #0                   ; 02266E1C 000050e3
	moveq    r0, #0                   ; 02266E20 0000a003
	bxeq     lr                       ; 02266E24 1eff2f01
	ldr      r0, [r0]                 ; 02266E28 000090e5
	tst      r0, #4                   ; 02266E2C 040010e3
	movne    r0, #1                   ; 02266E30 0100a013
	moveq    r0, #0                   ; 02266E34 0000a003
	bx       lr                       ; 02266E38 1eff2fe1
	.word    0x022782AC          ; 02266E3C


Sub_02266E40::
; Leaf function (calls nothing)
; arm at 0x02266E40, 0x2C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02266E40 20009fe5
	ldr      r0, [r0]                 ; 02266E44 000090e5
	cmp      r0, #0                   ; 02266E48 000050e3
	moveq    r0, #0                   ; 02266E4C 0000a003
	bxeq     lr                       ; 02266E50 1eff2f01
	ldr      r0, [r0]                 ; 02266E54 000090e5
	tst      r0, #8                   ; 02266E58 080010e3
	movne    r0, #1                   ; 02266E5C 0100a013
	moveq    r0, #0                   ; 02266E60 0000a003
	bx       lr                       ; 02266E64 1eff2fe1
	.word    0x022782AC          ; 02266E68


NetSub_02266E6C::
; Leaf function (calls nothing)
; arm at 0x02266E6C, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02266E6C 20009fe5
	ldr      r0, [r0]                 ; 02266E70 000090e5
	cmp      r0, #0                   ; 02266E74 000050e3
	moveq    r0, #0                   ; 02266E78 0000a003
	bxeq     lr                       ; 02266E7C 1eff2f01
	ldr      r0, [r0]                 ; 02266E80 000090e5
	tst      r0, #0x20                ; 02266E84 200010e3
	movne    r0, #1                   ; 02266E88 0100a013
	moveq    r0, #0                   ; 02266E8C 0000a003
	bx       lr                       ; 02266E90 1eff2fe1
	.word    0x022782AC          ; 02266E94


NetSub_02266E98::
; Leaf function (calls nothing)
; arm at 0x02266E98, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02266E98 20009fe5
	ldr      r0, [r0]                 ; 02266E9C 000090e5
	cmp      r0, #0                   ; 02266EA0 000050e3
	moveq    r0, #0                   ; 02266EA4 0000a003
	bxeq     lr                       ; 02266EA8 1eff2f01
	ldr      r0, [r0]                 ; 02266EAC 000090e5
	tst      r0, #0x40                ; 02266EB0 400010e3
	movne    r0, #1                   ; 02266EB4 0100a013
	moveq    r0, #0                   ; 02266EB8 0000a003
	bx       lr                       ; 02266EBC 1eff2fe1
	.word    0x022782AC          ; 02266EC0


Sub_02266EC4::
; Leaf function (calls nothing)
; arm at 0x02266EC4, 0x48 bytes
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 02266EC4 08402de9
	; ptr 0x02275710
	ldr      r3, [pc, #0x34]          ; 02266EC8 34309fe5
	mov      lr, r1                   ; 02266ECC 01e0a0e1
	ldr      ip, [r3]                 ; 02266ED0 00c093e5
	mov      r3, r2                   ; 02266ED4 0230a0e1
	cmp      ip, #0                   ; 02266ED8 00005ce3
	ldrne    ip, [ip, #0x24]          ; 02266EDC 24c09c15
	cmpne    ip, #0                   ; 02266EE0 00005c13
	mvneq    r0, #0                   ; 02266EE4 0000e003
	popeq    {r3, pc}                 ; 02266EE8 0880bd08
	ldr      r2, [pc, #0x14]          ; 02266EEC 14209fe5
	mov      r1, r0                   ; 02266EF0 0010a0e1
	ldr      r0, [r2]                 ; 02266EF4 000092e5
	mov      r2, lr                   ; 02266EF8 0e20a0e1
	blx      ip                       ; 02266EFC 3cff2fe1
	pop      {r3, pc}                 ; 02266F00 0880bde8
	.word    0x02275710          ; 02266F04
	.word    0x022782AC          ; 02266F08


Sub_02266F0C::
; Leaf function (calls nothing)
; arm at 0x02266F0C, 0x38 bytes
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 02266F0C 08402de9
	; ptr 0x02275710
	ldr      r0, [pc, #0x24]          ; 02266F10 24009fe5
	ldr      r0, [r0]                 ; 02266F14 000090e5
	cmp      r0, #0                   ; 02266F18 000050e3
	ldrne    r1, [r0, #0x28]          ; 02266F1C 28109015
	cmpne    r1, #0                   ; 02266F20 00005113
	moveq    r0, #1                   ; 02266F24 0100a003
	popeq    {r3, pc}                 ; 02266F28 0880bd08
	ldr      r0, [pc, #0xc]           ; 02266F2C 0c009fe5
	ldr      r0, [r0]                 ; 02266F30 000090e5
	blx      r1                       ; 02266F34 31ff2fe1
	pop      {r3, pc}                 ; 02266F38 0880bde8
	.word    0x02275710          ; 02266F3C
	.word    0x022782AC          ; 02266F40


Sub_02266F44::
; Leaf function (calls nothing)
; arm at 0x02266F44, 0x3C bytes
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 02266F44 08402de9
	; ptr 0x02275710
	ldr      r2, [pc, #0x28]          ; 02266F48 28209fe5
	mov      r1, r0                   ; 02266F4C 0010a0e1
	ldr      r0, [r2]                 ; 02266F50 000092e5
	cmp      r0, #0                   ; 02266F54 000050e3
	ldrne    r2, [r0, #0x2c]          ; 02266F58 2c209015
	cmpne    r2, #0                   ; 02266F5C 00005213
	moveq    r0, #0                   ; 02266F60 0000a003
	popeq    {r3, pc}                 ; 02266F64 0880bd08
	ldr      r0, [pc, #0xc]           ; 02266F68 0c009fe5
	ldr      r0, [r0]                 ; 02266F6C 000090e5
	blx      r2                       ; 02266F70 32ff2fe1
	pop      {r3, pc}                 ; 02266F74 0880bde8
	.word    0x02275710          ; 02266F78
	.word    0x022782AC          ; 02266F7C


Sub_02266F80::
; Leaf function (calls nothing)
; arm at 0x02266F80, 0x28 bytes
; called from 5 known site(s)
	.arm
	ldr      r2, [pc, #0x1c]          ; 02266F80 1c209fe5
	ldr      r3, [r2]                 ; 02266F84 003092e5
	cmp      r3, #0                   ; 02266F88 000053e3
	moveq    r0, #0                   ; 02266F8C 0000a003
	strne    r0, [r3, #0x14]          ; 02266F90 14008315
	ldrne    r2, [r2]                 ; 02266F94 00209215
	movne    r0, #1                   ; 02266F98 0100a013
	strne    r1, [r2, #0x18]          ; 02266F9C 18108215
	bx       lr                       ; 02266FA0 1eff2fe1
	.word    0x022782AC          ; 02266FA4


Sub_02266FA8::
; Leaf function (calls nothing)
; arm at 0x02266FA8, 0x1C bytes
; called from 21 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02266FA8 10009fe5
	ldr      r0, [r0]                 ; 02266FAC 000090e5
	cmp      r0, #0                   ; 02266FB0 000050e3
	moveq    r0, #0                   ; 02266FB4 0000a003
	ldrne    r0, [r0, #0x24]          ; 02266FB8 24009015
	bx       lr                       ; 02266FBC 1eff2fe1
	.word    0x022782AC          ; 02266FC0


NetSub_02266FC4::
; Leaf function (calls nothing)
; arm at 0x02266FC4, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02266FC4 10009fe5
	ldr      r0, [r0]                 ; 02266FC8 000090e5
	cmp      r0, #0                   ; 02266FCC 000050e3
	moveq    r0, #0                   ; 02266FD0 0000a003
	ldrne    r0, [r0, #0x44]          ; 02266FD4 44009015
	bx       lr                       ; 02266FD8 1eff2fe1
	.word    0x022782AC          ; 02266FDC


Sub_02266FE0::
; Leaf function (calls nothing)
; arm at 0x02266FE0, 0x1C bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02266FE0 10009fe5
	ldr      r0, [r0]                 ; 02266FE4 000090e5
	cmp      r0, #0                   ; 02266FE8 000050e3
	mvneq    r0, #0                   ; 02266FEC 0000e003
	ldrne    r0, [r0, #0x28]          ; 02266FF0 28009015
	bx       lr                       ; 02266FF4 1eff2fe1
	.word    0x022782AC          ; 02266FF8


Sub_02266FFC::
; Leaf function (calls nothing)
; arm at 0x02266FFC, 0x3C bytes
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 02266FFC 08402de9
	; ptr 0x02275710
	ldr      r2, [pc, #0x28]          ; 02267000 28209fe5
	mov      r1, r0                   ; 02267004 0010a0e1
	ldr      r0, [r2]                 ; 02267008 000092e5
	cmp      r0, #0                   ; 0226700C 000050e3
	ldrne    r2, [r0, #0x30]          ; 02267010 30209015
	cmpne    r2, #0                   ; 02267014 00005213
	moveq    r0, #0                   ; 02267018 0000a003
	popeq    {r3, pc}                 ; 0226701C 0880bd08
	ldr      r0, [pc, #0xc]           ; 02267020 0c009fe5
	ldr      r0, [r0]                 ; 02267024 000090e5
	blx      r2                       ; 02267028 32ff2fe1
	pop      {r3, pc}                 ; 0226702C 0880bde8
	.word    0x02275710          ; 02267030
	.word    0x022782AC          ; 02267034


Sub_02267038::
; Leaf function (calls nothing)
; arm at 0x02267038, 0x1C bytes
; called from 7 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02267038 10009fe5
	ldr      r0, [r0]                 ; 0226703C 000090e5
	cmp      r0, #0                   ; 02267040 000050e3
	mvneq    r0, #0                   ; 02267044 0000e003
	ldrne    r0, [r0, #0x2c]          ; 02267048 2c009015
	bx       lr                       ; 0226704C 1eff2fe1
	.word    0x022782AC          ; 02267050


Sub_02267054::
; Leaf function (calls nothing)
; arm at 0x02267054, 0x1C bytes
; called from 7 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02267054 10009fe5
	ldr      r1, [r0]                 ; 02267058 001090e5
	cmp      r1, #0                   ; 0226705C 000051e3
	mvnne    r0, #0                   ; 02267060 0000e013
	strne    r0, [r1, #0x2c]          ; 02267064 2c008115
	bx       lr                       ; 02267068 1eff2fe1
	.word    0x022782AC          ; 0226706C


Sub_02267070::
; Leaf function (calls nothing)
; arm at 0x02267070, 0x58 bytes
; called from 8 known site(s)
	.arm
	push     {r4, lr}                 ; 02267070 10402de9
	movs     r2, r1                   ; 02267074 0120b0e1
	bne      .loc_022670A0            ; 02267078 0800001a
	ldr      r2, [pc, #0x40]          ; 0226707C 40209fe5
	mov      r1, r0                   ; 02267080 0010a0e1
	ldr      r0, [r2]                 ; 02267084 000092e5
	mov      r2, #4                   ; 02267088 0420a0e3
	bl       HeapAlloc                ; 0226708C 8e05f7eb
	movs     r4, r0                   ; 02267090 0040b0e1
	beq      .loc_022670BC            ; 02267094 0800000a
	bl       AllocCountInc            ; 02267098 1e4cf8eb
	b        .loc_022670BC            ; 0226709C 060000ea
.loc_022670A0:
	ldr      r3, [pc, #0x1c]          ; 022670A0 1c309fe5
	mov      r1, r0                   ; 022670A4 0010a0e1
	ldr      r0, [r3]                 ; 022670A8 000093e5
	bl       HeapAlloc                ; 022670AC 8605f7eb
	movs     r4, r0                   ; 022670B0 0040b0e1
	beq      .loc_022670BC            ; 022670B4 0000000a
	bl       AllocCountInc            ; 022670B8 164cf8eb
.loc_022670BC:
	mov      r0, r4                   ; 022670BC 0400a0e1
	pop      {r4, pc}                 ; 022670C0 1080bde8
	.word    0x02173614          ; 022670C4


Sub_022670C8::
; Leaf function (calls nothing)
; arm at 0x022670C8, 0x28 bytes
; called from 8 known site(s)
	.arm
	push     {r4, lr}                 ; 022670C8 10402de9
	movs     r4, r0                   ; 022670CC 0040b0e1
	beq      .loc_022670D8            ; 022670D0 0000000a
	bl       AllocCountDec            ; 022670D4 154cf8eb
.loc_022670D8:
	ldr      r0, [pc, #0xc]           ; 022670D8 0c009fe5
	mov      r1, r4                   ; 022670DC 0410a0e1
	ldr      r0, [r0]                 ; 022670E0 000090e5
	bl       HeapFree                 ; 022670E4 8405f7eb
	pop      {r4, pc}                 ; 022670E8 1080bde8
	.word    0x02173614          ; 022670EC


Sub_022670F0::
; General logic (not yet identified)
; arm at 0x022670F0, 0x68 bytes
; calls: Sub_02267070
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022670F0 70402de9
	mov      r6, #0x48                ; 022670F4 4860a0e3
	mov      r0, r6                   ; 022670F8 0600a0e1
	mov      r1, #4                   ; 022670FC 0410a0e3
	bl       Sub_02267070             ; 02267100 daffffeb
	mov      r4, #0                   ; 02267104 0040a0e3
	mov      r5, r0                   ; 02267108 0050a0e1
	mov      r1, r4                   ; 0226710C 0410a0e1
	mov      r2, r6                   ; 02267110 0620a0e1
	bl       MiCpuFill8               ; 02267114 9b83f6eb
	str      r4, [r5]                 ; 02267118 004085e5
	sub      r0, r4, #1               ; 0226711C 010044e2
	stmib    r5, {r0, r4}             ; 02267120 110085e9
	str      r4, [r5, #0xc]           ; 02267124 0c4085e5
	str      r4, [r5, #0x10]          ; 02267128 104085e5
	str      r4, [r5, #0x14]          ; 0226712C 144085e5
	str      r4, [r5, #0x18]          ; 02267130 184085e5
	str      r4, [r5, #0x1c]          ; 02267134 1c4085e5
	str      r4, [r5, #0x20]          ; 02267138 204085e5
	str      r4, [r5, #0x24]          ; 0226713C 244085e5
	str      r0, [r5, #0x28]          ; 02267140 280085e5
	str      r0, [r5, #0x2c]          ; 02267144 2c0085e5
	str      r4, [r5, #0x30]          ; 02267148 304085e5
	mov      r0, r5                   ; 0226714C 0500a0e1
	str      r4, [r5, #0x44]          ; 02267150 444085e5
	pop      {r4, r5, r6, pc}         ; 02267154 7080bde8


Sub_02267158::
; General logic (not yet identified)
; arm at 0x02267158, 0x1C bytes
; calls: Sub_022671B4, Sub_022670C8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02267158 10402de9
	mov      r4, r0                   ; 0226715C 0040a0e1
	bl       Sub_022671B4             ; 02267160 130000eb
	mov      r0, r4                   ; 02267164 0400a0e1
	bl       Sub_022670C8             ; 02267168 d6ffffeb
	mov      r0, #1                   ; 0226716C 0100a0e3
	pop      {r4, pc}                 ; 02267170 1080bde8


Sub_02267174::
; General logic (not yet identified)
; arm at 0x02267174, 0x40 bytes
; calls: Sub_022671B4, Sub_02267070
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02267174 38402de9
	movs     r5, r0                   ; 02267178 0050b0e1
	mov      r4, r1                   ; 0226717C 0140a0e1
	moveq    r0, #0                   ; 02267180 0000a003
	popeq    {r3, r4, r5, pc}         ; 02267184 3880bd08
	ldr      r1, [r5, #0xc]           ; 02267188 0c1095e5
	cmp      r1, #0                   ; 0226718C 000051e3
	beq      .loc_02267198            ; 02267190 0000000a
	bl       Sub_022671B4             ; 02267194 060000eb
.loc_02267198:
	mov      r0, r4                   ; 02267198 0400a0e1
	mov      r1, #0x20                ; 0226719C 2010a0e3
	bl       Sub_02267070             ; 022671A0 b2ffffeb
	str      r0, [r5, #0xc]           ; 022671A4 0c0085e5
	str      r4, [r5, #0x10]          ; 022671A8 104085e5
	mov      r0, #1                   ; 022671AC 0100a0e3
	pop      {r3, r4, r5, pc}         ; 022671B0 3880bde8


Sub_022671B4::
; General logic (not yet identified)
; arm at 0x022671B4, 0x38 bytes
; calls: Sub_022670C8
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 022671B4 10402de9
	movs     r4, r0                   ; 022671B8 0040b0e1
	moveq    r0, #0                   ; 022671BC 0000a003
	popeq    {r4, pc}                 ; 022671C0 1080bd08
	ldr      r0, [r4, #0xc]           ; 022671C4 0c0094e5
	cmp      r0, #0                   ; 022671C8 000050e3
	moveq    r0, #0                   ; 022671CC 0000a003
	popeq    {r4, pc}                 ; 022671D0 1080bd08
	bl       Sub_022670C8             ; 022671D4 bbffffeb
	mov      r0, #0                   ; 022671D8 0000a0e3
	str      r0, [r4, #0xc]           ; 022671DC 0c0084e5
	str      r0, [r4, #0x10]          ; 022671E0 100084e5
	mov      r0, #1                   ; 022671E4 0100a0e3
	pop      {r4, pc}                 ; 022671E8 1080bde8


Sub_022671EC::
; Leaf function (calls nothing)
; arm at 0x022671EC, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [r0, #0x1c]          ; 022671EC 1c1090e5
	cmn      r1, #1                   ; 022671F0 010071e3
	moveq    r2, #0                   ; 022671F4 0020a003
	addne    r2, r1, #1               ; 022671F8 01208112
	str      r2, [r0, #0x1c]          ; 022671FC 1c2080e5
	mov      r0, r1                   ; 02267200 0100a0e1
	bx       lr                       ; 02267204 1eff2fe1


Thunk_02267208::
; Thunk/veneer: forwards control to another routine
; arm at 0x02267208, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 02267208 1eff2fe1


Sub_0226720C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0226720C, 0xEC bytes
; calls: Sub_02267070
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0226720C 70402de9
	mov      r4, #0x20                ; 02267210 2040a0e3
	mov      r1, r4                   ; 02267214 0410a0e1
	mov      r0, #0x420               ; 02267218 420ea0e3
	bl       Sub_02267070             ; 0226721C 93ffffeb
	ldr      r6, [pc, #0xcc]          ; 02267220 cc609fe5
	sub      r3, r4, #0x21            ; 02267224 213044e2
	str      r0, [r6, #4]             ; 02267228 040086e5
	strb     r3, [r0, #0x39]          ; 0226722C 3930c0e5
	ldr      r0, [r6, #4]             ; 02267230 040096e5
	mov      r5, #0                   ; 02267234 0050a0e3
	strb     r3, [r0, #0x3a]          ; 02267238 3a30c0e5
	ldr      r0, [r6, #4]             ; 0226723C 040096e5
	mov      r1, r4                   ; 02267240 0410a0e1
	strb     r3, [r0, #0x390]         ; 02267244 9033c0e5
	ldr      r2, [r6, #4]             ; 02267248 042096e5
	mov      r0, #0x80                ; 0226724C 8000a0e3
	strb     r5, [r2, #0x410]         ; 02267250 1054c2e5
	ldr      r2, [r6, #4]             ; 02267254 042096e5
	strb     r5, [r2, #0x411]         ; 02267258 1154c2e5
	ldr      r2, [r6, #4]             ; 0226725C 042096e5
	add      r2, r2, #0x400           ; 02267260 012b82e2
	strh     r3, [r2, #0x12]          ; 02267264 b231c2e1
	ldr      r2, [r6, #4]             ; 02267268 042096e5
	str      r5, [r2, #0x418]         ; 0226726C 185482e5
	ldr      r2, [r6, #4]             ; 02267270 042096e5
	str      r5, [r2, #0x41c]         ; 02267274 1c5482e5
	bl       Sub_02267070             ; 02267278 7cffffeb
	ldr      r2, [r6, #4]             ; 0226727C 042096e5
	mov      r1, r4                   ; 02267280 0410a0e1
	str      r0, [r2, #0x394]         ; 02267284 940382e5
	ldr      r3, [r6, #4]             ; 02267288 043096e5
	mov      r0, #0xa00               ; 0226728C 0a0ca0e3
	ldr      r2, [r3, #0x394]         ; 02267290 942393e5
	str      r2, [r3, #0x3a0]         ; 02267294 a02383e5
	bl       Sub_02267070             ; 02267298 74ffffeb
	ldr      r1, [r6, #4]             ; 0226729C 041096e5
	mov      ip, r5                   ; 022672A0 05c0a0e1
	str      r0, [r1, #0x398]         ; 022672A4 980381e5
	mov      r0, #0x28                ; 022672A8 2800a0e3
	b        .loc_022672E8            ; 022672AC 0d0000ea
.loc_022672B0:
	mul      r2, r5, r0               ; 022672B0 950002e0
	mov      lr, ip                   ; 022672B4 0ce0a0e1
	b        .loc_022672DC            ; 022672B8 070000ea
.loc_022672BC:
	ldr      r1, [r6, #4]             ; 022672BC 041096e5
	add      r3, lr, r5, lsl #1       ; 022672C0 85308ee0
	ldr      r4, [r1, #0x398]         ; 022672C4 984391e5
	add      r1, r1, r2               ; 022672C8 021081e0
	add      r1, r1, lr, lsl #2       ; 022672CC 0e1181e0
	add      r3, r4, r3, lsl #7       ; 022672D0 833384e0
	str      r3, [r1, #0x3c0]         ; 022672D4 c03381e5
	add      lr, lr, #1               ; 022672D8 01e08ee2
.loc_022672DC:
	cmp      lr, #0xa                 ; 022672DC 0a005ee3
	blt      .loc_022672BC            ; 022672E0 f5ffffba
	add      r5, r5, #1               ; 022672E4 015085e2
.loc_022672E8:
	cmp      r5, #2                   ; 022672E8 020055e3
	blt      .loc_022672B0            ; 022672EC efffffba
	pop      {r4, r5, r6, pc}         ; 022672F0 7080bde8
	.word    0x022782C0          ; 022672F4


NetSub_022672F8::
; Uses multiply instructions
; Contains a loop
; arm at 0x022672F8, 0x9C bytes
; calls: Sub_022670C8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022672F8 38402de9
	mov      ip, #0                   ; 022672FC 00c0a0e3
	mov      r4, ip                   ; 02267300 0c40a0e1
	mov      r5, ip                   ; 02267304 0c50a0e1
	mov      r0, #0x28                ; 02267308 2800a0e3
	ldr      r1, [pc, #0x7c]          ; 0226730C 7c109fe5
	b        .loc_02267340            ; 02267310 0a0000ea
.loc_02267314:
	mul      r3, ip, r0               ; 02267314 9c0003e0
	mov      lr, r5                   ; 02267318 05e0a0e1
	b        .loc_02267334            ; 0226731C 040000ea
.loc_02267320:
	ldr      r2, [r1, #4]             ; 02267320 042091e5
	add      r2, r2, r3               ; 02267324 032082e0
	add      r2, r2, lr, lsl #2       ; 02267328 0e2182e0
	str      r4, [r2, #0x3c0]         ; 0226732C c04382e5
	add      lr, lr, #1               ; 02267330 01e08ee2
.loc_02267334:
	cmp      lr, #0xa                 ; 02267334 0a005ee3
	blt      .loc_02267320            ; 02267338 f8ffffba
	add      ip, ip, #1               ; 0226733C 01c08ce2
.loc_02267340:
	cmp      ip, #2                   ; 02267340 02005ce3
	blt      .loc_02267314            ; 02267344 f2ffffba
	ldr      r4, [pc, #0x40]          ; 02267348 40409fe5
	ldr      r0, [r4, #4]             ; 0226734C 040094e5
	ldr      r0, [r0, #0x398]         ; 02267350 980390e5
	bl       Sub_022670C8             ; 02267354 5bffffeb
	ldr      r0, [r4, #4]             ; 02267358 040094e5
	mov      r5, #0                   ; 0226735C 0050a0e3
	str      r5, [r0, #0x398]         ; 02267360 985380e5
	ldr      r0, [r4, #4]             ; 02267364 040094e5
	str      r5, [r0, #0x3a0]         ; 02267368 a05380e5
	ldr      r0, [r4, #4]             ; 0226736C 040094e5
	ldr      r0, [r0, #0x394]         ; 02267370 940390e5
	bl       Sub_022670C8             ; 02267374 53ffffeb
	ldr      r0, [r4, #4]             ; 02267378 040094e5
	str      r5, [r0, #0x394]         ; 0226737C 945380e5
	ldr      r0, [r4, #4]             ; 02267380 040094e5
	bl       Sub_022670C8             ; 02267384 4fffffeb
	str      r5, [r4, #4]             ; 02267388 045084e5
	pop      {r3, r4, r5, pc}         ; 0226738C 3880bde8
	.word    0x022782C0          ; 02267390


NetSub_02267394::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02267394, 0x90 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02267394 f0412de9
	movs     r4, r0                   ; 02267398 0040b0e1
	bmi      .loc_022673A8            ; 0226739C 0100004a
	cmp      r4, #4                   ; 022673A0 040054e3
	blt      .loc_022673C4            ; 022673A4 060000ba
.loc_022673A8:
	ldr      r0, [pc, #0x70]          ; 022673A8 70009fe5
	mov      r1, #0                   ; 022673AC 0010a0e3
	ldr      r0, [r0, #4]             ; 022673B0 040090e5
	mov      r2, #0x310               ; 022673B4 312ea0e3
	add      r0, r0, #0x80            ; 022673B8 800080e2
	bl       MiCpuFill8               ; 022673BC f182f6eb
	pop      {r4, r5, r6, r7, r8, pc} ; 022673C0 f081bde8
.loc_022673C4:
	mov      r8, #0xc4                ; 022673C4 c480a0e3
	ldr      r7, [pc, #0x50]          ; 022673C8 50709fe5
	mov      r5, r8                   ; 022673CC 0850a0e1
	mov      r6, r8                   ; 022673D0 0860a0e1
	b        .loc_022673F8            ; 022673D4 070000ea
.loc_022673D8:
	ldr      r0, [r7, #4]             ; 022673D8 040097e5
	add      r1, r4, #1               ; 022673DC 011084e2
	add      r2, r0, #0x80            ; 022673E0 802080e2
	mla      r0, r1, r5, r2           ; 022673E4 912520e0
	mla      r1, r4, r6, r2           ; 022673E8 942621e0
	mov      r2, r8                   ; 022673EC 0820a0e1
	bl       MiCpuCopy8               ; 022673F0 4283f6eb
	add      r4, r4, #1               ; 022673F4 014084e2
.loc_022673F8:
	cmp      r4, #3                   ; 022673F8 030054e3
	blt      .loc_022673D8            ; 022673FC f5ffffba
	ldr      r0, [pc, #0x18]          ; 02267400 18009fe5
	mov      r2, #0xc4                ; 02267404 c420a0e3
	ldr      r0, [r0, #4]             ; 02267408 040090e5
	mov      r1, #0                   ; 0226740C 0010a0e3
	add      r0, r0, #0x80            ; 02267410 800080e2
	mla      r0, r4, r2, r0           ; 02267414 940220e0
	bl       MiCpuFill8               ; 02267418 da82f6eb
	pop      {r4, r5, r6, r7, r8, pc} ; 0226741C f081bde8
	.word    0x022782C0          ; 02267420


Sub_02267424::
; Leaf function (calls nothing)
; arm at 0x02267424, 0x3C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02267424 38402de9
	ldr      r2, [pc, #0x2c]          ; 02267428 2c209fe5
	mov      r5, r0                   ; 0226742C 0050a0e1
	mov      r0, r1                   ; 02267430 0100a0e1
	mov      r1, r5                   ; 02267434 0510a0e1
	ldr      r4, [r2, #4]             ; 02267438 044092e5
	mov      r2, #0xc0                ; 0226743C c020a0e3
	bl       MiCpuCopy8               ; 02267440 2e83f6eb
	mov      r0, #0xf0                ; 02267444 f000a0e3
	strh     r0, [r5, #0xc0]          ; 02267448 b00cc5e1
	ldr      r0, [r4, #0x418]         ; 0226744C 180494e5
	orr      r0, r0, #1               ; 02267450 010080e3
	str      r0, [r4, #0x418]         ; 02267454 180484e5
	pop      {r3, r4, r5, pc}         ; 02267458 3880bde8
	.word    0x022782C0          ; 0226745C


Memcpy_02267460::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02267460, 0x74 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02267460 38402de9
	ldr      r1, [pc, #0x64]          ; 02267464 64109fe5
	mov      ip, #0                   ; 02267468 00c0a0e3
	ldr      r4, [r1, #4]             ; 0226746C 044091e5
	mov      r1, #0xc4                ; 02267470 c410a0e3
	add      r3, r4, #0x80            ; 02267474 803084e2
	b        .loc_022674C0            ; 02267478 100000ea
.loc_0226747C:
	mul      r2, ip, r1               ; 0226747C 9c0102e0
	adds     r5, r3, r2               ; 02267480 025093e0
	beq      .loc_022674BC            ; 02267484 0c00000a
	ldrsh    r2, [r5, #0xc0]          ; 02267488 f02cd5e1
	cmp      r2, #0                   ; 0226748C 000052e3
	bne      .loc_022674BC            ; 02267490 0900001a
	mov      r1, r5                   ; 02267494 0510a0e1
	mov      r2, #0xc0                ; 02267498 c020a0e3
	bl       MiCpuCopy8               ; 0226749C 1783f6eb
	mov      r0, #0xf0                ; 022674A0 f000a0e3
	strh     r0, [r5, #0xc0]          ; 022674A4 b00cc5e1
	ldr      r1, [r4, #0x418]         ; 022674A8 181494e5
	mov      r0, #1                   ; 022674AC 0100a0e3
	orr      r1, r1, #1               ; 022674B0 011081e3
	str      r1, [r4, #0x418]         ; 022674B4 181484e5
	pop      {r3, r4, r5, pc}         ; 022674B8 3880bde8
.loc_022674BC:
	add      ip, ip, #1               ; 022674BC 01c08ce2
.loc_022674C0:
	cmp      ip, #4                   ; 022674C0 04005ce3
	blt      .loc_0226747C            ; 022674C4 ecffffba
	mov      r0, #0                   ; 022674C8 0000a0e3
	pop      {r3, r4, r5, pc}         ; 022674CC 3880bde8
	.word    0x022782C0          ; 022674D0


Sub_022674D4::
; Uses multiply instructions
; Contains a loop
; arm at 0x022674D4, 0x120 bytes
; calls: Sub_02267424, Memcpy_02267460
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022674D4 f84f2de9
	mov      r1, r0                   ; 022674D8 0010a0e1
	ldr      r0, [pc, #0x10c]         ; 022674DC 0c019fe5
	ldrh     r3, [r1, #0x3c]          ; 022674E0 bc33d1e1
	ldr      r4, [r0, #4]             ; 022674E4 044090e5
	mov      r2, #1                   ; 022674E8 0120a0e3
	cmp      r3, #0                   ; 022674EC 000053e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022674F0 f88fbd08
	ldrb     r0, [r1, #0x4a]          ; 022674F4 4a00d1e5
	cmp      r0, #0x60                ; 022674F8 600050e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022674FC f88fbd18
	ldrb     r0, [r1, #0x68]          ; 02267500 6800d1e5
	cmp      r0, #1                   ; 02267504 010050e3
	pophs    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02267508 f88fbd28
	add      r0, r4, #0x400           ; 0226750C 010b84e2
	ldrsh    r3, [r0, #0x12]          ; 02267510 f231d0e1
	ldrsb    r0, [r1, #0x6b]          ; 02267514 db06d1e1
	cmp      r3, r0                   ; 02267518 000053e1
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226751C f88fbd18
	mov      r5, #0                   ; 02267520 0050a0e3
	add      r4, r4, #0x80            ; 02267524 804084e2
	mov      lr, r5                   ; 02267528 05e0a0e1
	mov      fp, #0xc4                ; 0226752C c4b0a0e3
	b        .loc_022675DC            ; 02267530 290000ea
.loc_02267534:
	mla      r0, r5, fp, r4           ; 02267534 954b20e0
	ldrb     r8, [r0, #4]             ; 02267538 0480d0e5
	ldrb     r3, [r1, #4]             ; 0226753C 0430d1e5
	mov      sl, lr                   ; 02267540 0ea0a0e1
	mov      r6, lr                   ; 02267544 0e60a0e1
	cmp      r8, r3                   ; 02267548 030058e1
	ldrbeq   ip, [r0, #5]             ; 0226754C 05c0d005
	ldrbeq   r3, [r1, #5]             ; 02267550 0530d105
	mov      r7, lr                   ; 02267554 0e70a0e1
	mov      r8, lr                   ; 02267558 0e80a0e1
	cmpeq    ip, r3                   ; 0226755C 03005c01
	moveq    sl, r2                   ; 02267560 02a0a001
	mov      sb, lr                   ; 02267564 0e90a0e1
	cmp      sl, #0                   ; 02267568 00005ae3
	beq      .loc_02267580            ; 0226756C 0300000a
	ldrb     sl, [r0, #6]             ; 02267570 06a0d0e5
	ldrb     r3, [r1, #6]             ; 02267574 0630d1e5
	cmp      sl, r3                   ; 02267578 03005ae1
	moveq    sb, r2                   ; 0226757C 0290a001
.loc_02267580:
	cmp      sb, #0                   ; 02267580 000059e3
	beq      .loc_02267598            ; 02267584 0300000a
	ldrb     sb, [r0, #7]             ; 02267588 0790d0e5
	ldrb     r3, [r1, #7]             ; 0226758C 0730d1e5
	cmp      sb, r3                   ; 02267590 030059e1
	moveq    r8, r2                   ; 02267594 0280a001
.loc_02267598:
	cmp      r8, #0                   ; 02267598 000058e3
	beq      .loc_022675B0            ; 0226759C 0300000a
	ldrb     r8, [r0, #8]             ; 022675A0 0880d0e5
	ldrb     r3, [r1, #8]             ; 022675A4 0830d1e5
	cmp      r8, r3                   ; 022675A8 030058e1
	moveq    r7, r2                   ; 022675AC 0270a001
.loc_022675B0:
	cmp      r7, #0                   ; 022675B0 000057e3
	beq      .loc_022675C8            ; 022675B4 0300000a
	ldrb     r7, [r0, #9]             ; 022675B8 0970d0e5
	ldrb     r3, [r1, #9]             ; 022675BC 0930d1e5
	cmp      r7, r3                   ; 022675C0 030057e1
	moveq    r6, r2                   ; 022675C4 0260a001
.loc_022675C8:
	cmp      r6, #0                   ; 022675C8 000056e3
	beq      .loc_022675D8            ; 022675CC 0100000a
	bl       Sub_02267424             ; 022675D0 93ffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022675D4 f88fbde8
.loc_022675D8:
	add      r5, r5, #1               ; 022675D8 015085e2
.loc_022675DC:
	cmp      r5, #4                   ; 022675DC 040055e3
	blt      .loc_02267534            ; 022675E0 d3ffffba
	mov      r0, r1                   ; 022675E4 0100a0e1
	bl       Memcpy_02267460          ; 022675E8 9cffffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022675EC f88fbde8
	.word    0x022782C0          ; 022675F0


Sub_022675F4::
; Leaf function (calls nothing)
; arm at 0x022675F4, 0x5C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022675F4 38402de9
	ldr      r3, [pc, #0x4c]          ; 022675F8 4c309fe5
	cmp      r1, #0                   ; 022675FC 000051e3
	ldr      r5, [r3, #4]             ; 02267600 045093e5
	popeq    {r3, r4, r5, pc}         ; 02267604 3880bd08
	add      r3, r5, r0               ; 02267608 003085e0
	add      lr, r5, #0x410           ; 0226760C 41ee85e2
	add      r3, r3, #0x400           ; 02267610 013b83e2
	ldrsb    ip, [lr, r0]             ; 02267614 d0c09ee1
	ldrsb    r4, [r3, #0x10]          ; 02267618 d041d3e1
	cmp      r0, #0                   ; 0226761C 000050e3
	add      r3, ip, #1               ; 02267620 01308ce2
	strb     r3, [lr, r0]             ; 02267624 0030cee7
	add      r3, r5, r4, lsl #2       ; 02267628 043185e0
	mov      r0, r1                   ; 0226762C 0100a0e1
	bne      .loc_02267640            ; 02267630 0200001a
	ldr      r1, [r3, #0x3c0]         ; 02267634 c01393e5
	bl       MiCpuCopy8               ; 02267638 b082f6eb
	pop      {r3, r4, r5, pc}         ; 0226763C 3880bde8
.loc_02267640:
	ldr      r1, [r3, #0x3e8]         ; 02267640 e81393e5
	bl       MiCpuCopy8               ; 02267644 ad82f6eb
	pop      {r3, r4, r5, pc}         ; 02267648 3880bde8
	.word    0x022782C0          ; 0226764C


Thunk_02267650::
; Thunk/veneer: forwards control to another routine
; arm at 0x02267650, 0xC bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02275714
	ldr      r0, [pc]                 ; 02267650 00009fe5
	bx       lr                       ; 02267654 1eff2fe1
	.word    0x02275714          ; 02267658

