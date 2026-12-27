; format/format_020CE0C4.s  0x020CE0C4-0x020D3048  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_020CE0C4::
; General logic (not yet identified)
; arm at 0x020CE0C4, 0xC8 bytes, class: format
; calls: MsgCopyStringPack1Page5Slot0, MsgWindowOpen
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020CE0C4 f0402de9
	sub      sp, sp, #0x54            ; 020CE0C8 54d04de2
	ldr      r4, [pc, #0xb4]          ; 020CE0CC b4409fe5
	mov      r7, r1                   ; 020CE0D0 0170a0e1
	ldr      r1, [r4, #4]             ; 020CE0D4 041094e5
	mov      r6, r2                   ; 020CE0D8 0260a0e1
	ldr      r1, [r1, #0x1c]          ; 020CE0DC 1c1091e5
	mov      r5, r3                   ; 020CE0E0 0350a0e1
	bl       MsgCopyStringPack1Page5Slot0 ; 020CE0E4 f2f7ffeb
	ldr      r1, [r4, #4]             ; 020CE0E8 041094e5
	mov      r0, r7                   ; 020CE0EC 0700a0e1
	ldr      r1, [r1, #0x1c]          ; 020CE0F0 1c1091e5
	add      r1, r1, #0xf0            ; 020CE0F4 f01081e2
	bl       MsgCopyStringPack1Page5Slot0 ; 020CE0F8 edf7ffeb
	ldr      r1, [r4, #4]             ; 020CE0FC 041094e5
	mov      r0, r6                   ; 020CE100 0600a0e1
	ldr      r1, [r1, #0x1c]          ; 020CE104 1c1091e5
	add      r1, r1, #0x12c           ; 020CE108 4b1f81e2
	bl       MsgCopyStringPack1Page5Slot0 ; 020CE10C e8f7ffeb
	mov      r1, #0                   ; 020CE110 0010a0e3
	sub      r0, r1, #1               ; 020CE114 010041e2
	str      r0, [sp, #0x10]          ; 020CE118 10008de5
	mov      r0, #7                   ; 020CE11C 0700a0e3
	strb     r0, [sp, #0x14]          ; 020CE120 1400cde5
	mov      r0, #8                   ; 020CE124 0800a0e3
	strb     r0, [sp, #0x15]          ; 020CE128 1500cde5
	mov      r0, #9                   ; 020CE12C 0900a0e3
	strb     r0, [sp, #0x16]          ; 020CE130 1600cde5
	ldr      r3, [r4, #4]             ; 020CE134 043094e5
	str      r5, [sp, #0x1c]          ; 020CE138 1c508de5
	str      r1, [sp, #8]             ; 020CE13C 08108de5
	str      r1, [sp, #0xc]           ; 020CE140 0c108de5
	ldr      r1, [r3, #0x1c]          ; 020CE144 1c1093e5
	mov      r0, #1                   ; 020CE148 0100a0e3
	str      r0, [sp, #0x30]          ; 020CE14C 30008de5
	add      r0, r1, #0x1ec           ; 020CE150 7b0f81e2
	str      r0, [sp, #0x2c]          ; 020CE154 2c008de5
	ldr      r1, [r3, #0x1c]          ; 020CE158 1c1093e5
	add      r0, sp, #8               ; 020CE15C 08008de2
	add      r1, r1, #0xf0            ; 020CE160 f01081e2
	str      r1, [sp]                 ; 020CE164 00108de5
	ldr      r1, [r3, #0x1c]          ; 020CE168 1c1093e5
	add      r2, sp, #0               ; 020CE16C 00208de2
	add      r1, r1, #0x12c           ; 020CE170 4b1f81e2
	str      r1, [sp, #4]             ; 020CE174 04108de5
	ldr      r1, [r3, #0x1c]          ; 020CE178 1c1093e5
	bl       MsgWindowOpen            ; 020CE17C 4f2bffeb
	add      sp, sp, #0x54            ; 020CE180 54d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020CE184 f080bde8
	.word    0x0223B2F4          ; 020CE188


Format_020CE18C::
; General logic (not yet identified)
; arm at 0x020CE18C, 0x44 bytes, class: format
; calls: MsgCopyStringPack1Page5Slot0, Sub_0209AB84
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020CE18C 18402de9
	sub      sp, sp, #4               ; 020CE190 04d04de2
	ldr      r4, [pc, #0x30]          ; 020CE194 30409fe5
	ldr      r1, [r4, #4]             ; 020CE198 041094e5
	ldr      r1, [r1, #0x1c]          ; 020CE19C 1c1091e5
	bl       MsgCopyStringPack1Page5Slot0 ; 020CE1A0 c3f7ffeb
	ldr      r1, [r4, #4]             ; 020CE1A4 041094e5
	mov      r0, #0                   ; 020CE1A8 0000a0e3
	ldr      r4, [r1, #0x1c]          ; 020CE1AC 1c4091e5
	mov      r1, r0                   ; 020CE1B0 0010a0e1
	mov      r2, #7                   ; 020CE1B4 0720a0e3
	mov      r3, #8                   ; 020CE1B8 0830a0e3
	str      r4, [sp]                 ; 020CE1BC 00408de5
	bl       Sub_0209AB84             ; 020CE1C0 6f32ffeb
	add      sp, sp, #4               ; 020CE1C4 04d08de2
	pop      {r3, r4, pc}             ; 020CE1C8 1880bde8
	.word    0x0223B2F4          ; 020CE1CC


Sub_020CE1D0::
; Leaf function (calls nothing)
; arm at 0x020CE1D0, 0xAC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020CE1D0 f8402de9
	ldr      r4, [pc, #0x6cc]         ; 020CE1D4 cc469fe5
	mov      r5, #0xdd                ; 020CE1D8 dd50a0e3
	ldr      r0, [r4, #4]             ; 020CE1DC 040094e5
	mov      r7, #0                   ; 020CE1E0 0070a0e3
	ldr      r0, [r0, #0x1c]          ; 020CE1E4 1c0090e5
	mov      r6, #0xd2                ; 020CE1E8 d260a0e3
	add      r0, r0, #0x100           ; 020CE1EC 010c80e2
	ldrsh    r1, [r0, #0xe8]          ; 020CE1F0 f81ed0e1
	cmp      r1, #0xd2                ; 020CE1F4 d20051e3
	bgt      .loc_020CE250            ; 020CE1F8 140000ca
	bge      .loc_020CE478            ; 020CE1FC 9d0000aa
	cmp      r1, #0x64                ; 020CE200 640051e3
	bgt      .loc_020CE234            ; 020CE204 0a0000ca
	bge      .loc_020CE2BC            ; 020CE208 2b0000aa
	cmp      r1, #0x34                ; 020CE20C 340051e3
	popgt    {r3, r4, r5, r6, r7, pc} ; 020CE210 f880bdc8
	cmp      r1, #0x32                ; 020CE214 320051e3
	poplt    {r3, r4, r5, r6, r7, pc} ; 020CE218 f880bdb8
	beq      .loc_020CE340            ; 020CE21C 4700000a
	cmp      r1, #0x33                ; 020CE220 330051e3
	beq      .loc_020CE370            ; 020CE224 5100000a
	cmp      r1, #0x34                ; 020CE228 340051e3
	beq      .loc_020CE3E0            ; 020CE22C 6b00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE230 f880bde8
.loc_020CE234:
	cmp      r1, #0x65                ; 020CE234 650051e3
	bgt      .loc_020CE244            ; 020CE238 010000ca
	beq      .loc_020CE318            ; 020CE23C 3500000a
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE240 f880bde8
.loc_020CE244:
	cmp      r1, #0xc8                ; 020CE244 c80051e3
	beq      .loc_020CE400            ; 020CE248 6c00000a
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE24C f880bde8
.loc_020CE250:
	cmp      r1, #0xe7                ; 020CE250 e70051e3
	bgt      .loc_020CE2A0            ; 020CE254 110000ca
	subs     r0, r1, #0xdc            ; 020CE258 dc0051e2
	addpl    pc, pc, r0, lsl #2       ; 020CE25C 00f18f50
	b        .loc_020CE294            ; 020CE260 0b0000ea
.loc_020CE264:
	b        .loc_020CE670            ; 020CE264 010100ea
.loc_020CE268:
	b        .loc_020CE6A8            ; 020CE268 0e0100ea
.loc_020CE26C:
	b        .loc_020CE6C4            ; 020CE26C 140100ea
.loc_020CE270:
	b        .loc_020CE718            ; 020CE270 280100ea
.loc_020CE274:
	b        .loc_020CE764            ; 020CE274 3a0100ea
.loc_020CE278:
	b        .loc_020CE7B8            ; 020CE278 4e0100ea


Sub_020CE27C::
; General logic (not yet identified)
; arm at 0x020CE27C, 0x4 bytes
; called from 0 known site(s)
	.arm
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE27C f880bde8


Sub_020CE280::
; General logic (not yet identified)
; arm at 0x020CE280, 0x4 bytes
; called from 0 known site(s)
	.arm
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE280 f880bde8


Sub_020CE284::
; General logic (not yet identified)
; arm at 0x020CE284, 0x4 bytes
; called from 0 known site(s)
	.arm
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE284 f880bde8


Sub_020CE288::
; General logic (not yet identified)
; arm at 0x020CE288, 0x4 bytes
; called from 0 known site(s)
	.arm
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE288 f880bde8


Thunk_020CE28C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CE28C, 0x4 bytes
; called from 0 known site(s)
	.arm
	b        Sub_020CE810             ; 020CE28C 5f0100ea


Sub_020CE290::
; General logic (not yet identified)
; arm at 0x020CE290, 0x580 bytes
; calls: Sub_020CBF00, Sub_020CBF7C, Sub_020CD900, Sub_020CC904, ScreenEffectStart, ScreenEffectIsIdle, Format_020CE0C4, MsgWindowIsClosed ...
; called from 0 known site(s)
	.arm
	b        Sub_020CE830             ; 020CE290 660100ea
.loc_020CE294:
	cmp      r1, #0xd3                ; 020CE294 d30051e3
	beq      .loc_020CE4A4            ; 020CE298 8100000a
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE29C f880bde8
.loc_020CE2A0:
	cmp      r1, #0xf0                ; 020CE2A0 f00051e3
	bgt      .loc_020CE2B0            ; 020CE2A4 010000ca
	beq      .loc_020CE85C            ; 020CE2A8 6b01000a
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE2AC f880bde8
.loc_020CE2B0:
	cmp      r1, #0xf1                ; 020CE2B0 f10051e3
	beq      .loc_020CE87C            ; 020CE2B4 7001000a
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE2B8 f880bde8
.loc_020CE2BC:
	bl       Sub_020CBF00             ; 020CE2BC 0ff7ffeb
	bl       Sub_020CBF7C             ; 020CE2C0 2df7ffeb
	cmp      r0, #0                   ; 020CE2C4 000050e3
	ldreq    r0, [r4, #4]             ; 020CE2C8 04009405
	ldreq    r0, [r0, #0x1c]          ; 020CE2CC 1c009005
	addeq    r0, r0, #0x100           ; 020CE2D0 010c8002
	strheq   r7, [r0, #0xe8]          ; 020CE2D4 b87ec001
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CE2D8 f880bd08
	mov      r0, r7                   ; 020CE2DC 0700a0e1
	bl       Sub_020CD900             ; 020CE2E0 86fdffeb
	bl       Sub_020CC904             ; 020CE2E4 86f9ffeb
	mov      r1, r7                   ; 020CE2E8 0710a0e1
	mov      r2, r7                   ; 020CE2EC 0720a0e1
	mov      r0, #3                   ; 020CE2F0 0300a0e3
	mov      r3, #0x14                ; 020CE2F4 1430a0e3
	bl       ScreenEffectStart        ; 020CE2F8 3badfeeb
	ldr      r0, [r4, #4]             ; 020CE2FC 040094e5
	ldr      r0, [r0, #0x1c]          ; 020CE300 1c0090e5
	add      r0, r0, #0x100           ; 020CE304 010c80e2
	ldrsh    r1, [r0, #0xe8]          ; 020CE308 f81ed0e1
	add      r1, r1, #1               ; 020CE30C 011081e2
	strh     r1, [r0, #0xe8]          ; 020CE310 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE314 f880bde8
.loc_020CE318:
	mov      r0, r7                   ; 020CE318 0700a0e1
	bl       ScreenEffectIsIdle       ; 020CE31C 7fadfeeb
	cmp      r0, #0                   ; 020CE320 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CE324 f880bd08
	ldr      r0, [r4, #4]             ; 020CE328 040094e5
	mov      r1, #0xc8                ; 020CE32C c810a0e3
	ldr      r0, [r0, #0x1c]          ; 020CE330 1c0090e5
	add      r0, r0, #0x100           ; 020CE334 010c80e2
	strh     r1, [r0, #0xe8]          ; 020CE338 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE33C f880bde8
.loc_020CE340:
	mov      r0, #3                   ; 020CE340 0300a0e3
	mov      r1, #4                   ; 020CE344 0410a0e3
	mov      r2, #5                   ; 020CE348 0520a0e3
	mov      r3, #1                   ; 020CE34C 0130a0e3
	bl       Format_020CE0C4          ; 020CE350 5bffffeb
	ldr      r0, [r4, #4]             ; 020CE354 040094e5
	ldr      r0, [r0, #0x1c]          ; 020CE358 1c0090e5
	add      r0, r0, #0x100           ; 020CE35C 010c80e2
	ldrsh    r1, [r0, #0xe8]          ; 020CE360 f81ed0e1
	add      r1, r1, #1               ; 020CE364 011081e2
	strh     r1, [r0, #0xe8]          ; 020CE368 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE36C f880bde8
.loc_020CE370:
	bl       MsgWindowIsClosed        ; 020CE370 fc31ffeb
	cmp      r0, #0                   ; 020CE374 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CE378 f880bd08
	ldr      r0, [r4, #4]             ; 020CE37C 040094e5
	ldr      r1, [r0, #0x1c]          ; 020CE380 1c1090e5
	ldr      r0, [r1, #0x1ec]         ; 020CE384 ec0191e5
	cmp      r0, #0                   ; 020CE388 000050e3
	bne      .loc_020CE3C0            ; 020CE38C 0b00001a
	mov      r0, #3                   ; 020CE390 0300a0e3
	mov      r1, #1                   ; 020CE394 0110a0e3
	mov      r2, r7                   ; 020CE398 0720a0e1
	mov      r3, #0x14                ; 020CE39C 1430a0e3
	bl       ScreenEffectStart        ; 020CE3A0 11adfeeb
	ldr      r0, [r4, #4]             ; 020CE3A4 040094e5
	ldr      r0, [r0, #0x1c]          ; 020CE3A8 1c0090e5
	add      r0, r0, #0x100           ; 020CE3AC 010c80e2
	ldrsh    r1, [r0, #0xe8]          ; 020CE3B0 f81ed0e1
	add      r1, r1, #1               ; 020CE3B4 011081e2
	strh     r1, [r0, #0xe8]          ; 020CE3B8 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE3BC f880bde8
.loc_020CE3C0:
	cmp      r0, #1                   ; 020CE3C0 010050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020CE3C4 f880bd18
	add      r1, r1, #0x100           ; 020CE3C8 011c81e2
	mov      r2, #0xc8                ; 020CE3CC c820a0e3
	mov      r0, r7                   ; 020CE3D0 0700a0e1
	strh     r2, [r1, #0xe8]          ; 020CE3D4 b82ec1e1
	bl       Sub_020CC968             ; 020CE3D8 62f9ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE3DC f880bde8
.loc_020CE3E0:
	mov      r0, r7                   ; 020CE3E0 0700a0e1
	bl       ScreenEffectIsIdle       ; 020CE3E4 4dadfeeb
	cmp      r0, #0                   ; 020CE3E8 000050e3
	ldrne    r0, [r4, #4]             ; 020CE3EC 04009415
	ldrne    r0, [r0, #0x1c]          ; 020CE3F0 1c009015
	addne    r0, r0, #0x100           ; 020CE3F4 010c8012
	strhne   r7, [r0, #0xe8]          ; 020CE3F8 b87ec011
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE3FC f880bde8
.loc_020CE400:
	mov      r0, r7                   ; 020CE400 0700a0e1
	bl       Sub_020CC968             ; 020CE404 57f9ffeb
	bl       Sub_020CC928             ; 020CE408 46f9ffeb
	sub      r1, r7, #3               ; 020CE40C 031047e2
	cmp      r0, r1                   ; 020CE410 010050e1
	beq      .loc_020CE46C            ; 020CE414 1400000a
	sub      r1, r7, #2               ; 020CE418 021047e2
	cmp      r0, r1                   ; 020CE41C 010050e1
	beq      .loc_020CE450            ; 020CE420 0a00000a
	sub      r1, r7, #1               ; 020CE424 011047e2
	cmp      r0, r1                   ; 020CE428 010050e1
	popne    {r3, r4, r5, r6, r7, pc} ; 020CE42C f880bd18
	ldr      r0, [r4, #4]             ; 020CE430 040094e5
	mov      r2, #0x32                ; 020CE434 3220a0e3
	ldr      r1, [r0, #0x1c]          ; 020CE438 1c1090e5
	mov      r0, #1                   ; 020CE43C 0100a0e3
	add      r1, r1, #0x100           ; 020CE440 011c81e2
	strh     r2, [r1, #0xe8]          ; 020CE444 b82ec1e1
	bl       Sub_020CC968             ; 020CE448 46f9ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE44C f880bde8
.loc_020CE450:
	ldr      r0, [r4, #4]             ; 020CE450 040094e5
	ldr      r1, [r0, #0x1c]          ; 020CE454 1c1090e5
	mov      r0, #1                   ; 020CE458 0100a0e3
	add      r1, r1, #0x100           ; 020CE45C 011c81e2
	strh     r6, [r1, #0xe8]          ; 020CE460 b86ec1e1
	bl       Sub_020CC968             ; 020CE464 3ff9ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE468 f880bde8
.loc_020CE46C:
	bl       Sub_020CC940             ; 020CE46C 33f9ffeb
	bl       Sub_020CD920             ; 020CE470 2afdffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE474 f880bde8
.loc_020CE478:
	bl       TouchGetFlag             ; 020CE478 b8b3feeb
	cmp      r0, #0                   ; 020CE47C 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020CE480 f880bd18
	ldr      r0, [r4, #4]             ; 020CE484 040094e5
	ldr      r0, [r0, #0x1c]          ; 020CE488 1c0090e5
	add      r0, r0, #0x100           ; 020CE48C 010c80e2
	ldrsh    r1, [r0, #0xe8]          ; 020CE490 f81ed0e1
	add      r1, r1, #1               ; 020CE494 011081e2
	strh     r1, [r0, #0xe8]          ; 020CE498 b81ec0e1
	bl       Sub_020CC144             ; 020CE49C 28f7ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE4A0 f880bde8
.loc_020CE4A4:
	bl       Sub_020CC258             ; 020CE4A4 6bf7ffeb
	mvn      r1, #1                   ; 020CE4A8 0110e0e3
	cmp      r0, r1                   ; 020CE4AC 010050e1
	beq      .loc_020CE4DC            ; 020CE4B0 0900000a
	add      r1, r1, #1               ; 020CE4B4 011081e2
	cmp      r0, r1                   ; 020CE4B8 010050e1
	popne    {r3, r4, r5, r6, r7, pc} ; 020CE4BC f880bd18
	bl       Sub_020CC194             ; 020CE4C0 33f7ffeb
	ldr      r0, [r4, #4]             ; 020CE4C4 040094e5
	mov      r1, #0xc8                ; 020CE4C8 c810a0e3
	ldr      r0, [r0, #0x1c]          ; 020CE4CC 1c0090e5
	add      r0, r0, #0x100           ; 020CE4D0 010c80e2
	strh     r1, [r0, #0xe8]          ; 020CE4D4 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE4D8 f880bde8
.loc_020CE4DC:
	bl       Sub_020CC194             ; 020CE4DC 2cf7ffeb
	bl       Sub_020CC270             ; 020CE4E0 62f7ffeb
	cmp      r0, #3                   ; 020CE4E4 030050e3
	addls    pc, pc, r0, lsl #2       ; 020CE4E8 00f18f90
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE4EC f880bde8
.loc_020CE4F0:
	b        .loc_020CE500            ; 020CE4F0 020000ea
.loc_020CE4F4:
	b        .loc_020CE628            ; 020CE4F4 4b0000ea
.loc_020CE4F8:
	b        .loc_020CE640            ; 020CE4F8 500000ea
.loc_020CE4FC:
	b        .loc_020CE658            ; 020CE4FC 550000ea
.loc_020CE500:
	bl       Sub_020CC940             ; 020CE500 0ef9ffeb
	mov      r6, r0                   ; 020CE504 0060a0e1
	bl       Sub_020CBFC8             ; 020CE508 aef6ffeb
	cmp      r0, #0                   ; 020CE50C 000050e3
	beq      .loc_020CE530            ; 020CE510 0600000a
	mov      r0, #0x19                ; 020CE514 1900a0e3
	bl       Format_020CE18C          ; 020CE518 1bffffeb
	ldr      r0, [r4, #4]             ; 020CE51C 040094e5
	ldr      r0, [r0, #0x1c]          ; 020CE520 1c0090e5
	add      r0, r0, #0x100           ; 020CE524 010c80e2
	strh     r5, [r0, #0xe8]          ; 020CE528 b85ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE52C f880bde8
.loc_020CE530:
	mov      r0, r6                   ; 020CE530 0600a0e1
	bl       Sub_020CBF94             ; 020CE534 96f6ffeb
	bl       QuestCanAccept           ; 020CE538 791f00eb
	cmp      r0, #0                   ; 020CE53C 000050e3
	bne      .loc_020CE560            ; 020CE540 0600001a
	mov      r0, #0x1a                ; 020CE544 1a00a0e3
	bl       Format_020CE18C          ; 020CE548 0fffffeb
	ldr      r0, [r4, #4]             ; 020CE54C 040094e5
	ldr      r0, [r0, #0x1c]          ; 020CE550 1c0090e5
	add      r0, r0, #0x100           ; 020CE554 010c80e2
	strh     r5, [r0, #0xe8]          ; 020CE558 b85ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE55C f880bde8
.loc_020CE560:
	mov      r0, r6                   ; 020CE560 0600a0e1
	bl       Sub_020CBFF4             ; 020CE564 a2f6ffeb
	cmp      r0, #0                   ; 020CE568 000050e3
	beq      .loc_020CE59C            ; 020CE56C 0a00000a
	mov      r0, #0x12                ; 020CE570 1200a0e3
	mov      r1, #0x13                ; 020CE574 1310a0e3
	mov      r2, #0x14                ; 020CE578 1420a0e3
	mov      r3, #1                   ; 020CE57C 0130a0e3
	bl       Format_020CE0C4          ; 020CE580 cffeffeb
	ldr      r0, [r4, #4]             ; 020CE584 040094e5
	mov      r1, #0xde                ; 020CE588 de10a0e3
	ldr      r0, [r0, #0x1c]          ; 020CE58C 1c0090e5
	add      r0, r0, #0x100           ; 020CE590 010c80e2
	strh     r1, [r0, #0xe8]          ; 020CE594 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE598 f880bde8
.loc_020CE59C:
	mov      r0, r6                   ; 020CE59C 0600a0e1
	bl       Sub_020CC030             ; 020CE5A0 a2f6ffeb
	cmp      r0, #0                   ; 020CE5A4 000050e3
	beq      .loc_020CE5D8            ; 020CE5A8 0a00000a
	mov      r0, #0xa                 ; 020CE5AC 0a00a0e3
	mov      r1, #0xb                 ; 020CE5B0 0b10a0e3
	mov      r2, #0xc                 ; 020CE5B4 0c20a0e3
	mov      r3, #1                   ; 020CE5B8 0130a0e3
	bl       Format_020CE0C4          ; 020CE5BC c0feffeb
	ldr      r0, [r4, #4]             ; 020CE5C0 040094e5
	mov      r1, #0xe0                ; 020CE5C4 e010a0e3
	ldr      r0, [r0, #0x1c]          ; 020CE5C8 1c0090e5
	add      r0, r0, #0x100           ; 020CE5CC 010c80e2
	strh     r1, [r0, #0xe8]          ; 020CE5D0 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE5D4 f880bde8
.loc_020CE5D8:
	mov      r0, r6                   ; 020CE5D8 0600a0e1
	bl       Sub_020CBF94             ; 020CE5DC 6cf6ffeb
	bl       Sub_020D6478             ; 020CE5E0 a41f00eb
	cmp      r0, #0                   ; 020CE5E4 000050e3
	bne      .loc_020CE608            ; 020CE5E8 0600001a
	mov      r0, #0x24                ; 020CE5EC 2400a0e3
	bl       Format_020CE18C          ; 020CE5F0 e5feffeb
	ldr      r0, [r4, #4]             ; 020CE5F4 040094e5
	ldr      r0, [r0, #0x1c]          ; 020CE5F8 1c0090e5
	add      r0, r0, #0x100           ; 020CE5FC 010c80e2
	strh     r5, [r0, #0xe8]          ; 020CE600 b85ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE604 f880bde8
.loc_020CE608:
	mov      r0, #0x10                ; 020CE608 1000a0e3
	bl       Format_020CE18C          ; 020CE60C defeffeb
	ldr      r0, [r4, #4]             ; 020CE610 040094e5
	mov      r1, #0xdc                ; 020CE614 dc10a0e3
	ldr      r0, [r0, #0x1c]          ; 020CE618 1c0090e5
	add      r0, r0, #0x100           ; 020CE61C 010c80e2
	strh     r1, [r0, #0xe8]          ; 020CE620 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE624 f880bde8
.loc_020CE628:
	ldr      r0, [r4, #4]             ; 020CE628 040094e5
	mov      r1, #0xe6                ; 020CE62C e610a0e3
	ldr      r0, [r0, #0x1c]          ; 020CE630 1c0090e5
	add      r0, r0, #0x100           ; 020CE634 010c80e2
	strh     r1, [r0, #0xe8]          ; 020CE638 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE63C f880bde8
.loc_020CE640:
	ldr      r0, [r4, #4]             ; 020CE640 040094e5
	mov      r1, #0xf0                ; 020CE644 f010a0e3
	ldr      r0, [r0, #0x1c]          ; 020CE648 1c0090e5
	add      r0, r0, #0x100           ; 020CE64C 010c80e2
	strh     r1, [r0, #0xe8]          ; 020CE650 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE654 f880bde8
.loc_020CE658:
	ldr      r0, [r4, #4]             ; 020CE658 040094e5
	mov      r1, #0xc8                ; 020CE65C c810a0e3
	ldr      r0, [r0, #0x1c]          ; 020CE660 1c0090e5
	add      r0, r0, #0x100           ; 020CE664 010c80e2
	strh     r1, [r0, #0xe8]          ; 020CE668 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE66C f880bde8
.loc_020CE670:
	bl       MsgWindowIsClosed        ; 020CE670 3c31ffeb
	cmp      r0, #0                   ; 020CE674 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CE678 f880bd08
	ldr      r0, [r4, #4]             ; 020CE67C 040094e5
	ldr      r0, [r0, #0x1c]          ; 020CE680 1c0090e5
	add      r0, r0, #0x100           ; 020CE684 010c80e2
	strh     r6, [r0, #0xe8]          ; 020CE688 b86ec0e1
	bl       Sub_020CC940             ; 020CE68C abf8ffeb
	mov      r4, r0                   ; 020CE690 0040a0e1
	bl       Sub_020CC078             ; 020CE694 77f6ffeb
	bl       Sub_020CC980             ; 020CE698 b8f8ffeb
	mov      r0, r4                   ; 020CE69C 0400a0e1
	bl       Sub_020CD920             ; 020CE6A0 9efcffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE6A4 f880bde8
.loc_020CE6A8:
	bl       MsgWindowIsClosed        ; 020CE6A8 2e31ffeb
	cmp      r0, #0                   ; 020CE6AC 000050e3
	ldrne    r0, [r4, #4]             ; 020CE6B0 04009415
	ldrne    r0, [r0, #0x1c]          ; 020CE6B4 1c009015
	addne    r0, r0, #0x100           ; 020CE6B8 010c8012
	strhne   r6, [r0, #0xe8]          ; 020CE6BC b86ec011
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE6C0 f880bde8
.loc_020CE6C4:
	bl       MsgWindowIsClosed        ; 020CE6C4 2731ffeb
	cmp      r0, #0                   ; 020CE6C8 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CE6CC f880bd08
	ldr      r0, [r4, #4]             ; 020CE6D0 040094e5
	ldr      r1, [r0, #0x1c]          ; 020CE6D4 1c1090e5
	ldr      r0, [r1, #0x1ec]         ; 020CE6D8 ec0191e5
	cmp      r0, #0                   ; 020CE6DC 000050e3
	addne    r0, r1, #0x100           ; 020CE6E0 010c8112
	strhne   r6, [r0, #0xe8]          ; 020CE6E4 b86ec011
	popne    {r3, r4, r5, r6, r7, pc} ; 020CE6E8 f880bd18
	mov      r0, #0x15                ; 020CE6EC 1500a0e3
	mov      r1, #0x16                ; 020CE6F0 1610a0e3
	mov      r2, #0x17                ; 020CE6F4 1720a0e3
	mov      r3, #1                   ; 020CE6F8 0130a0e3
	bl       Format_020CE0C4          ; 020CE6FC 70feffeb
	ldr      r0, [r4, #4]             ; 020CE700 040094e5
	mov      r1, #0xdf                ; 020CE704 df10a0e3
	ldr      r0, [r0, #0x1c]          ; 020CE708 1c0090e5
	add      r0, r0, #0x100           ; 020CE70C 010c80e2
	strh     r1, [r0, #0xe8]          ; 020CE710 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE714 f880bde8
.loc_020CE718:
	bl       MsgWindowIsClosed        ; 020CE718 1231ffeb
	cmp      r0, #0                   ; 020CE71C 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CE720 f880bd08
	ldr      r0, [r4, #4]             ; 020CE724 040094e5
	ldr      r1, [r0, #0x1c]          ; 020CE728 1c1090e5
	ldr      r0, [r1, #0x1ec]         ; 020CE72C ec0191e5
	cmp      r0, #0                   ; 020CE730 000050e3
	addne    r0, r1, #0x100           ; 020CE734 010c8112
	strhne   r6, [r0, #0xe8]          ; 020CE738 b86ec011
	popne    {r3, r4, r5, r6, r7, pc} ; 020CE73C f880bd18
	add      r1, r1, #0x100           ; 020CE740 011c81e2
	mov      r0, #0x18                ; 020CE744 1800a0e3
	strh     r5, [r1, #0xe8]          ; 020CE748 b85ec1e1
	bl       Format_020CE18C          ; 020CE74C 8efeffeb
	bl       Sub_020CC09C             ; 020CE750 51f6ffeb
	bl       Sub_020CC980             ; 020CE754 89f8ffeb
	bl       Sub_020CC940             ; 020CE758 78f8ffeb
	bl       Sub_020CD920             ; 020CE75C 6ffcffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE760 f880bde8
.loc_020CE764:
	bl       MsgWindowIsClosed        ; 020CE764 ff30ffeb
	cmp      r0, #0                   ; 020CE768 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CE76C f880bd08
	ldr      r0, [r4, #4]             ; 020CE770 040094e5
	ldr      r1, [r0, #0x1c]          ; 020CE774 1c1090e5
	ldr      r0, [r1, #0x1ec]         ; 020CE778 ec0191e5
	cmp      r0, #0                   ; 020CE77C 000050e3
	addne    r0, r1, #0x100           ; 020CE780 010c8112
	strhne   r6, [r0, #0xe8]          ; 020CE784 b86ec011
	popne    {r3, r4, r5, r6, r7, pc} ; 020CE788 f880bd18
	mov      r0, #0xd                 ; 020CE78C 0d00a0e3
	mov      r1, #0xe                 ; 020CE790 0e10a0e3
	mov      r2, #0xf                 ; 020CE794 0f20a0e3
	mov      r3, #1                   ; 020CE798 0130a0e3
	bl       Format_020CE0C4          ; 020CE79C 48feffeb
	ldr      r0, [r4, #4]             ; 020CE7A0 040094e5
	mov      r1, #0xe1                ; 020CE7A4 e110a0e3
	ldr      r0, [r0, #0x1c]          ; 020CE7A8 1c0090e5
	add      r0, r0, #0x100           ; 020CE7AC 010c80e2
	strh     r1, [r0, #0xe8]          ; 020CE7B0 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE7B4 f880bde8
.loc_020CE7B8:
	bl       MsgWindowIsClosed        ; 020CE7B8 ea30ffeb
	cmp      r0, #0                   ; 020CE7BC 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CE7C0 f880bd08
	ldr      r0, [r4, #4]             ; 020CE7C4 040094e5
	ldr      r1, [r0, #0x1c]          ; 020CE7C8 1c1090e5
	ldr      r0, [r1, #0x1ec]         ; 020CE7CC ec0191e5
	cmp      r0, #0                   ; 020CE7D0 000050e3
	addne    r0, r1, #0x100           ; 020CE7D4 010c8112
	strhne   r6, [r0, #0xe8]          ; 020CE7D8 b86ec011
	popne    {r3, r4, r5, r6, r7, pc} ; 020CE7DC f880bd18
	add      r1, r1, #0x100           ; 020CE7E0 011c81e2
	mov      r0, #0x10                ; 020CE7E4 1000a0e3
	strh     r5, [r1, #0xe8]          ; 020CE7E8 b85ec1e1
	bl       Format_020CE18C          ; 020CE7EC 66feffeb
	bl       Sub_020CC09C             ; 020CE7F0 29f6ffeb
	bl       Sub_020CC940             ; 020CE7F4 51f8ffeb
	mov      r4, r0                   ; 020CE7F8 0040a0e1
	bl       Sub_020CC078             ; 020CE7FC 1df6ffeb
	bl       Sub_020CC980             ; 020CE800 5ef8ffeb
	mov      r0, r4                   ; 020CE804 0400a0e1
	bl       Sub_020CD920             ; 020CE808 44fcffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE80C f880bde8


Sub_020CE810::
; General logic (not yet identified)
; arm at 0x020CE810, 0x20 bytes
; calls: Sub_020CE8AC
; called from 0 known site(s)
	.arm
	bl       Sub_020CE8AC             ; 020CE810 250000eb
	ldr      r0, [r4, #4]             ; 020CE814 040094e5
	ldr      r0, [r0, #0x1c]          ; 020CE818 1c0090e5
	add      r0, r0, #0x100           ; 020CE81C 010c80e2
	ldrsh    r1, [r0, #0xe8]          ; 020CE820 f81ed0e1
	add      r1, r1, #1               ; 020CE824 011081e2
	strh     r1, [r0, #0xe8]          ; 020CE828 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE82C f880bde8


Sub_020CE830::
; General logic (not yet identified)
; arm at 0x020CE830, 0x7C bytes
; calls: Sub_020CE99C, Sub_020CE8C8, SoundEffectPlay, Sub_020CF0A4, Sub_020CF198, Sub_020CF0C0
; called from 0 known site(s)
	.arm
	bl       Sub_020CE99C             ; 020CE830 590000eb
	cmp      r0, #0                   ; 020CE834 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CE838 f880bd08
	bl       Sub_020CE8C8             ; 020CE83C 210000eb
	ldr      r0, [r4, #4]             ; 020CE840 040094e5
	ldr      r1, [r0, #0x1c]          ; 020CE844 1c1090e5
	mov      r0, #2                   ; 020CE848 0200a0e3
	add      r1, r1, #0x100           ; 020CE84C 011c81e2
	strh     r6, [r1, #0xe8]          ; 020CE850 b86ec1e1
	bl       SoundEffectPlay          ; 020CE854 5ef6feeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE858 f880bde8
.loc_020CE85C:
	bl       Sub_020CF0A4             ; 020CE85C 100200eb
	ldr      r0, [r4, #4]             ; 020CE860 040094e5
	ldr      r0, [r0, #0x1c]          ; 020CE864 1c0090e5
	add      r0, r0, #0x100           ; 020CE868 010c80e2
	ldrsh    r1, [r0, #0xe8]          ; 020CE86C f81ed0e1
	add      r1, r1, #1               ; 020CE870 011081e2
	strh     r1, [r0, #0xe8]          ; 020CE874 b81ec0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE878 f880bde8
.loc_020CE87C:
	bl       Sub_020CF198             ; 020CE87C 450200eb
	cmp      r0, #0                   ; 020CE880 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020CE884 f880bd08
	bl       Sub_020CF0C0             ; 020CE888 0c0200eb
	ldr      r0, [r4, #4]             ; 020CE88C 040094e5
	ldr      r1, [r0, #0x1c]          ; 020CE890 1c1090e5
	mov      r0, #2                   ; 020CE894 0200a0e3
	add      r1, r1, #0x100           ; 020CE898 011c81e2
	strh     r6, [r1, #0xe8]          ; 020CE89C b86ec1e1
	bl       SoundEffectPlay          ; 020CE8A0 4bf6feeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020CE8A4 f880bde8
	.word    0x0223B2F4          ; 020CE8A8


Sub_020CE8AC::
; Leaf function (calls nothing)
; arm at 0x020CE8AC, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020CE8AC 10009fe5
	mov      r1, #1                   ; 020CE8B0 0110a0e3
	ldr      r0, [r0]                 ; 020CE8B4 000090e5
	add      r0, r0, #0x400           ; 020CE8B8 010b80e2
	strh     r1, [r0, #0xc4]          ; 020CE8BC b41cc0e1
	bx       lr                       ; 020CE8C0 1eff2fe1
	.word    0x0223AFF0          ; 020CE8C4


Sub_020CE8C8::
; General logic (not yet identified)
; arm at 0x020CE8C8, 0xD4 bytes
; calls: Sub_020CA888, CanvasClear, GfxResourceFree, GfxDrawClipped
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020CE8C8 78402de9
	sub      sp, sp, #0xc             ; 020CE8CC 0cd04de2
	ldr      r5, [pc, #0xc0]          ; 020CE8D0 c0509fe5
	ldr      r1, [r5]                 ; 020CE8D4 001095e5
	add      r0, r1, #0x400           ; 020CE8D8 010b81e2
	ldrsh    r0, [r0, #0xc4]          ; 020CE8DC f40cd0e1
	cmp      r0, #0                   ; 020CE8E0 000050e3
	addeq    sp, sp, #0xc             ; 020CE8E4 0cd08d02
	popeq    {r3, r4, r5, r6, pc}     ; 020CE8E8 7880bd08
	mov      r4, #0                   ; 020CE8EC 0040a0e3
	mov      r0, r4                   ; 020CE8F0 0400a0e1
	add      r2, r1, #0x460           ; 020CE8F4 462e81e2
	mov      r1, #4                   ; 020CE8F8 0410a0e3
	bl       Sub_020CA888             ; 020CE8FC e1efffeb
	ldr      r1, [r5]                 ; 020CE900 001095e5
	add      r0, r1, #0x400           ; 020CE904 010b81e2
	ldrsh    r0, [r0, #0xc6]          ; 020CE908 f60cd0e1
	cmp      r0, #0                   ; 020CE90C 000050e3
	beq      .loc_020CE93C            ; 020CE910 0900000a
	add      r0, r1, #0x74            ; 020CE914 740081e2
	add      r0, r0, #0x400           ; 020CE918 010b80e2
	bl       CanvasClear              ; 020CE91C 6beafeeb
	ldr      r0, [r5]                 ; 020CE920 000095e5
	add      r0, r0, #0x74            ; 020CE924 740080e2
	add      r0, r0, #0x400           ; 020CE928 010b80e2
	bl       GfxResourceFree          ; 020CE92C 39eafeeb
	ldr      r0, [r5]                 ; 020CE930 000095e5
	add      r0, r0, #0x400           ; 020CE934 010b80e2
	strh     r4, [r0, #0xc6]          ; 020CE938 b64cc0e1
.loc_020CE93C:
	ldr      r0, [pc, #0x54]          ; 020CE93C 54009fe5
	mov      r6, #0                   ; 020CE940 0060a0e3
	ldr      r0, [r0]                 ; 020CE944 000090e5
	mov      r5, #0x20                ; 020CE948 2050a0e3
	add      r0, r0, #0x400           ; 020CE94C 010b80e2
	strh     r6, [r0, #0xc4]          ; 020CE950 b46cc0e1
	str      r5, [sp]                 ; 020CE954 00508de5
	mov      r4, #0x18                ; 020CE958 1840a0e3
	stmib    sp, {r4, r6}             ; 020CE95C 50008de9
	mov      r0, r6                   ; 020CE960 0600a0e1
	mov      r2, r6                   ; 020CE964 0620a0e1
	mov      r3, r6                   ; 020CE968 0630a0e1
	mov      r1, #1                   ; 020CE96C 0110a0e3
	bl       GfxDrawClipped           ; 020CE970 dfbafeeb
	str      r5, [sp]                 ; 020CE974 00508de5
	mov      r0, r6                   ; 020CE978 0600a0e1
	mov      r1, r6                   ; 020CE97C 0610a0e1
	mov      r2, r6                   ; 020CE980 0620a0e1
	mov      r3, r6                   ; 020CE984 0630a0e1
	stmib    sp, {r4, r6}             ; 020CE988 50008de9
	bl       GfxDrawClipped           ; 020CE98C d8bafeeb
	add      sp, sp, #0xc             ; 020CE990 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020CE994 7880bde8
	.word    0x0223AFF0          ; 020CE998


Sub_020CE99C::
; Contains a loop
; arm at 0x020CE99C, 0x6C bytes
; calls: Sub_020CA4BC, PadGetPressed
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020CE99C 10402de9
	sub      sp, sp, #0x10            ; 020CE9A0 10d04de2
	; ptr 0x02140C4C
	ldr      ip, [pc, #0x58]          ; 020CE9A4 58c09fe5
	add      r3, sp, #0               ; 020CE9A8 00308de2
	mov      r2, #4                   ; 020CE9AC 0420a0e3
.loc_020CE9B0:
	ldrh     r0, [ip, #2]             ; 020CE9B0 b200dce1
	ldrh     r1, [ip], #4             ; 020CE9B4 b410dce0
	subs     r2, r2, #1               ; 020CE9B8 012052e2
	strh     r0, [r3, #2]             ; 020CE9BC b200c3e1
	strh     r1, [r3], #4             ; 020CE9C0 b410c3e0
	bne      .loc_020CE9B0            ; 020CE9C4 f9ffff1a
	mov      r4, #1                   ; 020CE9C8 0140a0e3
	add      r0, sp, #0               ; 020CE9CC 00008de2
	mov      r1, r4                   ; 020CE9D0 0410a0e1
	bl       Sub_020CA4BC             ; 020CE9D4 b8eeffeb
	cmp      r0, #0                   ; 020CE9D8 000050e3
	addeq    sp, sp, #0x10            ; 020CE9DC 10d08d02
	moveq    r0, r4                   ; 020CE9E0 0400a001
	popeq    {r4, pc}                 ; 020CE9E4 1080bd08
	bl       PadGetPressed            ; 020CE9E8 74aefeeb
	tst      r0, #2                   ; 020CE9EC 020010e3
	moveq    r4, #0                   ; 020CE9F0 0040a003
	lsl      r0, r4, #0x10            ; 020CE9F4 0408a0e1
	asr      r0, r0, #0x10            ; 020CE9F8 4008a0e1
	add      sp, sp, #0x10            ; 020CE9FC 10d08de2
	pop      {r4, pc}                 ; 020CEA00 1080bde8
	.word    0x02140C4C          ; 020CEA04


QuestSub_020CEA08::
; Leaf function (calls nothing)
; arm at 0x020CEA08, 0x3C bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x2c]          ; 020CEA08 2c309fe5
	mov      r0, #0                   ; 020CEA0C 0000a0e3
	ldr      r2, [r3]                 ; 020CEA10 002093e5
	; func pointer
	ldr      ip, [pc, #0x24]          ; 020CEA14 24c09fe5
	add      r2, r2, #0x400           ; 020CEA18 012b82e2
	strh     r0, [r2, #0xc4]          ; 020CEA1C b40cc2e1
	ldr      r2, [r3]                 ; 020CEA20 002093e5
	mov      r1, #4                   ; 020CEA24 0410a0e3
	add      r2, r2, #0x400           ; 020CEA28 012b82e2
	strh     r0, [r2, #0xc6]          ; 020CEA2C b60cc2e1
	ldr      r2, [r3]                 ; 020CEA30 002093e5
	add      r2, r2, #0x460           ; 020CEA34 462e82e2
	bx       ip                       ; 020CEA38 1cff2fe1
	.word    0x0223AFF0          ; 020CEA3C
	; func pointer -> Memset_020CA784
	.word    0x020CA784          ; 020CEA40


Sub_020CEA44::
; General logic (not yet identified)
; arm at 0x020CEA44, 0x64 bytes
; calls: Sub_020CA888, CanvasClear, GfxResourceFree
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CEA44 38402de9
	ldr      r5, [pc, #0x54]          ; 020CEA48 54509fe5
	mov      r4, #0                   ; 020CEA4C 0040a0e3
	ldr      r1, [r5]                 ; 020CEA50 001095e5
	mov      r0, r4                   ; 020CEA54 0400a0e1
	add      r2, r1, #0x460           ; 020CEA58 462e81e2
	mov      r1, #4                   ; 020CEA5C 0410a0e3
	bl       Sub_020CA888             ; 020CEA60 88efffeb
	ldr      r1, [r5]                 ; 020CEA64 001095e5
	add      r0, r1, #0x400           ; 020CEA68 010b81e2
	ldrsh    r0, [r0, #0xc6]          ; 020CEA6C f60cd0e1
	cmp      r0, #0                   ; 020CEA70 000050e3
	popeq    {r3, r4, r5, pc}         ; 020CEA74 3880bd08
	add      r0, r1, #0x74            ; 020CEA78 740081e2
	add      r0, r0, #0x400           ; 020CEA7C 010b80e2
	bl       CanvasClear              ; 020CEA80 12eafeeb
	ldr      r0, [r5]                 ; 020CEA84 000095e5
	add      r0, r0, #0x74            ; 020CEA88 740080e2
	add      r0, r0, #0x400           ; 020CEA8C 010b80e2
	bl       GfxResourceFree          ; 020CEA90 e0e9feeb
	ldr      r0, [r5]                 ; 020CEA94 000095e5
	add      r0, r0, #0x400           ; 020CEA98 010b80e2
	strh     r4, [r0, #0xc6]          ; 020CEA9C b64cc0e1
	pop      {r3, r4, r5, pc}         ; 020CEAA0 3880bde8
	.word    0x0223AFF0          ; 020CEAA4


Sub_020CEAA8::
; Contains a loop
; arm at 0x020CEAA8, 0x5FC bytes
; calls: GfxDrawClipped, ImageLoad, Sub_02087A48, Sub_020881FC, Thunk_02088E5C, QuestDataGet, ItemGetRecord, MsgCopyStringPack1Page5Slot0 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CEAA8 f04f2de9
	sub      sp, sp, #0x84            ; 020CEAAC 84d04de2
	ldr      r4, [pc, #0x5d4]         ; 020CEAB0 d4459fe5
	mov      sb, #0x20                ; 020CEAB4 2090a0e3
	ldr      r0, [r4]                 ; 020CEAB8 000094e5
	mov      r8, #0                   ; 020CEABC 0080a0e3
	add      r0, r0, #0x400           ; 020CEAC0 010b80e2
	ldrsh    r0, [r0, #0xc4]          ; 020CEAC4 f40cd0e1
	cmp      r0, #1                   ; 020CEAC8 010050e3
	addne    sp, sp, #0x84            ; 020CEACC 84d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CEAD0 f08fbd18
	str      sb, [sp]                 ; 020CEAD4 00908de5
	mov      r5, #0x18                ; 020CEAD8 1850a0e3
	mov      r7, #1                   ; 020CEADC 0170a0e3
	stmib    sp, {r5, r8}             ; 020CEAE0 20018de9
	mov      r0, r8                   ; 020CEAE4 0800a0e1
	mov      r1, r7                   ; 020CEAE8 0710a0e1
	mov      r2, r8                   ; 020CEAEC 0820a0e1
	mov      r3, r8                   ; 020CEAF0 0830a0e1
	bl       GfxDrawClipped           ; 020CEAF4 7ebafeeb
	str      sb, [sp]                 ; 020CEAF8 00908de5
	mov      r0, r8                   ; 020CEAFC 0800a0e1
	mov      r1, r8                   ; 020CEB00 0810a0e1
	mov      r2, r8                   ; 020CEB04 0820a0e1
	mov      r3, r8                   ; 020CEB08 0830a0e1
	stmib    sp, {r5, r8}             ; 020CEB0C 20018de9
	bl       GfxDrawClipped           ; 020CEB10 77bafeeb
	mov      r6, #0x3d                ; 020CEB14 3d60a0e3
	mov      r0, r6                   ; 020CEB18 0600a0e1
	bl       ImageLoad                ; 020CEB1C 81e5feeb
	mov      r0, #0x1a                ; 020CEB20 1a00a0e3
	strh     r0, [sp, #0x2c]          ; 020CEB24 bc02cde1
	mov      r0, #0x15                ; 020CEB28 1500a0e3
	mov      r5, #3                   ; 020CEB2C 0350a0e3
	strh     r0, [sp, #0x2e]          ; 020CEB30 be02cde1
	strh     sb, [sp, #0x28]          ; 020CEB34 b892cde1
	strh     r8, [sp, #0x2a]          ; 020CEB38 ba82cde1
	strh     r8, [sp, #0x26]          ; 020CEB3C b682cde1
	strh     r5, [sp, #0x24]          ; 020CEB40 b452cde1
	mov      r0, #2                   ; 020CEB44 0200a0e3
	str      r0, [sp]                 ; 020CEB48 00008de5
	add      r1, sp, #0x28            ; 020CEB4C 28108de2
	str      r1, [sp, #4]             ; 020CEB50 04108de5
	add      r0, sp, #0x24            ; 020CEB54 24008de2
	str      r0, [sp, #8]             ; 020CEB58 08008de5
	mov      r0, r8                   ; 020CEB5C 0800a0e1
	mov      r1, r7                   ; 020CEB60 0710a0e1
	mov      r2, r6                   ; 020CEB64 0620a0e1
	mov      r3, r8                   ; 020CEB68 0830a0e1
	bl       Sub_02087A48             ; 020CEB6C b5e3feeb
	mov      r0, r6                   ; 020CEB70 0600a0e1
	bl       Sub_020881FC             ; 020CEB74 a0e5feeb
	ldr      r1, [r4]                 ; 020CEB78 001094e5
	add      r0, r1, #0x400           ; 020CEB7C 010b81e2
	ldrsh    r0, [r0, #0xc6]          ; 020CEB80 f60cd0e1
	cmp      r0, #0                   ; 020CEB84 000050e3
	bne      .loc_020CEBE0            ; 020CEB88 1400001a
	add      r0, r1, #0x74            ; 020CEB8C 740081e2
	mov      r2, #0x16                ; 020CEB90 1620a0e3
	add      r1, sp, #0x54            ; 020CEB94 54108de2
	add      r0, r0, #0x400           ; 020CEB98 010b80e2
	str      r8, [sp, #0x54]          ; 020CEB9C 54808de5
	str      r8, [sp, #0x58]          ; 020CEBA0 58808de5
	str      r8, [sp, #0x5c]          ; 020CEBA4 5c808de5
	str      r7, [sp, #0x60]          ; 020CEBA8 60708de5
	str      r7, [sp, #0x64]          ; 020CEBAC 64708de5
	str      r5, [sp, #0x68]          ; 020CEBB0 68508de5
	str      r7, [sp, #0x70]          ; 020CEBB4 70708de5
	str      r8, [sp, #0x6c]          ; 020CEBB8 6c808de5
	strh     sb, [sp, #0x74]          ; 020CEBBC b497cde1
	strh     r2, [sp, #0x76]          ; 020CEBC0 b627cde1
	strh     r8, [sp, #0x78]          ; 020CEBC4 b887cde1
	strh     r8, [sp, #0x7a]          ; 020CEBC8 ba87cde1
	strh     r8, [sp, #0x7c]          ; 020CEBCC bc87cde1
	bl       Thunk_02088E5C           ; 020CEBD0 a1e8feeb
	ldr      r0, [r4]                 ; 020CEBD4 000094e5
	add      r0, r0, #0x400           ; 020CEBD8 010b80e2
	strh     r7, [r0, #0xc6]          ; 020CEBDC b67cc0e1
.loc_020CEBE0:
	ldr      r6, [pc, #0x4a4]         ; 020CEBE0 a4649fe5
	mov      fp, #0                   ; 020CEBE4 00b0a0e3
	ldr      r2, [r6]                 ; 020CEBE8 002096e5
	add      r0, r2, #0x300           ; 020CEBEC 030c82e2
	ldrsh    r1, [r0, #0x2c]          ; 020CEBF0 fc12d0e1
	ldrsh    r0, [r0, #0x2e]          ; 020CEBF4 fe02d0e1
	add      r0, r1, r0               ; 020CEBF8 000081e0
	add      r0, r2, r0, lsl #1       ; 020CEBFC 800082e0
	add      r0, r0, #0x500           ; 020CEC00 050c80e2
	ldrsh    r0, [r0, #0x30]          ; 020CEC04 f003d0e1
	bl       QuestDataGet             ; 020CEC08 d21c00eb
	mov      sb, r0                   ; 020CEC0C 0090a0e1
	ldr      r0, [pc, #0x478]         ; 020CEC10 78049fe5
	mvn      r8, #0                   ; 020CEC14 0080e0e3
	sub      r0, r0, #1               ; 020CEC18 010040e2
	str      r0, [sp, #0xc]           ; 020CEC1C 0c008de5
	rsb      r0, r8, #0x11c           ; 020CEC20 470f68e2
	str      r0, [sp, #0x18]          ; 020CEC24 18008de5
	add      r0, r8, #0x318           ; 020CEC28 c60f88e2
	str      r0, [sp, #0x20]          ; 020CEC2C 20008de5
	ldr      r0, [pc, #0x458]         ; 020CEC30 58049fe5
	mov      r4, fp                   ; 020CEC34 0b40a0e1
	sub      r0, r0, #0x930           ; 020CEC38 930e40e2
	add      r7, sp, #0x30            ; 020CEC3C 30708de2
	str      r0, [sp, #0x1c]          ; 020CEC40 1c008de5
.loc_020CEC44:
	add      r0, sb, r4, lsl #1       ; 020CEC44 840089e0
	ldrsh    r0, [r0, #0x1c]          ; 020CEC48 fc01d0e1
	cmp      r0, #0                   ; 020CEC4C 000050e3
	blt      .loc_020CEEB4            ; 020CEC50 970000ba
	bl       ItemGetRecord            ; 020CEC54 2277ffeb
	ldrsb    r0, [r0]                 ; 020CEC58 d000d0e1
	ldr      r1, [pc, #0x430]         ; 020CEC5C 30149fe5
	add      r0, r0, #0x1d            ; 020CEC60 1d0080e2
	bl       MsgCopyStringPack1Page5Slot0 ; 020CEC64 12f5ffeb
	ldr      r0, [r6]                 ; 020CEC68 000096e5
	lsl      sl, r4, #5               ; 020CEC6C 84a2a0e1
	add      r5, r0, #0x74            ; 020CEC70 745080e2
	ldr      r0, [pc, #0x418]         ; 020CEC74 18049fe5
	str      r8, [sp]                 ; 020CEC78 00808de5
	str      r0, [sp, #4]             ; 020CEC7C 04008de5
	add      r0, r5, #0x400           ; 020CEC80 010b85e2
	mov      r1, #0x26                ; 020CEC84 2610a0e3
	add      r2, sl, #0x18            ; 020CEC88 18208ae2
	mov      r3, fp                   ; 020CEC8C 0b30a0e1
	bl       CanvasDrawText           ; 020CEC90 79e9feeb
	add      r0, r5, #0x400           ; 020CEC94 010b85e2
	bl       CanvasUpload             ; 020CEC98 81e9feeb
	add      r0, sb, r4, lsl #1       ; 020CEC9C 840089e0
	ldrsh    r0, [r0, #0x1c]          ; 020CECA0 fc01d0e1
	bl       ItemGetRecord            ; 020CECA4 0e77ffeb
	ldrsh    r0, [r0, #4]             ; 020CECA8 f400d0e1
	bl       MsgGetStringBank7        ; 020CECAC f0dd00eb
	ldr      r1, [r6]                 ; 020CECB0 001096e5
	add      r5, sl, #0x28            ; 020CECB4 28508ae2
	add      r1, r1, #0x74            ; 020CECB8 741081e2
	str      r8, [sp]                 ; 020CECBC 00808de5
	str      r0, [sp, #4]             ; 020CECC0 04008de5
	mov      r0, r1                   ; 020CECC4 0100a0e1
	str      r1, [sp, #0x14]          ; 020CECC8 14108de5
	add      r0, r0, #0x400           ; 020CECCC 010b80e2
	mov      r1, #0x66                ; 020CECD0 6610a0e3
	mov      r2, r5                   ; 020CECD4 0520a0e1
	mov      r3, fp                   ; 020CECD8 0b30a0e1
	bl       CanvasDrawText           ; 020CECDC 66e9feeb
	ldr      r0, [sp, #0x14]          ; 020CECE0 14009de5
	add      r0, r0, #0x400           ; 020CECE4 010b80e2
	bl       CanvasUpload             ; 020CECE8 6de9feeb
	add      r0, sb, r4, lsl #1       ; 020CECEC 840089e0
	ldrsh    r0, [r0, #0x22]          ; 020CECF0 f202d0e1
	ldr      r1, [pc, #0x39c]         ; 020CECF4 9c139fe5
	bl       Sub_020CA9F8             ; 020CECF8 3eefffeb
	ldr      r0, [r6]                 ; 020CECFC 000096e5
	mov      r1, #0xc8                ; 020CED00 c810a0e3
	add      r0, r0, #0x74            ; 020CED04 740080e2
	str      r0, [sp, #0x10]          ; 020CED08 10008de5
	ldr      r0, [pc, #0x384]         ; 020CED0C 84039fe5
	str      r8, [sp]                 ; 020CED10 00808de5
	str      r0, [sp, #4]             ; 020CED14 04008de5
	ldr      r0, [sp, #0x10]          ; 020CED18 10009de5
	add      r2, sl, #0x20            ; 020CED1C 20208ae2
	add      r0, r0, #0x400           ; 020CED20 010b80e2
	mov      r3, fp                   ; 020CED24 0b30a0e1
	bl       CanvasDrawText           ; 020CED28 53e9feeb
	ldr      r0, [sp, #0x10]          ; 020CED2C 10009de5
	add      r0, r0, #0x400           ; 020CED30 010b80e2
	bl       CanvasUpload             ; 020CED34 5ae9feeb
	add      r0, sb, r4, lsl #1       ; 020CED38 840089e0
	ldrsh    r0, [r0, #0x1c]          ; 020CED3C fc01d0e1
	cmp      r0, #0                   ; 020CED40 000050e3
	blt      .loc_020CED94            ; 020CED44 120000ba
	cmp      r0, #0x17                ; 020CED48 170050e3
	bgt      .loc_020CED94            ; 020CED4C 100000ca
	mov      r0, #0x56                ; 020CED50 5600a0e3
	stm      sp, {r0, r5}             ; 020CED54 21008de8
	mov      r0, r7                   ; 020CED58 0700a0e1
	mov      r1, #0x20                ; 020CED5C 2010a0e3
	mov      r2, fp                   ; 020CED60 0b20a0e1
	mov      r3, #0xb                 ; 020CED64 0b30a0e3
	bl       Sub_020CA7AC             ; 020CED68 8feeffeb
	str      fp, [sp]                 ; 020CED6C 00b08de5
	str      r7, [sp, #4]             ; 020CED70 04708de5
	ldr      r1, [r6]                 ; 020CED74 001096e5
	add      r0, r4, #2               ; 020CED78 020084e2
	add      r1, r1, #0x460           ; 020CED7C 461e81e2
	add      r0, r1, r0, lsl #2       ; 020CED80 000181e0
	ldr      r1, [sp, #0xc]           ; 020CED84 0c109de5
	mov      r2, fp                   ; 020CED88 0b20a0e1
.loc_020CED8C:
	mov      r3, #6                   ; 020CED8C 0630a0e3
	b        .loc_020CEEB0            ; 020CED90 460000ea
.loc_020CED94:
	cmp      r0, #0x18                ; 020CED94 180050e3
	blt      .loc_020CEDEC            ; 020CED98 130000ba
	cmp      r0, #0xe1                ; 020CED9C e10050e3
	bgt      .loc_020CEDEC            ; 020CEDA0 110000ca
	bl       ItemGetRecord            ; 020CEDA4 ce76ffeb
	mov      r1, #0x56                ; 020CEDA8 5610a0e3
	stm      sp, {r1, r5}             ; 020CEDAC 22008de8
	ldr      r1, [r0, #0xc]           ; 020CEDB0 0c1090e5
	mov      r0, r7                   ; 020CEDB4 0700a0e1
	ldrh     r3, [r1]                 ; 020CEDB8 b030d1e1
	mov      r1, #0x20                ; 020CEDBC 2010a0e3
	mov      r2, #0                   ; 020CEDC0 0020a0e3
	bl       Sub_020CA7AC             ; 020CEDC4 78eeffeb
	mov      r0, #0                   ; 020CEDC8 0000a0e3
	stm      sp, {r0, r7}             ; 020CEDCC 81008de8
	ldr      r1, [r6]                 ; 020CEDD0 001096e5
	add      r0, r4, #2               ; 020CEDD4 020084e2
	add      r1, r1, #0x460           ; 020CEDD8 461e81e2
	add      r0, r1, r0, lsl #2       ; 020CEDDC 000181e0
	ldr      r1, [sp, #0xc]           ; 020CEDE0 0c109de5
	mov      r2, #0                   ; 020CEDE4 0020a0e3
	b        .loc_020CED8C            ; 020CEDE8 e7ffffea
.loc_020CEDEC:
	cmp      r0, #0xe2                ; 020CEDEC e20050e3
	blt      .loc_020CEE04            ; 020CEDF0 030000ba
	ldr      r1, [sp, #0x18]          ; 020CEDF4 18109de5
	cmp      r0, r1                   ; 020CEDF8 010050e1
	bgt      .loc_020CEE04            ; 020CEDFC 000000ca
	b        .loc_020CEE70            ; 020CEE00 1a0000ea
.loc_020CEE04:
	ldr      r1, [sp, #0x1c]          ; 020CEE04 1c109de5
	cmp      r0, r1                   ; 020CEE08 010050e1
	blt      .loc_020CEE70            ; 020CEE0C 170000ba
	ldr      r1, [sp, #0x20]          ; 020CEE10 20109de5
	cmp      r0, r1                   ; 020CEE14 010050e1
	bgt      .loc_020CEE70            ; 020CEE18 140000ca
	bl       Sub_0210CF30             ; 020CEE1C 43f800eb
	lsl      r0, r0, #0x18            ; 020CEE20 000ca0e1
	asrs     r3, r0, #0x18            ; 020CEE24 403cb0e1
	add      r1, sl, #0x37            ; 020CEE28 37108ae2
	mov      r0, #0x56                ; 020CEE2C 5600a0e3
	stm      sp, {r0, r1}             ; 020CEE30 03008de8
	movmi    r3, #9                   ; 020CEE34 0930a043
	mov      r0, r7                   ; 020CEE38 0700a0e1
	mov      r1, #0x20                ; 020CEE3C 2010a0e3
	mov      r2, #0                   ; 020CEE40 0020a0e3
	bl       Sub_020CA7AC             ; 020CEE44 58eeffeb
	mov      r0, #0                   ; 020CEE48 0000a0e3
	stm      sp, {r0, r7}             ; 020CEE4C 81008de8
	ldr      r1, [r6]                 ; 020CEE50 001096e5
	add      r0, r4, #2               ; 020CEE54 020084e2
	add      r1, r1, #0x460           ; 020CEE58 461e81e2
	add      r0, r1, r0, lsl #2       ; 020CEE5C 000181e0
	mov      r1, #0x37                ; 020CEE60 3710a0e3
	mov      r2, #0                   ; 020CEE64 0020a0e3
	mov      r3, #8                   ; 020CEE68 0830a0e3
	b        .loc_020CEEB0            ; 020CEE6C 0f0000ea
.loc_020CEE70:
	mov      r0, #0x56                ; 020CEE70 5600a0e3
	mov      r2, #0                   ; 020CEE74 0020a0e3
	stm      sp, {r0, r5}             ; 020CEE78 21008de8
	mov      r0, r7                   ; 020CEE7C 0700a0e1
	mov      r1, #0x20                ; 020CEE80 2010a0e3
	mov      r3, r2                   ; 020CEE84 0230a0e1
	bl       Sub_020CA7AC             ; 020CEE88 47eeffeb
	mov      r0, #0                   ; 020CEE8C 0000a0e3
	stm      sp, {r0, r7}             ; 020CEE90 81008de8
	ldr      r1, [r6]                 ; 020CEE94 001096e5
	add      r0, r4, #2               ; 020CEE98 020084e2
	add      r1, r1, #0x460           ; 020CEE9C 461e81e2
	add      r0, r1, r0, lsl #2       ; 020CEEA0 000181e0
	ldr      r1, [pc, #0x1e4]         ; 020CEEA4 e4119fe5
	mov      r2, #0                   ; 020CEEA8 0020a0e3
	mov      r3, #7                   ; 020CEEAC 0730a0e3
.loc_020CEEB0:
	bl       Sub_020CA7D4             ; 020CEEB0 47eeffeb
.loc_020CEEB4:
	add      r0, r4, #1               ; 020CEEB4 010084e2
	lsl      r0, r0, #0x10            ; 020CEEB8 0008a0e1
	asr      r4, r0, #0x10            ; 020CEEBC 4048a0e1
	cmp      r4, #3                   ; 020CEEC0 030054e3
	blt      .loc_020CEC44            ; 020CEEC4 5effffba
	ldr      sl, [pc, #0x1cc]         ; 020CEEC8 cca19fe5
	mov      r4, #0x1b                ; 020CEECC 1b40a0e3
	mov      r0, r4                   ; 020CEED0 0400a0e1
	mov      r1, sl                   ; 020CEED4 0a10a0e1
	bl       MsgCopyStringPack1Page5Slot0 ; 020CEED8 75f4ffeb
	ldr      r5, [pc, #0x1a8]         ; 020CEEDC a8519fe5
	mov      r6, #0x26                ; 020CEEE0 2660a0e3
	mov      fp, #0x78                ; 020CEEE4 78b0a0e3
	mov      r7, #0                   ; 020CEEE8 0070a0e3
	ldr      r0, [r5]                 ; 020CEEEC 000095e5
	sub      r8, r4, #0x1c            ; 020CEEF0 1c8044e2
	add      r4, r0, #0x74            ; 020CEEF4 744080e2
	mov      r1, r6                   ; 020CEEF8 0610a0e1
	mov      r2, fp                   ; 020CEEFC 0b20a0e1
	stm      sp, {r8, sl}             ; 020CEF00 00058de8
	add      r0, r4, #0x400           ; 020CEF04 010b84e2
	mov      r3, r7                   ; 020CEF08 0730a0e1
	bl       CanvasDrawText           ; 020CEF0C dae8feeb
	add      r0, r4, #0x400           ; 020CEF10 010b84e2
	bl       CanvasUpload             ; 020CEF14 e2e8feeb
	str      r7, [sp]                 ; 020CEF18 00708de5
	ldr      r0, [sb, #0x28]          ; 020CEF1C 280099e5
	ldr      r3, [pc, #0x16c]         ; 020CEF20 6c319fe5
	asr      r1, r0, #0x1f            ; 020CEF24 c01fa0e1
	mov      r2, #6                   ; 020CEF28 0620a0e3
	bl       NumberToText             ; 020CEF2C a158ffeb
	ldr      r0, [r5]                 ; 020CEF30 000095e5
	mov      r2, fp                   ; 020CEF34 0b20a0e1
	add      r4, r0, #0x74            ; 020CEF38 744080e2
	mov      fp, #0xac                ; 020CEF3C acb0a0e3
	ldr      r0, [pc, #0x14c]         ; 020CEF40 4c019fe5
	str      r8, [sp]                 ; 020CEF44 00808de5
	str      r0, [sp, #4]             ; 020CEF48 04008de5
	add      r0, r4, #0x400           ; 020CEF4C 010b84e2
	mov      r1, fp                   ; 020CEF50 0b10a0e1
	mov      r3, r7                   ; 020CEF54 0730a0e1
	bl       CanvasDrawText           ; 020CEF58 c7e8feeb
	add      r0, r4, #0x400           ; 020CEF5C 010b84e2
	bl       CanvasUpload             ; 020CEF60 cfe8feeb
	mov      r0, #0x1c                ; 020CEF64 1c00a0e3
	mov      r1, sl                   ; 020CEF68 0a10a0e1
	bl       MsgCopyStringPack1Page5Slot0 ; 020CEF6C 50f4ffeb
	ldr      r0, [r5]                 ; 020CEF70 000095e5
	mov      r1, r6                   ; 020CEF74 0610a0e1
	mov      r6, #0x89                ; 020CEF78 8960a0e3
	add      r4, r0, #0x74            ; 020CEF7C 744080e2
	stm      sp, {r8, sl}             ; 020CEF80 00058de8
	add      r0, r4, #0x400           ; 020CEF84 010b84e2
	mov      r2, r6                   ; 020CEF88 0620a0e1
	mov      r3, r7                   ; 020CEF8C 0730a0e1
	bl       CanvasDrawText           ; 020CEF90 b9e8feeb
	add      r0, r4, #0x400           ; 020CEF94 010b84e2
	bl       CanvasUpload             ; 020CEF98 c1e8feeb
	str      r7, [sp]                 ; 020CEF9C 00708de5
	ldr      r0, [sb, #0x2c]          ; 020CEFA0 2c0099e5
	mov      r2, #6                   ; 020CEFA4 0620a0e3
	mov      r3, sl                   ; 020CEFA8 0a30a0e1
	asr      r1, r0, #0x1f            ; 020CEFAC c01fa0e1
	bl       NumberToText             ; 020CEFB0 8058ffeb
	ldr      r0, [r5]                 ; 020CEFB4 000095e5
	mov      r1, fp                   ; 020CEFB8 0b10a0e1
	add      r4, r0, #0x74            ; 020CEFBC 744080e2
	mov      r2, r6                   ; 020CEFC0 0620a0e1
	add      r0, r4, #0x400           ; 020CEFC4 010b84e2
	mov      r3, r7                   ; 020CEFC8 0730a0e1
	stm      sp, {r8, sl}             ; 020CEFCC 00058de8
	bl       CanvasDrawText           ; 020CEFD0 a9e8feeb
	add      r0, r4, #0x400           ; 020CEFD4 010b84e2
	bl       CanvasUpload             ; 020CEFD8 b1e8feeb
	mov      r0, #0x80                ; 020CEFDC 8000a0e3
	str      r0, [sp]                 ; 020CEFE0 00008de5
	mov      r0, #0x10                ; 020CEFE4 1000a0e3
	mov      r8, #0x20                ; 020CEFE8 2080a0e3
	add      r4, sp, #0x30            ; 020CEFEC 30408de2
	str      r0, [sp, #4]             ; 020CEFF0 04008de5
	mov      r0, r4                   ; 020CEFF4 0400a0e1
	mov      r1, r8                   ; 020CEFF8 0810a0e1
	mov      r2, r7                   ; 020CEFFC 0720a0e1
	mov      r3, r7                   ; 020CF000 0730a0e1
	bl       Sub_020CA7AC             ; 020CF004 e8edffeb
	str      r7, [sp]                 ; 020CF008 00708de5
	str      r4, [sp, #4]             ; 020CF00C 04408de5
	ldr      r0, [r5]                 ; 020CF010 000095e5
	rsb      r1, r6, #0xc30           ; 020CF014 c31e66e2
	mov      r2, r7                   ; 020CF018 0720a0e1
	add      r0, r0, #0x460           ; 020CF01C 460e80e2
	mov      r3, #4                   ; 020CF020 0430a0e3
	bl       Sub_020CA7D4             ; 020CF024 eaedffeb
	mov      r0, #8                   ; 020CF028 0800a0e3
	str      r0, [sp]                 ; 020CF02C 00008de5
	mov      r0, #0xa8                ; 020CF030 a800a0e3
	str      r0, [sp, #4]             ; 020CF034 04008de5
	mov      r1, r8                   ; 020CF038 0810a0e1
	mov      r0, r4                   ; 020CF03C 0400a0e1
	mov      r2, r7                   ; 020CF040 0720a0e1
	mov      r3, r7                   ; 020CF044 0730a0e1
	bl       Sub_020CA7AC             ; 020CF048 d7edffeb
	str      r7, [sp]                 ; 020CF04C 00708de5
	str      r4, [sp, #4]             ; 020CF050 04408de5
	ldr      r0, [r5]                 ; 020CF054 000095e5
	ldr      r1, [pc, #0x40]          ; 020CF058 40109fe5
	add      r0, r0, #0x64            ; 020CF05C 640080e2
	mov      r2, r7                   ; 020CF060 0720a0e1
	add      r0, r0, #0x400           ; 020CF064 010b80e2
	mov      r3, #5                   ; 020CF068 0530a0e3
	bl       Sub_020CA7D4             ; 020CF06C d8edffeb
	ldr      r0, [r5]                 ; 020CF070 000095e5
	add      r0, r0, #0x400           ; 020CF074 010b80e2
	ldrsh    r1, [r0, #0xc4]          ; 020CF078 f41cd0e1
	add      r1, r1, #1               ; 020CF07C 011081e2
	strh     r1, [r0, #0xc4]          ; 020CF080 b41cc0e1
	add      sp, sp, #0x84            ; 020CF084 84d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CF088 f08fbde8
	.word    0x0223AFF0          ; 020CF08C
	.word    0x00000B4B          ; 020CF090
	.word    0x0223B30C          ; 020CF094
	.word    0x0223B2FC          ; 020CF098
	.word    0x0223B32C          ; 020CF09C
	.word    0x0000070F          ; 020CF0A0


Sub_020CF0A4::
; Leaf function (calls nothing)
; arm at 0x020CF0A4, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020CF0A4 10009fe5
	mov      r1, #1                   ; 020CF0A8 0110a0e3
	ldr      r0, [r0]                 ; 020CF0AC 000090e5
	add      r0, r0, #0x500           ; 020CF0B0 050c80e2
	strh     r1, [r0, #0x2c]          ; 020CF0B4 bc12c0e1
	bx       lr                       ; 020CF0B8 1eff2fe1
	.word    0x0223AFF0          ; 020CF0BC


Sub_020CF0C0::
; General logic (not yet identified)
; arm at 0x020CF0C0, 0xD8 bytes
; calls: Sub_020CA888, CanvasClear, GfxResourceFree, GfxDrawClipped
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020CF0C0 78402de9
	sub      sp, sp, #0xc             ; 020CF0C4 0cd04de2
	ldr      r5, [pc, #0xc4]          ; 020CF0C8 c4509fe5
	ldr      r1, [r5]                 ; 020CF0CC 001095e5
	add      r0, r1, #0x500           ; 020CF0D0 050c81e2
	ldrsh    r0, [r0, #0x2c]          ; 020CF0D4 fc02d0e1
	cmp      r0, #0                   ; 020CF0D8 000050e3
	addeq    sp, sp, #0xc             ; 020CF0DC 0cd08d02
	popeq    {r3, r4, r5, r6, pc}     ; 020CF0E0 7880bd08
	add      r1, r1, #0xc8            ; 020CF0E4 c81081e2
	mov      r4, #0                   ; 020CF0E8 0040a0e3
	mov      r0, r4                   ; 020CF0EC 0400a0e1
	add      r2, r1, #0x400           ; 020CF0F0 012b81e2
	mov      r1, #4                   ; 020CF0F4 0410a0e3
	bl       Sub_020CA888             ; 020CF0F8 e2edffeb
	ldr      r1, [r5]                 ; 020CF0FC 001095e5
	add      r0, r1, #0x500           ; 020CF100 050c81e2
	ldrsh    r0, [r0, #0x2e]          ; 020CF104 fe02d0e1
	cmp      r0, #0                   ; 020CF108 000050e3
	beq      .loc_020CF138            ; 020CF10C 0900000a
	add      r0, r1, #0xdc            ; 020CF110 dc0081e2
	add      r0, r0, #0x400           ; 020CF114 010b80e2
	bl       CanvasClear              ; 020CF118 6ce8feeb
	ldr      r0, [r5]                 ; 020CF11C 000095e5
	add      r0, r0, #0xdc            ; 020CF120 dc0080e2
	add      r0, r0, #0x400           ; 020CF124 010b80e2
	bl       GfxResourceFree          ; 020CF128 3ae8feeb
	ldr      r0, [r5]                 ; 020CF12C 000095e5
	add      r0, r0, #0x500           ; 020CF130 050c80e2
	strh     r4, [r0, #0x2e]          ; 020CF134 be42c0e1
.loc_020CF138:
	ldr      r0, [pc, #0x54]          ; 020CF138 54009fe5
	mov      r6, #0                   ; 020CF13C 0060a0e3
	ldr      r0, [r0]                 ; 020CF140 000090e5
	mov      r5, #0x20                ; 020CF144 2050a0e3
	add      r0, r0, #0x500           ; 020CF148 050c80e2
	strh     r6, [r0, #0x2c]          ; 020CF14C bc62c0e1
	str      r5, [sp]                 ; 020CF150 00508de5
	mov      r4, #0x18                ; 020CF154 1840a0e3
	stmib    sp, {r4, r6}             ; 020CF158 50008de9
	mov      r0, r6                   ; 020CF15C 0600a0e1
	mov      r2, r6                   ; 020CF160 0620a0e1
	mov      r3, r6                   ; 020CF164 0630a0e1
	mov      r1, #1                   ; 020CF168 0110a0e3
	bl       GfxDrawClipped           ; 020CF16C e0b8feeb
	str      r5, [sp]                 ; 020CF170 00508de5
	mov      r0, r6                   ; 020CF174 0600a0e1
	mov      r1, r6                   ; 020CF178 0610a0e1
	mov      r2, r6                   ; 020CF17C 0620a0e1
	mov      r3, r6                   ; 020CF180 0630a0e1
	stmib    sp, {r4, r6}             ; 020CF184 50008de9
	bl       GfxDrawClipped           ; 020CF188 d9b8feeb
	add      sp, sp, #0xc             ; 020CF18C 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020CF190 7880bde8
	.word    0x0223AFF0          ; 020CF194


Sub_020CF198::
; Contains a loop
; arm at 0x020CF198, 0x6C bytes
; calls: Sub_020CA4BC, PadGetPressed
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020CF198 10402de9
	sub      sp, sp, #0x10            ; 020CF19C 10d04de2
	; ptr 0x02140C5C
	ldr      ip, [pc, #0x58]          ; 020CF1A0 58c09fe5
	add      r3, sp, #0               ; 020CF1A4 00308de2
	mov      r2, #4                   ; 020CF1A8 0420a0e3
.loc_020CF1AC:
	ldrh     r0, [ip, #2]             ; 020CF1AC b200dce1
	ldrh     r1, [ip], #4             ; 020CF1B0 b410dce0
	subs     r2, r2, #1               ; 020CF1B4 012052e2
	strh     r0, [r3, #2]             ; 020CF1B8 b200c3e1
	strh     r1, [r3], #4             ; 020CF1BC b410c3e0
	bne      .loc_020CF1AC            ; 020CF1C0 f9ffff1a
	mov      r4, #1                   ; 020CF1C4 0140a0e3
	add      r0, sp, #0               ; 020CF1C8 00008de2
	mov      r1, r4                   ; 020CF1CC 0410a0e1
	bl       Sub_020CA4BC             ; 020CF1D0 b9ecffeb
	cmp      r0, #0                   ; 020CF1D4 000050e3
	addeq    sp, sp, #0x10            ; 020CF1D8 10d08d02
	moveq    r0, r4                   ; 020CF1DC 0400a001
	popeq    {r4, pc}                 ; 020CF1E0 1080bd08
	bl       PadGetPressed            ; 020CF1E4 75acfeeb
	tst      r0, #2                   ; 020CF1E8 020010e3
	moveq    r4, #0                   ; 020CF1EC 0040a003
	lsl      r0, r4, #0x10            ; 020CF1F0 0408a0e1
	asr      r0, r0, #0x10            ; 020CF1F4 4008a0e1
	add      sp, sp, #0x10            ; 020CF1F8 10d08de2
	pop      {r4, pc}                 ; 020CF1FC 1080bde8
	.word    0x02140C5C          ; 020CF200


QuestSub_020CF204::
; Leaf function (calls nothing)
; arm at 0x020CF204, 0x40 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x30]          ; 020CF204 30309fe5
	mov      r0, #0                   ; 020CF208 0000a0e3
	ldr      r2, [r3]                 ; 020CF20C 002093e5
	; func pointer
	ldr      ip, [pc, #0x28]          ; 020CF210 28c09fe5
	add      r2, r2, #0x500           ; 020CF214 052c82e2
	strh     r0, [r2, #0x2c]          ; 020CF218 bc02c2e1
	ldr      r2, [r3]                 ; 020CF21C 002093e5
	mov      r1, #4                   ; 020CF220 0410a0e3
	add      r2, r2, #0x500           ; 020CF224 052c82e2
	strh     r0, [r2, #0x2e]          ; 020CF228 be02c2e1
	ldr      r2, [r3]                 ; 020CF22C 002093e5
	add      r2, r2, #0xc8            ; 020CF230 c82082e2
	add      r2, r2, #0x400           ; 020CF234 012b82e2
	bx       ip                       ; 020CF238 1cff2fe1
	.word    0x0223AFF0          ; 020CF23C
	; func pointer -> Memset_020CA784
	.word    0x020CA784          ; 020CF240


Sub_020CF244::
; General logic (not yet identified)
; arm at 0x020CF244, 0x68 bytes
; calls: Sub_020CA888, CanvasClear, GfxResourceFree
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CF244 38402de9
	ldr      r5, [pc, #0x58]          ; 020CF248 58509fe5
	mov      r4, #0                   ; 020CF24C 0040a0e3
	ldr      r1, [r5]                 ; 020CF250 001095e5
	mov      r0, r4                   ; 020CF254 0400a0e1
	add      r1, r1, #0xc8            ; 020CF258 c81081e2
	add      r2, r1, #0x400           ; 020CF25C 012b81e2
	mov      r1, #4                   ; 020CF260 0410a0e3
	bl       Sub_020CA888             ; 020CF264 87edffeb
	ldr      r1, [r5]                 ; 020CF268 001095e5
	add      r0, r1, #0x500           ; 020CF26C 050c81e2
	ldrsh    r0, [r0, #0x2e]          ; 020CF270 fe02d0e1
	cmp      r0, #0                   ; 020CF274 000050e3
	popeq    {r3, r4, r5, pc}         ; 020CF278 3880bd08
	add      r0, r1, #0xdc            ; 020CF27C dc0081e2
	add      r0, r0, #0x400           ; 020CF280 010b80e2
	bl       CanvasClear              ; 020CF284 11e8feeb
	ldr      r0, [r5]                 ; 020CF288 000095e5
	add      r0, r0, #0xdc            ; 020CF28C dc0080e2
	add      r0, r0, #0x400           ; 020CF290 010b80e2
	bl       GfxResourceFree          ; 020CF294 dfe7feeb
	ldr      r0, [r5]                 ; 020CF298 000095e5
	add      r0, r0, #0x500           ; 020CF29C 050c80e2
	strh     r4, [r0, #0x2e]          ; 020CF2A0 be42c0e1
	pop      {r3, r4, r5, pc}         ; 020CF2A4 3880bde8
	.word    0x0223AFF0          ; 020CF2A8


Sub_020CF2AC::
; Contains a loop
; arm at 0x020CF2AC, 0x298 bytes
; calls: GfxDrawClipped, ImageLoad, Sub_02087A48, Sub_020881FC, Thunk_02088E5C, QuestDataGet, MsgCopyStringPack1Page12Slot1, CanvasDrawText ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CF2AC f04f2de9
	sub      sp, sp, #0x6c            ; 020CF2B0 6cd04de2
	ldr      r4, [pc, #0x27c]         ; 020CF2B4 7c429fe5
	ldr      r0, [r4]                 ; 020CF2B8 000094e5
	add      r0, r0, #0x500           ; 020CF2BC 050c80e2
	ldrsh    r0, [r0, #0x2c]          ; 020CF2C0 fc02d0e1
	cmp      r0, #1                   ; 020CF2C4 010050e3
	addne    sp, sp, #0x6c            ; 020CF2C8 6cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CF2CC f08fbd18
	mov      sb, #0x20                ; 020CF2D0 2090a0e3
	mov      r8, #0                   ; 020CF2D4 0080a0e3
	mov      r7, #1                   ; 020CF2D8 0170a0e3
	str      sb, [sp]                 ; 020CF2DC 00908de5
	mov      r5, #0x18                ; 020CF2E0 1850a0e3
	stmib    sp, {r5, r8}             ; 020CF2E4 20018de9
	mov      r0, r8                   ; 020CF2E8 0800a0e1
	mov      r1, r7                   ; 020CF2EC 0710a0e1
	mov      r2, r8                   ; 020CF2F0 0820a0e1
	mov      r3, r8                   ; 020CF2F4 0830a0e1
	bl       GfxDrawClipped           ; 020CF2F8 7db8feeb
	str      sb, [sp]                 ; 020CF2FC 00908de5
	mov      r0, r8                   ; 020CF300 0800a0e1
	mov      r1, r8                   ; 020CF304 0810a0e1
	mov      r2, r8                   ; 020CF308 0820a0e1
	mov      r3, r8                   ; 020CF30C 0830a0e1
	stmib    sp, {r5, r8}             ; 020CF310 20018de9
	bl       GfxDrawClipped           ; 020CF314 76b8feeb
	mov      r6, #0x3d                ; 020CF318 3d60a0e3
	mov      r0, r6                   ; 020CF31C 0600a0e1
	bl       ImageLoad                ; 020CF320 80e3feeb
	mov      r0, #0x15                ; 020CF324 1500a0e3
	mov      r5, #3                   ; 020CF328 0350a0e3
	strh     r0, [sp, #0x12]          ; 020CF32C b201cde1
	strh     r0, [sp, #0x16]          ; 020CF330 b601cde1
	mov      r0, #0x1a                ; 020CF334 1a00a0e3
	strh     r0, [sp, #0x14]          ; 020CF338 b401cde1
	strh     sb, [sp, #0x10]          ; 020CF33C b091cde1
	strh     r8, [sp, #0xe]           ; 020CF340 be80cde1
	strh     r5, [sp, #0xc]           ; 020CF344 bc50cde1
	mov      r0, #2                   ; 020CF348 0200a0e3
	str      r0, [sp]                 ; 020CF34C 00008de5
	add      r1, sp, #0x10            ; 020CF350 10108de2
	str      r1, [sp, #4]             ; 020CF354 04108de5
	add      r0, sp, #0xc             ; 020CF358 0c008de2
	str      r0, [sp, #8]             ; 020CF35C 08008de5
	mov      r0, r8                   ; 020CF360 0800a0e1
	mov      r1, r7                   ; 020CF364 0710a0e1
	mov      r2, r6                   ; 020CF368 0620a0e1
	mov      r3, r8                   ; 020CF36C 0830a0e1
	bl       Sub_02087A48             ; 020CF370 b4e1feeb
	mov      r0, r6                   ; 020CF374 0600a0e1
	bl       Sub_020881FC             ; 020CF378 9fe3feeb
	ldr      r1, [r4]                 ; 020CF37C 001094e5
	add      r0, r1, #0x500           ; 020CF380 050c81e2
	ldrsh    r0, [r0, #0x2e]          ; 020CF384 fe02d0e1
	cmp      r0, #0                   ; 020CF388 000050e3
	bne      .loc_020CF3E4            ; 020CF38C 1400001a
	add      r0, r1, #0xdc            ; 020CF390 dc0081e2
	mov      r2, #0x16                ; 020CF394 1620a0e3
	add      r1, sp, #0x3c            ; 020CF398 3c108de2
	add      r0, r0, #0x400           ; 020CF39C 010b80e2
	str      r8, [sp, #0x3c]          ; 020CF3A0 3c808de5
	str      r8, [sp, #0x40]          ; 020CF3A4 40808de5
	str      r8, [sp, #0x44]          ; 020CF3A8 44808de5
	str      r7, [sp, #0x48]          ; 020CF3AC 48708de5
	str      r7, [sp, #0x4c]          ; 020CF3B0 4c708de5
	str      r5, [sp, #0x50]          ; 020CF3B4 50508de5
	str      r7, [sp, #0x58]          ; 020CF3B8 58708de5
	str      r8, [sp, #0x54]          ; 020CF3BC 54808de5
	strh     sb, [sp, #0x5c]          ; 020CF3C0 bc95cde1
	strh     r2, [sp, #0x5e]          ; 020CF3C4 be25cde1
	strh     r8, [sp, #0x60]          ; 020CF3C8 b086cde1
	strh     r8, [sp, #0x62]          ; 020CF3CC b286cde1
	strh     r8, [sp, #0x64]          ; 020CF3D0 b486cde1
	bl       Thunk_02088E5C           ; 020CF3D4 a0e6feeb
	ldr      r0, [r4]                 ; 020CF3D8 000094e5
	add      r0, r0, #0x500           ; 020CF3DC 050c80e2
	strh     r7, [r0, #0x2e]          ; 020CF3E0 be72c0e1
.loc_020CF3E4:
	ldr      r5, [pc, #0x14c]         ; 020CF3E4 4c519fe5
	ldr      r2, [r5]                 ; 020CF3E8 002095e5
	add      r0, r2, #0x300           ; 020CF3EC 030c82e2
	ldrsh    r1, [r0, #0x2c]          ; 020CF3F0 fc12d0e1
	ldrsh    r0, [r0, #0x2e]          ; 020CF3F4 fe02d0e1
	add      r0, r1, r0               ; 020CF3F8 000081e0
	add      r0, r2, r0, lsl #1       ; 020CF3FC 800082e0
	add      r0, r0, #0x500           ; 020CF400 050c80e2
	ldrsh    r0, [r0, #0x30]          ; 020CF404 f003d0e1
	bl       QuestDataGet             ; 020CF408 d21a00eb
	mov      sl, #0                   ; 020CF40C 00a0a0e3
	ldr      r8, [pc, #0x124]         ; 020CF410 24819fe5
	mov      sb, r0                   ; 020CF414 0090a0e1
	mvn      r7, #0                   ; 020CF418 0070e0e3
	mov      r6, #0x26                ; 020CF41C 2660a0e3
	mov      fp, sl                   ; 020CF420 0ab0a0e1
.loc_020CF424:
	add      r0, sb, sl, lsl #2       ; 020CF424 0a0189e0
	ldr      r0, [r0, #8]             ; 020CF428 080090e5
	cmp      r0, #0                   ; 020CF42C 000050e3
	blt      .loc_020CF468            ; 020CF430 0c0000ba
	mov      r1, r8                   ; 020CF434 0810a0e1
	bl       MsgCopyStringPack1Page12Slot1 ; 020CF438 2ff3ffeb
	ldr      r1, [r5]                 ; 020CF43C 001095e5
	lsl      r0, sl, #5               ; 020CF440 8a02a0e1
	add      r4, r1, #0xdc            ; 020CF444 dc4081e2
	add      r2, r0, #0x18            ; 020CF448 182080e2
	mov      r1, r6                   ; 020CF44C 0610a0e1
	add      r0, r4, #0x400           ; 020CF450 010b84e2
	mov      r3, fp                   ; 020CF454 0b30a0e1
	stm      sp, {r7, r8}             ; 020CF458 80018de8
	bl       CanvasDrawText           ; 020CF45C 86e7feeb
	add      r0, r4, #0x400           ; 020CF460 010b84e2
	bl       CanvasUpload             ; 020CF464 8ee7feeb
.loc_020CF468:
	add      r0, sl, #1               ; 020CF468 01008ae2
	lsl      r0, r0, #0x10            ; 020CF46C 0008a0e1
	asr      sl, r0, #0x10            ; 020CF470 40a8a0e1
	cmp      sl, #4                   ; 020CF474 04005ae3
	blt      .loc_020CF424            ; 020CF478 e9ffffba
	mov      r6, #0                   ; 020CF47C 0060a0e3
	mov      r3, #0x61                ; 020CF480 6130a0e3
	mov      r2, #0x20                ; 020CF484 2020a0e3
	mov      r1, #0x80                ; 020CF488 8010a0e3
	mov      r0, #0x10                ; 020CF48C 1000a0e3
	str      r3, [sp, #0x18]          ; 020CF490 18308de5
	strb     r2, [sp, #0x30]          ; 020CF494 3020cde5
	str      r1, [sp, #0x1c]          ; 020CF498 1c108de5
	strb     r6, [sp, #0x31]          ; 020CF49C 3160cde5
	str      r0, [sp, #0x20]          ; 020CF4A0 20008de5
	add      r5, sp, #0x18            ; 020CF4A4 18508de2
	str      r6, [sp]                 ; 020CF4A8 00608de5
	ldr      r7, [pc, #0x84]          ; 020CF4AC 84709fe5
	str      r5, [sp, #4]             ; 020CF4B0 04508de5
	ldr      r0, [r7]                 ; 020CF4B4 000097e5
	ldr      r1, [pc, #0x80]          ; 020CF4B8 80109fe5
	add      r0, r0, #0xc8            ; 020CF4BC c80080e2
	mov      r2, r6                   ; 020CF4C0 0620a0e1
	add      r0, r0, #0x400           ; 020CF4C4 010b80e2
	mov      r3, #4                   ; 020CF4C8 0430a0e3
	bl       Sub_020CA7D4             ; 020CF4CC c0ecffeb
	ldr      r0, [r7]                 ; 020CF4D0 000097e5
	mov      r4, #1                   ; 020CF4D4 0140a0e3
	add      r0, r0, #0xc8            ; 020CF4D8 c80080e2
	mov      r1, r4                   ; 020CF4DC 0410a0e1
	add      r0, r0, #0x400           ; 020CF4E0 010b80e2
	bl       Sub_020CA930             ; 020CF4E4 11edffeb
	mov      r1, #8                   ; 020CF4E8 0810a0e3
	mov      r0, #0xa8                ; 020CF4EC a800a0e3
	str      r1, [sp, #0x1c]          ; 020CF4F0 1c108de5
	str      r0, [sp, #0x20]          ; 020CF4F4 20008de5
	str      r6, [sp]                 ; 020CF4F8 00608de5
	str      r5, [sp, #4]             ; 020CF4FC 04508de5
	ldr      r0, [r7]                 ; 020CF500 000097e5
	mov      r2, r6                   ; 020CF504 0620a0e1
	add      r0, r0, #0xcc            ; 020CF508 cc0080e2
	add      r0, r0, #0x400           ; 020CF50C 010b80e2
	rsb      r1, r4, #0x710           ; 020CF510 711e64e2
	mov      r3, #5                   ; 020CF514 0530a0e3
	bl       Sub_020CA7D4             ; 020CF518 adecffeb
	ldr      r0, [r7]                 ; 020CF51C 000097e5
	add      r0, r0, #0x500           ; 020CF520 050c80e2
	ldrsh    r1, [r0, #0x2c]          ; 020CF524 fc12d0e1
	add      r1, r1, #1               ; 020CF528 011081e2
	strh     r1, [r0, #0x2c]          ; 020CF52C bc12c0e1
	add      sp, sp, #0x6c            ; 020CF530 6cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CF534 f08fbde8
	.word    0x0223AFF0          ; 020CF538
	.word    0x0223B35C          ; 020CF53C
	.word    0x00000BA7          ; 020CF540


EvolutionGetLine::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CF544, 0x1C bytes
; called from 12 known site(s)
	.arm
	cmp      r0, #0x23                ; 020CF544 230050e3
	; ptr 0x0215AB08
	ldrlo    r2, [pc, #0xc]           ; 020CF548 0c209f35
	movhs    r0, #0                   ; 020CF54C 0000a023
	movlo    r1, #0x18                ; 020CF550 1810a033
	mlalo    r0, r1, r0, r2           ; 020CF554 91202030
	bx       lr                       ; 020CF558 1eff2fe1
	.word    0x0215AB08          ; 020CF55C


Sub_020CF560::
; Uses multiply instructions
; Contains a loop
; arm at 0x020CF560, 0xA0 bytes
; calls: EvolutionGetLine
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020CF560 70402de9
	movs     r5, r1                   ; 020CF564 0150b0e1
	mov      r4, r2                   ; 020CF568 0240a0e1
	bmi      .loc_020CF578            ; 020CF56C 0100004a
	cmp      r5, #5                   ; 020CF570 050055e3
	blt      .loc_020CF580            ; 020CF574 010000ba
.loc_020CF578:
	mov      r0, #0                   ; 020CF578 0000a0e3
	pop      {r4, r5, r6, pc}         ; 020CF57C 7080bde8
.loc_020CF580:
	cmp      r4, #6                   ; 020CF580 060054e3
	movhs    r0, #0                   ; 020CF584 0000a023
	pophs    {r4, r5, r6, pc}         ; 020CF588 7080bd28
	bl       EvolutionGetLine         ; 020CF58C ecffffeb
	cmp      r0, #0                   ; 020CF590 000050e3
	ldrne    r2, [r0]                 ; 020CF594 00209015
	cmpne    r2, #0                   ; 020CF598 00005213
	moveq    r0, #0                   ; 020CF59C 0000a003
	popeq    {r4, r5, r6, pc}         ; 020CF5A0 7080bd08
	ldrsb    r3, [r2, #2]             ; 020CF5A4 d230d2e1
	mov      r1, #0                   ; 020CF5A8 0010a0e3
	sub      r0, r1, #1               ; 020CF5AC 010041e2
	cmp      r3, r0                   ; 020CF5B0 000053e1
	beq      .loc_020CF5F8            ; 020CF5B4 0f00000a
	mov      r3, #0xc                 ; 020CF5B8 0c30a0e3
	mvn      ip, #0                   ; 020CF5BC 00c0e0e3
	mov      lr, r3                   ; 020CF5C0 03e0a0e1
.loc_020CF5C4:
	mul      r0, r1, lr               ; 020CF5C4 910e00e0
	ldrsb    r6, [r2, r0]             ; 020CF5C8 d06092e1
	add      r0, r2, r0               ; 020CF5CC 000082e0
	cmp      r5, r6                   ; 020CF5D0 060055e1
	bne      .loc_020CF5E4            ; 020CF5D4 0200001a
	ldrsb    r6, [r0, #1]             ; 020CF5D8 d160d0e1
	cmp      r4, r6                   ; 020CF5DC 060054e1
	popeq    {r4, r5, r6, pc}         ; 020CF5E0 7080bd08
.loc_020CF5E4:
	add      r1, r1, #1               ; 020CF5E4 011081e2
	mla      r0, r1, r3, r2           ; 020CF5E8 912320e0
	ldrsb    r0, [r0, #2]             ; 020CF5EC d200d0e1
	cmp      r0, ip                   ; 020CF5F0 0c0050e1
	bne      .loc_020CF5C4            ; 020CF5F4 f2ffff1a
.loc_020CF5F8:
	mov      r0, #0                   ; 020CF5F8 0000a0e3
	pop      {r4, r5, r6, pc}         ; 020CF5FC 7080bde8


Sub_020CF600::
; Contains a loop
; arm at 0x020CF600, 0x140 bytes
; calls: Sub_020CF560
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020CF600 f0412de9
	mov      r5, r1                   ; 020CF604 0150a0e1
	ldrh     r1, [r5, #0xa]           ; 020CF608 ba10d5e1
	mov      r6, r0                   ; 020CF60C 0060a0e1
	mov      r4, r2                   ; 020CF610 0240a0e1
	tst      r1, #0x1f                ; 020CF614 1f0011e3
	beq      .loc_020CF66C            ; 020CF618 1300000a
	mov      r7, #1                   ; 020CF61C 0170a0e3
	mov      r8, #0                   ; 020CF620 0080a0e3
.loc_020CF624:
	ldrh     r0, [r5, #0xa]           ; 020CF624 ba00d5e1
	tst      r0, r7                   ; 020CF628 070010e1
	beq      .loc_020CF65C            ; 020CF62C 0a00000a
	ldrsb    r2, [r5, #1]             ; 020CF630 d120d5e1
	mov      r0, r6                   ; 020CF634 0600a0e1
	mov      r1, r8                   ; 020CF638 0810a0e1
	sub      r2, r2, #1               ; 020CF63C 012042e2
	bl       Sub_020CF560             ; 020CF640 c6ffffeb
	cmp      r0, #0                   ; 020CF644 000050e3
	beq      .loc_020CF65C            ; 020CF648 0300000a
	cmp      r4, #0                   ; 020CF64C 000054e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020CF650 f081bd08
	cmp      r4, r0                   ; 020CF654 000054e1
	popne    {r4, r5, r6, r7, r8, pc} ; 020CF658 f081bd18
.loc_020CF65C:
	add      r8, r8, #1               ; 020CF65C 018088e2
	cmp      r8, #5                   ; 020CF660 050058e3
	lsl      r7, r7, #1               ; 020CF664 8770a0e1
	blt      .loc_020CF624            ; 020CF668 edffffba
.loc_020CF66C:
	ldrh     r0, [r5, #0xa]           ; 020CF66C ba00d5e1
	tst      r0, #0x800               ; 020CF670 020b10e3
	beq      .loc_020CF6A4            ; 020CF674 0a00000a
	ldrsb    r1, [r5]                 ; 020CF678 d010d5e1
	ldrsb    r2, [r5, #1]             ; 020CF67C d120d5e1
	mov      r0, r6                   ; 020CF680 0600a0e1
	add      r1, r1, #1               ; 020CF684 011081e2
	bl       Sub_020CF560             ; 020CF688 b4ffffeb
	cmp      r0, #0                   ; 020CF68C 000050e3
	beq      .loc_020CF6A4            ; 020CF690 0300000a
	cmp      r4, #0                   ; 020CF694 000054e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020CF698 f081bd08
	cmp      r4, r0                   ; 020CF69C 000054e1
	popne    {r4, r5, r6, r7, r8, pc} ; 020CF6A0 f081bd18
.loc_020CF6A4:
	ldrh     r0, [r5, #0xa]           ; 020CF6A4 ba00d5e1
	tst      r0, #0x3e0               ; 020CF6A8 3e0e10e3
	beq      .loc_020CF700            ; 020CF6AC 1300000a
	mov      r7, #0x20                ; 020CF6B0 2070a0e3
	mov      r8, #0                   ; 020CF6B4 0080a0e3
.loc_020CF6B8:
	ldrh     r0, [r5, #0xa]           ; 020CF6B8 ba00d5e1
	tst      r0, r7                   ; 020CF6BC 070010e1
	beq      .loc_020CF6F0            ; 020CF6C0 0a00000a
	ldrsb    r2, [r5, #1]             ; 020CF6C4 d120d5e1
	mov      r0, r6                   ; 020CF6C8 0600a0e1
	mov      r1, r8                   ; 020CF6CC 0810a0e1
	add      r2, r2, #1               ; 020CF6D0 012082e2
	bl       Sub_020CF560             ; 020CF6D4 a1ffffeb
	cmp      r0, #0                   ; 020CF6D8 000050e3
	beq      .loc_020CF6F0            ; 020CF6DC 0300000a
	cmp      r4, #0                   ; 020CF6E0 000054e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020CF6E4 f081bd08
	cmp      r4, r0                   ; 020CF6E8 000054e1
	popne    {r4, r5, r6, r7, r8, pc} ; 020CF6EC f081bd18
.loc_020CF6F0:
	add      r8, r8, #1               ; 020CF6F0 018088e2
	cmp      r8, #5                   ; 020CF6F4 050058e3
	lsl      r7, r7, #1               ; 020CF6F8 8770a0e1
	blt      .loc_020CF6B8            ; 020CF6FC edffffba
.loc_020CF700:
	ldrh     r0, [r5, #0xa]           ; 020CF700 ba00d5e1
	tst      r0, #0x400               ; 020CF704 010b10e3
	beq      .loc_020CF738            ; 020CF708 0a00000a
	ldrsb    r1, [r5]                 ; 020CF70C d010d5e1
	ldrsb    r2, [r5, #1]             ; 020CF710 d120d5e1
	mov      r0, r6                   ; 020CF714 0600a0e1
	sub      r1, r1, #1               ; 020CF718 011041e2
	bl       Sub_020CF560             ; 020CF71C 8fffffeb
	cmp      r0, #0                   ; 020CF720 000050e3
	beq      .loc_020CF738            ; 020CF724 0300000a
	cmp      r4, #0                   ; 020CF728 000054e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020CF72C f081bd08
	cmp      r4, r0                   ; 020CF730 000054e1
	popne    {r4, r5, r6, r7, r8, pc} ; 020CF734 f081bd18
.loc_020CF738:
	mov      r0, #0                   ; 020CF738 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020CF73C f081bde8


Sub_020CF740::
; General logic (not yet identified)
; arm at 0x020CF740, 0x28 bytes
; calls: Sub_0201981C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020CF740 08402de9
	cmp      r0, #0                   ; 020CF744 000050e3
	moveq    r0, #0                   ; 020CF748 0000a003
	popeq    {r3, pc}                 ; 020CF74C 0880bd08
	ldrh     r1, [r0, #0xa]           ; 020CF750 ba10d0e1
	ldr      r0, [pc, #8]             ; 020CF754 08009fe5
	and      r0, r1, r0               ; 020CF758 000001e0
	bl       Sub_0201981C             ; 020CF75C 2e28fdeb
	pop      {r3, pc}                 ; 020CF760 0880bde8
	.word    0x00000FFF          ; 020CF764


Sub_020CF768::
; Leaf function (calls nothing)
; arm at 0x020CF768, 0x44 bytes
; called from 4 known site(s)
	.arm
	cmp      r0, #1                   ; 020CF768 010050e3
	moveq    r0, #0                   ; 020CF76C 0000a003
	bxeq     lr                       ; 020CF770 1eff2f01
	cmp      r0, #0x64                ; 020CF774 640050e3
	ldreq    r0, [pc, #0x24]          ; 020CF778 24009f05
	bxeq     lr                       ; 020CF77C 1eff2f01
	cmp      r0, #1                   ; 020CF780 010050e3
	blt      .loc_020CF790            ; 020CF784 010000ba
	cmp      r0, #0x64                ; 020CF788 640050e3
	ble      .loc_020CF798            ; 020CF78C 010000da
.loc_020CF790:
	mov      r0, #0                   ; 020CF790 0000a0e3
	bx       lr                       ; 020CF794 1eff2fe1
.loc_020CF798:
	; ptr 0x0214229C
	ldr      r1, [pc, #8]             ; 020CF798 08109fe5
	ldr      r0, [r1, r0, lsl #2]     ; 020CF79C 000191e7
	bx       lr                       ; 020CF7A0 1eff2fe1
	.word    0x000F423F          ; 020CF7A4
	.word    0x0214229C          ; 020CF7A8


DigimonSub_020CF7AC::
; References strings: "fffffdjegffdfjfefdgfjffdgffjedffefjd"
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CF7AC, 0x2C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #6                   ; 020CF7AC 060050e3
	movhs    r0, #0                   ; 020CF7B0 0000a023
	bxhs     lr                       ; 020CF7B4 1eff2f21
	cmp      r1, #6                   ; 020CF7B8 060051e3
	; string "fffffdjegffdfjfefdgfjffdgffjedffefjd"
	ldrlo    r3, [pc, #0x10]          ; 020CF7BC 10309f35
	movhs    r0, #0                   ; 020CF7C0 0000a023
	movlo    r2, #6                   ; 020CF7C4 0620a033
	mlalo    r2, r0, r2, r3           ; 020CF7C8 90322230
	ldrblo   r0, [r1, r2]             ; 020CF7CC 0200d137
	bx       lr                       ; 020CF7D0 1eff2fe1
	; ptr to string "fffffdjegffdfjfefdgfjffdgffjedffefjd"
	.word    0x02142233          ; 020CF7D4


DigimonSub_020CF7D8::
; References strings: "WWSSSdZVSRQdVZRQSdXVUQQdYVRUPdVXQQUdffff"
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CF7D8, 0x2C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #6                   ; 020CF7D8 060050e3
	movhs    r0, #0                   ; 020CF7DC 0000a023
	bxhs     lr                       ; 020CF7E0 1eff2f21
	cmp      r1, #6                   ; 020CF7E4 060051e3
	; string "WWSSSdZVSRQdVZRQSdXVUQQdYVRUPdVXQQUdfffffdjegffd"
	ldrlo    r3, [pc, #0x10]          ; 020CF7E8 10309f35
	movhs    r0, #0                   ; 020CF7EC 0000a023
	movlo    r2, #6                   ; 020CF7F0 0620a033
	mlalo    r2, r0, r2, r3           ; 020CF7F4 90322230
	ldrblo   r0, [r1, r2]             ; 020CF7F8 0200d137
	bx       lr                       ; 020CF7FC 1eff2fe1
	; ptr to string "WWSSSdZVSRQdVZRQSdXVUQQdYVRUPdVXQQUdfffffdjegffd"
	.word    0x0214220F          ; 020CF800


DigimonSub_020CF804::
; Leaf function (calls nothing)
; arm at 0x020CF804, 0x18 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #7                   ; 020CF804 070050e3
	; ptr 0x021421E4
	ldrlo    r1, [pc, #8]             ; 020CF808 08109f35
	movhs    r0, #0                   ; 020CF80C 0000a023
	ldrblo   r0, [r1, r0]             ; 020CF810 0000d137
	bx       lr                       ; 020CF814 1eff2fe1
	.word    0x021421E4          ; 020CF818


DigimonSub_020CF81C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CF81C, 0x2C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #6                   ; 020CF81C 060050e3
	movhs    r0, #0                   ; 020CF820 0000a023
	bxhs     lr                       ; 020CF824 1eff2f21
	cmp      r1, #6                   ; 020CF828 060051e3
	; ptr 0x021421EB
	ldrlo    r3, [pc, #0x10]          ; 020CF82C 10309f35
	movhs    r0, #0                   ; 020CF830 0000a023
	movlo    r2, #6                   ; 020CF834 0620a033
	mlalo    r2, r0, r2, r3           ; 020CF838 90322230
	ldrblo   r0, [r1, r2]             ; 020CF83C 0200d137
	bx       lr                       ; 020CF840 1eff2fe1
	.word    0x021421EB          ; 020CF844


DigimonSub_020CF848::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020CF848, 0x2C bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #6                   ; 020CF848 060050e3
	movhs    r0, #0                   ; 020CF84C 0000a023
	bxhs     lr                       ; 020CF850 1eff2f21
	cmp      r1, #6                   ; 020CF854 060051e3
	; ptr 0x02142258
	ldrlo    r3, [pc, #0x10]          ; 020CF858 10309f35
	movhs    r0, #0                   ; 020CF85C 0000a023
	movlo    r2, #0xc                 ; 020CF860 0c20a033
	mlalo    r2, r0, r2, r3           ; 020CF864 90322230
	addlo    r0, r2, r1, lsl #1       ; 020CF868 81008230
	bx       lr                       ; 020CF86C 1eff2fe1
	.word    0x02142258          ; 020CF870


MenuQuestInfoStart::
; Contains a loop
; arm at 0x020CF874, 0x170 bytes
; calls: MenuSub_020D5AA0, UiBackgroundLoad, MenuSub_020D5AFC, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020D5AEC, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020CF874 70402de9
	sub      sp, sp, #8               ; 020CF878 08d04de2
	mov      r6, r0                   ; 020CF87C 0060a0e1
	mov      r5, #0                   ; 020CF880 0050a0e3
	ldr      r1, [r6, #0x8c]          ; 020CF884 8c1096e5
	mov      r0, r5                   ; 020CF888 0500a0e1
	str      r5, [r1, #0x1d4]         ; 020CF88C d45181e5
	bl       MenuSub_020D5AA0         ; 020CF890 821800eb
	mov      r1, r0                   ; 020CF894 0010a0e1
	mov      r0, r6                   ; 020CF898 0600a0e1
	mov      r2, #1                   ; 020CF89C 0120a0e3
	bl       UiBackgroundLoad         ; 020CF8A0 6ae1ffeb
	mvn      r4, #0                   ; 020CF8A4 0040e0e3
.loc_020CF8A8:
	mov      r0, r5                   ; 020CF8A8 0500a0e1
	bl       MenuSub_020D5AFC         ; 020CF8AC 921800eb
	str      r4, [sp]                 ; 020CF8B0 00408de5
	str      r4, [sp, #4]             ; 020CF8B4 04408de5
	ldr      r1, [r6, #0x20]          ; 020CF8B8 201096e5
	ldr      r2, [r6, #0x24]          ; 020CF8BC 242096e5
	ldr      r3, [r6, #0x28]          ; 020CF8C0 283096e5
	lsl      r1, r1, #0x10            ; 020CF8C4 0118a0e1
	lsl      r2, r2, #0x10            ; 020CF8C8 0228a0e1
	lsl      r3, r3, #0x10            ; 020CF8CC 0338a0e1
	asr      r1, r1, #0x10            ; 020CF8D0 4118a0e1
	asr      r2, r2, #0x10            ; 020CF8D4 4228a0e1
	asr      r3, r3, #0x10            ; 020CF8D8 4338a0e1
	bl       ResourceLoadFromTemplate ; 020CF8DC d2a1ffeb
	add      r0, r5, #1               ; 020CF8E0 010085e2
	lsl      r0, r0, #0x10            ; 020CF8E4 0008a0e1
	asr      r5, r0, #0x10            ; 020CF8E8 4058a0e1
	cmp      r5, #5                   ; 020CF8EC 050055e3
	blt      .loc_020CF8A8            ; 020CF8F0 ecffffba
	mov      r4, #0                   ; 020CF8F4 0040a0e3
	mov      r0, r4                   ; 020CF8F8 0400a0e1
	bl       ResourceRefAcquire       ; 020CF8FC 0ae5feeb
.loc_020CF900:
	mov      r0, r4                   ; 020CF900 0400a0e1
	bl       MenuSub_020D5AEC         ; 020CF904 781800eb
	ldr      r2, [r6, #0x28]          ; 020CF908 282096e5
	mov      r1, r0                   ; 020CF90C 0010a0e1
	lsl      r0, r2, #0x10            ; 020CF910 0208a0e1
	asr      r0, r0, #0x10            ; 020CF914 4008a0e1
	str      r0, [sp]                 ; 020CF918 00008de5
	ldr      r0, [r6, #0x24]          ; 020CF91C 240096e5
	ldr      r5, [r6, #0x8c]          ; 020CF920 8c5096e5
	ldr      r2, [r6, #0x20]          ; 020CF924 202096e5
	sub      r0, r0, #1               ; 020CF928 010040e2
	lsl      r2, r2, #0x10            ; 020CF92C 0228a0e1
	lsl      r3, r0, #0x10            ; 020CF930 0038a0e1
	ldr      r0, [r5, r4, lsl #2]     ; 020CF934 040195e7
	asr      r2, r2, #0x10            ; 020CF938 4228a0e1
	asr      r3, r3, #0x10            ; 020CF93C 4338a0e1
	bl       CanvasCreateFromTemplate ; 020CF940 76a2ffeb
	ldr      r0, [r6, #0x8c]          ; 020CF944 8c0096e5
	ldr      r0, [r0, r4, lsl #2]     ; 020CF948 040190e7
	bl       CanvasClear              ; 020CF94C 5fe6feeb
	add      r0, r4, #1               ; 020CF950 010084e2
	lsl      r0, r0, #0x10            ; 020CF954 0008a0e1
	asr      r4, r0, #0x10            ; 020CF958 4048a0e1
	cmp      r4, #5                   ; 020CF95C 050054e3
	blt      .loc_020CF900            ; 020CF960 e6ffffba
	mov      r4, #0                   ; 020CF964 0040a0e3
	mov      r0, r6                   ; 020CF968 0600a0e1
	mov      r1, r4                   ; 020CF96C 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020CF970 75dcffeb
	mov      r0, r4                   ; 020CF974 0400a0e1
	bl       MenuSub_020D5AB4         ; 020CF978 4d1800eb
	mov      r1, r0                   ; 020CF97C 0010a0e1
	mov      r0, r6                   ; 020CF980 0600a0e1
	mov      r2, #5                   ; 020CF984 0520a0e3
	bl       UiCreateObjects          ; 020CF988 e4dcffeb
	bl       MsgAllocSlot             ; 020CF98C 0d58ffeb
	ldr      r2, [r6, #0x8c]          ; 020CF990 8c2096e5
	mov      r3, r4                   ; 020CF994 0430a0e1
	str      r0, [r2, #0x18c]         ; 020CF998 8c0182e5
	ldr      r0, [r6, #0x8c]          ; 020CF99C 8c0096e5
	mov      r4, #0xc                 ; 020CF9A0 0c40a0e3
	ldr      r0, [r0, #0x18c]         ; 020CF9A4 8c0190e5
	mov      r1, #1                   ; 020CF9A8 0110a0e3
	mov      r2, r4                   ; 020CF9AC 0420a0e1
	bl       MsgLoadPack              ; 020CF9B0 2857ffeb
	bl       QuestDataOpen            ; 020CF9B4 431900eb
	bl       QuestFindActive          ; 020CF9B8 6c1900eb
	sub      r1, r4, #0xd             ; 020CF9BC 0d1044e2
	cmp      r0, r1                   ; 020CF9C0 010050e1
	moveq    r0, r1                   ; 020CF9C4 0100a001
	ldr      r1, [r6, #0x8c]          ; 020CF9C8 8c1096e5
	add      r1, r1, #0x200           ; 020CF9CC 021c81e2
	strh     r0, [r1, #0x18]          ; 020CF9D0 b801c1e1
	mov      r0, r6                   ; 020CF9D4 0600a0e1
	bl       MenuSub_020CFA58         ; 020CF9D8 1e0000eb
	add      sp, sp, #8               ; 020CF9DC 08d08de2
	pop      {r4, r5, r6, pc}         ; 020CF9E0 7080bde8


MenuQuestInfoUpdate::
; Thunk/veneer: forwards control to another routine
; arm at 0x020CF9E4, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020CF9E4 00c09fe5
	bx       ip                       ; 020CF9E8 1cff2fe1
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020CF9EC


MenuQuestInfoEnd::
; Contains a loop
; arm at 0x020CF9F0, 0x68 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, UiBackgroundFree, MsgFreeSlot, QuestDataClose
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CF9F0 38402de9
	bl       TaskGetCurrent           ; 020CF9F4 d1a5feeb
	mov      r5, r0                   ; 020CF9F8 0050a0e1
	mov      r4, #0                   ; 020CF9FC 0040a0e3
.loc_020CFA00:
	ldr      r0, [r5, #0x8c]          ; 020CFA00 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020CFA04 040190e7
	bl       CanvasFree               ; 020CFA08 3ea2ffeb
	add      r0, r4, #1               ; 020CFA0C 010084e2
	lsl      r0, r0, #0x10            ; 020CFA10 0008a0e1
	asr      r4, r0, #0x10            ; 020CFA14 4048a0e1
	cmp      r4, #5                   ; 020CFA18 050054e3
	blt      .loc_020CFA00            ; 020CFA1C f7ffffba
	mov      r0, #0                   ; 020CFA20 0000a0e3
	bl       ResourceRefRelease       ; 020CFA24 dee4feeb
	mov      r4, #1                   ; 020CFA28 0140a0e3
	mov      r0, r5                   ; 020CFA2C 0500a0e1
	mov      r1, r4                   ; 020CFA30 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020CFA34 44dcffeb
	mov      r0, r5                   ; 020CFA38 0500a0e1
	mov      r1, r4                   ; 020CFA3C 0410a0e1
	bl       UiBackgroundFree         ; 020CFA40 2de1ffeb
	ldr      r0, [r5, #0x8c]          ; 020CFA44 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020CFA48 8c0190e5
	bl       MsgFreeSlot              ; 020CFA4C 7157ffeb
	bl       QuestDataClose           ; 020CFA50 2b1900eb
	pop      {r3, r4, r5, pc}         ; 020CFA54 3880bde8


MenuSub_020CFA58::
; Contains a loop
; arm at 0x020CFA58, 0x254 bytes
; calls: QuestDataGet, EventFlagTest, UiMsgSlotGetString, CanvasDrawText, CanvasUpload, ObjFlagsSet, ObjFlagsClear, ObjSetAnim
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CFA58 f84f2de9
	sub      sp, sp, #8               ; 020CFA5C 08d04de2
	mov      sl, r0                   ; 020CFA60 00a0a0e1
	ldr      r0, [sl, #0x8c]          ; 020CFA64 8c009ae5
	mvn      r4, #0                   ; 020CFA68 0040e0e3
	add      r0, r0, #0x200           ; 020CFA6C 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020CFA70 f801d0e1
	cmp      r0, r4                   ; 020CFA74 040050e1
	addeq    sp, sp, #8               ; 020CFA78 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CFA7C f88fbd08
	bl       QuestDataGet             ; 020CFA80 341900eb
	mov      r5, r0                   ; 020CFA84 0050a0e1
	ldr      r0, [r5, #0x38]          ; 020CFA88 380095e5
	bl       EventFlagTest            ; 020CFA8C 9275ffeb
	mov      r8, #0                   ; 020CFA90 0080a0e3
	ldr      r2, [r5, #4]             ; 020CFA94 042095e5
	mov      r0, sl                   ; 020CFA98 0a00a0e1
	mov      r1, r8                   ; 020CFA9C 0810a0e1
	bl       UiMsgSlotGetString       ; 020CFAA0 a7e1ffeb
	ldr      r2, [sl, #0x8c]          ; 020CFAA4 8c209ae5
	mov      r1, r8                   ; 020CFAA8 0810a0e1
	ldr      r6, [r2]                 ; 020CFAAC 006092e5
	mov      r2, r8                   ; 020CFAB0 0820a0e1
	str      r4, [sp]                 ; 020CFAB4 00408de5
	str      r0, [sp, #4]             ; 020CFAB8 04008de5
	mov      r0, r6                   ; 020CFABC 0600a0e1
	mov      r3, r8                   ; 020CFAC0 0830a0e1
	bl       CanvasDrawText           ; 020CFAC4 ece5feeb
	mov      r0, r6                   ; 020CFAC8 0600a0e1
	bl       CanvasUpload             ; 020CFACC f4e5feeb
	mov      r1, r8                   ; 020CFAD0 0810a0e1
.loc_020CFAD4:
	add      r0, r5, r1, lsl #2       ; 020CFAD4 010185e0
	ldr      r0, [r0, #0xe8]          ; 020CFAD8 e80090e5
	cmp      r0, #0                   ; 020CFADC 000050e3
	addgt    r0, r8, #1               ; 020CFAE0 010088c2
	lslgt    r0, r0, #0x10            ; 020CFAE4 0008a0c1
	asrgt    r8, r0, #0x10            ; 020CFAE8 4088a0c1
	add      r0, r1, #1               ; 020CFAEC 010081e2
	lsl      r0, r0, #0x10            ; 020CFAF0 0008a0e1
	asr      r1, r0, #0x10            ; 020CFAF4 4018a0e1
	cmp      r1, #8                   ; 020CFAF8 080051e3
	blt      .loc_020CFAD4            ; 020CFAFC f4ffffba
	mov      r4, #0                   ; 020CFB00 0040a0e3
	mov      r6, r4                   ; 020CFB04 0460a0e1
.loc_020CFB08:
	add      r0, r5, r6, lsl #2       ; 020CFB08 060185e0
	ldr      r0, [r0, #0xe8]          ; 020CFB0C e80090e5
	cmp      r0, #0                   ; 020CFB10 000050e3
	ble      .loc_020CFB28            ; 020CFB14 030000da
	bl       EventFlagTest            ; 020CFB18 6f75ffeb
	cmp      r0, #0                   ; 020CFB1C 000050e3
	moveq    r4, #1                   ; 020CFB20 0140a003
	beq      .loc_020CFB3C            ; 020CFB24 0400000a
.loc_020CFB28:
	add      r0, r6, #1               ; 020CFB28 010086e2
	lsl      r0, r0, #0x10            ; 020CFB2C 0008a0e1
	asr      r6, r0, #0x10            ; 020CFB30 4068a0e1
	cmp      r6, #8                   ; 020CFB34 080056e3
	blt      .loc_020CFB08            ; 020CFB38 f2ffffba
.loc_020CFB3C:
	cmp      r4, #1                   ; 020CFB3C 010054e3
	bne      .loc_020CFB94            ; 020CFB40 1300001a
	add      r0, r5, r6               ; 020CFB44 060085e0
	ldrsb    r1, [r0, #0xc0]          ; 020CFB48 d01cd0e1
	mov      r8, #0                   ; 020CFB4C 0080a0e3
	mov      r2, r8                   ; 020CFB50 0820a0e1
.loc_020CFB54:
	add      r0, r5, r2, lsl #2       ; 020CFB54 020185e0
	ldr      r0, [r0, #0xe8]          ; 020CFB58 e80090e5
	cmp      r0, #0                   ; 020CFB5C 000050e3
	ble      .loc_020CFB7C            ; 020CFB60 050000da
	add      r0, r5, r2               ; 020CFB64 020085e0
	ldrsb    r0, [r0, #0xc0]          ; 020CFB68 d00cd0e1
	cmp      r0, r1                   ; 020CFB6C 010050e1
	addle    r0, r8, #1               ; 020CFB70 010088d2
	lslle    r0, r0, #0x10            ; 020CFB74 0008a0d1
	asrle    r8, r0, #0x10            ; 020CFB78 4088a0d1
.loc_020CFB7C:
	add      r0, r2, #1               ; 020CFB7C 010082e2
	lsl      r0, r0, #0x10            ; 020CFB80 0008a0e1
	asr      r2, r0, #0x10            ; 020CFB84 4028a0e1
	cmp      r2, #8                   ; 020CFB88 080052e3
	blt      .loc_020CFB54            ; 020CFB8C f0ffffba
	b        .loc_020CFB94            ; 020CFB90 ffffffea
.loc_020CFB94:
	cmp      r8, #4                   ; 020CFB94 040058e3
	subge    r0, r8, #4               ; 020CFB98 040048a2
	movlt    r6, #0                   ; 020CFB9C 0060a0b3
	lslge    r0, r0, #0x10            ; 020CFBA0 0008a0a1
	asrge    r6, r0, #0x10            ; 020CFBA4 4068a0a1
	movge    r8, #4                   ; 020CFBA8 0480a0a3
	mov      r7, #0                   ; 020CFBAC 0070a0e3
	mov      r4, #2                   ; 020CFBB0 0240a0e3
.loc_020CFBB4:
	ldr      r0, [sl, #0x8c]          ; 020CFBB4 8c009ae5
	mov      r1, r4                   ; 020CFBB8 0410a0e1
	add      r0, r0, r7, lsl #2       ; 020CFBBC 070180e0
	ldr      r0, [r0, #0x2c]          ; 020CFBC0 2c0090e5
	bl       ObjFlagsSet              ; 020CFBC4 2ed5feeb
	add      r0, r7, #1               ; 020CFBC8 010087e2
	lsl      r0, r0, #0x10            ; 020CFBCC 0008a0e1
	asr      r7, r0, #0x10            ; 020CFBD0 4078a0e1
	cmp      r7, #4                   ; 020CFBD4 040057e3
	blt      .loc_020CFBB4            ; 020CFBD8 f5ffffba
	cmp      r8, #0                   ; 020CFBDC 000058e3
	mov      sb, #0                   ; 020CFBE0 0090a0e3
	addle    sp, sp, #8               ; 020CFBE4 08d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CFBE8 f88fbdd8
	add      r6, r5, r6, lsl #2       ; 020CFBEC 066185e0
	mov      r5, sb                   ; 020CFBF0 0950a0e1
	mvn      r4, #0                   ; 020CFBF4 0040e0e3
	mov      fp, #2                   ; 020CFBF8 02b0a0e3
.loc_020CFBFC:
	add      r1, r6, sb, lsl #2       ; 020CFBFC 091186e0
	ldr      r0, [r1, #0xe8]          ; 020CFC00 e80091e5
	cmp      r0, #0                   ; 020CFC04 000050e3
	ble      .loc_020CFC90            ; 020CFC08 200000da
	ldr      r2, [r1, #0xc8]          ; 020CFC0C c82091e5
	mov      r0, sl                   ; 020CFC10 0a00a0e1
	mov      r1, r5                   ; 020CFC14 0510a0e1
	bl       UiMsgSlotGetString       ; 020CFC18 49e1ffeb
	ldr      r2, [sl, #0x8c]          ; 020CFC1C 8c209ae5
	mov      r1, r5                   ; 020CFC20 0510a0e1
	add      r2, r2, sb, lsl #2       ; 020CFC24 092182e0
	ldr      r7, [r2, #4]             ; 020CFC28 047092e5
	mov      r2, r5                   ; 020CFC2C 0520a0e1
	str      r4, [sp]                 ; 020CFC30 00408de5
	str      r0, [sp, #4]             ; 020CFC34 04008de5
	mov      r0, r7                   ; 020CFC38 0700a0e1
	mov      r3, r5                   ; 020CFC3C 0530a0e1
	bl       CanvasDrawText           ; 020CFC40 8de5feeb
	mov      r0, r7                   ; 020CFC44 0700a0e1
	bl       CanvasUpload             ; 020CFC48 95e5feeb
	ldr      r0, [sl, #0x8c]          ; 020CFC4C 8c009ae5
	mov      r1, fp                   ; 020CFC50 0b10a0e1
	add      r0, r0, sb, lsl #2       ; 020CFC54 090180e0
	ldr      r0, [r0, #0x2c]          ; 020CFC58 2c0090e5
	bl       ObjFlagsClear            ; 020CFC5C 12d5feeb
	add      r0, r6, sb, lsl #2       ; 020CFC60 090186e0
	ldr      r0, [r0, #0xe8]          ; 020CFC64 e80090e5
	bl       EventFlagTest            ; 020CFC68 1b75ffeb
	cmp      r0, #1                   ; 020CFC6C 010050e3
	ldr      r0, [sl, #0x8c]          ; 020CFC70 8c009ae5
	bne      .loc_020CFC80            ; 020CFC74 0100001a
	mov      r1, #3                   ; 020CFC78 0310a0e3
	b        .loc_020CFC84            ; 020CFC7C 000000ea
.loc_020CFC80:
	mov      r1, #0xa                 ; 020CFC80 0a10a0e3
.loc_020CFC84:
	add      r0, r0, sb, lsl #2       ; 020CFC84 090180e0
	ldr      r0, [r0, #0x2c]          ; 020CFC88 2c0090e5
	bl       ObjSetAnim               ; 020CFC8C 9bd4feeb
.loc_020CFC90:
	add      r0, sb, #1               ; 020CFC90 010089e2
	lsl      r0, r0, #0x10            ; 020CFC94 0008a0e1
	cmp      r8, r0, asr #16          ; 020CFC98 400858e1
	asr      sb, r0, #0x10            ; 020CFC9C 4098a0e1
	bgt      .loc_020CFBFC            ; 020CFCA0 d5ffffca
	add      sp, sp, #8               ; 020CFCA4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CFCA8 f88fbde8


MenuQuestStatusStart::
; Contains a loop
; arm at 0x020CFCAC, 0x26C bytes
; calls: MenuSub_020D5AA0, UiBackgroundLoad, MenuSub_020D5AFC, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020D5AEC, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020CFCAC f84f2de9
	sub      sp, sp, #0x10            ; 020CFCB0 10d04de2
	mov      r5, r0                   ; 020CFCB4 0050a0e1
	mov      r7, #0                   ; 020CFCB8 0070a0e3
	ldr      r1, [r5, #0x8c]          ; 020CFCBC 8c1095e5
	mov      r0, r7                   ; 020CFCC0 0700a0e1
	str      r7, [r1, #0x1d4]         ; 020CFCC4 d47181e5
	bl       MenuSub_020D5AA0         ; 020CFCC8 741700eb
	mov      r1, r0                   ; 020CFCCC 0010a0e1
	mov      r0, r5                   ; 020CFCD0 0500a0e1
	mov      r2, #1                   ; 020CFCD4 0120a0e3
	bl       UiBackgroundLoad         ; 020CFCD8 5ce0ffeb
	mov      r4, #5                   ; 020CFCDC 0540a0e3
	mov      r0, r4                   ; 020CFCE0 0400a0e1
	bl       MenuSub_020D5AFC         ; 020CFCE4 841700eb
	sub      r6, r4, #6               ; 020CFCE8 066044e2
	str      r6, [sp]                 ; 020CFCEC 00608de5
	str      r6, [sp, #4]             ; 020CFCF0 04608de5
	ldr      r1, [r5, #0x20]          ; 020CFCF4 201095e5
	ldr      r2, [r5, #0x24]          ; 020CFCF8 242095e5
	lsl      r1, r1, #0x10            ; 020CFCFC 0118a0e1
	asr      r1, r1, #0x10            ; 020CFD00 4118a0e1
	lsl      r2, r2, #0x10            ; 020CFD04 0228a0e1
	asr      r2, r2, #0x10            ; 020CFD08 4228a0e1
	ldr      r3, [r5, #0x28]          ; 020CFD0C 283095e5
	lsl      r3, r3, #0x10            ; 020CFD10 0338a0e1
	asr      r3, r3, #0x10            ; 020CFD14 4338a0e1
	bl       ResourceLoadFromTemplate ; 020CFD18 c3a0ffeb
	mov      r4, #6                   ; 020CFD1C 0640a0e3
	mov      r0, r4                   ; 020CFD20 0400a0e1
	bl       MenuSub_020D5AFC         ; 020CFD24 741700eb
	str      r6, [sp]                 ; 020CFD28 00608de5
	str      r6, [sp, #4]             ; 020CFD2C 04608de5
	ldr      r1, [r5, #0x20]          ; 020CFD30 201095e5
	ldr      r2, [r5, #0x24]          ; 020CFD34 242095e5
	lsl      r1, r1, #0x10            ; 020CFD38 0118a0e1
	asr      r1, r1, #0x10            ; 020CFD3C 4118a0e1
	lsl      r2, r2, #0x10            ; 020CFD40 0228a0e1
	asr      r2, r2, #0x10            ; 020CFD44 4228a0e1
	ldr      r3, [r5, #0x28]          ; 020CFD48 283095e5
	lsl      r3, r3, #0x10            ; 020CFD4C 0338a0e1
	asr      r3, r3, #0x10            ; 020CFD50 4338a0e1
	bl       ResourceLoadFromTemplate ; 020CFD54 b4a0ffeb
	mov      r0, #4                   ; 020CFD58 0400a0e3
	bl       ResourceRefAcquire       ; 020CFD5C f2e3feeb
	mov      r0, r7                   ; 020CFD60 0700a0e1
	bl       ResourceRefAcquire       ; 020CFD64 f0e3feeb
	mov      r0, r4                   ; 020CFD68 0400a0e1
	bl       ResourceRefAcquire       ; 020CFD6C eee3feeb
.loc_020CFD70:
	add      r0, r7, #5               ; 020CFD70 050087e2
	bl       MenuSub_020D5AEC         ; 020CFD74 5c1700eb
	ldr      r2, [r5, #0x28]          ; 020CFD78 282095e5
	mov      r1, r0                   ; 020CFD7C 0010a0e1
	lsl      r0, r2, #0x10            ; 020CFD80 0208a0e1
	asr      r0, r0, #0x10            ; 020CFD84 4008a0e1
	str      r0, [sp]                 ; 020CFD88 00008de5
	ldr      r0, [r5, #0x24]          ; 020CFD8C 240095e5
	ldr      r4, [r5, #0x8c]          ; 020CFD90 8c4095e5
	ldr      r2, [r5, #0x20]          ; 020CFD94 202095e5
	sub      r0, r0, #1               ; 020CFD98 010040e2
	lsl      r2, r2, #0x10            ; 020CFD9C 0228a0e1
	lsl      r3, r0, #0x10            ; 020CFDA0 0038a0e1
	ldr      r0, [r4, r7, lsl #2]     ; 020CFDA4 070194e7
	asr      r2, r2, #0x10            ; 020CFDA8 4228a0e1
	asr      r3, r3, #0x10            ; 020CFDAC 4338a0e1
	bl       CanvasCreateFromTemplate ; 020CFDB0 5aa1ffeb
	ldr      r0, [r5, #0x8c]          ; 020CFDB4 8c0095e5
	ldr      r0, [r0, r7, lsl #2]     ; 020CFDB8 070190e7
	bl       CanvasClear              ; 020CFDBC 43e5feeb
	add      r0, r7, #1               ; 020CFDC0 010087e2
	lsl      r0, r0, #0x10            ; 020CFDC4 0008a0e1
	asr      r7, r0, #0x10            ; 020CFDC8 4078a0e1
	cmp      r7, #4                   ; 020CFDCC 040057e3
	blt      .loc_020CFD70            ; 020CFDD0 e6ffffba
	mov      r4, #0                   ; 020CFDD4 0040a0e3
	mov      r0, r5                   ; 020CFDD8 0500a0e1
	mov      r1, r4                   ; 020CFDDC 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020CFDE0 59dbffeb
	mov      r0, #5                   ; 020CFDE4 0500a0e3
	bl       MenuSub_020D5AB4         ; 020CFDE8 311700eb
	mov      r1, r0                   ; 020CFDEC 0010a0e1
	mov      r0, r5                   ; 020CFDF0 0500a0e1
	mov      r2, #2                   ; 020CFDF4 0220a0e3
	bl       UiCreateObjects          ; 020CFDF8 c8dbffeb
	bl       MsgAllocSlot             ; 020CFDFC f156ffeb
	ldr      r1, [r5, #0x8c]          ; 020CFE00 8c1095e5
	mov      r6, #1                   ; 020CFE04 0160a0e3
	str      r0, [r1, #0x18c]         ; 020CFE08 8c0181e5
	ldr      r0, [r5, #0x8c]          ; 020CFE0C 8c0095e5
	mov      r1, r6                   ; 020CFE10 0610a0e1
	ldr      r0, [r0, #0x18c]         ; 020CFE14 8c0190e5
	mov      r2, #0xc                 ; 020CFE18 0c20a0e3
	mov      r3, r4                   ; 020CFE1C 0430a0e1
	bl       MsgLoadPack              ; 020CFE20 0c56ffeb
	mov      r1, r6                   ; 020CFE24 0610a0e1
	mov      r0, r5                   ; 020CFE28 0500a0e1
	bl       UiMsgSlotLoad            ; 020CFE2C aae0ffeb
	mov      r7, r6                   ; 020CFE30 0670a0e1
	add      r8, sp, #8               ; 020CFE34 08808de2
	mvn      r6, #0                   ; 020CFE38 0060e0e3
	mov      fp, r4                   ; 020CFE3C 04b0a0e1
	mov      sb, r4                   ; 020CFE40 0490a0e1
.loc_020CFE44:
	mov      sl, sb                   ; 020CFE44 09a0a0e1
.loc_020CFE48:
	add      r0, sl, r4, lsl #2       ; 020CFE48 04018ae0
	bl       MenuSub_020D5AD8         ; 020CFE4C 211700eb
	add      r1, sl, #1               ; 020CFE50 01108ae2
	lsl      r2, sl, #1               ; 020CFE54 8a20a0e1
	lsl      r1, r1, #0x10            ; 020CFE58 0118a0e1
	asr      sl, r1, #0x10            ; 020CFE5C 41a8a0e1
	strh     r0, [r8, r2]             ; 020CFE60 b20088e1
	cmp      sl, #4                   ; 020CFE64 04005ae3
	blt      .loc_020CFE48            ; 020CFE68 f6ffffba
	ldrsh    r0, [sp, #0xe]           ; 020CFE6C fe00dde1
	lsl      r0, r0, #1               ; 020CFE70 8000a0e1
	bl       MenuSub_020D5AC4         ; 020CFE74 121700eb
	mov      r2, r0                   ; 020CFE78 0020a0e1
	mov      r0, r5                   ; 020CFE7C 0500a0e1
	mov      r1, r7                   ; 020CFE80 0710a0e1
	bl       UiMsgSlotGetString       ; 020CFE84 aee0ffeb
	ldr      sl, [r5, #0x8c]          ; 020CFE88 8ca095e5
	ldrsh    r3, [sp, #8]             ; 020CFE8C f830dde1
	ldrsh    r1, [sp, #0xa]           ; 020CFE90 fa10dde1
	ldrsh    r2, [sp, #0xc]           ; 020CFE94 fc20dde1
	ldr      sl, [sl, r3, lsl #2]     ; 020CFE98 03a19ae7
	mov      r3, fp                   ; 020CFE9C 0b30a0e1
	str      r6, [sp]                 ; 020CFEA0 00608de5
	str      r0, [sp, #4]             ; 020CFEA4 04008de5
	mov      r0, sl                   ; 020CFEA8 0a00a0e1
	bl       CanvasDrawText           ; 020CFEAC f2e4feeb
	mov      r0, sl                   ; 020CFEB0 0a00a0e1
	bl       CanvasUpload             ; 020CFEB4 fae4feeb
	add      r0, r4, #1               ; 020CFEB8 010084e2
	lsl      r0, r0, #0x10            ; 020CFEBC 0008a0e1
	asr      r4, r0, #0x10            ; 020CFEC0 4048a0e1
	cmp      r4, #3                   ; 020CFEC4 030054e3
	blt      .loc_020CFE44            ; 020CFEC8 ddffffba
	bl       QuestDataOpen            ; 020CFECC fd1700eb
	bl       QuestFindActive          ; 020CFED0 261800eb
	ldr      r1, [r5, #0x8c]          ; 020CFED4 8c1095e5
	cmn      r0, #1                   ; 020CFED8 010070e3
	moveq    r0, r6                   ; 020CFEDC 0600a001
	add      r1, r1, #0x200           ; 020CFEE0 021c81e2
	strh     r0, [r1, #0x18]          ; 020CFEE4 b801c1e1
	ldr      r1, [r5, #0x8c]          ; 020CFEE8 8c1095e5
	add      r0, r1, #0x200           ; 020CFEEC 020c81e2
	ldrsh    r0, [r0, #0x18]          ; 020CFEF0 f801d0e1
	cmn      r0, #1                   ; 020CFEF4 010070e3
	bne      .loc_020CFF08            ; 020CFEF8 0200001a
	ldr      r0, [r1, #0x2c]          ; 020CFEFC 2c0091e5
	mov      r1, #2                   ; 020CFF00 0210a0e3
	bl       ObjFlagsSet              ; 020CFF04 5ed4feeb
.loc_020CFF08:
	mov      r0, r5                   ; 020CFF08 0500a0e1
	bl       MenuSub_020CFFAC         ; 020CFF0C 260000eb
	add      sp, sp, #0x10            ; 020CFF10 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020CFF14 f88fbde8


MenuQuestStatusUpdate::
; General logic (not yet identified)
; arm at 0x020CFF18, 0x10 bytes
; calls: TaskGetCurrent, MenuSub_020D00CC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020CFF18 08402de9
	bl       TaskGetCurrent           ; 020CFF1C 87a4feeb
	bl       MenuSub_020D00CC         ; 020CFF20 690000eb
	pop      {r3, pc}                 ; 020CFF24 0880bde8


MenuQuestStatusEnd::
; Contains a loop
; arm at 0x020CFF28, 0x84 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, UiObjSlotsResetOrFree, UiBackgroundFree, MsgFreeSlot, UiMsgSlotFree, QuestDataClose
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020CFF28 38402de9
	bl       TaskGetCurrent           ; 020CFF2C 83a4feeb
	mov      r5, r0                   ; 020CFF30 0050a0e1
	mov      r4, #0                   ; 020CFF34 0040a0e3
.loc_020CFF38:
	ldr      r0, [r5, #0x8c]          ; 020CFF38 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020CFF3C 040190e7
	bl       CanvasFree               ; 020CFF40 f0a0ffeb
	add      r0, r4, #1               ; 020CFF44 010084e2
	lsl      r0, r0, #0x10            ; 020CFF48 0008a0e1
	asr      r4, r0, #0x10            ; 020CFF4C 4048a0e1
	cmp      r4, #4                   ; 020CFF50 040054e3
	blt      .loc_020CFF38            ; 020CFF54 f7ffffba
	mov      r0, #4                   ; 020CFF58 0400a0e3
	bl       ResourceRefRelease       ; 020CFF5C 90e3feeb
	mov      r0, #0                   ; 020CFF60 0000a0e3
	bl       ResourceRefRelease       ; 020CFF64 8ee3feeb
	mov      r0, #6                   ; 020CFF68 0600a0e3
	bl       ResourceRefRelease       ; 020CFF6C 8ce3feeb
	mov      r4, #1                   ; 020CFF70 0140a0e3
	mov      r0, r5                   ; 020CFF74 0500a0e1
	mov      r1, r4                   ; 020CFF78 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020CFF7C f2daffeb
	mov      r0, r5                   ; 020CFF80 0500a0e1
	mov      r1, r4                   ; 020CFF84 0410a0e1
	bl       UiBackgroundFree         ; 020CFF88 dbdfffeb
	ldr      r0, [r5, #0x8c]          ; 020CFF8C 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020CFF90 8c0190e5
	bl       MsgFreeSlot              ; 020CFF94 1f56ffeb
	mov      r0, r5                   ; 020CFF98 0500a0e1
	mov      r1, r4                   ; 020CFF9C 0410a0e1
	bl       UiMsgSlotFree            ; 020CFFA0 61e0ffeb
	bl       QuestDataClose           ; 020CFFA4 d61700eb
	pop      {r3, r4, r5, pc}         ; 020CFFA8 3880bde8


MenuSub_020CFFAC::
; General logic (not yet identified)
; arm at 0x020CFFAC, 0x120 bytes
; calls: QuestDataGet, UiMsgSlotGetString, CanvasDrawText, MenuSub_020D5AC4, CanvasUpload, MenuSub_020D624C, CanvasDrawNumber, Sub_020B8868 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020CFFAC f8402de9
	sub      sp, sp, #8               ; 020CFFB0 08d04de2
	mov      r4, r0                   ; 020CFFB4 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020CFFB8 8c0094e5
	mvn      r5, #0                   ; 020CFFBC 0050e0e3
	add      r0, r0, #0x200           ; 020CFFC0 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020CFFC4 f801d0e1
	cmp      r0, r5                   ; 020CFFC8 050050e1
	beq      .loc_020D0014            ; 020CFFCC 1000000a
	bl       QuestDataGet             ; 020CFFD0 e01700eb
	mov      r6, #0                   ; 020CFFD4 0060a0e3
	ldr      r2, [r0]                 ; 020CFFD8 002090e5
	mov      r0, r4                   ; 020CFFDC 0400a0e1
	mov      r1, r6                   ; 020CFFE0 0610a0e1
	bl       UiMsgSlotGetString       ; 020CFFE4 56e0ffeb
	ldr      r2, [r4, #0x8c]          ; 020CFFE8 8c2094e5
	mov      r1, r6                   ; 020CFFEC 0610a0e1
	ldr      r7, [r2, #4]             ; 020CFFF0 047092e5
	mov      r2, r6                   ; 020CFFF4 0620a0e1
	str      r5, [sp]                 ; 020CFFF8 00508de5
	str      r0, [sp, #4]             ; 020CFFFC 04008de5
	mov      r0, r7                   ; 020D0000 0700a0e1
	mov      r3, r6                   ; 020D0004 0630a0e1
	bl       CanvasDrawText           ; 020D0008 9be4feeb
	mov      r0, r7                   ; 020D000C 0700a0e1
	b        .loc_020D0054            ; 020D0010 0f0000ea
.loc_020D0014:
	mov      r0, #6                   ; 020D0014 0600a0e3
	bl       MenuSub_020D5AC4         ; 020D0018 a91600eb
	mov      r2, r0                   ; 020D001C 0020a0e1
	mov      r0, r4                   ; 020D0020 0400a0e1
	mov      r1, #1                   ; 020D0024 0110a0e3
	bl       UiMsgSlotGetString       ; 020D0028 45e0ffeb
	ldr      r2, [r4, #0x8c]          ; 020D002C 8c2094e5
	mov      r1, #0                   ; 020D0030 0010a0e3
	ldr      r6, [r2, #4]             ; 020D0034 046092e5
	mov      r3, r1                   ; 020D0038 0130a0e1
	str      r5, [sp]                 ; 020D003C 00508de5
	str      r0, [sp, #4]             ; 020D0040 04008de5
	mov      r0, r6                   ; 020D0044 0600a0e1
	mov      r2, #8                   ; 020D0048 0820a0e3
	bl       CanvasDrawText           ; 020D004C 8ae4feeb
	mov      r0, r6                   ; 020D0050 0600a0e1
.loc_020D0054:
	bl       CanvasUpload             ; 020D0054 92e4feeb
	bl       MenuSub_020D624C         ; 020D0058 7b1800eb
	mov      r7, #8                   ; 020D005C 0870a0e3
	mov      r6, #0                   ; 020D0060 0060a0e3
	str      r7, [sp]                 ; 020D0064 00708de5
	str      r6, [sp, #4]             ; 020D0068 04608de5
	mov      r5, #0x40                ; 020D006C 4050a0e3
	ldr      r2, [r4, #0x8c]          ; 020D0070 8c2094e5
	mov      r1, r0                   ; 020D0074 0010a0e1
	ldr      r0, [r2, #0xc]           ; 020D0078 0c0092e5
	mov      r2, r5                   ; 020D007C 0520a0e1
	mov      r3, r6                   ; 020D0080 0630a0e1
	bl       CanvasDrawNumber         ; 020D0084 43a1ffeb
	ldr      r0, [r4, #0x8c]          ; 020D0088 8c0094e5
	mov      r3, r6                   ; 020D008C 0630a0e1
	ldr      r0, [r0, #0xc]           ; 020D0090 0c0090e5
	mov      r1, #0xc                 ; 020D0094 0c10a0e3
	mov      r2, #0x48                ; 020D0098 4820a0e3
	bl       Sub_020B8868             ; 020D009C f1a1ffeb
	bl       TamerPointsGet           ; 020D00A0 f775ffeb
	str      r7, [sp]                 ; 020D00A4 00708de5
	str      r6, [sp, #4]             ; 020D00A8 04608de5
	ldr      r3, [r4, #0x8c]          ; 020D00AC 8c3094e5
	mov      r2, r5                   ; 020D00B0 0520a0e1
	mov      r1, r0                   ; 020D00B4 0010a0e1
	ldr      r0, [r3, #0xc]           ; 020D00B8 0c0093e5
	mov      r3, #0x18                ; 020D00BC 1830a0e3
	bl       CanvasDrawNumber         ; 020D00C0 34a1ffeb
	add      sp, sp, #8               ; 020D00C4 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020D00C8 f880bde8


MenuSub_020D00CC::
; General logic (not yet identified)
; arm at 0x020D00CC, 0xE4 bytes
; calls: PadGetPressed, MenuSub_020D5B10, TouchFindRect, UiFadeOut, SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D00CC f8402de9
	mov      r5, r0                   ; 020D00D0 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020D00D4 8c0095e5
	mov      r4, #0                   ; 020D00D8 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D00DC d40190e5
	tst      r0, #0x10000000          ; 020D00E0 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D00E4 f880bd18
	bl       PadGetPressed            ; 020D00E8 b4a8feeb
	mov      r7, r0                   ; 020D00EC 0070a0e1
	mov      r0, r4                   ; 020D00F0 0400a0e1
	bl       MenuSub_020D5B10         ; 020D00F4 851600eb
	mov      r6, #2                   ; 020D00F8 0260a0e3
	mov      r1, r0                   ; 020D00FC 0010a0e1
	mov      r0, r4                   ; 020D0100 0400a0e1
	mov      r2, r6                   ; 020D0104 0620a0e1
	bl       TouchFindRect            ; 020D0108 7fa2ffeb
	mov      r0, r4                   ; 020D010C 0400a0e1
	bl       MenuSub_020D5B10         ; 020D0110 7e1600eb
	mov      r2, r6                   ; 020D0114 0620a0e1
	mov      r1, r0                   ; 020D0118 0010a0e1
	mov      r0, #1                   ; 020D011C 0100a0e3
	bl       TouchFindRect            ; 020D0120 79a2ffeb
	tst      r7, #0x800               ; 020D0124 020b17e3
	bne      .loc_020D0134            ; 020D0128 0100001a
	cmp      r0, #0                   ; 020D012C 000050e3
	bne      .loc_020D014C            ; 020D0130 0500001a
.loc_020D0134:
	ldr      r0, [r5, #0x8c]          ; 020D0134 8c0095e5
	add      r0, r0, #0x200           ; 020D0138 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D013C f801d0e1
	cmn      r0, #1                   ; 020D0140 010070e3
	movne    r4, #2                   ; 020D0144 0240a013
	b        .loc_020D0160            ; 020D0148 040000ea
.loc_020D014C:
	tst      r7, #2                   ; 020D014C 020017e3
	bne      .loc_020D015C            ; 020D0150 0100001a
	cmp      r0, #1                   ; 020D0154 010050e3
	bne      .loc_020D0160            ; 020D0158 0000001a
.loc_020D015C:
	mov      r4, #1                   ; 020D015C 0140a0e3
.loc_020D0160:
	cmp      r4, #0                   ; 020D0160 000054e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D0164 f880bd08
	cmp      r4, #1                   ; 020D0168 010054e3
	bne      .loc_020D018C            ; 020D016C 0600001a
	bl       UiFadeOut                ; 020D0170 67e0ffeb
	ldr      r1, [r5, #0x8c]          ; 020D0174 8c1095e5
	mov      r2, #0x15                ; 020D0178 1520a0e3
	mov      r0, #2                   ; 020D017C 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020D0180 d82181e5
	bl       SoundEffectPlay          ; 020D0184 12f0feeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020D0188 f880bde8
.loc_020D018C:
	cmp      r4, #2                   ; 020D018C 020054e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D0190 f880bd18
	bl       UiFadeOut                ; 020D0194 5ee0ffeb
	ldr      r1, [r5, #0x8c]          ; 020D0198 8c1095e5
	mov      r2, #0x29                ; 020D019C 2920a0e3
	mov      r0, #1                   ; 020D01A0 0100a0e3
	str      r2, [r1, #0x1d8]         ; 020D01A4 d82181e5
	bl       SoundEffectPlay          ; 020D01A8 09f0feeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020D01AC f880bde8


MenuFarmGoodsInfoStart::
; Contains a loop
; arm at 0x020D01B0, 0x20C bytes
; calls: MenuSub_020D5B20, UiBackgroundLoad, MenuSub_020D5B7C, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020D5B6C, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D01B0 f84f2de9
	sub      sp, sp, #8               ; 020D01B4 08d04de2
	mov      r5, r0                   ; 020D01B8 0050a0e1
	mov      r4, #0                   ; 020D01BC 0040a0e3
	ldr      r1, [r5, #0x8c]          ; 020D01C0 8c1095e5
	mov      r0, r4                   ; 020D01C4 0400a0e1
	str      r4, [r1, #0x1d4]         ; 020D01C8 d44181e5
	bl       MenuSub_020D5B20         ; 020D01CC 531600eb
	mov      r6, #1                   ; 020D01D0 0160a0e3
	mov      r1, r0                   ; 020D01D4 0010a0e1
	mov      r0, r5                   ; 020D01D8 0500a0e1
	mov      r2, r6                   ; 020D01DC 0620a0e1
	bl       UiBackgroundLoad         ; 020D01E0 1adfffeb
	mov      r0, r4                   ; 020D01E4 0400a0e1
	bl       MenuSub_020D5B7C         ; 020D01E8 631600eb
	sub      r1, r6, #2               ; 020D01EC 021046e2
	str      r1, [sp]                 ; 020D01F0 00108de5
	str      r1, [sp, #4]             ; 020D01F4 04108de5
	ldr      r1, [r5, #0x20]          ; 020D01F8 201095e5
	ldr      r2, [r5, #0x24]          ; 020D01FC 242095e5
	lsl      r1, r1, #0x10            ; 020D0200 0118a0e1
	asr      r1, r1, #0x10            ; 020D0204 4118a0e1
	lsl      r2, r2, #0x10            ; 020D0208 0228a0e1
	asr      r2, r2, #0x10            ; 020D020C 4228a0e1
	ldr      r3, [r5, #0x28]          ; 020D0210 283095e5
	lsl      r3, r3, #0x10            ; 020D0214 0338a0e1
	asr      r3, r3, #0x10            ; 020D0218 4338a0e1
	bl       ResourceLoadFromTemplate ; 020D021C 829fffeb
	mov      r0, r4                   ; 020D0220 0400a0e1
	bl       ResourceRefAcquire       ; 020D0224 c0e2feeb
	mov      r0, #3                   ; 020D0228 0300a0e3
	bl       ResourceRefAcquire       ; 020D022C bee2feeb
.loc_020D0230:
	mov      r0, r4                   ; 020D0230 0400a0e1
	bl       MenuSub_020D5B6C         ; 020D0234 4c1600eb
	ldr      r2, [r5, #0x28]          ; 020D0238 282095e5
	mov      r1, r0                   ; 020D023C 0010a0e1
	lsl      r0, r2, #0x10            ; 020D0240 0208a0e1
	asr      r0, r0, #0x10            ; 020D0244 4008a0e1
	str      r0, [sp]                 ; 020D0248 00008de5
	ldr      r0, [r5, #0x24]          ; 020D024C 240095e5
	ldr      r6, [r5, #0x8c]          ; 020D0250 8c6095e5
	ldr      r2, [r5, #0x20]          ; 020D0254 202095e5
	sub      r0, r0, #1               ; 020D0258 010040e2
	lsl      r2, r2, #0x10            ; 020D025C 0228a0e1
	lsl      r3, r0, #0x10            ; 020D0260 0038a0e1
	ldr      r0, [r6, r4, lsl #2]     ; 020D0264 040196e7
	asr      r2, r2, #0x10            ; 020D0268 4228a0e1
	asr      r3, r3, #0x10            ; 020D026C 4338a0e1
	bl       CanvasCreateFromTemplate ; 020D0270 2aa0ffeb
	ldr      r0, [r5, #0x8c]          ; 020D0274 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D0278 040190e7
	bl       CanvasClear              ; 020D027C 13e4feeb
	add      r0, r4, #1               ; 020D0280 010084e2
	lsl      r0, r0, #0x10            ; 020D0284 0008a0e1
	asr      r4, r0, #0x10            ; 020D0288 4048a0e1
	cmp      r4, #9                   ; 020D028C 090054e3
	blt      .loc_020D0230            ; 020D0290 e6ffffba
	mov      r0, r5                   ; 020D0294 0500a0e1
	mov      r1, #3                   ; 020D0298 0310a0e3
	mov      r2, #7                   ; 020D029C 0720a0e3
	bl       MenuSub_020C83D8         ; 020D02A0 4ce0ffeb
	bl       MsgAllocSlot             ; 020D02A4 c755ffeb
	ldr      r1, [r5, #0x8c]          ; 020D02A8 8c1095e5
	mov      r4, #0                   ; 020D02AC 0040a0e3
	str      r0, [r1, #0x18c]         ; 020D02B0 8c0181e5
	ldr      r0, [r5, #0x8c]          ; 020D02B4 8c0095e5
	mov      r1, r4                   ; 020D02B8 0410a0e1
	ldr      r0, [r0, #0x18c]         ; 020D02BC 8c0190e5
	bl       MsgSetupPack4            ; 020D02C0 a3d800eb
	mov      r0, r5                   ; 020D02C4 0500a0e1
	mov      r1, r4                   ; 020D02C8 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D02CC 1edaffeb
	mov      r0, r4                   ; 020D02D0 0400a0e1
	bl       Thunk_020D5B34           ; 020D02D4 161600eb
	mov      r1, r0                   ; 020D02D8 0010a0e1
	mov      r0, r5                   ; 020D02DC 0500a0e1
	mov      r2, #6                   ; 020D02E0 0620a0e3
	bl       UiCreateObjects          ; 020D02E4 8ddaffeb
	mov      r0, r5                   ; 020D02E8 0500a0e1
	mov      r6, #1                   ; 020D02EC 0160a0e3
	mov      r1, r6                   ; 020D02F0 0610a0e1
	bl       UiMsgSlotLoad            ; 020D02F4 78dfffeb
	bl       MsgAllocSlot             ; 020D02F8 b255ffeb
	ldr      r2, [r5, #0x8c]          ; 020D02FC 8c2095e5
	mov      r1, r6                   ; 020D0300 0610a0e1
	str      r0, [r2, #0x194]         ; 020D0304 940182e5
	mov      r3, r6                   ; 020D0308 0630a0e1
	ldr      r0, [r5, #0x8c]          ; 020D030C 8c0095e5
	mov      r2, #2                   ; 020D0310 0220a0e3
	ldr      r0, [r0, #0x194]         ; 020D0314 940190e5
	bl       MsgLoadPack              ; 020D0318 ce54ffeb
	mov      r7, r6                   ; 020D031C 0670a0e1
	mvn      r6, #0                   ; 020D0320 0060e0e3
	mov      fp, r4                   ; 020D0324 04b0a0e1
.loc_020D0328:
	lsl      r8, r4, #2               ; 020D0328 0481a0e1
	mov      r0, r8                   ; 020D032C 0800a0e1
	bl       Sub_020D5B58             ; 020D0330 081600eb
	mov      sl, r0                   ; 020D0334 00a0a0e1
	add      r0, r8, #1               ; 020D0338 010088e2
	bl       Sub_020D5B58             ; 020D033C 051600eb
	mov      sb, r0                   ; 020D0340 0090a0e1
	add      r0, r8, #2               ; 020D0344 020088e2
	bl       Sub_020D5B58             ; 020D0348 021600eb
	mov      r8, r0                   ; 020D034C 0080a0e1
	lsl      r0, r4, #1               ; 020D0350 8400a0e1
	bl       Sub_020D5B44             ; 020D0354 fa1500eb
	mov      r2, r0                   ; 020D0358 0020a0e1
	mov      r0, r5                   ; 020D035C 0500a0e1
	mov      r1, r7                   ; 020D0360 0710a0e1
	bl       UiMsgSlotGetString       ; 020D0364 76dfffeb
	mov      r1, sb                   ; 020D0368 0910a0e1
	mov      r2, r8                   ; 020D036C 0820a0e1
	ldr      r8, [r5, #0x8c]          ; 020D0370 8c8095e5
	mov      r3, fp                   ; 020D0374 0b30a0e1
	ldr      r8, [r8, sl, lsl #2]     ; 020D0378 0a8198e7
	str      r6, [sp]                 ; 020D037C 00608de5
	str      r0, [sp, #4]             ; 020D0380 04008de5
	mov      r0, r8                   ; 020D0384 0800a0e1
	bl       CanvasDrawText           ; 020D0388 bbe3feeb
	mov      r0, r8                   ; 020D038C 0800a0e1
	bl       CanvasUpload             ; 020D0390 c3e3feeb
	add      r0, r4, #1               ; 020D0394 010084e2
	lsl      r0, r0, #0x10            ; 020D0398 0008a0e1
	asr      r4, r0, #0x10            ; 020D039C 4048a0e1
	cmp      r4, #5                   ; 020D03A0 050054e3
	blt      .loc_020D0328            ; 020D03A4 dfffffba
	mov      r0, r5                   ; 020D03A8 0500a0e1
	mov      r1, r6                   ; 020D03AC 0610a0e1
	bl       Sub_020D047C             ; 020D03B0 310000eb
	add      sp, sp, #8               ; 020D03B4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D03B8 f88fbde8


MenuFarmGoodsInfoUpdate::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D03BC, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020D03BC 00c09fe5
	bx       ip                       ; 020D03C0 1cff2fe1
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020D03C4


MenuFarmGoodsInfoEnd::
; Contains a loop
; arm at 0x020D03C8, 0x84 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, MsgFreeSlot_021065F0, UiObjSlotsResetOrFree, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D03C8 38402de9
	bl       TaskGetCurrent           ; 020D03CC 5ba3feeb
	mov      r5, r0                   ; 020D03D0 0050a0e1
	mov      r4, #0                   ; 020D03D4 0040a0e3
.loc_020D03D8:
	ldr      r0, [r5, #0x8c]          ; 020D03D8 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D03DC 040190e7
	bl       CanvasFree               ; 020D03E0 c89fffeb
	add      r0, r4, #1               ; 020D03E4 010084e2
	lsl      r0, r0, #0x10            ; 020D03E8 0008a0e1
	asr      r4, r0, #0x10            ; 020D03EC 4048a0e1
	cmp      r4, #9                   ; 020D03F0 090054e3
	blt      .loc_020D03D8            ; 020D03F4 f7ffffba
	mov      r0, #0                   ; 020D03F8 0000a0e3
	bl       ResourceRefRelease       ; 020D03FC 68e2feeb
	mov      r0, #3                   ; 020D0400 0300a0e3
	bl       ResourceRefRelease       ; 020D0404 66e2feeb
	ldr      r0, [r5, #0x8c]          ; 020D0408 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020D040C 8c0190e5
	bl       MsgFreeSlot_021065F0     ; 020D0410 76d800eb
	mov      r4, #1                   ; 020D0414 0140a0e3
	mov      r0, r5                   ; 020D0418 0500a0e1
	mov      r1, r4                   ; 020D041C 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D0420 c9d9ffeb
	mov      r0, r5                   ; 020D0424 0500a0e1
	mov      r1, r4                   ; 020D0428 0410a0e1
	bl       UiBackgroundFree         ; 020D042C b2deffeb
	mov      r0, r5                   ; 020D0430 0500a0e1
	mov      r1, r4                   ; 020D0434 0410a0e1
	bl       UiMsgSlotFree            ; 020D0438 3bdfffeb
	mov      r0, r5                   ; 020D043C 0500a0e1
	mov      r1, #2                   ; 020D0440 0210a0e3
	bl       UiMsgSlotFree            ; 020D0444 38dfffeb
	pop      {r3, r4, r5, pc}         ; 020D0448 3880bde8


MenuFarmGoodsInfoEvent::
; General logic (not yet identified)
; arm at 0x020D044C, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020D044C 0f002de9


Sub_020D0450::
; General logic (not yet identified)
; arm at 0x020D0450, 0x2C bytes
; calls: Sub_020D047C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D0450 08402de9
	ldr      r1, [sp, #0xc]           ; 020D0454 0c109de5
	cmp      r1, #4                   ; 020D0458 040051e3
	popne    {r3, lr}                 ; 020D045C 0840bd18
	addne    sp, sp, #0x10            ; 020D0460 10d08d12
	bxne     lr                       ; 020D0464 1eff2f11
	ldrsh    r1, [sp, #0x14]          ; 020D0468 f411dde1
	bl       Sub_020D047C             ; 020D046C 020000eb
	pop      {r3, lr}                 ; 020D0470 0840bde8
	add      sp, sp, #0x10            ; 020D0474 10d08de2
	bx       lr                       ; 020D0478 1eff2fe1


Sub_020D047C::
; Contains a loop
; arm at 0x020D047C, 0x504 bytes
; calls: CanvasClear, CanvasDrawText, CanvasUpload, ObjFlagsSet, ItemGetRecord, MsgGetStringBank7, Format_0210659C, Sub_020D5B58 ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D047C f04f2de9
	sub      sp, sp, #0x2c            ; 020D0480 2cd04de2
	mov      r4, #0                   ; 020D0484 0040a0e3
	; ptr 0x0215AE50
	ldr      r7, [pc, #0x4ec]         ; 020D0488 ec749fe5
	mov      r5, r0                   ; 020D048C 0050a0e1
	mov      sl, r1                   ; 020D0490 01a0a0e1
	mov      fp, #2                   ; 020D0494 02b0a0e3
	mov      r8, r4                   ; 020D0498 0480a0e1
	mvn      r6, #0                   ; 020D049C 0060e0e3
.loc_020D04A0:
	cmp      r8, #2                   ; 020D04A0 020058e3
	beq      .loc_020D04DC            ; 020D04A4 0c00000a
	ldr      r0, [r5, #0x8c]          ; 020D04A8 8c0095e5
	ldr      r0, [r0, r8, lsl #2]     ; 020D04AC 080190e7
	bl       CanvasClear              ; 020D04B0 86e3feeb
	ldr      r0, [r5, #0x8c]          ; 020D04B4 8c0095e5
	mov      r1, r4                   ; 020D04B8 0410a0e1
	ldr      sb, [r0, r8, lsl #2]     ; 020D04BC 089190e7
	mov      r2, r4                   ; 020D04C0 0420a0e1
	mov      r0, sb                   ; 020D04C4 0900a0e1
	mov      r3, r4                   ; 020D04C8 0430a0e1
	stm      sp, {r6, r7}             ; 020D04CC c0008de8
	bl       CanvasDrawText           ; 020D04D0 69e3feeb
	mov      r0, sb                   ; 020D04D4 0900a0e1
	bl       CanvasUpload             ; 020D04D8 71e3feeb
.loc_020D04DC:
	add      r0, r8, #1               ; 020D04DC 010088e2
	lsl      r0, r0, #0x10            ; 020D04E0 0008a0e1
	asr      r8, r0, #0x10            ; 020D04E4 4088a0e1
	cmp      r8, #9                   ; 020D04E8 090058e3
	blt      .loc_020D04A0            ; 020D04EC ebffffba
	ldr      r0, [r5, #0x8c]          ; 020D04F0 8c0095e5
	mov      r1, fp                   ; 020D04F4 0b10a0e1
	ldr      r0, [r0, #0x2c]          ; 020D04F8 2c0090e5
	bl       ObjFlagsSet              ; 020D04FC e0d2feeb
	ldr      r0, [r5, #0x8c]          ; 020D0500 8c0095e5
	mov      r1, fp                   ; 020D0504 0b10a0e1
	ldr      r0, [r0, #0x30]          ; 020D0508 300090e5
	bl       ObjFlagsSet              ; 020D050C dcd2feeb
	ldr      r0, [r5, #0x8c]          ; 020D0510 8c0095e5
	mov      r1, fp                   ; 020D0514 0b10a0e1
	ldr      r0, [r0, #0x34]          ; 020D0518 340090e5
	bl       ObjFlagsSet              ; 020D051C d8d2feeb
	ldr      r0, [r5, #0x8c]          ; 020D0520 8c0095e5
	mov      r1, fp                   ; 020D0524 0b10a0e1
	ldr      r0, [r0, #0x38]          ; 020D0528 380090e5
	bl       ObjFlagsSet              ; 020D052C d4d2feeb
	ldr      r0, [r5, #0x8c]          ; 020D0530 8c0095e5
	mov      r1, fp                   ; 020D0534 0b10a0e1
	ldr      r0, [r0, #0x3c]          ; 020D0538 3c0090e5
	bl       ObjFlagsSet              ; 020D053C d0d2feeb
	sub      r0, fp, #3               ; 020D0540 03004be2
	cmp      sl, r0                   ; 020D0544 00005ae1
	addeq    sp, sp, #0x2c            ; 020D0548 2cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D054C f08fbd08
	mov      r0, sl                   ; 020D0550 0a00a0e1
	bl       ItemGetRecord            ; 020D0554 e270ffeb
	mov      sl, r0                   ; 020D0558 00a0a0e1
	ldrsh    r0, [sl, #4]             ; 020D055C f400dae1
	bl       MsgGetStringBank7        ; 020D0560 c3d700eb
	ldr      r2, [r5, #0x8c]          ; 020D0564 8c2095e5
	mov      r6, r0                   ; 020D0568 0060a0e1
	ldrsh    r1, [sl, #6]             ; 020D056C f610dae1
	ldr      r0, [r2, #0x18c]         ; 020D0570 8c0192e5
	bl       Format_0210659C          ; 020D0574 08d800eb
	mov      r7, r0                   ; 020D0578 0070a0e1
	cmp      r6, #0                   ; 020D057C 000056e3
	cmpne    r7, #0                   ; 020D0580 00005713
	addeq    sp, sp, #0x2c            ; 020D0584 2cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D0588 f08fbd08
	mov      r8, #0                   ; 020D058C 0080a0e3
.loc_020D0590:
	ldr      r0, [r5, #0x8c]          ; 020D0590 8c0095e5
	ldr      r0, [r0, r8, lsl #2]     ; 020D0594 080190e7
	bl       CanvasClear              ; 020D0598 4ce3feeb
	add      r0, r8, #1               ; 020D059C 010088e2
	lsl      r0, r0, #0x10            ; 020D05A0 0008a0e1
	asr      r8, r0, #0x10            ; 020D05A4 4088a0e1
	cmp      r8, #2                   ; 020D05A8 020058e3
	blt      .loc_020D0590            ; 020D05AC f7ffffba
	ldr      r0, [r5, #0x8c]          ; 020D05B0 8c0095e5
	mvn      sb, #0                   ; 020D05B4 0090e0e3
	ldr      r8, [r0]                 ; 020D05B8 008090e5
	mov      r1, r4                   ; 020D05BC 0410a0e1
	str      sb, [sp]                 ; 020D05C0 00908de5
	mov      r0, r8                   ; 020D05C4 0800a0e1
	mov      r2, r4                   ; 020D05C8 0420a0e1
	mov      r3, r4                   ; 020D05CC 0430a0e1
	str      r6, [sp, #4]             ; 020D05D0 04608de5
	bl       CanvasDrawText           ; 020D05D4 28e3feeb
	mov      r0, r8                   ; 020D05D8 0800a0e1
	bl       CanvasUpload             ; 020D05DC 30e3feeb
	ldr      r0, [r5, #0x8c]          ; 020D05E0 8c0095e5
	mov      r1, r4                   ; 020D05E4 0410a0e1
	ldr      r6, [r0, #4]             ; 020D05E8 046090e5
	mov      r2, r4                   ; 020D05EC 0420a0e1
	str      sb, [sp]                 ; 020D05F0 00908de5
	mov      r3, r4                   ; 020D05F4 0430a0e1
	mov      r0, r6                   ; 020D05F8 0600a0e1
	str      r7, [sp, #4]             ; 020D05FC 04708de5
	bl       CanvasDrawText           ; 020D0600 1de3feeb
	mov      r0, r6                   ; 020D0604 0600a0e1
	bl       CanvasUpload             ; 020D0608 25e3feeb
	ldr      r0, [r5, #0x8c]          ; 020D060C 8c0095e5
	ldr      r0, [r0, #0x10]          ; 020D0610 100090e5
	bl       CanvasClear              ; 020D0614 2de3feeb
	mov      r4, #1                   ; 020D0618 0140a0e3
	mov      fp, #0                   ; 020D061C 00b0a0e3
.loc_020D0620:
	lsl      r6, r4, #2               ; 020D0620 0461a0e1
	mov      r0, r6                   ; 020D0624 0600a0e1
	bl       Sub_020D5B58             ; 020D0628 4a1500eb
	mov      r8, r0                   ; 020D062C 0080a0e1
	add      r0, r6, #1               ; 020D0630 010086e2
	bl       Sub_020D5B58             ; 020D0634 471500eb
	mov      r7, r0                   ; 020D0638 0070a0e1
	add      r0, r6, #2               ; 020D063C 020086e2
	bl       Sub_020D5B58             ; 020D0640 441500eb
	mov      r6, r0                   ; 020D0644 0060a0e1
	lsl      r0, r4, #1               ; 020D0648 8400a0e1
	bl       Sub_020D5B44             ; 020D064C 3c1500eb
	mov      r2, r0                   ; 020D0650 0020a0e1
	mov      r0, r5                   ; 020D0654 0500a0e1
	mov      r1, #1                   ; 020D0658 0110a0e3
	bl       UiMsgSlotGetString       ; 020D065C b8deffeb
	mov      r2, r6                   ; 020D0660 0620a0e1
	ldr      r6, [r5, #0x8c]          ; 020D0664 8c6095e5
	mov      r1, r7                   ; 020D0668 0710a0e1
	ldr      r6, [r6, r8, lsl #2]     ; 020D066C 086196e7
	mov      r3, fp                   ; 020D0670 0b30a0e1
	str      sb, [sp]                 ; 020D0674 00908de5
	str      r0, [sp, #4]             ; 020D0678 04008de5
	mov      r0, r6                   ; 020D067C 0600a0e1
	bl       CanvasDrawText           ; 020D0680 fde2feeb
	mov      r0, r6                   ; 020D0684 0600a0e1
	bl       CanvasUpload             ; 020D0688 05e3feeb
	add      r0, r4, #1               ; 020D068C 010084e2
	lsl      r0, r0, #0x10            ; 020D0690 0008a0e1
	asr      r4, r0, #0x10            ; 020D0694 4048a0e1
	cmp      r4, #5                   ; 020D0698 050054e3
	blt      .loc_020D0620            ; 020D069C dfffffba
	ldr      r0, [sl, #8]             ; 020D06A0 08009ae5
	mov      r6, #2                   ; 020D06A4 0260a0e3
	str      r0, [sp, #8]             ; 020D06A8 08008de5
	cmp      r0, #0                   ; 020D06AC 000050e3
	ble      .loc_020D06D8            ; 020D06B0 080000da
	mov      r0, #8                   ; 020D06B4 0800a0e3
	stm      sp, {r0, fp}             ; 020D06B8 01088de8
	ldr      r0, [r5, #0x8c]          ; 020D06BC 8c0095e5
	ldr      r1, [sl, #8]             ; 020D06C0 08109ae5
	ldr      r0, [r0, #0x18]          ; 020D06C4 180090e5
	mov      r3, fp                   ; 020D06C8 0b30a0e1
	mov      r2, #0x30                ; 020D06CC 3020a0e3
	bl       CanvasDrawNumber         ; 020D06D0 b09fffeb
	b        .loc_020D06F0            ; 020D06D4 050000ea
.loc_020D06D8:
	ldr      r0, [r5, #0x8c]          ; 020D06D8 8c0095e5
	mov      r3, fp                   ; 020D06DC 0b30a0e1
	ldr      r0, [r0, #0x18]          ; 020D06E0 180090e5
	mov      r1, #6                   ; 020D06E4 0610a0e3
	mov      r2, #8                   ; 020D06E8 0820a0e3
	bl       Sub_020B86B4             ; 020D06EC f09fffeb
.loc_020D06F0:
	ldr      r0, [r5, #0x8c]          ; 020D06F0 8c0095e5
	mov      r1, r6                   ; 020D06F4 0610a0e1
	ldr      r0, [r0, #0x2c]          ; 020D06F8 2c0090e5
	bl       ObjFlagsClear            ; 020D06FC 6ad2feeb
	ldr      r0, [r5, #0x8c]          ; 020D0700 8c0095e5
	mov      r1, r6                   ; 020D0704 0610a0e1
	ldr      r0, [r0, #0x30]          ; 020D0708 300090e5
	bl       ObjFlagsClear            ; 020D070C 66d2feeb
	ldr      r0, [r5, #0x8c]          ; 020D0710 8c0095e5
	mov      r1, r6                   ; 020D0714 0610a0e1
	ldr      r0, [r0, #0x34]          ; 020D0718 340090e5
	bl       ObjFlagsClear            ; 020D071C 62d2feeb
	ldr      r0, [r5, #0x8c]          ; 020D0720 8c0095e5
	mov      r1, r6                   ; 020D0724 0610a0e1
	ldr      r0, [r0, #0x38]          ; 020D0728 380090e5
	bl       ObjFlagsClear            ; 020D072C 5ed2feeb
	ldr      r0, [r5, #0x8c]          ; 020D0730 8c0095e5
	mov      r1, r6                   ; 020D0734 0610a0e1
	ldr      r0, [r0, #0x3c]          ; 020D0738 3c0090e5
	bl       ObjFlagsClear            ; 020D073C 5ad2feeb
	ldr      r0, [sl, #0xc]           ; 020D0740 0c009ae5
	mov      r7, #0                   ; 020D0744 0070a0e3
	ldrsh    r0, [r0, #0x10]          ; 020D0748 f001d0e1
	bl       SpeciesGetInfo           ; 020D074C 2170ffeb
	movs     r4, r0                   ; 020D0750 0040b0e1
	ldrne    r1, [r4, #4]             ; 020D0754 04109415
	subne    r0, r7, #1               ; 020D0758 01004712
	ldrshne  r1, [r1]                 ; 020D075C f010d111
	cmpne    r1, r0                   ; 020D0760 00005111
	beq      .loc_020D07F4            ; 020D0764 2200000a
	ldr      r0, [r5, #0x8c]          ; 020D0768 8c0095e5
	ldr      r0, [r0, #0x30]          ; 020D076C 300090e5
	bl       ObjDestroy               ; 020D0770 8bd1feeb
	mov      r0, r6                   ; 020D0774 0600a0e1
	bl       Thunk_020D5B34           ; 020D0778 ed1400eb
	ldr      r3, [r4, #4]             ; 020D077C 043094e5
	ldr      r1, [r5, #0x20]          ; 020D0780 201095e5
	ldr      r2, [r5, #0x30]          ; 020D0784 302095e5
	lsl      r1, r1, #0x10            ; 020D0788 0118a0e1
	lsl      r2, r2, #0x10            ; 020D078C 0228a0e1
	ldrsh    r3, [r3]                 ; 020D0790 f030d3e1
	asr      r1, r1, #0x10            ; 020D0794 4118a0e1
	asr      r2, r2, #0x10            ; 020D0798 4228a0e1
	bl       ObjCreateFromTemplate    ; 020D079C 329effeb
	ldr      r2, [r5, #0x8c]          ; 020D07A0 8c2095e5
	add      r1, sp, #8               ; 020D07A4 08108de2
	str      r0, [r2, #0x30]          ; 020D07A8 300082e5
	ldr      r0, [r5, #0x8c]          ; 020D07AC 8c0095e5
	add      r2, sp, #0xc             ; 020D07B0 0c208de2
	ldr      r0, [r0, #0x30]          ; 020D07B4 300090e5
	bl       ObjGetPosition           ; 020D07B8 b5d1feeb
	ldr      r0, [sl, #0xc]           ; 020D07BC 0c009ae5
	ldr      r1, [sp, #8]             ; 020D07C0 08109de5
	ldrsb    r0, [r0, #0x12]          ; 020D07C4 d201d0e1
	ldr      r2, [sp, #0xc]           ; 020D07C8 0c209de5
	add      r1, r1, r0               ; 020D07CC 001081e0
	str      r1, [sp, #8]             ; 020D07D0 08108de5
	ldr      r0, [sl, #0xc]           ; 020D07D4 0c009ae5
	ldrsb    r0, [r0, #0x13]          ; 020D07D8 d301d0e1
	add      r2, r2, r0               ; 020D07DC 002082e0
	str      r2, [sp, #0xc]           ; 020D07E0 0c208de5
	ldr      r0, [r5, #0x8c]          ; 020D07E4 8c0095e5
	ldr      r0, [r0, #0x30]          ; 020D07E8 300090e5
	bl       ObjSetPosition           ; 020D07EC 9cd1feeb
	mov      r7, #1                   ; 020D07F0 0170a0e3
.loc_020D07F4:
	cmp      r7, #0                   ; 020D07F4 000057e3
	bne      .loc_020D080C            ; 020D07F8 0300001a
	ldr      r0, [r5, #0x8c]          ; 020D07FC 8c0095e5
	mov      r1, #2                   ; 020D0800 0210a0e3
	ldr      r0, [r0, #0x30]          ; 020D0804 300090e5
	bl       ObjFlagsSet              ; 020D0808 1dd2feeb
.loc_020D080C:
	ldrsb    r1, [sl, #2]             ; 020D080C d210dae1
	mov      r4, #7                   ; 020D0810 0740a0e3
	add      r2, sp, #0x10            ; 020D0814 10208de2
	mov      r0, r4                   ; 020D0818 0400a0e1
	bl       Sub_020C6E30             ; 020D081C 83d9ffeb
	ldr      r0, [r5, #0x8c]          ; 020D0820 8c0095e5
	ldrh     r1, [sp, #0x28]          ; 020D0824 b812dde1
	ldr      r0, [r0, #0x38]          ; 020D0828 380090e5
	bl       ObjSetAnim               ; 020D082C b3d1feeb
	sub      r0, r4, #8               ; 020D0830 080044e2
	str      r0, [sp, #8]             ; 020D0834 08008de5
	ldr      r1, [sl, #0xc]           ; 020D0838 0c109ae5
	ldrsh    r0, [r1]                 ; 020D083C f000d1e1
	cmp      r0, #0                   ; 020D0840 000050e3
	ldrsh    r0, [r1, #2]             ; 020D0844 f200d1e1
	bne      .loc_020D0854            ; 020D0848 0100001a
	bl       Memcpy_0210FE40          ; 020D084C 7bfd00eb
	b        .loc_020D0858            ; 020D0850 000000ea
.loc_020D0854:
	bl       Memcpy_0210FE04          ; 020D0854 6afd00eb
.loc_020D0858:
	cmp      r0, #0                   ; 020D0858 000050e3
	ldrne    r0, [r0, #8]             ; 020D085C 08009015
	strne    r0, [sp, #8]             ; 020D0860 08008d15
	ldr      r0, [sp, #8]             ; 020D0864 08009de5
	cmn      r0, #1                   ; 020D0868 010070e3
	ldr      r0, [r5, #0x8c]          ; 020D086C 8c0095e5
	beq      .loc_020D08B8            ; 020D0870 1000000a
	ldr      r0, [r0, #0x34]          ; 020D0874 340090e5
	bl       ObjDestroy               ; 020D0878 49d1feeb
	mov      r0, #3                   ; 020D087C 0300a0e3
	bl       Thunk_020D5B34           ; 020D0880 ab1400eb
	ldr      r1, [r5, #0x20]          ; 020D0884 201095e5
	ldr      r2, [r5, #0x30]          ; 020D0888 302095e5
	ldr      r3, [sp, #8]             ; 020D088C 08309de5
	lsl      r1, r1, #0x10            ; 020D0890 0118a0e1
	lsl      r2, r2, #0x10            ; 020D0894 0228a0e1
	lsl      r3, r3, #0x10            ; 020D0898 0338a0e1
	asr      r1, r1, #0x10            ; 020D089C 4118a0e1
	asr      r2, r2, #0x10            ; 020D08A0 4228a0e1
	asr      r3, r3, #0x10            ; 020D08A4 4338a0e1
	bl       ObjCreateFromTemplate    ; 020D08A8 ef9dffeb
	ldr      r1, [r5, #0x8c]          ; 020D08AC 8c1095e5
	str      r0, [r1, #0x34]          ; 020D08B0 340081e5
	b        .loc_020D08C4            ; 020D08B4 020000ea
.loc_020D08B8:
	ldr      r0, [r0, #0x34]          ; 020D08B8 340090e5
	mov      r1, #2                   ; 020D08BC 0210a0e3
	bl       ObjFlagsSet              ; 020D08C0 efd1feeb
.loc_020D08C4:
	ldr      r0, [sl, #0xc]           ; 020D08C4 0c009ae5
	ldrsb    r0, [r0, #8]             ; 020D08C8 d800d0e1
	cmp      r0, #0                   ; 020D08CC 000050e3
	beq      .loc_020D0920            ; 020D08D0 1200000a
	bl       Sub_020C8C38             ; 020D08D4 d7e0ffeb
	mov      r2, r0                   ; 020D08D8 0020a0e1
	mvn      r4, #0                   ; 020D08DC 0040e0e3
	cmp      r2, r4                   ; 020D08E0 040052e1
	beq      .loc_020D0920            ; 020D08E4 0d00000a
	mov      r0, r5                   ; 020D08E8 0500a0e1
	mov      r1, #2                   ; 020D08EC 0210a0e3
	bl       UiMsgSlotGetString       ; 020D08F0 13deffeb
	mov      r1, #0                   ; 020D08F4 0010a0e3
	ldr      r3, [r5, #0x8c]          ; 020D08F8 8c3095e5
	mov      r2, r1                   ; 020D08FC 0120a0e1
	ldr      r6, [r3, #0x1c]          ; 020D0900 1c6093e5
	mov      r3, r1                   ; 020D0904 0130a0e1
	str      r4, [sp]                 ; 020D0908 00408de5
	str      r0, [sp, #4]             ; 020D090C 04008de5
	mov      r0, r6                   ; 020D0910 0600a0e1
	bl       CanvasDrawText           ; 020D0914 58e2feeb
	mov      r0, r6                   ; 020D0918 0600a0e1
	bl       CanvasUpload             ; 020D091C 60e2feeb
.loc_020D0920:
	ldr      r0, [sl, #0xc]           ; 020D0920 0c009ae5
	ldrsh    r1, [r0, #0xe]           ; 020D0924 fe10d0e1
	str      r1, [sp, #8]             ; 020D0928 08108de5
	cmp      r1, #0                   ; 020D092C 000051e3
	ble      .loc_020D095C            ; 020D0930 090000da
	mov      r0, #8                   ; 020D0934 0800a0e3
	str      r0, [sp]                 ; 020D0938 00008de5
	mov      r3, #0                   ; 020D093C 0030a0e3
	str      r3, [sp, #4]             ; 020D0940 04308de5
	ldr      r0, [r5, #0x8c]          ; 020D0944 8c0095e5
	mov      r2, #0x18                ; 020D0948 1820a0e3
	ldr      r0, [r0, #0x20]          ; 020D094C 200090e5
	bl       CanvasDrawNumber         ; 020D0950 109fffeb
	add      sp, sp, #0x2c            ; 020D0954 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D0958 f08fbde8
.loc_020D095C:
	ldr      r0, [r5, #0x8c]          ; 020D095C 8c0095e5
	mov      r2, #0                   ; 020D0960 0020a0e3
	ldr      r0, [r0, #0x20]          ; 020D0964 200090e5
	mov      r3, r2                   ; 020D0968 0230a0e1
	mov      r1, #4                   ; 020D096C 0410a0e3
	bl       Sub_020B86B4             ; 020D0970 4f9fffeb
	add      sp, sp, #0x2c            ; 020D0974 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D0978 f08fbde8
	.word    0x0215AE50          ; 020D097C


MenuFarmGoodsListStart::
; Contains a loop
; arm at 0x020D0980, 0x2A0 bytes
; calls: MenuSub_020D5B20, UiBackgroundLoad, MenuSub_020D5B7C, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020D5B6C, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D0980 f8402de9
	sub      sp, sp, #8               ; 020D0984 08d04de2
	mov      r7, r0                   ; 020D0988 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D098C 8c0097e5
	mov      r6, #0                   ; 020D0990 0060a0e3
	add      r1, r0, #0x200           ; 020D0994 021c80e2
	mov      r0, r6                   ; 020D0998 0600a0e1
	strh     r6, [r1, #0x18]          ; 020D099C b861c1e1
	bl       MenuSub_020D5B20         ; 020D09A0 5e1400eb
	mov      r5, #1                   ; 020D09A4 0150a0e3
	mov      r1, r0                   ; 020D09A8 0010a0e1
	mov      r0, r7                   ; 020D09AC 0700a0e1
	mov      r2, r5                   ; 020D09B0 0520a0e1
	bl       UiBackgroundLoad         ; 020D09B4 25ddffeb
	mov      r0, r5                   ; 020D09B8 0500a0e1
	bl       MenuSub_020D5B7C         ; 020D09BC 6e1400eb
	sub      r4, r5, #2               ; 020D09C0 024045e2
	str      r4, [sp]                 ; 020D09C4 00408de5
	str      r4, [sp, #4]             ; 020D09C8 04408de5
	ldr      r1, [r7, #0x20]          ; 020D09CC 201097e5
	ldr      r2, [r7, #0x24]          ; 020D09D0 242097e5
	lsl      r1, r1, #0x10            ; 020D09D4 0118a0e1
	asr      r1, r1, #0x10            ; 020D09D8 4118a0e1
	lsl      r2, r2, #0x10            ; 020D09DC 0228a0e1
	asr      r2, r2, #0x10            ; 020D09E0 4228a0e1
	ldr      r3, [r7, #0x28]          ; 020D09E4 283097e5
	lsl      r3, r3, #0x10            ; 020D09E8 0338a0e1
	asr      r3, r3, #0x10            ; 020D09EC 4338a0e1
	bl       ResourceLoadFromTemplate ; 020D09F0 8d9dffeb
	mov      r0, r6                   ; 020D09F4 0600a0e1
	bl       ResourceRefAcquire       ; 020D09F8 cbe0feeb
	mov      r0, #9                   ; 020D09FC 0900a0e3
	bl       MenuSub_020D5B6C         ; 020D0A00 591400eb
	mov      r1, r0                   ; 020D0A04 0010a0e1
	ldr      r0, [r7, #0x28]          ; 020D0A08 280097e5
	lsl      r0, r0, #0x10            ; 020D0A0C 0008a0e1
	asr      r0, r0, #0x10            ; 020D0A10 4008a0e1
	str      r0, [sp]                 ; 020D0A14 00008de5
	ldr      r0, [r7, #0x8c]          ; 020D0A18 8c0097e5
	ldr      r2, [r7, #0x20]          ; 020D0A1C 202097e5
	ldr      r0, [r0]                 ; 020D0A20 000090e5
	lsl      r2, r2, #0x10            ; 020D0A24 0228a0e1
	asr      r2, r2, #0x10            ; 020D0A28 4228a0e1
	ldr      r3, [r7, #0x24]          ; 020D0A2C 243097e5
	sub      r3, r3, #1               ; 020D0A30 013043e2
	lsl      r3, r3, #0x10            ; 020D0A34 0338a0e1
	asr      r3, r3, #0x10            ; 020D0A38 4338a0e1
	bl       CanvasCreateFromTemplate ; 020D0A3C 379effeb
	ldr      r0, [r7, #0x8c]          ; 020D0A40 8c0097e5
	ldr      r0, [r0]                 ; 020D0A44 000090e5
	bl       CanvasClear              ; 020D0A48 20e2feeb
	mov      r0, r7                   ; 020D0A4C 0700a0e1
	mov      r1, r5                   ; 020D0A50 0510a0e1
	bl       UiMsgSlotLoad            ; 020D0A54 a0ddffeb
	mov      r2, r4                   ; 020D0A58 0420a0e1
	mov      r0, r7                   ; 020D0A5C 0700a0e1
	mov      r1, #3                   ; 020D0A60 0310a0e3
	bl       UiBuildItemList          ; 020D0A64 0adaffeb
	ldr      r2, [r7, #0x8c]          ; 020D0A68 8c2097e5
	mov      r1, r5                   ; 020D0A6C 0510a0e1
	add      r2, r2, #0x200           ; 020D0A70 022c82e2
	strh     r0, [r2, #0x10]          ; 020D0A74 b001c2e1
	mov      r0, r7                   ; 020D0A78 0700a0e1
	mov      r2, #0x47                ; 020D0A7C 4720a0e3
	bl       UiMsgSlotGetString       ; 020D0A80 afddffeb
	ldr      r2, [r7, #0x8c]          ; 020D0A84 8c2097e5
	mov      r1, #4                   ; 020D0A88 0410a0e3
	add      r2, r2, #0x200           ; 020D0A8C 022c82e2
	ldrsh    r4, [r2, #0x10]          ; 020D0A90 f041d2e1
	mov      r2, r6                   ; 020D0A94 0620a0e1
	mov      r3, r6                   ; 020D0A98 0630a0e1
	str      r4, [sp]                 ; 020D0A9C 00408de5
	str      r0, [sp, #4]             ; 020D0AA0 04008de5
	mov      r0, r7                   ; 020D0AA4 0700a0e1
	bl       MenuSub_020C67B0         ; 020D0AA8 40d7ffeb
	ldr      r0, [r7, #0x8c]          ; 020D0AAC 8c0097e5
	add      r0, r0, #0x200           ; 020D0AB0 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D0AB4 f001d0e1
	cmp      r0, #0                   ; 020D0AB8 000050e3
	bne      .loc_020D0AC8            ; 020D0ABC 0100001a
	mov      r0, r5                   ; 020D0AC0 0500a0e1
	b        .loc_020D0ACC            ; 020D0AC4 000000ea
.loc_020D0AC8:
	mov      r0, r6                   ; 020D0AC8 0600a0e1
.loc_020D0ACC:
	bl       Sub_020930A8             ; 020D0ACC 7509ffeb
	mov      r5, #0                   ; 020D0AD0 0050a0e3
	mov      r0, r7                   ; 020D0AD4 0700a0e1
	mov      r1, r5                   ; 020D0AD8 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020D0ADC 1ad8ffeb
	mov      r0, #6                   ; 020D0AE0 0600a0e3
	bl       Thunk_020D5B34           ; 020D0AE4 121400eb
	mov      r1, r0                   ; 020D0AE8 0010a0e1
	mov      r0, r7                   ; 020D0AEC 0700a0e1
	mov      r2, #1                   ; 020D0AF0 0120a0e3
	bl       UiCreateObjects          ; 020D0AF4 89d8ffeb
	mov      r4, #5                   ; 020D0AF8 0540a0e3
.loc_020D0AFC:
	mov      r0, r5                   ; 020D0AFC 0500a0e1
	bl       MenuSub_020D5BA0         ; 020D0B00 261400eb
	ldr      r1, [r7, #0x20]          ; 020D0B04 201097e5
	ldr      r2, [r7, #0x2c]          ; 020D0B08 2c2097e5
	lsl      r1, r1, #0x10            ; 020D0B0C 0118a0e1
	lsl      r2, r2, #0x10            ; 020D0B10 0228a0e1
	mov      r3, r4                   ; 020D0B14 0430a0e1
	asr      r1, r1, #0x10            ; 020D0B18 4118a0e1
	asr      r2, r2, #0x10            ; 020D0B1C 4228a0e1
	bl       MenuSub_020B8E74         ; 020D0B20 d3a0ffeb
	add      r1, r5, #1               ; 020D0B24 011085e2
	ldr      r2, [r7, #0x8c]          ; 020D0B28 8c2097e5
	lsl      r1, r1, #0x10            ; 020D0B2C 0118a0e1
	add      r2, r2, r5, lsl #2       ; 020D0B30 052182e0
	asr      r5, r1, #0x10            ; 020D0B34 4158a0e1
	str      r0, [r2, #0x124]         ; 020D0B38 240182e5
	cmp      r5, #2                   ; 020D0B3C 020055e3
	blt      .loc_020D0AFC            ; 020D0B40 edffffba
	mov      r5, #1                   ; 020D0B44 0150a0e3
	mov      r0, r7                   ; 020D0B48 0700a0e1
	mov      r1, r5                   ; 020D0B4C 0510a0e1
	mov      r2, #0x38                ; 020D0B50 3820a0e3
	bl       UiMsgSlotGetString       ; 020D0B54 7addffeb
	ldr      r2, [r7, #0x8c]          ; 020D0B58 8c2097e5
	mov      r1, r0                   ; 020D0B5C 0010a0e1
	ldr      r0, [r2, #0x124]         ; 020D0B60 240192e5
	bl       MenuSub_020B8F30         ; 020D0B64 f1a0ffeb
	mov      r0, r7                   ; 020D0B68 0700a0e1
	mov      r1, r5                   ; 020D0B6C 0510a0e1
	mov      r2, #0x37                ; 020D0B70 3720a0e3
	bl       UiMsgSlotGetString       ; 020D0B74 72ddffeb
	mov      r1, r0                   ; 020D0B78 0010a0e1
	ldr      r0, [r7, #0x8c]          ; 020D0B7C 8c0097e5
	ldr      r0, [r0, #0x128]         ; 020D0B80 280190e5
	bl       MenuSub_020B8F30         ; 020D0B84 e9a0ffeb
	mov      r4, #0xa                 ; 020D0B88 0a40a0e3
	mov      r0, r4                   ; 020D0B8C 0400a0e1
	bl       Sub_020D5B44             ; 020D0B90 eb1300eb
	mov      r1, r5                   ; 020D0B94 0510a0e1
	mov      r2, r0                   ; 020D0B98 0020a0e1
	mov      r0, r7                   ; 020D0B9C 0700a0e1
	bl       UiMsgSlotGetString       ; 020D0BA0 67ddffeb
	sub      r5, r4, #0xb             ; 020D0BA4 0b5044e2
	ldr      r1, [r7, #0x8c]          ; 020D0BA8 8c1097e5
	mov      r4, #0                   ; 020D0BAC 0040a0e3
	ldr      r6, [r1]                 ; 020D0BB0 006091e5
	mov      r1, r4                   ; 020D0BB4 0410a0e1
	str      r5, [sp]                 ; 020D0BB8 00508de5
	str      r0, [sp, #4]             ; 020D0BBC 04008de5
	mov      r0, r6                   ; 020D0BC0 0600a0e1
	mov      r2, r4                   ; 020D0BC4 0420a0e1
	mov      r3, r4                   ; 020D0BC8 0430a0e1
	bl       CanvasDrawText           ; 020D0BCC aae1feeb
	mov      r0, r6                   ; 020D0BD0 0600a0e1
	bl       CanvasUpload             ; 020D0BD4 b2e1feeb
	mov      r0, r7                   ; 020D0BD8 0700a0e1
	bl       MenuSub_020C879C         ; 020D0BDC eedeffeb
	mov      r2, r4                   ; 020D0BE0 0420a0e1
	mov      r3, r5                   ; 020D0BE4 0530a0e1
	ldr      r0, [r7, #0x8c]          ; 020D0BE8 8c0097e5
	mov      r1, #0xf                 ; 020D0BEC 0f10a0e3
	add      r0, r0, #0x19c           ; 020D0BF0 670f80e2
	bl       Sub_020B8A78             ; 020D0BF4 9f9fffeb
	ldr      r1, [r7, #0x8c]          ; 020D0BF8 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D0BFC d40191e5
	orr      r0, r0, #1               ; 020D0C00 010080e3
	str      r0, [r1, #0x1d4]         ; 020D0C04 d40181e5
	ldr      r1, [r7, #0x8c]          ; 020D0C08 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D0C0C d40191e5
	orr      r0, r0, #2               ; 020D0C10 020080e3
	str      r0, [r1, #0x1d4]         ; 020D0C14 d40181e5
	add      sp, sp, #8               ; 020D0C18 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020D0C1C f880bde8


MenuFarmGoodsListUpdate::
; General logic (not yet identified)
; arm at 0x020D0C20, 0x1C bytes
; calls: TaskGetCurrent, MenuSub_020D0CB4, MenuSub_020D0F40
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D0C20 10402de9
	bl       TaskGetCurrent           ; 020D0C24 45a1feeb
	mov      r4, r0                   ; 020D0C28 0040a0e1
	bl       MenuSub_020D0CB4         ; 020D0C2C 200000eb
	mov      r0, r4                   ; 020D0C30 0400a0e1
	bl       MenuSub_020D0F40         ; 020D0C34 c10000eb
	pop      {r4, pc}                 ; 020D0C38 1080bde8


MenuFarmGoodsListEnd::
; Contains a loop
; arm at 0x020D0C3C, 0x78 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, Sub_02092F3C, UiObjSlotsResetOrFree, MenuSub_020B8F48, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D0C3C 38402de9
	bl       TaskGetCurrent           ; 020D0C40 3ea1feeb
	mov      r4, r0                   ; 020D0C44 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020D0C48 8c0094e5
	ldr      r0, [r0]                 ; 020D0C4C 000090e5
	bl       CanvasFree               ; 020D0C50 ac9dffeb
	mov      r5, #0                   ; 020D0C54 0050a0e3
	mov      r0, r5                   ; 020D0C58 0500a0e1
	bl       ResourceRefRelease       ; 020D0C5C 50e0feeb
	bl       Sub_02092F3C             ; 020D0C60 b508ffeb
	mov      r0, r4                   ; 020D0C64 0400a0e1
	mov      r1, #1                   ; 020D0C68 0110a0e3
	bl       UiObjSlotsResetOrFree    ; 020D0C6C b6d7ffeb
.loc_020D0C70:
	ldr      r0, [r4, #0x8c]          ; 020D0C70 8c0094e5
	add      r0, r0, r5, lsl #2       ; 020D0C74 050180e0
	ldr      r0, [r0, #0x124]         ; 020D0C78 240190e5
	bl       MenuSub_020B8F48         ; 020D0C7C b1a0ffeb
	add      r0, r5, #1               ; 020D0C80 010085e2
	lsl      r0, r0, #0x10            ; 020D0C84 0008a0e1
	asr      r5, r0, #0x10            ; 020D0C88 4058a0e1
	cmp      r5, #2                   ; 020D0C8C 020055e3
	blt      .loc_020D0C70            ; 020D0C90 f6ffffba
	mov      r5, #1                   ; 020D0C94 0150a0e3
	mov      r0, r4                   ; 020D0C98 0400a0e1
	mov      r1, r5                   ; 020D0C9C 0510a0e1
	bl       UiBackgroundFree         ; 020D0CA0 95dcffeb
	mov      r0, r4                   ; 020D0CA4 0400a0e1
	mov      r1, r5                   ; 020D0CA8 0510a0e1
	bl       UiMsgSlotFree            ; 020D0CAC 1eddffeb
	pop      {r3, r4, r5, pc}         ; 020D0CB0 3880bde8


MenuSub_020D0CB4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020D0CB4, 0x244 bytes
; calls: Sub_020B8A98, Sub_0209310C, Sub_020936E4, ItemGetRecord, MsgGetStringBank7, Sub_02093398, Sub_0209320C, MiCpuFill8 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D0CB4 f84f2de9
	sub      sp, sp, #0x10            ; 020D0CB8 10d04de2
	mov      sl, r0                   ; 020D0CBC 00a0a0e1
	ldr      r1, [sl, #0x8c]          ; 020D0CC0 8c109ae5
	add      r0, r1, #0x200           ; 020D0CC4 020c81e2
	ldrsh    r0, [r0, #0x10]          ; 020D0CC8 f001d0e1
	cmp      r0, #0                   ; 020D0CCC 000050e3
	addle    sp, sp, #0x10            ; 020D0CD0 10d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D0CD4 f88fbdd8
	add      r0, r1, #0x19c           ; 020D0CD8 670f81e2
	bl       Sub_020B8A98             ; 020D0CDC 6d9fffeb
	ldr      r1, [sl, #0x8c]          ; 020D0CE0 8c109ae5
	add      r2, sp, #8               ; 020D0CE4 08208de2
	add      r0, r1, #0x100           ; 020D0CE8 010c81e2
	ldrsh    r0, [r0, #0xa2]          ; 020D0CEC f20ad0e1
	cmp      r0, #1                   ; 020D0CF0 010050e3
	ldreq    r0, [r1, #0x1d4]         ; 020D0CF4 d4019105
	orreq    r0, r0, #2               ; 020D0CF8 02008003
	streq    r0, [r1, #0x1d4]         ; 020D0CFC d4018105
	add      r0, sp, #0xc             ; 020D0D00 0c008de2
	add      r1, sp, #0xa             ; 020D0D04 0a108de2
	bl       Sub_0209310C             ; 020D0D08 ff08ffeb
	bl       Sub_020936E4             ; 020D0D0C 740affeb
	cmp      r0, #1                   ; 020D0D10 010050e3
	beq      .loc_020D0D28            ; 020D0D14 0300000a
	ldr      r0, [sl, #0x8c]          ; 020D0D18 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D0D1C d40190e5
	tst      r0, #1                   ; 020D0D20 010010e3
	beq      .loc_020D0EBC            ; 020D0D24 6400000a
.loc_020D0D28:
	ldr      r2, [sl, #0x8c]          ; 020D0D28 8c209ae5
	ldrsh    r1, [sp, #0xc]           ; 020D0D2C fc10dde1
	add      r0, r2, #0x200           ; 020D0D30 020c82e2
	ldrsh    r0, [r0, #0x10]          ; 020D0D34 f001d0e1
	ldr      r7, [r2, #0x1c4]         ; 020D0D38 c47192e5
	cmp      r1, #0                   ; 020D0D3C 000051e3
	str      r0, [sp, #4]             ; 020D0D40 04008de5
	mov      r6, #0                   ; 020D0D44 0060a0e3
	ble      .loc_020D0E68            ; 020D0D48 460000da
	mov      r5, r6                   ; 020D0D4C 0650a0e1
	mov      fp, #0xa                 ; 020D0D50 0ab0a0e3
	mov      r4, #1                   ; 020D0D54 0140a0e3
.loc_020D0D58:
	ldrsh    r0, [sp, #0xa]           ; 020D0D58 fa00dde1
	add      r1, r6, r0               ; 020D0D5C 001086e0
	mov      r0, #0x1c                ; 020D0D60 1c00a0e3
	mul      r0, r1, r0               ; 020D0D64 910000e0
	ldrsh    r0, [r7, r0]             ; 020D0D68 f00097e1
	bl       ItemGetRecord            ; 020D0D6C dc6effeb
	ldrsh    r0, [r0, #4]             ; 020D0D70 f400d0e1
	bl       MsgGetStringBank7        ; 020D0D74 bed500eb
	str      r0, [sp]                 ; 020D0D78 00008de5
	mov      r0, r6                   ; 020D0D7C 0600a0e1
	mov      r1, r5                   ; 020D0D80 0510a0e1
	mov      r2, #0x20                ; 020D0D84 2020a0e3
	mov      r3, r5                   ; 020D0D88 0530a0e1
	bl       Sub_02093398             ; 020D0D8C 8109ffeb
	mov      r0, r6                   ; 020D0D90 0600a0e1
	mov      r1, #0xc                 ; 020D0D94 0c10a0e3
	bl       Sub_0209320C             ; 020D0D98 1b09ffeb
	mov      r0, #0xa                 ; 020D0D9C 0a00a0e3
	mul      r8, r6, r0               ; 020D0DA0 960008e0
	ldr      r1, [sl, #0x8c]          ; 020D0DA4 8c109ae5
	mov      r2, fp                   ; 020D0DA8 0b20a0e1
	ldr      r0, [r1, #0x224]         ; 020D0DAC 240291e5
	mov      r1, r5                   ; 020D0DB0 0510a0e1
	add      sb, r0, r8               ; 020D0DB4 089080e0
	mov      r0, sb                   ; 020D0DB8 0900a0e1
	bl       MiCpuFill8               ; 020D0DBC 71dcfceb
	ldrsh    r0, [sp, #0xa]           ; 020D0DC0 fa00dde1
	mov      r1, sb                   ; 020D0DC4 0910a0e1
	mov      r2, r4                   ; 020D0DC8 0420a0e1
	add      r3, r6, r0               ; 020D0DCC 003086e0
	mov      r0, #0x1c                ; 020D0DD0 1c00a0e3
	mla      r0, r3, r0, r7           ; 020D0DD4 937020e0
	ldrsh    r0, [r0, #4]             ; 020D0DD8 f400d0e1
	bl       Sub_02093534             ; 020D0DDC d409ffeb
	str      sb, [sp]                 ; 020D0DE0 00908de5
	mov      r0, r6                   ; 020D0DE4 0600a0e1
	mov      r1, r4                   ; 020D0DE8 0410a0e1
	mov      r2, #0x80                ; 020D0DEC 8020a0e3
	mov      r3, r5                   ; 020D0DF0 0530a0e1
	bl       Sub_02093398             ; 020D0DF4 6709ffeb
	ldr      r2, [sl, #0x8c]          ; 020D0DF8 8c209ae5
	add      r0, r8, #0x3c            ; 020D0DFC 3c0088e2
	ldr      r3, [r2, #0x224]         ; 020D0E00 243292e5
	mov      r1, r5                   ; 020D0E04 0510a0e1
	add      r8, r3, r0               ; 020D0E08 008083e0
	mov      r2, fp                   ; 020D0E0C 0b20a0e1
	mov      r0, r8                   ; 020D0E10 0800a0e1
	bl       MiCpuFill8               ; 020D0E14 5bdcfceb
	ldrsh    r0, [sp, #0xa]           ; 020D0E18 fa00dde1
	mov      r1, r8                   ; 020D0E1C 0810a0e1
	mov      r2, r4                   ; 020D0E20 0420a0e1
	add      r3, r6, r0               ; 020D0E24 003086e0
	mov      r0, #0x1c                ; 020D0E28 1c00a0e3
	mla      r0, r3, r0, r7           ; 020D0E2C 937020e0
	ldrsh    r0, [r0, #2]             ; 020D0E30 f200d0e1
	bl       Sub_02093534             ; 020D0E34 be09ffeb
	str      r8, [sp]                 ; 020D0E38 00808de5
	mov      r0, r6                   ; 020D0E3C 0600a0e1
	mov      r1, #2                   ; 020D0E40 0210a0e3
	mov      r2, #0xb8                ; 020D0E44 b820a0e3
	mov      r3, r5                   ; 020D0E48 0530a0e1
	bl       Sub_02093398             ; 020D0E4C 5109ffeb
	add      r0, r6, #1               ; 020D0E50 010086e2
	lsl      r0, r0, #0x10            ; 020D0E54 0008a0e1
	ldrsh    r1, [sp, #0xc]           ; 020D0E58 fc10dde1
	asr      r6, r0, #0x10            ; 020D0E5C 4068a0e1
	cmp      r1, r0, asr #16          ; 020D0E60 400851e1
	bgt      .loc_020D0D58            ; 020D0E64 bbffffca
.loc_020D0E68:
	ldr      r0, [sp, #4]             ; 020D0E68 04009de5
	bl       Sub_02092F8C             ; 020D0E6C 4608ffeb
	ldr      r3, [sl, #0x8c]          ; 020D0E70 8c309ae5
	mov      r0, #0x1c                ; 020D0E74 1c00a0e3
	ldr      r1, [r3, #0x1d4]         ; 020D0E78 d41193e5
	mov      r2, #0                   ; 020D0E7C 0020a0e3
	bic      r1, r1, #1               ; 020D0E80 0110c1e3
	str      r1, [r3, #0x1d4]         ; 020D0E84 d41183e5
	ldrsh    r5, [sp, #0xa]           ; 020D0E88 fa50dde1
	ldrsh    r4, [sp, #8]             ; 020D0E8C f840dde1
	ldr      r1, [sl, #0x8c]          ; 020D0E90 8c109ae5
	sub      r3, r2, #1               ; 020D0E94 013042e2
	add      r4, r5, r4               ; 020D0E98 044085e0
	mul      r0, r4, r0               ; 020D0E9C 940000e0
	ldrsh    r4, [r7, r0]             ; 020D0EA0 f04097e1
	add      r0, r1, #0x200           ; 020D0EA4 020c81e2
	mov      r1, #0xf                 ; 020D0EA8 0f10a0e3
	strh     r4, [r0, #0x18]          ; 020D0EAC b841c0e1
	ldr      r0, [sl, #0x8c]          ; 020D0EB0 8c009ae5
	add      r0, r0, #0x19c           ; 020D0EB4 670f80e2
	bl       Sub_020B8A78             ; 020D0EB8 ee9effeb
.loc_020D0EBC:
	ldr      r1, [sl, #0x8c]          ; 020D0EBC 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020D0EC0 d40191e5
	tst      r0, #2                   ; 020D0EC4 020010e3
	addeq    sp, sp, #0x10            ; 020D0EC8 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D0ECC f88fbd08
	add      r0, r1, #0x200           ; 020D0ED0 020c81e2
	ldrsh    r1, [r0, #0x18]          ; 020D0ED4 f811d0e1
	mov      r0, sl                   ; 020D0ED8 0a00a0e1
	bl       MenuSub_020D0EF8         ; 020D0EDC 050000eb
	ldr      r1, [sl, #0x8c]          ; 020D0EE0 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020D0EE4 d40191e5
	bic      r0, r0, #2               ; 020D0EE8 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020D0EEC d40181e5
	add      sp, sp, #0x10            ; 020D0EF0 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D0EF4 f88fbde8


MenuSub_020D0EF8::
; General logic (not yet identified)
; arm at 0x020D0EF8, 0x48 bytes
; calls: Sub_020BBA54
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020D0EF8 00402de9
	sub      sp, sp, #0x14            ; 020D0EFC 14d04de2
	mov      r3, #4                   ; 020D0F00 0430a0e3
	add      r2, sp, #4               ; 020D0F04 04208de2
	sub      ip, sp, #0xc             ; 020D0F08 0cc04de2
	mov      lr, r0                   ; 020D0F0C 00e0a0e1
	str      r3, [sp, #4]             ; 020D0F10 04308de5
	strh     r1, [sp, #0xc]           ; 020D0F14 bc10cde1
	ldm      r2, {r0, r1, r2, r3}     ; 020D0F18 0f0092e8
	stm      ip, {r0, r1, r2, r3}     ; 020D0F1C 0f008ce8
	ldr      r0, [lr, #0x1c]          ; 020D0F20 1c009ee5
	ldm      ip, {r1, r2, r3}         ; 020D0F24 0e009ce8
	rsb      r0, r0, #1               ; 020D0F28 010060e2
	lsl      r0, r0, #0x10            ; 020D0F2C 0008a0e1
	asr      r0, r0, #0x10            ; 020D0F30 4008a0e1
	bl       Sub_020BBA54             ; 020D0F34 c6aaffeb
	add      sp, sp, #0x14            ; 020D0F38 14d08de2
	ldm      sp!, {pc}                ; 020D0F3C 0080bde8


MenuSub_020D0F40::
; General logic (not yet identified)
; arm at 0x020D0F40, 0xD4 bytes
; calls: PadGetPressed, MenuSub_020D5B90, TouchFindRect, UiFadeOut, SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D0F40 f8402de9
	mov      r6, r0                   ; 020D0F44 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020D0F48 8c0096e5
	mov      r4, #0                   ; 020D0F4C 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D0F50 d40190e5
	tst      r0, #0x10000000          ; 020D0F54 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D0F58 f880bd18
	bl       PadGetPressed            ; 020D0F5C 17a5feeb
	mov      r7, r0                   ; 020D0F60 0070a0e1
	mov      r0, r4                   ; 020D0F64 0400a0e1
	bl       MenuSub_020D5B90         ; 020D0F68 081300eb
	mov      r5, #1                   ; 020D0F6C 0150a0e3
	mov      r1, r0                   ; 020D0F70 0010a0e1
	mov      r0, r4                   ; 020D0F74 0400a0e1
	mov      r2, r5                   ; 020D0F78 0520a0e1
	bl       TouchFindRect            ; 020D0F7C e29effeb
	mov      r0, r4                   ; 020D0F80 0400a0e1
	bl       MenuSub_020D5B90         ; 020D0F84 011300eb
	mov      r1, r0                   ; 020D0F88 0010a0e1
	mov      r0, r5                   ; 020D0F8C 0500a0e1
	mov      r2, r5                   ; 020D0F90 0520a0e1
	bl       TouchFindRect            ; 020D0F94 dc9effeb
	tst      r7, #2                   ; 020D0F98 020017e3
	mov      r5, r0                   ; 020D0F9C 0050a0e1
	bne      .loc_020D0FAC            ; 020D0FA0 0100001a
	cmp      r5, #0                   ; 020D0FA4 000055e3
	bne      .loc_020D0FB0            ; 020D0FA8 0000001a
.loc_020D0FAC:
	mov      r4, #1                   ; 020D0FAC 0140a0e3
.loc_020D0FB0:
	cmp      r4, #0                   ; 020D0FB0 000054e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D0FB4 f880bd08
	ldr      r1, [r6, #0x8c]          ; 020D0FB8 8c1096e5
	cmp      r4, #1                   ; 020D0FBC 010054e3
	ldr      r0, [r1, #0x1d4]         ; 020D0FC0 d40191e5
	orr      r0, r0, #2               ; 020D0FC4 020080e3
	str      r0, [r1, #0x1d4]         ; 020D0FC8 d40181e5
	popne    {r3, r4, r5, r6, r7, pc} ; 020D0FCC f880bd18
	bl       UiFadeOut                ; 020D0FD0 cfdcffeb
	ldr      r0, [r6, #0x8c]          ; 020D0FD4 8c0096e5
	mov      r1, #0x17                ; 020D0FD8 1710a0e3
	str      r1, [r0, #0x1d8]         ; 020D0FDC d81180e5
	ldr      r0, [r6, #0x8c]          ; 020D0FE0 8c0096e5
	add      r0, r0, #0x200           ; 020D0FE4 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D0FE8 f001d0e1
	cmp      r0, #0                   ; 020D0FEC 000050e3
	bne      .loc_020D1000            ; 020D0FF0 0200001a
	mov      r0, #2                   ; 020D0FF4 0200a0e3
	bl       SoundEffectPlay          ; 020D0FF8 75ecfeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020D0FFC f880bde8
.loc_020D1000:
	cmp      r5, #0                   ; 020D1000 000055e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D1004 f880bd18
	mov      r0, #2                   ; 020D1008 0200a0e3
	bl       SoundEffectPlay          ; 020D100C 70ecfeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020D1010 f880bde8


MenuKeyItemInfoStart::
; Contains a loop
; arm at 0x020D1014, 0x1A4 bytes
; calls: MenuSub_020D5BB4, UiBackgroundLoad, MenuSub_020D5BFC, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020D5BEC, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D1014 f8402de9
	sub      sp, sp, #8               ; 020D1018 08d04de2
	mov      r5, r0                   ; 020D101C 0050a0e1
	mov      r4, #0                   ; 020D1020 0040a0e3
	ldr      r1, [r5, #0x8c]          ; 020D1024 8c1095e5
	mov      r0, r4                   ; 020D1028 0400a0e1
	str      r4, [r1, #0x1d4]         ; 020D102C d44181e5
	bl       MenuSub_020D5BB4         ; 020D1030 df1200eb
	mov      r6, #1                   ; 020D1034 0160a0e3
	mov      r1, r0                   ; 020D1038 0010a0e1
	mov      r0, r5                   ; 020D103C 0500a0e1
	mov      r2, r6                   ; 020D1040 0620a0e1
	bl       UiBackgroundLoad         ; 020D1044 81dbffeb
	mov      r0, r4                   ; 020D1048 0400a0e1
	bl       MenuSub_020D5BFC         ; 020D104C ea1200eb
	sub      r1, r6, #2               ; 020D1050 021046e2
	str      r1, [sp]                 ; 020D1054 00108de5
	str      r1, [sp, #4]             ; 020D1058 04108de5
	ldr      r1, [r5, #0x20]          ; 020D105C 201095e5
	ldr      r2, [r5, #0x24]          ; 020D1060 242095e5
	lsl      r1, r1, #0x10            ; 020D1064 0118a0e1
	asr      r1, r1, #0x10            ; 020D1068 4118a0e1
	lsl      r2, r2, #0x10            ; 020D106C 0228a0e1
	asr      r2, r2, #0x10            ; 020D1070 4228a0e1
	ldr      r3, [r5, #0x28]          ; 020D1074 283095e5
	lsl      r3, r3, #0x10            ; 020D1078 0338a0e1
	asr      r3, r3, #0x10            ; 020D107C 4338a0e1
	bl       ResourceLoadFromTemplate ; 020D1080 e99bffeb
	mov      r0, r4                   ; 020D1084 0400a0e1
	bl       ResourceRefAcquire       ; 020D1088 27dffeeb
	mov      r0, #3                   ; 020D108C 0300a0e3
	bl       ResourceRefAcquire       ; 020D1090 25dffeeb
.loc_020D1094:
	mov      r0, r4                   ; 020D1094 0400a0e1
	bl       MenuSub_020D5BEC         ; 020D1098 d31200eb
	ldr      r2, [r5, #0x28]          ; 020D109C 282095e5
	mov      r1, r0                   ; 020D10A0 0010a0e1
	lsl      r0, r2, #0x10            ; 020D10A4 0208a0e1
	asr      r0, r0, #0x10            ; 020D10A8 4008a0e1
	str      r0, [sp]                 ; 020D10AC 00008de5
	ldr      r0, [r5, #0x24]          ; 020D10B0 240095e5
	ldr      r6, [r5, #0x8c]          ; 020D10B4 8c6095e5
	ldr      r2, [r5, #0x20]          ; 020D10B8 202095e5
	sub      r0, r0, #1               ; 020D10BC 010040e2
	lsl      r2, r2, #0x10            ; 020D10C0 0228a0e1
	lsl      r3, r0, #0x10            ; 020D10C4 0038a0e1
	ldr      r0, [r6, r4, lsl #2]     ; 020D10C8 040196e7
	asr      r2, r2, #0x10            ; 020D10CC 4228a0e1
	asr      r3, r3, #0x10            ; 020D10D0 4338a0e1
	bl       CanvasCreateFromTemplate ; 020D10D4 919cffeb
	ldr      r0, [r5, #0x8c]          ; 020D10D8 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D10DC 040190e7
	bl       CanvasClear              ; 020D10E0 7ae0feeb
	add      r0, r4, #1               ; 020D10E4 010084e2
	lsl      r0, r0, #0x10            ; 020D10E8 0008a0e1
	asr      r4, r0, #0x10            ; 020D10EC 4048a0e1
	cmp      r4, #3                   ; 020D10F0 030054e3
	blt      .loc_020D1094            ; 020D10F4 e6ffffba
	mov      r0, r5                   ; 020D10F8 0500a0e1
	mov      r1, #3                   ; 020D10FC 0310a0e3
	mov      r2, #7                   ; 020D1100 0720a0e3
	bl       MenuSub_020C83D8         ; 020D1104 b3dcffeb
	bl       MsgAllocSlot             ; 020D1108 2e52ffeb
	ldr      r1, [r5, #0x8c]          ; 020D110C 8c1095e5
	mov      r6, #0                   ; 020D1110 0060a0e3
	str      r0, [r1, #0x18c]         ; 020D1114 8c0181e5
	ldr      r0, [r5, #0x8c]          ; 020D1118 8c0095e5
	mov      r1, r6                   ; 020D111C 0610a0e1
	ldr      r0, [r0, #0x18c]         ; 020D1120 8c0190e5
	bl       MsgSetupPack4            ; 020D1124 0ad500eb
	mov      r0, r5                   ; 020D1128 0500a0e1
	mov      r1, r6                   ; 020D112C 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020D1130 85d6ffeb
	mov      r0, r6                   ; 020D1134 0600a0e1
	bl       Thunk_020D5BC8           ; 020D1138 a21200eb
	mov      r1, r0                   ; 020D113C 0010a0e1
	mov      r0, r5                   ; 020D1140 0500a0e1
	mov      r2, #2                   ; 020D1144 0220a0e3
	bl       UiCreateObjects          ; 020D1148 f4d6ffeb
	mov      r0, r5                   ; 020D114C 0500a0e1
	mov      r4, #1                   ; 020D1150 0140a0e3
	mov      r1, r4                   ; 020D1154 0410a0e1
	bl       UiMsgSlotLoad            ; 020D1158 dfdbffeb
	mov      r0, r6                   ; 020D115C 0600a0e1
	bl       Sub_020D5BD8             ; 020D1160 9c1200eb
	mov      r2, r0                   ; 020D1164 0020a0e1
	mov      r0, r5                   ; 020D1168 0500a0e1
	mov      r1, r4                   ; 020D116C 0410a0e1
	bl       UiMsgSlotGetString       ; 020D1170 f3dbffeb
	sub      r4, r4, #2               ; 020D1174 024044e2
	ldr      r2, [r5, #0x8c]          ; 020D1178 8c2095e5
	mov      r1, r6                   ; 020D117C 0610a0e1
	ldr      r7, [r2, #8]             ; 020D1180 087092e5
	mov      r2, r6                   ; 020D1184 0620a0e1
	mov      r3, r6                   ; 020D1188 0630a0e1
	str      r4, [sp]                 ; 020D118C 00408de5
	str      r0, [sp, #4]             ; 020D1190 04008de5
	mov      r0, r7                   ; 020D1194 0700a0e1
	bl       CanvasDrawText           ; 020D1198 37e0feeb
	mov      r0, r7                   ; 020D119C 0700a0e1
	bl       CanvasUpload             ; 020D11A0 3fe0feeb
	mov      r0, r5                   ; 020D11A4 0500a0e1
	mov      r1, r4                   ; 020D11A8 0410a0e1
	bl       Sub_020D126C             ; 020D11AC 2e0000eb
	add      sp, sp, #8               ; 020D11B0 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020D11B4 f880bde8


MenuKeyItemInfoUpdate::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D11B8, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020D11B8 00c09fe5
	bx       ip                       ; 020D11BC 1cff2fe1
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020D11C0


MenuKeyItemInfoEnd::
; Contains a loop
; arm at 0x020D11C4, 0x78 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, MsgFreeSlot_021065F0, UiObjSlotsResetOrFree, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D11C4 38402de9
	bl       TaskGetCurrent           ; 020D11C8 dc9ffeeb
	mov      r5, r0                   ; 020D11CC 0050a0e1
	mov      r4, #0                   ; 020D11D0 0040a0e3
.loc_020D11D4:
	ldr      r0, [r5, #0x8c]          ; 020D11D4 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D11D8 040190e7
	bl       CanvasFree               ; 020D11DC 499cffeb
	add      r0, r4, #1               ; 020D11E0 010084e2
	lsl      r0, r0, #0x10            ; 020D11E4 0008a0e1
	asr      r4, r0, #0x10            ; 020D11E8 4048a0e1
	cmp      r4, #3                   ; 020D11EC 030054e3
	blt      .loc_020D11D4            ; 020D11F0 f7ffffba
	mov      r0, #0                   ; 020D11F4 0000a0e3
	bl       ResourceRefRelease       ; 020D11F8 e9defeeb
	mov      r0, #3                   ; 020D11FC 0300a0e3
	bl       ResourceRefRelease       ; 020D1200 e7defeeb
	ldr      r0, [r5, #0x8c]          ; 020D1204 8c0095e5
	ldr      r0, [r0, #0x18c]         ; 020D1208 8c0190e5
	bl       MsgFreeSlot_021065F0     ; 020D120C f7d400eb
	mov      r4, #1                   ; 020D1210 0140a0e3
	mov      r0, r5                   ; 020D1214 0500a0e1
	mov      r1, r4                   ; 020D1218 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D121C 4ad6ffeb
	mov      r0, r5                   ; 020D1220 0500a0e1
	mov      r1, r4                   ; 020D1224 0410a0e1
	bl       UiBackgroundFree         ; 020D1228 33dbffeb
	mov      r0, r5                   ; 020D122C 0500a0e1
	mov      r1, r4                   ; 020D1230 0410a0e1
	bl       UiMsgSlotFree            ; 020D1234 bcdbffeb
	pop      {r3, r4, r5, pc}         ; 020D1238 3880bde8


MenuKeyItemInfoEvent::
; General logic (not yet identified)
; arm at 0x020D123C, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020D123C 0f002de9


Sub_020D1240::
; General logic (not yet identified)
; arm at 0x020D1240, 0x2C bytes
; calls: Sub_020D126C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D1240 08402de9
	ldr      r1, [sp, #0xc]           ; 020D1244 0c109de5
	cmp      r1, #2                   ; 020D1248 020051e3
	popne    {r3, lr}                 ; 020D124C 0840bd18
	addne    sp, sp, #0x10            ; 020D1250 10d08d12
	bxne     lr                       ; 020D1254 1eff2f11
	ldrsh    r1, [sp, #0x14]          ; 020D1258 f411dde1
	bl       Sub_020D126C             ; 020D125C 020000eb
	pop      {r3, lr}                 ; 020D1260 0840bde8
	add      sp, sp, #0x10            ; 020D1264 10d08de2
	bx       lr                       ; 020D1268 1eff2fe1


Sub_020D126C::
; Contains a loop
; arm at 0x020D126C, 0x1B4 bytes
; calls: ObjFlagsSet, ItemGetRecord, MsgGetStringBank7, Format_0210659C, CanvasClear, CanvasDrawText, CanvasUpload, Sub_020D1954 ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020D126C f0472de9
	sub      sp, sp, #8               ; 020D1270 08d04de2
	mov      r7, r0                   ; 020D1274 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D1278 8c0097e5
	mov      r4, #2                   ; 020D127C 0240a0e3
	ldr      r0, [r0, #0x2c]          ; 020D1280 2c0090e5
	mov      r6, r1                   ; 020D1284 0160a0e1
	mov      r1, r4                   ; 020D1288 0410a0e1
	bl       ObjFlagsSet              ; 020D128C 7ccffeeb
	sub      r0, r4, #3               ; 020D1290 030044e2
	cmp      r6, r0                   ; 020D1294 000056e1
	addeq    sp, sp, #8               ; 020D1298 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D129C f087bd08
	mov      r0, r6                   ; 020D12A0 0600a0e1
	bl       ItemGetRecord            ; 020D12A4 8e6dffeb
	mov      r5, r0                   ; 020D12A8 0050a0e1
	ldrsh    r0, [r5, #4]             ; 020D12AC f400d5e1
	bl       MsgGetStringBank7        ; 020D12B0 6fd400eb
	ldr      r2, [r7, #0x8c]          ; 020D12B4 8c2097e5
	mov      r4, r0                   ; 020D12B8 0040a0e1
	ldrsh    r1, [r5, #6]             ; 020D12BC f610d5e1
	ldr      r0, [r2, #0x18c]         ; 020D12C0 8c0192e5
	bl       Format_0210659C          ; 020D12C4 b4d400eb
	mov      r5, r0                   ; 020D12C8 0050a0e1
	cmp      r4, #0                   ; 020D12CC 000054e3
	cmpne    r5, #0                   ; 020D12D0 00005513
	addeq    sp, sp, #8               ; 020D12D4 08d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D12D8 f087bd08
	mov      r8, #0                   ; 020D12DC 0080a0e3
.loc_020D12E0:
	ldr      r0, [r7, #0x8c]          ; 020D12E0 8c0097e5
	ldr      r0, [r0, r8, lsl #2]     ; 020D12E4 080190e7
	bl       CanvasClear              ; 020D12E8 f8dffeeb
	add      r0, r8, #1               ; 020D12EC 010088e2
	lsl      r0, r0, #0x10            ; 020D12F0 0008a0e1
	asr      r8, r0, #0x10            ; 020D12F4 4088a0e1
	cmp      r8, #2                   ; 020D12F8 020058e3
	blt      .loc_020D12E0            ; 020D12FC f7ffffba
	ldr      r0, [r7, #0x8c]          ; 020D1300 8c0097e5
	mov      r8, #0                   ; 020D1304 0080a0e3
	ldr      sl, [r0]                 ; 020D1308 00a090e5
	mvn      sb, #0                   ; 020D130C 0090e0e3
	str      sb, [sp]                 ; 020D1310 00908de5
	mov      r0, sl                   ; 020D1314 0a00a0e1
	mov      r1, r8                   ; 020D1318 0810a0e1
	mov      r2, r8                   ; 020D131C 0820a0e1
	mov      r3, r8                   ; 020D1320 0830a0e1
	str      r4, [sp, #4]             ; 020D1324 04408de5
	bl       CanvasDrawText           ; 020D1328 d3dffeeb
	mov      r0, sl                   ; 020D132C 0a00a0e1
	bl       CanvasUpload             ; 020D1330 dbdffeeb
	ldr      r0, [r7, #0x8c]          ; 020D1334 8c0097e5
	mov      r1, r8                   ; 020D1338 0810a0e1
	ldr      r4, [r0, #4]             ; 020D133C 044090e5
	mov      r2, r8                   ; 020D1340 0820a0e1
	str      sb, [sp]                 ; 020D1344 00908de5
	str      r5, [sp, #4]             ; 020D1348 04508de5
	mov      r3, r8                   ; 020D134C 0830a0e1
	mov      r0, r4                   ; 020D1350 0400a0e1
	bl       CanvasDrawText           ; 020D1354 c8dffeeb
	mov      r0, r4                   ; 020D1358 0400a0e1
	bl       CanvasUpload             ; 020D135C d0dffeeb
	lsl      r0, r6, #0x10            ; 020D1360 0608a0e1
	asr      r0, r0, #0x10            ; 020D1364 4008a0e1
	bl       Sub_020D1954             ; 020D1368 790100eb
	cmp      r0, #0                   ; 020D136C 000050e3
	bne      .loc_020D13B4            ; 020D1370 0f00001a
	ldr      r0, [r7, #0x8c]          ; 020D1374 8c0097e5
	ldr      r0, [r0, #0x2c]          ; 020D1378 2c0090e5
	bl       ObjDestroy               ; 020D137C 88cefeeb
	mov      r0, #1                   ; 020D1380 0100a0e3
	bl       Thunk_020D5BC8           ; 020D1384 0f1200eb
	ldr      r1, [r7, #0x20]          ; 020D1388 201097e5
	ldr      r2, [r7, #0x2c]          ; 020D138C 2c2097e5
	lsl      r1, r1, #0x10            ; 020D1390 0118a0e1
	lsl      r2, r2, #0x10            ; 020D1394 0228a0e1
	asr      r1, r1, #0x10            ; 020D1398 4118a0e1
	asr      r2, r2, #0x10            ; 020D139C 4228a0e1
	bl       Thunk_020B805C           ; 020D13A0 2d9bffeb
	ldr      r1, [r7, #0x8c]          ; 020D13A4 8c1097e5
	add      sp, sp, #8               ; 020D13A8 08d08de2
	str      r0, [r1, #0x2c]          ; 020D13AC 2c0081e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D13B0 f087bde8
.loc_020D13B4:
	mov      r0, #4                   ; 020D13B4 0400a0e3
	bl       Sub_020D5BD8             ; 020D13B8 061200eb
	mov      r5, r0                   ; 020D13BC 0050a0e1
	mov      r0, #5                   ; 020D13C0 0500a0e3
	bl       Sub_020D5BD8             ; 020D13C4 031200eb
	ldr      r1, [r7, #0x8c]          ; 020D13C8 8c1097e5
	mov      r4, r0                   ; 020D13CC 0040a0e1
	ldr      r0, [r1, #0x2c]          ; 020D13D0 2c0091e5
	bl       ObjDestroy               ; 020D13D4 72cefeeb
	mov      r0, #1                   ; 020D13D8 0100a0e3
	bl       Thunk_020D5BC8           ; 020D13DC f91100eb
	mov      r3, r5                   ; 020D13E0 0530a0e1
	ldr      r1, [r7, #0x20]          ; 020D13E4 201097e5
	ldr      r2, [r7, #0x2c]          ; 020D13E8 2c2097e5
	lsl      r1, r1, #0x10            ; 020D13EC 0118a0e1
	asr      r1, r1, #0x10            ; 020D13F0 4118a0e1
	lsl      r2, r2, #0x10            ; 020D13F4 0228a0e1
	asr      r2, r2, #0x10            ; 020D13F8 4228a0e1
	bl       ObjCreateFromTemplate    ; 020D13FC 1a9bffeb
	mov      r1, r4                   ; 020D1400 0410a0e1
	ldr      r2, [r7, #0x8c]          ; 020D1404 8c2097e5
	str      r0, [r2, #0x2c]          ; 020D1408 2c0082e5
	ldr      r0, [r7, #0x8c]          ; 020D140C 8c0097e5
	ldr      r0, [r0, #0x2c]          ; 020D1410 2c0090e5
	bl       ObjSetAnim               ; 020D1414 b9cefeeb
	add      sp, sp, #8               ; 020D1418 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D141C f087bde8


MenuKeyItemsStart::
; General logic (not yet identified)
; arm at 0x020D1420, 0x1FC bytes
; calls: MenuSub_020D5BB4, UiBackgroundLoad, MenuSub_020D5BFC, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020D5BEC, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D1420 f8402de9
	sub      sp, sp, #8               ; 020D1424 08d04de2
	mov      r6, #0                   ; 020D1428 0060a0e3
	mov      r7, r0                   ; 020D142C 0070a0e1
	mov      r0, r6                   ; 020D1430 0600a0e1
	bl       MenuSub_020D5BB4         ; 020D1434 de1100eb
	mov      r5, #1                   ; 020D1438 0150a0e3
	mov      r1, r0                   ; 020D143C 0010a0e1
	mov      r0, r7                   ; 020D1440 0700a0e1
	mov      r2, r5                   ; 020D1444 0520a0e1
	bl       UiBackgroundLoad         ; 020D1448 80daffeb
	mov      r0, r5                   ; 020D144C 0500a0e1
	bl       MenuSub_020D5BFC         ; 020D1450 e91100eb
	sub      r4, r5, #2               ; 020D1454 024045e2
	str      r4, [sp]                 ; 020D1458 00408de5
	str      r4, [sp, #4]             ; 020D145C 04408de5
	ldr      r1, [r7, #0x20]          ; 020D1460 201097e5
	ldr      r2, [r7, #0x24]          ; 020D1464 242097e5
	lsl      r1, r1, #0x10            ; 020D1468 0118a0e1
	asr      r1, r1, #0x10            ; 020D146C 4118a0e1
	lsl      r2, r2, #0x10            ; 020D1470 0228a0e1
	asr      r2, r2, #0x10            ; 020D1474 4228a0e1
	ldr      r3, [r7, #0x28]          ; 020D1478 283097e5
	lsl      r3, r3, #0x10            ; 020D147C 0338a0e1
	asr      r3, r3, #0x10            ; 020D1480 4338a0e1
	bl       ResourceLoadFromTemplate ; 020D1484 e89affeb
	mov      r0, r6                   ; 020D1488 0600a0e1
	bl       ResourceRefAcquire       ; 020D148C 26defeeb
	mov      r0, #3                   ; 020D1490 0300a0e3
	bl       MenuSub_020D5BEC         ; 020D1494 d41100eb
	mov      r1, r0                   ; 020D1498 0010a0e1
	ldr      r0, [r7, #0x28]          ; 020D149C 280097e5
	lsl      r0, r0, #0x10            ; 020D14A0 0008a0e1
	asr      r0, r0, #0x10            ; 020D14A4 4008a0e1
	str      r0, [sp]                 ; 020D14A8 00008de5
	ldr      r0, [r7, #0x8c]          ; 020D14AC 8c0097e5
	ldr      r2, [r7, #0x20]          ; 020D14B0 202097e5
	ldr      r0, [r0]                 ; 020D14B4 000090e5
	lsl      r2, r2, #0x10            ; 020D14B8 0228a0e1
	asr      r2, r2, #0x10            ; 020D14BC 4228a0e1
	ldr      r3, [r7, #0x24]          ; 020D14C0 243097e5
	sub      r3, r3, #1               ; 020D14C4 013043e2
	lsl      r3, r3, #0x10            ; 020D14C8 0338a0e1
	asr      r3, r3, #0x10            ; 020D14CC 4338a0e1
	bl       CanvasCreateFromTemplate ; 020D14D0 929bffeb
	ldr      r0, [r7, #0x8c]          ; 020D14D4 8c0097e5
	ldr      r0, [r0]                 ; 020D14D8 000090e5
	bl       CanvasClear              ; 020D14DC 7bdffeeb
	mov      r0, r7                   ; 020D14E0 0700a0e1
	mov      r1, r5                   ; 020D14E4 0510a0e1
	bl       UiMsgSlotLoad            ; 020D14E8 fbdaffeb
	mov      r2, r4                   ; 020D14EC 0420a0e1
	mov      r0, r7                   ; 020D14F0 0700a0e1
	mov      r1, #6                   ; 020D14F4 0610a0e3
	bl       UiBuildItemList          ; 020D14F8 65d7ffeb
	ldr      r2, [r7, #0x8c]          ; 020D14FC 8c2097e5
	mov      r1, r5                   ; 020D1500 0510a0e1
	add      r2, r2, #0x200           ; 020D1504 022c82e2
	strh     r0, [r2, #0x10]          ; 020D1508 b001c2e1
	mov      r0, r7                   ; 020D150C 0700a0e1
	mov      r2, #0x47                ; 020D1510 4720a0e3
	bl       UiMsgSlotGetString       ; 020D1514 0adbffeb
	ldr      r2, [r7, #0x8c]          ; 020D1518 8c2097e5
	mov      r1, #4                   ; 020D151C 0410a0e3
	add      r2, r2, #0x200           ; 020D1520 022c82e2
	ldrsh    r4, [r2, #0x10]          ; 020D1524 f041d2e1
	mov      r2, r6                   ; 020D1528 0620a0e1
	mov      r3, r6                   ; 020D152C 0630a0e1
	str      r4, [sp]                 ; 020D1530 00408de5
	str      r0, [sp, #4]             ; 020D1534 04008de5
	mov      r0, r7                   ; 020D1538 0700a0e1
	bl       MenuSub_020C67B0         ; 020D153C 9bd4ffeb
	ldr      r0, [r7, #0x8c]          ; 020D1540 8c0097e5
	add      r0, r0, #0x200           ; 020D1544 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D1548 f001d0e1
	cmp      r0, #0                   ; 020D154C 000050e3
	bne      .loc_020D155C            ; 020D1550 0100001a
	mov      r0, r5                   ; 020D1554 0500a0e1
	b        .loc_020D1560            ; 020D1558 000000ea
.loc_020D155C:
	mov      r0, r6                   ; 020D155C 0600a0e1
.loc_020D1560:
	bl       Sub_020930A8             ; 020D1560 d006ffeb
	mov      r6, #0                   ; 020D1564 0060a0e3
	mov      r0, r7                   ; 020D1568 0700a0e1
	mov      r1, r6                   ; 020D156C 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020D1570 75d5ffeb
	mov      r5, #2                   ; 020D1574 0250a0e3
	mov      r0, r5                   ; 020D1578 0500a0e1
	bl       Thunk_020D5BC8           ; 020D157C 911100eb
	mov      r4, #1                   ; 020D1580 0140a0e3
	mov      r1, r0                   ; 020D1584 0010a0e1
	mov      r0, r7                   ; 020D1588 0700a0e1
	mov      r2, r4                   ; 020D158C 0420a0e1
	bl       UiCreateObjects          ; 020D1590 e2d5ffeb
	mov      r0, r5                   ; 020D1594 0500a0e1
	bl       Sub_020D5BD8             ; 020D1598 8e1100eb
	mov      r2, r0                   ; 020D159C 0020a0e1
	mov      r0, r7                   ; 020D15A0 0700a0e1
	mov      r1, r4                   ; 020D15A4 0410a0e1
	bl       UiMsgSlotGetString       ; 020D15A8 e5daffeb
	sub      r4, r4, #2               ; 020D15AC 024044e2
	ldr      r2, [r7, #0x8c]          ; 020D15B0 8c2097e5
	mov      r1, r6                   ; 020D15B4 0610a0e1
	ldr      r5, [r2]                 ; 020D15B8 005092e5
	mov      r2, r6                   ; 020D15BC 0620a0e1
	str      r4, [sp]                 ; 020D15C0 00408de5
	str      r0, [sp, #4]             ; 020D15C4 04008de5
	mov      r0, r5                   ; 020D15C8 0500a0e1
	mov      r3, r6                   ; 020D15CC 0630a0e1
	bl       CanvasDrawText           ; 020D15D0 29dffeeb
	mov      r0, r5                   ; 020D15D4 0500a0e1
	bl       CanvasUpload             ; 020D15D8 31dffeeb
	mov      r2, r6                   ; 020D15DC 0620a0e1
	mov      r3, r4                   ; 020D15E0 0430a0e1
	ldr      r0, [r7, #0x8c]          ; 020D15E4 8c0097e5
	mov      r1, #0xf                 ; 020D15E8 0f10a0e3
	add      r0, r0, #0x19c           ; 020D15EC 670f80e2
	bl       Sub_020B8A78             ; 020D15F0 209dffeb
	ldr      r1, [r7, #0x8c]          ; 020D15F4 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D15F8 d40191e5
	orr      r0, r0, #1               ; 020D15FC 010080e3
	str      r0, [r1, #0x1d4]         ; 020D1600 d40181e5
	ldr      r1, [r7, #0x8c]          ; 020D1604 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D1608 d40191e5
	orr      r0, r0, #2               ; 020D160C 020080e3
	str      r0, [r1, #0x1d4]         ; 020D1610 d40181e5
	add      sp, sp, #8               ; 020D1614 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020D1618 f880bde8


MenuKeyItemsUpdate::
; General logic (not yet identified)
; arm at 0x020D161C, 0x1C bytes
; calls: TaskGetCurrent, KeyItemsListDraw, KeyItemsScreenUpdate
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020D161C 10402de9
	bl       TaskGetCurrent           ; 020D1620 c69efeeb
	mov      r4, r0                   ; 020D1624 0040a0e1
	bl       KeyItemsListDraw         ; 020D1628 4b0000eb
	mov      r0, r4                   ; 020D162C 0400a0e1
	bl       KeyItemsScreenUpdate     ; 020D1630 140000eb
	pop      {r4, pc}                 ; 020D1634 1080bde8


MenuKeyItemsEnd::
; General logic (not yet identified)
; arm at 0x020D1638, 0x50 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, Sub_02092F3C, UiObjSlotsResetOrFree, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D1638 38402de9
	bl       TaskGetCurrent           ; 020D163C bf9efeeb
	mov      r5, r0                   ; 020D1640 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020D1644 8c0095e5
	ldr      r0, [r0]                 ; 020D1648 000090e5
	bl       CanvasFree               ; 020D164C 2d9bffeb
	mov      r0, #0                   ; 020D1650 0000a0e3
	bl       ResourceRefRelease       ; 020D1654 d2ddfeeb
	bl       Sub_02092F3C             ; 020D1658 3706ffeb
	mov      r4, #1                   ; 020D165C 0140a0e3
	mov      r0, r5                   ; 020D1660 0500a0e1
	mov      r1, r4                   ; 020D1664 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D1668 37d5ffeb
	mov      r0, r5                   ; 020D166C 0500a0e1
	mov      r1, r4                   ; 020D1670 0410a0e1
	bl       UiBackgroundFree         ; 020D1674 20daffeb
	mov      r0, r5                   ; 020D1678 0500a0e1
	mov      r1, r4                   ; 020D167C 0410a0e1
	bl       UiMsgSlotFree            ; 020D1680 a9daffeb
	pop      {r3, r4, r5, pc}         ; 020D1684 3880bde8


KeyItemsScreenUpdate::
; Key Items screen per-frame handler: r6 = ctx, r7 = pressed keys; only B (bit
; 1, or touching Back) leaves the screen. The highlighted id is at
; [[ctx+0x8c]+0x218].
; arm at 0x020D1688, 0xD4 bytes
; calls: PadGetPressed, KeySub_020D5C10, TouchFindRect, UiFadeOut, SoundEffectPlay
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D1688 f8402de9
	mov      r6, r0                   ; 020D168C 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020D1690 8c0096e5
	mov      r4, #0                   ; 020D1694 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D1698 d40190e5
	tst      r0, #0x10000000          ; 020D169C 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D16A0 f880bd18
	bl       PadGetPressed            ; 020D16A4 45a3feeb
	mov      r7, r0                   ; 020D16A8 0070a0e1
	mov      r0, r4                   ; 020D16AC 0400a0e1
	bl       KeySub_020D5C10          ; 020D16B0 561100eb
	mov      r5, #1                   ; 020D16B4 0150a0e3
	mov      r1, r0                   ; 020D16B8 0010a0e1
	mov      r0, r4                   ; 020D16BC 0400a0e1
	mov      r2, r5                   ; 020D16C0 0520a0e1
	bl       TouchFindRect            ; 020D16C4 109dffeb
	mov      r0, r4                   ; 020D16C8 0400a0e1
	bl       KeySub_020D5C10          ; 020D16CC 4f1100eb
	mov      r1, r0                   ; 020D16D0 0010a0e1
	mov      r0, r5                   ; 020D16D4 0500a0e1
	mov      r2, r5                   ; 020D16D8 0520a0e1
	bl       TouchFindRect            ; 020D16DC 0a9dffeb
	tst      r7, #2                   ; 020D16E0 020017e3
	mov      r5, r0                   ; 020D16E4 0050a0e1
	bne      .loc_020D16F4            ; 020D16E8 0100001a
	cmp      r5, #0                   ; 020D16EC 000055e3
	bne      .loc_020D16F8            ; 020D16F0 0000001a
.loc_020D16F4:
	mov      r4, #1                   ; 020D16F4 0140a0e3
.loc_020D16F8:
	cmp      r4, #0                   ; 020D16F8 000054e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D16FC f880bd08
	ldr      r1, [r6, #0x8c]          ; 020D1700 8c1096e5
	cmp      r4, #1                   ; 020D1704 010054e3
	ldr      r0, [r1, #0x1d4]         ; 020D1708 d40191e5
	orr      r0, r0, #2               ; 020D170C 020080e3
	str      r0, [r1, #0x1d4]         ; 020D1710 d40181e5
	popne    {r3, r4, r5, r6, r7, pc} ; 020D1714 f880bd18
	bl       UiFadeOut                ; 020D1718 fddaffeb
	ldr      r0, [r6, #0x8c]          ; 020D171C 8c0096e5
	mov      r1, #0x17                ; 020D1720 1710a0e3
	str      r1, [r0, #0x1d8]         ; 020D1724 d81180e5
	ldr      r0, [r6, #0x8c]          ; 020D1728 8c0096e5
	add      r0, r0, #0x200           ; 020D172C 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D1730 f001d0e1
	cmp      r0, #0                   ; 020D1734 000050e3
	bne      .loc_020D1748            ; 020D1738 0200001a
	mov      r0, #2                   ; 020D173C 0200a0e3
	bl       SoundEffectPlay          ; 020D1740 a3eafeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020D1744 f880bde8
.loc_020D1748:
	cmp      r5, #0                   ; 020D1748 000055e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D174C f880bd18
	mov      r0, #2                   ; 020D1750 0200a0e3
	bl       SoundEffectPlay          ; 020D1754 9eeafeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020D1758 f880bde8


KeyItemsListDraw::
; Uses multiply instructions
; Contains a loop
; arm at 0x020D175C, 0x1B0 bytes
; calls: Sub_020B8A98, Sub_0209310C, Sub_020936E4, ItemGetRecord, MsgGetStringBank7, Sub_02093398, Sub_020D1954, Sub_0209320C ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D175C f84f2de9
	sub      sp, sp, #0x10            ; 020D1760 10d04de2
	mov      sl, r0                   ; 020D1764 00a0a0e1
	ldr      r1, [sl, #0x8c]          ; 020D1768 8c109ae5
	add      r0, r1, #0x200           ; 020D176C 020c81e2
	ldrsh    r0, [r0, #0x10]          ; 020D1770 f001d0e1
	cmp      r0, #0                   ; 020D1774 000050e3
	addle    sp, sp, #0x10            ; 020D1778 10d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D177C f88fbdd8
	add      r0, r1, #0x19c           ; 020D1780 670f81e2
	bl       Sub_020B8A98             ; 020D1784 c39cffeb
	ldr      r1, [sl, #0x8c]          ; 020D1788 8c109ae5
	add      r2, sp, #8               ; 020D178C 08208de2
	add      r0, r1, #0x100           ; 020D1790 010c81e2
	ldrsh    r0, [r0, #0xa2]          ; 020D1794 f20ad0e1
	cmp      r0, #1                   ; 020D1798 010050e3
	ldreq    r0, [r1, #0x1d4]         ; 020D179C d4019105
	orreq    r0, r0, #2               ; 020D17A0 02008003
	streq    r0, [r1, #0x1d4]         ; 020D17A4 d4018105
	add      r0, sp, #0xc             ; 020D17A8 0c008de2
	add      r1, sp, #0xa             ; 020D17AC 0a108de2
	bl       Sub_0209310C             ; 020D17B0 5506ffeb
	bl       Sub_020936E4             ; 020D17B4 ca07ffeb
	cmp      r0, #1                   ; 020D17B8 010050e3
	beq      .loc_020D17D0            ; 020D17BC 0300000a
	ldr      r0, [sl, #0x8c]          ; 020D17C0 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D17C4 d40190e5
	tst      r0, #1                   ; 020D17C8 010010e3
	beq      .loc_020D18D0            ; 020D17CC 3f00000a
.loc_020D17D0:
	ldr      r2, [sl, #0x8c]          ; 020D17D0 8c209ae5
	ldrsh    r1, [sp, #0xc]           ; 020D17D4 fc10dde1
	add      r0, r2, #0x200           ; 020D17D8 020c82e2
	ldrsh    r0, [r0, #0x10]          ; 020D17DC f001d0e1
	ldr      sb, [r2, #0x1c4]         ; 020D17E0 c49192e5
	cmp      r1, #0                   ; 020D17E4 000051e3
	str      r0, [sp, #4]             ; 020D17E8 04008de5
	mov      r8, #0                   ; 020D17EC 0080a0e3
	ble      .loc_020D187C            ; 020D17F0 210000da
	mov      r4, #0x1c                ; 020D17F4 1c40a0e3
	mov      fp, #0x12                ; 020D17F8 12b0a0e3
	mov      r7, #0x20                ; 020D17FC 2070a0e3
	mov      r6, #0xb                 ; 020D1800 0b60a0e3
	mov      r5, r4                   ; 020D1804 0450a0e1
.loc_020D1808:
	ldrsh    r0, [sp, #0xa]           ; 020D1808 fa00dde1
	add      r0, r8, r0               ; 020D180C 000088e0
	mul      r1, r0, r4               ; 020D1810 900401e0
	ldrsh    r0, [sb, r1]             ; 020D1814 f10099e1
	bl       ItemGetRecord            ; 020D1818 316cffeb
	ldrsh    r0, [r0, #4]             ; 020D181C f400d0e1
	bl       MsgGetStringBank7        ; 020D1820 13d300eb
	mov      r1, #0                   ; 020D1824 0010a0e3
	str      r0, [sp]                 ; 020D1828 00008de5
	mov      r0, r8                   ; 020D182C 0800a0e1
	mov      r2, r7                   ; 020D1830 0720a0e1
	mov      r3, r1                   ; 020D1834 0130a0e1
	bl       Sub_02093398             ; 020D1838 d606ffeb
	ldrsh    r0, [sp, #0xa]           ; 020D183C fa00dde1
	add      r0, r8, r0               ; 020D1840 000088e0
	mul      r1, r0, r5               ; 020D1844 900501e0
	ldrsh    r0, [sb, r1]             ; 020D1848 f10099e1
	bl       Sub_020D1954             ; 020D184C 400000eb
	cmp      r0, #1                   ; 020D1850 010050e3
	mov      r1, r6                   ; 020D1854 0610a0e1
	moveq    r1, fp                   ; 020D1858 0b10a001
	mov      r0, r8                   ; 020D185C 0800a0e1
	bl       Sub_0209320C             ; 020D1860 6906ffeb
	add      r0, r8, #1               ; 020D1864 010088e2
	lsl      r0, r0, #0x10            ; 020D1868 0008a0e1
	ldrsh    r1, [sp, #0xc]           ; 020D186C fc10dde1
	asr      r8, r0, #0x10            ; 020D1870 4088a0e1
	cmp      r1, r0, asr #16          ; 020D1874 400851e1
	bgt      .loc_020D1808            ; 020D1878 e2ffffca
.loc_020D187C:
	ldr      r0, [sp, #4]             ; 020D187C 04009de5
	bl       Sub_02092F8C             ; 020D1880 c105ffeb
	ldr      r3, [sl, #0x8c]          ; 020D1884 8c309ae5
	mov      r0, #0x1c                ; 020D1888 1c00a0e3
	ldr      r1, [r3, #0x1d4]         ; 020D188C d41193e5
	mov      r2, #0                   ; 020D1890 0020a0e3
	bic      r1, r1, #1               ; 020D1894 0110c1e3
	str      r1, [r3, #0x1d4]         ; 020D1898 d41183e5
	ldrsh    r5, [sp, #0xa]           ; 020D189C fa50dde1
	ldrsh    r4, [sp, #8]             ; 020D18A0 f840dde1
	ldr      r1, [sl, #0x8c]          ; 020D18A4 8c109ae5
	sub      r3, r2, #1               ; 020D18A8 013042e2
	add      r4, r5, r4               ; 020D18AC 044085e0
	mul      r0, r4, r0               ; 020D18B0 940000e0
	ldrsh    r4, [sb, r0]             ; 020D18B4 f04099e1
	add      r0, r1, #0x200           ; 020D18B8 020c81e2
	mov      r1, #0xf                 ; 020D18BC 0f10a0e3
	strh     r4, [r0, #0x18]          ; 020D18C0 b841c0e1
	ldr      r0, [sl, #0x8c]          ; 020D18C4 8c009ae5
	add      r0, r0, #0x19c           ; 020D18C8 670f80e2
	bl       Sub_020B8A78             ; 020D18CC 699cffeb
.loc_020D18D0:
	ldr      r1, [sl, #0x8c]          ; 020D18D0 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020D18D4 d40191e5
	tst      r0, #2                   ; 020D18D8 020010e3
	addeq    sp, sp, #0x10            ; 020D18DC 10d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D18E0 f88fbd08
	add      r0, r1, #0x200           ; 020D18E4 020c81e2
	ldrsh    r1, [r0, #0x18]          ; 020D18E8 f811d0e1
	mov      r0, sl                   ; 020D18EC 0a00a0e1
	bl       KeySub_020D190C          ; 020D18F0 050000eb
	ldr      r1, [sl, #0x8c]          ; 020D18F4 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020D18F8 d40191e5
	bic      r0, r0, #2               ; 020D18FC 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020D1900 d40181e5
	add      sp, sp, #0x10            ; 020D1904 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D1908 f88fbde8


KeySub_020D190C::
; General logic (not yet identified)
; arm at 0x020D190C, 0x48 bytes
; calls: Sub_020BBA54
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020D190C 00402de9
	sub      sp, sp, #0x14            ; 020D1910 14d04de2
	mov      r3, #2                   ; 020D1914 0230a0e3
	add      r2, sp, #4               ; 020D1918 04208de2
	sub      ip, sp, #0xc             ; 020D191C 0cc04de2
	mov      lr, r0                   ; 020D1920 00e0a0e1
	str      r3, [sp, #4]             ; 020D1924 04308de5
	strh     r1, [sp, #0xc]           ; 020D1928 bc10cde1
	ldm      r2, {r0, r1, r2, r3}     ; 020D192C 0f0092e8
	stm      ip, {r0, r1, r2, r3}     ; 020D1930 0f008ce8
	ldr      r0, [lr, #0x1c]          ; 020D1934 1c009ee5
	ldm      ip, {r1, r2, r3}         ; 020D1938 0e009ce8
	rsb      r0, r0, #1               ; 020D193C 010060e2
	lsl      r0, r0, #0x10            ; 020D1940 0008a0e1
	asr      r0, r0, #0x10            ; 020D1944 4008a0e1
	bl       Sub_020BBA54             ; 020D1948 41a8ffeb
	add      sp, sp, #0x14            ; 020D194C 14d08de2
	ldm      sp!, {pc}                ; 020D1950 0080bde8


Sub_020D1954::
; Leaf function (calls nothing)
; arm at 0x020D1954, 0x3C bytes
; called from 2 known site(s)
	.arm
	sub      r1, r0, #0x374           ; 020D1954 dd1f40e2
	cmp      r1, #7                   ; 020D1958 070051e3
	mov      r0, #0                   ; 020D195C 0000a0e3
	addls    pc, pc, r1, lsl #2       ; 020D1960 01f18f90
	bx       lr                       ; 020D1964 1eff2fe1
.loc_020D1968:
	b        .loc_020D1988            ; 020D1968 060000ea
.loc_020D196C:
	b        .loc_020D1988            ; 020D196C 050000ea
.loc_020D1970:
	b        .loc_020D1988            ; 020D1970 040000ea
.loc_020D1974:
	b        .loc_020D1988            ; 020D1974 030000ea
.loc_020D1978:
	b        .loc_020D1988            ; 020D1978 020000ea
.loc_020D197C:
	b        .loc_020D1988            ; 020D197C 010000ea
.loc_020D1980:
	b        .loc_020D1988            ; 020D1980 000000ea
.loc_020D1984:
	b        .loc_020D1988            ; 020D1984 ffffffea
.loc_020D1988:
	mov      r0, #1                   ; 020D1988 0100a0e3
	bx       lr                       ; 020D198C 1eff2fe1


MenuPlateInfoStart::
; Contains a loop
; arm at 0x020D1990, 0x384 bytes
; calls: MenuSub_020D5C20, UiBackgroundLoad, MenuSub_020D5C68, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020D5C58, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020D1990 f0472de9
	sub      sp, sp, #8               ; 020D1994 08d04de2
	mov      r5, r0                   ; 020D1998 0050a0e1
	ldr      r0, [r5, #0x34]          ; 020D199C 340095e5
	ldr      r1, [r5, #0x8c]          ; 020D19A0 8c1095e5
	cmp      r0, #0x22                ; 020D19A4 220050e3
	cmpne    r0, #0x44                ; 020D19A8 44005013
	mov      r0, #0                   ; 020D19AC 0000a0e3
	str      r0, [r1, #0x1d4]         ; 020D19B0 d40181e5
	ldr      r1, [r5, #0x8c]          ; 020D19B4 8c1095e5
	mov      r6, #0                   ; 020D19B8 0060a0e3
	add      r1, r1, #0x200           ; 020D19BC 021c81e2
	strh     r0, [r1, #0x18]          ; 020D19C0 b801c1e1
	mov      r8, r6                   ; 020D19C4 0680a0e1
	ldr      r1, [r5, #0x34]          ; 020D19C8 341095e5
	moveq    r8, #1                   ; 020D19CC 0180a003
	cmp      r1, #0x44                ; 020D19D0 440051e3
	ldreq    r2, [r5, #0x8c]          ; 020D19D4 8c209505
	moveq    r0, #1                   ; 020D19D8 0100a003
	ldreq    r1, [r2, #0x1d4]         ; 020D19DC d4119205
	mov      sb, #1                   ; 020D19E0 0190a0e3
	orreq    r1, r1, #1               ; 020D19E4 01108103
	streq    r1, [r2, #0x1d4]         ; 020D19E8 d4118205
	bl       MenuSub_020D5C20         ; 020D19EC 8b1000eb
	mov      r4, #1                   ; 020D19F0 0140a0e3
	mov      r1, r0                   ; 020D19F4 0010a0e1
	mov      r0, r5                   ; 020D19F8 0500a0e1
	mov      r2, r4                   ; 020D19FC 0420a0e1
	bl       UiBackgroundLoad         ; 020D1A00 12d9ffeb
	mov      r7, #0                   ; 020D1A04 0070a0e3
	mov      r0, r7                   ; 020D1A08 0700a0e1
	bl       MenuSub_020D5C68         ; 020D1A0C 951000eb
	sub      r1, r7, #1               ; 020D1A10 011047e2
	str      r1, [sp]                 ; 020D1A14 00108de5
	str      r1, [sp, #4]             ; 020D1A18 04108de5
	ldr      r1, [r5, #0x20]          ; 020D1A1C 201095e5
	ldr      r2, [r5, #0x24]          ; 020D1A20 242095e5
	ldr      r3, [r5, #0x28]          ; 020D1A24 283095e5
	lsl      r1, r1, #0x10            ; 020D1A28 0118a0e1
	lsl      r2, r2, #0x10            ; 020D1A2C 0228a0e1
	lsl      r3, r3, #0x10            ; 020D1A30 0338a0e1
	asr      r1, r1, #0x10            ; 020D1A34 4118a0e1
	asr      r2, r2, #0x10            ; 020D1A38 4228a0e1
	asr      r3, r3, #0x10            ; 020D1A3C 4338a0e1
	bl       ResourceLoadFromTemplate ; 020D1A40 7999ffeb
	mov      r0, r7                   ; 020D1A44 0700a0e1
	bl       ResourceRefAcquire       ; 020D1A48 b7dcfeeb
	mov      r0, #3                   ; 020D1A4C 0300a0e3
	bl       ResourceRefAcquire       ; 020D1A50 b5dcfeeb
	ldr      r0, [r5, #0x8c]          ; 020D1A54 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020D1A58 d40190e5
	tst      r0, #1                   ; 020D1A5C 010010e3
	beq      .loc_020D1B1C            ; 020D1A60 2d00000a
.loc_020D1A64:
	mov      r0, r4                   ; 020D1A64 0400a0e1
	bl       MenuSub_020D5C58         ; 020D1A68 7a1000eb
	ldr      r2, [r5, #0x28]          ; 020D1A6C 282095e5
	mov      r1, r0                   ; 020D1A70 0010a0e1
	lsl      r0, r2, #0x10            ; 020D1A74 0208a0e1
	asr      r0, r0, #0x10            ; 020D1A78 4008a0e1
	str      r0, [sp]                 ; 020D1A7C 00008de5
	ldr      r0, [r5, #0x24]          ; 020D1A80 240095e5
	ldr      r7, [r5, #0x8c]          ; 020D1A84 8c7095e5
	ldr      r2, [r5, #0x20]          ; 020D1A88 202095e5
	sub      r0, r0, #1               ; 020D1A8C 010040e2
	lsl      r2, r2, #0x10            ; 020D1A90 0228a0e1
	lsl      r3, r0, #0x10            ; 020D1A94 0038a0e1
	ldr      r0, [r7, r4, lsl #2]     ; 020D1A98 040197e7
	asr      r2, r2, #0x10            ; 020D1A9C 4228a0e1
	asr      r3, r3, #0x10            ; 020D1AA0 4338a0e1
	bl       CanvasCreateFromTemplate ; 020D1AA4 1d9affeb
	ldr      r0, [r5, #0x8c]          ; 020D1AA8 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020D1AAC 040190e7
	bl       CanvasClear              ; 020D1AB0 06defeeb
	add      r0, r4, #1               ; 020D1AB4 010084e2
	lsl      r0, r0, #0x10            ; 020D1AB8 0008a0e1
	asr      r4, r0, #0x10            ; 020D1ABC 4048a0e1
	cmp      r4, #5                   ; 020D1AC0 050054e3
	blt      .loc_020D1A64            ; 020D1AC4 e6ffffba
	mov      r0, #5                   ; 020D1AC8 0500a0e3
	bl       MenuSub_020D5C58         ; 020D1ACC 611000eb
	ldr      r2, [r5, #0x28]          ; 020D1AD0 282095e5
	mov      r1, r0                   ; 020D1AD4 0010a0e1
	lsl      r0, r2, #0x10            ; 020D1AD8 0208a0e1
	asr      r0, r0, #0x10            ; 020D1ADC 4008a0e1
	str      r0, [sp]                 ; 020D1AE0 00008de5
	ldr      r0, [r5, #0x24]          ; 020D1AE4 240095e5
	ldr      r4, [r5, #0x8c]          ; 020D1AE8 8c4095e5
	ldr      r2, [r5, #0x20]          ; 020D1AEC 202095e5
	sub      r0, r0, #1               ; 020D1AF0 010040e2
	lsl      r2, r2, #0x10            ; 020D1AF4 0228a0e1
	lsl      r3, r0, #0x10            ; 020D1AF8 0038a0e1
	ldr      r0, [r4]                 ; 020D1AFC 000094e5
	asr      r2, r2, #0x10            ; 020D1B00 4228a0e1
	asr      r3, r3, #0x10            ; 020D1B04 4338a0e1
	bl       CanvasCreateFromTemplate ; 020D1B08 049affeb
	ldr      r0, [r5, #0x8c]          ; 020D1B0C 8c0095e5
	ldr      r0, [r0]                 ; 020D1B10 000090e5
	bl       CanvasClear              ; 020D1B14 edddfeeb
	b        .loc_020D1B80            ; 020D1B18 180000ea
.loc_020D1B1C:
	mov      r0, r7                   ; 020D1B1C 0700a0e1
	bl       MenuSub_020D5C58         ; 020D1B20 4c1000eb
	ldr      r2, [r5, #0x28]          ; 020D1B24 282095e5
	mov      r1, r0                   ; 020D1B28 0010a0e1
	lsl      r0, r2, #0x10            ; 020D1B2C 0208a0e1
	asr      r0, r0, #0x10            ; 020D1B30 4008a0e1
	str      r0, [sp]                 ; 020D1B34 00008de5
	ldr      r0, [r5, #0x24]          ; 020D1B38 240095e5
	ldr      r4, [r5, #0x8c]          ; 020D1B3C 8c4095e5
	ldr      r2, [r5, #0x20]          ; 020D1B40 202095e5
	sub      r0, r0, #1               ; 020D1B44 010040e2
	lsl      r2, r2, #0x10            ; 020D1B48 0228a0e1
	lsl      r3, r0, #0x10            ; 020D1B4C 0038a0e1
	ldr      r0, [r4, r7, lsl #2]     ; 020D1B50 070194e7
	asr      r2, r2, #0x10            ; 020D1B54 4228a0e1
	asr      r3, r3, #0x10            ; 020D1B58 4338a0e1
	bl       CanvasCreateFromTemplate ; 020D1B5C ef99ffeb
	ldr      r0, [r5, #0x8c]          ; 020D1B60 8c0095e5
	ldr      r0, [r0, r7, lsl #2]     ; 020D1B64 070190e7
	bl       CanvasClear              ; 020D1B68 d8ddfeeb
	add      r0, r7, #1               ; 020D1B6C 010087e2
	lsl      r0, r0, #0x10            ; 020D1B70 0008a0e1
	asr      r7, r0, #0x10            ; 020D1B74 4078a0e1
	cmp      r7, #5                   ; 020D1B78 050057e3
	blt      .loc_020D1B1C            ; 020D1B7C e6ffffba
.loc_020D1B80:
	mov      r7, #3                   ; 020D1B80 0370a0e3
	mov      r0, r5                   ; 020D1B84 0500a0e1
	mov      r1, r7                   ; 020D1B88 0710a0e1
	mov      r2, #7                   ; 020D1B8C 0720a0e3
	bl       MenuSub_020C83D8         ; 020D1B90 10daffeb
	bl       MsgAllocSlot             ; 020D1B94 8b4fffeb
	ldr      r1, [r5, #0x8c]          ; 020D1B98 8c1095e5
	mov      r4, #0                   ; 020D1B9C 0040a0e3
	str      r0, [r1, #0x18c]         ; 020D1BA0 8c0181e5
	ldr      r0, [r5, #0x8c]          ; 020D1BA4 8c0095e5
	mov      r1, r4                   ; 020D1BA8 0410a0e1
	ldr      r0, [r0, #0x18c]         ; 020D1BAC 8c0190e5
	bl       MsgSetupPack4            ; 020D1BB0 67d200eb
	mov      r0, r5                   ; 020D1BB4 0500a0e1
	mov      r1, r4                   ; 020D1BB8 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D1BBC e2d3ffeb
	mov      r0, r4                   ; 020D1BC0 0400a0e1
	bl       Thunk_020D5C34           ; 020D1BC4 1a1000eb
	mov      r1, r0                   ; 020D1BC8 0010a0e1
	mov      r2, r7                   ; 020D1BCC 0720a0e1
	mov      r0, r5                   ; 020D1BD0 0500a0e1
	bl       UiCreateObjects          ; 020D1BD4 51d4ffeb
	mov      r0, r5                   ; 020D1BD8 0500a0e1
	mov      r1, sb                   ; 020D1BDC 0910a0e1
	bl       UiMsgSlotLoad            ; 020D1BE0 3dd9ffeb
	lsl      r0, r8, #1               ; 020D1BE4 8800a0e1
	bl       Sub_020D5C44             ; 020D1BE8 151000eb
	mov      r2, r0                   ; 020D1BEC 0020a0e1
	mov      r0, r5                   ; 020D1BF0 0500a0e1
	mov      r1, sb                   ; 020D1BF4 0910a0e1
	bl       UiMsgSlotGetString       ; 020D1BF8 51d9ffeb
	ldr      r1, [r5, #0x8c]          ; 020D1BFC 8c1095e5
	sub      r8, sb, #2               ; 020D1C00 028049e2
	ldr      r7, [r1, #8]             ; 020D1C04 087091e5
	mov      r1, r4                   ; 020D1C08 0410a0e1
	str      r8, [sp]                 ; 020D1C0C 00808de5
	str      r0, [sp, #4]             ; 020D1C10 04008de5
	mov      r0, r7                   ; 020D1C14 0700a0e1
	mov      r2, r4                   ; 020D1C18 0420a0e1
	mov      r3, r4                   ; 020D1C1C 0430a0e1
	bl       CanvasDrawText           ; 020D1C20 95ddfeeb
	mov      r0, r7                   ; 020D1C24 0700a0e1
	bl       CanvasUpload             ; 020D1C28 9dddfeeb
	mov      r7, #0x16                ; 020D1C2C 1670a0e3
.loc_020D1C30:
	cmp      r4, #0                   ; 020D1C30 000054e3
	bne      .loc_020D1C50            ; 020D1C34 0500001a
	ldr      r0, [r5, #0x8c]          ; 020D1C38 8c0095e5
	ldr      r0, [r0, #0x1d4]         ; 020D1C3C d40190e5
	tst      r0, #1                   ; 020D1C40 010010e3
	beq      .loc_020D1C50            ; 020D1C44 0100000a
	mov      r0, r7                   ; 020D1C48 0700a0e1
	b        .loc_020D1C58            ; 020D1C4C 010000ea
.loc_020D1C50:
	add      r0, r4, #2               ; 020D1C50 020084e2
	lsl      r0, r0, #1               ; 020D1C54 8000a0e1
.loc_020D1C58:
	bl       Sub_020D5C44             ; 020D1C58 f90f00eb
	mov      r2, r0                   ; 020D1C5C 0020a0e1
	mov      r0, r5                   ; 020D1C60 0500a0e1
	mov      r1, sb                   ; 020D1C64 0910a0e1
	bl       UiMsgSlotGetString       ; 020D1C68 35d9ffeb
	ldr      r2, [r5, #0x8c]          ; 020D1C6C 8c2095e5
	mov      r1, r6                   ; 020D1C70 0610a0e1
	ldr      sl, [r2, #0xc]           ; 020D1C74 0ca092e5
	mov      r3, r6                   ; 020D1C78 0630a0e1
	str      r8, [sp]                 ; 020D1C7C 00808de5
	str      r0, [sp, #4]             ; 020D1C80 04008de5
	mov      r0, sl                   ; 020D1C84 0a00a0e1
	lsl      r2, r4, #4               ; 020D1C88 0422a0e1
	bl       CanvasDrawText           ; 020D1C8C 7addfeeb
	mov      r0, sl                   ; 020D1C90 0a00a0e1
	bl       CanvasUpload             ; 020D1C94 82ddfeeb
	add      r0, r4, #1               ; 020D1C98 010084e2
	lsl      r0, r0, #0x10            ; 020D1C9C 0008a0e1
	asr      r4, r0, #0x10            ; 020D1CA0 4048a0e1
	cmp      r4, #2                   ; 020D1CA4 020054e3
	blt      .loc_020D1C30            ; 020D1CA8 e0ffffba
	ldr      r1, [r5, #0x8c]          ; 020D1CAC 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020D1CB0 d40191e5
	tst      r0, #1                   ; 020D1CB4 010010e3
	beq      .loc_020D1D00            ; 020D1CB8 1000000a
	ldr      r0, [r1, #0x28]          ; 020D1CBC 280091e5
	bl       ObjDestroy               ; 020D1CC0 37ccfeeb
	mov      r0, #0x14                ; 020D1CC4 1400a0e3
	bl       Sub_020D5C44             ; 020D1CC8 dd0f00eb
	mov      r4, r0                   ; 020D1CCC 0040a0e1
	mov      r0, r6                   ; 020D1CD0 0600a0e1
	bl       Thunk_020D5C34           ; 020D1CD4 d60f00eb
	mov      r3, r4                   ; 020D1CD8 0430a0e1
	ldr      r1, [r5, #0x20]          ; 020D1CDC 201095e5
	ldr      r2, [r5, #0x2c]          ; 020D1CE0 2c2095e5
	lsl      r1, r1, #0x10            ; 020D1CE4 0118a0e1
	asr      r1, r1, #0x10            ; 020D1CE8 4118a0e1
	lsl      r2, r2, #0x10            ; 020D1CEC 0228a0e1
	asr      r2, r2, #0x10            ; 020D1CF0 4228a0e1
	bl       ObjCreateFromTemplate    ; 020D1CF4 dc98ffeb
	ldr      r1, [r5, #0x8c]          ; 020D1CF8 8c1095e5
	str      r0, [r1, #0x28]          ; 020D1CFC 280081e5
.loc_020D1D00:
	mov      r0, r5                   ; 020D1D00 0500a0e1
	mvn      r1, #0                   ; 020D1D04 0010e0e3
	bl       Sub_020D1DC8             ; 020D1D08 2e0000eb
	add      sp, sp, #8               ; 020D1D0C 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020D1D10 f087bde8


MenuPlateInfoUpdate::
; Thunk/veneer: forwards control to another routine
; arm at 0x020D1D14, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020D1D14 00c09fe5
	bx       ip                       ; 020D1D18 1cff2fe1
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 020D1D1C


MenuPlateInfoEnd::
; Contains a loop
; arm at 0x020D1D20, 0xA8 bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, MsgFreeSlot_021065F0, UiObjSlotsResetOrFree, UiBackgroundFree, UiMsgSlotFree, BgSetScroll
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020D1D20 70402de9
	bl       TaskGetCurrent           ; 020D1D24 059dfeeb
	mov      r4, r0                   ; 020D1D28 0040a0e1
	mov      r5, #0                   ; 020D1D2C 0050a0e3
.loc_020D1D30:
	ldr      r0, [r4, #0x8c]          ; 020D1D30 8c0094e5
	ldr      r0, [r0, r5, lsl #2]     ; 020D1D34 050190e7
	bl       CanvasFree               ; 020D1D38 7299ffeb
	add      r0, r5, #1               ; 020D1D3C 010085e2
	lsl      r0, r0, #0x10            ; 020D1D40 0008a0e1
	asr      r5, r0, #0x10            ; 020D1D44 4058a0e1
	cmp      r5, #5                   ; 020D1D48 050055e3
	blt      .loc_020D1D30            ; 020D1D4C f7ffffba
	mov      r6, #0                   ; 020D1D50 0060a0e3
	mov      r0, r6                   ; 020D1D54 0600a0e1
	bl       ResourceRefRelease       ; 020D1D58 11dcfeeb
	mov      r0, #3                   ; 020D1D5C 0300a0e3
	bl       ResourceRefRelease       ; 020D1D60 0fdcfeeb
	ldr      r0, [r4, #0x8c]          ; 020D1D64 8c0094e5
	ldr      r0, [r0, #0x18c]         ; 020D1D68 8c0190e5
	bl       MsgFreeSlot_021065F0     ; 020D1D6C 1fd200eb
	mov      r0, r4                   ; 020D1D70 0400a0e1
	mov      r5, #1                   ; 020D1D74 0150a0e3
	mov      r1, r5                   ; 020D1D78 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020D1D7C 72d3ffeb
	mov      r0, r4                   ; 020D1D80 0400a0e1
	mov      r1, r5                   ; 020D1D84 0510a0e1
	bl       UiBackgroundFree         ; 020D1D88 5bd8ffeb
	mov      r1, r5                   ; 020D1D8C 0510a0e1
	mov      r0, r4                   ; 020D1D90 0400a0e1
	bl       UiMsgSlotFree            ; 020D1D94 e4d8ffeb
	ldr      r0, [r4, #0x20]          ; 020D1D98 200094e5
	ldr      r1, [r4, #0x24]          ; 020D1D9C 241094e5
	mov      r2, r6                   ; 020D1DA0 0620a0e1
	mov      r3, r6                   ; 020D1DA4 0630a0e1
	bl       BgSetScroll              ; 020D1DA8 68b7feeb
	ldr      r0, [r4, #0x20]          ; 020D1DAC 200094e5
	ldr      r1, [r4, #0x24]          ; 020D1DB0 241094e5
	mov      r2, r6                   ; 020D1DB4 0620a0e1
	sub      r1, r1, #1               ; 020D1DB8 011041e2
	mov      r3, r6                   ; 020D1DBC 0630a0e1
	bl       BgSetScroll              ; 020D1DC0 62b7feeb
	pop      {r4, r5, r6, pc}         ; 020D1DC4 7080bde8


Sub_020D1DC8::
; Contains a loop
; arm at 0x020D1DC8, 0x7B0 bytes
; calls: ObjFlagsSet, CanvasClear, CanvasDrawText, CanvasUpload, Sub_020C7620, ItemGetRecord, Sub_020D5C44, MsgGetStringBank7 ...
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D1DC8 f84f2de9
	sub      sp, sp, #0x40            ; 020D1DCC 40d04de2
	mov      sl, r0                   ; 020D1DD0 00a0a0e1
	ldr      r0, [sl, #0x8c]          ; 020D1DD4 8c009ae5
	mov      r5, #0                   ; 020D1DD8 0050a0e3
	ldr      r0, [r0, #0x2c]          ; 020D1DDC 2c0090e5
	mov      r2, r5                   ; 020D1DE0 0520a0e1
	mov      r7, #2                   ; 020D1DE4 0270a0e3
	mov      sb, r1                   ; 020D1DE8 0190a0e1
	mov      r1, r7                   ; 020D1DEC 0710a0e1
	str      r2, [sp, #0xc]           ; 020D1DF0 0c208de5
	mvn      r6, #0                   ; 020D1DF4 0060e0e3
	mov      r4, #1                   ; 020D1DF8 0140a0e3
	bl       ObjFlagsSet              ; 020D1DFC a0ccfeeb
	ldr      r0, [sl, #0x8c]          ; 020D1E00 8c009ae5
	mov      r1, r7                   ; 020D1E04 0710a0e1
	ldr      r0, [r0, #0x30]          ; 020D1E08 300090e5
	bl       ObjFlagsSet              ; 020D1E0C 9cccfeeb
	ldr      r7, [sp, #0xc]           ; 020D1E10 0c709de5
	; ptr 0x0215AE54
	ldr      fp, [pc, #0x758]         ; 020D1E14 58b79fe5
.loc_020D1E18:
	cmp      r7, #2                   ; 020D1E18 020057e3
	beq      .loc_020D1E54            ; 020D1E1C 0c00000a
	ldr      r0, [sl, #0x8c]          ; 020D1E20 8c009ae5
	ldr      r0, [r0, r7, lsl #2]     ; 020D1E24 070190e7
	bl       CanvasClear              ; 020D1E28 28ddfeeb
	ldr      r0, [sl, #0x8c]          ; 020D1E2C 8c009ae5
	mov      r1, r5                   ; 020D1E30 0510a0e1
	ldr      r8, [r0, r7, lsl #2]     ; 020D1E34 078190e7
	mov      r2, r5                   ; 020D1E38 0520a0e1
	mov      r0, r8                   ; 020D1E3C 0800a0e1
	mov      r3, r5                   ; 020D1E40 0530a0e1
	stm      sp, {r6, fp}             ; 020D1E44 40088de8
	bl       CanvasDrawText           ; 020D1E48 0bddfeeb
	mov      r0, r8                   ; 020D1E4C 0800a0e1
	bl       CanvasUpload             ; 020D1E50 13ddfeeb
.loc_020D1E54:
	add      r0, r7, #1               ; 020D1E54 010087e2
	lsl      r0, r0, #0x10            ; 020D1E58 0008a0e1
	asr      r7, r0, #0x10            ; 020D1E5C 4078a0e1
	cmp      r7, #5                   ; 020D1E60 050057e3
	blt      .loc_020D1E18            ; 020D1E64 ebffffba
	cmp      sb, r6                   ; 020D1E68 060059e1
	addeq    sp, sp, #0x40            ; 020D1E6C 40d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D1E70 f88fbd08
	ldr      r1, [sl, #0x34]          ; 020D1E74 34109ae5
	mov      r0, #5                   ; 020D1E78 0500a0e3
	cmp      r1, #0x22                ; 020D1E7C 220051e3
	cmpne    r1, #0x44                ; 020D1E80 44005113
	lsl      r1, sb, #0x10            ; 020D1E84 0918a0e1
	mov      fp, #0                   ; 020D1E88 00b0a0e3
	moveq    r0, #4                   ; 020D1E8C 0400a003
	asr      r1, r1, #0x10            ; 020D1E90 4118a0e1
	moveq    fp, #1                   ; 020D1E94 01b0a003
	bl       Sub_020C7620             ; 020D1E98 e0d5ffeb
	ldr      r1, [sl, #0x8c]          ; 020D1E9C 8c109ae5
	add      r1, r1, #0x200           ; 020D1EA0 021c81e2
	strh     r0, [r1, #0x18]          ; 020D1EA4 b801c1e1
	mov      r0, sb                   ; 020D1EA8 0900a0e1
	bl       ItemGetRecord            ; 020D1EAC 8c6affeb
	str      r0, [sp, #8]             ; 020D1EB0 08008de5
	cmp      fp, #0                   ; 020D1EB4 00005be3
	mov      r7, #0                   ; 020D1EB8 0070a0e3
	bne      .loc_020D1F1C            ; 020D1EBC 1600001a
	ldr      r0, [sl, #0x8c]          ; 020D1EC0 8c009ae5
	add      r0, r0, #0x200           ; 020D1EC4 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D1EC8 f801d0e1
	tst      r0, #2                   ; 020D1ECC 020010e3
	beq      .loc_020D1F1C            ; 020D1ED0 1100000a
	mov      r8, #0xc                 ; 020D1ED4 0c80a0e3
	mov      r0, r8                   ; 020D1ED8 0800a0e1
	bl       Sub_020D5C44             ; 020D1EDC 580f00eb
	str      r0, [sp, #0x10]          ; 020D1EE0 10008de5
	bl       MsgGetStringBank7        ; 020D1EE4 62d100eb
	sub      r3, r8, #0xd             ; 020D1EE8 0d3048e2
	ldr      r2, [sl, #0x8c]          ; 020D1EEC 8c209ae5
	mov      r1, r7                   ; 020D1EF0 0710a0e1
	ldr      r8, [r2]                 ; 020D1EF4 008092e5
	mov      r2, r7                   ; 020D1EF8 0720a0e1
	str      r3, [sp]                 ; 020D1EFC 00308de5
	str      r0, [sp, #4]             ; 020D1F00 04008de5
	mov      r0, r8                   ; 020D1F04 0800a0e1
	mov      r3, r7                   ; 020D1F08 0730a0e1
	bl       CanvasDrawText           ; 020D1F0C dadcfeeb
	mov      r0, r8                   ; 020D1F10 0800a0e1
	bl       CanvasUpload             ; 020D1F14 e2dcfeeb
	mov      r7, #1                   ; 020D1F18 0170a0e3
.loc_020D1F1C:
	cmp      r7, #0                   ; 020D1F1C 000057e3
	bne      .loc_020D1FB0            ; 020D1F20 2200001a
	ldr      r0, [sl, #0x8c]          ; 020D1F24 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D1F28 d40190e5
	tst      r0, #1                   ; 020D1F2C 010010e3
	beq      .loc_020D1F78            ; 020D1F30 1000000a
	mov      r0, sb                   ; 020D1F34 0900a0e1
	bl       Sub_0210CCC8             ; 020D1F38 62eb00eb
	str      r0, [sp, #0x10]          ; 020D1F3C 10008de5
	bl       SpeciesGetInfo           ; 020D1F40 246affeb
	cmp      r0, #0                   ; 020D1F44 000050e3
	beq      .loc_020D1FB0            ; 020D1F48 1800000a
	ldr      r0, [r0, #4]             ; 020D1F4C 040090e5
	ldrsh    r0, [r0, #0xe]           ; 020D1F50 fe00d0e1
	bl       MsgGetStringBank7        ; 020D1F54 46d100eb
	ldr      r2, [sl, #0x8c]          ; 020D1F58 8c209ae5
	mov      r1, #0                   ; 020D1F5C 0010a0e3
	ldr      r7, [r2]                 ; 020D1F60 007092e5
	mov      r2, r1                   ; 020D1F64 0120a0e1
	str      r6, [sp]                 ; 020D1F68 00608de5
	str      r0, [sp, #4]             ; 020D1F6C 04008de5
	mov      r0, r7                   ; 020D1F70 0700a0e1
	b        .loc_020D1FA0            ; 020D1F74 090000ea
.loc_020D1F78:
	ldr      r0, [sp, #8]             ; 020D1F78 08009de5
	ldrsh    r0, [r0, #4]             ; 020D1F7C f400d0e1
	bl       MsgGetStringBank7        ; 020D1F80 3bd100eb
	ldr      r1, [sl, #0x8c]          ; 020D1F84 8c109ae5
	ldr      r7, [r1]                 ; 020D1F88 007091e5
	mov      r1, #0                   ; 020D1F8C 0010a0e3
	str      r6, [sp]                 ; 020D1F90 00608de5
	str      r0, [sp, #4]             ; 020D1F94 04008de5
	mov      r0, r7                   ; 020D1F98 0700a0e1
	mov      r2, r1                   ; 020D1F9C 0120a0e1
.loc_020D1FA0:
	mov      r3, r1                   ; 020D1FA0 0130a0e1
	bl       CanvasDrawText           ; 020D1FA4 b4dcfeeb
	mov      r0, r7                   ; 020D1FA8 0700a0e1
	bl       CanvasUpload             ; 020D1FAC bcdcfeeb
.loc_020D1FB0:
	cmp      fp, #0                   ; 020D1FB0 00005be3
	mov      r3, #0                   ; 020D1FB4 0030a0e3
	bne      .loc_020D1FE8            ; 020D1FB8 0a00001a
	ldr      r2, [sl, #0x8c]          ; 020D1FBC 8c209ae5
	add      r0, r2, #0x200           ; 020D1FC0 020c82e2
	ldrsh    r0, [r0, #0x18]          ; 020D1FC4 f801d0e1
	tst      r0, #2                   ; 020D1FC8 020010e3
	beq      .loc_020D1FE8            ; 020D1FCC 0500000a
	str      r3, [sp]                 ; 020D1FD0 00308de5
	mov      r1, #0x10                ; 020D1FD4 1010a0e3
	ldr      r0, [r2, #4]             ; 020D1FD8 040092e5
	mov      r2, r1                   ; 020D1FDC 0120a0e1
	bl       Sub_020B8934             ; 020D1FE0 539affeb
	mov      r3, #1                   ; 020D1FE4 0130a0e3
.loc_020D1FE8:
	cmp      r3, #0                   ; 020D1FE8 000053e3
	bne      .loc_020D2030            ; 020D1FEC 0f00001a
	ldr      r0, [sp, #8]             ; 020D1FF0 08009de5
	ldr      r2, [sl, #0x8c]          ; 020D1FF4 8c209ae5
	ldrsh    r1, [r0, #6]             ; 020D1FF8 f610d0e1
	ldr      r0, [r2, #0x18c]         ; 020D1FFC 8c0192e5
	bl       Format_0210659C          ; 020D2000 65d100eb
	ldr      r2, [sl, #0x8c]          ; 020D2004 8c209ae5
	mov      r1, #0                   ; 020D2008 0010a0e3
	ldr      r7, [r2, #4]             ; 020D200C 047092e5
	mov      r2, r1                   ; 020D2010 0120a0e1
	str      r6, [sp]                 ; 020D2014 00608de5
	str      r0, [sp, #4]             ; 020D2018 04008de5
	mov      r0, r7                   ; 020D201C 0700a0e1
	mov      r3, r1                   ; 020D2020 0130a0e1
	bl       CanvasDrawText           ; 020D2024 94dcfeeb
	mov      r0, r7                   ; 020D2028 0700a0e1
	bl       CanvasUpload             ; 020D202C 9cdcfeeb
.loc_020D2030:
	mov      r8, #0                   ; 020D2030 0080a0e3
.loc_020D2034:
	cmp      r8, #0                   ; 020D2034 000058e3
	bne      .loc_020D2054            ; 020D2038 0500001a
	ldr      r0, [sl, #0x8c]          ; 020D203C 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D2040 d40190e5
	tst      r0, #1                   ; 020D2044 010010e3
	beq      .loc_020D2054            ; 020D2048 0100000a
	mov      r0, #0x16                ; 020D204C 1600a0e3
	b        .loc_020D205C            ; 020D2050 010000ea
.loc_020D2054:
	add      r0, r8, #2               ; 020D2054 020088e2
	lsl      r0, r0, #1               ; 020D2058 8000a0e1
.loc_020D205C:
	bl       Sub_020D5C44             ; 020D205C f80e00eb
	mov      r2, r0                   ; 020D2060 0020a0e1
	mov      r0, sl                   ; 020D2064 0a00a0e1
	mov      r1, r4                   ; 020D2068 0410a0e1
	bl       UiMsgSlotGetString       ; 020D206C 34d8ffeb
	ldr      r2, [sl, #0x8c]          ; 020D2070 8c209ae5
	mov      r1, r5                   ; 020D2074 0510a0e1
	ldr      r7, [r2, #0xc]           ; 020D2078 0c7092e5
	lsl      r2, r8, #4               ; 020D207C 0822a0e1
	str      r6, [sp]                 ; 020D2080 00608de5
	str      r0, [sp, #4]             ; 020D2084 04008de5
	mov      r0, r7                   ; 020D2088 0700a0e1
	mov      r3, r5                   ; 020D208C 0530a0e1
	bl       CanvasDrawText           ; 020D2090 79dcfeeb
	mov      r0, r7                   ; 020D2094 0700a0e1
	bl       CanvasUpload             ; 020D2098 81dcfeeb
	add      r0, r8, #1               ; 020D209C 010088e2
	lsl      r0, r0, #0x10            ; 020D20A0 0008a0e1
	asr      r8, r0, #0x10            ; 020D20A4 4088a0e1
	cmp      r8, #2                   ; 020D20A8 020058e3
	blt      .loc_020D2034            ; 020D20AC e0ffffba
	ldr      r0, [sl, #0x8c]          ; 020D20B0 8c009ae5
	mov      r4, #2                   ; 020D20B4 0240a0e3
	ldr      r0, [r0, #0x2c]          ; 020D20B8 2c0090e5
	mov      r1, r4                   ; 020D20BC 0410a0e1
	mov      r6, #0                   ; 020D20C0 0060a0e3
	bl       ObjFlagsClear            ; 020D20C4 f8cbfeeb
	ldr      r0, [sl, #0x8c]          ; 020D20C8 8c009ae5
	mov      r1, r4                   ; 020D20CC 0410a0e1
	ldr      r0, [r0, #0x30]          ; 020D20D0 300090e5
	bl       ObjFlagsClear            ; 020D20D4 f4cbfeeb
	mov      r0, sb                   ; 020D20D8 0900a0e1
	bl       Sub_0210CF30             ; 020D20DC 93eb00eb
	sub      r1, r4, #3               ; 020D20E0 031044e2
	str      r0, [sp, #0x10]          ; 020D20E4 10008de5
	cmp      r0, r1                   ; 020D20E8 010050e1
	beq      .loc_020D2130            ; 020D20EC 0f00000a
	ldr      r2, [sl, #0x8c]          ; 020D20F0 8c209ae5
	add      r1, r2, #0x200           ; 020D20F4 021c82e2
	ldrsh    r1, [r1, #0x18]          ; 020D20F8 f811d1e1
	tst      r1, #2                   ; 020D20FC 020011e3
	beq      .loc_020D210C            ; 020D2100 0100000a
	ldr      r0, [r2, #0x2c]          ; 020D2104 2c0092e5
	b        .loc_020D2148            ; 020D2108 0e0000ea
.loc_020D210C:
	lsl      r1, r0, #0x10            ; 020D210C 0018a0e1
	add      r2, sp, #0x18            ; 020D2110 18208de2
	mov      r0, r5                   ; 020D2114 0500a0e1
	asr      r1, r1, #0x10            ; 020D2118 4118a0e1
	bl       Sub_020C6E30             ; 020D211C 43d3ffeb
	ldr      r0, [sl, #0x8c]          ; 020D2120 8c009ae5
	ldrsh    r1, [sp, #0x18]          ; 020D2124 f811dde1
	ldr      r0, [r0, #0x2c]          ; 020D2128 2c0090e5
	b        .loc_020D2154            ; 020D212C 080000ea
.loc_020D2130:
	ldr      r1, [sl, #0x8c]          ; 020D2130 8c109ae5
	add      r0, r1, #0x200           ; 020D2134 020c81e2
	ldrsh    r0, [r0, #0x18]          ; 020D2138 f801d0e1
	tst      r0, #2                   ; 020D213C 020010e3
	ldr      r0, [r1, #0x2c]          ; 020D2140 2c0091e5
	beq      .loc_020D2150            ; 020D2144 0100000a
.loc_020D2148:
	mov      r1, #0x24                ; 020D2148 2410a0e3
	b        .loc_020D2154            ; 020D214C 000000ea
.loc_020D2150:
	mov      r1, #9                   ; 020D2150 0910a0e3
.loc_020D2154:
	bl       ObjSetAnim               ; 020D2154 69cbfeeb
	ldr      r1, [sl, #0x8c]          ; 020D2158 8c109ae5
	mov      r4, #0x10                ; 020D215C 1040a0e3
	add      r0, r1, #0x200           ; 020D2160 020c81e2
	ldrsh    r0, [r0, #0x18]          ; 020D2164 f801d0e1
	mvn      r7, #0                   ; 020D2168 0070e0e3
	tst      r0, #2                   ; 020D216C 020010e3
	beq      .loc_020D2180            ; 020D2170 0200000a
	ldr      r0, [r1, #0x30]          ; 020D2174 300091e5
	mov      r1, #7                   ; 020D2178 0710a0e3
	b        .loc_020D21A0            ; 020D217C 070000ea
.loc_020D2180:
	ldr      r0, [sp, #8]             ; 020D2180 08009de5
	add      r2, sp, #0x18            ; 020D2184 18208de2
	ldrsb    r1, [r0, #2]             ; 020D2188 d210d0e1
	mov      r0, #7                   ; 020D218C 0700a0e3
	bl       Sub_020C6E30             ; 020D2190 26d3ffeb
	ldr      r0, [sl, #0x8c]          ; 020D2194 8c009ae5
	ldrh     r1, [sp, #0x30]          ; 020D2198 b013dde1
	ldr      r0, [r0, #0x30]          ; 020D219C 300090e5
.loc_020D21A0:
	bl       ObjSetAnim               ; 020D21A0 56cbfeeb
	mov      r0, #0x12                ; 020D21A4 1200a0e3
	bl       Sub_020D5C44             ; 020D21A8 a50e00eb
	mov      r2, r0                   ; 020D21AC 0020a0e1
	mov      r0, sl                   ; 020D21B0 0a00a0e1
	mov      r1, #1                   ; 020D21B4 0110a0e3
	bl       UiMsgSlotGetString       ; 020D21B8 e1d7ffeb
	mov      r5, r0                   ; 020D21BC 0050a0e1
	cmp      fp, #1                   ; 020D21C0 01005be3
	ldr      r0, [sl, #0x8c]          ; 020D21C4 8c009ae5
	bne      .loc_020D2298            ; 020D21C8 3200001a
	ldr      r0, [r0, #0x1d4]         ; 020D21CC d40190e5
	mov      r8, #0x10                ; 020D21D0 1080a0e3
	tst      r0, #1                   ; 020D21D4 010010e3
	mov      r0, sb                   ; 020D21D8 0900a0e1
	beq      .loc_020D2240            ; 020D21DC 1700000a
	bl       Sub_0210CCC8             ; 020D21E0 b8ea00eb
	str      r0, [sp, #0x10]          ; 020D21E4 10008de5
	bl       Sub_020AD690             ; 020D21E8 286dffeb
	str      r0, [sp, #0x14]          ; 020D21EC 14008de5
	mov      r0, #2                   ; 020D21F0 0200a0e3
	str      r0, [sp]                 ; 020D21F4 00008de5
	ldr      r0, [sp, #0x14]          ; 020D21F8 14009de5
	add      r4, sp, #0x32            ; 020D21FC 32408de2
	mov      r5, #3                   ; 020D2200 0350a0e3
	mov      r2, r5                   ; 020D2204 0520a0e1
	asr      r1, r0, #0x1f            ; 020D2208 c01fa0e1
	mov      r3, r4                   ; 020D220C 0430a0e1
	bl       NumberToText             ; 020D2210 e84bffeb
	mov      r1, #0                   ; 020D2214 0010a0e3
	ldr      r2, [sl, #0x8c]          ; 020D2218 8c209ae5
	sub      r0, r5, #4               ; 020D221C 040045e2
	ldr      r5, [r2, #0x10]          ; 020D2220 105092e5
	mov      r2, r1                   ; 020D2224 0120a0e1
	stm      sp, {r0, r4}             ; 020D2228 11008de8
	mov      r0, r5                   ; 020D222C 0500a0e1
	mov      r3, r1                   ; 020D2230 0130a0e1
.loc_020D2234:
	bl       CanvasDrawText           ; 020D2234 10dcfeeb
	mov      r0, r5                   ; 020D2238 0500a0e1
	b        .loc_020D2364            ; 020D223C 480000ea
.loc_020D2240:
	bl       InventoryGetCount        ; 020D2240 b06cffeb
	str      r0, [sp, #0x10]          ; 020D2244 10008de5
	str      r6, [sp]                 ; 020D2248 00608de5
	ldr      r1, [sp, #0x10]          ; 020D224C 10109de5
	mov      r0, r6                   ; 020D2250 0600a0e1
	asr      r2, r1, #0x1f            ; 020D2254 c12fa0e1
	mov      r3, #3                   ; 020D2258 0330a0e3
	bl       Sub_020A5168             ; 020D225C c14bffeb
	add      r4, sp, #0x32            ; 020D2260 32408de2
	mov      r0, r5                   ; 020D2264 0500a0e1
	mov      r2, r8                   ; 020D2268 0820a0e1
	mov      r1, r4                   ; 020D226C 0410a0e1
	bl       MsgExpandEscapes         ; 020D2270 b249ffeb
	ldr      r2, [sl, #0x8c]          ; 020D2274 8c209ae5
	sub      r0, r8, #0x11            ; 020D2278 110048e2
	ldr      r5, [r2, #0x10]          ; 020D227C 105092e5
	mov      r1, r6                   ; 020D2280 0610a0e1
	stm      sp, {r0, r4}             ; 020D2284 11008de8
	mov      r2, r6                   ; 020D2288 0620a0e1
	mov      r3, r6                   ; 020D228C 0630a0e1
	mov      r0, r5                   ; 020D2290 0500a0e1
	b        .loc_020D2234            ; 020D2294 e6ffffea
.loc_020D2298:
	add      r0, r0, #0x200           ; 020D2298 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D229C f801d0e1
	tst      r0, #2                   ; 020D22A0 020010e3
	beq      .loc_020D22FC            ; 020D22A4 1400000a
	add      r8, sp, #0x32            ; 020D22A8 32808de2
	mov      r0, r8                   ; 020D22AC 0800a0e1
	mov      r1, r4                   ; 020D22B0 0410a0e1
	mov      r2, #3                   ; 020D22B4 0320a0e3
	bl       Memcpy_020B88CC          ; 020D22B8 8399ffeb
	mov      r0, r6                   ; 020D22BC 0600a0e1
	mov      r1, r8                   ; 020D22C0 0810a0e1
	bl       MsgNameSlotSet           ; 020D22C4 9c4bffeb
	mov      r0, r5                   ; 020D22C8 0500a0e1
	mov      r2, r4                   ; 020D22CC 0420a0e1
	mov      r1, r8                   ; 020D22D0 0810a0e1
	bl       MsgExpandEscapes         ; 020D22D4 9949ffeb
	ldr      r1, [sl, #0x8c]          ; 020D22D8 8c109ae5
	sub      r0, r6, #1               ; 020D22DC 010046e2
	ldr      r4, [r1, #0x10]          ; 020D22E0 104091e5
	mov      r1, r6                   ; 020D22E4 0610a0e1
	stm      sp, {r0, r8}             ; 020D22E8 01018de8
	mov      r0, r4                   ; 020D22EC 0400a0e1
	mov      r2, r6                   ; 020D22F0 0620a0e1
	mov      r3, r6                   ; 020D22F4 0630a0e1
	b        .loc_020D235C            ; 020D22F8 170000ea
.loc_020D22FC:
	mov      r0, sb                   ; 020D22FC 0900a0e1
	bl       Sub_0210CD64             ; 020D2300 97ea00eb
	str      r0, [sp, #0x10]          ; 020D2304 10008de5
	bl       InventoryGetCount        ; 020D2308 7e6cffeb
	str      r0, [sp, #0x14]          ; 020D230C 14008de5
	str      r6, [sp]                 ; 020D2310 00608de5
	ldr      r1, [sp, #0x14]          ; 020D2314 14109de5
	mov      r0, r6                   ; 020D2318 0600a0e1
	mov      r3, #3                   ; 020D231C 0330a0e3
	asr      r2, r1, #0x1f            ; 020D2320 c12fa0e1
	bl       Sub_020A5168             ; 020D2324 8f4bffeb
	mov      r0, r5                   ; 020D2328 0500a0e1
	add      r5, sp, #0x32            ; 020D232C 32508de2
	mov      r2, r4                   ; 020D2330 0420a0e1
	mov      r1, r5                   ; 020D2334 0510a0e1
	bl       MsgExpandEscapes         ; 020D2338 8049ffeb
	ldr      r2, [sl, #0x8c]          ; 020D233C 8c209ae5
	sub      r0, r4, #0x11            ; 020D2340 110044e2
	ldr      r4, [r2, #0x10]          ; 020D2344 104092e5
	mov      r1, r6                   ; 020D2348 0610a0e1
	stm      sp, {r0, r5}             ; 020D234C 21008de8
	mov      r2, r6                   ; 020D2350 0620a0e1
	mov      r3, r6                   ; 020D2354 0630a0e1
	mov      r0, r4                   ; 020D2358 0400a0e1
.loc_020D235C:
	bl       CanvasDrawText           ; 020D235C c6dbfeeb
	mov      r0, r4                   ; 020D2360 0400a0e1
.loc_020D2364:
	bl       CanvasUpload             ; 020D2364 cedbfeeb
	mov      r0, sb                   ; 020D2368 0900a0e1
	bl       Sub_0210CE64             ; 020D236C bcea00eb
	str      r0, [sp, #0x10]          ; 020D2370 10008de5
	cmp      r0, r7                   ; 020D2374 070050e1
	beq      .loc_020D23F0            ; 020D2378 1c00000a
	ldr      r1, [sl, #0x8c]          ; 020D237C 8c109ae5
	add      r1, r1, #0x200           ; 020D2380 021c81e2
	ldrsh    r1, [r1, #0x18]          ; 020D2384 f811d1e1
	tst      r1, #2                   ; 020D2388 020011e3
	bne      .loc_020D2398            ; 020D238C 0100001a
	tst      r1, #4                   ; 020D2390 040011e3
	beq      .loc_020D23DC            ; 020D2394 1000000a
.loc_020D2398:
	mov      r4, #0xc                 ; 020D2398 0c40a0e3
	mov      r0, r4                   ; 020D239C 0400a0e1
	bl       Sub_020D5C44             ; 020D23A0 270e00eb
	str      r0, [sp, #0x10]          ; 020D23A4 10008de5
	bl       MsgGetStringBank7        ; 020D23A8 31d000eb
	ldr      r2, [sl, #0x8c]          ; 020D23AC 8c209ae5
	mov      r1, #0                   ; 020D23B0 0010a0e3
	ldr      r5, [r2, #0x10]          ; 020D23B4 105092e5
	sub      r2, r4, #0xd             ; 020D23B8 0d2044e2
	str      r2, [sp]                 ; 020D23BC 00208de5
	str      r0, [sp, #4]             ; 020D23C0 04008de5
	mov      r0, r5                   ; 020D23C4 0500a0e1
	mov      r3, r1                   ; 020D23C8 0130a0e1
	mov      r2, #0x10                ; 020D23CC 1020a0e3
	bl       CanvasDrawText           ; 020D23D0 a9dbfeeb
	mov      r0, r5                   ; 020D23D4 0500a0e1
	b        .loc_020D2428            ; 020D23D8 120000ea
.loc_020D23DC:
	bl       EvolutionGetLine         ; 020D23DC 58f4ffeb
	cmp      r0, #0                   ; 020D23E0 000050e3
	beq      .loc_020D242C            ; 020D23E4 1000000a
	ldrsh    r0, [r0, #4]             ; 020D23E8 f400d0e1
	b        .loc_020D23FC            ; 020D23EC 020000ea
.loc_020D23F0:
	mov      r0, #0xc                 ; 020D23F0 0c00a0e3
	bl       Sub_020D5C44             ; 020D23F4 120e00eb
	str      r0, [sp, #0x10]          ; 020D23F8 10008de5
.loc_020D23FC:
	bl       MsgGetStringBank7        ; 020D23FC 1cd000eb
	ldr      r2, [sl, #0x8c]          ; 020D2400 8c209ae5
	mov      r1, #0                   ; 020D2404 0010a0e3
	ldr      r4, [r2, #0x10]          ; 020D2408 104092e5
	mov      r3, r1                   ; 020D240C 0130a0e1
	str      r7, [sp]                 ; 020D2410 00708de5
	str      r0, [sp, #4]             ; 020D2414 04008de5
	mov      r0, r4                   ; 020D2418 0400a0e1
	mov      r2, #0x10                ; 020D241C 1020a0e3
	bl       CanvasDrawText           ; 020D2420 95dbfeeb
	mov      r0, r4                   ; 020D2424 0400a0e1
.loc_020D2428:
	bl       CanvasUpload             ; 020D2428 9ddbfeeb
.loc_020D242C:
	ldr      r0, [sl, #0x58]          ; 020D242C 58009ae5
	ldrsh    r4, [r0]                 ; 020D2430 f040d0e1
	cmp      r4, #0                   ; 020D2434 000054e3
	beq      .loc_020D24C0            ; 020D2438 2000000a
	sub      r0, r4, #2               ; 020D243C 020044e2
	lsl      r0, r0, #0x10            ; 020D2440 0008a0e1
	asr      r0, r0, #0x10            ; 020D2444 4008a0e1
	lsl      r0, r0, #0x10            ; 020D2448 0008a0e1
	lsr      r0, r0, #0x10            ; 020D244C 2008a0e1
	cmp      r0, #2                   ; 020D2450 020050e3
	bhi      .loc_020D24C0            ; 020D2454 1900008a
	ldr      r0, [sl, #0x8c]          ; 020D2458 8c009ae5
	ldr      r0, [r0, #0x28]          ; 020D245C 280090e5
	bl       ObjDestroy               ; 020D2460 4fcafeeb
	sub      r0, r4, #2               ; 020D2464 020044e2
	lsl      r0, r0, #0x10            ; 020D2468 0008a0e1
	asr      r0, r0, #0x10            ; 020D246C 4008a0e1
	cmp      r4, #4                   ; 020D2470 040054e3
	moveq    r0, #1                   ; 020D2474 0100a003
	add      r0, r0, #7               ; 020D2478 070080e2
	lsl      r0, r0, #1               ; 020D247C 8000a0e1
	bl       Sub_020D5C44             ; 020D2480 ef0d00eb
	mov      r4, r0                   ; 020D2484 0040a0e1
	mov      r0, #0                   ; 020D2488 0000a0e3
	bl       Thunk_020D5C34           ; 020D248C e80d00eb
	ldr      r1, [sl, #0x20]          ; 020D2490 20109ae5
	ldr      r2, [sl, #0x2c]          ; 020D2494 2c209ae5
	lsl      r1, r1, #0x10            ; 020D2498 0118a0e1
	lsl      r2, r2, #0x10            ; 020D249C 0228a0e1
	mov      r3, r4                   ; 020D24A0 0430a0e1
	asr      r1, r1, #0x10            ; 020D24A4 4118a0e1
	asr      r2, r2, #0x10            ; 020D24A8 4228a0e1
	bl       ObjCreateFromTemplate    ; 020D24AC ee96ffeb
	ldr      r2, [sl, #0x8c]          ; 020D24B0 8c209ae5
	mov      r1, #1                   ; 020D24B4 0110a0e3
	str      r1, [sp, #0xc]           ; 020D24B8 0c108de5
	str      r0, [r2, #0x28]          ; 020D24BC 280082e5
.loc_020D24C0:
	ldr      r0, [sl, #0x8c]          ; 020D24C0 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D24C4 d40190e5
	tst      r0, #1                   ; 020D24C8 010010e3
	movne    r0, #1                   ; 020D24CC 0100a013
	strne    r0, [sp, #0xc]           ; 020D24D0 0c008d15
	ldr      r0, [sp, #0xc]           ; 020D24D4 0c009de5
	cmp      r0, #1                   ; 020D24D8 010050e3
	addne    sp, sp, #0x40            ; 020D24DC 40d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D24E0 f88fbd18
	mov      r6, #0                   ; 020D24E4 0060a0e3
	sub      r4, r6, #8               ; 020D24E8 084046e2
	ldr      r0, [sl, #0x20]          ; 020D24EC 20009ae5
	ldr      r1, [sl, #0x24]          ; 020D24F0 24109ae5
	mov      r2, r6                   ; 020D24F4 0620a0e1
	mov      r3, r4                   ; 020D24F8 0430a0e1
	bl       BgSetScroll              ; 020D24FC 93b5feeb
	ldr      r1, [sl, #0x24]          ; 020D2500 24109ae5
	ldr      r0, [sl, #0x20]          ; 020D2504 20009ae5
	mov      r2, r6                   ; 020D2508 0620a0e1
	mov      r3, r4                   ; 020D250C 0430a0e1
	sub      r1, r1, #1               ; 020D2510 011041e2
	bl       BgSetScroll              ; 020D2514 8db5feeb
	add      r5, sp, #0x10            ; 020D2518 10508de2
	add      r4, sp, #0x14            ; 020D251C 14408de2
.loc_020D2520:
	ldr      r0, [sl, #0x8c]          ; 020D2520 8c009ae5
	mov      r1, r5                   ; 020D2524 0510a0e1
	add      r0, r0, r6, lsl #2       ; 020D2528 060180e0
	ldr      r0, [r0, #0x2c]          ; 020D252C 2c0090e5
	mov      r2, r4                   ; 020D2530 0420a0e1
	bl       ObjGetPosition           ; 020D2534 56cafeeb
	ldr      r0, [sp, #0x14]          ; 020D2538 14009de5
	ldr      r1, [sp, #0x10]          ; 020D253C 10109de5
	add      r2, r0, #8               ; 020D2540 082080e2
	str      r2, [sp, #0x14]          ; 020D2544 14208de5
	ldr      r0, [sl, #0x8c]          ; 020D2548 8c009ae5
	add      r0, r0, r6, lsl #2       ; 020D254C 060180e0
	ldr      r0, [r0, #0x2c]          ; 020D2550 2c0090e5
	bl       ObjSetPosition           ; 020D2554 42cafeeb
	add      r0, r6, #1               ; 020D2558 010086e2
	lsl      r0, r0, #0x10            ; 020D255C 0008a0e1
	asr      r6, r0, #0x10            ; 020D2560 4068a0e1
	cmp      r6, #2                   ; 020D2564 020056e3
	blt      .loc_020D2520            ; 020D2568 ecffffba
	add      sp, sp, #0x40            ; 020D256C 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D2570 f88fbde8
	.word    0x0215AE54          ; 020D2574


MenuPlateInfoEvent::
; General logic (not yet identified)
; arm at 0x020D2578, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020D2578 0f002de9


Sub_020D257C::
; General logic (not yet identified)
; arm at 0x020D257C, 0x2C bytes
; calls: Sub_020D1DC8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020D257C 08402de9
	ldr      r1, [sp, #0xc]           ; 020D2580 0c109de5
	cmp      r1, #3                   ; 020D2584 030051e3
	popne    {r3, lr}                 ; 020D2588 0840bd18
	addne    sp, sp, #0x10            ; 020D258C 10d08d12
	bxne     lr                       ; 020D2590 1eff2f11
	ldrsh    r1, [sp, #0x14]          ; 020D2594 f411dde1
	bl       Sub_020D1DC8             ; 020D2598 0afeffeb
	pop      {r3, lr}                 ; 020D259C 0840bde8
	add      sp, sp, #0x10            ; 020D25A0 10d08de2
	bx       lr                       ; 020D25A4 1eff2fe1


MenuPlateListStart::
; General logic (not yet identified)
; arm at 0x020D25A8, 0x378 bytes
; calls: MenuSub_020D5C20, UiBackgroundLoad, MenuSub_020D5C68, ResourceLoadFromTemplate, ResourceRefAcquire, MenuSub_020D5C58, CanvasCreateFromTemplate, CanvasClear ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020D25A8 f8412de9
	sub      sp, sp, #0xc             ; 020D25AC 0cd04de2
	mov      r7, r0                   ; 020D25B0 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020D25B4 8c0097e5
	mov      r6, #0                   ; 020D25B8 0060a0e3
	mvn      r1, #0                   ; 020D25BC 0010e0e3
	add      r0, r0, #0x200           ; 020D25C0 020c80e2
	strh     r1, [r0, #0x18]          ; 020D25C4 b811c0e1
	ldr      r0, [r7, #0x8c]          ; 020D25C8 8c0097e5
	mov      r5, r6                   ; 020D25CC 0650a0e1
	add      r0, r0, #0x200           ; 020D25D0 020c80e2
	strh     r6, [r0, #0x1a]          ; 020D25D4 ba61c0e1
	ldr      r0, [r7, #0x8c]          ; 020D25D8 8c0097e5
	mov      r4, #1                   ; 020D25DC 0140a0e3
	add      r0, r0, #0x200           ; 020D25E0 020c80e2
	strh     r1, [r0, #0x1c]          ; 020D25E4 bc11c0e1
	ldr      r0, [r7, #0x8c]          ; 020D25E8 8c0097e5
	add      r0, r0, #0x200           ; 020D25EC 020c80e2
	strh     r6, [r0, #0x1e]          ; 020D25F0 be61c0e1
	ldr      r0, [r7, #0x34]          ; 020D25F4 340097e5
	cmp      r0, #0x23                ; 020D25F8 230050e3
	mov      r0, r5                   ; 020D25FC 0500a0e1
	moveq    r6, r4                   ; 020D2600 0460a001
	bl       MenuSub_020D5C20         ; 020D2604 850d00eb
	mov      r1, r0                   ; 020D2608 0010a0e1
	mov      r0, r7                   ; 020D260C 0700a0e1
	mov      r2, r4                   ; 020D2610 0420a0e1
	bl       UiBackgroundLoad         ; 020D2614 0dd6ffeb
	mov      r0, r4                   ; 020D2618 0400a0e1
	bl       MenuSub_020D5C68         ; 020D261C 910d00eb
	sub      r1, r4, #2               ; 020D2620 021044e2
	str      r1, [sp]                 ; 020D2624 00108de5
	str      r1, [sp, #4]             ; 020D2628 04108de5
	ldr      r1, [r7, #0x20]          ; 020D262C 201097e5
	ldr      r2, [r7, #0x24]          ; 020D2630 242097e5
	ldr      r3, [r7, #0x28]          ; 020D2634 283097e5
	lsl      r1, r1, #0x10            ; 020D2638 0118a0e1
	lsl      r2, r2, #0x10            ; 020D263C 0228a0e1
	lsl      r3, r3, #0x10            ; 020D2640 0338a0e1
	asr      r1, r1, #0x10            ; 020D2644 4118a0e1
	asr      r2, r2, #0x10            ; 020D2648 4228a0e1
	asr      r3, r3, #0x10            ; 020D264C 4338a0e1
	bl       ResourceLoadFromTemplate ; 020D2650 7596ffeb
	mov      r0, r5                   ; 020D2654 0500a0e1
	bl       ResourceRefAcquire       ; 020D2658 b3d9feeb
	mov      r0, #6                   ; 020D265C 0600a0e3
	bl       MenuSub_020D5C58         ; 020D2660 7c0d00eb
	mov      r1, r0                   ; 020D2664 0010a0e1
	ldr      r0, [r7, #0x28]          ; 020D2668 280097e5
	lsl      r0, r0, #0x10            ; 020D266C 0008a0e1
	asr      r0, r0, #0x10            ; 020D2670 4008a0e1
	str      r0, [sp]                 ; 020D2674 00008de5
	ldr      r3, [r7, #0x24]          ; 020D2678 243097e5
	ldr      r0, [r7, #0x8c]          ; 020D267C 8c0097e5
	ldr      r2, [r7, #0x20]          ; 020D2680 202097e5
	sub      r3, r3, #1               ; 020D2684 013043e2
	lsl      r2, r2, #0x10            ; 020D2688 0228a0e1
	lsl      r3, r3, #0x10            ; 020D268C 0338a0e1
	ldr      r0, [r0]                 ; 020D2690 000090e5
	asr      r2, r2, #0x10            ; 020D2694 4228a0e1
	asr      r3, r3, #0x10            ; 020D2698 4338a0e1
	bl       CanvasCreateFromTemplate ; 020D269C 1f97ffeb
	ldr      r0, [r7, #0x8c]          ; 020D26A0 8c0097e5
	ldr      r0, [r0]                 ; 020D26A4 000090e5
	bl       CanvasClear              ; 020D26A8 08dbfeeb
	mov      r0, r7                   ; 020D26AC 0700a0e1
	mov      r1, r4                   ; 020D26B0 0410a0e1
	bl       UiMsgSlotLoad            ; 020D26B4 88d6ffeb
	mov      r1, #5                   ; 020D26B8 0510a0e3
	cmp      r6, #1                   ; 020D26BC 010056e3
	moveq    r1, #4                   ; 020D26C0 0410a003
	mov      r0, r7                   ; 020D26C4 0700a0e1
	mvn      r2, #0                   ; 020D26C8 0020e0e3
	bl       UiBuildItemList          ; 020D26CC f0d2ffeb
	ldr      r1, [r7, #0x8c]          ; 020D26D0 8c1097e5
	add      r1, r1, #0x200           ; 020D26D4 021c81e2
	strh     r0, [r1, #0x10]          ; 020D26D8 b001c1e1
	ldr      r0, [r7, #0x8c]          ; 020D26DC 8c0097e5
	add      r0, r0, #0x200           ; 020D26E0 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D26E4 f001d0e1
	cmp      r0, #1                   ; 020D26E8 010050e3
	ble      .loc_020D26FC            ; 020D26EC 020000da
	mov      r0, r7                   ; 020D26F0 0700a0e1
	mov      r1, #1                   ; 020D26F4 0110a0e3
	bl       MenuSub_020C79A0         ; 020D26F8 a8d4ffeb
.loc_020D26FC:
	mov      r0, r7                   ; 020D26FC 0700a0e1
	mov      r1, r4                   ; 020D2700 0410a0e1
	mov      r2, #0x47                ; 020D2704 4720a0e3
	bl       UiMsgSlotGetString       ; 020D2708 8dd6ffeb
	ldr      r1, [r7, #0x8c]          ; 020D270C 8c1097e5
	mov      r2, r5                   ; 020D2710 0520a0e1
	add      r1, r1, #0x200           ; 020D2714 021c81e2
	ldrsh    r1, [r1, #0x10]          ; 020D2718 f011d1e1
	mov      r3, r4                   ; 020D271C 0430a0e1
	str      r1, [sp]                 ; 020D2720 00108de5
	str      r0, [sp, #4]             ; 020D2724 04008de5
	mov      r0, r7                   ; 020D2728 0700a0e1
	mov      r1, #4                   ; 020D272C 0410a0e3
	bl       MenuSub_020C67B0         ; 020D2730 1ed0ffeb
	ldr      r0, [r7, #0x8c]          ; 020D2734 8c0097e5
	add      r0, r0, #0x200           ; 020D2738 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D273C f001d0e1
	cmp      r0, #0                   ; 020D2740 000050e3
	bne      .loc_020D2750            ; 020D2744 0100001a
	mov      r0, r4                   ; 020D2748 0400a0e1
	b        .loc_020D2754            ; 020D274C 000000ea
.loc_020D2750:
	mov      r0, r5                   ; 020D2750 0500a0e1
.loc_020D2754:
	bl       Sub_020930A8             ; 020D2754 5302ffeb
	mov      r0, r7                   ; 020D2758 0700a0e1
	mov      r1, r5                   ; 020D275C 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 020D2760 f9d0ffeb
	mov      r8, #3                   ; 020D2764 0380a0e3
	mov      r0, r8                   ; 020D2768 0800a0e1
	bl       Thunk_020D5C34           ; 020D276C 300d00eb
	mov      r1, r0                   ; 020D2770 0010a0e1
	mov      r2, r8                   ; 020D2774 0820a0e1
	mov      r0, r7                   ; 020D2778 0700a0e1
	bl       UiCreateObjects          ; 020D277C 67d1ffeb
	mov      r0, r5                   ; 020D2780 0500a0e1
	bl       MenuSub_020D5C8C         ; 020D2784 400d00eb
	ldr      r1, [r7, #0x20]          ; 020D2788 201097e5
	ldr      r2, [r7, #0x2c]          ; 020D278C 2c2097e5
	lsl      r1, r1, #0x10            ; 020D2790 0118a0e1
	lsl      r2, r2, #0x10            ; 020D2794 0228a0e1
	asr      r1, r1, #0x10            ; 020D2798 4118a0e1
	asr      r2, r2, #0x10            ; 020D279C 4228a0e1
	mov      r3, #5                   ; 020D27A0 0530a0e3
	bl       MenuSub_020B8E74         ; 020D27A4 b299ffeb
	ldr      r2, [r7, #0x8c]          ; 020D27A8 8c2097e5
	mov      r1, #1                   ; 020D27AC 0110a0e3
	str      r0, [r2, #0x124]         ; 020D27B0 240182e5
	mov      r0, r7                   ; 020D27B4 0700a0e1
	mov      r2, #0x37                ; 020D27B8 3720a0e3
	bl       UiMsgSlotGetString       ; 020D27BC 60d6ffeb
	mov      r1, r0                   ; 020D27C0 0010a0e1
	ldr      r0, [r7, #0x8c]          ; 020D27C4 8c0097e5
	cmp      r6, #0                   ; 020D27C8 000056e3
	ldr      r0, [r0, #0x124]         ; 020D27CC 240190e5
	bne      .loc_020D27DC            ; 020D27D0 0100001a
	bl       MenuSub_020B8F30         ; 020D27D4 d599ffeb
	b        .loc_020D27E0            ; 020D27D8 000000ea
.loc_020D27DC:
	bl       Thunk_020B8F3C           ; 020D27DC d699ffeb
.loc_020D27E0:
	add      r0, r6, #4               ; 020D27E0 040086e2
	lsl      r0, r0, #1               ; 020D27E4 8000a0e1
	bl       Sub_020D5C44             ; 020D27E8 150d00eb
	strh     r0, [sp, #8]             ; 020D27EC b800cde1
	ldrsh    r2, [sp, #8]             ; 020D27F0 f820dde1
	mov      r0, r7                   ; 020D27F4 0700a0e1
	mov      r1, r4                   ; 020D27F8 0410a0e1
	bl       UiMsgSlotGetString       ; 020D27FC 50d6ffeb
	ldr      r2, [r7, #0x8c]          ; 020D2800 8c2097e5
	sub      r3, r4, #2               ; 020D2804 023044e2
	ldr      r4, [r2]                 ; 020D2808 004092e5
	mov      r1, #0                   ; 020D280C 0010a0e3
	str      r3, [sp]                 ; 020D2810 00308de5
	str      r0, [sp, #4]             ; 020D2814 04008de5
	mov      r2, r1                   ; 020D2818 0120a0e1
	mov      r0, r4                   ; 020D281C 0400a0e1
	mov      r3, r1                   ; 020D2820 0130a0e1
	bl       CanvasDrawText           ; 020D2824 94dafeeb
	mov      r0, r4                   ; 020D2828 0400a0e1
	bl       CanvasUpload             ; 020D282C 9cdafeeb
	mov      r0, r7                   ; 020D2830 0700a0e1
	bl       MenuSub_020C879C         ; 020D2834 d8d7ffeb
	ldr      r1, [r7, #0x8c]          ; 020D2838 8c1097e5
	add      r0, r1, #0x200           ; 020D283C 020c81e2
	ldrsh    r0, [r0, #0x10]          ; 020D2840 f001d0e1
	cmp      r0, #0                   ; 020D2844 000050e3
	add      r0, r6, #1               ; 020D2848 010086e2
	add      r0, r1, r0, lsl #2       ; 020D284C 000181e0
	mov      r1, #2                   ; 020D2850 0210a0e3
	ldr      r0, [r0, #0x28]          ; 020D2854 280090e5
	bne      .loc_020D2864            ; 020D2858 0100001a
	bl       ObjFlagsSet              ; 020D285C 08cafeeb
	b        .loc_020D2868            ; 020D2860 000000ea
.loc_020D2864:
	bl       ObjFlagsClear            ; 020D2864 10cafeeb
.loc_020D2868:
	ldr      r0, [r7, #0x40]          ; 020D2868 400097e5
	ldrh     r0, [r0]                 ; 020D286C b000d0e1
	tst      r0, #0x200               ; 020D2870 020c10e3
	beq      .loc_020D28DC            ; 020D2874 1800000a
	ldr      r4, [r7, #0x50]          ; 020D2878 504097e5
	add      r0, sp, #0xa             ; 020D287C 0a008de2
	ldrsh    r2, [r4]                 ; 020D2880 f020d4e1
	add      r1, sp, #8               ; 020D2884 08108de2
	strh     r2, [sp, #8]             ; 020D2888 b820cde1
	ldrsh    r3, [r4, #2]             ; 020D288C f230d4e1
	ldrsh    r2, [r4]                 ; 020D2890 f020d4e1
	sub      r2, r3, r2               ; 020D2894 022043e0
	strh     r2, [sp, #0xa]           ; 020D2898 ba20cde1
	bl       Sub_0209316C             ; 020D289C 3202ffeb
	ldr      r1, [r7, #0x50]          ; 020D28A0 501097e5
	ldr      r0, [r7, #0x8c]          ; 020D28A4 8c0097e5
	ldrsh    r2, [r1]                 ; 020D28A8 f020d1e1
	add      r0, r0, #0x200           ; 020D28AC 020c80e2
	ldr      r1, [pc, #0x64]          ; 020D28B0 64109fe5
	strh     r2, [r0, #0x1a]          ; 020D28B4 ba21c0e1
	ldr      r2, [r7, #0x50]          ; 020D28B8 502097e5
	ldr      r0, [r7, #0x8c]          ; 020D28BC 8c0097e5
	ldrsh    r2, [r2, #2]             ; 020D28C0 f220d2e1
	add      r0, r0, #0x200           ; 020D28C4 020c80e2
	strh     r2, [r0, #0x1c]          ; 020D28C8 bc21c0e1
	ldr      r2, [r7, #0x40]          ; 020D28CC 402097e5
	ldrh     r0, [r2]                 ; 020D28D0 b000d2e1
	and      r0, r0, r1               ; 020D28D4 010000e0
	strh     r0, [r2]                 ; 020D28D8 b000c2e1
.loc_020D28DC:
	ldr      r0, [r7, #0x8c]          ; 020D28DC 8c0097e5
	mov      r2, #0                   ; 020D28E0 0020a0e3
	add      r0, r0, #0x19c           ; 020D28E4 670f80e2
	sub      r3, r2, #1               ; 020D28E8 013042e2
	mov      r1, #0xf                 ; 020D28EC 0f10a0e3
	bl       Sub_020B8A78             ; 020D28F0 6098ffeb
	ldr      r1, [r7, #0x8c]          ; 020D28F4 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D28F8 d40191e5
	orr      r0, r0, #1               ; 020D28FC 010080e3
	str      r0, [r1, #0x1d4]         ; 020D2900 d40181e5
	ldr      r1, [r7, #0x8c]          ; 020D2904 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020D2908 d40191e5
	orr      r0, r0, #2               ; 020D290C 020080e3
	str      r0, [r1, #0x1d4]         ; 020D2910 d40181e5
	add      sp, sp, #0xc             ; 020D2914 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020D2918 f881bde8
	.word    0x0000FDFF          ; 020D291C


MenuPlateListUpdate::
; General logic (not yet identified)
; arm at 0x020D2920, 0x54 bytes
; calls: TaskGetCurrent, MenuSub_020D29D0, MenuSub_020D2C9C, MenuSub_020D2E84
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D2920 38402de9
	bl       TaskGetCurrent           ; 020D2924 059afeeb
	mov      r5, r0                   ; 020D2928 0050a0e1
	ldr      r0, [r5, #0x34]          ; 020D292C 340095e5
	mov      r4, #1                   ; 020D2930 0140a0e3
	cmp      r0, #0x21                ; 020D2934 210050e3
	ldr      r0, [r5, #0x8c]          ; 020D2938 8c0095e5
	moveq    r4, #0                   ; 020D293C 0040a003
	ldr      r0, [r0, #0x1d4]         ; 020D2940 d40190e5
	tst      r0, #4                   ; 020D2944 040010e3
	popne    {r3, r4, r5, pc}         ; 020D2948 3880bd18
	mov      r0, r5                   ; 020D294C 0500a0e1
	mov      r1, r4                   ; 020D2950 0410a0e1
	bl       MenuSub_020D29D0         ; 020D2954 1d0000eb
	cmp      r4, #0                   ; 020D2958 000054e3
	mov      r0, r5                   ; 020D295C 0500a0e1
	bne      .loc_020D296C            ; 020D2960 0100001a
	bl       MenuSub_020D2C9C         ; 020D2964 cc0000eb
	pop      {r3, r4, r5, pc}         ; 020D2968 3880bde8
.loc_020D296C:
	bl       MenuSub_020D2E84         ; 020D296C 440100eb
	pop      {r3, r4, r5, pc}         ; 020D2970 3880bde8


MenuPlateListEnd::
; General logic (not yet identified)
; arm at 0x020D2974, 0x5C bytes
; calls: TaskGetCurrent, CanvasFree, ResourceRefRelease, Sub_02092F3C, UiObjSlotsResetOrFree, MenuSub_020B8F48, UiBackgroundFree, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020D2974 38402de9
	bl       TaskGetCurrent           ; 020D2978 f099feeb
	mov      r5, r0                   ; 020D297C 0050a0e1
	ldr      r0, [r5, #0x8c]          ; 020D2980 8c0095e5
	ldr      r0, [r0]                 ; 020D2984 000090e5
	bl       CanvasFree               ; 020D2988 5e96ffeb
	mov      r0, #0                   ; 020D298C 0000a0e3
	bl       ResourceRefRelease       ; 020D2990 03d9feeb
	bl       Sub_02092F3C             ; 020D2994 6801ffeb
	mov      r4, #1                   ; 020D2998 0140a0e3
	mov      r0, r5                   ; 020D299C 0500a0e1
	mov      r1, r4                   ; 020D29A0 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020D29A4 68d0ffeb
	ldr      r0, [r5, #0x8c]          ; 020D29A8 8c0095e5
	ldr      r0, [r0, #0x124]         ; 020D29AC 240190e5
	bl       MenuSub_020B8F48         ; 020D29B0 6499ffeb
	mov      r0, r5                   ; 020D29B4 0500a0e1
	mov      r1, r4                   ; 020D29B8 0410a0e1
	bl       UiBackgroundFree         ; 020D29BC 4ed5ffeb
	mov      r0, r5                   ; 020D29C0 0500a0e1
	mov      r1, r4                   ; 020D29C4 0410a0e1
	bl       UiMsgSlotFree            ; 020D29C8 d7d5ffeb
	pop      {r3, r4, r5, pc}         ; 020D29CC 3880bde8


MenuSub_020D29D0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020D29D0, 0x280 bytes
; calls: Sub_020B8A98, Sub_0209310C, Sub_020936E4, ItemGetRecord, MsgGetStringBank7, Sub_02093398, Sub_0210CF30, Sub_020C6E30 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020D29D0 f84f2de9
	sub      sp, sp, #0x28            ; 020D29D4 28d04de2
	mov      sl, r0                   ; 020D29D8 00a0a0e1
	ldr      r2, [sl, #0x8c]          ; 020D29DC 8c209ae5
	mov      sb, r1                   ; 020D29E0 0190a0e1
	add      r0, r2, #0x200           ; 020D29E4 020c82e2
	ldrsh    r0, [r0, #0x10]          ; 020D29E8 f001d0e1
	mov      r5, #0x1c                ; 020D29EC 1c50a0e3
	cmp      r0, #0                   ; 020D29F0 000050e3
	addle    sp, sp, #0x28            ; 020D29F4 28d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D29F8 f88fbdd8
	add      r0, r2, #0x19c           ; 020D29FC 670f82e2
	bl       Sub_020B8A98             ; 020D2A00 2498ffeb
	ldr      r1, [sl, #0x8c]          ; 020D2A04 8c109ae5
	add      r2, sp, #8               ; 020D2A08 08208de2
	add      r0, r1, #0x100           ; 020D2A0C 010c81e2
	ldrsh    r0, [r0, #0xa2]          ; 020D2A10 f20ad0e1
	cmp      r0, #1                   ; 020D2A14 010050e3
	ldreq    r0, [r1, #0x1d4]         ; 020D2A18 d4019105
	orreq    r0, r0, #2               ; 020D2A1C 02008003
	streq    r0, [r1, #0x1d4]         ; 020D2A20 d4018105
	add      r0, sp, #0xc             ; 020D2A24 0c008de2
	add      r1, sp, #0xa             ; 020D2A28 0a108de2
	bl       Sub_0209310C             ; 020D2A2C b601ffeb
	bl       Sub_020936E4             ; 020D2A30 2b03ffeb
	cmp      r0, #1                   ; 020D2A34 010050e3
	beq      .loc_020D2A50            ; 020D2A38 0400000a
	ldr      r0, [sl, #0x8c]          ; 020D2A3C 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020D2A40 d40190e5
	tst      r0, #1                   ; 020D2A44 010010e3
	addeq    sp, sp, #0x28            ; 020D2A48 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D2A4C f88fbd08
.loc_020D2A50:
	ldr      r2, [sl, #0x8c]          ; 020D2A50 8c209ae5
	ldrsh    r1, [sp, #0xc]           ; 020D2A54 fc10dde1
	add      r0, r2, #0x200           ; 020D2A58 020c82e2
	ldrsh    r0, [r0, #0x10]          ; 020D2A5C f001d0e1
	ldr      r6, [r2, #0x1c4]         ; 020D2A60 c46192e5
	cmp      r1, #0                   ; 020D2A64 000051e3
	str      r0, [sp, #4]             ; 020D2A68 04008de5
	mov      r7, #0                   ; 020D2A6C 0070a0e3
	ble      .loc_020D2BAC            ; 020D2A70 4d0000da
	mov      fp, r7                   ; 020D2A74 07b0a0e1
	mvn      r4, #0                   ; 020D2A78 0040e0e3
.loc_020D2A7C:
	ldrsh    r0, [sp, #0xa]           ; 020D2A7C fa00dde1
	add      r0, r7, r0               ; 020D2A80 000087e0
	mul      r1, r0, r5               ; 020D2A84 900501e0
	ldrsh    r0, [r6, r1]             ; 020D2A88 f10096e1
	bl       ItemGetRecord            ; 020D2A8C 9467ffeb
	ldrsh    r1, [sp, #0xa]           ; 020D2A90 fa10dde1
	add      r2, r7, r1               ; 020D2A94 012087e0
	mla      r1, r2, r5, r6           ; 020D2A98 926521e0
	ldrh     r1, [r1, #6]             ; 020D2A9C b610d1e1
	tst      r1, #2                   ; 020D2AA0 020011e3
	beq      .loc_020D2AB0            ; 020D2AA4 0100000a
	mov      r0, #1                   ; 020D2AA8 0100a0e3
	b        .loc_020D2AB4            ; 020D2AAC 000000ea
.loc_020D2AB0:
	ldrsh    r0, [r0, #4]             ; 020D2AB0 f400d0e1
.loc_020D2AB4:
	bl       MsgGetStringBank7        ; 020D2AB4 6ece00eb
	mov      r1, #0                   ; 020D2AB8 0010a0e3
	str      r0, [sp]                 ; 020D2ABC 00008de5
	mov      r0, r7                   ; 020D2AC0 0700a0e1
	mov      r2, #0x18                ; 020D2AC4 1820a0e3
	mov      r3, r1                   ; 020D2AC8 0130a0e1
	bl       Sub_02093398             ; 020D2ACC 3102ffeb
	ldrsh    r0, [sp, #0xa]           ; 020D2AD0 fa00dde1
	add      r0, r7, r0               ; 020D2AD4 000087e0
	mla      r1, r0, r5, r6           ; 020D2AD8 906521e0
	ldrh     r0, [r1, #6]             ; 020D2ADC b600d1e1
	tst      r0, #2                   ; 020D2AE0 020010e3
	beq      .loc_020D2AF4            ; 020D2AE4 0200000a
	mov      r0, r7                   ; 020D2AE8 0700a0e1
	mov      r1, #0x24                ; 020D2AEC 2410a0e3
	b        .loc_020D2B34            ; 020D2AF0 0f0000ea
.loc_020D2AF4:
	ldrsh    r0, [r1]                 ; 020D2AF4 f000d1e1
	bl       Sub_0210CF30             ; 020D2AF8 0ce900eb
	cmp      r0, r4                   ; 020D2AFC 040050e1
	beq      .loc_020D2B2C            ; 020D2B00 0900000a
	lsl      r0, r0, #0x10            ; 020D2B04 0008a0e1
	asr      r1, r0, #0x10            ; 020D2B08 4018a0e1
	mov      r0, #0                   ; 020D2B0C 0000a0e3
	add      r2, sp, #0xe             ; 020D2B10 0e208de2
	bl       Sub_020C6E30             ; 020D2B14 c5d0ffeb
	cmp      r0, r4                   ; 020D2B18 040050e1
	beq      .loc_020D2B38            ; 020D2B1C 0500000a
	mov      r0, r7                   ; 020D2B20 0700a0e1
	ldrsh    r1, [sp, #0xe]           ; 020D2B24 fe10dde1
	b        .loc_020D2B34            ; 020D2B28 010000ea
.loc_020D2B2C:
	mov      r0, r7                   ; 020D2B2C 0700a0e1
	mov      r1, #9                   ; 020D2B30 0910a0e3
.loc_020D2B34:
	bl       Sub_0209320C             ; 020D2B34 b401ffeb
.loc_020D2B38:
	cmp      sb, #0                   ; 020D2B38 000059e3
	bne      .loc_020D2B94            ; 020D2B3C 1400001a
	ldr      r0, [sl, #0x8c]          ; 020D2B40 8c009ae5
	mov      r2, #0xa                 ; 020D2B44 0a20a0e3
	ldr      r3, [r0, #0x224]         ; 020D2B48 243290e5
	mov      r0, r2                   ; 020D2B4C 0200a0e1
	mla      r8, r7, r0, r3           ; 020D2B50 973028e0
	mov      r1, fp                   ; 020D2B54 0b10a0e1
	mov      r0, r8                   ; 020D2B58 0800a0e1
	bl       MiCpuFill8               ; 020D2B5C 09d5fceb
	ldrsh    r0, [sp, #0xa]           ; 020D2B60 fa00dde1
	mov      r1, r8                   ; 020D2B64 0810a0e1
	mov      r2, #1                   ; 020D2B68 0120a0e3
	add      r3, r7, r0               ; 020D2B6C 003087e0
	mla      r0, r3, r5, r6           ; 020D2B70 936520e0
	ldrsh    r0, [r0, #2]             ; 020D2B74 f200d0e1
	bl       Sub_02093534             ; 020D2B78 6d02ffeb
	mov      r0, r7                   ; 020D2B7C 0700a0e1
	mov      r1, #1                   ; 020D2B80 0110a0e3
	mov      r2, #0x80                ; 020D2B84 8020a0e3
	mov      r3, fp                   ; 020D2B88 0b30a0e1
	str      r8, [sp]                 ; 020D2B8C 00808de5
	bl       Sub_02093398             ; 020D2B90 0002ffeb
.loc_020D2B94:
	add      r0, r7, #1               ; 020D2B94 010087e2
	lsl      r0, r0, #0x10            ; 020D2B98 0008a0e1
	asr      r7, r0, #0x10            ; 020D2B9C 4078a0e1
	ldrsh    r1, [sp, #0xc]           ; 020D2BA0 fc10dde1
	cmp      r1, r0, asr #16          ; 020D2BA4 400851e1
	bgt      .loc_020D2A7C            ; 020D2BA8 b3ffffca
.loc_020D2BAC:
	ldr      r0, [sp, #4]             ; 020D2BAC 04009de5
	bl       Sub_02092F8C             ; 020D2BB0 f500ffeb
	ldrsh    r2, [sp, #0xa]           ; 020D2BB4 fa20dde1
	ldrsh    r1, [sp, #8]             ; 020D2BB8 f810dde1
	mov      r4, #0x1c                ; 020D2BBC 1c40a0e3
	ldr      r0, [sl, #0x8c]          ; 020D2BC0 8c009ae5
	add      r1, r2, r1               ; 020D2BC4 011082e0
	mul      r2, r1, r4               ; 020D2BC8 910402e0
	ldrsh    r1, [r6, r2]             ; 020D2BCC f21096e1
	add      r0, r0, #0x200           ; 020D2BD0 020c80e2
	mov      r2, #0                   ; 020D2BD4 0020a0e3
	strh     r1, [r0, #0x18]          ; 020D2BD8 b811c0e1
	ldr      r0, [sl, #0x8c]          ; 020D2BDC 8c009ae5
	ldrsh    r1, [sp, #8]             ; 020D2BE0 f810dde1
	add      r0, r0, #0x200           ; 020D2BE4 020c80e2
	sub      r3, r2, #1               ; 020D2BE8 013042e2
	strh     r1, [r0, #0x1a]          ; 020D2BEC ba11c0e1
	ldr      r0, [sl, #0x8c]          ; 020D2BF0 8c009ae5
	ldrsh    r7, [sp, #0xa]           ; 020D2BF4 fa70dde1
	ldrsh    r5, [sp, #8]             ; 020D2BF8 f850dde1
	add      r0, r0, #0x200           ; 020D2BFC 020c80e2
	mov      r1, #0xf                 ; 020D2C00 0f10a0e3
	add      r5, r7, r5               ; 020D2C04 055087e0
	strh     r5, [r0, #0x1c]          ; 020D2C08 bc51c0e1
	ldrsh    r7, [sp, #0xa]           ; 020D2C0C fa70dde1
	ldrsh    r5, [sp, #8]             ; 020D2C10 f850dde1
	ldr      r0, [sl, #0x8c]          ; 020D2C14 8c009ae5
	add      r5, r7, r5               ; 020D2C18 055087e0
	mla      r4, r5, r4, r6           ; 020D2C1C 956424e0
	ldrh     r4, [r4, #6]             ; 020D2C20 b640d4e1
	add      r0, r0, #0x200           ; 020D2C24 020c80e2
	strh     r4, [r0, #0x1e]          ; 020D2C28 be41c0e1
	ldr      r4, [sl, #0x8c]          ; 020D2C2C 8c409ae5
	ldr      r0, [r4, #0x1d4]         ; 020D2C30 d40194e5
	bic      r0, r0, #1               ; 020D2C34 0100c0e3
	str      r0, [r4, #0x1d4]         ; 020D2C38 d40184e5
	ldr      r0, [sl, #0x8c]          ; 020D2C3C 8c009ae5
	add      r0, r0, #0x19c           ; 020D2C40 670f80e2
	bl       Sub_020B8A78             ; 020D2C44 8b97ffeb
	add      sp, sp, #0x28            ; 020D2C48 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020D2C4C f88fbde8


MenuSub_020D2C50::
; General logic (not yet identified)
; arm at 0x020D2C50, 0x4C bytes
; calls: Sub_020BBA54
; called from 2 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020D2C50 00402de9
	sub      sp, sp, #0x14            ; 020D2C54 14d04de2
	mov      ip, #3                   ; 020D2C58 03c0a0e3
	str      ip, [sp, #4]             ; 020D2C5C 04c08de5
	add      r3, sp, #4               ; 020D2C60 04308de2
	sub      ip, sp, #0xc             ; 020D2C64 0cc04de2
	mov      lr, r0                   ; 020D2C68 00e0a0e1
	strh     r1, [sp, #0xc]           ; 020D2C6C bc10cde1
	strh     r2, [sp, #0xe]           ; 020D2C70 be20cde1
	ldm      r3, {r0, r1, r2, r3}     ; 020D2C74 0f0093e8
	stm      ip, {r0, r1, r2, r3}     ; 020D2C78 0f008ce8
	ldr      r0, [lr, #0x1c]          ; 020D2C7C 1c009ee5
	ldm      ip, {r1, r2, r3}         ; 020D2C80 0e009ce8
	rsb      r0, r0, #1               ; 020D2C84 010060e2
	lsl      r0, r0, #0x10            ; 020D2C88 0008a0e1
	asr      r0, r0, #0x10            ; 020D2C8C 4008a0e1
	bl       Sub_020BBA54             ; 020D2C90 6fa3ffeb
	add      sp, sp, #0x14            ; 020D2C94 14d08de2
	ldm      sp!, {pc}                ; 020D2C98 0080bde8


MenuSub_020D2C9C::
; General logic (not yet identified)
; arm at 0x020D2C9C, 0x1E8 bytes
; calls: PadGetPressed, MenuSub_020D5C7C, TouchFindRect, UiFadeOut, MenuSub_020C7F3C, SoundEffectPlay, MenuSub_020D2C50
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D2C9C f8402de9
	mov      r6, r0                   ; 020D2CA0 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020D2CA4 8c0096e5
	mov      r4, #0                   ; 020D2CA8 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D2CAC d40190e5
	tst      r0, #0x10000000          ; 020D2CB0 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D2CB4 f880bd18
	bl       PadGetPressed            ; 020D2CB8 c09dfeeb
	mov      r7, r0                   ; 020D2CBC 0070a0e1
	mov      r0, r4                   ; 020D2CC0 0400a0e1
	bl       MenuSub_020D5C7C         ; 020D2CC4 ec0b00eb
	mov      r5, #2                   ; 020D2CC8 0250a0e3
	mov      r1, r0                   ; 020D2CCC 0010a0e1
	mov      r0, r4                   ; 020D2CD0 0400a0e1
	mov      r2, r5                   ; 020D2CD4 0520a0e1
	bl       TouchFindRect            ; 020D2CD8 8b97ffeb
	mov      r0, r4                   ; 020D2CDC 0400a0e1
	bl       MenuSub_020D5C7C         ; 020D2CE0 e50b00eb
	mov      r2, r5                   ; 020D2CE4 0520a0e1
	mov      r1, r0                   ; 020D2CE8 0010a0e1
	mov      r0, #1                   ; 020D2CEC 0100a0e3
	bl       TouchFindRect            ; 020D2CF0 8597ffeb
	mov      r5, r0                   ; 020D2CF4 0050a0e1
	tst      r7, #2                   ; 020D2CF8 020017e3
	bne      .loc_020D2D08            ; 020D2CFC 0100001a
	cmp      r5, #1                   ; 020D2D00 010055e3
	bne      .loc_020D2D0C            ; 020D2D04 0000001a
.loc_020D2D08:
	mov      r4, #1                   ; 020D2D08 0140a0e3
.loc_020D2D0C:
	tst      r7, #0x800               ; 020D2D0C 020b17e3
	bne      .loc_020D2D1C            ; 020D2D10 0100001a
	cmp      r5, #0                   ; 020D2D14 000055e3
	bne      .loc_020D2D30            ; 020D2D18 0400001a
.loc_020D2D1C:
	ldr      r0, [r6, #0x8c]          ; 020D2D1C 8c0096e5
	add      r0, r0, #0x200           ; 020D2D20 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D2D24 f001d0e1
	cmp      r0, #0                   ; 020D2D28 000050e3
	movgt    r4, #2                   ; 020D2D2C 0240a0c3
.loc_020D2D30:
	cmp      r4, #0                   ; 020D2D30 000054e3
	beq      .loc_020D2E40            ; 020D2D34 4100000a
	ldr      r1, [r6, #0x8c]          ; 020D2D38 8c1096e5
	cmp      r4, #1                   ; 020D2D3C 010054e3
	ldr      r0, [r1, #0x1d4]         ; 020D2D40 d40191e5
	orr      r0, r0, #2               ; 020D2D44 020080e3
	str      r0, [r1, #0x1d4]         ; 020D2D48 d40181e5
	ldr      r1, [r6, #0x8c]          ; 020D2D4C 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020D2D50 d40191e5
	orr      r0, r0, #4               ; 020D2D54 040080e3
	str      r0, [r1, #0x1d4]         ; 020D2D58 d40181e5
	bne      .loc_020D2D98            ; 020D2D5C 0d00001a
	bl       UiFadeOut                ; 020D2D60 6bd5ffeb
	ldr      r0, [r6, #0x8c]          ; 020D2D64 8c0096e5
	mov      r1, #0x17                ; 020D2D68 1710a0e3
	str      r1, [r0, #0x1d8]         ; 020D2D6C d81180e5
	ldr      r0, [r6, #0x8c]          ; 020D2D70 8c0096e5
	add      r0, r0, #0x200           ; 020D2D74 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D2D78 f001d0e1
	cmp      r0, #0                   ; 020D2D7C 000050e3
	bne      .loc_020D2D88            ; 020D2D80 0000001a
	b        .loc_020D2D90            ; 020D2D84 010000ea
.loc_020D2D88:
	cmp      r5, #1                   ; 020D2D88 010055e3
	bne      .loc_020D2E40            ; 020D2D8C 2b00001a
.loc_020D2D90:
	mov      r0, #2                   ; 020D2D90 0200a0e3
	b        .loc_020D2E3C            ; 020D2D94 280000ea
.loc_020D2D98:
	cmp      r4, #2                   ; 020D2D98 020054e3
	bne      .loc_020D2E40            ; 020D2D9C 2700001a
	bl       UiFadeOut                ; 020D2DA0 5bd5ffeb
	ldr      r0, [r6, #0x8c]          ; 020D2DA4 8c0096e5
	ldr      r3, [r6, #0x4c]          ; 020D2DA8 4c3096e5
	add      r0, r0, #0x200           ; 020D2DAC 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D2DB0 f801d0e1
	mov      r2, #0x3f                ; 020D2DB4 3f20a0e3
	mov      r1, #4                   ; 020D2DB8 0410a0e3
	strh     r0, [r3]                 ; 020D2DBC b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2DC0 8c0096e5
	ldr      r3, [r6, #0x50]          ; 020D2DC4 503096e5
	add      r0, r0, #0x200           ; 020D2DC8 020c80e2
	ldrsh    r0, [r0, #0x1a]          ; 020D2DCC fa01d0e1
	strh     r0, [r3]                 ; 020D2DD0 b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2DD4 8c0096e5
	ldr      r3, [r6, #0x50]          ; 020D2DD8 503096e5
	add      r0, r0, #0x200           ; 020D2DDC 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020D2DE0 fc01d0e1
	strh     r0, [r3, #2]             ; 020D2DE4 b200c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2DE8 8c0096e5
	ldr      r3, [r6, #0x58]          ; 020D2DEC 583096e5
	add      r0, r0, #0x200           ; 020D2DF0 020c80e2
	ldrsh    r0, [r0, #0x1e]          ; 020D2DF4 fe01d0e1
	strh     r0, [r3]                 ; 020D2DF8 b000c3e1
	ldr      r3, [r6, #0x40]          ; 020D2DFC 403096e5
	ldrh     r0, [r3]                 ; 020D2E00 b000d3e1
	orr      r0, r0, #0x80            ; 020D2E04 800080e3
	strh     r0, [r3]                 ; 020D2E08 b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2E0C 8c0096e5
	str      r2, [r0, #0x1d8]         ; 020D2E10 d82180e5
	ldr      r0, [r6, #0x1c]          ; 020D2E14 1c0096e5
	lsl      r0, r0, #0x10            ; 020D2E18 0008a0e1
	asr      r0, r0, #0x10            ; 020D2E1C 4008a0e1
	bl       MenuSub_020C7F3C         ; 020D2E20 45d4ffeb
	ldr      r0, [r6, #0x1c]          ; 020D2E24 1c0096e5
	mov      r1, #5                   ; 020D2E28 0510a0e3
	lsl      r0, r0, #0x10            ; 020D2E2C 0008a0e1
	asr      r0, r0, #0x10            ; 020D2E30 4008a0e1
	bl       MenuSub_020C7F3C         ; 020D2E34 40d4ffeb
	mov      r0, #1                   ; 020D2E38 0100a0e3
.loc_020D2E3C:
	bl       SoundEffectPlay          ; 020D2E3C e4e4feeb
.loc_020D2E40:
	ldr      r2, [r6, #0x8c]          ; 020D2E40 8c2096e5
	add      r0, r2, #0x200           ; 020D2E44 020c82e2
	ldrsh    r1, [r0, #0x10]          ; 020D2E48 f011d0e1
	cmp      r1, #0                   ; 020D2E4C 000051e3
	pople    {r3, r4, r5, r6, r7, pc} ; 020D2E50 f880bdd8
	ldr      r1, [r2, #0x1d4]         ; 020D2E54 d41192e5
	tst      r1, #2                   ; 020D2E58 020011e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D2E5C f880bd08
	ldrsh    r1, [r0, #0x18]          ; 020D2E60 f811d0e1
	ldrsh    r2, [r0, #0x1e]          ; 020D2E64 fe21d0e1
	mov      r0, r6                   ; 020D2E68 0600a0e1
	bl       MenuSub_020D2C50         ; 020D2E6C 77ffffeb
	ldr      r1, [r6, #0x8c]          ; 020D2E70 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020D2E74 d40191e5
	bic      r0, r0, #2               ; 020D2E78 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020D2E7C d40181e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020D2E80 f880bde8


MenuSub_020D2E84::
; General logic (not yet identified)
; arm at 0x020D2E84, 0x1C4 bytes
; calls: PadGetPressed, MenuSub_020D5C7C, TouchFindRect, UiFadeOut, MenuSub_020C7F3C, SoundEffectPlay, MenuSub_020D2C50
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020D2E84 f8402de9
	mov      r6, r0                   ; 020D2E88 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020D2E8C 8c0096e5
	mov      r4, #0                   ; 020D2E90 0040a0e3
	ldr      r0, [r0, #0x1d4]         ; 020D2E94 d40190e5
	tst      r0, #0x10000000          ; 020D2E98 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 020D2E9C f880bd18
	bl       PadGetPressed            ; 020D2EA0 469dfeeb
	mov      r7, r0                   ; 020D2EA4 0070a0e1
	mov      r0, r4                   ; 020D2EA8 0400a0e1
	bl       MenuSub_020D5C7C         ; 020D2EAC 720b00eb
	mov      r5, #2                   ; 020D2EB0 0250a0e3
	mov      r1, r0                   ; 020D2EB4 0010a0e1
	mov      r0, r4                   ; 020D2EB8 0400a0e1
	mov      r2, r5                   ; 020D2EBC 0520a0e1
	bl       TouchFindRect            ; 020D2EC0 1197ffeb
	mov      r0, r4                   ; 020D2EC4 0400a0e1
	bl       MenuSub_020D5C7C         ; 020D2EC8 6b0b00eb
	mov      r2, r5                   ; 020D2ECC 0520a0e1
	mov      r1, r0                   ; 020D2ED0 0010a0e1
	mov      r0, #1                   ; 020D2ED4 0100a0e3
	bl       TouchFindRect            ; 020D2ED8 0b97ffeb
	mov      r5, r0                   ; 020D2EDC 0050a0e1
	tst      r7, #2                   ; 020D2EE0 020017e3
	bne      .loc_020D2EF0            ; 020D2EE4 0100001a
	cmp      r5, #1                   ; 020D2EE8 010055e3
	bne      .loc_020D2EF4            ; 020D2EEC 0000001a
.loc_020D2EF0:
	mov      r4, #1                   ; 020D2EF0 0140a0e3
.loc_020D2EF4:
	tst      r7, #0x800               ; 020D2EF4 020b17e3
	bne      .loc_020D2F04            ; 020D2EF8 0100001a
	cmp      r5, #0                   ; 020D2EFC 000055e3
	bne      .loc_020D2F18            ; 020D2F00 0400001a
.loc_020D2F04:
	ldr      r0, [r6, #0x8c]          ; 020D2F04 8c0096e5
	add      r0, r0, #0x200           ; 020D2F08 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D2F0C f001d0e1
	cmp      r0, #0                   ; 020D2F10 000050e3
	movgt    r4, #2                   ; 020D2F14 0240a0c3
.loc_020D2F18:
	cmp      r4, #0                   ; 020D2F18 000054e3
	beq      .loc_020D3004            ; 020D2F1C 3800000a
	ldr      r1, [r6, #0x8c]          ; 020D2F20 8c1096e5
	cmp      r4, #1                   ; 020D2F24 010054e3
	ldr      r0, [r1, #0x1d4]         ; 020D2F28 d40191e5
	orr      r0, r0, #2               ; 020D2F2C 020080e3
	str      r0, [r1, #0x1d4]         ; 020D2F30 d40181e5
	bne      .loc_020D2F70            ; 020D2F34 0d00001a
	bl       UiFadeOut                ; 020D2F38 f5d4ffeb
	ldr      r0, [r6, #0x8c]          ; 020D2F3C 8c0096e5
	mov      r1, #0x17                ; 020D2F40 1710a0e3
	str      r1, [r0, #0x1d8]         ; 020D2F44 d81180e5
	ldr      r0, [r6, #0x8c]          ; 020D2F48 8c0096e5
	add      r0, r0, #0x200           ; 020D2F4C 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020D2F50 f001d0e1
	cmp      r0, #0                   ; 020D2F54 000050e3
	bne      .loc_020D2F60            ; 020D2F58 0000001a
	b        .loc_020D2F68            ; 020D2F5C 010000ea
.loc_020D2F60:
	cmp      r5, #1                   ; 020D2F60 010055e3
	bne      .loc_020D3004            ; 020D2F64 2600001a
.loc_020D2F68:
	mov      r0, #2                   ; 020D2F68 0200a0e3
	b        .loc_020D3000            ; 020D2F6C 230000ea
.loc_020D2F70:
	cmp      r4, #2                   ; 020D2F70 020054e3
	bne      .loc_020D3004            ; 020D2F74 2200001a
	bl       UiFadeOut                ; 020D2F78 e5d4ffeb
	ldr      r0, [r6, #0x8c]          ; 020D2F7C 8c0096e5
	ldr      r3, [r6, #0x4c]          ; 020D2F80 4c3096e5
	add      r0, r0, #0x200           ; 020D2F84 020c80e2
	ldrsh    r0, [r0, #0x18]          ; 020D2F88 f801d0e1
	mov      r2, #0x41                ; 020D2F8C 4120a0e3
	mov      r1, #4                   ; 020D2F90 0410a0e3
	strh     r0, [r3]                 ; 020D2F94 b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2F98 8c0096e5
	ldr      r3, [r6, #0x50]          ; 020D2F9C 503096e5
	add      r0, r0, #0x200           ; 020D2FA0 020c80e2
	ldrsh    r0, [r0, #0x1a]          ; 020D2FA4 fa01d0e1
	strh     r0, [r3]                 ; 020D2FA8 b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2FAC 8c0096e5
	ldr      r3, [r6, #0x50]          ; 020D2FB0 503096e5
	add      r0, r0, #0x200           ; 020D2FB4 020c80e2
	ldrsh    r0, [r0, #0x1c]          ; 020D2FB8 fc01d0e1
	strh     r0, [r3, #2]             ; 020D2FBC b200c3e1
	ldr      r3, [r6, #0x40]          ; 020D2FC0 403096e5
	ldrh     r0, [r3]                 ; 020D2FC4 b000d3e1
	orr      r0, r0, #0x80            ; 020D2FC8 800080e3
	strh     r0, [r3]                 ; 020D2FCC b000c3e1
	ldr      r0, [r6, #0x8c]          ; 020D2FD0 8c0096e5
	str      r2, [r0, #0x1d8]         ; 020D2FD4 d82180e5
	ldr      r0, [r6, #0x1c]          ; 020D2FD8 1c0096e5
	lsl      r0, r0, #0x10            ; 020D2FDC 0008a0e1
	asr      r0, r0, #0x10            ; 020D2FE0 4008a0e1
	bl       MenuSub_020C7F3C         ; 020D2FE4 d4d3ffeb
	ldr      r0, [r6, #0x1c]          ; 020D2FE8 1c0096e5
	mov      r1, #5                   ; 020D2FEC 0510a0e3
	lsl      r0, r0, #0x10            ; 020D2FF0 0008a0e1
	asr      r0, r0, #0x10            ; 020D2FF4 4008a0e1
	bl       MenuSub_020C7F3C         ; 020D2FF8 cfd3ffeb
	mov      r0, #1                   ; 020D2FFC 0100a0e3
.loc_020D3000:
	bl       SoundEffectPlay          ; 020D3000 73e4feeb
.loc_020D3004:
	ldr      r2, [r6, #0x8c]          ; 020D3004 8c2096e5
	add      r0, r2, #0x200           ; 020D3008 020c82e2
	ldrsh    r1, [r0, #0x10]          ; 020D300C f011d0e1
	cmp      r1, #0                   ; 020D3010 000051e3
	pople    {r3, r4, r5, r6, r7, pc} ; 020D3014 f880bdd8
	ldr      r1, [r2, #0x1d4]         ; 020D3018 d41192e5
	tst      r1, #2                   ; 020D301C 020011e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 020D3020 f880bd08
	ldrsh    r1, [r0, #0x18]          ; 020D3024 f811d0e1
	ldrsh    r2, [r0, #0x1e]          ; 020D3028 fe21d0e1
	mov      r0, r6                   ; 020D302C 0600a0e1
	bl       MenuSub_020D2C50         ; 020D3030 06ffffeb
	ldr      r1, [r6, #0x8c]          ; 020D3034 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020D3038 d40191e5
	bic      r0, r0, #2               ; 020D303C 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020D3040 d40181e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020D3044 f880bde8

