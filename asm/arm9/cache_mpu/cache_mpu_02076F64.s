; cache_mpu/cache_mpu_02076F64.s  0x02076F64-0x0207BAD0  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


Sub_02076F64::
; Uses multiply instructions
; Contains a loop
; arm at 0x02076F64, 0xE0 bytes
; calls: OsDisableIrq, OsRestoreIrq, Sub_02005764
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02076F64 70402de9
	mov      r5, r0                   ; 02076F68 0050a0e1
	bl       OsDisableIrq             ; 02076F6C e040feeb
	mov      lr, #0                   ; 02076F70 00e0a0e3
	ldr      r6, [pc, #0xbc]          ; 02076F74 bc609fe5
	ldr      r1, [pc, #0xbc]          ; 02076F78 bc109fe5
	mov      r3, lr                   ; 02076F7C 0e30a0e1
	mov      r2, #0x5c                ; 02076F80 5c20a0e3
.loc_02076F84:
	mla      ip, lr, r2, r6           ; 02076F84 9e622ce0
	ldrb     r4, [ip, #0x5a]          ; 02076F88 5a40dce5
	add      lr, lr, #1               ; 02076F8C 01e08ee2
	cmp      r4, #0                   ; 02076F90 000054e3
	ldrne    r4, [ip, #0x50]          ; 02076F94 50409c15
	subne    r4, r5, r4               ; 02076F98 04404510
	cmpne    r4, r1                   ; 02076F9C 01005411
	strbgt   r3, [ip, #0x5a]          ; 02076FA0 5a30ccc5
	cmp      lr, #4                   ; 02076FA4 04005ee3
	blt      .loc_02076F84            ; 02076FA8 f5ffffba
	bl       OsRestoreIrq             ; 02076FAC d540feeb
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x88]          ; 02076FB0 88009fe5
	ldr      r4, [r0, #8]             ; 02076FB4 084090e5
	cmp      r4, #0                   ; 02076FB8 000054e3
	popeq    {r4, r5, r6, pc}         ; 02076FBC 7080bd08
	mov      r6, #0                   ; 02076FC0 0060a0e3
.loc_02076FC4:
	ldr      r1, [r4, #0xa4]          ; 02076FC4 a41094e5
	cmp      r1, #0                   ; 02076FC8 000051e3
	ldrne    r0, [r1]                 ; 02076FCC 00009115
	cmpne    r0, #0                   ; 02076FD0 00005013
	ldrbne   r0, [r1, #9]             ; 02076FD4 0900d115
	cmpne    r0, #0                   ; 02076FD8 00005013
	beq      .loc_02077028            ; 02076FDC 1100000a
	ldrb     r0, [r1, #8]             ; 02076FE0 0800d1e5
	cmp      r0, #4                   ; 02076FE4 040050e3
	bne      .loc_02077028            ; 02076FE8 0e00001a
	ldr      r0, [r1, #0xc]           ; 02076FEC 0c0091e5
	ldrb     r0, [r0, #0x455]         ; 02076FF0 5504d0e5
	cmp      r0, #8                   ; 02076FF4 080050e3
	bhs      .loc_02077028            ; 02076FF8 0a00002a
	ldr      r0, [r1, #0x10]          ; 02076FFC 100091e5
	sub      r0, r5, r0               ; 02077000 000045e0
	cmp      r0, #0xef                ; 02077004 ef0050e3
	ble      .loc_02077028            ; 02077008 060000da
	ldr      r0, [r1, #4]             ; 0207700C 040091e5
	cmp      r0, #2                   ; 02077010 020050e3
	bne      .loc_02077028            ; 02077014 0300001a
	strb     r6, [r1, #8]             ; 02077018 0860c1e5
	str      r6, [r1, #4]             ; 0207701C 046081e5
	ldr      r0, [r1]                 ; 02077020 000091e5
	bl       Sub_02005764             ; 02077024 ce39feeb
.loc_02077028:
	ldr      r4, [r4, #0x68]          ; 02077028 684094e5
	cmp      r4, #0                   ; 0207702C 000054e3
	bne      .loc_02076FC4            ; 02077030 e3ffff1a
	pop      {r4, r5, r6, pc}         ; 02077034 7080bde8
	.word    0x02169AB4          ; 02077038
	.word    0x000003BD          ; 0207703C
	.word    0x0215C1E0          ; 02077040


Sub_02077044::
; Leaf function (calls nothing)
; arm at 0x02077044, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02077044 0c009fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 02077048 0cc09fe5
	mov      r1, #0                   ; 0207704C 0010a0e3
	mov      r2, #0x170               ; 02077050 172ea0e3
	bx       ip                       ; 02077054 1cff2fe1
	.word    0x02169AB4          ; 02077058
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 0207705C


Sub_02077060::
; Leaf function (calls nothing)
; arm at 0x02077060, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r3, r0                   ; 02077060 0030a0e1
	mov      r0, r1                   ; 02077064 0100a0e1
	; func pointer
	ldr      ip, [pc, #4]             ; 02077068 04c09fe5
	mov      r1, r3                   ; 0207706C 0310a0e1
	bx       ip                       ; 02077070 1cff2fe1
	; func pointer -> MiCpuCopy8
	.word    0x02008100          ; 02077074


Sub_02077078::
; Leaf function (calls nothing)
; arm at 0x02077078, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r3, r0                   ; 02077078 0030a0e1
	mov      r0, r1                   ; 0207707C 0100a0e1
	; func pointer
	ldr      ip, [pc, #4]             ; 02077080 04c09fe5
	mov      r1, r3                   ; 02077084 0310a0e1
	bx       ip                       ; 02077088 1cff2fe1
	; func pointer -> MiCpuCopy8
	.word    0x02008100          ; 0207708C


Sub_02077090::
; Contains a loop
; arm at 0x02077090, 0x400 bytes
; calls: Sub_02077078
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02077090 f04f2de9
	sub      sp, sp, #0x44            ; 02077094 44d04de2
	str      r0, [sp]                 ; 02077098 00008de5
	ldr      r3, [sp]                 ; 0207709C 00309de5
	add      r4, sp, #4               ; 020770A0 04408de2
	mov      r0, r4                   ; 020770A4 0400a0e1
	mov      r2, #0x40                ; 020770A8 4020a0e3
	ldm      r3, {r5, r6, r7}         ; 020770AC e00093e8
	ldr      r8, [r3, #0xc]           ; 020770B0 0c8093e5
	bl       Sub_02077078             ; 020770B4 efffffeb
	mov      lr, #0                   ; 020770B8 00e0a0e3
	; ptr 0x0215194C
	ldr      fp, [pc, #0x3c4]         ; 020770BC c4b39fe5
	mov      sb, lr                   ; 020770C0 0e90a0e1
.loc_020770C4:
	; ptr 0x021518CC
	ldr      r0, [pc, #0x3c0]         ; 020770C4 c0039fe5
	eor      r2, r7, r8               ; 020770C8 082027e0
	ldrb     r1, [r0, lr]             ; 020770CC 0e10d0e7
	and      r2, r6, r2               ; 020770D0 022006e0
	add      sb, sb, #1               ; 020770D4 019089e2
	ldr      r1, [r4, r1, lsl #2]     ; 020770D8 011194e7
	eor      r2, r8, r2               ; 020770DC 022028e0
	add      r1, r2, r1               ; 020770E0 011082e0
	ldr      r3, [fp, lr, lsl #2]     ; 020770E4 0e319be7
	add      r2, fp, lr, lsl #2       ; 020770E8 0e218be0
	add      r1, r3, r1               ; 020770EC 011083e0
	add      r3, r5, r1               ; 020770F0 013085e0
	add      r0, r0, lr               ; 020770F4 0e0080e0
	lsr      r1, r3, #0x19            ; 020770F8 a31ca0e1
	orr      r1, r1, r3, lsl #7       ; 020770FC 831381e1
	ldrb     r3, [r0, #1]             ; 02077100 0130d0e5
	add      r5, r6, r1               ; 02077104 015086e0
	eor      sl, r6, r7               ; 02077108 07a026e0
	and      sl, r5, sl               ; 0207710C 0aa005e0
	ldr      r3, [r4, r3, lsl #2]     ; 02077110 033194e7
	eor      sl, r7, sl               ; 02077114 0aa027e0
	add      r3, sl, r3               ; 02077118 03308ae0
	ldr      r1, [r2, #4]             ; 0207711C 041092e5
	ldr      ip, [r2, #8]             ; 02077120 08c092e5
	add      r1, r1, r3               ; 02077124 031081e0
	add      r3, r8, r1               ; 02077128 013088e0
	lsr      r1, r3, #0x14            ; 0207712C 231aa0e1
	orr      r1, r1, r3, lsl #12      ; 02077130 031681e1
	add      r8, r5, r1               ; 02077134 018085e0
	ldr      r1, [r2, #0xc]           ; 02077138 0c1092e5
	eor      r2, r5, r6               ; 0207713C 062025e0
	and      r2, r8, r2               ; 02077140 022008e0
	eor      r3, r6, r2               ; 02077144 023026e0
	ldrb     r2, [r0, #2]             ; 02077148 0220d0e5
	ldrb     sl, [r0, #3]             ; 0207714C 03a0d0e5
	eor      r0, r8, r5               ; 02077150 050028e0
	ldr      r2, [r4, r2, lsl #2]     ; 02077154 022194e7
	ldr      sl, [r4, sl, lsl #2]     ; 02077158 0aa194e7
	add      r2, r3, r2               ; 0207715C 022083e0
	add      r2, ip, r2               ; 02077160 02208ce0
	add      r3, r7, r2               ; 02077164 023087e0
	lsr      r2, r3, #0xf             ; 02077168 a327a0e1
	orr      r2, r2, r3, lsl #17      ; 0207716C 832882e1
	add      r7, r8, r2               ; 02077170 027088e0
	and      r0, r7, r0               ; 02077174 000007e0
	eor      r0, r5, r0               ; 02077178 000025e0
	add      r0, r0, sl               ; 0207717C 0a0080e0
	add      r0, r1, r0               ; 02077180 000081e0
	add      r1, r6, r0               ; 02077184 001086e0
	lsr      r0, r1, #0xa             ; 02077188 2105a0e1
	orr      r0, r0, r1, lsl #22      ; 0207718C 010b80e1
	add      r6, r7, r0               ; 02077190 006087e0
	add      lr, lr, #4               ; 02077194 04e08ee2
	cmp      sb, #4                   ; 02077198 040059e3
	blt      .loc_020770C4            ; 0207719C c8ffffba
	; ptr 0x021518CC
	ldr      ip, [pc, #0x2e4]         ; 020771A0 e4c29fe5
	; ptr 0x0215194C
	ldr      sb, [pc, #0x2dc]         ; 020771A4 dc929fe5
	mov      fp, #0                   ; 020771A8 00b0a0e3
	add      r4, sp, #4               ; 020771AC 04408de2
.loc_020771B0:
	ldrb     r0, [ip, lr]             ; 020771B0 0e00dce7
	add      sl, ip, lr               ; 020771B4 0ea08ce0
	eor      r1, r6, r7               ; 020771B8 071026e0
	and      r2, r8, r1               ; 020771BC 012008e0
	ldr      r1, [r4, r0, lsl #2]     ; 020771C0 001194e7
	eor      r2, r7, r2               ; 020771C4 022027e0
	ldr      r0, [sb, lr, lsl #2]     ; 020771C8 0e0199e7
	add      r1, r2, r1               ; 020771CC 011082e0
	add      r0, r0, r1               ; 020771D0 010080e0
	add      r1, r5, r0               ; 020771D4 001085e0
	lsr      r0, r1, #0x1b            ; 020771D8 a10da0e1
	orr      r0, r0, r1, lsl #5       ; 020771DC 810280e1
	add      r1, sb, lr, lsl #2       ; 020771E0 0e1189e0
	ldrb     r2, [sl, #1]             ; 020771E4 0120dae5
	add      r5, r6, r0               ; 020771E8 005086e0
	ldr      r0, [r1, #4]             ; 020771EC 040091e5
	ldr      r2, [r4, r2, lsl #2]     ; 020771F0 022194e7
	eor      r3, r5, r6               ; 020771F4 063025e0
	and      r3, r7, r3               ; 020771F8 033007e0
	eor      r3, r6, r3               ; 020771FC 033026e0
	add      r2, r3, r2               ; 02077200 022083e0
	add      r0, r0, r2               ; 02077204 020080e0
	add      r2, r8, r0               ; 02077208 002088e0
	lsr      r0, r2, #0x17            ; 0207720C a20ba0e1
	orr      r0, r0, r2, lsl #9       ; 02077210 820480e1
	add      r8, r5, r0               ; 02077214 008085e0
	ldr      r3, [r1, #8]             ; 02077218 083091e5
	ldr      r0, [r1, #0xc]           ; 0207721C 0c0091e5
	eor      r1, r8, r5               ; 02077220 051028e0
	and      r1, r6, r1               ; 02077224 011006e0
	eor      r2, r5, r1               ; 02077228 012025e0
	ldrb     r1, [sl, #2]             ; 0207722C 0210dae5
	ldrb     sl, [sl, #3]             ; 02077230 03a0dae5
	add      lr, lr, #4               ; 02077234 04e08ee2
	ldr      r1, [r4, r1, lsl #2]     ; 02077238 011194e7
	ldr      sl, [r4, sl, lsl #2]     ; 0207723C 0aa194e7
	add      r1, r2, r1               ; 02077240 011082e0
	add      r1, r3, r1               ; 02077244 011083e0
	add      r2, r7, r1               ; 02077248 012087e0
	lsr      r1, r2, #0x12            ; 0207724C 2219a0e1
	orr      r1, r1, r2, lsl #14      ; 02077250 021781e1
	add      r7, r8, r1               ; 02077254 017088e0
	eor      r1, r7, r8               ; 02077258 081027e0
	and      r1, r5, r1               ; 0207725C 011005e0
	eor      r1, r8, r1               ; 02077260 011028e0
	add      r1, r1, sl               ; 02077264 0a1081e0
	add      r0, r0, r1               ; 02077268 010080e0
	add      r1, r6, r0               ; 0207726C 001086e0
	lsr      r0, r1, #0xc             ; 02077270 2106a0e1
	orr      r0, r0, r1, lsl #20      ; 02077274 010a80e1
	add      r6, r7, r0               ; 02077278 006087e0
	add      fp, fp, #1               ; 0207727C 01b08be2
	cmp      fp, #4                   ; 02077280 04005be3
	blt      .loc_020771B0            ; 02077284 c9ffffba
	; ptr 0x021518CC
	ldr      ip, [pc, #0x1fc]         ; 02077288 fcc19fe5
	; ptr 0x0215194C
	ldr      sb, [pc, #0x1f4]         ; 0207728C f4919fe5
	mov      fp, #0                   ; 02077290 00b0a0e3
	add      r4, sp, #4               ; 02077294 04408de2
.loc_02077298:
	ldrb     r0, [ip, lr]             ; 02077298 0e00dce7
	add      sl, ip, lr               ; 0207729C 0ea08ce0
	add      r1, sb, lr, lsl #2       ; 020772A0 0e1189e0
	eor      r2, r6, r7               ; 020772A4 072026e0
	eor      r2, r8, r2               ; 020772A8 022028e0
	ldr      r0, [r4, r0, lsl #2]     ; 020772AC 000194e7
	ldr      r3, [sb, lr, lsl #2]     ; 020772B0 0e3199e7
	add      r0, r2, r0               ; 020772B4 000082e0
	add      r0, r3, r0               ; 020772B8 000083e0
	add      r2, r5, r0               ; 020772BC 002085e0
	lsr      r0, r2, #0x1c            ; 020772C0 220ea0e1
	orr      r0, r0, r2, lsl #4       ; 020772C4 020280e1
	ldrb     r2, [sl, #1]             ; 020772C8 0120dae5
	add      r5, r6, r0               ; 020772CC 005086e0
	ldr      r0, [r1, #4]             ; 020772D0 040091e5
	ldr      r2, [r4, r2, lsl #2]     ; 020772D4 022194e7
	eor      r3, r5, r6               ; 020772D8 063025e0
	eor      r3, r7, r3               ; 020772DC 033027e0
	add      r2, r3, r2               ; 020772E0 022083e0
	add      r0, r0, r2               ; 020772E4 020080e0
	add      r2, r8, r0               ; 020772E8 002088e0
	lsr      r0, r2, #0x15            ; 020772EC a20aa0e1
	orr      r0, r0, r2, lsl #11      ; 020772F0 820580e1
	add      r8, r5, r0               ; 020772F4 008085e0
	ldr      r3, [r1, #8]             ; 020772F8 083091e5
	ldr      r0, [r1, #0xc]           ; 020772FC 0c0091e5
	eor      r1, r8, r5               ; 02077300 051028e0
	eor      r2, r6, r1               ; 02077304 012026e0
	ldrb     r1, [sl, #2]             ; 02077308 0210dae5
	ldrb     sl, [sl, #3]             ; 0207730C 03a0dae5
	add      lr, lr, #4               ; 02077310 04e08ee2
	ldr      r1, [r4, r1, lsl #2]     ; 02077314 011194e7
	ldr      sl, [r4, sl, lsl #2]     ; 02077318 0aa194e7
	add      r1, r2, r1               ; 0207731C 011082e0
	add      r1, r3, r1               ; 02077320 011083e0
	add      r2, r7, r1               ; 02077324 012087e0
	lsr      r1, r2, #0x10            ; 02077328 2218a0e1
	orr      r1, r1, r2, lsl #16      ; 0207732C 021881e1
	add      r7, r8, r1               ; 02077330 017088e0
	eor      r1, r7, r8               ; 02077334 081027e0
	eor      r1, r5, r1               ; 02077338 011025e0
	add      r1, r1, sl               ; 0207733C 0a1081e0
	add      r0, r0, r1               ; 02077340 010080e0
	add      r1, r6, r0               ; 02077344 001086e0
	lsr      r0, r1, #9               ; 02077348 a104a0e1
	orr      r0, r0, r1, lsl #23      ; 0207734C 810b80e1
	add      r6, r7, r0               ; 02077350 006087e0
	add      fp, fp, #1               ; 02077354 01b08be2
	cmp      fp, #4                   ; 02077358 04005be3
	blt      .loc_02077298            ; 0207735C cdffffba
	; ptr 0x0215194C
	ldr      ip, [pc, #0x120]         ; 02077360 20c19fe5
	mov      sl, #0                   ; 02077364 00a0a0e3
	add      sb, sp, #4               ; 02077368 04908de2
.loc_0207736C:
	; ptr 0x021518CC
	ldr      r0, [pc, #0x118]         ; 0207736C 18019fe5
	mvn      r2, r8                   ; 02077370 0820e0e1
	ldrb     r1, [r0, lr]             ; 02077374 0e10d0e7
	orr      r2, r6, r2               ; 02077378 022086e1
	add      r0, r0, lr               ; 0207737C 0e0080e0
	ldr      r1, [sb, r1, lsl #2]     ; 02077380 011199e7
	eor      r2, r7, r2               ; 02077384 022027e0
	add      r1, r2, r1               ; 02077388 011082e0
	ldr      r3, [ip, lr, lsl #2]     ; 0207738C 0e319ce7
	add      r2, ip, lr, lsl #2       ; 02077390 0e218ce0
	add      r1, r3, r1               ; 02077394 011083e0
	add      r3, r5, r1               ; 02077398 013085e0
	lsr      r1, r3, #0x1a            ; 0207739C 231da0e1
	orr      r1, r1, r3, lsl #6       ; 020773A0 031381e1
	ldrb     r3, [r0, #1]             ; 020773A4 0130d0e5
	add      r5, r6, r1               ; 020773A8 015086e0
	mvn      r4, r7                   ; 020773AC 0740e0e1
	orr      r4, r5, r4               ; 020773B0 044085e1
	ldr      r3, [sb, r3, lsl #2]     ; 020773B4 033199e7
	eor      r4, r6, r4               ; 020773B8 044026e0
	add      r3, r4, r3               ; 020773BC 033084e0
	ldr      r1, [r2, #4]             ; 020773C0 041092e5
	ldr      r4, [r2, #8]             ; 020773C4 084092e5
	add      r1, r1, r3               ; 020773C8 031081e0
	add      r3, r8, r1               ; 020773CC 013088e0
	lsr      r1, r3, #0x16            ; 020773D0 231ba0e1
	orr      r1, r1, r3, lsl #10      ; 020773D4 031581e1
	add      r8, r5, r1               ; 020773D8 018085e0
	ldr      r1, [r2, #0xc]           ; 020773DC 0c1092e5
	mvn      r2, r6                   ; 020773E0 0620e0e1
	orr      r2, r8, r2               ; 020773E4 022088e1
	eor      r3, r5, r2               ; 020773E8 023025e0
	ldrb     r2, [r0, #2]             ; 020773EC 0220d0e5
	ldrb     fp, [r0, #3]             ; 020773F0 03b0d0e5
	mvn      r0, r5                   ; 020773F4 0500e0e1
	ldr      r2, [sb, r2, lsl #2]     ; 020773F8 022199e7
	ldr      fp, [sb, fp, lsl #2]     ; 020773FC 0bb199e7
	add      r2, r3, r2               ; 02077400 022083e0
	add      r2, r4, r2               ; 02077404 022084e0
	add      r3, r7, r2               ; 02077408 023087e0
	lsr      r2, r3, #0x11            ; 0207740C a328a0e1
	orr      r2, r2, r3, lsl #15      ; 02077410 832782e1
	add      r7, r8, r2               ; 02077414 027088e0
	orr      r0, r7, r0               ; 02077418 000087e1
	eor      r0, r8, r0               ; 0207741C 000028e0
	add      r0, r0, fp               ; 02077420 0b0080e0
	add      r0, r1, r0               ; 02077424 000081e0
	add      r1, r6, r0               ; 02077428 001086e0
	lsr      r0, r1, #0xb             ; 0207742C a105a0e1
	orr      r0, r0, r1, lsl #21      ; 02077430 810a80e1
	add      sl, sl, #1               ; 02077434 01a08ae2
	add      r6, r7, r0               ; 02077438 006087e0
	add      lr, lr, #4               ; 0207743C 04e08ee2
	cmp      sl, #4                   ; 02077440 04005ae3
	blt      .loc_0207736C            ; 02077444 c8ffffba
	ldr      r0, [sp]                 ; 02077448 00009de5
	ldr      r3, [r0]                 ; 0207744C 003090e5
	ldr      r2, [r0, #4]             ; 02077450 042090e5
	ldr      r1, [r0, #8]             ; 02077454 081090e5
	add      r4, r3, r5               ; 02077458 054083e0
	add      r3, r2, r6               ; 0207745C 063082e0
	ldr      r0, [r0, #0xc]           ; 02077460 0c0090e5
	add      r2, r1, r7               ; 02077464 072081e0
	add      r1, r0, r8               ; 02077468 081080e0
	ldr      r0, [sp]                 ; 0207746C 00009de5
	str      r4, [r0]                 ; 02077470 004080e5
	str      r3, [r0, #4]             ; 02077474 043080e5
	str      r2, [r0, #8]             ; 02077478 082080e5
	str      r1, [r0, #0xc]           ; 0207747C 0c1080e5
	add      sp, sp, #0x44            ; 02077480 44d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02077484 f08fbde8
	.word    0x0215194C          ; 02077488
	.word    0x021518CC          ; 0207748C


Sub_02077490::
; General logic (not yet identified)
; arm at 0x02077490, 0x48 bytes
; calls: MiCpuFill8
; called from 7 known site(s)
	.arm
	push     {r4, lr}                 ; 02077490 10402de9
	mov      r1, #0                   ; 02077494 0010a0e3
	mov      r2, #0x58                ; 02077498 5820a0e3
	mov      r4, r0                   ; 0207749C 0040a0e1
	bl       MiCpuFill8               ; 020774A0 b842feeb
	ldr      r3, [pc, #0x1c]          ; 020774A4 1c309fe5
	ldr      r2, [pc, #0x1c]          ; 020774A8 1c209fe5
	ldr      r1, [pc, #0x1c]          ; 020774AC 1c109fe5
	ldr      r0, [pc, #0x1c]          ; 020774B0 1c009fe5
	str      r3, [r4]                 ; 020774B4 003084e5
	str      r2, [r4, #4]             ; 020774B8 042084e5
	str      r1, [r4, #8]             ; 020774BC 081084e5
	str      r0, [r4, #0xc]           ; 020774C0 0c0084e5
	pop      {r4, pc}                 ; 020774C4 1080bde8
	.word    0x67452301          ; 020774C8
	.word    0xEFCDAB89          ; 020774CC
	.word    0x98BADCFE          ; 020774D0
	.word    0x10325476          ; 020774D4


Sub_020774D8::
; Contains a loop
; arm at 0x020774D8, 0xB8 bytes
; calls: MiCpuCopy8, Sub_02077090
; called from 8 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020774D8 f0412de9
	mov      r8, r0                   ; 020774DC 0080a0e1
	ldr      r3, [r8, #0x10]          ; 020774E0 103098e5
	mov      r6, r2                   ; 020774E4 0260a0e1
	add      r0, r3, r6, lsl #3       ; 020774E8 860183e0
	str      r0, [r8, #0x10]          ; 020774EC 100088e5
	cmp      r0, r6, lsl #3           ; 020774F0 860150e1
	ldrlo    r0, [r8, #0x14]          ; 020774F4 14009835
	lsr      r2, r3, #3               ; 020774F8 a321a0e1
	addlo    r0, r0, #1               ; 020774FC 01008032
	strlo    r0, [r8, #0x14]          ; 02077500 14008835
	ldr      r0, [r8, #0x14]          ; 02077504 140098e5
	and      r4, r2, #0x3f            ; 02077508 3f4002e2
	rsb      r5, r4, #0x40            ; 0207750C 405064e2
	add      r0, r0, r6, lsr #29      ; 02077510 a60e80e0
	mov      r7, r1                   ; 02077514 0170a0e1
	str      r0, [r8, #0x14]          ; 02077518 140088e5
	cmp      r6, r5                   ; 0207751C 050056e1
	blo      .loc_02077574            ; 02077520 1300003a
	add      r1, r8, #0x18            ; 02077524 181088e2
	mov      r0, r7                   ; 02077528 0700a0e1
	mov      r2, r5                   ; 0207752C 0520a0e1
	add      r1, r1, r4               ; 02077530 041081e0
	bl       MiCpuCopy8               ; 02077534 f142feeb
	mov      r0, r8                   ; 02077538 0800a0e1
	add      r1, r8, #0x18            ; 0207753C 181088e2
	mov      r4, #0                   ; 02077540 0040a0e3
	bl       Sub_02077090             ; 02077544 d1feffeb
	add      r0, r5, #0x3f            ; 02077548 3f0085e2
	cmp      r0, r6                   ; 0207754C 060050e1
	bhs      .loc_02077578            ; 02077550 0800002a
.loc_02077554:
	mov      r0, r8                   ; 02077554 0800a0e1
	add      r1, r7, r5               ; 02077558 051087e0
	bl       Sub_02077090             ; 0207755C cbfeffeb
	add      r5, r5, #0x40            ; 02077560 405085e2
	add      r0, r5, #0x3f            ; 02077564 3f0085e2
	cmp      r0, r6                   ; 02077568 060050e1
	blo      .loc_02077554            ; 0207756C f8ffff3a
	b        .loc_02077578            ; 02077570 000000ea
.loc_02077574:
	mov      r5, #0                   ; 02077574 0050a0e3
.loc_02077578:
	add      r1, r8, #0x18            ; 02077578 181088e2
	add      r0, r7, r5               ; 0207757C 050087e0
	add      r1, r1, r4               ; 02077580 041081e0
	sub      r2, r6, r5               ; 02077584 052046e0
	bl       MiCpuCopy8               ; 02077588 dc42feeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0207758C f081bde8


Sub_02077590::
; General logic (not yet identified)
; arm at 0x02077590, 0x68 bytes
; calls: Sub_02077060, Sub_020774D8
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02077590 38402de9
	mov      r5, r0                   ; 02077594 0050a0e1
	mov      r4, r1                   ; 02077598 0140a0e1
	mov      r0, r4                   ; 0207759C 0400a0e1
	add      r1, r5, #0x10            ; 020775A0 101085e2
	mov      r2, #8                   ; 020775A4 0820a0e3
	bl       Sub_02077060             ; 020775A8 acfeffeb
	ldr      r0, [r5, #0x10]          ; 020775AC 100095e5
	; ptr 0x0215190C
	ldr      r1, [pc, #0x3c]          ; 020775B0 3c109fe5
	lsr      r0, r0, #3               ; 020775B4 a001a0e1
	and      r0, r0, #0x3f            ; 020775B8 3f0000e2
	rsb      r2, r0, #0x38            ; 020775BC 382060e2
	cmp      r0, #0x38                ; 020775C0 380050e3
	rsbge    r2, r0, #0x78            ; 020775C4 782060a2
	mov      r0, r5                   ; 020775C8 0500a0e1
	bl       Sub_020774D8             ; 020775CC c1ffffeb
	mov      r0, r5                   ; 020775D0 0500a0e1
	mov      r1, r4                   ; 020775D4 0410a0e1
	mov      r2, #8                   ; 020775D8 0820a0e3
	bl       Sub_020774D8             ; 020775DC bdffffeb
	mov      r0, r4                   ; 020775E0 0400a0e1
	mov      r1, r5                   ; 020775E4 0510a0e1
	mov      r2, #0x10                ; 020775E8 1020a0e3
	bl       Sub_02077060             ; 020775EC 9bfeffeb
	pop      {r3, r4, r5, pc}         ; 020775F0 3880bde8
	.word    0x0215190C          ; 020775F4


Sub_020775F8::
; Leaf function (calls nothing)
; arm at 0x020775F8, 0x44 bytes
; called from 1 known site(s)
	.arm
	add      r2, r0, #0xd             ; 020775F8 0d2080e2
	add      ip, r0, #2               ; 020775FC 02c080e2
	and      r3, r2, #0xf             ; 02077600 0f3002e2
	eor      r2, r0, #8               ; 02077604 082020e2
	and      ip, ip, #0xf             ; 02077608 0fc00ce2
	ldr      r3, [r1, r3, lsl #2]     ; 0207760C 033191e7
	ldr      r2, [r1, r2, lsl #2]     ; 02077610 022191e7
	ldr      ip, [r1, ip, lsl #2]     ; 02077614 0cc191e7
	eor      r2, r3, r2               ; 02077618 022023e0
	ldr      r3, [r1, r0, lsl #2]     ; 0207761C 003191e7
	eor      r2, ip, r2               ; 02077620 02202ce0
	eor      r3, r3, r2               ; 02077624 023023e0
	lsr      r2, r3, #0x1f            ; 02077628 a32fa0e1
	orr      r2, r2, r3, lsl #1       ; 0207762C 832082e1
	str      r2, [r1, r0, lsl #2]     ; 02077630 002181e7
	mov      r0, r2                   ; 02077634 0200a0e1
	bx       lr                       ; 02077638 1eff2fe1


Memcpy_0207763C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0207763C, 0x44 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0207763C 08402de9
	lsrs     r2, r2, #2               ; 02077640 2221b0e1
	mov      lr, #0                   ; 02077644 00e0a0e3
	popeq    {r3, pc}                 ; 02077648 0880bd08
.loc_0207764C:
	ldr      ip, [r1], #4             ; 0207764C 04c091e4
	add      lr, lr, #1               ; 02077650 01e08ee2
	lsr      r3, ip, #0x18            ; 02077654 2c3ca0e1
	strb     r3, [r0]                 ; 02077658 0030c0e5
	lsr      r3, ip, #0x10            ; 0207765C 2c38a0e1
	strb     r3, [r0, #1]             ; 02077660 0130c0e5
	lsr      r3, ip, #8               ; 02077664 2c34a0e1
	strb     r3, [r0, #2]             ; 02077668 0230c0e5
	strb     ip, [r0, #3]             ; 0207766C 03c0c0e5
	cmp      lr, r2                   ; 02077670 02005ee1
	add      r0, r0, #4               ; 02077674 040080e2
	blo      .loc_0207764C            ; 02077678 f3ffff3a
	pop      {r3, pc}                 ; 0207767C 0880bde8


Memcpy_02077680::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02077680, 0x48 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02077680 38402de9
	mov      r5, #0                   ; 02077684 0050a0e3
	cmp      r2, #0                   ; 02077688 000052e3
	popls    {r3, r4, r5, pc}         ; 0207768C 3880bd98
.loc_02077690:
	add      r4, r1, r5               ; 02077690 054081e0
	ldrb     r3, [r4, #1]             ; 02077694 0130d4e5
	ldrb     ip, [r1, r5]             ; 02077698 05c0d1e7
	ldrb     lr, [r4, #2]             ; 0207769C 02e0d4e5
	lsl      r3, r3, #0x10            ; 020776A0 0338a0e1
	orr      r3, r3, ip, lsl #24      ; 020776A4 0c3c83e1
	ldrb     ip, [r4, #3]             ; 020776A8 03c0d4e5
	orr      r3, r3, lr, lsl #8       ; 020776AC 0e3483e1
	add      r5, r5, #4               ; 020776B0 045085e2
	orr      r3, ip, r3               ; 020776B4 03308ce1
	cmp      r5, r2                   ; 020776B8 020055e1
	str      r3, [r0], #4             ; 020776BC 043080e4
	blo      .loc_02077690            ; 020776C0 f2ffff3a
	pop      {r3, r4, r5, pc}         ; 020776C4 3880bde8


Sub_020776C8::
; Contains a loop
; arm at 0x020776C8, 0x674 bytes
; calls: Memcpy_02077680, Sub_020775F8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020776C8 f84f2de9
	sub      sp, sp, #0x50            ; 020776CC 50d04de2
	str      r0, [sp]                 ; 020776D0 00008de5
	ldr      r3, [sp]                 ; 020776D4 00309de5
	add      r7, sp, #0x10            ; 020776D8 10708de2
	mov      r0, r7                   ; 020776DC 0700a0e1
	mov      r2, #0x40                ; 020776E0 4020a0e3
	ldm      r3, {r5, r6, sl}         ; 020776E4 600493e8
	ldr      r8, [r3, #0xc]           ; 020776E8 0c8093e5
	ldr      sb, [r3, #0x10]          ; 020776EC 109093e5
	bl       Memcpy_02077680          ; 020776F0 e2ffffeb
	mov      r0, #0                   ; 020776F4 0000a0e3
	ldr      r2, [pc, #0x62c]         ; 020776F8 2c269fe5
	mov      r1, r0                   ; 020776FC 0010a0e1
.loc_02077700:
	eor      r3, sl, r8               ; 02077700 08302ae0
	lsr      r4, r5, #0x1b            ; 02077704 a54da0e1
	and      r3, r6, r3               ; 02077708 033006e0
	orr      r4, r4, r5, lsl #5       ; 0207770C 854284e1
	eor      r3, r8, r3               ; 02077710 033028e0
	lsr      fp, r6, #2               ; 02077714 26b1a0e1
	orr      fp, fp, r6, lsl #30      ; 02077718 06bf8be1
	add      r6, r7, r0, lsl #2       ; 0207771C 006187e0
	add      r3, r4, r3               ; 02077720 033084e0
	ldr      ip, [r7, r0, lsl #2]     ; 02077724 00c197e7
	ldr      r4, [r6, #4]             ; 02077728 044096e5
	add      r3, ip, r3               ; 0207772C 03308ce0
	add      r3, r3, r2               ; 02077730 023083e0
	add      sb, sb, r3               ; 02077734 039089e0
	lsr      r3, sb, #0x1b            ; 02077738 a93da0e1
	orr      r3, r3, sb, lsl #5       ; 0207773C 893283e1
	eor      ip, fp, sl               ; 02077740 0ac02be0
	and      ip, r5, ip               ; 02077744 0cc005e0
	eor      ip, sl, ip               ; 02077748 0cc02ae0
	add      r3, r3, ip               ; 0207774C 0c3083e0
	add      r3, r4, r3               ; 02077750 033084e0
	add      r3, r3, r2               ; 02077754 023083e0
	add      r8, r8, r3               ; 02077758 038088e0
	lsr      r3, r5, #2               ; 0207775C 2531a0e1
	orr      r4, r3, r5, lsl #30      ; 02077760 054f83e1
	ldr      r5, [r6, #8]             ; 02077764 085096e5
	lsr      r3, r8, #0x1b            ; 02077768 a83da0e1
	orr      r3, r3, r8, lsl #5       ; 0207776C 883283e1
	eor      ip, r4, fp               ; 02077770 0bc024e0
	and      ip, sb, ip               ; 02077774 0cc009e0
	eor      ip, fp, ip               ; 02077778 0cc02be0
	add      r3, r3, ip               ; 0207777C 0c3083e0
	add      r3, r5, r3               ; 02077780 033085e0
	add      r3, r3, r2               ; 02077784 023083e0
	add      r3, sl, r3               ; 02077788 03308ae0
	lsr      r5, sb, #2               ; 0207778C 2951a0e1
	orr      sb, r5, sb, lsl #30      ; 02077790 099f85e1
	ldr      ip, [r6, #0xc]           ; 02077794 0cc096e5
	ldr      sl, [r6, #0x10]          ; 02077798 10a096e5
	lsr      r5, r3, #0x1b            ; 0207779C a35da0e1
	orr      r5, r5, r3, lsl #5       ; 020777A0 835285e1
	eor      r6, sb, r4               ; 020777A4 046029e0
	and      r6, r8, r6               ; 020777A8 066008e0
	eor      r6, r4, r6               ; 020777AC 066024e0
	add      r5, r5, r6               ; 020777B0 065085e0
	add      r5, ip, r5               ; 020777B4 05508ce0
	add      r5, r5, r2               ; 020777B8 025085e0
	add      r6, fp, r5               ; 020777BC 05608be0
	lsr      r5, r8, #2               ; 020777C0 2851a0e1
	orr      r8, r5, r8, lsl #30      ; 020777C4 088f85e1
	lsr      r5, r6, #0x1b            ; 020777C8 a65da0e1
	orr      r5, r5, r6, lsl #5       ; 020777CC 865285e1
	eor      fp, r8, sb               ; 020777D0 09b028e0
	and      fp, r3, fp               ; 020777D4 0bb003e0
	eor      fp, sb, fp               ; 020777D8 0bb029e0
	add      r5, r5, fp               ; 020777DC 0b5085e0
	add      r5, sl, r5               ; 020777E0 05508ae0
	add      r5, r5, r2               ; 020777E4 025085e0
	add      r5, r4, r5               ; 020777E8 055084e0
	lsr      r4, r3, #2               ; 020777EC 2341a0e1
	orr      sl, r4, r3, lsl #30      ; 020777F0 03af84e1
	add      r0, r0, #5               ; 020777F4 050080e2
	add      r1, r1, #1               ; 020777F8 011081e2
	cmp      r1, #3                   ; 020777FC 030051e3
	blt      .loc_02077700            ; 02077800 beffffba
	eor      r0, sl, r8               ; 02077804 08002ae0
	lsr      r1, r5, #0x1b            ; 02077808 a51da0e1
	and      r0, r6, r0               ; 0207780C 000006e0
	orr      r3, r1, r5, lsl #5       ; 02077810 853281e1
	eor      r1, r8, r0               ; 02077814 001028e0
	mov      r0, #0                   ; 02077818 0000a0e3
	str      r0, [sp, #4]             ; 0207781C 04008de5
	add      r0, r3, r1               ; 02077820 010083e0
	ldr      fp, [sp, #0x4c]          ; 02077824 4cb09de5
	lsr      r2, r6, #2               ; 02077828 2621a0e1
	ldr      r4, [pc, #0x4f8]         ; 0207782C f8449fe5
	add      r0, fp, r0               ; 02077830 00008be0
	add      r3, r0, r4               ; 02077834 043080e0
	ldr      r0, [sp, #4]             ; 02077838 04009de5
	mov      r1, r7                   ; 0207783C 0710a0e1
	orr      r6, r2, r6, lsl #30      ; 02077840 066f82e1
	add      sb, sb, r3               ; 02077844 039089e0
	bl       Sub_020775F8             ; 02077848 6affffeb
	eor      r1, r6, sl               ; 0207784C 0a1026e0
	lsr      r2, sb, #0x1b            ; 02077850 a92da0e1
	and      r1, r5, r1               ; 02077854 011005e0
	orr      r2, r2, sb, lsl #5       ; 02077858 892282e1
	eor      r1, sl, r1               ; 0207785C 01102ae0
	add      r1, r2, r1               ; 02077860 011082e0
	add      r1, r1, r0               ; 02077864 001081e0
	lsr      r0, r5, #2               ; 02077868 2501a0e1
	orr      r5, r0, r5, lsl #30      ; 0207786C 055f80e1
	add      r0, r1, r4               ; 02077870 040081e0
	add      r8, r8, r0               ; 02077874 008088e0
	mov      r1, r7                   ; 02077878 0710a0e1
	mov      r0, #1                   ; 0207787C 0100a0e3
	bl       Sub_020775F8             ; 02077880 5cffffeb
	lsr      r1, r8, #0x1b            ; 02077884 a81da0e1
	orr      r2, r1, r8, lsl #5       ; 02077888 882281e1
	eor      r1, r5, r6               ; 0207788C 061025e0
	and      r1, sb, r1               ; 02077890 011009e0
	eor      r1, r6, r1               ; 02077894 011026e0
	add      r1, r2, r1               ; 02077898 011082e0
	add      r0, r1, r0               ; 0207789C 000081e0
	add      r0, r0, r4               ; 020778A0 040080e0
	add      sl, sl, r0               ; 020778A4 00a08ae0
	lsr      r0, sb, #2               ; 020778A8 2901a0e1
	orr      sb, r0, sb, lsl #30      ; 020778AC 099f80e1
	mov      r0, #2                   ; 020778B0 0200a0e3
	mov      r1, r7                   ; 020778B4 0710a0e1
	bl       Sub_020775F8             ; 020778B8 4effffeb
	lsr      r2, sl, #0x1b            ; 020778BC aa2da0e1
	orr      r3, r2, sl, lsl #5       ; 020778C0 8a3282e1
	eor      r2, sb, r5               ; 020778C4 052029e0
	and      r2, r8, r2               ; 020778C8 022008e0
	eor      r2, r5, r2               ; 020778CC 022025e0
	add      r2, r3, r2               ; 020778D0 022083e0
	add      r0, r2, r0               ; 020778D4 000082e0
	add      r0, r0, r4               ; 020778D8 040080e0
	add      r6, r6, r0               ; 020778DC 006086e0
	lsr      r0, r8, #2               ; 020778E0 2801a0e1
	orr      r8, r0, r8, lsl #30      ; 020778E4 088f80e1
	mov      r1, r7                   ; 020778E8 0710a0e1
	mov      r0, #3                   ; 020778EC 0300a0e3
	bl       Sub_020775F8             ; 020778F0 40ffffeb
	lsr      r1, r6, #0x1b            ; 020778F4 a61da0e1
	orr      r2, r1, r6, lsl #5       ; 020778F8 862281e1
	eor      r1, r8, sb               ; 020778FC 091028e0
	and      r1, sl, r1               ; 02077900 01100ae0
	eor      r1, sb, r1               ; 02077904 011029e0
	add      r1, r2, r1               ; 02077908 011082e0
	add      r0, r1, r0               ; 0207790C 000081e0
	add      r0, r0, r4               ; 02077910 040080e0
	add      r5, r5, r0               ; 02077914 005085e0
	lsr      r0, sl, #2               ; 02077918 2a01a0e1
	orr      r7, r0, sl, lsl #30      ; 0207791C 0a7f80e1
	ldr      r4, [pc, #0x408]         ; 02077920 08449fe5
	mov      sl, #4                   ; 02077924 04a0a0e3
	add      fp, sp, #0x10            ; 02077928 10b08de2
.loc_0207792C:
	mov      r0, sl                   ; 0207792C 0a00a0e1
	mov      r1, fp                   ; 02077930 0b10a0e1
	bl       Sub_020775F8             ; 02077934 2fffffeb
	lsr      r2, r5, #0x1b            ; 02077938 a52da0e1
	eor      r1, r6, r7               ; 0207793C 071026e0
	orr      r2, r2, r5, lsl #5       ; 02077940 852282e1
	eor      r1, r8, r1               ; 02077944 011028e0
	add      r1, r2, r1               ; 02077948 011082e0
	add      r0, r1, r0               ; 0207794C 000081e0
	add      r1, r0, r4               ; 02077950 041080e0
	lsr      r0, r6, #2               ; 02077954 2601a0e1
	add      sb, sb, r1               ; 02077958 019089e0
	orr      r6, r0, r6, lsl #30      ; 0207795C 066f80e1
	add      r0, sl, #1               ; 02077960 01008ae2
	mov      r1, fp                   ; 02077964 0b10a0e1
	bl       Sub_020775F8             ; 02077968 22ffffeb
	lsr      r1, sb, #0x1b            ; 0207796C a91da0e1
	orr      r2, r1, sb, lsl #5       ; 02077970 892281e1
	eor      r1, r5, r6               ; 02077974 061025e0
	eor      r1, r7, r1               ; 02077978 011027e0
	add      r1, r2, r1               ; 0207797C 011082e0
	add      r0, r1, r0               ; 02077980 000081e0
	add      r0, r0, r4               ; 02077984 040080e0
	add      r8, r8, r0               ; 02077988 008088e0
	lsr      r0, r5, #2               ; 0207798C 2501a0e1
	orr      r5, r0, r5, lsl #30      ; 02077990 055f80e1
	add      r0, sl, #2               ; 02077994 02008ae2
	and      sl, r0, #0xf             ; 02077998 0fa000e2
	mov      r0, sl                   ; 0207799C 0a00a0e1
	mov      r1, fp                   ; 020779A0 0b10a0e1
	bl       Sub_020775F8             ; 020779A4 13ffffeb
	lsr      r1, r8, #0x1b            ; 020779A8 a81da0e1
	orr      r2, r1, r8, lsl #5       ; 020779AC 882281e1
	eor      r1, sb, r5               ; 020779B0 051029e0
	eor      r1, r6, r1               ; 020779B4 011026e0
	add      r1, r2, r1               ; 020779B8 011082e0
	add      r0, r1, r0               ; 020779BC 000081e0
	add      r0, r0, r4               ; 020779C0 040080e0
	add      r7, r7, r0               ; 020779C4 007087e0
	lsr      r0, sb, #2               ; 020779C8 2901a0e1
	orr      sb, r0, sb, lsl #30      ; 020779CC 099f80e1
	add      r0, sl, #1               ; 020779D0 01008ae2
	mov      r1, fp                   ; 020779D4 0b10a0e1
	bl       Sub_020775F8             ; 020779D8 06ffffeb
	lsr      r1, r7, #0x1b            ; 020779DC a71da0e1
	orr      r2, r1, r7, lsl #5       ; 020779E0 872281e1
	eor      r1, r8, sb               ; 020779E4 091028e0
	eor      r1, r5, r1               ; 020779E8 011025e0
	add      r1, r2, r1               ; 020779EC 011082e0
	add      r0, r1, r0               ; 020779F0 000081e0
	add      r0, r0, r4               ; 020779F4 040080e0
	add      r6, r6, r0               ; 020779F8 006086e0
	lsr      r0, r8, #2               ; 020779FC 2801a0e1
	orr      r8, r0, r8, lsl #30      ; 02077A00 088f80e1
	add      r0, sl, #2               ; 02077A04 02008ae2
	mov      r1, fp                   ; 02077A08 0b10a0e1
	bl       Sub_020775F8             ; 02077A0C f9feffeb
	lsr      r1, r6, #0x1b            ; 02077A10 a61da0e1
	orr      r2, r1, r6, lsl #5       ; 02077A14 862281e1
	eor      r1, r7, r8               ; 02077A18 081027e0
	eor      r1, sb, r1               ; 02077A1C 011029e0
	add      r1, r2, r1               ; 02077A20 011082e0
	add      r0, r1, r0               ; 02077A24 000081e0
	add      r0, r0, r4               ; 02077A28 040080e0
	add      r5, r5, r0               ; 02077A2C 005085e0
	lsr      r0, r7, #2               ; 02077A30 2701a0e1
	orr      r7, r0, r7, lsl #30      ; 02077A34 077f80e1
	ldr      r0, [sp, #4]             ; 02077A38 04009de5
	add      sl, sl, #3               ; 02077A3C 03a08ae2
	add      r0, r0, #1               ; 02077A40 010080e2
	str      r0, [sp, #4]             ; 02077A44 04008de5
	cmp      r0, #4                   ; 02077A48 040050e3
	blt      .loc_0207792C            ; 02077A4C b6ffffba
	mov      r0, #0                   ; 02077A50 0000a0e3
	ldr      r4, [pc, #0x2d8]         ; 02077A54 d8429fe5
	str      r0, [sp, #8]             ; 02077A58 08008de5
	add      fp, sp, #0x10            ; 02077A5C 10b08de2
.loc_02077A60:
	mov      r0, sl                   ; 02077A60 0a00a0e1
	mov      r1, fp                   ; 02077A64 0b10a0e1
	bl       Sub_020775F8             ; 02077A68 e2feffeb
	orr      r2, r7, r8               ; 02077A6C 082087e1
	lsr      r1, r5, #0x1b            ; 02077A70 a51da0e1
	and      r3, r6, r2               ; 02077A74 023006e0
	and      r2, r7, r8               ; 02077A78 082007e0
	orr      r1, r1, r5, lsl #5       ; 02077A7C 851281e1
	orr      r2, r3, r2               ; 02077A80 022083e1
	add      r1, r1, r2               ; 02077A84 021081e0
	add      r1, r1, r0               ; 02077A88 001081e0
	lsr      r0, r6, #2               ; 02077A8C 2601a0e1
	add      r1, r1, r4               ; 02077A90 041081e0
	add      sb, sb, r1               ; 02077A94 019089e0
	orr      r6, r0, r6, lsl #30      ; 02077A98 066f80e1
	add      r0, sl, #1               ; 02077A9C 01008ae2
	mov      r1, fp                   ; 02077AA0 0b10a0e1
	bl       Sub_020775F8             ; 02077AA4 d3feffeb
	orr      r2, r6, r7               ; 02077AA8 072086e1
	lsr      r1, sb, #0x1b            ; 02077AAC a91da0e1
	and      r3, r5, r2               ; 02077AB0 023005e0
	and      r2, r6, r7               ; 02077AB4 072006e0
	orr      r1, r1, sb, lsl #5       ; 02077AB8 891281e1
	orr      r2, r3, r2               ; 02077ABC 022083e1
	add      r1, r1, r2               ; 02077AC0 021081e0
	add      r0, r1, r0               ; 02077AC4 000081e0
	add      r0, r0, r4               ; 02077AC8 040080e0
	add      r8, r8, r0               ; 02077ACC 008088e0
	lsr      r0, r5, #2               ; 02077AD0 2501a0e1
	orr      r5, r0, r5, lsl #30      ; 02077AD4 055f80e1
	add      r0, sl, #2               ; 02077AD8 02008ae2
	mov      r1, fp                   ; 02077ADC 0b10a0e1
	bl       Sub_020775F8             ; 02077AE0 c4feffeb
	orr      r2, r5, r6               ; 02077AE4 062085e1
	lsr      r1, r8, #0x1b            ; 02077AE8 a81da0e1
	and      r3, sb, r2               ; 02077AEC 023009e0
	and      r2, r5, r6               ; 02077AF0 062005e0
	orr      r1, r1, r8, lsl #5       ; 02077AF4 881281e1
	orr      r2, r3, r2               ; 02077AF8 022083e1
	add      r1, r1, r2               ; 02077AFC 021081e0
	add      r0, r1, r0               ; 02077B00 000081e0
	add      r0, r0, r4               ; 02077B04 040080e0
	add      r7, r7, r0               ; 02077B08 007087e0
	lsr      r0, sb, #2               ; 02077B0C 2901a0e1
	orr      sb, r0, sb, lsl #30      ; 02077B10 099f80e1
	add      r0, sl, #3               ; 02077B14 03008ae2
	and      sl, r0, #0xf             ; 02077B18 0fa000e2
	mov      r0, sl                   ; 02077B1C 0a00a0e1
	mov      r1, fp                   ; 02077B20 0b10a0e1
	bl       Sub_020775F8             ; 02077B24 b3feffeb
	orr      r2, sb, r5               ; 02077B28 052089e1
	lsr      r1, r7, #0x1b            ; 02077B2C a71da0e1
	and      r3, r8, r2               ; 02077B30 023008e0
	and      r2, sb, r5               ; 02077B34 052009e0
	orr      r1, r1, r7, lsl #5       ; 02077B38 871281e1
	orr      r2, r3, r2               ; 02077B3C 022083e1
	add      r1, r1, r2               ; 02077B40 021081e0
	add      r0, r1, r0               ; 02077B44 000081e0
	add      r0, r0, r4               ; 02077B48 040080e0
	add      r6, r6, r0               ; 02077B4C 006086e0
	lsr      r0, r8, #2               ; 02077B50 2801a0e1
	orr      r8, r0, r8, lsl #30      ; 02077B54 088f80e1
	add      r0, sl, #1               ; 02077B58 01008ae2
	mov      r1, fp                   ; 02077B5C 0b10a0e1
	bl       Sub_020775F8             ; 02077B60 a4feffeb
	orr      r2, r8, sb               ; 02077B64 092088e1
	lsr      r1, r6, #0x1b            ; 02077B68 a61da0e1
	and      r3, r7, r2               ; 02077B6C 023007e0
	and      r2, r8, sb               ; 02077B70 092008e0
	orr      r1, r1, r6, lsl #5       ; 02077B74 861281e1
	orr      r2, r3, r2               ; 02077B78 022083e1
	add      r1, r1, r2               ; 02077B7C 021081e0
	add      r0, r1, r0               ; 02077B80 000081e0
	add      r0, r0, r4               ; 02077B84 040080e0
	add      r5, r5, r0               ; 02077B88 005085e0
	lsr      r0, r7, #2               ; 02077B8C 2701a0e1
	orr      r7, r0, r7, lsl #30      ; 02077B90 077f80e1
	ldr      r0, [sp, #8]             ; 02077B94 08009de5
	add      sl, sl, #2               ; 02077B98 02a08ae2
	add      r0, r0, #1               ; 02077B9C 010080e2
	str      r0, [sp, #8]             ; 02077BA0 08008de5
	cmp      r0, #4                   ; 02077BA4 040050e3
	blt      .loc_02077A60            ; 02077BA8 acffffba
	mov      r0, #0                   ; 02077BAC 0000a0e3
	ldr      r4, [pc, #0x180]         ; 02077BB0 80419fe5
	str      r0, [sp, #0xc]           ; 02077BB4 0c008de5
	add      fp, sp, #0x10            ; 02077BB8 10b08de2
.loc_02077BBC:
	mov      r0, sl                   ; 02077BBC 0a00a0e1
	mov      r1, fp                   ; 02077BC0 0b10a0e1
	bl       Sub_020775F8             ; 02077BC4 8bfeffeb
	lsr      r2, r5, #0x1b            ; 02077BC8 a52da0e1
	eor      r1, r6, r7               ; 02077BCC 071026e0
	orr      r2, r2, r5, lsl #5       ; 02077BD0 852282e1
	eor      r1, r8, r1               ; 02077BD4 011028e0
	add      r1, r2, r1               ; 02077BD8 011082e0
	add      r0, r1, r0               ; 02077BDC 000081e0
	add      r1, r0, r4               ; 02077BE0 041080e0
	lsr      r0, r6, #2               ; 02077BE4 2601a0e1
	add      sb, sb, r1               ; 02077BE8 019089e0
	orr      r6, r0, r6, lsl #30      ; 02077BEC 066f80e1
	add      r0, sl, #1               ; 02077BF0 01008ae2
	mov      r1, fp                   ; 02077BF4 0b10a0e1
	bl       Sub_020775F8             ; 02077BF8 7efeffeb
	lsr      r1, sb, #0x1b            ; 02077BFC a91da0e1
	orr      r2, r1, sb, lsl #5       ; 02077C00 892281e1
	eor      r1, r5, r6               ; 02077C04 061025e0
	eor      r1, r7, r1               ; 02077C08 011027e0
	add      r1, r2, r1               ; 02077C0C 011082e0
	add      r0, r1, r0               ; 02077C10 000081e0
	add      r0, r0, r4               ; 02077C14 040080e0
	add      r8, r8, r0               ; 02077C18 008088e0
	lsr      r0, r5, #2               ; 02077C1C 2501a0e1
	orr      r5, r0, r5, lsl #30      ; 02077C20 055f80e1
	add      r0, sl, #2               ; 02077C24 02008ae2
	mov      r1, fp                   ; 02077C28 0b10a0e1
	bl       Sub_020775F8             ; 02077C2C 71feffeb
	lsr      r1, r8, #0x1b            ; 02077C30 a81da0e1
	orr      r2, r1, r8, lsl #5       ; 02077C34 882281e1
	eor      r1, sb, r5               ; 02077C38 051029e0
	eor      r1, r6, r1               ; 02077C3C 011026e0
	add      r1, r2, r1               ; 02077C40 011082e0
	add      r0, r1, r0               ; 02077C44 000081e0
	add      r0, r0, r4               ; 02077C48 040080e0
	add      r7, r7, r0               ; 02077C4C 007087e0
	lsr      r0, sb, #2               ; 02077C50 2901a0e1
	orr      sb, r0, sb, lsl #30      ; 02077C54 099f80e1
	add      r0, sl, #3               ; 02077C58 03008ae2
	mov      r1, fp                   ; 02077C5C 0b10a0e1
	bl       Sub_020775F8             ; 02077C60 64feffeb
	lsr      r1, r7, #0x1b            ; 02077C64 a71da0e1
	orr      r2, r1, r7, lsl #5       ; 02077C68 872281e1
	eor      r1, r8, sb               ; 02077C6C 091028e0
	eor      r1, r5, r1               ; 02077C70 011025e0
	add      r1, r2, r1               ; 02077C74 011082e0
	add      r0, r1, r0               ; 02077C78 000081e0
	add      r0, r0, r4               ; 02077C7C 040080e0
	add      r6, r6, r0               ; 02077C80 006086e0
	lsr      r0, r8, #2               ; 02077C84 2801a0e1
	orr      r8, r0, r8, lsl #30      ; 02077C88 088f80e1
	add      r0, sl, #4               ; 02077C8C 04008ae2
	and      sl, r0, #0xf             ; 02077C90 0fa000e2
	mov      r0, sl                   ; 02077C94 0a00a0e1
	mov      r1, fp                   ; 02077C98 0b10a0e1
	bl       Sub_020775F8             ; 02077C9C 55feffeb
	lsr      r1, r6, #0x1b            ; 02077CA0 a61da0e1
	orr      r2, r1, r6, lsl #5       ; 02077CA4 862281e1
	eor      r1, r7, r8               ; 02077CA8 081027e0
	eor      r1, sb, r1               ; 02077CAC 011029e0
	add      r1, r2, r1               ; 02077CB0 011082e0
	add      r0, r1, r0               ; 02077CB4 000081e0
	add      r0, r0, r4               ; 02077CB8 040080e0
	add      r5, r5, r0               ; 02077CBC 005085e0
	lsr      r0, r7, #2               ; 02077CC0 2701a0e1
	orr      r7, r0, r7, lsl #30      ; 02077CC4 077f80e1
	ldr      r0, [sp, #0xc]           ; 02077CC8 0c009de5
	add      sl, sl, #1               ; 02077CCC 01a08ae2
	add      r0, r0, #1               ; 02077CD0 010080e2
	str      r0, [sp, #0xc]           ; 02077CD4 0c008de5
	cmp      r0, #4                   ; 02077CD8 040050e3
	blt      .loc_02077BBC            ; 02077CDC b6ffffba
	ldr      r0, [sp]                 ; 02077CE0 00009de5
	ldr      r2, [sp]                 ; 02077CE4 00209de5
	ldr      r1, [r0]                 ; 02077CE8 001090e5
	ldr      r0, [r0, #4]             ; 02077CEC 040090e5
	ldr      r4, [r2, #8]             ; 02077CF0 084092e5
	ldr      r3, [r2, #0xc]           ; 02077CF4 0c3092e5
	ldr      r2, [r2, #0x10]          ; 02077CF8 102092e5
	add      r1, r1, r5               ; 02077CFC 051081e0
	add      r5, r0, r6               ; 02077D00 065080e0
	ldr      r0, [sp]                 ; 02077D04 00009de5
	add      r4, r4, r7               ; 02077D08 074084e0
	stm      r0, {r1, r5}             ; 02077D0C 220080e8
	add      r3, r3, r8               ; 02077D10 083083e0
	add      r2, r2, sb               ; 02077D14 092082e0
	str      r4, [r0, #8]             ; 02077D18 084080e5
	str      r3, [r0, #0xc]           ; 02077D1C 0c3080e5
	str      r2, [r0, #0x10]          ; 02077D20 102080e5
	add      sp, sp, #0x50            ; 02077D24 50d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02077D28 f88fbde8
	.word    0x5A827999          ; 02077D2C
	.word    0x6ED9EBA1          ; 02077D30
	.word    0x8F1BBCDC          ; 02077D34
	.word    0xCA62C1D6          ; 02077D38


Sub_02077D3C::
; General logic (not yet identified)
; arm at 0x02077D3C, 0x54 bytes
; calls: MiCpuFill8
; called from 9 known site(s)
	.arm
	push     {r4, lr}                 ; 02077D3C 10402de9
	mov      r1, #0                   ; 02077D40 0010a0e3
	mov      r2, #0x5c                ; 02077D44 5c20a0e3
	mov      r4, r0                   ; 02077D48 0040a0e1
	bl       MiCpuFill8               ; 02077D4C 8d40feeb
	ldr      ip, [pc, #0x24]          ; 02077D50 24c09fe5
	ldr      r3, [pc, #0x24]          ; 02077D54 24309fe5
	ldr      r2, [pc, #0x24]          ; 02077D58 24209fe5
	ldr      r1, [pc, #0x24]          ; 02077D5C 24109fe5
	ldr      r0, [pc, #0x24]          ; 02077D60 24009fe5
	str      ip, [r4]                 ; 02077D64 00c084e5
	str      r3, [r4, #4]             ; 02077D68 043084e5
	str      r2, [r4, #8]             ; 02077D6C 082084e5
	str      r1, [r4, #0xc]           ; 02077D70 0c1084e5
	str      r0, [r4, #0x10]          ; 02077D74 100084e5
	pop      {r4, pc}                 ; 02077D78 1080bde8
	.word    0x67452301          ; 02077D7C
	.word    0xEFCDAB89          ; 02077D80
	.word    0x98BADCFE          ; 02077D84
	.word    0x10325476          ; 02077D88
	.word    0xC3D2E1F0          ; 02077D8C


Sub_02077D90::
; Contains a loop
; arm at 0x02077D90, 0xB8 bytes
; calls: MiCpuCopy8, Sub_020776C8
; called from 11 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02077D90 f0412de9
	mov      r8, r0                   ; 02077D94 0080a0e1
	ldr      r3, [r8, #0x18]          ; 02077D98 183098e5
	mov      r6, r2                   ; 02077D9C 0260a0e1
	add      r0, r3, r6, lsl #3       ; 02077DA0 860183e0
	str      r0, [r8, #0x18]          ; 02077DA4 180088e5
	cmp      r0, r6, lsl #3           ; 02077DA8 860150e1
	ldrlo    r0, [r8, #0x14]          ; 02077DAC 14009835
	lsr      r2, r3, #3               ; 02077DB0 a321a0e1
	addlo    r0, r0, #1               ; 02077DB4 01008032
	strlo    r0, [r8, #0x14]          ; 02077DB8 14008835
	ldr      r0, [r8, #0x14]          ; 02077DBC 140098e5
	and      r4, r2, #0x3f            ; 02077DC0 3f4002e2
	rsb      r5, r4, #0x40            ; 02077DC4 405064e2
	add      r0, r0, r6, lsr #29      ; 02077DC8 a60e80e0
	mov      r7, r1                   ; 02077DCC 0170a0e1
	str      r0, [r8, #0x14]          ; 02077DD0 140088e5
	cmp      r6, r5                   ; 02077DD4 050056e1
	blo      .loc_02077E2C            ; 02077DD8 1300003a
	add      r1, r8, #0x1c            ; 02077DDC 1c1088e2
	mov      r0, r7                   ; 02077DE0 0700a0e1
	mov      r2, r5                   ; 02077DE4 0520a0e1
	add      r1, r1, r4               ; 02077DE8 041081e0
	bl       MiCpuCopy8               ; 02077DEC c340feeb
	mov      r0, r8                   ; 02077DF0 0800a0e1
	add      r1, r8, #0x1c            ; 02077DF4 1c1088e2
	mov      r4, #0                   ; 02077DF8 0040a0e3
	bl       Sub_020776C8             ; 02077DFC 31feffeb
	add      r0, r5, #0x3f            ; 02077E00 3f0085e2
	cmp      r0, r6                   ; 02077E04 060050e1
	bhs      .loc_02077E30            ; 02077E08 0800002a
.loc_02077E0C:
	mov      r0, r8                   ; 02077E0C 0800a0e1
	add      r1, r7, r5               ; 02077E10 051087e0
	bl       Sub_020776C8             ; 02077E14 2bfeffeb
	add      r5, r5, #0x40            ; 02077E18 405085e2
	add      r0, r5, #0x3f            ; 02077E1C 3f0085e2
	cmp      r0, r6                   ; 02077E20 060050e1
	blo      .loc_02077E0C            ; 02077E24 f8ffff3a
	b        .loc_02077E30            ; 02077E28 000000ea
.loc_02077E2C:
	mov      r5, #0                   ; 02077E2C 0050a0e3
.loc_02077E30:
	add      r1, r8, #0x1c            ; 02077E30 1c1088e2
	add      r0, r7, r5               ; 02077E34 050087e0
	add      r1, r1, r4               ; 02077E38 041081e0
	sub      r2, r6, r5               ; 02077E3C 052046e0
	bl       MiCpuCopy8               ; 02077E40 ae40feeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02077E44 f081bde8


Sub_02077E48::
; General logic (not yet identified)
; arm at 0x02077E48, 0x68 bytes
; calls: Memcpy_0207763C, Sub_02077D90
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02077E48 38402de9
	mov      r5, r0                   ; 02077E4C 0050a0e1
	mov      r4, r1                   ; 02077E50 0140a0e1
	mov      r0, r4                   ; 02077E54 0400a0e1
	add      r1, r5, #0x14            ; 02077E58 141085e2
	mov      r2, #8                   ; 02077E5C 0820a0e3
	bl       Memcpy_0207763C          ; 02077E60 f5fdffeb
	ldr      r0, [r5, #0x18]          ; 02077E64 180095e5
	; ptr 0x02151A4C
	ldr      r1, [pc, #0x3c]          ; 02077E68 3c109fe5
	lsr      r0, r0, #3               ; 02077E6C a001a0e1
	and      r0, r0, #0x3f            ; 02077E70 3f0000e2
	rsb      r2, r0, #0x38            ; 02077E74 382060e2
	cmp      r0, #0x38                ; 02077E78 380050e3
	rsbge    r2, r0, #0x78            ; 02077E7C 782060a2
	mov      r0, r5                   ; 02077E80 0500a0e1
	bl       Sub_02077D90             ; 02077E84 c1ffffeb
	mov      r0, r5                   ; 02077E88 0500a0e1
	mov      r1, r4                   ; 02077E8C 0410a0e1
	mov      r2, #8                   ; 02077E90 0820a0e3
	bl       Sub_02077D90             ; 02077E94 bdffffeb
	mov      r0, r4                   ; 02077E98 0400a0e1
	mov      r1, r5                   ; 02077E9C 0510a0e1
	mov      r2, #0x14                ; 02077EA0 1420a0e3
	bl       Memcpy_0207763C          ; 02077EA4 e4fdffeb
	pop      {r3, r4, r5, pc}         ; 02077EA8 3880bde8
	.word    0x02151A4C          ; 02077EAC


Sub_02077EB0::
; General logic (not yet identified)
; arm at 0x02077EB0, 0x30 bytes
; calls: Sub_02077D90, Memcpy_0207763C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02077EB0 38402de9
	mov      r4, r1                   ; 02077EB4 0140a0e1
	; ptr 0x02151A4D
	ldr      r1, [pc, #0x1c]          ; 02077EB8 1c109fe5
	mov      r5, r0                   ; 02077EBC 0050a0e1
	mov      r2, #0x2c                ; 02077EC0 2c20a0e3
	bl       Sub_02077D90             ; 02077EC4 b1ffffeb
	mov      r0, r4                   ; 02077EC8 0400a0e1
	mov      r1, r5                   ; 02077ECC 0510a0e1
	mov      r2, #0x14                ; 02077ED0 1420a0e3
	bl       Memcpy_0207763C          ; 02077ED4 d8fdffeb
	pop      {r3, r4, r5, pc}         ; 02077ED8 3880bde8
	.word    0x02151A4D          ; 02077EDC


Memcpy_02077EE0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02077EE0, 0x78 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02077EE0 f8402de9
	mov      r3, #0                   ; 02077EE4 0030a0e3
	strb     r3, [r0]                 ; 02077EE8 0030c0e5
	strb     r3, [r0, #1]             ; 02077EEC 0130c0e5
	add      r4, r0, #2               ; 02077EF0 024080e2
.loc_02077EF4:
	strb     r3, [r4, r3]             ; 02077EF4 0330c4e7
	add      r3, r3, #1               ; 02077EF8 013083e2
	cmp      r3, #0x100               ; 02077EFC 010c53e3
	blt      .loc_02077EF4            ; 02077F00 fbffffba
	mov      r6, #0                   ; 02077F04 0060a0e3
	mov      r5, r6                   ; 02077F08 0650a0e1
	mov      r7, r6                   ; 02077F0C 0670a0e1
	mov      r0, r6                   ; 02077F10 0600a0e1
.loc_02077F14:
	ldrb     lr, [r4, r7]             ; 02077F14 07e0d4e7
	ldrb     ip, [r1, r6]             ; 02077F18 06c0d1e7
	add      r3, r6, #1               ; 02077F1C 013086e2
	and      r6, r3, #0xff            ; 02077F20 ff6003e2
	add      r3, lr, ip               ; 02077F24 0c308ee0
	and      r3, r3, #0xff            ; 02077F28 ff3003e2
	add      r3, r5, r3               ; 02077F2C 033085e0
	and      r5, r3, #0xff            ; 02077F30 ff5003e2
	ldrb     r3, [r4, r5]             ; 02077F34 0530d4e7
	cmp      r6, r2                   ; 02077F38 020056e1
	movge    r6, r0                   ; 02077F3C 0060a0a1
	strb     r3, [r4, r7]             ; 02077F40 0730c4e7
	add      r7, r7, #1               ; 02077F44 017087e2
	strb     lr, [r4, r5]             ; 02077F48 05e0c4e7
	cmp      r7, #0x100               ; 02077F4C 010c57e3
	blt      .loc_02077F14            ; 02077F50 efffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 02077F54 f880bde8


Memcpy_02077F58::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02077F58, 0x6C bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02077F58 70402de9
	cmp      r2, #0                   ; 02077F5C 000052e3
	add      r4, r0, #2               ; 02077F60 024080e2
	ldrb     ip, [r0]                 ; 02077F64 00c0d0e5
	ldrb     lr, [r0, #1]             ; 02077F68 01e0d0e5
	mov      r3, #0                   ; 02077F6C 0030a0e3
	ble      .loc_02077FB8            ; 02077F70 100000da
.loc_02077F74:
	add      r5, ip, #1               ; 02077F74 01508ce2
	and      ip, r5, #0xff            ; 02077F78 ffc005e2
	ldrb     r6, [r4, ip]             ; 02077F7C 0c60d4e7
	add      r5, lr, r6               ; 02077F80 06508ee0
	and      lr, r5, #0xff            ; 02077F84 ffe005e2
	ldrb     r5, [r4, lr]             ; 02077F88 0e50d4e7
	strb     r5, [r4, ip]             ; 02077F8C 0c50c4e7
	add      r5, r6, r5               ; 02077F90 055086e0
	strb     r6, [r4, lr]             ; 02077F94 0e60c4e7
	and      r5, r5, #0xff            ; 02077F98 ff5005e2
	ldrb     r6, [r1, r3]             ; 02077F9C 0360d1e7
	ldrb     r5, [r4, r5]             ; 02077FA0 0550d4e7
	eor      r5, r6, r5               ; 02077FA4 055026e0
	strb     r5, [r1, r3]             ; 02077FA8 0350c1e7
	add      r3, r3, #1               ; 02077FAC 013083e2
	cmp      r3, r2                   ; 02077FB0 020053e1
	blt      .loc_02077F74            ; 02077FB4 eeffffba
.loc_02077FB8:
	strb     ip, [r0]                 ; 02077FB8 00c0c0e5
	strb     lr, [r0, #1]             ; 02077FBC 01e0c0e5
	pop      {r4, r5, r6, pc}         ; 02077FC0 7080bde8


Strlen_02077FC4::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02077FC4, 0x28 bytes, class: strlen
; called from 9 known site(s)
	.arm
	b        .loc_02077FCC            ; 02077FC4 000000ea
.loc_02077FC8:
	sub      r1, r1, #1               ; 02077FC8 011041e2
.loc_02077FCC:
	cmp      r1, #0                   ; 02077FCC 000051e3
	beq      .loc_02077FE4            ; 02077FD0 0300000a
	add      r2, r0, r1, lsl #1       ; 02077FD4 812080e0
	ldrh     r2, [r2, #-2]            ; 02077FD8 b22052e1
	cmp      r2, #0                   ; 02077FDC 000052e3
	beq      .loc_02077FC8            ; 02077FE0 f8ffff0a
.loc_02077FE4:
	mov      r0, r1                   ; 02077FE4 0100a0e1
	bx       lr                       ; 02077FE8 1eff2fe1


Sub_02077FEC::
; General logic (not yet identified)
; arm at 0x02077FEC, 0x30 bytes
; calls: Strlen_02077FC4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02077FEC 08402de9
	sub      r2, r1, #1               ; 02077FF0 012041e2
	lsl      r2, r2, #1               ; 02077FF4 8220a0e1
	ldrh     r2, [r0, r2]             ; 02077FF8 b22090e1
	tst      r2, #0x8000              ; 02077FFC 020912e3
	mvnne    r0, #0                   ; 02078000 0000e013
	popne    {r3, pc}                 ; 02078004 0880bd18
	bl       Strlen_02077FC4          ; 02078008 edffffeb
	cmp      r0, #0                   ; 0207800C 000050e3
	movne    r0, #1                   ; 02078010 0100a013
	moveq    r0, #0                   ; 02078014 0000a003
	pop      {r3, pc}                 ; 02078018 0880bde8


Sub_0207801C::
; Contains a loop
; arm at 0x0207801C, 0x9C bytes
; calls: Strlen_02077FC4, MiCpuFill8
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0207801C f0412de9
	mov      r7, r1                   ; 02078020 0170a0e1
	mov      r5, r3                   ; 02078024 0350a0e1
	mov      r8, r0                   ; 02078028 0080a0e1
	mov      r6, r2                   ; 0207802C 0260a0e1
	mov      r0, r7                   ; 02078030 0700a0e1
	mov      r1, r5                   ; 02078034 0510a0e1
	bl       Strlen_02077FC4          ; 02078038 e1ffffeb
	mov      r4, r0                   ; 0207803C 0040a0e1
	mov      r0, r6                   ; 02078040 0600a0e1
	mov      r1, r5                   ; 02078044 0510a0e1
	bl       Strlen_02077FC4          ; 02078048 ddffffeb
	cmp      r4, r0                   ; 0207804C 000054e1
	movlt    r4, r0                   ; 02078050 0040a0b1
	cmp      r4, r5                   ; 02078054 050054e1
	addne    r4, r4, #1               ; 02078058 01408412
	mov      ip, #0                   ; 0207805C 00c0a0e3
	mov      r3, ip                   ; 02078060 0c30a0e1
	cmp      r4, #0                   ; 02078064 000054e3
	ble      .loc_02078094            ; 02078068 090000da
.loc_0207806C:
	lsl      r2, r3, #1               ; 0207806C 8320a0e1
	ldrh     r1, [r7, r2]             ; 02078070 b21097e1
	ldrh     r0, [r6, r2]             ; 02078074 b20096e1
	add      r3, r3, #1               ; 02078078 013083e2
	cmp      r3, r4                   ; 0207807C 040053e1
	add      r0, r1, r0               ; 02078080 000081e0
	add      r0, ip, r0               ; 02078084 00008ce0
	strh     r0, [r8, r2]             ; 02078088 b20088e1
	lsr      ip, r0, #0x10            ; 0207808C 20c8a0e1
	blt      .loc_0207806C            ; 02078090 f5ffffba
.loc_02078094:
	cmp      r8, r7                   ; 02078094 070058e1
	cmpne    r8, r6                   ; 02078098 06005811
	popeq    {r4, r5, r6, r7, r8, pc} ; 0207809C f081bd08
	sub      r1, r5, r3               ; 020780A0 031045e0
	add      r0, r8, r3, lsl #1       ; 020780A4 830088e0
	lsl      r2, r1, #1               ; 020780A8 8120a0e1
	mov      r1, #0                   ; 020780AC 0010a0e3
	bl       MiCpuFill8               ; 020780B0 b43ffeeb
	pop      {r4, r5, r6, r7, r8, pc} ; 020780B4 f081bde8


Memcpy_020780B8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020780B8, 0x60 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020780B8 10402de9
	cmp      r3, #0                   ; 020780BC 000053e3
	mov      r4, #0                   ; 020780C0 0040a0e3
	ble      .loc_020780EC            ; 020780C4 080000da
.loc_020780C8:
	lsl      lr, r4, #1               ; 020780C8 84e0a0e1
	ldrh     ip, [r1, lr]             ; 020780CC bec091e1
	add      r2, r2, ip               ; 020780D0 0c2082e0
	strh     r2, [r0, lr]             ; 020780D4 be2080e1
	lsrs     r2, r2, #0x10            ; 020780D8 2228b0e1
	beq      .loc_020780EC            ; 020780DC 0200000a
	add      r4, r4, #1               ; 020780E0 014084e2
	cmp      r4, r3                   ; 020780E4 030054e1
	blt      .loc_020780C8            ; 020780E8 f6ffffba
.loc_020780EC:
	cmp      r0, r1                   ; 020780EC 010050e1
	addne    r4, r4, #1               ; 020780F0 01408412
	cmpne    r4, r3                   ; 020780F4 03005411
	popge    {r4, pc}                 ; 020780F8 1080bda8
.loc_020780FC:
	lsl      ip, r4, #1               ; 020780FC 84c0a0e1
	ldrh     r2, [r1, ip]             ; 02078100 bc2091e1
	add      r4, r4, #1               ; 02078104 014084e2
	cmp      r4, r3                   ; 02078108 030054e1
	strh     r2, [r0, ip]             ; 0207810C bc2080e1
	blt      .loc_020780FC            ; 02078110 f9ffffba
	pop      {r4, pc}                 ; 02078114 1080bde8


Sub_02078118::
; Contains a loop
; arm at 0x02078118, 0x40 bytes
; calls: Memcpy_020780B8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02078118 08402de9
	mov      r3, r1                   ; 0207811C 0130a0e1
	cmp      r3, #0                   ; 02078120 000053e3
	mov      ip, #0                   ; 02078124 00c0a0e3
	ble      .loc_02078148            ; 02078128 060000da
.loc_0207812C:
	lsl      r2, ip, #1               ; 0207812C 8c20a0e1
	ldrh     r1, [r0, r2]             ; 02078130 b21090e1
	add      ip, ip, #1               ; 02078134 01c08ce2
	cmp      ip, r3                   ; 02078138 03005ce1
	mvn      r1, r1                   ; 0207813C 0110e0e1
	strh     r1, [r0, r2]             ; 02078140 b21080e1
	blt      .loc_0207812C            ; 02078144 f8ffffba
.loc_02078148:
	mov      r1, r0                   ; 02078148 0010a0e1
	mov      r2, #1                   ; 0207814C 0120a0e3
	bl       Memcpy_020780B8          ; 02078150 d8ffffeb
	pop      {r3, pc}                 ; 02078154 0880bde8


Sub_02078158::
; Contains a loop
; arm at 0x02078158, 0xA8 bytes
; calls: Strlen_02077FC4, MiCpuFill8
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02078158 f0412de9
	mov      r7, r1                   ; 0207815C 0170a0e1
	mov      r5, r3                   ; 02078160 0350a0e1
	mov      r8, r0                   ; 02078164 0080a0e1
	mov      r6, r2                   ; 02078168 0260a0e1
	mov      r0, r7                   ; 0207816C 0700a0e1
	mov      r1, r5                   ; 02078170 0510a0e1
	bl       Strlen_02077FC4          ; 02078174 92ffffeb
	mov      r4, r0                   ; 02078178 0040a0e1
	mov      r0, r6                   ; 0207817C 0600a0e1
	mov      r1, r5                   ; 02078180 0510a0e1
	bl       Strlen_02077FC4          ; 02078184 8effffeb
	cmp      r4, r0                   ; 02078188 000054e1
	movlt    r4, r0                   ; 0207818C 0040a0b1
	mov      ip, #0                   ; 02078190 00c0a0e3
	cmp      r4, r5                   ; 02078194 050054e1
	addne    r4, r4, #1               ; 02078198 01408412
	mov      r3, ip                   ; 0207819C 0c30a0e1
	b        .loc_020781C4            ; 020781A0 070000ea
.loc_020781A4:
	lsl      r2, r3, #1               ; 020781A4 8320a0e1
	ldrh     r1, [r7, r2]             ; 020781A8 b21097e1
	ldrh     r0, [r6, r2]             ; 020781AC b20096e1
	add      r3, r3, #1               ; 020781B0 013083e2
	sub      r0, r1, r0               ; 020781B4 000041e0
	add      r0, ip, r0               ; 020781B8 00008ce0
	strh     r0, [r8, r2]             ; 020781BC b20088e1
	asr      ip, r0, #0x10            ; 020781C0 40c8a0e1
.loc_020781C4:
	cmp      r3, r4                   ; 020781C4 040053e1
	blt      .loc_020781A4            ; 020781C8 f5ffffba
	cmp      r3, r5                   ; 020781CC 050053e1
	bge      .loc_020781DC            ; 020781D0 010000aa
	cmp      ip, #0                   ; 020781D4 00005ce3
	bne      .loc_020781A4            ; 020781D8 f1ffff1a
.loc_020781DC:
	cmp      r8, r7                   ; 020781DC 070058e1
	cmpne    r8, r6                   ; 020781E0 06005811
	popeq    {r4, r5, r6, r7, r8, pc} ; 020781E4 f081bd08
	sub      r1, r5, r3               ; 020781E8 031045e0
	add      r0, r8, r3, lsl #1       ; 020781EC 830088e0
	lsl      r2, r1, #1               ; 020781F0 8120a0e1
	mov      r1, #0                   ; 020781F4 0010a0e3
	bl       MiCpuFill8               ; 020781F8 623ffeeb
	pop      {r4, r5, r6, r7, r8, pc} ; 020781FC f081bde8


Memcpy_02078200::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02078200, 0x64 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02078200 10402de9
	cmp      r3, #0                   ; 02078204 000053e3
	mov      r4, #0                   ; 02078208 0040a0e3
	ble      .loc_02078238            ; 0207820C 090000da
.loc_02078210:
	lsl      lr, r4, #1               ; 02078210 84e0a0e1
	ldrh     ip, [r1, lr]             ; 02078214 bec091e1
	sub      ip, ip, r2               ; 02078218 02c04ce0
	lsr      r2, ip, #0x10            ; 0207821C 2c28a0e1
	strh     ip, [r0, lr]             ; 02078220 bec080e1
	ands     r2, r2, #1               ; 02078224 012012e2
	beq      .loc_02078238            ; 02078228 0200000a
	add      r4, r4, #1               ; 0207822C 014084e2
	cmp      r4, r3                   ; 02078230 030054e1
	blt      .loc_02078210            ; 02078234 f5ffffba
.loc_02078238:
	cmp      r0, r1                   ; 02078238 010050e1
	addne    r4, r4, #1               ; 0207823C 01408412
	cmpne    r4, r3                   ; 02078240 03005411
	popge    {r4, pc}                 ; 02078244 1080bda8
.loc_02078248:
	lsl      ip, r4, #1               ; 02078248 84c0a0e1
	ldrh     r2, [r1, ip]             ; 0207824C bc2091e1
	add      r4, r4, #1               ; 02078250 014084e2
	cmp      r4, r3                   ; 02078254 030054e1
	strh     r2, [r0, ip]             ; 02078258 bc2080e1
	blt      .loc_02078248            ; 0207825C f9ffffba
	pop      {r4, pc}                 ; 02078260 1080bde8


Strlen_02078264::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02078264, 0x38 bytes, class: strlen
; called from 2 known site(s)
	.arm
	subs     ip, r2, #1               ; 02078264 01c052e2
	bmi      .loc_02078294            ; 02078268 0900004a
.loc_0207826C:
	lsl      r2, ip, #1               ; 0207826C 8c20a0e1
	ldrh     r3, [r1, r2]             ; 02078270 b23091e1
	ldrh     r2, [r0, r2]             ; 02078274 b22090e1
	cmp      r2, r3                   ; 02078278 030052e1
	movhi    r0, #1                   ; 0207827C 0100a083
	bxhi     lr                       ; 02078280 1eff2f81
	mvnlo    r0, #0                   ; 02078284 0000e033
	bxlo     lr                       ; 02078288 1eff2f31
	subs     ip, ip, #1               ; 0207828C 01c05ce2
	bpl      .loc_0207826C            ; 02078290 f5ffff5a
.loc_02078294:
	mov      r0, #0                   ; 02078294 0000a0e3
	bx       lr                       ; 02078298 1eff2fe1


Memcpy_0207829C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0207829C, 0x34 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0207829C 08402de9
	b        .loc_020782BC            ; 020782A0 050000ea
.loc_020782A4:
	lsl      lr, r2, #1               ; 020782A4 82e0a0e1
	ldrh     ip, [r0, lr]             ; 020782A8 bec090e1
	add      r2, r2, #1               ; 020782AC 012082e2
	add      r1, r1, ip               ; 020782B0 0c1081e0
	strh     r1, [r0, lr]             ; 020782B4 be1080e1
	lsr      r1, r1, #0x10            ; 020782B8 2118a0e1
.loc_020782BC:
	cmp      r1, #0                   ; 020782BC 000051e3
	popeq    {r3, pc}                 ; 020782C0 0880bd08
	cmp      r2, r3                   ; 020782C4 030052e1
	blt      .loc_020782A4            ; 020782C8 f5ffffba
	pop      {r3, pc}                 ; 020782CC 0880bde8


Sub_020782D0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020782D0, 0xB0 bytes
; calls: MiCpuFill8, Strlen_02077FC4, Memcpy_0207829C
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020782D0 f84f2de9
	sub      sp, sp, #8               ; 020782D4 08d04de2
	mov      r8, r3                   ; 020782D8 0380a0e1
	mov      sb, r2                   ; 020782DC 0290a0e1
	mov      r5, #0                   ; 020782E0 0050a0e3
	mov      sl, r1                   ; 020782E4 01a0a0e1
	mov      r1, r5                   ; 020782E8 0510a0e1
	lsl      r2, r8, #1               ; 020782EC 8820a0e1
	str      r0, [sp]                 ; 020782F0 00008de5
	bl       MiCpuFill8               ; 020782F4 233ffeeb
	mov      r0, sl                   ; 020782F8 0a00a0e1
	mov      r1, r8                   ; 020782FC 0810a0e1
	bl       Strlen_02077FC4          ; 02078300 2fffffeb
	mov      fp, r0                   ; 02078304 00b0a0e1
	mov      r0, sb                   ; 02078308 0900a0e1
	mov      r1, r8                   ; 0207830C 0810a0e1
	bl       Strlen_02077FC4          ; 02078310 2bffffeb
	str      r0, [sp, #4]             ; 02078314 04008de5
	cmp      r0, #0                   ; 02078318 000050e3
	addle    sp, sp, #8               ; 0207831C 08d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02078320 f88fbdd8
.loc_02078324:
	mov      r6, #0                   ; 02078324 0060a0e3
	sub      r7, r8, r5               ; 02078328 057048e0
	lsl      r4, r5, #1               ; 0207832C 8540a0e1
	b        .loc_02078358            ; 02078330 080000ea
.loc_02078334:
	lsl      r0, r6, #1               ; 02078334 8600a0e1
	ldrh     r3, [sl, r0]             ; 02078338 b0309ae1
	ldrh     r1, [sb, r4]             ; 0207833C b41099e1
	ldr      r0, [sp]                 ; 02078340 00009de5
	add      r2, r5, r6               ; 02078344 062085e0
	mul      r1, r3, r1               ; 02078348 930101e0
	mov      r3, r8                   ; 0207834C 0830a0e1
	bl       Memcpy_0207829C          ; 02078350 d1ffffeb
	add      r6, r6, #1               ; 02078354 016086e2
.loc_02078358:
	cmp      r6, fp                   ; 02078358 0b0056e1
	bge      .loc_02078368            ; 0207835C 010000aa
	cmp      r6, r7                   ; 02078360 070056e1
	blt      .loc_02078334            ; 02078364 f2ffffba
.loc_02078368:
	ldr      r0, [sp, #4]             ; 02078368 04009de5
	add      r5, r5, #1               ; 0207836C 015085e2
	cmp      r5, r0                   ; 02078370 000055e1
	blt      .loc_02078324            ; 02078374 eaffffba
	add      sp, sp, #8               ; 02078378 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207837C f88fbde8


Sub_02078380::
; Uses multiply instructions
; Contains a loop
; arm at 0x02078380, 0x78 bytes
; calls: Strlen_02077FC4, MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02078380 f8402de9
	mov      r6, r1                   ; 02078384 0160a0e1
	mov      r4, r3                   ; 02078388 0340a0e1
	mov      r7, r0                   ; 0207838C 0070a0e1
	mov      r0, r6                   ; 02078390 0600a0e1
	mov      r1, r4                   ; 02078394 0410a0e1
	mov      r5, r2                   ; 02078398 0250a0e1
	bl       Strlen_02077FC4          ; 0207839C 08ffffeb
	mov      r3, #0                   ; 020783A0 0030a0e3
	mov      ip, r3                   ; 020783A4 03c0a0e1
	cmp      r0, #0                   ; 020783A8 000050e3
	ble      .loc_020783D0            ; 020783AC 070000da
.loc_020783B0:
	lsl      r2, ip, #1               ; 020783B0 8c20a0e1
	ldrh     r1, [r6, r2]             ; 020783B4 b21096e1
	add      ip, ip, #1               ; 020783B8 01c08ce2
	cmp      ip, r0                   ; 020783BC 00005ce1
	mla      r1, r5, r1, r3           ; 020783C0 953121e0
	strh     r1, [r7, r2]             ; 020783C4 b21087e1
	lsr      r3, r1, #0x10            ; 020783C8 2138a0e1
	blt      .loc_020783B0            ; 020783CC f7ffffba
.loc_020783D0:
	cmp      ip, r4                   ; 020783D0 04005ce1
	lsllt    r0, ip, #1               ; 020783D4 8c00a0b1
	addlt    ip, ip, #1               ; 020783D8 01c08cb2
	sub      r1, r4, ip               ; 020783DC 0c1044e0
	strhlt   r3, [r7, r0]             ; 020783E0 b03087b1
	lsl      r2, r1, #1               ; 020783E4 8120a0e1
	add      r0, r7, ip, lsl #1       ; 020783E8 8c0087e0
	mov      r1, #0                   ; 020783EC 0010a0e3
	bl       MiCpuFill8               ; 020783F0 e43efeeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020783F4 f880bde8


Sub_020783F8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020783F8, 0x12C bytes
; calls: Strlen_02077FC4, MiCpuFill8, Memcpy_0207829C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020783F8 f84f2de9
	mov      sb, r1                   ; 020783FC 0190a0e1
	mov      r8, r2                   ; 02078400 0280a0e1
	mov      sl, r0                   ; 02078404 00a0a0e1
	mov      r0, sb                   ; 02078408 0900a0e1
	mov      r1, r8                   ; 0207840C 0810a0e1
	bl       Strlen_02077FC4          ; 02078410 ebfeffeb
	mov      fp, r0                   ; 02078414 00b0a0e1
	cmp      r8, fp, lsl #1           ; 02078418 8b0058e1
	lsl      r0, fp, #1               ; 0207841C 8b00a0e1
	ble      .loc_02078438            ; 02078420 040000da
	sub      r1, r8, r0               ; 02078424 001048e0
	add      r0, sl, r0, lsl #1       ; 02078428 80008ae0
	lsl      r2, r1, #1               ; 0207842C 8120a0e1
	mov      r1, #0                   ; 02078430 0010a0e3
	bl       MiCpuFill8               ; 02078434 d33efeeb
.loc_02078438:
	cmp      fp, #0                   ; 02078438 00005be3
	mov      r4, #0                   ; 0207843C 0040a0e3
	ble      .loc_02078484            ; 02078440 0f0000da
	sub      r2, r8, #1               ; 02078444 012048e2
.loc_02078448:
	cmp      r8, r4, lsl #1           ; 02078448 840058e1
	lsl      r1, r4, #1               ; 0207844C 8410a0e1
	ble      .loc_02078484            ; 02078450 0b0000da
	ldrh     r3, [sb, r1]             ; 02078454 b13099e1
	lsl      r0, r1, #1               ; 02078458 8100a0e1
	cmp      r1, r2                   ; 0207845C 020051e1
	mul      r1, r3, r3               ; 02078460 930301e0
	strh     r1, [sl, r0]             ; 02078464 b0108ae1
	beq      .loc_02078484            ; 02078468 0500000a
	add      r4, r4, #1               ; 0207846C 014084e2
	lsr      r1, r1, #0x10            ; 02078470 2118a0e1
	add      r0, sl, r0               ; 02078474 00008ae0
	strh     r1, [r0, #2]             ; 02078478 b210c0e1
	cmp      r4, fp                   ; 0207847C 0b0054e1
	blt      .loc_02078448            ; 02078480 f0ffffba
.loc_02078484:
	mov      r5, #0                   ; 02078484 0050a0e3
	cmp      fp, #0                   ; 02078488 00005be3
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207848C f88fbdd8
.loc_02078490:
	lsl      r0, r5, #1               ; 02078490 8500a0e1
	add      r6, r5, #1               ; 02078494 016085e2
	str      r0, [sp]                 ; 02078498 00008de5
	b        .loc_020784FC            ; 0207849C 160000ea
.loc_020784A0:
	lsl      r0, r6, #1               ; 020784A0 8600a0e1
	ldrh     r1, [sb, r0]             ; 020784A4 b01099e1
	ldr      r0, [sp]                 ; 020784A8 00009de5
	ldrh     r0, [sb, r0]             ; 020784AC b00099e1
	mul      r7, r1, r0               ; 020784B0 910007e0
	ldr      r0, [pc, #0x64]          ; 020784B4 64009fe5
	cmp      r7, r0                   ; 020784B8 000057e1
	mov      r0, sl                   ; 020784BC 0a00a0e1
	bhi      .loc_020784D4            ; 020784C0 0300008a
	mov      r2, r4                   ; 020784C4 0420a0e1
	mov      r3, r8                   ; 020784C8 0830a0e1
	lsl      r1, r7, #1               ; 020784CC 8710a0e1
	b        .loc_020784F4            ; 020784D0 070000ea
.loc_020784D4:
	mov      r1, r7                   ; 020784D4 0710a0e1
	mov      r2, r4                   ; 020784D8 0420a0e1
	mov      r3, r8                   ; 020784DC 0830a0e1
	bl       Memcpy_0207829C          ; 020784E0 6dffffeb
	mov      r1, r7                   ; 020784E4 0710a0e1
	mov      r2, r4                   ; 020784E8 0420a0e1
	mov      r0, sl                   ; 020784EC 0a00a0e1
	mov      r3, r8                   ; 020784F0 0830a0e1
.loc_020784F4:
	bl       Memcpy_0207829C          ; 020784F4 68ffffeb
	add      r6, r6, #1               ; 020784F8 016086e2
.loc_020784FC:
	cmp      r6, fp                   ; 020784FC 0b0056e1
	bge      .loc_02078510            ; 02078500 020000aa
	add      r4, r5, r6               ; 02078504 064085e0
	cmp      r4, r8                   ; 02078508 080054e1
	blt      .loc_020784A0            ; 0207850C e3ffffba
.loc_02078510:
	add      r5, r5, #1               ; 02078510 015085e2
	cmp      r5, fp                   ; 02078514 0b0055e1
	blt      .loc_02078490            ; 02078518 dcffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207851C f88fbde8
	.word    0x7FFF8000          ; 02078520


Thunk_02078524::
; Thunk/veneer: forwards control to another routine
; arm at 0x02078524, 0xC bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0]                 ; 02078524 b010d0e1
	mov      r0, #0                   ; 02078528 0000a0e3
	bx       lr                       ; 0207852C 1eff2fe1


Sub_02078530::
; Leaf function (calls nothing)
; arm at 0x02078530, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0]                 ; 02078530 b010d0e1
	ldrh     r0, [r0, #-2]            ; 02078534 b20050e1
	lsl      r0, r0, #0x10            ; 02078538 0008a0e1
	bx       lr                       ; 0207853C 1eff2fe1


Sub_02078540::
; Leaf function (calls nothing)
; arm at 0x02078540, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0]                 ; 02078540 b010d0e1
	ldrh     r2, [r0, #-2]            ; 02078544 b22050e1
	ldrh     r3, [r0, #-4]            ; 02078548 b43050e1
	orr      r0, r3, r2, lsl #16      ; 0207854C 020883e1
	bx       lr                       ; 02078550 1eff2fe1


Sub_02078554::
; Leaf function (calls nothing)
; arm at 0x02078554, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldrh     r2, [r0]                 ; 02078554 b020d0e1
	ldrh     r3, [r0, #-2]            ; 02078558 b23050e1
	orr      r1, r3, r2, lsl #16      ; 0207855C 021883e1
	ldrh     r2, [r0, #-4]            ; 02078560 b42050e1
	ldrh     r3, [r0, #-6]            ; 02078564 b63050e1
	orr      r0, r3, r2, lsl #16      ; 02078568 020883e1
	bx       lr                       ; 0207856C 1eff2fe1


Sub_02078570::
; Contains a loop
; arm at 0x02078570, 0x1CC bytes
; calls: MiCpuFill8, Strlen_02077FC4, MiCpuCopy8, Sub_02078540, Sub_02078530, Thunk_02078524, Memcpy_0201C5E0, Sub_02078554 ...
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02078570 f84f2de9
	sub      sp, sp, #0x20            ; 02078574 20d04de2
	ldr      sb, [sp, #0x48]          ; 02078578 48909de5
	ldr      r8, [sp, #0x4c]          ; 0207857C 4c809de5
	str      r1, [sp, #4]             ; 02078580 04108de5
	add      r6, r8, sb, lsl #1       ; 02078584 896088e0
	str      r0, [sp]                 ; 02078588 00008de5
	mov      sl, r2                   ; 0207858C 02a0a0e1
	mov      r0, r6                   ; 02078590 0600a0e1
	lsl      r2, sb, #2               ; 02078594 0921a0e1
	mov      r1, #0                   ; 02078598 0010a0e3
	str      r3, [sp, #8]             ; 0207859C 08308de5
	add      r7, r6, sb, lsl #1       ; 020785A0 897086e0
	bl       MiCpuFill8               ; 020785A4 773efeeb
	ldr      r0, [sp, #4]             ; 020785A8 04009de5
	mov      r1, sb                   ; 020785AC 0910a0e1
	bl       Strlen_02077FC4          ; 020785B0 83feffeb
	mov      fp, r0                   ; 020785B4 00b0a0e1
	mov      r0, sl                   ; 020785B8 0a00a0e1
	mov      r1, sb                   ; 020785BC 0910a0e1
	bl       Strlen_02077FC4          ; 020785C0 7ffeffeb
	mov      r5, r0                   ; 020785C4 0050a0e1
	cmp      fp, #0                   ; 020785C8 00005be3
	cmpgt    r5, #0                   ; 020785CC 000055c3
	ble      .loc_020786F4            ; 020785D0 470000da
	sub      r0, sb, fp               ; 020785D4 0b0049e0
	add      r0, r5, r0               ; 020785D8 000085e0
	sub      r4, r0, #1               ; 020785DC 014040e2
	cmp      r4, sb                   ; 020785E0 090054e1
	blt      .loc_020785FC            ; 020785E4 040000ba
	ldr      r0, [sp, #4]             ; 020785E8 04009de5
	mov      r1, r7                   ; 020785EC 0710a0e1
	lsl      r2, sb, #1               ; 020785F0 8920a0e1
	bl       MiCpuCopy8               ; 020785F4 c13efeeb
	b        .loc_020786F4            ; 020785F8 3d0000ea
.loc_020785FC:
	ldr      r0, [sp, #4]             ; 020785FC 04009de5
	add      r1, r6, r4, lsl #1       ; 02078600 841086e0
	lsl      r2, fp, #1               ; 02078604 8b20a0e1
	bl       MiCpuCopy8               ; 02078608 bc3efeeb
	cmp      r5, #2                   ; 0207860C 020055e3
	ble      .loc_02078628            ; 02078610 040000da
	add      r0, sl, r5, lsl #1       ; 02078614 85008ae0
	sub      r0, r0, #2               ; 02078618 020040e2
	lsl      fp, r5, #1               ; 0207861C 85b0a0e1
	bl       Sub_02078540             ; 02078620 c6ffffeb
	b        .loc_02078648            ; 02078624 070000ea
.loc_02078628:
	add      r0, sl, r5, lsl #1       ; 02078628 85008ae0
	cmp      r5, #1                   ; 0207862C 010055e3
	sub      r0, r0, #2               ; 02078630 020040e2
	lsl      fp, r5, #1               ; 02078634 85b0a0e1
	ble      .loc_02078644            ; 02078638 010000da
	bl       Sub_02078530             ; 0207863C bbffffeb
	b        .loc_02078648            ; 02078640 000000ea
.loc_02078644:
	bl       Thunk_02078524           ; 02078644 b6ffffeb
.loc_02078648:
	str      r0, [sp, #0x18]          ; 02078648 18008de5
	str      r1, [sp, #0x10]          ; 0207864C 10108de5
	cmp      r4, sb                   ; 02078650 090054e1
	bge      .loc_020786F4            ; 02078654 260000aa
	lsl      r0, sb, #1               ; 02078658 8900a0e1
	sub      r0, r0, #1               ; 0207865C 010040e2
	lsl      r0, r0, #1               ; 02078660 8000a0e1
	str      r0, [sp, #0x14]          ; 02078664 14008de5
.loc_02078668:
	ldr      r2, [sp, #0x14]          ; 02078668 14209de5
	mov      r1, r6                   ; 0207866C 0610a0e1
	add      r0, r6, #2               ; 02078670 020086e2
	bl       Memcpy_0201C5E0          ; 02078674 d98ffeeb
	add      r0, r7, fp               ; 02078678 0b0087e0
	bl       Sub_02078554             ; 0207867C b4ffffeb
	ldr      r2, [sp, #0x18]          ; 02078680 18209de5
	ldr      r3, [sp, #0x10]          ; 02078684 10309de5
	bl       Thunk_02023F00           ; 02078688 1caefeeb
	mov      r5, r0                   ; 0207868C 0050a0e1
	ldr      r0, [pc, #0xa0]          ; 02078690 a0009fe5
	cmp      r5, r0                   ; 02078694 000055e1
	movhi    r5, r0                   ; 02078698 0050a081
.loc_0207869C:
	lsl      r2, r5, #0x10            ; 0207869C 0528a0e1
	mov      r0, r8                   ; 020786A0 0800a0e1
	mov      r1, sl                   ; 020786A4 0a10a0e1
	lsr      r2, r2, #0x10            ; 020786A8 2228a0e1
	mov      r3, sb                   ; 020786AC 0930a0e1
	bl       Sub_02078380             ; 020786B0 32ffffeb
	mov      r0, r7                   ; 020786B4 0700a0e1
	mov      r1, r8                   ; 020786B8 0810a0e1
	mov      r2, sb                   ; 020786BC 0920a0e1
	bl       Strlen_02078264          ; 020786C0 e7feffeb
	cmp      r0, #0                   ; 020786C4 000050e3
	sublt    r5, r5, #1               ; 020786C8 015045b2
	blt      .loc_0207869C            ; 020786CC f2ffffba
	mov      r0, r7                   ; 020786D0 0700a0e1
	mov      r1, r7                   ; 020786D4 0710a0e1
	mov      r2, r8                   ; 020786D8 0820a0e1
	mov      r3, sb                   ; 020786DC 0930a0e1
	bl       Sub_02078158             ; 020786E0 9cfeffeb
	strh     r5, [r6]                 ; 020786E4 b050c6e1
	add      r4, r4, #1               ; 020786E8 014084e2
	cmp      r4, sb                   ; 020786EC 090054e1
	blt      .loc_02078668            ; 020786F0 dcffffba
.loc_020786F4:
	ldr      r0, [sp]                 ; 020786F4 00009de5
	cmp      r0, #0                   ; 020786F8 000050e3
	beq      .loc_02078710            ; 020786FC 0300000a
	ldr      r1, [sp]                 ; 02078700 00109de5
	mov      r0, r6                   ; 02078704 0600a0e1
	lsl      r2, sb, #1               ; 02078708 8920a0e1
	bl       MiCpuCopy8               ; 0207870C 7b3efeeb
.loc_02078710:
	ldr      r0, [sp, #8]             ; 02078710 08009de5
	cmp      r0, #0                   ; 02078714 000050e3
	addeq    sp, sp, #0x20            ; 02078718 20d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207871C f88fbd08
	ldr      r1, [sp, #8]             ; 02078720 08109de5
	mov      r0, r7                   ; 02078724 0700a0e1
	lsl      r2, sb, #1               ; 02078728 8920a0e1
	bl       MiCpuCopy8               ; 0207872C 733efeeb
	add      sp, sp, #0x20            ; 02078730 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02078734 f88fbde8
	.word    0x0000FFFF          ; 02078738


Sub_0207873C::
; Contains a loop
; arm at 0x0207873C, 0x194 bytes
; calls: MiCpuFill8, Strlen_02077FC4, MiCpuCopy8, Sub_020783F8, Sub_02078570, Sub_020782D0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207873C f04f2de9
	sub      sp, sp, #0xc             ; 02078740 0cd04de2
	ldr      r4, [pc, #0x17c]         ; 02078744 7c419fe5
	mov      r8, r3                   ; 02078748 0380a0e1
	ldr      r3, [r4]                 ; 0207874C 003094e5
	mov      sl, r0                   ; 02078750 00a0a0e1
	lsl      r0, r8, #3               ; 02078754 8801a0e1
	ldr      r7, [sp, #0x30]          ; 02078758 30709de5
	str      r1, [sp, #8]             ; 0207875C 08108de5
	mov      sb, r2                   ; 02078760 0290a0e1
	blx      r3                       ; 02078764 33ff2fe1
	movs     r4, r0                   ; 02078768 0040b0e1
	addeq    sp, sp, #0xc             ; 0207876C 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02078770 f08fbd08
	sub      r1, r8, #1               ; 02078774 011048e2
	add      r0, sl, #2               ; 02078778 02008ae2
	lsl      r2, r1, #1               ; 0207877C 8120a0e1
	mov      r1, #0                   ; 02078780 0010a0e3
	add      r5, r4, r8, lsl #1       ; 02078784 885084e0
	bl       MiCpuFill8               ; 02078788 fe3dfeeb
	mov      r2, #1                   ; 0207878C 0120a0e3
	mov      r0, sb                   ; 02078790 0900a0e1
	mov      r1, r8                   ; 02078794 0810a0e1
	strh     r2, [sl]                 ; 02078798 b020cae1
	bl       Strlen_02077FC4          ; 0207879C 08feffeb
	sub      r0, r8, r0               ; 020787A0 000048e0
	lsl      r6, r0, #4               ; 020787A4 0062a0e1
	cmp      r6, r8, lsl #4           ; 020787A8 080256e1
	bhs      .loc_020787F0            ; 020787AC 0f00002a
	mov      r2, #0x8000              ; 020787B0 0229a0e3
.loc_020787B4:
	sub      r0, r8, r6, asr #4       ; 020787B4 460248e0
	add      r0, sb, r0, lsl #1       ; 020787B8 800089e0
	ldrh     r0, [r0, #-2]            ; 020787BC b20050e1
	and      r1, r6, #0xf             ; 020787C0 0f1006e2
	tst      r0, r2, lsr r1           ; 020787C4 320110e1
	beq      .loc_020787E4            ; 020787C8 0500000a
	ldr      r0, [sp, #8]             ; 020787CC 08009de5
	mov      r1, sl                   ; 020787D0 0a10a0e1
	lsl      r2, r8, #1               ; 020787D4 8820a0e1
	bl       MiCpuCopy8               ; 020787D8 483efeeb
	add      r6, r6, #1               ; 020787DC 016086e2
	b        .loc_020787F0            ; 020787E0 020000ea
.loc_020787E4:
	add      r6, r6, #1               ; 020787E4 016086e2
	cmp      r6, r8, lsl #4           ; 020787E8 080256e1
	blo      .loc_020787B4            ; 020787EC f0ffff3a
.loc_020787F0:
	cmp      r6, r8, lsl #4           ; 020787F0 080256e1
	bhs      .loc_020788B0            ; 020787F4 2d00002a
	lsl      fp, r8, #1               ; 020787F8 88b0a0e1
.loc_020787FC:
	mov      r0, r4                   ; 020787FC 0400a0e1
	mov      r1, sl                   ; 02078800 0a10a0e1
	mov      r2, r8                   ; 02078804 0820a0e1
	bl       Sub_020783F8             ; 02078808 fafeffeb
	mov      r0, r4                   ; 0207880C 0400a0e1
	mov      r1, sl                   ; 02078810 0a10a0e1
	mov      r2, fp                   ; 02078814 0b20a0e1
	bl       MiCpuCopy8               ; 02078818 383efeeb
	cmp      r7, #0                   ; 0207881C 000057e3
	beq      .loc_02078840            ; 02078820 0600000a
	str      r8, [sp]                 ; 02078824 00808de5
	mov      r0, #0                   ; 02078828 0000a0e3
	mov      r1, sl                   ; 0207882C 0a10a0e1
	mov      r2, r7                   ; 02078830 0720a0e1
	mov      r3, sl                   ; 02078834 0a30a0e1
	str      r5, [sp, #4]             ; 02078838 04508de5
	bl       Sub_02078570             ; 0207883C 4bffffeb
.loc_02078840:
	sub      r0, r8, r6, asr #4       ; 02078840 460248e0
	add      r0, sb, r0, lsl #1       ; 02078844 800089e0
	ldrh     r1, [r0, #-2]            ; 02078848 b21050e1
	and      r2, r6, #0xf             ; 0207884C 0f2006e2
	mov      r0, #0x8000              ; 02078850 0209a0e3
	tst      r1, r0, lsr r2           ; 02078854 300211e1
	beq      .loc_020788A4            ; 02078858 1100000a
	ldr      r2, [sp, #8]             ; 0207885C 08209de5
	mov      r0, r4                   ; 02078860 0400a0e1
	mov      r1, sl                   ; 02078864 0a10a0e1
	mov      r3, r8                   ; 02078868 0830a0e1
	bl       Sub_020782D0             ; 0207886C 97feffeb
	mov      r0, r4                   ; 02078870 0400a0e1
	mov      r1, sl                   ; 02078874 0a10a0e1
	mov      r2, fp                   ; 02078878 0b20a0e1
	bl       MiCpuCopy8               ; 0207887C 1f3efeeb
	cmp      r7, #0                   ; 02078880 000057e3
	beq      .loc_020788A4            ; 02078884 0600000a
	str      r8, [sp]                 ; 02078888 00808de5
	mov      r0, #0                   ; 0207888C 0000a0e3
	mov      r1, sl                   ; 02078890 0a10a0e1
	mov      r2, r7                   ; 02078894 0720a0e1
	mov      r3, sl                   ; 02078898 0a30a0e1
	str      r5, [sp, #4]             ; 0207889C 04508de5
	bl       Sub_02078570             ; 020788A0 32ffffeb
.loc_020788A4:
	add      r6, r6, #1               ; 020788A4 016086e2
	cmp      r6, r8, lsl #4           ; 020788A8 080256e1
	blo      .loc_020787FC            ; 020788AC d2ffff3a
.loc_020788B0:
	ldr      r1, [pc, #0x14]          ; 020788B0 14109fe5
	mov      r0, r4                   ; 020788B4 0400a0e1
	ldr      r1, [r1]                 ; 020788B8 001091e5
	blx      r1                       ; 020788BC 31ff2fe1
	add      sp, sp, #0xc             ; 020788C0 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020788C4 f08fbde8
	.word    0x02164F9C          ; 020788C8
	.word    0x02164FCC          ; 020788CC


Sub_020788D0::
; Contains a loop
; arm at 0x020788D0, 0x14C bytes
; calls: MiCpuCopy8, Sub_02077FEC, Sub_02078570, Sub_020782D0, Sub_02078158, Sub_0207801C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020788D0 f04f2de9
	sub      sp, sp, #0x14            ; 020788D4 14d04de2
	ldr      sb, [sp, #0x38]          ; 020788D8 38909de5
	mov      sl, r3                   ; 020788DC 03a0a0e1
	add      fp, sb, sl, lsl #1       ; 020788E0 8ab089e0
	add      r4, fp, sl, lsl #1       ; 020788E4 8a408be0
	add      r5, r4, sl, lsl #1       ; 020788E8 8a5084e0
	add      r6, r5, sl, lsl #1       ; 020788EC 8a6085e0
	add      r7, r6, sl, lsl #1       ; 020788F0 8a7086e0
	str      r0, [sp, #8]             ; 020788F4 08008de5
	mov      r0, r1                   ; 020788F8 0100a0e1
	add      r1, r7, sl, lsl #1       ; 020788FC 8a1087e0
	str      r1, [sp, #0x10]          ; 02078900 10108de5
	lsl      r8, sl, #1               ; 02078904 8a80a0e1
	str      r2, [sp, #0xc]           ; 02078908 0c208de5
	mov      r1, sb                   ; 0207890C 0910a0e1
	mov      r2, r8                   ; 02078910 0820a0e1
	bl       MiCpuCopy8               ; 02078914 f93dfeeb
	ldr      r0, [sp, #0xc]           ; 02078918 0c009de5
	mov      r1, r4                   ; 0207891C 0410a0e1
	mov      r2, r8                   ; 02078920 0820a0e1
	bl       MiCpuCopy8               ; 02078924 f53dfeeb
	mov      r0, #1                   ; 02078928 0100a0e3
	strh     r0, [r4, r8]             ; 0207892C b80084e1
	mov      r0, sb                   ; 02078930 0900a0e1
	mov      r1, sl                   ; 02078934 0a10a0e1
	bl       Sub_02077FEC             ; 02078938 abfdffeb
	cmp      r0, #0                   ; 0207893C 000050e3
	ble      .loc_020789E0            ; 02078940 260000da
.loc_02078944:
	ldr      r3, [sp, #0x10]          ; 02078944 10309de5
	str      sl, [sp]                 ; 02078948 00a08de5
	str      r3, [sp, #4]             ; 0207894C 04308de5
	mov      r0, fp                   ; 02078950 0b00a0e1
	mov      r1, r4                   ; 02078954 0410a0e1
	mov      r2, sb                   ; 02078958 0920a0e1
	mov      r3, r7                   ; 0207895C 0730a0e1
	bl       Sub_02078570             ; 02078960 02ffffeb
	mov      r0, sb                   ; 02078964 0900a0e1
	mov      r1, r4                   ; 02078968 0410a0e1
	mov      r2, r8                   ; 0207896C 0820a0e1
	bl       MiCpuCopy8               ; 02078970 e23dfeeb
	mov      r0, r7                   ; 02078974 0700a0e1
	mov      r1, sb                   ; 02078978 0910a0e1
	mov      r2, r8                   ; 0207897C 0820a0e1
	bl       MiCpuCopy8               ; 02078980 de3dfeeb
	mov      r0, r7                   ; 02078984 0700a0e1
	mov      r1, fp                   ; 02078988 0b10a0e1
	mov      r2, r5                   ; 0207898C 0520a0e1
	mov      r3, sl                   ; 02078990 0a30a0e1
	bl       Sub_020782D0             ; 02078994 4dfeffeb
	mov      r0, r7                   ; 02078998 0700a0e1
	mov      r1, r6                   ; 0207899C 0610a0e1
	mov      r2, r7                   ; 020789A0 0720a0e1
	mov      r3, sl                   ; 020789A4 0a30a0e1
	bl       Sub_02078158             ; 020789A8 eafdffeb
	mov      r0, r5                   ; 020789AC 0500a0e1
	mov      r1, r6                   ; 020789B0 0610a0e1
	mov      r2, r8                   ; 020789B4 0820a0e1
	bl       MiCpuCopy8               ; 020789B8 d03dfeeb
	mov      r0, r7                   ; 020789BC 0700a0e1
	mov      r1, r5                   ; 020789C0 0510a0e1
	mov      r2, r8                   ; 020789C4 0820a0e1
	bl       MiCpuCopy8               ; 020789C8 cc3dfeeb
	mov      r0, sb                   ; 020789CC 0900a0e1
	mov      r1, sl                   ; 020789D0 0a10a0e1
	bl       Sub_02077FEC             ; 020789D4 84fdffeb
	cmp      r0, #0                   ; 020789D8 000050e3
	bgt      .loc_02078944            ; 020789DC d8ffffca
.loc_020789E0:
	ldr      r2, [sp, #0xc]           ; 020789E0 0c209de5
	mov      r0, r6                   ; 020789E4 0600a0e1
	mov      r1, r6                   ; 020789E8 0610a0e1
	mov      r3, sl                   ; 020789EC 0a30a0e1
	bl       Sub_0207801C             ; 020789F0 89fdffeb
	ldr      r2, [sp, #0xc]           ; 020789F4 0c209de5
	ldr      r3, [sp, #8]             ; 020789F8 08309de5
	ldr      r4, [sp, #0x10]          ; 020789FC 10409de5
	str      sl, [sp]                 ; 02078A00 00a08de5
	mov      r1, r6                   ; 02078A04 0610a0e1
	mov      r0, #0                   ; 02078A08 0000a0e3
	str      r4, [sp, #4]             ; 02078A0C 04408de5
	bl       Sub_02078570             ; 02078A10 d6feffeb
	add      sp, sp, #0x14            ; 02078A14 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02078A18 f08fbde8


Sub_02078A1C::
; General logic (not yet identified)
; arm at 0x02078A1C, 0x12C bytes
; calls: MiCpuCopy8, Sub_020783F8, Sub_020782D0, MiCpuFill8, Sub_0207801C, Memcpy_0201C5E0, Strlen_02078264, Sub_02078158
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02078A1C f8432de9
	mov      r6, r3                   ; 02078A20 0360a0e1
	lsl      r4, r6, #1               ; 02078A24 8640a0e1
	mov      r8, r2                   ; 02078A28 0280a0e1
	mov      r2, r4                   ; 02078A2C 0420a0e1
	mov      r7, r0                   ; 02078A30 0070a0e1
	mov      sb, r1                   ; 02078A34 0190a0e1
	ldr      r5, [sp, #0x20]          ; 02078A38 20509de5
	bl       MiCpuCopy8               ; 02078A3C af3dfeeb
	cmp      r8, #1                   ; 02078A40 010058e3
	bne      .loc_02078A5C            ; 02078A44 0400001a
	mov      r0, r7                   ; 02078A48 0700a0e1
	mov      r1, sb                   ; 02078A4C 0910a0e1
	mov      r2, r6                   ; 02078A50 0620a0e1
	bl       Sub_020783F8             ; 02078A54 67feffeb
	b        .loc_02078A78            ; 02078A58 060000ea
.loc_02078A5C:
	cmp      r8, #0                   ; 02078A5C 000058e3
	beq      .loc_02078A78            ; 02078A60 0400000a
	mov      r0, r7                   ; 02078A64 0700a0e1
	mov      r1, sb                   ; 02078A68 0910a0e1
	mov      r2, r8                   ; 02078A6C 0820a0e1
	mov      r3, r6                   ; 02078A70 0630a0e1
	bl       Sub_020782D0             ; 02078A74 15feffeb
.loc_02078A78:
	ldr      r0, [sp, #0x2c]          ; 02078A78 2c009de5
	ldr      r2, [sp, #0x28]          ; 02078A7C 28209de5
	mov      r1, r7                   ; 02078A80 0710a0e1
	mov      r3, r5                   ; 02078A84 0530a0e1
	bl       Sub_020782D0             ; 02078A88 10feffeb
	sub      r1, r6, r5               ; 02078A8C 051046e0
	ldr      r0, [sp, #0x2c]          ; 02078A90 2c009de5
	lsl      sb, r1, #1               ; 02078A94 8190a0e1
	mov      r8, #0                   ; 02078A98 0080a0e3
	mov      r1, r8                   ; 02078A9C 0810a0e1
	mov      r2, sb                   ; 02078AA0 0920a0e1
	add      r0, r0, r5, lsl #1       ; 02078AA4 850080e0
	bl       MiCpuFill8               ; 02078AA8 363dfeeb
	ldr      r0, [sp, #0x30]          ; 02078AAC 30009de5
	ldr      r1, [sp, #0x2c]          ; 02078AB0 2c109de5
	ldr      r2, [sp, #0x24]          ; 02078AB4 24209de5
	mov      r3, r6                   ; 02078AB8 0630a0e1
	bl       Sub_020782D0             ; 02078ABC 03feffeb
	mov      r0, r7                   ; 02078AC0 0700a0e1
	mov      r1, r7                   ; 02078AC4 0710a0e1
	ldr      r2, [sp, #0x30]          ; 02078AC8 30209de5
	mov      r3, r6                   ; 02078ACC 0630a0e1
	bl       Sub_0207801C             ; 02078AD0 51fdffeb
	mov      r2, sb                   ; 02078AD4 0920a0e1
	mov      r0, r7                   ; 02078AD8 0700a0e1
	add      r1, r7, r5, lsl #1       ; 02078ADC 851087e0
	bl       Memcpy_0201C5E0          ; 02078AE0 be8efeeb
	add      r0, r7, r6, lsl #1       ; 02078AE4 860087e0
	sub      r0, r0, r5, lsl #1       ; 02078AE8 850040e0
	lsl      r2, r5, #1               ; 02078AEC 8520a0e1
	mov      r1, r8                   ; 02078AF0 0810a0e1
	bl       MiCpuFill8               ; 02078AF4 233dfeeb
	mov      r0, r7                   ; 02078AF8 0700a0e1
	ldr      r1, [sp, #0x24]          ; 02078AFC 24109de5
	mov      r2, r6                   ; 02078B00 0620a0e1
	bl       Strlen_02078264          ; 02078B04 d6fdffeb
	cmp      r0, #0                   ; 02078B08 000050e3
	beq      .loc_02078B1C            ; 02078B0C 0200000a
	cmp      r0, #1                   ; 02078B10 010050e3
	beq      .loc_02078B30            ; 02078B14 0500000a
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02078B18 f883bde8
.loc_02078B1C:
	mov      r0, r7                   ; 02078B1C 0700a0e1
	mov      r1, r8                   ; 02078B20 0810a0e1
	mov      r2, r4                   ; 02078B24 0420a0e1
	bl       MiCpuFill8               ; 02078B28 163dfeeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02078B2C f883bde8
.loc_02078B30:
	ldr      r2, [sp, #0x24]          ; 02078B30 24209de5
	mov      r0, r7                   ; 02078B34 0700a0e1
	mov      r1, r7                   ; 02078B38 0710a0e1
	mov      r3, r6                   ; 02078B3C 0630a0e1
	bl       Sub_02078158             ; 02078B40 84fdffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02078B44 f883bde8


Sub_02078B48::
; Uses multiply instructions
; Contains a loop
; arm at 0x02078B48, 0x21C bytes
; calls: MiCpuFill8, Strlen_02077FC4, Sub_020788D0, Sub_020782D0, Memcpy_02078200, Sub_02078570, Sub_02078A1C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02078B48 f84f2de9
	sub      sp, sp, #0x30            ; 02078B4C 30d04de2
	mov      sl, r3                   ; 02078B50 03a0a0e1
	mov      r3, #0x16                ; 02078B54 1630a0e3
	mul      r4, sl, r3               ; 02078B58 9a0304e0
	ldr      r3, [pc, #0x1f8]         ; 02078B5C f8319fe5
	mov      fp, r0                   ; 02078B60 00b0a0e1
	ldr      r3, [r3]                 ; 02078B64 003093e5
	mov      r0, r4                   ; 02078B68 0400a0e1
	ldr      sb, [sp, #0x58]          ; 02078B6C 58909de5
	str      r1, [sp, #0x14]          ; 02078B70 14108de5
	str      r2, [sp, #0x18]          ; 02078B74 18208de5
	blx      r3                       ; 02078B78 33ff2fe1
	str      r0, [sp, #0x2c]          ; 02078B7C 2c008de5
	cmp      r0, #0                   ; 02078B80 000050e3
	addeq    sp, sp, #0x30            ; 02078B84 30d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02078B88 f88fbd08
	mov      r5, #0                   ; 02078B8C 0050a0e3
	mov      r1, r5                   ; 02078B90 0510a0e1
	mov      r2, r4                   ; 02078B94 0420a0e1
	bl       MiCpuFill8               ; 02078B98 fa3cfeeb
	ldr      r0, [sp, #0x2c]          ; 02078B9C 2c009de5
	mov      r1, sl                   ; 02078BA0 0a10a0e1
	add      r6, r0, sl, lsl #1       ; 02078BA4 8a6080e0
	add      r0, r6, sl, lsl #1       ; 02078BA8 8a0086e0
	add      r7, r0, sl, lsl #1       ; 02078BAC 8a7080e0
	add      r8, r7, sl, lsl #1       ; 02078BB0 8a8087e0
	str      r0, [sp, #0x28]          ; 02078BB4 28008de5
	add      r0, r8, sl, lsl #1       ; 02078BB8 8a0088e0
	str      r0, [sp, #0x24]          ; 02078BBC 24008de5
	add      r0, r0, sl, lsl #1       ; 02078BC0 8a0080e0
	str      r0, [sp, #0x20]          ; 02078BC4 20008de5
	mov      r0, sb                   ; 02078BC8 0900a0e1
	bl       Strlen_02077FC4          ; 02078BCC fcfcffeb
	mov      r4, r0                   ; 02078BD0 0040a0e1
	ldr      r0, [sp, #0x2c]          ; 02078BD4 2c009de5
	lsl      r2, r4, #1               ; 02078BD8 8420a0e1
	mov      r1, #1                   ; 02078BDC 0110a0e3
	strh     r1, [r0, r2]             ; 02078BE0 b21080e1
	ldr      r0, [sp, #0x28]          ; 02078BE4 28009de5
	ldr      r1, [sp, #0x2c]          ; 02078BE8 2c109de5
	str      r0, [sp]                 ; 02078BEC 00008de5
	mov      r0, r6                   ; 02078BF0 0600a0e1
	mov      r2, sb                   ; 02078BF4 0920a0e1
	mov      r3, sl                   ; 02078BF8 0a30a0e1
	bl       Sub_020788D0             ; 02078BFC 33ffffeb
	ldr      r1, [sp, #0x2c]          ; 02078C00 2c109de5
	mov      r0, r7                   ; 02078C04 0700a0e1
	mov      r2, r6                   ; 02078C08 0620a0e1
	mov      r3, sl                   ; 02078C0C 0a30a0e1
	bl       Sub_020782D0             ; 02078C10 aefdffeb
	mov      r2, #1                   ; 02078C14 0120a0e3
	mov      r0, r6                   ; 02078C18 0600a0e1
	mov      r1, r7                   ; 02078C1C 0710a0e1
	mov      r3, sl                   ; 02078C20 0a30a0e1
	bl       Memcpy_02078200          ; 02078C24 75fdffeb
	ldr      r0, [sp, #0x20]          ; 02078C28 20009de5
	str      sl, [sp]                 ; 02078C2C 00a08de5
	str      r0, [sp, #4]             ; 02078C30 04008de5
	mov      r0, r6                   ; 02078C34 0600a0e1
	mov      r1, r6                   ; 02078C38 0610a0e1
	mov      r2, sb                   ; 02078C3C 0920a0e1
	mov      r3, r5                   ; 02078C40 0530a0e1
	bl       Sub_02078570             ; 02078C44 49feffeb
	ldr      r1, [sp, #0x14]          ; 02078C48 14109de5
	ldr      r0, [sp, #0x28]          ; 02078C4C 28009de5
	ldr      r2, [sp, #0x2c]          ; 02078C50 2c209de5
	mov      r3, sl                   ; 02078C54 0a30a0e1
	bl       Sub_020782D0             ; 02078C58 9cfdffeb
	ldr      r1, [sp, #0x28]          ; 02078C5C 28109de5
	ldr      r0, [sp, #0x20]          ; 02078C60 20009de5
	str      sl, [sp]                 ; 02078C64 00a08de5
	str      r0, [sp, #4]             ; 02078C68 04008de5
	mov      r0, r5                   ; 02078C6C 0500a0e1
	mov      r2, sb                   ; 02078C70 0920a0e1
	mov      r3, r1                   ; 02078C74 0130a0e1
	bl       Sub_02078570             ; 02078C78 3cfeffeb
	ldr      r0, [sp, #0x20]          ; 02078C7C 20009de5
	str      sl, [sp]                 ; 02078C80 00a08de5
	str      r0, [sp, #4]             ; 02078C84 04008de5
	ldr      r1, [sp, #0x2c]          ; 02078C88 2c109de5
	mov      r0, r5                   ; 02078C8C 0500a0e1
	mov      r2, sb                   ; 02078C90 0920a0e1
	mov      r3, fp                   ; 02078C94 0b30a0e1
	bl       Sub_02078570             ; 02078C98 34feffeb
	lsls     r0, r4, #4               ; 02078C9C 0402b0e1
	str      r0, [sp, #0x1c]          ; 02078CA0 1c008de5
	beq      .loc_02078D20            ; 02078CA4 1d00000a
.loc_02078CA8:
	stm      sp, {r4, sb}             ; 02078CA8 10028de8
	str      r6, [sp, #8]             ; 02078CAC 08608de5
	str      r7, [sp, #0xc]           ; 02078CB0 0c708de5
	ldr      r1, [sp, #0x24]          ; 02078CB4 24109de5
	mov      r0, fp                   ; 02078CB8 0b00a0e1
	mov      r2, #1                   ; 02078CBC 0120a0e3
	mov      r3, sl                   ; 02078CC0 0a30a0e1
	str      r8, [sp, #0x10]          ; 02078CC4 10808de5
	bl       Sub_02078A1C             ; 02078CC8 53ffffeb
	ldr      r1, [sp, #0x18]          ; 02078CCC 18109de5
	sub      r2, r4, r5, asr #4       ; 02078CD0 452244e0
	add      r1, r1, r2, lsl #1       ; 02078CD4 821081e0
	ldrh     r2, [r1, #-2]            ; 02078CD8 b22051e1
	and      r0, r5, #0xf             ; 02078CDC 0f0005e2
	mov      r1, #0x8000              ; 02078CE0 0219a0e3
	tst      r2, r1, lsr r0           ; 02078CE4 310012e1
	beq      .loc_02078D10            ; 02078CE8 0800000a
	stm      sp, {r4, sb}             ; 02078CEC 10028de8
	str      r6, [sp, #8]             ; 02078CF0 08608de5
	str      r7, [sp, #0xc]           ; 02078CF4 0c708de5
	ldr      r1, [sp, #0x24]          ; 02078CF8 24109de5
	ldr      r2, [sp, #0x28]          ; 02078CFC 28209de5
	mov      r0, fp                   ; 02078D00 0b00a0e1
	mov      r3, sl                   ; 02078D04 0a30a0e1
	str      r8, [sp, #0x10]          ; 02078D08 10808de5
	bl       Sub_02078A1C             ; 02078D0C 42ffffeb
.loc_02078D10:
	ldr      r0, [sp, #0x1c]          ; 02078D10 1c009de5
	add      r5, r5, #1               ; 02078D14 015085e2
	cmp      r5, r0                   ; 02078D18 000055e1
	blo      .loc_02078CA8            ; 02078D1C e1ffff3a
.loc_02078D20:
	stm      sp, {r4, sb}             ; 02078D20 10028de8
	str      r6, [sp, #8]             ; 02078D24 08608de5
	str      r7, [sp, #0xc]           ; 02078D28 0c708de5
	ldr      r1, [sp, #0x24]          ; 02078D2C 24109de5
	mov      r0, fp                   ; 02078D30 0b00a0e1
	mov      r3, sl                   ; 02078D34 0a30a0e1
	mov      r2, #0                   ; 02078D38 0020a0e3
	str      r8, [sp, #0x10]          ; 02078D3C 10808de5
	bl       Sub_02078A1C             ; 02078D40 35ffffeb
	ldr      r1, [pc, #0x14]          ; 02078D44 14109fe5
	ldr      r0, [sp, #0x2c]          ; 02078D48 2c009de5
	ldr      r1, [r1]                 ; 02078D4C 001091e5
	blx      r1                       ; 02078D50 31ff2fe1
	add      sp, sp, #0x30            ; 02078D54 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02078D58 f88fbde8
	.word    0x02164F9C          ; 02078D5C
	.word    0x02164FCC          ; 02078D60


Sub_02078D64::
; Contains a loop
; arm at 0x02078D64, 0x5C bytes
; calls: MiCpuFill8
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02078D64 70402de9
	mov      r6, r1                   ; 02078D68 0160a0e1
	mov      r5, r2                   ; 02078D6C 0250a0e1
	lsl      r2, r3, #1               ; 02078D70 8320a0e1
	mov      r1, #0                   ; 02078D74 0010a0e3
	mov      r4, r0                   ; 02078D78 0040a0e1
	bl       MiCpuFill8               ; 02078D7C 813cfeeb
	sub      r0, r5, #1               ; 02078D80 010045e2
	cmp      r5, #1                   ; 02078D84 010055e3
	add      r6, r6, r0               ; 02078D88 006086e0
	ble      .loc_02078DB0            ; 02078D8C 070000da
.loc_02078D90:
	ldrb     r1, [r6]                 ; 02078D90 0010d6e5
	ldrb     r0, [r6, #-1]            ; 02078D94 010056e5
	sub      r5, r5, #2               ; 02078D98 025045e2
	cmp      r5, #1                   ; 02078D9C 010055e3
	add      r0, r1, r0, lsl #8       ; 02078DA0 000481e0
	strh     r0, [r4], #2             ; 02078DA4 b200c4e0
	sub      r6, r6, #2               ; 02078DA8 026046e2
	bgt      .loc_02078D90            ; 02078DAC f7ffffca
.loc_02078DB0:
	cmp      r5, #0                   ; 02078DB0 000055e3
	ldrbgt   r0, [r6]                 ; 02078DB4 0000d6c5
	strhgt   r0, [r4]                 ; 02078DB8 b000c4c1
	pop      {r4, r5, r6, pc}         ; 02078DBC 7080bde8


Memcpy_02078DC0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02078DC0, 0x44 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	sub      r3, r2, #1               ; 02078DC0 013042e2
	cmp      r2, #1                   ; 02078DC4 010052e3
	add      r0, r0, r3               ; 02078DC8 030080e0
	ble      .loc_02078DF4            ; 02078DCC 080000da
.loc_02078DD0:
	ldrh     r3, [r1]                 ; 02078DD0 b030d1e1
	sub      ip, r0, #1               ; 02078DD4 01c040e2
	sub      r2, r2, #2               ; 02078DD8 022042e2
	strb     r3, [r0], #-2            ; 02078DDC 023040e4
	ldrh     r3, [r1], #2             ; 02078DE0 b230d1e0
	cmp      r2, #1                   ; 02078DE4 010052e3
	asr      r3, r3, #8               ; 02078DE8 4334a0e1
	strb     r3, [ip]                 ; 02078DEC 0030cce5
	bgt      .loc_02078DD0            ; 02078DF0 f6ffffca
.loc_02078DF4:
	cmp      r2, #0                   ; 02078DF4 000052e3
	ldrhgt   r1, [r1]                 ; 02078DF8 b010d1c1
	strbgt   r1, [r0]                 ; 02078DFC 0010c0c5
	bx       lr                       ; 02078E00 1eff2fe1


Memcpy_02078E04::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02078E04, 0xB8 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02078E04 f0412de9
	mov      r3, #0                   ; 02078E08 0030a0e3
	ldr      r1, [pc, #0x8c]          ; 02078E0C 8c109fe5
	ldr      r0, [pc, #0x8c]          ; 02078E10 8c009fe5
	b        .loc_02078E24            ; 02078E14 020000ea
.loc_02078E18:
	add      r2, r1, r3, lsl #8       ; 02078E18 032481e0
	str      r2, [r0, r3, lsl #2]     ; 02078E1C 032180e7
	add      r3, r3, #1               ; 02078E20 013083e2
.loc_02078E24:
	cmp      r3, #0x96                ; 02078E24 960053e3
	blt      .loc_02078E18            ; 02078E28 faffffba
	; func pointer
	ldr      r7, [pc, #0x74]          ; 02078E2C 74709fe5
	ldr      ip, [pc, #0x68]          ; 02078E30 68c09fe5
	ldr      r0, [pc, #0x70]          ; 02078E34 70009fe5
	str      r7, [ip]                 ; 02078E38 00708ce5
	mov      r8, #0                   ; 02078E3C 0080a0e3
	strh     r8, [ip, #0x18]          ; 02078E40 b881cce1
	ldr      lr, [r0, #8]             ; 02078E44 08e090e5
	; ptr 0x02151A8C
	ldr      r1, [pc, #0x60]          ; 02078E48 60109fe5
	ldr      r2, [pc, #0x50]          ; 02078E4C 50209fe5
	ldr      r3, [r1]                 ; 02078E50 003091e5
	add      r5, lr, #1               ; 02078E54 01508ee2
	str      r8, [r2]                 ; 02078E58 008082e5
	add      r4, r3, #8               ; 02078E5C 084083e2
	add      r3, r5, #1               ; 02078E60 013085e2
	ldr      r6, [pc, #0x48]          ; 02078E64 48609fe5
	str      r8, [ip, #4]             ; 02078E68 04808ce5
	str      r6, [ip, #8]             ; 02078E6C 08608ce5
	str      lr, [ip, #0x14]          ; 02078E70 14e08ce5
	ldr      lr, [pc, #0x3c]          ; 02078E74 3ce09fe5
	str      r7, [ip, #0x100]         ; 02078E78 00718ce5
	strh     lr, [r6, #0x18]          ; 02078E7C b8e1c6e1
	str      ip, [ip, #0x104]         ; 02078E80 04c18ce5
	str      r8, [ip, #0x108]         ; 02078E84 08818ce5
	str      r8, [r2, #4]             ; 02078E88 048082e5
	str      r4, [r1]                 ; 02078E8C 004081e5
	str      r3, [r0, #8]             ; 02078E90 083080e5
	str      r5, [ip, #0x114]         ; 02078E94 14518ce5
	str      ip, [r0, #4]             ; 02078E98 04c080e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02078E9C f081bde8
	.word    0x02169F00          ; 02078EA0
	.word    0x02169C30          ; 02078EA4
	; func pointer -> Thunk_02079028
	.word    0x02079028          ; 02078EA8
	.word    0x02169C24          ; 02078EAC
	.word    0x02151A8C          ; 02078EB0
	.word    0x0216A000          ; 02078EB4
	.word    0x0000FFFF          ; 02078EB8


Sub_02078EBC::
; Contains a loop
; arm at 0x02078EBC, 0x70 bytes
; calls: Thunk_02079150, Sub_02078F2C, Sub_02078FD8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02078EBC 10402de9
	bl       Thunk_02079150           ; 02078EC0 a20000eb
	ldr      r1, [r0, #8]             ; 02078EC4 081090e5
	ldr      r4, [pc, #0x58]          ; 02078EC8 58409fe5
	str      r1, [r4, #4]             ; 02078ECC 041084e5
	ldr      r0, [r1, #8]             ; 02078ED0 080091e5
	cmp      r0, #0                   ; 02078ED4 000050e3
	beq      .loc_02078F08            ; 02078ED8 0a00000a
.loc_02078EDC:
	ldr      r0, [r1, #0xc]           ; 02078EDC 0c0091e5
	cmp      r0, #0                   ; 02078EE0 000050e3
	bne      .loc_02078EF0            ; 02078EE4 0100001a
	ldr      r0, [r1]                 ; 02078EE8 000091e5
	blx      r0                       ; 02078EEC 30ff2fe1
.loc_02078EF0:
	ldr      r0, [r4, #4]             ; 02078EF0 040094e5
	ldr      r1, [r0, #8]             ; 02078EF4 081090e5
	str      r1, [r4, #4]             ; 02078EF8 041084e5
	ldr      r0, [r1, #8]             ; 02078EFC 080091e5
	cmp      r0, #0                   ; 02078F00 000050e3
	bne      .loc_02078EDC            ; 02078F04 f4ffff1a
.loc_02078F08:
	bl       Sub_02078F2C             ; 02078F08 070000eb
	bl       Sub_02078FD8             ; 02078F0C 310000eb
	ldr      r0, [pc, #0x10]          ; 02078F10 10009fe5
	ldrh     r2, [r0]                 ; 02078F14 b020d0e1
	ldrh     r1, [r0, #2]             ; 02078F18 b210d0e1
	cmp      r2, r1                   ; 02078F1C 010052e1
	strhhi   r2, [r0, #2]             ; 02078F20 b220c081
	pop      {r4, pc}                 ; 02078F24 1080bde8
	.word    0x02169C24          ; 02078F28


Sub_02078F2C::
; Contains a loop
; arm at 0x02078F2C, 0xAC bytes
; calls: Thunk_02079150, MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02078F2C f0412de9
	bl       Thunk_02079150           ; 02078F30 860000eb
	ldr      r1, [r0, #8]             ; 02078F34 081090e5
	ldr      r8, [pc, #0x90]          ; 02078F38 90809fe5
	str      r1, [r8, #4]             ; 02078F3C 041088e5
	ldr      r0, [r1, #8]             ; 02078F40 080091e5
	cmp      r0, #0                   ; 02078F44 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02078F48 f081bd08
	; ptr 0x02151A8C
	ldr      r7, [pc, #0x80]          ; 02078F4C 80709fe5
	mov      r5, #0                   ; 02078F50 0050a0e3
	mov      r4, #0x100               ; 02078F54 014ca0e3
.loc_02078F58:
	ldr      r0, [r1, #0xc]           ; 02078F58 0c0091e5
	ldr      r6, [r1, #8]             ; 02078F5C 086091e5
	cmp      r0, #1                   ; 02078F60 010050e3
	bne      .loc_02078FB8            ; 02078F64 1300001a
	ldr      r0, [r1, #4]             ; 02078F68 040091e5
	str      r6, [r0, #8]             ; 02078F6C 086080e5
	ldr      r0, [r8, #4]             ; 02078F70 040098e5
	ldr      r1, [r0, #4]             ; 02078F74 041090e5
	ldr      r0, [r0, #8]             ; 02078F78 080090e5
	str      r1, [r0, #4]             ; 02078F7C 041080e5
	ldr      r0, [r8, #4]             ; 02078F80 040098e5
	ldr      r1, [r0, #0x10]          ; 02078F84 101090e5
	cmp      r1, #0                   ; 02078F88 000051e3
	beq      .loc_02078F94            ; 02078F8C 0000000a
	blx      r1                       ; 02078F90 31ff2fe1
.loc_02078F94:
	ldr      r0, [r8, #4]             ; 02078F94 040098e5
	mov      r1, r5                   ; 02078F98 0510a0e1
	mov      r2, r4                   ; 02078F9C 0420a0e1
	bl       MiCpuFill8               ; 02078FA0 f83bfeeb
	ldr      r1, [r7]                 ; 02078FA4 001097e5
	ldr      r0, [r8, #4]             ; 02078FA8 040098e5
	sub      r1, r1, #4               ; 02078FAC 041041e2
	str      r1, [r7]                 ; 02078FB0 001087e5
	str      r0, [r1]                 ; 02078FB4 000081e5
.loc_02078FB8:
	str      r6, [r8, #4]             ; 02078FB8 046088e5
	ldr      r0, [r6, #8]             ; 02078FBC 080096e5
	mov      r1, r6                   ; 02078FC0 0610a0e1
	cmp      r0, #0                   ; 02078FC4 000050e3
	bne      .loc_02078F58            ; 02078FC8 e2ffff1a
	pop      {r4, r5, r6, r7, r8, pc} ; 02078FCC f081bde8
	.word    0x02169C24          ; 02078FD0
	.word    0x02151A8C          ; 02078FD4


Sub_02078FD8::
; Contains a loop
; arm at 0x02078FD8, 0x50 bytes
; calls: Thunk_02079150
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02078FD8 10402de9
	ldr      r4, [pc, #0x40]          ; 02078FDC 40409fe5
	mov      r0, #0                   ; 02078FE0 0000a0e3
	strh     r0, [r4]                 ; 02078FE4 b000c4e1
	bl       Thunk_02079150           ; 02078FE8 580000eb
	ldr      r1, [r0, #8]             ; 02078FEC 081090e5
	str      r1, [r4, #4]             ; 02078FF0 041084e5
	ldr      r0, [r1, #8]             ; 02078FF4 080091e5
	cmp      r0, #0                   ; 02078FF8 000050e3
	popeq    {r4, pc}                 ; 02078FFC 1080bd08
.loc_02079000:
	ldrh     r0, [r4]                 ; 02079000 b000d4e1
	add      r0, r0, #1               ; 02079004 010080e2
	strh     r0, [r4]                 ; 02079008 b000c4e1
	ldr      r1, [r1, #8]             ; 0207900C 081091e5
	str      r1, [r4, #4]             ; 02079010 041084e5
	ldr      r0, [r1, #8]             ; 02079014 080091e5
	cmp      r0, #0                   ; 02079018 000050e3
	bne      .loc_02079000            ; 0207901C f7ffff1a
	pop      {r4, pc}                 ; 02079020 1080bde8
	.word    0x02169C24          ; 02079024


Thunk_02079028::
; Thunk/veneer: forwards control to another routine
; arm at 0x02079028, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 02079028 1eff2fe1


TaskCreate::
; Leaf function (calls nothing)
; arm at 0x0207902C, 0x14 bytes
; called from 70 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 0207902C 08c09fe5
	mov      r2, r1                   ; 02079030 0120a0e1
	mov      r1, #0                   ; 02079034 0010a0e3
	bx       ip                       ; 02079038 1cff2fe1
	; func pointer -> CacheMpu_02079040
	.word    0x02079040          ; 0207903C


CacheMpu_02079040::
; Contains a loop
; arm at 0x02079040, 0xB4 bytes, class: cache_mpu
; calls: Thunk_02079150, CacheMpu_020076A4
; called from 43 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02079040 f8402de9
	mov      r7, r0                   ; 02079044 0070a0e1
	mov      r6, r1                   ; 02079048 0160a0e1
	mov      r5, r2                   ; 0207904C 0250a0e1
	bl       Thunk_02079150           ; 02079050 3e0000eb
	; ptr 0x02151A8C
	ldr      r1, [pc, #0x9c]          ; 02079054 9c109fe5
	ldr      r2, [pc, #0x9c]          ; 02079058 9c209fe5
	ldr      r1, [r1]                 ; 0207905C 001091e5
	mov      r4, r0                   ; 02079060 0040a0e1
	cmp      r1, r2                   ; 02079064 020051e1
	bne      .loc_02079070            ; 02079068 0000001a
	bl       CacheMpu_020076A4        ; 0207906C 8c39feeb
.loc_02079070:
	; ptr 0x02151A8C
	ldr      r2, [pc, #0x80]          ; 02079070 80209fe5
	mov      ip, #0                   ; 02079074 00c0a0e3
	ldr      r3, [r2]                 ; 02079078 003092e5
	ldr      r1, [pc, #0x7c]          ; 0207907C 7c109fe5
	ldr      r0, [r3]                 ; 02079080 000093e5
	str      ip, [r3]                 ; 02079084 00c083e5
	ldr      r3, [r2]                 ; 02079088 003092e5
	add      r3, r3, #4               ; 0207908C 043083e2
	str      r3, [r2]                 ; 02079090 003082e5
	str      r7, [r0]                 ; 02079094 007080e5
	str      r6, [r0, #0x10]          ; 02079098 106080e5
	strh     r5, [r0, #0x18]          ; 0207909C b851c0e1
	ldr      r3, [r1, #8]             ; 020790A0 083091e5
	add      r2, r3, #1               ; 020790A4 012083e2
	str      r2, [r1, #8]             ; 020790A8 082081e5
	str      r3, [r0, #0x14]          ; 020790AC 143080e5
	strh     ip, [r0, #0x1a]          ; 020790B0 bac1c0e1
	ldr      r2, [r1, #8]             ; 020790B4 082091e5
	cmp      r2, #0                   ; 020790B8 000052e3
	moveq    r2, #2                   ; 020790BC 0220a003
	streq    r2, [r1, #8]             ; 020790C0 08208105
.loc_020790C4:
	ldrh     r1, [r4, #0x18]          ; 020790C4 b811d4e1
	cmp      r1, r5                   ; 020790C8 050051e1
	bls      .loc_020790EC            ; 020790CC 0600009a
	str      r4, [r0, #8]             ; 020790D0 084080e5
	ldr      r1, [r4, #4]             ; 020790D4 041094e5
	str      r1, [r0, #4]             ; 020790D8 041080e5
	ldr      r1, [r4, #4]             ; 020790DC 041094e5
	str      r0, [r1, #8]             ; 020790E0 080081e5
	str      r0, [r4, #4]             ; 020790E4 040084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020790E8 f880bde8
.loc_020790EC:
	ldr      r4, [r4, #8]             ; 020790EC 084094e5
	b        .loc_020790C4            ; 020790F0 f3ffffea


Sub_020790F4::
; General logic (not yet identified)
; arm at 0x020790F4, 0x10 bytes
; called from 0 known site(s)
	.arm
	pop      {r3, r4, r5, r6, r7, pc} ; 020790F4 f880bde8
	.word    0x02151A8C          ; 020790F8
	.word    0x02169E88          ; 020790FC
	.word    0x02169C24          ; 02079100


Sub_02079104::
; General logic (not yet identified)
; arm at 0x02079104, 0x14 bytes
; calls: TaskCreate
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02079104 10402de9
	mov      r4, r2                   ; 02079108 0240a0e1
	bl       TaskCreate               ; 0207910C c6ffffeb
	strh     r4, [r0, #0x1a]          ; 02079110 ba41c0e1
	pop      {r4, pc}                 ; 02079114 1080bde8


TaskDelete::
; Leaf function (calls nothing)
; arm at 0x02079118, 0x10 bytes
; called from 112 known site(s)
	.arm
	cmp      r0, #0                   ; 02079118 000050e3
	movne    r1, #1                   ; 0207911C 0110a013
	strne    r1, [r0, #0xc]           ; 02079120 0c108015
	bx       lr                       ; 02079124 1eff2fe1


TaskDeleteById::
; General logic (not yet identified)
; arm at 0x02079128, 0x18 bytes
; calls: TaskFindById, TaskDelete
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 02079128 08402de9
	cmp      r0, #1                   ; 0207912C 010050e3
	popls    {r3, pc}                 ; 02079130 0880bd98
	bl       TaskFindById             ; 02079134 080000eb
	bl       TaskDelete               ; 02079138 f6ffffeb
	pop      {r3, pc}                 ; 0207913C 0880bde8


TaskGetCurrent::
; Thunk/veneer: forwards control to another routine
; arm at 0x02079140, 0x10 bytes
; called from 213 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02079140 04009fe5
	ldr      r0, [r0, #4]             ; 02079144 040090e5
	bx       lr                       ; 02079148 1eff2fe1
	.word    0x02169C24          ; 0207914C


Thunk_02079150::
; Thunk/veneer: forwards control to another routine
; arm at 0x02079150, 0xC bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [pc]                 ; 02079150 00009fe5
	bx       lr                       ; 02079154 1eff2fe1
	.word    0x02169F00          ; 02079158


TaskFindById::
; Contains a loop
; arm at 0x0207915C, 0x40 bytes
; calls: Thunk_02079150
; called from 147 known site(s)
	.arm
	push     {r4, lr}                 ; 0207915C 10402de9
	mov      r4, r0                   ; 02079160 0040a0e1
	bl       Thunk_02079150           ; 02079164 f9ffffeb
	ldr      r0, [r0, #8]             ; 02079168 080090e5
	ldr      r2, [r0, #8]             ; 0207916C 082090e5
	cmp      r2, #0                   ; 02079170 000052e3
	beq      .loc_02079194            ; 02079174 0600000a
.loc_02079178:
	ldr      r1, [r0, #0x14]          ; 02079178 141090e5
	cmp      r1, r4                   ; 0207917C 040051e1
	popeq    {r4, pc}                 ; 02079180 1080bd08
	mov      r0, r2                   ; 02079184 0200a0e1
	ldr      r2, [r2, #8]             ; 02079188 082092e5
	cmp      r2, #0                   ; 0207918C 000052e3
	bne      .loc_02079178            ; 02079190 f8ffff1a
.loc_02079194:
	mov      r0, #0                   ; 02079194 0000a0e3
	pop      {r4, pc}                 ; 02079198 1080bde8


Sub_0207919C::
; Leaf function (calls nothing)
; arm at 0x0207919C, 0x10 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 0207919C 000050e3
	ldrne    r0, [r0, #0x14]          ; 020791A0 14009015
	moveq    r0, #0                   ; 020791A4 0000a003
	bx       lr                       ; 020791A8 1eff2fe1


Sub_020791AC::
; General logic (not yet identified)
; arm at 0x020791AC, 0x18 bytes
; calls: TaskFindById
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020791AC 08402de9
	bl       TaskFindById             ; 020791B0 e9ffffeb
	cmp      r0, #0                   ; 020791B4 000050e3
	moveq    r0, #1                   ; 020791B8 0100a003
	movne    r0, #0                   ; 020791BC 0000a013
	pop      {r3, pc}                 ; 020791C0 0880bde8


Sub_020791C4::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020791C4, 0x30 bytes
; called from 1 known site(s)
	.arm
	add      r0, r0, r1               ; 020791C4 010080e0
	b        .loc_020791E0            ; 020791C8 040000ea
.loc_020791CC:
	cmp      r0, #0x168               ; 020791CC 5a0f50e3
	subge    r0, r0, #0x168           ; 020791D0 5a0f40a2
	bge      .loc_020791E0            ; 020791D4 010000aa
	cmp      r0, #0                   ; 020791D8 000050e3
	addlt    r0, r0, #0x168           ; 020791DC 5a0f80b2
.loc_020791E0:
	cmp      r0, #0                   ; 020791E0 000050e3
	blt      .loc_020791CC            ; 020791E4 f8ffffba
	cmp      r0, #0x168               ; 020791E8 5a0f50e3
	bge      .loc_020791CC            ; 020791EC f6ffffaa
	bx       lr                       ; 020791F0 1eff2fe1


RandRange::
; rand_range(n): advances the global LCG (seed = seed*7+5) and returns
; (seed>>16) % n (n==0 is treated as 1).
; arm at 0x020791F4, 0x38 bytes
; calls: DivmodU32
; called from 26 known site(s)
	.arm
	push     {r3, lr}                 ; 020791F4 08402de9
	; ptr 0x02151A90
	ldr      r2, [pc, #0x28]          ; 020791F8 28209fe5
	movs     r1, r0                   ; 020791FC 0010b0e1
	ldr      r0, [r2]                 ; 02079200 000092e5
	moveq    r1, #1                   ; 02079204 0110a003
	rsb      r0, r0, r0, lsl #3       ; 02079208 800160e0
	add      r3, r0, #5               ; 0207920C 053080e2
	lsr      r0, r3, #0x10            ; 02079210 2308a0e1
	str      r3, [r2]                 ; 02079214 003082e5
	bl       DivmodU32                ; 02079218 d5abfeeb
	lsl      r0, r1, #0x10            ; 0207921C 0108a0e1
	lsr      r0, r0, #0x10            ; 02079220 2008a0e1
	pop      {r3, pc}                 ; 02079224 0880bde8
	.word    0x02151A90          ; 02079228


Sub_0207922C::
; General logic (not yet identified)
; arm at 0x0207922C, 0x2C bytes
; calls: TaskCreate
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0207922C 08402de9
	; func pointer
	ldr      r0, [pc, #0x14]          ; 02079230 14009fe5
	ldr      r1, [pc, #0x14]          ; 02079234 14109fe5
	bl       TaskCreate               ; 02079238 7bffffeb
	ldr      r0, [pc, #0x10]          ; 0207923C 10009fe5
	mov      r1, #0                   ; 02079240 0010a0e3
	str      r1, [r0]                 ; 02079244 001080e5
	pop      {r3, pc}                 ; 02079248 0880bde8
	; func pointer -> Display_020792E8
	.word    0x020792E8          ; 0207924C
	.word    0x0000F004          ; 02079250
	.word    0x02173500          ; 02079254


CacheMpu_02079258::
; Contains a loop
; arm at 0x02079258, 0x90 bytes, class: cache_mpu
; calls: CacheMpu_020076A4
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02079258 38402de9
	movs     r5, r0                   ; 0207925C 0050b0e1
	mov      r4, r1                   ; 02079260 0140a0e1
	popeq    {r3, r4, r5, pc}         ; 02079264 3880bd08
	ldr      r0, [pc, #0x6c]          ; 02079268 6c009fe5
	ldr      r0, [r0]                 ; 0207926C 000090e5
	cmp      r0, #0x20                ; 02079270 200050e3
	blt      .loc_0207927C            ; 02079274 000000ba
	bl       CacheMpu_020076A4        ; 02079278 0939feeb
.loc_0207927C:
	ldr      r0, [pc, #0x58]          ; 0207927C 58009fe5
	mov      r2, #0                   ; 02079280 0020a0e3
	ldr      ip, [r0]                 ; 02079284 00c090e5
	cmp      ip, #0                   ; 02079288 00005ce3
	ble      .loc_020792B8            ; 0207928C 090000da
	ldr      r1, [pc, #0x48]          ; 02079290 48109fe5
.loc_02079294:
	ldr      r0, [r1, r2, lsl #2]     ; 02079294 020191e7
	cmp      r0, r5                   ; 02079298 050050e1
	ldreq    r0, [pc, #0x40]          ; 0207929C 40009f05
	streq    r5, [r1, r2, lsl #2]     ; 020792A0 02518107
	streq    r4, [r0, r2, lsl #2]     ; 020792A4 02418007
	popeq    {r3, r4, r5, pc}         ; 020792A8 3880bd08
	add      r2, r2, #1               ; 020792AC 012082e2
	cmp      r2, ip                   ; 020792B0 0c0052e1
	blt      .loc_02079294            ; 020792B4 f6ffffba
.loc_020792B8:
	ldr      r0, [pc, #0x1c]          ; 020792B8 1c009fe5
	ldr      r3, [pc, #0x1c]          ; 020792BC 1c309fe5
	ldr      r1, [r0]                 ; 020792C0 001090e5
	ldr      r2, [pc, #0x18]          ; 020792C4 18209fe5
	add      r1, r1, #1               ; 020792C8 011081e2
	str      r5, [r3, ip, lsl #2]     ; 020792CC 0c5183e7
	str      r4, [r2, ip, lsl #2]     ; 020792D0 0c4182e7
	str      r1, [r0]                 ; 020792D4 001080e5
	pop      {r3, r4, r5, pc}         ; 020792D8 3880bde8
	.word    0x02173500          ; 020792DC
	.word    0x02173584          ; 020792E0
	.word    0x02173504          ; 020792E4


Display_020792E8::
; Contains a loop
; arm at 0x020792E8, 0x54 bytes, class: display
; calls: Display_0207FF7C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020792E8 70402de9
	bl       Display_0207FF7C         ; 020792EC 221b00eb
	ldr      r4, [pc, #0x38]          ; 020792F0 38409fe5
	ldr      r0, [r4]                 ; 020792F4 000094e5
	cmp      r0, #0                   ; 020792F8 000050e3
	pople    {r4, r5, r6, pc}         ; 020792FC 7080bdd8
	ldr      r6, [pc, #0x2c]          ; 02079300 2c609fe5
	ldr      r5, [pc, #0x2c]          ; 02079304 2c509fe5
.loc_02079308:
	ldr      r0, [r4]                 ; 02079308 000094e5
	sub      r2, r0, #1               ; 0207930C 012040e2
	ldr      r0, [r6, r2, lsl #2]     ; 02079310 020196e7
	ldr      r1, [r5, r2, lsl #2]     ; 02079314 021195e7
	str      r2, [r4]                 ; 02079318 002084e5
	blx      r1                       ; 0207931C 31ff2fe1
	ldr      r0, [r4]                 ; 02079320 000094e5
	cmp      r0, #0                   ; 02079324 000050e3
	bgt      .loc_02079308            ; 02079328 f6ffffca
	pop      {r4, r5, r6, pc}         ; 0207932C 7080bde8
	.word    0x02173500          ; 02079330
	.word    0x02173504          ; 02079334
	.word    0x02173584          ; 02079338


Sub_0207933C::
; Leaf function (calls nothing)
; arm at 0x0207933C, 0x44 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0]                 ; 0207933C 002090e5
	ldr      r1, [pc, #0x30]          ; 02079340 30109fe5
	cmp      r2, r1                   ; 02079344 010052e1
	movne    r0, #0                   ; 02079348 0000a013
	bxne     lr                       ; 0207934C 1eff2f11
	ldrh     r2, [r0, #4]             ; 02079350 b420d0e1
	ldr      r1, [pc, #0x20]          ; 02079354 20109fe5
	cmp      r2, r1                   ; 02079358 010052e1
	movne    r0, #0                   ; 0207935C 0000a013
	bxne     lr                       ; 02079360 1eff2f11
	ldrh     r0, [r0, #6]             ; 02079364 b600d0e1
	cmp      r0, #0x100               ; 02079368 010c50e3
	moveq    r0, #1                   ; 0207936C 0100a003
	movne    r0, #0                   ; 02079370 0000a013
	bx       lr                       ; 02079374 1eff2fe1
	.word    0x4352414E          ; 02079378
	.word    0x0000FFFE          ; 0207937C


Sub_02079380::
; Contains a loop
; arm at 0x02079380, 0x9C bytes
; calls: Sub_0207933C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02079380 f0412de9
	mov      r4, #0                   ; 02079384 0040a0e3
	mov      r6, r1                   ; 02079388 0160a0e1
	mov      r7, r0                   ; 0207938C 0070a0e1
	mov      r0, r6                   ; 02079390 0600a0e1
	mov      r5, r4                   ; 02079394 0450a0e1
	bl       Sub_0207933C             ; 02079398 e7ffffeb
	cmp      r0, #0                   ; 0207939C 000050e3
	moveq    r0, r4                   ; 020793A0 0400a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 020793A4 f081bd08
	ldrh     r0, [r6, #0xc]           ; 020793A8 bc00d6e1
	ldrh     r8, [r6, #0xe]           ; 020793AC be80d6e1
	mov      ip, r4                   ; 020793B0 04c0a0e1
	add      lr, r6, r0               ; 020793B4 00e086e0
	cmp      r8, #0                   ; 020793B8 000058e3
	ble      .loc_020793FC            ; 020793BC 0e0000da
	ldr      r0, [pc, #0x4c]          ; 020793C0 4c009fe5
	ldr      r1, [pc, #0x4c]          ; 020793C4 4c109fe5
	sub      r2, r0, #0xd0000         ; 020793C8 0d2840e2
.loc_020793CC:
	ldr      r3, [lr]                 ; 020793CC 00309ee5
	cmp      r3, r2                   ; 020793D0 020053e1
	beq      .loc_020793E4            ; 020793D4 0200000a
	cmp      r3, r1                   ; 020793D8 010053e1
	moveq    r5, lr                   ; 020793DC 0e50a001
	b        .loc_020793E8            ; 020793E0 000000ea
.loc_020793E4:
	mov      r4, lr                   ; 020793E4 0e40a0e1
.loc_020793E8:
	ldr      r3, [lr, #4]             ; 020793E8 04309ee5
	add      ip, ip, #1               ; 020793EC 01c08ce2
	cmp      ip, r8                   ; 020793F0 08005ce1
	add      lr, lr, r3               ; 020793F4 03e08ee0
	blt      .loc_020793CC            ; 020793F8 f3ffffba
.loc_020793FC:
	add      r0, r5, #8               ; 020793FC 080085e2
	str      r6, [r7, #0x5c]          ; 02079400 5c6087e5
	str      r4, [r7, #0x60]          ; 02079404 604087e5
	str      r0, [r7, #0x64]          ; 02079408 640087e5
	mov      r0, #1                   ; 0207940C 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02079410 f081bde8
	.word    0x464E5442          ; 02079414
	.word    0x46494D47          ; 02079418


Display_0207941C::
; Accesses hardware: Engine B display regs; IME/IE/IF interrupt regs
; arm at 0x0207941C, 0x11C bytes, class: display
; calls: Thunk_020061CC, Timer_02006954, Irq_02006B74, Sub_0200EED0, Thunk_020016F8, Display_0200177C, Gx3d_02001C70, Display_02001934 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207941C 70402de9
	mov      r6, r0                   ; 02079420 0060a0e1
	mov      r5, r1                   ; 02079424 0150a0e1
	bl       Thunk_020061CC           ; 02079428 6733feeb
	bl       Timer_02006954           ; 0207942C 4835feeb
	bl       Irq_02006B74             ; 02079430 cf35feeb
	bl       Sub_0200EED0             ; 02079434 a556feeb
	bl       Thunk_020016F8           ; 02079438 ae20feeb
	bl       Display_0200177C         ; 0207943C ce20feeb
	bl       Gx3d_02001C70            ; 02079440 0a22feeb
	bl       Display_02001934         ; 02079444 3a21feeb
	; HW: Engine B display regs
	ldr      r1, [pc, #0xdc]          ; 02079448 dc109fe5
	cmp      r6, #0                   ; 0207944C 000056e3
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 02079450 000091e5
	mov      r4, #0                   ; 02079454 0040a0e3
	bic      r0, r0, #0x10000         ; 02079458 0108c0e3
	; HW: Engine B display regs
	str      r0, [r1]                 ; 0207945C 000081e5
	beq      .loc_02079474            ; 02079460 0300000a
	mov      r1, r6                   ; 02079464 0610a0e1
	mov      r0, #1                   ; 02079468 0100a0e3
	bl       Memcpy_020048B4          ; 0207946C 102dfeeb
	orr      r4, r4, #1               ; 02079470 014084e3
.loc_02079474:
	cmp      r5, #0                   ; 02079474 000055e3
	beq      .loc_0207948C            ; 02079478 0300000a
	mov      r1, r5                   ; 0207947C 0510a0e1
	mov      r0, #0x2000              ; 02079480 020aa0e3
	bl       Memcpy_020048B4          ; 02079484 0a2dfeeb
	orr      r4, r4, #0x2000          ; 02079488 024a84e3
.loc_0207948C:
	mov      r0, r4                   ; 0207948C 0400a0e1
	bl       Irq_02004A80             ; 02079490 7a2dfeeb
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [pc, #0x94]          ; 02079494 94109fe5
	mov      r4, #1                   ; 02079498 0140a0e3
	; HW: IME/IE/IF interrupt regs
	ldrh     r0, [r1]                 ; 0207949C b000d1e1
	mov      r0, r4                   ; 020794A0 0400a0e1
	; HW: IME/IE/IF interrupt regs
	strh     r4, [r1]                 ; 020794A4 b040c1e1
	bl       Display_020018EC         ; 020794A8 0f21feeb
	bl       GfxMem_020795C4          ; 020794AC 440000eb
	bl       Sub_0207A058             ; 020794B0 e80200eb
	mov      r0, #0x40000             ; 020794B4 0107a0e3
	bl       Irq_02004A80             ; 020794B8 702dfeeb
	sub      r0, r4, #2               ; 020794BC 020044e2
	bl       Filesys_0200D43C         ; 020794C0 dd4ffeeb
	mov      r0, #0                   ; 020794C4 0000a0e3
	mov      r1, r0                   ; 020794C8 0010a0e1
	bl       Sub_0200D3EC             ; 020794CC c64ffeeb
	mov      r5, r0                   ; 020794D0 0050a0e1
	ldr      r0, [pc, #0x58]          ; 020794D4 58009fe5
	mov      r1, r5                   ; 020794D8 0510a0e1
	ldr      r0, [r0]                 ; 020794DC 000090e5
	mov      r2, #4                   ; 020794E0 0420a0e3
	bl       HeapAlloc                ; 020794E4 78bcfeeb
	movs     r4, r0                   ; 020794E8 0040b0e1
	beq      .loc_020794F4            ; 020794EC 0000000a
	bl       AllocCountInc            ; 020794F0 080300eb
.loc_020794F4:
	mov      r0, r4                   ; 020794F4 0400a0e1
	mov      r1, r5                   ; 020794F8 0510a0e1
	bl       Sub_0200D3EC             ; 020794FC ba4ffeeb
	bl       Memcpy_02078E04          ; 02079500 3ffeffeb
	bl       Sub_0207A158             ; 02079504 130300eb
	bl       Sub_0207ADC0             ; 02079508 2c0600eb
	bl       SoundHeapsCreate         ; 0207950C d40500eb
	bl       Timing_0200738C          ; 02079510 9d37feeb
	bl       Display_02001974         ; 02079514 1621feeb
	; HW: Engine B display regs
	ldr      r1, [pc, #0xc]           ; 02079518 0c109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 0207951C 000091e5
	orr      r0, r0, #0x10000         ; 02079520 010880e3
	; HW: Engine B display regs
	str      r0, [r1]                 ; 02079524 000081e5
	pop      {r4, r5, r6, pc}         ; 02079528 7080bde8
	; HW: Engine B display regs
	.word    0x04001000          ; 0207952C
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 02079530
	.word    0x02173614          ; 02079534


Gx3d_02079538::
; General logic (not yet identified)
; arm at 0x02079538, 0x60 bytes, class: gx3d
; calls: Gx3d_02001BEC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02079538 08402de9
	sub      sp, sp, #0x28            ; 0207953C 28d04de2
	; ptr 0x0211C410
	ldr      r0, [pc, #0x48]          ; 02079540 48009fe5
	; ptr 0x0211C41C
	ldr      ip, [pc, #0x48]          ; 02079544 48c09fe5
	add      lr, sp, #0x10            ; 02079548 10e08de2
	ldm      r0, {r0, r1, r2}         ; 0207954C 070090e8
	stm      lr, {r0, r1, r2}         ; 02079550 07008ee8
	ldm      ip, {r0, r1, r2}         ; 02079554 07009ce8
	add      r3, sp, #4               ; 02079558 04308de2
	stm      r3, {r0, r1, r2}         ; 0207955C 070083e8
	mov      r2, r3                   ; 02079560 0320a0e1
	add      r0, sp, #0x1c            ; 02079564 1c008de2
	mov      ip, #0                   ; 02079568 00c0a0e3
	mov      r1, lr                   ; 0207956C 0e10a0e1
	str      ip, [r0]                 ; 02079570 00c080e5
	str      ip, [r0, #4]             ; 02079574 04c080e5
	str      ip, [r0, #8]             ; 02079578 08c080e5
	mov      r3, #1                   ; 0207957C 0130a0e3
	str      ip, [sp]                 ; 02079580 00c08de5
	bl       Gx3d_02001BEC            ; 02079584 9821feeb
	add      sp, sp, #0x28            ; 02079588 28d08de2
	pop      {r3, pc}                 ; 0207958C 0880bde8
	.word    0x0211C410          ; 02079590
	.word    0x0211C41C          ; 02079594


Gx3d_02079598::
; Accesses hardware: 3D geometry engine (GXFIFO/commands/GXSTAT)
; Leaf function (calls nothing)
; arm at 0x02079598, 0x2C bytes, class: gx3d
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 02079598 18009fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	ldr      r2, [pc, #0x18]          ; 0207959C 18209fe5
	lsr      r1, r0, #0x10            ; 020795A0 2018a0e1
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r2]                 ; 020795A4 000082e5
	ldr      r0, [pc, #0x10]          ; 020795A8 10009fe5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r1, [r2, #4]             ; 020795AC 041082e5
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	str      r0, [r2, #-0x1c]         ; 020795B0 1c0002e5
	bx       lr                       ; 020795B4 1eff2fe1
	.word    0x4210FFFF          ; 020795B8
	; HW: 3D geometry engine (GXFIFO/commands/GXSTAT)
	.word    0x040004C0          ; 020795BC
	.word    0x001F00C0          ; 020795C0


GfxMem_020795C4::
; Accesses hardware: VRAM
; arm at 0x020795C4, 0x30 bytes, class: gfx_mem
; calls: Sub_02079654, Vram_02003FB0, Memcpy_02007EF0, Thunk_020044BC, GfxMem_020795F4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020795C4 08402de9
	bl       Sub_02079654             ; 020795C8 210000eb
	ldr      r0, [pc, #0x1c]          ; 020795CC 1c009fe5
	bl       Vram_02003FB0            ; 020795D0 762afeeb
	mov      r0, #0                   ; 020795D4 0000a0e3
	; HW: VRAM
	mov      r1, #0x6800000           ; 020795D8 1a15a0e3
	mov      r2, #0xa4000             ; 020795DC 2929a0e3
	bl       Memcpy_02007EF0          ; 020795E0 423afeeb
	bl       Thunk_020044BC           ; 020795E4 b42bfeeb
	bl       GfxMem_020795F4          ; 020795E8 010000eb
	pop      {r3, pc}                 ; 020795EC 0880bde8
	.word    0x000001FF          ; 020795F0


GfxMem_020795F4::
; Accesses hardware: OAM; Palette RAM
; arm at 0x020795F4, 0x60 bytes, class: gfx_mem
; calls: Memcpy_02007EF0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020795F4 f0412de9
	mov      r8, #0xc0                ; 020795F8 c080a0e3
	mov      r7, #0x400               ; 020795FC 017ba0e3
	mov      r0, r8                   ; 02079600 0800a0e1
	mov      r2, r7                   ; 02079604 0720a0e1
	; HW: OAM
	mov      r1, #0x7000000           ; 02079608 0714a0e3
	bl       Memcpy_02007EF0          ; 0207960C 373afeeb
	; HW: Palette RAM
	ldr      r5, [pc, #0x38]          ; 02079610 38509fe5
	mov      r6, #0                   ; 02079614 0060a0e3
	mov      r4, #0x200               ; 02079618 024ca0e3
	mov      r0, r6                   ; 0207961C 0600a0e1
	; HW: Palette RAM
	mov      r1, r5                   ; 02079620 0510a0e1
	mov      r2, r4                   ; 02079624 0420a0e1
	bl       Memcpy_02007EF0          ; 02079628 303afeeb
	mov      r0, r8                   ; 0207962C 0800a0e1
	mov      r2, r7                   ; 02079630 0720a0e1
	sub      r1, r7, #0xf9000000      ; 02079634 f91447e2
	bl       Memcpy_02007EF0          ; 02079638 2c3afeeb
	mov      r0, r6                   ; 0207963C 0600a0e1
	mov      r2, r4                   ; 02079640 0420a0e1
	; HW: Palette RAM
	add      r1, r5, #0x400           ; 02079644 011b85e2
	bl       Memcpy_02007EF0          ; 02079648 283afeeb
	pop      {r4, r5, r6, r7, r8, pc} ; 0207964C f081bde8
	; HW: Palette RAM
	.word    0x05000200          ; 02079650


Sub_02079654::
; General logic (not yet identified)
; arm at 0x02079654, 0x34 bytes
; calls: Thunk_02004218, Display_02004240, Thunk_020042B0, Thunk_0200422C, Display_02004264, Thunk_020042C4, Display_020042EC, Thunk_020042D8 ...
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02079654 08402de9
	bl       Thunk_02004218           ; 02079658 ee2afeeb
	bl       Display_02004240         ; 0207965C f72afeeb
	bl       Thunk_020042B0           ; 02079660 122bfeeb
	bl       Thunk_0200422C           ; 02079664 f02afeeb
	bl       Display_02004264         ; 02079668 fd2afeeb
	bl       Thunk_020042C4           ; 0207966C 142bfeeb
	bl       Display_020042EC         ; 02079670 1d2bfeeb
	bl       Thunk_020042D8           ; 02079674 172bfeeb
	bl       Display_02004314         ; 02079678 252bfeeb
	bl       Thunk_02004288           ; 0207967C 012bfeeb
	bl       Thunk_0200429C           ; 02079680 052bfeeb
	pop      {r3, pc}                 ; 02079684 0880bde8


Irq_02079688::
; Accesses hardware: IME/IE/IF interrupt regs
; arm at 0x02079688, 0x48 bytes, class: irq
; calls: Strlen_0200493C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02079688 38402de9
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [pc, #0x38]          ; 0207968C 38109fe5
	mov      r5, r0                   ; 02079690 0050a0e1
	; HW: IME/IE/IF interrupt regs
	ldr      r4, [r1]                 ; 02079694 004091e5
	tst      r4, #1                   ; 02079698 010014e3
	moveq    r0, #0                   ; 0207969C 0000a003
	beq      .loc_020796AC            ; 020796A0 0100000a
	mov      r0, #1                   ; 020796A4 0100a0e3
	bl       Strlen_0200493C          ; 020796A8 a32cfeeb
.loc_020796AC:
	str      r0, [r5]                 ; 020796AC 000085e5
	tst      r4, #0x2000              ; 020796B0 020a14e3
	moveq    r0, #0                   ; 020796B4 0000a003
	beq      .loc_020796C4            ; 020796B8 0100000a
	mov      r0, #0x2000              ; 020796BC 020aa0e3
	bl       Strlen_0200493C          ; 020796C0 9d2cfeeb
.loc_020796C4:
	str      r0, [r5, #4]             ; 020796C4 040085e5
	pop      {r3, r4, r5, pc}         ; 020796C8 3880bde8
	; HW: IME/IE/IF interrupt regs
	.word    0x04000210          ; 020796CC


Irq_020796D0::
; Accesses hardware: IME/IE/IF interrupt regs
; arm at 0x020796D0, 0x5C bytes, class: irq
; calls: Memcpy_020048B4, Irq_02004A80
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020796D0 38402de9
	mov      r5, r0                   ; 020796D4 0050a0e1
	ldr      r1, [r5]                 ; 020796D8 001095e5
	mov      r4, #0                   ; 020796DC 0040a0e3
	cmp      r1, #0                   ; 020796E0 000051e3
	beq      .loc_020796F4            ; 020796E4 0200000a
	mov      r0, #1                   ; 020796E8 0100a0e3
	bl       Memcpy_020048B4          ; 020796EC 702cfeeb
	orr      r4, r4, #1               ; 020796F0 014084e3
.loc_020796F4:
	ldr      r1, [r5, #4]             ; 020796F4 041095e5
	cmp      r1, #0                   ; 020796F8 000051e3
	beq      .loc_0207970C            ; 020796FC 0200000a
	mov      r0, #0x2000              ; 02079700 020aa0e3
	bl       Memcpy_020048B4          ; 02079704 6a2cfeeb
	orr      r4, r4, #0x2000          ; 02079708 024a84e3
.loc_0207970C:
	mov      r0, r4                   ; 0207970C 0400a0e1
	bl       Irq_02004A80             ; 02079710 da2cfeeb
	; HW: IME/IE/IF interrupt regs
	ldr      r2, [pc, #0xc]           ; 02079714 0c209fe5
	mov      r0, #1                   ; 02079718 0100a0e3
	; HW: IME/IE/IF interrupt regs
	ldrh     r1, [r2]                 ; 0207971C b010d2e1
	; HW: IME/IE/IF interrupt regs
	strh     r0, [r2]                 ; 02079720 b000c2e1
	pop      {r3, r4, r5, pc}         ; 02079724 3880bde8
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 02079728


ScreenSub_0207972C::
; Leaf function (calls nothing)
; arm at 0x0207972C, 0x28 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 0207972C 000050e3
	bne      .loc_0207974C            ; 02079730 0500001a
	cmp      r1, #0                   ; 02079734 000051e3
	mvneq    r0, #0xf                 ; 02079738 0f00e003
	bxeq     lr                       ; 0207973C 1eff2f01
	cmp      r1, #1                   ; 02079740 010051e3
	moveq    r0, #0x10                ; 02079744 1000a003
	bxeq     lr                       ; 02079748 1eff2f01
.loc_0207974C:
	mov      r0, #0                   ; 0207974C 0000a0e3
	bx       lr                       ; 02079750 1eff2fe1


ScreenSub_02079754::
; Leaf function (calls nothing)
; arm at 0x02079754, 0x28 bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #1                   ; 02079754 010050e3
	bne      .loc_02079774            ; 02079758 0500001a
	cmp      r1, #0                   ; 0207975C 000051e3
	mvneq    r0, #0xf                 ; 02079760 0f00e003
	bxeq     lr                       ; 02079764 1eff2f01
	cmp      r1, #1                   ; 02079768 010051e3
	moveq    r0, #0x10                ; 0207976C 1000a003
	bxeq     lr                       ; 02079770 1eff2f01
.loc_02079774:
	mov      r0, #0                   ; 02079774 0000a0e3
	bx       lr                       ; 02079778 1eff2fe1


Thunk_0207977C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207977C, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207977C 04009fe5
	ldr      r0, [r0, #8]             ; 02079780 080090e5
	bx       lr                       ; 02079784 1eff2fe1
	.word    0x02173604          ; 02079788


Thunk_0207978C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207978C, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207978C 04009fe5
	ldr      r0, [r0, #0xc]           ; 02079790 0c0090e5
	bx       lr                       ; 02079794 1eff2fe1
	.word    0x02173604          ; 02079798


Gx3d_0207979C::
; Accesses hardware: 3D render regs (DISP3DCNT/capture/master bright)
; arm at 0x0207979C, 0x28 bytes, class: gx3d
; calls: Sub_02001A3C
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 0207979C 10402de9
	mov      r4, r0                   ; 020797A0 0040a0e1
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	ldr      r0, [pc, #0x10]          ; 020797A4 10009fe5
	mov      r1, r4                   ; 020797A8 0410a0e1
	bl       Sub_02001A3C             ; 020797AC a220feeb
	ldr      r0, [pc, #8]             ; 020797B0 08009fe5
	str      r4, [r0, #8]             ; 020797B4 084080e5
	pop      {r4, pc}                 ; 020797B8 1080bde8
	; HW: 3D render regs (DISP3DCNT/capture/master bright)
	.word    0x0400006C          ; 020797BC
	.word    0x02173604          ; 020797C0


Sub_020797C4::
; General logic (not yet identified)
; arm at 0x020797C4, 0x28 bytes
; calls: Sub_02001A3C
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 020797C4 10402de9
	mov      r4, r0                   ; 020797C8 0040a0e1
	ldr      r0, [pc, #0x10]          ; 020797CC 10009fe5
	mov      r1, r4                   ; 020797D0 0410a0e1
	bl       Sub_02001A3C             ; 020797D4 9820feeb
	ldr      r0, [pc, #8]             ; 020797D8 08009fe5
	str      r4, [r0, #0xc]           ; 020797DC 0c4080e5
	pop      {r4, pc}                 ; 020797E0 1080bde8
	.word    0x0400106C          ; 020797E4
	.word    0x02173604          ; 020797E8


ScreenEffectStart::
; screen_effect_start(screens, a, b, frames): applies an effect to the
; selected screens, immediately when frames==0 or through a task otherwise
; (inferred: fade).
; arm at 0x020797EC, 0x134 bytes
; calls: Gx3d_02079980, ScreenSub_02079754, Gx3d_0207979C, TaskCreate, ScreenSub_02079A2C, Sub_020797C4
; called from 42 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020797EC f8412de9
	sub      sp, sp, #4               ; 020797F0 04d04de2
	movs     r7, r0                   ; 020797F4 0070b0e1
	mov      r6, r1                   ; 020797F8 0160a0e1
	mov      r5, r2                   ; 020797FC 0250a0e1
	mov      r4, r3                   ; 02079800 0340a0e1
	beq      .loc_02079810            ; 02079804 0100000a
	cmp      r7, #3                   ; 02079808 030057e3
	bne      .loc_02079880            ; 0207980C 1b00001a
.loc_02079810:
	ldr      r0, [pc, #0xf8]          ; 02079810 f8009fe5
	ldr      r0, [r0]                 ; 02079814 000090e5
	cmp      r0, #0                   ; 02079818 000050e3
	beq      .loc_02079828            ; 0207981C 0100000a
	mov      r0, #0                   ; 02079820 0000a0e3
	bl       Gx3d_02079980            ; 02079824 550000eb
.loc_02079828:
	cmp      r4, #0                   ; 02079828 000054e3
	bne      .loc_02079844            ; 0207982C 0400001a
	mov      r0, r6                   ; 02079830 0600a0e1
	mov      r1, r5                   ; 02079834 0510a0e1
	bl       ScreenSub_02079754       ; 02079838 c5ffffeb
	bl       Gx3d_0207979C            ; 0207983C d6ffffeb
	b        .loc_02079880            ; 02079840 0e0000ea
.loc_02079844:
	; func pointer
	ldr      r0, [pc, #0xc8]          ; 02079844 c8009fe5
	ldr      r1, [pc, #0xc8]          ; 02079848 c8109fe5
	movlt    r4, #0x10                ; 0207984C 1040a0b3
	bl       TaskCreate               ; 02079850 f5fdffeb
	; func pointer
	ldr      r1, [pc, #0xc0]          ; 02079854 c0109fe5
	mov      r8, r0                   ; 02079858 0080a0e1
	str      r1, [r8, #0x10]          ; 0207985C 101088e5
	mov      r2, r6                   ; 02079860 0620a0e1
	mov      r3, r5                   ; 02079864 0530a0e1
	str      r4, [sp]                 ; 02079868 00408de5
	mov      r1, #0                   ; 0207986C 0010a0e3
	bl       ScreenSub_02079A2C       ; 02079870 6d0000eb
	ldr      r1, [r8, #0x14]          ; 02079874 141098e5
	ldr      r0, [pc, #0x90]          ; 02079878 90009fe5
	str      r1, [r0]                 ; 0207987C 001080e5
.loc_02079880:
	cmp      r7, #1                   ; 02079880 010057e3
	beq      .loc_02079894            ; 02079884 0200000a
	cmp      r7, #3                   ; 02079888 030057e3
	addne    sp, sp, #4               ; 0207988C 04d08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02079890 f881bd18
.loc_02079894:
	ldr      r0, [pc, #0x74]          ; 02079894 74009fe5
	ldr      r0, [r0, #4]             ; 02079898 040090e5
	cmp      r0, #0                   ; 0207989C 000050e3
	beq      .loc_020798AC            ; 020798A0 0100000a
	mov      r0, #1                   ; 020798A4 0100a0e3
	bl       Gx3d_02079980            ; 020798A8 340000eb
.loc_020798AC:
	cmp      r4, #0                   ; 020798AC 000054e3
	bne      .loc_020798CC            ; 020798B0 0500001a
	mov      r0, r6                   ; 020798B4 0600a0e1
	mov      r1, r5                   ; 020798B8 0510a0e1
	bl       ScreenSub_02079754       ; 020798BC a4ffffeb
	bl       Sub_020797C4             ; 020798C0 bfffffeb
	add      sp, sp, #4               ; 020798C4 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020798C8 f881bde8
.loc_020798CC:
	; func pointer
	ldr      r0, [pc, #0x40]          ; 020798CC 40009fe5
	ldr      r1, [pc, #0x40]          ; 020798D0 40109fe5
	movlt    r4, #0x10                ; 020798D4 1040a0b3
	bl       TaskCreate               ; 020798D8 d3fdffeb
	; func pointer
	ldr      r1, [pc, #0x38]          ; 020798DC 38109fe5
	mov      r7, r0                   ; 020798E0 0070a0e1
	str      r1, [r7, #0x10]          ; 020798E4 101087e5
	mov      r2, r6                   ; 020798E8 0620a0e1
	mov      r3, r5                   ; 020798EC 0530a0e1
	str      r4, [sp]                 ; 020798F0 00408de5
	mov      r1, #1                   ; 020798F4 0110a0e3
	bl       ScreenSub_02079A2C       ; 020798F8 4b0000eb
	ldr      r1, [r7, #0x14]          ; 020798FC 141097e5
	ldr      r0, [pc, #8]             ; 02079900 08009fe5
	str      r1, [r0, #4]             ; 02079904 041080e5
	add      sp, sp, #4               ; 02079908 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0207990C f881bde8
	.word    0x02173604          ; 02079910
	; func pointer -> Sub_02079AC0
	.word    0x02079AC0          ; 02079914
	.word    0x0000F006          ; 02079918
	; func pointer -> Sub_02079B20
	.word    0x02079B20          ; 0207991C


ScreenEffectIsIdle::
; screen_effect_is_idle(screens): screens 0=main,1=sub,3=both (inferred).
; True when no effect task is active on those screens.
; arm at 0x02079920, 0x60 bytes
; called from 40 known site(s)
	.arm
	mov      r2, #1                   ; 02079920 0120a0e3
	mov      r3, r2                   ; 02079924 0230a0e1
	cmp      r0, #0                   ; 02079928 000050e3
	beq      .loc_02079938            ; 0207992C 0100000a
	cmp      r0, #3                   ; 02079930 030050e3
	bne      .loc_02079948            ; 02079934 0300001a
.loc_02079938:
	ldr      r1, [pc, #0x3c]          ; 02079938 3c109fe5
	ldr      r1, [r1]                 ; 0207993C 001091e5
	cmp      r1, #0                   ; 02079940 000051e3
	movne    r2, #0                   ; 02079944 0020a013
.loc_02079948:
	cmp      r0, #1                   ; 02079948 010050e3
	beq      .loc_02079958            ; 0207994C 0100000a
	cmp      r0, #3                   ; 02079950 030050e3
	bne      .loc_02079968            ; 02079954 0300001a
.loc_02079958:
	ldr      r0, [pc, #0x1c]          ; 02079958 1c009fe5
	ldr      r0, [r0, #4]             ; 0207995C 040090e5
	cmp      r0, #0                   ; 02079960 000050e3
	movne    r3, #0                   ; 02079964 0030a013
.loc_02079968:
	cmp      r2, #0                   ; 02079968 000052e3
	cmpne    r3, #0                   ; 0207996C 00005313
	movne    r0, #1                   ; 02079970 0100a013
	moveq    r0, #0                   ; 02079974 0000a003
	bx       lr                       ; 02079978 1eff2fe1
	.word    0x02173604          ; 0207997C


Gx3d_02079980::
; General logic (not yet identified)
; arm at 0x02079980, 0x7C bytes, class: gx3d
; calls: TaskFindById, TaskDelete, Gx3d_0207979C, Sub_020797C4
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02079980 38402de9
	movs     r5, r0                   ; 02079984 0050b0e1
	beq      .loc_02079994            ; 02079988 0100000a
	cmp      r5, #3                   ; 0207998C 030055e3
	bne      .loc_020799BC            ; 02079990 0900001a
.loc_02079994:
	ldr      r4, [pc, #0x5c]          ; 02079994 5c409fe5
	ldr      r0, [r4]                 ; 02079998 000094e5
	cmp      r0, #0                   ; 0207999C 000050e3
	beq      .loc_020799B4            ; 020799A0 0300000a
	bl       TaskFindById             ; 020799A4 ecfdffeb
	bl       TaskDelete               ; 020799A8 dafdffeb
	mov      r0, #0                   ; 020799AC 0000a0e3
	str      r0, [r4]                 ; 020799B0 000084e5
.loc_020799B4:
	mov      r0, #0                   ; 020799B4 0000a0e3
	bl       Gx3d_0207979C            ; 020799B8 77ffffeb
.loc_020799BC:
	cmp      r5, #1                   ; 020799BC 010055e3
	beq      .loc_020799CC            ; 020799C0 0100000a
	cmp      r5, #3                   ; 020799C4 030055e3
	popne    {r3, r4, r5, pc}         ; 020799C8 3880bd18
.loc_020799CC:
	ldr      r4, [pc, #0x24]          ; 020799CC 24409fe5
	ldr      r0, [r4, #4]             ; 020799D0 040094e5
	cmp      r0, #0                   ; 020799D4 000050e3
	beq      .loc_020799EC            ; 020799D8 0300000a
	bl       TaskFindById             ; 020799DC defdffeb
	bl       TaskDelete               ; 020799E0 ccfdffeb
	mov      r0, #0                   ; 020799E4 0000a0e3
	str      r0, [r4, #4]             ; 020799E8 040084e5
.loc_020799EC:
	mov      r0, #0                   ; 020799EC 0000a0e3
	bl       Sub_020797C4             ; 020799F0 73ffffeb
	pop      {r3, r4, r5, pc}         ; 020799F4 3880bde8
	.word    0x02173604          ; 020799F8


Gx3d_020799FC::
; General logic (not yet identified)
; arm at 0x020799FC, 0x30 bytes, class: gx3d
; calls: Thunk_0207977C, Gx3d_0207979C, Thunk_0207978C, Sub_020797C4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020799FC 10402de9
	movs     r4, r0                   ; 02079A00 0040b0e1
	cmpne    r4, #3                   ; 02079A04 03005413
	bne      .loc_02079A14            ; 02079A08 0100001a
	bl       Thunk_0207977C           ; 02079A0C 5affffeb
	bl       Gx3d_0207979C            ; 02079A10 61ffffeb
.loc_02079A14:
	cmp      r4, #1                   ; 02079A14 010054e3
	cmpne    r4, #3                   ; 02079A18 03005413
	popne    {r4, pc}                 ; 02079A1C 1080bd18
	bl       Thunk_0207978C           ; 02079A20 59ffffeb
	bl       Sub_020797C4             ; 02079A24 66ffffeb
	pop      {r4, pc}                 ; 02079A28 1080bde8


ScreenSub_02079A2C::
; General logic (not yet identified)
; arm at 0x02079A2C, 0x6C bytes, class: math
; calls: ScreenSub_0207972C, ScreenSub_02079754, Math_020011E8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02079A2C 70402de9
	ldr      ip, [sp, #0x10]          ; 02079A30 10c09de5
	mov      r4, r0                   ; 02079A34 0040a0e1
	cmp      ip, #0                   ; 02079A38 00005ce3
	mov      r6, r2                   ; 02079A3C 0260a0e1
	mov      r5, r3                   ; 02079A40 0350a0e1
	str      r1, [r4, #0x1c]          ; 02079A44 1c1084e5
	str      ip, [r4, #0x20]          ; 02079A48 20c084e5
	movle    r0, #1                   ; 02079A4C 0100a0d3
	strle    r0, [r4, #0x20]          ; 02079A50 200084d5
	mov      r0, r6                   ; 02079A54 0600a0e1
	mov      r1, r5                   ; 02079A58 0510a0e1
	bl       ScreenSub_0207972C       ; 02079A5C 32ffffeb
	lsl      r2, r0, #0xc             ; 02079A60 0026a0e1
	mov      r0, r6                   ; 02079A64 0600a0e1
	mov      r1, r5                   ; 02079A68 0510a0e1
	str      r2, [r4, #0x24]          ; 02079A6C 242084e5
	bl       ScreenSub_02079754       ; 02079A70 37ffffeb
	ldr      r1, [r4, #0x20]          ; 02079A74 201094e5
	lsl      r3, r0, #0xc             ; 02079A78 0036a0e1
	ldr      r2, [r4, #0x24]          ; 02079A7C 242094e5
	lsl      r1, r1, #0xc             ; 02079A80 0116a0e1
	rsb      r0, r2, r0, lsl #12      ; 02079A84 000662e0
	str      r3, [r4, #0x28]          ; 02079A88 283084e5
	bl       Math_020011E8            ; 02079A8C d51dfeeb
	str      r0, [r4, #0x2c]          ; 02079A90 2c0084e5
	pop      {r4, r5, r6, pc}         ; 02079A94 7080bde8


Gx3d_02079A98::
; General logic (not yet identified)
; arm at 0x02079A98, 0x28 bytes, class: gx3d
; calls: Gx3d_0207979C, Sub_020797C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02079A98 08402de9
	ldr      r1, [r0, #0x1c]          ; 02079A9C 1c1090e5
	ldr      r0, [r0, #0x28]          ; 02079AA0 280090e5
	cmp      r1, #0                   ; 02079AA4 000051e3
	asr      r0, r0, #0xc             ; 02079AA8 4006a0e1
	bne      .loc_02079AB8            ; 02079AAC 0100001a
	bl       Gx3d_0207979C            ; 02079AB0 39ffffeb
	pop      {r3, pc}                 ; 02079AB4 0880bde8
.loc_02079AB8:
	bl       Sub_020797C4             ; 02079AB8 41ffffeb
	pop      {r3, pc}                 ; 02079ABC 0880bde8


Sub_02079AC0::
; General logic (not yet identified)
; arm at 0x02079AC0, 0x60 bytes
; calls: TaskGetCurrent, Gx3d_02079A98, TaskDelete, Gx3d_0207979C, Sub_020797C4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02079AC0 10402de9
	bl       TaskGetCurrent           ; 02079AC4 9dfdffeb
	mov      r4, r0                   ; 02079AC8 0040a0e1
	ldr      r1, [r4, #0x20]          ; 02079ACC 201094e5
	subs     r1, r1, #1               ; 02079AD0 011051e2
	str      r1, [r4, #0x20]          ; 02079AD4 201084e5
	bne      .loc_02079AEC            ; 02079AD8 0300001a
	bl       Gx3d_02079A98            ; 02079ADC edffffeb
	mov      r0, r4                   ; 02079AE0 0400a0e1
	bl       TaskDelete               ; 02079AE4 8bfdffeb
	pop      {r4, pc}                 ; 02079AE8 1080bde8
.loc_02079AEC:
	ldr      r1, [r4, #0x24]          ; 02079AEC 241094e5
	ldr      r0, [r4, #0x2c]          ; 02079AF0 2c0094e5
	add      r0, r1, r0               ; 02079AF4 000081e0
	str      r0, [r4, #0x24]          ; 02079AF8 240084e5
	ldr      r0, [r4, #0x1c]          ; 02079AFC 1c0094e5
	cmp      r0, #0                   ; 02079B00 000050e3
	ldr      r0, [r4, #0x24]          ; 02079B04 240094e5
	asr      r0, r0, #0xc             ; 02079B08 4006a0e1
	bne      .loc_02079B18            ; 02079B0C 0100001a
	bl       Gx3d_0207979C            ; 02079B10 21ffffeb
	pop      {r4, pc}                 ; 02079B14 1080bde8
.loc_02079B18:
	bl       Sub_020797C4             ; 02079B18 29ffffeb
	pop      {r4, pc}                 ; 02079B1C 1080bde8


Sub_02079B20::
; General logic (not yet identified)
; arm at 0x02079B20, 0x20 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02079B20 08402de9
	bl       TaskGetCurrent           ; 02079B24 85fdffeb
	ldr      r1, [r0, #0x1c]          ; 02079B28 1c1090e5
	ldr      r0, [pc, #8]             ; 02079B2C 08009fe5
	mov      r2, #0                   ; 02079B30 0020a0e3
	str      r2, [r0, r1, lsl #2]     ; 02079B34 012180e7
	pop      {r3, pc}                 ; 02079B38 0880bde8
	.word    0x02173604          ; 02079B3C


RectClip::
; General logic (not yet identified)
; arm at 0x02079B40, 0x4 bytes
; called from 3 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02079B40 0f002de9


Sub_02079B44::
; Leaf function (calls nothing)
; arm at 0x02079B44, 0xA4 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02079B44 38402de9
	ldrsh    r4, [r0]                 ; 02079B48 f040d0e1
	ldrsh    r5, [sp, #0x14]          ; 02079B4C f451dde1
	ldrsh    r3, [sp, #0x16]          ; 02079B50 f631dde1
	ldrsh    r2, [sp, #0x18]          ; 02079B54 f821dde1
	cmp      r4, r5                   ; 02079B58 050054e1
	ldrsh    r1, [sp, #0x1a]          ; 02079B5C fa11dde1
	bge      .loc_02079B7C            ; 02079B60 050000aa
	ldrsh    lr, [r0, #4]             ; 02079B64 f4e0d0e1
	rsb      r4, r4, #0               ; 02079B68 004064e2
	lsl      ip, r4, #0x10            ; 02079B6C 04c8a0e1
	sub      r4, lr, ip, asr #16      ; 02079B70 4c484ee0
	strh     r4, [r0, #4]             ; 02079B74 b440c0e1
	strh     r5, [r0]                 ; 02079B78 b050c0e1
.loc_02079B7C:
	ldrsh    r4, [r0, #2]             ; 02079B7C f240d0e1
	cmp      r4, r3                   ; 02079B80 030054e1
	bge      .loc_02079BA0            ; 02079B84 050000aa
	ldrsh    lr, [r0, #6]             ; 02079B88 f6e0d0e1
	rsb      r4, r4, #0               ; 02079B8C 004064e2
	lsl      ip, r4, #0x10            ; 02079B90 04c8a0e1
	sub      r4, lr, ip, asr #16      ; 02079B94 4c484ee0
	strh     r4, [r0, #6]             ; 02079B98 b640c0e1
	strh     r3, [r0, #2]             ; 02079B9C b230c0e1
.loc_02079BA0:
	ldrsh    r4, [sp, #0x14]          ; 02079BA0 f441dde1
	ldrsh    lr, [r0]                 ; 02079BA4 f0e0d0e1
	ldrsh    ip, [r0, #4]             ; 02079BA8 f4c0d0e1
	add      r4, r4, r2               ; 02079BAC 024084e0
	add      r3, r3, r1               ; 02079BB0 013083e0
	add      r2, lr, ip               ; 02079BB4 0c208ee0
	cmp      r2, r4                   ; 02079BB8 040052e1
	subgt    r2, r4, lr               ; 02079BBC 0e2044c0
	strhgt   r2, [r0, #4]             ; 02079BC0 b420c0c1
	ldrsh    ip, [r0, #2]             ; 02079BC4 f2c0d0e1
	ldrsh    r2, [r0, #6]             ; 02079BC8 f620d0e1
	add      r1, ip, r2               ; 02079BCC 02108ce0
	cmp      r1, r3                   ; 02079BD0 030051e1
	subgt    r1, r3, ip               ; 02079BD4 0c1043c0
	strhgt   r1, [r0, #6]             ; 02079BD8 b610c0c1
	pop      {r3, r4, r5, lr}         ; 02079BDC 3840bde8
	add      sp, sp, #0x10            ; 02079BE0 10d08de2
	bx       lr                       ; 02079BE4 1eff2fe1


Sub_02079BE8::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02079BE8, 0x284 bytes
; called from 9 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02079BE8 70402de9
	cmp      r2, #0                   ; 02079BEC 000052e3
	moveq    r0, r1                   ; 02079BF0 0100a001
	popeq    {r4, r5, r6, pc}         ; 02079BF4 7080bd08
	cmp      r0, r1                   ; 02079BF8 010050e1
	moveq    r0, r1                   ; 02079BFC 0100a001
	popeq    {r4, r5, r6, pc}         ; 02079C00 7080bd08
	mov      r3, #1                   ; 02079C04 0130a0e3
	cmp      r1, r0                   ; 02079C08 000051e1
	movle    r3, #0                   ; 02079C0C 0030a0d3
	cmp      r2, #0                   ; 02079C10 000052e3
	ble      .loc_02079C28            ; 02079C14 030000da
	cmp      r3, #0                   ; 02079C18 000053e3
	addne    r0, r0, r2               ; 02079C1C 02008010
	subeq    r0, r0, r2               ; 02079C20 02004000
	b        .loc_02079E44            ; 02079C24 860000ea
.loc_02079C28:
	mov      lr, #0x1000              ; 02079C28 01eaa0e3
	rsb      lr, lr, #0               ; 02079C2C 00e06ee2
	cmp      r2, lr                   ; 02079C30 0e0052e1
	bne      .loc_02079CA8            ; 02079C34 1b00001a
	sub      r6, r0, r1               ; 02079C38 016040e0
	cmp      r6, #0                   ; 02079C3C 000056e3
	rsble    r6, r6, #0               ; 02079C40 006066d2
	asr      r2, r6, #0x1f            ; 02079C44 c62fa0e1
	lsl      r4, r2, #0xb             ; 02079C48 8245a0e1
	mov      r2, #0x800               ; 02079C4C 022ba0e3
	adds     r5, r2, r6, lsl #11      ; 02079C50 865592e0
	orr      r4, r4, r6, lsr #21      ; 02079C54 a64a84e1
	adc      r4, r4, #0               ; 02079C58 0040a4e2
	lsr      r5, r5, #0xc             ; 02079C5C 2556a0e1
	orr      r5, r5, r4, lsl #20      ; 02079C60 045a85e1
	cmp      r5, #0x800               ; 02079C64 020b55e3
	movle    r5, r2                   ; 02079C68 0250a0d1
	sub      r2, r1, r0               ; 02079C6C 002041e0
	cmp      r2, #0                   ; 02079C70 000052e3
	ble      .loc_02079C88            ; 02079C74 030000da
	add      r5, r5, r0               ; 02079C78 005085e0
	cmp      r5, r1                   ; 02079C7C 010055e1
	movge    r5, r1                   ; 02079C80 0150a0a1
	b        .loc_02079CA0            ; 02079C84 050000ea
.loc_02079C88:
	bge      .loc_02079C9C            ; 02079C88 030000aa
	sub      r5, r0, r5               ; 02079C8C 055040e0
	cmp      r5, r1                   ; 02079C90 010055e1
	movle    r5, r1                   ; 02079C94 0150a0d1
	b        .loc_02079CA0            ; 02079C98 000000ea
.loc_02079C9C:
	mov      r5, r1                   ; 02079C9C 0150a0e1
.loc_02079CA0:
	mov      r0, r5                   ; 02079CA0 0500a0e1
	b        .loc_02079E44            ; 02079CA4 660000ea
.loc_02079CA8:
	sub      ip, lr, #0x1000          ; 02079CA8 01ca4ee2
	cmp      r2, ip                   ; 02079CAC 0c0052e1
	bne      .loc_02079D28            ; 02079CB0 1c00001a
	sub      ip, r0, r1               ; 02079CB4 01c040e0
	cmp      ip, #0                   ; 02079CB8 00005ce3
	rsble    ip, ip, #0               ; 02079CBC 00c06cd2
	ldr      r2, [pc, #0x19c]         ; 02079CC0 9c219fe5
	asr      r4, ip, #0x1f            ; 02079CC4 cc4fa0e1
	umull    r6, r5, ip, r2           ; 02079CC8 9c6285e0
	mla      r5, r4, r2, r5           ; 02079CCC 945225e0
	adds     r6, r6, #0x800           ; 02079CD0 026b96e2
	adc      r2, r5, #0               ; 02079CD4 0020a5e2
	lsr      r4, r6, #0xc             ; 02079CD8 2646a0e1
	orr      r4, r4, r2, lsl #20      ; 02079CDC 024a84e1
	mov      r2, #0x800               ; 02079CE0 022ba0e3
	cmp      r4, #0x800               ; 02079CE4 020b54e3
	movle    r4, r2                   ; 02079CE8 0240a0d1
	sub      r2, r1, r0               ; 02079CEC 002041e0
	cmp      r2, #0                   ; 02079CF0 000052e3
	ble      .loc_02079D08            ; 02079CF4 030000da
	add      r4, r4, r0               ; 02079CF8 004084e0
	cmp      r4, r1                   ; 02079CFC 010054e1
	movge    r4, r1                   ; 02079D00 0140a0a1
	b        .loc_02079D20            ; 02079D04 050000ea
.loc_02079D08:
	bge      .loc_02079D1C            ; 02079D08 030000aa
	sub      r4, r0, r4               ; 02079D0C 044040e0
	cmp      r4, r1                   ; 02079D10 010054e1
	movle    r4, r1                   ; 02079D14 0140a0d1
	b        .loc_02079D20            ; 02079D18 000000ea
.loc_02079D1C:
	mov      r4, r1                   ; 02079D1C 0140a0e1
.loc_02079D20:
	mov      r0, r4                   ; 02079D20 0400a0e1
	b        .loc_02079E44            ; 02079D24 460000ea
.loc_02079D28:
	sub      ip, lr, #0x2000          ; 02079D28 02ca4ee2
	cmp      r2, ip                   ; 02079D2C 0c0052e1
	bne      .loc_02079DC0            ; 02079D30 2200001a
	sub      r5, r0, r1               ; 02079D34 015040e0
	cmp      r5, #0                   ; 02079D38 000055e3
	rsble    r5, r5, #0               ; 02079D3C 005065d2
	asr      r2, r5, #0x1f            ; 02079D40 c52fa0e1
	lsl      r2, r2, #0xd             ; 02079D44 8226a0e1
	mov      ip, #0x800               ; 02079D48 02cba0e3
	adds     r4, ip, r5, lsl #13      ; 02079D4C 85469ce0
	orr      r2, r2, r5, lsr #19      ; 02079D50 a52982e1
	adc      r2, r2, #0               ; 02079D54 0020a2e2
	lsr      lr, r4, #0xc             ; 02079D58 24e6a0e1
	orr      lr, lr, r2, lsl #20      ; 02079D5C 02ea8ee1
	ldr      r2, [pc, #0xfc]          ; 02079D60 fc209fe5
	asr      r4, lr, #0x1f            ; 02079D64 ce4fa0e1
	umull    r6, r5, lr, r2           ; 02079D68 9e6285e0
	mla      r5, r4, r2, r5           ; 02079D6C 945225e0
	adds     r6, r6, #0x800           ; 02079D70 026b96e2
	adc      r2, r5, #0               ; 02079D74 0020a5e2
	lsr      r4, r6, #0xc             ; 02079D78 2646a0e1
	orr      r4, r4, r2, lsl #20      ; 02079D7C 024a84e1
	cmp      r4, #0x800               ; 02079D80 020b54e3
	sub      r2, r1, r0               ; 02079D84 002041e0
	movle    r4, ip                   ; 02079D88 0c40a0d1
	cmp      r2, #0                   ; 02079D8C 000052e3
	ble      .loc_02079DA4            ; 02079D90 030000da
	add      r4, r4, r0               ; 02079D94 004084e0
	cmp      r4, r1                   ; 02079D98 010054e1
	movge    r4, r1                   ; 02079D9C 0140a0a1
	b        .loc_02079DBC            ; 02079DA0 050000ea
.loc_02079DA4:
	bge      .loc_02079DB8            ; 02079DA4 030000aa
	sub      r4, r0, r4               ; 02079DA8 044040e0
	cmp      r4, r1                   ; 02079DAC 010054e1
	movle    r4, r1                   ; 02079DB0 0140a0d1
	b        .loc_02079DBC            ; 02079DB4 000000ea
.loc_02079DB8:
	mov      r4, r1                   ; 02079DB8 0140a0e1
.loc_02079DBC:
	b        .loc_02079D20            ; 02079DBC d7ffffea
.loc_02079DC0:
	sub      ip, lr, #0x3000          ; 02079DC0 03ca4ee2
	cmp      r2, ip                   ; 02079DC4 0c0052e1
	bne      .loc_02079E3C            ; 02079DC8 1b00001a
	sub      r5, r0, r1               ; 02079DCC 015040e0
	cmp      r5, #0                   ; 02079DD0 000055e3
	rsble    r5, r5, #0               ; 02079DD4 005065d2
	ldr      r2, [pc, #0x88]          ; 02079DD8 88209fe5
	asr      ip, r5, #0x1f            ; 02079DDC c5cfa0e1
	umull    r4, lr, r5, r2           ; 02079DE0 95428ee0
	adds     r4, r4, #0x800           ; 02079DE4 024b94e2
	mla      lr, ip, r2, lr           ; 02079DE8 9ce22ee0
	adc      r2, lr, #0               ; 02079DEC 0020aee2
	lsr      r4, r4, #0xc             ; 02079DF0 2446a0e1
	orr      r4, r4, r2, lsl #20      ; 02079DF4 024a84e1
	mov      r2, #0x800               ; 02079DF8 022ba0e3
	cmp      r4, #0x800               ; 02079DFC 020b54e3
	movle    r4, r2                   ; 02079E00 0240a0d1
	sub      r2, r1, r0               ; 02079E04 002041e0
	cmp      r2, #0                   ; 02079E08 000052e3
	ble      .loc_02079E20            ; 02079E0C 030000da
	add      r4, r4, r0               ; 02079E10 004084e0
	cmp      r4, r1                   ; 02079E14 010054e1
	movge    r4, r1                   ; 02079E18 0140a0a1
	b        .loc_02079E38            ; 02079E1C 050000ea
.loc_02079E20:
	bge      .loc_02079E34            ; 02079E20 030000aa
	sub      r4, r0, r4               ; 02079E24 044040e0
	cmp      r4, r1                   ; 02079E28 010054e1
	movle    r4, r1                   ; 02079E2C 0140a0d1
	b        .loc_02079E38            ; 02079E30 000000ea
.loc_02079E34:
	mov      r4, r1                   ; 02079E34 0140a0e1
.loc_02079E38:
	b        .loc_02079D20            ; 02079E38 b8ffffea
.loc_02079E3C:
	mov      r0, r1                   ; 02079E3C 0100a0e1
	pop      {r4, r5, r6, pc}         ; 02079E40 7080bde8
.loc_02079E44:
	cmp      r3, #0                   ; 02079E44 000053e3
	beq      .loc_02079E58            ; 02079E48 0200000a
	cmp      r0, r1                   ; 02079E4C 010050e1
	movge    r0, r1                   ; 02079E50 0100a0a1
	pop      {r4, r5, r6, pc}         ; 02079E54 7080bde8
.loc_02079E58:
	cmp      r0, r1                   ; 02079E58 010050e1
	movle    r0, r1                   ; 02079E5C 0100a0d1
	pop      {r4, r5, r6, pc}         ; 02079E60 7080bde8
	.word    0x00000555          ; 02079E64
	.word    0x00000333          ; 02079E68


Memcpy_02079E6C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02079E6C, 0x78 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02079E6C 38402de9
	cmp      r1, #0                   ; 02079E70 000051e3
	popeq    {r3, r4, r5, pc}         ; 02079E74 3880bd08
	ldrsh    r3, [r0]                 ; 02079E78 f030d0e1
	ldrsh    ip, [r0, #8]             ; 02079E7C f8c0d0e1
	mov      r5, #1                   ; 02079E80 0150a0e3
	mov      lr, r3                   ; 02079E84 03e0a0e1
	mov      r4, ip                   ; 02079E88 0c40a0e1
.loc_02079E8C:
	lsl      r2, r5, #1               ; 02079E8C 8520a0e1
	ldrsh    r2, [r0, r2]             ; 02079E90 f22090e1
	cmp      r2, r3                   ; 02079E94 030052e1
	movlt    r3, r2                   ; 02079E98 0230a0b1
	cmp      r2, lr                   ; 02079E9C 0e0052e1
	movgt    lr, r2                   ; 02079EA0 02e0a0c1
	add      r2, r0, r5, lsl #1       ; 02079EA4 852080e0
	ldrsh    r2, [r2, #8]             ; 02079EA8 f820d2e1
	add      r5, r5, #1               ; 02079EAC 015085e2
	cmp      r2, ip                   ; 02079EB0 0c0052e1
	movlt    ip, r2                   ; 02079EB4 02c0a0b1
	cmp      r2, r4                   ; 02079EB8 040052e1
	movgt    r4, r2                   ; 02079EBC 0240a0c1
	cmp      r5, #4                   ; 02079EC0 040055e3
	blt      .loc_02079E8C            ; 02079EC4 f0ffffba
	sub      r2, lr, r3               ; 02079EC8 03204ee0
	sub      r0, r4, ip               ; 02079ECC 0c0044e0
	strh     r3, [r1]                 ; 02079ED0 b030c1e1
	strh     ip, [r1, #2]             ; 02079ED4 b2c0c1e1
	strh     r2, [r1, #4]             ; 02079ED8 b420c1e1
	strh     r0, [r1, #6]             ; 02079EDC b600c1e1
	pop      {r3, r4, r5, pc}         ; 02079EE0 3880bde8


PointInQuad::
; Contains a loop
; arm at 0x02079EE4, 0x128 bytes
; calls: Memcpy_02079E6C, Sub_0200136C
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02079EE4 f04f2de9
	sub      sp, sp, #0x2c            ; 02079EE8 2cd04de2
	movs     r4, r1                   ; 02079EEC 0140b0e1
	mov      sl, r0                   ; 02079EF0 00a0a0e1
	mov      sb, r2                   ; 02079EF4 0290a0e1
	mov      r8, r3                   ; 02079EF8 0380a0e1
	bne      .loc_02079F0C            ; 02079EFC 0200001a
	add      r4, sp, #0               ; 02079F00 00408de2
	mov      r1, r4                   ; 02079F04 0410a0e1
	bl       Memcpy_02079E6C          ; 02079F08 d7ffffeb
.loc_02079F0C:
	ldrsh    r1, [r4]                 ; 02079F0C f010d4e1
	cmp      sb, r1                   ; 02079F10 010059e1
	blt      .loc_02079F44            ; 02079F14 0a0000ba
	ldrsh    r0, [r4, #4]             ; 02079F18 f400d4e1
	add      r0, r1, r0               ; 02079F1C 000081e0
	cmp      sb, r0                   ; 02079F20 000059e1
	bgt      .loc_02079F44            ; 02079F24 060000ca
	ldrsh    r1, [r4, #2]             ; 02079F28 f210d4e1
	cmp      r8, r1                   ; 02079F2C 010058e1
	blt      .loc_02079F44            ; 02079F30 030000ba
	ldrsh    r0, [r4, #6]             ; 02079F34 f600d4e1
	add      r0, r1, r0               ; 02079F38 000081e0
	cmp      r8, r0                   ; 02079F3C 000058e1
	ble      .loc_02079F50            ; 02079F40 020000da
.loc_02079F44:
	add      sp, sp, #0x2c            ; 02079F44 2cd08de2
	mov      r0, #0                   ; 02079F48 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02079F4C f08fbde8
.loc_02079F50:
	mov      r7, #0                   ; 02079F50 0070a0e3
	mov      r6, r7                   ; 02079F54 0760a0e1
	mov      r5, r7                   ; 02079F58 0750a0e1
	add      r4, sp, #0x20            ; 02079F5C 20408de2
	add      fp, sp, #0x14            ; 02079F60 14b08de2
.loc_02079F64:
	add      r0, r6, #1               ; 02079F64 010086e2
	lsr      r1, r0, #0x1f            ; 02079F68 a01fa0e1
	rsb      r0, r1, r0, lsl #30      ; 02079F6C 000f61e0
	add      r0, r1, r0, ror #30      ; 02079F70 600f81e0
	lsl      r1, r6, #1               ; 02079F74 8610a0e1
	add      r2, sl, r0, lsl #1       ; 02079F78 80208ae0
	lsl      ip, r0, #1               ; 02079F7C 80c0a0e1
	add      r0, sl, r6, lsl #1       ; 02079F80 86008ae0
	ldrsh    r3, [sl, r1]             ; 02079F84 f1309ae1
	ldrsh    r1, [sl, ip]             ; 02079F88 fc109ae1
	ldrsh    r0, [r0, #8]             ; 02079F8C f800d0e1
	ldrsh    r2, [r2, #8]             ; 02079F90 f820d2e1
	sub      r1, r1, r3               ; 02079F94 031041e0
	sub      r3, sb, r3               ; 02079F98 033049e0
	sub      r2, r2, r0               ; 02079F9C 002042e0
	lsl      r1, r1, #0xc             ; 02079FA0 0116a0e1
	lsl      r2, r2, #0xc             ; 02079FA4 0226a0e1
	lsl      ip, r3, #0xc             ; 02079FA8 03c6a0e1
	sub      r0, r8, r0               ; 02079FAC 000048e0
	lsl      r3, r0, #0xc             ; 02079FB0 0036a0e1
	str      r1, [sp, #0x20]          ; 02079FB4 20108de5
	str      r2, [sp, #0x24]          ; 02079FB8 24208de5
	mov      r0, r4                   ; 02079FBC 0400a0e1
	mov      r1, fp                   ; 02079FC0 0b10a0e1
	add      r2, sp, #8               ; 02079FC4 08208de2
	str      ip, [sp, #0x14]          ; 02079FC8 14c08de5
	str      r5, [sp, #0x28]          ; 02079FCC 28508de5
	str      r3, [sp, #0x18]          ; 02079FD0 18308de5
	str      r5, [sp, #0x1c]          ; 02079FD4 1c508de5
	bl       Sub_0200136C             ; 02079FD8 e31cfeeb
	ldr      r0, [sp, #0x10]          ; 02079FDC 10009de5
	cmp      r0, #0                   ; 02079FE0 000050e3
	blt      .loc_02079FF8            ; 02079FE4 030000ba
	add      r6, r6, #1               ; 02079FE8 016086e2
	cmp      r6, #4                   ; 02079FEC 040056e3
	add      r7, r7, #1               ; 02079FF0 017087e2
	blt      .loc_02079F64            ; 02079FF4 daffffba
.loc_02079FF8:
	mov      r0, #1                   ; 02079FF8 0100a0e3
	cmp      r7, #4                   ; 02079FFC 040057e3
	movne    r0, #0                   ; 0207A000 0000a013
	add      sp, sp, #0x2c            ; 0207A004 2cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207A008 f08fbde8


Math_0207A00C::
; General logic (not yet identified)
; arm at 0x0207A00C, 0x4C bytes, class: math
; calls: Math_020013EC
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0207A00C 18402de9
	sub      sp, sp, #0xc             ; 0207A010 0cd04de2
	sub      r2, r2, r0               ; 0207A014 002042e0
	sub      r1, r3, r1               ; 0207A018 011043e0
	mov      r4, #0                   ; 0207A01C 0040a0e3
	add      r0, sp, #0               ; 0207A020 00008de2
	str      r2, [sp]                 ; 0207A024 00208de5
	str      r1, [sp, #4]             ; 0207A028 04108de5
	str      r4, [sp, #8]             ; 0207A02C 08408de5
	bl       Math_020013EC            ; 0207A030 ed1cfeeb
	ldr      r1, [sp, #0x18]          ; 0207A034 18109de5
	cmp      r0, r1                   ; 0207A038 010050e1
	addlt    sp, sp, #0xc             ; 0207A03C 0cd08db2
	sublt    r0, r4, #1               ; 0207A040 010044b2
	poplt    {r3, r4, pc}             ; 0207A044 1880bdb8
	movgt    r4, #1                   ; 0207A048 0140a0c3
	mov      r0, r4                   ; 0207A04C 0400a0e1
	add      sp, sp, #0xc             ; 0207A050 0cd08de2
	pop      {r3, r4, pc}             ; 0207A054 1880bde8


Sub_0207A058::
; General logic (not yet identified)
; arm at 0x0207A058, 0xC0 bytes
; calls: Sub_02006558, Sub_02006398, Sub_02006384, Sub_02028688, Sub_0202889C, Strlen_02028738
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0207A058 f8432de9
	mov      r8, #0                   ; 0207A05C 0080a0e3
	mov      r7, #0x200               ; 0207A060 027ca0e3
	mov      r6, #0x10                ; 0207A064 1060a0e3
	mov      r0, r8                   ; 0207A068 0800a0e1
	mov      r1, r7                   ; 0207A06C 0710a0e1
	mov      r2, r6                   ; 0207A070 0620a0e1
	bl       Sub_02006558             ; 0207A074 3731feeb
	mov      r5, r0                   ; 0207A078 0050a0e1
	mov      r0, r8                   ; 0207A07C 0800a0e1
	mov      r1, r7                   ; 0207A080 0710a0e1
	mov      r2, r6                   ; 0207A084 0620a0e1
	bl       Sub_02006558             ; 0207A088 3231feeb
	mov      r4, r0                   ; 0207A08C 0040a0e1
	mov      r0, r8                   ; 0207A090 0800a0e1
	bl       Sub_02006398             ; 0207A094 bf30feeb
	mov      sb, r0                   ; 0207A098 0090a0e1
	mov      r0, r8                   ; 0207A09C 0800a0e1
	bl       Sub_02006384             ; 0207A0A0 b730feeb
	add      r1, sb, #0xf             ; 0207A0A4 0f1089e2
	bic      r1, r1, #0xf             ; 0207A0A8 0f10c1e3
	mov      r2, r6                   ; 0207A0AC 0620a0e1
	bic      r0, r0, #0xf             ; 0207A0B0 0f00c0e3
	sub      sb, r0, r1               ; 0207A0B4 019040e0
	mov      r0, r8                   ; 0207A0B8 0800a0e1
	mov      r1, sb                   ; 0207A0BC 0910a0e1
	bl       Sub_02006558             ; 0207A0C0 2431feeb
	mov      r6, r0                   ; 0207A0C4 0060a0e1
	mov      r0, r5                   ; 0207A0C8 0500a0e1
	mov      r1, r7                   ; 0207A0CC 0710a0e1
	mov      r2, r8                   ; 0207A0D0 0820a0e1
	bl       Sub_02028688             ; 0207A0D4 6bb9feeb
	mov      r1, r7                   ; 0207A0D8 0710a0e1
	ldr      r5, [pc, #0x30]          ; 0207A0DC 30509fe5
	mov      r2, #1                   ; 0207A0E0 0120a0e3
	str      r0, [r5, #0x10]          ; 0207A0E4 100085e5
	mov      r0, r4                   ; 0207A0E8 0400a0e1
	bl       Sub_0202889C             ; 0207A0EC eab9feeb
	mov      r1, sb                   ; 0207A0F0 0910a0e1
	mov      r2, r8                   ; 0207A0F4 0820a0e1
	str      r0, [r5, #4]             ; 0207A0F8 040085e5
	mov      r0, r6                   ; 0207A0FC 0600a0e1
	bl       Sub_02028688             ; 0207A100 60b9feeb
	str      r0, [r5]                 ; 0207A104 000085e5
	bl       Strlen_02028738          ; 0207A108 8ab9feeb
	str      r0, [r5, #8]             ; 0207A10C 080085e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207A110 f883bde8
	.word    0x02173614          ; 0207A114


AllocCountInc::
; Leaf function (calls nothing)
; arm at 0x0207A118, 0x18 bytes
; called from 116 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0207A118 0c009fe5
	ldr      r1, [r0, #0xc]           ; 0207A11C 0c1090e5
	add      r1, r1, #1               ; 0207A120 011081e2
	str      r1, [r0, #0xc]           ; 0207A124 0c1080e5
	bx       lr                       ; 0207A128 1eff2fe1
	.word    0x02173614          ; 0207A12C


AllocCountDec::
; Leaf function (calls nothing)
; arm at 0x0207A130, 0x18 bytes
; called from 130 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0207A130 0c009fe5
	ldr      r1, [r0, #0xc]           ; 0207A134 0c1090e5
	sub      r1, r1, #1               ; 0207A138 011041e2
	str      r1, [r0, #0xc]           ; 0207A13C 0c1080e5
	bx       lr                       ; 0207A140 1eff2fe1
	.word    0x02173614          ; 0207A144


Thunk_0207A148::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A148, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207A148 04009fe5
	ldr      r0, [r0, #0xc]           ; 0207A14C 0c0090e5
	bx       lr                       ; 0207A150 1eff2fe1
	.word    0x02173614          ; 0207A154


Sub_0207A158::
; General logic (not yet identified)
; arm at 0x0207A158, 0x10 bytes
; calls: Sub_0207A368, Sub_0207A384
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0207A158 08402de9
	bl       Sub_0207A368             ; 0207A15C 810000eb
	bl       Sub_0207A384             ; 0207A160 870000eb
	pop      {r3, pc}                 ; 0207A164 0880bde8


Input_0207A168::
; Accesses hardware: KEYINPUT/KEYCNT
; arm at 0x0207A168, 0x94 bytes, class: input
; calls: Sub_0207A1FC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0207A168 10402de9
	; HW: KEYINPUT/KEYCNT
	ldr      r0, [pc, #0x74]          ; 0207A16C 74009fe5
	ldr      r2, [pc, #0x74]          ; 0207A170 74209fe5
	; HW: KEYINPUT/KEYCNT
	ldrh     r3, [r0]                 ; 0207A174 b030d0e1
	ldrh     r1, [r2]                 ; 0207A178 b010d2e1
	ldr      r0, [pc, #0x6c]          ; 0207A17C 6c009fe5
	orr      r1, r3, r1               ; 0207A180 011083e1
	eor      r1, r1, r2, lsr #12      ; 0207A184 221621e0
	and      r1, r1, r2, lsr #12      ; 0207A188 221601e0
	lsl      r1, r1, #0x10            ; 0207A18C 0118a0e1
	lsr      r3, r1, #0x10            ; 0207A190 2138a0e1
	and      r2, r3, #0x40            ; 0207A194 402003e2
	and      r3, r3, #0x20            ; 0207A198 203003e2
	mvn      r2, r2, lsl #1           ; 0207A19C 8220e0e1
	mvn      r3, r3, asr #1           ; 0207A1A0 c330e0e1
	and      r1, r2, r1, lsr #16      ; 0207A1A4 211802e0
	and      r1, r3, r1               ; 0207A1A8 011003e0
	lsl      r1, r1, #0x10            ; 0207A1AC 0118a0e1
	lsr      r4, r1, #0x10            ; 0207A1B0 2148a0e1
	mov      r1, r4                   ; 0207A1B4 0410a0e1
	bl       Sub_0207A1FC             ; 0207A1B8 0f0000eb
	ldr      r0, [pc, #0x30]          ; 0207A1BC 30009fe5
	ldr      r1, [r0, #4]             ; 0207A1C0 041090e5
	cmp      r1, #0                   ; 0207A1C4 000051e3
	popne    {r4, pc}                 ; 0207A1C8 1080bd18
	ldrh     r1, [r0]                 ; 0207A1CC b010d0e1
	ldr      r0, [pc, #0x20]          ; 0207A1D0 20009fe5
	mvn      r1, r1                   ; 0207A1D4 0110e0e1
	lsl      r1, r1, #0x10            ; 0207A1D8 0118a0e1
	and      r1, r4, r1, lsr #16      ; 0207A1DC 211804e0
	bl       Sub_0207A1FC             ; 0207A1E0 050000eb
	pop      {r4, pc}                 ; 0207A1E4 1080bde8
	; HW: KEYINPUT/KEYCNT
	.word    0x04000130          ; 0207A1E8
	.word    0x02FFFFA8          ; 0207A1EC
	.word    0x02173658          ; 0207A1F0
	.word    0x02173628          ; 0207A1F4
	.word    0x02173630          ; 0207A1F8


Sub_0207A1FC::
; Leaf function (calls nothing)
; arm at 0x0207A1FC, 0x16C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0207A1FC 08402de9
	ldrh     lr, [r0]                 ; 0207A200 b0e0d0e1
	mov      r2, #0                   ; 0207A204 0020a0e3
	strh     r1, [r0]                 ; 0207A208 b010c0e1
	ldrh     r3, [r0]                 ; 0207A20C b030d0e1
	mvn      ip, lr                   ; 0207A210 0ec0e0e1
	strh     lr, [r0, #0xe]           ; 0207A214 bee0c0e1
	mvn      r1, r3                   ; 0207A218 0310e0e1
	and      ip, ip, r3               ; 0207A21C 03c00ce0
	and      r1, r1, lr               ; 0207A220 0e1001e0
	cmp      r3, lr                   ; 0207A224 0e0053e1
	strh     ip, [r0, #2]             ; 0207A228 b2c0c0e1
	strh     r1, [r0, #4]             ; 0207A22C b410c0e1
	strne    r2, [r0, #0x10]          ; 0207A230 10208015
	bne      .loc_0207A248            ; 0207A234 0300001a
	ldr      r1, [r0, #0x10]          ; 0207A238 101090e5
	cmp      r1, #0x10                ; 0207A23C 100051e3
	addlt    r1, r1, #1               ; 0207A240 011081b2
	strlt    r1, [r0, #0x10]          ; 0207A244 101080b5
.loc_0207A248:
	ldr      r1, [r0, #0x10]          ; 0207A248 101090e5
	ldrh     r3, [r0]                 ; 0207A24C b030d0e1
	cmp      r1, #0x10                ; 0207A250 100051e3
	ldrhge   ip, [r0]                 ; 0207A254 b0c0d0a1
	ldrh     r1, [r0, #0xe]           ; 0207A258 be10d0e1
	ldrhlt   ip, [r0, #2]             ; 0207A25C b2c0d0b1
	cmp      r3, r1                   ; 0207A260 010053e1
	strne    r2, [r0, #0x14]          ; 0207A264 14208015
	strh     ip, [r0, #6]             ; 0207A268 b6c0c0e1
	bne      .loc_0207A28C            ; 0207A26C 0600001a
	ldr      r1, [r0, #0x10]          ; 0207A270 101090e5
	cmp      r1, #0x10                ; 0207A274 100051e3
	blt      .loc_0207A28C            ; 0207A278 030000ba
	ldr      r1, [r0, #0x14]          ; 0207A27C 141090e5
	cmp      r1, #0x3c                ; 0207A280 3c0051e3
	addlt    r1, r1, #1               ; 0207A284 011081b2
	strlt    r1, [r0, #0x14]          ; 0207A288 141080b5
.loc_0207A28C:
	ldr      r1, [r0, #0x14]          ; 0207A28C 141090e5
	ldrh     r3, [r0]                 ; 0207A290 b030d0e1
	cmp      r1, #0x3c                ; 0207A294 3c0051e3
	ldrhge   ip, [r0]                 ; 0207A298 b0c0d0a1
	ldrh     r1, [r0, #0xe]           ; 0207A29C be10d0e1
	movlt    ip, #0                   ; 0207A2A0 00c0a0b3
	cmp      r3, r1                   ; 0207A2A4 010053e1
	strh     ip, [r0, #8]             ; 0207A2A8 b8c0c0e1
	strne    r2, [r0, #0x18]          ; 0207A2AC 18208015
	bne      .loc_0207A2C8            ; 0207A2B0 0400001a
	ldr      r1, [r0, #0x10]          ; 0207A2B4 101090e5
	cmp      r1, #0x10                ; 0207A2B8 100051e3
	ldrge    r1, [r0, #0x18]          ; 0207A2BC 181090a5
	addge    r1, r1, #1               ; 0207A2C0 011081a2
	strge    r1, [r0, #0x18]          ; 0207A2C4 181080a5
.loc_0207A2C8:
	ldr      r1, [r0, #0x18]          ; 0207A2C8 181090e5
	cmp      r1, #4                   ; 0207A2CC 040051e3
	ldrhge   r3, [r0]                 ; 0207A2D0 b030d0a1
	ldr      r1, [r0, #0x18]          ; 0207A2D4 181090e5
	ldrhlt   r3, [r0, #2]             ; 0207A2D8 b230d0b1
	cmp      r1, #4                   ; 0207A2DC 040051e3
	ldr      r1, [r0, #0x20]          ; 0207A2E0 201090e5
	strge    r2, [r0, #0x18]          ; 0207A2E4 182080a5
	strh     r3, [r0, #0xa]           ; 0207A2E8 ba30c0e1
	cmp      r1, #0                   ; 0207A2EC 000051e3
	beq      .loc_0207A310            ; 0207A2F0 0600000a
	cmp      r1, #1                   ; 0207A2F4 010051e3
	beq      .loc_0207A32C            ; 0207A2F8 0b00000a
	cmp      r1, #2                   ; 0207A2FC 020051e3
	strheq   r2, [r0, #0xc]           ; 0207A300 bc20c001
	streq    r2, [r0, #0x1c]          ; 0207A304 1c208005
	streq    r2, [r0, #0x20]          ; 0207A308 20208005
	pop      {r3, pc}                 ; 0207A30C 0880bde8
.loc_0207A310:
	ldrh     r3, [r0, #2]             ; 0207A310 b230d0e1
	cmp      r3, #0                   ; 0207A314 000053e3
	movne    r1, #1                   ; 0207A318 0110a013
	strne    r2, [r0, #0x1c]          ; 0207A31C 1c208015
	strne    r1, [r0, #0x20]          ; 0207A320 20108015
	strhne   r3, [r0, #0x24]          ; 0207A324 b432c011
	pop      {r3, pc}                 ; 0207A328 0880bde8
.loc_0207A32C:
	ldr      r1, [r0, #0x1c]          ; 0207A32C 1c1090e5
	add      r1, r1, #1               ; 0207A330 011081e2
	str      r1, [r0, #0x1c]          ; 0207A334 1c1080e5
	cmp      r1, #0x14                ; 0207A338 140051e3
	strgt    r2, [r0, #0x1c]          ; 0207A33C 1c2080c5
	strgt    r2, [r0, #0x20]          ; 0207A340 202080c5
	popgt    {r3, pc}                 ; 0207A344 0880bdc8
	ldrh     r3, [r0, #0x24]          ; 0207A348 b432d0e1
	ldrh     r1, [r0, #2]             ; 0207A34C b210d0e1
	cmp      r3, r1                   ; 0207A350 010053e1
	moveq    r1, #2                   ; 0207A354 0210a003
	strheq   r3, [r0, #0xc]           ; 0207A358 bc30c001
	streq    r2, [r0, #0x1c]          ; 0207A35C 1c208005
	streq    r1, [r0, #0x20]          ; 0207A360 20108005
	pop      {r3, pc}                 ; 0207A364 0880bde8


Sub_0207A368::
; Leaf function (calls nothing)
; arm at 0x0207A368, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0207A368 0c009fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0207A36C 0cc09fe5
	mov      r1, #0                   ; 0207A370 0010a0e3
	mov      r2, #0x28                ; 0207A374 2820a0e3
	bx       ip                       ; 0207A378 1cff2fe1
	.word    0x02173658          ; 0207A37C
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 0207A380


Sub_0207A384::
; Leaf function (calls nothing)
; arm at 0x0207A384, 0x1C bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0207A384 0c009fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0207A388 0cc09fe5
	mov      r1, #0                   ; 0207A38C 0010a0e3
	mov      r2, #0x28                ; 0207A390 2820a0e3
	bx       ip                       ; 0207A394 1cff2fe1
	.word    0x02173630          ; 0207A398
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 0207A39C


Thunk_0207A3A0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A3A0, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 0207A3A0 04109fe5
	str      r0, [r1, #4]             ; 0207A3A4 040081e5
	bx       lr                       ; 0207A3A8 1eff2fe1
	.word    0x02173628          ; 0207A3AC


PadGetHeld::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A3B0, 0x10 bytes
; called from 14 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207A3B0 04009fe5
	ldrh     r0, [r0, #8]             ; 0207A3B4 b800d0e1
	bx       lr                       ; 0207A3B8 1eff2fe1
	.word    0x02173628          ; 0207A3BC


PadGetPressed::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A3C0, 0x10 bytes
; called from 76 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207A3C0 04009fe5
	ldrh     r0, [r0, #0xa]           ; 0207A3C4 ba00d0e1
	bx       lr                       ; 0207A3C8 1eff2fe1
	.word    0x02173628          ; 0207A3CC


Thunk_0207A3D0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A3D0, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207A3D0 04009fe5
	ldrh     r0, [r0, #0xc]           ; 0207A3D4 bc00d0e1
	bx       lr                       ; 0207A3D8 1eff2fe1
	.word    0x02173628          ; 0207A3DC


Thunk_0207A3E0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A3E0, 0x10 bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207A3E0 04009fe5
	ldrh     r0, [r0, #0xe]           ; 0207A3E4 be00d0e1
	bx       lr                       ; 0207A3E8 1eff2fe1
	.word    0x02173628          ; 0207A3EC


PadGetRepeat::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A3F0, 0x10 bytes
; called from 24 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207A3F0 04009fe5
	ldrh     r0, [r0, #0x12]          ; 0207A3F4 b201d0e1
	bx       lr                       ; 0207A3F8 1eff2fe1
	.word    0x02173628          ; 0207A3FC


ScriptSub_0207A400::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A400, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207A400 04009fe5
	ldrh     r0, [r0, #0x14]          ; 0207A404 b401d0e1
	bx       lr                       ; 0207A408 1eff2fe1
	.word    0x02173628          ; 0207A40C


Sub_0207A410::
; Uses multiply instructions
; Contains a loop
; arm at 0x0207A410, 0xE8 bytes
; calls: Sub_020297B8, Sub_02007F74
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0207A410 f8432de9
	mov      r4, r2                   ; 0207A414 0240a0e1
	ldr      lr, [r4]                 ; 0207A418 00e094e5
	mov      r5, r1                   ; 0207A41C 0150a0e1
	cmp      lr, #0x20                ; 0207A420 20005ee3
	ldrge    r0, [pc, #0xc8]          ; 0207A424 c8009fa5
	popge    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207A428 f883bda8
	cmp      lr, #0                   ; 0207A42C 00005ee3
	mov      r6, #0                   ; 0207A430 0060a0e3
	ble      .loc_0207A498            ; 0207A434 170000da
	ldr      ip, [r5]                 ; 0207A438 00c095e5
	add      r1, r4, #8               ; 0207A43C 081084e2
	mov      r7, #0x14                ; 0207A440 1470a0e3
.loc_0207A444:
	mul      r3, r6, r7               ; 0207A444 960703e0
	ldr      r8, [r1, r3]             ; 0207A448 038091e7
	add      r2, r1, r3               ; 0207A44C 032081e0
	cmp      r8, ip                   ; 0207A450 0c0058e1
	ldreq    sb, [r2, #4]             ; 0207A454 04909205
	ldreq    r8, [r5, #4]             ; 0207A458 04809505
	cmpeq    sb, r8                   ; 0207A45C 08005901
	ldreq    sb, [r2, #8]             ; 0207A460 08909205
	ldreq    r8, [r5, #8]             ; 0207A464 08809505
	cmpeq    sb, r8                   ; 0207A468 08005901
	ldreq    r8, [r2, #0xc]           ; 0207A46C 0c809205
	ldreq    r2, [r5, #0xc]           ; 0207A470 0c209505
	cmpeq    r8, r2                   ; 0207A474 02005801
	addeq    r0, r4, r3               ; 0207A478 03008400
	ldreq    r0, [r0, #4]             ; 0207A47C 04009005
	lsleq    r0, r0, #0x10            ; 0207A480 0008a001
	lsreq    r0, r0, #0x10            ; 0207A484 2008a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207A488 f883bd08
	add      r6, r6, #1               ; 0207A48C 016086e2
	cmp      r6, lr                   ; 0207A490 0e0056e1
	blt      .loc_0207A444            ; 0207A494 eaffffba
.loc_0207A498:
	cmp      r6, #0x20                ; 0207A498 200056e3
	ldreq    r0, [pc, #0x50]          ; 0207A49C 50009f05
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207A4A0 f883bd08
	mov      r1, r5                   ; 0207A4A4 0510a0e1
	bl       Sub_020297B8             ; 0207A4A8 c2bcfeeb
	mov      r6, r0                   ; 0207A4AC 0060a0e1
	ldr      r0, [pc, #0x3c]          ; 0207A4B0 3c009fe5
	cmp      r6, r0                   ; 0207A4B4 000056e1
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207A4B8 f883bd08
	ldr      r2, [r4]                 ; 0207A4BC 002094e5
	mov      r0, #0x14                ; 0207A4C0 1400a0e3
	mla      r1, r2, r0, r4           ; 0207A4C4 924021e0
	str      r6, [r1, #4]             ; 0207A4C8 046081e5
	ldr      r2, [r4]                 ; 0207A4CC 002094e5
	add      r1, r4, #8               ; 0207A4D0 081084e2
	mla      r1, r2, r0, r1           ; 0207A4D4 921021e0
	mov      r0, r5                   ; 0207A4D8 0500a0e1
	bl       Sub_02007F74             ; 0207A4DC a436feeb
	ldr      r1, [r4]                 ; 0207A4E0 001094e5
	mov      r0, r6                   ; 0207A4E4 0600a0e1
	add      r1, r1, #1               ; 0207A4E8 011081e2
	str      r1, [r4]                 ; 0207A4EC 001084e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207A4F0 f883bde8
	.word    0x0000FFFE          ; 0207A4F4


Sub_0207A4F8::
; General logic (not yet identified)
; arm at 0x0207A4F8, 0x3C bytes
; calls: Sub_02029604, Sub_020296D4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0207A4F8 08402de9
	ldr      r3, [pc, #0x28]          ; 0207A4FC 28309fe5
	mov      r2, r1                   ; 0207A500 0120a0e1
	mov      r1, r0                   ; 0207A504 0010a0e1
	cmp      r2, r3                   ; 0207A508 030052e1
	bne      .loc_0207A520            ; 0207A50C 0300001a
	ldr      r0, [pc, #0x18]          ; 0207A510 18009fe5
	mov      r2, #1                   ; 0207A514 0120a0e3
	bl       Sub_02029604             ; 0207A518 39bcfeeb
	pop      {r3, pc}                 ; 0207A51C 0880bde8
.loc_0207A520:
	ldr      r0, [pc, #8]             ; 0207A520 08009fe5
	bl       Sub_020296D4             ; 0207A524 6abcfeeb
	pop      {r3, pc}                 ; 0207A528 0880bde8
	.word    0x0000FFFE          ; 0207A52C
	.word    0x02173680          ; 0207A530


Sub_0207A534::
; Leaf function (calls nothing)
; arm at 0x0207A534, 0x20 bytes
; called from 0 known site(s)
	.arm
	mov      r1, r0                   ; 0207A534 0010a0e1
	ldr      r0, [pc, #8]             ; 0207A538 08009fe5
	ldr      r2, [pc, #8]             ; 0207A53C 08209fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 0207A540 08c09fe5
	bx       ip                       ; 0207A544 1cff2fe1
	.word    0x02173680          ; 0207A548
	.word    0x02173BDC          ; 0207A54C
	; func pointer -> Sub_0207A410
	.word    0x0207A410          ; 0207A550


Sub_0207A554::
; General logic (not yet identified)
; arm at 0x0207A554, 0x3C bytes
; calls: Sub_02029604, Sub_020296D4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0207A554 08402de9
	ldr      r3, [pc, #0x28]          ; 0207A558 28309fe5
	mov      r2, r1                   ; 0207A55C 0120a0e1
	mov      r1, r0                   ; 0207A560 0010a0e1
	cmp      r2, r3                   ; 0207A564 030052e1
	bne      .loc_0207A57C            ; 0207A568 0300001a
	ldr      r0, [pc, #0x18]          ; 0207A56C 18009fe5
	mov      r2, #1                   ; 0207A570 0120a0e3
	bl       Sub_02029604             ; 0207A574 22bcfeeb
	pop      {r3, pc}                 ; 0207A578 0880bde8
.loc_0207A57C:
	ldr      r0, [pc, #8]             ; 0207A57C 08009fe5
	bl       Sub_020296D4             ; 0207A580 53bcfeeb
	pop      {r3, pc}                 ; 0207A584 0880bde8
	.word    0x0000FFFE          ; 0207A588
	.word    0x0217369C          ; 0207A58C


Sub_0207A590::
; Leaf function (calls nothing)
; arm at 0x0207A590, 0x20 bytes
; called from 0 known site(s)
	.arm
	mov      r1, r0                   ; 0207A590 0010a0e1
	ldr      r0, [pc, #8]             ; 0207A594 08009fe5
	ldr      r2, [pc, #8]             ; 0207A598 08209fe5
	; func pointer
	ldr      ip, [pc, #8]             ; 0207A59C 08c09fe5
	bx       ip                       ; 0207A5A0 1cff2fe1
	.word    0x0217369C          ; 0207A5A4
	.word    0x02173958          ; 0207A5A8
	; func pointer -> Sub_0207A410
	.word    0x0207A410          ; 0207A5AC


Sub_0207A5B0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0207A5B0, 0x294 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0207A5B0 f0472de9
	sub      sp, sp, #0x38            ; 0207A5B4 38d04de2
	ldr      r4, [sp, #0x60]          ; 0207A5B8 60409de5
	str      r4, [sp, #0x60]          ; 0207A5BC 60408de5
	ldr      r4, [sp, #0x58]          ; 0207A5C0 58409de5
	str      r4, [sp, #0x18]          ; 0207A5C4 18408de5
	ldr      r4, [sp, #0x60]          ; 0207A5C8 60409de5
	ldr      r5, [r4]                 ; 0207A5CC 005094e5
	ldr      r8, [r4, #8]             ; 0207A5D0 088094e5
	ldr      r4, [sp, #0x5c]          ; 0207A5D4 5c409de5
	str      r4, [sp, #0x10]          ; 0207A5D8 10408de5
	ldr      r4, [sp, #0x18]          ; 0207A5DC 18409de5
	smull    r7, r6, r4, r8           ; 0207A5E0 9478c6e0
	adds     sb, r7, #0x800           ; 0207A5E4 029b97e2
	adc      r7, r6, #0               ; 0207A5E8 0070a6e2
	lsr      r6, sb, #0xc             ; 0207A5EC 2966a0e1
	smull    r4, ip, r2, r5           ; 0207A5F0 9245cce0
	ldr      sb, [sp, #0x10]          ; 0207A5F4 10909de5
	adds     r4, r4, #0x800           ; 0207A5F8 024b94e2
	smull    sl, r8, sb, r8           ; 0207A5FC 99a8c8e0
	orr      r6, r6, r7, lsl #20      ; 0207A600 076a86e1
	adc      r7, ip, #0               ; 0207A604 0070ace2
	lsr      sb, r4, #0xc             ; 0207A608 2496a0e1
	orr      sb, sb, r7, lsl #20      ; 0207A60C 079a89e1
	adds     r7, sl, #0x800           ; 0207A610 027b9ae2
	adc      r4, r8, #0               ; 0207A614 0040a8e2
	lsr      r7, r7, #0xc             ; 0207A618 2776a0e1
	orr      r7, r7, r4, lsl #20      ; 0207A61C 047a87e1
	ldr      r4, [sp, #0x18]          ; 0207A620 18409de5
	ldr      sl, [sp, #0x10]          ; 0207A624 10a09de5
	asr      r4, r4, #0x1f            ; 0207A628 c44fa0e1
	str      r4, [sp, #0x1c]          ; 0207A62C 1c408de5
	asr      r4, r2, #0x1f            ; 0207A630 c24fa0e1
	str      r4, [sp, #4]             ; 0207A634 04408de5
	add      r4, sb, r6               ; 0207A638 064089e0
	add      sb, sb, r7               ; 0207A63C 079089e0
	asr      sl, sl, #0x1f            ; 0207A640 caafa0e1
	ldr      r8, [sp, #0x64]          ; 0207A644 64809de5
	asr      ip, r5, #0x1f            ; 0207A648 c5cfa0e1
	cmp      sb, r4                   ; 0207A64C 040059e1
	mov      lr, r4                   ; 0207A650 04e0a0e1
	str      sl, [sp, #0x14]          ; 0207A654 14a08de5
	movlt    r4, sb                   ; 0207A658 0940a0b1
	blt      .loc_0207A668            ; 0207A65C 010000ba
	cmp      sb, r4                   ; 0207A660 040059e1
	movgt    lr, sb                   ; 0207A664 09e0a0c1
.loc_0207A668:
	asr      sb, r3, #0x1f            ; 0207A668 c39fa0e1
	str      sb, [sp, #0xc]           ; 0207A66C 0c908de5
	umull    sl, sb, r3, r5           ; 0207A670 93a589e0
	str      sl, [sp, #0x20]          ; 0207A674 20a08de5
	mla      sb, r3, ip, sb           ; 0207A678 939c29e0
	ldr      sl, [sp, #0xc]           ; 0207A67C 0ca09de5
	mla      sb, sl, r5, sb           ; 0207A680 9a9529e0
	ldr      r5, [sp, #0x20]          ; 0207A684 20509de5
	adds     sl, r5, #0x800           ; 0207A688 02ab95e2
	adc      r5, sb, #0               ; 0207A68C 0050a9e2
	lsr      sb, sl, #0xc             ; 0207A690 2a96a0e1
	orr      sb, sb, r5, lsl #20      ; 0207A694 059a89e1
	add      r5, sb, r6               ; 0207A698 065089e0
	cmp      r5, r4                   ; 0207A69C 040055e1
	movlt    r4, r5                   ; 0207A6A0 0540a0b1
	blt      .loc_0207A6B0            ; 0207A6A4 010000ba
	cmp      r5, lr                   ; 0207A6A8 0e0055e1
	movgt    lr, r5                   ; 0207A6AC 05e0a0c1
.loc_0207A6B0:
	add      r5, sb, r7               ; 0207A6B0 075089e0
	cmp      r5, r4                   ; 0207A6B4 040055e1
	movlt    r4, r5                   ; 0207A6B8 0540a0b1
	blt      .loc_0207A6C8            ; 0207A6BC 010000ba
	cmp      r5, lr                   ; 0207A6C0 0e0055e1
	movgt    lr, r5                   ; 0207A6C4 05e0a0c1
.loc_0207A6C8:
	ldr      r5, [sp, #0x60]          ; 0207A6C8 60509de5
	ldr      r7, [sp, #0x18]          ; 0207A6CC 18709de5
	ldr      ip, [r5, #0xc]           ; 0207A6D0 0cc095e5
	ldr      r5, [r5, #4]             ; 0207A6D4 045095e5
	mov      sb, r7                   ; 0207A6D8 0790a0e1
	str      r5, [sp, #0x30]          ; 0207A6DC 30508de5
	asr      r5, ip, #0x1f            ; 0207A6E0 cc5fa0e1
	str      r5, [sp, #0x24]          ; 0207A6E4 24508de5
	ldr      r5, [sp, #0x30]          ; 0207A6E8 30509de5
	asr      r5, r5, #0x1f            ; 0207A6EC c55fa0e1
	str      r5, [sp, #0x34]          ; 0207A6F0 34508de5
	umull    r6, r5, r7, ip           ; 0207A6F4 976c85e0
	ldr      r7, [sp, #0x24]          ; 0207A6F8 24709de5
	mla      r5, sb, r7, r5           ; 0207A6FC 995725e0
	ldr      r7, [sp, #0x1c]          ; 0207A700 1c709de5
	ldr      sb, [sp, #0x34]          ; 0207A704 34909de5
	mla      r5, r7, ip, r5           ; 0207A708 975c25e0
	adds     r7, r6, #0x800           ; 0207A70C 027b96e2
	adc      r6, r5, #0               ; 0207A710 0060a5e2
	lsr      r5, r7, #0xc             ; 0207A714 2756a0e1
	orr      r5, r5, r6, lsl #20      ; 0207A718 065a85e1
	ldr      r6, [sp, #0x30]          ; 0207A71C 30609de5
	umull    r7, r6, r2, r6           ; 0207A720 927686e0
	mla      r6, r2, sb, r6           ; 0207A724 926926e0
	ldr      sb, [sp, #4]             ; 0207A728 04909de5
	ldr      r2, [sp, #0x30]          ; 0207A72C 30209de5
	mla      r6, sb, r2, r6           ; 0207A730 996226e0
	adds     r2, r7, #0x800           ; 0207A734 022b97e2
	adc      r6, r6, #0               ; 0207A738 0060a6e2
	lsr      r2, r2, #0xc             ; 0207A73C 2226a0e1
	orr      r2, r2, r6, lsl #20      ; 0207A740 062a82e1
	add      sb, r2, r5               ; 0207A744 059082e0
	ldr      r6, [sp, #0x10]          ; 0207A748 10609de5
	str      r2, [sp, #0x28]          ; 0207A74C 28208de5
	umull    sl, r2, r6, ip           ; 0207A750 96ac82e0
	str      sl, [sp, #0x2c]          ; 0207A754 2ca08de5
	mov      sl, r6                   ; 0207A758 06a0a0e1
	ldr      r6, [sp, #0x24]          ; 0207A75C 24609de5
	mov      r7, sb                   ; 0207A760 0970a0e1
	mla      r2, sl, r6, r2           ; 0207A764 9a2622e0
	ldr      r6, [sp, #0x14]          ; 0207A768 14609de5
	mla      r2, r6, ip, r2           ; 0207A76C 962c22e0
	ldr      r6, [sp, #0x2c]          ; 0207A770 2c609de5
	adds     r6, r6, #0x800           ; 0207A774 026b96e2
	adc      r2, r2, #0               ; 0207A778 0020a2e2
	lsr      ip, r6, #0xc             ; 0207A77C 26c6a0e1
	orr      ip, ip, r2, lsl #20      ; 0207A780 02ca8ce1
	ldr      r2, [sp, #0x28]          ; 0207A784 28209de5
	add      r2, r2, ip               ; 0207A788 0c2082e0
	cmp      r2, sb                   ; 0207A78C 090052e1
	movlt    sb, r2                   ; 0207A790 0290a0b1
	blt      .loc_0207A79C            ; 0207A794 000000ba
	movgt    r7, r2                   ; 0207A798 0270a0c1
.loc_0207A79C:
	ldr      r2, [sp, #0x30]          ; 0207A79C 30209de5
	ldr      sl, [sp, #0x34]          ; 0207A7A0 34a09de5
	umull    r6, r2, r3, r2           ; 0207A7A4 936282e0
	mla      r2, r3, sl, r2           ; 0207A7A8 932a22e0
	ldr      sl, [sp, #0xc]           ; 0207A7AC 0ca09de5
	ldr      r3, [sp, #0x30]          ; 0207A7B0 30309de5
	mla      r2, sl, r3, r2           ; 0207A7B4 9a2322e0
	adds     r3, r6, #0x800           ; 0207A7B8 023b96e2
	adc      r2, r2, #0               ; 0207A7BC 0020a2e2
	lsr      r3, r3, #0xc             ; 0207A7C0 2336a0e1
	orr      r3, r3, r2, lsl #20      ; 0207A7C4 023a83e1
	add      r2, r3, r5               ; 0207A7C8 052083e0
	cmp      r2, sb                   ; 0207A7CC 090052e1
	movlt    sb, r2                   ; 0207A7D0 0290a0b1
	blt      .loc_0207A7E0            ; 0207A7D4 010000ba
	cmp      r2, r7                   ; 0207A7D8 070052e1
	movgt    r7, r2                   ; 0207A7DC 0270a0c1
.loc_0207A7E0:
	add      r2, r3, ip               ; 0207A7E0 0c2083e0
	cmp      r2, sb                   ; 0207A7E4 090052e1
	movlt    sb, r2                   ; 0207A7E8 0290a0b1
	blt      .loc_0207A7F8            ; 0207A7EC 010000ba
	cmp      r2, r7                   ; 0207A7F0 070052e1
	movgt    r7, r2                   ; 0207A7F4 0270a0c1
.loc_0207A7F8:
	add      r2, r7, r1               ; 0207A7F8 012087e0
	cmp      r2, #0                   ; 0207A7FC 000052e3
	add      r3, r4, r0               ; 0207A800 003084e0
	add      r2, lr, r0               ; 0207A804 00208ee0
	add      r1, sb, r1               ; 0207A808 011089e0
	ble      .loc_0207A838            ; 0207A80C 090000da
	ldr      r0, [r8, #0xc]           ; 0207A810 0c0098e5
	cmp      r1, r0                   ; 0207A814 000051e1
	bge      .loc_0207A838            ; 0207A818 060000aa
	cmp      r2, #0                   ; 0207A81C 000052e3
	ble      .loc_0207A838            ; 0207A820 040000da
	ldr      r0, [r8, #8]             ; 0207A824 080098e5
	cmp      r3, r0                   ; 0207A828 000053e1
	addlt    sp, sp, #0x38            ; 0207A82C 38d08db2
	movlt    r0, #1                   ; 0207A830 0100a0b3
	poplt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0207A834 f087bdb8
.loc_0207A838:
	mov      r0, #0                   ; 0207A838 0000a0e3
	add      sp, sp, #0x38            ; 0207A83C 38d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0207A840 f087bde8


Sub_0207A844::
; General logic (not yet identified)
; arm at 0x0207A844, 0x11C bytes
; calls: Sub_0207A5B0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207A844 f8402de9
	sub      sp, sp, #0x10            ; 0207A848 10d04de2
	mov      r4, r0                   ; 0207A84C 0040a0e1
	ldr      r3, [r4, #0x38]          ; 0207A850 383094e5
	ldr      r0, [pc, #0xf8]          ; 0207A854 f8009fe5
	lsl      r2, r3, #0x16            ; 0207A858 032ba0e1
	and      r3, r3, r0               ; 0207A85C 003003e0
	and      r0, r3, #0xc0000000      ; 0207A860 030103e2
	and      r5, r3, #0xc000          ; 0207A864 035903e2
	lsr      lr, r0, #0x1e            ; 0207A868 20efa0e1
	lsr      r0, r2, #0x1e            ; 0207A86C 220fa0e1
	asr      ip, r5, #0xe             ; 0207A870 45c7a0e1
	; ptr 0x0211BF74
	ldr      r2, [pc, #0xdc]          ; 0207A874 dc209fe5
	; ptr 0x0211BF8C
	ldr      r3, [pc, #0xdc]          ; 0207A878 dc309fe5
	lsl      r5, lr, #1               ; 0207A87C 8e50a0e1
	add      r2, r2, ip, lsl #3       ; 0207A880 8c2182e0
	add      r3, r3, ip, lsl #3       ; 0207A884 8c3183e0
	ldrh     ip, [r5, r2]             ; 0207A888 b2c095e1
	tst      r0, #2                   ; 0207A88C 020010e3
	ldr      r2, [r4, #0x38]          ; 0207A890 382094e5
	ldrh     r0, [r5, r3]             ; 0207A894 b30095e1
	lsl      r2, r2, #7               ; 0207A898 8223a0e1
	lsr      r5, r2, #0x17            ; 0207A89C a25ba0e1
	lslne    r0, r0, #1               ; 0207A8A0 8000a011
	lslne    ip, ip, #1               ; 0207A8A4 8cc0a011
	cmp      r5, #0xff                ; 0207A8A8 ff0055e3
	mov      r3, r5                   ; 0207A8AC 0530a0e1
	mvngt    r2, #0xff                ; 0207A8B0 ff20e0c3
	orrgt    r3, r5, r2               ; 0207A8B4 023085c1
	lsl      r2, r5, #0x10            ; 0207A8B8 0528a0e1
	asr      r5, r2, #0x10            ; 0207A8BC 4258a0e1
	cmp      r5, #0xff                ; 0207A8C0 ff0055e3
	lsl      r2, r3, #0xc             ; 0207A8C4 0326a0e1
	mvngt    r3, #0xff                ; 0207A8C8 ff30e0c3
	orrgt    r5, r5, r3               ; 0207A8CC 035085c1
	ldr      r3, [r4, #0x38]          ; 0207A8D0 383094e5
	add      r5, r0, r5               ; 0207A8D4 055080e0
	lsl      r0, r3, #0x18            ; 0207A8D8 030ca0e1
	lsr      r7, r0, #0x18            ; 0207A8DC 207ca0e1
	cmp      r7, #0x7f                ; 0207A8E0 7f0057e3
	mov      r6, r7                   ; 0207A8E4 0760a0e1
	mvngt    r0, #0xff                ; 0207A8E8 ff00e0c3
	orrgt    r6, r7, r0               ; 0207A8EC 006087c1
	lsl      r0, r7, #0x10            ; 0207A8F0 0708a0e1
	asr      r7, r0, #0x10            ; 0207A8F4 4078a0e1
	cmp      r7, #0x7f                ; 0207A8F8 7f0057e3
	mvngt    r0, #0xff                ; 0207A8FC ff00e0c3
	orrgt    r7, r7, r0               ; 0207A900 007087c1
	lsl      r3, r5, #0xc             ; 0207A904 0536a0e1
	lsl      r5, r6, #0xc             ; 0207A908 0656a0e1
	add      r0, ip, r7               ; 0207A90C 07008ce0
	ldr      lr, [sp, #0x28]          ; 0207A910 28e09de5
	str      r5, [sp]                 ; 0207A914 00508de5
	lsl      r0, r0, #0xc             ; 0207A918 0006a0e1
	stmib    sp, {r0, lr}             ; 0207A91C 01408de9
	str      r1, [sp, #0xc]           ; 0207A920 0c108de5
	ldr      r5, [lr, #0x10]          ; 0207A924 10509ee5
	ldm      r1, {r0, r1}             ; 0207A928 030091e8
	ldr      ip, [lr, #0x14]          ; 0207A92C 14c09ee5
	sub      r0, r5, r0               ; 0207A930 000045e0
	sub      r1, ip, r1               ; 0207A934 01104ce0
	bl       Sub_0207A5B0             ; 0207A938 1cffffeb
	cmp      r0, #0                   ; 0207A93C 000050e3
	movne    r0, #1                   ; 0207A940 0100a013
	moveq    r0, #0                   ; 0207A944 0000a003
	str      r0, [r4, #0x30]          ; 0207A948 300084e5
	add      sp, sp, #0x10            ; 0207A94C 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0207A950 f880bde8
	.word    0xC000C000          ; 0207A954
	.word    0x0211BF74          ; 0207A958
	.word    0x0211BF8C          ; 0207A95C


Thunk_0207A960::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A960, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207A960 00c09fe5
	bx       ip                       ; 0207A964 1cff2fe1
	; func pointer -> Sub_0207B4D4
	.word    0x0207B4D4          ; 0207A968


Thunk_0207A96C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A96C, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc]                 ; 0207A96C 00009fe5
	bx       lr                       ; 0207A970 1eff2fe1
	.word    0x02173790          ; 0207A974


Thunk_0207A978::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A978, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc]                 ; 0207A978 00009fe5
	bx       lr                       ; 0207A97C 1eff2fe1
	.word    0x021738C0          ; 0207A980


Thunk_0207A984::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207A984, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc]                 ; 0207A984 00009fe5
	bx       lr                       ; 0207A988 1eff2fe1
	.word    0x02173828          ; 0207A98C


Sub_0207A990::
; General logic (not yet identified)
; arm at 0x0207A990, 0x70 bytes
; calls: Sub_0207AAD0, Sub_0207AB14, Sub_0207ABF8, Sub_0207B434, Sub_0202B6D8, Gx3d_02079538, Gx3d_02028EE0, Gx3d_02079598 ...
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0207A990 10402de9
	bl       Sub_0207AAD0             ; 0207A994 4d0000eb
	bl       Sub_0207AB14             ; 0207A998 5d0000eb
	bl       Sub_0207ABF8             ; 0207A99C 950000eb
	mov      r4, #0x3e8               ; 0207A9A0 fa4fa0e3
	ldr      r0, [pc, #0x40]          ; 0207A9A4 40009fe5
	mov      r1, r4                   ; 0207A9A8 0410a0e1
	bl       Sub_0207B434             ; 0207A9AC a00200eb
	ldr      r0, [pc, #0x38]          ; 0207A9B0 38009fe5
	mov      r1, r4                   ; 0207A9B4 0410a0e1
	; func pointer
	ldr      r2, [pc, #0x34]          ; 0207A9B8 34209fe5
	bl       Sub_0202B6D8             ; 0207A9BC 45c3feeb
	bl       Gx3d_02079538            ; 0207A9C0 dcfaffeb
	bl       Gx3d_02028EE0            ; 0207A9C4 45b9feeb
	bl       Gx3d_02079598            ; 0207A9C8 f2faffeb
	mov      r0, #0x7f                ; 0207A9CC 7f00a0e3
	bl       Thunk_02028FA8           ; 0207A9D0 74b9feeb
	mov      r2, #0                   ; 0207A9D4 0020a0e3
	ldr      r1, [pc, #0x18]          ; 0207A9D8 18109fe5
	ldr      r0, [pc, #0x18]          ; 0207A9DC 18009fe5
	str      r2, [r1]                 ; 0207A9E0 002081e5
	str      r2, [r0]                 ; 0207A9E4 002080e5
	pop      {r4, pc}                 ; 0207A9E8 1080bde8
	.word    0x02173E60          ; 0207A9EC
	.word    0x02177CE0          ; 0207A9F0
	; func pointer -> Thunk_0207A960
	.word    0x0207A960          ; 0207A9F4
	.word    0x02173BDC          ; 0207A9F8
	.word    0x02173958          ; 0207A9FC


Thunk_0207AA00::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207AA00, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207AA00 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 0207AA04 04c09fe5
	bx       ip                       ; 0207AA08 1cff2fe1
	.word    0x02173828          ; 0207AA0C
	; func pointer -> Gx3d_0202AD84
	.word    0x0202AD84          ; 0207AA10


Thunk_0207AA14::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207AA14, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207AA14 00c09fe5
	bx       ip                       ; 0207AA18 1cff2fe1
	; func pointer -> Gx3d_0202AE2C
	.word    0x0202AE2C          ; 0207AA1C


Thunk_0207AA20::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207AA20, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207AA20 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 0207AA24 04c09fe5
	bx       ip                       ; 0207AA28 1cff2fe1
	.word    0x02173790          ; 0207AA2C
	; func pointer -> Gx3d_0202AD84
	.word    0x0202AD84          ; 0207AA30


Gx3d_0207AA34::
; General logic (not yet identified)
; arm at 0x0207AA34, 0x1C bytes, class: gx3d
; calls: Gx3d_0202AE2C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0207AA34 08402de9
	bl       Gx3d_0202AE2C            ; 0207AA38 fbc0feeb
	ldr      r0, [pc, #8]             ; 0207AA3C 08009fe5
	mov      r1, #0                   ; 0207AA40 0010a0e3
	str      r1, [r0]                 ; 0207AA44 001080e5
	pop      {r3, pc}                 ; 0207AA48 0880bde8
	.word    0x02173BDC          ; 0207AA4C


Thunk_0207AA50::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207AA50, 0x14 bytes, class: gx3d
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207AA50 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 0207AA54 04c09fe5
	bx       ip                       ; 0207AA58 1cff2fe1
	.word    0x021738C0          ; 0207AA5C
	; func pointer -> Gx3d_0202AD84
	.word    0x0202AD84          ; 0207AA60


Gx3d_0207AA64::
; General logic (not yet identified)
; arm at 0x0207AA64, 0x1C bytes, class: gx3d
; calls: Gx3d_0202AE2C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0207AA64 08402de9
	bl       Gx3d_0202AE2C            ; 0207AA68 efc0feeb
	ldr      r0, [pc, #8]             ; 0207AA6C 08009fe5
	mov      r1, #0                   ; 0207AA70 0010a0e3
	str      r1, [r0]                 ; 0207AA74 001080e5
	pop      {r3, pc}                 ; 0207AA78 0880bde8
	.word    0x02173958          ; 0207AA7C


Thunk_0207AA80::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207AA80, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207AA80 00c09fe5
	bx       ip                       ; 0207AA84 1cff2fe1
	; func pointer -> Sub_0202B73C
	.word    0x0202B73C          ; 0207AA88


CacheMpu_0207AA8C::
; General logic (not yet identified)
; arm at 0x0207AA8C, 0x38 bytes, class: cache_mpu
; calls: CacheMpu_0202987C, CacheMpu_02029A80
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0207AA8C 10402de9
	ldr      r4, [pc, #0x24]          ; 0207AA90 24409fe5
	mov      r0, r4                   ; 0207AA94 0400a0e1
	bl       CacheMpu_0202987C        ; 0207AA98 77bbfeeb
	mov      r0, r4                   ; 0207AA9C 0400a0e1
	bl       CacheMpu_02029A80        ; 0207AAA0 f6bbfeeb
	ldr      r4, [pc, #0x14]          ; 0207AAA4 14409fe5
	mov      r0, r4                   ; 0207AAA8 0400a0e1
	bl       CacheMpu_0202987C        ; 0207AAAC 72bbfeeb
	mov      r0, r4                   ; 0207AAB0 0400a0e1
	bl       CacheMpu_02029A80        ; 0207AAB4 f1bbfeeb
	pop      {r4, pc}                 ; 0207AAB8 1080bde8
	.word    0x02173680          ; 0207AABC
	.word    0x0217369C          ; 0207AAC0


Thunk_0207AAC4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207AAC4, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207AAC4 00c09fe5
	bx       ip                       ; 0207AAC8 1cff2fe1
	; func pointer -> CacheMpu_0207B458
	.word    0x0207B458          ; 0207AACC


Sub_0207AAD0::
; General logic (not yet identified)
; arm at 0x0207AAD0, 0x44 bytes
; calls: Sub_020293E8, Sub_020294A8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207AAD0 38402de9
	bl       Sub_020293E8             ; 0207AAD4 43bafeeb
	mov      r5, #0                   ; 0207AAD8 0050a0e3
	mov      r4, #0x80                ; 0207AADC 8040a0e3
	ldr      r0, [pc, #0x24]          ; 0207AAE0 24009fe5
	mov      r1, r5                   ; 0207AAE4 0510a0e1
	mov      r2, r4                   ; 0207AAE8 0420a0e1
	mov      r3, r5                   ; 0207AAEC 0530a0e1
	bl       Sub_020294A8             ; 0207AAF0 6cbafeeb
	ldr      r0, [pc, #0x14]          ; 0207AAF4 14009fe5
	mov      r1, r5                   ; 0207AAF8 0510a0e1
	mov      r2, r4                   ; 0207AAFC 0420a0e1
	mov      r3, #1                   ; 0207AB00 0130a0e3
	bl       Sub_020294A8             ; 0207AB04 67bafeeb
	pop      {r3, r4, r5, pc}         ; 0207AB08 3880bde8
	.word    0x02173680          ; 0207AB0C
	.word    0x0217369C          ; 0207AB10


Sub_0207AB14::
; General logic (not yet identified)
; arm at 0x0207AB14, 0xE4 bytes
; calls: Sub_0202AD28, Sub_0202AC5C, Sub_0202AD18
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0207AB14 f0472de9
	ldr      sb, [pc, #0xb4]          ; 0207AB18 b4909fe5
	mov      r0, sb                   ; 0207AB1C 0900a0e1
	bl       Sub_0202AD28             ; 0207AB20 80c0feeb
	mov      r8, #0                   ; 0207AB24 0080a0e3
	mov      r7, #0x100000            ; 0207AB28 0176a0e3
	mov      r6, #0xc0000             ; 0207AB2C 0367a0e3
	ldr      r4, [pc, #0xa0]          ; 0207AB30 a0409fe5
	; func pointer
	ldr      r1, [pc, #0xa0]          ; 0207AB34 a0109fe5
	str      r8, [sb]                 ; 0207AB38 008089e5
	str      r8, [sb, #4]             ; 0207AB3C 048089e5
	str      r7, [sb, #8]             ; 0207AB40 087089e5
	str      r6, [sb, #0xc]           ; 0207AB44 0c6089e5
	; func pointer
	ldr      r0, [pc, #0x90]          ; 0207AB48 90009fe5
	str      r1, [sb, #0x28]          ; 0207AB4C 281089e5
	; func pointer
	ldr      r5, [pc, #0x8c]          ; 0207AB50 8c509fe5
	str      r0, [sb, #0x2c]          ; 0207AB54 2c0089e5
	str      r5, [sb, #0x40]          ; 0207AB58 405089e5
	mov      r0, r4                   ; 0207AB5C 0400a0e1
	str      r8, [sb, #0x34]          ; 0207AB60 348089e5
	mov      r1, #1                   ; 0207AB64 0110a0e3
	str      r1, [sb, #0x14]          ; 0207AB68 141089e5
	bl       Sub_0202AD28             ; 0207AB6C 6dc0feeb
	ldr      sl, [pc, #0x70]          ; 0207AB70 70a09fe5
	; func pointer
	ldr      r1, [pc, #0x70]          ; 0207AB74 70109fe5
	str      r8, [r4]                 ; 0207AB78 008084e5
	str      r8, [r4, #4]             ; 0207AB7C 048084e5
	str      r7, [r4, #8]             ; 0207AB80 087084e5
	str      r6, [r4, #0xc]           ; 0207AB84 0c6084e5
	; func pointer
	ldr      r0, [pc, #0x60]          ; 0207AB88 60009fe5
	str      r1, [r4, #0x28]          ; 0207AB8C 281084e5
	str      r0, [r4, #0x2c]          ; 0207AB90 2c0084e5
	str      r5, [r4, #0x40]          ; 0207AB94 405084e5
	mov      r0, sl                   ; 0207AB98 0a00a0e1
	str      r8, [r4, #0x34]          ; 0207AB9C 348084e5
	mov      r1, #2                   ; 0207ABA0 0210a0e3
	str      r1, [r4, #0x14]          ; 0207ABA4 141084e5
	bl       Sub_0202AC5C             ; 0207ABA8 2bc0feeb
	mov      r0, sl                   ; 0207ABAC 0a00a0e1
	mov      r1, sb                   ; 0207ABB0 0910a0e1
	bl       Sub_0202AD18             ; 0207ABB4 57c0feeb
	ldr      r5, [pc, #0x34]          ; 0207ABB8 34509fe5
	mov      r0, r5                   ; 0207ABBC 0500a0e1
	bl       Sub_0202AC5C             ; 0207ABC0 25c0feeb
	mov      r0, r5                   ; 0207ABC4 0500a0e1
	mov      r1, r4                   ; 0207ABC8 0410a0e1
	bl       Sub_0202AD18             ; 0207ABCC 51c0feeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0207ABD0 f087bde8
	.word    0x02173748          ; 0207ABD4
	.word    0x021736B8          ; 0207ABD8
	; func pointer -> Sub_0207A4F8
	.word    0x0207A4F8          ; 0207ABDC
	; func pointer -> Sub_0207A534
	.word    0x0207A534          ; 0207ABE0
	; func pointer -> Sub_0207A844
	.word    0x0207A844          ; 0207ABE4
	.word    0x02173790          ; 0207ABE8
	; func pointer -> Sub_0207A554
	.word    0x0207A554          ; 0207ABEC
	; func pointer -> Sub_0207A590
	.word    0x0207A590          ; 0207ABF0
	.word    0x021738C0          ; 0207ABF4


Sub_0207ABF8::
; General logic (not yet identified)
; arm at 0x0207ABF8, 0x6C bytes
; calls: Sub_0202AD28, Sub_0202AC5C, Sub_0202AD18
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207ABF8 38402de9
	ldr      r5, [pc, #0x54]          ; 0207ABFC 54509fe5
	mov      r0, r5                   ; 0207AC00 0500a0e1
	bl       Sub_0202AD28             ; 0207AC04 47c0feeb
	mov      r2, #0                   ; 0207AC08 0020a0e3
	mov      r1, #0x100000            ; 0207AC0C 0116a0e3
	mov      r0, #0xc0000             ; 0207AC10 0307a0e3
	ldr      r4, [pc, #0x40]          ; 0207AC14 40409fe5
	str      r2, [r5]                 ; 0207AC18 002085e5
	str      r2, [r5, #4]             ; 0207AC1C 042085e5
	str      r1, [r5, #8]             ; 0207AC20 081085e5
	str      r0, [r5, #0xc]           ; 0207AC24 0c0085e5
	str      r2, [r5, #0x28]          ; 0207AC28 282085e5
	; func pointer
	ldr      r0, [pc, #0x2c]          ; 0207AC2C 2c009fe5
	str      r2, [r5, #0x2c]          ; 0207AC30 2c2085e5
	str      r0, [r5, #0x40]          ; 0207AC34 400085e5
	str      r2, [r5, #0x34]          ; 0207AC38 342085e5
	mov      r0, r4                   ; 0207AC3C 0400a0e1
	str      r2, [r5, #0x14]          ; 0207AC40 142085e5
	bl       Sub_0202AC5C             ; 0207AC44 04c0feeb
	mov      r0, r4                   ; 0207AC48 0400a0e1
	mov      r1, r5                   ; 0207AC4C 0510a0e1
	bl       Sub_0202AD18             ; 0207AC50 30c0feeb
	pop      {r3, r4, r5, pc}         ; 0207AC54 3880bde8
	.word    0x02173700          ; 0207AC58
	.word    0x02173828          ; 0207AC5C
	; func pointer -> Sub_0207A844
	.word    0x0207A844          ; 0207AC60


SoundHeapsCreate::
; References strings: "/sound_data.sdat"
; arm at 0x0207AC64, 0x9C bytes
; calls: Sub_020256B4, Sub_02026BEC, Sub_0202652C, Sub_02026C74, CacheMpu_0207AD00
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207AC64 70402de9
	bl       Sub_020256B4             ; 0207AC68 91aafeeb
	ldr      r0, [pc, #0x70]          ; 0207AC6C 70009fe5
	mov      r1, #0x28000             ; 0207AC70 0a19a0e3
	bl       Sub_02026BEC             ; 0207AC74 dcaffeeb
	ldr      r4, [pc, #0x68]          ; 0207AC78 68409fe5
	mov      r1, #0x70000             ; 0207AC7C 0718a0e3
	str      r0, [r4, #4]             ; 0207AC80 040084e5
	ldr      r0, [pc, #0x60]          ; 0207AC84 60009fe5
	bl       Sub_02026BEC             ; 0207AC88 d7affeeb
	mov      r5, #0                   ; 0207AC8C 0050a0e3
	mov      r2, r0                   ; 0207AC90 0020a0e1
	str      r2, [r4]                 ; 0207AC94 002084e5
	ldr      r6, [pc, #0x50]          ; 0207AC98 50609fe5
	; string "/sound_data.sdat"
	ldr      r1, [pc, #0x50]          ; 0207AC9C 50109fe5
	mov      r0, r6                   ; 0207ACA0 0600a0e1
	mov      r3, r5                   ; 0207ACA4 0530a0e1
	bl       Sub_0202652C             ; 0207ACA8 1faefeeb
	mov      r3, r5                   ; 0207ACAC 0530a0e1
	ldr      r5, [pc, #0x40]          ; 0207ACB0 40509fe5
	; string "/sound_data.sdat"
	ldr      r1, [pc, #0x40]          ; 0207ACB4 40109fe5
	mov      r0, r5                   ; 0207ACB8 0500a0e1
	ldr      r2, [r4, #4]             ; 0207ACBC 042094e5
	bl       Sub_0202652C             ; 0207ACC0 19aefeeb
	ldr      r0, [r4, #4]             ; 0207ACC4 040094e5
	bl       Sub_02026C74             ; 0207ACC8 e9affeeb
	ldr      r0, [r6, #0x90]          ; 0207ACCC 900096e5
	str      r0, [r5, #0x90]          ; 0207ACD0 900085e5
	ldr      r0, [r6, #0x88]          ; 0207ACD4 880096e5
	str      r0, [r5, #0x88]          ; 0207ACD8 880085e5
	bl       CacheMpu_0207AD00        ; 0207ACDC 070000eb
	pop      {r4, r5, r6, pc}         ; 0207ACE0 7080bde8
	.word    0x021839A0          ; 0207ACE4
	.word    0x02183860          ; 0207ACE8
	.word    0x021AB9A0          ; 0207ACEC
	.word    0x02183868          ; 0207ACF0
	; ptr to string "/sound_data.sdat"
	.word    0x02151A94          ; 0207ACF4
	.word    0x02183900          ; 0207ACF8
	; ptr to string "/sound_data.sdat"
	.word    0x02151AA8          ; 0207ACFC


CacheMpu_0207AD00::
; Contains a loop
; arm at 0x0207AD00, 0x4C bytes, class: cache_mpu
; calls: Sub_02027790, CacheMpu_020076A4, Sub_02026A30, Sub_0202585C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207AD00 38402de9
	mov      r0, #0                   ; 0207AD04 0000a0e3
	bl       Sub_02027790             ; 0207AD08 a0b2feeb
	cmp      r0, #0                   ; 0207AD0C 000050e3
	bne      .loc_0207AD18            ; 0207AD10 0000001a
	bl       CacheMpu_020076A4        ; 0207AD14 6232feeb
.loc_0207AD18:
	mov      r5, #0                   ; 0207AD18 0050a0e3
	mov      r4, #0x10                ; 0207AD1C 1040a0e3
.loc_0207AD20:
	mov      r0, r5                   ; 0207AD20 0500a0e1
	bl       Sub_02026A30             ; 0207AD24 41affeeb
	cmp      r0, #0                   ; 0207AD28 000050e3
	beq      .loc_0207AD3C            ; 0207AD2C 0200000a
	mov      r0, r5                   ; 0207AD30 0500a0e1
	mov      r1, r4                   ; 0207AD34 0410a0e1
	bl       Sub_0202585C             ; 0207AD38 c7aafeeb
.loc_0207AD3C:
	add      r5, r5, #1               ; 0207AD3C 015085e2
	cmp      r5, #0x20                ; 0207AD40 200055e3
	blt      .loc_0207AD20            ; 0207AD44 f5ffffba
	pop      {r3, r4, r5, pc}         ; 0207AD48 3880bde8


Thunk_0207AD4C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207AD4C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207AD4C 00c09fe5
	bx       ip                       ; 0207AD50 1cff2fe1
	; func pointer -> Sub_0202573C
	.word    0x0202573C          ; 0207AD54


Thunk_0207AD58::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207AD58, 0x14 bytes
; called from 6 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207AD58 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 0207AD5C 04c09fe5
	bx       ip                       ; 0207AD60 1cff2fe1
	.word    0x02183900          ; 0207AD64
	; func pointer -> Sub_02026878
	.word    0x02026878          ; 0207AD68


Thunk_0207AD6C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207AD6C, 0x14 bytes
; called from 7 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207AD6C 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 0207AD70 04c09fe5
	bx       ip                       ; 0207AD74 1cff2fe1
	.word    0x02183868          ; 0207AD78
	; func pointer -> Sub_02026878
	.word    0x02026878          ; 0207AD7C


Sub_0207AD80::
; Leaf function (calls nothing)
; arm at 0x0207AD80, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0207AD80 0c009fe5
	ldr      r1, [r0, #4]             ; 0207AD84 041090e5
	add      r1, r1, #1               ; 0207AD88 011081e2
	str      r1, [r0, #4]             ; 0207AD8C 041080e5
	bx       lr                       ; 0207AD90 1eff2fe1
	.word    0x0221B9A0          ; 0207AD94


Thunk_0207AD98::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207AD98, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207AD98 04009fe5
	ldr      r0, [r0, #4]             ; 0207AD9C 040090e5
	bx       lr                       ; 0207ADA0 1eff2fe1
	.word    0x0221B9A0          ; 0207ADA4


Sub_0207ADA8::
; Leaf function (calls nothing)
; arm at 0x0207ADA8, 0x18 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0207ADA8 0c009fe5
	ldr      r1, [r0]                 ; 0207ADAC 001090e5
	add      r1, r1, #1               ; 0207ADB0 011081e2
	str      r1, [r0]                 ; 0207ADB4 001080e5
	bx       lr                       ; 0207ADB8 1eff2fe1
	.word    0x0221B9A0          ; 0207ADBC


Sub_0207ADC0::
; General logic (not yet identified)
; arm at 0x0207ADC0, 0x34 bytes
; calls: Sub_0200D758, Math_0200D7CC, CacheMpu_020076A4, Math_0200D860, Sub_0207B334
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0207ADC0 08402de9
	sub      sp, sp, #8               ; 0207ADC4 08d04de2
	bl       Sub_0200D758             ; 0207ADC8 624afeeb
	add      r0, sp, #0               ; 0207ADCC 00008de2
	bl       Math_0200D7CC            ; 0207ADD0 7d4afeeb
	cmp      r0, #0                   ; 0207ADD4 000050e3
	bne      .loc_0207ADE0            ; 0207ADD8 0000001a
	bl       CacheMpu_020076A4        ; 0207ADDC 3032feeb
.loc_0207ADE0:
	add      r0, sp, #0               ; 0207ADE0 00008de2
	bl       Math_0200D860            ; 0207ADE4 9d4afeeb
	bl       Sub_0207B334             ; 0207ADE8 510100eb
	add      sp, sp, #8               ; 0207ADEC 08d08de2
	pop      {r3, pc}                 ; 0207ADF0 0880bde8


Ipc_0207ADF4::
; Contains a loop
; arm at 0x0207ADF4, 0x114 bytes, class: ipc
; calls: Ipc_0200D950, Ipc_0200D9EC, Sub_0200DDE4, Sub_0207AFC8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0207ADF4 10402de9
	sub      sp, sp, #0x10            ; 0207ADF8 10d04de2
	add      r4, sp, #8               ; 0207ADFC 08408de2
.loc_0207AE00:
	bl       Ipc_0200D950             ; 0207AE00 d24afeeb
	mov      r0, r4                   ; 0207AE04 0400a0e1
	bl       Ipc_0200D9EC             ; 0207AE08 f74afeeb
	cmp      r0, #0                   ; 0207AE0C 000050e3
	bne      .loc_0207AE00            ; 0207AE10 faffff1a
	add      r0, sp, #0               ; 0207AE14 00008de2
	mov      r1, r4                   ; 0207AE18 0410a0e1
	bl       Sub_0200DDE4             ; 0207AE1C f04bfeeb
	ldrh     r1, [sp, #4]             ; 0207AE20 b410dde1
	mov      r0, #0                   ; 0207AE24 0000a0e3
	cmp      r1, #0                   ; 0207AE28 000051e3
	beq      .loc_0207AED8            ; 0207AE2C 2900000a
	ldrh     r2, [sp, #6]             ; 0207AE30 b620dde1
	cmp      r2, #3                   ; 0207AE34 030052e3
	addls    pc, pc, r2, lsl #2       ; 0207AE38 02f18f90
	b        .loc_0207AED8            ; 0207AE3C 250000ea
.loc_0207AE40:
	b        .loc_0207AE50            ; 0207AE40 020000ea
.loc_0207AE44:
	b        .loc_0207AE90            ; 0207AE44 110000ea
.loc_0207AE48:
	b        .loc_0207AEAC            ; 0207AE48 170000ea
.loc_0207AE4C:
	b        .loc_0207AED4            ; 0207AE4C 200000ea
.loc_0207AE50:
	ldr      r2, [pc, #0xa8]          ; 0207AE50 a8209fe5
	ldrh     lr, [sp]                 ; 0207AE54 b0e0dde1
	ldrh     r3, [r2, #0x14]          ; 0207AE58 b431d2e1
	ldrh     ip, [sp, #2]             ; 0207AE5C b2c0dde1
	strh     r3, [r2, #0x20]          ; 0207AE60 b032c2e1
	ldrh     r3, [r2, #0x16]          ; 0207AE64 b631d2e1
	strh     r3, [r2, #0x22]          ; 0207AE68 b232c2e1
	strh     lr, [r2, #0x14]          ; 0207AE6C b4e1c2e1
	strh     ip, [r2, #0x16]          ; 0207AE70 b6c1c2e1
	ldrsh    r3, [r2, #0x24]          ; 0207AE74 f432d2e1
	add      r3, lr, r3               ; 0207AE78 03308ee0
	strh     r3, [r2, #0x18]          ; 0207AE7C b831c2e1
.loc_0207AE80:
	ldrsh    r3, [r2, #0x26]          ; 0207AE80 f632d2e1
	add      r3, ip, r3               ; 0207AE84 03308ce0
	strh     r3, [r2, #0x1a]          ; 0207AE88 ba31c2e1
	b        .loc_0207AED8            ; 0207AE8C 110000ea
.loc_0207AE90:
	ldr      r2, [pc, #0x68]          ; 0207AE90 68209fe5
	ldrh     ip, [sp, #2]             ; 0207AE94 b2c0dde1
	ldrh     r3, [r2, #0x16]          ; 0207AE98 b631d2e1
	mov      r0, #1                   ; 0207AE9C 0100a0e3
	strh     r3, [r2, #0x22]          ; 0207AEA0 b232c2e1
	strh     ip, [r2, #0x16]          ; 0207AEA4 b6c1c2e1
	b        .loc_0207AE80            ; 0207AEA8 f4ffffea
.loc_0207AEAC:
	ldr      r2, [pc, #0x4c]          ; 0207AEAC 4c209fe5
	ldrh     ip, [sp]                 ; 0207AEB0 b0c0dde1
	ldrh     r3, [r2, #0x14]          ; 0207AEB4 b431d2e1
	mov      r0, #1                   ; 0207AEB8 0100a0e3
	strh     r3, [r2, #0x20]          ; 0207AEBC b032c2e1
	strh     ip, [r2, #0x14]          ; 0207AEC0 b4c1c2e1
	ldrsh    r3, [r2, #0x24]          ; 0207AEC4 f432d2e1
	add      r3, ip, r3               ; 0207AEC8 03308ce0
	strh     r3, [r2, #0x18]          ; 0207AECC b831c2e1
	b        .loc_0207AED8            ; 0207AED0 000000ea
.loc_0207AED4:
	mov      r0, #1                   ; 0207AED4 0100a0e3
.loc_0207AED8:
	ldr      r2, [pc, #0x24]          ; 0207AED8 24209fe5
	ldr      r2, [r2]                 ; 0207AEDC 002092e5
	cmp      r2, #0                   ; 0207AEE0 000052e3
	cmpeq    r0, #0                   ; 0207AEE4 00005003
	addne    sp, sp, #0x10            ; 0207AEE8 10d08d12
	popne    {r4, pc}                 ; 0207AEEC 1080bd18
	ldr      r0, [pc, #8]             ; 0207AEF0 08009fe5
	bl       Sub_0207AFC8             ; 0207AEF4 330000eb
	add      sp, sp, #0x10            ; 0207AEF8 10d08de2
	pop      {r4, pc}                 ; 0207AEFC 1080bde8
	.word    0x0221B9AC          ; 0207AF00
	.word    0x0221B9A8          ; 0207AF04


Sub_0207AF08::
; Leaf function (calls nothing)
; arm at 0x0207AF08, 0x60 bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0, #2]             ; 0207AF08 b210d0e1
	cmp      r1, #0                   ; 0207AF0C 000051e3
	beq      .loc_0207AF60            ; 0207AF10 1200000a
	ldrh     ip, [r0, #0x14]          ; 0207AF14 b4c1d0e1
	ldrh     r3, [r0, #0x3c]          ; 0207AF18 bc33d0e1
	ldrh     r2, [r0, #0x16]          ; 0207AF1C b621d0e1
	ldrh     r1, [r0, #0x3e]          ; 0207AF20 be13d0e1
	sub      r0, ip, r3               ; 0207AF24 03004ce0
	lsl      r0, r0, #0x10            ; 0207AF28 0008a0e1
	sub      r1, r2, r1               ; 0207AF2C 011042e0
	asrs     r2, r0, #0x10            ; 0207AF30 4028b0e1
	lsl      r1, r1, #0x10            ; 0207AF34 0118a0e1
	rsbmi    r2, r2, #0               ; 0207AF38 00206242
	asr      r1, r1, #0x10            ; 0207AF3C 4118a0e1
	mov      r0, #0                   ; 0207AF40 0000a0e3
	cmp      r2, #8                   ; 0207AF44 080052e3
	bxgt     lr                       ; 0207AF48 1eff2fc1
	cmp      r1, #0                   ; 0207AF4C 000051e3
	rsblt    r1, r1, #0               ; 0207AF50 001061b2
	cmp      r1, #8                   ; 0207AF54 080051e3
	movle    r0, #1                   ; 0207AF58 0100a0d3
	bx       lr                       ; 0207AF5C 1eff2fe1
.loc_0207AF60:
	mov      r0, #0                   ; 0207AF60 0000a0e3
	bx       lr                       ; 0207AF64 1eff2fe1


Sub_0207AF68::
; Leaf function (calls nothing)
; arm at 0x0207AF68, 0x60 bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0, #4]             ; 0207AF68 b410d0e1
	cmp      r1, #0                   ; 0207AF6C 000051e3
	beq      .loc_0207AFC0            ; 0207AF70 1200000a
	ldrh     ip, [r0, #0x14]          ; 0207AF74 b4c1d0e1
	ldrh     r3, [r0, #0x48]          ; 0207AF78 b834d0e1
	ldrh     r2, [r0, #0x16]          ; 0207AF7C b621d0e1
	ldrh     r1, [r0, #0x4a]          ; 0207AF80 ba14d0e1
	sub      r0, ip, r3               ; 0207AF84 03004ce0
	lsl      r0, r0, #0x10            ; 0207AF88 0008a0e1
	sub      r1, r2, r1               ; 0207AF8C 011042e0
	asrs     r2, r0, #0x10            ; 0207AF90 4028b0e1
	lsl      r1, r1, #0x10            ; 0207AF94 0118a0e1
	rsbmi    r2, r2, #0               ; 0207AF98 00206242
	asr      r1, r1, #0x10            ; 0207AF9C 4118a0e1
	mov      r0, #0                   ; 0207AFA0 0000a0e3
	cmp      r2, #8                   ; 0207AFA4 080052e3
	bxgt     lr                       ; 0207AFA8 1eff2fc1
	cmp      r1, #0                   ; 0207AFAC 000051e3
	rsblt    r1, r1, #0               ; 0207AFB0 001061b2
	cmp      r1, #8                   ; 0207AFB4 080051e3
	movle    r0, #1                   ; 0207AFB8 0100a0d3
	bx       lr                       ; 0207AFBC 1eff2fe1
.loc_0207AFC0:
	mov      r0, #0                   ; 0207AFC0 0000a0e3
	bx       lr                       ; 0207AFC4 1eff2fe1


Sub_0207AFC8::
; Uses multiply instructions
; arm at 0x0207AFC8, 0x36C bytes
; calls: Sub_0207AF08, Sub_0207AF68, Math_02001560, Sub_020791C4, FloatFromU32, FloatSub, FloatMul, FloatAdd ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207AFC8 f84f2de9
	mov      sl, r0                   ; 0207AFCC 00a0a0e1
	ldrh     r3, [sl]                 ; 0207AFD0 b030dae1
	mov      r4, #0                   ; 0207AFD4 0040a0e3
	strh     r1, [sl]                 ; 0207AFD8 b010cae1
	ldrh     r1, [sl]                 ; 0207AFDC b010dae1
	mvn      r2, r3                   ; 0207AFE0 0320e0e1
	strh     r3, [sl, #0x12]          ; 0207AFE4 b231cae1
	mvn      r0, r1                   ; 0207AFE8 0100e0e1
	and      r2, r2, r1               ; 0207AFEC 012002e0
	and      r0, r0, r3               ; 0207AFF0 030000e0
	cmp      r1, r3                   ; 0207AFF4 030051e1
	strh     r2, [sl, #2]             ; 0207AFF8 b220cae1
	strh     r0, [sl, #4]             ; 0207AFFC b400cae1
	strne    r4, [sl, #0x28]          ; 0207B000 28408a15
	bne      .loc_0207B018            ; 0207B004 0300001a
	ldr      r0, [sl, #0x28]          ; 0207B008 28009ae5
	cmp      r0, #0x10                ; 0207B00C 100050e3
	addlt    r0, r0, #1               ; 0207B010 010080b2
	strlt    r0, [sl, #0x28]          ; 0207B014 28008ab5
.loc_0207B018:
	ldr      r0, [sl, #0x28]          ; 0207B018 28009ae5
	ldrh     r1, [sl]                 ; 0207B01C b010dae1
	cmp      r0, #0x10                ; 0207B020 100050e3
	ldrhge   r2, [sl]                 ; 0207B024 b020daa1
	ldrh     r0, [sl, #0x12]          ; 0207B028 b201dae1
	ldrhlt   r2, [sl, #2]             ; 0207B02C b220dab1
	cmp      r1, r0                   ; 0207B030 000051e1
	strne    r4, [sl, #0x2c]          ; 0207B034 2c408a15
	strh     r2, [sl, #6]             ; 0207B038 b620cae1
	bne      .loc_0207B05C            ; 0207B03C 0600001a
	ldr      r0, [sl, #0x28]          ; 0207B040 28009ae5
	cmp      r0, #0x10                ; 0207B044 100050e3
	blt      .loc_0207B05C            ; 0207B048 030000ba
	ldr      r0, [sl, #0x2c]          ; 0207B04C 2c009ae5
	cmp      r0, #0x3c                ; 0207B050 3c0050e3
	addlt    r0, r0, #1               ; 0207B054 010080b2
	strlt    r0, [sl, #0x2c]          ; 0207B058 2c008ab5
.loc_0207B05C:
	ldr      r0, [sl, #0x2c]          ; 0207B05C 2c009ae5
	ldrh     r1, [sl]                 ; 0207B060 b010dae1
	cmp      r0, #0x3c                ; 0207B064 3c0050e3
	ldrhge   r2, [sl]                 ; 0207B068 b020daa1
	ldrh     r0, [sl, #0x12]          ; 0207B06C b201dae1
	movlt    r2, #0                   ; 0207B070 0020a0b3
	cmp      r1, r0                   ; 0207B074 000051e1
	strh     r2, [sl, #8]             ; 0207B078 b820cae1
	strne    r4, [sl, #0x30]          ; 0207B07C 30408a15
	bne      .loc_0207B098            ; 0207B080 0400001a
	ldr      r0, [sl, #0x28]          ; 0207B084 28009ae5
	cmp      r0, #0x10                ; 0207B088 100050e3
	ldrge    r0, [sl, #0x30]          ; 0207B08C 30009aa5
	addge    r0, r0, #1               ; 0207B090 010080a2
	strge    r0, [sl, #0x30]          ; 0207B094 30008aa5
.loc_0207B098:
	ldr      r0, [sl, #0x30]          ; 0207B098 30009ae5
	cmp      r0, #4                   ; 0207B09C 040050e3
	ldrhge   r1, [sl]                 ; 0207B0A0 b010daa1
	ldr      r0, [sl, #0x30]          ; 0207B0A4 30009ae5
	ldrhlt   r1, [sl, #2]             ; 0207B0A8 b210dab1
	cmp      r0, #4                   ; 0207B0AC 040050e3
	ldr      r0, [sl, #0x38]          ; 0207B0B0 38009ae5
	strge    r4, [sl, #0x30]          ; 0207B0B4 30408aa5
	strh     r1, [sl, #0xa]           ; 0207B0B8 ba10cae1
	cmp      r0, #0                   ; 0207B0BC 000050e3
	beq      .loc_0207B0E0            ; 0207B0C0 0600000a
	cmp      r0, #1                   ; 0207B0C4 010050e3
	beq      .loc_0207B104            ; 0207B0C8 0d00000a
	cmp      r0, #2                   ; 0207B0CC 020050e3
	strheq   r4, [sl, #0xc]           ; 0207B0D0 bc40ca01
	streq    r4, [sl, #0x34]          ; 0207B0D4 34408a05
	streq    r4, [sl, #0x38]          ; 0207B0D8 38408a05
	b        .loc_0207B144            ; 0207B0DC 180000ea
.loc_0207B0E0:
	ldrh     r0, [sl, #2]             ; 0207B0E0 b200dae1
	cmp      r0, #0                   ; 0207B0E4 000050e3
	beq      .loc_0207B144            ; 0207B0E8 1500000a
	ldrh     r2, [sl, #0x14]          ; 0207B0EC b421dae1
	ldrh     r1, [sl, #0x16]          ; 0207B0F0 b611dae1
	mov      r0, #1                   ; 0207B0F4 0100a0e3
	strh     r2, [sl, #0x3c]          ; 0207B0F8 bc23cae1
	strh     r1, [sl, #0x3e]          ; 0207B0FC be13cae1
	b        .loc_0207B13C            ; 0207B100 0d0000ea
.loc_0207B104:
	ldr      r0, [sl, #0x34]          ; 0207B104 34009ae5
	add      r0, r0, #1               ; 0207B108 010080e2
	str      r0, [sl, #0x34]          ; 0207B10C 34008ae5
	cmp      r0, #0x14                ; 0207B110 140050e3
	strgt    r4, [sl, #0x34]          ; 0207B114 34408ac5
	strgt    r4, [sl, #0x38]          ; 0207B118 38408ac5
	bgt      .loc_0207B144            ; 0207B11C 080000ca
	mov      r0, sl                   ; 0207B120 0a00a0e1
	bl       Sub_0207AF08             ; 0207B124 77ffffeb
	cmp      r0, #0                   ; 0207B128 000050e3
	beq      .loc_0207B144            ; 0207B12C 0400000a
	ldrh     r1, [sl, #2]             ; 0207B130 b210dae1
	mov      r0, #2                   ; 0207B134 0200a0e3
	strh     r1, [sl, #0xc]           ; 0207B138 bc10cae1
.loc_0207B13C:
	str      r4, [sl, #0x34]          ; 0207B13C 34408ae5
	str      r0, [sl, #0x38]          ; 0207B140 38008ae5
.loc_0207B144:
	ldr      r0, [sl, #0x44]          ; 0207B144 44009ae5
	cmp      r0, #0                   ; 0207B148 000050e3
	beq      .loc_0207B16C            ; 0207B14C 0600000a
	cmp      r0, #1                   ; 0207B150 010050e3
	beq      .loc_0207B1A0            ; 0207B154 1100000a
	cmp      r0, #2                   ; 0207B158 020050e3
	strheq   r4, [sl, #0xe]           ; 0207B15C be40ca01
	streq    r4, [sl, #0x40]          ; 0207B160 40408a05
	streq    r4, [sl, #0x44]          ; 0207B164 44408a05
	b        .loc_0207B1E0            ; 0207B168 1c0000ea
.loc_0207B16C:
	ldrh     r0, [sl, #2]             ; 0207B16C b200dae1
	cmp      r0, #0                   ; 0207B170 000050e3
	beq      .loc_0207B1E0            ; 0207B174 1900000a
	ldrh     r5, [sl, #0x14]          ; 0207B178 b451dae1
	ldrh     r3, [sl, #0x16]          ; 0207B17C b631dae1
	ldrsh    r2, [sl, #0x18]          ; 0207B180 f821dae1
	ldrsh    r1, [sl, #0x1a]          ; 0207B184 fa11dae1
	mov      r0, #1                   ; 0207B188 0100a0e3
	strh     r5, [sl, #0x48]          ; 0207B18C b854cae1
	strh     r3, [sl, #0x4a]          ; 0207B190 ba34cae1
	strh     r2, [sl, #0x4c]          ; 0207B194 bc24cae1
	strh     r1, [sl, #0x4e]          ; 0207B198 be14cae1
	b        .loc_0207B1D8            ; 0207B19C 0d0000ea
.loc_0207B1A0:
	ldr      r0, [sl, #0x40]          ; 0207B1A0 40009ae5
	add      r0, r0, #1               ; 0207B1A4 010080e2
	str      r0, [sl, #0x40]          ; 0207B1A8 40008ae5
	cmp      r0, #0x14                ; 0207B1AC 140050e3
	strgt    r4, [sl, #0x40]          ; 0207B1B0 40408ac5
	strgt    r4, [sl, #0x44]          ; 0207B1B4 44408ac5
	bgt      .loc_0207B1E0            ; 0207B1B8 080000ca
	mov      r0, sl                   ; 0207B1BC 0a00a0e1
	bl       Sub_0207AF68             ; 0207B1C0 68ffffeb
	cmp      r0, #0                   ; 0207B1C4 000050e3
	beq      .loc_0207B1E0            ; 0207B1C8 0400000a
	ldrh     r1, [sl, #4]             ; 0207B1CC b410dae1
	mov      r0, #2                   ; 0207B1D0 0200a0e3
	strh     r1, [sl, #0xe]           ; 0207B1D4 be10cae1
.loc_0207B1D8:
	str      r4, [sl, #0x40]          ; 0207B1D8 40408ae5
	str      r0, [sl, #0x44]          ; 0207B1DC 44008ae5
.loc_0207B1E0:
	ldrh     r0, [sl, #4]             ; 0207B1E0 b400dae1
	cmp      r0, #0                   ; 0207B1E4 000050e3
	beq      .loc_0207B328            ; 0207B1E8 4e00000a
	ldrh     r3, [sl, #0x16]          ; 0207B1EC b631dae1
	ldrh     r0, [sl, #0x22]          ; 0207B1F0 b202dae1
	ldrh     r2, [sl, #0x14]          ; 0207B1F4 b421dae1
	ldrh     r1, [sl, #0x20]          ; 0207B1F8 b012dae1
	sub      r0, r3, r0               ; 0207B1FC 000043e0
	lsl      r0, r0, #0xc             ; 0207B200 0006a0e1
	sub      r1, r2, r1               ; 0207B204 011042e0
	lsl      r1, r1, #0xc             ; 0207B208 0116a0e1
	bl       Math_02001560            ; 0207B20C d318feeb
	ldr      r1, [pc, #0x118]         ; 0207B210 18119fe5
	mov      r2, #0x39                ; 0207B214 3920a0e3
	umull    r4, r3, r0, r1           ; 0207B218 904183e0
	mla      r3, r0, r2, r3           ; 0207B21C 903223e0
	asr      r0, r0, #0x1f            ; 0207B220 c00fa0e1
	mla      r3, r0, r1, r3           ; 0207B224 903123e0
	adds     r0, r4, #0x80000000      ; 0207B228 020194e2
	mov      sb, #0                   ; 0207B22C 0090a0e3
	adc      r0, r3, #0               ; 0207B230 0000a3e2
	mov      r1, sb                   ; 0207B234 0910a0e1
	asr      r0, r0, #0xc             ; 0207B238 4006a0e1
	bl       Sub_020791C4             ; 0207B23C e0f7ffeb
	ldrh     r8, [sl, #0x20]          ; 0207B240 b082dae1
	mov      r4, r0                   ; 0207B244 0040a0e1
	ldrh     r7, [sl, #0x14]          ; 0207B248 b471dae1
	mov      r0, r8                   ; 0207B24C 0800a0e1
	ldrh     r5, [sl, #0x16]          ; 0207B250 b651dae1
	ldrh     r6, [sl, #0x22]          ; 0207B254 b262dae1
	bl       FloatFromU32             ; 0207B258 a6a2feeb
	mov      fp, r0                   ; 0207B25C 00b0a0e1
	mov      r0, r7                   ; 0207B260 0700a0e1
	bl       FloatFromU32             ; 0207B264 a3a2feeb
	mov      r1, r0                   ; 0207B268 0010a0e1
	mov      r0, fp                   ; 0207B26C 0b00a0e1
	bl       FloatSub                 ; 0207B270 1ca6feeb
	mov      fp, r0                   ; 0207B274 00b0a0e1
	mov      r0, r8                   ; 0207B278 0800a0e1
	bl       FloatFromU32             ; 0207B27C 9da2feeb
	mov      r8, r0                   ; 0207B280 0080a0e1
	mov      r0, r7                   ; 0207B284 0700a0e1
	bl       FloatFromU32             ; 0207B288 9aa2feeb
	mov      r1, r0                   ; 0207B28C 0010a0e1
	mov      r0, r8                   ; 0207B290 0800a0e1
	bl       FloatSub                 ; 0207B294 13a6feeb
	mov      r1, r0                   ; 0207B298 0010a0e1
	mov      r0, fp                   ; 0207B29C 0b00a0e1
	bl       FloatMul                 ; 0207B2A0 0ca5feeb
	mov      r8, r0                   ; 0207B2A4 0080a0e1
	mov      r0, r6                   ; 0207B2A8 0600a0e1
	bl       FloatFromU32             ; 0207B2AC 91a2feeb
	mov      r7, r0                   ; 0207B2B0 0070a0e1
	mov      r0, r5                   ; 0207B2B4 0500a0e1
	bl       FloatFromU32             ; 0207B2B8 8ea2feeb
	mov      r1, r0                   ; 0207B2BC 0010a0e1
	mov      r0, r7                   ; 0207B2C0 0700a0e1
	bl       FloatSub                 ; 0207B2C4 07a6feeb
	mov      r7, r0                   ; 0207B2C8 0070a0e1
	mov      r0, r6                   ; 0207B2CC 0600a0e1
	bl       FloatFromU32             ; 0207B2D0 88a2feeb
	mov      r6, r0                   ; 0207B2D4 0060a0e1
	mov      r0, r5                   ; 0207B2D8 0500a0e1
	bl       FloatFromU32             ; 0207B2DC 85a2feeb
	mov      r1, r0                   ; 0207B2E0 0010a0e1
	mov      r0, r6                   ; 0207B2E4 0600a0e1
	bl       FloatSub                 ; 0207B2E8 fea5feeb
	mov      r1, r0                   ; 0207B2EC 0010a0e1
	mov      r0, r7                   ; 0207B2F0 0700a0e1
	bl       FloatMul                 ; 0207B2F4 f7a4feeb
	mov      r1, r0                   ; 0207B2F8 0010a0e1
	mov      r0, r8                   ; 0207B2FC 0800a0e1
	bl       FloatAdd                 ; 0207B300 6ca5feeb
	bl       Sub_020245F4             ; 0207B304 baa4feeb
	bl       Sub_0202438C             ; 0207B308 1fa4feeb
	strh     r0, [sl, #0x1c]          ; 0207B30C bc01cae1
	ldrh     r0, [sl, #0x1c]          ; 0207B310 bc01dae1
	strh     r4, [sl, #0x1e]          ; 0207B314 be41cae1
	cmp      r0, #0xa                 ; 0207B318 0a0050e3
	movhi    sb, #1                   ; 0207B31C 0190a083
	strh     sb, [sl, #0x10]          ; 0207B320 b091cae1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207B324 f88fbde8
.loc_0207B328:
	strh     r4, [sl, #0x10]          ; 0207B328 b041cae1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207B32C f88fbde8
	.word    0x4BB834C8          ; 0207B330


Sub_0207B334::
; Leaf function (calls nothing)
; arm at 0x0207B334, 0x1C bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0207B334 0c009fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0207B338 0cc09fe5
	mov      r1, #0                   ; 0207B33C 0010a0e3
	mov      r2, #0x50                ; 0207B340 5020a0e3
	bx       ip                       ; 0207B344 1cff2fe1
	.word    0x0221B9AC          ; 0207B348
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 0207B34C


Thunk_0207B350::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B350, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 0207B350 04109fe5
	str      r0, [r1]                 ; 0207B354 000081e5
	bx       lr                       ; 0207B358 1eff2fe1
	.word    0x0221B9A8          ; 0207B35C


TouchGetFlag::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B360, 0x10 bytes
; called from 12 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207B360 04009fe5
	ldrh     r0, [r0]                 ; 0207B364 b000d0e1
	bx       lr                       ; 0207B368 1eff2fe1
	.word    0x0221B9AC          ; 0207B36C


Thunk_0207B370::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B370, 0x10 bytes
; called from 23 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207B370 04009fe5
	ldrh     r0, [r0, #2]             ; 0207B374 b200d0e1
	bx       lr                       ; 0207B378 1eff2fe1
	.word    0x0221B9AC          ; 0207B37C


Thunk_0207B380::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B380, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207B380 04009fe5
	ldrh     r0, [r0, #4]             ; 0207B384 b400d0e1
	bx       lr                       ; 0207B388 1eff2fe1
	.word    0x0221B9AC          ; 0207B38C


Thunk_0207B390::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B390, 0x10 bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207B390 04009fe5
	ldrh     r0, [r0, #6]             ; 0207B394 b600d0e1
	bx       lr                       ; 0207B398 1eff2fe1
	.word    0x0221B9AC          ; 0207B39C


Thunk_0207B3A0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B3A0, 0x10 bytes
; called from 20 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207B3A0 04009fe5
	ldrh     r0, [r0, #0xe]           ; 0207B3A4 be00d0e1
	bx       lr                       ; 0207B3A8 1eff2fe1
	.word    0x0221B9AC          ; 0207B3AC


TouchGetX::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B3B0, 0x10 bytes
; called from 28 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207B3B0 04009fe5
	ldrh     r0, [r0, #0x14]          ; 0207B3B4 b401d0e1
	bx       lr                       ; 0207B3B8 1eff2fe1
	.word    0x0221B9AC          ; 0207B3BC


TouchGetY::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B3C0, 0x10 bytes
; called from 29 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207B3C0 04009fe5
	ldrh     r0, [r0, #0x16]          ; 0207B3C4 b601d0e1
	bx       lr                       ; 0207B3C8 1eff2fe1
	.word    0x0221B9AC          ; 0207B3CC


Thunk_0207B3D0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B3D0, 0x10 bytes
; called from 6 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207B3D0 04009fe5
	ldrh     r0, [r0, #0x48]          ; 0207B3D4 b804d0e1
	bx       lr                       ; 0207B3D8 1eff2fe1
	.word    0x0221B9AC          ; 0207B3DC


Thunk_0207B3E0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B3E0, 0x10 bytes
; called from 6 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207B3E0 04009fe5
	ldrh     r0, [r0, #0x4a]          ; 0207B3E4 ba04d0e1
	bx       lr                       ; 0207B3E8 1eff2fe1
	.word    0x0221B9AC          ; 0207B3EC


Sub_0207B3F0::
; Leaf function (calls nothing)
; arm at 0x0207B3F0, 0x1C bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 0207B3F0 10009fe5
	mov      r1, #0                   ; 0207B3F4 0010a0e3
	strh     r1, [r0, #0xe]           ; 0207B3F8 be10c0e1
	str      r1, [r0, #0x40]          ; 0207B3FC 401080e5
	str      r1, [r0, #0x44]          ; 0207B400 441080e5
	bx       lr                       ; 0207B404 1eff2fe1
	.word    0x0221B9AC          ; 0207B408


Thunk_0207B40C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B40C, 0xC bytes
; called from 7 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0207B40C 0f002de9
	add      sp, sp, #0x10            ; 0207B410 10d08de2
	bx       lr                       ; 0207B414 1eff2fe1


Thunk_0207B418::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B418, 0x4 bytes
; called from 7 known site(s)
	.arm
	bx       lr                       ; 0207B418 1eff2fe1


Thunk_0207B41C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B41C, 0x4 bytes
; called from 9 known site(s)
	.arm
	bx       lr                       ; 0207B41C 1eff2fe1


Sub_0207B420::
; Leaf function (calls nothing)
; arm at 0x0207B420, 0x14 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 0207B420 0010a0e3
	strh     r1, [r0, #8]             ; 0207B424 b810c0e1
	strh     r1, [r0, #0xa]           ; 0207B428 ba10c0e1
	str      r1, [r0, #0xc]           ; 0207B42C 0c1080e5
	bx       lr                       ; 0207B430 1eff2fe1


Sub_0207B434::
; Leaf function (calls nothing)
; arm at 0x0207B434, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x10]          ; 0207B434 10209fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 0207B438 10c09fe5
	str      r0, [r2]                 ; 0207B43C 000082e5
	ldr      r0, [pc, #0xc]           ; 0207B440 0c009fe5
	str      r1, [r2, #4]             ; 0207B444 041082e5
	bx       ip                       ; 0207B448 1cff2fe1
	.word    0x0221B9FC          ; 0207B44C
	; func pointer -> Sub_0207B420
	.word    0x0207B420          ; 0207B450
	.word    0x0221B9FC          ; 0207B454


CacheMpu_0207B458::
; Contains a loop
; arm at 0x0207B458, 0x7C bytes, class: cache_mpu
; calls: CacheMpu_0207C8F0, Sub_0207B420
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207B458 70402de9
	ldr      r0, [pc, #0x68]          ; 0207B45C 68009fe5
	ldr      r5, [pc, #0x68]          ; 0207B460 68509fe5
	ldr      r1, [r0, #0xc]           ; 0207B464 0c1090e5
	mov      r4, #0                   ; 0207B468 0040a0e3
	str      r1, [r0, #0x10]          ; 0207B46C 101080e5
	ldrh     r0, [r0, #8]             ; 0207B470 b800d0e1
	cmp      r0, #0                   ; 0207B474 000050e3
	ble      .loc_0207B4C0            ; 0207B478 100000da
.loc_0207B47C:
	ldr      r0, [r5]                 ; 0207B47C 000095e5
	add      r6, r0, r4, lsl #4       ; 0207B480 046280e0
	mov      r0, r6                   ; 0207B484 0600a0e1
	bl       CacheMpu_0207C8F0        ; 0207B488 180500eb
	cmp      r0, #0                   ; 0207B48C 000050e3
	beq      .loc_0207B4B0            ; 0207B490 0600000a
	ldrh     r0, [r5, #0xa]           ; 0207B494 ba00d5e1
	ldr      r1, [r5, #0xc]           ; 0207B498 0c1095e5
	sub      r0, r0, #1               ; 0207B49C 010040e2
	strh     r0, [r5, #0xa]           ; 0207B4A0 ba00c5e1
	ldr      r0, [r6, #0xc]           ; 0207B4A4 0c0096e5
	sub      r0, r1, r0               ; 0207B4A8 000041e0
	str      r0, [r5, #0xc]           ; 0207B4AC 0c0085e5
.loc_0207B4B0:
	ldrh     r0, [r5, #8]             ; 0207B4B0 b800d5e1
	add      r4, r4, #1               ; 0207B4B4 014084e2
	cmp      r4, r0                   ; 0207B4B8 000054e1
	blt      .loc_0207B47C            ; 0207B4BC eeffffba
.loc_0207B4C0:
	ldr      r0, [pc, #8]             ; 0207B4C0 08009fe5
	bl       Sub_0207B420             ; 0207B4C4 d5ffffeb
	pop      {r4, r5, r6, pc}         ; 0207B4C8 7080bde8
	.word    0x0221B9FC          ; 0207B4CC
	.word    0x0221B9FC          ; 0207B4D0


Sub_0207B4D4::
; Leaf function (calls nothing)
; arm at 0x0207B4D4, 0x74 bytes
; called from 17 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207B4D4 38402de9
	ldr      lr, [pc, #0x60]          ; 0207B4D8 60e09fe5
	ldr      ip, [pc, #0x60]          ; 0207B4DC 60c09fe5
	ldrh     r5, [lr, #8]             ; 0207B4E0 b850dee1
	ldr      r4, [lr, #4]             ; 0207B4E4 04409ee5
	add      r5, r5, #1               ; 0207B4E8 015085e2
	cmp      r5, r4                   ; 0207B4EC 040055e1
	movhs    r0, #0                   ; 0207B4F0 0000a023
	pophs    {r3, r4, r5, pc}         ; 0207B4F4 3880bd28
	ldrh     lr, [ip, #8]             ; 0207B4F8 b8e0dce1
	ldr      r4, [ip]                 ; 0207B4FC 00409ce5
	add      r4, r4, lr, lsl #4       ; 0207B500 0e4284e0
	stm      r4, {r0, r2}             ; 0207B504 050084e8
	str      r1, [r4, #8]             ; 0207B508 081084e5
	str      r3, [r4, #0xc]           ; 0207B50C 0c3084e5
	ldrh     r0, [ip, #0xa]           ; 0207B510 ba00dce1
	ldrh     r1, [ip, #8]             ; 0207B514 b810dce1
	ldr      r2, [ip, #0xc]           ; 0207B518 0c209ce5
	add      r0, r0, #1               ; 0207B51C 010080e2
	add      r1, r1, #1               ; 0207B520 011081e2
	strh     r0, [ip, #0xa]           ; 0207B524 ba00cce1
	strh     r1, [ip, #8]             ; 0207B528 b810cce1
	ldr      r1, [r4, #0xc]           ; 0207B52C 0c1094e5
	mov      r0, #1                   ; 0207B530 0100a0e3
	add      r1, r2, r1               ; 0207B534 011082e0
	str      r1, [ip, #0xc]           ; 0207B538 0c108ce5
	pop      {r3, r4, r5, pc}         ; 0207B53C 3880bde8
	.word    0x0221B9FC          ; 0207B540
	.word    0x0221B9FC          ; 0207B544


Thunk_0207B548::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B548, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0207B548 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 0207B54C 04c09fe5
	bx       ip                       ; 0207B550 1cff2fe1
	.word    0x0221B9FC          ; 0207B554
	; func pointer -> Sub_0207B420
	.word    0x0207B420          ; 0207B558


Sub_0207B55C::
; General logic (not yet identified)
; arm at 0x0207B55C, 0xA8 bytes
; calls: Thunk_0207CAD8, Sub_0207CB10, Sub_0207B4D4
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207B55C f8402de9
	sub      sp, sp, #0x20            ; 0207B560 20d04de2
	; ptr 0x0211CFE8
	ldr      lr, [pc, #0x94]          ; 0207B564 94e09fe5
	add      ip, sp, #0               ; 0207B568 00c08de2
	movs     r4, r0                   ; 0207B56C 0040b0e1
	mov      r7, r1                   ; 0207B570 0170a0e1
	mov      r6, r2                   ; 0207B574 0260a0e1
	mov      r5, r3                   ; 0207B578 0350a0e1
	ldm      lr!, {r0, r1, r2, r3}    ; 0207B57C 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0207B580 0f00ace8
	cmpne    r4, #1                   ; 0207B584 01005413
	ldm      lr, {r0, r1, r2, r3}     ; 0207B588 0f009ee8
	stm      ip, {r0, r1, r2, r3}     ; 0207B58C 0f008ce8
	addne    sp, sp, #0x20            ; 0207B590 20d08d12
	movne    r0, #0                   ; 0207B594 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0207B598 f880bd18
	cmp      r7, #0                   ; 0207B59C 000057e3
	bge      .loc_0207B5B4            ; 0207B5A0 030000aa
	cmp      r7, #3                   ; 0207B5A4 030057e3
	addgt    sp, sp, #0x20            ; 0207B5A8 20d08dc2
	movgt    r0, #0                   ; 0207B5AC 0000a0c3
	popgt    {r3, r4, r5, r6, r7, pc} ; 0207B5B0 f880bdc8
.loc_0207B5B4:
	cmp      r6, #0x400               ; 0207B5B4 010b56e3
	addhs    sp, sp, #0x20            ; 0207B5B8 20d08d22
	movhs    r0, #0                   ; 0207B5BC 0000a023
	pophs    {r3, r4, r5, r6, r7, pc} ; 0207B5C0 f880bd28
	mov      r0, r4                   ; 0207B5C4 0400a0e1
	mov      r1, r7                   ; 0207B5C8 0710a0e1
	bl       Thunk_0207CAD8           ; 0207B5CC 410500eb
	bl       Sub_0207CB10             ; 0207B5D0 4e0500eb
	cmp      r0, #0                   ; 0207B5D4 000050e3
	add      r0, sp, #0               ; 0207B5D8 00008de2
	add      r0, r0, r7, lsl #3       ; 0207B5DC 870180e0
	lsl      r1, r6, #5               ; 0207B5E0 8612a0e1
	ldr      r3, [sp, #0x38]          ; 0207B5E4 38309de5
	ldr      r0, [r0, r4, lsl #2]     ; 0207B5E8 040190e7
	lslne    r1, r6, #6               ; 0207B5EC 0613a011
	mov      r2, r5                   ; 0207B5F0 0520a0e1
	bl       Sub_0207B4D4             ; 0207B5F4 b6ffffeb
	add      sp, sp, #0x20            ; 0207B5F8 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0207B5FC f880bde8
	.word    0x0211CFE8          ; 0207B600


Sub_0207B604::
; General logic (not yet identified)
; arm at 0x0207B604, 0x80 bytes
; calls: Sub_0207B4D4
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207B604 f8402de9
	sub      sp, sp, #0x20            ; 0207B608 20d04de2
	; ptr 0x0211CFC8
	ldr      lr, [pc, #0x6c]          ; 0207B60C 6ce09fe5
	add      ip, sp, #0               ; 0207B610 00c08de2
	movs     r7, r0                   ; 0207B614 0070b0e1
	mov      r6, r1                   ; 0207B618 0160a0e1
	mov      r5, r2                   ; 0207B61C 0250a0e1
	mov      r4, r3                   ; 0207B620 0340a0e1
	ldm      lr!, {r0, r1, r2, r3}    ; 0207B624 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0207B628 0f00ace8
	cmpne    r7, #1                   ; 0207B62C 01005713
	ldm      lr, {r0, r1, r2, r3}     ; 0207B630 0f009ee8
	stm      ip, {r0, r1, r2, r3}     ; 0207B634 0f008ce8
	addne    sp, sp, #0x20            ; 0207B638 20d08d12
	movne    r0, #0                   ; 0207B63C 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0207B640 f880bd18
	cmp      r6, #0                   ; 0207B644 000056e3
	bge      .loc_0207B65C            ; 0207B648 030000aa
	cmp      r6, #3                   ; 0207B64C 030056e3
	addgt    sp, sp, #0x20            ; 0207B650 20d08dc2
	movgt    r0, #0                   ; 0207B654 0000a0c3
	popgt    {r3, r4, r5, r6, r7, pc} ; 0207B658 f880bdc8
.loc_0207B65C:
	add      r0, sp, #0               ; 0207B65C 00008de2
	add      r0, r0, r6, lsl #3       ; 0207B660 860180e0
	ldr      r3, [sp, #0x38]          ; 0207B664 38309de5
	ldr      r0, [r0, r7, lsl #2]     ; 0207B668 070190e7
	mov      r1, r5                   ; 0207B66C 0510a0e1
	mov      r2, r4                   ; 0207B670 0420a0e1
	bl       Sub_0207B4D4             ; 0207B674 96ffffeb
	add      sp, sp, #0x20            ; 0207B678 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0207B67C f880bde8
	.word    0x0211CFC8          ; 0207B680


Sub_0207B684::
; General logic (not yet identified)
; arm at 0x0207B684, 0x80 bytes
; calls: Sub_0207B4D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207B684 f8402de9
	sub      sp, sp, #0x20            ; 0207B688 20d04de2
	; ptr 0x0211CFA8
	ldr      lr, [pc, #0x6c]          ; 0207B68C 6ce09fe5
	add      ip, sp, #0               ; 0207B690 00c08de2
	movs     r7, r0                   ; 0207B694 0070b0e1
	mov      r6, r1                   ; 0207B698 0160a0e1
	mov      r5, r2                   ; 0207B69C 0250a0e1
	mov      r4, r3                   ; 0207B6A0 0340a0e1
	ldm      lr!, {r0, r1, r2, r3}    ; 0207B6A4 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0207B6A8 0f00ace8
	cmpne    r7, #1                   ; 0207B6AC 01005713
	ldm      lr, {r0, r1, r2, r3}     ; 0207B6B0 0f009ee8
	stm      ip, {r0, r1, r2, r3}     ; 0207B6B4 0f008ce8
	addne    sp, sp, #0x20            ; 0207B6B8 20d08d12
	movne    r0, #0                   ; 0207B6BC 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0207B6C0 f880bd18
	cmp      r6, #0                   ; 0207B6C4 000056e3
	bge      .loc_0207B6DC            ; 0207B6C8 030000aa
	cmp      r6, #3                   ; 0207B6CC 030056e3
	addgt    sp, sp, #0x20            ; 0207B6D0 20d08dc2
	movgt    r0, #0                   ; 0207B6D4 0000a0c3
	popgt    {r3, r4, r5, r6, r7, pc} ; 0207B6D8 f880bdc8
.loc_0207B6DC:
	add      r0, sp, #0               ; 0207B6DC 00008de2
	add      r0, r0, r6, lsl #3       ; 0207B6E0 860180e0
	ldr      r3, [sp, #0x38]          ; 0207B6E4 38309de5
	ldr      r0, [r0, r7, lsl #2]     ; 0207B6E8 070190e7
	mov      r1, r5                   ; 0207B6EC 0510a0e1
	and      r2, r4, #0xff            ; 0207B6F0 ff2004e2
	bl       Sub_0207B4D4             ; 0207B6F4 76ffffeb
	add      sp, sp, #0x20            ; 0207B6F8 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0207B6FC f880bde8
	.word    0x0211CFA8          ; 0207B700


Sub_0207B704::
; General logic (not yet identified)
; arm at 0x0207B704, 0x84 bytes
; calls: Sub_0207B4D4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207B704 f8402de9
	sub      sp, sp, #0x20            ; 0207B708 20d04de2
	; ptr 0x0211CF88
	ldr      lr, [pc, #0x70]          ; 0207B70C 70e09fe5
	add      ip, sp, #0               ; 0207B710 00c08de2
	movs     r7, r0                   ; 0207B714 0070b0e1
	mov      r6, r1                   ; 0207B718 0160a0e1
	mov      r5, r2                   ; 0207B71C 0250a0e1
	mov      r4, r3                   ; 0207B720 0340a0e1
	ldm      lr!, {r0, r1, r2, r3}    ; 0207B724 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0207B728 0f00ace8
	cmpne    r7, #1                   ; 0207B72C 01005713
	ldm      lr, {r0, r1, r2, r3}     ; 0207B730 0f009ee8
	stm      ip, {r0, r1, r2, r3}     ; 0207B734 0f008ce8
	addne    sp, sp, #0x20            ; 0207B738 20d08d12
	movne    r0, #0                   ; 0207B73C 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0207B740 f880bd18
	cmp      r6, #0                   ; 0207B744 000056e3
	bge      .loc_0207B75C            ; 0207B748 030000aa
	cmp      r6, #3                   ; 0207B74C 030056e3
	addgt    sp, sp, #0x20            ; 0207B750 20d08dc2
	movgt    r0, #0                   ; 0207B754 0000a0c3
	popgt    {r3, r4, r5, r6, r7, pc} ; 0207B758 f880bdc8
.loc_0207B75C:
	add      r0, sp, #0               ; 0207B75C 00008de2
	add      r0, r0, r6, lsl #3       ; 0207B760 860180e0
	lsl      r2, r4, #0x10            ; 0207B764 0428a0e1
	ldr      r0, [r0, r7, lsl #2]     ; 0207B768 070190e7
	ldr      r3, [sp, #0x38]          ; 0207B76C 38309de5
	mov      r1, r5                   ; 0207B770 0510a0e1
	lsr      r2, r2, #0x10            ; 0207B774 2228a0e1
	bl       Sub_0207B4D4             ; 0207B778 55ffffeb
	add      sp, sp, #0x20            ; 0207B77C 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0207B780 f880bde8
	.word    0x0211CF88          ; 0207B784


Sub_0207B788::
; General logic (not yet identified)
; arm at 0x0207B788, 0x28 bytes
; calls: Sub_0207B4D4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 0207B788 08402de9
	cmp      r0, #0                   ; 0207B78C 000050e3
	cmpne    r0, #1                   ; 0207B790 01005013
	movne    r0, #0                   ; 0207B794 0000a013
	popne    {r3, pc}                 ; 0207B798 0880bd18
	cmp      r0, #0                   ; 0207B79C 000050e3
	moveq    r0, #0x13                ; 0207B7A0 1300a003
	movne    r0, #0x23                ; 0207B7A4 2300a013
	bl       Sub_0207B4D4             ; 0207B7A8 49ffffeb
	pop      {r3, pc}                 ; 0207B7AC 0880bde8


Sub_0207B7B0::
; General logic (not yet identified)
; arm at 0x0207B7B0, 0x80 bytes
; calls: Sub_0207B4D4
; called from 9 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207B7B0 f8402de9
	sub      sp, sp, #0x20            ; 0207B7B4 20d04de2
	; ptr 0x0211CF68
	ldr      lr, [pc, #0x6c]          ; 0207B7B8 6ce09fe5
	add      ip, sp, #0               ; 0207B7BC 00c08de2
	movs     r7, r0                   ; 0207B7C0 0070b0e1
	mov      r6, r1                   ; 0207B7C4 0160a0e1
	mov      r5, r2                   ; 0207B7C8 0250a0e1
	mov      r4, r3                   ; 0207B7CC 0340a0e1
	ldm      lr!, {r0, r1, r2, r3}    ; 0207B7D0 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0207B7D4 0f00ace8
	cmpne    r7, #1                   ; 0207B7D8 01005713
	ldm      lr, {r0, r1, r2, r3}     ; 0207B7DC 0f009ee8
	stm      ip, {r0, r1, r2, r3}     ; 0207B7E0 0f008ce8
	addne    sp, sp, #0x20            ; 0207B7E4 20d08d12
	movne    r0, #0                   ; 0207B7E8 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0207B7EC f880bd18
	cmp      r6, #0                   ; 0207B7F0 000056e3
	bge      .loc_0207B808            ; 0207B7F4 030000aa
	cmp      r6, #3                   ; 0207B7F8 030056e3
	addgt    sp, sp, #0x20            ; 0207B7FC 20d08dc2
	movgt    r0, #0                   ; 0207B800 0000a0c3
	popgt    {r3, r4, r5, r6, r7, pc} ; 0207B804 f880bdc8
.loc_0207B808:
	add      r0, sp, #0               ; 0207B808 00008de2
	add      r0, r0, r6, lsl #3       ; 0207B80C 860180e0
	ldr      r3, [sp, #0x38]          ; 0207B810 38309de5
	ldr      r0, [r0, r7, lsl #2]     ; 0207B814 070190e7
	mov      r1, r5                   ; 0207B818 0510a0e1
	and      r2, r4, #0xff            ; 0207B81C ff2004e2
	bl       Sub_0207B4D4             ; 0207B820 2bffffeb
	add      sp, sp, #0x20            ; 0207B824 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0207B828 f880bde8
	.word    0x0211CF68          ; 0207B82C


Vram_0207B830::
; General logic (not yet identified)
; arm at 0x0207B830, 0x2C bytes, class: vram
; calls: Sub_020031E4, Irq_02003240, Vram_0200338C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207B830 70402de9
	mov      r6, r0                   ; 0207B834 0060a0e1
	mov      r5, r1                   ; 0207B838 0150a0e1
	mov      r4, r2                   ; 0207B83C 0240a0e1
	bl       Sub_020031E4             ; 0207B840 671efeeb
	mov      r0, r6                   ; 0207B844 0600a0e1
	mov      r1, r5                   ; 0207B848 0510a0e1
	mov      r2, r4                   ; 0207B84C 0420a0e1
	bl       Irq_02003240             ; 0207B850 7a1efeeb
	bl       Vram_0200338C            ; 0207B854 cc1efeeb
	pop      {r4, r5, r6, pc}         ; 0207B858 7080bde8


Vram_0207B85C::
; General logic (not yet identified)
; arm at 0x0207B85C, 0x2C bytes, class: vram
; calls: Sub_020033D0, Irq_02003404, Vram_02003474
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207B85C 70402de9
	mov      r6, r0                   ; 0207B860 0060a0e1
	mov      r5, r1                   ; 0207B864 0150a0e1
	mov      r4, r2                   ; 0207B868 0240a0e1
	bl       Sub_020033D0             ; 0207B86C d71efeeb
	mov      r0, r6                   ; 0207B870 0600a0e1
	mov      r1, r5                   ; 0207B874 0510a0e1
	mov      r2, r4                   ; 0207B878 0420a0e1
	bl       Irq_02003404             ; 0207B87C e01efeeb
	bl       Vram_02003474            ; 0207B880 fb1efeeb
	pop      {r4, r5, r6, pc}         ; 0207B884 7080bde8


Sub_0207B888::
; General logic (not yet identified)
; arm at 0x0207B888, 0x24 bytes
; calls: GfxMem_020034B0, Irq_02003540, Vram_0200361C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207B888 38402de9
	mov      r5, r0                   ; 0207B88C 0050a0e1
	mov      r4, r2                   ; 0207B890 0240a0e1
	bl       GfxMem_020034B0          ; 0207B894 051ffeeb
	mov      r0, r5                   ; 0207B898 0500a0e1
	mov      r1, r4                   ; 0207B89C 0410a0e1
	bl       Irq_02003540             ; 0207B8A0 261ffeeb
	bl       Vram_0200361C            ; 0207B8A4 5c1ffeeb
	pop      {r3, r4, r5, pc}         ; 0207B8A8 3880bde8


Sub_0207B8AC::
; General logic (not yet identified)
; arm at 0x0207B8AC, 0x24 bytes
; calls: GfxMem_020034B0, Irq_020035AC, Vram_0200361C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207B8AC 38402de9
	mov      r5, r0                   ; 0207B8B0 0050a0e1
	mov      r4, r2                   ; 0207B8B4 0240a0e1
	bl       GfxMem_020034B0          ; 0207B8B8 fc1efeeb
	mov      r0, r5                   ; 0207B8BC 0500a0e1
	mov      r1, r4                   ; 0207B8C0 0410a0e1
	bl       Irq_020035AC             ; 0207B8C4 381ffeeb
	bl       Vram_0200361C            ; 0207B8C8 531ffeeb
	pop      {r3, r4, r5, pc}         ; 0207B8CC 3880bde8


Thunk_0207B8D0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B8D0, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B8D0 00c09fe5
	bx       ip                       ; 0207B8D4 1cff2fe1
	; func pointer -> Display_02002AC0
	.word    0x02002AC0          ; 0207B8D8


Thunk_0207B8DC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B8DC, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B8DC 00c09fe5
	bx       ip                       ; 0207B8E0 1cff2fe1
	; func pointer -> Display_02002BA0
	.word    0x02002BA0          ; 0207B8E4


Thunk_0207B8E8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B8E8, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B8E8 00c09fe5
	bx       ip                       ; 0207B8EC 1cff2fe1
	; func pointer -> Display_02002C80
	.word    0x02002C80          ; 0207B8F0


Thunk_0207B8F4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B8F4, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B8F4 00c09fe5
	bx       ip                       ; 0207B8F8 1cff2fe1
	; func pointer -> Display_02002D60
	.word    0x02002D60          ; 0207B8FC


Thunk_0207B900::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B900, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B900 00c09fe5
	bx       ip                       ; 0207B904 1cff2fe1
	; func pointer -> Display_02002740
	.word    0x02002740          ; 0207B908


Thunk_0207B90C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B90C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B90C 00c09fe5
	bx       ip                       ; 0207B910 1cff2fe1
	; func pointer -> Display_02002820
	.word    0x02002820          ; 0207B914


Thunk_0207B918::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B918, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B918 00c09fe5
	bx       ip                       ; 0207B91C 1cff2fe1
	; func pointer -> Display_02002900
	.word    0x02002900          ; 0207B920


Thunk_0207B924::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B924, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B924 00c09fe5
	bx       ip                       ; 0207B928 1cff2fe1
	; func pointer -> Display_020029E0
	.word    0x020029E0          ; 0207B92C


Thunk_0207B930::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B930, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B930 00c09fe5
	bx       ip                       ; 0207B934 1cff2fe1
	; func pointer -> Display_02002900
	.word    0x02002900          ; 0207B938


Thunk_0207B93C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B93C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B93C 00c09fe5
	bx       ip                       ; 0207B940 1cff2fe1
	; func pointer -> Display_020029E0
	.word    0x020029E0          ; 0207B944


Thunk_0207B948::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B948, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B948 00c09fe5
	bx       ip                       ; 0207B94C 1cff2fe1
	; func pointer -> Sub_02002500
	.word    0x02002500          ; 0207B950


Thunk_0207B954::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B954, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B954 00c09fe5
	bx       ip                       ; 0207B958 1cff2fe1
	; func pointer -> SoftSub_02002440
	.word    0x02002440          ; 0207B95C


Sub_0207B960::
; General logic (not yet identified)
; arm at 0x0207B960, 0x2C bytes
; calls: GfxMem_02002F80, Irq_02002FC8, Display_02003038
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207B960 70402de9
	mov      r6, r0                   ; 0207B964 0060a0e1
	mov      r5, r1                   ; 0207B968 0150a0e1
	mov      r4, r2                   ; 0207B96C 0240a0e1
	bl       GfxMem_02002F80          ; 0207B970 821dfeeb
	mov      r0, r6                   ; 0207B974 0600a0e1
	mov      r1, r5                   ; 0207B978 0510a0e1
	mov      r2, r4                   ; 0207B97C 0420a0e1
	bl       Irq_02002FC8             ; 0207B980 901dfeeb
	bl       Display_02003038         ; 0207B984 ab1dfeeb
	pop      {r4, r5, r6, pc}         ; 0207B988 7080bde8


Sub_0207B98C::
; General logic (not yet identified)
; arm at 0x0207B98C, 0x2C bytes
; calls: GfxMem_02002E40, Irq_02002ECC, Display_02002F40
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207B98C 70402de9
	mov      r6, r0                   ; 0207B990 0060a0e1
	mov      r5, r1                   ; 0207B994 0150a0e1
	mov      r4, r2                   ; 0207B998 0240a0e1
	bl       GfxMem_02002E40          ; 0207B99C 271dfeeb
	mov      r0, r6                   ; 0207B9A0 0600a0e1
	mov      r1, r5                   ; 0207B9A4 0510a0e1
	mov      r2, r4                   ; 0207B9A8 0420a0e1
	bl       Irq_02002ECC             ; 0207B9AC 461dfeeb
	bl       Display_02002F40         ; 0207B9B0 621dfeeb
	pop      {r4, r5, r6, pc}         ; 0207B9B4 7080bde8


Thunk_0207B9B8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B9B8, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B9B8 00c09fe5
	bx       ip                       ; 0207B9BC 1cff2fe1
	; func pointer -> Sub_020025B8
	.word    0x020025B8          ; 0207B9C0


Thunk_0207B9C4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B9C4, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B9C4 00c09fe5
	bx       ip                       ; 0207B9C8 1cff2fe1
	; func pointer -> Sub_02002678
	.word    0x02002678          ; 0207B9CC


Thunk_0207B9D0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B9D0, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B9D0 00c09fe5
	bx       ip                       ; 0207B9D4 1cff2fe1
	; func pointer -> Display_02002B30
	.word    0x02002B30          ; 0207B9D8


Thunk_0207B9DC::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B9DC, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B9DC 00c09fe5
	bx       ip                       ; 0207B9E0 1cff2fe1
	; func pointer -> Display_02002C10
	.word    0x02002C10          ; 0207B9E4


Thunk_0207B9E8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B9E8, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B9E8 00c09fe5
	bx       ip                       ; 0207B9EC 1cff2fe1
	; func pointer -> Display_02002CF0
	.word    0x02002CF0          ; 0207B9F0


Thunk_0207B9F4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207B9F4, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207B9F4 00c09fe5
	bx       ip                       ; 0207B9F8 1cff2fe1
	; func pointer -> Display_02002DD0
	.word    0x02002DD0          ; 0207B9FC


Thunk_0207BA00::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207BA00, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207BA00 00c09fe5
	bx       ip                       ; 0207BA04 1cff2fe1
	; func pointer -> Display_020027B0
	.word    0x020027B0          ; 0207BA08


Thunk_0207BA0C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207BA0C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207BA0C 00c09fe5
	bx       ip                       ; 0207BA10 1cff2fe1
	; func pointer -> Display_02002890
	.word    0x02002890          ; 0207BA14


Thunk_0207BA18::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207BA18, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207BA18 00c09fe5
	bx       ip                       ; 0207BA1C 1cff2fe1
	; func pointer -> Display_02002970
	.word    0x02002970          ; 0207BA20


Thunk_0207BA24::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207BA24, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207BA24 00c09fe5
	bx       ip                       ; 0207BA28 1cff2fe1
	; func pointer -> Display_02002A50
	.word    0x02002A50          ; 0207BA2C


Thunk_0207BA30::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207BA30, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207BA30 00c09fe5
	bx       ip                       ; 0207BA34 1cff2fe1
	; func pointer -> Display_02002970
	.word    0x02002970          ; 0207BA38


Thunk_0207BA3C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207BA3C, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207BA3C 00c09fe5
	bx       ip                       ; 0207BA40 1cff2fe1
	; func pointer -> Display_02002A50
	.word    0x02002A50          ; 0207BA44


Thunk_0207BA48::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207BA48, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207BA48 00c09fe5
	bx       ip                       ; 0207BA4C 1cff2fe1
	; func pointer -> Sub_0200255C
	.word    0x0200255C          ; 0207BA50


Thunk_0207BA54::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207BA54, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207BA54 00c09fe5
	bx       ip                       ; 0207BA58 1cff2fe1
	; func pointer -> SoftSub_020024A4
	.word    0x020024A4          ; 0207BA5C


Display_0207BA60::
; General logic (not yet identified)
; arm at 0x0207BA60, 0x2C bytes, class: display
; calls: Display_0200312C, Irq_02003144, Display_020031AC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207BA60 70402de9
	mov      r6, r0                   ; 0207BA64 0060a0e1
	mov      r5, r1                   ; 0207BA68 0150a0e1
	mov      r4, r2                   ; 0207BA6C 0240a0e1
	bl       Display_0200312C         ; 0207BA70 ad1dfeeb
	mov      r0, r6                   ; 0207BA74 0600a0e1
	mov      r1, r5                   ; 0207BA78 0510a0e1
	mov      r2, r4                   ; 0207BA7C 0420a0e1
	bl       Irq_02003144             ; 0207BA80 af1dfeeb
	bl       Display_020031AC         ; 0207BA84 c81dfeeb
	pop      {r4, r5, r6, pc}         ; 0207BA88 7080bde8


Display_0207BA8C::
; General logic (not yet identified)
; arm at 0x0207BA8C, 0x2C bytes, class: display
; calls: Display_02003074, Irq_0200308C, Display_020030F4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207BA8C 70402de9
	mov      r6, r0                   ; 0207BA90 0060a0e1
	mov      r5, r1                   ; 0207BA94 0150a0e1
	mov      r4, r2                   ; 0207BA98 0240a0e1
	bl       Display_02003074         ; 0207BA9C 741dfeeb
	mov      r0, r6                   ; 0207BAA0 0600a0e1
	mov      r1, r5                   ; 0207BAA4 0510a0e1
	mov      r2, r4                   ; 0207BAA8 0420a0e1
	bl       Irq_0200308C             ; 0207BAAC 761dfeeb
	bl       Display_020030F4         ; 0207BAB0 8f1dfeeb
	pop      {r4, r5, r6, pc}         ; 0207BAB4 7080bde8


Thunk_0207BAB8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207BAB8, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207BAB8 00c09fe5
	bx       ip                       ; 0207BABC 1cff2fe1
	; func pointer -> Sub_0200261C
	.word    0x0200261C          ; 0207BAC0


Thunk_0207BAC4::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207BAC4, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0207BAC4 00c09fe5
	bx       ip                       ; 0207BAC8 1cff2fe1
	; func pointer -> Sub_020026DC
	.word    0x020026DC          ; 0207BACC

