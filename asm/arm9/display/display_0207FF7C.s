; display/display_0207FF7C.s  0x0207FF7C-0x02081378  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_0207FF7C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; arm at 0x0207FF7C, 0x1C0 bytes, class: display
; calls: Sub_0207F414, Display_0207ED60, Display_0208019C, Sub_02001B04
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0207FF7C 18402de9
	sub      sp, sp, #4               ; 0207FF80 04d04de2
	bl       Sub_0207F414             ; 0207FF84 22fdffeb
	bl       Display_0207ED60         ; 0207FF88 74fbffeb
	bl       Display_0208019C         ; 0207FF8C 820000eb
	ldr      r4, [pc, #0x18c]         ; 0207FF90 8c419fe5
	ldr      r0, [r4]                 ; 0207FF94 000094e5
	tst      r0, #2                   ; 0207FF98 020010e3
	beq      .loc_0207FFF4            ; 0207FF9C 1400000a
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x180]         ; 0207FFA0 80019fe5
	ldr      r1, [r4, #0x2c]          ; 0207FFA4 2c1094e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r2, [r0]                 ; 0207FFA8 b020d0e1
	bic      r2, r2, #3               ; 0207FFAC 0320c2e3
	orr      r1, r2, r1               ; 0207FFB0 011082e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0]                 ; 0207FFB4 b010c0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r2, [r0, #2]             ; 0207FFB8 b220d0e1
	ldr      r1, [r4, #0x30]          ; 0207FFBC 301094e5
	bic      r2, r2, #3               ; 0207FFC0 0320c2e3
	orr      r1, r2, r1               ; 0207FFC4 011082e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0, #2]             ; 0207FFC8 b210c0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r2, [r0, #4]             ; 0207FFCC b420d0e1
	ldr      r1, [r4, #0x34]          ; 0207FFD0 341094e5
	bic      r2, r2, #3               ; 0207FFD4 0320c2e3
	orr      r1, r2, r1               ; 0207FFD8 011082e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0, #4]             ; 0207FFDC b410c0e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r2, [r0, #6]             ; 0207FFE0 b620d0e1
	ldr      r1, [r4, #0x38]          ; 0207FFE4 381094e5
	bic      r2, r2, #3               ; 0207FFE8 0320c2e3
	orr      r1, r2, r1               ; 0207FFEC 011082e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0, #6]             ; 0207FFF0 b610c0e1
.loc_0207FFF4:
	ldr      r0, [r4]                 ; 0207FFF4 000094e5
	tst      r0, #4                   ; 0207FFF8 040010e3
	beq      .loc_02080054            ; 0207FFFC 1400000a
	; HW: Engine B display regs
	ldr      r0, [pc, #0x124]         ; 02080000 24019fe5
	ldr      r1, [r4, #0x3c]          ; 02080004 3c1094e5
	; HW: Engine B display regs
	ldrh     r2, [r0]                 ; 02080008 b020d0e1
	bic      r2, r2, #3               ; 0208000C 0320c2e3
	orr      r1, r2, r1               ; 02080010 011082e1
	; HW: Engine B display regs
	strh     r1, [r0]                 ; 02080014 b010c0e1
	; HW: Engine B display regs
	ldrh     r2, [r0, #2]             ; 02080018 b220d0e1
	ldr      r1, [r4, #0x40]          ; 0208001C 401094e5
	bic      r2, r2, #3               ; 02080020 0320c2e3
	orr      r1, r2, r1               ; 02080024 011082e1
	; HW: Engine B display regs
	strh     r1, [r0, #2]             ; 02080028 b210c0e1
	; HW: Engine B display regs
	ldrh     r2, [r0, #4]             ; 0208002C b420d0e1
	ldr      r1, [r4, #0x44]          ; 02080030 441094e5
	bic      r2, r2, #3               ; 02080034 0320c2e3
	orr      r1, r2, r1               ; 02080038 011082e1
	; HW: Engine B display regs
	strh     r1, [r0, #4]             ; 0208003C b410c0e1
	; HW: Engine B display regs
	ldrh     r2, [r0, #6]             ; 02080040 b620d0e1
	ldr      r1, [r4, #0x48]          ; 02080044 481094e5
	bic      r2, r2, #3               ; 02080048 0320c2e3
	orr      r1, r2, r1               ; 0208004C 011082e1
	; HW: Engine B display regs
	strh     r1, [r0, #6]             ; 02080050 b610c0e1
.loc_02080054:
	ldr      r0, [r4]                 ; 02080054 000094e5
	tst      r0, #8                   ; 02080058 080010e3
	beq      .loc_02080078            ; 0208005C 0500000a
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r2, #0x4000000           ; 02080060 0123a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [r2]                 ; 02080064 001092e5
	ldr      r0, [r4, #4]             ; 02080068 040094e5
	bic      r1, r1, #0x1f00          ; 0208006C 1f1cc1e3
	orr      r0, r1, r0, lsl #8       ; 02080070 000481e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [r2]                 ; 02080074 000082e5
.loc_02080078:
	ldr      r0, [r4]                 ; 02080078 000094e5
	tst      r0, #0x10                ; 0208007C 100010e3
	beq      .loc_0208009C            ; 02080080 0500000a
	; HW: Engine B display regs
	ldr      r2, [pc, #0xa4]          ; 02080084 a4209fe5
	ldr      r0, [r4, #8]             ; 02080088 080094e5
	; HW: Engine B display regs
	ldr      r1, [r2]                 ; 0208008C 001092e5
	bic      r1, r1, #0x1f00          ; 02080090 1f1cc1e3
	orr      r0, r1, r0, lsl #8       ; 02080094 000481e1
	; HW: Engine B display regs
	str      r0, [r2]                 ; 02080098 000082e5
.loc_0208009C:
	ldr      r0, [r4]                 ; 0208009C 000094e5
	tst      r0, #0x20                ; 020800A0 200010e3
	beq      .loc_020800C4            ; 020800A4 0600000a
	ldr      r1, [r4, #0x18]          ; 020800A8 181094e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x80]          ; 020800AC 80009fe5
	str      r1, [sp]                 ; 020800B0 00108de5
	ldr      r1, [r4, #0xc]           ; 020800B4 0c1094e5
	ldr      r2, [r4, #0x10]          ; 020800B8 102094e5
	ldr      r3, [r4, #0x14]          ; 020800BC 143094e5
	bl       Sub_02001B04             ; 020800C0 8f06feeb
.loc_020800C4:
	ldr      r0, [r4]                 ; 020800C4 000094e5
	tst      r0, #0x40                ; 020800C8 400010e3
	beq      .loc_020800EC            ; 020800CC 0600000a
	ldr      r1, [r4, #0x28]          ; 020800D0 281094e5
	; HW: Engine B display regs
	ldr      r0, [pc, #0x5c]          ; 020800D4 5c009fe5
	str      r1, [sp]                 ; 020800D8 00108de5
	ldr      r1, [r4, #0x1c]          ; 020800DC 1c1094e5
	ldr      r2, [r4, #0x20]          ; 020800E0 202094e5
	ldr      r3, [r4, #0x24]          ; 020800E4 243094e5
	bl       Sub_02001B04             ; 020800E8 8506feeb
.loc_020800EC:
	ldr      r0, [r4]                 ; 020800EC 000094e5
	tst      r0, #0x80                ; 020800F0 800010e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrne    r0, [pc, #0x38]          ; 020800F4 38009f15
	movne    r1, #0                   ; 020800F8 0010a013
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strhne   r1, [r0]                 ; 020800FC b010c011
	ldr      r0, [r4]                 ; 02080100 000094e5
	tst      r0, #0x100               ; 02080104 010c10e3
	; HW: Engine B display regs
	ldrne    r0, [pc, #0x28]          ; 02080108 28009f15
	movne    r1, #0                   ; 0208010C 0010a013
	; HW: Engine B display regs
	strhne   r1, [r0]                 ; 02080110 b010c011
	mov      r0, #0                   ; 02080114 0000a0e3
	str      r0, [r4]                 ; 02080118 000084e5
	add      sp, sp, #4               ; 0208011C 04d08de2
	pop      {r3, r4, pc}             ; 02080120 1880bde8
	.word    0x0221F220          ; 02080124
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000008          ; 02080128
	; HW: Engine B display regs
	.word    0x04001008          ; 0208012C
	; HW: Engine B display regs
	.word    0x04001000          ; 02080130
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000050          ; 02080134
	; HW: Engine B display regs
	.word    0x04001050          ; 02080138


Display_0208013C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0208013C, 0x60 bytes, class: display
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0208013C 70402de9
	mov      r4, #0                   ; 02080140 0040a0e3
	ldr      ip, [pc, #0x4c]          ; 02080144 4cc09fe5
	mov      r2, r4                   ; 02080148 0420a0e1
	mov      lr, r4                   ; 0208014C 04e0a0e1
	mov      r0, #0x1c                ; 02080150 1c00a0e3
	mov      r1, #0x8c                ; 02080154 8c10a0e3
.loc_02080158:
	mla      r6, r4, r1, ip           ; 02080158 94c126e0
	mov      r5, lr                   ; 0208015C 0e50a0e1
.loc_02080160:
	mul      r3, r5, r0               ; 02080160 950003e0
	str      r2, [r6, r3]             ; 02080164 032086e7
	add      r3, r6, r3               ; 02080168 033086e0
	str      r2, [r3, #4]             ; 0208016C 042083e5
	str      r2, [r3, #8]             ; 02080170 082083e5
	str      r2, [r3, #0xc]           ; 02080174 0c2083e5
	add      r5, r5, #1               ; 02080178 015085e2
	str      r2, [r3, #0x10]          ; 0208017C 102083e5
	cmp      r5, #5                   ; 02080180 050055e3
	blt      .loc_02080160            ; 02080184 f5ffffba
	add      r4, r4, #1               ; 02080188 014084e2
	cmp      r4, #2                   ; 0208018C 020054e3
	blt      .loc_02080158            ; 02080190 f0ffffba
	pop      {r4, r5, r6, pc}         ; 02080194 7080bde8
	.word    0x0221F26C          ; 02080198


Display_0208019C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; Uses multiply instructions
; Contains a loop
; arm at 0x0208019C, 0x794 bytes, class: display
; calls: Thunk_0207CAD8, Sub_02000E6C, Sub_02001A64
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0208019C f0472de9
	sub      sp, sp, #0x18            ; 020801A0 18d04de2
	mov      r0, #0                   ; 020801A4 0000a0e3
	mov      r1, r0                   ; 020801A8 0010a0e1
	mov      sb, #1                   ; 020801AC 0190a0e3
	ldr      r6, [pc, #0x714]         ; 020801B0 14679fe5
	; ptr 0x0211C9C8
	ldr      r8, [pc, #0x714]         ; 020801B4 14879fe5
	; ptr 0x0211C428
	ldr      r7, [pc, #0x714]         ; 020801B8 14779fe5
	mov      r4, #0x168               ; 020801BC 5a4fa0e3
	ldr      r5, [pc, #0x710]         ; 020801C0 10579fe5
	ldr      sl, [pc, #0x710]         ; 020801C4 10a79fe5
	bl       Thunk_0207CAD8           ; 020801C8 42f2ffeb
	cmp      r0, #2                   ; 020801CC 020050e3
	bhi      .loc_020801F8            ; 020801D0 0800008a
	ldr      r0, [pc, #0x704]         ; 020801D4 04079fe5
	ldr      r3, [sl]                 ; 020801D8 00309ae5
	ldr      r2, [sl, #4]             ; 020801DC 04209ae5
	lsl      r1, r0, #0x10            ; 020801E0 0018a0e1
	and      r3, r3, r0               ; 020801E4 003003e0
	and      r1, r1, r2, lsl #16      ; 020801E8 021801e0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x6f0]         ; 020801EC f0069fe5
	orr      r1, r3, r1               ; 020801F0 011083e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r1, [r0]                 ; 020801F4 001080e5
.loc_020801F8:
	mov      r1, sb                   ; 020801F8 0910a0e1
	mov      r0, #0                   ; 020801FC 0000a0e3
	ldr      sl, [pc, #0x6e0]         ; 02080200 e0a69fe5
	bl       Thunk_0207CAD8           ; 02080204 33f2ffeb
	cmp      r0, #2                   ; 02080208 020050e3
	bhi      .loc_02080230            ; 0208020C 0700008a
	ldr      r1, [sl, #4]             ; 02080210 04109ae5
	ldr      r2, [sl]                 ; 02080214 00209ae5
	rsb      r0, sb, #0x200           ; 02080218 020c69e2
	and      r2, r2, r0               ; 0208021C 002002e0
	and      r1, r6, r1, lsl #16      ; 02080220 011806e0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x6c0]         ; 02080224 c0069fe5
	orr      r1, r2, r1               ; 02080228 011082e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r1, [r0]                 ; 0208022C 001080e5
.loc_02080230:
	mov      r0, #0                   ; 02080230 0000a0e3
	mov      r1, #2                   ; 02080234 0210a0e3
	ldr      r6, [pc, #0x6b0]         ; 02080238 b0669fe5
	bl       Thunk_0207CAD8           ; 0208023C 25f2ffeb
	cmp      r0, #2                   ; 02080240 020050e3
	bhi      .loc_02080270            ; 02080244 0900008a
	ldr      r0, [pc, #0x690]         ; 02080248 90069fe5
	ldr      r3, [r6]                 ; 0208024C 003096e5
	ldr      r2, [r6, #4]             ; 02080250 042096e5
	lsl      r1, r0, #0x10            ; 02080254 0018a0e1
	and      r3, r3, r0               ; 02080258 003003e0
	and      r1, r1, r2, lsl #16      ; 0208025C 021801e0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x68c]         ; 02080260 8c069fe5
	orr      r1, r3, r1               ; 02080264 011083e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r1, [r0]                 ; 02080268 001080e5
	b        .loc_020803B4            ; 0208026C 500000ea
.loc_02080270:
	sub      r0, r0, #3               ; 02080270 030040e2
	cmp      r0, #1                   ; 02080274 010050e3
	bhi      .loc_020803B4            ; 02080278 4d00008a
	ldr      r1, [r6, #8]             ; 0208027C 081096e5
	cmp      r1, #0                   ; 02080280 000051e3
	bge      .loc_02080290            ; 02080284 010000aa
.loc_02080288:
	adds     r1, r1, #0x168           ; 02080288 5a1f91e2
	bmi      .loc_02080288            ; 0208028C fdffff4a
.loc_02080290:
	mov      r2, r1                   ; 02080290 0120a0e1
	smull    r0, r1, r5, r1           ; 02080294 9501c1e0
	add      r1, r2, r1               ; 02080298 011082e0
	lsr      r0, r2, #0x1f            ; 0208029C a20fa0e1
	add      r1, r0, r1, asr #8       ; 020802A0 411480e0
	smull    r0, r1, r4, r1           ; 020802A4 9401c1e0
	subs     r1, r2, r0               ; 020802A8 001052e0
	mov      r3, r1                   ; 020802AC 0130a0e1
	bpl      .loc_020802BC            ; 020802B0 0100005a
.loc_020802B4:
	adds     r3, r3, #0x168           ; 020802B4 5a3f93e2
	bmi      .loc_020802B4            ; 020802B8 fdffff4a
.loc_020802BC:
	smull    r0, r2, r5, r3           ; 020802BC 9503c2e0
	add      r2, r3, r2               ; 020802C0 022083e0
	lsr      r0, r3, #0x1f            ; 020802C4 a30fa0e1
	add      r2, r0, r2, asr #8       ; 020802C8 422480e0
	smull    r0, r2, r4, r2           ; 020802CC 9402c2e0
	sub      r2, r3, r0               ; 020802D0 002043e0
	ldr      r0, [r8, r2, lsl #2]     ; 020802D4 020198e7
	cmp      r1, #0                   ; 020802D8 000051e3
	mov      r3, r1                   ; 020802DC 0130a0e1
	str      r0, [sp, #8]             ; 020802E0 08008de5
	bge      .loc_020802F0            ; 020802E4 010000aa
.loc_020802E8:
	adds     r3, r3, #0x168           ; 020802E8 5a3f93e2
	bmi      .loc_020802E8            ; 020802EC fdffff4a
.loc_020802F0:
	smull    r0, r2, r5, r3           ; 020802F0 9503c2e0
	add      r2, r3, r2               ; 020802F4 022083e0
	lsr      r0, r3, #0x1f            ; 020802F8 a30fa0e1
	add      r2, r0, r2, asr #8       ; 020802FC 422480e0
	smull    r0, r2, r4, r2           ; 02080300 9402c2e0
	sub      r2, r3, r0               ; 02080304 002043e0
	ldr      r2, [r7, r2, lsl #2]     ; 02080308 022197e7
	cmp      r1, #0                   ; 0208030C 000051e3
	rsb      r2, r2, #0               ; 02080310 002062e2
	mov      r0, r1                   ; 02080314 0100a0e1
	str      r2, [sp, #0xc]           ; 02080318 0c208de5
	bge      .loc_02080328            ; 0208031C 010000aa
.loc_02080320:
	adds     r0, r0, #0x168           ; 02080320 5a0f90e2
	bmi      .loc_02080320            ; 02080324 fdffff4a
.loc_02080328:
	smull    r2, r3, r5, r0           ; 02080328 9520c3e0
	add      r3, r0, r3               ; 0208032C 033080e0
	lsr      r2, r0, #0x1f            ; 02080330 a02fa0e1
	add      r3, r2, r3, asr #8       ; 02080334 433482e0
	smull    r2, r3, r4, r3           ; 02080338 9423c3e0
	sub      r3, r0, r2               ; 0208033C 023040e0
	ldr      r0, [r7, r3, lsl #2]     ; 02080340 030197e7
	cmp      r1, #0                   ; 02080344 000051e3
	str      r0, [sp, #0x10]          ; 02080348 10008de5
	bge      .loc_02080358            ; 0208034C 010000aa
.loc_02080350:
	adds     r1, r1, #0x168           ; 02080350 5a1f91e2
	bmi      .loc_02080350            ; 02080354 fdffff4a
.loc_02080358:
	smull    r0, r2, r5, r1           ; 02080358 9501c2e0
	add      r2, r1, r2               ; 0208035C 022081e0
	lsr      r0, r1, #0x1f            ; 02080360 a10fa0e1
	add      r2, r0, r2, asr #8       ; 02080364 422480e0
	smull    r0, r2, r4, r2           ; 02080368 9402c2e0
	sub      r2, r1, r0               ; 0208036C 002041e0
	add      sb, sp, #8               ; 02080370 08908de2
	ldr      sl, [r8, r2, lsl #2]     ; 02080374 02a198e7
	ldr      r2, [r6, #0x14]          ; 02080378 142096e5
	ldr      r3, [r6, #0x18]          ; 0208037C 183096e5
	mov      r0, sb                   ; 02080380 0900a0e1
	mov      r1, sb                   ; 02080384 0910a0e1
	str      sl, [sp, #0x14]          ; 02080388 14a08de5
	bl       Sub_02000E6C             ; 0208038C b602feeb
	ldr      r0, [r6]                 ; 02080390 000096e5
	mov      r1, sb                   ; 02080394 0910a0e1
	str      r0, [sp]                 ; 02080398 00008de5
	ldr      r2, [r6, #4]             ; 0208039C 042096e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x550]         ; 020803A0 50059fe5
	str      r2, [sp, #4]             ; 020803A4 04208de5
	ldr      r2, [r6, #0xc]           ; 020803A8 0c2096e5
	ldr      r3, [r6, #0x10]          ; 020803AC 103096e5
	bl       Sub_02001A64             ; 020803B0 ab05feeb
.loc_020803B4:
	mov      sl, #3                   ; 020803B4 03a0a0e3
	mov      r1, sl                   ; 020803B8 0a10a0e1
	mov      r0, #0                   ; 020803BC 0000a0e3
	ldr      sb, [pc, #0x504]         ; 020803C0 04959fe5
	ldr      r6, [pc, #0x530]         ; 020803C4 30659fe5
	bl       Thunk_0207CAD8           ; 020803C8 c2f1ffeb
	cmp      r0, #2                   ; 020803CC 020050e3
	bhi      .loc_020803F8            ; 020803D0 0800008a
	ldr      r1, [r6, #4]             ; 020803D4 041096e5
	ldr      r2, [r6]                 ; 020803D8 002096e5
	add      r0, sl, #0x1fc           ; 020803DC 7f0f8ae2
	and      r2, r2, r0               ; 020803E0 002002e0
	and      r1, sb, r1, lsl #16      ; 020803E4 011809e0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x510]         ; 020803E8 10059fe5
	orr      r1, r2, r1               ; 020803EC 011082e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r1, [r0]                 ; 020803F0 001080e5
	b        .loc_0208053C            ; 020803F4 500000ea
.loc_020803F8:
	sub      r0, r0, #3               ; 020803F8 030040e2
	cmp      r0, #1                   ; 020803FC 010050e3
	bhi      .loc_0208053C            ; 02080400 4d00008a
	ldr      r1, [r6, #8]             ; 02080404 081096e5
	cmp      r1, #0                   ; 02080408 000051e3
	bge      .loc_02080418            ; 0208040C 010000aa
.loc_02080410:
	adds     r1, r1, #0x168           ; 02080410 5a1f91e2
	bmi      .loc_02080410            ; 02080414 fdffff4a
.loc_02080418:
	mov      r2, r1                   ; 02080418 0120a0e1
	smull    r0, r1, r5, r1           ; 0208041C 9501c1e0
	add      r1, r2, r1               ; 02080420 011082e0
	lsr      r0, r2, #0x1f            ; 02080424 a20fa0e1
	add      r1, r0, r1, asr #8       ; 02080428 411480e0
	smull    r0, r1, r4, r1           ; 0208042C 9401c1e0
	subs     r1, r2, r0               ; 02080430 001052e0
	mov      r3, r1                   ; 02080434 0130a0e1
	bpl      .loc_02080444            ; 02080438 0100005a
.loc_0208043C:
	adds     r3, r3, #0x168           ; 0208043C 5a3f93e2
	bmi      .loc_0208043C            ; 02080440 fdffff4a
.loc_02080444:
	smull    r0, r2, r5, r3           ; 02080444 9503c2e0
	add      r2, r3, r2               ; 02080448 022083e0
	lsr      r0, r3, #0x1f            ; 0208044C a30fa0e1
	add      r2, r0, r2, asr #8       ; 02080450 422480e0
	smull    r0, r2, r4, r2           ; 02080454 9402c2e0
	sub      r2, r3, r0               ; 02080458 002043e0
	ldr      r0, [r8, r2, lsl #2]     ; 0208045C 020198e7
	cmp      r1, #0                   ; 02080460 000051e3
	mov      r3, r1                   ; 02080464 0130a0e1
	str      r0, [sp, #8]             ; 02080468 08008de5
	bge      .loc_02080478            ; 0208046C 010000aa
.loc_02080470:
	adds     r3, r3, #0x168           ; 02080470 5a3f93e2
	bmi      .loc_02080470            ; 02080474 fdffff4a
.loc_02080478:
	smull    r0, r2, r5, r3           ; 02080478 9503c2e0
	add      r2, r3, r2               ; 0208047C 022083e0
	lsr      r0, r3, #0x1f            ; 02080480 a30fa0e1
	add      r2, r0, r2, asr #8       ; 02080484 422480e0
	smull    r0, r2, r4, r2           ; 02080488 9402c2e0
	sub      r2, r3, r0               ; 0208048C 002043e0
	ldr      r2, [r7, r2, lsl #2]     ; 02080490 022197e7
	cmp      r1, #0                   ; 02080494 000051e3
	rsb      r2, r2, #0               ; 02080498 002062e2
	mov      r0, r1                   ; 0208049C 0100a0e1
	str      r2, [sp, #0xc]           ; 020804A0 0c208de5
	bge      .loc_020804B0            ; 020804A4 010000aa
.loc_020804A8:
	adds     r0, r0, #0x168           ; 020804A8 5a0f90e2
	bmi      .loc_020804A8            ; 020804AC fdffff4a
.loc_020804B0:
	smull    r2, r3, r5, r0           ; 020804B0 9520c3e0
	add      r3, r0, r3               ; 020804B4 033080e0
	lsr      r2, r0, #0x1f            ; 020804B8 a02fa0e1
	add      r3, r2, r3, asr #8       ; 020804BC 433482e0
	smull    r2, r3, r4, r3           ; 020804C0 9423c3e0
	sub      r3, r0, r2               ; 020804C4 023040e0
	ldr      r0, [r7, r3, lsl #2]     ; 020804C8 030197e7
	cmp      r1, #0                   ; 020804CC 000051e3
	str      r0, [sp, #0x10]          ; 020804D0 10008de5
	bge      .loc_020804E0            ; 020804D4 010000aa
.loc_020804D8:
	adds     r1, r1, #0x168           ; 020804D8 5a1f91e2
	bmi      .loc_020804D8            ; 020804DC fdffff4a
.loc_020804E0:
	smull    r0, r2, r5, r1           ; 020804E0 9501c2e0
	add      r2, r1, r2               ; 020804E4 022081e0
	lsr      r0, r1, #0x1f            ; 020804E8 a10fa0e1
	add      r2, r0, r2, asr #8       ; 020804EC 422480e0
	smull    r0, r2, r4, r2           ; 020804F0 9402c2e0
	sub      r2, r1, r0               ; 020804F4 002041e0
	add      sb, sp, #8               ; 020804F8 08908de2
	ldr      sl, [r8, r2, lsl #2]     ; 020804FC 02a198e7
	ldr      r2, [r6, #0x14]          ; 02080500 142096e5
	ldr      r3, [r6, #0x18]          ; 02080504 183096e5
	mov      r0, sb                   ; 02080508 0900a0e1
	mov      r1, sb                   ; 0208050C 0910a0e1
	str      sl, [sp, #0x14]          ; 02080510 14a08de5
	bl       Sub_02000E6C             ; 02080514 5402feeb
	ldr      r0, [r6]                 ; 02080518 000096e5
	mov      r1, sb                   ; 0208051C 0910a0e1
	str      r0, [sp]                 ; 02080520 00008de5
	ldr      r2, [r6, #4]             ; 02080524 042096e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x3d4]         ; 02080528 d4039fe5
	str      r2, [sp, #4]             ; 0208052C 04208de5
	ldr      r2, [r6, #0xc]           ; 02080530 0c2096e5
	ldr      r3, [r6, #0x10]          ; 02080534 103096e5
	bl       Sub_02001A64             ; 02080538 4905feeb
.loc_0208053C:
	mov      r6, #1                   ; 0208053C 0160a0e3
	mov      r0, r6                   ; 02080540 0600a0e1
	mov      r1, #0                   ; 02080544 0010a0e3
	ldr      sl, [pc, #0x37c]         ; 02080548 7ca39fe5
	ldr      sb, [pc, #0x3b4]         ; 0208054C b4939fe5
	bl       Thunk_0207CAD8           ; 02080550 60f1ffeb
	cmp      r0, #2                   ; 02080554 020050e3
	bhi      .loc_0208057C            ; 02080558 0700008a
	ldr      r1, [sb, #4]             ; 0208055C 041099e5
	ldr      r2, [sb]                 ; 02080560 002099e5
	rsb      r0, r6, #0x200           ; 02080564 020c66e2
	and      r2, r2, r0               ; 02080568 002002e0
	and      r1, sl, r1, lsl #16      ; 0208056C 01180ae0
	; HW: Engine B display regs
	ldr      r0, [pc, #0x394]         ; 02080570 94039fe5
	orr      r1, r2, r1               ; 02080574 011082e1
	; HW: Engine B display regs
	str      r1, [r0]                 ; 02080578 001080e5
.loc_0208057C:
	mov      r0, r6                   ; 0208057C 0600a0e1
	mov      r1, r6                   ; 02080580 0610a0e1
	ldr      sb, [pc, #0x384]         ; 02080584 84939fe5
	bl       Thunk_0207CAD8           ; 02080588 52f1ffeb
	cmp      r0, #2                   ; 0208058C 020050e3
	bhi      .loc_020805B4            ; 02080590 0700008a
	ldr      r1, [sb, #4]             ; 02080594 041099e5
	ldr      r2, [sb]                 ; 02080598 002099e5
	rsb      r0, r6, #0x200           ; 0208059C 020c66e2
	and      r2, r2, r0               ; 020805A0 002002e0
	and      r1, sl, r1, lsl #16      ; 020805A4 01180ae0
	; HW: Engine B display regs
	ldr      r0, [pc, #0x364]         ; 020805A8 64039fe5
	orr      r1, r2, r1               ; 020805AC 011082e1
	; HW: Engine B display regs
	str      r1, [r0]                 ; 020805B0 001080e5
.loc_020805B4:
	mov      r0, r6                   ; 020805B4 0600a0e1
	mov      r1, #2                   ; 020805B8 0210a0e3
	ldr      sb, [pc, #0x354]         ; 020805BC 54939fe5
	bl       Thunk_0207CAD8           ; 020805C0 44f1ffeb
	cmp      r0, #2                   ; 020805C4 020050e3
	bhi      .loc_020805F0            ; 020805C8 0800008a
	ldr      r1, [sb, #4]             ; 020805CC 041099e5
	ldr      r2, [sb]                 ; 020805D0 002099e5
	rsb      r0, r6, #0x200           ; 020805D4 020c66e2
	and      r2, r2, r0               ; 020805D8 002002e0
	and      r1, sl, r1, lsl #16      ; 020805DC 01180ae0
	; HW: Engine B display regs
	ldr      r0, [pc, #0x334]         ; 020805E0 34039fe5
	orr      r1, r2, r1               ; 020805E4 011082e1
	; HW: Engine B display regs
	str      r1, [r0]                 ; 020805E8 001080e5
	b        .loc_02080734            ; 020805EC 500000ea
.loc_020805F0:
	sub      r0, r0, #3               ; 020805F0 030040e2
	cmp      r0, #1                   ; 020805F4 010050e3
	bhi      .loc_02080734            ; 020805F8 4d00008a
	ldr      r1, [sb, #8]             ; 020805FC 081099e5
	cmp      r1, #0                   ; 02080600 000051e3
	bge      .loc_02080610            ; 02080604 010000aa
.loc_02080608:
	adds     r1, r1, #0x168           ; 02080608 5a1f91e2
	bmi      .loc_02080608            ; 0208060C fdffff4a
.loc_02080610:
	mov      r2, r1                   ; 02080610 0120a0e1
	smull    r0, r1, r5, r1           ; 02080614 9501c1e0
	add      r1, r2, r1               ; 02080618 011082e0
	lsr      r0, r2, #0x1f            ; 0208061C a20fa0e1
	add      r1, r0, r1, asr #8       ; 02080620 411480e0
	smull    r0, r1, r4, r1           ; 02080624 9401c1e0
	subs     r1, r2, r0               ; 02080628 001052e0
	mov      r3, r1                   ; 0208062C 0130a0e1
	bpl      .loc_0208063C            ; 02080630 0100005a
.loc_02080634:
	adds     r3, r3, #0x168           ; 02080634 5a3f93e2
	bmi      .loc_02080634            ; 02080638 fdffff4a
.loc_0208063C:
	smull    r0, r2, r5, r3           ; 0208063C 9503c2e0
	add      r2, r3, r2               ; 02080640 022083e0
	lsr      r0, r3, #0x1f            ; 02080644 a30fa0e1
	add      r2, r0, r2, asr #8       ; 02080648 422480e0
	smull    r0, r2, r4, r2           ; 0208064C 9402c2e0
	sub      r2, r3, r0               ; 02080650 002043e0
	ldr      r0, [r8, r2, lsl #2]     ; 02080654 020198e7
	cmp      r1, #0                   ; 02080658 000051e3
	mov      r3, r1                   ; 0208065C 0130a0e1
	str      r0, [sp, #8]             ; 02080660 08008de5
	bge      .loc_02080670            ; 02080664 010000aa
.loc_02080668:
	adds     r3, r3, #0x168           ; 02080668 5a3f93e2
	bmi      .loc_02080668            ; 0208066C fdffff4a
.loc_02080670:
	smull    r0, r2, r5, r3           ; 02080670 9503c2e0
	add      r2, r3, r2               ; 02080674 022083e0
	lsr      r0, r3, #0x1f            ; 02080678 a30fa0e1
	add      r2, r0, r2, asr #8       ; 0208067C 422480e0
	smull    r0, r2, r4, r2           ; 02080680 9402c2e0
	sub      r2, r3, r0               ; 02080684 002043e0
	ldr      r2, [r7, r2, lsl #2]     ; 02080688 022197e7
	cmp      r1, #0                   ; 0208068C 000051e3
	rsb      r2, r2, #0               ; 02080690 002062e2
	mov      r0, r1                   ; 02080694 0100a0e1
	str      r2, [sp, #0xc]           ; 02080698 0c208de5
	bge      .loc_020806A8            ; 0208069C 010000aa
.loc_020806A0:
	adds     r0, r0, #0x168           ; 020806A0 5a0f90e2
	bmi      .loc_020806A0            ; 020806A4 fdffff4a
.loc_020806A8:
	smull    r2, r3, r5, r0           ; 020806A8 9520c3e0
	add      r3, r0, r3               ; 020806AC 033080e0
	lsr      r2, r0, #0x1f            ; 020806B0 a02fa0e1
	add      r3, r2, r3, asr #8       ; 020806B4 433482e0
	smull    r2, r3, r4, r3           ; 020806B8 9423c3e0
	sub      r3, r0, r2               ; 020806BC 023040e0
	ldr      r0, [r7, r3, lsl #2]     ; 020806C0 030197e7
	cmp      r1, #0                   ; 020806C4 000051e3
	str      r0, [sp, #0x10]          ; 020806C8 10008de5
	bge      .loc_020806D8            ; 020806CC 010000aa
.loc_020806D0:
	adds     r1, r1, #0x168           ; 020806D0 5a1f91e2
	bmi      .loc_020806D0            ; 020806D4 fdffff4a
.loc_020806D8:
	smull    r0, r2, r5, r1           ; 020806D8 9501c2e0
	add      r2, r1, r2               ; 020806DC 022081e0
	lsr      r0, r1, #0x1f            ; 020806E0 a10fa0e1
	add      r2, r0, r2, asr #8       ; 020806E4 422480e0
	smull    r0, r2, r4, r2           ; 020806E8 9402c2e0
	sub      r2, r1, r0               ; 020806EC 002041e0
	add      r6, sp, #8               ; 020806F0 08608de2
	ldr      sl, [r8, r2, lsl #2]     ; 020806F4 02a198e7
	ldr      r2, [sb, #0x14]          ; 020806F8 142099e5
	ldr      r3, [sb, #0x18]          ; 020806FC 183099e5
	mov      r0, r6                   ; 02080700 0600a0e1
	mov      r1, r6                   ; 02080704 0610a0e1
	str      sl, [sp, #0x14]          ; 02080708 14a08de5
	bl       Sub_02000E6C             ; 0208070C d601feeb
	ldr      r0, [sb]                 ; 02080710 000099e5
	mov      r1, r6                   ; 02080714 0610a0e1
	str      r0, [sp]                 ; 02080718 00008de5
	ldr      r2, [sb, #4]             ; 0208071C 042099e5
	; HW: Engine B display regs
	ldr      r0, [pc, #0x1f8]         ; 02080720 f8019fe5
	str      r2, [sp, #4]             ; 02080724 04208de5
	ldr      r2, [sb, #0xc]           ; 02080728 0c2099e5
	ldr      r3, [sb, #0x10]          ; 0208072C 103099e5
	bl       Sub_02001A64             ; 02080730 cb04feeb
.loc_02080734:
	mov      sl, #3                   ; 02080734 03a0a0e3
	mov      r1, sl                   ; 02080738 0a10a0e1
	mov      r0, #1                   ; 0208073C 0100a0e3
	ldr      sb, [pc, #0x184]         ; 02080740 84919fe5
	ldr      r6, [pc, #0x1d8]         ; 02080744 d8619fe5
	bl       Thunk_0207CAD8           ; 02080748 e2f0ffeb
	cmp      r0, #2                   ; 0208074C 020050e3
	bhi      .loc_0208077C            ; 02080750 0900008a
	ldr      r1, [r6, #4]             ; 02080754 041096e5
	ldr      r2, [r6]                 ; 02080758 002096e5
	add      r0, sl, #0x1fc           ; 0208075C 7f0f8ae2
	and      r2, r2, r0               ; 02080760 002002e0
	and      r1, sb, r1, lsl #16      ; 02080764 011809e0
	; HW: Engine B display regs
	ldr      r0, [pc, #0x1b8]         ; 02080768 b8019fe5
	orr      r1, r2, r1               ; 0208076C 011082e1
	; HW: Engine B display regs
	str      r1, [r0]                 ; 02080770 001080e5
	add      sp, sp, #0x18            ; 02080774 18d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02080778 f087bde8
.loc_0208077C:
	sub      r0, r0, #3               ; 0208077C 030040e2
	cmp      r0, #1                   ; 02080780 010050e3
	addhi    sp, sp, #0x18            ; 02080784 18d08d82
	pophi    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02080788 f087bd88
	ldr      r0, [r6, #8]             ; 0208078C 080096e5
	cmp      r0, #0                   ; 02080790 000050e3
	bge      .loc_020807A0            ; 02080794 010000aa
.loc_02080798:
	adds     r0, r0, #0x168           ; 02080798 5a0f90e2
	bmi      .loc_02080798            ; 0208079C fdffff4a
.loc_020807A0:
	mov      r2, r0                   ; 020807A0 0020a0e1
	smull    r1, r0, r5, r0           ; 020807A4 9510c0e0
	add      r0, r2, r0               ; 020807A8 000082e0
	lsr      r1, r2, #0x1f            ; 020807AC a21fa0e1
	add      r0, r1, r0, asr #8       ; 020807B0 400481e0
	smull    r0, r1, r4, r0           ; 020807B4 9400c1e0
	subs     r0, r2, r0               ; 020807B8 000052e0
	mov      r3, r0                   ; 020807BC 0030a0e1
	bpl      .loc_020807CC            ; 020807C0 0100005a
.loc_020807C4:
	adds     r3, r3, #0x168           ; 020807C4 5a3f93e2
	bmi      .loc_020807C4            ; 020807C8 fdffff4a
.loc_020807CC:
	smull    r1, r2, r5, r3           ; 020807CC 9513c2e0
	add      r2, r3, r2               ; 020807D0 022083e0
	lsr      r1, r3, #0x1f            ; 020807D4 a31fa0e1
	add      r2, r1, r2, asr #8       ; 020807D8 422481e0
	smull    r1, r2, r4, r2           ; 020807DC 9412c2e0
	sub      r2, r3, r1               ; 020807E0 012043e0
	ldr      r1, [r8, r2, lsl #2]     ; 020807E4 021198e7
	mov      r3, r0                   ; 020807E8 0030a0e1
	str      r1, [sp, #8]             ; 020807EC 08108de5
	cmp      r0, #0                   ; 020807F0 000050e3
	bge      .loc_02080800            ; 020807F4 010000aa
.loc_020807F8:
	adds     r3, r3, #0x168           ; 020807F8 5a3f93e2
	bmi      .loc_020807F8            ; 020807FC fdffff4a
.loc_02080800:
	smull    r1, r2, r5, r3           ; 02080800 9513c2e0
	add      r2, r3, r2               ; 02080804 022083e0
	lsr      r1, r3, #0x1f            ; 02080808 a31fa0e1
	add      r2, r1, r2, asr #8       ; 0208080C 422481e0
	smull    r1, r2, r4, r2           ; 02080810 9412c2e0
	sub      r2, r3, r1               ; 02080814 012043e0
	ldr      r1, [r7, r2, lsl #2]     ; 02080818 021197e7
	mov      r3, r0                   ; 0208081C 0030a0e1
	rsb      r1, r1, #0               ; 02080820 001061e2
	str      r1, [sp, #0xc]           ; 02080824 0c108de5
	cmp      r0, #0                   ; 02080828 000050e3
	bge      .loc_02080838            ; 0208082C 010000aa
.loc_02080830:
	adds     r3, r3, #0x168           ; 02080830 5a3f93e2
	bmi      .loc_02080830            ; 02080834 fdffff4a
.loc_02080838:
	smull    r1, r2, r5, r3           ; 02080838 9513c2e0
	add      r2, r3, r2               ; 0208083C 022083e0
	lsr      r1, r3, #0x1f            ; 02080840 a31fa0e1
	add      r2, r1, r2, asr #8       ; 02080844 422481e0
	smull    r1, r2, r4, r2           ; 02080848 9412c2e0
	sub      r2, r3, r1               ; 0208084C 012043e0
	ldr      r1, [r7, r2, lsl #2]     ; 02080850 021197e7
	cmp      r0, #0                   ; 02080854 000050e3
	str      r1, [sp, #0x10]          ; 02080858 10108de5
	bge      .loc_02080868            ; 0208085C 010000aa
.loc_02080860:
	adds     r0, r0, #0x168           ; 02080860 5a0f90e2
	bmi      .loc_02080860            ; 02080864 fdffff4a
.loc_02080868:
	smull    r1, r2, r5, r0           ; 02080868 9510c2e0
	add      r2, r0, r2               ; 0208086C 022080e0
	lsr      r1, r0, #0x1f            ; 02080870 a01fa0e1
	add      r2, r1, r2, asr #8       ; 02080874 422481e0
	smull    r1, r2, r4, r2           ; 02080878 9412c2e0
	sub      r2, r0, r1               ; 0208087C 012040e0
	add      r5, sp, #8               ; 02080880 08508de2
	ldr      r4, [r8, r2, lsl #2]     ; 02080884 024198e7
	ldr      r2, [r6, #0x14]          ; 02080888 142096e5
	ldr      r3, [r6, #0x18]          ; 0208088C 183096e5
	mov      r0, r5                   ; 02080890 0500a0e1
	mov      r1, r5                   ; 02080894 0510a0e1
	str      r4, [sp, #0x14]          ; 02080898 14408de5
	bl       Sub_02000E6C             ; 0208089C 7201feeb
	ldr      r1, [r6]                 ; 020808A0 001096e5
	; HW: Engine B display regs
	ldr      r0, [pc, #0x80]          ; 020808A4 80009fe5
	str      r1, [sp]                 ; 020808A8 00108de5
	ldr      r2, [r6, #4]             ; 020808AC 042096e5
	mov      r1, r5                   ; 020808B0 0510a0e1
	str      r2, [sp, #4]             ; 020808B4 04208de5
	ldr      r2, [r6, #0xc]           ; 020808B8 0c2096e5
	ldr      r3, [r6, #0x10]          ; 020808BC 103096e5
	bl       Sub_02001A64             ; 020808C0 6704feeb
	add      sp, sp, #0x18            ; 020808C4 18d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020808C8 f087bde8
	.word    0x01FF0000          ; 020808CC
	.word    0x0211C9C8          ; 020808D0
	.word    0x0211C428          ; 020808D4
	.word    0xB60B60B7          ; 020808D8
	.word    0x0221F26C          ; 020808DC
	.word    0x000001FF          ; 020808E0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000010          ; 020808E4
	.word    0x0221F288          ; 020808E8
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000014          ; 020808EC
	.word    0x0221F2A4          ; 020808F0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000018          ; 020808F4
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000020          ; 020808F8
	.word    0x0221F2C0          ; 020808FC
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400001C          ; 02080900
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000030          ; 02080904
	.word    0x0221F2F8          ; 02080908
	; HW: Engine B display regs
	.word    0x04001010          ; 0208090C
	.word    0x0221F314          ; 02080910
	; HW: Engine B display regs
	.word    0x04001014          ; 02080914
	.word    0x0221F330          ; 02080918
	; HW: Engine B display regs
	.word    0x04001018          ; 0208091C
	; HW: Engine B display regs
	.word    0x04001020          ; 02080920
	.word    0x0221F34C          ; 02080924
	; HW: Engine B display regs
	.word    0x0400101C          ; 02080928
	; HW: Engine B display regs
	.word    0x04001030          ; 0208092C


Sub_02080930::
; General logic (not yet identified)
; arm at 0x02080930, 0xC0 bytes
; calls: Sub_02004604, Thunk_0202EEB8, HeapAlloc, AllocCountInc, Sub_0202EEC0, Sub_0200461C, Thunk_0202F218, Sub_0202F220
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02080930 38402de9
	bl       Sub_02004604             ; 02080934 320ffeeb
	cmp      r0, #0                   ; 02080938 000050e3
	beq      .loc_02080990            ; 0208093C 1300000a
	mov      r0, #0x14                ; 02080940 1400a0e3
	bl       Thunk_0202EEB8           ; 02080944 5bb9feeb
	mov      r4, r0                   ; 02080948 0040a0e1
	ldr      r0, [pc, #0x94]          ; 0208094C 94009fe5
	mov      r1, r4                   ; 02080950 0410a0e1
	ldr      r0, [r0]                 ; 02080954 000090e5
	mov      r2, #4                   ; 02080958 0420a0e3
	bl       HeapAlloc                ; 0208095C 5a9ffeeb
	movs     r5, r0                   ; 02080960 0050b0e1
	beq      .loc_0208096C            ; 02080964 0000000a
	bl       AllocCountInc            ; 02080968 eae5ffeb
.loc_0208096C:
	ldr      r0, [pc, #0x78]          ; 0208096C 78009fe5
	str      r5, [r0]                 ; 02080970 005080e5
	bl       Sub_02004604             ; 02080974 220ffeeb
	mov      ip, #1                   ; 02080978 01c0a0e3
	mov      r2, r5                   ; 0208097C 0520a0e1
	mov      r3, r4                   ; 02080980 0430a0e1
	mov      r1, #0                   ; 02080984 0010a0e3
	str      ip, [sp]                 ; 02080988 00c08de5
	bl       Sub_0202EEC0             ; 0208098C 4bb9feeb
.loc_02080990:
	bl       Sub_0200461C             ; 02080990 210ffeeb
	cmp      r0, #0                   ; 02080994 000050e3
	popeq    {r3, r4, r5, pc}         ; 02080998 3880bd08
	mov      r0, #0x14                ; 0208099C 1400a0e3
	bl       Thunk_0202F218           ; 020809A0 1cbafeeb
	mov      r4, r0                   ; 020809A4 0040a0e1
	ldr      r0, [pc, #0x38]          ; 020809A8 38009fe5
	mov      r1, r4                   ; 020809AC 0410a0e1
	ldr      r0, [r0]                 ; 020809B0 000090e5
	mov      r2, #4                   ; 020809B4 0420a0e3
	bl       HeapAlloc                ; 020809B8 439ffeeb
	movs     r5, r0                   ; 020809BC 0050b0e1
	beq      .loc_020809C8            ; 020809C0 0000000a
	bl       AllocCountInc            ; 020809C4 d3e5ffeb
.loc_020809C8:
	ldr      r0, [pc, #0x1c]          ; 020809C8 1c009fe5
	str      r5, [r0, #4]             ; 020809CC 045080e5
	bl       Sub_0200461C             ; 020809D0 110ffeeb
	mov      r1, r5                   ; 020809D4 0510a0e1
	mov      r2, r4                   ; 020809D8 0420a0e1
	mov      r3, #1                   ; 020809DC 0130a0e3
	bl       Sub_0202F220             ; 020809E0 0ebafeeb
	pop      {r3, r4, r5, pc}         ; 020809E4 3880bde8
	.word    0x02173614          ; 020809E8
	.word    0x0221F384          ; 020809EC


Sub_020809F0::
; Leaf function (calls nothing)
; arm at 0x020809F0, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 020809F0 18009fe5
	ldr      r1, [r0]                 ; 020809F4 001090e5
	cmp      r1, #0                   ; 020809F8 000051e3
	ldrne    r0, [r0, #4]             ; 020809FC 04009015
	cmpne    r0, #0                   ; 02080A00 00005013
	movne    r0, #1                   ; 02080A04 0100a013
	moveq    r0, #0                   ; 02080A08 0000a003
	bx       lr                       ; 02080A0C 1eff2fe1
	.word    0x0221F384          ; 02080A10


Sub_02080A14::
; General logic (not yet identified)
; arm at 0x02080A14, 0x90 bytes
; calls: Sub_0202F01C, AllocCountDec, HeapFree, Sub_0202F384
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02080A14 10402de9
	ldr      r4, [pc, #0x7c]          ; 02080A18 7c409fe5
	ldr      r0, [r4]                 ; 02080A1C 000094e5
	cmp      r0, #0                   ; 02080A20 000050e3
	beq      .loc_02080A58            ; 02080A24 0b00000a
	bl       Sub_0202F01C             ; 02080A28 7bb9feeb
	ldr      r4, [r4]                 ; 02080A2C 004094e5
	cmp      r4, #0                   ; 02080A30 000054e3
	beq      .loc_02080A3C            ; 02080A34 0000000a
	bl       AllocCountDec            ; 02080A38 bce5ffeb
.loc_02080A3C:
	ldr      r0, [pc, #0x5c]          ; 02080A3C 5c009fe5
	mov      r1, r4                   ; 02080A40 0410a0e1
	ldr      r0, [r0]                 ; 02080A44 000090e5
	bl       HeapFree                 ; 02080A48 2b9ffeeb
	ldr      r0, [pc, #0x48]          ; 02080A4C 48009fe5
	mov      r1, #0                   ; 02080A50 0010a0e3
	str      r1, [r0]                 ; 02080A54 001080e5
.loc_02080A58:
	ldr      r4, [pc, #0x3c]          ; 02080A58 3c409fe5
	ldr      r0, [r4, #4]             ; 02080A5C 040094e5
	cmp      r0, #0                   ; 02080A60 000050e3
	popeq    {r4, pc}                 ; 02080A64 1080bd08
	bl       Sub_0202F384             ; 02080A68 45bafeeb
	ldr      r4, [r4, #4]             ; 02080A6C 044094e5
	cmp      r4, #0                   ; 02080A70 000054e3
	beq      .loc_02080A7C            ; 02080A74 0000000a
	bl       AllocCountDec            ; 02080A78 ace5ffeb
.loc_02080A7C:
	ldr      r0, [pc, #0x1c]          ; 02080A7C 1c009fe5
	mov      r1, r4                   ; 02080A80 0410a0e1
	ldr      r0, [r0]                 ; 02080A84 000090e5
	bl       HeapFree                 ; 02080A88 1b9ffeeb
	ldr      r0, [pc, #8]             ; 02080A8C 08009fe5
	mov      r1, #0                   ; 02080A90 0010a0e3
	str      r1, [r0, #4]             ; 02080A94 041080e5
	pop      {r4, pc}                 ; 02080A98 1080bde8
	.word    0x0221F384          ; 02080A9C
	.word    0x02173614          ; 02080AA0


Sub_02080AA4::
; General logic (not yet identified)
; arm at 0x02080AA4, 0xA4 bytes
; calls: Sub_02004604, Sub_020809F0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02080AA4 70402de9
	mov      r6, r0                   ; 02080AA8 0060a0e1
	bl       Sub_02004604             ; 02080AAC d40efeeb
	cmp      r0, #0                   ; 02080AB0 000050e3
	popeq    {r4, r5, r6, pc}         ; 02080AB4 7080bd08
	cmp      r6, r0                   ; 02080AB8 000056e1
	pophi    {r4, r5, r6, pc}         ; 02080ABC 7080bd88
	cmp      r6, #0                   ; 02080AC0 000056e3
	popeq    {r4, r5, r6, pc}         ; 02080AC4 7080bd08
	bl       Sub_020809F0             ; 02080AC8 c8ffffeb
	cmp      r0, #1                   ; 02080ACC 010050e3
	popne    {r4, r5, r6, pc}         ; 02080AD0 7080bd18
	; ptr 0x0214C178
	ldr      r0, [pc, #0x5c]          ; 02080AD4 5c009fe5
	mov      r4, #0                   ; 02080AD8 0040a0e3
	ldr      r3, [r0]                 ; 02080ADC 003090e5
	ldr      r5, [pc, #0x54]          ; 02080AE0 54509fe5
	mov      r0, r6                   ; 02080AE4 0600a0e1
	mov      r1, r4                   ; 02080AE8 0410a0e1
	mov      r2, r4                   ; 02080AEC 0420a0e1
	blx      r3                       ; 02080AF0 33ff2fe1
	str      r0, [r5]                 ; 02080AF4 000085e5
	cmp      r0, #0                   ; 02080AF8 000050e3
	popeq    {r4, r5, r6, pc}         ; 02080AFC 7080bd08
	ldr      r1, [pc, #0x38]          ; 02080B00 38109fe5
	lsl      r2, r0, #0x10            ; 02080B04 0028a0e1
	and      r0, r0, r1               ; 02080B08 010000e0
	lsr      r0, r0, #0x10            ; 02080B0C 2008a0e1
	lsr      r3, r2, #0xd             ; 02080B10 a236a0e1
	lsl      r2, r0, #4               ; 02080B14 0022a0e1
	ldr      r0, [pc, #0x24]          ; 02080B18 24009fe5
	mov      r1, #1                   ; 02080B1C 0110a0e3
	str      r3, [r5, #4]             ; 02080B20 043085e5
	str      r2, [r5, #8]             ; 02080B24 082085e5
	str      r4, [r5, #0xc]           ; 02080B28 0c4085e5
	str      r4, [r5, #0x10]          ; 02080B2C 104085e5
	str      r1, [r0]                 ; 02080B30 001080e5
	pop      {r4, r5, r6, pc}         ; 02080B34 7080bde8
	.word    0x0214C178          ; 02080B38
	.word    0x0221F390          ; 02080B3C
	.word    0x7FFF0000          ; 02080B40
	.word    0x0221F38C          ; 02080B44


Sub_02080B48::
; Leaf function (calls nothing)
; arm at 0x02080B48, 0x5C bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02080B48 10402de9
	ldr      r0, [pc, #0x44]          ; 02080B4C 44009fe5
	ldr      r0, [r0]                 ; 02080B50 000090e5
	cmp      r0, #0                   ; 02080B54 000050e3
	moveq    r0, #0                   ; 02080B58 0000a003
	popeq    {r4, pc}                 ; 02080B5C 1080bd08
	ldr      r4, [pc, #0x34]          ; 02080B60 34409fe5
	ldr      r0, [r4]                 ; 02080B64 000094e5
	cmp      r0, #0                   ; 02080B68 000050e3
	beq      .loc_02080B84            ; 02080B6C 0400000a
	; ptr 0x0214C17C
	ldr      r1, [pc, #0x28]          ; 02080B70 28109fe5
	ldr      r1, [r1]                 ; 02080B74 001091e5
	blx      r1                       ; 02080B78 31ff2fe1
	mov      r0, #0                   ; 02080B7C 0000a0e3
	str      r0, [r4]                 ; 02080B80 000084e5
.loc_02080B84:
	ldr      r0, [pc, #0xc]           ; 02080B84 0c009fe5
	mov      r1, #0                   ; 02080B88 0010a0e3
	str      r1, [r0]                 ; 02080B8C 001080e5
	mov      r0, #1                   ; 02080B90 0100a0e3
	pop      {r4, pc}                 ; 02080B94 1080bde8
	.word    0x0221F38C          ; 02080B98
	.word    0x0221F390          ; 02080B9C
	.word    0x0214C17C          ; 02080BA0


ObjSub_02080BA4::
; General logic (not yet identified)
; arm at 0x02080BA4, 0x3C bytes
; calls: ObjSub_02080C08
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02080BA4 10402de9
	ldr      r4, [pc, #0x28]          ; 02080BA8 28409fe5
	add      r0, r0, #0x7f            ; 02080BAC 7f0080e2
	mov      r1, r4                   ; 02080BB0 0410a0e1
	bic      r0, r0, #0x7f            ; 02080BB4 7f00c0e3
	bl       ObjSub_02080C08          ; 02080BB8 120000eb
	cmp      r0, #0                   ; 02080BBC 000050e3
	ldrge    r1, [pc, #0x14]          ; 02080BC0 14109fa5
	mvnlt    r0, #0                   ; 02080BC4 0000e0b3
	ldrge    r2, [r4, #4]             ; 02080BC8 042094a5
	ldrge    r0, [r1, r0, lsl #2]     ; 02080BCC 000191a7
	addge    r0, r2, r0               ; 02080BD0 000082a0
	pop      {r4, pc}                 ; 02080BD4 1080bde8
	.word    0x0221F390          ; 02080BD8
	.word    0x0221F39C          ; 02080BDC


ObjSub_02080BE0::
; General logic (not yet identified)
; arm at 0x02080BE0, 0x28 bytes
; calls: ObjSub_02080C4C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02080BE0 08402de9
	ldr      r1, [pc, #0x18]          ; 02080BE4 18109fe5
	ldr      r2, [r1, #4]             ; 02080BE8 042091e5
	sub      r0, r0, r2               ; 02080BEC 020040e0
	bl       ObjSub_02080C4C          ; 02080BF0 150000eb
	cmp      r0, #0                   ; 02080BF4 000050e3
	movne    r0, #1                   ; 02080BF8 0100a013
	moveq    r0, #0                   ; 02080BFC 0000a003
	pop      {r3, pc}                 ; 02080C00 0880bde8
	.word    0x0221F390          ; 02080C04


ObjSub_02080C08::
; Leaf function (calls nothing)
; arm at 0x02080C08, 0x44 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r1, #0xc]           ; 02080C08 0c2091e5
	add      ip, r2, #1               ; 02080C0C 01c082e2
	cmp      ip, #0x40                ; 02080C10 40005ce3
	str      ip, [r1, #0xc]           ; 02080C14 0cc081e5
	subhs    r0, ip, #1               ; 02080C18 01004c22
	strhs    r0, [r1, #0xc]           ; 02080C1C 0c008125
	mvnhs    r0, #0                   ; 02080C20 0000e023
	bxhs     lr                       ; 02080C24 1eff2f21
	add      r3, r1, ip, lsl #2       ; 02080C28 0c3181e0
	ldr      r2, [r3, #0xc]           ; 02080C2C 0c2093e5
	ldr      r1, [r1, #8]             ; 02080C30 081091e5
	add      r2, r0, r2               ; 02080C34 022080e0
	cmp      r2, r1                   ; 02080C38 010052e1
	mvnhi    r0, #0                   ; 02080C3C 0000e083
	movls    r0, ip                   ; 02080C40 0c00a091
	strls    r2, [r3, #0x10]          ; 02080C44 10208395
	bx       lr                       ; 02080C48 1eff2fe1


ObjSub_02080C4C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02080C4C, 0x4C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      ip, [r1, #0xc]           ; 02080C4C 0cc091e5
	cmp      ip, #0                   ; 02080C50 00005ce3
	moveq    r0, #0                   ; 02080C54 0000a003
	bxeq     lr                       ; 02080C58 1eff2f01
	cmp      ip, #1                   ; 02080C5C 01005ce3
	mov      r3, #1                   ; 02080C60 0130a0e3
	blo      .loc_02080C90            ; 02080C64 0900003a
.loc_02080C68:
	add      r2, r1, r3, lsl #2       ; 02080C68 032181e0
	ldr      r2, [r2, #0xc]           ; 02080C6C 0c2092e5
	cmp      r0, r2                   ; 02080C70 020050e1
	subeq    r0, r3, #1               ; 02080C74 01004302
	streq    r0, [r1, #0xc]           ; 02080C78 0c008105
	moveq    r0, #1                   ; 02080C7C 0100a003
	bxeq     lr                       ; 02080C80 1eff2f01
	add      r3, r3, #1               ; 02080C84 013083e2
	cmp      r3, ip                   ; 02080C88 0c0053e1
	bls      .loc_02080C68            ; 02080C8C f5ffff9a
.loc_02080C90:
	mov      r0, #0                   ; 02080C90 0000a0e3
	bx       lr                       ; 02080C94 1eff2fe1


ObjSub_02080C98::
; Leaf function (calls nothing)
; arm at 0x02080C98, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02080C98 14009fe5
	ldr      r0, [r0]                 ; 02080C9C 000090e5
	cmp      r0, #0                   ; 02080CA0 000050e3
	moveq    r0, #0                   ; 02080CA4 0000a003
	ldrne    r0, [pc, #8]             ; 02080CA8 08009f15
	ldrne    r0, [r0, #8]             ; 02080CAC 08009015
	bx       lr                       ; 02080CB0 1eff2fe1
	.word    0x0221F38C          ; 02080CB4
	.word    0x0221F390          ; 02080CB8


Sub_02080CBC::
; Contains a loop
; arm at 0x02080CBC, 0x60 bytes
; calls: MiCpuFill8, Sub_02080F64
; called from 16 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02080CBC 70402de9
	ldr      r4, [pc, #0x4c]          ; 02080CC0 4c409fe5
	mov      r5, #0                   ; 02080CC4 0050a0e3
	mov      r6, r0                   ; 02080CC8 0060a0e1
	mov      r0, r4                   ; 02080CCC 0400a0e1
	mov      r1, r5                   ; 02080CD0 0510a0e1
	mov      r2, #0x10                ; 02080CD4 1020a0e3
	bl       MiCpuFill8               ; 02080CD8 aa1cfeeb
	ldr      r1, [pc, #0x34]          ; 02080CDC 34109fe5
	mov      r3, #1                   ; 02080CE0 0130a0e3
.loc_02080CE4:
	add      r2, r4, r5, lsl #1       ; 02080CE4 852084e0
	add      r0, r1, r5, lsl #1       ; 02080CE8 850081e0
	add      r5, r5, #1               ; 02080CEC 015085e2
	strh     r3, [r2, #8]             ; 02080CF0 b830c2e1
	strh     r3, [r0, #8]             ; 02080CF4 b830c0e1
	cmp      r5, #4                   ; 02080CF8 040055e3
	blt      .loc_02080CE4            ; 02080CFC f8ffffba
	mov      r1, r4                   ; 02080D00 0410a0e1
	mov      r2, r6                   ; 02080D04 0620a0e1
	mov      r0, #0                   ; 02080D08 0000a0e3
	bl       Sub_02080F64             ; 02080D0C 940000eb
	pop      {r4, r5, r6, pc}         ; 02080D10 7080bde8
	.word    0x0221F4B8          ; 02080D14
	.word    0x0221F4A8          ; 02080D18


Sub_02080D1C::
; General logic (not yet identified)
; arm at 0x02080D1C, 0x34 bytes
; calls: MiCpuFill8, Sub_02080F64
; called from 16 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02080D1C 38402de9
	ldr      r4, [pc, #0x24]          ; 02080D20 24409fe5
	mov      r5, r0                   ; 02080D24 0050a0e1
	mov      r0, r4                   ; 02080D28 0400a0e1
	mov      r1, #0                   ; 02080D2C 0010a0e3
	mov      r2, #0x10                ; 02080D30 1020a0e3
	bl       MiCpuFill8               ; 02080D34 931cfeeb
	mov      r1, r4                   ; 02080D38 0410a0e1
	mov      r2, r5                   ; 02080D3C 0520a0e1
	mov      r0, #1                   ; 02080D40 0100a0e3
	bl       Sub_02080F64             ; 02080D44 860000eb
	pop      {r3, r4, r5, pc}         ; 02080D48 3880bde8
	.word    0x0221F4A8          ; 02080D4C


Memcpy_02080D50::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02080D50, 0x54 bytes, class: memcpy
; called from 16 known site(s)
	.arm
	ldr      r0, [pc, #0x44]          ; 02080D50 44009fe5
	ldr      r3, [pc, #0x44]          ; 02080D54 44309fe5
	ldr      r0, [r0, #4]             ; 02080D58 040090e5
	cmp      r0, #0                   ; 02080D5C 000050e3
	moveq    r0, #0                   ; 02080D60 0000a003
	bxeq     lr                       ; 02080D64 1eff2f01
	mov      ip, #0                   ; 02080D68 00c0a0e3
	mov      r2, ip                   ; 02080D6C 0c20a0e1
.loc_02080D70:
	add      r0, r3, ip, lsl #1       ; 02080D70 8c0083e0
	lsl      r1, ip, #1               ; 02080D74 8c10a0e1
	strh     r2, [r0, #8]             ; 02080D78 b820c0e1
	add      ip, ip, #1               ; 02080D7C 01c08ce2
	strh     r2, [r3, r1]             ; 02080D80 b12083e1
	cmp      ip, #4                   ; 02080D84 04005ce3
	blt      .loc_02080D70            ; 02080D88 f8ffffba
	ldr      r1, [pc, #8]             ; 02080D8C 08109fe5
	mov      r0, #1                   ; 02080D90 0100a0e3
	str      r2, [r1, #4]             ; 02080D94 042081e5
	bx       lr                       ; 02080D98 1eff2fe1
	.word    0x0221F4A0          ; 02080D9C
	.word    0x0221F4A8          ; 02080DA0


Memcpy_02080DA4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02080DA4, 0x54 bytes, class: memcpy
; called from 16 known site(s)
	.arm
	ldr      r0, [pc, #0x44]          ; 02080DA4 44009fe5
	ldr      r3, [pc, #0x44]          ; 02080DA8 44309fe5
	ldr      r0, [r0]                 ; 02080DAC 000090e5
	cmp      r0, #0                   ; 02080DB0 000050e3
	moveq    r0, #0                   ; 02080DB4 0000a003
	bxeq     lr                       ; 02080DB8 1eff2f01
	mov      ip, #0                   ; 02080DBC 00c0a0e3
	mov      r2, ip                   ; 02080DC0 0c20a0e1
.loc_02080DC4:
	add      r0, r3, ip, lsl #1       ; 02080DC4 8c0083e0
	lsl      r1, ip, #1               ; 02080DC8 8c10a0e1
	strh     r2, [r0, #8]             ; 02080DCC b820c0e1
	add      ip, ip, #1               ; 02080DD0 01c08ce2
	strh     r2, [r3, r1]             ; 02080DD4 b12083e1
	cmp      ip, #4                   ; 02080DD8 04005ce3
	blt      .loc_02080DC4            ; 02080DDC f8ffffba
	ldr      r1, [pc, #8]             ; 02080DE0 08109fe5
	mov      r0, #1                   ; 02080DE4 0100a0e3
	str      r2, [r1]                 ; 02080DE8 002081e5
	bx       lr                       ; 02080DEC 1eff2fe1
	.word    0x0221F4A0          ; 02080DF0
	.word    0x0221F4A8          ; 02080DF4


Sub_02080DF8::
; Leaf function (calls nothing)
; arm at 0x02080DF8, 0x50 bytes
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 02080DF8 08402de9
	ldr      r2, [pc, #0x38]          ; 02080DFC 38209fe5
	lsl      ip, r0, #1               ; 02080E00 80c0a0e1
	ldr      lr, [pc, #0x34]          ; 02080E04 34e09fe5
	ldrh     r2, [r2, ip]             ; 02080E08 bc2092e1
	ldrh     r0, [lr, ip]             ; 02080E0C bc009ee1
	add      r2, r1, r2               ; 02080E10 022081e0
	cmp      r2, r0                   ; 02080E14 000052e1
	ldrgt    r0, [pc, #0x24]          ; 02080E18 24009fc5
	popgt    {r3, pc}                 ; 02080E1C 0880bdc8
	add      r3, lr, #8               ; 02080E20 08308ee2
	add      r0, lr, ip               ; 02080E24 0c008ee0
	ldrh     r2, [r3, ip]             ; 02080E28 bc2093e1
	ldrh     r0, [r0, #8]             ; 02080E2C b800d0e1
	add      r1, r2, r1               ; 02080E30 011082e0
	strh     r1, [r3, ip]             ; 02080E34 bc1083e1
	pop      {r3, pc}                 ; 02080E38 0880bde8
	.word    0x0221F4C0          ; 02080E3C
	.word    0x0221F4B8          ; 02080E40
	.word    0x0000FFFF          ; 02080E44


Sub_02080E48::
; Leaf function (calls nothing)
; arm at 0x02080E48, 0x50 bytes
; called from 8 known site(s)
	.arm
	push     {r3, lr}                 ; 02080E48 08402de9
	ldr      r2, [pc, #0x38]          ; 02080E4C 38209fe5
	lsl      ip, r0, #1               ; 02080E50 80c0a0e1
	ldr      lr, [pc, #0x34]          ; 02080E54 34e09fe5
	ldrh     r2, [r2, ip]             ; 02080E58 bc2092e1
	ldrh     r0, [lr, ip]             ; 02080E5C bc009ee1
	add      r2, r1, r2               ; 02080E60 022081e0
	cmp      r2, r0                   ; 02080E64 000052e1
	ldrgt    r0, [pc, #0x24]          ; 02080E68 24009fc5
	popgt    {r3, pc}                 ; 02080E6C 0880bdc8
	add      r3, lr, #8               ; 02080E70 08308ee2
	add      r0, lr, ip               ; 02080E74 0c008ee0
	ldrh     r2, [r3, ip]             ; 02080E78 bc2093e1
	ldrh     r0, [r0, #8]             ; 02080E7C b800d0e1
	add      r1, r2, r1               ; 02080E80 011082e0
	strh     r1, [r3, ip]             ; 02080E84 bc1083e1
	pop      {r3, pc}                 ; 02080E88 0880bde8
	.word    0x0221F4B0          ; 02080E8C
	.word    0x0221F4A8          ; 02080E90
	.word    0x0000FFFF          ; 02080E94


Sub_02080E98::
; Leaf function (calls nothing)
; arm at 0x02080E98, 0x14 bytes
; called from 12 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02080E98 08109fe5
	lsl      r0, r0, #1               ; 02080E9C 8000a0e1
	ldrh     r0, [r1, r0]             ; 02080EA0 b00091e1
	bx       lr                       ; 02080EA4 1eff2fe1
	.word    0x0221F4C0          ; 02080EA8


Sub_02080EAC::
; Leaf function (calls nothing)
; arm at 0x02080EAC, 0x14 bytes
; called from 11 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02080EAC 08109fe5
	lsl      r0, r0, #1               ; 02080EB0 8000a0e1
	ldrh     r0, [r1, r0]             ; 02080EB4 b00091e1
	bx       lr                       ; 02080EB8 1eff2fe1
	.word    0x0221F4B0          ; 02080EBC


Sub_02080EC0::
; Leaf function (calls nothing)
; arm at 0x02080EC0, 0x18 bytes
; called from 14 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 02080EC0 0c209fe5
	lsl      r0, r0, #1               ; 02080EC4 8000a0e1
	strh     r1, [r2, r0]             ; 02080EC8 b01082e1
	mov      r0, #1                   ; 02080ECC 0100a0e3
	bx       lr                       ; 02080ED0 1eff2fe1
	.word    0x0221F4C0          ; 02080ED4


Sub_02080ED8::
; Leaf function (calls nothing)
; arm at 0x02080ED8, 0x18 bytes
; called from 13 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 02080ED8 0c209fe5
	lsl      r0, r0, #1               ; 02080EDC 8000a0e1
	strh     r1, [r2, r0]             ; 02080EE0 b01082e1
	mov      r0, #1                   ; 02080EE4 0100a0e3
	bx       lr                       ; 02080EE8 1eff2fe1
	.word    0x0221F4B0          ; 02080EEC


Sub_02080EF0::
; Leaf function (calls nothing)
; arm at 0x02080EF0, 0x14 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02080EF0 08109fe5
	lsl      r0, r0, #1               ; 02080EF4 8000a0e1
	ldrh     r0, [r1, r0]             ; 02080EF8 b00091e1
	bx       lr                       ; 02080EFC 1eff2fe1
	.word    0x0221F4B8          ; 02080F00


Sub_02080F04::
; Leaf function (calls nothing)
; arm at 0x02080F04, 0x14 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02080F04 08109fe5
	lsl      r0, r0, #1               ; 02080F08 8000a0e1
	ldrh     r0, [r1, r0]             ; 02080F0C b00091e1
	bx       lr                       ; 02080F10 1eff2fe1
	.word    0x0221F4A8          ; 02080F14


Sub_02080F18::
; Leaf function (calls nothing)
; arm at 0x02080F18, 0x4C bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [r0, #4]             ; 02080F18 041090e5
	cmp      r1, #3                   ; 02080F1C 030051e3
	bne      .loc_02080F3C            ; 02080F20 0500001a
	ldr      r0, [r0, #0x10]          ; 02080F24 100090e5
	add      r0, r0, #0x1f            ; 02080F28 1f0080e2
	bic      r0, r0, #0x1f            ; 02080F2C 1f00c0e3
	lsl      r0, r0, #0xb             ; 02080F30 8005a0e1
	lsr      r0, r0, #0x10            ; 02080F34 2008a0e1
	bx       lr                       ; 02080F38 1eff2fe1
.loc_02080F3C:
	cmp      r1, #4                   ; 02080F3C 040051e3
	ldrne    r0, [pc, #0x18]          ; 02080F40 18009f15
	bxne     lr                       ; 02080F44 1eff2f11
	ldr      r0, [r0, #0x10]          ; 02080F48 100090e5
	add      r0, r0, #0x3f            ; 02080F4C 3f0080e2
	bic      r0, r0, #0x3f            ; 02080F50 3f00c0e3
	lsl      r0, r0, #0xa             ; 02080F54 0005a0e1
	lsr      r0, r0, #0x10            ; 02080F58 2008a0e1
	bx       lr                       ; 02080F5C 1eff2fe1
	.word    0x0000FFFF          ; 02080F60


Sub_02080F64::
; Contains a loop
; arm at 0x02080F64, 0x158 bytes
; calls: Thunk_0207CB38, Sub_020045BC, Sub_02004634, Thunk_0207CAD8, Sub_0207CB10, Sub_0207CAE4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02080F64 f8472de9
	sub      sp, sp, #0x14            ; 02080F68 14d04de2
	mov      r4, #0                   ; 02080F6C 0040a0e3
	mov      sb, r0                   ; 02080F70 0090a0e1
	mov      r8, r1                   ; 02080F74 0180a0e1
	mov      sl, r2                   ; 02080F78 02a0a0e1
	mvn      r5, #0                   ; 02080F7C 0050e0e3
	mov      r7, r4                   ; 02080F80 0470a0e1
	add      r6, sp, #0               ; 02080F84 00608de2
.loc_02080F88:
	mov      r0, sb                   ; 02080F88 0900a0e1
	mov      r1, r7                   ; 02080F8C 0710a0e1
	bl       Thunk_0207CB38           ; 02080F90 e8eeffeb
	str      r0, [r6, r7, lsl #2]     ; 02080F94 070186e7
	add      r7, r7, #1               ; 02080F98 017087e2
	cmp      r7, #4                   ; 02080F9C 040057e3
	blt      .loc_02080F88            ; 02080FA0 f8ffffba
	cmp      sb, #0                   ; 02080FA4 000059e3
	bne      .loc_02080FB4            ; 02080FA8 0100001a
	bl       Sub_020045BC             ; 02080FAC 820dfeeb
	b        .loc_02080FB8            ; 02080FB0 000000ea
.loc_02080FB4:
	bl       Sub_02004634             ; 02080FB4 9e0dfeeb
.loc_02080FB8:
	tst      sl, #1                   ; 02080FB8 01001ae3
	streq    r5, [sp]                 ; 02080FBC 00508d05
	tst      sl, #2                   ; 02080FC0 02001ae3
	streq    r5, [sp, #4]             ; 02080FC4 04508d05
	tst      sl, #4                   ; 02080FC8 04001ae3
	streq    r5, [sp, #8]             ; 02080FCC 08508d05
	tst      sl, #8                   ; 02080FD0 08001ae3
	str      r0, [sp, #0x10]          ; 02080FD4 10008de5
	streq    r5, [sp, #0xc]           ; 02080FD8 0c508d05
	mov      r7, #0                   ; 02080FDC 0070a0e3
.loc_02080FE0:
	add      r2, sp, #0               ; 02080FE0 00208de2
	ldr      r6, [r2, r7, lsl #2]     ; 02080FE4 076192e7
	mvn      r5, #0                   ; 02080FE8 0050e0e3
	cmp      r6, r5                   ; 02080FEC 050056e1
	lsleq    r0, r7, #1               ; 02080FF0 8700a001
	strheq   r4, [r8, r0]             ; 02080FF4 b0408801
	beq      .loc_020810A8            ; 02080FF8 2a00000a
	mov      r3, #0                   ; 02080FFC 0030a0e3
	mov      r0, r5                   ; 02081000 0500a0e1
.loc_02081004:
	ldr      r1, [r2, r3, lsl #2]     ; 02081004 031192e7
	cmp      r1, r0                   ; 02081008 000051e1
	beq      .loc_02081024            ; 0208100C 0400000a
	cmp      r1, r6                   ; 02081010 060051e1
	bls      .loc_02081024            ; 02081014 0200009a
	sub      r1, r1, r6               ; 02081018 061041e0
	cmp      r1, r5                   ; 0208101C 050051e1
	movlo    r5, r1                   ; 02081020 0150a031
.loc_02081024:
	add      r3, r3, #1               ; 02081024 013083e2
	cmp      r3, #5                   ; 02081028 050053e3
	blt      .loc_02081004            ; 0208102C f4ffffba
	mov      r0, sb                   ; 02081030 0900a0e1
	mov      r1, r7                   ; 02081034 0710a0e1
	bl       Thunk_0207CAD8           ; 02081038 a6eeffeb
	mov      sl, r0                   ; 0208103C 00a0a0e1
	bl       Sub_0207CB10             ; 02081040 b2eeffeb
	mov      r6, r0                   ; 02081044 0060a0e1
	mov      r0, sl                   ; 02081048 0a00a0e1
	bl       Sub_0207CAE4             ; 0208104C a4eeffeb
	cmp      r6, #0                   ; 02081050 000056e3
	lsreq    r2, r5, #5               ; 02081054 a522a001
	lsleq    r1, r7, #1               ; 02081058 8710a001
	strheq   r2, [r8, r1]             ; 0208105C b1208801
	cmp      r6, #1                   ; 02081060 010056e3
	lsreq    r2, r5, #6               ; 02081064 2523a001
	lsleq    r1, r7, #1               ; 02081068 8710a001
	strheq   r2, [r8, r1]             ; 0208106C b1208801
	mov      r2, #0                   ; 02081070 0020a0e3
	cmp      r0, #0                   ; 02081074 000050e3
	moveq    r2, #0x400               ; 02081078 012ba003
	cmp      r0, #1                   ; 0208107C 010050e3
	moveq    r2, #0x100               ; 02081080 012ca003
	cmp      r0, #2                   ; 02081084 020050e3
	lsl      r1, r7, #1               ; 02081088 8710a0e1
	ldrh     r0, [r8, r1]             ; 0208108C b10098e1
	moveq    r2, #0x400               ; 02081090 012ba003
	cmp      r0, r2                   ; 02081094 020050e1
	strhhs   r2, [r8, r1]             ; 02081098 b1208821
	bhs      .loc_020810A8            ; 0208109C 0100002a
	cmp      r0, #0                   ; 020810A0 000050e3
	strheq   r4, [r8, r1]             ; 020810A4 b1408801
.loc_020810A8:
	add      r7, r7, #1               ; 020810A8 017087e2
	cmp      r7, #4                   ; 020810AC 040057e3
	blt      .loc_02080FE0            ; 020810B0 caffffba
	add      sp, sp, #0x14            ; 020810B4 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020810B8 f887bde8


Memcpy_020810BC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020810BC, 0x4C bytes, class: memcpy
; called from 16 known site(s)
	.arm
	ldr      r2, [pc, #0x3c]          ; 020810BC 3c209fe5
	ldr      r2, [r2, #4]             ; 020810C0 042092e5
	cmp      r2, #1                   ; 020810C4 010052e3
	bxeq     lr                       ; 020810C8 1eff2f01
	cmp      r0, #3                   ; 020810CC 030050e3
	bne      .loc_020810F0            ; 020810D0 0600001a
	ldr      r2, [pc, #0x28]          ; 020810D4 28209fe5
	mov      ip, #0                   ; 020810D8 00c0a0e3
.loc_020810DC:
	lsl      r3, ip, #1               ; 020810DC 8c30a0e1
	add      ip, ip, #1               ; 020810E0 01c08ce2
	strh     r1, [r2, r3]             ; 020810E4 b31082e1
	cmp      ip, #3                   ; 020810E8 03005ce3
	blt      .loc_020810DC            ; 020810EC faffffba
.loc_020810F0:
	ldr      r2, [pc, #0xc]           ; 020810F0 0c209fe5
	lsl      r0, r0, #1               ; 020810F4 8000a0e1
	strh     r1, [r2, r0]             ; 020810F8 b01082e1
	bx       lr                       ; 020810FC 1eff2fe1
	.word    0x0221F4C8          ; 02081100
	.word    0x0221F4D0          ; 02081104


Memcpy_02081108::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02081108, 0x4C bytes, class: memcpy
; called from 17 known site(s)
	.arm
	ldr      r2, [pc, #0x3c]          ; 02081108 3c209fe5
	ldr      r2, [r2]                 ; 0208110C 002092e5
	cmp      r2, #1                   ; 02081110 010052e3
	bxeq     lr                       ; 02081114 1eff2f01
	cmp      r0, #3                   ; 02081118 030050e3
	bne      .loc_0208113C            ; 0208111C 0600001a
	ldr      r2, [pc, #0x28]          ; 02081120 28209fe5
	mov      ip, #0                   ; 02081124 00c0a0e3
.loc_02081128:
	lsl      r3, ip, #1               ; 02081128 8c30a0e1
	add      ip, ip, #1               ; 0208112C 01c08ce2
	strh     r1, [r2, r3]             ; 02081130 b31082e1
	cmp      ip, #3                   ; 02081134 03005ce3
	blt      .loc_02081128            ; 02081138 faffffba
.loc_0208113C:
	ldr      r2, [pc, #0xc]           ; 0208113C 0c209fe5
	lsl      r0, r0, #1               ; 02081140 8000a0e1
	strh     r1, [r2, r0]             ; 02081144 b01082e1
	bx       lr                       ; 02081148 1eff2fe1
	.word    0x0221F4C8          ; 0208114C
	.word    0x0221F4D6          ; 02081150


Display_02081154::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Uses multiply instructions
; Contains a loop
; arm at 0x02081154, 0x110 bytes, class: display
; calls: Sub_020045D4, DivmodU32, Sub_02081610, MiCpuFill8
; called from 15 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02081154 f8432de9
	bl       Sub_020045D4             ; 02081158 1d0dfeeb
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r1, #0x4000000           ; 0208115C 0113a0e3
	ldr      r2, [pc, #0xe8]          ; 02081160 e8209fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r3, [r1]                 ; 02081164 003091e5
	sub      r1, r2, #0x200000        ; 02081168 021642e2
	and      r3, r3, r2               ; 0208116C 023003e0
	cmp      r3, r1                   ; 02081170 010053e1
	bgt      .loc_02081188            ; 02081174 030000ca
	bge      .loc_020811B0            ; 02081178 0c0000aa
	cmp      r3, #0x10                ; 0208117C 100053e3
	beq      .loc_020811A8            ; 02081180 0800000a
	b        .loc_020811C8            ; 02081184 0f0000ea
.loc_02081188:
	sub      r1, r2, #0x100000        ; 02081188 011642e2
	cmp      r3, r1                   ; 0208118C 010053e1
	bgt      .loc_0208119C            ; 02081190 010000ca
	beq      .loc_020811B8            ; 02081194 0700000a
	b        .loc_020811C8            ; 02081198 0a0000ea
.loc_0208119C:
	cmp      r3, r2                   ; 0208119C 020053e1
	beq      .loc_020811C0            ; 020811A0 0600000a
	b        .loc_020811C8            ; 020811A4 070000ea
.loc_020811A8:
	mov      r1, #0x20                ; 020811A8 2010a0e3
	b        .loc_020811CC            ; 020811AC 060000ea
.loc_020811B0:
	mov      r1, #0x40                ; 020811B0 4010a0e3
	b        .loc_020811CC            ; 020811B4 040000ea
.loc_020811B8:
	mov      r1, #0x80                ; 020811B8 8010a0e3
	b        .loc_020811CC            ; 020811BC 020000ea
.loc_020811C0:
	mov      r1, #0x100               ; 020811C0 011ca0e3
	b        .loc_020811CC            ; 020811C4 000000ea
.loc_020811C8:
	mov      r1, #0                   ; 020811C8 0010a0e3
.loc_020811CC:
	bl       DivmodU32                ; 020811CC e88bfeeb
	ldr      sb, [pc, #0x7c]          ; 020811D0 7c909fe5
	cmp      r0, #0                   ; 020811D4 000050e3
	str      r0, [sb]                 ; 020811D8 000089e5
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020811DC f883bd08
	mov      r7, #0                   ; 020811E0 0070a0e3
	ldr      r5, [pc, #0x6c]          ; 020811E4 6c509fe5
	ldr      r4, [pc, #0x6c]          ; 020811E8 6c409fe5
	mov      r6, r7                   ; 020811EC 0760a0e1
	mov      r8, #0x86                ; 020811F0 8680a0e3
.loc_020811F4:
	mla      r0, r6, r8, r5           ; 020811F4 965820e0
	lsl      r1, r6, #1               ; 020811F8 8610a0e1
	ldrh     r2, [r4, r1]             ; 020811FC b12094e1
	mov      r1, r7                   ; 02081200 0710a0e1
	bl       Sub_02081610             ; 02081204 010100eb
	add      r0, r7, r0               ; 02081208 000087e0
	lsl      r0, r0, #0x10            ; 0208120C 0008a0e1
	ldr      r1, [sb]                 ; 02081210 001099e5
	lsr      r7, r0, #0x10            ; 02081214 2078a0e1
	cmp      r1, r0, lsr #16          ; 02081218 200851e1
	bhs      .loc_02081234            ; 0208121C 0400002a
	ldr      r0, [pc, #0x2c]          ; 02081220 2c009fe5
	mov      r1, #0                   ; 02081224 0010a0e3
	mov      r2, #0x198               ; 02081228 662fa0e3
	bl       MiCpuFill8               ; 0208122C 551bfeeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02081230 f883bde8
.loc_02081234:
	add      r6, r6, #1               ; 02081234 016086e2
	cmp      r6, #3                   ; 02081238 030056e3
	blt      .loc_020811F4            ; 0208123C ecffffba
	ldr      r0, [pc, #0x18]          ; 02081240 18009fe5
	mov      r1, #1                   ; 02081244 0110a0e3
	str      r1, [r0, #4]             ; 02081248 041080e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208124C f883bde8
	.word    0x00300010          ; 02081250
	.word    0x0221F674          ; 02081254
	.word    0x0221F678          ; 02081258
	.word    0x0221F4D0          ; 0208125C
	.word    0x0221F4C8          ; 02081260


Display_02081264::
; Accesses hardware: Engine B display regs
; Uses multiply instructions
; Contains a loop
; arm at 0x02081264, 0x114 bytes, class: display
; calls: Sub_0200464C, DivmodU32, Sub_02081610, MiCpuFill8
; called from 16 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02081264 f8432de9
	bl       Sub_0200464C             ; 02081268 f70cfeeb
	; HW: Engine B display regs
	ldr      r1, [pc, #0xec]          ; 0208126C ec109fe5
	ldr      r2, [pc, #0xec]          ; 02081270 ec209fe5
	; HW: Engine B display regs
	ldr      r3, [r1]                 ; 02081274 003091e5
	sub      r1, r2, #0x200000        ; 02081278 021642e2
	and      r3, r3, r2               ; 0208127C 023003e0
	cmp      r3, r1                   ; 02081280 010053e1
	bgt      .loc_02081298            ; 02081284 030000ca
	bge      .loc_020812C0            ; 02081288 0c0000aa
	cmp      r3, #0x10                ; 0208128C 100053e3
	beq      .loc_020812B8            ; 02081290 0800000a
	b        .loc_020812D8            ; 02081294 0f0000ea
.loc_02081298:
	sub      r1, r2, #0x100000        ; 02081298 011642e2
	cmp      r3, r1                   ; 0208129C 010053e1
	bgt      .loc_020812AC            ; 020812A0 010000ca
	beq      .loc_020812C8            ; 020812A4 0700000a
	b        .loc_020812D8            ; 020812A8 0a0000ea
.loc_020812AC:
	cmp      r3, r2                   ; 020812AC 020053e1
	beq      .loc_020812D0            ; 020812B0 0600000a
	b        .loc_020812D8            ; 020812B4 070000ea
.loc_020812B8:
	mov      r1, #0x20                ; 020812B8 2010a0e3
	b        .loc_020812DC            ; 020812BC 060000ea
.loc_020812C0:
	mov      r1, #0x40                ; 020812C0 4010a0e3
	b        .loc_020812DC            ; 020812C4 040000ea
.loc_020812C8:
	mov      r1, #0x80                ; 020812C8 8010a0e3
	b        .loc_020812DC            ; 020812CC 020000ea
.loc_020812D0:
	mov      r1, #0x100               ; 020812D0 011ca0e3
	b        .loc_020812DC            ; 020812D4 000000ea
.loc_020812D8:
	mov      r1, #0                   ; 020812D8 0010a0e3
.loc_020812DC:
	bl       DivmodU32                ; 020812DC a48bfeeb
	ldr      sb, [pc, #0x80]          ; 020812E0 80909fe5
	cmp      r0, #0                   ; 020812E4 000050e3
	str      r0, [sb]                 ; 020812E8 000089e5
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020812EC f883bd08
	mov      r7, #0                   ; 020812F0 0070a0e3
	ldr      r5, [pc, #0x70]          ; 020812F4 70509fe5
	ldr      r4, [pc, #0x70]          ; 020812F8 70409fe5
	mov      r6, r7                   ; 020812FC 0760a0e1
	mov      r8, #0x86                ; 02081300 8680a0e3
.loc_02081304:
	mla      r0, r6, r8, r5           ; 02081304 965820e0
	lsl      r1, r6, #1               ; 02081308 8610a0e1
	ldrh     r2, [r4, r1]             ; 0208130C b12094e1
	mov      r1, r7                   ; 02081310 0710a0e1
	bl       Sub_02081610             ; 02081314 bd0000eb
	add      r0, r7, r0               ; 02081318 000087e0
	lsl      r0, r0, #0x10            ; 0208131C 0008a0e1
	ldr      r1, [sb]                 ; 02081320 001099e5
	lsr      r7, r0, #0x10            ; 02081324 2078a0e1
	cmp      r1, r0, lsr #16          ; 02081328 200851e1
	bhs      .loc_02081344            ; 0208132C 0400002a
	ldr      r0, [pc, #0x30]          ; 02081330 30009fe5
	mov      r1, #0                   ; 02081334 0010a0e3
	mov      r2, #0x198               ; 02081338 662fa0e3
	bl       MiCpuFill8               ; 0208133C 111bfeeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02081340 f883bde8
.loc_02081344:
	add      r6, r6, #1               ; 02081344 016086e2
	cmp      r6, #3                   ; 02081348 030056e3
	blt      .loc_02081304            ; 0208134C ecffffba
	ldr      r0, [pc, #0x1c]          ; 02081350 1c009fe5
	mov      r1, #1                   ; 02081354 0110a0e3
	str      r1, [r0]                 ; 02081358 001080e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0208135C f883bde8
	; HW: Engine B display regs
	.word    0x04001000          ; 02081360
	.word    0x00300010          ; 02081364
	.word    0x0221F4DC          ; 02081368
	.word    0x0221F4E0          ; 0208136C
	.word    0x0221F4D6          ; 02081370
	.word    0x0221F4C8          ; 02081374

