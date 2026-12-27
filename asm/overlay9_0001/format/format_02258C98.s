; format/format_02258C98.s  0x02258C98-0x0225D1E0  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_02258C98::
; Uses multiply instructions
; arm at 0x02258C98, 0xDC bytes, class: format
; calls: Format_022583FC, Format_02258D74, Format_02258478
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02258C98 38402de9
	sub      sp, sp, #8               ; 02258C9C 08d04de2
	add      r0, sp, #0               ; 02258CA0 00008de2
	bl       Sub_0200747C             ; 02258CA4 f4b9f6eb
	ldr      r2, [pc, #0xb8]          ; 02258CA8 b8209fe5
	ldrh     r0, [sp]                 ; 02258CAC b000dde1
	ldr      r3, [r2]                 ; 02258CB0 003092e5
	ldrh     r2, [sp, #2]             ; 02258CB4 b220dde1
	add      r0, r0, r3               ; 02258CB8 030080e0
	ldr      r1, [pc, #0xa8]          ; 02258CBC a8109fe5
	add      r2, r2, r0               ; 02258CC0 002082e0
	ldrh     r3, [sp, #4]             ; 02258CC4 b430dde1
	ldr      r0, [r1, #4]             ; 02258CC8 040091e5
	mov      r4, #0                   ; 02258CCC 0040a0e3
	add      r2, r3, r2               ; 02258CD0 022083e0
	str      r2, [r0, #0x58]          ; 02258CD4 582080e5
	ldr      r3, [r1, #4]             ; 02258CD8 043091e5
	ldr      r0, [pc, #0x8c]          ; 02258CDC 8c009fe5
	ldr      r2, [r3, #0x58]          ; 02258CE0 582093e5
	mul      r0, r2, r0               ; 02258CE4 920000e0
	add      r0, r0, #0x39            ; 02258CE8 390080e2
	add      r0, r0, #0x3000          ; 02258CEC 030a80e2
	str      r0, [r3, #0x58]          ; 02258CF0 580083e5
	ldr      r0, [r1, #4]             ; 02258CF4 040091e5
	mov      r2, #0x65                ; 02258CF8 6520a0e3
	strh     r4, [r0, #0x5c]          ; 02258CFC bc45c0e1
	ldr      r1, [r1, #4]             ; 02258D00 041091e5
	mov      r0, #3                   ; 02258D04 0300a0e3
	strh     r2, [r1, #0x5e]          ; 02258D08 be25c1e1
	bl       Format_022583FC          ; 02258D0C bafdffeb
	mov      r5, #1                   ; 02258D10 0150a0e3
	mov      r0, r5                   ; 02258D14 0500a0e1
	bl       Format_02258D74          ; 02258D18 150000eb
	cmp      r0, #0x18                ; 02258D1C 180050e3
	bne      .loc_02258D40            ; 02258D20 0600001a
	mov      r0, #0x18                ; 02258D24 1800a0e3
	bl       Format_02258478          ; 02258D28 d2fdffeb
	mov      r0, #9                   ; 02258D2C 0900a0e3
	bl       Format_022583FC          ; 02258D30 b1fdffeb
	add      sp, sp, #8               ; 02258D34 08d08de2
	mov      r0, r4                   ; 02258D38 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02258D3C 3880bde8
.loc_02258D40:
	cmp      r0, #2                   ; 02258D40 020050e3
	addeq    sp, sp, #8               ; 02258D44 08d08d02
	moveq    r0, r5                   ; 02258D48 0500a001
	popeq    {r3, r4, r5, pc}         ; 02258D4C 3880bd08
	bl       Format_02258478          ; 02258D50 c8fdffeb
	mov      r0, #9                   ; 02258D54 0900a0e3
	bl       Format_022583FC          ; 02258D58 a7fdffeb
	mov      r0, r4                   ; 02258D5C 0400a0e1
	add      sp, sp, #8               ; 02258D60 08d08de2
	pop      {r3, r4, r5, pc}         ; 02258D64 3880bde8
	.word    0x02FFFC3C          ; 02258D68
	.word    0x02264060          ; 02258D6C
	.word    0x00010DCD          ; 02258D70


Format_02258D74::
; Contains a loop
; arm at 0x02258D74, 0xA0 bytes, class: format
; calls: Format_02258478, Format_022583FC, Format_02258EF4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02258D74 10402de9
	mov      r4, r0                   ; 02258D78 0040a0e1
	bl       CacheMpu_020120A0        ; 02258D7C c7e4f6eb
	cmp      r0, #0x8000              ; 02258D80 020950e3
	bne      .loc_02258DA4            ; 02258D84 0600001a
	mov      r4, #3                   ; 02258D88 0340a0e3
	mov      r0, r4                   ; 02258D8C 0400a0e1
	bl       Format_02258478          ; 02258D90 b8fdffeb
	mov      r0, #9                   ; 02258D94 0900a0e3
	bl       Format_022583FC          ; 02258D98 97fdffeb
	mov      r0, r4                   ; 02258D9C 0400a0e1
	pop      {r4, pc}                 ; 02258DA0 1080bde8
.loc_02258DA4:
	cmp      r0, #0                   ; 02258DA4 000050e3
	bne      .loc_02258DC4            ; 02258DA8 0500001a
	mov      r0, #0x16                ; 02258DAC 1600a0e3
	bl       Format_02258478          ; 02258DB0 b0fdffeb
	mov      r0, #9                   ; 02258DB4 0900a0e3
	bl       Format_022583FC          ; 02258DB8 8ffdffeb
	mov      r0, #0x18                ; 02258DBC 1800a0e3
	pop      {r4, pc}                 ; 02258DC0 1080bde8
.loc_02258DC4:
	sub      r1, r4, #1               ; 02258DC4 011044e2
	mov      r2, #1                   ; 02258DC8 0120a0e3
	tst      r0, r2, lsl r1           ; 02258DCC 120110e1
	bne      .loc_02258DF8            ; 02258DD0 0800001a
.loc_02258DD4:
	add      r1, r4, #1               ; 02258DD4 011084e2
	lsl      r1, r1, #0x10            ; 02258DD8 0118a0e1
	lsr      r4, r1, #0x10            ; 02258DDC 2148a0e1
	cmp      r4, #0x10                ; 02258DE0 100054e3
	movhi    r0, #0x18                ; 02258DE4 1800a083
	pophi    {r4, pc}                 ; 02258DE8 1080bd88
	sub      r1, r4, #1               ; 02258DEC 011044e2
	tst      r0, r2, lsl r1           ; 02258DF0 120110e1
	beq      .loc_02258DD4            ; 02258DF4 f6ffff0a
.loc_02258DF8:
	; func pointer
	ldr      r0, [pc, #0x10]          ; 02258DF8 10009fe5
	mov      r1, r4                   ; 02258DFC 0410a0e1
	bl       Format_02258EF4          ; 02258E00 3b0000eb
	lsl      r0, r0, #0x10            ; 02258E04 0008a0e1
	lsr      r0, r0, #0x10            ; 02258E08 2008a0e1
	pop      {r4, pc}                 ; 02258E0C 1080bde8
	; func pointer -> Format_02258E14
	.word    0x02258E14          ; 02258E10


Format_02258E14::
; References strings: "channel %d bratio = %x\n"
; arm at 0x02258E14, 0xE0 bytes, class: format
; calls: Format_02258478, Format_022583FC, Format_02258D74
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02258E14 10402de9
	mov      r4, r0                   ; 02258E18 0040a0e1
	ldrh     r0, [r4, #2]             ; 02258E1C b200d4e1
	cmp      r0, #0                   ; 02258E20 000050e3
	beq      .loc_02258E38            ; 02258E24 0300000a
	bl       Format_02258478          ; 02258E28 92fdffeb
	mov      r0, #9                   ; 02258E2C 0900a0e3
	bl       Format_022583FC          ; 02258E30 71fdffeb
	pop      {r4, pc}                 ; 02258E34 1080bde8
.loc_02258E38:
	ldr      r0, [pc, #0xac]          ; 02258E38 ac009fe5
	ldr      ip, [r0]                 ; 02258E3C 00c090e5
	cmp      ip, #0                   ; 02258E40 00005ce3
	beq      .loc_02258E5C            ; 02258E44 0400000a
	ldrh     r2, [r4, #8]             ; 02258E48 b820d4e1
	ldrh     r3, [r4, #0xa]           ; 02258E4C ba30d4e1
	; string "channel %d bratio = %x\n"
	ldr      r1, [pc, #0x98]          ; 02258E50 98109fe5
	mov      r0, #0x8000000           ; 02258E54 0203a0e3
	blx      ip                       ; 02258E58 3cff2fe1
.loc_02258E5C:
	ldr      r1, [pc, #0x88]          ; 02258E5C 88109fe5
	ldrh     ip, [r4, #0xa]           ; 02258E60 bac0d4e1
	ldr      r3, [r1, #4]             ; 02258E64 043091e5
	ldrh     r0, [r4, #8]             ; 02258E68 b800d4e1
	ldrh     r2, [r3, #0x5e]          ; 02258E6C be25d3e1
	cmp      r2, ip                   ; 02258E70 0c0052e1
	bls      .loc_02258E94            ; 02258E74 0600009a
	strh     ip, [r3, #0x5e]          ; 02258E78 bec5c3e1
	sub      r2, r0, #1               ; 02258E7C 012040e2
	mov      r3, #1                   ; 02258E80 0130a0e3
	lsl      r2, r3, r2               ; 02258E84 1322a0e1
	ldr      r1, [r1, #4]             ; 02258E88 041091e5
	strh     r2, [r1, #0x60]          ; 02258E8C b026c1e1
	b        .loc_02258EB4            ; 02258E90 070000ea
.loc_02258E94:
	bne      .loc_02258EB4            ; 02258E94 0600001a
	sub      r1, r0, #1               ; 02258E98 011040e2
	mov      r2, #1                   ; 02258E9C 0120a0e3
	lsl      r1, r2, r1               ; 02258EA0 1211a0e1
	ldrh     r2, [r3, #0x60]          ; 02258EA4 b026d3e1
	lsl      r1, r1, #0x10            ; 02258EA8 0118a0e1
	orr      r1, r2, r1, lsr #16      ; 02258EAC 211882e1
	strh     r1, [r3, #0x60]          ; 02258EB0 b016c3e1
.loc_02258EB4:
	add      r0, r0, #1               ; 02258EB4 010080e2
	lsl      r0, r0, #0x10            ; 02258EB8 0008a0e1
	lsr      r0, r0, #0x10            ; 02258EBC 2008a0e1
	bl       Format_02258D74          ; 02258EC0 abffffeb
	cmp      r0, #0x18                ; 02258EC4 180050e3
	bne      .loc_02258ED8            ; 02258EC8 0200001a
	mov      r0, #7                   ; 02258ECC 0700a0e3
	bl       Format_022583FC          ; 02258ED0 49fdffeb
	pop      {r4, pc}                 ; 02258ED4 1080bde8
.loc_02258ED8:
	cmp      r0, #2                   ; 02258ED8 020050e3
	popeq    {r4, pc}                 ; 02258EDC 1080bd08
	mov      r0, #9                   ; 02258EE0 0900a0e3
	bl       Format_022583FC          ; 02258EE4 44fdffeb
	pop      {r4, pc}                 ; 02258EE8 1080bde8
	.word    0x02264060          ; 02258EEC
	; ptr to string "channel %d bratio = %x\n"
	.word    0x022618D0          ; 02258EF0


Format_02258EF4::
; Leaf function (calls nothing)
; arm at 0x02258EF4, 0x20 bytes, class: format
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02258EF4 08402de9
	mov      r3, r1                   ; 02258EF8 0130a0e1
	mov      ip, #0x1e                ; 02258EFC 1ec0a0e3
	mov      r1, #3                   ; 02258F00 0310a0e3
	mov      r2, #0x11                ; 02258F04 1120a0e3
	str      ip, [sp]                 ; 02258F08 00c08de5
	bl       Sub_02013FEC             ; 02258F0C 36ecf6eb
	pop      {r3, pc}                 ; 02258F10 0880bde8


DwciMovWhDecideChannel::
; References strings: "decided channel = %d\n"
; arm at 0x02258F14, 0x74 bytes, class: format
; calls: Format_022583FC, DwciSub_02258F88
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02258F14 10402de9
	ldr      r0, [pc, #0x60]          ; 02258F18 60009fe5
	ldr      r0, [r0, #4]             ; 02258F1C 040090e5
	ldr      r0, [r0, #0x40]          ; 02258F20 400090e5
	cmp      r0, #7                   ; 02258F24 070050e3
	beq      .loc_02258F30            ; 02258F28 0000000a
	bl       CacheMpu_020076A4        ; 02258F2C dcb9f6eb
.loc_02258F30:
	mov      r0, #1                   ; 02258F30 0100a0e3
	bl       Format_022583FC          ; 02258F34 30fdffeb
	ldr      r4, [pc, #0x40]          ; 02258F38 40409fe5
	ldr      r0, [r4, #4]             ; 02258F3C 040094e5
	ldrh     r0, [r0, #0x60]          ; 02258F40 b006d0e1
	bl       DwciSub_02258F88         ; 02258F44 0f0000eb
	ldr      r1, [r4, #4]             ; 02258F48 041094e5
	strh     r0, [r1, #0x5c]          ; 02258F4C bc05c1e1
	ldr      r3, [r4]                 ; 02258F50 003094e5
	cmp      r3, #0                   ; 02258F54 000053e3
	beq      .loc_02258F70            ; 02258F58 0400000a
	ldr      r0, [r4, #4]             ; 02258F5C 040094e5
	; string "decided channel = %d\n"
	ldr      r1, [pc, #0x1c]          ; 02258F60 1c109fe5
	ldrh     r2, [r0, #0x5c]          ; 02258F64 bc25d0e1
	mov      r0, #0x8000000           ; 02258F68 0203a0e3
	blx      r3                       ; 02258F6C 33ff2fe1
.loc_02258F70:
	ldr      r0, [pc, #8]             ; 02258F70 08009fe5
	ldr      r0, [r0, #4]             ; 02258F74 040090e5
	ldrh     r0, [r0, #0x5c]          ; 02258F78 bc05d0e1
	pop      {r4, pc}                 ; 02258F7C 1080bde8
	.word    0x02264060          ; 02258F80
	; ptr to string "decided channel = %d\n"
	.word    0x022618E8          ; 02258F84


DwciSub_02258F88::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02258F88, 0xE4 bytes, class: format
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02258F88 10402de9
	mov      r3, #0                   ; 02258F8C 0030a0e3
	mov      r1, r3                   ; 02258F90 0310a0e1
	mov      ip, r3                   ; 02258F94 03c0a0e1
	mov      r4, #1                   ; 02258F98 0140a0e3
.loc_02258F9C:
	tst      r0, r4, lsl ip           ; 02258F9C 140c10e1
	beq      .loc_02258FBC            ; 02258FA0 0500000a
	add      r3, ip, #1               ; 02258FA4 01308ce2
	add      r2, r1, #1               ; 02258FA8 012081e2
	lsl      r1, r3, #0x10            ; 02258FAC 0318a0e1
	lsl      r2, r2, #0x10            ; 02258FB0 0228a0e1
	asr      r3, r1, #0x10            ; 02258FB4 4138a0e1
	lsr      r1, r2, #0x10            ; 02258FB8 2218a0e1
.loc_02258FBC:
	add      r2, ip, #1               ; 02258FBC 01208ce2
	lsl      r2, r2, #0x10            ; 02258FC0 0228a0e1
	asr      ip, r2, #0x10            ; 02258FC4 42c8a0e1
	cmp      ip, #0x10                ; 02258FC8 10005ce3
	blt      .loc_02258F9C            ; 02258FCC f2ffffba
	cmp      r1, #1                   ; 02258FD0 010051e3
	movls    r0, r3                   ; 02258FD4 0300a091
	popls    {r4, pc}                 ; 02258FD8 1080bd98
	ldr      ip, [pc, #0x80]          ; 02258FDC 80c09fe5
	ldr      r3, [pc, #0x80]          ; 02258FE0 80309fe5
	ldr      r4, [ip, #4]             ; 02258FE4 04409ce5
	mov      r2, #0                   ; 02258FE8 0020a0e3
	ldr      lr, [r4, #0x58]          ; 02258FEC 58e094e5
	mul      r3, lr, r3               ; 02258FF0 9e0303e0
	add      r3, r3, #0x39            ; 02258FF4 393083e2
	add      r3, r3, #0x3000          ; 02258FF8 033a83e2
	str      r3, [r4, #0x58]          ; 02258FFC 583084e5
	ldr      r3, [ip, #4]             ; 02259000 04309ce5
	ldr      r3, [r3, #0x58]          ; 02259004 583093e5
	and      r3, r3, #0xff            ; 02259008 ff3003e2
	mul      r3, r1, r3               ; 0225900C 910303e0
	lsl      r1, r3, #8               ; 02259010 0314a0e1
	lsr      r3, r1, #0x10            ; 02259014 2138a0e1
.loc_02259018:
	tst      r0, #1                   ; 02259018 010010e3
	beq      .loc_02259040            ; 0225901C 0700000a
	cmp      r3, #0                   ; 02259020 000053e3
	addeq    r0, r2, #1               ; 02259024 01008202
	lsleq    r0, r0, #0x10            ; 02259028 0008a001
	asreq    r0, r0, #0x10            ; 0225902C 4008a001
	popeq    {r4, pc}                 ; 02259030 1080bd08
	sub      r1, r3, #1               ; 02259034 011043e2
	lsl      r1, r1, #0x10            ; 02259038 0118a0e1
	lsr      r3, r1, #0x10            ; 0225903C 2138a0e1
.loc_02259040:
	add      r1, r2, #1               ; 02259040 011082e2
	lsl      r1, r1, #0x10            ; 02259044 0118a0e1
	lsl      r0, r0, #0xf             ; 02259048 8007a0e1
	asr      r2, r1, #0x10            ; 0225904C 4128a0e1
	cmp      r2, #0x10                ; 02259050 100052e3
	lsr      r0, r0, #0x10            ; 02259054 2008a0e1
	blt      .loc_02259018            ; 02259058 eeffffba
	mov      r0, #0                   ; 0225905C 0000a0e3
	pop      {r4, pc}                 ; 02259060 1080bde8
	.word    0x02264060          ; 02259064
	.word    0x00010DCD          ; 02259068


Format_0225906C::
; General logic (not yet identified)
; arm at 0x0225906C, 0x78 bytes, class: format
; calls: Format_02259104
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225906C 38402de9
	ldr      r1, [pc, #0x68]          ; 02259070 68109fe5
	mov      r5, #0                   ; 02259074 0050a0e3
	ldr      r0, [r1, #4]             ; 02259078 040091e5
	mov      r4, #1                   ; 0225907C 0140a0e3
	add      r0, r0, #0x1000          ; 02259080 010a80e2
	str      r5, [r0, #0x2a4]         ; 02259084 a45280e5
	ldr      r0, [r1, #4]             ; 02259088 040091e5
	add      r0, r0, #0x1000          ; 0225908C 010a80e2
	str      r5, [r0, #0x2a0]         ; 02259090 a05280e5
	ldr      r0, [r1, #4]             ; 02259094 040091e5
	str      r5, [r0, #0x48]          ; 02259098 485080e5
	ldr      r0, [r1, #4]             ; 0225909C 040091e5
	strh     r5, [r0, #0x50]          ; 022590A0 b055c0e1
	ldr      r0, [r1, #4]             ; 022590A4 040091e5
	strh     r4, [r0, #0x52]          ; 022590A8 b245c0e1
	ldr      r0, [r1, #4]             ; 022590AC 040091e5
	str      r5, [r0, #0x54]          ; 022590B0 545080e5
	ldr      r0, [r1, #4]             ; 022590B4 040091e5
	str      r5, [r0]                 ; 022590B8 005080e5
	ldr      r0, [r1, #4]             ; 022590BC 040091e5
	strh     r5, [r0, #4]             ; 022590C0 b450c0e1
	ldr      r0, [r1, #4]             ; 022590C4 040091e5
	str      r5, [r0, #0x4c]          ; 022590C8 4c5080e5
	bl       Format_02259104          ; 022590CC 0c0000eb
	cmp      r0, #0                   ; 022590D0 000050e3
	moveq    r0, r5                   ; 022590D4 0500a001
	movne    r0, r4                   ; 022590D8 0400a011
	pop      {r3, r4, r5, pc}         ; 022590DC 3880bde8
	.word    0x02264060          ; 022590E0


Format_022590E4::
; General logic (not yet identified)
; arm at 0x022590E4, 0x20 bytes, class: format
; calls: Format_022583FC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022590E4 08402de9
	ldrh     r0, [r0, #2]             ; 022590E8 b200d0e1
	cmp      r0, #8                   ; 022590EC 080050e3
	popne    {r3, pc}                 ; 022590F0 0880bd18
	mov      r0, #9                   ; 022590F4 0900a0e3
	bl       Format_022583FC          ; 022590F8 bffcffeb
	bl       CacheMpu_020076A4        ; 022590FC 68b9f6eb
	pop      {r3, pc}                 ; 02259100 0880bde8


Format_02259104::
; General logic (not yet identified)
; arm at 0x02259104, 0x4C bytes, class: format
; calls: Format_022583FC, Format_02258478
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02259104 08402de9
	mov      r0, #3                   ; 02259108 0300a0e3
	bl       Format_022583FC          ; 0225910C bafcffeb
	ldr      r0, [pc, #0x30]          ; 02259110 30009fe5
	; func pointer
	ldr      r1, [pc, #0x30]          ; 02259114 30109fe5
	ldr      r0, [r0, #4]             ; 02259118 040090e5
	mov      r2, #2                   ; 0225911C 0220a0e3
	add      r0, r0, #0x80            ; 02259120 800080e2
	bl       Thunk_02012594           ; 02259124 1ae5f6eb
	cmp      r0, #2                   ; 02259128 020050e3
	moveq    r0, #1                   ; 0225912C 0100a003
	popeq    {r3, pc}                 ; 02259130 0880bd08
	bl       Format_02258478          ; 02259134 cffcffeb
	mov      r0, #0xa                 ; 02259138 0a00a0e3
	bl       Format_022583FC          ; 0225913C aefcffeb
	mov      r0, #0                   ; 02259140 0000a0e3
	pop      {r3, pc}                 ; 02259144 0880bde8
	.word    0x02264060          ; 02259148
	; func pointer -> Format_02259150
	.word    0x02259150          ; 0225914C


Format_02259150::
; General logic (not yet identified)
; arm at 0x02259150, 0x50 bytes, class: format
; calls: Format_02258478, Format_022583FC
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02259150 08402de9
	ldrh     r0, [r0, #2]             ; 02259154 b200d0e1
	cmp      r0, #0                   ; 02259158 000050e3
	beq      .loc_02259170            ; 0225915C 0300000a
	bl       Format_02258478          ; 02259160 c4fcffeb
	mov      r0, #0xa                 ; 02259164 0a00a0e3
	bl       Format_022583FC          ; 02259168 a3fcffeb
	pop      {r3, pc}                 ; 0225916C 0880bde8
.loc_02259170:
	; func pointer
	ldr      r0, [pc, #0x24]          ; 02259170 24009fe5
	bl       Sub_02011D08             ; 02259174 e3e2f6eb
	cmp      r0, #0                   ; 02259178 000050e3
	beq      .loc_02259190            ; 0225917C 0300000a
	bl       Format_02258478          ; 02259180 bcfcffeb
	mov      r0, #0xa                 ; 02259184 0a00a0e3
	bl       Format_022583FC          ; 02259188 9bfcffeb
	pop      {r3, pc}                 ; 0225918C 0880bde8
.loc_02259190:
	mov      r0, #1                   ; 02259190 0100a0e3
	bl       Format_022583FC          ; 02259194 98fcffeb
	pop      {r3, pc}                 ; 02259198 0880bde8
	; func pointer -> Format_022590E4
	.word    0x022590E4          ; 0225919C


DwciMovWhSetupConnect::
; References strings: "recv buffer size = %d\n" | "send buffer size = %d\n" | "unknown connect mode %d\n"
; arm at 0x022591A0, 0x15C bytes, class: format
; calls: Format_022583FC, DwciSub_02258498
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 022591A0 f8402de9
	ldr      r4, [pc, #0x140]         ; 022591A4 40419fe5
	mov      r7, r0                   ; 022591A8 0070a0e1
	ldr      r0, [r4, #4]             ; 022591AC 040094e5
	mov      r6, r1                   ; 022591B0 0160a0e1
	ldr      r0, [r0, #0x40]          ; 022591B4 400090e5
	mov      r5, r2                   ; 022591B8 0250a0e1
	cmp      r0, #1                   ; 022591BC 010050e3
	beq      .loc_022591C8            ; 022591C0 0000000a
	bl       CacheMpu_020076A4        ; 022591C4 36b9f6eb
.loc_022591C8:
	ldr      r0, [r4, #4]             ; 022591C8 040094e5
	mov      r1, #0x180               ; 022591CC 061da0e3
	add      r0, r0, #0x1000          ; 022591D0 010a80e2
	str      r1, [r0, #0x2a4]         ; 022591D4 a41280e5
	ldr      r0, [r4, #4]             ; 022591D8 040094e5
	mov      r1, #0xe0                ; 022591DC e010a0e3
	add      r0, r0, #0x1000          ; 022591E0 010a80e2
	str      r1, [r0, #0x2a0]         ; 022591E4 a01280e5
	ldr      r3, [r4]                 ; 022591E8 003094e5
	cmp      r3, #0                   ; 022591EC 000053e3
	beq      .loc_0225920C            ; 022591F0 0500000a
	ldr      r0, [r4, #4]             ; 022591F4 040094e5
	; string "recv buffer size = %d\n"
	ldr      r1, [pc, #0xf0]          ; 022591F8 f0109fe5
	add      r0, r0, #0x1000          ; 022591FC 010a80e2
	ldr      r2, [r0, #0x2a4]         ; 02259200 a42290e5
	mov      r0, #0x8000000           ; 02259204 0203a0e3
	blx      r3                       ; 02259208 33ff2fe1
.loc_0225920C:
	ldr      r3, [r4]                 ; 0225920C 003094e5
	cmp      r3, #0                   ; 02259210 000053e3
	beq      .loc_02259230            ; 02259214 0500000a
	ldr      r0, [r4, #4]             ; 02259218 040094e5
	; string "send buffer size = %d\n"
	ldr      r1, [pc, #0xd0]          ; 0225921C d0109fe5
	add      r0, r0, #0x1000          ; 02259220 010a80e2
	ldr      r2, [r0, #0x2a0]         ; 02259224 a02290e5
	mov      r0, #0x8000000           ; 02259228 0203a0e3
	blx      r3                       ; 0225922C 33ff2fe1
.loc_02259230:
	ldr      r1, [r4, #4]             ; 02259230 041094e5
	mov      r0, #3                   ; 02259234 0300a0e3
	str      r7, [r1, #0x44]          ; 02259238 447081e5
	bl       Format_022583FC          ; 0225923C 6efcffeb
	ldr      r0, [r4, #4]             ; 02259240 040094e5
	strh     r6, [r0, #0xc]           ; 02259244 bc60c0e1
	ldr      r0, [r4, #4]             ; 02259248 040094e5
	strh     r5, [r0, #0x32]          ; 0225924C b253c0e1
	bl       Sub_02012154             ; 02259250 bfe3f6eb
	ldr      r1, [r4, #4]             ; 02259254 041094e5
	mov      r2, #0xd0                ; 02259258 d020a0e3
	strh     r0, [r1, #0x18]          ; 0225925C b801c1e1
	ldr      r0, [r4, #4]             ; 02259260 040094e5
	mov      r1, #0x44                ; 02259264 4410a0e3
	strh     r2, [r0, #0x34]          ; 02259268 b423c0e1
	ldr      r0, [r4, #4]             ; 0225926C 040094e5
	mov      r2, #2                   ; 02259270 0220a0e3
	strh     r1, [r0, #0x36]          ; 02259274 b613c0e1
	ldr      r0, [r4, #4]             ; 02259278 040094e5
	mov      r1, #0                   ; 0225927C 0010a0e3
	strh     r2, [r0, #0x10]          ; 02259280 b021c0e1
	ldr      r0, [r4, #4]             ; 02259284 040094e5
	mov      r2, #1                   ; 02259288 0120a0e3
	strh     r1, [r0, #0x16]          ; 0225928C b611c0e1
	ldr      r0, [r4, #4]             ; 02259290 040094e5
	cmp      r7, #2                   ; 02259294 020057e3
	strh     r1, [r0, #0x12]          ; 02259298 b211c0e1
	ldr      r0, [r4, #4]             ; 0225929C 040094e5
	strh     r2, [r0, #0xe]           ; 022592A0 be20c0e1
	movne    r2, r1                   ; 022592A4 0120a011
	ldr      r0, [r4, #4]             ; 022592A8 040094e5
	cmp      r7, #0                   ; 022592AC 000057e3
	cmpne    r7, #2                   ; 022592B0 02005713
	strh     r2, [r0, #0x14]          ; 022592B4 b421c0e1
	cmpne    r7, #4                   ; 022592B8 04005713
	bne      .loc_022592C8            ; 022592BC 0100001a
	bl       DwciSub_02258498         ; 022592C0 74fcffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 022592C4 f880bde8
.loc_022592C8:
	ldr      r3, [r4]                 ; 022592C8 003094e5
	cmp      r3, #0                   ; 022592CC 000053e3
	beq      .loc_022592E4            ; 022592D0 0300000a
	; string "unknown connect mode %d\n"
	ldr      r1, [pc, #0x1c]          ; 022592D4 1c109fe5
	mov      r2, r7                   ; 022592D8 0720a0e1
	mov      r0, #0x8000000           ; 022592DC 0203a0e3
	blx      r3                       ; 022592E0 33ff2fe1
.loc_022592E4:
	mov      r0, #0                   ; 022592E4 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 022592E8 f880bde8
	.word    0x02264060          ; 022592EC
	; ptr to string "recv buffer size = %d\n"
	.word    0x022618A0          ; 022592F0
	; ptr to string "send buffer size = %d\n"
	.word    0x022618B8          ; 022592F4
	; ptr to string "unknown connect mode %d\n"
	.word    0x02261900          ; 022592F8


Sub_022592FC::
; Leaf function (calls nothing)
; arm at 0x022592FC, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 022592FC 08109fe5
	ldr      r1, [r1, #4]             ; 02259300 041091e5
	str      r0, [r1, #0x4c]          ; 02259304 4c0081e5
	bx       lr                       ; 02259308 1eff2fe1
	.word    0x02264060          ; 0225930C


Sub_02259310::
; Leaf function (calls nothing)
; arm at 0x02259310, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 02259310 18109fe5
	mov      r2, r0                   ; 02259314 0020a0e1
	ldr      r1, [r1, #4]             ; 02259318 041091e5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 0225931C 10c09fe5
	add      r0, r1, #0x3e0           ; 02259320 3e0e81e2
	add      r0, r0, #0x1000          ; 02259324 010a80e2
	add      r1, r1, #0x1c00          ; 02259328 071b81e2
	bx       ip                       ; 0225932C 1cff2fe1
	.word    0x02264060          ; 02259330
	.word    0x02013CB4          ; 02259334


DWCiMOVWHStepDataSharing::
; References strings: "DWCi_MOV_WH_StepDataSharing - Warning No" | "DWCi_MOV_WH_StepDataSharing - Warning No"
; arm at 0x02259338, 0xA0 bytes, class: wifi_net
; calls: Format_02258478
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02259338 38402de9
	ldr      r4, [pc, #0x88]          ; 0225933C 88409fe5
	mov      r1, r0                   ; 02259340 0010a0e1
	ldr      r2, [r4, #4]             ; 02259344 042094e5
	add      r0, r2, #0x3e0           ; 02259348 3e0e82e2
	add      r0, r0, #0x1000          ; 0225934C 010a80e2
	add      r2, r2, #0x1c00          ; 02259350 072b82e2
	bl       Sub_02013474             ; 02259354 46e8f6eb
	mov      r5, r0                   ; 02259358 0050a0e1
	cmp      r5, #7                   ; 0225935C 070055e3
	bne      .loc_02259384            ; 02259360 0700001a
	ldr      r2, [r4]                 ; 02259364 002094e5
	cmp      r2, #0                   ; 02259368 000052e3
	beq      .loc_0225937C            ; 0225936C 0200000a
	; string "DWCi_MOV_WH_StepDataSharing - Warning No Child\n"
	ldr      r1, [pc, #0x58]          ; 02259370 58109fe5
	mov      r0, #0x8000000           ; 02259374 0203a0e3
	blx      r2                       ; 02259378 32ff2fe1
.loc_0225937C:
	mov      r0, #0                   ; 0225937C 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02259380 3880bde8
.loc_02259384:
	cmp      r5, #5                   ; 02259384 050055e3
	bne      .loc_022593B4            ; 02259388 0900001a
	ldr      r2, [r4]                 ; 0225938C 002094e5
	cmp      r2, #0                   ; 02259390 000052e3
	beq      .loc_022593A4            ; 02259394 0200000a
	; string "DWCi_MOV_WH_StepDataSharing - Warning No DataSet"
	ldr      r1, [pc, #0x34]          ; 02259398 34109fe5
	mov      r0, #0x8000000           ; 0225939C 0203a0e3
	blx      r2                       ; 022593A0 32ff2fe1
.loc_022593A4:
	mov      r0, r5                   ; 022593A4 0500a0e1
	bl       Format_02258478          ; 022593A8 32fcffeb
	mov      r0, #0                   ; 022593AC 0000a0e3
	pop      {r3, r4, r5, pc}         ; 022593B0 3880bde8
.loc_022593B4:
	cmp      r5, #0                   ; 022593B4 000055e3
	moveq    r0, #1                   ; 022593B8 0100a003
	popeq    {r3, r4, r5, pc}         ; 022593BC 3880bd08
	bl       Format_02258478          ; 022593C0 2cfcffeb
	mov      r0, #0                   ; 022593C4 0000a0e3
	pop      {r3, r4, r5, pc}         ; 022593C8 3880bde8
	.word    0x02264060          ; 022593CC
	; ptr to string "DWCi_MOV_WH_StepDataSharing - Warning No Child\n"
	.word    0x0226191C          ; 022593D0
	; ptr to string "DWCi_MOV_WH_StepDataSharing - Warning No DataSet"
	.word    0x0226194C          ; 022593D4


Format_022593D8::
; General logic (not yet identified)
; arm at 0x022593D8, 0x1C bytes, class: format
; calls: Format_02258BD0, Format_022583FC
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 022593D8 08402de9
	bl       Format_02258BD0          ; 022593DC fbfdffeb
	cmp      r0, #0                   ; 022593E0 000050e3
	popne    {r3, pc}                 ; 022593E4 0880bd18
	mov      r0, #0xa                 ; 022593E8 0a00a0e3
	bl       Format_022583FC          ; 022593EC 02fcffeb
	pop      {r3, pc}                 ; 022593F0 0880bde8


DWCiMOVWHFinalize::
; References strings: "already DWCi_MOV_WH_SYSSTATE_IDLE\n" | "DWCi_MOV_WH_Finalize, state = %d\n"
; arm at 0x022593F4, 0x108 bytes, class: wifi_net
; calls: Format_022583FC, Format_022593D8, DwciSub_02258AC0, DwciSub_02258B0C, DwciSub_022589C0, DwciSub_022589F0
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 022593F4 08402de9
	ldr      r0, [pc, #0xf0]          ; 022593F8 f0009fe5
	ldr      r1, [r0, #4]             ; 022593FC 041090e5
	ldr      r2, [r1, #0x40]          ; 02259400 402091e5
	cmp      r2, #1                   ; 02259404 010052e3
	bne      .loc_02259428            ; 02259408 0600001a
	ldr      r2, [r0]                 ; 0225940C 002090e5
	cmp      r2, #0                   ; 02259410 000052e3
	popeq    {r3, pc}                 ; 02259414 0880bd08
	; string "already DWCi_MOV_WH_SYSSTATE_IDLE\n"
	ldr      r1, [pc, #0xd4]          ; 02259418 d4109fe5
	mov      r0, #0x8000000           ; 0225941C 0203a0e3
	blx      r2                       ; 02259420 32ff2fe1
	pop      {r3, pc}                 ; 02259424 0880bde8
.loc_02259428:
	ldr      r3, [r0]                 ; 02259428 003090e5
	cmp      r3, #0                   ; 0225942C 000053e3
	beq      .loc_02259440            ; 02259430 0200000a
	; string "DWCi_MOV_WH_Finalize, state = %d\n"
	ldr      r1, [pc, #0xbc]          ; 02259434 bc109fe5
	mov      r0, #0x8000000           ; 02259438 0203a0e3
	blx      r3                       ; 0225943C 33ff2fe1
.loc_02259440:
	ldr      r0, [pc, #0xa8]          ; 02259440 a8009fe5
	ldr      r0, [r0, #4]             ; 02259444 040090e5
	ldr      r0, [r0, #0x40]          ; 02259448 400090e5
	cmp      r0, #6                   ; 0225944C 060050e3
	cmpne    r0, #5                   ; 02259450 05005013
	cmpne    r0, #4                   ; 02259454 04005013
	mov      r0, #3                   ; 02259458 0300a0e3
	beq      .loc_0225946C            ; 0225945C 0200000a
	bl       Format_022583FC          ; 02259460 e5fbffeb
	bl       Format_022593D8          ; 02259464 dbffffeb
	pop      {r3, pc}                 ; 02259468 0880bde8
.loc_0225946C:
	bl       Format_022583FC          ; 0225946C e2fbffeb
	ldr      r0, [pc, #0x78]          ; 02259470 78009fe5
	ldr      r0, [r0, #4]             ; 02259474 040090e5
	ldr      r0, [r0, #0x44]          ; 02259478 440090e5
	cmp      r0, #5                   ; 0225947C 050050e3
	addls    pc, pc, r0, lsl #2       ; 02259480 00f18f90
	pop      {r3, pc}                 ; 02259484 0880bde8
.loc_02259488:
	b        .loc_022594DC            ; 02259488 130000ea
.loc_0225948C:
	b        .loc_022594B4            ; 0225948C 080000ea
.loc_02259490:
	b        .loc_022594C8            ; 02259490 0c0000ea
.loc_02259494:
	b        .loc_022594A0            ; 02259494 010000ea
.loc_02259498:
	b        .loc_022594DC            ; 02259498 0f0000ea
.loc_0225949C:
	b        .loc_022594B4            ; 0225949C 040000ea
.loc_022594A0:
	bl       DwciSub_02258AC0         ; 022594A0 86fdffeb
	cmp      r0, #0                   ; 022594A4 000050e3
	popne    {r3, pc}                 ; 022594A8 0880bd18
	bl       Format_022593D8          ; 022594AC c9ffffeb
	pop      {r3, pc}                 ; 022594B0 0880bde8
.loc_022594B4:
	bl       DwciSub_02258B0C         ; 022594B4 94fdffeb
	cmp      r0, #0                   ; 022594B8 000050e3
	popne    {r3, pc}                 ; 022594BC 0880bd18
	bl       Format_022593D8          ; 022594C0 c4ffffeb
	pop      {r3, pc}                 ; 022594C4 0880bde8
.loc_022594C8:
	bl       DwciSub_022589C0         ; 022594C8 3cfdffeb
	cmp      r0, #0                   ; 022594CC 000050e3
	popne    {r3, pc}                 ; 022594D0 0880bd18
	bl       Format_022593D8          ; 022594D4 bfffffeb
	pop      {r3, pc}                 ; 022594D8 0880bde8
.loc_022594DC:
	bl       DwciSub_022589F0         ; 022594DC 43fdffeb
	cmp      r0, #0                   ; 022594E0 000050e3
	popne    {r3, pc}                 ; 022594E4 0880bd18
	bl       Format_022593D8          ; 022594E8 baffffeb
	pop      {r3, pc}                 ; 022594EC 0880bde8
	.word    0x02264060          ; 022594F0
	; ptr to string "already DWCi_MOV_WH_SYSSTATE_IDLE\n"
	.word    0x02261980          ; 022594F4
	; ptr to string "DWCi_MOV_WH_Finalize, state = %d\n"
	.word    0x022619A4          ; 022594F8


Format_022594FC::
; General logic (not yet identified)
; arm at 0x022594FC, 0x50 bytes, class: format
; calls: Format_022583FC
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 022594FC 08402de9
	ldr      r0, [pc, #0x3c]          ; 02259500 3c009fe5
	ldr      r0, [r0, #4]             ; 02259504 040090e5
	ldr      r0, [r0, #0x40]          ; 02259508 400090e5
	cmp      r0, #1                   ; 0225950C 010050e3
	beq      .loc_02259518            ; 02259510 0000000a
	bl       CacheMpu_020076A4        ; 02259514 62b8f6eb
.loc_02259518:
	mov      r0, #3                   ; 02259518 0300a0e3
	bl       Format_022583FC          ; 0225951C b6fbffeb
	; func pointer
	ldr      r0, [pc, #0x20]          ; 02259520 20009fe5
	bl       Sub_02012648             ; 02259524 47e4f6eb
	cmp      r0, #2                   ; 02259528 020050e3
	moveq    r0, #1                   ; 0225952C 0100a003
	popeq    {r3, pc}                 ; 02259530 0880bd08
	mov      r0, #9                   ; 02259534 0900a0e3
	bl       Format_022583FC          ; 02259538 affbffeb
	mov      r0, #0                   ; 0225953C 0000a0e3
	pop      {r3, pc}                 ; 02259540 0880bde8
	.word    0x02264060          ; 02259544
	; func pointer -> Format_02258C34
	.word    0x02258C34          ; 02259548


Sub_0225954C::
; General logic (not yet identified)
; arm at 0x0225954C, 0xE0 bytes
; calls: Sub_02257738, Sub_0225A014, Thunk_02255608
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225954C 38402de9
	ldr      r5, [pc, #0xd0]          ; 02259550 d0509fe5
	mov      r4, r1                   ; 02259554 0140a0e1
	str      r0, [r5]                 ; 02259558 000085e5
	add      r0, r0, #0xb00           ; 0225955C 0b0c80e2
	bl       Sub_02257738             ; 02259560 74f8ffeb
	ldr      r0, [r5]                 ; 02259564 000095e5
	mov      r2, #0                   ; 02259568 0020a0e3
	add      r0, r0, #0x600           ; 0225956C 060c80e2
	strh     r2, [r0, #0x48]          ; 02259570 b824c0e1
	ldr      r0, [r5]                 ; 02259574 000095e5
	mov      r1, #1                   ; 02259578 0110a0e3
	add      r0, r0, #0x600           ; 0225957C 060c80e2
	strh     r2, [r0, #0x4a]          ; 02259580 ba24c0e1
	ldr      r0, [r5]                 ; 02259584 000095e5
	strb     r1, [r0, #0xa90]         ; 02259588 901ac0e5
	ldr      r0, [r5]                 ; 0225958C 000095e5
	strb     r1, [r0, #0xa91]         ; 02259590 911ac0e5
	ldr      r0, [r5]                 ; 02259594 000095e5
	str      r2, [r0, #0xa9c]         ; 02259598 9c2a80e5
	bl       Sub_0225A014             ; 0225959C 9c0200eb
	ldr      r2, [r4]                 ; 022595A0 002094e5
	ldr      r0, [r5]                 ; 022595A4 000095e5
	mov      r1, #2                   ; 022595A8 0210a0e3
	str      r2, [r0, #0xab4]         ; 022595AC b42a80e5
	ldr      r2, [r4, #4]             ; 022595B0 042094e5
	ldr      r0, [r5]                 ; 022595B4 000095e5
	str      r2, [r0, #0xab8]         ; 022595B8 b82a80e5
	ldr      r2, [r4, #8]             ; 022595BC 082094e5
	ldr      r0, [r5]                 ; 022595C0 000095e5
	str      r2, [r0, #0xabc]         ; 022595C4 bc2a80e5
	ldr      r2, [r4, #0xc]           ; 022595C8 0c2094e5
	ldr      r0, [r5]                 ; 022595CC 000095e5
	str      r2, [r0, #0xac0]         ; 022595D0 c02a80e5
	ldr      r2, [r4, #0x10]          ; 022595D4 102094e5
	ldr      r0, [r5]                 ; 022595D8 000095e5
	str      r2, [r0, #0xac4]         ; 022595DC c42a80e5
	ldr      r2, [r4, #0x14]          ; 022595E0 142094e5
	ldr      r0, [r5]                 ; 022595E4 000095e5
	str      r2, [r0, #0xac8]         ; 022595E8 c82a80e5
	ldrb     r2, [r4, #0x18]          ; 022595EC 1820d4e5
	ldr      r0, [r5]                 ; 022595F0 000095e5
	strb     r2, [r0, #0xa92]         ; 022595F4 922ac0e5
	ldr      r0, [r5]                 ; 022595F8 000095e5
	strb     r1, [r0, #0xacc]         ; 022595FC cc1ac0e5
	bl       OsGetTick                ; 02259600 0db5f6eb
	ldr      r0, [r5]                 ; 02259604 000095e5
	add      r0, r0, #0x24c           ; 02259608 930f80e2
	add      r0, r0, #0x400           ; 0225960C 010b80e2
	bl       GamespySub_0205F928      ; 02259610 c418f8eb
	bl       OsGetTick                ; 02259614 08b5f6eb
	bl       Thunk_02255608           ; 02259618 faefffeb
	ldr      r1, [r5]                 ; 0225961C 001095e5
	str      r0, [r1, #0xaa4]         ; 02259620 a40a81e5
	pop      {r3, r4, r5, pc}         ; 02259624 3880bde8
	.word    0x02264068          ; 02259628


Sub_0225962C::
; Leaf function (calls nothing)
; arm at 0x0225962C, 0xD8 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225962C 08402de9
	ldr      r0, [pc, #0xc8]          ; 02259630 c8009fe5
	ldr      r2, [r0]                 ; 02259634 002090e5
	ldrb     r1, [r2, #0xa90]         ; 02259638 901ad2e5
	cmp      r1, #1                   ; 0225963C 010051e3
	cmpne    r1, #0x14                ; 02259640 14005113
	cmpne    r1, #0x17                ; 02259644 17005113
	cmpne    r1, #0x1a                ; 02259648 1a005113
	cmpne    r1, #0x1d                ; 0225964C 1d005113
	bne      .loc_02259674            ; 02259650 0700001a
	mov      r1, #0x22                ; 02259654 2210a0e3
	strb     r1, [r2, #0xa90]         ; 02259658 901ac2e5
	ldr      r0, [pc, #0x9c]          ; 0225965C 9c009fe5
	mov      r1, #0                   ; 02259660 0010a0e3
	ldr      r0, [r0]                 ; 02259664 000090e5
	strb     r1, [r0, #0xaac]         ; 02259668 ac1ac0e5
	mov      r0, #1                   ; 0225966C 0100a0e3
	pop      {r3, pc}                 ; 02259670 0880bde8
.loc_02259674:
	cmp      r1, #4                   ; 02259674 040051e3
	cmpne    r1, #5                   ; 02259678 05005113
	cmpne    r1, #6                   ; 0225967C 06005113
	beq      .loc_0225968C            ; 02259680 0100000a
	cmp      r1, #0xd                 ; 02259684 0d0051e3
	bne      .loc_022596CC            ; 02259688 0f00001a
.loc_0225968C:
	cmp      r1, #4                   ; 0225968C 040051e3
	bne      .loc_022596A4            ; 02259690 0300001a
	ldr      r0, [r2, #0xa98]         ; 02259694 980a92e5
	cmp      r0, #6                   ; 02259698 060050e3
	movlo    r0, #0                   ; 0225969C 0000a033
	poplo    {r3, pc}                 ; 022596A0 0880bd38
.loc_022596A4:
	bl       CacheMpu_0201848C        ; 022596A4 78fbf6eb
	ldr      r0, [pc, #0x50]          ; 022596A8 50009fe5
	mov      r3, #0x10                ; 022596AC 1030a0e3
	ldr      r1, [r0]                 ; 022596B0 001090e5
	mov      r2, #2                   ; 022596B4 0220a0e3
	strb     r3, [r1, #0xa90]         ; 022596B8 903ac1e5
	ldr      r1, [r0]                 ; 022596BC 001090e5
	mov      r0, #1                   ; 022596C0 0100a0e3
	strb     r2, [r1, #0xaac]         ; 022596C4 ac2ac1e5
	pop      {r3, pc}                 ; 022596C8 0880bde8
.loc_022596CC:
	add      r0, r1, #0xf7            ; 022596CC f70081e2
	and      r0, r0, #0xff            ; 022596D0 ff0000e2
	cmp      r0, #1                   ; 022596D4 010050e3
	movls    r0, #0x20                ; 022596D8 2000a093
	strbls   r0, [r2, #0xa90]         ; 022596DC 900ac295
	movls    r0, #1                   ; 022596E0 0100a093
	popls    {r3, pc}                 ; 022596E4 0880bd98
	cmp      r1, #0xc                 ; 022596E8 0c0051e3
	moveq    r0, #0x22                ; 022596EC 2200a003
	strbeq   r0, [r2, #0xa90]         ; 022596F0 900ac205
	moveq    r0, #1                   ; 022596F4 0100a003
	movne    r0, #0                   ; 022596F8 0000a013
	pop      {r3, pc}                 ; 022596FC 0880bde8
	.word    0x02264068          ; 02259700


Sub_02259704::
; General logic (not yet identified)
; arm at 0x02259704, 0x74 bytes
; calls: Sub_02258C5C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02259704 10402de9
	ldr      r4, [pc, #0x64]          ; 02259708 64409fe5
	ldr      r0, [r4]                 ; 0225970C 000094e5
	ldr      r0, [r0, #0xac8]         ; 02259710 c80a90e5
	bl       Sub_02258C5C             ; 02259714 50fdffeb
	ldr      r0, [r4]                 ; 02259718 000094e5
	mov      r1, #1                   ; 0225971C 0110a0e3
	strb     r1, [r0, #0xa90]         ; 02259720 901ac0e5
	bl       Sub_020123D8             ; 02259724 2be3f6eb
	ldr      r1, [r4]                 ; 02259728 001094e5
	mov      r2, #0x40                ; 0225972C 4020a0e3
	add      r1, r1, #0x600           ; 02259730 061c81e2
	strh     r0, [r1, #0x48]          ; 02259734 b804c1e1
	ldr      r1, [r4]                 ; 02259738 001094e5
	ldr      r0, [r1, #0xaa4]         ; 0225973C a40a91e5
	add      r1, r1, #0xa50           ; 02259740 a51e81e2
	bl       MiCpuCopy8               ; 02259744 6dbaf6eb
	ldr      r0, [r4]                 ; 02259748 000094e5
	mov      r1, #0                   ; 0225974C 0010a0e3
	strb     r1, [r0, #0xa93]         ; 02259750 931ac0e5
	ldr      r0, [r4]                 ; 02259754 000094e5
	str      r1, [r0, #0x204]         ; 02259758 041280e5
	ldr      r0, [r4]                 ; 0225975C 000094e5
	add      r0, r0, #0x600           ; 02259760 060c80e2
	ldrh     r1, [r0, #0x48]          ; 02259764 b814d0e1
	add      r1, r1, #1               ; 02259768 011081e2
	strh     r1, [r0, #0x48]          ; 0225976C b814c0e1
	pop      {r4, pc}                 ; 02259770 1080bde8
	.word    0x02264068          ; 02259774


Format_02259778::
; General logic (not yet identified)
; arm at 0x02259778, 0x48 bytes, class: format
; calls: Sub_02259704, Format_0225906C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02259778 08402de9
	ldr      r0, [pc, #0x38]          ; 0225977C 38009fe5
	ldr      r0, [r0]                 ; 02259780 000090e5
	ldrb     r0, [r0, #0xa90]         ; 02259784 900ad0e5
	cmp      r0, #1                   ; 02259788 010050e3
	cmpne    r0, #0x1a                ; 0225978C 1a005013
	cmpne    r0, #0x1d                ; 02259790 1d005013
	movne    r0, #0                   ; 02259794 0000a013
	popne    {r3, pc}                 ; 02259798 0880bd18
	bl       Sub_02259704             ; 0225979C d8ffffeb
	bl       Format_0225906C          ; 022597A0 31feffeb
	ldr      r0, [pc, #0x10]          ; 022597A4 10009fe5
	mov      r2, #2                   ; 022597A8 0220a0e3
	ldr      r1, [r0]                 ; 022597AC 001090e5
	mov      r0, #1                   ; 022597B0 0100a0e3
	strb     r2, [r1, #0xa90]         ; 022597B4 902ac1e5
	pop      {r3, pc}                 ; 022597B8 0880bde8
	.word    0x02264068          ; 022597BC


Sub_022597C0::
; General logic (not yet identified)
; arm at 0x022597C0, 0x34 bytes
; calls: Sub_02257C00
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 022597C0 08402de9
	ldr      r0, [pc, #0x24]          ; 022597C4 24009fe5
	ldr      r1, [r0]                 ; 022597C8 001090e5
	ldrb     r0, [r1, #0xa90]         ; 022597CC 900ad1e5
	cmp      r0, #5                   ; 022597D0 050050e3
	movne    r0, #0                   ; 022597D4 0000a013
	popne    {r3, pc}                 ; 022597D8 0880bd18
	mov      r0, #6                   ; 022597DC 0600a0e3
	strb     r0, [r1, #0xa90]         ; 022597E0 900ac1e5
	bl       Sub_02257C00             ; 022597E4 05f9ffeb
	mov      r0, #1                   ; 022597E8 0100a0e3
	pop      {r3, pc}                 ; 022597EC 0880bde8
	.word    0x02264068          ; 022597F0


Sub_022597F4::
; Uses multiply instructions
; arm at 0x022597F4, 0x334 bytes
; calls: Format_02259778, Format_02259B7C, Sub_02259C24, Sub_02259C48, Sub_02259DD0, Sub_02259DFC, Sub_02259F90, Format_02259FA8 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 022597F4 38402de9
	ldr      r5, [pc, #0x320]         ; 022597F8 20539fe5
	mov      r4, #0                   ; 022597FC 0040a0e3
	ldr      r0, [r5]                 ; 02259800 000095e5
	ldrb     r1, [r0, #0xa90]         ; 02259804 901ad0e5
	cmp      r1, #0x22                ; 02259808 220051e3
	addls    pc, pc, r1, lsl #2       ; 0225980C 01f18f90
	pop      {r3, r4, r5, pc}         ; 02259810 3880bde8
.loc_02259814:
	pop      {r3, r4, r5, pc}         ; 02259814 3880bde8
.loc_02259818:
	b        .loc_022598A0            ; 02259818 200000ea
.loc_0225981C:
	b        .loc_022598D0            ; 0225981C 2b0000ea
.loc_02259820:
	b        .loc_022598D8            ; 02259820 2c0000ea
.loc_02259824:
	b        .loc_022598EC            ; 02259824 300000ea
.loc_02259828:
	b        .loc_02259900            ; 02259828 340000ea
.loc_0225982C:
	b        .loc_02259900            ; 0225982C 330000ea
.loc_02259830:
	b        .loc_02259908            ; 02259830 340000ea
.loc_02259834:
	b        .loc_02259910            ; 02259834 350000ea
.loc_02259838:
	b        .loc_02259910            ; 02259838 340000ea
.loc_0225983C:
	b        .loc_02259910            ; 0225983C 330000ea
.loc_02259840:
	b        .loc_02259918            ; 02259840 340000ea
.loc_02259844:
	pop      {r3, r4, r5, pc}         ; 02259844 3880bde8
.loc_02259848:
	pop      {r3, r4, r5, pc}         ; 02259848 3880bde8
.loc_0225984C:
	pop      {r3, r4, r5, pc}         ; 0225984C 3880bde8
.loc_02259850:
	pop      {r3, r4, r5, pc}         ; 02259850 3880bde8
.loc_02259854:
	b        .loc_02259920            ; 02259854 310000ea
.loc_02259858:
	b        .loc_02259934            ; 02259858 350000ea
.loc_0225985C:
	b        .loc_02259950            ; 0225985C 3b0000ea
.loc_02259860:
	b        .loc_0225996C            ; 02259860 410000ea
.loc_02259864:
	pop      {r3, r4, r5, pc}         ; 02259864 3880bde8
.loc_02259868:
	b        .loc_022599A0            ; 02259868 4c0000ea
.loc_0225986C:
	b        .loc_022599BC            ; 0225986C 520000ea
.loc_02259870:
	pop      {r3, r4, r5, pc}         ; 02259870 3880bde8
.loc_02259874:
	b        .loc_022599F0            ; 02259874 5d0000ea
.loc_02259878:
	b        .loc_02259A0C            ; 02259878 630000ea
.loc_0225987C:
	pop      {r3, r4, r5, pc}         ; 0225987C 3880bde8
.loc_02259880:
	b        .loc_02259A40            ; 02259880 6e0000ea
.loc_02259884:
	b        .loc_02259A5C            ; 02259884 740000ea
.loc_02259888:
	pop      {r3, r4, r5, pc}         ; 02259888 3880bde8
.loc_0225988C:
	b        .loc_02259B18            ; 0225988C a10000ea
.loc_02259890:
	pop      {r3, r4, r5, pc}         ; 02259890 3880bde8
.loc_02259894:
	b        .loc_02259AC8            ; 02259894 8b0000ea
.loc_02259898:
	b        .loc_02259AE4            ; 02259898 910000ea
.loc_0225989C:
	pop      {r3, r4, r5, pc}         ; 0225989C 3880bde8
.loc_022598A0:
	ldrb     r1, [r0, #0xaac]         ; 022598A0 ac1ad0e5
	cmp      r1, #1                   ; 022598A4 010051e3
	bne      .loc_022598B8            ; 022598A8 0200001a
	strb     r4, [r0, #0xaac]         ; 022598AC ac4ac0e5
	bl       Format_02259778          ; 022598B0 b0ffffeb
	pop      {r3, r4, r5, pc}         ; 022598B4 3880bde8
.loc_022598B8:
	cmp      r1, #2                   ; 022598B8 020051e3
	strbeq   r4, [r0, #0xaac]         ; 022598BC ac4ac005
	ldreq    r0, [r5]                 ; 022598C0 00009505
	moveq    r1, #0x22                ; 022598C4 2210a003
	strbeq   r1, [r0, #0xa90]         ; 022598C8 901ac005
	pop      {r3, r4, r5, pc}         ; 022598CC 3880bde8
.loc_022598D0:
	bl       Format_02259B7C          ; 022598D0 a90000eb
	pop      {r3, r4, r5, pc}         ; 022598D4 3880bde8
.loc_022598D8:
	bl       Sub_02259C24             ; 022598D8 d10000eb
	ldr      r0, [r5]                 ; 022598DC 000095e5
	mov      r1, #4                   ; 022598E0 0410a0e3
	strb     r1, [r0, #0xa90]         ; 022598E4 901ac0e5
	pop      {r3, r4, r5, pc}         ; 022598E8 3880bde8
.loc_022598EC:
	ldr      r1, [r0, #0xa98]         ; 022598EC 981a90e5
	add      r1, r1, #1               ; 022598F0 011081e2
	str      r1, [r0, #0xa98]         ; 022598F4 981a80e5
	bl       Sub_02259C48             ; 022598F8 d20000eb
	pop      {r3, r4, r5, pc}         ; 022598FC 3880bde8
.loc_02259900:
	bl       Sub_02259C48             ; 02259900 d00000eb
	pop      {r3, r4, r5, pc}         ; 02259904 3880bde8
.loc_02259908:
	bl       Sub_02259DD0             ; 02259908 300100eb
	pop      {r3, r4, r5, pc}         ; 0225990C 3880bde8
.loc_02259910:
	bl       Sub_02259DFC             ; 02259910 390100eb
	pop      {r3, r4, r5, pc}         ; 02259914 3880bde8
.loc_02259918:
	bl       Sub_02259F90             ; 02259918 9c0100eb
	pop      {r3, r4, r5, pc}         ; 0225991C 3880bde8
.loc_02259920:
	str      r4, [r0, #0xa9c]         ; 02259920 9c4a80e5
	ldr      r0, [r5]                 ; 02259924 000095e5
	mov      r1, #0x11                ; 02259928 1110a0e3
	strb     r1, [r0, #0xa90]         ; 0225992C 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259930 3880bde8
.loc_02259934:
	ldr      r2, [r0, #0xa9c]         ; 02259934 9c2a90e5
	add      r1, r2, #1               ; 02259938 011082e2
	str      r1, [r0, #0xa9c]         ; 0225993C 9c1a80e5
	cmp      r2, #0x1e                ; 02259940 1e0052e3
	popls    {r3, r4, r5, pc}         ; 02259944 3880bd98
	bl       Format_02259FA8          ; 02259948 960100eb
	pop      {r3, r4, r5, pc}         ; 0225994C 3880bde8
.loc_02259950:
	bl       CacheMpu_0201848C        ; 02259950 cdfaf6eb
	ldr      r0, [r5]                 ; 02259954 000095e5
	mov      r1, #0x16                ; 02259958 1610a0e3
	str      r4, [r0, #0xa9c]         ; 0225995C 9c4a80e5
	ldr      r0, [r5]                 ; 02259960 000095e5
	strb     r1, [r0, #0xa90]         ; 02259964 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259968 3880bde8
.loc_0225996C:
	ldr      r2, [r0, #0xa9c]         ; 0225996C 9c2a90e5
	add      r1, r2, #1               ; 02259970 011082e2
	str      r1, [r0, #0xa9c]         ; 02259974 9c1a80e5
	cmp      r2, #0x1e                ; 02259978 1e0052e3
	popls    {r3, r4, r5, pc}         ; 0225997C 3880bd98
	bl       Sub_02258C84             ; 02259980 bffcffeb
	cmp      r0, #1                   ; 02259984 010050e3
	popne    {r3, r4, r5, pc}         ; 02259988 3880bd18
	bl       Format_022594FC          ; 0225998C dafeffeb
	ldr      r0, [r5]                 ; 02259990 000095e5
	mov      r1, #0x14                ; 02259994 1410a0e3
	strb     r1, [r0, #0xa90]         ; 02259998 901ac0e5
	pop      {r3, r4, r5, pc}         ; 0225999C 3880bde8
.loc_022599A0:
	bl       DWCiMOVWHFinalize        ; 022599A0 93feffeb
	ldr      r0, [r5]                 ; 022599A4 000095e5
	mov      r1, #0x16                ; 022599A8 1610a0e3
	str      r4, [r0, #0xa9c]         ; 022599AC 9c4a80e5
	ldr      r0, [r5]                 ; 022599B0 000095e5
	strb     r1, [r0, #0xa90]         ; 022599B4 901ac0e5
	pop      {r3, r4, r5, pc}         ; 022599B8 3880bde8
.loc_022599BC:
	ldr      r2, [r0, #0xa9c]         ; 022599BC 9c2a90e5
	add      r1, r2, #1               ; 022599C0 011082e2
	str      r1, [r0, #0xa9c]         ; 022599C4 9c1a80e5
	cmp      r2, #0x1e                ; 022599C8 1e0052e3
	popls    {r3, r4, r5, pc}         ; 022599CC 3880bd98
	bl       Sub_02258C84             ; 022599D0 abfcffeb
	cmp      r0, #1                   ; 022599D4 010050e3
	popne    {r3, r4, r5, pc}         ; 022599D8 3880bd18
	bl       Format_022594FC          ; 022599DC c6feffeb
	ldr      r0, [r5]                 ; 022599E0 000095e5
	mov      r1, #0x17                ; 022599E4 1710a0e3
	strb     r1, [r0, #0xa90]         ; 022599E8 901ac0e5
	pop      {r3, r4, r5, pc}         ; 022599EC 3880bde8
.loc_022599F0:
	bl       DWCiMOVWHFinalize        ; 022599F0 7ffeffeb
	ldr      r0, [r5]                 ; 022599F4 000095e5
	mov      r1, #0x19                ; 022599F8 1910a0e3
	str      r4, [r0, #0xa9c]         ; 022599FC 9c4a80e5
	ldr      r0, [r5]                 ; 02259A00 000095e5
	strb     r1, [r0, #0xa90]         ; 02259A04 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259A08 3880bde8
.loc_02259A0C:
	ldr      r2, [r0, #0xa9c]         ; 02259A0C 9c2a90e5
	add      r1, r2, #1               ; 02259A10 011082e2
	str      r1, [r0, #0xa9c]         ; 02259A14 9c1a80e5
	cmp      r2, #0x1e                ; 02259A18 1e0052e3
	popls    {r3, r4, r5, pc}         ; 02259A1C 3880bd98
	bl       Sub_02258C84             ; 02259A20 97fcffeb
	cmp      r0, #1                   ; 02259A24 010050e3
	popne    {r3, r4, r5, pc}         ; 02259A28 3880bd18
	bl       Format_022594FC          ; 02259A2C b2feffeb
	ldr      r0, [r5]                 ; 02259A30 000095e5
	mov      r1, #0x1a                ; 02259A34 1a10a0e3
	strb     r1, [r0, #0xa90]         ; 02259A38 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259A3C 3880bde8
.loc_02259A40:
	bl       DWCiMOVWHFinalize        ; 02259A40 6bfeffeb
	ldr      r0, [r5]                 ; 02259A44 000095e5
	mov      r1, #0x1c                ; 02259A48 1c10a0e3
	str      r4, [r0, #0xa9c]         ; 02259A4C 9c4a80e5
	ldr      r0, [r5]                 ; 02259A50 000095e5
	strb     r1, [r0, #0xa90]         ; 02259A54 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259A58 3880bde8
.loc_02259A5C:
	ldr      r2, [r0, #0xa9c]         ; 02259A5C 9c2a90e5
	add      r1, r2, #1               ; 02259A60 011082e2
	str      r1, [r0, #0xa9c]         ; 02259A64 9c1a80e5
	cmp      r2, #0x1e                ; 02259A68 1e0052e3
	popls    {r3, r4, r5, pc}         ; 02259A6C 3880bd98
	bl       Sub_02258C84             ; 02259A70 83fcffeb
	cmp      r0, #1                   ; 02259A74 010050e3
	bne      .loc_02259A90            ; 02259A78 0400001a
	bl       Format_022594FC          ; 02259A7C 9efeffeb
	ldr      r0, [r5]                 ; 02259A80 000095e5
	mov      r1, #0x1d                ; 02259A84 1d10a0e3
	strb     r1, [r0, #0xa90]         ; 02259A88 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259A8C 3880bde8
.loc_02259A90:
	ldr      r1, [r5]                 ; 02259A90 001095e5
	ldr      r0, [pc, #0x88]          ; 02259A94 88009fe5
	ldr      r3, [r1, #0xa9c]         ; 02259A98 9c3a91e5
	mov      r2, #0x1e                ; 02259A9C 1e20a0e3
	umull    r0, r1, r3, r0           ; 02259AA0 930081e0
	lsr      r1, r1, #4               ; 02259AA4 2112a0e1
	umull    r0, r1, r2, r1           ; 02259AA8 920181e0
	sub      r1, r3, r0               ; 02259AAC 001043e0
	cmp      r1, #1                   ; 02259AB0 010051e3
	popne    {r3, r4, r5, pc}         ; 02259AB4 3880bd18
	cmp      r3, #0x37                ; 02259AB8 370053e3
	popls    {r3, r4, r5, pc}         ; 02259ABC 3880bd98
	bl       DWCiMOVWHFinalize        ; 02259AC0 4bfeffeb
	pop      {r3, r4, r5, pc}         ; 02259AC4 3880bde8
.loc_02259AC8:
	bl       DWCiMOVWHFinalize        ; 02259AC8 49feffeb
	ldr      r0, [r5]                 ; 02259ACC 000095e5
	mov      r1, #0x21                ; 02259AD0 2110a0e3
	str      r4, [r0, #0xa9c]         ; 02259AD4 9c4a80e5
	ldr      r0, [r5]                 ; 02259AD8 000095e5
	strb     r1, [r0, #0xa90]         ; 02259ADC 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259AE0 3880bde8
.loc_02259AE4:
	ldr      r2, [r0, #0xa9c]         ; 02259AE4 9c2a90e5
	add      r1, r2, #1               ; 02259AE8 011082e2
	str      r1, [r0, #0xa9c]         ; 02259AEC 9c1a80e5
	cmp      r2, #0x1e                ; 02259AF0 1e0052e3
	popls    {r3, r4, r5, pc}         ; 02259AF4 3880bd98
	bl       Sub_02258C84             ; 02259AF8 61fcffeb
	cmp      r0, #1                   ; 02259AFC 010050e3
	popne    {r3, r4, r5, pc}         ; 02259B00 3880bd18
	bl       Format_022594FC          ; 02259B04 7cfeffeb
	ldr      r0, [r5]                 ; 02259B08 000095e5
	mov      r1, #0x22                ; 02259B0C 2210a0e3
	strb     r1, [r0, #0xa90]         ; 02259B10 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259B14 3880bde8
.loc_02259B18:
	bl       DWCiMOVWHFinalize        ; 02259B18 35feffeb
	pop      {r3, r4, r5, pc}         ; 02259B1C 3880bde8
	.word    0x02264068          ; 02259B20
	.word    0x88888889          ; 02259B24


Sub_02259B28::
; Leaf function (calls nothing)
; arm at 0x02259B28, 0x44 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x38]          ; 02259B28 38209fe5
	ldr      r3, [r2]                 ; 02259B2C 003092e5
	ldrb     r3, [r3, #0xa90]         ; 02259B30 903ad3e5
	strb     r3, [r0]                 ; 02259B34 0030c0e5
	ldr      r0, [r2]                 ; 02259B38 000092e5
	ldrb     r2, [r0, #0xa90]         ; 02259B3C 902ad0e5
	ldrb     r0, [r0, #0xa91]         ; 02259B40 910ad0e5
	cmp      r2, r0                   ; 02259B44 000052e1
	movne    r0, #1                   ; 02259B48 0100a013
	moveq    r0, #0                   ; 02259B4C 0000a003
	strb     r0, [r1]                 ; 02259B50 0000c1e5
	ldr      r0, [pc, #0xc]           ; 02259B54 0c009fe5
	ldr      r1, [r0]                 ; 02259B58 001090e5
	ldrb     r0, [r1, #0xa90]         ; 02259B5C 900ad1e5
	strb     r0, [r1, #0xa91]         ; 02259B60 910ac1e5
	bx       lr                       ; 02259B64 1eff2fe1
	.word    0x02264068          ; 02259B68


Thunk_02259B6C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02259B6C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02259B6C 04c09fe5
	mov      r0, #1                   ; 02259B70 0100a0e3
	bx       ip                       ; 02259B74 1cff2fe1
	.word    0x020140E4          ; 02259B78


Format_02259B7C::
; General logic (not yet identified)
; arm at 0x02259B7C, 0xA8 bytes, class: format
; calls: Sub_02258C84, Format_02258C98, DwciMovWhDecideChannel, Format_022593D8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02259B7C 08402de9
	bl       Sub_02258C84             ; 02259B80 3ffcffeb
	cmp      r0, #9                   ; 02259B84 090050e3
	addls    pc, pc, r0, lsl #2       ; 02259B88 00f18f90
	b        .loc_02259C18            ; 02259B8C 210000ea
.loc_02259B90:
	b        .loc_02259BF0            ; 02259B90 160000ea
.loc_02259B94:
	b        .loc_02259BB8            ; 02259B94 070000ea
.loc_02259B98:
	b        .loc_02259C18            ; 02259B98 1e0000ea
.loc_02259B9C:
	pop      {r3, pc}                 ; 02259B9C 0880bde8
.loc_02259BA0:
	b        .loc_02259C18            ; 02259BA0 1c0000ea
.loc_02259BA4:
	b        .loc_02259C18            ; 02259BA4 1b0000ea
.loc_02259BA8:
	b        .loc_02259C18            ; 02259BA8 1a0000ea
.loc_02259BAC:
	b        .loc_02259BC0            ; 02259BAC 030000ea
.loc_02259BB0:
	b        .loc_02259C18            ; 02259BB0 180000ea
.loc_02259BB4:
	b        .loc_02259C10            ; 02259BB4 150000ea
.loc_02259BB8:
	bl       Format_02258C98          ; 02259BB8 36fcffeb
	pop      {r3, pc}                 ; 02259BBC 0880bde8
.loc_02259BC0:
	bl       DwciMovWhDecideChannel   ; 02259BC0 d3fcffeb
	ldr      r2, [pc, #0x54]          ; 02259BC4 54209fe5
	mov      ip, #0                   ; 02259BC8 00c0a0e3
	ldr      r1, [r2]                 ; 02259BCC 001092e5
	mov      r3, #3                   ; 02259BD0 0330a0e3
	add      r1, r1, #0x600           ; 02259BD4 061c81e2
	strh     r0, [r1, #0x4a]          ; 02259BD8 ba04c1e1
	ldr      r0, [r2]                 ; 02259BDC 000092e5
	str      ip, [r0, #0xa98]         ; 02259BE0 98ca80e5
	ldr      r0, [r2]                 ; 02259BE4 000092e5
	strb     r3, [r0, #0xa90]         ; 02259BE8 903ac0e5
	pop      {r3, pc}                 ; 02259BEC 0880bde8
.loc_02259BF0:
	ldr      r0, [pc, #0x28]          ; 02259BF0 28009fe5
	mov      r3, #0                   ; 02259BF4 0030a0e3
	ldr      r2, [r0]                 ; 02259BF8 002090e5
	mov      r1, #3                   ; 02259BFC 0310a0e3
	str      r3, [r2, #0xa98]         ; 02259C00 983a82e5
	ldr      r0, [r0]                 ; 02259C04 000090e5
	strb     r1, [r0, #0xa90]         ; 02259C08 901ac0e5
	pop      {r3, pc}                 ; 02259C0C 0880bde8
.loc_02259C10:
	bl       Format_022593D8          ; 02259C10 f0fdffeb
	pop      {r3, pc}                 ; 02259C14 0880bde8
.loc_02259C18:
	bl       CacheMpu_020076A4        ; 02259C18 a1b6f6eb
	pop      {r3, pc}                 ; 02259C1C 0880bde8
	.word    0x02264068          ; 02259C20


Sub_02259C24::
; Leaf function (calls nothing)
; arm at 0x02259C24, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02259C24 14009fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 02259C28 14c09fe5
	ldr      r2, [r0]                 ; 02259C2C 002090e5
	add      r0, r2, #0x600           ; 02259C30 060c82e2
	ldrh     r1, [r0, #0x48]          ; 02259C34 b814d0e1
	ldr      r0, [r2, #0xac8]         ; 02259C38 c80a92e5
	bx       ip                       ; 02259C3C 1cff2fe1
	.word    0x02264068          ; 02259C40
	; func pointer -> Sub_02257774
	.word    0x02257774          ; 02259C44


Sub_02259C48::
; General logic (not yet identified)
; arm at 0x02259C48, 0x188 bytes
; calls: Sub_022581B4, Sub_02257888, Sub_022581C8, Memcpy_02257CE0, Sub_02257D48, Sub_02257E40, Sub_02258C84, Format_022594FC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02259C48 38402de9
	ldr      r4, [pc, #0x178]         ; 02259C4C 78419fe5
	bl       Sub_022581B4             ; 02259C50 57f9ffeb
	cmp      r0, #7                   ; 02259C54 070050e3
	addls    pc, pc, r0, lsl #2       ; 02259C58 00f18f90
	pop      {r3, r4, r5, pc}         ; 02259C5C 3880bde8
.loc_02259C60:
	b        .loc_02259D84            ; 02259C60 470000ea
.loc_02259C64:
	b        .loc_02259C80            ; 02259C64 050000ea
.loc_02259C68:
	b        .loc_02259C9C            ; 02259C68 0b0000ea
.loc_02259C6C:
	b        .loc_02259D18            ; 02259C6C 290000ea
.loc_02259C70:
	pop      {r3, r4, r5, pc}         ; 02259C70 3880bde8
.loc_02259C74:
	b        .loc_02259D60            ; 02259C74 390000ea
.loc_02259C78:
	pop      {r3, r4, r5, pc}         ; 02259C78 3880bde8
.loc_02259C7C:
	b        .loc_02259D70            ; 02259C7C 3b0000ea
.loc_02259C80:
	ldr      r2, [r4]                 ; 02259C80 002094e5
	add      r0, r2, #0x600           ; 02259C84 060c82e2
	ldrh     r1, [r0, #0x4a]          ; 02259C88 ba14d0e1
	add      r0, r2, #0x2b4           ; 02259C8C ad0f82e2
	add      r0, r0, #0x800           ; 02259C90 020b80e2
	bl       Sub_02257888             ; 02259C94 fbf6ffeb
	pop      {r3, r4, r5, pc}         ; 02259C98 3880bde8
.loc_02259C9C:
	mov      r5, #2                   ; 02259C9C 0250a0e3
	mov      r0, r5                   ; 02259CA0 0500a0e1
	bl       Sub_022581C8             ; 02259CA4 47f9ffeb
	cmp      r0, #0                   ; 02259CA8 000050e3
	ldrne    r0, [r4]                 ; 02259CAC 00009415
	movne    r1, #5                   ; 02259CB0 0510a013
	strbne   r1, [r0, #0xa90]         ; 02259CB4 901ac015
	popne    {r3, r4, r5, pc}         ; 02259CB8 3880bd18
	mov      r0, #3                   ; 02259CBC 0300a0e3
	bl       Sub_022581C8             ; 02259CC0 40f9ffeb
	cmp      r0, #0                   ; 02259CC4 000050e3
	bne      .loc_02259CDC            ; 02259CC8 0300001a
	mov      r0, #4                   ; 02259CCC 0400a0e3
	bl       Sub_022581C8             ; 02259CD0 3cf9ffeb
	cmp      r0, #0                   ; 02259CD4 000050e3
	beq      .loc_02259CEC            ; 02259CD8 0300000a
.loc_02259CDC:
	ldr      r0, [r4]                 ; 02259CDC 000094e5
	mov      r1, #6                   ; 02259CE0 0610a0e3
	strb     r1, [r0, #0xa90]         ; 02259CE4 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259CE8 3880bde8
.loc_02259CEC:
	ldr      r0, [r4]                 ; 02259CEC 000094e5
	ldrb     r0, [r0, #0xa90]         ; 02259CF0 900ad0e5
	cmp      r0, #5                   ; 02259CF4 050050e3
	popne    {r3, r4, r5, pc}         ; 02259CF8 3880bd18
	mov      r0, r5                   ; 02259CFC 0500a0e1
	bl       Sub_022581C8             ; 02259D00 30f9ffeb
	cmp      r0, #0                   ; 02259D04 000050e3
	ldreq    r0, [r4]                 ; 02259D08 00009405
	moveq    r1, #0xd                 ; 02259D0C 0d10a003
	strbeq   r1, [r0, #0xa90]         ; 02259D10 901ac005
	pop      {r3, r4, r5, pc}         ; 02259D14 3880bde8
.loc_02259D18:
	bl       Memcpy_02257CE0          ; 02259D18 f0f7ffeb
	cmp      r0, #0                   ; 02259D1C 000050e3
	beq      .loc_02259D2C            ; 02259D20 0100000a
	bl       Sub_02257D48             ; 02259D24 07f8ffeb
	pop      {r3, r4, r5, pc}         ; 02259D28 3880bde8
.loc_02259D2C:
	ldr      r0, [r4]                 ; 02259D2C 000094e5
	ldrb     r0, [r0, #0xa90]         ; 02259D30 900ad0e5
	add      r0, r0, #0xfa            ; 02259D34 fa0080e2
	and      r0, r0, #0xff            ; 02259D38 ff0000e2
	cmp      r0, #1                   ; 02259D3C 010050e3
	pophi    {r3, r4, r5, pc}         ; 02259D40 3880bd88
	mov      r0, #3                   ; 02259D44 0300a0e3
	bl       Sub_022581C8             ; 02259D48 1ef9ffeb
	cmp      r0, #0                   ; 02259D4C 000050e3
	ldreq    r0, [r4]                 ; 02259D50 00009405
	moveq    r1, #0x12                ; 02259D54 1210a003
	strbeq   r1, [r0, #0xa90]         ; 02259D58 901ac005
	pop      {r3, r4, r5, pc}         ; 02259D5C 3880bde8
.loc_02259D60:
	ldr      r0, [r4]                 ; 02259D60 000094e5
	mov      r1, #7                   ; 02259D64 0710a0e3
	strb     r1, [r0, #0xa90]         ; 02259D68 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259D6C 3880bde8
.loc_02259D70:
	bl       Sub_02257E40             ; 02259D70 32f8ffeb
	ldr      r0, [r4]                 ; 02259D74 000094e5
	mov      r1, #1                   ; 02259D78 0110a0e3
	strb     r1, [r0, #0xa90]         ; 02259D7C 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259D80 3880bde8
.loc_02259D84:
	bl       Sub_02258C84             ; 02259D84 befbffeb
	cmp      r0, #0                   ; 02259D88 000050e3
	beq      .loc_02259DAC            ; 02259D8C 0600000a
	cmp      r0, #1                   ; 02259D90 010050e3
	beq      .loc_02259DA4            ; 02259D94 0200000a
	cmp      r0, #3                   ; 02259D98 030050e3
	popeq    {r3, r4, r5, pc}         ; 02259D9C 3880bd08
	b        .loc_02259DBC            ; 02259DA0 050000ea
.loc_02259DA4:
	bl       Format_022594FC          ; 02259DA4 d4fdffeb
	pop      {r3, r4, r5, pc}         ; 02259DA8 3880bde8
.loc_02259DAC:
	ldr      r0, [r4]                 ; 02259DAC 000094e5
	mov      r1, #0x1f                ; 02259DB0 1f10a0e3
	strb     r1, [r0, #0xa90]         ; 02259DB4 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259DB8 3880bde8
.loc_02259DBC:
	ldr      r0, [r4]                 ; 02259DBC 000094e5
	mov      r1, #0x1f                ; 02259DC0 1f10a0e3
	strb     r1, [r0, #0xa90]         ; 02259DC4 901ac0e5
	pop      {r3, r4, r5, pc}         ; 02259DC8 3880bde8
	.word    0x02264068          ; 02259DCC


Sub_02259DD0::
; General logic (not yet identified)
; arm at 0x02259DD0, 0x2C bytes
; calls: Sub_0225A014, Sub_022592FC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02259DD0 08402de9
	bl       Sub_0225A014             ; 02259DD4 8e0000eb
	; func pointer
	ldr      r0, [pc, #0x14]          ; 02259DD8 14009fe5
	bl       Sub_022592FC             ; 02259DDC 46fdffeb
	ldr      r0, [pc, #0x10]          ; 02259DE0 10009fe5
	mov      r1, #8                   ; 02259DE4 0810a0e3
	ldr      r0, [r0]                 ; 02259DE8 000090e5
	strb     r1, [r0, #0xa90]         ; 02259DEC 901ac0e5
	pop      {r3, pc}                 ; 02259DF0 0880bde8
	; func pointer -> Sub_02259FD8
	.word    0x02259FD8          ; 02259DF4
	.word    0x02264068          ; 02259DF8


Sub_02259DFC::
; General logic (not yet identified)
; arm at 0x02259DFC, 0x194 bytes
; calls: Sub_02258C84, DwciMovWhSetupConnect, WifiNet_0225A058, Sub_0225A1A4, Sub_0225A288
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02259DFC 10402de9
	bl       Sub_02258C84             ; 02259E00 9ffbffeb
	cmp      r0, #6                   ; 02259E04 060050e3
	addls    pc, pc, r0, lsl #2       ; 02259E08 00f18f90
	pop      {r4, pc}                 ; 02259E0C 1080bde8
.loc_02259E10:
	pop      {r4, pc}                 ; 02259E10 1080bde8
.loc_02259E14:
	b        .loc_02259E2C            ; 02259E14 040000ea
.loc_02259E18:
	pop      {r4, pc}                 ; 02259E18 1080bde8
.loc_02259E1C:
	pop      {r4, pc}                 ; 02259E1C 1080bde8
.loc_02259E20:
	b        .loc_02259E58            ; 02259E20 0c0000ea
.loc_02259E24:
	b        .loc_02259E58            ; 02259E24 0b0000ea
.loc_02259E28:
	b        .loc_02259E58            ; 02259E28 0a0000ea
.loc_02259E2C:
	ldr      r1, [pc, #0x158]         ; 02259E2C 58119fe5
	mov      r0, #4                   ; 02259E30 0400a0e3
	ldr      r1, [r1]                 ; 02259E34 001091e5
	add      r1, r1, #0x600           ; 02259E38 061c81e2
	ldrh     r3, [r1, #0x48]          ; 02259E3C b834d1e1
	ldrh     r2, [r1, #0x4a]          ; 02259E40 ba24d1e1
	add      r1, r3, #1               ; 02259E44 011083e2
	lsl      r1, r1, #0x10            ; 02259E48 0118a0e1
	lsr      r1, r1, #0x10            ; 02259E4C 2118a0e1
	bl       DwciMovWhSetupConnect    ; 02259E50 d2fcffeb
	pop      {r4, pc}                 ; 02259E54 1080bde8
.loc_02259E58:
	ldr      r4, [pc, #0x12c]         ; 02259E58 2c419fe5
	mov      r0, #0                   ; 02259E5C 0000a0e3
	ldr      r2, [r4]                 ; 02259E60 002094e5
	add      r1, r2, #0x200           ; 02259E64 021c82e2
	ldrh     r1, [r1]                 ; 02259E68 b010d1e1
	ldr      ip, [r2, #0xaa4]         ; 02259E6C a4ca92e5
	lsr      r3, r1, #0x1f            ; 02259E70 a13fa0e1
	rsb      r2, r3, r1, lsl #28      ; 02259E74 012e63e0
	add      r2, r3, r2, ror #28      ; 02259E78 622e83e0
	add      r2, ip, r2, lsl #6       ; 02259E7C 02238ce0
	bl       WifiNet_0225A058         ; 02259E80 740000eb
	bl       Sub_0225A1A4             ; 02259E84 c60000eb
	ldr      r1, [r4]                 ; 02259E88 001094e5
	ldrb     r0, [r1, #0xa90]         ; 02259E8C 900ad1e5
	cmp      r0, #0x1b                ; 02259E90 1b0050e3
	popeq    {r4, pc}                 ; 02259E94 1080bd08
	ldr      r0, [r1, #0x204]         ; 02259E98 040291e5
	cmp      r0, #0x1e0               ; 02259E9C 1e0e50e3
	movhi    r0, #0x1b                ; 02259EA0 1b00a083
	strbhi   r0, [r1, #0xa90]         ; 02259EA4 900ac185
	pophi    {r4, pc}                 ; 02259EA8 1080bd88
	bl       Sub_0225A288             ; 02259EAC f50000eb
	cmp      r0, #0x10                ; 02259EB0 100050e3
	beq      .loc_02259EC4            ; 02259EB4 0200000a
	bl       Sub_0225A288             ; 02259EB8 f20000eb
	cmp      r0, #0x20                ; 02259EBC 200050e3
	bne      .loc_02259EDC            ; 02259EC0 0500001a
.loc_02259EC4:
	bl       Sub_0225A288             ; 02259EC4 ef0000eb
	ldr      r0, [pc, #0xbc]          ; 02259EC8 bc009fe5
	mov      r1, #0xa                 ; 02259ECC 0a10a0e3
	ldr      r0, [r0]                 ; 02259ED0 000090e5
	strb     r1, [r0, #0xa90]         ; 02259ED4 901ac0e5
	pop      {r4, pc}                 ; 02259ED8 1080bde8
.loc_02259EDC:
	bl       Sub_0225A288             ; 02259EDC e90000eb
	cmp      r0, #0x40                ; 02259EE0 400050e3
	ldreq    r0, [r4]                 ; 02259EE4 00009405
	moveq    r1, #0xb                 ; 02259EE8 0b10a003
	strbeq   r1, [r0, #0xa90]         ; 02259EEC 901ac005
	popeq    {r4, pc}                 ; 02259EF0 1080bd08
	bl       Sub_0225A288             ; 02259EF4 e30000eb
	cmp      r0, #0xff                ; 02259EF8 ff0050e3
	ldreq    r0, [r4]                 ; 02259EFC 00009405
	moveq    r1, #0x1b                ; 02259F00 1b10a003
	strbeq   r1, [r0, #0xa90]         ; 02259F04 901ac005
	popeq    {r4, pc}                 ; 02259F08 1080bd08
	bl       Sub_0225A288             ; 02259F0C dd0000eb
	cmp      r0, #0x50                ; 02259F10 500050e3
	ldreq    r0, [r4]                 ; 02259F14 00009405
	moveq    r1, #0x15                ; 02259F18 1510a003
	strbeq   r1, [r0, #0xa90]         ; 02259F1C 901ac005
	popeq    {r4, pc}                 ; 02259F20 1080bd08
	bl       Sub_0225A288             ; 02259F24 d70000eb
	cmp      r0, #0x60                ; 02259F28 600050e3
	ldreq    r0, [r4]                 ; 02259F2C 00009405
	moveq    r1, #0x18                ; 02259F30 1810a003
	strbeq   r1, [r0, #0xa90]         ; 02259F34 901ac005
	popeq    {r4, pc}                 ; 02259F38 1080bd08
	bl       Sub_0225A288             ; 02259F3C d10000eb
	cmp      r0, #0x70                ; 02259F40 700050e3
	ldreq    r0, [r4]                 ; 02259F44 00009405
	moveq    r1, #0x1b                ; 02259F48 1b10a003
	strbeq   r1, [r0, #0xa90]         ; 02259F4C 901ac005
	popeq    {r4, pc}                 ; 02259F50 1080bd08
	bl       Sub_0225A288             ; 02259F54 cb0000eb
	cmp      r0, #0                   ; 02259F58 000050e3
	ldreq    r0, [r4]                 ; 02259F5C 00009405
	moveq    r1, #8                   ; 02259F60 0810a003
	strbeq   r1, [r0, #0xa90]         ; 02259F64 901ac005
	popeq    {r4, pc}                 ; 02259F68 1080bd08
	bl       Sub_0225A288             ; 02259F6C c50000eb
	cmp      r0, #0xbd                ; 02259F70 bd0050e3
	ldr      r0, [r4]                 ; 02259F74 000094e5
	moveq    r1, #9                   ; 02259F78 0910a003
	strbeq   r1, [r0, #0xa90]         ; 02259F7C 901ac005
	movne    r1, #0x1f                ; 02259F80 1f10a013
	strbne   r1, [r0, #0xa90]         ; 02259F84 901ac015
	pop      {r4, pc}                 ; 02259F88 1080bde8
	.word    0x02264068          ; 02259F8C


Sub_02259F90::
; Leaf function (calls nothing)
; arm at 0x02259F90, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02259F90 0c009fe5
	mov      r1, #0xc                 ; 02259F94 0c10a0e3
	ldr      r0, [r0]                 ; 02259F98 000090e5
	strb     r1, [r0, #0xa90]         ; 02259F9C 901ac0e5
	bx       lr                       ; 02259FA0 1eff2fe1
	.word    0x02264068          ; 02259FA4


Format_02259FA8::
; General logic (not yet identified)
; arm at 0x02259FA8, 0x30 bytes, class: format
; calls: Sub_02258C84, Format_022594FC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02259FA8 08402de9
	bl       Sub_02258C84             ; 02259FAC 34fbffeb
	cmp      r0, #1                   ; 02259FB0 010050e3
	movne    r0, #0                   ; 02259FB4 0000a013
	popne    {r3, pc}                 ; 02259FB8 0880bd18
	bl       Format_022594FC          ; 02259FBC 4efdffeb
	ldr      r1, [pc, #0xc]           ; 02259FC0 0c109fe5
	mov      r0, #1                   ; 02259FC4 0100a0e3
	ldr      r1, [r1]                 ; 02259FC8 001091e5
	strb     r0, [r1, #0xa90]         ; 02259FCC 900ac1e5
	pop      {r3, pc}                 ; 02259FD0 0880bde8
	.word    0x02264068          ; 02259FD4


Sub_02259FD8::
; General logic (not yet identified)
; arm at 0x02259FD8, 0x3C bytes
; calls: Sub_02258318, Sub_022582E8
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02259FD8 10402de9
	add      r0, r0, #0xa             ; 02259FDC 0a0080e2
	bl       Sub_02258318             ; 02259FE0 ccf8ffeb
	movs     r4, r0                   ; 02259FE4 0040b0e1
	moveq    r0, #0                   ; 02259FE8 0000a003
	popeq    {r4, pc}                 ; 02259FEC 1080bd08
	bl       Sub_022582E8             ; 02259FF0 bcf8ffeb
	ldr      r1, [pc, #0x14]          ; 02259FF4 14109fe5
	sub      r2, r4, #1               ; 02259FF8 012044e2
	ldr      r1, [r1]                 ; 02259FFC 001091e5
	add      r1, r1, r2, lsl #2       ; 0225A000 021181e0
	str      r0, [r1, #0xaa0]         ; 0225A004 a00a81e5
	mov      r0, #1                   ; 0225A008 0100a0e3
	pop      {r4, pc}                 ; 0225A00C 1080bde8
	.word    0x02264068          ; 0225A010


Sub_0225A014::
; Leaf function (calls nothing)
; arm at 0x0225A014, 0x44 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225A014 70402de9
	ldr      r4, [pc, #0x34]          ; 0225A018 34409fe5
	mov      r6, #0                   ; 0225A01C 0060a0e3
	ldr      r0, [r4]                 ; 0225A020 000094e5
	mov      r5, #0x100               ; 0225A024 015ca0e3
	mov      r1, r6                   ; 0225A028 0610a0e1
	mov      r2, r5                   ; 0225A02C 0520a0e1
	add      r0, r0, #0x100           ; 0225A030 010c80e2
	bl       MiCpuFill8               ; 0225A034 d3b7f6eb
	ldr      r0, [r4]                 ; 0225A038 000094e5
	mov      r1, r6                   ; 0225A03C 0610a0e1
	mov      r2, r5                   ; 0225A040 0520a0e1
	bl       MiCpuFill8               ; 0225A044 cfb7f6eb
	ldr      r0, [r4]                 ; 0225A048 000094e5
	str      r0, [r0, #0xab0]         ; 0225A04C b00a80e5
	pop      {r4, r5, r6, pc}         ; 0225A050 7080bde8
	.word    0x02264068          ; 0225A054


WifiNet_0225A058::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225A058, 0x14C bytes, class: wifi_net
; calls: Sub_02258C84, DWCiMOVWHStepDataSharing, Sub_02258C70, Sub_02259310
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0225A058 f8432de9
	ldr      r3, [pc, #0x13c]         ; 0225A05C 3c319fe5
	ldr      r5, [r3]                 ; 0225A060 005093e5
	ldrb     r4, [r5, #0xa93]         ; 0225A064 934ad5e5
	cmp      r4, #1                   ; 0225A068 010054e3
	bne      .loc_0225A0A0            ; 0225A06C 0b00001a
	ldr      r4, [r5, #0xab0]         ; 0225A070 b04a95e5
	strh     r0, [r4]                 ; 0225A074 b000c4e1
	ldr      r4, [r3]                 ; 0225A078 004093e5
	mov      r0, r2                   ; 0225A07C 0200a0e1
	ldr      r4, [r4, #0xab0]         ; 0225A080 b04a94e5
	mov      r2, #0x40                ; 0225A084 4020a0e3
	strh     r1, [r4, #2]             ; 0225A088 b210c4e1
	ldr      r1, [r3]                 ; 0225A08C 001093e5
	ldr      r1, [r1, #0xab0]         ; 0225A090 b01a91e5
	add      r1, r1, #4               ; 0225A094 041081e2
	bl       MiCpuCopy8               ; 0225A098 18b8f6eb
	b        .loc_0225A0CC            ; 0225A09C 0a0000ea
.loc_0225A0A0:
	ldr      r0, [r5, #0x204]         ; 0225A0A0 040295e5
	mov      r1, #0xbc                ; 0225A0A4 bc10a0e3
	add      r0, r0, #1               ; 0225A0A8 010080e2
	str      r0, [r5, #0x204]         ; 0225A0AC 040285e5
	ldr      r0, [r3]                 ; 0225A0B0 000093e5
	ldr      r0, [r0, #0xab0]         ; 0225A0B4 b00a90e5
	strh     r1, [r0]                 ; 0225A0B8 b010c0e1
	ldr      r0, [r3]                 ; 0225A0BC 000093e5
	ldrb     r1, [r0, #0xa92]         ; 0225A0C0 921ad0e5
	ldr      r0, [r0, #0xab0]         ; 0225A0C4 b00a90e5
	strb     r1, [r0, #4]             ; 0225A0C8 0410c0e5
.loc_0225A0CC:
	bl       Sub_02258C84             ; 0225A0CC ecfaffeb
	cmp      r0, #5                   ; 0225A0D0 050050e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225A0D4 f883bd18
	ldr      r4, [pc, #0xc0]          ; 0225A0D8 c0409fe5
	ldr      r0, [r4]                 ; 0225A0DC 000094e5
	bl       DWCiMOVWHStepDataSharing ; 0225A0E0 94fcffeb
	ldr      r1, [r4]                 ; 0225A0E4 001094e5
	cmp      r0, #0                   ; 0225A0E8 000050e3
	ldreq    r0, [r1, #0x204]         ; 0225A0EC 04029105
	addeq    r0, r0, #4               ; 0225A0F0 04008002
	streq    r0, [r1, #0x204]         ; 0225A0F4 04028105
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225A0F8 f883bd08
	ldrb     r0, [r1, #0xa93]         ; 0225A0FC 930ad1e5
	cmp      r0, #0                   ; 0225A100 000050e3
	ldreq    r0, [r1, #0x204]         ; 0225A104 04029105
	addeq    r0, r0, #1               ; 0225A108 01008002
	streq    r0, [r1, #0x204]         ; 0225A10C 04028105
	beq      .loc_0225A134            ; 0225A110 0700000a
	mov      r0, #0                   ; 0225A114 0000a0e3
	str      r0, [r1, #0x204]         ; 0225A118 040281e5
	bl       Sub_02258C70             ; 0225A11C d3faffeb
	cmp      r0, #3                   ; 0225A120 030050e3
	ldrne    r0, [r4]                 ; 0225A124 00009415
	movne    r1, #0x1b                ; 0225A128 1b10a013
	strbne   r1, [r0, #0xa90]         ; 0225A12C 901ac015
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225A130 f883bd18
.loc_0225A134:
	mov      r7, #0                   ; 0225A134 0070a0e3
	mov      r6, #0x44                ; 0225A138 4460a0e3
	ldr      sb, [pc, #0x5c]          ; 0225A13C 5c909fe5
	mov      r4, r7                   ; 0225A140 0740a0e1
	mov      r5, #1                   ; 0225A144 0150a0e3
	mov      r8, r6                   ; 0225A148 0680a0e1
.loc_0225A14C:
	mov      r0, r7                   ; 0225A14C 0700a0e1
	bl       Sub_02259310             ; 0225A150 6efcffeb
	cmp      r0, #0                   ; 0225A154 000050e3
	ldreq    r0, [sb]                 ; 0225A158 00009905
	addeq    r0, r0, r7, lsl #2       ; 0225A15C 07018000
	streq    r4, [r0, #0x208]         ; 0225A160 08428005
	beq      .loc_0225A188            ; 0225A164 0700000a
	ldr      r1, [sb]                 ; 0225A168 001099e5
	mov      r2, r6                   ; 0225A16C 0620a0e1
	add      r1, r1, #0x100           ; 0225A170 011c81e2
	mla      r1, r7, r8, r1           ; 0225A174 971821e0
	bl       MiCpuCopy8               ; 0225A178 e0b7f6eb
	ldr      r0, [sb]                 ; 0225A17C 000099e5
	add      r0, r0, r7, lsl #2       ; 0225A180 070180e0
	str      r5, [r0, #0x208]         ; 0225A184 085280e5
.loc_0225A188:
	add      r0, r7, #1               ; 0225A188 010087e2
	lsl      r0, r0, #0x10            ; 0225A18C 0008a0e1
	lsr      r7, r0, #0x10            ; 0225A190 2078a0e1
	cmp      r7, #2                   ; 0225A194 020057e3
	blo      .loc_0225A14C            ; 0225A198 ebffff3a
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225A19C f883bde8
	.word    0x02264068          ; 0225A1A0


Sub_0225A1A4::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225A1A4, 0xE4 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225A1A4 f0412de9
	mov      ip, #0                   ; 0225A1A8 00c0a0e3
	ldr      r4, [pc, #0xd0]          ; 0225A1AC d0409fe5
	mov      r0, #1                   ; 0225A1B0 0100a0e3
	mov      r5, ip                   ; 0225A1B4 0c50a0e1
	mov      r1, #0xbc                ; 0225A1B8 bc10a0e3
	mov      r2, ip                   ; 0225A1BC 0c20a0e1
	mov      lr, #0x44                ; 0225A1C0 44e0a0e3
.loc_0225A1C4:
	ldr      r3, [r4]                 ; 0225A1C4 003094e5
	add      r6, r3, ip, lsl #2       ; 0225A1C8 0c6183e0
	ldr      r6, [r6, #0x208]         ; 0225A1CC 086296e5
	cmp      r6, #0                   ; 0225A1D0 000056e3
	beq      .loc_0225A274            ; 0225A1D4 2600000a
	mul      r7, ip, lr               ; 0225A1D8 9c0e07e0
	cmp      ip, #1                   ; 0225A1DC 01005ce3
	add      r8, r3, #0x100           ; 0225A1E0 018c83e2
	bne      .loc_0225A274            ; 0225A1E4 2200001a
	ldrb     r6, [r3, #0xa93]         ; 0225A1E8 936ad3e5
	cmp      r6, #1                   ; 0225A1EC 010056e3
	bne      .loc_0225A244            ; 0225A1F0 1300001a
	ldrh     r6, [r8, r7]             ; 0225A1F4 b76098e1
	cmp      r6, #0x10                ; 0225A1F8 100056e3
	popne    {r4, r5, r6, r7, r8, pc} ; 0225A1FC f081bd18
	ldr      r6, [r3, #0xa94]         ; 0225A200 946a93e5
	add      r6, r6, #1               ; 0225A204 016086e2
	str      r6, [r3, #0xa94]         ; 0225A208 946a83e5
	ldr      r6, [r4]                 ; 0225A20C 006094e5
	ldr      r3, [r6, #0xa94]         ; 0225A210 943a96e5
	tst      r3, #1                   ; 0225A214 010013e3
	bne      .loc_0225A274            ; 0225A218 1500001a
	add      r3, r6, #0x200           ; 0225A21C 023c86e2
	ldrh     r6, [r3]                 ; 0225A220 b060d3e1
	add      r6, r6, #1               ; 0225A224 016086e2
	strh     r6, [r3]                 ; 0225A228 b060c3e1
	ldr      r3, [r4]                 ; 0225A22C 003094e5
	add      r3, r3, #0x200           ; 0225A230 023c83e2
	ldrh     r6, [r3]                 ; 0225A234 b060d3e1
	cmp      r6, #0x24                ; 0225A238 240056e3
	strhhs   r2, [r3]                 ; 0225A23C b020c321
	b        .loc_0225A274            ; 0225A240 0b0000ea
.loc_0225A244:
	add      r3, r3, #0x200           ; 0225A244 023c83e2
	strh     r1, [r3, #2]             ; 0225A248 b210c3e1
	ldrh     r3, [r8, r7]             ; 0225A24C b73098e1
	cmp      r3, #0xbd                ; 0225A250 bd0053e3
	bne      .loc_0225A274            ; 0225A254 0600001a
	ldr      r3, [r4]                 ; 0225A258 003094e5
	strb     r0, [r3, #0xa93]         ; 0225A25C 930ac3e5
	ldr      r3, [r4]                 ; 0225A260 003094e5
	add      r3, r3, #0x200           ; 0225A264 023c83e2
	strh     r5, [r3]                 ; 0225A268 b050c3e1
	ldr      r3, [r4]                 ; 0225A26C 003094e5
	str      r5, [r3, #0xa94]         ; 0225A270 945a83e5
.loc_0225A274:
	add      ip, ip, #1               ; 0225A274 01c08ce2
	cmp      ip, #0x10                ; 0225A278 10005ce3
	blt      .loc_0225A1C4            ; 0225A27C d0ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 0225A280 f081bde8
	.word    0x02264068          ; 0225A284


Sub_0225A288::
; Leaf function (calls nothing)
; arm at 0x0225A288, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 0225A288 0c009fe5
	ldr      r0, [r0]                 ; 0225A28C 000090e5
	add      r0, r0, #0x100           ; 0225A290 010c80e2
	ldrh     r0, [r0, #0x44]          ; 0225A294 b404d0e1
	bx       lr                       ; 0225A298 1eff2fe1
	.word    0x02264068          ; 0225A29C


DwcUtilityLoad::
; References strings: "rom:/dwc/utility.bin" | "%s:/"
; arm at 0x0225A2A0, 0x1B4 bytes, class: wifi_net
; calls: Sub_0225BE48, Sub_0225AE44
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225A2A0 f8402de9
	sub      sp, sp, #0xe8            ; 0225A2A4 e8d04de2
	mov      r0, #0xe8                ; 0225A2A8 e800a0e3
	mov      r1, #4                   ; 0225A2AC 0410a0e3
	bl       Sub_0225BE48             ; 0225A2B0 e40600eb
	ldr      r1, [pc, #0x178]         ; 0225A2B4 78119fe5
	add      r4, sp, #0xa0            ; 0225A2B8 a0408de2
	str      r0, [r1]                 ; 0225A2BC 000081e5
	mov      r0, r4                   ; 0225A2C0 0400a0e1
	bl       Sub_0200B2EC             ; 0225A2C4 08c4f6eb
	; string "rom:/dwc/utility.bin"
	ldr      r1, [pc, #0x168]         ; 0225A2C8 68119fe5
	mov      r0, r4                   ; 0225A2CC 0400a0e1
	bl       Thunk_0200B67C           ; 0225A2D0 e9c4f6eb
	cmp      r0, #0                   ; 0225A2D4 000050e3
	bne      .loc_0225A2E0            ; 0225A2D8 0000001a
	bl       CacheMpu_020076A4        ; 0225A2DC f0b4f6eb
.loc_0225A2E0:
	bl       Sub_02004EC4             ; 0225A2E0 f7aaf6eb
	ldr      r5, [pc, #0x148]         ; 0225A2E4 48519fe5
	add      r7, sp, #0xa0            ; 0225A2E8 a0708de2
	ldr      r1, [r5]                 ; 0225A2EC 001095e5
	strh     r0, [r1, #0xe4]          ; 0225A2F0 b40ec1e1
	mov      r0, r7                   ; 0225A2F4 0700a0e1
	bl       Thunk_0200D180           ; 0225A2F8 a0cbf6eb
	mov      r6, #8                   ; 0225A2FC 0860a0e3
	mov      r4, r0                   ; 0225A300 0040a0e1
	add      r1, sp, #0x18            ; 0225A304 18108de2
	mov      r0, r7                   ; 0225A308 0700a0e1
	mov      r2, r6                   ; 0225A30C 0620a0e1
	bl       Sub_0200B5B0             ; 0225A310 a6c4f6eb
	add      r1, sp, #0x10            ; 0225A314 10108de2
	mov      r2, r6                   ; 0225A318 0620a0e1
	mov      r0, r7                   ; 0225A31C 0700a0e1
	bl       Sub_0200B5B0             ; 0225A320 a2c4f6eb
	mov      r0, r7                   ; 0225A324 0700a0e1
	bl       Sub_0200B4C0             ; 0225A328 64c4f6eb
	ldr      r0, [r5]                 ; 0225A32C 000095e5
	add      r0, r0, #0x88            ; 0225A330 880080e2
	bl       FsSub_0200ACFC           ; 0225A334 70c2f6eb
	ldr      r0, [r5]                 ; 0225A338 000095e5
	; ptr 0x0226047C
	ldr      r1, [pc, #0xf8]          ; 0225A33C f8109fe5
	add      r0, r0, #0x88            ; 0225A340 880080e2
	mov      r2, #3                   ; 0225A344 0320a0e3
	bl       FsSub_0200AD20           ; 0225A348 74c2f6eb
	cmp      r0, #0                   ; 0225A34C 000050e3
	bne      .loc_0225A358            ; 0225A350 0000001a
	bl       CacheMpu_020076A4        ; 0225A354 d2b4f6eb
.loc_0225A358:
	ldr      r5, [pc, #0xd4]          ; 0225A358 d4509fe5
	; func pointer
	ldr      r1, [pc, #0xdc]          ; 0225A35C dc109fe5
	ldr      r0, [r5]                 ; 0225A360 000095e5
	ldr      r2, [pc, #0xd8]          ; 0225A364 d8209fe5
	add      r0, r0, #0x88            ; 0225A368 880080e2
	bl       FsSub_0200CF6C           ; 0225A36C fecaf6eb
	ldr      r0, [sp, #0x18]          ; 0225A370 18009de5
	; func pointer
	ldr      r1, [pc, #0xcc]          ; 0225A374 cc109fe5
	str      r0, [sp]                 ; 0225A378 00008de5
	ldr      r2, [sp, #0x1c]          ; 0225A37C 1c209de5
	; func pointer
	ldr      r0, [pc, #0xc4]          ; 0225A380 c4009fe5
	str      r2, [sp, #4]             ; 0225A384 04208de5
	str      r1, [sp, #8]             ; 0225A388 08108de5
	str      r0, [sp, #0xc]           ; 0225A38C 0c008de5
	ldr      r0, [r5]                 ; 0225A390 000095e5
	ldr      r2, [sp, #0x10]          ; 0225A394 10209de5
	ldr      r3, [sp, #0x14]          ; 0225A398 14309de5
	mov      r1, r4                   ; 0225A39C 0410a0e1
	add      r0, r0, #0x88            ; 0225A3A0 880080e2
	bl       FsSub_0200CE74           ; 0225A3A4 b2caf6eb
	cmp      r0, #0                   ; 0225A3A8 000050e3
	bne      .loc_0225A3B4            ; 0225A3AC 0000001a
	bl       CacheMpu_020076A4        ; 0225A3B0 bbb4f6eb
.loc_0225A3B4:
	ldr      r4, [pc, #0x78]          ; 0225A3B4 78409fe5
	mov      r1, #0                   ; 0225A3B8 0010a0e3
	ldr      r0, [r4]                 ; 0225A3BC 000094e5
	mov      r2, r1                   ; 0225A3C0 0120a0e1
	add      r0, r0, #0x88            ; 0225A3C4 880080e2
	bl       Sub_0200CF8C             ; 0225A3C8 efcaf6eb
	mov      r5, #4                   ; 0225A3CC 0450a0e3
	mov      r1, r5                   ; 0225A3D0 0510a0e1
	mov      r6, r0                   ; 0225A3D4 0060a0e1
	bl       Sub_0225BE48             ; 0225A3D8 9a0600eb
	ldr      r1, [r4]                 ; 0225A3DC 001094e5
	mov      r2, r6                   ; 0225A3E0 0620a0e1
	str      r0, [r1]                 ; 0225A3E4 000081e5
	ldr      r0, [r4]                 ; 0225A3E8 000094e5
	ldr      r1, [r0], #0x88          ; 0225A3EC 881090e4
	bl       Sub_0200CF8C             ; 0225A3F0 e5caf6eb
	ldr      r0, [r4]                 ; 0225A3F4 000094e5
	mov      r2, r5                   ; 0225A3F8 0520a0e1
	add      r1, r0, #4               ; 0225A3FC 041080e2
	mov      r0, #0x20                ; 0225A400 2000a0e3
	bl       Sub_0225AE44             ; 0225A404 8e0200eb
	ldr      r1, [r4]                 ; 0225A408 001094e5
	add      r4, sp, #0x20            ; 0225A40C 20408de2
	str      r0, [r1, #0x84]          ; 0225A410 840081e5
	; string "%s:/"
	ldr      r1, [pc, #0x34]          ; 0225A414 34109fe5
	; ptr 0x0226047C
	ldr      r2, [pc, #0x1c]          ; 0225A418 1c209fe5
	mov      r0, r4                   ; 0225A41C 0400a0e1
	bl       Sub_02004F4C             ; 0225A420 c9aaf6eb
	mov      r0, r4                   ; 0225A424 0400a0e1
	bl       Thunk_0200B698           ; 0225A428 9ac4f6eb
	add      sp, sp, #0xe8            ; 0225A42C e8d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0225A430 f880bde8
	.word    0x0226406C          ; 0225A434
	; ptr to string "rom:/dwc/utility.bin"
	.word    0x022619C8          ; 0225A438
	.word    0x0226047C          ; 0225A43C
	; func pointer -> Sub_0225A4C8
	.word    0x0225A4C8          ; 0225A440
	.word    0x00000602          ; 0225A444
	; func pointer -> Sub_0225A530
	.word    0x0225A530          ; 0225A448
	; func pointer -> Thunk_0225A594
	.word    0x0225A594          ; 0225A44C
	; ptr to string "%s:/"
	.word    0x022619E0          ; 0225A450


DwcSub_0225A454::
; References strings: "rom:/"
; arm at 0x0225A454, 0x74 bytes, class: filesys
; calls: Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225A454 38402de9
	; string "rom:/"
	ldr      r0, [pc, #0x5c]          ; 0225A458 5c009fe5
	bl       Thunk_0200B698           ; 0225A45C 8dc4f6eb
	ldr      r4, [pc, #0x58]          ; 0225A460 58409fe5
	ldr      r0, [r4]                 ; 0225A464 000094e5
	add      r0, r0, #0x88            ; 0225A468 880080e2
	bl       Sub_0200D0CC             ; 0225A46C 16cbf6eb
	ldr      r0, [r4]                 ; 0225A470 000094e5
	add      r0, r0, #0x88            ; 0225A474 880080e2
	bl       Thunk_0200CEE0           ; 0225A478 98caf6eb
	ldr      r0, [r4]                 ; 0225A47C 000094e5
	add      r0, r0, #0x88            ; 0225A480 880080e2
	bl       CacheMpu_0200AE20        ; 0225A484 65c2f6eb
	ldr      r0, [r4]                 ; 0225A488 000094e5
	ldrh     r0, [r0, #0xe4]          ; 0225A48C b40ed0e1
	bl       Sub_02004F1C             ; 0225A490 a1aaf6eb
	ldr      r0, [r4]                 ; 0225A494 000094e5
	mov      r5, #0                   ; 0225A498 0050a0e3
	strh     r5, [r0, #0xe4]          ; 0225A49C b45ec0e1
	ldr      r0, [r4]                 ; 0225A4A0 000094e5
	bl       Sub_0225BE6C             ; 0225A4A4 700600eb
	ldr      r1, [r4]                 ; 0225A4A8 001094e5
	ldr      r0, [pc, #0x10]          ; 0225A4AC 10009fe5
	str      r5, [r1]                 ; 0225A4B0 005081e5
	bl       Sub_0225BE6C             ; 0225A4B4 6c0600eb
	pop      {r3, r4, r5, pc}         ; 0225A4B8 3880bde8
	; ptr to string "rom:/"
	.word    0x022619E8          ; 0225A4BC
	.word    0x0226406C          ; 0225A4C0
	.word    0x0226406C          ; 0225A4C4


Sub_0225A4C8::
; Leaf function (calls nothing)
; arm at 0x0225A4C8, 0x68 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225A4C8 08402de9
	cmp      r1, #1                   ; 0225A4CC 010051e3
	beq      .loc_0225A518            ; 0225A4D0 1000000a
	cmp      r1, #9                   ; 0225A4D4 090051e3
	beq      .loc_0225A4E8            ; 0225A4D8 0200000a
	cmp      r1, #0xa                 ; 0225A4DC 0a0051e3
	beq      .loc_0225A500            ; 0225A4E0 0600000a
	b        .loc_0225A520            ; 0225A4E4 0d0000ea
.loc_0225A4E8:
	ldr      r0, [pc, #0x38]          ; 0225A4E8 38009fe5
	ldr      r0, [r0]                 ; 0225A4EC 000090e5
	ldrh     r0, [r0, #0xe4]          ; 0225A4F0 b40ed0e1
	bl       Sub_0200FC3C             ; 0225A4F4 d0d5f6eb
	mov      r0, #0                   ; 0225A4F8 0000a0e3
	pop      {r3, pc}                 ; 0225A4FC 0880bde8
.loc_0225A500:
	ldr      r0, [pc, #0x20]          ; 0225A500 20009fe5
	ldr      r0, [r0]                 ; 0225A504 000090e5
	ldrh     r0, [r0, #0xe4]          ; 0225A508 b40ed0e1
	bl       CacheMpu_0200FCAC        ; 0225A50C e6d5f6eb
	mov      r0, #0                   ; 0225A510 0000a0e3
	pop      {r3, pc}                 ; 0225A514 0880bde8
.loc_0225A518:
	mov      r0, #4                   ; 0225A518 0400a0e3
	pop      {r3, pc}                 ; 0225A51C 0880bde8
.loc_0225A520:
	ldr      r0, [pc, #4]             ; 0225A520 04009fe5
	pop      {r3, pc}                 ; 0225A524 0880bde8
	.word    0x0226406C          ; 0225A528
	.word    0x00000102          ; 0225A52C


Sub_0225A530::
; Leaf function (calls nothing)
; arm at 0x0225A530, 0x54 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 0225A530 f0402de9
	sub      sp, sp, #0xc             ; 0225A534 0cd04de2
	mov      r7, r0                   ; 0225A538 0070a0e1
	mov      r6, r1                   ; 0225A53C 0160a0e1
	mov      r5, r2                   ; 0225A540 0250a0e1
	mov      r4, r3                   ; 0225A544 0340a0e1
	bl       Thunk_0200D150           ; 0225A548 00cbf6eb
	; func pointer
	ldr      r1, [pc, #0x2c]          ; 0225A54C 2c109fe5
	mov      lr, r0                   ; 0225A550 00e0a0e1
	mov      ip, #1                   ; 0225A554 01c0a0e3
	str      r1, [sp]                 ; 0225A558 00108de5
	mov      r2, r6                   ; 0225A55C 0620a0e1
	mov      r3, r4                   ; 0225A560 0430a0e1
	sub      r0, ip, #2               ; 0225A564 02004ce2
	add      r1, r5, lr               ; 0225A568 0e1085e0
	stmib    sp, {r7, ip}             ; 0225A56C 80108de9
	bl       Sub_02010F08             ; 0225A570 64daf6eb
	mov      r0, #0x100               ; 0225A574 010ca0e3
	add      sp, sp, #0xc             ; 0225A578 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 0225A57C f080bde8
	; func pointer -> Thunk_0225A584
	.word    0x0225A584          ; 0225A580


Thunk_0225A584::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225A584, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0225A584 04c09fe5
	mov      r1, #0                   ; 0225A588 0010a0e3
	bx       ip                       ; 0225A58C 1cff2fe1
	.word    0x0200B0D0          ; 0225A590


Thunk_0225A594::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225A594, 0x8 bytes
; called from 0 known site(s)
	.arm
	mov      r0, #1                   ; 0225A594 0100a0e3
	bx       lr                       ; 0225A598 1eff2fe1


Sub_0225A59C::
; General logic (not yet identified)
; arm at 0x0225A59C, 0x100 bytes
; calls: Sub_0225AEF8, Sub_0225A6D0, Sub_0225BE48, Sub_0225BE6C
; called from 13 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0225A59C f8412de9
	sub      sp, sp, #0x4c            ; 0225A5A0 4cd04de2
	ldr      r3, [pc, #0xe8]          ; 0225A5A4 e8309fe5
	mov      r6, r0                   ; 0225A5A8 0060a0e1
	ldr      r0, [r3]                 ; 0225A5AC 000093e5
	mov      r5, r1                   ; 0225A5B0 0150a0e1
	ldr      r0, [r0, #0x84]          ; 0225A5B4 840090e5
	mov      r4, r2                   ; 0225A5B8 0240a0e1
	bl       Sub_0225AEF8             ; 0225A5BC 4d0200eb
	add      r7, sp, #4               ; 0225A5C0 04708de2
	mov      r0, r7                   ; 0225A5C4 0700a0e1
	bl       Sub_0200B2EC             ; 0225A5C8 47c3f6eb
	mov      r0, r7                   ; 0225A5CC 0700a0e1
	mov      r1, r6                   ; 0225A5D0 0610a0e1
	bl       Thunk_0200B67C           ; 0225A5D4 28c4f6eb
	cmp      r0, #0                   ; 0225A5D8 000050e3
	bne      .loc_0225A5E4            ; 0225A5DC 0000001a
	bl       CacheMpu_020076A4        ; 0225A5E0 2fb4f6eb
.loc_0225A5E4:
	add      r0, sp, #4               ; 0225A5E4 04008de2
	bl       Thunk_0200B68C           ; 0225A5E8 27c4f6eb
	mov      r7, #2                   ; 0225A5EC 0270a0e3
	mov      r8, r0                   ; 0225A5F0 0080a0e1
	cmp      r5, #0                   ; 0225A5F4 000055e3
	; ptr 0x022619F0
	ldr      r1, [pc, #0x98]          ; 0225A5F8 98109fe5
	mov      r0, r6                   ; 0225A5FC 0600a0e1
	mov      r2, r7                   ; 0225A600 0720a0e1
	strne    r8, [r5]                 ; 0225A604 00808515
	bl       Sub_0225A6D0             ; 0225A608 300000eb
	cmp      r0, #0                   ; 0225A60C 000050e3
	sub      r7, r7, #6               ; 0225A610 067047e2
	moveq    r7, r4                   ; 0225A614 0470a001
	mov      r0, r8                   ; 0225A618 0800a0e1
	mov      r1, r7                   ; 0225A61C 0710a0e1
	bl       Sub_0225BE48             ; 0225A620 080600eb
	mov      r1, r0                   ; 0225A624 0010a0e1
	add      r6, sp, #4               ; 0225A628 04608de2
	mov      r2, r8                   ; 0225A62C 0820a0e1
	mov      r0, r6                   ; 0225A630 0600a0e1
	str      r1, [sp]                 ; 0225A634 00108de5
	bl       Sub_0200B5B0             ; 0225A638 dcc3f6eb
	mov      r0, r6                   ; 0225A63C 0600a0e1
	bl       Sub_0200B4C0             ; 0225A640 9ec3f6eb
	cmp      r7, #0                   ; 0225A644 000057e3
	ldrgt    r0, [sp]                 ; 0225A648 00009dc5
	addgt    sp, sp, #0x4c            ; 0225A64C 4cd08dc2
	popgt    {r3, r4, r5, r6, r7, r8, pc} ; 0225A650 f881bdc8
	ldr      r0, [sp]                 ; 0225A654 00009de5
	cmp      r5, #0                   ; 0225A658 000055e3
	ldr      r0, [r0]                 ; 0225A65C 000090e5
	mov      r1, r4                   ; 0225A660 0410a0e1
	lsr      r0, r0, #8               ; 0225A664 2004a0e1
	strne    r0, [r5]                 ; 0225A668 00008515
	bl       Sub_0225BE48             ; 0225A66C f50500eb
	mov      r4, r0                   ; 0225A670 0040a0e1
	ldr      r0, [sp]                 ; 0225A674 00009de5
	mov      r1, r4                   ; 0225A678 0410a0e1
	bl       Sub_0200886C             ; 0225A67C 7ab8f6eb
	add      r0, sp, #0               ; 0225A680 00008de2
	bl       Sub_0225BE6C             ; 0225A684 f80500eb
	mov      r0, r4                   ; 0225A688 0400a0e1
	add      sp, sp, #0x4c            ; 0225A68C 4cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0225A690 f881bde8
	.word    0x0226406C          ; 0225A694
	.word    0x022619F0          ; 0225A698


Sub_0225A69C::
; General logic (not yet identified)
; arm at 0x0225A69C, 0x4 bytes
; called from 13 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0225A69C 0f002de9


Sub_0225A6A0::
; General logic (not yet identified)
; arm at 0x0225A6A0, 0x30 bytes
; calls: Sub_0225BE6C, Sub_0225AEA0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225A6A0 08402de9
	add      r0, sp, #8               ; 0225A6A4 08008de2
	bl       Sub_0225BE6C             ; 0225A6A8 ef0500eb
	ldr      r0, [pc, #0x18]          ; 0225A6AC 18009fe5
	ldr      r1, [sp, #8]             ; 0225A6B0 08109de5
	ldr      r0, [r0]                 ; 0225A6B4 000090e5
	ldr      r0, [r0, #0x84]          ; 0225A6B8 840090e5
	bl       Sub_0225AEA0             ; 0225A6BC f70100eb
	pop      {r3, lr}                 ; 0225A6C0 0840bde8
	add      sp, sp, #0x10            ; 0225A6C4 10d08de2
	bx       lr                       ; 0225A6C8 1eff2fe1
	.word    0x0226406C          ; 0225A6CC


Sub_0225A6D0::
; Leaf function (calls nothing)
; arm at 0x0225A6D0, 0x58 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225A6D0 f8402de9
	mov      r6, r1                   ; 0225A6D4 0160a0e1
	mov      r7, r0                   ; 0225A6D8 0070a0e1
	mov      r5, r2                   ; 0225A6DC 0250a0e1
	bl       Strlen                   ; 0225A6E0 c410f7eb
	mov      r4, r0                   ; 0225A6E4 0040a0e1
	mov      r0, r6                   ; 0225A6E8 0600a0e1
	bl       Strlen                   ; 0225A6EC c110f7eb
	cmp      r4, r5                   ; 0225A6F0 050054e1
	cmpge    r0, r5                   ; 0225A6F4 050050a1
	movlt    r0, #0                   ; 0225A6F8 0000a0b3
	poplt    {r3, r4, r5, r6, r7, pc} ; 0225A6FC f880bdb8
	sub      r1, r0, r5               ; 0225A700 051040e0
	sub      r3, r4, r5               ; 0225A704 053044e0
	mov      r2, r5                   ; 0225A708 0520a0e1
	add      r0, r7, r3               ; 0225A70C 030087e0
	add      r1, r6, r1               ; 0225A710 011086e0
	bl       Strlen_0201C66C          ; 0225A714 d407f7eb
	cmp      r0, #0                   ; 0225A718 000050e3
	moveq    r0, #1                   ; 0225A71C 0100a003
	movne    r0, #0                   ; 0225A720 0000a013
	pop      {r3, r4, r5, r6, r7, pc} ; 0225A724 f880bde8


DwcSub_0225A728::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225A728, 0xD4 bytes
; calls: Sub_0225BE48, Sub_0225AE44, DwcSub_0225C778, DwcSub_0225C9B8, DwcSub_0225C838, DwcSub_0225C828
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225A728 f84f2de9
	mov      r0, #0x450               ; 0225A72C 450ea0e3
	mov      r1, #4                   ; 0225A730 0410a0e3
	bl       Sub_0225BE48             ; 0225A734 c30500eb
	ldr      r5, [pc, #0xb8]          ; 0225A738 b8509fe5
	mov      sb, #0                   ; 0225A73C 0090a0e3
	str      r0, [r5]                 ; 0225A740 000085e5
	mov      r8, #0x20                ; 0225A744 2080a0e3
	mov      r7, #0x10                ; 0225A748 1070a0e3
	mov      r6, #0x40                ; 0225A74C 4060a0e3
	mov      fp, #0x7f                ; 0225A750 7fb0a0e3
	mov      r4, #0x228               ; 0225A754 8a4fa0e3
.loc_0225A758:
	mul      sl, sb, r4               ; 0225A758 99040ae0
	ldr      r1, [r5]                 ; 0225A75C 001095e5
	mov      r0, r8                   ; 0225A760 0800a0e1
	mov      r2, r7                   ; 0225A764 0720a0e1
	add      r1, r1, sl               ; 0225A768 0a1081e0
	bl       Sub_0225AE44             ; 0225A76C b40100eb
	ldr      r1, [r5]                 ; 0225A770 001095e5
	add      r1, r1, sl               ; 0225A774 0a1081e0
	str      r0, [r1, #0x224]         ; 0225A778 240281e5
	bl       DwcSub_0225C778          ; 0225A77C fd0700eb
	ldr      r2, [r5]                 ; 0225A780 002095e5
	mov      r1, r6                   ; 0225A784 0610a0e1
	add      r2, r2, sl               ; 0225A788 0a2082e0
	str      r0, [r2, #0x220]         ; 0225A78C 200282e5
	mov      r0, sb                   ; 0225A790 0900a0e1
	bl       DwcSub_0225C9B8          ; 0225A794 870800eb
	ldr      r2, [r5]                 ; 0225A798 002095e5
	mov      r1, fp                   ; 0225A79C 0b10a0e1
	add      r2, r2, sl               ; 0225A7A0 0a2082e0
	str      r0, [r2, #0x208]         ; 0225A7A4 080282e5
	mov      r0, sb                   ; 0225A7A8 0900a0e1
	bl       DwcSub_0225C9B8          ; 0225A7AC 810800eb
	add      r1, r0, #8               ; 0225A7B0 081080e2
	ldr      r0, [r5]                 ; 0225A7B4 000095e5
	add      r0, r0, sl               ; 0225A7B8 0a0080e0
	str      r1, [r0, #0x218]         ; 0225A7BC 181280e5
	ldr      r0, [r5]                 ; 0225A7C0 000095e5
	add      r1, r0, sl               ; 0225A7C4 0a1080e0
	ldr      r0, [r1, #0x220]         ; 0225A7C8 200291e5
	add      r1, r1, #0x200           ; 0225A7CC 021c81e2
	bl       DwcSub_0225C838          ; 0225A7D0 180800eb
	ldr      r0, [r5]                 ; 0225A7D4 000095e5
	add      r1, r0, sl               ; 0225A7D8 0a1080e0
	ldr      r0, [r1, #0x220]         ; 0225A7DC 200291e5
	add      r1, r1, #0x210           ; 0225A7E0 211e81e2
	bl       DwcSub_0225C828          ; 0225A7E4 0f0800eb
	add      sb, sb, #1               ; 0225A7E8 019089e2
	cmp      sb, #2                   ; 0225A7EC 020059e3
	blt      .loc_0225A758            ; 0225A7F0 d8ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225A7F4 f88fbde8
	.word    0x02264070          ; 0225A7F8


DwcSub_0225A7FC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225A7FC, 0x54 bytes
; calls: DwcSub_0225C7A4, DwcSub_0225AE84, Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225A7FC f8402de9
	ldr      r5, [pc, #0x40]          ; 0225A800 40509fe5
	mov      r6, #0                   ; 0225A804 0060a0e3
	mov      r4, #0x228               ; 0225A808 8a4fa0e3
.loc_0225A80C:
	mul      r7, r6, r4               ; 0225A80C 960407e0
	ldr      r0, [r5]                 ; 0225A810 000095e5
	add      r0, r0, r7               ; 0225A814 070080e0
	ldr      r0, [r0, #0x220]         ; 0225A818 200290e5
	bl       DwcSub_0225C7A4          ; 0225A81C e00700eb
	ldr      r0, [r5]                 ; 0225A820 000095e5
	add      r0, r0, r7               ; 0225A824 070080e0
	ldr      r0, [r0, #0x224]         ; 0225A828 240290e5
	bl       DwcSub_0225AE84          ; 0225A82C 940100eb
	add      r6, r6, #1               ; 0225A830 016086e2
	cmp      r6, #2                   ; 0225A834 020056e3
	blt      .loc_0225A80C            ; 0225A838 f3ffffba
	ldr      r0, [pc, #8]             ; 0225A83C 08009fe5
	bl       Sub_0225BE6C             ; 0225A840 890500eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0225A844 f880bde8
	.word    0x02264070          ; 0225A848
	.word    0x02264070          ; 0225A84C


Sub_0225A850::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225A850, 0x144 bytes
; calls: Sub_0225AEF8, Sub_0225C7F8
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225A850 f84f2de9
	mov      sl, r0                   ; 0225A854 00a0a0e1
	mov      fp, #0x228               ; 0225A858 8abfa0e3
	mul      r7, sl, fp               ; 0225A85C 9a0b07e0
	ldr      r4, [pc, #0x128]         ; 0225A860 28419fe5
	mov      sb, r1                   ; 0225A864 0190a0e1
	ldr      r0, [r4]                 ; 0225A868 000094e5
	mov      r8, r2                   ; 0225A86C 0280a0e1
	add      r0, r0, r7               ; 0225A870 070080e0
	ldr      r0, [r0, #0x224]         ; 0225A874 240290e5
	bl       Sub_0225AEF8             ; 0225A878 9e0100eb
	mov      r5, r0                   ; 0225A87C 0050a0e1
	mov      r0, #1                   ; 0225A880 0100a0e3
	bl       Irq_02004AB0             ; 0225A884 89a8f6eb
	ldr      r1, [r4]                 ; 0225A888 001094e5
	mov      r6, r0                   ; 0225A88C 0060a0e1
	mla      r0, sl, fp, r1           ; 0225A890 9a1b20e0
	cmp      r8, #0                   ; 0225A894 000058e3
	beq      .loc_0225A908            ; 0225A898 1a00000a
	add      r4, r0, #0x200           ; 0225A89C 024c80e2
	add      r0, r0, #0x210           ; 0225A8A0 210e80e2
	cmp      r4, r0                   ; 0225A8A4 000054e1
	beq      .loc_0225A8EC            ; 0225A8A8 0f00000a
	add      r0, r1, r7               ; 0225A8AC 070081e0
	add      r1, r0, #0x210           ; 0225A8B0 211e80e2
.loc_0225A8B4:
	ldrb     r3, [r4, #0xc]           ; 0225A8B4 0c30d4e5
	ldmib    r4, {r0, r8}             ; 0225A8B8 010194e9
	add      r8, r8, r3, lsl #3       ; 0225A8BC 838188e0
	ldr      r2, [r0, #8]             ; 0225A8C0 082090e5
	add      r3, r8, sb, lsl #3       ; 0225A8C4 893188e0
	cmp      r3, r2                   ; 0225A8C8 020053e1
	bhi      .loc_0225A8E0            ; 0225A8CC 0300008a
	mov      r1, r5                   ; 0225A8D0 0510a0e1
	str      r8, [r5, #8]             ; 0225A8D4 088085e5
	bl       Sub_0225C7F8             ; 0225A8D8 c60700eb
	b        .loc_0225A8EC            ; 0225A8DC 020000ea
.loc_0225A8E0:
	mov      r4, r0                   ; 0225A8E0 0040a0e1
	cmp      r0, r1                   ; 0225A8E4 010050e1
	bne      .loc_0225A8B4            ; 0225A8E8 f1ffff1a
.loc_0225A8EC:
	ldr      r0, [pc, #0x9c]          ; 0225A8EC 9c009fe5
	ldr      r0, [r0]                 ; 0225A8F0 000090e5
	add      r0, r0, r7               ; 0225A8F4 070080e0
	add      r0, r0, #0x210           ; 0225A8F8 210e80e2
	cmp      r4, r0                   ; 0225A8FC 000054e1
	bne      .loc_0225A97C            ; 0225A900 1d00001a
	b        .loc_0225A978            ; 0225A904 1b0000ea
.loc_0225A908:
	add      r4, r0, #0x210           ; 0225A908 214e80e2
	add      r0, r0, #0x200           ; 0225A90C 020c80e2
	cmp      r4, r0                   ; 0225A910 000054e1
	beq      .loc_0225A960            ; 0225A914 1100000a
	add      r0, r1, r7               ; 0225A918 070081e0
	add      r0, r0, #0x200           ; 0225A91C 020c80e2
.loc_0225A920:
	ldr      r8, [r4]                 ; 0225A920 008094e5
	ldr      r3, [r4, #8]             ; 0225A924 083094e5
	ldrb     r1, [r8, #0xc]           ; 0225A928 0c10d8e5
	ldr      r2, [r8, #8]             ; 0225A92C 082098e5
	sub      r3, r3, sb, lsl #3       ; 0225A930 893143e0
	add      r1, r2, r1, lsl #3       ; 0225A934 811182e0
	cmp      r3, r1                   ; 0225A938 010053e1
	blo      .loc_0225A954            ; 0225A93C 0400003a
	mov      r0, r4                   ; 0225A940 0400a0e1
	mov      r1, r5                   ; 0225A944 0510a0e1
	str      r3, [r5, #8]             ; 0225A948 083085e5
	bl       Sub_0225C7F8             ; 0225A94C a90700eb
	b        .loc_0225A960            ; 0225A950 020000ea
.loc_0225A954:
	mov      r4, r8                   ; 0225A954 0840a0e1
	cmp      r8, r0                   ; 0225A958 000058e1
	bne      .loc_0225A920            ; 0225A95C efffff1a
.loc_0225A960:
	ldr      r0, [pc, #0x28]          ; 0225A960 28009fe5
	ldr      r0, [r0]                 ; 0225A964 000090e5
	add      r0, r0, r7               ; 0225A968 070080e0
	add      r0, r0, #0x200           ; 0225A96C 020c80e2
	cmp      r4, r0                   ; 0225A970 000054e1
	bne      .loc_0225A97C            ; 0225A974 0000001a
.loc_0225A978:
	bl       CacheMpu_020076A4        ; 0225A978 49b3f6eb
.loc_0225A97C:
	mov      r0, r6                   ; 0225A97C 0600a0e1
	bl       Irq_02004A80             ; 0225A980 3ea8f6eb
	mov      r0, r5                   ; 0225A984 0500a0e1
	strb     sb, [r5, #0xc]           ; 0225A988 0c90c5e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225A98C f88fbde8
	.word    0x02264070          ; 0225A990


Sub_0225A994::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225A994, 0x80 bytes
; calls: Sub_0225C7C0, Sub_0225AEA0
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225A994 38402de9
	mov      r5, r0                   ; 0225A998 0050a0e1
	ldrb     r0, [r5, #0xc]           ; 0225A99C 0c00d5e5
	mov      r4, #0                   ; 0225A9A0 0040a0e3
	mov      r3, r4                   ; 0225A9A4 0430a0e1
	cmp      r0, #0                   ; 0225A9A8 000050e3
	ldr      r2, [r5, #8]             ; 0225A9AC 082095e5
	ble      .loc_0225A9D8            ; 0225A9B0 080000da
	ldr      r0, [pc, #0x50]          ; 0225A9B4 50009fe5
.loc_0225A9B8:
	ldr      r1, [r2]                 ; 0225A9B8 001092e5
	add      r3, r3, #1               ; 0225A9BC 013083e2
	and      r1, r1, r0               ; 0225A9C0 001001e0
	orr      r1, r1, #0x200           ; 0225A9C4 021c81e3
	str      r1, [r2], #8             ; 0225A9C8 081082e4
	ldrb     r1, [r5, #0xc]           ; 0225A9CC 0c10d5e5
	cmp      r3, r1                   ; 0225A9D0 010053e1
	blt      .loc_0225A9B8            ; 0225A9D4 f7ffffba
.loc_0225A9D8:
	mov      r0, r5                   ; 0225A9D8 0500a0e1
	bl       Sub_0225C7C0             ; 0225A9DC 770700eb
	ldr      r0, [pc, #0x28]          ; 0225A9E0 28009fe5
	ldr      r1, [r0]                 ; 0225A9E4 001090e5
	add      r0, r1, #0x228           ; 0225A9E8 8a0f81e2
	cmp      r5, r0                   ; 0225A9EC 000055e1
	movhs    r4, #1                   ; 0225A9F0 0140a023
	mov      r0, #0x228               ; 0225A9F4 8a0fa0e3
	mla      r0, r4, r0, r1           ; 0225A9F8 941020e0
	ldr      r0, [r0, #0x224]         ; 0225A9FC 240290e5
	mov      r1, r5                   ; 0225AA00 0510a0e1
	bl       Sub_0225AEA0             ; 0225AA04 250100eb
	pop      {r3, r4, r5, pc}         ; 0225AA08 3880bde8
	.word    0xC1FFFCFF          ; 0225AA0C
	.word    0x02264070          ; 0225AA10


Thunk_0225AA14::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225AA14, 0xC bytes
; called from 12 known site(s)
	.arm
	ldr      r0, [r0, #8]             ; 0225AA14 080090e5
	add      r0, r0, r1, lsl #3       ; 0225AA18 810180e0
	bx       lr                       ; 0225AA1C 1eff2fe1


Thunk_0225AA20::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225AA20, 0x8 bytes
; called from 1 known site(s)
	.arm
	ldrb     r0, [r0, #0xc]           ; 0225AA20 0c00d0e5
	bx       lr                       ; 0225AA24 1eff2fe1


Memcpy_0225AA28::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225AA28, 0xA4 bytes, class: memcpy
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 0225AA28 10402de9
	cmp      r1, #0                   ; 0225AA2C 000051e3
	ldr      ip, [r0, #8]             ; 0225AA30 08c090e5
	blt      .loc_0225AA74            ; 0225AA34 0e0000ba
	cmp      r2, #0x100               ; 0225AA38 010c52e3
	cmpne    r2, #0x300               ; 0225AA3C 030c5213
	ldr      r0, [pc, #0x80]          ; 0225AA40 80009fe5
	beq      .loc_0225AA5C            ; 0225AA44 0400000a
	ldr      r3, [ip, r1, lsl #3]     ; 0225AA48 81319ce7
	and      r0, r3, r0               ; 0225AA4C 000003e0
	orr      r0, r0, r2               ; 0225AA50 020080e1
	str      r0, [ip, r1, lsl #3]     ; 0225AA54 81018ce7
	pop      {r4, pc}                 ; 0225AA58 1080bde8
.loc_0225AA5C:
	ldr      r4, [ip, r1, lsl #3]     ; 0225AA5C 81419ce7
	and      r0, r4, r0               ; 0225AA60 000004e0
	orr      r0, r0, r2               ; 0225AA64 020080e1
	orr      r0, r0, r3, lsl #25      ; 0225AA68 830c80e1
	str      r0, [ip, r1, lsl #3]     ; 0225AA6C 81018ce7
	pop      {r4, pc}                 ; 0225AA70 1080bde8
.loc_0225AA74:
	ldrb     r4, [r0, #0xc]           ; 0225AA74 0c40d0e5
	mov      r1, #0                   ; 0225AA78 0010a0e3
	cmp      r4, #0                   ; 0225AA7C 000054e3
	pople    {r4, pc}                 ; 0225AA80 1080bdd8
	ldr      lr, [pc, #0x3c]          ; 0225AA84 3ce09fe5
.loc_0225AA88:
	cmp      r2, #0x100               ; 0225AA88 010c52e3
	cmpne    r2, #0x300               ; 0225AA8C 030c5213
	ldrne    r4, [ip, r1, lsl #3]     ; 0225AA90 81419c17
	andne    r4, r4, lr               ; 0225AA94 0e400410
	orrne    r4, r4, r2               ; 0225AA98 02408411
	strne    r4, [ip, r1, lsl #3]     ; 0225AA9C 81418c17
	ldreq    r4, [ip, r1, lsl #3]     ; 0225AAA0 81419c07
	andeq    r4, r4, lr               ; 0225AAA4 0e400400
	orreq    r4, r4, r2               ; 0225AAA8 02408401
	orreq    r4, r4, r3, lsl #25      ; 0225AAAC 834c8401
	streq    r4, [ip, r1, lsl #3]     ; 0225AAB0 81418c07
	ldrb     r4, [r0, #0xc]           ; 0225AAB4 0c40d0e5
	add      r1, r1, #1               ; 0225AAB8 011081e2
	cmp      r1, r4                   ; 0225AABC 040051e1
	blt      .loc_0225AA88            ; 0225AAC0 f0ffffba
	pop      {r4, pc}                 ; 0225AAC4 1080bde8
	.word    0xC1FFFCFF          ; 0225AAC8


Memcpy_0225AACC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225AACC, 0x80 bytes, class: memcpy
; called from 6 known site(s)
	.arm
	push     {r4, lr}                 ; 0225AACC 10402de9
	cmp      r1, #0                   ; 0225AAD0 000051e3
	ldr      ip, [r0, #8]             ; 0225AAD4 08c090e5
	blt      .loc_0225AB04            ; 0225AAD8 090000ba
	ldr      r0, [ip, r1, lsl #3]     ; 0225AADC 81019ce7
	add      lr, ip, r1, lsl #3       ; 0225AAE0 81e18ce0
	bic      r0, r0, #0xc00           ; 0225AAE4 030bc0e3
	orr      r0, r0, r2, lsl #10      ; 0225AAE8 020580e1
	str      r0, [ip, r1, lsl #3]     ; 0225AAEC 81018ce7
	ldrh     r0, [lr, #4]             ; 0225AAF0 b400dee1
	bic      r0, r0, #0xf000          ; 0225AAF4 0f0ac0e3
	orr      r0, r0, r3, lsl #12      ; 0225AAF8 030680e1
	strh     r0, [lr, #4]             ; 0225AAFC b400cee1
	pop      {r4, pc}                 ; 0225AB00 1080bde8
.loc_0225AB04:
	ldrb     r1, [r0, #0xc]           ; 0225AB04 0c10d0e5
	mov      r4, #0                   ; 0225AB08 0040a0e3
	cmp      r1, #0                   ; 0225AB0C 000051e3
	pople    {r4, pc}                 ; 0225AB10 1080bdd8
.loc_0225AB14:
	ldr      r1, [ip, r4, lsl #3]     ; 0225AB14 84119ce7
	add      lr, ip, r4, lsl #3       ; 0225AB18 84e18ce0
	bic      r1, r1, #0xc00           ; 0225AB1C 031bc1e3
	orr      r1, r1, r2, lsl #10      ; 0225AB20 021581e1
	str      r1, [ip, r4, lsl #3]     ; 0225AB24 84118ce7
	ldrh     r1, [lr, #4]             ; 0225AB28 b410dee1
	add      r4, r4, #1               ; 0225AB2C 014084e2
	bic      r1, r1, #0xf000          ; 0225AB30 0f1ac1e3
	orr      r1, r1, r3, lsl #12      ; 0225AB34 031681e1
	strh     r1, [lr, #4]             ; 0225AB38 b410cee1
	ldrb     r1, [r0, #0xc]           ; 0225AB3C 0c10d0e5
	cmp      r4, r1                   ; 0225AB40 010054e1
	blt      .loc_0225AB14            ; 0225AB44 f2ffffba
	pop      {r4, pc}                 ; 0225AB48 1080bde8


Sub_0225AB4C::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225AB4C, 0xD8 bytes
; called from 28 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225AB4C f8402de9
	sub      sp, sp, #0x10            ; 0225AB50 10d04de2
	cmp      r1, #0                   ; 0225AB54 000051e3
	ldr      ip, [r0, #8]             ; 0225AB58 08c090e5
	blt      .loc_0225AB88            ; 0225AB5C 090000ba
	ldr      r4, [ip, r1, lsl #3]     ; 0225AB60 81419ce7
	ldr      r0, [pc, #0xb0]          ; 0225AB64 b0009fe5
	and      r3, r3, #0xff            ; 0225AB68 ff3003e2
	and      r0, r4, r0               ; 0225AB6C 000004e0
	lsl      r2, r2, #0x17            ; 0225AB70 822ba0e1
	orr      r0, r0, r3               ; 0225AB74 030080e1
	orr      r0, r0, r2, lsr #7       ; 0225AB78 a20380e1
	str      r0, [ip, r1, lsl #3]     ; 0225AB7C 81018ce7
	add      sp, sp, #0x10            ; 0225AB80 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0225AB84 f880bde8
.loc_0225AB88:
	ldr      r5, [ip]                 ; 0225AB88 00509ce5
	ldr      r4, [pc, #0x88]          ; 0225AB8C 88409fe5
	and      r1, r3, #0xff            ; 0225AB90 ff1003e2
	and      r5, r5, r4               ; 0225AB94 045005e0
	ldr      r7, [ip]                 ; 0225AB98 00709ce5
	orr      r1, r5, r1               ; 0225AB9C 011085e1
	lsl      r6, r2, #0x17            ; 0225ABA0 826ba0e1
	orr      r1, r1, r6, lsr #7       ; 0225ABA4 a61381e1
	str      r1, [ip]                 ; 0225ABA8 00108ce5
	ldrb     r1, [r0, #0xc]           ; 0225ABAC 0c10d0e5
	ldr      lr, [pc, #0x68]          ; 0225ABB0 68e09fe5
	and      r5, r7, #0xff            ; 0225ABB4 ff5007e2
	cmp      r1, #1                   ; 0225ABB8 010051e3
	and      r6, r7, lr               ; 0225ABBC 0e6007e0
	sub      r3, r3, r5               ; 0225ABC0 053043e0
	addle    sp, sp, #0x10            ; 0225ABC4 10d08dd2
	sub      r2, r2, r6, lsr #16      ; 0225ABC8 262842e0
	mov      r1, #1                   ; 0225ABCC 0110a0e3
	pople    {r3, r4, r5, r6, r7, pc} ; 0225ABD0 f880bdd8
.loc_0225ABD4:
	ldr      r7, [ip, r1, lsl #3]     ; 0225ABD4 81719ce7
	and      r5, r7, #0xff            ; 0225ABD8 ff5007e2
	mov      r6, r7                   ; 0225ABDC 0760a0e1
	and      r7, r7, lr               ; 0225ABE0 0e7007e0
	add      r5, r5, r3               ; 0225ABE4 035085e0
	add      r7, r2, r7, lsr #16      ; 0225ABE8 277882e0
	and      r6, r6, r4               ; 0225ABEC 046006e0
	and      r5, r5, #0xff            ; 0225ABF0 ff5005e2
	lsl      r7, r7, #0x17            ; 0225ABF4 877ba0e1
	orr      r5, r6, r5               ; 0225ABF8 055086e1
	orr      r5, r5, r7, lsr #7       ; 0225ABFC a75385e1
	str      r5, [ip, r1, lsl #3]     ; 0225AC00 81518ce7
	ldrb     r5, [r0, #0xc]           ; 0225AC04 0c50d0e5
	add      r1, r1, #1               ; 0225AC08 011081e2
	cmp      r1, r5                   ; 0225AC0C 050051e1
	blt      .loc_0225ABD4            ; 0225AC10 efffffba
	add      sp, sp, #0x10            ; 0225AC14 10d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0225AC18 f880bde8
	.word    0xFE00FF00          ; 0225AC1C
	.word    0x01FF0000          ; 0225AC20


Memcpy_0225AC24::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225AC24, 0x60 bytes, class: memcpy
; called from 18 known site(s)
	.arm
	push     {r3, lr}                 ; 0225AC24 08402de9
	cmp      r1, #0                   ; 0225AC28 000051e3
	ldr      ip, [r0, #8]             ; 0225AC2C 08c090e5
	blt      .loc_0225AC4C            ; 0225AC30 050000ba
	add      r1, ip, r1, lsl #3       ; 0225AC34 81118ce0
	ldrh     r0, [r1, #4]             ; 0225AC38 b400d1e1
	bic      r0, r0, #0xc00           ; 0225AC3C 030bc0e3
	orr      r0, r0, r2, lsl #10      ; 0225AC40 020580e1
	strh     r0, [r1, #4]             ; 0225AC44 b400c1e1
	pop      {r3, pc}                 ; 0225AC48 0880bde8
.loc_0225AC4C:
	ldrb     r1, [r0, #0xc]           ; 0225AC4C 0c10d0e5
	mov      lr, #0                   ; 0225AC50 00e0a0e3
	cmp      r1, #0                   ; 0225AC54 000051e3
	pople    {r3, pc}                 ; 0225AC58 0880bdd8
.loc_0225AC5C:
	add      r3, ip, lr, lsl #3       ; 0225AC5C 8e318ce0
	ldrh     r1, [r3, #4]             ; 0225AC60 b410d3e1
	add      lr, lr, #1               ; 0225AC64 01e08ee2
	bic      r1, r1, #0xc00           ; 0225AC68 031bc1e3
	orr      r1, r1, r2, lsl #10      ; 0225AC6C 021581e1
	strh     r1, [r3, #4]             ; 0225AC70 b410c3e1
	ldrb     r1, [r0, #0xc]           ; 0225AC74 0c10d0e5
	cmp      lr, r1                   ; 0225AC78 01005ee1
	blt      .loc_0225AC5C            ; 0225AC7C f6ffffba
	pop      {r3, pc}                 ; 0225AC80 0880bde8


Sub_0225AC84::
; Leaf function (calls nothing)
; arm at 0x0225AC84, 0x30 bytes
; called from 17 known site(s)
	.arm
	push     {r3, lr}                 ; 0225AC84 08402de9
	ldr      lr, [r0, #8]             ; 0225AC88 08e090e5
	ldr      r0, [pc, #0x1c]          ; 0225AC8C 1c009fe5
	ldr      ip, [lr, r1, lsl #3]     ; 0225AC90 81c19ee7
	and      r0, ip, r0               ; 0225AC94 00000ce0
	lsr      r0, r0, #0x10            ; 0225AC98 2008a0e1
	str      r0, [r2]                 ; 0225AC9C 000082e5
	ldr      r0, [lr, r1, lsl #3]     ; 0225ACA0 81019ee7
	and      r0, r0, #0xff            ; 0225ACA4 ff0000e2
	str      r0, [r3]                 ; 0225ACA8 000083e5
	pop      {r3, pc}                 ; 0225ACAC 0880bde8
	.word    0x01FF0000          ; 0225ACB0


UiSub_0225ACB4::
; General logic (not yet identified)
; arm at 0x0225ACB4, 0x30 bytes
; calls: Sub_0225A59C
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0225ACB4 18402de9
	sub      sp, sp, #4               ; 0225ACB8 04d04de2
	mov      r4, r0                   ; 0225ACBC 0040a0e1
	mov      r0, r1                   ; 0225ACC0 0100a0e1
	add      r1, sp, #0               ; 0225ACC4 00108de2
	mov      r2, #4                   ; 0225ACC8 0420a0e3
	bl       Sub_0225A59C             ; 0225ACCC 32feffeb
	ldr      r1, [pc, #8]             ; 0225ACD0 08109fe5
	str      r0, [r1, r4, lsl #2]     ; 0225ACD4 040181e7
	add      sp, sp, #4               ; 0225ACD8 04d08de2
	pop      {r3, r4, pc}             ; 0225ACDC 1880bde8
	.word    0x02264074          ; 0225ACE0


Sub_0225ACE4::
; General logic (not yet identified)
; arm at 0x0225ACE4, 0x24 bytes
; calls: Sub_0225A69C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225ACE4 38402de9
	ldr      r4, [pc, #0x14]          ; 0225ACE8 14409fe5
	mov      r5, r0                   ; 0225ACEC 0050a0e1
	ldr      r0, [r4, r5, lsl #2]     ; 0225ACF0 050194e7
	bl       Sub_0225A69C             ; 0225ACF4 68feffeb
	mov      r0, #0                   ; 0225ACF8 0000a0e3
	str      r0, [r4, r5, lsl #2]     ; 0225ACFC 050184e7
	pop      {r3, r4, r5, pc}         ; 0225AD00 3880bde8
	.word    0x02264074          ; 0225AD04


Memcpy_0225AD08::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225AD08, 0x94 bytes, class: memcpy
; called from 14 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0225AD08 f0472de9
	sub      sp, sp, #8               ; 0225AD0C 08d04de2
	ldr      r3, [pc, #0x80]          ; 0225AD10 80309fe5
	mov      r6, r2                   ; 0225AD14 0260a0e1
	ldr      r7, [r3, r0, lsl #2]     ; 0225AD18 007193e7
	lsl      r2, r1, #3               ; 0225AD1C 8121a0e1
	add      r0, r7, r1, lsl #3       ; 0225AD20 810187e0
	ldrh     r4, [r7, r2]             ; 0225AD24 b24097e1
	add      sb, sp, #0               ; 0225AD28 00908de2
	ldr      r3, [r0, #4]             ; 0225AD2C 043090e5
	mov      r5, #0                   ; 0225AD30 0050a0e3
	mov      r0, r5                   ; 0225AD34 0500a0e1
	mov      r1, sb                   ; 0225AD38 0910a0e1
	mov      r2, #8                   ; 0225AD3C 0820a0e3
	add      sl, r7, r3               ; 0225AD40 03a087e0
	bl       Memset_02007EC4          ; 0225AD44 5eb4f6eb
	cmp      r4, #0                   ; 0225AD48 000054e3
	addle    sp, sp, #8               ; 0225AD4C 08d08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225AD50 f087bdd8
	mov      r8, #6                   ; 0225AD54 0680a0e3
	mov      r7, #8                   ; 0225AD58 0870a0e3
.loc_0225AD5C:
	mov      r0, sl                   ; 0225AD5C 0a00a0e1
	mov      r1, sb                   ; 0225AD60 0910a0e1
	mov      r2, r8                   ; 0225AD64 0820a0e1
	bl       Memcpy_02007EA8          ; 0225AD68 4eb4f6eb
	mov      r0, sb                   ; 0225AD6C 0900a0e1
	mov      r1, r6                   ; 0225AD70 0610a0e1
	mov      r2, r7                   ; 0225AD74 0720a0e1
	bl       Memcpy_02007ED8          ; 0225AD78 56b4f6eb
	add      r5, r5, #1               ; 0225AD7C 015085e2
	cmp      r5, r4                   ; 0225AD80 040055e1
	add      sl, sl, #6               ; 0225AD84 06a08ae2
	add      r6, r6, #8               ; 0225AD88 086086e2
	blt      .loc_0225AD5C            ; 0225AD8C f2ffffba
	add      sp, sp, #8               ; 0225AD90 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225AD94 f087bde8
	.word    0x02264074          ; 0225AD98


Sub_0225AD9C::
; General logic (not yet identified)
; arm at 0x0225AD9C, 0x2C bytes
; calls: Sub_0225C94C, Memcpy_0225AD08
; called from 9 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225AD9C 70402de9
	mov      r6, r0                   ; 0225ADA0 0060a0e1
	mov      r5, r1                   ; 0225ADA4 0150a0e1
	bl       Sub_0225C94C             ; 0225ADA8 e70600eb
	mov      r4, r0                   ; 0225ADAC 0040a0e1
	mov      r0, r6                   ; 0225ADB0 0600a0e1
	mov      r1, r5                   ; 0225ADB4 0510a0e1
	mov      r2, r4                   ; 0225ADB8 0420a0e1
	bl       Memcpy_0225AD08          ; 0225ADBC d1ffffeb
	mov      r0, r4                   ; 0225ADC0 0400a0e1
	pop      {r4, r5, r6, pc}         ; 0225ADC4 7080bde8


Sub_0225ADC8::
; General logic (not yet identified)
; arm at 0x0225ADC8, 0x48 bytes
; calls: Sub_0225A850, Thunk_0225AA14, Memcpy_0225AD08
; called from 9 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225ADC8 70402de9
	ldr      r3, [pc, #0x38]          ; 0225ADCC 38309fe5
	mov      r6, r0                   ; 0225ADD0 0060a0e1
	mov      r5, r1                   ; 0225ADD4 0150a0e1
	ldr      r3, [r3, r6, lsl #2]     ; 0225ADD8 063193e7
	lsl      r1, r5, #3               ; 0225ADDC 8511a0e1
	ldrh     r1, [r3, r1]             ; 0225ADE0 b11093e1
	bl       Sub_0225A850             ; 0225ADE4 99feffeb
	mov      r1, #0                   ; 0225ADE8 0010a0e3
	mov      r4, r0                   ; 0225ADEC 0040a0e1
	bl       Thunk_0225AA14           ; 0225ADF0 07ffffeb
	mov      r2, r0                   ; 0225ADF4 0020a0e1
	mov      r0, r6                   ; 0225ADF8 0600a0e1
	mov      r1, r5                   ; 0225ADFC 0510a0e1
	bl       Memcpy_0225AD08          ; 0225AE00 c0ffffeb
	mov      r0, r4                   ; 0225AE04 0400a0e1
	pop      {r4, r5, r6, pc}         ; 0225AE08 7080bde8
	.word    0x02264074          ; 0225AE0C


Sub_0225AE10::
; General logic (not yet identified)
; arm at 0x0225AE10, 0x34 bytes
; calls: Sub_0225BE48
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0225AE10 10402de9
	mov      r4, r0                   ; 0225AE14 0040a0e1
	add      r0, r4, #1               ; 0225AE18 010084e2
	lsl      r0, r0, #2               ; 0225AE1C 0001a0e1
	add      r0, r0, #8               ; 0225AE20 080080e2
	mov      r1, #4                   ; 0225AE24 0410a0e3
	bl       Sub_0225BE48             ; 0225AE28 060400eb
	add      r1, r4, #1               ; 0225AE2C 011084e2
	strh     r1, [r0]                 ; 0225AE30 b010c0e1
	mov      r1, #0                   ; 0225AE34 0010a0e3
	strb     r1, [r0, #2]             ; 0225AE38 0210c0e5
	strb     r1, [r0, #3]             ; 0225AE3C 0310c0e5
	pop      {r4, pc}                 ; 0225AE40 1080bde8


Sub_0225AE44::
; Contains a loop
; arm at 0x0225AE44, 0x40 bytes
; calls: Sub_0225AE10
; called from 7 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225AE44 70402de9
	mov      r6, r0                   ; 0225AE48 0060a0e1
	mov      r5, r1                   ; 0225AE4C 0150a0e1
	mov      r4, r2                   ; 0225AE50 0240a0e1
	bl       Sub_0225AE10             ; 0225AE54 edffffeb
	cmp      r6, #0                   ; 0225AE58 000056e3
	mov      r2, #0                   ; 0225AE5C 0020a0e3
	ble      .loc_0225AE7C            ; 0225AE60 050000da
.loc_0225AE64:
	add      r1, r0, r2, lsl #2       ; 0225AE64 021180e0
	add      r2, r2, #1               ; 0225AE68 012082e2
	str      r5, [r1, #4]             ; 0225AE6C 045081e5
	cmp      r2, r6                   ; 0225AE70 060052e1
	add      r5, r5, r4               ; 0225AE74 045085e0
	blt      .loc_0225AE64            ; 0225AE78 f9ffffba
.loc_0225AE7C:
	strb     r6, [r0, #3]             ; 0225AE7C 0360c0e5
	pop      {r4, r5, r6, pc}         ; 0225AE80 7080bde8


DwcSub_0225AE84::
; General logic (not yet identified)
; arm at 0x0225AE84, 0x4 bytes
; called from 3 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0225AE84 0f002de9


Sub_0225AE88::
; General logic (not yet identified)
; arm at 0x0225AE88, 0x18 bytes
; calls: Sub_0225BE6C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225AE88 08402de9
	add      r0, sp, #8               ; 0225AE8C 08008de2
	bl       Sub_0225BE6C             ; 0225AE90 f50300eb
	pop      {r3, lr}                 ; 0225AE94 0840bde8
	add      sp, sp, #0x10            ; 0225AE98 10d08de2
	bx       lr                       ; 0225AE9C 1eff2fe1


Sub_0225AEA0::
; Leaf function (calls nothing)
; arm at 0x0225AEA0, 0x58 bytes
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225AEA0 f8402de9
	mov      r5, r0                   ; 0225AEA4 0050a0e1
	mov      r0, #1                   ; 0225AEA8 0100a0e3
	mov      r4, r1                   ; 0225AEAC 0140a0e1
	bl       Irq_02004AB0             ; 0225AEB0 fea6f6eb
	ldrb     r2, [r5, #3]             ; 0225AEB4 0320d5e5
	mov      r6, r0                   ; 0225AEB8 0060a0e1
	ldrh     r1, [r5]                 ; 0225AEBC b010d5e1
	add      r0, r2, #1               ; 0225AEC0 010082e2
	bl       Math_020012F4            ; 0225AEC4 0a99f6eb
	ldrb     r1, [r5, #2]             ; 0225AEC8 0210d5e5
	mov      r7, r0                   ; 0225AECC 0070a0e1
	cmp      r7, r1                   ; 0225AED0 010057e1
	bne      .loc_0225AEDC            ; 0225AED4 0000001a
	bl       CacheMpu_020076A4        ; 0225AED8 f1b1f6eb
.loc_0225AEDC:
	ldrb     r1, [r5, #3]             ; 0225AEDC 0310d5e5
	mov      r0, r6                   ; 0225AEE0 0600a0e1
	add      r1, r5, r1, lsl #2       ; 0225AEE4 011185e0
	str      r4, [r1, #4]             ; 0225AEE8 044081e5
	strb     r7, [r5, #3]             ; 0225AEEC 0370c5e5
	bl       Irq_02004A80             ; 0225AEF0 e2a6f6eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0225AEF4 f880bde8


Sub_0225AEF8::
; Leaf function (calls nothing)
; arm at 0x0225AEF8, 0x58 bytes
; called from 7 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225AEF8 70402de9
	mov      r6, r0                   ; 0225AEFC 0060a0e1
	mov      r0, #1                   ; 0225AF00 0100a0e3
	mov      r4, #0                   ; 0225AF04 0040a0e3
	bl       Irq_02004AB0             ; 0225AF08 e8a6f6eb
	ldrb     r2, [r6, #3]             ; 0225AF0C 0320d6e5
	ldrb     r1, [r6, #2]             ; 0225AF10 0210d6e5
	mov      r5, r0                   ; 0225AF14 0050a0e1
	cmp      r1, r2                   ; 0225AF18 020051e1
	beq      .loc_0225AF40            ; 0225AF1C 0700000a
	ldrh     r1, [r6]                 ; 0225AF20 b010d6e1
	add      r0, r2, r1               ; 0225AF24 010082e0
	sub      r0, r0, #1               ; 0225AF28 010040e2
	bl       Math_020012F4            ; 0225AF2C f098f6eb
	and      r1, r0, #0xff            ; 0225AF30 ff1000e2
	strb     r0, [r6, #3]             ; 0225AF34 0300c6e5
	add      r0, r6, r1, lsl #2       ; 0225AF38 010186e0
	ldr      r4, [r0, #4]             ; 0225AF3C 044090e5
.loc_0225AF40:
	mov      r0, r5                   ; 0225AF40 0500a0e1
	bl       Irq_02004A80             ; 0225AF44 cda6f6eb
	mov      r0, r4                   ; 0225AF48 0400a0e1
	pop      {r4, r5, r6, pc}         ; 0225AF4C 7080bde8


DwcSub_0225AF50::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; arm at 0x0225AF50, 0x50 bytes, class: display
; calls: Sub_0225BE48
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225AF50 70402de9
	mov      r0, #0x18                ; 0225AF54 1800a0e3
	mov      r1, #4                   ; 0225AF58 0410a0e3
	bl       Sub_0225BE48             ; 0225AF5C b90300eb
	ldr      r1, [pc, #0x30]          ; 0225AF60 30109fe5
	mov      r5, #0x3f                ; 0225AF64 3f50a0e3
	mov      r4, #0x10                ; 0225AF68 1040a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r6, [pc, #0x28]          ; 0225AF6C 28609fe5
	str      r0, [r1]                 ; 0225AF70 000081e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r0, r6                   ; 0225AF74 0600a0e1
	mov      r1, r5                   ; 0225AF78 0510a0e1
	mov      r2, r4                   ; 0225AF7C 0420a0e1
	bl       #0x2001b20               ; 0225AF80 e69af6eb
	mov      r1, r5                   ; 0225AF84 0510a0e1
	mov      r2, r4                   ; 0225AF88 0420a0e1
	; HW: Engine B display regs
	add      r0, r6, #0x1000          ; 0225AF8C 010a86e2
	bl       #0x2001b20               ; 0225AF90 e29af6eb
	pop      {r4, r5, r6, pc}         ; 0225AF94 7080bde8
	.word    0x0226407C          ; 0225AF98
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000050          ; 0225AF9C


DwcSub_0225AFA0::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225AFA0, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 0225AFA0 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 0225AFA4 04c09fe5
	bx       ip                       ; 0225AFA8 1cff2fe1
	.word    0x0226407C          ; 0225AFAC
	; func pointer -> Sub_0225BE6C
	.word    0x0225BE6C          ; 0225AFB0


Sub_0225AFB4::
; Leaf function (calls nothing)
; arm at 0x0225AFB4, 0x24 bytes
; called from 92 known site(s)
	.arm
	cmp      r0, #1                   ; 0225AFB4 010050e3
	ldreq    r0, [pc, #0x14]          ; 0225AFB8 14009f05
	ldreq    r0, [r0]                 ; 0225AFBC 00009005
	ldrne    r0, [pc, #0xc]           ; 0225AFC0 0c009f15
	ldrne    r0, [r0]                 ; 0225AFC4 00009015
	addne    r0, r0, #0xc             ; 0225AFC8 0c008012
	ldrb     r0, [r0, #9]             ; 0225AFCC 0900d0e5
	bx       lr                       ; 0225AFD0 1eff2fe1
	.word    0x0226407C          ; 0225AFD4


Display_0225AFD8::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; arm at 0x0225AFD8, 0xC8 bytes, class: display
; calls: Sub_0225D0B4
; called from 68 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225AFD8 f8402de9
	; ptr 0x02260488
	ldr      r4, [pc, #0xa8]          ; 0225AFDC a8409fe5
	mov      r6, r0                   ; 0225AFE0 0060a0e1
	ldrb     r0, [r4, #3]             ; 0225AFE4 0300d4e5
	ldrb     lr, [r4]                 ; 0225AFE8 00e0d4e5
	ldrb     ip, [r4, #1]             ; 0225AFEC 01c0d4e5
	strb     r0, [sp, #3]             ; 0225AFF0 0300cde5
	cmp      r1, #1                   ; 0225AFF4 010051e3
	ldrb     r7, [r4, #2]             ; 0225AFF8 0270d4e5
	ldreq    r0, [pc, #0x8c]          ; 0225AFFC 8c009f05
	mov      r5, r3                   ; 0225B000 0350a0e1
	ldreq    r4, [r0]                 ; 0225B004 00409005
	ldrne    r0, [pc, #0x80]          ; 0225B008 80009f15
	strb     lr, [sp]                 ; 0225B00C 00e0cde5
	ldrne    r0, [r0]                 ; 0225B010 00009015
	strb     ip, [sp, #1]             ; 0225B014 01c0cde5
	addne    r4, r0, #0xc             ; 0225B018 0c408012
	ldrb     r0, [r4, #9]             ; 0225B01C 0900d4e5
	strb     r7, [sp, #2]             ; 0225B020 0270cde5
	cmp      r0, #0                   ; 0225B024 000050e3
	movne    r0, #0                   ; 0225B028 0000a013
	popne    {r3, r4, r5, r6, r7, pc} ; 0225B02C f880bd18
	add      r0, sp, #0               ; 0225B030 00008de2
	cmp      r1, #1                   ; 0225B034 010051e3
	mov      r1, r2                   ; 0225B038 0210a0e1
	ldrsb    r2, [r0, r6]             ; 0225B03C d62090e1
	bne      .loc_0225B04C            ; 0225B040 0100001a
	; HW: Engine B display regs
	ldr      r0, [pc, #0x48]          ; 0225B044 48009fe5
	b        .loc_0225B050            ; 0225B048 000000ea
.loc_0225B04C:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x44]          ; 0225B04C 44009fe5
.loc_0225B050:
	bl       #0x2001b20               ; 0225B050 b29af6eb
	mov      r7, #1                   ; 0225B054 0170a0e3
	; func pointer
	ldr      r1, [pc, #0x3c]          ; 0225B058 3c109fe5
	mov      r0, r7                   ; 0225B05C 0700a0e1
	mov      r2, r4                   ; 0225B060 0420a0e1
	mov      r3, #0xc8                ; 0225B064 c830a0e3
	bl       Sub_0225D0B4             ; 0225B068 110800eb
	str      r0, [r4]                 ; 0225B06C 000084e5
	mov      r0, #0                   ; 0225B070 0000a0e3
	strh     r0, [r4, #4]             ; 0225B074 b400c4e1
	strb     r6, [r4, #8]             ; 0225B078 0860c4e5
	strh     r5, [r4, #6]             ; 0225B07C b650c4e1
	mov      r0, r7                   ; 0225B080 0700a0e1
	strb     r7, [r4, #9]             ; 0225B084 0970c4e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0225B088 f880bde8
	.word    0x02260488          ; 0225B08C
	.word    0x0226407C          ; 0225B090
	; HW: Engine B display regs
	.word    0x04001050          ; 0225B094
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000050          ; 0225B098
	; func pointer -> Display_0225B0A0
	.word    0x0225B0A0          ; 0225B09C


Display_0225B0A0::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; arm at 0x0225B0A0, 0x124 bytes, class: display
; calls: Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0225B0A0 f0472de9
	sub      sp, sp, #8               ; 0225B0A4 08d04de2
	; ptr 0x02260484
	ldr      r3, [pc, #0x100]         ; 0225B0A8 00319fe5
	; ptr 0x02260480
	ldr      r2, [pc, #0x100]         ; 0225B0AC 00219fe5
	mov      r4, r1                   ; 0225B0B0 0140a0e1
	ldrsh    r1, [r4, #4]             ; 0225B0B4 f410d4e1
	ldrb     sb, [r3]                 ; 0225B0B8 0090d3e5
	ldrb     r8, [r3, #1]             ; 0225B0BC 0180d3e5
	ldrb     r7, [r3, #2]             ; 0225B0C0 0270d3e5
	ldrb     r6, [r3, #3]             ; 0225B0C4 0360d3e5
	ldrb     lr, [r2]                 ; 0225B0C8 00e0d2e5
	ldrb     ip, [r2, #1]             ; 0225B0CC 01c0d2e5
	ldrb     r3, [r2, #2]             ; 0225B0D0 0230d2e5
	ldrb     r2, [r2, #3]             ; 0225B0D4 0320d2e5
	add      r5, r1, #1               ; 0225B0D8 015081e2
	strb     r6, [sp, #7]             ; 0225B0DC 0760cde5
	strh     r5, [r4, #4]             ; 0225B0E0 b450c4e1
	ldrsh    sl, [r4, #4]             ; 0225B0E4 f4a0d4e1
	mov      r5, r0                   ; 0225B0E8 0050a0e1
	ldrh     r1, [r4, #6]             ; 0225B0EC b610d4e1
	lsl      r0, sl, #4               ; 0225B0F0 0a02a0e1
	strb     sb, [sp, #4]             ; 0225B0F4 0490cde5
	strb     r8, [sp, #5]             ; 0225B0F8 0580cde5
	strb     r7, [sp, #6]             ; 0225B0FC 0670cde5
	strb     lr, [sp]                 ; 0225B100 00e0cde5
	strb     ip, [sp, #1]             ; 0225B104 01c0cde5
	strb     r3, [sp, #2]             ; 0225B108 0230cde5
	strb     r2, [sp, #3]             ; 0225B10C 0320cde5
	add      r6, sp, #4               ; 0225B110 04608de2
	bl       Math_020012B8            ; 0225B114 6798f6eb
	ldrb     r2, [r4, #8]             ; 0225B118 0820d4e5
	mov      r1, r0                   ; 0225B11C 0010a0e1
	ldrb     r0, [r6, r2]             ; 0225B120 0200d6e7
	tst      r0, #1                   ; 0225B124 010010e3
	rsbne    r1, r1, #0x10            ; 0225B128 10106112
	tst      r0, #0x10                ; 0225B12C 100010e3
	ldr      r0, [pc, #0x80]          ; 0225B130 80009fe5
	rsbne    r1, r1, #0               ; 0225B134 00106112
	ldr      r0, [r0]                 ; 0225B138 000090e5
	cmp      r4, r0                   ; 0225B13C 000054e1
	bne      .loc_0225B14C            ; 0225B140 0100001a
	; HW: Engine B display regs
	ldr      r0, [pc, #0x70]          ; 0225B144 70009fe5
	b        .loc_0225B150            ; 0225B148 000000ea
.loc_0225B14C:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x6c]          ; 0225B14C 6c009fe5
.loc_0225B150:
	bl       #0x2001b44               ; 0225B150 7b9af6eb
	ldrsh    r1, [r4, #4]             ; 0225B154 f410d4e1
	ldrh     r0, [r4, #6]             ; 0225B158 b600d4e1
	cmp      r1, r0                   ; 0225B15C 000051e1
	addlt    sp, sp, #8               ; 0225B160 08d08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225B164 f087bdb8
	ldr      r0, [pc, #0x48]          ; 0225B168 48009fe5
	ldrb     r2, [r4, #8]             ; 0225B16C 0820d4e5
	ldr      r0, [r0]                 ; 0225B170 000090e5
	add      r1, sp, #0               ; 0225B174 00108de2
	cmp      r4, r0                   ; 0225B178 000054e1
	bne      .loc_0225B188            ; 0225B17C 0100001a
	; HW: Engine B display regs
	ldr      r0, [pc, #0x34]          ; 0225B180 34009fe5
	b        .loc_0225B18C            ; 0225B184 000000ea
.loc_0225B188:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x30]          ; 0225B188 30009fe5
.loc_0225B18C:
	ldrsb    r1, [r1, r2]             ; 0225B18C d21091e1
	bl       #0x2001b44               ; 0225B190 6b9af6eb
	mov      r2, #0                   ; 0225B194 0020a0e3
	mov      r1, r5                   ; 0225B198 0510a0e1
	mov      r0, #1                   ; 0225B19C 0100a0e3
	strb     r2, [r4, #9]             ; 0225B1A0 0920c4e5
	bl       Sub_0225D158             ; 0225B1A4 eb0700eb
	add      sp, sp, #8               ; 0225B1A8 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225B1AC f087bde8
	.word    0x02260484          ; 0225B1B0
	.word    0x02260480          ; 0225B1B4
	.word    0x0226407C          ; 0225B1B8
	; HW: Engine B display regs
	.word    0x04001050          ; 0225B1BC
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000050          ; 0225B1C0


Sub_0225B1C4::
; General logic (not yet identified)
; arm at 0x0225B1C4, 0x5C bytes
; calls: Sub_0225D0B4
; called from 24 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225B1C4 70402de9
	ldr      r1, [pc, #0x48]          ; 0225B1C8 48109fe5
	mov      r6, r0                   ; 0225B1CC 0060a0e1
	ldr      r5, [r1]                 ; 0225B1D0 005091e5
	ldrb     r0, [r5, #9]             ; 0225B1D4 0900d5e5
	cmp      r0, #0                   ; 0225B1D8 000050e3
	movne    r0, #0                   ; 0225B1DC 0000a013
	popne    {r4, r5, r6, pc}         ; 0225B1E0 7080bd18
	mov      r4, #1                   ; 0225B1E4 0140a0e3
	; func pointer
	ldr      r1, [pc, #0x2c]          ; 0225B1E8 2c109fe5
	mov      r0, r4                   ; 0225B1EC 0400a0e1
	mov      r2, r5                   ; 0225B1F0 0520a0e1
	mov      r3, #0xc8                ; 0225B1F4 c830a0e3
	bl       Sub_0225D0B4             ; 0225B1F8 ad0700eb
	str      r0, [r5]                 ; 0225B1FC 000085e5
	mov      r0, #0                   ; 0225B200 0000a0e3
	strh     r0, [r5, #4]             ; 0225B204 b400c5e1
	strh     r6, [r5, #6]             ; 0225B208 b660c5e1
	mov      r0, r4                   ; 0225B20C 0400a0e1
	strb     r4, [r5, #9]             ; 0225B210 0940c5e5
	pop      {r4, r5, r6, pc}         ; 0225B214 7080bde8
	.word    0x0226407C          ; 0225B218
	; func pointer -> Sub_0225B220
	.word    0x0225B220          ; 0225B21C


Sub_0225B220::
; General logic (not yet identified)
; arm at 0x0225B220, 0x38 bytes
; calls: Sub_0225D158
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225B220 08402de9
	ldrsh    r3, [r1, #4]             ; 0225B224 f430d1e1
	ldrh     r2, [r1, #6]             ; 0225B228 b620d1e1
	add      r3, r3, #1               ; 0225B22C 013083e2
	strh     r3, [r1, #4]             ; 0225B230 b430c1e1
	ldrsh    r3, [r1, #4]             ; 0225B234 f430d1e1
	cmp      r3, r2                   ; 0225B238 020053e1
	poplt    {r3, pc}                 ; 0225B23C 0880bdb8
	mov      r2, #0                   ; 0225B240 0020a0e3
	strb     r2, [r1, #9]             ; 0225B244 0920c1e5
	mov      r1, r0                   ; 0225B248 0010a0e1
	mov      r0, #1                   ; 0225B24C 0100a0e3
	bl       Sub_0225D158             ; 0225B250 c00700eb
	pop      {r3, pc}                 ; 0225B254 0880bde8


DwcSub_0225B258::
; Contains a loop
; arm at 0x0225B258, 0xE0 bytes
; calls: Sub_0225BE48, Sub_0225AE44, Thunk_022468FC, Sub_0225A59C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225B258 f0412de9
	mov      r0, #0x680               ; 0225B25C 1a0da0e3
	mov      r1, #4                   ; 0225B260 0410a0e3
	bl       Sub_0225BE48             ; 0225B264 f70200eb
	ldr      r4, [pc, #0xbc]          ; 0225B268 bc409fe5
	add      r1, r0, #0x10            ; 0225B26C 101080e2
	str      r0, [r4]                 ; 0225B270 000084e5
	mov      r0, #0x20                ; 0225B274 2000a0e3
	mov      r2, #0x30                ; 0225B278 3020a0e3
	bl       Sub_0225AE44             ; 0225B27C f0feffeb
	ldr      r1, [r4]                 ; 0225B280 001094e5
	str      r0, [r1, #0x670]         ; 0225B284 700681e5
	bl       Thunk_022468FC           ; 0225B288 9badffeb
	cmp      r0, #6                   ; 0225B28C 060050e3
	mov      r8, #0                   ; 0225B290 0080a0e3
	mov      r5, #4                   ; 0225B294 0450a0e3
	bne      .loc_0225B2E4            ; 0225B298 1100001a
	; ptr 0x022619F4
	ldr      r7, [pc, #0x8c]          ; 0225B29C 8c709fe5
	mov      r6, r8                   ; 0225B2A0 0860a0e1
.loc_0225B2A4:
	ldr      r0, [r7, r8, lsl #2]     ; 0225B2A4 080197e7
	mov      r1, r6                   ; 0225B2A8 0610a0e1
	mov      r2, r5                   ; 0225B2AC 0520a0e1
	bl       Sub_0225A59C             ; 0225B2B0 b9fcffeb
	ldr      r1, [r4]                 ; 0225B2B4 001094e5
	add      r1, r1, r8, lsl #2       ; 0225B2B8 081181e0
	str      r0, [r1, #0x674]         ; 0225B2BC 740681e5
	ldr      r2, [r4]                 ; 0225B2C0 002094e5
	add      r0, r2, r8, lsl #2       ; 0225B2C4 080182e0
	ldr      r1, [r0, #0x674]         ; 0225B2C8 741690e5
	add      r0, r2, r8, lsl #3       ; 0225B2CC 880182e0
	bl       CacheMpu_0202CD18        ; 0225B2D0 9046f7eb
	add      r8, r8, #1               ; 0225B2D4 018088e2
	cmp      r8, #2                   ; 0225B2D8 020058e3
	blt      .loc_0225B2A4            ; 0225B2DC f0ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 0225B2E0 f081bde8
.loc_0225B2E4:
	; ptr 0x022619FC
	ldr      r7, [pc, #0x48]          ; 0225B2E4 48709fe5
	mov      r6, r8                   ; 0225B2E8 0860a0e1
.loc_0225B2EC:
	ldr      r0, [r7, r8, lsl #2]     ; 0225B2EC 080197e7
	mov      r1, r6                   ; 0225B2F0 0610a0e1
	mov      r2, r5                   ; 0225B2F4 0520a0e1
	bl       Sub_0225A59C             ; 0225B2F8 a7fcffeb
	ldr      r1, [r4]                 ; 0225B2FC 001094e5
	add      r1, r1, r8, lsl #2       ; 0225B300 081181e0
	str      r0, [r1, #0x674]         ; 0225B304 740681e5
	ldr      r2, [r4]                 ; 0225B308 002094e5
	add      r0, r2, r8, lsl #2       ; 0225B30C 080182e0
	ldr      r1, [r0, #0x674]         ; 0225B310 741690e5
	add      r0, r2, r8, lsl #3       ; 0225B314 880182e0
	bl       CacheMpu_0202CD18        ; 0225B318 7e46f7eb
	add      r8, r8, #1               ; 0225B31C 018088e2
	cmp      r8, #2                   ; 0225B320 020058e3
	blt      .loc_0225B2EC            ; 0225B324 f0ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 0225B328 f081bde8
	.word    0x02264080          ; 0225B32C
	.word    0x022619F4          ; 0225B330
	.word    0x022619FC          ; 0225B334


DwcSub_0225B338::
; Contains a loop
; arm at 0x0225B338, 0x4C bytes
; calls: Sub_0225A69C, DwcSub_0225AE84, Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225B338 38402de9
	ldr      r4, [pc, #0x38]          ; 0225B33C 38409fe5
	mov      r5, #0                   ; 0225B340 0050a0e3
.loc_0225B344:
	ldr      r0, [r4]                 ; 0225B344 000094e5
	add      r0, r0, r5, lsl #2       ; 0225B348 050180e0
	ldr      r0, [r0, #0x674]         ; 0225B34C 740690e5
	bl       Sub_0225A69C             ; 0225B350 d1fcffeb
	add      r5, r5, #1               ; 0225B354 015085e2
	cmp      r5, #2                   ; 0225B358 020055e3
	blt      .loc_0225B344            ; 0225B35C f8ffffba
	ldr      r0, [pc, #0x14]          ; 0225B360 14009fe5
	ldr      r0, [r0]                 ; 0225B364 000090e5
	ldr      r0, [r0, #0x670]         ; 0225B368 700690e5
	bl       DwcSub_0225AE84          ; 0225B36C c4feffeb
	ldr      r0, [pc, #8]             ; 0225B370 08009fe5
	bl       Sub_0225BE6C             ; 0225B374 bc0200eb
	pop      {r3, r4, r5, pc}         ; 0225B378 3880bde8
	.word    0x02264080          ; 0225B37C
	.word    0x02264080          ; 0225B380


GfxMem_0225B384::
; Accesses hardware: VRAM
; Uses multiply instructions
; arm at 0x0225B384, 0xDC bytes, class: gfx_mem
; calls: Sub_0225AEF8, Sub_0225CA90
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225B384 f0412de9
	sub      sp, sp, #8               ; 0225B388 08d04de2
	ldr      r4, [pc, #0xc8]          ; 0225B38C c8409fe5
	mov      r7, r0                   ; 0225B390 0070a0e1
	ldr      r0, [r4]                 ; 0225B394 000094e5
	mov      r6, r1                   ; 0225B398 0160a0e1
	ldr      r0, [r0, #0x670]         ; 0225B39C 700690e5
	mov      r5, r2                   ; 0225B3A0 0250a0e1
	mov      r8, r3                   ; 0225B3A4 0380a0e1
	bl       Sub_0225AEF8             ; 0225B3A8 d2feffeb
	mov      r4, r0                   ; 0225B3AC 0040a0e1
	strb     r6, [r4, #0x2e]          ; 0225B3B0 2e60c4e5
	mul      r1, r6, r5               ; 0225B3B4 960501e0
	mov      r2, r8                   ; 0225B3B8 0820a0e1
	strb     r5, [r4, #0x2f]          ; 0225B3BC 2f50c4e5
	mov      r0, r7                   ; 0225B3C0 0700a0e1
	add      r3, sp, #4               ; 0225B3C4 04308de2
	bl       Sub_0225CA90             ; 0225B3C8 b00500eb
	str      r0, [r4, #0x28]          ; 0225B3CC 280084e5
	ldr      r1, [sp, #4]             ; 0225B3D0 04109de5
	mov      r0, r6                   ; 0225B3D4 0600a0e1
	strh     r1, [r4, #0x2c]          ; 0225B3D8 bc12c4e1
	mov      r1, r5                   ; 0225B3DC 0510a0e1
	bl       Sub_0202DF24             ; 0225B3E0 cf4af7eb
	ldr      r1, [sp, #0x20]          ; 0225B3E4 20109de5
	; HW: VRAM
	mov      ip, #0x6600000           ; 0225B3E8 66c6a0e3
	str      r0, [r1]                 ; 0225B3EC 000081e5
	cmp      r7, #1                   ; 0225B3F0 010057e3
	ldr      r7, [sp, #4]             ; 0225B3F4 04709de5
	mov      r1, #4                   ; 0225B3F8 0410a0e3
	; HW: VRAM
	movne    ip, #0x6400000           ; 0225B3FC 19c5a013
	str      r1, [sp]                 ; 0225B400 00108de5
	mov      r0, r4                   ; 0225B404 0400a0e1
	mov      r2, r6                   ; 0225B408 0620a0e1
	mov      r3, r5                   ; 0225B40C 0530a0e1
	add      r1, ip, r7, lsl #7       ; 0225B410 87138ce0
	bl       Sub_0202DD90             ; 0225B414 5d4af7eb
	ldr      r1, [r4, #0x14]          ; 0225B418 141094e5
	mov      r0, r4                   ; 0225B41C 0400a0e1
	ldr      r2, [r1, #4]             ; 0225B420 042091e5
	mov      r1, #0                   ; 0225B424 0010a0e3
	blx      r2                       ; 0225B428 32ff2fe1
	ldr      r0, [pc, #0x28]          ; 0225B42C 28009fe5
	ldr      r2, [sp, #0x24]          ; 0225B430 24209de5
	ldr      r0, [r0]                 ; 0225B434 000090e5
	mov      r1, #1                   ; 0225B438 0110a0e3
	str      r4, [r4, #0x18]          ; 0225B43C 184084e5
	add      r0, r0, r2, lsl #3       ; 0225B440 820180e0
	str      r0, [r4, #0x1c]          ; 0225B444 1c0084e5
	str      r1, [r4, #0x20]          ; 0225B448 201084e5
	mov      r0, r4                   ; 0225B44C 0400a0e1
	str      r1, [r4, #0x24]          ; 0225B450 241084e5
	add      sp, sp, #8               ; 0225B454 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0225B458 f081bde8
	.word    0x02264080          ; 0225B45C


Sub_0225B460::
; General logic (not yet identified)
; arm at 0x0225B460, 0x2C bytes
; calls: Sub_0225CBF4, Sub_0225AEA0
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0225B460 10402de9
	mov      r4, r0                   ; 0225B464 0040a0e1
	ldr      r0, [r4, #0x28]          ; 0225B468 280094e5
	bl       Sub_0225CBF4             ; 0225B46C e00500eb
	ldr      r0, [pc, #0x10]          ; 0225B470 10009fe5
	mov      r1, r4                   ; 0225B474 0410a0e1
	ldr      r0, [r0]                 ; 0225B478 000090e5
	ldr      r0, [r0, #0x670]         ; 0225B47C 700690e5
	bl       Sub_0225AEA0             ; 0225B480 86feffeb
	pop      {r4, pc}                 ; 0225B484 1080bde8
	.word    0x02264080          ; 0225B488


Display_0225B48C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; Uses multiply instructions
; arm at 0x0225B48C, 0x168 bytes, class: display
; calls: Sub_0225BE48, Sub_0225B948, Sub_0225D0B4
; called from 10 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225B48C f0412de9
	sub      sp, sp, #0x10            ; 0225B490 10d04de2
	mov      r8, r0                   ; 0225B494 0080a0e1
	ldr      r0, [pc, #0x134]         ; 0225B498 34019fe5
	; ptr 0x02260492
	ldr      r3, [pc, #0x134]         ; 0225B49C 34319fe5
	lsl      r4, r8, #2               ; 0225B4A0 0841a0e1
	; ptr 0x02260490
	ldr      r2, [pc, #0x130]         ; 0225B4A4 30219fe5
	ldrh     r6, [r3, r4]             ; 0225B4A8 b46093e1
	ldrh     r7, [r2, r4]             ; 0225B4AC b47092e1
	ldr      r0, [r0]                 ; 0225B4B0 000090e5
	mov      r4, r1                   ; 0225B4B4 0140a0e1
	add      r3, r0, #0x610           ; 0225B4B8 613e80e2
	mov      r0, #0x30                ; 0225B4BC 3000a0e3
	mul      r2, r7, r6               ; 0225B4C0 970602e0
	mla      r5, r8, r0, r3           ; 0225B4C4 983025e0
	lsl      r0, r2, #5               ; 0225B4C8 8202a0e1
	mov      r1, #0x20                ; 0225B4CC 2010a0e3
	bl       Sub_0225BE48             ; 0225B4D0 5c0200eb
	str      r0, [r5, #0x28]          ; 0225B4D4 280085e5
	cmp      r8, #1                   ; 0225B4D8 010058e3
	ldr      r0, [pc, #0xfc]          ; 0225B4DC fc009fe5
	bne      .loc_0225B4EC            ; 0225B4E0 0100001a
	; HW: Engine B display regs
	ldr      r2, [pc, #0xf8]          ; 0225B4E4 f8209fe5
	b        .loc_0225B4F0            ; 0225B4E8 000000ea
.loc_0225B4EC:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [pc, #0xf4]          ; 0225B4EC f4209fe5
.loc_0225B4F0:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r1, [r2]                 ; 0225B4F0 b010d2e1
	and      r0, r1, r0               ; 0225B4F4 000001e0
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r2]                 ; 0225B4F8 b000c2e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldrh     r0, [r2]                 ; 0225B4FC b000d2e1
	and      r0, r0, #0x43            ; 0225B500 430000e2
	orr      r0, r0, #0xc00           ; 0225B504 030b80e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r2]                 ; 0225B508 b000c2e1
	mov      r0, #4                   ; 0225B50C 0400a0e3
	str      r0, [sp]                 ; 0225B510 00008de5
	ldr      r1, [r5, #0x28]          ; 0225B514 281095e5
	mov      r0, r5                   ; 0225B518 0500a0e1
	mov      r2, r7                   ; 0225B51C 0720a0e1
	mov      r3, r6                   ; 0225B520 0630a0e1
	bl       Sub_0202DD64             ; 0225B524 0e4af7eb
	ldr      r0, [pc, #0xa4]          ; 0225B528 a4009fe5
	mov      r1, #1                   ; 0225B52C 0110a0e3
	ldr      r0, [r0]                 ; 0225B530 000090e5
	cmp      r8, #1                   ; 0225B534 010058e3
	str      r5, [r5, #0x18]          ; 0225B538 185085e5
	add      r0, r0, r4, lsl #3       ; 0225B53C 840180e0
	str      r0, [r5, #0x1c]          ; 0225B540 1c0085e5
	str      r1, [r5, #0x20]          ; 0225B544 201085e5
	str      r1, [r5, #0x24]          ; 0225B548 241085e5
	bne      .loc_0225B558            ; 0225B54C 0100001a
	bl       Display_02002004         ; 0225B550 ab9af6eb
	b        .loc_0225B55C            ; 0225B554 000000ea
.loc_0225B558:
	bl       Display_02001FD0         ; 0225B558 9c9af6eb
.loc_0225B55C:
	; ptr 0x0226048C
	ldr      r1, [pc, #0x88]          ; 0225B55C 88109fe5
	lsl      r2, r8, #1               ; 0225B560 8820a0e1
	mov      r4, #0                   ; 0225B564 0040a0e3
	ldrh     ip, [r1, r2]             ; 0225B568 b2c091e1
	str      r4, [sp]                 ; 0225B56C 00408de5
	mov      r1, #0x20                ; 0225B570 2010a0e3
	str      r1, [sp, #4]             ; 0225B574 04108de5
	mov      r1, r7                   ; 0225B578 0710a0e1
	mov      r2, r6                   ; 0225B57C 0620a0e1
	mov      r3, r4                   ; 0225B580 0430a0e1
	str      ip, [sp, #8]             ; 0225B584 08c08de5
	mov      r6, #0xf                 ; 0225B588 0f60a0e3
	str      r6, [sp, #0xc]           ; 0225B58C 0c608de5
	bl       Sub_0202DE18             ; 0225B590 204af7eb
	mov      r0, r5                   ; 0225B594 0500a0e1
	mov      r1, r4                   ; 0225B598 0410a0e1
	bl       Sub_0225B948             ; 0225B59C e90000eb
	ldr      r0, [pc, #0x2c]          ; 0225B5A0 2c009fe5
	; func pointer
	ldr      r1, [pc, #0x44]          ; 0225B5A4 44109fe5
	ldr      r2, [r0]                 ; 0225B5A8 002090e5
	mov      r0, #1                   ; 0225B5AC 0100a0e3
	add      r2, r2, #0x27c           ; 0225B5B0 9f2f82e2
	add      r2, r2, #0x400           ; 0225B5B4 012b82e2
	add      r2, r2, r8               ; 0225B5B8 082082e0
	mov      r3, #0xc8                ; 0225B5BC c830a0e3
	bl       Sub_0225D0B4             ; 0225B5C0 bb0600eb
	str      r0, [r5, #0x2c]          ; 0225B5C4 2c0085e5
	mov      r0, r5                   ; 0225B5C8 0500a0e1
	add      sp, sp, #0x10            ; 0225B5CC 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0225B5D0 f081bde8
	.word    0x02264080          ; 0225B5D4
	.word    0x02260492          ; 0225B5D8
	.word    0x02260490          ; 0225B5DC
	.word    0x0000FFBF          ; 0225B5E0
	; HW: Engine B display regs
	.word    0x04001008          ; 0225B5E4
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000008          ; 0225B5E8
	.word    0x0226048C          ; 0225B5EC
	; func pointer -> Sub_0225B5F4
	.word    0x0225B5F4          ; 0225B5F0


Sub_0225B5F4::
; Leaf function (calls nothing)
; arm at 0x0225B5F4, 0x88 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225B5F4 70402de9
	mov      r4, r1                   ; 0225B5F8 0140a0e1
	ldrb     r0, [r4]                 ; 0225B5FC 0000d4e5
	cmp      r0, #0                   ; 0225B600 000050e3
	popeq    {r4, r5, r6, pc}         ; 0225B604 7080bd08
	ldr      r5, [pc, #0x68]          ; 0225B608 68509fe5
	ldr      r1, [r5]                 ; 0225B60C 001095e5
	add      r0, r1, #0x27c           ; 0225B610 9f0f81e2
	add      r0, r0, #0x400           ; 0225B614 010b80e2
	cmp      r4, r0                   ; 0225B618 000054e1
	bne      .loc_0225B648            ; 0225B61C 0900001a
	mov      r6, #0x6000              ; 0225B620 066aa0e3
	ldr      r0, [r1, #0x638]         ; 0225B624 380691e5
	mov      r1, r6                   ; 0225B628 0610a0e1
	bl       CacheMpu_02006154        ; 0225B62C c8aaf6eb
	ldr      r0, [r5]                 ; 0225B630 000095e5
	mov      r2, r6                   ; 0225B634 0620a0e1
	ldr      r0, [r0, #0x638]         ; 0225B638 380690e5
	mov      r1, #0                   ; 0225B63C 0010a0e3
	bl       Display_02002AC0         ; 0225B640 1e9df6eb
	b        .loc_0225B66C            ; 0225B644 080000ea
.loc_0225B648:
	mov      r6, #0x3000              ; 0225B648 036aa0e3
	ldr      r0, [r1, #0x668]         ; 0225B64C 680691e5
	mov      r1, r6                   ; 0225B650 0610a0e1
	bl       CacheMpu_02006154        ; 0225B654 beaaf6eb
	ldr      r0, [r5]                 ; 0225B658 000095e5
	mov      r1, r6                   ; 0225B65C 0610a0e1
	ldr      r0, [r0, #0x668]         ; 0225B660 680690e5
	mov      r2, r6                   ; 0225B664 0620a0e1
	bl       Display_02002B30         ; 0225B668 309df6eb
.loc_0225B66C:
	mov      r0, #0                   ; 0225B66C 0000a0e3
	strb     r0, [r4]                 ; 0225B670 0000c4e5
	pop      {r4, r5, r6, pc}         ; 0225B674 7080bde8
	.word    0x02264080          ; 0225B678


Sub_0225B67C::
; General logic (not yet identified)
; arm at 0x0225B67C, 0x60 bytes
; calls: Thunk_0225D178, Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225B67C 10402de9
	mov      r4, r0                   ; 0225B680 0040a0e1
	ldr      r1, [r4, #0x2c]          ; 0225B684 2c1094e5
	mov      r0, #1                   ; 0225B688 0100a0e3
	bl       Thunk_0225D178           ; 0225B68C b90600eb
	ldr      r0, [pc, #0x40]          ; 0225B690 40009fe5
	ldr      r0, [r0]                 ; 0225B694 000090e5
	add      r0, r0, #0x610           ; 0225B698 610e80e2
	cmp      r4, r0                   ; 0225B69C 000054e1
	bne      .loc_0225B6B8            ; 0225B6A0 0400001a
	bl       Display_02002268         ; 0225B6A4 ef9af6eb
	mov      r1, r0                   ; 0225B6A8 0010a0e1
	mov      r0, #0                   ; 0225B6AC 0000a0e3
	mov      r2, #0x6000              ; 0225B6B0 062aa0e3
	b        .loc_0225B6C8            ; 0225B6B4 030000ea
.loc_0225B6B8:
	bl       Display_02002268         ; 0225B6B8 ea9af6eb
	mov      r1, r0                   ; 0225B6BC 0010a0e1
	mov      r0, #0                   ; 0225B6C0 0000a0e3
	mov      r2, #0x3000              ; 0225B6C4 032aa0e3
.loc_0225B6C8:
	bl       Memset_02007E90          ; 0225B6C8 f0b1f6eb
	add      r0, r4, #0x28            ; 0225B6CC 280084e2
	bl       Sub_0225BE6C             ; 0225B6D0 e50100eb
	pop      {r4, pc}                 ; 0225B6D4 1080bde8
	.word    0x02264080          ; 0225B6D8


Sub_0225B6DC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0225B6DC, 0x24 bytes
; called from 26 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 0225B6DC 14209fe5
	mov      r1, #0x30                ; 0225B6E0 3010a0e3
	ldr      r2, [r2]                 ; 0225B6E4 002092e5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0225B6E8 0cc09fe5
	add      r2, r2, #0x610           ; 0225B6EC 612e82e2
	mla      r0, r1, r0, r2           ; 0225B6F0 912020e0
	bx       ip                       ; 0225B6F4 1cff2fe1
	.word    0x02264080          ; 0225B6F8
	; func pointer -> Sub_0225B67C
	.word    0x0225B67C          ; 0225B6FC


Sub_0225B700::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225B700, 0xA8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225B700 10402de9
	sub      sp, sp, #0x10            ; 0225B704 10d04de2
	ldr      ip, [r0, #0x1c]          ; 0225B708 1cc090e5
	add      r4, sp, #0xc             ; 0225B70C 0c408de2
	ldr      ip, [ip]                 ; 0225B710 00c09ce5
	mov      lr, #0                   ; 0225B714 00e0a0e3
	ldr      ip, [ip, #8]             ; 0225B718 08c09ce5
	strb     lr, [r4]                 ; 0225B71C 00e0c4e5
	ldrb     ip, [ip, #7]             ; 0225B720 07c0dce5
	strb     lr, [r4, #1]             ; 0225B724 01e0c4e5
	cmp      ip, #7                   ; 0225B728 07005ce3
	addls    pc, pc, ip, lsl #2       ; 0225B72C 0cf18f90
	b        .loc_0225B778            ; 0225B730 100000ea
.loc_0225B734:
	b        .loc_0225B754            ; 0225B734 060000ea
.loc_0225B738:
	b        .loc_0225B760            ; 0225B738 080000ea
.loc_0225B73C:
	b        .loc_0225B760            ; 0225B73C 070000ea
.loc_0225B740:
	b        .loc_0225B768            ; 0225B740 080000ea
.loc_0225B744:
	b        .loc_0225B768            ; 0225B744 070000ea
.loc_0225B748:
	b        .loc_0225B770            ; 0225B748 080000ea
.loc_0225B74C:
	b        .loc_0225B770            ; 0225B74C 070000ea
.loc_0225B750:
	b        .loc_0225B754            ; 0225B750 ffffffea
.loc_0225B754:
	mov      ip, #1                   ; 0225B754 01c0a0e3
.loc_0225B758:
	strb     ip, [sp, #0xc]           ; 0225B758 0cc0cde5
	b        .loc_0225B778            ; 0225B75C 050000ea
.loc_0225B760:
	mov      ip, #1                   ; 0225B760 01c0a0e3
	b        .loc_0225B774            ; 0225B764 020000ea
.loc_0225B768:
	sub      ip, lr, #1               ; 0225B768 01c04ee2
	b        .loc_0225B758            ; 0225B76C f9ffffea
.loc_0225B770:
	sub      ip, lr, #1               ; 0225B770 01c04ee2
.loc_0225B774:
	strb     ip, [sp, #0xd]           ; 0225B774 0dc0cde5
.loc_0225B778:
	ldr      lr, [sp, #0x18]          ; 0225B778 18e09de5
	ldr      ip, [sp, #0x1c]          ; 0225B77C 1cc09de5
	str      lr, [sp]                 ; 0225B780 00e08de5
	ldrb     lr, [sp, #0xc]           ; 0225B784 0ce0dde5
	str      ip, [sp, #4]             ; 0225B788 04c08de5
	ldrb     ip, [sp, #0xd]           ; 0225B78C 0dc0dde5
	strb     lr, [sp, #8]             ; 0225B790 08e0cde5
	add      r0, r0, #0x18            ; 0225B794 180080e2
	strb     ip, [sp, #9]             ; 0225B798 09c0cde5
	bl       Sub_0202E494             ; 0225B79C 3c4bf7eb
	add      sp, sp, #0x10            ; 0225B7A0 10d08de2
	pop      {r4, pc}                 ; 0225B7A4 1080bde8


Sub_0225B7A8::
; Leaf function (calls nothing)
; arm at 0x0225B7A8, 0x3C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225B7A8 08402de9
	sub      sp, sp, #8               ; 0225B7AC 08d04de2
	ldrh     ip, [sp, #0x10]          ; 0225B7B0 b0c1dde1
	str      r3, [sp]                 ; 0225B7B4 00308de5
	ldr      r3, [pc, #0x20]          ; 0225B7B8 20309fe5
	str      ip, [sp, #4]             ; 0225B7BC 04c08de5
	ldr      lr, [r3]                 ; 0225B7C0 00e093e5
	ldr      ip, [sp, #0x14]          ; 0225B7C4 14c09de5
	mov      r3, r2                   ; 0225B7C8 0230a0e1
	mov      r2, r1                   ; 0225B7CC 0120a0e1
	add      r1, lr, ip, lsl #3       ; 0225B7D0 8c118ee0
	bl       Sub_0202DC40             ; 0225B7D4 1949f7eb
	add      sp, sp, #8               ; 0225B7D8 08d08de2
	pop      {r3, pc}                 ; 0225B7DC 0880bde8
	.word    0x02264080          ; 0225B7E0


Sub_0225B7E4::
; Contains a loop
; arm at 0x0225B7E4, 0xAC bytes
; calls: Sub_0225B7A8
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225B7E4 f84f2de9
	sub      sp, sp, #8               ; 0225B7E8 08d04de2
	ldr      r6, [sp, #0x34]          ; 0225B7EC 34609de5
	mov      sb, r1                   ; 0225B7F0 0190a0e1
	ldrh     r1, [r6]                 ; 0225B7F4 b010d6e1
	ldr      r7, [sp, #0x30]          ; 0225B7F8 30709de5
	ldr      r5, [sp, #0x38]          ; 0225B7FC 38509de5
	cmp      r1, #0                   ; 0225B800 000051e3
	mov      sl, r0                   ; 0225B804 00a0a0e1
	mov      r8, r2                   ; 0225B808 0280a0e1
	mov      fp, r3                   ; 0225B80C 03b0a0e1
	addeq    sp, sp, #8               ; 0225B810 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225B814 f88fbd08
.loc_0225B818:
	ldr      r0, [pc, #0x68]          ; 0225B818 68009fe5
	ldr      r0, [r0]                 ; 0225B81C 000090e5
	add      r4, r0, r5, lsl #3       ; 0225B820 854180e0
	mov      r0, r4                   ; 0225B824 0400a0e1
	bl       Sub_0202CD3C             ; 0225B828 4345f7eb
	mov      r1, r0                   ; 0225B82C 0010a0e1
	ldr      r0, [pc, #0x54]          ; 0225B830 54009fe5
	cmp      r1, r0                   ; 0225B834 000051e1
	ldreq    r0, [r4]                 ; 0225B838 00009405
	ldrheq   r1, [r0, #2]             ; 0225B83C b210d001
	mov      r0, r4                   ; 0225B840 0400a0e1
	bl       Strlen_0202CD84          ; 0225B844 4e45f7eb
	ldrh     r1, [r6]                 ; 0225B848 b010d6e1
	mov      r2, r0                   ; 0225B84C 0020a0e1
	mov      r0, sl                   ; 0225B850 0a00a0e1
	stm      sp, {r1, r5}             ; 0225B854 22008de8
	ldrsb    r1, [r2, #2]             ; 0225B858 d210d2e1
	mov      r2, r8                   ; 0225B85C 0820a0e1
	mov      r3, fp                   ; 0225B860 0b30a0e1
	sub      r1, r7, r1               ; 0225B864 011047e0
	add      r1, sb, r1, asr #1       ; 0225B868 c11089e0
	bl       Sub_0225B7A8             ; 0225B86C cdffffeb
	ldrh     r1, [r6, #2]!            ; 0225B870 b210f6e1
	add      sb, sb, r7               ; 0225B874 079089e0
	cmp      r1, #0                   ; 0225B878 000051e3
	bne      .loc_0225B818            ; 0225B87C e5ffff1a
	add      sp, sp, #8               ; 0225B880 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225B884 f88fbde8
	.word    0x02264080          ; 0225B888
	.word    0x0000FFFF          ; 0225B88C


Sub_0225B890::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225B890, 0xB8 bytes
; called from 11 known site(s)
	.arm
	push     {r4, lr}                 ; 0225B890 10402de9
	sub      sp, sp, #0x18            ; 0225B894 18d04de2
	ldr      ip, [r0, #0x1c]          ; 0225B898 1cc090e5
	add      r4, sp, #0x14            ; 0225B89C 14408de2
	ldr      ip, [ip]                 ; 0225B8A0 00c09ce5
	mov      lr, #0                   ; 0225B8A4 00e0a0e3
	ldr      ip, [ip, #8]             ; 0225B8A8 08c09ce5
	strb     lr, [r4]                 ; 0225B8AC 00e0c4e5
	ldrb     ip, [ip, #7]             ; 0225B8B0 07c0dce5
	strb     lr, [r4, #1]             ; 0225B8B4 01e0c4e5
	cmp      ip, #7                   ; 0225B8B8 07005ce3
	addls    pc, pc, ip, lsl #2       ; 0225B8BC 0cf18f90
	b        .loc_0225B908            ; 0225B8C0 100000ea
.loc_0225B8C4:
	b        .loc_0225B8E4            ; 0225B8C4 060000ea
.loc_0225B8C8:
	b        .loc_0225B8F0            ; 0225B8C8 080000ea
.loc_0225B8CC:
	b        .loc_0225B8F0            ; 0225B8CC 070000ea
.loc_0225B8D0:
	b        .loc_0225B8F8            ; 0225B8D0 080000ea
.loc_0225B8D4:
	b        .loc_0225B8F8            ; 0225B8D4 070000ea
.loc_0225B8D8:
	b        .loc_0225B900            ; 0225B8D8 080000ea
.loc_0225B8DC:
	b        .loc_0225B900            ; 0225B8DC 070000ea
.loc_0225B8E0:
	b        .loc_0225B8E4            ; 0225B8E0 ffffffea
.loc_0225B8E4:
	mov      ip, #1                   ; 0225B8E4 01c0a0e3
.loc_0225B8E8:
	strb     ip, [sp, #0x14]          ; 0225B8E8 14c0cde5
	b        .loc_0225B908            ; 0225B8EC 050000ea
.loc_0225B8F0:
	mov      ip, #1                   ; 0225B8F0 01c0a0e3
	b        .loc_0225B904            ; 0225B8F4 020000ea
.loc_0225B8F8:
	sub      ip, lr, #1               ; 0225B8F8 01c04ee2
	b        .loc_0225B8E8            ; 0225B8FC f9ffffea
.loc_0225B900:
	sub      ip, lr, #1               ; 0225B900 01c04ee2
.loc_0225B904:
	strb     ip, [sp, #0x15]          ; 0225B904 15c0cde5
.loc_0225B908:
	ldr      lr, [sp, #0x20]          ; 0225B908 20e09de5
	ldr      ip, [sp, #0x24]          ; 0225B90C 24c09de5
	str      lr, [sp]                 ; 0225B910 00e08de5
	ldr      lr, [sp, #0x28]          ; 0225B914 28e09de5
	str      ip, [sp, #4]             ; 0225B918 04c08de5
	ldr      ip, [sp, #0x2c]          ; 0225B91C 2cc09de5
	str      lr, [sp, #8]             ; 0225B920 08e08de5
	ldrb     lr, [sp, #0x14]          ; 0225B924 14e0dde5
	str      ip, [sp, #0xc]           ; 0225B928 0cc08de5
	ldrb     ip, [sp, #0x15]          ; 0225B92C 15c0dde5
	strb     lr, [sp, #0x10]          ; 0225B930 10e0cde5
	add      r0, r0, #0x18            ; 0225B934 180080e2
	strb     ip, [sp, #0x11]          ; 0225B938 11c0cde5
	bl       Sub_0202E5B8             ; 0225B93C 1d4bf7eb
	add      sp, sp, #0x18            ; 0225B940 18d08de2
	pop      {r4, pc}                 ; 0225B944 1080bde8


Sub_0225B948::
; Leaf function (calls nothing)
; arm at 0x0225B948, 0x14 bytes
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0225B948 08402de9
	ldr      r2, [r0, #0x14]          ; 0225B94C 142090e5
	ldr      r2, [r2, #4]             ; 0225B950 042092e5
	blx      r2                       ; 0225B954 32ff2fe1
	pop      {r3, pc}                 ; 0225B958 0880bde8


Sub_0225B95C::
; General logic (not yet identified)
; arm at 0x0225B95C, 0x9C bytes
; calls: Thunk_0225AA14, Memcpy_0225AA28, Memcpy_0225AACC, Memcpy_0225AC24
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0225B95C f0472de9
	sub      sp, sp, #0x10            ; 0225B960 10d04de2
	mov      r8, r3                   ; 0225B964 0380a0e1
	mov      r4, r0                   ; 0225B968 0040a0e1
	mov      r7, #0                   ; 0225B96C 0070a0e3
	mov      sl, r1                   ; 0225B970 01a0a0e1
	mov      r0, r8                   ; 0225B974 0800a0e1
	mov      r1, r7                   ; 0225B978 0710a0e1
	mov      sb, r2                   ; 0225B97C 0290a0e1
	bl       Thunk_0225AA14           ; 0225B980 23fcffeb
	sub      r5, r7, #1               ; 0225B984 015047e2
	mov      r6, r0                   ; 0225B988 0060a0e1
	mov      r0, r8                   ; 0225B98C 0800a0e1
	mov      r1, r5                   ; 0225B990 0510a0e1
	mov      r2, r7                   ; 0225B994 0720a0e1
	mov      r3, r7                   ; 0225B998 0730a0e1
	bl       Memcpy_0225AA28          ; 0225B99C 21fcffeb
	mov      r0, r8                   ; 0225B9A0 0800a0e1
	mov      r1, r5                   ; 0225B9A4 0510a0e1
	mov      r2, r7                   ; 0225B9A8 0720a0e1
	mov      r3, #0xf                 ; 0225B9AC 0f30a0e3
	bl       Memcpy_0225AACC          ; 0225B9B0 45fcffeb
	mov      r0, r8                   ; 0225B9B4 0800a0e1
	mov      r1, r5                   ; 0225B9B8 0510a0e1
	ldr      r2, [sp, #0x30]          ; 0225B9BC 30209de5
	bl       Memcpy_0225AC24          ; 0225B9C0 97fcffeb
	str      sb, [sp]                 ; 0225B9C4 00908de5
	str      r7, [sp, #4]             ; 0225B9C8 04708de5
	mov      r0, r6                   ; 0225B9CC 0600a0e1
	mov      r3, sl                   ; 0225B9D0 0a30a0e1
	ldrh     r2, [r4, #0x2c]          ; 0225B9D4 bc22d4e1
	mov      r1, #2                   ; 0225B9D8 0210a0e3
	str      r2, [sp, #8]             ; 0225B9DC 08208de5
	str      r1, [sp, #0xc]           ; 0225B9E0 0c108de5
	ldrb     r1, [r4, #0x2e]          ; 0225B9E4 2e10d4e5
	ldrb     r2, [r4, #0x2f]          ; 0225B9E8 2f20d4e5
	bl       Sub_0202DF80             ; 0225B9EC 6349f7eb
	add      sp, sp, #0x10            ; 0225B9F0 10d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0225B9F4 f087bde8


Sub_0225B9F8::
; Leaf function (calls nothing)
; arm at 0x0225B9F8, 0x24 bytes
; called from 10 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 0225B9F8 18109fe5
	ldr      r2, [r1]                 ; 0225B9FC 002091e5
	add      r1, r2, #0x610           ; 0225BA00 611e82e2
	cmp      r0, r1                   ; 0225BA04 010050e1
	mov      r0, #1                   ; 0225BA08 0100a0e3
	strbeq   r0, [r2, #0x67c]         ; 0225BA0C 7c06c205
	strbne   r0, [r2, #0x67d]         ; 0225BA10 7d06c215
	bx       lr                       ; 0225BA14 1eff2fe1
	.word    0x02264080          ; 0225BA18


Thunk_0225BA1C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225BA1C, 0xC bytes
; called from 2 known site(s)
	.arm
	strh     r0, [r2]                 ; 0225BA1C b000c2e1
	strh     r1, [r2, #2]             ; 0225BA20 b210c2e1
	bx       lr                       ; 0225BA24 1eff2fe1


Sub_0225BA28::
; Leaf function (calls nothing)
; arm at 0x0225BA28, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [sp]                 ; 0225BA28 00c09de5
	strh     r0, [ip]                 ; 0225BA2C b000cce1
	strh     r1, [ip, #2]             ; 0225BA30 b210cce1
	strh     r2, [ip, #4]             ; 0225BA34 b420cce1
	strh     r3, [ip, #6]             ; 0225BA38 b630cce1
	bx       lr                       ; 0225BA3C 1eff2fe1


Sub_0225BA40::
; Leaf function (calls nothing)
; arm at 0x0225BA40, 0x30 bytes
; called from 8 known site(s)
	.arm
	push     {r3, lr}                 ; 0225BA40 08402de9
	ldrh     lr, [r0]                 ; 0225BA44 b0e0d0e1
	ldrh     ip, [r0, #2]             ; 0225BA48 b2c0d0e1
	ldrh     r3, [r1]                 ; 0225BA4C b030d1e1
	ldrh     r0, [r1, #2]             ; 0225BA50 b200d1e1
	strh     lr, [r2]                 ; 0225BA54 b0e0c2e1
	add      r1, lr, r3               ; 0225BA58 03108ee0
	add      r0, ip, r0               ; 0225BA5C 00008ce0
	strh     ip, [r2, #2]             ; 0225BA60 b2c0c2e1
	strh     r1, [r2, #4]             ; 0225BA64 b410c2e1
	strh     r0, [r2, #6]             ; 0225BA68 b600c2e1
	pop      {r3, pc}                 ; 0225BA6C 0880bde8


GxDispLayersOn::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0225BA70, 0x54 bytes, class: display
; called from 36 known site(s)
	.arm
	cmp      r0, #1                   ; 0225BA70 010050e3
	bne      .loc_0225BA9C            ; 0225BA74 0800001a
	; HW: Engine B display regs
	ldr      r3, [pc, #0x40]          ; 0225BA78 40309fe5
	; HW: Engine B display regs
	ldr      r2, [r3]                 ; 0225BA7C 002093e5
	; HW: Engine B display regs
	ldr      r0, [r3]                 ; 0225BA80 000093e5
	and      ip, r2, #0x1f00          ; 0225BA84 1fcc02e2
	bic      r2, r0, #0x1f00          ; 0225BA88 1f2cc0e3
	orr      r0, r1, ip, lsr #8       ; 0225BA8C 2c0481e1
	orr      r0, r2, r0, lsl #8       ; 0225BA90 000482e1
	; HW: Engine B display regs
	str      r0, [r3]                 ; 0225BA94 000083e5
	bx       lr                       ; 0225BA98 1eff2fe1
.loc_0225BA9C:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r3, #0x4000000           ; 0225BA9C 0133a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [r3]                 ; 0225BAA0 002093e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [r3]                 ; 0225BAA4 000093e5
	and      ip, r2, #0x1f00          ; 0225BAA8 1fcc02e2
	bic      r2, r0, #0x1f00          ; 0225BAAC 1f2cc0e3
	orr      r0, r1, ip, lsr #8       ; 0225BAB0 2c0481e1
	orr      r0, r2, r0, lsl #8       ; 0225BAB4 000482e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [r3]                 ; 0225BAB8 000083e5
	bx       lr                       ; 0225BABC 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001000          ; 0225BAC0


GxDispLayersOff::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0225BAC4, 0x5C bytes, class: display
; called from 32 known site(s)
	.arm
	cmp      r0, #1                   ; 0225BAC4 010050e3
	bne      .loc_0225BAF4            ; 0225BAC8 0900001a
	; HW: Engine B display regs
	ldr      r3, [pc, #0x48]          ; 0225BACC 48309fe5
	mvn      r0, r1                   ; 0225BAD0 0100e0e1
	; HW: Engine B display regs
	ldr      r2, [r3]                 ; 0225BAD4 002093e5
	; HW: Engine B display regs
	ldr      r1, [r3]                 ; 0225BAD8 001093e5
	and      r2, r2, #0x1f00          ; 0225BADC 1f2c02e2
	bic      r1, r1, #0x1f00          ; 0225BAE0 1f1cc1e3
	and      r0, r0, r2, lsr #8       ; 0225BAE4 220400e0
	orr      r0, r1, r0, lsl #8       ; 0225BAE8 000481e1
	; HW: Engine B display regs
	str      r0, [r3]                 ; 0225BAEC 000083e5
	bx       lr                       ; 0225BAF0 1eff2fe1
.loc_0225BAF4:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      r3, #0x4000000           ; 0225BAF4 0133a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [r3]                 ; 0225BAF8 000093e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [r3]                 ; 0225BAFC 002093e5
	and      ip, r0, #0x1f00          ; 0225BB00 1fcc00e2
	mvn      r0, r1                   ; 0225BB04 0100e0e1
	bic      r1, r2, #0x1f00          ; 0225BB08 1f1cc2e3
	and      r0, r0, ip, lsr #8       ; 0225BB0C 2c0400e0
	orr      r0, r1, r0, lsl #8       ; 0225BB10 000481e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r0, [r3]                 ; 0225BB14 000083e5
	bx       lr                       ; 0225BB18 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001000          ; 0225BB1C


Display_0225BB20::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0225BB20, 0x108 bytes, class: display
; called from 2 known site(s)
	.arm
	cmp      r0, #1                   ; 0225BB20 010050e3
	bne      .loc_0225BBA0            ; 0225BB24 1d00001a
	cmp      r1, #0                   ; 0225BB28 000051e3
	ldrh     r0, [r2]                 ; 0225BB2C b000d2e1
	ldrh     r3, [r2, #2]             ; 0225BB30 b230d2e1
	ldrh     r1, [r2, #4]             ; 0225BB34 b410d2e1
	ldrh     ip, [r2, #6]             ; 0225BB38 b6c0d2e1
	bne      .loc_0225BB70            ; 0225BB3C 0b00001a
	lsl      r2, r0, #8               ; 0225BB40 0024a0e1
	lsl      r0, r3, #8               ; 0225BB44 0304a0e1
	and      r3, r2, #0xff00          ; 0225BB48 ff3c02e2
	and      r1, r1, #0xff            ; 0225BB4C ff1001e2
	orr      r3, r3, r1               ; 0225BB50 013083e1
	; HW: Engine B display regs
	ldr      r2, [pc, #0xbc]          ; 0225BB54 bc209fe5
	and      r1, r0, #0xff00          ; 0225BB58 ff1c00e2
	and      r0, ip, #0xff            ; 0225BB5C ff000ce2
	; HW: Engine B display regs
	strh     r3, [r2]                 ; 0225BB60 b030c2e1
	orr      r0, r1, r0               ; 0225BB64 000081e1
	; HW: Engine B display regs
	strh     r0, [r2, #4]             ; 0225BB68 b400c2e1
	bx       lr                       ; 0225BB6C 1eff2fe1
.loc_0225BB70:
	lsl      r2, r0, #8               ; 0225BB70 0024a0e1
	lsl      r0, r3, #8               ; 0225BB74 0304a0e1
	and      r3, r2, #0xff00          ; 0225BB78 ff3c02e2
	and      r1, r1, #0xff            ; 0225BB7C ff1001e2
	orr      r3, r3, r1               ; 0225BB80 013083e1
	; HW: Engine B display regs
	ldr      r2, [pc, #0x90]          ; 0225BB84 90209fe5
	and      r1, r0, #0xff00          ; 0225BB88 ff1c00e2
	and      r0, ip, #0xff            ; 0225BB8C ff000ce2
	; HW: Engine B display regs
	strh     r3, [r2]                 ; 0225BB90 b030c2e1
	orr      r0, r1, r0               ; 0225BB94 000081e1
	; HW: Engine B display regs
	strh     r0, [r2, #4]             ; 0225BB98 b400c2e1
	bx       lr                       ; 0225BB9C 1eff2fe1
.loc_0225BBA0:
	cmp      r1, #0                   ; 0225BBA0 000051e3
	; HW: Engine B display regs
	ldrh     r0, [r2]                 ; 0225BBA4 b000d2e1
	; HW: Engine B display regs
	ldrh     r3, [r2, #2]             ; 0225BBA8 b230d2e1
	; HW: Engine B display regs
	ldrh     r1, [r2, #4]             ; 0225BBAC b410d2e1
	; HW: Engine B display regs
	ldrh     ip, [r2, #6]             ; 0225BBB0 b6c0d2e1
	bne      .loc_0225BBE8            ; 0225BBB4 0b00001a
	lsl      r2, r0, #8               ; 0225BBB8 0024a0e1
	lsl      r0, r3, #8               ; 0225BBBC 0304a0e1
	and      r3, r2, #0xff00          ; 0225BBC0 ff3c02e2
	and      r1, r1, #0xff            ; 0225BBC4 ff1001e2
	orr      r3, r3, r1               ; 0225BBC8 013083e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [pc, #0x4c]          ; 0225BBCC 4c209fe5
	and      r1, r0, #0xff00          ; 0225BBD0 ff1c00e2
	and      r0, ip, #0xff            ; 0225BBD4 ff000ce2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r3, [r2]                 ; 0225BBD8 b030c2e1
	orr      r0, r1, r0               ; 0225BBDC 000081e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r2, #4]             ; 0225BBE0 b400c2e1
	bx       lr                       ; 0225BBE4 1eff2fe1
.loc_0225BBE8:
	lsl      r2, r0, #8               ; 0225BBE8 0024a0e1
	lsl      r0, r3, #8               ; 0225BBEC 0304a0e1
	and      r3, r2, #0xff00          ; 0225BBF0 ff3c02e2
	and      r1, r1, #0xff            ; 0225BBF4 ff1001e2
	orr      r3, r3, r1               ; 0225BBF8 013083e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [pc, #0x20]          ; 0225BBFC 20209fe5
	and      r1, r0, #0xff00          ; 0225BC00 ff1c00e2
	and      r0, ip, #0xff            ; 0225BC04 ff000ce2
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r3, [r2]                 ; 0225BC08 b030c2e1
	orr      r0, r1, r0               ; 0225BC0C 000081e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r0, [r2, #4]             ; 0225BC10 b400c2e1
	bx       lr                       ; 0225BC14 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001040          ; 0225BC18
	; HW: Engine B display regs
	.word    0x04001042          ; 0225BC1C
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000040          ; 0225BC20
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000042          ; 0225BC24


Display_0225BC28::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0225BC28, 0x16C bytes, class: display
; called from 1 known site(s)
	.arm
	cmp      r1, #3                   ; 0225BC28 030051e3
	addls    pc, pc, r1, lsl #2       ; 0225BC2C 01f18f90
	bx       lr                       ; 0225BC30 1eff2fe1
.loc_0225BC34:
	b        .loc_0225BC44            ; 0225BC34 020000ea
.loc_0225BC38:
	b        .loc_0225BC94            ; 0225BC38 150000ea
.loc_0225BC3C:
	b        .loc_0225BCE4            ; 0225BC3C 280000ea
.loc_0225BC40:
	b        .loc_0225BD34            ; 0225BC40 3b0000ea
.loc_0225BC44:
	cmp      r0, #1                   ; 0225BC44 010050e3
	bne      .loc_0225BC70            ; 0225BC48 0800001a
	; HW: Engine B display regs
	ldr      r0, [pc, #0x130]         ; 0225BC4C 30019fe5
	cmp      r3, #0                   ; 0225BC50 000053e3
	ldrh     r0, [r0]                 ; 0225BC54 b000d0e1
	bic      r0, r0, #0x3f            ; 0225BC58 3f00c0e3
	orr      r1, r0, r2               ; 0225BC5C 021080e1
	; HW: Engine B display regs
	ldr      r0, [pc, #0x11c]         ; 0225BC60 1c019fe5
	orrne    r1, r1, #0x20            ; 0225BC64 20108113
	; HW: Engine B display regs
	strh     r1, [r0]                 ; 0225BC68 b010c0e1
	bx       lr                       ; 0225BC6C 1eff2fe1
.loc_0225BC70:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x110]         ; 0225BC70 10019fe5
	cmp      r3, #0                   ; 0225BC74 000053e3
	ldrh     r0, [r0]                 ; 0225BC78 b000d0e1
	bic      r0, r0, #0x3f            ; 0225BC7C 3f00c0e3
	orr      r1, r0, r2               ; 0225BC80 021080e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0xfc]          ; 0225BC84 fc009fe5
	orrne    r1, r1, #0x20            ; 0225BC88 20108113
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0]                 ; 0225BC8C b010c0e1
	bx       lr                       ; 0225BC90 1eff2fe1
.loc_0225BC94:
	cmp      r0, #1                   ; 0225BC94 010050e3
	bne      .loc_0225BCC0            ; 0225BC98 0800001a
	; HW: Engine B display regs
	ldr      r0, [pc, #0xe0]          ; 0225BC9C e0009fe5
	cmp      r3, #0                   ; 0225BCA0 000053e3
	ldrh     r0, [r0]                 ; 0225BCA4 b000d0e1
	bic      r0, r0, #0x3f00          ; 0225BCA8 3f0cc0e3
	orr      r1, r0, r2, lsl #8       ; 0225BCAC 021480e1
	; HW: Engine B display regs
	ldr      r0, [pc, #0xcc]          ; 0225BCB0 cc009fe5
	orrne    r1, r1, #0x2000          ; 0225BCB4 021a8113
	; HW: Engine B display regs
	strh     r1, [r0]                 ; 0225BCB8 b010c0e1
	bx       lr                       ; 0225BCBC 1eff2fe1
.loc_0225BCC0:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0xc0]          ; 0225BCC0 c0009fe5
	cmp      r3, #0                   ; 0225BCC4 000053e3
	ldrh     r0, [r0]                 ; 0225BCC8 b000d0e1
	bic      r0, r0, #0x3f00          ; 0225BCCC 3f0cc0e3
	orr      r1, r0, r2, lsl #8       ; 0225BCD0 021480e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0xac]          ; 0225BCD4 ac009fe5
	orrne    r1, r1, #0x2000          ; 0225BCD8 021a8113
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0]                 ; 0225BCDC b010c0e1
	bx       lr                       ; 0225BCE0 1eff2fe1
.loc_0225BCE4:
	cmp      r0, #1                   ; 0225BCE4 010050e3
	bne      .loc_0225BD10            ; 0225BCE8 0800001a
	; HW: Engine B display regs
	ldr      r0, [pc, #0x98]          ; 0225BCEC 98009fe5
	cmp      r3, #0                   ; 0225BCF0 000053e3
	ldrh     r0, [r0]                 ; 0225BCF4 b000d0e1
	bic      r0, r0, #0x3f00          ; 0225BCF8 3f0cc0e3
	orr      r1, r0, r2, lsl #8       ; 0225BCFC 021480e1
	; HW: Engine B display regs
	ldr      r0, [pc, #0x84]          ; 0225BD00 84009fe5
	orrne    r1, r1, #0x2000          ; 0225BD04 021a8113
	; HW: Engine B display regs
	strh     r1, [r0]                 ; 0225BD08 b010c0e1
	bx       lr                       ; 0225BD0C 1eff2fe1
.loc_0225BD10:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x78]          ; 0225BD10 78009fe5
	cmp      r3, #0                   ; 0225BD14 000053e3
	ldrh     r0, [r0]                 ; 0225BD18 b000d0e1
	bic      r0, r0, #0x3f00          ; 0225BD1C 3f0cc0e3
	orr      r1, r0, r2, lsl #8       ; 0225BD20 021480e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x64]          ; 0225BD24 64009fe5
	orrne    r1, r1, #0x2000          ; 0225BD28 021a8113
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0]                 ; 0225BD2C b010c0e1
	bx       lr                       ; 0225BD30 1eff2fe1
.loc_0225BD34:
	cmp      r0, #1                   ; 0225BD34 010050e3
	bne      .loc_0225BD60            ; 0225BD38 0800001a
	; HW: Engine B display regs
	ldr      r0, [pc, #0x48]          ; 0225BD3C 48009fe5
	cmp      r3, #0                   ; 0225BD40 000053e3
	ldrh     r0, [r0]                 ; 0225BD44 b000d0e1
	bic      r0, r0, #0x3f            ; 0225BD48 3f00c0e3
	orr      r1, r0, r2               ; 0225BD4C 021080e1
	; HW: Engine B display regs
	ldr      r0, [pc, #0x34]          ; 0225BD50 34009fe5
	orrne    r1, r1, #0x20            ; 0225BD54 20108113
	; HW: Engine B display regs
	strh     r1, [r0]                 ; 0225BD58 b010c0e1
	bx       lr                       ; 0225BD5C 1eff2fe1
.loc_0225BD60:
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x28]          ; 0225BD60 28009fe5
	cmp      r3, #0                   ; 0225BD64 000053e3
	ldrh     r0, [r0]                 ; 0225BD68 b000d0e1
	bic      r0, r0, #0x3f            ; 0225BD6C 3f00c0e3
	orr      r1, r0, r2               ; 0225BD70 021080e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r0, [pc, #0x14]          ; 0225BD74 14009fe5
	orrne    r1, r1, #0x20            ; 0225BD78 20108113
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r1, [r0]                 ; 0225BD7C b010c0e1
	bx       lr                       ; 0225BD80 1eff2fe1
	; HW: Engine B display regs
	.word    0x04001048          ; 0225BD84
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000048          ; 0225BD88
	; HW: Engine B display regs
	.word    0x0400104A          ; 0225BD8C
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x0400004A          ; 0225BD90


DwcSub_0225BD94::
; Leaf function (calls nothing)
; arm at 0x0225BD94, 0x48 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225BD94 70402de9
	mov      r5, #0                   ; 0225BD98 0050a0e3
	mov      r4, #0x40000             ; 0225BD9C 0147a0e3
	mov      r6, r0                   ; 0225BDA0 0060a0e1
	mov      r1, r5                   ; 0225BDA4 0510a0e1
	mov      r2, r4                   ; 0225BDA8 0420a0e1
	bl       MiCpuFill8               ; 0225BDAC 75b0f6eb
	mov      r0, r6                   ; 0225BDB0 0600a0e1
	mov      r1, r4                   ; 0225BDB4 0410a0e1
	mov      r2, r5                   ; 0225BDB8 0520a0e1
	bl       Sub_02028688             ; 0225BDBC 3132f7eb
	ldr      r1, [pc, #0x10]          ; 0225BDC0 10109fe5
	cmp      r0, #0                   ; 0225BDC4 000050e3
	str      r0, [r1]                 ; 0225BDC8 000081e5
	popne    {r4, r5, r6, pc}         ; 0225BDCC 7080bd18
	bl       CacheMpu_020076A4        ; 0225BDD0 33aef6eb
	pop      {r4, r5, r6, pc}         ; 0225BDD4 7080bde8
	.word    0x02264084          ; 0225BDD8


DwcSub_0225BDDC::
; Leaf function (calls nothing)
; arm at 0x0225BDDC, 0x20 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225BDDC 10402de9
	ldr      r4, [pc, #0x10]          ; 0225BDE0 10409fe5
	ldr      r0, [r4]                 ; 0225BDE4 000094e5
	bl       Thunk_020286C0           ; 0225BDE8 3432f7eb
	mov      r0, #0                   ; 0225BDEC 0000a0e3
	str      r0, [r4]                 ; 0225BDF0 000084e5
	pop      {r4, pc}                 ; 0225BDF4 1080bde8
	.word    0x02264084          ; 0225BDF8


Sub_0225BDFC::
; Leaf function (calls nothing)
; arm at 0x0225BDFC, 0x4C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225BDFC 70402de9
	mov      r6, r0                   ; 0225BE00 0060a0e1
	mov      r0, #1                   ; 0225BE04 0100a0e3
	mov      r4, r1                   ; 0225BE08 0140a0e1
	bl       Irq_02004AB0             ; 0225BE0C 27a3f6eb
	ldr      r1, [pc, #0x2c]          ; 0225BE10 2c109fe5
	mov      r5, r0                   ; 0225BE14 0050a0e1
	ldr      r0, [r1]                 ; 0225BE18 000091e5
	mov      r1, r6                   ; 0225BE1C 0610a0e1
	mov      r2, r4                   ; 0225BE20 0420a0e1
	bl       HeapAlloc                ; 0225BE24 2832f7eb
	movs     r4, r0                   ; 0225BE28 0040b0e1
	bne      .loc_0225BE34            ; 0225BE2C 0000001a
	bl       CacheMpu_020076A4        ; 0225BE30 1baef6eb
.loc_0225BE34:
	mov      r0, r5                   ; 0225BE34 0500a0e1
	bl       Irq_02004A80             ; 0225BE38 10a3f6eb
	mov      r0, r4                   ; 0225BE3C 0400a0e1
	pop      {r4, r5, r6, pc}         ; 0225BE40 7080bde8
	.word    0x02264084          ; 0225BE44


Sub_0225BE48::
; General logic (not yet identified)
; arm at 0x0225BE48, 0x24 bytes
; calls: Sub_0225BDFC
; called from 38 known site(s)
	.arm
	push     {r4, lr}                 ; 0225BE48 10402de9
	mov      r4, r0                   ; 0225BE4C 0040a0e1
	bl       Sub_0225BDFC             ; 0225BE50 e9ffffeb
	mov      r2, r4                   ; 0225BE54 0420a0e1
	mov      r1, #0                   ; 0225BE58 0010a0e3
	mov      r4, r0                   ; 0225BE5C 0040a0e1
	bl       MiCpuFill8               ; 0225BE60 48b0f6eb
	mov      r0, r4                   ; 0225BE64 0400a0e1
	pop      {r4, pc}                 ; 0225BE68 1080bde8


Sub_0225BE6C::
; Leaf function (calls nothing)
; arm at 0x0225BE6C, 0x44 bytes
; called from 36 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225BE6C 38402de9
	mov      r5, r0                   ; 0225BE70 0050a0e1
	mov      r0, #1                   ; 0225BE74 0100a0e3
	bl       Irq_02004AB0             ; 0225BE78 0ca3f6eb
	ldr      r1, [r5]                 ; 0225BE7C 001095e5
	mov      r4, r0                   ; 0225BE80 0040a0e1
	cmp      r1, #0                   ; 0225BE84 000051e3
	popeq    {r3, r4, r5, pc}         ; 0225BE88 3880bd08
	ldr      r0, [pc, #0x18]          ; 0225BE8C 18009fe5
	ldr      r0, [r0]                 ; 0225BE90 000090e5
	bl       HeapFree                 ; 0225BE94 1832f7eb
	mov      r0, r4                   ; 0225BE98 0400a0e1
	bl       Irq_02004A80             ; 0225BE9C f7a2f6eb
	mov      r0, #0                   ; 0225BEA0 0000a0e3
	str      r0, [r5]                 ; 0225BEA4 000085e5
	pop      {r3, r4, r5, pc}         ; 0225BEA8 3880bde8
	.word    0x02264084          ; 0225BEAC


Sub_0225BEB0::
; Leaf function (calls nothing)
; arm at 0x0225BEB0, 0x3C bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225BEB0 38402de9
	mov      r5, r0                   ; 0225BEB4 0050a0e1
	mov      r0, #1                   ; 0225BEB8 0100a0e3
	bl       Irq_02004AB0             ; 0225BEBC fba2f6eb
	mov      r4, r0                   ; 0225BEC0 0040a0e1
	cmp      r5, #0                   ; 0225BEC4 000055e3
	popeq    {r3, r4, r5, pc}         ; 0225BEC8 3880bd08
	ldr      r0, [pc, #0x14]          ; 0225BECC 14009fe5
	mov      r1, r5                   ; 0225BED0 0510a0e1
	ldr      r0, [r0]                 ; 0225BED4 000090e5
	bl       HeapFree                 ; 0225BED8 0732f7eb
	mov      r0, r4                   ; 0225BEDC 0400a0e1
	bl       Irq_02004A80             ; 0225BEE0 e6a2f6eb
	pop      {r3, r4, r5, pc}         ; 0225BEE4 3880bde8
	.word    0x02264084          ; 0225BEE8


DwcSub_0225BEEC::
; General logic (not yet identified)
; arm at 0x0225BEEC, 0x80 bytes, class: input
; calls: Sub_0225BE48, Input_0225BFA0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225BEEC 10402de9
	sub      sp, sp, #8               ; 0225BEF0 08d04de2
	mov      r0, #0x3a                ; 0225BEF4 3a00a0e3
	mov      r1, #4                   ; 0225BEF8 0410a0e3
	bl       Sub_0225BE48             ; 0225BEFC d1ffffeb
	ldr      r1, [pc, #0x60]          ; 0225BF00 60109fe5
	str      r0, [r1, #4]             ; 0225BF04 040081e5
	add      r0, sp, #0               ; 0225BF08 00008de2
	bl       Math_0200D7CC            ; 0225BF0C 2ec6f6eb
	cmp      r0, #0                   ; 0225BF10 000050e3
	bne      .loc_0225BF1C            ; 0225BF14 0000001a
	bl       CacheMpu_020076A4        ; 0225BF18 e1adf6eb
.loc_0225BF1C:
	add      r0, sp, #0               ; 0225BF1C 00008de2
	bl       Math_0200D860            ; 0225BF20 4ec6f6eb
	ldr      r1, [pc, #0x3c]          ; 0225BF24 3c109fe5
	mov      r0, #0                   ; 0225BF28 0000a0e3
	ldr      r2, [r1, #4]             ; 0225BF2C 042091e5
	mov      r1, #4                   ; 0225BF30 0410a0e3
	mov      r3, #5                   ; 0225BF34 0530a0e3
	bl       Ipc_0200DA40             ; 0225BF38 c0c6f6eb
	mov      r4, #2                   ; 0225BF3C 0240a0e3
	mov      r0, r4                   ; 0225BF40 0400a0e1
	bl       Strlen_0200DF00          ; 0225BF44 edc7f6eb
	mov      r0, r4                   ; 0225BF48 0400a0e1
	bl       Sub_0200DF18             ; 0225BF4C f1c7f6eb
	cmp      r0, #0                   ; 0225BF50 000050e3
	beq      .loc_0225BF5C            ; 0225BF54 0000000a
	bl       CacheMpu_020076A4        ; 0225BF58 d1adf6eb
.loc_0225BF5C:
	bl       Input_0225BFA0           ; 0225BF5C 0f0000eb
	add      sp, sp, #8               ; 0225BF60 08d08de2
	pop      {r4, pc}                 ; 0225BF64 1080bde8
	.word    0x02264088          ; 0225BF68


DwcSub_0225BF6C::
; Contains a loop
; arm at 0x0225BF6C, 0x34 bytes, class: input
; calls: Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225BF6C 10402de9
	mov      r4, #4                   ; 0225BF70 0440a0e3
.loc_0225BF74:
	bl       Ipc_0200DB48             ; 0225BF74 f3c6f6eb
	mov      r0, r4                   ; 0225BF78 0400a0e1
	bl       Strlen_0200DF00          ; 0225BF7C dfc7f6eb
	mov      r0, r4                   ; 0225BF80 0400a0e1
	bl       Sub_0200DF18             ; 0225BF84 e3c7f6eb
	cmp      r0, #0                   ; 0225BF88 000050e3
	bne      .loc_0225BF74            ; 0225BF8C f8ffff1a
	ldr      r0, [pc, #4]             ; 0225BF90 04009fe5
	bl       Sub_0225BE6C             ; 0225BF94 b4ffffeb
	pop      {r4, pc}                 ; 0225BF98 1080bde8
	.word    0x0226408C          ; 0225BF9C


Input_0225BFA0::
; General logic (not yet identified)
; arm at 0x0225BFA0, 0x10 bytes, class: input
; calls: Input_0225BFB0, Sub_0225C0C0
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0225BFA0 08402de9
	bl       Input_0225BFB0           ; 0225BFA4 010000eb
	bl       Sub_0225C0C0             ; 0225BFA8 440000eb
	pop      {r3, pc}                 ; 0225BFAC 0880bde8


Input_0225BFB0::
; Accesses hardware: KEYINPUT/KEYCNT
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225BFB0, 0x110 bytes, class: input
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225BFB0 f8402de9
	; HW: KEYINPUT/KEYCNT
	ldr      r0, [pc, #0xf4]          ; 0225BFB4 f4009fe5
	ldr      r1, [pc, #0xf4]          ; 0225BFB8 f4109fe5
	; HW: KEYINPUT/KEYCNT
	ldrh     r2, [r0]                 ; 0225BFBC b020d0e1
	ldrh     r0, [r1]                 ; 0225BFC0 b000d1e1
	ldr      r4, [pc, #0xec]          ; 0225BFC4 ec409fe5
	mov      r3, #0                   ; 0225BFC8 0030a0e3
	orr      r0, r2, r0               ; 0225BFCC 000082e1
	eor      r0, r0, r1, lsr #12      ; 0225BFD0 210620e0
	and      r0, r0, r1, lsr #12      ; 0225BFD4 210600e0
	lsl      r1, r0, #0x10            ; 0225BFD8 0018a0e1
	lsr      r5, r1, #0x10            ; 0225BFDC 2158a0e1
	and      r2, r5, #0x40            ; 0225BFE0 402005e2
	and      r5, r5, #0x20            ; 0225BFE4 205005e2
	mvn      r2, r2, lsl #1           ; 0225BFE8 8220e0e1
	ldr      r0, [r4, #4]             ; 0225BFEC 040094e5
	and      r1, r2, r1, lsr #16      ; 0225BFF0 211802e0
	mvn      r5, r5, asr #1           ; 0225BFF4 c550e0e1
	and      r1, r5, r1               ; 0225BFF8 011005e0
	lsl      r1, r1, #0x10            ; 0225BFFC 0118a0e1
	ldrh     r2, [r0, #0x30]          ; 0225C000 b023d0e1
	lsr      ip, r1, #0x10            ; 0225C004 21c8a0e1
	mov      r5, #0x28                ; 0225C008 2850a0e3
	eor      r2, r2, r1, lsr #16      ; 0225C00C 212822e0
	and      r2, r2, r1, lsr #16      ; 0225C010 212802e0
	strh     r2, [r0, #0x32]          ; 0225C014 b223c0e1
	ldrh     r2, [r0, #0x30]          ; 0225C018 b023d0e1
	ldr      r0, [r4, #4]             ; 0225C01C 040094e5
	eor      r1, r2, r1, lsr #16      ; 0225C020 211822e0
	and      r1, r2, r1               ; 0225C024 011002e0
	strh     r1, [r0, #0x36]          ; 0225C028 b613c0e1
	ldr      r0, [r4, #4]             ; 0225C02C 040094e5
	mov      r2, #1                   ; 0225C030 0120a0e3
	strh     ip, [r0, #0x30]          ; 0225C034 b0c3c0e1
	ldr      r1, [r4, #4]             ; 0225C038 041094e5
	ldrh     r0, [r1, #0x32]          ; 0225C03C b203d1e1
	strh     r0, [r1, #0x34]          ; 0225C040 b403c1e1
	ldr      r0, [pc, #0x70]          ; 0225C044 70009fe5
	mov      r1, r3                   ; 0225C048 0310a0e1
.loc_0225C04C:
	lsl      r6, r2, r3               ; 0225C04C 1263a0e1
	lsl      lr, r6, #0x10            ; 0225C050 06e8a0e1
	tst      ip, lr, lsr #16          ; 0225C054 2e081ce1
	strbeq   r1, [r0, r3]             ; 0225C058 0310c007
	beq      .loc_0225C0A0            ; 0225C05C 0f00000a
	ldrb     r6, [r0, r3]             ; 0225C060 0360d0e7
	add      r7, r6, #1               ; 0225C064 017086e2
	and      r6, r7, #0xff            ; 0225C068 ff6007e2
	strb     r7, [r0, r3]             ; 0225C06C 0370c0e7
	cmp      r6, #0x28                ; 0225C070 280056e3
	ldreq    r7, [r4, #4]             ; 0225C074 04709405
	ldrheq   r6, [r7, #0x34]          ; 0225C078 b463d701
	orreq    r6, r6, lr, lsr #16      ; 0225C07C 2e688601
	strheq   r6, [r7, #0x34]          ; 0225C080 b463c701
	beq      .loc_0225C0A0            ; 0225C084 0500000a
	cmp      r6, #0x2f                ; 0225C088 2f0056e3
	ldreq    r7, [r4, #4]             ; 0225C08C 04709405
	strbeq   r5, [r0, r3]             ; 0225C090 0350c007
	ldrheq   r6, [r7, #0x34]          ; 0225C094 b463d701
	orreq    r6, r6, lr, lsr #16      ; 0225C098 2e688601
	strheq   r6, [r7, #0x34]          ; 0225C09C b463c701
.loc_0225C0A0:
	add      r3, r3, #1               ; 0225C0A0 013083e2
	cmp      r3, #0xe                 ; 0225C0A4 0e0053e3
	blt      .loc_0225C04C            ; 0225C0A8 e7ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0225C0AC f880bde8
	; HW: KEYINPUT/KEYCNT
	.word    0x04000130          ; 0225C0B0
	.word    0x02FFFFA8          ; 0225C0B4
	.word    0x02264088          ; 0225C0B8
	.word    0x02264090          ; 0225C0BC


Sub_0225C0C0::
; Contains a loop
; arm at 0x0225C0C0, 0x198 bytes
; calls: Thunk_0225BA1C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0225C0C0 f0412de9
	sub      sp, sp, #8               ; 0225C0C4 08d04de2
	ldr      r0, [pc, #0x184]         ; 0225C0C8 84019fe5
	mov      r5, #0                   ; 0225C0CC 0050a0e3
	ldr      r0, [r0, #4]             ; 0225C0D0 040090e5
	ldrb     r0, [r0, #0x38]          ; 0225C0D4 3800d0e5
	lsl      r0, r0, #0x1f            ; 0225C0D8 800fa0e1
	lsrs     r0, r0, #0x1f            ; 0225C0DC a00fb0e1
	movne    r6, #1                   ; 0225C0E0 0160a013
	moveq    r6, #0                   ; 0225C0E4 0060a003
	bl       Thunk_0200DBE8           ; 0225C0E8 bec6f6eb
	ldr      r7, [pc, #0x160]         ; 0225C0EC 60719fe5
	mov      r4, r5                   ; 0225C0F0 0540a0e1
	ldr      r3, [r7, #4]             ; 0225C0F4 043097e5
	mov      r8, #5                   ; 0225C0F8 0580a0e3
	ldrh     r2, [r3, #0x28]          ; 0225C0FC b822d3e1
	ldrh     r1, [r3, #0x2a]          ; 0225C100 ba12d3e1
	strh     r2, [r3, #0x2c]          ; 0225C104 bc22c3e1
	strh     r1, [r3, #0x2e]          ; 0225C108 be12c3e1
.loc_0225C10C:
	ldr      r1, [r7, #4]             ; 0225C10C 041097e5
	add      r1, r1, r0, lsl #3       ; 0225C110 801181e0
	ldrh     r2, [r1, #4]             ; 0225C114 b420d1e1
	cmp      r2, #1                   ; 0225C118 010052e3
	ldrheq   r2, [r1, #6]             ; 0225C11C b620d101
	cmpeq    r2, #0                   ; 0225C120 00005203
	bne      .loc_0225C150            ; 0225C124 0900001a
	add      r0, sp, #0               ; 0225C128 00008de2
	mov      r5, #1                   ; 0225C12C 0150a0e3
	bl       Sub_0200DDE4             ; 0225C130 2bc7f6eb
	ldr      r1, [pc, #0x118]         ; 0225C134 18119fe5
	ldrh     r0, [sp]                 ; 0225C138 b000dde1
	ldr      r2, [r1, #4]             ; 0225C13C 042091e5
	ldrh     r1, [sp, #2]             ; 0225C140 b210dde1
	add      r2, r2, #0x28            ; 0225C144 282082e2
	bl       Thunk_0225BA1C           ; 0225C148 33feffeb
	b        .loc_0225C168            ; 0225C14C 050000ea
.loc_0225C150:
	mov      r1, r8                   ; 0225C150 0810a0e1
	add      r4, r4, #1               ; 0225C154 014084e2
	add      r0, r0, #4               ; 0225C158 040080e2
	bl       Math_020012F4            ; 0225C15C 6494f6eb
	cmp      r4, #4                   ; 0225C160 040054e3
	blt      .loc_0225C10C            ; 0225C164 e8ffffba
.loc_0225C168:
	ldr      r0, [pc, #0xe4]          ; 0225C168 e4009fe5
	eor      r7, r5, r6               ; 0225C16C 067025e0
	ldr      r4, [r0, #4]             ; 0225C170 044090e5
	and      r1, r5, r7               ; 0225C174 071005e0
	ldrb     r3, [r4, #0x38]          ; 0225C178 3830d4e5
	and      r2, r1, #0xff            ; 0225C17C ff2001e2
	and      r1, r6, r7               ; 0225C180 071006e0
	bic      r3, r3, #2               ; 0225C184 0230c3e3
	lsl      r2, r2, #0x1f            ; 0225C188 822fa0e1
	orr      r2, r3, r2, lsr #30      ; 0225C18C 222f83e1
	strb     r2, [r4, #0x38]          ; 0225C190 3820c4e5
	ldr      r4, [r0, #4]             ; 0225C194 044090e5
	and      r1, r1, #0xff            ; 0225C198 ff1001e2
	ldrb     r3, [r4, #0x38]          ; 0225C19C 3830d4e5
	lsl      r2, r1, #0x1f            ; 0225C1A0 812fa0e1
	cmp      r5, #0                   ; 0225C1A4 000055e3
	bic      r3, r3, #8               ; 0225C1A8 0830c3e3
	orr      r2, r3, r2, lsr #28      ; 0225C1AC 222e83e1
	strb     r2, [r4, #0x38]          ; 0225C1B0 3820c4e5
	ldr      r3, [r0, #4]             ; 0225C1B4 043090e5
	and      r1, r5, #1               ; 0225C1B8 011005e2
	ldrb     r2, [r3, #0x38]          ; 0225C1BC 3820d3e5
	addeq    sp, sp, #8               ; 0225C1C0 08d08d02
	bic      r2, r2, #1               ; 0225C1C4 0120c2e3
	orr      r1, r2, r1               ; 0225C1C8 011082e1
	strb     r1, [r3, #0x38]          ; 0225C1CC 3810c3e5
	ldr      r3, [r0, #4]             ; 0225C1D0 043090e5
	ldrb     r2, [r3, #0x38]          ; 0225C1D4 3820d3e5
	lsl      r1, r2, #0x1e            ; 0225C1D8 021fa0e1
	lsr      r1, r1, #0x1f            ; 0225C1DC a11fa0e1
	bic      r2, r2, #4               ; 0225C1E0 0420c2e3
	lsl      r1, r1, #0x1f            ; 0225C1E4 811fa0e1
	orr      r1, r2, r1, lsr #29      ; 0225C1E8 a11e82e1
	strb     r1, [r3, #0x38]          ; 0225C1EC 3810c3e5
	moveq    r1, #0                   ; 0225C1F0 0010a003
	strbeq   r1, [r0, #1]             ; 0225C1F4 0110c005
	popeq    {r4, r5, r6, r7, r8, pc} ; 0225C1F8 f081bd08
	ldrb     r1, [r0, #1]             ; 0225C1FC 0110d0e5
	add      r2, r1, #1               ; 0225C200 012081e2
	and      r1, r2, #0xff            ; 0225C204 ff1002e2
	cmp      r1, #0x28                ; 0225C208 280051e3
	strb     r2, [r0, #1]             ; 0225C20C 0120c0e5
	ldreq    r1, [r0, #4]             ; 0225C210 04109005
	addeq    sp, sp, #8               ; 0225C214 08d08d02
	ldrbeq   r0, [r1, #0x38]          ; 0225C218 3800d105
	orreq    r0, r0, #4               ; 0225C21C 04008003
	strbeq   r0, [r1, #0x38]          ; 0225C220 3800c105
	popeq    {r4, r5, r6, r7, r8, pc} ; 0225C224 f081bd08
	cmp      r1, #0x2f                ; 0225C228 2f0051e3
	addne    sp, sp, #8               ; 0225C22C 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 0225C230 f081bd18
	ldr      r3, [r0, #4]             ; 0225C234 043090e5
	mov      r1, #0x28                ; 0225C238 2810a0e3
	ldrb     r2, [r3, #0x38]          ; 0225C23C 3820d3e5
	orr      r2, r2, #4               ; 0225C240 042082e3
	strb     r2, [r3, #0x38]          ; 0225C244 3820c3e5
	strb     r1, [r0, #1]             ; 0225C248 0110c0e5
	add      sp, sp, #8               ; 0225C24C 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0225C250 f081bde8
	.word    0x02264088          ; 0225C254


Sub_0225C258::
; Leaf function (calls nothing)
; arm at 0x0225C258, 0x40 bytes
; called from 25 known site(s)
	.arm
	ldr      r1, [pc, #0x30]          ; 0225C258 30109fe5
	ldrh     r1, [r1]                 ; 0225C25C b010d1e1
	and      r1, r1, #0x8000          ; 0225C260 021901e2
	asrs     r1, r1, #0xf             ; 0225C264 c117b0e1
	movne    r0, #0                   ; 0225C268 0000a013
	bxne     lr                       ; 0225C26C 1eff2f11
	ldr      r1, [pc, #0x1c]          ; 0225C270 1c109fe5
	ldr      r1, [r1, #4]             ; 0225C274 041091e5
	ldrh     r1, [r1, #0x32]          ; 0225C278 b213d1e1
	and      r1, r0, r1               ; 0225C27C 011000e0
	cmp      r0, r1                   ; 0225C280 010050e1
	moveq    r0, #1                   ; 0225C284 0100a003
	movne    r0, #0                   ; 0225C288 0000a013
	bx       lr                       ; 0225C28C 1eff2fe1
	.word    0x02FFFFA8          ; 0225C290
	.word    0x02264088          ; 0225C294


Sub_0225C298::
; Leaf function (calls nothing)
; arm at 0x0225C298, 0x40 bytes
; called from 8 known site(s)
	.arm
	ldr      r1, [pc, #0x30]          ; 0225C298 30109fe5
	ldrh     r1, [r1]                 ; 0225C29C b010d1e1
	and      r1, r1, #0x8000          ; 0225C2A0 021901e2
	asrs     r1, r1, #0xf             ; 0225C2A4 c117b0e1
	movne    r0, #0                   ; 0225C2A8 0000a013
	bxne     lr                       ; 0225C2AC 1eff2f11
	ldr      r1, [pc, #0x1c]          ; 0225C2B0 1c109fe5
	ldr      r1, [r1, #4]             ; 0225C2B4 041091e5
	ldrh     r1, [r1, #0x34]          ; 0225C2B8 b413d1e1
	and      r1, r0, r1               ; 0225C2BC 011000e0
	cmp      r0, r1                   ; 0225C2C0 010050e1
	moveq    r0, #1                   ; 0225C2C4 0100a003
	movne    r0, #0                   ; 0225C2C8 0000a013
	bx       lr                       ; 0225C2CC 1eff2fe1
	.word    0x02FFFFA8          ; 0225C2D0
	.word    0x02264088          ; 0225C2D4


Sub_0225C2D8::
; Leaf function (calls nothing)
; arm at 0x0225C2D8, 0x40 bytes
; called from 4 known site(s)
	.arm
	ldr      r1, [pc, #0x30]          ; 0225C2D8 30109fe5
	ldrh     r1, [r1]                 ; 0225C2DC b010d1e1
	and      r1, r1, #0x8000          ; 0225C2E0 021901e2
	asrs     r1, r1, #0xf             ; 0225C2E4 c117b0e1
	movne    r0, #0                   ; 0225C2E8 0000a013
	bxne     lr                       ; 0225C2EC 1eff2f11
	ldr      r1, [pc, #0x1c]          ; 0225C2F0 1c109fe5
	ldr      r1, [r1, #4]             ; 0225C2F4 041091e5
	ldrh     r1, [r1, #0x36]          ; 0225C2F8 b613d1e1
	and      r1, r0, r1               ; 0225C2FC 011000e0
	cmp      r0, r1                   ; 0225C300 010050e1
	moveq    r0, #1                   ; 0225C304 0100a003
	movne    r0, #0                   ; 0225C308 0000a013
	bx       lr                       ; 0225C30C 1eff2fe1
	.word    0x02FFFFA8          ; 0225C310
	.word    0x02264088          ; 0225C314


Sub_0225C318::
; Leaf function (calls nothing)
; arm at 0x0225C318, 0x88 bytes
; called from 4 known site(s)
	.arm
	ldr      r1, [pc, #0x78]          ; 0225C318 78109fe5
	ldrh     r1, [r1]                 ; 0225C31C b010d1e1
	and      r1, r1, #0x8000          ; 0225C320 021901e2
	asrs     r1, r1, #0xf             ; 0225C324 c117b0e1
	movne    r0, #0                   ; 0225C328 0000a013
	bxne     lr                       ; 0225C32C 1eff2f11
	ldr      r1, [pc, #0x64]          ; 0225C330 64109fe5
	ldr      r3, [r1, #4]             ; 0225C334 043091e5
	ldrb     r1, [r3, #0x38]          ; 0225C338 3810d3e5
	lsl      r1, r1, #0x1f            ; 0225C33C 811fa0e1
	lsrs     r1, r1, #0x1f            ; 0225C340 a11fb0e1
	moveq    r0, #0                   ; 0225C344 0000a003
	bxeq     lr                       ; 0225C348 1eff2f01
	ldrh     r2, [r3, #0x28]          ; 0225C34C b822d3e1
	ldrh     r1, [r0]                 ; 0225C350 b010d0e1
	cmp      r1, r2                   ; 0225C354 020051e1
	movhi    r0, #0                   ; 0225C358 0000a083
	bxhi     lr                       ; 0225C35C 1eff2f81
	ldrh     r1, [r0, #4]             ; 0225C360 b410d0e1
	cmp      r1, r2                   ; 0225C364 020051e1
	movlo    r0, #0                   ; 0225C368 0000a033
	bxlo     lr                       ; 0225C36C 1eff2f31
	ldrh     r2, [r3, #0x2a]          ; 0225C370 ba22d3e1
	ldrh     r1, [r0, #2]             ; 0225C374 b210d0e1
	cmp      r1, r2                   ; 0225C378 020051e1
	movhi    r0, #0                   ; 0225C37C 0000a083
	bxhi     lr                       ; 0225C380 1eff2f81
	ldrh     r0, [r0, #6]             ; 0225C384 b600d0e1
	cmp      r0, r2                   ; 0225C388 020050e1
	movhs    r0, #1                   ; 0225C38C 0100a023
	movlo    r0, #0                   ; 0225C390 0000a033
	bx       lr                       ; 0225C394 1eff2fe1
	.word    0x02FFFFA8          ; 0225C398
	.word    0x02264088          ; 0225C39C


Sub_0225C3A0::
; Leaf function (calls nothing)
; arm at 0x0225C3A0, 0x88 bytes
; called from 12 known site(s)
	.arm
	ldr      r1, [pc, #0x78]          ; 0225C3A0 78109fe5
	ldrh     r1, [r1]                 ; 0225C3A4 b010d1e1
	and      r1, r1, #0x8000          ; 0225C3A8 021901e2
	asrs     r1, r1, #0xf             ; 0225C3AC c117b0e1
	movne    r0, #0                   ; 0225C3B0 0000a013
	bxne     lr                       ; 0225C3B4 1eff2f11
	ldr      r1, [pc, #0x64]          ; 0225C3B8 64109fe5
	ldr      r3, [r1, #4]             ; 0225C3BC 043091e5
	ldrb     r1, [r3, #0x38]          ; 0225C3C0 3810d3e5
	lsl      r1, r1, #0x1e            ; 0225C3C4 011fa0e1
	lsrs     r1, r1, #0x1f            ; 0225C3C8 a11fb0e1
	moveq    r0, #0                   ; 0225C3CC 0000a003
	bxeq     lr                       ; 0225C3D0 1eff2f01
	ldrh     r2, [r3, #0x28]          ; 0225C3D4 b822d3e1
	ldrh     r1, [r0]                 ; 0225C3D8 b010d0e1
	cmp      r1, r2                   ; 0225C3DC 020051e1
	movhi    r0, #0                   ; 0225C3E0 0000a083
	bxhi     lr                       ; 0225C3E4 1eff2f81
	ldrh     r1, [r0, #4]             ; 0225C3E8 b410d0e1
	cmp      r1, r2                   ; 0225C3EC 020051e1
	movlo    r0, #0                   ; 0225C3F0 0000a033
	bxlo     lr                       ; 0225C3F4 1eff2f31
	ldrh     r2, [r3, #0x2a]          ; 0225C3F8 ba22d3e1
	ldrh     r1, [r0, #2]             ; 0225C3FC b210d0e1
	cmp      r1, r2                   ; 0225C400 020051e1
	movhi    r0, #0                   ; 0225C404 0000a083
	bxhi     lr                       ; 0225C408 1eff2f81
	ldrh     r0, [r0, #6]             ; 0225C40C b600d0e1
	cmp      r0, r2                   ; 0225C410 020050e1
	movhs    r0, #1                   ; 0225C414 0100a023
	movlo    r0, #0                   ; 0225C418 0000a033
	bx       lr                       ; 0225C41C 1eff2fe1
	.word    0x02FFFFA8          ; 0225C420
	.word    0x02264088          ; 0225C424


Sub_0225C428::
; Leaf function (calls nothing)
; arm at 0x0225C428, 0x88 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x78]          ; 0225C428 78109fe5
	ldrh     r1, [r1]                 ; 0225C42C b010d1e1
	and      r1, r1, #0x8000          ; 0225C430 021901e2
	asrs     r1, r1, #0xf             ; 0225C434 c117b0e1
	movne    r0, #0                   ; 0225C438 0000a013
	bxne     lr                       ; 0225C43C 1eff2f11
	ldr      r1, [pc, #0x64]          ; 0225C440 64109fe5
	ldr      r3, [r1, #4]             ; 0225C444 043091e5
	ldrb     r1, [r3, #0x38]          ; 0225C448 3810d3e5
	lsl      r1, r1, #0x1d            ; 0225C44C 811ea0e1
	lsrs     r1, r1, #0x1f            ; 0225C450 a11fb0e1
	moveq    r0, #0                   ; 0225C454 0000a003
	bxeq     lr                       ; 0225C458 1eff2f01
	ldrh     r2, [r3, #0x28]          ; 0225C45C b822d3e1
	ldrh     r1, [r0]                 ; 0225C460 b010d0e1
	cmp      r1, r2                   ; 0225C464 020051e1
	movhi    r0, #0                   ; 0225C468 0000a083
	bxhi     lr                       ; 0225C46C 1eff2f81
	ldrh     r1, [r0, #4]             ; 0225C470 b410d0e1
	cmp      r1, r2                   ; 0225C474 020051e1
	movlo    r0, #0                   ; 0225C478 0000a033
	bxlo     lr                       ; 0225C47C 1eff2f31
	ldrh     r2, [r3, #0x2a]          ; 0225C480 ba22d3e1
	ldrh     r1, [r0, #2]             ; 0225C484 b210d0e1
	cmp      r1, r2                   ; 0225C488 020051e1
	movhi    r0, #0                   ; 0225C48C 0000a083
	bxhi     lr                       ; 0225C490 1eff2f81
	ldrh     r0, [r0, #6]             ; 0225C494 b600d0e1
	cmp      r0, r2                   ; 0225C498 020050e1
	movhs    r0, #1                   ; 0225C49C 0100a023
	movlo    r0, #0                   ; 0225C4A0 0000a033
	bx       lr                       ; 0225C4A4 1eff2fe1
	.word    0x02FFFFA8          ; 0225C4A8
	.word    0x02264088          ; 0225C4AC


Sub_0225C4B0::
; Leaf function (calls nothing)
; arm at 0x0225C4B0, 0x88 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x78]          ; 0225C4B0 78109fe5
	ldrh     r1, [r1]                 ; 0225C4B4 b010d1e1
	and      r1, r1, #0x8000          ; 0225C4B8 021901e2
	asrs     r1, r1, #0xf             ; 0225C4BC c117b0e1
	movne    r0, #0                   ; 0225C4C0 0000a013
	bxne     lr                       ; 0225C4C4 1eff2f11
	ldr      r1, [pc, #0x64]          ; 0225C4C8 64109fe5
	ldr      r3, [r1, #4]             ; 0225C4CC 043091e5
	ldrb     r1, [r3, #0x38]          ; 0225C4D0 3810d3e5
	lsl      r1, r1, #0x1c            ; 0225C4D4 011ea0e1
	lsrs     r1, r1, #0x1f            ; 0225C4D8 a11fb0e1
	moveq    r0, #0                   ; 0225C4DC 0000a003
	bxeq     lr                       ; 0225C4E0 1eff2f01
	ldrh     r2, [r3, #0x28]          ; 0225C4E4 b822d3e1
	ldrh     r1, [r0]                 ; 0225C4E8 b010d0e1
	cmp      r1, r2                   ; 0225C4EC 020051e1
	movhi    r0, #0                   ; 0225C4F0 0000a083
	bxhi     lr                       ; 0225C4F4 1eff2f81
	ldrh     r1, [r0, #4]             ; 0225C4F8 b410d0e1
	cmp      r1, r2                   ; 0225C4FC 020051e1
	movlo    r0, #0                   ; 0225C500 0000a033
	bxlo     lr                       ; 0225C504 1eff2f31
	ldrh     r2, [r3, #0x2a]          ; 0225C508 ba22d3e1
	ldrh     r1, [r0, #2]             ; 0225C50C b210d0e1
	cmp      r1, r2                   ; 0225C510 020051e1
	movhi    r0, #0                   ; 0225C514 0000a083
	bxhi     lr                       ; 0225C518 1eff2f81
	ldrh     r0, [r0, #6]             ; 0225C51C b600d0e1
	cmp      r0, r2                   ; 0225C520 020050e1
	movhs    r0, #1                   ; 0225C524 0100a023
	movlo    r0, #0                   ; 0225C528 0000a033
	bx       lr                       ; 0225C52C 1eff2fe1
	.word    0x02FFFFA8          ; 0225C530
	.word    0x02264088          ; 0225C534


Sub_0225C538::
; General logic (not yet identified)
; arm at 0x0225C538, 0x60 bytes
; calls: Sub_0225C3A0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225C538 08402de9
	sub      sp, sp, #8               ; 0225C53C 08d04de2
	ldr      r1, [pc, #0x4c]          ; 0225C540 4c109fe5
	ldrh     r1, [r1]                 ; 0225C544 b010d1e1
	and      r1, r1, #0x8000          ; 0225C548 021901e2
	asrs     r1, r1, #0xf             ; 0225C54C c117b0e1
	addne    sp, sp, #8               ; 0225C550 08d08d12
	movne    r0, #0                   ; 0225C554 0000a013
	popne    {r3, pc}                 ; 0225C558 0880bd18
	ldrh     ip, [r0]                 ; 0225C55C b0c0d0e1
	ldrh     r3, [r0, #2]             ; 0225C560 b230d0e1
	ldrh     r2, [r0, #4]             ; 0225C564 b420d0e1
	ldrh     r1, [r0, #6]             ; 0225C568 b610d0e1
	add      r0, sp, #0               ; 0225C56C 00008de2
	add      r2, ip, r2               ; 0225C570 02208ce0
	add      r1, r3, r1               ; 0225C574 011083e0
	strh     ip, [sp]                 ; 0225C578 b0c0cde1
	strh     r3, [sp, #2]             ; 0225C57C b230cde1
	strh     r2, [sp, #4]             ; 0225C580 b420cde1
	strh     r1, [sp, #6]             ; 0225C584 b610cde1
	bl       Sub_0225C3A0             ; 0225C588 84ffffeb
	add      sp, sp, #8               ; 0225C58C 08d08de2
	pop      {r3, pc}                 ; 0225C590 0880bde8
	.word    0x02FFFFA8          ; 0225C594


Sub_0225C598::
; Leaf function (calls nothing)
; arm at 0x0225C598, 0x64 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x54]          ; 0225C598 54109fe5
	ldrh     r1, [r1]                 ; 0225C59C b010d1e1
	and      r1, r1, #0x8000          ; 0225C5A0 021901e2
	asrs     r1, r1, #0xf             ; 0225C5A4 c117b0e1
	movne    r0, #0                   ; 0225C5A8 0000a013
	bxne     lr                       ; 0225C5AC 1eff2f11
	ldr      r1, [pc, #0x40]          ; 0225C5B0 40109fe5
	ldr      r3, [r1, #4]             ; 0225C5B4 043091e5
	ldrb     r1, [r3, #0x38]          ; 0225C5B8 3810d3e5
	lsl      r1, r1, #0x1f            ; 0225C5BC 811fa0e1
	lsrs     r1, r1, #0x1f            ; 0225C5C0 a11fb0e1
	ldrhne   r2, [r3, #0x28]          ; 0225C5C4 b822d311
	ldrhne   r1, [r3, #0x2a]          ; 0225C5C8 ba12d311
	strhne   r2, [r0]                 ; 0225C5CC b020c011
	strhne   r1, [r0, #2]             ; 0225C5D0 b210c011
	movne    r0, #1                   ; 0225C5D4 0100a013
	bxne     lr                       ; 0225C5D8 1eff2f11
	ldrh     r2, [r3, #0x2c]          ; 0225C5DC bc22d3e1
	ldrh     r1, [r3, #0x2e]          ; 0225C5E0 be12d3e1
	strh     r2, [r0]                 ; 0225C5E4 b020c0e1
	strh     r1, [r0, #2]             ; 0225C5E8 b210c0e1
	mov      r0, #0                   ; 0225C5EC 0000a0e3
	bx       lr                       ; 0225C5F0 1eff2fe1
	.word    0x02FFFFA8          ; 0225C5F4
	.word    0x02264088          ; 0225C5F8


DwcSub_0225C5FC::
; Accesses hardware: Engine B display regs
; Leaf function (calls nothing)
; arm at 0x0225C5FC, 0xB0 bytes, class: display
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225C5FC 10402de9
	ldr      r4, [pc, #0x98]          ; 0225C600 98409fe5
	ldrb     r0, [r4]                 ; 0225C604 0000d4e5
	cmp      r0, #0                   ; 0225C608 000050e3
	ldr      r0, [pc, #0x90]          ; 0225C60C 90009fe5
	beq      .loc_0225C65C            ; 0225C610 1100000a
	ldrh     r0, [r0]                 ; 0225C614 b000d0e1
	and      r0, r0, #0x8000          ; 0225C618 020900e2
	asrs     r0, r0, #0xf             ; 0225C61C c007b0e1
	popne    {r4, pc}                 ; 0225C620 1080bd18
	mov      r0, #1                   ; 0225C624 0100a0e3
	bl       Power_0200EBBC           ; 0225C628 63c9f6eb
	cmp      r0, #0                   ; 0225C62C 000050e3
	popeq    {r4, pc}                 ; 0225C630 1080bd08
	bl       Timing_0200738C          ; 0225C634 54abf6eb
	bl       Display_02001974         ; 0225C638 cd94f6eb
	; HW: Engine B display regs
	ldr      r1, [pc, #0x64]          ; 0225C63C 64109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 0225C640 000091e5
	orr      r0, r0, #0x10000         ; 0225C644 010880e3
	; HW: Engine B display regs
	str      r0, [r1]                 ; 0225C648 000081e5
	bl       Timing_0200738C          ; 0225C64C 4eabf6eb
	mov      r0, #0                   ; 0225C650 0000a0e3
	strb     r0, [r4]                 ; 0225C654 0000c4e5
	pop      {r4, pc}                 ; 0225C658 1080bde8
.loc_0225C65C:
	ldrh     r0, [r0]                 ; 0225C65C b000d0e1
	and      r0, r0, #0x8000          ; 0225C660 020900e2
	asrs     r0, r0, #0xf             ; 0225C664 c007b0e1
	popeq    {r4, pc}                 ; 0225C668 1080bd08
	bl       Timing_0200738C          ; 0225C66C 46abf6eb
	bl       Display_02001934         ; 0225C670 af94f6eb
	; HW: Engine B display regs
	ldr      r1, [pc, #0x2c]          ; 0225C674 2c109fe5
	; HW: Engine B display regs
	ldr      r0, [r1]                 ; 0225C678 000091e5
	bic      r0, r0, #0x10000         ; 0225C67C 0108c0e3
	; HW: Engine B display regs
	str      r0, [r1]                 ; 0225C680 000081e5
	bl       Timing_0200738C          ; 0225C684 40abf6eb
	mov      r0, #0                   ; 0225C688 0000a0e3
	bl       Power_0200EBBC           ; 0225C68C 4ac9f6eb
	cmp      r0, #0                   ; 0225C690 000050e3
	movne    r0, #1                   ; 0225C694 0100a013
	strbne   r0, [r4]                 ; 0225C698 0000c415
	pop      {r4, pc}                 ; 0225C69C 1080bde8
	.word    0x02264088          ; 0225C6A0
	.word    0x02FFFFA8          ; 0225C6A4
	; HW: Engine B display regs
	.word    0x04001000          ; 0225C6A8


DwcSub_0225C6AC::
; Accesses hardware: IME/IE/IF interrupt regs
; Leaf function (calls nothing)
; arm at 0x0225C6AC, 0x6C bytes, class: irq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225C6AC 70402de9
	; HW: IME/IE/IF interrupt regs
	ldr      r6, [pc, #0x50]          ; 0225C6B0 50609fe5
	ldr      r4, [pc, #0x50]          ; 0225C6B4 50409fe5
	; HW: IME/IE/IF interrupt regs
	ldr      r1, [r6]                 ; 0225C6B8 001096e5
	ldr      r0, [pc, #0x4c]          ; 0225C6BC 4c009fe5
	str      r1, [r4, #4]             ; 0225C6C0 041084e5
	bl       Irq_02004A54             ; 0225C6C4 e2a0f6eb
	mov      r5, #1                   ; 0225C6C8 0150a0e3
	mov      r0, r5                   ; 0225C6CC 0500a0e1
	bl       Irq_02004A80             ; 0225C6D0 eaa0f6eb
	mov      r0, r5                   ; 0225C6D4 0500a0e1
	bl       Strlen_0200493C          ; 0225C6D8 97a0f6eb
	str      r0, [r4]                 ; 0225C6DC 000084e5
	; func pointer
	ldr      r1, [pc, #0x2c]          ; 0225C6E0 2c109fe5
	mov      r0, r5                   ; 0225C6E4 0500a0e1
	bl       Memcpy_020048B4          ; 0225C6E8 71a0f6eb
	mov      r0, r5                   ; 0225C6EC 0500a0e1
	bl       Irq_02004AE0             ; 0225C6F0 faa0f6eb
	sub      r1, r6, #8               ; 0225C6F4 081046e2
	ldrh     r0, [r1]                 ; 0225C6F8 b000d1e1
	strh     r5, [r1]                 ; 0225C6FC b050c1e1
	bl       Sub_020072E0             ; 0225C700 f6aaf6eb
	pop      {r4, r5, r6, pc}         ; 0225C704 7080bde8
	; HW: IME/IE/IF interrupt regs
	.word    0x04000210          ; 0225C708
	.word    0x022640A0          ; 0225C70C
	.word    0x00040018          ; 0225C710
	; func pointer -> Sub_0225C750
	.word    0x0225C750          ; 0225C714


DwcSub_0225C718::
; Accesses hardware: IME/IE/IF interrupt regs
; Leaf function (calls nothing)
; arm at 0x0225C718, 0x38 bytes, class: irq
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225C718 10402de9
	; HW: IME/IE/IF interrupt regs
	ldr      r2, [pc, #0x24]          ; 0225C71C 24209fe5
	mov      r0, #0                   ; 0225C720 0000a0e3
	; HW: IME/IE/IF interrupt regs
	ldrh     r1, [r2]                 ; 0225C724 b010d2e1
	ldr      r4, [pc, #0x1c]          ; 0225C728 1c409fe5
	; HW: IME/IE/IF interrupt regs
	strh     r0, [r2]                 ; 0225C72C b000c2e1
	ldr      r0, [r4, #4]             ; 0225C730 040094e5
	bl       Irq_02004A54             ; 0225C734 c6a0f6eb
	ldr      r1, [r4]                 ; 0225C738 001094e5
	mov      r0, #1                   ; 0225C73C 0100a0e3
	bl       Memcpy_020048B4          ; 0225C740 5ba0f6eb
	pop      {r4, pc}                 ; 0225C744 1080bde8
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 0225C748
	.word    0x022640A0          ; 0225C74C


Sub_0225C750::
; General logic (not yet identified)
; arm at 0x0225C750, 0x28 bytes
; calls: Sub_0225D004
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225C750 08402de9
	mov      r0, #1                   ; 0225C754 0100a0e3
	bl       Sub_0225D004             ; 0225C758 290200eb
	ldr      r0, [pc, #0x10]          ; 0225C75C 10009fe5
	add      r0, r0, #0x3000          ; 0225C760 030a80e2
	ldr      r1, [r0, #0xff8]         ; 0225C764 f81f90e5
	orr      r1, r1, #1               ; 0225C768 011081e3
	str      r1, [r0, #0xff8]         ; 0225C76C f81f80e5
	pop      {r3, pc}                 ; 0225C770 0880bde8
	.word    0x027E0000          ; 0225C774


DwcSub_0225C778::
; General logic (not yet identified)
; arm at 0x0225C778, 0x2C bytes
; calls: Sub_0225BE48
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0225C778 08402de9
	mov      r0, #0x10                ; 0225C77C 1000a0e3
	mov      r1, #4                   ; 0225C780 0410a0e3
	bl       Sub_0225BE48             ; 0225C784 affdffeb
	mov      r2, #0                   ; 0225C788 0020a0e3
	str      r2, [r0]                 ; 0225C78C 002080e5
	add      r1, r0, #8               ; 0225C790 081080e2
	str      r1, [r0, #4]             ; 0225C794 041080e5
	str      r0, [r0, #8]             ; 0225C798 080080e5
	str      r2, [r0, #0xc]           ; 0225C79C 0c2080e5
	pop      {r3, pc}                 ; 0225C7A0 0880bde8


DwcSub_0225C7A4::
; General logic (not yet identified)
; arm at 0x0225C7A4, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 0225C7A4 0f002de9


Sub_0225C7A8::
; General logic (not yet identified)
; arm at 0x0225C7A8, 0x18 bytes
; calls: Sub_0225BE6C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0225C7A8 08402de9
	add      r0, sp, #8               ; 0225C7AC 08008de2
	bl       Sub_0225BE6C             ; 0225C7B0 adfdffeb
	pop      {r3, lr}                 ; 0225C7B4 0840bde8
	add      sp, sp, #0x10            ; 0225C7B8 10d08de2
	bx       lr                       ; 0225C7BC 1eff2fe1


Sub_0225C7C0::
; Leaf function (calls nothing)
; arm at 0x0225C7C0, 0x38 bytes
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 0225C7C0 10402de9
	mov      r4, r0                   ; 0225C7C4 0040a0e1
	mov      r0, #1                   ; 0225C7C8 0100a0e3
	bl       Irq_02004AB0             ; 0225C7CC b7a0f6eb
	ldm      r4, {r2, r3}             ; 0225C7D0 0c0094e8
	str      r3, [r2, #4]             ; 0225C7D4 043082e5
	ldr      r3, [r4]                 ; 0225C7D8 003094e5
	ldr      r2, [r4, #4]             ; 0225C7DC 042094e5
	mov      r1, #0                   ; 0225C7E0 0010a0e3
	str      r3, [r2]                 ; 0225C7E4 003082e5
	str      r1, [r4, #4]             ; 0225C7E8 041084e5
	str      r1, [r4]                 ; 0225C7EC 001084e5
	bl       Irq_02004A80             ; 0225C7F0 a2a0f6eb
	pop      {r4, pc}                 ; 0225C7F4 1080bde8


Sub_0225C7F8::
; Leaf function (calls nothing)
; arm at 0x0225C7F8, 0x30 bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225C7F8 38402de9
	mov      r5, r0                   ; 0225C7FC 0050a0e1
	mov      r0, #1                   ; 0225C800 0100a0e3
	mov      r4, r1                   ; 0225C804 0140a0e1
	bl       Irq_02004AB0             ; 0225C808 a8a0f6eb
	ldr      r1, [r5]                 ; 0225C80C 001095e5
	str      r4, [r1, #4]             ; 0225C810 044081e5
	ldr      r1, [r5]                 ; 0225C814 001095e5
	stm      r4, {r1, r5}             ; 0225C818 220084e8
	str      r4, [r5]                 ; 0225C81C 004085e5
	bl       Irq_02004A80             ; 0225C820 96a0f6eb
	pop      {r3, r4, r5, pc}         ; 0225C824 3880bde8


DwcSub_0225C828::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225C828, 0x10 bytes
; called from 3 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0225C828 04c09fe5
	add      r0, r0, #8               ; 0225C82C 080080e2
	bx       ip                       ; 0225C830 1cff2fe1
	; func pointer -> Sub_0225C7F8
	.word    0x0225C7F8          ; 0225C834


DwcSub_0225C838::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225C838, 0x10 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [r0, #4]             ; 0225C838 040090e5
	; func pointer
	ldr      ip, [pc]                 ; 0225C83C 00c09fe5
	bx       ip                       ; 0225C840 1cff2fe1
	; func pointer -> Sub_0225C7F8
	.word    0x0225C7F8          ; 0225C844


DwcSub_0225C848::
; Contains a loop
; arm at 0x0225C848, 0x90 bytes
; calls: Sub_0225BE48, Sub_0225AE44, Sub_0225D0B4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225C848 f8402de9
	ldr      r0, [pc, #0x78]          ; 0225C84C 78009fe5
	mov      r1, #4                   ; 0225C850 0410a0e3
	bl       Sub_0225BE48             ; 0225C854 7bfdffeb
	mov      r1, r0                   ; 0225C858 0010a0e1
	ldr      r4, [pc, #0x6c]          ; 0225C85C 6c409fe5
	mov      r0, #0x200               ; 0225C860 020ca0e3
	mov      r2, #0x800               ; 0225C864 022ba0e3
	str      r1, [r4]                 ; 0225C868 001084e5
	bl       Memcpy_02007EF0          ; 0225C86C 9fadf6eb
	mov      r7, #0                   ; 0225C870 0070a0e3
	mov      r6, #0x40                ; 0225C874 4060a0e3
	mov      r5, #8                   ; 0225C878 0850a0e3
.loc_0225C87C:
	ldr      r1, [r4]                 ; 0225C87C 001094e5
	mov      r0, r6                   ; 0225C880 0600a0e1
	mov      r2, r5                   ; 0225C884 0520a0e1
	add      r1, r1, r7, lsl #10      ; 0225C888 071581e0
	bl       Sub_0225AE44             ; 0225C88C 6cf9ffeb
	ldr      r1, [r4]                 ; 0225C890 001094e5
	add      r1, r1, r7, lsl #2       ; 0225C894 071181e0
	add      r7, r7, #1               ; 0225C898 017087e2
	str      r0, [r1, #0x800]         ; 0225C89C 000881e5
	cmp      r7, #2                   ; 0225C8A0 020057e3
	blt      .loc_0225C87C            ; 0225C8A4 f4ffffba
	; func pointer
	ldr      r1, [pc, #0x24]          ; 0225C8A8 24109fe5
	mov      r0, #1                   ; 0225C8AC 0100a0e3
	mov      r2, #0                   ; 0225C8B0 0020a0e3
	mov      r3, #0xc8                ; 0225C8B4 c830a0e3
	bl       Sub_0225D0B4             ; 0225C8B8 fd0100eb
	ldr      r1, [pc, #0xc]           ; 0225C8BC 0c109fe5
	ldr      r1, [r1]                 ; 0225C8C0 001091e5
	str      r0, [r1, #0x808]         ; 0225C8C4 080881e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0225C8C8 f880bde8
	.word    0x0000080C          ; 0225C8CC
	.word    0x022640A8          ; 0225C8D0
	; func pointer -> Sub_0225C8D8
	.word    0x0225C8D8          ; 0225C8D4


Sub_0225C8D8::
; Leaf function (calls nothing)
; arm at 0x0225C8D8, 0x48 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0225C8D8 70402de9
	ldr      r4, [pc, #0x38]          ; 0225C8DC 38409fe5
	mov      r1, #0x800               ; 0225C8E0 021ba0e3
	ldr      r0, [r4]                 ; 0225C8E4 000094e5
	bl       CacheMpu_02006154        ; 0225C8E8 19a6f6eb
	mov      r6, #0                   ; 0225C8EC 0060a0e3
	mov      r5, #0x400               ; 0225C8F0 015ba0e3
	ldr      r0, [r4]                 ; 0225C8F4 000094e5
	mov      r1, r6                   ; 0225C8F8 0610a0e1
	mov      r2, r5                   ; 0225C8FC 0520a0e1
	bl       Sub_020025B8             ; 0225C900 2c97f6eb
	ldr      r0, [r4]                 ; 0225C904 000094e5
	mov      r1, r6                   ; 0225C908 0610a0e1
	mov      r2, r5                   ; 0225C90C 0520a0e1
	add      r0, r0, #0x400           ; 0225C910 010b80e2
	bl       Sub_0200261C             ; 0225C914 4097f6eb
	pop      {r4, r5, r6, pc}         ; 0225C918 7080bde8
	.word    0x022640A8          ; 0225C91C


DwcSub_0225C920::
; General logic (not yet identified)
; arm at 0x0225C920, 0x2C bytes
; calls: Thunk_0225D178, Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225C920 08402de9
	ldr      r1, [pc, #0x18]          ; 0225C924 18109fe5
	mov      r0, #1                   ; 0225C928 0100a0e3
	ldr      r1, [r1]                 ; 0225C92C 001091e5
	ldr      r1, [r1, #0x808]         ; 0225C930 081891e5
	bl       Thunk_0225D178           ; 0225C934 0f0200eb
	ldr      r0, [pc, #8]             ; 0225C938 08009fe5
	bl       Sub_0225BE6C             ; 0225C93C 4afdffeb
	pop      {r3, pc}                 ; 0225C940 0880bde8
	.word    0x022640A8          ; 0225C944
	.word    0x022640A8          ; 0225C948


Sub_0225C94C::
; Leaf function (calls nothing)
; arm at 0x0225C94C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 0225C94C 10109fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 0225C950 10c09fe5
	ldr      r1, [r1]                 ; 0225C954 001091e5
	add      r0, r1, r0, lsl #2       ; 0225C958 000181e0
	ldr      r0, [r0, #0x800]         ; 0225C95C 000890e5
	bx       ip                       ; 0225C960 1cff2fe1
	.word    0x022640A8          ; 0225C964
	; func pointer -> Sub_0225AEF8
	.word    0x0225AEF8          ; 0225C968


Sub_0225C96C::
; Leaf function (calls nothing)
; arm at 0x0225C96C, 0x4C bytes
; called from 9 known site(s)
	.arm
	mov      r1, r0                   ; 0225C96C 0010a0e1
	ldr      r3, [r1]                 ; 0225C970 003091e5
	ldr      r0, [pc, #0x30]          ; 0225C974 30009fe5
	ldr      r2, [pc, #0x30]          ; 0225C978 30209fe5
	and      r0, r3, r0               ; 0225C97C 000003e0
	orr      r0, r0, #0x200           ; 0225C980 020c80e3
	str      r0, [r1]                 ; 0225C984 000081e5
	ldr      r3, [r2]                 ; 0225C988 003092e5
	mov      r2, #0                   ; 0225C98C 0020a0e3
	add      r0, r3, #0x400           ; 0225C990 010b83e2
	cmp      r1, r0                   ; 0225C994 000051e1
	movhs    r2, #1                   ; 0225C998 0120a023
	add      r0, r3, r2, lsl #2       ; 0225C99C 020183e0
	ldr      r0, [r0, #0x800]         ; 0225C9A0 000890e5
	; func pointer
	ldr      ip, [pc, #8]             ; 0225C9A4 08c09fe5
	bx       ip                       ; 0225C9A8 1cff2fe1
	.word    0xC1FFFCFF          ; 0225C9AC
	.word    0x022640A8          ; 0225C9B0
	; func pointer -> Sub_0225AEA0
	.word    0x0225AEA0          ; 0225C9B4


DwcSub_0225C9B8::
; Leaf function (calls nothing)
; arm at 0x0225C9B8, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 0225C9B8 0c209fe5
	ldr      r2, [r2]                 ; 0225C9BC 002092e5
	add      r0, r2, r0, lsl #10      ; 0225C9C0 000582e0
	add      r0, r0, r1, lsl #3       ; 0225C9C4 810180e0
	bx       lr                       ; 0225C9C8 1eff2fe1
	.word    0x022640A8          ; 0225C9CC


DwcSub_0225C9D0::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225C9D0, 0xC0 bytes
; calls: Sub_0225BE48, Sub_0225AE44, DwcSub_0225C778, DwcSub_0225C838, DwcSub_0225C828
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225C9D0 f84f2de9
	mov      r0, #0x340               ; 0225C9D4 0d0da0e3
	mov      r1, #4                   ; 0225C9D8 0410a0e3
	bl       Sub_0225BE48             ; 0225C9DC 19fdffeb
	ldr      r5, [pc, #0xa4]          ; 0225C9E0 a4509fe5
	mov      sb, #0                   ; 0225C9E4 0090a0e3
	str      r0, [r5]                 ; 0225C9E8 000085e5
	mov      r8, #0x20                ; 0225C9EC 2080a0e3
	mov      fp, #0xc                 ; 0225C9F0 0cb0a0e3
	mov      r7, #0x300               ; 0225C9F4 037ca0e3
	mov      r6, #0x400               ; 0225C9F8 016ba0e3
	mov      r4, #0x1a0               ; 0225C9FC 1a4ea0e3
.loc_0225CA00:
	mul      sl, sb, r4               ; 0225CA00 99040ae0
	ldr      r1, [r5]                 ; 0225CA04 001095e5
	mov      r0, r8                   ; 0225CA08 0800a0e1
	mov      r2, fp                   ; 0225CA0C 0b20a0e1
	add      r1, r1, sl               ; 0225CA10 0a1081e0
	bl       Sub_0225AE44             ; 0225CA14 0af9ffeb
	ldr      r1, [r5]                 ; 0225CA18 001095e5
	add      r1, r1, sl               ; 0225CA1C 0a1081e0
	str      r0, [r1, #0x19c]         ; 0225CA20 9c0181e5
	bl       DwcSub_0225C778          ; 0225CA24 53ffffeb
	ldr      r1, [r5]                 ; 0225CA28 001095e5
	add      r1, r1, sl               ; 0225CA2C 0a1081e0
	str      r0, [r1, #0x198]         ; 0225CA30 980181e5
	ldr      r0, [r5]                 ; 0225CA34 000095e5
	add      r0, r0, sl               ; 0225CA38 0a0080e0
	add      r0, r0, #0x100           ; 0225CA3C 010c80e2
	strh     r7, [r0, #0x88]          ; 0225CA40 b878c0e1
	ldr      r0, [r5]                 ; 0225CA44 000095e5
	add      r0, r0, sl               ; 0225CA48 0a0080e0
	add      r0, r0, #0x100           ; 0225CA4C 010c80e2
	strh     r6, [r0, #0x94]          ; 0225CA50 b469c0e1
	ldr      r0, [r5]                 ; 0225CA54 000095e5
	add      r1, r0, sl               ; 0225CA58 0a1080e0
	ldr      r0, [r1, #0x198]         ; 0225CA5C 980191e5
	add      r1, r1, #0x180           ; 0225CA60 061d81e2
	bl       DwcSub_0225C838          ; 0225CA64 73ffffeb
	ldr      r0, [r5]                 ; 0225CA68 000095e5
	add      r1, r0, sl               ; 0225CA6C 0a1080e0
	ldr      r0, [r1, #0x198]         ; 0225CA70 980191e5
	add      r1, r1, #0x18c           ; 0225CA74 631f81e2
	bl       DwcSub_0225C828          ; 0225CA78 6affffeb
	add      sb, sb, #1               ; 0225CA7C 019089e2
	cmp      sb, #2                   ; 0225CA80 020059e3
	blt      .loc_0225CA00            ; 0225CA84 ddffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225CA88 f88fbde8
	.word    0x022640AC          ; 0225CA8C


Sub_0225CA90::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225CA90, 0x164 bytes
; calls: Sub_0225AEF8, Sub_0225C7F8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225CA90 f84f2de9
	mov      sl, r0                   ; 0225CA94 00a0a0e1
	mov      r0, #0x1a0               ; 0225CA98 1a0ea0e3
	mul      r7, sl, r0               ; 0225CA9C 9a0007e0
	ldr      r4, [pc, #0x148]         ; 0225CAA0 48419fe5
	mov      r5, r1                   ; 0225CAA4 0150a0e1
	ldr      r0, [r4]                 ; 0225CAA8 000094e5
	mov      sb, r2                   ; 0225CAAC 0290a0e1
	add      r0, r0, r7               ; 0225CAB0 070080e0
	ldr      r0, [r0, #0x19c]         ; 0225CAB4 9c0190e5
	mov      r8, r3                   ; 0225CAB8 0380a0e1
	bl       Sub_0225AEF8             ; 0225CABC 0df9ffeb
	add      r1, r5, #3               ; 0225CAC0 031085e2
	bic      r1, r1, #3               ; 0225CAC4 0310c1e3
	mov      r5, r0                   ; 0225CAC8 0050a0e1
	asr      r6, r1, #2               ; 0225CACC 4161a0e1
	mov      r0, #1                   ; 0225CAD0 0100a0e3
	strh     r6, [r5, #0xa]           ; 0225CAD4 ba60c5e1
	bl       Irq_02004AB0             ; 0225CAD8 f49ff6eb
	mov      fp, r0                   ; 0225CADC 00b0a0e1
	ldr      r1, [r4]                 ; 0225CAE0 001094e5
	mov      r0, #0x1a0               ; 0225CAE4 1a0ea0e3
	mla      r0, sl, r0, r1           ; 0225CAE8 9a1020e0
	cmp      sb, #0                   ; 0225CAEC 000059e3
	beq      .loc_0225CB64            ; 0225CAF0 1b00000a
	add      r4, r0, #0x180           ; 0225CAF4 064d80e2
	add      r0, r0, #0x18c           ; 0225CAF8 630f80e2
	cmp      r4, r0                   ; 0225CAFC 000054e1
	beq      .loc_0225CB48            ; 0225CB00 1000000a
	add      r0, r1, r7               ; 0225CB04 070081e0
	add      r1, r0, #0x18c           ; 0225CB08 631f80e2
.loc_0225CB0C:
	ldr      r0, [r4, #4]             ; 0225CB0C 040094e5
	ldrh     sb, [r4, #8]             ; 0225CB10 b890d4e1
	ldrh     r3, [r4, #0xa]           ; 0225CB14 ba30d4e1
	ldrh     r2, [r0, #8]             ; 0225CB18 b820d0e1
	add      sb, sb, r3               ; 0225CB1C 039089e0
	add      r3, sb, r6               ; 0225CB20 063089e0
	cmp      r3, r2                   ; 0225CB24 020053e1
	bgt      .loc_0225CB3C            ; 0225CB28 030000ca
	mov      r1, r5                   ; 0225CB2C 0510a0e1
	strh     sb, [r5, #8]             ; 0225CB30 b890c5e1
	bl       Sub_0225C7F8             ; 0225CB34 2fffffeb
	b        .loc_0225CB48            ; 0225CB38 020000ea
.loc_0225CB3C:
	mov      r4, r0                   ; 0225CB3C 0040a0e1
	cmp      r0, r1                   ; 0225CB40 010050e1
	bne      .loc_0225CB0C            ; 0225CB44 f0ffff1a
.loc_0225CB48:
	ldr      r0, [pc, #0xa0]          ; 0225CB48 a0009fe5
	ldr      r0, [r0]                 ; 0225CB4C 000090e5
	add      r0, r0, r7               ; 0225CB50 070080e0
	add      r0, r0, #0x18c           ; 0225CB54 630f80e2
	cmp      r4, r0                   ; 0225CB58 000054e1
	bne      .loc_0225CBD8            ; 0225CB5C 1d00001a
	b        .loc_0225CBD4            ; 0225CB60 1b0000ea
.loc_0225CB64:
	add      r4, r0, #0x18c           ; 0225CB64 634f80e2
	add      r0, r0, #0x180           ; 0225CB68 060d80e2
	cmp      r4, r0                   ; 0225CB6C 000054e1
	beq      .loc_0225CBBC            ; 0225CB70 1100000a
	add      r0, r1, r7               ; 0225CB74 070081e0
	add      r0, r0, #0x180           ; 0225CB78 060d80e2
.loc_0225CB7C:
	ldr      sb, [r4]                 ; 0225CB7C 009094e5
	ldrh     r3, [r4, #8]             ; 0225CB80 b830d4e1
	ldrh     r2, [sb, #8]             ; 0225CB84 b820d9e1
	ldrh     r1, [sb, #0xa]           ; 0225CB88 ba10d9e1
	sub      r3, r3, r6               ; 0225CB8C 063043e0
	add      r1, r2, r1               ; 0225CB90 011082e0
	cmp      r3, r1                   ; 0225CB94 010053e1
	blt      .loc_0225CBB0            ; 0225CB98 040000ba
	mov      r0, r4                   ; 0225CB9C 0400a0e1
	mov      r1, r5                   ; 0225CBA0 0510a0e1
	strh     r3, [r5, #8]             ; 0225CBA4 b830c5e1
	bl       Sub_0225C7F8             ; 0225CBA8 12ffffeb
	b        .loc_0225CBBC            ; 0225CBAC 020000ea
.loc_0225CBB0:
	mov      r4, sb                   ; 0225CBB0 0940a0e1
	cmp      sb, r0                   ; 0225CBB4 000059e1
	bne      .loc_0225CB7C            ; 0225CBB8 efffff1a
.loc_0225CBBC:
	ldr      r0, [pc, #0x2c]          ; 0225CBBC 2c009fe5
	ldr      r0, [r0]                 ; 0225CBC0 000090e5
	add      r0, r0, r7               ; 0225CBC4 070080e0
	add      r0, r0, #0x180           ; 0225CBC8 060d80e2
	cmp      r4, r0                   ; 0225CBCC 000054e1
	bne      .loc_0225CBD8            ; 0225CBD0 0000001a
.loc_0225CBD4:
	bl       CacheMpu_020076A4        ; 0225CBD4 b2aaf6eb
.loc_0225CBD8:
	ldrh     r1, [r5, #8]             ; 0225CBD8 b810d5e1
	mov      r0, fp                   ; 0225CBDC 0b00a0e1
	str      r1, [r8]                 ; 0225CBE0 001088e5
	bl       Irq_02004A80             ; 0225CBE4 a59ff6eb
	mov      r0, r5                   ; 0225CBE8 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225CBEC f88fbde8
	.word    0x022640AC          ; 0225CBF0


Sub_0225CBF4::
; Uses multiply instructions
; arm at 0x0225CBF4, 0x40 bytes
; calls: Sub_0225C7C0, Sub_0225AEA0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225CBF4 38402de9
	mov      r5, r0                   ; 0225CBF8 0050a0e1
	mov      r4, #0                   ; 0225CBFC 0040a0e3
	bl       Sub_0225C7C0             ; 0225CC00 eefeffeb
	ldr      r0, [pc, #0x24]          ; 0225CC04 24009fe5
	ldr      r1, [r0]                 ; 0225CC08 001090e5
	add      r0, r1, #0x1a0           ; 0225CC0C 1a0e81e2
	cmp      r5, r0                   ; 0225CC10 000055e1
	movhs    r4, #1                   ; 0225CC14 0140a023
	mov      r0, #0x1a0               ; 0225CC18 1a0ea0e3
	mla      r0, r4, r0, r1           ; 0225CC1C 941020e0
	ldr      r0, [r0, #0x19c]         ; 0225CC20 9c0190e5
	mov      r1, r5                   ; 0225CC24 0510a0e1
	bl       Sub_0225AEA0             ; 0225CC28 9cf8ffeb
	pop      {r3, r4, r5, pc}         ; 0225CC2C 3880bde8
	.word    0x022640AC          ; 0225CC30


Strlen_0225CC34::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225CC34, 0x2C bytes, class: strlen
; called from 5 known site(s)
	.arm
	cmp      r1, #0                   ; 0225CC34 000051e3
	mov      r3, #0                   ; 0225CC38 0030a0e3
	ble      .loc_0225CC58            ; 0225CC3C 050000da
.loc_0225CC40:
	ldrb     r2, [r0, r3]             ; 0225CC40 0320d0e7
	cmp      r2, #0                   ; 0225CC44 000052e3
	beq      .loc_0225CC58            ; 0225CC48 0200000a
	add      r3, r3, #1               ; 0225CC4C 013083e2
	cmp      r3, r1                   ; 0225CC50 010053e1
	blt      .loc_0225CC40            ; 0225CC54 f9ffffba
.loc_0225CC58:
	mov      r0, r3                   ; 0225CC58 0300a0e1
	bx       lr                       ; 0225CC5C 1eff2fe1


Memcpy_0225CC60::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0225CC60, 0x48 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0225CC60 08402de9
	sub      ip, r2, #1               ; 0225CC64 01c042e2
	cmp      ip, #0                   ; 0225CC68 00005ce3
	mov      lr, #0                   ; 0225CC6C 00e0a0e3
	ble      .loc_0225CC94            ; 0225CC70 070000da
.loc_0225CC74:
	ldrb     r3, [r1, lr]             ; 0225CC74 0e30d1e7
	cmp      r3, #0                   ; 0225CC78 000053e3
	beq      .loc_0225CC94            ; 0225CC7C 0400000a
	lsl      r2, lr, #1               ; 0225CC80 8e20a0e1
	add      lr, lr, #1               ; 0225CC84 01e08ee2
	strh     r3, [r0, r2]             ; 0225CC88 b23080e1
	cmp      lr, ip                   ; 0225CC8C 0c005ee1
	blt      .loc_0225CC74            ; 0225CC90 f7ffffba
.loc_0225CC94:
	lsl      r1, lr, #1               ; 0225CC94 8e10a0e1
	mov      r2, #0                   ; 0225CC98 0020a0e3
	strh     r2, [r0, r1]             ; 0225CC9C b12080e1
	mov      r0, lr                   ; 0225CCA0 0e00a0e1
	pop      {r3, pc}                 ; 0225CCA4 0880bde8


DwcSub_0225CCA8::
; General logic (not yet identified)
; arm at 0x0225CCA8, 0x84 bytes, class: gfx_mem
; calls: DwcSub_0225CDF0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225CCA8 10402de9
	bl       Thunk_020043FC           ; 0225CCAC d29df6eb
	ldr      r4, [pc, #0x70]          ; 0225CCB0 70409fe5
	str      r0, [r4]                 ; 0225CCB4 000084e5
	bl       Thunk_02004410           ; 0225CCB8 d49df6eb
	str      r0, [r4, #4]             ; 0225CCBC 040084e5
	bl       Display_02004424         ; 0225CCC0 d79df6eb
	str      r0, [r4, #8]             ; 0225CCC4 080084e5
	bl       Display_02004448         ; 0225CCC8 de9df6eb
	str      r0, [r4, #0xc]           ; 0225CCCC 0c0084e5
	bl       Thunk_0200446C           ; 0225CCD0 e59df6eb
	str      r0, [r4, #0x10]          ; 0225CCD4 100084e5
	bl       Thunk_02004480           ; 0225CCD8 e89df6eb
	str      r0, [r4, #0x14]          ; 0225CCDC 140084e5
	bl       Thunk_02004494           ; 0225CCE0 eb9df6eb
	str      r0, [r4, #0x18]          ; 0225CCE4 180084e5
	bl       Thunk_020044D0           ; 0225CCE8 f89df6eb
	str      r0, [r4, #0x1c]          ; 0225CCEC 1c0084e5
	bl       Thunk_020044E4           ; 0225CCF0 fb9df6eb
	str      r0, [r4, #0x20]          ; 0225CCF4 200084e5
	bl       Display_020044F8         ; 0225CCF8 fe9df6eb
	str      r0, [r4, #0x24]          ; 0225CCFC 240084e5
	bl       Display_02004520         ; 0225CD00 069ef6eb
	str      r0, [r4, #0x28]          ; 0225CD04 280084e5
	bl       Thunk_020044A8           ; 0225CD08 e69df6eb
	str      r0, [r4, #0x2c]          ; 0225CD0C 2c0084e5
	bl       Thunk_020044BC           ; 0225CD10 e99df6eb
	str      r0, [r4, #0x30]          ; 0225CD14 300084e5
	ldr      r0, [r4, #0x2c]          ; 0225CD18 2c0094e5
	bl       Vram_02003F0C            ; 0225CD1C 7a9cf6eb
	bl       DwcSub_0225CDF0          ; 0225CD20 320000eb
	pop      {r4, pc}                 ; 0225CD24 1080bde8
	.word    0x022640B0          ; 0225CD28


DwcSub_0225CD2C::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); Engine B display regs
; arm at 0x0225CD2C, 0xC4 bytes, class: display
; calls: DwcSub_0225CDF0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0225CD2C 10402de9
	bl       Thunk_020043FC           ; 0225CD30 b19df6eb
	bl       Thunk_02004410           ; 0225CD34 b59df6eb
	bl       Thunk_020044D0           ; 0225CD38 e49df6eb
	bl       Thunk_020044E4           ; 0225CD3C e89df6eb
	bl       DwcSub_0225CDF0          ; 0225CD40 2a0000eb
	ldr      r4, [pc, #0x98]          ; 0225CD44 98409fe5
	ldr      r0, [r4]                 ; 0225CD48 000094e5
	bl       Vram_020036F0            ; 0225CD4C 679af6eb
	ldr      r0, [r4, #4]             ; 0225CD50 040094e5
	bl       Vram_020038F4            ; 0225CD54 e69af6eb
	ldr      r0, [r4, #8]             ; 0225CD58 080094e5
	bl       Display_02003A24         ; 0225CD5C 309bf6eb
	ldr      r0, [r4, #0xc]           ; 0225CD60 0c0094e5
	bl       Display_02003B1C         ; 0225CD64 6c9bf6eb
	ldr      r0, [r4, #0x10]          ; 0225CD68 100094e5
	bl       Vram_02003BB8            ; 0225CD6C 919bf6eb
	ldr      r0, [r4, #0x14]          ; 0225CD70 140094e5
	bl       Vram_02003D30            ; 0225CD74 ed9bf6eb
	ldr      r0, [r4, #0x18]          ; 0225CD78 180094e5
	bl       Vram_02003E0C            ; 0225CD7C 229cf6eb
	ldr      r0, [r4, #0x1c]          ; 0225CD80 1c0094e5
	bl       Vram_02003FD4            ; 0225CD84 929cf6eb
	ldr      r0, [r4, #0x20]          ; 0225CD88 200094e5
	bl       Vram_02004070            ; 0225CD8C b79cf6eb
	ldr      r0, [r4, #0x24]          ; 0225CD90 240094e5
	bl       Display_020040E0         ; 0225CD94 d19cf6eb
	ldr      r0, [r4, #0x28]          ; 0225CD98 280094e5
	bl       Display_02004160         ; 0225CD9C ef9cf6eb
	ldr      r0, [r4, #0x30]          ; 0225CDA0 300094e5
	bl       Vram_02003FB0            ; 0225CDA4 819cf6eb
	mov      r3, #0                   ; 0225CDA8 0030a0e3
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	ldr      r2, [pc, #0x34]          ; 0225CDAC 34209fe5
	; HW: Engine B display regs
	ldr      r0, [pc, #0x34]          ; 0225CDB0 34009fe5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	strh     r3, [r2]                 ; 0225CDB4 b030c2e1
	; HW: Engine B display regs
	add      r1, r2, #0x1000          ; 0225CDB8 011a82e2
	; HW: Engine B display regs
	strh     r3, [r1]                 ; 0225CDBC b030c1e1
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r3, [r2, #-0x40]         ; 0225CDC0 403002e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r3, [r2, #-0x3c]         ; 0225CDC4 3c3002e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r3, [r2, #-0x38]         ; 0225CDC8 383002e5
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	str      r3, [r2, #-0x34]         ; 0225CDCC 343002e5
	; HW: Engine B display regs
	str      r3, [r2, #0xfc0]         ; 0225CDD0 c03f82e5
	; HW: Engine B display regs
	str      r3, [r0]                 ; 0225CDD4 003080e5
	; HW: Engine B display regs
	str      r3, [r0, #4]             ; 0225CDD8 043080e5
	; HW: Engine B display regs
	str      r3, [r0, #8]             ; 0225CDDC 083080e5
	pop      {r4, pc}                 ; 0225CDE0 1080bde8
	.word    0x022640B0          ; 0225CDE4
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	.word    0x04000050          ; 0225CDE8
	; HW: Engine B display regs
	.word    0x04001014          ; 0225CDEC


DwcSub_0225CDF0::
; Accesses hardware: OAM; Palette RAM; VRAM
; Leaf function (calls nothing)
; arm at 0x0225CDF0, 0x8C bytes, class: gfx_mem
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225CDF0 f8402de9
	ldr      r0, [pc, #0x7c]          ; 0225CDF4 7c009fe5
	bl       Vram_02003FB0            ; 0225CDF8 6c9cf6eb
	mov      r7, #0                   ; 0225CDFC 0070a0e3
	; HW: VRAM
	mov      r4, #0x6800000           ; 0225CE00 1a45a0e3
	mov      r0, r7                   ; 0225CE04 0700a0e1
	; HW: VRAM
	mov      r1, r4                   ; 0225CE08 0410a0e1
	mov      r2, #0x40000             ; 0225CE0C 0127a0e3
	bl       Memcpy_02007EF0          ; 0225CE10 36acf6eb
	mov      r0, r7                   ; 0225CE14 0700a0e1
	; HW: VRAM
	add      r1, r4, #0x80000         ; 0225CE18 021784e2
	mov      r2, #0x24000             ; 0225CE1C 0929a0e3
	bl       Memcpy_02007EF0          ; 0225CE20 32acf6eb
	bl       Thunk_020044BC           ; 0225CE24 a49df6eb
	mov      r6, #0x200               ; 0225CE28 026ca0e3
	mov      r0, r6                   ; 0225CE2C 0600a0e1
	; HW: OAM
	mov      r1, #0x7000000           ; 0225CE30 0714a0e3
	mov      r5, #0x400               ; 0225CE34 015ba0e3
	mov      r2, r5                   ; 0225CE38 0520a0e1
	bl       Memcpy_02007EF0          ; 0225CE3C 2bacf6eb
	mov      r0, r7                   ; 0225CE40 0700a0e1
	; HW: Palette RAM
	mov      r4, #0x5000000           ; 0225CE44 0544a0e3
	; HW: Palette RAM
	mov      r1, r4                   ; 0225CE48 0410a0e1
	mov      r2, r5                   ; 0225CE4C 0520a0e1
	bl       Memcpy_02007EF0          ; 0225CE50 26acf6eb
	mov      r0, r6                   ; 0225CE54 0600a0e1
	sub      r1, r5, #0xf9000000      ; 0225CE58 f91445e2
	mov      r2, r5                   ; 0225CE5C 0520a0e1
	bl       Memcpy_02007EF0          ; 0225CE60 22acf6eb
	mov      r0, r7                   ; 0225CE64 0700a0e1
	; HW: Palette RAM
	add      r1, r4, #0x400           ; 0225CE68 011b84e2
	mov      r2, r5                   ; 0225CE6C 0520a0e1
	bl       Memcpy_02007EF0          ; 0225CE70 1eacf6eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0225CE74 f880bde8
	.word    0x000001F3          ; 0225CE78


DwcSub_0225CE7C::
; Leaf function (calls nothing)
; arm at 0x0225CE7C, 0x2C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0225CE7C 08402de9
	add      r0, sp, #0               ; 0225CE80 00008de2
	bl       Irq_0200EC30             ; 0225CE84 69c7f6eb
	cmp      r0, #0                   ; 0225CE88 000050e3
	popne    {r3, pc}                 ; 0225CE8C 0880bd18
	ldr      r0, [sp]                 ; 0225CE90 00009de5
	cmp      r0, #0xf                 ; 0225CE94 0f0050e3
	popeq    {r3, pc}                 ; 0225CE98 0880bd08
	mov      r0, #0xf                 ; 0225CE9C 0f00a0e3
	bl       Sub_0200EC14             ; 0225CEA0 5bc7f6eb
	pop      {r3, pc}                 ; 0225CEA4 0880bde8


DwcSub_0225CEA8::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225CEA8, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 0225CEA8 04c09fe5
	mov      r0, #1                   ; 0225CEAC 0100a0e3
	bx       ip                       ; 0225CEB0 1cff2fe1
	.word    0x0200EC14          ; 0225CEB4


DwcSub_0225CEB8::
; Uses multiply instructions
; Contains a loop
; arm at 0x0225CEB8, 0x104 bytes
; calls: Sub_0225BE48, Sub_0225AE44, Sub_0225AE10, DwcSub_0225C778, DwcSub_0225C838, DwcSub_0225C828
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0225CEB8 f84f2de9
	mov      r0, #0x80                ; 0225CEBC 8000a0e3
	mov      r1, #4                   ; 0225CEC0 0410a0e3
	bl       Sub_0225BE48             ; 0225CEC4 dffbffeb
	ldr      r4, [pc, #0xe4]          ; 0225CEC8 e4409fe5
	mov      sb, #0                   ; 0225CECC 0090a0e3
	; ptr 0x022604A0
	ldr      r8, [pc, #0xe0]          ; 0225CED0 e0809fe5
	str      r0, [r4]                 ; 0225CED4 000084e5
	mov      r7, sb                   ; 0225CED8 0970a0e1
	mov      r6, #0xff                ; 0225CEDC ff60a0e3
	mov      r5, #1                   ; 0225CEE0 0150a0e3
	mov      fp, #0x14                ; 0225CEE4 14b0a0e3
.loc_0225CEE8:
	ldrb     sl, [r8, sb]             ; 0225CEE8 09a0d8e7
	ldr      r2, [r4]                 ; 0225CEEC 002094e5
	mov      r1, #4                   ; 0225CEF0 0410a0e3
	mul      r0, sl, fp               ; 0225CEF4 9a0b00e0
	add      r2, r2, sb, lsl #6       ; 0225CEF8 092382e0
	str      sl, [r2, #0x34]          ; 0225CEFC 34a082e5
	bl       Sub_0225BE48             ; 0225CF00 d0fbffeb
	ldr      r1, [r4]                 ; 0225CF04 001094e5
	mov      r2, #0x14                ; 0225CF08 1420a0e3
	add      r1, r1, sb, lsl #6       ; 0225CF0C 091381e0
	str      r0, [r1, #0x3c]          ; 0225CF10 3c0081e5
	ldr      r1, [r4]                 ; 0225CF14 001094e5
	mov      r0, sl                   ; 0225CF18 0a00a0e1
	add      r1, r1, sb, lsl #6       ; 0225CF1C 091381e0
	ldr      r1, [r1, #0x3c]          ; 0225CF20 3c1091e5
	bl       Sub_0225AE44             ; 0225CF24 c6f7ffeb
	ldr      r1, [r4]                 ; 0225CF28 001094e5
	str      r0, [r1, sb, lsl #6]     ; 0225CF2C 090381e7
	mov      r0, sl                   ; 0225CF30 0a00a0e1
	bl       Sub_0225AE10             ; 0225CF34 b5f7ffeb
	ldr      r1, [r4]                 ; 0225CF38 001094e5
	add      r1, r1, sb, lsl #6       ; 0225CF3C 091381e0
	str      r0, [r1, #4]             ; 0225CF40 040081e5
	bl       DwcSub_0225C778          ; 0225CF44 0bfeffeb
	ldr      r1, [r4]                 ; 0225CF48 001094e5
	add      r1, r1, sb, lsl #6       ; 0225CF4C 091381e0
	str      r0, [r1, #8]             ; 0225CF50 080081e5
	ldr      r0, [r4]                 ; 0225CF54 000094e5
	add      r0, r0, sb, lsl #6       ; 0225CF58 090380e0
	strb     r7, [r0, #0x1c]          ; 0225CF5C 1c70c0e5
	ldr      r0, [r4]                 ; 0225CF60 000094e5
	add      r0, r0, sb, lsl #6       ; 0225CF64 090380e0
	strb     r6, [r0, #0x30]          ; 0225CF68 3060c0e5
	ldr      r0, [r4]                 ; 0225CF6C 000094e5
	add      r1, r0, sb, lsl #6       ; 0225CF70 091380e0
	ldr      r0, [r1, #8]             ; 0225CF74 080091e5
	add      r1, r1, #0xc             ; 0225CF78 0c1081e2
	bl       DwcSub_0225C838          ; 0225CF7C 2dfeffeb
	ldr      r1, [r4]                 ; 0225CF80 001094e5
	add      r0, r1, sb, lsl #6       ; 0225CF84 090381e0
	add      r1, r1, sb, lsl #6       ; 0225CF88 091381e0
	ldr      r0, [r0, #8]             ; 0225CF8C 080090e5
	add      r1, r1, #0x20            ; 0225CF90 201081e2
	bl       DwcSub_0225C828          ; 0225CF94 23feffeb
	ldr      r0, [r4]                 ; 0225CF98 000094e5
	add      r0, r0, sb, lsl #6       ; 0225CF9C 090380e0
	add      sb, sb, #1               ; 0225CFA0 019089e2
	strb     r5, [r0, #0x38]          ; 0225CFA4 3850c0e5
	cmp      sb, #2                   ; 0225CFA8 020059e3
	blt      .loc_0225CEE8            ; 0225CFAC cdffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0225CFB0 f88fbde8
	.word    0x022640E4          ; 0225CFB4
	.word    0x022604A0          ; 0225CFB8


DwcSub_0225CFBC::
; Contains a loop
; arm at 0x0225CFBC, 0x48 bytes
; calls: DwcSub_0225C7A4, DwcSub_0225AE84, Sub_0225BE6C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225CFBC 38402de9
	ldr      r4, [pc, #0x34]          ; 0225CFC0 34409fe5
	mov      r5, #0                   ; 0225CFC4 0050a0e3
.loc_0225CFC8:
	ldr      r0, [r4]                 ; 0225CFC8 000094e5
	add      r0, r0, r5, lsl #6       ; 0225CFCC 050380e0
	ldr      r0, [r0, #8]             ; 0225CFD0 080090e5
	bl       DwcSub_0225C7A4          ; 0225CFD4 f2fdffeb
	ldr      r0, [r4]                 ; 0225CFD8 000094e5
	ldr      r0, [r0, r5, lsl #6]     ; 0225CFDC 050390e7
	bl       DwcSub_0225AE84          ; 0225CFE0 a7f7ffeb
	add      r5, r5, #1               ; 0225CFE4 015085e2
	cmp      r5, #2                   ; 0225CFE8 020055e3
	blt      .loc_0225CFC8            ; 0225CFEC f5ffffba
	ldr      r0, [pc, #8]             ; 0225CFF0 08009fe5
	bl       Sub_0225BE6C             ; 0225CFF4 9cfbffeb
	pop      {r3, r4, r5, pc}         ; 0225CFF8 3880bde8
	.word    0x022640E4          ; 0225CFFC
	.word    0x022640E4          ; 0225D000


Sub_0225D004::
; Contains a loop
; arm at 0x0225D004, 0xB0 bytes
; calls: Sub_0225AEF8, Sub_0225D184
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0225D004 f8402de9
	ldr      r5, [pc, #0xa0]          ; 0225D008 a0509fe5
	mov      r6, r0                   ; 0225D00C 0060a0e1
	ldr      r0, [r5]                 ; 0225D010 000095e5
	add      r2, r0, r6, lsl #6       ; 0225D014 062380e0
	ldrb     r1, [r2, #0x38]          ; 0225D018 3810d2e5
	cmp      r1, #0                   ; 0225D01C 000051e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0225D020 f880bd08
	ldr      r4, [r2, #0x10]          ; 0225D024 104092e5
	add      r1, r2, #0x20            ; 0225D028 201082e2
	cmp      r4, r1                   ; 0225D02C 010054e1
	beq      .loc_0225D05C            ; 0225D030 0900000a
.loc_0225D034:
	ldr      r1, [r4, #0xc]           ; 0225D034 0c1094e5
	ldr      r2, [r4, #8]             ; 0225D038 082094e5
	mov      r0, r4                   ; 0225D03C 0400a0e1
	blx      r2                       ; 0225D040 32ff2fe1
	ldr      r0, [r5]                 ; 0225D044 000095e5
	ldr      r4, [r4, #4]             ; 0225D048 044094e5
	add      r1, r0, r6, lsl #6       ; 0225D04C 061380e0
	add      r1, r1, #0x20            ; 0225D050 201081e2
	cmp      r4, r1                   ; 0225D054 010054e1
	bne      .loc_0225D034            ; 0225D058 f5ffff1a
.loc_0225D05C:
	add      r1, r0, r6, lsl #6       ; 0225D05C 061380e0
	ldr      r1, [r1, #0x34]          ; 0225D060 341091e5
	lsl      r4, r6, #6               ; 0225D064 0643a0e1
	mov      r5, #0                   ; 0225D068 0050a0e3
	cmp      r1, #0                   ; 0225D06C 000051e3
	pople    {r3, r4, r5, r6, r7, pc} ; 0225D070 f880bdd8
	ldr      r7, [pc, #0x34]          ; 0225D074 34709fe5
.loc_0225D078:
	add      r0, r4, r0               ; 0225D078 000084e0
	ldr      r0, [r0, #4]             ; 0225D07C 040090e5
	bl       Sub_0225AEF8             ; 0225D080 9cf7ffeb
	movs     r1, r0                   ; 0225D084 0010b0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 0225D088 f880bd08
	mov      r0, r6                   ; 0225D08C 0600a0e1
	bl       Sub_0225D184             ; 0225D090 3b0000eb
	ldr      r0, [r7]                 ; 0225D094 000097e5
	add      r5, r5, #1               ; 0225D098 015085e2
	add      r1, r4, r0               ; 0225D09C 001084e0
	ldr      r1, [r1, #0x34]          ; 0225D0A0 341091e5
	cmp      r5, r1                   ; 0225D0A4 010055e1
	blt      .loc_0225D078            ; 0225D0A8 f2ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0225D0AC f880bde8
	.word    0x022640E4          ; 0225D0B0


Sub_0225D0B4::
; General logic (not yet identified)
; arm at 0x0225D0B4, 0x14 bytes
; calls: Sub_0225D0C8
; called from 35 known site(s)
	.arm
	push     {r3, lr}                 ; 0225D0B4 08402de9
	mov      ip, #0                   ; 0225D0B8 00c0a0e3
	str      ip, [sp]                 ; 0225D0BC 00c08de5
	bl       Sub_0225D0C8             ; 0225D0C0 000000eb
	pop      {r3, pc}                 ; 0225D0C4 0880bde8


Sub_0225D0C8::
; Contains a loop
; arm at 0x0225D0C8, 0x88 bytes
; calls: Sub_0225AEF8, Sub_0225C7F8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0225D0C8 f8432de9
	ldr      r7, [pc, #0x78]          ; 0225D0CC 78709fe5
	mov      r6, r0                   ; 0225D0D0 0060a0e1
	ldr      r0, [r7]                 ; 0225D0D4 000097e5
	mov      sb, r1                   ; 0225D0D8 0190a0e1
	ldr      r0, [r0, r6, lsl #6]     ; 0225D0DC 060390e7
	mov      r8, r2                   ; 0225D0E0 0280a0e1
	mov      r5, r3                   ; 0225D0E4 0350a0e1
	bl       Sub_0225AEF8             ; 0225D0E8 82f7ffeb
	mov      r4, r0                   ; 0225D0EC 0040a0e1
	str      sb, [r4, #8]             ; 0225D0F0 089084e5
	str      r8, [r4, #0xc]           ; 0225D0F4 0c8084e5
	ldrb     r1, [sp, #0x20]          ; 0225D0F8 2010dde5
	strb     r5, [r4, #0x10]          ; 0225D0FC 1050c4e5
	mov      r0, #1                   ; 0225D100 0100a0e3
	strb     r1, [r4, #0x11]          ; 0225D104 1110c4e5
	bl       Irq_02004AB0             ; 0225D108 689ef6eb
	ldr      r1, [r7]                 ; 0225D10C 001097e5
	mov      r7, r0                   ; 0225D110 0070a0e1
	add      r0, r1, r6, lsl #6       ; 0225D114 060381e0
	ldr      r0, [r0, #0x10]          ; 0225D118 100090e5
.loc_0225D11C:
	ldrb     r1, [r0, #0x10]          ; 0225D11C 1010d0e5
	cmp      r5, r1                   ; 0225D120 010055e1
	bhs      .loc_0225D134            ; 0225D124 0200002a
	mov      r1, r4                   ; 0225D128 0410a0e1
	bl       Sub_0225C7F8             ; 0225D12C b1fdffeb
	b        .loc_0225D13C            ; 0225D130 010000ea
.loc_0225D134:
	ldr      r0, [r0, #4]             ; 0225D134 040090e5
	b        .loc_0225D11C            ; 0225D138 f7ffffea
.loc_0225D13C:
	mov      r0, r7                   ; 0225D13C 0700a0e1
	bl       Irq_02004A80             ; 0225D140 4e9ef6eb
	mov      r0, r4                   ; 0225D144 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0225D148 f883bde8
	.word    0x022640E4          ; 0225D14C


Thunk_0225D150::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225D150, 0x8 bytes
; called from 38 known site(s)
	.arm
	str      r1, [r0, #8]             ; 0225D150 081080e5
	bx       lr                       ; 0225D154 1eff2fe1


Sub_0225D158::
; Leaf function (calls nothing)
; arm at 0x0225D158, 0x20 bytes
; called from 26 known site(s)
	.arm
	ldr      r2, [pc, #0x10]          ; 0225D158 10209fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 0225D15C 10c09fe5
	ldr      r2, [r2]                 ; 0225D160 002092e5
	add      r0, r2, r0, lsl #6       ; 0225D164 000382e0
	ldr      r0, [r0, #4]             ; 0225D168 040090e5
	bx       ip                       ; 0225D16C 1cff2fe1
	.word    0x022640E4          ; 0225D170
	; func pointer -> Sub_0225AEA0
	.word    0x0225AEA0          ; 0225D174


Thunk_0225D178::
; Thunk/veneer: forwards control to another routine
; arm at 0x0225D178, 0xC bytes
; called from 11 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0225D178 00c09fe5
	bx       ip                       ; 0225D17C 1cff2fe1
	; func pointer -> Sub_0225D184
	.word    0x0225D184          ; 0225D180


Sub_0225D184::
; General logic (not yet identified)
; arm at 0x0225D184, 0x44 bytes
; calls: Sub_0225BE6C, Sub_0225C7C0, Sub_0225AEA0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0225D184 38402de9
	mov      r4, r1                   ; 0225D188 0140a0e1
	ldrb     r1, [r4, #0x11]          ; 0225D18C 1110d4e5
	mov      r5, r0                   ; 0225D190 0050a0e1
	cmp      r1, #0                   ; 0225D194 000051e3
	beq      .loc_0225D1A4            ; 0225D198 0100000a
	add      r0, r4, #0xc             ; 0225D19C 0c0084e2
	bl       Sub_0225BE6C             ; 0225D1A0 31fbffeb
.loc_0225D1A4:
	mov      r0, r4                   ; 0225D1A4 0400a0e1
	bl       Sub_0225C7C0             ; 0225D1A8 84fdffeb
	ldr      r0, [pc, #0x10]          ; 0225D1AC 10009fe5
	mov      r1, r4                   ; 0225D1B0 0410a0e1
	ldr      r0, [r0]                 ; 0225D1B4 000090e5
	ldr      r0, [r0, r5, lsl #6]     ; 0225D1B8 050390e7
	bl       Sub_0225AEA0             ; 0225D1BC 37f7ffeb
	pop      {r3, r4, r5, pc}         ; 0225D1C0 3880bde8
	.word    0x022640E4          ; 0225D1C4


Sub_0225D1C8::
; Leaf function (calls nothing)
; arm at 0x0225D1C8, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 0225D1C8 0c209fe5
	ldr      r2, [r2]                 ; 0225D1CC 002092e5
	add      r0, r2, r0, lsl #6       ; 0225D1D0 000382e0
	strb     r1, [r0, #0x38]          ; 0225D1D4 3810c0e5
	bx       lr                       ; 0225D1D8 1eff2fe1
	.word    0x022640E4          ; 0225D1DC

