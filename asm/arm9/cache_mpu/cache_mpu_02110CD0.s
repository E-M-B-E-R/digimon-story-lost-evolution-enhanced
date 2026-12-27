; cache_mpu/cache_mpu_02110CD0.s  0x02110CD0-0x02114840  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


SaveScreenStart::
; General logic (not yet identified)
; arm at 0x02110CD0, 0xC4 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_0208C690, SoftResetForbid
; called from 8 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02110CD0 70402de9
	mov      r6, r0                   ; 02110CD4 0060a0e1
	mov      r4, r1                   ; 02110CD8 0140a0e1
	mov      r5, r2                   ; 02110CDC 0250a0e1
	; func pointer
	ldr      r0, [pc, #0xa0]          ; 02110CE0 a0009fe5
	; func pointer
	ldr      r1, [pc, #0xa0]          ; 02110CE4 a0109fe5
	mov      r2, #0x200               ; 02110CE8 022ca0e3
	bl       CacheMpu_02079040        ; 02110CEC d3a0fdeb
	mov      r3, r0                   ; 02110CF0 0030a0e1
	str      r5, [r3, #0x1c]          ; 02110CF4 1c5083e5
	str      r6, [r3, #0x20]          ; 02110CF8 206083e5
	add      ip, r3, #0x2c            ; 02110CFC 2cc083e2
	ldm      r4, {r0, r1, r2}         ; 02110D00 070094e8
	stm      ip, {r0, r1, r2}         ; 02110D04 07008ce8
	mov      lr, #0                   ; 02110D08 00e0a0e3
	str      lr, [r3, #0x40]          ; 02110D0C 40e083e5
	ldr      r1, [r3, #0x20]          ; 02110D10 201093e5
	sub      r0, lr, #1               ; 02110D14 01004ee2
	str      lr, [r1]                 ; 02110D18 00e081e5
	str      lr, [r3, #0x24]          ; 02110D1C 24e083e5
	str      r0, [r3, #0x4c]          ; 02110D20 4c0083e5
	ldr      r0, [r3, #0x2c]          ; 02110D24 2c0093e5
	ldrb     r1, [r4, #9]             ; 02110D28 0910d4e5
	cmp      r0, #0                   ; 02110D2C 000050e3
	movne    lr, #1                   ; 02110D30 01e0a013
	ldrb     r0, [r4, #8]             ; 02110D34 0800d4e5
	str      lr, [r3, #0x50]          ; 02110D38 50e083e5
	strb     r0, [r3, #0x38]          ; 02110D3C 3800c3e5
	strb     r1, [r3, #0x39]          ; 02110D40 3910c3e5
	ldrb     r0, [r4, #0xa]           ; 02110D44 0a00d4e5
	ldrb     r1, [r4, #0xb]           ; 02110D48 0b10d4e5
	strb     r0, [r3, #0x3a]          ; 02110D4C 3a00c3e5
	ldr      r0, [pc, #0x38]          ; 02110D50 38009fe5
	strb     r1, [r3, #0x3b]          ; 02110D54 3b10c3e5
	ldr      r1, [r0]                 ; 02110D58 001090e5
	str      r1, [r3, #0x3c]          ; 02110D5C 3c1083e5
	ldr      r0, [r0]                 ; 02110D60 000090e5
	tst      r0, #4                   ; 02110D64 040010e3
	beq      .loc_02110D70            ; 02110D68 0000000a
	bl       Sub_0208C690             ; 02110D6C 47eefdeb
.loc_02110D70:
	ldr      r0, [pc, #0x18]          ; 02110D70 18009fe5
	ldr      r0, [r0]                 ; 02110D74 000090e5
	tst      r0, #2                   ; 02110D78 020010e3
	popeq    {r4, r5, r6, pc}         ; 02110D7C 7080bd08
	bl       SoftResetForbid          ; 02110D80 36eefdeb
	pop      {r4, r5, r6, pc}         ; 02110D84 7080bde8
	; func pointer -> SaveScreenUpdate
	.word    0x02110E78          ; 02110D88
	; func pointer -> Sub_02111058
	.word    0x02111058          ; 02110D8C
	.word    0x02231274          ; 02110D90


SaveSub_02110D94::
; General logic (not yet identified)
; arm at 0x02110D94, 0xD8 bytes
; calls: Sub_02111110, Sub_02111140, MsgGetStringBank7, Sub_021111B0, SaveSub_021111A0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02110D94 38402de9
	mov      r5, r0                   ; 02110D98 0050a0e1
	cmp      r1, #0                   ; 02110D9C 000051e3
	bne      .loc_02110DE0            ; 02110DA0 0e00001a
	ldr      r0, [r5, #0x1c]          ; 02110DA4 1c0095e5
	tst      r0, #1                   ; 02110DA8 010010e3
	popne    {r3, r4, r5, pc}         ; 02110DAC 3880bd18
	bl       Sub_02111110             ; 02110DB0 d60000eb
	add      r0, r5, #0x38            ; 02110DB4 380085e2
	bl       Sub_02111140             ; 02110DB8 e00000eb
	mov      r0, #0x28                ; 02110DBC 2800a0e3
	bl       MsgGetStringBank7        ; 02110DC0 abd5ffeb
	str      r0, [sp]                 ; 02110DC4 00008de5
	ldr      r0, [r5, #0x2c]          ; 02110DC8 2c0095e5
	ldr      r1, [r5, #0x30]          ; 02110DCC 301095e5
	mov      r2, #0                   ; 02110DD0 0020a0e3
	mov      r3, #2                   ; 02110DD4 0230a0e3
	bl       Sub_021111B0             ; 02110DD8 f40000eb
	pop      {r3, r4, r5, pc}         ; 02110DDC 3880bde8
.loc_02110DE0:
	cmp      r1, #1                   ; 02110DE0 010051e3
	bne      .loc_02110E28            ; 02110DE4 0f00001a
	ldr      r0, [r5, #0x1c]          ; 02110DE8 1c0095e5
	tst      r0, #2                   ; 02110DEC 020010e3
	popne    {r3, r4, r5, pc}         ; 02110DF0 3880bd18
	bl       Sub_02111110             ; 02110DF4 c50000eb
	add      r0, r5, #0x38            ; 02110DF8 380085e2
	bl       Sub_02111140             ; 02110DFC cf0000eb
	mov      r4, #0x29                ; 02110E00 2940a0e3
	mov      r0, r4                   ; 02110E04 0400a0e1
	bl       MsgGetStringBank7        ; 02110E08 99d5ffeb
	str      r0, [sp]                 ; 02110E0C 00008de5
	ldr      r0, [r5, #0x2c]          ; 02110E10 2c0095e5
	ldr      r1, [r5, #0x30]          ; 02110E14 301095e5
	add      r3, r4, #0x3d8           ; 02110E18 f63f84e2
	mov      r2, #0                   ; 02110E1C 0020a0e3
	bl       Sub_021111B0             ; 02110E20 e20000eb
	pop      {r3, r4, r5, pc}         ; 02110E24 3880bde8
.loc_02110E28:
	cmp      r1, #2                   ; 02110E28 020051e3
	popne    {r3, r4, r5, pc}         ; 02110E2C 3880bd18
	bl       Sub_02111110             ; 02110E30 b60000eb
	add      r0, r5, #0x38            ; 02110E34 380085e2
	bl       Sub_02111140             ; 02110E38 c00000eb
	mov      r4, #0                   ; 02110E3C 0040a0e3
	mov      r0, r4                   ; 02110E40 0400a0e1
	bl       SaveSub_021111A0         ; 02110E44 d50000eb
	mov      r0, #0x2a                ; 02110E48 2a00a0e3
	bl       MsgGetStringBank7        ; 02110E4C 88d5ffeb
	str      r0, [sp]                 ; 02110E50 00008de5
	ldr      r0, [r5, #0x2c]          ; 02110E54 2c0095e5
	ldr      r1, [r5, #0x30]          ; 02110E58 301095e5
	mov      r2, r4                   ; 02110E5C 0420a0e1
	mov      r3, #0x100               ; 02110E60 013ca0e3
	bl       Sub_021111B0             ; 02110E64 d10000eb
	pop      {r3, r4, r5, pc}         ; 02110E68 3880bde8


SaveSub_02110E6C::
; Thunk/veneer: forwards control to another routine
; arm at 0x02110E6C, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02110E6C 00c09fe5
	bx       ip                       ; 02110E70 1cff2fe1
	; func pointer -> Sub_0211129C
	.word    0x0211129C          ; 02110E74


SaveScreenUpdate::
; General logic (not yet identified)
; arm at 0x02110E78, 0x1E0 bytes
; calls: TaskGetCurrent, SaveSub_02110D94, SaveSub_02111320, Sub_020F93E0, SaveSub_02110E6C, TaskDelete, Sub_0208C678, SoftResetAllow ...
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02110E78 10402de9
	sub      sp, sp, #8               ; 02110E7C 08d04de2
	bl       TaskGetCurrent           ; 02110E80 aea0fdeb
	mov      r4, r0                   ; 02110E84 0040a0e1
	ldr      r1, [r4, #0x40]          ; 02110E88 401094e5
	cmp      r1, #0x3e8               ; 02110E8C fa0f51e3
	bgt      .loc_02110EC4            ; 02110E90 0b0000ca
	bge      .loc_02110FBC            ; 02110E94 480000aa
	cmp      r1, #0x64                ; 02110E98 640051e3
	bgt      .loc_02110EB4            ; 02110E9C 040000ca
	bge      .loc_02110F20            ; 02110EA0 1e0000aa
	cmp      r1, #0                   ; 02110EA4 000051e3
	beq      .loc_02110F08            ; 02110EA8 1600000a
	add      sp, sp, #8               ; 02110EAC 08d08de2
	pop      {r4, pc}                 ; 02110EB0 1080bde8
.loc_02110EB4:
	cmp      r1, #0xc8                ; 02110EB4 c80051e3
	beq      .loc_02110F5C            ; 02110EB8 2700000a
	add      sp, sp, #8               ; 02110EBC 08d08de2
	pop      {r4, pc}                 ; 02110EC0 1080bde8
.loc_02110EC4:
	cmp      r1, #0x7d0               ; 02110EC4 7d0e51e3
	bgt      .loc_02110EE4            ; 02110EC8 050000ca
	bge      .loc_02111034            ; 02110ECC 580000aa
	ldr      r0, [pc, #0x174]         ; 02110ED0 74019fe5
	cmp      r1, r0                   ; 02110ED4 000051e1
	beq      .loc_02110FF8            ; 02110ED8 4600000a
	add      sp, sp, #8               ; 02110EDC 08d08de2
	pop      {r4, pc}                 ; 02110EE0 1080bde8
.loc_02110EE4:
	ldr      r0, [pc, #0x164]         ; 02110EE4 64019fe5
	cmp      r1, r0                   ; 02110EE8 000051e1
	addle    sp, sp, #8               ; 02110EEC 08d08dd2
	pople    {r4, pc}                 ; 02110EF0 1080bdd8
	add      r0, r0, #0x384           ; 02110EF4 e10f80e2
	cmp      r1, r0                   ; 02110EF8 000051e1
	beq      .loc_0211101C            ; 02110EFC 4600000a
	add      sp, sp, #8               ; 02110F00 08d08de2
	pop      {r4, pc}                 ; 02110F04 1080bde8
.loc_02110F08:
	mov      r1, #0                   ; 02110F08 0010a0e3
	bl       SaveSub_02110D94         ; 02110F0C a0ffffeb
	mov      r0, #0x64                ; 02110F10 6400a0e3
	add      sp, sp, #8               ; 02110F14 08d08de2
	str      r0, [r4, #0x40]          ; 02110F18 400084e5
	pop      {r4, pc}                 ; 02110F1C 1080bde8
.loc_02110F20:
	bl       SaveSub_02111320         ; 02110F20 fe0000eb
	cmp      r0, #0                   ; 02110F24 000050e3
	addne    sp, sp, #8               ; 02110F28 08d08d12
	popne    {r4, pc}                 ; 02110F2C 1080bd18
	mov      r2, #0                   ; 02110F30 0020a0e3
	add      r1, r4, #0x48            ; 02110F34 481084e2
	add      r0, sp, #0               ; 02110F38 00008de2
	str      r2, [sp]                 ; 02110F3C 00208de5
	str      r1, [sp, #4]             ; 02110F40 04108de5
	ldm      r0, {r0, r1}             ; 02110F44 030090e8
	bl       Sub_020F93E0             ; 02110F48 24a1ffeb
	mov      r0, #0xc8                ; 02110F4C c800a0e3
	add      sp, sp, #8               ; 02110F50 08d08de2
	str      r0, [r4, #0x40]          ; 02110F54 400084e5
	pop      {r4, pc}                 ; 02110F58 1080bde8
.loc_02110F5C:
	ldr      r0, [r4, #0x48]          ; 02110F5C 480094e5
	cmn      r0, #1                   ; 02110F60 010070e3
	addeq    sp, sp, #8               ; 02110F64 08d08d02
	popeq    {r4, pc}                 ; 02110F68 1080bd08
	bl       SaveSub_02110E6C         ; 02110F6C beffffeb
	ldr      r0, [r4, #0x48]          ; 02110F70 480094e5
	cmp      r0, #1                   ; 02110F74 010050e3
	bne      .loc_02110FAC            ; 02110F78 0b00001a
	ldr      r0, [r4, #0x1c]          ; 02110F7C 1c0094e5
	tst      r0, #4                   ; 02110F80 040010e3
	moveq    r0, #0x7d0               ; 02110F84 7d0ea003
	addeq    sp, sp, #8               ; 02110F88 08d08d02
	streq    r0, [r4, #0x40]          ; 02110F8C 40008405
	popeq    {r4, pc}                 ; 02110F90 1080bd08
	mov      r0, #2                   ; 02110F94 0200a0e3
	str      r0, [r4, #0x24]          ; 02110F98 240084e5
	bl       TaskGetCurrent           ; 02110F9C 67a0fdeb
	bl       TaskDelete               ; 02110FA0 5ca0fdeb
	add      sp, sp, #8               ; 02110FA4 08d08de2
	pop      {r4, pc}                 ; 02110FA8 1080bde8
.loc_02110FAC:
	mov      r0, #0x3e8               ; 02110FAC fa0fa0e3
	add      sp, sp, #8               ; 02110FB0 08d08de2
	str      r0, [r4, #0x40]          ; 02110FB4 400084e5
	pop      {r4, pc}                 ; 02110FB8 1080bde8
.loc_02110FBC:
	ldr      r0, [r4, #0x3c]          ; 02110FBC 3c0094e5
	tst      r0, #4                   ; 02110FC0 040010e3
	beq      .loc_02110FCC            ; 02110FC4 0000000a
	bl       Sub_0208C678             ; 02110FC8 aaedfdeb
.loc_02110FCC:
	ldr      r0, [r4, #0x3c]          ; 02110FCC 3c0094e5
	tst      r0, #2                   ; 02110FD0 020010e3
	beq      .loc_02110FDC            ; 02110FD4 0000000a
	bl       SoftResetAllow           ; 02110FD8 9aedfdeb
.loc_02110FDC:
	mov      r0, r4                   ; 02110FDC 0400a0e1
	mov      r1, #1                   ; 02110FE0 0110a0e3
	bl       SaveSub_02110D94         ; 02110FE4 6affffeb
	ldr      r0, [pc, #0x5c]          ; 02110FE8 5c009fe5
	add      sp, sp, #8               ; 02110FEC 08d08de2
	str      r0, [r4, #0x40]          ; 02110FF0 400084e5
	pop      {r4, pc}                 ; 02110FF4 1080bde8
.loc_02110FF8:
	bl       Sub_02111304             ; 02110FF8 c10000eb
	cmp      r0, #0                   ; 02110FFC 000050e3
	addeq    sp, sp, #8               ; 02111000 08d08d02
	popeq    {r4, pc}                 ; 02111004 1080bd08
	bl       SaveSub_02110E6C         ; 02111008 97ffffeb
	ldr      r0, [pc, #0x40]          ; 0211100C 40009fe5
	add      sp, sp, #8               ; 02111010 08d08de2
	str      r0, [r4, #0x40]          ; 02111014 400084e5
	pop      {r4, pc}                 ; 02111018 1080bde8
.loc_0211101C:
	mov      r0, #1                   ; 0211101C 0100a0e3
	str      r0, [r4, #0x24]          ; 02111020 240084e5
	bl       TaskGetCurrent           ; 02111024 45a0fdeb
	bl       TaskDelete               ; 02111028 3aa0fdeb
	add      sp, sp, #8               ; 0211102C 08d08de2
	pop      {r4, pc}                 ; 02111030 1080bde8
.loc_02111034:
	mov      r1, #2                   ; 02111034 0210a0e3
	bl       SaveSub_02110D94         ; 02111038 55ffffeb
	ldr      r0, [pc, #0xc]           ; 0211103C 0c009fe5
	str      r0, [r4, #0x40]          ; 02111040 400084e5
	add      sp, sp, #8               ; 02111044 08d08de2
	pop      {r4, pc}                 ; 02111048 1080bde8
	.word    0x0000044C          ; 0211104C
	.word    0x00000834          ; 02111050
	.word    0x00000BB8          ; 02111054


Sub_02111058::
; General logic (not yet identified)
; arm at 0x02111058, 0x18 bytes
; calls: TaskGetCurrent
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02111058 08402de9
	bl       TaskGetCurrent           ; 0211105C 37a0fdeb
	ldr      r1, [r0, #0x24]          ; 02111060 241090e5
	ldr      r0, [r0, #0x20]          ; 02111064 200090e5
	str      r1, [r0]                 ; 02111068 001080e5
	pop      {r3, pc}                 ; 0211106C 0880bde8


Sub_02111070::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02111070, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x0214593A
	ldr      r2, [pc, #8]             ; 02111070 08209fe5
	mov      r1, #0xa                 ; 02111074 0a10a0e3
	mla      r0, r1, r0, r2           ; 02111078 912020e0
	bx       lr                       ; 0211107C 1eff2fe1
	.word    0x0214593A          ; 02111080


Thunk_02111084::
; Thunk/veneer: forwards control to another routine
; arm at 0x02111084, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02145964
	ldr      r1, [pc, #4]             ; 02111084 04109fe5
	add      r0, r1, r0, lsl #4       ; 02111088 000281e0
	bx       lr                       ; 0211108C 1eff2fe1
	.word    0x02145964          ; 02111090


Sub_02111094::
; Leaf function (calls nothing)
; arm at 0x02111094, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02145916
	ldr      r1, [pc, #8]             ; 02111094 08109fe5
	lsl      r0, r0, #1               ; 02111098 8000a0e1
	ldrsh    r0, [r1, r0]             ; 0211109C f00091e1
	bx       lr                       ; 021110A0 1eff2fe1
	.word    0x02145916          ; 021110A4


Thunk_021110A8::
; Thunk/veneer: forwards control to another routine
; arm at 0x021110A8, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145906
	ldr      r1, [pc, #4]             ; 021110A8 04109fe5
	add      r0, r1, r0, lsl #4       ; 021110AC 000281e0
	bx       lr                       ; 021110B0 1eff2fe1
	.word    0x02145906          ; 021110B4


Thunk_021110B8::
; Thunk/veneer: forwards control to another routine
; arm at 0x021110B8, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021458E6
	ldr      r1, [pc, #4]             ; 021110B8 04109fe5
	add      r0, r1, r0, lsl #1       ; 021110BC 800081e0
	bx       lr                       ; 021110C0 1eff2fe1
	.word    0x021458E6          ; 021110C4


Sub_021110C8::
; General logic (not yet identified)
; arm at 0x021110C8, 0x2C bytes
; calls: TaskFindById
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 021110C8 08402de9
	ldr      r0, [pc, #0x1c]          ; 021110CC 1c009fe5
	ldr      r0, [r0, #8]             ; 021110D0 080090e5
	cmp      r0, #0                   ; 021110D4 000050e3
	moveq    r0, #0                   ; 021110D8 0000a003
	popeq    {r3, pc}                 ; 021110DC 0880bd08
	bl       TaskFindById             ; 021110E0 1da0fdeb
	cmp      r0, #0                   ; 021110E4 000050e3
	moveq    r0, #0                   ; 021110E8 0000a003
	pop      {r3, pc}                 ; 021110EC 0880bde8
	.word    0x0223BB8C          ; 021110F0


Sub_021110F4::
; Leaf function (calls nothing)
; arm at 0x021110F4, 0x1C bytes
; called from 1 known site(s)
	.arm
	tst      r0, #0x100               ; 021110F4 010c10e3
	movne    r0, #3                   ; 021110F8 0300a013
	bxne     lr                       ; 021110FC 1eff2f11
	tst      r0, #0x200               ; 02111100 020c10e3
	movne    r0, #0x1b                ; 02111104 1b00a013
	moveq    r0, #4                   ; 02111108 0400a003
	bx       lr                       ; 0211110C 1eff2fe1


Sub_02111110::
; General logic (not yet identified)
; arm at 0x02111110, 0x30 bytes
; calls: Sub_02111140
; called from 8 known site(s)
	.arm
	push     {r4, lr}                 ; 02111110 10402de9
	mov      r4, #0                   ; 02111114 0040a0e3
	mov      r0, r4                   ; 02111118 0400a0e1
	bl       Sub_02111140             ; 0211111C 070000eb
	ldr      r1, [pc, #0x10]          ; 02111120 10109fe5
	; ptr 0x0215C0A8
	ldr      r0, [pc, #0x10]          ; 02111124 10009fe5
	sub      r2, r4, #1               ; 02111128 012044e2
	str      r4, [r1, #4]             ; 0211112C 044081e5
	str      r2, [r0]                 ; 02111130 002080e5
	pop      {r4, pc}                 ; 02111134 1080bde8
	.word    0x0223BB8C          ; 02111138
	.word    0x0215C0A8          ; 0211113C


Sub_02111140::
; Leaf function (calls nothing)
; arm at 0x02111140, 0x50 bytes
; called from 9 known site(s)
	.arm
	cmp      r0, #0                   ; 02111140 000050e3
	bne      .loc_02111164            ; 02111144 0600001a
	ldr      r0, [pc, #0x3c]          ; 02111148 3c009fe5
	mov      r1, #0                   ; 0211114C 0010a0e3
	strb     r1, [r0]                 ; 02111150 0010c0e5
	strb     r1, [r0, #1]             ; 02111154 0110c0e5
	strb     r1, [r0, #3]             ; 02111158 0310c0e5
	strb     r1, [r0, #2]             ; 0211115C 0210c0e5
	bx       lr                       ; 02111160 1eff2fe1
.loc_02111164:
	ldrb     r2, [r0]                 ; 02111164 0020d0e5
	ldr      r1, [pc, #0x1c]          ; 02111168 1c109fe5
	ldrb     r3, [r0, #1]             ; 0211116C 0130d0e5
	strb     r2, [r1]                 ; 02111170 0020c1e5
	ldrb     r2, [r0, #2]             ; 02111174 0220d0e5
	strb     r3, [r1, #1]             ; 02111178 0130c1e5
	ldrb     r0, [r0, #3]             ; 0211117C 0300d0e5
	strb     r2, [r1, #2]             ; 02111180 0220c1e5
	strb     r0, [r1, #3]             ; 02111184 0300c1e5
	bx       lr                       ; 02111188 1eff2fe1
	.word    0x0223BB8C          ; 0211118C


Thunk_02111190::
; Thunk/veneer: forwards control to another routine
; arm at 0x02111190, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 02111190 04109fe5
	str      r0, [r1, #4]             ; 02111194 040081e5
	bx       lr                       ; 02111198 1eff2fe1
	.word    0x0223BB8C          ; 0211119C


SaveSub_021111A0::
; Thunk/veneer: forwards control to another routine
; arm at 0x021111A0, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0215C0A8
	ldr      r1, [pc, #4]             ; 021111A0 04109fe5
	str      r0, [r1]                 ; 021111A4 000081e5
	bx       lr                       ; 021111A8 1eff2fe1
	.word    0x0215C0A8          ; 021111AC


Sub_021111B0::
; General logic (not yet identified)
; arm at 0x021111B0, 0xEC bytes
; calls: Sub_0211129C, TaskCreate, Sub_021108E8, Thunk_02110CC8, Sub_02110BBC, BgSetScroll
; called from 8 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 021111B0 f8412de9
	sub      sp, sp, #0xc             ; 021111B4 0cd04de2
	ldr      r4, [pc, #0xd0]          ; 021111B8 d0409fe5
	mov      r8, r0                   ; 021111BC 0080a0e1
	ldr      r0, [r4, #8]             ; 021111C0 080094e5
	mov      r7, r1                   ; 021111C4 0170a0e1
	mov      r6, r2                   ; 021111C8 0260a0e1
	mov      r5, r3                   ; 021111CC 0350a0e1
	cmp      r0, #0                   ; 021111D0 000050e3
	beq      .loc_021111DC            ; 021111D4 0000000a
	bl       Sub_0211129C             ; 021111D8 2f0000eb
.loc_021111DC:
	; func pointer
	ldr      r0, [pc, #0xb0]          ; 021111DC b0009fe5
	mov      r1, #0x200               ; 021111E0 021ca0e3
	bl       TaskCreate               ; 021111E4 909ffdeb
	mov      r4, r0                   ; 021111E8 0040a0e1
	str      r8, [r4, #0x1c]          ; 021111EC 1c8084e5
	str      r7, [r4, #0x20]          ; 021111F0 207084e5
	; ptr 0x021459C4
	ldr      r0, [pc, #0x9c]          ; 021111F4 9c009fe5
	str      r6, [r4, #0x24]          ; 021111F8 246084e5
	str      r5, [r4, #0x28]          ; 021111FC 285084e5
	add      r0, r0, r6, lsl #5       ; 02111200 860280e0
	str      r0, [r4, #0x2c]          ; 02111204 2c0084e5
	mov      r3, #0                   ; 02111208 0030a0e3
	str      r3, [r4, #0x30]          ; 0211120C 303084e5
	ldr      r0, [pc, #0x78]          ; 02111210 78009fe5
	str      r3, [sp]                 ; 02111214 00308de5
	ldrb     r0, [r0]                 ; 02111218 0000d0e5
	mov      r2, #1                   ; 0211121C 0120a0e3
	str      r0, [sp, #4]             ; 02111220 04008de5
	ldr      r0, [r4, #0x2c]          ; 02111224 2c0094e5
	ldrsh    r0, [r0]                 ; 02111228 f000d0e1
	str      r0, [sp, #8]             ; 0211122C 08008de5
	ldr      r0, [r4, #0x1c]          ; 02111230 1c0094e5
	ldr      r1, [r4, #0x20]          ; 02111234 201094e5
	bl       Sub_021108E8             ; 02111238 aafdffeb
	mov      r1, #3                   ; 0211123C 0310a0e3
	str      r0, [r4, #0x34]          ; 02111240 340084e5
	bl       Thunk_02110CC8           ; 02111244 9ffeffeb
	ldr      r1, [sp, #0x28]          ; 02111248 28109de5
	cmp      r1, #0                   ; 0211124C 000051e3
	beq      .loc_0211125C            ; 02111250 0100000a
	ldr      r0, [r4, #0x34]          ; 02111254 340094e5
	bl       Sub_02110BBC             ; 02111258 57feffeb
.loc_0211125C:
	ldr      r3, [r4, #0x2c]          ; 0211125C 2c3094e5
	ldr      r0, [r4, #0x1c]          ; 02111260 1c0094e5
	ldr      r1, [r4, #0x20]          ; 02111264 201094e5
	ldmib    r3, {r2, r3}             ; 02111268 0c0093e9
	bl       BgSetScroll              ; 0211126C 37bafdeb
	mvn      r0, #0                   ; 02111270 0000e0e3
	str      r0, [r4, #0x74]          ; 02111274 740084e5
	ldr      r2, [r4, #0x14]          ; 02111278 142094e5
	ldr      r1, [pc, #0xc]           ; 0211127C 0c109fe5
	mov      r0, #1                   ; 02111280 0100a0e3
	str      r2, [r1, #8]             ; 02111284 082081e5
	add      sp, sp, #0xc             ; 02111288 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0211128C f881bde8
	.word    0x0223BB8C          ; 02111290
	; func pointer -> Sub_021113E4
	.word    0x021113E4          ; 02111294
	.word    0x021459C4          ; 02111298


Sub_0211129C::
; General logic (not yet identified)
; arm at 0x0211129C, 0x68 bytes
; calls: Sub_021110C8, ObjDestroy, Sub_02110AF4, BgSetScroll, TaskDelete
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0211129C 38402de9
	bl       Sub_021110C8             ; 021112A0 88ffffeb
	movs     r5, r0                   ; 021112A4 0050b0e1
	moveq    r0, #0                   ; 021112A8 0000a003
	popeq    {r3, r4, r5, pc}         ; 021112AC 3880bd08
	ldr      r0, [r5, #0x74]          ; 021112B0 740095e5
	mvn      r4, #0                   ; 021112B4 0040e0e3
	cmp      r0, r4                   ; 021112B8 040050e1
	beq      .loc_021112C8            ; 021112BC 0100000a
	bl       ObjDestroy               ; 021112C0 b7cefdeb
	str      r4, [r5, #0x74]          ; 021112C4 744085e5
.loc_021112C8:
	ldr      r0, [r5, #0x34]          ; 021112C8 340095e5
	bl       Sub_02110AF4             ; 021112CC 08feffeb
	mov      r4, #0                   ; 021112D0 0040a0e3
	ldr      r0, [r5, #0x1c]          ; 021112D4 1c0095e5
	ldr      r1, [r5, #0x20]          ; 021112D8 201095e5
	mov      r2, r4                   ; 021112DC 0420a0e1
	mov      r3, r4                   ; 021112E0 0430a0e1
	bl       BgSetScroll              ; 021112E4 19bafdeb
	ldr      r1, [pc, #0x10]          ; 021112E8 10109fe5
	mov      r0, r5                   ; 021112EC 0500a0e1
	str      r4, [r1, #8]             ; 021112F0 084081e5
	bl       TaskDelete               ; 021112F4 879ffdeb
	mov      r0, #1                   ; 021112F8 0100a0e3
	pop      {r3, r4, r5, pc}         ; 021112FC 3880bde8
	.word    0x0223BB8C          ; 02111300


Sub_02111304::
; Leaf function (calls nothing)
; arm at 0x02111304, 0x1C bytes
; called from 7 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02111304 10009fe5
	ldr      r0, [r0, #8]             ; 02111308 080090e5
	cmp      r0, #0                   ; 0211130C 000050e3
	moveq    r0, #1                   ; 02111310 0100a003
	movne    r0, #0                   ; 02111314 0000a013
	bx       lr                       ; 02111318 1eff2fe1
	.word    0x0223BB8C          ; 0211131C


SaveSub_02111320::
; General logic (not yet identified)
; arm at 0x02111320, 0x28 bytes
; calls: Sub_021110C8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02111320 08402de9
	bl       Sub_021110C8             ; 02111324 67ffffeb
	cmp      r0, #0                   ; 02111328 000050e3
	moveq    r0, #0                   ; 0211132C 0000a003
	popeq    {r3, pc}                 ; 02111330 0880bd08
	ldr      r0, [r0, #0x30]          ; 02111334 300090e5
	cmp      r0, #3                   ; 02111338 030050e3
	movlt    r0, #1                   ; 0211133C 0100a0b3
	movge    r0, #0                   ; 02111340 0000a0a3
	pop      {r3, pc}                 ; 02111344 0880bde8


Sub_02111348::
; General logic (not yet identified)
; arm at 0x02111348, 0x28 bytes
; calls: Sub_021110C8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02111348 08402de9
	bl       Sub_021110C8             ; 0211134C 5dffffeb
	cmp      r0, #0                   ; 02111350 000050e3
	moveq    r0, #0                   ; 02111354 0000a003
	popeq    {r3, pc}                 ; 02111358 0880bd08
	ldr      r0, [r0, #0x30]          ; 0211135C 300090e5
	cmp      r0, #5                   ; 02111360 050050e3
	movge    r0, #1                   ; 02111364 0100a0a3
	movlt    r0, #0                   ; 02111368 0000a0b3
	pop      {r3, pc}                 ; 0211136C 0880bde8


Sub_02111370::
; General logic (not yet identified)
; arm at 0x02111370, 0x4 bytes
; called from 0 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02111370 0f002de9


Sub_02111374::
; General logic (not yet identified)
; arm at 0x02111374, 0x3C bytes
; calls: Sub_021110C8, Sub_02110BE4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02111374 08402de9
	bl       Sub_021110C8             ; 02111378 52ffffeb
	cmp      r0, #0                   ; 0211137C 000050e3
	popeq    {r3, lr}                 ; 02111380 0840bd08
	addeq    sp, sp, #0x10            ; 02111384 10d08d02
	bxeq     lr                       ; 02111388 1eff2f01
	add      r1, sp, #8               ; 0211138C 08108de2
	bic      r2, r1, #3               ; 02111390 0320c1e3
	ldr      r0, [r0, #0x34]          ; 02111394 340090e5
	ldr      r1, [sp, #8]             ; 02111398 08109de5
	add      r2, r2, #4               ; 0211139C 042082e2
	bl       Sub_02110BE4             ; 021113A0 0ffeffeb
	pop      {r3, lr}                 ; 021113A4 0840bde8
	add      sp, sp, #0x10            ; 021113A8 10d08de2
	bx       lr                       ; 021113AC 1eff2fe1


Sub_021113B0::
; General logic (not yet identified)
; arm at 0x021113B0, 0x34 bytes
; calls: Sub_021110C8, ObjDestroy
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021113B0 38402de9
	bl       Sub_021110C8             ; 021113B4 43ffffeb
	movs     r5, r0                   ; 021113B8 0050b0e1
	popeq    {r3, r4, r5, pc}         ; 021113BC 3880bd08
	ldr      r0, [r5, #0x74]          ; 021113C0 740095e5
	mvn      r4, #0                   ; 021113C4 0040e0e3
	cmp      r0, r4                   ; 021113C8 040050e1
	beq      .loc_021113D8            ; 021113CC 0100000a
	bl       ObjDestroy               ; 021113D0 73cefdeb
	str      r4, [r5, #0x74]          ; 021113D4 744085e5
.loc_021113D8:
	mov      r0, #0                   ; 021113D8 0000a0e3
	str      r0, [r5, #0x30]          ; 021113DC 300085e5
	pop      {r3, r4, r5, pc}         ; 021113E0 3880bde8


Sub_021113E4::
; General logic (not yet identified)
; arm at 0x021113E4, 0x258 bytes
; calls: TaskGetCurrent, Sub_021110F4, SoundEffectPlay, BgSetScroll, CurveInit, CurveStep, ObjCreate, PadGetPressed ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 021113E4 f0402de9
	sub      sp, sp, #0x34            ; 021113E8 34d04de2
	mov      r5, #1                   ; 021113EC 0150a0e3
	mov      r4, #0                   ; 021113F0 0040a0e3
	bl       TaskGetCurrent           ; 021113F4 519ffdeb
	mov      r6, r0                   ; 021113F8 0060a0e1
	ldr      r0, [r6, #0x30]          ; 021113FC 300096e5
	cmp      r0, #5                   ; 02111400 050050e3
	addls    pc, pc, r0, lsl #2       ; 02111404 00f18f90
	b        .loc_02111628            ; 02111408 860000ea
.loc_0211140C:
	b        .loc_02111424            ; 0211140C 040000ea
.loc_02111410:
	b        .loc_021114E8            ; 02111410 340000ea
.loc_02111414:
	b        .loc_02111628            ; 02111414 830000ea
.loc_02111418:
	b        .loc_02111528            ; 02111418 420000ea
.loc_0211141C:
	b        .loc_02111558            ; 0211141C 4d0000ea
.loc_02111420:
	b        .loc_021115E4            ; 02111420 6f0000ea
.loc_02111424:
	ldr      r0, [pc, #0x204]         ; 02111424 04029fe5
	ldr      r1, [r0, #4]             ; 02111428 041090e5
	cmp      r1, #0                   ; 0211142C 000051e3
	strlt    r5, [r6, #0x40]          ; 02111430 405086b5
	strlt    r4, [r6, #0x3c]          ; 02111434 3c4086b5
	blt      .loc_02111450            ; 02111438 040000ba
	str      r4, [r6, #0x40]          ; 0211143C 404086e5
	ldr      r0, [r0, #4]             ; 02111440 040090e5
	str      r0, [r6, #0x3c]          ; 02111444 3c0086e5
	cmp      r0, #0                   ; 02111448 000050e3
	strlt    r4, [r6, #0x3c]          ; 0211144C 3c4086b5
.loc_02111450:
	; ptr 0x0215C0A8
	ldr      r0, [pc, #0x1dc]         ; 02111450 dc019fe5
	ldr      r0, [r0]                 ; 02111454 000090e5
	str      r0, [r6, #0x38]          ; 02111458 380086e5
	cmp      r0, #0                   ; 0211145C 000050e3
	movlt    r0, #0x14                ; 02111460 1400a0b3
	strlt    r0, [r6, #0x38]          ; 02111464 380086b5
	ldr      r7, [r6, #0x38]          ; 02111468 387096e5
	cmp      r7, #0                   ; 0211146C 000057e3
	bne      .loc_021114A8            ; 02111470 0c00001a
	ldr      r0, [r6, #0x28]          ; 02111474 280096e5
	bl       Sub_021110F4             ; 02111478 1dffffeb
	bl       SoundEffectPlay          ; 0211147C 54ebfdeb
	ldr      r3, [r6, #0x2c]          ; 02111480 2c3096e5
	ldr      r0, [r6, #0x1c]          ; 02111484 1c0096e5
	ldr      r2, [r3, #0x14]          ; 02111488 142093e5
	ldr      r1, [r6, #0x20]          ; 0211148C 201096e5
	ldr      r3, [r3, #0x18]          ; 02111490 183093e5
	bl       BgSetScroll              ; 02111494 adb9fdeb
	mov      r0, #3                   ; 02111498 0300a0e3
	add      sp, sp, #0x34            ; 0211149C 34d08de2
	str      r0, [r6, #0x30]          ; 021114A0 300086e5
	pop      {r4, r5, r6, r7, pc}     ; 021114A4 f080bde8
.loc_021114A8:
	add      r0, r6, #0x44            ; 021114A8 440086e2
	str      r0, [sp, #0xc]           ; 021114AC 0c008de5
	ldr      r0, [r6, #0x2c]          ; 021114B0 2c0096e5
	sub      lr, sp, #0xc             ; 021114B4 0ce04de2
	add      ip, r0, #4               ; 021114B8 04c080e2
	mov      r4, lr                   ; 021114BC 0e40a0e1
	ldm      ip!, {r0, r1, r2, r3}    ; 021114C0 0f00bce8
	stm      r4!, {r0, r1, r2, r3}    ; 021114C4 0f00a4e8
	ldm      ip, {r0, r1}             ; 021114C8 03009ce8
	stm      r4, {r0, r1}             ; 021114CC 030084e8
	ldm      lr, {r1, r2, r3}         ; 021114D0 0e009ee8
	mov      r0, r7                   ; 021114D4 0700a0e1
	bl       CurveInit                ; 021114D8 1419feeb
	add      sp, sp, #0x34            ; 021114DC 34d08de2
	str      r5, [r6, #0x30]          ; 021114E0 305086e5
	pop      {r4, r5, r6, r7, pc}     ; 021114E4 f080bde8
.loc_021114E8:
	add      r0, r6, #0x44            ; 021114E8 440086e2
	bl       CurveStep                ; 021114EC 4c19feeb
	cmp      r0, #0                   ; 021114F0 000050e3
	beq      .loc_02111514            ; 021114F4 0600000a
	ldr      r0, [r6, #0x1c]          ; 021114F8 1c0096e5
	ldr      r1, [r6, #0x20]          ; 021114FC 201096e5
	ldr      r2, [r6, #0x64]          ; 02111500 642096e5
	ldr      r3, [r6, #0x68]          ; 02111504 683096e5
	bl       BgSetScroll              ; 02111508 90b9fdeb
	add      sp, sp, #0x34            ; 0211150C 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 02111510 f080bde8
.loc_02111514:
	ldr      r0, [r6, #0x28]          ; 02111514 280096e5
	bl       Sub_021110F4             ; 02111518 f5feffeb
	bl       SoundEffectPlay          ; 0211151C 2cebfdeb
	mov      r0, #3                   ; 02111520 0300a0e3
	str      r0, [r6, #0x30]          ; 02111524 300086e5
.loc_02111528:
	ldr      r0, [r6, #0x40]          ; 02111528 400096e5
	cmp      r0, #0                   ; 0211152C 000050e3
	addne    sp, sp, #0x34            ; 02111530 34d08d12
	popne    {r4, r5, r6, r7, pc}     ; 02111534 f080bd18
	ldr      r0, [r6, #0x3c]          ; 02111538 3c0096e5
	sub      r0, r0, #1               ; 0211153C 010040e2
	cmp      r0, #0                   ; 02111540 000050e3
	addgt    sp, sp, #0x34            ; 02111544 34d08dc2
	str      r0, [r6, #0x3c]          ; 02111548 3c0086e5
	popgt    {r4, r5, r6, r7, pc}     ; 0211154C f080bdc8
	mov      r0, #4                   ; 02111550 0400a0e3
	str      r0, [r6, #0x30]          ; 02111554 300086e5
.loc_02111558:
	ldr      r0, [r6, #0x28]          ; 02111558 280096e5
	tst      r0, #3                   ; 0211155C 030010e3
	beq      .loc_021115DC            ; 02111560 1d00000a
	ldr      r0, [r6, #0x1c]          ; 02111564 1c0096e5
	ldr      r2, [pc, #0xc0]          ; 02111568 c0209fe5
	cmp      r0, #0                   ; 0211156C 000050e3
	ldr      r0, [pc, #0xc0]          ; 02111570 c0009fe5
	mov      r1, #0                   ; 02111574 0010a0e3
	str      r0, [sp, #0x10]          ; 02111578 10008de5
	ldr      r0, [r6, #0x2c]          ; 0211157C 2c0096e5
	movne    r1, #1                   ; 02111580 0110a013
	ldrsh    r3, [r0, #0x1c]          ; 02111584 fc31d0e1
	mov      r0, #0x10                ; 02111588 1000a0e3
	str      r3, [sp, #0x14]          ; 0211158C 14308de5
	ldr      r3, [r6, #0x2c]          ; 02111590 2c3096e5
	ldrsh    r3, [r3, #0x1e]          ; 02111594 fe31d3e1
	str      r3, [sp, #0x18]          ; 02111598 18308de5
	ldrb     r3, [r2, #2]             ; 0211159C 0230d2e5
	strb     r3, [sp, #0x29]          ; 021115A0 2930cde5
	ldrb     r2, [r2, #3]             ; 021115A4 0320d2e5
	add      r3, sp, #0x10            ; 021115A8 10308de2
	str      r4, [sp, #0x20]          ; 021115AC 20408de5
	strb     r2, [sp, #0x28]          ; 021115B0 2820cde5
	ldr      r2, [r6, #0x28]          ; 021115B4 282096e5
	tst      r2, #2                   ; 021115B8 020012e3
	strne    r5, [sp, #0x20]          ; 021115BC 20508d15
	str      r3, [sp]                 ; 021115C0 00308de5
	ldr      r2, [pc, #0x64]          ; 021115C4 64209fe5
	movne    r0, #0xbd                ; 021115C8 bd00a013
	ldrb     r2, [r2, #1]             ; 021115CC 0120d2e5
	mov      r3, #0                   ; 021115D0 0030a0e3
	bl       ObjCreate                ; 021115D4 f4ccfdeb
	str      r0, [r6, #0x74]          ; 021115D8 740086e5
.loc_021115DC:
	mov      r0, #5                   ; 021115DC 0500a0e3
	str      r0, [r6, #0x30]          ; 021115E0 300086e5
.loc_021115E4:
	ldr      r0, [r6, #0x28]          ; 021115E4 280096e5
	tst      r0, #0x400               ; 021115E8 010b10e3
	addeq    sp, sp, #0x34            ; 021115EC 34d08d02
	popeq    {r4, r5, r6, r7, pc}     ; 021115F0 f080bd08
	bl       PadGetPressed            ; 021115F4 71a3fdeb
	tst      r0, #1                   ; 021115F8 010010e3
	bne      .loc_0211161C            ; 021115FC 0600001a
	bl       Thunk_0207B370           ; 02111600 5aa7fdeb
	cmp      r0, #0                   ; 02111604 000050e3
	bne      .loc_0211161C            ; 02111608 0300001a
	bl       PadGetPressed            ; 0211160C 6ba3fdeb
	tst      r0, #2                   ; 02111610 020010e3
	addeq    sp, sp, #0x34            ; 02111614 34d08d02
	popeq    {r4, r5, r6, r7, pc}     ; 02111618 f080bd08
.loc_0211161C:
	mov      r0, #1                   ; 0211161C 0100a0e3
	bl       SoundEffectPlay          ; 02111620 ebeafdeb
	bl       Sub_0211129C             ; 02111624 1cffffeb
.loc_02111628:
	add      sp, sp, #0x34            ; 02111628 34d08de2
	pop      {r4, r5, r6, r7, pc}     ; 0211162C f080bde8
	.word    0x0223BB8C          ; 02111630
	.word    0x0215C0A8          ; 02111634
	.word    0x00020065          ; 02111638


MenuSub_0211163C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0211163C, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02145A12
	ldr      r2, [pc, #8]             ; 0211163C 08209fe5
	mov      r1, #0xa                 ; 02111640 0a10a0e3
	mla      r0, r1, r0, r2           ; 02111644 912020e0
	bx       lr                       ; 02111648 1eff2fe1
	.word    0x02145A12          ; 0211164C


MenuSub_02111650::
; Thunk/veneer: forwards control to another routine
; arm at 0x02111650, 0x10 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02145A88
	ldr      r1, [pc, #4]             ; 02111650 04109fe5
	add      r0, r1, r0, lsl #4       ; 02111654 000281e0
	bx       lr                       ; 02111658 1eff2fe1
	.word    0x02145A88          ; 0211165C


MenuSub_02111660::
; Leaf function (calls nothing)
; arm at 0x02111660, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145A2A
	ldr      r1, [pc, #8]             ; 02111660 08109fe5
	lsl      r0, r0, #1               ; 02111664 8000a0e1
	ldrsh    r0, [r1, r0]             ; 02111668 f00091e1
	bx       lr                       ; 0211166C 1eff2fe1
	.word    0x02145A2A          ; 02111670


MenuSub_02111674::
; Thunk/veneer: forwards control to another routine
; arm at 0x02111674, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145A48
	ldr      r1, [pc, #4]             ; 02111674 04109fe5
	add      r0, r1, r0, lsl #4       ; 02111678 000281e0
	bx       lr                       ; 0211167C 1eff2fe1
	.word    0x02145A48          ; 02111680


MenuSub_02111684::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02111684, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145A1C
	ldr      r2, [pc, #8]             ; 02111684 08209fe5
	mov      r1, #0xe                 ; 02111688 0e10a0e3
	mla      r0, r1, r0, r2           ; 0211168C 912020e0
	bx       lr                       ; 02111690 1eff2fe1
	.word    0x02145A1C          ; 02111694


MenuSub_02111698::
; Thunk/veneer: forwards control to another routine
; arm at 0x02111698, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145A0A
	ldr      r1, [pc, #4]             ; 02111698 04109fe5
	add      r0, r1, r0, lsl #1       ; 0211169C 800081e0
	bx       lr                       ; 021116A0 1eff2fe1
	.word    0x02145A0A          ; 021116A4


MenuSub_021116A8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x021116A8, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145A04
	ldr      r2, [pc, #8]             ; 021116A8 08209fe5
	mov      r1, #6                   ; 021116AC 0610a0e3
	mla      r0, r1, r0, r2           ; 021116B0 912020e0
	bx       lr                       ; 021116B4 1eff2fe1
	.word    0x02145A04          ; 021116B8


MenuSub_021116BC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x021116BC, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145BD8
	ldr      r2, [pc, #8]             ; 021116BC 08209fe5
	mov      r1, #0xa                 ; 021116C0 0a10a0e3
	mla      r0, r1, r0, r2           ; 021116C4 912020e0
	bx       lr                       ; 021116C8 1eff2fe1
	.word    0x02145BD8          ; 021116CC


MenuSub_021116D0::
; Thunk/veneer: forwards control to another routine
; arm at 0x021116D0, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145BF0
	ldr      r1, [pc, #4]             ; 021116D0 04109fe5
	add      r0, r1, r0, lsl #4       ; 021116D4 000281e0
	bx       lr                       ; 021116D8 1eff2fe1
	.word    0x02145BF0          ; 021116DC


MenuSub_021116E0::
; Leaf function (calls nothing)
; arm at 0x021116E0, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02145C38
	ldr      r1, [pc, #8]             ; 021116E0 08109fe5
	lsl      r0, r0, #1               ; 021116E4 8000a0e1
	ldrsh    r0, [r1, r0]             ; 021116E8 f00091e1
	bx       lr                       ; 021116EC 1eff2fe1
	.word    0x02145C38          ; 021116F0


MenuSub_021116F4::
; Thunk/veneer: forwards control to another routine
; arm at 0x021116F4, 0x10 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02145C00
	ldr      r1, [pc, #4]             ; 021116F4 04109fe5
	add      r0, r1, r0, lsl #1       ; 021116F8 800081e0
	bx       lr                       ; 021116FC 1eff2fe1
	.word    0x02145C00          ; 02111700


MenuSub_02111704::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02111704, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145C84
	ldr      r2, [pc, #8]             ; 02111704 08209fe5
	mov      r1, #0xa                 ; 02111708 0a10a0e3
	mla      r0, r1, r0, r2           ; 0211170C 912020e0
	bx       lr                       ; 02111710 1eff2fe1
	.word    0x02145C84          ; 02111714


MenuSub_02111718::
; Thunk/veneer: forwards control to another routine
; arm at 0x02111718, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02145D5C
	ldr      r1, [pc, #4]             ; 02111718 04109fe5
	add      r0, r1, r0, lsl #4       ; 0211171C 000281e0
	bx       lr                       ; 02111720 1eff2fe1
	.word    0x02145D5C          ; 02111724


MenuSub_02111728::
; Leaf function (calls nothing)
; arm at 0x02111728, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02145C9A
	ldr      r1, [pc, #8]             ; 02111728 08109fe5
	lsl      r0, r0, #1               ; 0211172C 8000a0e1
	ldrsh    r0, [r1, r0]             ; 02111730 f00091e1
	bx       lr                       ; 02111734 1eff2fe1
	.word    0x02145C9A          ; 02111738


MenuSub_0211173C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0211173C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145D0C
	ldr      r1, [pc, #4]             ; 0211173C 04109fe5
	add      r0, r1, r0, lsl #4       ; 02111740 000281e0
	bx       lr                       ; 02111744 1eff2fe1
	.word    0x02145D0C          ; 02111748


MenuSub_0211174C::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0211174C, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02145CD2
	ldr      r2, [pc, #8]             ; 0211174C 08209fe5
	mov      r1, #0xe                 ; 02111750 0e10a0e3
	mla      r0, r1, r0, r2           ; 02111754 912020e0
	bx       lr                       ; 02111758 1eff2fe1
	.word    0x02145CD2          ; 0211175C


MenuSub_02111760::
; Thunk/veneer: forwards control to another routine
; arm at 0x02111760, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145CB2
	ldr      r1, [pc, #4]             ; 02111760 04109fe5
	add      r0, r1, r0, lsl #1       ; 02111764 800081e0
	bx       lr                       ; 02111768 1eff2fe1
	.word    0x02145CB2          ; 0211176C


MenuSub_02111770::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02111770, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145C8E
	ldr      r2, [pc, #8]             ; 02111770 08209fe5
	mov      r1, #6                   ; 02111774 0610a0e3
	mla      r0, r1, r0, r2           ; 02111778 912020e0
	bx       lr                       ; 0211177C 1eff2fe1
	.word    0x02145C8E          ; 02111780


MenuSub_02111784::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02111784, 0x14 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02145DFA
	ldr      r2, [pc, #8]             ; 02111784 08209fe5
	mov      r1, #0xa                 ; 02111788 0a10a0e3
	mla      r0, r1, r0, r2           ; 0211178C 912020e0
	bx       lr                       ; 02111790 1eff2fe1
	.word    0x02145DFA          ; 02111794


MenuSub_02111798::
; Thunk/veneer: forwards control to another routine
; arm at 0x02111798, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02145E22
	ldr      r1, [pc, #4]             ; 02111798 04109fe5
	add      r0, r1, r0, lsl #4       ; 0211179C 000281e0
	bx       lr                       ; 021117A0 1eff2fe1
	.word    0x02145E22          ; 021117A4


MenuSub_021117A8::
; Leaf function (calls nothing)
; arm at 0x021117A8, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02145E42
	ldr      r1, [pc, #8]             ; 021117A8 08109fe5
	lsl      r0, r0, #1               ; 021117AC 8000a0e1
	ldrsh    r0, [r1, r0]             ; 021117B0 f00091e1
	bx       lr                       ; 021117B4 1eff2fe1
	.word    0x02145E42          ; 021117B8


BattleNumberCreate::
; Contains a loop
; arm at 0x021117BC, 0x15C bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, MiCpuFill8, Memset_020CA784
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 021117BC f0472de9
	ldr      r4, [pc, #0x140]         ; 021117C0 40419fe5
	mov      sb, r0                   ; 021117C4 0090a0e1
	ldr      r0, [r4]                 ; 021117C8 000094e5
	mov      r8, r1                   ; 021117CC 0180a0e1
	mov      r7, r2                   ; 021117D0 0270a0e1
	mov      r6, r3                   ; 021117D4 0360a0e1
	cmp      r0, #0                   ; 021117D8 000050e3
	bne      .loc_02111850            ; 021117DC 1b00001a
	; func pointer
	ldr      r0, [pc, #0x124]         ; 021117E0 24019fe5
	mov      r1, #0x200               ; 021117E4 021ca0e3
	bl       TaskCreate               ; 021117E8 0f9efdeb
	; func pointer
	ldr      r2, [pc, #0x11c]         ; 021117EC 1c219fe5
	ldr      r1, [pc, #0x11c]         ; 021117F0 1c119fe5
	str      r2, [r0, #0x10]          ; 021117F4 102080e5
	str      r0, [r4]                 ; 021117F8 000084e5
	ldr      r0, [r1]                 ; 021117FC 000091e5
	mov      r1, #0x98                ; 02111800 9810a0e3
	mov      r2, #4                   ; 02111804 0420a0e3
	bl       HeapAlloc                ; 02111808 af5bfceb
	movs     r5, r0                   ; 0211180C 0050b0e1
	beq      .loc_02111818            ; 02111810 0000000a
	bl       AllocCountInc            ; 02111814 3fa2fdeb
.loc_02111818:
	ldr      sl, [pc, #0xe8]          ; 02111818 e8a09fe5
	mov      r4, #0                   ; 0211181C 0040a0e3
	ldr      r0, [sl]                 ; 02111820 00009ae5
	mov      r1, r4                   ; 02111824 0410a0e1
	str      r5, [r0, #0x1c]          ; 02111828 1c5080e5
	ldr      r0, [sl]                 ; 0211182C 00009ae5
	mov      r2, #0x98                ; 02111830 9820a0e3
	ldr      r0, [r0, #0x1c]          ; 02111834 1c0090e5
	bl       MiCpuFill8               ; 02111838 d2d9fbeb
	ldr      r1, [sl]                 ; 0211183C 00109ae5
	mov      r0, r4                   ; 02111840 0400a0e1
	ldr      r2, [r1, #0x1c]          ; 02111844 1c2091e5
	mov      r1, #0x13                ; 02111848 1310a0e3
	bl       Memset_020CA784          ; 0211184C cce3feeb
.loc_02111850:
	ldr      r1, [pc, #0xb0]          ; 02111850 b0109fe5
	mov      r0, #0                   ; 02111854 0000a0e3
	ldr      r3, [r1]                 ; 02111858 003091e5
	ldr      r2, [r3, #0x1c]          ; 0211185C 1c2093e5
.loc_02111860:
	add      r1, r2, r0, lsl #1       ; 02111860 801082e0
	ldrsh    r1, [r1, #0x6e]          ; 02111864 fe16d1e1
	cmp      r1, #0                   ; 02111868 000051e3
	bne      .loc_021118F0            ; 0211186C 1f00001a
	ldr      r1, [r3, #0x1c]          ; 02111870 1c1093e5
	mov      r3, #1                   ; 02111874 0130a0e3
	add      r2, r1, r0, lsl #1       ; 02111878 802081e0
	ldr      r1, [pc, #0x84]          ; 0211187C 84109fe5
	strh     r3, [r2, #0x6e]          ; 02111880 be36c2e1
	ldr      r2, [r1]                 ; 02111884 002091e5
	ldr      r4, [sp, #0x20]          ; 02111888 20409de5
	ldr      r2, [r2, #0x1c]          ; 0211188C 1c2092e5
	mov      r3, #0                   ; 02111890 0030a0e3
	add      r2, r2, r0, lsl #1       ; 02111894 802082e0
	strh     r7, [r2, #0x50]          ; 02111898 b075c2e1
	ldr      r2, [r1]                 ; 0211189C 002091e5
	ldr      r2, [r2, #0x1c]          ; 021118A0 1c2092e5
	add      r2, r2, r0, lsl #1       ; 021118A4 802082e0
	strh     r6, [r2, #0x5a]          ; 021118A8 ba65c2e1
	ldr      r2, [r1]                 ; 021118AC 002091e5
	ldr      r2, [r2, #0x1c]          ; 021118B0 1c2092e5
	add      r2, r2, r0, lsl #1       ; 021118B4 802082e0
	strh     r4, [r2, #0x64]          ; 021118B8 b446c2e1
	ldr      r2, [r1]                 ; 021118BC 002091e5
	ldr      r2, [r2, #0x1c]          ; 021118C0 1c2092e5
	add      r2, r2, r0               ; 021118C4 002082e0
	strb     r8, [r2, #0x7d]          ; 021118C8 7d80c2e5
	ldr      r2, [r1]                 ; 021118CC 002091e5
	ldr      r2, [r2, #0x1c]          ; 021118D0 1c2092e5
	add      r2, r2, r0               ; 021118D4 002082e0
	strb     r3, [r2, #0x78]          ; 021118D8 7830c2e5
	ldr      r1, [r1]                 ; 021118DC 001091e5
	ldr      r1, [r1, #0x1c]          ; 021118E0 1c1091e5
	add      r0, r1, r0, lsl #2       ; 021118E4 000181e0
	str      sb, [r0, #0x84]          ; 021118E8 849080e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 021118EC f087bde8
.loc_021118F0:
	add      r0, r0, #1               ; 021118F0 010080e2
	lsl      r0, r0, #0x10            ; 021118F4 0008a0e1
	asr      r0, r0, #0x10            ; 021118F8 4008a0e1
	cmp      r0, #5                   ; 021118FC 050050e3
	blt      .loc_02111860            ; 02111900 d6ffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02111904 f087bde8
	.word    0x0223BB98          ; 02111908
	; func pointer -> BattleNumberTask
	.word    0x02111994          ; 0211190C
	; func pointer -> Sub_02111934
	.word    0x02111934          ; 02111910
	.word    0x02173614          ; 02111914


BattleNumberIsDone::
; Leaf function (calls nothing)
; arm at 0x02111918, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02111918 10009fe5
	ldr      r0, [r0]                 ; 0211191C 000090e5
	cmp      r0, #0                   ; 02111920 000050e3
	movne    r0, #1                   ; 02111924 0100a013
	moveq    r0, #0                   ; 02111928 0000a003
	bx       lr                       ; 0211192C 1eff2fe1
	.word    0x0223BB98          ; 02111930


Sub_02111934::
; General logic (not yet identified)
; arm at 0x02111934, 0x60 bytes
; calls: Sub_020CA888, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02111934 10402de9
	ldr      r4, [pc, #0x4c]          ; 02111938 4c409fe5
	ldr      r0, [r4]                 ; 0211193C 000094e5
	cmp      r0, #0                   ; 02111940 000050e3
	popeq    {r4, pc}                 ; 02111944 1080bd08
	ldr      r2, [r0, #0x1c]          ; 02111948 1c2090e5
	mov      r0, #0                   ; 0211194C 0000a0e3
	mov      r1, #0x13                ; 02111950 1310a0e3
	bl       Sub_020CA888             ; 02111954 cbe3feeb
	ldr      r0, [r4]                 ; 02111958 000094e5
	ldr      r4, [r0, #0x1c]          ; 0211195C 1c4090e5
	cmp      r4, #0                   ; 02111960 000054e3
	beq      .loc_0211196C            ; 02111964 0000000a
	bl       AllocCountDec            ; 02111968 f0a1fdeb
.loc_0211196C:
	ldr      r0, [pc, #0x1c]          ; 0211196C 1c009fe5
	mov      r1, r4                   ; 02111970 0410a0e1
	ldr      r0, [r0]                 ; 02111974 000090e5
	bl       HeapFree                 ; 02111978 5f5bfceb
	ldr      r0, [pc, #8]             ; 0211197C 08009fe5
	mov      r1, #0                   ; 02111980 0010a0e3
	str      r1, [r0]                 ; 02111984 001080e5
	pop      {r4, pc}                 ; 02111988 1080bde8
	.word    0x0223BB98          ; 0211198C
	.word    0x02173614          ; 02111990


BattleNumberTask::
; Uses multiply instructions
; Contains a loop
; arm at 0x02111994, 0x4A4 bytes
; calls: Sub_020CA7AC, Sub_020CA7D4, Sub_020CA8EC, Sub_020CA888, TaskDelete
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02111994 f04f2de9
	sub      sp, sp, #0x64            ; 02111998 64d04de2
	; ptr 0x02145E80
	ldr      r4, [pc, #0x47c]         ; 0211199C 7c449fe5
	add      r3, sp, #0x38            ; 021119A0 38308de2
	mov      r6, #0                   ; 021119A4 0060a0e3
	mov      r2, #0xa                 ; 021119A8 0a20a0e3
.loc_021119AC:
	ldrh     r0, [r4, #2]             ; 021119AC b200d4e1
	ldrh     r1, [r4], #4             ; 021119B0 b410d4e0
	subs     r2, r2, #1               ; 021119B4 012052e2
	strh     r0, [r3, #2]             ; 021119B8 b200c3e1
	strh     r1, [r3], #4             ; 021119BC b410c3e0
	bne      .loc_021119AC            ; 021119C0 f9ffff1a
	ldrh     r0, [r4]                 ; 021119C4 b000d4e1
	ldr      r5, [pc, #0x454]         ; 021119C8 54549fe5
	mov      r4, #0                   ; 021119CC 0040a0e3
	strh     r0, [r3]                 ; 021119D0 b000c3e1
	mvn      r0, #0                   ; 021119D4 0000e0e3
	str      r0, [sp, #0xc]           ; 021119D8 0c008de5
	ldr      r0, [pc, #0x444]         ; 021119DC 44049fe5
	add      fp, sp, #0x14            ; 021119E0 14b08de2
	sub      r0, r0, #1               ; 021119E4 010040e2
	str      r0, [sp, #8]             ; 021119E8 08008de5
	ldr      r0, [sp, #0xc]           ; 021119EC 0c009de5
	add      r0, r0, #0x3e8           ; 021119F0 fa0f80e2
	str      r0, [sp, #0x10]          ; 021119F4 10008de5
.loc_021119F8:
	ldr      r0, [r5]                 ; 021119F8 000095e5
	ldr      r0, [r0, #0x1c]          ; 021119FC 1c0090e5
	add      r2, r0, r4, lsl #1       ; 02111A00 842080e0
	ldrsh    r1, [r2, #0x6e]          ; 02111A04 fe16d2e1
	cmp      r1, #1                   ; 02111A08 010051e3
	bne      .loc_02111C28            ; 02111A0C 8500001a
	ldrsh    sb, [r2, #0x64]          ; 02111A10 f496d2e1
	add      r0, r0, r4, lsl #2       ; 02111A14 040180e0
	ldr      r0, [r0, #0x84]          ; 02111A18 840090e5
	cmp      sb, #0                   ; 02111A1C 000059e3
	ldrlt    r1, [sp, #0xc]           ; 02111A20 0c109db5
	ldr      sl, [pc, #0x400]         ; 02111A24 00a49fe5
	smulbblt sb, sb, r1               ; 02111A28 890169b1
	smull    ip, r3, sl, sb           ; 02111A2C 9ac9c3e0
	ldr      r7, [sp, #8]             ; 02111A30 08709de5
	lsr      sl, sb, #0x1f            ; 02111A34 a9afa0e1
	ldrlt    r7, [pc, #0x3e8]         ; 02111A38 e8739fb5
	cmp      r0, #1                   ; 02111A3C 010050e3
	mov      r8, r6                   ; 02111A40 0680a0e1
	str      r6, [sp]                 ; 02111A44 00608de5
	mov      r0, #0x100               ; 02111A48 010ca0e3
	str      r0, [sp, #4]             ; 02111A4C 04008de5
	mov      r0, fp                   ; 02111A50 0b00a0e1
	mov      r1, r6                   ; 02111A54 0610a0e1
	mov      r2, r6                   ; 02111A58 0620a0e1
	add      r3, sl, r3, asr #6       ; 02111A5C 43338ae0
	moveq    r8, #1                   ; 02111A60 0180a003
	bl       Sub_020CA7AC             ; 02111A64 50e3feeb
	ldr      r0, [sp, #0x10]          ; 02111A68 10009de5
	cmp      sb, r0                   ; 02111A6C 000059e1
	ble      .loc_02111A98            ; 02111A70 080000da
	ldr      r0, [r5]                 ; 02111A74 000095e5
	mov      r1, r7                   ; 02111A78 0710a0e1
	ldr      r3, [r0, #0x1c]          ; 02111A7C 1c3090e5
	mov      r2, r8                   ; 02111A80 0820a0e1
	stm      sp, {r6, fp}             ; 02111A84 40088de8
	add      r0, r3, r4, lsl #4       ; 02111A88 040283e0
	add      r3, r3, r4               ; 02111A8C 043083e0
	ldrb     r3, [r3, #0x7d]          ; 02111A90 7d30d3e5
	bl       Sub_020CA7D4             ; 02111A94 4ee3feeb
.loc_02111A98:
	str      r6, [sp]                 ; 02111A98 00608de5
	mov      r0, #0x100               ; 02111A9C 010ca0e3
	str      r0, [sp, #4]             ; 02111AA0 04008de5
	ldr      r0, [pc, #0x380]         ; 02111AA4 80039fe5
	ldr      ip, [pc, #0x380]         ; 02111AA8 80c39fe5
	smull    r1, r2, r0, sb           ; 02111AAC 9019c2e0
	lsr      r0, sb, #0x1f            ; 02111AB0 a90fa0e1
	add      r2, r0, r2, asr #6       ; 02111AB4 422380e0
	mov      r0, #0x3e8               ; 02111AB8 fa0fa0e3
	smull    r1, r2, r0, r2           ; 02111ABC 9012c2e0
	sub      r2, sb, r1               ; 02111AC0 012049e0
	lsl      r0, r2, #0x10            ; 02111AC4 0208a0e1
	asr      sl, r0, #0x10            ; 02111AC8 40a8a0e1
	smull    lr, r3, ip, sl           ; 02111ACC 9ceac3e0
	lsr      ip, sl, #0x1f            ; 02111AD0 aacfa0e1
	mov      r0, fp                   ; 02111AD4 0b00a0e1
	mov      r1, r6                   ; 02111AD8 0610a0e1
	mov      r2, r6                   ; 02111ADC 0620a0e1
	add      r3, ip, r3, asr #5       ; 02111AE0 c3328ce0
	bl       Sub_020CA7AC             ; 02111AE4 30e3feeb
	cmp      sb, #0x63                ; 02111AE8 630059e3
	ble      .loc_02111B1C            ; 02111AEC 0a0000da
	ldr      r1, [r5]                 ; 02111AF0 001095e5
	lsl      r0, r4, #2               ; 02111AF4 0401a0e1
	ldr      r1, [r1, #0x1c]          ; 02111AF8 1c1091e5
	add      r0, r0, #1               ; 02111AFC 010080e2
	stm      sp, {r6, fp}             ; 02111B00 40088de8
	add      r0, r1, r0, lsl #2       ; 02111B04 000181e0
	add      r1, r1, r4               ; 02111B08 041081e0
	ldrb     r3, [r1, #0x7d]          ; 02111B0C 7d30d1e5
	mov      r1, r7                   ; 02111B10 0710a0e1
	mov      r2, r8                   ; 02111B14 0820a0e1
	bl       Sub_020CA7D4             ; 02111B18 2de3feeb
.loc_02111B1C:
	str      r6, [sp]                 ; 02111B1C 00608de5
	mov      r0, #0x100               ; 02111B20 010ca0e3
	str      r0, [sp, #4]             ; 02111B24 04008de5
	ldr      r0, [pc, #0x300]         ; 02111B28 00039fe5
	ldr      ip, [pc, #0x300]         ; 02111B2C 00c39fe5
	smull    r1, r2, r0, sl           ; 02111B30 901ac2e0
	lsr      r0, sl, #0x1f            ; 02111B34 aa0fa0e1
	add      r2, r0, r2, asr #5       ; 02111B38 c22280e0
	mov      r0, #0x64                ; 02111B3C 6400a0e3
	smull    r1, r2, r0, r2           ; 02111B40 9012c2e0
	sub      r2, sl, r1               ; 02111B44 01204ae0
	lsl      r0, r2, #0x10            ; 02111B48 0208a0e1
	asr      sl, r0, #0x10            ; 02111B4C 40a8a0e1
	smull    lr, r3, ip, sl           ; 02111B50 9ceac3e0
	lsr      ip, sl, #0x1f            ; 02111B54 aacfa0e1
	mov      r0, fp                   ; 02111B58 0b00a0e1
	mov      r1, r6                   ; 02111B5C 0610a0e1
	mov      r2, r6                   ; 02111B60 0620a0e1
	add      r3, ip, r3, asr #2       ; 02111B64 43318ce0
	bl       Sub_020CA7AC             ; 02111B68 0fe3feeb
	cmp      sb, #9                   ; 02111B6C 090059e3
	ble      .loc_02111BA0            ; 02111B70 0a0000da
	ldr      r1, [r5]                 ; 02111B74 001095e5
	lsl      r0, r4, #2               ; 02111B78 0401a0e1
	ldr      r1, [r1, #0x1c]          ; 02111B7C 1c1091e5
	add      r0, r0, #2               ; 02111B80 020080e2
	stm      sp, {r6, fp}             ; 02111B84 40088de8
	add      r0, r1, r0, lsl #2       ; 02111B88 000181e0
	add      r1, r1, r4               ; 02111B8C 041081e0
	ldrb     r3, [r1, #0x7d]          ; 02111B90 7d30d1e5
	mov      r1, r7                   ; 02111B94 0710a0e1
	mov      r2, r8                   ; 02111B98 0820a0e1
	bl       Sub_020CA7D4             ; 02111B9C 0ce3feeb
.loc_02111BA0:
	ldr      sb, [pc, #0x28c]         ; 02111BA0 8c929fe5
	str      r6, [sp]                 ; 02111BA4 00608de5
	smull    ip, r3, sb, sl           ; 02111BA8 99cac3e0
	lsr      sb, sl, #0x1f            ; 02111BAC aa9fa0e1
	add      r3, sb, r3, asr #2       ; 02111BB0 433189e0
	mov      sb, #0xa                 ; 02111BB4 0a90a0e3
	smull    r3, ip, sb, r3           ; 02111BB8 9933cce0
	sub      r3, sl, r3               ; 02111BBC 03304ae0
	mov      r0, #0x100               ; 02111BC0 010ca0e3
	lsl      r3, r3, #0x10            ; 02111BC4 0338a0e1
	str      r0, [sp, #4]             ; 02111BC8 04008de5
	mov      r0, fp                   ; 02111BCC 0b00a0e1
	mov      r1, r6                   ; 02111BD0 0610a0e1
	mov      r2, r6                   ; 02111BD4 0620a0e1
	asr      r3, r3, #0x10            ; 02111BD8 4338a0e1
	bl       Sub_020CA7AC             ; 02111BDC f2e2feeb
	ldr      r3, [r5]                 ; 02111BE0 003095e5
	lsl      r0, r4, #2               ; 02111BE4 0401a0e1
	ldr      r3, [r3, #0x1c]          ; 02111BE8 1c3093e5
	add      r0, r0, #3               ; 02111BEC 030080e2
	add      r0, r3, r0, lsl #2       ; 02111BF0 000183e0
	stm      sp, {r6, fp}             ; 02111BF4 40088de8
	add      r3, r3, r4               ; 02111BF8 043083e0
	ldrb     r3, [r3, #0x7d]          ; 02111BFC 7d30d3e5
	mov      r1, r7                   ; 02111C00 0710a0e1
	mov      r2, r8                   ; 02111C04 0820a0e1
	bl       Sub_020CA7D4             ; 02111C08 f1e2feeb
	ldr      r0, [r5]                 ; 02111C0C 000095e5
	ldr      r0, [r0, #0x1c]          ; 02111C10 1c0090e5
	add      r1, r0, r4, lsl #1       ; 02111C14 841080e0
	ldrsh    r0, [r1, #0x6e]          ; 02111C18 fe06d1e1
	add      r0, r0, #1               ; 02111C1C 010080e2
	strh     r0, [r1, #0x6e]          ; 02111C20 be06c1e1
	b        .loc_02111DB4            ; 02111C24 620000ea
.loc_02111C28:
	cmp      r1, #2                   ; 02111C28 020051e3
	bne      .loc_02111D68            ; 02111C2C 4d00001a
	ldrsh    r8, [r2, #0x50]          ; 02111C30 f085d2e1
	ldrsh    sb, [r2, #0x5a]          ; 02111C34 fa95d2e1
	ldrsh    r2, [r2, #0x64]          ; 02111C38 f426d2e1
	cmp      r2, #0                   ; 02111C3C 000052e3
	ldrlt    r1, [sp, #0xc]           ; 02111C40 0c109db5
	smulbblt r2, r2, r1               ; 02111C44 820162b1
	cmp      r2, #0xa                 ; 02111C48 0a0052e3
	sublt    r8, r8, #0xf             ; 02111C4C 0f8048b2
	blt      .loc_02111C68            ; 02111C50 040000ba
	cmp      r2, #0x64                ; 02111C54 640052e3
	sublt    r8, r8, #0xa             ; 02111C58 0a8048b2
	blt      .loc_02111C68            ; 02111C5C 010000ba
	cmp      r2, #0x3e8               ; 02111C60 fa0f52e3
	sublt    r8, r8, #5               ; 02111C64 058048b2
.loc_02111C68:
	add      r1, r0, r4               ; 02111C68 041080e0
	ldrsb    r1, [r1, #0x78]          ; 02111C6C d817d1e1
	lsl      sl, r4, #2               ; 02111C70 04a1a0e1
	add      r2, sp, #0x38            ; 02111C74 38208de2
	asr      r7, r1, #1               ; 02111C78 c170a0e1
	lsl      r3, r7, #1               ; 02111C7C 8730a0e1
	ldrsh    r2, [r2, r3]             ; 02111C80 f32092e1
	add      r0, r0, sl, lsl #2       ; 02111C84 0a0180e0
	mov      r1, r8                   ; 02111C88 0810a0e1
	sub      r2, sb, r2, lsl #1       ; 02111C8C 822049e0
	bl       Sub_020CA8EC             ; 02111C90 15e3feeb
	ldr      r1, [r5]                 ; 02111C94 001095e5
	add      r0, sl, #1               ; 02111C98 01008ae2
	ldr      r2, [r1, #0x1c]          ; 02111C9C 1c2091e5
	add      r1, r8, #0xa             ; 02111CA0 0a1088e2
	add      r0, r2, r0, lsl #2       ; 02111CA4 000182e0
	add      r2, sp, #0x38            ; 02111CA8 38208de2
	add      r2, r2, r7, lsl #1       ; 02111CAC 872082e0
	ldrsh    r2, [r2, #2]             ; 02111CB0 f220d2e1
	sub      r2, sb, r2, lsl #1       ; 02111CB4 822049e0
	bl       Sub_020CA8EC             ; 02111CB8 0be3feeb
	ldr      r1, [r5]                 ; 02111CBC 001095e5
	add      r0, sl, #2               ; 02111CC0 02008ae2
	ldr      r2, [r1, #0x1c]          ; 02111CC4 1c2091e5
	add      r1, r8, #0x14            ; 02111CC8 141088e2
	add      r0, r2, r0, lsl #2       ; 02111CCC 000182e0
	add      r2, sp, #0x38            ; 02111CD0 38208de2
	add      r2, r2, r7, lsl #1       ; 02111CD4 872082e0
	ldrsh    r2, [r2, #4]             ; 02111CD8 f420d2e1
	sub      r2, sb, r2, lsl #1       ; 02111CDC 822049e0
	bl       Sub_020CA8EC             ; 02111CE0 01e3feeb
	add      r0, sp, #0x38            ; 02111CE4 38008de2
	add      r0, r0, r7, lsl #1       ; 02111CE8 870080e0
	ldrsh    r0, [r0, #6]             ; 02111CEC f600d0e1
	ldr      r7, [r5]                 ; 02111CF0 007095e5
	add      r3, sl, #3               ; 02111CF4 03308ae2
	sub      r2, sb, r0, lsl #1       ; 02111CF8 802049e0
	ldr      r0, [r7, #0x1c]          ; 02111CFC 1c0097e5
	add      r1, r8, #0x1e            ; 02111D00 1e1088e2
	add      r0, r0, r3, lsl #2       ; 02111D04 030180e0
	bl       Sub_020CA8EC             ; 02111D08 f7e2feeb
	ldr      r0, [r5]                 ; 02111D0C 000095e5
	ldr      r0, [r0, #0x1c]          ; 02111D10 1c0090e5
	add      r1, r0, r4               ; 02111D14 041080e0
	ldrsb    r0, [r1, #0x78]          ; 02111D18 d807d1e1
	add      r0, r0, #1               ; 02111D1C 010080e2
	strb     r0, [r1, #0x78]          ; 02111D20 7800c1e5
	ldr      r0, [r5]                 ; 02111D24 000095e5
	ldr      r1, [r0, #0x1c]          ; 02111D28 1c1090e5
	add      r0, r1, r4               ; 02111D2C 040081e0
	ldrsb    r0, [r0, #0x78]          ; 02111D30 d807d0e1
	asr      r0, r0, #1               ; 02111D34 c000a0e1
	cmp      r0, #0x10                ; 02111D38 100050e3
	ble      .loc_02111DB4            ; 02111D3C 1c0000da
	add      r1, r1, r4, lsl #1       ; 02111D40 841081e0
	ldrsh    r0, [r1, #0x6e]          ; 02111D44 fe06d1e1
	add      r0, r0, #1               ; 02111D48 010080e2
	strh     r0, [r1, #0x6e]          ; 02111D4C be06c1e1
	ldr      r0, [r5]                 ; 02111D50 000095e5
	ldr      r0, [r0, #0x1c]          ; 02111D54 1c0090e5
	add      r1, r0, r4               ; 02111D58 041080e0
	mov      r0, #0x1e                ; 02111D5C 1e00a0e3
	strb     r0, [r1, #0x78]          ; 02111D60 7800c1e5
	b        .loc_02111DB4            ; 02111D64 120000ea
.loc_02111D68:
	cmp      r1, #3                   ; 02111D68 030051e3
	bne      .loc_02111DB4            ; 02111D6C 1000001a
	add      r1, r0, r4               ; 02111D70 041080e0
	ldrsb    r0, [r1, #0x78]          ; 02111D74 d807d1e1
	sub      r0, r0, #1               ; 02111D78 010040e2
	strb     r0, [r1, #0x78]          ; 02111D7C 7800c1e5
	ldr      r0, [r5]                 ; 02111D80 000095e5
	ldr      r2, [r0, #0x1c]          ; 02111D84 1c2090e5
	add      r0, r2, r4               ; 02111D88 040082e0
	ldrsb    r0, [r0, #0x78]          ; 02111D8C d807d0e1
	cmp      r0, #0                   ; 02111D90 000050e3
	bne      .loc_02111DB4            ; 02111D94 0600001a
	lsl      r0, r4, #2               ; 02111D98 0401a0e1
	add      r1, r0, #3               ; 02111D9C 031080e2
	bl       Sub_020CA888             ; 02111DA0 b8e2feeb
	ldr      r0, [r5]                 ; 02111DA4 000095e5
	ldr      r0, [r0, #0x1c]          ; 02111DA8 1c0090e5
	add      r0, r0, r4, lsl #1       ; 02111DAC 840080e0
	strh     r6, [r0, #0x6e]          ; 02111DB0 be66c0e1
.loc_02111DB4:
	add      r0, r4, #1               ; 02111DB4 010084e2
	lsl      r0, r0, #0x10            ; 02111DB8 0008a0e1
	asr      r4, r0, #0x10            ; 02111DBC 4048a0e1
	cmp      r4, #5                   ; 02111DC0 050054e3
	blt      .loc_021119F8            ; 02111DC4 0bffffba
	ldr      r0, [pc, #0x54]          ; 02111DC8 54009fe5
	mov      r4, #0                   ; 02111DCC 0040a0e3
	ldr      r0, [r0]                 ; 02111DD0 000090e5
	mov      r3, r4                   ; 02111DD4 0430a0e1
	ldr      r2, [r0, #0x1c]          ; 02111DD8 1c2090e5
.loc_02111DDC:
	add      r1, r2, r3, lsl #1       ; 02111DDC 831082e0
	ldrsh    r1, [r1, #0x6e]          ; 02111DE0 fe16d1e1
	cmp      r1, #0                   ; 02111DE4 000051e3
	addne    r1, r4, #1               ; 02111DE8 01108412
	lslne    r1, r1, #0x10            ; 02111DEC 0118a011
	asrne    r4, r1, #0x10            ; 02111DF0 4148a011
	add      r1, r3, #1               ; 02111DF4 011083e2
	lsl      r1, r1, #0x10            ; 02111DF8 0118a0e1
	asr      r3, r1, #0x10            ; 02111DFC 4138a0e1
	cmp      r3, #5                   ; 02111E00 050053e3
	blt      .loc_02111DDC            ; 02111E04 f4ffffba
	cmp      r4, #0                   ; 02111E08 000054e3
	addne    sp, sp, #0x64            ; 02111E0C 64d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02111E10 f08fbd18
	bl       TaskDelete               ; 02111E14 bf9cfdeb
	add      sp, sp, #0x64            ; 02111E18 64d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02111E1C f08fbde8
	.word    0x02145E80          ; 02111E20
	.word    0x0223BB98          ; 02111E24
	.word    0x00000695          ; 02111E28
	.word    0x10624DD3          ; 02111E2C
	.word    0x51EB851F          ; 02111E30
	.word    0x66666667          ; 02111E34


ScriptSub_02111E38::
; General logic (not yet identified)
; arm at 0x02111E38, 0x60 bytes
; calls: TaskCreate
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02111E38 38402de9
	ldr      r4, [pc, #0x40]          ; 02111E3C 40409fe5
	ldr      r0, [r4]                 ; 02111E40 000094e5
	cmp      r0, #0                   ; 02111E44 000050e3
	popne    {r3, r4, r5, pc}         ; 02111E48 3880bd18
	ldr      r5, [pc, #0x34]          ; 02111E4C 34509fe5
	; func pointer
	ldr      r0, [pc, #0x34]          ; 02111E50 34009fe5
	mov      r1, r5                   ; 02111E54 0510a0e1
	bl       TaskCreate               ; 02111E58 739cfdeb
	; func pointer
	ldr      r2, [pc, #0x2c]          ; 02111E5C 2c209fe5
	ldr      r1, [pc, #0x2c]          ; 02111E60 2c109fe5
	str      r2, [r0, #0x10]          ; 02111E64 102080e5
	str      r1, [r0, #0x20]          ; 02111E68 201080e5
	rsb      r1, r5, #0x204           ; 02111E6C 811f65e2
	str      r1, [r0, #0x24]          ; 02111E70 241080e5
	mov      r1, #1                   ; 02111E74 0110a0e3
	str      r1, [r0, #0x1c]          ; 02111E78 1c1080e5
	str      r0, [r4]                 ; 02111E7C 000084e5
	pop      {r3, r4, r5, pc}         ; 02111E80 3880bde8
	.word    0x0223BB9C          ; 02111E84
	.word    0x00000205          ; 02111E88
	; func pointer -> Sub_02111E98
	.word    0x02111E98          ; 02111E8C
	; func pointer -> Sub_02112080
	.word    0x02112080          ; 02111E90
	.word    0x0000270F          ; 02111E94


Sub_02111E98::
; General logic (not yet identified)
; arm at 0x02111E98, 0x1E8 bytes
; calls: TaskGetCurrent, Sub_021124A4, Sub_020AF010, Sub_02114674, Sub_02112094, Sub_021145E8, ItemGetRecord, Sub_02113D00 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02111E98 30402de9
	sub      sp, sp, #0x1c            ; 02111E9C 1cd04de2
	bl       TaskGetCurrent           ; 02111EA0 a69cfdeb
	mov      r4, r0                   ; 02111EA4 0040a0e1
	bl       Sub_021124A4             ; 02111EA8 7d0100eb
	ldr      r1, [r4, #0x24]          ; 02111EAC 241094e5
	mvn      r0, #0                   ; 02111EB0 0000e0e3
	cmp      r1, r0                   ; 02111EB4 000051e1
	strne    r1, [r4, #0x20]          ; 02111EB8 20108415
	strne    r0, [r4, #0x24]          ; 02111EBC 24008415
	ldr      r1, [r4, #0x20]          ; 02111EC0 201094e5
	cmp      r1, #0x320               ; 02111EC4 320e51e3
	bgt      .loc_02111F10            ; 02111EC8 100000ca
	addge    sp, sp, #0x1c            ; 02111ECC 1cd08da2
	popge    {r4, r5, pc}             ; 02111ED0 3080bda8
	ldr      r0, [pc, #0x19c]         ; 02111ED4 9c019fe5
	cmp      r1, r0                   ; 02111ED8 000051e1
	addgt    sp, sp, #0x1c            ; 02111EDC 1cd08dc2
	popgt    {r4, r5, pc}             ; 02111EE0 3080bdc8
	cmp      r1, #0x190               ; 02111EE4 190e51e3
	blt      .loc_02111F00            ; 02111EE8 040000ba
	beq      .loc_02111F6C            ; 02111EEC 1e00000a
	cmp      r1, r0                   ; 02111EF0 000051e1
	beq      .loc_0211203C            ; 02111EF4 5000000a
	add      sp, sp, #0x1c            ; 02111EF8 1cd08de2
	pop      {r4, r5, pc}             ; 02111EFC 3080bde8
.loc_02111F00:
	cmp      r1, #0xc8                ; 02111F00 c80051e3
	beq      .loc_02111F48            ; 02111F04 0f00000a
	add      sp, sp, #0x1c            ; 02111F08 1cd08de2
	pop      {r4, r5, pc}             ; 02111F0C 3080bde8
.loc_02111F10:
	ldr      r0, [pc, #0x164]         ; 02111F10 64019fe5
	cmp      r1, r0                   ; 02111F14 000051e1
	bgt      .loc_02111F34            ; 02111F18 050000ca
	addge    sp, sp, #0x1c            ; 02111F1C 1cd08da2
	popge    {r4, r5, pc}             ; 02111F20 3080bda8
	cmp      r1, #0x3e8               ; 02111F24 fa0f51e3
	beq      .loc_0211204C            ; 02111F28 4700000a
	add      sp, sp, #0x1c            ; 02111F2C 1cd08de2
	pop      {r4, r5, pc}             ; 02111F30 3080bde8
.loc_02111F34:
	add      r0, r0, #1               ; 02111F34 010080e2
	cmp      r1, r0                   ; 02111F38 000051e1
	beq      .loc_02112068            ; 02111F3C 4900000a
	add      sp, sp, #0x1c            ; 02111F40 1cd08de2
	pop      {r4, r5, pc}             ; 02111F44 3080bde8
.loc_02111F48:
	bl       Sub_020AF010             ; 02111F48 3074feeb
	cmp      r0, #0                   ; 02111F4C 000050e3
	ldrne    r0, [r4, #0x1c]          ; 02111F50 1c009415
	orrne    r0, r0, #0x10            ; 02111F54 10008013
	strne    r0, [r4, #0x1c]          ; 02111F58 1c008415
	mvn      r0, #0                   ; 02111F5C 0000e0e3
	bl       Sub_02114674             ; 02111F60 c30900eb
	add      sp, sp, #0x1c            ; 02111F64 1cd08de2
	pop      {r4, r5, pc}             ; 02111F68 3080bde8
.loc_02111F6C:
	add      r5, sp, #8               ; 02111F6C 08508de2
	add      r0, sp, #0x18            ; 02111F70 18008de2
	add      r1, sp, #0x14            ; 02111F74 14108de2
	add      r2, sp, #0xc             ; 02111F78 0c208de2
	add      r3, sp, #4               ; 02111F7C 04308de2
	str      r5, [sp]                 ; 02111F80 00508de5
	bl       Sub_02112094             ; 02111F84 420000eb
	cmp      r0, #0                   ; 02111F88 000050e3
	beq      .loc_02112028            ; 02111F8C 2500000a
	bl       Sub_021145E8             ; 02111F90 940900eb
	ldr      r1, [sp, #0x18]          ; 02111F94 18109de5
	cmp      r1, r0                   ; 02111F98 000051e1
	bne      .loc_02111FE0            ; 02111F9C 0f00001a
	ldr      r0, [sp, #0x14]          ; 02111FA0 14009de5
	bl       ItemGetRecord            ; 02111FA4 4e6afeeb
	mov      r5, r0                   ; 02111FA8 0050a0e1
	ldr      r0, [sp, #0xc]           ; 02111FAC 0c009de5
	ldr      r1, [sp, #0x10]          ; 02111FB0 10109de5
	bl       #0x223ed2c               ; 02111FB4 5cb304eb
	ldrsh    r0, [sp, #4]             ; 02111FB8 f400dde1
	bl       #0x223ed74               ; 02111FBC 6cb304eb
	bl       Sub_02113D00             ; 02111FC0 4e0700eb
	cmp      r0, #0                   ; 02111FC4 000050e3
	beq      .loc_02111FE0            ; 02111FC8 0400000a
	ldr      r0, [r5, #0xc]           ; 02111FCC 0c0095e5
	mov      r1, #0                   ; 02111FD0 0010a0e3
	ldrsh    r0, [r0, #0x14]          ; 02111FD4 f401d0e1
	mov      r2, #0x30000000          ; 02111FD8 0322a0e3
	bl       ScriptLoad               ; 02111FDC 062bfeeb
.loc_02111FE0:
	ldr      r3, [sp, #0xc]           ; 02111FE0 0c309de5
	ldr      ip, [sp, #0x10]          ; 02111FE4 10c09de5
	str      ip, [sp]                 ; 02111FE8 00c08de5
	ldr      r1, [sp, #0x14]          ; 02111FEC 14109de5
	ldr      r0, [sp, #8]             ; 02111FF0 08009de5
	lsl      r1, r1, #0x10            ; 02111FF4 0118a0e1
	lsl      r2, r0, #0x18            ; 02111FF8 002ca0e1
	ldr      r0, [sp, #0x18]          ; 02111FFC 18009de5
	asr      r1, r1, #0x10            ; 02112000 4118a0e1
	asr      r2, r2, #0x18            ; 02112004 422ca0e1
	bl       Sub_020AECC4             ; 02112008 2d73feeb
	ldr      r0, [sp, #8]             ; 0211200C 08009de5
	str      r0, [sp]                 ; 02112010 00008de5
	ldr      r0, [sp, #0x18]          ; 02112014 18009de5
	ldr      r1, [sp, #0xc]           ; 02112018 0c109de5
	ldr      r2, [sp, #0x10]          ; 0211201C 10209de5
	ldr      r3, [sp, #0x14]          ; 02112020 14309de5
	bl       Sub_021125D8             ; 02112024 6b0100eb
.loc_02112028:
	ldr      r0, [r4, #0x20]          ; 02112028 200094e5
	add      sp, sp, #0x1c            ; 0211202C 1cd08de2
	add      r0, r0, #1               ; 02112030 010080e2
	str      r0, [r4, #0x24]          ; 02112034 240084e5
	pop      {r4, r5, pc}             ; 02112038 3080bde8
.loc_0211203C:
	mov      r0, r4                   ; 0211203C 0400a0e1
	bl       Sub_021129E8             ; 02112040 680200eb
	add      sp, sp, #0x1c            ; 02112044 1cd08de2
	pop      {r4, r5, pc}             ; 02112048 3080bde8
.loc_0211204C:
	mov      r0, #0xbe                ; 0211204C be00a0e3
	bl       EventFlagTest            ; 02112050 216cfeeb
	cmp      r0, #0                   ; 02112054 000050e3
	moveq    r0, #0xc8                ; 02112058 c800a003
	add      sp, sp, #0x1c            ; 0211205C 1cd08de2
	streq    r0, [r4, #0x24]          ; 02112060 24008405
	pop      {r4, r5, pc}             ; 02112064 3080bde8
.loc_02112068:
	mov      r0, r4                   ; 02112068 0400a0e1
	bl       TaskDelete               ; 0211206C 299cfdeb
	add      sp, sp, #0x1c            ; 02112070 1cd08de2
	pop      {r4, r5, pc}             ; 02112074 3080bde8
	.word    0x00000191          ; 02112078
	.word    0x0000270F          ; 0211207C


Sub_02112080::
; Leaf function (calls nothing)
; arm at 0x02112080, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02112080 08009fe5
	mov      r1, #0                   ; 02112084 0010a0e3
	str      r1, [r0]                 ; 02112088 001080e5
	bx       lr                       ; 0211208C 1eff2fe1
	.word    0x0223BB9C          ; 02112090


Sub_02112094::
; Contains a loop
; arm at 0x02112094, 0x124 bytes
; calls: FarmGetCount, Sub_020AE97C, RandRange, Sub_021122A0, Sub_021121B8, Sub_021123F8, Sub_02112254
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02112094 f04f2de9
	sub      sp, sp, #0xc             ; 02112098 0cd04de2
	mov      r8, #0                   ; 0211209C 0080a0e3
	mov      r5, r0                   ; 021120A0 0050a0e1
	sub      r6, r8, #1               ; 021120A4 016048e2
	ldr      r0, [sp, #0x30]          ; 021120A8 30009de5
	mov      fp, r1                   ; 021120AC 01b0a0e1
	str      r6, [r5]                 ; 021120B0 006085e5
	str      r0, [sp, #0x30]          ; 021120B4 30008de5
	mov      r4, r2                   ; 021120B8 0240a0e1
	str      r6, [fp]                 ; 021120BC 00608be5
	str      r8, [r4]                 ; 021120C0 008084e5
	str      r8, [r4, #4]             ; 021120C4 048084e5
	mov      r0, r3                   ; 021120C8 0300a0e1
	strh     r6, [r0]                 ; 021120CC b060c0e1
	ldr      r0, [sp, #0x30]          ; 021120D0 30009de5
	str      r3, [sp]                 ; 021120D4 00308de5
	str      r6, [r0]                 ; 021120D8 006080e5
	bl       FarmGetCount             ; 021120DC ce71feeb
	movs     r6, r0                   ; 021120E0 0060b0e1
	beq      .loc_021121AC            ; 021120E4 3000000a
	mov      sl, r8                   ; 021120E8 08a0a0e1
	mov      r7, r8                   ; 021120EC 0870a0e1
	cmp      r6, #0                   ; 021120F0 000056e3
	ble      .loc_02112114            ; 021120F4 060000da
.loc_021120F8:
	mov      r0, sl                   ; 021120F8 0a00a0e1
	bl       Sub_020AE97C             ; 021120FC 1e72feeb
	cmp      r0, #0                   ; 02112100 000050e3
	add      r7, r7, #1               ; 02112104 017087e2
	addne    sl, sl, #1               ; 02112108 01a08a12
	cmp      r7, r6                   ; 0211210C 060057e1
	blt      .loc_021120F8            ; 02112110 f8ffffba
.loc_02112114:
	cmp      sl, #0                   ; 02112114 00005ae3
	ble      .loc_0211212C            ; 02112118 030000da
	lsl      r0, sl, #0x10            ; 0211211C 0a08a0e1
	lsr      r0, r0, #0x10            ; 02112120 2008a0e1
	bl       RandRange                ; 02112124 329cfdeb
	mov      sb, r0                   ; 02112128 0090a0e1
.loc_0211212C:
	mvn      r0, #0                   ; 0211212C 0000e0e3
	str      r0, [sp, #8]             ; 02112130 08008de5
	cmp      sb, r0                   ; 02112134 000059e1
	beq      .loc_021121AC            ; 02112138 1b00000a
	mov      r0, sb                   ; 0211213C 0900a0e1
	bl       Sub_021122A0             ; 02112140 560000eb
	mov      r7, r0                   ; 02112144 0070a0e1
	bl       Sub_021121B8             ; 02112148 1a0000eb
	str      r0, [sp, #4]             ; 0211214C 04008de5
	mov      r0, sb                   ; 02112150 0900a0e1
	bl       Sub_021123F8             ; 02112154 a70000eb
	mov      r6, r0                   ; 02112158 0060a0e1
	mov      sl, r1                   ; 0211215C 01a0a0e1
	mov      r0, sb                   ; 02112160 0900a0e1
	mov      r1, r7                   ; 02112164 0710a0e1
	bl       Sub_02112254             ; 02112168 390000eb
	lsl      r0, r0, #0x10            ; 0211216C 0008a0e1
	cmp      sl, #0                   ; 02112170 00005ae3
	asr      r1, r0, #0x10            ; 02112174 4018a0e1
	cmpeq    r6, #0                   ; 02112178 00005603
	ldrne    r0, [sp, #8]             ; 0211217C 08009d15
	cmpne    r7, r0                   ; 02112180 00005711
	beq      .loc_021121AC            ; 02112184 0800000a
	ldr      r0, [sp]                 ; 02112188 00009de5
	str      sb, [r5]                 ; 0211218C 009085e5
	strh     r1, [r0]                 ; 02112190 b010c0e1
	str      r7, [fp]                 ; 02112194 00708be5
	stm      r4, {r6, sl}             ; 02112198 400484e8
	ldr      r1, [sp, #4]             ; 0211219C 04109de5
	ldr      r0, [sp, #0x30]          ; 021121A0 30009de5
	mov      r8, #1                   ; 021121A4 0180a0e3
	str      r1, [r0]                 ; 021121A8 001080e5
.loc_021121AC:
	mov      r0, r8                   ; 021121AC 0800a0e1
	add      sp, sp, #0xc             ; 021121B0 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 021121B4 f08fbde8


Sub_021121B8::
; General logic (not yet identified)
; arm at 0x021121B8, 0x9C bytes
; calls: EventFlagClear, ItemGetRecord, RandRange, EventFlagSet
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 021121B8 f8402de9
	mov      r6, r0                   ; 021121BC 0060a0e1
	mvn      r0, #0                   ; 021121C0 0000e0e3
	cmp      r6, r0                   ; 021121C4 000056e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 021121C8 f880bd08
	mov      r5, #0x7a                ; 021121CC 7a50a0e3
	mov      r0, r5                   ; 021121D0 0500a0e1
	bl       EventFlagClear           ; 021121D4 b06bfeeb
	mov      r4, #0x7b                ; 021121D8 7b40a0e3
	mov      r0, r4                   ; 021121DC 0400a0e1
	bl       EventFlagClear           ; 021121E0 ad6bfeeb
	mov      r7, #0x7c                ; 021121E4 7c70a0e3
	mov      r0, r7                   ; 021121E8 0700a0e1
	bl       EventFlagClear           ; 021121EC aa6bfeeb
	mov      r0, r6                   ; 021121F0 0600a0e1
	bl       ItemGetRecord            ; 021121F4 ba69feeb
	mov      r6, r0                   ; 021121F8 0060a0e1
	mov      r0, #0x64                ; 021121FC 6400a0e3
	bl       RandRange                ; 02112200 fb9bfdeb
	ldr      r1, [r6, #0xc]           ; 02112204 0c1096e5
	ldrsb    r2, [r1, #5]             ; 02112208 d520d1e1
	cmp      r0, r2                   ; 0211220C 020050e1
	bge      .loc_02112224            ; 02112210 030000aa
	mov      r0, r7                   ; 02112214 0700a0e1
	bl       EventFlagSet             ; 02112218 8f6bfeeb
	mov      r0, #0                   ; 0211221C 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02112220 f880bde8
.loc_02112224:
	ldrsb    r1, [r1, #6]             ; 02112224 d610d1e1
	add      r1, r2, r1               ; 02112228 011082e0
	cmp      r0, r1                   ; 0211222C 010050e1
	bge      .loc_02112244            ; 02112230 030000aa
	mov      r0, r4                   ; 02112234 0400a0e1
	bl       EventFlagSet             ; 02112238 876bfeeb
	mov      r0, #1                   ; 0211223C 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02112240 f880bde8
.loc_02112244:
	mov      r0, r5                   ; 02112244 0500a0e1
	bl       EventFlagSet             ; 02112248 836bfeeb
	mov      r0, #2                   ; 0211224C 0200a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02112250 f880bde8


Sub_02112254::
; Contains a loop
; arm at 0x02112254, 0x4C bytes
; calls: Sub_020AED78, Sub_020AEDD8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02112254 f8402de9
	mov      r7, r0                   ; 02112258 0070a0e1
	mov      r6, r1                   ; 0211225C 0160a0e1
	bl       Sub_020AED78             ; 02112260 c472feeb
	mov      r5, r0                   ; 02112264 0050a0e1
	cmp      r5, #0                   ; 02112268 000055e3
	mov      r4, #0                   ; 0211226C 0040a0e3
	ble      .loc_02112298            ; 02112270 080000da
.loc_02112274:
	mov      r0, r7                   ; 02112274 0700a0e1
	mov      r1, r4                   ; 02112278 0410a0e1
	bl       Sub_020AEDD8             ; 0211227C d572feeb
	cmp      r6, r0                   ; 02112280 000056e1
	addeq    r0, r4, #0xc8            ; 02112284 c8008402
	popeq    {r3, r4, r5, r6, r7, pc} ; 02112288 f880bd08
	add      r4, r4, #1               ; 0211228C 014084e2
	cmp      r4, r5                   ; 02112290 050054e1
	blt      .loc_02112274            ; 02112294 f6ffffba
.loc_02112298:
	mov      r0, #0                   ; 02112298 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0211229C f880bde8


Sub_021122A0::
; Contains a loop
; arm at 0x021122A0, 0x158 bytes
; calls: Sub_020AED78, RandRange, Sub_020AEDD8, ItemGetRecord
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 021122A0 f0472de9
	sub      sp, sp, #0x18            ; 021122A4 18d04de2
	mov      sb, r0                   ; 021122A8 0090a0e1
	mvn      r6, #0                   ; 021122AC 0060e0e3
	cmp      sb, r6                   ; 021122B0 060059e1
	addeq    sp, sp, #0x18            ; 021122B4 18d08d02
	moveq    r0, r6                   ; 021122B8 0600a001
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 021122BC f087bd08
	bl       Sub_020AED78             ; 021122C0 ac72feeb
	mov      r5, r0                   ; 021122C4 0050a0e1
	mov      r0, #0x64                ; 021122C8 6400a0e3
	bl       RandRange                ; 021122CC c89bfdeb
	; ptr 0x0215C0AC
	ldr      r1, [pc, #0x11c]         ; 021122D0 1c119fe5
	mov      r2, #0                   ; 021122D4 0020a0e3
	mov      r3, r2                   ; 021122D8 0230a0e1
	add      r4, r1, r5               ; 021122DC 054081e0
.loc_021122E0:
	rsb      r1, r3, r3, lsl #3       ; 021122E0 831163e0
	ldrsb    r1, [r4, r1]             ; 021122E4 d11094e1
	add      r2, r2, r1               ; 021122E8 012082e0
	cmp      r0, r2                   ; 021122EC 020050e1
	blt      .loc_02112300            ; 021122F0 020000ba
	add      r3, r3, #1               ; 021122F4 013083e2
	cmp      r3, #4                   ; 021122F8 040053e3
	blt      .loc_021122E0            ; 021122FC f7ffffba
.loc_02112300:
	cmp      r3, #0                   ; 02112300 000053e3
	beq      .loc_0211231C            ; 02112304 0400000a
	cmp      r3, #1                   ; 02112308 010053e3
	beq      .loc_021123A8            ; 0211230C 2500000a
	cmp      r3, #2                   ; 02112310 020053e3
	beq      .loc_021123C4            ; 02112314 2a00000a
	b        .loc_021123E8            ; 02112318 320000ea
.loc_0211231C:
	mov      r8, #0                   ; 0211231C 0080a0e3
	mov      r7, r8                   ; 02112320 0870a0e1
	cmp      r5, #0                   ; 02112324 000055e3
	ble      .loc_02112364            ; 02112328 0d0000da
	add      sl, sp, #0               ; 0211232C 00a08de2
.loc_02112330:
	mov      r0, sb                   ; 02112330 0900a0e1
	mov      r1, r7                   ; 02112334 0710a0e1
	bl       Sub_020AEDD8             ; 02112338 a672feeb
	mov      r4, r0                   ; 0211233C 0040a0e1
	bl       ItemGetRecord            ; 02112340 6769feeb
	ldr      r0, [r0, #0xc]           ; 02112344 0c0090e5
	add      r7, r7, #1               ; 02112348 017087e2
	ldrsh    r0, [r0]                 ; 0211234C f000d0e1
	cmp      r0, #0                   ; 02112350 000050e3
	streq    r4, [sl, r8, lsl #2]     ; 02112354 08418a07
	addeq    r8, r8, #1               ; 02112358 01808802
	cmp      r7, r5                   ; 0211235C 050057e1
	blt      .loc_02112330            ; 02112360 f2ffffba
.loc_02112364:
	cmp      r8, #0                   ; 02112364 000058e3
	ble      .loc_021123E8            ; 02112368 1e0000da
	lsl      r0, r8, #0x10            ; 0211236C 0808a0e1
	lsr      r0, r0, #0x10            ; 02112370 2008a0e1
	bl       RandRange                ; 02112374 9e9bfdeb
	add      r1, sp, #0               ; 02112378 00108de2
	ldr      r5, [r1, r0, lsl #2]     ; 0211237C 005191e7
	mov      r0, r5                   ; 02112380 0500a0e1
	bl       ItemGetRecord            ; 02112384 5669feeb
	mov      r4, r0                   ; 02112388 0040a0e1
	mov      r0, #0x64                ; 0211238C 6400a0e3
	bl       RandRange                ; 02112390 979bfdeb
	ldr      r1, [r4, #0xc]           ; 02112394 0c1094e5
	ldrsb    r1, [r1, #4]             ; 02112398 d410d1e1
	cmp      r0, r1                   ; 0211239C 010050e1
	movlt    r6, r5                   ; 021123A0 0560a0b1
	b        .loc_021123E8            ; 021123A4 0f0000ea
.loc_021123A8:
	mov      r4, #0x64                ; 021123A8 6440a0e3
	mov      r0, r4                   ; 021123AC 0400a0e1
	bl       RandRange                ; 021123B0 8f9bfdeb
	cmp      r0, #0x46                ; 021123B4 460050e3
	addlt    r6, r4, #0xb5            ; 021123B8 b56084b2
	addge    r6, r4, #0xb6            ; 021123BC b66084a2
	b        .loc_021123E8            ; 021123C0 080000ea
.loc_021123C4:
	mov      r4, #0x64                ; 021123C4 6440a0e3
	mov      r0, r4                   ; 021123C8 0400a0e1
	bl       RandRange                ; 021123CC 889bfdeb
	cmp      r0, #0x3c                ; 021123D0 3c0050e3
	addlt    r6, r4, #0xb7            ; 021123D4 b76084b2
	blt      .loc_021123E8            ; 021123D8 020000ba
	mov      r6, #0x11c               ; 021123DC 476fa0e3
	cmp      r0, #0x5a                ; 021123E0 5a0050e3
	addge    r6, r4, #0xb9            ; 021123E4 b96084a2
.loc_021123E8:
	mov      r0, r6                   ; 021123E8 0600a0e1
	add      sp, sp, #0x18            ; 021123EC 18d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 021123F0 f087bde8
	.word    0x0215C0AC          ; 021123F4


Sub_021123F8::
; Contains a loop
; arm at 0x021123F8, 0xAC bytes
; calls: Sub_020AE97C, Sub_020AE948, DigimonFindByUid, RandRange
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 021123F8 f0412de9
	sub      sp, sp, #0x40            ; 021123FC 40d04de2
	mov      r7, r0                   ; 02112400 0070a0e1
	cmn      r7, #1                   ; 02112404 010077e3
	moveq    r0, #0                   ; 02112408 0000a003
	addeq    sp, sp, #0x40            ; 0211240C 40d08d02
	moveq    r1, r0                   ; 02112410 0010a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 02112414 f081bd08
	bl       Sub_020AE97C             ; 02112418 5771feeb
	mov      r5, r0                   ; 0211241C 0050a0e1
	mov      r6, #0                   ; 02112420 0060a0e3
	mov      r4, r6                   ; 02112424 0640a0e1
	cmp      r5, #0                   ; 02112428 000055e3
	ble      .loc_02112474            ; 0211242C 100000da
	add      r8, sp, #0               ; 02112430 00808de2
.loc_02112434:
	mov      r0, r7                   ; 02112434 0700a0e1
	mov      r1, r4                   ; 02112438 0410a0e1
	bl       Sub_020AE948             ; 0211243C 4171feeb
	bl       DigimonFindByUid         ; 02112440 996efeeb
	ldr      r1, [r0, #0x24]          ; 02112444 241090e5
	tst      r1, #0x15                ; 02112448 150011e3
	bne      .loc_02112468            ; 0211244C 0500001a
	add      r1, r6, #1               ; 02112450 011086e2
	add      r6, r8, r6, lsl #3       ; 02112454 866188e0
	ldm      r0, {r2, r3}             ; 02112458 0c0090e8
	lsl      r1, r1, #0x10            ; 0211245C 0118a0e1
	stm      r6, {r2, r3}             ; 02112460 0c0086e8
	lsr      r6, r1, #0x10            ; 02112464 2168a0e1
.loc_02112468:
	add      r4, r4, #1               ; 02112468 014084e2
	cmp      r4, r5                   ; 0211246C 050054e1
	blt      .loc_02112434            ; 02112470 efffffba
.loc_02112474:
	cmp      r6, #0                   ; 02112474 000056e3
	moveq    r0, #0                   ; 02112478 0000a003
	addeq    sp, sp, #0x40            ; 0211247C 40d08d02
	moveq    r1, r0                   ; 02112480 0010a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 02112484 f081bd08
	mov      r0, r6                   ; 02112488 0600a0e1
	bl       RandRange                ; 0211248C 589bfdeb
	add      r1, sp, #0               ; 02112490 00108de2
	add      r1, r1, r0, lsl #3       ; 02112494 801181e0
	ldm      r1, {r0, r1}             ; 02112498 030091e8
	add      sp, sp, #0x40            ; 0211249C 40d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 021124A0 f081bde8


Sub_021124A4::
; General logic (not yet identified)
; arm at 0x021124A4, 0xD4 bytes
; calls: FarmGetCount, Sub_021129E8, EventFlagTest
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 021124A4 10402de9
	mov      r4, r0                   ; 021124A8 0040a0e1
	ldr      r0, [r4, #0x1c]          ; 021124AC 1c0094e5
	tst      r0, #2                   ; 021124B0 020010e3
	ldrne    r1, [pc, #0xb4]          ; 021124B4 b4109f15
	bicne    r0, r0, #2               ; 021124B8 0200c013
	strne    r1, [r4, #0x24]          ; 021124BC 24108415
	strne    r0, [r4, #0x1c]          ; 021124C0 1c008415
	popne    {r4, pc}                 ; 021124C4 1080bd18
	tst      r0, #4                   ; 021124C8 040010e3
	beq      .loc_021124E8            ; 021124CC 0500000a
	orr      r0, r0, #1               ; 021124D0 010080e3
	ldr      r1, [pc, #0x98]          ; 021124D4 98109fe5
	bic      r0, r0, #4               ; 021124D8 0400c0e3
	str      r1, [r4, #0x24]          ; 021124DC 241084e5
	str      r0, [r4, #0x1c]          ; 021124E0 1c0084e5
	pop      {r4, pc}                 ; 021124E4 1080bde8
.loc_021124E8:
	tst      r0, #8                   ; 021124E8 080010e3
	beq      .loc_02112540            ; 021124EC 1300000a
	tst      r0, #1                   ; 021124F0 010010e3
	beq      .loc_02112530            ; 021124F4 0d00000a
	bl       FarmGetCount             ; 021124F8 c770feeb
	cmp      r0, #0                   ; 021124FC 000050e3
	ble      .loc_02112530            ; 02112500 0a0000da
	mov      r0, r4                   ; 02112504 0400a0e1
	bl       Sub_021129E8             ; 02112508 360100eb
	mov      r0, #0xbe                ; 0211250C be00a0e3
	bl       EventFlagTest            ; 02112510 f16afeeb
	cmp      r0, #0                   ; 02112514 000050e3
	movne    r0, #0x3e8               ; 02112518 fa0fa013
	moveq    r0, #0xc8                ; 0211251C c800a003
	str      r0, [r4, #0x24]          ; 02112520 240084e5
	ldr      r0, [r4, #0x1c]          ; 02112524 1c0094e5
	bic      r0, r0, #1               ; 02112528 0100c0e3
	str      r0, [r4, #0x1c]          ; 0211252C 1c0084e5
.loc_02112530:
	ldr      r0, [r4, #0x1c]          ; 02112530 1c0094e5
	bic      r0, r0, #8               ; 02112534 0800c0e3
	str      r0, [r4, #0x1c]          ; 02112538 1c0084e5
	pop      {r4, pc}                 ; 0211253C 1080bde8
.loc_02112540:
	tst      r0, #0x10                ; 02112540 100010e3
	bicne    r0, r0, #0x10            ; 02112544 1000c013
	movne    r1, #0x190               ; 02112548 191ea013
	strne    r1, [r4, #0x24]          ; 0211254C 24108415
	strne    r0, [r4, #0x1c]          ; 02112550 1c008415
	popne    {r4, pc}                 ; 02112554 1080bd18
	tst      r0, #0x20                ; 02112558 200010e3
	bicne    r0, r0, #0x20            ; 0211255C 2000c013
	movne    r1, #0x3e8               ; 02112560 fa1fa013
	strne    r1, [r4, #0x24]          ; 02112564 24108415
	strne    r0, [r4, #0x1c]          ; 02112568 1c008415
	pop      {r4, pc}                 ; 0211256C 1080bde8
	.word    0x00002710          ; 02112570
	.word    0x0000270F          ; 02112574


Sub_02112578::
; Leaf function (calls nothing)
; arm at 0x02112578, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02112578 14009fe5
	ldr      r1, [r0]                 ; 0211257C 001090e5
	cmp      r1, #0                   ; 02112580 000051e3
	ldrne    r0, [r1, #0x1c]          ; 02112584 1c009115
	orrne    r0, r0, #2               ; 02112588 02008013
	strne    r0, [r1, #0x1c]          ; 0211258C 1c008115
	bx       lr                       ; 02112590 1eff2fe1
	.word    0x0223BB9C          ; 02112594


ScriptSub_02112598::
; Leaf function (calls nothing)
; arm at 0x02112598, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02112598 14009fe5
	ldr      r1, [r0]                 ; 0211259C 001090e5
	cmp      r1, #0                   ; 021125A0 000051e3
	ldrne    r0, [r1, #0x1c]          ; 021125A4 1c009115
	orrne    r0, r0, #4               ; 021125A8 04008013
	strne    r0, [r1, #0x1c]          ; 021125AC 1c008115
	bx       lr                       ; 021125B0 1eff2fe1
	.word    0x0223BB9C          ; 021125B4


ScriptSub_021125B8::
; Leaf function (calls nothing)
; arm at 0x021125B8, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 021125B8 14009fe5
	ldr      r1, [r0]                 ; 021125BC 001090e5
	cmp      r1, #0                   ; 021125C0 000051e3
	ldrne    r0, [r1, #0x1c]          ; 021125C4 1c009115
	orrne    r0, r0, #8               ; 021125C8 08008013
	strne    r0, [r1, #0x1c]          ; 021125CC 1c008115
	bx       lr                       ; 021125D0 1eff2fe1
	.word    0x0223BB9C          ; 021125D4


Sub_021125D8::
; Contains a loop
; arm at 0x021125D8, 0x410 bytes
; calls: Sub_020AE8B8, ItemGetRecord, DigimonFindByUid, SpeciesGetInfo, Sub_020A5168, BitsAdd
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 021125D8 f8412de9
	sub      sp, sp, #4               ; 021125DC 04d04de2
	mov      r5, r3                   ; 021125E0 0350a0e1
	mov      r7, r1                   ; 021125E4 0170a0e1
	mov      r6, r2                   ; 021125E8 0260a0e1
	mvn      r8, #0                   ; 021125EC 0080e0e3
	mov      r4, #0                   ; 021125F0 0040a0e3
	bl       Sub_020AE8B8             ; 021125F4 af70feeb
	mov      r0, r5                   ; 021125F8 0500a0e1
	bl       ItemGetRecord            ; 021125FC b868feeb
	mov      r5, r0                   ; 02112600 0050a0e1
	mov      r0, r7                   ; 02112604 0700a0e1
	mov      r1, r6                   ; 02112608 0610a0e1
	bl       DigimonFindByUid         ; 0211260C 266efeeb
	mov      r6, r0                   ; 02112610 0060a0e1
	ldrsh    r0, [r6, #0xc]           ; 02112614 fc00d6e1
	bl       SpeciesGetInfo           ; 02112618 6e68feeb
	ldr      r1, [sp, #0x20]          ; 0211261C 20109de5
	cmp      r1, #2                   ; 02112620 020051e3
	ldreq    r1, [r5, #0xc]           ; 02112624 0c109505
	ldrsheq  r7, [r1, #0xc]           ; 02112628 fc70d101
	beq      .loc_02112640            ; 0211262C 0300000a
	cmp      r1, #1                   ; 02112630 010051e3
	ldreq    r1, [r5, #0xc]           ; 02112634 0c109505
	ldrsheq  r7, [r1, #0xa]           ; 02112638 fa70d101
	movne    r7, r4                   ; 0211263C 0470a011
.loc_02112640:
	ldr      r2, [r5, #0xc]           ; 02112640 0c2095e5
	ldrsb    r1, [r2, #8]             ; 02112644 d810d2e1
	ldrsh    r5, [r2, #0xe]           ; 02112648 fe50d2e1
	cmp      r1, #0x10                ; 0211264C 100051e3
	addls    pc, pc, r1, lsl #2       ; 02112650 01f18f90
	b        .loc_021129C8            ; 02112654 db0000ea
.loc_02112658:
	b        .loc_021129C8            ; 02112658 da0000ea
.loc_0211265C:
	b        .loc_0211269C            ; 0211265C 0e0000ea
.loc_02112660:
	b        .loc_02112708            ; 02112660 280000ea
.loc_02112664:
	b        .loc_0211276C            ; 02112664 400000ea
.loc_02112668:
	b        .loc_021127E4            ; 02112668 5d0000ea
.loc_0211266C:
	b        .loc_0211284C            ; 0211266C 760000ea
.loc_02112670:
	b        .loc_0211291C            ; 02112670 a90000ea
.loc_02112674:
	b        .loc_0211292C            ; 02112674 ac0000ea
.loc_02112678:
	b        .loc_0211293C            ; 02112678 af0000ea
.loc_0211267C:
	b        .loc_0211294C            ; 0211267C b20000ea
.loc_02112680:
	b        .loc_0211295C            ; 02112680 b50000ea
.loc_02112684:
	b        .loc_0211296C            ; 02112684 b80000ea
.loc_02112688:
	b        .loc_0211297C            ; 02112688 bb0000ea
.loc_0211268C:
	b        .loc_0211298C            ; 0211268C be0000ea
.loc_02112690:
	b        .loc_0211299C            ; 02112690 c10000ea
.loc_02112694:
	b        .loc_021128B4            ; 02112694 860000ea
.loc_02112698:
	b        .loc_021129C0            ; 02112698 c80000ea
.loc_0211269C:
	str      r4, [sp]                 ; 0211269C 00408de5
	ldrsh    r1, [r6, #0x2a]          ; 021126A0 fa12d6e1
	cmp      r5, r8                   ; 021126A4 080055e1
	mov      r0, #6                   ; 021126A8 0600a0e3
	mov      r3, #4                   ; 021126AC 0430a0e3
	asr      r2, r1, #0x1f            ; 021126B0 c12fa0e1
	ldreq    r5, [pc, #0x324]         ; 021126B4 24539f05
	bl       Sub_020A5168             ; 021126B8 aa4afeeb
	ldrsh    r1, [r6, #0x2a]          ; 021126BC fa12d6e1
	cmp      r1, r5                   ; 021126C0 050051e1
	bge      .loc_021126F4            ; 021126C4 0a0000aa
	lsl      r0, r7, #0x10            ; 021126C8 0708a0e1
	add      r0, r1, r0, asr #16      ; 021126CC 400881e0
	strh     r0, [r6, #0x2a]          ; 021126D0 ba02c6e1
	ldrsh    r2, [r6, #0x2a]          ; 021126D4 fa22d6e1
	lsl      r0, r5, #0x10            ; 021126D8 0508a0e1
	asr      r1, r0, #0x10            ; 021126DC 4018a0e1
	cmp      r2, r0, asr #16          ; 021126E0 400852e1
	strhgt   r1, [r6, #0x2a]          ; 021126E4 ba12c6c1
	bgt      .loc_021126F4            ; 021126E8 010000ca
	cmp      r2, #0                   ; 021126EC 000052e3
	strhlt   r4, [r6, #0x2a]          ; 021126F0 ba42c6b1
.loc_021126F4:
	str      r4, [sp]                 ; 021126F4 00408de5
	ldrsh    r1, [r6, #0x2a]          ; 021126F8 fa12d6e1
.loc_021126FC:
	mov      r0, #7                   ; 021126FC 0700a0e3
	mov      r3, #4                   ; 02112700 0430a0e3
	b        .loc_021127D8            ; 02112704 330000ea
.loc_02112708:
	str      r4, [sp]                 ; 02112708 00408de5
	ldrsh    r1, [r6, #0x2e]          ; 0211270C fe12d6e1
	cmp      r5, r8                   ; 02112710 080055e1
	mov      r0, #6                   ; 02112714 0600a0e3
	mov      r3, #4                   ; 02112718 0430a0e3
	asr      r2, r1, #0x1f            ; 0211271C c12fa0e1
	ldreq    r5, [pc, #0x2b8]         ; 02112720 b8529f05
	bl       Sub_020A5168             ; 02112724 8f4afeeb
	ldrsh    r1, [r6, #0x2e]          ; 02112728 fe12d6e1
	cmp      r1, r5                   ; 0211272C 050051e1
	bge      .loc_02112760            ; 02112730 0a0000aa
	lsl      r0, r7, #0x10            ; 02112734 0708a0e1
	add      r0, r1, r0, asr #16      ; 02112738 400881e0
	strh     r0, [r6, #0x2e]          ; 0211273C be02c6e1
	ldrsh    r2, [r6, #0x2e]          ; 02112740 fe22d6e1
	lsl      r0, r5, #0x10            ; 02112744 0508a0e1
	asr      r1, r0, #0x10            ; 02112748 4018a0e1
	cmp      r2, r0, asr #16          ; 0211274C 400852e1
	strhgt   r1, [r6, #0x2e]          ; 02112750 be12c6c1
	bgt      .loc_02112760            ; 02112754 010000ca
	cmp      r2, #0                   ; 02112758 000052e3
	strhlt   r4, [r6, #0x2e]          ; 0211275C be42c6b1
.loc_02112760:
	str      r4, [sp]                 ; 02112760 00408de5
	ldrsh    r1, [r6, #0x2e]          ; 02112764 fe12d6e1
	b        .loc_021126FC            ; 02112768 e3ffffea
.loc_0211276C:
	str      r4, [sp]                 ; 0211276C 00408de5
	ldrsh    r1, [r6, #0x30]          ; 02112770 f013d6e1
	cmp      r5, r8                   ; 02112774 080055e1
	mov      r0, #6                   ; 02112778 0600a0e3
	mov      r3, #3                   ; 0211277C 0330a0e3
	asr      r2, r1, #0x1f            ; 02112780 c12fa0e1
	addeq    r5, r8, #0x3e8           ; 02112784 fa5f8802
	bl       Sub_020A5168             ; 02112788 764afeeb
	ldrsh    r1, [r6, #0x30]          ; 0211278C f013d6e1
	cmp      r1, r5                   ; 02112790 050051e1
	bge      .loc_021127C8            ; 02112794 0b0000aa
	lsl      r0, r7, #0x10            ; 02112798 0708a0e1
	add      r0, r1, r0, asr #16      ; 0211279C 400881e0
	strh     r0, [r6, #0x30]          ; 021127A0 b003c6e1
	ldrsh    r2, [r6, #0x30]          ; 021127A4 f023d6e1
	lsl      r0, r5, #0x10            ; 021127A8 0508a0e1
	asr      r1, r0, #0x10            ; 021127AC 4018a0e1
	cmp      r2, r0, asr #16          ; 021127B0 400852e1
	strhgt   r1, [r6, #0x30]          ; 021127B4 b013c6c1
	bgt      .loc_021127C8            ; 021127B8 020000ca
	cmp      r2, #1                   ; 021127BC 010052e3
	movlt    r0, #1                   ; 021127C0 0100a0b3
	strhlt   r0, [r6, #0x30]          ; 021127C4 b003c6b1
.loc_021127C8:
	str      r4, [sp]                 ; 021127C8 00408de5
	ldrsh    r1, [r6, #0x30]          ; 021127CC f013d6e1
.loc_021127D0:
	mov      r0, #7                   ; 021127D0 0700a0e3
	mov      r3, #3                   ; 021127D4 0330a0e3
.loc_021127D8:
	asr      r2, r1, #0x1f            ; 021127D8 c12fa0e1
	bl       Sub_020A5168             ; 021127DC 614afeeb
	b        .loc_021129C8            ; 021127E0 780000ea
.loc_021127E4:
	str      r4, [sp]                 ; 021127E4 00408de5
	ldrsh    r1, [r6, #0x32]          ; 021127E8 f213d6e1
	cmp      r5, r8                   ; 021127EC 080055e1
	mov      r0, #6                   ; 021127F0 0600a0e3
	mov      r3, #3                   ; 021127F4 0330a0e3
	asr      r2, r1, #0x1f            ; 021127F8 c12fa0e1
	addeq    r5, r8, #0x3e8           ; 021127FC fa5f8802
	bl       Sub_020A5168             ; 02112800 584afeeb
	ldrsh    r1, [r6, #0x32]          ; 02112804 f213d6e1
	cmp      r1, r5                   ; 02112808 050051e1
	bge      .loc_02112840            ; 0211280C 0b0000aa
	lsl      r0, r7, #0x10            ; 02112810 0708a0e1
	add      r0, r1, r0, asr #16      ; 02112814 400881e0
	strh     r0, [r6, #0x32]          ; 02112818 b203c6e1
	ldrsh    r2, [r6, #0x32]          ; 0211281C f223d6e1
	lsl      r0, r5, #0x10            ; 02112820 0508a0e1
	asr      r1, r0, #0x10            ; 02112824 4018a0e1
	cmp      r2, r0, asr #16          ; 02112828 400852e1
	strhgt   r1, [r6, #0x32]          ; 0211282C b213c6c1
	bgt      .loc_02112840            ; 02112830 020000ca
	cmp      r2, #1                   ; 02112834 010052e3
	movlt    r0, #1                   ; 02112838 0100a0b3
	strhlt   r0, [r6, #0x32]          ; 0211283C b203c6b1
.loc_02112840:
	str      r4, [sp]                 ; 02112840 00408de5
	ldrsh    r1, [r6, #0x32]          ; 02112844 f213d6e1
	b        .loc_021127D0            ; 02112848 e0ffffea
.loc_0211284C:
	str      r4, [sp]                 ; 0211284C 00408de5
	ldrsh    r1, [r6, #0x34]          ; 02112850 f413d6e1
	cmp      r5, r8                   ; 02112854 080055e1
	mov      r0, #6                   ; 02112858 0600a0e3
	mov      r3, #3                   ; 0211285C 0330a0e3
	asr      r2, r1, #0x1f            ; 02112860 c12fa0e1
	addeq    r5, r8, #0x3e8           ; 02112864 fa5f8802
	bl       Sub_020A5168             ; 02112868 3e4afeeb
	ldrsh    r1, [r6, #0x34]          ; 0211286C f413d6e1
	cmp      r1, r5                   ; 02112870 050051e1
	bge      .loc_021128A8            ; 02112874 0b0000aa
	lsl      r0, r7, #0x10            ; 02112878 0708a0e1
	add      r0, r1, r0, asr #16      ; 0211287C 400881e0
	strh     r0, [r6, #0x34]          ; 02112880 b403c6e1
	ldrsh    r2, [r6, #0x34]          ; 02112884 f423d6e1
	lsl      r0, r5, #0x10            ; 02112888 0508a0e1
	asr      r1, r0, #0x10            ; 0211288C 4018a0e1
	cmp      r2, r0, asr #16          ; 02112890 400852e1
	strhgt   r1, [r6, #0x34]          ; 02112894 b413c6c1
	bgt      .loc_021128A8            ; 02112898 020000ca
	cmp      r2, #1                   ; 0211289C 010052e3
	movlt    r0, #1                   ; 021128A0 0100a0b3
	strhlt   r0, [r6, #0x34]          ; 021128A4 b403c6b1
.loc_021128A8:
	str      r4, [sp]                 ; 021128A8 00408de5
	ldrsh    r1, [r6, #0x34]          ; 021128AC f413d6e1
	b        .loc_021127D0            ; 021128B0 c6ffffea
.loc_021128B4:
	str      r4, [sp]                 ; 021128B4 00408de5
	ldrsb    r1, [r6, #0x3a]          ; 021128B8 da13d6e1
	cmp      r5, r8                   ; 021128BC 080055e1
	mov      r0, #6                   ; 021128C0 0600a0e3
	mov      r3, #3                   ; 021128C4 0330a0e3
	asr      r2, r1, #0x1f            ; 021128C8 c12fa0e1
	moveq    r5, #0x64                ; 021128CC 6450a003
	bl       Sub_020A5168             ; 021128D0 244afeeb
	ldrsb    r1, [r6, #0x3a]          ; 021128D4 da13d6e1
	cmp      r1, r5                   ; 021128D8 050051e1
	bge      .loc_02112910            ; 021128DC 0b0000aa
	lsl      r0, r7, #0x18            ; 021128E0 070ca0e1
	add      r0, r1, r0, asr #24      ; 021128E4 400c81e0
	strb     r0, [r6, #0x3a]          ; 021128E8 3a00c6e5
	ldrsb    r2, [r6, #0x3a]          ; 021128EC da23d6e1
	lsl      r0, r5, #0x18            ; 021128F0 050ca0e1
	asr      r1, r0, #0x18            ; 021128F4 401ca0e1
	cmp      r2, r0, asr #24          ; 021128F8 400c52e1
	strbgt   r1, [r6, #0x3a]          ; 021128FC 3a10c6c5
	bgt      .loc_02112910            ; 02112900 020000ca
	cmp      r2, #1                   ; 02112904 010052e3
	movlt    r0, #1                   ; 02112908 0100a0b3
	strblt   r0, [r6, #0x3a]          ; 0211290C 3a00c6b5
.loc_02112910:
	str      r4, [sp]                 ; 02112910 00408de5
	ldrsb    r1, [r6, #0x3a]          ; 02112914 da13d6e1
	b        .loc_021127D0            ; 02112918 acffffea
.loc_0211291C:
	ldr      r0, [r0]                 ; 0211291C 000090e5
	ldrsb    r0, [r0, #3]             ; 02112920 d300d0e1
	cmp      r0, #0                   ; 02112924 000050e3
	b        .loc_021129A8            ; 02112928 1e0000ea
.loc_0211292C:
	ldr      r0, [r0]                 ; 0211292C 000090e5
	ldrsb    r0, [r0, #3]             ; 02112930 d300d0e1
	cmp      r0, #1                   ; 02112934 010050e3
	b        .loc_021129A8            ; 02112938 1a0000ea
.loc_0211293C:
	ldr      r0, [r0]                 ; 0211293C 000090e5
	ldrsb    r0, [r0, #3]             ; 02112940 d300d0e1
	cmp      r0, #2                   ; 02112944 020050e3
	b        .loc_021129A8            ; 02112948 160000ea
.loc_0211294C:
	ldr      r0, [r0]                 ; 0211294C 000090e5
	ldrsb    r0, [r0, #3]             ; 02112950 d300d0e1
	cmp      r0, #3                   ; 02112954 030050e3
	b        .loc_021129A8            ; 02112958 120000ea
.loc_0211295C:
	ldr      r0, [r0]                 ; 0211295C 000090e5
	ldrsb    r0, [r0, #3]             ; 02112960 d300d0e1
	cmp      r0, #4                   ; 02112964 040050e3
	b        .loc_021129A8            ; 02112968 0e0000ea
.loc_0211296C:
	ldr      r0, [r0]                 ; 0211296C 000090e5
	ldrsb    r0, [r0, #3]             ; 02112970 d300d0e1
	cmp      r0, #5                   ; 02112974 050050e3
	b        .loc_021129A8            ; 02112978 0a0000ea
.loc_0211297C:
	ldr      r0, [r0]                 ; 0211297C 000090e5
	ldrsb    r0, [r0, #3]             ; 02112980 d300d0e1
	cmp      r0, #6                   ; 02112984 060050e3
	b        .loc_021129A8            ; 02112988 060000ea
.loc_0211298C:
	ldr      r0, [r0]                 ; 0211298C 000090e5
	ldrsb    r0, [r0, #3]             ; 02112990 d300d0e1
	cmp      r0, #7                   ; 02112994 070050e3
	b        .loc_021129A8            ; 02112998 020000ea
.loc_0211299C:
	ldr      r0, [r0]                 ; 0211299C 000090e5
	ldrsb    r0, [r0, #3]             ; 021129A0 d300d0e1
	cmp      r0, #8                   ; 021129A4 080050e3
.loc_021129A8:
	ldrh     r1, [r6, #0x44]          ; 021129A8 b414d6e1
	lsleq    r7, r7, #1               ; 021129AC 8770a001
	lsl      r0, r7, #0x10            ; 021129B0 0708a0e1
	add      r0, r1, r0, lsr #16      ; 021129B4 200881e0
	strh     r0, [r6, #0x44]          ; 021129B8 b404c6e1
	b        .loc_021129C8            ; 021129BC 010000ea
.loc_021129C0:
	mov      r0, r7                   ; 021129C0 0700a0e1
	bl       BitsAdd                  ; 021129C4 9c6bfeeb
.loc_021129C8:
	ldrh     r1, [r6, #0x44]          ; 021129C8 b414d6e1
	ldr      r0, [pc, #0x10]          ; 021129CC 10009fe5
	cmp      r1, r0                   ; 021129D0 000051e1
	strhhi   r0, [r6, #0x44]          ; 021129D4 b404c681
	add      sp, sp, #4               ; 021129D8 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 021129DC f881bde8
	.word    0x0000270F          ; 021129E0
	.word    0x00007530          ; 021129E4


Sub_021129E8::
; General logic (not yet identified)
; arm at 0x021129E8, 0x50 bytes
; calls: Sub_02113FA8, Sub_020AF030, Sub_02114604, Sub_020AEFF0, Sub_02112B68, EventFlagSet
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 021129E8 10402de9
	mov      r4, r0                   ; 021129EC 0040a0e1
	bl       Sub_02113FA8             ; 021129F0 6c0500eb
	cmp      r0, #0                   ; 021129F4 000050e3
	popeq    {r4, pc}                 ; 021129F8 1080bd08
	bl       Sub_020AF030             ; 021129FC 8b71feeb
	cmp      r0, #0                   ; 02112A00 000050e3
	moveq    r0, #0xc8                ; 02112A04 c800a003
	streq    r0, [r4, #0x24]          ; 02112A08 24008405
	popeq    {r4, pc}                 ; 02112A0C 1080bd08
	mov      r0, #1                   ; 02112A10 0100a0e3
	bl       Sub_02114604             ; 02112A14 fa0600eb
	bl       Sub_020AEFF0             ; 02112A18 7471feeb
	bl       Sub_02112B68             ; 02112A1C 510000eb
	mov      r0, #0xbe                ; 02112A20 be00a0e3
	bl       EventFlagSet             ; 02112A24 8c69feeb
	ldr      r0, [r4, #0x1c]          ; 02112A28 1c0094e5
	orr      r0, r0, #0x20            ; 02112A2C 200080e3
	str      r0, [r4, #0x1c]          ; 02112A30 1c0084e5
	pop      {r4, pc}                 ; 02112A34 1080bde8


Sub_02112A38::
; Contains a loop
; arm at 0x02112A38, 0x6C bytes
; calls: FarmGetCount, Sub_020AE8B8, Sub_020ADE28, Sub_020AEB0C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02112A38 38402de9
	bl       FarmGetCount             ; 02112A3C 766ffeeb
	mov      r5, r0                   ; 02112A40 0050a0e1
	cmp      r5, #0                   ; 02112A44 000055e3
	mov      r4, #0                   ; 02112A48 0040a0e3
	ble      .loc_02112A70            ; 02112A4C 070000da
.loc_02112A50:
	mov      r0, r4                   ; 02112A50 0400a0e1
	bl       Sub_020AE8B8             ; 02112A54 976ffeeb
	ldr      r1, [r0]                 ; 02112A58 001090e5
	add      r4, r4, #1               ; 02112A5C 014084e2
	bic      r1, r1, #4               ; 02112A60 0410c1e3
	str      r1, [r0]                 ; 02112A64 001080e5
	cmp      r4, r5                   ; 02112A68 050054e1
	blt      .loc_02112A50            ; 02112A6C f7ffffba
.loc_02112A70:
	mov      r5, #0                   ; 02112A70 0050a0e3
	mov      r4, #0xc                 ; 02112A74 0c40a0e3
.loc_02112A78:
	mov      r0, r5                   ; 02112A78 0500a0e1
	bl       Sub_020ADE28             ; 02112A7C e96cfeeb
	cmp      r1, #0                   ; 02112A80 000051e3
	cmpeq    r0, #0                   ; 02112A84 00005003
	beq      .loc_02112A94            ; 02112A88 0100000a
	mov      r2, r4                   ; 02112A8C 0420a0e1
	bl       Sub_020AEB0C             ; 02112A90 1d70feeb
.loc_02112A94:
	add      r5, r5, #1               ; 02112A94 015085e2
	cmp      r5, #0x28                ; 02112A98 280055e3
	blt      .loc_02112A78            ; 02112A9C f5ffffba
	pop      {r3, r4, r5, pc}         ; 02112AA0 3880bde8


DigireportSub_02112AA4::
; Contains a loop
; arm at 0x02112AA4, 0xC4 bytes
; calls: FarmGetCount, Sub_020AE948, DigimonFindByUid, DigimonAddFriendshipByUid, Sub_020AEC80
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02112AA4 f0472de9
	bl       FarmGetCount             ; 02112AA8 5b6ffeeb
	mov      r8, r0                   ; 02112AAC 0080a0e1
	cmp      r8, #0                   ; 02112AB0 000058e3
	mov      r6, #0                   ; 02112AB4 0060a0e3
	ble      .loc_02112B20            ; 02112AB8 180000da
	mov      sl, #5                   ; 02112ABC 05a0a0e3
	mov      r5, r6                   ; 02112AC0 0650a0e1
.loc_02112AC4:
	mov      r7, r5                   ; 02112AC4 0570a0e1
.loc_02112AC8:
	mov      r0, r6                   ; 02112AC8 0600a0e1
	mov      r1, r7                   ; 02112ACC 0710a0e1
	bl       Sub_020AE948             ; 02112AD0 9c6ffeeb
	mov      sb, r1                   ; 02112AD4 0190a0e1
	mov      r4, r0                   ; 02112AD8 0040a0e1
	cmp      sb, #0                   ; 02112ADC 000059e3
	cmpeq    r4, #0                   ; 02112AE0 00005403
	beq      .loc_02112B08            ; 02112AE4 0700000a
	bl       DigimonFindByUid         ; 02112AE8 ef6cfeeb
	ldr      r0, [r0, #0x24]          ; 02112AEC 240090e5
	tst      r0, #5                   ; 02112AF0 050010e3
	bne      .loc_02112B08            ; 02112AF4 0300001a
	mov      r0, r4                   ; 02112AF8 0400a0e1
	mov      r1, sb                   ; 02112AFC 0910a0e1
	mov      r2, sl                   ; 02112B00 0a20a0e1
	bl       DigimonAddFriendshipByUid ; 02112B04 b16dfeeb
.loc_02112B08:
	add      r7, r7, #1               ; 02112B08 017087e2
	cmp      r7, #8                   ; 02112B0C 080057e3
	blt      .loc_02112AC8            ; 02112B10 ecffffba
	add      r6, r6, #1               ; 02112B14 016086e2
	cmp      r6, r8                   ; 02112B18 080056e1
	blt      .loc_02112AC4            ; 02112B1C e8ffffba
.loc_02112B20:
	mov      r6, #0                   ; 02112B20 0060a0e3
	mov      r4, #5                   ; 02112B24 0540a0e3
.loc_02112B28:
	mov      r0, r6                   ; 02112B28 0600a0e1
	bl       Sub_020AEC80             ; 02112B2C 5370feeb
	mov      r7, r1                   ; 02112B30 0170a0e1
	mov      r5, r0                   ; 02112B34 0050a0e1
	cmp      r7, #0                   ; 02112B38 000057e3
	cmpeq    r5, #0                   ; 02112B3C 00005503
	beq      .loc_02112B58            ; 02112B40 0400000a
	bl       DigimonFindByUid         ; 02112B44 d86cfeeb
	mov      r0, r5                   ; 02112B48 0500a0e1
	mov      r1, r7                   ; 02112B4C 0710a0e1
	mov      r2, r4                   ; 02112B50 0420a0e1
	bl       DigimonAddFriendshipByUid ; 02112B54 9d6dfeeb
.loc_02112B58:
	add      r6, r6, #1               ; 02112B58 016086e2
	cmp      r6, #8                   ; 02112B5C 080056e3
	blt      .loc_02112B28            ; 02112B60 f0ffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02112B64 f087bde8


Sub_02112B68::
; Contains a loop
; arm at 0x02112B68, 0x3C bytes
; calls: Sub_02112A38, SaveDigimonGet
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02112B68 38402de9
	bl       Sub_02112A38             ; 02112B6C b1ffffeb
	mov      r5, #0                   ; 02112B70 0050a0e3
	mov      r4, #5                   ; 02112B74 0540a0e3
.loc_02112B78:
	mov      r0, r5                   ; 02112B78 0500a0e1
	bl       SaveDigimonGet           ; 02112B7C b86cfeeb
	ldr      r1, [r0, #4]             ; 02112B80 041090e5
	ldr      r2, [r0]                 ; 02112B84 002090e5
	cmp      r1, #0                   ; 02112B88 000051e3
	cmpeq    r2, #0                   ; 02112B8C 00005203
	add      r5, r5, #1               ; 02112B90 015085e2
	strbne   r4, [r0, #0x3b]          ; 02112B94 3b40c015
	cmp      r5, #0x28                ; 02112B98 280055e3
	blt      .loc_02112B78            ; 02112B9C f5ffffba
	pop      {r3, r4, r5, pc}         ; 02112BA0 3880bde8


FieldScreenOpen::
; General logic (not yet identified)
; arm at 0x02112BA4, 0x64 bytes
; calls: TaskCreate
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02112BA4 70402de9
	ldr      r4, [pc, #0x4c]          ; 02112BA8 4c409fe5
	mov      r6, r0                   ; 02112BAC 0060a0e1
	ldr      r0, [r4, #4]             ; 02112BB0 040094e5
	mov      r5, r1                   ; 02112BB4 0150a0e1
	cmp      r0, #0                   ; 02112BB8 000050e3
	popne    {r4, r5, r6, pc}         ; 02112BBC 7080bd18
	; func pointer
	ldr      r0, [pc, #0x38]          ; 02112BC0 38009fe5
	mov      r1, #0x204               ; 02112BC4 811fa0e3
	bl       TaskCreate               ; 02112BC8 1799fdeb
	; func pointer
	ldr      r1, [pc, #0x30]          ; 02112BCC 30109fe5
	mov      r2, #0                   ; 02112BD0 0020a0e3
	str      r1, [r0, #0x10]          ; 02112BD4 101080e5
	str      r2, [r0, #0x20]          ; 02112BD8 202080e5
	sub      r1, r2, #1               ; 02112BDC 011042e2
	str      r1, [r0, #0x24]          ; 02112BE0 241080e5
	str      r5, [r0, #0x1c]          ; 02112BE4 1c5080e5
	str      r2, [r0, #0x28]          ; 02112BE8 282080e5
	str      r6, [r0, #0x2c]          ; 02112BEC 2c6080e5
	str      r0, [r4, #4]             ; 02112BF0 040084e5
	str      r2, [r4]                 ; 02112BF4 002084e5
	pop      {r4, r5, r6, pc}         ; 02112BF8 7080bde8
	.word    0x0223BBA0          ; 02112BFC
	; func pointer -> Sub_02112C08
	.word    0x02112C08          ; 02112C00
	; func pointer -> Sub_0211330C
	.word    0x0211330C          ; 02112C04


Sub_02112C08::
; General logic (not yet identified)
; arm at 0x02112C08, 0x338 bytes
; calls: TaskGetCurrent, Sub_021131D8, ScreenEffectStart, ScreenEffectIsIdle, Sub_0207FE74, Thunk_02113FD8, FieldScreenShowPanel, Sub_021137A4 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02112C08 70402de9
	mov      r5, #0                   ; 02112C0C 0050a0e3
	mov      r6, #1                   ; 02112C10 0160a0e3
	bl       TaskGetCurrent           ; 02112C14 4999fdeb
	mov      r4, r0                   ; 02112C18 0040a0e1
	ldr      r0, [r4, #0x28]          ; 02112C1C 280094e5
	cmp      r0, #0                   ; 02112C20 000050e3
	subne    r0, r0, #1               ; 02112C24 01004012
	strne    r0, [r4, #0x28]          ; 02112C28 28008415
	popne    {r4, r5, r6, pc}         ; 02112C2C 7080bd18
	ldr      r1, [r4, #0x24]          ; 02112C30 241094e5
	mvn      r0, #0                   ; 02112C34 0000e0e3
	cmp      r1, r0                   ; 02112C38 000051e1
	strne    r1, [r4, #0x20]          ; 02112C3C 20108415
	strne    r0, [r4, #0x24]          ; 02112C40 24008415
	ldr      r2, [r4, #0x20]          ; 02112C44 202094e5
	cmp      r2, #0x190               ; 02112C48 190e52e3
	bgt      .loc_02112C80            ; 02112C4C 0b0000ca
	bge      .loc_02112E48            ; 02112C50 7c0000aa
	cmp      r2, #1                   ; 02112C54 010052e3
	bgt      .loc_02112C74            ; 02112C58 050000ca
	cmp      r2, #0                   ; 02112C5C 000052e3
	poplt    {r4, r5, r6, pc}         ; 02112C60 7080bdb8
	beq      .loc_02112CC0            ; 02112C64 1500000a
	cmp      r2, #1                   ; 02112C68 010052e3
	beq      .loc_02112D00            ; 02112C6C 2300000a
	pop      {r4, r5, r6, pc}         ; 02112C70 7080bde8
.loc_02112C74:
	cmp      r2, #0xc8                ; 02112C74 c80052e3
	beq      .loc_02112D38            ; 02112C78 2e00000a
	pop      {r4, r5, r6, pc}         ; 02112C7C 7080bde8
.loc_02112C80:
	ldr      r1, [pc, #0x2b4]         ; 02112C80 b4129fe5
	cmp      r2, r1                   ; 02112C84 010052e1
	bgt      .loc_02112C94            ; 02112C88 010000ca
	beq      .loc_02112EA4            ; 02112C8C 8400000a
	pop      {r4, r5, r6, pc}         ; 02112C90 7080bde8
.loc_02112C94:
	add      r0, r1, #2               ; 02112C94 020081e2
	cmp      r2, r0                   ; 02112C98 000052e1
	popgt    {r4, r5, r6, pc}         ; 02112C9C 7080bdc8
	add      r0, r1, #1               ; 02112CA0 010081e2
	cmp      r2, r0                   ; 02112CA4 000052e1
	poplt    {r4, r5, r6, pc}         ; 02112CA8 7080bdb8
	beq      .loc_02112EDC            ; 02112CAC 8a00000a
	add      r0, r1, #2               ; 02112CB0 020081e2
	cmp      r2, r0                   ; 02112CB4 000052e1
	beq      .loc_02112F20            ; 02112CB8 9800000a
	pop      {r4, r5, r6, pc}         ; 02112CBC 7080bde8
.loc_02112CC0:
	mov      r0, r4                   ; 02112CC0 0400a0e1
	bl       Sub_021131D8             ; 02112CC4 430100eb
	ldr      r0, [r4, #0x1c]          ; 02112CC8 1c0094e5
	mov      r1, #0                   ; 02112CCC 0010a0e3
	tst      r0, #1                   ; 02112CD0 010010e3
	mov      r0, #1                   ; 02112CD4 0100a0e3
	mov      r3, #0xa                 ; 02112CD8 0a30a0e3
	beq      .loc_02112CE8            ; 02112CDC 0100000a
	mov      r2, r0                   ; 02112CE0 0020a0e1
	b        .loc_02112CEC            ; 02112CE4 000000ea
.loc_02112CE8:
	mov      r2, r1                   ; 02112CE8 0120a0e1
.loc_02112CEC:
	bl       ScreenEffectStart        ; 02112CEC be9afdeb
	ldr      r0, [r4, #0x20]          ; 02112CF0 200094e5
	add      r0, r0, #1               ; 02112CF4 010080e2
	str      r0, [r4, #0x24]          ; 02112CF8 240084e5
	pop      {r4, r5, r6, pc}         ; 02112CFC 7080bde8
.loc_02112D00:
	mov      r0, r6                   ; 02112D00 0600a0e1
	bl       ScreenEffectIsIdle       ; 02112D04 059bfdeb
	cmp      r0, #0                   ; 02112D08 000050e3
	popeq    {r4, r5, r6, pc}         ; 02112D0C 7080bd08
	mov      r0, r6                   ; 02112D10 0600a0e1
	mov      r1, #2                   ; 02112D14 0210a0e3
	mov      r2, #0x23                ; 02112D18 2320a0e3
	bl       Sub_0207FE74             ; 02112D1C 54b4fdeb
	ldr      r1, [r4, #0x1c]          ; 02112D20 1c1094e5
	mov      r0, #0xc8                ; 02112D24 c800a0e3
	bic      r1, r1, #1               ; 02112D28 0110c1e3
	str      r1, [r4, #0x1c]          ; 02112D2C 1c1084e5
	str      r0, [r4, #0x24]          ; 02112D30 240084e5
	pop      {r4, r5, r6, pc}         ; 02112D34 7080bde8
.loc_02112D38:
	ldr      r0, [r4, #0x1c]          ; 02112D38 1c0094e5
	tst      r0, #0x80000             ; 02112D3C 020710e3
	beq      .loc_02112D5C            ; 02112D40 0500000a
	bic      r0, r0, #0x80000         ; 02112D44 0207c0e3
	orr      r0, r0, #0x100000        ; 02112D48 010680e3
	str      r0, [r4, #0x1c]          ; 02112D4C 1c0084e5
	mov      r0, #0x190               ; 02112D50 190ea0e3
	str      r0, [r4, #0x24]          ; 02112D54 240084e5
	pop      {r4, r5, r6, pc}         ; 02112D58 7080bde8
.loc_02112D5C:
	tst      r0, #0x40000000          ; 02112D5C 010110e3
	beq      .loc_02112D94            ; 02112D60 0b00000a
	bl       Thunk_02113FD8           ; 02112D64 9b0400eb
	cmp      r0, #0                   ; 02112D68 000050e3
	ldrne    r0, [r4, #0x1c]          ; 02112D6C 1c009415
	orrne    r0, r0, #0x80000         ; 02112D70 02078013
	strne    r0, [r4, #0x1c]          ; 02112D74 1c008415
	popne    {r4, r5, r6, pc}         ; 02112D78 7080bd18
	ldr      r1, [r4, #0x1c]          ; 02112D7C 1c1094e5
	ldr      r0, [pc, #0x1b4]         ; 02112D80 b4019fe5
	bic      r1, r1, #0x40000000      ; 02112D84 0111c1e3
	str      r1, [r4, #0x1c]          ; 02112D88 1c1084e5
	str      r0, [r4, #0x24]          ; 02112D8C 240084e5
	pop      {r4, r5, r6, pc}         ; 02112D90 7080bde8
.loc_02112D94:
	tst      r0, #0x4000000           ; 02112D94 010310e3
	beq      .loc_02112DB4            ; 02112D98 0500000a
	mov      r0, #1                   ; 02112D9C 0100a0e3
	bl       FieldScreenShowPanel     ; 02112DA0 1e0400eb
	ldr      r0, [r4, #0x1c]          ; 02112DA4 1c0094e5
	bic      r0, r0, #0x4000000       ; 02112DA8 0103c0e3
	str      r0, [r4, #0x1c]          ; 02112DAC 1c0084e5
	pop      {r4, r5, r6, pc}         ; 02112DB0 7080bde8
.loc_02112DB4:
	tst      r0, #0x8000000           ; 02112DB4 020310e3
	beq      .loc_02112DD4            ; 02112DB8 0500000a
	mov      r0, #0                   ; 02112DBC 0000a0e3
	bl       FieldScreenShowPanel     ; 02112DC0 160400eb
	ldr      r0, [r4, #0x1c]          ; 02112DC4 1c0094e5
	bic      r0, r0, #0x8000000       ; 02112DC8 0203c0e3
	str      r0, [r4, #0x1c]          ; 02112DCC 1c0084e5
	pop      {r4, r5, r6, pc}         ; 02112DD0 7080bde8
.loc_02112DD4:
	tst      r0, #0x800000            ; 02112DD4 020510e3
	beq      .loc_02112E10            ; 02112DD8 0c00000a
	ldr      r1, [r4, #0x2c]          ; 02112DDC 2c1094e5
	ldr      r3, [r4, #0x8c]          ; 02112DE0 8c3094e5
	mov      r0, #1                   ; 02112DE4 0100a0e3
	mov      r2, #0x30                ; 02112DE8 3020a0e3
	bl       Sub_021137A4             ; 02112DEC 6c0200eb
	ldr      r0, [r4, #0x1c]          ; 02112DF0 1c0094e5
	bic      r0, r0, #0x2800000       ; 02112DF4 0a05c0e3
	str      r0, [r4, #0x1c]          ; 02112DF8 1c0084e5
	ldr      r1, [r4, #0x88]          ; 02112DFC 881094e5
	ldr      r0, [r1]                 ; 02112E00 000091e5
	orr      r0, r0, #4               ; 02112E04 040080e3
	str      r0, [r1]                 ; 02112E08 000081e5
	pop      {r4, r5, r6, pc}         ; 02112E0C 7080bde8
.loc_02112E10:
	tst      r0, #0x1000000           ; 02112E10 010410e3
	beq      .loc_02112E3C            ; 02112E14 0800000a
	ldr      r0, [r4, #0x8c]          ; 02112E18 8c0094e5
	bl       Sub_02114434             ; 02112E1C 840500eb
	mov      r0, #1                   ; 02112E20 0100a0e3
	bl       Sub_020ABC1C             ; 02112E24 7c63feeb
	ldr      r0, [r4, #0x1c]          ; 02112E28 1c0094e5
	bic      r0, r0, #0x1000000       ; 02112E2C 0104c0e3
	orr      r0, r0, #0x2000000       ; 02112E30 020480e3
	str      r0, [r4, #0x1c]          ; 02112E34 1c0084e5
	pop      {r4, r5, r6, pc}         ; 02112E38 7080bde8
.loc_02112E3C:
	mov      r0, r4                   ; 02112E3C 0400a0e1
	bl       Math_02113A90            ; 02112E40 120300eb
	pop      {r4, r5, r6, pc}         ; 02112E44 7080bde8
.loc_02112E48:
	bl       Thunk_02113FD8           ; 02112E48 620400eb
	movs     r6, r0                   ; 02112E4C 0060b0e1
	beq      .loc_02112E8C            ; 02112E50 0d00000a
	ldr      r0, [r6, #0xb8]          ; 02112E54 b80096e5
	cmp      r0, #0                   ; 02112E58 000050e3
	beq      .loc_02112E68            ; 02112E5C 0100000a
	bl       Sub_020A4834             ; 02112E60 7346feeb
	str      r5, [r6, #0xb8]          ; 02112E64 b85086e5
.loc_02112E68:
	ldr      r0, [r4, #0x8c]          ; 02112E68 8c0094e5
	bl       Sub_02114434             ; 02112E6C 700500eb
	ldr      r0, [r6, #0x14]          ; 02112E70 140096e5
	bl       ScriptTaskStop           ; 02112E74 9628feeb
	ldr      r0, [r4, #0x1c]          ; 02112E78 1c0094e5
	tst      r0, #0x40000000          ; 02112E7C 010110e3
	orreq    r0, r0, #0x4800000       ; 02112E80 12058003
	streq    r0, [r4, #0x1c]          ; 02112E84 1c008405
	bl       Sub_02113FC4             ; 02112E88 4d0400eb
.loc_02112E8C:
	ldr      r1, [r4, #0x1c]          ; 02112E8C 1c1094e5
	mov      r0, #0xc8                ; 02112E90 c800a0e3
	bic      r1, r1, #0x100000        ; 02112E94 0116c1e3
	str      r1, [r4, #0x1c]          ; 02112E98 1c1084e5
	str      r0, [r4, #0x24]          ; 02112E9C 240084e5
	pop      {r4, r5, r6, pc}         ; 02112EA0 7080bde8
.loc_02112EA4:
	ldr      r0, [r4, #0x1c]          ; 02112EA4 1c0094e5
	mov      r3, #0xa                 ; 02112EA8 0a30a0e3
	tst      r0, #1                   ; 02112EAC 010010e3
	mov      r0, #1                   ; 02112EB0 0100a0e3
	mov      r1, r0                   ; 02112EB4 0010a0e1
	beq      .loc_02112EC4            ; 02112EB8 0100000a
	mov      r2, r0                   ; 02112EBC 0020a0e1
	b        .loc_02112EC8            ; 02112EC0 000000ea
.loc_02112EC4:
	mov      r2, #0                   ; 02112EC4 0020a0e3
.loc_02112EC8:
	bl       ScreenEffectStart        ; 02112EC8 479afdeb
	ldr      r0, [r4, #0x20]          ; 02112ECC 200094e5
	add      r0, r0, #1               ; 02112ED0 010080e2
	str      r0, [r4, #0x24]          ; 02112ED4 240084e5
	pop      {r4, r5, r6, pc}         ; 02112ED8 7080bde8
.loc_02112EDC:
	mov      r0, r6                   ; 02112EDC 0600a0e1
	bl       ScreenEffectIsIdle       ; 02112EE0 8e9afdeb
	cmp      r0, #0                   ; 02112EE4 000050e3
	popeq    {r4, r5, r6, pc}         ; 02112EE8 7080bd08
	mov      r0, r4                   ; 02112EEC 0400a0e1
	bl       Sub_021130E4             ; 02112EF0 7b0000eb
	ldr      r0, [r4, #0x8c]          ; 02112EF4 8c0094e5
	bl       Sub_02114434             ; 02112EF8 4d0500eb
	mov      r0, r6                   ; 02112EFC 0600a0e1
	bl       FieldMapRemove           ; 02112F00 9d5ffeeb
	ldr      r0, [r4, #0x1c]          ; 02112F04 1c0094e5
	bic      r0, r0, #1               ; 02112F08 0100c0e3
	str      r0, [r4, #0x1c]          ; 02112F0C 1c0084e5
	ldr      r0, [r4, #0x20]          ; 02112F10 200094e5
	add      r0, r0, #1               ; 02112F14 010080e2
	str      r0, [r4, #0x24]          ; 02112F18 240084e5
	pop      {r4, r5, r6, pc}         ; 02112F1C 7080bde8
.loc_02112F20:
	mov      r0, #1                   ; 02112F20 0100a0e3
	bl       FieldMapIsRemoved        ; 02112F24 cf5ffeeb
	cmp      r0, #0                   ; 02112F28 000050e3
	popeq    {r4, r5, r6, pc}         ; 02112F2C 7080bd08
	mov      r0, r4                   ; 02112F30 0400a0e1
	bl       TaskDelete               ; 02112F34 7798fdeb
	pop      {r4, r5, r6, pc}         ; 02112F38 7080bde8
	.word    0x00002710          ; 02112F3C


Sub_02112F40::
; General logic (not yet identified)
; arm at 0x02112F40, 0x1A4 bytes
; calls: Sub_02087A48, Sub_0207F010, Memcpy_02007EA8, Sub_0207EFDC, ObjCreate, FieldScreenShowPanel, FarmGetName, Thunk_02088E5C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02112F40 f0472de9
	sub      sp, sp, #0x60            ; 02112F44 60d04de2
	mov      r5, r1                   ; 02112F48 0150a0e1
	cmn      r5, #1                   ; 02112F4C 010075e3
	; ptr 0x0215C0C8
	ldreq    r1, [pc, #0x178]         ; 02112F50 78119f05
	mov      sl, #0xd                 ; 02112F54 0da0a0e3
	mov      r4, r0                   ; 02112F58 0040a0e1
	; ptr 0x0215C0D0
	ldrne    r1, [pc, #0x170]         ; 02112F5C 70119f15
	str      sl, [sp]                 ; 02112F60 00a08de5
	ldr      r0, [pc, #0x16c]         ; 02112F64 6c019fe5
	str      r1, [sp, #4]             ; 02112F68 04108de5
	str      r0, [sp, #8]             ; 02112F6C 08008de5
	mov      sb, #1                   ; 02112F70 0190a0e3
	mov      r8, #0                   ; 02112F74 0080a0e3
	ldrh     r3, [r4, #0x80]          ; 02112F78 b038d4e1
	mov      r0, sb                   ; 02112F7C 0900a0e1
	mov      r1, r8                   ; 02112F80 0810a0e1
	mov      r2, #0x77                ; 02112F84 7720a0e3
	bl       Sub_02087A48             ; 02112F88 aed2fdeb
	mov      r6, #0xd8                ; 02112F8C d860a0e3
	mov      r0, sb                   ; 02112F90 0900a0e1
	mov      r1, r6                   ; 02112F94 0610a0e1
	strh     r8, [r4, #0x94]          ; 02112F98 b489c4e1
	bl       Sub_0207F010             ; 02112F9C 1bb0fdeb
	add      r1, r4, #0x96            ; 02112FA0 961084e2
	mov      r2, #0x10                ; 02112FA4 1020a0e3
	bl       Memcpy_02007EA8          ; 02112FA8 bed3fbeb
	mov      r0, sb                   ; 02112FAC 0900a0e1
	mov      r1, #0xe8                ; 02112FB0 e810a0e3
	bl       Sub_0207F010             ; 02112FB4 15b0fdeb
	mov      r1, r6                   ; 02112FB8 0610a0e1
	mov      r6, #8                   ; 02112FBC 0860a0e3
	mov      r3, r0                   ; 02112FC0 0030a0e1
	mov      r0, sb                   ; 02112FC4 0900a0e1
	mov      r2, r6                   ; 02112FC8 0620a0e1
	bl       Sub_0207EFDC             ; 02112FCC 02b0fdeb
	ldr      r1, [pc, #0x104]         ; 02112FD0 04119fe5
	mov      r0, #0xff                ; 02112FD4 ff00a0e3
	str      r6, [sp, #0x44]          ; 02112FD8 44608de5
	str      r1, [sp, #0x3c]          ; 02112FDC 3c108de5
	str      r0, [sp, #0x40]          ; 02112FE0 40008de5
	mov      r6, #0xf                 ; 02112FE4 0f60a0e3
	str      r8, [sp, #0x4c]          ; 02112FE8 4c808de5
	strb     r8, [sp, #0x54]          ; 02112FEC 5480cde5
	strb     sb, [sp, #0x55]          ; 02112FF0 5590cde5
	add      r1, sp, #0x3c            ; 02112FF4 3c108de2
	str      r1, [sp]                 ; 02112FF8 00108de5
	ldr      r0, [pc, #0xdc]          ; 02112FFC dc009fe5
	mov      r1, sb                   ; 02113000 0910a0e1
	mov      r2, r6                   ; 02113004 0620a0e1
	mov      r3, r8                   ; 02113008 0830a0e1
	bl       ObjCreate                ; 0211300C 66c6fdeb
	str      r0, [r4, #0x90]          ; 02113010 900084e5
	mov      r0, sb                   ; 02113014 0900a0e1
	bl       FieldScreenShowPanel     ; 02113018 800300eb
	sub      r0, r6, #0x10            ; 0211301C 100046e2
	cmp      r5, r0                   ; 02113020 000055e1
	beq      .loc_021130C0            ; 02113024 2500000a
	mov      r0, r5                   ; 02113028 0500a0e1
	bl       FarmGetName              ; 0211302C 186efeeb
	sub      r6, r6, #0x10            ; 02113030 106046e2
	mov      r1, #3                   ; 02113034 0310a0e3
	mov      r5, #2                   ; 02113038 0250a0e3
	str      r1, [sp, #0x24]          ; 0211303C 24108de5
	mov      r7, r0                   ; 02113040 0070a0e1
	str      sb, [sp, #0xc]           ; 02113044 0c908de5
	str      r8, [sp, #0x10]          ; 02113048 10808de5
	str      r8, [sp, #0x14]          ; 0211304C 14808de5
	str      r6, [sp, #0x18]          ; 02113050 18608de5
	str      sl, [sp, #0x1c]          ; 02113054 1ca08de5
	str      sb, [sp, #0x20]          ; 02113058 20908de5
	strh     r5, [sp, #0x34]          ; 0211305C b453cde1
	strh     r6, [sp, #0x3a]          ; 02113060 ba63cde1
	ldrh     r3, [r4, #0x84]          ; 02113064 b438d4e1
	mov      r2, #0x15                ; 02113068 1520a0e3
	mov      r0, #9                   ; 0211306C 0900a0e3
	strh     r0, [sp, #0x2c]          ; 02113070 bc02cde1
	add      r1, sp, #0xc             ; 02113074 0c108de2
	add      r0, r4, #0x30            ; 02113078 300084e2
	str      r3, [sp, #0x28]          ; 0211307C 28308de5
	strh     r2, [sp, #0x30]          ; 02113080 b023cde1
	strh     r2, [sp, #0x32]          ; 02113084 b223cde1
	strh     r5, [sp, #0x2e]          ; 02113088 be52cde1
	bl       Thunk_02088E5C           ; 0211308C 72d7fdeb
	mov      r1, r8                   ; 02113090 0810a0e1
	mov      r2, r8                   ; 02113094 0820a0e1
	mov      r3, r8                   ; 02113098 0830a0e1
	add      r0, r4, #0x30            ; 0211309C 300084e2
	stm      sp, {r6, r7}             ; 021130A0 c0008de8
	bl       CanvasDrawText           ; 021130A4 74d8fdeb
	add      r0, r4, #0x30            ; 021130A8 300084e2
	bl       CanvasUpload             ; 021130AC 7cd8fdeb
	mov      r0, sb                   ; 021130B0 0900a0e1
	mov      r1, r5                   ; 021130B4 0510a0e1
	mov      r2, #0x23                ; 021130B8 2320a0e3
	bl       Sub_0207FE74             ; 021130BC 6cb3fdeb
.loc_021130C0:
	mvn      r0, #0                   ; 021130C0 0000e0e3
	bl       Sub_02114674             ; 021130C4 6a0500eb
	add      sp, sp, #0x60            ; 021130C8 60d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 021130CC f087bde8
	.word    0x0215C0C8          ; 021130D0
	.word    0x0215C0D0          ; 021130D4
	.word    0x0223BBA8          ; 021130D8
	.word    0x00020065          ; 021130DC
	.word    0x00000BB4          ; 021130E0


Sub_021130E4::
; General logic (not yet identified)
; arm at 0x021130E4, 0xF4 bytes
; calls: GfxResourceFree, BlendOff, GfxDrawClipped, Sub_0207EC24, BgSetScroll, ObjDestroy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 021130E4 f8412de9
	sub      sp, sp, #0xc             ; 021130E8 0cd04de2
	mov      r4, r0                   ; 021130EC 0040a0e1
	ldr      r0, [r4, #0x2c]          ; 021130F0 2c0094e5
	cmn      r0, #1                   ; 021130F4 010070e3
	beq      .loc_02113104            ; 021130F8 0100000a
	add      r0, r4, #0x30            ; 021130FC 300084e2
	bl       GfxResourceFree          ; 02113100 44d8fdeb
.loc_02113104:
	mov      r8, #1                   ; 02113104 0180a0e3
	mov      r0, r8                   ; 02113108 0800a0e1
	bl       BlendOff                 ; 0211310C 8eb3fdeb
	mov      r5, #0                   ; 02113110 0050a0e3
	mov      r7, #0x40                ; 02113114 4070a0e3
	str      r7, [sp]                 ; 02113118 00708de5
	mov      r6, #0x20                ; 0211311C 2060a0e3
	str      r6, [sp, #4]             ; 02113120 04608de5
	mov      r0, r8                   ; 02113124 0800a0e1
	mov      r1, r5                   ; 02113128 0510a0e1
	mov      r2, r5                   ; 0211312C 0520a0e1
	mov      r3, r5                   ; 02113130 0530a0e1
	str      r5, [sp, #8]             ; 02113134 08508de5
	bl       GfxDrawClipped           ; 02113138 eda8fdeb
	stm      sp, {r6, r7}             ; 0211313C c0008de8
	mov      r0, r8                   ; 02113140 0800a0e1
	mov      r1, r8                   ; 02113144 0810a0e1
	mov      r2, r5                   ; 02113148 0520a0e1
	str      r5, [sp, #8]             ; 0211314C 08508de5
	mov      r3, r5                   ; 02113150 0530a0e1
	bl       GfxDrawClipped           ; 02113154 e6a8fdeb
	ldr      r0, [r4, #0x1c]          ; 02113158 1c0094e5
	tst      r0, #1                   ; 0211315C 010010e3
	beq      .loc_02113170            ; 02113160 0200000a
	mov      r0, r8                   ; 02113164 0800a0e1
	rsb      r1, r8, #0x8000          ; 02113168 021968e2
	bl       Sub_0207EC24             ; 0211316C acaefdeb
.loc_02113170:
	mov      r5, #0                   ; 02113170 0050a0e3
	mov      r6, #1                   ; 02113174 0160a0e3
	mov      r0, r6                   ; 02113178 0600a0e1
	mov      r1, r5                   ; 0211317C 0510a0e1
	mov      r2, r5                   ; 02113180 0520a0e1
	mov      r3, r5                   ; 02113184 0530a0e1
	bl       BgSetScroll              ; 02113188 70b2fdeb
	mov      r0, r6                   ; 0211318C 0600a0e1
	mov      r1, r6                   ; 02113190 0610a0e1
	mov      r2, r5                   ; 02113194 0520a0e1
	mov      r3, r5                   ; 02113198 0530a0e1
	bl       BgSetScroll              ; 0211319C 6bb2fdeb
	mov      r0, r6                   ; 021131A0 0600a0e1
	mov      r2, r5                   ; 021131A4 0520a0e1
	mov      r3, r5                   ; 021131A8 0530a0e1
	mov      r1, #2                   ; 021131AC 0210a0e3
	bl       BgSetScroll              ; 021131B0 66b2fdeb
	mov      r0, r6                   ; 021131B4 0600a0e1
	mov      r1, #3                   ; 021131B8 0310a0e3
	mov      r2, r5                   ; 021131BC 0520a0e1
	mov      r3, r5                   ; 021131C0 0530a0e1
	bl       BgSetScroll              ; 021131C4 61b2fdeb
	ldr      r0, [r4, #0x90]          ; 021131C8 900094e5
	bl       ObjDestroy               ; 021131CC f4c6fdeb
	add      sp, sp, #0xc             ; 021131D0 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 021131D4 f881bde8


Sub_021131D8::
; General logic (not yet identified)
; arm at 0x021131D8, 0x134 bytes
; calls: Sub_02080EAC, ResourceRefAcquire, ImageLoad, HeapAlloc, AllocCountInc, Sub_021133D8, Sub_02088154, Sub_02080E48 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 021131D8 70402de9
	mov      r5, #0                   ; 021131DC 0050a0e3
	mov      r4, r0                   ; 021131E0 0040a0e1
	mov      r0, r5                   ; 021131E4 0500a0e1
	bl       Sub_02080EAC             ; 021131E8 2fb7fdeb
	strh     r0, [r4, #0xa6]          ; 021131EC b60ac4e1
	mov      r0, #1                   ; 021131F0 0100a0e3
	bl       Sub_02080EAC             ; 021131F4 2cb7fdeb
	strh     r0, [r4, #0xa8]          ; 021131F8 b80ac4e1
	mov      r0, r5                   ; 021131FC 0500a0e1
	bl       ResourceRefAcquire       ; 02113200 c9d6fdeb
	mov      r5, #4                   ; 02113204 0450a0e3
	mov      r0, r5                   ; 02113208 0500a0e1
	bl       ResourceRefAcquire       ; 0211320C c6d6fdeb
	mov      r0, #0x77                ; 02113210 7700a0e3
	bl       ImageLoad                ; 02113214 c3d3fdeb
	mov      r0, #0x78                ; 02113218 7800a0e3
	bl       ImageLoad                ; 0211321C c1d3fdeb
	ldr      r0, [pc, #0xe0]          ; 02113220 e0009fe5
	mov      r2, r5                   ; 02113224 0520a0e1
	ldr      r0, [r0]                 ; 02113228 000090e5
	mov      r1, #0x2c                ; 0211322C 2c10a0e3
	bl       HeapAlloc                ; 02113230 2555fceb
	movs     r5, r0                   ; 02113234 0050b0e1
	beq      .loc_02113240            ; 02113238 0000000a
	bl       AllocCountInc            ; 0211323C b59bfdeb
.loc_02113240:
	ldr      r0, [pc, #0xc0]          ; 02113240 c0009fe5
	str      r5, [r4, #0x88]          ; 02113244 885084e5
	ldr      r0, [r0]                 ; 02113248 000090e5
	mov      r1, #0x16c               ; 0211324C 5b1fa0e3
	mov      r2, #4                   ; 02113250 0420a0e3
	bl       HeapAlloc                ; 02113254 1c55fceb
	movs     r5, r0                   ; 02113258 0050b0e1
	beq      .loc_02113264            ; 0211325C 0000000a
	bl       AllocCountInc            ; 02113260 ac9bfdeb
.loc_02113264:
	mov      r6, #1                   ; 02113264 0160a0e3
	mov      r0, r5                   ; 02113268 0500a0e1
	mov      r1, r6                   ; 0211326C 0610a0e1
	str      r5, [r4, #0x8c]          ; 02113270 8c5084e5
	bl       Sub_021133D8             ; 02113274 570000eb
	mov      r0, #0x77                ; 02113278 7700a0e3
	bl       Sub_02088154             ; 0211327C b4d3fdeb
	mov      r5, #0                   ; 02113280 0050a0e3
	mov      r1, r0                   ; 02113284 0010a0e1
	mov      r0, r5                   ; 02113288 0500a0e1
	bl       Sub_02080E48             ; 0211328C edb6fdeb
	strh     r0, [r4, #0x80]          ; 02113290 b008c4e1
	mov      r0, #0x78                ; 02113294 7800a0e3
	bl       Sub_02088154             ; 02113298 add3fdeb
	mov      r1, r0                   ; 0211329C 0010a0e1
	mov      r0, r6                   ; 021132A0 0600a0e1
	bl       Sub_02080E48             ; 021132A4 e7b6fdeb
	strh     r0, [r4, #0x82]          ; 021132A8 b208c4e1
	mov      r0, r5                   ; 021132AC 0500a0e1
	mov      r1, #0x12                ; 021132B0 1210a0e3
	bl       Sub_02080E48             ; 021132B4 e3b6fdeb
	strh     r0, [r4, #0x84]          ; 021132B8 b408c4e1
	bl       Sub_02113C5C             ; 021132BC 660200eb
	mov      r1, r0                   ; 021132C0 0010a0e1
	str      r1, [r4, #0x2c]          ; 021132C4 2c1084e5
	mov      r0, r4                   ; 021132C8 0400a0e1
	bl       Sub_02112F40             ; 021132CC 1bffffeb
	ldr      r1, [r4, #0x2c]          ; 021132D0 2c1094e5
	ldr      r3, [r4, #0x8c]          ; 021132D4 8c3094e5
	mov      r0, r6                   ; 021132D8 0600a0e1
	mov      r2, #0x38                ; 021132DC 3820a0e3
	bl       Sub_021137A4             ; 021132E0 2f0100eb
	mov      r0, r4                   ; 021132E4 0400a0e1
	bl       Memcpy_02113A44          ; 021132E8 d50100eb
	mov      r0, #0xbe                ; 021132EC be00a0e3
	bl       EventFlagTest            ; 021132F0 7967feeb
	cmp      r0, #0                   ; 021132F4 000050e3
	popeq    {r4, r5, r6, pc}         ; 021132F8 7080bd08
	mov      r0, r6                   ; 021132FC 0600a0e1
	bl       Sub_02114604             ; 02113300 bf0400eb
	pop      {r4, r5, r6, pc}         ; 02113304 7080bde8
	.word    0x02173614          ; 02113308


Sub_0211330C::
; General logic (not yet identified)
; arm at 0x0211330C, 0xCC bytes
; calls: TaskGetCurrent, Sub_02080ED8, ResourceRefRelease, ImageFree, AllocCountDec, HeapFree, BgShowLayers, BgSetPriorities
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0211330C 38402de9
	bl       TaskGetCurrent           ; 02113310 8a97fdeb
	mov      r5, r0                   ; 02113314 0050a0e1
	mov      r4, #0                   ; 02113318 0040a0e3
	ldrh     r1, [r5, #0xa6]          ; 0211331C b61ad5e1
	mov      r0, r4                   ; 02113320 0400a0e1
	bl       Sub_02080ED8             ; 02113324 ebb6fdeb
	ldrh     r1, [r5, #0xa8]          ; 02113328 b81ad5e1
	mov      r0, #1                   ; 0211332C 0100a0e3
	bl       Sub_02080ED8             ; 02113330 e8b6fdeb
	mov      r0, r4                   ; 02113334 0400a0e1
	bl       ResourceRefRelease       ; 02113338 99d6fdeb
	mov      r0, #4                   ; 0211333C 0400a0e3
	bl       ResourceRefRelease       ; 02113340 97d6fdeb
	mov      r0, #0x77                ; 02113344 7700a0e3
	bl       ImageFree                ; 02113348 7ed3fdeb
	mov      r0, #0x78                ; 0211334C 7800a0e3
	bl       ImageFree                ; 02113350 7cd3fdeb
	ldr      r4, [r5, #0x88]          ; 02113354 884095e5
	cmp      r4, #0                   ; 02113358 000054e3
	beq      .loc_02113364            ; 0211335C 0000000a
	bl       AllocCountDec            ; 02113360 729bfdeb
.loc_02113364:
	ldr      r0, [pc, #0x64]          ; 02113364 64009fe5
	mov      r1, r4                   ; 02113368 0410a0e1
	ldr      r0, [r0]                 ; 0211336C 000090e5
	bl       HeapFree                 ; 02113370 e154fceb
	ldr      r4, [r5, #0x8c]          ; 02113374 8c4095e5
	cmp      r4, #0                   ; 02113378 000054e3
	beq      .loc_02113384            ; 0211337C 0000000a
	bl       AllocCountDec            ; 02113380 6a9bfdeb
.loc_02113384:
	ldr      r0, [pc, #0x44]          ; 02113384 44009fe5
	mov      r1, r4                   ; 02113388 0410a0e1
	ldr      r0, [r0]                 ; 0211338C 000090e5
	bl       HeapFree                 ; 02113390 d954fceb
	mov      r5, #1                   ; 02113394 0150a0e3
	mov      r4, #0                   ; 02113398 0040a0e3
	mov      r0, r5                   ; 0211339C 0500a0e1
	mov      r1, r4                   ; 021133A0 0410a0e1
	bl       BgShowLayers             ; 021133A4 a4b2fdeb
	mov      ip, #3                   ; 021133A8 03c0a0e3
	mov      r0, r5                   ; 021133AC 0500a0e1
	mov      r1, r4                   ; 021133B0 0410a0e1
	mov      r2, r5                   ; 021133B4 0520a0e1
	mov      r3, #2                   ; 021133B8 0230a0e3
	str      ip, [sp]                 ; 021133BC 00c08de5
	bl       BgSetPriorities          ; 021133C0 34b2fdeb
	ldr      r0, [pc, #8]             ; 021133C4 08009fe5
	str      r4, [r0, #4]             ; 021133C8 044080e5
	pop      {r3, r4, r5, pc}         ; 021133CC 3880bde8
	.word    0x02173614          ; 021133D0
	.word    0x0223BBA0          ; 021133D4


Sub_021133D8::
; Uses multiply instructions
; Contains a loop
; arm at 0x021133D8, 0x6C bytes
; calls: MiCpuFill8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 021133D8 70402de9
	mov      r5, #0                   ; 021133DC 0050a0e3
	mov      r6, r1                   ; 021133E0 0160a0e1
	mov      r1, r5                   ; 021133E4 0510a0e1
	mov      r2, #0x16c               ; 021133E8 5b2fa0e3
	mov      r4, r0                   ; 021133EC 0040a0e1
	bl       MiCpuFill8               ; 021133F0 e4d2fbeb
	sub      r1, r5, #1               ; 021133F4 011045e2
	add      r0, r4, #0x100           ; 021133F8 010c84e2
	strh     r1, [r0, #0x60]          ; 021133FC b016c0e1
	str      r6, [r4, #4]             ; 02113400 046084e5
	str      r1, [r4, #0x164]         ; 02113404 641184e5
	mov      r2, r5                   ; 02113408 0520a0e1
	mov      r0, #0x1c                ; 0211340C 1c00a0e3
.loc_02113410:
	mla      r1, r5, r0, r4           ; 02113410 954021e0
	str      r2, [r1, #0x14]          ; 02113414 142081e5
	add      r5, r5, #1               ; 02113418 015085e2
	str      r2, [r1, #0x1c]          ; 0211341C 1c2081e5
	cmp      r5, #8                   ; 02113420 080055e3
	blt      .loc_02113410            ; 02113424 f9ffffba
	mov      r1, #0                   ; 02113428 0010a0e3
.loc_0211342C:
	add      r0, r4, r2, lsl #4       ; 0211342C 020284e0
	add      r2, r2, #1               ; 02113430 012082e2
	str      r1, [r0, #0xf4]          ; 02113434 f41080e5
	cmp      r2, #6                   ; 02113438 060052e3
	blt      .loc_0211342C            ; 0211343C faffffba
	pop      {r4, r5, r6, pc}         ; 02113440 7080bde8


Sub_02113444::
; Uses multiply instructions
; Contains a loop
; arm at 0x02113444, 0x6C bytes
; calls: Sub_021134B0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02113444 f8432de9
	mov      r6, r0                   ; 02113448 0060a0e1
	ldr      r0, [r6, #0x158]         ; 0211344C 580196e5
	mov      r5, r1                   ; 02113450 0150a0e1
	mov      r4, #0                   ; 02113454 0040a0e3
	cmp      r0, #0                   ; 02113458 000050e3
	pople    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0211345C f883bdd8
	mov      r7, #0x1c                ; 02113460 1c70a0e3
	add      sb, r6, #0x14            ; 02113464 149086e2
	mov      r8, r7                   ; 02113468 0780a0e1
.loc_0211346C:
	cmp      r5, #1                   ; 0211346C 010055e3
	muleq    r2, r4, r8               ; 02113470 94080200
	addeq    r1, r6, r2               ; 02113474 02108600
	mulne    r2, r4, r7               ; 02113478 94070210
	ldreq    r0, [r1, #0x14]          ; 0211347C 14009105
	addne    r1, r6, r2               ; 02113480 02108610
	orreq    r0, r0, #0x40            ; 02113484 40008003
	ldrne    r0, [r1, #0x14]          ; 02113488 14009115
	bicne    r0, r0, #0x40            ; 0211348C 4000c013
	str      r0, [r1, #0x14]          ; 02113490 140081e5
	add      r0, sb, r2               ; 02113494 020089e0
	bl       Sub_021134B0             ; 02113498 040000eb
	ldr      r0, [r6, #0x158]         ; 0211349C 580196e5
	add      r4, r4, #1               ; 021134A0 014084e2
	cmp      r4, r0                   ; 021134A4 000054e1
	blt      .loc_0211346C            ; 021134A8 efffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 021134AC f883bde8


Sub_021134B0::
; Uses multiply instructions
; arm at 0x021134B0, 0x158 bytes
; calls: ActorGetPos, BarCreate, ObjCreate, ObjFlagsSet
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 021134B0 f0432de9
	sub      sp, sp, #0x54            ; 021134B4 54d04de2
	mov      r8, r0                   ; 021134B8 0080a0e1
	ldr      r0, [r8]                 ; 021134BC 000098e5
	tst      r0, #1                   ; 021134C0 010010e3
	addeq    sp, sp, #0x54            ; 021134C4 54d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 021134C8 f083bd08
	tst      r0, #4                   ; 021134CC 040010e3
	addeq    sp, sp, #0x54            ; 021134D0 54d08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 021134D4 f083bd08
	tst      r0, #0x20                ; 021134D8 200010e3
	addne    sp, sp, #0x54            ; 021134DC 54d08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 021134E0 f083bd18
	mov      r7, #0                   ; 021134E4 0070a0e3
	add      r2, sp, #4               ; 021134E8 04208de2
	add      r3, sp, #8               ; 021134EC 08308de2
	mov      r0, r7                   ; 021134F0 0700a0e1
	ldmib    r8, {r1, r4}             ; 021134F4 120098e9
	bl       ActorGetPos              ; 021134F8 6460feeb
	mov      r5, #3                   ; 021134FC 0350a0e3
	ldr      r0, [sp, #4]             ; 02113500 04009de5
	ldr      r2, [sp, #8]             ; 02113504 08209de5
	sub      r1, r0, #0xc             ; 02113508 0c1040e2
	mov      r3, #9                   ; 0211350C 0930a0e3
	mov      r6, #2                   ; 02113510 0260a0e3
	mov      r0, #0x1f                ; 02113514 1f00a0e3
	str      r1, [sp, #0x1c]          ; 02113518 1c108de5
	str      r7, [sp, #0xc]           ; 0211351C 0c708de5
	str      r5, [sp, #0x10]          ; 02113520 10508de5
	strb     r3, [sp, #0x14]          ; 02113524 1430cde5
	str      r5, [sp, #0x18]          ; 02113528 18508de5
	str      r2, [sp, #0x20]          ; 0211352C 20208de5
	strb     r6, [sp, #0x25]          ; 02113530 2560cde5
	strb     r0, [sp, #0x24]          ; 02113534 2400cde5
	ldrsb    r0, [r4, #0x3b]          ; 02113538 db03d4e1
	mov      sb, #0xa                 ; 0211353C 0a90a0e3
	mov      r1, #0x32                ; 02113540 3210a0e3
	smulbb   r2, r0, sb               ; 02113544 800962e1
	add      r0, sp, #0xc             ; 02113548 0c008de2
	str      r2, [sp, #0x28]          ; 0211354C 28208de5
	str      r1, [sp, #0x2c]          ; 02113550 2c108de5
	bl       BarCreate                ; 02113554 b41dfeeb
	str      r0, [r8, #0x14]          ; 02113558 140088e5
	ldrsb    r1, [r4, #0x3b]          ; 0211355C db13d4e1
	mov      r0, #0x1e                ; 02113560 1e00a0e3
	mov      r5, #0x65                ; 02113564 6550a0e3
	strh     r1, [r8, #0xc]           ; 02113568 bc10c8e1
	strb     r0, [sp, #0x48]          ; 0211356C 4800cde5
	ldr      r0, [sp, #4]             ; 02113570 04009de5
	str      r5, [sp, #0x30]          ; 02113574 30508de5
	str      r0, [sp, #0x34]          ; 02113578 34008de5
	ldr      r0, [sp, #8]             ; 0211357C 08009de5
	str      r7, [sp, #0x40]          ; 02113580 40708de5
	str      r0, [sp, #0x38]          ; 02113584 38008de5
	add      r4, sp, #0x30            ; 02113588 30408de2
	strb     r6, [sp, #0x49]          ; 0211358C 4960cde5
	str      r4, [sp]                 ; 02113590 00408de5
	mov      r0, #0x59                ; 02113594 5900a0e3
	mov      r1, r7                   ; 02113598 0710a0e1
	mov      r2, sb                   ; 0211359C 0920a0e1
	mov      r3, r7                   ; 021135A0 0730a0e1
	bl       ObjCreate                ; 021135A4 00c5fdeb
	str      r0, [r8, #0x10]          ; 021135A8 100088e5
	ldr      r0, [sp, #8]             ; 021135AC 08009de5
	ldr      r1, [sp, #4]             ; 021135B0 04109de5
	str      r0, [sp, #0x38]          ; 021135B4 38008de5
	mov      r0, #0x1d                ; 021135B8 1d00a0e3
	str      r1, [sp, #0x34]          ; 021135BC 34108de5
	strb     r0, [sp, #0x48]          ; 021135C0 4800cde5
	mov      r2, sb                   ; 021135C4 0920a0e1
	str      r5, [sp, #0x30]          ; 021135C8 30508de5
	str      r7, [sp, #0x40]          ; 021135CC 40708de5
	strb     r6, [sp, #0x49]          ; 021135D0 4960cde5
	mov      r0, #0x5b                ; 021135D4 5b00a0e3
	mov      r1, r7                   ; 021135D8 0710a0e1
	mov      r3, r7                   ; 021135DC 0730a0e1
	str      r4, [sp]                 ; 021135E0 00408de5
	bl       ObjCreate                ; 021135E4 f0c4fdeb
	mov      r1, r6                   ; 021135E8 0610a0e1
	str      r0, [r8, #0x18]          ; 021135EC 180088e5
	bl       ObjFlagsSet              ; 021135F0 a3c6fdeb
	ldr      r0, [r8]                 ; 021135F4 000098e5
	orr      r0, r0, #0x20            ; 021135F8 200080e3
	str      r0, [r8]                 ; 021135FC 000088e5
	add      sp, sp, #0x54            ; 02113600 54d08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02113604 f083bde8


Sub_02113608::
; Uses multiply instructions
; Contains a loop
; arm at 0x02113608, 0x114 bytes
; calls: ActorGetPos, BarSet, Sub_0209ADD4, ObjSetPosition, ObjFlagsClear, ObjFlagsSet
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02113608 f84f2de9
	sub      sp, sp, #8               ; 0211360C 08d04de2
	mov      sl, r0                   ; 02113610 00a0a0e1
	ldr      r0, [sl, #0x158]         ; 02113614 58019ae5
	mov      r6, #0                   ; 02113618 0060a0e3
	cmp      r0, #0                   ; 0211361C 000050e3
	addle    sp, sp, #8               ; 02113620 08d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02113624 f88fbdd8
	add      r5, sl, #0x14            ; 02113628 14508ae2
	mov      fp, #0xa                 ; 0211362C 0ab0a0e3
	mov      r4, #0x1c                ; 02113630 1c40a0e3
.loc_02113634:
	mul      sb, r6, r4               ; 02113634 960409e0
	ldr      r0, [r5, sb]             ; 02113638 090095e7
	add      r7, r5, sb               ; 0211363C 097085e0
	tst      r0, #1                   ; 02113640 010010e3
	ldr      r8, [r7, #8]             ; 02113644 088097e5
	beq      .loc_02113704            ; 02113648 2d00000a
	tst      r0, #4                   ; 0211364C 040010e3
	beq      .loc_02113704            ; 02113650 2b00000a
	tst      r0, #0x20                ; 02113654 200010e3
	beq      .loc_02113704            ; 02113658 2900000a
	ldr      r1, [r7, #4]             ; 0211365C 041097e5
	mov      r0, #0                   ; 02113660 0000a0e3
	add      r2, sp, #0               ; 02113664 00208de2
	add      r3, sp, #4               ; 02113668 04308de2
	bl       ActorGetPos              ; 0211366C 0760feeb
	add      r0, sl, sb               ; 02113670 09008ae0
	ldrsh    r0, [r0, #0x20]          ; 02113674 f002d0e1
	ldrsb    r1, [r8, #0x3b]          ; 02113678 db13d8e1
	cmp      r1, r0                   ; 0211367C 000051e1
	beq      .loc_0211369C            ; 02113680 0500000a
	strh     r1, [r7, #0xc]           ; 02113684 bc10c7e1
	ldrsh    r1, [r7, #0xc]           ; 02113688 fc10d7e1
	ldr      r0, [r7, #0x14]          ; 0211368C 140097e5
	mov      r2, #0x1000              ; 02113690 012aa0e3
	smulbb   r1, r1, fp               ; 02113694 810b61e1
	bl       BarSet                   ; 02113698 7d1dfeeb
.loc_0211369C:
	ldr      r1, [sp]                 ; 0211369C 00109de5
	ldr      r0, [r7, #0x14]          ; 021136A0 140097e5
	sub      r1, r1, #0xc             ; 021136A4 0c1041e2
	ldr      r2, [sp, #4]             ; 021136A8 04209de5
	bl       Sub_0209ADD4             ; 021136AC c81dfeeb
	ldr      r0, [r7, #0x10]          ; 021136B0 100097e5
	ldr      r1, [sp]                 ; 021136B4 00109de5
	ldr      r2, [sp, #4]             ; 021136B8 04209de5
	bl       ObjSetPosition           ; 021136BC e8c5fdeb
	ldr      r0, [r7, #0x18]          ; 021136C0 180097e5
	ldr      r1, [sp]                 ; 021136C4 00109de5
	ldr      r2, [sp, #4]             ; 021136C8 04209de5
	bl       ObjSetPosition           ; 021136CC e4c5fdeb
	ldr      r0, [r7]                 ; 021136D0 000097e5
	tst      r0, #0x40                ; 021136D4 400010e3
	beq      .loc_021136F8            ; 021136D8 0600000a
	ldrh     r0, [r8, #0x6c]          ; 021136DC bc06d8e1
	tst      r0, #8                   ; 021136E0 080010e3
	beq      .loc_021136F8            ; 021136E4 0300000a
	ldr      r0, [r7, #0x18]          ; 021136E8 180097e5
	mov      r1, #2                   ; 021136EC 0210a0e3
	bl       ObjFlagsClear            ; 021136F0 6dc6fdeb
	b        .loc_02113704            ; 021136F4 020000ea
.loc_021136F8:
	ldr      r0, [r7, #0x18]          ; 021136F8 180097e5
	mov      r1, #2                   ; 021136FC 0210a0e3
	bl       ObjFlagsSet              ; 02113700 5fc6fdeb
.loc_02113704:
	ldr      r0, [sl, #0x158]         ; 02113704 58019ae5
	add      r6, r6, #1               ; 02113708 016086e2
	cmp      r6, r0                   ; 0211370C 000056e1
	blt      .loc_02113634            ; 02113710 c7ffffba
	add      sp, sp, #8               ; 02113714 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02113718 f88fbde8


Sub_0211371C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0211371C, 0x3C bytes
; calls: Sub_02113758
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0211371C f8402de9
	mov      r7, r0                   ; 02113720 0070a0e1
	ldr      r0, [r7, #0x158]         ; 02113724 580197e5
	mov      r6, #0                   ; 02113728 0060a0e3
	cmp      r0, #0                   ; 0211372C 000050e3
	pople    {r3, r4, r5, r6, r7, pc} ; 02113730 f880bdd8
	add      r5, r7, #0x14            ; 02113734 145087e2
	mov      r4, #0x1c                ; 02113738 1c40a0e3
.loc_0211373C:
	mla      r0, r6, r4, r5           ; 0211373C 965420e0
	bl       Sub_02113758             ; 02113740 040000eb
	ldr      r0, [r7, #0x158]         ; 02113744 580197e5
	add      r6, r6, #1               ; 02113748 016086e2
	cmp      r6, r0                   ; 0211374C 000056e1
	blt      .loc_0211373C            ; 02113750 f9ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 02113754 f880bde8


Sub_02113758::
; General logic (not yet identified)
; arm at 0x02113758, 0x4C bytes
; calls: Sub_0209AC68, ObjDestroy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02113758 10402de9
	mov      r4, r0                   ; 0211375C 0040a0e1
	ldr      r0, [r4]                 ; 02113760 000094e5
	tst      r0, #1                   ; 02113764 010010e3
	popeq    {r4, pc}                 ; 02113768 1080bd08
	tst      r0, #4                   ; 0211376C 040010e3
	popeq    {r4, pc}                 ; 02113770 1080bd08
	tst      r0, #0x20                ; 02113774 200010e3
	popeq    {r4, pc}                 ; 02113778 1080bd08
	ldr      r0, [r4, #0x14]          ; 0211377C 140094e5
	bl       Sub_0209AC68             ; 02113780 381dfeeb
	ldr      r0, [r4, #0x10]          ; 02113784 100094e5
	bl       ObjDestroy               ; 02113788 85c5fdeb
	ldr      r0, [r4, #0x18]          ; 0211378C 180094e5
	bl       ObjDestroy               ; 02113790 83c5fdeb
	ldr      r0, [r4]                 ; 02113794 000094e5
	bic      r0, r0, #0x60            ; 02113798 6000c0e3
	str      r0, [r4]                 ; 0211379C 000084e5
	pop      {r4, pc}                 ; 021137A0 1080bde8


Sub_021137A4::
; General logic (not yet identified)
; arm at 0x021137A4, 0x4C bytes
; calls: SaveDigimonGet, Sub_020AE8B8, Sub_021137F0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 021137A4 f8412de9
	sub      sp, sp, #4               ; 021137A8 04d04de2
	mov      r8, r0                   ; 021137AC 0080a0e1
	mov      r7, r1                   ; 021137B0 0170a0e1
	mov      r0, #0                   ; 021137B4 0000a0e3
	mov      r6, r2                   ; 021137B8 0260a0e1
	mov      r5, r3                   ; 021137BC 0350a0e1
	bl       SaveDigimonGet           ; 021137C0 a769feeb
	mov      r4, r0                   ; 021137C4 0040a0e1
	mov      r0, r7                   ; 021137C8 0700a0e1
	bl       Sub_020AE8B8             ; 021137CC 396cfeeb
	str      r5, [sp]                 ; 021137D0 00508de5
	mov      r1, r4                   ; 021137D4 0410a0e1
	mov      r3, r6                   ; 021137D8 0630a0e1
	mov      r2, r0                   ; 021137DC 0020a0e1
	mov      r0, r8                   ; 021137E0 0800a0e1
	bl       Sub_021137F0             ; 021137E4 010000eb
	add      sp, sp, #4               ; 021137E8 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 021137EC f881bde8


Sub_021137F0::
; Uses multiply instructions
; Contains a loop
; arm at 0x021137F0, 0x118 bytes
; calls: Sub_021133D8, Thunk_020AE970, Memcpy_02113908, Thunk_020AEDCC, Thunk_020AEFBC, CacheMpu_02113D4C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 021137F0 f0472de9
	ldr      r6, [sp, #0x20]          ; 021137F4 20609de5
	movs     r7, r2                   ; 021137F8 0270b0e1
	mov      r4, r0                   ; 021137FC 0040a0e1
	mov      r8, r1                   ; 02113800 0180a0e1
	mov      r5, r3                   ; 02113804 0350a0e1
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02113808 f087bd08
	mov      r0, r6                   ; 0211380C 0600a0e1
	mov      r1, r4                   ; 02113810 0410a0e1
	bl       Sub_021133D8             ; 02113814 effeffeb
	str      r5, [r6]                 ; 02113818 005086e5
	ldrsb    r0, [r7, #0xa0]          ; 0211381C d00ad7e1
	mov      r2, #0                   ; 02113820 0020a0e3
	cmp      r4, #0                   ; 02113824 000054e3
	str      r0, [r6, #8]             ; 02113828 080086e5
	ldrsb    r3, [r7, #0xa1]          ; 0211382C d13ad7e1
	sub      r1, r2, #1               ; 02113830 011042e2
	add      r0, r6, #0x100           ; 02113834 010c86e2
	str      r3, [r6, #0xc]           ; 02113838 0c3086e5
	str      r2, [r6, #0x154]         ; 0211383C 542186e5
	str      r2, [r6, #0x158]         ; 02113840 582186e5
	str      r7, [r6, #0x10]          ; 02113844 107086e5
	strh     r1, [r0, #0x60]          ; 02113848 b016c0e1
	moveq    r0, #0xf                 ; 0211384C 0f00a003
	movne    r0, #0xe                 ; 02113850 0e00a013
	strb     r0, [r6, #0x168]         ; 02113854 6801c6e5
	mov      r5, #0                   ; 02113858 0050a0e3
	mov      r4, #1                   ; 0211385C 0140a0e3
	mov      sb, #0x1c                ; 02113860 1c90a0e3
.loc_02113864:
	mov      r0, r7                   ; 02113864 0700a0e1
	mov      r1, r5                   ; 02113868 0510a0e1
	bl       Thunk_020AE970           ; 0211386C 3f6cfeeb
	cmp      r1, #0                   ; 02113870 000051e3
	cmpeq    r0, #0                   ; 02113874 00005003
	beq      .loc_0211389C            ; 02113878 0700000a
	mla      sl, r5, sb, r6           ; 0211387C 95692ae0
	mov      r2, r8                   ; 02113880 0820a0e1
	str      r4, [sl, #0x14]          ; 02113884 14408ae5
	bl       Memcpy_02113908          ; 02113888 1e0000eb
	str      r0, [sl, #0x1c]          ; 0211388C 1c008ae5
	ldr      r0, [r6, #0x158]         ; 02113890 580196e5
	add      r0, r0, #1               ; 02113894 010080e2
	str      r0, [r6, #0x158]         ; 02113898 580186e5
.loc_0211389C:
	add      r5, r5, #1               ; 0211389C 015085e2
	cmp      r5, #8                   ; 021138A0 080055e3
	blt      .loc_02113864            ; 021138A4 eeffffba
	mov      r5, #0                   ; 021138A8 0050a0e3
	mov      r4, #1                   ; 021138AC 0140a0e3
.loc_021138B0:
	add      r0, r6, r5, lsl #4       ; 021138B0 050286e0
	str      r4, [r0, #0xf4]          ; 021138B4 f44080e5
	ldr      r0, [r6, #0x10]          ; 021138B8 100096e5
	mov      r1, r5                   ; 021138BC 0510a0e1
	bl       Thunk_020AEDCC           ; 021138C0 416dfeeb
	add      r1, r6, r5, lsl #4       ; 021138C4 051286e0
	strh     r0, [r1, #0xfc]          ; 021138C8 bc0fc1e1
	ldrsh    r1, [r1, #0xfc]          ; 021138CC fc1fd1e1
	ldr      r0, [r6, #0x10]          ; 021138D0 100096e5
	bl       Thunk_020AEFBC           ; 021138D4 b86dfeeb
	cmp      r1, #0                   ; 021138D8 000051e3
	cmpeq    r0, #0                   ; 021138DC 00005003
	addne    r1, r6, r5, lsl #4       ; 021138E0 05128610
	ldrne    r0, [r1, #0xf4]          ; 021138E4 f4009115
	add      r5, r5, #1               ; 021138E8 015085e2
	orrne    r0, r0, #2               ; 021138EC 02008013
	strne    r0, [r1, #0xf4]          ; 021138F0 f4008115
	cmp      r5, #6                   ; 021138F4 060055e3
	blt      .loc_021138B0            ; 021138F8 ecffffba
	mov      r0, r6                   ; 021138FC 0600a0e1
	bl       CacheMpu_02113D4C        ; 02113900 110100eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02113904 f087bde8


Memcpy_02113908::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02113908, 0x40 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02113908 38402de9
	mov      r5, #0                   ; 0211390C 0050a0e3
	mov      r3, #0x78                ; 02113910 7830a0e3
.loc_02113914:
	mul      lr, r5, r3               ; 02113914 95030ee0
	add      r4, r2, lr               ; 02113918 0e4082e0
	ldr      ip, [r4, #4]             ; 0211391C 04c094e5
	ldr      lr, [r2, lr]             ; 02113920 0ee092e7
	cmp      r1, ip                   ; 02113924 0c0051e1
	cmpeq    r0, lr                   ; 02113928 0e005001
	moveq    r0, r4                   ; 0211392C 0400a001
	popeq    {r3, r4, r5, pc}         ; 02113930 3880bd08
	add      r5, r5, #1               ; 02113934 015085e2
	cmp      r5, #0x28                ; 02113938 280055e3
	blt      .loc_02113914            ; 0211393C f4ffffba
	mov      r0, #0                   ; 02113940 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02113944 3880bde8


Sub_02113948::
; Uses multiply instructions
; Contains a loop
; arm at 0x02113948, 0xCC bytes
; calls: Sub_02114434, Thunk_020AE970, DigimonFindByUid, Thunk_020AEDCC, Thunk_020AEFBC, Sub_021141D8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02113948 f0412de9
	mov      r6, r0                   ; 0211394C 0060a0e1
	mov      r7, #0                   ; 02113950 0070a0e3
	str      r7, [r6, #0x154]         ; 02113954 547186e5
	str      r7, [r6, #0x158]         ; 02113958 587186e5
	bl       Sub_02114434             ; 0211395C b40200eb
	mov      r5, #1                   ; 02113960 0150a0e3
	mov      r4, #0x1c                ; 02113964 1c40a0e3
.loc_02113968:
	ldr      r0, [r6, #0x10]          ; 02113968 100096e5
	mov      r1, r7                   ; 0211396C 0710a0e1
	bl       Thunk_020AE970           ; 02113970 fe6bfeeb
	cmp      r1, #0                   ; 02113974 000051e3
	cmpeq    r0, #0                   ; 02113978 00005003
	beq      .loc_0211399C            ; 0211397C 0600000a
	mla      r8, r7, r4, r6           ; 02113980 976428e0
	str      r5, [r8, #0x14]          ; 02113984 145088e5
	bl       DigimonFindByUid         ; 02113988 4769feeb
	str      r0, [r8, #0x1c]          ; 0211398C 1c0088e5
	ldr      r0, [r6, #0x158]         ; 02113990 580196e5
	add      r0, r0, #1               ; 02113994 010080e2
	str      r0, [r6, #0x158]         ; 02113998 580186e5
.loc_0211399C:
	add      r7, r7, #1               ; 0211399C 017087e2
	cmp      r7, #8                   ; 021139A0 080057e3
	blt      .loc_02113968            ; 021139A4 efffffba
	mov      r5, #0                   ; 021139A8 0050a0e3
	mov      r4, #1                   ; 021139AC 0140a0e3
.loc_021139B0:
	add      r0, r6, r5, lsl #4       ; 021139B0 050286e0
	str      r4, [r0, #0xf4]          ; 021139B4 f44080e5
	ldr      r0, [r6, #0x10]          ; 021139B8 100096e5
	mov      r1, r5                   ; 021139BC 0510a0e1
	bl       Thunk_020AEDCC           ; 021139C0 016dfeeb
	add      r1, r6, r5, lsl #4       ; 021139C4 051286e0
	strh     r0, [r1, #0xfc]          ; 021139C8 bc0fc1e1
	ldrsh    r1, [r1, #0xfc]          ; 021139CC fc1fd1e1
	ldr      r0, [r6, #0x10]          ; 021139D0 100096e5
	bl       Thunk_020AEFBC           ; 021139D4 786dfeeb
	cmp      r1, #0                   ; 021139D8 000051e3
	cmpeq    r0, #0                   ; 021139DC 00005003
	addne    r1, r6, r5, lsl #4       ; 021139E0 05128610
	ldrne    r0, [r1, #0xf4]          ; 021139E4 f4009115
	add      r5, r5, #1               ; 021139E8 015085e2
	orrne    r0, r0, #2               ; 021139EC 02008013
	strne    r0, [r1, #0xf4]          ; 021139F0 f4008115
	cmp      r5, #6                   ; 021139F4 060055e3
	blt      .loc_021139B0            ; 021139F8 ecffffba
	ldr      r1, [r6]                 ; 021139FC 001096e5
	mov      r0, r6                   ; 02113A00 0600a0e1
	orr      r1, r1, #0x30            ; 02113A04 301081e3
	str      r1, [r6]                 ; 02113A08 001086e5
	bl       Sub_021141D8             ; 02113A0C f10100eb
	pop      {r4, r5, r6, r7, r8, pc} ; 02113A10 f081bde8


Sub_02113A14::
; General logic (not yet identified)
; arm at 0x02113A14, 0x18 bytes
; calls: Sub_02114434, FieldMapRemove
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02113A14 10402de9
	mov      r4, r0                   ; 02113A18 0040a0e1
	bl       Sub_02114434             ; 02113A1C 840200eb
	ldr      r0, [r4, #4]             ; 02113A20 040094e5
	bl       FieldMapRemove           ; 02113A24 d45cfeeb
	pop      {r4, pc}                 ; 02113A28 1080bde8


Sub_02113A2C::
; General logic (not yet identified)
; arm at 0x02113A2C, 0x18 bytes
; calls: FieldMapIsRemoved
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02113A2C 08402de9
	bl       FieldMapIsRemoved        ; 02113A30 0c5dfeeb
	cmp      r0, #0                   ; 02113A34 000050e3
	movne    r0, #1                   ; 02113A38 0100a013
	moveq    r0, #0                   ; 02113A3C 0000a003
	pop      {r3, pc}                 ; 02113A40 0880bde8


Memcpy_02113A44::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02113A44, 0x4C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r1, [r0, #0x88]          ; 02113A44 881090e5
	mov      r3, #0                   ; 02113A48 0030a0e3
	str      r3, [r1, #4]             ; 02113A4C 043081e5
	ldr      r1, [r0, #0x88]          ; 02113A50 881090e5
	mov      r2, #8                   ; 02113A54 0820a0e3
	strh     r2, [r1, #0xa]           ; 02113A58 ba20c1e1
	ldr      r1, [r0, #0x88]          ; 02113A5C 881090e5
	strh     r3, [r1, #8]             ; 02113A60 b830c1e1
.loc_02113A64:
	ldr      r1, [r0, #0x88]          ; 02113A64 881090e5
	add      r2, r3, #0x40000000      ; 02113A68 012183e2
	add      r1, r1, r3, lsl #2       ; 02113A6C 031181e0
	add      r3, r3, #1               ; 02113A70 013083e2
	str      r2, [r1, #0xc]           ; 02113A74 0c2081e5
	cmp      r3, #8                   ; 02113A78 080053e3
	blt      .loc_02113A64            ; 02113A7C f8ffffba
	ldr      r0, [r0, #0x88]          ; 02113A80 880090e5
	mov      r1, #4                   ; 02113A84 0410a0e3
	str      r1, [r0]                 ; 02113A88 001080e5
	bx       lr                       ; 02113A8C 1eff2fe1


Math_02113A90::
; Contains a loop
; arm at 0x02113A90, 0x1CC bytes, class: math
; calls: RandRange, Sub_020ABB94, ActorGetPos, CameraSet
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02113A90 38402de9
	sub      sp, sp, #8               ; 02113A94 08d04de2
	mov      r5, r0                   ; 02113A98 0050a0e1
	ldr      r0, [r5, #0x2c]          ; 02113A9C 2c0095e5
	cmn      r0, #1                   ; 02113AA0 010070e3
	addeq    sp, sp, #8               ; 02113AA4 08d08d02
	popeq    {r3, r4, r5, pc}         ; 02113AA8 3880bd08
	ldr      r0, [r5, #0x1c]          ; 02113AAC 1c0095e5
	tst      r0, #0x2000000           ; 02113AB0 020410e3
	addne    sp, sp, #8               ; 02113AB4 08d08d12
	popne    {r3, r4, r5, pc}         ; 02113AB8 3880bd18
	ldr      r1, [r5, #0x88]          ; 02113ABC 881095e5
	ldr      r0, [r1, #4]             ; 02113AC0 040091e5
	cmp      r0, #0                   ; 02113AC4 000050e3
	subgt    r0, r0, #1               ; 02113AC8 010040c2
	strgt    r0, [r1, #4]             ; 02113ACC 040081c5
	addgt    sp, sp, #8               ; 02113AD0 08d08dc2
	popgt    {r3, r4, r5, pc}         ; 02113AD4 3880bdc8
	ldr      r0, [r1]                 ; 02113AD8 000091e5
	tst      r0, #4                   ; 02113ADC 040010e3
	beq      .loc_02113B88            ; 02113AE0 2800000a
	ldrsh    r0, [r1, #0xa]           ; 02113AE4 fa00d1e1
	mov      r4, #0                   ; 02113AE8 0040a0e3
	cmp      r0, #0                   ; 02113AEC 000050e3
	ble      .loc_02113B70            ; 02113AF0 1e0000da
.loc_02113AF4:
	lsl      r0, r0, #0x10            ; 02113AF4 0008a0e1
	lsr      r0, r0, #0x10            ; 02113AF8 2008a0e1
	bl       RandRange                ; 02113AFC bc95fdeb
	cmp      r0, r4                   ; 02113B00 040050e1
	beq      .loc_02113B5C            ; 02113B04 1400000a
	ldr      r2, [r5, #0x88]          ; 02113B08 882095e5
	add      r1, r2, r0, lsl #2       ; 02113B0C 001182e0
	add      r2, r2, r4, lsl #2       ; 02113B10 042182e0
	ldr      r3, [r1, #0xc]           ; 02113B14 0c3091e5
	ldr      r1, [r2, #0xc]           ; 02113B18 0c1092e5
	sub      r1, r3, r1               ; 02113B1C 011043e0
	str      r1, [r2, #0xc]           ; 02113B20 0c1082e5
	ldr      r1, [r5, #0x88]          ; 02113B24 881095e5
	add      r3, r1, r0, lsl #2       ; 02113B28 003181e0
	add      r1, r1, r4, lsl #2       ; 02113B2C 041181e0
	ldr      r2, [r3, #0xc]           ; 02113B30 0c2093e5
	ldr      r1, [r1, #0xc]           ; 02113B34 0c1091e5
	sub      r1, r2, r1               ; 02113B38 011042e0
	str      r1, [r3, #0xc]           ; 02113B3C 0c1083e5
	ldr      r1, [r5, #0x88]          ; 02113B40 881095e5
	add      r2, r1, r4, lsl #2       ; 02113B44 042181e0
	add      r0, r1, r0, lsl #2       ; 02113B48 000181e0
	ldr      r1, [r2, #0xc]           ; 02113B4C 0c1092e5
	ldr      r0, [r0, #0xc]           ; 02113B50 0c0090e5
	add      r0, r1, r0               ; 02113B54 000081e0
	str      r0, [r2, #0xc]           ; 02113B58 0c0082e5
.loc_02113B5C:
	ldr      r1, [r5, #0x88]          ; 02113B5C 881095e5
	add      r4, r4, #1               ; 02113B60 014084e2
	ldrsh    r0, [r1, #0xa]           ; 02113B64 fa00d1e1
	cmp      r4, r0                   ; 02113B68 000054e1
	blt      .loc_02113AF4            ; 02113B6C e0ffffba
.loc_02113B70:
	mov      r0, #0                   ; 02113B70 0000a0e3
	strh     r0, [r1, #8]             ; 02113B74 b800c1e1
	ldr      r1, [r5, #0x88]          ; 02113B78 881095e5
	ldr      r0, [r1]                 ; 02113B7C 000091e5
	bic      r0, r0, #4               ; 02113B80 0400c0e3
	str      r0, [r1]                 ; 02113B84 000081e5
.loc_02113B88:
	mov      r4, #1                   ; 02113B88 0140a0e3
	mov      r0, r4                   ; 02113B8C 0400a0e1
	bl       Sub_020ABB94             ; 02113B90 ff5ffeeb
	cmp      r0, #0                   ; 02113B94 000050e3
	addne    sp, sp, #8               ; 02113B98 08d08d12
	popne    {r3, r4, r5, pc}         ; 02113B9C 3880bd18
	ldr      r1, [r5, #0x88]          ; 02113BA0 881095e5
	ldrsh    r0, [r1, #8]             ; 02113BA4 f800d1e1
	add      r0, r1, r0, lsl #2       ; 02113BA8 000181e0
	ldr      r1, [r0, #0xc]           ; 02113BAC 0c1090e5
	tst      r1, #0x40000000          ; 02113BB0 010111e3
	beq      .loc_02113BEC            ; 02113BB4 0c00000a
	bl       #0x223ecfc               ; 02113BB8 4fac04eb
	ldr      r2, [r5, #0x88]          ; 02113BBC 882095e5
	ldrsh    r1, [r2, #8]             ; 02113BC0 f810d2e1
	add      r1, r2, r1, lsl #2       ; 02113BC4 011182e0
	ldr      r1, [r1, #0xc]           ; 02113BC8 0c1091e5
	bic      r2, r1, #0x40000000      ; 02113BCC 0121c1e3
	lsl      r1, r2, #2               ; 02113BD0 0211a0e1
	ldrsh    r1, [r0, r1]             ; 02113BD4 f11090e1
	add      r0, r0, r2, lsl #2       ; 02113BD8 020180e0
	str      r1, [sp, #4]             ; 02113BDC 04108de5
	ldrsh    r0, [r0, #2]             ; 02113BE0 f200d0e1
	str      r0, [sp]                 ; 02113BE4 00008de5
	b        .loc_02113BFC            ; 02113BE8 030000ea
.loc_02113BEC:
	add      r2, sp, #4               ; 02113BEC 04208de2
	add      r3, sp, #0               ; 02113BF0 00308de2
	mov      r0, r4                   ; 02113BF4 0400a0e1
	bl       ActorGetPos              ; 02113BF8 a45efeeb
.loc_02113BFC:
	ldr      r1, [sp, #4]             ; 02113BFC 04109de5
	ldr      r0, [sp]                 ; 02113C00 00009de5
	ldr      r3, [pc, #0x4c]          ; 02113C04 4c309fe5
	sub      r2, r0, #0x60            ; 02113C08 602040e2
	sub      r1, r1, #0x80            ; 02113C0C 801041e2
	mov      r0, #1                   ; 02113C10 0100a0e3
	bl       CameraSet                ; 02113C14 c55ffeeb
	ldr      r0, [r5, #0x88]          ; 02113C18 880095e5
	mov      r1, #0                   ; 02113C1C 0010a0e3
	str      r1, [r0, #4]             ; 02113C20 041080e5
	ldr      r1, [r5, #0x88]          ; 02113C24 881095e5
	ldrsh    r0, [r1, #8]             ; 02113C28 f800d1e1
	add      r0, r0, #1               ; 02113C2C 010080e2
	strh     r0, [r1, #8]             ; 02113C30 b800c1e1
	ldr      r2, [r5, #0x88]          ; 02113C34 882095e5
	ldrsh    r1, [r2, #8]             ; 02113C38 f810d2e1
	ldrsh    r0, [r2, #0xa]           ; 02113C3C fa00d2e1
	cmp      r1, r0                   ; 02113C40 000051e1
	ldrge    r0, [r2]                 ; 02113C44 000092a5
	orrge    r0, r0, #4               ; 02113C48 040080a3
	strge    r0, [r2]                 ; 02113C4C 000082a5
	add      sp, sp, #8               ; 02113C50 08d08de2
	pop      {r3, r4, r5, pc}         ; 02113C54 3880bde8
	.word    0x0000099A          ; 02113C58


Sub_02113C5C::
; Contains a loop
; arm at 0x02113C5C, 0xA4 bytes
; calls: FarmGetCount, Sub_020AEB70, Sub_020AE97C, RandRange
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02113C5C f0412de9
	sub      sp, sp, #8               ; 02113C60 08d04de2
	mvn      r5, #0                   ; 02113C64 0050e0e3
	bl       FarmGetCount             ; 02113C68 eb6afeeb
	mov      r6, r0                   ; 02113C6C 0060a0e1
	cmp      r6, #0                   ; 02113C70 000056e3
	ble      .loc_02113CF4            ; 02113C74 1e0000da
	mov      r8, #0                   ; 02113C78 0080a0e3
	mov      r7, r8                   ; 02113C7C 0870a0e1
	ble      .loc_02113CBC            ; 02113C80 0d0000da
	add      r4, sp, #0               ; 02113C84 00408de2
.loc_02113C88:
	mov      r0, r7                   ; 02113C88 0700a0e1
	bl       Sub_020AEB70             ; 02113C8C b76bfeeb
	cmp      r0, r5                   ; 02113C90 050050e1
	beq      .loc_02113CB0            ; 02113C94 0500000a
	mov      r0, r7                   ; 02113C98 0700a0e1
	bl       Sub_020AE97C             ; 02113C9C 366bfeeb
	cmp      r0, #0                   ; 02113CA0 000050e3
	lslgt    r0, r8, #1               ; 02113CA4 8800a0c1
	strhgt   r7, [r4, r0]             ; 02113CA8 b07084c1
	addgt    r8, r8, #1               ; 02113CAC 018088c2
.loc_02113CB0:
	add      r7, r7, #1               ; 02113CB0 017087e2
	cmp      r7, r6                   ; 02113CB4 060057e1
	blt      .loc_02113C88            ; 02113CB8 f2ffffba
.loc_02113CBC:
	cmp      r8, #0                   ; 02113CBC 000058e3
	ble      .loc_02113CE0            ; 02113CC0 060000da
	lsl      r0, r8, #0x10            ; 02113CC4 0808a0e1
	lsr      r0, r0, #0x10            ; 02113CC8 2008a0e1
	bl       RandRange                ; 02113CCC 4895fdeb
	add      r1, sp, #0               ; 02113CD0 00108de2
	lsl      r0, r0, #1               ; 02113CD4 8000a0e1
	ldrsh    r5, [r1, r0]             ; 02113CD8 f05091e1
	b        .loc_02113CF4            ; 02113CDC 040000ea
.loc_02113CE0:
	lsl      r0, r6, #0x10            ; 02113CE0 0608a0e1
	lsr      r0, r0, #0x10            ; 02113CE4 2008a0e1
	bl       RandRange                ; 02113CE8 4195fdeb
	lsl      r0, r0, #0x10            ; 02113CEC 0008a0e1
	asr      r5, r0, #0x10            ; 02113CF0 4058a0e1
.loc_02113CF4:
	mov      r0, r5                   ; 02113CF4 0500a0e1
	add      sp, sp, #8               ; 02113CF8 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02113CFC f081bde8


Sub_02113D00::
; Leaf function (calls nothing)
; arm at 0x02113D00, 0x4C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x3c]          ; 02113D00 3c009fe5
	ldr      r1, [r0, #4]             ; 02113D04 041090e5
	cmp      r1, #0                   ; 02113D08 000051e3
	moveq    r0, #0                   ; 02113D0C 0000a003
	bxeq     lr                       ; 02113D10 1eff2f01
	ldr      r0, [r1, #0x20]          ; 02113D14 200091e5
	cmp      r0, #0xc8                ; 02113D18 c80050e3
	ldreq    r0, [r1, #0x24]          ; 02113D1C 24009105
	cmneq    r0, #1                   ; 02113D20 01007003
	movne    r0, #0                   ; 02113D24 0000a013
	bxne     lr                       ; 02113D28 1eff2f11
	ldr      r1, [r1, #0x1c]          ; 02113D2C 1c1091e5
	ldr      r0, [pc, #0x10]          ; 02113D30 10009fe5
	tst      r1, r0                   ; 02113D34 000011e1
	moveq    r0, #1                   ; 02113D38 0100a003
	movne    r0, #0                   ; 02113D3C 0000a013
	bx       lr                       ; 02113D40 1eff2fe1
	.word    0x0223BBA0          ; 02113D44
	.word    0x4D880000          ; 02113D48


CacheMpu_02113D4C::
; General logic (not yet identified)
; arm at 0x02113D4C, 0x60 bytes, class: cache_mpu
; calls: CacheMpu_020AACFC, Sub_021141D8, MusicPlay
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02113D4C 10402de9
	mov      r4, r0                   ; 02113D50 0040a0e1
	ldr      r0, [r4, #8]             ; 02113D54 080094e5
	cmn      r0, #1                   ; 02113D58 010070e3
	popeq    {r4, pc}                 ; 02113D5C 1080bd08
	bl       #0x223ece8               ; 02113D60 e0ab04eb
	ldr      r1, [r4]                 ; 02113D64 001094e5
	tst      r1, #8                   ; 02113D68 080011e3
	beq      .loc_02113D84            ; 02113D6C 0400000a
	ldrsh    r1, [r0]                 ; 02113D70 f010d0e1
	mov      r2, #0                   ; 02113D74 0020a0e3
	ldr      r0, [r4, #4]             ; 02113D78 040094e5
	mov      r3, r2                   ; 02113D7C 0230a0e1
	bl       CacheMpu_020AACFC        ; 02113D80 dd5bfeeb
.loc_02113D84:
	mov      r0, r4                   ; 02113D84 0400a0e1
	bl       Sub_021141D8             ; 02113D88 120100eb
	ldr      r0, [r4]                 ; 02113D8C 000094e5
	tst      r0, #4                   ; 02113D90 040010e3
	ldrne    r0, [r4, #0xc]           ; 02113D94 0c009415
	cmnne    r0, #1                   ; 02113D98 01007013
	popeq    {r4, pc}                 ; 02113D9C 1080bd08
	bl       #0x223ed18               ; 02113DA0 dcab04eb
	bl       MusicPlay                ; 02113DA4 8de0fdeb
	pop      {r4, pc}                 ; 02113DA8 1080bde8


ScriptSub_02113DAC::
; Thunk/veneer: forwards control to another routine
; arm at 0x02113DAC, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02113DAC 1eff2fe1


FieldScreenClose::
; Leaf function (calls nothing)
; arm at 0x02113DB0, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x1c]          ; 02113DB0 1c109fe5
	ldr      r2, [r1, #4]             ; 02113DB4 042091e5
	cmp      r2, #0                   ; 02113DB8 000052e3
	andne    r0, r0, #1               ; 02113DBC 01000012
	ldrne    r1, [r2, #0x1c]          ; 02113DC0 1c109215
	orrne    r0, r0, #0x40000000      ; 02113DC4 01018013
	orrne    r0, r1, r0               ; 02113DC8 00008111
	strne    r0, [r2, #0x1c]          ; 02113DCC 1c008215
	bx       lr                       ; 02113DD0 1eff2fe1
	.word    0x0223BBA0          ; 02113DD4


FieldScreenIsClosed::
; Leaf function (calls nothing)
; arm at 0x02113DD8, 0x1C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02113DD8 10009fe5
	ldr      r0, [r0, #4]             ; 02113DDC 040090e5
	cmp      r0, #0                   ; 02113DE0 000050e3
	moveq    r0, #1                   ; 02113DE4 0100a003
	movne    r0, #0                   ; 02113DE8 0000a013
	bx       lr                       ; 02113DEC 1eff2fe1
	.word    0x0223BBA0          ; 02113DF0


FieldScreenIsReady::
; Leaf function (calls nothing)
; arm at 0x02113DF4, 0x2C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02113DF4 20009fe5
	ldr      r0, [r0, #4]             ; 02113DF8 040090e5
	cmp      r0, #0                   ; 02113DFC 000050e3
	moveq    r0, #0                   ; 02113E00 0000a003
	bxeq     lr                       ; 02113E04 1eff2f01
	ldr      r0, [r0, #0x20]          ; 02113E08 200090e5
	cmp      r0, #0xc8                ; 02113E0C c80050e3
	moveq    r0, #1                   ; 02113E10 0100a003
	movne    r0, #0                   ; 02113E14 0000a013
	bx       lr                       ; 02113E18 1eff2fe1
	.word    0x0223BBA0          ; 02113E1C


FieldScreenShowPanel::
; General logic (not yet identified)
; arm at 0x02113E20, 0x12C bytes
; calls: BgSetScroll, Sub_02087A8C, Sub_0207FE74, BgSetPriorities, Sub_02114434, Sub_02114604, GfxDrawClipped, BlendOff
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02113E20 f0412de9
	sub      sp, sp, #0x10            ; 02113E24 10d04de2
	ldr      r6, [pc, #0x110]         ; 02113E28 10619fe5
	mov      r7, r0                   ; 02113E2C 0070a0e1
	ldr      r0, [r6, #4]             ; 02113E30 040096e5
	cmp      r0, #0                   ; 02113E34 000050e3
	addeq    sp, sp, #0x10            ; 02113E38 10d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 02113E3C f081bd08
	mov      r5, #1                   ; 02113E40 0150a0e3
	mov      r4, #0                   ; 02113E44 0040a0e3
	mov      r0, r5                   ; 02113E48 0500a0e1
	mov      r1, r5                   ; 02113E4C 0510a0e1
	mov      r2, r4                   ; 02113E50 0420a0e1
	mov      r3, r4                   ; 02113E54 0430a0e1
	bl       BgSetScroll              ; 02113E58 3caffdeb
	cmp      r7, #0                   ; 02113E5C 000057e3
	beq      .loc_02113EE4            ; 02113E60 1f00000a
	ldr      r6, [r6, #4]             ; 02113E64 046096e5
	mov      r1, #0xd                 ; 02113E68 0d10a0e3
	ldrh     r2, [r6, #0x82]          ; 02113E6C b228d6e1
	; ptr 0x0215C0D0
	ldr      r0, [pc, #0xcc]          ; 02113E70 cc009fe5
	mov      r8, #3                   ; 02113E74 0380a0e3
	str      r2, [sp]                 ; 02113E78 00208de5
	str      r1, [sp, #4]             ; 02113E7C 04108de5
	str      r0, [sp, #8]             ; 02113E80 08008de5
	ldr      r7, [pc, #0xbc]          ; 02113E84 bc709fe5
	mov      r0, r8                   ; 02113E88 0800a0e1
	mov      r1, r5                   ; 02113E8C 0510a0e1
	mov      r2, r5                   ; 02113E90 0520a0e1
	mov      r3, #0x78                ; 02113E94 7830a0e3
	str      r7, [sp, #0xc]           ; 02113E98 0c708de5
	bl       Sub_02087A8C             ; 02113E9C facefdeb
	mov      r7, #2                   ; 02113EA0 0270a0e3
	mov      r0, r5                   ; 02113EA4 0500a0e1
	mov      r1, r7                   ; 02113EA8 0710a0e1
	mov      r2, #0x23                ; 02113EAC 2320a0e3
	bl       Sub_0207FE74             ; 02113EB0 efaffdeb
	mov      r0, r5                   ; 02113EB4 0500a0e1
	str      r8, [sp]                 ; 02113EB8 00808de5
	mov      r1, r4                   ; 02113EBC 0410a0e1
	mov      r2, r5                   ; 02113EC0 0520a0e1
	mov      r3, r7                   ; 02113EC4 0730a0e1
	bl       BgSetPriorities          ; 02113EC8 72affdeb
	ldr      r0, [r6, #0x8c]          ; 02113ECC 8c0096e5
	bl       Sub_02114434             ; 02113ED0 570100eb
	mov      r0, r4                   ; 02113ED4 0400a0e1
	bl       Sub_02114604             ; 02113ED8 c90100eb
	add      sp, sp, #0x10            ; 02113EDC 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02113EE0 f081bde8
.loc_02113EE4:
	mov      r0, #0x20                ; 02113EE4 2000a0e3
	str      r0, [sp]                 ; 02113EE8 00008de5
	str      r0, [sp, #4]             ; 02113EEC 04008de5
	mov      r0, r5                   ; 02113EF0 0500a0e1
	mov      r1, r5                   ; 02113EF4 0510a0e1
	mov      r2, r4                   ; 02113EF8 0420a0e1
	mov      r3, r4                   ; 02113EFC 0430a0e1
	str      r4, [sp, #8]             ; 02113F00 08408de5
	bl       GfxDrawClipped           ; 02113F04 7aa5fdeb
	mov      r6, #2                   ; 02113F08 0260a0e3
	mov      ip, #3                   ; 02113F0C 03c0a0e3
	mov      r0, r5                   ; 02113F10 0500a0e1
	mov      r1, r5                   ; 02113F14 0510a0e1
	mov      r2, r4                   ; 02113F18 0420a0e1
	mov      r3, r6                   ; 02113F1C 0630a0e1
	str      ip, [sp]                 ; 02113F20 00c08de5
	bl       BgSetPriorities          ; 02113F24 5baffdeb
	mov      r0, r5                   ; 02113F28 0500a0e1
	bl       BlendOff                 ; 02113F2C 06b0fdeb
	sub      r0, r6, #3               ; 02113F30 030046e2
	bl       Sub_02114604             ; 02113F34 b20100eb
	add      sp, sp, #0x10            ; 02113F38 10d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02113F3C f081bde8
	.word    0x0223BBA0          ; 02113F40
	.word    0x0215C0D0          ; 02113F44
	.word    0x0223BBA8          ; 02113F48


FieldScreenSetFlags::
; Leaf function (calls nothing)
; arm at 0x02113F4C, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 02113F4C 14109fe5
	ldr      r2, [r1, #4]             ; 02113F50 042091e5
	cmp      r2, #0                   ; 02113F54 000052e3
	ldrne    r1, [r2, #0x1c]          ; 02113F58 1c109215
	orrne    r0, r1, r0               ; 02113F5C 00008111
	strne    r0, [r2, #0x1c]          ; 02113F60 1c008215
	bx       lr                       ; 02113F64 1eff2fe1
	.word    0x0223BBA0          ; 02113F68


Sub_02113F6C::
; Leaf function (calls nothing)
; arm at 0x02113F6C, 0x2C bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0x20]          ; 02113F6C 20009fe5
	ldr      r0, [r0, #4]             ; 02113F70 040090e5
	cmp      r0, #0                   ; 02113F74 000050e3
	moveq    r0, #1                   ; 02113F78 0100a003
	bxeq     lr                       ; 02113F7C 1eff2f01
	ldr      r0, [r0, #0x1c]          ; 02113F80 1c0090e5
	tst      r0, #0xc000000           ; 02113F84 030310e3
	moveq    r0, #1                   ; 02113F88 0100a003
	movne    r0, #0                   ; 02113F8C 0000a013
	bx       lr                       ; 02113F90 1eff2fe1
	.word    0x0223BBA0          ; 02113F94


ScriptSub_02113F98::
; Thunk/veneer: forwards control to another routine
; arm at 0x02113F98, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 02113F98 04109fe5
	str      r0, [r1]                 ; 02113F9C 000081e5
	bx       lr                       ; 02113FA0 1eff2fe1
	.word    0x0223BBA0          ; 02113FA4


Sub_02113FA8::
; Leaf function (calls nothing)
; arm at 0x02113FA8, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02113FA8 10009fe5
	ldr      r0, [r0]                 ; 02113FAC 000090e5
	cmp      r0, #0                   ; 02113FB0 000050e3
	moveq    r0, #1                   ; 02113FB4 0100a003
	movne    r0, #0                   ; 02113FB8 0000a013
	bx       lr                       ; 02113FBC 1eff2fe1
	.word    0x0223BBA0          ; 02113FC0


Sub_02113FC4::
; Leaf function (calls nothing)
; arm at 0x02113FC4, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02113FC4 08009fe5
	mov      r1, #0                   ; 02113FC8 0010a0e3
	str      r1, [r0]                 ; 02113FCC 001080e5
	bx       lr                       ; 02113FD0 1eff2fe1
	.word    0x0223BBA0          ; 02113FD4


Thunk_02113FD8::
; Thunk/veneer: forwards control to another routine
; arm at 0x02113FD8, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02113FD8 04009fe5
	ldr      r0, [r0]                 ; 02113FDC 000090e5
	bx       lr                       ; 02113FE0 1eff2fe1
	.word    0x0223BBA0          ; 02113FE4


Sub_02113FE8::
; Uses multiply instructions
; Contains a loop
; arm at 0x02113FE8, 0xEC bytes
; calls: ActorCreate
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02113FE8 f8402de9
	sub      sp, sp, #0x28            ; 02113FEC 28d04de2
	mov      r7, r0                   ; 02113FF0 0070a0e1
	ldr      lr, [r7, #0x158]         ; 02113FF4 58e197e5
	mov      r4, #0                   ; 02113FF8 0040a0e3
	cmp      lr, #0                   ; 02113FFC 00005ee3
	addle    sp, sp, #0x28            ; 02114000 28d08dd2
	pople    {r3, r4, r5, r6, r7, pc} ; 02114004 f880bdd8
	mov      r0, #0x1c                ; 02114008 1c00a0e3
.loc_0211400C:
	mul      r6, r4, r0               ; 0211400C 940006e0
	add      r5, r7, r6               ; 02114010 065087e0
	ldr      r3, [r5, #0x14]          ; 02114014 143095e5
	tst      r3, #1                   ; 02114018 010013e3
	ldrne    r5, [r5, #0x1c]          ; 0211401C 1c509515
	cmpne    r5, #0                   ; 02114020 00005513
	beq      .loc_021140BC            ; 02114024 2400000a
	ldr      r3, [r5, #4]             ; 02114028 043095e5
	ldr      ip, [r5]                 ; 0211402C 00c095e5
	cmp      r3, r2                   ; 02114030 020053e1
	cmpeq    ip, r1                   ; 02114034 01005c01
	bne      .loc_021140BC            ; 02114038 1f00001a
	bl       #0x223ecfc               ; 0211403C 2eab04eb
	add      r1, r7, #0x18            ; 02114040 181087e2
	add      ip, r4, #8               ; 02114044 08c084e2
	ldr      r3, [pc, #0x80]          ; 02114048 80309fe5
	str      ip, [r1, r6]             ; 0211404C 06c081e7
	str      r3, [sp, #4]             ; 02114050 04308de5
	rsb      r2, r4, #7               ; 02114054 072064e2
	ldrsh    r4, [r5, #0xc]           ; 02114058 fc40d5e1
	lsl      r3, r2, #2               ; 0211405C 0231a0e1
	add      r2, r0, r2, lsl #2       ; 02114060 022180e0
	str      r4, [sp]                 ; 02114064 00408de5
	ldrsh    r0, [r0, r3]             ; 02114068 f30090e1
	mov      r4, #4                   ; 0211406C 0440a0e3
	mov      r3, #7                   ; 02114070 0730a0e3
	str      r0, [sp, #8]             ; 02114074 08008de5
	ldrsh    r5, [r2, #2]             ; 02114078 f250d2e1
	mov      r0, #2                   ; 0211407C 0200a0e3
	add      r2, sp, #0               ; 02114080 00208de2
	str      r5, [sp, #0xc]           ; 02114084 0c508de5
	str      r4, [sp, #0x10]          ; 02114088 10408de5
	str      r3, [sp, #0x14]          ; 0211408C 14308de5
	str      r0, [sp, #0x18]          ; 02114090 18008de5
	ldr      r0, [r7, #4]             ; 02114094 040097e5
	ldr      r1, [r1, r6]             ; 02114098 061091e7
	bl       ActorCreate              ; 0211409C 6e5cfeeb
	add      r1, r7, #0x14            ; 021140A0 141087e2
	ldr      r0, [r1, r6]             ; 021140A4 060091e7
	add      sp, sp, #0x28            ; 021140A8 28d08de2
	orr      r0, r0, #4               ; 021140AC 040080e3
	bic      r0, r0, #8               ; 021140B0 0800c0e3
	str      r0, [r1, r6]             ; 021140B4 060081e7
	pop      {r3, r4, r5, r6, r7, pc} ; 021140B8 f880bde8
.loc_021140BC:
	add      r4, r4, #1               ; 021140BC 014084e2
	cmp      r4, lr                   ; 021140C0 0e0054e1
	blt      .loc_0211400C            ; 021140C4 d0ffffba
	add      sp, sp, #0x28            ; 021140C8 28d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 021140CC f880bde8
	.word    0x0000C006          ; 021140D0


Sub_021140D4::
; Uses multiply instructions
; Contains a loop
; arm at 0x021140D4, 0x7C bytes
; calls: ActorRemove
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 021140D4 f8402de9
	mov      r5, r0                   ; 021140D8 0050a0e1
	ldr      r7, [r5, #0x158]         ; 021140DC 587195e5
	mov      r6, #0                   ; 021140E0 0060a0e3
	cmp      r7, #0                   ; 021140E4 000057e3
	pople    {r3, r4, r5, r6, r7, pc} ; 021140E8 f880bdd8
	mov      r0, #0x1c                ; 021140EC 1c00a0e3
.loc_021140F0:
	mul      r4, r6, r0               ; 021140F0 960004e0
	add      lr, r5, r4               ; 021140F4 04e085e0
	ldr      r3, [lr, #0x14]          ; 021140F8 14309ee5
	tst      r3, #4                   ; 021140FC 040013e3
	beq      .loc_02114140            ; 02114100 0e00000a
	ldr      ip, [lr, #0x1c]          ; 02114104 1cc09ee5
	ldr      r3, [ip, #4]             ; 02114108 04309ce5
	ldr      ip, [ip]                 ; 0211410C 00c09ce5
	cmp      r3, r2                   ; 02114110 020053e1
	cmpeq    ip, r1                   ; 02114114 01005c01
	bne      .loc_02114140            ; 02114118 0800001a
	ldr      r0, [r5, #4]             ; 0211411C 040095e5
	ldr      r1, [lr, #0x18]          ; 02114120 18109ee5
	bl       ActorRemove              ; 02114124 655cfeeb
	add      r1, r5, #0x14            ; 02114128 141085e2
	ldr      r0, [r1, r4]             ; 0211412C 040091e7
	bic      r0, r0, #4               ; 02114130 0400c0e3
	orr      r0, r0, #8               ; 02114134 080080e3
	str      r0, [r1, r4]             ; 02114138 040081e7
	pop      {r3, r4, r5, r6, r7, pc} ; 0211413C f880bde8
.loc_02114140:
	add      r6, r6, #1               ; 02114140 016086e2
	cmp      r6, r7                   ; 02114144 070056e1
	blt      .loc_021140F0            ; 02114148 e8ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 0211414C f880bde8


Sub_02114150::
; Contains a loop
; arm at 0x02114150, 0x88 bytes
; calls: Thunk_020AEFBC, ActorSetFrame
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02114150 f0412de9
	mov      r5, #0                   ; 02114154 0050a0e3
	mov      r6, r0                   ; 02114158 0060a0e1
	mov      r8, r5                   ; 0211415C 0580a0e1
	mov      r4, #1                   ; 02114160 0140a0e3
	mvn      r7, #0                   ; 02114164 0070e0e3
.loc_02114168:
	add      r1, r6, r5, lsl #4       ; 02114168 051286e0
	ldr      r0, [r1, #0xf4]          ; 0211416C f40091e5
	cmp      r0, #0                   ; 02114170 000050e3
	beq      .loc_021141C8            ; 02114174 1300000a
	ldrsh    r1, [r1, #0xfc]          ; 02114178 fc1fd1e1
	ldr      r0, [r6, #0x10]          ; 0211417C 100096e5
	bl       Thunk_020AEFBC           ; 02114180 8d6bfeeb
	cmp      r1, #0                   ; 02114184 000051e3
	cmpeq    r0, #0                   ; 02114188 00005003
	add      r1, r6, r5, lsl #4       ; 0211418C 051286e0
	ldr      r0, [r1, #0xf4]          ; 02114190 f40091e5
	movne    r2, r4                   ; 02114194 0420a011
	orrne    r0, r0, #2               ; 02114198 02008013
	biceq    r0, r0, #2               ; 0211419C 0200c003
	str      r0, [r1, #0xf4]          ; 021141A0 f40081e5
	add      r1, r6, r5, lsl #4       ; 021141A4 051286e0
	ldr      r0, [r1, #0xf4]          ; 021141A8 f40091e5
	moveq    r2, r8                   ; 021141AC 0820a001
	tst      r0, #4                   ; 021141B0 040010e3
	beq      .loc_021141C8            ; 021141B4 0300000a
	ldr      r0, [r6, #4]             ; 021141B8 040096e5
	ldr      r1, [r1, #0xf8]          ; 021141BC f81091e5
	mov      r3, r7                   ; 021141C0 0730a0e1
	bl       ActorSetFrame            ; 021141C4 c75cfeeb
.loc_021141C8:
	add      r5, r5, #1               ; 021141C8 015085e2
	cmp      r5, #6                   ; 021141CC 060055e3
	blt      .loc_02114168            ; 021141D0 e4ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 021141D4 f081bde8


Sub_021141D8::
; Uses multiply instructions
; Contains a loop
; arm at 0x021141D8, 0x25C bytes
; calls: ObjCreate, ObjFlagsSet, ActorCreate, Thunk_020AF0C0, ItemGetRecord
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 021141D8 f84f2de9
	sub      sp, sp, #0x50            ; 021141DC 50d04de2
	mov      sl, r0                   ; 021141E0 00a0a0e1
	bl       #0x223ecfc               ; 021141E4 c4aa04eb
	ldr      r1, [sl]                 ; 021141E8 00109ae5
	mov      r6, r0                   ; 021141EC 0060a0e1
	tst      r1, #0x10                ; 021141F0 100011e3
	beq      .loc_02114364            ; 021141F4 5a00000a
	ldr      r1, [sl, #0x164]         ; 021141F8 64119ae5
	mvn      r0, #0                   ; 021141FC 0000e0e3
	cmp      r1, r0                   ; 02114200 000051e1
	bne      .loc_02114254            ; 02114204 1200001a
	add      r1, r0, #0x3e8           ; 02114208 fa1f80e2
	mov      r3, #0                   ; 0211420C 0030a0e3
	mov      r2, #0x65                ; 02114210 6520a0e3
	mov      r4, #2                   ; 02114214 0240a0e3
	add      r0, sp, #4               ; 02114218 04008de2
	str      r2, [sp, #4]             ; 0211421C 04208de5
	str      r1, [sp, #8]             ; 02114220 08108de5
	str      r1, [sp, #0xc]           ; 02114224 0c108de5
	str      r3, [sp, #0x14]          ; 02114228 14308de5
	strb     r3, [sp, #0x1c]          ; 0211422C 1c30cde5
	strb     r4, [sp, #0x1d]          ; 02114230 1d40cde5
	str      r0, [sp]                 ; 02114234 00008de5
	ldrb     r2, [sl, #0x168]         ; 02114238 6821dae5
	ldr      r1, [sl, #4]             ; 0211423C 04109ae5
	mov      r0, #0x7b                ; 02114240 7b00a0e3
	bl       ObjCreate                ; 02114244 d8c1fdeb
	mov      r1, r4                   ; 02114248 0410a0e1
	str      r0, [sl, #0x164]         ; 0211424C 64018ae5
	bl       ObjFlagsSet              ; 02114250 8bc3fdeb
.loc_02114254:
	ldr      fp, [pc, #0x1d4]         ; 02114254 d4b19fe5
	mov      r7, #0                   ; 02114258 0070a0e3
	add      r4, sl, #0x100           ; 0211425C 014c8ae2
	orr      r5, fp, #0x4000          ; 02114260 01598be3
.loc_02114264:
	mov      r0, #0x1c                ; 02114264 1c00a0e3
	mla      sb, r7, r0, sl           ; 02114268 97a029e0
	ldr      r8, [sb, #0x1c]          ; 0211426C 1c8099e5
	cmp      r8, #0                   ; 02114270 000058e3
	beq      .loc_02114358            ; 02114274 3700000a
	ldr      r1, [r8, #0x24]          ; 02114278 241098e5
	tst      r1, #0x10                ; 0211427C 100011e3
	beq      .loc_02114290            ; 02114280 0200000a
	ldr      r0, [sl]                 ; 02114284 00009ae5
	tst      r0, #0x40                ; 02114288 400010e3
	beq      .loc_0211432C            ; 0211428C 2600000a
.loc_02114290:
	tst      r1, #4                   ; 02114290 040011e3
	beq      .loc_021142A4            ; 02114294 0200000a
	ldr      r0, [sl]                 ; 02114298 00009ae5
	tst      r0, #0x80                ; 0211429C 800010e3
	beq      .loc_02114358            ; 021142A0 2c00000a
.loc_021142A4:
	add      r0, r7, #8               ; 021142A4 080087e2
	str      r0, [sb, #0x18]          ; 021142A8 180089e5
	str      fp, [sp, #0x2c]          ; 021142AC 2cb08de5
	ldrsh    r1, [r8, #0xc]           ; 021142B0 fc10d8e1
	rsb      r2, r7, #7               ; 021142B4 072067e2
	lsl      r0, r2, #2               ; 021142B8 0201a0e1
	str      r1, [sp, #0x28]          ; 021142BC 28108de5
	ldrsh    r1, [r6, r0]             ; 021142C0 f01096e1
	add      r0, r6, r2, lsl #2       ; 021142C4 020186e0
	add      r2, sp, #0x28            ; 021142C8 28208de2
	str      r1, [sp, #0x30]          ; 021142CC 30108de5
	ldrsh    r0, [r0, #2]             ; 021142D0 f200d0e1
	str      r0, [sp, #0x34]          ; 021142D4 34008de5
	mov      r0, #4                   ; 021142D8 0400a0e3
	str      r0, [sp, #0x38]          ; 021142DC 38008de5
	mov      r0, #7                   ; 021142E0 0700a0e3
	str      r0, [sp, #0x3c]          ; 021142E4 3c008de5
	mov      r0, #2                   ; 021142E8 0200a0e3
	str      r0, [sp, #0x40]          ; 021142EC 40008de5
	ldr      r0, [r8, #0x24]          ; 021142F0 240098e5
	tst      r0, #1                   ; 021142F4 010010e3
	streq    r5, [sp, #0x2c]          ; 021142F8 2c508d05
	ldr      r0, [sl, #4]             ; 021142FC 04009ae5
	ldr      r1, [sb, #0x18]          ; 02114300 181099e5
	bl       ActorCreate              ; 02114304 d45bfeeb
	ldr      r0, [sb, #0x14]          ; 02114308 140099e5
	orr      r0, r0, #4               ; 0211430C 040080e3
	str      r0, [sb, #0x14]          ; 02114310 140089e5
	ldr      r0, [r8, #0x24]          ; 02114314 240098e5
	tst      r0, #2                   ; 02114318 020010e3
	strne    r8, [sl, #0x15c]         ; 0211431C 5c818a15
	ldrne    r0, [sb, #0x18]          ; 02114320 18009915
	strhne   r0, [r4, #0x60]          ; 02114324 b006c411
	b        .loc_02114358            ; 02114328 0a0000ea
.loc_0211432C:
	ldr      r0, [sl, #0x10]          ; 0211432C 10009ae5
	ldm      r8, {r1, r2}             ; 02114330 060098e8
	bl       Thunk_020AF0C0           ; 02114334 616bfeeb
	ldrsh    r1, [r0, #2]             ; 02114338 f210d0e1
	ldr      r0, [sl, #0x10]          ; 0211433C 10009ae5
	bl       #0x22475dc               ; 02114340 a5cc04eb
	add      r0, r0, #0x10            ; 02114344 100080e2
	str      r0, [sb, #0x18]          ; 02114348 180089e5
	ldr      r0, [sb, #0x14]          ; 0211434C 140099e5
	orr      r0, r0, #8               ; 02114350 080080e3
	str      r0, [sb, #0x14]          ; 02114354 140089e5
.loc_02114358:
	add      r7, r7, #1               ; 02114358 017087e2
	cmp      r7, #8                   ; 0211435C 080057e3
	blt      .loc_02114264            ; 02114360 bfffffba
.loc_02114364:
	ldr      r0, [sl]                 ; 02114364 00009ae5
	tst      r0, #0x20                ; 02114368 200010e3
	beq      .loc_0211441C            ; 0211436C 2a00000a
	mov      sb, #0                   ; 02114370 0090a0e3
	mov      r8, #0x29                ; 02114374 2980a0e3
	mov      r5, sb                   ; 02114378 0950a0e1
	mov      r7, #1                   ; 0211437C 0170a0e3
	mov      fp, #7                   ; 02114380 07b0a0e3
	mvn      r4, #0                   ; 02114384 0040e0e3
.loc_02114388:
	add      r0, sl, sb, lsl #4       ; 02114388 09028ae0
	ldrsh    r0, [r0, #0xfc]          ; 0211438C fc0fd0e1
	cmp      r0, r4                   ; 02114390 040050e1
	beq      .loc_02114410            ; 02114394 1d00000a
	bl       ItemGetRecord            ; 02114398 5161feeb
	add      r2, sb, #0x10            ; 0211439C 102089e2
	add      r1, sl, sb, lsl #4       ; 021143A0 09128ae0
	str      r2, [r1, #0xf8]          ; 021143A4 f82081e5
	str      r8, [sp, #0x2c]          ; 021143A8 2c808de5
	ldr      r2, [r0, #0xc]           ; 021143AC 0c2090e5
	rsb      r0, sb, #5               ; 021143B0 050069e2
	ldrsh    r3, [r2, #0x10]          ; 021143B4 f031d2e1
	add      r2, r6, r0, lsl #2       ; 021143B8 002186e0
	str      r3, [sp, #0x28]          ; 021143BC 28308de5
	ldrsh    r0, [r2, #0x24]          ; 021143C0 f402d2e1
	str      r0, [sp, #0x30]          ; 021143C4 30008de5
	ldrsh    r0, [r2, #0x26]          ; 021143C8 f602d2e1
	add      r2, sp, #0x28            ; 021143CC 28208de2
	str      r0, [sp, #0x34]          ; 021143D0 34008de5
	ldr      r0, [r1, #0xf4]          ; 021143D4 f40091e5
	add      r1, sl, sb, lsl #4       ; 021143D8 09128ae0
	tst      r0, #2                   ; 021143DC 020010e3
	strne    r7, [sp, #0x38]          ; 021143E0 38708d15
	mov      r0, #2                   ; 021143E4 0200a0e3
	streq    r5, [sp, #0x38]          ; 021143E8 38508d05
	str      fp, [sp, #0x3c]          ; 021143EC 3cb08de5
	str      r0, [sp, #0x40]          ; 021143F0 40008de5
	ldr      r0, [sl, #4]             ; 021143F4 04009ae5
	ldr      r1, [r1, #0xf8]          ; 021143F8 f81091e5
	bl       ActorCreate              ; 021143FC 965bfeeb
	add      r1, sl, sb, lsl #4       ; 02114400 09128ae0
	ldr      r0, [r1, #0xf4]          ; 02114404 f40091e5
	orr      r0, r0, #4               ; 02114408 040080e3
	str      r0, [r1, #0xf4]          ; 0211440C f40081e5
.loc_02114410:
	add      sb, sb, #1               ; 02114410 019089e2
	cmp      sb, #6                   ; 02114414 060059e3
	blt      .loc_02114388            ; 02114418 daffffba
.loc_0211441C:
	ldr      r0, [sl]                 ; 0211441C 00009ae5
	bic      r0, r0, #0x30            ; 02114420 3000c0e3
	str      r0, [sl]                 ; 02114424 00008ae5
	add      sp, sp, #0x50            ; 02114428 50d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0211442C f88fbde8
	.word    0x00008006          ; 02114430


Sub_02114434::
; Uses multiply instructions
; Contains a loop
; arm at 0x02114434, 0x11C bytes
; calls: ActorRemove, ObjDestroy, ActorExists
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02114434 f8402de9
	mov      r4, r0                   ; 02114438 0040a0e1
	ldr      r0, [r4]                 ; 0211443C 000094e5
	tst      r0, #0x100               ; 02114440 010c10e3
	bne      .loc_021144B4            ; 02114444 1a00001a
	mov      r6, #0                   ; 02114448 0060a0e3
	mov      r5, #0x1c                ; 0211444C 1c50a0e3
.loc_02114450:
	mla      r7, r6, r5, r4           ; 02114450 964527e0
	ldr      r0, [r7, #0x14]          ; 02114454 140097e5
	tst      r0, #1                   ; 02114458 010010e3
	beq      .loc_02114480            ; 0211445C 0700000a
	tst      r0, #4                   ; 02114460 040010e3
	beq      .loc_02114480            ; 02114464 0500000a
	ldr      r0, [r4, #4]             ; 02114468 040094e5
	ldr      r1, [r7, #0x18]          ; 0211446C 181097e5
	bl       ActorRemove              ; 02114470 925bfeeb
	ldr      r0, [r7, #0x14]          ; 02114474 140097e5
	bic      r0, r0, #4               ; 02114478 0400c0e3
	str      r0, [r7, #0x14]          ; 0211447C 140087e5
.loc_02114480:
	add      r6, r6, #1               ; 02114480 016086e2
	cmp      r6, #8                   ; 02114484 080056e3
	blt      .loc_02114450            ; 02114488 f0ffffba
	ldr      r0, [r4, #0x164]         ; 0211448C 640194e5
	mvn      r5, #0                   ; 02114490 0050e0e3
	cmp      r0, r5                   ; 02114494 050050e1
	beq      .loc_021144B4            ; 02114498 0500000a
	bl       ObjDestroy               ; 0211449C 40c2fdeb
	add      r0, r4, #0x100           ; 021144A0 010c84e2
	mov      r1, #0                   ; 021144A4 0010a0e3
	str      r5, [r4, #0x164]         ; 021144A8 645184e5
	str      r1, [r4, #0x15c]         ; 021144AC 5c1184e5
	strh     r5, [r0, #0x60]          ; 021144B0 b056c0e1
.loc_021144B4:
	ldr      r0, [r4]                 ; 021144B4 000094e5
	tst      r0, #0x200               ; 021144B8 020c10e3
	bne      .loc_02114504            ; 021144BC 1000001a
	mov      r5, #0                   ; 021144C0 0050a0e3
.loc_021144C4:
	add      r1, r4, r5, lsl #4       ; 021144C4 051284e0
	ldr      r0, [r1, #0xf4]          ; 021144C8 f40091e5
	tst      r0, #1                   ; 021144CC 010010e3
	beq      .loc_021144F8            ; 021144D0 0800000a
	tst      r0, #4                   ; 021144D4 040010e3
	beq      .loc_021144F8            ; 021144D8 0600000a
	ldr      r0, [r4, #4]             ; 021144DC 040094e5
	ldr      r1, [r1, #0xf8]          ; 021144E0 f81091e5
	bl       ActorRemove              ; 021144E4 755bfeeb
	add      r1, r4, r5, lsl #4       ; 021144E8 051284e0
	ldr      r0, [r1, #0xf4]          ; 021144EC f40091e5
	bic      r0, r0, #4               ; 021144F0 0400c0e3
	str      r0, [r1, #0xf4]          ; 021144F4 f40081e5
.loc_021144F8:
	add      r5, r5, #1               ; 021144F8 015085e2
	cmp      r5, #6                   ; 021144FC 060055e3
	blt      .loc_021144C4            ; 02114500 efffffba
.loc_02114504:
	ldr      r0, [r4]                 ; 02114504 000094e5
	tst      r0, #0x400               ; 02114508 010b10e3
	bne      .loc_02114540            ; 0211450C 0b00001a
	mov      r5, #8                   ; 02114510 0850a0e3
.loc_02114514:
	ldr      r0, [r4, #4]             ; 02114514 040094e5
	mov      r1, r5                   ; 02114518 0510a0e1
	bl       ActorExists              ; 0211451C 875bfeeb
	cmp      r0, #0                   ; 02114520 000050e3
	beq      .loc_02114534            ; 02114524 0200000a
	ldr      r0, [r4, #4]             ; 02114528 040094e5
	mov      r1, r5                   ; 0211452C 0510a0e1
	bl       ActorRemove              ; 02114530 625bfeeb
.loc_02114534:
	add      r5, r5, #1               ; 02114534 015085e2
	cmp      r5, #0x1b                ; 02114538 1b0055e3
	ble      .loc_02114514            ; 0211453C f4ffffda
.loc_02114540:
	ldr      r0, [r4]                 ; 02114540 000094e5
	bic      r0, r0, #0x300           ; 02114544 030cc0e3
	str      r0, [r4]                 ; 02114548 000084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0211454C f880bde8


Sub_02114550::
; General logic (not yet identified)
; arm at 0x02114550, 0x98 bytes
; calls: ObjFlagsSet, ActorGetPos, ObjSetPosition, ObjFlagsClear
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02114550 70402de9
	sub      sp, sp, #8               ; 02114554 08d04de2
	mov      r4, r0                   ; 02114558 0040a0e1
	ldr      r0, [r4, #0x164]         ; 0211455C 640194e5
	mvn      r5, #0                   ; 02114560 0050e0e3
	cmp      r0, r5                   ; 02114564 050050e1
	addeq    sp, sp, #8               ; 02114568 08d08d02
	popeq    {r4, r5, r6, pc}         ; 0211456C 7080bd08
	mov      r6, #2                   ; 02114570 0260a0e3
	mov      r1, r6                   ; 02114574 0610a0e1
	bl       ObjFlagsSet              ; 02114578 c1c2fdeb
	ldr      r0, [r4, #0x15c]         ; 0211457C 5c0194e5
	cmp      r0, #0                   ; 02114580 000050e3
	addeq    sp, sp, #8               ; 02114584 08d08d02
	popeq    {r4, r5, r6, pc}         ; 02114588 7080bd08
	ldr      r0, [r0, #0x24]          ; 0211458C 240090e5
	tst      r0, #2                   ; 02114590 020010e3
	add      r0, r4, #0x100           ; 02114594 010c84e2
	moveq    r1, #0                   ; 02114598 0010a003
	addeq    sp, sp, #8               ; 0211459C 08d08d02
	streq    r1, [r4, #0x15c]         ; 021145A0 5c118405
	strheq   r5, [r0, #0x60]          ; 021145A4 b056c001
	popeq    {r4, r5, r6, pc}         ; 021145A8 7080bd08
	ldrsh    r1, [r0, #0x60]          ; 021145AC f016d0e1
	ldr      r0, [r4, #4]             ; 021145B0 040094e5
	add      r2, sp, #4               ; 021145B4 04208de2
	add      r3, sp, #0               ; 021145B8 00308de2
	bl       ActorGetPos              ; 021145BC 335cfeeb
	ldr      r2, [sp]                 ; 021145C0 00209de5
	ldr      r0, [r4, #0x164]         ; 021145C4 640194e5
	ldr      r1, [sp, #4]             ; 021145C8 04109de5
	sub      r2, r2, #0x20            ; 021145CC 202042e2
	bl       ObjSetPosition           ; 021145D0 23c2fdeb
	ldr      r0, [r4, #0x164]         ; 021145D4 640194e5
	mov      r1, r6                   ; 021145D8 0610a0e1
	bl       ObjFlagsClear            ; 021145DC b2c2fdeb
	add      sp, sp, #8               ; 021145E0 08d08de2
	pop      {r4, r5, r6, pc}         ; 021145E4 7080bde8


Sub_021145E8::
; Leaf function (calls nothing)
; arm at 0x021145E8, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 021145E8 10009fe5
	ldr      r0, [r0, #4]             ; 021145EC 040090e5
	cmp      r0, #0                   ; 021145F0 000050e3
	ldrne    r0, [r0, #0x2c]          ; 021145F4 2c009015
	mvneq    r0, #0                   ; 021145F8 0000e003
	bx       lr                       ; 021145FC 1eff2fe1
	.word    0x0223BBA0          ; 02114600


Sub_02114604::
; General logic (not yet identified)
; arm at 0x02114604, 0x70 bytes
; calls: ObjFlagsClear, ObjSetAnim, ObjFlagsSet
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02114604 10402de9
	ldr      r4, [pc, #0x60]          ; 02114608 60409fe5
	ldr      r1, [r4, #4]             ; 0211460C 041094e5
	cmp      r1, #0                   ; 02114610 000051e3
	popeq    {r4, pc}                 ; 02114614 1080bd08
	cmp      r0, #0                   ; 02114618 000050e3
	bne      .loc_02114640            ; 0211461C 0700001a
	ldr      r0, [r1, #0x90]          ; 02114620 900091e5
	mov      r1, #2                   ; 02114624 0210a0e3
	bl       ObjFlagsClear            ; 02114628 9fc2fdeb
	ldr      r0, [r4, #4]             ; 0211462C 040094e5
	mov      r1, #0                   ; 02114630 0010a0e3
	ldr      r0, [r0, #0x90]          ; 02114634 900090e5
	bl       ObjSetAnim               ; 02114638 30c2fdeb
	pop      {r4, pc}                 ; 0211463C 1080bde8
.loc_02114640:
	cmp      r0, #1                   ; 02114640 010050e3
	ldr      r0, [r1, #0x90]          ; 02114644 900091e5
	mov      r1, #2                   ; 02114648 0210a0e3
	bne      .loc_02114668            ; 0211464C 0500001a
	bl       ObjFlagsClear            ; 02114650 95c2fdeb
	ldr      r0, [r4, #4]             ; 02114654 040094e5
	mov      r1, #1                   ; 02114658 0110a0e3
	ldr      r0, [r0, #0x90]          ; 0211465C 900090e5
	bl       ObjSetAnim               ; 02114660 26c2fdeb
	pop      {r4, pc}                 ; 02114664 1080bde8
.loc_02114668:
	bl       ObjFlagsSet              ; 02114668 85c2fdeb
	pop      {r4, pc}                 ; 0211466C 1080bde8
	.word    0x0223BBA0          ; 02114670


Sub_02114674::
; General logic (not yet identified)
; arm at 0x02114674, 0x60 bytes
; calls: Sub_020AF050, Sub_0207EFDC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02114674 38402de9
	ldr      r1, [pc, #0x50]          ; 02114678 50109fe5
	mov      r5, r0                   ; 0211467C 0050a0e1
	ldr      r0, [r1, #4]             ; 02114680 040091e5
	cmp      r0, #0                   ; 02114684 000050e3
	popeq    {r3, r4, r5, pc}         ; 02114688 3880bd08
	cmn      r5, #1                   ; 0211468C 010075e3
	bne      .loc_0211469C            ; 02114690 0100001a
	bl       Sub_020AF050             ; 02114694 6d6afeeb
	rsb      r5, r0, #8               ; 02114698 085060e2
.loc_0211469C:
	ldr      r4, [pc, #0x2c]          ; 0211469C 2c409fe5
	ldr      r1, [r4, #4]             ; 021146A0 041094e5
	ldrsh    r0, [r1, #0x94]          ; 021146A4 f409d1e1
	cmp      r0, r5                   ; 021146A8 050050e1
	popeq    {r3, r4, r5, pc}         ; 021146AC 3880bd08
	mov      r2, r5                   ; 021146B0 0520a0e1
	add      r3, r1, #0x96            ; 021146B4 963081e2
	mov      r0, #1                   ; 021146B8 0100a0e3
	mov      r1, #0xd8                ; 021146BC d810a0e3
	bl       Sub_0207EFDC             ; 021146C0 45aafdeb
	ldr      r0, [r4, #4]             ; 021146C4 040094e5
	strh     r5, [r0, #0x94]          ; 021146C8 b459c0e1
	pop      {r3, r4, r5, pc}         ; 021146CC 3880bde8
	.word    0x0223BBA0          ; 021146D0


MenuSub_021146D4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x021146D4, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145EAC
	ldr      r2, [pc, #8]             ; 021146D4 08209fe5
	mov      r1, #0xa                 ; 021146D8 0a10a0e3
	mla      r0, r1, r0, r2           ; 021146DC 912020e0
	bx       lr                       ; 021146E0 1eff2fe1
	.word    0x02145EAC          ; 021146E4


Thunk_021146E8::
; Thunk/veneer: forwards control to another routine
; arm at 0x021146E8, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x02145F54
	ldr      r1, [pc, #4]             ; 021146E8 04109fe5
	add      r0, r1, r0, lsl #4       ; 021146EC 000281e0
	bx       lr                       ; 021146F0 1eff2fe1
	.word    0x02145F54          ; 021146F4


Sub_021146F8::
; Leaf function (calls nothing)
; arm at 0x021146F8, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145FC4
	ldr      r1, [pc, #8]             ; 021146F8 08109fe5
	lsl      r0, r0, #1               ; 021146FC 8000a0e1
	ldrsh    r0, [r1, r0]             ; 02114700 f00091e1
	bx       lr                       ; 02114704 1eff2fe1
	.word    0x02145FC4          ; 02114708


Sub_0211470C::
; Leaf function (calls nothing)
; arm at 0x0211470C, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145EE4
	ldr      r1, [pc, #8]             ; 0211470C 08109fe5
	lsl      r0, r0, #1               ; 02114710 8000a0e1
	ldrsh    r0, [r1, r0]             ; 02114714 f00091e1
	bx       lr                       ; 02114718 1eff2fe1
	.word    0x02145EE4          ; 0211471C


MenuSub_02114720::
; Thunk/veneer: forwards control to another routine
; arm at 0x02114720, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145F04
	ldr      r1, [pc, #4]             ; 02114720 04109fe5
	add      r0, r1, r0, lsl #4       ; 02114724 000281e0
	bx       lr                       ; 02114728 1eff2fe1
	.word    0x02145F04          ; 0211472C


MenuSub_02114730::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02114730, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145EC2
	ldr      r2, [pc, #8]             ; 02114730 08209fe5
	mov      r1, #0xe                 ; 02114734 0e10a0e3
	mla      r0, r1, r0, r2           ; 02114738 912020e0
	bx       lr                       ; 0211473C 1eff2fe1
	.word    0x02145EC2          ; 02114740


MenuSub_02114744::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02114744, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145ED0
	ldr      r2, [pc, #8]             ; 02114744 08209fe5
	mov      r1, #0xa                 ; 02114748 0a10a0e3
	mla      r0, r1, r0, r2           ; 0211474C 912020e0
	bx       lr                       ; 02114750 1eff2fe1
	.word    0x02145ED0          ; 02114754


MenuSub_02114758::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02114758, 0x14 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145EB6
	ldr      r2, [pc, #8]             ; 02114758 08209fe5
	mov      r1, #6                   ; 0211475C 0610a0e3
	mla      r0, r1, r0, r2           ; 02114760 912020e0
	bx       lr                       ; 02114764 1eff2fe1
	.word    0x02145EB6          ; 02114768


Sub_0211476C::
; General logic (not yet identified)
; arm at 0x0211476C, 0x24 bytes
; calls: ObjDestroy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0211476C 38402de9
	mov      r5, r0                   ; 02114770 0050a0e1
	ldr      r0, [r5]                 ; 02114774 000095e5
	mvn      r4, #0                   ; 02114778 0040e0e3
	cmp      r0, r4                   ; 0211477C 040050e1
	popeq    {r3, r4, r5, pc}         ; 02114780 3880bd08
	bl       ObjDestroy               ; 02114784 86c1fdeb
	str      r4, [r5]                 ; 02114788 004085e5
	pop      {r3, r4, r5, pc}         ; 0211478C 3880bde8


Sub_02114790::
; General logic (not yet identified)
; arm at 0x02114790, 0x54 bytes
; calls: Sub_0211476C, ObjCreate
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02114790 38402de9
	sub      sp, sp, #0x28            ; 02114794 28d04de2
	mov      r5, r0                   ; 02114798 0050a0e1
	mov      r4, r1                   ; 0211479C 0140a0e1
	bl       Sub_0211476C             ; 021147A0 f1ffffeb
	mov      r2, #0                   ; 021147A4 0020a0e3
	mov      r1, #0x61                ; 021147A8 6110a0e3
	str      r1, [sp, #4]             ; 021147AC 04108de5
	add      ip, sp, #4               ; 021147B0 04c08de2
	mov      r0, r4                   ; 021147B4 0400a0e1
	mov      r3, r2                   ; 021147B8 0230a0e1
	str      r2, [sp, #8]             ; 021147BC 08208de5
	str      r2, [sp, #0xc]           ; 021147C0 0c208de5
	strb     r2, [sp, #0x1c]          ; 021147C4 1c20cde5
	strb     r2, [sp, #0x1d]          ; 021147C8 1d20cde5
	mov      r1, #1                   ; 021147CC 0110a0e3
	str      ip, [sp]                 ; 021147D0 00c08de5
	bl       ObjCreate                ; 021147D4 74c0fdeb
	str      r0, [r5]                 ; 021147D8 000085e5
	add      sp, sp, #0x28            ; 021147DC 28d08de2
	pop      {r3, r4, r5, pc}         ; 021147E0 3880bde8


CacheMpu_021147E4::
; General logic (not yet identified)
; arm at 0x021147E4, 0x5C bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_020AD398, Sub_02114790
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 021147E4 70402de9
	mov      r6, r0                   ; 021147E8 0060a0e1
	; func pointer
	ldr      r0, [pc, #0x44]          ; 021147EC 44009fe5
	; func pointer
	ldr      r1, [pc, #0x44]          ; 021147F0 44109fe5
	mov      r2, #0x200               ; 021147F4 022ca0e3
	bl       CacheMpu_02079040        ; 021147F8 1092fdeb
	mov      r5, r0                   ; 021147FC 0050a0e1
	mvn      r4, #0                   ; 02114800 0040e0e3
	str      r4, [r5, #0x20]          ; 02114804 204085e5
	str      r6, [r5, #0x24]          ; 02114808 246085e5
	mov      r0, #0                   ; 0211480C 0000a0e3
	str      r0, [r5, #0x1c]          ; 02114810 1c0085e5
	str      r0, [r6]                 ; 02114814 000086e5
	str      r0, [r5, #0x34]          ; 02114818 340085e5
	bl       Sub_020AD398             ; 0211481C dd62feeb
	str      r0, [r5, #0x28]          ; 02114820 280085e5
	add      r0, r5, #0x48            ; 02114824 480085e2
	mov      r1, #0xac                ; 02114828 ac10a0e3
	str      r4, [r5, #0x48]          ; 0211482C 484085e5
	bl       Sub_02114790             ; 02114830 d6ffffeb
	pop      {r4, r5, r6, pc}         ; 02114834 7080bde8
	; func pointer -> Format_02114840
	.word    0x02114840          ; 02114838
	; func pointer -> Sub_02114D94
	.word    0x02114D94          ; 0211483C

