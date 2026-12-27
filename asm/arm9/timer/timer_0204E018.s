; timer/timer_0204E018.s  0x0204E018-0x0204E8FC  (timer)
; Hardware timers. Categories are heuristic.

	.text


Timer_0204E018::
; General logic (not yet identified)
; arm at 0x0204E018, 0x98 bytes, class: timer
; calls: OsDisableIrq, OsRestoreIrq, Timer_0204F624
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204E018 38402de9
	bl       OsDisableIrq             ; 0204E01C b4e4feeb
	ldr      r1, [pc, #0x84]          ; 0204E020 84109fe5
	mov      r4, r0                   ; 0204E024 0040a0e1
	ldr      r1, [r1, #4]             ; 0204E028 041091e5
	cmp      r1, #0                   ; 0204E02C 000051e3
	bne      .loc_0204E040            ; 0204E030 0200001a
	bl       OsRestoreIrq             ; 0204E034 b3e4feeb
	mov      r0, #1                   ; 0204E038 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0204E03C 3880bde8
.loc_0204E040:
	add      r1, r1, #0x1000          ; 0204E040 011a81e2
	ldrb     r2, [r1, #0x2de]         ; 0204E044 de22d1e5
	cmp      r2, #1                   ; 0204E048 010052e3
	beq      .loc_0204E06C            ; 0204E04C 0600000a
	cmp      r2, #3                   ; 0204E050 030052e3
	beq      .loc_0204E084            ; 0204E054 0a00000a
	cmp      r2, #4                   ; 0204E058 040052e3
	bne      .loc_0204E078            ; 0204E05C 0500001a
	bl       OsRestoreIrq             ; 0204E060 a8e4feeb
	mov      r0, #2                   ; 0204E064 0200a0e3
	pop      {r3, r4, r5, pc}         ; 0204E068 3880bde8
.loc_0204E06C:
	bl       OsRestoreIrq             ; 0204E06C a5e4feeb
	mov      r0, #0                   ; 0204E070 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0204E074 3880bde8
.loc_0204E078:
	bl       OsRestoreIrq             ; 0204E078 a2e4feeb
	mov      r0, #1                   ; 0204E07C 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0204E080 3880bde8
.loc_0204E084:
	ldrb     r0, [r1, #0x2df]         ; 0204E084 df02d1e5
	cmp      r0, #1                   ; 0204E088 010050e3
	movne    r5, #7                   ; 0204E08C 0750a013
	bne      .loc_0204E09C            ; 0204E090 0100001a
	bl       Timer_0204F624           ; 0204E094 620500eb
	mov      r5, r0                   ; 0204E098 0050a0e1
.loc_0204E09C:
	mov      r0, r4                   ; 0204E09C 0400a0e1
	bl       OsRestoreIrq             ; 0204E0A0 98e4feeb
	mov      r0, r5                   ; 0204E0A4 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0204E0A8 3880bde8
	.word    0x02164F34          ; 0204E0AC


Timer_0204E0B0::
; General logic (not yet identified)
; arm at 0x0204E0B0, 0x20 bytes, class: timer
; calls: Timer_0204E140, Timer_0204E0D0
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0204E0B0 08402de9
	cmp      r0, #0                   ; 0204E0B4 000050e3
	cmpne    r1, #0                   ; 0204E0B8 00005113
	bne      .loc_0204E0C8            ; 0204E0BC 0100001a
	bl       Timer_0204E140           ; 0204E0C0 1e0000eb
	pop      {r3, pc}                 ; 0204E0C4 0880bde8
.loc_0204E0C8:
	bl       Timer_0204E0D0           ; 0204E0C8 000000eb
	pop      {r3, pc}                 ; 0204E0CC 0880bde8


Timer_0204E0D0::
; General logic (not yet identified)
; arm at 0x0204E0D0, 0x70 bytes, class: timer
; calls: OsDisableIrq, OsRestoreIrq, Sub_0204F690
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0204E0D0 f8402de9
	mov      r7, r0                   ; 0204E0D4 0070a0e1
	mov      r6, r1                   ; 0204E0D8 0160a0e1
	mov      r5, r2                   ; 0204E0DC 0250a0e1
	bl       OsDisableIrq             ; 0204E0E0 83e4feeb
	ldr      r1, [pc, #0x50]          ; 0204E0E4 50109fe5
	mov      r4, r0                   ; 0204E0E8 0040a0e1
	ldr      r1, [r1, #4]             ; 0204E0EC 041091e5
	cmp      r1, #0                   ; 0204E0F0 000051e3
	bne      .loc_0204E104            ; 0204E0F4 0200001a
	bl       OsRestoreIrq             ; 0204E0F8 82e4feeb
	mov      r0, #1                   ; 0204E0FC 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0204E100 f880bde8
.loc_0204E104:
	add      r0, r1, #0x1000          ; 0204E104 010a81e2
	ldrb     r0, [r0, #0x2df]         ; 0204E108 df02d0e5
	cmp      r0, #1                   ; 0204E10C 010050e3
	movne    r5, #7                   ; 0204E110 0750a013
	bne      .loc_0204E12C            ; 0204E114 0400001a
	mov      r0, r7                   ; 0204E118 0700a0e1
	mov      r1, r6                   ; 0204E11C 0610a0e1
	mov      r2, r5                   ; 0204E120 0520a0e1
	bl       Sub_0204F690             ; 0204E124 590500eb
	mov      r5, r0                   ; 0204E128 0050a0e1
.loc_0204E12C:
	mov      r0, r4                   ; 0204E12C 0400a0e1
	bl       OsRestoreIrq             ; 0204E130 74e4feeb
	mov      r0, r5                   ; 0204E134 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0204E138 f880bde8
	.word    0x02164F34          ; 0204E13C


Timer_0204E140::
; General logic (not yet identified)
; arm at 0x0204E140, 0xA0 bytes, class: timer
; calls: OsDisableIrq, OsRestoreIrq, Timer_0204E8FC
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204E140 38402de9
	bl       OsDisableIrq             ; 0204E144 6ae4feeb
	ldr      r5, [pc, #0x8c]          ; 0204E148 8c509fe5
	mov      r4, r0                   ; 0204E14C 0040a0e1
	ldr      r1, [r5, #4]             ; 0204E150 041095e5
	cmp      r1, #0                   ; 0204E154 000051e3
	bne      .loc_0204E168            ; 0204E158 0200001a
	bl       OsRestoreIrq             ; 0204E15C 69e4feeb
	mov      r0, #1                   ; 0204E160 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0204E164 3880bde8
.loc_0204E168:
	add      r1, r1, #0x1000          ; 0204E168 011a81e2
	ldrb     r1, [r1, #0x2de]         ; 0204E16C de12d1e5
	cmp      r1, #3                   ; 0204E170 030051e3
	beq      .loc_0204E1B4            ; 0204E174 0e00000a
	cmp      r1, #6                   ; 0204E178 060051e3
	beq      .loc_0204E18C            ; 0204E17C 0200000a
	cmp      r1, #7                   ; 0204E180 070051e3
	beq      .loc_0204E1A8            ; 0204E184 0700000a
	b        .loc_0204E1C0            ; 0204E188 0c0000ea
.loc_0204E18C:
	mov      r0, #7                   ; 0204E18C 0700a0e3
	bl       Timer_0204E8FC           ; 0204E190 d90100eb
	ldr      r0, [r5, #4]             ; 0204E194 040095e5
	mov      r1, #4                   ; 0204E198 0410a0e3
	add      r0, r0, #0x1200          ; 0204E19C 120c80e2
	strh     r1, [r0, #0xda]          ; 0204E1A0 ba1dc0e1
	b        .loc_0204E1CC            ; 0204E1A4 080000ea
.loc_0204E1A8:
	bl       OsRestoreIrq             ; 0204E1A8 56e4feeb
	mov      r0, #2                   ; 0204E1AC 0200a0e3
	pop      {r3, r4, r5, pc}         ; 0204E1B0 3880bde8
.loc_0204E1B4:
	bl       OsRestoreIrq             ; 0204E1B4 53e4feeb
	mov      r0, #0                   ; 0204E1B8 0000a0e3
	pop      {r3, r4, r5, pc}         ; 0204E1BC 3880bde8
.loc_0204E1C0:
	bl       OsRestoreIrq             ; 0204E1C0 50e4feeb
	mov      r0, #1                   ; 0204E1C4 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0204E1C8 3880bde8
.loc_0204E1CC:
	mov      r0, r4                   ; 0204E1CC 0400a0e1
	bl       OsRestoreIrq             ; 0204E1D0 4ce4feeb
	mov      r0, #3                   ; 0204E1D4 0300a0e3
	pop      {r3, r4, r5, pc}         ; 0204E1D8 3880bde8
	.word    0x02164F34          ; 0204E1DC


Timer_0204E1E0::
; Contains a loop
; arm at 0x0204E1E0, 0x1B0 bytes, class: timer
; calls: OsDisableIrq, Thunk_0204E678, OsRestoreIrq, MiCpuCopy8, MiCpuFill8, Sub_0204E5A0, Sub_0204F798
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0204E1E0 f0412de9
	mov      r8, r0                   ; 0204E1E4 0080a0e1
	mov      r7, r1                   ; 0204E1E8 0170a0e1
	mov      r6, r2                   ; 0204E1EC 0260a0e1
	bl       OsDisableIrq             ; 0204E1F0 3fe4feeb
	mov      r4, r0                   ; 0204E1F4 0040a0e1
	bl       Thunk_0204E678           ; 0204E1F8 1e0100eb
	movs     r5, r0                   ; 0204E1FC 0050b0e1
	bne      .loc_0204E214            ; 0204E200 0300001a
	mov      r0, r4                   ; 0204E204 0400a0e1
	bl       OsRestoreIrq             ; 0204E208 3ee4feeb
	mov      r0, #1                   ; 0204E20C 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0204E210 f081bde8
.loc_0204E214:
	add      r0, r5, #0x1000          ; 0204E214 010a85e2
	ldrb     r0, [r0, #0x2de]         ; 0204E218 de02d0e5
	cmp      r0, #3                   ; 0204E21C 030050e3
	beq      .loc_0204E238            ; 0204E220 0400000a
	cmp      r0, #8                   ; 0204E224 080050e3
	beq      .loc_0204E334            ; 0204E228 4100000a
	cmp      r0, #9                   ; 0204E22C 090050e3
	beq      .loc_0204E344            ; 0204E230 4300000a
	b        .loc_0204E354            ; 0204E234 460000ea
.loc_0204E238:
	cmp      r8, #0                   ; 0204E238 000058e3
	bne      .loc_0204E250            ; 0204E23C 0300001a
	mov      r0, r4                   ; 0204E240 0400a0e1
	bl       OsRestoreIrq             ; 0204E244 2fe4feeb
	mov      r0, #1                   ; 0204E248 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0204E24C f081bde8
.loc_0204E250:
	ldrh     r0, [r8, #0x3c]          ; 0204E250 bc03d8e1
	cmp      r0, #0                   ; 0204E254 000050e3
	beq      .loc_0204E26C            ; 0204E258 0300000a
	mov      r0, r4                   ; 0204E25C 0400a0e1
	bl       OsRestoreIrq             ; 0204E260 28e4feeb
	mov      r0, #1                   ; 0204E264 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0204E268 f081bde8
.loc_0204E26C:
	cmp      r7, #0                   ; 0204E26C 000057e3
	beq      .loc_0204E304            ; 0204E270 2300000a
	ldrb     r1, [r7]                 ; 0204E274 0010d7e5
	cmp      r1, #3                   ; 0204E278 030051e3
	bhi      .loc_0204E28C            ; 0204E27C 0200008a
	ldrb     r0, [r7, #1]             ; 0204E280 0100d7e5
	cmp      r0, #4                   ; 0204E284 040050e3
	bhs      .loc_0204E29C            ; 0204E288 0300002a
.loc_0204E28C:
	add      r3, r5, #0x1000          ; 0204E28C 013a85e2
	ldrb     r0, [r3, #0x291]         ; 0204E290 9102d3e5
	cmp      r0, #0x40                ; 0204E294 400050e3
	bls      .loc_0204E2AC            ; 0204E298 0300009a
.loc_0204E29C:
	mov      r0, r4                   ; 0204E29C 0400a0e1
	bl       OsRestoreIrq             ; 0204E2A0 18e4feeb
	mov      r0, #1                   ; 0204E2A4 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0204E2A8 f081bde8
.loc_0204E2AC:
	strb     r1, [r3, #0x290]         ; 0204E2AC 9012c3e5
	ldrb     r0, [r7]                 ; 0204E2B0 0000d7e5
	cmp      r0, #0                   ; 0204E2B4 000050e3
	bne      .loc_0204E2CC            ; 0204E2B8 0300001a
	add      r0, r5, #0x1240          ; 0204E2BC 490d85e2
	mov      r1, #0                   ; 0204E2C0 0010a0e3
	mov      r2, #0x50                ; 0204E2C4 5020a0e3
	b        .loc_0204E310            ; 0204E2C8 100000ea
.loc_0204E2CC:
	cmp      r0, #3                   ; 0204E2CC 030050e3
	bhi      .loc_0204E2F0            ; 0204E2D0 0600008a
	ldrb     ip, [r7, #1]             ; 0204E2D4 01c0d7e5
	add      r0, r7, #2               ; 0204E2D8 020087e2
	add      r1, r5, #0x1240          ; 0204E2DC 491d85e2
	mov      r2, #0x50                ; 0204E2E0 5020a0e3
	strb     ip, [r3, #0x291]         ; 0204E2E4 91c2c3e5
.loc_0204E2E8:
	bl       MiCpuCopy8               ; 0204E2E8 84e7feeb
	b        .loc_0204E314            ; 0204E2EC 080000ea
.loc_0204E2F0:
	ldrb     r2, [r7, #1]             ; 0204E2F0 0120d7e5
	add      r0, r7, #2               ; 0204E2F4 020087e2
	add      r1, r5, #0x1240          ; 0204E2F8 491d85e2
	strb     r2, [r3, #0x291]         ; 0204E2FC 9122c3e5
	b        .loc_0204E2E8            ; 0204E300 f8ffffea
.loc_0204E304:
	add      r0, r5, #0x1240          ; 0204E304 490d85e2
	mov      r1, #0                   ; 0204E308 0010a0e3
	mov      r2, #0x54                ; 0204E30C 5420a0e3
.loc_0204E310:
	bl       MiCpuFill8               ; 0204E310 1ce7feeb
.loc_0204E314:
	add      r1, r5, #0x2e0           ; 0204E314 2e1e85e2
	mov      r0, r8                   ; 0204E318 0800a0e1
	add      r1, r1, #0x1000          ; 0204E31C 011a81e2
	mov      r2, #0xc0                ; 0204E320 c020a0e3
	bl       MiCpuCopy8               ; 0204E324 75e7feeb
	mov      r0, r6                   ; 0204E328 0600a0e1
	bl       Sub_0204E5A0             ; 0204E32C 9b0000eb
	b        .loc_0204E364            ; 0204E330 0b0000ea
.loc_0204E334:
	mov      r0, r4                   ; 0204E334 0400a0e1
	bl       OsRestoreIrq             ; 0204E338 f2e3feeb
	mov      r0, #2                   ; 0204E33C 0200a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0204E340 f081bde8
.loc_0204E344:
	mov      r0, r4                   ; 0204E344 0400a0e1
	bl       OsRestoreIrq             ; 0204E348 eee3feeb
	mov      r0, #0                   ; 0204E34C 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0204E350 f081bde8
.loc_0204E354:
	mov      r0, r4                   ; 0204E354 0400a0e1
	bl       OsRestoreIrq             ; 0204E358 eae3feeb
	mov      r0, #1                   ; 0204E35C 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0204E360 f081bde8
.loc_0204E364:
	add      r0, r5, #0x1000          ; 0204E364 010a85e2
	ldrb     r0, [r0, #0x2df]         ; 0204E368 df02d0e5
	cmp      r0, #1                   ; 0204E36C 010050e3
	movne    r5, #7                   ; 0204E370 0750a013
	bne      .loc_0204E380            ; 0204E374 0100001a
	bl       Sub_0204F798             ; 0204E378 060500eb
	mov      r5, r0                   ; 0204E37C 0050a0e1
.loc_0204E380:
	mov      r0, r4                   ; 0204E380 0400a0e1
	bl       OsRestoreIrq             ; 0204E384 dfe3feeb
	mov      r0, r5                   ; 0204E388 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0204E38C f081bde8


Timer_0204E390::
; General logic (not yet identified)
; arm at 0x0204E390, 0xC4 bytes, class: timer
; calls: OsDisableIrq, OsRestoreIrq, Timer_0204E8FC, Timer_0204F844
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0204E390 70402de9
	bl       OsDisableIrq             ; 0204E394 d6e3feeb
	ldr      r6, [pc, #0xb0]          ; 0204E398 b0609fe5
	mov      r4, r0                   ; 0204E39C 0040a0e1
	ldr      r1, [r6, #4]             ; 0204E3A0 041096e5
	mov      r5, #0                   ; 0204E3A4 0050a0e3
	cmp      r1, #0                   ; 0204E3A8 000051e3
	bne      .loc_0204E3BC            ; 0204E3AC 0200001a
	bl       OsRestoreIrq             ; 0204E3B0 d4e3feeb
	mov      r0, #1                   ; 0204E3B4 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0204E3B8 7080bde8
.loc_0204E3BC:
	add      r1, r1, #0x1000          ; 0204E3BC 011a81e2
	ldrb     r2, [r1, #0x2de]         ; 0204E3C0 de22d1e5
	cmp      r2, #3                   ; 0204E3C4 030052e3
	beq      .loc_0204E3E8            ; 0204E3C8 0600000a
	cmp      r2, #9                   ; 0204E3CC 090052e3
	beq      .loc_0204E400            ; 0204E3D0 0a00000a
	cmp      r2, #0xa                 ; 0204E3D4 0a0052e3
	bne      .loc_0204E3F4            ; 0204E3D8 0500001a
	bl       OsRestoreIrq             ; 0204E3DC c9e3feeb
	mov      r0, #2                   ; 0204E3E0 0200a0e3
	pop      {r4, r5, r6, pc}         ; 0204E3E4 7080bde8
.loc_0204E3E8:
	bl       OsRestoreIrq             ; 0204E3E8 c6e3feeb
	mov      r0, r5                   ; 0204E3EC 0500a0e1
	pop      {r4, r5, r6, pc}         ; 0204E3F0 7080bde8
.loc_0204E3F4:
	bl       OsRestoreIrq             ; 0204E3F4 c3e3feeb
	mov      r0, #1                   ; 0204E3F8 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0204E3FC 7080bde8
.loc_0204E400:
	ldrb     r0, [r1, #0x2dd]         ; 0204E400 dd02d1e5
	cmp      r0, #1                   ; 0204E404 010050e3
	bne      .loc_0204E428            ; 0204E408 0600001a
	mov      r0, #0xa                 ; 0204E40C 0a00a0e3
	bl       Timer_0204E8FC           ; 0204E410 390100eb
	ldr      r0, [r6, #4]             ; 0204E414 040096e5
	mov      r1, #6                   ; 0204E418 0610a0e3
	add      r0, r0, #0x1200          ; 0204E41C 120c80e2
	strh     r1, [r0, #0xda]          ; 0204E420 ba1dc0e1
	b        .loc_0204E440            ; 0204E424 050000ea
.loc_0204E428:
	ldrb     r0, [r1, #0x2df]         ; 0204E428 df02d1e5
	cmp      r0, #1                   ; 0204E42C 010050e3
	movne    r5, #7                   ; 0204E430 0750a013
	bne      .loc_0204E440            ; 0204E434 0100001a
	bl       Timer_0204F844           ; 0204E438 010500eb
	mov      r5, r0                   ; 0204E43C 0050a0e1
.loc_0204E440:
	mov      r0, r4                   ; 0204E440 0400a0e1
	bl       OsRestoreIrq             ; 0204E444 afe3feeb
	mov      r0, r5                   ; 0204E448 0500a0e1
	pop      {r4, r5, r6, pc}         ; 0204E44C 7080bde8
	.word    0x02164F34          ; 0204E450


Timer_0204E454::
; General logic (not yet identified)
; arm at 0x0204E454, 0x11C bytes, class: timer
; calls: OsDisableIrq, OsRestoreIrq, Timer_0204E8FC, Sub_0204F8B0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0204E454 70402de9
	bl       OsDisableIrq             ; 0204E458 a5e3feeb
	ldr      r6, [pc, #0x108]         ; 0204E45C 08619fe5
	mov      r4, r0                   ; 0204E460 0040a0e1
	ldr      r1, [r6, #4]             ; 0204E464 041096e5
	mov      r5, #0                   ; 0204E468 0050a0e3
	cmp      r1, #0                   ; 0204E46C 000051e3
	bne      .loc_0204E480            ; 0204E470 0200001a
	bl       OsRestoreIrq             ; 0204E474 a3e3feeb
	mov      r0, #1                   ; 0204E478 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0204E47C 7080bde8
.loc_0204E480:
	add      r1, r1, #0x1000          ; 0204E480 011a81e2
	ldrb     r2, [r1, #0x2de]         ; 0204E484 de22d1e5
	cmp      r2, #0xd                 ; 0204E488 0d0052e3
	addls    pc, pc, r2, lsl #2       ; 0204E48C 02f18f90
	b        .loc_0204E50C            ; 0204E490 1d0000ea
.loc_0204E494:
	b        .loc_0204E50C            ; 0204E494 1c0000ea
.loc_0204E498:
	b        .loc_0204E4D8            ; 0204E498 0e0000ea
.loc_0204E49C:
	b        .loc_0204E50C            ; 0204E49C 1a0000ea
.loc_0204E4A0:
	b        .loc_0204E51C            ; 0204E4A0 1d0000ea
.loc_0204E4A4:
	b        .loc_0204E50C            ; 0204E4A4 180000ea
.loc_0204E4A8:
	b        .loc_0204E50C            ; 0204E4A8 170000ea
.loc_0204E4AC:
	b        .loc_0204E4E4            ; 0204E4AC 0c0000ea
.loc_0204E4B0:
	b        .loc_0204E50C            ; 0204E4B0 150000ea
.loc_0204E4B4:
	b        .loc_0204E50C            ; 0204E4B4 140000ea
.loc_0204E4B8:
	b        .loc_0204E51C            ; 0204E4B8 170000ea
.loc_0204E4BC:
	b        .loc_0204E50C            ; 0204E4BC 120000ea
.loc_0204E4C0:
	b        .loc_0204E50C            ; 0204E4C0 110000ea
.loc_0204E4C4:
	b        .loc_0204E51C            ; 0204E4C4 140000ea
.loc_0204E4C8:
	b        .loc_0204E4CC            ; 0204E4C8 ffffffea
.loc_0204E4CC:
	bl       OsRestoreIrq             ; 0204E4CC 8de3feeb
	mov      r0, #2                   ; 0204E4D0 0200a0e3
	pop      {r4, r5, r6, pc}         ; 0204E4D4 7080bde8
.loc_0204E4D8:
	bl       OsRestoreIrq             ; 0204E4D8 8ae3feeb
	mov      r0, r5                   ; 0204E4DC 0500a0e1
	pop      {r4, r5, r6, pc}         ; 0204E4E0 7080bde8
.loc_0204E4E4:
	mov      r0, #0xd                 ; 0204E4E4 0d00a0e3
	bl       Timer_0204E8FC           ; 0204E4E8 030100eb
	ldr      r1, [r6, #4]             ; 0204E4EC 041096e5
	mov      r2, #9                   ; 0204E4F0 0920a0e3
	add      r1, r1, #0x1200          ; 0204E4F4 121c81e2
	mov      r0, r4                   ; 0204E4F8 0400a0e1
	strh     r2, [r1, #0xda]          ; 0204E4FC ba2dc1e1
	bl       OsRestoreIrq             ; 0204E500 80e3feeb
	mov      r0, #3                   ; 0204E504 0300a0e3
	pop      {r4, r5, r6, pc}         ; 0204E508 7080bde8
.loc_0204E50C:
	mov      r0, r4                   ; 0204E50C 0400a0e1
	bl       OsRestoreIrq             ; 0204E510 7ce3feeb
	mov      r0, #1                   ; 0204E514 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0204E518 7080bde8
.loc_0204E51C:
	ldrb     r0, [r1, #0x2dd]         ; 0204E51C dd02d1e5
	cmp      r0, #1                   ; 0204E520 010050e3
	bne      .loc_0204E544            ; 0204E524 0600001a
	mov      r0, #0xd                 ; 0204E528 0d00a0e3
	bl       Timer_0204E8FC           ; 0204E52C f20000eb
	ldr      r0, [r6, #4]             ; 0204E530 040096e5
	mov      r1, #9                   ; 0204E534 0910a0e3
	add      r0, r0, #0x1200          ; 0204E538 120c80e2
	strh     r1, [r0, #0xda]          ; 0204E53C ba1dc0e1
	b        .loc_0204E55C            ; 0204E540 050000ea
.loc_0204E544:
	ldrb     r0, [r1, #0x2df]         ; 0204E544 df02d1e5
	cmp      r0, #1                   ; 0204E548 010050e3
	movne    r5, #7                   ; 0204E54C 0750a013
	bne      .loc_0204E55C            ; 0204E550 0100001a
	bl       Sub_0204F8B0             ; 0204E554 d50400eb
	mov      r5, r0                   ; 0204E558 0050a0e1
.loc_0204E55C:
	mov      r0, r4                   ; 0204E55C 0400a0e1
	bl       OsRestoreIrq             ; 0204E560 68e3feeb
	mov      r0, r5                   ; 0204E564 0500a0e1
	pop      {r4, r5, r6, pc}         ; 0204E568 7080bde8
	.word    0x02164F34          ; 0204E56C


Sub_0204E570::
; General logic (not yet identified)
; arm at 0x0204E570, 0x30 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 8 known site(s)
	.arm
	push     {r4, lr}                 ; 0204E570 10402de9
	bl       OsDisableIrq             ; 0204E574 5ee3feeb
	ldr      r1, [pc, #0x1c]          ; 0204E578 1c109fe5
	mov      r4, #0                   ; 0204E57C 0040a0e3
	ldr      r1, [r1, #4]             ; 0204E580 041091e5
	cmp      r1, #0                   ; 0204E584 000051e3
	addne    r1, r1, #0x1000          ; 0204E588 011a8112
	ldrbne   r4, [r1, #0x2de]         ; 0204E58C de42d115
	bl       OsRestoreIrq             ; 0204E590 5ce3feeb
	mov      r0, r4                   ; 0204E594 0400a0e1
	pop      {r4, pc}                 ; 0204E598 1080bde8
	.word    0x02164F34          ; 0204E59C


Sub_0204E5A0::
; General logic (not yet identified)
; arm at 0x0204E5A0, 0x9C bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0204E5A0 70402de9
	mov      r5, r0                   ; 0204E5A4 0050a0e1
	bl       OsDisableIrq             ; 0204E5A8 51e3feeb
	ldr      r1, [pc, #0x80]          ; 0204E5AC 80109fe5
	mov      r6, #0                   ; 0204E5B0 0060a0e3
	ldr      r3, [r1, #4]             ; 0204E5B4 043091e5
	add      r1, r3, #0x1000          ; 0204E5B8 011a83e2
	cmp      r3, #0                   ; 0204E5BC 000053e3
	ldr      r4, [r1, #0x2d4]         ; 0204E5C0 d44291e5
	bne      .loc_0204E5D4            ; 0204E5C4 0200001a
	bl       OsRestoreIrq             ; 0204E5C8 4ee3feeb
	mov      r0, r6                   ; 0204E5CC 0600a0e1
	pop      {r4, r5, r6, pc}         ; 0204E5D0 7080bde8
.loc_0204E5D4:
	tst      r5, #0x8000              ; 0204E5D4 020915e3
	beq      .loc_0204E5F4            ; 0204E5D8 0500000a
	ldr      r1, [pc, #0x54]          ; 0204E5DC 54109fe5
	orr      r6, r6, #0xfe            ; 0204E5E0 fe6086e3
	tst      r5, r1                   ; 0204E5E4 010015e1
	orreq    r5, r5, #0x82            ; 0204E5E8 82508503
	orr      r6, r6, #0x3f00          ; 0204E5EC 3f6c86e3
	orreq    r5, r5, #0xa000          ; 0204E5F0 0a5a8503
.loc_0204E5F4:
	tst      r5, #0x20000             ; 0204E5F4 020815e3
	orrne    r6, r6, #0x10000         ; 0204E5F8 01688613
	tst      r5, #0x80000             ; 0204E5FC 020715e3
	orrne    r6, r6, #0x40000         ; 0204E600 01678613
	tst      r5, #0x200000            ; 0204E604 020615e3
	orrne    r6, r6, #0x100000        ; 0204E608 01668613
	tst      r5, #0x800000            ; 0204E60C 020515e3
	orrne    r6, r6, #0x400000        ; 0204E610 01658613
	mvn      r1, r6                   ; 0204E614 0610e0e1
	and      r1, r4, r1               ; 0204E618 011004e0
	orr      r2, r5, r1               ; 0204E61C 012085e1
	add      r1, r3, #0x1000          ; 0204E620 011a83e2
	str      r2, [r1, #0x2d4]         ; 0204E624 d42281e5
	bl       OsRestoreIrq             ; 0204E628 36e3feeb
	mov      r0, r4                   ; 0204E62C 0400a0e1
	pop      {r4, r5, r6, pc}         ; 0204E630 7080bde8
	.word    0x02164F34          ; 0204E634
	.word    0x00003FFE          ; 0204E638


Sub_0204E63C::
; General logic (not yet identified)
; arm at 0x0204E63C, 0x3C bytes
; calls: Thunk_0204E678, Sub_0204FA50
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 0204E63C 08402de9
	bl       Thunk_0204E678           ; 0204E640 0c0000eb
	add      r0, r0, #0x1000          ; 0204E644 010a80e2
	ldrb     r1, [r0, #0x2de]         ; 0204E648 de12d0e5
	cmp      r1, #3                   ; 0204E64C 030051e3
	blo      .loc_0204E670            ; 0204E650 0600003a
	cmp      r1, #0xa                 ; 0204E654 0a0051e3
	bhi      .loc_0204E670            ; 0204E658 0400008a
	ldrb     r0, [r0, #0x2df]         ; 0204E65C df02d0e5
	cmp      r0, #1                   ; 0204E660 010050e3
	bne      .loc_0204E670            ; 0204E664 0100001a
	bl       Sub_0204FA50             ; 0204E668 f80400eb
	pop      {r3, pc}                 ; 0204E66C 0880bde8
.loc_0204E670:
	mov      r0, #0                   ; 0204E670 0000a0e3
	pop      {r3, pc}                 ; 0204E674 0880bde8


Thunk_0204E678::
; Thunk/veneer: forwards control to another routine
; arm at 0x0204E678, 0x10 bytes
; called from 35 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0204E678 04009fe5
	ldr      r0, [r0, #4]             ; 0204E67C 040090e5
	bx       lr                       ; 0204E680 1eff2fe1
	.word    0x02164F34          ; 0204E684


Sub_0204E688::
; General logic (not yet identified)
; arm at 0x0204E688, 0x120 bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204E688 38402de9
	movs     r5, r0                   ; 0204E68C 0050b0e1
	mov      r4, r1                   ; 0204E690 0140a0e1
	bne      .loc_0204E6D8            ; 0204E694 0f00001a
	ldr      r1, [pc, #0x104]         ; 0204E698 04119fe5
	mov      r3, #3                   ; 0204E69C 0330a0e3
	ldr      r0, [r1, #4]             ; 0204E6A0 040091e5
	mov      r2, #0                   ; 0204E6A4 0020a0e3
	add      r0, r0, #0x1000          ; 0204E6A8 010a80e2
	str      r3, [r0, #0x2c0]         ; 0204E6AC c03280e5
	ldr      r0, [r1, #4]             ; 0204E6B0 040091e5
	add      r0, r0, #0x1000          ; 0204E6B4 010a80e2
	str      r2, [r0, #0x2c4]         ; 0204E6B8 c42280e5
	ldr      r0, [r1, #4]             ; 0204E6BC 040091e5
	add      r0, r0, #0x1000          ; 0204E6C0 010a80e2
	str      r2, [r0, #0x2c8]         ; 0204E6C4 c82280e5
	ldr      r0, [r1, #4]             ; 0204E6C8 040091e5
	add      r0, r0, #0x1000          ; 0204E6CC 010a80e2
	str      r2, [r0, #0x2cc]         ; 0204E6D0 cc2280e5
	b        .loc_0204E790            ; 0204E6D4 2d0000ea
.loc_0204E6D8:
	ldr      r1, [pc, #0xc4]          ; 0204E6D8 c4109fe5
	ldr      r2, [r5]                 ; 0204E6DC 002095e5
	ldr      r0, [r1, #4]             ; 0204E6E0 040091e5
	and      r2, r2, #3               ; 0204E6E4 032002e2
	add      r0, r0, #0x1000          ; 0204E6E8 010a80e2
	str      r2, [r0, #0x2c0]         ; 0204E6EC c02280e5
	ldr      r3, [r5, #4]             ; 0204E6F0 043095e5
	ldr      r0, [r5, #8]             ; 0204E6F4 080095e5
	and      r2, r3, #3               ; 0204E6F8 032003e2
	rsb      r2, r2, #4               ; 0204E6FC 042062e2
	and      r2, r2, #3               ; 0204E700 032002e2
	add      r2, r2, #0xc             ; 0204E704 0c2082e2
	cmp      r2, r0                   ; 0204E708 000052e1
	ldr      r0, [r1, #4]             ; 0204E70C 040091e5
	bls      .loc_0204E730            ; 0204E710 0600009a
	mov      r2, #0                   ; 0204E714 0020a0e3
	add      r0, r0, #0x1000          ; 0204E718 010a80e2
	str      r2, [r0, #0x2c4]         ; 0204E71C c42280e5
	ldr      r0, [r1, #4]             ; 0204E720 040091e5
	add      r0, r0, #0x1000          ; 0204E724 010a80e2
	str      r2, [r0, #0x2c8]         ; 0204E728 c82280e5
	b        .loc_0204E77C            ; 0204E72C 120000ea
.loc_0204E730:
	add      r2, r3, #3               ; 0204E730 032083e2
	bic      r2, r2, #3               ; 0204E734 0320c2e3
	add      r0, r0, #0x1000          ; 0204E738 010a80e2
	str      r2, [r0, #0x2c4]         ; 0204E73C c42280e5
	ldr      r2, [r5, #4]             ; 0204E740 042095e5
	ldr      r0, [r1, #4]             ; 0204E744 040091e5
	and      r2, r2, #3               ; 0204E748 032002e2
	rsb      r2, r2, #4               ; 0204E74C 042062e2
	ldr      r3, [r5, #8]             ; 0204E750 083095e5
	and      r2, r2, #3               ; 0204E754 032002e2
	sub      r2, r3, r2               ; 0204E758 022043e0
	add      r0, r0, #0x1000          ; 0204E75C 010a80e2
	str      r2, [r0, #0x2c8]         ; 0204E760 c82280e5
	ldr      r0, [r1, #4]             ; 0204E764 040091e5
	mov      r1, #0                   ; 0204E768 0010a0e3
	add      r2, r0, #0x1000          ; 0204E76C 012a80e2
	ldr      r0, [r2, #0x2c4]         ; 0204E770 c40292e5
	ldr      r2, [r2, #0x2c8]         ; 0204E774 c82292e5
	bl       MiCpuFill8               ; 0204E778 02e6feeb
.loc_0204E77C:
	ldr      r0, [pc, #0x20]          ; 0204E77C 20009fe5
	ldr      r1, [r5, #0xc]           ; 0204E780 0c1095e5
	ldr      r0, [r0, #4]             ; 0204E784 040090e5
	add      r0, r0, #0x1000          ; 0204E788 010a80e2
	str      r1, [r0, #0x2cc]         ; 0204E78C cc1280e5
.loc_0204E790:
	ldr      r0, [pc, #0xc]           ; 0204E790 0c009fe5
	ldr      r0, [r0, #4]             ; 0204E794 040090e5
	add      r0, r0, #0x1000          ; 0204E798 010a80e2
	str      r4, [r0, #0x2d0]         ; 0204E79C d04280e5
	pop      {r3, r4, r5, pc}         ; 0204E7A0 3880bde8
	.word    0x02164F34          ; 0204E7A4


Sub_0204E7A8::
; Leaf function (calls nothing)
; arm at 0x0204E7A8, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0204E7A8 10009fe5
	ldr      r1, [pc, #0x10]          ; 0204E7AC 10109fe5
	ldr      r0, [r0, #4]             ; 0204E7B0 040090e5
	add      r0, r0, #0x1000          ; 0204E7B4 010a80e2
	str      r1, [r0, #0x2d4]         ; 0204E7B8 d41280e5
	bx       lr                       ; 0204E7BC 1eff2fe1
	.word    0x02164F34          ; 0204E7C0
	.word    0x00AAA082          ; 0204E7C4


Sub_0204E7C8::
; Uses multiply instructions
; Contains a loop
; arm at 0x0204E7C8, 0x9C bytes
; calls: Sub_0204E63C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0204E7C8 f0472de9
	ldr      r5, [pc, #0x88]          ; 0204E7CC 88509fe5
	ldr      r6, [pc, #0x88]          ; 0204E7D0 88609fe5
	mov      sl, r0                   ; 0204E7D4 00a0a0e1
	mov      r8, #0                   ; 0204E7D8 0080a0e3
	mov      r7, #1                   ; 0204E7DC 0170a0e3
	mov      r4, #0xd                 ; 0204E7E0 0d40a0e3
.loc_0204E7E4:
	add      r2, sl, r8               ; 0204E7E4 08208ae0
	lsr      r0, r2, #0x1f            ; 0204E7E8 a20fa0e1
	smull    r1, sb, r5, r2           ; 0204E7EC 9512c9e0
	add      sb, r0, sb, asr #2       ; 0204E7F0 499180e0
	smull    r0, r1, r4, sb           ; 0204E7F4 9409c1e0
	ldr      r1, [r6, #4]             ; 0204E7F8 041096e5
	sub      sb, r2, r0               ; 0204E7FC 009042e0
	add      r0, r1, #0x1000          ; 0204E800 010a81e2
	ldr      r1, [r0, #0x2d4]         ; 0204E804 d41290e5
	add      r0, sb, #1               ; 0204E808 010089e2
	tst      r1, r7, lsl r0           ; 0204E80C 170011e1
	beq      .loc_0204E820            ; 0204E810 0200000a
	bl       Sub_0204E63C             ; 0204E814 88ffffeb
	tst      r0, r7, lsl sb           ; 0204E818 170910e1
	bne      .loc_0204E82C            ; 0204E81C 0200001a
.loc_0204E820:
	add      r8, r8, #1               ; 0204E820 018088e2
	cmp      r8, #0xd                 ; 0204E824 0d0058e3
	blt      .loc_0204E7E4            ; 0204E828 edffffba
.loc_0204E82C:
	add      r3, sl, r8               ; 0204E82C 08308ae0
	ldr      r2, [pc, #0x24]          ; 0204E830 24209fe5
	lsr      r0, r3, #0x1f            ; 0204E834 a30fa0e1
	smull    r1, r4, r2, r3           ; 0204E838 9213c4e0
	add      r4, r0, r4, asr #2       ; 0204E83C 444180e0
	mov      r2, #0xd                 ; 0204E840 0d20a0e3
	smull    r0, r1, r2, r4           ; 0204E844 9204c1e0
	sub      r4, r3, r0               ; 0204E848 004043e0
	add      r0, r4, #1               ; 0204E84C 010084e2
	lsl      r0, r0, #0x10            ; 0204E850 0008a0e1
	lsr      r0, r0, #0x10            ; 0204E854 2008a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0204E858 f087bde8
	.word    0x4EC4EC4F          ; 0204E85C
	.word    0x02164F34          ; 0204E860


Sub_0204E864::
; General logic (not yet identified)
; arm at 0x0204E864, 0x44 bytes
; calls: Sub_0204E8A8
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0204E864 38402de9
	ldr      ip, [pc, #0x34]          ; 0204E868 34c09fe5
	mov      r5, r0                   ; 0204E86C 0050a0e1
	ldr      r0, [ip, #4]             ; 0204E870 04009ce5
	mov      r4, r1                   ; 0204E874 0140a0e1
	add      r1, r0, #0x1200          ; 0204E878 121c80e2
	ldrsh    r0, [r1, #0xda]          ; 0204E87C fa0dd1e1
	mov      ip, #0                   ; 0204E880 00c0a0e3
	mov      lr, r2                   ; 0204E884 02e0a0e1
	strh     ip, [r1, #0xda]          ; 0204E888 bacdc1e1
	str      r3, [sp]                 ; 0204E88C 00308de5
	mov      r1, r5                   ; 0204E890 0510a0e1
	mov      r2, r4                   ; 0204E894 0420a0e1
	mov      r3, lr                   ; 0204E898 0e30a0e1
	bl       Sub_0204E8A8             ; 0204E89C 010000eb
	pop      {r3, r4, r5, pc}         ; 0204E8A0 3880bde8
	.word    0x02164F34          ; 0204E8A4


Sub_0204E8A8::
; Leaf function (calls nothing)
; arm at 0x0204E8A8, 0x54 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0204E8A8 08402de9
	sub      sp, sp, #0x10            ; 0204E8AC 10d04de2
	ldr      ip, [pc, #0x40]          ; 0204E8B0 40c09fe5
	ldr      ip, [ip, #4]             ; 0204E8B4 04c09ce5
	add      ip, ip, #0x1000          ; 0204E8B8 01ca8ce2
	ldr      lr, [ip, #0x2d0]         ; 0204E8BC d0e29ce5
	cmp      lr, #0                   ; 0204E8C0 00005ee3
	addeq    sp, sp, #0x10            ; 0204E8C4 10d08d02
	popeq    {r3, pc}                 ; 0204E8C8 0880bd08
	ldr      lr, [sp, #0x18]          ; 0204E8CC 18e09de5
	strh     r0, [sp]                 ; 0204E8D0 b000cde1
	str      r2, [sp, #4]             ; 0204E8D4 04208de5
	str      r3, [sp, #8]             ; 0204E8D8 08308de5
	str      lr, [sp, #0xc]           ; 0204E8DC 0ce08de5
	strh     r1, [sp, #2]             ; 0204E8E0 b210cde1
	ldr      r1, [ip, #0x2d0]         ; 0204E8E4 d0129ce5
	add      r0, sp, #0               ; 0204E8E8 00008de2
	blx      r1                       ; 0204E8EC 31ff2fe1
	add      sp, sp, #0x10            ; 0204E8F0 10d08de2
	pop      {r3, pc}                 ; 0204E8F4 0880bde8
	.word    0x02164F34          ; 0204E8F8

