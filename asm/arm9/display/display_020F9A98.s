; display/display_020F9A98.s  0x020F9A98-0x020FA110  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


LogoScreensStart::
; General logic (not yet identified)
; arm at 0x020F9A98, 0x38 bytes, class: display
; calls: TaskCreate, LogoSub_020F9AEC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F9A98 08402de9
	; func pointer
	ldr      r0, [pc, #0x20]          ; 020F9A9C 20009fe5
	mov      r1, #0x200               ; 020F9AA0 021ca0e3
	bl       TaskCreate               ; 020F9AA4 60fdfdeb
	; func pointer
	ldr      r2, [pc, #0x18]          ; 020F9AA8 18209fe5
	ldr      r1, [pc, #0x18]          ; 020F9AAC 18109fe5
	str      r2, [r0, #0x10]          ; 020F9AB0 102080e5
	ldr      r0, [r0, #0x14]          ; 020F9AB4 140090e5
	str      r0, [r1]                 ; 020F9AB8 000081e5
	bl       LogoSub_020F9AEC         ; 020F9ABC 0a0000eb
	pop      {r3, pc}                 ; 020F9AC0 0880bde8
	; func pointer -> Display_020F9B0C
	.word    0x020F9B0C          ; 020F9AC4
	; func pointer -> Display_020FA0BC
	.word    0x020FA0BC          ; 020F9AC8
	.word    0x0223B5B4          ; 020F9ACC


LogoScreensAreOver::
; Leaf function (calls nothing)
; arm at 0x020F9AD0, 0x1C bytes, class: display
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F9AD0 10009fe5
	ldr      r0, [r0]                 ; 020F9AD4 000090e5
	cmp      r0, #0                   ; 020F9AD8 000050e3
	moveq    r0, #1                   ; 020F9ADC 0100a003
	movne    r0, #0                   ; 020F9AE0 0000a013
	bx       lr                       ; 020F9AE4 1eff2fe1
	.word    0x0223B5B4          ; 020F9AE8


LogoSub_020F9AEC::
; General logic (not yet identified)
; arm at 0x020F9AEC, 0x20 bytes, class: display
; calls: ModeChange
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F9AEC 08402de9
	mov      r0, #0xc                 ; 020F9AF0 0c00a0e3
	bl       ModeChange               ; 020F9AF4 0428feeb
	ldr      r0, [pc, #8]             ; 020F9AF8 08009fe5
	mov      r1, #0                   ; 020F9AFC 0010a0e3
	str      r1, [r0, #8]             ; 020F9B00 081080e5
	pop      {r3, pc}                 ; 020F9B04 0880bde8
	.word    0x0223B5B4          ; 020F9B08


Display_020F9B0C::
; Contains a loop
; arm at 0x020F9B0C, 0x5B0 bytes, class: display
; calls: BackupIdentify, GfxDrawClipped, ScreenEffectStart, Sub_020FA504, Sub_020FA4CC, Sub_02080E98, Sub_02080EAC, Sub_021170F0 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 020F9B0C f0432de9
	sub      sp, sp, #0x1c            ; 020F9B10 1cd04de2
	ldr      r4, [pc, #0x584]         ; 020F9B14 84459fe5
	ldr      r5, [pc, #0x584]         ; 020F9B18 84559fe5
	ldr      r1, [r4, #8]             ; 020F9B1C 081094e5
	ldr      r6, [pc, #0x580]         ; 020F9B20 80659fe5
	cmp      r1, r5                   ; 020F9B24 050051e1
	mov      r7, #0x3c                ; 020F9B28 3c70a0e3
	mov      r8, #1                   ; 020F9B2C 0180a0e3
	mov      sb, #0                   ; 020F9B30 0090a0e3
	bgt      .loc_020F9BA8            ; 020F9B34 1b0000ca
	cmp      r1, r5                   ; 020F9B38 050051e1
	bge      .loc_020FA074            ; 020F9B3C 4c0100aa
	cmp      r1, #0xe6                ; 020F9B40 e60051e3
	bgt      .loc_020F9B70            ; 020F9B44 090000ca
	bge      .loc_020F9F10            ; 020F9B48 f00000aa
	cmp      r1, #0x32                ; 020F9B4C 320051e3
	bgt      .loc_020F9B64            ; 020F9B50 030000ca
	bge      .loc_020F9CA8            ; 020F9B54 530000aa
	cmp      r1, #0                   ; 020F9B58 000051e3
	beq      .loc_020F9C10            ; 020F9B5C 2b00000a
	b        .loc_020FA094            ; 020F9B60 4b0100ea
.loc_020F9B64:
	cmp      r1, #0xc8                ; 020F9B64 c80051e3
	beq      .loc_020F9EE4            ; 020F9B68 dd00000a
	b        .loc_020FA094            ; 020F9B6C 480100ea
.loc_020F9B70:
	cmp      r1, #0xfa                ; 020F9B70 fa0051e3
	bgt      .loc_020F9B9C            ; 020F9B74 080000ca
	bge      .loc_020FA008            ; 020F9B78 220100aa
	cmp      r1, #0xf0                ; 020F9B7C f00051e3
	bgt      .loc_020FA094            ; 020F9B80 430100ca
	cmp      r1, #0xee                ; 020F9B84 ee0051e3
	blt      .loc_020FA094            ; 020F9B88 410100ba
	beq      .loc_020F9F50            ; 020F9B8C ef00000a
	cmp      r1, #0xf0                ; 020F9B90 f00051e3
	beq      .loc_020F9F64            ; 020F9B94 f200000a
	b        .loc_020FA094            ; 020F9B98 3d0100ea
.loc_020F9B9C:
	cmp      r1, #0x104               ; 020F9B9C 410f51e3
	beq      .loc_020FA034            ; 020F9BA0 2301000a
	b        .loc_020FA094            ; 020F9BA4 3a0100ea
.loc_020F9BA8:
	add      r0, r5, #0x154           ; 020F9BA8 550f85e2
	cmp      r1, r0                   ; 020F9BAC 000051e1
	bgt      .loc_020F9BD8            ; 020F9BB0 080000ca
	bge      .loc_020F9E00            ; 020F9BB4 910000aa
	cmp      r1, #0x258               ; 020F9BB8 960f51e3
	bgt      .loc_020F9BC8            ; 020F9BBC 010000ca
	bge      .loc_020F9DD0            ; 020F9BC0 820000aa
	b        .loc_020FA094            ; 020F9BC4 320100ea
.loc_020F9BC8:
	ldr      r0, [pc, #0x4dc]         ; 020F9BC8 dc049fe5
	cmp      r1, r0                   ; 020F9BCC 000051e1
	beq      .loc_020F9DFC            ; 020F9BD0 8900000a
	b        .loc_020FA094            ; 020F9BD4 2e0100ea
.loc_020F9BD8:
	cmp      r1, #0x26c               ; 020F9BD8 9b0f51e3
	bgt      .loc_020F9BF4            ; 020F9BDC 040000ca
	bge      .loc_020F9E6C            ; 020F9BE0 a10000aa
	ldr      r0, [pc, #0x4c4]         ; 020F9BE4 c4049fe5
	cmp      r1, r0                   ; 020F9BE8 000051e1
	beq      .loc_020F9E2C            ; 020F9BEC 8e00000a
	b        .loc_020FA094            ; 020F9BF0 270100ea
.loc_020F9BF4:
	ldr      r0, [pc, #0x4b8]         ; 020F9BF4 b8049fe5
	cmp      r1, r0                   ; 020F9BF8 000051e1
	ble      .loc_020FA094            ; 020F9BFC 240100da
	add      r0, r0, #1               ; 020F9C00 010080e2
	cmp      r1, r0                   ; 020F9C04 000051e1
	beq      .loc_020FA08C            ; 020F9C08 1f01000a
	b        .loc_020FA094            ; 020F9C0C 200100ea
.loc_020F9C10:
	ldr      r0, [r4, #4]             ; 020F9C10 040094e5
	cmp      r0, #0                   ; 020F9C14 000050e3
	bne      .loc_020F9C9C            ; 020F9C18 1f00001a
	bl       BackupIdentify           ; 020F9C1C 8d88feeb
	cmp      r0, #1                   ; 020F9C20 010050e3
	moveq    r0, #0x32                ; 020F9C24 3200a003
	beq      .loc_020F9C8C            ; 020F9C28 1700000a
	mov      r0, #0x20                ; 020F9C2C 2000a0e3
	str      r0, [sp]                 ; 020F9C30 00008de5
	str      r0, [sp, #4]             ; 020F9C34 04008de5
	mov      r0, sb                   ; 020F9C38 0900a0e1
	mov      r1, sb                   ; 020F9C3C 0910a0e1
	mov      r2, sb                   ; 020F9C40 0920a0e1
	mov      r3, sb                   ; 020F9C44 0930a0e1
	str      sb, [sp, #8]             ; 020F9C48 08908de5
	bl       GfxDrawClipped           ; 020F9C4C 280efeeb
	mov      r0, sb                   ; 020F9C50 0900a0e1
	mov      r1, sb                   ; 020F9C54 0910a0e1
	mov      r2, sb                   ; 020F9C58 0920a0e1
	mov      r3, r8                   ; 020F9C5C 0830a0e1
	bl       ScreenEffectStart        ; 020F9C60 e1fefdeb
	mov      r1, #8                   ; 020F9C64 0810a0e3
	add      r0, sp, #0xc             ; 020F9C68 0c008de2
	str      sb, [sp, #0xc]           ; 020F9C6C 0c908de5
	str      sb, [sp, #0x10]          ; 020F9C70 10908de5
	str      sb, [sp, #0x14]          ; 020F9C74 14908de5
	str      r1, [sp, #0x18]          ; 020F9C78 18108de5
	ldm      r0, {r0, r1, r2, r3}     ; 020F9C7C 0f0090e8
	bl       Sub_020FA504             ; 020F9C80 1f0200eb
	bl       Sub_020FA4CC             ; 020F9C84 100200eb
	ldr      r0, [pc, #0x424]         ; 020F9C88 24049fe5
.loc_020F9C8C:
	str      r0, [r4, #8]             ; 020F9C8C 080084e5
	ldr      r0, [pc, #0x408]         ; 020F9C90 08049fe5
	str      r8, [r0, #4]             ; 020F9C94 048080e5
	b        .loc_020FA094            ; 020F9C98 fd0000ea
.loc_020F9C9C:
	mov      r0, #0x32                ; 020F9C9C 3200a0e3
.loc_020F9CA0:
	str      r0, [r4, #8]             ; 020F9CA0 080084e5
	b        .loc_020FA094            ; 020F9CA4 fa0000ea
.loc_020F9CA8:
	mov      r0, r8                   ; 020F9CA8 0800a0e1
	bl       Sub_02080E98             ; 020F9CAC 791cfeeb
	str      r0, [r4, #0xc]           ; 020F9CB0 0c0084e5
	mov      r0, r8                   ; 020F9CB4 0800a0e1
	bl       Sub_02080EAC             ; 020F9CB8 7b1cfeeb
	mov      r6, #3                   ; 020F9CBC 0360a0e3
	str      r0, [r4, #0x10]          ; 020F9CC0 100084e5
	mov      r0, r6                   ; 020F9CC4 0600a0e1
	bl       Sub_02080E98             ; 020F9CC8 721cfeeb
	str      r0, [r4, #0x14]          ; 020F9CCC 140084e5
	mov      r0, r6                   ; 020F9CD0 0600a0e1
	bl       Sub_02080EAC             ; 020F9CD4 741cfeeb
	str      r0, [r4, #0x18]          ; 020F9CD8 180084e5
	mov      r5, #0x20                ; 020F9CDC 2050a0e3
	str      r5, [sp]                 ; 020F9CE0 00508de5
	stmib    sp, {r5, sb}             ; 020F9CE4 20028de9
	mov      r0, sb                   ; 020F9CE8 0900a0e1
	mov      r1, r8                   ; 020F9CEC 0810a0e1
	mov      r2, sb                   ; 020F9CF0 0920a0e1
	mov      r3, sb                   ; 020F9CF4 0930a0e1
	bl       GfxDrawClipped           ; 020F9CF8 fd0dfeeb
	str      r5, [sp]                 ; 020F9CFC 00508de5
	stmib    sp, {r5, sb}             ; 020F9D00 20028de9
	mov      r0, r8                   ; 020F9D04 0800a0e1
	mov      r1, r8                   ; 020F9D08 0810a0e1
	mov      r2, sb                   ; 020F9D0C 0920a0e1
	mov      r3, sb                   ; 020F9D10 0930a0e1
	bl       GfxDrawClipped           ; 020F9D14 f60dfeeb
	str      r5, [sp]                 ; 020F9D18 00508de5
	stmib    sp, {r5, sb}             ; 020F9D1C 20028de9
	mov      r0, sb                   ; 020F9D20 0900a0e1
	mov      r1, r6                   ; 020F9D24 0610a0e1
	mov      r2, sb                   ; 020F9D28 0920a0e1
	mov      r3, sb                   ; 020F9D2C 0930a0e1
	bl       GfxDrawClipped           ; 020F9D30 ef0dfeeb
	str      r5, [sp]                 ; 020F9D34 00508de5
	mov      r1, r6                   ; 020F9D38 0610a0e1
	mov      r0, r8                   ; 020F9D3C 0800a0e1
	mov      r2, sb                   ; 020F9D40 0920a0e1
	mov      r3, sb                   ; 020F9D44 0930a0e1
	stmib    sp, {r5, sb}             ; 020F9D48 20028de9
	bl       GfxDrawClipped           ; 020F9D4C e80dfeeb
	mov      r0, sb                   ; 020F9D50 0900a0e1
	mov      r1, sb                   ; 020F9D54 0910a0e1
	mov      r2, r8                   ; 020F9D58 0820a0e1
	mov      r3, r7                   ; 020F9D5C 0730a0e1
	bl       ScreenEffectStart        ; 020F9D60 a1fefdeb
	mov      r0, r8                   ; 020F9D64 0800a0e1
	mov      r1, sb                   ; 020F9D68 0910a0e1
	mov      r2, r8                   ; 020F9D6C 0820a0e1
	mov      r3, r7                   ; 020F9D70 0730a0e1
	bl       ScreenEffectStart        ; 020F9D74 9cfefdeb
	mov      r6, #5                   ; 020F9D78 0560a0e3
	mov      r0, r6                   ; 020F9D7C 0600a0e1
	bl       Sub_021170F0             ; 020F9D80 da7400eb
	sub      r5, r6, #6               ; 020F9D84 065046e2
	mov      r1, sb                   ; 020F9D88 0910a0e1
	mov      r2, r5                   ; 020F9D8C 0520a0e1
	mov      r3, r5                   ; 020F9D90 0530a0e1
	bl       Sub_020B7EE0             ; 020F9D94 51f8feeb
	mov      r0, r6                   ; 020F9D98 0600a0e1
	bl       Sub_021170F0             ; 020F9D9C d37400eb
	mov      r1, r8                   ; 020F9DA0 0810a0e1
	mov      r2, r5                   ; 020F9DA4 0520a0e1
	mov      r3, r5                   ; 020F9DA8 0530a0e1
	bl       Sub_020B7EE0             ; 020F9DAC 4bf8feeb
	mov      r0, sb                   ; 020F9DB0 0900a0e1
	bl       Sub_021170F0             ; 020F9DB4 cd7400eb
	mov      r1, r5                   ; 020F9DB8 0510a0e1
	mov      r2, r5                   ; 020F9DBC 0520a0e1
	mov      r3, r5                   ; 020F9DC0 0530a0e1
	bl       Sub_020B7EE0             ; 020F9DC4 45f8feeb
	mov      r0, #0x258               ; 020F9DC8 960fa0e3
	b        .loc_020F9CA0            ; 020F9DCC b3ffffea
.loc_020F9DD0:
	mov      r0, r8                   ; 020F9DD0 0800a0e1
	bl       ScreenEffectIsIdle       ; 020F9DD4 d1fefdeb
	cmp      r0, #1                   ; 020F9DD8 010050e3
	bne      .loc_020FA094            ; 020F9DDC ac00001a
	mov      r2, sb                   ; 020F9DE0 0920a0e1
	ldr      r0, [pc, #0x2bc]         ; 020F9DE4 bc029fe5
	sub      r3, r2, #1               ; 020F9DE8 013042e2
	mov      r1, r7                   ; 020F9DEC 0710a0e1
	bl       Sub_020B8A78             ; 020F9DF0 20fbfeeb
	add      r0, r5, #0x154           ; 020F9DF4 550f85e2
	b        .loc_020F9CA0            ; 020F9DF8 a8ffffea
.loc_020F9DFC:
	b        .loc_020F9E3C            ; 020F9DFC 0e0000ea
.loc_020F9E00:
	mov      r0, r6                   ; 020F9E00 0600a0e1
	bl       Sub_020B8A98             ; 020F9E04 23fbfeeb
	cmp      r0, #1                   ; 020F9E08 010050e3
	bne      .loc_020FA094            ; 020F9E0C a000001a
	mov      r2, sb                   ; 020F9E10 0920a0e1
	mov      r0, r6                   ; 020F9E14 0600a0e1
	sub      r3, r2, #1               ; 020F9E18 013042e2
	mov      r1, r7                   ; 020F9E1C 0710a0e1
	bl       Sub_020B8A78             ; 020F9E20 14fbfeeb
	ldr      r0, [pc, #0x284]         ; 020F9E24 84029fe5
	b        .loc_020F9CA0            ; 020F9E28 9cffffea
.loc_020F9E2C:
	ldr      r0, [pc, #0x274]         ; 020F9E2C 74029fe5
	bl       Sub_020B8A98             ; 020F9E30 18fbfeeb
	cmp      r0, #1                   ; 020F9E34 010050e3
	bne      .loc_020FA094            ; 020F9E38 9500001a
.loc_020F9E3C:
	mov      r1, r8                   ; 020F9E3C 0810a0e1
	mov      r2, r8                   ; 020F9E40 0820a0e1
	mov      r3, r7                   ; 020F9E44 0730a0e1
	mov      r0, sb                   ; 020F9E48 0900a0e1
	bl       ScreenEffectStart        ; 020F9E4C 66fefdeb
	mov      r0, r8                   ; 020F9E50 0800a0e1
	mov      r1, r8                   ; 020F9E54 0810a0e1
	mov      r2, r8                   ; 020F9E58 0820a0e1
	mov      r3, r7                   ; 020F9E5C 0730a0e1
	bl       ScreenEffectStart        ; 020F9E60 61fefdeb
	mov      r0, #0x26c               ; 020F9E64 9b0fa0e3
	b        .loc_020F9CA0            ; 020F9E68 8cffffea
.loc_020F9E6C:
	mov      r0, sb                   ; 020F9E6C 0900a0e1
	bl       ScreenEffectIsIdle       ; 020F9E70 aafefdeb
	cmp      r0, #1                   ; 020F9E74 010050e3
	bne      .loc_020FA094            ; 020F9E78 8500001a
	mov      r5, #2                   ; 020F9E7C 0250a0e3
	mov      r0, r5                   ; 020F9E80 0500a0e1
	bl       Sub_021170F0             ; 020F9E84 997400eb
	sub      r5, r5, #3               ; 020F9E88 035045e2
	mov      r1, r5                   ; 020F9E8C 0510a0e1
	mov      r2, r5                   ; 020F9E90 0520a0e1
	mov      r3, r5                   ; 020F9E94 0530a0e1
	bl       Sub_020B7EE0             ; 020F9E98 10f8feeb
	mov      r0, #3                   ; 020F9E9C 0300a0e3
	bl       Sub_021170F0             ; 020F9EA0 927400eb
	mov      r1, r5                   ; 020F9EA4 0510a0e1
	mov      r2, r5                   ; 020F9EA8 0520a0e1
	mov      r3, r5                   ; 020F9EAC 0530a0e1
	bl       Sub_020B7EE0             ; 020F9EB0 0af8feeb
	mov      r0, sb                   ; 020F9EB4 0900a0e1
	mov      r1, sb                   ; 020F9EB8 0910a0e1
	mov      r2, r8                   ; 020F9EBC 0820a0e1
	mov      r3, r7                   ; 020F9EC0 0730a0e1
	bl       ScreenEffectStart        ; 020F9EC4 48fefdeb
	mov      r1, sb                   ; 020F9EC8 0910a0e1
	mov      r3, r7                   ; 020F9ECC 0730a0e1
	mov      r0, r8                   ; 020F9ED0 0800a0e1
	mov      r2, r8                   ; 020F9ED4 0820a0e1
	bl       ScreenEffectStart        ; 020F9ED8 43fefdeb
	mov      r0, #0xc8                ; 020F9EDC c800a0e3
	b        .loc_020F9CA0            ; 020F9EE0 6effffea
.loc_020F9EE4:
	mov      r0, r8                   ; 020F9EE4 0800a0e1
	bl       ScreenEffectIsIdle       ; 020F9EE8 8cfefdeb
	cmp      r0, #1                   ; 020F9EEC 010050e3
	bne      .loc_020FA094            ; 020F9EF0 6700001a
	mov      r2, sb                   ; 020F9EF4 0920a0e1
	ldr      r0, [pc, #0x1a8]         ; 020F9EF8 a8019fe5
	sub      r3, r2, #1               ; 020F9EFC 013042e2
	mov      r1, #0x78                ; 020F9F00 7810a0e3
	bl       Sub_020B8A78             ; 020F9F04 dbfafeeb
	mov      r0, #0xe6                ; 020F9F08 e600a0e3
	b        .loc_020F9CA0            ; 020F9F0C 63ffffea
.loc_020F9F10:
	ldr      r0, [pc, #0x190]         ; 020F9F10 90019fe5
	bl       Sub_020B8A98             ; 020F9F14 dffafeeb
	cmp      r0, #1                   ; 020F9F18 010050e3
	bne      .loc_020FA094            ; 020F9F1C 5c00001a
	mov      r1, r8                   ; 020F9F20 0810a0e1
	mov      r2, r8                   ; 020F9F24 0820a0e1
	mov      r3, r7                   ; 020F9F28 0730a0e1
	mov      r0, sb                   ; 020F9F2C 0900a0e1
	bl       ScreenEffectStart        ; 020F9F30 2dfefdeb
	mov      r0, r8                   ; 020F9F34 0800a0e1
	mov      r1, r8                   ; 020F9F38 0810a0e1
	mov      r2, r8                   ; 020F9F3C 0820a0e1
	mov      r3, r7                   ; 020F9F40 0730a0e1
	bl       ScreenEffectStart        ; 020F9F44 28fefdeb
	mov      r0, #0xee                ; 020F9F48 ee00a0e3
	b        .loc_020F9CA0            ; 020F9F4C 53ffffea
.loc_020F9F50:
	mov      r0, sb                   ; 020F9F50 0900a0e1
	bl       ScreenEffectIsIdle       ; 020F9F54 71fefdeb
	cmp      r0, #1                   ; 020F9F58 010050e3
	moveq    r0, #0xf0                ; 020F9F5C f000a003
	b        .loc_020FA084            ; 020F9F60 470000ea
.loc_020F9F64:
	mov      r5, #0x20                ; 020F9F64 2050a0e3
	str      r5, [sp]                 ; 020F9F68 00508de5
	stmib    sp, {r5, sb}             ; 020F9F6C 20028de9
	mov      r0, sb                   ; 020F9F70 0900a0e1
	mov      r1, r8                   ; 020F9F74 0810a0e1
	mov      r2, sb                   ; 020F9F78 0920a0e1
	mov      r3, sb                   ; 020F9F7C 0930a0e1
	bl       GfxDrawClipped           ; 020F9F80 5b0dfeeb
	str      r5, [sp]                 ; 020F9F84 00508de5
	mov      r0, r8                   ; 020F9F88 0800a0e1
	mov      r1, r8                   ; 020F9F8C 0810a0e1
	mov      r2, sb                   ; 020F9F90 0920a0e1
	mov      r3, sb                   ; 020F9F94 0930a0e1
	stmib    sp, {r5, sb}             ; 020F9F98 20028de9
	bl       GfxDrawClipped           ; 020F9F9C 540dfeeb
	mov      r5, #4                   ; 020F9FA0 0450a0e3
	mov      r0, r5                   ; 020F9FA4 0500a0e1
	bl       Sub_021170F0             ; 020F9FA8 507400eb
	sub      r5, r5, #5               ; 020F9FAC 055045e2
	mov      r1, r5                   ; 020F9FB0 0510a0e1
	mov      r2, r5                   ; 020F9FB4 0520a0e1
	mov      r3, r5                   ; 020F9FB8 0530a0e1
	bl       Sub_020B7EE0             ; 020F9FBC c7f7feeb
	mov      r0, #6                   ; 020F9FC0 0600a0e3
	bl       Sub_021170F0             ; 020F9FC4 497400eb
	mov      r1, r5                   ; 020F9FC8 0510a0e1
	mov      r2, r5                   ; 020F9FCC 0520a0e1
	mov      r3, r5                   ; 020F9FD0 0530a0e1
	bl       Sub_020B7EE0             ; 020F9FD4 c1f7feeb
	mov      r0, r8                   ; 020F9FD8 0800a0e1
	mov      r1, sb                   ; 020F9FDC 0910a0e1
	mov      r2, r8                   ; 020F9FE0 0820a0e1
	mov      r3, r7                   ; 020F9FE4 0730a0e1
	bl       ScreenEffectStart        ; 020F9FE8 fffdfdeb
	mov      r2, r8                   ; 020F9FEC 0820a0e1
	mov      r3, r7                   ; 020F9FF0 0730a0e1
	mov      r0, sb                   ; 020F9FF4 0900a0e1
	mov      r1, sb                   ; 020F9FF8 0910a0e1
	bl       ScreenEffectStart        ; 020F9FFC fafdfdeb
	mov      r0, #0xfa                ; 020FA000 fa00a0e3
	b        .loc_020F9CA0            ; 020FA004 25ffffea
.loc_020FA008:
	mov      r0, r8                   ; 020FA008 0800a0e1
	bl       ScreenEffectIsIdle       ; 020FA00C 43fefdeb
	cmp      r0, #1                   ; 020FA010 010050e3
	bne      .loc_020FA094            ; 020FA014 1e00001a
	mov      r2, sb                   ; 020FA018 0920a0e1
	ldr      r0, [pc, #0x84]          ; 020FA01C 84009fe5
	sub      r3, r2, #1               ; 020FA020 013042e2
	mov      r1, #0x78                ; 020FA024 7810a0e3
	bl       Sub_020B8A78             ; 020FA028 92fafeeb
	mov      r0, #0x104               ; 020FA02C 410fa0e3
	b        .loc_020F9CA0            ; 020FA030 1affffea
.loc_020FA034:
	ldr      r0, [pc, #0x6c]          ; 020FA034 6c009fe5
	bl       Sub_020B8A98             ; 020FA038 96fafeeb
	cmp      r0, #1                   ; 020FA03C 010050e3
	bne      .loc_020FA094            ; 020FA040 1300001a
	mov      r1, r8                   ; 020FA044 0810a0e1
	mov      r2, r8                   ; 020FA048 0820a0e1
	mov      r3, r7                   ; 020FA04C 0730a0e1
	mov      r0, sb                   ; 020FA050 0900a0e1
	bl       ScreenEffectStart        ; 020FA054 e4fdfdeb
	mov      r0, r8                   ; 020FA058 0800a0e1
	mov      r1, r8                   ; 020FA05C 0810a0e1
	mov      r2, r8                   ; 020FA060 0820a0e1
	mov      r3, r7                   ; 020FA064 0730a0e1
	bl       ScreenEffectStart        ; 020FA068 dffdfdeb
	str      r5, [r4, #8]             ; 020FA06C 085084e5
	b        .loc_020FA094            ; 020FA070 070000ea
.loc_020FA074:
	mov      r0, r8                   ; 020FA074 0800a0e1
	bl       ScreenEffectIsIdle       ; 020FA078 28fefdeb
	cmp      r0, #1                   ; 020FA07C 010050e3
	ldreq    r0, [pc, #0x30]          ; 020FA080 30009f05
.loc_020FA084:
	streq    r0, [r4, #8]             ; 020FA084 08008405
	b        .loc_020FA094            ; 020FA088 010000ea
.loc_020FA08C:
	bl       TaskGetCurrent           ; 020FA08C 2bfcfdeb
	bl       TaskDelete               ; 020FA090 20fcfdeb
.loc_020FA094:
	bl       Sub_020FA110             ; 020FA094 1d0000eb
	add      sp, sp, #0x1c            ; 020FA098 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020FA09C f083bde8
	.word    0x0223B5B4          ; 020FA0A0
	.word    0x0000010E          ; 020FA0A4
	.word    0x0223B5D0          ; 020FA0A8
	.word    0x0000025D          ; 020FA0AC
	.word    0x00000267          ; 020FA0B0
	.word    0x0000270F          ; 020FA0B4
	.word    0x00002710          ; 020FA0B8


Display_020FA0BC::
; General logic (not yet identified)
; arm at 0x020FA0BC, 0x54 bytes, class: display
; calls: Sub_02080EC0, Sub_02080ED8, Display_02083B54
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020FA0BC 38402de9
	ldr      r4, [pc, #0x44]          ; 020FA0C0 44409fe5
	mov      r5, #1                   ; 020FA0C4 0150a0e3
	ldr      r1, [r4, #0xc]           ; 020FA0C8 0c1094e5
	mov      r0, r5                   ; 020FA0CC 0500a0e1
	bl       Sub_02080EC0             ; 020FA0D0 7a1bfeeb
	ldr      r1, [r4, #0x10]          ; 020FA0D4 101094e5
	mov      r0, r5                   ; 020FA0D8 0500a0e1
	bl       Sub_02080ED8             ; 020FA0DC 7d1bfeeb
	mov      r5, #3                   ; 020FA0E0 0350a0e3
	ldr      r1, [r4, #0x14]          ; 020FA0E4 141094e5
	mov      r0, r5                   ; 020FA0E8 0500a0e1
	bl       Sub_02080EC0             ; 020FA0EC 731bfeeb
	ldr      r1, [r4, #0x18]          ; 020FA0F0 181094e5
	mov      r0, r5                   ; 020FA0F4 0500a0e1
	bl       Sub_02080ED8             ; 020FA0F8 761bfeeb
	mov      r0, #0                   ; 020FA0FC 0000a0e3
	str      r0, [r4]                 ; 020FA100 000084e5
	bl       Display_02083B54         ; 020FA104 9226feeb
	pop      {r3, r4, r5, pc}         ; 020FA108 3880bde8
	.word    0x0223B5B4          ; 020FA10C

