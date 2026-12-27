; display/display_02380000.s  0x02380000-0x02380658  (display)
; Display engine (2D engine A/B) control: DISPCNT, backgrounds, windows, blending. Categories are heuristic.

	.text


Arm7Entry::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs
; Contains a loop
; arm at 0x02380000, 0x100 bytes, class: display
; calls: Memcpy_02380100, OsDetectMemoryConfig
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 02380000 01c3a0e3
	; HW: IME/IE/IF interrupt regs
	str      ip, [ip, #0x208]         ; 02380004 08c28ce5
	; func pointer
	ldr      r1, [pc, #0xbc]          ; 02380008 bc109fe5
	mov      r0, #0x3800000           ; 0238000C 0e05a0e3
	cmp      r0, r1                   ; 02380010 010050e1
	movpl    r1, r0                   ; 02380014 0010a051
	ldr      r2, [pc, #0xb0]          ; 02380018 b0209fe5
	mov      r0, #0                   ; 0238001C 0000a0e3
.loc_02380020:
	cmp      r1, r2                   ; 02380020 020051e1
	stmlt    r1!, {r0}                ; 02380024 0100a1b8
	blt      .loc_02380020            ; 02380028 fcffffba
	mov      r0, #0x13                ; 0238002C 1300a0e3
	msr      cpsr_c, r0               ; 02380030 00f021e1
	ldr      sp, [pc, #0x98]          ; 02380034 98d09fe5
	mov      r0, #0x12                ; 02380038 1200a0e3
	msr      cpsr_c, r0               ; 0238003C 00f021e1
	ldr      r0, [pc, #0x90]          ; 02380040 90009fe5
	mov      sp, r0                   ; 02380044 00d0a0e1
	ldr      r1, [pc, #0x8c]          ; 02380048 8c109fe5
	sub      r1, r0, r1               ; 0238004C 011040e0
	mov      r0, #0x1f                ; 02380050 1f00a0e3
	msr      cpsr_fsxc, r0            ; 02380054 00f02fe1
	sub      sp, r1, #4               ; 02380058 04d041e2
	ldr      r0, [pc, #0x7c]          ; 0238005C 7c009fe5
	ldr      r1, [pc, #0x7c]          ; 02380060 7c109fe5
	add      r2, r1, #0x160           ; 02380064 162e81e2
.loc_02380068:
	ldr      r3, [r0], #4             ; 02380068 043090e4
	str      r3, [r1], #4             ; 0238006C 043081e4
	cmp      r1, r2                   ; 02380070 020051e1
	bmi      .loc_02380068            ; 02380074 fbffff4a
	ldr      r0, [pc, #0x68]          ; 02380078 68009fe5
	add      r2, r1, #0x20            ; 0238007C 202081e2
.loc_02380080:
	ldr      r3, [r0], #4             ; 02380080 043090e4
	str      r3, [r1], #4             ; 02380084 043081e4
	cmp      r1, r2                   ; 02380088 020051e1
	bmi      .loc_02380080            ; 0238008C fbffff4a
	bl       Memcpy_02380100          ; 02380090 1a0000eb
	; ptr 0x023802AC
	ldr      r0, [pc, #0x50]          ; 02380094 50009fe5
	ldr      r1, [r0, #0xc]           ; 02380098 0c1090e5
	ldr      r2, [r0, #0x10]          ; 0238009C 102090e5
	mov      r0, #0                   ; 023800A0 0000a0e3
.loc_023800A4:
	cmp      r1, r2                   ; 023800A4 020051e1
	strlo    r0, [r1], #4             ; 023800A8 04008134
	blo      .loc_023800A4            ; 023800AC fcffff3a
	bl       OsDetectMemoryConfig     ; 023800B0 290000eb
	ldr      r1, [pc, #0x34]          ; 023800B4 34109fe5
	ldr      r0, [pc, #0x34]          ; 023800B8 34009fe5
	str      r0, [r1]                 ; 023800BC 000081e5
	ldr      r1, [pc, #0x30]          ; 023800C0 30109fe5
	ldr      lr, [pc, #0x30]          ; 023800C4 30e09fe5
	bx       r1                       ; 023800C8 11ff2fe1
	; func pointer -> Arm7Main
	.word    0x023802E4          ; 023800CC
	.word    0x0380FF00          ; 023800D0
	.word    0x0380FFC0          ; 023800D4
	.word    0x0380FF80          ; 023800D8
	.word    0x00000400          ; 023800DC
	.word    0x023FE940          ; 023800E0
	.word    0x02FFFA80          ; 023800E4
	.word    0x023FE904          ; 023800E8
	.word    0x023802AC          ; 023800EC
	.word    0x0380FFFC          ; 023800F0
	.word    0x037FB94C          ; 023800F4
	.word    0x037F8000          ; 023800F8
	.word    0x00000000          ; 023800FC


Memcpy_02380100::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02380100, 0x5C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	; ptr 0x023802AC
	ldr      r0, [pc, #0x4c]          ; 02380100 4c009fe5
	ldr      r1, [r0]                 ; 02380104 001090e5
	ldr      r2, [r0, #4]             ; 02380108 042090e5
	ldr      r3, [r0, #8]             ; 0238010C 083090e5
.loc_02380110:
	cmp      r1, r2                   ; 02380110 020051e1
	beq      .loc_02380150            ; 02380114 0d00000a
	ldr      r4, [r1], #4             ; 02380118 044091e4
	ldr      r5, [r1], #4             ; 0238011C 045091e4
	add      r6, r4, r5               ; 02380120 056084e0
.loc_02380124:
	cmp      r4, r6                   ; 02380124 060054e1
	ldrmi    r7, [r3], #4             ; 02380128 04709344
	strmi    r7, [r4], #4             ; 0238012C 04708444
	bmi      .loc_02380124            ; 02380130 fbffff4a
	ldr      r5, [r1], #4             ; 02380134 045091e4
	add      r6, r4, r5               ; 02380138 056084e0
	mov      r7, #0                   ; 0238013C 0070a0e3
.loc_02380140:
	cmp      r4, r6                   ; 02380140 060054e1
	strlo    r7, [r4], #4             ; 02380144 04708434
	blo      .loc_02380140            ; 02380148 fcffff3a
	beq      .loc_02380110            ; 0238014C efffff0a
.loc_02380150:
	b        .loc_02380158            ; 02380150 000000ea
	.word    0x023802AC          ; 02380154
.loc_02380158:
	bx       lr                       ; 02380158 1eff2fe1


OsDetectMemoryConfig::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238015C, 0x14C bytes
; called from 1 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 0238015C 00402de9
	ldr      r2, [pc, #0x11c]         ; 02380160 1c219fe5
	ldr      r0, [r2]                 ; 02380164 000092e5
	tst      r0, #0x80000000          ; 02380168 020110e3
	beq      .loc_0238019C            ; 0238016C 0a00000a
	ldr      r2, [pc, #0x110]         ; 02380170 10219fe5
	ldr      r3, [pc, #0x110]         ; 02380174 10319fe5
	ldrh     r0, [r3]                 ; 02380178 b000d3e1
	strh     r0, [r2, #8]             ; 0238017C b800c2e1
	ldr      r3, [pc, #0x108]         ; 02380180 08319fe5
	ldrb     r0, [r3]                 ; 02380184 0000d3e5
	ldr      r3, [pc, #0x104]         ; 02380188 04319fe5
	ldrh     r1, [r3]                 ; 0238018C b010d3e1
	and      r1, r1, #0x80            ; 02380190 801001e2
	orr      r0, r0, r1, lsr #1       ; 02380194 a10080e1
	strb     r0, [r2, #9]             ; 02380198 0900c2e5
.loc_0238019C:
	ldr      r2, [pc, #0xe4]          ; 0238019C e4209fe5
	ldr      r3, [pc, #0xf0]          ; 023801A0 f0309fe5
	ldr      r0, [r2, #4]             ; 023801A4 040092e5
	str      r0, [r3]                 ; 023801A8 000083e5
	ldrh     r0, [r2, #8]             ; 023801AC b800d2e1
	strh     r0, [r3, #4]             ; 023801B0 b400c3e1
	mov      r1, #0                   ; 023801B4 0010a0e3
	ldr      r2, [pc, #0xdc]          ; 023801B8 dc209fe5
	sub      r3, r2, #0x400000        ; 023801BC 013542e2
.loc_023801C0:
	strh     r1, [r2]                 ; 023801C0 b010c2e1
	ldrh     ip, [r3]                 ; 023801C4 b0c0d3e1
	cmp      r1, ip                   ; 023801C8 0c0051e1
	bne      .loc_023801E4            ; 023801CC 0400001a
	add      r1, r1, #1               ; 023801D0 011081e2
	cmp      r1, #2                   ; 023801D4 020051e3
	bne      .loc_023801C0            ; 023801D8 f8ffff1a
	mov      r0, #1                   ; 023801DC 0100a0e3
	b        .loc_0238025C            ; 023801E0 1d0000ea
.loc_023801E4:
	mov      r1, #0                   ; 023801E4 0010a0e3
	sub      r3, r3, #0x400000        ; 023801E8 013543e2
.loc_023801EC:
	strh     r1, [r2]                 ; 023801EC b010c2e1
	ldr      ip, [r3]                 ; 023801F0 00c093e5
	cmp      r1, ip                   ; 023801F4 0c0051e1
	bne      .loc_02380210            ; 023801F8 0400001a
	add      r1, r1, #1               ; 023801FC 011081e2
	cmp      r1, #2                   ; 02380200 020051e3
	bne      .loc_023801EC            ; 02380204 f8ffff1a
	mov      r0, #2                   ; 02380208 0200a0e3
	b        .loc_0238025C            ; 0238020C 120000ea
.loc_02380210:
	add      r3, r2, #0xb000000       ; 02380210 0b3482e2
	mov      r0, #4                   ; 02380214 0400a0e3
	ldrb     r2, [r3]                 ; 02380218 0020d3e5
	mov      r1, #0x55                ; 0238021C 5510a0e3
	strb     r1, [r3]                 ; 02380220 0010c3e5
	ldr      ip, [pc, #0x74]          ; 02380224 74c09fe5
.loc_02380228:
	subs     ip, ip, #4               ; 02380228 04c05ce2
	bhs      .loc_02380228            ; 0238022C fdffff2a
	ldrb     r1, [r3]                 ; 02380230 0010d3e5
	cmp      r1, #0x55                ; 02380234 550051e3
	bne      .loc_0238025C            ; 02380238 0700001a
	mov      r1, #0xaa                ; 0238023C aa10a0e3
	strb     r1, [r3]                 ; 02380240 0010c3e5
	ldr      ip, [pc, #0x54]          ; 02380244 54c09fe5
.loc_02380248:
	subs     ip, ip, #4               ; 02380248 04c05ce2
	bhs      .loc_02380248            ; 0238024C fdffff2a
	ldrb     r1, [r3]                 ; 02380250 0010d3e5
	cmp      r1, #0xaa                ; 02380254 aa0051e3
	moveq    r0, #8                   ; 02380258 0800a003
.loc_0238025C:
	strb     r2, [r3]                 ; 0238025C 0020c3e5
	ldr      r3, [pc, #0x3c]          ; 02380260 3c309fe5
	ldrh     r1, [r3]                 ; 02380264 b010d3e1
	and      r1, r1, #0xa000          ; 02380268 0a1a01e2
	cmp      r1, #0x8000              ; 0238026C 020951e3
	orreq    r0, r0, #0x8000          ; 02380270 02098003
	ldr      r2, [pc, #0x20]          ; 02380274 20209fe5
	strh     r0, [r2]                 ; 02380278 b000c2e1
	ldm      sp!, {lr}                ; 0238027C 0040bde8
	bx       lr                       ; 02380280 1eff2fe1
	.word    0x04004008          ; 02380284
	.word    0x0380FFC0          ; 02380288
	.word    0x04004024          ; 0238028C
	.word    0x04004006          ; 02380290
	.word    0x04004004          ; 02380294
	.word    0x02FFFDF0          ; 02380298
	.word    0x02FFFFFA          ; 0238029C
	.word    0x00000D18          ; 023802A0
	.word    0x04004700          ; 023802A4


Thunk_023802A8::
; Thunk/veneer: forwards control to another routine
; arm at 0x023802A8, 0x3C bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 023802A8 1eff2fe1
	.word    0x023A6358          ; 023802AC
	.word    0x023A6370          ; 023802B0
	; func pointer -> Arm7Main
	.word    0x023802E4          ; 023802B4
	; func pointer -> Arm7Main
	.word    0x023802E4          ; 023802B8
	; func pointer -> Arm7Main
	.word    0x023802E4          ; 023802BC
	.word    0x00000000          ; 023802C0
	.word    0x00000000          ; 023802C4
	.word    0x00000000          ; 023802C8
	.word    0x00000000          ; 023802CC
	.word    0x00000700          ; 023802D0
	.word    0x00000001          ; 023802D4
	.word    0xDEC08133          ; 023802D8
	.word    0x3381C0DE          ; 023802DC
	.word    0x00000000          ; 023802E0


Arm7Main::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs
; Contains a loop
; arm at 0x023802E4, 0x374 bytes, class: display
; calls: Arm7Sub_02385344, Sub_02384778, FirmwareRead, Arm7Sub_02380658, Memcpy_02386A64, Memset_02386A50, Arm7Sub_02386B5C, Arm7Sub_0238FCBC ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 023802E4 f84f2de9
	sub      sp, sp, #0x210           ; 023802E8 21de4de2
	ldr      fp, [pc, #0x350]         ; 023802EC 50b39fe5
	mov      r5, #1                   ; 023802F0 0150a0e3
	add      r6, sp, #0x10            ; 023802F4 10608de2
	mov      r8, #0                   ; 023802F8 0080a0e3
	bl       Arm7Sub_02385344         ; 023802FC 101400eb
	bl       Sub_02384778             ; 02380300 1c1100eb
	add      r2, sp, #4               ; 02380304 04208de2
	mov      r0, #0x20                ; 02380308 2000a0e3
	mov      r1, #2                   ; 0238030C 0210a0e3
	bl       FirmwareRead             ; 02380310 c22f00eb
	ldr      r0, [sp, #4]             ; 02380314 04009de5
	mov      r4, #0x100               ; 02380318 014ca0e3
	lsl      r0, r0, #3               ; 0238031C 8001a0e1
	str      r0, [sp, #4]             ; 02380320 04008de5
	mov      r1, r4                   ; 02380324 0410a0e1
	add      r2, sp, #0x10            ; 02380328 10208de2
	bl       FirmwareRead             ; 0238032C bb2f00eb
	ldr      r0, [sp, #4]             ; 02380330 04009de5
	mov      r1, r4                   ; 02380334 0410a0e1
	add      r2, sp, #0x110           ; 02380338 112e8de2
	add      r0, r0, #0x100           ; 0238033C 010c80e2
	bl       FirmwareRead             ; 02380340 b62f00eb
	mov      r0, #0x1d                ; 02380344 1d00a0e3
	mov      r1, r5                   ; 02380348 0510a0e1
	add      r2, sp, #0               ; 0238034C 00208de2
	mov      r7, r5                   ; 02380350 0570a0e1
	bl       FirmwareRead             ; 02380354 b12f00eb
	ldrb     r0, [sp]                 ; 02380358 0000dde5
	cmp      r0, #0xff                ; 0238035C ff0050e3
	moveq    r7, r8                   ; 02380360 0870a001
	beq      .loc_02380370            ; 02380364 0100000a
	tst      r0, #0x50                ; 02380368 500010e3
	moveq    r7, r8                   ; 0238036C 0870a001
.loc_02380370:
	mov      r4, r8                   ; 02380370 0840a0e1
	cmp      r7, #0                   ; 02380374 000057e3
	mov      sb, #0                   ; 02380378 0090a0e3
	beq      .loc_02380434            ; 0238037C 2c00000a
	ldr      r0, [pc, #0x2c0]         ; 02380380 c0029fe5
	ldrb     r0, [r0]                 ; 02380384 0000d0e5
	cmp      r0, #0x80                ; 02380388 800050e3
	orreq    sb, sb, #0x40            ; 0238038C 40908903
	beq      .loc_0238039C            ; 02380390 0100000a
	cmp      r0, #0x40                ; 02380394 400050e3
	orreq    sb, sb, #0x80            ; 02380398 80908903
.loc_0238039C:
	mov      r7, #0                   ; 0238039C 0070a0e3
.loc_023803A0:
	ldr      r0, [pc, #0x2a4]         ; 023803A0 a4029fe5
	add      sl, r6, r7, lsl #8       ; 023803A4 07a486e0
	mov      r1, sl                   ; 023803A8 0a10a0e1
	mov      r2, #0x70                ; 023803AC 7020a0e3
	bl       Arm7Sub_02380658         ; 023803B0 a80000eb
	mov      r2, sl                   ; 023803B4 0a20a0e1
	ldrh     r1, [r2, #0x72]          ; 023803B8 b217d2e1
	cmp      r0, r1                   ; 023803BC 010050e1
	bne      .loc_0238041C            ; 023803C0 1500001a
	ldrh     r0, [r2, #0x70]          ; 023803C4 b007d2e1
	cmp      r0, #0x80                ; 023803C8 800050e3
	bhs      .loc_0238041C            ; 023803CC 1200002a
	ldr      r0, [pc, #0x274]         ; 023803D0 74029fe5
	add      r1, sl, #0x74            ; 023803D4 74108ae2
	mov      r2, #0x8a                ; 023803D8 8a20a0e3
	bl       Arm7Sub_02380658         ; 023803DC 9d0000eb
	mov      r2, sl                   ; 023803E0 0a20a0e1
	ldrh     r1, [r2, #0xfe]          ; 023803E4 be1fd2e1
	cmp      r0, r1                   ; 023803E8 010050e1
	bne      .loc_0238041C            ; 023803EC 0a00001a
	ldrh     r1, [r2, #0x76]          ; 023803F0 b617d2e1
	ldrb     r0, [r2, #0x75]          ; 023803F4 7500d2e5
	tst      r1, r5, lsl r0           ; 023803F8 150011e1
	beq      .loc_0238041C            ; 023803FC 0600000a
	tst      sb, r1                   ; 02380400 010019e1
	ldrhne   r1, [sl, #0x64]          ; 02380404 b416da11
	andne    r0, r0, #7               ; 02380408 07000012
	bicne    r1, r1, #7               ; 0238040C 0710c113
	orrne    r0, r1, r0               ; 02380410 00008111
	strhne   r0, [sl, #0x64]          ; 02380414 b406ca11
	orr      r8, r8, r5, lsl r7       ; 02380418 158788e1
.loc_0238041C:
	add      r0, r7, #1               ; 0238041C 010087e2
	lsl      r0, r0, #0x10            ; 02380420 0008a0e1
	lsr      r7, r0, #0x10            ; 02380424 2078a0e1
	cmp      r7, #2                   ; 02380428 020057e3
	blo      .loc_023803A0            ; 0238042C dbffff3a
	b        .loc_0238047C            ; 02380430 110000ea
.loc_02380434:
	ldr      r7, [pc, #0x210]         ; 02380434 10729fe5
	mov      sl, #0x70                ; 02380438 70a0a0e3
.loc_0238043C:
	mov      r0, r7                   ; 0238043C 0700a0e1
	mov      r2, sl                   ; 02380440 0a20a0e1
	add      r1, r6, sb, lsl #8       ; 02380444 091486e0
	bl       Arm7Sub_02380658         ; 02380448 820000eb
	add      r2, r6, sb, lsl #8       ; 0238044C 092486e0
	ldrh     r1, [r2, #0x72]          ; 02380450 b217d2e1
	cmp      r0, r1                   ; 02380454 010050e1
	bne      .loc_02380468            ; 02380458 0200001a
	ldrh     r0, [r2, #0x70]          ; 0238045C b007d2e1
	cmp      r0, #0x80                ; 02380460 800050e3
	orrlo    r8, r8, r5, lsl sb       ; 02380464 15898831
.loc_02380468:
	add      r0, sb, #1               ; 02380468 010089e2
	lsl      r0, r0, #0x10            ; 0238046C 0008a0e1
	lsr      sb, r0, #0x10            ; 02380470 2098a0e1
	cmp      sb, #2                   ; 02380474 020059e3
	blo      .loc_0238043C            ; 02380478 efffff3a
.loc_0238047C:
	cmp      r8, #1                   ; 0238047C 010058e3
	cmpne    r8, #2                   ; 02380480 02005813
	beq      .loc_023804B8            ; 02380484 0b00000a
	cmp      r8, #3                   ; 02380488 030058e3
	bne      .loc_023804B4            ; 0238048C 0800001a
	ldrh     r1, [sp, #0x80]          ; 02380490 b018dde1
	add      r0, sp, #0x100           ; 02380494 010c8de2
	add      r1, r1, #1               ; 02380498 011081e2
	ldrh     r0, [r0, #0x80]          ; 0238049C b008d0e1
	and      r1, r1, #0x7f            ; 023804A0 7f1001e2
	cmp      r1, r0                   ; 023804A4 000051e1
	moveq    r8, #2                   ; 023804A8 0280a003
	movne    r8, #1                   ; 023804AC 0180a013
	b        .loc_023804B8            ; 023804B0 000000ea
.loc_023804B4:
	mov      r8, #0                   ; 023804B4 0080a0e3
.loc_023804B8:
	cmp      r8, #0                   ; 023804B8 000058e3
	beq      .loc_02380548            ; 023804BC 2100000a
	mvn      r0, #0xd5                ; 023804C0 d500e0e3
	add      r0, sp, r0               ; 023804C4 00008de0
	ldrb     r0, [r0, r8, lsl #8]     ; 023804C8 0804d0e7
	cmp      r0, #0xa                 ; 023804CC 0a0050e3
	bhs      .loc_023804F8            ; 023804D0 0800002a
	mov      r2, #0xa                 ; 023804D4 0a20a0e3
	add      r1, r6, r8, lsl #8       ; 023804D8 081486e0
	b        .loc_023804EC            ; 023804DC 020000ea
.loc_023804E0:
	add      r0, r1, r2, lsl #1       ; 023804E0 820081e0
	strh     r4, [r0, #-0xfc]         ; 023804E4 bc4f40e1
	sub      r2, r2, #1               ; 023804E8 012042e2
.loc_023804EC:
	ldrb     r0, [r1, #-0xe6]         ; 023804EC e60051e5
	cmp      r2, r0                   ; 023804F0 000052e1
	bgt      .loc_023804E0            ; 023804F4 f9ffffca
.loc_023804F8:
	mvn      r0, #0x9f                ; 023804F8 9f00e0e3
	add      r0, sp, r0               ; 023804FC 00008de0
	ldrb     r0, [r0, r8, lsl #8]     ; 02380500 0804d0e7
	cmp      r0, #0x1a                ; 02380504 1a0050e3
	bhs      .loc_02380530            ; 02380508 0800002a
	mov      r2, #0x1a                ; 0238050C 1a20a0e3
	add      r1, r6, r8, lsl #8       ; 02380510 081486e0
	b        .loc_02380524            ; 02380514 020000ea
.loc_02380518:
	add      r0, r1, r2, lsl #1       ; 02380518 820081e0
	strh     r4, [r0, #-0xe6]         ; 0238051C b64e40e1
	sub      r2, r2, #1               ; 02380520 012042e2
.loc_02380524:
	ldrb     r0, [r1, #-0xb0]         ; 02380524 b00051e5
	cmp      r2, r0                   ; 02380528 000052e1
	bgt      .loc_02380518            ; 0238052C f9ffffca
.loc_02380530:
	ldr      r1, [pc, #0x10c]         ; 02380530 0c119fe5
	sub      r0, r8, #1               ; 02380534 010048e2
	add      r0, r6, r0, lsl #8       ; 02380538 000486e0
	mov      r2, #0x74                ; 0238053C 7420a0e3
	bl       Memcpy_02386A64          ; 02380540 471900eb
	b        .loc_02380558            ; 02380544 030000ea
.loc_02380548:
	ldr      r1, [pc, #0xf4]          ; 02380548 f4109fe5
	mov      r0, #0                   ; 0238054C 0000a0e3
	mov      r2, #0x74                ; 02380550 7420a0e3
	bl       Memset_02386A50          ; 02380554 3d1900eb
.loc_02380558:
	add      r6, sp, #8               ; 02380558 08608de2
	mov      r7, #6                   ; 0238055C 0670a0e3
	mov      r1, r7                   ; 02380560 0710a0e1
	mov      r2, r6                   ; 02380564 0620a0e1
	mov      r0, #0x36                ; 02380568 3600a0e3
	bl       FirmwareRead             ; 0238056C 2b2f00eb
	mov      r0, r6                   ; 02380570 0600a0e1
	mov      r2, r7                   ; 02380574 0720a0e1
	add      r1, fp, #0x74            ; 02380578 74108be2
	bl       Arm7Sub_02386B5C         ; 0238057C 761900eb
	add      r2, sp, #2               ; 02380580 02208de2
	mov      r1, #2                   ; 02380584 0210a0e3
	mov      r0, #0x3c                ; 02380588 3c00a0e3
	bl       FirmwareRead             ; 0238058C 232f00eb
	ldrh     r0, [sp, #2]             ; 02380590 b200dde1
	lsl      r0, r0, #0xf             ; 02380594 8007a0e1
	lsr      r0, r0, #0x10            ; 02380598 2008a0e1
	bl       Arm7Sub_0238FCBC         ; 0238059C c63d00eb
	strh     r0, [fp, #0x7a]          ; 023805A0 ba07cbe1
	bl       Thunk_02386D70           ; 023805A4 f11900eb
	bl       Arm7Sub_02380670         ; 023805A8 300000eb
	mov      r6, r0                   ; 023805AC 0060a0e1
	mov      r0, r7                   ; 023805B0 0700a0e1
	bl       Arm7Sub_023878EC         ; 023805B4 cc1c00eb
	bl       Arm7Sub_02386C94         ; 023805B8 b51900eb
	ldr      r1, [pc, #0x8c]          ; 023805BC 8c109fe5
	mov      r0, r5                   ; 023805C0 0500a0e1
	bl       Memcpy_02383F30          ; 023805C4 590e00eb
	mov      r0, r5                   ; 023805C8 0500a0e1
	bl       IrqEnableMask            ; 023805CC a30e00eb
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	add      r2, r5, #0x4000003       ; 023805D0 c12385e2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r2]                 ; 023805D4 b000d2e1
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [pc, #0x74]          ; 023805D8 74109fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r2]                 ; 023805DC b000d2e1
	orr      r0, r0, #8               ; 023805E0 080080e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r2]                 ; 023805E4 b000c2e1
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [r1]                 ; 023805E8 b000d1e1
	; HW: IME/IE/IF interrupt regs
	strh     r5, [r1]                 ; 023805EC b050c1e1
	bl       Sub_023867CC             ; 023805F0 751800eb
	sub      r0, r5, #2               ; 023805F4 020045e2
	bl       Arm7Sub_0238DEA4         ; 023805F8 293600eb
	mov      r0, #0xf                 ; 023805FC 0f00a0e3
	bl       Arm7Sub_0238DF58         ; 02380600 543600eb
	mov      r0, #0xc                 ; 02380604 0c00a0e3
	bl       #0x13682e4               ; 02380608 359fbfeb
	mov      r0, r6                   ; 0238060C 0600a0e1
	bl       #0x13695a4               ; 02380610 e3a3bfeb
	mov      r0, #2                   ; 02380614 0200a0e3
	bl       Arm7Sub_0238AE28         ; 02380618 022a00eb
.loc_0238061C:
	bl       Thunk_02380664           ; 0238061C 100000eb
	bl       Arm7Sub_02384108         ; 02380620 b80e00eb
	cmp      r0, #0                   ; 02380624 000050e3
	beq      .loc_02380638            ; 02380628 0200000a
	mov      r0, r4                   ; 0238062C 0400a0e1
	bl       Sub_0238F66C             ; 02380630 0d3c00eb
	bl       Arm7Sub_023868A4         ; 02380634 9a1800eb
.loc_02380638:
	bl       Arm7Sub_0238F860         ; 02380638 883c00eb
	bl       Arm7Sub_0238F034         ; 0238063C 7c3a00eb
	b        .loc_0238061C            ; 02380640 f5ffffea
	.word    0x02FFFC80          ; 02380644
	.word    0x02FFFE1D          ; 02380648
	.word    0x0000FFFF          ; 0238064C
	.word    0x037F8448          ; 02380650
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 02380654

