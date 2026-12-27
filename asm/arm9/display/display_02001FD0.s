; display/display_02001FD0.s  0x02001FD0-0x02002440  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Display_02001FD0::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x02001FD0, 0x34 bytes, class: display
; called from 3 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x28]          ; 02001FD0 28109fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, #0x4000000           ; 02001FD4 0103a0e3
	ldrh     r1, [r1]                 ; 02001FD8 b010d1e1
	ldr      r0, [r0]                 ; 02001FDC 000090e5
	and      r0, r0, #0x38000000      ; 02001FE0 0e0300e2
	lsr      r0, r0, #0x1b            ; 02001FE4 a00da0e1
	and      r1, r1, #0x1f00          ; 02001FE8 1f1c01e2
	lsl      r0, r0, #0x10            ; 02001FEC 0008a0e1
	asr      r1, r1, #8               ; 02001FF0 4114a0e1
	add      r0, r0, #0x6000000       ; 02001FF4 060480e2
	add      r0, r0, r1, lsl #11      ; 02001FF8 810580e0
	bx       lr                       ; 02001FFC 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000008          ; 02002000


Display_02002004::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x02002004, 0x20 bytes, class: display
; called from 3 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #0x14]          ; 02002004 14009fe5
	ldrh     r0, [r0]                 ; 02002008 b000d0e1
	and      r0, r0, #0x1f00          ; 0200200C 1f0c00e2
	asr      r0, r0, #8               ; 02002010 4004a0e1
	lsl      r0, r0, #0xb             ; 02002014 8005a0e1
	add      r0, r0, #0x6200000       ; 02002018 620680e2
	bx       lr                       ; 0200201C 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001008          ; 02002020


Display_02002024::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x02002024, 0x34 bytes, class: display
; called from 3 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x28]          ; 02002024 28109fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, #0x4000000           ; 02002028 0103a0e3
	ldrh     r1, [r1]                 ; 0200202C b010d1e1
	ldr      r0, [r0]                 ; 02002030 000090e5
	and      r0, r0, #0x38000000      ; 02002034 0e0300e2
	lsr      r0, r0, #0x1b            ; 02002038 a00da0e1
	and      r1, r1, #0x1f00          ; 0200203C 1f1c01e2
	lsl      r0, r0, #0x10            ; 02002040 0008a0e1
	asr      r1, r1, #8               ; 02002044 4114a0e1
	add      r0, r0, #0x6000000       ; 02002048 060480e2
	add      r0, r0, r1, lsl #11      ; 0200204C 810580e0
	bx       lr                       ; 02002050 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 02002054


Display_02002058::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x02002058, 0x20 bytes, class: display
; called from 3 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #0x14]          ; 02002058 14009fe5
	ldrh     r0, [r0]                 ; 0200205C b000d0e1
	and      r0, r0, #0x1f00          ; 02002060 1f0c00e2
	asr      r0, r0, #8               ; 02002064 4004a0e1
	lsl      r0, r0, #0xb             ; 02002068 8005a0e1
	add      r0, r0, #0x6200000       ; 0200206C 620680e2
	bx       lr                       ; 02002070 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400100A          ; 02002074


Display_02002078::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); VRAM
; Leaf function (calls nothing)
; arm at 0x02002078, 0x84 bytes, class: display
; called from 3 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, #0x4000000           ; 02002078 0103a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [r0]                 ; 0200207C 001090e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r3, [r0, #0xc]           ; 02002080 bc30d0e1
	ldr      r0, [r0]                 ; 02002084 000090e5
	and      ip, r1, #7               ; 02002088 07c001e2
	and      r0, r0, #0x38000000      ; 0200208C 0e0300e2
	lsr      r1, r0, #0x1b            ; 02002090 a01da0e1
	and      r0, r3, #0x1f00          ; 02002094 1f0c03e2
	lsl      r2, r1, #0x10            ; 02002098 0128a0e1
	cmp      ip, #6                   ; 0200209C 06005ce3
	lsr      r1, r0, #8               ; 020020A0 2014a0e1
	addls    pc, pc, ip, lsl #2       ; 020020A4 0cf18f90
	b        .loc_020020F4            ; 020020A8 110000ea
.loc_020020AC:
	b        .loc_020020C8            ; 020020AC 050000ea
.loc_020020B0:
	b        .loc_020020C8            ; 020020B0 040000ea
.loc_020020B4:
	b        .loc_020020C8            ; 020020B4 030000ea
.loc_020020B8:
	b        .loc_020020C8            ; 020020B8 020000ea
.loc_020020BC:
	b        .loc_020020C8            ; 020020BC 010000ea
.loc_020020C0:
	b        .loc_020020D4            ; 020020C0 030000ea
.loc_020020C4:
	b        .loc_020020EC            ; 020020C4 080000ea
.loc_020020C8:
	add      r0, r2, #0x6000000       ; 020020C8 060482e2
	add      r0, r0, r1, lsl #11      ; 020020CC 810580e0
	bx       lr                       ; 020020D0 1eff2fe1
.loc_020020D4:
	tst      r3, #0x80                ; 020020D4 800013e3
	lslne    r0, r1, #0xe             ; 020020D8 0107a011
	addne    r0, r0, #0x6000000       ; 020020DC 06048012
	addeq    r0, r2, #0x6000000       ; 020020E0 06048202
	addeq    r0, r0, r1, lsl #11      ; 020020E4 81058000
	bx       lr                       ; 020020E8 1eff2fe1
.loc_020020EC:
	; HW: VRAM
	mov      r0, #0x6000000           ; 020020EC 0604a0e3
	bx       lr                       ; 020020F0 1eff2fe1
.loc_020020F4:
	mov      r0, #0                   ; 020020F4 0000a0e3
	bx       lr                       ; 020020F8 1eff2fe1


Display_020020FC::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x020020FC, 0x74 bytes, class: display
; called from 3 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r1, [pc, #0x68]          ; 020020FC 68109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 02002100 000091e5
	ldrh     r1, [r1, #0xc]           ; 02002104 bc10d1e1
	and      r2, r0, #7               ; 02002108 072000e2
	cmp      r2, #6                   ; 0200210C 060052e3
	and      r0, r1, #0x1f00          ; 02002110 1f0c01e2
	lsr      r0, r0, #8               ; 02002114 2004a0e1
	addls    pc, pc, r2, lsl #2       ; 02002118 02f18f90
	b        .loc_02002164            ; 0200211C 100000ea
.loc_02002120:
	b        .loc_0200213C            ; 02002120 050000ea
.loc_02002124:
	b        .loc_0200213C            ; 02002124 040000ea
.loc_02002128:
	b        .loc_0200213C            ; 02002128 030000ea
.loc_0200212C:
	b        .loc_0200213C            ; 0200212C 020000ea
.loc_02002130:
	b        .loc_0200213C            ; 02002130 010000ea
.loc_02002134:
	b        .loc_02002148            ; 02002134 030000ea
.loc_02002138:
	b        .loc_0200215C            ; 02002138 070000ea
.loc_0200213C:
	lsl      r0, r0, #0xb             ; 0200213C 8005a0e1
	add      r0, r0, #0x6200000       ; 02002140 620680e2
	bx       lr                       ; 02002144 1eff2fe1
.loc_02002148:
	tst      r1, #0x80                ; 02002148 800011e3
	lslne    r0, r0, #0xe             ; 0200214C 0007a011
	lsleq    r0, r0, #0xb             ; 02002150 8005a001
	add      r0, r0, #0x6200000       ; 02002154 620680e2
	bx       lr                       ; 02002158 1eff2fe1
.loc_0200215C:
	mov      r0, #0                   ; 0200215C 0000a0e3
	bx       lr                       ; 02002160 1eff2fe1
.loc_02002164:
	mov      r0, #0                   ; 02002164 0000a0e3
	bx       lr                       ; 02002168 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001000          ; 0200216C


Display_02002170::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x02002170, 0x84 bytes, class: display
; called from 3 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, #0x4000000           ; 02002170 0103a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [r0]                 ; 02002174 001090e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r3, [r0, #0xe]           ; 02002178 be30d0e1
	ldr      r0, [r0]                 ; 0200217C 000090e5
	and      ip, r1, #7               ; 02002180 07c001e2
	and      r0, r0, #0x38000000      ; 02002184 0e0300e2
	lsr      r1, r0, #0x1b            ; 02002188 a01da0e1
	and      r0, r3, #0x1f00          ; 0200218C 1f0c03e2
	lsl      r2, r1, #0x10            ; 02002190 0128a0e1
	cmp      ip, #6                   ; 02002194 06005ce3
	lsr      r1, r0, #8               ; 02002198 2014a0e1
	addls    pc, pc, ip, lsl #2       ; 0200219C 0cf18f90
	b        .loc_020021EC            ; 020021A0 110000ea
.loc_020021A4:
	b        .loc_020021C0            ; 020021A4 050000ea
.loc_020021A8:
	b        .loc_020021C0            ; 020021A8 040000ea
.loc_020021AC:
	b        .loc_020021C0            ; 020021AC 030000ea
.loc_020021B0:
	b        .loc_020021CC            ; 020021B0 050000ea
.loc_020021B4:
	b        .loc_020021CC            ; 020021B4 040000ea
.loc_020021B8:
	b        .loc_020021CC            ; 020021B8 030000ea
.loc_020021BC:
	b        .loc_020021E4            ; 020021BC 080000ea
.loc_020021C0:
	add      r0, r2, #0x6000000       ; 020021C0 060482e2
	add      r0, r0, r1, lsl #11      ; 020021C4 810580e0
	bx       lr                       ; 020021C8 1eff2fe1
.loc_020021CC:
	tst      r3, #0x80                ; 020021CC 800013e3
	lslne    r0, r1, #0xe             ; 020021D0 0107a011
	addne    r0, r0, #0x6000000       ; 020021D4 06048012
	addeq    r0, r2, #0x6000000       ; 020021D8 06048202
	addeq    r0, r0, r1, lsl #11      ; 020021DC 81058000
	bx       lr                       ; 020021E0 1eff2fe1
.loc_020021E4:
	mov      r0, #0                   ; 020021E4 0000a0e3
	bx       lr                       ; 020021E8 1eff2fe1
.loc_020021EC:
	mov      r0, #0                   ; 020021EC 0000a0e3
	bx       lr                       ; 020021F0 1eff2fe1


Display_020021F4::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x020021F4, 0x74 bytes, class: display
; called from 3 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r1, [pc, #0x68]          ; 020021F4 68109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 020021F8 000091e5
	ldrh     r1, [r1, #0xe]           ; 020021FC be10d1e1
	and      r2, r0, #7               ; 02002200 072000e2
	cmp      r2, #6                   ; 02002204 060052e3
	and      r0, r1, #0x1f00          ; 02002208 1f0c01e2
	lsr      r0, r0, #8               ; 0200220C 2004a0e1
	addls    pc, pc, r2, lsl #2       ; 02002210 02f18f90
	b        .loc_0200225C            ; 02002214 100000ea
.loc_02002218:
	b        .loc_02002234            ; 02002218 050000ea
.loc_0200221C:
	b        .loc_02002234            ; 0200221C 040000ea
.loc_02002220:
	b        .loc_02002234            ; 02002220 030000ea
.loc_02002224:
	b        .loc_02002240            ; 02002224 050000ea
.loc_02002228:
	b        .loc_02002240            ; 02002228 040000ea
.loc_0200222C:
	b        .loc_02002240            ; 0200222C 030000ea
.loc_02002230:
	b        .loc_02002254            ; 02002230 070000ea
.loc_02002234:
	lsl      r0, r0, #0xb             ; 02002234 8005a0e1
	add      r0, r0, #0x6200000       ; 02002238 620680e2
	bx       lr                       ; 0200223C 1eff2fe1
.loc_02002240:
	tst      r1, #0x80                ; 02002240 800011e3
	lslne    r0, r0, #0xe             ; 02002244 0007a011
	lsleq    r0, r0, #0xb             ; 02002248 8005a001
	add      r0, r0, #0x6200000       ; 0200224C 620680e2
	bx       lr                       ; 02002250 1eff2fe1
.loc_02002254:
	mov      r0, #0                   ; 02002254 0000a0e3
	bx       lr                       ; 02002258 1eff2fe1
.loc_0200225C:
	mov      r0, #0                   ; 0200225C 0000a0e3
	bx       lr                       ; 02002260 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001000          ; 02002264


Display_02002268::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x02002268, 0x34 bytes, class: display
; called from 3 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x28]          ; 02002268 28109fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, #0x4000000           ; 0200226C 0103a0e3
	ldrh     r1, [r1]                 ; 02002270 b010d1e1
	ldr      r0, [r0]                 ; 02002274 000090e5
	and      r0, r0, #0x7000000       ; 02002278 070400e2
	lsr      r0, r0, #0x18            ; 0200227C 200ca0e1
	and      r1, r1, #0x3c            ; 02002280 3c1001e2
	lsl      r0, r0, #0x10            ; 02002284 0008a0e1
	asr      r1, r1, #2               ; 02002288 4111a0e1
	add      r0, r0, #0x6000000       ; 0200228C 060480e2
	add      r0, r0, r1, lsl #14      ; 02002290 010780e0
	bx       lr                       ; 02002294 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000008          ; 02002298


Display_0200229C::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0200229C, 0x20 bytes, class: display
; called from 2 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #0x14]          ; 0200229C 14009fe5
	ldrh     r0, [r0]                 ; 020022A0 b000d0e1
	and      r0, r0, #0x3c            ; 020022A4 3c0000e2
	asr      r0, r0, #2               ; 020022A8 4001a0e1
	lsl      r0, r0, #0xe             ; 020022AC 0007a0e1
	add      r0, r0, #0x6200000       ; 020022B0 620680e2
	bx       lr                       ; 020022B4 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001008          ; 020022B8


Display_020022BC::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x020022BC, 0x34 bytes, class: display
; called from 2 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [pc, #0x28]          ; 020022BC 28109fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, #0x4000000           ; 020022C0 0103a0e3
	ldrh     r1, [r1]                 ; 020022C4 b010d1e1
	ldr      r0, [r0]                 ; 020022C8 000090e5
	and      r0, r0, #0x7000000       ; 020022CC 070400e2
	lsr      r0, r0, #0x18            ; 020022D0 200ca0e1
	and      r1, r1, #0x3c            ; 020022D4 3c1001e2
	lsl      r0, r0, #0x10            ; 020022D8 0008a0e1
	asr      r1, r1, #2               ; 020022DC 4111a0e1
	add      r0, r0, #0x6000000       ; 020022E0 060480e2
	add      r0, r0, r1, lsl #14      ; 020022E4 010780e0
	bx       lr                       ; 020022E8 1eff2fe1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400000A          ; 020022EC


Display_020022F0::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x020022F0, 0x20 bytes, class: display
; called from 2 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r0, [pc, #0x14]          ; 020022F0 14009fe5
	ldrh     r0, [r0]                 ; 020022F4 b000d0e1
	and      r0, r0, #0x3c            ; 020022F8 3c0000e2
	asr      r0, r0, #2               ; 020022FC 4001a0e1
	lsl      r0, r0, #0xe             ; 02002300 0007a0e1
	add      r0, r0, #0x6200000       ; 02002304 620680e2
	bx       lr                       ; 02002308 1eff2fe1
	; HW: Engine B display regs
	.word    0x0400100A          ; 0200230C


Display_02002310::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x02002310, 0x50 bytes, class: display
; called from 2 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r1, #0x4000000           ; 02002310 0113a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [r1]                 ; 02002314 000091e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r2, [r1, #0xc]           ; 02002318 bc20d1e1
	and      r0, r0, #7               ; 0200231C 070000e2
	cmp      r0, #5                   ; 02002320 050050e3
	blt      .loc_02002330            ; 02002324 010000ba
	tst      r2, #0x80                ; 02002328 800012e3
	bne      .loc_02002358            ; 0200232C 0900001a
.loc_02002330:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, #0x4000000           ; 02002330 0103a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [r0]                 ; 02002334 001090e5
	and      r0, r2, #0x3c            ; 02002338 3c0002e2
	and      r1, r1, #0x7000000       ; 0200233C 071401e2
	lsr      r1, r1, #0x18            ; 02002340 211ca0e1
	lsl      r1, r1, #0x10            ; 02002344 0118a0e1
	add      r1, r1, #0x6000000       ; 02002348 061481e2
	lsr      r0, r0, #2               ; 0200234C 2001a0e1
	add      r0, r1, r0, lsl #14      ; 02002350 000781e0
	bx       lr                       ; 02002354 1eff2fe1
.loc_02002358:
	mov      r0, #0                   ; 02002358 0000a0e3
	bx       lr                       ; 0200235C 1eff2fe1


Display_02002360::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x02002360, 0x40 bytes, class: display
; called from 2 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r1, [pc, #0x34]          ; 02002360 34109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 02002364 000091e5
	ldrh     r1, [r1, #0xc]           ; 02002368 bc10d1e1
	and      r0, r0, #7               ; 0200236C 070000e2
	cmp      r0, #5                   ; 02002370 050050e3
	blt      .loc_02002380            ; 02002374 010000ba
	tst      r1, #0x80                ; 02002378 800011e3
	bne      .loc_02002394            ; 0200237C 0400001a
.loc_02002380:
	and      r0, r1, #0x3c            ; 02002380 3c0001e2
	lsr      r0, r0, #2               ; 02002384 2001a0e1
	lsl      r0, r0, #0xe             ; 02002388 0007a0e1
	add      r0, r0, #0x6200000       ; 0200238C 620680e2
	bx       lr                       ; 02002390 1eff2fe1
.loc_02002394:
	mov      r0, #0                   ; 02002394 0000a0e3
	bx       lr                       ; 02002398 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001000          ; 0200239C


Display_020023A0::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
; Leaf function (calls nothing)
; arm at 0x020023A0, 0x58 bytes, class: display
; called from 2 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r1, #0x4000000           ; 020023A0 0113a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [r1]                 ; 020023A4 000091e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r2, [r1, #0xe]           ; 020023A8 be20d1e1
	and      r0, r0, #7               ; 020023AC 070000e2
	cmp      r0, #3                   ; 020023B0 030050e3
	blt      .loc_020023C8            ; 020023B4 030000ba
	cmp      r0, #6                   ; 020023B8 060050e3
	bge      .loc_020023F0            ; 020023BC 0b0000aa
	tst      r2, #0x80                ; 020023C0 800012e3
	bne      .loc_020023F0            ; 020023C4 0900001a
.loc_020023C8:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, #0x4000000           ; 020023C8 0103a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r1, [r0]                 ; 020023CC 001090e5
	and      r0, r2, #0x3c            ; 020023D0 3c0002e2
	and      r1, r1, #0x7000000       ; 020023D4 071401e2
	lsr      r1, r1, #0x18            ; 020023D8 211ca0e1
	lsl      r1, r1, #0x10            ; 020023DC 0118a0e1
	add      r1, r1, #0x6000000       ; 020023E0 061481e2
	lsr      r0, r0, #2               ; 020023E4 2001a0e1
	add      r0, r1, r0, lsl #14      ; 020023E8 000781e0
	bx       lr                       ; 020023EC 1eff2fe1
.loc_020023F0:
	mov      r0, #0                   ; 020023F0 0000a0e3
	bx       lr                       ; 020023F4 1eff2fe1


Display_020023F8::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x020023F8, 0x48 bytes, class: display
; called from 2 known site(s)
	.arm
	; HW: Engine B display regs
	ldr      r1, [pc, #0x3c]          ; 020023F8 3c109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 020023FC 000091e5
	ldrh     r1, [r1, #0xe]           ; 02002400 be10d1e1
	and      r0, r0, #7               ; 02002404 070000e2
	cmp      r0, #3                   ; 02002408 030050e3
	blt      .loc_02002420            ; 0200240C 030000ba
	cmp      r0, #6                   ; 02002410 060050e3
	bge      .loc_02002434            ; 02002414 060000aa
	tst      r1, #0x80                ; 02002418 800011e3
	bne      .loc_02002434            ; 0200241C 0400001a
.loc_02002420:
	and      r0, r1, #0x3c            ; 02002420 3c0001e2
	lsr      r0, r0, #2               ; 02002424 2001a0e1
	lsl      r0, r0, #0xe             ; 02002428 0007a0e1
	add      r0, r0, #0x6200000       ; 0200242C 620680e2
	bx       lr                       ; 02002430 1eff2fe1
.loc_02002434:
	mov      r0, #0                   ; 02002434 0000a0e3
	bx       lr                       ; 02002438 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001000          ; 0200243C

