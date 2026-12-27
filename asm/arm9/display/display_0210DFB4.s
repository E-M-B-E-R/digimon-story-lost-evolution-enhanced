; display/display_0210DFB4.s  0x0210DFB4-0x0210EAF4  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_0210DFB4::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Uses multiply instructions
; Contains a loop
; arm at 0x0210DFB4, 0x57C bytes, class: display
; calls: TaskGetCurrent, Sub_0210F2EC, ScreenEffectIsIdle, SoundEffectPlay, Sub_02087A8C, PaletteFlashStart, SoundEffectStop, PaletteAnimIsRunning ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0210DFB4 f8432de9
	sub      sp, sp, #0x98            ; 0210DFB8 98d04de2
	mov      r7, #1                   ; 0210DFBC 0170a0e3
	mov      r6, #0                   ; 0210DFC0 0060a0e3
	bl       TaskGetCurrent           ; 0210DFC4 5dacfdeb
	mov      r4, r0                   ; 0210DFC8 0040a0e1
	ldr      r1, [r4, #0x2c]          ; 0210DFCC 2c1094e5
	ldr      r5, [pc, #0x534]         ; 0210DFD0 34559fe5
	cmp      r1, r5                   ; 0210DFD4 050051e1
	bgt      .loc_0210E02C            ; 0210DFD8 130000ca
	bge      .loc_0210E214            ; 0210DFDC 8c0000aa
	sub      r0, r5, #0x7d0           ; 0210DFE0 7d0e45e2
	cmp      r1, r0                   ; 0210DFE4 000051e1
	bgt      .loc_0210E00C            ; 0210DFE8 070000ca
	bge      .loc_0210E100            ; 0210DFEC 430000aa
	cmp      r1, #0                   ; 0210DFF0 000051e3
	bgt      .loc_0210E000            ; 0210DFF4 010000ca
	beq      .loc_0210E088            ; 0210DFF8 2200000a
	b        .loc_0210E484            ; 0210DFFC 200100ea
.loc_0210E000:
	cmp      r1, #0x3e8               ; 0210E000 fa0f51e3
	beq      .loc_0210E0E8            ; 0210E004 3700000a
	b        .loc_0210E484            ; 0210E008 1d0100ea
.loc_0210E00C:
	cmp      r1, #0x7d0               ; 0210E00C 7d0e51e3
	bgt      .loc_0210E01C            ; 0210E010 010000ca
	beq      .loc_0210E120            ; 0210E014 4100000a
	b        .loc_0210E484            ; 0210E018 190100ea
.loc_0210E01C:
	sub      r0, r5, #0x64            ; 0210E01C 640045e2
	cmp      r1, r0                   ; 0210E020 000051e1
	beq      .loc_0210E144            ; 0210E024 4600000a
	b        .loc_0210E484            ; 0210E028 150100ea
.loc_0210E02C:
	cmp      r1, #0xfa0               ; 0210E02C fa0e51e3
	bgt      .loc_0210E058            ; 0210E030 080000ca
	bge      .loc_0210E368            ; 0210E034 cb0000aa
	add      r0, r5, #0x32            ; 0210E038 320085e2
	cmp      r1, r0                   ; 0210E03C 000051e1
	bgt      .loc_0210E04C            ; 0210E040 010000ca
	beq      .loc_0210E2AC            ; 0210E044 9800000a
	b        .loc_0210E484            ; 0210E048 0d0100ea
.loc_0210E04C:
	cmp      r1, #0xc80               ; 0210E04C 320d51e3
	beq      .loc_0210E350            ; 0210E050 be00000a
	b        .loc_0210E484            ; 0210E054 0a0100ea
.loc_0210E058:
	ldr      r5, [pc, #0x4b0]         ; 0210E058 b0549fe5
	cmp      r1, r5                   ; 0210E05C 050051e1
	bgt      .loc_0210E078            ; 0210E060 040000ca
	bge      .loc_0210E434            ; 0210E064 f20000aa
	sub      r0, r5, #0x384           ; 0210E068 e10f45e2
	cmp      r1, r0                   ; 0210E06C 000051e1
	beq      .loc_0210E424            ; 0210E070 eb00000a
	b        .loc_0210E484            ; 0210E074 020100ea
.loc_0210E078:
	add      r0, r5, #0xa             ; 0210E078 0a0085e2
	cmp      r1, r0                   ; 0210E07C 000051e1
	beq      .loc_0210E450            ; 0210E080 f200000a
	b        .loc_0210E484            ; 0210E084 fe0000ea
.loc_0210E088:
	mov      r0, #2                   ; 0210E088 0200a0e3
	str      r0, [sp, #0x30]          ; 0210E08C 30008de5
	str      r7, [sp, #0x2c]          ; 0210E090 2c708de5
	ldr      r1, [r4, #0x3c]          ; 0210E094 3c1094e5
	add      r0, sp, #0x34            ; 0210E098 34008de2
	ldm      r1, {r2, r3}             ; 0210E09C 0c0091e8
	stm      r0, {r2, r3}             ; 0210E0A0 0c0080e8
	ldr      r1, [r4, #0x78]          ; 0210E0A4 781094e5
	add      r0, sp, #0x3c            ; 0210E0A8 3c008de2
	ldm      r1, {r2, r3}             ; 0210E0AC 0c0091e8
	stm      r0, {r2, r3}             ; 0210E0B0 0c0080e8
	add      r0, sp, #0x2c            ; 0210E0B4 2c008de2
	strb     r6, [sp, #0x44]          ; 0210E0B8 4460cde5
	strb     r7, [sp, #0x45]          ; 0210E0BC 4570cde5
	strb     r6, [sp, #0x46]          ; 0210E0C0 4660cde5
	strb     r6, [sp, #0x47]          ; 0210E0C4 4760cde5
	strb     r6, [sp, #0x48]          ; 0210E0C8 4860cde5
	strh     r7, [sp, #0x4a]          ; 0210E0CC ba74cde1
	bl       Sub_0210F2EC             ; 0210E0D0 850400eb
	mov      r0, #0x3c                ; 0210E0D4 3c00a0e3
	str      r0, [r4, #0x30]          ; 0210E0D8 300084e5
	mov      r0, #0x3e8               ; 0210E0DC fa0fa0e3
.loc_0210E0E0:
	str      r0, [r4, #0x2c]          ; 0210E0E0 2c0084e5
	b        .loc_0210E484            ; 0210E0E4 e60000ea
.loc_0210E0E8:
	mov      r0, #3                   ; 0210E0E8 0300a0e3
	bl       ScreenEffectIsIdle       ; 0210E0EC 0baefdeb
	cmp      r0, #0                   ; 0210E0F0 000050e3
	bne      .loc_0210E484            ; 0210E0F4 e200001a
	sub      r0, r5, #0x7d0           ; 0210E0F8 7d0e45e2
	str      r0, [r4, #0x2c]          ; 0210E0FC 2c0084e5
.loc_0210E100:
	ldr      r0, [r4, #0x30]          ; 0210E100 300094e5
	subs     r0, r0, #1               ; 0210E104 010050e2
	str      r0, [r4, #0x30]          ; 0210E108 300084e5
	bpl      .loc_0210E484            ; 0210E10C dc00005a
	mov      r0, #0xf8                ; 0210E110 f800a0e3
	bl       SoundEffectPlay          ; 0210E114 2ef8fdeb
	mov      r0, #0x7d0               ; 0210E118 7d0ea0e3
	b        .loc_0210E0E0            ; 0210E11C efffffea
.loc_0210E120:
	ldr      r0, [r4, #0x38]          ; 0210E120 380094e5
	add      r0, r0, #0x800           ; 0210E124 020b80e2
	str      r0, [r4, #0x38]          ; 0210E128 380084e5
	cmp      r0, #0x64000             ; 0210E12C 190950e3
	movge    r0, #0x64000             ; 0210E130 1909a0a3
	strge    r0, [r4, #0x38]          ; 0210E134 380084a5
	subge    r0, r5, #0x64            ; 0210E138 640045a2
	strge    r0, [r4, #0x2c]          ; 0210E13C 2c0084a5
	b        .loc_0210E484            ; 0210E140 cf0000ea
.loc_0210E144:
	; ptr 0x0214583C
	ldr      r1, [pc, #0x3c8]         ; 0210E144 c8139fe5
	; ptr 0x02145834
	ldr      r0, [pc, #0x3c8]         ; 0210E148 c8039fe5
	ldrh     r3, [r1]                 ; 0210E14C b030d1e1
	ldrh     r2, [r1, #2]             ; 0210E150 b220d1e1
	mov      r6, #2                   ; 0210E154 0260a0e3
	strh     r3, [sp, #0x24]          ; 0210E158 b432cde1
	strh     r2, [sp, #0x26]          ; 0210E15C b622cde1
	ldrh     r3, [r1, #4]             ; 0210E160 b430d1e1
	ldrh     r1, [r1, #6]             ; 0210E164 b610d1e1
	ldrh     r2, [r0]                 ; 0210E168 b020d0e1
	add      r8, sp, #0x20            ; 0210E16C 20808de2
	strh     r3, [sp, #0x28]          ; 0210E170 b832cde1
	strh     r1, [sp, #0x2a]          ; 0210E174 ba12cde1
	ldrh     r0, [r0, #2]             ; 0210E178 b200d0e1
	mov      r1, #0                   ; 0210E17C 0010a0e3
	add      r3, sp, #0x24            ; 0210E180 24308de2
	strh     r2, [sp, #0x20]          ; 0210E184 b022cde1
	strh     r0, [sp, #0x22]          ; 0210E188 b202cde1
	str      r1, [sp]                 ; 0210E18C 00108de5
	stmib    sp, {r1, r3}             ; 0210E190 0a008de9
	mov      r0, r7                   ; 0210E194 0700a0e1
	mov      r2, r6                   ; 0210E198 0620a0e1
	mov      r3, #0x33                ; 0210E19C 3330a0e3
	str      r8, [sp, #0xc]           ; 0210E1A0 0c808de5
	bl       Sub_02087A8C             ; 0210E1A4 38e6fdeb
	ldr      sb, [pc, #0x36c]         ; 0210E1A8 6c939fe5
	rsb      r7, r7, #0x8000          ; 0210E1AC 027967e2
	str      sb, [sp]                 ; 0210E1B0 00908de5
	mov      r8, #0x1000              ; 0210E1B4 018aa0e3
	str      r8, [sp, #4]             ; 0210E1B8 04808de5
	mov      r3, r7                   ; 0210E1BC 0730a0e1
	str      r6, [sp, #8]             ; 0210E1C0 08608de5
	mov      r0, #0x84                ; 0210E1C4 8400a0e3
	mov      r1, #0x40                ; 0210E1C8 4010a0e3
	mov      r2, #0x30                ; 0210E1CC 3020a0e3
	bl       PaletteFlashStart        ; 0210E1D0 3af3fdeb
	str      r0, [r4, #0xb4]          ; 0210E1D4 b40084e5
	str      sb, [sp]                 ; 0210E1D8 00908de5
	str      r8, [sp, #4]             ; 0210E1DC 04808de5
	mov      r3, r7                   ; 0210E1E0 0730a0e1
	str      r6, [sp, #8]             ; 0210E1E4 08608de5
	mov      r0, #0x80                ; 0210E1E8 8000a0e3
	mov      r1, #0x100               ; 0210E1EC 011ca0e3
	mov      r2, #0x20                ; 0210E1F0 2020a0e3
	bl       PaletteFlashStart        ; 0210E1F4 31f3fdeb
	str      r0, [r4, #0xb8]          ; 0210E1F8 b80084e5
	mov      r0, #0xf8                ; 0210E1FC f800a0e3
	bl       SoundEffectStop          ; 0210E200 35f8fdeb
	mov      r0, #6                   ; 0210E204 0600a0e3
	bl       SoundEffectPlay          ; 0210E208 f1f7fdeb
	str      r5, [r4, #0x2c]          ; 0210E20C 2c5084e5
	b        .loc_0210E484            ; 0210E210 9b0000ea
.loc_0210E214:
	ldr      r0, [r4, #0xb4]          ; 0210E214 b40094e5
	bl       PaletteAnimIsRunning     ; 0210E218 4bf3fdeb
	cmp      r0, #0                   ; 0210E21C 000050e3
	bne      .loc_0210E484            ; 0210E220 9700001a
	ldr      r0, [r4, #0xb8]          ; 0210E224 b80094e5
	bl       PaletteAnimIsRunning     ; 0210E228 47f3fdeb
	cmp      r0, #0                   ; 0210E22C 000050e3
	bne      .loc_0210E484            ; 0210E230 9300001a
	mov      r1, r6                   ; 0210E234 0610a0e1
	str      r1, [r4, #0xb4]          ; 0210E238 b41084e5
	; ptr 0x02145844
	ldr      r2, [pc, #0x2dc]         ; 0210E23C dc229fe5
	str      r1, [r4, #0xb8]          ; 0210E240 b81084e5
	ldrh     r5, [r2]                 ; 0210E244 b050d2e1
	ldrh     r3, [r2, #2]             ; 0210E248 b230d2e1
	; ptr 0x02145838
	ldr      r0, [pc, #0x2d0]         ; 0210E24C d0029fe5
	strh     r5, [sp, #0x18]          ; 0210E250 b851cde1
	strh     r3, [sp, #0x1a]          ; 0210E254 ba31cde1
	ldrh     r6, [r2, #4]             ; 0210E258 b460d2e1
	ldrh     r2, [r2, #6]             ; 0210E25C b620d2e1
	ldrh     r3, [r0]                 ; 0210E260 b030d0e1
	add      r7, sp, #0x18            ; 0210E264 18708de2
	strh     r6, [sp, #0x1c]          ; 0210E268 bc61cde1
	strh     r2, [sp, #0x1e]          ; 0210E26C be21cde1
	ldrh     r2, [r0, #2]             ; 0210E270 b220d0e1
	mov      r0, #4                   ; 0210E274 0400a0e3
	mov      r5, #2                   ; 0210E278 0250a0e3
	strh     r3, [sp, #0x14]          ; 0210E27C b431cde1
	strh     r2, [sp, #0x16]          ; 0210E280 b621cde1
	str      r1, [sp]                 ; 0210E284 00108de5
	stmib    sp, {r0, r7}             ; 0210E288 81008de9
	add      r6, sp, #0x14            ; 0210E28C 14608de2
	mov      r2, r5                   ; 0210E290 0520a0e1
	mov      r0, #1                   ; 0210E294 0100a0e3
	mov      r3, #0x33                ; 0210E298 3330a0e3
	str      r6, [sp, #0xc]           ; 0210E29C 0c608de5
	bl       Sub_02087A8C             ; 0210E2A0 f9e5fdeb
	rsb      r0, r5, #0xc50           ; 0210E2A4 c50e65e2
	b        .loc_0210E0E0            ; 0210E2A8 8cffffea
.loc_0210E2AC:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r5, [pc, #0x274]         ; 0210E2AC 74529fe5
	mov      r0, #0xff                ; 0210E2B0 ff00a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r5]                 ; 0210E2B4 b000c5e1
	mov      r0, #0xbf                ; 0210E2B8 bf00a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r5, #4]             ; 0210E2BC b400c5e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [r5, #8]             ; 0210E2C0 b810d5e1
	mov      r0, r6                   ; 0210E2C4 0600a0e1
	mov      r2, r6                   ; 0210E2C8 0620a0e1
	bic      r1, r1, #0x3f            ; 0210E2CC 3f10c1e3
	orr      r1, r1, #0x1f            ; 0210E2D0 1f1081e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r5, #8]             ; 0210E2D4 b810c5e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r3, [r5, #0xa]           ; 0210E2D8 ba30d5e1
	mov      r1, r6                   ; 0210E2DC 0610a0e1
	bic      r3, r3, #0x3f            ; 0210E2E0 3f30c3e3
	orr      r7, r3, #0x1f            ; 0210E2E4 1f7083e3
	mov      r3, r6                   ; 0210E2E8 0630a0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r7, [r5, #0xa]           ; 0210E2EC ba70c5e1
	bl       BgSetScroll              ; 0210E2F0 16c6fdeb
	ldr      r0, [r4, #0x1c]          ; 0210E2F4 1c0094e5
	mov      r5, #0x20                ; 0210E2F8 2050a0e3
	orr      r0, r0, #4               ; 0210E2FC 040080e3
	str      r0, [r4, #0x1c]          ; 0210E300 1c0084e5
	mov      r0, r6                   ; 0210E304 0600a0e1
	mov      r1, r6                   ; 0210E308 0610a0e1
	mov      r2, r6                   ; 0210E30C 0620a0e1
	mov      r3, r6                   ; 0210E310 0630a0e1
	str      r5, [sp]                 ; 0210E314 00508de5
	bl       Sub_0207B7B0             ; 0210E318 24b5fdeb
	str      r5, [sp]                 ; 0210E31C 00508de5
	mov      r0, #0x18                ; 0210E320 1800a0e3
	str      r0, [sp, #4]             ; 0210E324 04008de5
	mov      r0, r6                   ; 0210E328 0600a0e1
	mov      r1, r6                   ; 0210E32C 0610a0e1
	mov      r2, r6                   ; 0210E330 0620a0e1
	mov      r3, r6                   ; 0210E334 0630a0e1
	str      r6, [sp, #8]             ; 0210E338 08608de5
	bl       GfxDrawClipped           ; 0210E33C 6cbcfdeb
	mov      r0, #0x3c                ; 0210E340 3c00a0e3
	str      r0, [r4, #0x30]          ; 0210E344 300084e5
	mov      r0, #0xc80               ; 0210E348 320da0e3
	b        .loc_0210E0E0            ; 0210E34C 63ffffea
.loc_0210E350:
	ldr      r0, [r4, #0x30]          ; 0210E350 300094e5
	subs     r0, r0, #1               ; 0210E354 010050e2
	str      r0, [r4, #0x30]          ; 0210E358 300084e5
	movmi    r0, #0xfa0               ; 0210E35C fa0ea043
	strmi    r0, [r4, #0x2c]          ; 0210E360 2c008445
	b        .loc_0210E484            ; 0210E364 460000ea
.loc_0210E368:
	add      r7, sp, #0x10            ; 0210E368 10708de2
	str      r6, [r7]                 ; 0210E36C 006087e5
	ldr      r0, [r4, #0xbc]          ; 0210E370 bc0094e5
	mov      r1, r6                   ; 0210E374 0610a0e1
	mov      r2, #0x78                ; 0210E378 7820a0e3
	bl       MiCpuFill8               ; 0210E37C 01e7fbeb
	ldr      r1, [r4, #0x3c]          ; 0210E380 3c1094e5
	mov      r0, r6                   ; 0210E384 0600a0e1
	add      r1, r1, #0xe             ; 0210E388 0e1081e2
	bl       MsgNameSlotSet           ; 0210E38C 6a5bfeeb
	ldr      r1, [r4, #0x78]          ; 0210E390 781094e5
	mov      r0, #1                   ; 0210E394 0100a0e3
	add      r1, r1, #0xe             ; 0210E398 0e1081e2
	bl       MsgNameSlotSet           ; 0210E39C 665bfeeb
	ldr      r0, [r4, #0x20]          ; 0210E3A0 200094e5
	mov      r1, #0x42                ; 0210E3A4 4210a0e3
	bl       MsgGetString             ; 0210E3A8 2f5dfeeb
	mov      r5, #0x3c                ; 0210E3AC 3c50a0e3
	ldr      r1, [r4, #0xbc]          ; 0210E3B0 bc1094e5
	mov      r2, r5                   ; 0210E3B4 0520a0e1
	bl       MsgExpandEscapes         ; 0210E3B8 6059feeb
	sub      r0, r5, #0x3d            ; 0210E3BC 3d0045e2
	str      r0, [sp, #0x54]          ; 0210E3C0 54008de5
	mov      r0, #8                   ; 0210E3C4 0800a0e3
	strb     r0, [sp, #0x58]          ; 0210E3C8 5800cde5
	mov      r0, #9                   ; 0210E3CC 0900a0e3
	strb     r0, [sp, #0x59]          ; 0210E3D0 5900cde5
	mov      r0, #0xa                 ; 0210E3D4 0a00a0e3
	strb     r0, [sp, #0x5a]          ; 0210E3D8 5a00cde5
	mov      r0, #0x10                ; 0210E3DC 1000a0e3
	orr      r0, r0, #0x200000        ; 0210E3E0 020680e3
	str      r0, [sp, #0x74]          ; 0210E3E4 74008de5
	str      r6, [sp, #0x4c]          ; 0210E3E8 4c608de5
	str      r6, [sp, #0x50]          ; 0210E3EC 50608de5
	str      r6, [sp, #0x5c]          ; 0210E3F0 5c608de5
	str      r6, [sp, #0x60]          ; 0210E3F4 60608de5
	str      r6, [sp, #0x70]          ; 0210E3F8 70608de5
	str      r6, [sp, #0x78]          ; 0210E3FC 78608de5
	strb     r6, [sp, #0x80]          ; 0210E400 8060cde5
	ldr      r3, [r4, #0xbc]          ; 0210E404 bc3094e5
	mov      r2, r7                   ; 0210E408 0720a0e1
	mov      r1, r6                   ; 0210E40C 0610a0e1
	add      r0, sp, #0x4c            ; 0210E410 4c008de2
	str      r3, [sp, #0x10]          ; 0210E414 10308de5
	bl       MsgWindowOpen            ; 0210E418 a82afeeb
	rsb      r0, r5, #0x1040          ; 0210E41C 410d65e2
	b        .loc_0210E0E0            ; 0210E420 2effffea
.loc_0210E424:
	bl       MsgWindowIsClosed        ; 0210E424 cf31feeb
	cmp      r0, #0                   ; 0210E428 000050e3
	strne    r5, [r4, #0x2c]          ; 0210E42C 2c508415
	b        .loc_0210E484            ; 0210E430 130000ea
.loc_0210E434:
	str      r7, [r4, #0x24]          ; 0210E434 247084e5
	ldr      r0, [r4, #0x1c]          ; 0210E438 1c0094e5
	tst      r0, #1                   ; 0210E43C 010010e3
	beq      .loc_0210E484            ; 0210E440 0f00000a
	bl       Sub_0210F38C             ; 0210E444 d00300eb
	add      r0, r5, #0xa             ; 0210E448 0a0085e2
	b        .loc_0210E0E0            ; 0210E44C 23ffffea
.loc_0210E450:
	bl       Sub_0210F3B0             ; 0210E450 d60300eb
	cmp      r0, #0                   ; 0210E454 000050e3
	beq      .loc_0210E484            ; 0210E458 0900000a
	ldr      r0, [r4, #0x3c]          ; 0210E45C 3c0094e5
	ldr      r1, [r4, #0x78]          ; 0210E460 781094e5
	bl       Thunk_020AE190           ; 0210E464 497ffeeb
	ldr      r1, [r4, #0x78]          ; 0210E468 781094e5
	ldm      r1, {r0, r1}             ; 0210E46C 030091e8
	bl       Sub_020AE11C             ; 0210E470 297ffeeb
	mov      r0, r4                   ; 0210E474 0400a0e1
	bl       Display_0210E708         ; 0210E478 a20000eb
	mov      r0, r4                   ; 0210E47C 0400a0e1
	bl       TaskDelete               ; 0210E480 24abfdeb
.loc_0210E484:
	ldr      r0, [r4, #0x1c]          ; 0210E484 1c0094e5
	mov      r5, #0                   ; 0210E488 0050a0e3
	tst      r0, #4                   ; 0210E48C 040010e3
	addne    sp, sp, #0x98            ; 0210E490 98d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0210E494 f883bd18
	ldr      r0, [r4, #0x38]          ; 0210E498 380094e5
	asr      r4, r0, #0xc             ; 0210E49C 4046a0e1
	cmp      r4, #0x64                ; 0210E4A0 640054e3
	movgt    r4, #0x64                ; 0210E4A4 6440a0c3
	bgt      .loc_0210E4B4            ; 0210E4A8 010000ca
	cmp      r4, #0                   ; 0210E4AC 000054e3
	movlt    r4, r5                   ; 0210E4B0 0540a0b1
.loc_0210E4B4:
	mov      r0, #0xc0                ; 0210E4B4 c000a0e3
	mul      r2, r4, r0               ; 0210E4B8 940002e0
	ldr      r1, [pc, #0x68]          ; 0210E4BC 68109fe5
	mov      r3, r5                   ; 0210E4C0 0530a0e1
	smull    r0, r6, r1, r2           ; 0210E4C4 9102c6e0
	lsr      r0, r2, #0x1f            ; 0210E4C8 a20fa0e1
	add      r6, r0, r6, asr #5       ; 0210E4CC c66280e0
	mov      r0, r5                   ; 0210E4D0 0500a0e1
	mov      r1, r5                   ; 0210E4D4 0510a0e1
	rsb      r2, r6, #0xc0            ; 0210E4D8 c02066e2
	bl       BgSetScroll              ; 0210E4DC 9bc5fdeb
	rsb      r2, r4, #0x64            ; 0210E4E0 642064e2
	cmp      r2, #0x64                ; 0210E4E4 640052e3
	movgt    r2, #0x64                ; 0210E4E8 6420a0c3
	bgt      .loc_0210E4F8            ; 0210E4EC 010000ca
	cmp      r2, #0                   ; 0210E4F0 000052e3
	movlt    r2, r5                   ; 0210E4F4 0520a0b1
.loc_0210E4F8:
	mov      r0, #0                   ; 0210E4F8 0000a0e3
	mov      r1, #0x10                ; 0210E4FC 1010a0e3
	bl       Sub_0207FE74             ; 0210E500 5bc6fdeb
	add      sp, sp, #0x98            ; 0210E504 98d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0210E508 f883bde8
	.word    0x00000C1C          ; 0210E50C
	.word    0x00001388          ; 0210E510
	.word    0x0214583C          ; 0210E514
	.word    0x02145834          ; 0210E518
	.word    0x00002108          ; 0210E51C
	.word    0x02145844          ; 0210E520
	.word    0x02145838          ; 0210E524
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000040          ; 0210E528
	.word    0x51EB851F          ; 0210E52C


Display_0210E530::
; Leaf function (calls nothing)
; arm at 0x0210E530, 0x14 bytes, class: display
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 0210E530 08009fe5
	mov      r1, #0                   ; 0210E534 0010a0e3
	str      r1, [r0]                 ; 0210E538 001080e5
	bx       lr                       ; 0210E53C 1eff2fe1
	.word    0x0223BB7C          ; 0210E540


Display_0210E544::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0210E544, 0x1C4 bytes, class: display
; calls: Thunk_02088138, DigimonFindByUid, ObjCreate, Sub_02087A48, Sub_0210E844, HeapAlloc, AllocCountInc
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0210E544 f8472de9
	sub      sp, sp, #0x3c            ; 0210E548 3cd04de2
	mov      r5, #0x33                ; 0210E54C 3350a0e3
	mov      r4, r0                   ; 0210E550 0040a0e1
	mov      sb, r1                   ; 0210E554 0190a0e1
	mov      r8, r2                   ; 0210E558 0280a0e1
	mov      r0, r5                   ; 0210E55C 0500a0e1
	ldr      r6, [sp, #0x60]          ; 0210E560 60609de5
	mov      r7, r3                   ; 0210E564 0370a0e1
	bl       Thunk_02088138           ; 0210E568 f2e6fdeb
	mov      r0, sb                   ; 0210E56C 0900a0e1
	mov      r1, r8                   ; 0210E570 0810a0e1
	bl       DigimonFindByUid         ; 0210E574 4c7efeeb
	str      r0, [r4, #0x3c]          ; 0210E578 3c0084e5
	mov      r1, r6                   ; 0210E57C 0610a0e1
	mov      r0, r7                   ; 0210E580 0700a0e1
	bl       DigimonFindByUid         ; 0210E584 487efeeb
	mov      sb, #0                   ; 0210E588 0090a0e3
	str      r0, [r4, #0x78]          ; 0210E58C 780084e5
	mov      sl, #0x41                ; 0210E590 41a0a0e3
	mov      r6, #1                   ; 0210E594 0160a0e3
	str      sl, [sp, #0x18]          ; 0210E598 18a08de5
	str      sb, [sp, #0x1c]          ; 0210E59C 1c908de5
	str      sb, [sp, #0x20]          ; 0210E5A0 20908de5
	strb     r6, [sp, #0x31]          ; 0210E5A4 3160cde5
	add      r1, sp, #0x18            ; 0210E5A8 18108de2
	str      r1, [sp]                 ; 0210E5AC 00108de5
	mov      r0, #0x1c                ; 0210E5B0 1c00a0e3
	mov      r1, r6                   ; 0210E5B4 0610a0e1
	mov      r2, sb                   ; 0210E5B8 0920a0e1
	mov      r3, sb                   ; 0210E5BC 0930a0e1
	bl       ObjCreate                ; 0210E5C0 f9d8fdeb
	str      r0, [r4, #0x34]          ; 0210E5C4 340084e5
	mov      r0, #0x37                ; 0210E5C8 3700a0e3
	strh     r0, [sp, #0x12]          ; 0210E5CC b201cde1
	mov      r0, #0x1e                ; 0210E5D0 1e00a0e3
	strh     r0, [sp, #0x14]          ; 0210E5D4 b401cde1
	mov      r0, #0xa                 ; 0210E5D8 0a00a0e3
	mov      r8, #0x20                ; 0210E5DC 2080a0e3
	strh     r0, [sp, #0x16]          ; 0210E5E0 b601cde1
	mov      r0, #0xf                 ; 0210E5E4 0f00a0e3
	strh     r6, [sp, #0xc]           ; 0210E5E8 bc60cde1
	strh     r0, [sp, #0xe]           ; 0210E5EC be00cde1
	strh     r8, [sp, #0x10]          ; 0210E5F0 b081cde1
	str      sb, [sp]                 ; 0210E5F4 00908de5
	add      r7, sp, #0x10            ; 0210E5F8 10708de2
	add      r6, sp, #0xc             ; 0210E5FC 0c608de2
	str      r7, [sp, #4]             ; 0210E600 04708de5
	mov      r0, sb                   ; 0210E604 0900a0e1
	mov      r1, #2                   ; 0210E608 0210a0e3
	mov      r2, r5                   ; 0210E60C 0520a0e1
	mov      r3, sb                   ; 0210E610 0930a0e1
	str      r6, [sp, #8]             ; 0210E614 08608de5
	bl       Sub_02087A48             ; 0210E618 0ae5fdeb
	mov      r0, #8                   ; 0210E61C 0800a0e3
	strh     r0, [sp, #0x10]          ; 0210E620 b001cde1
	mov      r0, #0x3b                ; 0210E624 3b00a0e3
	strh     r0, [sp, #0x12]          ; 0210E628 b201cde1
	mov      r0, #0x18                ; 0210E62C 1800a0e3
	strh     r0, [sp, #0x14]          ; 0210E630 b401cde1
	mov      r0, #3                   ; 0210E634 0300a0e3
	mov      r2, r5                   ; 0210E638 0520a0e1
	strh     r0, [sp, #0x16]          ; 0210E63C b601cde1
	mov      r5, #4                   ; 0210E640 0450a0e3
	mov      r0, #0x13                ; 0210E644 1300a0e3
	strh     r0, [sp, #0xe]           ; 0210E648 be00cde1
	strh     r5, [sp, #0xc]           ; 0210E64C bc50cde1
	stm      sp, {r5, r7}             ; 0210E650 a0008de8
	mov      r0, sb                   ; 0210E654 0900a0e1
	mov      r1, sb                   ; 0210E658 0910a0e1
	mov      r3, sb                   ; 0210E65C 0930a0e1
	str      r6, [sp, #8]             ; 0210E660 08608de5
	bl       Sub_02087A48             ; 0210E664 f7e4fdeb
	mov      r0, r4                   ; 0210E668 0400a0e1
	bl       Sub_0210E844             ; 0210E66C 740000eb
	add      r2, r8, #0x20c0          ; 0210E670 832d88e2
	sub      r0, sl, #0xfc000001      ; 0210E674 7f034ae2
	strh     r2, [r0]                 ; 0210E678 b020c0e1
	ldr      r1, [pc, #0x78]          ; 0210E67C 78109fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	add      r0, sl, #0x4000003       ; 0210E680 c1038ae2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0]                 ; 0210E684 b010c0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r7, [pc, #0x70]          ; 0210E688 70709fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r6, #0x4000000           ; 0210E68C 0163a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [r7]                 ; 0210E690 b010d7e1
	ldr      r0, [pc, #0x68]          ; 0210E694 68009fe5
	mov      r2, r5                   ; 0210E698 0520a0e1
	bic      r1, r1, #0x3f            ; 0210E69C 3f10c1e3
	orr      r1, r1, #5               ; 0210E6A0 051081e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r7]                 ; 0210E6A4 b010c7e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r3, [r7, #2]             ; 0210E6A8 b230d7e1
	mov      r1, #0x78                ; 0210E6AC 7810a0e3
	bic      r3, r3, #0x3f            ; 0210E6B0 3f30c3e3
	orr      r3, r3, #0x1e            ; 0210E6B4 1e3083e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r3, [r7, #2]             ; 0210E6B8 b230c7e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r3, [r6]                 ; 0210E6BC 003096e5
	bic      r3, r3, #0xe000          ; 0210E6C0 0e3ac3e3
	orr      r3, r3, #0x2000          ; 0210E6C4 023a83e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r3, [r6]                 ; 0210E6C8 003086e5
	str      sb, [r4, #0xb4]          ; 0210E6CC b49084e5
	str      sb, [r4, #0xb8]          ; 0210E6D0 b89084e5
	ldr      r0, [r0]                 ; 0210E6D4 000090e5
	bl       HeapAlloc                ; 0210E6D8 fb67fceb
	movs     r5, r0                   ; 0210E6DC 0050b0e1
	beq      .loc_0210E6E8            ; 0210E6E0 0000000a
	bl       AllocCountInc            ; 0210E6E4 8baefdeb
.loc_0210E6E8:
	mov      r0, #0                   ; 0210E6E8 0000a0e3
	str      r5, [r4, #0xbc]          ; 0210E6EC bc5084e5
	str      r0, [r4, #0x38]          ; 0210E6F0 380084e5
	add      sp, sp, #0x3c            ; 0210E6F4 3cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0210E6F8 f887bde8
	.word    0x000098B0          ; 0210E6FC
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000048          ; 0210E700
	.word    0x02173614          ; 0210E704


Display_0210E708::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; arm at 0x0210E708, 0x13C bytes, class: display
; calls: ObjDestroy, Sub_0210EA08, Sub_0207B7B0, GfxDrawClipped, AllocCountDec, HeapFree, ImageFree, BgSetScroll
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0210E708 f8412de9
	sub      sp, sp, #0xc             ; 0210E70C 0cd04de2
	mov      r8, r0                   ; 0210E710 0080a0e1
	ldr      r0, [r8, #0x34]          ; 0210E714 340098e5
	mvn      r4, #0                   ; 0210E718 0040e0e3
	cmp      r0, r4                   ; 0210E71C 040050e1
	beq      .loc_0210E72C            ; 0210E720 0100000a
	bl       ObjDestroy               ; 0210E724 9ed9fdeb
	str      r4, [r8, #0x34]          ; 0210E728 344088e5
.loc_0210E72C:
	mov      r0, r8                   ; 0210E72C 0800a0e1
	bl       Sub_0210EA08             ; 0210E730 b40000eb
	mov      r6, #0                   ; 0210E734 0060a0e3
	mov      r7, #0x20                ; 0210E738 2070a0e3
	mov      r0, r6                   ; 0210E73C 0600a0e1
	mov      r1, r6                   ; 0210E740 0610a0e1
	mov      r2, r6                   ; 0210E744 0620a0e1
	mov      r3, r6                   ; 0210E748 0630a0e1
	str      r7, [sp]                 ; 0210E74C 00708de5
	bl       Sub_0207B7B0             ; 0210E750 16b4fdeb
	str      r7, [sp]                 ; 0210E754 00708de5
	mov      r5, #0x18                ; 0210E758 1850a0e3
	mov      r0, r6                   ; 0210E75C 0600a0e1
	mov      r1, r6                   ; 0210E760 0610a0e1
	stmib    sp, {r5, r6}             ; 0210E764 60008de9
	mov      r2, r6                   ; 0210E768 0620a0e1
	mov      r3, r6                   ; 0210E76C 0630a0e1
	bl       GfxDrawClipped           ; 0210E770 5fbbfdeb
	mov      r4, #1                   ; 0210E774 0140a0e3
	str      r7, [sp]                 ; 0210E778 00708de5
	mov      r0, r6                   ; 0210E77C 0600a0e1
	mov      r1, r4                   ; 0210E780 0410a0e1
	mov      r2, r6                   ; 0210E784 0620a0e1
	mov      r3, r6                   ; 0210E788 0630a0e1
	bl       Sub_0207B7B0             ; 0210E78C 07b4fdeb
	str      r7, [sp]                 ; 0210E790 00708de5
	mov      r1, r4                   ; 0210E794 0410a0e1
	stmib    sp, {r5, r6}             ; 0210E798 60008de9
	mov      r0, r6                   ; 0210E79C 0600a0e1
	mov      r2, r6                   ; 0210E7A0 0620a0e1
	mov      r3, r6                   ; 0210E7A4 0630a0e1
	bl       GfxDrawClipped           ; 0210E7A8 51bbfdeb
	mov      r4, #2                   ; 0210E7AC 0240a0e3
	str      r7, [sp]                 ; 0210E7B0 00708de5
	mov      r0, r6                   ; 0210E7B4 0600a0e1
	mov      r1, r4                   ; 0210E7B8 0410a0e1
	mov      r2, r6                   ; 0210E7BC 0620a0e1
	mov      r3, r6                   ; 0210E7C0 0630a0e1
	bl       Sub_0207B7B0             ; 0210E7C4 f9b3fdeb
	str      r7, [sp]                 ; 0210E7C8 00708de5
	stmib    sp, {r5, r6}             ; 0210E7CC 60008de9
	mov      r1, r4                   ; 0210E7D0 0410a0e1
	mov      r0, r6                   ; 0210E7D4 0600a0e1
	mov      r2, r6                   ; 0210E7D8 0620a0e1
	mov      r3, r6                   ; 0210E7DC 0630a0e1
	bl       GfxDrawClipped           ; 0210E7E0 43bbfdeb
	ldr      r4, [r8, #0xbc]          ; 0210E7E4 bc4098e5
	cmp      r4, #0                   ; 0210E7E8 000054e3
	beq      .loc_0210E7F4            ; 0210E7EC 0000000a
	bl       AllocCountDec            ; 0210E7F0 4eaefdeb
.loc_0210E7F4:
	ldr      r0, [pc, #0x44]          ; 0210E7F4 44009fe5
	mov      r1, r4                   ; 0210E7F8 0410a0e1
	ldr      r0, [r0]                 ; 0210E7FC 000090e5
	bl       HeapFree                 ; 0210E800 bd67fceb
	mov      r0, #0x33                ; 0210E804 3300a0e3
	bl       ImageFree                ; 0210E808 4ee6fdeb
	mov      r4, #0                   ; 0210E80C 0040a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r5, #0x4000000           ; 0210E810 0153a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [r5]                 ; 0210E814 001095e5
	mov      r0, r4                   ; 0210E818 0400a0e1
	bic      r3, r1, #0xe000          ; 0210E81C 0e3ac1e3
	mov      r1, r4                   ; 0210E820 0410a0e1
	mov      r2, r4                   ; 0210E824 0420a0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r3, [r5]                 ; 0210E828 003085e5
	mov      r3, r4                   ; 0210E82C 0430a0e1
	bl       BgSetScroll              ; 0210E830 c6c4fdeb
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r4, [r5, #0x50]          ; 0210E834 b045c5e1
	add      sp, sp, #0xc             ; 0210E838 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0210E83C f881bde8
	.word    0x02173614          ; 0210E840


Sub_0210E844::
; General logic (not yet identified)
; arm at 0x0210E844, 0x1C4 bytes
; calls: Sub_020ECC44, MsgGetString, Sub_020ECEE0, Sub_020F8B30, Sub_020F8FB8, Sub_020F9244, SpeciesGetInfo, ObjCreate ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0210E844 f8472de9
	sub      sp, sp, #0x44            ; 0210E848 44d04de2
	mov      r6, #0                   ; 0210E84C 0060a0e3
	mov      r1, #4                   ; 0210E850 0410a0e3
	stm      sp, {r1, r6}             ; 0210E854 42008de8
	mov      r5, #1                   ; 0210E858 0150a0e3
	mov      r7, r0                   ; 0210E85C 0070a0e1
	mov      r0, r6                   ; 0210E860 0600a0e1
	mov      r1, r5                   ; 0210E864 0510a0e1
	mov      r2, r6                   ; 0210E868 0620a0e1
	mov      r3, r6                   ; 0210E86C 0630a0e1
	str      r5, [sp, #8]             ; 0210E870 08508de5
	bl       Sub_020ECC44             ; 0210E874 f278ffeb
	str      r0, [r7, #0x40]          ; 0210E878 400087e5
	ldrh     r2, [r0, #0x64]          ; 0210E87C b426d0e1
	mov      r1, #0xa                 ; 0210E880 0a10a0e3
	mov      r0, r6                   ; 0210E884 0600a0e1
	stm      sp, {r1, r6}             ; 0210E888 42008de8
	add      r2, r2, #0               ; 0210E88C 002082e2
	lsl      r8, r2, #0x10            ; 0210E890 0288a0e1
	lsr      r2, r8, #0x10            ; 0210E894 2828a0e1
	mov      r1, r5                   ; 0210E898 0510a0e1
	mov      r3, r6                   ; 0210E89C 0630a0e1
	str      r5, [sp, #8]             ; 0210E8A0 08508de5
	bl       Sub_020ECC44             ; 0210E8A4 e678ffeb
	str      r0, [r7, #0x7c]          ; 0210E8A8 7c0087e5
	ldr      r0, [r7, #0x20]          ; 0210E8AC 200097e5
	mov      r1, #0x48                ; 0210E8B0 4810a0e3
	bl       MsgGetString             ; 0210E8B4 ec5bfeeb
	mov      r1, r0                   ; 0210E8B8 0010a0e1
	ldr      r0, [r7, #0x40]          ; 0210E8BC 400097e5
	bl       Sub_020ECEE0             ; 0210E8C0 8679ffeb
	ldr      r0, [r7, #0x20]          ; 0210E8C4 200097e5
	mov      r1, #0x49                ; 0210E8C8 4910a0e3
	bl       MsgGetString             ; 0210E8CC e65bfeeb
	mov      r1, r0                   ; 0210E8D0 0010a0e1
	ldr      r0, [r7, #0x7c]          ; 0210E8D4 7c0097e5
	bl       Sub_020ECEE0             ; 0210E8D8 8079ffeb
	ldr      r1, [r7, #0x7c]          ; 0210E8DC 7c1097e5
	mov      r0, #0xc                 ; 0210E8E0 0c00a0e3
	ldrh     r1, [r1, #0x64]          ; 0210E8E4 b416d1e1
	mov      r4, #0x58                ; 0210E8E8 5840a0e3
	mov      sl, #0x28                ; 0210E8EC 28a0a0e3
	add      r1, r1, r8, lsr #16      ; 0210E8F0 281881e0
	strh     r1, [r7, #0x28]          ; 0210E8F4 b812c7e1
	add      sb, sp, #0x30            ; 0210E8F8 30908de2
	strb     r0, [sp, #0x40]          ; 0210E8FC 4000cde5
	str      r6, [sp, #0x30]          ; 0210E900 30608de5
	str      r5, [sp, #0x34]          ; 0210E904 34508de5
	strb     r5, [sp, #0x41]          ; 0210E908 4150cde5
	strb     r6, [sp, #0x42]          ; 0210E90C 4260cde5
	str      r4, [sp, #0x38]          ; 0210E910 38408de5
	str      sl, [sp, #0x3c]          ; 0210E914 3ca08de5
	add      r0, r7, #0x44            ; 0210E918 440087e2
	mov      r1, sb                   ; 0210E91C 0910a0e1
	bl       Sub_020F8B30             ; 0210E920 82a8ffeb
	sub      r8, sl, #0x29            ; 0210E924 29804ae2
	ldr      r1, [r7, #0x3c]          ; 0210E928 3c1097e5
	add      r0, r7, #0x44            ; 0210E92C 440087e2
	mov      r2, r8                   ; 0210E930 0820a0e1
	bl       Sub_020F8FB8             ; 0210E934 9fa9ffeb
	mov      r1, sb                   ; 0210E938 0910a0e1
	str      r4, [sp, #0x38]          ; 0210E93C 38408de5
	str      r4, [sp, #0x3c]          ; 0210E940 3c408de5
	add      r0, r7, #0x80            ; 0210E944 800087e2
	bl       Sub_020F8B30             ; 0210E948 78a8ffeb
	ldr      r1, [r7, #0x78]          ; 0210E94C 781097e5
	mov      r2, r8                   ; 0210E950 0820a0e1
	add      r0, r7, #0x80            ; 0210E954 800087e2
	bl       Sub_020F8FB8             ; 0210E958 96a9ffeb
	add      r0, r7, #0x80            ; 0210E95C 800087e2
	mov      r1, r5                   ; 0210E960 0510a0e1
	bl       Sub_020F9244             ; 0210E964 36aaffeb
	mov      r0, #0x65                ; 0210E968 6500a0e3
	str      r0, [sp, #0xc]           ; 0210E96C 0c008de5
	mov      r0, #5                   ; 0210E970 0500a0e3
	strb     r5, [sp, #0x25]          ; 0210E974 2550cde5
	strb     r6, [sp, #0x24]          ; 0210E978 2460cde5
	str      r0, [sp, #0x1c]          ; 0210E97C 1c008de5
	ldr      r0, [r7, #0x3c]          ; 0210E980 3c0097e5
	ldrsh    r0, [r0, #0xc]           ; 0210E984 fc00d0e1
	bl       SpeciesGetInfo           ; 0210E988 9277feeb
	mov      r5, #0xe8                ; 0210E98C e850a0e3
	mov      r1, #0x38                ; 0210E990 3810a0e3
	str      r1, [sp, #0x14]          ; 0210E994 14108de5
	str      r5, [sp, #0x10]          ; 0210E998 10508de5
	add      r4, sp, #0xc             ; 0210E99C 0c408de2
	str      r4, [sp]                 ; 0210E9A0 00408de5
	ldr      r0, [r0, #4]             ; 0210E9A4 040090e5
	mov      r1, r6                   ; 0210E9A8 0610a0e1
	ldrsh    r0, [r0]                 ; 0210E9AC f000d0e1
	mov      r2, r6                   ; 0210E9B0 0620a0e1
	mov      r3, r6                   ; 0210E9B4 0630a0e1
	bl       ObjCreate                ; 0210E9B8 fbd7fdeb
	str      r0, [r7, #0x74]          ; 0210E9BC 740087e5
	ldr      r0, [r7, #0x78]          ; 0210E9C0 780097e5
	ldrsh    r0, [r0, #0xc]           ; 0210E9C4 fc00d0e1
	bl       SpeciesGetInfo           ; 0210E9C8 8277feeb
	mov      r1, #0x68                ; 0210E9CC 6810a0e3
	str      r1, [sp, #0x14]          ; 0210E9D0 14108de5
	str      r5, [sp, #0x10]          ; 0210E9D4 10508de5
	str      r4, [sp]                 ; 0210E9D8 00408de5
	ldr      r0, [r0, #4]             ; 0210E9DC 040090e5
	mov      r1, r6                   ; 0210E9E0 0610a0e1
	ldrsh    r0, [r0]                 ; 0210E9E4 f000d0e1
	mov      r2, r6                   ; 0210E9E8 0620a0e1
	mov      r3, #2                   ; 0210E9EC 0230a0e3
	bl       ObjCreate                ; 0210E9F0 edd7fdeb
	mov      r1, #0x10                ; 0210E9F4 1010a0e3
	str      r0, [r7, #0xb0]          ; 0210E9F8 b00087e5
	bl       ObjFlagsSet              ; 0210E9FC a0d9fdeb
	add      sp, sp, #0x44            ; 0210EA00 44d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0210EA04 f887bde8


Sub_0210EA08::
; Uses multiply instructions
; Contains a loop
; arm at 0x0210EA08, 0x44 bytes
; calls: Sub_020ECE34, Sub_020F8F1C, ObjDestroy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0210EA08 f8432de9
	mov      sb, r0                   ; 0210EA0C 0090a0e1
	mov      r6, #0                   ; 0210EA10 0060a0e3
	add      r5, sb, #0x44            ; 0210EA14 445089e2
	mov      r4, #0x3c                ; 0210EA18 3c40a0e3
.loc_0210EA1C:
	mul      r7, r6, r4               ; 0210EA1C 960407e0
	add      r8, sb, r7               ; 0210EA20 078089e0
	ldr      r0, [r8, #0x40]          ; 0210EA24 400098e5
	bl       Sub_020ECE34             ; 0210EA28 0179ffeb
	add      r0, r5, r7               ; 0210EA2C 070085e0
	bl       Sub_020F8F1C             ; 0210EA30 39a9ffeb
	ldr      r0, [r8, #0x74]          ; 0210EA34 740098e5
	bl       ObjDestroy               ; 0210EA38 d9d8fdeb
	add      r6, r6, #1               ; 0210EA3C 016086e2
	cmp      r6, #2                   ; 0210EA40 020056e3
	blt      .loc_0210EA1C            ; 0210EA44 f4ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0210EA48 f883bde8


Sub_0210EA4C::
; General logic (not yet identified)
; arm at 0x0210EA4C, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0210EA4C 08402de9
	ldr      r0, [pc, #0x14]          ; 0210EA50 14009fe5
	ldr      r0, [r0]                 ; 0210EA54 000090e5
	cmp      r0, #0                   ; 0210EA58 000050e3
	moveq    r0, #0                   ; 0210EA5C 0000a003
	popeq    {r3, pc}                 ; 0210EA60 0880bd08
	bl       TaskFindById             ; 0210EA64 bca9fdeb
	pop      {r3, pc}                 ; 0210EA68 0880bde8
	.word    0x0223BB80          ; 0210EA6C


Sub_0210EA70::
; General logic (not yet identified)
; arm at 0x0210EA70, 0x64 bytes
; calls: DigimonFindByUid, SpeciesGetInfo, StorageCount
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0210EA70 38402de9
	mov      r4, #0                   ; 0210EA74 0040a0e3
	bl       DigimonFindByUid         ; 0210EA78 0b7dfeeb
	mov      r5, r0                   ; 0210EA7C 0050a0e1
	ldrsh    r0, [r5, #0xc]           ; 0210EA80 fc00d5e1
	bl       SpeciesGetInfo           ; 0210EA84 5377feeb
	ldr      r0, [r5, #0x24]          ; 0210EA88 240095e5
	tst      r0, #2                   ; 0210EA8C 020010e3
	orrne    r4, r4, #8               ; 0210EA90 08408413
	tst      r0, #1                   ; 0210EA94 010010e3
	orrne    r4, r4, #4               ; 0210EA98 04408413
	tst      r0, #4                   ; 0210EA9C 040010e3
	orrne    r4, r4, #0x10            ; 0210EAA0 10408413
	tst      r0, #8                   ; 0210EAA4 080010e3
	orrne    r4, r4, #0x20            ; 0210EAA8 20408413
	tst      r0, #0x10                ; 0210EAAC 100010e3
	ldrsb    r0, [r5, #0x3a]          ; 0210EAB0 da03d5e1
	orrne    r4, r4, #0x40            ; 0210EAB4 40408413
	cmp      r0, #0x64                ; 0210EAB8 640050e3
	orrlt    r4, r4, #2               ; 0210EABC 024084b3
	bl       StorageCount             ; 0210EAC0 a07dfeeb
	cmp      r0, #1                   ; 0210EAC4 010050e3
	orrle    r4, r4, #1               ; 0210EAC8 014084d3
	mov      r0, r4                   ; 0210EACC 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0210EAD0 3880bde8


Sub_0210EAD4::
; Leaf function (calls nothing)
; arm at 0x0210EAD4, 0x20 bytes
; called from 1 known site(s)
	.arm
	mov      r2, #0                   ; 0210EAD4 0020a0e3
	str      r2, [r0]                 ; 0210EAD8 002080e5
	str      r2, [r0, #4]             ; 0210EADC 042080e5
	strh     r2, [r0, #8]             ; 0210EAE0 b820c0e1
	strh     r2, [r0, #0xa]           ; 0210EAE4 ba20c0e1
	strh     r2, [r0, #0xc]           ; 0210EAE8 bc20c0e1
	strh     r2, [r0, #0xe]           ; 0210EAEC be20c0e1
	bx       lr                       ; 0210EAF0 1eff2fe1

