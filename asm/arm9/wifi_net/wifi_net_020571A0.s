; wifi_net/wifi_net_020571A0.s  0x020571A0-0x020575C0  (wifi_net)
; Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings). Categories are heuristic.

	.text


WifiNet_020571A0::
; General logic (not yet identified)
; arm at 0x020571A0, 0x40 bytes, class: wifi_net
; calls: Sub_02057EA8, Sub_02057E00, WifiNet_020571E0, WifiNet_020572D8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020571A0 10402de9
	bl       Sub_02057EA8             ; 020571A4 3f0300eb
	mov      r4, r0                   ; 020571A8 0040a0e1
	mov      r0, #0x10                ; 020571AC 1000a0e3
	bl       Sub_02057E00             ; 020571B0 120300eb
	cmp      r4, #7                   ; 020571B4 070054e3
	beq      .loc_020571C8            ; 020571B8 0200000a
	cmp      r4, #8                   ; 020571BC 080054e3
	beq      .loc_020571D0            ; 020571C0 0200000a
	b        .loc_020571D8            ; 020571C4 030000ea
.loc_020571C8:
	bl       WifiNet_020571E0         ; 020571C8 040000eb
	b        .loc_020571D4            ; 020571CC 000000ea
.loc_020571D0:
	bl       WifiNet_020572D8         ; 020571D0 400000eb
.loc_020571D4:
	mov      r4, r0                   ; 020571D4 0040a0e1
.loc_020571D8:
	mov      r0, r4                   ; 020571D8 0400a0e1
	pop      {r4, pc}                 ; 020571DC 1080bde8


WifiNet_020571E0::
; Uses multiply instructions
; arm at 0x020571E0, 0xF8 bytes, class: wifi_net
; calls: WifiNet_02057430, MiCpuFill8, Sub_020575F8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020571E0 38402de9
	mov      r5, r0                   ; 020571E4 0050a0e1
	ldrb     r2, [r5, #0xd13]         ; 020571E8 132dd5e5
	add      r3, r5, #0x470           ; 020571EC 473e85e2
	mov      r1, #0xc0                ; 020571F0 c010a0e3
	mla      r4, r2, r1, r3           ; 020571F4 923124e0
	bl       WifiNet_02057430         ; 020571F8 8c0000eb
	add      r1, r5, #0xb8            ; 020571FC b81085e2
	strb     r0, [r5, #0xd0d]         ; 02057200 0d0dc5e5
	add      r0, r1, #0xc00           ; 02057204 030b81e2
	mov      r1, #0                   ; 02057208 0010a0e3
	mov      r2, #0x52                ; 0205720C 5220a0e3
	bl       MiCpuFill8               ; 02057210 5cc3feeb
	add      r2, r5, #0xb8            ; 02057214 b82085e2
	ldrb     r1, [r5, #0xd0d]         ; 02057218 0d1dd5e5
	mov      r0, r5                   ; 0205721C 0500a0e1
	add      r2, r2, #0xc00           ; 02057220 032b82e2
	bl       Sub_020575F8             ; 02057224 f30000eb
	cmp      r0, #0                   ; 02057228 000050e3
	ldrb     r0, [r5, #0xd0b]         ; 0205722C 0b0dd5e5
	bic      r0, r0, #0xc             ; 02057230 0c00c0e3
	beq      .loc_02057294            ; 02057234 1600000a
	orr      r0, r0, #4               ; 02057238 040080e3
	strb     r0, [r5, #0xd0b]         ; 0205723C 0b0dc5e5
	ldrh     r0, [r4, #0x2c]          ; 02057240 bc02d4e1
	asr      r0, r0, #4               ; 02057244 4002a0e1
	tst      r0, #1                   ; 02057248 010010e3
	bne      .loc_02057268            ; 0205724C 0500001a
	ldrb     r1, [r5, #0xd13]         ; 02057250 131dd5e5
	mov      r2, #3                   ; 02057254 0320a0e3
	mov      r0, #9                   ; 02057258 0900a0e3
	add      r1, r5, r1, lsl #2       ; 0205725C 011185e0
	strb     r2, [r1, #0x444]         ; 02057260 4424c1e5
	pop      {r3, r4, r5, pc}         ; 02057264 3880bde8
.loc_02057268:
	ldrb     r0, [r5, #0xd0d]         ; 02057268 0d0dd5e5
	cmp      r0, #6                   ; 0205726C 060050e3
	ldrbeq   r0, [r4, #0x15]          ; 02057270 1500d405
	cmpeq    r0, #0                   ; 02057274 00005003
	bne      .loc_020572C4            ; 02057278 1100001a
	ldrb     r1, [r5, #0xd13]         ; 0205727C 131dd5e5
	mov      r2, #3                   ; 02057280 0320a0e3
	mov      r0, #9                   ; 02057284 0900a0e3
	add      r1, r5, r1, lsl #2       ; 02057288 011185e0
	strb     r2, [r1, #0x444]         ; 0205728C 4424c1e5
	pop      {r3, r4, r5, pc}         ; 02057290 3880bde8
.loc_02057294:
	strb     r0, [r5, #0xd0b]         ; 02057294 0b0dc5e5
	ldrh     r0, [r4, #0x2c]          ; 02057298 bc02d4e1
	asr      r0, r0, #4               ; 0205729C 4002a0e1
	and      r0, r0, #1               ; 020572A0 010000e2
	cmp      r0, #1                   ; 020572A4 010050e3
	bne      .loc_020572C4            ; 020572A8 0500001a
	ldrb     r1, [r5, #0xd13]         ; 020572AC 131dd5e5
	mov      r2, #3                   ; 020572B0 0320a0e3
	mov      r0, #9                   ; 020572B4 0900a0e3
	add      r1, r5, r1, lsl #2       ; 020572B8 011185e0
	strb     r2, [r1, #0x444]         ; 020572BC 4424c1e5
	pop      {r3, r4, r5, pc}         ; 020572C0 3880bde8
.loc_020572C4:
	mov      r0, #0                   ; 020572C4 0000a0e3
	strb     r0, [r5, #0xd15]         ; 020572C8 150dc5e5
	strb     r0, [r5, #0xd14]         ; 020572CC 140dc5e5
	mov      r0, #8                   ; 020572D0 0800a0e3
	pop      {r3, r4, r5, pc}         ; 020572D4 3880bde8


WifiNet_020572D8::
; Uses multiply instructions
; arm at 0x020572D8, 0x158 bytes, class: wifi_net
; calls: Sub_0204E570, Sub_020575C0, Sub_020575DC, Timer_0204E1E0, OsGetTick, Sub_02057EC8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020572D8 f0412de9
	mov      r8, r0                   ; 020572DC 0080a0e1
	mov      r4, #0                   ; 020572E0 0040a0e3
	bl       Sub_0204E570             ; 020572E4 a1dcffeb
	ldrb     r2, [r8, #0xd13]         ; 020572E8 132dd8e5
	mov      r1, #0xc0                ; 020572EC c010a0e3
	cmp      r0, #3                   ; 020572F0 030050e3
	add      r6, r8, #0x470           ; 020572F4 476e88e2
	smulbb   r5, r2, r1               ; 020572F8 820165e1
	bne      .loc_020573DC            ; 020572FC 3600001a
	mov      r0, r8                   ; 02057300 0800a0e1
	bl       Sub_020575C0             ; 02057304 ad0000eb
	ldrb     r1, [r8, #0xd15]         ; 02057308 151dd8e5
	mov      r7, r0                   ; 0205730C 0070a0e1
	add      r0, r1, #1               ; 02057310 010081e2
	and      r1, r0, #0xff            ; 02057314 ff1000e2
	strb     r0, [r8, #0xd15]         ; 02057318 150dc8e5
	cmp      r1, #3                   ; 0205731C 030051e3
	bls      .loc_02057340            ; 02057320 0600009a
	ldrb     r0, [r8, #0xd13]         ; 02057324 130dd8e5
	strb     r4, [r8, #0xd15]         ; 02057328 154dc8e5
	mov      r1, #1                   ; 0205732C 0110a0e3
	add      r0, r8, r0, lsl #2       ; 02057330 000188e0
	strb     r1, [r0, #0x444]         ; 02057334 4414c0e5
	mov      r0, #9                   ; 02057338 0900a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0205733C f081bde8
.loc_02057340:
	cmp      r1, #1                   ; 02057340 010051e3
	beq      .loc_020573B8            ; 02057344 1b00000a
	ldrb     r0, [r8, #0xd14]         ; 02057348 140dd8e5
	cmp      r0, #1                   ; 0205734C 010050e3
	ldrbeq   r0, [r8, #0xd0b]         ; 02057350 0b0dd805
	biceq    r0, r0, #0xc             ; 02057354 0c00c003
	strbeq   r0, [r8, #0xd0b]         ; 02057358 0b0dc805
	beq      .loc_020573B8            ; 0205735C 1500000a
	cmp      r0, #2                   ; 02057360 020050e3
	bne      .loc_02057384            ; 02057364 0600001a
	ldrb     r0, [r8, #0xd13]         ; 02057368 130dd8e5
	strb     r4, [r8, #0xd15]         ; 0205736C 154dc8e5
	mov      r1, #3                   ; 02057370 0310a0e3
	add      r0, r8, r0, lsl #2       ; 02057374 000188e0
	strb     r1, [r0, #0x444]         ; 02057378 4414c0e5
	mov      r0, #9                   ; 0205737C 0900a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02057380 f081bde8
.loc_02057384:
	cmp      r0, #3                   ; 02057384 030050e3
	bne      .loc_020573A8            ; 02057388 0600001a
	ldrb     r0, [r8, #0xd13]         ; 0205738C 130dd8e5
	strb     r4, [r8, #0xd15]         ; 02057390 154dc8e5
	mov      r1, #4                   ; 02057394 0410a0e3
	add      r0, r8, r0, lsl #2       ; 02057398 000188e0
	strb     r1, [r0, #0x444]         ; 0205739C 4414c0e5
	mov      r0, #9                   ; 020573A0 0900a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020573A4 f081bde8
.loc_020573A8:
	cmp      r1, #3                   ; 020573A8 030051e3
	ldrbeq   r0, [r8, #0xd0b]         ; 020573AC 0b0dd805
	biceq    r0, r0, #0xc             ; 020573B0 0c00c003
	strbeq   r0, [r8, #0xd0b]         ; 020573B4 0b0dc805
.loc_020573B8:
	mov      r0, r8                   ; 020573B8 0800a0e1
	bl       Sub_020575DC             ; 020573BC 860000eb
	mov      r2, r0                   ; 020573C0 0020a0e1
	add      r1, r8, #0xb8            ; 020573C4 b81088e2
	add      r0, r6, r5               ; 020573C8 050086e0
	add      r1, r1, #0xc00           ; 020573CC 031b81e2
	orr      r2, r7, r2               ; 020573D0 022087e1
	bl       Timer_0204E1E0           ; 020573D4 81dbffeb
	b        .loc_02057428            ; 020573D8 120000ea
.loc_020573DC:
	cmp      r0, #9                   ; 020573DC 090050e3
	bne      .loc_020573FC            ; 020573E0 0500001a
	strb     r4, [r8, #0xd15]         ; 020573E4 154dc8e5
	bl       OsGetTick                ; 020573E8 93bdfeeb
	str      r0, [r8, #0xcb0]         ; 020573EC b00c88e5
	str      r1, [r8, #0xcb4]         ; 020573F0 b41c88e5
	mov      r0, #0xa                 ; 020573F4 0a00a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020573F8 f081bde8
.loc_020573FC:
	cmp      r0, #0xb                 ; 020573FC 0b0050e3
	bne      .loc_02057414            ; 02057400 0300001a
	mov      r0, r4                   ; 02057404 0400a0e1
	bl       Sub_02057EC8             ; 02057408 ae0200eb
	mov      r0, #0x11                ; 0205740C 1100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02057410 f081bde8
.loc_02057414:
	ble      .loc_02057428            ; 02057414 030000da
	mov      r0, #4                   ; 02057418 0400a0e3
	bl       Sub_02057EC8             ; 0205741C a90200eb
	mov      r0, #0x11                ; 02057420 1100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02057424 f081bde8
.loc_02057428:
	mov      r0, #8                   ; 02057428 0800a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0205742C f081bde8


WifiNet_02057430::
; Uses multiply instructions
; Contains a loop
; arm at 0x02057430, 0x190 bytes, class: wifi_net
; calls: Sub_02058B4C, WifiNet_020569B8, Sub_02058AF8, Strlen_0201EC70
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02057430 f04f2de9
	sub      sp, sp, #0xc             ; 02057434 0cd04de2
	mov      sl, r0                   ; 02057438 00a0a0e1
	ldrb     r1, [sl, #0xd13]         ; 0205743C 131ddae5
	mov      sb, #0                   ; 02057440 0090a0e3
	add      r2, sl, #0x470           ; 02057444 472e8ae2
	mov      r0, #0xc0                ; 02057448 c000a0e3
	str      sb, [sp, #4]             ; 0205744C 04908de5
	mla      r5, r1, r0, r2           ; 02057450 912025e0
	bl       Sub_02058B4C             ; 02057454 bc0500eb
	ldrb     r1, [sl, #0xd0c]         ; 02057458 0c1ddae5
	mov      r8, r0                   ; 0205745C 0080a0e1
	lsl      r0, r1, #0x19            ; 02057460 810ca0e1
	lsrs     r0, r0, #0x1f            ; 02057464 a00fb0e1
	bne      .loc_0205754C            ; 02057468 3700001a
	ldrh     r0, [r5, #0xa]           ; 0205746C ba00d5e1
	cmp      r0, #0x20                ; 02057470 200050e3
	bne      .loc_02057494            ; 02057474 0600001a
	mov      r0, r5                   ; 02057478 0500a0e1
	bl       WifiNet_020569B8         ; 0205747C 4dfdffeb
	cmp      r0, #0                   ; 02057480 000050e3
	str      r0, [sp, #4]             ; 02057484 04008de5
	addgt    sb, sb, #1               ; 02057488 019089c2
	strle    sb, [sp, #4]             ; 0205748C 04908dd5
	b        .loc_020574B4            ; 02057490 070000ea
.loc_02057494:
	cmp      r0, #8                   ; 02057494 080050e3
	bne      .loc_020574B4            ; 02057498 0500001a
	mov      r0, r5                   ; 0205749C 0500a0e1
	bl       Sub_02058AF8             ; 020574A0 940500eb
	cmp      r0, #0                   ; 020574A4 000050e3
	str      r0, [sp, #4]             ; 020574A8 04008de5
	addne    sb, sb, #1               ; 020574AC 01908912
	streq    sb, [sp, #4]             ; 020574B0 04908d05
.loc_020574B4:
	cmp      r8, #0                   ; 020574B4 000058e3
	mov      r6, #0                   ; 020574B8 0060a0e3
	ble      .loc_020575B0            ; 020574BC 3b0000da
	add      r0, sl, #0x304           ; 020574C0 c10f8ae2
	add      r4, sl, #0x300           ; 020574C4 034c8ae2
	add      fp, sl, #0x10c           ; 020574C8 43bf8ae2
	str      r0, [sp, #8]             ; 020574CC 08008de5
.loc_020574D0:
	mov      r0, #0x24                ; 020574D0 2400a0e3
	mul      r7, r6, r0               ; 020574D4 960007e0
	add      r0, sl, r7               ; 020574D8 07008ae0
	str      r0, [sp]                 ; 020574DC 00008de5
	ldrh     r2, [r5, #0xa]           ; 020574E0 ba20d5e1
	ldrb     r0, [r0, #0x303]         ; 020574E4 0303d0e5
	cmp      r2, r0                   ; 020574E8 000052e1
	bne      .loc_0205753C            ; 020574EC 1200001a
	ldr      r1, [sp, #8]             ; 020574F0 08109de5
	add      r0, r5, #0xc             ; 020574F4 0c0085e2
	add      r1, r1, r7               ; 020574F8 071081e0
	bl       Strlen_0201EC70          ; 020574FC db1dffeb
	cmp      r0, #0                   ; 02057500 000050e3
	bne      .loc_0205753C            ; 02057504 0c00001a
	cmp      sb, #0                   ; 02057508 000059e3
	ldreq    r0, [sp]                 ; 0205750C 00009d05
	ldrbeq   r0, [r0, #0x301]         ; 02057510 0103d005
	streq    r0, [sp, #4]             ; 02057514 04008d05
	beq      .loc_02057538            ; 02057518 0600000a
	ldrb     r0, [r4, r7]             ; 0205751C 0700d4e7
	bic      r0, r0, #0xf0            ; 02057520 f000c0e3
	orr      r0, r0, #0x10            ; 02057524 100080e3
	strb     r0, [r4, r7]             ; 02057528 0700c4e7
	ldrb     r0, [fp, #0xc00]         ; 0205752C 000cdbe5
	orr      r0, r0, #0x40            ; 02057530 400080e3
	strb     r0, [fp, #0xc00]         ; 02057534 000ccbe5
.loc_02057538:
	add      sb, sb, #1               ; 02057538 019089e2
.loc_0205753C:
	add      r6, r6, #1               ; 0205753C 016086e2
	cmp      r6, r8                   ; 02057540 080056e1
	blt      .loc_020574D0            ; 02057544 e1ffffba
	b        .loc_020575B0            ; 02057548 180000ea
.loc_0205754C:
	mov      r5, sb                   ; 0205754C 0950a0e1
	cmp      r8, #0                   ; 02057550 000058e3
	ble      .loc_020575A0            ; 02057554 110000da
	add      r3, sl, #0x300           ; 02057558 033c8ae2
	mov      r1, #0x24                ; 0205755C 2410a0e3
.loc_02057560:
	mul      r4, sb, r1               ; 02057560 990104e0
	ldrb     r0, [r3, r4]             ; 02057564 0400d3e7
	lsl      r2, r0, #0x18            ; 02057568 002ca0e1
	lsr      r2, r2, #0x1c            ; 0205756C 222ea0e1
	cmp      r2, #1                   ; 02057570 010052e3
	bne      .loc_02057594            ; 02057574 0600001a
	cmp      r5, #0                   ; 02057578 000055e3
	biceq    r0, r0, #0xf0            ; 0205757C f000c003
	strbeq   r0, [r3, r4]             ; 02057580 0400c307
	addeq    r0, sl, r4               ; 02057584 04008a00
	ldrbeq   r0, [r0, #0x301]         ; 02057588 0103d005
	add      r5, r5, #1               ; 0205758C 015085e2
	streq    r0, [sp, #4]             ; 02057590 04008d05
.loc_02057594:
	add      sb, sb, #1               ; 02057594 019089e2
	cmp      sb, r8                   ; 02057598 080059e1
	blt      .loc_02057560            ; 0205759C efffffba
.loc_020575A0:
	cmp      r5, #1                   ; 020575A0 010055e3
	ldrbeq   r0, [sl, #0xd0c]         ; 020575A4 0c0dda05
	biceq    r0, r0, #0x40            ; 020575A8 4000c003
	strbeq   r0, [sl, #0xd0c]         ; 020575AC 0c0dca05
.loc_020575B0:
	ldr      r0, [sp, #4]             ; 020575B0 04009de5
	and      r0, r0, #0xff            ; 020575B4 ff0000e2
	add      sp, sp, #0xc             ; 020575B8 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020575BC f08fbde8

