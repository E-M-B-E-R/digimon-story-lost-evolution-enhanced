; display/display_020FBD1C.s  0x020FBD1C-0x02106DC4  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_020FBD1C::
; General logic (not yet identified)
; arm at 0x020FBD1C, 0x7C bytes, class: display
; calls: ModeChange, Thunk_0207B418, ResourceRefAcquire
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020FBD1C 10402de9
	ldr      r2, [pc, #0x64]          ; 020FBD20 64209fe5
	mov      r4, #0                   ; 020FBD24 0040a0e3
	str      r4, [r2, #0xfc]          ; 020FBD28 fc4082e5
	ldr      r1, [pc, #0x5c]          ; 020FBD2C 5c109fe5
	str      r4, [r2, #0xf8]          ; 020FBD30 f84082e5
	sub      r3, r4, #1               ; 020FBD34 013044e2
	strh     r3, [r1, #0x2a]          ; 020FBD38 ba32c1e1
	cmp      r0, #1                   ; 020FBD3C 010050e3
	bne      .loc_020FBD70            ; 020FBD40 0a00001a
	orr      r0, r4, #1               ; 020FBD44 010084e3
	ldr      r1, [pc, #0x44]          ; 020FBD48 44109fe5
	str      r0, [r2, #0xf8]          ; 020FBD4C f80082e5
	mov      r0, #0xc                 ; 020FBD50 0c00a0e3
	str      r1, [r2, #0x130]         ; 020FBD54 301182e5
	bl       ModeChange               ; 020FBD58 6b1ffeeb
	mov      r0, r4                   ; 020FBD5C 0400a0e1
	mov      r2, r4                   ; 020FBD60 0420a0e1
	mov      r1, #0xf                 ; 020FBD64 0f10a0e3
	bl       Thunk_0207B418           ; 020FBD68 aafdfdeb
	b        .loc_020FBD78            ; 020FBD6C 010000ea
.loc_020FBD70:
	mov      r0, #0xc                 ; 020FBD70 0c00a0e3
	bl       ModeChange               ; 020FBD74 641ffeeb
.loc_020FBD78:
	mov      r0, #4                   ; 020FBD78 0400a0e3
	bl       ResourceRefAcquire       ; 020FBD7C ea33feeb
	mov      r0, #6                   ; 020FBD80 0600a0e3
	bl       ResourceRefAcquire       ; 020FBD84 e833feeb
	pop      {r4, pc}                 ; 020FBD88 1080bde8
	.word    0x0223B824          ; 020FBD8C
	.word    0x0223B924          ; 020FBD90
	.word    0x0223B81C          ; 020FBD94


Sub_020FBD98::
; General logic (not yet identified)
; arm at 0x020FBD98, 0x308 bytes
; calls: Sub_020FC8A0, Sub_020FD628, Sub_020FD644, Sub_020BA8D8, Thunk_020F9A74, Sub_020BA8A4, Sub_020BA86C, ScreenEffectStart ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020FBD98 f84f2de9
	sub      sp, sp, #0x28            ; 020FBD9C 28d04de2
	ldr      sb, [pc, #0xb04]         ; 020FBDA0 049b9fe5
	mov      r7, #0xa                 ; 020FBDA4 0a70a0e3
	ldr      r0, [sb, #0xfc]          ; 020FBDA8 fc0099e5
	ldr      r4, [pc, #0xafc]         ; 020FBDAC fc4a9fe5
	cmp      r0, #0x320               ; 020FBDB0 320e50e3
	ldr      r5, [pc, #0xaf8]         ; 020FBDB4 f85a9fe5
	mov      r6, #3                   ; 020FBDB8 0360a0e3
	mov      r8, #2                   ; 020FBDBC 0280a0e3
	mov      sl, #1                   ; 020FBDC0 01a0a0e3
	mov      fp, #0                   ; 020FBDC4 00b0a0e3
	bgt      .loc_020FBE9C            ; 020FBDC8 330000ca
	cmp      r0, #0x320               ; 020FBDCC 320e50e3
	bge      Sub_020FC8A0             ; 020FBDD0 b20200aa
	cmp      r0, #0xfa                ; 020FBDD4 fa0050e3
	bgt      .loc_020FBE3C            ; 020FBDD8 170000ca
	cmp      r0, #0xfa                ; 020FBDDC fa0050e3
	mov      r4, r7                   ; 020FBDE0 0740a0e1
	bge      .loc_020FC67C            ; 020FBDE4 240200aa
	cmp      r0, #0xc8                ; 020FBDE8 c80050e3
	bgt      .loc_020FBE18            ; 020FBDEC 090000ca
	bge      .loc_020FC058            ; 020FBDF0 980000aa
	cmp      r0, #0xa                 ; 020FBDF4 0a0050e3
	bgt      .loc_020FBE0C            ; 020FBDF8 030000ca
	bge      .loc_020FBFB4            ; 020FBDFC 6c0000aa
	cmp      r0, #0                   ; 020FBE00 000050e3
	beq      .loc_020FBFA8            ; 020FBE04 6700000a
	b        Sub_020FC8A0             ; 020FBE08 a40200ea
.loc_020FBE0C:
	cmp      r0, #0x14                ; 020FBE0C 140050e3
	beq      .loc_020FC048            ; 020FBE10 8c00000a
	b        Sub_020FC8A0             ; 020FBE14 a10200ea
.loc_020FBE18:
	cmp      r0, #0xdc                ; 020FBE18 dc0050e3
	bgt      .loc_020FBE30            ; 020FBE1C 030000ca
	bge      .loc_020FC43C            ; 020FBE20 850100aa
	cmp      r0, #0xd2                ; 020FBE24 d20050e3
	beq      .loc_020FC3FC            ; 020FBE28 7301000a
	b        Sub_020FC8A0             ; 020FBE2C 9b0200ea
.loc_020FBE30:
	cmp      r0, #0xe6                ; 020FBE30 e60050e3
	beq      .loc_020FC56C            ; 020FBE34 cc01000a
	b        Sub_020FC8A0             ; 020FBE38 980200ea
.loc_020FBE3C:
	cmp      r0, #0x1a4               ; 020FBE3C 690f50e3
	bgt      .loc_020FBE74            ; 020FBE40 0b0000ca
	bge      .loc_020FC7B8            ; 020FBE44 5b0200aa
	ldr      r4, [pc, #0xa68]         ; 020FBE48 684a9fe5
	cmp      r0, r4                   ; 020FBE4C 040050e1
	bgt      .loc_020FBE64            ; 020FBE50 030000ca
	bge      .loc_020FC694            ; 020FBE54 0e0200aa
	cmp      r0, #0x190               ; 020FBE58 190e50e3
	beq      .loc_020FC684            ; 020FBE5C 0802000a
	b        Sub_020FC8A0             ; 020FBE60 8e0200ea
.loc_020FBE64:
	add      r1, r4, #5               ; 020FBE64 051084e2
	cmp      r0, r1                   ; 020FBE68 010050e1
	beq      .loc_020FC78C            ; 020FBE6C 4602000a
	b        Sub_020FC8A0             ; 020FBE70 8a0200ea
.loc_020FBE74:
	ldr      r1, [pc, #0xa40]         ; 020FBE74 401a9fe5
	cmp      r0, r1                   ; 020FBE78 010050e1
	bgt      .loc_020FBE90            ; 020FBE7C 030000ca
	bge      .loc_020FC7DC            ; 020FBE80 550200aa
	cmp      r0, #0x258               ; 020FBE84 960f50e3
	streq    r1, [sb, #0xfc]          ; 020FBE88 fc108905
	b        Sub_020FC8A0             ; 020FBE8C 830200ea
.loc_020FBE90:
	cmp      r0, #0x26c               ; 020FBE90 9b0f50e3
	beq      .loc_020FC818            ; 020FBE94 5f02000a
	b        Sub_020FC8A0             ; 020FBE98 800200ea
.loc_020FBE9C:
	ldr      r7, [pc, #0xa1c]         ; 020FBE9C 1c7a9fe5
	cmp      r0, r7                   ; 020FBEA0 070050e1
	bgt      .loc_020FBF18            ; 020FBEA4 1b0000ca
	cmp      r0, r7                   ; 020FBEA8 070050e1
	mov      fp, #0xa                 ; 020FBEAC 0ab0a0e3
	bge      .loc_020FC190            ; 020FBEB0 b60000aa
	cmp      r0, #0x7d0               ; 020FBEB4 7d0e50e3
	bgt      .loc_020FBEE8            ; 020FBEB8 0a0000ca
	bge      .loc_020FC088            ; 020FBEBC 710000aa
	cmp      r0, #0x4b0               ; 020FBEC0 4b0e50e3
	bgt      .loc_020FBED8            ; 020FBEC4 030000ca
	bge      .loc_020FC834            ; 020FBEC8 590200aa
	cmp      r0, #0x3e8               ; 020FBECC fa0f50e3
	beq      .loc_020FC830            ; 020FBED0 5602000a
	b        Sub_020FC8A0             ; 020FBED4 710200ea
.loc_020FBED8:
	sub      r1, r7, #0x320           ; 020FBED8 321e47e2
	cmp      r0, r1                   ; 020FBEDC 010050e1
	beq      .loc_020FC84C            ; 020FBEE0 5902000a
	b        Sub_020FC8A0             ; 020FBEE4 6d0200ea
.loc_020FBEE8:
	sub      r1, r7, #0xb4            ; 020FBEE8 b41047e2
	cmp      r0, r1                   ; 020FBEEC 010050e1
	bgt      .loc_020FBF08            ; 020FBEF0 040000ca
	bge      .loc_020FC130            ; 020FBEF4 8d0000aa
	sub      r1, r7, #0xbe            ; 020FBEF8 be1047e2
	cmp      r0, r1                   ; 020FBEFC 010050e1
	beq      .loc_020FC0DC            ; 020FBF00 7500000a
	b        Sub_020FC8A0             ; 020FBF04 650200ea
.loc_020FBF08:
	sub      r1, r7, #0xaa            ; 020FBF08 aa1047e2
	cmp      r0, r1                   ; 020FBF0C 010050e1
	beq      .loc_020FC174            ; 020FBF10 9700000a
	b        Sub_020FC8A0             ; 020FBF14 610200ea
.loc_020FBF18:
	cmp      r0, #0x8c0               ; 020FBF18 230d50e3
	bgt      .loc_020FBF54            ; 020FBF1C 0c0000ca
	bge      .loc_020FC3E8            ; 020FBF20 300100aa
	add      r1, r7, #0x14            ; 020FBF24 141087e2
	cmp      r0, r1                   ; 020FBF28 010050e1
	bgt      .loc_020FBF44            ; 020FBF2C 040000ca
	bge      .loc_020FC294            ; 020FBF30 d70000aa
	add      r1, r7, #0xa             ; 020FBF34 0a1087e2
	cmp      r0, r1                   ; 020FBF38 010050e1
	beq      .loc_020FC230            ; 020FBF3C bb00000a
	b        Sub_020FC8A0             ; 020FBF40 560200ea
.loc_020FBF44:
	add      r1, r7, #0x1e            ; 020FBF44 1e1087e2
	cmp      r0, r1                   ; 020FBF48 010050e1
	beq      .loc_020FC2F4            ; 020FBF4C e800000a
	b        Sub_020FC8A0             ; 020FBF50 520200ea
.loc_020FBF54:
	add      r1, r7, #0xd2            ; 020FBF54 d21087e2
	cmp      r0, r1                   ; 020FBF58 010050e1
	bgt      .loc_020FBF70            ; 020FBF5C 030000ca
	bge      .loc_020FC860            ; 020FBF60 3e0200aa
	cmp      r0, #0x960               ; 020FBF64 960e50e3
	beq      .loc_020FC84C            ; 020FBF68 3702000a
	b        Sub_020FC8A0             ; 020FBF6C 4b0200ea
.loc_020FBF70:
	add      r1, r7, #0xdc            ; 020FBF70 dc1087e2
	cmp      r0, r1                   ; 020FBF74 010050e1
	bgt      .loc_020FBF84            ; 020FBF78 010000ca
	beq      .loc_020FC874            ; 020FBF7C 3c02000a
	b        Sub_020FC8A0             ; 020FBF80 460200ea
.loc_020FBF84:
	cmp      r0, r4                   ; 020FBF84 040050e1
	bgt      Sub_020FC8A0             ; 020FBF88 440200ca
	sub      r1, r4, #1               ; 020FBF8C 011044e2
	cmp      r0, r1                   ; 020FBF90 010050e1
	blt      Sub_020FC8A0             ; 020FBF94 410200ba
	beq      Sub_020FC8A0             ; 020FBF98 4002000a
	cmp      r0, r4                   ; 020FBF9C 040050e1
	beq      .loc_020FC898            ; 020FBFA0 3c02000a
	b        Sub_020FC8A0             ; 020FBFA4 3d0200ea
.loc_020FBFA8:
	bl       Sub_020FD628             ; 020FBFA8 9e0500eb
	str      r4, [sb, #0xfc]          ; 020FBFAC fc4089e5
	b        Sub_020FC8A0             ; 020FBFB0 3a0200ea
.loc_020FBFB4:
	bl       Sub_020FD644             ; 020FBFB4 a20500eb
	cmp      r0, #0                   ; 020FBFB8 000050e3
	bne      .loc_020FBFC8            ; 020FBFBC 0100001a
	ldr      r1, [pc, #0x8fc]         ; 020FBFC0 fc189fe5
	b        .loc_020FBFD4            ; 020FBFC4 020000ea
.loc_020FBFC8:
	cmp      r0, #1                   ; 020FBFC8 010050e3
	bne      .loc_020FBFE0            ; 020FBFCC 0300001a
	mov      r1, #0x14                ; 020FBFD0 1410a0e3
.loc_020FBFD4:
	mov      r0, sl                   ; 020FBFD4 0a00a0e1
	str      r1, [sb, #0xfc]          ; 020FBFD8 fc1089e5
	bl       Sub_020BA8D8             ; 020FBFDC 3dfafeeb
.loc_020FBFE0:
	bl       Thunk_020F9A74           ; 020FBFE0 a3f6ffeb
	cmp      r0, #1                   ; 020FBFE4 010050e3
	bne      Sub_020FC8A0             ; 020FBFE8 2c02001a
	ldr      r0, [sb, #0xf8]          ; 020FBFEC f80099e5
	tst      r0, #4                   ; 020FBFF0 040010e3
	bne      Sub_020FC8A0             ; 020FBFF4 2902001a
	add      r0, sp, #0x18            ; 020FBFF8 18008de2
	str      fp, [sp, #0x18]          ; 020FBFFC 18b08de5
	str      fp, [sp, #0x1c]          ; 020FC000 1cb08de5
	str      r4, [sp, #0x24]          ; 020FC004 24408de5
	ldm      r0, {r0, r1, r2, r3}     ; 020FC008 0f0090e8
	bl       Sub_020BA8A4             ; 020FC00C 24fafeeb
	bl       Sub_020BA86C             ; 020FC010 15fafeeb
	mov      r0, fp                   ; 020FC014 0b00a0e1
	mov      r1, fp                   ; 020FC018 0b10a0e1
	mov      r2, fp                   ; 020FC01C 0b20a0e1
	mov      r3, r4                   ; 020FC020 0430a0e1
	bl       ScreenEffectStart        ; 020FC024 f0f5fdeb
	mov      r3, r4                   ; 020FC028 0430a0e1
	mov      r0, #1                   ; 020FC02C 0100a0e3
	mov      r1, fp                   ; 020FC030 0b10a0e1
	mov      r2, fp                   ; 020FC034 0b20a0e1
	bl       ScreenEffectStart        ; 020FC038 ebf5fdeb
	ldr      r0, [sb, #0xf8]          ; 020FC03C f80099e5
	orr      r0, r0, #4               ; 020FC040 040080e3
	b        .loc_020FC890            ; 020FC044 110200ea
.loc_020FC048:
	bl       Sub_020FCC80             ; 020FC048 0c0300eb
	mov      r0, #0xc8                ; 020FC04C c800a0e3
.loc_020FC050:
	str      r0, [sb, #0xfc]          ; 020FC050 fc0089e5
	b        Sub_020FC8A0             ; 020FC054 110200ea
.loc_020FC058:
	mov      r0, sl                   ; 020FC058 0a00a0e1
	bl       ScreenEffectIsIdle       ; 020FC05C 2ff6fdeb
	cmp      r0, #1                   ; 020FC060 010050e3
	bne      Sub_020FC8A0             ; 020FC064 0d02001a
	ldr      r0, [pc, #0x858]         ; 020FC068 58089fe5
	mov      r4, #0x7d0               ; 020FC06C 7d4ea0e3
	mov      r3, sl                   ; 020FC070 0a30a0e1
	mov      r1, fp                   ; 020FC074 0b10a0e1
	mov      r2, #0xc2                ; 020FC078 c220a0e3
.loc_020FC07C:
	str      r4, [sb, #0xfc]          ; 020FC07C fc4089e5
	bl       Sub_020B8A78             ; 020FC080 7cf2feeb
	b        Sub_020FC8A0             ; 020FC084 050200ea
.loc_020FC088:
	ldr      r0, [pc, #0x838]         ; 020FC088 38089fe5
	bl       Sub_020B8A98             ; 020FC08C 81f2feeb
	ldrsh    r0, [sb, #0xde]          ; 020FC090 fe0dd9e1
	cmp      r0, #0x10                ; 020FC094 100050e3
	bne      Sub_020FC8A0             ; 020FC098 0002001a
	mov      r4, #0                   ; 020FC09C 0040a0e3


Sub_020FC0A0::
; General logic (not yet identified)
; arm at 0x020FC0A0, 0x54 bytes
; calls: ObjFlagsClear, Sub_020FC0A0, Sub_020B8A98
; called from 1 known site(s)
	.arm
	add      r0, sb, r4, lsl #2       ; 020FC0A0 040189e0
	ldr      r0, [r0, #0x10]          ; 020FC0A4 100090e5
	mov      r1, r8                   ; 020FC0A8 0810a0e1
	bl       ObjFlagsClear            ; 020FC0AC fe23feeb
	add      r0, sb, r4, lsl #2       ; 020FC0B0 040189e0
	ldr      r0, [r0, #0x10]          ; 020FC0B4 100090e5
	mov      r1, sl                   ; 020FC0B8 0a10a0e1
	bl       ObjFlagsClear            ; 020FC0BC fa23feeb
	add      r0, r4, #1               ; 020FC0C0 010084e2
	lsl      r0, r0, #0x10            ; 020FC0C4 0008a0e1
	asr      r4, r0, #0x10            ; 020FC0C8 4048a0e1
	cmp      r4, #4                   ; 020FC0CC 040054e3
	blt      Sub_020FC0A0             ; 020FC0D0 f2ffffba
	ldr      r0, [pc, #0x7f0]         ; 020FC0D4 f0079fe5
	b        .loc_020FC050            ; 020FC0D8 dcffffea
.loc_020FC0DC:
	ldr      r0, [pc, #0x7e4]         ; 020FC0DC e4079fe5
	bl       Sub_020B8A98             ; 020FC0E0 6cf2feeb
	ldrsh    r0, [sb, #0xde]          ; 020FC0E4 fe0dd9e1
	cmp      r0, #0x78                ; 020FC0E8 780050e3
	bne      Sub_020FC8A0             ; 020FC0EC eb01001a
	mov      r4, #0                   ; 020FC0F0 0040a0e3


Sub_020FC0F4::
; General logic (not yet identified)
; arm at 0x020FC0F4, 0xE8 bytes
; calls: ObjFlagsClear, Sub_020FC0F4, Sub_020B8A98, ScreenEffectStart, ScreenEffectIsIdle, Sub_020FD058, Sub_020B89C0, Sub_0207FB50
; called from 1 known site(s)
	.arm
	add      r0, sb, r4, lsl #2       ; 020FC0F4 040189e0
	ldr      r0, [r0, #0x20]          ; 020FC0F8 200090e5
	mov      r1, r8                   ; 020FC0FC 0810a0e1
	bl       ObjFlagsClear            ; 020FC100 e923feeb
	add      r0, sb, r4, lsl #2       ; 020FC104 040189e0
	ldr      r0, [r0, #0x20]          ; 020FC108 200090e5
	mov      r1, sl                   ; 020FC10C 0a10a0e1
	bl       ObjFlagsClear            ; 020FC110 e523feeb
	add      r0, r4, #1               ; 020FC114 010084e2
	lsl      r0, r0, #0x10            ; 020FC118 0008a0e1
	asr      r4, r0, #0x10            ; 020FC11C 4048a0e1
	cmp      r4, #3                   ; 020FC120 030054e3
	blt      Sub_020FC0F4             ; 020FC124 f2ffffba
	ldr      r0, [pc, #0x7a0]         ; 020FC128 a0079fe5
	b        .loc_020FC050            ; 020FC12C c7ffffea
.loc_020FC130:
	ldr      r0, [pc, #0x790]         ; 020FC130 90079fe5
	bl       Sub_020B8A98             ; 020FC134 57f2feeb
	ldrsh    r0, [sb, #0xde]          ; 020FC138 fe0dd9e1
	cmp      r0, #0xc2                ; 020FC13C c20050e3
	bne      Sub_020FC8A0             ; 020FC140 d601001a
	mov      r1, sl                   ; 020FC144 0a10a0e1
	mov      r2, sl                   ; 020FC148 0a20a0e1
	mov      r3, fp                   ; 020FC14C 0b30a0e1
	mov      r0, #0                   ; 020FC150 0000a0e3
	bl       ScreenEffectStart        ; 020FC154 a4f5fdeb
	mov      r0, sl                   ; 020FC158 0a00a0e1
	mov      r1, sl                   ; 020FC15C 0a10a0e1
	mov      r2, sl                   ; 020FC160 0a20a0e1
	mov      r3, fp                   ; 020FC164 0b30a0e1
	bl       ScreenEffectStart        ; 020FC168 9ff5fdeb
	sub      r0, r7, #0xaa            ; 020FC16C aa0047e2
	b        .loc_020FC050            ; 020FC170 b6ffffea
.loc_020FC174:
	mov      r0, sl                   ; 020FC174 0a00a0e1
	bl       ScreenEffectIsIdle       ; 020FC178 e8f5fdeb
	cmp      r0, #1                   ; 020FC17C 010050e3
	bne      Sub_020FC8A0             ; 020FC180 c601001a
	bl       Sub_020FD058             ; 020FC184 b30300eb
	str      r7, [sb, #0xfc]          ; 020FC188 fc7089e5
	b        Sub_020FC8A0             ; 020FC18C c30100ea
.loc_020FC190:
	ldr      r0, [pc, #0x73c]         ; 020FC190 3c079fe5
	bl       Sub_020B89C0             ; 020FC194 09f2feeb
	mov      r5, #0                   ; 020FC198 0050a0e3
	mov      r4, r0                   ; 020FC19C 0040a0e1
	ldrsh    r3, [sb, #0x92]          ; 020FC1A0 f239d9e1
	mov      r0, sl                   ; 020FC1A4 0a00a0e1
	mov      r1, sl                   ; 020FC1A8 0a10a0e1
	mov      r2, r5                   ; 020FC1AC 0520a0e1
	bl       Sub_0207FB50             ; 020FC1B0 660efeeb
	ldrsh    r3, [sb, #0x92]          ; 020FC1B4 f239d9e1
	mov      r0, sl                   ; 020FC1B8 0a00a0e1
	mov      r2, r5                   ; 020FC1BC 0520a0e1
	mov      r1, r8                   ; 020FC1C0 0810a0e1
	bl       Sub_0207FB50             ; 020FC1C4 610efeeb
	cmp      r4, #1                   ; 020FC1C8 010054e3
	bne      Sub_020FC8A0             ; 020FC1CC b301001a
	ldr      r6, [pc, #0x6d4]         ; 020FC1D0 d4669fe5
	mov      r4, r8                   ; 020FC1D4 0840a0e1
	mov      r7, sl                   ; 020FC1D8 0a70a0e1


Sub_020FC1DC::
; General logic (not yet identified)
; arm at 0x020FC1DC, 0x68 bytes
; calls: ObjFlagsClear, Sub_020FC1DC, Sub_020B8A78, Sub_020B8A98
; called from 1 known site(s)
	.arm
	add      r0, sb, r5, lsl #2       ; 020FC1DC 050189e0
	ldr      r0, [r0, #0x2c]          ; 020FC1E0 2c0090e5
	mov      r1, r4                   ; 020FC1E4 0410a0e1
	bl       ObjFlagsClear            ; 020FC1E8 af23feeb
	add      r0, sb, r5, lsl #2       ; 020FC1EC 050189e0
	ldr      r0, [r0, #0x2c]          ; 020FC1F0 2c0090e5
	mov      r1, r7                   ; 020FC1F4 0710a0e1
	bl       ObjFlagsClear            ; 020FC1F8 ab23feeb
	add      r0, r5, #1               ; 020FC1FC 010085e2
	lsl      r0, r0, #0x10            ; 020FC200 0008a0e1
	asr      r5, r0, #0x10            ; 020FC204 4058a0e1
	cmp      r5, #4                   ; 020FC208 040055e3
	blt      Sub_020FC1DC             ; 020FC20C f2ffffba
	mov      r2, #0                   ; 020FC210 0020a0e3
	ldr      r0, [pc, #0x6ac]         ; 020FC214 ac069fe5
	sub      r3, r2, #1               ; 020FC218 013042e2
	mov      r1, #0x64                ; 020FC21C 6410a0e3
	bl       Sub_020B8A78             ; 020FC220 14f2feeb
	ldr      r0, [pc, #0x6ac]         ; 020FC224 ac069fe5
	str      r0, [r6, #0xfc]          ; 020FC228 fc0086e5
	b        Sub_020FC8A0             ; 020FC22C 9b0100ea
.loc_020FC230:
	ldr      r0, [pc, #0x690]         ; 020FC230 90069fe5
	bl       Sub_020B8A98             ; 020FC234 17f2feeb
	cmp      r0, #1                   ; 020FC238 010050e3
	bne      Sub_020FC8A0             ; 020FC23C 9701001a
	mov      r4, fp                   ; 020FC240 0b40a0e1


Sub_020FC244::
; General logic (not yet identified)
; arm at 0x020FC244, 0x64 bytes
; calls: ObjFlagsClear, Sub_020FC244, Sub_020B8A78, Sub_020B8A98
; called from 1 known site(s)
	.arm
	add      r0, sb, r4, lsl #2       ; 020FC244 040189e0
	ldr      r0, [r0, #0x3c]          ; 020FC248 3c0090e5
	mov      r1, r8                   ; 020FC24C 0810a0e1
	bl       ObjFlagsClear            ; 020FC250 9523feeb
	add      r0, sb, r4, lsl #2       ; 020FC254 040189e0
	ldr      r0, [r0, #0x3c]          ; 020FC258 3c0090e5
	mov      r1, sl                   ; 020FC25C 0a10a0e1
	bl       ObjFlagsClear            ; 020FC260 9123feeb
	add      r0, r4, #1               ; 020FC264 010084e2
	lsl      r0, r0, #0x10            ; 020FC268 0008a0e1
	asr      r4, r0, #0x10            ; 020FC26C 4048a0e1
	cmp      r4, #3                   ; 020FC270 030054e3
	blt      Sub_020FC244             ; 020FC274 f2ffffba
	mov      r2, #0                   ; 020FC278 0020a0e3
	ldr      r0, [pc, #0x644]         ; 020FC27C 44069fe5
	sub      r3, r2, #1               ; 020FC280 013042e2
	mov      r1, #0x96                ; 020FC284 9610a0e3
	bl       Sub_020B8A78             ; 020FC288 faf1feeb
	ldr      r0, [pc, #0x648]         ; 020FC28C 48069fe5
	b        .loc_020FC050            ; 020FC290 6effffea
.loc_020FC294:
	ldr      r0, [pc, #0x62c]         ; 020FC294 2c069fe5
	bl       Sub_020B8A98             ; 020FC298 fef1feeb
	cmp      r0, #1                   ; 020FC29C 010050e3
	bne      Sub_020FC8A0             ; 020FC2A0 7e01001a
	mov      r4, fp                   ; 020FC2A4 0b40a0e1


Sub_020FC2A8::
; Contains a loop
; arm at 0x020FC2A8, 0x26C bytes
; calls: ObjFlagsClear, Sub_020FC2A8, Sub_020B8A98, Sub_0208C1D4, Sub_020850D8, Sub_020F60A0, Sub_020B7F50, Sub_020892D0 ...
; called from 1 known site(s)
	.arm
	add      r0, sb, r4, lsl #2       ; 020FC2A8 040189e0
	ldr      r0, [r0, #0x48]          ; 020FC2AC 480090e5
	mov      r1, r8                   ; 020FC2B0 0810a0e1
	bl       ObjFlagsClear            ; 020FC2B4 7c23feeb
	add      r0, sb, r4, lsl #2       ; 020FC2B8 040189e0
	ldr      r0, [r0, #0x48]          ; 020FC2BC 480090e5
	mov      r1, sl                   ; 020FC2C0 0a10a0e1
	bl       ObjFlagsClear            ; 020FC2C4 7823feeb
	add      r0, r4, #1               ; 020FC2C8 010084e2
	lsl      r0, r0, #0x10            ; 020FC2CC 0008a0e1
	asr      r4, r0, #0x10            ; 020FC2D0 4048a0e1
	cmp      r4, #2                   ; 020FC2D4 020054e3
	blt      Sub_020FC2A8             ; 020FC2D8 f2ffffba
	mov      r2, #0                   ; 020FC2DC 0020a0e3
	ldr      r4, [pc, #0x5f8]         ; 020FC2E0 f8459fe5
	ldr      r0, [pc, #0x5dc]         ; 020FC2E4 dc059fe5
	sub      r3, r2, #1               ; 020FC2E8 013042e2
	mov      r1, #0x28                ; 020FC2EC 2810a0e3
	b        .loc_020FC07C            ; 020FC2F0 61ffffea
.loc_020FC2F4:
	ldr      r0, [pc, #0x5cc]         ; 020FC2F4 cc059fe5
	bl       Sub_020B8A98             ; 020FC2F8 e6f1feeb
	cmp      r0, #1                   ; 020FC2FC 010050e3
	bne      .loc_020FC324            ; 020FC300 0700001a
	ldr      r0, [sb, #0xf8]          ; 020FC304 f80099e5
	tst      r0, #8                   ; 020FC308 080010e3
	bne      .loc_020FC324            ; 020FC30C 0400001a
	mov      r0, #6                   ; 020FC310 0600a0e3
	bl       Sub_0208C1D4             ; 020FC314 ae3ffeeb
	ldr      r0, [sb, #0xf8]          ; 020FC318 f80099e5
	orr      r0, r0, #8               ; 020FC31C 080080e3
	str      r0, [sb, #0xf8]          ; 020FC320 f80089e5
.loc_020FC324:
	ldr      r0, [sb, #0x48]          ; 020FC324 480099e5
	bl       Sub_020850D8             ; 020FC328 6a23feeb
	tst      r0, #0x40                ; 020FC32C 400010e3
	beq      Sub_020FC8A0             ; 020FC330 5a01000a
	mov      r0, #0xd2                ; 020FC334 d200a0e3
	str      r0, [sb, #0xfc]          ; 020FC338 fc0089e5
	ldr      r0, [sb, #0xc]           ; 020FC33C 0c0099e5
	mov      r1, #2                   ; 020FC340 0210a0e3
	bl       ObjFlagsClear            ; 020FC344 5823feeb
	mov      r0, fp                   ; 020FC348 0b00a0e1
	bl       Sub_020F60A0             ; 020FC34C 53e7ffeb
	mov      r3, #0x15                ; 020FC350 1530a0e3
	sub      r4, r3, #0x16            ; 020FC354 164043e2
	str      fp, [sp]                 ; 020FC358 00b08de5
	str      r3, [sp, #4]             ; 020FC35C 04308de5
	mov      r1, r4                   ; 020FC360 0410a0e1
	mov      r2, r4                   ; 020FC364 0420a0e1
	mov      r3, r4                   ; 020FC368 0430a0e1
	bl       Sub_020B7F50             ; 020FC36C f7eefeeb
	ldr      r0, [sb, #0x60]          ; 020FC370 600099e5
	bl       Sub_020892D0             ; 020FC374 d533feeb
	mov      r0, #0xe                 ; 020FC378 0e00a0e3
	bl       Sub_020F607C             ; 020FC37C 3ee7ffeb
	mov      r1, r0                   ; 020FC380 0010a0e1
	ldr      r0, [sb, #0xf0]          ; 020FC384 f00099e5
	bl       MsgGetString             ; 020FC388 37a5feeb
	ldr      r5, [sb, #0x60]          ; 020FC38C 605099e5
	mov      r1, fp                   ; 020FC390 0b10a0e1
	str      r4, [sp]                 ; 020FC394 00408de5
	mov      r4, #0x30                ; 020FC398 3040a0e3
	str      r0, [sp, #4]             ; 020FC39C 04008de5
	mov      r0, r5                   ; 020FC3A0 0500a0e1
	mov      r2, r4                   ; 020FC3A4 0420a0e1
	mov      r3, fp                   ; 020FC3A8 0b30a0e1
	bl       Sub_0208927C             ; 020FC3AC b233feeb
	mov      r0, r5                   ; 020FC3B0 0500a0e1
	bl       Sub_020892A4             ; 020FC3B4 ba33feeb
	sub      r4, r4, #0x60            ; 020FC3B8 604044e2
	mov      r0, fp                   ; 020FC3BC 0b00a0e1
	mov      r1, fp                   ; 020FC3C0 0b10a0e1
	mov      r2, fp                   ; 020FC3C4 0b20a0e1
	mov      r3, r4                   ; 020FC3C8 0430a0e1
	bl       Sub_0207FB50             ; 020FC3CC df0dfeeb
	mov      r3, r4                   ; 020FC3D0 0430a0e1
.loc_020FC3D4:
	mov      r0, fp                   ; 020FC3D4 0b00a0e1
	mov      r2, fp                   ; 020FC3D8 0b20a0e1
	mov      r1, #1                   ; 020FC3DC 0110a0e3
	bl       Sub_0207FB50             ; 020FC3E0 da0dfeeb
	b        Sub_020FC8A0             ; 020FC3E4 2d0100ea
.loc_020FC3E8:
	ldr      r0, [pc, #0x4f4]         ; 020FC3E8 f4049fe5
	bl       Sub_020B8A98             ; 020FC3EC a9f1feeb
	cmp      r0, #1                   ; 020FC3F0 010050e3
	moveq    r0, #0xd2                ; 020FC3F4 d200a003
	b        .loc_020FC86C            ; 020FC3F8 1b0100ea
.loc_020FC3FC:
	ldr      r0, [pc, #0x4e4]         ; 020FC3FC e4049fe5
	bl       Sub_020B89C0             ; 020FC400 6ef1feeb
	cmp      r0, #1                   ; 020FC404 010050e3
	bne      .loc_020FC420            ; 020FC408 0400001a
	mov      r0, #0xdc                ; 020FC40C dc00a0e3
	str      r0, [sb, #0xfc]          ; 020FC410 fc0089e5
	ldr      r0, [sb, #0x50]          ; 020FC414 500099e5
	mov      r1, r8                   ; 020FC418 0810a0e1
	bl       ObjFlagsClear            ; 020FC41C 2223feeb
.loc_020FC420:
	ldrsh    r3, [sb, #0x7e]          ; 020FC420 fe37d9e1
	mov      r0, fp                   ; 020FC424 0b00a0e1
	mov      r1, fp                   ; 020FC428 0b10a0e1
	mov      r2, fp                   ; 020FC42C 0b20a0e1
	bl       Sub_0207FB50             ; 020FC430 c60dfeeb
	ldrsh    r3, [sb, #0x7e]          ; 020FC434 fe37d9e1
	b        .loc_020FC3D4            ; 020FC438 e5ffffea
.loc_020FC43C:
	bl       Sub_020FD1CC             ; 020FC43C 620300eb
	cmp      r0, #1                   ; 020FC440 010050e3
	bne      .loc_020FC564            ; 020FC444 4600001a
	mov      r4, #0xe6                ; 020FC448 e640a0e3
	str      r4, [sb, #0xfc]          ; 020FC44C fc4089e5
	ldr      r0, [sb, #0x60]          ; 020FC450 600099e5
	bl       Sub_020892D0             ; 020FC454 9d33feeb
	ldr      r5, [sb, #0x60]          ; 020FC458 605099e5
	sub      r4, r4, #0xe7            ; 020FC45C e74044e2
	mov      r7, fp                   ; 020FC460 0b70a0e1
	; ptr 0x0215B1EC
	ldr      r1, [pc, #0x480]         ; 020FC464 80149fe5
	str      r4, [sp]                 ; 020FC468 00408de5
	str      r1, [sp, #4]             ; 020FC46C 04108de5
	mov      r0, r5                   ; 020FC470 0500a0e1
	mov      r1, r7                   ; 020FC474 0710a0e1
	mov      r2, #0x30                ; 020FC478 3020a0e3
	mov      r3, r7                   ; 020FC47C 0730a0e1
	bl       Sub_0208927C             ; 020FC480 7d33feeb
	mov      r0, r5                   ; 020FC484 0500a0e1
	bl       Sub_020892A4             ; 020FC488 8533feeb
	mov      r0, #0x20                ; 020FC48C 2000a0e3
	str      r0, [sp]                 ; 020FC490 00008de5
	stmib    sp, {r0, r7}             ; 020FC494 81008de9
	mov      r0, r7                   ; 020FC498 0700a0e1
	mov      r1, sl                   ; 020FC49C 0a10a0e1
	mov      r2, r7                   ; 020FC4A0 0720a0e1
	mov      r3, r7                   ; 020FC4A4 0730a0e1
	bl       GfxDrawClipped           ; 020FC4A8 1104feeb
	mov      r0, r7                   ; 020FC4AC 0700a0e1
	mov      r1, r7                   ; 020FC4B0 0710a0e1
	mov      r2, r7                   ; 020FC4B4 0720a0e1
	mov      r3, r7                   ; 020FC4B8 0730a0e1
	bl       Sub_0207FB50             ; 020FC4BC a30dfeeb
	mov      r0, r7                   ; 020FC4C0 0700a0e1
	mov      r1, sl                   ; 020FC4C4 0a10a0e1
	mov      r2, r7                   ; 020FC4C8 0720a0e1
	mov      r3, r7                   ; 020FC4CC 0730a0e1
	bl       Sub_0207FB50             ; 020FC4D0 9e0dfeeb
	mov      r0, #6                   ; 020FC4D4 0600a0e3
	bl       Sub_020F6058             ; 020FC4D8 dee6ffeb
	mov      r1, r4                   ; 020FC4DC 0410a0e1
	mov      r2, r4                   ; 020FC4E0 0420a0e1
	mov      r3, r4                   ; 020FC4E4 0430a0e1
	bl       Sub_020B7EE0             ; 020FC4E8 7ceefeeb
	mov      r0, r7                   ; 020FC4EC 0700a0e1
	mov      r1, #8                   ; 020FC4F0 0810a0e3
	mov      r2, r7                   ; 020FC4F4 0720a0e1
	bl       Sub_020B8D2C             ; 020FC4F8 0bf2feeb
	mov      r2, sl                   ; 020FC4FC 0a20a0e1
	mov      r0, r7                   ; 020FC500 0700a0e1
	mov      r1, r7                   ; 020FC504 0710a0e1
	mov      r3, r6                   ; 020FC508 0630a0e1
	str      r8, [sp]                 ; 020FC50C 00808de5
	bl       Sub_0207FC98             ; 020FC510 e00dfeeb


Sub_020FC514::
; General logic (not yet identified)
; arm at 0x020FC514, 0x28 bytes
; calls: Sub_02085028, Sub_020FC514
; called from 1 known site(s)
	.arm
	add      r0, sb, r7, lsl #2       ; 020FC514 070189e0
	ldr      r0, [r0, #0x2c]          ; 020FC518 2c0090e5
	mov      r1, r6                   ; 020FC51C 0610a0e1
	bl       Sub_02085028             ; 020FC520 c022feeb
	add      r0, r7, #1               ; 020FC524 010087e2
	lsl      r0, r0, #0x10            ; 020FC528 0008a0e1
	asr      r7, r0, #0x10            ; 020FC52C 4078a0e1
	cmp      r7, #4                   ; 020FC530 040057e3
	blt      Sub_020FC514             ; 020FC534 f6ffffba
	mov      r4, #0                   ; 020FC538 0040a0e3


Sub_020FC53C::
; General logic (not yet identified)
; arm at 0x020FC53C, 0x54 bytes
; calls: Sub_02085028, Sub_020FC53C, Sub_020FD6E0, Sub_020B8A98, Sub_020B89C0
; called from 1 known site(s)
	.arm
	add      r0, sb, r4, lsl #2       ; 020FC53C 040189e0
	ldr      r0, [r0, #0x3c]          ; 020FC540 3c0090e5
	mov      r1, r6                   ; 020FC544 0610a0e1
	bl       Sub_02085028             ; 020FC548 b622feeb
	add      r0, r4, #1               ; 020FC54C 010084e2
	lsl      r0, r0, #0x10            ; 020FC550 0008a0e1
	asr      r4, r0, #0x10            ; 020FC554 4048a0e1
	cmp      r4, #3                   ; 020FC558 030054e3
	blt      Sub_020FC53C             ; 020FC55C f6ffffba
	b        Sub_020FC8A0             ; 020FC560 ce0000ea
.loc_020FC564:
	bl       Sub_020FD6E0             ; 020FC564 5d0400eb
	b        Sub_020FC8A0             ; 020FC568 cc0000ea
.loc_020FC56C:
	ldr      r0, [pc, #0x37c]         ; 020FC56C 7c039fe5
	bl       Sub_020B8A98             ; 020FC570 48f1feeb
	ldr      r0, [pc, #0x36c]         ; 020FC574 6c039fe5
	bl       Sub_020B89C0             ; 020FC578 10f1feeb
	cmp      r0, #1                   ; 020FC57C 010050e3
	bne      .loc_020FC648            ; 020FC580 3000001a
	mov      r4, fp                   ; 020FC584 0b40a0e1
	mov      r6, fp                   ; 020FC588 0b60a0e1
	mvn      r7, #0                   ; 020FC58C 0070e0e3


Sub_020FC590::
; General logic (not yet identified)
; arm at 0x020FC590, 0x50 bytes
; calls: Sub_020F60A0, Sub_020B7F50, Sub_020FC590
; called from 1 known site(s)
	.arm
	mov      r0, r6                   ; 020FC590 0600a0e1
	bl       Sub_020F60A0             ; 020FC594 c1e6ffeb
	lsl      r1, r4, #1               ; 020FC598 8410a0e1
	add      r1, r1, #0xf             ; 020FC59C 0f1081e2
	lsl      r5, r1, #0x10            ; 020FC5A0 0158a0e1
	mov      r1, r7                   ; 020FC5A4 0710a0e1
	mov      r2, r7                   ; 020FC5A8 0720a0e1
	mov      r3, r7                   ; 020FC5AC 0730a0e1
	str      r6, [sp]                 ; 020FC5B0 00608de5
	asr      r5, r5, #0x10            ; 020FC5B4 4558a0e1
	str      r5, [sp, #4]             ; 020FC5B8 04508de5
	bl       Sub_020B7F50             ; 020FC5BC 63eefeeb
	add      r0, r4, #1               ; 020FC5C0 010084e2
	lsl      r0, r0, #0x10            ; 020FC5C4 0008a0e1
	asr      r4, r0, #0x10            ; 020FC5C8 4048a0e1
	cmp      r4, #4                   ; 020FC5CC 040054e3
	blt      Sub_020FC590             ; 020FC5D0 eeffffba
	ldr      r8, [pc, #0x2d0]         ; 020FC5D4 d0829fe5
	mvn      r5, #0                   ; 020FC5D8 0050e0e3
	mov      r4, #0                   ; 020FC5DC 0040a0e3


Sub_020FC5E0::
; General logic (not yet identified)
; arm at 0x020FC5E0, 0xD8 bytes
; calls: Sub_020F607C, MsgGetString, Sub_0208927C, Sub_020892A4, Sub_020FC5E0, ObjFlagsClear, Sub_020B8D2C, Sub_020FD27C ...
; called from 1 known site(s)
	.arm
	lsl      r0, r6, #1               ; 020FC5E0 8600a0e1
	ldr      r7, [pc, #0x2c0]         ; 020FC5E4 c0729fe5
	bl       Sub_020F607C             ; 020FC5E8 a3e6ffeb
	mov      r1, r0                   ; 020FC5EC 0010a0e1
	ldr      r0, [r8, #0xf0]          ; 020FC5F0 f00098e5
	bl       MsgGetString             ; 020FC5F4 9ca4feeb
	ldr      sl, [r8, #0x60]          ; 020FC5F8 60a098e5
	mov      r1, r4                   ; 020FC5FC 0410a0e1
	str      r5, [sp]                 ; 020FC600 00508de5
	str      r0, [sp, #4]             ; 020FC604 04008de5
	mov      r0, sl                   ; 020FC608 0a00a0e1
	lsl      r2, r6, #4               ; 020FC60C 0622a0e1
	mov      r3, r4                   ; 020FC610 0430a0e1
	bl       Sub_0208927C             ; 020FC614 1833feeb
	mov      r0, sl                   ; 020FC618 0a00a0e1
	bl       Sub_020892A4             ; 020FC61C 2033feeb
	add      r0, r6, #1               ; 020FC620 010086e2
	lsl      r0, r0, #0x10            ; 020FC624 0008a0e1
	asr      r6, r0, #0x10            ; 020FC628 4068a0e1
	cmp      r6, #4                   ; 020FC62C 040056e3
	blt      Sub_020FC5E0             ; 020FC630 eaffffba
	ldr      r0, [r7, #4]             ; 020FC634 040097e5
	mov      r1, #2                   ; 020FC638 0210a0e3
	bl       ObjFlagsClear            ; 020FC63C 9a22feeb
	mov      r0, #0xfa                ; 020FC640 fa00a0e3
	str      r0, [r7, #0xfc]          ; 020FC644 fc0087e5
.loc_020FC648:
	ldrsh    r0, [sb, #0xd2]          ; 020FC648 f20dd9e1
	mov      r1, #8                   ; 020FC64C 0810a0e3
	cmp      r0, #0xa                 ; 020FC650 0a0050e3
	movge    r0, #0xa                 ; 020FC654 0a00a0a3
	cmp      r0, #0                   ; 020FC658 000050e3
	movle    r0, #0                   ; 020FC65C 0000a0d3
	add      r0, r0, r0, lsl #2       ; 020FC660 000180e0
	rsb      r0, r0, #0x32            ; 020FC664 320060e2
	lsl      r0, r0, #0x10            ; 020FC668 0008a0e1
	asr      r2, r0, #0x10            ; 020FC66C 4028a0e1
	mov      r0, #0                   ; 020FC670 0000a0e3
.loc_020FC674:
	bl       Sub_020B8D2C             ; 020FC674 acf1feeb
	b        Sub_020FC8A0             ; 020FC678 880000ea
.loc_020FC67C:
	bl       Sub_020FD27C             ; 020FC67C fe0200eb
	b        Sub_020FC8A0             ; 020FC680 860000ea
.loc_020FC684:
	bl       Sub_020FD59C             ; 020FC684 c40300eb
	cmp      r0, #1                   ; 020FC688 010050e3
	streq    r4, [sb, #0xfc]          ; 020FC68C fc408905
	b        Sub_020FC8A0             ; 020FC690 820000ea
.loc_020FC694:
	mov      r0, sl                   ; 020FC694 0a00a0e1
	bl       ScreenEffectIsIdle       ; 020FC698 a0f4fdeb
	cmp      r0, #1                   ; 020FC69C 010050e3
	bne      Sub_020FC8A0             ; 020FC6A0 7e00001a
	add      r0, r4, #5               ; 020FC6A4 050084e2
	str      r0, [sb, #0xfc]          ; 020FC6A8 fc0089e5
	mov      r6, fp                   ; 020FC6AC 0b60a0e1
	mov      r5, #0x20                ; 020FC6B0 2050a0e3
	mov      r4, fp                   ; 020FC6B4 0b40a0e1


Sub_020FC6B8::
; General logic (not yet identified)
; arm at 0x020FC6B8, 0x6C bytes
; calls: GfxDrawClipped, Sub_020FC6B8
; called from 1 known site(s)
	.arm
	str      r5, [sp]                 ; 020FC6B8 00508de5
	str      r5, [sp, #4]             ; 020FC6BC 04508de5
	mov      r0, r4                   ; 020FC6C0 0400a0e1
	mov      r1, r6                   ; 020FC6C4 0610a0e1
	mov      r2, r4                   ; 020FC6C8 0420a0e1
	mov      r3, r4                   ; 020FC6CC 0430a0e1
	str      r4, [sp, #8]             ; 020FC6D0 08408de5
	bl       GfxDrawClipped           ; 020FC6D4 8603feeb
	str      r5, [sp]                 ; 020FC6D8 00508de5
	str      r5, [sp, #4]             ; 020FC6DC 04508de5
	mov      r0, sl                   ; 020FC6E0 0a00a0e1
	mov      r1, r6                   ; 020FC6E4 0610a0e1
	mov      r2, r4                   ; 020FC6E8 0420a0e1
	mov      r3, r4                   ; 020FC6EC 0430a0e1
	str      r4, [sp, #8]             ; 020FC6F0 08408de5
	bl       GfxDrawClipped           ; 020FC6F4 7e03feeb
	add      r0, r6, #1               ; 020FC6F8 010086e2
	lsl      r0, r0, #0x10            ; 020FC6FC 0008a0e1
	asr      r6, r0, #0x10            ; 020FC700 4068a0e1
	cmp      r6, #4                   ; 020FC704 040056e3
	blt      Sub_020FC6B8             ; 020FC708 eaffffba
	ldr      sl, [pc, #0x198]         ; 020FC70C 98a19fe5
	mov      r8, #3                   ; 020FC710 0380a0e3
	mov      r5, #2                   ; 020FC714 0250a0e3
	mov      r7, #1                   ; 020FC718 0170a0e3
	mov      r6, #0                   ; 020FC71C 0060a0e3
	mvn      sb, #0                   ; 020FC720 0090e0e3


Sub_020FC724::
; General logic (not yet identified)
; arm at 0x020FC724, 0x17C bytes
; calls: ObjDestroy, Sub_020FC724, Sub_0207FC98, Sub_020FAAA4, Sub_020FAA4C, Sub_020FAA88, ScreenEffectStart, Sub_0208C0D0 ...
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, r4, lsl #2]     ; 020FC724 04019ae7
	cmp      r0, sb                   ; 020FC728 090050e1
	beq      .loc_020FC738            ; 020FC72C 0100000a
	bl       ObjDestroy               ; 020FC730 9b21feeb
	str      sb, [sl, r4, lsl #2]     ; 020FC734 04918ae7
.loc_020FC738:
	add      r0, r4, #1               ; 020FC738 010084e2
	lsl      r0, r0, #0x10            ; 020FC73C 0008a0e1
	asr      r4, r0, #0x10            ; 020FC740 4048a0e1
	cmp      r4, #0x18                ; 020FC744 180054e3
	blt      Sub_020FC724             ; 020FC748 f5ffffba
	mov      r0, r7                   ; 020FC74C 0700a0e1
	mov      r1, r6                   ; 020FC750 0610a0e1
	mov      r2, r7                   ; 020FC754 0720a0e1
	mov      r3, r5                   ; 020FC758 0530a0e1
	str      r8, [sp]                 ; 020FC75C 00808de5
	bl       Sub_0207FC98             ; 020FC760 4c0dfeeb
	mov      r0, r6                   ; 020FC764 0600a0e1
	mov      r1, r6                   ; 020FC768 0610a0e1
	mov      r2, r7                   ; 020FC76C 0720a0e1
	mov      r3, r5                   ; 020FC770 0530a0e1
	str      r8, [sp]                 ; 020FC774 00808de5
	bl       Sub_0207FC98             ; 020FC778 460dfeeb
	mov      r0, r6                   ; 020FC77C 0600a0e1
	mov      r1, r6                   ; 020FC780 0610a0e1
	mov      r2, r6                   ; 020FC784 0620a0e1
	b        .loc_020FC674            ; 020FC788 b9ffffea
.loc_020FC78C:
	ldr      r2, [pc, #0x160]         ; 020FC78C 60219fe5
	ldr      r1, [pc, #0x160]         ; 020FC790 60119fe5
	add      r0, sp, #0xc             ; 020FC794 0c008de2
	str      r5, [sp, #0xc]           ; 020FC798 0c508de5
	str      r2, [sp, #0x10]          ; 020FC79C 10208de5
	str      r1, [sp, #0x14]          ; 020FC7A0 14108de5
	ldm      r0, {r0, r1, r2}         ; 020FC7A4 070090e8
	bl       Sub_020FAAA4             ; 020FC7A8 bdf8ffeb
	bl       Sub_020FAA4C             ; 020FC7AC a6f8ffeb
	mov      r0, #0x1a4               ; 020FC7B0 690fa0e3
	b        .loc_020FC050            ; 020FC7B4 25feffea
.loc_020FC7B8:
	bl       Sub_020FAA88             ; 020FC7B8 b2f8ffeb
	cmp      r0, #1                   ; 020FC7BC 010050e3
	bne      Sub_020FC8A0             ; 020FC7C0 3600001a
	str      r4, [sb, #0xfc]          ; 020FC7C4 fc4089e5
	ldr      r0, [sb, #0x100]         ; 020FC7C8 000199e5
	cmp      r0, #0                   ; 020FC7CC 000050e3
	strheq   fp, [r5, #0x2a]          ; 020FC7D0 bab2c501
	strhne   r6, [r5, #0x2a]          ; 020FC7D4 ba62c511
	b        Sub_020FC8A0             ; 020FC7D8 300000ea
.loc_020FC7DC:
	mov      r4, #0x26c               ; 020FC7DC 9b4fa0e3
	mov      r0, fp                   ; 020FC7E0 0b00a0e1
	mov      r1, sl                   ; 020FC7E4 0a10a0e1
	mov      r2, fp                   ; 020FC7E8 0b20a0e1
	mov      r3, r7                   ; 020FC7EC 0730a0e1
	str      r4, [sb, #0xfc]          ; 020FC7F0 fc4089e5
	bl       ScreenEffectStart        ; 020FC7F4 fcf3fdeb
	mov      r0, sl                   ; 020FC7F8 0a00a0e1
	mov      r1, sl                   ; 020FC7FC 0a10a0e1
	mov      r2, fp                   ; 020FC800 0b20a0e1
	mov      r3, r7                   ; 020FC804 0730a0e1
	bl       ScreenEffectStart        ; 020FC808 f7f3fdeb
	mov      r0, r7                   ; 020FC80C 0700a0e1
	bl       Sub_0208C0D0             ; 020FC810 2e3efeeb
	b        Sub_020FC8A0             ; 020FC814 210000ea
.loc_020FC818:
	mov      r0, sl                   ; 020FC818 0a00a0e1
	bl       ScreenEffectIsIdle       ; 020FC81C 3ff4fdeb
	cmp      r0, #1                   ; 020FC820 010050e3
	streq    r4, [sb, #0xfc]          ; 020FC824 fc408905
	strheq   sl, [r5, #0x2a]          ; 020FC828 baa2c501
	b        Sub_020FC8A0             ; 020FC82C 1b0000ea
.loc_020FC830:
	b        .loc_020FC834            ; 020FC830 ffffffea
.loc_020FC834:
	mov      r0, sl                   ; 020FC834 0a00a0e1
	bl       ScreenEffectIsIdle       ; 020FC838 38f4fdeb
	cmp      r0, #1                   ; 020FC83C 010050e3
	streq    r4, [sb, #0xfc]          ; 020FC840 fc408905
	strheq   r6, [r5, #0x2a]          ; 020FC844 ba62c501
	b        Sub_020FC8A0             ; 020FC848 140000ea
.loc_020FC84C:
	bl       Sub_020FCA3C             ; 020FC84C 7a0000eb
	ldr      r0, [pc, #0xa4]          ; 020FC850 a4009fe5
	bl       CacheMpu_021151EC        ; 020FC854 646200eb
	ldr      r0, [pc, #0xa0]          ; 020FC858 a0009fe5
	b        .loc_020FC050            ; 020FC85C fbfdffea
.loc_020FC860:
	ldr      r0, [sb, #0x12c]         ; 020FC860 2c0199e5
	cmp      r0, #1                   ; 020FC864 010050e3
	addeq    r0, r7, #0xdc            ; 020FC868 dc008702
.loc_020FC86C:
	streq    r0, [sb, #0xfc]          ; 020FC86C fc008905
	b        Sub_020FC8A0             ; 020FC870 0a0000ea
.loc_020FC874:
	ldr      r0, [sb, #0xf8]          ; 020FC874 f80099e5
	tst      r0, #1                   ; 020FC878 010010e3
	mov      r0, fp                   ; 020FC87C 0b00a0e1
	movne    r0, sl                   ; 020FC880 0a00a011
	bl       Display_020FBD1C         ; 020FC884 24fdffeb
	ldr      r0, [sb, #0xf8]          ; 020FC888 f80099e5
	orr      r0, r0, #0x10            ; 020FC88C 100080e3
.loc_020FC890:
	str      r0, [sb, #0xf8]          ; 020FC890 f80089e5
	b        Sub_020FC8A0             ; 020FC894 010000ea
.loc_020FC898:
	bl       TaskGetCurrent           ; 020FC898 28f2fdeb
	bl       Sub_02079118             ; 020FC89C 1df2fdeb


Sub_020FC8A0::
; General logic (not yet identified)
; arm at 0x020FC8A0, 0x64 bytes
; calls: Sub_020FD778
; called from 1 known site(s)
	.arm
	bl       Sub_020FD778             ; 020FC8A0 b40300eb
	add      sp, sp, #0x28            ; 020FC8A4 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FC8A8 f88fbde8
	.word    0x0223B824          ; 020FC8AC
	.word    0x00002710          ; 020FC8B0
	.word    0x0223B924          ; 020FC8B4
	.word    0x00000195          ; 020FC8B8
	.word    0x00000262          ; 020FC8BC
	.word    0x00000898          ; 020FC8C0
	.word    0x0000270F          ; 020FC8C4
	.word    0x0223B8FC          ; 020FC8C8
	.word    0x000007DA          ; 020FC8CC
	.word    0x000007E4          ; 020FC8D0
	.word    0x0223B8A8          ; 020FC8D4
	.word    0x000008A2          ; 020FC8D8
	.word    0x000008AC          ; 020FC8DC
	.word    0x000008B6          ; 020FC8E0
	.word    0x0223B908          ; 020FC8E4
	.word    0x0223B894          ; 020FC8E8
	.word    0x0215B1EC          ; 020FC8EC
	.word    0x0223B8F0          ; 020FC8F0
	.word    0x0223B928          ; 020FC8F4
	.word    0x0223B92C          ; 020FC8F8
	.word    0x0223B950          ; 020FC8FC
	.word    0x0000096A          ; 020FC900


Sub_020FC904::
; General logic (not yet identified)
; arm at 0x020FC904, 0x28 bytes
; calls: Sub_020FCB64, Thunk_0207B41C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020FC904 f8432de9
	bl       Sub_020FCB64             ; 020FC908 950000eb
	ldr      r0, [pc, #0x11c]         ; 020FC90C 1c019fe5
	ldr      r0, [r0, #0xf8]          ; 020FC910 f80090e5
	tst      r0, #1                   ; 020FC914 010010e3
	beq      .loc_020FC920            ; 020FC918 0000000a
	bl       Thunk_0207B41C           ; 020FC91C befafdeb
.loc_020FC920:
	ldr      r5, [pc, #0x108]         ; 020FC920 08519fe5
	mov      r6, #0                   ; 020FC924 0060a0e3
	mvn      r4, #0                   ; 020FC928 0040e0e3


Sub_020FC92C::
; General logic (not yet identified)
; arm at 0x020FC92C, 0x34 bytes
; calls: ObjDestroy, Sub_020FC92C
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, r6, lsl #2]     ; 020FC92C 060195e7
	cmp      r0, r4                   ; 020FC930 040050e1
	beq      .loc_020FC940            ; 020FC934 0100000a
	bl       ObjDestroy               ; 020FC938 1921feeb
	str      r4, [r5, r6, lsl #2]     ; 020FC93C 064185e7
.loc_020FC940:
	add      r0, r6, #1               ; 020FC940 010086e2
	lsl      r0, r0, #0x10            ; 020FC944 0008a0e1
	asr      r6, r0, #0x10            ; 020FC948 4068a0e1
	cmp      r6, #0x18                ; 020FC94C 180056e3
	blt      Sub_020FC92C             ; 020FC950 f5ffffba
	ldr      r5, [pc, #0xd4]          ; 020FC954 d4509fe5
	mov      r6, #0                   ; 020FC958 0060a0e3
	mvn      r4, #0                   ; 020FC95C 0040e0e3


Sub_020FC960::
; General logic (not yet identified)
; arm at 0x020FC960, 0x44 bytes
; calls: MsgFreeSlot, Sub_020FC960
; called from 1 known site(s)
	.arm
	add      r0, r5, r6, lsl #2       ; 020FC960 060185e0
	ldr      r0, [r0, #0xf0]          ; 020FC964 f00090e5
	cmp      r0, r4                   ; 020FC968 040050e1
	beq      .loc_020FC97C            ; 020FC96C 0200000a
	bl       MsgFreeSlot              ; 020FC970 a8a3feeb
	add      r0, r5, r6, lsl #2       ; 020FC974 060185e0
	str      r4, [r0, #0xf0]          ; 020FC978 f04080e5
.loc_020FC97C:
	add      r0, r6, #1               ; 020FC97C 010086e2
	lsl      r0, r0, #0x10            ; 020FC980 0008a0e1
	asr      r6, r0, #0x10            ; 020FC984 4068a0e1
	cmp      r6, #2                   ; 020FC988 020056e3
	blt      Sub_020FC960             ; 020FC98C f3ffffba
	mov      r7, #0                   ; 020FC990 0070a0e3
	ldr      r6, [pc, #0x94]          ; 020FC994 94609fe5
	ldr      r8, [pc, #0x94]          ; 020FC998 94809fe5
	mvn      r5, #0                   ; 020FC99C 0050e0e3
	mov      r4, r7                   ; 020FC9A0 0740a0e1


Sub_020FC9A4::
; General logic (not yet identified)
; arm at 0x020FC9A4, 0x98 bytes
; calls: Sub_020B8308, AllocCountDec, HeapFree, Sub_020FC9A4, ResourceRefRelease, Sub_020B8D2C, Display_02083B54
; called from 1 known site(s)
	.arm
	add      r1, r6, r7, lsl #2       ; 020FC9A4 071186e0
	ldr      r0, [r1, #0x68]          ; 020FC9A8 680091e5
	cmp      r0, r5                   ; 020FC9AC 050050e1
	beq      .loc_020FC9C4            ; 020FC9B0 0300000a
	ldr      r0, [r1, #0x60]          ; 020FC9B4 600091e5
	bl       Sub_020B8308             ; 020FC9B8 52eefeeb
	add      r0, r6, r7, lsl #2       ; 020FC9BC 070186e0
	str      r5, [r0, #0x68]          ; 020FC9C0 685080e5
.loc_020FC9C4:
	add      r0, r6, r7, lsl #2       ; 020FC9C4 070186e0
	ldr      sb, [r0, #0x60]          ; 020FC9C8 609090e5
	cmp      sb, #0                   ; 020FC9CC 000059e3
	beq      .loc_020FC9D8            ; 020FC9D0 0000000a
	bl       AllocCountDec            ; 020FC9D4 d5f5fdeb
.loc_020FC9D8:
	ldr      r0, [r8]                 ; 020FC9D8 000098e5
	mov      r1, sb                   ; 020FC9DC 0910a0e1
	bl       HeapFree                 ; 020FC9E0 45affceb
	add      r0, r7, #1               ; 020FC9E4 010087e2
	add      r1, r6, r7, lsl #2       ; 020FC9E8 071186e0
	lsl      r0, r0, #0x10            ; 020FC9EC 0008a0e1
	asr      r7, r0, #0x10            ; 020FC9F0 4078a0e1
	str      r4, [r1, #0x60]          ; 020FC9F4 604081e5
	cmp      r7, #2                   ; 020FC9F8 020057e3
	blt      Sub_020FC9A4             ; 020FC9FC e8ffffba
	ldr      r1, [pc, #0x30]          ; 020FCA00 30109fe5
	mov      r0, #4                   ; 020FCA04 0400a0e3
	str      r4, [r1, #4]             ; 020FCA08 044081e5
	bl       ResourceRefRelease       ; 020FCA0C e430feeb
	mov      r0, #6                   ; 020FCA10 0600a0e3
	bl       ResourceRefRelease       ; 020FCA14 e230feeb
	mov      r0, r4                   ; 020FCA18 0400a0e1
	mov      r1, r4                   ; 020FCA1C 0410a0e1
	mov      r2, r4                   ; 020FCA20 0420a0e1
	bl       Sub_020B8D2C             ; 020FCA24 c0f0feeb
	bl       Display_02083B54         ; 020FCA28 491cfeeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020FCA2C f883bde8
	.word    0x0223B824          ; 020FCA30
	.word    0x02173614          ; 020FCA34
	.word    0x0223B81C          ; 020FCA38


Sub_020FCA3C::
; General logic (not yet identified)
; arm at 0x020FCA3C, 0x24 bytes
; calls: Thunk_0207B41C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020FCA3C f8432de9
	ldr      r0, [pc, #0x114]         ; 020FCA40 14019fe5
	ldr      r0, [r0, #0xf8]          ; 020FCA44 f80090e5
	tst      r0, #1                   ; 020FCA48 010010e3
	beq      .loc_020FCA54            ; 020FCA4C 0000000a
	bl       Thunk_0207B41C           ; 020FCA50 71fafdeb
.loc_020FCA54:
	ldr      r5, [pc, #0x100]         ; 020FCA54 00519fe5
	mov      r6, #0                   ; 020FCA58 0060a0e3
	mvn      r4, #0                   ; 020FCA5C 0040e0e3


Sub_020FCA60::
; General logic (not yet identified)
; arm at 0x020FCA60, 0x34 bytes
; calls: ObjDestroy, Sub_020FCA60
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, r6, lsl #2]     ; 020FCA60 060195e7
	cmp      r0, r4                   ; 020FCA64 040050e1
	beq      .loc_020FCA74            ; 020FCA68 0100000a
	bl       ObjDestroy               ; 020FCA6C cc20feeb
	str      r4, [r5, r6, lsl #2]     ; 020FCA70 064185e7
.loc_020FCA74:
	add      r0, r6, #1               ; 020FCA74 010086e2
	lsl      r0, r0, #0x10            ; 020FCA78 0008a0e1
	asr      r6, r0, #0x10            ; 020FCA7C 4068a0e1
	cmp      r6, #0x18                ; 020FCA80 180056e3
	blt      Sub_020FCA60             ; 020FCA84 f5ffffba
	ldr      r5, [pc, #0xcc]          ; 020FCA88 cc509fe5
	mov      r6, #0                   ; 020FCA8C 0060a0e3
	mvn      r4, #0                   ; 020FCA90 0040e0e3


Sub_020FCA94::
; General logic (not yet identified)
; arm at 0x020FCA94, 0x44 bytes
; calls: MsgFreeSlot, Sub_020FCA94
; called from 1 known site(s)
	.arm
	add      r0, r5, r6, lsl #2       ; 020FCA94 060185e0
	ldr      r0, [r0, #0xf0]          ; 020FCA98 f00090e5
	cmp      r0, r4                   ; 020FCA9C 040050e1
	beq      .loc_020FCAB0            ; 020FCAA0 0200000a
	bl       MsgFreeSlot              ; 020FCAA4 5ba3feeb
	add      r0, r5, r6, lsl #2       ; 020FCAA8 060185e0
	str      r4, [r0, #0xf0]          ; 020FCAAC f04080e5
.loc_020FCAB0:
	add      r0, r6, #1               ; 020FCAB0 010086e2
	lsl      r0, r0, #0x10            ; 020FCAB4 0008a0e1
	asr      r6, r0, #0x10            ; 020FCAB8 4068a0e1
	cmp      r6, #2                   ; 020FCABC 020056e3
	blt      Sub_020FCA94             ; 020FCAC0 f3ffffba
	mov      r7, #0                   ; 020FCAC4 0070a0e3
	ldr      r6, [pc, #0x8c]          ; 020FCAC8 8c609fe5
	ldr      r8, [pc, #0x8c]          ; 020FCACC 8c809fe5
	mvn      r5, #0                   ; 020FCAD0 0050e0e3
	mov      r4, r7                   ; 020FCAD4 0740a0e1


Sub_020FCAD8::
; General logic (not yet identified)
; arm at 0x020FCAD8, 0x8C bytes
; calls: Sub_020B8308, AllocCountDec, HeapFree, Sub_020FCAD8, ResourceRefRelease, Sub_020B8D2C, Display_02083B54
; called from 1 known site(s)
	.arm
	add      r1, r6, r7, lsl #2       ; 020FCAD8 071186e0
	ldr      r0, [r1, #0x68]          ; 020FCADC 680091e5
	cmp      r0, r5                   ; 020FCAE0 050050e1
	beq      .loc_020FCAF8            ; 020FCAE4 0300000a
	ldr      r0, [r1, #0x60]          ; 020FCAE8 600091e5
	bl       Sub_020B8308             ; 020FCAEC 05eefeeb
	add      r0, r6, r7, lsl #2       ; 020FCAF0 070186e0
	str      r5, [r0, #0x68]          ; 020FCAF4 685080e5
.loc_020FCAF8:
	add      r0, r6, r7, lsl #2       ; 020FCAF8 070186e0
	ldr      sb, [r0, #0x60]          ; 020FCAFC 609090e5
	cmp      sb, #0                   ; 020FCB00 000059e3
	beq      .loc_020FCB0C            ; 020FCB04 0000000a
	bl       AllocCountDec            ; 020FCB08 88f5fdeb
.loc_020FCB0C:
	ldr      r0, [r8]                 ; 020FCB0C 000098e5
	mov      r1, sb                   ; 020FCB10 0910a0e1
	bl       HeapFree                 ; 020FCB14 f8aefceb
	add      r0, r7, #1               ; 020FCB18 010087e2
	add      r1, r6, r7, lsl #2       ; 020FCB1C 071186e0
	lsl      r0, r0, #0x10            ; 020FCB20 0008a0e1
	asr      r7, r0, #0x10            ; 020FCB24 4078a0e1
	str      r4, [r1, #0x60]          ; 020FCB28 604081e5
	cmp      r7, #2                   ; 020FCB2C 020057e3
	blt      Sub_020FCAD8             ; 020FCB30 e8ffffba
	mov      r0, #4                   ; 020FCB34 0400a0e3
	bl       ResourceRefRelease       ; 020FCB38 9930feeb
	mov      r0, #6                   ; 020FCB3C 0600a0e3
	bl       ResourceRefRelease       ; 020FCB40 9730feeb
	mov      r0, r4                   ; 020FCB44 0400a0e1
	mov      r1, r4                   ; 020FCB48 0410a0e1
	mov      r2, r4                   ; 020FCB4C 0420a0e1
	bl       Sub_020B8D2C             ; 020FCB50 75f0feeb
	bl       Display_02083B54         ; 020FCB54 fe1bfeeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020FCB58 f883bde8
	.word    0x0223B824          ; 020FCB5C
	.word    0x02173614          ; 020FCB60


Sub_020FCB64::
; General logic (not yet identified)
; arm at 0x020FCB64, 0x11C bytes
; calls: NewGameInit, Sub_020ADA28, Sub_020ADAC0, Sub_0208AA18
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020FCB64 38402de9
	ldr      r0, [pc, #0xdc]          ; 020FCB68 dc009fe5
	ldrsh    r0, [r0, #0x2a]          ; 020FCB6C fa02d0e1
	cmp      r0, #0                   ; 020FCB70 000050e3
	bne      .loc_020FCC1C            ; 020FCB74 2800001a
	mov      r5, #0                   ; 020FCB78 0050a0e3
	mov      r0, r5                   ; 020FCB7C 0500a0e1
	bl       NewGameInit              ; 020FCB80 6bc0feeb
	ldr      r4, [pc, #0xc4]          ; 020FCB84 c4409fe5
	ldr      r0, [pc, #0xc4]          ; 020FCB88 c4009fe5
	ldr      r1, [r4, #0x130]         ; 020FCB8C 301194e5
	str      r5, [r1]                 ; 020FCB90 005081e5
	bl       Sub_020ADA28             ; 020FCB94 a3c3feeb
	ldr      r0, [r4, #0x104]         ; 020FCB98 040194e5
	rsb      r0, r0, #1               ; 020FCB9C 010060e2
	bl       Sub_020ADAC0             ; 020FCBA0 c6c3feeb
	mov      r0, #4                   ; 020FCBA4 0400a0e3
	bl       Sub_0208AA18             ; 020FCBA8 9a37feeb
	; func pointer
	ldr      r0, [pc, #0xa4]          ; 020FCBAC a4009fe5
	; ptr 0x02098E2C
	ldr      r1, [pc, #0xa4]          ; 020FCBB0 a4109fe5
	mov      r2, r5                   ; 020FCBB4 0520a0e1
	bl       #0x22644dc               ; 020FCBB8 479e05eb
	; ptr 0x02098E68
	ldr      r4, [pc, #0x9c]          ; 020FCBBC 9c409fe5
	; func pointer
	ldr      r0, [pc, #0x9c]          ; 020FCBC0 9c009fe5
	mov      r2, r5                   ; 020FCBC4 0520a0e1
	mov      r1, r4                   ; 020FCBC8 0410a0e1
	bl       #0x2264644               ; 020FCBCC 9c9e05eb
	; func pointer
	ldr      r0, [pc, #0x90]          ; 020FCBD0 90009fe5
	mov      r1, r4                   ; 020FCBD4 0410a0e1
	mov      r2, r5                   ; 020FCBD8 0520a0e1
	bl       #0x2264734               ; 020FCBDC d49e05eb
	; func pointer
	ldr      r0, [pc, #0x84]          ; 020FCBE0 84009fe5
	; ptr 0x02098E40
	ldr      r1, [pc, #0x84]          ; 020FCBE4 84109fe5
	mov      r2, r5                   ; 020FCBE8 0520a0e1
	bl       #0x22645cc               ; 020FCBEC 769e05eb
	; func pointer
	ldr      r0, [pc, #0x7c]          ; 020FCBF0 7c009fe5
	mov      r1, r4                   ; 020FCBF4 0410a0e1
	mov      r2, r5                   ; 020FCBF8 0520a0e1
	bl       #0x2264554               ; 020FCBFC 549e05eb
	; func pointer
	ldr      r0, [pc, #0x70]          ; 020FCC00 70009fe5
	; ptr 0x02098E54
	ldr      r1, [pc, #0x70]          ; 020FCC04 70109fe5
	mov      r2, r5                   ; 020FCC08 0520a0e1
	bl       #0x22646bc               ; 020FCC0C aa9e05eb
	mov      r0, #5                   ; 020FCC10 0500a0e3
	bl       Sub_0208AA18             ; 020FCC14 7f37feeb
	pop      {r3, r4, r5, pc}         ; 020FCC18 3880bde8
.loc_020FCC1C:
	cmp      r0, #1                   ; 020FCC1C 010050e3
	ldreq    r0, [pc, #0x28]          ; 020FCC20 28009f05
	moveq    r1, #1                   ; 020FCC24 0110a003
	ldreq    r0, [r0, #0x130]         ; 020FCC28 30019005
	streq    r1, [r0]                 ; 020FCC2C 00108005
	popeq    {r3, r4, r5, pc}         ; 020FCC30 3880bd08
	cmp      r0, #3                   ; 020FCC34 030050e3
	ldreq    r0, [pc, #0x10]          ; 020FCC38 10009f05
	moveq    r1, #3                   ; 020FCC3C 0310a003
	ldreq    r0, [r0, #0x130]         ; 020FCC40 30019005
	streq    r1, [r0]                 ; 020FCC44 00108005
	pop      {r3, r4, r5, pc}         ; 020FCC48 3880bde8
	.word    0x0223B924          ; 020FCC4C
	.word    0x0223B824          ; 020FCC50
	.word    0x0223B92C          ; 020FCC54
	; func pointer -> Sub_020FBC00
	.word    0x020FBC00          ; 020FCC58
	.word    0x02098E2C          ; 020FCC5C
	.word    0x02098E68          ; 020FCC60
	; func pointer -> Sub_020FBC70
	.word    0x020FBC70          ; 020FCC64
	; func pointer -> Sub_020FBC8C
	.word    0x020FBC8C          ; 020FCC68
	; func pointer -> Sub_020FBC1C
	.word    0x020FBC1C          ; 020FCC6C
	.word    0x02098E40          ; 020FCC70
	; func pointer -> Sub_020FBC54
	.word    0x020FBC54          ; 020FCC74
	; func pointer -> Sub_020FBC38
	.word    0x020FBC38          ; 020FCC78
	.word    0x02098E54          ; 020FCC7C


Sub_020FCC80::
; Leaf function (calls nothing)
; arm at 0x020FCC80, 0x14 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020FCC80 f8472de9
	sub      sp, sp, #0xc             ; 020FCC84 0cd04de2
	ldr      r7, [pc, #0x3b0]         ; 020FCC88 b0739fe5
	mvn      r8, #0                   ; 020FCC8C 0080e0e3
	mov      r1, #0                   ; 020FCC90 0010a0e3


Sub_020FCC94::
; General logic (not yet identified)
; arm at 0x020FCC94, 0x28 bytes
; calls: Sub_020FCC94
; called from 1 known site(s)
	.arm
	add      r0, r1, #1               ; 020FCC94 010081e2
	lsl      r0, r0, #0x10            ; 020FCC98 0008a0e1
	str      r8, [r7, r1, lsl #2]     ; 020FCC9C 018187e7
	asr      r1, r0, #0x10            ; 020FCCA0 4018a0e1
	cmp      r1, #0x18                ; 020FCCA4 180051e3
	blt      Sub_020FCC94             ; 020FCCA8 f9ffffba
	ldr      r4, [pc, #0x390]         ; 020FCCAC 90439fe5
	mov      sl, #0                   ; 020FCCB0 00a0a0e3
	mov      r6, #0x50                ; 020FCCB4 5060a0e3
	mov      r5, #4                   ; 020FCCB8 0450a0e3


Sub_020FCCBC::
; General logic (not yet identified)
; arm at 0x020FCCBC, 0x48 bytes
; calls: HeapAlloc, AllocCountInc, Sub_020FCCBC
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 020FCCBC 000094e5
	mov      r1, r6                   ; 020FCCC0 0610a0e1
	mov      r2, r5                   ; 020FCCC4 0520a0e1
	bl       HeapAlloc                ; 020FCCC8 7faefceb
	movs     sb, r0                   ; 020FCCCC 0090b0e1
	beq      .loc_020FCCD8            ; 020FCCD0 0000000a
	bl       AllocCountInc            ; 020FCCD4 0ff5fdeb
.loc_020FCCD8:
	add      r0, sl, #1               ; 020FCCD8 01008ae2
	add      r1, r7, sl, lsl #2       ; 020FCCDC 0a1187e0
	lsl      r0, r0, #0x10            ; 020FCCE0 0008a0e1
	str      sb, [r1, #0x60]          ; 020FCCE4 609081e5
	asr      sl, r0, #0x10            ; 020FCCE8 40a8a0e1
	str      r8, [r1, #0x68]          ; 020FCCEC 688081e5
	cmp      sl, #2                   ; 020FCCF0 02005ae3
	blt      Sub_020FCCBC             ; 020FCCF4 f0ffffba
	mov      r3, #0                   ; 020FCCF8 0030a0e3
	mov      r5, r3                   ; 020FCCFC 0350a0e1
	mov      r0, #0x14                ; 020FCD00 1400a0e3


Sub_020FCD04::
; Uses multiply instructions
; arm at 0x020FCD04, 0x28 bytes
; calls: Sub_020FCD04
; called from 1 known site(s)
	.arm
	add      r1, r3, #1               ; 020FCD04 011083e2
	smlabb   r2, r3, r0, r7           ; 020FCD08 837002e1
	lsl      r1, r1, #0x10            ; 020FCD0C 0118a0e1
	asr      r3, r1, #0x10            ; 020FCD10 4138a0e1
	strh     r5, [r2, #0x80]          ; 020FCD14 b058c2e1
	cmp      r3, #4                   ; 020FCD18 040053e3
	blt      Sub_020FCD04             ; 020FCD1C f8ffffba
	ldr      r3, [pc, #0x318]         ; 020FCD20 18339fe5
	mov      r4, #0                   ; 020FCD24 0040a0e3
	mov      r0, #0xc                 ; 020FCD28 0c00a0e3


Sub_020FCD2C::
; Uses multiply instructions
; arm at 0x020FCD2C, 0x24 bytes
; calls: Sub_020FCD2C
; called from 1 known site(s)
	.arm
	add      r1, r5, #1               ; 020FCD2C 011085e2
	smlabb   r2, r5, r0, r3           ; 020FCD30 853002e1
	lsl      r1, r1, #0x10            ; 020FCD34 0118a0e1
	asr      r5, r1, #0x10            ; 020FCD38 4158a0e1
	strh     r4, [r2, #0xc8]          ; 020FCD3C b84cc2e1
	cmp      r5, #4                   ; 020FCD40 040055e3
	blt      Sub_020FCD2C             ; 020FCD44 f8ffffba
	ldr      r5, [pc, #0x2f0]         ; 020FCD48 f0529fe5
	mvn      r6, #0                   ; 020FCD4C 0060e0e3


Sub_020FCD50::
; General logic (not yet identified)
; arm at 0x020FCD50, 0x19C bytes
; calls: Sub_020FCD50, MsgAllocSlot, MsgLoadPack, Sub_020B8D48, GfxDrawClipped, Sub_020F6058, Sub_020B7EE0, ScreenEffectStart
; called from 1 known site(s)
	.arm
	add      r0, r4, #1               ; 020FCD50 010084e2
	lsl      r0, r0, #0x10            ; 020FCD54 0008a0e1
	add      r1, r5, r4, lsl #2       ; 020FCD58 041185e0
	asr      r4, r0, #0x10            ; 020FCD5C 4048a0e1
	str      r6, [r1, #0xf0]          ; 020FCD60 f06081e5
	cmp      r4, #2                   ; 020FCD64 020054e3
	blt      Sub_020FCD50             ; 020FCD68 f8ffffba
	bl       MsgAllocSlot             ; 020FCD6C 15a3feeb
	mov      r4, #1                   ; 020FCD70 0140a0e3
	mov      r1, r4                   ; 020FCD74 0410a0e1
	mov      r2, r4                   ; 020FCD78 0420a0e1
	mov      r3, r4                   ; 020FCD7C 0430a0e1
	str      r0, [r5, #0xf0]          ; 020FCD80 f00085e5
	bl       MsgLoadPack              ; 020FCD84 33a2feeb
	mov      r7, #0                   ; 020FCD88 0070a0e3
	mov      r8, #0x1f                ; 020FCD8C 1f80a0e3
	str      r8, [sp]                 ; 020FCD90 00808de5
	mov      r0, r7                   ; 020FCD94 0700a0e1
	mov      r1, r7                   ; 020FCD98 0710a0e1
	str      r8, [sp, #4]             ; 020FCD9C 04808de5
	mov      r2, r7                   ; 020FCDA0 0720a0e1
	mov      r3, r8                   ; 020FCDA4 0830a0e1
	bl       Sub_020B8D48             ; 020FCDA8 e6effeeb
	str      r8, [sp]                 ; 020FCDAC 00808de5
	mov      r3, r8                   ; 020FCDB0 0830a0e1
	mov      r0, r4                   ; 020FCDB4 0400a0e1
	mov      r1, r7                   ; 020FCDB8 0710a0e1
	mov      r2, r7                   ; 020FCDBC 0720a0e1
	str      r8, [sp, #4]             ; 020FCDC0 04808de5
	bl       Sub_020B8D48             ; 020FCDC4 dfeffeeb
	mov      sb, #0x20                ; 020FCDC8 2090a0e3
	str      sb, [sp]                 ; 020FCDCC 00908de5
	str      sb, [sp, #4]             ; 020FCDD0 04908de5
	str      r7, [sp, #8]             ; 020FCDD4 08708de5
	mov      r0, r7                   ; 020FCDD8 0700a0e1
	mov      r1, r4                   ; 020FCDDC 0410a0e1
	mov      r2, r7                   ; 020FCDE0 0720a0e1
	mov      r3, r7                   ; 020FCDE4 0730a0e1
	bl       GfxDrawClipped           ; 020FCDE8 c101feeb
	str      sb, [sp]                 ; 020FCDEC 00908de5
	str      sb, [sp, #4]             ; 020FCDF0 04908de5
	str      r7, [sp, #8]             ; 020FCDF4 08708de5
	mov      r0, r4                   ; 020FCDF8 0400a0e1
	mov      r1, r4                   ; 020FCDFC 0410a0e1
	mov      r2, r7                   ; 020FCE00 0720a0e1
	mov      r3, r7                   ; 020FCE04 0730a0e1
	bl       GfxDrawClipped           ; 020FCE08 b901feeb
	str      sb, [sp]                 ; 020FCE0C 00908de5
	str      sb, [sp, #4]             ; 020FCE10 04908de5
	mov      r8, #3                   ; 020FCE14 0380a0e3
	str      r7, [sp, #8]             ; 020FCE18 08708de5
	mov      r0, r7                   ; 020FCE1C 0700a0e1
	mov      r1, r8                   ; 020FCE20 0810a0e1
	mov      r2, r7                   ; 020FCE24 0720a0e1
	mov      r3, r7                   ; 020FCE28 0730a0e1
	bl       GfxDrawClipped           ; 020FCE2C b001feeb
	str      sb, [sp]                 ; 020FCE30 00908de5
	str      sb, [sp, #4]             ; 020FCE34 04908de5
	mov      r1, r8                   ; 020FCE38 0810a0e1
	mov      r0, r4                   ; 020FCE3C 0400a0e1
	mov      r2, r7                   ; 020FCE40 0720a0e1
	mov      r3, r7                   ; 020FCE44 0730a0e1
	str      r7, [sp, #8]             ; 020FCE48 08708de5
	bl       GfxDrawClipped           ; 020FCE4C a801feeb
	mov      r8, #2                   ; 020FCE50 0280a0e3
	mov      r0, r8                   ; 020FCE54 0800a0e1
	bl       Sub_020F6058             ; 020FCE58 7ee4ffeb
	mov      r1, r7                   ; 020FCE5C 0710a0e1
	mov      r2, r6                   ; 020FCE60 0620a0e1
	mov      r3, r6                   ; 020FCE64 0630a0e1
	bl       Sub_020B7EE0             ; 020FCE68 1cecfeeb
	mov      r0, r8                   ; 020FCE6C 0800a0e1
	bl       Sub_020F6058             ; 020FCE70 78e4ffeb
	mov      r1, r4                   ; 020FCE74 0410a0e1
	mov      r2, r6                   ; 020FCE78 0620a0e1
	mov      r3, r6                   ; 020FCE7C 0630a0e1
	bl       Sub_020B7EE0             ; 020FCE80 16ecfeeb
	mov      r8, #0xa                 ; 020FCE84 0a80a0e3
	mov      r0, r7                   ; 020FCE88 0700a0e1
	mov      r1, r7                   ; 020FCE8C 0710a0e1
	mov      r2, r4                   ; 020FCE90 0420a0e1
	mov      r3, r8                   ; 020FCE94 0830a0e1
	bl       ScreenEffectStart        ; 020FCE98 53f2fdeb
	mov      r3, r8                   ; 020FCE9C 0830a0e1
	mov      r0, r4                   ; 020FCEA0 0400a0e1
	mov      r1, r7                   ; 020FCEA4 0710a0e1
	mov      r2, r4                   ; 020FCEA8 0420a0e1
	bl       ScreenEffectStart        ; 020FCEAC 4ef2fdeb
	mov      r0, r7                   ; 020FCEB0 0700a0e1
	bl       Sub_020F6058             ; 020FCEB4 67e4ffeb
	mov      r1, r6                   ; 020FCEB8 0610a0e1
	mov      r2, r6                   ; 020FCEBC 0620a0e1
	mov      r3, r6                   ; 020FCEC0 0630a0e1
	bl       Sub_020B7EE0             ; 020FCEC4 05ecfeeb
	mov      r0, r4                   ; 020FCEC8 0400a0e1
	bl       Sub_020F6058             ; 020FCECC 61e4ffeb
	mov      r1, r6                   ; 020FCED0 0610a0e1
	mov      r2, r6                   ; 020FCED4 0620a0e1
	mov      r3, r6                   ; 020FCED8 0630a0e1
	bl       Sub_020B7EE0             ; 020FCEDC ffebfeeb
	ldr      r6, [pc, #0x158]         ; 020FCEE0 58619fe5
	mov      r4, r7                   ; 020FCEE4 0740a0e1
	mvn      r8, #0                   ; 020FCEE8 0080e0e3


Sub_020FCEEC::
; General logic (not yet identified)
; arm at 0x020FCEEC, 0x16C bytes
; calls: Thunk_020F606C, Thunk_020B805C, Sub_020FCEEC, Thunk_020F6090, Sub_020B8128, Sub_020892D0, Sub_020B8980, ObjSetPosition ...
; called from 1 known site(s)
	.arm
	mov      r0, r7                   ; 020FCEEC 0700a0e1
	bl       Thunk_020F606C           ; 020FCEF0 5de4ffeb
	ldrsb    r0, [r0, #0xe]           ; 020FCEF4 de00d0e1
	cmp      r0, #2                   ; 020FCEF8 020050e3
	beq      .loc_020FCF18            ; 020FCEFC 0500000a
	mov      r0, r7                   ; 020FCF00 0700a0e1
	bl       Thunk_020F606C           ; 020FCF04 58e4ffeb
	mov      r1, r8                   ; 020FCF08 0810a0e1
	mov      r2, r8                   ; 020FCF0C 0820a0e1
	bl       Thunk_020B805C           ; 020FCF10 51ecfeeb
	str      r0, [r5, r7, lsl #2]     ; 020FCF14 070185e7
.loc_020FCF18:
	add      r0, r7, #1               ; 020FCF18 010087e2
	lsl      r0, r0, #0x10            ; 020FCF1C 0008a0e1
	asr      r7, r0, #0x10            ; 020FCF20 4078a0e1
	cmp      r7, #0x15                ; 020FCF24 150057e3
	blt      Sub_020FCEEC             ; 020FCF28 efffffba
	mov      r0, r4                   ; 020FCF2C 0400a0e1
	bl       Thunk_020F6090           ; 020FCF30 56e4ffeb
	sub      r5, r4, #1               ; 020FCF34 015044e2
	str      r5, [sp]                 ; 020FCF38 00508de5
	mov      r1, r0                   ; 020FCF3C 0010a0e1
	ldr      r0, [r6, #0x60]          ; 020FCF40 600096e5
	mov      r2, r5                   ; 020FCF44 0520a0e1
	mov      r3, r5                   ; 020FCF48 0530a0e1
	bl       Sub_020B8128             ; 020FCF4C 75ecfeeb
	ldr      r0, [r6, #0x60]          ; 020FCF50 600096e5
	bl       Sub_020892D0             ; 020FCF54 dd30feeb
	str      r4, [r6, #0x68]          ; 020FCF58 684086e5
	str      r4, [sp]                 ; 020FCF5C 00408de5
	mov      r0, #2                   ; 020FCF60 0200a0e3
	str      r4, [sp, #4]             ; 020FCF64 04408de5
	str      r0, [sp, #8]             ; 020FCF68 08008de5
	sub      r2, r0, #0x32            ; 020FCF6C 322040e2
	ldr      r0, [pc, #0xd0]          ; 020FCF70 d0009fe5
	mov      r1, r4                   ; 020FCF74 0410a0e1
	mov      r3, r4                   ; 020FCF78 0430a0e1
	bl       Sub_020B8980             ; 020FCF7C 7feefeeb
	ldrsh    r2, [r6, #0x7e]          ; 020FCF80 fe27d6e1
	ldr      r0, [r6]                 ; 020FCF84 000096e5
	mov      r1, #0x80                ; 020FCF88 8010a0e3
	bl       ObjSetPosition           ; 020FCF8C b41ffeeb
	ldr      r0, [pc, #0xb4]          ; 020FCF90 b4009fe5
	mov      r3, r5                   ; 020FCF94 0530a0e1
	mov      r1, #0xe10               ; 020FCF98 e11ea0e3
	mov      r2, r4                   ; 020FCF9C 0420a0e1
	bl       Sub_020B8A78             ; 020FCFA0 b4eefeeb
	ldr      r0, [pc, #0xa4]          ; 020FCFA4 a4009fe5
	mov      r7, #1                   ; 020FCFA8 0170a0e3
	strh     r4, [r0, #0x28]          ; 020FCFAC b842c0e1
	mov      r0, r7                   ; 020FCFB0 0700a0e1
	bl       Sub_0208BFE0             ; 020FCFB4 093cfeeb
	bl       Sub_020B8D78             ; 020FCFB8 6eeffeeb
	mov      r5, r0                   ; 020FCFBC 0050a0e1
	rsb      r0, r7, #0x12c           ; 020FCFC0 4b0f67e2
	bl       EventFlagTest            ; 020FCFC4 44c0feeb
	cmp      r0, #0                   ; 020FCFC8 000050e3
	bne      .loc_020FCFF4            ; 020FCFCC 0800001a
	ldr      r4, [pc, #0x7c]          ; 020FCFD0 7c409fe5
	mov      r0, r4                   ; 020FCFD4 0400a0e1
	bl       EventFlagTest            ; 020FCFD8 3fc0feeb
	cmp      r0, #0                   ; 020FCFDC 000050e3
	bne      .loc_020FCFF4            ; 020FCFE0 0300001a
	add      r0, r4, #0xbc0           ; 020FCFE4 2f0d84e2
	bl       EventFlagTest            ; 020FCFE8 3bc0feeb
	cmp      r0, #0                   ; 020FCFEC 000050e3
	beq      .loc_020FCFF8            ; 020FCFF0 0000000a
.loc_020FCFF4:
	mov      r7, #0                   ; 020FCFF4 0070a0e3
.loc_020FCFF8:
	cmp      r7, #0                   ; 020FCFF8 000057e3
	mvneq    r5, #0                   ; 020FCFFC 0050e003
	cmp      r5, #0                   ; 020FD000 000055e3
	ldrle    r0, [r6, #0xf8]          ; 020FD004 f80096d5
	addle    sp, sp, #0xc             ; 020FD008 0cd08dd2
	orrle    r0, r0, #2               ; 020FD00C 020080d3
	strle    r0, [r6, #0xf8]          ; 020FD010 f80086d5
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020FD014 f887bdd8
	ldr      r0, [pc, #0x30]          ; 020FD018 30009fe5
	mov      r2, #1                   ; 020FD01C 0120a0e3
	strh     r2, [r0, #0x28]          ; 020FD020 b822c0e1
	lsl      r1, r2, #4               ; 020FD024 0212a0e1
	add      r2, r1, #0x78            ; 020FD028 782081e2
	ldr      r0, [r6, #4]             ; 020FD02C 040096e5
	mov      r1, #0x20                ; 020FD030 2010a0e3
	bl       ObjSetPosition           ; 020FD034 8a1ffeeb
	add      sp, sp, #0xc             ; 020FD038 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020FD03C f887bde8
	.word    0x0223B824          ; 020FD040
	.word    0x02173614          ; 020FD044
	.word    0x0223B894          ; 020FD048
	.word    0x0223B8E4          ; 020FD04C
	.word    0x0223B924          ; 020FD050
	.word    0x000007C7          ; 020FD054


Sub_020FD058::
; Leaf function (calls nothing)
; arm at 0x020FD058, 0x14 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020FD058 f0402de9
	sub      sp, sp, #0xc             ; 020FD05C 0cd04de2
	ldr      r4, [pc, #0x15c]         ; 020FD060 5c419fe5
	mov      r6, #0                   ; 020FD064 0060a0e3
	mvn      r5, #0                   ; 020FD068 0050e0e3


Sub_020FD06C::
; General logic (not yet identified)
; arm at 0x020FD06C, 0x160 bytes
; calls: Thunk_020F606C, Thunk_020B805C, ObjDestroy, Sub_020FD06C, Sub_0207FC98, Sub_020F6058, Sub_020B7EE0, Sub_0207FB50 ...
; called from 1 known site(s)
	.arm
	mov      r0, r6                   ; 020FD06C 0600a0e1
	bl       Thunk_020F606C           ; 020FD070 fde3ffeb
	ldrsb    r0, [r0, #0xe]           ; 020FD074 de00d0e1
	cmp      r0, #2                   ; 020FD078 020050e3
	bne      .loc_020FD09C            ; 020FD07C 0600001a
	mov      r0, r6                   ; 020FD080 0600a0e1
	bl       Thunk_020F606C           ; 020FD084 f8e3ffeb
	mov      r1, r5                   ; 020FD088 0510a0e1
	mov      r2, r5                   ; 020FD08C 0520a0e1
	bl       Thunk_020B805C           ; 020FD090 f1ebfeeb
	str      r0, [r4, r6, lsl #2]     ; 020FD094 060184e7
	b        .loc_020FD0B8            ; 020FD098 060000ea
.loc_020FD09C:
	cmp      r0, #1                   ; 020FD09C 010050e3
	bne      .loc_020FD0B8            ; 020FD0A0 0400001a
	ldr      r0, [r4, r6, lsl #2]     ; 020FD0A4 060194e7
	cmp      r0, r5                   ; 020FD0A8 050050e1
	beq      .loc_020FD0B8            ; 020FD0AC 0100000a
	bl       ObjDestroy               ; 020FD0B0 3b1ffeeb
	str      r5, [r4, r6, lsl #2]     ; 020FD0B4 065184e7
.loc_020FD0B8:
	add      r0, r6, #1               ; 020FD0B8 010086e2
	lsl      r0, r0, #0x10            ; 020FD0BC 0008a0e1
	asr      r6, r0, #0x10            ; 020FD0C0 4068a0e1
	cmp      r6, #0x15                ; 020FD0C4 150056e3
	blt      Sub_020FD06C             ; 020FD0C8 e7ffffba
	mov      r7, #1                   ; 020FD0CC 0170a0e3
	mov      r6, #0                   ; 020FD0D0 0060a0e3
	mov      r5, #2                   ; 020FD0D4 0250a0e3
	mov      r4, #3                   ; 020FD0D8 0340a0e3
	mov      r0, r7                   ; 020FD0DC 0700a0e1
	mov      r1, r6                   ; 020FD0E0 0610a0e1
	mov      r2, r5                   ; 020FD0E4 0520a0e1
	mov      r3, r7                   ; 020FD0E8 0730a0e1
	str      r4, [sp]                 ; 020FD0EC 00408de5
	bl       Sub_0207FC98             ; 020FD0F0 e80afeeb
	mov      r0, r4                   ; 020FD0F4 0400a0e1
	bl       Sub_020F6058             ; 020FD0F8 d6e3ffeb
	sub      r4, r5, #3               ; 020FD0FC 034045e2
	mov      r1, r4                   ; 020FD100 0410a0e1
	mov      r2, r4                   ; 020FD104 0420a0e1
	mov      r3, r4                   ; 020FD108 0430a0e1
	bl       Sub_020B7EE0             ; 020FD10C 73ebfeeb
	mov      r0, #4                   ; 020FD110 0400a0e3
	bl       Sub_020F6058             ; 020FD114 cfe3ffeb
	mov      r1, r4                   ; 020FD118 0410a0e1
	mov      r2, r4                   ; 020FD11C 0420a0e1
	mov      r3, r4                   ; 020FD120 0430a0e1
	bl       Sub_020B7EE0             ; 020FD124 6debfeeb
	mov      r0, #5                   ; 020FD128 0500a0e3
	bl       Sub_020F6058             ; 020FD12C c9e3ffeb
	mov      r1, r4                   ; 020FD130 0410a0e1
	mov      r2, r4                   ; 020FD134 0420a0e1
	mov      r3, r4                   ; 020FD138 0430a0e1
	bl       Sub_020B7EE0             ; 020FD13C 67ebfeeb
	mov      r0, r7                   ; 020FD140 0700a0e1
	mov      r1, r7                   ; 020FD144 0710a0e1
	mov      r2, r6                   ; 020FD148 0620a0e1
	mov      r4, #0xe0                ; 020FD14C e040a0e3
	mov      r3, r4                   ; 020FD150 0430a0e1
	bl       Sub_0207FB50             ; 020FD154 7d0afeeb
	mov      r1, r5                   ; 020FD158 0510a0e1
	mov      r0, r7                   ; 020FD15C 0700a0e1
	mov      r2, r6                   ; 020FD160 0620a0e1
	mov      r3, r4                   ; 020FD164 0430a0e1
	bl       Sub_0207FB50             ; 020FD168 780afeeb
	str      r6, [sp]                 ; 020FD16C 00608de5
	str      r6, [sp, #4]             ; 020FD170 04608de5
	sub      r0, r4, #0xe2            ; 020FD174 e20044e2
	str      r0, [sp, #8]             ; 020FD178 08008de5
	mov      r2, r4                   ; 020FD17C 0420a0e1
	ldr      r0, [pc, #0x40]          ; 020FD180 40009fe5
	mov      r1, r6                   ; 020FD184 0610a0e1
	mov      r3, r6                   ; 020FD188 0630a0e1
	bl       Sub_020B8980             ; 020FD18C fbedfeeb
	mov      r0, r6                   ; 020FD190 0600a0e1
	mov      r1, r6                   ; 020FD194 0610a0e1
	mov      r2, r7                   ; 020FD198 0720a0e1
	mov      r4, #0x78                ; 020FD19C 7840a0e3
	mov      r3, r4                   ; 020FD1A0 0430a0e1
	bl       ScreenEffectStart        ; 020FD1A4 90f1fdeb
	mov      r1, r6                   ; 020FD1A8 0610a0e1
	mov      r3, r4                   ; 020FD1AC 0430a0e1
	mov      r0, r7                   ; 020FD1B0 0700a0e1
	mov      r2, r7                   ; 020FD1B4 0720a0e1
	bl       ScreenEffectStart        ; 020FD1B8 8bf1fdeb
	add      sp, sp, #0xc             ; 020FD1BC 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FD1C0 f080bde8
	.word    0x0223B824          ; 020FD1C4
	.word    0x0223B8A8          ; 020FD1C8


Sub_020FD1CC::
; General logic (not yet identified)
; arm at 0x020FD1CC, 0xB0 bytes
; calls: Thunk_0207A3C0, Thunk_0207A3F0, Thunk_0207B3A0, Sub_020B8980, Sub_020B8A78, ObjFlagsSet, Sub_0208C1D4
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020FD1CC 30402de9
	sub      sp, sp, #0xc             ; 020FD1D0 0cd04de2
	mov      r5, #0                   ; 020FD1D4 0050a0e3
	bl       Thunk_0207A3C0           ; 020FD1D8 78f4fdeb
	mov      r4, r0                   ; 020FD1DC 0040a0e1
	bl       Thunk_0207A3F0           ; 020FD1E0 82f4fdeb
	tst      r4, #1                   ; 020FD1E4 010014e3
	bne      .loc_020FD1F4            ; 020FD1E8 0100001a
	tst      r4, #8                   ; 020FD1EC 080014e3
	beq      .loc_020FD1F8            ; 020FD1F0 0000000a
.loc_020FD1F4:
	mov      r5, #1                   ; 020FD1F4 0150a0e3
.loc_020FD1F8:
	bl       Thunk_0207B3A0           ; 020FD1F8 68f8fdeb
	cmp      r0, #1                   ; 020FD1FC 010050e3
	moveq    r5, #1                   ; 020FD200 0150a003
	cmp      r5, #1                   ; 020FD204 010055e3
	bne      .loc_020FD264            ; 020FD208 1500001a
	mvn      r0, #0x4f                ; 020FD20C 4f00e0e3
	mov      r4, #0                   ; 020FD210 0040a0e3
	str      r0, [sp]                 ; 020FD214 00008de5
	ldr      r0, [pc, #0x50]          ; 020FD218 50009fe5
	mov      r1, r4                   ; 020FD21C 0410a0e1
	mov      r2, r4                   ; 020FD220 0420a0e1
	mov      r3, r4                   ; 020FD224 0430a0e1
	str      r4, [sp, #4]             ; 020FD228 04408de5
	sub      ip, r4, #4               ; 020FD22C 04c044e2
	str      ip, [sp, #8]             ; 020FD230 08c08de5
	bl       Sub_020B8980             ; 020FD234 d1edfeeb
	mov      r1, #0xa                 ; 020FD238 0a10a0e3
	ldr      r0, [pc, #0x30]          ; 020FD23C 30009fe5
	mov      r2, r4                   ; 020FD240 0420a0e1
	sub      r3, r1, #0xb             ; 020FD244 0b3041e2
	bl       Sub_020B8A78             ; 020FD248 0aeefeeb
	ldr      r0, [pc, #0x24]          ; 020FD24C 24009fe5
	mov      r1, #2                   ; 020FD250 0210a0e3
	ldr      r0, [r0, #0x50]          ; 020FD254 500090e5
	bl       ObjFlagsSet              ; 020FD258 891ffeeb
	mov      r0, #5                   ; 020FD25C 0500a0e3
	bl       Sub_0208C1D4             ; 020FD260 db3bfeeb
.loc_020FD264:
	mov      r0, r5                   ; 020FD264 0500a0e1
	add      sp, sp, #0xc             ; 020FD268 0cd08de2
	pop      {r4, r5, pc}             ; 020FD26C 3080bde8
	.word    0x0223B894          ; 020FD270
	.word    0x0223B8F0          ; 020FD274
	.word    0x0223B824          ; 020FD278


Sub_020FD27C::
; General logic (not yet identified)
; arm at 0x020FD27C, 0x158 bytes
; calls: Thunk_0207A3C0, Thunk_0207A3F0, Thunk_020F60B4, Sub_020B8B0C, GfxDrawClipped
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020FD27C f8472de9
	sub      sp, sp, #0xc             ; 020FD280 0cd04de2
	ldr      r6, [pc, #0x308]         ; 020FD284 08639fe5
	mov      r5, #0                   ; 020FD288 0050a0e3
	ldrsh    r8, [r6, #0x28]          ; 020FD28C f882d6e1
	bl       Thunk_0207A3C0           ; 020FD290 4af4fdeb
	mov      r7, r0                   ; 020FD294 0070a0e1
	bl       Thunk_0207A3F0           ; 020FD298 54f4fdeb
	mov      r4, r5                   ; 020FD29C 0540a0e1
	mov      sl, r0                   ; 020FD2A0 00a0a0e1
	mov      r0, r4                   ; 020FD2A4 0400a0e1
	bl       Thunk_020F60B4           ; 020FD2A8 81e3ffeb
	mov      sb, #4                   ; 020FD2AC 0490a0e3
	mov      r1, r0                   ; 020FD2B0 0010a0e1
	mov      r0, r4                   ; 020FD2B4 0400a0e1
	mov      r2, sb                   ; 020FD2B8 0920a0e1
	bl       Sub_020B8B0C             ; 020FD2BC 12eefeeb
	mov      r0, r4                   ; 020FD2C0 0400a0e1
	bl       Thunk_020F60B4           ; 020FD2C4 7ae3ffeb
	mov      r1, r0                   ; 020FD2C8 0010a0e1
	mov      r2, sb                   ; 020FD2CC 0920a0e1
	mov      r0, #1                   ; 020FD2D0 0100a0e3
	bl       Sub_020B8B0C             ; 020FD2D4 0ceefeeb
	tst      sl, #0x40                ; 020FD2D8 40001ae3
	beq      .loc_020FD300            ; 020FD2DC 0700000a
	ldrsh    r1, [r6, #0x28]          ; 020FD2E0 f812d6e1
	sub      r1, r1, #1               ; 020FD2E4 011041e2
	strh     r1, [r6, #0x28]          ; 020FD2E8 b812c6e1
	ldrsh    r1, [r6, #0x28]          ; 020FD2EC f812d6e1
	cmp      r1, #0                   ; 020FD2F0 000051e3
	strhle   r4, [r6, #0x28]          ; 020FD2F4 b842c6d1
	mov      r4, #1                   ; 020FD2F8 0140a0e3
	b        .loc_020FD328            ; 020FD2FC 090000ea
.loc_020FD300:
	tst      sl, #0x80                ; 020FD300 80001ae3
	beq      .loc_020FD328            ; 020FD304 0700000a
	ldrsh    r1, [r6, #0x28]          ; 020FD308 f812d6e1
	mov      r4, #2                   ; 020FD30C 0240a0e3
	add      r1, r1, #1               ; 020FD310 011081e2
	strh     r1, [r6, #0x28]          ; 020FD314 b812c6e1
	ldrsh    r1, [r6, #0x28]          ; 020FD318 f812d6e1
	cmp      r1, #3                   ; 020FD31C 030051e3
	movge    r1, #3                   ; 020FD320 0310a0a3
	strhge   r1, [r6, #0x28]          ; 020FD324 b812c6a1
.loc_020FD328:
	cmp      r4, #0                   ; 020FD328 000054e3
	ldr      r4, [pc, #0x264]         ; 020FD32C 64429fe5
	mov      r6, #1                   ; 020FD330 0160a0e3
	mov      r2, #0                   ; 020FD334 0020a0e3
	bne      .loc_020FD35C            ; 020FD338 0700001a
	sub      r1, r2, #1               ; 020FD33C 011042e2
	cmp      r0, r1                   ; 020FD340 010050e1
	beq      .loc_020FD35C            ; 020FD344 0400000a
	ldr      r1, [pc, #0x244]         ; 020FD348 44129fe5
	strh     r0, [r1, #0x28]          ; 020FD34C b802c1e1
	ldrsh    r0, [r1, #0x28]          ; 020FD350 f802d1e1
	cmp      r8, r0                   ; 020FD354 000058e1
	moveq    r2, r6                   ; 020FD358 0620a001
.loc_020FD35C:
	tst      r7, #1                   ; 020FD35C 010017e3
	bne      .loc_020FD36C            ; 020FD360 0100001a
	cmp      r2, #1                   ; 020FD364 010052e3
	bne      .loc_020FD558            ; 020FD368 7a00001a
.loc_020FD36C:
	ldr      r0, [pc, #0x220]         ; 020FD36C 20029fe5
	ldrsh    r0, [r0, #0x28]          ; 020FD370 f802d0e1
	cmp      r0, #0                   ; 020FD374 000050e3
	bne      .loc_020FD4AC            ; 020FD378 4b00001a
	mov      r0, #0x190               ; 020FD37C 190ea0e3
	str      r0, [r4, #0xfc]          ; 020FD380 fc0084e5
	mov      r8, #0x20                ; 020FD384 2080a0e3
	mov      r7, #0                   ; 020FD388 0070a0e3
	str      r8, [sp]                 ; 020FD38C 00808de5
	str      r8, [sp, #4]             ; 020FD390 04808de5
	mov      r0, r7                   ; 020FD394 0700a0e1
	mov      r1, r6                   ; 020FD398 0610a0e1
	mov      r2, r7                   ; 020FD39C 0720a0e1
	mov      r3, r7                   ; 020FD3A0 0730a0e1
	str      r7, [sp, #8]             ; 020FD3A4 08708de5
	bl       GfxDrawClipped           ; 020FD3A8 5100feeb
	str      r8, [sp]                 ; 020FD3AC 00808de5
	str      r8, [sp, #4]             ; 020FD3B0 04808de5
	mov      r0, r6                   ; 020FD3B4 0600a0e1
	mov      r1, r6                   ; 020FD3B8 0610a0e1
	mov      r2, r7                   ; 020FD3BC 0720a0e1
	mov      r3, r7                   ; 020FD3C0 0730a0e1
	str      r7, [sp, #8]             ; 020FD3C4 08708de5
	bl       GfxDrawClipped           ; 020FD3C8 4900feeb
	mov      sb, r7                   ; 020FD3CC 0790a0e1
	mvn      r6, #0                   ; 020FD3D0 0060e0e3


Sub_020FD3D4::
; General logic (not yet identified)
; arm at 0x020FD3D4, 0x50 bytes
; calls: Sub_020F60A0, Sub_020B7F50, Sub_020FD3D4, Sub_020892D0
; called from 1 known site(s)
	.arm
	mov      r0, sb                   ; 020FD3D4 0900a0e1
	bl       Sub_020F60A0             ; 020FD3D8 30e3ffeb
	lsl      r1, r7, #1               ; 020FD3DC 8710a0e1
	add      r1, r1, #0x11            ; 020FD3E0 111081e2
	lsl      r3, r1, #0x10            ; 020FD3E4 0138a0e1
	asr      r3, r3, #0x10            ; 020FD3E8 4338a0e1
	str      sb, [sp]                 ; 020FD3EC 00908de5
	str      r3, [sp, #4]             ; 020FD3F0 04308de5
	mov      r1, r6                   ; 020FD3F4 0610a0e1
	mov      r2, r6                   ; 020FD3F8 0620a0e1
	mov      r3, r6                   ; 020FD3FC 0630a0e1
	bl       Sub_020B7F50             ; 020FD400 d2eafeeb
	add      r0, r7, #1               ; 020FD404 010087e2
	lsl      r0, r0, #0x10            ; 020FD408 0008a0e1
	asr      r7, r0, #0x10            ; 020FD40C 4078a0e1
	cmp      r7, #3                   ; 020FD410 030057e3
	blt      Sub_020FD3D4             ; 020FD414 eeffffba
	ldr      r0, [r4, #0x60]          ; 020FD418 600094e5
	bl       Sub_020892D0             ; 020FD41C ab2ffeeb
	mvn      r6, #0                   ; 020FD420 0060e0e3


Sub_020FD424::
; Contains a loop
; arm at 0x020FD424, 0x178 bytes
; calls: Sub_020F607C, MsgGetString, Sub_0208927C, Sub_020892A4, Sub_020FD424, ObjFlagsSet, ObjFlagsClear, Sub_0208C1D4 ...
; called from 1 known site(s)
	.arm
	add      r0, sb, #4               ; 020FD424 040089e2
	lsl      r0, r0, #1               ; 020FD428 8000a0e1
	bl       Sub_020F607C             ; 020FD42C 12e3ffeb
	mov      r8, r0                   ; 020FD430 0080a0e1
	ldr      r0, [r4, #0xf0]          ; 020FD434 f00094e5
	mov      r1, r8                   ; 020FD438 0810a0e1
	bl       MsgGetString             ; 020FD43C 0aa1feeb
	ldr      r7, [r4, #0x60]          ; 020FD440 607094e5
	mov      r1, r5                   ; 020FD444 0510a0e1
	str      r6, [sp]                 ; 020FD448 00608de5
	str      r0, [sp, #4]             ; 020FD44C 04008de5
	mov      r0, r7                   ; 020FD450 0700a0e1
	lsl      r2, sb, #4               ; 020FD454 0922a0e1
	add      r2, r2, #0x10            ; 020FD458 102082e2
	mov      r3, r5                   ; 020FD45C 0530a0e1
	bl       Sub_0208927C             ; 020FD460 852ffeeb
	mov      r0, r7                   ; 020FD464 0700a0e1
	bl       Sub_020892A4             ; 020FD468 8d2ffeeb
	add      r0, sb, #1               ; 020FD46C 010089e2
	lsl      r0, r0, #0x10            ; 020FD470 0008a0e1
	asr      sb, r0, #0x10            ; 020FD474 4098a0e1
	cmp      sb, #3                   ; 020FD478 030059e3
	blt      Sub_020FD424             ; 020FD47C e8ffffba
	ldr      r4, [pc, #0x110]         ; 020FD480 10419fe5
	mov      r5, #2                   ; 020FD484 0250a0e3
	ldr      r0, [r4, #4]             ; 020FD488 040094e5
	mov      r1, r5                   ; 020FD48C 0510a0e1
	bl       ObjFlagsSet              ; 020FD490 fb1efeeb
	ldr      r0, [r4, #8]             ; 020FD494 080094e5
	mov      r1, r5                   ; 020FD498 0510a0e1
	bl       ObjFlagsClear            ; 020FD49C 021ffeeb
	mov      r0, #1                   ; 020FD4A0 0100a0e3
.loc_020FD4A4:
	bl       Sub_0208C1D4             ; 020FD4A4 4a3bfeeb
	b        .loc_020FD558            ; 020FD4A8 2a0000ea
.loc_020FD4AC:
	cmp      r0, #1                   ; 020FD4AC 010050e3
	bne      .loc_020FD4DC            ; 020FD4B0 0900001a
	ldr      r0, [r4, #0xf8]          ; 020FD4B4 f80094e5
	tst      r0, #2                   ; 020FD4B8 020010e3
	beq      .loc_020FD4C8            ; 020FD4BC 0100000a
	mov      r0, #3                   ; 020FD4C0 0300a0e3
	b        .loc_020FD4A4            ; 020FD4C4 f6ffffea
.loc_020FD4C8:
	mov      r0, #1                   ; 020FD4C8 0100a0e3
	bl       Sub_0208C1D4             ; 020FD4CC 403bfeeb
	mov      r0, #0x258               ; 020FD4D0 960fa0e3
	str      r0, [r4, #0xfc]          ; 020FD4D4 fc0084e5
	b        .loc_020FD558            ; 020FD4D8 1e0000ea
.loc_020FD4DC:
	cmp      r0, #2                   ; 020FD4DC 020050e3
	bne      .loc_020FD51C            ; 020FD4E0 0d00001a
	mov      r0, r5                   ; 020FD4E4 0500a0e1
	mov      r1, r6                   ; 020FD4E8 0610a0e1
	mov      r2, r5                   ; 020FD4EC 0520a0e1
	mov      r3, r5                   ; 020FD4F0 0530a0e1
	bl       ScreenEffectStart        ; 020FD4F4 bcf0fdeb
	mov      r0, r6                   ; 020FD4F8 0600a0e1
	mov      r1, r6                   ; 020FD4FC 0610a0e1
	mov      r2, r5                   ; 020FD500 0520a0e1
	mov      r3, r5                   ; 020FD504 0530a0e1
	bl       ScreenEffectStart        ; 020FD508 b7f0fdeb
	mov      r1, #0x960               ; 020FD50C 961ea0e3
	mov      r0, r6                   ; 020FD510 0600a0e1
	str      r1, [r4, #0xfc]          ; 020FD514 fc1084e5
	b        .loc_020FD4A4            ; 020FD518 e1ffffea
.loc_020FD51C:
	mov      r7, #0xa                 ; 020FD51C 0a70a0e3
	mov      sb, #0x3e8               ; 020FD520 fa9fa0e3
	mov      r0, r5                   ; 020FD524 0500a0e1
	mov      r1, r6                   ; 020FD528 0610a0e1
	mov      r2, r5                   ; 020FD52C 0520a0e1
	mov      r3, r7                   ; 020FD530 0730a0e1
	str      sb, [r4, #0xfc]          ; 020FD534 fc9084e5
	bl       ScreenEffectStart        ; 020FD538 abf0fdeb
	mov      r0, r6                   ; 020FD53C 0600a0e1
	mov      r1, r6                   ; 020FD540 0610a0e1
	mov      r2, r5                   ; 020FD544 0520a0e1
	mov      r3, r7                   ; 020FD548 0730a0e1
	bl       ScreenEffectStart        ; 020FD54C a6f0fdeb
	mov      r0, r7                   ; 020FD550 0700a0e1
	bl       Sub_0208C0D0             ; 020FD554 dd3afeeb
.loc_020FD558:
	ldr      r1, [pc, #0x34]          ; 020FD558 34109fe5
	ldr      r0, [pc, #0x34]          ; 020FD55C 34009fe5
	ldrsh    r1, [r1, #0x28]          ; 020FD560 f812d1e1
	cmp      r8, r1                   ; 020FD564 010058e1
	addeq    sp, sp, #0xc             ; 020FD568 0cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020FD56C f887bd08
	lsl      r1, r1, #4               ; 020FD570 0112a0e1
	add      r2, r1, #0x78            ; 020FD574 782081e2
	ldr      r0, [r0, #4]             ; 020FD578 040090e5
	mov      r1, #0x20                ; 020FD57C 2010a0e3
	bl       ObjSetPosition           ; 020FD580 371efeeb
	mov      r0, #0                   ; 020FD584 0000a0e3
	bl       Sub_0208C1D4             ; 020FD588 113bfeeb
	add      sp, sp, #0xc             ; 020FD58C 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020FD590 f887bde8
	.word    0x0223B924          ; 020FD594
	.word    0x0223B824          ; 020FD598


Sub_020FD59C::
; General logic (not yet identified)
; arm at 0x020FD59C, 0x8C bytes
; calls: Thunk_0207A3C0, Thunk_0207B3A0, ObjFlagsSet, ScreenEffectStart, Sub_0208C1D4, Sub_0208C0D0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020FD59C f8402de9
	mov      r7, #0                   ; 020FD5A0 0070a0e3
	bl       Thunk_0207A3C0           ; 020FD5A4 85f3fdeb
	mov      r4, r0                   ; 020FD5A8 0040a0e1
	bl       Thunk_0207B3A0           ; 020FD5AC 7bf7fdeb
	cmp      r0, #1                   ; 020FD5B0 010050e3
	moveq    r7, #1                   ; 020FD5B4 0170a003
	tst      r4, #1                   ; 020FD5B8 010014e3
	movne    r7, #1                   ; 020FD5BC 0170a013
	cmp      r7, #1                   ; 020FD5C0 010057e3
	bne      .loc_020FD61C            ; 020FD5C4 1400001a
	ldr      r0, [pc, #0x54]          ; 020FD5C8 54009fe5
	mov      r1, #2                   ; 020FD5CC 0210a0e3
	ldr      r0, [r0, #8]             ; 020FD5D0 080090e5
	bl       ObjFlagsSet              ; 020FD5D4 aa1efeeb
	mov      r6, #0                   ; 020FD5D8 0060a0e3
	mov      r5, #1                   ; 020FD5DC 0150a0e3
	mov      r4, #0xa                 ; 020FD5E0 0a40a0e3
	mov      r0, r6                   ; 020FD5E4 0600a0e1
	mov      r1, r5                   ; 020FD5E8 0510a0e1
	mov      r2, r6                   ; 020FD5EC 0620a0e1
	mov      r3, r4                   ; 020FD5F0 0430a0e1
	bl       ScreenEffectStart        ; 020FD5F4 7cf0fdeb
	mov      r0, r5                   ; 020FD5F8 0500a0e1
	mov      r1, r5                   ; 020FD5FC 0510a0e1
	mov      r2, r6                   ; 020FD600 0620a0e1
	mov      r3, r4                   ; 020FD604 0430a0e1
	bl       ScreenEffectStart        ; 020FD608 77f0fdeb
	mov      r0, r5                   ; 020FD60C 0500a0e1
	bl       Sub_0208C1D4             ; 020FD610 ef3afeeb
	mov      r0, r4                   ; 020FD614 0400a0e1
	bl       Sub_0208C0D0             ; 020FD618 ac3afeeb
.loc_020FD61C:
	mov      r0, r7                   ; 020FD61C 0700a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020FD620 f880bde8
	.word    0x0223B824          ; 020FD624


Sub_020FD628::
; General logic (not yet identified)
; arm at 0x020FD628, 0x1C bytes
; calls: Sub_020B8F88, Sub_020F9728
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020FD628 08402de9
	mov      r0, #0                   ; 020FD62C 0000a0e3
	bl       Sub_020B8F88             ; 020FD630 54eefeeb
	ldr      r0, [pc, #4]             ; 020FD634 04009fe5
	bl       Sub_020F9728             ; 020FD638 3af0ffeb
	pop      {r3, pc}                 ; 020FD63C 0880bde8
	.word    0x0223B948          ; 020FD640


Sub_020FD644::
; General logic (not yet identified)
; arm at 0x020FD644, 0x9C bytes
; calls: Thunk_020F9A58, Sub_020FA504, Thunk_020FA4CC, Sub_020B8F88
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020FD644 10402de9
	sub      sp, sp, #0x10            ; 020FD648 10d04de2
	mvn      r4, #0                   ; 020FD64C 0040e0e3
	bl       Thunk_020F9A58           ; 020FD650 00f1ffeb
	cmp      r0, #1                   ; 020FD654 010050e3
	bne      .loc_020FD6D0            ; 020FD658 1c00001a
	ldr      r0, [pc, #0x78]          ; 020FD65C 78009fe5
	ldr      r1, [r0, #0x124]         ; 020FD660 241190e5
	cmp      r1, #0                   ; 020FD664 000051e3
	bne      .loc_020FD670            ; 020FD668 0000001a
	b        .loc_020FD6C4            ; 020FD66C 140000ea
.loc_020FD670:
	cmp      r1, #1                   ; 020FD670 010051e3
	bne      .loc_020FD6B8            ; 020FD674 0f00001a
	ldr      r0, [r0, #0xf8]          ; 020FD678 f80090e5
	mov      r1, #2                   ; 020FD67C 0210a0e3
	mov      r4, #0                   ; 020FD680 0040a0e3
	str      r1, [sp, #8]             ; 020FD684 08108de5
	tst      r0, #4                   ; 020FD688 040010e3
	movne    r0, #1                   ; 020FD68C 0100a013
	strne    r0, [sp, #8]             ; 020FD690 08008d15
	mov      r1, #8                   ; 020FD694 0810a0e3
	str      r4, [sp]                 ; 020FD698 00408de5
	str      r4, [sp, #4]             ; 020FD69C 04408de5
	add      r0, sp, #0               ; 020FD6A0 00008de2
	str      r1, [sp, #0xc]           ; 020FD6A4 0c108de5
	ldm      r0, {r0, r1, r2, r3}     ; 020FD6A8 0f0090e8
	bl       Sub_020FA504             ; 020FD6AC 94f3ffeb
	bl       Thunk_020FA4CC           ; 020FD6B0 85f3ffeb
	b        .loc_020FD6D0            ; 020FD6B4 050000ea
.loc_020FD6B8:
	sub      r0, r1, #2               ; 020FD6B8 020041e2
	cmp      r0, #1                   ; 020FD6BC 010050e3
	bhi      .loc_020FD6D0            ; 020FD6C0 0200008a
.loc_020FD6C4:
	mov      r4, #1                   ; 020FD6C4 0140a0e3
	mov      r0, r4                   ; 020FD6C8 0400a0e1
	bl       Sub_020B8F88             ; 020FD6CC 2deefeeb
.loc_020FD6D0:
	mov      r0, r4                   ; 020FD6D0 0400a0e1
	add      sp, sp, #0x10            ; 020FD6D4 10d08de2
	pop      {r4, pc}                 ; 020FD6D8 1080bde8
	.word    0x0223B824          ; 020FD6DC


Sub_020FD6E0::
; General logic (not yet identified)
; arm at 0x020FD6E0, 0x98 bytes
; calls: Thunk_0207A3B0, Sub_020B8A98, ScreenEffectStart, Sub_0208C0D0, Sub_020B8A78
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020FD6E0 70402de9
	mov      r4, #0                   ; 020FD6E4 0040a0e3
	bl       Thunk_0207A3B0           ; 020FD6E8 30f3fdeb
	cmp      r0, #0                   ; 020FD6EC 000050e3
	movne    r4, #1                   ; 020FD6F0 0140a013
	cmp      r4, #0                   ; 020FD6F4 000054e3
	bne      .loc_020FD758            ; 020FD6F8 1600001a
	ldr      r0, [pc, #0x6c]          ; 020FD6FC 6c009fe5
	bl       Sub_020B8A98             ; 020FD700 e4ecfeeb
	cmp      r0, #1                   ; 020FD704 010050e3
	popne    {r4, r5, r6, pc}         ; 020FD708 7080bd18
	mov      r6, #0                   ; 020FD70C 0060a0e3
	mov      r5, #1                   ; 020FD710 0150a0e3
	mov      r4, #0xa                 ; 020FD714 0a40a0e3
	mov      r0, r6                   ; 020FD718 0600a0e1
	mov      r1, r5                   ; 020FD71C 0510a0e1
	mov      r2, r6                   ; 020FD720 0620a0e1
	mov      r3, r4                   ; 020FD724 0430a0e1
	bl       ScreenEffectStart        ; 020FD728 2ff0fdeb
	mov      r0, r5                   ; 020FD72C 0500a0e1
	mov      r1, r5                   ; 020FD730 0510a0e1
	mov      r2, r6                   ; 020FD734 0620a0e1
	mov      r3, r4                   ; 020FD738 0430a0e1
	bl       ScreenEffectStart        ; 020FD73C 2af0fdeb
	mov      r0, r4                   ; 020FD740 0400a0e1
	bl       Sub_0208C0D0             ; 020FD744 613afeeb
	ldr      r0, [pc, #0x24]          ; 020FD748 24009fe5
	mov      r1, #0x4b0               ; 020FD74C 4b1ea0e3
	str      r1, [r0, #0xfc]          ; 020FD750 fc1080e5
	pop      {r4, r5, r6, pc}         ; 020FD754 7080bde8
.loc_020FD758:
	mov      r2, #0                   ; 020FD758 0020a0e3
	ldr      r0, [pc, #0xc]           ; 020FD75C 0c009fe5
	sub      r3, r2, #1               ; 020FD760 013042e2
	mov      r1, #0xe10               ; 020FD764 e11ea0e3
	bl       Sub_020B8A78             ; 020FD768 c2ecfeeb
	pop      {r4, r5, r6, pc}         ; 020FD76C 7080bde8
	.word    0x0223B8E4          ; 020FD770
	.word    0x0223B824          ; 020FD774


Sub_020FD778::
; General logic (not yet identified)
; arm at 0x020FD778, 0x128 bytes
; calls: Thunk_0207A3C0, Thunk_0207B3A0, Sub_020FD8A0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020FD778 10402de9
	mov      r4, #0                   ; 020FD77C 0040a0e3
	bl       Thunk_0207A3C0           ; 020FD780 0ef3fdeb
	tst      r0, #1                   ; 020FD784 010010e3
	bne      .loc_020FD794            ; 020FD788 0100001a
	tst      r0, #8                   ; 020FD78C 080010e3
	beq      .loc_020FD798            ; 020FD790 0000000a
.loc_020FD794:
	mov      r4, #1                   ; 020FD794 0140a0e3
.loc_020FD798:
	bl       Thunk_0207B3A0           ; 020FD798 00f7fdeb
	cmp      r0, #1                   ; 020FD79C 010050e3
	ldr      r0, [pc, #0xf0]          ; 020FD7A0 f0009fe5
	moveq    r4, #1                   ; 020FD7A4 0140a003
	ldr      r2, [r0, #0xf8]          ; 020FD7A8 f82090e5
	tst      r2, #0x10                ; 020FD7AC 100012e3
	beq      .loc_020FD7C8            ; 020FD7B0 0400000a
	ldr      r1, [r0, #0xfc]          ; 020FD7B4 fc1090e5
	cmp      r1, #0xc8                ; 020FD7B8 c80051e3
	biceq    r1, r2, #0x10            ; 020FD7BC 1010c203
	streq    r1, [r0, #0xf8]          ; 020FD7C0 f8108005
	moveq    r4, #1                   ; 020FD7C4 0140a003
.loc_020FD7C8:
	cmp      r4, #0                   ; 020FD7C8 000054e3
	popeq    {r4, pc}                 ; 020FD7CC 1080bd08
	ldr      r0, [pc, #0xc0]          ; 020FD7D0 c0009fe5
	ldr      r1, [pc, #0xc0]          ; 020FD7D4 c0109fe5
	ldr      r2, [r0, #0xfc]          ; 020FD7D8 fc2090e5
	cmp      r2, r1                   ; 020FD7DC 010052e1
	bgt      .loc_020FD824            ; 020FD7E0 0f0000ca
	bge      .loc_020FD868            ; 020FD7E4 1f0000aa
	cmp      r2, #0x7d0               ; 020FD7E8 7d0e52e3
	bgt      .loc_020FD800            ; 020FD7EC 030000ca
	bge      .loc_020FD868            ; 020FD7F0 1c0000aa
	cmp      r2, #0xc8                ; 020FD7F4 c80052e3
	beq      .loc_020FD868            ; 020FD7F8 1a00000a
	pop      {r4, pc}                 ; 020FD7FC 1080bde8
.loc_020FD800:
	sub      r0, r1, #0x14            ; 020FD800 140041e2
	cmp      r2, r0                   ; 020FD804 000052e1
	bgt      .loc_020FD814            ; 020FD808 010000ca
	beq      .loc_020FD868            ; 020FD80C 1500000a
	pop      {r4, pc}                 ; 020FD810 1080bde8
.loc_020FD814:
	sub      r0, r1, #0xa             ; 020FD814 0a0041e2
	cmp      r2, r0                   ; 020FD818 000052e1
	beq      .loc_020FD868            ; 020FD81C 1100000a
	pop      {r4, pc}                 ; 020FD820 1080bde8
.loc_020FD824:
	add      r0, r1, #0xb4            ; 020FD824 b40081e2
	cmp      r2, r0                   ; 020FD828 000052e1
	bgt      .loc_020FD844            ; 020FD82C 040000ca
	bge      .loc_020FD880            ; 020FD830 120000aa
	add      r0, r1, #0xaa            ; 020FD834 aa0081e2
	cmp      r2, r0                   ; 020FD838 000052e1
	beq      .loc_020FD880            ; 020FD83C 0f00000a
	pop      {r4, pc}                 ; 020FD840 1080bde8
.loc_020FD844:
	add      r0, r1, #0xbe            ; 020FD844 be0081e2
	cmp      r2, r0                   ; 020FD848 000052e1
	bgt      .loc_020FD858            ; 020FD84C 010000ca
	beq      .loc_020FD880            ; 020FD850 0a00000a
	pop      {r4, pc}                 ; 020FD854 1080bde8
.loc_020FD858:
	add      r0, r1, #0xc8            ; 020FD858 c80081e2
	cmp      r2, r0                   ; 020FD85C 000052e1
	beq      .loc_020FD880            ; 020FD860 0600000a
	pop      {r4, pc}                 ; 020FD864 1080bde8
.loc_020FD868:
	mov      r0, #0                   ; 020FD868 0000a0e3
	bl       Sub_020FD8A0             ; 020FD86C 0b0000eb
	ldr      r0, [pc, #0x20]          ; 020FD870 20009fe5
	mov      r1, #0x8c0               ; 020FD874 231da0e3
	str      r1, [r0, #0xfc]          ; 020FD878 fc1080e5
	pop      {r4, pc}                 ; 020FD87C 1080bde8
.loc_020FD880:
	mov      r0, #1                   ; 020FD880 0100a0e3
	bl       Sub_020FD8A0             ; 020FD884 050000eb
	ldr      r0, [pc, #8]             ; 020FD888 08009fe5
	mov      r1, #0x8c0               ; 020FD88C 231da0e3
	str      r1, [r0, #0xfc]          ; 020FD890 fc1080e5
	pop      {r4, pc}                 ; 020FD894 1080bde8
	.word    0x0223B824          ; 020FD898
	.word    0x000007EE          ; 020FD89C


Sub_020FD8A0::
; General logic (not yet identified)
; arm at 0x020FD8A0, 0x160 bytes
; calls: ScreenEffectIsIdle, Gx3d_02079980, Sub_020FD058, ScreenEffectStart, ObjFlagsClear, Sub_020F60A0, Sub_020B7F50, Sub_020892D0 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020FD8A0 f0472de9
	sub      sp, sp, #8               ; 020FD8A4 08d04de2
	mov      r5, #0                   ; 020FD8A8 0050a0e3
	mov      r4, r0                   ; 020FD8AC 0040a0e1
	mov      r0, r5                   ; 020FD8B0 0500a0e1
	mov      r7, #1                   ; 020FD8B4 0170a0e3
	bl       ScreenEffectIsIdle       ; 020FD8B8 18f0fdeb
	cmp      r0, #0                   ; 020FD8BC 000050e3
	bne      .loc_020FD8CC            ; 020FD8C0 0100001a
	mov      r0, r5                   ; 020FD8C4 0500a0e1
	bl       Gx3d_02079980            ; 020FD8C8 2cf0fdeb
.loc_020FD8CC:
	mov      r0, r7                   ; 020FD8CC 0700a0e1
	bl       ScreenEffectIsIdle       ; 020FD8D0 12f0fdeb
	cmp      r0, #0                   ; 020FD8D4 000050e3
	bne      .loc_020FD8E4            ; 020FD8D8 0100001a
	mov      r0, r7                   ; 020FD8DC 0700a0e1
	bl       Gx3d_02079980            ; 020FD8E0 26f0fdeb
.loc_020FD8E4:
	cmp      r4, #0                   ; 020FD8E4 000054e3
	bne      .loc_020FD8F4            ; 020FD8E8 0100001a
	bl       Sub_020FD058             ; 020FD8EC d9fdffeb
	b        .loc_020FD920            ; 020FD8F0 0a0000ea
.loc_020FD8F4:
	mov      r4, #0x78                ; 020FD8F4 7840a0e3
	mov      r0, r5                   ; 020FD8F8 0500a0e1
	mov      r1, r5                   ; 020FD8FC 0510a0e1
	mov      r2, r7                   ; 020FD900 0720a0e1
	mov      r3, r4                   ; 020FD904 0430a0e1
	bl       ScreenEffectStart        ; 020FD908 b7effdeb
	mov      r0, r7                   ; 020FD90C 0700a0e1
	mov      r1, r5                   ; 020FD910 0510a0e1
	mov      r2, r7                   ; 020FD914 0720a0e1
	mov      r3, r4                   ; 020FD918 0430a0e1
	bl       ScreenEffectStart        ; 020FD91C b2effdeb
.loc_020FD920:
	ldr      r5, [pc, #0x210]         ; 020FD920 10529fe5
	mov      r4, #2                   ; 020FD924 0240a0e3
	ldr      r0, [r5, #0xc]           ; 020FD928 0c0095e5
	mov      r1, r4                   ; 020FD92C 0410a0e1
	bl       ObjFlagsClear            ; 020FD930 dd1dfeeb
	mov      r8, #0                   ; 020FD934 0080a0e3
	mov      r0, r8                   ; 020FD938 0800a0e1
	bl       Sub_020F60A0             ; 020FD93C d7e1ffeb
	mov      r1, #0x15                ; 020FD940 1510a0e3
	sub      r6, r1, #0x16            ; 020FD944 166041e2
	str      r8, [sp]                 ; 020FD948 00808de5
	str      r1, [sp, #4]             ; 020FD94C 04108de5
	mov      r1, r6                   ; 020FD950 0610a0e1
	mov      r2, r6                   ; 020FD954 0620a0e1
	mov      r3, r6                   ; 020FD958 0630a0e1
	bl       Sub_020B7F50             ; 020FD95C 7be9feeb
	ldr      r0, [r5, #0x60]          ; 020FD960 600095e5
	bl       Sub_020892D0             ; 020FD964 592efeeb
	mov      r0, #0xe                 ; 020FD968 0e00a0e3
	bl       Sub_020F607C             ; 020FD96C c2e1ffeb
	mov      r1, r0                   ; 020FD970 0010a0e1
	ldr      r0, [r5, #0xf0]          ; 020FD974 f00095e5
	bl       MsgGetString             ; 020FD978 bb9ffeeb
	ldr      sl, [r5, #0x60]          ; 020FD97C 60a095e5
	mov      sb, #0x30                ; 020FD980 3090a0e3
	str      r6, [sp]                 ; 020FD984 00608de5
	str      r0, [sp, #4]             ; 020FD988 04008de5
	mov      r1, r8                   ; 020FD98C 0810a0e1
	mov      r0, sl                   ; 020FD990 0a00a0e1
	mov      r2, sb                   ; 020FD994 0920a0e1
	mov      r3, r8                   ; 020FD998 0830a0e1
	bl       Sub_0208927C             ; 020FD99C 362efeeb
	mov      r0, sl                   ; 020FD9A0 0a00a0e1
	bl       Sub_020892A4             ; 020FD9A4 3e2efeeb
	sub      sb, sb, #0x60            ; 020FD9A8 609049e2
	mov      r0, r8                   ; 020FD9AC 0800a0e1
	mov      r1, r8                   ; 020FD9B0 0810a0e1
	mov      r2, r8                   ; 020FD9B4 0820a0e1
	mov      r3, sb                   ; 020FD9B8 0930a0e1
	bl       Sub_0207FB50             ; 020FD9BC 6308feeb
	mov      r3, sb                   ; 020FD9C0 0930a0e1
	mov      r0, r8                   ; 020FD9C4 0800a0e1
	mov      r1, r7                   ; 020FD9C8 0710a0e1
	mov      r2, r8                   ; 020FD9CC 0820a0e1
	bl       Sub_0207FB50             ; 020FD9D0 5e08feeb
	mov      r0, r7                   ; 020FD9D4 0700a0e1
	mov      r1, r7                   ; 020FD9D8 0710a0e1
	mov      r2, r8                   ; 020FD9DC 0820a0e1
	mov      r3, r8                   ; 020FD9E0 0830a0e1
	bl       Sub_0207FB50             ; 020FD9E4 5908feeb
	mov      r0, r7                   ; 020FD9E8 0700a0e1
	mov      r1, r4                   ; 020FD9EC 0410a0e1
	mov      r2, r8                   ; 020FD9F0 0820a0e1
	mov      r3, r8                   ; 020FD9F4 0830a0e1
	bl       Sub_0207FB50             ; 020FD9F8 5408feeb
	mov      r7, #1                   ; 020FD9FC 0170a0e3


Sub_020FDA00::
; General logic (not yet identified)
; arm at 0x020FDA00, 0x64 bytes
; calls: ObjFlagsClear, Sub_02084F88, Sub_02084F60, Sub_020FDA00
; called from 1 known site(s)
	.arm
	add      r0, r5, r8, lsl #2       ; 020FDA00 080185e0
	ldr      r0, [r0, #0x48]          ; 020FDA04 480090e5
	mov      r1, r4                   ; 020FDA08 0410a0e1
	bl       ObjFlagsClear            ; 020FDA0C a61dfeeb
	add      r0, r5, r8, lsl #2       ; 020FDA10 080185e0
	ldr      r0, [r0, #0x48]          ; 020FDA14 480090e5
	mov      r1, r7                   ; 020FDA18 0710a0e1
	bl       ObjFlagsClear            ; 020FDA1C a21dfeeb
	add      r0, r5, r8, lsl #2       ; 020FDA20 080185e0
	ldr      r0, [r0, #0x48]          ; 020FDA24 480090e5
	mov      r1, r6                   ; 020FDA28 0610a0e1
	bl       Sub_02084F88             ; 020FDA2C 551dfeeb
	add      r2, r5, r8, lsl #2       ; 020FDA30 082185e0
	mov      r1, r0                   ; 020FDA34 0010a0e1
	ldr      r0, [r2, #0x48]          ; 020FDA38 480092e5
	bl       Sub_02084F60             ; 020FDA3C 471dfeeb
	add      r0, r8, #1               ; 020FDA40 010088e2
	lsl      r0, r0, #0x10            ; 020FDA44 0008a0e1
	asr      r8, r0, #0x10            ; 020FDA48 4088a0e1
	cmp      r8, #2                   ; 020FDA4C 020058e3
	blt      Sub_020FDA00             ; 020FDA50 eaffffba
	ldr      r6, [pc, #0xdc]          ; 020FDA54 dc609fe5
	mov      r8, #0                   ; 020FDA58 0080a0e3
	mov      r5, #2                   ; 020FDA5C 0250a0e3
	mvn      r4, #0                   ; 020FDA60 0040e0e3


Sub_020FDA64::
; General logic (not yet identified)
; arm at 0x020FDA64, 0x64 bytes
; calls: ObjFlagsClear, Sub_02084F88, Sub_02084F60, Sub_020FDA64
; called from 1 known site(s)
	.arm
	add      r0, r6, r8, lsl #2       ; 020FDA64 080186e0
	ldr      r0, [r0, #0x2c]          ; 020FDA68 2c0090e5
	mov      r1, r5                   ; 020FDA6C 0510a0e1
	bl       ObjFlagsClear            ; 020FDA70 8d1dfeeb
	add      r0, r6, r8, lsl #2       ; 020FDA74 080186e0
	ldr      r0, [r0, #0x2c]          ; 020FDA78 2c0090e5
	mov      r1, r7                   ; 020FDA7C 0710a0e1
	bl       ObjFlagsClear            ; 020FDA80 891dfeeb
	add      r0, r6, r8, lsl #2       ; 020FDA84 080186e0
	ldr      r0, [r0, #0x2c]          ; 020FDA88 2c0090e5
	mov      r1, r4                   ; 020FDA8C 0410a0e1
	bl       Sub_02084F88             ; 020FDA90 3c1dfeeb
	add      r2, r6, r8, lsl #2       ; 020FDA94 082186e0
	mov      r1, r0                   ; 020FDA98 0010a0e1
	ldr      r0, [r2, #0x2c]          ; 020FDA9C 2c0092e5
	bl       Sub_02084F60             ; 020FDAA0 2e1dfeeb
	add      r0, r8, #1               ; 020FDAA4 010088e2
	lsl      r0, r0, #0x10            ; 020FDAA8 0008a0e1
	asr      r8, r0, #0x10            ; 020FDAAC 4088a0e1
	cmp      r8, #4                   ; 020FDAB0 040058e3
	blt      Sub_020FDA64             ; 020FDAB4 eaffffba
	ldr      r6, [pc, #0x78]          ; 020FDAB8 78609fe5
	mov      r8, #0                   ; 020FDABC 0080a0e3
	mov      r5, #2                   ; 020FDAC0 0250a0e3
	mvn      r4, #0                   ; 020FDAC4 0040e0e3


Sub_020FDAC8::
; General logic (not yet identified)
; arm at 0x020FDAC8, 0x78 bytes
; calls: ObjFlagsClear, Sub_02084F88, Sub_02084F60, Sub_020FDAC8, Sub_020B8A78
; called from 1 known site(s)
	.arm
	add      r0, r6, r8, lsl #2       ; 020FDAC8 080186e0
	ldr      r0, [r0, #0x3c]          ; 020FDACC 3c0090e5
	mov      r1, r5                   ; 020FDAD0 0510a0e1
	bl       ObjFlagsClear            ; 020FDAD4 741dfeeb
	add      r0, r6, r8, lsl #2       ; 020FDAD8 080186e0
	ldr      r0, [r0, #0x3c]          ; 020FDADC 3c0090e5
	mov      r1, r7                   ; 020FDAE0 0710a0e1
	bl       ObjFlagsClear            ; 020FDAE4 701dfeeb
	add      r0, r6, r8, lsl #2       ; 020FDAE8 080186e0
	ldr      r0, [r0, #0x3c]          ; 020FDAEC 3c0090e5
	mov      r1, r4                   ; 020FDAF0 0410a0e1
	bl       Sub_02084F88             ; 020FDAF4 231dfeeb
	add      r2, r6, r8, lsl #2       ; 020FDAF8 082186e0
	mov      r1, r0                   ; 020FDAFC 0010a0e1
	ldr      r0, [r2, #0x3c]          ; 020FDB00 3c0092e5
	bl       Sub_02084F60             ; 020FDB04 151dfeeb
	add      r0, r8, #1               ; 020FDB08 010088e2
	lsl      r0, r0, #0x10            ; 020FDB0C 0008a0e1
	asr      r8, r0, #0x10            ; 020FDB10 4088a0e1
	cmp      r8, #3                   ; 020FDB14 030058e3
	blt      Sub_020FDAC8             ; 020FDB18 eaffffba
	ldr      r0, [pc, #0x18]          ; 020FDB1C 18009fe5
	mov      r3, r4                   ; 020FDB20 0430a0e1
	mov      r1, #0x78                ; 020FDB24 7810a0e3
	mov      r2, #0                   ; 020FDB28 0020a0e3
	bl       Sub_020B8A78             ; 020FDB2C d1ebfeeb
	add      sp, sp, #8               ; 020FDB30 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FDB34 f087bde8
	.word    0x0223B824          ; 020FDB38
	.word    0x0223B908          ; 020FDB3C


Sub_020FDB40::
; General logic (not yet identified)
; arm at 0x020FDB40, 0x64 bytes
; calls: TaskCreate, Sub_020FDBB0, Sub_020FDE98
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020FDB40 10402de9
	; func pointer
	ldr      r0, [pc, #0x30]          ; 020FDB44 30009fe5
	mov      r1, #0x200               ; 020FDB48 021ca0e3
	bl       TaskCreate               ; 020FDB4C 36edfdeb
	mov      r4, r0                   ; 020FDB50 0040a0e1
	; func pointer
	ldr      r0, [pc, #0x24]          ; 020FDB54 24009fe5
	ldr      r1, [pc, #0x24]          ; 020FDB58 24109fe5
	str      r0, [r4, #0x10]          ; 020FDB5C 100084e5
	ldr      r2, [r4, #0x14]          ; 020FDB60 142094e5
	mov      r0, #0                   ; 020FDB64 0000a0e3
	str      r2, [r1]                 ; 020FDB68 002081e5
	bl       Sub_020FDBB0             ; 020FDB6C 0f0000eb
	mov      r0, r4                   ; 020FDB70 0400a0e1
	bl       Sub_020FDE98             ; 020FDB74 c70000eb
	pop      {r4, pc}                 ; 020FDB78 1080bde8
	; func pointer -> Sub_020FDD3C
	.word    0x020FDD3C          ; 020FDB7C
	; func pointer -> Sub_020FDDE0
	.word    0x020FDDE0          ; 020FDB80
	.word    0x0223B958          ; 020FDB84
	.word    0xE59F0010          ; 020FDB88
	.word    0xE5900000          ; 020FDB8C
	.word    0xE3500000          ; 020FDB90
	.word    0x03A00001          ; 020FDB94
	.word    0x13A00000          ; 020FDB98
	.word    0xE12FFF1E          ; 020FDB9C
	.word    0x0223B958          ; 020FDBA0


Thunk_020FDBA4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020FDBA4, 0xC bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc]                 ; 020FDBA4 00009fe5
	bx       lr                       ; 020FDBA8 1eff2fe1
	.word    0x0223B974          ; 020FDBAC


Sub_020FDBB0::
; Contains a loop
; arm at 0x020FDBB0, 0x18C bytes
; calls: Sub_020BAAD0, Sub_020BAA78, Sub_020FE198
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020FDBB0 f0432de9
	sub      sp, sp, #0xcc            ; 020FDBB4 ccd04de2
	ldr      r8, [pc, #0x164]         ; 020FDBB8 64819fe5
	mov      r0, #0                   ; 020FDBBC 0000a0e3
	str      r0, [r8, #0x18]          ; 020FDBC0 180088e5
	str      r0, [r8, #0x1c]          ; 020FDBC4 1c0088e5
	strh     r0, [r8, #0x20]          ; 020FDBC8 b002c8e1
	str      r0, [r8, #0x24]          ; 020FDBCC 240088e5
	sub      r6, r0, #1               ; 020FDBD0 016040e2
	str      r6, [r8, #0x28]          ; 020FDBD4 286088e5
	strh     r0, [r8, #8]             ; 020FDBD8 b800c8e1
	strh     r0, [r8, #0xa]           ; 020FDBDC ba00c8e1
	sub      r1, r0, #2               ; 020FDBE0 021040e2
	str      r1, [r8]                 ; 020FDBE4 001088e5
	str      r1, [r8, #4]             ; 020FDBE8 041088e5
	strh     r6, [r8, #0xc]           ; 020FDBEC bc60c8e1
	strh     r6, [r8, #0xe]           ; 020FDBF0 be60c8e1
	ldr      r5, [pc, #0x12c]         ; 020FDBF4 2c519fe5
	ldr      r4, [pc, #0x12c]         ; 020FDBF8 2c419fe5
	strh     r5, [r8, #0x10]          ; 020FDBFC b051c8e1
	ldr      r3, [pc, #0x128]         ; 020FDC00 28319fe5
	ldr      r2, [pc, #0x128]         ; 020FDC04 28219fe5
	ldr      r1, [pc, #0x128]         ; 020FDC08 28119fe5
	strh     r5, [r8, #0x12]          ; 020FDC0C b251c8e1
	sub      r7, sp, #0xc             ; 020FDC10 0c704de2
	mov      sb, #1                   ; 020FDC14 0190a0e3
	mov      lr, #2                   ; 020FDC18 02e0a0e3
	mov      ip, #0x46                ; 020FDC1C 46c0a0e3
	strh     r0, [r8, #0x14]          ; 020FDC20 b401c8e1
	str      r4, [sp, #0x80]          ; 020FDC24 80408de5
	add      r6, sp, #0x60            ; 020FDC28 60608de2
	mov      r5, r7                   ; 020FDC2C 0750a0e1
	strh     r0, [r8, #0x16]          ; 020FDC30 b601c8e1
	str      sb, [sp, #0x60]          ; 020FDC34 60908de5
	str      lr, [sp, #0x64]          ; 020FDC38 64e08de5
	str      r0, [sp, #0x68]          ; 020FDC3C 68008de5
	str      r0, [sp, #0x6c]          ; 020FDC40 6c008de5
	str      r0, [sp, #0x70]          ; 020FDC44 70008de5
	str      ip, [sp, #0x74]          ; 020FDC48 74c08de5
	strh     r0, [sp, #0x78]          ; 020FDC4C b807cde1
	strh     r0, [sp, #0x7a]          ; 020FDC50 ba07cde1
	str      r8, [sp, #0x7c]          ; 020FDC54 7c808de5
	str      r3, [sp, #0x84]          ; 020FDC58 84308de5
	str      r2, [sp, #0x88]          ; 020FDC5C 88208de5
	str      r1, [sp, #0x8c]          ; 020FDC60 8c108de5
	mov      r4, #6                   ; 020FDC64 0640a0e3
.loc_020FDC68:
	ldm      r6!, {r0, r1, r2, r3}    ; 020FDC68 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 020FDC6C 0f00a5e8
	subs     r4, r4, #1               ; 020FDC70 014054e2
	bne      .loc_020FDC68            ; 020FDC74 fbffff1a
	mov      r4, #0                   ; 020FDC78 0040a0e3
	ldm      r6, {r0, r1, r2}         ; 020FDC7C 070096e8
	stm      r5, {r0, r1, r2}         ; 020FDC80 070085e8
	mov      r0, r4                   ; 020FDC84 0400a0e1
	ldm      r7, {r1, r2, r3}         ; 020FDC88 0e0097e8
	bl       Sub_020BAAD0             ; 020FDC8C 8ff3feeb
	ldr      r6, [pc, #0x8c]          ; 020FDC90 8c609fe5
	ldr      r3, [pc, #0x90]          ; 020FDC94 90309fe5
	ldr      r2, [pc, #0x90]          ; 020FDC98 90209fe5
	ldr      r1, [pc, #0x90]          ; 020FDC9C 90109fe5
	ldr      r0, [pc, #0x90]          ; 020FDCA0 90009fe5
	sub      r5, sp, #0xc             ; 020FDCA4 0c504de2
	mov      r8, #2                   ; 020FDCA8 0280a0e3
	mov      r7, #0x47                ; 020FDCAC 4770a0e3
	add      lr, sp, #0x60            ; 020FDCB0 60e08de2
	mov      ip, r5                   ; 020FDCB4 05c0a0e1
	str      r8, [sp, #0x64]          ; 020FDCB8 64808de5
	str      r4, [sp, #0x60]          ; 020FDCBC 60408de5
	str      r4, [sp, #0x68]          ; 020FDCC0 68408de5
	str      r4, [sp, #0x6c]          ; 020FDCC4 6c408de5
	str      r4, [sp, #0x70]          ; 020FDCC8 70408de5
	str      r7, [sp, #0x74]          ; 020FDCCC 74708de5
	strh     r4, [sp, #0x78]          ; 020FDCD0 b847cde1
	strh     r4, [sp, #0x7a]          ; 020FDCD4 ba47cde1
	str      r6, [sp, #0x7c]          ; 020FDCD8 7c608de5
	str      r3, [sp, #0x80]          ; 020FDCDC 80308de5
	str      r2, [sp, #0x84]          ; 020FDCE0 84208de5
	str      r1, [sp, #0x88]          ; 020FDCE4 88108de5
	str      r0, [sp, #0x8c]          ; 020FDCE8 8c008de5
	mov      r4, #6                   ; 020FDCEC 0640a0e3
.loc_020FDCF0:
	ldm      lr!, {r0, r1, r2, r3}    ; 020FDCF0 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 020FDCF4 0f00ace8
	subs     r4, r4, #1               ; 020FDCF8 014054e2
	bne      .loc_020FDCF0            ; 020FDCFC fbffff1a
	ldm      lr, {r0, r1, r2}         ; 020FDD00 07009ee8
	stm      ip, {r0, r1, r2}         ; 020FDD04 07008ce8
	mov      r0, #1                   ; 020FDD08 0100a0e3
	ldm      r5, {r1, r2, r3}         ; 020FDD0C 0e0095e8
	bl       Sub_020BAAD0             ; 020FDD10 6ef3feeb
	bl       Sub_020BAA78             ; 020FDD14 57f3feeb
	bl       Sub_020FE198             ; 020FDD18 1e0100eb
	add      sp, sp, #0xcc            ; 020FDD1C ccd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020FDD20 f083bde8
	.word    0x0223B95C          ; 020FDD24
	.word    0x00002009          ; 020FDD28
	.word    0x0223B96C          ; 020FDD2C
	.word    0x0223B964          ; 020FDD30
	.word    0x0223B968          ; 020FDD34
	.word    0x0223B970          ; 020FDD38


Sub_020FDD3C::
; General logic (not yet identified)
; arm at 0x020FDD3C, 0xA4 bytes
; calls: Sub_020FDEC4, Thunk_02104078, Sub_020BAAB4, TaskFindById, Sub_02079118, TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020FDD3C 10402de9
	bl       Sub_020FDEC4             ; 020FDD40 5f0000eb
	ldr      r4, [pc, #0x8c]          ; 020FDD44 8c409fe5
	ldr      r0, [r4, #0x18]          ; 020FDD48 180094e5
	tst      r0, #1                   ; 020FDD4C 010010e3
	bne      .loc_020FDD78            ; 020FDD50 0800001a
	tst      r0, #4                   ; 020FDD54 040010e3
	beq      .loc_020FDD78            ; 020FDD58 0600000a
	bl       Thunk_02104078           ; 020FDD5C c51800eb
	cmp      r0, #1                   ; 020FDD60 010050e3
	ldreq    r1, [r4, #0x18]          ; 020FDD64 18109405
	moveq    r0, #0xc8                ; 020FDD68 c800a003
	orreq    r1, r1, #1               ; 020FDD6C 01108103
	streq    r1, [r4, #0x18]          ; 020FDD70 18108405
	streq    r0, [r4, #0x1c]          ; 020FDD74 1c008405
.loc_020FDD78:
	ldr      r4, [pc, #0x58]          ; 020FDD78 58409fe5
	ldr      r0, [r4, #0x18]          ; 020FDD7C 180094e5
	tst      r0, #2                   ; 020FDD80 020010e3
	bne      .loc_020FDDA4            ; 020FDD84 0600001a
	bl       #0x2266fa8               ; 020FDD88 86a405eb
	cmp      r0, #0                   ; 020FDD8C 000050e3
	movne    r0, #0x7d0               ; 020FDD90 7d0ea013
	strne    r0, [r4, #0x1c]          ; 020FDD94 1c008415
	ldrne    r0, [r4, #0x18]          ; 020FDD98 18009415
	orrne    r0, r0, #2               ; 020FDD9C 02008013
	strne    r0, [r4, #0x18]          ; 020FDDA0 18008415
.loc_020FDDA4:
	bl       Sub_020BAAB4             ; 020FDDA4 42f3feeb
	cmp      r0, #1                   ; 020FDDA8 010050e3
	popne    {r4, pc}                 ; 020FDDAC 1080bd18
	ldr      r0, [pc, #0x24]          ; 020FDDB0 24009fe5
	ldr      r0, [r0]                 ; 020FDDB4 000090e5
	cmp      r0, #0                   ; 020FDDB8 000050e3
	beq      .loc_020FDDCC            ; 020FDDBC 0200000a
	bl       TaskFindById             ; 020FDDC0 e5ecfdeb
	bl       Sub_02079118             ; 020FDDC4 d3ecfdeb
	pop      {r4, pc}                 ; 020FDDC8 1080bde8
.loc_020FDDCC:
	bl       TaskGetCurrent           ; 020FDDCC dbecfdeb
	bl       Sub_02079118             ; 020FDDD0 d0ecfdeb
	pop      {r4, pc}                 ; 020FDDD4 1080bde8
	.word    0x0223B95C          ; 020FDDD8
	.word    0x0223B958          ; 020FDDDC


Sub_020FDDE0::
; General logic (not yet identified)
; arm at 0x020FDDE0, 0x80 bytes
; calls: Sub_020FDEB0, Sub_02104128
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020FDDE0 08402de9
	bl       Sub_020FDEB0             ; 020FDDE4 310000eb
	bl       Sub_02104128             ; 020FDDE8 ce1800eb
	ldr      r0, [pc, #8]             ; 020FDDEC 08009fe5
	mov      r1, #0                   ; 020FDDF0 0010a0e3
	str      r1, [r0]                 ; 020FDDF4 001080e5
	pop      {r3, pc}                 ; 020FDDF8 0880bde8
	.word    0x0223B958          ; 020FDDFC
	.word    0xE3510FFA          ; 020FDE00
	.word    0x059F104C          ; 020FDE04
	.word    0x05912018          ; 020FDE08
	.word    0x03822020          ; 020FDE0C
	.word    0x05812018          ; 020FDE10
	.word    0x0A00000C          ; 020FDE14
	.word    0xE59F203C          ; 020FDE18
	.word    0xE1510002          ; 020FDE1C
	.word    0x059F1030          ; 020FDE20
	.word    0x05912018          ; 020FDE24
	.word    0x03822040          ; 020FDE28
	.word    0x05812018          ; 020FDE2C
	.word    0x0A000005          ; 020FDE30
	.word    0xE2822001          ; 020FDE34
	.word    0xE1510002          ; 020FDE38
	.word    0x059F1014          ; 020FDE3C
	.word    0x05912018          ; 020FDE40
	.word    0x03822080          ; 020FDE44
	.word    0x05812018          ; 020FDE48
	.word    0xE59F1004          ; 020FDE4C
	.word    0xE5810028          ; 020FDE50
	.word    0xE12FFF1E          ; 020FDE54
	.word    0x0223B95C          ; 020FDE58
	.word    0x000003E9          ; 020FDE5C


Sub_020FDE60::
; Leaf function (calls nothing)
; arm at 0x020FDE60, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020FDE60 38402de9
	ldr      r4, [pc, #0x28]          ; 020FDE64 28409fe5
	mvn      r5, #0                   ; 020FDE68 0050e0e3
	ldr      r0, [r4, #0x28]          ; 020FDE6C 280094e5
	cmp      r0, r5                   ; 020FDE70 050050e1
	popeq    {r3, r4, r5, pc}         ; 020FDE74 3880bd08
	bl       #0x2266f0c               ; 020FDE78 23a405eb
	cmp      r0, #0                   ; 020FDE7C 000050e3
	popne    {r3, r4, r5, pc}         ; 020FDE80 3880bd18
	ldr      r0, [r4, #0x28]          ; 020FDE84 280094e5
	bl       #0x2266f44               ; 020FDE88 2da405eb
	str      r5, [r4, #0x28]          ; 020FDE8C 285084e5
	pop      {r3, r4, r5, pc}         ; 020FDE90 3880bde8
	.word    0x0223B95C          ; 020FDE94


Sub_020FDE98::
; Leaf function (calls nothing)
; arm at 0x020FDE98, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, r0                   ; 020FDE98 0010a0e1
	; ptr 0x020FDE00
	ldr      r0, [pc, #4]             ; 020FDE9C 04009fe5
	ldr      ip, [pc, #4]             ; 020FDEA0 04c09fe5
	bx       ip                       ; 020FDEA4 1cff2fe1
	.word    0x020FDE00          ; 020FDEA8
	.word    0x02266F80          ; 020FDEAC


Sub_020FDEB0::
; Leaf function (calls nothing)
; arm at 0x020FDEB0, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #0                   ; 020FDEB0 0000a0e3
	ldr      ip, [pc, #4]             ; 020FDEB4 04c09fe5
	mov      r1, r0                   ; 020FDEB8 0010a0e1
	bx       ip                       ; 020FDEBC 1cff2fe1
	.word    0x02266F80          ; 020FDEC0


Sub_020FDEC4::
; General logic (not yet identified)
; arm at 0x020FDEC4, 0x2AC bytes
; calls: Sub_020FDE60, Sub_02103F4C, Thunk_020FE1D4, Sub_0209AB68, Thunk_0209AB34, Thunk_020FE1E0, Sub_0210416C, Sub_020B8A78 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020FDEC4 78402de9
	sub      sp, sp, #4               ; 020FDEC8 04d04de2
	ldr      r6, [pc, #0x27c]         ; 020FDECC 7c629fe5
	mov      r4, #0                   ; 020FDED0 0040a0e3
	bl       Sub_020FDE60             ; 020FDED4 e1ffffeb
	ldr      r5, [pc, #0x274]         ; 020FDED8 74529fe5
	ldr      r1, [r5, #0x1c]          ; 020FDEDC 1c1095e5
	cmp      r1, #0xdc                ; 020FDEE0 dc0051e3
	bgt      .loc_020FDF38            ; 020FDEE4 130000ca
	bge      .loc_020FE098            ; 020FDEE8 6a0000aa
	cmp      r1, #0xa                 ; 020FDEEC 0a0051e3
	bgt      .loc_020FDF14            ; 020FDEF0 070000ca
	bge      .loc_020FDF88            ; 020FDEF4 230000aa
	cmp      r1, #0                   ; 020FDEF8 000051e3
	moveq    r0, #0xa                 ; 020FDEFC 0a00a003
	streq    r0, [r5, #0x1c]          ; 020FDF00 1c008505
	strheq   r4, [r5, #0x20]          ; 020FDF04 b042c501
	add      sp, sp, #4               ; 020FDF08 04d08de2
	streq    r4, [r5, #0x24]          ; 020FDF0C 24408505
	pop      {r3, r4, r5, r6, pc}     ; 020FDF10 7880bde8
.loc_020FDF14:
	cmp      r1, #0xc8                ; 020FDF14 c80051e3
	bgt      .loc_020FDF28            ; 020FDF18 020000ca
	beq      .loc_020FDFE4            ; 020FDF1C 3000000a
	add      sp, sp, #4               ; 020FDF20 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FDF24 7880bde8
.loc_020FDF28:
	cmp      r1, #0xd2                ; 020FDF28 d20051e3
	beq      .loc_020FE038            ; 020FDF2C 4100000a
	add      sp, sp, #4               ; 020FDF30 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FDF34 7880bde8
.loc_020FDF38:
	cmp      r1, #0x7d0               ; 020FDF38 7d0e51e3
	bgt      .loc_020FDF6C            ; 020FDF3C 0a0000ca
	bge      .loc_020FE114            ; 020FDF40 730000aa
	cmp      r1, #0x258               ; 020FDF44 960f51e3
	bgt      .loc_020FDF58            ; 020FDF48 020000ca
	beq      .loc_020FE0B4            ; 020FDF4C 5800000a
	add      sp, sp, #4               ; 020FDF50 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FDF54 7880bde8
.loc_020FDF58:
	ldr      r0, [pc, #0x1f8]         ; 020FDF58 f8019fe5
	cmp      r1, r0                   ; 020FDF5C 000051e1
	beq      .loc_020FE0D0            ; 020FDF60 5a00000a
	add      sp, sp, #4               ; 020FDF64 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FDF68 7880bde8
.loc_020FDF6C:
	ldr      r0, [pc, #0x1e8]         ; 020FDF6C e8019fe5
	cmp      r1, r0                   ; 020FDF70 000051e1
	addgt    sp, sp, #4               ; 020FDF74 04d08dc2
	popgt    {r3, r4, r5, r6, pc}     ; 020FDF78 7880bdc8
	beq      .loc_020FE13C            ; 020FDF7C 6e00000a
	add      sp, sp, #4               ; 020FDF80 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FDF84 7880bde8
.loc_020FDF88:
	ldr      r0, [pc, #0x1d0]         ; 020FDF88 d0019fe5
	mov      r1, r4                   ; 020FDF8C 0410a0e1
	str      r0, [sp]                 ; 020FDF90 00008de5
	ldr      r3, [pc, #0x1c8]         ; 020FDF94 c8319fe5
	mov      r2, r1                   ; 020FDF98 0120a0e1
	mov      r0, #0x3e8               ; 020FDF9C fa0fa0e3
	bl       Sub_02103F4C             ; 020FDFA0 e91700eb
	ldrsh    r0, [r5, #0x20]          ; 020FDFA4 f002d5e1
	cmp      r0, r6                   ; 020FDFA8 060050e1
	addne    sp, sp, #4               ; 020FDFAC 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 020FDFB0 7880bd18
	ldr      r0, [r5, #0x18]          ; 020FDFB4 180095e5
	tst      r0, #0x20                ; 020FDFB8 200010e3
	addeq    sp, sp, #4               ; 020FDFBC 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 020FDFC0 7880bd08
	mov      r0, #0xc8                ; 020FDFC4 c800a0e3
	str      r0, [r5, #0x1c]          ; 020FDFC8 1c0085e5
	bl       Thunk_020FE1D4           ; 020FDFCC 800000eb
	ldr      r0, [r5, #0x18]          ; 020FDFD0 180095e5
	add      sp, sp, #4               ; 020FDFD4 04d08de2
	orr      r0, r0, #4               ; 020FDFD8 040080e3
	str      r0, [r5, #0x18]          ; 020FDFDC 180085e5
	pop      {r3, r4, r5, r6, pc}     ; 020FDFE0 7880bde8
.loc_020FDFE4:
	ldr      r0, [r5, #0x18]          ; 020FDFE4 180095e5
	tst      r0, #1                   ; 020FDFE8 010010e3
	addeq    sp, sp, #4               ; 020FDFEC 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 020FDFF0 7880bd08
	bl       Sub_0209AB68             ; 020FDFF4 db72feeb
	cmp      r0, #1                   ; 020FDFF8 010050e3
	beq      .loc_020FE00C            ; 020FDFFC 0200000a
	bl       Thunk_0209AB34           ; 020FE000 cb72feeb
	add      sp, sp, #4               ; 020FE004 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FE008 7880bde8
.loc_020FE00C:
	mov      r0, #0xd2                ; 020FE00C d200a0e3
	str      r0, [r5, #0x1c]          ; 020FE010 1c0085e5
	strh     r4, [r5, #0x20]          ; 020FE014 b042c5e1
	str      r4, [r5, #0x24]          ; 020FE018 244085e5
	bl       Thunk_020FE1E0           ; 020FE01C 6f0000eb
	mov      r1, r4                   ; 020FE020 0410a0e1
	mov      r2, r4                   ; 020FE024 0420a0e1
	mov      r0, #1                   ; 020FE028 0100a0e3
	bl       Sub_0210416C             ; 020FE02C 4e1800eb
	add      sp, sp, #4               ; 020FE030 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FE034 7880bde8
.loc_020FE038:
	ldr      ip, [pc, #0x120]         ; 020FE038 20c19fe5
	ldr      r0, [pc, #0x124]         ; 020FE03C 24019fe5
	ldr      r3, [pc, #0x11c]         ; 020FE040 1c319fe5
	mov      r1, r4                   ; 020FE044 0410a0e1
	mov      r2, r4                   ; 020FE048 0420a0e1
	str      ip, [sp]                 ; 020FE04C 00c08de5
	bl       Sub_02103F4C             ; 020FE050 bd1700eb
	ldrsh    r0, [r5, #0x20]          ; 020FE054 f002d5e1
	cmp      r0, r6                   ; 020FE058 060050e1
	addne    sp, sp, #4               ; 020FE05C 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 020FE060 7880bd18
	ldr      r0, [r5, #0x18]          ; 020FE064 180095e5
	tst      r0, #0x40                ; 020FE068 400010e3
	addeq    sp, sp, #4               ; 020FE06C 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 020FE070 7880bd08
	mov      r1, #0x78                ; 020FE074 7810a0e3
	mov      r6, #0xdc                ; 020FE078 dc60a0e3
	ldr      r0, [pc, #0xe8]          ; 020FE07C e8009fe5
	mov      r2, r4                   ; 020FE080 0420a0e1
	sub      r3, r1, #0x79            ; 020FE084 793041e2
	str      r6, [r5, #0x1c]          ; 020FE088 1c6085e5
	bl       Sub_020B8A78             ; 020FE08C 79eafeeb
	add      sp, sp, #4               ; 020FE090 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FE094 7880bde8
.loc_020FE098:
	ldr      r0, [pc, #0xcc]          ; 020FE098 cc009fe5
	bl       Sub_020B8A98             ; 020FE09C 7deafeeb
	cmp      r0, #1                   ; 020FE0A0 010050e3
	moveq    r0, #0x258               ; 020FE0A4 960fa003
	add      sp, sp, #4               ; 020FE0A8 04d08de2
	streq    r0, [r5, #0x1c]          ; 020FE0AC 1c008505
	pop      {r3, r4, r5, r6, pc}     ; 020FE0B0 7880bde8
.loc_020FE0B4:
	bl       Thunk_021041E8           ; 020FE0B4 4b1800eb
	ldr      r0, [pc, #0x98]          ; 020FE0B8 98009fe5
	add      sp, sp, #4               ; 020FE0BC 04d08de2
	str      r0, [r5, #0x1c]          ; 020FE0C0 1c0085e5
	strh     r4, [r5, #0x20]          ; 020FE0C4 b042c5e1
	str      r4, [r5, #0x24]          ; 020FE0C8 244085e5
	pop      {r3, r4, r5, r6, pc}     ; 020FE0CC 7880bde8
.loc_020FE0D0:
	ldr      r4, [pc, #0x88]          ; 020FE0D0 88409fe5
	mov      r1, #0                   ; 020FE0D4 0010a0e3
	ldr      r3, [pc, #0x84]          ; 020FE0D8 84309fe5
	mov      r2, r1                   ; 020FE0DC 0120a0e1
	str      r4, [sp]                 ; 020FE0E0 00408de5
	add      r0, r0, #0x188           ; 020FE0E4 620f80e2
	bl       Sub_02103F4C             ; 020FE0E8 971700eb
	ldrsh    r0, [r5, #0x20]          ; 020FE0EC f002d5e1
	cmp      r0, r6                   ; 020FE0F0 060050e1
	addne    sp, sp, #4               ; 020FE0F4 04d08d12
	popne    {r3, r4, r5, r6, pc}     ; 020FE0F8 7880bd18
	ldr      r0, [r5, #0x18]          ; 020FE0FC 180095e5
	add      sp, sp, #4               ; 020FE100 04d08de2
	tst      r0, #0x80                ; 020FE104 800010e3
	movne    r0, #0x7d0               ; 020FE108 7d0ea013
	strne    r0, [r5, #0x1c]          ; 020FE10C 1c008515
	pop      {r3, r4, r5, r6, pc}     ; 020FE110 7880bde8
.loc_020FE114:
	bl       Thunk_021041E8           ; 020FE114 331800eb
	bl       Sub_0209AB68             ; 020FE118 9272feeb
	cmp      r0, #1                   ; 020FE11C 010050e3
	ldreq    r0, [pc, #0x34]          ; 020FE120 34009f05
	addeq    sp, sp, #4               ; 020FE124 04d08d02
	streq    r0, [r5, #0x1c]          ; 020FE128 1c008505
	popeq    {r3, r4, r5, r6, pc}     ; 020FE12C 7880bd08
	bl       Thunk_0209AB34           ; 020FE130 7f72feeb
	add      sp, sp, #4               ; 020FE134 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FE138 7880bde8
.loc_020FE13C:
	str      r6, [r5, #0x1c]          ; 020FE13C 1c6085e5
	bl       Sub_020FE170             ; 020FE140 0a0000eb
	bl       Sub_020FE1EC             ; 020FE144 280000eb
	add      sp, sp, #4               ; 020FE148 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FE14C 7880bde8
	.word    0x00002710          ; 020FE150
	.word    0x0223B95C          ; 020FE154
	.word    0x00000262          ; 020FE158
	.word    0x000007D5          ; 020FE15C
	.word    0x0223B980          ; 020FE160
	.word    0x0223B97C          ; 020FE164
	.word    0x000003E9          ; 020FE168
	.word    0x0223B994          ; 020FE16C


Sub_020FE170::
; General logic (not yet identified)
; arm at 0x020FE170, 0x28 bytes
; calls: Sub_020BBAA8, Sub_020C8314
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020FE170 38402de9
	mov      r5, #1                   ; 020FE174 0150a0e3
	mov      r0, r5                   ; 020FE178 0500a0e1
	bl       Sub_020BBAA8             ; 020FE17C 49f6feeb
	mov      r4, r0                   ; 020FE180 0040a0e1
	bl       Sub_020C8314             ; 020FE184 6228ffeb
	ldr      r0, [r4, #0x8c]          ; 020FE188 8c0094e5
	sub      r1, r5, #2               ; 020FE18C 021045e2
	str      r1, [r0, #0x1d8]         ; 020FE190 d81180e5
	pop      {r3, r4, r5, pc}         ; 020FE194 3880bde8


Sub_020FE198::
; General logic (not yet identified)
; arm at 0x020FE198, 0x3C bytes
; calls: Sub_02104004, Sub_02104084, Sub_021040C4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020FE198 10402de9
	mov      r4, #0x90                ; 020FE19C 9040a0e3
	mov      r1, r4                   ; 020FE1A0 0410a0e1
	mov      r0, #4                   ; 020FE1A4 0400a0e3
	mov      r2, #0x4b0               ; 020FE1A8 4b2ea0e3
	bl       Sub_02104004             ; 020FE1AC 941700eb
	sub      r0, r4, #0x91            ; 020FE1B0 910044e2
	mov      r1, r0                   ; 020FE1B4 0010a0e1
	bl       Sub_02104084             ; 020FE1B8 b11700eb
	mov      r2, #1                   ; 020FE1BC 0120a0e3
	mov      r3, r2                   ; 020FE1C0 0230a0e1
	mov      r0, #0xa                 ; 020FE1C4 0a00a0e3
	mov      r1, #0xe                 ; 020FE1C8 0e10a0e3
	bl       Sub_021040C4             ; 020FE1CC bc1700eb
	pop      {r4, pc}                 ; 020FE1D0 1080bde8


Thunk_020FE1D4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020FE1D4, 0xC bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02104060
	ldr      ip, [pc]                 ; 020FE1D4 00c09fe5
	bx       ip                       ; 020FE1D8 1cff2fe1
	.word    0x02104060          ; 020FE1DC


Thunk_020FE1E0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020FE1E0, 0xC bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0210406C
	ldr      ip, [pc]                 ; 020FE1E0 00c09fe5
	bx       ip                       ; 020FE1E4 1cff2fe1
	.word    0x0210406C          ; 020FE1E8


Sub_020FE1EC::
; General logic (not yet identified)
; arm at 0x020FE1EC, 0x10 bytes
; calls: Thunk_02104054, Thunk_021040B8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020FE1EC 08402de9
	bl       Thunk_02104054           ; 020FE1F0 971700eb
	bl       Thunk_021040B8           ; 020FE1F4 af1700eb
	pop      {r3, pc}                 ; 020FE1F8 0880bde8


Sub_020FE1FC::
; General logic (not yet identified)
; arm at 0x020FE1FC, 0x1A8 bytes
; calls: Sub_021116BC, Sub_020C7E50, Sub_020C6918, Sub_020E2F1C, Sub_020FF2A4, Sub_020E2E8C, UiMsgSlotLoad, UiObjSlotsResetOrFree ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020FE1FC 78402de9
	sub      sp, sp, #0xc             ; 020FE200 0cd04de2
	mov      r6, r0                   ; 020FE204 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 020FE208 8c0096e5
	mov      r5, #0                   ; 020FE20C 0050a0e3
	str      r5, [r0, #0x1e0]         ; 020FE210 e05180e5
	str      r5, [r0, #0x1e4]         ; 020FE214 e45180e5
	ldr      r0, [r6, #0x34]          ; 020FE218 340096e5
	cmp      r0, #0x4b                ; 020FE21C 4b0050e3
	ldreq    r1, [r6, #0x8c]          ; 020FE220 8c109605
	ldreq    r0, [r1, #0x1d4]         ; 020FE224 d4019105
	orreq    r0, r0, #0x10            ; 020FE228 10008003
	streq    r0, [r1, #0x1d4]         ; 020FE22C d4018105
	beq      .loc_020FE260            ; 020FE230 0a00000a
	cmp      r0, #0x59                ; 020FE234 590050e3
	ldreq    r1, [r6, #0x8c]          ; 020FE238 8c109605
	ldreq    r0, [r1, #0x1d4]         ; 020FE23C d4019105
	orreq    r0, r0, #0x20            ; 020FE240 20008003
	streq    r0, [r1, #0x1d4]         ; 020FE244 d4018105
	beq      .loc_020FE260            ; 020FE248 0400000a
	cmp      r0, #0x6d                ; 020FE24C 6d0050e3
	ldreq    r1, [r6, #0x8c]          ; 020FE250 8c109605
	ldreq    r0, [r1, #0x1d4]         ; 020FE254 d4019105
	orreq    r0, r0, #0x40            ; 020FE258 40008003
	streq    r0, [r1, #0x1d4]         ; 020FE25C d4018105
.loc_020FE260:
	mov      r0, #0                   ; 020FE260 0000a0e3
	bl       Sub_021116BC             ; 020FE264 144d00eb
	mov      r1, r0                   ; 020FE268 0010a0e1
	mov      r0, r6                   ; 020FE26C 0600a0e1
	mov      r2, #1                   ; 020FE270 0120a0e3
	bl       Sub_020C7E50             ; 020FE274 f526ffeb
	mov      r4, #0                   ; 020FE278 0040a0e3
	ldr      r0, [r6, #0x8c]          ; 020FE27C 8c0096e5
	mov      r1, r4                   ; 020FE280 0410a0e1
	ldr      r0, [r0, #0x1d4]         ; 020FE284 d40190e5
	mov      r2, r4                   ; 020FE288 0420a0e1
	tst      r0, #0x40                ; 020FE28C 400010e3
	movne    r5, #0x10000             ; 020FE290 0158a013
	mov      r0, r6                   ; 020FE294 0600a0e1
	mov      r3, r4                   ; 020FE298 0430a0e1
	str      r5, [sp]                 ; 020FE29C 00508de5
	bl       Sub_020C6918             ; 020FE2A0 9c21ffeb
	add      r0, sp, #4               ; 020FE2A4 04008de2
	add      r1, sp, #6               ; 020FE2A8 06108de2
	add      r2, sp, #8               ; 020FE2AC 08208de2
	add      r3, sp, #0xa             ; 020FE2B0 0a308de2
	bl       Sub_020E2F1C             ; 020FE2B4 1893ffeb
	ldr      r0, [r6, #0x8c]          ; 020FE2B8 8c0096e5
	ldrsh    r2, [sp, #4]             ; 020FE2BC f420dde1
	add      r0, r0, #0x200           ; 020FE2C0 020c80e2
	mov      r1, #7                   ; 020FE2C4 0710a0e3
	strh     r2, [r0, #0x10]          ; 020FE2C8 b021c0e1
	ldr      r0, [r6, #0x8c]          ; 020FE2CC 8c0096e5
	ldrsh    r2, [sp, #6]             ; 020FE2D0 f620dde1
	add      r0, r0, #0x200           ; 020FE2D4 020c80e2
	strh     r2, [r0, #0x18]          ; 020FE2D8 b821c0e1
	ldr      r0, [r6, #0x8c]          ; 020FE2DC 8c0096e5
	ldrsh    r2, [sp, #8]             ; 020FE2E0 f820dde1
	add      r0, r0, #0x200           ; 020FE2E4 020c80e2
	strh     r2, [r0, #0x1a]          ; 020FE2E8 ba21c0e1
	ldr      r0, [r6, #0x8c]          ; 020FE2EC 8c0096e5
	ldrsh    r2, [sp, #0xa]           ; 020FE2F0 fa20dde1
	add      r0, r0, #0x200           ; 020FE2F4 020c80e2
	strh     r2, [r0, #0x1c]          ; 020FE2F8 bc21c0e1
	ldr      r0, [r6, #0x8c]          ; 020FE2FC 8c0096e5
	add      r0, r0, #0x200           ; 020FE300 020c80e2
	strh     r1, [r0, #0x1e]          ; 020FE304 be11c0e1
	ldr      r0, [r6, #0x8c]          ; 020FE308 8c0096e5
	add      r0, r0, #0x200           ; 020FE30C 020c80e2
	ldrsh    r0, [r0, #0x10]          ; 020FE310 f001d0e1
	cmp      r0, #0                   ; 020FE314 000050e3
	mov      r0, r6                   ; 020FE318 0600a0e1
	bne      .loc_020FE32C            ; 020FE31C 0200001a
	mov      r1, #1                   ; 020FE320 0110a0e3
	bl       Sub_020FF2A4             ; 020FE324 de0300eb
	b        .loc_020FE344            ; 020FE328 050000ea
.loc_020FE32C:
	mov      r1, r4                   ; 020FE32C 0410a0e1
	bl       Sub_020FF2A4             ; 020FE330 db0300eb
	bl       Sub_020E2E8C             ; 020FE334 d492ffeb
	ldr      r2, [r6, #0x8c]          ; 020FE338 8c2096e5
	str      r0, [r2, #0x1e0]         ; 020FE33C e00182e5
	str      r1, [r2, #0x1e4]         ; 020FE340 e41182e5
.loc_020FE344:
	mov      r5, #1                   ; 020FE344 0150a0e3
	mov      r0, r6                   ; 020FE348 0600a0e1
	mov      r1, r5                   ; 020FE34C 0510a0e1
	bl       UiMsgSlotLoad            ; 020FE350 6127ffeb
	mov      r4, #0                   ; 020FE354 0040a0e3
	mov      r0, r6                   ; 020FE358 0600a0e1
	mov      r1, r4                   ; 020FE35C 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020FE360 f921ffeb
	mov      r0, r4                   ; 020FE364 0400a0e1
	bl       Thunk_021116D0           ; 020FE368 d84c00eb
	mov      r1, r0                   ; 020FE36C 0010a0e1
	mov      r0, r6                   ; 020FE370 0600a0e1
	mov      r2, r5                   ; 020FE374 0520a0e1
	bl       Sub_020C6D20             ; 020FE378 6822ffeb
	ldr      r1, [r6, #0x8c]          ; 020FE37C 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020FE380 d40191e5
	orr      r0, r0, #1               ; 020FE384 010080e3
	str      r0, [r1, #0x1d4]         ; 020FE388 d40181e5
	ldr      r1, [r6, #0x8c]          ; 020FE38C 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 020FE390 d40191e5
	orr      r0, r0, #2               ; 020FE394 020080e3
	str      r0, [r1, #0x1d4]         ; 020FE398 d40181e5
	add      sp, sp, #0xc             ; 020FE39C 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020FE3A0 7880bde8


Sub_020FE3A4::
; General logic (not yet identified)
; arm at 0x020FE3A4, 0x54 bytes
; calls: TaskGetCurrent, Sub_020FECB4, Sub_020FE434, Sub_020FE7EC, Sub_020FEBA4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020FE3A4 10402de9
	bl       TaskGetCurrent           ; 020FE3A8 64ebfdeb
	mov      r4, r0                   ; 020FE3AC 0040a0e1
	bl       Sub_020FECB4             ; 020FE3B0 3f0200eb
	ldr      r0, [r4, #0x8c]          ; 020FE3B4 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020FE3B8 d40190e5
	tst      r0, #0x10                ; 020FE3BC 100010e3
	beq      .loc_020FE3D0            ; 020FE3C0 0200000a
	mov      r0, r4                   ; 020FE3C4 0400a0e1
	bl       Sub_020FE434             ; 020FE3C8 190000eb
	pop      {r4, pc}                 ; 020FE3CC 1080bde8
.loc_020FE3D0:
	tst      r0, #0x20                ; 020FE3D0 200010e3
	beq      .loc_020FE3E4            ; 020FE3D4 0200000a
	mov      r0, r4                   ; 020FE3D8 0400a0e1
	bl       Sub_020FE7EC             ; 020FE3DC 020100eb
	pop      {r4, pc}                 ; 020FE3E0 1080bde8
.loc_020FE3E4:
	tst      r0, #0x40                ; 020FE3E4 400010e3
	popeq    {r4, pc}                 ; 020FE3E8 1080bd08
	mov      r0, r4                   ; 020FE3EC 0400a0e1
	bl       Sub_020FEBA4             ; 020FE3F0 eb0100eb
	pop      {r4, pc}                 ; 020FE3F4 1080bde8


Sub_020FE3F8::
; General logic (not yet identified)
; arm at 0x020FE3F8, 0x3C bytes
; calls: TaskGetCurrent, Sub_020C69E4, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020FE3F8 38402de9
	bl       TaskGetCurrent           ; 020FE3FC 4febfdeb
	mov      r5, r0                   ; 020FE400 0050a0e1
	bl       Sub_020C69E4             ; 020FE404 7621ffeb
	mov      r4, #1                   ; 020FE408 0140a0e3
	mov      r0, r5                   ; 020FE40C 0500a0e1
	mov      r1, r4                   ; 020FE410 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 020FE414 cc21ffeb
	mov      r0, r5                   ; 020FE418 0500a0e1
	mov      r1, r4                   ; 020FE41C 0410a0e1
	bl       Sub_020C7EFC             ; 020FE420 b526ffeb
	mov      r0, r5                   ; 020FE424 0500a0e1
	mov      r1, r4                   ; 020FE428 0410a0e1
	bl       UiMsgSlotFree            ; 020FE42C 3e27ffeb
	pop      {r3, r4, r5, pc}         ; 020FE430 3880bde8


Sub_020FE434::
; General logic (not yet identified)
; arm at 0x020FE434, 0x3B8 bytes
; calls: Thunk_0210281C, Sub_020C6660, Sub_020E2DDC, Sub_020FF2A4, Thunk_0207A3C0, Thunk_021116F4, Sub_020B8B0C, Sub_0209AB68 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020FE434 f0472de9
	mov      r7, r0                   ; 020FE438 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020FE43C 8c0097e5
	mov      r8, #0                   ; 020FE440 0080a0e3
	ldr      r0, [r0, #0x1d4]         ; 020FE444 d40190e5
	mov      sb, #1                   ; 020FE448 0190a0e3
	mov      r6, r8                   ; 020FE44C 0860a0e1
	tst      r0, #0x10000000          ; 020FE450 010210e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE454 f087bd18
	tst      r0, #0x200               ; 020FE458 020c10e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE45C f087bd18
	bl       Thunk_0210281C           ; 020FE460 ed1000eb
	mov      sl, r0                   ; 020FE464 00a0a0e1
	ldr      r0, [sl]                 ; 020FE468 00009ae5
	tst      r0, #0x40                ; 020FE46C 400010e3
	beq      .loc_020FE4AC            ; 020FE470 0d00000a
	ldr      r2, [r7, #0x8c]          ; 020FE474 8c2097e5
	mov      r0, r6                   ; 020FE478 0600a0e1
	ldr      r1, [r2, #0x1d4]         ; 020FE47C d41192e5
	orr      r1, r1, #0x200           ; 020FE480 021c81e3
	str      r1, [r2, #0x1d4]         ; 020FE484 d41182e5
	ldr      r1, [r7, #0x8c]          ; 020FE488 8c1097e5
	ldr      r1, [r1, #0x28]          ; 020FE48C 281091e5
	bl       Sub_020C6660             ; 020FE490 7220ffeb
	mov      r0, r6                   ; 020FE494 0600a0e1
	bl       Sub_020E2DDC             ; 020FE498 4f92ffeb
	mov      r0, r7                   ; 020FE49C 0700a0e1
	mov      r1, sb                   ; 020FE4A0 0910a0e1
	bl       Sub_020FF2A4             ; 020FE4A4 7e0300eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE4A8 f087bde8
.loc_020FE4AC:
	bl       Thunk_0207A3C0           ; 020FE4AC c3effdeb
	mov      r5, r0                   ; 020FE4B0 0050a0e1
	mov      r0, r6                   ; 020FE4B4 0600a0e1
	bl       Thunk_021116F4           ; 020FE4B8 8d4c00eb
	mov      r4, #7                   ; 020FE4BC 0740a0e3
	mov      r1, r0                   ; 020FE4C0 0010a0e1
	mov      r0, r6                   ; 020FE4C4 0600a0e1
	mov      r2, r4                   ; 020FE4C8 0420a0e1
	bl       Sub_020B8B0C             ; 020FE4CC 8ee9feeb
	mov      r0, r6                   ; 020FE4D0 0600a0e1
	bl       Thunk_021116F4           ; 020FE4D4 864c00eb
	mov      r1, r0                   ; 020FE4D8 0010a0e1
	mov      r2, r4                   ; 020FE4DC 0420a0e1
	mov      r0, sb                   ; 020FE4E0 0900a0e1
	bl       Sub_020B8B0C             ; 020FE4E4 88e9feeb
	mov      r4, r0                   ; 020FE4E8 0040a0e1
	ldr      r0, [r7, #0x8c]          ; 020FE4EC 8c0097e5
	ldr      r0, [r0, #0x1d4]         ; 020FE4F0 d40190e5
	tst      r0, #4                   ; 020FE4F4 040010e3
	beq      .loc_020FE5DC            ; 020FE4F8 3700000a
	bl       Sub_0209AB68             ; 020FE4FC 9971feeb
	cmp      r0, #1                   ; 020FE500 010050e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE504 f087bd18
	ldr      r2, [r7, #0x8c]          ; 020FE508 8c2097e5
	mov      r0, sb                   ; 020FE50C 0900a0e1
	ldr      r1, [r2, #0x1d4]         ; 020FE510 d41192e5
	bic      r1, r1, #4               ; 020FE514 0410c1e3
	str      r1, [r2, #0x1d4]         ; 020FE518 d41182e5
	ldr      r1, [r7, #0x8c]          ; 020FE51C 8c1097e5
	ldr      r1, [r1, #0x28]          ; 020FE520 281091e5
	bl       Sub_020C6660             ; 020FE524 4d20ffeb
	mov      r0, sb                   ; 020FE528 0900a0e1
	bl       Sub_020E2DDC             ; 020FE52C 2a92ffeb
	ldr      r1, [r7, #0x8c]          ; 020FE530 8c1097e5
	ldr      r0, [r1, #0x1d0]         ; 020FE534 d00191e5
	cmp      r0, #0                   ; 020FE538 000050e3
	bne      .loc_020FE590            ; 020FE53C 1300001a
	ldr      r0, [r1, #0x1e0]         ; 020FE540 e00191e5
	ldr      r1, [r1, #0x1e4]         ; 020FE544 e41191e5
	bl       DigimonFindByUid         ; 020FE548 57befeeb
	mov      r1, r0                   ; 020FE54C 0010a0e1
	mov      r0, r7                   ; 020FE550 0700a0e1
	bl       Sub_020FF038             ; 020FE554 b70200eb
	mov      r1, r0                   ; 020FE558 0010a0e1
	sub      r0, sb, #2               ; 020FE55C 020049e2
	cmp      r1, r0                   ; 020FE560 000051e1
	bne      .loc_020FE580            ; 020FE564 0500001a
	ldr      r1, [r7, #0x8c]          ; 020FE568 8c1097e5
	mov      r6, sb                   ; 020FE56C 0960a0e1
	ldr      r0, [r1, #0x1d4]         ; 020FE570 d40191e5
	orr      r0, r0, #0x1000          ; 020FE574 010a80e3
	str      r0, [r1, #0x1d4]         ; 020FE578 d40181e5
	b        .loc_020FE5C4            ; 020FE57C 100000ea
.loc_020FE580:
	mov      r0, r7                   ; 020FE580 0700a0e1
	bl       Sub_020FF0C4             ; 020FE584 ce0200eb
	mov      r6, sb                   ; 020FE588 0960a0e1
	b        .loc_020FE5C4            ; 020FE58C 0c0000ea
.loc_020FE590:
	cmp      r0, #1                   ; 020FE590 010050e3
	bne      .loc_020FE5C4            ; 020FE594 0a00001a
	bl       Sub_020C8314             ; 020FE598 5d27ffeb
	ldr      r0, [r7, #0x8c]          ; 020FE59C 8c0097e5
	mov      r1, #0x4d                ; 020FE5A0 4d10a0e3
	str      r1, [r0, #0x1d8]         ; 020FE5A4 d81180e5
	ldr      r1, [r7, #0x8c]          ; 020FE5A8 8c1097e5
	ldr      r0, [r1, #0x1e0]         ; 020FE5AC e00191e5
	ldr      r1, [r1, #0x1e4]         ; 020FE5B0 e41191e5
	bl       DigimonFindByUid         ; 020FE5B4 3cbefeeb
	ldr      r1, [r7, #0x68]          ; 020FE5B8 681097e5
	mov      r6, sb                   ; 020FE5BC 0960a0e1
	str      r0, [r1]                 ; 020FE5C0 000081e5
.loc_020FE5C4:
	cmp      r6, #0                   ; 020FE5C4 000056e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE5C8 f087bd18
	mov      r0, r7                   ; 020FE5CC 0700a0e1
	mov      r1, #0                   ; 020FE5D0 0010a0e3
	bl       Sub_020FF2A4             ; 020FE5D4 320300eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE5D8 f087bde8
.loc_020FE5DC:
	tst      r0, #8                   ; 020FE5DC 080010e3
	beq      .loc_020FE628            ; 020FE5E0 1000000a
	bl       Sub_0209AB68             ; 020FE5E4 5f71feeb
	cmp      r0, #1                   ; 020FE5E8 010050e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE5EC f087bd18
	ldr      r2, [r7, #0x8c]          ; 020FE5F0 8c2097e5
	mov      r0, sb                   ; 020FE5F4 0900a0e1
	ldr      r1, [r2, #0x1d4]         ; 020FE5F8 d41192e5
	bic      r1, r1, #8               ; 020FE5FC 0810c1e3
	str      r1, [r2, #0x1d4]         ; 020FE600 d41182e5
	ldr      r1, [r7, #0x8c]          ; 020FE604 8c1097e5
	ldr      r1, [r1, #0x28]          ; 020FE608 281091e5
	bl       Sub_020C6660             ; 020FE60C 1320ffeb
	mov      r0, sb                   ; 020FE610 0900a0e1
	bl       Sub_020E2DDC             ; 020FE614 f091ffeb
	mov      r0, r7                   ; 020FE618 0700a0e1
	mov      r1, r6                   ; 020FE61C 0610a0e1
	bl       Sub_020FF2A4             ; 020FE620 1f0300eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE624 f087bde8
.loc_020FE628:
	tst      r0, #0x1000              ; 020FE628 010a10e3
	beq      .loc_020FE65C            ; 020FE62C 0a00000a
	bl       Sub_020C8314             ; 020FE630 3727ffeb
	ldr      r0, [r7, #0x8c]          ; 020FE634 8c0097e5
	mov      r1, #0x4f                ; 020FE638 4f10a0e3
	str      r1, [r0, #0x1d8]         ; 020FE63C d81180e5
	ldr      r1, [r7, #0x8c]          ; 020FE640 8c1097e5
	ldr      r0, [r1, #0x1e0]         ; 020FE644 e00191e5
	ldr      r1, [r1, #0x1e4]         ; 020FE648 e41191e5
	bl       DigimonFindByUid         ; 020FE64C 16befeeb
	ldr      r1, [r7, #0x60]          ; 020FE650 601097e5
	str      r0, [r1]                 ; 020FE654 000081e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE658 f087bde8
.loc_020FE65C:
	tst      r0, #0x100               ; 020FE65C 010c10e3
	beq      .loc_020FE6F4            ; 020FE660 2300000a
	bl       Sub_0209AB68             ; 020FE664 3f71feeb
	cmp      r0, #1                   ; 020FE668 010050e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE66C f087bd18
	ldr      r2, [r7, #0x8c]          ; 020FE670 8c2097e5
	mov      r0, sb                   ; 020FE674 0900a0e1
	ldr      r1, [r2, #0x1d4]         ; 020FE678 d41192e5
	bic      r1, r1, #0x100           ; 020FE67C 011cc1e3
	str      r1, [r2, #0x1d4]         ; 020FE680 d41182e5
	ldr      r1, [r7, #0x8c]          ; 020FE684 8c1097e5
	ldr      r1, [r1, #0x28]          ; 020FE688 281091e5
	bl       Sub_020C6660             ; 020FE68C f31fffeb
	mov      r0, r7                   ; 020FE690 0700a0e1
	mov      r1, r6                   ; 020FE694 0610a0e1
	bl       Sub_020FF2A4             ; 020FE698 010300eb
	mov      r0, sb                   ; 020FE69C 0900a0e1
	bl       Sub_020E2DDC             ; 020FE6A0 cd91ffeb
	ldr      r2, [r7, #0x8c]          ; 020FE6A4 8c2097e5
	ldr      r0, [r2, #0x1d0]         ; 020FE6A8 d00192e5
	cmp      r0, #0                   ; 020FE6AC 000050e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE6B0 f087bd18
	ldr      r1, [r2, #0x1d4]         ; 020FE6B4 d41192e5
	mov      r0, r6                   ; 020FE6B8 0600a0e1
	orr      r1, r1, #0x200           ; 020FE6BC 021c81e3
	str      r1, [r2, #0x1d4]         ; 020FE6C0 d41182e5
	ldr      r1, [sl]                 ; 020FE6C4 00109ae5
	orr      r1, r1, #0x40            ; 020FE6C8 401081e3
	str      r1, [sl]                 ; 020FE6CC 00108ae5
	ldr      r1, [r7, #0x8c]          ; 020FE6D0 8c1097e5
	ldr      r1, [r1, #0x28]          ; 020FE6D4 281091e5
	bl       Sub_020C6660             ; 020FE6D8 e01fffeb
	mov      r0, r6                   ; 020FE6DC 0600a0e1
	bl       Sub_020E2DDC             ; 020FE6E0 bd91ffeb
	mov      r0, r7                   ; 020FE6E4 0700a0e1
	mov      r1, sb                   ; 020FE6E8 0910a0e1
	bl       Sub_020FF2A4             ; 020FE6EC ec0200eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE6F0 f087bde8
.loc_020FE6F4:
	mov      sl, r6                   ; 020FE6F4 06a0a0e1
	bl       Sub_020E3354             ; 020FE6F8 1593ffeb
	cmp      r0, #0                   ; 020FE6FC 000050e3
	ldr      r1, [r7, #0x8c]          ; 020FE700 8c1097e5
	movne    sl, sb                   ; 020FE704 09a0a011
	cmp      sl, #0                   ; 020FE708 00005ae3
	ldr      r0, [r1, #0x1d4]         ; 020FE70C d40191e5
	bne      .loc_020FE734            ; 020FE710 0700001a
	tst      r0, #0x2000              ; 020FE714 020a10e3
	beq      .loc_020FE754            ; 020FE718 0d00000a
	ldr      r1, [r1, #0x28]          ; 020FE71C 281091e5
	mov      r0, #1                   ; 020FE720 0100a0e3
	bl       Sub_020C6660             ; 020FE724 cd1fffeb
	mov      r0, r7                   ; 020FE728 0700a0e1
	mov      r1, #0                   ; 020FE72C 0010a0e3
	b        .loc_020FE750            ; 020FE730 060000ea
.loc_020FE734:
	tst      r0, #0x2000              ; 020FE734 020a10e3
	bne      .loc_020FE754            ; 020FE738 0500001a
	ldr      r1, [r1, #0x28]          ; 020FE73C 281091e5
	mov      r0, #0                   ; 020FE740 0000a0e3
	bl       Sub_020C6660             ; 020FE744 c51fffeb
	mov      r0, r7                   ; 020FE748 0700a0e1
	mov      r1, #1                   ; 020FE74C 0110a0e3
.loc_020FE750:
	bl       Sub_020FF2A4             ; 020FE750 d30200eb
.loc_020FE754:
	tst      r5, #1                   ; 020FE754 010015e3
	bne      .loc_020FE770            ; 020FE758 0400001a
	ldr      r0, [r7, #0x8c]          ; 020FE75C 8c0097e5
	add      r0, r0, #0x200           ; 020FE760 020c80e2
	ldrsh    r0, [r0, #0x1a]          ; 020FE764 fa01d0e1
	cmp      r4, r0                   ; 020FE768 000054e1
	bne      .loc_020FE79C            ; 020FE76C 0a00001a
.loc_020FE770:
	cmp      sl, #0                   ; 020FE770 00005ae3
	bne      .loc_020FE79C            ; 020FE774 0800001a
	mov      r0, r7                   ; 020FE778 0700a0e1
	bl       Sub_020FEF18             ; 020FE77C e50100eb
	mov      r0, r7                   ; 020FE780 0700a0e1
	mov      r1, #1                   ; 020FE784 0110a0e3
	bl       Sub_020FF2A4             ; 020FE788 c50200eb
	ldr      r1, [r7, #0x8c]          ; 020FE78C 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020FE790 d40191e5
	orr      r0, r0, #2               ; 020FE794 020080e3
	str      r0, [r1, #0x1d4]         ; 020FE798 d40181e5
.loc_020FE79C:
	tst      r5, #2                   ; 020FE79C 020015e3
	bne      .loc_020FE7AC            ; 020FE7A0 0100001a
	cmp      r4, #6                   ; 020FE7A4 060054e3
	bne      .loc_020FE7B4            ; 020FE7A8 0100001a
.loc_020FE7AC:
	cmp      sl, #0                   ; 020FE7AC 00005ae3
	moveq    r6, #1                   ; 020FE7B0 0160a003
.loc_020FE7B4:
	cmp      r6, #1                   ; 020FE7B4 010056e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE7B8 f087bd18
	mov      r0, r7                   ; 020FE7BC 0700a0e1
	bl       Sub_020FF214             ; 020FE7C0 930200eb
	mov      r0, r7                   ; 020FE7C4 0700a0e1
	mov      r1, #1                   ; 020FE7C8 0110a0e3
	bl       Sub_020FF2A4             ; 020FE7CC b40200eb
	ldr      r0, [r7, #0x8c]          ; 020FE7D0 8c0097e5
	ldr      r1, [r0, #0x28]          ; 020FE7D4 281090e5
	mov      r0, r8                   ; 020FE7D8 0800a0e1
	bl       Sub_020C6660             ; 020FE7DC 9f1fffeb
	mov      r0, r8                   ; 020FE7E0 0800a0e1
	bl       Sub_020E2DDC             ; 020FE7E4 7c91ffeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE7E8 f087bde8


Sub_020FE7EC::
; General logic (not yet identified)
; arm at 0x020FE7EC, 0x3B8 bytes
; calls: Thunk_021008EC, Sub_020C6660, Sub_020E2DDC, Sub_020FF2A4, Thunk_0207A3C0, Thunk_021116F4, Sub_020B8B0C, Sub_0209AB68 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020FE7EC f0472de9
	mov      r7, r0                   ; 020FE7F0 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 020FE7F4 8c0097e5
	mov      r8, #0                   ; 020FE7F8 0080a0e3
	ldr      r0, [r0, #0x1d4]         ; 020FE7FC d40190e5
	mov      sb, #1                   ; 020FE800 0190a0e3
	mov      r6, r8                   ; 020FE804 0860a0e1
	tst      r0, #0x10000000          ; 020FE808 010210e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE80C f087bd18
	tst      r0, #0x200               ; 020FE810 020c10e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE814 f087bd18
	bl       Thunk_021008EC           ; 020FE818 330800eb
	mov      sl, r0                   ; 020FE81C 00a0a0e1
	ldr      r0, [sl]                 ; 020FE820 00009ae5
	tst      r0, #0x40                ; 020FE824 400010e3
	beq      .loc_020FE864            ; 020FE828 0d00000a
	ldr      r2, [r7, #0x8c]          ; 020FE82C 8c2097e5
	mov      r0, r6                   ; 020FE830 0600a0e1
	ldr      r1, [r2, #0x1d4]         ; 020FE834 d41192e5
	orr      r1, r1, #0x200           ; 020FE838 021c81e3
	str      r1, [r2, #0x1d4]         ; 020FE83C d41182e5
	ldr      r1, [r7, #0x8c]          ; 020FE840 8c1097e5
	ldr      r1, [r1, #0x28]          ; 020FE844 281091e5
	bl       Sub_020C6660             ; 020FE848 841fffeb
	mov      r0, r6                   ; 020FE84C 0600a0e1
	bl       Sub_020E2DDC             ; 020FE850 6191ffeb
	mov      r0, r7                   ; 020FE854 0700a0e1
	mov      r1, sb                   ; 020FE858 0910a0e1
	bl       Sub_020FF2A4             ; 020FE85C 900200eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE860 f087bde8
.loc_020FE864:
	bl       Thunk_0207A3C0           ; 020FE864 d5eefdeb
	mov      r5, r0                   ; 020FE868 0050a0e1
	mov      r0, r6                   ; 020FE86C 0600a0e1
	bl       Thunk_021116F4           ; 020FE870 9f4b00eb
	mov      r4, #7                   ; 020FE874 0740a0e3
	mov      r1, r0                   ; 020FE878 0010a0e1
	mov      r0, r6                   ; 020FE87C 0600a0e1
	mov      r2, r4                   ; 020FE880 0420a0e1
	bl       Sub_020B8B0C             ; 020FE884 a0e8feeb
	mov      r0, r6                   ; 020FE888 0600a0e1
	bl       Thunk_021116F4           ; 020FE88C 984b00eb
	mov      r1, r0                   ; 020FE890 0010a0e1
	mov      r2, r4                   ; 020FE894 0420a0e1
	mov      r0, sb                   ; 020FE898 0900a0e1
	bl       Sub_020B8B0C             ; 020FE89C 9ae8feeb
	mov      r4, r0                   ; 020FE8A0 0040a0e1
	ldr      r0, [r7, #0x8c]          ; 020FE8A4 8c0097e5
	ldr      r0, [r0, #0x1d4]         ; 020FE8A8 d40190e5
	tst      r0, #4                   ; 020FE8AC 040010e3
	beq      .loc_020FE994            ; 020FE8B0 3700000a
	bl       Sub_0209AB68             ; 020FE8B4 ab70feeb
	cmp      r0, #1                   ; 020FE8B8 010050e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE8BC f087bd18
	ldr      r2, [r7, #0x8c]          ; 020FE8C0 8c2097e5
	mov      r0, sb                   ; 020FE8C4 0900a0e1
	ldr      r1, [r2, #0x1d4]         ; 020FE8C8 d41192e5
	bic      r1, r1, #4               ; 020FE8CC 0410c1e3
	str      r1, [r2, #0x1d4]         ; 020FE8D0 d41182e5
	ldr      r1, [r7, #0x8c]          ; 020FE8D4 8c1097e5
	ldr      r1, [r1, #0x28]          ; 020FE8D8 281091e5
	bl       Sub_020C6660             ; 020FE8DC 5f1fffeb
	mov      r0, sb                   ; 020FE8E0 0900a0e1
	bl       Sub_020E2DDC             ; 020FE8E4 3c91ffeb
	ldr      r1, [r7, #0x8c]          ; 020FE8E8 8c1097e5
	ldr      r0, [r1, #0x1d0]         ; 020FE8EC d00191e5
	cmp      r0, #0                   ; 020FE8F0 000050e3
	bne      .loc_020FE948            ; 020FE8F4 1300001a
	ldr      r0, [r1, #0x1e0]         ; 020FE8F8 e00191e5
	ldr      r1, [r1, #0x1e4]         ; 020FE8FC e41191e5
	bl       DigimonFindByUid         ; 020FE900 69bdfeeb
	mov      r1, r0                   ; 020FE904 0010a0e1
	mov      r0, r7                   ; 020FE908 0700a0e1
	bl       Sub_020FF038             ; 020FE90C c90100eb
	mov      r1, r0                   ; 020FE910 0010a0e1
	sub      r0, sb, #2               ; 020FE914 020049e2
	cmp      r1, r0                   ; 020FE918 000051e1
	bne      .loc_020FE938            ; 020FE91C 0500001a
	ldr      r1, [r7, #0x8c]          ; 020FE920 8c1097e5
	mov      r6, sb                   ; 020FE924 0960a0e1
	ldr      r0, [r1, #0x1d4]         ; 020FE928 d40191e5
	orr      r0, r0, #0x1000          ; 020FE92C 010a80e3
	str      r0, [r1, #0x1d4]         ; 020FE930 d40181e5
	b        .loc_020FE97C            ; 020FE934 100000ea
.loc_020FE938:
	mov      r0, r7                   ; 020FE938 0700a0e1
	bl       Sub_020FF0C4             ; 020FE93C e00100eb
	mov      r6, sb                   ; 020FE940 0960a0e1
	b        .loc_020FE97C            ; 020FE944 0c0000ea
.loc_020FE948:
	cmp      r0, #1                   ; 020FE948 010050e3
	bne      .loc_020FE97C            ; 020FE94C 0a00001a
	bl       Sub_020C8314             ; 020FE950 6f26ffeb
	ldr      r0, [r7, #0x8c]          ; 020FE954 8c0097e5
	mov      r1, #0x5b                ; 020FE958 5b10a0e3
	str      r1, [r0, #0x1d8]         ; 020FE95C d81180e5
	ldr      r1, [r7, #0x8c]          ; 020FE960 8c1097e5
	ldr      r0, [r1, #0x1e0]         ; 020FE964 e00191e5
	ldr      r1, [r1, #0x1e4]         ; 020FE968 e41191e5
	bl       DigimonFindByUid         ; 020FE96C 4ebdfeeb
	ldr      r1, [r7, #0x68]          ; 020FE970 681097e5
	mov      r6, sb                   ; 020FE974 0960a0e1
	str      r0, [r1]                 ; 020FE978 000081e5
.loc_020FE97C:
	cmp      r6, #0                   ; 020FE97C 000056e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE980 f087bd18
	mov      r0, r7                   ; 020FE984 0700a0e1
	mov      r1, #0                   ; 020FE988 0010a0e3
	bl       Sub_020FF2A4             ; 020FE98C 440200eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE990 f087bde8
.loc_020FE994:
	tst      r0, #8                   ; 020FE994 080010e3
	beq      .loc_020FE9E0            ; 020FE998 1000000a
	bl       Sub_0209AB68             ; 020FE99C 7170feeb
	cmp      r0, #1                   ; 020FE9A0 010050e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE9A4 f087bd18
	ldr      r2, [r7, #0x8c]          ; 020FE9A8 8c2097e5
	mov      r0, sb                   ; 020FE9AC 0900a0e1
	ldr      r1, [r2, #0x1d4]         ; 020FE9B0 d41192e5
	bic      r1, r1, #8               ; 020FE9B4 0810c1e3
	str      r1, [r2, #0x1d4]         ; 020FE9B8 d41182e5
	ldr      r1, [r7, #0x8c]          ; 020FE9BC 8c1097e5
	ldr      r1, [r1, #0x28]          ; 020FE9C0 281091e5
	bl       Sub_020C6660             ; 020FE9C4 251fffeb
	mov      r0, sb                   ; 020FE9C8 0900a0e1
	bl       Sub_020E2DDC             ; 020FE9CC 0291ffeb
	mov      r0, r7                   ; 020FE9D0 0700a0e1
	mov      r1, r6                   ; 020FE9D4 0610a0e1
	bl       Sub_020FF2A4             ; 020FE9D8 310200eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FE9DC f087bde8
.loc_020FE9E0:
	tst      r0, #0x1000              ; 020FE9E0 010a10e3
	beq      .loc_020FEA14            ; 020FE9E4 0a00000a
	bl       Sub_020C8314             ; 020FE9E8 4926ffeb
	ldr      r0, [r7, #0x8c]          ; 020FE9EC 8c0097e5
	mov      r1, #0x5d                ; 020FE9F0 5d10a0e3
	str      r1, [r0, #0x1d8]         ; 020FE9F4 d81180e5
	ldr      r1, [r7, #0x8c]          ; 020FE9F8 8c1097e5
	ldr      r0, [r1, #0x1e0]         ; 020FE9FC e00191e5
	ldr      r1, [r1, #0x1e4]         ; 020FEA00 e41191e5
	bl       DigimonFindByUid         ; 020FEA04 28bdfeeb
	ldr      r1, [r7, #0x60]          ; 020FEA08 601097e5
	str      r0, [r1]                 ; 020FEA0C 000081e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FEA10 f087bde8
.loc_020FEA14:
	tst      r0, #0x100               ; 020FEA14 010c10e3
	beq      .loc_020FEAAC            ; 020FEA18 2300000a
	bl       Sub_0209AB68             ; 020FEA1C 5170feeb
	cmp      r0, #1                   ; 020FEA20 010050e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FEA24 f087bd18
	ldr      r2, [r7, #0x8c]          ; 020FEA28 8c2097e5
	mov      r0, sb                   ; 020FEA2C 0900a0e1
	ldr      r1, [r2, #0x1d4]         ; 020FEA30 d41192e5
	bic      r1, r1, #0x100           ; 020FEA34 011cc1e3
	str      r1, [r2, #0x1d4]         ; 020FEA38 d41182e5
	ldr      r1, [r7, #0x8c]          ; 020FEA3C 8c1097e5
	ldr      r1, [r1, #0x28]          ; 020FEA40 281091e5
	bl       Sub_020C6660             ; 020FEA44 051fffeb
	mov      r0, r7                   ; 020FEA48 0700a0e1
	mov      r1, r6                   ; 020FEA4C 0610a0e1
	bl       Sub_020FF2A4             ; 020FEA50 130200eb
	mov      r0, sb                   ; 020FEA54 0900a0e1
	bl       Sub_020E2DDC             ; 020FEA58 df90ffeb
	ldr      r2, [r7, #0x8c]          ; 020FEA5C 8c2097e5
	ldr      r0, [r2, #0x1d0]         ; 020FEA60 d00192e5
	cmp      r0, #0                   ; 020FEA64 000050e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FEA68 f087bd18
	ldr      r1, [r2, #0x1d4]         ; 020FEA6C d41192e5
	mov      r0, r6                   ; 020FEA70 0600a0e1
	orr      r1, r1, #0x200           ; 020FEA74 021c81e3
	str      r1, [r2, #0x1d4]         ; 020FEA78 d41182e5
	ldr      r1, [sl]                 ; 020FEA7C 00109ae5
	orr      r1, r1, #0x40            ; 020FEA80 401081e3
	str      r1, [sl]                 ; 020FEA84 00108ae5
	ldr      r1, [r7, #0x8c]          ; 020FEA88 8c1097e5
	ldr      r1, [r1, #0x28]          ; 020FEA8C 281091e5
	bl       Sub_020C6660             ; 020FEA90 f21effeb
	mov      r0, r6                   ; 020FEA94 0600a0e1
	bl       Sub_020E2DDC             ; 020FEA98 cf90ffeb
	mov      r0, r7                   ; 020FEA9C 0700a0e1
	mov      r1, sb                   ; 020FEAA0 0910a0e1
	bl       Sub_020FF2A4             ; 020FEAA4 fe0100eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FEAA8 f087bde8
.loc_020FEAAC:
	mov      sl, r6                   ; 020FEAAC 06a0a0e1
	bl       Sub_020E3354             ; 020FEAB0 2792ffeb
	cmp      r0, #0                   ; 020FEAB4 000050e3
	ldr      r1, [r7, #0x8c]          ; 020FEAB8 8c1097e5
	movne    sl, sb                   ; 020FEABC 09a0a011
	cmp      sl, #0                   ; 020FEAC0 00005ae3
	ldr      r0, [r1, #0x1d4]         ; 020FEAC4 d40191e5
	bne      .loc_020FEAEC            ; 020FEAC8 0700001a
	tst      r0, #0x2000              ; 020FEACC 020a10e3
	beq      .loc_020FEB0C            ; 020FEAD0 0d00000a
	ldr      r1, [r1, #0x28]          ; 020FEAD4 281091e5
	mov      r0, #1                   ; 020FEAD8 0100a0e3
	bl       Sub_020C6660             ; 020FEADC df1effeb
	mov      r0, r7                   ; 020FEAE0 0700a0e1
	mov      r1, #0                   ; 020FEAE4 0010a0e3
	b        .loc_020FEB08            ; 020FEAE8 060000ea
.loc_020FEAEC:
	tst      r0, #0x2000              ; 020FEAEC 020a10e3
	bne      .loc_020FEB0C            ; 020FEAF0 0500001a
	ldr      r1, [r1, #0x28]          ; 020FEAF4 281091e5
	mov      r0, #0                   ; 020FEAF8 0000a0e3
	bl       Sub_020C6660             ; 020FEAFC d71effeb
	mov      r0, r7                   ; 020FEB00 0700a0e1
	mov      r1, #1                   ; 020FEB04 0110a0e3
.loc_020FEB08:
	bl       Sub_020FF2A4             ; 020FEB08 e50100eb
.loc_020FEB0C:
	tst      r5, #1                   ; 020FEB0C 010015e3
	bne      .loc_020FEB28            ; 020FEB10 0400001a
	ldr      r0, [r7, #0x8c]          ; 020FEB14 8c0097e5
	add      r0, r0, #0x200           ; 020FEB18 020c80e2
	ldrsh    r0, [r0, #0x1a]          ; 020FEB1C fa01d0e1
	cmp      r4, r0                   ; 020FEB20 000054e1
	bne      .loc_020FEB54            ; 020FEB24 0a00001a
.loc_020FEB28:
	cmp      sl, #0                   ; 020FEB28 00005ae3
	bne      .loc_020FEB54            ; 020FEB2C 0800001a
	mov      r0, r7                   ; 020FEB30 0700a0e1
	bl       Sub_020FEF18             ; 020FEB34 f70000eb
	mov      r0, r7                   ; 020FEB38 0700a0e1
	mov      r1, #1                   ; 020FEB3C 0110a0e3
	bl       Sub_020FF2A4             ; 020FEB40 d70100eb
	ldr      r1, [r7, #0x8c]          ; 020FEB44 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020FEB48 d40191e5
	orr      r0, r0, #2               ; 020FEB4C 020080e3
	str      r0, [r1, #0x1d4]         ; 020FEB50 d40181e5
.loc_020FEB54:
	tst      r5, #2                   ; 020FEB54 020015e3
	bne      .loc_020FEB64            ; 020FEB58 0100001a
	cmp      r4, #6                   ; 020FEB5C 060054e3
	bne      .loc_020FEB6C            ; 020FEB60 0100001a
.loc_020FEB64:
	cmp      sl, #0                   ; 020FEB64 00005ae3
	moveq    r6, #1                   ; 020FEB68 0160a003
.loc_020FEB6C:
	cmp      r6, #1                   ; 020FEB6C 010056e3
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FEB70 f087bd18
	mov      r0, r7                   ; 020FEB74 0700a0e1
	bl       Sub_020FF214             ; 020FEB78 a50100eb
	mov      r0, r7                   ; 020FEB7C 0700a0e1
	mov      r1, #1                   ; 020FEB80 0110a0e3
	bl       Sub_020FF2A4             ; 020FEB84 c60100eb
	ldr      r0, [r7, #0x8c]          ; 020FEB88 8c0097e5
	ldr      r1, [r0, #0x28]          ; 020FEB8C 281090e5
	mov      r0, r8                   ; 020FEB90 0800a0e1
	bl       Sub_020C6660             ; 020FEB94 b11effeb
	mov      r0, r8                   ; 020FEB98 0800a0e1
	bl       Sub_020E2DDC             ; 020FEB9C 8e90ffeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020FEBA0 f087bde8


Sub_020FEBA4::
; General logic (not yet identified)
; arm at 0x020FEBA4, 0x110 bytes
; calls: Thunk_0207A3C0, Thunk_021116F4, Sub_020B8B0C, Sub_020E3354, Sub_020C6660, Sub_020FF2A4, Sub_020C8314, Sub_0208C1D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020FEBA4 f8432de9
	mov      r8, r0                   ; 020FEBA8 0080a0e1
	ldr      r0, [r8, #0x8c]          ; 020FEBAC 8c0098e5
	mov      sb, #1                   ; 020FEBB0 0190a0e3
	ldr      r0, [r0, #0x1d4]         ; 020FEBB4 d40190e5
	mov      r4, #0                   ; 020FEBB8 0040a0e3
	tst      r0, #0x10000000          ; 020FEBBC 010210e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020FEBC0 f883bd18
	bl       Thunk_0207A3C0           ; 020FEBC4 fdedfdeb
	mov      r5, r0                   ; 020FEBC8 0050a0e1
	mov      r0, r4                   ; 020FEBCC 0400a0e1
	bl       Thunk_021116F4           ; 020FEBD0 c74a00eb
	mov      r6, #7                   ; 020FEBD4 0760a0e3
	mov      r1, r0                   ; 020FEBD8 0010a0e1
	mov      r0, r4                   ; 020FEBDC 0400a0e1
	mov      r2, r6                   ; 020FEBE0 0620a0e1
	bl       Sub_020B8B0C             ; 020FEBE4 c8e7feeb
	mov      r0, r4                   ; 020FEBE8 0400a0e1
	bl       Thunk_021116F4           ; 020FEBEC c04a00eb
	mov      r1, r0                   ; 020FEBF0 0010a0e1
	mov      r2, r6                   ; 020FEBF4 0620a0e1
	mov      r0, sb                   ; 020FEBF8 0900a0e1
	bl       Sub_020B8B0C             ; 020FEBFC c2e7feeb
	mov      r7, r0                   ; 020FEC00 0070a0e1
	mov      r6, r4                   ; 020FEC04 0460a0e1
	bl       Sub_020E3354             ; 020FEC08 d191ffeb
	cmp      r0, #0                   ; 020FEC0C 000050e3
	ldr      r1, [r8, #0x8c]          ; 020FEC10 8c1098e5
	movne    r6, sb                   ; 020FEC14 0960a011
	cmp      r6, #0                   ; 020FEC18 000056e3
	ldr      r0, [r1, #0x1d4]         ; 020FEC1C d40191e5
	bne      .loc_020FEC44            ; 020FEC20 0700001a
	tst      r0, #0x2000              ; 020FEC24 020a10e3
	beq      .loc_020FEC64            ; 020FEC28 0d00000a
	ldr      r1, [r1, #0x28]          ; 020FEC2C 281091e5
	mov      r0, #1                   ; 020FEC30 0100a0e3
	bl       Sub_020C6660             ; 020FEC34 891effeb
	mov      r0, r8                   ; 020FEC38 0800a0e1
	mov      r1, #0                   ; 020FEC3C 0010a0e3
	b        .loc_020FEC60            ; 020FEC40 060000ea
.loc_020FEC44:
	tst      r0, #0x2000              ; 020FEC44 020a10e3
	bne      .loc_020FEC64            ; 020FEC48 0500001a
	ldr      r1, [r1, #0x28]          ; 020FEC4C 281091e5
	mov      r0, #0                   ; 020FEC50 0000a0e3
	bl       Sub_020C6660             ; 020FEC54 811effeb
	mov      r0, r8                   ; 020FEC58 0800a0e1
	mov      r1, #1                   ; 020FEC5C 0110a0e3
.loc_020FEC60:
	bl       Sub_020FF2A4             ; 020FEC60 8f0100eb
.loc_020FEC64:
	tst      r5, #2                   ; 020FEC64 020015e3
	bne      .loc_020FEC74            ; 020FEC68 0100001a
	cmp      r7, #6                   ; 020FEC6C 060057e3
	bne      .loc_020FEC7C            ; 020FEC70 0100001a
.loc_020FEC74:
	cmp      r6, #0                   ; 020FEC74 000056e3
	moveq    r4, #1                   ; 020FEC78 0140a003
.loc_020FEC7C:
	cmp      r4, #0                   ; 020FEC7C 000054e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020FEC80 f883bd08
	cmp      r4, #1                   ; 020FEC84 010054e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020FEC88 f883bd18
	mov      r0, r8                   ; 020FEC8C 0800a0e1
	mov      r1, #1                   ; 020FEC90 0110a0e3
	bl       Sub_020FF2A4             ; 020FEC94 820100eb
	bl       Sub_020C8314             ; 020FEC98 9d25ffeb
	ldr      r1, [r8, #0x8c]          ; 020FEC9C 8c1098e5
	mov      r2, #0x2d                ; 020FECA0 2d20a0e3
	mov      r0, #2                   ; 020FECA4 0200a0e3
	str      r2, [r1, #0x1d8]         ; 020FECA8 d82181e5
	bl       Sub_0208C1D4             ; 020FECAC 4835feeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020FECB0 f883bde8


Sub_020FECB4::
; General logic (not yet identified)
; arm at 0x020FECB4, 0x210 bytes
; calls: Thunk_0207A3C0, Sub_020B8A98, Thunk_020EA250, Sub_020FF160, Sub_020C69F4, Sub_020E2F1C, Sub_020E2E8C, Sub_020B8A78 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020FECB4 f8402de9
	sub      sp, sp, #8               ; 020FECB8 08d04de2
	mov      r7, r0                   ; 020FECBC 0070a0e1
	ldr      r1, [r7, #0x8c]          ; 020FECC0 8c1097e5
	mov      r4, #0                   ; 020FECC4 0040a0e3
	ldr      r0, [r1, #0x1d4]         ; 020FECC8 d40191e5
	tst      r0, #0x10000000          ; 020FECCC 010210e3
	addne    sp, sp, #8               ; 020FECD0 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 020FECD4 f880bd18
	tst      r0, #0x200               ; 020FECD8 020c10e3
	addne    sp, sp, #8               ; 020FECDC 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 020FECE0 f880bd18
	tst      r0, #0x2000              ; 020FECE4 020a10e3
	add      r0, r1, #0x200           ; 020FECE8 020c81e2
	ldrsh    r0, [r0, #0x10]          ; 020FECEC f001d0e1
	mov      r5, r4                   ; 020FECF0 0450a0e1
	movne    r5, #1                   ; 020FECF4 0150a013
	cmp      r0, #0                   ; 020FECF8 000050e3
	addle    sp, sp, #8               ; 020FECFC 08d08dd2
	pople    {r3, r4, r5, r6, r7, pc} ; 020FED00 f880bdd8
	bl       Thunk_0207A3C0           ; 020FED04 adedfdeb
	ldr      r0, [r7, #0x8c]          ; 020FED08 8c0097e5
	add      r1, r0, #0x200           ; 020FED0C 021c80e2
	add      r0, r0, #0x19c           ; 020FED10 670f80e2
	ldrsh    r6, [r1, #0x1e]          ; 020FED14 fe61d1e1
	bl       Sub_020B8A98             ; 020FED18 5ee7feeb
	ldr      r1, [r7, #0x8c]          ; 020FED1C 8c1097e5
	add      r0, r1, #0x100           ; 020FED20 010c81e2
	ldrsh    r0, [r0, #0xa2]          ; 020FED24 f20ad0e1
	cmp      r0, #1                   ; 020FED28 010050e3
	ldreq    r0, [r1, #0x1d4]         ; 020FED2C d4019105
	orreq    r0, r0, #2               ; 020FED30 02008003
	streq    r0, [r1, #0x1d4]         ; 020FED34 d4018105
	bl       Thunk_020EA250           ; 020FED38 44adffeb
	cmp      r0, #2                   ; 020FED3C 020050e3
	cmpeq    r5, #0                   ; 020FED40 00005503
	bne      .loc_020FED78            ; 020FED44 0b00001a
	ldr      r0, [r7, #0x8c]          ; 020FED48 8c0097e5
	add      r0, r0, #0x200           ; 020FED4C 020c80e2
	ldrsh    r1, [r0, #0x1e]          ; 020FED50 fe11d0e1
	add      r1, r1, #1               ; 020FED54 011081e2
	strh     r1, [r0, #0x1e]          ; 020FED58 be11c0e1
	ldr      r0, [r7, #0x8c]          ; 020FED5C 8c0097e5
	add      r0, r0, #0x200           ; 020FED60 020c80e2
	ldrsh    r1, [r0, #0x1e]          ; 020FED64 fe11d0e1
	cmp      r1, #7                   ; 020FED68 070051e3
	movgt    r1, #0                   ; 020FED6C 0010a0c3
	strhgt   r1, [r0, #0x1e]          ; 020FED70 be11c0c1
	b        .loc_020FEDB0            ; 020FED74 0d0000ea
.loc_020FED78:
	cmp      r0, #1                   ; 020FED78 010050e3
	cmpeq    r5, #0                   ; 020FED7C 00005503
	bne      .loc_020FEDD4            ; 020FED80 1300001a
	ldr      r0, [r7, #0x8c]          ; 020FED84 8c0097e5
	add      r0, r0, #0x200           ; 020FED88 020c80e2
	ldrsh    r1, [r0, #0x1e]          ; 020FED8C fe11d0e1
	sub      r1, r1, #1               ; 020FED90 011041e2
	strh     r1, [r0, #0x1e]          ; 020FED94 be11c0e1
	ldr      r0, [r7, #0x8c]          ; 020FED98 8c0097e5
	add      r0, r0, #0x200           ; 020FED9C 020c80e2
	ldrsh    r1, [r0, #0x1e]          ; 020FEDA0 fe11d0e1
	cmp      r1, #0                   ; 020FEDA4 000051e3
	movlt    r1, #7                   ; 020FEDA8 0710a0b3
	strhlt   r1, [r0, #0x1e]          ; 020FEDAC be11c0b1
.loc_020FEDB0:
	ldr      r1, [r7, #0x8c]          ; 020FEDB0 8c1097e5
	mov      r0, r6                   ; 020FEDB4 0600a0e1
	add      r1, r1, #0x200           ; 020FEDB8 021c81e2
	ldrsh    r1, [r1, #0x1e]          ; 020FEDBC fe11d1e1
	bl       Sub_020FF160             ; 020FEDC0 e60000eb
	ldr      r1, [r7, #0x8c]          ; 020FEDC4 8c1097e5
	mov      r4, #1                   ; 020FEDC8 0140a0e3
	add      r1, r1, #0x200           ; 020FEDCC 021c81e2
	strh     r0, [r1, #0x1e]          ; 020FEDD0 be01c1e1
.loc_020FEDD4:
	cmp      r4, #1                   ; 020FEDD4 010054e3
	bne      .loc_020FEDEC            ; 020FEDD8 0300001a
	ldr      r0, [r7, #0x8c]          ; 020FEDDC 8c0097e5
	add      r0, r0, #0x200           ; 020FEDE0 020c80e2
	ldrsh    r0, [r0, #0x1e]          ; 020FEDE4 fe01d0e1
	bl       Sub_020C69F4             ; 020FEDE8 011fffeb
.loc_020FEDEC:
	add      r0, sp, #6               ; 020FEDEC 06008de2
	add      r1, sp, #4               ; 020FEDF0 04108de2
	add      r2, sp, #2               ; 020FEDF4 02208de2
	add      r3, sp, #0               ; 020FEDF8 00308de2
	bl       Sub_020E2F1C             ; 020FEDFC 4690ffeb
	bl       Sub_020E2E8C             ; 020FEE00 2190ffeb
	ldr      r3, [r7, #0x8c]          ; 020FEE04 8c3097e5
	ldr      r2, [r3, #0x1e4]         ; 020FEE08 e42193e5
	ldr      r4, [r3, #0x1e0]         ; 020FEE0C e04193e5
	cmp      r1, r2                   ; 020FEE10 020051e1
	cmpeq    r0, r4                   ; 020FEE14 04005001
	beq      .loc_020FEE7C            ; 020FEE18 1700000a
	str      r0, [r3, #0x1e0]         ; 020FEE1C e00183e5
	str      r1, [r3, #0x1e4]         ; 020FEE20 e41183e5
	ldr      r1, [r7, #0x8c]          ; 020FEE24 8c1097e5
	mov      r2, #0                   ; 020FEE28 0020a0e3
	ldr      r0, [r1, #0x1d4]         ; 020FEE2C d40191e5
	sub      r3, r2, #1               ; 020FEE30 013042e2
	orr      r0, r0, #1               ; 020FEE34 010080e3
	str      r0, [r1, #0x1d4]         ; 020FEE38 d40181e5
	ldr      r0, [r7, #0x8c]          ; 020FEE3C 8c0097e5
	mov      r1, #0xf                 ; 020FEE40 0f10a0e3
	add      r0, r0, #0x19c           ; 020FEE44 670f80e2
	bl       Sub_020B8A78             ; 020FEE48 0ae7feeb
	ldr      r0, [r7, #0x8c]          ; 020FEE4C 8c0097e5
	ldrsh    r1, [sp, #4]             ; 020FEE50 f410dde1
	add      r0, r0, #0x200           ; 020FEE54 020c80e2
	strh     r1, [r0, #0x18]          ; 020FEE58 b811c0e1
	ldr      r0, [r7, #0x8c]          ; 020FEE5C 8c0097e5
	ldrsh    r1, [sp, #2]             ; 020FEE60 f210dde1
	add      r0, r0, #0x200           ; 020FEE64 020c80e2
	strh     r1, [r0, #0x1a]          ; 020FEE68 ba11c0e1
	ldr      r0, [r7, #0x8c]          ; 020FEE6C 8c0097e5
	ldrsh    r1, [sp]                 ; 020FEE70 f010dde1
	add      r0, r0, #0x200           ; 020FEE74 020c80e2
	strh     r1, [r0, #0x1c]          ; 020FEE78 bc11c0e1
.loc_020FEE7C:
	ldr      r1, [r7, #0x8c]          ; 020FEE7C 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020FEE80 d40191e5
	tst      r0, #2                   ; 020FEE84 020010e3
	addeq    sp, sp, #8               ; 020FEE88 08d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 020FEE8C f880bd08
	ldr      r2, [r1, #0x1e4]         ; 020FEE90 e42191e5
	ldr      r1, [r1, #0x1e0]         ; 020FEE94 e01191e5
	cmp      r2, #0                   ; 020FEE98 000052e3
	cmpeq    r1, #0                   ; 020FEE9C 00005103
	beq      .loc_020FEEAC            ; 020FEEA0 0100000a
	mov      r0, r7                   ; 020FEEA4 0700a0e1
	bl       Sub_020FEEC4             ; 020FEEA8 050000eb
.loc_020FEEAC:
	ldr      r1, [r7, #0x8c]          ; 020FEEAC 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020FEEB0 d40191e5
	bic      r0, r0, #2               ; 020FEEB4 0200c0e3
	str      r0, [r1, #0x1d4]         ; 020FEEB8 d40181e5
	add      sp, sp, #8               ; 020FEEBC 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020FEEC0 f880bde8


Sub_020FEEC4::
; General logic (not yet identified)
; arm at 0x020FEEC4, 0x54 bytes
; calls: DigimonFindByUid, Sub_020BBA54
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020FEEC4 18402de9
	sub      sp, sp, #0x14            ; 020FEEC8 14d04de2
	ldr      r3, [r0, #0x1c]          ; 020FEECC 1c3090e5
	mov      r0, r1                   ; 020FEED0 0100a0e1
	rsb      r1, r3, #1               ; 020FEED4 011063e2
	lsl      r3, r1, #0x10            ; 020FEED8 0138a0e1
	mov      ip, #0xd                 ; 020FEEDC 0dc0a0e3
	mov      r1, r2                   ; 020FEEE0 0210a0e1
	str      ip, [sp, #4]             ; 020FEEE4 04c08de5
	asr      r4, r3, #0x10            ; 020FEEE8 4348a0e1
	bl       DigimonFindByUid         ; 020FEEEC eebbfeeb
	add      r1, sp, #4               ; 020FEEF0 04108de2
	str      r0, [sp, #8]             ; 020FEEF4 08008de5
	sub      ip, sp, #0xc             ; 020FEEF8 0cc04de2
	ldm      r1, {r0, r1, r2, r3}     ; 020FEEFC 0f0091e8
	stm      ip, {r0, r1, r2, r3}     ; 020FEF00 0f008ce8
	mov      r0, r4                   ; 020FEF04 0400a0e1
	ldm      ip, {r1, r2, r3}         ; 020FEF08 0e009ce8
	bl       Sub_020BBA54             ; 020FEF0C d0f2feeb
	add      sp, sp, #0x14            ; 020FEF10 14d08de2
	pop      {r3, r4, pc}             ; 020FEF14 1880bde8


Sub_020FEF18::
; General logic (not yet identified)
; arm at 0x020FEF18, 0x30 bytes
; calls: DigimonFindByUid
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020FEF18 f0432de9
	sub      sp, sp, #0x24            ; 020FEF1C 24d04de2
	mov      sb, r0                   ; 020FEF20 0090a0e1
	ldr      r1, [sb, #0x8c]          ; 020FEF24 8c1099e5
	ldr      r0, [r1, #0x1e0]         ; 020FEF28 e00191e5
	ldr      r1, [r1, #0x1e4]         ; 020FEF2C e41191e5
	bl       DigimonFindByUid         ; 020FEF30 ddbbfeeb
	movs     r7, r0                   ; 020FEF34 0070b0e1
	addeq    sp, sp, #0x24            ; 020FEF38 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 020FEF3C f083bd08
	mov      r5, #0                   ; 020FEF40 0050a0e3
	add      r4, sp, #0xc             ; 020FEF44 0c408de2


Sub_020FEF48::
; General logic (not yet identified)
; arm at 0x020FEF48, 0x34 bytes
; calls: Sub_021116E0, Sub_020FEF48
; called from 1 known site(s)
	.arm
	lsl      r0, r5, #1               ; 020FEF48 8500a0e1
	bl       Sub_021116E0             ; 020FEF4C e34900eb
	add      r1, r5, #1               ; 020FEF50 011085e2
	lsl      r2, r5, #1               ; 020FEF54 8520a0e1
	lsl      r1, r1, #0x10            ; 020FEF58 0118a0e1
	asr      r5, r1, #0x10            ; 020FEF5C 4158a0e1
	strh     r0, [r4, r2]             ; 020FEF60 b20084e1
	cmp      r5, #4                   ; 020FEF64 040055e3
	blt      Sub_020FEF48             ; 020FEF68 f6ffffba
	mov      r8, #0                   ; 020FEF6C 0080a0e3
	mov      r6, #1                   ; 020FEF70 0160a0e3
	add      r5, sp, #0xc             ; 020FEF74 0c508de2
	add      r4, sp, #0x14            ; 020FEF78 14408de2


Sub_020FEF7C::
; General logic (not yet identified)
; arm at 0x020FEF7C, 0xBC bytes
; calls: UiMsgSlotGetString, Sub_020FEF7C, Sub_020C651C, Sub_020C6660, Sub_020E2DDC
; called from 1 known site(s)
	.arm
	lsl      r0, r8, #1               ; 020FEF7C 8800a0e1
	ldrsh    r2, [r5, r0]             ; 020FEF80 f02095e1
	mov      r0, sb                   ; 020FEF84 0900a0e1
	mov      r1, r6                   ; 020FEF88 0610a0e1
	bl       UiMsgSlotGetString       ; 020FEF8C 6c24ffeb
	add      r1, r8, #1               ; 020FEF90 011088e2
	add      r2, r4, r8, lsl #2       ; 020FEF94 082184e0
	lsl      r1, r1, #0x10            ; 020FEF98 0118a0e1
	asr      r8, r1, #0x10            ; 020FEF9C 4188a0e1
	str      r0, [r2, #4]             ; 020FEFA0 040082e5
	cmp      r8, #3                   ; 020FEFA4 030058e3
	blt      Sub_020FEF7C             ; 020FEFA8 f3ffffba
	ldr      r0, [sb, #0x8c]          ; 020FEFAC 8c0099e5
	ldr      r0, [r0, #0x1d4]         ; 020FEFB0 d40190e5
	tst      r0, #0x20                ; 020FEFB4 200010e3
	beq      .loc_020FEFD0            ; 020FEFB8 0400000a
	ldrsh    r2, [sp, #0x12]          ; 020FEFBC f221dde1
	mov      r0, sb                   ; 020FEFC0 0900a0e1
	mov      r1, r6                   ; 020FEFC4 0610a0e1
	bl       UiMsgSlotGetString       ; 020FEFC8 5d24ffeb
	str      r0, [sp, #0x18]          ; 020FEFCC 18008de5
.loc_020FEFD0:
	add      r0, r7, #0xe             ; 020FEFD0 0e0087e2
	str      r0, [sp, #0x14]          ; 020FEFD4 14008de5
	mov      r0, #0x10000             ; 020FEFD8 0108a0e3
	str      r0, [sp]                 ; 020FEFDC 00008de5
	mov      r4, #0                   ; 020FEFE0 0040a0e3
	str      r4, [sp, #4]             ; 020FEFE4 04408de5
	ldr      r0, [sb, #0x8c]          ; 020FEFE8 8c0099e5
	add      r3, sp, #0x18            ; 020FEFEC 18308de2
	ldr      r1, [r0, #0x28]          ; 020FEFF0 281090e5
	mov      r0, sb                   ; 020FEFF4 0900a0e1
	str      r1, [sp, #8]             ; 020FEFF8 08108de5
	ldr      r2, [sp, #0x14]          ; 020FEFFC 14209de5
	mov      r1, #3                   ; 020FF000 0310a0e3
	bl       Sub_020C651C             ; 020FF004 441dffeb
	ldr      r2, [sb, #0x8c]          ; 020FF008 8c2099e5
	mov      r0, r4                   ; 020FF00C 0400a0e1
	ldr      r1, [r2, #0x1d4]         ; 020FF010 d41192e5
	orr      r1, r1, #4               ; 020FF014 041081e3
	str      r1, [r2, #0x1d4]         ; 020FF018 d41182e5
	ldr      r1, [sb, #0x8c]          ; 020FF01C 8c1099e5
	ldr      r1, [r1, #0x28]          ; 020FF020 281091e5
	bl       Sub_020C6660             ; 020FF024 8d1dffeb
	mov      r0, r4                   ; 020FF028 0400a0e1
	bl       Sub_020E2DDC             ; 020FF02C 6a8fffeb
	add      sp, sp, #0x24            ; 020FF030 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020FF034 f083bde8


Sub_020FF038::
; Leaf function (calls nothing)
; arm at 0x020FF038, 0x1C bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020FF038 38402de9
	ldr      r0, [r0, #0x8c]          ; 020FF03C 8c0090e5
	mov      r4, r1                   ; 020FF040 0140a0e1
	ldr      r0, [r0, #0x1d4]         ; 020FF044 d40190e5
	tst      r0, #0x20                ; 020FF048 200010e3
	beq      .loc_020FF084            ; 020FF04C 0c00000a
	mov      r5, #0                   ; 020FF050 0050a0e3


Sub_020FF054::
; General logic (not yet identified)
; arm at 0x020FF054, 0x3C bytes
; calls: Sub_020C8C80, Sub_020FF054
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020FF054 0400a0e1
	mov      r1, r5                   ; 020FF058 0510a0e1
	bl       Sub_020C8C80             ; 020FF05C 0727ffeb
	cmp      r0, #1                   ; 020FF060 010050e3
	moveq    r0, r5                   ; 020FF064 0500a001
	popeq    {r3, r4, r5, pc}         ; 020FF068 3880bd08
	add      r0, r5, #1               ; 020FF06C 010085e2
	lsl      r0, r0, #0x10            ; 020FF070 0008a0e1
	asr      r5, r0, #0x10            ; 020FF074 4058a0e1
	cmp      r5, #6                   ; 020FF078 060055e3
	blt      Sub_020FF054             ; 020FF07C f4ffffba
	b        .loc_020FF0BC            ; 020FF080 0d0000ea
.loc_020FF084:
	tst      r0, #0x10                ; 020FF084 100010e3
	beq      .loc_020FF0BC            ; 020FF088 0b00000a
	mov      r5, #0                   ; 020FF08C 0050a0e3


Sub_020FF090::
; General logic (not yet identified)
; arm at 0x020FF090, 0x34 bytes
; calls: Sub_020C8C80, Sub_020FF090
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 020FF090 0400a0e1
	mov      r1, r5                   ; 020FF094 0510a0e1
	bl       Sub_020C8C80             ; 020FF098 f826ffeb
	cmp      r0, #1                   ; 020FF09C 010050e3
	moveq    r0, r5                   ; 020FF0A0 0500a001
	popeq    {r3, r4, r5, pc}         ; 020FF0A4 3880bd08
	add      r0, r5, #1               ; 020FF0A8 010085e2
	lsl      r0, r0, #0x10            ; 020FF0AC 0008a0e1
	asr      r5, r0, #0x10            ; 020FF0B0 4058a0e1
	cmp      r5, #6                   ; 020FF0B4 060055e3
	blt      Sub_020FF090             ; 020FF0B8 f4ffffba
.loc_020FF0BC:
	mvn      r0, #0                   ; 020FF0BC 0000e0e3
	pop      {r3, r4, r5, pc}         ; 020FF0C0 3880bde8


Sub_020FF0C4::
; General logic (not yet identified)
; arm at 0x020FF0C4, 0x9C bytes
; calls: Sub_021116E0, UiMsgSlotGetString, Sub_020C65D0, Sub_020C6660, Sub_020E2DDC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020FF0C4 70402de9
	sub      sp, sp, #0x10            ; 020FF0C8 10d04de2
	mov      r4, r0                   ; 020FF0CC 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020FF0D0 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 020FF0D4 d40190e5
	tst      r0, #0x10                ; 020FF0D8 100010e3
	addne    r0, r1, #6               ; 020FF0DC 06008112
	lslne    r0, r0, #0x10            ; 020FF0E0 0008a011
	asrne    r1, r0, #0x10            ; 020FF0E4 4018a011
	add      r0, r1, #4               ; 020FF0E8 040081e2
	lsl      r0, r0, #1               ; 020FF0EC 8000a0e1
	bl       Sub_021116E0             ; 020FF0F0 7a4900eb
	mov      r6, #1                   ; 020FF0F4 0160a0e3
	mov      r2, r0                   ; 020FF0F8 0020a0e1
	mov      r0, r4                   ; 020FF0FC 0400a0e1
	mov      r1, r6                   ; 020FF100 0610a0e1
	bl       UiMsgSlotGetString       ; 020FF104 0e24ffeb
	str      r0, [sp, #8]             ; 020FF108 08008de5
	mov      r5, #0                   ; 020FF10C 0050a0e3
	str      r6, [sp]                 ; 020FF110 00608de5
	sub      r0, r6, #2               ; 020FF114 020046e2
	str      r0, [sp, #4]             ; 020FF118 04008de5
	add      r3, sp, #8               ; 020FF11C 08308de2
	mov      r0, r4                   ; 020FF120 0400a0e1
	mov      r1, r6                   ; 020FF124 0610a0e1
	mov      r2, r5                   ; 020FF128 0520a0e1
	bl       Sub_020C65D0             ; 020FF12C 271dffeb
	ldr      r2, [r4, #0x8c]          ; 020FF130 8c2094e5
	mov      r0, r5                   ; 020FF134 0500a0e1
	ldr      r1, [r2, #0x1d4]         ; 020FF138 d41192e5
	orr      r1, r1, #8               ; 020FF13C 081081e3
	str      r1, [r2, #0x1d4]         ; 020FF140 d41182e5
	ldr      r1, [r4, #0x8c]          ; 020FF144 8c1094e5
	ldr      r1, [r1, #0x28]          ; 020FF148 281091e5
	bl       Sub_020C6660             ; 020FF14C 431dffeb
	mov      r0, r5                   ; 020FF150 0500a0e1
	bl       Sub_020E2DDC             ; 020FF154 208fffeb
	add      sp, sp, #0x10            ; 020FF158 10d08de2
	pop      {r4, r5, r6, pc}         ; 020FF15C 7080bde8


Sub_020FF160::
; General logic (not yet identified)
; arm at 0x020FF160, 0xB4 bytes
; calls: Sub_020AE81C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020FF160 38402de9
	mov      r5, r0                   ; 020FF164 0050a0e1
	mov      r4, r1                   ; 020FF168 0140a0e1
	bl       Sub_020AE81C             ; 020FF16C aabdfeeb
	cmp      r0, #0                   ; 020FF170 000050e3
	bne      .loc_020FF198            ; 020FF174 0700001a
	cmp      r5, #0                   ; 020FF178 000055e3
	cmpeq    r4, #1                   ; 020FF17C 01005403
	moveq    r4, #5                   ; 020FF180 0540a003
	beq      .loc_020FF20C            ; 020FF184 2000000a
	cmp      r5, #5                   ; 020FF188 050055e3
	cmpeq    r4, #4                   ; 020FF18C 04005403
	moveq    r4, #0                   ; 020FF190 0040a003
	b        .loc_020FF20C            ; 020FF194 1c0000ea
.loc_020FF198:
	cmp      r0, #1                   ; 020FF198 010050e3
	bne      .loc_020FF1C0            ; 020FF19C 0700001a
	cmp      r5, #1                   ; 020FF1A0 010055e3
	cmpeq    r4, #2                   ; 020FF1A4 02005403
	moveq    r4, #5                   ; 020FF1A8 0540a003
	beq      .loc_020FF20C            ; 020FF1AC 1600000a
	cmp      r5, #5                   ; 020FF1B0 050055e3
	cmpeq    r4, #4                   ; 020FF1B4 04005403
	moveq    r4, #1                   ; 020FF1B8 0140a003
	b        .loc_020FF20C            ; 020FF1BC 120000ea
.loc_020FF1C0:
	cmp      r0, #2                   ; 020FF1C0 020050e3
	bne      .loc_020FF1E8            ; 020FF1C4 0700001a
	cmp      r5, #2                   ; 020FF1C8 020055e3
	cmpeq    r4, #3                   ; 020FF1CC 03005403
	moveq    r4, #5                   ; 020FF1D0 0540a003
	beq      .loc_020FF20C            ; 020FF1D4 0c00000a
	cmp      r5, #5                   ; 020FF1D8 050055e3
	cmpeq    r4, #4                   ; 020FF1DC 04005403
	moveq    r4, #2                   ; 020FF1E0 0240a003
	b        .loc_020FF20C            ; 020FF1E4 080000ea
.loc_020FF1E8:
	cmp      r0, #3                   ; 020FF1E8 030050e3
	bne      .loc_020FF20C            ; 020FF1EC 0600001a
	cmp      r5, #3                   ; 020FF1F0 030055e3
	cmpeq    r4, #4                   ; 020FF1F4 04005403
	moveq    r4, #5                   ; 020FF1F8 0540a003
	beq      .loc_020FF20C            ; 020FF1FC 0200000a
	cmp      r5, #5                   ; 020FF200 050055e3
	cmpeq    r4, #4                   ; 020FF204 04005403
	moveq    r4, #3                   ; 020FF208 0340a003
.loc_020FF20C:
	mov      r0, r4                   ; 020FF20C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020FF210 3880bde8


Sub_020FF214::
; Leaf function (calls nothing)
; arm at 0x020FF214, 0x1C bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020FF214 f0412de9
	sub      sp, sp, #0x20            ; 020FF218 20d04de2
	mov      r5, r0                   ; 020FF21C 0050a0e1
	mov      r4, #0                   ; 020FF220 0040a0e3
	add      r8, sp, #8               ; 020FF224 08808de2
	mov      r7, #1                   ; 020FF228 0170a0e3
	add      r6, sp, #0x10            ; 020FF22C 10608de2


Sub_020FF230::
; General logic (not yet identified)
; arm at 0x020FF230, 0x74 bytes
; calls: Sub_021116E0, UiMsgSlotGetString, Sub_020FF230, Sub_020C65D0
; called from 1 known site(s)
	.arm
	add      r0, r4, #0x10            ; 020FF230 100084e2
	lsl      r0, r0, #1               ; 020FF234 8000a0e1
	bl       Sub_021116E0             ; 020FF238 284900eb
	lsl      r1, r4, #1               ; 020FF23C 8410a0e1
	strh     r0, [r8, r1]             ; 020FF240 b10088e1
	ldrsh    r2, [r8, r1]             ; 020FF244 f12098e1
	mov      r0, r5                   ; 020FF248 0500a0e1
	mov      r1, r7                   ; 020FF24C 0710a0e1
	bl       UiMsgSlotGetString       ; 020FF250 bb23ffeb
	add      r1, r4, #1               ; 020FF254 011084e2
	lsl      r1, r1, #0x10            ; 020FF258 0118a0e1
	str      r0, [r6, r4, lsl #2]     ; 020FF25C 040186e7
	asr      r4, r1, #0x10            ; 020FF260 4148a0e1
	cmp      r4, #3                   ; 020FF264 030054e3
	blt      Sub_020FF230             ; 020FF268 f0ffffba
	str      r7, [sp]                 ; 020FF26C 00708de5
	mvn      r0, #0                   ; 020FF270 0000e0e3
	str      r0, [sp, #4]             ; 020FF274 04008de5
	ldr      r2, [sp, #0x10]          ; 020FF278 10209de5
	add      r3, sp, #0x14            ; 020FF27C 14308de2
	mov      r0, r5                   ; 020FF280 0500a0e1
	mov      r1, #2                   ; 020FF284 0210a0e3
	bl       Sub_020C65D0             ; 020FF288 d01cffeb
	ldr      r1, [r5, #0x8c]          ; 020FF28C 8c1095e5
	ldr      r0, [r1, #0x1d4]         ; 020FF290 d40191e5
	orr      r0, r0, #0x100           ; 020FF294 010c80e3
	str      r0, [r1, #0x1d4]         ; 020FF298 d40181e5
	add      sp, sp, #0x20            ; 020FF29C 20d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020FF2A0 f081bde8


Sub_020FF2A4::
; General logic (not yet identified)
; arm at 0x020FF2A4, 0x30 bytes
; calls: Sub_020E2DB4, Thunk_020EA1C4
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 020FF2A4 10402de9
	movs     r4, r1                   ; 020FF2A8 0140b0e1
	ldr      r1, [r0, #0x8c]          ; 020FF2AC 8c1090e5
	ldr      r0, [r1, #0x1d4]         ; 020FF2B0 d40191e5
	biceq    r0, r0, #0x2000          ; 020FF2B4 020ac003
	orrne    r0, r0, #0x2000          ; 020FF2B8 020a8013
	str      r0, [r1, #0x1d4]         ; 020FF2BC d40181e5
	mov      r0, r4                   ; 020FF2C0 0400a0e1
	bl       Sub_020E2DB4             ; 020FF2C4 ba8effeb
	mov      r0, r4                   ; 020FF2C8 0400a0e1
	bl       Thunk_020EA1C4           ; 020FF2CC bcabffeb
	pop      {r4, pc}                 ; 020FF2D0 1080bde8


Sub_020FF2D4::
; General logic (not yet identified)
; arm at 0x020FF2D4, 0x188 bytes
; calls: Thunk_0210281C, Thunk_021018A8, Thunk_021008EC, Sub_02111704, Sub_020C7E50, Sub_0211174C, Sub_020B802C, ResourceRefAcquire
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020FF2D4 f8432de9
	sub      sp, sp, #8               ; 020FF2D8 08d04de2
	mov      r4, r0                   ; 020FF2DC 0040a0e1
	ldr      r0, [r4, #0x8c]          ; 020FF2E0 8c0094e5
	mov      r1, #0                   ; 020FF2E4 0010a0e3
	add      r0, r0, #0x100           ; 020FF2E8 010c80e2
	strh     r1, [r0, #0xea]          ; 020FF2EC ba1ec0e1
	ldr      r0, [r4, #0x34]          ; 020FF2F0 340094e5
	cmp      r0, #0x4f                ; 020FF2F4 4f0050e3
	bne      .loc_020FF314            ; 020FF2F8 0500001a
	ldr      r1, [r4, #0x8c]          ; 020FF2FC 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020FF300 d40191e5
	orr      r0, r0, #0x10            ; 020FF304 100080e3
	str      r0, [r1, #0x1d4]         ; 020FF308 d40181e5
	bl       Thunk_0210281C           ; 020FF30C 420d00eb
	b        .loc_020FF350            ; 020FF310 0e0000ea
.loc_020FF314:
	cmp      r0, #0x53                ; 020FF314 530050e3
	bne      .loc_020FF334            ; 020FF318 0500001a
	ldr      r1, [r4, #0x8c]          ; 020FF31C 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020FF320 d40191e5
	orr      r0, r0, #0x20            ; 020FF324 200080e3
	str      r0, [r1, #0x1d4]         ; 020FF328 d40181e5
	bl       Thunk_021018A8           ; 020FF32C 5d0900eb
	b        .loc_020FF350            ; 020FF330 060000ea
.loc_020FF334:
	cmp      r0, #0x5d                ; 020FF334 5d0050e3
	bne      .loc_020FF35C            ; 020FF338 0700001a
	ldr      r1, [r4, #0x8c]          ; 020FF33C 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020FF340 d40191e5
	orr      r0, r0, #0x40            ; 020FF344 400080e3
	str      r0, [r1, #0x1d4]         ; 020FF348 d40181e5
	bl       Thunk_021008EC           ; 020FF34C 660500eb
.loc_020FF350:
	ldr      r1, [r0]                 ; 020FF350 001090e5
	orr      r1, r1, #2               ; 020FF354 021081e3
	str      r1, [r0]                 ; 020FF358 001080e5
.loc_020FF35C:
	ldr      r1, [r4, #0x4c]          ; 020FF35C 4c1094e5
	ldr      r0, [r4, #0x8c]          ; 020FF360 8c0094e5
	ldrsh    r2, [r1]                 ; 020FF364 f020d1e1
	mov      r7, #0                   ; 020FF368 0070a0e3
	add      r1, r0, #0x100           ; 020FF36C 011c80e2
	mov      r0, r7                   ; 020FF370 0700a0e1
	strh     r2, [r1, #0xea]          ; 020FF374 ba2ec1e1
	bl       Sub_02111704             ; 020FF378 e14800eb
	mov      r6, #1                   ; 020FF37C 0160a0e3
	mov      r1, r0                   ; 020FF380 0010a0e1
	mov      r0, r4                   ; 020FF384 0400a0e1
	mov      r2, r6                   ; 020FF388 0620a0e1
	bl       Sub_020C7E50             ; 020FF38C af22ffeb
	mov      r0, r7                   ; 020FF390 0700a0e1
	bl       Sub_0211174C             ; 020FF394 ec4800eb
	mov      r5, #4                   ; 020FF398 0450a0e3
	str      r5, [sp]                 ; 020FF39C 00508de5
	str      r5, [sp, #4]             ; 020FF3A0 04508de5
	ldr      r1, [r4, #0x20]          ; 020FF3A4 201094e5
	ldr      r2, [r4, #0x24]          ; 020FF3A8 242094e5
	lsl      r1, r1, #0x10            ; 020FF3AC 0118a0e1
	asr      r1, r1, #0x10            ; 020FF3B0 4118a0e1
	lsl      r2, r2, #0x10            ; 020FF3B4 0228a0e1
	asr      r2, r2, #0x10            ; 020FF3B8 4228a0e1
	ldr      r3, [r4, #0x28]          ; 020FF3BC 283094e5
	lsl      r3, r3, #0x10            ; 020FF3C0 0338a0e1
	asr      r3, r3, #0x10            ; 020FF3C4 4338a0e1
	bl       Sub_020B802C             ; 020FF3C8 17e3feeb
	mov      r0, r6                   ; 020FF3CC 0600a0e1
	bl       Sub_0211174C             ; 020FF3D0 dd4800eb
	str      r5, [sp]                 ; 020FF3D4 00508de5
	mov      r1, #0xa                 ; 020FF3D8 0a10a0e3
	str      r1, [sp, #4]             ; 020FF3DC 04108de5
	ldr      r1, [r4, #0x20]          ; 020FF3E0 201094e5
	ldr      r2, [r4, #0x24]          ; 020FF3E4 242094e5
	lsl      r1, r1, #0x10            ; 020FF3E8 0118a0e1
	asr      r1, r1, #0x10            ; 020FF3EC 4118a0e1
	lsl      r2, r2, #0x10            ; 020FF3F0 0228a0e1
	asr      r2, r2, #0x10            ; 020FF3F4 4228a0e1
	ldr      r3, [r4, #0x28]          ; 020FF3F8 283094e5
	lsl      r3, r3, #0x10            ; 020FF3FC 0338a0e1
	asr      r3, r3, #0x10            ; 020FF400 4338a0e1
	bl       Sub_020B802C             ; 020FF404 08e3feeb
	mov      r5, #3                   ; 020FF408 0350a0e3
	mov      r0, r5                   ; 020FF40C 0500a0e1
	bl       Sub_0211174C             ; 020FF410 cd4800eb
	mov      r1, #8                   ; 020FF414 0810a0e3
	str      r1, [sp]                 ; 020FF418 00108de5
	mov      r1, #0x10                ; 020FF41C 1010a0e3
	str      r1, [sp, #4]             ; 020FF420 04108de5
	ldr      r1, [r4, #0x20]          ; 020FF424 201094e5
	ldr      r2, [r4, #0x24]          ; 020FF428 242094e5
	lsl      r1, r1, #0x10            ; 020FF42C 0118a0e1
	asr      r1, r1, #0x10            ; 020FF430 4118a0e1
	lsl      r2, r2, #0x10            ; 020FF434 0228a0e1
	asr      r2, r2, #0x10            ; 020FF438 4228a0e1
	ldr      r3, [r4, #0x28]          ; 020FF43C 283094e5
	lsl      r3, r3, #0x10            ; 020FF440 0338a0e1
	asr      r3, r3, #0x10            ; 020FF444 4338a0e1
	bl       Sub_020B802C             ; 020FF448 f7e2feeb
	mov      r0, r7                   ; 020FF44C 0700a0e1
	bl       ResourceRefAcquire       ; 020FF450 3526feeb
	mov      r0, r5                   ; 020FF454 0500a0e1
	bl       ResourceRefAcquire       ; 020FF458 3326feeb


Sub_020FF45C::
; General logic (not yet identified)
; arm at 0x020FF45C, 0x9C bytes
; calls: Thunk_0211173C, Sub_020B8320, Sub_020892D0, Sub_020FF45C, UiMsgSlotLoad, UiObjSlotsResetOrFree, Thunk_02111718, Sub_020C6D20
; called from 1 known site(s)
	.arm
	mov      r0, r7                   ; 020FF45C 0700a0e1
	bl       Thunk_0211173C           ; 020FF460 b54800eb
	ldr      r2, [r4, #0x28]          ; 020FF464 282094e5
	mov      r1, r0                   ; 020FF468 0010a0e1
	lsl      r0, r2, #0x10            ; 020FF46C 0208a0e1
	asr      r0, r0, #0x10            ; 020FF470 4008a0e1
	str      r0, [sp]                 ; 020FF474 00008de5
	ldr      r0, [r4, #0x24]          ; 020FF478 240094e5
	ldr      r5, [r4, #0x8c]          ; 020FF47C 8c5094e5
	ldr      r2, [r4, #0x20]          ; 020FF480 202094e5
	sub      r0, r0, #1               ; 020FF484 010040e2
	lsl      r2, r2, #0x10            ; 020FF488 0228a0e1
	lsl      r3, r0, #0x10            ; 020FF48C 0038a0e1
	ldr      r0, [r5, r7, lsl #2]     ; 020FF490 070195e7
	asr      r2, r2, #0x10            ; 020FF494 4228a0e1
	asr      r3, r3, #0x10            ; 020FF498 4338a0e1
	bl       Sub_020B8320             ; 020FF49C 9fe3feeb
	ldr      r0, [r4, #0x8c]          ; 020FF4A0 8c0094e5
	ldr      r0, [r0, r7, lsl #2]     ; 020FF4A4 070190e7
	bl       Sub_020892D0             ; 020FF4A8 8827feeb
	add      r0, r7, #1               ; 020FF4AC 010087e2
	lsl      r0, r0, #0x10            ; 020FF4B0 0008a0e1
	asr      r7, r0, #0x10            ; 020FF4B4 4078a0e1
	cmp      r7, #5                   ; 020FF4B8 050057e3
	blt      Sub_020FF45C             ; 020FF4BC e6ffffba
	mov      r0, r4                   ; 020FF4C0 0400a0e1
	mov      r1, #1                   ; 020FF4C4 0110a0e3
	bl       UiMsgSlotLoad            ; 020FF4C8 0323ffeb
	mov      r6, #0                   ; 020FF4CC 0060a0e3
	mov      r0, r4                   ; 020FF4D0 0400a0e1
	mov      r1, r6                   ; 020FF4D4 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 020FF4D8 9b1dffeb
	mov      r0, r6                   ; 020FF4DC 0600a0e1
	bl       Thunk_02111718           ; 020FF4E0 8c4800eb
	mov      r1, r0                   ; 020FF4E4 0010a0e1
	mov      r0, r4                   ; 020FF4E8 0400a0e1
	mov      r2, #9                   ; 020FF4EC 0920a0e3
	bl       Sub_020C6D20             ; 020FF4F0 0a1effeb
	mov      r5, #1                   ; 020FF4F4 0150a0e3


Sub_020FF4F8::
; General logic (not yet identified)
; arm at 0x020FF4F8, 0x58 bytes
; calls: Sub_02111770, Sub_020B8E74, Sub_020FF4F8
; called from 1 known site(s)
	.arm
	mov      r0, r6                   ; 020FF4F8 0600a0e1
	bl       Sub_02111770             ; 020FF4FC 9b4800eb
	ldr      r1, [r4, #0x20]          ; 020FF500 201094e5
	ldr      r2, [r4, #0x2c]          ; 020FF504 2c2094e5
	lsl      r1, r1, #0x10            ; 020FF508 0118a0e1
	lsl      r2, r2, #0x10            ; 020FF50C 0228a0e1
	mov      r3, r5                   ; 020FF510 0530a0e1
	asr      r1, r1, #0x10            ; 020FF514 4118a0e1
	asr      r2, r2, #0x10            ; 020FF518 4228a0e1
	bl       Sub_020B8E74             ; 020FF51C 54e6feeb
	add      r1, r6, #1               ; 020FF520 011086e2
	ldr      r2, [r4, #0x8c]          ; 020FF524 8c2094e5
	lsl      r1, r1, #0x10            ; 020FF528 0118a0e1
	add      r2, r2, r6, lsl #2       ; 020FF52C 062182e0
	asr      r6, r1, #0x10            ; 020FF530 4168a0e1
	str      r0, [r2, #0x124]         ; 020FF534 240182e5
	cmp      r6, #2                   ; 020FF538 020056e3
	blt      Sub_020FF4F8             ; 020FF53C edffffba
	mov      r7, #0                   ; 020FF540 0070a0e3
	mov      r5, #1                   ; 020FF544 0150a0e3
	mvn      r8, #0                   ; 020FF548 0080e0e3
	mov      r6, r7                   ; 020FF54C 0760a0e1


Sub_020FF550::
; General logic (not yet identified)
; arm at 0x020FF550, 0x60 bytes
; calls: Sub_02111728, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_020FF550
; called from 1 known site(s)
	.arm
	add      r0, r7, #3               ; 020FF550 030087e2
	lsl      r0, r0, #1               ; 020FF554 8000a0e1
	bl       Sub_02111728             ; 020FF558 724800eb
	mov      r2, r0                   ; 020FF55C 0020a0e1
	mov      r0, r4                   ; 020FF560 0400a0e1
	mov      r1, r5                   ; 020FF564 0510a0e1
	bl       UiMsgSlotGetString       ; 020FF568 f522ffeb
	ldr      r2, [r4, #0x8c]          ; 020FF56C 8c2094e5
	mov      r1, r6                   ; 020FF570 0610a0e1
	add      r2, r2, r7, lsl #2       ; 020FF574 072182e0
	ldr      sb, [r2, #8]             ; 020FF578 089092e5
	mov      r2, r6                   ; 020FF57C 0620a0e1
	str      r8, [sp]                 ; 020FF580 00808de5
	str      r0, [sp, #4]             ; 020FF584 04008de5
	mov      r0, sb                   ; 020FF588 0900a0e1
	mov      r3, r6                   ; 020FF58C 0630a0e1
	bl       Sub_0208927C             ; 020FF590 3927feeb
	mov      r0, sb                   ; 020FF594 0900a0e1
	bl       Sub_020892A4             ; 020FF598 4127feeb
	add      r0, r7, #1               ; 020FF59C 010087e2
	lsl      r0, r0, #0x10            ; 020FF5A0 0008a0e1
	asr      r7, r0, #0x10            ; 020FF5A4 4078a0e1
	cmp      r7, #3                   ; 020FF5A8 030057e3
	blt      Sub_020FF550             ; 020FF5AC e7ffffba


Sub_020FF5B0::
; General logic (not yet identified)
; arm at 0x020FF5B0, 0x44 bytes
; calls: Sub_020FFC90, Sub_020FF5B0
; called from 1 known site(s)
	.arm
	add      r0, r4, r6, lsl #2       ; 020FF5B0 060184e0
	ldr      r1, [r0, #0x60]          ; 020FF5B4 601090e5
	mov      r0, r4                   ; 020FF5B8 0400a0e1
	ldr      r1, [r1]                 ; 020FF5BC 001091e5
	mov      r2, r6                   ; 020FF5C0 0620a0e1
	bl       Sub_020FFC90             ; 020FF5C4 b10100eb
	add      r0, r6, #1               ; 020FF5C8 010086e2
	lsl      r0, r0, #0x10            ; 020FF5CC 0008a0e1
	asr      r6, r0, #0x10            ; 020FF5D0 4068a0e1
	cmp      r6, #2                   ; 020FF5D4 020056e3
	blt      Sub_020FF5B0             ; 020FF5D8 f4ffffba
	ldr      r1, [r4, #0x8c]          ; 020FF5DC 8c1094e5
	ldr      r0, [r1, #0x1d4]         ; 020FF5E0 d40191e5
	orr      r0, r0, #1               ; 020FF5E4 010080e3
	str      r0, [r1, #0x1d4]         ; 020FF5E8 d40181e5
	add      sp, sp, #8               ; 020FF5EC 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020FF5F0 f883bde8


Sub_020FF5F4::
; General logic (not yet identified)
; arm at 0x020FF5F4, 0x10 bytes
; calls: TaskGetCurrent, Sub_020FF698
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020FF5F4 08402de9
	bl       TaskGetCurrent           ; 020FF5F8 d0e6fdeb
	bl       Sub_020FF698             ; 020FF5FC 250000eb
	pop      {r3, pc}                 ; 020FF600 0880bde8


Sub_020FF604::
; General logic (not yet identified)
; arm at 0x020FF604, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020FF604 38402de9
	bl       TaskGetCurrent           ; 020FF608 cce6fdeb
	mov      r4, r0                   ; 020FF60C 0040a0e1
	mov      r5, #0                   ; 020FF610 0050a0e3


Sub_020FF614::
; General logic (not yet identified)
; arm at 0x020FF614, 0x40 bytes
; calls: Sub_020B8308, Sub_020FF614, ResourceRefRelease, UiObjSlotsResetOrFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 020FF614 8c0094e5
	ldr      r0, [r0, r5, lsl #2]     ; 020FF618 050190e7
	bl       Sub_020B8308             ; 020FF61C 39e3feeb
	add      r0, r5, #1               ; 020FF620 010085e2
	lsl      r0, r0, #0x10            ; 020FF624 0008a0e1
	asr      r5, r0, #0x10            ; 020FF628 4058a0e1
	cmp      r5, #5                   ; 020FF62C 050055e3
	blt      Sub_020FF614             ; 020FF630 f7ffffba
	mov      r5, #0                   ; 020FF634 0050a0e3
	mov      r0, r5                   ; 020FF638 0500a0e1
	bl       ResourceRefRelease       ; 020FF63C d825feeb
	mov      r0, #3                   ; 020FF640 0300a0e3
	bl       ResourceRefRelease       ; 020FF644 d625feeb
	mov      r0, r4                   ; 020FF648 0400a0e1
	mov      r1, #1                   ; 020FF64C 0110a0e3
	bl       UiObjSlotsResetOrFree    ; 020FF650 3d1dffeb


Sub_020FF654::
; General logic (not yet identified)
; arm at 0x020FF654, 0x44 bytes
; calls: Thunk_020B8F48, Sub_020FF654, Sub_020C7EFC, UiMsgSlotFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 020FF654 8c0094e5
	add      r0, r0, r5, lsl #2       ; 020FF658 050180e0
	ldr      r0, [r0, #0x124]         ; 020FF65C 240190e5
	bl       Thunk_020B8F48           ; 020FF660 38e6feeb
	add      r0, r5, #1               ; 020FF664 010085e2
	lsl      r0, r0, #0x10            ; 020FF668 0008a0e1
	asr      r5, r0, #0x10            ; 020FF66C 4058a0e1
	cmp      r5, #2                   ; 020FF670 020055e3
	blt      Sub_020FF654             ; 020FF674 f6ffffba
	mov      r5, #1                   ; 020FF678 0150a0e3
	mov      r0, r4                   ; 020FF67C 0400a0e1
	mov      r1, r5                   ; 020FF680 0510a0e1
	bl       Sub_020C7EFC             ; 020FF684 1c22ffeb
	mov      r0, r4                   ; 020FF688 0400a0e1
	mov      r1, r5                   ; 020FF68C 0510a0e1
	bl       UiMsgSlotFree            ; 020FF690 a522ffeb
	pop      {r3, r4, r5, pc}         ; 020FF694 3880bde8


Sub_020FF698::
; Contains a loop
; arm at 0x020FF698, 0x250 bytes
; calls: Thunk_021008EC, Sub_020C6660, Thunk_0210281C, Thunk_021018A8, Thunk_0207A3C0, Thunk_02111760, Sub_020B8B0C, Sub_0209AB68 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020FF698 f84f2de9
	mov      r6, #0                   ; 020FF69C 0060a0e3
	mov      sl, r0                   ; 020FF6A0 00a0a0e1
	str      r6, [sp]                 ; 020FF6A4 00608de5
	ldr      r0, [sl, #0x8c]          ; 020FF6A8 8c009ae5
	mov      r5, r6                   ; 020FF6AC 0650a0e1
	ldr      r1, [r0, #0x1d4]         ; 020FF6B0 d41190e5
	add      r0, r0, #0x100           ; 020FF6B4 010c80e2
	tst      r1, #0x40                ; 020FF6B8 400011e3
	ldrsh    r8, [r0, #0xea]          ; 020FF6BC fa8ed0e1
	mov      fp, #1                   ; 020FF6C0 01b0a0e3
	add      r7, sp, #0               ; 020FF6C4 00708de2
	beq      .loc_020FF710            ; 020FF6C8 1000000a
	bl       Thunk_021008EC           ; 020FF6CC 860400eb
	mov      r7, r0                   ; 020FF6D0 0070a0e1
	ldr      r0, [r7]                 ; 020FF6D4 000097e5
	tst      r0, #0x40                ; 020FF6D8 400010e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FF6DC f88fbd18
	tst      r0, #0x80                ; 020FF6E0 800010e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FF6E4 f88fbd18
	tst      r0, #0x4000              ; 020FF6E8 010910e3
	beq      .loc_020FF790            ; 020FF6EC 2700000a
	ldr      r1, [sl, #0x8c]          ; 020FF6F0 8c109ae5
	mov      r0, fp                   ; 020FF6F4 0b00a0e1
	ldr      r1, [r1, #0x28]          ; 020FF6F8 281091e5
	bl       Sub_020C6660             ; 020FF6FC d71bffeb
	ldr      r0, [r7]                 ; 020FF700 000097e5
	bic      r0, r0, #0x4000          ; 020FF704 0109c0e3
.loc_020FF708:
	str      r0, [r7]                 ; 020FF708 000087e5
	b        .loc_020FF790            ; 020FF70C 1f0000ea
.loc_020FF710:
	tst      r1, #0x10                ; 020FF710 100011e3
	beq      .loc_020FF758            ; 020FF714 0f00000a
	bl       Thunk_0210281C           ; 020FF718 3f0c00eb
	mov      r7, r0                   ; 020FF71C 0070a0e1
	ldr      r0, [r7]                 ; 020FF720 000097e5
	tst      r0, #0x40                ; 020FF724 400010e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FF728 f88fbd18
	tst      r0, #0x80                ; 020FF72C 800010e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FF730 f88fbd18
	tst      r0, #0x400               ; 020FF734 010b10e3
	beq      .loc_020FF790            ; 020FF738 1400000a
	ldr      r1, [sl, #0x8c]          ; 020FF73C 8c109ae5
	mov      r0, fp                   ; 020FF740 0b00a0e1
	ldr      r1, [r1, #0x28]          ; 020FF744 281091e5
	bl       Sub_020C6660             ; 020FF748 c41bffeb
	ldr      r0, [r7]                 ; 020FF74C 000097e5
	bic      r0, r0, #0x400           ; 020FF750 010bc0e3
	b        .loc_020FF708            ; 020FF754 ebffffea
.loc_020FF758:
	tst      r1, #0x20                ; 020FF758 200011e3
	beq      .loc_020FF790            ; 020FF75C 0b00000a
	bl       Thunk_021018A8           ; 020FF760 500800eb
	mov      r7, r0                   ; 020FF764 0070a0e1
	ldr      r0, [r7]                 ; 020FF768 000097e5
	tst      r0, #0x40                ; 020FF76C 400010e3
	beq      .loc_020FF788            ; 020FF770 0400000a
	ldr      r1, [sl, #0x8c]          ; 020FF774 8c109ae5
	mov      r0, r6                   ; 020FF778 0600a0e1
	ldr      r1, [r1, #0x28]          ; 020FF77C 281091e5
	bl       Sub_020C6660             ; 020FF780 b61bffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FF784 f88fbde8
.loc_020FF788:
	tst      r0, #0x80                ; 020FF788 800010e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FF78C f88fbd08
.loc_020FF790:
	ldr      r0, [sl, #0x8c]          ; 020FF790 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020FF794 d40190e5
	tst      r0, #0x10000000          ; 020FF798 010210e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FF79C f88fbd18
	tst      r0, #0x200               ; 020FF7A0 020c10e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FF7A4 f88fbd18
	bl       Thunk_0207A3C0           ; 020FF7A8 04ebfdeb
	mov      sb, r0                   ; 020FF7AC 0090a0e1
	mov      r0, r5                   ; 020FF7B0 0500a0e1
	bl       Thunk_02111760           ; 020FF7B4 e94700eb
	mov      r4, #4                   ; 020FF7B8 0440a0e3
	mov      r1, r0                   ; 020FF7BC 0010a0e1
	mov      r0, r5                   ; 020FF7C0 0500a0e1
	mov      r2, r4                   ; 020FF7C4 0420a0e1
	bl       Sub_020B8B0C             ; 020FF7C8 cfe4feeb
	mov      r0, r5                   ; 020FF7CC 0500a0e1
	bl       Thunk_02111760           ; 020FF7D0 e24700eb
	mov      r1, r0                   ; 020FF7D4 0010a0e1
	mov      r2, r4                   ; 020FF7D8 0420a0e1
	mov      r0, fp                   ; 020FF7DC 0b00a0e1
	bl       Sub_020B8B0C             ; 020FF7E0 c9e4feeb
	ldr      r2, [sl, #0x8c]          ; 020FF7E4 8c209ae5
	ldr      r1, [r2, #0x1d4]         ; 020FF7E8 d41192e5
	tst      r1, #0x100               ; 020FF7EC 010c11e3
	beq      .loc_020FF854            ; 020FF7F0 1700000a
	bl       Sub_0209AB68             ; 020FF7F4 db6cfeeb
	cmp      r0, #1                   ; 020FF7F8 010050e3
	bne      .loc_020FFABC            ; 020FF7FC ae00001a
	ldr      r2, [sl, #0x8c]          ; 020FF800 8c209ae5
	mov      r0, fp                   ; 020FF804 0b00a0e1
	ldr      r1, [r2, #0x1d4]         ; 020FF808 d41192e5
	bic      r1, r1, #0x100           ; 020FF80C 011cc1e3
	str      r1, [r2, #0x1d4]         ; 020FF810 d41182e5
	ldr      r1, [sl, #0x8c]          ; 020FF814 8c109ae5
	ldr      r1, [r1, #0x28]          ; 020FF818 281091e5
	bl       Sub_020C6660             ; 020FF81C 8f1bffeb
	ldr      r2, [sl, #0x8c]          ; 020FF820 8c209ae5
	ldr      r0, [r2, #0x1d0]         ; 020FF824 d00192e5
	cmp      r0, #0                   ; 020FF828 000050e3
	bne      .loc_020FFABC            ; 020FF82C a200001a
	ldr      r1, [r2, #0x1d4]         ; 020FF830 d41192e5
	mov      r0, r5                   ; 020FF834 0500a0e1
	orr      r1, r1, #0x200           ; 020FF838 021c81e3
	str      r1, [r2, #0x1d4]         ; 020FF83C d41182e5
	ldr      r1, [r7]                 ; 020FF840 001097e5
	orr      r1, r1, #0x40            ; 020FF844 401081e3
	str      r1, [r7]                 ; 020FF848 001087e5
	ldr      r1, [sl, #0x8c]          ; 020FF84C 8c109ae5
.loc_020FF850:
	b        .loc_020FFAB4            ; 020FF850 970000ea
.loc_020FF854:
	tst      sb, #0x40                ; 020FF854 400019e3
	beq      .loc_020FF884            ; 020FF858 0900000a
	add      r1, r2, #0x100           ; 020FF85C 011c82e2
	ldrsh    r2, [r1, #0xea]          ; 020FF860 fa2ed1e1
	sub      r2, r2, #1               ; 020FF864 012042e2
	strh     r2, [r1, #0xea]          ; 020FF868 ba2ec1e1
	ldr      r1, [sl, #0x8c]          ; 020FF86C 8c109ae5
	add      r1, r1, #0x100           ; 020FF870 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020FF874 fa2ed1e1
	cmp      r2, #0                   ; 020FF878 000052e3
	strhle   r5, [r1, #0xea]          ; 020FF87C ba5ec1d1
	b        .loc_020FF8B4            ; 020FF880 0b0000ea
.loc_020FF884:
	tst      sb, #0x80                ; 020FF884 800019e3
	beq      .loc_020FF8B4            ; 020FF888 0900000a
	add      r1, r2, #0x100           ; 020FF88C 011c82e2
	ldrsh    r2, [r1, #0xea]          ; 020FF890 fa2ed1e1
	add      r2, r2, #1               ; 020FF894 012082e2
	strh     r2, [r1, #0xea]          ; 020FF898 ba2ec1e1
	ldr      r1, [sl, #0x8c]          ; 020FF89C 8c109ae5
	add      r1, r1, #0x100           ; 020FF8A0 011c81e2
	ldrsh    r2, [r1, #0xea]          ; 020FF8A4 fa2ed1e1
	cmp      r2, #2                   ; 020FF8A8 020052e3
	movge    r2, #2                   ; 020FF8AC 0220a0a3
	strhge   r2, [r1, #0xea]          ; 020FF8B0 ba2ec1a1
.loc_020FF8B4:
	cmp      r0, #0                   ; 020FF8B4 000050e3
	mov      r2, #0                   ; 020FF8B8 0020a0e3
	blt      Sub_020FF8E8             ; 020FF8BC 090000ba
	cmp      r0, #2                   ; 020FF8C0 020050e3
	bgt      Sub_020FF8E8             ; 020FF8C4 070000ca
	ldr      r1, [sl, #0x8c]          ; 020FF8C8 8c109ae5
	add      r1, r1, #0x100           ; 020FF8CC 011c81e2
	strh     r0, [r1, #0xea]          ; 020FF8D0 ba0ec1e1
	ldr      r1, [sl, #0x8c]          ; 020FF8D4 8c109ae5
	add      r1, r1, #0x100           ; 020FF8D8 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020FF8DC fa1ed1e1
	cmp      r8, r1                   ; 020FF8E0 010058e1
	moveq    r2, #1                   ; 020FF8E4 0120a003


Sub_020FF8E8::
; Contains a loop
; arm at 0x020FF8E8, 0x2B4 bytes
; calls: Sub_020C8314, Sub_02102828, Sub_0208C1D4, Sub_020FFF80, Sub_021008F8, Sub_020C6660, Sub_020FFB9C, Sub_020FFEE0 ...
; called from 1 known site(s)
	.arm
	tst      sb, #1                   ; 020FF8E8 010019e3
	bne      .loc_020FF8F8            ; 020FF8EC 0100001a
	cmp      r2, #1                   ; 020FF8F0 010052e3
	bne      .loc_020FF8FC            ; 020FF8F4 0000001a
.loc_020FF8F8:
	mov      r6, #2                   ; 020FF8F8 0260a0e3
.loc_020FF8FC:
	tst      sb, #2                   ; 020FF8FC 020019e3
	bne      .loc_020FF90C            ; 020FF900 0100001a
	cmp      r0, #3                   ; 020FF904 030050e3
	bne      .loc_020FF910            ; 020FF908 0000001a
.loc_020FF90C:
	mov      r6, #1                   ; 020FF90C 0160a0e3
.loc_020FF910:
	cmp      r6, #0                   ; 020FF910 000056e3
	beq      .loc_020FFABC            ; 020FF914 6800000a
	cmp      r6, #1                   ; 020FF918 010056e3
	bne      .loc_020FF994            ; 020FF91C 1c00001a
	ldr      r0, [sl, #0x8c]          ; 020FF920 8c009ae5
	ldr      r0, [r0, #0x1d4]         ; 020FF924 d40190e5
	tst      r0, #0x10                ; 020FF928 100010e3
	beq      .loc_020FF954            ; 020FF92C 0800000a
	bl       Sub_020C8314             ; 020FF930 7722ffeb
	ldr      r1, [sl, #0x8c]          ; 020FF934 8c109ae5
	mov      r2, #0x4b                ; 020FF938 4b20a0e3
	mov      r0, #1                   ; 020FF93C 0100a0e3
	str      r2, [r1, #0x1d8]         ; 020FF940 d82181e5
	bl       Sub_02102828             ; 020FF944 b70b00eb
.loc_020FF948:
	mov      r0, #2                   ; 020FF948 0200a0e3
.loc_020FF94C:
	bl       Sub_0208C1D4             ; 020FF94C 2032feeb
	b        .loc_020FFABC            ; 020FF950 590000ea
.loc_020FF954:
	tst      r0, #0x20                ; 020FF954 200010e3
	beq      .loc_020FF970            ; 020FF958 0400000a
	mov      r0, sl                   ; 020FF95C 0a00a0e1
	bl       Sub_020FFF80             ; 020FF960 860100eb
	ldr      r1, [sl, #0x8c]          ; 020FF964 8c109ae5
	mov      r0, #0                   ; 020FF968 0000a0e3
	b        .loc_020FF850            ; 020FF96C b7ffffea
.loc_020FF970:
	tst      r0, #0x40                ; 020FF970 400010e3
	beq      .loc_020FFABC            ; 020FF974 5000000a
	bl       Sub_020C8314             ; 020FF978 6522ffeb
	ldr      r1, [sl, #0x8c]          ; 020FF97C 8c109ae5
	mov      r2, #0x59                ; 020FF980 5920a0e3
	mov      r0, #1                   ; 020FF984 0100a0e3
	str      r2, [r1, #0x1d8]         ; 020FF988 d82181e5
	bl       Sub_021008F8             ; 020FF98C d90300eb
	b        .loc_020FF948            ; 020FF990 ecffffea
.loc_020FF994:
	cmp      r6, #2                   ; 020FF994 020056e3
	bne      .loc_020FFABC            ; 020FF998 4700001a
	ldr      r2, [sl, #0x8c]          ; 020FF99C 8c209ae5
	add      r0, r2, #0x100           ; 020FF9A0 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020FF9A4 fa1ed0e1
	lsl      r0, r1, #0x10            ; 020FF9A8 0108a0e1
	lsr      r0, r0, #0x10            ; 020FF9AC 2008a0e1
	cmp      r0, #1                   ; 020FF9B0 010050e3
	bhi      .loc_020FFA3C            ; 020FF9B4 2000008a
	add      r0, sl, r1, lsl #2       ; 020FF9B8 01018ae0
	ldr      r0, [r0, #0x60]          ; 020FF9BC 600090e5
	ldr      r4, [r0]                 ; 020FF9C0 004090e5
	cmp      r4, #0                   ; 020FF9C4 000054e3
	beq      .loc_020FFABC            ; 020FF9C8 3b00000a
	bl       Sub_020C8314             ; 020FF9CC 5022ffeb
	ldr      r0, [sl, #0x68]          ; 020FF9D0 68009ae5
	str      r4, [r0]                 ; 020FF9D4 004080e5
	ldr      r1, [sl, #0x8c]          ; 020FF9D8 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020FF9DC d40191e5
	tst      r0, #0x10                ; 020FF9E0 100010e3
	beq      .loc_020FF9F0            ; 020FF9E4 0100000a
	mov      r0, #0x51                ; 020FF9E8 5100a0e3
	b        .loc_020FFA0C            ; 020FF9EC 060000ea
.loc_020FF9F0:
	tst      r0, #0x20                ; 020FF9F0 200010e3
	beq      .loc_020FFA00            ; 020FF9F4 0100000a
	mov      r0, #0x55                ; 020FF9F8 5500a0e3
	b        .loc_020FFA0C            ; 020FF9FC 020000ea
.loc_020FFA00:
	tst      r0, #0x40                ; 020FFA00 400010e3
	beq      .loc_020FFABC            ; 020FFA04 2c00000a
	mov      r0, #0x5f                ; 020FFA08 5f00a0e3
.loc_020FFA0C:
	str      r0, [r1, #0x1d8]         ; 020FFA0C d80181e5
	ldr      r2, [sl, #0x40]          ; 020FFA10 40209ae5
	mov      r0, #1                   ; 020FFA14 0100a0e3
	ldrh     r1, [r2]                 ; 020FFA18 b010d2e1
	orr      r1, r1, #0x80            ; 020FFA1C 801081e3
	strh     r1, [r2]                 ; 020FFA20 b010c2e1
	ldr      r1, [sl, #0x8c]          ; 020FFA24 8c109ae5
	ldr      r2, [sl, #0x4c]          ; 020FFA28 4c209ae5
	add      r1, r1, #0x100           ; 020FFA2C 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020FFA30 fa1ed1e1
	strh     r1, [r2]                 ; 020FFA34 b010c2e1
	b        .loc_020FF94C            ; 020FFA38 c3ffffea
.loc_020FFA3C:
	cmp      r1, #2                   ; 020FFA3C 020051e3
	bne      .loc_020FFABC            ; 020FFA40 1d00001a
	ldr      r0, [r2, #0x1d4]         ; 020FFA44 d40192e5
	tst      r0, #0x10                ; 020FFA48 100010e3
	beq      .loc_020FFA60            ; 020FFA4C 0300000a
	ldr      r0, [r7]                 ; 020FFA50 000097e5
	tst      r0, #0x20                ; 020FFA54 200010e3
	beq      .loc_020FFABC            ; 020FFA58 1700000a
	b        .loc_020FFA9C            ; 020FFA5C 0e0000ea
.loc_020FFA60:
	tst      r0, #0x20                ; 020FFA60 200010e3
	beq      .loc_020FFA88            ; 020FFA64 0700000a
	ldr      r0, [r7]                 ; 020FFA68 000097e5
	tst      r0, #0x20                ; 020FFA6C 200010e3
	beq      .loc_020FFABC            ; 020FFA70 1100000a
	mov      r0, #0x65                ; 020FFA74 6500a0e3
	str      r0, [r2, #0x1d8]         ; 020FFA78 d80182e5
	bl       Sub_020C8314             ; 020FFA7C 2422ffeb
	mov      r0, #1                   ; 020FFA80 0100a0e3
	b        .loc_020FF94C            ; 020FFA84 b0ffffea
.loc_020FFA88:
	tst      r0, #0x40                ; 020FFA88 400010e3
	beq      .loc_020FFABC            ; 020FFA8C 0a00000a
	ldr      r0, [r7]                 ; 020FFA90 000097e5
	tst      r0, #0x20                ; 020FFA94 200010e3
	beq      .loc_020FFABC            ; 020FFA98 0700000a
.loc_020FFA9C:
	orr      r0, r0, #0x80            ; 020FFA9C 800080e3
	str      r0, [r7]                 ; 020FFAA0 000087e5
	mov      r0, #1                   ; 020FFAA4 0100a0e3
	bl       Sub_0208C1D4             ; 020FFAA8 c931feeb
	ldr      r1, [sl, #0x8c]          ; 020FFAAC 8c109ae5
	mov      r0, #0                   ; 020FFAB0 0000a0e3
.loc_020FFAB4:
	ldr      r1, [r1, #0x28]          ; 020FFAB4 281091e5
	bl       Sub_020C6660             ; 020FFAB8 e81affeb
.loc_020FFABC:
	ldr      r2, [sl, #0x8c]          ; 020FFABC 8c209ae5
	add      r0, r2, #0x100           ; 020FFAC0 010c82e2
	ldrsh    r1, [r0, #0xea]          ; 020FFAC4 fa1ed0e1
	cmp      r8, r1                   ; 020FFAC8 010058e1
	bne      .loc_020FFAF0            ; 020FFACC 0700001a
	ldr      r0, [r2, #0x1d4]         ; 020FFAD0 d40192e5
	tst      r0, #1                   ; 020FFAD4 010010e3
	bne      .loc_020FFAF0            ; 020FFAD8 0400001a
	ldr      r0, [r7]                 ; 020FFADC 000097e5
	ands     r0, r0, #1               ; 020FFAE0 010010e2
	cmpeq    r0, #0                   ; 020FFAE4 00005003
	bne      .loc_020FFAF0            ; 020FFAE8 0000001a
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FFAEC f88fbd08
.loc_020FFAF0:
	mov      r0, sl                   ; 020FFAF0 0a00a0e1
	bl       Sub_020FFB9C             ; 020FFAF4 280000eb
	ldr      r1, [sl, #0x8c]          ; 020FFAF8 8c109ae5
	mov      r0, sl                   ; 020FFAFC 0a00a0e1
	add      r1, r1, #0x100           ; 020FFB00 011c81e2
	ldrsh    r1, [r1, #0xea]          ; 020FFB04 fa1ed1e1
	bl       Sub_020FFEE0             ; 020FFB08 f40000eb
	ldr      r1, [sl, #0x8c]          ; 020FFB0C 8c109ae5
	ldr      r0, [r1, #0x1d4]         ; 020FFB10 d40191e5
	bic      r0, r0, #1               ; 020FFB14 0100c0e3
	str      r0, [r1, #0x1d4]         ; 020FFB18 d40181e5
	ldr      r0, [r7]                 ; 020FFB1C 000097e5
	tst      r0, #1                   ; 020FFB20 010010e3
	beq      .loc_020FFB3C            ; 020FFB24 0400000a
	mov      r0, sl                   ; 020FFB28 0a00a0e1
	bl       Sub_020FFF44             ; 020FFB2C 040100eb
	ldr      r0, [r7]                 ; 020FFB30 000097e5
	bic      r0, r0, #1               ; 020FFB34 0100c0e3
	str      r0, [r7]                 ; 020FFB38 000087e5
.loc_020FFB3C:
	ldr      r0, [r7]                 ; 020FFB3C 000097e5
	tst      r0, #1                   ; 020FFB40 010010e3
	beq      .loc_020FFB5C            ; 020FFB44 0400000a
	mov      r0, sl                   ; 020FFB48 0a00a0e1
	bl       Sub_020FFF44             ; 020FFB4C fc0000eb
	ldr      r0, [r7]                 ; 020FFB50 000097e5
	bic      r0, r0, #1               ; 020FFB54 0100c0e3
	str      r0, [r7]                 ; 020FFB58 000087e5
.loc_020FFB5C:
	ldr      r0, [r7]                 ; 020FFB5C 000097e5
	tst      r0, #1                   ; 020FFB60 010010e3
	beq      .loc_020FFB7C            ; 020FFB64 0400000a
	mov      r0, sl                   ; 020FFB68 0a00a0e1
	bl       Sub_020FFF44             ; 020FFB6C f40000eb
	ldr      r0, [r7]                 ; 020FFB70 000097e5
	bic      r0, r0, #1               ; 020FFB74 0100c0e3
	str      r0, [r7]                 ; 020FFB78 000087e5
.loc_020FFB7C:
	ldr      r0, [sl, #0x8c]          ; 020FFB7C 8c009ae5
	add      r0, r0, #0x100           ; 020FFB80 010c80e2
	ldrsh    r0, [r0, #0xea]          ; 020FFB84 fa0ed0e1
	cmp      r8, r0                   ; 020FFB88 000058e1
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FFB8C f88fbd08
	mov      r0, #0                   ; 020FFB90 0000a0e3
	bl       Sub_0208C1D4             ; 020FFB94 8e31feeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FFB98 f88fbde8


Sub_020FFB9C::
; General logic (not yet identified)
; arm at 0x020FFB9C, 0xF4 bytes
; calls: Sub_0211174C, Sub_020B802C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020FFB9C f8402de9
	sub      sp, sp, #8               ; 020FFBA0 08d04de2
	cmp      r1, #0                   ; 020FFBA4 000051e3
	mov      r7, r0                   ; 020FFBA8 0070a0e1
	moveq    r0, #0                   ; 020FFBAC 0000a003
	moveq    r5, #1                   ; 020FFBB0 0150a003
	moveq    r6, #3                   ; 020FFBB4 0360a003
	beq      .loc_020FFBD4            ; 020FFBB8 0500000a
	cmp      r1, #1                   ; 020FFBBC 010051e3
	moveq    r6, #3                   ; 020FFBC0 0360a003
	mov      r0, #1                   ; 020FFBC4 0100a0e3
	moveq    r5, #0                   ; 020FFBC8 0050a003
	movne    r5, r0                   ; 020FFBCC 0050a011
	movne    r6, #2                   ; 020FFBD0 0260a013
.loc_020FFBD4:
	bl       Sub_0211174C             ; 020FFBD4 dc4600eb
	mov      r4, #4                   ; 020FFBD8 0440a0e3
	str      r4, [sp]                 ; 020FFBDC 00408de5
	str      r4, [sp, #4]             ; 020FFBE0 04408de5
	ldr      r1, [r7, #0x20]          ; 020FFBE4 201097e5
	ldr      r2, [r7, #0x24]          ; 020FFBE8 242097e5
	ldr      r3, [r7, #0x28]          ; 020FFBEC 283097e5
	lsl      r1, r1, #0x10            ; 020FFBF0 0118a0e1
	lsl      r2, r2, #0x10            ; 020FFBF4 0228a0e1
	lsl      r3, r3, #0x10            ; 020FFBF8 0338a0e1
	asr      r1, r1, #0x10            ; 020FFBFC 4118a0e1
	asr      r2, r2, #0x10            ; 020FFC00 4228a0e1
	asr      r3, r3, #0x10            ; 020FFC04 4338a0e1
	bl       Sub_020B802C             ; 020FFC08 07e1feeb
	mov      r0, r5                   ; 020FFC0C 0500a0e1
	bl       Sub_0211174C             ; 020FFC10 cd4600eb
	str      r4, [sp]                 ; 020FFC14 00408de5
	mov      r1, #0xa                 ; 020FFC18 0a10a0e3
	str      r1, [sp, #4]             ; 020FFC1C 04108de5
	ldr      r1, [r7, #0x20]          ; 020FFC20 201097e5
	ldr      r2, [r7, #0x24]          ; 020FFC24 242097e5
	lsl      r1, r1, #0x10            ; 020FFC28 0118a0e1
	asr      r1, r1, #0x10            ; 020FFC2C 4118a0e1
	lsl      r2, r2, #0x10            ; 020FFC30 0228a0e1
	asr      r2, r2, #0x10            ; 020FFC34 4228a0e1
	ldr      r3, [r7, #0x28]          ; 020FFC38 283097e5
	lsl      r3, r3, #0x10            ; 020FFC3C 0338a0e1
	asr      r3, r3, #0x10            ; 020FFC40 4338a0e1
	bl       Sub_020B802C             ; 020FFC44 f8e0feeb
	mov      r0, r6                   ; 020FFC48 0600a0e1
	bl       Sub_0211174C             ; 020FFC4C be4600eb
	mov      r1, #8                   ; 020FFC50 0810a0e3
	str      r1, [sp]                 ; 020FFC54 00108de5
	mov      r1, #0x10                ; 020FFC58 1010a0e3
	str      r1, [sp, #4]             ; 020FFC5C 04108de5
	ldr      r1, [r7, #0x20]          ; 020FFC60 201097e5
	ldr      r2, [r7, #0x24]          ; 020FFC64 242097e5
	lsl      r1, r1, #0x10            ; 020FFC68 0118a0e1
	asr      r1, r1, #0x10            ; 020FFC6C 4118a0e1
	lsl      r2, r2, #0x10            ; 020FFC70 0228a0e1
	asr      r2, r2, #0x10            ; 020FFC74 4228a0e1
	ldr      r3, [r7, #0x28]          ; 020FFC78 283097e5
	lsl      r3, r3, #0x10            ; 020FFC7C 0338a0e1
	asr      r3, r3, #0x10            ; 020FFC80 4338a0e1
	bl       Sub_020B802C             ; 020FFC84 e8e0feeb
	add      sp, sp, #8               ; 020FFC88 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020FFC8C f880bde8


Sub_020FFC90::
; General logic (not yet identified)
; arm at 0x020FFC90, 0x250 bytes
; calls: Sub_020892D0, Sub_0208927C, Sub_020892A4, ObjFlagsSet, Thunk_020B8F3C, ObjFlagsClear, SpeciesGetInfo, ObjDestroy ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020FFC90 f04f2de9
	sub      sp, sp, #0x24            ; 020FFC94 24d04de2
	mov      sl, r0                   ; 020FFC98 00a0a0e1
	ldr      r0, [sl, #0x8c]          ; 020FFC9C 8c009ae5
	mov      r8, r2                   ; 020FFCA0 0280a0e1
	movs     sb, r1                   ; 020FFCA4 0190b0e1
	ldr      r0, [r0, r8, lsl #2]     ; 020FFCA8 080190e7
	bne      .loc_020FFD64            ; 020FFCAC 2c00001a
	bl       Sub_020892D0             ; 020FFCB0 8625feeb
	mov      r1, #0                   ; 020FFCB4 0010a0e3
	ldr      r0, [sl, #0x8c]          ; 020FFCB8 8c009ae5
	; ptr 0x0215B1F0
	ldr      r4, [pc, #0x218]         ; 020FFCBC 18429fe5
	ldr      r5, [r0, r8, lsl #2]     ; 020FFCC0 085190e7
	mvn      r0, #0                   ; 020FFCC4 0000e0e3
	str      r0, [sp]                 ; 020FFCC8 00008de5
	mov      r0, r5                   ; 020FFCCC 0500a0e1
	mov      r2, r1                   ; 020FFCD0 0120a0e1
	mov      r3, r1                   ; 020FFCD4 0130a0e1
	str      r4, [sp, #4]             ; 020FFCD8 04408de5
	bl       Sub_0208927C             ; 020FFCDC 6625feeb
	mov      r0, r5                   ; 020FFCE0 0500a0e1
	bl       Sub_020892A4             ; 020FFCE4 6e25feeb
	ldr      r1, [sl, #0x8c]          ; 020FFCE8 8c109ae5
	add      r0, r8, #1               ; 020FFCEC 010088e2
	add      r0, r1, r0, lsl #2       ; 020FFCF0 000181e0
	mov      r4, #2                   ; 020FFCF4 0240a0e3
	ldr      r0, [r0, #0x28]          ; 020FFCF8 280090e5
	mov      r1, r4                   ; 020FFCFC 0410a0e1
	bl       ObjFlagsSet              ; 020FFD00 df14feeb
	ldr      r1, [sl, #0x8c]          ; 020FFD04 8c109ae5
	add      r0, r8, #3               ; 020FFD08 030088e2
	add      r0, r1, r0, lsl #2       ; 020FFD0C 000181e0
	ldr      r0, [r0, #0x28]          ; 020FFD10 280090e5
	mov      r1, r4                   ; 020FFD14 0410a0e1
	bl       ObjFlagsSet              ; 020FFD18 d914feeb
	ldr      r1, [sl, #0x8c]          ; 020FFD1C 8c109ae5
	add      r0, r8, #5               ; 020FFD20 050088e2
	add      r0, r1, r0, lsl #2       ; 020FFD24 000181e0
	ldr      r0, [r0, #0x28]          ; 020FFD28 280090e5
	mov      r1, r4                   ; 020FFD2C 0410a0e1
	bl       ObjFlagsSet              ; 020FFD30 d314feeb
	ldr      r2, [sl, #0x8c]          ; 020FFD34 8c209ae5
	add      r0, r8, #7               ; 020FFD38 070088e2
	add      r0, r2, r0, lsl #2       ; 020FFD3C 000182e0
	ldr      r0, [r0, #0x28]          ; 020FFD40 280090e5
	mov      r1, r4                   ; 020FFD44 0410a0e1
	bl       ObjFlagsSet              ; 020FFD48 cd14feeb
	ldr      r0, [sl, #0x8c]          ; 020FFD4C 8c009ae5
	add      r0, r0, r8, lsl #2       ; 020FFD50 080180e0
	ldr      r0, [r0, #0x124]         ; 020FFD54 240190e5
	bl       Thunk_020B8F3C           ; 020FFD58 77e4feeb
	add      sp, sp, #0x24            ; 020FFD5C 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FFD60 f08fbde8
.loc_020FFD64:
	bl       Sub_020892D0             ; 020FFD64 5925feeb
	mov      r1, #0                   ; 020FFD68 0010a0e3
	ldr      r0, [sl, #0x8c]          ; 020FFD6C 8c009ae5
	mvn      r5, #0                   ; 020FFD70 0050e0e3
	ldr      r6, [r0, r8, lsl #2]     ; 020FFD74 086190e7
	mov      r2, r1                   ; 020FFD78 0120a0e1
	mov      r0, r6                   ; 020FFD7C 0600a0e1
	mov      r3, r1                   ; 020FFD80 0130a0e1
	str      r5, [sp]                 ; 020FFD84 00508de5
	add      r4, sb, #0xe             ; 020FFD88 0e4089e2
	str      r4, [sp, #4]             ; 020FFD8C 04408de5
	bl       Sub_0208927C             ; 020FFD90 3925feeb
	mov      r0, r6                   ; 020FFD94 0600a0e1
	bl       Sub_020892A4             ; 020FFD98 4125feeb
	ldr      r0, [sl, #0x8c]          ; 020FFD9C 8c009ae5
	add      r6, r8, #3               ; 020FFDA0 036088e2
	add      r0, r0, r6, lsl #2       ; 020FFDA4 060180e0
	ldr      r0, [r0, #0x28]          ; 020FFDA8 280090e5
	mov      r1, #2                   ; 020FFDAC 0210a0e3
	bl       ObjFlagsClear            ; 020FFDB0 bd14feeb
	ldr      r0, [sl, #0x8c]          ; 020FFDB4 8c009ae5
	add      r7, r8, #5               ; 020FFDB8 057088e2
	add      r0, r0, r7, lsl #2       ; 020FFDBC 070180e0
	ldr      r0, [r0, #0x28]          ; 020FFDC0 280090e5
	mov      r1, #2                   ; 020FFDC4 0210a0e3
	bl       ObjFlagsClear            ; 020FFDC8 b714feeb
	ldr      r1, [sl, #0x8c]          ; 020FFDCC 8c109ae5
	add      r0, r8, #7               ; 020FFDD0 070088e2
	add      r0, r1, r0, lsl #2       ; 020FFDD4 000181e0
	ldr      r0, [r0, #0x28]          ; 020FFDD8 280090e5
	mov      r1, #2                   ; 020FFDDC 0210a0e3
	bl       ObjFlagsClear            ; 020FFDE0 b114feeb
	ldrsh    r0, [sb, #0xc]           ; 020FFDE4 fc00d9e1
	bl       SpeciesGetInfo           ; 020FFDE8 7ab2feeb
	ldr      r1, [sl, #0x8c]          ; 020FFDEC 8c109ae5
	mov      r4, r0                   ; 020FFDF0 0040a0e1
	ldr      fp, [r1, r8, lsl #2]     ; 020FFDF4 08b191e7
	mov      r1, #0                   ; 020FFDF8 0010a0e3
	add      r0, sb, #0xe             ; 020FFDFC 0e0089e2
	str      r5, [sp]                 ; 020FFE00 00508de5
	str      r0, [sp, #4]             ; 020FFE04 04008de5
	mov      r0, fp                   ; 020FFE08 0b00a0e1
	mov      r2, r1                   ; 020FFE0C 0120a0e1
	mov      r3, r1                   ; 020FFE10 0130a0e1
	bl       Sub_0208927C             ; 020FFE14 1825feeb
	mov      r0, fp                   ; 020FFE18 0b00a0e1
	bl       Sub_020892A4             ; 020FFE1C 2025feeb
	ldr      r0, [sl, #0x8c]          ; 020FFE20 8c009ae5
	add      r5, r8, #1               ; 020FFE24 015088e2
	add      r0, r0, r5, lsl #2       ; 020FFE28 050180e0
	ldr      r0, [r0, #0x28]          ; 020FFE2C 280090e5
	bl       ObjDestroy               ; 020FFE30 db13feeb
	mov      r0, r5                   ; 020FFE34 0500a0e1
	bl       Thunk_02111718           ; 020FFE38 364600eb
	ldr      r3, [r4, #4]             ; 020FFE3C 043094e5
	ldr      r1, [sl, #0x20]          ; 020FFE40 20109ae5
	ldr      r2, [sl, #0x30]          ; 020FFE44 30209ae5
	lsl      r1, r1, #0x10            ; 020FFE48 0118a0e1
	lsl      r2, r2, #0x10            ; 020FFE4C 0228a0e1
	ldrsh    r3, [r3]                 ; 020FFE50 f030d3e1
	asr      r1, r1, #0x10            ; 020FFE54 4118a0e1
	asr      r2, r2, #0x10            ; 020FFE58 4228a0e1
	bl       Sub_020B806C             ; 020FFE5C 82e0feeb
	ldr      r1, [sl, #0x8c]          ; 020FFE60 8c109ae5
	add      fp, sp, #8               ; 020FFE64 08b08de2
	add      r1, r1, r5, lsl #2       ; 020FFE68 051181e0
	str      r0, [r1, #0x28]          ; 020FFE6C 280081e5
	ldr      r1, [r4]                 ; 020FFE70 001094e5
	mov      r0, #2                   ; 020FFE74 0200a0e3
	ldrsb    r1, [r1, #2]             ; 020FFE78 d210d1e1
	mov      r2, fp                   ; 020FFE7C 0b20a0e1
	bl       Sub_020C6E30             ; 020FFE80 ea1bffeb
	ldr      r0, [sl, #0x8c]          ; 020FFE84 8c009ae5
	ldrsh    r1, [sp, #0x10]          ; 020FFE88 f011dde1
	add      r0, r0, r6, lsl #2       ; 020FFE8C 060180e0
	ldr      r0, [r0, #0x28]          ; 020FFE90 280090e5
	bl       Sub_02084F00             ; 020FFE94 1914feeb
	ldr      r1, [r4]                 ; 020FFE98 001094e5
	mov      r0, #0                   ; 020FFE9C 0000a0e3
	ldrsb    r1, [r1, #3]             ; 020FFEA0 d310d1e1
	mov      r2, fp                   ; 020FFEA4 0b20a0e1
	bl       Sub_020C6E30             ; 020FFEA8 e01bffeb
	ldr      r0, [sl, #0x8c]          ; 020FFEAC 8c009ae5
	ldrsh    r1, [sp, #8]             ; 020FFEB0 f810dde1
	add      r0, r0, r7, lsl #2       ; 020FFEB4 070180e0
	ldr      r0, [r0, #0x28]          ; 020FFEB8 280090e5
	bl       Sub_02084F00             ; 020FFEBC 0f14feeb
	ldr      r0, [sl, #0x8c]          ; 020FFEC0 8c009ae5
	ldrsb    r1, [sb, #0x3c]          ; 020FFEC4 dc13d9e1
	add      r0, r0, r8, lsl #2       ; 020FFEC8 080180e0
	ldr      r0, [r0, #0x124]         ; 020FFECC 240190e5
	bl       Sub_020B8EF8             ; 020FFED0 08e4feeb
	add      sp, sp, #0x24            ; 020FFED4 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020FFED8 f08fbde8
	.word    0x0215B1F0          ; 020FFEDC


Sub_020FFEE0::
; General logic (not yet identified)
; arm at 0x020FFEE0, 0x64 bytes
; calls: Sub_020BBA54
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 020FFEE0 00402de9
	sub      sp, sp, #0x14            ; 020FFEE4 14d04de2
	lsl      r2, r1, #0x10            ; 020FFEE8 0128a0e1
	lsr      r2, r2, #0x10            ; 020FFEEC 2228a0e1
	cmp      r2, #1                   ; 020FFEF0 010052e3
	mov      lr, r0                   ; 020FFEF4 00e0a0e1
	addls    r0, lr, r1, lsl #2       ; 020FFEF8 01018e90
	ldrls    r0, [r0, #0x60]          ; 020FFEFC 60009095
	mov      r2, #0                   ; 020FFF00 0020a0e3
	ldrls    r2, [r0]                 ; 020FFF04 00209095
	mov      r1, #0xd                 ; 020FFF08 0d10a0e3
	add      r0, sp, #4               ; 020FFF0C 04008de2
	sub      ip, sp, #0xc             ; 020FFF10 0cc04de2
	str      r1, [sp, #4]             ; 020FFF14 04108de5
	str      r2, [sp, #8]             ; 020FFF18 08208de5
	ldm      r0, {r0, r1, r2, r3}     ; 020FFF1C 0f0090e8
	stm      ip, {r0, r1, r2, r3}     ; 020FFF20 0f008ce8
	ldr      r0, [lr, #0x1c]          ; 020FFF24 1c009ee5
	ldm      ip, {r1, r2, r3}         ; 020FFF28 0e009ce8
	rsb      r0, r0, #1               ; 020FFF2C 010060e2
	lsl      r0, r0, #0x10            ; 020FFF30 0008a0e1
	asr      r0, r0, #0x10            ; 020FFF34 4008a0e1
	bl       Sub_020BBA54             ; 020FFF38 c5eefeeb
	add      sp, sp, #0x14            ; 020FFF3C 14d08de2
	ldm      sp!, {pc}                ; 020FFF40 0080bde8


Sub_020FFF44::
; General logic (not yet identified)
; arm at 0x020FFF44, 0xC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020FFF44 38402de9
	mov      r5, r0                   ; 020FFF48 0050a0e1
	mov      r4, #0                   ; 020FFF4C 0040a0e3


Sub_020FFF50::
; General logic (not yet identified)
; arm at 0x020FFF50, 0x30 bytes
; calls: Sub_020FFC90, Sub_020FFF50
; called from 1 known site(s)
	.arm
	add      r0, r5, r4, lsl #2       ; 020FFF50 040185e0
	ldr      r1, [r0, #0x60]          ; 020FFF54 601090e5
	mov      r0, r5                   ; 020FFF58 0500a0e1
	ldr      r1, [r1]                 ; 020FFF5C 001091e5
	mov      r2, r4                   ; 020FFF60 0420a0e1
	bl       Sub_020FFC90             ; 020FFF64 49ffffeb
	add      r0, r4, #1               ; 020FFF68 010084e2
	lsl      r0, r0, #0x10            ; 020FFF6C 0008a0e1
	asr      r4, r0, #0x10            ; 020FFF70 4048a0e1
	cmp      r4, #2                   ; 020FFF74 020054e3
	blt      Sub_020FFF50             ; 020FFF78 f4ffffba
	pop      {r3, r4, r5, pc}         ; 020FFF7C 3880bde8


Sub_020FFF80::
; Leaf function (calls nothing)
; arm at 0x020FFF80, 0x18 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020FFF80 f0402de9
	sub      sp, sp, #0x14            ; 020FFF84 14d04de2
	mov      r7, r0                   ; 020FFF88 0070a0e1
	mov      r6, #0                   ; 020FFF8C 0060a0e3
	mov      r5, #1                   ; 020FFF90 0150a0e3
	add      r4, sp, #8               ; 020FFF94 08408de2


Sub_020FFF98::
; General logic (not yet identified)
; arm at 0x020FFF98, 0x68 bytes
; calls: Sub_02111728, UiMsgSlotGetString, Sub_020FFF98, Sub_020C65D0
; called from 1 known site(s)
	.arm
	lsl      r0, r6, #1               ; 020FFF98 8600a0e1
	bl       Sub_02111728             ; 020FFF9C e14500eb
	mov      r2, r0                   ; 020FFFA0 0020a0e1
	mov      r0, r7                   ; 020FFFA4 0700a0e1
	mov      r1, r5                   ; 020FFFA8 0510a0e1
	bl       UiMsgSlotGetString       ; 020FFFAC 6420ffeb
	add      r1, r6, #1               ; 020FFFB0 011086e2
	lsl      r1, r1, #0x10            ; 020FFFB4 0118a0e1
	str      r0, [r4, r6, lsl #2]     ; 020FFFB8 060184e7
	asr      r6, r1, #0x10            ; 020FFFBC 4168a0e1
	cmp      r6, #3                   ; 020FFFC0 030056e3
	blt      Sub_020FFF98             ; 020FFFC4 f3ffffba
	str      r5, [sp]                 ; 020FFFC8 00508de5
	mvn      r0, #0                   ; 020FFFCC 0000e0e3
	str      r0, [sp, #4]             ; 020FFFD0 04008de5
	ldr      r2, [sp, #8]             ; 020FFFD4 08209de5
	add      r3, sp, #0xc             ; 020FFFD8 0c308de2
	mov      r0, r7                   ; 020FFFDC 0700a0e1
	mov      r1, #2                   ; 020FFFE0 0210a0e3
	bl       Sub_020C65D0             ; 020FFFE4 7919ffeb
	ldr      r1, [r7, #0x8c]          ; 020FFFE8 8c1097e5
	ldr      r0, [r1, #0x1d4]         ; 020FFFEC d40191e5
	orr      r0, r0, #0x100           ; 020FFFF0 010c80e3
	str      r0, [r1, #0x1d4]         ; 020FFFF4 d40181e5
	add      sp, sp, #0x14            ; 020FFFF8 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020FFFFC f080bde8


Sub_02100000::
; General logic (not yet identified)
; arm at 0x02100000, 0x78 bytes
; calls: Sub_0211163C, Sub_020C7E50, Sub_02111684, Sub_020B802C, ResourceRefAcquire
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02100000 f8432de9
	sub      sp, sp, #8               ; 02100004 08d04de2
	mov      r4, #0                   ; 02100008 0040a0e3
	mov      r7, r0                   ; 0210000C 0070a0e1
	mov      r0, r4                   ; 02100010 0400a0e1
	bl       Sub_0211163C             ; 02100014 884500eb
	mov      r5, #1                   ; 02100018 0150a0e3
	mov      r1, r0                   ; 0210001C 0010a0e1
	mov      r0, r7                   ; 02100020 0700a0e1
	mov      r2, r5                   ; 02100024 0520a0e1
	bl       Sub_020C7E50             ; 02100028 881fffeb
	mov      r0, r4                   ; 0210002C 0400a0e1
	bl       Sub_02111684             ; 02100030 934500eb
	sub      r1, r5, #2               ; 02100034 021045e2
	str      r1, [sp]                 ; 02100038 00108de5
	str      r1, [sp, #4]             ; 0210003C 04108de5
	ldr      r1, [r7, #0x20]          ; 02100040 201097e5
	ldr      r2, [r7, #0x24]          ; 02100044 242097e5
	lsl      r1, r1, #0x10            ; 02100048 0118a0e1
	asr      r1, r1, #0x10            ; 0210004C 4118a0e1
	lsl      r2, r2, #0x10            ; 02100050 0228a0e1
	asr      r2, r2, #0x10            ; 02100054 4228a0e1
	ldr      r3, [r7, #0x28]          ; 02100058 283097e5
	lsl      r3, r3, #0x10            ; 0210005C 0338a0e1
	asr      r3, r3, #0x10            ; 02100060 4338a0e1
	bl       Sub_020B802C             ; 02100064 f0dffeeb
	mov      r0, r4                   ; 02100068 0400a0e1
	bl       ResourceRefAcquire       ; 0210006C 2e23feeb
	mov      r0, #3                   ; 02100070 0300a0e3
	bl       ResourceRefAcquire       ; 02100074 2c23feeb


Sub_02100078::
; General logic (not yet identified)
; arm at 0x02100078, 0xD8 bytes
; calls: Thunk_02111674, Sub_020B8320, Sub_020892D0, Sub_02100078, UiObjSlotsResetOrFree, Thunk_02111650, Sub_020C6D20, UiMsgSlotLoad ...
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 02100078 0400a0e1
	bl       Thunk_02111674           ; 0210007C 7c4500eb
	ldr      r2, [r7, #0x28]          ; 02100080 282097e5
	mov      r1, r0                   ; 02100084 0010a0e1
	lsl      r0, r2, #0x10            ; 02100088 0208a0e1
	asr      r0, r0, #0x10            ; 0210008C 4008a0e1
	str      r0, [sp]                 ; 02100090 00008de5
	ldr      r0, [r7, #0x24]          ; 02100094 240097e5
	ldr      r5, [r7, #0x8c]          ; 02100098 8c5097e5
	ldr      r2, [r7, #0x20]          ; 0210009C 202097e5
	sub      r0, r0, #1               ; 021000A0 010040e2
	lsl      r2, r2, #0x10            ; 021000A4 0228a0e1
	lsl      r3, r0, #0x10            ; 021000A8 0038a0e1
	ldr      r0, [r5, r4, lsl #2]     ; 021000AC 040195e7
	asr      r2, r2, #0x10            ; 021000B0 4228a0e1
	asr      r3, r3, #0x10            ; 021000B4 4338a0e1
	bl       Sub_020B8320             ; 021000B8 98e0feeb
	ldr      r0, [r7, #0x8c]          ; 021000BC 8c0097e5
	ldr      r0, [r0, r4, lsl #2]     ; 021000C0 040190e7
	bl       Sub_020892D0             ; 021000C4 8124feeb
	add      r0, r4, #1               ; 021000C8 010084e2
	lsl      r0, r0, #0x10            ; 021000CC 0008a0e1
	asr      r4, r0, #0x10            ; 021000D0 4048a0e1
	cmp      r4, #4                   ; 021000D4 040054e3
	blt      Sub_02100078             ; 021000D8 e6ffffba
	mov      r6, #0                   ; 021000DC 0060a0e3
	mov      r0, r7                   ; 021000E0 0700a0e1
	mov      r1, r6                   ; 021000E4 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 021000E8 971affeb
	mov      r4, #1                   ; 021000EC 0140a0e3
	mov      r0, r4                   ; 021000F0 0400a0e1
	bl       Thunk_02111650           ; 021000F4 554500eb
	mov      r1, r0                   ; 021000F8 0010a0e1
	mov      r0, r7                   ; 021000FC 0700a0e1
	mov      r2, #0x14                ; 02100100 1420a0e3
	bl       Sub_020C6D20             ; 02100104 051bffeb
	mov      r0, r7                   ; 02100108 0700a0e1
	mov      r1, r4                   ; 0210010C 0410a0e1
	bl       UiMsgSlotLoad            ; 02100110 f11fffeb
	mov      r0, r6                   ; 02100114 0600a0e1
	bl       Sub_021116A8             ; 02100118 624500eb
	ldr      r1, [r7, #0x20]          ; 0210011C 201097e5
	ldr      r2, [r7, #0x2c]          ; 02100120 2c2097e5
	lsl      r1, r1, #0x10            ; 02100124 0118a0e1
	lsl      r2, r2, #0x10            ; 02100128 0228a0e1
	mov      r3, r4                   ; 0210012C 0430a0e1
	asr      r1, r1, #0x10            ; 02100130 4118a0e1
	asr      r2, r2, #0x10            ; 02100134 4228a0e1
	bl       Sub_020B8E74             ; 02100138 4de3feeb
	ldr      r1, [r7, #0x8c]          ; 0210013C 8c1097e5
	mov      r5, r4                   ; 02100140 0450a0e1
	str      r0, [r1, #0x124]         ; 02100144 240181e5
	mvn      r8, #0                   ; 02100148 0080e0e3
	mov      r4, r6                   ; 0210014C 0640a0e1


Sub_02100150::
; General logic (not yet identified)
; arm at 0x02100150, 0xE0 bytes
; calls: Sub_02111660, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_02100150, Sub_020C83D8, Sub_021002A8, Sub_021003AC ...
; called from 1 known site(s)
	.arm
	lsl      r0, r6, #1               ; 02100150 8600a0e1
	bl       Sub_02111660             ; 02100154 414500eb
	mov      r2, r0                   ; 02100158 0020a0e1
	mov      r0, r7                   ; 0210015C 0700a0e1
	mov      r1, r5                   ; 02100160 0510a0e1
	bl       UiMsgSlotGetString       ; 02100164 f61fffeb
	ldr      r2, [r7, #0x8c]          ; 02100168 8c2097e5
	mov      r1, r4                   ; 0210016C 0410a0e1
	ldr      sb, [r2, #4]             ; 02100170 049092e5
	lsl      r2, r6, #4               ; 02100174 0622a0e1
	str      r8, [sp]                 ; 02100178 00808de5
	str      r0, [sp, #4]             ; 0210017C 04008de5
	mov      r0, sb                   ; 02100180 0900a0e1
	mov      r3, r4                   ; 02100184 0430a0e1
	bl       Sub_0208927C             ; 02100188 3b24feeb
	mov      r0, sb                   ; 0210018C 0900a0e1
	bl       Sub_020892A4             ; 02100190 4324feeb
	add      r0, r6, #1               ; 02100194 010086e2
	lsl      r0, r0, #0x10            ; 02100198 0008a0e1
	asr      r6, r0, #0x10            ; 0210019C 4068a0e1
	cmp      r6, #7                   ; 021001A0 070056e3
	blt      Sub_02100150             ; 021001A4 e9ffffba
	mov      r6, #7                   ; 021001A8 0760a0e3
	mov      r0, r7                   ; 021001AC 0700a0e1
	mov      r1, r5                   ; 021001B0 0510a0e1
	mov      r2, r6                   ; 021001B4 0620a0e1
	bl       Sub_020C83D8             ; 021001B8 8620ffeb
	mov      r0, r7                   ; 021001BC 0700a0e1
	mov      r2, r6                   ; 021001C0 0620a0e1
	mov      r1, #2                   ; 021001C4 0210a0e3
	bl       Sub_020C83D8             ; 021001C8 8220ffeb
	ldr      r1, [r7, #0x64]          ; 021001CC 641097e5
	mov      r0, r7                   ; 021001D0 0700a0e1
	ldr      r1, [r1]                 ; 021001D4 001091e5
	bl       Sub_021002A8             ; 021001D8 320000eb
	ldr      r1, [r7, #0x60]          ; 021001DC 601097e5
	mov      r0, r7                   ; 021001E0 0700a0e1
	ldr      r6, [r1]                 ; 021001E4 006091e5
	mov      r2, r4                   ; 021001E8 0420a0e1
	mov      r3, r4                   ; 021001EC 0430a0e1
	mov      r1, r6                   ; 021001F0 0610a0e1
	bl       Sub_021003AC             ; 021001F4 6c0000eb
	mov      r3, r5                   ; 021001F8 0530a0e1
	ldr      r1, [r7, #0x64]          ; 021001FC 641097e5
	mov      r0, r7                   ; 02100200 0700a0e1
	ldr      r4, [r1]                 ; 02100204 004091e5
	mov      r1, r6                   ; 02100208 0610a0e1
	mov      r2, r4                   ; 0210020C 0420a0e1
	bl       Sub_021003AC             ; 02100210 650000eb
	mov      r0, r7                   ; 02100214 0700a0e1
	mov      r1, r6                   ; 02100218 0610a0e1
	mov      r2, r4                   ; 0210021C 0420a0e1
	bl       Sub_02100678             ; 02100220 140100eb
	add      sp, sp, #8               ; 02100224 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02100228 f883bde8
	.word    0xE12FFF1E          ; 0210022C


Sub_02100230::
; General logic (not yet identified)
; arm at 0x02100230, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02100230 38402de9
	bl       TaskGetCurrent           ; 02100234 c1e3fdeb
	mov      r5, r0                   ; 02100238 0050a0e1
	mov      r4, #0                   ; 0210023C 0040a0e3


Sub_02100240::
; General logic (not yet identified)
; arm at 0x02100240, 0x68 bytes
; calls: Sub_020B8308, Sub_02100240, ResourceRefRelease, UiObjSlotsResetOrFree, Thunk_020B8F48, UiMsgSlotFree, Sub_020C7EFC
; called from 1 known site(s)
	.arm
	ldr      r0, [r5, #0x8c]          ; 02100240 8c0095e5
	ldr      r0, [r0, r4, lsl #2]     ; 02100244 040190e7
	bl       Sub_020B8308             ; 02100248 2ee0feeb
	add      r0, r4, #1               ; 0210024C 010084e2
	lsl      r0, r0, #0x10            ; 02100250 0008a0e1
	asr      r4, r0, #0x10            ; 02100254 4048a0e1
	cmp      r4, #4                   ; 02100258 040054e3
	blt      Sub_02100240             ; 0210025C f7ffffba
	mov      r0, #0                   ; 02100260 0000a0e3
	bl       ResourceRefRelease       ; 02100264 ce22feeb
	mov      r0, #3                   ; 02100268 0300a0e3
	bl       ResourceRefRelease       ; 0210026C cc22feeb
	mov      r4, #1                   ; 02100270 0140a0e3
	mov      r0, r5                   ; 02100274 0500a0e1
	mov      r1, r4                   ; 02100278 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 0210027C 321affeb
	ldr      r0, [r5, #0x8c]          ; 02100280 8c0095e5
	ldr      r0, [r0, #0x124]         ; 02100284 240190e5
	bl       Thunk_020B8F48           ; 02100288 2ee3feeb
	mov      r0, r5                   ; 0210028C 0500a0e1
	mov      r1, r4                   ; 02100290 0410a0e1
	bl       UiMsgSlotFree            ; 02100294 a41fffeb
	mov      r0, r5                   ; 02100298 0500a0e1
	mov      r1, r4                   ; 0210029C 0410a0e1
	bl       Sub_020C7EFC             ; 021002A0 151fffeb
	pop      {r3, r4, r5, pc}         ; 021002A4 3880bde8


Sub_021002A8::
; General logic (not yet identified)
; arm at 0x021002A8, 0x104 bytes
; calls: SpeciesGetInfo, Sub_0208927C, Sub_020892A4, ObjDestroy, Thunk_02111650, Sub_020B806C, Sub_020C6E30, Sub_02084F00 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 021002A8 f0432de9
	sub      sp, sp, #0x24            ; 021002AC 24d04de2
	movs     r8, r1                   ; 021002B0 0180b0e1
	mov      sb, r0                   ; 021002B4 0090a0e1
	addeq    sp, sp, #0x24            ; 021002B8 24d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 021002BC f083bd08
	ldrsh    r0, [r8, #0xc]           ; 021002C0 fc00d8e1
	bl       SpeciesGetInfo           ; 021002C4 43b1feeb
	mov      r6, #0                   ; 021002C8 0060a0e3
	ldr      r1, [sb, #0x8c]          ; 021002CC 8c1099e5
	mvn      r4, #0                   ; 021002D0 0040e0e3
	ldr      r5, [r1]                 ; 021002D4 005091e5
	mov      r7, r0                   ; 021002D8 0070a0e1
	str      r4, [sp]                 ; 021002DC 00408de5
	add      r4, r8, #0xe             ; 021002E0 0e4088e2
	mov      r0, r5                   ; 021002E4 0500a0e1
	mov      r1, r6                   ; 021002E8 0610a0e1
	mov      r2, r6                   ; 021002EC 0620a0e1
	mov      r3, r6                   ; 021002F0 0630a0e1
	str      r4, [sp, #4]             ; 021002F4 04408de5
	bl       Sub_0208927C             ; 021002F8 df23feeb
	mov      r0, r5                   ; 021002FC 0500a0e1
	bl       Sub_020892A4             ; 02100300 e723feeb
	ldr      r0, [sb, #0x8c]          ; 02100304 8c0099e5
	ldr      r0, [r0, #0x2c]          ; 02100308 2c0090e5
	bl       ObjDestroy               ; 0210030C a412feeb
	mov      r5, #2                   ; 02100310 0250a0e3
	mov      r0, r5                   ; 02100314 0500a0e1
	bl       Thunk_02111650           ; 02100318 cc4400eb
	ldr      r3, [r7, #4]             ; 0210031C 043097e5
	ldr      r1, [sb, #0x20]          ; 02100320 201099e5
	ldr      r2, [sb, #0x30]          ; 02100324 302099e5
	lsl      r1, r1, #0x10            ; 02100328 0118a0e1
	lsl      r2, r2, #0x10            ; 0210032C 0228a0e1
	ldrsh    r3, [r3]                 ; 02100330 f030d3e1
	asr      r1, r1, #0x10            ; 02100334 4118a0e1
	asr      r2, r2, #0x10            ; 02100338 4228a0e1
	bl       Sub_020B806C             ; 0210033C 4adffeeb
	ldr      r1, [sb, #0x8c]          ; 02100340 8c1099e5
	add      r4, sp, #8               ; 02100344 08408de2
	str      r0, [r1, #0x2c]          ; 02100348 2c0081e5
	ldr      r1, [r7]                 ; 0210034C 001097e5
	mov      r0, r5                   ; 02100350 0500a0e1
	ldrsb    r1, [r1, #2]             ; 02100354 d210d1e1
	mov      r2, r4                   ; 02100358 0420a0e1
	bl       Sub_020C6E30             ; 0210035C b31affeb
	ldr      r0, [sb, #0x8c]          ; 02100360 8c0099e5
	ldrsh    r1, [sp, #0x10]          ; 02100364 f011dde1
	ldr      r0, [r0, #0x30]          ; 02100368 300090e5
	bl       Sub_02084F00             ; 0210036C e312feeb
	ldr      r1, [r7]                 ; 02100370 001097e5
	mov      r0, r6                   ; 02100374 0600a0e1
	ldrsb    r1, [r1, #3]             ; 02100378 d310d1e1
	mov      r2, r4                   ; 0210037C 0420a0e1
	bl       Sub_020C6E30             ; 02100380 aa1affeb
	ldr      r0, [sb, #0x8c]          ; 02100384 8c0099e5
	ldrsh    r1, [sp, #8]             ; 02100388 f810dde1
	ldr      r0, [r0, #0x34]          ; 0210038C 340090e5
	bl       Sub_02084F00             ; 02100390 da12feeb
	ldr      r0, [sb, #0x8c]          ; 02100394 8c0099e5
	ldrsb    r1, [r8, #0x3c]          ; 02100398 dc13d8e1
	ldr      r0, [r0, #0x124]         ; 0210039C 240190e5
	bl       Sub_020B8EF8             ; 021003A0 d4e2feeb
	add      sp, sp, #0x24            ; 021003A4 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 021003A8 f083bde8


Sub_021003AC::
; General logic (not yet identified)
; arm at 0x021003AC, 0x2AC bytes
; calls: Sub_020B8530, Sub_02100658, Thunk_020B8344
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 021003AC f8432de9
	sub      sp, sp, #8               ; 021003B0 08d04de2
	mov      r6, #3                   ; 021003B4 0360a0e3
	mov      r5, #6                   ; 021003B8 0650a0e3
	mov      r4, #8                   ; 021003BC 0840a0e3
	mov      sb, r0                   ; 021003C0 0090a0e1
	mov      r8, r1                   ; 021003C4 0180a0e1
	mov      r7, r2                   ; 021003C8 0270a0e1
	strh     r6, [sp]                 ; 021003CC b060cde1
	strh     r5, [sp, #2]             ; 021003D0 b250cde1
	strh     r4, [sp, #4]             ; 021003D4 b440cde1
	cmp      r3, #0                   ; 021003D8 000053e3
	bne      .loc_021004A0            ; 021003DC 2f00001a
	cmp      r8, #0                   ; 021003E0 000058e3
	addeq    sp, sp, #8               ; 021003E4 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 021003E8 f883bd08
	ldr      r0, [sb, #0x8c]          ; 021003EC 8c0099e5
	ldrsh    r1, [r8, #0x2a]          ; 021003F0 fa12d8e1
	mov      r4, #0                   ; 021003F4 0040a0e3
	ldr      r0, [r0, #8]             ; 021003F8 080090e5
	mov      r2, r4                   ; 021003FC 0420a0e1
	mov      r3, r4                   ; 02100400 0430a0e1
	bl       Sub_020B8530             ; 02100404 49e0feeb
	ldr      r0, [sb, #0x8c]          ; 02100408 8c0099e5
	ldrsh    r1, [r8, #0x2e]          ; 0210040C fe12d8e1
	ldr      r0, [r0, #8]             ; 02100410 080090e5
	mov      r2, r4                   ; 02100414 0420a0e1
	mov      r3, #0x10                ; 02100418 1030a0e3
	bl       Sub_020B8530             ; 0210041C 43e0feeb
	ldr      r0, [sb, #0x8c]          ; 02100420 8c0099e5
	ldrsh    r1, [r8, #0x30]          ; 02100424 f013d8e1
	ldr      r0, [r0, #8]             ; 02100428 080090e5
	mov      r2, r4                   ; 0210042C 0420a0e1
	mov      r3, #0x20                ; 02100430 2030a0e3
	bl       Sub_020B8530             ; 02100434 3de0feeb
	ldr      r0, [sb, #0x8c]          ; 02100438 8c0099e5
	ldrsh    r1, [r8, #0x32]          ; 0210043C f213d8e1
	ldr      r0, [r0, #8]             ; 02100440 080090e5
	mov      r2, r4                   ; 02100444 0420a0e1
	mov      r3, #0x30                ; 02100448 3030a0e3
	bl       Sub_020B8530             ; 0210044C 37e0feeb
	ldr      r0, [sb, #0x8c]          ; 02100450 8c0099e5
	ldrsh    r1, [r8, #0x34]          ; 02100454 f413d8e1
	ldr      r0, [r0, #8]             ; 02100458 080090e5
	mov      r2, r4                   ; 0210045C 0420a0e1
	mov      r3, #0x40                ; 02100460 4030a0e3
	bl       Sub_020B8530             ; 02100464 31e0feeb
	ldr      r0, [sb, #0x8c]          ; 02100468 8c0099e5
	ldrsb    r1, [r8, #0x3a]          ; 0210046C da13d8e1
	ldr      r0, [r0, #8]             ; 02100470 080090e5
	mov      r2, r4                   ; 02100474 0420a0e1
	mov      r3, #0x50                ; 02100478 5030a0e3
	bl       Sub_020B8530             ; 0210047C 2be0feeb
	ldr      r0, [sb, #0x8c]          ; 02100480 8c0099e5
	ldr      r1, [r8, #0x40]          ; 02100484 401098e5
	ldr      r0, [r0, #8]             ; 02100488 080090e5
	mov      r2, r4                   ; 0210048C 0420a0e1
	mov      r3, #0x60                ; 02100490 6030a0e3
	bl       Sub_020B8530             ; 02100494 25e0feeb
	add      sp, sp, #8               ; 02100498 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0210049C f883bde8
.loc_021004A0:
	cmp      r8, #0                   ; 021004A0 000058e3
	cmpne    r7, #0                   ; 021004A4 00005713
	addeq    sp, sp, #8               ; 021004A8 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 021004AC f883bd08
	ldrsh    r0, [r8, #0x2a]          ; 021004B0 fa02d8e1
	ldrsh    r1, [r7, #0x2a]          ; 021004B4 fa12d7e1
	bl       Sub_02100658             ; 021004B8 660000eb
	ldr      r2, [sb, #0x8c]          ; 021004BC 8c2099e5
	add      r5, sp, #0               ; 021004C0 00508de2
	lsl      r0, r0, #1               ; 021004C4 8000a0e1
	ldrsh    r1, [r5, r0]             ; 021004C8 f01095e1
	ldr      r0, [r2, #0xc]           ; 021004CC 0c0092e5
	bl       Thunk_020B8344           ; 021004D0 9bdffeeb
	mov      r4, #0                   ; 021004D4 0040a0e3
	ldr      r0, [sb, #0x8c]          ; 021004D8 8c0099e5
	ldrsh    r1, [r7, #0x2a]          ; 021004DC fa12d7e1
	ldr      r0, [r0, #0xc]           ; 021004E0 0c0090e5
	mov      r2, r4                   ; 021004E4 0420a0e1
	mov      r3, r4                   ; 021004E8 0430a0e1
	bl       Sub_020B8530             ; 021004EC 0fe0feeb
	ldrsh    r0, [r8, #0x2e]          ; 021004F0 fe02d8e1
	ldrsh    r1, [r7, #0x2e]          ; 021004F4 fe12d7e1
	bl       Sub_02100658             ; 021004F8 560000eb
	lsl      r0, r0, #1               ; 021004FC 8000a0e1
	ldrsh    r1, [r5, r0]             ; 02100500 f01095e1
	ldr      r0, [sb, #0x8c]          ; 02100504 8c0099e5
	ldr      r0, [r0, #0xc]           ; 02100508 0c0090e5
	bl       Thunk_020B8344           ; 0210050C 8cdffeeb
	ldr      r0, [sb, #0x8c]          ; 02100510 8c0099e5
	ldrsh    r1, [r7, #0x2e]          ; 02100514 fe12d7e1
	ldr      r0, [r0, #0xc]           ; 02100518 0c0090e5
	mov      r2, r4                   ; 0210051C 0420a0e1
	mov      r3, #0x10                ; 02100520 1030a0e3
	bl       Sub_020B8530             ; 02100524 01e0feeb
	ldrsh    r0, [r8, #0x30]          ; 02100528 f003d8e1
	ldrsh    r1, [r7, #0x30]          ; 0210052C f013d7e1
	bl       Sub_02100658             ; 02100530 480000eb
	lsl      r0, r0, #1               ; 02100534 8000a0e1
	ldrsh    r1, [r5, r0]             ; 02100538 f01095e1
	ldr      r0, [sb, #0x8c]          ; 0210053C 8c0099e5
	ldr      r0, [r0, #0xc]           ; 02100540 0c0090e5
	bl       Thunk_020B8344           ; 02100544 7edffeeb
	ldr      r0, [sb, #0x8c]          ; 02100548 8c0099e5
	ldrsh    r1, [r7, #0x30]          ; 0210054C f013d7e1
	ldr      r0, [r0, #0xc]           ; 02100550 0c0090e5
	mov      r2, r4                   ; 02100554 0420a0e1
	mov      r3, #0x20                ; 02100558 2030a0e3
	bl       Sub_020B8530             ; 0210055C f3dffeeb
	ldrsh    r0, [r8, #0x32]          ; 02100560 f203d8e1
	ldrsh    r1, [r7, #0x32]          ; 02100564 f213d7e1
	bl       Sub_02100658             ; 02100568 3a0000eb
	lsl      r0, r0, #1               ; 0210056C 8000a0e1
	ldrsh    r1, [r5, r0]             ; 02100570 f01095e1
	ldr      r0, [sb, #0x8c]          ; 02100574 8c0099e5
	ldr      r0, [r0, #0xc]           ; 02100578 0c0090e5
	bl       Thunk_020B8344           ; 0210057C 70dffeeb
	ldr      r0, [sb, #0x8c]          ; 02100580 8c0099e5
	ldrsh    r1, [r7, #0x32]          ; 02100584 f213d7e1
	ldr      r0, [r0, #0xc]           ; 02100588 0c0090e5
	mov      r2, r4                   ; 0210058C 0420a0e1
	mov      r3, #0x30                ; 02100590 3030a0e3
	bl       Sub_020B8530             ; 02100594 e5dffeeb
	ldrsh    r0, [r8, #0x34]          ; 02100598 f403d8e1
	ldrsh    r1, [r7, #0x34]          ; 0210059C f413d7e1
	bl       Sub_02100658             ; 021005A0 2c0000eb
	lsl      r0, r0, #1               ; 021005A4 8000a0e1
	ldr      r2, [sb, #0x8c]          ; 021005A8 8c2099e5
	ldrsh    r1, [r5, r0]             ; 021005AC f01095e1
	ldr      r0, [r2, #0xc]           ; 021005B0 0c0092e5
	bl       Thunk_020B8344           ; 021005B4 62dffeeb
	ldr      r0, [sb, #0x8c]          ; 021005B8 8c0099e5
	ldrsh    r1, [r7, #0x34]          ; 021005BC f413d7e1
	ldr      r0, [r0, #0xc]           ; 021005C0 0c0090e5
	mov      r2, r4                   ; 021005C4 0420a0e1
	mov      r3, #0x40                ; 021005C8 4030a0e3
	bl       Sub_020B8530             ; 021005CC d7dffeeb
	ldrsb    r0, [r8, #0x3a]          ; 021005D0 da03d8e1
	ldrsb    r1, [r7, #0x3a]          ; 021005D4 da13d7e1
	bl       Sub_02100658             ; 021005D8 1e0000eb
	lsl      r0, r0, #1               ; 021005DC 8000a0e1
	ldrsh    r1, [r5, r0]             ; 021005E0 f01095e1
	ldr      r0, [sb, #0x8c]          ; 021005E4 8c0099e5
	ldr      r0, [r0, #0xc]           ; 021005E8 0c0090e5
	bl       Thunk_020B8344           ; 021005EC 54dffeeb
	ldr      r0, [sb, #0x8c]          ; 021005F0 8c0099e5
	ldrsb    r1, [r7, #0x3a]          ; 021005F4 da13d7e1
	ldr      r0, [r0, #0xc]           ; 021005F8 0c0090e5
	mov      r2, r4                   ; 021005FC 0420a0e1
	mov      r3, #0x50                ; 02100600 5030a0e3
	bl       Sub_020B8530             ; 02100604 c9dffeeb
	ldr      r0, [r8, #0x40]          ; 02100608 400098e5
	ldr      r1, [r7, #0x40]          ; 0210060C 401097e5
	bl       Sub_02100658             ; 02100610 100000eb
	lsl      r0, r0, #1               ; 02100614 8000a0e1
	ldrsh    r1, [r5, r0]             ; 02100618 f01095e1
	ldr      r0, [sb, #0x8c]          ; 0210061C 8c0099e5
	ldr      r0, [r0, #0xc]           ; 02100620 0c0090e5
	bl       Thunk_020B8344           ; 02100624 46dffeeb
	ldr      r0, [sb, #0x8c]          ; 02100628 8c0099e5
	ldr      r1, [r7, #0x40]          ; 0210062C 401097e5
	ldr      r0, [r0, #0xc]           ; 02100630 0c0090e5
	mov      r2, r4                   ; 02100634 0420a0e1
	mov      r3, #0x60                ; 02100638 6030a0e3
	bl       Sub_020B8530             ; 0210063C bbdffeeb
	ldr      r0, [sb, #0x8c]          ; 02100640 8c0099e5
	mov      r1, r6                   ; 02100644 0610a0e1
	ldr      r0, [r0, #0xc]           ; 02100648 0c0090e5
	bl       Thunk_020B8344           ; 0210064C 3cdffeeb
	add      sp, sp, #8               ; 02100650 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02100654 f883bde8


Sub_02100658::
; Leaf function (calls nothing)
; arm at 0x02100658, 0x20 bytes
; called from 1 known site(s)
	.arm
	mov      r2, #0                   ; 02100658 0020a0e3
	cmp      r1, r0                   ; 0210065C 000051e1
	movgt    r2, #1                   ; 02100660 0120a0c3
	bgt      .loc_02100670            ; 02100664 010000ca
	cmp      r1, r0                   ; 02100668 000051e1
	movlt    r2, #2                   ; 0210066C 0220a0b3
.loc_02100670:
	mov      r0, r2                   ; 02100670 0200a0e1
	bx       lr                       ; 02100674 1eff2fe1


Sub_02100678::
; Leaf function (calls nothing)
; arm at 0x02100678, 0x20 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02100678 f8432de9
	movs     r8, r1                   ; 0210067C 0180b0e1
	mov      r7, r2                   ; 02100680 0270a0e1
	mov      sb, r0                   ; 02100684 0090a0e1
	cmpne    r7, #0                   ; 02100688 00005713
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0210068C f883bd08
	mov      r5, #0                   ; 02100690 0050a0e3
	mov      r4, #2                   ; 02100694 0240a0e3


Sub_02100698::
; General logic (not yet identified)
; arm at 0x02100698, 0xD0 bytes
; calls: ObjFlagsSet, Sub_02100698
; called from 1 known site(s)
	.arm
	cmp      r5, #0                   ; 02100698 000055e3
	ldrsheq  r1, [r7, #0x2a]          ; 0210069C fa12d701
	ldrsheq  r0, [r8, #0x2a]          ; 021006A0 fa02d801
	subeq    r6, r1, r0               ; 021006A4 00604100
	beq      .loc_02100734            ; 021006A8 2100000a
	cmp      r5, #1                   ; 021006AC 010055e3
	ldrsheq  r1, [r7, #0x2e]          ; 021006B0 fe12d701
	ldrsheq  r0, [r8, #0x2e]          ; 021006B4 fe02d801
	subeq    r6, r1, r0               ; 021006B8 00604100
	beq      .loc_02100734            ; 021006BC 1c00000a
	cmp      r5, #2                   ; 021006C0 020055e3
	ldrsheq  r1, [r7, #0x30]          ; 021006C4 f013d701
	ldrsheq  r0, [r8, #0x30]          ; 021006C8 f003d801
	subeq    r6, r1, r0               ; 021006CC 00604100
	beq      .loc_02100734            ; 021006D0 1700000a
	cmp      r5, #3                   ; 021006D4 030055e3
	ldrsheq  r1, [r7, #0x32]          ; 021006D8 f213d701
	ldrsheq  r0, [r8, #0x32]          ; 021006DC f203d801
	subeq    r6, r1, r0               ; 021006E0 00604100
	beq      .loc_02100734            ; 021006E4 1200000a
	cmp      r5, #4                   ; 021006E8 040055e3
	ldrsheq  r1, [r7, #0x34]          ; 021006EC f413d701
	ldrsheq  r0, [r8, #0x34]          ; 021006F0 f403d801
	subeq    r6, r1, r0               ; 021006F4 00604100
	beq      .loc_02100734            ; 021006F8 0d00000a
	cmp      r5, #5                   ; 021006FC 050055e3
	ldrsbeq  r1, [r7, #0x3a]          ; 02100700 da13d701
	ldrsbeq  r0, [r8, #0x3a]          ; 02100704 da03d801
	subeq    r6, r1, r0               ; 02100708 00604100
	beq      .loc_02100734            ; 0210070C 0800000a
	cmp      r5, #6                   ; 02100710 060055e3
	ldreq    r1, [r7, #0x40]          ; 02100714 40109705
	ldreq    r0, [r8, #0x40]          ; 02100718 40009805
	subeq    r6, r1, r0               ; 0210071C 00604100
	beq      .loc_02100734            ; 02100720 0300000a
	cmp      r5, #7                   ; 02100724 070055e3
	ldrsbeq  r1, [r7, #0x3c]          ; 02100728 dc13d701
	ldrsbeq  r0, [r8, #0x3c]          ; 0210072C dc03d801
	subeq    r6, r1, r0               ; 02100730 00604100
.loc_02100734:
	cmp      r6, #0                   ; 02100734 000056e3
	bgt      .loc_02100750            ; 02100738 040000ca
	ldr      r0, [sb, #0x8c]          ; 0210073C 8c0099e5
	mov      r1, r4                   ; 02100740 0410a0e1
	add      r0, r0, r5, lsl #2       ; 02100744 050180e0
	ldr      r0, [r0, #0x58]          ; 02100748 580090e5
	bl       ObjFlagsSet              ; 0210074C 4c12feeb
.loc_02100750:
	add      r0, r5, #1               ; 02100750 010085e2
	lsl      r0, r0, #0x10            ; 02100754 0008a0e1
	asr      r5, r0, #0x10            ; 02100758 4058a0e1
	cmp      r5, #8                   ; 0210075C 080055e3
	blt      Sub_02100698             ; 02100760 ccffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02100764 f883bde8


Sub_02100768::
; General logic (not yet identified)
; arm at 0x02100768, 0x50 bytes
; calls: Sub_0211163C, Sub_020C7E50, UiObjSlotsResetOrFree, Thunk_02111650, Sub_020C6D20
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02100768 70402de9
	mov      r5, #0                   ; 0210076C 0050a0e3
	mov      r6, r0                   ; 02100770 0060a0e1
	mov      r0, r5                   ; 02100774 0500a0e1
	bl       Sub_0211163C             ; 02100778 af4300eb
	mov      r4, #1                   ; 0210077C 0140a0e3
	mov      r1, r0                   ; 02100780 0010a0e1
	mov      r0, r6                   ; 02100784 0600a0e1
	mov      r2, r4                   ; 02100788 0420a0e1
	bl       Sub_020C7E50             ; 0210078C af1dffeb
	mov      r0, r6                   ; 02100790 0600a0e1
	mov      r1, r5                   ; 02100794 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 02100798 eb18ffeb
	mov      r0, r5                   ; 0210079C 0500a0e1
	bl       Thunk_02111650           ; 021007A0 aa4300eb
	mov      r2, r4                   ; 021007A4 0420a0e1
	mov      r1, r0                   ; 021007A8 0010a0e1
	mov      r0, r6                   ; 021007AC 0600a0e1
	bl       Sub_020C6D20             ; 021007B0 5a19ffeb
	pop      {r4, r5, r6, pc}         ; 021007B4 7080bde8


Sub_021007B8::
; General logic (not yet identified)
; arm at 0x021007B8, 0x10 bytes
; calls: TaskGetCurrent, Sub_021007F0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 021007B8 08402de9
	bl       TaskGetCurrent           ; 021007BC 5fe2fdeb
	bl       Sub_021007F0             ; 021007C0 0a0000eb
	pop      {r3, pc}                 ; 021007C4 0880bde8


Sub_021007C8::
; General logic (not yet identified)
; arm at 0x021007C8, 0x28 bytes
; calls: TaskGetCurrent, UiObjSlotsResetOrFree, Sub_020C7EFC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021007C8 38402de9
	bl       TaskGetCurrent           ; 021007CC 5be2fdeb
	mov      r4, #1                   ; 021007D0 0140a0e3
	mov      r5, r0                   ; 021007D4 0050a0e1
	mov      r1, r4                   ; 021007D8 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 021007DC da18ffeb
	mov      r0, r5                   ; 021007E0 0500a0e1
	mov      r1, r4                   ; 021007E4 0410a0e1
	bl       Sub_020C7EFC             ; 021007E8 c31dffeb
	pop      {r3, r4, r5, pc}         ; 021007EC 3880bde8


Sub_021007F0::
; General logic (not yet identified)
; arm at 0x021007F0, 0x98 bytes
; calls: Thunk_0207A3C0, Thunk_02111698, Sub_020B8B0C, Sub_020C8314, Sub_0208C1D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 021007F0 f8402de9
	mov      r7, r0                   ; 021007F4 0070a0e1
	ldr      r0, [r7, #0x8c]          ; 021007F8 8c0097e5
	mov      r6, #0                   ; 021007FC 0060a0e3
	ldr      r0, [r0, #0x1d4]         ; 02100800 d40190e5
	tst      r0, #0x10000000          ; 02100804 010210e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02100808 f880bd18
	bl       Thunk_0207A3C0           ; 0210080C ebe6fdeb
	mov      r5, r0                   ; 02100810 0050a0e1
	mov      r0, r6                   ; 02100814 0600a0e1
	bl       Thunk_02111698           ; 02100818 9e4300eb
	mov      r4, #1                   ; 0210081C 0140a0e3
	mov      r1, r0                   ; 02100820 0010a0e1
	mov      r0, r6                   ; 02100824 0600a0e1
	mov      r2, r4                   ; 02100828 0420a0e1
	bl       Sub_020B8B0C             ; 0210082C b6e0feeb
	mov      r0, r6                   ; 02100830 0600a0e1
	bl       Thunk_02111698           ; 02100834 974300eb
	mov      r1, r0                   ; 02100838 0010a0e1
	mov      r0, r4                   ; 0210083C 0400a0e1
	mov      r2, r4                   ; 02100840 0420a0e1
	bl       Sub_020B8B0C             ; 02100844 b0e0feeb
	tst      r5, #1                   ; 02100848 010015e3
	bne      .loc_02100858            ; 0210084C 0100001a
	cmp      r0, #0                   ; 02100850 000050e3
	bne      .loc_0210085C            ; 02100854 0000001a
.loc_02100858:
	mov      r6, #1                   ; 02100858 0160a0e3
.loc_0210085C:
	cmp      r6, #0                   ; 0210085C 000056e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02100860 f880bd08
	cmp      r6, #1                   ; 02100864 010056e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02100868 f880bd18
	bl       Sub_020C8314             ; 0210086C a81effeb
	ldr      r1, [r7, #0x8c]          ; 02100870 8c1097e5
	mvn      r2, #0                   ; 02100874 0020e0e3
	mov      r0, #1                   ; 02100878 0100a0e3
	str      r2, [r1, #0x1d8]         ; 0210087C d82181e5
	bl       Sub_0208C1D4             ; 02100880 532efeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02100884 f880bde8


Sub_02100888::
; General logic (not yet identified)
; arm at 0x02100888, 0x64 bytes
; calls: TaskCreate, Sub_02100930, Sub_02100E14
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02100888 10402de9
	; func pointer
	ldr      r0, [pc, #0x30]          ; 0210088C 30009fe5
	mov      r1, #0x200               ; 02100890 021ca0e3
	bl       TaskCreate               ; 02100894 e4e1fdeb
	mov      r4, r0                   ; 02100898 0040a0e1
	; func pointer
	ldr      r0, [pc, #0x24]          ; 0210089C 24009fe5
	ldr      r1, [pc, #0x24]          ; 021008A0 24109fe5
	str      r0, [r4, #0x10]          ; 021008A4 100084e5
	ldr      r2, [r4, #0x14]          ; 021008A8 142094e5
	mov      r0, #0                   ; 021008AC 0000a0e3
	str      r2, [r1]                 ; 021008B0 002081e5
	bl       Sub_02100930             ; 021008B4 1d0000eb
	mov      r0, r4                   ; 021008B8 0400a0e1
	bl       Sub_02100E14             ; 021008BC 540100eb
	pop      {r4, pc}                 ; 021008C0 1080bde8
	; func pointer -> Sub_02100B88
	.word    0x02100B88          ; 021008C4
	; func pointer -> Sub_02100C00
	.word    0x02100C00          ; 021008C8
	.word    0x0223B9A0          ; 021008CC
	.word    0xE59F0010          ; 021008D0
	.word    0xE5900000          ; 021008D4
	.word    0xE3500000          ; 021008D8
	.word    0x03A00001          ; 021008DC
	.word    0x13A00000          ; 021008E0
	.word    0xE12FFF1E          ; 021008E4
	.word    0x0223B9A0          ; 021008E8


Thunk_021008EC::
; Thunk/veneer: forwards control to another routine
; arm at 0x021008EC, 0xC bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc]                 ; 021008EC 00009fe5
	bx       lr                       ; 021008F0 1eff2fe1
	.word    0x0223B9D8          ; 021008F4


Sub_021008F8::
; Leaf function (calls nothing)
; arm at 0x021008F8, 0x38 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #1                   ; 021008F8 010050e3
	bxne     lr                       ; 021008FC 1eff2f11
	ldr      r0, [pc, #0x24]          ; 02100900 24009fe5
	mov      r1, #0x190               ; 02100904 191ea0e3
	ldr      r2, [r0, #0x34]          ; 02100908 342090e5
	bic      r2, r2, #2               ; 0210090C 0220c2e3
	bic      r2, r2, #1               ; 02100910 0120c2e3
	bic      r2, r2, #0x20            ; 02100914 2020c2e3
	bic      r2, r2, #0x80            ; 02100918 8020c2e3
	bic      r2, r2, #0x1000000       ; 0210091C 0124c2e3
	str      r2, [r0, #0x34]          ; 02100920 342080e5
	str      r1, [r0, #0x30]          ; 02100924 301080e5
	bx       lr                       ; 02100928 1eff2fe1
	.word    0x0223B9A4          ; 0210092C


Sub_02100930::
; Contains a loop
; arm at 0x02100930, 0x258 bytes
; calls: HeapAlloc, AllocCountInc, Sub_021040C4, Sub_020BAAD0, Sub_020BAA78, Sub_0210163C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02100930 f04f2de9
	sub      sp, sp, #0xcc            ; 02100934 ccd04de2
	ldr      r1, [pc, #0x200]         ; 02100938 00129fe5
	mov      r2, #0                   ; 0210093C 0020a0e3
	str      r2, [r1, #0x30]          ; 02100940 302081e5
	str      r2, [r1, #0x34]          ; 02100944 342081e5
	strh     r2, [r1, #0x38]          ; 02100948 b823c1e1
	strh     r2, [r1, #0x3a]          ; 0210094C ba23c1e1
	str      r2, [r1, #0x3c]          ; 02100950 3c2081e5
	sub      r0, r2, #1               ; 02100954 010042e2
	str      r0, [r1, #0x40]          ; 02100958 400081e5
	str      r2, [r1, #0x48]          ; 0210095C 482081e5
	str      r2, [r1, #0x4c]          ; 02100960 4c2081e5
	str      r2, [r1, #0x50]          ; 02100964 502081e5
	ldr      r0, [pc, #0x1d4]         ; 02100968 d4019fe5
	mov      r1, #0x78                ; 0210096C 7810a0e3
	ldr      r0, [r0]                 ; 02100970 000090e5
	mov      r2, #4                   ; 02100974 0420a0e3
	bl       HeapAlloc                ; 02100978 539ffceb
	movs     r5, r0                   ; 0210097C 0050b0e1
	beq      .loc_02100988            ; 02100980 0000000a
	bl       AllocCountInc            ; 02100984 e3e5fdeb
.loc_02100988:
	ldr      r4, [pc, #0x1b0]         ; 02100988 b0419fe5
	mov      r2, #1                   ; 0210098C 0120a0e3
	mov      r3, r2                   ; 02100990 0230a0e1
	mov      r0, #0xa                 ; 02100994 0a00a0e3
	mov      r1, #0xd                 ; 02100998 0d10a0e3
	str      r5, [r4, #0x44]          ; 0210099C 445084e5
	bl       Sub_021040C4             ; 021009A0 c70d00eb
	mov      sl, #0                   ; 021009A4 00a0a0e3
	strh     sl, [r4, #8]             ; 021009A8 b8a0c4e1
	strh     sl, [r4, #0xa]           ; 021009AC baa0c4e1
	sub      r0, sl, #2               ; 021009B0 02004ae2
	str      r0, [r4]                 ; 021009B4 000084e5
	str      r0, [r4, #4]             ; 021009B8 040084e5
	sub      ip, sl, #1               ; 021009BC 01c04ae2
	strh     ip, [r4, #0xc]           ; 021009C0 bcc0c4e1
	strh     ip, [r4, #0xe]           ; 021009C4 bec0c4e1
	ldr      lr, [pc, #0x178]         ; 021009C8 78e19fe5
	ldr      r7, [pc, #0x178]         ; 021009CC 78719fe5
	strh     lr, [r4, #0x10]          ; 021009D0 b0e1c4e1
	strh     lr, [r4, #0x12]          ; 021009D4 b2e1c4e1
	strh     sl, [r4, #0x14]          ; 021009D8 b4a1c4e1
	strh     sl, [r4, #0x16]          ; 021009DC b6a1c4e1
	str      sl, [r4, #0x18]          ; 021009E0 18a084e5
	str      sl, [r4, #0x1c]          ; 021009E4 1ca084e5
	str      sl, [r4, #0x20]          ; 021009E8 20a084e5
	ldr      r6, [pc, #0x15c]         ; 021009EC 5c619fe5
	ldr      r3, [pc, #0x15c]         ; 021009F0 5c319fe5
	ldr      r2, [pc, #0x15c]         ; 021009F4 5c219fe5
	ldr      r1, [pc, #0x15c]         ; 021009F8 5c119fe5
	ldr      r0, [pc, #0x15c]         ; 021009FC 5c019fe5
	ldr      fp, [pc, #0x15c]         ; 02100A00 5cb19fe5
	str      sl, [r4, #0x24]          ; 02100A04 24a084e5
	mov      sb, #2                   ; 02100A08 0290a0e3
	mov      r8, #0x58                ; 02100A0C 5880a0e3
	mov      ip, #1                   ; 02100A10 01c0a0e3
	str      sl, [r4, #0x28]          ; 02100A14 28a084e5
	sub      r5, sp, #0xc             ; 02100A18 0c504de2
	str      ip, [sp, #0x60]          ; 02100A1C 60c08de5
	add      lr, sp, #0x60            ; 02100A20 60e08de2
	mov      ip, r5                   ; 02100A24 05c0a0e1
	str      sb, [sp, #0x64]          ; 02100A28 64908de5
	str      sl, [r4, #0x2c]          ; 02100A2C 2ca084e5
	str      r4, [sp, #0x7c]          ; 02100A30 7c408de5
	str      sl, [sp, #0x68]          ; 02100A34 68a08de5
	str      sl, [sp, #0x6c]          ; 02100A38 6ca08de5
	str      sl, [sp, #0x70]          ; 02100A3C 70a08de5
	str      r8, [sp, #0x74]          ; 02100A40 74808de5
	strh     sl, [sp, #0x78]          ; 02100A44 b8a7cde1
	strh     sl, [sp, #0x7a]          ; 02100A48 baa7cde1
	str      r7, [sp, #0x80]          ; 02100A4C 80708de5
	str      r6, [sp, #0x84]          ; 02100A50 84608de5
	str      r3, [sp, #0x88]          ; 02100A54 88308de5
	str      r2, [sp, #0x8c]          ; 02100A58 8c208de5
	str      r1, [sp, #0xa0]          ; 02100A5C a0108de5
	str      r0, [sp, #0xa4]          ; 02100A60 a4008de5
	str      fp, [sp, #0xa8]          ; 02100A64 a8b08de5
	mov      r4, #6                   ; 02100A68 0640a0e3
.loc_02100A6C:
	ldm      lr!, {r0, r1, r2, r3}    ; 02100A6C 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 02100A70 0f00ace8
	subs     r4, r4, #1               ; 02100A74 014054e2
	bne      .loc_02100A6C            ; 02100A78 fbffff1a
	mov      r4, #0                   ; 02100A7C 0040a0e3
	ldm      lr, {r0, r1, r2}         ; 02100A80 07009ee8
	stm      ip, {r0, r1, r2}         ; 02100A84 07008ce8
	mov      r0, r4                   ; 02100A88 0400a0e1
	ldm      r5, {r1, r2, r3}         ; 02100A8C 0e0095e8
	bl       Sub_020BAAD0             ; 02100A90 0ee8feeb
	ldr      r5, [pc, #0xcc]          ; 02100A94 cc509fe5
	ldr      sl, [pc, #0xcc]          ; 02100A98 cca09fe5
	ldr      sb, [pc, #0xcc]          ; 02100A9C cc909fe5
	ldr      r8, [pc, #0xcc]          ; 02100AA0 cc809fe5
	ldr      r3, [pc, #0xcc]          ; 02100AA4 cc309fe5
	ldr      r2, [pc, #0xcc]          ; 02100AA8 cc209fe5
	ldr      r1, [pc, #0xcc]          ; 02100AAC cc109fe5
	ldr      r0, [pc, #0xcc]          ; 02100AB0 cc009fe5
	mov      r6, #2                   ; 02100AB4 0260a0e3
	str      r6, [sp, #0x64]          ; 02100AB8 64608de5
	mov      r6, #0x59                ; 02100ABC 5960a0e3
	str      r6, [sp, #0x74]          ; 02100AC0 74608de5
	sub      r7, sp, #0xc             ; 02100AC4 0c704de2
	str      r5, [sp, #0x7c]          ; 02100AC8 7c508de5
	add      r6, sp, #0x60            ; 02100ACC 60608de2
	mov      r5, r7                   ; 02100AD0 0750a0e1
	str      sl, [sp, #0x80]          ; 02100AD4 80a08de5
	str      r4, [sp, #0x60]          ; 02100AD8 60408de5
	str      r4, [sp, #0x68]          ; 02100ADC 68408de5
	str      r4, [sp, #0x6c]          ; 02100AE0 6c408de5
	str      r4, [sp, #0x70]          ; 02100AE4 70408de5
	strh     r4, [sp, #0x78]          ; 02100AE8 b847cde1
	strh     r4, [sp, #0x7a]          ; 02100AEC ba47cde1
	str      sb, [sp, #0x84]          ; 02100AF0 84908de5
	str      r8, [sp, #0x88]          ; 02100AF4 88808de5
	str      r3, [sp, #0x8c]          ; 02100AF8 8c308de5
	str      r2, [sp, #0xa0]          ; 02100AFC a0208de5
	str      r1, [sp, #0xa4]          ; 02100B00 a4108de5
	str      r0, [sp, #0xa8]          ; 02100B04 a8008de5
	mov      r4, #6                   ; 02100B08 0640a0e3
.loc_02100B0C:
	ldm      r6!, {r0, r1, r2, r3}    ; 02100B0C 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 02100B10 0f00a5e8
	subs     r4, r4, #1               ; 02100B14 014054e2
	bne      .loc_02100B0C            ; 02100B18 fbffff1a
	ldm      r6, {r0, r1, r2}         ; 02100B1C 070096e8
	stm      r5, {r0, r1, r2}         ; 02100B20 070085e8
	mov      r0, #1                   ; 02100B24 0100a0e3
	ldm      r7, {r1, r2, r3}         ; 02100B28 0e0097e8
	bl       Sub_020BAAD0             ; 02100B2C e7e7feeb
	bl       Sub_020BAA78             ; 02100B30 d0e7feeb
	bl       Sub_0210163C             ; 02100B34 c00200eb
	add      sp, sp, #0xcc            ; 02100B38 ccd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02100B3C f08fbde8
	.word    0x0223B9A4          ; 02100B40
	.word    0x02173614          ; 02100B44
	.word    0x00002009          ; 02100B48
	.word    0x0223B9B4          ; 02100B4C
	.word    0x0223B9AC          ; 02100B50
	.word    0x0223B9B0          ; 02100B54
	.word    0x0223B9B8          ; 02100B58
	.word    0x0223B9BC          ; 02100B5C
	.word    0x0223B9C0          ; 02100B60
	.word    0x0223B9CC          ; 02100B64
	.word    0x0223B9A8          ; 02100B68
	.word    0x0223B9B6          ; 02100B6C
	.word    0x0223B9AE          ; 02100B70
	.word    0x0223B9B2          ; 02100B74
	.word    0x0223B9BA          ; 02100B78
	.word    0x0223B9C4          ; 02100B7C
	.word    0x0223B9C8          ; 02100B80
	.word    0x0223B9D0          ; 02100B84


Sub_02100B88::
; General logic (not yet identified)
; arm at 0x02100B88, 0x78 bytes
; calls: Sub_02100E78, Sub_020BAAB4, TaskFindById, Sub_02079118, TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02100B88 10402de9
	bl       Sub_02100E78             ; 02100B8C b90000eb
	ldr      r4, [pc, #0x60]          ; 02100B90 60409fe5
	ldr      r0, [r4, #0x34]          ; 02100B94 340094e5
	tst      r0, #0x10000             ; 02100B98 010810e3
	bne      .loc_02100BC4            ; 02100B9C 0800001a
	bl       #0x2266fa8               ; 02100BA0 009905eb
	cmp      r0, #0                   ; 02100BA4 000050e3
	beq      .loc_02100BC4            ; 02100BA8 0500000a
	ldr      r1, [r4, #0x34]          ; 02100BAC 341094e5
	tst      r1, #0x200               ; 02100BB0 020c11e3
	moveq    r0, #0x7d0               ; 02100BB4 7d0ea003
	streq    r0, [r4, #0x30]          ; 02100BB8 30008405
	orreq    r0, r1, #0x10000         ; 02100BBC 01088103
	streq    r0, [r4, #0x34]          ; 02100BC0 34008405
.loc_02100BC4:
	bl       Sub_020BAAB4             ; 02100BC4 bae7feeb
	cmp      r0, #1                   ; 02100BC8 010050e3
	popne    {r4, pc}                 ; 02100BCC 1080bd18
	ldr      r0, [pc, #0x24]          ; 02100BD0 24009fe5
	ldr      r0, [r0]                 ; 02100BD4 000090e5
	cmp      r0, #0                   ; 02100BD8 000050e3
	beq      .loc_02100BEC            ; 02100BDC 0200000a
	bl       TaskFindById             ; 02100BE0 5de1fdeb
	bl       Sub_02079118             ; 02100BE4 4be1fdeb
	pop      {r4, pc}                 ; 02100BE8 1080bde8
.loc_02100BEC:
	bl       TaskGetCurrent           ; 02100BEC 53e1fdeb
	bl       Sub_02079118             ; 02100BF0 48e1fdeb
	pop      {r4, pc}                 ; 02100BF4 1080bde8
	.word    0x0223B9A4          ; 02100BF8
	.word    0x0223B9A0          ; 02100BFC


Sub_02100C00::
; General logic (not yet identified)
; arm at 0x02100C00, 0x5C bytes
; calls: Sub_02100E2C, AllocCountDec, HeapFree, Sub_02104128
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02100C00 10402de9
	bl       Sub_02100E2C             ; 02100C04 880000eb
	ldr      r0, [pc, #0x40]          ; 02100C08 40009fe5
	ldr      r4, [r0, #0x44]          ; 02100C0C 444090e5
	cmp      r4, #0                   ; 02100C10 000054e3
	beq      .loc_02100C3C            ; 02100C14 0800000a
	beq      .loc_02100C20            ; 02100C18 0000000a
	bl       AllocCountDec            ; 02100C1C 43e5fdeb
.loc_02100C20:
	ldr      r0, [pc, #0x2c]          ; 02100C20 2c009fe5
	mov      r1, r4                   ; 02100C24 0410a0e1
	ldr      r0, [r0]                 ; 02100C28 000090e5
	bl       HeapFree                 ; 02100C2C b29efceb
	ldr      r0, [pc, #0x18]          ; 02100C30 18009fe5
	mov      r1, #0                   ; 02100C34 0010a0e3
	str      r1, [r0, #0x44]          ; 02100C38 441080e5
.loc_02100C3C:
	bl       Sub_02104128             ; 02100C3C 390d00eb
	ldr      r0, [pc, #0x10]          ; 02100C40 10009fe5
	mov      r1, #0                   ; 02100C44 0010a0e3
	str      r1, [r0]                 ; 02100C48 001080e5
	pop      {r4, pc}                 ; 02100C4C 1080bde8
	.word    0x0223B9A4          ; 02100C50
	.word    0x02173614          ; 02100C54
	.word    0x0223B9A0          ; 02100C58


Sub_02100C5C::
; General logic (not yet identified)
; arm at 0x02100C5C, 0x1B8 bytes
; calls: MiCpuCopy8, Thunk_02101690, Sub_02101764, Sub_0210416C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02100C5C 70402de9
	ldr      r4, [pc, #0x1a0]         ; 02100C60 a0419fe5
	mov      r5, r0                   ; 02100C64 0050a0e1
	cmp      r1, #0x7d0               ; 02100C68 7d0e51e3
	ldreq    r0, [r4, #0x34]          ; 02100C6C 34009405
	orreq    r0, r0, #0x40000         ; 02100C70 01078003
	streq    r0, [r4, #0x34]          ; 02100C74 34008405
	beq      .loc_02100E00            ; 02100C78 6000000a
	ldr      r3, [pc, #0x188]         ; 02100C7C 88319fe5
	cmp      r1, r3                   ; 02100C80 030051e1
	bne      .loc_02100CC0            ; 02100C84 0d00001a
	ldr      r1, [r4, #0x34]          ; 02100C88 341094e5
	mov      r0, r2                   ; 02100C8C 0200a0e1
	orr      r1, r1, #0x80000         ; 02100C90 021781e3
	str      r1, [r4, #0x34]          ; 02100C94 341084e5
	ldr      r1, [r4, #0x44]          ; 02100C98 441094e5
	mov      r2, #0x78                ; 02100C9C 7820a0e3
	bl       MiCpuCopy8               ; 02100CA0 161dfceb
	ldr      r0, [r4, #0x44]          ; 02100CA4 440094e5
	bl       Thunk_02101690           ; 02100CA8 780200eb
	bl       Sub_02101764             ; 02100CAC ac0200eb
	ldr      r0, [r4, #0x34]          ; 02100CB0 340094e5
	orr      r0, r0, #0x20            ; 02100CB4 200080e3
	str      r0, [r4, #0x34]          ; 02100CB8 340084e5
	b        .loc_02100E00            ; 02100CBC 4f0000ea
.loc_02100CC0:
	add      r0, r3, #0x64            ; 02100CC0 640083e2
	cmp      r1, r0                   ; 02100CC4 000051e1
	bne      .loc_02100CE0            ; 02100CC8 0400001a
	ldr      r3, [r4, #0x34]          ; 02100CCC 343094e5
	ldr      r1, [pc, #0x138]         ; 02100CD0 38119fe5
	mov      r0, r2                   ; 02100CD4 0200a0e1
	orr      r3, r3, #0x100000        ; 02100CD8 013683e3
	b        .loc_02100DF4            ; 02100CDC 440000ea
.loc_02100CE0:
	add      r0, r3, #0xc8            ; 02100CE0 c80083e2
	cmp      r1, r0                   ; 02100CE4 000051e1
	bne      .loc_02100D10            ; 02100CE8 0800001a
	ldr      r0, [r4, #0x34]          ; 02100CEC 340094e5
	orr      r1, r0, #0x200000        ; 02100CF0 021680e3
	tst      r1, #0x40                ; 02100CF4 400011e3
	str      r1, [r4, #0x34]          ; 02100CF8 341084e5
	moveq    r0, #0x320               ; 02100CFC 320ea003
	streq    r0, [r4, #0x30]          ; 02100D00 30008405
	orreq    r0, r1, #0x40            ; 02100D04 40008103
	streq    r0, [r4, #0x34]          ; 02100D08 34008405
	b        .loc_02100E00            ; 02100D0C 3b0000ea
.loc_02100D10:
	cmp      r1, #0x960               ; 02100D10 960e51e3
	ldreq    r0, [r4, #0x34]          ; 02100D14 34009405
	orreq    r0, r0, #0x400000        ; 02100D18 01058003
	streq    r0, [r4, #0x34]          ; 02100D1C 34008405
	beq      .loc_02100E00            ; 02100D20 3600000a
	add      r0, r3, #0x190           ; 02100D24 190e83e2
	cmp      r1, r0                   ; 02100D28 000051e1
	ldreq    r0, [r4, #0x34]          ; 02100D2C 34009405
	orreq    r0, r0, #0x800000        ; 02100D30 02058003
	streq    r0, [r4, #0x34]          ; 02100D34 34008405
	beq      .loc_02100E00            ; 02100D38 3000000a
	add      r0, r3, #0x1f4           ; 02100D3C 7d0f83e2
	cmp      r1, r0                   ; 02100D40 000051e1
	ldreq    r0, [r4, #0x34]          ; 02100D44 34009405
	orreq    r0, r0, #0x1000000       ; 02100D48 01048003
	streq    r0, [r4, #0x34]          ; 02100D4C 34008405
	beq      .loc_02100E00            ; 02100D50 2a00000a
	add      r0, r3, #0x258           ; 02100D54 960f83e2
	cmp      r1, r0                   ; 02100D58 000051e1
	bne      .loc_02100DDC            ; 02100D5C 1e00001a
	ldr      r0, [r4, #0x34]          ; 02100D60 340094e5
	mov      r6, #0                   ; 02100D64 0060a0e3
	orr      r1, r0, #0x2000000       ; 02100D68 021480e3
	mov      r0, r6                   ; 02100D6C 0600a0e1
	str      r1, [r4, #0x34]          ; 02100D70 341084e5
	bl       Thunk_02101690           ; 02100D74 450200eb
	bl       Sub_02101764             ; 02100D78 790200eb
	ldr      r0, [r4, #0x34]          ; 02100D7C 340094e5
	bic      r0, r0, #0x20            ; 02100D80 2000c0e3
	bic      r0, r0, #0x1000000       ; 02100D84 0104c0e3
	bic      r0, r0, #0x80000         ; 02100D88 0207c0e3
	str      r0, [r4, #0x34]          ; 02100D8C 340084e5
	strh     r6, [r4, #0x38]          ; 02100D90 b863c4e1
	ldr      r0, [r4, #0x30]          ; 02100D94 300094e5
	cmp      r0, #0xc8                ; 02100D98 c80050e3
	cmpne    r0, #0xd2                ; 02100D9C d2005013
	beq      .loc_02100DAC            ; 02100DA0 0100000a
	cmp      r0, #0xdc                ; 02100DA4 dc0050e3
	bne      .loc_02100DD0            ; 02100DA8 0800001a
.loc_02100DAC:
	ldr      r0, [r4, #0x34]          ; 02100DAC 340094e5
	tst      r0, #0x80                ; 02100DB0 800010e3
	beq      .loc_02100DD0            ; 02100DB4 0500000a
	mov      r0, #1                   ; 02100DB8 0100a0e3
	mov      r1, #0                   ; 02100DBC 0010a0e3
	mov      r2, #2                   ; 02100DC0 0220a0e3
	bl       Sub_0210416C             ; 02100DC4 e80c00eb
	mov      r0, #0xb4                ; 02100DC8 b400a0e3
	strh     r0, [r4, #0x38]          ; 02100DCC b803c4e1
.loc_02100DD0:
	mov      r0, #0xcd                ; 02100DD0 cd00a0e3
	str      r0, [r4, #0x30]          ; 02100DD4 300084e5
	b        .loc_02100E00            ; 02100DD8 080000ea
.loc_02100DDC:
	cmp      r1, #0xaf0               ; 02100DDC af0e51e3
	bne      .loc_02100E00            ; 02100DE0 0600001a
	ldr      r3, [r4, #0x34]          ; 02100DE4 343094e5
	ldr      r1, [pc, #0x20]          ; 02100DE8 20109fe5
	mov      r0, r2                   ; 02100DEC 0200a0e1
	orr      r3, r3, #0x4000000       ; 02100DF0 013383e3
.loc_02100DF4:
	mov      r2, #4                   ; 02100DF4 0420a0e3
	str      r3, [r4, #0x34]          ; 02100DF8 343084e5
	bl       MiCpuCopy8               ; 02100DFC bf1cfceb
.loc_02100E00:
	str      r5, [r4, #0x40]          ; 02100E00 405084e5
	pop      {r4, r5, r6, pc}         ; 02100E04 7080bde8
	.word    0x0223B9A4          ; 02100E08
	.word    0x00000834          ; 02100E0C
	.word    0x0223B9F0          ; 02100E10


Sub_02100E14::
; Leaf function (calls nothing)
; arm at 0x02100E14, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, r0                   ; 02100E14 0010a0e1
	; func pointer
	ldr      r0, [pc, #4]             ; 02100E18 04009fe5
	ldr      ip, [pc, #4]             ; 02100E1C 04c09fe5
	bx       ip                       ; 02100E20 1cff2fe1
	; func pointer -> Sub_02100C5C
	.word    0x02100C5C          ; 02100E24
	.word    0x02266F80          ; 02100E28


Sub_02100E2C::
; Leaf function (calls nothing)
; arm at 0x02100E2C, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #0                   ; 02100E2C 0000a0e3
	ldr      ip, [pc, #4]             ; 02100E30 04c09fe5
	mov      r1, r0                   ; 02100E34 0010a0e1
	bx       ip                       ; 02100E38 1cff2fe1
	.word    0x02266F80          ; 02100E3C


Sub_02100E40::
; Leaf function (calls nothing)
; arm at 0x02100E40, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02100E40 38402de9
	ldr      r4, [pc, #0x28]          ; 02100E44 28409fe5
	mvn      r5, #0                   ; 02100E48 0050e0e3
	ldr      r0, [r4, #0x40]          ; 02100E4C 400094e5
	cmp      r0, r5                   ; 02100E50 050050e1
	popeq    {r3, r4, r5, pc}         ; 02100E54 3880bd08
	bl       #0x2266f0c               ; 02100E58 2b9805eb
	cmp      r0, #0                   ; 02100E5C 000050e3
	popne    {r3, r4, r5, pc}         ; 02100E60 3880bd18
	ldr      r0, [r4, #0x40]          ; 02100E64 400094e5
	bl       #0x2266f44               ; 02100E68 359805eb
	str      r5, [r4, #0x40]          ; 02100E6C 405084e5
	pop      {r3, r4, r5, pc}         ; 02100E70 3880bde8
	.word    0x0223B9A4          ; 02100E74


Sub_02100E78::
; Contains a loop
; arm at 0x02100E78, 0x79C bytes
; calls: Sub_02100E40, Sub_02103F4C, Thunk_021041E8, Sub_0210165C, Thunk_02101680, Sub_0210416C, Sub_021017A8, Sub_0210170C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02100E78 f0472de9
	sub      sp, sp, #0x10            ; 02100E7C 10d04de2
	mov      sb, #0x7d0               ; 02100E80 7d9ea0e3
	ldr      sl, [pc, #0x754]         ; 02100E84 54a79fe5
	mov      r7, #1                   ; 02100E88 0170a0e3
	ldr      r5, [pc, #0x750]         ; 02100E8C 50579fe5
	mov      r6, #0                   ; 02100E90 0060a0e3
	bl       Sub_02100E40             ; 02100E94 e9ffffeb
	ldr      r4, [pc, #0x748]         ; 02100E98 48479fe5
	ldr      r8, [pc, #0x748]         ; 02100E9C 48879fe5
	ldr      r0, [r4, #0x30]          ; 02100EA0 300094e5
	cmp      r0, r8                   ; 02100EA4 080050e1
	bgt      .loc_02100F68            ; 02100EA8 2e0000ca
	bge      .loc_02101298            ; 02100EAC f90000aa
	cmp      r0, #0xdc                ; 02100EB0 dc0050e3
	bgt      .loc_02100F08            ; 02100EB4 130000ca
	bge      .loc_0210113C            ; 02100EB8 9f0000aa
	cmp      r0, #0x14                ; 02100EBC 140050e3
	bgt      .loc_02100EE4            ; 02100EC0 070000ca
	bge      .loc_021010C4            ; 02100EC4 7e0000aa
	cmp      r0, #0                   ; 02100EC8 000050e3
	bgt      .loc_02100ED8            ; 02100ECC 010000ca
	moveq    r0, #0xa                 ; 02100ED0 0a00a003
	b        .loc_02100F30            ; 02100ED4 150000ea
.loc_02100ED8:
	cmp      r0, #0xa                 ; 02100ED8 0a0050e3
	beq      .loc_02101028            ; 02100EDC 5100000a
	b        .loc_021015D4            ; 02100EE0 bb0100ea
.loc_02100EE4:
	cmp      r0, #0xcd                ; 02100EE4 cd0050e3
	bgt      .loc_02100EFC            ; 02100EE8 030000ca
	bge      .loc_0210108C            ; 02100EEC 660000aa
	cmp      r0, #0xc8                ; 02100EF0 c80050e3
	beq      .loc_021010D4            ; 02100EF4 7600000a
	b        .loc_021015D4            ; 02100EF8 b50100ea
.loc_02100EFC:
	cmp      r0, #0xd2                ; 02100EFC d20050e3
	beq      .loc_0210110C            ; 02100F00 8100000a
	b        .loc_021015D4            ; 02100F04 b20100ea
.loc_02100F08:
	sub      r1, r8, #0xdc            ; 02100F08 dc1048e2
	cmp      r0, r1                   ; 02100F0C 010050e1
	bgt      .loc_02100F40            ; 02100F10 0a0000ca
	bge      .loc_02101060            ; 02100F14 510000aa
	cmp      r0, #0xe6                ; 02100F18 e60050e3
	bgt      .loc_02100F28            ; 02100F1C 010000ca
	beq      .loc_0210117C            ; 02100F20 9500000a
	b        .loc_021015D4            ; 02100F24 aa0100ea
.loc_02100F28:
	cmp      r0, #0x190               ; 02100F28 190e50e3
	moveq    r0, r1                   ; 02100F2C 0100a001
.loc_02100F30:
	streq    r0, [r4, #0x30]          ; 02100F30 30008405
	strheq   r6, [r4, #0x3a]          ; 02100F34 ba63c401
	streq    r6, [r4, #0x3c]          ; 02100F38 3c608405
	b        .loc_021015D4            ; 02100F3C a40100ea
.loc_02100F40:
	sub      r1, r8, #0x14            ; 02100F40 141048e2
	cmp      r0, r1                   ; 02100F44 010050e1
	bgt      .loc_02100F5C            ; 02100F48 030000ca
	bge      .loc_021011E0            ; 02100F4C a30000aa
	cmp      r0, #0x258               ; 02100F50 960f50e3
	beq      .loc_021011A4            ; 02100F54 9200000a
	b        .loc_021015D4            ; 02100F58 9d0100ea
.loc_02100F5C:
	cmp      r0, #0x26c               ; 02100F5C 9b0f50e3
	beq      .loc_02101228            ; 02100F60 b000000a
	b        .loc_021015D4            ; 02100F64 9a0100ea
.loc_02100F68:
	cmp      r0, #0x334               ; 02100F68 cd0f50e3
	bgt      .loc_02100FCC            ; 02100F6C 160000ca
	bge      .loc_02101550            ; 02100F70 760100aa
	add      r1, r8, #0x28            ; 02100F74 281088e2
	cmp      r0, r1                   ; 02100F78 010050e1
	bgt      .loc_02100FA4            ; 02100F7C 080000ca
	bge      .loc_02101370            ; 02100F80 fa0000aa
	add      r1, r8, #0x14            ; 02100F84 141088e2
	cmp      r0, r1                   ; 02100F88 010050e1
	bgt      .loc_02100F98            ; 02100F8C 010000ca
	beq      .loc_021012CC            ; 02100F90 cd00000a
	b        .loc_021015D4            ; 02100F94 8e0100ea
.loc_02100F98:
	cmp      r0, #0x294               ; 02100F98 a50f50e3
	beq      .loc_02101314            ; 02100F9C dc00000a
	b        .loc_021015D4            ; 02100FA0 8b0100ea
.loc_02100FA4:
	cmp      r0, #0x320               ; 02100FA4 320e50e3
	bgt      .loc_02100FBC            ; 02100FA8 030000ca
	bge      .loc_021014E4            ; 02100FAC 4c0100aa
	cmp      r0, #0x2a8               ; 02100FB0 aa0f50e3
	beq      .loc_02101378            ; 02100FB4 ef00000a
	b        .loc_021015D4            ; 02100FB8 850100ea
.loc_02100FBC:
	add      r1, r8, #0xb4            ; 02100FBC b41088e2
	cmp      r0, r1                   ; 02100FC0 010050e1
	beq      .loc_021014EC            ; 02100FC4 4801000a
	b        .loc_021015D4            ; 02100FC8 810100ea
.loc_02100FCC:
	ldr      r6, [pc, #0x61c]         ; 02100FCC 1c669fe5
	cmp      r0, r6                   ; 02100FD0 060050e1
	bgt      .loc_0210100C            ; 02100FD4 0c0000ca
	bge      .loc_021014B0            ; 02100FD8 340100aa
	sub      r1, r6, #0x14            ; 02100FDC 141046e2
	cmp      r0, r1                   ; 02100FE0 010050e1
	bgt      .loc_02100FFC            ; 02100FE4 040000ca
	bge      .loc_021013CC            ; 02100FE8 f70000aa
	add      r1, r8, #0xc8            ; 02100FEC c81088e2
	cmp      r0, r1                   ; 02100FF0 010050e1
	beq      .loc_02101574            ; 02100FF4 5e01000a
	b        .loc_021015D4            ; 02100FF8 750100ea
.loc_02100FFC:
	sub      r1, r6, #0xa             ; 02100FFC 0a1046e2
	cmp      r0, r1                   ; 02101000 010050e1
	beq      .loc_02101428            ; 02101004 0701000a
	b        .loc_021015D4            ; 02101008 710100ea
.loc_0210100C:
	add      r1, r6, #0xb9            ; 0210100C b91086e2
	cmp      r0, r1                   ; 02101010 010050e1
	bgt      .loc_021015D4            ; 02101014 6e0100ca
	bge      .loc_021015C8            ; 02101018 6a0100aa
	cmp      r0, #0x7d0               ; 0210101C 7d0e50e3
	beq      .loc_021015A8            ; 02101020 6001000a
	b        .loc_021015D4            ; 02101024 6a0100ea
.loc_02101028:
	mov      r1, r6                   ; 02101028 0610a0e1
	ldr      r3, [pc, #0x5c0]         ; 0210102C c0359fe5
	mov      r0, sb                   ; 02101030 0900a0e1
	mov      r2, r1                   ; 02101034 0120a0e1
	str      sl, [sp]                 ; 02101038 00a08de5
	bl       Sub_02103F4C             ; 0210103C c20b00eb
	ldrsh    r1, [r4, #0x3a]          ; 02101040 fa13d4e1
	add      r0, sb, #0x1f40          ; 02101044 7d0d89e2
	cmp      r1, r0                   ; 02101048 000051e1
	bne      .loc_021015D4            ; 0210104C 6001001a
	ldr      r0, [r4, #0x34]          ; 02101050 340094e5
	tst      r0, #0x40000             ; 02101054 010710e3
	movne    r0, #0x14                ; 02101058 1400a013
	b        .loc_02101174            ; 0210105C 440000ea
.loc_02101060:
	mov      r1, r6                   ; 02101060 0610a0e1
	ldr      r0, [pc, #0x58c]         ; 02101064 8c059fe5
	ldr      r3, [pc, #0x584]         ; 02101068 84359fe5
	mov      r2, r1                   ; 0210106C 0120a0e1
	str      sl, [sp]                 ; 02101070 00a08de5
	bl       Sub_02103F4C             ; 02101074 b40b00eb
	ldrsh    r0, [r4, #0x3a]          ; 02101078 fa03d4e1
	cmp      r0, r5                   ; 0210107C 050050e1
	moveq    r0, #0x14                ; 02101080 1400a003
	streq    r0, [r4, #0x30]          ; 02101084 30008405
	b        .loc_021015D4            ; 02101088 510100ea
.loc_0210108C:
	ldrsh    r0, [r4, #0x38]          ; 0210108C f803d4e1
	sub      r0, r0, #1               ; 02101090 010040e2
	strh     r0, [r4, #0x38]          ; 02101094 b803c4e1
	ldrsh    r0, [r4, #0x38]          ; 02101098 f803d4e1
	cmp      r0, #0                   ; 0210109C 000050e3
	bgt      .loc_021015D4            ; 021010A0 4b0100ca
	bl       Thunk_021041E8           ; 021010A4 4f0c00eb
	ldr      r1, [r4, #0x34]          ; 021010A8 341094e5
	mov      r0, #0x14                ; 021010AC 1400a0e3
	bic      r1, r1, #0x80            ; 021010B0 8010c1e3
	orr      r1, r1, #0x4000          ; 021010B4 011981e3
	str      r1, [r4, #0x34]          ; 021010B8 341084e5
.loc_021010BC:
	str      r0, [r4, #0x30]          ; 021010BC 300084e5
	b        .loc_021015D4            ; 021010C0 430100ea
.loc_021010C4:
	bl       Sub_0210165C             ; 021010C4 640100eb
	cmp      r0, #1                   ; 021010C8 010050e3
	moveq    r0, #0xc8                ; 021010CC c800a003
	b        .loc_02100F30            ; 021010D0 96ffffea
.loc_021010D4:
	bl       Thunk_02101680           ; 021010D4 690100eb
	mov      r1, r0                   ; 021010D8 0010a0e1
	ldr      r0, [pc, #0x518]         ; 021010DC 18059fe5
	ldr      r3, [pc, #0x50c]         ; 021010E0 0c359fe5
	str      sl, [sp]                 ; 021010E4 00a08de5
	mov      r2, #0x78                ; 021010E8 7820a0e3
	bl       Sub_02103F4C             ; 021010EC 960b00eb
	ldrsh    r0, [r4, #0x3a]          ; 021010F0 fa03d4e1
	cmp      r0, r5                   ; 021010F4 050050e1
	bne      .loc_021015D4            ; 021010F8 3501001a
	ldr      r0, [r4, #0x34]          ; 021010FC 340094e5
	tst      r0, #0x80000             ; 02101100 020710e3
	movne    r0, #0xd2                ; 02101104 d200a013
	b        .loc_02101174            ; 02101108 190000ea
.loc_0210110C:
	ldr      r0, [r4, #0x34]          ; 0210110C 340094e5
	tst      r0, #0x80                ; 02101110 800010e3
	beq      .loc_021015D4            ; 02101114 2e01000a
	mov      r0, r7                   ; 02101118 0700a0e1
	mov      r1, r6                   ; 0210111C 0610a0e1
	mov      r2, r0                   ; 02101120 0020a0e1
	bl       Sub_0210416C             ; 02101124 100c00eb
	mov      r0, #0xdc                ; 02101128 dc00a0e3
.loc_0210112C:
	str      r0, [r4, #0x30]          ; 0210112C 300084e5
	strh     r6, [r4, #0x3a]          ; 02101130 ba63c4e1
	str      r6, [r4, #0x3c]          ; 02101134 3c6084e5
	b        .loc_021015D4            ; 02101138 250100ea
.loc_0210113C:
	mov      r1, r6                   ; 0210113C 0610a0e1
	ldr      r0, [pc, #0x4b8]         ; 02101140 b8049fe5
	ldr      r3, [pc, #0x4a8]         ; 02101144 a8349fe5
	mov      r2, r1                   ; 02101148 0120a0e1
	str      sl, [sp]                 ; 0210114C 00a08de5
	bl       Sub_02103F4C             ; 02101150 7d0b00eb
	ldrsh    r0, [r4, #0x3a]          ; 02101154 fa03d4e1
	cmp      r0, r5                   ; 02101158 050050e1
	bne      .loc_021015D4            ; 0210115C 1c01001a
	ldr      r0, [r4, #0x34]          ; 02101160 340094e5
	tst      r0, #0x1000000           ; 02101164 010410e3
	movne    r0, #0xb4                ; 02101168 b400a013
	strhne   r0, [r4, #0x38]          ; 0210116C b803c411
	movne    r0, #0xe6                ; 02101170 e600a013
.loc_02101174:
	strne    r0, [r4, #0x30]          ; 02101174 30008415
	b        .loc_021015D4            ; 02101178 150100ea
.loc_0210117C:
	ldrsh    r0, [r4, #0x38]          ; 0210117C f803d4e1
	sub      r0, r0, #1               ; 02101180 010040e2
	strh     r0, [r4, #0x38]          ; 02101184 b803c4e1
	ldrsh    r0, [r4, #0x38]          ; 02101188 f803d4e1
	cmp      r0, #0                   ; 0210118C 000050e3
	bgt      .loc_021015D4            ; 02101190 0f0100ca
	bl       Thunk_021041E8           ; 02101194 130c00eb
	bl       Sub_021017A8             ; 02101198 820100eb
	mov      r0, #0x258               ; 0210119C 960fa0e3
	b        .loc_021010BC            ; 021011A0 c5ffffea
.loc_021011A4:
	mov      r0, r6                   ; 021011A4 0600a0e1
	bl       Sub_0210170C             ; 021011A8 570100eb
	sub      r1, r0, #1               ; 021011AC 011040e2
	lsl      r1, r1, #0x10            ; 021011B0 0118a0e1
	asr      r1, r1, #0x10            ; 021011B4 4118a0e1
	lsl      r1, r1, #0x10            ; 021011B8 0118a0e1
	lsr      r1, r1, #0x10            ; 021011BC 2118a0e1
	cmp      r1, #1                   ; 021011C0 010051e3
	bhi      .loc_021015D4            ; 021011C4 0201008a
	sub      r1, r8, #0x14            ; 021011C8 141048e2
	str      r1, [r4, #0x30]          ; 021011CC 301084e5
	strh     r6, [r4, #0x3a]          ; 021011D0 ba63c4e1
	str      r6, [r4, #0x3c]          ; 021011D4 3c6084e5
	str      r0, [r4, #0x48]          ; 021011D8 480084e5
	b        .loc_021015D4            ; 021011DC fc0000ea
.loc_021011E0:
	ldr      r0, [pc, #0x41c]         ; 021011E0 1c049fe5
	ldr      r1, [pc, #0x41c]         ; 021011E4 1c149fe5
	ldr      r3, [pc, #0x404]         ; 021011E8 04349fe5
	str      sl, [sp]                 ; 021011EC 00a08de5
	mov      r2, #4                   ; 021011F0 0420a0e3
	bl       Sub_02103F4C             ; 021011F4 540b00eb
	ldrsh    r0, [r4, #0x3a]          ; 021011F8 fa03d4e1
	cmp      r0, r5                   ; 021011FC 050050e1
	bne      .loc_021015D4            ; 02101200 f300001a
	mov      r0, r7                   ; 02101204 0700a0e1
	mov      r3, #0x26c               ; 02101208 9b3fa0e3
	mov      r2, r0                   ; 0210120C 0020a0e1
	mov      r1, r6                   ; 02101210 0610a0e1
	str      r3, [r4, #0x30]          ; 02101214 303084e5
	bl       Sub_0210416C             ; 02101218 d30b00eb
	mov      r0, #0xb4                ; 0210121C b400a0e3
	strh     r0, [r4, #0x38]          ; 02101220 b803c4e1
	b        .loc_021015D4            ; 02101224 ea0000ea
.loc_02101228:
	ldr      r0, [r4, #0x34]          ; 02101228 340094e5
	tst      r0, #0x100000            ; 0210122C 010610e3
	beq      .loc_021015D4            ; 02101230 e700000a
	bl       Thunk_021041E8           ; 02101234 eb0b00eb
	ldr      r0, [r4, #0x48]          ; 02101238 480094e5
	cmp      r0, #1                   ; 0210123C 010050e3
	ldreq    r0, [r4, #0x4c]          ; 02101240 4c009405
	cmpeq    r0, #1                   ; 02101244 01005003
	bne      .loc_02101274            ; 02101248 0900001a
	bl       Sub_021016A0             ; 0210124C 130100eb
	mov      r0, r7                   ; 02101250 0700a0e1
	mov      r1, r6                   ; 02101254 0610a0e1
	mov      r2, #7                   ; 02101258 0720a0e3
	bl       Sub_0210416C             ; 0210125C c20b00eb
	str      r8, [r4, #0x30]          ; 02101260 308084e5
	ldr      r0, [r4, #0x34]          ; 02101264 340094e5
	orr      r0, r0, #0x100           ; 02101268 010c80e3
.loc_0210126C:
	str      r0, [r4, #0x34]          ; 0210126C 340084e5
	b        .loc_021015D4            ; 02101270 d70000ea
.loc_02101274:
	mov      r4, #2                   ; 02101274 0240a0e3
	mov      r2, r4                   ; 02101278 0420a0e1
	mov      r0, #1                   ; 0210127C 0100a0e3
	mov      r1, #0                   ; 02101280 0010a0e3
	bl       Sub_0210416C             ; 02101284 b80b00eb
	ldr      r0, [pc, #0x358]         ; 02101288 58039fe5
	add      r1, r4, #0x274           ; 0210128C 9d1f84e2
.loc_02101290:
	str      r1, [r0, #0x30]          ; 02101290 301080e5
	b        .loc_021015D4            ; 02101294 ce0000ea
.loc_02101298:
	ldrsh    r0, [r4, #0x38]          ; 02101298 f803d4e1
	sub      r0, r0, #1               ; 0210129C 010040e2
	strh     r0, [r4, #0x38]          ; 021012A0 b803c4e1
	ldrsh    r0, [r4, #0x38]          ; 021012A4 f803d4e1
	cmp      r0, #0                   ; 021012A8 000050e3
	bgt      .loc_021015D4            ; 021012AC c80000ca
	bl       Thunk_021041E8           ; 021012B0 cc0b00eb
	ldr      r0, [r4, #0x34]          ; 021012B4 340094e5
	tst      r0, #0x100               ; 021012B8 010c10e3
	addne    r0, r8, #0x14            ; 021012BC 14008812
	strne    r0, [r4, #0x30]          ; 021012C0 30008415
	streq    sb, [r4, #0x30]          ; 021012C4 30908405
	b        .loc_021015D4            ; 021012C8 c10000ea
.loc_021012CC:
	mov      r0, #0x294               ; 021012CC a50fa0e3
	str      r0, [r4, #0x30]          ; 021012D0 300084e5
	ldr      r1, [r4, #0x34]          ; 021012D4 341094e5
	ldr      r0, [pc, #0x32c]         ; 021012D8 2c039fe5
	orr      r2, r1, #0x200           ; 021012DC 022c81e3
	str      r2, [r4, #0x34]          ; 021012E0 342084e5
	mov      r4, #0xa                 ; 021012E4 0a40a0e3
	mov      r3, #0x20                ; 021012E8 2030a0e3
	add      r1, sp, #4               ; 021012EC 04108de2
	mov      r2, #4                   ; 021012F0 0420a0e3
	str      r6, [sp, #4]             ; 021012F4 04608de5
	str      r6, [sp, #8]             ; 021012F8 08608de5
	strb     r4, [sp, #0xc]           ; 021012FC 0c40cde5
	strb     r4, [sp, #0xd]           ; 02101300 0d40cde5
	strb     r6, [sp, #0xe]           ; 02101304 0e60cde5
	strb     r3, [sp, #0xf]           ; 02101308 0f30cde5
	bl       Sub_02110CD0             ; 0210130C 6f3e00eb
	b        .loc_021015D4            ; 02101310 af0000ea
.loc_02101314:
	ldr      r0, [r4, #0x50]          ; 02101314 500094e5
	cmp      r0, #0                   ; 02101318 000050e3
	beq      .loc_021015D4            ; 0210131C ac00000a
	cmp      r0, #2                   ; 02101320 020050e3
	bne      .loc_02101340            ; 02101324 0500001a
	mov      r0, #0x69                ; 02101328 6900a0e3
	bl       EventFlagSet             ; 0210132C 4aaffeeb
	str      sb, [r4, #0x30]          ; 02101330 309084e5
	ldr      r0, [r4, #0x34]          ; 02101334 340094e5
	bic      r0, r0, #0x200           ; 02101338 020cc0e3
	b        .loc_0210126C            ; 0210133C caffffea
.loc_02101340:
	add      r0, r8, #0x28            ; 02101340 280088e2
	str      r0, [r4, #0x30]          ; 02101344 300084e5
	ldr      r0, [r4, #0x34]          ; 02101348 340094e5
	bic      r0, r0, #0x200           ; 0210134C 020cc0e3
	str      r0, [r4, #0x34]          ; 02101350 340084e5
	tst      r0, #0x400000            ; 02101354 010510e3
	bne      .loc_021015D4            ; 02101358 9d00001a
	mov      r1, r6                   ; 0210135C 0610a0e1
	mov      r2, r1                   ; 02101360 0120a0e1
	mov      r0, r7                   ; 02101364 0700a0e1
.loc_02101368:
	bl       Sub_0210416C             ; 02101368 7f0b00eb
	b        .loc_021015D4            ; 0210136C 980000ea
.loc_02101370:
	mov      r0, #0x2a8               ; 02101370 aa0fa0e3
	b        .loc_0210112C            ; 02101374 6cffffea
.loc_02101378:
	mov      r7, #0x960               ; 02101378 967ea0e3
	ldr      r3, [pc, #0x270]         ; 0210137C 70329fe5
	mov      r0, r7                   ; 02101380 0700a0e1
	mov      r1, r6                   ; 02101384 0610a0e1
	mov      r2, r6                   ; 02101388 0620a0e1
	str      sl, [sp]                 ; 0210138C 00a08de5
	bl       Sub_02103F4C             ; 02101390 ed0a00eb
	ldrsh    r0, [r4, #0x3a]          ; 02101394 fa03d4e1
	cmp      r0, r5                   ; 02101398 050050e1
	bne      .loc_021015D4            ; 0210139C 8c00001a
	ldr      r0, [r4, #0x34]          ; 021013A0 340094e5
	tst      r0, #0x400000            ; 021013A4 010510e3
	beq      .loc_021015D4            ; 021013A8 8900000a
	sub      r0, r7, #0x258           ; 021013AC 960f47e2
	str      r0, [r4, #0x30]          ; 021013B0 300084e5
	str      r6, [r4, #0x48]          ; 021013B4 486084e5
	str      r6, [r4, #0x4c]          ; 021013B8 4c6084e5
	bl       Thunk_021041E8           ; 021013BC 890b00eb
	ldr      r0, [r4, #0x34]          ; 021013C0 340094e5
	orr      r0, r0, #0x400           ; 021013C4 010b80e3
	b        .loc_0210126C            ; 021013C8 a7ffffea
.loc_021013CC:
	mov      r0, r7                   ; 021013CC 0700a0e1
	bl       Sub_0210170C             ; 021013D0 cd0000eb
	sub      r1, r0, #1               ; 021013D4 011040e2
	lsl      r1, r1, #0x10            ; 021013D8 0118a0e1
	asr      r1, r1, #0x10            ; 021013DC 4118a0e1
	lsl      r1, r1, #0x10            ; 021013E0 0118a0e1
	lsr      r1, r1, #0x10            ; 021013E4 2118a0e1
	cmp      r1, #1                   ; 021013E8 010051e3
	bhi      .loc_021015D4            ; 021013EC 7800008a
	sub      r1, r6, #0xa             ; 021013F0 0a1046e2
	str      r1, [r4, #0x30]          ; 021013F4 301084e5
	mov      r1, #0                   ; 021013F8 0010a0e3
	strh     r1, [r4, #0x3a]          ; 021013FC ba13c4e1
	str      r1, [r4, #0x3c]          ; 02101400 3c1084e5
	str      r0, [r4, #0x48]          ; 02101404 480084e5
	mov      r0, #0xb4                ; 02101408 b400a0e3
	strh     r0, [r4, #0x38]          ; 0210140C b803c4e1
	ldr      r0, [r4, #0x4c]          ; 02101410 4c0094e5
	cmp      r0, #0                   ; 02101414 000050e3
	bne      .loc_021015D4            ; 02101418 6d00001a
	mov      r0, r7                   ; 0210141C 0700a0e1
	mov      r2, r7                   ; 02101420 0720a0e1
	b        .loc_02101368            ; 02101424 cfffffea
.loc_02101428:
	mov      r5, #0xaf0               ; 02101428 af5ea0e3
	ldr      r1, [pc, #0x1d4]         ; 0210142C d4119fe5
	ldr      r3, [pc, #0x1bc]         ; 02101430 bc319fe5
	mov      r0, r5                   ; 02101434 0500a0e1
	str      sl, [sp]                 ; 02101438 00a08de5
	mov      r2, #4                   ; 0210143C 0420a0e3
	bl       Sub_02103F4C             ; 02101440 c10a00eb
	ldrsh    r1, [r4, #0x3a]          ; 02101444 fa13d4e1
	rsb      r0, r5, #0x3200          ; 02101448 320c65e2
	cmp      r1, r0                   ; 0210144C 000051e1
	bne      .loc_021015D4            ; 02101450 5f00001a
	ldr      r0, [r4, #0x34]          ; 02101454 340094e5
	tst      r0, #0x4000000           ; 02101458 010310e3
	beq      .loc_021015D4            ; 0210145C 5c00000a
	bl       Thunk_021041E8           ; 02101460 600b00eb
	ldr      r0, [r4, #0x48]          ; 02101464 480094e5
	mov      r1, #0                   ; 02101468 0010a0e3
	cmp      r0, #1                   ; 0210146C 010050e3
	ldreq    r0, [r4, #0x4c]          ; 02101470 4c009405
	cmpeq    r0, #1                   ; 02101474 01005003
	bne      .loc_02101498            ; 02101478 0600001a
	mov      r2, r1                   ; 0210147C 0120a0e1
	mov      r0, r7                   ; 02101480 0700a0e1
	bl       Sub_0210416C             ; 02101484 380b00eb
	str      r6, [r4, #0x30]          ; 02101488 306084e5
	ldr      r0, [r4, #0x34]          ; 0210148C 340094e5
	orr      r0, r0, #0x2000          ; 02101490 020a80e3
	b        .loc_0210126C            ; 02101494 74ffffea
.loc_02101498:
	mov      r0, #1                   ; 02101498 0100a0e3
	mov      r2, #0xd                 ; 0210149C 0d20a0e3
	bl       Sub_0210416C             ; 021014A0 310b00eb
	ldr      r1, [pc, #0x144]         ; 021014A4 44119fe5
	ldr      r0, [pc, #0x138]         ; 021014A8 38019fe5
	b        .loc_02101290            ; 021014AC 77ffffea
.loc_021014B0:
	ldrsh    r0, [r4, #0x38]          ; 021014B0 f803d4e1
	sub      r0, r0, #1               ; 021014B4 010040e2
	strh     r0, [r4, #0x38]          ; 021014B8 b803c4e1
	ldrsh    r0, [r4, #0x38]          ; 021014BC f803d4e1
	cmp      r0, #0                   ; 021014C0 000050e3
	bgt      .loc_021015D4            ; 021014C4 420000ca
	bl       Thunk_021041E8           ; 021014C8 460b00eb
	ldr      r0, [r4, #0x34]          ; 021014CC 340094e5
	tst      r0, #0x2000              ; 021014D0 020a10e3
	streq    sb, [r4, #0x30]          ; 021014D4 30908405
	beq      .loc_021015D4            ; 021014D8 3d00000a
	bl       Sub_021017C8             ; 021014DC b90000eb
	b        .loc_021015D4            ; 021014E0 3b0000ea
.loc_021014E4:
	add      r0, r8, #0xb4            ; 021014E4 b40088e2
	b        .loc_0210112C            ; 021014E8 0fffffea
.loc_021014EC:
	ldr      r0, [pc, #0x11c]         ; 021014EC 1c019fe5
	ldr      r3, [pc, #0xfc]          ; 021014F0 fc309fe5
	mov      r1, r6                   ; 021014F4 0610a0e1
	mov      r2, r6                   ; 021014F8 0620a0e1
	str      sl, [sp]                 ; 021014FC 00a08de5
	bl       Sub_02103F4C             ; 02101500 910a00eb
	ldrsh    r0, [r4, #0x3a]          ; 02101504 fa03d4e1
	cmp      r0, r5                   ; 02101508 050050e1
	bne      .loc_021015D4            ; 0210150C 3000001a
	bl       Sub_0209AB68             ; 02101510 9465feeb
	cmp      r0, #1                   ; 02101514 010050e3
	beq      .loc_02101524            ; 02101518 0100000a
	bl       Thunk_0209AB34           ; 0210151C 8465feeb
	b        .loc_021015D4            ; 02101520 2b0000ea
.loc_02101524:
	ldr      r0, [r4, #0x34]          ; 02101524 340094e5
	tst      r0, #0x200000            ; 02101528 020610e3
	beq      .loc_021015D4            ; 0210152C 2800000a
	mov      r1, r6                   ; 02101530 0610a0e1
	mov      r0, r7                   ; 02101534 0700a0e1
	mov      r2, #0xa                 ; 02101538 0a20a0e3
	bl       Sub_0210416C             ; 0210153C 0a0b00eb
	mov      r0, #0xb4                ; 02101540 b400a0e3
	strh     r0, [r4, #0x38]          ; 02101544 b803c4e1
	mov      r0, #0x334               ; 02101548 cd0fa0e3
	b        .loc_021010BC            ; 0210154C dafeffea
.loc_02101550:
	ldrsh    r0, [r4, #0x38]          ; 02101550 f803d4e1
	sub      r0, r0, #1               ; 02101554 010040e2
	strh     r0, [r4, #0x38]          ; 02101558 b803c4e1
	ldrsh    r0, [r4, #0x38]          ; 0210155C f803d4e1
	cmp      r0, #0                   ; 02101560 000050e3
	bgt      .loc_021015D4            ; 02101564 1a0000ca
	bl       Thunk_021041E8           ; 02101568 1e0b00eb
	add      r0, r8, #0xc8            ; 0210156C c80088e2
	b        .loc_0210112C            ; 02101570 edfeffea
.loc_02101574:
	mov      r1, #0                   ; 02101574 0010a0e3
	ldr      r3, [pc, #0x74]          ; 02101578 74309fe5
	mov      r2, r1                   ; 0210157C 0120a0e1
	str      sl, [sp]                 ; 02101580 00a08de5
	add      r0, r6, #0x2a8           ; 02101584 aa0f86e2
	bl       Sub_02103F4C             ; 02101588 6f0a00eb
	ldrsh    r0, [r4, #0x3a]          ; 0210158C fa03d4e1
	cmp      r0, r5                   ; 02101590 050050e1
	bne      .loc_021015D4            ; 02101594 0e00001a
	ldr      r0, [r4, #0x34]          ; 02101598 340094e5
	tst      r0, #0x800000            ; 0210159C 020510e3
	strne    sb, [r4, #0x30]          ; 021015A0 30908415
	b        .loc_021015D4            ; 021015A4 0a0000ea
.loc_021015A8:
	bl       Thunk_021041E8           ; 021015A8 0e0b00eb
	bl       Sub_0209AB68             ; 021015AC 6d65feeb
	cmp      r0, #1                   ; 021015B0 010050e3
	addeq    r0, r6, #0xb9            ; 021015B4 b9008602
	streq    r0, [r4, #0x30]          ; 021015B8 30008405
	beq      .loc_021015D4            ; 021015BC 0400000a
	bl       Thunk_0209AB34           ; 021015C0 5b65feeb
	b        .loc_021015D4            ; 021015C4 020000ea
.loc_021015C8:
	str      r5, [r4, #0x30]          ; 021015C8 305084e5
	bl       Sub_02101614             ; 021015CC 100000eb
	bl       Thunk_02101650           ; 021015D0 1e0000eb
.loc_021015D4:
	bl       Sub_0210177C             ; 021015D4 680000eb
	add      sp, sp, #0x10            ; 021015D8 10d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 021015DC f087bde8
	.word    0x0223B9E0          ; 021015E0
	.word    0x00002710          ; 021015E4
	.word    0x0223B9A4          ; 021015E8
	.word    0x00000276          ; 021015EC
	.word    0x0000071C          ; 021015F0
	.word    0x0223B9DE          ; 021015F4
	.word    0x00000A8C          ; 021015F8
	.word    0x00000834          ; 021015FC
	.word    0x00000A28          ; 02101600
	.word    0x00000898          ; 02101604
	.word    0x0223B9EC          ; 02101608
	.word    0x0223B9F4          ; 0210160C
	.word    0x000008FC          ; 02101610


Sub_02101614::
; General logic (not yet identified)
; arm at 0x02101614, 0x28 bytes
; calls: Sub_020BBAA8, Sub_020C8314
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02101614 38402de9
	mov      r5, #1                   ; 02101618 0150a0e3
	mov      r0, r5                   ; 0210161C 0500a0e1
	bl       Sub_020BBAA8             ; 02101620 20e9feeb
	mov      r4, r0                   ; 02101624 0040a0e1
	bl       Sub_020C8314             ; 02101628 391bffeb
	ldr      r0, [r4, #0x8c]          ; 0210162C 8c0094e5
	sub      r1, r5, #2               ; 02101630 021045e2
	str      r1, [r0, #0x1d8]         ; 02101634 d81180e5
	pop      {r3, r4, r5, pc}         ; 02101638 3880bde8


Sub_0210163C::
; Leaf function (calls nothing)
; arm at 0x0210163C, 0x14 bytes
; called from 1 known site(s)
	.arm
	mvn      r0, #0                   ; 0210163C 0000e0e3
	; func pointer
	ldr      ip, [pc, #4]             ; 02101640 04c09fe5
	mov      r1, r0                   ; 02101644 0010a0e1
	bx       ip                       ; 02101648 1cff2fe1
	; func pointer -> Sub_02104084
	.word    0x02104084          ; 0210164C


Thunk_02101650::
; Thunk/veneer: forwards control to another routine
; arm at 0x02101650, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02101650 00c09fe5
	bx       ip                       ; 02101654 1cff2fe1
	; func pointer -> Thunk_021040B8
	.word    0x021040B8          ; 02101658


Sub_0210165C::
; Leaf function (calls nothing)
; arm at 0x0210165C, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0210165C 18009fe5
	ldr      r0, [r0, #0x34]          ; 02101660 340090e5
	tst      r0, #2                   ; 02101664 020010e3
	movne    r0, #1                   ; 02101668 0100a013
	moveq    r0, #0                   ; 0210166C 0000a003
	lsl      r0, r0, #0x10            ; 02101670 0008a0e1
	asr      r0, r0, #0x10            ; 02101674 4008a0e1
	bx       lr                       ; 02101678 1eff2fe1
	.word    0x0223B9A4          ; 0210167C


Thunk_02101680::
; Thunk/veneer: forwards control to another routine
; arm at 0x02101680, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02101680 04009fe5
	ldr      r0, [r0, #0x20]          ; 02101684 200090e5
	bx       lr                       ; 02101688 1eff2fe1
	.word    0x0223B9A4          ; 0210168C


Thunk_02101690::
; Thunk/veneer: forwards control to another routine
; arm at 0x02101690, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 02101690 04109fe5
	str      r0, [r1, #0x24]          ; 02101694 240081e5
	bx       lr                       ; 02101698 1eff2fe1
	.word    0x0223B9A4          ; 0210169C


Sub_021016A0::
; General logic (not yet identified)
; arm at 0x021016A0, 0x60 bytes
; calls: MiCpuCopy8, Sub_020AD7C8, Sub_020AE7AC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 021016A0 f0412de9
	ldr      r0, [pc, #0x5c]          ; 021016A4 5c009fe5
	mov      r8, #0x78                ; 021016A8 7880a0e3
	ldr      r6, [r0, #0x20]          ; 021016AC 206090e5
	ldr      r7, [r0, #0x24]          ; 021016B0 247090e5
	mov      r1, r6                   ; 021016B4 0610a0e1
	mov      r0, r7                   ; 021016B8 0700a0e1
	mov      r2, r8                   ; 021016BC 0820a0e1
	ldm      r6, {r4, r5}             ; 021016C0 300096e8
	bl       MiCpuCopy8               ; 021016C4 8d1afceb
	ldr      r1, [r6, #0x24]          ; 021016C8 241096e5
	sub      r0, r8, #0x79            ; 021016CC 790048e2
	orr      r1, r1, #0x80            ; 021016D0 801081e3
	str      r1, [r6, #0x24]          ; 021016D4 241086e5
	stm      r6, {r4, r5}             ; 021016D8 300086e8
	str      r4, [r6, #0x54]          ; 021016DC 544086e5
	str      r5, [r6, #0x58]          ; 021016E0 585086e5
	strh     r0, [r6, #0x4e]          ; 021016E4 be04c6e1
	strh     r0, [r6, #0x50]          ; 021016E8 b005c6e1
	ldrsh    r0, [r7, #0xc]           ; 021016EC fc00d7e1
	bl       Sub_020AD7C8             ; 021016F0 34b0feeb
	ldrsh    r0, [r7, #0xc]           ; 021016F4 fc00d7e1
	bl       Sub_020AE7AC             ; 021016F8 2bb4feeb
	ldm      r6, {r0, r1}             ; 021016FC 030096e8


Sub_02101700::
; General logic (not yet identified)
; thumb at 0x02101700, 0xC bytes
; called from 0 known site(s)
	.thumb
	push     {r3, r7, lr}             ; 02101700 88b5
	.hword   0xEBFE              ; 02101702
	.word    0xE8BD81F0          ; 02101704
	.word    0x0223B9A4          ; 02101708


Sub_0210170C::
; Leaf function (calls nothing)
; arm at 0x0210170C, 0x58 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 0210170C 000050e3
	bne      .loc_02101738            ; 02101710 0800001a
	ldr      r0, [pc, #0x44]          ; 02101714 44009fe5
	ldr      r0, [r0, #0x34]          ; 02101718 340090e5
	tst      r0, #8                   ; 0210171C 080010e3
	movne    r0, #1                   ; 02101720 0100a013
	bxne     lr                       ; 02101724 1eff2f11
	tst      r0, #0x10                ; 02101728 100010e3
	beq      .loc_02101758            ; 0210172C 0900000a
	mov      r0, #2                   ; 02101730 0200a0e3
	bx       lr                       ; 02101734 1eff2fe1
.loc_02101738:
	ldr      r0, [pc, #0x20]          ; 02101738 20009fe5
	ldr      r0, [r0, #0x34]          ; 0210173C 340090e5
	tst      r0, #0x800               ; 02101740 020b10e3
	movne    r0, #1                   ; 02101744 0100a013
	bxne     lr                       ; 02101748 1eff2f11
	tst      r0, #0x1000              ; 0210174C 010a10e3
	movne    r0, #2                   ; 02101750 0200a013
	bxne     lr                       ; 02101754 1eff2f11
.loc_02101758:
	mov      r0, #0                   ; 02101758 0000a0e3
	bx       lr                       ; 0210175C 1eff2fe1
	.word    0x0223B9A4          ; 02101760


Sub_02101764::
; Leaf function (calls nothing)
; arm at 0x02101764, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02101764 0c009fe5
	ldr      r1, [r0, #0x34]          ; 02101768 341090e5
	orr      r1, r1, #1               ; 0210176C 011081e3
	str      r1, [r0, #0x34]          ; 02101770 341080e5
	bx       lr                       ; 02101774 1eff2fe1
	.word    0x0223B9A4          ; 02101778


Sub_0210177C::
; Leaf function (calls nothing)
; arm at 0x0210177C, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 0210177C 20009fe5
	ldr      r2, [r0, #0x34]          ; 02101780 342090e5
	tst      r2, #0x40                ; 02101784 400012e3
	bxeq     lr                       ; 02101788 1eff2f01
	tst      r2, #0x20000             ; 0210178C 020812e3
	moveq    r1, #0x320               ; 02101790 321ea003
	streq    r1, [r0, #0x30]          ; 02101794 30108005
	orreq    r1, r2, #0x20000         ; 02101798 02188203
	streq    r1, [r0, #0x34]          ; 0210179C 34108005
	bx       lr                       ; 021017A0 1eff2fe1
	.word    0x0223B9A4          ; 021017A4


Sub_021017A8::
; General logic (not yet identified)
; arm at 0x021017A8, 0x20 bytes
; calls: Sub_020BBAA8, Sub_020C8314
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 021017A8 08402de9
	mov      r0, #1                   ; 021017AC 0100a0e3
	bl       Sub_020BBAA8             ; 021017B0 bce8feeb
	ldr      r0, [r0, #0x8c]          ; 021017B4 8c0090e5
	mov      r1, #0x61                ; 021017B8 6110a0e3
	str      r1, [r0, #0x1d8]         ; 021017BC d81180e5
	bl       Sub_020C8314             ; 021017C0 d31affeb
	pop      {r3, pc}                 ; 021017C4 0880bde8


Sub_021017C8::
; General logic (not yet identified)
; arm at 0x021017C8, 0x58 bytes
; calls: Sub_020BBAA8, Sub_020C8314, Thunk_02101690
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 021017C8 08402de9
	mov      r0, #1                   ; 021017CC 0100a0e3
	bl       Sub_020BBAA8             ; 021017D0 b4e8feeb
	ldr      r0, [r0, #0x8c]          ; 021017D4 8c0090e5
	mov      r1, #0x59                ; 021017D8 5910a0e3
	str      r1, [r0, #0x1d8]         ; 021017DC d81180e5
	bl       Sub_020C8314             ; 021017E0 cb1affeb
	mov      r0, #0                   ; 021017E4 0000a0e3
	ldr      r1, [pc, #0x2c]          ; 021017E8 2c109fe5
	sub      r2, r0, #1               ; 021017EC 012040e2
	str      r0, [r1, #0x30]          ; 021017F0 300081e5
	str      r0, [r1, #0x34]          ; 021017F4 340081e5
	strh     r0, [r1, #0x38]          ; 021017F8 b803c1e1
	strh     r0, [r1, #0x3a]          ; 021017FC ba03c1e1
	str      r0, [r1, #0x3c]          ; 02101800 3c0081e5
	str      r2, [r1, #0x40]          ; 02101804 402081e5
	str      r0, [r1, #0x48]          ; 02101808 480081e5
	str      r0, [r1, #0x4c]          ; 0210180C 4c0081e5
	str      r0, [r1, #0x50]          ; 02101810 500081e5
	bl       Thunk_02101690           ; 02101814 9dffffeb
	pop      {r3, pc}                 ; 02101818 0880bde8
	.word    0x0223B9A4          ; 0210181C


Sub_02101820::
; General logic (not yet identified)
; arm at 0x02101820, 0x88 bytes
; calls: TaskCreate, Sub_021018B4, Sub_02101DBC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02101820 f8402de9
	mov      r7, r0                   ; 02101824 0070a0e1
	mov      r6, r1                   ; 02101828 0160a0e1
	; func pointer
	ldr      r0, [pc, #0x48]          ; 0210182C 48009fe5
	mov      r1, #0x200               ; 02101830 021ca0e3
	mov      r5, r2                   ; 02101834 0250a0e1
	bl       TaskCreate               ; 02101838 fbddfdeb
	mov      r4, r0                   ; 0210183C 0040a0e1
	; func pointer
	ldr      r1, [pc, #0x38]          ; 02101840 38109fe5
	ldr      r0, [pc, #0x38]          ; 02101844 38009fe5
	str      r1, [r4, #0x10]          ; 02101848 101084e5
	ldr      r2, [r4, #0x14]          ; 0210184C 142094e5
	ldr      r1, [pc, #0x30]          ; 02101850 30109fe5
	str      r2, [r0]                 ; 02101854 002080e5
	str      r7, [r1, #0x80]          ; 02101858 807081e5
	mov      r0, #0                   ; 0210185C 0000a0e3
	str      r0, [r7]                 ; 02101860 000087e5
	str      r5, [r1, #0x58]          ; 02101864 585081e5
	str      r6, [r1, #0x5c]          ; 02101868 5c6081e5
	bl       Sub_021018B4             ; 0210186C 100000eb
	mov      r0, r4                   ; 02101870 0400a0e1
	bl       Sub_02101DBC             ; 02101874 500100eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02101878 f880bde8
	; func pointer -> Sub_02101B5C
	.word    0x02101B5C          ; 0210187C
	; func pointer -> Sub_02101BD4
	.word    0x02101BD4          ; 02101880
	.word    0x0223B9FC          ; 02101884
	.word    0x0223BA00          ; 02101888
	.word    0xE59F0010          ; 0210188C
	.word    0xE5900000          ; 02101890
	.word    0xE3500000          ; 02101894
	.word    0x03A00001          ; 02101898
	.word    0x13A00000          ; 0210189C
	.word    0xE12FFF1E          ; 021018A0
	.word    0x0223B9FC          ; 021018A4


Thunk_021018A8::
; Thunk/veneer: forwards control to another routine
; arm at 0x021018A8, 0xC bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc]                 ; 021018A8 00009fe5
	bx       lr                       ; 021018AC 1eff2fe1
	.word    0x0223BA30          ; 021018B0


Sub_021018B4::
; Contains a loop
; arm at 0x021018B4, 0x2A8 bytes
; calls: HeapAlloc, AllocCountInc, Sub_021040C4, Sub_020BAAD0, Sub_020BAA78, Sub_021024D0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 021018B4 f04f2de9
	sub      sp, sp, #0xcc            ; 021018B8 ccd04de2
	ldr      r0, [pc, #0x250]         ; 021018BC 50029fe5
	mov      r1, #0                   ; 021018C0 0010a0e3
	ldr      r4, [pc, #0x24c]         ; 021018C4 4c429fe5
	ldr      r0, [r0]                 ; 021018C8 000090e5
	str      r1, [r4, #0x30]          ; 021018CC 301084e5
	str      r1, [r4, #0x34]          ; 021018D0 341084e5
	sub      r3, r1, #1               ; 021018D4 013041e2
	mov      r1, #0x140               ; 021018D8 051da0e3
	mov      r2, #4                   ; 021018DC 0420a0e3
	str      r3, [r4, #0x40]          ; 021018E0 403084e5
	bl       HeapAlloc                ; 021018E4 789bfceb
	movs     r5, r0                   ; 021018E8 0050b0e1
	beq      .loc_021018F4            ; 021018EC 0000000a
	bl       AllocCountInc            ; 021018F0 08e2fdeb
.loc_021018F4:
	ldr      r0, [pc, #0x218]         ; 021018F4 18029fe5
	str      r5, [r4, #0x60]          ; 021018F8 605084e5
	ldr      r0, [r0]                 ; 021018FC 000090e5
	mov      r1, #0x140               ; 02101900 051da0e3
	mov      r2, #4                   ; 02101904 0420a0e3
	bl       HeapAlloc                ; 02101908 6f9bfceb
	movs     r5, r0                   ; 0210190C 0050b0e1
	beq      .loc_02101918            ; 02101910 0000000a
	bl       AllocCountInc            ; 02101914 ffe1fdeb
.loc_02101918:
	ldr      r0, [pc, #0x1f4]         ; 02101918 f4019fe5
	str      r5, [r4, #0x64]          ; 0210191C 645084e5
	ldr      r0, [r0]                 ; 02101920 000090e5
	mov      r1, #0x140               ; 02101924 051da0e3
	mov      r2, #4                   ; 02101928 0420a0e3
	bl       HeapAlloc                ; 0210192C 669bfceb
	movs     r5, r0                   ; 02101930 0050b0e1
	beq      .loc_0210193C            ; 02101934 0000000a
	bl       AllocCountInc            ; 02101938 f6e1fdeb
.loc_0210193C:
	ldr      r0, [pc, #0x1d0]         ; 0210193C d0019fe5
	str      r5, [r4, #0x68]          ; 02101940 685084e5
	ldr      r0, [r0]                 ; 02101944 000090e5
	mov      r1, #0x140               ; 02101948 051da0e3
	mov      r2, #4                   ; 0210194C 0420a0e3
	bl       HeapAlloc                ; 02101950 5d9bfceb
	movs     r5, r0                   ; 02101954 0050b0e1
	beq      .loc_02101960            ; 02101958 0000000a
	bl       AllocCountInc            ; 0210195C ede1fdeb
.loc_02101960:
	mov      r2, #1                   ; 02101960 0120a0e3
	mov      r3, r2                   ; 02101964 0230a0e1
	mov      r0, #0xa                 ; 02101968 0a00a0e3
	mov      r1, #0xd                 ; 0210196C 0d10a0e3
	str      r5, [r4, #0x6c]          ; 02101970 6c5084e5
	bl       Sub_021040C4             ; 02101974 d20900eb
	mov      sl, #0                   ; 02101978 00a0a0e3
	strh     sl, [r4, #8]             ; 0210197C b8a0c4e1
	strh     sl, [r4, #0xa]           ; 02101980 baa0c4e1
	sub      r0, sl, #2               ; 02101984 02004ae2
	str      r0, [r4]                 ; 02101988 000084e5
	str      r0, [r4, #4]             ; 0210198C 040084e5
	sub      ip, sl, #1               ; 02101990 01c04ae2
	strh     ip, [r4, #0xc]           ; 02101994 bcc0c4e1
	strh     ip, [r4, #0xe]           ; 02101998 bec0c4e1
	ldr      lr, [pc, #0x178]         ; 0210199C 78e19fe5
	ldr      r7, [pc, #0x178]         ; 021019A0 78719fe5
	strh     lr, [r4, #0x10]          ; 021019A4 b0e1c4e1
	strh     lr, [r4, #0x12]          ; 021019A8 b2e1c4e1
	strh     sl, [r4, #0x14]          ; 021019AC b4a1c4e1
	strh     sl, [r4, #0x16]          ; 021019B0 b6a1c4e1
	str      sl, [r4, #0x18]          ; 021019B4 18a084e5
	str      sl, [r4, #0x1c]          ; 021019B8 1ca084e5
	str      sl, [r4, #0x20]          ; 021019BC 20a084e5
	ldr      r6, [pc, #0x15c]         ; 021019C0 5c619fe5
	ldr      r3, [pc, #0x15c]         ; 021019C4 5c319fe5
	ldr      r2, [pc, #0x15c]         ; 021019C8 5c219fe5
	ldr      r1, [pc, #0x15c]         ; 021019CC 5c119fe5
	ldr      r0, [pc, #0x15c]         ; 021019D0 5c019fe5
	ldr      fp, [pc, #0x15c]         ; 021019D4 5cb19fe5
	str      sl, [r4, #0x24]          ; 021019D8 24a084e5
	mov      sb, #2                   ; 021019DC 0290a0e3
	mov      r8, #0x52                ; 021019E0 5280a0e3
	mov      ip, #1                   ; 021019E4 01c0a0e3
	str      sl, [r4, #0x28]          ; 021019E8 28a084e5
	sub      r5, sp, #0xc             ; 021019EC 0c504de2
	str      ip, [sp, #0x60]          ; 021019F0 60c08de5
	add      lr, sp, #0x60            ; 021019F4 60e08de2
	mov      ip, r5                   ; 021019F8 05c0a0e1
	str      sb, [sp, #0x64]          ; 021019FC 64908de5
	str      sl, [r4, #0x2c]          ; 02101A00 2ca084e5
	str      r4, [sp, #0x7c]          ; 02101A04 7c408de5
	str      sl, [sp, #0x68]          ; 02101A08 68a08de5
	str      sl, [sp, #0x6c]          ; 02101A0C 6ca08de5
	str      sl, [sp, #0x70]          ; 02101A10 70a08de5
	str      r8, [sp, #0x74]          ; 02101A14 74808de5
	strh     sl, [sp, #0x78]          ; 02101A18 b8a7cde1
	strh     sl, [sp, #0x7a]          ; 02101A1C baa7cde1
	str      r7, [sp, #0x80]          ; 02101A20 80708de5
	str      r6, [sp, #0x84]          ; 02101A24 84608de5
	str      r3, [sp, #0x88]          ; 02101A28 88308de5
	str      r2, [sp, #0x8c]          ; 02101A2C 8c208de5
	str      r1, [sp, #0xa0]          ; 02101A30 a0108de5
	str      r0, [sp, #0xa4]          ; 02101A34 a4008de5
	str      fp, [sp, #0xa8]          ; 02101A38 a8b08de5
	mov      r4, #6                   ; 02101A3C 0640a0e3
.loc_02101A40:
	ldm      lr!, {r0, r1, r2, r3}    ; 02101A40 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 02101A44 0f00ace8
	subs     r4, r4, #1               ; 02101A48 014054e2
	bne      .loc_02101A40            ; 02101A4C fbffff1a
	mov      r4, #0                   ; 02101A50 0040a0e3
	ldm      lr, {r0, r1, r2}         ; 02101A54 07009ee8
	stm      ip, {r0, r1, r2}         ; 02101A58 07008ce8
	mov      r0, r4                   ; 02101A5C 0400a0e1
	ldm      r5, {r1, r2, r3}         ; 02101A60 0e0095e8
	bl       Sub_020BAAD0             ; 02101A64 19e4feeb
	ldr      r5, [pc, #0xcc]          ; 02101A68 cc509fe5
	ldr      sl, [pc, #0xcc]          ; 02101A6C cca09fe5
	ldr      sb, [pc, #0xcc]          ; 02101A70 cc909fe5
	ldr      r8, [pc, #0xcc]          ; 02101A74 cc809fe5
	ldr      r3, [pc, #0xcc]          ; 02101A78 cc309fe5
	ldr      r2, [pc, #0xcc]          ; 02101A7C cc209fe5
	ldr      r1, [pc, #0xcc]          ; 02101A80 cc109fe5
	ldr      r0, [pc, #0xcc]          ; 02101A84 cc009fe5
	mov      r6, #2                   ; 02101A88 0260a0e3
	str      r6, [sp, #0x64]          ; 02101A8C 64608de5
	mov      r6, #0x53                ; 02101A90 5360a0e3
	str      r6, [sp, #0x74]          ; 02101A94 74608de5
	sub      r7, sp, #0xc             ; 02101A98 0c704de2
	str      r5, [sp, #0x7c]          ; 02101A9C 7c508de5
	add      r6, sp, #0x60            ; 02101AA0 60608de2
	mov      r5, r7                   ; 02101AA4 0750a0e1
	str      sl, [sp, #0x80]          ; 02101AA8 80a08de5
	str      r4, [sp, #0x60]          ; 02101AAC 60408de5
	str      r4, [sp, #0x68]          ; 02101AB0 68408de5
	str      r4, [sp, #0x6c]          ; 02101AB4 6c408de5
	str      r4, [sp, #0x70]          ; 02101AB8 70408de5
	strh     r4, [sp, #0x78]          ; 02101ABC b847cde1
	strh     r4, [sp, #0x7a]          ; 02101AC0 ba47cde1
	str      sb, [sp, #0x84]          ; 02101AC4 84908de5
	str      r8, [sp, #0x88]          ; 02101AC8 88808de5
	str      r3, [sp, #0x8c]          ; 02101ACC 8c308de5
	str      r2, [sp, #0xa0]          ; 02101AD0 a0208de5
	str      r1, [sp, #0xa4]          ; 02101AD4 a4108de5
	str      r0, [sp, #0xa8]          ; 02101AD8 a8008de5
	mov      r4, #6                   ; 02101ADC 0640a0e3
.loc_02101AE0:
	ldm      r6!, {r0, r1, r2, r3}    ; 02101AE0 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 02101AE4 0f00a5e8
	subs     r4, r4, #1               ; 02101AE8 014054e2
	bne      .loc_02101AE0            ; 02101AEC fbffff1a
	ldm      r6, {r0, r1, r2}         ; 02101AF0 070096e8
	stm      r5, {r0, r1, r2}         ; 02101AF4 070085e8
	mov      r0, #1                   ; 02101AF8 0100a0e3
	ldm      r7, {r1, r2, r3}         ; 02101AFC 0e0097e8
	bl       Sub_020BAAD0             ; 02101B00 f2e3feeb
	bl       Sub_020BAA78             ; 02101B04 dbe3feeb
	bl       Sub_021024D0             ; 02101B08 700200eb
	add      sp, sp, #0xcc            ; 02101B0C ccd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02101B10 f08fbde8
	.word    0x02173614          ; 02101B14
	.word    0x0223BA00          ; 02101B18
	.word    0x00002009          ; 02101B1C
	.word    0x0223BA10          ; 02101B20
	.word    0x0223BA08          ; 02101B24
	.word    0x0223BA0C          ; 02101B28
	.word    0x0223BA14          ; 02101B2C
	.word    0x0223BA18          ; 02101B30
	.word    0x0223BA1C          ; 02101B34
	.word    0x0223BA28          ; 02101B38
	.word    0x0223BA04          ; 02101B3C
	.word    0x0223BA12          ; 02101B40
	.word    0x0223BA0A          ; 02101B44
	.word    0x0223BA0E          ; 02101B48
	.word    0x0223BA16          ; 02101B4C
	.word    0x0223BA20          ; 02101B50
	.word    0x0223BA24          ; 02101B54
	.word    0x0223BA2C          ; 02101B58


Sub_02101B5C::
; General logic (not yet identified)
; arm at 0x02101B5C, 0x78 bytes
; calls: Sub_02101E20, Sub_020BAAB4, TaskFindById, Sub_02079118, TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02101B5C 10402de9
	bl       Sub_02101E20             ; 02101B60 ae0000eb
	ldr      r4, [pc, #0x60]          ; 02101B64 60409fe5
	ldr      r0, [r4, #0x30]          ; 02101B68 300094e5
	tst      r0, #0x10000             ; 02101B6C 010810e3
	bne      .loc_02101B98            ; 02101B70 0800001a
	bl       #0x2266fa8               ; 02101B74 0b9505eb
	cmp      r0, #0                   ; 02101B78 000050e3
	beq      .loc_02101B98            ; 02101B7C 0500000a
	ldr      r1, [r4, #0x30]          ; 02101B80 301094e5
	tst      r1, #0x200               ; 02101B84 020c11e3
	moveq    r0, #0x7d0               ; 02101B88 7d0ea003
	streq    r0, [r4, #0x34]          ; 02101B8C 34008405
	orreq    r0, r1, #0x10000         ; 02101B90 01088103
	streq    r0, [r4, #0x30]          ; 02101B94 30008405
.loc_02101B98:
	bl       Sub_020BAAB4             ; 02101B98 c5e3feeb
	cmp      r0, #1                   ; 02101B9C 010050e3
	popne    {r4, pc}                 ; 02101BA0 1080bd18
	ldr      r0, [pc, #0x24]          ; 02101BA4 24009fe5
	ldr      r0, [r0]                 ; 02101BA8 000090e5
	cmp      r0, #0                   ; 02101BAC 000050e3
	beq      .loc_02101BC0            ; 02101BB0 0200000a
	bl       TaskFindById             ; 02101BB4 68ddfdeb
	bl       Sub_02079118             ; 02101BB8 56ddfdeb
	pop      {r4, pc}                 ; 02101BBC 1080bde8
.loc_02101BC0:
	bl       TaskGetCurrent           ; 02101BC0 5eddfdeb
	bl       Sub_02079118             ; 02101BC4 53ddfdeb
	pop      {r4, pc}                 ; 02101BC8 1080bde8
	.word    0x0223BA00          ; 02101BCC
	.word    0x0223B9FC          ; 02101BD0


Sub_02101BD4::
; General logic (not yet identified)
; arm at 0x02101BD4, 0xBC bytes
; calls: Sub_02101DD4, AllocCountDec, HeapFree, Sub_02104128
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02101BD4 38402de9
	bl       Sub_02101DD4             ; 02101BD8 7d0000eb
	ldr      r4, [pc, #0xa0]          ; 02101BDC a0409fe5
	ldr      r5, [r4, #0x60]          ; 02101BE0 605094e5
	cmp      r5, #0                   ; 02101BE4 000055e3
	beq      .loc_02101BF0            ; 02101BE8 0000000a
	bl       AllocCountDec            ; 02101BEC 4fe1fdeb
.loc_02101BF0:
	ldr      r0, [pc, #0x90]          ; 02101BF0 90009fe5
	mov      r1, r5                   ; 02101BF4 0510a0e1
	ldr      r0, [r0]                 ; 02101BF8 000090e5
	bl       HeapFree                 ; 02101BFC be9afceb
	ldr      r5, [r4, #0x64]          ; 02101C00 645094e5
	cmp      r5, #0                   ; 02101C04 000055e3
	beq      .loc_02101C10            ; 02101C08 0000000a
	bl       AllocCountDec            ; 02101C0C 47e1fdeb
.loc_02101C10:
	ldr      r0, [pc, #0x70]          ; 02101C10 70009fe5
	mov      r1, r5                   ; 02101C14 0510a0e1
	ldr      r0, [r0]                 ; 02101C18 000090e5
	bl       HeapFree                 ; 02101C1C b69afceb
	ldr      r5, [r4, #0x68]          ; 02101C20 685094e5
	cmp      r5, #0                   ; 02101C24 000055e3
	beq      .loc_02101C30            ; 02101C28 0000000a
	bl       AllocCountDec            ; 02101C2C 3fe1fdeb
.loc_02101C30:
	ldr      r0, [pc, #0x50]          ; 02101C30 50009fe5
	mov      r1, r5                   ; 02101C34 0510a0e1
	ldr      r0, [r0]                 ; 02101C38 000090e5
	bl       HeapFree                 ; 02101C3C ae9afceb
	ldr      r5, [r4, #0x6c]          ; 02101C40 6c5094e5
	cmp      r5, #0                   ; 02101C44 000055e3
	beq      .loc_02101C50            ; 02101C48 0000000a
	bl       AllocCountDec            ; 02101C4C 37e1fdeb
.loc_02101C50:
	ldr      r0, [pc, #0x30]          ; 02101C50 30009fe5
	mov      r1, r5                   ; 02101C54 0510a0e1
	ldr      r0, [r0]                 ; 02101C58 000090e5
	bl       HeapFree                 ; 02101C5C a69afceb
	mov      r5, #0                   ; 02101C60 0050a0e3
	str      r5, [r4, #0x60]          ; 02101C64 605084e5
	str      r5, [r4, #0x64]          ; 02101C68 645084e5
	str      r5, [r4, #0x68]          ; 02101C6C 685084e5
	str      r5, [r4, #0x6c]          ; 02101C70 6c5084e5
	bl       Sub_02104128             ; 02101C74 2b0900eb
	ldr      r0, [pc, #0xc]           ; 02101C78 0c009fe5
	str      r5, [r0]                 ; 02101C7C 005080e5
	pop      {r3, r4, r5, pc}         ; 02101C80 3880bde8
	.word    0x0223BA00          ; 02101C84
	.word    0x02173614          ; 02101C88
	.word    0x0223B9FC          ; 02101C8C


Sub_02101C90::
; Contains a loop
; arm at 0x02101C90, 0x12C bytes
; calls: MiCpuCopy8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02101C90 38402de9
	mov      r5, r0                   ; 02101C94 0050a0e1
	cmp      r1, #0xfa0               ; 02101C98 fa0e51e3
	ldr      r4, [pc, #0x10c]         ; 02101C9C 0c419fe5
	bne      .loc_02101CC4            ; 02101CA0 0700001a
	ldr      r1, [r4, #0x30]          ; 02101CA4 301094e5
	mov      r0, r2                   ; 02101CA8 0200a0e1
	orr      r1, r1, #0x20000         ; 02101CAC 021881e3
	str      r1, [r4, #0x30]          ; 02101CB0 301084e5
	ldr      r1, [r4, #0x64]          ; 02101CB4 641094e5
.loc_02101CB8:
	mov      r2, #0x140               ; 02101CB8 052da0e3
.loc_02101CBC:
	bl       MiCpuCopy8               ; 02101CBC 0f19fceb
	b        .loc_02101DA8            ; 02101CC0 380000ea
.loc_02101CC4:
	ldr      r3, [pc, #0xe8]          ; 02101CC4 e8309fe5
	cmp      r1, r3                   ; 02101CC8 030051e1
	bne      .loc_02101CE8            ; 02101CCC 0500001a
	ldr      r1, [r4, #0x30]          ; 02101CD0 301094e5
	mov      r0, r2                   ; 02101CD4 0200a0e1
	orr      r1, r1, #0x40000         ; 02101CD8 011781e3
	str      r1, [r4, #0x30]          ; 02101CDC 301084e5
	ldr      r1, [r4, #0x6c]          ; 02101CE0 6c1094e5
	b        .loc_02101CB8            ; 02101CE4 f3ffffea
.loc_02101CE8:
	add      r0, r3, #0x64            ; 02101CE8 640083e2
	cmp      r1, r0                   ; 02101CEC 000051e1
	bne      .loc_02101D10            ; 02101CF0 0600001a
	ldr      r1, [r4, #0x30]          ; 02101CF4 301094e5
	mov      r0, r2                   ; 02101CF8 0200a0e1
	orr      r1, r1, #0x80000         ; 02101CFC 021781e3
	str      r1, [r4, #0x30]          ; 02101D00 301084e5
	ldr      r1, [r4, #0x58]          ; 02101D04 581094e5
	mov      r2, #0x78                ; 02101D08 7820a0e3
	b        .loc_02101CBC            ; 02101D0C eaffffea
.loc_02101D10:
	add      r0, r3, #0xc8            ; 02101D10 c80083e2
	cmp      r1, r0                   ; 02101D14 000051e1
	bne      .loc_02101D38            ; 02101D18 0600001a
	ldr      r3, [r4, #0x30]          ; 02101D1C 303094e5
	mov      r0, r2                   ; 02101D20 0200a0e1
	orr      r3, r3, #0x100000        ; 02101D24 013683e3
	ldr      r1, [pc, #0x88]          ; 02101D28 88109fe5
	mov      r2, #4                   ; 02101D2C 0420a0e3
	str      r3, [r4, #0x30]          ; 02101D30 303084e5
	b        .loc_02101CBC            ; 02101D34 e0ffffea
.loc_02101D38:
	add      r0, r3, #0x12c           ; 02101D38 4b0f83e2
	cmp      r1, r0                   ; 02101D3C 000051e1
	bne      .loc_02101D64            ; 02101D40 0700001a
	ldr      r0, [r4, #0x30]          ; 02101D44 300094e5
	orr      r1, r0, #0x200000        ; 02101D48 021680e3
	tst      r1, #0x40                ; 02101D4C 400011e3
	str      r1, [r4, #0x30]          ; 02101D50 301084e5
	moveq    r0, #0x320               ; 02101D54 320ea003
	streq    r0, [r4, #0x34]          ; 02101D58 34008405
	orreq    r0, r1, #0x40            ; 02101D5C 40008103
	b        .loc_02101DA4            ; 02101D60 0f0000ea
.loc_02101D64:
	add      r0, r3, #0x190           ; 02101D64 190e83e2
	cmp      r1, r0                   ; 02101D68 000051e1
	ldreq    r0, [r4, #0x30]          ; 02101D6C 30009405
	orreq    r0, r0, #0x400000        ; 02101D70 01058003
	streq    r0, [r4, #0x30]          ; 02101D74 30008405
	beq      .loc_02101DA8            ; 02101D78 0a00000a
	add      r0, r3, #0x1f4           ; 02101D7C 7d0f83e2
	cmp      r1, r0                   ; 02101D80 000051e1
	ldreq    r0, [r4, #0x30]          ; 02101D84 30009405
	orreq    r0, r0, #0x800000        ; 02101D88 02058003
	streq    r0, [r4, #0x30]          ; 02101D8C 30008405
	beq      .loc_02101DA8            ; 02101D90 0400000a
	add      r0, r3, #0x258           ; 02101D94 960f83e2
	cmp      r1, r0                   ; 02101D98 000051e1
	ldreq    r0, [r4, #0x30]          ; 02101D9C 30009405
	orreq    r0, r0, #0x1000000       ; 02101DA0 01048003
.loc_02101DA4:
	streq    r0, [r4, #0x30]          ; 02101DA4 30008405
.loc_02101DA8:
	str      r5, [r4, #0x40]          ; 02101DA8 405084e5
	pop      {r3, r4, r5, pc}         ; 02101DAC 3880bde8
	.word    0x0223BA00          ; 02101DB0
	.word    0x00001004          ; 02101DB4
	.word    0x0223BA74          ; 02101DB8


Sub_02101DBC::
; Leaf function (calls nothing)
; arm at 0x02101DBC, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, r0                   ; 02101DBC 0010a0e1
	; func pointer
	ldr      r0, [pc, #4]             ; 02101DC0 04009fe5
	ldr      ip, [pc, #4]             ; 02101DC4 04c09fe5
	bx       ip                       ; 02101DC8 1cff2fe1
	; func pointer -> Sub_02101C90
	.word    0x02101C90          ; 02101DCC
	.word    0x02266F80          ; 02101DD0


Sub_02101DD4::
; Leaf function (calls nothing)
; arm at 0x02101DD4, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #0                   ; 02101DD4 0000a0e3
	ldr      ip, [pc, #4]             ; 02101DD8 04c09fe5
	mov      r1, r0                   ; 02101DDC 0010a0e1
	bx       ip                       ; 02101DE0 1cff2fe1
	.word    0x02266F80          ; 02101DE4


Sub_02101DE8::
; Leaf function (calls nothing)
; arm at 0x02101DE8, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02101DE8 38402de9
	ldr      r4, [pc, #0x28]          ; 02101DEC 28409fe5
	mvn      r5, #0                   ; 02101DF0 0050e0e3
	ldr      r0, [r4, #0x40]          ; 02101DF4 400094e5
	cmp      r0, r5                   ; 02101DF8 050050e1
	popeq    {r3, r4, r5, pc}         ; 02101DFC 3880bd08
	bl       #0x2266f0c               ; 02101E00 419405eb
	cmp      r0, #0                   ; 02101E04 000050e3
	popne    {r3, r4, r5, pc}         ; 02101E08 3880bd18
	ldr      r0, [r4, #0x40]          ; 02101E0C 400094e5
	bl       #0x2266f44               ; 02101E10 4b9405eb
	str      r5, [r4, #0x40]          ; 02101E14 405084e5
	pop      {r3, r4, r5, pc}         ; 02101E18 3880bde8
	.word    0x0223BA00          ; 02101E1C


Sub_02101E20::
; Contains a loop
; arm at 0x02101E20, 0x634 bytes
; calls: Sub_02101DE8, Sub_02102454, Sub_021024F0, Sub_02103F4C, Sub_02102544, Sub_02102774, Sub_0210416C, SaveDigimonGet ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02101E20 f0472de9
	sub      sp, sp, #0x10            ; 02101E24 10d04de2
	mov      r7, #0x7d0               ; 02101E28 7d7ea0e3
	mov      r8, #1                   ; 02101E2C 0180a0e3
	ldr      sb, [pc, #0x628]         ; 02101E30 28969fe5
	ldr      r5, [pc, #0x628]         ; 02101E34 28569fe5
	mov      sl, #0                   ; 02101E38 00a0a0e3
	bl       Sub_02101DE8             ; 02101E3C e9ffffeb
	ldr      r4, [pc, #0x620]         ; 02101E40 20469fe5
	ldr      r6, [pc, #0x620]         ; 02101E44 20669fe5
	ldr      r0, [r4, #0x34]          ; 02101E48 340094e5
	cmp      r0, r6                   ; 02101E4C 060050e1
	bgt      .loc_02101EEC            ; 02101E50 250000ca
	bge      .loc_0210228C            ; 02101E54 0c0100aa
	cmp      r0, #0x1e                ; 02101E58 1e0050e3
	bgt      .loc_02101E98            ; 02101E5C 0d0000ca
	bge      .loc_021020A8            ; 02101E60 900000aa
	cmp      r0, #0xa                 ; 02101E64 0a0050e3
	bgt      .loc_02101E7C            ; 02101E68 030000ca
	bge      .loc_02101F98            ; 02101E6C 490000aa
	cmp      r0, #0                   ; 02101E70 000050e3
	beq      .loc_02101F80            ; 02101E74 4100000a
	b        Sub_02102454             ; 02101E78 750100ea
.loc_02101E7C:
	cmp      r0, #0xf                 ; 02101E7C 0f0050e3
	bgt      .loc_02101E8C            ; 02101E80 010000ca
	beq      .loc_02101FD8            ; 02101E84 5300000a
	b        Sub_02102454             ; 02101E88 710100ea
.loc_02101E8C:
	cmp      r0, #0x14                ; 02101E8C 140050e3
	beq      .loc_02102010            ; 02101E90 5e00000a
	b        Sub_02102454             ; 02101E94 6e0100ea
.loc_02101E98:
	cmp      r0, #0x258               ; 02101E98 960f50e3
	bgt      .loc_02101ECC            ; 02101E9C 0a0000ca
	bge      .loc_02102190            ; 02101EA0 ba0000aa
	cmp      r0, #0x28                ; 02101EA4 280050e3
	bgt      Sub_02102454             ; 02101EA8 690100ca
	cmp      r0, #0x23                ; 02101EAC 230050e3
	blt      Sub_02102454             ; 02101EB0 670100ba
	beq      .loc_021020F8            ; 02101EB4 8f00000a
	cmp      r0, #0x26                ; 02101EB8 260050e3
	beq      .loc_02102128            ; 02101EBC 9900000a
	cmp      r0, #0x28                ; 02101EC0 280050e3
	beq      .loc_02102158            ; 02101EC4 a300000a
	b        Sub_02102454             ; 02101EC8 610100ea
.loc_02101ECC:
	cmp      r0, #0x26c               ; 02101ECC 9b0f50e3
	bgt      .loc_02101EDC            ; 02101ED0 010000ca
	beq      .loc_021021D8            ; 02101ED4 bf00000a
	b        Sub_02102454             ; 02101ED8 5d0100ea
.loc_02101EDC:
	sub      r1, r6, #0x14            ; 02101EDC 141046e2
	cmp      r0, r1                   ; 02101EE0 010050e1
	beq      .loc_0210225C            ; 02101EE4 dc00000a
	b        Sub_02102454             ; 02101EE8 590100ea
.loc_02101EEC:
	add      r1, r6, #0xa0            ; 02101EEC a01086e2
	cmp      r0, r1                   ; 02101EF0 010050e1
	bgt      .loc_02101F40            ; 02101EF4 110000ca
	bge      .loc_02102364            ; 02101EF8 190100aa
	add      r1, r6, #0x14            ; 02101EFC 141086e2
	cmp      r0, r1                   ; 02101F00 010050e1
	bgt      .loc_02101F18            ; 02101F04 030000ca
	bge      .loc_0210232C            ; 02101F08 070100aa
	cmp      r0, #0x294               ; 02101F0C a50f50e3
	beq      .loc_021022D4            ; 02101F10 ef00000a
	b        Sub_02102454             ; 02101F14 4e0100ea
.loc_02101F18:
	cmp      r0, #0x2a8               ; 02101F18 aa0f50e3
	bgt      .loc_02101F28            ; 02101F1C 010000ca
	beq      .loc_02102334            ; 02101F20 0301000a
	b        Sub_02102454             ; 02101F24 4a0100ea
.loc_02101F28:
	cmp      r0, #0x320               ; 02101F28 320e50e3
	addeq    r0, r6, #0xa0            ; 02101F2C a0008602
	streq    r0, [r4, #0x34]          ; 02101F30 34008405
	strheq   sl, [r4, #0x38]          ; 02101F34 b8a3c401
	streq    sl, [r4, #0x3c]          ; 02101F38 3ca08405
	b        Sub_02102454             ; 02101F3C 440100ea
.loc_02101F40:
	cmp      r0, #0x7d0               ; 02101F40 7d0e50e3
	bgt      .loc_02101F6C            ; 02101F44 080000ca
	bge      .loc_02102428            ; 02101F48 360100aa
	cmp      r0, #0x334               ; 02101F4C cd0f50e3
	bgt      .loc_02101F5C            ; 02101F50 010000ca
	beq      .loc_021023D0            ; 02101F54 1d01000a
	b        Sub_02102454             ; 02101F58 3d0100ea
.loc_02101F5C:
	add      r1, r6, #0xb4            ; 02101F5C b41086e2
	cmp      r0, r1                   ; 02101F60 010050e1
	beq      .loc_021023F4            ; 02101F64 2201000a
	b        Sub_02102454             ; 02101F68 390100ea
.loc_02101F6C:
	ldr      r1, [pc, #0x4fc]         ; 02101F6C fc149fe5
	cmp      r0, r1                   ; 02101F70 010050e1
	bgt      Sub_02102454             ; 02101F74 360100ca
	beq      .loc_02102448            ; 02101F78 3201000a
	b        Sub_02102454             ; 02101F7C 340100ea
.loc_02101F80:
	mov      r0, #0xa                 ; 02101F80 0a00a0e3
	str      r0, [r4, #0x34]          ; 02101F84 340084e5
	strh     sl, [r4, #0x38]          ; 02101F88 b8a3c4e1
	str      sl, [r4, #0x3c]          ; 02101F8C 3ca084e5
	bl       Sub_021024F0             ; 02101F90 560100eb
	b        Sub_02102454             ; 02101F94 2e0100ea
.loc_02101F98:
	str      sb, [sp]                 ; 02101F98 00908de5
	ldr      r1, [r4, #0x60]          ; 02101F9C 601094e5
	ldr      r3, [pc, #0x4cc]         ; 02101FA0 cc349fe5
	mov      r0, #0xfa0               ; 02101FA4 fa0ea0e3
	mov      r2, #0x140               ; 02101FA8 052da0e3
	bl       Sub_02103F4C             ; 02101FAC e60700eb
	ldrsh    r0, [r4, #0x38]          ; 02101FB0 f803d4e1
	cmp      r0, r5                   ; 02101FB4 050050e1
	bne      Sub_02102454             ; 02101FB8 2501001a
	ldr      r0, [r4, #0x30]          ; 02101FBC 300094e5
	tst      r0, #0x20000             ; 02101FC0 020810e3
	movne    r0, #0xf                 ; 02101FC4 0f00a013
	strne    r0, [r4, #0x34]          ; 02101FC8 34008415
	strhne   sl, [r4, #0x38]          ; 02101FCC b8a3c411
	strne    sl, [r4, #0x3c]          ; 02101FD0 3ca08415
	b        Sub_02102454             ; 02101FD4 1e0100ea
.loc_02101FD8:
	str      sb, [sp]                 ; 02101FD8 00908de5
	ldr      r1, [r4, #0x68]          ; 02101FDC 681094e5
	ldr      r0, [pc, #0x490]         ; 02101FE0 90049fe5
	ldr      r3, [pc, #0x488]         ; 02101FE4 88349fe5
	mov      r2, #0x140               ; 02101FE8 052da0e3
	bl       Sub_02103F4C             ; 02101FEC d60700eb
	ldrsh    r0, [r4, #0x38]          ; 02101FF0 f803d4e1
	cmp      r0, r5                   ; 02101FF4 050050e1
	bne      Sub_02102454             ; 02101FF8 1501001a
	ldr      r0, [r4, #0x30]          ; 02101FFC 300094e5
	tst      r0, #0x40000             ; 02102000 010710e3
	movne    r0, #0x14                ; 02102004 1400a013
	strne    r0, [r4, #0x34]          ; 02102008 34008415
	b        Sub_02102454             ; 0210200C 100100ea
.loc_02102010:
	ldr      r1, [pc, #0x464]         ; 02102010 64149fe5
	mov      r0, sl                   ; 02102014 0a00a0e1
	bl       Sub_02102544             ; 02102018 490100eb
	str      r0, [r4, #0x44]          ; 0210201C 440084e5
	str      r1, [r4, #0x48]          ; 02102020 481084e5
	ldr      r1, [pc, #0x454]         ; 02102024 54149fe5
	mov      r0, r8                   ; 02102028 0800a0e1
	bl       Sub_02102544             ; 0210202C 440100eb
	str      r0, [r4, #0x4c]          ; 02102030 4c0084e5
	str      r1, [r4, #0x50]          ; 02102034 501084e5
	ldr      r2, [r4, #0x48]          ; 02102038 482094e5
	ldr      r6, [r4, #0x44]          ; 0210203C 446094e5
	cmp      r2, sl                   ; 02102040 0a0052e1
	cmpeq    r6, sl                   ; 02102044 0a005601
	beq      .loc_02102058            ; 02102048 0200000a
	cmp      r1, sl                   ; 0210204C 0a0051e1
	cmpeq    r0, sl                   ; 02102050 0a005001
	bne      .loc_02102088            ; 02102054 0b00001a
.loc_02102058:
	ldr      r1, [pc, #0x408]         ; 02102058 08149fe5
	mov      r2, #0x23                ; 0210205C 2320a0e3
	str      r2, [r1, #0x34]          ; 02102060 342081e5
	mov      r2, #0xb4                ; 02102064 b420a0e3
	mov      r0, r8                   ; 02102068 0800a0e1
	strh     r2, [r1, #0x7c]          ; 0210206C bc27c1e1
	bl       Sub_02102774             ; 02102070 bf0100eb
	mov      r0, r8                   ; 02102074 0800a0e1
	mov      r1, #0                   ; 02102078 0010a0e3
	mov      r2, #5                   ; 0210207C 0520a0e3
.loc_02102080:
	bl       Sub_0210416C             ; 02102080 390800eb
	b        Sub_02102454             ; 02102084 f20000ea
.loc_02102088:
	mov      r0, #0x1e                ; 02102088 1e00a0e3
	str      r0, [r4, #0x34]          ; 0210208C 340084e5
	strh     sl, [r4, #0x38]          ; 02102090 b8a3c4e1
	str      sl, [r4, #0x3c]          ; 02102094 3ca084e5
	ldr      r0, [r4, #0x30]          ; 02102098 300094e5
	orr      r0, r0, #0x80            ; 0210209C 800080e3
.loc_021020A0:
	str      r0, [r4, #0x30]          ; 021020A0 300084e5
	b        Sub_02102454             ; 021020A4 ea0000ea
.loc_021020A8:
	ldrsh    r0, [r4, #0x56]          ; 021020A8 f605d4e1
	bl       SaveDigimonGet           ; 021020AC 6caffeeb
	mov      r1, r0                   ; 021020B0 0010a0e1
	ldr      r0, [pc, #0x3c8]         ; 021020B4 c8039fe5
	ldr      r3, [pc, #0x3b4]         ; 021020B8 b4339fe5
	str      sb, [sp]                 ; 021020BC 00908de5
	mov      r2, #0x78                ; 021020C0 7820a0e3
	bl       Sub_02103F4C             ; 021020C4 a00700eb
	ldrsh    r0, [r4, #0x38]          ; 021020C8 f803d4e1
	cmp      r0, r5                   ; 021020CC 050050e1
	bne      Sub_02102454             ; 021020D0 df00001a
	ldr      r0, [r4, #0x30]          ; 021020D4 300094e5
	tst      r0, #0x80000             ; 021020D8 020710e3
	beq      Sub_02102454             ; 021020DC dc00000a
	mov      r0, #0x28                ; 021020E0 2800a0e3
	str      r0, [r4, #0x34]          ; 021020E4 340084e5
	bl       Sub_02102680             ; 021020E8 640100eb
	ldr      r0, [r4, #0x30]          ; 021020EC 300094e5
	orr      r0, r0, #0x20            ; 021020F0 200080e3
	b        .loc_021020A0            ; 021020F4 e9ffffea
.loc_021020F8:
	ldrsh    r0, [r4, #0x7c]          ; 021020F8 fc07d4e1
	sub      r0, r0, #1               ; 021020FC 010040e2
	strh     r0, [r4, #0x7c]          ; 02102100 bc07c4e1
	ldrsh    r0, [r4, #0x7c]          ; 02102104 fc07d4e1
	cmp      r0, #0                   ; 02102108 000050e3
	bgt      Sub_02102454             ; 0210210C d00000ca
	bl       Thunk_021041E8           ; 02102110 340800eb
	mov      r0, #0x26                ; 02102114 2600a0e3
.loc_02102118:
	str      r0, [r4, #0x34]          ; 02102118 340084e5
	strh     sl, [r4, #0x38]          ; 0210211C b8a3c4e1
	str      sl, [r4, #0x3c]          ; 02102120 3ca084e5
	b        Sub_02102454             ; 02102124 ca0000ea
.loc_02102128:
	mov      r1, sl                   ; 02102128 0a10a0e1
	ldr      r0, [pc, #0x354]         ; 0210212C 54039fe5
	ldr      r3, [pc, #0x33c]         ; 02102130 3c339fe5
	mov      r2, r1                   ; 02102134 0120a0e1
	str      sb, [sp]                 ; 02102138 00908de5
	bl       Sub_02103F4C             ; 0210213C 820700eb
	ldrsh    r0, [r4, #0x38]          ; 02102140 f803d4e1
	cmp      r0, r5                   ; 02102144 050050e1
	bne      Sub_02102454             ; 02102148 c100001a
	ldr      r0, [r4, #0x30]          ; 0210214C 300094e5
	tst      r0, #0x1000000           ; 02102150 010410e3
	b        .loc_02102420            ; 02102154 b10000ea
.loc_02102158:
	bl       Sub_021026C8             ; 02102158 5a0100eb
	sub      r1, r0, #1               ; 0210215C 011040e2
	lsl      r1, r1, #0x10            ; 02102160 0118a0e1
	asr      r1, r1, #0x10            ; 02102164 4118a0e1
	lsl      r1, r1, #0x10            ; 02102168 0118a0e1
	lsr      r1, r1, #0x10            ; 0210216C 2118a0e1
	cmp      r1, #1                   ; 02102170 010051e3
	bhi      Sub_02102454             ; 02102174 b600008a
	mov      r1, #0x258               ; 02102178 961fa0e3
	str      r1, [r4, #0x34]          ; 0210217C 341084e5
	strh     sl, [r4, #0x38]          ; 02102180 b8a3c4e1
	str      sl, [r4, #0x3c]          ; 02102184 3ca084e5
	str      r0, [r4, #0x70]          ; 02102188 700084e5
	b        Sub_02102454             ; 0210218C b00000ea
.loc_02102190:
	ldr      r0, [pc, #0x2f4]         ; 02102190 f4029fe5
	ldr      r1, [pc, #0x2f4]         ; 02102194 f4129fe5
	ldr      r3, [pc, #0x2d4]         ; 02102198 d4329fe5
	str      sb, [sp]                 ; 0210219C 00908de5
	mov      r2, #4                   ; 021021A0 0420a0e3
	bl       Sub_02103F4C             ; 021021A4 680700eb
	ldrsh    r0, [r4, #0x38]          ; 021021A8 f803d4e1
	cmp      r0, r5                   ; 021021AC 050050e1
	bne      Sub_02102454             ; 021021B0 a700001a
	mov      r0, r8                   ; 021021B4 0800a0e1
	mov      r3, #0x26c               ; 021021B8 9b3fa0e3
	mov      r2, r0                   ; 021021BC 0020a0e1
	mov      r1, sl                   ; 021021C0 0a10a0e1
	str      r3, [r4, #0x34]          ; 021021C4 343084e5
	bl       Sub_0210416C             ; 021021C8 e70700eb
	mov      r0, #0xb4                ; 021021CC b400a0e3
	strh     r0, [r4, #0x7c]          ; 021021D0 bc07c4e1
	b        Sub_02102454             ; 021021D4 9e0000ea
.loc_021021D8:
	ldr      r0, [r4, #0x30]          ; 021021D8 300094e5
	tst      r0, #0x100000            ; 021021DC 010610e3
	beq      Sub_02102454             ; 021021E0 9b00000a
	bl       Thunk_021041E8           ; 021021E4 ff0700eb
	ldr      r0, [r4, #0x70]          ; 021021E8 700094e5
	cmp      r0, #1                   ; 021021EC 010050e3
	ldreq    r0, [r4, #0x74]          ; 021021F0 74009405
	cmpeq    r0, #1                   ; 021021F4 01005003
	bne      .loc_0210223C            ; 021021F8 0f00001a
	bl       Sub_021026F0             ; 021021FC 3b0100eb
	mov      r0, sl                   ; 02102200 0a00a0e1
	bl       Sub_02102774             ; 02102204 5a0100eb
	mov      r5, #6                   ; 02102208 0650a0e3
	mov      r0, r8                   ; 0210220C 0800a0e1
	mov      r1, sl                   ; 02102210 0a10a0e1
	mov      r2, r5                   ; 02102214 0520a0e1
	bl       Sub_0210416C             ; 02102218 d30700eb
	ldr      r1, [r4, #0x80]          ; 0210221C 801094e5
	add      r0, r5, #0x270           ; 02102220 270e85e2
	str      r8, [r1]                 ; 02102224 008081e5
	ldr      r1, [r4, #0x30]          ; 02102228 301094e5
	orr      r1, r1, #0x100           ; 0210222C 011c81e3
	str      r1, [r4, #0x30]          ; 02102230 301084e5
.loc_02102234:
	str      r0, [r4, #0x34]          ; 02102234 340084e5
	b        Sub_02102454             ; 02102238 850000ea
.loc_0210223C:
	mov      r0, #1                   ; 0210223C 0100a0e3
	mov      r1, #0                   ; 02102240 0010a0e3
	mov      r2, #9                   ; 02102244 0920a0e3
	bl       Sub_0210416C             ; 02102248 c70700eb
	ldr      r1, [pc, #0x240]         ; 0210224C 40129fe5
	ldr      r0, [pc, #0x210]         ; 02102250 10029fe5
	str      r1, [r0, #0x34]          ; 02102254 341080e5
	b        Sub_02102454             ; 02102258 7d0000ea
.loc_0210225C:
	ldrsh    r0, [r4, #0x7c]          ; 0210225C fc07d4e1
	sub      r0, r0, #1               ; 02102260 010040e2
	strh     r0, [r4, #0x7c]          ; 02102264 bc07c4e1
	ldrsh    r0, [r4, #0x7c]          ; 02102268 fc07d4e1
	cmp      r0, #0                   ; 0210226C 000050e3
	bgt      Sub_02102454             ; 02102270 770000ca
	bl       Thunk_021041E8           ; 02102274 db0700eb
	ldr      r0, [r4, #0x30]          ; 02102278 300094e5
	tst      r0, #0x100               ; 0210227C 010c10e3
	strne    r6, [r4, #0x34]          ; 02102280 34608415
	streq    r7, [r4, #0x34]          ; 02102284 34708405
	b        Sub_02102454             ; 02102288 710000ea
.loc_0210228C:
	mov      r0, #0x294               ; 0210228C a50fa0e3
	str      r0, [r4, #0x34]          ; 02102290 340084e5
	ldr      r1, [r4, #0x30]          ; 02102294 301094e5
	ldr      r0, [pc, #0x1f8]         ; 02102298 f8019fe5
	mov      r5, #0xa                 ; 0210229C 0a50a0e3
	orr      r6, r1, #0x200           ; 021022A0 026c81e3
	mov      r3, #0x20                ; 021022A4 2030a0e3
	add      r1, sp, #4               ; 021022A8 04108de2
	mov      r2, #4                   ; 021022AC 0420a0e3
	str      r6, [r4, #0x30]          ; 021022B0 306084e5
	str      sl, [sp, #4]             ; 021022B4 04a08de5
	str      sl, [sp, #8]             ; 021022B8 08a08de5
	strb     r5, [sp, #0xc]           ; 021022BC 0c50cde5
	strb     r5, [sp, #0xd]           ; 021022C0 0d50cde5
	strb     sl, [sp, #0xe]           ; 021022C4 0ea0cde5
	strb     r3, [sp, #0xf]           ; 021022C8 0f30cde5
	bl       Sub_02110CD0             ; 021022CC 7f3a00eb
	b        Sub_02102454             ; 021022D0 5f0000ea
.loc_021022D4:
	ldr      r0, [r4, #0x78]          ; 021022D4 780094e5
	cmp      r0, #0                   ; 021022D8 000050e3
	beq      Sub_02102454             ; 021022DC 5c00000a
	cmp      r0, #2                   ; 021022E0 020050e3
	bne      .loc_02102300            ; 021022E4 0500001a
	mov      r0, #0x69                ; 021022E8 6900a0e3
	bl       EventFlagSet             ; 021022EC 5aabfeeb
	str      r7, [r4, #0x34]          ; 021022F0 347084e5
	ldr      r0, [r4, #0x30]          ; 021022F4 300094e5
	bic      r0, r0, #0x200           ; 021022F8 020cc0e3
	b        .loc_021020A0            ; 021022FC 67ffffea
.loc_02102300:
	mov      r0, r1                   ; 02102300 0100a0e1
	str      r0, [r4, #0x34]          ; 02102304 340084e5
	ldr      r0, [r4, #0x30]          ; 02102308 300094e5
	bic      r0, r0, #0x200           ; 0210230C 020cc0e3
	str      r0, [r4, #0x30]          ; 02102310 300084e5
	tst      r0, #0x400000            ; 02102314 010510e3
	bne      Sub_02102454             ; 02102318 4d00001a
	mov      r1, sl                   ; 0210231C 0a10a0e1
	mov      r2, r1                   ; 02102320 0120a0e1
	mov      r0, r8                   ; 02102324 0800a0e1
	b        .loc_02102080            ; 02102328 54ffffea
.loc_0210232C:
	mov      r0, #0x2a8               ; 0210232C aa0fa0e3
	b        .loc_02102118            ; 02102330 78ffffea
.loc_02102334:
	mov      r1, sl                   ; 02102334 0a10a0e1
	ldr      r0, [pc, #0x15c]         ; 02102338 5c019fe5
	ldr      r3, [pc, #0x130]         ; 0210233C 30319fe5
	mov      r2, r1                   ; 02102340 0120a0e1
	str      sb, [sp]                 ; 02102344 00908de5
	bl       Sub_02103F4C             ; 02102348 ff0600eb
	ldrsh    r0, [r4, #0x38]          ; 0210234C f803d4e1
	cmp      r0, r5                   ; 02102350 050050e1
	bne      Sub_02102454             ; 02102354 3e00001a
	ldr      r0, [r4, #0x30]          ; 02102358 300094e5
	tst      r0, #0x400000            ; 0210235C 010510e3
	b        .loc_02102420            ; 02102360 2e0000ea
.loc_02102364:
	ldr      r5, [pc, #0x134]         ; 02102364 34519fe5
	ldr      r3, [pc, #0x104]         ; 02102368 04319fe5
	mov      r0, r5                   ; 0210236C 0500a0e1
	mov      r1, sl                   ; 02102370 0a10a0e1
	mov      r2, sl                   ; 02102374 0a20a0e1
	str      sb, [sp]                 ; 02102378 00908de5
	bl       Sub_02103F4C             ; 0210237C f20600eb
	ldrsh    r1, [r4, #0x38]          ; 02102380 f813d4e1
	rsb      r0, r5, #0x3840          ; 02102384 e10d65e2
	cmp      r1, r0                   ; 02102388 000051e1
	bne      Sub_02102454             ; 0210238C 3000001a
	bl       Sub_0209AB68             ; 02102390 f461feeb
	cmp      r0, #1                   ; 02102394 010050e3
	beq      .loc_021023A4            ; 02102398 0100000a
	bl       Thunk_0209AB34           ; 0210239C e461feeb
	b        Sub_02102454             ; 021023A0 2b0000ea
.loc_021023A4:
	ldr      r0, [r4, #0x30]          ; 021023A4 300094e5
	tst      r0, #0x200000            ; 021023A8 020610e3
	beq      Sub_02102454             ; 021023AC 2800000a
	mov      r1, sl                   ; 021023B0 0a10a0e1
	mov      r0, r8                   ; 021023B4 0800a0e1
	mov      r2, #0xc                 ; 021023B8 0c20a0e3
	bl       Sub_0210416C             ; 021023BC 6a0700eb
	mov      r0, #0xb4                ; 021023C0 b400a0e3
	strh     r0, [r4, #0x7c]          ; 021023C4 bc07c4e1
	mov      r0, #0x334               ; 021023C8 cd0fa0e3
	b        .loc_02102234            ; 021023CC 98ffffea
.loc_021023D0:
	ldrsh    r0, [r4, #0x7c]          ; 021023D0 fc07d4e1
	sub      r0, r0, #1               ; 021023D4 010040e2
	strh     r0, [r4, #0x7c]          ; 021023D8 bc07c4e1
	ldrsh    r0, [r4, #0x7c]          ; 021023DC fc07d4e1
	cmp      r0, #0                   ; 021023E0 000050e3
	bgt      Sub_02102454             ; 021023E4 1a0000ca
	bl       Thunk_021041E8           ; 021023E8 7e0700eb
	add      r0, r6, #0xb4            ; 021023EC b40086e2
	b        .loc_02102118            ; 021023F0 48ffffea
.loc_021023F4:
	mov      r1, sl                   ; 021023F4 0a10a0e1
	ldr      r0, [pc, #0xa4]          ; 021023F8 a4009fe5
	ldr      r3, [pc, #0x70]          ; 021023FC 70309fe5
	mov      r2, r1                   ; 02102400 0120a0e1
	str      sb, [sp]                 ; 02102404 00908de5
	bl       Sub_02103F4C             ; 02102408 cf0600eb
	ldrsh    r0, [r4, #0x38]          ; 0210240C f803d4e1
	cmp      r0, r5                   ; 02102410 050050e1
	bne      Sub_02102454             ; 02102414 0e00001a
	ldr      r0, [r4, #0x30]          ; 02102418 300094e5
	tst      r0, #0x800000            ; 0210241C 020510e3
.loc_02102420:
	strne    r7, [r4, #0x34]          ; 02102420 34708415
	b        Sub_02102454             ; 02102424 0a0000ea
.loc_02102428:
	bl       Thunk_021041E8           ; 02102428 6e0700eb
	bl       Sub_0209AB68             ; 0210242C cd61feeb
	cmp      r0, #1                   ; 02102430 010050e3
	ldreq    r0, [pc, #0x34]          ; 02102434 34009f05
	streq    r0, [r4, #0x34]          ; 02102438 34008405
	beq      Sub_02102454             ; 0210243C 0400000a
	bl       Thunk_0209AB34           ; 02102440 bb61feeb
	b        Sub_02102454             ; 02102444 020000ea
.loc_02102448:
	str      r5, [r4, #0x34]          ; 02102448 345084e5
	bl       Sub_021024A8             ; 0210244C 150000eb
	bl       Thunk_021024E4           ; 02102450 230000eb


Sub_02102454::
; General logic (not yet identified)
; arm at 0x02102454, 0x54 bytes
; calls: Sub_02102748
; called from 1 known site(s)
	.arm
	bl       Sub_02102748             ; 02102454 bb0000eb
	add      sp, sp, #0x10            ; 02102458 10d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0210245C f087bde8
	.word    0x0223BA3C          ; 02102460
	.word    0x00002710          ; 02102464
	.word    0x0223BA00          ; 02102468
	.word    0x0000028A          ; 0210246C
	.word    0x000007D5          ; 02102470
	.word    0x0223BA38          ; 02102474
	.word    0x00001004          ; 02102478
	.word    0x0223BA54          ; 0210247C
	.word    0x0223BA56          ; 02102480
	.word    0x00001068          ; 02102484
	.word    0x0000125C          ; 02102488
	.word    0x000010CC          ; 0210248C
	.word    0x0223BA70          ; 02102490
	.word    0x00000276          ; 02102494
	.word    0x0223BA78          ; 02102498
	.word    0x00001194          ; 0210249C
	.word    0x00001130          ; 021024A0
	.word    0x000011F8          ; 021024A4


Sub_021024A8::
; General logic (not yet identified)
; arm at 0x021024A8, 0x28 bytes
; calls: Sub_020BBAA8, Sub_020C8314
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021024A8 38402de9
	mov      r5, #1                   ; 021024AC 0150a0e3
	mov      r0, r5                   ; 021024B0 0500a0e1
	bl       Sub_020BBAA8             ; 021024B4 7be5feeb
	mov      r4, r0                   ; 021024B8 0040a0e1
	bl       Sub_020C8314             ; 021024BC 9417ffeb
	ldr      r0, [r4, #0x8c]          ; 021024C0 8c0094e5
	sub      r1, r5, #2               ; 021024C4 021045e2
	str      r1, [r0, #0x1d8]         ; 021024C8 d81180e5
	pop      {r3, r4, r5, pc}         ; 021024CC 3880bde8


Sub_021024D0::
; Leaf function (calls nothing)
; arm at 0x021024D0, 0x14 bytes
; called from 1 known site(s)
	.arm
	mvn      r0, #0                   ; 021024D0 0000e0e3
	; func pointer
	ldr      ip, [pc, #4]             ; 021024D4 04c09fe5
	mov      r1, r0                   ; 021024D8 0010a0e1
	bx       ip                       ; 021024DC 1cff2fe1
	; func pointer -> Sub_02104084
	.word    0x02104084          ; 021024E0


Thunk_021024E4::
; Thunk/veneer: forwards control to another routine
; arm at 0x021024E4, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 021024E4 00c09fe5
	bx       ip                       ; 021024E8 1cff2fe1
	; func pointer -> Thunk_021040B8
	.word    0x021040B8          ; 021024EC


Sub_021024F0::
; General logic (not yet identified)
; arm at 0x021024F0, 0xC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021024F0 38402de9
	ldr      r5, [pc, #0x44]          ; 021024F4 44509fe5
	mov      r4, #0                   ; 021024F8 0040a0e3


Sub_021024FC::
; General logic (not yet identified)
; arm at 0x021024FC, 0x48 bytes
; calls: SaveDigimonGet, Sub_021024FC
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 021024FC 0400a0e1
	bl       SaveDigimonGet           ; 02102500 57aefeeb
	ldr      r1, [r5, #0x60]          ; 02102504 601095e5
	ldm      r0, {r2, r3}             ; 02102508 0c0090e8
	add      r1, r1, r4, lsl #3       ; 0210250C 841181e0
	stm      r1, {r2, r3}             ; 02102510 0c0081e8
	add      r1, r4, #1               ; 02102514 011084e2
	ldr      r2, [r5, #0x68]          ; 02102518 682095e5
	add      r3, r0, #0x54            ; 0210251C 543080e2
	lsl      r0, r1, #0x10            ; 02102520 0108a0e1
	add      r1, r2, r4, lsl #3       ; 02102524 841182e0
	asr      r4, r0, #0x10            ; 02102528 4048a0e1
	ldm      r3, {r2, r3}             ; 0210252C 0c0093e8
	stm      r1, {r2, r3}             ; 02102530 0c0081e8
	cmp      r4, #0x28                ; 02102534 280054e3
	blt      Sub_021024FC             ; 02102538 efffffba
	pop      {r3, r4, r5, pc}         ; 0210253C 3880bde8
	.word    0x0223BA00          ; 02102540


Sub_02102544::
; Leaf function (calls nothing)
; arm at 0x02102544, 0x1C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02102544 f0412de9
	mov      r4, r1                   ; 02102548 0140a0e1
	cmp      r0, #0                   ; 0210254C 000050e3
	mov      r6, #0                   ; 02102550 0060a0e3
	bne      .loc_021025E4            ; 02102554 2200001a
	ldr      r7, [pc, #0x11c]         ; 02102558 1c719fe5
	mov      r5, r6                   ; 0210255C 0650a0e1


Sub_02102560::
; General logic (not yet identified)
; arm at 0x02102560, 0x1C bytes
; calls: SaveDigimonGet
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 02102560 0500a0e1
	bl       SaveDigimonGet           ; 02102564 3eaefeeb
	ldr      r1, [r0, #0x24]          ; 02102568 241090e5
	tst      r1, #4                   ; 0210256C 040011e3
	beq      .loc_021025CC            ; 02102570 1500000a
	ldr      r1, [r7, #0x6c]          ; 02102574 6c1097e5
	mov      lr, r6                   ; 02102578 06e0a0e1


Sub_0210257C::
; General logic (not yet identified)
; arm at 0x0210257C, 0x70 bytes
; calls: Sub_0210257C, Sub_02102560
; called from 1 known site(s)
	.arm
	add      r2, r1, lr, lsl #3       ; 0210257C 8e2181e0
	ldr      r3, [r2, #4]             ; 02102580 043092e5
	ldr      ip, [r2]                 ; 02102584 00c092e5
	cmp      r3, #0                   ; 02102588 000053e3
	cmpeq    ip, #0                   ; 0210258C 00005c03
	beq      .loc_021025B8            ; 02102590 0800000a
	ldr      r2, [r0, #4]             ; 02102594 042090e5
	ldr      r8, [r0]                 ; 02102598 008090e5
	cmp      r2, r3                   ; 0210259C 030052e1
	cmpeq    r8, ip                   ; 021025A0 0c005801
	strheq   r5, [r4]                 ; 021025A4 b050c401
	ldreq    r2, [r0]                 ; 021025A8 00209005
	ldreq    r1, [r0, #4]             ; 021025AC 04109005
	moveq    r0, r2                   ; 021025B0 0200a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 021025B4 f081bd08
.loc_021025B8:
	add      r2, lr, #1               ; 021025B8 01208ee2
	lsl      r2, r2, #0x10            ; 021025BC 0228a0e1
	asr      lr, r2, #0x10            ; 021025C0 42e8a0e1
	cmp      lr, #0x28                ; 021025C4 28005ee3
	blt      Sub_0210257C             ; 021025C8 ebffffba
.loc_021025CC:
	add      r0, r5, #1               ; 021025CC 010085e2
	lsl      r0, r0, #0x10            ; 021025D0 0008a0e1
	asr      r5, r0, #0x10            ; 021025D4 4058a0e1
	cmp      r5, #0x28                ; 021025D8 280055e3
	blt      Sub_02102560             ; 021025DC dfffffba
	b        .loc_02102670            ; 021025E0 220000ea
.loc_021025E4:
	ldr      r5, [pc, #0x90]          ; 021025E4 90509fe5
	mov      r7, r6                   ; 021025E8 0670a0e1


Sub_021025EC::
; General logic (not yet identified)
; arm at 0x021025EC, 0x1C bytes
; calls: SaveDigimonGet
; called from 1 known site(s)
	.arm
	mov      r0, r7                   ; 021025EC 0700a0e1
	bl       SaveDigimonGet           ; 021025F0 1baefeeb
	ldr      r1, [r0, #0x24]          ; 021025F4 241090e5
	tst      r1, #8                   ; 021025F8 080011e3
	beq      .loc_0210265C            ; 021025FC 1600000a
	ldr      r1, [r5, #0x64]          ; 02102600 641095e5
	mov      r2, r6                   ; 02102604 0620a0e1


Sub_02102608::
; General logic (not yet identified)
; arm at 0x02102608, 0x78 bytes
; calls: Sub_02102608, Sub_021025EC
; called from 1 known site(s)
	.arm
	add      r3, r1, r2, lsl #3       ; 02102608 823181e0
	ldm      r3, {r8, lr}             ; 0210260C 004193e8
	cmp      lr, #0                   ; 02102610 00005ee3
	cmpeq    r8, #0                   ; 02102614 00005803
	beq      .loc_02102648            ; 02102618 0a00000a
	ldr      r3, [r0, #0x58]          ; 0210261C 583090e5
	ldr      ip, [r0, #0x54]          ; 02102620 54c090e5
	cmp      r3, lr                   ; 02102624 0e0053e1
	cmpeq    ip, r8                   ; 02102628 08005c01
	bne      .loc_02102648            ; 0210262C 0500001a
	ldr      r0, [pc, #0x44]          ; 02102630 44009fe5
	strh     r7, [r4]                 ; 02102634 b070c4e1
	ldr      r0, [r0, #0x64]          ; 02102638 640090e5
	add      r1, r0, r2, lsl #3       ; 0210263C 821180e0
	ldm      r1, {r0, r1}             ; 02102640 030091e8
	pop      {r4, r5, r6, r7, r8, pc} ; 02102644 f081bde8
.loc_02102648:
	add      r2, r2, #1               ; 02102648 012082e2
	lsl      r2, r2, #0x10            ; 0210264C 0228a0e1
	asr      r2, r2, #0x10            ; 02102650 4228a0e1
	cmp      r2, #0x28                ; 02102654 280052e3
	blt      Sub_02102608             ; 02102658 eaffffba
.loc_0210265C:
	add      r0, r7, #1               ; 0210265C 010087e2
	lsl      r0, r0, #0x10            ; 02102660 0008a0e1
	asr      r7, r0, #0x10            ; 02102664 4078a0e1
	cmp      r7, #0x28                ; 02102668 280057e3
	blt      Sub_021025EC             ; 0210266C deffffba
.loc_02102670:
	mov      r0, #0                   ; 02102670 0000a0e3
	mov      r1, r0                   ; 02102674 0010a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02102678 f081bde8
	.word    0x0223BA00          ; 0210267C


Sub_02102680::
; General logic (not yet identified)
; arm at 0x02102680, 0x48 bytes
; calls: SaveDigimonGet, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02102680 10402de9
	ldr      r4, [pc, #0x38]          ; 02102684 38409fe5
	ldr      r0, [r4, #0x30]          ; 02102688 300094e5
	orr      r0, r0, #1               ; 0210268C 010080e3
	str      r0, [r4, #0x30]          ; 02102690 300084e5
	ldrsh    r0, [r4, #0x54]          ; 02102694 f405d4e1
	bl       SaveDigimonGet           ; 02102698 f1adfeeb
	str      r0, [r4, #0x20]          ; 0210269C 200084e5
	ldrsh    r0, [r4, #0x56]          ; 021026A0 f605d4e1
	bl       SaveDigimonGet           ; 021026A4 eeadfeeb
	str      r0, [r4, #0x24]          ; 021026A8 240084e5
	ldrsh    r0, [r4, #0x54]          ; 021026AC f405d4e1
	bl       SaveDigimonGet           ; 021026B0 ebadfeeb
	ldr      r1, [r4, #0x5c]          ; 021026B4 5c1094e5
	mov      r2, #0x78                ; 021026B8 7820a0e3
	bl       MiCpuCopy8               ; 021026BC 8f16fceb
	pop      {r4, pc}                 ; 021026C0 1080bde8
	.word    0x0223BA00          ; 021026C4


Sub_021026C8::
; Leaf function (calls nothing)
; arm at 0x021026C8, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 021026C8 1c009fe5
	ldr      r0, [r0, #0x30]          ; 021026CC 300090e5
	tst      r0, #8                   ; 021026D0 080010e3
	movne    r0, #1                   ; 021026D4 0100a013
	bxne     lr                       ; 021026D8 1eff2f11
	tst      r0, #0x10                ; 021026DC 100010e3
	movne    r0, #2                   ; 021026E0 0200a013
	moveq    r0, #0                   ; 021026E4 0000a003
	bx       lr                       ; 021026E8 1eff2fe1
	.word    0x0223BA00          ; 021026EC


Sub_021026F0::
; General logic (not yet identified)
; arm at 0x021026F0, 0x58 bytes
; calls: MiCpuCopy8, Sub_020AD7C8, DigimonRelease
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 021026F0 f0412de9
	ldr      r5, [pc, #0x48]          ; 021026F4 48509fe5
	mov      r6, #0x78                ; 021026F8 7860a0e3
	ldr      r4, [r5, #0x20]          ; 021026FC 204095e5
	ldr      r0, [r5, #0x58]          ; 02102700 580095e5
	mov      r1, r4                   ; 02102704 0410a0e1
	mov      r2, r6                   ; 02102708 0620a0e1
	ldm      r4, {r7, r8}             ; 0210270C 800194e8
	bl       MiCpuCopy8               ; 02102710 7a16fceb
	stm      r4, {r7, r8}             ; 02102714 800184e8
	ldr      r1, [r4, #0x24]          ; 02102718 241094e5
	sub      r0, r6, #0x79            ; 0210271C 790046e2
	bic      r1, r1, #0xc             ; 02102720 0c10c1e3
	str      r1, [r4, #0x24]          ; 02102724 241084e5
	strh     r0, [r4, #0x4e]          ; 02102728 be04c4e1
	strh     r0, [r4, #0x50]          ; 0210272C b005c4e1
	ldrsh    r0, [r4, #0xc]           ; 02102730 fc00d4e1
	bl       Sub_020AD7C8             ; 02102734 23acfeeb
	ldrsh    r0, [r5, #0x56]          ; 02102738 f605d5e1
	bl       DigimonRelease           ; 0210273C 5aaefeeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02102740 f081bde8
	.word    0x0223BA00          ; 02102744


Sub_02102748::
; Leaf function (calls nothing)
; arm at 0x02102748, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02102748 20009fe5
	ldr      r2, [r0, #0x30]          ; 0210274C 302090e5
	tst      r2, #0x40                ; 02102750 400012e3
	bxeq     lr                       ; 02102754 1eff2f01
	tst      r2, #0x2000000           ; 02102758 020412e3
	moveq    r1, #0x320               ; 0210275C 321ea003
	streq    r1, [r0, #0x34]          ; 02102760 34108005
	orreq    r1, r2, #0x2000000       ; 02102764 02148203
	streq    r1, [r0, #0x30]          ; 02102768 30108005
	bx       lr                       ; 0210276C 1eff2fe1
	.word    0x0223BA00          ; 02102770


Sub_02102774::
; General logic (not yet identified)
; arm at 0x02102774, 0x44 bytes
; calls: Sub_020A513C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02102774 08402de9
	cmp      r0, #0                   ; 02102778 000050e3
	bne      .loc_02102798            ; 0210277C 0500001a
	ldr      r1, [pc, #0x2c]          ; 02102780 2c109fe5
	mov      r0, #0                   ; 02102784 0000a0e3
	ldr      r1, [r1, #0x20]          ; 02102788 201091e5
	add      r1, r1, #0xe             ; 0210278C 0e1081e2
	bl       Sub_020A513C             ; 02102790 698afeeb
	pop      {r3, pc}                 ; 02102794 0880bde8
.loc_02102798:
	cmp      r0, #1                   ; 02102798 010050e3
	popne    {r3, pc}                 ; 0210279C 0880bd18
	bl       #0x226afd0               ; 021027A0 0aa205eb
	mov      r1, r0                   ; 021027A4 0010a0e1
	mov      r0, #0                   ; 021027A8 0000a0e3
	bl       Sub_020A513C             ; 021027AC 628afeeb
	pop      {r3, pc}                 ; 021027B0 0880bde8
	.word    0x0223BA00          ; 021027B4


Sub_021027B8::
; General logic (not yet identified)
; arm at 0x021027B8, 0x64 bytes
; calls: TaskCreate, Sub_02102860, Sub_02102D28
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 021027B8 10402de9
	; func pointer
	ldr      r0, [pc, #0x30]          ; 021027BC 30009fe5
	mov      r1, #0x200               ; 021027C0 021ca0e3
	bl       TaskCreate               ; 021027C4 18dafdeb
	mov      r4, r0                   ; 021027C8 0040a0e1
	; func pointer
	ldr      r0, [pc, #0x24]          ; 021027CC 24009fe5
	ldr      r1, [pc, #0x24]          ; 021027D0 24109fe5
	str      r0, [r4, #0x10]          ; 021027D4 100084e5
	ldr      r2, [r4, #0x14]          ; 021027D8 142094e5
	mov      r0, #0                   ; 021027DC 0000a0e3
	str      r2, [r1]                 ; 021027E0 002081e5
	bl       Sub_02102860             ; 021027E4 1d0000eb
	mov      r0, r4                   ; 021027E8 0400a0e1
	bl       Sub_02102D28             ; 021027EC 4d0100eb
	pop      {r4, pc}                 ; 021027F0 1080bde8
	; func pointer -> Sub_02102AB8
	.word    0x02102AB8          ; 021027F4
	; func pointer -> Sub_02102B30
	.word    0x02102B30          ; 021027F8
	.word    0x0223BA84          ; 021027FC
	.word    0xE59F0010          ; 02102800
	.word    0xE5900000          ; 02102804
	.word    0xE3500000          ; 02102808
	.word    0x03A00001          ; 0210280C
	.word    0x13A00000          ; 02102810
	.word    0xE12FFF1E          ; 02102814
	.word    0x0223BA84          ; 02102818


Thunk_0210281C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0210281C, 0xC bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc]                 ; 0210281C 00009fe5
	bx       lr                       ; 02102820 1eff2fe1
	.word    0x0223BABC          ; 02102824


Sub_02102828::
; Leaf function (calls nothing)
; arm at 0x02102828, 0x38 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #1                   ; 02102828 010050e3
	bxne     lr                       ; 0210282C 1eff2f11
	ldr      r0, [pc, #0x24]          ; 02102830 24009fe5
	mov      r1, #0x190               ; 02102834 191ea0e3
	ldr      r2, [r0, #0x34]          ; 02102838 342090e5
	bic      r2, r2, #2               ; 0210283C 0220c2e3
	bic      r2, r2, #1               ; 02102840 0120c2e3
	bic      r2, r2, #0x20            ; 02102844 2020c2e3
	bic      r2, r2, #0x80            ; 02102848 8020c2e3
	bic      r2, r2, #0x1000000       ; 0210284C 0124c2e3
	str      r2, [r0, #0x34]          ; 02102850 342080e5
	str      r1, [r0, #0x30]          ; 02102854 301080e5
	bx       lr                       ; 02102858 1eff2fe1
	.word    0x0223BA88          ; 0210285C


Sub_02102860::
; Contains a loop
; arm at 0x02102860, 0x258 bytes
; calls: HeapAlloc, AllocCountInc, Sub_021040C4, Sub_020BAAD0, Sub_020BAA78, Sub_02103404
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02102860 f04f2de9
	sub      sp, sp, #0xcc            ; 02102864 ccd04de2
	ldr      r1, [pc, #0x200]         ; 02102868 00129fe5
	mov      r2, #0                   ; 0210286C 0020a0e3
	str      r2, [r1, #0x30]          ; 02102870 302081e5
	str      r2, [r1, #0x34]          ; 02102874 342081e5
	strh     r2, [r1, #0x38]          ; 02102878 b823c1e1
	strh     r2, [r1, #0x3a]          ; 0210287C ba23c1e1
	str      r2, [r1, #0x3c]          ; 02102880 3c2081e5
	sub      r0, r2, #1               ; 02102884 010042e2
	str      r0, [r1, #0x40]          ; 02102888 400081e5
	str      r2, [r1, #0x48]          ; 0210288C 482081e5
	str      r2, [r1, #0x4c]          ; 02102890 4c2081e5
	str      r2, [r1, #0x50]          ; 02102894 502081e5
	ldr      r0, [pc, #0x1d4]         ; 02102898 d4019fe5
	mov      r1, #0x78                ; 0210289C 7810a0e3
	ldr      r0, [r0]                 ; 021028A0 000090e5
	mov      r2, #4                   ; 021028A4 0420a0e3
	bl       HeapAlloc                ; 021028A8 8797fceb
	movs     r5, r0                   ; 021028AC 0050b0e1
	beq      .loc_021028B8            ; 021028B0 0000000a
	bl       AllocCountInc            ; 021028B4 17defdeb
.loc_021028B8:
	ldr      r4, [pc, #0x1b0]         ; 021028B8 b0419fe5
	mov      r2, #1                   ; 021028BC 0120a0e3
	mov      r3, r2                   ; 021028C0 0230a0e1
	mov      r0, #0xa                 ; 021028C4 0a00a0e3
	mov      r1, #0xd                 ; 021028C8 0d10a0e3
	str      r5, [r4, #0x44]          ; 021028CC 445084e5
	bl       Sub_021040C4             ; 021028D0 fb0500eb
	mov      sl, #0                   ; 021028D4 00a0a0e3
	strh     sl, [r4, #8]             ; 021028D8 b8a0c4e1
	strh     sl, [r4, #0xa]           ; 021028DC baa0c4e1
	sub      r0, sl, #2               ; 021028E0 02004ae2
	str      r0, [r4]                 ; 021028E4 000084e5
	str      r0, [r4, #4]             ; 021028E8 040084e5
	sub      ip, sl, #1               ; 021028EC 01c04ae2
	strh     ip, [r4, #0xc]           ; 021028F0 bcc0c4e1
	strh     ip, [r4, #0xe]           ; 021028F4 bec0c4e1
	ldr      lr, [pc, #0x178]         ; 021028F8 78e19fe5
	ldr      r7, [pc, #0x178]         ; 021028FC 78719fe5
	strh     lr, [r4, #0x10]          ; 02102900 b0e1c4e1
	strh     lr, [r4, #0x12]          ; 02102904 b2e1c4e1
	strh     sl, [r4, #0x14]          ; 02102908 b4a1c4e1
	strh     sl, [r4, #0x16]          ; 0210290C b6a1c4e1
	str      sl, [r4, #0x18]          ; 02102910 18a084e5
	str      sl, [r4, #0x1c]          ; 02102914 1ca084e5
	str      sl, [r4, #0x20]          ; 02102918 20a084e5
	ldr      r6, [pc, #0x15c]         ; 0210291C 5c619fe5
	ldr      r3, [pc, #0x15c]         ; 02102920 5c319fe5
	ldr      r2, [pc, #0x15c]         ; 02102924 5c219fe5
	ldr      r1, [pc, #0x15c]         ; 02102928 5c119fe5
	ldr      r0, [pc, #0x15c]         ; 0210292C 5c019fe5
	ldr      fp, [pc, #0x15c]         ; 02102930 5cb19fe5
	str      sl, [r4, #0x24]          ; 02102934 24a084e5
	mov      sb, #2                   ; 02102938 0290a0e3
	mov      r8, #0x4a                ; 0210293C 4a80a0e3
	mov      ip, #1                   ; 02102940 01c0a0e3
	str      sl, [r4, #0x28]          ; 02102944 28a084e5
	sub      r5, sp, #0xc             ; 02102948 0c504de2
	str      ip, [sp, #0x60]          ; 0210294C 60c08de5
	add      lr, sp, #0x60            ; 02102950 60e08de2
	mov      ip, r5                   ; 02102954 05c0a0e1
	str      sb, [sp, #0x64]          ; 02102958 64908de5
	str      sl, [r4, #0x2c]          ; 0210295C 2ca084e5
	str      r4, [sp, #0x7c]          ; 02102960 7c408de5
	str      sl, [sp, #0x68]          ; 02102964 68a08de5
	str      sl, [sp, #0x6c]          ; 02102968 6ca08de5
	str      sl, [sp, #0x70]          ; 0210296C 70a08de5
	str      r8, [sp, #0x74]          ; 02102970 74808de5
	strh     sl, [sp, #0x78]          ; 02102974 b8a7cde1
	strh     sl, [sp, #0x7a]          ; 02102978 baa7cde1
	str      r7, [sp, #0x80]          ; 0210297C 80708de5
	str      r6, [sp, #0x84]          ; 02102980 84608de5
	str      r3, [sp, #0x88]          ; 02102984 88308de5
	str      r2, [sp, #0x8c]          ; 02102988 8c208de5
	str      r1, [sp, #0xa0]          ; 0210298C a0108de5
	str      r0, [sp, #0xa4]          ; 02102990 a4008de5
	str      fp, [sp, #0xa8]          ; 02102994 a8b08de5
	mov      r4, #6                   ; 02102998 0640a0e3
.loc_0210299C:
	ldm      lr!, {r0, r1, r2, r3}    ; 0210299C 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 021029A0 0f00ace8
	subs     r4, r4, #1               ; 021029A4 014054e2
	bne      .loc_0210299C            ; 021029A8 fbffff1a
	mov      r4, #0                   ; 021029AC 0040a0e3
	ldm      lr, {r0, r1, r2}         ; 021029B0 07009ee8
	stm      ip, {r0, r1, r2}         ; 021029B4 07008ce8
	mov      r0, r4                   ; 021029B8 0400a0e1
	ldm      r5, {r1, r2, r3}         ; 021029BC 0e0095e8
	bl       Sub_020BAAD0             ; 021029C0 42e0feeb
	ldr      r5, [pc, #0xcc]          ; 021029C4 cc509fe5
	ldr      sl, [pc, #0xcc]          ; 021029C8 cca09fe5
	ldr      sb, [pc, #0xcc]          ; 021029CC cc909fe5
	ldr      r8, [pc, #0xcc]          ; 021029D0 cc809fe5
	ldr      r3, [pc, #0xcc]          ; 021029D4 cc309fe5
	ldr      r2, [pc, #0xcc]          ; 021029D8 cc209fe5
	ldr      r1, [pc, #0xcc]          ; 021029DC cc109fe5
	ldr      r0, [pc, #0xcc]          ; 021029E0 cc009fe5
	mov      r6, #2                   ; 021029E4 0260a0e3
	str      r6, [sp, #0x64]          ; 021029E8 64608de5
	mov      r6, #0x4b                ; 021029EC 4b60a0e3
	str      r6, [sp, #0x74]          ; 021029F0 74608de5
	sub      r7, sp, #0xc             ; 021029F4 0c704de2
	str      r5, [sp, #0x7c]          ; 021029F8 7c508de5
	add      r6, sp, #0x60            ; 021029FC 60608de2
	mov      r5, r7                   ; 02102A00 0750a0e1
	str      sl, [sp, #0x80]          ; 02102A04 80a08de5
	str      r4, [sp, #0x60]          ; 02102A08 60408de5
	str      r4, [sp, #0x68]          ; 02102A0C 68408de5
	str      r4, [sp, #0x6c]          ; 02102A10 6c408de5
	str      r4, [sp, #0x70]          ; 02102A14 70408de5
	strh     r4, [sp, #0x78]          ; 02102A18 b847cde1
	strh     r4, [sp, #0x7a]          ; 02102A1C ba47cde1
	str      sb, [sp, #0x84]          ; 02102A20 84908de5
	str      r8, [sp, #0x88]          ; 02102A24 88808de5
	str      r3, [sp, #0x8c]          ; 02102A28 8c308de5
	str      r2, [sp, #0xa0]          ; 02102A2C a0208de5
	str      r1, [sp, #0xa4]          ; 02102A30 a4108de5
	str      r0, [sp, #0xa8]          ; 02102A34 a8008de5
	mov      r4, #6                   ; 02102A38 0640a0e3
.loc_02102A3C:
	ldm      r6!, {r0, r1, r2, r3}    ; 02102A3C 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 02102A40 0f00a5e8
	subs     r4, r4, #1               ; 02102A44 014054e2
	bne      .loc_02102A3C            ; 02102A48 fbffff1a
	ldm      r6, {r0, r1, r2}         ; 02102A4C 070096e8
	stm      r5, {r0, r1, r2}         ; 02102A50 070085e8
	mov      r0, #1                   ; 02102A54 0100a0e3
	ldm      r7, {r1, r2, r3}         ; 02102A58 0e0097e8
	bl       Sub_020BAAD0             ; 02102A5C 1be0feeb
	bl       Sub_020BAA78             ; 02102A60 04e0feeb
	bl       Sub_02103404             ; 02102A64 660200eb
	add      sp, sp, #0xcc            ; 02102A68 ccd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02102A6C f08fbde8
	.word    0x0223BA88          ; 02102A70
	.word    0x02173614          ; 02102A74
	.word    0x00002009          ; 02102A78
	.word    0x0223BA98          ; 02102A7C
	.word    0x0223BA90          ; 02102A80
	.word    0x0223BA94          ; 02102A84
	.word    0x0223BA9C          ; 02102A88
	.word    0x0223BAA0          ; 02102A8C
	.word    0x0223BAA4          ; 02102A90
	.word    0x0223BAB0          ; 02102A94
	.word    0x0223BA8C          ; 02102A98
	.word    0x0223BA9A          ; 02102A9C
	.word    0x0223BA92          ; 02102AA0
	.word    0x0223BA96          ; 02102AA4
	.word    0x0223BA9E          ; 02102AA8
	.word    0x0223BAA8          ; 02102AAC
	.word    0x0223BAAC          ; 02102AB0
	.word    0x0223BAB4          ; 02102AB4


Sub_02102AB8::
; General logic (not yet identified)
; arm at 0x02102AB8, 0x78 bytes
; calls: Sub_02102D8C, Sub_020BAAB4, TaskFindById, Sub_02079118, TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02102AB8 10402de9
	bl       Sub_02102D8C             ; 02102ABC b20000eb
	ldr      r4, [pc, #0x60]          ; 02102AC0 60409fe5
	ldr      r0, [r4, #0x34]          ; 02102AC4 340094e5
	tst      r0, #0x10000             ; 02102AC8 010810e3
	bne      .loc_02102AF4            ; 02102ACC 0800001a
	bl       #0x2266fa8               ; 02102AD0 349105eb
	cmp      r0, #0                   ; 02102AD4 000050e3
	beq      .loc_02102AF4            ; 02102AD8 0500000a
	ldr      r1, [r4, #0x34]          ; 02102ADC 341094e5
	tst      r1, #0x200               ; 02102AE0 020c11e3
	moveq    r0, #0x7d0               ; 02102AE4 7d0ea003
	streq    r0, [r4, #0x30]          ; 02102AE8 30008405
	orreq    r0, r1, #0x10000         ; 02102AEC 01088103
	streq    r0, [r4, #0x34]          ; 02102AF0 34008405
.loc_02102AF4:
	bl       Sub_020BAAB4             ; 02102AF4 eedffeeb
	cmp      r0, #1                   ; 02102AF8 010050e3
	popne    {r4, pc}                 ; 02102AFC 1080bd18
	ldr      r0, [pc, #0x24]          ; 02102B00 24009fe5
	ldr      r0, [r0]                 ; 02102B04 000090e5
	cmp      r0, #0                   ; 02102B08 000050e3
	beq      .loc_02102B1C            ; 02102B0C 0200000a
	bl       TaskFindById             ; 02102B10 91d9fdeb
	bl       Sub_02079118             ; 02102B14 7fd9fdeb
	pop      {r4, pc}                 ; 02102B18 1080bde8
.loc_02102B1C:
	bl       TaskGetCurrent           ; 02102B1C 87d9fdeb
	bl       Sub_02079118             ; 02102B20 7cd9fdeb
	pop      {r4, pc}                 ; 02102B24 1080bde8
	.word    0x0223BA88          ; 02102B28
	.word    0x0223BA84          ; 02102B2C


Sub_02102B30::
; General logic (not yet identified)
; arm at 0x02102B30, 0x5C bytes
; calls: Sub_02102D40, AllocCountDec, HeapFree, Sub_02104128
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02102B30 10402de9
	bl       Sub_02102D40             ; 02102B34 810000eb
	ldr      r0, [pc, #0x40]          ; 02102B38 40009fe5
	ldr      r4, [r0, #0x44]          ; 02102B3C 444090e5
	cmp      r4, #0                   ; 02102B40 000054e3
	beq      .loc_02102B6C            ; 02102B44 0800000a
	beq      .loc_02102B50            ; 02102B48 0000000a
	bl       AllocCountDec            ; 02102B4C 77ddfdeb
.loc_02102B50:
	ldr      r0, [pc, #0x2c]          ; 02102B50 2c009fe5
	mov      r1, r4                   ; 02102B54 0410a0e1
	ldr      r0, [r0]                 ; 02102B58 000090e5
	bl       HeapFree                 ; 02102B5C e696fceb
	ldr      r0, [pc, #0x18]          ; 02102B60 18009fe5
	mov      r1, #0                   ; 02102B64 0010a0e3
	str      r1, [r0, #0x44]          ; 02102B68 441080e5
.loc_02102B6C:
	bl       Sub_02104128             ; 02102B6C 6d0500eb
	ldr      r0, [pc, #0x10]          ; 02102B70 10009fe5
	mov      r1, #0                   ; 02102B74 0010a0e3
	str      r1, [r0]                 ; 02102B78 001080e5
	pop      {r4, pc}                 ; 02102B7C 1080bde8
	.word    0x0223BA88          ; 02102B80
	.word    0x02173614          ; 02102B84
	.word    0x0223BA84          ; 02102B88


Sub_02102B8C::
; General logic (not yet identified)
; arm at 0x02102B8C, 0x19C bytes
; calls: MiCpuCopy8, Thunk_02103458, Sub_02103518, Sub_0210416C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02102B8C 70402de9
	ldr      r3, [pc, #0x184]         ; 02102B90 84319fe5
	ldr      r4, [pc, #0x184]         ; 02102B94 84419fe5
	mov      r5, r0                   ; 02102B98 0050a0e1
	cmp      r1, r3                   ; 02102B9C 030051e1
	ldreq    r0, [r4, #0x34]          ; 02102BA0 34009405
	orreq    r0, r0, #0x40000         ; 02102BA4 01078003
	streq    r0, [r4, #0x34]          ; 02102BA8 34008405
	beq      .loc_02102D14            ; 02102BAC 5800000a
	add      r0, r3, #0x64            ; 02102BB0 640083e2
	cmp      r1, r0                   ; 02102BB4 000051e1
	bne      .loc_02102BF4            ; 02102BB8 0d00001a
	ldr      r1, [r4, #0x34]          ; 02102BBC 341094e5
	mov      r0, r2                   ; 02102BC0 0200a0e1
	orr      r1, r1, #0x80000         ; 02102BC4 021781e3
	str      r1, [r4, #0x34]          ; 02102BC8 341084e5
	ldr      r1, [r4, #0x44]          ; 02102BCC 441094e5
	mov      r2, #0x78                ; 02102BD0 7820a0e3
	bl       MiCpuCopy8               ; 02102BD4 4915fceb
	ldr      r0, [r4, #0x44]          ; 02102BD8 440094e5
	bl       Thunk_02103458           ; 02102BDC 1d0200eb
	bl       Sub_02103518             ; 02102BE0 4c0200eb
	ldr      r0, [r4, #0x34]          ; 02102BE4 340094e5
	orr      r0, r0, #0x20            ; 02102BE8 200080e3
	str      r0, [r4, #0x34]          ; 02102BEC 340084e5
	b        .loc_02102D14            ; 02102BF0 470000ea
.loc_02102BF4:
	cmp      r1, #0xc80               ; 02102BF4 320d51e3
	bne      .loc_02102C1C            ; 02102BF8 0700001a
	ldr      r3, [r4, #0x34]          ; 02102BFC 343094e5
	ldr      r1, [pc, #0x11c]         ; 02102C00 1c119fe5
	mov      r0, r2                   ; 02102C04 0200a0e1
	orr      r3, r3, #0x100000        ; 02102C08 013683e3
	mov      r2, #4                   ; 02102C0C 0420a0e3
	str      r3, [r4, #0x34]          ; 02102C10 343084e5
	bl       MiCpuCopy8               ; 02102C14 3915fceb
	b        .loc_02102D14            ; 02102C18 3d0000ea
.loc_02102C1C:
	add      r0, r3, #0x12c           ; 02102C1C 4b0f83e2
	cmp      r1, r0                   ; 02102C20 000051e1
	bne      .loc_02102C4C            ; 02102C24 0800001a
	ldr      r0, [r4, #0x34]          ; 02102C28 340094e5
	orr      r1, r0, #0x200000        ; 02102C2C 021680e3
	tst      r1, #0x40                ; 02102C30 400011e3
	str      r1, [r4, #0x34]          ; 02102C34 341084e5
	moveq    r0, #0x320               ; 02102C38 320ea003
	streq    r0, [r4, #0x30]          ; 02102C3C 30008405
	orreq    r0, r1, #0x40            ; 02102C40 40008103
	streq    r0, [r4, #0x34]          ; 02102C44 34008405
	b        .loc_02102D14            ; 02102C48 310000ea
.loc_02102C4C:
	add      r0, r3, #0x190           ; 02102C4C 190e83e2
	cmp      r1, r0                   ; 02102C50 000051e1
	ldreq    r0, [r4, #0x34]          ; 02102C54 34009405
	orreq    r0, r0, #0x400000        ; 02102C58 01058003
	streq    r0, [r4, #0x34]          ; 02102C5C 34008405
	beq      .loc_02102D14            ; 02102C60 2b00000a
	add      r0, r3, #0x1f4           ; 02102C64 7d0f83e2
	cmp      r1, r0                   ; 02102C68 000051e1
	ldreq    r0, [r4, #0x34]          ; 02102C6C 34009405
	orreq    r0, r0, #0x800000        ; 02102C70 02058003
	streq    r0, [r4, #0x34]          ; 02102C74 34008405
	beq      .loc_02102D14            ; 02102C78 2500000a
	cmp      r1, #0xe10               ; 02102C7C e10e51e3
	ldreq    r0, [r4, #0x34]          ; 02102C80 34009405
	orreq    r0, r0, #0x1000000       ; 02102C84 01048003
	streq    r0, [r4, #0x34]          ; 02102C88 34008405
	beq      .loc_02102D14            ; 02102C8C 2000000a
	add      r0, r3, #0x2bc           ; 02102C90 af0f83e2
	cmp      r1, r0                   ; 02102C94 000051e1
	bne      .loc_02102D14            ; 02102C98 1d00001a
	ldr      r0, [r4, #0x34]          ; 02102C9C 340094e5
	mov      r6, #0                   ; 02102CA0 0060a0e3
	orr      r1, r0, #0x2000000       ; 02102CA4 021480e3
	mov      r0, r6                   ; 02102CA8 0600a0e1
	str      r1, [r4, #0x34]          ; 02102CAC 341084e5
	bl       Thunk_02103458           ; 02102CB0 e80100eb
	bl       Sub_02103518             ; 02102CB4 170200eb
	ldr      r0, [r4, #0x34]          ; 02102CB8 340094e5
	bic      r0, r0, #0x20            ; 02102CBC 2000c0e3
	bic      r0, r0, #0x1000000       ; 02102CC0 0104c0e3
	bic      r0, r0, #0x80000         ; 02102CC4 0207c0e3
	str      r0, [r4, #0x34]          ; 02102CC8 340084e5
	strh     r6, [r4, #0x38]          ; 02102CCC b863c4e1
	ldr      r0, [r4, #0x30]          ; 02102CD0 300094e5
	cmp      r0, #0xc8                ; 02102CD4 c80050e3
	cmpne    r0, #0xd2                ; 02102CD8 d2005013
	beq      .loc_02102CE8            ; 02102CDC 0100000a
	cmp      r0, #0xdc                ; 02102CE0 dc0050e3
	bne      .loc_02102D0C            ; 02102CE4 0800001a
.loc_02102CE8:
	ldr      r0, [r4, #0x34]          ; 02102CE8 340094e5
	tst      r0, #0x80                ; 02102CEC 800010e3
	beq      .loc_02102D0C            ; 02102CF0 0500000a
	mov      r0, #1                   ; 02102CF4 0100a0e3
	mov      r1, #0                   ; 02102CF8 0010a0e3
	mov      r2, #8                   ; 02102CFC 0820a0e3
	bl       Sub_0210416C             ; 02102D00 190500eb
	mov      r0, #0xb4                ; 02102D04 b400a0e3
	strh     r0, [r4, #0x38]          ; 02102D08 b803c4e1
.loc_02102D0C:
	mov      r0, #0xcd                ; 02102D0C cd00a0e3
	str      r0, [r4, #0x30]          ; 02102D10 300084e5
.loc_02102D14:
	str      r5, [r4, #0x40]          ; 02102D14 405084e5
	pop      {r4, r5, r6, pc}         ; 02102D18 7080bde8
	.word    0x00000BB8          ; 02102D1C
	.word    0x0223BA88          ; 02102D20
	.word    0x0223BAD4          ; 02102D24


Sub_02102D28::
; Leaf function (calls nothing)
; arm at 0x02102D28, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, r0                   ; 02102D28 0010a0e1
	; func pointer
	ldr      r0, [pc, #4]             ; 02102D2C 04009fe5
	ldr      ip, [pc, #4]             ; 02102D30 04c09fe5
	bx       ip                       ; 02102D34 1cff2fe1
	; func pointer -> Sub_02102B8C
	.word    0x02102B8C          ; 02102D38
	.word    0x02266F80          ; 02102D3C


Sub_02102D40::
; Leaf function (calls nothing)
; arm at 0x02102D40, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #0                   ; 02102D40 0000a0e3
	ldr      ip, [pc, #4]             ; 02102D44 04c09fe5
	mov      r1, r0                   ; 02102D48 0010a0e1
	bx       ip                       ; 02102D4C 1cff2fe1
	.word    0x02266F80          ; 02102D50


Sub_02102D54::
; Leaf function (calls nothing)
; arm at 0x02102D54, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02102D54 38402de9
	ldr      r4, [pc, #0x28]          ; 02102D58 28409fe5
	mvn      r5, #0                   ; 02102D5C 0050e0e3
	ldr      r0, [r4, #0x40]          ; 02102D60 400094e5
	cmp      r0, r5                   ; 02102D64 050050e1
	popeq    {r3, r4, r5, pc}         ; 02102D68 3880bd08
	bl       #0x2266f0c               ; 02102D6C 669005eb
	cmp      r0, #0                   ; 02102D70 000050e3
	popne    {r3, r4, r5, pc}         ; 02102D74 3880bd18
	ldr      r0, [r4, #0x40]          ; 02102D78 400094e5
	bl       #0x2266f44               ; 02102D7C 709005eb
	str      r5, [r4, #0x40]          ; 02102D80 405084e5
	pop      {r3, r4, r5, pc}         ; 02102D84 3880bde8
	.word    0x0223BA88          ; 02102D88


Sub_02102D8C::
; Contains a loop
; arm at 0x02102D8C, 0x650 bytes
; calls: Sub_02102D54, Sub_02103F4C, Thunk_021041E8, Sub_02103424, Thunk_02103448, Sub_0210416C, Sub_0210358C, Sub_021034F0 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02102D8C f0412de9
	sub      sp, sp, #0x10            ; 02102D90 10d04de2
	ldr      r6, [pc, #0x5f4]         ; 02102D94 f4659fe5
	ldr      r5, [pc, #0x5f4]         ; 02102D98 f4559fe5
	mov      r7, #0                   ; 02102D9C 0070a0e3
	bl       Sub_02102D54             ; 02102DA0 ebffffeb
	ldr      r4, [pc, #0x5ec]         ; 02102DA4 ec459fe5
	ldr      r0, [r4, #0x30]          ; 02102DA8 300094e5
	cmp      r0, #0x26c               ; 02102DAC 9b0f50e3
	bgt      .loc_02102E5C            ; 02102DB0 290000ca
	bge      .loc_02103110            ; 02102DB4 d50000aa
	cmp      r0, #0xd2                ; 02102DB8 d20050e3
	bgt      .loc_02102E08            ; 02102DBC 110000ca
	bge      .loc_02103000            ; 02102DC0 8e0000aa
	cmp      r0, #0x14                ; 02102DC4 140050e3
	bgt      .loc_02102DEC            ; 02102DC8 070000ca
	bge      .loc_02102FB8            ; 02102DCC 790000aa
	cmp      r0, #0                   ; 02102DD0 000050e3
	bgt      .loc_02102DE0            ; 02102DD4 010000ca
	moveq    r0, #0xa                 ; 02102DD8 0a00a003
	b        .loc_02102EA8            ; 02102DDC 310000ea
.loc_02102DE0:
	cmp      r0, #0xa                 ; 02102DE0 0a0050e3
	beq      .loc_02102F10            ; 02102DE4 4900000a
	b        .loc_02103384            ; 02102DE8 650100ea
.loc_02102DEC:
	cmp      r0, #0xc8                ; 02102DEC c80050e3
	bgt      .loc_02102DFC            ; 02102DF0 010000ca
	beq      .loc_02102FC8            ; 02102DF4 7300000a
	b        .loc_02103384            ; 02102DF8 610100ea
.loc_02102DFC:
	cmp      r0, #0xcd                ; 02102DFC cd0050e3
	beq      .loc_02102F80            ; 02102E00 5e00000a
	b        .loc_02103384            ; 02102E04 5e0100ea
.loc_02102E08:
	cmp      r0, #0x190               ; 02102E08 190e50e3
	bgt      .loc_02102E30            ; 02102E0C 070000ca
	bge      .loc_02102F44            ; 02102E10 4b0000aa
	cmp      r0, #0xdc                ; 02102E14 dc0050e3
	bgt      .loc_02102E24            ; 02102E18 010000ca
	beq      .loc_02103024            ; 02102E1C 8000000a
	b        .loc_02103384            ; 02102E20 570100ea
.loc_02102E24:
	cmp      r0, #0xe6                ; 02102E24 e60050e3
	beq      .loc_02103068            ; 02102E28 8e00000a
	b        .loc_02103384            ; 02102E2C 540100ea
.loc_02102E30:
	cmp      r0, #0x258               ; 02102E30 960f50e3
	bgt      .loc_02102E4C            ; 02102E34 040000ca
	bge      .loc_02103090            ; 02102E38 940000aa
	ldr      r1, [pc, #0x558]         ; 02102E3C 58159fe5
	cmp      r0, r1                   ; 02102E40 010050e1
	beq      .loc_02102F58            ; 02102E44 4300000a
	b        .loc_02103384            ; 02102E48 4d0100ea
.loc_02102E4C:
	ldr      r1, [pc, #0x54c]         ; 02102E4C 4c159fe5
	cmp      r0, r1                   ; 02102E50 010050e1
	beq      .loc_021030C8            ; 02102E54 9b00000a
	b        .loc_02103384            ; 02102E58 490100ea
.loc_02102E5C:
	cmp      r0, #0x320               ; 02102E5C 320e50e3
	bgt      .loc_02102EC4            ; 02102E60 170000ca
	bge      .loc_02103294            ; 02102E64 0a0100aa
	cmp      r0, #0x294               ; 02102E68 a50f50e3
	bgt      .loc_02102E98            ; 02102E6C 090000ca
	bge      .loc_02103204            ; 02102E70 e30000aa
	ldr      r5, [pc, #0x528]         ; 02102E74 28559fe5
	cmp      r0, r5                   ; 02102E78 050050e1
	bgt      .loc_02102E88            ; 02102E7C 010000ca
	beq      .loc_02103184            ; 02102E80 bf00000a
	b        .loc_02103384            ; 02102E84 3e0100ea
.loc_02102E88:
	add      r1, r5, #0x14            ; 02102E88 141085e2
	cmp      r0, r1                   ; 02102E8C 010050e1
	beq      .loc_021031BC            ; 02102E90 c900000a
	b        .loc_02103384            ; 02102E94 3a0100ea
.loc_02102E98:
	ldr      r1, [pc, #0x508]         ; 02102E98 08159fe5
	cmp      r0, r1                   ; 02102E9C 010050e1
	bgt      .loc_02102EB8            ; 02102EA0 040000ca
	moveq    r0, #0x2a8               ; 02102EA4 aa0fa003
.loc_02102EA8:
	streq    r0, [r4, #0x30]          ; 02102EA8 30008405
	strheq   r7, [r4, #0x3a]          ; 02102EAC ba73c401
	streq    r7, [r4, #0x3c]          ; 02102EB0 3c708405
	b        .loc_02103384            ; 02102EB4 320100ea
.loc_02102EB8:
	cmp      r0, #0x2a8               ; 02102EB8 aa0f50e3
	beq      .loc_02103264            ; 02102EBC e800000a
	b        .loc_02103384            ; 02102EC0 2f0100ea
.loc_02102EC4:
	ldr      r8, [pc, #0x4e0]         ; 02102EC4 e0849fe5
	cmp      r0, r8                   ; 02102EC8 080050e1
	bgt      .loc_02102EF4            ; 02102ECC 080000ca
	bge      .loc_02103324            ; 02102ED0 130100aa
	sub      r1, r8, #0x14            ; 02102ED4 141048e2
	cmp      r0, r1                   ; 02102ED8 010050e1
	bgt      .loc_02102EE8            ; 02102EDC 010000ca
	beq      .loc_0210329C            ; 02102EE0 ed00000a
	b        .loc_02103384            ; 02102EE4 260100ea
.loc_02102EE8:
	cmp      r0, #0x334               ; 02102EE8 cd0f50e3
	beq      .loc_02103300            ; 02102EEC 0301000a
	b        .loc_02103384            ; 02102EF0 230100ea
.loc_02102EF4:
	ldr      r6, [pc, #0x4b4]         ; 02102EF4 b4649fe5
	cmp      r0, r6                   ; 02102EF8 060050e1
	bgt      .loc_02103384            ; 02102EFC 200100ca
	bge      .loc_02103378            ; 02102F00 1c0100aa
	cmp      r0, #0x7d0               ; 02102F04 7d0e50e3
	beq      .loc_0210335C            ; 02102F08 1301000a
	b        .loc_02103384            ; 02102F0C 1c0100ea
.loc_02102F10:
	mov      r1, r7                   ; 02102F10 0710a0e1
	ldr      r0, [pc, #0x498]         ; 02102F14 98049fe5
	ldr      r3, [pc, #0x498]         ; 02102F18 98349fe5
	mov      r2, r1                   ; 02102F1C 0120a0e1
	str      r6, [sp]                 ; 02102F20 00608de5
	bl       Sub_02103F4C             ; 02102F24 080400eb
	ldrsh    r0, [r4, #0x3a]          ; 02102F28 fa03d4e1
	cmp      r0, r5                   ; 02102F2C 050050e1
	bne      .loc_02103384            ; 02102F30 1301001a
	ldr      r0, [r4, #0x34]          ; 02102F34 340094e5
	tst      r0, #0x40000             ; 02102F38 010710e3
	movne    r0, #0x14                ; 02102F3C 1400a013
	b        .loc_02103354            ; 02102F40 030100ea
.loc_02102F44:
	ldr      r0, [pc, #0x450]         ; 02102F44 50049fe5
.loc_02102F48:
	str      r0, [r4, #0x30]          ; 02102F48 300084e5
.loc_02102F4C:
	strh     r7, [r4, #0x3a]          ; 02102F4C ba73c4e1
	str      r7, [r4, #0x3c]          ; 02102F50 3c7084e5
	b        .loc_02103384            ; 02102F54 0a0100ea
.loc_02102F58:
	mov      r1, r7                   ; 02102F58 0710a0e1
	ldr      r0, [pc, #0x458]         ; 02102F5C 58049fe5
	ldr      r3, [pc, #0x450]         ; 02102F60 50349fe5
	mov      r2, r1                   ; 02102F64 0120a0e1
	str      r6, [sp]                 ; 02102F68 00608de5
	bl       Sub_02103F4C             ; 02102F6C f60300eb
	ldrsh    r0, [r4, #0x3a]          ; 02102F70 fa03d4e1
	cmp      r0, r5                   ; 02102F74 050050e1
	moveq    r0, #0x14                ; 02102F78 1400a003
	b        .loc_021031B4            ; 02102F7C 8c0000ea
.loc_02102F80:
	ldrsh    r0, [r4, #0x38]          ; 02102F80 f803d4e1
	sub      r0, r0, #1               ; 02102F84 010040e2
	strh     r0, [r4, #0x38]          ; 02102F88 b803c4e1
	ldrsh    r0, [r4, #0x38]          ; 02102F8C f803d4e1
	cmp      r0, #0                   ; 02102F90 000050e3
	bgt      .loc_02103384            ; 02102F94 fa0000ca
	bl       Thunk_021041E8           ; 02102F98 920400eb
	ldr      r1, [r4, #0x34]          ; 02102F9C 341094e5
	mov      r0, #0x14                ; 02102FA0 1400a0e3
	bic      r1, r1, #0x80            ; 02102FA4 8010c1e3
	orr      r1, r1, #0x400           ; 02102FA8 011b81e3
	str      r1, [r4, #0x34]          ; 02102FAC 341084e5
.loc_02102FB0:
	str      r0, [r4, #0x30]          ; 02102FB0 300084e5
	b        .loc_02103384            ; 02102FB4 f20000ea
.loc_02102FB8:
	bl       Sub_02103424             ; 02102FB8 190100eb
	cmp      r0, #1                   ; 02102FBC 010050e3
	moveq    r0, #0xc8                ; 02102FC0 c800a003
	b        .loc_02102EA8            ; 02102FC4 b7ffffea
.loc_02102FC8:
	bl       Thunk_02103448           ; 02102FC8 1e0100eb
	mov      r1, r0                   ; 02102FCC 0010a0e1
	ldr      r0, [pc, #0x3e8]         ; 02102FD0 e8039fe5
	ldr      r3, [pc, #0x3dc]         ; 02102FD4 dc339fe5
	str      r6, [sp]                 ; 02102FD8 00608de5
	mov      r2, #0x78                ; 02102FDC 7820a0e3
	bl       Sub_02103F4C             ; 02102FE0 d90300eb
	ldrsh    r0, [r4, #0x3a]          ; 02102FE4 fa03d4e1
	cmp      r0, r5                   ; 02102FE8 050050e1
	bne      .loc_02103384            ; 02102FEC e400001a
	ldr      r0, [r4, #0x34]          ; 02102FF0 340094e5
	tst      r0, #0x80000             ; 02102FF4 020710e3
	movne    r0, #0xd2                ; 02102FF8 d200a013
	b        .loc_02103354            ; 02102FFC d40000ea
.loc_02103000:
	ldr      r0, [r4, #0x34]          ; 02103000 340094e5
	tst      r0, #0x80                ; 02103004 800010e3
	beq      .loc_02103384            ; 02103008 dd00000a
	mov      r0, #1                   ; 0210300C 0100a0e3
	mov      r1, r7                   ; 02103010 0710a0e1
	mov      r2, r0                   ; 02103014 0020a0e1
	bl       Sub_0210416C             ; 02103018 530400eb
	mov      r0, #0xdc                ; 0210301C dc00a0e3
	b        .loc_02102F48            ; 02103020 c8ffffea
.loc_02103024:
	mov      r5, #0xe10               ; 02103024 e15ea0e3
	mov      r1, r7                   ; 02103028 0710a0e1
	ldr      r3, [pc, #0x384]         ; 0210302C 84339fe5
	mov      r0, r5                   ; 02103030 0500a0e1
	mov      r2, r1                   ; 02103034 0120a0e1
	str      r6, [sp]                 ; 02103038 00608de5
	bl       Sub_02103F4C             ; 0210303C c20300eb
	ldrsh    r1, [r4, #0x3a]          ; 02103040 fa13d4e1
	add      r0, r5, #0x1900          ; 02103044 190c85e2
	cmp      r1, r0                   ; 02103048 000051e1
	bne      .loc_02103384            ; 0210304C cc00001a
	ldr      r0, [r4, #0x34]          ; 02103050 340094e5
	tst      r0, #0x1000000           ; 02103054 010410e3
	movne    r0, #0xb4                ; 02103058 b400a013
	strhne   r0, [r4, #0x38]          ; 0210305C b803c411
	movne    r0, #0xe6                ; 02103060 e600a013
	b        .loc_02103354            ; 02103064 ba0000ea
.loc_02103068:
	ldrsh    r0, [r4, #0x38]          ; 02103068 f803d4e1
	sub      r0, r0, #1               ; 0210306C 010040e2
	strh     r0, [r4, #0x38]          ; 02103070 b803c4e1
	ldrsh    r0, [r4, #0x38]          ; 02103074 f803d4e1
	cmp      r0, #0                   ; 02103078 000050e3
	bgt      .loc_02103384            ; 0210307C c00000ca
	bl       Thunk_021041E8           ; 02103080 580400eb
	bl       Sub_0210358C             ; 02103084 400100eb
	mov      r0, #0x258               ; 02103088 960fa0e3
	b        .loc_02102FB0            ; 0210308C c7ffffea
.loc_02103090:
	bl       Sub_021034F0             ; 02103090 160100eb
	sub      r1, r0, #1               ; 02103094 011040e2
	lsl      r1, r1, #0x10            ; 02103098 0118a0e1
	asr      r1, r1, #0x10            ; 0210309C 4118a0e1
	lsl      r1, r1, #0x10            ; 021030A0 0118a0e1
	lsr      r1, r1, #0x10            ; 021030A4 2118a0e1
	cmp      r1, #1                   ; 021030A8 010051e3
	bhi      .loc_02103384            ; 021030AC b400008a
	ldr      r1, [pc, #0x2e8]         ; 021030B0 e8129fe5
	str      r1, [r4, #0x30]          ; 021030B4 301084e5
	strh     r7, [r4, #0x3a]          ; 021030B8 ba73c4e1
	str      r7, [r4, #0x3c]          ; 021030BC 3c7084e5
	str      r0, [r4, #0x48]          ; 021030C0 480084e5
	b        .loc_02103384            ; 021030C4 ae0000ea
.loc_021030C8:
	ldr      r1, [pc, #0x2f4]         ; 021030C8 f4129fe5
	ldr      r3, [pc, #0x2e4]         ; 021030CC e4329fe5
	str      r6, [sp]                 ; 021030D0 00608de5
	mov      r0, #0xc80               ; 021030D4 320da0e3
	mov      r2, #4                   ; 021030D8 0420a0e3
	bl       Sub_02103F4C             ; 021030DC 9a0300eb
	ldrsh    r0, [r4, #0x3a]          ; 021030E0 fa03d4e1
	cmp      r0, r5                   ; 021030E4 050050e1
	bne      .loc_02103384            ; 021030E8 a500001a
	mov      r0, #1                   ; 021030EC 0100a0e3
	mov      r3, #0x26c               ; 021030F0 9b3fa0e3
	mov      r2, r0                   ; 021030F4 0020a0e1
	mov      r1, r7                   ; 021030F8 0710a0e1
	str      r3, [r4, #0x30]          ; 021030FC 303084e5
	bl       Sub_0210416C             ; 02103100 190400eb
	mov      r0, #0xb4                ; 02103104 b400a0e3
	strh     r0, [r4, #0x38]          ; 02103108 b803c4e1
	b        .loc_02103384            ; 0210310C 9c0000ea
.loc_02103110:
	ldr      r0, [r4, #0x34]          ; 02103110 340094e5
	tst      r0, #0x100000            ; 02103114 010610e3
	beq      .loc_02103384            ; 02103118 9900000a
	bl       Thunk_021041E8           ; 0210311C 310400eb
	ldr      r0, [r4, #0x48]          ; 02103120 480094e5
	cmp      r0, #1                   ; 02103124 010050e3
	ldreq    r0, [r4, #0x4c]          ; 02103128 4c009405
	cmpeq    r0, #1                   ; 0210312C 01005003
	bne      .loc_02103164            ; 02103130 0b00001a
	bl       Sub_02103468             ; 02103134 cb0000eb
	bl       Sub_0210355C             ; 02103138 070100eb
	mov      r0, #1                   ; 0210313C 0100a0e3
	mov      r1, r7                   ; 02103140 0710a0e1
	mov      r2, #4                   ; 02103144 0420a0e3
	bl       Sub_0210416C             ; 02103148 070400eb
	ldr      r0, [pc, #0x250]         ; 0210314C 50029fe5
	str      r0, [r4, #0x30]          ; 02103150 300084e5
	ldr      r0, [r4, #0x34]          ; 02103154 340094e5
	orr      r0, r0, #0x100           ; 02103158 010c80e3
.loc_0210315C:
	str      r0, [r4, #0x34]          ; 0210315C 340084e5
	b        .loc_02103384            ; 02103160 870000ea
.loc_02103164:
	mov      r0, #1                   ; 02103164 0100a0e3
	mov      r1, #0                   ; 02103168 0010a0e3
	mov      r2, #8                   ; 0210316C 0820a0e3
	bl       Sub_0210416C             ; 02103170 fd0300eb
	ldr      r1, [pc, #0x228]         ; 02103174 28129fe5
	ldr      r0, [pc, #0x218]         ; 02103178 18029fe5
	str      r1, [r0, #0x30]          ; 0210317C 301080e5
	b        .loc_02103384            ; 02103180 7f0000ea
.loc_02103184:
	ldrsh    r0, [r4, #0x38]          ; 02103184 f803d4e1
	sub      r0, r0, #1               ; 02103188 010040e2
	strh     r0, [r4, #0x38]          ; 0210318C b803c4e1
	ldrsh    r0, [r4, #0x38]          ; 02103190 f803d4e1
	cmp      r0, #0                   ; 02103194 000050e3
	bgt      .loc_02103384            ; 02103198 790000ca
	bl       Thunk_021041E8           ; 0210319C 110400eb
	ldr      r0, [r4, #0x34]          ; 021031A0 340094e5
	tst      r0, #0x100               ; 021031A4 010c10e3
	addne    r0, r5, #0x14            ; 021031A8 14008512
	strne    r0, [r4, #0x30]          ; 021031AC 30008415
	moveq    r0, #0x7d0               ; 021031B0 7d0ea003
.loc_021031B4:
	streq    r0, [r4, #0x30]          ; 021031B4 30008405
	b        .loc_02103384            ; 021031B8 710000ea
.loc_021031BC:
	mov      r0, #0x294               ; 021031BC a50fa0e3
	str      r0, [r4, #0x30]          ; 021031C0 300084e5
	ldr      r1, [r4, #0x34]          ; 021031C4 341094e5
	ldr      r0, [pc, #0x1f8]         ; 021031C8 f8019fe5
	orr      r2, r1, #0x200           ; 021031CC 022c81e3
	str      r2, [r4, #0x34]          ; 021031D0 342084e5
	mov      r4, #0xa                 ; 021031D4 0a40a0e3
	mov      r3, #0x20                ; 021031D8 2030a0e3
	add      r1, sp, #4               ; 021031DC 04108de2
	mov      r2, #4                   ; 021031E0 0420a0e3
	str      r7, [sp, #4]             ; 021031E4 04708de5
	str      r7, [sp, #8]             ; 021031E8 08708de5
	strb     r4, [sp, #0xc]           ; 021031EC 0c40cde5
	strb     r4, [sp, #0xd]           ; 021031F0 0d40cde5
	strb     r7, [sp, #0xe]           ; 021031F4 0e70cde5
	strb     r3, [sp, #0xf]           ; 021031F8 0f30cde5
	bl       Sub_02110CD0             ; 021031FC b33600eb
	b        .loc_02103384            ; 02103200 5f0000ea
.loc_02103204:
	ldr      r0, [r4, #0x50]          ; 02103204 500094e5
	cmp      r0, #0                   ; 02103208 000050e3
	beq      .loc_02103384            ; 0210320C 5c00000a
	cmp      r0, #2                   ; 02103210 020050e3
	bne      .loc_02103234            ; 02103214 0600001a
	mov      r0, #0x69                ; 02103218 6900a0e3
	bl       EventFlagSet             ; 0210321C 8ea7feeb
	mov      r0, #0x7d0               ; 02103220 7d0ea0e3
	str      r0, [r4, #0x30]          ; 02103224 300084e5
	ldr      r0, [r4, #0x34]          ; 02103228 340094e5
	bic      r0, r0, #0x200           ; 0210322C 020cc0e3
	b        .loc_0210315C            ; 02103230 c9ffffea
.loc_02103234:
	ldr      r0, [pc, #0x16c]         ; 02103234 6c019fe5
	str      r0, [r4, #0x30]          ; 02103238 300084e5
	ldr      r0, [r4, #0x34]          ; 0210323C 340094e5
	bic      r0, r0, #0x200           ; 02103240 020cc0e3
	str      r0, [r4, #0x34]          ; 02103244 340084e5
	tst      r0, #0x400000            ; 02103248 010510e3
	bne      .loc_02103384            ; 0210324C 4c00001a
	mov      r1, r7                   ; 02103250 0710a0e1
	mov      r2, r1                   ; 02103254 0120a0e1
	mov      r0, #1                   ; 02103258 0100a0e3
	bl       Sub_0210416C             ; 0210325C c20300eb
	b        .loc_02103384            ; 02103260 470000ea
.loc_02103264:
	mov      r1, r7                   ; 02103264 0710a0e1
	ldr      r0, [pc, #0x15c]         ; 02103268 5c019fe5
	ldr      r3, [pc, #0x144]         ; 0210326C 44319fe5
	mov      r2, r1                   ; 02103270 0120a0e1
	str      r6, [sp]                 ; 02103274 00608de5
	bl       Sub_02103F4C             ; 02103278 330300eb
	ldrsh    r0, [r4, #0x3a]          ; 0210327C fa03d4e1
	cmp      r0, r5                   ; 02103280 050050e1
	bne      .loc_02103384            ; 02103284 3e00001a
	ldr      r0, [r4, #0x34]          ; 02103288 340094e5
	tst      r0, #0x400000            ; 0210328C 010510e3
	b        .loc_02103350            ; 02103290 2e0000ea
.loc_02103294:
	ldr      r0, [pc, #0x134]         ; 02103294 34019fe5
	b        .loc_02102F48            ; 02103298 2affffea
.loc_0210329C:
	ldr      r0, [pc, #0x130]         ; 0210329C 30019fe5
	ldr      r3, [pc, #0x110]         ; 021032A0 10319fe5
	mov      r1, r7                   ; 021032A4 0710a0e1
	mov      r2, r7                   ; 021032A8 0720a0e1
	str      r6, [sp]                 ; 021032AC 00608de5
	bl       Sub_02103F4C             ; 021032B0 250300eb
	ldrsh    r0, [r4, #0x3a]          ; 021032B4 fa03d4e1
	cmp      r0, r5                   ; 021032B8 050050e1
	bne      .loc_02103384            ; 021032BC 3000001a
	bl       Sub_0209AB68             ; 021032C0 285efeeb
	cmp      r0, #1                   ; 021032C4 010050e3
	beq      .loc_021032D4            ; 021032C8 0100000a
	bl       Thunk_0209AB34           ; 021032CC 185efeeb
	b        .loc_02103384            ; 021032D0 2b0000ea
.loc_021032D4:
	ldr      r0, [r4, #0x34]          ; 021032D4 340094e5
	tst      r0, #0x200000            ; 021032D8 020610e3
	beq      .loc_02103384            ; 021032DC 2800000a
	mov      r1, r7                   ; 021032E0 0710a0e1
	mov      r0, #1                   ; 021032E4 0100a0e3
	mov      r2, #0xb                 ; 021032E8 0b20a0e3
	bl       Sub_0210416C             ; 021032EC 9e0300eb
	mov      r0, #0xb4                ; 021032F0 b400a0e3
	strh     r0, [r4, #0x38]          ; 021032F4 b803c4e1
	mov      r0, #0x334               ; 021032F8 cd0fa0e3
	b        .loc_02102FB0            ; 021032FC 2bffffea
.loc_02103300:
	ldrsh    r0, [r4, #0x38]          ; 02103300 f803d4e1
	sub      r0, r0, #1               ; 02103304 010040e2
	strh     r0, [r4, #0x38]          ; 02103308 b803c4e1
	ldrsh    r0, [r4, #0x38]          ; 0210330C f803d4e1
	cmp      r0, #0                   ; 02103310 000050e3
	bgt      .loc_02103384            ; 02103314 1a0000ca
	bl       Thunk_021041E8           ; 02103318 b20300eb
	str      r8, [r4, #0x30]          ; 0210331C 308084e5
	b        .loc_02102F4C            ; 02103320 09ffffea
.loc_02103324:
	mov      r1, r7                   ; 02103324 0710a0e1
	ldr      r0, [pc, #0xa8]          ; 02103328 a8009fe5
	ldr      r3, [pc, #0x84]          ; 0210332C 84309fe5
	mov      r2, r1                   ; 02103330 0120a0e1
	str      r6, [sp]                 ; 02103334 00608de5
	bl       Sub_02103F4C             ; 02103338 030300eb
	ldrsh    r0, [r4, #0x3a]          ; 0210333C fa03d4e1
	cmp      r0, r5                   ; 02103340 050050e1
	bne      .loc_02103384            ; 02103344 0e00001a
	ldr      r0, [r4, #0x34]          ; 02103348 340094e5
	tst      r0, #0x800000            ; 0210334C 020510e3
.loc_02103350:
	movne    r0, #0x7d0               ; 02103350 7d0ea013
.loc_02103354:
	strne    r0, [r4, #0x30]          ; 02103354 30008415
	b        .loc_02103384            ; 02103358 090000ea
.loc_0210335C:
	bl       Thunk_021041E8           ; 0210335C a10300eb
	bl       Sub_0209AB68             ; 02103360 005efeeb
	cmp      r0, #1                   ; 02103364 010050e3
	streq    r6, [r4, #0x30]          ; 02103368 30608405
	beq      .loc_02103384            ; 0210336C 0400000a
	bl       Thunk_0209AB34           ; 02103370 ef5dfeeb
	b        .loc_02103384            ; 02103374 020000ea
.loc_02103378:
	str      r5, [r4, #0x30]          ; 02103378 305084e5
	bl       Sub_021033DC             ; 0210337C 160000eb
	bl       Thunk_02103418           ; 02103380 240000eb
.loc_02103384:
	bl       Sub_02103530             ; 02103384 690000eb
	add      sp, sp, #0x10            ; 02103388 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0210338C f081bde8
	.word    0x0223BAC4          ; 02103390
	.word    0x00002710          ; 02103394
	.word    0x0223BA88          ; 02103398
	.word    0x0000019A          ; 0210339C
	.word    0x00000262          ; 021033A0
	.word    0x00000276          ; 021033A4
	.word    0x0000029E          ; 021033A8
	.word    0x0000033E          ; 021033AC
	.word    0x000007D5          ; 021033B0
	.word    0x00000BB8          ; 021033B4
	.word    0x0223BAC2          ; 021033B8
	.word    0x00000E74          ; 021033BC
	.word    0x00000C1C          ; 021033C0
	.word    0x0223BAD0          ; 021033C4
	.word    0x0223BAD8          ; 021033C8
	.word    0x00000D48          ; 021033CC
	.word    0x0000032A          ; 021033D0
	.word    0x00000CE4          ; 021033D4
	.word    0x00000DAC          ; 021033D8


Sub_021033DC::
; General logic (not yet identified)
; arm at 0x021033DC, 0x28 bytes
; calls: Sub_020BBAA8, Sub_020C8314
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021033DC 38402de9
	mov      r5, #1                   ; 021033E0 0150a0e3
	mov      r0, r5                   ; 021033E4 0500a0e1
	bl       Sub_020BBAA8             ; 021033E8 aee1feeb
	mov      r4, r0                   ; 021033EC 0040a0e1
	bl       Sub_020C8314             ; 021033F0 c713ffeb
	ldr      r0, [r4, #0x8c]          ; 021033F4 8c0094e5
	sub      r1, r5, #2               ; 021033F8 021045e2
	str      r1, [r0, #0x1d8]         ; 021033FC d81180e5
	pop      {r3, r4, r5, pc}         ; 02103400 3880bde8


Sub_02103404::
; Leaf function (calls nothing)
; arm at 0x02103404, 0x14 bytes
; called from 1 known site(s)
	.arm
	mvn      r0, #0                   ; 02103404 0000e0e3
	; func pointer
	ldr      ip, [pc, #4]             ; 02103408 04c09fe5
	mov      r1, r0                   ; 0210340C 0010a0e1
	bx       ip                       ; 02103410 1cff2fe1
	; func pointer -> Sub_02104084
	.word    0x02104084          ; 02103414


Thunk_02103418::
; Thunk/veneer: forwards control to another routine
; arm at 0x02103418, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02103418 00c09fe5
	bx       ip                       ; 0210341C 1cff2fe1
	; func pointer -> Thunk_021040B8
	.word    0x021040B8          ; 02103420


Sub_02103424::
; Leaf function (calls nothing)
; arm at 0x02103424, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 02103424 18009fe5
	ldr      r0, [r0, #0x34]          ; 02103428 340090e5
	tst      r0, #2                   ; 0210342C 020010e3
	movne    r0, #1                   ; 02103430 0100a013
	moveq    r0, #0                   ; 02103434 0000a003
	lsl      r0, r0, #0x10            ; 02103438 0008a0e1
	asr      r0, r0, #0x10            ; 0210343C 4008a0e1
	bx       lr                       ; 02103440 1eff2fe1
	.word    0x0223BA88          ; 02103444


Thunk_02103448::
; Thunk/veneer: forwards control to another routine
; arm at 0x02103448, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02103448 04009fe5
	ldr      r0, [r0, #0x20]          ; 0210344C 200090e5
	bx       lr                       ; 02103450 1eff2fe1
	.word    0x0223BA88          ; 02103454


Thunk_02103458::
; Thunk/veneer: forwards control to another routine
; arm at 0x02103458, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 02103458 04109fe5
	str      r0, [r1, #0x24]          ; 0210345C 240081e5
	bx       lr                       ; 02103460 1eff2fe1
	.word    0x0223BA88          ; 02103464


Sub_02103468::
; General logic (not yet identified)
; arm at 0x02103468, 0x88 bytes
; calls: Sub_020AE918, Sub_020AEC58, Sub_020AED28, Sub_020AE224, MiCpuCopy8, DigimonUidGenerate, Sub_020AD7C8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02103468 70402de9
	ldr      r4, [pc, #0x78]          ; 0210346C 78409fe5
	mvn      r5, #0                   ; 02103470 0050e0e3
	ldr      r6, [r4, #0x20]          ; 02103474 206094e5
	mov      r0, r5                   ; 02103478 0500a0e1
	ldr      r1, [r6, #0x24]          ; 0210347C 241096e5
	orr      r1, r1, #4               ; 02103480 041081e3
	str      r1, [r6, #0x24]          ; 02103484 241086e5
	strh     r5, [r6, #0x4e]          ; 02103488 be54c6e1
	strh     r5, [r6, #0x50]          ; 0210348C b055c6e1
	ldm      r6, {r1, r2}             ; 02103490 060096e8
	bl       Sub_020AE918             ; 02103494 1fadfeeb
	ldm      r6, {r0, r1}             ; 02103498 030096e8
	bl       Sub_020AEC58             ; 0210349C edadfeeb
	ldm      r6, {r0, r1}             ; 021034A0 030096e8
	bl       Sub_020AED28             ; 021034A4 1faefeeb
	bl       Sub_020AE224             ; 021034A8 5dabfeeb
	ldr      r6, [r4, #0x24]          ; 021034AC 246094e5
	mov      r4, r0                   ; 021034B0 0040a0e1
	mov      r0, r6                   ; 021034B4 0600a0e1
	mov      r1, r4                   ; 021034B8 0410a0e1
	mov      r2, #0x78                ; 021034BC 7820a0e3
	bl       MiCpuCopy8               ; 021034C0 0e13fceb
	ldr      r0, [r4, #0x24]          ; 021034C4 240094e5
	orr      r0, r0, #8               ; 021034C8 080080e3
	str      r0, [r4, #0x24]          ; 021034CC 240084e5
	bl       DigimonUidGenerate       ; 021034D0 a1a7feeb
	stm      r4, {r0, r1}             ; 021034D4 030084e8
	strh     r5, [r4, #0x4e]          ; 021034D8 be54c4e1
	strh     r5, [r4, #0x50]          ; 021034DC b055c4e1
	ldrsh    r0, [r6, #0xc]           ; 021034E0 fc00d6e1
	bl       Sub_020AD7C8             ; 021034E4 b7a8feeb
	pop      {r4, r5, r6, pc}         ; 021034E8 7080bde8
	.word    0x0223BA88          ; 021034EC


Sub_021034F0::
; Leaf function (calls nothing)
; arm at 0x021034F0, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 021034F0 1c009fe5
	ldr      r0, [r0, #0x34]          ; 021034F4 340090e5
	tst      r0, #8                   ; 021034F8 080010e3
	movne    r0, #1                   ; 021034FC 0100a013
	bxne     lr                       ; 02103500 1eff2f11
	tst      r0, #0x10                ; 02103504 100010e3
	movne    r0, #2                   ; 02103508 0200a013
	moveq    r0, #0                   ; 0210350C 0000a003
	bx       lr                       ; 02103510 1eff2fe1
	.word    0x0223BA88          ; 02103514


Sub_02103518::
; Leaf function (calls nothing)
; arm at 0x02103518, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02103518 0c009fe5
	ldr      r1, [r0, #0x34]          ; 0210351C 341090e5
	orr      r1, r1, #1               ; 02103520 011081e3
	str      r1, [r0, #0x34]          ; 02103524 341080e5
	bx       lr                       ; 02103528 1eff2fe1
	.word    0x0223BA88          ; 0210352C


Sub_02103530::
; Leaf function (calls nothing)
; arm at 0x02103530, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02103530 20009fe5
	ldr      r2, [r0, #0x34]          ; 02103534 342090e5
	tst      r2, #0x40                ; 02103538 400012e3
	bxeq     lr                       ; 0210353C 1eff2f01
	tst      r2, #0x20000             ; 02103540 020812e3
	moveq    r1, #0x320               ; 02103544 321ea003
	streq    r1, [r0, #0x30]          ; 02103548 30108005
	orreq    r1, r2, #0x20000         ; 0210354C 02188203
	streq    r1, [r0, #0x34]          ; 02103550 34108005
	bx       lr                       ; 02103554 1eff2fe1
	.word    0x0223BA88          ; 02103558


Sub_0210355C::
; General logic (not yet identified)
; arm at 0x0210355C, 0x30 bytes
; calls: Sub_020A513C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0210355C 08402de9
	ldr      r1, [pc, #0x20]          ; 02103560 20109fe5
	mov      r0, #0                   ; 02103564 0000a0e3
	ldr      r1, [r1, #0x20]          ; 02103568 201091e5
	add      r1, r1, #0xe             ; 0210356C 0e1081e2
	bl       Sub_020A513C             ; 02103570 f186feeb
	bl       #0x226afd0               ; 02103574 959e05eb
	mov      r1, r0                   ; 02103578 0010a0e1
	mov      r0, #1                   ; 0210357C 0100a0e3
	bl       Sub_020A513C             ; 02103580 ed86feeb
	pop      {r3, pc}                 ; 02103584 0880bde8
	.word    0x0223BA88          ; 02103588


Sub_0210358C::
; General logic (not yet identified)
; arm at 0x0210358C, 0x20 bytes
; calls: Sub_020BBAA8, Sub_020C8314
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0210358C 08402de9
	mov      r0, #1                   ; 02103590 0100a0e3
	bl       Sub_020BBAA8             ; 02103594 43e1feeb
	ldr      r0, [r0, #0x8c]          ; 02103598 8c0090e5
	mov      r1, #0x63                ; 0210359C 6310a0e3
	str      r1, [r0, #0x1d8]         ; 021035A0 d81180e5
	bl       Sub_020C8314             ; 021035A4 5a13ffeb
	pop      {r3, pc}                 ; 021035A8 0880bde8


Sub_021035AC::
; General logic (not yet identified)
; arm at 0x021035AC, 0x70 bytes
; calls: TaskCreate, Sub_0210361C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021035AC 38402de9
	mov      r5, r0                   ; 021035B0 0050a0e1
	mov      r4, r1                   ; 021035B4 0140a0e1
	; func pointer
	ldr      r0, [pc, #0x34]          ; 021035B8 34009fe5
	mov      r1, #0x200               ; 021035BC 021ca0e3
	bl       TaskCreate               ; 021035C0 99d6fdeb
	; ptr 0x02103818
	ldr      r2, [pc, #0x2c]          ; 021035C4 2c209fe5
	ldr      r1, [pc, #0x2c]          ; 021035C8 2c109fe5
	str      r2, [r0, #0x10]          ; 021035CC 102080e5
	ldr      r2, [r0, #0x14]          ; 021035D0 142090e5
	mov      r0, #0                   ; 021035D4 0000a0e3
	str      r2, [r1]                 ; 021035D8 002081e5
	str      r5, [r1, #0x1c]          ; 021035DC 1c5081e5
	str      r4, [r1, #0x20]          ; 021035E0 204081e5
	str      r5, [r1, #0x24]          ; 021035E4 245081e5
	str      r4, [r1, #0x28]          ; 021035E8 284081e5
	bl       Sub_0210361C             ; 021035EC 0a0000eb
	pop      {r3, r4, r5, pc}         ; 021035F0 3880bde8
	; func pointer -> Sub_021037DC
	.word    0x021037DC          ; 021035F4
	.word    0x02103818          ; 021035F8
	.word    0x0223BAE0          ; 021035FC
	.word    0xE59F0010          ; 02103600
	.word    0xE5900000          ; 02103604
	.word    0xE3500000          ; 02103608
	.word    0x03A00001          ; 0210360C
	.word    0x13A00000          ; 02103610
	.word    0xE12FFF1E          ; 02103614
	.word    0x0223BAE0          ; 02103618


Sub_0210361C::
; Contains a loop
; arm at 0x0210361C, 0x1C0 bytes
; calls: Sub_020BAAD0, Sub_020BAA78
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0210361C f04f2de9
	sub      sp, sp, #0xcc            ; 02103620 ccd04de2
	ldr      r1, [pc, #0x170]         ; 02103624 70119fe5
	mov      r0, #0                   ; 02103628 0000a0e3
	strh     r0, [r1, #0xc]           ; 0210362C bc00c1e1
	strh     r0, [r1, #0xe]           ; 02103630 be00c1e1
	sub      r2, r0, #2               ; 02103634 022040e2
	str      r2, [r1, #4]             ; 02103638 042081e5
	str      r2, [r1, #8]             ; 0210363C 082081e5
	sub      lr, r0, #1               ; 02103640 01e040e2
	strh     lr, [r1, #0x10]          ; 02103644 b0e1c1e1
	strh     lr, [r1, #0x12]          ; 02103648 b2e1c1e1
	ldr      lr, [pc, #0x14c]         ; 0210364C 4ce19fe5
	ldr      r8, [pc, #0x14c]         ; 02103650 4c819fe5
	strh     lr, [r1, #0x14]          ; 02103654 b4e1c1e1
	strh     lr, [r1, #0x16]          ; 02103658 b6e1c1e1
	ldr      r7, [pc, #0x144]         ; 0210365C 44719fe5
	ldr      r6, [pc, #0x144]         ; 02103660 44619fe5
	ldr      r5, [pc, #0x144]         ; 02103664 44519fe5
	ldr      r3, [pc, #0x144]         ; 02103668 44319fe5
	ldr      r2, [pc, #0x144]         ; 0210366C 44219fe5
	ldr      fp, [pc, #0x144]         ; 02103670 44b19fe5
	mov      ip, #1                   ; 02103674 01c0a0e3
	mov      sl, #2                   ; 02103678 02a0a0e3
	mov      sb, #0x56                ; 0210367C 5690a0e3
	strh     r0, [r1, #0x18]          ; 02103680 b801c1e1
	str      r5, [sp, #0x88]          ; 02103684 88508de5
	sub      r4, sp, #0xc             ; 02103688 0c404de2
	str      ip, [sp, #0x60]          ; 0210368C 60c08de5
	add      lr, sp, #0x60            ; 02103690 60e08de2
	mov      ip, r4                   ; 02103694 04c0a0e1
	strh     r0, [r1, #0x1a]          ; 02103698 ba01c1e1
	str      sl, [sp, #0x64]          ; 0210369C 64a08de5
	str      r0, [sp, #0x68]          ; 021036A0 68008de5
	str      r0, [sp, #0x6c]          ; 021036A4 6c008de5
	str      r0, [sp, #0x70]          ; 021036A8 70008de5
	str      sb, [sp, #0x74]          ; 021036AC 74908de5
	strh     r0, [sp, #0x78]          ; 021036B0 b807cde1
	strh     r0, [sp, #0x7a]          ; 021036B4 ba07cde1
	str      r8, [sp, #0x7c]          ; 021036B8 7c808de5
	str      r7, [sp, #0x80]          ; 021036BC 80708de5
	str      r6, [sp, #0x84]          ; 021036C0 84608de5
	str      r3, [sp, #0x8c]          ; 021036C4 8c308de5
	str      r2, [sp, #0xa0]          ; 021036C8 a0208de5
	str      fp, [sp, #0xa4]          ; 021036CC a4b08de5
	mov      r5, #6                   ; 021036D0 0650a0e3
.loc_021036D4:
	ldm      lr!, {r0, r1, r2, r3}    ; 021036D4 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 021036D8 0f00ace8
	subs     r5, r5, #1               ; 021036DC 015055e2
	bne      .loc_021036D4            ; 021036E0 fbffff1a
	mov      r5, #0                   ; 021036E4 0050a0e3
	ldm      lr, {r0, r1, r2}         ; 021036E8 07009ee8
	stm      ip, {r0, r1, r2}         ; 021036EC 07008ce8
	mov      r0, r5                   ; 021036F0 0500a0e1
	ldm      r4, {r1, r2, r3}         ; 021036F4 0e0094e8
	bl       Sub_020BAAD0             ; 021036F8 f4dcfeeb
	ldr      sl, [pc, #0xbc]          ; 021036FC bca09fe5
	ldr      sb, [pc, #0xbc]          ; 02103700 bc909fe5
	ldr      r4, [pc, #0xbc]          ; 02103704 bc409fe5
	ldr      r3, [pc, #0xbc]          ; 02103708 bc309fe5
	ldr      r2, [pc, #0xbc]          ; 0210370C bc209fe5
	ldr      r1, [pc, #0xbc]          ; 02103710 bc109fe5
	ldr      r0, [pc, #0xbc]          ; 02103714 bc009fe5
	mov      r7, #2                   ; 02103718 0270a0e3
	mov      r6, #0x57                ; 0210371C 5760a0e3
	str      r7, [sp, #0x64]          ; 02103720 64708de5
	str      r4, [sp, #0x84]          ; 02103724 84408de5
	sub      r8, sp, #0xc             ; 02103728 0c804de2
	str      r6, [sp, #0x74]          ; 0210372C 74608de5
	add      r7, sp, #0x60            ; 02103730 60708de2
	mov      r6, r8                   ; 02103734 0860a0e1
	str      sl, [sp, #0x7c]          ; 02103738 7ca08de5
	str      r5, [sp, #0x60]          ; 0210373C 60508de5
	str      r5, [sp, #0x68]          ; 02103740 68508de5
	str      r5, [sp, #0x6c]          ; 02103744 6c508de5
	str      r5, [sp, #0x70]          ; 02103748 70508de5
	strh     r5, [sp, #0x78]          ; 0210374C b857cde1
	strh     r5, [sp, #0x7a]          ; 02103750 ba57cde1
	str      sb, [sp, #0x80]          ; 02103754 80908de5
	str      r3, [sp, #0x88]          ; 02103758 88308de5
	str      r2, [sp, #0x8c]          ; 0210375C 8c208de5
	str      r1, [sp, #0xa0]          ; 02103760 a0108de5
	str      r0, [sp, #0xa4]          ; 02103764 a4008de5
	mov      r4, #6                   ; 02103768 0640a0e3
.loc_0210376C:
	ldm      r7!, {r0, r1, r2, r3}    ; 0210376C 0f00b7e8
	stm      r6!, {r0, r1, r2, r3}    ; 02103770 0f00a6e8
	subs     r4, r4, #1               ; 02103774 014054e2
	bne      .loc_0210376C            ; 02103778 fbffff1a
	ldm      r7, {r0, r1, r2}         ; 0210377C 070097e8
	stm      r6, {r0, r1, r2}         ; 02103780 070086e8
	mov      r0, #1                   ; 02103784 0100a0e3
	ldm      r8, {r1, r2, r3}         ; 02103788 0e0098e8
	bl       Sub_020BAAD0             ; 0210378C cfdcfeeb
	bl       Sub_020BAA78             ; 02103790 b8dcfeeb
	add      sp, sp, #0xcc            ; 02103794 ccd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02103798 f08fbde8
	.word    0x0223BAE0          ; 0210379C
	.word    0x00002009          ; 021037A0
	.word    0x0223BAE4          ; 021037A4
	.word    0x0223BAF4          ; 021037A8
	.word    0x0223BAEC          ; 021037AC
	.word    0x0223BAF0          ; 021037B0
	.word    0x0223BAF8          ; 021037B4
	.word    0x0223BAFC          ; 021037B8
	.word    0x0223BB00          ; 021037BC
	.word    0x0223BAE8          ; 021037C0
	.word    0x0223BAF6          ; 021037C4
	.word    0x0223BAEE          ; 021037C8
	.word    0x0223BAF2          ; 021037CC
	.word    0x0223BAFA          ; 021037D0
	.word    0x0223BB04          ; 021037D4
	.word    0x0223BB08          ; 021037D8


Sub_021037DC::
; General logic (not yet identified)
; arm at 0x021037DC, 0x50 bytes
; calls: Sub_020BAAB4, TaskFindById, Sub_02079118, TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 021037DC 08402de9
	bl       Sub_020BAAB4             ; 021037E0 b3dcfeeb
	cmp      r0, #1                   ; 021037E4 010050e3
	popne    {r3, pc}                 ; 021037E8 0880bd18
	ldr      r0, [pc, #0x20]          ; 021037EC 20009fe5
	ldr      r0, [r0]                 ; 021037F0 000090e5
	cmp      r0, #0                   ; 021037F4 000050e3
	beq      .loc_02103808            ; 021037F8 0200000a
	bl       TaskFindById             ; 021037FC 56d6fdeb
	bl       Sub_02079118             ; 02103800 44d6fdeb
	pop      {r3, pc}                 ; 02103804 0880bde8
.loc_02103808:
	bl       TaskGetCurrent           ; 02103808 4cd6fdeb
	bl       Sub_02079118             ; 0210380C 41d6fdeb
	pop      {r3, pc}                 ; 02103810 0880bde8
	.word    0x0223BAE0          ; 02103814
	.word    0xE59F0008          ; 02103818
	.word    0xE3A01000          ; 0210381C
	.word    0xE5801000          ; 02103820
	.word    0xE12FFF1E          ; 02103824
	.word    0x0223BAE0          ; 02103828


Sub_0210382C::
; General logic (not yet identified)
; arm at 0x0210382C, 0x110 bytes
; calls: Sub_02111784, Sub_020C7E50, UiObjSlotsResetOrFree, Thunk_02111798, Sub_020C6D20, Sub_021117A8, ObjDestroy, Sub_020B806C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0210382C 70402de9
	mov      r4, r0                   ; 02103830 0040a0e1
	ldr      r0, [r4, #0x34]          ; 02103834 340094e5
	mov      r6, #0                   ; 02103838 0060a0e3
	cmp      r0, #0x60                ; 0210383C 600050e3
	ldreq    r1, [r4, #0x8c]          ; 02103840 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 02103844 d4019105
	orreq    r0, r0, #1               ; 02103848 01008003
	streq    r0, [r1, #0x1d4]         ; 0210384C d4018105
	ldr      r0, [r4, #0x34]          ; 02103850 340094e5
	cmp      r0, #0x62                ; 02103854 620050e3
	ldreq    r1, [r4, #0x8c]          ; 02103858 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 0210385C d4019105
	orreq    r0, r0, #2               ; 02103860 02008003
	streq    r0, [r1, #0x1d4]         ; 02103864 d4018105
	ldr      r0, [r4, #0x34]          ; 02103868 340094e5
	cmp      r0, #0x64                ; 0210386C 640050e3
	ldreq    r1, [r4, #0x8c]          ; 02103870 8c109405
	ldreq    r0, [r1, #0x1d4]         ; 02103874 d4019105
	orreq    r0, r0, #4               ; 02103878 04008003
	streq    r0, [r1, #0x1d4]         ; 0210387C d4018105
	mov      r0, r6                   ; 02103880 0600a0e1
	bl       Sub_02111784             ; 02103884 be3700eb
	mov      r5, #1                   ; 02103888 0150a0e3
	mov      r1, r0                   ; 0210388C 0010a0e1
	mov      r0, r4                   ; 02103890 0400a0e1
	mov      r2, r5                   ; 02103894 0520a0e1
	bl       Sub_020C7E50             ; 02103898 6c11ffeb
	mov      r0, r4                   ; 0210389C 0400a0e1
	mov      r1, r6                   ; 021038A0 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 021038A4 a80cffeb
	mov      r0, r5                   ; 021038A8 0500a0e1
	bl       Thunk_02111798           ; 021038AC b93700eb
	mov      r1, r0                   ; 021038B0 0010a0e1
	mov      r0, r4                   ; 021038B4 0400a0e1
	mov      r2, r5                   ; 021038B8 0520a0e1
	bl       Sub_020C6D20             ; 021038BC 170dffeb
	ldr      r0, [r4, #0x8c]          ; 021038C0 8c0094e5
	ldr      r0, [r0, #0x1d4]         ; 021038C4 d40190e5
	tst      r0, #1                   ; 021038C8 010010e3
	bne      .loc_021038E4            ; 021038CC 0400001a
	tst      r0, #2                   ; 021038D0 020010e3
	movne    r6, r5                   ; 021038D4 0560a011
	bne      .loc_021038E4            ; 021038D8 0100001a
	tst      r0, #4                   ; 021038DC 040010e3
	movne    r6, #2                   ; 021038E0 0260a013
.loc_021038E4:
	cmp      r6, #0                   ; 021038E4 000056e3
	popeq    {r4, r5, r6, pc}         ; 021038E8 7080bd08
	lsl      r0, r6, #1               ; 021038EC 8600a0e1
	bl       Sub_021117A8             ; 021038F0 ac3700eb
	ldr      r1, [r4, #0x8c]          ; 021038F4 8c1094e5
	mov      r5, r0                   ; 021038F8 0050a0e1
	ldr      r0, [r1, #0x28]          ; 021038FC 280091e5
	bl       ObjDestroy               ; 02103900 2705feeb
	mov      r0, #1                   ; 02103904 0100a0e3
	bl       Thunk_02111798           ; 02103908 a23700eb
	mov      r3, r5                   ; 0210390C 0530a0e1
	ldr      r1, [r4, #0x20]          ; 02103910 201094e5
	ldr      r2, [r4, #0x2c]          ; 02103914 2c2094e5
	lsl      r1, r1, #0x10            ; 02103918 0118a0e1
	asr      r1, r1, #0x10            ; 0210391C 4118a0e1
	lsl      r2, r2, #0x10            ; 02103920 0228a0e1
	asr      r2, r2, #0x10            ; 02103924 4228a0e1
	bl       Sub_020B806C             ; 02103928 cfd1feeb
	ldr      r1, [r4, #0x8c]          ; 0210392C 8c1094e5
	str      r0, [r1, #0x28]          ; 02103930 280081e5
	pop      {r4, r5, r6, pc}         ; 02103934 7080bde8
	.word    0xE12FFF1E          ; 02103938


Sub_0210393C::
; General logic (not yet identified)
; arm at 0x0210393C, 0x28 bytes
; calls: TaskGetCurrent, UiObjSlotsResetOrFree, Sub_020C7EFC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0210393C 38402de9
	bl       TaskGetCurrent           ; 02103940 fed5fdeb
	mov      r4, #1                   ; 02103944 0140a0e3
	mov      r5, r0                   ; 02103948 0050a0e1
	mov      r1, r4                   ; 0210394C 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 02103950 7d0cffeb
	mov      r0, r5                   ; 02103954 0500a0e1
	mov      r1, r4                   ; 02103958 0410a0e1
	bl       Sub_020C7EFC             ; 0210395C 6611ffeb
	pop      {r3, r4, r5, pc}         ; 02103960 3880bde8


Sub_02103964::
; General logic (not yet identified)
; arm at 0x02103964, 0xC0 bytes
; calls: Sub_02111784, Sub_020C7E50, UiObjSlotsResetOrFree, Thunk_02111798, Sub_020C6D20, UiMsgSlotLoad, Sub_020C879C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02103964 f8402de9
	sub      sp, sp, #0x18            ; 02103968 18d04de2
	mov      r6, r0                   ; 0210396C 0060a0e1
	ldr      r0, [r6, #0x34]          ; 02103970 340096e5
	mov      r5, #0                   ; 02103974 0050a0e3
	cmp      r0, #0x61                ; 02103978 610050e3
	ldreq    r1, [r6, #0x8c]          ; 0210397C 8c109605
	ldreq    r0, [r1, #0x1d4]         ; 02103980 d4019105
	orreq    r0, r0, #1               ; 02103984 01008003
	streq    r0, [r1, #0x1d4]         ; 02103988 d4018105
	ldr      r0, [r6, #0x34]          ; 0210398C 340096e5
	cmp      r0, #0x63                ; 02103990 630050e3
	ldreq    r1, [r6, #0x8c]          ; 02103994 8c109605
	ldreq    r0, [r1, #0x1d4]         ; 02103998 d4019105
	orreq    r0, r0, #2               ; 0210399C 02008003
	streq    r0, [r1, #0x1d4]         ; 021039A0 d4018105
	ldr      r0, [r6, #0x34]          ; 021039A4 340096e5
	cmp      r0, #0x65                ; 021039A8 650050e3
	ldreq    r1, [r6, #0x8c]          ; 021039AC 8c109605
	ldreq    r0, [r1, #0x1d4]         ; 021039B0 d4019105
	orreq    r0, r0, #4               ; 021039B4 04008003
	streq    r0, [r1, #0x1d4]         ; 021039B8 d4018105
	mov      r0, r5                   ; 021039BC 0500a0e1
	bl       Sub_02111784             ; 021039C0 6f3700eb
	mov      r4, #1                   ; 021039C4 0140a0e3
	mov      r1, r0                   ; 021039C8 0010a0e1
	mov      r0, r6                   ; 021039CC 0600a0e1
	mov      r2, r4                   ; 021039D0 0420a0e1
	bl       Sub_020C7E50             ; 021039D4 1d11ffeb
	mov      r0, r6                   ; 021039D8 0600a0e1
	mov      r1, r5                   ; 021039DC 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 021039E0 590cffeb
	mov      r0, r5                   ; 021039E4 0500a0e1
	bl       Thunk_02111798           ; 021039E8 6a3700eb
	mov      r1, r0                   ; 021039EC 0010a0e1
	mov      r0, r6                   ; 021039F0 0600a0e1
	mov      r2, r4                   ; 021039F4 0420a0e1
	bl       Sub_020C6D20             ; 021039F8 c80cffeb
	mov      r1, r4                   ; 021039FC 0410a0e1
	mov      r0, r6                   ; 02103A00 0600a0e1
	bl       UiMsgSlotLoad            ; 02103A04 b411ffeb
	mov      r0, r6                   ; 02103A08 0600a0e1
	bl       Sub_020C879C             ; 02103A0C 6213ffeb
	ldr      r0, [r6, #0x8c]          ; 02103A10 8c0096e5
	ldr      r0, [r0, #0x1d4]         ; 02103A14 d40190e5
	tst      r0, #1                   ; 02103A18 010010e3
	beq      .loc_02103AF0            ; 02103A1C 3300000a
	add      r7, sp, #8               ; 02103A20 08708de2


Sub_02103A24::
; General logic (not yet identified)
; arm at 0x02103A24, 0xD8 bytes
; calls: Sub_021117A8, UiMsgSlotGetString, Sub_02103A24, Sub_020A513C, MsgExpandEscapes, Sub_020C65D0, ObjFlagsSet
; called from 1 known site(s)
	.arm
	add      r0, r5, #3               ; 02103A24 030085e2
	lsl      r0, r0, #1               ; 02103A28 8000a0e1
	bl       Sub_021117A8             ; 02103A2C 5d3700eb
	mov      r2, r0                   ; 02103A30 0020a0e1
	mov      r0, r6                   ; 02103A34 0600a0e1
	mov      r1, r4                   ; 02103A38 0410a0e1
	bl       UiMsgSlotGetString       ; 02103A3C c011ffeb
	add      r1, r5, #1               ; 02103A40 011085e2
	lsl      r1, r1, #0x10            ; 02103A44 0118a0e1
	str      r0, [r7, r5, lsl #2]     ; 02103A48 050187e7
	asr      r5, r1, #0x10            ; 02103A4C 4158a0e1
	cmp      r5, #3                   ; 02103A50 030055e3
	blt      Sub_02103A24             ; 02103A54 f2ffffba
	ldr      r1, [r6, #0x60]          ; 02103A58 601096e5
	mov      r0, #0                   ; 02103A5C 0000a0e3
	ldr      r1, [r1]                 ; 02103A60 001091e5
	add      r1, r1, #0xe             ; 02103A64 0e1081e2
	bl       Sub_020A513C             ; 02103A68 b385feeb
	ldr      r1, [r6, #0x64]          ; 02103A6C 641096e5
	mov      r0, r4                   ; 02103A70 0400a0e1
	ldr      r1, [r1]                 ; 02103A74 001091e5
	add      r1, r1, #0xe             ; 02103A78 0e1081e2
	bl       Sub_020A513C             ; 02103A7C ae85feeb
	ldr      r1, [r6, #0x8c]          ; 02103A80 8c1096e5
	mov      r5, #0x80                ; 02103A84 8050a0e3
	ldr      r0, [sp, #8]             ; 02103A88 08009de5
	ldr      r1, [r1, #0x224]         ; 02103A8C 241291e5
	mov      r2, r5                   ; 02103A90 0520a0e1
	bl       MsgExpandEscapes         ; 02103A94 a983feeb
	ldr      r2, [r6, #0x8c]          ; 02103A98 8c2096e5
	sub      r1, r5, #0x81            ; 02103A9C 811045e2
	ldr      r2, [r2, #0x224]         ; 02103AA0 242292e5
	mov      r5, #2                   ; 02103AA4 0250a0e3
	str      r2, [sp, #8]             ; 02103AA8 08208de5
	str      r4, [sp]                 ; 02103AAC 00408de5
	str      r1, [sp, #4]             ; 02103AB0 04108de5
	ldr      r2, [sp, #8]             ; 02103AB4 08209de5
	mov      r0, r6                   ; 02103AB8 0600a0e1
	mov      r1, r5                   ; 02103ABC 0510a0e1
	add      r3, sp, #0xc             ; 02103AC0 0c308de2
	bl       Sub_020C65D0             ; 02103AC4 c10affeb
	ldr      r2, [r6, #0x8c]          ; 02103AC8 8c2096e5
	mov      r1, r5                   ; 02103ACC 0510a0e1
	ldr      r0, [r2, #0x1d4]         ; 02103AD0 d40192e5
	orr      r0, r0, #0x10            ; 02103AD4 100080e3
	str      r0, [r2, #0x1d4]         ; 02103AD8 d40182e5
	ldr      r0, [r6, #0x8c]          ; 02103ADC 8c0096e5
	ldr      r0, [r0, #0x28]          ; 02103AE0 280090e5
	bl       ObjFlagsSet              ; 02103AE4 6605feeb
	add      sp, sp, #0x18            ; 02103AE8 18d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02103AEC f880bde8
.loc_02103AF0:
	tst      r0, #2                   ; 02103AF0 020010e3
	beq      .loc_02103BB4            ; 02103AF4 2e00000a
	add      r7, sp, #8               ; 02103AF8 08708de2


Sub_02103AFC::
; General logic (not yet identified)
; arm at 0x02103AFC, 0xC8 bytes
; calls: Sub_021117A8, UiMsgSlotGetString, Sub_02103AFC, Sub_020A513C, MsgExpandEscapes, Sub_020C65D0, ObjFlagsSet
; called from 1 known site(s)
	.arm
	add      r0, r5, #9               ; 02103AFC 090085e2
	lsl      r0, r0, #1               ; 02103B00 8000a0e1
	bl       Sub_021117A8             ; 02103B04 273700eb
	mov      r2, r0                   ; 02103B08 0020a0e1
	mov      r0, r6                   ; 02103B0C 0600a0e1
	mov      r1, r4                   ; 02103B10 0410a0e1
	bl       UiMsgSlotGetString       ; 02103B14 8a11ffeb
	add      r1, r5, #1               ; 02103B18 011085e2
	lsl      r1, r1, #0x10            ; 02103B1C 0118a0e1
	str      r0, [r7, r5, lsl #2]     ; 02103B20 050187e7
	asr      r5, r1, #0x10            ; 02103B24 4158a0e1
	cmp      r5, #3                   ; 02103B28 030055e3
	blt      Sub_02103AFC             ; 02103B2C f2ffffba
	ldr      r1, [r6, #0x60]          ; 02103B30 601096e5
	mov      r0, #0                   ; 02103B34 0000a0e3
	ldr      r1, [r1]                 ; 02103B38 001091e5
	add      r1, r1, #0xe             ; 02103B3C 0e1081e2
	bl       Sub_020A513C             ; 02103B40 7d85feeb
	ldr      r1, [r6, #0x8c]          ; 02103B44 8c1096e5
	mov      r7, #0x80                ; 02103B48 8070a0e3
	ldr      r0, [sp, #8]             ; 02103B4C 08009de5
	ldr      r1, [r1, #0x224]         ; 02103B50 241291e5
	mov      r2, r7                   ; 02103B54 0720a0e1
	bl       MsgExpandEscapes         ; 02103B58 7883feeb
	ldr      r0, [r6, #0x8c]          ; 02103B5C 8c0096e5
	mov      r5, #2                   ; 02103B60 0250a0e3
	ldr      r1, [r0, #0x224]         ; 02103B64 241290e5
	sub      r0, r7, #0x81            ; 02103B68 810047e2
	str      r1, [sp, #8]             ; 02103B6C 08108de5
	str      r4, [sp]                 ; 02103B70 00408de5
	str      r0, [sp, #4]             ; 02103B74 04008de5
	ldr      r2, [sp, #8]             ; 02103B78 08209de5
	add      r3, sp, #0xc             ; 02103B7C 0c308de2
	mov      r0, r6                   ; 02103B80 0600a0e1
	mov      r1, r5                   ; 02103B84 0510a0e1
	bl       Sub_020C65D0             ; 02103B88 900affeb
	ldr      r2, [r6, #0x8c]          ; 02103B8C 8c2096e5
	mov      r1, r5                   ; 02103B90 0510a0e1
	ldr      r0, [r2, #0x1d4]         ; 02103B94 d40192e5
	orr      r0, r0, #0x10            ; 02103B98 100080e3
	str      r0, [r2, #0x1d4]         ; 02103B9C d40182e5
	ldr      r0, [r6, #0x8c]          ; 02103BA0 8c0096e5
	ldr      r0, [r0, #0x28]          ; 02103BA4 280090e5
	bl       ObjFlagsSet              ; 02103BA8 3505feeb
	add      sp, sp, #0x18            ; 02103BAC 18d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02103BB0 f880bde8
.loc_02103BB4:
	tst      r0, #4                   ; 02103BB4 040010e3
	addeq    sp, sp, #0x18            ; 02103BB8 18d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 02103BBC f880bd08
	add      r7, sp, #8               ; 02103BC0 08708de2


Sub_02103BC4::
; General logic (not yet identified)
; arm at 0x02103BC4, 0xC8 bytes
; calls: Sub_021117A8, UiMsgSlotGetString, Sub_02103BC4, Sub_020A513C, MsgExpandEscapes, Sub_020C65D0, ObjFlagsSet
; called from 1 known site(s)
	.arm
	add      r0, r5, #0xc             ; 02103BC4 0c0085e2
	lsl      r0, r0, #1               ; 02103BC8 8000a0e1
	bl       Sub_021117A8             ; 02103BCC f53600eb
	mov      r2, r0                   ; 02103BD0 0020a0e1
	mov      r0, r6                   ; 02103BD4 0600a0e1
	mov      r1, r4                   ; 02103BD8 0410a0e1
	bl       UiMsgSlotGetString       ; 02103BDC 5811ffeb
	add      r1, r5, #1               ; 02103BE0 011085e2
	lsl      r1, r1, #0x10            ; 02103BE4 0118a0e1
	str      r0, [r7, r5, lsl #2]     ; 02103BE8 050187e7
	asr      r5, r1, #0x10            ; 02103BEC 4158a0e1
	cmp      r5, #3                   ; 02103BF0 030055e3
	blt      Sub_02103BC4             ; 02103BF4 f2ffffba
	ldr      r1, [r6, #0x64]          ; 02103BF8 641096e5
	mov      r0, #0                   ; 02103BFC 0000a0e3
	ldr      r1, [r1]                 ; 02103C00 001091e5
	add      r1, r1, #0xe             ; 02103C04 0e1081e2
	bl       Sub_020A513C             ; 02103C08 4b85feeb
	bl       #0x226afd0               ; 02103C0C ef9c05eb
	mov      r1, r0                   ; 02103C10 0010a0e1
	mov      r0, r4                   ; 02103C14 0400a0e1
	bl       Sub_020A513C             ; 02103C18 4785feeb
	ldr      r1, [r6, #0x8c]          ; 02103C1C 8c1096e5
	mov      r5, #0x80                ; 02103C20 8050a0e3
	ldr      r0, [sp, #8]             ; 02103C24 08009de5
	ldr      r1, [r1, #0x224]         ; 02103C28 241291e5
	mov      r2, r5                   ; 02103C2C 0520a0e1
	bl       MsgExpandEscapes         ; 02103C30 4283feeb
	ldr      r2, [r6, #0x8c]          ; 02103C34 8c2096e5
	sub      r1, r5, #0x81            ; 02103C38 811045e2
	ldr      r2, [r2, #0x224]         ; 02103C3C 242292e5
	mov      r5, #2                   ; 02103C40 0250a0e3
	str      r2, [sp, #8]             ; 02103C44 08208de5
	str      r4, [sp]                 ; 02103C48 00408de5
	str      r1, [sp, #4]             ; 02103C4C 04108de5
	ldr      r2, [sp, #8]             ; 02103C50 08209de5
	mov      r0, r6                   ; 02103C54 0600a0e1
	mov      r1, r5                   ; 02103C58 0510a0e1
	add      r3, sp, #0xc             ; 02103C5C 0c308de2
	bl       Sub_020C65D0             ; 02103C60 5a0affeb
	ldr      r2, [r6, #0x8c]          ; 02103C64 8c2096e5
	mov      r1, r5                   ; 02103C68 0510a0e1
	ldr      r0, [r2, #0x1d4]         ; 02103C6C d40192e5
	orr      r0, r0, #0x10            ; 02103C70 100080e3
	str      r0, [r2, #0x1d4]         ; 02103C74 d40182e5
	ldr      r0, [r6, #0x8c]          ; 02103C78 8c0096e5
	ldr      r0, [r0, #0x28]          ; 02103C7C 280090e5
	bl       ObjFlagsSet              ; 02103C80 ff04feeb
	add      sp, sp, #0x18            ; 02103C84 18d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02103C88 f880bde8


Sub_02103C8C::
; General logic (not yet identified)
; arm at 0x02103C8C, 0x10 bytes
; calls: TaskGetCurrent, Sub_02103CD0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02103C8C 08402de9
	bl       TaskGetCurrent           ; 02103C90 2ad5fdeb
	bl       Sub_02103CD0             ; 02103C94 0d0000eb
	pop      {r3, pc}                 ; 02103C98 0880bde8


Sub_02103C9C::
; General logic (not yet identified)
; arm at 0x02103C9C, 0x34 bytes
; calls: TaskGetCurrent, UiObjSlotsResetOrFree, Sub_020C7EFC, UiMsgSlotFree
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02103C9C 38402de9
	bl       TaskGetCurrent           ; 02103CA0 26d5fdeb
	mov      r4, #1                   ; 02103CA4 0140a0e3
	mov      r5, r0                   ; 02103CA8 0050a0e1
	mov      r1, r4                   ; 02103CAC 0410a0e1
	bl       UiObjSlotsResetOrFree    ; 02103CB0 a50bffeb
	mov      r0, r5                   ; 02103CB4 0500a0e1
	mov      r1, r4                   ; 02103CB8 0410a0e1
	bl       Sub_020C7EFC             ; 02103CBC 8e10ffeb
	mov      r0, r5                   ; 02103CC0 0500a0e1
	mov      r1, r4                   ; 02103CC4 0410a0e1
	bl       UiMsgSlotFree            ; 02103CC8 1711ffeb
	pop      {r3, r4, r5, pc}         ; 02103CCC 3880bde8


Sub_02103CD0::
; General logic (not yet identified)
; arm at 0x02103CD0, 0x204 bytes
; calls: Thunk_0207A3C0, Sub_0209AB68, Thunk_021008EC, Thunk_0210281C, Thunk_021018A8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02103CD0 f0412de9
	sub      sp, sp, #0x18            ; 02103CD4 18d04de2
	mov      r6, r0                   ; 02103CD8 0060a0e1
	ldr      r0, [r6, #0x8c]          ; 02103CDC 8c0096e5
	ldr      r0, [r0, #0x1d4]         ; 02103CE0 d40190e5
	tst      r0, #0x10000000          ; 02103CE4 010210e3
	addne    sp, sp, #0x18            ; 02103CE8 18d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02103CEC f081bd18
	bl       Thunk_0207A3C0           ; 02103CF0 b2d9fdeb
	ldr      r0, [r6, #0x8c]          ; 02103CF4 8c0096e5
	ldr      r0, [r0, #0x1d4]         ; 02103CF8 d40190e5
	tst      r0, #0x10                ; 02103CFC 100010e3
	beq      .loc_02103E10            ; 02103D00 4200000a
	bl       Sub_0209AB68             ; 02103D04 975bfeeb
	cmp      r0, #1                   ; 02103D08 010050e3
	addne    sp, sp, #0x18            ; 02103D0C 18d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02103D10 f081bd18
	ldr      r1, [r6, #0x8c]          ; 02103D14 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 02103D18 d40191e5
	bic      r0, r0, #0x10            ; 02103D1C 1000c0e3
	str      r0, [r1, #0x1d4]         ; 02103D20 d40181e5
	ldr      r1, [r6, #0x8c]          ; 02103D24 8c1096e5
	ldr      r0, [r1, #0x1d0]         ; 02103D28 d00191e5
	cmp      r0, #0                   ; 02103D2C 000050e3
	bne      .loc_02103D9C            ; 02103D30 1900001a
	ldr      r0, [r1, #0x1d4]         ; 02103D34 d40191e5
	tst      r0, #1                   ; 02103D38 010010e3
	beq      .loc_02103D58            ; 02103D3C 0500000a
	bl       Thunk_021008EC           ; 02103D40 e9f2ffeb
	ldr      r1, [r0]                 ; 02103D44 001090e5
	add      sp, sp, #0x18            ; 02103D48 18d08de2
	orr      r1, r1, #8               ; 02103D4C 081081e3
	str      r1, [r0]                 ; 02103D50 001080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02103D54 f081bde8
.loc_02103D58:
	tst      r0, #2                   ; 02103D58 020010e3
	beq      .loc_02103D78            ; 02103D5C 0500000a
	bl       Thunk_0210281C           ; 02103D60 adfaffeb
	ldr      r1, [r0]                 ; 02103D64 001090e5
	add      sp, sp, #0x18            ; 02103D68 18d08de2
	orr      r1, r1, #8               ; 02103D6C 081081e3
	str      r1, [r0]                 ; 02103D70 001080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02103D74 f081bde8
.loc_02103D78:
	tst      r0, #4                   ; 02103D78 040010e3
	addeq    sp, sp, #0x18            ; 02103D7C 18d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02103D80 f081bd08
	bl       Thunk_021018A8           ; 02103D84 c7f6ffeb
	ldr      r1, [r0]                 ; 02103D88 001090e5
	add      sp, sp, #0x18            ; 02103D8C 18d08de2
	orr      r1, r1, #8               ; 02103D90 081081e3
	str      r1, [r0]                 ; 02103D94 001080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02103D98 f081bde8
.loc_02103D9C:
	cmp      r0, #1                   ; 02103D9C 010050e3
	addne    sp, sp, #0x18            ; 02103DA0 18d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02103DA4 f081bd18
	ldr      r0, [r1, #0x1d4]         ; 02103DA8 d40191e5
	tst      r0, #1                   ; 02103DAC 010010e3
	beq      .loc_02103DCC            ; 02103DB0 0500000a
	bl       Thunk_021008EC           ; 02103DB4 ccf2ffeb
	ldr      r1, [r0]                 ; 02103DB8 001090e5
	add      sp, sp, #0x18            ; 02103DBC 18d08de2
	orr      r1, r1, #0x10            ; 02103DC0 101081e3
	str      r1, [r0]                 ; 02103DC4 001080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02103DC8 f081bde8
.loc_02103DCC:
	tst      r0, #2                   ; 02103DCC 020010e3
	beq      .loc_02103DEC            ; 02103DD0 0500000a
	bl       Thunk_0210281C           ; 02103DD4 90faffeb
	ldr      r1, [r0]                 ; 02103DD8 001090e5
	add      sp, sp, #0x18            ; 02103DDC 18d08de2
	orr      r1, r1, #0x10            ; 02103DE0 101081e3
	str      r1, [r0]                 ; 02103DE4 001080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02103DE8 f081bde8
.loc_02103DEC:
	tst      r0, #4                   ; 02103DEC 040010e3
	addeq    sp, sp, #0x18            ; 02103DF0 18d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02103DF4 f081bd08
	bl       Thunk_021018A8           ; 02103DF8 aaf6ffeb
	ldr      r1, [r0]                 ; 02103DFC 001090e5
	add      sp, sp, #0x18            ; 02103E00 18d08de2
	orr      r1, r1, #0x10            ; 02103E04 101081e3
	str      r1, [r0]                 ; 02103E08 001080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02103E0C f081bde8
.loc_02103E10:
	tst      r0, #0x20                ; 02103E10 200010e3
	beq      .loc_02103EA4            ; 02103E14 2200000a
	bl       Sub_0209AB68             ; 02103E18 525bfeeb
	cmp      r0, #1                   ; 02103E1C 010050e3
	addne    sp, sp, #0x18            ; 02103E20 18d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02103E24 f081bd18
	ldr      r1, [r6, #0x8c]          ; 02103E28 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 02103E2C d40191e5
	bic      r0, r0, #0x20            ; 02103E30 2000c0e3
	str      r0, [r1, #0x1d4]         ; 02103E34 d40181e5
	ldr      r1, [r6, #0x8c]          ; 02103E38 8c1096e5
	ldr      r0, [r1, #0x1d0]         ; 02103E3C d00191e5
	cmp      r0, #0                   ; 02103E40 000050e3
	bne      .loc_02103E70            ; 02103E44 0900001a
	ldr      r0, [r1, #0x1d4]         ; 02103E48 d40191e5
	tst      r0, #1                   ; 02103E4C 010010e3
	addeq    sp, sp, #0x18            ; 02103E50 18d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02103E54 f081bd08
	bl       Thunk_021008EC           ; 02103E58 a3f2ffeb
	ldr      r1, [r0]                 ; 02103E5C 001090e5
	add      sp, sp, #0x18            ; 02103E60 18d08de2
	orr      r1, r1, #0x800           ; 02103E64 021b81e3
	str      r1, [r0]                 ; 02103E68 001080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02103E6C f081bde8
.loc_02103E70:
	cmp      r0, #1                   ; 02103E70 010050e3
	addne    sp, sp, #0x18            ; 02103E74 18d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02103E78 f081bd18
	ldr      r0, [r1, #0x1d4]         ; 02103E7C d40191e5
	tst      r0, #1                   ; 02103E80 010010e3
	addeq    sp, sp, #0x18            ; 02103E84 18d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02103E88 f081bd08
	bl       Thunk_021008EC           ; 02103E8C 96f2ffeb
	ldr      r1, [r0]                 ; 02103E90 001090e5
	add      sp, sp, #0x18            ; 02103E94 18d08de2
	orr      r1, r1, #0x1000          ; 02103E98 011a81e3
	str      r1, [r0]                 ; 02103E9C 001080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02103EA0 f081bde8
.loc_02103EA4:
	tst      r0, #1                   ; 02103EA4 010010e3
	addeq    sp, sp, #0x18            ; 02103EA8 18d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02103EAC f081bd08
	bl       Thunk_021008EC           ; 02103EB0 8df2ffeb
	mov      r5, r0                   ; 02103EB4 0050a0e1
	ldr      r0, [r5]                 ; 02103EB8 000095e5
	tst      r0, #0x400               ; 02103EBC 010b10e3
	addeq    sp, sp, #0x18            ; 02103EC0 18d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02103EC4 f081bd08
	mov      r4, #0                   ; 02103EC8 0040a0e3
	mov      r8, #1                   ; 02103ECC 0180a0e3
	add      r7, sp, #8               ; 02103ED0 08708de2


Sub_02103ED4::
; General logic (not yet identified)
; arm at 0x02103ED4, 0x78 bytes
; calls: Sub_021117A8, UiMsgSlotGetString, Sub_02103ED4, Sub_020C65D0
; called from 1 known site(s)
	.arm
	add      r0, r4, #6               ; 02103ED4 060084e2
	lsl      r0, r0, #1               ; 02103ED8 8000a0e1
	bl       Sub_021117A8             ; 02103EDC 313600eb
	mov      r2, r0                   ; 02103EE0 0020a0e1
	mov      r0, r6                   ; 02103EE4 0600a0e1
	mov      r1, r8                   ; 02103EE8 0810a0e1
	bl       UiMsgSlotGetString       ; 02103EEC 9410ffeb
	add      r1, r4, #1               ; 02103EF0 011084e2
	lsl      r1, r1, #0x10            ; 02103EF4 0118a0e1
	str      r0, [r7, r4, lsl #2]     ; 02103EF8 040187e7
	asr      r4, r1, #0x10            ; 02103EFC 4148a0e1
	cmp      r4, #3                   ; 02103F00 030054e3
	blt      Sub_02103ED4             ; 02103F04 f2ffffba
	str      r8, [sp]                 ; 02103F08 00808de5
	mvn      r0, #0                   ; 02103F0C 0000e0e3
	str      r0, [sp, #4]             ; 02103F10 04008de5
	ldr      r2, [sp, #8]             ; 02103F14 08209de5
	add      r3, sp, #0xc             ; 02103F18 0c308de2
	mov      r0, r6                   ; 02103F1C 0600a0e1
	mov      r1, #2                   ; 02103F20 0210a0e3
	bl       Sub_020C65D0             ; 02103F24 a909ffeb
	ldr      r1, [r6, #0x8c]          ; 02103F28 8c1096e5
	ldr      r0, [r1, #0x1d4]         ; 02103F2C d40191e5
	orr      r0, r0, #0x20            ; 02103F30 200080e3
	str      r0, [r1, #0x1d4]         ; 02103F34 d40181e5
	ldr      r0, [r5]                 ; 02103F38 000095e5
	bic      r0, r0, #0x400           ; 02103F3C 010bc0e3
	str      r0, [r5]                 ; 02103F40 000085e5
	add      sp, sp, #0x18            ; 02103F44 18d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02103F48 f081bde8


Sub_02103F4C::
; Leaf function (calls nothing)
; arm at 0x02103F4C, 0xB8 bytes
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02103F4C f0412de9
	mov      r4, r3                   ; 02103F50 0340a0e1
	ldrsh    r3, [r4]                 ; 02103F54 f030d4e1
	mov      r8, r0                   ; 02103F58 0080a0e1
	mov      r7, r1                   ; 02103F5C 0170a0e1
	mov      r6, r2                   ; 02103F60 0260a0e1
	cmp      r3, #0xd2                ; 02103F64 d20053e3
	ldr      r5, [sp, #0x18]          ; 02103F68 18509de5
	bgt      .loc_02103F98            ; 02103F6C 090000ca
	cmp      r3, #0xd2                ; 02103F70 d20053e3
	bge      .loc_02103FD4            ; 02103F74 160000aa
	cmp      r3, #0                   ; 02103F78 000053e3
	bgt      .loc_02103F8C            ; 02103F7C 020000ca
	moveq    r0, #0xc8                ; 02103F80 c800a003
	strheq   r0, [r4]                 ; 02103F84 b000c401
	pop      {r4, r5, r6, r7, r8, pc} ; 02103F88 f081bde8
.loc_02103F8C:
	cmp      r3, #0xc8                ; 02103F8C c80053e3
	beq      .loc_02103FA8            ; 02103F90 0400000a
	pop      {r4, r5, r6, r7, r8, pc} ; 02103F94 f081bde8
.loc_02103F98:
	cmp      r3, #0xdc                ; 02103F98 dc0053e3
	popgt    {r4, r5, r6, r7, r8, pc} ; 02103F9C f081bdc8
	beq      .loc_02103FE8            ; 02103FA0 1000000a
	pop      {r4, r5, r6, r7, r8, pc} ; 02103FA4 f081bde8
.loc_02103FA8:
	bl       #0x2266f0c               ; 02103FA8 d78b05eb
	cmp      r0, #0                   ; 02103FAC 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 02103FB0 f081bd18
	mov      r3, #0xd2                ; 02103FB4 d230a0e3
	mov      r0, r8                   ; 02103FB8 0800a0e1
	mov      r1, r7                   ; 02103FBC 0710a0e1
	mov      r2, r6                   ; 02103FC0 0620a0e1
	strh     r3, [r4]                 ; 02103FC4 b030c4e1
	bl       #0x2266ec4               ; 02103FC8 bd8b05eb
	str      r0, [r5]                 ; 02103FCC 000085e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02103FD0 f081bde8
.loc_02103FD4:
	bl       #0x2266f0c               ; 02103FD4 cc8b05eb
	cmp      r0, #0                   ; 02103FD8 000050e3
	moveq    r0, #0xdc                ; 02103FDC dc00a003
	strheq   r0, [r4]                 ; 02103FE0 b000c401
	pop      {r4, r5, r6, r7, r8, pc} ; 02103FE4 f081bde8
.loc_02103FE8:
	bl       #0x2266fe0               ; 02103FE8 fc8b05eb
	ldr      r1, [r5]                 ; 02103FEC 001095e5
	cmp      r0, r1                   ; 02103FF0 010050e1
	ldreq    r0, [pc, #4]             ; 02103FF4 04009f05
	strheq   r0, [r4]                 ; 02103FF8 b000c401
	pop      {r4, r5, r6, r7, r8, pc} ; 02103FFC f081bde8
	.word    0x00002710          ; 02104000


Sub_02104004::
; Leaf function (calls nothing)
; arm at 0x02104004, 0x50 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02104004 38402de9
	sub      sp, sp, #8               ; 02104008 08d04de2
	mov      r3, r1                   ; 0210400C 0130a0e1
	mov      r4, #1                   ; 02104010 0140a0e3
	mov      r5, r2                   ; 02104014 0250a0e1
	mov      r1, r0                   ; 02104018 0010a0e1
	mov      r2, r3                   ; 0210401C 0320a0e1
	str      r4, [sp]                 ; 02104020 00408de5
	mov      ip, #0x20                ; 02104024 20c0a0e3
	mov      r0, #0                   ; 02104028 0000a0e3
	mov      r3, #0xd                 ; 0210402C 0d30a0e3
	str      ip, [sp, #4]             ; 02104030 04c08de5
	bl       #0x226a1b8               ; 02104034 5f9805eb
	mov      r0, r5                   ; 02104038 0500a0e1
	mov      r1, r4                   ; 0210403C 0410a0e1
	mov      r2, #0x3c                ; 02104040 3c20a0e3
	bl       #0x226a2e4               ; 02104044 a69805eb
	bl       #0x226a378               ; 02104048 ca9805eb
	add      sp, sp, #8               ; 0210404C 08d08de2
	pop      {r3, r4, r5, pc}         ; 02104050 3880bde8


Thunk_02104054::
; Thunk/veneer: forwards control to another routine
; arm at 0x02104054, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc]                 ; 02104054 00c09fe5
	bx       ip                       ; 02104058 1cff2fe1
	.word    0x0226A290          ; 0210405C
	.word    0xE59FC000          ; 02104060
	.word    0xE12FFF1C          ; 02104064
	.word    0x0226A328          ; 02104068
	.word    0xE59FC000          ; 0210406C
	.word    0xE12FFF1C          ; 02104070
	.word    0x0226A378          ; 02104074


Thunk_02104078::
; Thunk/veneer: forwards control to another routine
; arm at 0x02104078, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc]                 ; 02104078 00c09fe5
	bx       ip                       ; 0210407C 1cff2fe1
	.word    0x0226A3EC          ; 02104080


Sub_02104084::
; Leaf function (calls nothing)
; arm at 0x02104084, 0x34 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02104084 08402de9
	sub      sp, sp, #8               ; 02104088 08d04de2
	mov      r3, r0                   ; 0210408C 0030a0e1
	mov      r0, #1                   ; 02104090 0100a0e3
	mov      r2, r1                   ; 02104094 0120a0e1
	mov      r1, r3                   ; 02104098 0310a0e1
	str      r0, [sp]                 ; 0210409C 00008de5
	mov      ip, #0x20                ; 021040A0 20c0a0e3
	mov      r3, #0xf                 ; 021040A4 0f30a0e3
	str      ip, [sp, #4]             ; 021040A8 04c08de5
	bl       #0x2269ff0               ; 021040AC cf9705eb
	add      sp, sp, #8               ; 021040B0 08d08de2
	pop      {r3, pc}                 ; 021040B4 0880bde8


Thunk_021040B8::
; Thunk/veneer: forwards control to another routine
; arm at 0x021040B8, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc]                 ; 021040B8 00c09fe5
	bx       ip                       ; 021040BC 1cff2fe1
	.word    0x0226A0C4          ; 021040C0


Sub_021040C4::
; General logic (not yet identified)
; arm at 0x021040C4, 0x64 bytes
; calls: Sub_02111110, Sub_02111140, HeapAlloc, AllocCountInc
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 021040C4 f8402de9
	mov      r7, r0                   ; 021040C8 0070a0e1
	mov      r6, r1                   ; 021040CC 0160a0e1
	mov      r5, r2                   ; 021040D0 0250a0e1
	mov      r4, r3                   ; 021040D4 0340a0e1
	bl       Sub_02111110             ; 021040D8 0c3400eb
	add      r0, sp, #0               ; 021040DC 00008de2
	strb     r7, [sp]                 ; 021040E0 0070cde5
	strb     r6, [sp, #1]             ; 021040E4 0160cde5
	strb     r5, [sp, #2]             ; 021040E8 0250cde5
	strb     r4, [sp, #3]             ; 021040EC 0340cde5
	bl       Sub_02111140             ; 021040F0 123400eb
	ldr      r0, [pc, #0x24]          ; 021040F4 24009fe5
	mov      r1, #0x80                ; 021040F8 8010a0e3
	ldr      r0, [r0]                 ; 021040FC 000090e5
	mov      r2, #4                   ; 02104100 0420a0e3
	bl       HeapAlloc                ; 02104104 7091fceb
	movs     r4, r0                   ; 02104108 0040b0e1
	beq      .loc_02104114            ; 0210410C 0000000a
	bl       AllocCountInc            ; 02104110 00d8fdeb
.loc_02104114:
	ldr      r0, [pc, #8]             ; 02104114 08009fe5
	str      r4, [r0]                 ; 02104118 004080e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0210411C f880bde8
	.word    0x02173614          ; 02104120
	.word    0x0223BB0C          ; 02104124


Sub_02104128::
; General logic (not yet identified)
; arm at 0x02104128, 0x44 bytes
; calls: AllocCountDec, HeapFree
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 02104128 10402de9
	ldr      r0, [pc, #0x30]          ; 0210412C 30009fe5
	ldr      r4, [r0]                 ; 02104130 004090e5
	cmp      r4, #0                   ; 02104134 000054e3
	popeq    {r4, pc}                 ; 02104138 1080bd08
	beq      .loc_02104144            ; 0210413C 0000000a
	bl       AllocCountDec            ; 02104140 fad7fdeb
.loc_02104144:
	ldr      r0, [pc, #0x1c]          ; 02104144 1c009fe5
	mov      r1, r4                   ; 02104148 0410a0e1
	ldr      r0, [r0]                 ; 0210414C 000090e5
	bl       HeapFree                 ; 02104150 6991fceb
	ldr      r0, [pc, #8]             ; 02104154 08009fe5
	mov      r1, #0                   ; 02104158 0010a0e3
	str      r1, [r0]                 ; 0210415C 001080e5
	pop      {r4, pc}                 ; 02104160 1080bde8
	.word    0x0223BB0C          ; 02104164
	.word    0x02173614          ; 02104168


Sub_0210416C::
; General logic (not yet identified)
; arm at 0x0210416C, 0x7C bytes
; calls: MsgExpandEscapes, Sub_021111B0
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0210416C 78402de9
	sub      sp, sp, #4               ; 02104170 04d04de2
	mov      r5, #0                   ; 02104174 0050a0e3
	cmp      r0, #0                   ; 02104178 000050e3
	moveq    r5, #1                   ; 0210417C 0150a003
	mov      r6, #0                   ; 02104180 0060a0e3
	cmp      r1, #1                   ; 02104184 010051e3
	orreq    r6, r6, #1               ; 02104188 01608603
	orreq    r6, r6, #0x400           ; 0210418C 016b8603
	beq      .loc_0210419C            ; 02104190 0100000a
	cmp      r1, #2                   ; 02104194 020051e3
	orreq    r6, r6, #2               ; 02104198 02608603
.loc_0210419C:
	; ptr 0x02145458
	ldr      r0, [pc, #0x3c]          ; 0210419C 3c009fe5
	lsl      r1, r2, #1               ; 021041A0 8210a0e1
	ldrsh    r0, [r0, r1]             ; 021041A4 f10090e1
	bl       #0x226ae7c               ; 021041A8 339b05eb
	ldr      r4, [pc, #0x30]          ; 021041AC 30409fe5
	mov      r2, #0x40                ; 021041B0 4020a0e3
	ldr      r1, [r4]                 ; 021041B4 001094e5
	bl       MsgExpandEscapes         ; 021041B8 e081feeb
	ldr      r4, [r4]                 ; 021041BC 004094e5
	mov      r1, #0                   ; 021041C0 0010a0e3
	mov      r0, r5                   ; 021041C4 0500a0e1
	mov      r2, r1                   ; 021041C8 0120a0e1
	mov      r3, r6                   ; 021041CC 0630a0e1
	str      r4, [sp]                 ; 021041D0 00408de5
	bl       Sub_021111B0             ; 021041D4 f53300eb
	add      sp, sp, #4               ; 021041D8 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 021041DC 7880bde8
	.word    0x02145458          ; 021041E0
	.word    0x0223BB0C          ; 021041E4


Thunk_021041E8::
; Thunk/veneer: forwards control to another routine
; arm at 0x021041E8, 0xC bytes
; called from 4 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 021041E8 00c09fe5
	bx       ip                       ; 021041EC 1cff2fe1
	; func pointer -> Sub_0211129C
	.word    0x0211129C          ; 021041F0


Sub_021041F4::
; General logic (not yet identified)
; arm at 0x021041F4, 0x58 bytes
; calls: TaskCreate, Sub_0210424C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 021041F4 08402de9
	; func pointer
	ldr      r0, [pc, #0x24]          ; 021041F8 24009fe5
	mov      r1, #0x200               ; 021041FC 021ca0e3
	bl       TaskCreate               ; 02104200 89d3fdeb
	; ptr 0x02104414
	ldr      r2, [pc, #0x1c]          ; 02104204 1c209fe5
	ldr      r1, [pc, #0x1c]          ; 02104208 1c109fe5
	str      r2, [r0, #0x10]          ; 0210420C 102080e5
	ldr      r2, [r0, #0x14]          ; 02104210 142090e5
	mov      r0, #0                   ; 02104214 0000a0e3
	str      r2, [r1]                 ; 02104218 002081e5
	bl       Sub_0210424C             ; 0210421C 0a0000eb
	pop      {r3, pc}                 ; 02104220 0880bde8
	; func pointer -> Sub_021043D8
	.word    0x021043D8          ; 02104224
	.word    0x02104414          ; 02104228
	.word    0x0223BB10          ; 0210422C
	.word    0xE59F0010          ; 02104230
	.word    0xE5900000          ; 02104234
	.word    0xE3500000          ; 02104238
	.word    0x03A00001          ; 0210423C
	.word    0x13A00000          ; 02104240
	.word    0xE12FFF1E          ; 02104244
	.word    0x0223BB10          ; 02104248


Sub_0210424C::
; Contains a loop
; arm at 0x0210424C, 0x18C bytes
; calls: Sub_020BAAD0, Sub_020BAA78
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0210424C f8472de9
	sub      sp, sp, #0xcc            ; 02104250 ccd04de2
	ldr      r1, [pc, #0x150]         ; 02104254 50119fe5
	mov      r0, #0                   ; 02104258 0000a0e3
	strh     r0, [r1, #0xc]           ; 0210425C bc00c1e1
	strh     r0, [r1, #0xe]           ; 02104260 be00c1e1
	sub      r2, r0, #2               ; 02104264 022040e2
	str      r2, [r1, #4]             ; 02104268 042081e5
	str      r2, [r1, #8]             ; 0210426C 082081e5
	sub      r5, r0, #1               ; 02104270 015040e2
	strh     r5, [r1, #0x10]          ; 02104274 b051c1e1
	strh     r5, [r1, #0x12]          ; 02104278 b251c1e1
	mov      r5, #9                   ; 0210427C 0950a0e3
	strh     r5, [r1, #0x14]          ; 02104280 b451c1e1
	ldr      ip, [pc, #0x124]         ; 02104284 24c19fe5
	ldr      r8, [pc, #0x124]         ; 02104288 24819fe5
	ldr      r4, [pc, #0x124]         ; 0210428C 24419fe5
	ldr      r3, [pc, #0x124]         ; 02104290 24319fe5
	ldr      r2, [pc, #0x124]         ; 02104294 24219fe5
	strh     r5, [r1, #0x16]          ; 02104298 b651c1e1
	sub      r7, sp, #0xc             ; 0210429C 0c704de2
	mov      sl, #1                   ; 021042A0 01a0a0e3
	mov      sb, #2                   ; 021042A4 0290a0e3
	mov      lr, #0x66                ; 021042A8 66e0a0e3
	strh     r0, [r1, #0x18]          ; 021042AC b801c1e1
	str      r4, [sp, #0x84]          ; 021042B0 84408de5
	add      r6, sp, #0x60            ; 021042B4 60608de2
	mov      r5, r7                   ; 021042B8 0750a0e1
	strh     r0, [r1, #0x1a]          ; 021042BC ba01c1e1
	str      sl, [sp, #0x60]          ; 021042C0 60a08de5
	str      sb, [sp, #0x64]          ; 021042C4 64908de5
	str      r0, [sp, #0x68]          ; 021042C8 68008de5
	str      r0, [sp, #0x6c]          ; 021042CC 6c008de5
	str      r0, [sp, #0x70]          ; 021042D0 70008de5
	str      lr, [sp, #0x74]          ; 021042D4 74e08de5
	strh     r0, [sp, #0x78]          ; 021042D8 b807cde1
	strh     r0, [sp, #0x7a]          ; 021042DC ba07cde1
	str      ip, [sp, #0x7c]          ; 021042E0 7cc08de5
	str      r8, [sp, #0x80]          ; 021042E4 80808de5
	str      r3, [sp, #0x88]          ; 021042E8 88308de5
	str      r2, [sp, #0x8c]          ; 021042EC 8c208de5
	mov      r4, #6                   ; 021042F0 0640a0e3
.loc_021042F4:
	ldm      r6!, {r0, r1, r2, r3}    ; 021042F4 0f00b6e8
	stm      r5!, {r0, r1, r2, r3}    ; 021042F8 0f00a5e8
	subs     r4, r4, #1               ; 021042FC 014054e2
	bne      .loc_021042F4            ; 02104300 fbffff1a
	mov      r4, #0                   ; 02104304 0040a0e3
	ldm      r6, {r0, r1, r2}         ; 02104308 070096e8
	stm      r5, {r0, r1, r2}         ; 0210430C 070085e8
	mov      r0, r4                   ; 02104310 0400a0e1
	ldm      r7, {r1, r2, r3}         ; 02104314 0e0097e8
	bl       Sub_020BAAD0             ; 02104318 ecd9feeb
	ldr      r6, [pc, #0xa0]          ; 0210431C a0609fe5
	ldr      r3, [pc, #0xa0]          ; 02104320 a0309fe5
	ldr      r2, [pc, #0xa0]          ; 02104324 a0209fe5
	ldr      r1, [pc, #0xa0]          ; 02104328 a0109fe5
	ldr      r0, [pc, #0xa0]          ; 0210432C a0009fe5
	sub      r5, sp, #0xc             ; 02104330 0c504de2
	mov      r8, #2                   ; 02104334 0280a0e3
	mov      r7, #0x67                ; 02104338 6770a0e3
	add      lr, sp, #0x60            ; 0210433C 60e08de2
	mov      ip, r5                   ; 02104340 05c0a0e1
	str      r8, [sp, #0x64]          ; 02104344 64808de5
	str      r4, [sp, #0x60]          ; 02104348 60408de5
	str      r4, [sp, #0x68]          ; 0210434C 68408de5
	str      r4, [sp, #0x6c]          ; 02104350 6c408de5
	str      r4, [sp, #0x70]          ; 02104354 70408de5
	str      r7, [sp, #0x74]          ; 02104358 74708de5
	strh     r4, [sp, #0x78]          ; 0210435C b847cde1
	strh     r4, [sp, #0x7a]          ; 02104360 ba47cde1
	str      r6, [sp, #0x7c]          ; 02104364 7c608de5
	str      r3, [sp, #0x80]          ; 02104368 80308de5
	str      r2, [sp, #0x84]          ; 0210436C 84208de5
	str      r1, [sp, #0x88]          ; 02104370 88108de5
	str      r0, [sp, #0x8c]          ; 02104374 8c008de5
	mov      r4, #6                   ; 02104378 0640a0e3
.loc_0210437C:
	ldm      lr!, {r0, r1, r2, r3}    ; 0210437C 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 02104380 0f00ace8
	subs     r4, r4, #1               ; 02104384 014054e2
	bne      .loc_0210437C            ; 02104388 fbffff1a
	ldm      lr, {r0, r1, r2}         ; 0210438C 07009ee8
	stm      ip, {r0, r1, r2}         ; 02104390 07008ce8
	mov      r0, #1                   ; 02104394 0100a0e3
	ldm      r5, {r1, r2, r3}         ; 02104398 0e0095e8
	bl       Sub_020BAAD0             ; 0210439C cbd9feeb
	bl       Sub_020BAA78             ; 021043A0 b4d9feeb
	add      sp, sp, #0xcc            ; 021043A4 ccd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 021043A8 f887bde8
	.word    0x0223BB10          ; 021043AC
	.word    0x0223BB14          ; 021043B0
	.word    0x0223BB24          ; 021043B4
	.word    0x0223BB1C          ; 021043B8
	.word    0x0223BB20          ; 021043BC
	.word    0x0223BB28          ; 021043C0
	.word    0x0223BB18          ; 021043C4
	.word    0x0223BB26          ; 021043C8
	.word    0x0223BB1E          ; 021043CC
	.word    0x0223BB22          ; 021043D0
	.word    0x0223BB2A          ; 021043D4


Sub_021043D8::
; General logic (not yet identified)
; arm at 0x021043D8, 0x50 bytes
; calls: Sub_020BAAB4, TaskFindById, Sub_02079118, TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 021043D8 08402de9
	bl       Sub_020BAAB4             ; 021043DC b4d9feeb
	cmp      r0, #1                   ; 021043E0 010050e3
	popne    {r3, pc}                 ; 021043E4 0880bd18
	ldr      r0, [pc, #0x20]          ; 021043E8 20009fe5
	ldr      r0, [r0]                 ; 021043EC 000090e5
	cmp      r0, #0                   ; 021043F0 000050e3
	beq      .loc_02104404            ; 021043F4 0200000a
	bl       TaskFindById             ; 021043F8 57d3fdeb
	bl       Sub_02079118             ; 021043FC 45d3fdeb
	pop      {r3, pc}                 ; 02104400 0880bde8
.loc_02104404:
	bl       TaskGetCurrent           ; 02104404 4dd3fdeb
	bl       Sub_02079118             ; 02104408 42d3fdeb
	pop      {r3, pc}                 ; 0210440C 0880bde8
	.word    0x0223BB10          ; 02104410
	.word    0xE59F0008          ; 02104414
	.word    0xE3A01000          ; 02104418
	.word    0xE5801000          ; 0210441C
	.word    0xE12FFF1E          ; 02104420
	.word    0x0223BB10          ; 02104424


Sub_02104428::
; General logic (not yet identified)
; arm at 0x02104428, 0x184 bytes
; calls: Sub_021146D4, Sub_020C7E50, Sub_02114730, Sub_020B802C, ResourceRefAcquire, Sub_02080DF8, Sub_02080E48
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02104428 f04f2de9
	sub      sp, sp, #0x14            ; 0210442C 14d04de2
	mov      sl, r0                   ; 02104430 00a0a0e1
	ldr      r0, [sl, #0x8c]          ; 02104434 8c009ae5
	mov      r7, #0                   ; 02104438 0070a0e3
	add      r0, r0, #0x100           ; 0210443C 010c80e2
	strh     r7, [r0, #0xf0]          ; 02104440 b07fc0e1
	ldr      r0, [sl, #0x8c]          ; 02104444 8c009ae5
	mov      fp, #1                   ; 02104448 01b0a0e3
	add      r0, r0, #0x100           ; 0210444C 010c80e2
	strh     fp, [r0, #0xf2]          ; 02104450 b2bfc0e1
	ldr      r0, [sl, #0x8c]          ; 02104454 8c009ae5
	mov      r1, #2                   ; 02104458 0210a0e3
	add      r0, r0, #0x100           ; 0210445C 010c80e2
	strh     r1, [r0, #0xf4]          ; 02104460 b41fc0e1
	ldr      r0, [sl, #0x8c]          ; 02104464 8c009ae5
	mov      r1, #4                   ; 02104468 0410a0e3
	add      r0, r0, #0x100           ; 0210446C 010c80e2
	strh     r1, [r0, #0xf6]          ; 02104470 b61fc0e1
	ldr      r0, [sl, #0x8c]          ; 02104474 8c009ae5
	mov      r1, #5                   ; 02104478 0510a0e3
	add      r0, r0, #0x100           ; 0210447C 010c80e2
	strh     r1, [r0, #0xf8]          ; 02104480 b81fc0e1
	ldr      r1, [sl, #0x8c]          ; 02104484 8c109ae5
	mov      r0, r7                   ; 02104488 0700a0e1
	str      r7, [r1, #0x1cc]         ; 0210448C cc7181e5
	bl       Sub_021146D4             ; 02104490 8f4000eb
	mov      r1, r0                   ; 02104494 0010a0e1
	mov      r0, sl                   ; 02104498 0a00a0e1
	mov      r2, fp                   ; 0210449C 0b20a0e1
	bl       Sub_020C7E50             ; 021044A0 6a0effeb
	mov      r0, r7                   ; 021044A4 0700a0e1
	bl       Sub_02114730             ; 021044A8 a04000eb
	mov      r6, r0                   ; 021044AC 0060a0e1
	ldr      r1, [sl, #0x50]          ; 021044B0 50109ae5
	mov      r0, r7                   ; 021044B4 0700a0e1
	ldrsh    r3, [r1]                 ; 021044B8 f030d1e1
	ldrsh    r2, [r1, #2]             ; 021044BC f220d1e1
	asr      r1, r3, #2               ; 021044C0 4311a0e1
	add      r1, r3, r1, lsr #29      ; 021044C4 a11e83e0
	lsl      r4, r1, #0xd             ; 021044C8 8146a0e1
	asr      r8, r4, #0x10            ; 021044CC 4488a0e1
	asr      r1, r2, #2               ; 021044D0 4211a0e1
	add      r1, r2, r1, lsr #29      ; 021044D4 a11e82e0
	lsl      r5, r1, #0xd             ; 021044D8 8156a0e1
	asr      sb, r5, #0x10            ; 021044DC 4598a0e1
	bl       Sub_02114730             ; 021044E0 924000eb
	ldrb     r1, [r6, #0xb]           ; 021044E4 0b10d6e5
	add      r1, r1, r4, asr #16      ; 021044E8 441881e0
	lsl      r1, r1, #0x10            ; 021044EC 0118a0e1
	asr      r1, r1, #0x10            ; 021044F0 4118a0e1
	str      r1, [sp]                 ; 021044F4 00108de5
	ldrb     r1, [r6, #0xc]           ; 021044F8 0c10d6e5
	add      r1, r1, r5, asr #16      ; 021044FC 451881e0
	lsl      r1, r1, #0x10            ; 02104500 0118a0e1
	asr      r1, r1, #0x10            ; 02104504 4118a0e1
	str      r1, [sp, #4]             ; 02104508 04108de5
	ldr      r1, [sl, #0x20]          ; 0210450C 20109ae5
	ldr      r2, [sl, #0x24]          ; 02104510 24209ae5
	lsl      r1, r1, #0x10            ; 02104514 0118a0e1
	asr      r1, r1, #0x10            ; 02104518 4118a0e1
	lsl      r2, r2, #0x10            ; 0210451C 0228a0e1
	asr      r2, r2, #0x10            ; 02104520 4228a0e1
	ldr      r3, [sl, #0x28]          ; 02104524 28309ae5
	lsl      r3, r3, #0x10            ; 02104528 0338a0e1
	asr      r3, r3, #0x10            ; 0210452C 4338a0e1
	bl       Sub_020B802C             ; 02104530 bdcefeeb
	mov      r0, r7                   ; 02104534 0700a0e1
	bl       ResourceRefAcquire       ; 02104538 fb11feeb
	mov      r0, #3                   ; 0210453C 0300a0e3
	bl       ResourceRefAcquire       ; 02104540 f911feeb
	mov      r0, fp                   ; 02104544 0b00a0e1
	bl       ResourceRefAcquire       ; 02104548 f711feeb
	ldr      r0, [sl, #0x24]          ; 0210454C 24009ae5
	ldr      r1, [sl, #0x20]          ; 02104550 20109ae5
	sub      r0, r0, #1               ; 02104554 010040e2
	cmp      r1, #0                   ; 02104558 000051e3
	bne      .loc_0210456C            ; 0210455C 0200001a
	mov      r1, fp                   ; 02104560 0b10a0e1
	bl       Sub_02080DF8             ; 02104564 23f2fdeb
	b        .loc_0210457C            ; 02104568 030000ea
.loc_0210456C:
	cmp      r1, #1                   ; 0210456C 010051e3
	bne      .loc_0210457C            ; 02104570 0100001a
	mov      r1, fp                   ; 02104574 0b10a0e1
	bl       Sub_02080E48             ; 02104578 32f2fdeb
.loc_0210457C:
	ldr      r1, [sl, #0x20]          ; 0210457C 20109ae5
	ldr      r0, [sl, #0x24]          ; 02104580 24009ae5
	cmp      r1, #0                   ; 02104584 000051e3
	bne      .loc_02104598            ; 02104588 0200001a
	mov      r1, #1                   ; 0210458C 0110a0e3
	bl       Sub_02080DF8             ; 02104590 18f2fdeb
	b        .loc_021045A8            ; 02104594 030000ea
.loc_02104598:
	cmp      r1, #1                   ; 02104598 010051e3
	bne      .loc_021045A8            ; 0210459C 0100001a
	mov      r1, #1                   ; 021045A0 0110a0e3
	bl       Sub_02080E48             ; 021045A4 27f2fdeb
.loc_021045A8:
	mov      r4, #0                   ; 021045A8 0040a0e3


Sub_021045AC::
; General logic (not yet identified)
; arm at 0x021045AC, 0xB0 bytes
; calls: Thunk_02114720, Sub_020B820C, Sub_020892D0, Sub_021045AC, Sub_020C83D8, UiObjSlotsResetOrFree, Thunk_021146E8, Sub_020C6D20
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 021045AC 0400a0e1
	bl       Thunk_02114720           ; 021045B0 5a4000eb
	ldr      r2, [sl, #0x28]          ; 021045B4 28209ae5
	mov      r1, r0                   ; 021045B8 0010a0e1
	lsl      r0, r2, #0x10            ; 021045BC 0208a0e1
	asr      r0, r0, #0x10            ; 021045C0 4008a0e1
	stm      sp, {r0, r8, sb}         ; 021045C4 01038de8
	ldr      r3, [sl, #0x24]          ; 021045C8 24309ae5
	ldr      r0, [sl, #0x8c]          ; 021045CC 8c009ae5
	ldr      r2, [sl, #0x20]          ; 021045D0 20209ae5
	sub      r3, r3, #1               ; 021045D4 013043e2
	lsl      r2, r2, #0x10            ; 021045D8 0228a0e1
	lsl      r3, r3, #0x10            ; 021045DC 0338a0e1
	ldr      r0, [r0, r4, lsl #2]     ; 021045E0 040190e7
	asr      r2, r2, #0x10            ; 021045E4 4228a0e1
	asr      r3, r3, #0x10            ; 021045E8 4338a0e1
	bl       Sub_020B820C             ; 021045EC 06cffeeb
	ldr      r0, [sl, #0x8c]          ; 021045F0 8c009ae5
	ldr      r0, [r0, r4, lsl #2]     ; 021045F4 040190e7
	bl       Sub_020892D0             ; 021045F8 3413feeb
	add      r0, r4, #1               ; 021045FC 010084e2
	lsl      r0, r0, #0x10            ; 02104600 0008a0e1
	asr      r4, r0, #0x10            ; 02104604 4048a0e1
	cmp      r4, #5                   ; 02104608 050054e3
	blt      Sub_021045AC             ; 0210460C e6ffffba
	ldr      r1, [sl, #0x28]          ; 02104610 28109ae5
	mov      r0, sl                   ; 02104614 0a00a0e1
	add      r1, r1, #4               ; 02104618 041081e2
	lsl      r1, r1, #0x10            ; 0210461C 0118a0e1
	asr      r2, r1, #0x10            ; 02104620 4128a0e1
	mov      r1, #5                   ; 02104624 0510a0e3
	bl       Sub_020C83D8             ; 02104628 6a0fffeb
	mov      r6, #0                   ; 0210462C 0060a0e3
	mov      r0, sl                   ; 02104630 0a00a0e1
	mov      r1, r6                   ; 02104634 0610a0e1
	bl       UiObjSlotsResetOrFree    ; 02104638 4309ffeb
	mov      r0, r6                   ; 0210463C 0600a0e1
	bl       Thunk_021146E8           ; 02104640 284000eb
	mov      r1, r0                   ; 02104644 0010a0e1
	mov      r0, sl                   ; 02104648 0a00a0e1
	mov      r2, #7                   ; 0210464C 0720a0e3
	bl       Sub_020C6D20             ; 02104650 b209ffeb
	add      r5, sp, #0xc             ; 02104654 0c508de2
	add      r4, sp, #0x10            ; 02104658 10408de2


Sub_0210465C::
; General logic (not yet identified)
; arm at 0x0210465C, 0x68 bytes
; calls: Sub_02084E94, ObjSetPosition, Sub_0210465C
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x8c]          ; 0210465C 8c009ae5
	mov      r1, r5                   ; 02104660 0510a0e1
	add      r0, r0, r6, lsl #2       ; 02104664 060180e0
	ldr      r0, [r0, #0x28]          ; 02104668 280090e5
	mov      r2, r4                   ; 0210466C 0420a0e1
	bl       Sub_02084E94             ; 02104670 0702feeb
	ldr      r3, [sl, #0x50]          ; 02104674 50309ae5
	ldr      r1, [sp, #0xc]           ; 02104678 0c109de5
	ldrsh    r0, [r3]                 ; 0210467C f000d3e1
	ldr      r2, [sp, #0x10]          ; 02104680 10209de5
	add      r1, r1, r0               ; 02104684 001081e0
	str      r1, [sp, #0xc]           ; 02104688 0c108de5
	ldrsh    r0, [r3, #2]             ; 0210468C f200d3e1
	add      r2, r2, r0               ; 02104690 002082e0
	str      r2, [sp, #0x10]          ; 02104694 10208de5
	ldr      r0, [sl, #0x8c]          ; 02104698 8c009ae5
	add      r0, r0, r6, lsl #2       ; 0210469C 060180e0
	ldr      r0, [r0, #0x28]          ; 021046A0 280090e5
	bl       ObjSetPosition           ; 021046A4 ee01feeb
	add      r0, r6, #1               ; 021046A8 010086e2
	lsl      r0, r0, #0x10            ; 021046AC 0008a0e1
	asr      r6, r0, #0x10            ; 021046B0 4068a0e1
	cmp      r6, #7                   ; 021046B4 070056e3
	blt      Sub_0210465C             ; 021046B8 e7ffffba
	mov      r6, #0                   ; 021046BC 0060a0e3
	mvn      r4, #0                   ; 021046C0 0040e0e3


Sub_021046C4::
; General logic (not yet identified)
; arm at 0x021046C4, 0xA0 bytes
; calls: Sub_02114744, Sub_020B8DA8, Thunk_020B8E5C, Sub_021046C4
; called from 1 known site(s)
	.arm
	mov      r0, r6                   ; 021046C4 0600a0e1
	bl       Sub_02114744             ; 021046C8 1d4000eb
	mov      r5, r0                   ; 021046CC 0050a0e1
	mov      r0, r6                   ; 021046D0 0600a0e1
	bl       Sub_02114744             ; 021046D4 1a4000eb
	str      r4, [sp]                 ; 021046D8 00408de5
	ldr      r1, [sl, #0x20]          ; 021046DC 20109ae5
	ldr      r2, [sl, #0x2c]          ; 021046E0 2c209ae5
	lsl      r1, r1, #0x10            ; 021046E4 0118a0e1
	lsl      r2, r2, #0x10            ; 021046E8 0228a0e1
	asr      r1, r1, #0x10            ; 021046EC 4118a0e1
	asr      r2, r2, #0x10            ; 021046F0 4228a0e1
	mov      r3, r4                   ; 021046F4 0430a0e1
	bl       Sub_020B8DA8             ; 021046F8 aad1feeb
	ldr      r1, [sl, #0x8c]          ; 021046FC 8c109ae5
	add      r1, r1, r6, lsl #2       ; 02104700 061181e0
	str      r0, [r1, #0xf4]          ; 02104704 f40081e5
	ldr      r1, [sl, #0x50]          ; 02104708 50109ae5
	ldrb     r2, [r5, #3]             ; 0210470C 0320d5e5
	ldrsh    r0, [r1]                 ; 02104710 f000d1e1
	add      r0, r2, r0               ; 02104714 000082e0
	str      r0, [sp, #0xc]           ; 02104718 0c008de5
	ldrb     r3, [r5, #4]             ; 0210471C 0430d5e5
	ldrsh    r2, [r1, #2]             ; 02104720 f220d1e1
	lsl      r0, r0, #0x10            ; 02104724 0008a0e1
	asr      r1, r0, #0x10            ; 02104728 4018a0e1
	add      r0, r3, r2               ; 0210472C 020083e0
	str      r0, [sp, #0x10]          ; 02104730 10008de5
	lsl      r0, r0, #0x10            ; 02104734 0008a0e1
	asr      r2, r0, #0x10            ; 02104738 4028a0e1
	ldr      r0, [sl, #0x8c]          ; 0210473C 8c009ae5
	add      r0, r0, r6, lsl #2       ; 02104740 060180e0
	ldr      r0, [r0, #0xf4]          ; 02104744 f40090e5
	bl       Thunk_020B8E5C           ; 02104748 c3d1feeb
	add      r0, r6, #1               ; 0210474C 010086e2
	lsl      r0, r0, #0x10            ; 02104750 0008a0e1
	asr      r6, r0, #0x10            ; 02104754 4068a0e1
	cmp      r6, #2                   ; 02104758 020056e3
	blt      Sub_021046C4             ; 0210475C d8ffffba
	mov      r5, #0                   ; 02104760 0050a0e3


Sub_02104764::
; General logic (not yet identified)
; arm at 0x02104764, 0xB8 bytes
; calls: Sub_02114758, Sub_020B8E74, Thunk_020B8F54, Sub_02104764, UiMsgSlotLoad, Sub_021049E8
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 02104764 0500a0e1
	bl       Sub_02114758             ; 02104768 fa3f00eb
	mov      r4, r0                   ; 0210476C 0040a0e1
	mov      r0, r5                   ; 02104770 0500a0e1
	bl       Sub_02114758             ; 02104774 f73f00eb
	ldr      r1, [sl, #0x20]          ; 02104778 20109ae5
	ldr      r2, [sl, #0x2c]          ; 0210477C 2c209ae5
	lsl      r1, r1, #0x10            ; 02104780 0118a0e1
	asr      r1, r1, #0x10            ; 02104784 4118a0e1
	lsl      r2, r2, #0x10            ; 02104788 0228a0e1
	asr      r2, r2, #0x10            ; 0210478C 4228a0e1
	mov      r3, r7                   ; 02104790 0730a0e1
	bl       Sub_020B8E74             ; 02104794 b6d1feeb
	ldr      r1, [sl, #0x8c]          ; 02104798 8c109ae5
	add      r1, r1, r5, lsl #2       ; 0210479C 051181e0
	str      r0, [r1, #0x124]         ; 021047A0 240181e5
	ldrb     r1, [r4, #2]             ; 021047A4 0210d4e5
	ldr      r3, [sl, #0x50]          ; 021047A8 50309ae5
	ldrsh    r0, [r3]                 ; 021047AC f000d3e1
	add      r1, r1, r0               ; 021047B0 001081e0
	str      r1, [sp, #0xc]           ; 021047B4 0c108de5
	ldrb     r2, [r4, #3]             ; 021047B8 0320d4e5
	ldrsh    r0, [r3, #2]             ; 021047BC f200d3e1
	add      r2, r2, r0               ; 021047C0 002082e0
	str      r2, [sp, #0x10]          ; 021047C4 10208de5
	ldr      r0, [sl, #0x8c]          ; 021047C8 8c009ae5
	add      r0, r0, r5, lsl #2       ; 021047CC 050180e0
	ldr      r0, [r0, #0x124]         ; 021047D0 240190e5
	bl       Thunk_020B8F54           ; 021047D4 ded1feeb
	add      r0, r5, #1               ; 021047D8 010085e2
	lsl      r0, r0, #0x10            ; 021047DC 0008a0e1
	asr      r5, r0, #0x10            ; 021047E0 4058a0e1
	cmp      r5, #2                   ; 021047E4 020055e3
	blt      Sub_02104764             ; 021047E8 ddffffba
	mov      r0, sl                   ; 021047EC 0a00a0e1
	mov      r1, #1                   ; 021047F0 0110a0e3
	bl       UiMsgSlotLoad            ; 021047F4 380effeb
	ldr      r1, [sl, #0x8c]          ; 021047F8 8c109ae5
	mov      r0, sl                   ; 021047FC 0a00a0e1
	ldr      r1, [r1, #0x1cc]         ; 02104800 cc1191e5
	bl       Sub_021049E8             ; 02104804 770000eb
	add      sp, sp, #0x14            ; 02104808 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0210480C f08fbde8
	.word    0xE59FC000          ; 02104810
	.word    0xE12FFF1C          ; 02104814
	; func pointer -> TaskGetCurrent
	.word    0x02079140          ; 02104818


Sub_0210481C::
; General logic (not yet identified)
; arm at 0x0210481C, 0x10 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0210481C 70402de9
	bl       TaskGetCurrent           ; 02104820 46d2fdeb
	mov      r4, r0                   ; 02104824 0040a0e1
	mov      r5, #0                   ; 02104828 0050a0e3


Sub_0210482C::
; General logic (not yet identified)
; arm at 0x0210482C, 0x54 bytes
; calls: Sub_020B8308, Sub_0210482C, ResourceRefRelease, Sub_021048EC, UiObjSlotsResetOrFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 0210482C 8c0094e5
	ldr      r0, [r0, r5, lsl #2]     ; 02104830 050190e7
	bl       Sub_020B8308             ; 02104834 b3cefeeb
	add      r0, r5, #1               ; 02104838 010085e2
	lsl      r0, r0, #0x10            ; 0210483C 0008a0e1
	asr      r5, r0, #0x10            ; 02104840 4058a0e1
	cmp      r5, #5                   ; 02104844 050055e3
	blt      Sub_0210482C             ; 02104848 f7ffffba
	mov      r6, #0                   ; 0210484C 0060a0e3
	mov      r0, r6                   ; 02104850 0600a0e1
	bl       ResourceRefRelease       ; 02104854 5211feeb
	mov      r0, #3                   ; 02104858 0300a0e3
	bl       ResourceRefRelease       ; 0210485C 5011feeb
	mov      r5, #1                   ; 02104860 0150a0e3
	mov      r0, r5                   ; 02104864 0500a0e1
	bl       ResourceRefRelease       ; 02104868 4d11feeb
	mov      r0, r4                   ; 0210486C 0400a0e1
	bl       Sub_021048EC             ; 02104870 1d0000eb
	mov      r0, r4                   ; 02104874 0400a0e1
	mov      r1, r5                   ; 02104878 0510a0e1
	bl       UiObjSlotsResetOrFree    ; 0210487C b208ffeb


Sub_02104880::
; General logic (not yet identified)
; arm at 0x02104880, 0x28 bytes
; calls: Thunk_020B8E68, Sub_02104880
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 02104880 8c0094e5
	add      r0, r0, r6, lsl #2       ; 02104884 060180e0
	ldr      r0, [r0, #0xf4]          ; 02104888 f40090e5
	bl       Thunk_020B8E68           ; 0210488C 75d1feeb
	add      r0, r6, #1               ; 02104890 010086e2
	lsl      r0, r0, #0x10            ; 02104894 0008a0e1
	asr      r6, r0, #0x10            ; 02104898 4068a0e1
	cmp      r6, #2                   ; 0210489C 020056e3
	blt      Sub_02104880             ; 021048A0 f6ffffba
	mov      r5, #0                   ; 021048A4 0050a0e3


Sub_021048A8::
; General logic (not yet identified)
; arm at 0x021048A8, 0x44 bytes
; calls: Thunk_020B8F48, Sub_021048A8, Sub_020C7EFC, UiMsgSlotFree
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 021048A8 8c0094e5
	add      r0, r0, r5, lsl #2       ; 021048AC 050180e0
	ldr      r0, [r0, #0x124]         ; 021048B0 240190e5
	bl       Thunk_020B8F48           ; 021048B4 a3d1feeb
	add      r0, r5, #1               ; 021048B8 010085e2
	lsl      r0, r0, #0x10            ; 021048BC 0008a0e1
	asr      r5, r0, #0x10            ; 021048C0 4058a0e1
	cmp      r5, #2                   ; 021048C4 020055e3
	blt      Sub_021048A8             ; 021048C8 f6ffffba
	mov      r5, #1                   ; 021048CC 0150a0e3
	mov      r0, r4                   ; 021048D0 0400a0e1
	mov      r1, r5                   ; 021048D4 0510a0e1
	bl       Sub_020C7EFC             ; 021048D8 870dffeb
	mov      r0, r4                   ; 021048DC 0400a0e1
	mov      r1, r5                   ; 021048E0 0510a0e1
	bl       UiMsgSlotFree            ; 021048E4 100effeb
	pop      {r4, r5, r6, pc}         ; 021048E8 7080bde8


Sub_021048EC::
; General logic (not yet identified)
; arm at 0x021048EC, 0xC0 bytes
; calls: GfxDrawClipped
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 021048EC f0432de9
	sub      sp, sp, #0xc             ; 021048F0 0cd04de2
	mov      sb, r0                   ; 021048F4 0090a0e1
	ldr      r0, [sb, #0x40]          ; 021048F8 400099e5
	ldrh     r0, [r0]                 ; 021048FC b000d0e1
	tst      r0, #0x1000              ; 02104900 010a10e3
	addeq    sp, sp, #0xc             ; 02104904 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02104908 f083bd08
	ldr      r0, [sb, #0x50]          ; 0210490C 500099e5
	mov      r6, #0x11                ; 02104910 1160a0e3
	ldrsh    r3, [r0, #2]             ; 02104914 f230d0e1
	ldrsh    r2, [r0]                 ; 02104918 f020d0e1
	mov      r5, #0x10                ; 0210491C 1050a0e3
	asr      r0, r3, #2               ; 02104920 4301a0e1
	asr      r1, r2, #2               ; 02104924 4211a0e1
	add      r0, r3, r0, lsr #29      ; 02104928 a00e83e0
	add      r1, r2, r1, lsr #29      ; 0210492C a11e82e0
	str      r6, [sp]                 ; 02104930 00608de5
	lsl      r0, r0, #0xd             ; 02104934 8006a0e1
	lsl      r1, r1, #0xd             ; 02104938 8116a0e1
	asr      r2, r0, #0x10            ; 0210493C 4028a0e1
	asr      r0, r1, #0x10            ; 02104940 4108a0e1
	add      r7, r2, #1               ; 02104944 017082e2
	add      r8, r0, #8               ; 02104948 088080e2
	lsl      r2, r8, #0x10            ; 0210494C 0828a0e1
	lsl      r3, r7, #0x10            ; 02104950 0738a0e1
	str      r5, [sp, #4]             ; 02104954 04508de5
	mov      r4, #0                   ; 02104958 0040a0e3
	str      r4, [sp, #8]             ; 0210495C 08408de5
	ldr      r0, [sb, #0x20]          ; 02104960 200099e5
	ldr      r1, [sb, #0x24]          ; 02104964 241099e5
	asr      r2, r2, #0x10            ; 02104968 4228a0e1
	asr      r3, r3, #0x10            ; 0210496C 4338a0e1
	bl       GfxDrawClipped           ; 02104970 dfe2fdeb
	str      r6, [sp]                 ; 02104974 00608de5
	str      r5, [sp, #4]             ; 02104978 04508de5
	str      r4, [sp, #8]             ; 0210497C 08408de5
	ldr      r1, [sb, #0x24]          ; 02104980 241099e5
	lsl      r2, r8, #0x10            ; 02104984 0828a0e1
	lsl      r3, r7, #0x10            ; 02104988 0738a0e1
	ldr      r0, [sb, #0x20]          ; 0210498C 200099e5
	sub      r1, r1, #1               ; 02104990 011041e2
	asr      r2, r2, #0x10            ; 02104994 4228a0e1
	asr      r3, r3, #0x10            ; 02104998 4338a0e1
	bl       GfxDrawClipped           ; 0210499C d4e2fdeb
	add      sp, sp, #0xc             ; 021049A0 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 021049A4 f083bde8
	.word    0xE92D000F          ; 021049A8


Sub_021049AC::
; General logic (not yet identified)
; arm at 0x021049AC, 0x3C bytes
; calls: Sub_021049E8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 021049AC 08402de9
	ldr      r1, [sp, #0xc]           ; 021049B0 0c109de5
	ldr      r2, [sp, #0x10]          ; 021049B4 10209de5
	cmp      r1, #0x11                ; 021049B8 110051e3
	popne    {r3, lr}                 ; 021049BC 0840bd18
	addne    sp, sp, #0x10            ; 021049C0 10d08d12
	bxne     lr                       ; 021049C4 1eff2f11
	ldr      r1, [r0, #0x8c]          ; 021049C8 8c1090e5
	str      r2, [r1, #0x1cc]         ; 021049CC cc2181e5
	ldr      r1, [r0, #0x8c]          ; 021049D0 8c1090e5
	ldr      r1, [r1, #0x1cc]         ; 021049D4 cc1191e5
	bl       Sub_021049E8             ; 021049D8 020000eb
	pop      {r3, lr}                 ; 021049DC 0840bde8
	add      sp, sp, #0x10            ; 021049E0 10d08de2
	bx       lr                       ; 021049E4 1eff2fe1


Sub_021049E8::
; Leaf function (calls nothing)
; arm at 0x021049E8, 0x34 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 021049E8 f84f2de9
	sub      sp, sp, #0x50            ; 021049EC 50d04de2
	mov      r4, r0                   ; 021049F0 0040a0e1
	mov      r0, #0                   ; 021049F4 0000a0e3
	movs     fp, r1                   ; 021049F8 01b0b0e1
	subeq    r0, r0, #1               ; 021049FC 01004002
	mvn      r5, #0                   ; 02104A00 0050e0e3
	mov      r6, #2                   ; 02104A04 0260a0e3
	cmp      r0, r5                   ; 02104A08 050050e1
	mov      r8, #0                   ; 02104A0C 0080a0e3
	bne      .loc_02104B0C            ; 02104A10 3d00001a
	; ptr 0x0215B1F4
	ldr      r6, [pc, #0x6f8]         ; 02104A14 f8669fe5
	mov      r7, r8                   ; 02104A18 0870a0e1


Sub_02104A1C::
; General logic (not yet identified)
; arm at 0x02104A1C, 0x80 bytes
; calls: Sub_020892D0, Sub_0208927C, Sub_020892A4, Sub_02104A1C, ObjFlagsSet
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 02104A1C 8c0094e5
	ldr      r0, [r0, r8, lsl #2]     ; 02104A20 080190e7
	bl       Sub_020892D0             ; 02104A24 2912feeb
	ldr      r0, [r4, #0x8c]          ; 02104A28 8c0094e5
	mov      r1, r7                   ; 02104A2C 0710a0e1
	ldr      sb, [r0, r8, lsl #2]     ; 02104A30 089190e7
	mov      r2, r7                   ; 02104A34 0720a0e1
	mov      r0, sb                   ; 02104A38 0900a0e1
	mov      r3, r7                   ; 02104A3C 0730a0e1
	stm      sp, {r5, r6}             ; 02104A40 60008de8
	bl       Sub_0208927C             ; 02104A44 0c12feeb
	mov      r0, sb                   ; 02104A48 0900a0e1
	bl       Sub_020892A4             ; 02104A4C 1412feeb
	add      r0, r8, #1               ; 02104A50 010088e2
	lsl      r0, r0, #0x10            ; 02104A54 0008a0e1
	asr      r8, r0, #0x10            ; 02104A58 4088a0e1
	cmp      r8, #5                   ; 02104A5C 050058e3
	blt      Sub_02104A1C             ; 02104A60 edffffba
	ldr      r0, [r4, #0x8c]          ; 02104A64 8c0094e5
	mov      r5, #2                   ; 02104A68 0250a0e3
	ldr      r0, [r0, #0x28]          ; 02104A6C 280090e5
	mov      r1, r5                   ; 02104A70 0510a0e1
	mov      r6, #0                   ; 02104A74 0060a0e3
	bl       ObjFlagsSet              ; 02104A78 8101feeb
	ldr      r0, [r4, #0x8c]          ; 02104A7C 8c0094e5
	mov      r1, r5                   ; 02104A80 0510a0e1
	ldr      r0, [r0, #0x2c]          ; 02104A84 2c0090e5
	bl       ObjFlagsSet              ; 02104A88 7d01feeb
	ldr      r0, [r4, #0x8c]          ; 02104A8C 8c0094e5
	mov      r1, r5                   ; 02104A90 0510a0e1
	ldr      r0, [r0, #0x30]          ; 02104A94 300090e5
	bl       ObjFlagsSet              ; 02104A98 7901feeb


Sub_02104A9C::
; General logic (not yet identified)
; arm at 0x02104A9C, 0xA8 bytes
; calls: ObjFlagsSet, Sub_02104A9C, Sub_020B8E2C, Thunk_020B8F3C, ObjFlagsClear
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 02104A9C 8c0094e5
	mov      r1, r5                   ; 02104AA0 0510a0e1
	add      r0, r0, r7, lsl #2       ; 02104AA4 070180e0
	ldr      r0, [r0, #0x34]          ; 02104AA8 340090e5
	bl       ObjFlagsSet              ; 02104AAC 7401feeb
	add      r0, r7, #1               ; 02104AB0 010087e2
	lsl      r0, r0, #0x10            ; 02104AB4 0008a0e1
	asr      r7, r0, #0x10            ; 02104AB8 4078a0e1
	cmp      r7, #4                   ; 02104ABC 040057e3
	blt      Sub_02104A9C             ; 02104AC0 f5ffffba
	ldr      r0, [r4, #0x8c]          ; 02104AC4 8c0094e5
	mov      r1, r6                   ; 02104AC8 0610a0e1
	ldr      r0, [r0, #0xf4]          ; 02104ACC f40090e5
	mov      r2, r6                   ; 02104AD0 0620a0e1
	bl       Sub_020B8E2C             ; 02104AD4 d4d0feeb
	ldr      r0, [r4, #0x8c]          ; 02104AD8 8c0094e5
	mov      r1, r6                   ; 02104ADC 0610a0e1
	ldr      r0, [r0, #0xf8]          ; 02104AE0 f80090e5
	mov      r2, r6                   ; 02104AE4 0620a0e1
	bl       Sub_020B8E2C             ; 02104AE8 cfd0feeb
	ldr      r0, [r4, #0x8c]          ; 02104AEC 8c0094e5
	ldr      r0, [r0, #0x124]         ; 02104AF0 240190e5
	bl       Thunk_020B8F3C           ; 02104AF4 10d1feeb
	ldr      r0, [r4, #0x8c]          ; 02104AF8 8c0094e5
	ldr      r0, [r0, #0x128]         ; 02104AFC 280190e5
	bl       Thunk_020B8F3C           ; 02104B00 0dd1feeb
	add      sp, sp, #0x50            ; 02104B04 50d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02104B08 f88fbde8
.loc_02104B0C:
	ldr      r0, [r4, #0x8c]          ; 02104B0C 8c0094e5
	mov      r1, r6                   ; 02104B10 0610a0e1
	ldr      r0, [r0, #0x28]          ; 02104B14 280090e5
	bl       ObjFlagsClear            ; 02104B18 6301feeb
	ldr      r0, [r4, #0x8c]          ; 02104B1C 8c0094e5
	mov      r1, r6                   ; 02104B20 0610a0e1
	ldr      r0, [r0, #0x2c]          ; 02104B24 2c0090e5
	bl       ObjFlagsClear            ; 02104B28 5f01feeb
	ldr      r0, [r4, #0x8c]          ; 02104B2C 8c0094e5
	mov      r1, r6                   ; 02104B30 0610a0e1
	ldr      r0, [r0, #0x30]          ; 02104B34 300090e5
	bl       ObjFlagsClear            ; 02104B38 5b01feeb
	mov      sb, #1                   ; 02104B3C 0190a0e3
	mov      r7, r8                   ; 02104B40 0870a0e1


Sub_02104B44::
; General logic (not yet identified)
; arm at 0x02104B44, 0x68 bytes
; calls: Sub_0211470C, UiMsgSlotGetString, Sub_0208927C, Sub_020892A4, Sub_02104B44
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 02104B44 8c0094e5
	add      r0, r0, r8, lsl #1       ; 02104B48 880080e0
	add      r0, r0, #0x100           ; 02104B4C 010c80e2
	ldrsh    r0, [r0, #0xf0]          ; 02104B50 f00fd0e1
	lsl      r0, r0, #1               ; 02104B54 8000a0e1
	bl       Sub_0211470C             ; 02104B58 eb3e00eb
	mov      r2, r0                   ; 02104B5C 0020a0e1
	mov      r0, r4                   ; 02104B60 0400a0e1
	mov      r1, sb                   ; 02104B64 0910a0e1
	bl       UiMsgSlotGetString       ; 02104B68 750dffeb
	ldr      r2, [r4, #0x8c]          ; 02104B6C 8c2094e5
	mov      r1, r7                   ; 02104B70 0710a0e1
	ldr      r6, [r2]                 ; 02104B74 006092e5
	lsl      r2, r8, #4               ; 02104B78 0822a0e1
	str      r5, [sp]                 ; 02104B7C 00508de5
	str      r0, [sp, #4]             ; 02104B80 04008de5
	mov      r0, r6                   ; 02104B84 0600a0e1
	mov      r3, r7                   ; 02104B88 0730a0e1
	bl       Sub_0208927C             ; 02104B8C ba11feeb
	mov      r0, r6                   ; 02104B90 0600a0e1
	bl       Sub_020892A4             ; 02104B94 c211feeb
	add      r0, r8, #1               ; 02104B98 010088e2
	lsl      r0, r0, #0x10            ; 02104B9C 0008a0e1
	asr      r8, r0, #0x10            ; 02104BA0 4088a0e1
	cmp      r8, #5                   ; 02104BA4 050058e3
	blt      Sub_02104B44             ; 02104BA8 e5ffffba


Sub_02104BAC::
; General logic (not yet identified)
; arm at 0x02104BAC, 0xDC bytes
; calls: Sub_020892D0, Sub_02104BAC, Sub_021146F8, Sub_0208927C, Sub_020892A4, Sprintf, Sub_020C7B44
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 02104BAC 8c0094e5
	add      r0, r0, r7, lsl #2       ; 02104BB0 070180e0
	ldr      r0, [r0, #4]             ; 02104BB4 040090e5
	bl       Sub_020892D0             ; 02104BB8 c411feeb
	add      r0, r7, #1               ; 02104BBC 010087e2
	lsl      r0, r0, #0x10            ; 02104BC0 0008a0e1
	asr      r7, r0, #0x10            ; 02104BC4 4078a0e1
	cmp      r7, #4                   ; 02104BC8 040057e3
	blt      Sub_02104BAC             ; 02104BCC f6ffffba
	ldrsh    r1, [fp, #0xc]           ; 02104BD0 fc10dbe1
	mov      r0, #0x24                ; 02104BD4 2400a0e3
	str      r1, [sp, #0x14]          ; 02104BD8 14108de5
	bl       Sub_021146F8             ; 02104BDC c53e00eb
	mov      r5, #0x25                ; 02104BE0 2550a0e3
	str      r0, [sp, #0x10]          ; 02104BE4 10008de5
	mov      r0, r5                   ; 02104BE8 0500a0e1
	bl       Sub_021146F8             ; 02104BEC c13e00eb
	mov      sl, #0                   ; 02104BF0 00a0a0e3
	ldr      r1, [r4, #0x8c]          ; 02104BF4 8c1094e5
	str      r0, [sp, #0xc]           ; 02104BF8 0c008de5
	ldr      r6, [r1, #0xc]           ; 02104BFC 0c6091e5
	sub      r5, r5, #0x26            ; 02104C00 265045e2
	add      r0, fp, #0xe             ; 02104C04 0e008be2
	str      r5, [sp]                 ; 02104C08 00508de5
	str      r0, [sp, #4]             ; 02104C0C 04008de5
	mov      r1, sl                   ; 02104C10 0a10a0e1
	mov      r0, r6                   ; 02104C14 0600a0e1
	mov      r2, sl                   ; 02104C18 0a20a0e1
	mov      r3, sl                   ; 02104C1C 0a30a0e1
	bl       Sub_0208927C             ; 02104C20 9511feeb
	mov      r0, r6                   ; 02104C24 0600a0e1
	bl       Sub_020892A4             ; 02104C28 9d11feeb
	add      r6, sp, #0x18            ; 02104C2C 18608de2
	ldrsb    r2, [fp, #0x3c]          ; 02104C30 dc23dbe1
	; ptr 0x0215B1F8
	ldr      r1, [pc, #0x4dc]         ; 02104C34 dc149fe5
	mov      r0, r6                   ; 02104C38 0600a0e1
	bl       Sprintf                  ; 02104C3C da66fceb
	ldr      r0, [r4, #0x8c]          ; 02104C40 8c0094e5
	mov      r1, sl                   ; 02104C44 0a10a0e1
	ldr      r7, [r0, #0x10]          ; 02104C48 107090e5
	mov      r2, #8                   ; 02104C4C 0820a0e3
	mov      r0, r7                   ; 02104C50 0700a0e1
	mov      r3, sl                   ; 02104C54 0a30a0e1
	stm      sp, {r5, r6}             ; 02104C58 60008de8
	bl       Sub_0208927C             ; 02104C5C 8611feeb
	mov      r0, r7                   ; 02104C60 0700a0e1
	bl       Sub_020892A4             ; 02104C64 8e11feeb
	mov      r0, fp                   ; 02104C68 0b00a0e1
	add      r1, sp, #0x20            ; 02104C6C 20108de2
	bl       Sub_020C7B44             ; 02104C70 b30bffeb
	ldr      r0, [sp, #0xc]           ; 02104C74 0c009de5
	add      r0, r0, #0x68            ; 02104C78 680080e2
	str      r0, [sp, #8]             ; 02104C7C 08008de5
	ldr      r0, [sp, #0x10]          ; 02104C80 10009de5
	add      r8, r0, #0x44            ; 02104C84 448080e2


Sub_02104C88::
; General logic (not yet identified)
; arm at 0x02104C88, 0x49C bytes
; calls: Sub_02104C88, Sub_020B8E2C, Sub_020B8F10, SpeciesGetInfo, Sub_020C6E30, Sub_02084F00
; called from 1 known site(s)
	.arm
	ldr      r0, [r4, #0x8c]          ; 02104C88 8c0094e5
	add      r1, r0, sl, lsl #1       ; 02104C8C 8a1080e0
	add      r1, r1, #0x100           ; 02104C90 011c81e2
	ldrsh    r1, [r1, #0xf0]          ; 02104C94 f01fd1e1
	cmp      r1, #7                   ; 02104C98 070051e3
	addls    pc, pc, r1, lsl #2       ; 02104C9C 01f18f90
	b        .loc_02105050            ; 02104CA0 ea0000ea
	.word    0xEA000006          ; 02104CA4
	.word    0xEA000019          ; 02104CA8
	.word    0xEA00002C          ; 02104CAC
	.word    0xEA000048          ; 02104CB0
	.word    0xEA000062          ; 02104CB4
	.word    0xEA00006E          ; 02104CB8
	.word    0xEA000081          ; 02104CBC
	.word    0xEA0000B1          ; 02104CC0
	.word    0xE3A01008          ; 02104CC4
	.word    0xE58D1000          ; 02104CC8
	.word    0xE3A01000          ; 02104CCC
	.word    0xE58D1004          ; 02104CD0
	.word    0xE59D100C          ; 02104CD4
	.word    0xE5900004          ; 02104CD8
	.word    0xE081520A          ; 02104CDC
	.word    0xE1A03805          ; 02104CE0
	.word    0xE1DB13F0          ; 02104CE4
	.word    0xE59D2010          ; 02104CE8
	.word    0xE1A03843          ; 02104CEC
	.word    0xEBFECE28          ; 02104CF0
	.word    0xE1DD12FA          ; 02104CF4
	.word    0xE1DD02FC          ; 02104CF8
	.word    0xE0810000          ; 02104CFC
	.word    0xE1A00800          ; 02104D00
	.word    0xE1A01840          ; 02104D04
	.word    0xE3510000          ; 02104D08
	.word    0xDA0000CF          ; 02104D0C
	.word    0xEA000026          ; 02104D10
	.word    0xE3A01008          ; 02104D14
	.word    0xE58D1000          ; 02104D18
	.word    0xE3A01000          ; 02104D1C
	.word    0xE58D1004          ; 02104D20
	.word    0xE59D100C          ; 02104D24
	.word    0xE5900004          ; 02104D28
	.word    0xE081520A          ; 02104D2C
	.word    0xE1A03805          ; 02104D30
	.word    0xE1DB13F2          ; 02104D34
	.word    0xE59D2010          ; 02104D38
	.word    0xE1A03843          ; 02104D3C
	.word    0xEBFECE14          ; 02104D40
	.word    0xE1DD12FE          ; 02104D44
	.word    0xE1DD03F0          ; 02104D48
	.word    0xE0810000          ; 02104D4C
	.word    0xE1A00800          ; 02104D50
	.word    0xE1A01840          ; 02104D54
	.word    0xE3510000          ; 02104D58
	.word    0xDA0000BB          ; 02104D5C
	.word    0xEA000012          ; 02104D60
	.word    0xE3A01008          ; 02104D64
	.word    0xE58D1000          ; 02104D68
	.word    0xE3A01000          ; 02104D6C
	.word    0xE58D1004          ; 02104D70
	.word    0xE59D100C          ; 02104D74
	.word    0xE5900004          ; 02104D78
	.word    0xE081520A          ; 02104D7C
	.word    0xE1A03805          ; 02104D80
	.word    0xE1DB13F4          ; 02104D84
	.word    0xE59D2010          ; 02104D88
	.word    0xE1A03843          ; 02104D8C
	.word    0xEBFECE00          ; 02104D90
	.word    0xE1DD13F2          ; 02104D94
	.word    0xE1DD03F4          ; 02104D98
	.word    0xE0810000          ; 02104D9C
	.word    0xE1A00800          ; 02104DA0
	.word    0xE1A01840          ; 02104DA4
	.word    0xE3510000          ; 02104DA8
	.word    0xDA0000A7          ; 02104DAC
	.word    0xE59F0364          ; 02104DB0
	.word    0xE1A02805          ; 02104DB4
	.word    0xE1510000          ; 02104DB8
	.word    0xA1A01000          ; 02104DBC
	.word    0xE594008C          ; 02104DC0
	.word    0xE1A03842          ; 02104DC4
	.word    0xE5900008          ; 02104DC8
	.word    0xE3A02000          ; 02104DCC
	.word    0xEBFECE1E          ; 02104DD0
	.word    0xEA00009D          ; 02104DD4
	.word    0xE3A05008          ; 02104DD8
	.word    0xE59D100C          ; 02104DDC
	.word    0xE58D5000          ; 02104DE0
	.word    0xE3A07000          ; 02104DE4
	.word    0xE58D7004          ; 02104DE8
	.word    0xE081620A          ; 02104DEC
	.word    0xE1A02806          ; 02104DF0
	.word    0xE1A03842          ; 02104DF4
	.word    0xE1DB13F6          ; 02104DF8
	.word    0xE5900004          ; 02104DFC
	.word    0xE59D2010          ; 02104E00
	.word    0xEBFECDE3          ; 02104E04
	.word    0xE594008C          ; 02104E08
	.word    0xE1A03806          ; 02104E0C
	.word    0xE5900008          ; 02104E10
	.word    0xE1A02007          ; 02104E14
	.word    0xE3A0100D          ; 02104E18
	.word    0xE1A03843          ; 02104E1C
	.word    0xEBFECE90          ; 02104E20
	.word    0xE1A00806          ; 02104E24
	.word    0xE1A03840          ; 02104E28
	.word    0xE594008C          ; 02104E2C
	.word    0xE1DB13F8          ; 02104E30
	.word    0xE5900008          ; 02104E34
	.word    0xE1A02005          ; 02104E38
	.word    0xEBFECDBB          ; 02104E3C
	.word    0xEA000082          ; 02104E40
	.word    0xE3A01008          ; 02104E44
	.word    0xE58D1000          ; 02104E48
	.word    0xE3A01000          ; 02104E4C
	.word    0xE58D1004          ; 02104E50
	.word    0xE59D100C          ; 02104E54
	.word    0xE5900004          ; 02104E58
	.word    0xE081120A          ; 02104E5C
	.word    0xE1A03801          ; 02104E60
	.word    0xE1DB13DD          ; 02104E64
	.word    0xE59D2010          ; 02104E68
	.word    0xE1A03843          ; 02104E6C
	.word    0xEBFECDC8          ; 02104E70
	.word    0xEA000075          ; 02104E74
	.word    0xE3A01008          ; 02104E78
	.word    0xE58D1000          ; 02104E7C
	.word    0xE3A06000          ; 02104E80
	.word    0xE58D6004          ; 02104E84
	.word    0xE59D100C          ; 02104E88
	.word    0xE5900004          ; 02104E8C
	.word    0xE081520A          ; 02104E90
	.word    0xE1A03805          ; 02104E94
	.word    0xE1DB13DA          ; 02104E98
	.word    0xE59D2010          ; 02104E9C
	.word    0xE1A03843          ; 02104EA0
	.word    0xEBFECDBB          ; 02104EA4
	.word    0xE1A00805          ; 02104EA8
	.word    0xE1A03840          ; 02104EAC
	.word    0xE594008C          ; 02104EB0
	.word    0xE1A02006          ; 02104EB4
	.word    0xE5900008          ; 02104EB8
	.word    0xE3A0100C          ; 02104EBC
	.word    0xEBFECE68          ; 02104EC0
	.word    0xEA000061          ; 02104EC4
	.word    0xE1DB00FC          ; 02104EC8
	.word    0xEBFE9E41          ; 02104ECC
	.word    0xE1A07000          ; 02104ED0
	.word    0xE59D0008          ; 02104ED4
	.word    0xE3A06000          ; 02104ED8
	.word    0xE080920A          ; 02104EDC
	.word    0xE3E05000          ; 02104EE0
	.word    0xE5970000          ; 02104EE4
	.word    0xE590002C          ; 02104EE8
	.word    0xE19010D6          ; 02104EEC
	.word    0xE1510005          ; 02104EF0
	.word    0x0A00001E          ; 02104EF4
	.word    0xE3A00004          ; 02104EF8
	.word    0xE28D2036          ; 02104EFC
	.word    0xEBFF07CA          ; 02104F00
	.word    0xE594008C          ; 02104F04
	.word    0xE0800106          ; 02104F08
	.word    0xE5900034          ; 02104F0C
	.word    0xEBFDFFA3          ; 02104F10
	.word    0xE2860003          ; 02104F14
	.word    0xEB003DF2          ; 02104F18
	.word    0xE5941020          ; 02104F1C
	.word    0xE594202C          ; 02104F20
	.word    0xE1A01801          ; 02104F24
	.word    0xE1A02802          ; 02104F28
	.word    0xE1DD34FA          ; 02104F2C
	.word    0xE1A01841          ; 02104F30
	.word    0xE1A02842          ; 02104F34
	.word    0xEBFECC4B          ; 02104F38
	.word    0xE594208C          ; 02104F3C
	.word    0xE3A01002          ; 02104F40
	.word    0xE0822106          ; 02104F44
	.word    0xE5820034          ; 02104F48
	.word    0xE594008C          ; 02104F4C
	.word    0xE0800106          ; 02104F50
	.word    0xE5900034          ; 02104F54
	.word    0xEBFE0053          ; 02104F58
	.word    0xE594008C          ; 02104F5C
	.word    0xE0881206          ; 02104F60
	.word    0xE0800106          ; 02104F64
	.word    0xE5900034          ; 02104F68
	.word    0xE1A02009          ; 02104F6C
	.word    0xEBFDFFBB          ; 02104F70
	.word    0xE2860001          ; 02104F74
	.word    0xE1A00800          ; 02104F78
	.word    0xE1A06840          ; 02104F7C
	.word    0xE3560002          ; 02104F80
	.word    0xBAFFFFD6          ; 02104F84
	.word    0xEA000030          ; 02104F88
	.word    0xE1DB00FC          ; 02104F8C
	.word    0xEBFE9E10          ; 02104F90
	.word    0xE1A07000          ; 02104F94
	.word    0xE59D0008          ; 02104F98
	.word    0xE3A09000          ; 02104F9C
	.word    0xE080620A          ; 02104FA0
	.word    0xE3E05000          ; 02104FA4
	.word    0xE5970000          ; 02104FA8
	.word    0xE590002C          ; 02104FAC
	.word    0xE0800009          ; 02104FB0
	.word    0xE1D010D2          ; 02104FB4
	.word    0xE1510005          ; 02104FB8
	.word    0x0A00001E          ; 02104FBC
	.word    0xE3A00004          ; 02104FC0
	.word    0xE28D2036          ; 02104FC4
	.word    0xEBFF0798          ; 02104FC8
	.word    0xE594008C          ; 02104FCC
	.word    0xE0800109          ; 02104FD0
	.word    0xE590003C          ; 02104FD4
	.word    0xEBFDFF71          ; 02104FD8
	.word    0xE2890005          ; 02104FDC
	.word    0xEB003DC0          ; 02104FE0
	.word    0xE5941020          ; 02104FE4
	.word    0xE594202C          ; 02104FE8
	.word    0xE1A01801          ; 02104FEC
	.word    0xE1A02802          ; 02104FF0
	.word    0xE1DD34FA          ; 02104FF4
	.word    0xE1A01841          ; 02104FF8
	.word    0xE1A02842          ; 02104FFC
	.word    0xEBFECC19          ; 02105000
	.word    0xE594208C          ; 02105004
	.word    0xE3A01002          ; 02105008
	.word    0xE0822109          ; 0210500C
	.word    0xE582003C          ; 02105010
	.word    0xE594008C          ; 02105014
	.word    0xE0800109          ; 02105018
	.word    0xE590003C          ; 0210501C
	.word    0xEBFE0021          ; 02105020
	.word    0xE594008C          ; 02105024
	.word    0xE0881209          ; 02105028
	.word    0xE0800109          ; 0210502C
	.word    0xE590003C          ; 02105030
	.word    0xE1A02006          ; 02105034
	.word    0xEBFDFF89          ; 02105038
	.word    0xE2890001          ; 0210503C
	.word    0xE1A00800          ; 02105040
	.word    0xE1A09840          ; 02105044
	.word    0xE3590002          ; 02105048
	.word    0xBAFFFFD5          ; 0210504C
.loc_02105050:
	add      r0, sl, #1               ; 02105050 01008ae2
	lsl      r0, r0, #0x10            ; 02105054 0008a0e1
	asr      sl, r0, #0x10            ; 02105058 40a8a0e1
	cmp      sl, #5                   ; 0210505C 05005ae3
	blt      Sub_02104C88             ; 02105060 08ffffba
	ldr      r0, [r4, #0x8c]          ; 02105064 8c0094e5
	ldrsh    r1, [fp, #0x28]          ; 02105068 f812dbe1
	ldrsh    r2, [fp, #0x2a]          ; 0210506C fa22dbe1
	ldr      r0, [r0, #0xf4]          ; 02105070 f40090e5
	bl       Sub_020B8E2C             ; 02105074 6ccffeeb
	ldr      r0, [r4, #0x8c]          ; 02105078 8c0094e5
	ldrsh    r1, [fp, #0x2c]          ; 0210507C fc12dbe1
	ldrsh    r2, [fp, #0x2e]          ; 02105080 fe22dbe1
	ldr      r0, [r0, #0xf8]          ; 02105084 f80090e5
	bl       Sub_020B8E2C             ; 02105088 67cffeeb
	ldr      r0, [r4, #0x8c]          ; 0210508C 8c0094e5
	ldrsh    r1, [fp, #0x28]          ; 02105090 f812dbe1
	ldrsh    r2, [fp, #0x2a]          ; 02105094 fa22dbe1
	ldr      r0, [r0, #0x124]         ; 02105098 240190e5
	bl       Sub_020B8F10             ; 0210509C 9bcffeeb
	ldr      r0, [r4, #0x8c]          ; 021050A0 8c0094e5
	ldrsh    r1, [fp, #0x2c]          ; 021050A4 fc12dbe1
	ldrsh    r2, [fp, #0x2e]          ; 021050A8 fe22dbe1
	ldr      r0, [r0, #0x128]         ; 021050AC 280190e5
	bl       Sub_020B8F10             ; 021050B0 96cffeeb
	ldr      r0, [sp, #0x14]          ; 021050B4 14009de5
	bl       SpeciesGetInfo           ; 021050B8 c69dfeeb
	mov      r6, r0                   ; 021050BC 0060a0e1
	ldr      r1, [r6]                 ; 021050C0 001096e5
	add      r5, sp, #0x36            ; 021050C4 36508de2
	ldrsb    r1, [r1, #3]             ; 021050C8 d310d1e1
	mov      r0, #0                   ; 021050CC 0000a0e3
	mov      r2, r5                   ; 021050D0 0520a0e1
	bl       Sub_020C6E30             ; 021050D4 5507ffeb
	ldr      r0, [r4, #0x8c]          ; 021050D8 8c0094e5
	ldrsh    r1, [sp, #0x36]          ; 021050DC f613dde1
	ldr      r0, [r0, #0x2c]          ; 021050E0 2c0090e5
	bl       Sub_02084F00             ; 021050E4 85fffdeb
	ldr      r0, [r6]                 ; 021050E8 000096e5
	mov      r2, r5                   ; 021050EC 0520a0e1
	ldrsb    r1, [r0, #2]             ; 021050F0 d210d0e1
	mov      r0, #2                   ; 021050F4 0200a0e3
	bl       Sub_020C6E30             ; 021050F8 4c07ffeb
	ldr      r0, [r4, #0x8c]          ; 021050FC 8c0094e5
	ldrsh    r1, [sp, #0x3e]          ; 02105100 fe13dde1
	ldr      r0, [r0, #0x28]          ; 02105104 280090e5
	bl       Sub_02084F00             ; 02105108 7cfffdeb
	add      sp, sp, #0x50            ; 0210510C 50d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02105110 f88fbde8
	.word    0x0215B1F4          ; 02105114
	.word    0x0215B1F8          ; 02105118
	.word    0x000003E7          ; 0210511C
	.word    0xE92D000F          ; 02105120


Display_02105124::
; General logic (not yet identified)
; arm at 0x02105124, 0x90 bytes, class: display
; calls: TaskCreate, Display_021051FC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02105124 08402de9
	; func pointer
	ldr      r0, [pc, #0x5c]          ; 02105128 5c009fe5
	mov      r1, #0x200               ; 0210512C 021ca0e3
	bl       TaskCreate               ; 02105130 bdcffdeb
	; func pointer
	ldr      r2, [pc, #0x54]          ; 02105134 54209fe5
	ldr      r1, [pc, #0x54]          ; 02105138 54109fe5
	str      r2, [r0, #0x10]          ; 0210513C 102080e5
	ldr      r2, [r0, #0x14]          ; 02105140 142090e5
	ldr      r0, [sp, #8]             ; 02105144 08009de5
	str      r2, [r1]                 ; 02105148 002081e5
	ldr      r2, [sp, #0xc]           ; 0210514C 0c209de5
	str      r0, [r1, #0x20]          ; 02105150 200081e5
	ldr      r0, [sp, #0x10]          ; 02105154 10009de5
	str      r2, [r1, #0x24]          ; 02105158 242081e5
	ldr      r2, [sp, #0x14]          ; 0210515C 14209de5
	str      r0, [r1, #0x28]          ; 02105160 280081e5
	ldrsh    r0, [sp, #0x18]          ; 02105164 f801dde1
	str      r2, [r1, #0x2c]          ; 02105168 2c2081e5
	ldrsh    r2, [sp, #0x1a]          ; 0210516C fa21dde1
	strh     r0, [r1, #0x30]          ; 02105170 b003c1e1
	mov      r0, #0                   ; 02105174 0000a0e3
	strh     r2, [r1, #0x32]          ; 02105178 b223c1e1
	bl       Display_021051FC         ; 0210517C 1e0000eb
	pop      {r3, lr}                 ; 02105180 0840bde8
	add      sp, sp, #0x10            ; 02105184 10d08de2
	bx       lr                       ; 02105188 1eff2fe1
	; func pointer -> Sub_02105368
	.word    0x02105368          ; 0210518C
	; func pointer -> Display_021053A8
	.word    0x021053A8          ; 02105190
	.word    0x0223BB2C          ; 02105194
	.word    0xE59F0010          ; 02105198
	.word    0xE5900000          ; 0210519C
	.word    0xE3500000          ; 021051A0
	.word    0x03A00001          ; 021051A4
	.word    0x13A00000          ; 021051A8
	.word    0xE12FFF1E          ; 021051AC
	.word    0x0223BB2C          ; 021051B0


Display_021051B4::
; General logic (not yet identified)
; arm at 0x021051B4, 0x48 bytes, class: display
; calls: Sub_020BBA54
; called from 0 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 021051B4 00402de9
	sub      sp, sp, #0x14            ; 021051B8 14d04de2
	mov      r2, #0x11                ; 021051BC 1120a0e3
	add      r1, sp, #4               ; 021051C0 04108de2
	sub      ip, sp, #0xc             ; 021051C4 0cc04de2
	str      r2, [sp, #4]             ; 021051C8 04208de5
	str      r0, [sp, #8]             ; 021051CC 08008de5
	ldm      r1, {r0, r1, r2, r3}     ; 021051D0 0f0091e8
	stm      ip, {r0, r1, r2, r3}     ; 021051D4 0f008ce8
	mov      r0, #0                   ; 021051D8 0000a0e3
	ldm      ip, {r1, r2, r3}         ; 021051DC 0e009ce8
	bl       Sub_020BBA54             ; 021051E0 1bdafeeb
	add      sp, sp, #0x14            ; 021051E4 14d08de2
	ldm      sp!, {pc}                ; 021051E8 0080bde8
	.word    0xE59FC004          ; 021051EC
	.word    0xE3A00000          ; 021051F0
	.word    0xE12FFF1C          ; 021051F4
	; func pointer -> Sub_020BBA38
	.word    0x020BBA38          ; 021051F8


Display_021051FC::
; General logic (not yet identified)
; arm at 0x021051FC, 0xFC bytes, class: display
; calls: ModeChange, Thunk_0207B418
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 021051FC f0432de9
	sub      sp, sp, #0xcc            ; 02105200 ccd04de2
	ldr      r4, [pc, #0x140]         ; 02105204 40419fe5
	mov      r5, #0                   ; 02105208 0050a0e3
	strh     r5, [r4, #0x1c]          ; 0210520C bc51c4e1
	cmp      r0, #1                   ; 02105210 010050e3
	bne      .loc_02105238            ; 02105214 0700001a
	mov      r0, #9                   ; 02105218 0900a0e3
	bl       ModeChange               ; 0210521C 3afafdeb
	mov      r0, r5                   ; 02105220 0500a0e1
	mov      r2, r5                   ; 02105224 0520a0e1
	mov      r1, #0xf                 ; 02105228 0f10a0e3
	bl       Thunk_0207B418           ; 0210522C 79d8fdeb
	mov      r0, #1                   ; 02105230 0100a0e3
	strh     r0, [r4, #0x1c]          ; 02105234 bc01c4e1
.loc_02105238:
	ldr      r1, [pc, #0x10c]         ; 02105238 0c119fe5
	mov      r0, #0                   ; 0210523C 0000a0e3
	strh     r0, [r1, #0xc]           ; 02105240 bc00c1e1
	strh     r0, [r1, #0xe]           ; 02105244 be00c1e1
	sub      r2, r0, #2               ; 02105248 022040e2
	str      r2, [r1, #4]             ; 0210524C 042081e5
	str      r2, [r1, #8]             ; 02105250 082081e5
	sub      r2, r0, #1               ; 02105254 012040e2
	strh     r2, [r1, #0x10]          ; 02105258 b021c1e1
	strh     r2, [r1, #0x12]          ; 0210525C b221c1e1
	mov      r2, #0x1040              ; 02105260 412da0e3
	strh     r2, [r1, #0x14]          ; 02105264 b421c1e1
	strh     r2, [r1, #0x16]          ; 02105268 b621c1e1
	strh     r0, [r1, #0x18]          ; 0210526C b801c1e1
	strh     r0, [r1, #0x1a]          ; 02105270 ba01c1e1
	ldr      sb, [r1, #0x20]          ; 02105274 209091e5
	ldr      r8, [r1, #0x24]          ; 02105278 248091e5
	ldr      r7, [r1, #0x28]          ; 0210527C 287091e5
	ldr      r6, [r1, #0x2c]          ; 02105280 2c6091e5
	ldr      ip, [pc, #0xc4]          ; 02105284 c4c09fe5
	ldr      r5, [pc, #0xc4]          ; 02105288 c4509fe5
	ldr      r4, [pc, #0xc4]          ; 0210528C c4409fe5
	ldr      r3, [pc, #0xc4]          ; 02105290 c4309fe5
	ldr      r2, [pc, #0xc4]          ; 02105294 c4209fe5
	ldr      r1, [pc, #0xc4]          ; 02105298 c4109fe5
	mov      lr, #0x6a                ; 0210529C 6ae0a0e3
	str      r5, [sp, #0x80]          ; 021052A0 80508de5
	str      r3, [sp, #0x88]          ; 021052A4 88308de5
	str      sb, [sp, #0x60]          ; 021052A8 60908de5
	str      r8, [sp, #0x64]          ; 021052AC 64808de5
	str      r7, [sp, #0x68]          ; 021052B0 68708de5
	str      r6, [sp, #0x6c]          ; 021052B4 6c608de5
	str      r0, [sp, #0x70]          ; 021052B8 70008de5
	str      lr, [sp, #0x74]          ; 021052BC 74e08de5
	strh     r0, [sp, #0x78]          ; 021052C0 b807cde1
	strh     r0, [sp, #0x7a]          ; 021052C4 ba07cde1
	str      ip, [sp, #0x7c]          ; 021052C8 7cc08de5
	str      r4, [sp, #0x84]          ; 021052CC 84408de5
	str      r2, [sp, #0x8c]          ; 021052D0 8c208de5
	str      r1, [sp, #0x90]          ; 021052D4 90108de5
	str      r0, [sp, #0x94]          ; 021052D8 94008de5
	str      r0, [sp, #0x98]          ; 021052DC 98008de5
	str      r0, [sp, #0x9c]          ; 021052E0 9c008de5
	str      r0, [sp, #0xa0]          ; 021052E4 a0008de5
	str      r0, [sp, #0xa4]          ; 021052E8 a4008de5
	str      r0, [sp, #0xb0]          ; 021052EC b0008de5
	mov      r3, r0                   ; 021052F0 0030a0e1
	add      r5, sp, #0x60            ; 021052F4 60508de2


Sub_021052F8::
; Contains a loop
; arm at 0x021052F8, 0x70 bytes
; calls: Sub_021052F8, Sub_020BB588
; called from 1 known site(s)
	.arm
	add      r1, r0, #1               ; 021052F8 011080e2
	lsl      r1, r1, #0x10            ; 021052FC 0118a0e1
	add      r2, r5, r0, lsl #2       ; 02105300 002185e0
	asr      r0, r1, #0x10            ; 02105304 4108a0e1
	str      r3, [r2, #0x54]          ; 02105308 543082e5
	cmp      r0, #6                   ; 0210530C 060050e3
	blt      Sub_021052F8             ; 02105310 f8ffffba
	sub      lr, sp, #0xc             ; 02105314 0ce04de2
	mov      ip, lr                   ; 02105318 0ec0a0e1
	mov      r4, #6                   ; 0210531C 0640a0e3
.loc_02105320:
	ldm      r5!, {r0, r1, r2, r3}    ; 02105320 0f00b5e8
	stm      ip!, {r0, r1, r2, r3}    ; 02105324 0f00ace8
	subs     r4, r4, #1               ; 02105328 014054e2
	bne      .loc_02105320            ; 0210532C fbffff1a
	ldm      r5, {r0, r1, r2}         ; 02105330 070095e8
	stm      ip, {r0, r1, r2}         ; 02105334 07008ce8
	mov      r0, #0                   ; 02105338 0000a0e3
	ldm      lr, {r1, r2, r3}         ; 0210533C 0e009ee8
	bl       Sub_020BB588             ; 02105340 90d8feeb
	add      sp, sp, #0xcc            ; 02105344 ccd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02105348 f083bde8
	.word    0x0223BB2C          ; 0210534C
	.word    0x0223BB30          ; 02105350
	.word    0x0223BB40          ; 02105354
	.word    0x0223BB38          ; 02105358
	.word    0x0223BB3C          ; 0210535C
	.word    0x0223BB44          ; 02105360
	.word    0x0223BB5C          ; 02105364


Sub_02105368::
; General logic (not yet identified)
; arm at 0x02105368, 0x40 bytes
; calls: Sub_020BBA1C, TaskFindById, Sub_02079118, TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02105368 08402de9
	mov      r0, #0                   ; 0210536C 0000a0e3
	bl       Sub_020BBA1C             ; 02105370 a9d9feeb
	cmp      r0, #1                   ; 02105374 010050e3
	popne    {r3, pc}                 ; 02105378 0880bd18
	ldr      r0, [pc, #0x20]          ; 0210537C 20009fe5
	ldr      r0, [r0]                 ; 02105380 000090e5
	cmp      r0, #0                   ; 02105384 000050e3
	beq      .loc_02105398            ; 02105388 0200000a
	bl       TaskFindById             ; 0210538C 72cffdeb
	bl       Sub_02079118             ; 02105390 60cffdeb
	pop      {r3, pc}                 ; 02105394 0880bde8
.loc_02105398:
	bl       TaskGetCurrent           ; 02105398 68cffdeb
	bl       Sub_02079118             ; 0210539C 5dcffdeb
	pop      {r3, pc}                 ; 021053A0 0880bde8
	.word    0x0223BB2C          ; 021053A4


Display_021053A8::
; General logic (not yet identified)
; arm at 0x021053A8, 0x30 bytes, class: display
; calls: Thunk_0207B41C, Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 021053A8 08402de9
	ldr      r0, [pc, #0x20]          ; 021053AC 20009fe5
	ldrsh    r0, [r0, #0x1c]          ; 021053B0 fc01d0e1
	cmp      r0, #1                   ; 021053B4 010050e3
	bne      .loc_021053C4            ; 021053B8 0100001a
	bl       Thunk_0207B41C           ; 021053BC 16d8fdeb
	bl       Display_02083B54         ; 021053C0 e3f9fdeb
.loc_021053C4:
	ldr      r0, [pc, #8]             ; 021053C4 08009fe5
	mov      r1, #0                   ; 021053C8 0010a0e3
	str      r1, [r0]                 ; 021053CC 001080e5
	pop      {r3, pc}                 ; 021053D0 0880bde8
	.word    0x0223BB2C          ; 021053D4


Sub_021053D8::
; General logic (not yet identified)
; arm at 0x021053D8, 0x44 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 021053D8 08402de9
	ldr      r0, [pc, #0x14]          ; 021053DC 14009fe5
	ldr      r0, [r0]                 ; 021053E0 000090e5
	cmp      r0, #0                   ; 021053E4 000050e3
	moveq    r0, #0                   ; 021053E8 0000a003
	popeq    {r3, pc}                 ; 021053EC 0880bd08
	bl       TaskFindById             ; 021053F0 59cffdeb
	pop      {r3, pc}                 ; 021053F4 0880bde8
	.word    0x0223BB60          ; 021053F8
	.word    0xE3A01000          ; 021053FC
	.word    0xE3E02000          ; 02105400
	.word    0xE5802000          ; 02105404
	.word    0xE1C010B8          ; 02105408
	.word    0xE1C010BA          ; 0210540C
	.word    0xE1C010BC          ; 02105410
	.word    0xE1C010BE          ; 02105414
	.word    0xE12FFF1E          ; 02105418


CacheMpu_0210541C::
; General logic (not yet identified)
; arm at 0x0210541C, 0x68 bytes, class: cache_mpu
; calls: CacheMpu_02079040
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0210541C 70402de9
	ldr      r4, [pc, #0x50]          ; 02105420 50409fe5
	mov      r6, r0                   ; 02105424 0060a0e1
	ldr      r0, [r4]                 ; 02105428 000094e5
	mov      r5, r1                   ; 0210542C 0150a0e1
	cmp      r0, #0                   ; 02105430 000050e3
	movne    r0, #0                   ; 02105434 0000a013
	popne    {r4, r5, r6, pc}         ; 02105438 7080bd18
	; func pointer
	ldr      r0, [pc, #0x38]          ; 0210543C 38009fe5
	; ptr 0x02105908
	ldr      r1, [pc, #0x38]          ; 02105440 38109fe5
	mov      r2, #0x200               ; 02105444 022ca0e3
	bl       CacheMpu_02079040        ; 02105448 fccefdeb
	ldr      r2, [r0, #0x14]          ; 0210544C 142090e5
	mov      r1, #0                   ; 02105450 0010a0e3
	str      r2, [r4]                 ; 02105454 002084e5
	str      r1, [r0, #0x20]          ; 02105458 201080e5
	str      r1, [r0, #0x24]          ; 0210545C 241080e5
	str      r1, [r0, #0x30]          ; 02105460 301080e5
	str      r5, [r0, #0x28]          ; 02105464 285080e5
	str      r1, [r0, #0x1c]          ; 02105468 1c1080e5
	str      r6, [r0, #0x34]          ; 0210546C 346080e5
	mov      r0, #1                   ; 02105470 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02105474 7080bde8
	.word    0x0223BB60          ; 02105478
	; func pointer -> Sub_021054DC
	.word    0x021054DC          ; 0210547C
	.word    0x02105908          ; 02105480


Sub_02105484::
; General logic (not yet identified)
; arm at 0x02105484, 0x18 bytes
; calls: Sub_021053D8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02105484 08402de9
	bl       Sub_021053D8             ; 02105488 d2ffffeb
	cmp      r0, #0                   ; 0210548C 000050e3
	ldrne    r0, [r0, #0x20]          ; 02105490 20009015
	mvneq    r0, #0                   ; 02105494 0000e003
	pop      {r3, pc}                 ; 02105498 0880bde8


Sub_0210549C::
; General logic (not yet identified)
; arm at 0x0210549C, 0x40 bytes
; calls: Sub_021053D8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0210549C 08402de9
	bl       Sub_021053D8             ; 021054A0 ccffffeb
	cmp      r0, #0                   ; 021054A4 000050e3
	moveq    r0, #0                   ; 021054A8 0000a003
	ldrne    r1, [r0, #0x1c]          ; 021054AC 1c109015
	orrne    r1, r1, #1               ; 021054B0 01108113
	strne    r1, [r0, #0x1c]          ; 021054B4 1c108015
	movne    r0, #1                   ; 021054B8 0100a013
	pop      {r3, pc}                 ; 021054BC 0880bde8
	.word    0xE59F0010          ; 021054C0
	.word    0xE5900000          ; 021054C4
	.word    0xE3500000          ; 021054C8
	.word    0x03A00001          ; 021054CC
	.word    0x13A00000          ; 021054D0
	.word    0xE12FFF1E          ; 021054D4
	.word    0x0223BB60          ; 021054D8


Sub_021054DC::
; General logic (not yet identified)
; arm at 0x021054DC, 0x440 bytes
; calls: TaskGetCurrent, Sub_0210591C, ScreenEffectIsIdle, Thunk_020930A8, Sub_020DFF58, Sub_020931C0, Sub_02105EB0, Thunk_0207B370 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 021054DC f8432de9
	sub      sp, sp, #0x58            ; 021054E0 58d04de2
	mov      r4, #0                   ; 021054E4 0040a0e3
	bl       TaskGetCurrent           ; 021054E8 14cffdeb
	mov      r5, r0                   ; 021054EC 0050a0e1
	ldr      r2, [r5, #0x30]          ; 021054F0 302095e5
	cmp      r2, #0x7d0               ; 021054F4 7d0e52e3
	bgt      .loc_02105530            ; 021054F8 0c0000ca
	bge      .loc_02105768            ; 021054FC 990000aa
	cmp      r2, #0x3e8               ; 02105500 fa0f52e3
	bgt      .loc_0210551C            ; 02105504 040000ca
	bge      .loc_0210557C            ; 02105508 1b0000aa
	cmp      r2, #0                   ; 0210550C 000052e3
	beq      .loc_02105568            ; 02105510 1400000a
	add      sp, sp, #0x58            ; 02105514 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02105518 f883bde8
.loc_0210551C:
	ldr      r0, [pc, #0x3d8]         ; 0210551C d8039fe5
	cmp      r2, r0                   ; 02105520 000052e1
	beq      .loc_021055AC            ; 02105524 2000000a
	add      sp, sp, #0x58            ; 02105528 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0210552C f883bde8
.loc_02105530:
	ldr      r4, [pc, #0x3c8]         ; 02105530 c8439fe5
	cmp      r2, r4                   ; 02105534 040052e1
	bgt      .loc_02105554            ; 02105538 050000ca
	bge      .loc_021058C8            ; 0210553C e10000aa
	ldr      r0, [pc, #0x3bc]         ; 02105540 bc039fe5
	cmp      r2, r0                   ; 02105544 000052e1
	beq      .loc_0210587C            ; 02105548 cb00000a
	add      sp, sp, #0x58            ; 0210554C 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02105550 f883bde8
.loc_02105554:
	add      r1, r4, #0x64            ; 02105554 641084e2
	cmp      r2, r1                   ; 02105558 010052e1
	beq      .loc_021058E8            ; 0210555C e100000a
	add      sp, sp, #0x58            ; 02105560 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02105564 f883bde8
.loc_02105568:
	bl       Sub_0210591C             ; 02105568 eb0000eb
	mov      r0, #0x3e8               ; 0210556C fa0fa0e3
	add      sp, sp, #0x58            ; 02105570 58d08de2
	str      r0, [r5, #0x30]          ; 02105574 300085e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02105578 f883bde8
.loc_0210557C:
	mov      r0, #3                   ; 0210557C 0300a0e3
	bl       ScreenEffectIsIdle       ; 02105580 e6d0fdeb
	cmp      r0, #0                   ; 02105584 000050e3
	addeq    sp, sp, #0x58            ; 02105588 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0210558C f883bd08
	mov      r0, r4                   ; 02105590 0400a0e1
	bl       Thunk_020930A8           ; 02105594 c336feeb
	ldr      r0, [r5, #0x38]          ; 02105598 380095e5
	mov      r1, #1                   ; 0210559C 0110a0e3
	bl       Sub_020DFF58             ; 021055A0 6c6affeb
	ldr      r0, [pc, #0x350]         ; 021055A4 50039fe5
	str      r0, [r5, #0x30]          ; 021055A8 300085e5
.loc_021055AC:
	bl       Sub_020931C0             ; 021055AC 0337feeb
	mov      r6, r0                   ; 021055B0 0060a0e1
	ldr      r1, [r5, #0x28]          ; 021055B4 281095e5
	add      r0, r5, #0x40            ; 021055B8 400085e2
	bl       Sub_02105EB0             ; 021055BC 3b0200eb
	ldr      r0, [r5, #0x1c]          ; 021055C0 1c0095e5
	bic      r0, r0, #4               ; 021055C4 0400c0e3
	str      r0, [r5, #0x1c]          ; 021055C8 1c0085e5
	bl       Thunk_0207B370           ; 021055CC 67d7fdeb
	cmp      r0, #0                   ; 021055D0 000050e3
	beq      .loc_0210564C            ; 021055D4 1c00000a
	bl       TouchGetX                ; 021055D8 74d7fdeb
	mov      sb, r0                   ; 021055DC 0090a0e1
	bl       TouchGetY                ; 021055E0 76d7fdeb
	mov      r8, r0                   ; 021055E4 0080a0e1
	ldr      r0, [r5, #0x38]          ; 021055E8 380095e5
	mov      r1, r4                   ; 021055EC 0410a0e1
	mov      r2, sb                   ; 021055F0 0920a0e1
	mov      r3, r8                   ; 021055F4 0830a0e1
	bl       Sub_020E00F0             ; 021055F8 bc6affeb
	sub      r1, r4, #1               ; 021055FC 011044e2
	cmp      r0, r1                   ; 02105600 010050e1
	beq      .loc_02105618            ; 02105604 0300000a
	mov      r0, #2                   ; 02105608 0200a0e3
	sub      r6, r4, #2               ; 0210560C 026044e2
	bl       Sub_0208C1D4             ; 02105610 ef1afeeb
	b        .loc_0210566C            ; 02105614 140000ea
.loc_02105618:
	mov      r7, #1                   ; 02105618 0170a0e3
	ldr      r0, [r5, #0x38]          ; 0210561C 380095e5
	mov      r1, r7                   ; 02105620 0710a0e1
	mov      r2, sb                   ; 02105624 0920a0e1
	mov      r3, r8                   ; 02105628 0830a0e1
	bl       Sub_020E00F0             ; 0210562C af6affeb
	sub      r1, r7, #2               ; 02105630 021047e2
	cmp      r0, r1                   ; 02105634 010050e1
	ldrne    r0, [r5, #0x40]          ; 02105638 40009515
	cmpne    r0, #0                   ; 0210563C 00005013
	ldrgt    r0, [r5, #0x1c]          ; 02105640 1c0095c5
	subgt    r6, r7, #3               ; 02105644 036047c2
	b        .loc_02105664            ; 02105648 050000ea
.loc_0210564C:
	bl       Thunk_0207A3C0           ; 0210564C 5bd3fdeb
	tst      r0, #0x800               ; 02105650 020b10e3
	ldrne    r0, [r5, #0x40]          ; 02105654 40009515
	cmpne    r0, #0                   ; 02105658 00005013
	ldrgt    r0, [r5, #0x1c]          ; 0210565C 1c0095c5
	mvngt    r6, #1                   ; 02105660 0160e0c3
.loc_02105664:
	orrgt    r0, r0, #4               ; 02105664 040080c3
	strgt    r0, [r5, #0x1c]          ; 02105668 1c0085c5
.loc_0210566C:
	bl       Thunk_0207A3B0           ; 0210566C 4fd3fdeb
	tst      r0, #0xf0                ; 02105670 f00010e3
	bne      .loc_02105684            ; 02105674 0200001a
	bl       Sub_020936E4             ; 02105678 1938feeb
	cmp      r0, #0                   ; 0210567C 000050e3
	beq      .loc_0210568C            ; 02105680 0100000a
.loc_02105684:
	str      r4, [r5, #0x50]          ; 02105684 504085e5
	b        .loc_0210569C            ; 02105688 030000ea
.loc_0210568C:
	ldr      r0, [r5, #0x50]          ; 0210568C 500095e5
	cmp      r0, #0xf                 ; 02105690 0f0050e3
	addlt    r0, r0, #1               ; 02105694 010080b2
	strlt    r0, [r5, #0x50]          ; 02105698 500085b5
	.thumb
.loc_0210569C:
	movs     r3, r0                   ; 0210569C 0300
	b        .loc_02105D8E            ; 0210569E 76e3
	.word    0x13A0000F          ; 021056A0
	.word    0x15850050          ; 021056A4
	.word    0xE5950040          ; 021056A8
	.word    0xE3500000          ; 021056AC
	.word    0xDA000013          ; 021056B0
	.word    0xE5950050          ; 021056B4
	.word    0xE350000F          ; 021056B8
	.word    0x1A000010          ; 021056BC
	.word    0xE5951028          ; 021056C0
	.word    0xE1D504F8          ; 021056C4
	.word    0xE5911000          ; 021056C8
	.word    0xE1500001          ; 021056CC
	.word    0x0A00000B          ; 021056D0
	.word    0xE1C514B8          ; 021056D4
	.word    0xE5950028          ; 021056D8
	.word    0xE5953044          ; 021056DC
	.word    0xE1D020FC          ; 021056E0
	.word    0xE1D010FA          ; 021056E4
	.word    0xE1D504F8          ; 021056E8
	.word    0xE0821001          ; 021056EC
	.word    0xE0831281          ; 021056F0
	.word    0xE1D110D7          ; 021056F4
	.word    0xE1A01E01          ; 021056F8
	.word    0xE1A01E41          ; 021056FC
	.word    0xEBFE3181          ; 02105700
	.word    0xE3760003          ; 02105704
	.word    0x028DD058          ; 02105708
	.word    0x08BD83F8          ; 0210570C
	.word    0xE3A04001          ; 02105710
	.word    0xE1A00004          ; 02105714
	.word    0xEBFE3662          ; 02105718
	.word    0xE2440003          ; 0210571C
	.word    0xE1560000          ; 02105720
	.word    0x1A00000B          ; 02105724
	.word    0xE595001C          ; 02105728
	.word    0xE3100004          ; 0210572C
	.word    0x05854024          ; 02105730
	.word    0x0A000003          ; 02105734
	.word    0xE3A01002          ; 02105738
	.word    0xE1A00004          ; 0210573C
	.word    0xE5851024          ; 02105740
	.word    0xEBFE1AA2          ; 02105744
	.word    0xE59F01B0          ; 02105748
	.word    0xE28DD058          ; 0210574C
	.word    0xE5850030          ; 02105750
	.word    0xE8BD83F8          ; 02105754
	.word    0xE3A00E7D          ; 02105758
	.word    0xE28DD058          ; 0210575C
	.word    0xE5850030          ; 02105760
	.word    0xE8BD83F8          ; 02105764
	.arm
.loc_02105768:
	ldr      r0, [r5, #0x28]          ; 02105768 280095e5
	ldr      r0, [r0]                 ; 0210576C 000090e5
	bl       Sub_0210CE1C             ; 02105770 a91d00eb
	cmp      r0, #0                   ; 02105774 000050e3
	moveq    r6, #1                   ; 02105778 0160a003
	beq      .loc_02105790            ; 0210577C 0300000a
	ldr      r0, [r5, #0x28]          ; 02105780 280095e5
	ldr      r0, [r0]                 ; 02105784 000090e5
	bl       Sub_020AC8E4             ; 02105788 559cfeeb
	ldrsh    r6, [r0, #4]             ; 0210578C f460d0e1
.loc_02105790:
	mov      r3, #0xb                 ; 02105790 0b30a0e3
	sub      ip, r4, #1               ; 02105794 01c044e2
	add      r2, r5, #0x4c            ; 02105798 4c2085e2
	mov      r1, #0x80                ; 0210579C 8010a0e3
	mov      r0, r6                   ; 021057A0 0600a0e1
	str      r4, [sp, #0xc]           ; 021057A4 0c408de5
	str      r4, [sp, #0x10]          ; 021057A8 10408de5
	str      ip, [sp, #0x14]          ; 021057AC 14c08de5
	strb     r3, [sp, #0x18]          ; 021057B0 1830cde5
	strb     r3, [sp, #0x19]          ; 021057B4 1930cde5
	strb     r3, [sp, #0x1a]          ; 021057B8 1a30cde5
	str      r4, [sp, #0x1c]          ; 021057BC 1c408de5
	str      r4, [sp, #0x20]          ; 021057C0 20408de5
	str      r2, [sp, #0x30]          ; 021057C4 30208de5
	str      r1, [sp, #0x34]          ; 021057C8 34108de5
	str      r4, [sp, #0x38]          ; 021057CC 38408de5
	bl       MsgGetStringBank7        ; 021057D0 270300eb
	mov      r4, r0                   ; 021057D4 0040a0e1
	ldr      r0, [r5, #0x34]          ; 021057D8 340095e5
	mov      r1, #0x34                ; 021057DC 3410a0e3
	bl       MsgGetString             ; 021057E0 2180feeb
	str      r0, [sp]                 ; 021057E4 00008de5
	ldr      r0, [r5, #0x34]          ; 021057E8 340095e5
	mov      r1, #0x35                ; 021057EC 3510a0e3
	bl       MsgGetString             ; 021057F0 1d80feeb
	str      r0, [sp, #4]             ; 021057F4 04008de5
	ldr      r0, [r5, #0x34]          ; 021057F8 340095e5
	mov      r1, #0x11                ; 021057FC 1110a0e3
	bl       MsgGetString             ; 02105800 1980feeb
	ldr      r2, [sp, #0x34]          ; 02105804 34209de5
	mov      r1, #2                   ; 02105808 0210a0e3
	orr      r2, r2, #0x10000         ; 0210580C 012882e3
	str      r2, [sp, #0x34]          ; 02105810 34208de5
	str      r1, [sp, #0x24]          ; 02105814 24108de5
	str      r0, [sp, #8]             ; 02105818 08008de5
	ldr      r0, [r5, #0x28]          ; 0210581C 280095e5
	ldr      r2, [r5, #0x44]          ; 02105820 442095e5
	ldrsh    r1, [r0, #0xc]           ; 02105824 fc10d0e1
	ldrsh    r0, [r0, #0xa]           ; 02105828 fa00d0e1
	add      r0, r1, r0               ; 0210582C 000081e0
	add      r0, r2, r0, lsl #5       ; 02105830 800282e0
	ldrsb    r0, [r0, #7]             ; 02105834 d700d0e1
	add      r2, sp, #0               ; 02105838 00208de2
	mov      r1, r4                   ; 0210583C 0410a0e1
	lsl      r0, r0, #0x18            ; 02105840 000ca0e1
	asrs     r0, r0, #0x1c            ; 02105844 400eb0e1
	cmpne    r6, #1                   ; 02105848 01005613
	ldreq    r0, [sp, #0x34]          ; 0210584C 34009d05
	orreq    r0, r0, #0x1000          ; 02105850 010a8003
	streq    r0, [sp, #0x34]          ; 02105854 34008d05
	add      r0, sp, #0xc             ; 02105858 0c008de2
	bl       Sub_02098EC0             ; 0210585C 974dfeeb
	ldr      r0, [r5, #0x38]          ; 02105860 380095e5
	mov      r1, #0                   ; 02105864 0010a0e3
	bl       Sub_020DFF58             ; 02105868 ba69ffeb
	ldr      r0, [pc, #0x90]          ; 0210586C 90009fe5
	add      sp, sp, #0x58            ; 02105870 58d08de2
	str      r0, [r5, #0x30]          ; 02105874 300085e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02105878 f883bde8
.loc_0210587C:
	bl       Sub_0209AB68             ; 0210587C b954feeb
	cmp      r0, #0                   ; 02105880 000050e3
	addeq    sp, sp, #0x58            ; 02105884 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02105888 f883bd08
	ldr      r0, [r5, #0x4c]          ; 0210588C 4c0095e5
	cmp      r0, #0                   ; 02105890 000050e3
	moveq    r0, #3                   ; 02105894 0300a003
	streq    r0, [r5, #0x24]          ; 02105898 24008505
	addeq    sp, sp, #0x58            ; 0210589C 58d08d02
	streq    r4, [r5, #0x30]          ; 021058A0 30408505
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 021058A4 f883bd08
	cmp      r0, #1                   ; 021058A8 010050e3
	moveq    r0, #4                   ; 021058AC 0400a003
	streq    r0, [r5, #0x24]          ; 021058B0 24008505
	streq    r4, [r5, #0x30]          ; 021058B4 30408505
	movne    r0, #0x3e8               ; 021058B8 fa0fa013
	add      sp, sp, #0x58            ; 021058BC 58d08de2
	strne    r0, [r5, #0x30]          ; 021058C0 30008515
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 021058C4 f883bde8
.loc_021058C8:
	ldr      r0, [r5, #0x24]          ; 021058C8 240095e5
	add      sp, sp, #0x58            ; 021058CC 58d08de2
	str      r0, [r5, #0x20]          ; 021058D0 200085e5
	ldr      r0, [r5, #0x1c]          ; 021058D4 1c0095e5
	tst      r0, #1                   ; 021058D8 010010e3
	addne    r0, r4, #0x64            ; 021058DC 64008412
	strne    r0, [r5, #0x30]          ; 021058E0 30008515
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 021058E4 f883bde8
.loc_021058E8:
	bl       Sub_02105C48             ; 021058E8 d60000eb
	mov      r0, r5                   ; 021058EC 0500a0e1
	bl       Sub_02079118             ; 021058F0 08cefdeb
	add      sp, sp, #0x58            ; 021058F4 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 021058F8 f883bde8
	.word    0x0000044C          ; 021058FC
	.word    0x00002328          ; 02105900
	.word    0x00000834          ; 02105904
	.word    0xE59F0008          ; 02105908
	.word    0xE3A01000          ; 0210590C
	.word    0xE5801000          ; 02105910
	.word    0xE12FFF1E          ; 02105914
	.word    0x0223BB60          ; 02105918


Sub_0210591C::
; General logic (not yet identified)
; arm at 0x0210591C, 0x6C bytes
; calls: ObjCreate, MsgAllocSlot, Sub_0208F134
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0210591C f84f2de9
	sub      sp, sp, #0x38            ; 02105920 38d04de2
	mov      fp, #0                   ; 02105924 00b0a0e3
	mov      r2, #0x41                ; 02105928 4120a0e3
	mov      r1, #1                   ; 0210592C 0110a0e3
	mov      r6, r0                   ; 02105930 0060a0e1
	str      r2, [sp, #0x14]          ; 02105934 14208de5
	add      r0, sp, #0x14            ; 02105938 14008de2
	str      fp, [sp, #0x18]          ; 0210593C 18b08de5
	str      fp, [sp, #0x1c]          ; 02105940 1cb08de5
	strb     r1, [sp, #0x2d]          ; 02105944 2d10cde5
	str      r0, [sp]                 ; 02105948 00008de5
	mov      r2, fp                   ; 0210594C 0b20a0e1
	mov      r3, fp                   ; 02105950 0b30a0e1
	mov      r0, #0x16                ; 02105954 1600a0e3
	bl       ObjCreate                ; 02105958 13fcfdeb
	str      r0, [r6, #0x3c]          ; 0210595C 3c0086e5
	bl       MsgAllocSlot             ; 02105960 1880feeb
	mov      r1, r0                   ; 02105964 0010a0e1
	mov      r4, #0x200               ; 02105968 024ca0e3
	mov      r0, r4                   ; 0210596C 0400a0e1
	str      r1, [r6, #0x2c]          ; 02105970 2c1086e5
	bl       Sub_0208F134             ; 02105974 ee25feeb
	add      r5, r4, #0x1b            ; 02105978 1b5084e2
	ldr      r4, [pc, #0x2b0]         ; 0210597C b0429fe5
	str      fp, [r6, #0x40]          ; 02105980 40b086e5
	str      fp, [r6, #0x44]          ; 02105984 44b086e5


Sub_02105988::
; General logic (not yet identified)
; arm at 0x02105988, 0x80 bytes
; calls: Sub_020AD3BC, Sub_02105988, HeapAlloc, AllocCountInc
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 02105988 0500a0e1
	bl       Sub_020AD3BC             ; 0210598C 8a9efeeb
	cmp      r0, #0                   ; 02105990 000050e3
	bgt      .loc_021059A4            ; 02105994 020000ca
	ldr      r0, [r6, #0x1c]          ; 02105998 1c0096e5
	tst      r0, #2                   ; 0210599C 020010e3
	beq      .loc_021059B0            ; 021059A0 0200000a
.loc_021059A4:
	ldr      r0, [r6, #0x40]          ; 021059A4 400096e5
	add      r0, r0, #1               ; 021059A8 010080e2
	str      r0, [r6, #0x40]          ; 021059AC 400086e5
.loc_021059B0:
	add      r5, r5, #1               ; 021059B0 015085e2
	cmp      r5, r4                   ; 021059B4 040055e1
	ble      Sub_02105988             ; 021059B8 f2ffffda
	ldr      r1, [r6, #0x40]          ; 021059BC 401096e5
	cmp      r1, #0                   ; 021059C0 000051e3
	streq    fp, [r6, #0x44]          ; 021059C4 44b08605
	beq      .loc_02105B84            ; 021059C8 6d00000a
	ldr      r0, [pc, #0x264]         ; 021059CC 64029fe5
	lsl      r1, r1, #5               ; 021059D0 8112a0e1
	ldr      r0, [r0]                 ; 021059D4 000090e5
	mov      r2, #4                   ; 021059D8 0420a0e3
	bl       HeapAlloc                ; 021059DC 3a8bfceb
	movs     r4, r0                   ; 021059E0 0040b0e1
	beq      .loc_021059EC            ; 021059E4 0000000a
	bl       AllocCountInc            ; 021059E8 cad1fdeb
.loc_021059EC:
	ldr      r5, [pc, #0x248]         ; 021059EC 48529fe5
	str      r4, [r6, #0x44]          ; 021059F0 444086e5
	sub      r0, r5, #0x21c           ; 021059F4 870f45e2
	str      r0, [sp, #0xc]           ; 021059F8 0c008de5
	add      r0, r5, #0xfc            ; 021059FC fc0085e2
	mov      r4, #0                   ; 02105A00 0040a0e3
	str      r0, [sp, #0x10]          ; 02105A04 10008de5


Sub_02105A08::
; General logic (not yet identified)
; arm at 0x02105A08, 0x240 bytes
; calls: Sub_020AD3BC, Sub_020AC8E4, Sub_0210CD64, MiCpuFill8, MsgGetStringBank7, Sub_020E9CAC, Sub_0210CCC8, SpeciesGetInfo ...
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 02105A08 0500a0e1
	bl       Sub_020AD3BC             ; 02105A0C 6a9efeeb
	mov      r8, r0                   ; 02105A10 0080a0e1
	cmp      r8, #0                   ; 02105A14 000058e3
	bgt      .loc_02105A28            ; 02105A18 020000ca
	ldr      r0, [r6, #0x1c]          ; 02105A1C 1c0096e5
	tst      r0, #2                   ; 02105A20 020010e3
	beq      .loc_02105B74            ; 02105A24 5200000a
.loc_02105A28:
	mov      r0, r5                   ; 02105A28 0500a0e1
	bl       Sub_020AC8E4             ; 02105A2C ac9bfeeb
	mov      r7, r0                   ; 02105A30 0070a0e1
	mov      r0, r5                   ; 02105A34 0500a0e1
	bl       Sub_0210CD64             ; 02105A38 c91c00eb
	mov      sl, r0                   ; 02105A3C 00a0a0e1
	bl       Sub_020AC8E4             ; 02105A40 a79bfeeb
	mov      sb, r0                   ; 02105A44 0090a0e1
	ldr      r0, [r6, #0x44]          ; 02105A48 440096e5
	lsl      r1, r4, #5               ; 02105A4C 8412a0e1
	strh     r5, [r0, r1]             ; 02105A50 b15080e1
	ldr      r0, [r6, #0x44]          ; 02105A54 440096e5
	ldrsh    r2, [r7, #4]             ; 02105A58 f420d7e1
	add      r0, r0, r4, lsl #5       ; 02105A5C 840280e0
	mov      r1, fp                   ; 02105A60 0b10a0e1
	strh     r2, [r0, #2]             ; 02105A64 b220c0e1
	ldr      r0, [r6, #0x44]          ; 02105A68 440096e5
	mov      r2, #0xd                 ; 02105A6C 0d20a0e3
	add      r0, r0, r4, lsl #5       ; 02105A70 840280e0
	strh     r8, [r0, #4]             ; 02105A74 b480c0e1
	ldr      r0, [r6, #0x44]          ; 02105A78 440096e5
	add      r0, r0, r4, lsl #5       ; 02105A7C 840280e0
	add      r0, r0, #0x12            ; 02105A80 120080e2
	bl       MiCpuFill8               ; 02105A84 3f09fceb
	ldr      r0, [r6, #0x44]          ; 02105A88 440096e5
	add      r0, r0, r4, lsl #5       ; 02105A8C 840280e0
	ldrsh    r0, [r0, #2]             ; 02105A90 f200d0e1
	bl       MsgGetStringBank7        ; 02105A94 760200eb
	ldr      r1, [r6, #0x44]          ; 02105A98 441096e5
	mov      r2, #0xc                 ; 02105A9C 0c20a0e3
	add      r1, r1, r4, lsl #5       ; 02105AA0 841281e0
	add      r1, r1, #0x12            ; 02105AA4 121081e2
	bl       Sub_020E9CAC             ; 02105AA8 7f90ffeb
	mov      r0, r5                   ; 02105AAC 0500a0e1
	bl       Sub_0210CCC8             ; 02105AB0 841c00eb
	bl       SpeciesGetInfo           ; 02105AB4 479bfeeb
	cmp      r0, #0                   ; 02105AB8 000050e3
	ldrne    r0, [r0]                 ; 02105ABC 00009015
	mov      r7, #2                   ; 02105AC0 0270a0e3
	cmpne    r0, #0                   ; 02105AC4 00005013
	ldrsbne  r1, [r0, #3]             ; 02105AC8 d310d011
	ldr      r0, [r6, #0x44]          ; 02105ACC 440096e5
	mov      r8, fp                   ; 02105AD0 0b80a0e1
	ldreq    r1, [sp, #0xc]           ; 02105AD4 0c109d05
	add      r0, r0, r4, lsl #5       ; 02105AD8 840280e0
	strb     r1, [r0, #6]             ; 02105ADC 0610c0e5
	mov      r0, r5                   ; 02105AE0 0500a0e1
	bl       Sub_0210CE1C             ; 02105AE4 cc1c00eb
	cmp      r0, #0                   ; 02105AE8 000050e3
	beq      .loc_02105B38            ; 02105AEC 1100000a
	mov      r0, sl                   ; 02105AF0 0a00a0e1
	bl       Sub_020AD508             ; 02105AF4 839efeeb
	cmp      r0, #0                   ; 02105AF8 000050e3
	movgt    r8, #1                   ; 02105AFC 0180a0c3
	cmp      sb, #0                   ; 02105B00 000059e3
	mov      r7, fp                   ; 02105B04 0b70a0e1
	beq      .loc_02105B38            ; 02105B08 0a00000a
	ldrsb    r0, [sb]                 ; 02105B0C d000d9e1
	cmp      r0, #4                   ; 02105B10 040050e3
	bne      .loc_02105B38            ; 02105B14 0700001a
	ldr      r0, [sb, #0xc]           ; 02105B18 0c0099e5
	ldrsh    r0, [r0]                 ; 02105B1C f000d0e1
	cmp      r0, #0                   ; 02105B20 000050e3
	beq      .loc_02105B38            ; 02105B24 0300000a
	mov      r0, sl                   ; 02105B28 0a00a0e1
	bl       Sub_020AD5A4             ; 02105B2C 9c9efeeb
	cmp      r0, #0                   ; 02105B30 000050e3
	moveq    r7, #1                   ; 02105B34 0170a003
.loc_02105B38:
	and      r1, r7, #0xf             ; 02105B38 0f1007e2
	lsl      r0, r8, #0x1c            ; 02105B3C 080ea0e1
	ldr      r2, [r6, #0x44]          ; 02105B40 442096e5
	add      r3, r2, r4, lsl #5       ; 02105B44 843282e0
	ldrsb    r2, [r3, #7]             ; 02105B48 d720d3e1
	bic      r2, r2, #0xf             ; 02105B4C 0f20c2e3
	orr      r1, r2, r1               ; 02105B50 011082e1
	strb     r1, [r3, #7]             ; 02105B54 0710c3e5
	ldr      r1, [r6, #0x44]          ; 02105B58 441096e5
	add      r2, r1, r4, lsl #5       ; 02105B5C 842281e0
	ldrsb    r1, [r2, #7]             ; 02105B60 d710d2e1
	add      r4, r4, #1               ; 02105B64 014084e2
	bic      r1, r1, #0xf0            ; 02105B68 f010c1e3
	orr      r0, r1, r0, lsr #24      ; 02105B6C 200c81e1
	strb     r0, [r2, #7]             ; 02105B70 0700c2e5
.loc_02105B74:
	ldr      r0, [sp, #0x10]          ; 02105B74 10009de5
	add      r5, r5, #1               ; 02105B78 015085e2
	cmp      r5, r0                   ; 02105B7C 000055e1
	ble      Sub_02105A08             ; 02105B80 a0ffffda
.loc_02105B84:
	add      r0, r6, #0x40            ; 02105B84 400086e2
	bl       Sub_02105F74             ; 02105B88 f90000eb
	ldr      r0, [r6, #0x34]          ; 02105B8C 340096e5
	mov      r1, #0x36                ; 02105B90 3610a0e3
	bl       MsgGetString             ; 02105B94 347ffeeb
	mov      r2, r0                   ; 02105B98 0020a0e1
	ldr      r0, [r6, #0x28]          ; 02105B9C 280096e5
	add      r1, r6, #0x40            ; 02105BA0 401086e2
	bl       Sub_02105DDC             ; 02105BA4 8c0000eb
	mov      r5, #0                   ; 02105BA8 0050a0e3
	mov      r4, #2                   ; 02105BAC 0240a0e3
	; ptr 0x0215B216
	ldr      r1, [pc, #0x88]          ; 02105BB0 88109fe5
	mov      r0, r5                   ; 02105BB4 0500a0e1
	mov      r2, r4                   ; 02105BB8 0420a0e1
	mov      r3, r5                   ; 02105BBC 0530a0e1
	str      r5, [sp]                 ; 02105BC0 00508de5
	bl       Sub_020DFEAC             ; 02105BC4 b868ffeb
	; ptr 0x0215B1FC
	ldr      r1, [pc, #0x74]          ; 02105BC8 74109fe5
	str      r0, [r6, #0x38]          ; 02105BCC 380086e5
	bl       Sub_020DFF38             ; 02105BD0 d868ffeb
	sub      r4, r4, #3               ; 02105BD4 034044e2
	mov      r1, #1                   ; 02105BD8 0110a0e3
	str      r4, [sp]                 ; 02105BDC 00408de5
	mov      r0, #7                   ; 02105BE0 0700a0e3
	stmib    sp, {r0, r5}             ; 02105BE4 21008de9
	mov      r0, r5                   ; 02105BE8 0500a0e1
	mov      r3, r5                   ; 02105BEC 0530a0e1
	mov      r2, r1                   ; 02105BF0 0120a0e1
	bl       Sub_020ECC44             ; 02105BF4 129cffeb
	str      r0, [r6, #0x54]          ; 02105BF8 540086e5
	ldrh     r2, [r0, #0x12]          ; 02105BFC b221d0e1
	mov      r1, #0x33                ; 02105C00 3310a0e3
	orr      r2, r2, #3               ; 02105C04 032082e3
	strh     r2, [r0, #0x12]          ; 02105C08 b221c0e1
	ldr      r0, [r6, #0x34]          ; 02105C0C 340096e5
	bl       MsgGetString             ; 02105C10 157ffeeb
	mov      r1, r0                   ; 02105C14 0010a0e1
	ldr      r0, [r6, #0x54]          ; 02105C18 540096e5
	bl       Sub_020ECEE0             ; 02105C1C af9cffeb
	mov      r0, #0xf                 ; 02105C20 0f00a0e3
	strh     r4, [r6, #0x48]          ; 02105C24 b844c6e1
	str      r0, [r6, #0x50]          ; 02105C28 500086e5
	add      sp, sp, #0x38            ; 02105C2C 38d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02105C30 f88fbde8
	.word    0x00000317          ; 02105C34
	.word    0x02173614          ; 02105C38
	.word    0x0000021B          ; 02105C3C
	.word    0x0215B216          ; 02105C40
	.word    0x0215B1FC          ; 02105C44


Sub_02105C48::
; General logic (not yet identified)
; arm at 0x02105C48, 0x7C bytes
; calls: ObjDestroy, Sub_0208F2F8, Thunk_02105EA4, AllocCountDec, HeapFree, Sub_020DFFD8, Sub_020ECE34
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02105C48 38402de9
	mov      r5, r0                   ; 02105C4C 0050a0e1
	ldr      r0, [r5, #0x3c]          ; 02105C50 3c0095e5
	mvn      r4, #0                   ; 02105C54 0040e0e3
	cmp      r0, r4                   ; 02105C58 040050e1
	beq      .loc_02105C68            ; 02105C5C 0100000a
	bl       ObjDestroy               ; 02105C60 4ffcfdeb
	str      r4, [r5, #0x3c]          ; 02105C64 3c4085e5
.loc_02105C68:
	bl       Sub_0208F2F8             ; 02105C68 a225feeb
	bl       Thunk_02105EA4           ; 02105C6C 8c0000eb
	ldr      r4, [r5, #0x44]          ; 02105C70 444095e5
	cmp      r4, #0                   ; 02105C74 000054e3
	beq      .loc_02105C9C            ; 02105C78 0700000a
	beq      .loc_02105C84            ; 02105C7C 0000000a
	bl       AllocCountDec            ; 02105C80 2ad1fdeb
.loc_02105C84:
	ldr      r0, [pc, #0x34]          ; 02105C84 34009fe5
	mov      r1, r4                   ; 02105C88 0410a0e1
	ldr      r0, [r0]                 ; 02105C8C 000090e5
	bl       HeapFree                 ; 02105C90 998afceb
	mov      r0, #0                   ; 02105C94 0000a0e3
	str      r0, [r5, #0x44]          ; 02105C98 440085e5
.loc_02105C9C:
	ldr      r0, [r5, #0x38]          ; 02105C9C 380095e5
	bl       Sub_020DFFD8             ; 02105CA0 cc68ffeb
	mvn      r1, #0                   ; 02105CA4 0010e0e3
	ldr      r0, [r5, #0x54]          ; 02105CA8 540095e5
	str      r1, [r5, #0x38]          ; 02105CAC 381085e5
	bl       Sub_020ECE34             ; 02105CB0 5f9cffeb
	mov      r0, #0                   ; 02105CB4 0000a0e3
	str      r0, [r5, #0x54]          ; 02105CB8 540085e5
	pop      {r3, r4, r5, pc}         ; 02105CBC 3880bde8
	.word    0x02173614          ; 02105CC0


Sub_02105CC4::
; General logic (not yet identified)
; arm at 0x02105CC4, 0x78 bytes
; calls: Sub_02093754, Sub_0209310C, Sub_02105D3C, Sub_02106018
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02105CC4 f04f2de9
	sub      sp, sp, #0xc             ; 02105CC8 0cd04de2
	bl       Sub_02093754             ; 02105CCC a036feeb
	movs     r7, r0                   ; 02105CD0 0070b0e1
	addeq    sp, sp, #0xc             ; 02105CD4 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02105CD8 f08fbd08
	add      r0, sp, #8               ; 02105CDC 08008de2
	add      r1, sp, #6               ; 02105CE0 06108de2
	add      r2, sp, #4               ; 02105CE4 04208de2
	bl       Sub_0209310C             ; 02105CE8 0735feeb
	ldrsh    r0, [sp, #8]             ; 02105CEC f800dde1
	mov      r6, #0                   ; 02105CF0 0060a0e3
	cmp      r0, #0                   ; 02105CF4 000050e3
	addle    sp, sp, #0xc             ; 02105CF8 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02105CFC f08fbdd8
	mov      fp, #9                   ; 02105D00 09b0a0e3
	mov      r5, r6                   ; 02105D04 0650a0e1
	mov      r4, r6                   ; 02105D08 0640a0e1
.loc_02105D0C:
	ldrsh    r0, [sp, #6]             ; 02105D0C f600dde1
	ldr      r1, [r7, #4]             ; 02105D10 041097e5
	add      r0, r6, r0               ; 02105D14 000086e0
	add      r8, r1, r0, lsl #5       ; 02105D18 808281e0
	ldrsb    r0, [r8, #6]             ; 02105D1C d600d8e1
	cmp      r0, #0                   ; 02105D20 000050e3
	movlt    sl, fp                   ; 02105D24 0ba0a0b1
	blt      Sub_02105D3C             ; 02105D28 030000ba
	mov      r1, r5                   ; 02105D2C 0510a0e1
	bl       Sub_02106018             ; 02105D30 b80000eb
	lsl      r0, r0, #0x10            ; 02105D34 0008a0e1
	asr      sl, r0, #0x10            ; 02105D38 40a8a0e1


Sub_02105D3C::
; General logic (not yet identified)
; arm at 0x02105D3C, 0xA0 bytes
; calls: Sub_0210CE1C, Sub_02093244, MsgGetStringBank7, Sub_02093398, Sub_0200801C, Sub_02093534
; called from 1 known site(s)
	.arm
	ldrsh    r0, [r8]                 ; 02105D3C f000d8e1
	ldrsh    sb, [r8, #2]             ; 02105D40 f290d8e1
	bl       Sub_0210CE1C             ; 02105D44 341c00eb
	cmp      r0, #0                   ; 02105D48 000050e3
	moveq    sl, #0x24                ; 02105D4C 24a0a003
	moveq    sb, #1                   ; 02105D50 0190a003
	mov      r1, sl                   ; 02105D54 0a10a0e1
	mov      r0, r6                   ; 02105D58 0600a0e1
	bl       Sub_02093244             ; 02105D5C 3835feeb
	mov      r0, sb                   ; 02105D60 0900a0e1
	bl       MsgGetStringBank7        ; 02105D64 c20100eb
	str      r0, [sp]                 ; 02105D68 00008de5
	mov      r0, r6                   ; 02105D6C 0600a0e1
	mov      r1, r4                   ; 02105D70 0410a0e1
	mov      r2, #0x18                ; 02105D74 1820a0e3
	mov      r3, r4                   ; 02105D78 0430a0e1
	bl       Sub_02093398             ; 02105D7C 8535feeb
	add      r0, r8, #8               ; 02105D80 080088e2
	mov      r1, r4                   ; 02105D84 0410a0e1
	mov      r2, #0xa                 ; 02105D88 0a20a0e3
	bl       Sub_0200801C             ; 02105D8C a208fceb
	ldrsh    r0, [r8, #4]             ; 02105D90 f400d8e1
	add      r1, r8, #8               ; 02105D94 081088e2
	mov      r2, #1                   ; 02105D98 0120a0e3
	bl       Sub_02093534             ; 02105D9C e435feeb
	add      r0, r8, #8               ; 02105DA0 080088e2
	str      r0, [sp]                 ; 02105DA4 00008de5
	mov      r0, r6                   ; 02105DA8 0600a0e1
	mov      r1, #2                   ; 02105DAC 0210a0e3
	mov      r2, #0x88                ; 02105DB0 8820a0e3
	mov      r3, r4                   ; 02105DB4 0430a0e1
	bl       Sub_02093398             ; 02105DB8 7635feeb
	add      r0, r6, #1               ; 02105DBC 010086e2
	lsl      r0, r0, #0x10            ; 02105DC0 0008a0e1
	ldrsh    r1, [sp, #8]             ; 02105DC4 f810dde1
	asr      r6, r0, #0x10            ; 02105DC8 4068a0e1
	cmp      r1, r0, asr #16          ; 02105DCC 400851e1
	bgt      .loc_02105D0C            ; 02105DD0 cdffffca
	add      sp, sp, #0xc             ; 02105DD4 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02105DD8 f08fbde8


Sub_02105DDC::
; General logic (not yet identified)
; arm at 0x02105DDC, 0xC8 bytes
; calls: Sub_02092E88, Sub_02092ECC, Sub_02092EF8, Thunk_020930A8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02105DDC f0412de9
	sub      sp, sp, #0x48            ; 02105DE0 48d04de2
	mov      r5, #0x200               ; 02105DE4 025ca0e3
	mov      r8, r0                   ; 02105DE8 0080a0e1
	mov      r0, r5                   ; 02105DEC 0500a0e1
	mov      r7, r1                   ; 02105DF0 0170a0e1
	mov      r6, r2                   ; 02105DF4 0260a0e1
	bl       Sub_02092E88             ; 02105DF8 2234feeb
	mov      r1, #0                   ; 02105DFC 0010a0e3
	mov      lr, #2                   ; 02105E00 02e0a0e3
	; func pointer
	ldr      r0, [pc, #0x94]          ; 02105E04 94009fe5
	mov      r4, #1                   ; 02105E08 0140a0e3
	str      r0, [sp, #4]             ; 02105E0C 04008de5
	strh     r5, [sp, #0x18]          ; 02105E10 b851cde1
	mov      r3, #4                   ; 02105E14 0430a0e3
	str      r1, [sp]                 ; 02105E18 00108de5
	str      r1, [sp, #8]             ; 02105E1C 08108de5
	str      r1, [sp, #0x10]          ; 02105E20 10108de5
	str      lr, [sp, #0x14]          ; 02105E24 14e08de5
	strh     r4, [sp, #0x1a]          ; 02105E28 ba41cde1
	strh     lr, [sp, #0x1c]          ; 02105E2C bce1cde1
	strh     r1, [sp, #0x1e]          ; 02105E30 be11cde1
	strh     lr, [sp, #0x20]          ; 02105E34 b0e2cde1
	ldr      r2, [r7]                 ; 02105E38 002097e5
	add      r0, sp, #0               ; 02105E3C 00008de2
	strh     r4, [sp, #0x24]          ; 02105E40 b442cde1
	strh     r3, [sp, #0x26]          ; 02105E44 b632cde1
	strh     r2, [sp, #0x22]          ; 02105E48 b222cde1
	ldrsh    r2, [r8, #0xa]           ; 02105E4C fa20d8e1
	sub      ip, r3, #5               ; 02105E50 05c043e2
	orr      r5, lr, #0x1800          ; 02105E54 065b8ee3
	strh     r2, [sp, #0x28]          ; 02105E58 b822cde1
	ldrsh    r8, [r8, #0xc]           ; 02105E5C fc80d8e1
	mov      r3, #0x37                ; 02105E60 3730a0e3
	mov      r2, #0x10                ; 02105E64 1020a0e3
	strh     r8, [sp, #0x2a]          ; 02105E68 ba82cde1
	strh     ip, [sp, #0x2c]          ; 02105E6C bcc2cde1
	strh     r1, [sp, #0x34]          ; 02105E70 b413cde1
	str      r7, [sp, #0xc]           ; 02105E74 0c708de5
	str      r6, [sp, #0x3c]          ; 02105E78 3c608de5
	str      r5, [sp, #0x30]          ; 02105E7C 30508de5
	str      r3, [sp, #0x40]          ; 02105E80 40308de5
	strh     r2, [sp, #0x44]          ; 02105E84 b424cde1
	bl       Sub_02092ECC             ; 02105E88 0f34feeb
	bl       Sub_02092EF8             ; 02105E8C 1934feeb
	mov      r0, r4                   ; 02105E90 0400a0e1
	bl       Thunk_020930A8           ; 02105E94 8334feeb
	add      sp, sp, #0x48            ; 02105E98 48d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02105E9C f081bde8
	; func pointer -> Sub_02105CC4
	.word    0x02105CC4          ; 02105EA0


Thunk_02105EA4::
; Thunk/veneer: forwards control to another routine
; arm at 0x02105EA4, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02105EA4 00c09fe5
	bx       ip                       ; 02105EA8 1cff2fe1
	; func pointer -> Thunk_02092F3C
	.word    0x02092F3C          ; 02105EAC


Sub_02105EB0::
; General logic (not yet identified)
; arm at 0x02105EB0, 0x68 bytes
; calls: Sub_0209310C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02105EB0 38402de9
	mov      r5, r0                   ; 02105EB4 0050a0e1
	ldr      r0, [r5]                 ; 02105EB8 000095e5
	mov      r4, r1                   ; 02105EBC 0140a0e1
	cmp      r0, #0                   ; 02105EC0 000050e3
	bne      .loc_02105EE8            ; 02105EC4 0700001a
	mov      r0, #0                   ; 02105EC8 0000a0e3
	mvn      r1, #0                   ; 02105ECC 0010e0e3
	str      r1, [r4]                 ; 02105ED0 001084e5
	strh     r0, [r4, #8]             ; 02105ED4 b800c4e1
	strh     r0, [r4, #0xc]           ; 02105ED8 bc00c4e1
	strh     r0, [r4, #0xa]           ; 02105EDC ba00c4e1
	strh     r0, [r4, #0xe]           ; 02105EE0 be00c4e1
	pop      {r3, r4, r5, pc}         ; 02105EE4 3880bde8
.loc_02105EE8:
	add      r0, r4, #0xe             ; 02105EE8 0e0084e2
	add      r1, r4, #0xc             ; 02105EEC 0c1084e2
	add      r2, r4, #0xa             ; 02105EF0 0a2084e2
	bl       Sub_0209310C             ; 02105EF4 8434feeb
	ldrsh    r1, [r4, #0xc]           ; 02105EF8 fc10d4e1
	ldrsh    r0, [r4, #0xa]           ; 02105EFC fa00d4e1
	ldr      r2, [r5, #4]             ; 02105F00 042095e5
	add      r0, r1, r0               ; 02105F04 000081e0
	lsl      r0, r0, #5               ; 02105F08 8002a0e1
	ldrsh    r0, [r2, r0]             ; 02105F0C f00092e1
	str      r0, [r4]                 ; 02105F10 000084e5
	pop      {r3, r4, r5, pc}         ; 02105F14 3880bde8


Sub_02105F18::
; Leaf function (calls nothing)
; arm at 0x02105F18, 0x14 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 02105F18 08c09fe5
	add      r0, r0, #0x12            ; 02105F1C 120080e2
	add      r1, r1, #0x12            ; 02105F20 121081e2
	bx       ip                       ; 02105F24 1cff2fe1
	; func pointer -> Strlen_020CABAC
	.word    0x020CABAC          ; 02105F28


Sub_02105F2C::
; Leaf function (calls nothing)
; arm at 0x02105F2C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldrsh    r1, [r1]                 ; 02105F2C f010d1e1
	ldrsh    r0, [r0]                 ; 02105F30 f000d0e1
	cmp      r0, r1                   ; 02105F34 010050e1
	mvnlt    r0, #0                   ; 02105F38 0000e0b3
	bxlt     lr                       ; 02105F3C 1eff2fb1
	movgt    r0, #1                   ; 02105F40 0100a0c3
	movle    r0, #0                   ; 02105F44 0000a0d3
	bx       lr                       ; 02105F48 1eff2fe1


Sub_02105F4C::
; General logic (not yet identified)
; arm at 0x02105F4C, 0x28 bytes
; calls: Sub_02105F18, Sub_02105F2C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02105F4C 38402de9
	mov      r5, r0                   ; 02105F50 0050a0e1
	mov      r4, r1                   ; 02105F54 0140a0e1
	bl       Sub_02105F18             ; 02105F58 eeffffeb
	cmp      r0, #0                   ; 02105F5C 000050e3
	popne    {r3, r4, r5, pc}         ; 02105F60 3880bd18
	mov      r0, r5                   ; 02105F64 0500a0e1
	mov      r1, r4                   ; 02105F68 0410a0e1
	bl       Sub_02105F2C             ; 02105F6C eeffffeb
	pop      {r3, r4, r5, pc}         ; 02105F70 3880bde8


Sub_02105F74::
; General logic (not yet identified)
; arm at 0x02105F74, 0xA4 bytes
; calls: HeapAlloc, AllocCountInc, Sub_0201A5E8, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02105F74 38402de9
	movs     r4, r0                   ; 02105F78 0040b0e1
	ldrne    r0, [r4]                 ; 02105F7C 00009415
	cmpne    r0, #0                   ; 02105F80 00005013
	pople    {r3, r4, r5, pc}         ; 02105F84 3880bdd8
	ldr      r1, [r4]                 ; 02105F88 001094e5
	mov      r0, r1                   ; 02105F8C 0100a0e1
	clz      r0, r0                   ; 02105F90 100f6fe1
	rsb      r0, r0, #0x1f            ; 02105F94 1f0060e2
	cmp      r0, #0                   ; 02105F98 000050e3
	bgt      .loc_02105FA8            ; 02105F9C 010000ca
	mov      r1, #4                   ; 02105FA0 0410a0e3
	b        .loc_02105FBC            ; 02105FA4 040000ea
.loc_02105FA8:
	clz      r1, r1                   ; 02105FA8 111f6fe1
	rsb      r0, r1, #0x1f            ; 02105FAC 1f0061e2
	add      r0, r0, #1               ; 02105FB0 010080e2
	lsl      r0, r0, #2               ; 02105FB4 0001a0e1
	lsl      r1, r0, #1               ; 02105FB8 8010a0e1
.loc_02105FBC:
	ldr      r0, [pc, #0x4c]          ; 02105FBC 4c009fe5
	mov      r2, #4                   ; 02105FC0 0420a0e3
	ldr      r0, [r0]                 ; 02105FC4 000090e5
	bl       HeapAlloc                ; 02105FC8 bf89fceb
	movs     r5, r0                   ; 02105FCC 0050b0e1
	beq      .loc_02105FD8            ; 02105FD0 0000000a
	bl       AllocCountInc            ; 02105FD4 4fd0fdeb
.loc_02105FD8:
	str      r5, [sp]                 ; 02105FD8 00508de5
	ldr      r0, [r4, #4]             ; 02105FDC 040094e5
	ldr      r1, [r4]                 ; 02105FE0 001094e5
	; func pointer
	ldr      r3, [pc, #0x28]          ; 02105FE4 28309fe5
	mov      r2, #0x20                ; 02105FE8 2020a0e3
	bl       Sub_0201A5E8             ; 02105FEC 7d51fceb
	cmp      r5, #0                   ; 02105FF0 000055e3
	beq      .loc_02105FFC            ; 02105FF4 0000000a
	bl       AllocCountDec            ; 02105FF8 4cd0fdeb
.loc_02105FFC:
	ldr      r0, [pc, #0xc]           ; 02105FFC 0c009fe5
	mov      r1, r5                   ; 02106000 0510a0e1
	ldr      r0, [r0]                 ; 02106004 000090e5
	bl       HeapFree                 ; 02106008 bb89fceb
	pop      {r3, r4, r5, pc}         ; 0210600C 3880bde8
	.word    0x02173614          ; 02106010
	; func pointer -> Sub_02105F4C
	.word    0x02105F4C          ; 02106014


Sub_02106018::
; General logic (not yet identified)
; arm at 0x02106018, 0x50 bytes
; calls: Sub_020E0ED4
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 02106018 08402de9
	tst      r1, #2                   ; 0210601C 020011e3
	movne    r0, #0x1f                ; 02106020 1f00a013
	popne    {r3, pc}                 ; 02106024 0880bd18
	tst      r1, #8                   ; 02106028 080011e3
	movne    r0, #0x20                ; 0210602C 2000a013
	popne    {r3, pc}                 ; 02106030 0880bd18
	tst      r1, #4                   ; 02106034 040011e3
	movne    r0, #0x21                ; 02106038 2100a013
	popne    {r3, pc}                 ; 0210603C 0880bd18
	tst      r1, #0x10                ; 02106040 100011e3
	movne    r0, #0x22                ; 02106044 2200a013
	popne    {r3, pc}                 ; 02106048 0880bd18
	cmp      r0, #9                   ; 0210604C 090050e3
	movhs    r0, #0x23                ; 02106050 2300a023
	pophs    {r3, pc}                 ; 02106054 0880bd28
	lsl      r0, r0, #2               ; 02106058 0001a0e1
	add      r0, r0, #1               ; 0210605C 010080e2
	bl       Sub_020E0ED4             ; 02106060 9b6bffeb
	pop      {r3, pc}                 ; 02106064 0880bde8


Sub_02106068::
; General logic (not yet identified)
; arm at 0x02106068, 0x50 bytes
; calls: Sub_020E0EE8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02106068 08402de9
	tst      r1, #2                   ; 0210606C 020011e3
	movne    r0, #0x1f                ; 02106070 1f00a013
	popne    {r3, pc}                 ; 02106074 0880bd18
	tst      r1, #8                   ; 02106078 080011e3
	movne    r0, #0x20                ; 0210607C 2000a013
	popne    {r3, pc}                 ; 02106080 0880bd18
	tst      r1, #4                   ; 02106084 040011e3
	movne    r0, #0x21                ; 02106088 2100a013
	popne    {r3, pc}                 ; 0210608C 0880bd18
	tst      r1, #0x10                ; 02106090 100011e3
	movne    r0, #0x22                ; 02106094 2200a013
	popne    {r3, pc}                 ; 02106098 0880bd18
	cmp      r0, #7                   ; 0210609C 070050e3
	movhs    r0, #0x23                ; 021060A0 2300a023
	pophs    {r3, pc}                 ; 021060A4 0880bd28
	lsl      r0, r0, #2               ; 021060A8 0001a0e1
	add      r0, r0, #1               ; 021060AC 010080e2
	bl       Sub_020E0EE8             ; 021060B0 8c6bffeb
	pop      {r3, pc}                 ; 021060B4 0880bde8


Sub_021060B8::
; Uses multiply instructions
; Contains a loop
; arm at 0x021060B8, 0x6C bytes
; calls: Sub_02106124, Sub_02106130
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 021060B8 78402de9
	sub      sp, sp, #0x54            ; 021060BC 54d04de2
	; ptr 0x02145474
	ldr      r5, [pc, #0x88]          ; 021060C0 88509fe5
	add      r4, sp, #0               ; 021060C4 00408de2
	mov      r6, r0                   ; 021060C8 0060a0e1
	mov      ip, r1                   ; 021060CC 01c0a0e1
	mov      lr, #5                   ; 021060D0 05e0a0e3
.loc_021060D4:
	ldm      r5!, {r0, r1, r2, r3}    ; 021060D4 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 021060D8 0f00a4e8
	subs     lr, lr, #1               ; 021060DC 01e05ee2
	bne      .loc_021060D4            ; 021060E0 fbffff1a
	ldr      r0, [r5]                 ; 021060E4 000095e5
	cmp      r6, #7                   ; 021060E8 070056e3
	str      r0, [r4]                 ; 021060EC 000084e5
	addhs    sp, sp, #0x54            ; 021060F0 54d08d22
	movhs    r0, #0                   ; 021060F4 0000a023
	pophs    {r3, r4, r5, r6, pc}     ; 021060F8 7880bd28
	mov      r0, #0xc                 ; 021060FC 0c00a0e3
	mul      r3, r6, r0               ; 02106100 960003e0
	add      r0, sp, #4               ; 02106104 04008de2
	ldrsh    r0, [r0, r3]             ; 02106108 f30090e1
	cmp      ip, r0                   ; 0210610C 00005ce1
	blt      Sub_02106124             ; 02106110 030000ba
	add      r0, sp, #6               ; 02106114 06008de2
	ldrsh    r0, [r0, r3]             ; 02106118 f30090e1
	cmp      ip, r0                   ; 0210611C 00005ce1
	blt      Sub_02106130             ; 02106120 020000ba


Sub_02106124::
; General logic (not yet identified)
; arm at 0x02106124, 0xC bytes
; called from 1 known site(s)
	.arm
	add      sp, sp, #0x54            ; 02106124 54d08de2
	mov      r0, #0                   ; 02106128 0000a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0210612C 7880bde8


Sub_02106130::
; Leaf function (calls nothing)
; arm at 0x02106130, 0x24 bytes
; called from 1 known site(s)
	.arm
	add      r1, sp, #8               ; 02106130 08108de2
	ldrsh    r2, [r1, r3]             ; 02106134 f32091e1
	add      r0, sp, #0               ; 02106138 00008de2
	ldr      r1, [r0, r3]             ; 0210613C 031090e7
	add      r0, r2, ip, lsl #2       ; 02106140 0c0182e0
	blx      r1                       ; 02106144 31ff2fe1
	add      sp, sp, #0x54            ; 02106148 54d08de2
	pop      {r3, r4, r5, r6, pc}     ; 0210614C 7880bde8
	.word    0x02145474          ; 02106150


Sub_02106154::
; Leaf function (calls nothing)
; arm at 0x02106154, 0x14 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02106154 f0412de9
	mov      r8, r0                   ; 02106158 0080a0e1
	mov      r7, r1                   ; 0210615C 0170a0e1
	mov      r6, r2                   ; 02106160 0260a0e1
	mov      r4, #0                   ; 02106164 0040a0e3


Sub_02106168::
; General logic (not yet identified)
; arm at 0x02106168, 0x68 bytes
; calls: Sub_020E0FB0, Sub_02106168
; called from 1 known site(s)
	.arm
	lsl      r5, r4, #2               ; 02106168 0451a0e1
	mov      r0, r5                   ; 0210616C 0500a0e1
	bl       Sub_020E0FB0             ; 02106170 8e6bffeb
	cmp      r8, r0                   ; 02106174 000058e1
	bne      .loc_021061A8            ; 02106178 0a00001a
	cmp      r7, #0                   ; 0210617C 000057e3
	beq      .loc_02106190            ; 02106180 0200000a
	add      r0, r5, #1               ; 02106184 010085e2
	bl       Sub_020E0FB0             ; 02106188 886bffeb
	str      r0, [r7]                 ; 0210618C 000087e5
.loc_02106190:
	cmp      r6, #0                   ; 02106190 000056e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02106194 f081bd08
	add      r0, r5, #2               ; 02106198 020085e2
	bl       Sub_020E0FB0             ; 0210619C 836bffeb
	str      r0, [r6]                 ; 021061A0 000086e5
	pop      {r4, r5, r6, r7, r8, pc} ; 021061A4 f081bde8
.loc_021061A8:
	add      r4, r4, #1               ; 021061A8 014084e2
	cmp      r4, #0x28                ; 021061AC 280054e3
	blt      Sub_02106168             ; 021061B0 ecffffba
	cmp      r7, #0                   ; 021061B4 000057e3
	movne    r0, #0                   ; 021061B8 0000a013
	strne    r0, [r7]                 ; 021061BC 00008715
	cmp      r6, #0                   ; 021061C0 000056e3
	movne    r0, #0                   ; 021061C4 0000a013
	strne    r0, [r6]                 ; 021061C8 00008615
	pop      {r4, r5, r6, r7, r8, pc} ; 021061CC f081bde8


Sub_021061D0::
; General logic (not yet identified)
; arm at 0x021061D0, 0xC8 bytes
; calls: HeapAlloc, AllocCountInc, MiCpuFill8, Thunk_02088128, Sub_02087A48, Sub_02106298, Sub_0208AC90
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 021061D0 f0432de9
	sub      sp, sp, #0xc             ; 021061D4 0cd04de2
	mov      r8, r1                   ; 021061D8 0180a0e1
	movs     sb, r0                   ; 021061DC 0090b0e1
	cmpeq    r8, #0                   ; 021061E0 00005803
	addeq    sp, sp, #0xc             ; 021061E4 0cd08d02
	moveq    r0, #0                   ; 021061E8 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 021061EC f083bd08
	ldr      r0, [pc, #0x15c]         ; 021061F0 5c019fe5
	mov      r1, #0x14                ; 021061F4 1410a0e3
	ldr      r0, [r0]                 ; 021061F8 000090e5
	mov      r2, #4                   ; 021061FC 0420a0e3
	bl       HeapAlloc                ; 02106200 3189fceb
	movs     r7, r0                   ; 02106204 0070b0e1
	beq      .loc_02106210            ; 02106208 0000000a
	bl       AllocCountInc            ; 0210620C c1cffdeb
.loc_02106210:
	mov      r6, #0                   ; 02106210 0060a0e3
	mov      r5, #4                   ; 02106214 0450a0e3
	mov      r0, r7                   ; 02106218 0700a0e1
	mov      r1, r6                   ; 0210621C 0610a0e1
	mov      r2, r5                   ; 02106220 0520a0e1
	bl       MiCpuFill8               ; 02106224 5707fceb
	cmp      sb, #0                   ; 02106228 000059e3
	beq      .loc_021062B4            ; 0210622C 2000000a
	ldrsh    r0, [sb, #4]             ; 02106230 f400d9e1
	bl       Thunk_02088128           ; 02106234 bb07feeb
	ldrb     r0, [sb, #6]             ; 02106238 0600d9e5
	mov      r4, #1                   ; 0210623C 0140a0e3
	ldrsh    r2, [sb, #4]             ; 02106240 f420d9e1
	stm      sp, {r0, r6}             ; 02106244 41008de8
	ldr      r1, [sb]                 ; 02106248 001099e5
	mov      r0, r6                   ; 0210624C 0600a0e1
	mov      r3, r4                   ; 02106250 0430a0e1
	str      r6, [sp, #8]             ; 02106254 08608de5
	bl       Sub_02087A48             ; 02106258 fa05feeb
	ldrsb    r1, [sb, #7]             ; 0210625C d710d9e1
	str      r6, [r7, #4]             ; 02106260 046087e5
	cmp      r1, #0                   ; 02106264 000051e3
	blt      Sub_02106298             ; 02106268 0a0000ba
	ldrsb    r0, [sb, #6]             ; 0210626C d600d9e1
	ldrsb    r3, [sb, #9]             ; 02106270 d930d9e1
	ldrsb    r2, [sb, #8]             ; 02106274 d820d9e1
	lsl      r6, r0, #0x14            ; 02106278 006aa0e1
	lsl      ip, r3, #0xc             ; 0210627C 03c6a0e1
	mov      r0, r5                   ; 02106280 0500a0e1
	mov      r3, r4                   ; 02106284 0430a0e1
	add      r1, r1, r6, lsr #16      ; 02106288 261881e0
	str      ip, [sp]                 ; 0210628C 00c08de5
	bl       Sub_0208AC90             ; 02106290 7e12feeb
	str      r0, [r7, #4]             ; 02106294 040087e5


Sub_02106298::
; General logic (not yet identified)
; arm at 0x02106298, 0x94 bytes
; calls: Sub_020881FC, Thunk_02088128, Sub_02087A48, Sub_0210632C, Sub_0208AC90
; called from 1 known site(s)
	.arm
	ldrsh    r0, [sb, #4]             ; 02106298 f400d9e1
	bl       Sub_020881FC             ; 0210629C d607feeb
	ldr      r0, [sb]                 ; 021062A0 000099e5
	str      r0, [r7, #0xc]           ; 021062A4 0c0087e5
	ldr      r0, [r7]                 ; 021062A8 000097e5
	orr      r0, r0, #1               ; 021062AC 010080e3
	str      r0, [r7]                 ; 021062B0 000087e5
.loc_021062B4:
	cmp      r8, #0                   ; 021062B4 000058e3
	beq      .loc_02106348            ; 021062B8 2200000a
	ldrsh    r0, [r8, #4]             ; 021062BC f400d8e1
	bl       Thunk_02088128           ; 021062C0 9807feeb
	mov      r4, #1                   ; 021062C4 0140a0e3
	ldrb     r0, [r8, #6]             ; 021062C8 0600d8e5
	ldrsh    r2, [r8, #4]             ; 021062CC f420d8e1
	ldr      r1, [r8]                 ; 021062D0 001098e5
	str      r0, [sp]                 ; 021062D4 00008de5
	mov      r5, #0                   ; 021062D8 0050a0e3
	str      r5, [sp, #4]             ; 021062DC 04508de5
	mov      r0, r4                   ; 021062E0 0400a0e1
	mov      r3, r4                   ; 021062E4 0430a0e1
	str      r5, [sp, #8]             ; 021062E8 08508de5
	bl       Sub_02087A48             ; 021062EC d505feeb
	ldrsb    r6, [r8, #7]             ; 021062F0 d760d8e1
	str      r5, [r7, #8]             ; 021062F4 085087e5
	cmp      r6, #0                   ; 021062F8 000056e3
	blt      Sub_0210632C             ; 021062FC 0a0000ba
	ldrsb    r0, [r8, #6]             ; 02106300 d600d8e1
	ldrsb    r1, [r8, #9]             ; 02106304 d910d8e1
	ldrsb    r2, [r8, #8]             ; 02106308 d820d8e1
	lsl      r0, r0, #0x14            ; 0210630C 000aa0e1
	lsl      r5, r1, #0xc             ; 02106310 0156a0e1
	mov      r3, r4                   ; 02106314 0430a0e1
	add      r1, r6, r0, lsr #16      ; 02106318 201886e0
	mov      r0, #6                   ; 0210631C 0600a0e3
	str      r5, [sp]                 ; 02106320 00508de5
	bl       Sub_0208AC90             ; 02106324 5912feeb
	str      r0, [r7, #8]             ; 02106328 080087e5


Sub_0210632C::
; General logic (not yet identified)
; arm at 0x0210632C, 0x2C bytes
; calls: Sub_020881FC
; called from 1 known site(s)
	.arm
	ldrsh    r0, [r8, #4]             ; 0210632C f400d8e1
	bl       Sub_020881FC             ; 02106330 b107feeb
	ldr      r0, [r8]                 ; 02106334 000098e5
	str      r0, [r7, #0x10]          ; 02106338 100087e5
	ldr      r0, [r7]                 ; 0210633C 000097e5
	orr      r0, r0, #2               ; 02106340 020080e3
	str      r0, [r7]                 ; 02106344 000087e5
.loc_02106348:
	mov      r0, r7                   ; 02106348 0700a0e1
	add      sp, sp, #0xc             ; 0210634C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02106350 f083bde8
	.word    0x02173614          ; 02106354


Sub_02106358::
; General logic (not yet identified)
; arm at 0x02106358, 0x100 bytes
; calls: Sub_0208AFC0, Sub_0207B7B0, GfxDrawClipped, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02106358 f0402de9
	sub      sp, sp, #0xc             ; 0210635C 0cd04de2
	mov      r4, r0                   ; 02106360 0040a0e1
	ldr      r0, [r4]                 ; 02106364 000094e5
	tst      r0, #1                   ; 02106368 010010e3
	beq      .loc_021063C8            ; 0210636C 1500000a
	ldr      r0, [r4, #4]             ; 02106370 040094e5
	cmp      r0, #0                   ; 02106374 000050e3
	beq      .loc_02106388            ; 02106378 0200000a
	bl       Sub_0208AFC0             ; 0210637C 0f13feeb
	mov      r0, #0                   ; 02106380 0000a0e3
	str      r0, [r4, #4]             ; 02106384 040084e5
.loc_02106388:
	mov      r6, #0x20                ; 02106388 2060a0e3
	str      r6, [sp]                 ; 0210638C 00608de5
	mov      r5, #0                   ; 02106390 0050a0e3
	ldr      r1, [r4, #0xc]           ; 02106394 0c1094e5
	mov      r0, r5                   ; 02106398 0500a0e1
	mov      r2, r5                   ; 0210639C 0520a0e1
	mov      r3, r5                   ; 021063A0 0530a0e1
	bl       Sub_0207B7B0             ; 021063A4 01d5fdeb
	str      r6, [sp]                 ; 021063A8 00608de5
	mov      r0, #0x18                ; 021063AC 1800a0e3
	stmib    sp, {r0, r5}             ; 021063B0 21008de9
	ldr      r1, [r4, #0xc]           ; 021063B4 0c1094e5
	mov      r0, r5                   ; 021063B8 0500a0e1
	mov      r2, r5                   ; 021063BC 0520a0e1
	mov      r3, r5                   ; 021063C0 0530a0e1
	bl       GfxDrawClipped           ; 021063C4 4adcfdeb
.loc_021063C8:
	ldr      r0, [r4]                 ; 021063C8 000094e5
	tst      r0, #2                   ; 021063CC 020010e3
	beq      .loc_02106430            ; 021063D0 1600000a
	ldr      r0, [r4, #8]             ; 021063D4 080094e5
	cmp      r0, #0                   ; 021063D8 000050e3
	beq      .loc_021063EC            ; 021063DC 0200000a
	bl       Sub_0208AFC0             ; 021063E0 f612feeb
	mov      r0, #0                   ; 021063E4 0000a0e3
	str      r0, [r4, #8]             ; 021063E8 080084e5
.loc_021063EC:
	mov      r7, #0x20                ; 021063EC 2070a0e3
	str      r7, [sp]                 ; 021063F0 00708de5
	mov      r5, #0                   ; 021063F4 0050a0e3
	mov      r6, #1                   ; 021063F8 0160a0e3
	ldr      r1, [r4, #0x10]          ; 021063FC 101094e5
	mov      r0, r6                   ; 02106400 0600a0e1
	mov      r2, r5                   ; 02106404 0520a0e1
	mov      r3, r5                   ; 02106408 0530a0e1
	bl       Sub_0207B7B0             ; 0210640C e7d4fdeb
	str      r7, [sp]                 ; 02106410 00708de5
	mov      r0, #0x18                ; 02106414 1800a0e3
	stmib    sp, {r0, r5}             ; 02106418 21008de9
	ldr      r1, [r4, #0x10]          ; 0210641C 101094e5
	mov      r0, r6                   ; 02106420 0600a0e1
	mov      r2, r5                   ; 02106424 0520a0e1
	mov      r3, r5                   ; 02106428 0530a0e1
	bl       GfxDrawClipped           ; 0210642C 30dcfdeb
.loc_02106430:
	cmp      r4, #0                   ; 02106430 000054e3
	beq      .loc_0210643C            ; 02106434 0000000a
	bl       AllocCountDec            ; 02106438 3ccffdeb
.loc_0210643C:
	ldr      r0, [pc, #0x10]          ; 0210643C 10009fe5
	mov      r1, r4                   ; 02106440 0410a0e1
	ldr      r0, [r0]                 ; 02106444 000090e5
	bl       HeapFree                 ; 02106448 ab88fceb
	add      sp, sp, #0xc             ; 0210644C 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02106450 f080bde8
	.word    0x02173614          ; 02106454


Sub_02106458::
; Leaf function (calls nothing)
; arm at 0x02106458, 0x1C bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 02106458 0010a0e3
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0210645C 0cc09fe5
	mov      r2, r1                   ; 02106460 0120a0e1
	mov      r3, r1                   ; 02106464 0130a0e1
	mov      r0, #7                   ; 02106468 0700a0e3
	bx       ip                       ; 0210646C 1cff2fe1
	; func pointer -> MsgLoadPack
	.word    0x020A5658          ; 02106470


MsgGetStringBank7::
; Gets string msg_id (0..0xA6F, otherwise 0) from message bank 7 via
; msg_get_string.  Called from ~80 places.
; arm at 0x02106474, 0x1C bytes
; called from 82 known site(s)
	.arm
	mov      r1, r0                   ; 02106474 0010a0e1
	cmp      r1, #0xa70               ; 02106478 a70e51e3
	; func pointer
	ldr      ip, [pc, #8]             ; 0210647C 08c09fe5
	movhs    r1, #0                   ; 02106480 0010a023
	mov      r0, #7                   ; 02106484 0700a0e3
	bx       ip                       ; 02106488 1cff2fe1
	; func pointer -> MsgGetString
	.word    0x020A586C          ; 0210648C


MsgSetupPack3Slot6::
; Uses multiply instructions
; arm at 0x02106490, 0x48 bytes, class: format
; calls: MsgLoadPack, MsgSetPageSize
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 02106490 10402de9
	ldr      r1, [pc, #0x34]          ; 02106494 34109fe5
	mov      r4, #6                   ; 02106498 0640a0e3
	cmp      r0, r1                   ; 0210649C 010050e1
	ldr      r1, [pc, #0x2c]          ; 021064A0 2c109fe5
	movhs    r0, #0                   ; 021064A4 0000a023
	umull    r1, r2, r0, r1           ; 021064A8 901182e0
	mov      r0, r4                   ; 021064AC 0400a0e1
	lsr      r2, r2, #6               ; 021064B0 2223a0e1
	mov      r1, #3                   ; 021064B4 0310a0e3
	mov      r3, #0                   ; 021064B8 0030a0e3
	bl       MsgLoadPack              ; 021064BC 657cfeeb
	mov      r0, r4                   ; 021064C0 0400a0e1
	mov      r1, #0xc8                ; 021064C4 c810a0e3
	bl       MsgSetPageSize           ; 021064C8 137dfeeb
	pop      {r4, pc}                 ; 021064CC 1080bde8
	.word    0x000012D1          ; 021064D0
	.word    0x51EB851F          ; 021064D4


Format_021064D8::
; General logic (not yet identified)
; arm at 0x021064D8, 0x44 bytes, class: format
; calls: Sub_020A5934, MsgGetStringBank7, Format_0210651C
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021064D8 38402de9
	mov      r4, #6                   ; 021064DC 0640a0e3
	mov      r5, r0                   ; 021064E0 0050a0e1
	mov      r0, r4                   ; 021064E4 0400a0e1
	bl       Sub_020A5934             ; 021064E8 117dfeeb
	ldr      r0, [r0, #0x14]          ; 021064EC 140090e5
	cmp      r0, #0                   ; 021064F0 000050e3
	bne      .loc_02106504            ; 021064F4 0200001a
	mov      r0, #0                   ; 021064F8 0000a0e3
	bl       MsgGetStringBank7        ; 021064FC dcffffeb
	pop      {r3, r4, r5, pc}         ; 02106500 3880bde8
.loc_02106504:
	ldr      r0, [pc, #0x20]          ; 02106504 20009fe5
	cmp      r5, r0                   ; 02106508 000055e1
	blo      Format_0210651C          ; 0210650C 0200003a
	mov      r0, #0                   ; 02106510 0000a0e3
	bl       MsgGetStringBank7        ; 02106514 d6ffffeb
	pop      {r3, r4, r5, pc}         ; 02106518 3880bde8


Format_0210651C::
; General logic (not yet identified)
; arm at 0x0210651C, 0x14 bytes, class: format
; calls: MsgGetStringPaged
; called from 1 known site(s)
	.arm
	mov      r0, r4                   ; 0210651C 0400a0e1
	mov      r1, r5                   ; 02106520 0510a0e1
	bl       MsgGetStringPaged        ; 02106524 dd7cfeeb
	pop      {r3, r4, r5, pc}         ; 02106528 3880bde8
	.word    0x000012D1          ; 0210652C


Thunk_02106530::
; Thunk/veneer: forwards control to another routine
; arm at 0x02106530, 0x10 bytes
; called from 4 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02106530 04c09fe5
	mov      r0, #6                   ; 02106534 0600a0e3
	bx       ip                       ; 02106538 1cff2fe1
	; func pointer -> MsgFreeSlot
	.word    0x020A5818          ; 0210653C


Sub_02106540::
; Leaf function (calls nothing)
; arm at 0x02106540, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      r0, #4                   ; 02106540 0400a0e3
	; func pointer
	ldr      ip, [pc, #4]             ; 02106544 04c09fe5
	sub      r1, r0, #5               ; 02106548 051040e2
	bx       ip                       ; 0210654C 1cff2fe1
	; func pointer -> Sub_020A5950
	.word    0x020A5950          ; 02106550


MsgSetupPack4::
; Uses multiply instructions
; arm at 0x02106554, 0x48 bytes, class: format
; calls: MsgLoadPack, MsgSetPageSize
; called from 20 known site(s)
	.arm
	push     {r4, lr}                 ; 02106554 10402de9
	ldr      r2, [pc, #0x34]          ; 02106558 34209fe5
	mov      r4, r0                   ; 0210655C 0040a0e1
	cmp      r1, r2                   ; 02106560 020051e1
	ldr      r2, [pc, #0x2c]          ; 02106564 2c209fe5
	movhs    r1, #0                   ; 02106568 0010a023
	umull    r3, r2, r1, r2           ; 0210656C 913282e0
	mov      r0, r4                   ; 02106570 0400a0e1
	lsr      r2, r2, #4               ; 02106574 2222a0e1
	mov      r1, #4                   ; 02106578 0410a0e3
	mov      r3, #0                   ; 0210657C 0030a0e3
	bl       MsgLoadPack              ; 02106580 347cfeeb
	mov      r0, r4                   ; 02106584 0400a0e1
	mov      r1, #0x32                ; 02106588 3210a0e3
	bl       MsgSetPageSize           ; 0210658C e27cfeeb
	pop      {r4, pc}                 ; 02106590 1080bde8
	.word    0x000012D1          ; 02106594
	.word    0x51EB851F          ; 02106598


Format_0210659C::
; General logic (not yet identified)
; arm at 0x0210659C, 0x40 bytes, class: format
; calls: Sub_020A5934, MsgGetStringBank7, Format_021065DC
; called from 17 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0210659C 38402de9
	mov      r5, r0                   ; 021065A0 0050a0e1
	mov      r4, r1                   ; 021065A4 0140a0e1
	bl       Sub_020A5934             ; 021065A8 e17cfeeb
	ldr      r0, [r0, #0x14]          ; 021065AC 140090e5
	cmp      r0, #0                   ; 021065B0 000050e3
	bne      .loc_021065C4            ; 021065B4 0200001a
	mov      r0, #0                   ; 021065B8 0000a0e3
	bl       MsgGetStringBank7        ; 021065BC acffffeb
	pop      {r3, r4, r5, pc}         ; 021065C0 3880bde8
.loc_021065C4:
	ldr      r0, [pc, #0x20]          ; 021065C4 20009fe5
	cmp      r4, r0                   ; 021065C8 000054e1
	blo      Format_021065DC          ; 021065CC 0200003a
	mov      r0, #0                   ; 021065D0 0000a0e3
	bl       MsgGetStringBank7        ; 021065D4 a6ffffeb
	pop      {r3, r4, r5, pc}         ; 021065D8 3880bde8


Format_021065DC::
; General logic (not yet identified)
; arm at 0x021065DC, 0x14 bytes, class: format
; calls: MsgGetStringPaged
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 021065DC 0500a0e1
	mov      r1, r4                   ; 021065E0 0410a0e1
	bl       MsgGetStringPaged        ; 021065E4 ad7cfeeb
	pop      {r3, r4, r5, pc}         ; 021065E8 3880bde8
	.word    0x000008C1          ; 021065EC


MsgFreeSlot_021065F0::
; Thunk/veneer: forwards control to another routine
; arm at 0x021065F0, 0xC bytes, class: format
; called from 17 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 021065F0 00c09fe5
	bx       ip                       ; 021065F4 1cff2fe1
	; func pointer -> MsgFreeSlot
	.word    0x020A5818          ; 021065F8


Format_021065FC::
; Uses multiply instructions
; arm at 0x021065FC, 0x40 bytes, class: format
; calls: MsgLoadPack, MsgSetPageSize
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 021065FC 10402de9
	ldr      r2, [pc, #0x30]          ; 02106600 30209fe5
	cmp      r1, #0x170               ; 02106604 170e51e3
	movhs    r1, #0                   ; 02106608 0010a023
	umull    r3, r2, r1, r2           ; 0210660C 913282e0
	mov      r4, r0                   ; 02106610 0040a0e1
	mov      r0, r4                   ; 02106614 0400a0e1
	lsr      r2, r2, #5               ; 02106618 a222a0e1
	mov      r1, #2                   ; 0210661C 0210a0e3
	mov      r3, #0                   ; 02106620 0030a0e3
	bl       MsgLoadPack              ; 02106624 0b7cfeeb
	mov      r0, r4                   ; 02106628 0400a0e1
	mov      r1, #0x64                ; 0210662C 6410a0e3
	bl       MsgSetPageSize           ; 02106630 b97cfeeb
	pop      {r4, pc}                 ; 02106634 1080bde8
	.word    0x51EB851F          ; 02106638


Format_0210663C::
; General logic (not yet identified)
; arm at 0x0210663C, 0x3C bytes, class: format
; calls: Sub_020A5934, MsgGetStringBank7, Format_02106678
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0210663C 38402de9
	mov      r5, r0                   ; 02106640 0050a0e1
	mov      r4, r1                   ; 02106644 0140a0e1
	bl       Sub_020A5934             ; 02106648 b97cfeeb
	ldr      r0, [r0, #0x14]          ; 0210664C 140090e5
	cmp      r0, #0                   ; 02106650 000050e3
	bne      .loc_02106664            ; 02106654 0200001a
	mov      r0, #0                   ; 02106658 0000a0e3
	bl       MsgGetStringBank7        ; 0210665C 84ffffeb
	pop      {r3, r4, r5, pc}         ; 02106660 3880bde8
.loc_02106664:
	cmp      r4, #0x170               ; 02106664 170e54e3
	blo      Format_02106678          ; 02106668 0200003a
	mov      r0, #0                   ; 0210666C 0000a0e3
	bl       MsgGetStringBank7        ; 02106670 7fffffeb
	pop      {r3, r4, r5, pc}         ; 02106674 3880bde8


Format_02106678::
; General logic (not yet identified)
; arm at 0x02106678, 0x10 bytes, class: format
; calls: MsgGetStringPaged
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 02106678 0500a0e1
	mov      r1, r4                   ; 0210667C 0410a0e1
	bl       MsgGetStringPaged        ; 02106680 867cfeeb
	pop      {r3, r4, r5, pc}         ; 02106684 3880bde8


MsgFreeSlot_02106688::
; Thunk/veneer: forwards control to another routine
; arm at 0x02106688, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02106688 00c09fe5
	bx       ip                       ; 0210668C 1cff2fe1
	; func pointer -> MsgFreeSlot
	.word    0x020A5818          ; 02106690


Sub_02106694::
; Leaf function (calls nothing)
; arm at 0x02106694, 0x14 bytes
; called from 2 known site(s)
	.arm
	mov      r0, #5                   ; 02106694 0500a0e3
	; func pointer
	ldr      ip, [pc, #4]             ; 02106698 04c09fe5
	sub      r1, r0, #6               ; 0210669C 061040e2
	bx       ip                       ; 021066A0 1cff2fe1
	; func pointer -> Sub_020A5950
	.word    0x020A5950          ; 021066A4


MsgSetupPack5::
; Uses multiply instructions
; arm at 0x021066A8, 0x48 bytes, class: format
; calls: MsgLoadPack, MsgSetPageSize
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 021066A8 10402de9
	ldr      r2, [pc, #0x34]          ; 021066AC 34209fe5
	mov      r4, r0                   ; 021066B0 0040a0e1
	cmp      r1, r2                   ; 021066B4 020051e1
	ldr      r2, [pc, #0x2c]          ; 021066B8 2c209fe5
	movhs    r1, #0                   ; 021066BC 0010a023
	umull    r3, r2, r1, r2           ; 021066C0 913282e0
	mov      r0, r4                   ; 021066C4 0400a0e1
	lsr      r2, r2, #5               ; 021066C8 a222a0e1
	mov      r1, #5                   ; 021066CC 0510a0e3
	mov      r3, #0                   ; 021066D0 0030a0e3
	bl       MsgLoadPack              ; 021066D4 df7bfeeb
	mov      r0, r4                   ; 021066D8 0400a0e1
	mov      r1, #0x64                ; 021066DC 6410a0e3
	bl       MsgSetPageSize           ; 021066E0 8d7cfeeb
	pop      {r4, pc}                 ; 021066E4 1080bde8
	.word    0x0000038A          ; 021066E8
	.word    0x51EB851F          ; 021066EC


ScriptSub_021066F0::
; General logic (not yet identified)
; arm at 0x021066F0, 0x40 bytes, class: format
; calls: Sub_020A5934, MsgGetStringBank7, ScriptSub_02106730
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021066F0 38402de9
	mov      r5, r0                   ; 021066F4 0050a0e1
	mov      r4, r1                   ; 021066F8 0140a0e1
	bl       Sub_020A5934             ; 021066FC 8c7cfeeb
	ldr      r0, [r0, #0x14]          ; 02106700 140090e5
	cmp      r0, #0                   ; 02106704 000050e3
	bne      .loc_02106718            ; 02106708 0200001a
	mov      r0, #0                   ; 0210670C 0000a0e3
	bl       MsgGetStringBank7        ; 02106710 57ffffeb
	pop      {r3, r4, r5, pc}         ; 02106714 3880bde8
.loc_02106718:
	ldr      r0, [pc, #0x20]          ; 02106718 20009fe5
	cmp      r4, r0                   ; 0210671C 000054e1
	blo      ScriptSub_02106730       ; 02106720 0200003a
	mov      r0, #0                   ; 02106724 0000a0e3
	bl       MsgGetStringBank7        ; 02106728 51ffffeb
	pop      {r3, r4, r5, pc}         ; 0210672C 3880bde8


ScriptSub_02106730::
; General logic (not yet identified)
; arm at 0x02106730, 0x14 bytes, class: format
; calls: MsgGetStringPaged
; called from 1 known site(s)
	.arm
	mov      r0, r5                   ; 02106730 0500a0e1
	mov      r1, r4                   ; 02106734 0410a0e1
	bl       MsgGetStringPaged        ; 02106738 587cfeeb
	pop      {r3, r4, r5, pc}         ; 0210673C 3880bde8
	.word    0x0000038A          ; 02106740


MsgFreeSlot_02106744::
; Thunk/veneer: forwards control to another routine
; arm at 0x02106744, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02106744 00c09fe5
	bx       ip                       ; 02106748 1cff2fe1
	; func pointer -> MsgFreeSlot
	.word    0x020A5818          ; 0210674C


Sub_02106750::
; General logic (not yet identified)
; arm at 0x02106750, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02106750 08402de9
	ldr      r0, [pc, #0x14]          ; 02106754 14009fe5
	ldr      r0, [r0]                 ; 02106758 000090e5
	cmp      r0, #0                   ; 0210675C 000050e3
	moveq    r0, #0                   ; 02106760 0000a003
	popeq    {r3, pc}                 ; 02106764 0880bd08
	bl       TaskFindById             ; 02106768 7bcafdeb
	pop      {r3, pc}                 ; 0210676C 0880bde8
	.word    0x0223BB64          ; 02106770


CacheMpu_02106774::
; General logic (not yet identified)
; arm at 0x02106774, 0x5C bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_02106898
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02106774 38402de9
	ldr      r4, [pc, #0x44]          ; 02106778 44409fe5
	mov      r5, r0                   ; 0210677C 0050a0e1
	ldr      r0, [r4]                 ; 02106780 000094e5
	cmp      r0, #0                   ; 02106784 000050e3
	movne    r0, #0                   ; 02106788 0000a013
	popne    {r3, r4, r5, pc}         ; 0210678C 3880bd18
	; func pointer
	ldr      r0, [pc, #0x30]          ; 02106790 30009fe5
	; ptr 0x02106884
	ldr      r1, [pc, #0x30]          ; 02106794 30109fe5
	mov      r2, #0x200               ; 02106798 022ca0e3
	bl       CacheMpu_02079040        ; 0210679C 27cafdeb
	mov      lr, r0                   ; 021067A0 00e0a0e1
	ldr      r0, [lr, #0x14]          ; 021067A4 14009ee5
	add      ip, lr, #0x1c            ; 021067A8 1cc08ee2
	str      r0, [r4]                 ; 021067AC 000084e5
	ldm      r5, {r0, r1, r2, r3}     ; 021067B0 0f0095e8
	stm      ip, {r0, r1, r2, r3}     ; 021067B4 0f008ce8
	mov      r0, lr                   ; 021067B8 0e00a0e1
	bl       Sub_02106898             ; 021067BC 350000eb
	pop      {r3, r4, r5, pc}         ; 021067C0 3880bde8
	.word    0x0223BB64          ; 021067C4
	; func pointer -> Sub_02106874
	.word    0x02106874          ; 021067C8
	.word    0x02106884          ; 021067CC


Sub_021067D0::
; General logic (not yet identified)
; arm at 0x021067D0, 0x18 bytes
; calls: Sub_0210680C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 021067D0 08402de9
	bl       Sub_0210680C             ; 021067D4 0c0000eb
	cmp      r0, #0                   ; 021067D8 000050e3
	moveq    r0, #1                   ; 021067DC 0100a003
	movne    r0, #0                   ; 021067E0 0000a013
	pop      {r3, pc}                 ; 021067E4 0880bde8


Sub_021067E8::
; General logic (not yet identified)
; arm at 0x021067E8, 0x24 bytes
; calls: Sub_02106750
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 021067E8 08402de9
	bl       Sub_02106750             ; 021067EC d7ffffeb
	cmp      r0, #0                   ; 021067F0 000050e3
	moveq    r0, #0                   ; 021067F4 0000a003
	ldrne    r1, [r0, #0x2c]          ; 021067F8 2c109015
	orrne    r1, r1, #0x80000000      ; 021067FC 02118113
	strne    r1, [r0, #0x2c]          ; 02106800 2c108015
	movne    r0, #1                   ; 02106804 0100a013
	pop      {r3, pc}                 ; 02106808 0880bde8


Sub_0210680C::
; Leaf function (calls nothing)
; arm at 0x0210680C, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0210680C 10009fe5
	ldr      r0, [r0]                 ; 02106810 000090e5
	cmp      r0, #0                   ; 02106814 000050e3
	moveq    r0, #1                   ; 02106818 0100a003
	movne    r0, #0                   ; 0210681C 0000a013
	bx       lr                       ; 02106820 1eff2fe1
	.word    0x0223BB64          ; 02106824


Sub_02106828::
; General logic (not yet identified)
; arm at 0x02106828, 0x4C bytes
; calls: Sub_02106750
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02106828 10402de9
	mov      r4, r0                   ; 0210682C 0040a0e1
	bl       Sub_02106750             ; 02106830 c6ffffeb
	cmp      r0, #0                   ; 02106834 000050e3
	moveq    r0, #0                   ; 02106838 0000a003
	popeq    {r4, pc}                 ; 0210683C 1080bd08
	ldr      r1, [r0, #0x2c]          ; 02106840 2c1090e5
	cmp      r4, #0x23                ; 02106844 230054e3
	bic      r1, r1, #6               ; 02106848 0610c1e3
	str      r1, [r0, #0x2c]          ; 0210684C 2c1080e5
	ldr      r1, [r0, #0x2c]          ; 02106850 2c1090e5
	orrhs    r1, r1, #4               ; 02106854 04108123
	strhs    r1, [r0, #0x2c]          ; 02106858 2c108025
	movhs    r0, #1                   ; 0210685C 0100a023
	orrlo    r1, r1, #2               ; 02106860 02108133
	strlo    r1, [r0, #0x2c]          ; 02106864 2c108035
	strlo    r4, [r0, #0x30]          ; 02106868 30408035
	movlo    r0, #1                   ; 0210686C 0100a033
	pop      {r4, pc}                 ; 02106870 1080bde8


Sub_02106874::
; General logic (not yet identified)
; arm at 0x02106874, 0x24 bytes
; calls: TaskGetCurrent, Sub_021069E4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02106874 08402de9
	bl       TaskGetCurrent           ; 02106878 30cafdeb
	bl       Sub_021069E4             ; 0210687C 580000eb
	pop      {r3, pc}                 ; 02106880 0880bde8
	.word    0xE59F0008          ; 02106884
	.word    0xE3A01000          ; 02106888
	.word    0xE5801000          ; 0210688C
	.word    0xE12FFF1E          ; 02106890
	.word    0x0223BB64          ; 02106894


Sub_02106898::
; General logic (not yet identified)
; arm at 0x02106898, 0x124 bytes
; calls: Sub_02106540, MsgAllocSlot, MsgSetupPack4, Sub_020ECC44, ObjCreate, ObjFlagsSet
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02106898 70402de9
	sub      sp, sp, #0x30            ; 0210689C 30d04de2
	mov      r6, r0                   ; 021068A0 0060a0e1
	bl       Sub_02106540             ; 021068A4 25ffffeb
	str      r0, [r6, #0x38]          ; 021068A8 380086e5
	cmp      r0, #0                   ; 021068AC 000050e3
	bge      .loc_021068D0            ; 021068B0 060000aa
	bl       MsgAllocSlot             ; 021068B4 437cfeeb
	mov      r1, #0                   ; 021068B8 0010a0e3
	str      r0, [r6, #0x38]          ; 021068BC 380086e5
	bl       MsgSetupPack4            ; 021068C0 23ffffeb
	ldr      r0, [r6, #0x2c]          ; 021068C4 2c0096e5
	orr      r0, r0, #8               ; 021068C8 080080e3
	str      r0, [r6, #0x2c]          ; 021068CC 2c0086e5
.loc_021068D0:
	mov      r0, #5                   ; 021068D0 0500a0e3
	str      r0, [sp]                 ; 021068D4 00008de5
	ldrb     r0, [r6, #0x26]          ; 021068D8 2600d6e5
	mov      r4, #1                   ; 021068DC 0140a0e3
	mov      r5, #0                   ; 021068E0 0050a0e3
	stmib    sp, {r0, r4}             ; 021068E4 11008de9
	ldr      r0, [r6, #0x1c]          ; 021068E8 1c0096e5
	ldr      r1, [r6, #0x20]          ; 021068EC 201096e5
	mov      r2, r4                   ; 021068F0 0420a0e1
	mov      r3, r5                   ; 021068F4 0530a0e1
	bl       Sub_020ECC44             ; 021068F8 d198ffeb
	str      r0, [r6, #0x54]          ; 021068FC 540086e5
	mov      r1, #0x10                ; 02106900 1010a0e3
	strh     r1, [r0, #0xe]           ; 02106904 be10c0e1
	ldr      r1, [r6, #0x54]          ; 02106908 541096e5
	mov      r0, #0x11                ; 0210690C 1100a0e3
	strh     r5, [r1, #0x10]          ; 02106910 b051c1e1
	str      r0, [sp]                 ; 02106914 00008de5
	ldrb     r1, [r6, #0x26]          ; 02106918 2610d6e5
	mov      r0, #2                   ; 0210691C 0200a0e3
	mov      r3, r5                   ; 02106920 0530a0e1
	str      r1, [sp, #4]             ; 02106924 04108de5
	str      r0, [sp, #8]             ; 02106928 08008de5
	ldr      r1, [r6, #0x54]          ; 0210692C 541096e5
	ldr      r0, [r6, #0x1c]          ; 02106930 1c0096e5
	ldrh     r2, [r1, #0x64]          ; 02106934 b426d1e1
	ldr      r1, [r6, #0x20]          ; 02106938 201096e5
	add      r2, r2, #1               ; 0210693C 012082e2
	lsl      r2, r2, #0x10            ; 02106940 0228a0e1
	lsr      r2, r2, #0x10            ; 02106944 2228a0e1
	bl       Sub_020ECC44             ; 02106948 bd98ffeb
	str      r0, [r6, #0x58]          ; 0210694C 580086e5
	mov      r0, #0x65                ; 02106950 6500a0e3
	str      r0, [sp, #0xc]           ; 02106954 0c008de5
	ldrb     r0, [r6, #0x24]          ; 02106958 2400d6e5
	mov      r2, #0x23                ; 0210695C 2320a0e3
	mov      r1, #8                   ; 02106960 0810a0e3
	strb     r0, [sp, #0x24]          ; 02106964 2400cde5
	ldrb     r3, [r6, #0x25]          ; 02106968 2530d6e5
	mov      r0, #0x40                ; 0210696C 4000a0e3
	strb     r3, [sp, #0x25]          ; 02106970 2530cde5
	str      r2, [sp, #0x1c]          ; 02106974 1c208de5
	str      r1, [sp, #0x10]          ; 02106978 10108de5
	str      r0, [sp, #0x14]          ; 0210697C 14008de5
	ldr      r0, [r6, #0x1c]          ; 02106980 1c0096e5
	cmp      r0, #0                   ; 02106984 000050e3
	movne    r5, r4                   ; 02106988 0450a011
	add      r0, sp, #0xc             ; 0210698C 0c008de2
	str      r0, [sp]                 ; 02106990 00008de5
	mov      r4, #0                   ; 02106994 0040a0e3
	ldrb     r2, [r6, #0x27]          ; 02106998 2720d6e5
	mov      r1, r5                   ; 0210699C 0510a0e1
	mov      r3, r4                   ; 021069A0 0430a0e1
	mov      r0, #0x37                ; 021069A4 3700a0e3
	bl       ObjCreate                ; 021069A8 fff7fdeb
	mov      r1, #2                   ; 021069AC 0210a0e3
	str      r0, [r6, #0x5c]          ; 021069B0 5c0086e5
	bl       ObjFlagsSet              ; 021069B4 b2f9fdeb
	mvn      r1, #0                   ; 021069B8 0010e0e3


Sub_021069BC::
; General logic (not yet identified)
; arm at 0x021069BC, 0x28 bytes
; calls: Sub_021069BC
; called from 1 known site(s)
	.arm
	add      r0, r6, r4, lsl #2       ; 021069BC 040186e0
	add      r4, r4, #1               ; 021069C0 014084e2
	str      r1, [r0, #0x3c]          ; 021069C4 3c1080e5
	cmp      r4, #6                   ; 021069C8 060054e3
	blt      Sub_021069BC             ; 021069CC faffffba
	mov      r0, #0                   ; 021069D0 0000a0e3
	str      r0, [r6, #0x34]          ; 021069D4 340086e5
	mov      r0, #1                   ; 021069D8 0100a0e3
	add      sp, sp, #0x30            ; 021069DC 30d08de2
	pop      {r4, r5, r6, pc}         ; 021069E0 7080bde8


Sub_021069E4::
; General logic (not yet identified)
; arm at 0x021069E4, 0x90 bytes
; calls: Sub_02106A74, Sub_02079118, Sub_02106B4C, Sub_02106AE4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 021069E4 10402de9
	mov      r4, r0                   ; 021069E8 0040a0e1
	ldr      r2, [r4, #0x2c]          ; 021069EC 2c2094e5
	tst      r2, #0x80000000          ; 021069F0 020112e3
	beq      .loc_02106A0C            ; 021069F4 0400000a
	bl       Sub_02106A74             ; 021069F8 1d0000eb
	mov      r0, r4                   ; 021069FC 0400a0e1
	bl       Sub_02079118             ; 02106A00 c4c9fdeb
	mov      r0, #1                   ; 02106A04 0100a0e3
	pop      {r4, pc}                 ; 02106A08 1080bde8
.loc_02106A0C:
	ldr      r1, [r4, #0x34]          ; 02106A0C 341094e5
	cmp      r1, #0                   ; 02106A10 000051e3
	subgt    r0, r1, #1               ; 02106A14 010041c2
	strgt    r0, [r4, #0x34]          ; 02106A18 340084c5
	movgt    r0, #1                   ; 02106A1C 0100a0c3
	popgt    {r4, pc}                 ; 02106A20 1080bdc8
	tst      r2, #2                   ; 02106A24 020012e3
	beq      .loc_02106A44            ; 02106A28 0500000a
	bl       Sub_02106B4C             ; 02106A2C 460000eb
	ldr      r1, [r4, #0x2c]          ; 02106A30 2c1094e5
	mov      r0, #6                   ; 02106A34 0600a0e3
	bic      r1, r1, #2               ; 02106A38 0210c1e3
	str      r1, [r4, #0x2c]          ; 02106A3C 2c1084e5
	str      r0, [r4, #0x34]          ; 02106A40 340084e5
.loc_02106A44:
	ldr      r0, [r4, #0x2c]          ; 02106A44 2c0094e5
	tst      r0, #4                   ; 02106A48 040010e3
	beq      .loc_02106A6C            ; 02106A4C 0600000a
	mov      r0, r4                   ; 02106A50 0400a0e1
	bl       Sub_02106AE4             ; 02106A54 220000eb
	.thumb
.loc_02106A58:
	asrs     r4, r5, #0x20            ; 02106A58 2c10
	b        .loc_02106586            ; 02106A5A 94e5
	.word    0xE3A00006          ; 02106A5C
	.word    0xE3C11004          ; 02106A60
	.word    0xE584102C          ; 02106A64
	.word    0xE5840034          ; 02106A68
	.arm
.loc_02106A6C:
	mov      r0, #1                   ; 02106A6C 0100a0e3
	pop      {r4, pc}                 ; 02106A70 1080bde8


Sub_02106A74::
; General logic (not yet identified)
; arm at 0x02106A74, 0x70 bytes
; calls: Sub_02106AE4, ObjDestroy, Sub_020ECE34, MsgFreeSlot_021065F0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02106A74 38402de9
	mov      r5, r0                   ; 02106A78 0050a0e1
	bl       Sub_02106AE4             ; 02106A7C 180000eb
	ldr      r0, [r5, #0x5c]          ; 02106A80 5c0095e5
	mvn      r4, #0                   ; 02106A84 0040e0e3
	cmp      r0, r4                   ; 02106A88 040050e1
	beq      .loc_02106A98            ; 02106A8C 0100000a
	bl       ObjDestroy               ; 02106A90 c3f8fdeb
	str      r4, [r5, #0x5c]          ; 02106A94 5c4085e5
.loc_02106A98:
	ldr      r0, [r5, #0x54]          ; 02106A98 540095e5
	cmp      r0, #0                   ; 02106A9C 000050e3
	beq      .loc_02106AB0            ; 02106AA0 0200000a
	bl       Sub_020ECE34             ; 02106AA4 e298ffeb
	mov      r0, #0                   ; 02106AA8 0000a0e3
	str      r0, [r5, #0x54]          ; 02106AAC 540085e5
.loc_02106AB0:
	ldr      r0, [r5, #0x58]          ; 02106AB0 580095e5
	cmp      r0, #0                   ; 02106AB4 000050e3
	beq      .loc_02106AC8            ; 02106AB8 0200000a
	bl       Sub_020ECE34             ; 02106ABC dc98ffeb
	mov      r0, #0                   ; 02106AC0 0000a0e3
	str      r0, [r5, #0x58]          ; 02106AC4 580085e5
.loc_02106AC8:
	ldr      r0, [r5, #0x2c]          ; 02106AC8 2c0095e5
	tst      r0, #8                   ; 02106ACC 080010e3
	beq      .loc_02106ADC            ; 02106AD0 0100000a
	ldr      r0, [r5, #0x38]          ; 02106AD4 380095e5
	bl       MsgFreeSlot_021065F0     ; 02106AD8 c4feffeb
.loc_02106ADC:
	mov      r0, #1                   ; 02106ADC 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02106AE0 3880bde8


Sub_02106AE4::
; Leaf function (calls nothing)
; arm at 0x02106AE4, 0x10 bytes
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02106AE4 70402de9
	mov      r6, r0                   ; 02106AE8 0060a0e1
	mov      r5, #0                   ; 02106AEC 0050a0e3
	mvn      r4, #0                   ; 02106AF0 0040e0e3


Sub_02106AF4::
; General logic (not yet identified)
; arm at 0x02106AF4, 0x58 bytes
; calls: ObjDestroy, Sub_02106AF4, ObjFlagsSet, Sub_020ECF6C
; called from 1 known site(s)
	.arm
	add      r0, r6, r5, lsl #2       ; 02106AF4 050186e0
	ldr      r0, [r0, #0x3c]          ; 02106AF8 3c0090e5
	cmp      r0, r4                   ; 02106AFC 040050e1
	beq      .loc_02106B10            ; 02106B00 0200000a
	bl       ObjDestroy               ; 02106B04 a6f8fdeb
	add      r0, r6, r5, lsl #2       ; 02106B08 050186e0
	str      r4, [r0, #0x3c]          ; 02106B0C 3c4080e5
.loc_02106B10:
	add      r5, r5, #1               ; 02106B10 015085e2
	cmp      r5, #6                   ; 02106B14 060055e3
	blt      Sub_02106AF4             ; 02106B18 f5ffffba
	ldr      r0, [r6, #0x5c]          ; 02106B1C 5c0096e5
	mov      r1, #2                   ; 02106B20 0210a0e3
	bl       ObjFlagsSet              ; 02106B24 56f9fdeb
	ldr      r0, [r6, #0x54]          ; 02106B28 540096e5
	cmp      r0, #0                   ; 02106B2C 000050e3
	beq      .loc_02106B38            ; 02106B30 0000000a
	bl       Sub_020ECF6C             ; 02106B34 0c99ffeb
.loc_02106B38:
	ldr      r0, [r6, #0x58]          ; 02106B38 580096e5
	cmp      r0, #0                   ; 02106B3C 000050e3
	popeq    {r4, r5, r6, pc}         ; 02106B40 7080bd08
	bl       Sub_020ECF6C             ; 02106B44 0899ffeb
	pop      {r4, r5, r6, pc}         ; 02106B48 7080bde8


Sub_02106B4C::
; General logic (not yet identified)
; arm at 0x02106B4C, 0x5C bytes
; calls: Sub_02106AE4, Sub_020CF544
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02106B4C f84f2de9
	sub      sp, sp, #0x28            ; 02106B50 28d04de2
	mov      sl, r0                   ; 02106B54 00a0a0e1
	bl       Sub_02106AE4             ; 02106B58 e1ffffeb
	ldr      r0, [sl, #0x30]          ; 02106B5C 30009ae5
	bl       Sub_020CF544             ; 02106B60 7722ffeb
	movs     r8, r0                   ; 02106B64 0080b0e1
	addeq    sp, sp, #0x28            ; 02106B68 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02106B6C f88fbd08
	mov      r0, #0x65                ; 02106B70 6500a0e3
	str      r0, [sp, #4]             ; 02106B74 04008de5
	ldrb     r1, [sl, #0x24]          ; 02106B78 2410dae5
	mov      sb, #0                   ; 02106B7C 0090a0e3
	mov      r0, #5                   ; 02106B80 0500a0e3
	strb     r1, [sp, #0x1c]          ; 02106B84 1c10cde5
	ldrb     r1, [sl, #0x25]          ; 02106B88 2510dae5
	mov      fp, sb                   ; 02106B8C 09b0a0e1
	add      r5, sp, #4               ; 02106B90 04508de2
	strb     r1, [sp, #0x1d]          ; 02106B94 1d10cde5
	str      r0, [sp, #0x14]          ; 02106B98 14008de5
	mov      r7, #0x80                ; 02106B9C 8070a0e3
	mvn      r6, #0                   ; 02106BA0 0060e0e3
	mov      r4, #0x26                ; 02106BA4 2640a0e3


Sub_02106BA8::
; Uses multiply instructions
; arm at 0x02106BA8, 0x6C bytes
; calls: SpeciesGetInfo, Sub_02106C14, ObjCreate
; called from 1 known site(s)
	.arm
	mul      r0, sb, r4               ; 02106BA8 990400e0
	add      r0, r0, #0x20            ; 02106BAC 200080e2
	str      r0, [sp, #8]             ; 02106BB0 08008de5
	str      r7, [sp, #0xc]           ; 02106BB4 0c708de5
	add      r0, sl, sb, lsl #2       ; 02106BB8 09018ae0
	str      r6, [r0, #0x3c]          ; 02106BBC 3c6080e5
	add      r0, r8, sb, lsl #1       ; 02106BC0 890088e0
	ldrsh    r0, [r0, #0xa]           ; 02106BC4 fa00d0e1
	bl       SpeciesGetInfo           ; 02106BC8 0297feeb
	cmp      r0, #0                   ; 02106BCC 000050e3
	ldrne    r0, [r0, #4]             ; 02106BD0 04009015
	cmpne    r0, #0                   ; 02106BD4 00005013
	beq      Sub_02106C14             ; 02106BD8 0d00000a
	ldrsh    r0, [r0]                 ; 02106BDC f000d0e1
	cmp      r0, #0                   ; 02106BE0 000050e3
	blt      Sub_02106C14             ; 02106BE4 0a0000ba
	ldr      r1, [sl, #0x1c]          ; 02106BE8 1c109ae5
	lsl      r3, sb, #1               ; 02106BEC 8930a0e1
	str      r5, [sp]                 ; 02106BF0 00508de5
	ldrb     r2, [sl, #0x28]          ; 02106BF4 2820dae5
	cmp      r1, #0                   ; 02106BF8 000051e3
	moveq    r1, fp                   ; 02106BFC 0b10a001
	movne    r1, #1                   ; 02106C00 0110a013
	and      r3, r3, #0xff            ; 02106C04 ff3003e2
	bl       ObjCreate                ; 02106C08 67f7fdeb
	add      r1, sl, sb, lsl #2       ; 02106C0C 09118ae0
	str      r0, [r1, #0x3c]          ; 02106C10 3c0081e5


Sub_02106C14::
; General logic (not yet identified)
; arm at 0x02106C14, 0x3C bytes
; calls: Sub_02106BA8, Sub_02106C50, MsgGetStringBank7, Sub_020ECEE0
; called from 1 known site(s)
	.arm
	add      sb, sb, #1               ; 02106C14 019089e2
	cmp      sb, #6                   ; 02106C18 060059e3
	blt      Sub_02106BA8             ; 02106C1C e1ffffba
	ldrsh    r1, [r8, #4]             ; 02106C20 f410d8e1
	cmp      r1, #0                   ; 02106C24 000051e3
	blt      Sub_02106C50             ; 02106C28 080000ba
	ldr      r0, [sl, #0x54]          ; 02106C2C 54009ae5
	cmp      r0, #0                   ; 02106C30 000050e3
	beq      Sub_02106C50             ; 02106C34 0500000a
	lsl      r0, r1, #0x10            ; 02106C38 0108a0e1
	lsr      r0, r0, #0x10            ; 02106C3C 2008a0e1
	bl       MsgGetStringBank7        ; 02106C40 0bfeffeb
	mov      r1, r0                   ; 02106C44 0010a0e1
	ldr      r0, [sl, #0x54]          ; 02106C48 54009ae5
	bl       Sub_020ECEE0             ; 02106C4C a398ffeb


Sub_02106C50::
; General logic (not yet identified)
; arm at 0x02106C50, 0x20 bytes
; calls: Sub_0210C28C, Sub_02106C70, Sub_02106018
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x30]          ; 02106C50 30009ae5
	mov      r4, #0x23                ; 02106C54 2340a0e3
	bl       Sub_0210C28C             ; 02106C58 8b1500eb
	cmp      r0, #0                   ; 02106C5C 000050e3
	blt      Sub_02106C70             ; 02106C60 020000ba
	mov      r1, #0                   ; 02106C64 0010a0e3
	bl       Sub_02106018             ; 02106C68 eafcffeb
	mov      r4, r0                   ; 02106C6C 0040a0e1


Sub_02106C70::
; General logic (not yet identified)
; arm at 0x02106C70, 0x6C bytes
; calls: Sub_02084F48, Sub_02084F00, ObjFlagsClear, Format_0210659C, Sub_020ECEE0
; called from 1 known site(s)
	.arm
	ldr      r0, [sl, #0x5c]          ; 02106C70 5c009ae5
	bl       Sub_02084F48             ; 02106C74 b3f8fdeb
	cmp      r4, r0                   ; 02106C78 000054e1
	beq      .loc_02106C8C            ; 02106C7C 0200000a
	ldr      r0, [sl, #0x5c]          ; 02106C80 5c009ae5
	mov      r1, r4                   ; 02106C84 0410a0e1
	bl       Sub_02084F00             ; 02106C88 9cf8fdeb
.loc_02106C8C:
	ldr      r0, [sl, #0x5c]          ; 02106C8C 5c009ae5
	mov      r1, #2                   ; 02106C90 0210a0e3
	bl       ObjFlagsClear            ; 02106C94 04f9fdeb
	ldrsh    r1, [r8, #6]             ; 02106C98 f610d8e1
	cmp      r1, #0                   ; 02106C9C 000051e3
	addlt    sp, sp, #0x28            ; 02106CA0 28d08db2
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02106CA4 f88fbdb8
	ldr      r0, [sl, #0x58]          ; 02106CA8 58009ae5
	cmp      r0, #0                   ; 02106CAC 000050e3
	addeq    sp, sp, #0x28            ; 02106CB0 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02106CB4 f88fbd08
	lsl      r1, r1, #0x10            ; 02106CB8 0118a0e1
	ldr      r0, [sl, #0x38]          ; 02106CBC 38009ae5
	lsr      r1, r1, #0x10            ; 02106CC0 2118a0e1
	bl       Format_0210659C          ; 02106CC4 34feffeb
	mov      r1, r0                   ; 02106CC8 0010a0e1
	ldr      r0, [sl, #0x58]          ; 02106CCC 58009ae5
	bl       Sub_020ECEE0             ; 02106CD0 8298ffeb
	add      sp, sp, #0x28            ; 02106CD4 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02106CD8 f88fbde8


Sub_02106CDC::
; General logic (not yet identified)
; arm at 0x02106CDC, 0x50 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02106CDC 08402de9
	ldr      r0, [pc, #0x14]          ; 02106CE0 14009fe5
	ldr      r0, [r0]                 ; 02106CE4 000090e5
	cmp      r0, #0                   ; 02106CE8 000050e3
	moveq    r0, #0                   ; 02106CEC 0000a003
	popeq    {r3, pc}                 ; 02106CF0 0880bd08
	bl       TaskFindById             ; 02106CF4 18c9fdeb
	pop      {r3, pc}                 ; 02106CF8 0880bde8
	.word    0x0223BB68          ; 02106CFC
	.word    0xE3510023          ; 02106D00
	.word    0xC3A01023          ; 02106D04
	.word    0xCA000001          ; 02106D08
	.word    0xE3510000          ; 02106D0C
	.word    0xB3A01000          ; 02106D10
	.word    0xE3E02000          ; 02106D14
	.word    0xE1C010B0          ; 02106D18
	.word    0xE1C020B2          ; 02106D1C
	.word    0xE1C020B4          ; 02106D20
	.word    0xE1C020B6          ; 02106D24
	.word    0xE12FFF1E          ; 02106D28


CacheMpu_02106D2C::
; General logic (not yet identified)
; arm at 0x02106D2C, 0x98 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_02107DA8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02106D2C f8402de9
	ldr      r4, [pc, #0x80]          ; 02106D30 80409fe5
	mov      r7, r0                   ; 02106D34 0070a0e1
	ldr      r0, [r4]                 ; 02106D38 000094e5
	mov      r6, r1                   ; 02106D3C 0160a0e1
	cmp      r0, #0                   ; 02106D40 000050e3
	mov      r5, r2                   ; 02106D44 0250a0e1
	movne    r0, #0                   ; 02106D48 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 02106D4C f880bd18
	; func pointer
	ldr      r0, [pc, #0x64]          ; 02106D50 64009fe5
	; func pointer
	ldr      r1, [pc, #0x64]          ; 02106D54 64109fe5
	mov      r2, #0x200               ; 02106D58 022ca0e3
	bl       CacheMpu_02079040        ; 02106D5C b7c8fdeb
	ldr      r2, [r0, #0x14]          ; 02106D60 142090e5
	mov      r1, #0                   ; 02106D64 0010a0e3
	str      r2, [r4]                 ; 02106D68 002084e5
	str      r7, [r0, #0x1c]          ; 02106D6C 1c7080e5
	str      r5, [r0, #0x28]          ; 02106D70 285080e5
	str      r1, [r0, #0x40]          ; 02106D74 401080e5
	str      r1, [r0, #0x44]          ; 02106D78 441080e5
	str      r6, [r0, #0x24]          ; 02106D7C 246080e5
	str      r1, [r0, #0x3c]          ; 02106D80 3c1080e5
	strh     r1, [r0, #0x20]          ; 02106D84 b012c0e1
	str      r1, [r0, #0x48]          ; 02106D88 481080e5
	str      r1, [r0, #0x4c]          ; 02106D8C 4c1080e5
	strh     r1, [r0, #0x64]          ; 02106D90 b416c0e1
	str      r1, [r0, #0x60]          ; 02106D94 601080e5
	str      r1, [r0, #0xa0]          ; 02106D98 a01080e5
	str      r1, [r0, #0x9c]          ; 02106D9C 9c1080e5
	sub      r1, r1, #1               ; 02106DA0 011041e2
	str      r1, [r0, #0xa4]          ; 02106DA4 a41080e5
	str      r1, [r0, #0xa8]          ; 02106DA8 a81080e5
	bl       Sub_02107DA8             ; 02106DAC fd0300eb
	mov      r0, #1                   ; 02106DB0 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02106DB4 f880bde8
	.word    0x0223BB68          ; 02106DB8
	; func pointer -> Sub_02106E1C
	.word    0x02106E1C          ; 02106DBC
	; func pointer -> Sub_02107D88
	.word    0x02107D88          ; 02106DC0

