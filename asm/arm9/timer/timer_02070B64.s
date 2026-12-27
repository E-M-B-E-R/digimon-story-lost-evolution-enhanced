; timer/timer_02070B64.s  0x02070B64-0x02076F64  (timer)
; Hardware timers. Categories are heuristic.

	.text


Thunk_02070B64::
; Thunk/veneer: forwards control to another routine
; arm at 0x02070B64, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02070B64 04009fe5
	ldr      r0, [r0]                 ; 02070B68 000090e5
	bx       lr                       ; 02070B6C 1eff2fe1
	.word    0x02167174          ; 02070B70


Sub_02070B74::
; References strings: "Fri, 03 Mar 2006 01:28:13 GMT"
; Contains a loop
; arm at 0x02070B74, 0x204 bytes
; calls: Strlen, Sub_0200F108, Sub_0200F728, Sub_0201EA14, Sub_020201C0, Sub_0201EB5C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02070B74 f8412de9
	sub      sp, sp, #0x3c            ; 02070B78 3cd04de2
	mov      r4, r0                   ; 02070B7C 0040a0e1
	bl       Strlen                   ; 02070B80 9cb7feeb
	mov      r5, r0                   ; 02070B84 0050a0e1
	; string "Fri, 03 Mar 2006 01:28:13 GMT"
	ldr      r0, [pc, #0x1d8]         ; 02070B88 d8019fe5
	bl       Strlen                   ; 02070B8C 99b7feeb
	cmp      r5, r0                   ; 02070B90 000055e1
	ldrsbeq  r0, [r4, #7]             ; 02070B94 d700d401
	cmpeq    r0, #0x20                ; 02070B98 20005003
	ldrsbeq  r0, [r4, #0xb]           ; 02070B9C db00d401
	cmpeq    r0, #0x20                ; 02070BA0 20005003
	ldrsbeq  r0, [r4, #0x10]          ; 02070BA4 d001d401
	cmpeq    r0, #0x20                ; 02070BA8 20005003
	ldrsbeq  r0, [r4, #0x13]          ; 02070BAC d301d401
	cmpeq    r0, #0x3a                ; 02070BB0 3a005003
	ldrsbeq  r0, [r4, #0x16]          ; 02070BB4 d601d401
	cmpeq    r0, #0x3a                ; 02070BB8 3a005003
	ldrsbeq  r0, [r4, #0x19]          ; 02070BBC d901d401
	cmpeq    r0, #0x20                ; 02070BC0 20005003
	bne      .loc_02070D5C            ; 02070BC4 6400001a
	add      r6, sp, #0x2c            ; 02070BC8 2c608de2
	add      r5, sp, #0x20            ; 02070BCC 20508de2
	mov      r0, r6                   ; 02070BD0 0600a0e1
	mov      r1, r5                   ; 02070BD4 0510a0e1
	bl       Sub_0200F108             ; 02070BD8 4a79feeb
	cmp      r0, #0                   ; 02070BDC 000050e3
	bne      .loc_02070D5C            ; 02070BE0 5d00001a
	mov      r0, r6                   ; 02070BE4 0600a0e1
	mov      r1, r5                   ; 02070BE8 0510a0e1
	bl       Sub_0200F728             ; 02070BEC cd7afeeb
	mov      r5, r0                   ; 02070BF0 0050a0e1
	mov      r6, r1                   ; 02070BF4 0160a0e1
	mvn      r0, #0                   ; 02070BF8 0000e0e3
	cmp      r6, r0                   ; 02070BFC 000056e1
	cmpeq    r5, r0                   ; 02070C00 00005501
	beq      .loc_02070D5C            ; 02070C04 5400000a
	add      r0, sp, #0               ; 02070C08 00008de2
	mov      r1, r4                   ; 02070C0C 0410a0e1
	bl       Sub_0201EA14             ; 02070C10 7fb7feeb
	mov      r4, #0                   ; 02070C14 0040a0e3
	ldr      r7, [pc, #0x14c]         ; 02070C18 4c719fe5
	add      r0, sp, #0xc             ; 02070C1C 0c008de2
	str      r4, [r7]                 ; 02070C20 004087e5
	strb     r4, [sp, #7]             ; 02070C24 0740cde5
	strb     r4, [sp, #0xb]           ; 02070C28 0b40cde5
	strb     r4, [sp, #0x10]          ; 02070C2C 1040cde5
	strb     r4, [sp, #0x13]          ; 02070C30 1340cde5
	strb     r4, [sp, #0x16]          ; 02070C34 1640cde5
	strb     r4, [sp, #0x19]          ; 02070C38 1940cde5
	bl       Sub_020201C0             ; 02070C3C 5fbdfeeb
	ldr      r1, [r7]                 ; 02070C40 001097e5
	str      r0, [sp, #0x2c]          ; 02070C44 2c008de5
	cmp      r1, #0x22                ; 02070C48 220051e3
	beq      .loc_02070D5C            ; 02070C4C 4200000a
	sub      r1, r0, #0x7d0           ; 02070C50 7d1e40e2
	mov      r0, #0xd                 ; 02070C54 0d00a0e3
	; ptr 0x021517A8
	ldr      r8, [pc, #0x110]         ; 02070C58 10819fe5
	str      r1, [sp, #0x2c]          ; 02070C5C 2c108de5
	str      r0, [sp, #0x30]          ; 02070C60 30008de5
	add      r7, sp, #8               ; 02070C64 08708de2
.loc_02070C68:
	ldr      r0, [r8, r4, lsl #2]     ; 02070C68 040198e7
	mov      r1, r7                   ; 02070C6C 0710a0e1
	bl       Sub_0201EB5C             ; 02070C70 b9b7feeb
	cmp      r0, #0                   ; 02070C74 000050e3
	addeq    r0, r4, #1               ; 02070C78 01008402
	streq    r0, [sp, #0x30]          ; 02070C7C 30008d05
	beq      .loc_02070C90            ; 02070C80 0200000a
	add      r4, r4, #1               ; 02070C84 014084e2
	cmp      r4, #0xc                 ; 02070C88 0c0054e3
	blt      .loc_02070C68            ; 02070C8C f5ffffba
.loc_02070C90:
	ldr      r0, [sp, #0x30]          ; 02070C90 30009de5
	cmp      r0, #0xc                 ; 02070C94 0c0050e3
	bhi      .loc_02070D5C            ; 02070C98 2f00008a
	ldr      r7, [pc, #0xc8]          ; 02070C9C c8709fe5
	mov      r4, #0                   ; 02070CA0 0040a0e3
	add      r0, sp, #5               ; 02070CA4 05008de2
	str      r4, [r7]                 ; 02070CA8 004087e5
	bl       Sub_020201C0             ; 02070CAC 43bdfeeb
	ldr      r1, [r7]                 ; 02070CB0 001097e5
	str      r0, [sp, #0x34]          ; 02070CB4 34008de5
	cmp      r1, #0x22                ; 02070CB8 220051e3
	beq      .loc_02070D5C            ; 02070CBC 2600000a
	add      r0, sp, #0x11            ; 02070CC0 11008de2
	str      r4, [r7]                 ; 02070CC4 004087e5
	bl       Sub_020201C0             ; 02070CC8 3cbdfeeb
	ldr      r1, [r7]                 ; 02070CCC 001097e5
	str      r0, [sp, #0x20]          ; 02070CD0 20008de5
	cmp      r1, #0x22                ; 02070CD4 220051e3
	beq      .loc_02070D5C            ; 02070CD8 1f00000a
	add      r0, sp, #0x14            ; 02070CDC 14008de2
	str      r4, [r7]                 ; 02070CE0 004087e5
	bl       Sub_020201C0             ; 02070CE4 35bdfeeb
	ldr      r1, [r7]                 ; 02070CE8 001097e5
	str      r0, [sp, #0x24]          ; 02070CEC 24008de5
	cmp      r1, #0x22                ; 02070CF0 220051e3
	beq      .loc_02070D5C            ; 02070CF4 1800000a
	add      r0, sp, #0x17            ; 02070CF8 17008de2
	str      r4, [r7]                 ; 02070CFC 004087e5
	bl       Sub_020201C0             ; 02070D00 2ebdfeeb
	ldr      r1, [r7]                 ; 02070D04 001097e5
	str      r0, [sp, #0x28]          ; 02070D08 28008de5
	cmp      r1, #0x22                ; 02070D0C 220051e3
	beq      .loc_02070D5C            ; 02070D10 1100000a
	add      r0, sp, #0x2c            ; 02070D14 2c008de2
	add      r1, sp, #0x20            ; 02070D18 20108de2
	bl       Sub_0200F728             ; 02070D1C 817afeeb
	sub      r3, r4, #1               ; 02070D20 013044e2
	mov      r2, r3                   ; 02070D24 0320a0e1
	cmp      r1, r3                   ; 02070D28 030051e1
	cmpeq    r0, r2                   ; 02070D2C 02005001
	beq      .loc_02070D5C            ; 02070D30 0900000a
	ldr      r2, [pc, #0x38]          ; 02070D34 38209fe5
	subs     r0, r5, r0               ; 02070D38 000055e0
	str      r0, [r2, #0xc]           ; 02070D3C 0c0082e5
	sbc      r0, r6, r1               ; 02070D40 0100c6e0
	str      r0, [r2, #0x10]          ; 02070D44 100082e5
	stmib    r2, {r5, r6}             ; 02070D48 600082e9
	mov      r0, #1                   ; 02070D4C 0100a0e3
	str      r0, [r2]                 ; 02070D50 000082e5
	add      sp, sp, #0x3c            ; 02070D54 3cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02070D58 f881bde8
.loc_02070D5C:
	mov      r0, #0                   ; 02070D5C 0000a0e3
	add      sp, sp, #0x3c            ; 02070D60 3cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02070D64 f881bde8
	; ptr to string "Fri, 03 Mar 2006 01:28:13 GMT"
	.word    0x021517D8          ; 02070D68
	.word    0x02160034          ; 02070D6C
	.word    0x021517A8          ; 02070D70
	.word    0x02169874          ; 02070D74


Thunk_02070D78::
; Thunk/veneer: forwards control to another routine
; arm at 0x02070D78, 0xC bytes
; called from 1 known site(s)
	.arm
	mov      r0, #0                   ; 02070D78 0000a0e3
	mov      r1, r0                   ; 02070D7C 0010a0e1
	bx       lr                       ; 02070D80 1eff2fe1


Thunk_02070D84::
; Thunk/veneer: forwards control to another routine
; arm at 0x02070D84, 0xC bytes
; called from 1 known site(s)
	.arm
	; ptr 0x021517F8
	ldr      r0, [pc]                 ; 02070D84 00009fe5
	bx       lr                       ; 02070D88 1eff2fe1
	.word    0x021517F8          ; 02070D8C


Sub_02070D90::
; General logic (not yet identified)
; arm at 0x02070D90, 0x38 bytes
; calls: MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02070D90 10402de9
	ldr      r4, [pc, #0x20]          ; 02070D94 20409fe5
	ldr      r0, [pc, #0x20]          ; 02070D98 20009fe5
	mov      r1, r4                   ; 02070D9C 0410a0e1
	mov      r2, #4                   ; 02070DA0 0420a0e3
	bl       MiCpuCopy8               ; 02070DA4 d55cfeeb
	ldr      r1, [pc, #0x14]          ; 02070DA8 14109fe5
	mov      r2, #0                   ; 02070DAC 0020a0e3
	mov      r0, r4                   ; 02070DB0 0400a0e1
	strb     r2, [r1, #4]             ; 02070DB4 0420c1e5
	pop      {r4, pc}                 ; 02070DB8 1080bde8
	.word    0x02169888          ; 02070DBC
	.word    0x02FFFE0C          ; 02070DC0
	.word    0x02169888          ; 02070DC4


Sub_02070DC8::
; References strings: "[SDK+NINTENDO:WiFi3.3.30001.200910291651"
; arm at 0x02070DC8, 0x58 bytes
; calls: Thunk_02000B64, Sub_02073298, Sub_02070E60, Sub_02070E20, Sub_02072E54
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02070DC8 38402de9
	mov      r5, r0                   ; 02070DCC 0050a0e1
	; string "[SDK+NINTENDO:WiFi3.3.30001.200910291651]"
	ldr      r0, [pc, #0x40]          ; 02070DD0 40009fe5
	bl       Thunk_02000B64           ; 02070DD4 623ffeeb
	; ptr 0x021517FC
	ldr      r4, [pc, #0x3c]          ; 02070DD8 3c409fe5
	ldr      r0, [r4]                 ; 02070DDC 000094e5
	cmp      r0, #0                   ; 02070DE0 000050e3
	movne    r0, #0                   ; 02070DE4 0000a013
	popne    {r3, r4, r5, pc}         ; 02070DE8 3880bd18
	bl       Sub_02073298             ; 02070DEC 290900eb
	str      r5, [r4]                 ; 02070DF0 005084e5
	bl       Sub_02070E60             ; 02070DF4 190000eb
	bl       Sub_02070E20             ; 02070DF8 080000eb
	movs     r5, r0                   ; 02070DFC 0050b0e1
	bpl      .loc_02070E10            ; 02070E00 0200005a
	bl       Sub_02072E54             ; 02070E04 120800eb
	mov      r0, #0                   ; 02070E08 0000a0e3
	str      r0, [r4]                 ; 02070E0C 000084e5
.loc_02070E10:
	mov      r0, r5                   ; 02070E10 0500a0e1
	pop      {r3, r4, r5, pc}         ; 02070E14 3880bde8
	; ptr to string "[SDK+NINTENDO:WiFi3.3.30001.200910291651]"
	.word    0x02000C18          ; 02070E18
	.word    0x021517FC          ; 02070E1C


Sub_02070E20::
; General logic (not yet identified)
; arm at 0x02070E20, 0x40 bytes
; calls: Sub_02071078, Sub_020713AC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02070E20 10402de9
	; ptr 0x021517FC
	ldr      r0, [pc, #0x28]          ; 02070E24 28009fe5
	ldr      r0, [r0]                 ; 02070E28 000090e5
	ldr      r0, [r0, #0x20]          ; 02070E2C 200090e5
	bl       Sub_02071078             ; 02070E30 900000eb
	movs     r4, r0                   ; 02070E34 0040b0e1
	bmi      .loc_02070E4C            ; 02070E38 0300004a
	; ptr 0x02151838
	ldr      r0, [pc, #0x14]          ; 02070E3C 14009fe5
	bl       Sub_020713AC             ; 02070E40 590100eb
	ldr      r1, [pc, #0x10]          ; 02070E44 10109fe5
	str      r0, [r1, #0xc]           ; 02070E48 0c0081e5
.loc_02070E4C:
	mov      r0, r4                   ; 02070E4C 0400a0e1
	pop      {r4, pc}                 ; 02070E50 1080bde8
	.word    0x021517FC          ; 02070E54
	.word    0x02151838          ; 02070E58
	.word    0x02169890          ; 02070E5C


Sub_02070E60::
; General logic (not yet identified)
; arm at 0x02070E60, 0x17C bytes
; calls: MiCpuFill8, Sub_02050F3C, Sub_0204F180, Thunk_02050EA4, Thunk_02050AF4, Sub_02050C38
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02070E60 f8402de9
	; ptr 0x021517FC
	ldr      r7, [pc, #0x140]         ; 02070E64 40719fe5
	ldr      r5, [pc, #0x140]         ; 02070E68 40519fe5
	mov      r4, #0                   ; 02070E6C 0040a0e3
	ldr      r6, [r7]                 ; 02070E70 006097e5
	mov      r0, r5                   ; 02070E74 0500a0e1
	mov      r1, r4                   ; 02070E78 0410a0e1
	mov      r2, #0x30                ; 02070E7C 3020a0e3
	bl       MiCpuFill8               ; 02070E80 405cfeeb
	ldr      r2, [r6, #0x18]          ; 02070E84 182096e5
	ldr      r0, [pc, #0x124]         ; 02070E88 24019fe5
	; func pointer
	ldr      r1, [pc, #0x124]         ; 02070E8C 24119fe5
	str      r2, [r0, #0x14]          ; 02070E90 142080e5
	ldr      r2, [r6, #0x1c]          ; 02070E94 1c2096e5
	str      r2, [r0, #0x18]          ; 02070E98 182080e5
	str      r1, [r0, #0x20]          ; 02070E9C 201080e5
	str      r4, [r0, #0x24]          ; 02070EA0 244080e5
	str      r4, [r0, #0x28]          ; 02070EA4 284080e5
	ldr      r1, [r0]                 ; 02070EA8 001090e5
	str      r1, [r0, #0x3c]          ; 02070EAC 3c1080e5
	ldr      r0, [r6, #0x24]          ; 02070EB0 240096e5
	cmp      r0, #0                   ; 02070EB4 000050e3
	ldreq    r0, [r7, #4]             ; 02070EB8 04009705
	str      r0, [r5, #0x20]          ; 02070EBC 200085e5
	ldr      r0, [r6, #0x28]          ; 02070EC0 280096e5
	cmp      r0, #0                   ; 02070EC4 000050e3
	bne      .loc_02070EE0            ; 02070EC8 0400001a
	; ptr 0x021517FC
	ldr      r1, [pc, #0xd8]          ; 02070ECC d8109fe5
	ldr      r0, [r5, #0x20]          ; 02070ED0 200095e5
	ldr      r1, [r1]                 ; 02070ED4 001091e5
	ldr      r1, [r1, #0x18]          ; 02070ED8 181091e5
	blx      r1                       ; 02070EDC 31ff2fe1
.loc_02070EE0:
	str      r0, [r5, #0x1c]          ; 02070EE0 1c0085e5
	ldr      r2, [r6, #0x30]          ; 02070EE4 302096e5
	ldr      r0, [pc, #0xcc]          ; 02070EE8 cc009fe5
	cmp      r2, #0                   ; 02070EEC 000052e3
	moveq    r2, #0x240               ; 02070EF0 092da003
	cmp      r2, r0                   ; 02070EF4 000052e1
	movgt    r2, r0                   ; 02070EF8 0020a0c1
	bgt      .loc_02070F08            ; 02070EFC 010000ca
	cmp      r2, #0x240               ; 02070F00 090d52e3
	movlt    r2, #0x240               ; 02070F04 092da0b3
.loc_02070F08:
	ldr      r7, [r6, #0x34]          ; 02070F08 347096e5
	; ptr 0x02151820
	ldr      r1, [pc, #0xac]          ; 02070F0C ac109fe5
	sub      r4, r2, #0x28            ; 02070F10 284042e2
	cmp      r7, #0                   ; 02070F14 000057e3
	moveq    r7, #0x10c0              ; 02070F18 437da003
	ldr      r0, [pc, #0xa0]          ; 02070F1C a0009fe5
	mov      r3, #0                   ; 02070F20 0030a0e3
	strh     r7, [r1, #2]             ; 02070F24 b270c1e1
	lsl      r2, r4, #1               ; 02070F28 8420a0e1
	strh     r2, [r1, #4]             ; 02070F2C b420c1e1
	str      r4, [r5, #0x24]          ; 02070F30 244085e5
	str      r3, [r0]                 ; 02070F34 003080e5
	ldr      r0, [r6]                 ; 02070F38 000096e5
	mov      r2, #1                   ; 02070F3C 0120a0e3
	cmp      r0, #0                   ; 02070F40 000050e3
	ldreq    r0, [pc, #0x68]          ; 02070F44 68009f05
	; func pointer
	ldreq    r1, [pc, #0x78]          ; 02070F48 78109f05
	streq    r3, [r0, #8]             ; 02070F4C 08308005
	streq    r2, [r5]                 ; 02070F50 00208505
	streq    r1, [r5, #0xc]           ; 02070F54 0c108505
	beq      .loc_02070F78            ; 02070F58 0600000a
	; func pointer
	ldr      r1, [pc, #0x68]          ; 02070F5C 68109fe5
	ldr      r0, [pc, #0x4c]          ; 02070F60 4c009fe5
	str      r3, [r5]                 ; 02070F64 003085e5
	str      r1, [r5, #0xc]           ; 02070F68 0c1085e5
	str      r2, [r0, #8]             ; 02070F6C 082080e5
	ldr      r0, [r0, #4]             ; 02070F70 040090e5
	str      r0, [r5, #0x28]          ; 02070F74 280085e5
.loc_02070F78:
	ldr      r0, [r6, #0x2c]          ; 02070F78 2c0096e5
	cmp      r0, #0                   ; 02070F7C 000050e3
	moveq    r0, #0xb                 ; 02070F80 0b00a003
	bl       Sub_02050F3C             ; 02070F84 ec7fffeb
	; func pointer
	ldr      r0, [pc, #0x40]          ; 02070F88 40009fe5
	bl       Sub_0204F180             ; 02070F8C 7b78ffeb
	; func pointer
	ldr      r0, [pc, #0x3c]          ; 02070F90 3c009fe5
	bl       Thunk_02050EA4           ; 02070F94 c27fffeb
	; func pointer
	ldr      r0, [pc, #0x38]          ; 02070F98 38009fe5
	bl       Thunk_02050AF4           ; 02070F9C d47effeb
	mov      r0, r5                   ; 02070FA0 0500a0e1
	bl       Sub_02050C38             ; 02070FA4 237fffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02070FA8 f880bde8
	.word    0x021517FC          ; 02070FAC
	.word    0x021698A0          ; 02070FB0
	.word    0x02169890          ; 02070FB4
	; func pointer -> Sub_02071060
	.word    0x02071060          ; 02070FB8
	.word    0x000005DC          ; 02070FBC
	.word    0x02151820          ; 02070FC0
	.word    0x02164FD8          ; 02070FC4
	; func pointer -> Sub_02070FDC
	.word    0x02070FDC          ; 02070FC8
	; func pointer -> Sub_02071048
	.word    0x02071048          ; 02070FCC
	; func pointer -> Sub_0205149C
	.word    0x0205149C          ; 02070FD0
	; func pointer -> Sub_02072D78
	.word    0x02072D78          ; 02070FD4
	; func pointer -> Sub_02073398
	.word    0x02073398          ; 02070FD8


Sub_02070FDC::
; Leaf function (calls nothing)
; arm at 0x02070FDC, 0x6C bytes
; called from 0 known site(s)
	.arm
	; ptr 0x021517FC
	ldr      r0, [pc, #0x4c]          ; 02070FDC 4c009fe5
	ldr      r1, [pc, #0x4c]          ; 02070FE0 4c109fe5
	ldr      ip, [r0]                 ; 02070FE4 00c090e5
	ldr      r0, [pc, #0x48]          ; 02070FE8 48009fe5
	ldr      r3, [ip, #4]             ; 02070FEC 04309ce5
	ldr      r2, [pc, #0x44]          ; 02070FF0 44209fe5
	str      r3, [r1]                 ; 02070FF4 003081e5
	ldr      r3, [ip, #8]             ; 02070FF8 08309ce5
	ldr      r1, [pc, #0x3c]          ; 02070FFC 3c109fe5
	str      r3, [r0]                 ; 02071000 003080e5
	ldr      r3, [ip, #0xc]           ; 02071004 0c309ce5
	ldr      r0, [pc, #0x34]          ; 02071008 34009fe5
	str      r3, [r2]                 ; 0207100C 003082e5
	ldr      r2, [ip, #0x10]          ; 02071010 10209ce5
	str      r2, [r1]                 ; 02071014 002081e5
	ldr      r2, [ip, #0x14]          ; 02071018 14209ce5
	str      r2, [r1, #4]             ; 0207101C 042081e5
	ldr      r1, [r0, #8]             ; 02071020 081090e5
	orr      r1, r1, #2               ; 02071024 021081e3
	str      r1, [r0, #8]             ; 02071028 081080e5
	bx       lr                       ; 0207102C 1eff2fe1
	.word    0x021517FC          ; 02071030
	.word    0x02164FD8          ; 02071034
	.word    0x02164F98          ; 02071038
	.word    0x02164FB4          ; 0207103C
	.word    0x02164FF8          ; 02071040
	.word    0x02169890          ; 02071044


Sub_02071048::
; Leaf function (calls nothing)
; arm at 0x02071048, 0x18 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02071048 0c009fe5
	ldr      r1, [r0, #8]             ; 0207104C 081090e5
	orr      r1, r1, #2               ; 02071050 021081e3
	str      r1, [r0, #8]             ; 02071054 081080e5
	bx       lr                       ; 02071058 1eff2fe1
	.word    0x02169890          ; 0207105C


Sub_02071060::
; General logic (not yet identified)
; arm at 0x02071060, 0x18 bytes
; calls: Sub_0204F0E0
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02071060 08402de9
	bl       Sub_0204F0E0             ; 02071064 1d78ffeb
	cmp      r0, #0                   ; 02071068 000050e3
	movne    r0, #1                   ; 0207106C 0100a013
	moveq    r0, #0                   ; 02071070 0000a003
	pop      {r3, pc}                 ; 02071074 0880bde8


Sub_02071078::
; Uses multiply instructions
; Contains a loop
; arm at 0x02071078, 0x94 bytes
; calls: Sub_02005BF8, Sub_020711B8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02071078 f8402de9
	mov      r5, r0                   ; 0207107C 0050a0e1
	mov      r6, #0x2c                ; 02071080 2c60a0e3
	mul      r1, r5, r6               ; 02071084 950601e0
	; ptr 0x021517FC
	ldr      r0, [pc, #0x70]          ; 02071088 70009fe5
	lsl      r2, r5, #2               ; 0207108C 0521a0e1
	add      r2, r2, #3               ; 02071090 032082e2
	ldr      r0, [r0]                 ; 02071094 000090e5
	add      r1, r1, #3               ; 02071098 031081e2
	bic      r4, r2, #3               ; 0207109C 0340c2e3
	bic      r2, r1, #3               ; 020710A0 0320c1e3
	ldr      r1, [r0, #0x18]          ; 020710A4 181090e5
	add      r0, r2, r4               ; 020710A8 040082e0
	blx      r1                       ; 020710AC 31ff2fe1
	movs     r7, r0                   ; 020710B0 0070b0e1
	subeq    r0, r6, #0x2d            ; 020710B4 2d004602
	popeq    {r3, r4, r5, r6, r7, pc} ; 020710B8 f880bd08
	ldr      r0, [pc, #0x40]          ; 020710BC 40009fe5
	mov      r1, r7                   ; 020710C0 0710a0e1
	mov      r2, r5                   ; 020710C4 0520a0e1
	bl       Sub_02005BF8             ; 020710C8 ca52feeb
	cmp      r5, #0                   ; 020710CC 000055e3
	add      r4, r7, r4               ; 020710D0 044087e0
	ble      .loc_020710F0            ; 020710D4 050000da
.loc_020710D8:
	mov      r0, r4                   ; 020710D8 0400a0e1
	bl       Sub_020711B8             ; 020710DC 350000eb
	sub      r5, r5, #1               ; 020710E0 015045e2
	cmp      r5, #0                   ; 020710E4 000055e3
	add      r4, r4, #0x2c            ; 020710E8 2c4084e2
	bgt      .loc_020710D8            ; 020710EC f9ffffca
.loc_020710F0:
	ldr      r1, [pc, #0x10]          ; 020710F0 10109fe5
	mov      r0, #0                   ; 020710F4 0000a0e3
	str      r7, [r1]                 ; 020710F8 007081e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020710FC f880bde8
	.word    0x021517FC          ; 02071100
	.word    0x021698D4          ; 02071104
	.word    0x021698D0          ; 02071108


Sub_0207110C::
; Leaf function (calls nothing)
; arm at 0x0207110C, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0207110C 10402de9
	ldr      r4, [pc, #0x30]          ; 02071110 30409fe5
	ldr      r1, [r4, #0x20]          ; 02071114 201094e5
	ldr      r0, [r4, #0x18]          ; 02071118 180094e5
	cmp      r1, r0                   ; 0207111C 000051e1
	mvnlt    r0, #0                   ; 02071120 0000e0b3
	poplt    {r4, pc}                 ; 02071124 1080bdb8
	; ptr 0x021517FC
	ldr      r1, [pc, #0x1c]          ; 02071128 1c109fe5
	ldr      r0, [r4]                 ; 0207112C 000094e5
	ldr      r1, [r1]                 ; 02071130 001091e5
	ldr      r1, [r1, #0x1c]          ; 02071134 1c1091e5
	blx      r1                       ; 02071138 31ff2fe1
	mov      r0, #0                   ; 0207113C 0000a0e3
	str      r0, [r4]                 ; 02071140 000084e5
	pop      {r4, pc}                 ; 02071144 1080bde8
	.word    0x021698D0          ; 02071148
	.word    0x021517FC          ; 0207114C


Sub_02071150::
; General logic (not yet identified)
; arm at 0x02071150, 0x28 bytes
; calls: Sub_02005CB4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02071150 08402de9
	mov      r2, r0                   ; 02071154 0020a0e1
	ldr      r0, [pc, #0x14]          ; 02071158 14009fe5
	add      r1, sp, #0               ; 0207115C 00108de2
	bl       Sub_02005CB4             ; 02071160 d352feeb
	cmp      r0, #0                   ; 02071164 000050e3
	ldrne    r0, [sp]                 ; 02071168 00009d15
	moveq    r0, #0                   ; 0207116C 0000a003
	pop      {r3, pc}                 ; 02071170 0880bde8
	.word    0x021698D4          ; 02071174


Sub_02071178::
; General logic (not yet identified)
; arm at 0x02071178, 0x40 bytes
; calls: Sub_02071150
; called from 7 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02071178 70402de9
	mov      r4, r2                   ; 0207117C 0240a0e1
	mov      r6, r0                   ; 02071180 0060a0e1
	mov      r0, r4                   ; 02071184 0400a0e1
	mov      r5, r1                   ; 02071188 0150a0e1
	bl       Sub_02071150             ; 0207118C efffffeb
	cmp      r0, #0                   ; 02071190 000050e3
	popeq    {r4, r5, r6, pc}         ; 02071194 7080bd08
	str      r6, [r0]                 ; 02071198 006080e5
	str      r5, [r0, #4]             ; 0207119C 045080e5
	mov      r1, #0                   ; 020711A0 0010a0e3
	str      r1, [r0, #8]             ; 020711A4 081080e5
	ldrsb    r1, [r5, #0xaf]          ; 020711A8 df1ad5e1
	strb     r1, [r0, #0xc]           ; 020711AC 0c10c0e5
	strb     r4, [r0, #0xd]           ; 020711B0 0d40c0e5
	pop      {r4, r5, r6, pc}         ; 020711B4 7080bde8


Sub_020711B8::
; General logic (not yet identified)
; arm at 0x020711B8, 0x20 bytes
; calls: Sub_02005C20
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 020711B8 08402de9
	movs     r1, r0                   ; 020711BC 0010b0e1
	popeq    {r3, pc}                 ; 020711C0 0880bd08
	ldr      r0, [pc, #8]             ; 020711C4 08009fe5
	mov      r2, #0                   ; 020711C8 0020a0e3
	bl       Sub_02005C20             ; 020711CC 9352feeb
	pop      {r3, pc}                 ; 020711D0 0880bde8
	.word    0x021698D4          ; 020711D4


Sub_020711D8::
; Leaf function (calls nothing)
; arm at 0x020711D8, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [r0, #0xa0]          ; 020711D8 a01090e5
	cmp      r1, #0                   ; 020711DC 000051e3
	ldreq    r1, [r0, #0xa4]          ; 020711E0 a4109005
	mov      r0, r1                   ; 020711E4 0100a0e1
	bx       lr                       ; 020711E8 1eff2fe1


Sub_020711EC::
; General logic (not yet identified)
; arm at 0x020711EC, 0x4C bytes
; calls: Sub_02005C20, Sub_020711B8
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020711EC 38402de9
	movs     r5, r1                   ; 020711F0 0150b0e1
	beq      .loc_02071204            ; 020711F4 0200000a
	ldrsb    r1, [r5, #0xd]           ; 020711F8 dd10d5e1
	tst      r1, #1                   ; 020711FC 010011e3
	beq      .loc_0207120C            ; 02071200 0100000a
.loc_02071204:
	mov      r2, #1                   ; 02071204 0120a0e3
	b        .loc_02071210            ; 02071208 000000ea
.loc_0207120C:
	mov      r2, #0                   ; 0207120C 0020a0e3
.loc_02071210:
	mov      r1, r5                   ; 02071210 0510a0e1
	bl       Sub_02005C20             ; 02071214 8152feeb
	movs     r4, r0                   ; 02071218 0040b0e1
	bne      .loc_02071228            ; 0207121C 0100001a
	mov      r0, r5                   ; 02071220 0500a0e1
	bl       Sub_020711B8             ; 02071224 e3ffffeb
.loc_02071228:
	mov      r0, #0                   ; 02071228 0000a0e3
	cmp      r4, #0                   ; 0207122C 000054e3
	mvneq    r0, #0x29                ; 02071230 2900e003
	pop      {r3, r4, r5, pc}         ; 02071234 3880bde8


Sub_02071238::
; General logic (not yet identified)
; arm at 0x02071238, 0x18 bytes
; calls: Sub_020711D8, Sub_020711EC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02071238 10402de9
	mov      r4, r1                   ; 0207123C 0140a0e1
	bl       Sub_020711D8             ; 02071240 e4ffffeb
	mov      r1, r4                   ; 02071244 0410a0e1
	bl       Sub_020711EC             ; 02071248 e7ffffeb
	pop      {r4, pc}                 ; 0207124C 1080bde8


Sub_02071250::
; General logic (not yet identified)
; arm at 0x02071250, 0x74 bytes
; calls: Sub_02005BF8, Sub_020711EC, Sub_02005CB4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02071250 f8402de9
	sub      sp, sp, #0x28            ; 02071254 28d04de2
	mov      r6, r1                   ; 02071258 0160a0e1
	ldrsb    r2, [r6, #0xd]           ; 0207125C dd20d6e1
	mov      r7, r0                   ; 02071260 0070a0e1
	cmp      r2, #1                   ; 02071264 010052e3
	bne      .loc_020712A8            ; 02071268 0e00001a
	add      r5, sp, #8               ; 0207126C 08508de2
	mov      r4, #1                   ; 02071270 0140a0e3
	add      r1, sp, #0               ; 02071274 00108de2
	mov      r0, r5                   ; 02071278 0500a0e1
	mov      r2, r4                   ; 0207127C 0420a0e1
	bl       Sub_02005BF8             ; 02071280 5c52feeb
	mov      r0, r7                   ; 02071284 0700a0e1
	mov      r1, r6                   ; 02071288 0610a0e1
	str      r5, [r6, #8]             ; 0207128C 085086e5
	bl       Sub_020711EC             ; 02071290 d5ffffeb
	add      r1, sp, #4               ; 02071294 04108de2
	mov      r0, r5                   ; 02071298 0500a0e1
	mov      r2, r4                   ; 0207129C 0420a0e1
	bl       Sub_02005CB4             ; 020712A0 8352feeb
	b        .loc_020712B8            ; 020712A4 030000ea
.loc_020712A8:
	mov      r2, #0                   ; 020712A8 0020a0e3
	str      r2, [r6, #8]             ; 020712AC 082086e5
	bl       Sub_020711EC             ; 020712B0 cdffffeb
	str      r0, [sp, #4]             ; 020712B4 04008de5
.loc_020712B8:
	ldr      r0, [sp, #4]             ; 020712B8 04009de5
	add      sp, sp, #0x28            ; 020712BC 28d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020712C0 f880bde8


Thunk_020712C4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020712C4, 0x10 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [r0, #0xa0]          ; 020712C4 a00090e5
	; func pointer
	ldr      ip, [pc]                 ; 020712C8 00c09fe5
	bx       ip                       ; 020712CC 1cff2fe1
	; func pointer -> Sub_02071250
	.word    0x02071250          ; 020712D0


Thunk_020712D4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020712D4, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [r0, #0xa4]          ; 020712D4 a40090e5
	; func pointer
	ldr      ip, [pc]                 ; 020712D8 00c09fe5
	bx       ip                       ; 020712DC 1cff2fe1
	; func pointer -> Sub_02071250
	.word    0x02071250          ; 020712E0


Sub_020712E4::
; General logic (not yet identified)
; arm at 0x020712E4, 0x18 bytes
; calls: Sub_020711D8, Sub_02071250
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020712E4 10402de9
	mov      r4, r1                   ; 020712E8 0140a0e1
	bl       Sub_020711D8             ; 020712EC b9ffffeb
	mov      r1, r4                   ; 020712F0 0410a0e1
	bl       Sub_02071250             ; 020712F4 d5ffffeb
	pop      {r4, pc}                 ; 020712F8 1080bde8


Sub_020712FC::
; Contains a loop
; arm at 0x020712FC, 0xA8 bytes
; calls: Sub_02005DF0, OsDisableIrq, Sub_02005A2C, Sub_02005CB4, Sub_02005C20, Sub_020711B8, Sub_02005A5C, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020712FC f8472de9
	sub      sp, sp, #4               ; 02071300 04d04de2
	mov      r4, #0                   ; 02071304 0040a0e3
	mov      sb, r0                   ; 02071308 0090a0e1
	mov      sl, r4                   ; 0207130C 04a0a0e1
	add      r6, sp, #0               ; 02071310 00608de2
	mov      r5, #1                   ; 02071314 0150a0e3
.loc_02071318:
	mov      r0, sb                   ; 02071318 0900a0e1
	mov      r1, r6                   ; 0207131C 0610a0e1
	mov      r2, r5                   ; 02071320 0520a0e1
	bl       Sub_02005DF0             ; 02071324 b152feeb
	ldr      r0, [sp]                 ; 02071328 00009de5
	cmp      r0, #0                   ; 0207132C 000050e3
	addeq    sp, sp, #4               ; 02071330 04d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02071334 f887bd08
	ldr      r1, [r0]                 ; 02071338 001090e5
	blx      r1                       ; 0207133C 31ff2fe1
	mov      r8, r0                   ; 02071340 0080a0e1
	bl       OsDisableIrq             ; 02071344 ea57feeb
	mov      r7, r0                   ; 02071348 0070a0e1
	bl       Sub_02005A2C             ; 0207134C b651feeb
	mov      r0, sb                   ; 02071350 0900a0e1
	mov      r1, r4                   ; 02071354 0410a0e1
	mov      r2, r4                   ; 02071358 0420a0e1
	bl       Sub_02005CB4             ; 0207135C 5452feeb
	ldr      r0, [sp]                 ; 02071360 00009de5
	ldr      r0, [r0, #4]             ; 02071364 040090e5
	cmp      r0, #0                   ; 02071368 000050e3
	strne    r8, [r0, #0xa8]          ; 0207136C a8808015
	ldr      r0, [sp]                 ; 02071370 00009de5
	ldr      r0, [r0, #8]             ; 02071374 080090e5
	cmp      r0, #0                   ; 02071378 000050e3
	beq      .loc_0207138C            ; 0207137C 0200000a
	mov      r1, r8                   ; 02071380 0810a0e1
	mov      r2, sl                   ; 02071384 0a20a0e1
	bl       Sub_02005C20             ; 02071388 2452feeb
.loc_0207138C:
	ldr      r0, [sp]                 ; 0207138C 00009de5
	bl       Sub_020711B8             ; 02071390 88ffffeb
	bl       Sub_02005A5C             ; 02071394 b051feeb
	mov      r0, r7                   ; 02071398 0700a0e1
	bl       OsRestoreIrq             ; 0207139C d957feeb
	b        .loc_02071318            ; 020713A0 dcffffea


Sub_020713A4::
; General logic (not yet identified)
; arm at 0x020713A4, 0x8 bytes
; called from 0 known site(s)
	.arm
	add      sp, sp, #4               ; 020713A4 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020713A8 f887bde8


Sub_020713AC::
; General logic (not yet identified)
; arm at 0x020713AC, 0xB4 bytes
; calls: Sub_020714D4, Sub_02071178, Sub_020712E4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020713AC 38402de9
	; ptr 0x021517FC
	ldr      r1, [pc, #0x9c]          ; 020713B0 9c109fe5
	ldr      r1, [r1]                 ; 020713B4 001091e5
	cmp      r1, #0                   ; 020713B8 000051e3
	mvneq    r0, #0x26                ; 020713BC 2600e003
	popeq    {r3, r4, r5, pc}         ; 020713C0 3880bd08
	bl       Sub_020714D4             ; 020713C4 420000eb
	movs     r4, r0                   ; 020713C8 0040b0e1
	mvneq    r0, #0x30                ; 020713CC 3000e003
	popeq    {r3, r4, r5, pc}         ; 020713D0 3880bd08
	mov      r5, #1                   ; 020713D4 0150a0e3
	; func pointer
	ldr      r0, [pc, #0x78]          ; 020713D8 78009fe5
	mov      r1, r4                   ; 020713DC 0410a0e1
	mov      r2, r5                   ; 020713E0 0520a0e1
	bl       Sub_02071178             ; 020713E4 63ffffeb
	mov      r1, r0                   ; 020713E8 0010a0e1
	mov      r0, r4                   ; 020713EC 0400a0e1
	bl       Sub_020712E4             ; 020713F0 bbffffeb
	cmp      r4, #0                   ; 020713F4 000054e3
	mov      r1, #0                   ; 020713F8 0010a0e3
	beq      .loc_0207140C            ; 020713FC 0200000a
	ldrsh    r0, [r4, #0xac]          ; 02071400 fc0ad4e1
	tst      r0, #1                   ; 02071404 010010e3
	movne    r1, r5                   ; 02071408 0510a011
.loc_0207140C:
	cmp      r1, #0                   ; 0207140C 000051e3
	beq      .loc_0207144C            ; 02071410 0d00000a
	ldrsb    r0, [r4, #0xaf]          ; 02071414 df0ad4e1
	mov      r1, #1                   ; 02071418 0110a0e3
	cmp      r0, #0                   ; 0207141C 000050e3
	cmpne    r0, #4                   ; 02071420 04005013
	movne    r1, #0                   ; 02071424 0010a013
	cmp      r1, #0                   ; 02071428 000051e3
	ldrne    r0, [pc, #0x28]          ; 0207142C 28009f15
	ldrne    r1, [r0]                 ; 02071430 00109015
	addne    r1, r1, #1               ; 02071434 01108112
	strne    r1, [r0]                 ; 02071438 00108015
	ldreq    r0, [pc, #0x18]          ; 0207143C 18009f05
	ldreq    r1, [r0, #4]             ; 02071440 04109005
	addeq    r1, r1, #1               ; 02071444 01108102
	streq    r1, [r0, #4]             ; 02071448 04108005
.loc_0207144C:
	mov      r0, r4                   ; 0207144C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02071450 3880bde8
	.word    0x021517FC          ; 02071454
	; func pointer -> Sub_02071460
	.word    0x02071460          ; 02071458
	.word    0x021698FC          ; 0207145C


Sub_02071460::
; General logic (not yet identified)
; arm at 0x02071460, 0x74 bytes
; calls: Sub_02054288, Sub_020543A8, Sub_0205433C, Sub_020542B4, Sub_020543C0
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02071460 10402de9
	ldr      r4, [r0, #4]             ; 02071464 044090e5
	mov      r0, r4                   ; 02071468 0400a0e1
	bl       Sub_02054288             ; 0207146C 858bffeb
	ldrsb    r0, [r4, #0xaf]          ; 02071470 df0ad4e1
	ldr      r1, [r4, #0xa4]          ; 02071474 a41094e5
	cmp      r0, #4                   ; 02071478 040050e3
	addls    pc, pc, r0, lsl #2       ; 0207147C 00f18f90
	b        .loc_020714C0            ; 02071480 0e0000ea
.loc_02071484:
	b        .loc_02071498            ; 02071484 030000ea
.loc_02071488:
	b        .loc_020714A8            ; 02071488 060000ea
.loc_0207148C:
	b        .loc_020714BC            ; 0207148C 0a0000ea
.loc_02071490:
	b        .loc_020714C0            ; 02071490 0a0000ea
.loc_02071494:
	b        .loc_02071498            ; 02071494 ffffffea
.loc_02071498:
	add      r0, r1, #0x20            ; 02071498 200081e2
	bl       Sub_020543A8             ; 0207149C c18bffeb
	bl       Sub_0205433C             ; 020714A0 a58bffeb
	b        .loc_020714C0            ; 020714A4 050000ea
.loc_020714A8:
	bl       Sub_0205433C             ; 020714A8 a38bffeb
	bl       Sub_020542B4             ; 020714AC 808bffeb
	; func pointer
	ldr      r0, [pc, #0x18]          ; 020714B0 18009fe5
	bl       Sub_020543C0             ; 020714B4 c18bffeb
	b        .loc_020714C0            ; 020714B8 000000ea
.loc_020714BC:
	bl       Sub_020542B4             ; 020714BC 7c8bffeb
.loc_020714C0:
	mov      r0, #1                   ; 020714C0 0100a0e3
	strh     r0, [r4, #0xac]          ; 020714C4 bc0ac4e1
	mov      r0, #0                   ; 020714C8 0000a0e3
	pop      {r4, pc}                 ; 020714CC 1080bde8
	; func pointer -> Sub_02072150
	.word    0x02072150          ; 020714D0


Sub_020714D4::
; General logic (not yet identified)
; arm at 0x020714D4, 0x68 bytes
; calls: Sub_0207153C, OsDisableIrq, MiCpuFill8, Sub_020715E4, Sub_020734A0, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020714D4 f8402de9
	mov      r7, r0                   ; 020714D8 0070a0e1
	bl       Sub_0207153C             ; 020714DC 160000eb
	mov      r4, r0                   ; 020714E0 0040a0e1
	bl       OsDisableIrq             ; 020714E4 8257feeb
	; ptr 0x021517FC
	ldr      r1, [pc, #0x48]          ; 020714E8 48109fe5
	mov      r6, r0                   ; 020714EC 0060a0e1
	ldr      r1, [r1]                 ; 020714F0 001091e5
	mov      r0, r4                   ; 020714F4 0400a0e1
	ldr      r1, [r1, #0x18]          ; 020714F8 181091e5
	blx      r1                       ; 020714FC 31ff2fe1
	movs     r5, r0                   ; 02071500 0050b0e1
	beq      .loc_02071528            ; 02071504 0700000a
	mov      r2, r4                   ; 02071508 0420a0e1
	mov      r1, #0                   ; 0207150C 0010a0e3
	bl       MiCpuFill8               ; 02071510 9c5afeeb
	mov      r0, r5                   ; 02071514 0500a0e1
	mov      r1, r7                   ; 02071518 0710a0e1
	bl       Sub_020715E4             ; 0207151C 300000eb
	mov      r0, r5                   ; 02071520 0500a0e1
	bl       Sub_020734A0             ; 02071524 dd0700eb
.loc_02071528:
	mov      r0, r6                   ; 02071528 0600a0e1
	bl       OsRestoreIrq             ; 0207152C 7557feeb
	mov      r0, r5                   ; 02071530 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02071534 f880bde8
	.word    0x021517FC          ; 02071538


Sub_0207153C::
; General logic (not yet identified)
; arm at 0x0207153C, 0x80 bytes
; calls: Thunk_0207328C, Sub_020715BC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207153C 38402de9
	mov      r5, r0                   ; 02071540 0050a0e1
	ldrh     r0, [r5, #2]             ; 02071544 b200d5e1
	mov      r4, #0xbc                ; 02071548 bc40a0e3
	cmp      r0, #0                   ; 0207154C 000050e3
	beq      .loc_02071578            ; 02071550 0800000a
	add      r4, r4, #0x114           ; 02071554 454f84e2
	bl       Thunk_0207328C           ; 02071558 4b0700eb
	add      r4, r4, r0               ; 0207155C 004084e0
	ldrh     r0, [r5, #8]             ; 02071560 b800d5e1
	bl       Thunk_0207328C           ; 02071564 480700eb
	add      r4, r4, r0               ; 02071568 004084e0
	add      r0, r5, #0x10            ; 0207156C 100085e2
	bl       Sub_020715BC             ; 02071570 110000eb
	add      r4, r4, r0               ; 02071574 004084e0
.loc_02071578:
	ldrh     r0, [r5, #6]             ; 02071578 b600d5e1
	cmp      r0, #0                   ; 0207157C 000050e3
	beq      .loc_020715B4            ; 02071580 0b00000a
	add      r4, r4, #0x110           ; 02071584 114e84e2
	bl       Thunk_0207328C           ; 02071588 3f0700eb
	add      r4, r4, r0               ; 0207158C 004084e0
	ldrh     r0, [r5, #0xa]           ; 02071590 ba00d5e1
	bl       Thunk_0207328C           ; 02071594 3c0700eb
	add      r4, r4, r0               ; 02071598 004084e0
	ldrh     r0, [r5, #0xc]           ; 0207159C bc00d5e1
	bl       Thunk_0207328C           ; 020715A0 390700eb
	add      r4, r4, r0               ; 020715A4 004084e0
	add      r0, r5, #0x14            ; 020715A8 140085e2
	bl       Sub_020715BC             ; 020715AC 020000eb
	add      r4, r4, r0               ; 020715B0 004084e0
.loc_020715B4:
	mov      r0, r4                   ; 020715B4 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020715B8 3880bde8


Sub_020715BC::
; General logic (not yet identified)
; arm at 0x020715BC, 0x28 bytes
; calls: Thunk_0207328C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020715BC 38402de9
	mov      r5, r0                   ; 020715C0 0050a0e1
	ldrb     r0, [r5, #3]             ; 020715C4 0300d5e5
	lsl      r0, r0, #2               ; 020715C8 0001a0e1
	bl       Thunk_0207328C           ; 020715CC 2e0700eb
	mov      r4, r0                   ; 020715D0 0040a0e1
	ldrh     r0, [r5]                 ; 020715D4 b000d5e1
	bl       Thunk_0207328C           ; 020715D8 2b0700eb
	add      r0, r4, r0               ; 020715DC 000084e0
	pop      {r3, r4, r5, pc}         ; 020715E0 3880bde8


Sub_020715E4::
; General logic (not yet identified)
; arm at 0x020715E4, 0xF8 bytes
; calls: Sub_02071704, Sub_020716DC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020715E4 f8402de9
	mov      r6, r1                   ; 020715E8 0160a0e1
	ldrh     r1, [r6, #2]             ; 020715EC b210d6e1
	ldrsb    r2, [r6]                 ; 020715F0 d020d6e1
	mov      r7, r0                   ; 020715F4 0070a0e1
	ldrsb    r0, [r6, #1]             ; 020715F8 d100d6e1
	strb     r2, [r7, #0xaf]          ; 020715FC af20c7e5
	cmp      r1, #0                   ; 02071600 000051e3
	strb     r0, [r7, #0xae]          ; 02071604 ae00c7e5
	add      r5, r7, #0xbc            ; 02071608 bc5087e2
	beq      .loc_02071664            ; 0207160C 1400000a
	ldrh     r3, [r6, #4]             ; 02071610 b430d6e1
	mov      r1, r5                   ; 02071614 0510a0e1
	add      r0, r5, #0x114           ; 02071618 450f85e2
	add      r2, r6, #0x10            ; 0207161C 102086e2
	mov      r4, r5                   ; 02071620 0540a0e1
	str      r5, [r7, #0xa0]          ; 02071624 a05087e5
	strh     r3, [r5, #0xfc]          ; 02071628 bc3fc5e1
	bl       Sub_02071704             ; 0207162C 340000eb
	ldrh     r2, [r6, #2]             ; 02071630 b220d6e1
	add      r1, r7, #0x48            ; 02071634 481087e2
	bl       Sub_020716DC             ; 02071638 270000eb
	ldrh     r2, [r6, #8]             ; 0207163C b820d6e1
	add      r1, r7, #0x5c            ; 02071640 5c1087e2
	bl       Sub_020716DC             ; 02071644 240000eb
	mov      r2, #0                   ; 02071648 0020a0e3
	ldrh     r3, [r6, #0xe]           ; 0207164C be30d6e1
	add      r1, r4, #0x100           ; 02071650 011c84e2
	mov      r5, r0                   ; 02071654 0050a0e1
	strh     r3, [r1, #0xa]           ; 02071658 ba30c1e1
	str      r2, [r4, #0x110]         ; 0207165C 102184e5
	str      r2, [r4, #0x10c]         ; 02071660 0c2184e5
.loc_02071664:
	ldrh     r0, [r6, #6]             ; 02071664 b600d6e1
	cmp      r0, #0                   ; 02071668 000050e3
	ldreq    r0, [pc, #0x64]          ; 0207166C 64009f05
	ldreq    r0, [r0]                 ; 02071670 00009005
	ldreq    r0, [r0, #0xa4]          ; 02071674 a4009005
	streq    r0, [r7, #0xa4]          ; 02071678 a4008705
	beq      .loc_020716D0            ; 0207167C 1300000a
	str      r5, [r7, #0xa4]          ; 02071680 a45087e5
	mov      r1, r5                   ; 02071684 0510a0e1
	add      r0, r5, #0x110           ; 02071688 110e85e2
	add      r2, r6, #0x14            ; 0207168C 142086e2
	mov      r4, r5                   ; 02071690 0540a0e1
	str      r7, [r5, #0x10c]         ; 02071694 0c7185e5
	bl       Sub_02071704             ; 02071698 190000eb
	ldrh     r2, [r6, #6]             ; 0207169C b620d6e1
	add      r1, r7, #0x54            ; 020716A0 541087e2
	bl       Sub_020716DC             ; 020716A4 0c0000eb
	ldrh     r2, [r6, #0xa]           ; 020716A8 ba20d6e1
	add      r1, r7, #0x64            ; 020716AC 641087e2
	bl       Sub_020716DC             ; 020716B0 090000eb
	ldrh     r2, [r6, #0xc]           ; 020716B4 bc20d6e1
	add      r1, r5, #0xf8            ; 020716B8 f81085e2
	bl       Sub_020716DC             ; 020716BC 060000eb
	mov      r1, #0                   ; 020716C0 0010a0e3
	str      r1, [r4, #0x108]         ; 020716C4 081184e5
	mov      r5, r0                   ; 020716C8 0050a0e1
	str      r1, [r4, #0x104]         ; 020716CC 041184e5
.loc_020716D0:
	mov      r0, r5                   ; 020716D0 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020716D4 f880bde8
	.word    0x0216989C          ; 020716D8


Sub_020716DC::
; General logic (not yet identified)
; arm at 0x020716DC, 0x28 bytes
; calls: Thunk_0207328C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020716DC 10402de9
	mov      r4, r0                   ; 020716E0 0040a0e1
	mov      r3, r4                   ; 020716E4 0430a0e1
	cmp      r2, #0                   ; 020716E8 000052e3
	moveq    r3, #0                   ; 020716EC 0030a003
	mov      r0, r2                   ; 020716F0 0200a0e1
	stm      r1, {r2, r3}             ; 020716F4 0c0081e8
	bl       Thunk_0207328C           ; 020716F8 e30600eb
	add      r0, r4, r0               ; 020716FC 000084e0
	pop      {r4, pc}                 ; 02071700 1080bde8


Sub_02071704::
; General logic (not yet identified)
; arm at 0x02071704, 0x74 bytes
; calls: Sub_020715BC, Sub_02005BF8, Sub_02005E68, Sub_020053CC, Sub_02005764
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02071704 f8402de9
	sub      sp, sp, #8               ; 02071708 08d04de2
	mov      r5, r2                   ; 0207170C 0250a0e1
	mov      r7, r0                   ; 02071710 0070a0e1
	mov      r0, r5                   ; 02071714 0500a0e1
	mov      r6, r1                   ; 02071718 0160a0e1
	bl       Sub_020715BC             ; 0207171C a6ffffeb
	mov      r4, r0                   ; 02071720 0040a0e1
	ldrb     r2, [r5, #3]             ; 02071724 0320d5e5
	mov      r0, r6                   ; 02071728 0600a0e1
	mov      r1, r7                   ; 0207172C 0710a0e1
	bl       Sub_02005BF8             ; 02071730 3051feeb
	add      r0, r6, #0xe0            ; 02071734 e00086e2
	bl       Sub_02005E68             ; 02071738 ca51feeb
	ldrh     r2, [r5]                 ; 0207173C b020d5e1
	ldrb     r1, [r5, #2]             ; 02071740 0210d5e5
	add      r0, r6, #0x20            ; 02071744 200086e2
	str      r2, [sp]                 ; 02071748 00208de5
	str      r1, [sp, #4]             ; 0207174C 04108de5
	; func pointer
	ldr      r1, [pc, #0x1c]          ; 02071750 1c109fe5
	mov      r2, r6                   ; 02071754 0620a0e1
	add      r3, r7, r4               ; 02071758 043087e0
	bl       Sub_020053CC             ; 0207175C 1a4ffeeb
	add      r0, r6, #0x20            ; 02071760 200086e2
	bl       Sub_02005764             ; 02071764 fe4ffeeb
	add      r0, r7, r4               ; 02071768 040087e0
	add      sp, sp, #8               ; 0207176C 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02071770 f880bde8
	; func pointer -> Sub_020712FC
	.word    0x020712FC          ; 02071774


Sub_02071778::
; General logic (not yet identified)
; arm at 0x02071778, 0x70 bytes
; calls: Sub_02073594, Sub_02071934
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02071778 38402de9
	mov      r5, r0                   ; 0207177C 0050a0e1
	mov      r4, r1                   ; 02071780 0140a0e1
	bl       Sub_02073594             ; 02071784 820700eb
	cmp      r0, #0                   ; 02071788 000050e3
	mvnne    r0, #0x1b                ; 0207178C 1b00e013
	popne    {r3, r4, r5, pc}         ; 02071790 3880bd18
	cmp      r5, #0                   ; 02071794 000055e3
	mov      r1, #0                   ; 02071798 0010a0e3
	beq      .loc_020717AC            ; 0207179C 0200000a
	ldrsh    r0, [r5, #0xac]          ; 020717A0 fc0ad5e1
	tst      r0, #1                   ; 020717A4 010010e3
	movne    r1, #1                   ; 020717A8 0110a013
.loc_020717AC:
	cmp      r1, #0                   ; 020717AC 000051e3
	mvneq    r0, #0x26                ; 020717B0 2600e003
	popeq    {r3, r4, r5, pc}         ; 020717B4 3880bd08
	ldrsh    r0, [r5, #0xac]          ; 020717B8 fc0ad5e1
	tst      r0, #2                   ; 020717BC 020010e3
	mvnne    r0, #6                   ; 020717C0 0600e013
	popne    {r3, r4, r5, pc}         ; 020717C4 3880bd18
	strh     r4, [r5, #0xb0]          ; 020717C8 b04bc5e1
	ldrsb    r0, [r5, #0xaf]          ; 020717CC df0ad5e1
	cmp      r0, #1                   ; 020717D0 010050e3
	movne    r0, #0                   ; 020717D4 0000a013
	popne    {r3, r4, r5, pc}         ; 020717D8 3880bd18
	mov      r0, r5                   ; 020717DC 0500a0e1
	bl       Sub_02071934             ; 020717E0 530000eb
	pop      {r3, r4, r5, pc}         ; 020717E4 3880bde8


Sub_020717E8::
; General logic (not yet identified)
; arm at 0x020717E8, 0x14C bytes
; calls: Sub_02073594, Sub_02071934
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020717E8 70402de9
	mov      r6, r0                   ; 020717EC 0060a0e1
	mov      r5, r1                   ; 020717F0 0150a0e1
	mov      r4, r2                   ; 020717F4 0240a0e1
	bl       Sub_02073594             ; 020717F8 650700eb
	cmp      r0, #0                   ; 020717FC 000050e3
	bne      .loc_02071810            ; 02071800 0200001a
	ldrsh    r0, [r6, #0xac]          ; 02071804 fc0ad6e1
	tst      r0, #8                   ; 02071808 080010e3
	beq      .loc_02071818            ; 0207180C 0100000a
.loc_02071810:
	mvn      r0, #0x1b                ; 02071810 1b00e0e3
	pop      {r4, r5, r6, pc}         ; 02071814 7080bde8
.loc_02071818:
	cmp      r6, #0                   ; 02071818 000056e3
	mov      r1, #0                   ; 0207181C 0010a0e3
	beq      .loc_02071830            ; 02071820 0200000a
	ldrsh    r0, [r6, #0xac]          ; 02071824 fc0ad6e1
	tst      r0, #1                   ; 02071828 010010e3
	movne    r1, #1                   ; 0207182C 0110a013
.loc_02071830:
	cmp      r1, #0                   ; 02071830 000051e3
	mvneq    r0, #0x26                ; 02071834 2600e003
	popeq    {r4, r5, r6, pc}         ; 02071838 7080bd08
	ldrsb    r0, [r6, #0xaf]          ; 0207183C df0ad6e1
	mov      r1, #1                   ; 02071840 0110a0e3
	cmp      r0, #0                   ; 02071844 000050e3
	cmpne    r0, #4                   ; 02071848 04005013
	movne    r1, #0                   ; 0207184C 0010a013
	cmp      r1, #0                   ; 02071850 000051e3
	beq      .loc_02071918            ; 02071854 2f00000a
	and      r0, r4, #0xf0000000      ; 02071858 0f0204e2
	cmp      r0, #0xe0000000          ; 0207185C 0e0250e3
	beq      .loc_020718A4            ; 02071860 0f00000a
	ldr      r0, [pc, #0xbc]          ; 02071864 bc009fe5
	ldr      r1, [pc, #0xbc]          ; 02071868 bc109fe5
	ldr      r0, [r0]                 ; 0207186C 000090e5
	ldr      r1, [r1]                 ; 02071870 001091e5
	eor      r0, r0, r4               ; 02071874 040020e0
	tst      r1, r0                   ; 02071878 000011e1
	beq      .loc_02071888            ; 0207187C 0100000a
	cmn      r4, #1                   ; 02071880 010074e3
	b        .loc_02071894            ; 02071884 020000ea
.loc_02071888:
	mvn      r1, r1                   ; 02071888 0110e0e1
	and      r0, r1, r4               ; 0207188C 040001e0
	cmp      r1, r0                   ; 02071890 000051e1
.loc_02071894:
	moveq    r0, #1                   ; 02071894 0100a003
	movne    r0, #0                   ; 02071898 0000a013
	cmp      r0, #0                   ; 0207189C 000050e3
	beq      .loc_020718AC            ; 020718A0 0100000a
.loc_020718A4:
	mvn      r0, #0x1b                ; 020718A4 1b00e0e3
	pop      {r4, r5, r6, pc}         ; 020718A8 7080bde8
.loc_020718AC:
	ldrsh    r0, [r6, #0xac]          ; 020718AC fc0ad6e1
	tst      r0, #4                   ; 020718B0 040010e3
	beq      .loc_020718CC            ; 020718B4 0400000a
	ldrsb    r0, [r6, #0xae]          ; 020718B8 de0ad6e1
	cmp      r0, #1                   ; 020718BC 010050e3
	mvneq    r0, #0x1d                ; 020718C0 1d00e003
	movne    r0, #0                   ; 020718C4 0000a013
	pop      {r4, r5, r6, pc}         ; 020718C8 7080bde8
.loc_020718CC:
	ldrsh    r0, [r6, #0xac]          ; 020718CC fc0ad6e1
	tst      r0, #2                   ; 020718D0 020010e3
	beq      .loc_020718F0            ; 020718D4 0500000a
	ldrsh    r0, [r6, #0xac]          ; 020718D8 fc0ad6e1
	tst      r0, #0x40                ; 020718DC 400010e3
	ldrne    r0, [r6, #0xa8]          ; 020718E0 a8009615
	; ptr 0x02151804
	ldreq    r0, [pc, #0x44]          ; 020718E4 44009f05
	ldreq    r0, [r0]                 ; 020718E8 00009005
	pop      {r4, r5, r6, pc}         ; 020718EC 7080bde8
.loc_020718F0:
	strh     r5, [r6, #0xb2]          ; 020718F0 b25bc6e1
	mov      r0, r6                   ; 020718F4 0600a0e1
	str      r4, [r6, #0xb4]          ; 020718F8 b44086e5
	bl       Sub_02071934             ; 020718FC 0c0000eb
	ldrsb    r1, [r6, #0xae]          ; 02071900 de1ad6e1
	cmp      r1, #1                   ; 02071904 010051e3
	popeq    {r4, r5, r6, pc}         ; 02071908 7080bd08
	cmp      r0, #0                   ; 0207190C 000050e3
	mvnge    r0, #0x19                ; 02071910 1900e0a3
	pop      {r4, r5, r6, pc}         ; 02071914 7080bde8
.loc_02071918:
	strh     r5, [r6, #0xb2]          ; 02071918 b25bc6e1
	str      r4, [r6, #0xb4]          ; 0207191C b44086e5
	mov      r0, #0                   ; 02071920 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02071924 7080bde8
	.word    0x02164FD8          ; 02071928
	.word    0x02164F98          ; 0207192C
	.word    0x02151804          ; 02071930


Sub_02071934::
; General logic (not yet identified)
; arm at 0x02071934, 0x58 bytes
; calls: Sub_02071178, Thunk_020712C4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02071934 10402de9
	mov      r4, r0                   ; 02071938 0040a0e1
	ldrsb    r2, [r4, #0xae]          ; 0207193C de2ad4e1
	; func pointer
	ldr      r0, [pc, #0x40]          ; 02071940 40009fe5
	mov      r1, r4                   ; 02071944 0410a0e1
	bl       Sub_02071178             ; 02071948 0afeffeb
	movs     r1, r0                   ; 0207194C 0010b0e1
	mvneq    r0, #0x20                ; 02071950 2000e003
	popeq    {r4, pc}                 ; 02071954 1080bd08
	ldrh     r2, [r4, #0xb0]          ; 02071958 b02bd4e1
	mov      r0, r4                   ; 0207195C 0400a0e1
	strh     r2, [r1, #0x10]          ; 02071960 b021c1e1
	ldrh     r2, [r4, #0xb2]          ; 02071964 b22bd4e1
	strh     r2, [r1, #0x12]          ; 02071968 b221c1e1
	ldr      r2, [r4, #0xb4]          ; 0207196C b42094e5
	str      r2, [r1, #0x14]          ; 02071970 142081e5
	ldrsh    r2, [r4, #0xac]          ; 02071974 fc2ad4e1
	orr      r2, r2, #2               ; 02071978 022082e3
	strh     r2, [r4, #0xac]          ; 0207197C bc2ac4e1
	bl       Thunk_020712C4           ; 02071980 4ffeffeb
	pop      {r4, pc}                 ; 02071984 1080bde8
	; func pointer -> Sub_0207198C
	.word    0x0207198C          ; 02071988


Sub_0207198C::
; General logic (not yet identified)
; arm at 0x0207198C, 0x78 bytes
; calls: Sub_02005E8C, Sub_020542DC, Sub_0205448C, Thunk_02005EDC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207198C f8402de9
	mov      r7, r0                   ; 02071990 0070a0e1
	ldr      r4, [r7, #4]             ; 02071994 044097e5
	mov      r6, #0                   ; 02071998 0060a0e3
	ldr      r5, [r4, #0xa0]          ; 0207199C a05094e5
	add      r0, r5, #0xe0            ; 020719A0 e00085e2
	bl       Sub_02005E8C             ; 020719A4 3851feeb
	ldrh     r0, [r7, #0x10]          ; 020719A8 b001d7e1
	ldrh     r1, [r7, #0x12]          ; 020719AC b211d7e1
	ldr      r2, [r7, #0x14]          ; 020719B0 142097e5
	bl       Sub_020542DC             ; 020719B4 488affeb
	str      r6, [r5, #0xf8]          ; 020719B8 f86085e5
	ldrsb    r0, [r7, #0xc]           ; 020719BC dc00d7e1
	cmp      r0, #0                   ; 020719C0 000050e3
	cmpne    r0, #4                   ; 020719C4 04005013
	bne      .loc_020719D4            ; 020719C8 0100001a
	bl       Sub_0205448C             ; 020719CC ae8affeb
	mov      r6, r0                   ; 020719D0 0060a0e1
.loc_020719D4:
	add      r0, r5, #0xe0            ; 020719D4 e00085e2
	bl       Thunk_02005EDC           ; 020719D8 3f51feeb
	cmp      r6, #0                   ; 020719DC 000056e3
	ldrshne  r1, [r4, #0xac]          ; 020719E0 fc1ad411
	mvnne    r0, #0x4b                ; 020719E4 4b00e013
	moveq    r0, #0                   ; 020719E8 0000a003
	orrne    r1, r1, #0x40            ; 020719EC 40108113
	strhne   r1, [r4, #0xac]          ; 020719F0 bc1ac411
	ldrsheq  r1, [r4, #0xac]          ; 020719F4 fc1ad401
	orreq    r1, r1, #4               ; 020719F8 04108103
	strheq   r1, [r4, #0xac]          ; 020719FC bc1ac401
	pop      {r3, r4, r5, r6, r7, pc} ; 02071A00 f880bde8


Sub_02071A04::
; General logic (not yet identified)
; arm at 0x02071A04, 0x148 bytes
; calls: Sub_02073594, Thunk_02007358, Sub_02005F34, Sub_02005E8C, Sub_02071B4C, Thunk_02005EDC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02071A04 f0432de9
	sub      sp, sp, #0xc             ; 02071A08 0cd04de2
	mov      sb, r0                   ; 02071A0C 0090a0e1
	mov      r8, r1                   ; 02071A10 0180a0e1
	mov      r7, r2                   ; 02071A14 0270a0e1
	mov      r6, r3                   ; 02071A18 0360a0e1
	bl       Sub_02073594             ; 02071A1C dc0600eb
	cmp      r0, #0                   ; 02071A20 000050e3
	addne    sp, sp, #0xc             ; 02071A24 0cd08d12
	mvnne    r0, #0x1b                ; 02071A28 1b00e013
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 02071A2C f083bd18
	ldr      r0, [sp, #0x2c]          ; 02071A30 2c009de5
	tst      r0, #4                   ; 02071A34 040010e3
	bne      .loc_02071A48            ; 02071A38 0200001a
	ldrsb    r0, [sb, #0xae]          ; 02071A3C de0ad9e1
	cmp      r0, #0                   ; 02071A40 000050e3
	bne      .loc_02071A64            ; 02071A44 0600001a
.loc_02071A48:
	ldrsb    r0, [sb, #0xaf]          ; 02071A48 df0ad9e1
	cmp      r0, #4                   ; 02071A4C 040050e3
	addeq    sp, sp, #0xc             ; 02071A50 0cd08d02
	mvneq    r0, #0x1b                ; 02071A54 1b00e003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02071A58 f083bd08
	mov      r5, #0                   ; 02071A5C 0050a0e3
	b        .loc_02071A7C            ; 02071A60 050000ea
.loc_02071A64:
	bl       Thunk_02007358           ; 02071A64 3b56feeb
	cmp      r0, #0x12                ; 02071A68 120050e3
	addeq    sp, sp, #0xc             ; 02071A6C 0cd08d02
	mvneq    r0, #0x1b                ; 02071A70 1b00e003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02071A74 f083bd08
	mov      r5, #1                   ; 02071A78 0150a0e3
.loc_02071A7C:
	cmp      sb, #0                   ; 02071A7C 000059e3
	mov      r1, #0                   ; 02071A80 0010a0e3
	beq      .loc_02071A94            ; 02071A84 0200000a
	ldrsh    r0, [sb, #0xac]          ; 02071A88 fc0ad9e1
	tst      r0, #1                   ; 02071A8C 010010e3
	movne    r1, #1                   ; 02071A90 0110a013
.loc_02071A94:
	cmp      r1, #0                   ; 02071A94 000051e3
	addeq    sp, sp, #0xc             ; 02071A98 0cd08d02
	mvneq    r0, #0x26                ; 02071A9C 2600e003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02071AA0 f083bd08
	ldrsb    r0, [sb, #0xaf]          ; 02071AA4 df0ad9e1
	mov      r1, #1                   ; 02071AA8 0110a0e3
	cmp      r0, #0                   ; 02071AAC 000050e3
	cmpne    r0, #4                   ; 02071AB0 04005013
	movne    r1, #0                   ; 02071AB4 0010a013
	cmp      r1, #0                   ; 02071AB8 000051e3
	beq      .loc_02071AE4            ; 02071ABC 0800000a
	ldrsh    r0, [sb, #0xac]          ; 02071AC0 fc0ad9e1
	tst      r0, #4                   ; 02071AC4 040010e3
	beq      .loc_02071AD8            ; 02071AC8 0200000a
	ldrsh    r0, [sb, #0xac]          ; 02071ACC fc0ad9e1
	tst      r0, #8                   ; 02071AD0 080010e3
	beq      .loc_02071AE4            ; 02071AD4 0200000a
.loc_02071AD8:
	add      sp, sp, #0xc             ; 02071AD8 0cd08de2
	mvn      r0, #0x37                ; 02071ADC 3700e0e3
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02071AE0 f083bde8
.loc_02071AE4:
	ldr      r4, [sb, #0xa0]          ; 02071AE4 a04099e5
	tst      r5, #1                   ; 02071AE8 010015e3
	add      r0, r4, #0xe0            ; 02071AEC e00084e2
	bne      .loc_02071B0C            ; 02071AF0 0500001a
	bl       Sub_02005F34             ; 02071AF4 0e51feeb
	cmp      r0, #0                   ; 02071AF8 000050e3
	bne      .loc_02071B10            ; 02071AFC 0300001a
	add      sp, sp, #0xc             ; 02071B00 0cd08de2
	mvn      r0, #5                   ; 02071B04 0500e0e3
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02071B08 f083bde8
.loc_02071B0C:
	bl       Sub_02005E8C             ; 02071B0C de50feeb
.loc_02071B10:
	ldr      r0, [sp, #0x28]          ; 02071B10 28009de5
	ldr      ip, [sp, #0x2c]          ; 02071B14 2cc09de5
	str      r0, [sp]                 ; 02071B18 00008de5
	mov      r0, sb                   ; 02071B1C 0900a0e1
	mov      r1, r8                   ; 02071B20 0810a0e1
	mov      r2, r7                   ; 02071B24 0720a0e1
	mov      r3, r6                   ; 02071B28 0630a0e1
	stmib    sp, {r5, ip}             ; 02071B2C 20108de9
	bl       Sub_02071B4C             ; 02071B30 050000eb
	mov      r5, r0                   ; 02071B34 0050a0e1
	add      r0, r4, #0xe0            ; 02071B38 e00084e2
	bl       Thunk_02005EDC           ; 02071B3C e650feeb
	mov      r0, r5                   ; 02071B40 0500a0e1
	add      sp, sp, #0xc             ; 02071B44 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02071B48 f083bde8


Sub_02071B4C::
; General logic (not yet identified)
; arm at 0x02071B4C, 0x9C bytes
; calls: Sub_0207200C, Sub_02071BE8, Sub_02071F70
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02071B4C f0412de9
	sub      sp, sp, #8               ; 02071B50 08d04de2
	ldr      r4, [sp, #0x28]          ; 02071B54 28409de5
	mov      r7, r0                   ; 02071B58 0070a0e1
	tst      r4, #2                   ; 02071B5C 020014e3
	ldr      r4, [r7, #0xa0]          ; 02071B60 a04097e5
	cmpne    r4, #0                   ; 02071B64 00005413
	movne    r6, #1                   ; 02071B68 0160a013
	moveq    r6, #0                   ; 02071B6C 0060a003
	cmp      r6, #0                   ; 02071B70 000056e3
	ldrsbne  r5, [r4, #0xfe]          ; 02071B74 de5fd411
	movne    r0, #1                   ; 02071B78 0100a013
	strbne   r0, [r4, #0xfe]          ; 02071B7C fe00c415
	ldrsb    r0, [r7, #0xaf]          ; 02071B80 df0ad7e1
	cmp      r0, #1                   ; 02071B84 010050e3
	bne      .loc_02071BAC            ; 02071B88 0700001a
	ldr      r0, [sp, #0x20]          ; 02071B8C 20009de5
	ldr      ip, [sp, #0x24]          ; 02071B90 24c09de5
	str      r0, [sp]                 ; 02071B94 00008de5
	mov      r0, r7                   ; 02071B98 0700a0e1
	str      ip, [sp, #4]             ; 02071B9C 04c08de5
	bl       Sub_0207200C             ; 02071BA0 190100eb
	mov      r8, r0                   ; 02071BA4 0080a0e1
	b        .loc_02071BD4            ; 02071BA8 090000ea
.loc_02071BAC:
	ldr      r0, [sp, #0x20]          ; 02071BAC 20009de5
	ldr      ip, [sp, #0x24]          ; 02071BB0 24c09de5
	str      r0, [sp]                 ; 02071BB4 00008de5
	mov      r0, r7                   ; 02071BB8 0700a0e1
	str      ip, [sp, #4]             ; 02071BBC 04c08de5
	bl       Sub_02071BE8             ; 02071BC0 080000eb
	movs     r8, r0                   ; 02071BC4 0080b0e1
	bmi      .loc_02071BD4            ; 02071BC8 0100004a
	mov      r0, r7                   ; 02071BCC 0700a0e1
	bl       Sub_02071F70             ; 02071BD0 e60000eb
.loc_02071BD4:
	cmp      r6, #0                   ; 02071BD4 000056e3
	strbne   r5, [r4, #0xfe]          ; 02071BD8 fe50c415
	mov      r0, r8                   ; 02071BDC 0800a0e1
	add      sp, sp, #8               ; 02071BE0 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02071BE4 f081bde8


Sub_02071BE8::
; General logic (not yet identified)
; arm at 0x02071BE8, 0x70 bytes
; calls: Sub_02071DD4, Sub_02071C58
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02071BE8 f8402de9
	mov      r7, r0                   ; 02071BEC 0070a0e1
	ldrsb    ip, [r7, #0xaf]          ; 02071BF0 dfcad7e1
	mov      r6, r1                   ; 02071BF4 0160a0e1
	mov      r5, r2                   ; 02071BF8 0250a0e1
	mov      r4, r3                   ; 02071BFC 0340a0e1
	cmp      ip, #4                   ; 02071C00 04005ce3
	bne      .loc_02071C18            ; 02071C04 0300001a
	ldr      r4, [sp, #0x18]          ; 02071C08 18409de5
	str      r4, [sp]                 ; 02071C0C 00408de5
	bl       Sub_02071DD4             ; 02071C10 6f0000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02071C14 f880bde8
.loc_02071C18:
	ldr      ip, [sp, #0x18]          ; 02071C18 18c09de5
	str      ip, [sp]                 ; 02071C1C 00c08de5
	bl       Sub_02071C58             ; 02071C20 0c0000eb
	cmn      r0, #6                   ; 02071C24 060070e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02071C28 f880bd18
	ldr      r1, [sp, #0x1c]          ; 02071C2C 1c109de5
	tst      r1, #1                   ; 02071C30 010011e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02071C34 f880bd08
	ldr      ip, [sp, #0x18]          ; 02071C38 18c09de5
	mov      r0, r7                   ; 02071C3C 0700a0e1
	mov      r1, r6                   ; 02071C40 0610a0e1
	mov      r2, r5                   ; 02071C44 0520a0e1
	mov      r3, r4                   ; 02071C48 0430a0e1
	str      ip, [sp]                 ; 02071C4C 00c08de5
	bl       Sub_02071DD4             ; 02071C50 5f0000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02071C54 f880bde8


Sub_02071C58::
; General logic (not yet identified)
; arm at 0x02071C58, 0x108 bytes
; calls: OsDisableIrq, Sub_02071D60, Sub_02008260, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02071C58 f8432de9
	sub      sp, sp, #0x10            ; 02071C5C 10d04de2
	mov      sb, r0                   ; 02071C60 0090a0e1
	mov      r8, r1                   ; 02071C64 0180a0e1
	mov      r7, r2                   ; 02071C68 0270a0e1
	mov      r6, r3                   ; 02071C6C 0360a0e1
	bl       OsDisableIrq             ; 02071C70 9f55feeb
	add      r1, sp, #8               ; 02071C74 08108de2
	mov      r4, r0                   ; 02071C78 0040a0e1
	str      r1, [sp]                 ; 02071C7C 00108de5
	add      r1, sp, #0xc             ; 02071C80 0c108de2
	mov      r0, sb                   ; 02071C84 0900a0e1
	add      r2, sp, #6               ; 02071C88 06208de2
	add      r3, sp, #4               ; 02071C8C 04308de2
	bl       Sub_02071D60             ; 02071C90 320000eb
	cmp      r0, #0                   ; 02071C94 000050e3
	beq      .loc_02071CFC            ; 02071C98 1700000a
	ldr      r5, [sp, #0xc]           ; 02071C9C 0c509de5
	cmp      r5, #0                   ; 02071CA0 000055e3
	mvneq    r5, #5                   ; 02071CA4 0550e003
	beq      .loc_02071D18            ; 02071CA8 1a00000a
	ldrsb    r1, [sb, #0xaf]          ; 02071CAC df1ad9e1
	cmp      r7, r5                   ; 02071CB0 050057e1
	mov      r2, #1                   ; 02071CB4 0120a0e3
	movgt    r7, r5                   ; 02071CB8 0570a0c1
	cmp      r1, #0                   ; 02071CBC 000051e3
	cmpne    r1, #4                   ; 02071CC0 04005113
	movne    r2, #0                   ; 02071CC4 0020a013
	cmp      r2, #0                   ; 02071CC8 000052e3
	mov      r1, r8                   ; 02071CCC 0810a0e1
	mov      r2, r7                   ; 02071CD0 0720a0e1
	movne    r5, r7                   ; 02071CD4 0750a011
	bl       Sub_02008260             ; 02071CD8 6059feeb
	ldr      r1, [sb, #0xa0]          ; 02071CDC a01099e5
	ldrsb    r0, [r1, #0xfe]          ; 02071CE0 de0fd1e1
	cmp      r0, #0                   ; 02071CE4 000050e3
	bne      .loc_02071D18            ; 02071CE8 0a00001a
	ldr      r0, [r1, #0xf8]          ; 02071CEC f80091e5
	add      r0, r0, r5               ; 02071CF0 050080e0
	str      r0, [r1, #0xf8]          ; 02071CF4 f80081e5
	b        .loc_02071D18            ; 02071CF8 060000ea
.loc_02071CFC:
	ldr      r0, [sp, #0xc]           ; 02071CFC 0c009de5
	mov      r5, #0                   ; 02071D00 0050a0e3
	cmp      r0, #0                   ; 02071D04 000050e3
	ldrsh    r0, [sb, #0xac]          ; 02071D08 fc0ad9e1
	mvnne    r5, #0x1b                ; 02071D0C 1b50e013
	bic      r0, r0, #6               ; 02071D10 0600c0e3
	strh     r0, [sb, #0xac]          ; 02071D14 bc0ac9e1
.loc_02071D18:
	cmp      r5, #0                   ; 02071D18 000055e3
	blt      .loc_02071D4C            ; 02071D1C 0a0000ba
	cmp      r6, #0                   ; 02071D20 000056e3
	ldrne    r1, [sp, #0x30]          ; 02071D24 30109d15
	cmpne    r1, #0                   ; 02071D28 00005113
	ldrhne   r0, [sp, #4]             ; 02071D2C b400dd11
	strhne   r0, [r6]                 ; 02071D30 b000c611
	ldrne    r0, [sp, #8]             ; 02071D34 08009d15
	strne    r0, [r1]                 ; 02071D38 00008115
	ldrh     r0, [sb, #0xb0]          ; 02071D3C b00bd9e1
	cmp      r0, #0                   ; 02071D40 000050e3
	ldrheq   r0, [sp, #6]             ; 02071D44 b600dd01
	strheq   r0, [sb, #0xb0]          ; 02071D48 b00bc901
.loc_02071D4C:
	mov      r0, r4                   ; 02071D4C 0400a0e1
	bl       OsRestoreIrq             ; 02071D50 6c55feeb
	mov      r0, r5                   ; 02071D54 0500a0e1
	add      sp, sp, #0x10            ; 02071D58 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02071D5C f883bde8


Sub_02071D60::
; Leaf function (calls nothing)
; arm at 0x02071D60, 0x74 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02071D60 38402de9
	ldr      r0, [r0, #0xa0]          ; 02071D64 a00090e5
	ldr      r4, [r0, #0xc4]          ; 02071D68 c44090e5
	ldr      r5, [r0, #0xf8]          ; 02071D6C f85090e5
	ldr      r0, [r4, #0x50]          ; 02071D70 500094e5
	subs     lr, r0, r5               ; 02071D74 05e050e0
	bmi      .loc_02071DB8            ; 02071D78 0e00004a
	ldrh     ip, [r4, #0xa]           ; 02071D7C bac0d4e1
	ldr      r0, [sp, #0x10]          ; 02071D80 10009de5
	cmp      lr, #0                   ; 02071D84 00005ee3
	strh     ip, [r2]                 ; 02071D88 b0c0c2e1
	ldrh     r2, [r4, #0x18]          ; 02071D8C b821d4e1
	strh     r2, [r3]                 ; 02071D90 b020c3e1
	ldr      r2, [r4, #0x1c]          ; 02071D94 1c2094e5
	str      r2, [r0]                 ; 02071D98 002080e5
	str      lr, [r1]                 ; 02071D9C 00e081e5
	bne      .loc_02071DC8            ; 02071DA0 0800001a
	ldrb     r0, [r4, #8]             ; 02071DA4 0800d4e5
	cmp      r0, #4                   ; 02071DA8 040050e3
	beq      .loc_02071DC8            ; 02071DAC 0500000a
	mov      r0, #0                   ; 02071DB0 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02071DB4 3880bde8
.loc_02071DB8:
	mvn      r0, #0                   ; 02071DB8 0000e0e3
	str      r0, [r1]                 ; 02071DBC 000081e5
	mov      r0, #0                   ; 02071DC0 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02071DC4 3880bde8
.loc_02071DC8:
	ldr      r0, [r4, #0x4c]          ; 02071DC8 4c0094e5
	add      r0, r0, r5               ; 02071DCC 050080e0
	pop      {r3, r4, r5, pc}         ; 02071DD0 3880bde8


Sub_02071DD4::
; General logic (not yet identified)
; arm at 0x02071DD4, 0x4C bytes
; calls: Sub_02071178, Thunk_020712C4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02071DD4 f8402de9
	mov      r7, r0                   ; 02071DD8 0070a0e1
	mov      r6, r1                   ; 02071DDC 0160a0e1
	mov      r5, r2                   ; 02071DE0 0250a0e1
	; func pointer
	ldr      r0, [pc, #0x30]          ; 02071DE4 30009fe5
	mov      r1, r7                   ; 02071DE8 0710a0e1
	mov      r2, #1                   ; 02071DEC 0120a0e3
	mov      r4, r3                   ; 02071DF0 0340a0e1
	bl       Sub_02071178             ; 02071DF4 dffcffeb
	mov      r1, r0                   ; 02071DF8 0010a0e1
	str      r6, [r1, #0x10]          ; 02071DFC 106081e5
	str      r5, [r1, #0x14]          ; 02071E00 145081e5
	ldr      r2, [sp, #0x18]          ; 02071E04 18209de5
	str      r4, [r1, #0x18]          ; 02071E08 184081e5
	mov      r0, r7                   ; 02071E0C 0700a0e1
	str      r2, [r1, #0x1c]          ; 02071E10 1c2081e5
	bl       Thunk_020712C4           ; 02071E14 2afdffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02071E18 f880bde8
	; func pointer -> Sub_02071E20
	.word    0x02071E20          ; 02071E1C


Sub_02071E20::
; Contains a loop
; arm at 0x02071E20, 0x150 bytes
; calls: Sub_020546DC, Sub_02005934, Sub_02008260, Sub_02054890, Sub_02071C58, Sub_02071FD0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02071E20 f04f2de9
	sub      sp, sp, #0x14            ; 02071E24 14d04de2
	ldr      r7, [r0, #4]             ; 02071E28 047090e5
	ldr      r1, [r0, #0x10]          ; 02071E2C 101090e5
	ldr      r8, [r7, #0xa0]          ; 02071E30 a08097e5
	str      r1, [sp, #0xc]           ; 02071E34 0c108de5
	ldr      r1, [r0, #0x18]          ; 02071E38 181090e5
	ldr      sl, [r0, #0x14]          ; 02071E3C 14a090e5
	ldr      r0, [r0, #0x1c]          ; 02071E40 1c0090e5
	ldr      sb, [r8, #0xf8]          ; 02071E44 f89098e5
	str      r1, [sp, #8]             ; 02071E48 08108de5
	str      r0, [sp, #4]             ; 02071E4C 04008de5
	mov      r4, #0                   ; 02071E50 0040a0e3
	mov      r5, #1                   ; 02071E54 0150a0e3
	mov      fp, #0xa                 ; 02071E58 0ab0a0e3
	add      r6, sp, #0x10            ; 02071E5C 10608de2
.loc_02071E60:
	mov      r0, r6                   ; 02071E60 0600a0e1
	bl       Sub_020546DC             ; 02071E64 1c8affeb
	cmp      r0, #0                   ; 02071E68 000050e3
	beq      .loc_02071EB4            ; 02071E6C 1000000a
	ldr      r1, [sp, #0x10]          ; 02071E70 10109de5
	sub      r1, r1, sb               ; 02071E74 091041e0
	cmp      r1, #0                   ; 02071E78 000051e3
	bgt      .loc_02071EB4            ; 02071E7C 0c0000ca
	ldrsb    r0, [r7, #0xaf]          ; 02071E80 df0ad7e1
	mov      r1, r5                   ; 02071E84 0510a0e1
	cmp      r0, #0                   ; 02071E88 000050e3
	cmpne    r0, #4                   ; 02071E8C 04005013
	movne    r1, r4                   ; 02071E90 0410a011
	cmp      r1, #0                   ; 02071E94 000051e3
	ldrbne   r0, [r7, #8]             ; 02071E98 0800d715
	cmpne    r0, #4                   ; 02071E9C 04005013
	movne    r0, #0                   ; 02071EA0 0000a013
	bne      .loc_02071EB4            ; 02071EA4 0200001a
	mov      r0, fp                   ; 02071EA8 0b00a0e1
	bl       Sub_02005934             ; 02071EAC a04efeeb
	b        .loc_02071E60            ; 02071EB0 eaffffea
.loc_02071EB4:
	ldrsh    r1, [r7, #0xac]          ; 02071EB4 fc1ad7e1
	tst      r1, #0x80                ; 02071EB8 800011e3
	addne    sp, sp, #0x14            ; 02071EBC 14d08d12
	mvnne    r0, #0xe                 ; 02071EC0 0e00e013
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02071EC4 f08fbd18
	ldrsb    r1, [r7, #0xaf]          ; 02071EC8 df1ad7e1
	cmp      r1, #4                   ; 02071ECC 040051e3
	bne      .loc_02071F10            ; 02071ED0 0e00001a
	cmp      r0, #0                   ; 02071ED4 000050e3
	addeq    sp, sp, #0x14            ; 02071ED8 14d08d02
	moveq    r0, #0                   ; 02071EDC 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02071EE0 f08fbd08
	ldr      r1, [sp, #0x10]          ; 02071EE4 10109de5
	cmp      sl, r1                   ; 02071EE8 01005ae1
	movhi    sl, r1                   ; 02071EEC 01a0a081
	ldr      r1, [sp, #0xc]           ; 02071EF0 0c109de5
	mov      r2, sl                   ; 02071EF4 0a20a0e1
	bl       Sub_02008260             ; 02071EF8 d858feeb
	mov      r0, sl                   ; 02071EFC 0a00a0e1
	bl       Sub_02054890             ; 02071F00 628affeb
	add      sp, sp, #0x14            ; 02071F04 14d08de2
	mov      r0, sl                   ; 02071F08 0a00a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02071F0C f08fbde8
.loc_02071F10:
	cmp      r0, #0                   ; 02071F10 000050e3
	moveq    r4, #0                   ; 02071F14 0040a003
	beq      .loc_02071F3C            ; 02071F18 0700000a
	ldr      r4, [sp, #4]             ; 02071F1C 04409de5
	ldr      r1, [sp, #0xc]           ; 02071F20 0c109de5
	ldr      r3, [sp, #8]             ; 02071F24 08309de5
	mov      r0, r7                   ; 02071F28 0700a0e1
	mov      r2, sl                   ; 02071F2C 0a20a0e1
	str      r4, [sp]                 ; 02071F30 00408de5
	bl       Sub_02071C58             ; 02071F34 47ffffeb
	mov      r4, r0                   ; 02071F38 0040a0e1
.loc_02071F3C:
	cmp      r4, #0                   ; 02071F3C 000054e3
	addle    sp, sp, #0x14            ; 02071F40 14d08dd2
	movle    r0, r4                   ; 02071F44 0400a0d1
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02071F48 f08fbdd8
	ldrh     r0, [r8, #0xfc]          ; 02071F4C bc0fd8e1
	ldr      r1, [r8, #0xf8]          ; 02071F50 f81098e5
	cmp      r1, r0                   ; 02071F54 000051e1
	blt      .loc_02071F64            ; 02071F58 010000ba
	mov      r0, r7                   ; 02071F5C 0700a0e1
	bl       Sub_02071FD0             ; 02071F60 1a0000eb
.loc_02071F64:
	mov      r0, r4                   ; 02071F64 0400a0e1
	add      sp, sp, #0x14            ; 02071F68 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02071F6C f08fbde8


Sub_02071F70::
; General logic (not yet identified)
; arm at 0x02071F70, 0x50 bytes
; calls: Sub_02071178, Thunk_020712C4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02071F70 38402de9
	mov      r5, r0                   ; 02071F74 0050a0e1
	ldr      r1, [r5, #0xa0]          ; 02071F78 a01095e5
	ldrh     r0, [r1, #0xfc]          ; 02071F7C bc0fd1e1
	ldr      r1, [r1, #0xf8]          ; 02071F80 f81091e5
	cmp      r1, r0                   ; 02071F84 000051e1
	movlt    r0, #0                   ; 02071F88 0000a0b3
	poplt    {r3, r4, r5, pc}         ; 02071F8C 3880bdb8
	mov      r4, #0                   ; 02071F90 0040a0e3
	; func pointer
	ldr      r0, [pc, #0x20]          ; 02071F94 20009fe5
	mov      r1, r5                   ; 02071F98 0510a0e1
	mov      r2, r4                   ; 02071F9C 0420a0e1
	bl       Sub_02071178             ; 02071FA0 74fcffeb
	movs     r1, r0                   ; 02071FA4 0010b0e1
	subeq    r0, r4, #0x21            ; 02071FA8 21004402
	popeq    {r3, r4, r5, pc}         ; 02071FAC 3880bd08
	mov      r0, r5                   ; 02071FB0 0500a0e1
	bl       Thunk_020712C4           ; 02071FB4 c2fcffeb
	pop      {r3, r4, r5, pc}         ; 02071FB8 3880bde8
	; func pointer -> Thunk_02071FC0
	.word    0x02071FC0          ; 02071FBC


Thunk_02071FC0::
; Thunk/veneer: forwards control to another routine
; arm at 0x02071FC0, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0, #4]             ; 02071FC0 040090e5
	; func pointer
	ldr      ip, [pc]                 ; 02071FC4 00c09fe5
	bx       ip                       ; 02071FC8 1cff2fe1
	; func pointer -> Sub_02071FD0
	.word    0x02071FD0          ; 02071FCC


Sub_02071FD0::
; General logic (not yet identified)
; arm at 0x02071FD0, 0x3C bytes
; calls: OsDisableIrq, Sub_02054890, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02071FD0 70402de9
	ldr      r4, [r0, #0xa0]          ; 02071FD4 a04090e5
	bl       OsDisableIrq             ; 02071FD8 c554feeb
	ldr      r6, [r4, #0xf8]          ; 02071FDC f86094e5
	mov      r5, r0                   ; 02071FE0 0050a0e1
	cmp      r6, #0                   ; 02071FE4 000056e3
	beq      .loc_02071FFC            ; 02071FE8 0300000a
	mov      r1, #0                   ; 02071FEC 0010a0e3
	mov      r0, r6                   ; 02071FF0 0600a0e1
	str      r1, [r4, #0xf8]          ; 02071FF4 f81084e5
	bl       Sub_02054890             ; 02071FF8 248affeb
.loc_02071FFC:
	mov      r0, r5                   ; 02071FFC 0500a0e1
	bl       OsRestoreIrq             ; 02072000 c054feeb
	mov      r0, r6                   ; 02072004 0600a0e1
	pop      {r4, r5, r6, pc}         ; 02072008 7080bde8


Sub_0207200C::
; Contains a loop
; arm at 0x0207200C, 0x144 bytes
; calls: OsDisableIrq, Sub_020056AC, Sub_02073594, Sub_02008260, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0207200C f04f2de9
	sub      sp, sp, #0xc             ; 02072010 0cd04de2
	mov      sl, r0                   ; 02072014 00a0a0e1
	ldr      r6, [sl, #0xa0]          ; 02072018 a0609ae5
	str      r1, [sp]                 ; 0207201C 00108de5
	str      r2, [sp, #4]             ; 02072020 04208de5
	mov      fp, r3                   ; 02072024 03b0a0e1
	bl       OsDisableIrq             ; 02072028 b154feeb
	ldr      r7, [r6, #0x104]         ; 0207202C 047196e5
	str      r0, [sp, #8]             ; 02072030 08008de5
	cmp      r7, #0                   ; 02072034 000057e3
	bne      .loc_020720A4            ; 02072038 1900001a
	ldr      r0, [sp, #0x34]          ; 0207203C 34009de5
	mov      r4, #1                   ; 02072040 0140a0e3
	and      sb, r0, #1               ; 02072044 019000e2
	mov      r5, #0                   ; 02072048 0050a0e3
.loc_0207204C:
	cmp      sb, #0                   ; 0207204C 000059e3
	mvneq    r8, #5                   ; 02072050 0580e003
	beq      .loc_020720A4            ; 02072054 1200000a
	add      r0, r6, #0x10c           ; 02072058 430f86e2
	bl       Sub_020056AC             ; 0207205C 924dfeeb
	mov      r0, sl                   ; 02072060 0a00a0e1
	bl       Sub_02073594             ; 02072064 4a0500eb
	cmp      r0, #0                   ; 02072068 000050e3
	bne      .loc_02072090            ; 0207206C 0700001a
	mov      r1, r5                   ; 02072070 0510a0e1
	cmp      sl, #0                   ; 02072074 00005ae3
	beq      .loc_02072088            ; 02072078 0200000a
	ldrsh    r0, [sl, #0xac]          ; 0207207C fc0adae1
	tst      r0, #1                   ; 02072080 010010e3
	movne    r1, r4                   ; 02072084 0410a011
.loc_02072088:
	cmp      r1, #0                   ; 02072088 000051e3
	bne      .loc_02072098            ; 0207208C 0100001a
.loc_02072090:
	mvn      r8, #0x37                ; 02072090 3780e0e3
	b        .loc_020720A4            ; 02072094 020000ea
.loc_02072098:
	ldr      r7, [r6, #0x104]         ; 02072098 047196e5
	cmp      r7, #0                   ; 0207209C 000057e3
	beq      .loc_0207204C            ; 020720A0 e9ffff0a
.loc_020720A4:
	cmp      r7, #0                   ; 020720A4 000057e3
	beq      .loc_02072138            ; 020720A8 2200000a
	ldrh     r1, [r7, #4]             ; 020720AC b410d7e1
	ldr      r0, [sp, #4]             ; 020720B0 04009de5
	cmp      r0, r1                   ; 020720B4 010050e1
	strgt    r1, [sp, #4]             ; 020720B8 04108dc5
	ldr      r1, [sp]                 ; 020720BC 00109de5
	ldr      r2, [sp, #4]             ; 020720C0 04209de5
	add      r0, r7, #0xc             ; 020720C4 0c0087e2
	bl       Sub_02008260             ; 020720C8 6458feeb
	cmp      fp, #0                   ; 020720CC 00005be3
	ldrhne   r0, [r7, #6]             ; 020720D0 b600d711
	ldr      r1, [sp, #0x30]          ; 020720D4 30109de5
	strhne   r0, [fp]                 ; 020720D8 b000cb11
	cmp      r1, #0                   ; 020720DC 000051e3
	ldrne    r0, [r7, #8]             ; 020720E0 08009715
	strne    r0, [r1]                 ; 020720E4 00008115
	ldrsb    r0, [r6, #0xfe]          ; 020720E8 de0fd6e1
	ldrh     r8, [r7, #4]             ; 020720EC b480d7e1
	cmp      r0, #0                   ; 020720F0 000050e3
	bne      .loc_02072138            ; 020720F4 0f00001a
	ldr      r0, [r7]                 ; 020720F8 000097e5
	; ptr 0x021517FC
	ldr      r1, [pc, #0x48]          ; 020720FC 48109fe5
	str      r0, [r6, #0x104]         ; 02072100 040186e5
	ldr      r0, [r7]                 ; 02072104 000097e5
	cmp      r0, #0                   ; 02072108 000050e3
	moveq    r0, #0                   ; 0207210C 0000a003
	streq    r0, [r6, #0x100]         ; 02072110 00018605
	ldr      r1, [r1]                 ; 02072114 001091e5
	mov      r0, r7                   ; 02072118 0700a0e1
	ldr      r1, [r1, #0x1c]          ; 0207211C 1c1091e5
	blx      r1                       ; 02072120 31ff2fe1
	add      r1, r6, #0x100           ; 02072124 011c86e2
	ldrh     r2, [r1, #8]             ; 02072128 b820d1e1
	lsl      r0, r8, #0x10            ; 0207212C 0808a0e1
	sub      r0, r2, r0, lsr #16      ; 02072130 200842e0
	strh     r0, [r1, #8]             ; 02072134 b800c1e1
.loc_02072138:
	ldr      r0, [sp, #8]             ; 02072138 08009de5
	bl       OsRestoreIrq             ; 0207213C 7154feeb
	mov      r0, r8                   ; 02072140 0800a0e1
	add      sp, sp, #0xc             ; 02072144 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02072148 f08fbde8
	.word    0x021517FC          ; 0207214C


Sub_02072150::
; General logic (not yet identified)
; arm at 0x02072150, 0x11C bytes
; calls: OsDisableIrq, Sub_02008260, Sub_020056FC, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02072150 f8432de9
	mov      r7, r2                   ; 02072154 0270a0e1
	ldr      r4, [r7, #0xa0]          ; 02072158 a04097e5
	mov      sb, r0                   ; 0207215C 0090a0e1
	mov      r8, r1                   ; 02072160 0180a0e1
	bl       OsDisableIrq             ; 02072164 6254feeb
	add      r1, r4, #0x100           ; 02072168 011c84e2
	ldrh     r2, [r1, #8]             ; 0207216C b820d1e1
	ldrh     r1, [r1, #0xa]           ; 02072170 ba10d1e1
	mov      r6, r0                   ; 02072174 0060a0e1
	add      r0, r2, r8               ; 02072178 080082e0
	cmp      r1, r0                   ; 0207217C 000051e1
	blo      .loc_0207221C            ; 02072180 2500003a
	; ptr 0x021517FC
	ldr      r1, [pc, #0xd8]          ; 02072184 d8109fe5
	add      r0, r8, #0xc             ; 02072188 0c0088e2
	ldr      r1, [r1]                 ; 0207218C 001091e5
	ldr      r1, [r1, #0x18]          ; 02072190 181091e5
	blx      r1                       ; 02072194 31ff2fe1
	movs     r5, r0                   ; 02072198 0050b0e1
	beq      .loc_02072208            ; 0207219C 1900000a
	add      r1, r4, #0x100           ; 020721A0 011c84e2
	ldrh     r3, [r1, #8]             ; 020721A4 b830d1e1
	lsl      r0, r8, #0x10            ; 020721A8 0808a0e1
	mov      r2, #0                   ; 020721AC 0020a0e3
	add      r3, r3, r0, lsr #16      ; 020721B0 203883e0
	strh     r3, [r1, #8]             ; 020721B4 b830c1e1
	str      r2, [r5]                 ; 020721B8 002085e5
	lsr      r0, r0, #0x10            ; 020721BC 2008a0e1
	strh     r0, [r5, #4]             ; 020721C0 b400c5e1
	ldrh     r1, [r7, #0x18]          ; 020721C4 b811d7e1
	mov      r0, sb                   ; 020721C8 0900a0e1
	mov      r2, r8                   ; 020721CC 0820a0e1
	strh     r1, [r5, #6]             ; 020721D0 b610c5e1
	ldr      r3, [r7, #0x1c]          ; 020721D4 1c3097e5
	add      r1, r5, #0xc             ; 020721D8 0c1085e2
	str      r3, [r5, #8]             ; 020721DC 083085e5
	bl       Sub_02008260             ; 020721E0 1e58feeb
	ldr      r0, [r4, #0x100]         ; 020721E4 000194e5
	cmp      r0, #0                   ; 020721E8 000050e3
	ldrne    r0, [r4, #0x100]         ; 020721EC 00019415
	strne    r5, [r0]                 ; 020721F0 00508015
	str      r5, [r4, #0x100]         ; 020721F4 005184e5
	ldr      r0, [r4, #0x104]         ; 020721F8 040194e5
	cmp      r0, #0                   ; 020721FC 000050e3
	streq    r5, [r4, #0x104]         ; 02072200 04518405
	b        .loc_0207222C            ; 02072204 080000ea
.loc_02072208:
	ldr      r0, [pc, #0x58]          ; 02072208 58009fe5
	ldr      r1, [r0]                 ; 0207220C 001090e5
	add      r1, r1, #1               ; 02072210 011081e2
	str      r1, [r0]                 ; 02072214 001080e5
	b        .loc_0207222C            ; 02072218 030000ea
.loc_0207221C:
	ldr      r0, [pc, #0x44]          ; 0207221C 44009fe5
	ldr      r1, [r0, #4]             ; 02072220 041090e5
	add      r1, r1, #1               ; 02072224 011081e2
	str      r1, [r0, #4]             ; 02072228 041080e5
.loc_0207222C:
	ldrh     r0, [r7, #0xb0]          ; 0207222C b00bd7e1
	ldrh     r2, [r7, #0x1a]          ; 02072230 ba21d7e1
	ldr      r1, [r7, #0x20]          ; 02072234 201097e5
	cmp      r0, #0                   ; 02072238 000050e3
	ldrheq   r0, [r7, #0xa]           ; 0207223C ba00d701
	strh     r2, [r7, #0x18]          ; 02072240 b821c7e1
	str      r1, [r7, #0x1c]          ; 02072244 1c1087e5
	strheq   r0, [r7, #0xb0]          ; 02072248 b00bc701
	add      r0, r4, #0x10c           ; 0207224C 430f84e2
	bl       Sub_020056FC             ; 02072250 294dfeeb
	mov      r0, r6                   ; 02072254 0600a0e1
	bl       OsRestoreIrq             ; 02072258 2a54feeb
	mov      r0, #1                   ; 0207225C 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02072260 f883bde8
	.word    0x021517FC          ; 02072264
	.word    0x021698F4          ; 02072268


Sub_0207226C::
; General logic (not yet identified)
; arm at 0x0207226C, 0x114 bytes
; calls: Sub_02073594, Sub_02005F34, Sub_02005E8C, Sub_02072380, Thunk_02005EDC
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0207226C f0412de9
	sub      sp, sp, #8               ; 02072270 08d04de2
	mov      r8, r0                   ; 02072274 0080a0e1
	mov      r7, r1                   ; 02072278 0170a0e1
	mov      r6, r2                   ; 0207227C 0260a0e1
	mov      r5, r3                   ; 02072280 0350a0e1
	bl       Sub_02073594             ; 02072284 c20400eb
	cmp      r0, #0                   ; 02072288 000050e3
	addne    sp, sp, #8               ; 0207228C 08d08d12
	mvnne    r0, #0x1b                ; 02072290 1b00e013
	popne    {r4, r5, r6, r7, r8, pc} ; 02072294 f081bd18
	cmp      r8, #0                   ; 02072298 000058e3
	mov      r1, #0                   ; 0207229C 0010a0e3
	beq      .loc_020722B0            ; 020722A0 0200000a
	ldrsh    r0, [r8, #0xac]          ; 020722A4 fc0ad8e1
	tst      r0, #1                   ; 020722A8 010010e3
	movne    r1, #1                   ; 020722AC 0110a013
.loc_020722B0:
	cmp      r1, #0                   ; 020722B0 000051e3
	addeq    sp, sp, #8               ; 020722B4 08d08d02
	mvneq    r0, #0x26                ; 020722B8 2600e003
	popeq    {r4, r5, r6, r7, r8, pc} ; 020722BC f081bd08
	ldrsb    r0, [r8, #0xaf]          ; 020722C0 df0ad8e1
	mov      r1, #1                   ; 020722C4 0110a0e3
	cmp      r0, #0                   ; 020722C8 000050e3
	cmpne    r0, #4                   ; 020722CC 04005013
	movne    r1, #0                   ; 020722D0 0010a013
	cmp      r1, #0                   ; 020722D4 000051e3
	beq      .loc_02072300            ; 020722D8 0800000a
	ldrsh    r0, [r8, #0xac]          ; 020722DC fc0ad8e1
	tst      r0, #4                   ; 020722E0 040010e3
	beq      .loc_020722F4            ; 020722E4 0200000a
	ldrsh    r0, [r8, #0xac]          ; 020722E8 fc0ad8e1
	tst      r0, #8                   ; 020722EC 080010e3
	beq      .loc_02072300            ; 020722F0 0200000a
.loc_020722F4:
	add      sp, sp, #8               ; 020722F4 08d08de2
	mvn      r0, #0x37                ; 020722F8 3700e0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020722FC f081bde8
.loc_02072300:
	ldr      r0, [sp, #0x24]          ; 02072300 24009de5
	ldr      r4, [r8, #0xa4]          ; 02072304 a44098e5
	tst      r0, #4                   ; 02072308 040010e3
	bne      .loc_0207231C            ; 0207230C 0200001a
	ldrsb    r0, [r8, #0xae]          ; 02072310 de0ad8e1
	cmp      r0, #0                   ; 02072314 000050e3
	bne      .loc_0207233C            ; 02072318 0700001a
.loc_0207231C:
	add      r0, r4, #0xe0            ; 0207231C e00084e2
	bl       Sub_02005F34             ; 02072320 034ffeeb
	cmp      r0, #0                   ; 02072324 000050e3
	addeq    sp, sp, #8               ; 02072328 08d08d02
	mvneq    r0, #5                   ; 0207232C 0500e003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02072330 f081bd08
	mov      ip, #0                   ; 02072334 00c0a0e3
	b        .loc_02072348            ; 02072338 020000ea
.loc_0207233C:
	add      r0, r4, #0xe0            ; 0207233C e00084e2
	bl       Sub_02005E8C             ; 02072340 d14efeeb
	mov      ip, #1                   ; 02072344 01c0a0e3
.loc_02072348:
	ldr      r1, [sp, #0x20]          ; 02072348 20109de5
	mov      r0, r8                   ; 0207234C 0800a0e1
	str      r1, [sp]                 ; 02072350 00108de5
	mov      r1, r7                   ; 02072354 0710a0e1
	mov      r2, r6                   ; 02072358 0620a0e1
	mov      r3, r5                   ; 0207235C 0530a0e1
	str      ip, [sp, #4]             ; 02072360 04c08de5
	bl       Sub_02072380             ; 02072364 050000eb
	mov      r5, r0                   ; 02072368 0050a0e1
	add      r0, r4, #0xe0            ; 0207236C e00084e2
	bl       Thunk_02005EDC           ; 02072370 d94efeeb
	mov      r0, r5                   ; 02072374 0500a0e1
	add      sp, sp, #8               ; 02072378 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0207237C f081bde8


Sub_02072380::
; Contains a loop
; arm at 0x02072380, 0x104 bytes
; calls: Sub_02072484, Sub_0207252C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02072380 f84f2de9
	sub      sp, sp, #0x18            ; 02072384 18d04de2
	mov      sl, r0                   ; 02072388 00a0a0e1
	ldr      r4, [sl, #0xa4]          ; 0207238C a4409ae5
	ldrsb    r0, [sl, #0xaf]          ; 02072390 df0adae1
	ldr      r4, [r4, #0x10c]         ; 02072394 0c4194e5
	mov      sb, r1                   ; 02072398 0190a0e1
	str      r3, [sp, #0xc]           ; 0207239C 0c308de5
	cmp      r0, #1                   ; 020723A0 010050e3
	mov      r8, r2                   ; 020723A4 0280a0e1
	ldr      r7, [sp, #0x40]          ; 020723A8 40709de5
	ldr      r6, [sp, #0x44]          ; 020723AC 44609de5
	ldr      r0, [r4, #0x54]          ; 020723B0 540094e5
	mov      r5, #0                   ; 020723B4 0050a0e3
	bne      .loc_020723D8            ; 020723B8 0600001a
	sub      r0, r0, #0x2a            ; 020723BC 2a0040e2
	cmp      r8, r0                   ; 020723C0 000058e1
	addgt    sp, sp, #0x18            ; 020723C4 18d08dc2
	subgt    r0, r5, #0x23            ; 020723C8 230045c2
	popgt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020723CC f88fbdc8
	str      r8, [sp, #0x10]          ; 020723D0 10808de5
	b        .loc_020723E8            ; 020723D4 030000ea
.loc_020723D8:
	sub      r0, r0, #0x36            ; 020723D8 360040e2
	str      r0, [sp, #0x10]          ; 020723DC 10008de5
	cmp      r8, r0                   ; 020723E0 000058e1
	strle    r8, [sp, #0x10]          ; 020723E4 10808dd5
.loc_020723E8:
	cmp      r8, #0                   ; 020723E8 000058e3
	ble      .loc_02072478            ; 020723EC 210000da
	and      fp, r6, #1               ; 020723F0 01b006e2
.loc_020723F4:
	ldr      r2, [sp, #0x10]          ; 020723F4 10209de5
	mov      r0, sl                   ; 020723F8 0a00a0e1
	mov      r1, r8                   ; 020723FC 0810a0e1
	add      r3, sp, #0x14            ; 02072400 14308de2
	str      r6, [sp]                 ; 02072404 00608de5
	bl       Sub_02072484             ; 02072408 1d0000eb
	mov      r4, r0                   ; 0207240C 0040a0e1
	cmp      r4, #0                   ; 02072410 000054e3
	ble      .loc_02072454            ; 02072414 0e0000da
	ldr      r0, [sp, #0xc]           ; 02072418 0c009de5
	mov      r1, sb                   ; 0207241C 0910a0e1
	stm      sp, {r0, r7}             ; 02072420 81008de8
	str      r6, [sp, #8]             ; 02072424 08608de5
	ldr      r3, [sp, #0x14]          ; 02072428 14309de5
	mov      r0, sl                   ; 0207242C 0a00a0e1
	mov      r2, r4                   ; 02072430 0420a0e1
	bl       Sub_0207252C             ; 02072434 3c0000eb
	cmp      r0, #0                   ; 02072438 000050e3
	addle    sp, sp, #0x18            ; 0207243C 18d08dd2
	mvnle    r0, #5                   ; 02072440 0500e0d3
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02072444 f88fbdd8
	add      sb, sb, r4               ; 02072448 049089e0
	sub      r8, r8, r4               ; 0207244C 048048e0
	add      r5, r5, r4               ; 02072450 045085e0
.loc_02072454:
	cmp      fp, #0                   ; 02072454 00005be3
	bne      .loc_02072470            ; 02072458 0400001a
	cmp      r4, #0                   ; 0207245C 000054e3
	bgt      .loc_02072478            ; 02072460 040000ca
	add      sp, sp, #0x18            ; 02072464 18d08de2
	mvn      r0, #5                   ; 02072468 0500e0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207246C f88fbde8
.loc_02072470:
	cmp      r8, #0                   ; 02072470 000058e3
	bgt      .loc_020723F4            ; 02072474 deffffca
.loc_02072478:
	mov      r0, r5                   ; 02072478 0500a0e1
	add      sp, sp, #0x18            ; 0207247C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02072480 f88fbde8


Sub_02072484::
; Contains a loop
; arm at 0x02072484, 0x84 bytes
; calls: OsDisableIrq, Sub_02072508, Sub_020056AC, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02072484 f84f2de9
	mov      sl, r0                   ; 02072488 00a0a0e1
	mov      sb, r1                   ; 0207248C 0190a0e1
	mov      r8, r2                   ; 02072490 0280a0e1
	cmp      r8, sb                   ; 02072494 090058e1
	mov      r7, r3                   ; 02072498 0370a0e1
	ldr      r4, [sl, #0xa4]          ; 0207249C a4409ae5
	movgt    r8, sb                   ; 020724A0 0980a0c1
	bl       OsDisableIrq             ; 020724A4 9253feeb
	ldr      r1, [sp, #0x28]          ; 020724A8 28109de5
	mov      fp, r0                   ; 020724AC 00b0a0e1
	and      r6, r1, #1               ; 020724B0 016001e2
.loc_020724B4:
	mov      r0, sl                   ; 020724B4 0a00a0e1
	bl       Sub_02072508             ; 020724B8 120000eb
	mov      r5, r0                   ; 020724BC 0050a0e1
	cmp      r5, r8                   ; 020724C0 080055e1
	blt      .loc_020724E0            ; 020724C4 050000ba
	add      r0, r4, #0x100           ; 020724C8 010c84e2
	ldrh     r0, [r0]                 ; 020724CC b000d0e1
	cmp      r5, sb                   ; 020724D0 090055e1
	movge    r5, sb                   ; 020724D4 0950a0a1
	str      r0, [r7]                 ; 020724D8 000087e5
	b        .loc_020724F8            ; 020724DC 050000ea
.loc_020724E0:
	cmp      r6, #0                   ; 020724E0 000056e3
	moveq    r5, #0                   ; 020724E4 0050a003
	beq      .loc_020724F8            ; 020724E8 0200000a
	add      r0, r4, #0x104           ; 020724EC 410f84e2
	bl       Sub_020056AC             ; 020724F0 6d4cfeeb
	b        .loc_020724B4            ; 020724F4 eeffffea
.loc_020724F8:
	mov      r0, fp                   ; 020724F8 0b00a0e1
	bl       OsRestoreIrq             ; 020724FC 8153feeb
	mov      r0, r5                   ; 02072500 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02072504 f88fbde8


Sub_02072508::
; Leaf function (calls nothing)
; arm at 0x02072508, 0x24 bytes
; called from 2 known site(s)
	.arm
	ldr      r2, [r0, #0xa4]          ; 02072508 a42090e5
	add      r0, r2, #0x100           ; 0207250C 010c82e2
	ldrh     r1, [r0]                 ; 02072510 b010d0e1
	ldrh     r0, [r0, #2]             ; 02072514 b200d0e1
	ldr      r2, [r2, #0xf8]          ; 02072518 f82092e5
	sub      r0, r0, r1               ; 0207251C 010040e0
	subs     r0, r0, #1               ; 02072520 010050e2
	addmi    r0, r0, r2               ; 02072524 02008040
	bx       lr                       ; 02072528 1eff2fe1


Sub_0207252C::
; Contains a loop
; arm at 0x0207252C, 0x16C bytes
; calls: Sub_02071178, Sub_02008260, Memcpy_0205419C, Thunk_020712D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0207252C f8432de9
	mov      sb, r0                   ; 02072530 0090a0e1
	ldr      r4, [sb, #0xa4]          ; 02072534 a44099e5
	mov      r6, r1                   ; 02072538 0160a0e1
	mov      r8, r2                   ; 0207253C 0280a0e1
	ldr      r1, [r4, #0x10c]         ; 02072540 0c1194e5
	ldr      r2, [sp, #0x28]          ; 02072544 28209de5
	; func pointer
	ldr      r0, [pc, #0x144]         ; 02072548 44019fe5
	mov      r7, r3                   ; 0207254C 0370a0e1
	bl       Sub_02071178             ; 02072550 08fbffeb
	movs     r5, r0                   ; 02072554 0050b0e1
	mvneq    r0, #0x20                ; 02072558 2000e003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0207255C f883bd08
	ldr      r0, [sp, #0x28]          ; 02072560 28009de5
	add      r2, r7, r8               ; 02072564 082087e0
	tst      r0, #1                   ; 02072568 010010e3
	ldrsbne  r0, [sb, #0xaf]          ; 0207256C df0ad911
	cmpne    r0, #1                   ; 02072570 01005013
	movne    r0, #3                   ; 02072574 0300a013
	strbne   r0, [r5, #0xd]           ; 02072578 0d00c515
	moveq    r0, #0                   ; 0207257C 0000a003
	strbeq   r0, [r5, #0xd]           ; 02072580 0d00c505
	ldr      r0, [r4, #0xf8]          ; 02072584 f80094e5
	ldr      r1, [r4, #0xfc]          ; 02072588 fc1094e5
	cmp      r2, r0                   ; 0207258C 000052e1
	bge      .loc_020725B4            ; 02072590 070000aa
	add      r0, r1, r7               ; 02072594 070081e0
	str      r0, [r5, #0x10]          ; 02072598 100085e5
	str      r8, [r5, #0x14]          ; 0207259C 148085e5
	mov      r0, #0                   ; 020725A0 0000a0e3
	str      r0, [r5, #0x18]          ; 020725A4 180085e5
	mov      r7, r2                   ; 020725A8 0270a0e1
	str      r0, [r5, #0x1c]          ; 020725AC 1c0085e5
	b        .loc_020725DC            ; 020725B0 090000ea
.loc_020725B4:
	add      r2, r1, r7               ; 020725B4 072081e0
	sub      r0, r0, r7               ; 020725B8 070040e0
	str      r2, [r5, #0x10]          ; 020725BC 102085e5
	str      r0, [r5, #0x14]          ; 020725C0 140085e5
	sub      r7, r8, r0               ; 020725C4 007048e0
	str      r1, [r5, #0x18]          ; 020725C8 181085e5
	mov      r2, r7                   ; 020725CC 0720a0e1
	add      r0, r6, r0               ; 020725D0 000086e0
	str      r7, [r5, #0x1c]          ; 020725D4 1c7085e5
	bl       Sub_02008260             ; 020725D8 2057feeb
.loc_020725DC:
	ldr      r1, [r5, #0x10]          ; 020725DC 101095e5
	ldr      r2, [r5, #0x14]          ; 020725E0 142095e5
	mov      r0, r6                   ; 020725E4 0600a0e1
	bl       Sub_02008260             ; 020725E8 1c57feeb
	add      r0, r4, #0x100           ; 020725EC 010c84e2
	ldrh     r6, [r0]                 ; 020725F0 b060d0e1
	strh     r7, [r5, #0x20]          ; 020725F4 b072c5e1
	ldrh     r1, [r5, #0x20]          ; 020725F8 b012d5e1
	strh     r1, [r0]                 ; 020725FC b010c0e1
	ldrsb    r0, [sb, #0xaf]          ; 02072600 df0ad9e1
	cmp      r0, #1                   ; 02072604 010050e3
	bne      .loc_02072668            ; 02072608 1600001a
	ldrh     r0, [sb, #0xb0]          ; 0207260C b00bd9e1
	cmp      r0, #0                   ; 02072610 000050e3
	bne      .loc_02072628            ; 02072614 0300001a
	bl       Memcpy_0205419C          ; 02072618 df86ffeb
	strh     r0, [sb, #0xb0]          ; 0207261C b00bc9e1
	ldrh     r0, [sb, #0xb0]          ; 02072620 b00bd9e1
	strh     r0, [sb, #0xa]           ; 02072624 ba00c9e1
.loc_02072628:
	ldrh     r0, [sb, #0xb0]          ; 02072628 b00bd9e1
	strh     r0, [r5, #0x24]          ; 0207262C b402c5e1
	ldr      r1, [sb, #0xb4]          ; 02072630 b41099e5
	cmp      r1, #0                   ; 02072634 000051e3
	beq      .loc_02072648            ; 02072638 0200000a
	ldr      r0, [sp, #0x24]          ; 0207263C 24009de5
	cmp      r0, #0                   ; 02072640 000050e3
	beq      .loc_0207265C            ; 02072644 0400000a
.loc_02072648:
	ldr      r1, [sp, #0x24]          ; 02072648 24109de5
	ldrh     r0, [sp, #0x20]          ; 0207264C b002dde1
	str      r1, [r5, #0x28]          ; 02072650 281085e5
.loc_02072654:
	strh     r0, [r5, #0x26]          ; 02072654 b602c5e1
	b        .loc_02072670            ; 02072658 040000ea
.loc_0207265C:
	str      r1, [r5, #0x28]          ; 0207265C 281085e5
	ldrh     r0, [sb, #0xb2]          ; 02072660 b20bd9e1
	b        .loc_02072654            ; 02072664 faffffea
.loc_02072668:
	mov      r0, #0                   ; 02072668 0000a0e3
	str      r0, [r5, #0x28]          ; 0207266C 280085e5
.loc_02072670:
	ldr      r0, [r4, #0x10c]         ; 02072670 0c0194e5
	mov      r1, r5                   ; 02072674 0510a0e1
	bl       Thunk_020712D4           ; 02072678 15fbffeb
	cmp      r0, #0                   ; 0207267C 000050e3
	addne    r0, r4, #0x100           ; 02072680 010c8412
	movne    r8, #0                   ; 02072684 0080a013
	strhne   r6, [r0]                 ; 02072688 b060c011
	mov      r0, r8                   ; 0207268C 0800a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02072690 f883bde8
	; func pointer -> Sub_02072698
	.word    0x02072698          ; 02072694


Sub_02072698::
; Contains a loop
; arm at 0x02072698, 0x138 bytes
; calls: Sub_020542DC, Sub_020727D0, Sub_02072868, Timer_02054C9C, Timer_02054568, Sub_020056FC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02072698 f0472de9
	mov      sb, r0                   ; 0207269C 0090a0e1
	ldr      r5, [sb, #4]             ; 020726A0 045099e5
	mov      r7, #0                   ; 020726A4 0070a0e3
	ldrsb    r1, [r5, #0xaf]          ; 020726A8 df1ad5e1
	ldr      r6, [r5, #0xa4]          ; 020726AC a46095e5
	cmp      r1, #2                   ; 020726B0 020051e3
	bne      .loc_020726C8            ; 020726B4 0300001a
	ldrsh    r0, [r5, #0xac]          ; 020726B8 fc0ad5e1
	tst      r0, #8                   ; 020726BC 080010e3
	subne    r0, r7, #0x1c            ; 020726C0 1c004712
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 020726C4 f087bd18
.loc_020726C8:
	cmp      r1, #0                   ; 020726C8 000051e3
	cmpne    r1, #4                   ; 020726CC 04005113
	bne      .loc_020726E0            ; 020726D0 0200001a
	ldrsh    r0, [r5, #0xac]          ; 020726D4 fc0ad5e1
	tst      r0, #4                   ; 020726D8 040010e3
	beq      .loc_020727B0            ; 020726DC 3300000a
.loc_020726E0:
	ldr      r2, [sb, #0x28]          ; 020726E0 282099e5
	cmp      r2, #0                   ; 020726E4 000052e3
	beq      .loc_020726F8            ; 020726E8 0200000a
	ldrh     r0, [sb, #0x24]          ; 020726EC b402d9e1
	ldrh     r1, [sb, #0x26]          ; 020726F0 b612d9e1
	bl       Sub_020542DC             ; 020726F4 f886ffeb
.loc_020726F8:
	ldrsb    r1, [r5, #0xaf]          ; 020726F8 df1ad5e1
	mov      r0, #1                   ; 020726FC 0100a0e3
	mov      r8, #0x36                ; 02072700 3680a0e3
	cmp      r1, #0                   ; 02072704 000051e3
	cmpne    r1, #4                   ; 02072708 04005113
	movne    r0, #0                   ; 0207270C 0000a013
	cmp      r0, #0                   ; 02072710 000050e3
	moveq    r8, #0x2a                ; 02072714 2a80a003
	cmp      r1, #0                   ; 02072718 000051e3
	cmpne    r1, #4                   ; 0207271C 04005113
	ldrne    r0, [r5, #0x54]          ; 02072720 54009515
	ldr      r4, [r5, #0x58]          ; 02072724 584095e5
	subne    sl, r0, r8               ; 02072728 08a04010
	bne      .loc_02072740            ; 0207272C 0300001a
	ldr      r0, [r5, #0x54]          ; 02072730 540095e5
	sub      r0, r0, r8               ; 02072734 080040e0
	bl       Sub_020727D0             ; 02072738 240000eb
	mov      sl, r0                   ; 0207273C 00a0a0e1
.loc_02072740:
	mov      r1, sl                   ; 02072740 0a10a0e1
	mov      r2, sb                   ; 02072744 0920a0e1
	add      r0, r4, r8               ; 02072748 080084e0
	bl       Sub_02072868             ; 0207274C 450000eb
	mov      r1, r0                   ; 02072750 0010a0e1
	cmp      r1, #0                   ; 02072754 000051e3
	ble      .loc_020727B4            ; 02072758 150000da
	add      r0, r4, r8               ; 0207275C 080084e0
	bl       Timer_02054C9C           ; 02072760 4d89ffeb
	cmp      r0, #0                   ; 02072764 000050e3
	bgt      .loc_020727A8            ; 02072768 0e0000ca
	ldrsb    r0, [r5, #0xaf]          ; 0207276C df0ad5e1
	mov      r1, #1                   ; 02072770 0110a0e3
	cmp      r0, #0                   ; 02072774 000050e3
	cmpne    r0, #4                   ; 02072778 04005013
	movne    r1, #0                   ; 0207277C 0010a013
	cmp      r1, #0                   ; 02072780 000051e3
	beq      .loc_020727A4            ; 02072784 0600000a
	ldrsh    r0, [r5, #0xac]          ; 02072788 fc0ad5e1
	bic      r0, r0, #0xe             ; 0207278C 0e00c0e3
	strh     r0, [r5, #0xac]          ; 02072790 bc0ac5e1
	ldrsh    r0, [r5, #0xac]          ; 02072794 fc0ad5e1
	orr      r0, r0, #0x80            ; 02072798 800080e3
	strh     r0, [r5, #0xac]          ; 0207279C bc0ac5e1
	bl       Timer_02054568           ; 020727A0 7087ffeb
.loc_020727A4:
	b        .loc_020727B0            ; 020727A4 010000ea
.loc_020727A8:
	add      r7, r7, r0               ; 020727A8 007087e0
	b        .loc_02072740            ; 020727AC e3ffffea
.loc_020727B0:
	mvn      r7, #0x4b                ; 020727B0 4b70e0e3
.loc_020727B4:
	ldrh     r2, [sb, #0x20]          ; 020727B4 b022d9e1
	add      r1, r6, #0x100           ; 020727B8 011c86e2
	add      r0, r6, #0x104           ; 020727BC 410f86e2
	strh     r2, [r1, #2]             ; 020727C0 b220c1e1
	bl       Sub_020056FC             ; 020727C4 cc4bfeeb
	mov      r0, r7                   ; 020727C8 0700a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020727CC f087bde8


Sub_020727D0::
; Uses multiply instructions
; arm at 0x020727D0, 0x98 bytes
; calls: OsDisableIrq, OsRestoreIrq, MathSdivSoft
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020727D0 38402de9
	; ptr 0x0215C1E0
	ldr      r1, [pc, #0x84]          ; 020727D4 84109fe5
	mov      r4, r0                   ; 020727D8 0040a0e1
	ldr      r0, [r1, #4]             ; 020727DC 040091e5
	ldr      r5, [r0, #0xa4]          ; 020727E0 a45090e5
	bl       OsDisableIrq             ; 020727E4 c252feeb
	cmp      r5, #0                   ; 020727E8 000055e3
	beq      .loc_02072828            ; 020727EC 0d00000a
	ldrh     r3, [r5, #0x3a]          ; 020727F0 ba33d5e1
	cmp      r3, #0                   ; 020727F4 000053e3
	ldrhne   r2, [r5, #0x38]          ; 020727F8 b823d511
	cmpne    r2, #0                   ; 020727FC 00005213
	beq      .loc_02072824            ; 02072800 0700000a
	ldr      r1, [pc, #0x58]          ; 02072804 58109fe5
	cmp      r3, r2                   ; 02072808 020053e1
	ldr      r1, [r1, #0x24]          ; 0207280C 241091e5
	movgt    r3, r2                   ; 02072810 0230a0c1
	cmp      r3, r1                   ; 02072814 010053e1
	movgt    r3, r1                   ; 02072818 0130a0c1
	lsl      r5, r3, #1               ; 0207281C 8350a0e1
	b        .loc_02072834            ; 02072820 030000ea
.loc_02072824:
	b        .loc_02072828            ; 02072824 ffffffea
.loc_02072828:
	ldr      r1, [pc, #0x34]          ; 02072828 34109fe5
	ldr      r1, [r1, #0x24]          ; 0207282C 241091e5
	lsl      r5, r1, #1               ; 02072830 8150a0e1
.loc_02072834:
	bl       OsRestoreIrq             ; 02072834 b352feeb
	cmp      r5, #0                   ; 02072838 000055e3
	ble      .loc_02072858            ; 0207283C 050000da
	mov      r0, r4                   ; 02072840 0400a0e1
	mov      r1, r5                   ; 02072844 0510a0e1
	bl       MathSdivSoft             ; 02072848 c6c5feeb
	cmp      r0, #0                   ; 0207284C 000050e3
	mulgt    r0, r5, r0               ; 02072850 950000c0
	popgt    {r3, r4, r5, pc}         ; 02072854 3880bdc8
.loc_02072858:
	mov      r0, r4                   ; 02072858 0400a0e1
	pop      {r3, r4, r5, pc}         ; 0207285C 3880bde8
	.word    0x0215C1E0          ; 02072860
	.word    0x021698A0          ; 02072864


Sub_02072868::
; General logic (not yet identified)
; arm at 0x02072868, 0x98 bytes
; calls: Sub_02008260
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02072868 f8402de9
	mov      r6, r2                   ; 0207286C 0260a0e1
	ldr      r4, [r6, #0x14]          ; 02072870 144096e5
	ldr      r5, [r6, #0x1c]          ; 02072874 1c5096e5
	cmp      r4, r1                   ; 02072878 010054e1
	mov      r7, r0                   ; 0207287C 0070a0e1
	movgt    r4, r1                   ; 02072880 0140a0c1
	movgt    r5, #0                   ; 02072884 0050a0c3
	bgt      .loc_02072898            ; 02072888 020000ca
	sub      r0, r1, r4               ; 0207288C 040041e0
	cmp      r5, r0                   ; 02072890 000055e1
	movgt    r5, r0                   ; 02072894 0050a0c1
.loc_02072898:
	cmp      r4, #0                   ; 02072898 000054e3
	ble      .loc_020728C8            ; 0207289C 090000da
	ldr      r0, [r6, #0x10]          ; 020728A0 100096e5
	mov      r1, r7                   ; 020728A4 0710a0e1
	mov      r2, r4                   ; 020728A8 0420a0e1
	bl       Sub_02008260             ; 020728AC 6b56feeb
	ldr      r1, [r6, #0x10]          ; 020728B0 101096e5
	ldr      r0, [r6, #0x14]          ; 020728B4 140096e5
	add      r1, r1, r4               ; 020728B8 041081e0
	sub      r0, r0, r4               ; 020728BC 040040e0
	str      r1, [r6, #0x10]          ; 020728C0 101086e5
	str      r0, [r6, #0x14]          ; 020728C4 140086e5
.loc_020728C8:
	cmp      r5, #0                   ; 020728C8 000055e3
	ble      .loc_020728F8            ; 020728CC 090000da
	ldr      r0, [r6, #0x18]          ; 020728D0 180096e5
	mov      r2, r5                   ; 020728D4 0520a0e1
	add      r1, r7, r4               ; 020728D8 041087e0
	bl       Sub_02008260             ; 020728DC 5f56feeb
	ldr      r1, [r6, #0x18]          ; 020728E0 181096e5
	ldr      r0, [r6, #0x1c]          ; 020728E4 1c0096e5
	add      r1, r1, r5               ; 020728E8 051081e0
	sub      r0, r0, r5               ; 020728EC 050040e0
	str      r1, [r6, #0x18]          ; 020728F0 181086e5
	str      r0, [r6, #0x1c]          ; 020728F4 1c0086e5
.loc_020728F8:
	add      r0, r4, r5               ; 020728F8 050084e0
	pop      {r3, r4, r5, r6, r7, pc} ; 020728FC f880bde8


Sub_02072900::
; General logic (not yet identified)
; arm at 0x02072900, 0xAC bytes
; calls: Sub_02073594, Sub_02071178, Thunk_020712D4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02072900 38402de9
	mov      r4, r0                   ; 02072904 0040a0e1
	bl       Sub_02073594             ; 02072908 210300eb
	cmp      r0, #0                   ; 0207290C 000050e3
	mvnne    r0, #0x1b                ; 02072910 1b00e013
	popne    {r3, r4, r5, pc}         ; 02072914 3880bd18
	cmp      r4, #0                   ; 02072918 000054e3
	mov      r1, #0                   ; 0207291C 0010a0e3
	beq      .loc_02072930            ; 02072920 0200000a
	ldrsh    r0, [r4, #0xac]          ; 02072924 fc0ad4e1
	tst      r0, #1                   ; 02072928 010010e3
	movne    r1, #1                   ; 0207292C 0110a013
.loc_02072930:
	cmp      r1, #0                   ; 02072930 000051e3
	mvneq    r0, #0x26                ; 02072934 2600e003
	popeq    {r3, r4, r5, pc}         ; 02072938 3880bd08
	ldrsh    r0, [r4, #0xac]          ; 0207293C fc0ad4e1
	tst      r0, #4                   ; 02072940 040010e3
	beq      .loc_02072954            ; 02072944 0200000a
	ldrsh    r0, [r4, #0xac]          ; 02072948 fc0ad4e1
	tst      r0, #8                   ; 0207294C 080010e3
	beq      .loc_0207295C            ; 02072950 0100000a
.loc_02072954:
	mvn      r0, #0x37                ; 02072954 3700e0e3
	pop      {r3, r4, r5, pc}         ; 02072958 3880bde8
.loc_0207295C:
	ldrsh    r0, [r4, #0xac]          ; 0207295C fc0ad4e1
	orr      r0, r0, #8               ; 02072960 080080e3
	strh     r0, [r4, #0xac]          ; 02072964 bc0ac4e1
	ldr      r5, [r4, #0xa4]          ; 02072968 a45094e5
	cmp      r5, #0                   ; 0207296C 000055e3
	ldrne    r1, [r5, #0x10c]         ; 02072970 0c119515
	cmpne    r1, #0                   ; 02072974 00005113
	beq      .loc_020729A0            ; 02072978 0800000a
	ldrsb    r2, [r4, #0xae]          ; 0207297C de2ad4e1
	; func pointer
	ldr      r0, [pc, #0x20]          ; 02072980 20009fe5
	bl       Sub_02071178             ; 02072984 fbf9ffeb
	movs     r1, r0                   ; 02072988 0010b0e1
	mvneq    r0, #0x20                ; 0207298C 2000e003
	popeq    {r3, r4, r5, pc}         ; 02072990 3880bd08
	ldr      r0, [r5, #0x10c]         ; 02072994 0c0195e5
	bl       Thunk_020712D4           ; 02072998 4dfaffeb
	pop      {r3, r4, r5, pc}         ; 0207299C 3880bde8
.loc_020729A0:
	mov      r0, #0                   ; 020729A0 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020729A4 3880bde8
	; func pointer -> Timer_020729AC
	.word    0x020729AC          ; 020729A8


Timer_020729AC::
; General logic (not yet identified)
; arm at 0x020729AC, 0x30 bytes, class: timer
; calls: Timer_0205452C
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020729AC 08402de9
	ldr      r0, [r0, #4]             ; 020729B0 040090e5
	mov      r1, #1                   ; 020729B4 0110a0e3
	ldrsb    r0, [r0, #0xaf]          ; 020729B8 df0ad0e1
	cmp      r0, #0                   ; 020729BC 000050e3
	cmpne    r0, #4                   ; 020729C0 04005013
	movne    r1, #0                   ; 020729C4 0010a013
	cmp      r1, #0                   ; 020729C8 000051e3
	beq      .loc_020729D4            ; 020729CC 0000000a
	bl       Timer_0205452C           ; 020729D0 d586ffeb
.loc_020729D4:
	mov      r0, #0                   ; 020729D4 0000a0e3
	pop      {r3, pc}                 ; 020729D8 0880bde8


Sub_020729DC::
; General logic (not yet identified)
; arm at 0x020729DC, 0x34 bytes
; calls: Sub_02073594, Sub_020735C8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020729DC 10402de9
	movs     r4, r0                   ; 020729E0 0040b0e1
	bmi      .loc_02072A08            ; 020729E4 0700004a
	bl       Sub_02073594             ; 020729E8 e90200eb
	cmp      r0, #0                   ; 020729EC 000050e3
	beq      .loc_02072A08            ; 020729F0 0400000a
	mov      r0, r4                   ; 020729F4 0400a0e1
	bl       Sub_020735C8             ; 020729F8 f20200eb
	cmp      r0, #0                   ; 020729FC 000050e3
	moveq    r0, #1                   ; 02072A00 0100a003
	popeq    {r4, pc}                 ; 02072A04 1080bd08
.loc_02072A08:
	mov      r0, #0                   ; 02072A08 0000a0e3
	pop      {r4, pc}                 ; 02072A0C 1080bde8


Sub_02072A10::
; General logic (not yet identified)
; arm at 0x02072A10, 0x134 bytes
; calls: OsDisableIrq, Sub_020735C8, OsRestoreIrq, Sub_02073594, Sub_020711EC, Sub_02071178, Sub_02071238
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02072A10 70402de9
	mov      r4, r0                   ; 02072A14 0040a0e1
	cmp      r4, #0                   ; 02072A18 000054e3
	mov      r5, #0                   ; 02072A1C 0050a0e3
	mvnle    r0, #0x1b                ; 02072A20 1b00e0d3
	pople    {r4, r5, r6, pc}         ; 02072A24 7080bdd8
	bl       OsDisableIrq             ; 02072A28 3152feeb
	mov      r6, r0                   ; 02072A2C 0060a0e1
	mov      r0, r4                   ; 02072A30 0400a0e1
	bl       Sub_020735C8             ; 02072A34 e30200eb
	cmp      r0, #0                   ; 02072A38 000050e3
	beq      .loc_02072A50            ; 02072A3C 0300000a
	mov      r0, r6                   ; 02072A40 0600a0e1
	bl       OsRestoreIrq             ; 02072A44 2f52feeb
	mvn      r0, #0x19                ; 02072A48 1900e0e3
	pop      {r4, r5, r6, pc}         ; 02072A4C 7080bde8
.loc_02072A50:
	mov      r0, r4                   ; 02072A50 0400a0e1
	bl       Sub_02073594             ; 02072A54 ce0200eb
	cmp      r0, #0                   ; 02072A58 000050e3
	beq      .loc_02072A70            ; 02072A5C 0300000a
	mov      r0, r6                   ; 02072A60 0600a0e1
	bl       OsRestoreIrq             ; 02072A64 2752feeb
	mov      r0, r5                   ; 02072A68 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02072A6C 7080bde8
.loc_02072A70:
	cmp      r4, #0                   ; 02072A70 000054e3
	mov      r1, r5                   ; 02072A74 0510a0e1
	beq      .loc_02072A88            ; 02072A78 0200000a
	ldrsh    r0, [r4, #0xac]          ; 02072A7C fc0ad4e1
	tst      r0, #1                   ; 02072A80 010010e3
	movne    r1, #1                   ; 02072A84 0110a013
.loc_02072A88:
	cmp      r1, #0                   ; 02072A88 000051e3
	bne      .loc_02072AA0            ; 02072A8C 0300001a
	mov      r0, r6                   ; 02072A90 0600a0e1
	bl       OsRestoreIrq             ; 02072A94 1b52feeb
	mvn      r0, #0x26                ; 02072A98 2600e0e3
	pop      {r4, r5, r6, pc}         ; 02072A9C 7080bde8
.loc_02072AA0:
	ldrsh    r0, [r4, #0xac]          ; 02072AA0 fc0ad4e1
	tst      r0, #0x10                ; 02072AA4 100010e3
	mov      r0, r6                   ; 02072AA8 0600a0e1
	beq      .loc_02072ABC            ; 02072AAC 0200000a
	bl       OsRestoreIrq             ; 02072AB0 1452feeb
	mvn      r0, #0x19                ; 02072AB4 1900e0e3
	pop      {r4, r5, r6, pc}         ; 02072AB8 7080bde8
.loc_02072ABC:
	bl       OsRestoreIrq             ; 02072ABC 1152feeb
	ldrsh    r0, [r4, #0xac]          ; 02072AC0 fc0ad4e1
	mov      r1, #1                   ; 02072AC4 0110a0e3
	orr      r0, r0, #0x18            ; 02072AC8 180080e3
	strh     r0, [r4, #0xac]          ; 02072ACC bc0ac4e1
	ldrsb    r0, [r4, #0xaf]          ; 02072AD0 df0ad4e1
	cmp      r0, #0                   ; 02072AD4 000050e3
	cmpne    r0, #4                   ; 02072AD8 04005013
	movne    r1, #0                   ; 02072ADC 0010a013
	cmp      r1, #0                   ; 02072AE0 000051e3
	ldreq    r0, [pc, #0x50]          ; 02072AE4 50009f05
	ldreq    r1, [r0, #4]             ; 02072AE8 04109005
	subeq    r1, r1, #1               ; 02072AEC 01104102
	streq    r1, [r0, #4]             ; 02072AF0 04108005
	beq      .loc_02072B14            ; 02072AF4 0600000a
	ldr      r0, [r4, #0xa4]          ; 02072AF8 a40094e5
	mov      r1, #0                   ; 02072AFC 0010a0e3
	bl       Sub_020711EC             ; 02072B00 b9f9ffeb
	ldr      r0, [pc, #0x30]          ; 02072B04 30009fe5
	ldr      r1, [r0]                 ; 02072B08 001090e5
	sub      r1, r1, #1               ; 02072B0C 011041e2
	str      r1, [r0]                 ; 02072B10 001080e5
.loc_02072B14:
	; func pointer
	ldr      r0, [pc, #0x24]          ; 02072B14 24009fe5
	mov      r1, r4                   ; 02072B18 0410a0e1
	mov      r2, #1                   ; 02072B1C 0120a0e3
	bl       Sub_02071178             ; 02072B20 94f9ffeb
	mov      r1, r0                   ; 02072B24 0010a0e1
	mov      r0, r4                   ; 02072B28 0400a0e1
	str      r5, [r1, #8]             ; 02072B2C 085081e5
	bl       Sub_02071238             ; 02072B30 c0f9ffeb
	mov      r0, r5                   ; 02072B34 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02072B38 7080bde8
	.word    0x021698FC          ; 02072B3C
	; func pointer -> Sub_02072B44
	.word    0x02072B44          ; 02072B40


Sub_02072B44::
; General logic (not yet identified)
; arm at 0x02072B44, 0x9C bytes
; calls: Sub_0200565C, Timer_0205452C, Timer_02054568, Sub_02054388, Sub_0205429C, Sub_020711EC, OsDisableIrq, Sub_020734E0 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02072B44 70402de9
	ldr      r4, [r0, #4]             ; 02072B48 044090e5
	mov      r1, #1                   ; 02072B4C 0110a0e3
	ldrsb    r0, [r4, #0xaf]          ; 02072B50 df0ad4e1
	cmp      r0, #0                   ; 02072B54 000050e3
	cmpne    r0, #4                   ; 02072B58 04005013
	movne    r1, #0                   ; 02072B5C 0010a013
	cmp      r1, #0                   ; 02072B60 000051e3
	beq      .loc_02072B80            ; 02072B64 0500000a
	ldr      r0, [r4, #0xa4]          ; 02072B68 a40094e5
	add      r0, r0, #0x20            ; 02072B6C 200080e2
	bl       Sub_0200565C             ; 02072B70 b94afeeb
	bl       Timer_0205452C           ; 02072B74 6c86ffeb
	bl       Timer_02054568           ; 02072B78 7a86ffeb
	bl       Sub_02054388             ; 02072B7C 0186ffeb
.loc_02072B80:
	bl       Sub_0205429C             ; 02072B80 c585ffeb
	ldrsh    r0, [r4, #0xac]          ; 02072B84 fc0ad4e1
	mov      r6, #0                   ; 02072B88 0060a0e3
	mov      r1, r6                   ; 02072B8C 0610a0e1
	bic      r0, r0, #6               ; 02072B90 0600c0e3
	strh     r0, [r4, #0xac]          ; 02072B94 bc0ac4e1
	ldrsb    r0, [r4, #0xaf]          ; 02072B98 df0ad4e1
	cmp      r0, #2                   ; 02072B9C 020050e3
	ldreq    r0, [r4, #0xa4]          ; 02072BA0 a4009405
	ldrne    r0, [r4, #0xa0]          ; 02072BA4 a0009415
	bl       Sub_020711EC             ; 02072BA8 8ff9ffeb
	bl       OsDisableIrq             ; 02072BAC d051feeb
	mov      r5, r0                   ; 02072BB0 0050a0e1
	mov      r0, r4                   ; 02072BB4 0400a0e1
	bl       Sub_020734E0             ; 02072BB8 480200eb
	mov      r0, r4                   ; 02072BBC 0400a0e1
	bl       Sub_020734C8             ; 02072BC0 400200eb
	mov      r0, r5                   ; 02072BC4 0500a0e1
	bl       OsRestoreIrq             ; 02072BC8 ce51feeb
	ldrsh    r1, [r4, #0xac]          ; 02072BCC fc1ad4e1
	mov      r0, r6                   ; 02072BD0 0600a0e1
	orr      r1, r1, #0x20            ; 02072BD4 201081e3
	strh     r1, [r4, #0xac]          ; 02072BD8 bc1ac4e1
	pop      {r4, r5, r6, pc}         ; 02072BDC 7080bde8


Sub_02072BE0::
; Contains a loop
; arm at 0x02072BE0, 0xF8 bytes
; calls: Sub_02072CD8, Sub_020056FC, OsDisableIrq, Sub_020734E0, Sub_0207357C, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02072BE0 70402de9
	movs     r4, r0                   ; 02072BE4 0040b0e1
	popeq    {r4, r5, r6, pc}         ; 02072BE8 7080bd08
	ldrsb    r2, [r4, #0xaf]          ; 02072BEC df2ad4e1
	mov      r0, #0                   ; 02072BF0 0000a0e3
	mov      r1, #1                   ; 02072BF4 0110a0e3
	cmp      r2, #0                   ; 02072BF8 000052e3
	cmpne    r2, #4                   ; 02072BFC 04005213
	movne    r1, r0                   ; 02072C00 0010a011
	strh     r0, [r4, #0xac]          ; 02072C04 bc0ac4e1
	cmp      r1, #0                   ; 02072C08 000051e3
	beq      .loc_02072C20            ; 02072C0C 0300000a
	ldr      r0, [r4, #0xa4]          ; 02072C10 a40094e5
	bl       Sub_02072CD8             ; 02072C14 2f0000eb
	ldr      r0, [r4, #0xa0]          ; 02072C18 a00094e5
	b        .loc_02072C98            ; 02072C1C 1d0000ea
.loc_02072C20:
	cmp      r2, #1                   ; 02072C20 010052e3
	bne      .loc_02072C8C            ; 02072C24 1800001a
	ldr      r0, [r4, #0xa0]          ; 02072C28 a00094e5
	ldr      r0, [r0, #0x104]         ; 02072C2C 040190e5
	cmp      r0, #0                   ; 02072C30 000050e3
	beq      .loc_02072C58            ; 02072C34 0700000a
	; ptr 0x021517FC
	ldr      r5, [pc, #0x94]          ; 02072C38 94509fe5
.loc_02072C3C:
	ldr      r1, [r5]                 ; 02072C3C 001095e5
	ldr      r6, [r0]                 ; 02072C40 006090e5
	ldr      r1, [r1, #0x1c]          ; 02072C44 1c1091e5
	blx      r1                       ; 02072C48 31ff2fe1
	mov      r0, r6                   ; 02072C4C 0600a0e1
	cmp      r6, #0                   ; 02072C50 000056e3
	bne      .loc_02072C3C            ; 02072C54 f8ffff1a
.loc_02072C58:
	ldr      r0, [r4, #0xa0]          ; 02072C58 a00094e5
	mov      r1, #0                   ; 02072C5C 0010a0e3
	add      r0, r0, #0x100           ; 02072C60 010c80e2
	strh     r1, [r0, #8]             ; 02072C64 b810c0e1
	ldr      r0, [r4, #0xa0]          ; 02072C68 a00094e5
	str      r1, [r0, #0x100]         ; 02072C6C 001180e5
	ldr      r0, [r4, #0xa0]          ; 02072C70 a00094e5
	str      r1, [r0, #0x104]         ; 02072C74 041180e5
	ldr      r0, [r4, #0xa0]          ; 02072C78 a00094e5
	add      r0, r0, #0x10c           ; 02072C7C 430f80e2
	bl       Sub_020056FC             ; 02072C80 9d4afeeb
	ldr      r0, [r4, #0xa0]          ; 02072C84 a00094e5
	b        .loc_02072C98            ; 02072C88 020000ea
.loc_02072C8C:
	cmp      r2, #2                   ; 02072C8C 020052e3
	bne      .loc_02072C9C            ; 02072C90 0100001a
	ldr      r0, [r4, #0xa4]          ; 02072C94 a40094e5
.loc_02072C98:
	bl       Sub_02072CD8             ; 02072C98 0e0000eb
.loc_02072C9C:
	bl       OsDisableIrq             ; 02072C9C 9451feeb
	mov      r5, r0                   ; 02072CA0 0050a0e1
	mov      r0, r4                   ; 02072CA4 0400a0e1
	bl       Sub_020734E0             ; 02072CA8 0c0200eb
	mov      r0, r4                   ; 02072CAC 0400a0e1
	bl       Sub_0207357C             ; 02072CB0 310200eb
	; ptr 0x021517FC
	ldr      r1, [pc, #0x18]          ; 02072CB4 18109fe5
	mov      r0, r4                   ; 02072CB8 0400a0e1
	ldr      r1, [r1]                 ; 02072CBC 001091e5
	ldr      r1, [r1, #0x1c]          ; 02072CC0 1c1091e5
	blx      r1                       ; 02072CC4 31ff2fe1
	mov      r0, r5                   ; 02072CC8 0500a0e1
	bl       OsRestoreIrq             ; 02072CCC 8d51feeb
	pop      {r4, r5, r6, pc}         ; 02072CD0 7080bde8
	.word    0x021517FC          ; 02072CD4


Sub_02072CD8::
; Contains a loop
; arm at 0x02072CD8, 0xA0 bytes
; calls: Sub_0200565C, OsDisableIrq, Sub_02005A2C, Sub_02005CB4, Sub_02005C20, Sub_020711B8, Sub_02005A5C, Sub_020057B8 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02072CD8 f8432de9
	movs     sb, r0                   ; 02072CDC 0090b0e1
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02072CE0 f883bd08
	add      r0, sb, #0x20            ; 02072CE4 200089e2
	bl       Sub_0200565C             ; 02072CE8 5b4afeeb
	bl       OsDisableIrq             ; 02072CEC 8051feeb
	mov      r8, r0                   ; 02072CF0 0080a0e1
	bl       Sub_02005A2C             ; 02072CF4 4c4bfeeb
	add      r7, sp, #0               ; 02072CF8 00708de2
	mov      r0, sb                   ; 02072CFC 0900a0e1
	mov      r1, r7                   ; 02072D00 0710a0e1
	mov      r2, #0                   ; 02072D04 0020a0e3
	bl       Sub_02005CB4             ; 02072D08 e94bfeeb
	cmp      r0, #0                   ; 02072D0C 000050e3
	beq      .loc_02072D64            ; 02072D10 1300000a
	mov      r5, #0                   ; 02072D14 0050a0e3
	mvn      r6, #0xa                 ; 02072D18 0a60e0e3
	mov      r4, r5                   ; 02072D1C 0540a0e1
.loc_02072D20:
	ldr      r0, [sp]                 ; 02072D20 00009de5
	cmp      r0, #0                   ; 02072D24 000050e3
	beq      .loc_02072D4C            ; 02072D28 0700000a
	ldr      r0, [r0, #8]             ; 02072D2C 080090e5
	cmp      r0, #0                   ; 02072D30 000050e3
	beq      .loc_02072D44            ; 02072D34 0200000a
	mov      r1, r6                   ; 02072D38 0610a0e1
	mov      r2, r5                   ; 02072D3C 0520a0e1
	bl       Sub_02005C20             ; 02072D40 b64bfeeb
.loc_02072D44:
	ldr      r0, [sp]                 ; 02072D44 00009de5
	bl       Sub_020711B8             ; 02072D48 1af9ffeb
.loc_02072D4C:
	mov      r0, sb                   ; 02072D4C 0900a0e1
	mov      r1, r7                   ; 02072D50 0710a0e1
	mov      r2, r4                   ; 02072D54 0420a0e1
	bl       Sub_02005CB4             ; 02072D58 d54bfeeb
	cmp      r0, #0                   ; 02072D5C 000050e3
	bne      .loc_02072D20            ; 02072D60 eeffff1a
.loc_02072D64:
	bl       Sub_02005A5C             ; 02072D64 3c4bfeeb
	bl       Sub_020057B8             ; 02072D68 924afeeb
	mov      r0, r8                   ; 02072D6C 0800a0e1
	bl       OsRestoreIrq             ; 02072D70 6451feeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02072D74 f883bde8


Sub_02072D78::
; Contains a loop
; arm at 0x02072D78, 0x3C bytes
; calls: OsDisableIrq, Sub_02072BE0, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02072D78 38402de9
	bl       OsDisableIrq             ; 02072D7C 5c51feeb
	ldr      r4, [pc, #0x28]          ; 02072D80 28409fe5
	mov      r5, r0                   ; 02072D84 0050a0e1
	ldr      r0, [r4]                 ; 02072D88 000094e5
	cmp      r0, #0                   ; 02072D8C 000050e3
	beq      .loc_02072DA4            ; 02072D90 0300000a
.loc_02072D94:
	bl       Sub_02072BE0             ; 02072D94 91ffffeb
	ldr      r0, [r4]                 ; 02072D98 000094e5
	cmp      r0, #0                   ; 02072D9C 000050e3
	bne      .loc_02072D94            ; 02072DA0 fbffff1a
.loc_02072DA4:
	mov      r0, r5                   ; 02072DA4 0500a0e1
	bl       OsRestoreIrq             ; 02072DA8 5651feeb
	pop      {r3, r4, r5, pc}         ; 02072DAC 3880bde8
	.word    0x02169908          ; 02072DB0


Sub_02072DB4::
; Contains a loop
; arm at 0x02072DB4, 0xA0 bytes
; calls: Sub_02072F24, Sub_02005934, Sub_0207110C, Sub_02072E54, Sub_02073298
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02072DB4 38402de9
	ldr      r1, [pc, #0x84]          ; 02072DB8 84109fe5
	ldr      r0, [r1]                 ; 02072DBC 000091e5
	cmp      r0, #0                   ; 02072DC0 000050e3
	ldreq    r0, [pc, #0x7c]          ; 02072DC4 7c009f05
	ldreq    r0, [r0]                 ; 02072DC8 00009005
	streq    r0, [r1]                 ; 02072DCC 00008105
	bl       Sub_02072F24             ; 02072DD0 530000eb
	mvn      r4, #0x19                ; 02072DD4 1940e0e3
	cmp      r0, r4                   ; 02072DD8 040050e1
	bne      .loc_02072DF8            ; 02072DDC 0500001a
	mov      r5, #0x64                ; 02072DE0 6450a0e3
.loc_02072DE4:
	mov      r0, r5                   ; 02072DE4 0500a0e1
	bl       Sub_02005934             ; 02072DE8 d14afeeb
	bl       Sub_02072F24             ; 02072DEC 4c0000eb
	cmp      r0, r4                   ; 02072DF0 040050e1
	beq      .loc_02072DE4            ; 02072DF4 faffff0a
.loc_02072DF8:
	bl       Sub_0207110C             ; 02072DF8 c3f8ffeb
	movs     r4, r0                   ; 02072DFC 0040b0e1
	bmi      .loc_02072E3C            ; 02072E00 0d00004a
	bl       Sub_02072E54             ; 02072E04 120000eb
	; ptr 0x021517FC
	ldr      r0, [pc, #0x3c]          ; 02072E08 3c009fe5
	ldr      r1, [r0]                 ; 02072E0C 001090e5
	ldr      r0, [r1, #0x28]          ; 02072E10 280091e5
	cmp      r0, #0                   ; 02072E14 000050e3
	bne      .loc_02072E2C            ; 02072E18 0300001a
	ldr      r0, [pc, #0x2c]          ; 02072E1C 2c009fe5
	ldr      r1, [r1, #0x1c]          ; 02072E20 1c1091e5
	ldr      r0, [r0, #0x1c]          ; 02072E24 1c0090e5
	blx      r1                       ; 02072E28 31ff2fe1
.loc_02072E2C:
	; ptr 0x021517FC
	ldr      r0, [pc, #0x18]          ; 02072E2C 18009fe5
	mov      r1, #0                   ; 02072E30 0010a0e3
	str      r1, [r0]                 ; 02072E34 001080e5
	bl       Sub_02073298             ; 02072E38 160100eb
.loc_02072E3C:
	mov      r0, r4                   ; 02072E3C 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02072E40 3880bde8
	.word    0x02169894          ; 02072E44
	.word    0x02164FD8          ; 02072E48
	.word    0x021517FC          ; 02072E4C
	.word    0x021698A0          ; 02072E50


Sub_02072E54::
; General logic (not yet identified)
; arm at 0x02072E54, 0x28 bytes
; calls: Sub_02050EB4, Thunk_02050EA4, Thunk_02050AF4, Sub_0204F180
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02072E54 10402de9
	bl       Sub_02050EB4             ; 02072E58 1578ffeb
	mov      r4, #0                   ; 02072E5C 0040a0e3
	mov      r0, r4                   ; 02072E60 0400a0e1
	bl       Thunk_02050EA4           ; 02072E64 0e78ffeb
	mov      r0, r4                   ; 02072E68 0400a0e1
	bl       Thunk_02050AF4           ; 02072E6C 2077ffeb
	mov      r0, r4                   ; 02072E70 0400a0e1
	bl       Sub_0204F180             ; 02072E74 c170ffeb
	pop      {r4, pc}                 ; 02072E78 1080bde8


Sub_02072E7C::
; Contains a loop
; arm at 0x02072E7C, 0xA8 bytes
; calls: OsDisableIrq, OsRestoreIrq, Sub_02072A10
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02072E7C 70402de9
	ldr      r4, [pc, #0x90]          ; 02072E80 90409fe5
	ldr      r5, [pc, #0x90]          ; 02072E84 90509fe5
.loc_02072E88:
	bl       OsDisableIrq             ; 02072E88 1951feeb
	ldr      r6, [r5]                 ; 02072E8C 006095e5
	cmp      r6, #0                   ; 02072E90 000056e3
	beq      .loc_02072EBC            ; 02072E94 0800000a
	ldr      r2, [r4]                 ; 02072E98 002094e5
.loc_02072E9C:
	cmp      r6, r2                   ; 02072E9C 020056e1
	beq      .loc_02072EB0            ; 02072EA0 0200000a
	ldrsh    r1, [r6, #0xac]          ; 02072EA4 fc1ad6e1
	tst      r1, #0x10                ; 02072EA8 100011e3
	beq      .loc_02072EBC            ; 02072EAC 0200000a
.loc_02072EB0:
	ldr      r6, [r6, #0xb8]          ; 02072EB0 b86096e5
	cmp      r6, #0                   ; 02072EB4 000056e3
	bne      .loc_02072E9C            ; 02072EB8 f7ffff1a
.loc_02072EBC:
	bl       OsRestoreIrq             ; 02072EBC 1151feeb
	cmp      r6, #0                   ; 02072EC0 000056e3
	beq      .loc_02072ED4            ; 02072EC4 0200000a
	mov      r0, r6                   ; 02072EC8 0600a0e1
	bl       Sub_02072A10             ; 02072ECC cffeffeb
	b        .loc_02072E88            ; 02072ED0 ecffffea
.loc_02072ED4:
	ldr      r0, [pc, #0x40]          ; 02072ED4 40009fe5
	ldr      r1, [r0]                 ; 02072ED8 001090e5
	cmp      r1, #0                   ; 02072EDC 000051e3
	beq      .loc_02072EFC            ; 02072EE0 0500000a
	ldr      r0, [pc, #0x2c]          ; 02072EE4 2c009fe5
	ldr      r0, [r0]                 ; 02072EE8 000090e5
	cmp      r1, r0                   ; 02072EEC 000051e1
	ldreq    r0, [r1, #0xb8]          ; 02072EF0 b8009105
	cmpeq    r0, #0                   ; 02072EF4 00005003
	bne      .loc_02072F10            ; 02072EF8 0400001a
.loc_02072EFC:
	ldr      r0, [pc, #0x1c]          ; 02072EFC 1c009fe5
	ldr      r0, [r0]                 ; 02072F00 000090e5
	cmp      r0, #0                   ; 02072F04 000050e3
	moveq    r0, #0                   ; 02072F08 0000a003
	popeq    {r4, r5, r6, pc}         ; 02072F0C 7080bd08
.loc_02072F10:
	mvn      r0, #0x19                ; 02072F10 1900e0e3
	pop      {r4, r5, r6, pc}         ; 02072F14 7080bde8
	.word    0x0216989C          ; 02072F18
	.word    0x02169904          ; 02072F1C
	.word    0x02169908          ; 02072F20


Sub_02072F24::
; General logic (not yet identified)
; arm at 0x02072F24, 0x70 bytes
; calls: Sub_02072E7C, Sub_02072A10, Sub_020729DC, Sub_02072D78, Sub_02050E50, Sub_0204F180
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02072F24 38402de9
	ldr      r4, [pc, #0x60]          ; 02072F28 60409fe5
	ldr      r0, [r4]                 ; 02072F2C 000094e5
	cmp      r0, #0                   ; 02072F30 000050e3
	beq      .loc_02072F6C            ; 02072F34 0c00000a
	bl       Sub_02072E7C             ; 02072F38 cfffffeb
	movs     r5, r0                   ; 02072F3C 0050b0e1
	bne      .loc_02072F64            ; 02072F40 0700001a
	ldr      r0, [r4]                 ; 02072F44 000094e5
	bl       Sub_02072A10             ; 02072F48 b0feffeb
	ldr      r0, [r4]                 ; 02072F4C 000094e5
	bl       Sub_020729DC             ; 02072F50 a1feffeb
	cmp      r0, #0                   ; 02072F54 000050e3
	movne    r0, #0                   ; 02072F58 0000a013
	strne    r0, [r4]                 ; 02072F5C 00008415
	mvn      r5, #0x19                ; 02072F60 1950e0e3
.loc_02072F64:
	bl       Sub_02072D78             ; 02072F64 83ffffeb
	b        .loc_02072F88            ; 02072F68 060000ea
.loc_02072F6C:
	bl       Sub_02050E50             ; 02072F6C b777ffeb
	cmp      r0, #0                   ; 02072F70 000050e3
	mvneq    r5, #0x19                ; 02072F74 1950e003
	beq      .loc_02072F88            ; 02072F78 0200000a
	mov      r5, #0                   ; 02072F7C 0050a0e3
	mov      r0, r5                   ; 02072F80 0500a0e1
	bl       Sub_0204F180             ; 02072F84 7d70ffeb
.loc_02072F88:
	mov      r0, r5                   ; 02072F88 0500a0e1
	pop      {r3, r4, r5, pc}         ; 02072F8C 3880bde8
	.word    0x0216989C          ; 02072F90


Sub_02072F94::
; General logic (not yet identified)
; arm at 0x02072F94, 0xC8 bytes
; calls: MiCpuFill8, Sub_02054288, Sub_020560DC, Sub_0205429C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02072F94 f0412de9
	sub      sp, sp, #0xa0            ; 02072F98 a0d04de2
	; ptr 0x021517FC
	ldr      r8, [pc, #0xac]          ; 02072F9C ac809fe5
	mov      r7, r0                   ; 02072FA0 0070a0e1
	ldr      r0, [r8]                 ; 02072FA4 000098e5
	cmp      r0, #0                   ; 02072FA8 000050e3
	addeq    sp, sp, #0xa0            ; 02072FAC a0d08d02
	moveq    r0, #0                   ; 02072FB0 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02072FB4 f081bd08
	cmp      r7, #0                   ; 02072FB8 000057e3
	addeq    sp, sp, #0xa0            ; 02072FBC a0d08d02
	moveq    r0, #0                   ; 02072FC0 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02072FC4 f081bd08
	ldr      r6, [pc, #0x84]          ; 02072FC8 84609fe5
	ldr      r1, [r0, #0x18]          ; 02072FCC 181090e5
	mov      r0, r6                   ; 02072FD0 0600a0e1
	blx      r1                       ; 02072FD4 31ff2fe1
	movs     r5, r0                   ; 02072FD8 0050b0e1
	addeq    sp, sp, #0xa0            ; 02072FDC a0d08d02
	moveq    r0, #0                   ; 02072FE0 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02072FE4 f081bd08
	add      r4, sp, #0               ; 02072FE8 00408de2
	mov      r1, #0                   ; 02072FEC 0010a0e3
	mov      r0, r4                   ; 02072FF0 0400a0e1
	mov      r2, #0xa0                ; 02072FF4 a020a0e3
	bl       MiCpuFill8               ; 02072FF8 e253feeb
	add      r0, r5, #0x368           ; 02072FFC da0f85e2
	add      r2, r0, #0x800           ; 02073000 022b80e2
	ldr      r1, [pc, #0x4c]          ; 02073004 4c109fe5
	sub      r3, r6, #0xba0           ; 02073008 ba3e46e2
	mov      r0, r4                   ; 0207300C 0400a0e1
	str      r5, [sp, #0x4c]          ; 02073010 4c508de5
	str      r3, [sp, #0x48]          ; 02073014 48308de5
	str      r2, [sp, #0x58]          ; 02073018 58208de5
	str      r1, [sp, #0x54]          ; 0207301C 54108de5
	bl       Sub_02054288             ; 02073020 9884ffeb
	mov      r0, r7                   ; 02073024 0700a0e1
	bl       Sub_020560DC             ; 02073028 2b8cffeb
	mov      r4, r0                   ; 0207302C 0040a0e1
	bl       Sub_0205429C             ; 02073030 9984ffeb
	ldr      r1, [r8]                 ; 02073034 001098e5
	mov      r0, r5                   ; 02073038 0500a0e1
	ldr      r1, [r1, #0x1c]          ; 0207303C 1c1091e5
	blx      r1                       ; 02073040 31ff2fe1
	mov      r0, r4                   ; 02073044 0400a0e1
	add      sp, sp, #0xa0            ; 02073048 a0d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0207304C f081bde8
	.word    0x021517FC          ; 02073050
	.word    0x00001708          ; 02073054
	.word    0x00000B9E          ; 02073058


Sub_0207305C::
; General logic (not yet identified)
; arm at 0x0207305C, 0x48 bytes
; calls: OsDisableIrq, Sub_020560DC, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0207305C f0412de9
	mov      r5, r0                   ; 02073060 0050a0e1
	bl       OsDisableIrq             ; 02073064 a250feeb
	ldr      r4, [pc, #0x30]          ; 02073068 30409fe5
	mov      r6, r0                   ; 0207306C 0060a0e1
	ldm      r4, {r7, r8}             ; 02073070 800194e8
	mov      r1, #0                   ; 02073074 0010a0e3
	str      r1, [r4]                 ; 02073078 001084e5
	mov      r0, r5                   ; 0207307C 0500a0e1
	str      r1, [r4, #4]             ; 02073080 041084e5
	bl       Sub_020560DC             ; 02073084 148cffeb
	mov      r5, r0                   ; 02073088 0050a0e1
	mov      r0, r6                   ; 0207308C 0600a0e1
	stm      r4, {r7, r8}             ; 02073090 800184e8
	bl       OsRestoreIrq             ; 02073094 9b50feeb
	mov      r0, r5                   ; 02073098 0500a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0207309C f081bde8
	.word    0x02164FF8          ; 020730A0


Sub_020730A4::
; General logic (not yet identified)
; arm at 0x020730A4, 0x68 bytes
; calls: Sub_0207310C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020730A4 38402de9
	mov      r5, r0                   ; 020730A8 0050a0e1
	mov      r4, r1                   ; 020730AC 0140a0e1
	bl       Sub_0207310C             ; 020730B0 150000eb
	cmp      r0, #0                   ; 020730B4 000050e3
	mvneq    r0, #0x26                ; 020730B8 2600e003
	popeq    {r3, r4, r5, pc}         ; 020730BC 3880bd08
	cmp      r5, #0                   ; 020730C0 000055e3
	ldrne    r0, [pc, #0x38]          ; 020730C4 38009f15
	ldr      r1, [pc, #0x38]          ; 020730C8 38109fe5
	ldrne    r2, [r0]                 ; 020730CC 00209015
	str      r5, [r1]                 ; 020730D0 005081e5
	orrne    r2, r2, #2               ; 020730D4 02208213
	strne    r2, [r0]                 ; 020730D8 00208015
	strne    r4, [r1, #4]             ; 020730DC 04408115
	bne      .loc_020730FC            ; 020730E0 0500001a
	ldr      r0, [pc, #0x18]          ; 020730E4 18009fe5
	mov      r2, #0                   ; 020730E8 0020a0e3
	ldr      r3, [r0]                 ; 020730EC 003090e5
	bic      r3, r3, #2               ; 020730F0 0230c3e3
	str      r3, [r0]                 ; 020730F4 003080e5
	str      r2, [r1, #4]             ; 020730F8 042081e5
.loc_020730FC:
	mov      r0, #0                   ; 020730FC 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02073100 3880bde8
	.word    0x02164F94          ; 02073104
	.word    0x02164FF8          ; 02073108


Sub_0207310C::
; General logic (not yet identified)
; arm at 0x0207310C, 0x68 bytes
; calls: Thunk_02007358, Sub_02005934
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0207310C 08402de9
	ldr      r0, [pc, #0x50]          ; 02073110 50009fe5
	ldr      r2, [r0]                 ; 02073114 002090e5
	cmp      r2, #0                   ; 02073118 000052e3
	bne      .loc_0207314C            ; 0207311C 0a00001a
	ldr      r0, [pc, #0x44]          ; 02073120 44009fe5
	ldr      r0, [r0]                 ; 02073124 000090e5
	and      r0, r0, #3               ; 02073128 030000e2
	cmp      r0, #1                   ; 0207312C 010050e3
	bne      .loc_0207315C            ; 02073130 0900001a
	bl       Thunk_02007358           ; 02073134 8750feeb
	cmp      r0, #0x12                ; 02073138 120050e3
	beq      .loc_0207315C            ; 0207313C 0600000a
	mov      r0, #0xa                 ; 02073140 0a00a0e3
	bl       Sub_02005934             ; 02073144 fa49feeb
	b        .loc_0207315C            ; 02073148 030000ea
.loc_0207314C:
	ldr      r0, [pc, #0x1c]          ; 0207314C 1c009fe5
	ldr      r1, [r0]                 ; 02073150 001090e5
	cmp      r1, #0                   ; 02073154 000051e3
	streq    r2, [r0]                 ; 02073158 00208005
.loc_0207315C:
	ldr      r0, [pc, #4]             ; 0207315C 04009fe5
	ldr      r0, [r0]                 ; 02073160 000090e5
	pop      {r3, pc}                 ; 02073164 0880bde8
	.word    0x02164FD8          ; 02073168
	.word    0x02169898          ; 0207316C
	.word    0x02169894          ; 02073170


Sub_02073174::
; General logic (not yet identified)
; arm at 0x02073174, 0xD0 bytes
; calls: Sub_02073594, OsDisableIrq, Sub_02073244, Sub_02072508, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02073174 70402de9
	mov      r4, #0                   ; 02073178 0040a0e3
	mov      r5, r0                   ; 0207317C 0050a0e1
	bl       Sub_02073594             ; 02073180 030100eb
	cmp      r0, #0                   ; 02073184 000050e3
	orrne    r4, r4, #0x80            ; 02073188 80408413
	bne      .loc_0207323C            ; 0207318C 2a00001a
	ldrsh    r0, [r5, #0xac]          ; 02073190 fc0ad5e1
	tst      r0, #0x40                ; 02073194 400010e3
	ldrsb    r0, [r5, #0xaf]          ; 02073198 df0ad5e1
	orrne    r4, r4, #0x20            ; 0207319C 20408413
	cmp      r0, #1                   ; 020731A0 010050e3
	beq      .loc_020731B4            ; 020731A4 0200000a
	ldrsh    r0, [r5, #0xac]          ; 020731A8 fc0ad5e1
	tst      r0, #4                   ; 020731AC 040010e3
	beq      .loc_020731E4            ; 020731B0 0b00000a
.loc_020731B4:
	bl       OsDisableIrq             ; 020731B4 4e50feeb
	mov      r6, r0                   ; 020731B8 0060a0e1
	mov      r0, r5                   ; 020731BC 0500a0e1
	bl       Sub_02073244             ; 020731C0 1f0000eb
	cmp      r0, #0                   ; 020731C4 000050e3
	mov      r0, r5                   ; 020731C8 0500a0e1
	orrgt    r4, r4, #1               ; 020731CC 014084c3
	bl       Sub_02072508             ; 020731D0 ccfcffeb
	cmp      r0, #0                   ; 020731D4 000050e3
	mov      r0, r6                   ; 020731D8 0600a0e1
	orrgt    r4, r4, #8               ; 020731DC 084084c3
	bl       OsRestoreIrq             ; 020731E0 4850feeb
.loc_020731E4:
	ldrsb    r0, [r5, #0xaf]          ; 020731E4 df0ad5e1
	mov      r1, #1                   ; 020731E8 0110a0e3
	cmp      r0, #0                   ; 020731EC 000050e3
	cmpne    r0, #4                   ; 020731F0 04005013
	movne    r1, #0                   ; 020731F4 0010a013
	cmp      r1, #0                   ; 020731F8 000051e3
	beq      .loc_0207323C            ; 020731FC 0e00000a
	ldrsh    r0, [r5, #0xac]          ; 02073200 fc0ad5e1
	tst      r0, #4                   ; 02073204 040010e3
	ldrbne   r0, [r5, #8]             ; 02073208 0800d515
	cmpne    r0, #4                   ; 0207320C 04005013
	beq      .loc_02073224            ; 02073210 0300000a
	tst      r4, #1                   ; 02073214 010014e3
	ldrsheq  r0, [r5, #0xac]          ; 02073218 fc0ad501
	biceq    r0, r0, #6               ; 0207321C 0600c003
	strheq   r0, [r5, #0xac]          ; 02073220 bc0ac501
.loc_02073224:
	ldrsh    r0, [r5, #0xac]          ; 02073224 fc0ad5e1
	tst      r0, #2                   ; 02073228 020010e3
	bne      .loc_0207323C            ; 0207322C 0200001a
	ldrsh    r0, [r5, #0xac]          ; 02073230 fc0ad5e1
	tst      r0, #4                   ; 02073234 040010e3
	orreq    r4, r4, #0x40            ; 02073238 40408403
.loc_0207323C:
	mov      r0, r4                   ; 0207323C 0400a0e1
	pop      {r4, r5, r6, pc}         ; 02073240 7080bde8


Sub_02073244::
; Leaf function (calls nothing)
; arm at 0x02073244, 0x48 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #0xa0]          ; 02073244 a02090e5
	mov      r3, #0                   ; 02073248 0030a0e3
	cmp      r2, #0                   ; 0207324C 000052e3
	beq      .loc_02073284            ; 02073250 0b00000a
	ldrsb    r1, [r0, #0xaf]          ; 02073254 df1ad0e1
	cmp      r1, #1                   ; 02073258 010051e3
	bne      .loc_02073270            ; 0207325C 0300001a
	ldr      r0, [r2, #0x104]         ; 02073260 040192e5
	cmp      r0, #0                   ; 02073264 000050e3
	ldrhne   r3, [r0, #4]             ; 02073268 b430d011
	b        .loc_02073284            ; 0207326C 040000ea
.loc_02073270:
	cmp      r1, #0                   ; 02073270 000051e3
	cmpne    r1, #4                   ; 02073274 04005113
	ldreq    r1, [r0, #0x50]          ; 02073278 50109005
	ldreq    r0, [r2, #0xf8]          ; 0207327C f8009205
	subeq    r3, r1, r0               ; 02073280 00304100
.loc_02073284:
	mov      r0, r3                   ; 02073284 0300a0e1
	bx       lr                       ; 02073288 1eff2fe1


Thunk_0207328C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207328C, 0xC bytes
; called from 3 known site(s)
	.arm
	add      r0, r0, #3               ; 0207328C 030080e2
	bic      r0, r0, #3               ; 02073290 0300c0e3
	bx       lr                       ; 02073294 1eff2fe1


Sub_02073298::
; Leaf function (calls nothing)
; arm at 0x02073298, 0x1C bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0xc]           ; 02073298 0c009fe5
	; func pointer
	ldr      ip, [pc, #0xc]           ; 0207329C 0cc09fe5
	mov      r1, #0                   ; 020732A0 0010a0e3
	mov      r2, #8                   ; 020732A4 0820a0e3
	bx       ip                       ; 020732A8 1cff2fe1
	.word    0x021698FC          ; 020732AC
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 020732B0


Sub_020732B4::
; Leaf function (calls nothing)
; arm at 0x020732B4, 0x94 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020732B4 10402de9
	mov      ip, #0                   ; 020732B8 00c0a0e3
	sub      r3, ip, #1               ; 020732BC 01304ce2
	cmp      r1, r3                   ; 020732C0 030051e1
	cmpne    r1, #0                   ; 020732C4 00005113
	mov      lr, ip                   ; 020732C8 0ce0a0e1
	mov      r4, ip                   ; 020732CC 0c40a0e1
	cmpne    r2, r1                   ; 020732D0 01005211
	beq      .loc_02073318            ; 020732D4 0f00000a
	eor      r3, r2, r1               ; 020732D8 013022e0
	tst      r0, r3                   ; 020732DC 030010e1
	bne      .loc_020732F0            ; 020732E0 0200001a
	mvn      r3, r0                   ; 020732E4 0030e0e1
	tst      r1, r3                   ; 020732E8 030011e1
	beq      .loc_02073318            ; 020732EC 0900000a
.loc_020732F0:
	eor      r2, r2, r1               ; 020732F0 012022e0
	tst      r0, r2                   ; 020732F4 020010e1
	mov      r3, #1                   ; 020732F8 0130a0e3
	bne      .loc_02073310            ; 020732FC 0300001a
	mvn      r2, r0                   ; 02073300 0020e0e1
	and      r0, r1, r2               ; 02073304 020001e0
	teq      r2, r0                   ; 02073308 000032e1
	moveq    r3, #0                   ; 0207330C 0030a003
.loc_02073310:
	cmp      r3, #0                   ; 02073310 000053e3
	movne    r4, #1                   ; 02073314 0140a013
.loc_02073318:
	cmp      r4, #0                   ; 02073318 000054e3
	beq      .loc_0207332C            ; 0207331C 0200000a
	and      r0, r1, #0xff000000      ; 02073320 ff0401e2
	teq      r0, #0x7f000000          ; 02073324 7f0430e3
	movne    lr, #1                   ; 02073328 01e0a013
.loc_0207332C:
	cmp      lr, #0                   ; 0207332C 00005ee3
	beq      .loc_02073340            ; 02073330 0200000a
	and      r0, r1, #0xf0000000      ; 02073334 0f0201e2
	teq      r0, #0xe0000000          ; 02073338 0e0230e3
	movne    ip, #1                   ; 0207333C 01c0a013
.loc_02073340:
	mov      r0, ip                   ; 02073340 0c00a0e1
	pop      {r4, pc}                 ; 02073344 1080bde8


Sub_02073348::
; Leaf function (calls nothing)
; arm at 0x02073348, 0x50 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02073348 08402de9
	mvn      r3, r0                   ; 0207334C 0030e0e1
	mov      r0, #0                   ; 02073350 0000a0e3
	and      r2, r1, r3               ; 02073354 032001e0
	teq      r3, r2                   ; 02073358 020033e1
	mov      lr, r0                   ; 0207335C 00e0a0e1
	cmpne    r2, #0                   ; 02073360 00005213
	movne    lr, #1                   ; 02073364 01e0a013
	mov      ip, r0                   ; 02073368 00c0a0e1
	cmp      lr, #0                   ; 0207336C 00005ee3
	beq      .loc_02073380            ; 02073370 0200000a
	and      r2, r1, #0xff000000      ; 02073374 ff2401e2
	teq      r2, #0x7f000000          ; 02073378 7f0432e3
	movne    ip, #1                   ; 0207337C 01c0a013
.loc_02073380:
	cmp      ip, #0                   ; 02073380 00005ce3
	popeq    {r3, pc}                 ; 02073384 0880bd08
	and      r1, r1, #0xf0000000      ; 02073388 0f1201e2
	teq      r1, #0xe0000000          ; 0207338C 0e0231e3
	movne    r0, #1                   ; 02073390 0100a013
	pop      {r3, pc}                 ; 02073394 0880bde8


Sub_02073398::
; General logic (not yet identified)
; arm at 0x02073398, 0x108 bytes
; calls: Sub_02073348, Sub_020732B4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02073398 f8402de9
	ldr      r7, [pc, #0xec]          ; 0207339C ec709fe5
	mov      r4, #0                   ; 020733A0 0040a0e3
	ldr      r0, [r7]                 ; 020733A4 000097e5
	cmp      r0, #0                   ; 020733A8 000050e3
	beq      .loc_020733C0            ; 020733AC 0300000a
	mvn      r2, r0                   ; 020733B0 0020e0e1
	add      r1, r2, #1               ; 020733B4 011082e2
	tst      r2, r1                   ; 020733B8 010012e1
	beq      .loc_020733C8            ; 020733BC 0100000a
.loc_020733C0:
	mov      r0, #0                   ; 020733C0 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 020733C4 f880bde8
.loc_020733C8:
	ldr      r6, [pc, #0xc4]          ; 020733C8 c4609fe5
	ldr      r1, [r6]                 ; 020733CC 001096e5
	bl       Sub_02073348             ; 020733D0 dcffffeb
	cmp      r0, #0                   ; 020733D4 000050e3
	moveq    r0, r4                   ; 020733D8 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 020733DC f880bd08
	ldr      r5, [pc, #0xb0]          ; 020733E0 b0509fe5
	ldr      r1, [r5]                 ; 020733E4 001095e5
	cmp      r1, #0                   ; 020733E8 000051e3
	beq      .loc_02073440            ; 020733EC 1300000a
	ldr      r0, [r7]                 ; 020733F0 000097e5
	bl       Sub_02073348             ; 020733F4 d3ffffeb
	cmp      r0, #0                   ; 020733F8 000050e3
	beq      .loc_02073438            ; 020733FC 0d00000a
	ldr      r2, [r7]                 ; 02073400 002097e5
	cmn      r2, #1                   ; 02073404 010072e3
	ldrne    r1, [r6]                 ; 02073408 00109615
	ldrne    r0, [r5]                 ; 0207340C 00009515
	andne    r1, r1, r2               ; 02073410 02100110
	andne    r0, r0, r2               ; 02073414 02000010
	cmpne    r1, r0                   ; 02073418 00005111
	bne      .loc_02073438            ; 0207341C 0500001a
	ldr      r1, [pc, #0x6c]          ; 02073420 6c109fe5
	ldr      r0, [pc, #0x6c]          ; 02073424 6c009fe5
	ldr      r1, [r1]                 ; 02073428 001091e5
	ldr      r0, [r0]                 ; 0207342C 000090e5
	cmp      r1, r0                   ; 02073430 000051e1
	bne      .loc_02073440            ; 02073434 0100001a
.loc_02073438:
	ldr      r0, [pc, #0x58]          ; 02073438 58009fe5
	str      r4, [r0]                 ; 0207343C 004080e5
.loc_02073440:
	ldr      r0, [pc, #0x48]          ; 02073440 48009fe5
	ldr      r5, [pc, #0x50]          ; 02073444 50509fe5
	ldr      r2, [pc, #0x44]          ; 02073448 44209fe5
	ldr      r0, [r0]                 ; 0207344C 000090e5
	ldr      r1, [r5]                 ; 02073450 001095e5
	ldr      r2, [r2]                 ; 02073454 002092e5
	bl       Sub_020732B4             ; 02073458 95ffffeb
	cmp      r0, #0                   ; 0207345C 000050e3
	streq    r4, [r5]                 ; 02073460 00408505
	ldr      r0, [pc, #0x24]          ; 02073464 24009fe5
	ldr      r5, [pc, #0x2c]          ; 02073468 2c509fe5
	ldr      r2, [pc, #0x20]          ; 0207346C 20209fe5
	ldr      r0, [r0]                 ; 02073470 000090e5
	ldr      r1, [r5, #4]             ; 02073474 041095e5
	ldr      r2, [r2]                 ; 02073478 002092e5
	bl       Sub_020732B4             ; 0207347C 8cffffeb
	cmp      r0, #0                   ; 02073480 000050e3
	streq    r4, [r5, #4]             ; 02073484 04408505
	mov      r0, #1                   ; 02073488 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0207348C f880bde8
	.word    0x02164F98          ; 02073490
	.word    0x02164FD8          ; 02073494
	.word    0x02164FB4          ; 02073498
	.word    0x02164FF8          ; 0207349C


Sub_020734A0::
; Leaf function (calls nothing)
; arm at 0x020734A0, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, r0                   ; 020734A0 0010a0e1
	ldr      r0, [pc, #4]             ; 020734A4 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 020734A8 04c09fe5
	bx       ip                       ; 020734AC 1cff2fe1
	.word    0x02169904          ; 020734B0
	; func pointer -> Sub_020734B8
	.word    0x020734B8          ; 020734B4


Sub_020734B8::
; Leaf function (calls nothing)
; arm at 0x020734B8, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [r0]                 ; 020734B8 002090e5
	str      r2, [r1, #0xb8]          ; 020734BC b82081e5
	str      r1, [r0]                 ; 020734C0 001080e5
	bx       lr                       ; 020734C4 1eff2fe1


Sub_020734C8::
; Leaf function (calls nothing)
; arm at 0x020734C8, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, r0                   ; 020734C8 0010a0e1
	ldr      r0, [pc, #4]             ; 020734CC 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 020734D0 04c09fe5
	bx       ip                       ; 020734D4 1cff2fe1
	.word    0x02169908          ; 020734D8
	; func pointer -> Sub_020734B8
	.word    0x020734B8          ; 020734DC


Sub_020734E0::
; Leaf function (calls nothing)
; arm at 0x020734E0, 0x18 bytes
; called from 2 known site(s)
	.arm
	mov      r1, r0                   ; 020734E0 0010a0e1
	ldr      r0, [pc, #4]             ; 020734E4 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 020734E8 04c09fe5
	bx       ip                       ; 020734EC 1cff2fe1
	.word    0x02169904          ; 020734F0
	; func pointer -> Sub_020734F8
	.word    0x020734F8          ; 020734F4


Sub_020734F8::
; General logic (not yet identified)
; arm at 0x020734F8, 0x38 bytes
; calls: OsDisableIrq, Sub_02073530, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020734F8 70402de9
	mov      r6, r0                   ; 020734FC 0060a0e1
	mov      r5, r1                   ; 02073500 0150a0e1
	bl       OsDisableIrq             ; 02073504 7a4ffeeb
	mov      r4, r0                   ; 02073508 0040a0e1
	mov      r0, r6                   ; 0207350C 0600a0e1
	mov      r1, r5                   ; 02073510 0510a0e1
	bl       Sub_02073530             ; 02073514 050000eb
	cmp      r0, #0                   ; 02073518 000050e3
	ldrne    r1, [r5, #0xb8]          ; 0207351C b8109515
	strne    r1, [r0]                 ; 02073520 00108015
	mov      r0, r4                   ; 02073524 0400a0e1
	bl       OsRestoreIrq             ; 02073528 764ffeeb
	pop      {r4, r5, r6, pc}         ; 0207352C 7080bde8


Sub_02073530::
; Contains a loop
; arm at 0x02073530, 0x4C bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02073530 38402de9
	mov      r5, r0                   ; 02073534 0050a0e1
	mov      r4, r1                   ; 02073538 0140a0e1
	bl       OsDisableIrq             ; 0207353C 6c4ffeeb
	ldr      r1, [r5]                 ; 02073540 001095e5
	cmp      r1, #0                   ; 02073544 000051e3
	beq      .loc_02073570            ; 02073548 0800000a
.loc_0207354C:
	cmp      r1, r4                   ; 0207354C 040051e1
	bne      .loc_02073560            ; 02073550 0200001a
	bl       OsRestoreIrq             ; 02073554 6b4ffeeb
	mov      r0, r5                   ; 02073558 0500a0e1
	pop      {r3, r4, r5, pc}         ; 0207355C 3880bde8
.loc_02073560:
	add      r5, r1, #0xb8            ; 02073560 b85081e2
	ldr      r1, [r1, #0xb8]          ; 02073564 b81091e5
	cmp      r1, #0                   ; 02073568 000051e3
	bne      .loc_0207354C            ; 0207356C f6ffff1a
.loc_02073570:
	bl       OsRestoreIrq             ; 02073570 644ffeeb
	mov      r0, #0                   ; 02073574 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02073578 3880bde8


Sub_0207357C::
; Leaf function (calls nothing)
; arm at 0x0207357C, 0x18 bytes
; called from 1 known site(s)
	.arm
	mov      r1, r0                   ; 0207357C 0010a0e1
	ldr      r0, [pc, #4]             ; 02073580 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 02073584 04c09fe5
	bx       ip                       ; 02073588 1cff2fe1
	.word    0x02169908          ; 0207358C
	; func pointer -> Sub_020734F8
	.word    0x020734F8          ; 02073590


Sub_02073594::
; General logic (not yet identified)
; arm at 0x02073594, 0x34 bytes
; calls: Sub_02073530
; called from 9 known site(s)
	.arm
	push     {r3, lr}                 ; 02073594 08402de9
	mov      r1, r0                   ; 02073598 0010a0e1
	cmp      r1, #0                   ; 0207359C 000051e3
	ble      .loc_020735B4            ; 020735A0 030000da
	ldr      r0, [pc, #0x18]          ; 020735A4 18009fe5
	bl       Sub_02073530             ; 020735A8 e0ffffeb
	cmp      r0, #0                   ; 020735AC 000050e3
	bne      .loc_020735BC            ; 020735B0 0100001a
.loc_020735B4:
	mov      r0, #1                   ; 020735B4 0100a0e3
	pop      {r3, pc}                 ; 020735B8 0880bde8
.loc_020735BC:
	mov      r0, #0                   ; 020735BC 0000a0e3
	pop      {r3, pc}                 ; 020735C0 0880bde8
	.word    0x02169904          ; 020735C4


Sub_020735C8::
; General logic (not yet identified)
; arm at 0x020735C8, 0x24 bytes
; calls: Sub_02073530
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020735C8 08402de9
	mov      r1, r0                   ; 020735CC 0010a0e1
	ldr      r0, [pc, #0x10]          ; 020735D0 10009fe5
	bl       Sub_02073530             ; 020735D4 d5ffffeb
	cmp      r0, #0                   ; 020735D8 000050e3
	movne    r0, #1                   ; 020735DC 0100a013
	moveq    r0, #0                   ; 020735E0 0000a003
	pop      {r3, pc}                 ; 020735E4 0880bde8
	.word    0x02169908          ; 020735E8


Sub_020735EC::
; General logic (not yet identified)
; arm at 0x020735EC, 0x2C bytes
; calls: Sub_020713AC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020735EC 08402de9
	cmp      r1, #1                   ; 020735F0 010051e3
	bne      .loc_02073604            ; 020735F4 0200001a
	; ptr 0x02151820
	ldr      r0, [pc, #0x10]          ; 020735F8 10009fe5
	bl       Sub_020713AC             ; 020735FC 6af7ffeb
	pop      {r3, pc}                 ; 02073600 0880bde8
.loc_02073604:
	; ptr 0x02151808
	ldr      r0, [pc, #8]             ; 02073604 08009fe5
	bl       Sub_020713AC             ; 02073608 67f7ffeb
	pop      {r3, pc}                 ; 0207360C 0880bde8
	.word    0x02151820          ; 02073610
	.word    0x02151808          ; 02073614


Sub_02073618::
; Leaf function (calls nothing)
; arm at 0x02073618, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r1, #2]             ; 02073618 b210d1e1
	; func pointer
	ldr      ip, [pc, #0x1c]          ; 0207361C 1cc09fe5
	asr      r2, r1, #8               ; 02073620 4124a0e1
	lsl      r1, r1, #8               ; 02073624 0114a0e1
	and      r2, r2, #0xff            ; 02073628 ff2002e2
	and      r1, r1, #0xff00          ; 0207362C ff1c01e2
	orr      r1, r2, r1               ; 02073630 011082e1
	lsl      r1, r1, #0x10            ; 02073634 0118a0e1
	lsr      r1, r1, #0x10            ; 02073638 2118a0e1
	bx       ip                       ; 0207363C 1cff2fe1
	; func pointer -> Sub_02071778
	.word    0x02071778          ; 02073640


Sub_02073644::
; General logic (not yet identified)
; arm at 0x02073644, 0x5C bytes
; calls: Sub_020717E8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02073644 10402de9
	ldrh     r2, [r1, #2]             ; 02073648 b220d1e1
	ldr      lr, [r1, #4]             ; 0207364C 04e091e5
	asr      r4, r2, #8               ; 02073650 4244a0e1
	lsl      r1, r2, #8               ; 02073654 0214a0e1
	lsr      r3, lr, #0x18            ; 02073658 2e3ca0e1
	lsr      r2, lr, #8               ; 0207365C 2e24a0e1
	lsl      ip, lr, #8               ; 02073660 0ec4a0e1
	lsl      lr, lr, #0x18            ; 02073664 0eeca0e1
	and      r4, r4, #0xff            ; 02073668 ff4004e2
	and      r1, r1, #0xff00          ; 0207366C ff1c01e2
	orr      r1, r4, r1               ; 02073670 011084e1
	lsl      r1, r1, #0x10            ; 02073674 0118a0e1
	and      r3, r3, #0xff            ; 02073678 ff3003e2
	and      r2, r2, #0xff00          ; 0207367C ff2c02e2
	and      ip, ip, #0xff0000        ; 02073680 ffc80ce2
	orr      r2, r3, r2               ; 02073684 022083e1
	and      r3, lr, #0xff000000      ; 02073688 ff340ee2
	orr      r2, ip, r2               ; 0207368C 02208ce1
	lsr      r1, r1, #0x10            ; 02073690 2118a0e1
	orr      r2, r3, r2               ; 02073694 022083e1
	bl       Sub_020717E8             ; 02073698 52f8ffeb
	pop      {r4, pc}                 ; 0207369C 1080bde8


Sub_020736A0::
; General logic (not yet identified)
; arm at 0x020736A0, 0x24 bytes
; calls: Sub_02071A04
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020736A0 08402de9
	sub      sp, sp, #8               ; 020736A4 08d04de2
	mov      ip, #0                   ; 020736A8 00c0a0e3
	str      ip, [sp]                 ; 020736AC 00c08de5
	str      r3, [sp, #4]             ; 020736B0 04308de5
	mov      r3, ip                   ; 020736B4 0c30a0e1
	bl       Sub_02071A04             ; 020736B8 d1f8ffeb
	add      sp, sp, #8               ; 020736BC 08d08de2
	pop      {r3, pc}                 ; 020736C0 0880bde8


Sub_020736C4::
; General logic (not yet identified)
; arm at 0x020736C4, 0x90 bytes
; calls: Sub_02071A04
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020736C4 08402de9
	sub      sp, sp, #0x10            ; 020736C8 10d04de2
	add      ip, sp, #0xc             ; 020736CC 0cc08de2
	str      ip, [sp]                 ; 020736D0 00c08de5
	str      r3, [sp, #4]             ; 020736D4 04308de5
	add      r3, sp, #8               ; 020736D8 08308de2
	bl       Sub_02071A04             ; 020736DC c8f8ffeb
	cmp      r0, #0                   ; 020736E0 000050e3
	addlt    sp, sp, #0x10            ; 020736E4 10d08db2
	poplt    {r3, pc}                 ; 020736E8 0880bdb8
	ldr      r1, [sp, #0x18]          ; 020736EC 18109de5
	cmp      r1, #0                   ; 020736F0 000051e3
	addeq    sp, sp, #0x10            ; 020736F4 10d08d02
	popeq    {r3, pc}                 ; 020736F8 0880bd08
	ldrh     r2, [sp, #8]             ; 020736FC b820dde1
	asr      r3, r2, #8               ; 02073700 4234a0e1
	lsl      r2, r2, #8               ; 02073704 0224a0e1
	and      r3, r3, #0xff            ; 02073708 ff3003e2
	and      r2, r2, #0xff00          ; 0207370C ff2c02e2
	orr      r2, r3, r2               ; 02073710 022083e1
	strh     r2, [r1, #2]             ; 02073714 b220c1e1
	ldr      lr, [sp, #0xc]           ; 02073718 0ce09de5
	lsr      r3, lr, #0x18            ; 0207371C 2e3ca0e1
	lsr      r2, lr, #8               ; 02073720 2e24a0e1
	lsl      ip, lr, #8               ; 02073724 0ec4a0e1
	lsl      lr, lr, #0x18            ; 02073728 0eeca0e1
	and      r3, r3, #0xff            ; 0207372C ff3003e2
	and      r2, r2, #0xff00          ; 02073730 ff2c02e2
	and      ip, ip, #0xff0000        ; 02073734 ffc80ce2
	orr      r2, r3, r2               ; 02073738 022083e1
	and      r3, lr, #0xff000000      ; 0207373C ff340ee2
	orr      r2, ip, r2               ; 02073740 02208ce1
	orr      r2, r3, r2               ; 02073744 022083e1
	str      r2, [r1, #4]             ; 02073748 042081e5
	add      sp, sp, #0x10            ; 0207374C 10d08de2
	pop      {r3, pc}                 ; 02073750 0880bde8


Sub_02073754::
; General logic (not yet identified)
; arm at 0x02073754, 0x24 bytes
; calls: Sub_0207226C
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02073754 08402de9
	sub      sp, sp, #8               ; 02073758 08d04de2
	mov      ip, #0                   ; 0207375C 00c0a0e3
	str      ip, [sp]                 ; 02073760 00c08de5
	str      r3, [sp, #4]             ; 02073764 04308de5
	mov      r3, ip                   ; 02073768 0c30a0e1
	bl       Sub_0207226C             ; 0207376C befaffeb
	add      sp, sp, #8               ; 02073770 08d08de2
	pop      {r3, pc}                 ; 02073774 0880bde8


Sub_02073778::
; General logic (not yet identified)
; arm at 0x02073778, 0x84 bytes
; calls: Sub_0207226C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02073778 f8402de9
	sub      sp, sp, #8               ; 0207377C 08d04de2
	ldr      r5, [sp, #0x20]          ; 02073780 20509de5
	cmp      r5, #0                   ; 02073784 000055e3
	moveq    r5, #0                   ; 02073788 0050a003
	moveq    r4, r5                   ; 0207378C 0540a001
	beq      .loc_020737E4            ; 02073790 1300000a
	ldrh     r4, [r5, #2]             ; 02073794 b240d5e1
	ldr      r6, [r5, #4]             ; 02073798 046095e5
	asr      r7, r4, #8               ; 0207379C 4474a0e1
	lsl      ip, r4, #8               ; 020737A0 04c4a0e1
	lsr      r4, r6, #0x18            ; 020737A4 264ca0e1
	lsr      lr, r6, #8               ; 020737A8 26e4a0e1
	lsl      r5, r6, #8               ; 020737AC 0654a0e1
	lsl      r6, r6, #0x18            ; 020737B0 066ca0e1
	and      r7, r7, #0xff            ; 020737B4 ff7007e2
	and      ip, ip, #0xff00          ; 020737B8 ffcc0ce2
	orr      r7, r7, ip               ; 020737BC 0c7087e1
	and      r4, r4, #0xff            ; 020737C0 ff4004e2
	and      lr, lr, #0xff00          ; 020737C4 ffec0ee2
	and      r5, r5, #0xff0000        ; 020737C8 ff5805e2
	orr      r4, r4, lr               ; 020737CC 0e4084e1
	lsl      ip, r7, #0x10            ; 020737D0 07c8a0e1
	orr      r4, r5, r4               ; 020737D4 044085e1
	and      r6, r6, #0xff000000      ; 020737D8 ff6406e2
	lsr      r5, ip, #0x10            ; 020737DC 2c58a0e1
	orr      r4, r6, r4               ; 020737E0 044086e1
.loc_020737E4:
	str      r4, [sp]                 ; 020737E4 00408de5
	str      r3, [sp, #4]             ; 020737E8 04308de5
	mov      r3, r5                   ; 020737EC 0530a0e1
	bl       Sub_0207226C             ; 020737F0 9dfaffeb
	add      sp, sp, #8               ; 020737F4 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020737F8 f880bde8


Thunk_020737FC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020737FC, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020737FC 00c09fe5
	bx       ip                       ; 02073800 1cff2fe1
	; func pointer -> Sub_02072900
	.word    0x02072900          ; 02073804


Thunk_02073808::
; Thunk/veneer: forwards control to another routine
; arm at 0x02073808, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02073808 00c09fe5
	bx       ip                       ; 0207380C 1cff2fe1
	; func pointer -> Sub_02072A10
	.word    0x02072A10          ; 02073810


Sub_02073814::
; General logic (not yet identified)
; arm at 0x02073814, 0xC4 bytes
; calls: Sub_02072F94, MiCpuFill8, Sub_0201AC70
; called from 7 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02073814 f0412de9
	mov      r8, r0                   ; 02073818 0080a0e1
	bl       Sub_02072F94             ; 0207381C dcfdffeb
	movs     r5, r0                   ; 02073820 0050b0e1
	moveq    r0, #0                   ; 02073824 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 02073828 f081bd08
	ldr      r7, [pc, #0x8c]          ; 0207382C 8c709fe5
	ldr      r6, [pc, #0x8c]          ; 02073830 8c609fe5
	mov      r4, #0                   ; 02073834 0040a0e3
	mov      r0, r7                   ; 02073838 0700a0e1
	mov      r1, r4                   ; 0207383C 0410a0e1
	mov      r2, r6                   ; 02073840 0620a0e1
	bl       MiCpuFill8               ; 02073844 cf51feeb
	mov      r0, r7                   ; 02073848 0700a0e1
	mov      r1, r8                   ; 0207384C 0810a0e1
	mov      r2, r6                   ; 02073850 0620a0e1
	bl       Sub_0201AC70             ; 02073854 059dfeeb
	ldr      r1, [pc, #0x68]          ; 02073858 68109fe5
	lsr      r2, r5, #0x18            ; 0207385C 252ca0e1
	str      r7, [r1, #0x20]          ; 02073860 207081e5
	lsr      r0, r5, #8               ; 02073864 2504a0e1
	lsl      r3, r5, #8               ; 02073868 0534a0e1
	lsl      r5, r5, #0x18            ; 0207386C 055ca0e1
	str      r4, [r1, #0x24]          ; 02073870 244081e5
	mov      ip, #2                   ; 02073874 02c0a0e3
	strh     ip, [r1, #0x28]          ; 02073878 b8c2c1e1
	mov      ip, #4                   ; 0207387C 04c0a0e3
	ldr      lr, [pc, #0x44]          ; 02073880 44e09fe5
	strh     ip, [r1, #0x2a]          ; 02073884 bac2c1e1
	and      r2, r2, #0xff            ; 02073888 ff2002e2
	and      r0, r0, #0xff00          ; 0207388C ff0c00e2
	ldr      ip, [pc, #0x38]          ; 02073890 38c09fe5
	str      lr, [r1, #0x2c]          ; 02073894 2ce081e5
	str      ip, [r1, #0x18]          ; 02073898 18c081e5
	and      r3, r3, #0xff0000        ; 0207389C ff3803e2
	orr      r0, r2, r0               ; 020738A0 000082e1
	and      r2, r5, #0xff000000      ; 020738A4 ff2405e2
	orr      r0, r3, r0               ; 020738A8 000083e1
	str      r4, [r1, #0x1c]          ; 020738AC 1c4081e5
	orr      r2, r2, r0               ; 020738B0 002082e1
	ldr      r0, [pc, #0x18]          ; 020738B4 18009fe5
	str      r2, [r1]                 ; 020738B8 002081e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020738BC f081bde8
	.word    0x02169994          ; 020738C0
	.word    0x00000101          ; 020738C4
	.word    0x0216990C          ; 020738C8
	.word    0x02169924          ; 020738CC
	.word    0x0216990C          ; 020738D0
	.word    0x0216992C          ; 020738D4


Sub_020738D8::
; General logic (not yet identified)
; arm at 0x020738D8, 0x9C bytes
; calls: Sub_0207310C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020738D8 70402de9
	movs     r5, r0                   ; 020738DC 0050b0e1
	mov      r4, r1                   ; 020738E0 0140a0e1
	mvneq    r0, #0x26                ; 020738E4 2600e003
	popeq    {r4, r5, r6, pc}         ; 020738E8 7080bd08
	bl       Sub_0207310C             ; 020738EC 06feffeb
	cmp      r5, #0                   ; 020738F0 000055e3
	ldrhne   r1, [r5, #0xb0]          ; 020738F4 b01bd511
	lsr      r3, r0, #0x18            ; 020738F8 203ca0e1
	lsr      r2, r0, #8               ; 020738FC 2024a0e1
	moveq    r1, #0                   ; 02073900 0010a003
	lsl      r1, r1, #0x10            ; 02073904 0118a0e1
	lsl      ip, r0, #8               ; 02073908 00c4a0e1
	lsr      r1, r1, #0x10            ; 0207390C 2118a0e1
	cmp      r0, #0                   ; 02073910 000050e3
	moveq    r1, #0                   ; 02073914 0010a003
	lsl      r1, r1, #0x10            ; 02073918 0118a0e1
	lsr      r1, r1, #0x10            ; 0207391C 2118a0e1
	asr      r6, r1, #8               ; 02073920 4164a0e1
	lsl      r5, r1, #8               ; 02073924 0154a0e1
	lsl      lr, r0, #0x18            ; 02073928 00eca0e1
	mov      r1, #8                   ; 0207392C 0810a0e3
	mov      r0, #2                   ; 02073930 0200a0e3
	strb     r0, [r4, #1]             ; 02073934 0100c4e5
	and      r3, r3, #0xff            ; 02073938 ff3003e2
	and      r2, r2, #0xff00          ; 0207393C ff2c02e2
	orr      r2, r3, r2               ; 02073940 022083e1
	and      ip, ip, #0xff0000        ; 02073944 ffc80ce2
	and      r6, r6, #0xff            ; 02073948 ff6006e2
	and      r3, r5, #0xff00          ; 0207394C ff3c05e2
	orr      r5, r6, r3               ; 02073950 035086e1
	and      r3, lr, #0xff000000      ; 02073954 ff340ee2
	orr      r2, ip, r2               ; 02073958 02208ce1
	orr      r2, r3, r2               ; 0207395C 022083e1
	strb     r1, [r4]                 ; 02073960 0010c4e5
	strh     r5, [r4, #2]             ; 02073964 b250c4e1
	str      r2, [r4, #4]             ; 02073968 042084e5
	mov      r0, #0                   ; 0207396C 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02073970 7080bde8


Sub_02073974::
; General logic (not yet identified)
; arm at 0x02073974, 0x38 bytes
; calls: Sub_0207310C
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02073974 08402de9
	bl       Sub_0207310C             ; 02073978 e3fdffeb
	lsr      r2, r0, #0x18            ; 0207397C 202ca0e1
	lsr      r1, r0, #8               ; 02073980 2014a0e1
	lsl      r3, r0, #8               ; 02073984 0034a0e1
	lsl      ip, r0, #0x18            ; 02073988 00cca0e1
	and      r2, r2, #0xff            ; 0207398C ff2002e2
	and      r0, r1, #0xff00          ; 02073990 ff0c01e2
	and      r1, r3, #0xff0000        ; 02073994 ff1803e2
	orr      r0, r2, r0               ; 02073998 000082e1
	and      r2, ip, #0xff000000      ; 0207399C ff240ce2
	orr      r0, r1, r0               ; 020739A0 000081e1
	orr      r0, r2, r0               ; 020739A4 000082e1
	pop      {r3, pc}                 ; 020739A8 0880bde8


Sub_020739AC::
; General logic (not yet identified)
; arm at 0x020739AC, 0x6C bytes
; calls: Sub_020730A4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020739AC 38402de9
	ldr      ip, [r1]                 ; 020739B0 00c091e5
	ldr      r0, [r0]                 ; 020739B4 000090e5
	lsr      r2, ip, #0x18            ; 020739B8 2c2ca0e1
	lsr      r4, r0, #0x18            ; 020739BC 204ca0e1
	lsr      lr, r0, #8               ; 020739C0 20e4a0e1
	lsr      r1, ip, #8               ; 020739C4 2c14a0e1
	lsl      r5, r0, #8               ; 020739C8 0054a0e1
	lsl      r3, ip, #8               ; 020739CC 0c34a0e1
	lsl      r0, r0, #0x18            ; 020739D0 000ca0e1
	lsl      ip, ip, #0x18            ; 020739D4 0ccca0e1
	and      r4, r4, #0xff            ; 020739D8 ff4004e2
	and      lr, lr, #0xff00          ; 020739DC ffec0ee2
	and      r2, r2, #0xff            ; 020739E0 ff2002e2
	and      r1, r1, #0xff00          ; 020739E4 ff1c01e2
	and      r5, r5, #0xff0000        ; 020739E8 ff5805e2
	orr      r4, r4, lr               ; 020739EC 0e4084e1
	and      r3, r3, #0xff0000        ; 020739F0 ff3803e2
	orr      r1, r2, r1               ; 020739F4 011082e1
	and      lr, r0, #0xff000000      ; 020739F8 ffe400e2
	orr      r0, r5, r4               ; 020739FC 040085e1
	and      r2, ip, #0xff000000      ; 02073A00 ff240ce2
	orr      r1, r3, r1               ; 02073A04 011083e1
	orr      r0, lr, r0               ; 02073A08 00008ee1
	orr      r1, r2, r1               ; 02073A0C 011082e1
	bl       Sub_020730A4             ; 02073A10 a3fdffeb
	pop      {r3, r4, r5, pc}         ; 02073A14 3880bde8


SocketSub_02073A18::
; Leaf function (calls nothing)
; arm at 0x02073A18, 0x50 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 02073A18 000050e3
	mvneq    r0, #0                   ; 02073A1C 0000e003
	bxeq     lr                       ; 02073A20 1eff2f01
	cmp      r1, #3                   ; 02073A24 030051e3
	beq      .loc_02073A38            ; 02073A28 0200000a
	cmp      r1, #4                   ; 02073A2C 040051e3
	beq      .loc_02073A4C            ; 02073A30 0500000a
	b        .loc_02073A60            ; 02073A34 090000ea
.loc_02073A38:
	ldrsb    r0, [r0, #0xae]          ; 02073A38 de0ad0e1
	cmp      r0, #1                   ; 02073A3C 010050e3
	moveq    r0, #0                   ; 02073A40 0000a003
	movne    r0, #4                   ; 02073A44 0400a013
	bx       lr                       ; 02073A48 1eff2fe1
.loc_02073A4C:
	tst      r2, #4                   ; 02073A4C 040012e3
	movne    r1, #0                   ; 02073A50 0010a013
	strbne   r1, [r0, #0xae]          ; 02073A54 ae10c015
	moveq    r1, #1                   ; 02073A58 0110a003
	strbeq   r1, [r0, #0xae]          ; 02073A5C ae10c005
.loc_02073A60:
	mov      r0, #0                   ; 02073A60 0000a0e3
	bx       lr                       ; 02073A64 1eff2fe1


Sub_02073A68::
; Leaf function (calls nothing)
; arm at 0x02073A68, 0x2C bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02073A68 10402de9
	ldr      r1, [pc, #0x1c]          ; 02073A6C 1c109fe5
	add      r4, r0, #4               ; 02073A70 044080e2
	ldr      r2, [r1, #0xc]           ; 02073A74 0c2091e5
	mov      r1, r4                   ; 02073A78 0410a0e1
	mov      r0, #0                   ; 02073A7C 0000a0e3
	blx      r2                       ; 02073A80 32ff2fe1
	cmp      r0, #0                   ; 02073A84 000050e3
	strne    r4, [r0], #4             ; 02073A88 04408014
	pop      {r4, pc}                 ; 02073A8C 1080bde8
	.word    0x0216990C          ; 02073A90


Sub_02073A94::
; Leaf function (calls nothing)
; arm at 0x02073A94, 0x2C bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02073A94 08402de9
	cmp      r0, #0                   ; 02073A98 000050e3
	popeq    {r3, pc}                 ; 02073A9C 0880bd08
	ldr      r1, [pc, #0x14]          ; 02073AA0 14109fe5
	ldr      r2, [r0, #-4]            ; 02073AA4 042010e5
	ldr      r3, [r1, #4]             ; 02073AA8 043091e5
	sub      r1, r0, #4               ; 02073AAC 041040e2
	mov      r0, #0                   ; 02073AB0 0000a0e3
	blx      r3                       ; 02073AB4 33ff2fe1
	pop      {r3, pc}                 ; 02073AB8 0880bde8
	.word    0x0216990C          ; 02073ABC


Sub_02073AC0::
; General logic (not yet identified)
; arm at 0x02073AC0, 0x194 bytes
; calls: Sub_02070DC8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02073AC0 f04f2de9
	sub      sp, sp, #0xc             ; 02073AC4 0cd04de2
	ldr      r1, [r0, #0xc]           ; 02073AC8 0c1090e5
	ldr      r5, [r0, #0x14]          ; 02073ACC 145090e5
	cmp      r1, #1                   ; 02073AD0 010051e3
	ldr      r1, [r0, #0x10]          ; 02073AD4 101090e5
	ldr      ip, [r0, #0x18]          ; 02073AD8 18c090e5
	lsr      r7, r1, #0x18            ; 02073ADC 217ca0e1
	lsr      r6, r1, #8               ; 02073AE0 2164a0e1
	lsl      r8, r1, #8               ; 02073AE4 0184a0e1
	mov      sl, #1                   ; 02073AE8 01a0a0e3
	lsl      sb, r1, #0x18            ; 02073AEC 019ca0e1
	lsr      r1, ip, #0x18            ; 02073AF0 2c1ca0e1
	str      r1, [sp]                 ; 02073AF4 00108de5
	lsl      r4, r5, #8               ; 02073AF8 0544a0e1
	and      r7, r7, #0xff            ; 02073AFC ff7007e2
	and      r6, r6, #0xff00          ; 02073B00 ff6c06e2
	orr      r7, r7, r6               ; 02073B04 067087e1
	lsr      r6, ip, #8               ; 02073B08 2c64a0e1
	and      r8, r8, #0xff0000        ; 02073B0C ff8808e2
	str      r6, [sp, #4]             ; 02073B10 04608de5
	ldr      r3, [r0, #0x1c]          ; 02073B14 1c3090e5
	orr      r7, r8, r7               ; 02073B18 077088e1
	and      r1, sb, #0xff000000      ; 02073B1C ff1409e2
	lsr      lr, r5, #0x18            ; 02073B20 25eca0e1
	orr      r1, r1, r7               ; 02073B24 071081e1
	lsl      r7, r5, #0x18            ; 02073B28 057ca0e1
	lsr      fp, r5, #8               ; 02073B2C 25b4a0e1
	lsr      r8, r3, #0x18            ; 02073B30 238ca0e1
	str      r8, [sp, #8]             ; 02073B34 08808de5
	ldr      r6, [pc, #0x104]         ; 02073B38 04619fe5
	movne    sl, #0                   ; 02073B3C 00a0a013
	str      sl, [r6, #0x50]          ; 02073B40 50a086e5
	str      r1, [r6, #0x54]          ; 02073B44 541086e5
	lsl      r5, ip, #8               ; 02073B48 0c54a0e1
	lsl      sl, ip, #0x18            ; 02073B4C 0caca0e1
	and      r8, fp, #0xff00          ; 02073B50 ff8c0be2
	and      fp, sl, #0xff000000      ; 02073B54 ffb40ae2
	and      sl, r5, #0xff0000        ; 02073B58 ffa805e2
	ldr      r5, [sp]                 ; 02073B5C 00509de5
	ldr      ip, [sp, #4]             ; 02073B60 04c09de5
	and      sb, lr, #0xff            ; 02073B64 ff900ee2
	orr      r8, sb, r8               ; 02073B68 088089e1
	and      r4, r4, #0xff0000        ; 02073B6C ff4804e2
	and      r5, r5, #0xff            ; 02073B70 ff5005e2
	and      ip, ip, #0xff00          ; 02073B74 ffcc0ce2
	orr      r5, r5, ip               ; 02073B78 0c5085e1
	orr      r5, sl, r5               ; 02073B7C 05508ae1
	ldr      r2, [r0, #0x20]          ; 02073B80 202090e5
	orr      r4, r4, r8               ; 02073B84 084084e1
	and      r7, r7, #0xff000000      ; 02073B88 ff7407e2
	orr      r7, r7, r4               ; 02073B8C 047087e1
	lsr      r8, r2, #0x18            ; 02073B90 228ca0e1
	lsr      r4, r2, #8               ; 02073B94 2244a0e1
	str      r7, [r6, #0x58]          ; 02073B98 587086e5
	orr      r5, fp, r5               ; 02073B9C 05508be1
	ldr      sl, [sp, #8]             ; 02073BA0 08a09de5
	lsr      r1, r3, #8               ; 02073BA4 2314a0e1
	and      fp, sl, #0xff            ; 02073BA8 ffb00ae2
	lsl      sb, r3, #8               ; 02073BAC 0394a0e1
	and      sl, r1, #0xff00          ; 02073BB0 ffac01e2
	lsl      r7, r3, #0x18            ; 02073BB4 037ca0e1
	lsl      r3, r2, #8               ; 02073BB8 0234a0e1
	and      r1, sb, #0xff0000        ; 02073BBC ff1809e2
	orr      sb, fp, sl               ; 02073BC0 0a908be1
	lsl      r2, r2, #0x18            ; 02073BC4 022ca0e1
	and      sl, r7, #0xff000000      ; 02073BC8 ffa407e2
	and      r8, r8, #0xff            ; 02073BCC ff8008e2
	and      r4, r4, #0xff00          ; 02073BD0 ff4c04e2
	orr      r7, r1, sb               ; 02073BD4 097081e1
	orr      r1, r8, r4               ; 02073BD8 041088e1
	and      r3, r3, #0xff0000        ; 02073BDC ff3803e2
	str      r5, [r6, #0x5c]          ; 02073BE0 5c5086e5
	orr      r4, sl, r7               ; 02073BE4 07408ae1
	and      r2, r2, #0xff000000      ; 02073BE8 ff2402e2
	orr      r1, r3, r1               ; 02073BEC 011083e1
	orr      r1, r2, r1               ; 02073BF0 011082e1
	str      r4, [r6, #0x60]          ; 02073BF4 604086e5
	str      r1, [r6, #0x64]          ; 02073BF8 641086e5
	; func pointer
	ldr      r2, [pc, #0x44]          ; 02073BFC 44209fe5
	; func pointer
	ldr      r1, [pc, #0x44]          ; 02073C00 44109fe5
	str      r2, [r6, #0x68]          ; 02073C04 682086e5
	str      r1, [r6, #0x6c]          ; 02073C08 6c1086e5
	ldr      r2, [r0, #4]             ; 02073C0C 042090e5
	ldr      r1, [r0, #8]             ; 02073C10 081090e5
	str      r2, [r6, #0xc]           ; 02073C14 0c2086e5
	str      r1, [r6, #4]             ; 02073C18 041086e5
	mov      r1, #0x40                ; 02073C1C 4010a0e3
	str      r1, [r6, #0x70]          ; 02073C20 701086e5
	ldr      r2, [r0, #0x2c]          ; 02073C24 2c2090e5
	ldr      r1, [r0, #0x30]          ; 02073C28 301090e5
	str      r2, [r6, #0x80]          ; 02073C2C 802086e5
	ldr      r0, [pc, #0x18]          ; 02073C30 18009fe5
	str      r1, [r6, #0x84]          ; 02073C34 841086e5
	bl       Sub_02070DC8             ; 02073C38 62f4ffeb
	add      sp, sp, #0xc             ; 02073C3C 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02073C40 f08fbde8
	.word    0x0216990C          ; 02073C44
	; func pointer -> Sub_02073A68
	.word    0x02073A68          ; 02073C48
	; func pointer -> Sub_02073A94
	.word    0x02073A94          ; 02073C4C
	.word    0x0216995C          ; 02073C50


Thunk_02073C54::
; Thunk/veneer: forwards control to another routine
; arm at 0x02073C54, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02073C54 00c09fe5
	bx       ip                       ; 02073C58 1cff2fe1
	; func pointer -> Sub_02072DB4
	.word    0x02072DB4          ; 02073C5C


Sub_02073C60::
; General logic (not yet identified)
; arm at 0x02073C60, 0x4 bytes
; called from 14 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02073C60 0f002de9


Format_02073C64::
; General logic (not yet identified)
; arm at 0x02073C64, 0x30 bytes, class: format
; calls: Format_02073CEC
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02073C64 10402de9
	ldr      r4, [pc, #0x20]          ; 02073C68 20409fe5
	add      r1, sp, #8               ; 02073C6C 08108de2
	mov      r2, r4                   ; 02073C70 0420a0e1
	mov      r0, #2                   ; 02073C74 0200a0e3
	mov      r3, #0x10                ; 02073C78 1030a0e3
	bl       Format_02073CEC          ; 02073C7C 1a0000eb
	mov      r0, r4                   ; 02073C80 0400a0e1
	pop      {r4, lr}                 ; 02073C84 1040bde8
	add      sp, sp, #0x10            ; 02073C88 10d08de2
	bx       lr                       ; 02073C8C 1eff2fe1
	.word    0x0216993C          ; 02073C90


Format_02073C94::
; General logic (not yet identified)
; arm at 0x02073C94, 0x58 bytes, class: format
; calls: Sub_0207305C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02073C94 10402de9
	mov      r4, r1                   ; 02073C98 0140a0e1
	bl       Sub_0207305C             ; 02073C9C eefcffeb
	cmp      r0, #0                   ; 02073CA0 000050e3
	moveq    r0, #0                   ; 02073CA4 0000a003
	popeq    {r4, pc}                 ; 02073CA8 1080bd08
	cmp      r4, #0                   ; 02073CAC 000054e3
	beq      .loc_02073CE4            ; 02073CB0 0b00000a
	lsr      r2, r0, #0x18            ; 02073CB4 202ca0e1
	lsr      r1, r0, #8               ; 02073CB8 2014a0e1
	lsl      r3, r0, #8               ; 02073CBC 0034a0e1
	lsl      ip, r0, #0x18            ; 02073CC0 00cca0e1
	and      r2, r2, #0xff            ; 02073CC4 ff2002e2
	and      r0, r1, #0xff00          ; 02073CC8 ff0c01e2
	and      r1, r3, #0xff0000        ; 02073CCC ff1803e2
	orr      r0, r2, r0               ; 02073CD0 000082e1
	and      r2, ip, #0xff000000      ; 02073CD4 ff240ce2
	orr      r0, r1, r0               ; 02073CD8 000081e1
	orr      r0, r2, r0               ; 02073CDC 000082e1
	str      r0, [r4]                 ; 02073CE0 000084e5
.loc_02073CE4:
	mov      r0, #1                   ; 02073CE4 0100a0e3
	pop      {r4, pc}                 ; 02073CE8 1080bde8


Format_02073CEC::
; References strings: "%d.%d.%d.%d"
; arm at 0x02073CEC, 0x84 bytes, class: format
; calls: MiCpuCopy8, Sub_02073D70, Sub_02004F8C
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02073CEC 18402de9
	sub      sp, sp, #0x14            ; 02073CF0 14d04de2
	cmp      r0, #2                   ; 02073CF4 020050e3
	mov      r4, r2                   ; 02073CF8 0240a0e1
	addne    sp, sp, #0x14            ; 02073CFC 14d08d12
	movne    r0, #0                   ; 02073D00 0000a013
	popne    {r3, r4, pc}             ; 02073D04 1880bd18
	cmp      r3, #0x10                ; 02073D08 100053e3
	addlo    sp, sp, #0x14            ; 02073D0C 14d08d32
	movlo    r0, #0                   ; 02073D10 0000a033
	poplo    {r3, r4, pc}             ; 02073D14 1880bd38
	mov      r0, r1                   ; 02073D18 0100a0e1
	add      r1, sp, #0x10            ; 02073D1C 10108de2
	mov      r2, #4                   ; 02073D20 0420a0e3
	bl       MiCpuCopy8               ; 02073D24 f550feeb
	ldr      r0, [sp, #0x10]          ; 02073D28 10009de5
	add      r1, sp, #0xc             ; 02073D2C 0c108de2
	bl       Sub_02073D70             ; 02073D30 0e0000eb
	ldrb     r1, [sp, #0xe]           ; 02073D34 0e10dde5
	; string "%d.%d.%d.%d"
	ldr      r2, [pc, #0x2c]          ; 02073D38 2c209fe5
	mov      r0, r4                   ; 02073D3C 0400a0e1
	str      r1, [sp]                 ; 02073D40 00108de5
	ldrb     r3, [sp, #0xd]           ; 02073D44 0d30dde5
	mov      r1, #0x10                ; 02073D48 1010a0e3
	str      r3, [sp, #4]             ; 02073D4C 04308de5
	ldrb     r3, [sp, #0xc]           ; 02073D50 0c30dde5
	str      r3, [sp, #8]             ; 02073D54 08308de5
	ldrb     r3, [sp, #0xf]           ; 02073D58 0f30dde5
	bl       Sub_02004F8C             ; 02073D5C 8a44feeb
	mov      r0, r4                   ; 02073D60 0400a0e1
	add      sp, sp, #0x14            ; 02073D64 14d08de2
	pop      {r3, r4, pc}             ; 02073D68 1880bde8
	; ptr to string "%d.%d.%d.%d"
	.word    0x02151850          ; 02073D6C


Sub_02073D70::
; Leaf function (calls nothing)
; arm at 0x02073D70, 0x20 bytes
; called from 2 known site(s)
	.arm
	lsr      ip, r0, #0x18            ; 02073D70 20cca0e1
	lsr      r3, r0, #0x10            ; 02073D74 2038a0e1
	lsr      r2, r0, #8               ; 02073D78 2024a0e1
	strb     ip, [r1]                 ; 02073D7C 00c0c1e5
	strb     r3, [r1, #1]             ; 02073D80 0130c1e5
	strb     r2, [r1, #2]             ; 02073D84 0220c1e5
	strb     r0, [r1, #3]             ; 02073D88 0300c1e5
	bx       lr                       ; 02073D8C 1eff2fe1


Sub_02073D90::
; Contains a loop
; arm at 0x02073D90, 0xB4 bytes
; calls: Sub_02073174, Sub_02005934
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02073D90 f84f2de9
	movs     sl, r1                   ; 02073D94 01a0b0e1
	mov      sb, r2                   ; 02073D98 0290a0e1
	mov      r8, r3                   ; 02073D9C 0380a0e1
	str      r0, [sp]                 ; 02073DA0 00008de5
	cmpne    r0, #0                   ; 02073DA4 00005013
	moveq    r0, #0                   ; 02073DA8 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02073DAC f88fbd08
	mvn      r0, #0                   ; 02073DB0 0000e0e3
	cmp      r8, r0                   ; 02073DB4 000058e1
	cmpeq    sb, r0                   ; 02073DB8 00005901
	movne    fp, #1                   ; 02073DBC 01b0a013
	moveq    fp, #0                   ; 02073DC0 00b0a003
.loc_02073DC4:
	mov      r6, #0                   ; 02073DC4 0060a0e3
	ldr      r4, [sp]                 ; 02073DC8 00409de5
	mov      r5, r6                   ; 02073DCC 0650a0e1
	cmp      sl, #0                   ; 02073DD0 00005ae3
	bls      .loc_02073E04            ; 02073DD4 0a00009a
.loc_02073DD8:
	ldrsh    r1, [r4, #4]             ; 02073DD8 f410d4e1
	ldr      r0, [r4]                 ; 02073DDC 000094e5
	orr      r7, r1, #0xe0            ; 02073DE0 e07081e3
	bl       Sub_02073174             ; 02073DE4 e2fcffeb
	ands     r0, r7, r0               ; 02073DE8 000017e0
	strh     r0, [r4, #6]             ; 02073DEC b600c4e1
	add      r5, r5, #1               ; 02073DF0 015085e2
	addne    r6, r6, #1               ; 02073DF4 01608612
	cmp      r5, sl                   ; 02073DF8 0a0055e1
	add      r4, r4, #8               ; 02073DFC 084084e2
	blo      .loc_02073DD8            ; 02073E00 f4ffff3a
.loc_02073E04:
	cmp      r6, #0                   ; 02073E04 000056e3
	bgt      .loc_02073E38            ; 02073E08 0a0000ca
	cmp      fp, #0                   ; 02073E0C 00005be3
	beq      .loc_02073E20            ; 02073E10 0200000a
	rsbs     r0, sb, #0               ; 02073E14 000079e2
	rscs     r0, r8, #0               ; 02073E18 0000f8e2
	bge      .loc_02073E38            ; 02073E1C 050000aa
.loc_02073E20:
	mov      r0, #1                   ; 02073E20 0100a0e3
	bl       Sub_02005934             ; 02073E24 c246feeb
	ldr      r0, [pc, #0x10]          ; 02073E28 10009fe5
	subs     sb, sb, r0               ; 02073E2C 009059e0
	sbc      r8, r8, #0               ; 02073E30 0080c8e2
	b        .loc_02073DC4            ; 02073E34 e2ffffea
.loc_02073E38:
	mov      r0, r6                   ; 02073E38 0600a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02073E3C f88fbde8
	.word    0x0000020B          ; 02073E40


Sub_02073E44::
; Uses multiply instructions
; Contains a loop
; arm at 0x02073E44, 0x98 bytes
; calls: OsDisableIrq, Strlen_0201C66C, MiCpuCopy8, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02073E44 f0472de9
	mov      r8, r0                   ; 02073E48 0080a0e1
	bl       OsDisableIrq             ; 02073E4C 284dfeeb
	mov      r5, #0                   ; 02073E50 0050a0e3
	ldr      r4, [pc, #0x7c]          ; 02073E54 7c409fe5
	mov      r7, r0                   ; 02073E58 0070a0e1
	strb     r5, [r8, #0x30]          ; 02073E5C 3050c8e5
	mov      sl, #0x20                ; 02073E60 20a0a0e3
	mov      sb, #0x5c                ; 02073E64 5c90a0e3
.loc_02073E68:
	mla      r6, r5, sb, r4           ; 02073E68 954926e0
	ldrb     r0, [r6, #0x5a]          ; 02073E6C 5a00d6e5
	cmp      r0, #0                   ; 02073E70 000050e3
	beq      .loc_02073EC0            ; 02073E74 1100000a
	ldr      r0, [r6, #0x54]          ; 02073E78 540096e5
	cmp      r0, #0                   ; 02073E7C 000050e3
	ldrheq   r0, [r6, #0x58]          ; 02073E80 b805d601
	cmpeq    r0, #0                   ; 02073E84 00005003
	bne      .loc_02073EC0            ; 02073E88 0c00001a
	mov      r0, r6                   ; 02073E8C 0600a0e1
	mov      r2, sl                   ; 02073E90 0a20a0e1
	add      r1, r8, #0x74            ; 02073E94 741088e2
	bl       Strlen_0201C66C          ; 02073E98 f3a1feeb
	cmp      r0, #0                   ; 02073E9C 000050e3
	bne      .loc_02073EC0            ; 02073EA0 0600001a
	mov      r1, r8                   ; 02073EA4 0810a0e1
	add      r0, r6, #0x20            ; 02073EA8 200086e2
	mov      r2, #0x30                ; 02073EAC 3020a0e3
	bl       MiCpuCopy8               ; 02073EB0 9250feeb
	mov      r0, #1                   ; 02073EB4 0100a0e3
	strb     r0, [r8, #0x30]          ; 02073EB8 3000c8e5
	b        .loc_02073ECC            ; 02073EBC 020000ea
.loc_02073EC0:
	add      r5, r5, #1               ; 02073EC0 015085e2
	cmp      r5, #4                   ; 02073EC4 040055e3
	blt      .loc_02073E68            ; 02073EC8 e6ffffba
.loc_02073ECC:
	mov      r0, r7                   ; 02073ECC 0700a0e1
	bl       OsRestoreIrq             ; 02073ED0 0c4dfeeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02073ED4 f087bde8
	.word    0x02169AB4          ; 02073ED8


Timer_02073EDC::
; Uses multiply instructions
; Contains a loop
; arm at 0x02073EDC, 0xA4 bytes, class: timer
; calls: OsDisableIrq, MiCpuCopy8, OsGetTick, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02073EDC f0412de9
	mov      r8, r0                   ; 02073EE0 0080a0e1
	mov      r7, r1                   ; 02073EE4 0170a0e1
	mov      r6, r2                   ; 02073EE8 0260a0e1
	bl       OsDisableIrq             ; 02073EEC 004dfeeb
	mov      r3, #0                   ; 02073EF0 0030a0e3
	mov      r5, r0                   ; 02073EF4 0050a0e1
	ldr      r2, [pc, #0x7c]          ; 02073EF8 7c209fe5
	strb     r3, [r8, #0x30]          ; 02073EFC 3030c8e5
	mov      r0, #0x5c                ; 02073F00 5c00a0e3
.loc_02073F04:
	mla      r4, r3, r0, r2           ; 02073F04 932024e0
	ldrb     r1, [r4, #0x5a]          ; 02073F08 5a10d4e5
	cmp      r1, #0                   ; 02073F0C 000051e3
	beq      .loc_02073F64            ; 02073F10 1300000a
	ldr      r1, [r4, #0x54]          ; 02073F14 541094e5
	cmp      r1, r7                   ; 02073F18 070051e1
	ldrheq   r1, [r4, #0x58]          ; 02073F1C b815d401
	cmpeq    r1, r6                   ; 02073F20 06005101
	bne      .loc_02073F64            ; 02073F24 0e00001a
	mov      r0, r4                   ; 02073F28 0400a0e1
	add      r1, r8, #0x74            ; 02073F2C 741088e2
	mov      r2, #0x20                ; 02073F30 2020a0e3
	bl       MiCpuCopy8               ; 02073F34 7150feeb
	mov      r1, r8                   ; 02073F38 0810a0e1
	add      r0, r4, #0x20            ; 02073F3C 200084e2
	mov      r2, #0x30                ; 02073F40 3020a0e3
	bl       MiCpuCopy8               ; 02073F44 6d50feeb
	bl       OsGetTick                ; 02073F48 bb4afeeb
	lsr      r0, r0, #0x10            ; 02073F4C 2008a0e1
	orr      r0, r0, r1, lsl #16      ; 02073F50 010880e1
	str      r0, [r4, #0x50]          ; 02073F54 500084e5
	mov      r0, #1                   ; 02073F58 0100a0e3
	strb     r0, [r8, #0x30]          ; 02073F5C 3000c8e5
	b        .loc_02073F70            ; 02073F60 020000ea
.loc_02073F64:
	add      r3, r3, #1               ; 02073F64 013083e2
	cmp      r3, #4                   ; 02073F68 040053e3
	blt      .loc_02073F04            ; 02073F6C e4ffffba
.loc_02073F70:
	mov      r0, r5                   ; 02073F70 0500a0e1
	bl       OsRestoreIrq             ; 02073F74 e34cfeeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02073F78 f081bde8
	.word    0x02169AB4          ; 02073F7C


Timer_02073F80::
; Uses multiply instructions
; Contains a loop
; arm at 0x02073F80, 0xF0 bytes, class: timer
; calls: OsDisableIrq, OsGetTick, MiCpuCopy8, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02073F80 f84f2de9
	mov      r8, r0                   ; 02073F84 0080a0e1
	mov      r7, r1                   ; 02073F88 0170a0e1
	mov      r6, r2                   ; 02073F8C 0260a0e1
	bl       OsDisableIrq             ; 02073F90 d74cfeeb
	mov      fp, r0                   ; 02073F94 00b0a0e1
	bl       OsGetTick                ; 02073F98 a74afeeb
	lsr      r5, r0, #0x10            ; 02073F9C 2058a0e1
	ldr      r4, [pc, #0xc4]          ; 02073FA0 c4409fe5
	mov      r3, #0                   ; 02073FA4 0030a0e3
	mov      r2, r3                   ; 02073FA8 0320a0e1
	orr      r5, r5, r1, lsl #16      ; 02073FAC 015885e1
	mov      r0, r4                   ; 02073FB0 0400a0e1
	mvn      sb, #0                   ; 02073FB4 0090e0e3
	mov      lr, #0x5c                ; 02073FB8 5ce0a0e3
.loc_02073FBC:
	mla      r1, r2, lr, r0           ; 02073FBC 920e21e0
	ldrb     ip, [r1, #0x5a]          ; 02073FC0 5ac0d1e5
	cmp      ip, #0                   ; 02073FC4 00005ce3
	cmpne    r7, #0                   ; 02073FC8 00005713
	beq      .loc_02073FF4            ; 02073FCC 0800000a
	ldr      sl, [r1, #0x54]          ; 02073FD0 54a091e5
	cmp      r7, sl                   ; 02073FD4 0a0057e1
	bne      .loc_02073FF4            ; 02073FD8 0500001a
	cmp      r6, #0                   ; 02073FDC 000056e3
	beq      .loc_02073FF4            ; 02073FE0 0300000a
	ldrh     sl, [r1, #0x58]          ; 02073FE4 b8a5d1e1
	cmp      r6, sl                   ; 02073FE8 0a0056e1
	moveq    r4, r1                   ; 02073FEC 0140a001
	beq      .loc_0207402C            ; 02073FF0 0d00000a
.loc_02073FF4:
	cmp      r3, sb                   ; 02073FF4 090053e1
	beq      .loc_02074020            ; 02073FF8 0800000a
	cmp      ip, #0                   ; 02073FFC 00005ce3
	moveq    r3, sb                   ; 02074000 0930a001
	moveq    r4, r1                   ; 02074004 0140a001
	beq      .loc_02074020            ; 02074008 0400000a
	ldr      sl, [r1, #0x50]          ; 0207400C 50a091e5
	sub      sl, r5, sl               ; 02074010 0aa045e0
	cmp      sl, r3                   ; 02074014 03005ae1
	movhi    r3, sl                   ; 02074018 0a30a081
	movhi    r4, r1                   ; 0207401C 0140a081
.loc_02074020:
	add      r2, r2, #1               ; 02074020 012082e2
	cmp      r2, #4                   ; 02074024 040052e3
	blt      .loc_02073FBC            ; 02074028 e3ffffba
.loc_0207402C:
	mov      r1, r4                   ; 0207402C 0410a0e1
	add      r0, r8, #0x74            ; 02074030 740088e2
	mov      r2, #0x20                ; 02074034 2020a0e3
	bl       MiCpuCopy8               ; 02074038 3050feeb
	mov      r0, r8                   ; 0207403C 0800a0e1
	add      r1, r4, #0x20            ; 02074040 201084e2
	mov      r2, #0x30                ; 02074044 3020a0e3
	bl       MiCpuCopy8               ; 02074048 2c50feeb
	str      r5, [r4, #0x50]          ; 0207404C 505084e5
	mov      r0, #1                   ; 02074050 0100a0e3
	strb     r0, [r4, #0x5a]          ; 02074054 5a00c4e5
	str      r7, [r4, #0x54]          ; 02074058 547084e5
	mov      r0, fp                   ; 0207405C 0b00a0e1
	strh     r6, [r4, #0x58]          ; 02074060 b865c4e1
	bl       OsRestoreIrq             ; 02074064 a74cfeeb
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02074068 f88fbde8
	.word    0x02169AB4          ; 0207406C


Sub_02074070::
; Uses multiply instructions
; Contains a loop
; arm at 0x02074070, 0x6C bytes
; calls: OsDisableIrq, Strlen_0201C66C, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02074070 f0472de9
	mov      r8, r0                   ; 02074074 0080a0e1
	bl       OsDisableIrq             ; 02074078 9d4cfeeb
	ldr      r4, [pc, #0x54]          ; 0207407C 54409fe5
	mov      r7, r0                   ; 02074080 0070a0e1
	mov      r5, #0                   ; 02074084 0050a0e3
	mov      sl, #0x20                ; 02074088 20a0a0e3
	mov      sb, #0x5c                ; 0207408C 5c90a0e3
.loc_02074090:
	mla      r6, r5, sb, r4           ; 02074090 954926e0
	ldrb     r0, [r6, #0x5a]          ; 02074094 5a00d6e5
	cmp      r0, #0                   ; 02074098 000050e3
	beq      .loc_020740C0            ; 0207409C 0700000a
	mov      r0, r6                   ; 020740A0 0600a0e1
	mov      r2, sl                   ; 020740A4 0a20a0e1
	add      r1, r8, #0x74            ; 020740A8 741088e2
	bl       Strlen_0201C66C          ; 020740AC 6ea1feeb
	cmp      r0, #0                   ; 020740B0 000050e3
	moveq    r0, #0                   ; 020740B4 0000a003
	strbeq   r0, [r6, #0x5a]          ; 020740B8 5a00c605
	beq      .loc_020740CC            ; 020740BC 0200000a
.loc_020740C0:
	add      r5, r5, #1               ; 020740C0 015085e2
	cmp      r5, #4                   ; 020740C4 040055e3
	blt      .loc_02074090            ; 020740C8 f0ffffba
.loc_020740CC:
	mov      r0, r7                   ; 020740CC 0700a0e1
	bl       OsRestoreIrq             ; 020740D0 8c4cfeeb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020740D4 f087bde8
	.word    0x02169AB4          ; 020740D8


Sub_020740DC::
; General logic (not yet identified)
; arm at 0x020740DC, 0x40 bytes
; calls: Sub_0200EFAC, Sub_0200F054, Sub_0200F728
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 020740DC 30402de9
	sub      sp, sp, #0x1c            ; 020740E0 1cd04de2
	add      r5, sp, #0xc             ; 020740E4 0c508de2
	mov      r0, r5                   ; 020740E8 0500a0e1
	bl       Sub_0200EFAC             ; 020740EC ae6bfeeb
	add      r4, sp, #0               ; 020740F0 00408de2
	mov      r0, r4                   ; 020740F4 0400a0e1
	bl       Sub_0200F054             ; 020740F8 d56bfeeb
	mov      r0, r5                   ; 020740FC 0500a0e1
	mov      r1, r4                   ; 02074100 0410a0e1
	bl       Sub_0200F728             ; 02074104 876dfeeb
	ldr      r1, [pc, #8]             ; 02074108 08109fe5
	add      r0, r0, r1               ; 0207410C 010080e0
	add      sp, sp, #0x1c            ; 02074110 1cd08de2
	pop      {r4, r5, pc}             ; 02074114 3080bde8
	.word    0x386D4380          ; 02074118


Thunk_0207411C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207411C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02151864
	ldr      r0, [pc, #4]             ; 0207411C 04009fe5
	ldr      r0, [r0, #4]             ; 02074120 040090e5
	bx       lr                       ; 02074124 1eff2fe1
	.word    0x02151864          ; 02074128


Thunk_0207412C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0207412C, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02151864
	ldr      r1, [pc, #4]             ; 0207412C 04109fe5
	str      r0, [r1, #4]             ; 02074130 040081e5
	bx       lr                       ; 02074134 1eff2fe1
	.word    0x02151864          ; 02074138


Sub_0207413C::
; General logic (not yet identified)
; arm at 0x0207413C, 0x48 bytes
; calls: Thunk_0200592C, Sub_02005884
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0207413C 70402de9
	; ptr 0x02151864
	ldr      r4, [pc, #0x34]          ; 02074140 34409fe5
	ldr      r0, [r4, #4]             ; 02074144 040094e5
	cmp      r0, #0x20                ; 02074148 200050e3
	mvnhs    r0, #0                   ; 0207414C 0000e023
	pophs    {r4, r5, r6, pc}         ; 02074150 7080bd28
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x24]          ; 02074154 24009fe5
	ldr      r6, [r0, #4]             ; 02074158 046090e5
	mov      r0, r6                   ; 0207415C 0600a0e1
	bl       Thunk_0200592C           ; 02074160 f145feeb
	mov      r5, r0                   ; 02074164 0050a0e1
	ldr      r1, [r4, #4]             ; 02074168 041094e5
	mov      r0, r6                   ; 0207416C 0600a0e1
	bl       Sub_02005884             ; 02074170 c345feeb
	mov      r0, r5                   ; 02074174 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02074178 7080bde8
	.word    0x02151864          ; 0207417C
	.word    0x0215C1E0          ; 02074180


Sub_02074184::
; General logic (not yet identified)
; arm at 0x02074184, 0x24 bytes
; calls: Sub_02005884
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02074184 08402de9
	mov      r1, r0                   ; 02074188 0010a0e1
	cmp      r1, #0x20                ; 0207418C 200051e3
	pophs    {r3, pc}                 ; 02074190 0880bd28
	; ptr 0x0215C1E0
	ldr      r0, [pc, #8]             ; 02074194 08009fe5
	ldr      r0, [r0, #4]             ; 02074198 040090e5
	bl       Sub_02005884             ; 0207419C b845feeb
	pop      {r3, pc}                 ; 020741A0 0880bde8
	.word    0x0215C1E0          ; 020741A4


Sub_020741A8::
; Leaf function (calls nothing)
; arm at 0x020741A8, 0x28 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0215C1E0
	ldr      r2, [pc, #0x1c]          ; 020741A8 1c209fe5
	ldr      r2, [r2, #4]             ; 020741AC 042092e5
	ldr      r2, [r2, #0xa4]          ; 020741B0 a42092e5
	cmp      r2, #0                   ; 020741B4 000052e3
	ldrne    r2, [r2, #0xc]           ; 020741B8 0c209215
	cmpne    r2, #0                   ; 020741BC 00005213
	strne    r0, [r2, #0x814]         ; 020741C0 14088215
	strne    r1, [r2, #0x818]         ; 020741C4 18188215
	bx       lr                       ; 020741C8 1eff2fe1
	.word    0x0215C1E0          ; 020741CC


Sub_020741D0::
; Contains a loop
; arm at 0x020741D0, 0x4C bytes
; calls: Sub_0201EB5C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020741D0 f0412de9
	ldr      r6, [r0, #0x818]         ; 020741D4 186890e5
	mov      r8, r1                   ; 020741D8 0180a0e1
	cmp      r6, #0                   ; 020741DC 000056e3
	mov      r4, #0                   ; 020741E0 0040a0e3
	ble      .loc_02074214            ; 020741E4 0a0000da
	ldr      r5, [r0, #0x814]         ; 020741E8 145890e5
.loc_020741EC:
	ldr      r7, [r5, r4, lsl #2]     ; 020741EC 047195e7
	mov      r1, r8                   ; 020741F0 0810a0e1
	ldr      r0, [r7]                 ; 020741F4 000097e5
	bl       Sub_0201EB5C             ; 020741F8 57aafeeb
	cmp      r0, #0                   ; 020741FC 000050e3
	moveq    r0, r7                   ; 02074200 0700a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 02074204 f081bd08
	add      r4, r4, #1               ; 02074208 014084e2
	cmp      r4, r6                   ; 0207420C 060054e1
	blt      .loc_020741EC            ; 02074210 f5ffffba
.loc_02074214:
	mov      r0, #0                   ; 02074214 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02074218 f081bde8


Memcpy_0207421C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0207421C, 0x50 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r1, [r0]                 ; 0207421C 001090e5
	ldrb     r2, [r1]                 ; 02074220 0020d1e5
	add      r3, r1, #1               ; 02074224 013081e2
	tst      r2, #0x80                ; 02074228 800012e3
	beq      .loc_02074260            ; 0207422C 0b00000a
	ands     r1, r2, #0x7f            ; 02074230 7f1012e2
	sub      ip, r1, #1               ; 02074234 01c041e2
	mov      r2, #0                   ; 02074238 0020a0e3
	beq      .loc_02074260            ; 0207423C 0700000a
.loc_02074240:
	tst      r2, #0xff000000          ; 02074240 ff0412e3
	mvnne    r0, #0                   ; 02074244 0000e013
	bxne     lr                       ; 02074248 1eff2f11
	ldrb     r1, [r3], #1             ; 0207424C 0110d3e4
	cmp      ip, #0                   ; 02074250 00005ce3
	sub      ip, ip, #1               ; 02074254 01c04ce2
	add      r2, r1, r2, lsl #8       ; 02074258 022481e0
	bne      .loc_02074240            ; 0207425C f7ffff1a
.loc_02074260:
	str      r3, [r0]                 ; 02074260 003080e5
	mov      r0, r2                   ; 02074264 0200a0e1
	bx       lr                       ; 02074268 1eff2fe1


Memcpy_0207426C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0207426C, 0x6C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldrsb    r3, [r0]                 ; 0207426C d030d0e1
	mov      ip, r0                   ; 02074270 00c0a0e1
	cmp      r3, #0                   ; 02074274 000053e3
	beq      .loc_020742B4            ; 02074278 0d00000a
.loc_0207427C:
	ldrsb    r3, [r0, #1]!            ; 0207427C d130f0e1
	cmp      r3, #0                   ; 02074280 000053e3
	bne      .loc_0207427C            ; 02074284 fcffff1a
	sub      r3, r0, ip               ; 02074288 0c3040e0
	cmp      r3, #0xff                ; 0207428C ff0053e3
	bxge     lr                       ; 02074290 1eff2fa1
	mov      r3, #0x2c                ; 02074294 2c30a0e3
	strb     r3, [r0]                 ; 02074298 0030c0e5
	mov      r3, #0x20                ; 0207429C 2030a0e3
	strb     r3, [r0, #1]             ; 020742A0 0130c0e5
	add      r0, r0, #2               ; 020742A4 020080e2
	b        .loc_020742B4            ; 020742A8 010000ea
.loc_020742AC:
	ldrsb    r3, [r1], #1             ; 020742AC d130d1e0
	strb     r3, [r0], #1             ; 020742B0 0130c0e4
.loc_020742B4:
	cmp      r2, #0                   ; 020742B4 000052e3
	sub      r2, r2, #1               ; 020742B8 012042e2
	beq      .loc_020742CC            ; 020742BC 0200000a
	sub      r3, r0, ip               ; 020742C0 0c3040e0
	cmp      r3, #0xff                ; 020742C4 ff0053e3
	blt      .loc_020742AC            ; 020742C8 f7ffffba
.loc_020742CC:
	mov      r1, #0                   ; 020742CC 0010a0e3
	strb     r1, [r0]                 ; 020742D0 0010c0e5
	bx       lr                       ; 020742D4 1eff2fe1


Sub_020742D8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020742D8, 0x80 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020742D8 10402de9
	ldrb     ip, [r0, #1]             ; 020742DC 01c0d0e5
	ldrb     r3, [r0], #2             ; 020742E0 0230d0e4
	mov      r2, #0xa                 ; 020742E4 0a20a0e3
	cmp      r1, #0x17                ; 020742E8 170051e3
	mla      r1, r3, r2, ip           ; 020742EC 93c221e0
	sub      lr, r1, #0x210           ; 020742F0 21ee41e2
	bne      .loc_0207430C            ; 020742F4 0400001a
	cmp      lr, #0x32                ; 020742F8 32005ee3
	addlo    r4, lr, #0x7d0           ; 020742FC 7d4e8e32
	addhs    r1, lr, #0x36c           ; 02074300 db1f8e22
	addhs    r4, r1, #0x400           ; 02074304 014b8122
	b        .loc_02074324            ; 02074308 050000ea
.loc_0207430C:
	ldrb     ip, [r0, #1]             ; 0207430C 01c0d0e5
	ldrb     r3, [r0], #2             ; 02074310 0230d0e4
	mov      r1, #0x64                ; 02074314 6410a0e3
	mla      r2, r3, r2, ip           ; 02074318 93c222e0
	sub      r2, r2, #0x210           ; 0207431C 212e42e2
	mla      r4, lr, r1, r2           ; 02074320 9e2124e0
.loc_02074324:
	ldrb     ip, [r0, #1]             ; 02074324 01c0d0e5
	ldrb     r3, [r0]                 ; 02074328 0030d0e5
	mov      r1, #0xa                 ; 0207432C 0a10a0e3
	ldrb     r2, [r0, #3]             ; 02074330 0320d0e5
	ldrb     r0, [r0, #2]             ; 02074334 0200d0e5
	mla      ip, r3, r1, ip           ; 02074338 93c12ce0
	mla      r1, r0, r1, r2           ; 0207433C 902121e0
	sub      r0, ip, #0x210           ; 02074340 210e4ce2
	lsl      r0, r0, #8               ; 02074344 0004a0e1
	add      r2, r0, r4, lsl #16      ; 02074348 042880e0
	sub      r0, r1, #0x210           ; 0207434C 210e41e2
	add      r0, r2, r0               ; 02074350 000082e0
	pop      {r4, pc}                 ; 02074354 1080bde8


Sub_02074358::
; Contains a loop
; arm at 0x02074358, 0x4AC bytes
; calls: Memcpy_0207421C, MiCpuCopy8, Sub_02074358, Strlen, Strlen_0201C66C, Memcpy_0207426C, Sub_020742D8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02074358 f84f2de9
	sub      sp, sp, #8               ; 0207435C 08d04de2
	mov      fp, r1                   ; 02074360 01b0a0e1
	ldr      r4, [fp]                 ; 02074364 00409be5
	add      r5, sp, #4               ; 02074368 04508de2
	add      r1, r4, #1               ; 0207436C 011084e2
	mov      sb, r0                   ; 02074370 0090a0e1
	str      r1, [sp, #4]             ; 02074374 04108de5
	mov      r0, r5                   ; 02074378 0500a0e1
	mov      r7, r2                   ; 0207437C 0270a0e1
	mov      r6, r3                   ; 02074380 0360a0e1
	ldr      r8, [sp, #0x30]          ; 02074384 30809de5
	ldrb     sl, [r4]                 ; 02074388 00a0d4e5
	bl       Memcpy_0207421C          ; 0207438C a2ffffeb
	movs     r4, r0                   ; 02074390 0040b0e1
	bmi      .loc_020743A0            ; 02074394 0100004a
	cmp      r4, #0x7d0               ; 02074398 7d0e54e3
	ble      .loc_020743AC            ; 0207439C 020000da
.loc_020743A0:
	add      sp, sp, #8               ; 020743A0 08d08de2
	mov      r0, #1                   ; 020743A4 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020743A8 f88fbde8
.loc_020743AC:
	and      r1, sl, #0x1f            ; 020743AC 1f100ae2
	cmp      r1, #0x18                ; 020743B0 180051e3
	addls    pc, pc, r1, lsl #2       ; 020743B4 01f18f90
	b        .loc_02074788            ; 020743B8 f20000ea
.loc_020743BC:
	b        .loc_02074788            ; 020743BC f10000ea
.loc_020743C0:
	b        .loc_02074788            ; 020743C0 f00000ea
.loc_020743C4:
	b        .loc_02074420            ; 020743C4 150000ea
.loc_020743C8:
	b        .loc_02074504            ; 020743C8 4d0000ea
.loc_020743CC:
	b        .loc_02074788            ; 020743CC ed0000ea
.loc_020743D0:
	b        .loc_02074788            ; 020743D0 ec0000ea
.loc_020743D4:
	b        .loc_02074574            ; 020743D4 660000ea
.loc_020743D8:
	b        .loc_02074788            ; 020743D8 ea0000ea
.loc_020743DC:
	b        .loc_02074788            ; 020743DC e90000ea
.loc_020743E0:
	b        .loc_02074788            ; 020743E0 e80000ea
.loc_020743E4:
	b        .loc_02074788            ; 020743E4 e70000ea
.loc_020743E8:
	b        .loc_02074788            ; 020743E8 e60000ea
.loc_020743EC:
	b        .loc_02074600            ; 020743EC 830000ea
.loc_020743F0:
	b        .loc_02074788            ; 020743F0 e40000ea
.loc_020743F4:
	b        .loc_02074788            ; 020743F4 e30000ea
.loc_020743F8:
	b        .loc_02074788            ; 020743F8 e20000ea
.loc_020743FC:
	b        .loc_020746BC            ; 020743FC ae0000ea
.loc_02074400:
	b        .loc_0207473C            ; 02074400 cd0000ea
.loc_02074404:
	b        .loc_02074788            ; 02074404 df0000ea
.loc_02074408:
	b        .loc_02074600            ; 02074408 7c0000ea
.loc_0207440C:
	b        .loc_02074600            ; 0207440C 7b0000ea
.loc_02074410:
	b        .loc_02074788            ; 02074410 dc0000ea
.loc_02074414:
	b        .loc_02074600            ; 02074414 790000ea
.loc_02074418:
	b        .loc_02074670            ; 02074418 940000ea
.loc_0207441C:
	b        .loc_02074670            ; 0207441C 930000ea
.loc_02074420:
	ldrb     r0, [sb, #0x5ad]         ; 02074420 ad05d9e5
	cmp      r0, #0                   ; 02074424 000050e3
	beq      .loc_02074500            ; 02074428 3400000a
	cmp      r6, #0                   ; 0207442C 000056e3
	bne      .loc_02074498            ; 02074430 1800001a
	ldr      r0, [sp, #4]             ; 02074434 04009de5
	ldrb     r1, [r0]                 ; 02074438 0010d0e5
	cmp      r1, #0                   ; 0207443C 000051e3
	bne      .loc_0207445C            ; 02074440 0500001a
.loc_02074444:
	add      r0, r0, #1               ; 02074444 010080e2
	str      r0, [sp, #4]             ; 02074448 04008de5
	ldrb     r1, [r0]                 ; 0207444C 0010d0e5
	sub      r4, r4, #1               ; 02074450 014044e2
	cmp      r1, #0                   ; 02074454 000051e3
	beq      .loc_02074444            ; 02074458 f9ffff0a
.loc_0207445C:
	cmp      r8, #0                   ; 0207445C 000058e3
	beq      .loc_02074478            ; 02074460 0400000a
	cmp      r8, #2                   ; 02074464 020058e3
	streq    r4, [sb, #0x484]         ; 02074468 84448905
	ldreq    r0, [sp, #4]             ; 0207446C 04009d05
	streq    r0, [sb, #0x488]         ; 02074470 88048905
	b        .loc_02074500            ; 02074474 210000ea
.loc_02074478:
	cmp      r4, #0x100               ; 02074478 010c54e3
	bgt      .loc_02074500            ; 0207447C 1f0000ca
	add      r1, sb, #0x94            ; 02074480 941089e2
	mov      r2, r4                   ; 02074484 0420a0e1
	add      r1, r1, #0x400           ; 02074488 011b81e2
	bl       MiCpuCopy8               ; 0207448C 1b4ffeeb
	str      r4, [sb, #0x594]         ; 02074490 944589e5
	b        .loc_02074500            ; 02074494 190000ea
.loc_02074498:
	cmp      r6, #1                   ; 02074498 010056e3
	bne      .loc_02074500            ; 0207449C 1700001a
	ldr      r0, [sp, #4]             ; 020744A0 04009de5
	ldrb     r1, [r0]                 ; 020744A4 0010d0e5
	cmp      r1, #0                   ; 020744A8 000051e3
	bne      .loc_020744C8            ; 020744AC 0500001a
.loc_020744B0:
	add      r0, r0, #1               ; 020744B0 010080e2
	str      r0, [sp, #4]             ; 020744B4 04008de5
	ldrb     r1, [r0]                 ; 020744B8 0010d0e5
	sub      r4, r4, #1               ; 020744BC 014044e2
	cmp      r1, #0                   ; 020744C0 000051e3
	beq      .loc_020744B0            ; 020744C4 f9ffff0a
.loc_020744C8:
	cmp      r8, #0                   ; 020744C8 000058e3
	beq      .loc_020744E4            ; 020744CC 0400000a
	cmp      r8, #2                   ; 020744D0 020058e3
	streq    r4, [sb, #0x48c]         ; 020744D4 8c448905
	ldreq    r0, [sp, #4]             ; 020744D8 04009d05
	streq    r0, [sb, #0x490]         ; 020744DC 90048905
	b        .loc_02074500            ; 020744E0 060000ea
.loc_020744E4:
	cmp      r4, #8                   ; 020744E4 080054e3
	bgt      .loc_02074500            ; 020744E8 040000ca
	add      r1, sb, #0x198           ; 020744EC 661f89e2
	mov      r2, r4                   ; 020744F0 0420a0e1
	add      r1, r1, #0x400           ; 020744F4 011b81e2
	bl       MiCpuCopy8               ; 020744F8 004ffeeb
	str      r4, [sb, #0x5a0]         ; 020744FC a04589e5
.loc_02074500:
	b        .loc_020747E0            ; 02074500 b60000ea
.loc_02074504:
	cmp      r7, #1                   ; 02074504 010057e3
	mov      r5, #0                   ; 02074508 0050a0e3
	bne      .loc_02074528            ; 0207450C 0500001a
	cmp      r8, #2                   ; 02074510 020058e3
	ldrne    r1, [sp, #4]             ; 02074514 04109d15
	subne    r0, r4, #1               ; 02074518 01004412
	addne    r1, r1, #1               ; 0207451C 01108112
	strne    r1, [sb, #0x5a4]         ; 02074520 a4158915
	strne    r0, [sb, #0x5a8]         ; 02074524 a8058915
.loc_02074528:
	ldrb     r0, [sb, #0x5ad]         ; 02074528 ad05d9e5
	cmp      r0, #0                   ; 0207452C 000050e3
	beq      .loc_02074570            ; 02074530 0e00000a
	ldr      r0, [sp, #4]             ; 02074534 04009de5
	add      r1, sp, #4               ; 02074538 04108de2
	add      r0, r0, #1               ; 0207453C 010080e2
	str      r0, [sp, #4]             ; 02074540 04008de5
	mov      r0, sb                   ; 02074544 0900a0e1
	mov      r2, r7                   ; 02074548 0720a0e1
	mov      r3, r5                   ; 0207454C 0530a0e1
	str      r8, [sp]                 ; 02074550 00808de5
	bl       Sub_02074358             ; 02074554 7fffffeb
	cmp      r0, #0                   ; 02074558 000050e3
	addne    sp, sp, #8               ; 0207455C 08d08d12
	movne    r0, #1                   ; 02074560 0100a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02074564 f88fbd18
	strb     r5, [sb, #0x5ad]         ; 02074568 ad55c9e5
	b        .loc_020747EC            ; 0207456C 9e0000ea
.loc_02074570:
	b        .loc_020747E0            ; 02074570 9a0000ea
.loc_02074574:
	ldr      r6, [sp, #4]             ; 02074574 04609de5
	; ptr 0x0215186C
	ldr      sl, [pc, #0x280]         ; 02074578 80a29fe5
	mov      r5, #0                   ; 0207457C 0050a0e3
.loc_02074580:
	ldr      r7, [sl, r5, lsl #2]     ; 02074580 05719ae7
	mov      r0, r7                   ; 02074584 0700a0e1
	bl       Strlen                   ; 02074588 1aa9feeb
	mov      r2, r0                   ; 0207458C 0020a0e1
	mov      r0, r6                   ; 02074590 0600a0e1
	mov      r1, r7                   ; 02074594 0710a0e1
	bl       Strlen_0201C66C          ; 02074598 33a0feeb
	cmp      r0, #0                   ; 0207459C 000050e3
	bne      .loc_020745F0            ; 020745A0 1200001a
	cmp      r5, #5                   ; 020745A4 050055e3
	addls    pc, pc, r5, lsl #2       ; 020745A8 05f18f90
	b        .loc_020745FC            ; 020745AC 120000ea
.loc_020745B0:
	b        .loc_020745FC            ; 020745B0 110000ea
.loc_020745B4:
	b        .loc_020745C8            ; 020745B4 030000ea
.loc_020745B8:
	b        .loc_020745C8            ; 020745B8 020000ea
.loc_020745BC:
	b        .loc_020745D8            ; 020745BC 050000ea
.loc_020745C0:
	b        .loc_020745D8            ; 020745C0 040000ea
.loc_020745C4:
	b        .loc_020745E4            ; 020745C4 060000ea
.loc_020745C8:
	cmp      r8, #0                   ; 020745C8 000058e3
	streq    r5, [sb, #0x45c]         ; 020745CC 5c548905
	strb     r5, [sb, #0x5ad]         ; 020745D0 ad55c9e5
	b        .loc_020745FC            ; 020745D4 080000ea
.loc_020745D8:
	cmp      r8, #2                   ; 020745D8 020058e3
	strne    r5, [sb, #0x458]         ; 020745DC 58548915
	b        .loc_020745FC            ; 020745E0 050000ea
.loc_020745E4:
	cmp      r8, #2                   ; 020745E4 020058e3
	strbne   r5, [sb, #0x5ae]         ; 020745E8 ae55c915
	b        .loc_020745FC            ; 020745EC 020000ea
.loc_020745F0:
	add      r5, r5, #1               ; 020745F0 015085e2
	cmp      r5, #6                   ; 020745F4 060055e3
	blt      .loc_02074580            ; 020745F8 e0ffffba
.loc_020745FC:
	b        .loc_020747E0            ; 020745FC 770000ea
.loc_02074600:
	cmp      r8, #2                   ; 02074600 020058e3
	mov      r5, #0                   ; 02074604 0050a0e3
	beq      .loc_02074668            ; 02074608 1600000a
	ldrb     r0, [sb, #0x5ac]         ; 0207460C ac05d9e5
	cmp      r0, #0                   ; 02074610 000050e3
	beq      .loc_02074658            ; 02074614 0f00000a
	ldr      r1, [sp, #4]             ; 02074618 04109de5
	mov      r2, r4                   ; 0207461C 0420a0e1
	add      r0, sb, #0x6b0           ; 02074620 6b0e89e2
	bl       Memcpy_0207426C          ; 02074624 10ffffeb
	ldrb     r0, [sb, #0x5ae]         ; 02074628 ae05d9e5
	cmp      r0, #5                   ; 0207462C 050050e3
	bne      .loc_02074668            ; 02074630 0c00001a
	cmp      r4, #0x4f                ; 02074634 4f0054e3
	bgt      .loc_02074668            ; 02074638 0a0000ca
	ldr      r0, [sp, #4]             ; 0207463C 04009de5
	mov      r2, r4                   ; 02074640 0420a0e1
	add      r1, sb, #0x7b0           ; 02074644 7b1e89e2
	bl       MiCpuCopy8               ; 02074648 ac4efeeb
	add      r0, sb, r4               ; 0207464C 040089e0
	strb     r5, [r0, #0x7b0]         ; 02074650 b057c0e5
	b        .loc_02074668            ; 02074654 030000ea
.loc_02074658:
	ldr      r1, [sp, #4]             ; 02074658 04109de5
	mov      r2, r4                   ; 0207465C 0420a0e1
	add      r0, sb, #0x5b0           ; 02074660 5b0e89e2
	bl       Memcpy_0207426C          ; 02074664 00ffffeb
.loc_02074668:
	strb     r5, [sb, #0x5ae]         ; 02074668 ae55c9e5
	b        .loc_020747E0            ; 0207466C 5b0000ea
.loc_02074670:
	cmp      r8, #2                   ; 02074670 020058e3
	mov      r5, #1                   ; 02074674 0150a0e3
	mov      r7, #0                   ; 02074678 0070a0e3
	beq      .loc_020746A8            ; 0207467C 0900000a
	ldr      r0, [sp, #4]             ; 02074680 04009de5
	bl       Sub_020742D8             ; 02074684 13ffffeb
	cmp      r6, #0                   ; 02074688 000056e3
	ldr      r1, [sb, #0x80c]         ; 0207468C 0c1899e5
	bne      .loc_020746A0            ; 02074690 0200001a
	cmp      r1, r0                   ; 02074694 000051e1
	strbhs   r5, [sb, #0x5af]         ; 02074698 af55c925
	b        .loc_020746A8            ; 0207469C 010000ea
.loc_020746A0:
	cmp      r1, r0                   ; 020746A0 000051e1
	strbhi   r7, [sb, #0x5af]         ; 020746A4 af75c985
.loc_020746A8:
	ldr      r0, [sp, #4]             ; 020746A8 04009de5
	add      r0, r0, r4               ; 020746AC 040080e0
	str      r0, [sp, #4]             ; 020746B0 04008de5
	strb     r5, [sb, #0x5ac]         ; 020746B4 ac55c9e5
	b        .loc_020747EC            ; 020746B8 4b0000ea
.loc_020746BC:
	cmp      r7, #0                   ; 020746BC 000057e3
	cmpeq    r6, #0                   ; 020746C0 00005603
	bne      .loc_020746D4            ; 020746C4 0200001a
	cmp      r8, #2                   ; 020746C8 020058e3
	ldrne    r0, [sp, #4]             ; 020746CC 04009d15
	strne    r0, [sb, #0x460]         ; 020746D0 60048915
.loc_020746D4:
	ldr      r0, [sp, #4]             ; 020746D4 04009de5
	mov      r5, #0                   ; 020746D8 0050a0e3
	add      sl, r0, r4               ; 020746DC 04a080e0
	cmp      r0, sl                   ; 020746E0 0a0050e1
	bhs      .loc_02074724            ; 020746E4 0e00002a
	add      r4, sp, #4               ; 020746E8 04408de2
.loc_020746EC:
	mov      r0, sb                   ; 020746EC 0900a0e1
	mov      r1, r4                   ; 020746F0 0410a0e1
	mov      r3, r5                   ; 020746F4 0530a0e1
	add      r2, r7, #1               ; 020746F8 012087e2
	str      r8, [sp]                 ; 020746FC 00808de5
	bl       Sub_02074358             ; 02074700 14ffffeb
	cmp      r0, #0                   ; 02074704 000050e3
	add      r5, r5, #1               ; 02074708 015085e2
	addne    sp, sp, #8               ; 0207470C 08d08d12
	movne    r0, #1                   ; 02074710 0100a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02074714 f88fbd18
	ldr      r0, [sp, #4]             ; 02074718 04009de5
	cmp      r0, sl                   ; 0207471C 0a0050e1
	blo      .loc_020746EC            ; 02074720 f1ffff3a
.loc_02074724:
	cmp      r7, #1                   ; 02074724 010057e3
	cmpeq    r6, #0                   ; 02074728 00005603
	bne      .loc_020747EC            ; 0207472C 2e00001a
	cmp      r8, #2                   ; 02074730 020058e3
	strne    r0, [sb, #0x464]         ; 02074734 64048915
	b        .loc_020747EC            ; 02074738 2b0000ea
.loc_0207473C:
	ldr      r0, [sp, #4]             ; 0207473C 04009de5
	mov      r6, #0                   ; 02074740 0060a0e3
	add      r4, r0, r4               ; 02074744 044080e0
	cmp      r0, r4                   ; 02074748 040050e1
	bhs      .loc_020747EC            ; 0207474C 2600002a
.loc_02074750:
	mov      r0, sb                   ; 02074750 0900a0e1
	mov      r1, r5                   ; 02074754 0510a0e1
	mov      r3, r6                   ; 02074758 0630a0e1
	add      r2, r7, #1               ; 0207475C 012087e2
	str      r8, [sp]                 ; 02074760 00808de5
	bl       Sub_02074358             ; 02074764 fbfeffeb
	cmp      r0, #0                   ; 02074768 000050e3
	addne    sp, sp, #8               ; 0207476C 08d08d12
	movne    r0, #1                   ; 02074770 0100a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02074774 f88fbd18
	ldr      r0, [sp, #4]             ; 02074778 04009de5
	cmp      r0, r4                   ; 0207477C 040050e1
	blo      .loc_02074750            ; 02074780 f2ffff3a
	b        .loc_020747EC            ; 02074784 180000ea
.loc_02074788:
	cmp      sl, #0xa0                ; 02074788 a0005ae3
	mov      r5, #0                   ; 0207478C 0050a0e3
	bne      .loc_020747E0            ; 02074790 1200001a
	ldr      r0, [sp, #4]             ; 02074794 04009de5
	add      r6, r0, r4               ; 02074798 046080e0
	cmp      r0, r6                   ; 0207479C 060050e1
	bhs      .loc_020747EC            ; 020747A0 1100002a
	add      r4, sp, #4               ; 020747A4 04408de2
.loc_020747A8:
	mov      r0, sb                   ; 020747A8 0900a0e1
	mov      r1, r4                   ; 020747AC 0410a0e1
	mov      r3, r5                   ; 020747B0 0530a0e1
	add      r2, r7, #1               ; 020747B4 012087e2
	str      r8, [sp]                 ; 020747B8 00808de5
	bl       Sub_02074358             ; 020747BC e5feffeb
	cmp      r0, #0                   ; 020747C0 000050e3
	addne    sp, sp, #8               ; 020747C4 08d08d12
	movne    r0, #1                   ; 020747C8 0100a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020747CC f88fbd18
	ldr      r0, [sp, #4]             ; 020747D0 04009de5
	cmp      r0, r6                   ; 020747D4 060050e1
	blo      .loc_020747A8            ; 020747D8 f2ffff3a
	b        .loc_020747EC            ; 020747DC 020000ea
.loc_020747E0:
	ldr      r0, [sp, #4]             ; 020747E0 04009de5
	add      r0, r0, r4               ; 020747E4 040080e0
	str      r0, [sp, #4]             ; 020747E8 04008de5
.loc_020747EC:
	ldr      r1, [sp, #4]             ; 020747EC 04109de5
	mov      r0, #0                   ; 020747F0 0000a0e3
	str      r1, [fp]                 ; 020747F4 00108be5
	add      sp, sp, #8               ; 020747F8 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020747FC f88fbde8
	.word    0x0215186C          ; 02074800


Sub_02074804::
; Contains a loop
; arm at 0x02074804, 0x1A8 bytes
; calls: Sub_02078D64, Sub_0207413C, Sub_0207873C, Sub_02074184, Memcpy_02078DC0, Strlen_0201C66C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02074804 f8472de9
	sub      sp, sp, #4               ; 02074808 04d04de2
	mov      r8, r0                   ; 0207480C 0080a0e1
	ldr      r0, [r8, #0x5a4]         ; 02074810 a40598e5
	mov      r7, r1                   ; 02074814 0170a0e1
	cmp      r0, #0                   ; 02074818 000050e3
	ldrne    r0, [r8, #0x5a8]         ; 0207481C a8059815
	cmpne    r0, #0                   ; 02074820 00005013
	ldrne    r0, [r7, #0x10]          ; 02074824 10009715
	cmpne    r0, #0                   ; 02074828 00005013
	ldrne    r0, [r7, #0xc]           ; 0207482C 0c009715
	cmpne    r0, #0                   ; 02074830 00005013
	ldrne    r0, [r7, #8]             ; 02074834 08009715
	cmpne    r0, #0                   ; 02074838 00005013
	ldrne    r0, [r7, #4]             ; 0207483C 04009715
	cmpne    r0, #0                   ; 02074840 00005013
	addeq    sp, sp, #4               ; 02074844 04d08d02
	moveq    r0, #2                   ; 02074848 0200a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0207484C f887bd08
	lsl      r0, r0, #1               ; 02074850 8000a0e1
	ldr      r1, [pc, #0x148]         ; 02074854 48119fe5
	add      r0, r0, r0, lsr #31      ; 02074858 a00f80e0
	asr      r5, r0, #1               ; 0207485C c050a0e1
	ldr      r1, [r1]                 ; 02074860 001091e5
	lsl      r0, r5, #3               ; 02074864 8501a0e1
	blx      r1                       ; 02074868 31ff2fe1
	movs     r4, r0                   ; 0207486C 0040b0e1
	addeq    sp, sp, #4               ; 02074870 04d08d02
	moveq    r0, #2                   ; 02074874 0200a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02074878 f887bd08
	add      r6, r4, r5, lsl #1       ; 0207487C 856084e0
	add      sb, r6, r5, lsl #1       ; 02074880 859086e0
	ldr      r1, [r8, #0x5a4]         ; 02074884 a41598e5
	ldr      r2, [r8, #0x5a8]         ; 02074888 a82598e5
	mov      r0, r6                   ; 0207488C 0600a0e1
	mov      r3, r5                   ; 02074890 0530a0e1
	add      sl, sb, r5, lsl #1       ; 02074894 85a089e0
	bl       Sub_02078D64             ; 02074898 311100eb
	ldr      r1, [r7, #0x10]          ; 0207489C 101097e5
	ldr      r2, [r7, #0xc]           ; 020748A0 0c2097e5
	mov      r0, sb                   ; 020748A4 0900a0e1
	mov      r3, r5                   ; 020748A8 0530a0e1
	bl       Sub_02078D64             ; 020748AC 2c1100eb
	ldr      r1, [r7, #8]             ; 020748B0 081097e5
	ldr      r2, [r7, #4]             ; 020748B4 042097e5
	mov      r0, sl                   ; 020748B8 0a00a0e1
	mov      r3, r5                   ; 020748BC 0530a0e1
	bl       Sub_02078D64             ; 020748C0 271100eb
	bl       Sub_0207413C             ; 020748C4 1cfeffeb
	mov      r2, sb                   ; 020748C8 0920a0e1
	mov      sb, r0                   ; 020748CC 0090a0e1
	mov      r0, r4                   ; 020748D0 0400a0e1
	mov      r1, r6                   ; 020748D4 0610a0e1
	mov      r3, r5                   ; 020748D8 0530a0e1
	str      sl, [sp]                 ; 020748DC 00a08de5
	bl       Sub_0207873C             ; 020748E0 950f00eb
	mov      r0, sb                   ; 020748E4 0900a0e1
	bl       Sub_02074184             ; 020748E8 25feffeb
	ldr      r2, [r7, #4]             ; 020748EC 042097e5
	mov      r0, r6                   ; 020748F0 0600a0e1
	mov      r1, r4                   ; 020748F4 0410a0e1
	mov      r3, r5                   ; 020748F8 0530a0e1
	bl       Memcpy_02078DC0          ; 020748FC 2f1100eb
	ldrb     r0, [r4, r5, lsl #1]     ; 02074900 8500d4e7
	mov      r5, #0                   ; 02074904 0050a0e3
	cmp      r0, #0                   ; 02074908 000050e3
	ldrbeq   r0, [r6, #1]             ; 0207490C 0100d605
	cmpeq    r0, #1                   ; 02074910 01005003
	movne    r5, #2                   ; 02074914 0250a013
	bne      .loc_02074988            ; 02074918 1a00001a
	ldr      r3, [r7, #4]             ; 0207491C 043097e5
	mov      r2, #2                   ; 02074920 0220a0e3
	cmp      r3, #2                   ; 02074924 020053e3
	ble      .loc_02074944            ; 02074928 050000da
.loc_0207492C:
	ldrb     r0, [r6, r2]             ; 0207492C 0200d6e7
	cmp      r0, #0xff                ; 02074930 ff0050e3
	bne      .loc_02074944            ; 02074934 0200001a
	add      r2, r2, #1               ; 02074938 012082e2
	cmp      r2, r3                   ; 0207493C 030052e1
	blt      .loc_0207492C            ; 02074940 f9ffffba
.loc_02074944:
	add      r1, r2, #1               ; 02074944 011082e2
	cmp      r1, r3                   ; 02074948 030051e1
	bge      .loc_02074984            ; 0207494C 0c0000aa
	ldrb     r0, [r6, r2]             ; 02074950 0200d6e7
	cmp      r0, #0                   ; 02074954 000050e3
	ldrbeq   r0, [r6, r1]             ; 02074958 0100d607
	cmpeq    r0, #0x30                ; 0207495C 30005003
	bne      .loc_02074984            ; 02074960 0700001a
	ldr      r2, [r8, #0x47c]         ; 02074964 7c2498e5
	add      r0, r8, #0x68            ; 02074968 680088e2
	add      r1, r6, r3               ; 0207496C 031086e0
	add      r0, r0, #0x400           ; 02074970 010b80e2
	sub      r1, r1, r2               ; 02074974 021041e0
	bl       Strlen_0201C66C          ; 02074978 3b9ffeeb
	cmp      r0, #0                   ; 0207497C 000050e3
	beq      .loc_02074988            ; 02074980 0000000a
.loc_02074984:
	mov      r5, #2                   ; 02074984 0250a0e3
.loc_02074988:
	ldr      r1, [pc, #0x18]          ; 02074988 18109fe5
	mov      r0, r4                   ; 0207498C 0400a0e1
	ldr      r1, [r1]                 ; 02074990 001091e5
	blx      r1                       ; 02074994 31ff2fe1
	mov      r0, r5                   ; 02074998 0500a0e1
	add      sp, sp, #4               ; 0207499C 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020749A0 f887bde8
	.word    0x02164F9C          ; 020749A4
	.word    0x02164FCC          ; 020749A8


Sub_020749AC::
; Contains a loop
; arm at 0x020749AC, 0xDC bytes
; calls: Sub_02077490, Sub_020774D8, Sub_02077590, Sub_02077D3C, Sub_02077D90, Sub_02077E48, Sub_020741D0, Sub_02074804
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020749AC 38402de9
	mov      r5, r0                   ; 020749B0 0050a0e1
	ldrb     r0, [r5, #0x5af]         ; 020749B4 af05d5e5
	mov      r4, #0                   ; 020749B8 0040a0e3
	cmp      r0, #0                   ; 020749BC 000050e3
	ldr      r0, [r5, #0x45c]         ; 020749C0 5c0495e5
	moveq    r4, #0x8000              ; 020749C4 0249a003
	cmn      r0, #1                   ; 020749C8 010070e3
	orreq    r0, r4, #4               ; 020749CC 04008403
	popeq    {r3, r4, r5, pc}         ; 020749D0 3880bd08
	ldr      r0, [r5, #0x458]         ; 020749D4 580495e5
	cmp      r0, #3                   ; 020749D8 030050e3
	beq      .loc_020749EC            ; 020749DC 0200000a
	cmp      r0, #4                   ; 020749E0 040050e3
	beq      .loc_02074A24            ; 020749E4 0e00000a
	b        .loc_02074A58            ; 020749E8 1a0000ea
.loc_020749EC:
	add      r0, r5, #0x3fc           ; 020749EC ff0f85e2
	bl       Sub_02077490             ; 020749F0 a60a00eb
	ldr      r1, [r5, #0x460]         ; 020749F4 601495e5
	ldr      r2, [r5, #0x464]         ; 020749F8 642495e5
	add      r0, r5, #0x3fc           ; 020749FC ff0f85e2
	sub      r2, r2, r1               ; 02074A00 012042e0
	bl       Sub_020774D8             ; 02074A04 b30a00eb
	add      r1, r5, #0x68            ; 02074A08 681085e2
	add      r0, r5, #0x3fc           ; 02074A0C ff0f85e2
	add      r1, r1, #0x400           ; 02074A10 011b81e2
	bl       Sub_02077590             ; 02074A14 dd0a00eb
	mov      r0, #0x10                ; 02074A18 1000a0e3
.loc_02074A1C:
	str      r0, [r5, #0x47c]         ; 02074A1C 7c0485e5
	b        .loc_02074A60            ; 02074A20 0e0000ea
.loc_02074A24:
	add      r0, r5, #0x348           ; 02074A24 d20f85e2
	bl       Sub_02077D3C             ; 02074A28 c30c00eb
	ldr      r1, [r5, #0x460]         ; 02074A2C 601495e5
	ldr      r2, [r5, #0x464]         ; 02074A30 642495e5
	add      r0, r5, #0x348           ; 02074A34 d20f85e2
	sub      r2, r2, r1               ; 02074A38 012042e0
	bl       Sub_02077D90             ; 02074A3C d30c00eb
	add      r1, r5, #0x68            ; 02074A40 681085e2
	add      r0, r5, #0x348           ; 02074A44 d20f85e2
	add      r1, r1, #0x400           ; 02074A48 011b81e2
	bl       Sub_02077E48             ; 02074A4C fd0c00eb
	mov      r0, #0x14                ; 02074A50 1400a0e3
	b        .loc_02074A1C            ; 02074A54 f0ffffea
.loc_02074A58:
	orr      r0, r4, #3               ; 02074A58 030084e3
	pop      {r3, r4, r5, pc}         ; 02074A5C 3880bde8
.loc_02074A60:
	mov      r0, r5                   ; 02074A60 0500a0e1
	add      r1, r5, #0x5b0           ; 02074A64 5b1e85e2
	bl       Sub_020741D0             ; 02074A68 d8fdffeb
	movs     r1, r0                   ; 02074A6C 0010b0e1
	orreq    r0, r4, #1               ; 02074A70 01008403
	popeq    {r3, r4, r5, pc}         ; 02074A74 3880bd08
	mov      r0, r5                   ; 02074A78 0500a0e1
	bl       Sub_02074804             ; 02074A7C 60ffffeb
	orr      r0, r4, r0               ; 02074A80 000084e1
	pop      {r3, r4, r5, pc}         ; 02074A84 3880bde8


Strlen_02074A88::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02074A88, 0x28 bytes, class: strlen
; called from 1 known site(s)
	.arm
	mov      r2, r0                   ; 02074A88 0020a0e1
	b        .loc_02074A94            ; 02074A8C 000000ea
.loc_02074A90:
	add      r0, r0, #1               ; 02074A90 010080e2
.loc_02074A94:
	ldrsb    r1, [r0]                 ; 02074A94 d010d0e1
	cmp      r1, #0x2e                ; 02074A98 2e0051e3
	beq      .loc_02074AA8            ; 02074A9C 0100000a
	cmp      r1, #0                   ; 02074AA0 000051e3
	bne      .loc_02074A90            ; 02074AA4 f9ffff1a
.loc_02074AA8:
	sub      r0, r0, r2               ; 02074AA8 020040e0
	bx       lr                       ; 02074AAC 1eff2fe1


Sub_02074AB0::
; Contains a loop
; arm at 0x02074AB0, 0x68 bytes
; calls: Strlen_02074A88
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02074AB0 70402de9
	mov      r6, r0                   ; 02074AB4 0060a0e1
	mov      r5, r1                   ; 02074AB8 0150a0e1
	b        .loc_02074ACC            ; 02074ABC 020000ea
.loc_02074AC0:
	cmp      r1, #0                   ; 02074AC0 000051e3
	moveq    r0, #0                   ; 02074AC4 0000a003
	popeq    {r4, r5, r6, pc}         ; 02074AC8 7080bd08
.loc_02074ACC:
	ldrsb    r0, [r5], #1             ; 02074ACC d100d5e0
	ldrsb    r1, [r6], #1             ; 02074AD0 d110d6e0
	cmp      r1, r0                   ; 02074AD4 000051e1
	beq      .loc_02074AC0            ; 02074AD8 f8ffff0a
	cmp      r0, #0x2a                ; 02074ADC 2a0050e3
	movne    r0, #1                   ; 02074AE0 0100a013
	popne    {r4, r5, r6, pc}         ; 02074AE4 7080bd18
	sub      r6, r6, #1               ; 02074AE8 016046e2
	mov      r0, r6                   ; 02074AEC 0600a0e1
	bl       Strlen_02074A88          ; 02074AF0 e4ffffeb
	mov      r4, r0                   ; 02074AF4 0040a0e1
	mov      r0, r5                   ; 02074AF8 0500a0e1
	bl       Strlen_02074A88          ; 02074AFC e1ffffeb
	cmp      r0, r4                   ; 02074B00 040050e1
	movgt    r0, #1                   ; 02074B04 0100a0c3
	popgt    {r4, r5, r6, pc}         ; 02074B08 7080bdc8
	sub      r0, r4, r0               ; 02074B0C 000044e0
	add      r6, r6, r0               ; 02074B10 006086e0
	b        .loc_02074ACC            ; 02074B14 ecffffea


Sub_02074B18::
; General logic (not yet identified)
; arm at 0x02074B18, 0x4 bytes
; called from 0 known site(s)
	.arm
	pop      {r4, r5, r6, pc}         ; 02074B18 7080bde8


Sub_02074B1C::
; General logic (not yet identified)
; arm at 0x02074B1C, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02074B1C 0f002de9


Sub_02074B20::
; Contains a loop
; arm at 0x02074B20, 0x21C bytes
; calls: Sub_0200EFAC, Sub_02074358, Sub_020749AC, Sub_02074AB0, Sub_02074804
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02074B20 f84f2de9
	sub      sp, sp, #0x18            ; 02074B24 18d04de2
	ldr      r4, [sp, #0x44]          ; 02074B28 44409de5
	mov      sl, r0                   ; 02074B2C 00a0a0e1
	ldrb     r3, [r4, #2]             ; 02074B30 0230d4e5
	ldrb     r2, [r4]                 ; 02074B34 0020d4e5
	ldrb     r1, [r4, #1]             ; 02074B38 0110d4e5
	add      r0, r4, #3               ; 02074B3C 030084e2
	mvn      r5, #0                   ; 02074B40 0050e0e3
	str      r0, [sp, #0x44]          ; 02074B44 44008de5
	add      r1, r1, r2, lsl #8       ; 02074B48 021481e0
	add      r0, sp, #8               ; 02074B4C 08008de2
	str      r5, [sl, #0x45c]         ; 02074B50 5c548ae5
	add      r8, r3, r1, lsl #8       ; 02074B54 018483e0
	bl       Sub_0200EFAC             ; 02074B58 1369feeb
	mov      r6, #0                   ; 02074B5C 0060a0e3
	ldr      r1, [sp, #8]             ; 02074B60 08109de5
	ldr      r0, [sp, #0xc]           ; 02074B64 0c009de5
	ldr      r2, [sp, #0x10]          ; 02074B68 10209de5
	add      r1, r1, #0x7d0           ; 02074B6C 7d1e81e2
	lsl      r0, r0, #8               ; 02074B70 0004a0e1
	add      r0, r0, r1, lsl #16      ; 02074B74 010880e0
	add      r0, r2, r0               ; 02074B78 000082e0
	mov      sb, r6                   ; 02074B7C 0690a0e1
	str      r0, [sl, #0x80c]         ; 02074B80 0c088ae5
	strb     r6, [sl, #0x6b0]         ; 02074B84 b066cae5
	str      r6, [sl, #0x5a0]         ; 02074B88 a0658ae5
	str      r6, [sl, #0x594]         ; 02074B8C 94658ae5
	mov      fp, #2                   ; 02074B90 02b0a0e3
	mov      r4, r6                   ; 02074B94 0640a0e1
.loc_02074B98:
	ldr      r1, [sp, #0x44]          ; 02074B98 44109de5
	mov      r0, sl                   ; 02074B9C 0a00a0e1
	ldrb     r2, [r1, #2]             ; 02074BA0 0220d1e5
	ldrb     ip, [r1]                 ; 02074BA4 00c0d1e5
	ldrb     r3, [r1, #1]             ; 02074BA8 0130d1e5
	add      r7, r1, #3               ; 02074BAC 037081e2
	add      r1, sp, #0x44            ; 02074BB0 44108de2
	str      r7, [sp, #0x44]          ; 02074BB4 44708de5
	add      r3, r3, ip, lsl #8       ; 02074BB8 0c3483e0
	add      r3, r2, r3, lsl #8       ; 02074BBC 033482e0
	add      r2, r3, #3               ; 02074BC0 032083e2
	sub      r8, r8, r2               ; 02074BC4 028048e0
	str      r5, [sl, #0x458]         ; 02074BC8 58548ae5
	strb     r4, [sl, #0x5ad]         ; 02074BCC ad45cae5
	strb     r4, [sl, #0x5ac]         ; 02074BD0 ac45cae5
	strb     r4, [sl, #0x5af]         ; 02074BD4 af45cae5
	strb     r4, [sl, #0x6b0]         ; 02074BD8 b046cae5
	strb     r4, [sl, #0x5b0]         ; 02074BDC b045cae5
	strb     r4, [sl, #0x7b0]         ; 02074BE0 b047cae5
	ldr      r7, [sp, #0x44]          ; 02074BE4 44709de5
	mov      r2, r4                   ; 02074BE8 0420a0e1
	str      r3, [sl, #0x808]         ; 02074BEC 08388ae5
	str      r7, [sl, #0x804]         ; 02074BF0 04788ae5
	mov      r3, r4                   ; 02074BF4 0430a0e1
	str      r6, [sp]                 ; 02074BF8 00608de5
	bl       Sub_02074358             ; 02074BFC d5fdffeb
	cmp      r0, #0                   ; 02074C00 000050e3
	bne      .loc_02074C20            ; 02074C04 0500001a
	ldr      r0, [sl, #0x594]         ; 02074C08 94059ae5
	cmp      r0, #0x33                ; 02074C0C 330050e3
	blo      .loc_02074C20            ; 02074C10 0200003a
	ldr      r0, [sl, #0x5a0]         ; 02074C14 a0059ae5
	cmp      r0, #0                   ; 02074C18 000050e3
	bne      .loc_02074C38            ; 02074C1C 0500001a
.loc_02074C20:
	mov      r0, #9                   ; 02074C20 0900a0e3
	add      sp, sp, #0x18            ; 02074C24 18d08de2
	strb     r0, [sl, #0x455]         ; 02074C28 5504cae5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02074C2C f84fbde8
	add      sp, sp, #0x10            ; 02074C30 10d08de2
	bx       lr                       ; 02074C34 1eff2fe1
.loc_02074C38:
	mov      r0, sl                   ; 02074C38 0a00a0e1
	bl       Sub_020749AC             ; 02074C3C 5affffeb
	mov      r7, r0                   ; 02074C40 0070a0e1
	cmp      sb, #0                   ; 02074C44 000059e3
	bne      .loc_02074C68            ; 02074C48 0600001a
	ldr      r0, [sl, #0x800]         ; 02074C4C 00089ae5
	cmp      r0, #0                   ; 02074C50 000050e3
	beq      .loc_02074C68            ; 02074C54 0300000a
	add      r1, sl, #0x7b0           ; 02074C58 7b1e8ae2
	bl       Sub_02074AB0             ; 02074C5C 93ffffeb
	cmp      r0, #0                   ; 02074C60 000050e3
	orrne    r7, r7, #0x4000          ; 02074C64 01798713
.loc_02074C68:
	and      r6, r7, #0xff            ; 02074C68 ff6007e2
	cmp      r6, #1                   ; 02074C6C 010056e3
	bne      .loc_02074CD8            ; 02074C70 1800001a
	cmp      r8, #0                   ; 02074C74 000058e3
	beq      .loc_02074CD8            ; 02074C78 1600000a
	ldr      r1, [sp, #0x44]          ; 02074C7C 44109de5
	mov      r2, #0                   ; 02074C80 0020a0e3
	add      r1, r1, #3               ; 02074C84 031081e2
	str      r1, [sp, #4]             ; 02074C88 04108de5
	mov      r1, #0                   ; 02074C8C 0010a0e3
	strb     r1, [sl, #0x5ad]         ; 02074C90 ad15cae5
	mov      r0, sl                   ; 02074C94 0a00a0e1
	add      r1, sp, #4               ; 02074C98 04108de2
	mov      r3, r2                   ; 02074C9C 0230a0e1
	str      fp, [sp]                 ; 02074CA0 00b08de5
	bl       Sub_02074358             ; 02074CA4 abfdffeb
	cmp      r0, #0                   ; 02074CA8 000050e3
	movne    r0, #9                   ; 02074CAC 0900a013
	addne    sp, sp, #0x18            ; 02074CB0 18d08d12
	strbne   r0, [sl, #0x455]         ; 02074CB4 5504ca15
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02074CB8 f84fbd18
	addne    sp, sp, #0x10            ; 02074CBC 10d08d12
	bxne     lr                       ; 02074CC0 1eff2f11
	mov      r0, sl                   ; 02074CC4 0a00a0e1
	add      r1, sl, #0x480           ; 02074CC8 121d8ae2
	bl       Sub_02074804             ; 02074CCC ccfeffeb
	bic      r1, r7, #0xff            ; 02074CD0 ff10c7e3
	orr      r7, r1, r0               ; 02074CD4 007081e1
.loc_02074CD8:
	ldr      r3, [sl, #0x810]         ; 02074CD8 10389ae5
	cmp      r3, #0                   ; 02074CDC 000053e3
	beq      .loc_02074CF8            ; 02074CE0 0400000a
	mov      r0, r7                   ; 02074CE4 0700a0e1
	mov      r1, sl                   ; 02074CE8 0a10a0e1
	mov      r2, sb                   ; 02074CEC 0920a0e1
	blx      r3                       ; 02074CF0 33ff2fe1
	mov      r7, r0                   ; 02074CF4 0070a0e1
.loc_02074CF8:
	cmp      r6, #0                   ; 02074CF8 000056e3
	add      sb, sb, #1               ; 02074CFC 019089e2
	beq      .loc_02074D18            ; 02074D00 0400000a
	cmp      r7, #0                   ; 02074D04 000057e3
	bne      .loc_02074D18            ; 02074D08 0200001a
	cmp      r8, #0                   ; 02074D0C 000058e3
	movne    r6, #1                   ; 02074D10 0160a013
	bne      .loc_02074B98            ; 02074D14 9fffff1a
.loc_02074D18:
	cmp      r7, #0                   ; 02074D18 000057e3
	moveq    r0, #3                   ; 02074D1C 0300a003
	strbeq   r0, [sl, #0x455]         ; 02074D20 5504ca05
	movne    r0, #9                   ; 02074D24 0900a013
	strbne   r0, [sl, #0x455]         ; 02074D28 5504ca15
	add      sp, sp, #0x18            ; 02074D2C 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02074D30 f84fbde8
	add      sp, sp, #0x10            ; 02074D34 10d08de2
	bx       lr                       ; 02074D38 1eff2fe1


Sub_02074D3C::
; General logic (not yet identified)
; arm at 0x02074D3C, 0xCC bytes
; calls: MiCpuCopy8, Strlen_0201C66C, Sub_02074070
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02074D3C f0412de9
	mov      r7, #0x20                ; 02074D40 2070a0e3
	mov      r6, r0                   ; 02074D44 0060a0e1
	mov      r5, r1                   ; 02074D48 0150a0e1
	mov      r2, r7                   ; 02074D4C 0720a0e1
	add      r0, r5, #2               ; 02074D50 020085e2
	add      r1, r6, #0x54            ; 02074D54 541086e2
	bl       MiCpuCopy8               ; 02074D58 e84cfeeb
	ldrb     r8, [r6, #0x30]          ; 02074D5C 3080d6e5
	ldrb     r4, [r5, #0x22]          ; 02074D60 2240d5e5
	add      r5, r5, #0x23            ; 02074D64 235085e2
	cmp      r8, #0                   ; 02074D68 000058e3
	beq      .loc_02074D98            ; 02074D6C 0900000a
	cmp      r4, #0x20                ; 02074D70 200054e3
	bne      .loc_02074D98            ; 02074D74 0700001a
	mov      r1, r5                   ; 02074D78 0510a0e1
	mov      r2, r7                   ; 02074D7C 0720a0e1
	add      r0, r6, #0x74            ; 02074D80 740086e2
	bl       Strlen_0201C66C          ; 02074D84 389efeeb
	cmp      r0, #0                   ; 02074D88 000050e3
	moveq    r0, #1                   ; 02074D8C 0100a003
	strbeq   r0, [r6, #0x31]          ; 02074D90 3100c605
	beq      .loc_02074DD4            ; 02074D94 0e00000a
.loc_02074D98:
	cmp      r8, #0                   ; 02074D98 000058e3
	beq      .loc_02074DA8            ; 02074D9C 0100000a
	mov      r0, r6                   ; 02074DA0 0600a0e1
	bl       Sub_02074070             ; 02074DA4 b1fcffeb
.loc_02074DA8:
	cmp      r4, #0                   ; 02074DA8 000054e3
	moveq    r0, #0                   ; 02074DAC 0000a003
	beq      .loc_02074DC8            ; 02074DB0 0400000a
	mov      r0, r5                   ; 02074DB4 0500a0e1
	add      r1, r6, #0x74            ; 02074DB8 741086e2
	mov      r2, #0x20                ; 02074DBC 2020a0e3
	bl       MiCpuCopy8               ; 02074DC0 ce4cfeeb
	mov      r0, #1                   ; 02074DC4 0100a0e3
.loc_02074DC8:
	strb     r0, [r6, #0x30]          ; 02074DC8 3000c6e5
	mov      r0, #0                   ; 02074DCC 0000a0e3
	strb     r0, [r6, #0x31]          ; 02074DD0 3100c6e5
.loc_02074DD4:
	add      r0, r5, r4               ; 02074DD4 040085e0
	ldrb     r1, [r5, r4]             ; 02074DD8 0410d5e7
	ldrb     r0, [r0, #1]             ; 02074DDC 0100d0e5
	add      r0, r0, r1, lsl #8       ; 02074DE0 010480e0
	strh     r0, [r6, #0x32]          ; 02074DE4 b203c6e1
	ldrh     r0, [r6, #0x32]          ; 02074DE8 b203d6e1
	cmp      r0, #4                   ; 02074DEC 040050e3
	cmpne    r0, #5                   ; 02074DF0 05005013
	movne    r0, #9                   ; 02074DF4 0900a013
	strbne   r0, [r6, #0x455]         ; 02074DF8 5504c615
	moveq    r0, #2                   ; 02074DFC 0200a003
	strbeq   r0, [r6, #0x455]         ; 02074E00 5504c605
	pop      {r4, r5, r6, r7, r8, pc} ; 02074E04 f081bde8


Memcpy_02074E08::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02074E08, 0x4C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02074E08 10402de9
	cmp      r1, #0                   ; 02074E0C 000051e3
	mov      r4, #0                   ; 02074E10 0040a0e3
	ble      .loc_02074E4C            ; 02074E14 0c0000da
.loc_02074E18:
	ldrb     lr, [r0]                 ; 02074E18 00e0d0e5
	ldrb     ip, [r0, #1]             ; 02074E1C 01c0d0e5
	cmp      r2, #3                   ; 02074E20 030052e3
	add      lr, ip, lr, lsl #8       ; 02074E24 0ee48ce0
	ldrbeq   ip, [r0, #2]             ; 02074E28 02c0d005
	addeq    lr, ip, lr, lsl #8       ; 02074E2C 0ee48c00
	cmp      lr, r3                   ; 02074E30 03005ee1
	moveq    r0, #1                   ; 02074E34 0100a003
	popeq    {r4, pc}                 ; 02074E38 1080bd08
	add      r4, r4, #1               ; 02074E3C 014084e2
	cmp      r4, r1                   ; 02074E40 010054e1
	add      r0, r0, r2               ; 02074E44 020080e0
	blt      .loc_02074E18            ; 02074E48 f2ffffba
.loc_02074E4C:
	mov      r0, #0                   ; 02074E4C 0000a0e3
	pop      {r4, pc}                 ; 02074E50 1080bde8


Sub_02074E54::
; Contains a loop
; arm at 0x02074E54, 0x58 bytes
; calls: Memcpy_02074E08
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02074E54 f0412de9
	; ptr 0x02151864
	ldr      r4, [pc, #0x48]          ; 02074E58 48409fe5
	mov      r8, r0                   ; 02074E5C 0080a0e1
	mov      r7, r1                   ; 02074E60 0170a0e1
	mov      r6, r2                   ; 02074E64 0260a0e1
	mov      r5, #0                   ; 02074E68 0050a0e3
.loc_02074E6C:
	lsl      r0, r5, #1               ; 02074E6C 8500a0e1
	ldrh     r3, [r4, r0]             ; 02074E70 b03094e1
	mov      r0, r8                   ; 02074E74 0800a0e1
	mov      r1, r7                   ; 02074E78 0710a0e1
	mov      r2, r6                   ; 02074E7C 0620a0e1
	bl       Memcpy_02074E08          ; 02074E80 e0ffffeb
	cmp      r0, #0                   ; 02074E84 000050e3
	lslne    r0, r5, #1               ; 02074E88 8500a011
	ldrhne   r0, [r4, r0]             ; 02074E8C b0009411
	popne    {r4, r5, r6, r7, r8, pc} ; 02074E90 f081bd18
	add      r5, r5, #1               ; 02074E94 015085e2
	cmp      r5, #2                   ; 02074E98 020055e3
	blo      .loc_02074E6C            ; 02074E9C f2ffff3a
	mov      r0, #0                   ; 02074EA0 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02074EA4 f081bde8
	.word    0x02151864          ; 02074EA8


Sub_02074EAC::
; Leaf function (calls nothing)
; arm at 0x02074EAC, 0x10 bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #3                   ; 02074EAC 030050e3
	moveq    r0, #1                   ; 02074EB0 0100a003
	movne    r0, #0                   ; 02074EB4 0000a013
	bx       lr                       ; 02074EB8 1eff2fe1


Sub_02074EBC::
; Uses multiply instructions
; arm at 0x02074EBC, 0xC4 bytes
; calls: Sub_02074EAC, Sub_02074E54, MiCpuFill8, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02074EBC f8402de9
	mov      r6, r1                   ; 02074EC0 0160a0e1
	mov      r7, r0                   ; 02074EC4 0070a0e1
	ldrb     r0, [r6]                 ; 02074EC8 0000d6e5
	ldrb     r1, [r6, #1]             ; 02074ECC 0110d6e5
	bl       Sub_02074EAC             ; 02074ED0 f5ffffeb
	cmp      r0, #0                   ; 02074ED4 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02074ED8 f880bd08
	ldrb     r2, [r6, #2]             ; 02074EDC 0220d6e5
	ldrb     r1, [r6, #3]             ; 02074EE0 0310d6e5
	ldr      r3, [pc, #0x90]          ; 02074EE4 90309fe5
	add      r0, r6, #8               ; 02074EE8 080086e2
	add      r4, r1, r2, lsl #8       ; 02074EEC 024481e0
	smull    r2, r1, r3, r4           ; 02074EF0 9324c1e0
	add      r1, r1, r4, lsr #31      ; 02074EF4 a41f81e0
	mov      r2, #3                   ; 02074EF8 0320a0e3
	bl       Sub_02074E54             ; 02074EFC d4ffffeb
	lsl      r0, r0, #0x10            ; 02074F00 0008a0e1
	lsrs     r0, r0, #0x10            ; 02074F04 2008b0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02074F08 f880bd08
	strh     r0, [r7, #0x32]          ; 02074F0C b203c7e1
	ldrb     r5, [r6, #4]             ; 02074F10 0450d6e5
	ldrb     r3, [r6, #5]             ; 02074F14 0530d6e5
	ldrb     r2, [r6, #6]             ; 02074F18 0620d6e5
	ldrb     r0, [r6, #7]             ; 02074F1C 0700d6e5
	mov      r1, #0                   ; 02074F20 0010a0e3
	add      r3, r3, r5, lsl #8       ; 02074F24 053483e0
	add      r5, r0, r2, lsl #8       ; 02074F28 025480e0
	add      r0, r4, #8               ; 02074F2C 080084e2
	strb     r1, [r7, #0x30]          ; 02074F30 3010c7e5
	cmp      r5, #0x20                ; 02074F34 200055e3
	add      r4, r0, r3               ; 02074F38 034080e0
	blt      .loc_02074F50            ; 02074F3C 030000ba
	add      r0, r6, r4               ; 02074F40 040086e0
	add      r1, r7, #0x34            ; 02074F44 341087e2
	mov      r2, #0x20                ; 02074F48 2020a0e3
	b        .loc_02074F6C            ; 02074F4C 060000ea
.loc_02074F50:
	add      r0, r7, #0x34            ; 02074F50 340087e2
	rsb      r2, r5, #0x20            ; 02074F54 202065e2
	bl       MiCpuFill8               ; 02074F58 0a4cfeeb
	add      r1, r7, #0x54            ; 02074F5C 541087e2
	mov      r2, r5                   ; 02074F60 0520a0e1
	add      r0, r6, r4               ; 02074F64 040086e0
	sub      r1, r1, r5               ; 02074F68 051041e0
.loc_02074F6C:
	bl       MiCpuCopy8               ; 02074F6C 634cfeeb
	mov      r0, #1                   ; 02074F70 0100a0e3
	strb     r0, [r7, #0x455]         ; 02074F74 5504c7e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02074F78 f880bde8
	.word    0x55555556          ; 02074F7C


Sub_02074F80::
; General logic (not yet identified)
; arm at 0x02074F80, 0xA0 bytes
; calls: Sub_02074EAC, MiCpuCopy8, Sub_02073E44, Sub_02074E54
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02074F80 f8402de9
	mov      r7, r1                   ; 02074F84 0170a0e1
	mov      r4, r0                   ; 02074F88 0040a0e1
	ldrb     r0, [r7]                 ; 02074F8C 0000d7e5
	ldrb     r1, [r7, #1]             ; 02074F90 0110d7e5
	bl       Sub_02074EAC             ; 02074F94 c4ffffeb
	cmp      r0, #0                   ; 02074F98 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02074F9C f880bd08
	mov      r5, #0x20                ; 02074FA0 2050a0e3
	mov      r2, r5                   ; 02074FA4 0520a0e1
	add      r0, r7, #2               ; 02074FA8 020087e2
	add      r1, r4, #0x34            ; 02074FAC 341084e2
	bl       MiCpuCopy8               ; 02074FB0 524cfeeb
	ldrb     r6, [r7, #0x22]          ; 02074FB4 2260d7e5
	add      r7, r7, #0x23            ; 02074FB8 237087e2
	cmp      r6, #0x20                ; 02074FBC 200056e3
	movne    r0, #0                   ; 02074FC0 0000a013
	strbne   r0, [r4, #0x30]          ; 02074FC4 3000c415
	bne      .loc_02074FE4            ; 02074FC8 0500001a
	mov      r0, r7                   ; 02074FCC 0700a0e1
	mov      r2, r5                   ; 02074FD0 0520a0e1
	add      r1, r4, #0x74            ; 02074FD4 741084e2
	bl       MiCpuCopy8               ; 02074FD8 484cfeeb
	mov      r0, r4                   ; 02074FDC 0400a0e1
	bl       Sub_02073E44             ; 02074FE0 97fbffeb
.loc_02074FE4:
	add      r0, r7, r6               ; 02074FE4 060087e0
	ldrb     r1, [r0, #1]             ; 02074FE8 0110d0e5
	ldrb     r3, [r7, r6]             ; 02074FEC 0630d7e7
	add      r0, r0, #2               ; 02074FF0 020080e2
	mov      r2, #2                   ; 02074FF4 0220a0e3
	add      r1, r1, r3, lsl #8       ; 02074FF8 031481e0
	add      r1, r1, r1, lsr #31      ; 02074FFC a11f81e0
	asr      r1, r1, #1               ; 02075000 c110a0e1
	bl       Sub_02074E54             ; 02075004 92ffffeb
	lsl      r0, r0, #0x10            ; 02075008 0008a0e1
	lsrs     r0, r0, #0x10            ; 0207500C 2008b0e1
	strh     r0, [r4, #0x32]          ; 02075010 b203c4e1
	movne    r0, #1                   ; 02075014 0100a013
	strbne   r0, [r4, #0x455]         ; 02075018 5504c415
	pop      {r3, r4, r5, r6, r7, pc} ; 0207501C f880bde8


Sub_02075020::
; Uses multiply instructions
; arm at 0x02075020, 0x240 bytes
; calls: Sub_02078D64, Sub_0207413C, Sub_02078B48, Sub_02074184, Sub_02078158, Sub_020782D0, Sub_0207801C, Sub_02077FEC ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02075020 f84f2de9
	sub      sp, sp, #0x18            ; 02075024 18d04de2
	movs     sl, r2                   ; 02075028 02a0b0e1
	str      r0, [sp, #8]             ; 0207502C 08008de5
	ldrne    r0, [sl]                 ; 02075030 00009a15
	mov      fp, r1                   ; 02075034 01b0a0e1
	cmpne    r0, #0                   ; 02075038 00005013
	addeq    sp, sp, #0x18            ; 0207503C 18d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02075040 f88fbd08
	lsl      r0, r0, #1               ; 02075044 8000a0e1
	add      r0, r0, r0, lsr #31      ; 02075048 a00f80e0
	asr      r0, r0, #1               ; 0207504C c000a0e1
	add      r4, r0, #1               ; 02075050 014080e2
	mov      r0, #0x14                ; 02075054 1400a0e3
	mul      r0, r4, r0               ; 02075058 940000e0
	ldr      r1, [pc, #0x1f4]         ; 0207505C f4119fe5
	ldr      r1, [r1]                 ; 02075060 001091e5
	blx      r1                       ; 02075064 31ff2fe1
	movs     r5, r0                   ; 02075068 0050b0e1
	addeq    sp, sp, #0x18            ; 0207506C 18d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02075070 f88fbd08
	add      r6, r5, r4, lsl #1       ; 02075074 846085e0
	add      r7, r6, r4, lsl #1       ; 02075078 847086e0
	add      r1, r7, r4, lsl #1       ; 0207507C 841087e0
	str      r1, [sp, #0x10]          ; 02075080 10108de5
	add      r1, r1, r4, lsl #1       ; 02075084 841081e0
	add      r8, r1, r4, lsl #1       ; 02075088 848081e0
	str      r1, [sp, #0xc]           ; 0207508C 0c108de5
	ldr      r2, [sl]                 ; 02075090 00209ae5
	add      sb, r8, r4, lsl #1       ; 02075094 849088e0
	mov      r1, fp                   ; 02075098 0b10a0e1
	mov      r3, r4                   ; 0207509C 0430a0e1
	add      fp, sb, r4, lsl #1       ; 020750A0 84b089e0
	bl       Sub_02078D64             ; 020750A4 2e0f00eb
	ldr      r1, [sl, #0x1c]          ; 020750A8 1c109ae5
	ldr      r2, [sl, #0x18]          ; 020750AC 18209ae5
	mov      r0, r6                   ; 020750B0 0600a0e1
	mov      r3, r4                   ; 020750B4 0430a0e1
	bl       Sub_02078D64             ; 020750B8 290f00eb
	ldr      r1, [sl, #0xc]           ; 020750BC 0c109ae5
	ldr      r2, [sl, #8]             ; 020750C0 08209ae5
	mov      r0, r8                   ; 020750C4 0800a0e1
	mov      r3, r4                   ; 020750C8 0430a0e1
	bl       Sub_02078D64             ; 020750CC 240f00eb
	bl       Sub_0207413C             ; 020750D0 19fcffeb
	str      r0, [sp, #0x14]          ; 020750D4 14008de5
	ldr      r0, [sp, #0x10]          ; 020750D8 10009de5
	str      r8, [sp]                 ; 020750DC 00808de5
	mov      r1, r5                   ; 020750E0 0510a0e1
	mov      r2, r6                   ; 020750E4 0620a0e1
	mov      r3, r4                   ; 020750E8 0430a0e1
	bl       Sub_02078B48             ; 020750EC 950e00eb
	ldr      r1, [sl, #0x24]          ; 020750F0 24109ae5
	ldr      r2, [sl, #0x20]          ; 020750F4 20209ae5
	mov      r0, r6                   ; 020750F8 0600a0e1
	mov      r3, r4                   ; 020750FC 0430a0e1
	bl       Sub_02078D64             ; 02075100 170f00eb
	ldr      r1, [sl, #0x14]          ; 02075104 14109ae5
	ldr      r2, [sl, #0x10]          ; 02075108 10209ae5
	mov      r0, r8                   ; 0207510C 0800a0e1
	mov      r3, r4                   ; 02075110 0430a0e1
	bl       Sub_02078D64             ; 02075114 120f00eb
	ldr      r0, [sp, #0xc]           ; 02075118 0c009de5
	mov      r1, r5                   ; 0207511C 0510a0e1
	mov      r2, r6                   ; 02075120 0620a0e1
	mov      r3, r4                   ; 02075124 0430a0e1
	str      r8, [sp]                 ; 02075128 00808de5
	bl       Sub_02078B48             ; 0207512C 850e00eb
	ldr      r0, [sp, #0x14]          ; 02075130 14009de5
	bl       Sub_02074184             ; 02075134 12fcffeb
	ldr      r1, [sp, #0x10]          ; 02075138 10109de5
	ldr      r2, [sp, #0xc]           ; 0207513C 0c209de5
	mov      r0, r5                   ; 02075140 0500a0e1
	mov      r3, r4                   ; 02075144 0430a0e1
	bl       Sub_02078158             ; 02075148 020c00eb
	ldr      r1, [sl, #0x2c]          ; 0207514C 2c109ae5
	ldr      r2, [sl, #0x28]          ; 02075150 28209ae5
	mov      r0, r6                   ; 02075154 0600a0e1
	mov      r3, r4                   ; 02075158 0430a0e1
	bl       Sub_02078D64             ; 0207515C 000f00eb
	mov      r0, r7                   ; 02075160 0700a0e1
	mov      r1, r5                   ; 02075164 0510a0e1
	mov      r2, r6                   ; 02075168 0620a0e1
	mov      r3, r4                   ; 0207516C 0430a0e1
	bl       Sub_020782D0             ; 02075170 560c00eb
	ldr      r1, [sl, #0x14]          ; 02075174 14109ae5
	ldr      r2, [sl, #0x10]          ; 02075178 10209ae5
	mov      r0, r6                   ; 0207517C 0600a0e1
	mov      r3, r4                   ; 02075180 0430a0e1
	bl       Sub_02078D64             ; 02075184 f60e00eb
	mov      r0, r5                   ; 02075188 0500a0e1
	mov      r1, r7                   ; 0207518C 0710a0e1
	mov      r2, r6                   ; 02075190 0620a0e1
	mov      r3, r4                   ; 02075194 0430a0e1
	bl       Sub_020782D0             ; 02075198 4c0c00eb
	ldr      r2, [sp, #0xc]           ; 0207519C 0c209de5
	mov      r0, r7                   ; 020751A0 0700a0e1
	mov      r1, r5                   ; 020751A4 0510a0e1
	mov      r3, r4                   ; 020751A8 0430a0e1
	bl       Sub_0207801C             ; 020751AC 9a0b00eb
	ldr      r1, [sl, #4]             ; 020751B0 04109ae5
	ldr      r2, [sl]                 ; 020751B4 00209ae5
	mov      r0, r6                   ; 020751B8 0600a0e1
	mov      r3, r4                   ; 020751BC 0430a0e1
	bl       Sub_02078D64             ; 020751C0 e70e00eb
	mov      r0, r7                   ; 020751C4 0700a0e1
	mov      r1, r4                   ; 020751C8 0410a0e1
	bl       Sub_02077FEC             ; 020751CC 860b00eb
	cmp      r0, #0                   ; 020751D0 000050e3
	bge      .loc_02075214            ; 020751D4 0e0000aa
	mov      r0, r7                   ; 020751D8 0700a0e1
	mov      r1, r4                   ; 020751DC 0410a0e1
	bl       Sub_02078118             ; 020751E0 cc0b00eb
	mov      r1, r7                   ; 020751E4 0710a0e1
	mov      r2, r6                   ; 020751E8 0620a0e1
	mov      r3, sb                   ; 020751EC 0930a0e1
	mov      r0, #0                   ; 020751F0 0000a0e3
	stm      sp, {r4, fp}             ; 020751F4 10088de8
	bl       Sub_02078570             ; 020751F8 dc0c00eb
	mov      r0, sb                   ; 020751FC 0900a0e1
	mov      r1, r6                   ; 02075200 0610a0e1
	mov      r2, sb                   ; 02075204 0920a0e1
	mov      r3, r4                   ; 02075208 0430a0e1
	bl       Sub_02078158             ; 0207520C d10b00eb
	b        .loc_0207522C            ; 02075210 050000ea
.loc_02075214:
	mov      r1, r7                   ; 02075214 0710a0e1
	mov      r2, r6                   ; 02075218 0620a0e1
	mov      r3, sb                   ; 0207521C 0930a0e1
	mov      r0, #0                   ; 02075220 0000a0e3
	stm      sp, {r4, fp}             ; 02075224 10088de8
	bl       Sub_02078570             ; 02075228 d00c00eb
.loc_0207522C:
	ldr      r0, [sp, #8]             ; 0207522C 08009de5
	mov      r1, sb                   ; 02075230 0910a0e1
	mov      r3, r4                   ; 02075234 0430a0e1
	mov      r2, #0x30                ; 02075238 3020a0e3
	bl       Memcpy_02078DC0          ; 0207523C df0e00eb
	ldr      r1, [pc, #0x14]          ; 02075240 14109fe5
	mov      r0, r5                   ; 02075244 0500a0e1
	ldr      r1, [r1]                 ; 02075248 001091e5
	blx      r1                       ; 0207524C 31ff2fe1
	add      sp, sp, #0x18            ; 02075250 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02075254 f88fbde8
	.word    0x02164F9C          ; 02075258
	.word    0x02164FCC          ; 0207525C


Sub_02075260::
; General logic (not yet identified)
; arm at 0x02075260, 0xA4 bytes
; calls: Sub_02077D3C, Strlen, Sub_02077D90, Sub_02077E48, Sub_02077490, Sub_020774D8, Sub_02077590
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02075260 f0402de9
	sub      sp, sp, #0x14            ; 02075264 14d04de2
	mov      r6, r2                   ; 02075268 0260a0e1
	mov      r7, r0                   ; 0207526C 0070a0e1
	mov      r4, r1                   ; 02075270 0140a0e1
	add      r0, r6, #0x348           ; 02075274 d20f86e2
	bl       Sub_02077D3C             ; 02075278 af0a00eb
	mov      r0, r4                   ; 0207527C 0400a0e1
	bl       Strlen                   ; 02075280 dca5feeb
	mov      r2, r0                   ; 02075284 0020a0e1
	mov      r1, r4                   ; 02075288 0410a0e1
	add      r0, r6, #0x348           ; 0207528C d20f86e2
	bl       Sub_02077D90             ; 02075290 be0a00eb
	mov      r5, #0x30                ; 02075294 3050a0e3
	add      r0, r6, #0x348           ; 02075298 d20f86e2
	mov      r1, r6                   ; 0207529C 0610a0e1
	mov      r2, r5                   ; 020752A0 0520a0e1
	bl       Sub_02077D90             ; 020752A4 b90a00eb
	add      r0, r6, #0x348           ; 020752A8 d20f86e2
	add      r1, r6, #0x34            ; 020752AC 341086e2
	mov      r2, #0x40                ; 020752B0 4020a0e3
	bl       Sub_02077D90             ; 020752B4 b50a00eb
	add      r4, sp, #0               ; 020752B8 00408de2
	add      r0, r6, #0x348           ; 020752BC d20f86e2
	mov      r1, r4                   ; 020752C0 0410a0e1
	bl       Sub_02077E48             ; 020752C4 df0a00eb
	add      r0, r6, #0x3fc           ; 020752C8 ff0f86e2
	bl       Sub_02077490             ; 020752CC 6f0800eb
	mov      r2, r5                   ; 020752D0 0520a0e1
	add      r0, r6, #0x3fc           ; 020752D4 ff0f86e2
	mov      r1, r6                   ; 020752D8 0610a0e1
	bl       Sub_020774D8             ; 020752DC 7d0800eb
	mov      r1, r4                   ; 020752E0 0410a0e1
	add      r0, r6, #0x3fc           ; 020752E4 ff0f86e2
	mov      r2, #0x14                ; 020752E8 1420a0e3
	bl       Sub_020774D8             ; 020752EC 790800eb
	add      r0, r6, #0x3fc           ; 020752F0 ff0f86e2
	mov      r1, r7                   ; 020752F4 0710a0e1
	bl       Sub_02077590             ; 020752F8 a40800eb
	add      sp, sp, #0x14            ; 020752FC 14d08de2
	pop      {r4, r5, r6, r7, pc}     ; 02075300 f080bde8


Sub_02075304::
; General logic (not yet identified)
; arm at 0x02075304, 0x64 bytes
; calls: Sub_02075260, MiCpuCopy8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02075304 38402de9
	sub      sp, sp, #0x30            ; 02075308 30d04de2
	mov      r5, r0                   ; 0207530C 0050a0e1
	add      r4, sp, #0               ; 02075310 00408de2
	; ptr 0x021518B0
	ldr      r1, [pc, #0x40]          ; 02075314 40109fe5
	mov      r0, r4                   ; 02075318 0400a0e1
	mov      r2, r5                   ; 0207531C 0520a0e1
	bl       Sub_02075260             ; 02075320 ceffffeb
	; ptr 0x021518B4
	ldr      r1, [pc, #0x34]          ; 02075324 34109fe5
	add      r0, sp, #0x10            ; 02075328 10008de2
	mov      r2, r5                   ; 0207532C 0520a0e1
	bl       Sub_02075260             ; 02075330 caffffeb
	; ptr 0x021518B8
	ldr      r1, [pc, #0x28]          ; 02075334 28109fe5
	add      r0, sp, #0x20            ; 02075338 20008de2
	mov      r2, r5                   ; 0207533C 0520a0e1
	bl       Sub_02075260             ; 02075340 c6ffffeb
	mov      r0, r4                   ; 02075344 0400a0e1
	mov      r1, r5                   ; 02075348 0510a0e1
	mov      r2, #0x30                ; 0207534C 3020a0e3
	bl       MiCpuCopy8               ; 02075350 6a4bfeeb
	add      sp, sp, #0x30            ; 02075354 30d08de2
	pop      {r3, r4, r5, pc}         ; 02075358 3880bde8
	.word    0x021518B0          ; 0207535C
	.word    0x021518B4          ; 02075360
	.word    0x021518B8          ; 02075364


Sub_02075368::
; Contains a loop
; arm at 0x02075368, 0x1B8 bytes
; calls: Sub_02077D3C, Sub_02077D90, Sub_02077E48, Sub_02077490, Sub_020774D8, Sub_02077590, Memcpy_02077EE0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02075368 f84f2de9
	sub      sp, sp, #0x20            ; 0207536C 20d04de2
	mov      sl, r0                   ; 02075370 00a0a0e1
	ldrh     r0, [sl, #0x32]          ; 02075374 b203dae1
	cmp      r0, #4                   ; 02075378 040050e3
	beq      .loc_0207539C            ; 0207537C 0600000a
	cmp      r0, #5                   ; 02075380 050050e3
	moveq    r0, #0x14                ; 02075384 1400a003
	streq    r0, [sp, #4]             ; 02075388 04008d05
	moveq    r0, #0x10                ; 0207538C 1000a003
	streq    r0, [sp]                 ; 02075390 00008d05
	moveq    r2, #0                   ; 02075394 0020a003
	b        .loc_020753AC            ; 02075398 030000ea
.loc_0207539C:
	mov      r0, #0x10                ; 0207539C 1000a0e3
	str      r0, [sp, #4]             ; 020753A0 04008de5
	str      r0, [sp]                 ; 020753A4 00008de5
	mov      r2, #0                   ; 020753A8 0020a0e3
.loc_020753AC:
	ldr      r1, [sp, #4]             ; 020753AC 04109de5
	ldr      r0, [sp]                 ; 020753B0 00009de5
	mov      r7, #0                   ; 020753B4 0070a0e3
	add      r0, r1, r0               ; 020753B8 000081e0
	add      r0, r2, r0               ; 020753BC 000082e0
	lsl      sb, r0, #1               ; 020753C0 8090a0e1
	cmp      sb, #0                   ; 020753C4 000059e3
	ble      .loc_02075490            ; 020753C8 300000da
	add      fp, sl, #0x74            ; 020753CC 74b08ae2
	add      r5, sp, #8               ; 020753D0 08508de2
	mov      r4, #1                   ; 020753D4 0140a0e3
.loc_020753D8:
	add      r0, sl, #0x348           ; 020753D8 d20f8ae2
	bl       Sub_02077D3C             ; 020753DC 560a00eb
	add      r0, r7, #0x41            ; 020753E0 410087e2
	add      r6, r7, #1               ; 020753E4 016087e2
	strb     r0, [sp, #8]             ; 020753E8 0800cde5
	cmp      r6, #0                   ; 020753EC 000056e3
	mov      r8, #0                   ; 020753F0 0080a0e3
	ble      .loc_02075414            ; 020753F4 060000da
.loc_020753F8:
	add      r0, sl, #0x348           ; 020753F8 d20f8ae2
	mov      r1, r5                   ; 020753FC 0510a0e1
	mov      r2, r4                   ; 02075400 0420a0e1
	bl       Sub_02077D90             ; 02075404 610a00eb
	add      r8, r8, #1               ; 02075408 018088e2
	cmp      r8, r6                   ; 0207540C 060058e1
	blt      .loc_020753F8            ; 02075410 f8ffffba
.loc_02075414:
	mov      r1, sl                   ; 02075414 0a10a0e1
	add      r0, sl, #0x348           ; 02075418 d20f8ae2
	mov      r2, #0x30                ; 0207541C 3020a0e3
	bl       Sub_02077D90             ; 02075420 5a0a00eb
	add      r0, sl, #0x348           ; 02075424 d20f8ae2
	add      r1, sl, #0x54            ; 02075428 54108ae2
	mov      r2, #0x20                ; 0207542C 2020a0e3
	bl       Sub_02077D90             ; 02075430 560a00eb
	add      r0, sl, #0x348           ; 02075434 d20f8ae2
	add      r1, sl, #0x34            ; 02075438 34108ae2
	mov      r2, #0x20                ; 0207543C 2020a0e3
	bl       Sub_02077D90             ; 02075440 520a00eb
	add      r0, sl, #0x348           ; 02075444 d20f8ae2
	add      r1, sp, #9               ; 02075448 09108de2
	bl       Sub_02077E48             ; 0207544C 7d0a00eb
	add      r0, sl, #0x3fc           ; 02075450 ff0f8ae2
	bl       Sub_02077490             ; 02075454 0d0800eb
	add      r0, sl, #0x3fc           ; 02075458 ff0f8ae2
	mov      r1, sl                   ; 0207545C 0a10a0e1
	mov      r2, #0x30                ; 02075460 3020a0e3
	bl       Sub_020774D8             ; 02075464 1b0800eb
	add      r0, sl, #0x3fc           ; 02075468 ff0f8ae2
	add      r1, sp, #9               ; 0207546C 09108de2
	mov      r2, #0x14                ; 02075470 1420a0e3
	bl       Sub_020774D8             ; 02075474 170800eb
	add      r0, sl, #0x3fc           ; 02075478 ff0f8ae2
	add      r1, fp, r7, lsl #4       ; 0207547C 07128be0
	bl       Sub_02077590             ; 02075480 420800eb
	add      r7, r7, #1               ; 02075484 017087e2
	cmp      sb, r7, lsl #4           ; 02075488 070259e1
	bgt      .loc_020753D8            ; 0207548C d1ffffca
.loc_02075490:
	ldrb     r0, [sl, #0x454]         ; 02075490 5404dae5
	add      r4, sl, #0x74            ; 02075494 74408ae2
	cmp      r0, #0                   ; 02075498 000050e3
	beq      .loc_020754CC            ; 0207549C 0a00000a
	ldr      r0, [sp, #4]             ; 020754A0 04009de5
	str      r4, [sl, #0x1d4]         ; 020754A4 d4418ae5
	add      r2, r4, r0               ; 020754A8 002084e0
	add      r3, r4, r0, lsl #1       ; 020754AC 803084e0
	add      r1, r2, r0               ; 020754B0 001082e0
	ldr      r0, [sp]                 ; 020754B4 00009de5
	str      r3, [sl, #0x1d8]         ; 020754B8 d8318ae5
	add      r0, r1, r0               ; 020754BC 000081e0
	str      r2, [sl, #0xbc]          ; 020754C0 bc208ae5
	str      r0, [sl, #0xc0]          ; 020754C4 c0008ae5
	b        .loc_020754F4            ; 020754C8 090000ea
.loc_020754CC:
	ldr      r0, [sp, #4]             ; 020754CC 04009de5
	str      r4, [sl, #0xbc]          ; 020754D0 bc408ae5
	add      r2, r4, r0               ; 020754D4 002084e0
	add      r3, r4, r0, lsl #1       ; 020754D8 803084e0
	add      r1, r2, r0               ; 020754DC 001082e0
	ldr      r0, [sp]                 ; 020754E0 00009de5
	str      r3, [sl, #0xc0]          ; 020754E4 c0308ae5
	add      r0, r1, r0               ; 020754E8 000081e0
	str      r2, [sl, #0x1d4]         ; 020754EC d4218ae5
	str      r0, [sl, #0x1d8]         ; 020754F0 d8018ae5
.loc_020754F4:
	mov      r4, #0x10                ; 020754F4 1040a0e3
	ldr      r1, [sl, #0x1d8]         ; 020754F8 d8119ae5
	mov      r2, r4                   ; 020754FC 0420a0e1
	add      r0, sl, #0x1e0           ; 02075500 1e0e8ae2
	bl       Memcpy_02077EE0          ; 02075504 750a00eb
	ldr      r1, [sl, #0xc0]          ; 02075508 c0109ae5
	mov      r2, r4                   ; 0207550C 0420a0e1
	add      r0, sl, #0xc8            ; 02075510 c8008ae2
	bl       Memcpy_02077EE0          ; 02075514 710a00eb
	add      sp, sp, #0x20            ; 02075518 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207551C f88fbde8


Timer_02075520::
; General logic (not yet identified)
; arm at 0x02075520, 0x3C bytes, class: timer
; calls: Sub_02075020, Sub_02075304, Timer_02073F80, Sub_02075368
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02075520 10402de9
	mov      r4, r0                   ; 02075524 0040a0e1
	ldr      r2, [r4, #0x81c]         ; 02075528 1c2894e5
	bl       Sub_02075020             ; 0207552C bbfeffeb
	mov      r0, r4                   ; 02075530 0400a0e1
	bl       Sub_02075304             ; 02075534 72ffffeb
	mov      r1, #0                   ; 02075538 0010a0e3
	mov      r0, r4                   ; 0207553C 0400a0e1
	mov      r2, r1                   ; 02075540 0120a0e1
	bl       Timer_02073F80           ; 02075544 8dfaffeb
	mov      r0, r4                   ; 02075548 0400a0e1
	bl       Sub_02075368             ; 0207554C 85ffffeb
	mov      r0, #5                   ; 02075550 0500a0e3
	strb     r0, [r4, #0x455]         ; 02075554 5504c4e5
	pop      {r4, pc}                 ; 02075558 1080bde8


Sub_0207555C::
; References strings: "SRVR" | "CLNT"
; arm at 0x0207555C, 0xDC bytes
; calls: Sub_020774D8, MiCpuFill8, Sub_02077590, Sub_02077490
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0207555C f8402de9
	sub      sp, sp, #0x30            ; 02075560 30d04de2
	mov      r7, r0                   ; 02075564 0070a0e1
	ldrb     r0, [r7, #0x454]         ; 02075568 5404d7e5
	mov      r6, r1                   ; 0207556C 0160a0e1
	teq      r0, r2                   ; 02075570 020030e1
	mov      r2, #4                   ; 02075574 0420a0e3
	beq      .loc_02075584            ; 02075578 0100000a
	; string "SRVR"
	ldr      r1, [pc, #0xac]          ; 0207557C ac109fe5
	b        .loc_02075588            ; 02075580 000000ea
.loc_02075584:
	; string "CLNT"
	ldr      r1, [pc, #0xa8]          ; 02075584 a8109fe5
.loc_02075588:
	add      r0, r7, #0x3a4           ; 02075588 e90f87e2
	bl       Sub_020774D8             ; 0207558C d10700eb
	mov      r5, #0x30                ; 02075590 3050a0e3
	mov      r1, r7                   ; 02075594 0710a0e1
	mov      r2, r5                   ; 02075598 0520a0e1
	add      r0, r7, #0x3a4           ; 0207559C e90f87e2
	bl       Sub_020774D8             ; 020755A0 cc0700eb
	add      r4, sp, #0               ; 020755A4 00408de2
	mov      r2, r5                   ; 020755A8 0520a0e1
	mov      r0, r4                   ; 020755AC 0400a0e1
	mov      r1, #0x36                ; 020755B0 3610a0e3
	bl       MiCpuFill8               ; 020755B4 734afeeb
	mov      r1, r4                   ; 020755B8 0410a0e1
	mov      r2, r5                   ; 020755BC 0520a0e1
	add      r0, r7, #0x3a4           ; 020755C0 e90f87e2
	bl       Sub_020774D8             ; 020755C4 c30700eb
	mov      r1, r6                   ; 020755C8 0610a0e1
	add      r0, r7, #0x3a4           ; 020755CC e90f87e2
	bl       Sub_02077590             ; 020755D0 ee0700eb
	add      r0, r7, #0x3a4           ; 020755D4 e90f87e2
	bl       Sub_02077490             ; 020755D8 ac0700eb
	add      r0, r7, #0x3a4           ; 020755DC e90f87e2
	mov      r1, r7                   ; 020755E0 0710a0e1
	mov      r2, r5                   ; 020755E4 0520a0e1
	bl       Sub_020774D8             ; 020755E8 ba0700eb
	mov      r0, r4                   ; 020755EC 0400a0e1
	mov      r1, #0x5c                ; 020755F0 5c10a0e3
	mov      r2, r5                   ; 020755F4 0520a0e1
	bl       MiCpuFill8               ; 020755F8 624afeeb
	mov      r1, r4                   ; 020755FC 0410a0e1
	mov      r2, r5                   ; 02075600 0520a0e1
	add      r0, r7, #0x3a4           ; 02075604 e90f87e2
	bl       Sub_020774D8             ; 02075608 b20700eb
	add      r0, r7, #0x3a4           ; 0207560C e90f87e2
	mov      r1, r6                   ; 02075610 0610a0e1
	mov      r2, #0x10                ; 02075614 1020a0e3
	bl       Sub_020774D8             ; 02075618 ae0700eb
	add      r0, r7, #0x3a4           ; 0207561C e90f87e2
	mov      r1, r6                   ; 02075620 0610a0e1
	bl       Sub_02077590             ; 02075624 d90700eb
	add      sp, sp, #0x30            ; 02075628 30d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0207562C f880bde8
	; ptr to string "SRVR"
	.word    0x021518BC          ; 02075630
	; ptr to string "CLNT"
	.word    0x021518C4          ; 02075634


Sub_02075638::
; References strings: "SRVR" | "CLNT"
; arm at 0x02075638, 0xE0 bytes
; calls: Sub_02077D90, MiCpuFill8, Sub_02077E48, Sub_02077D3C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02075638 f0412de9
	sub      sp, sp, #0x28            ; 0207563C 28d04de2
	mov      r8, r0                   ; 02075640 0080a0e1
	ldrb     r0, [r8, #0x454]         ; 02075644 5404d8e5
	mov      r7, r1                   ; 02075648 0170a0e1
	teq      r0, r2                   ; 0207564C 020030e1
	mov      r2, #4                   ; 02075650 0420a0e3
	beq      .loc_02075660            ; 02075654 0100000a
	; string "SRVR"
	ldr      r1, [pc, #0xb0]          ; 02075658 b0109fe5
	b        .loc_02075664            ; 0207565C 000000ea
.loc_02075660:
	; string "CLNT"
	ldr      r1, [pc, #0xac]          ; 02075660 ac109fe5
.loc_02075664:
	add      r0, r8, #0x2ec           ; 02075664 bb0f88e2
	bl       Sub_02077D90             ; 02075668 c80900eb
	mov      r6, #0x30                ; 0207566C 3060a0e3
	mov      r1, r8                   ; 02075670 0810a0e1
	mov      r2, r6                   ; 02075674 0620a0e1
	add      r0, r8, #0x2ec           ; 02075678 bb0f88e2
	bl       Sub_02077D90             ; 0207567C c30900eb
	add      r5, sp, #0               ; 02075680 00508de2
	mov      r4, #0x28                ; 02075684 2840a0e3
	mov      r0, r5                   ; 02075688 0500a0e1
	mov      r2, r4                   ; 0207568C 0420a0e1
	mov      r1, #0x36                ; 02075690 3610a0e3
	bl       MiCpuFill8               ; 02075694 3b4afeeb
	mov      r1, r5                   ; 02075698 0510a0e1
	mov      r2, r4                   ; 0207569C 0420a0e1
	add      r0, r8, #0x2ec           ; 020756A0 bb0f88e2
	bl       Sub_02077D90             ; 020756A4 b90900eb
	add      r0, r8, #0x2ec           ; 020756A8 bb0f88e2
	mov      r1, r7                   ; 020756AC 0710a0e1
	bl       Sub_02077E48             ; 020756B0 e40900eb
	add      r0, r8, #0x2ec           ; 020756B4 bb0f88e2
	bl       Sub_02077D3C             ; 020756B8 9f0900eb
	mov      r2, r6                   ; 020756BC 0620a0e1
	add      r0, r8, #0x2ec           ; 020756C0 bb0f88e2
	mov      r1, r8                   ; 020756C4 0810a0e1
	bl       Sub_02077D90             ; 020756C8 b00900eb
	mov      r0, r5                   ; 020756CC 0500a0e1
	mov      r1, #0x5c                ; 020756D0 5c10a0e3
	mov      r2, r4                   ; 020756D4 0420a0e1
	bl       MiCpuFill8               ; 020756D8 2a4afeeb
	mov      r1, r5                   ; 020756DC 0510a0e1
	mov      r2, r4                   ; 020756E0 0420a0e1
	add      r0, r8, #0x2ec           ; 020756E4 bb0f88e2
	bl       Sub_02077D90             ; 020756E8 a80900eb
	add      r0, r8, #0x2ec           ; 020756EC bb0f88e2
	mov      r1, r7                   ; 020756F0 0710a0e1
	mov      r2, #0x14                ; 020756F4 1420a0e3
	bl       Sub_02077D90             ; 020756F8 a40900eb
	add      r0, r8, #0x2ec           ; 020756FC bb0f88e2
	mov      r1, r7                   ; 02075700 0710a0e1
	bl       Sub_02077E48             ; 02075704 cf0900eb
	add      sp, sp, #0x28            ; 02075708 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0207570C f081bde8
	; ptr to string "SRVR"
	.word    0x021518BC          ; 02075710
	; ptr to string "CLNT"
	.word    0x021518C4          ; 02075714


Sub_02075718::
; General logic (not yet identified)
; arm at 0x02075718, 0xD0 bytes
; calls: MiCpuCopy8, Sub_0207555C, Strlen_0201C66C, Sub_02075638
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02075718 f8412de9
	sub      sp, sp, #0x14            ; 0207571C 14d04de2
	mov      r4, r0                   ; 02075720 0040a0e1
	mov      r5, #0x58                ; 02075724 5850a0e3
	mov      r8, r1                   ; 02075728 0180a0e1
	mov      r2, r5                   ; 0207572C 0520a0e1
	add      r0, r4, #0x3a4           ; 02075730 e90f84e2
	add      r1, r4, #0x3fc           ; 02075734 ff1f84e2
	bl       MiCpuCopy8               ; 02075738 704afeeb
	add      r7, sp, #0               ; 0207573C 00708de2
	mov      r6, #1                   ; 02075740 0160a0e3
	mov      r0, r4                   ; 02075744 0400a0e1
	mov      r1, r7                   ; 02075748 0710a0e1
	mov      r2, r6                   ; 0207574C 0620a0e1
	bl       Sub_0207555C             ; 02075750 81ffffeb
	mov      r2, r5                   ; 02075754 0520a0e1
	add      r0, r4, #0x3fc           ; 02075758 ff0f84e2
	add      r1, r4, #0x3a4           ; 0207575C e91f84e2
	bl       MiCpuCopy8               ; 02075760 664afeeb
	mov      r0, r8                   ; 02075764 0800a0e1
	mov      r1, r7                   ; 02075768 0710a0e1
	mov      r2, #0x10                ; 0207576C 1020a0e3
	bl       Strlen_0201C66C          ; 02075770 bd9bfeeb
	cmp      r0, #0                   ; 02075774 000050e3
	movne    r0, #9                   ; 02075778 0900a013
	addne    sp, sp, #0x14            ; 0207577C 14d08d12
	strbne   r0, [r4, #0x455]         ; 02075780 5504c415
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02075784 f881bd18
	mov      r5, #0x5c                ; 02075788 5c50a0e3
	mov      r2, r5                   ; 0207578C 0520a0e1
	add      r0, r4, #0x2ec           ; 02075790 bb0f84e2
	add      r1, r4, #0x348           ; 02075794 d21f84e2
	bl       MiCpuCopy8               ; 02075798 584afeeb
	mov      r0, r4                   ; 0207579C 0400a0e1
	mov      r1, r7                   ; 020757A0 0710a0e1
	mov      r2, r6                   ; 020757A4 0620a0e1
	bl       Sub_02075638             ; 020757A8 a2ffffeb
	mov      r2, r5                   ; 020757AC 0520a0e1
	add      r0, r4, #0x348           ; 020757B0 d20f84e2
	add      r1, r4, #0x2ec           ; 020757B4 bb1f84e2
	bl       MiCpuCopy8               ; 020757B8 504afeeb
	mov      r1, r7                   ; 020757BC 0710a0e1
	add      r0, r8, #0x10            ; 020757C0 100088e2
	mov      r2, #0x14                ; 020757C4 1420a0e3
	bl       Strlen_0201C66C          ; 020757C8 a79bfeeb
	cmp      r0, #0                   ; 020757CC 000050e3
	movne    r0, #9                   ; 020757D0 0900a013
	strbne   r0, [r4, #0x455]         ; 020757D4 5504c415
	moveq    r0, #6                   ; 020757D8 0600a003
	strbeq   r0, [r4, #0x455]         ; 020757DC 5504c405
	add      sp, sp, #0x14            ; 020757E0 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020757E4 f881bde8


Memcpy_020757E8::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020757E8, 0x24 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	mov      r2, #8                   ; 020757E8 0820a0e3
.loc_020757EC:
	ldrb     r1, [r0, #-1]!           ; 020757EC 011070e5
	add      r1, r1, #1               ; 020757F0 011081e2
	ands     r1, r1, #0xff            ; 020757F4 ff1011e2
	strb     r1, [r0]                 ; 020757F8 0010c0e5
	bxne     lr                       ; 020757FC 1eff2f11
	subs     r2, r2, #1               ; 02075800 012052e2
	bne      .loc_020757EC            ; 02075804 f8ffff1a
	bx       lr                       ; 02075808 1eff2fe1


Sub_0207580C::
; General logic (not yet identified)
; arm at 0x0207580C, 0x18 bytes
; calls: Memcpy_02077F58
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0207580C 10402de9
	add      r0, r0, #0x1e0           ; 02075810 1e0e80e2
	mov      r4, r2                   ; 02075814 0240a0e1
	bl       Memcpy_02077F58          ; 02075818 ce0900eb
	mov      r0, r4                   ; 0207581C 0400a0e1
	pop      {r4, pc}                 ; 02075820 1080bde8


Sub_02075824::
; General logic (not yet identified)
; arm at 0x02075824, 0x248 bytes
; calls: Sub_0207580C, Sub_02077490, Sub_020774D8, MiCpuFill8, Sub_02077590, Sub_02077D3C, Sub_02077D90, Sub_02077E48 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02075824 f8472de9
	sub      sp, sp, #0x44            ; 02075828 44d04de2
	mov      r6, r1                   ; 0207582C 0160a0e1
	ldrb     r3, [r6, #3]             ; 02075830 0330d6e5
	ldrb     r2, [r6, #4]             ; 02075834 0420d6e5
	mov      r7, r0                   ; 02075838 0070a0e1
	add      r1, r6, #5               ; 0207583C 051086e2
	add      r2, r2, r3, lsl #8       ; 02075840 032482e0
	bl       Sub_0207580C             ; 02075844 f0ffffeb
	ldrh     r1, [r7, #0x32]          ; 02075848 b213d7e1
	mov      r4, r0                   ; 0207584C 0040a0e1
	cmp      r1, #4                   ; 02075850 040051e3
	beq      .loc_02075864            ; 02075854 0200000a
	cmp      r1, #5                   ; 02075858 050051e3
	beq      .loc_02075950            ; 0207585C 3b00000a
	b        .loc_02075A38            ; 02075860 740000ea
.loc_02075864:
	sub      r4, r4, #0x10            ; 02075864 104044e2
	asr      r0, r4, #8               ; 02075868 4404a0e1
	strb     r0, [r6, #3]             ; 0207586C 0300c6e5
	strb     r4, [r6, #4]             ; 02075870 0440c6e5
	add      r0, r7, #0x3fc           ; 02075874 ff0f87e2
	bl       Sub_02077490             ; 02075878 040700eb
	mov      r5, #0x10                ; 0207587C 1050a0e3
	ldr      r1, [r7, #0x1d4]         ; 02075880 d41197e5
	mov      r2, r5                   ; 02075884 0520a0e1
	add      r0, r7, #0x3fc           ; 02075888 ff0f87e2
	bl       Sub_020774D8             ; 0207588C 110700eb
	add      sl, sp, #0               ; 02075890 00a08de2
	mov      sb, #0x30                ; 02075894 3090a0e3
	mov      r0, sl                   ; 02075898 0a00a0e1
	mov      r1, #0x36                ; 0207589C 3610a0e3
	mov      r2, sb                   ; 020758A0 0920a0e1
	bl       MiCpuFill8               ; 020758A4 b749feeb
	add      r0, r7, #0x3fc           ; 020758A8 ff0f87e2
	mov      r1, sl                   ; 020758AC 0a10a0e1
	mov      r2, sb                   ; 020758B0 0920a0e1
	bl       Sub_020774D8             ; 020758B4 070700eb
	add      r0, r7, #0x3fc           ; 020758B8 ff0f87e2
	add      r1, r7, #0x2e4           ; 020758BC b91f87e2
	mov      r2, #8                   ; 020758C0 0820a0e3
	bl       Sub_020774D8             ; 020758C4 030700eb
	add      r0, r7, #0x3fc           ; 020758C8 ff0f87e2
	mov      r1, r6                   ; 020758CC 0610a0e1
	mov      r2, #1                   ; 020758D0 0120a0e3
	bl       Sub_020774D8             ; 020758D4 ff0600eb
	add      r0, r7, #0x3fc           ; 020758D8 ff0f87e2
	add      r1, r6, #3               ; 020758DC 031086e2
	add      r2, r4, #2               ; 020758E0 022084e2
	bl       Sub_020774D8             ; 020758E4 fb0600eb
	add      r8, sp, #0x30            ; 020758E8 30808de2
	add      r0, r7, #0x3fc           ; 020758EC ff0f87e2
	mov      r1, r8                   ; 020758F0 0810a0e1
	bl       Sub_02077590             ; 020758F4 250700eb
	add      r0, r7, #0x3fc           ; 020758F8 ff0f87e2
	bl       Sub_02077490             ; 020758FC e30600eb
	ldr      r1, [r7, #0x1d4]         ; 02075900 d41197e5
	add      r0, r7, #0x3fc           ; 02075904 ff0f87e2
	mov      r2, r5                   ; 02075908 0520a0e1
	bl       Sub_020774D8             ; 0207590C f10600eb
	mov      r0, sl                   ; 02075910 0a00a0e1
	mov      r1, #0x5c                ; 02075914 5c10a0e3
	mov      r2, sb                   ; 02075918 0920a0e1
	bl       MiCpuFill8               ; 0207591C 9949feeb
	mov      r1, sl                   ; 02075920 0a10a0e1
	mov      r2, sb                   ; 02075924 0920a0e1
	add      r0, r7, #0x3fc           ; 02075928 ff0f87e2
	bl       Sub_020774D8             ; 0207592C e90600eb
	add      r0, r7, #0x3fc           ; 02075930 ff0f87e2
	mov      r1, r8                   ; 02075934 0810a0e1
	mov      r2, r5                   ; 02075938 0520a0e1
	bl       Sub_020774D8             ; 0207593C e50600eb
	mov      r1, r8                   ; 02075940 0810a0e1
	add      r0, r7, #0x3fc           ; 02075944 ff0f87e2
	bl       Sub_02077590             ; 02075948 100700eb
	b        .loc_02075A38            ; 0207594C 390000ea
.loc_02075950:
	sub      r4, r4, #0x14            ; 02075950 144044e2
	asr      r0, r4, #8               ; 02075954 4404a0e1
	strb     r0, [r6, #3]             ; 02075958 0300c6e5
	strb     r4, [r6, #4]             ; 0207595C 0440c6e5
	add      r0, r7, #0x348           ; 02075960 d20f87e2
	bl       Sub_02077D3C             ; 02075964 f40800eb
	mov      r5, #0x14                ; 02075968 1450a0e3
	ldr      r1, [r7, #0x1d4]         ; 0207596C d41197e5
	mov      r2, r5                   ; 02075970 0520a0e1
	add      r0, r7, #0x348           ; 02075974 d20f87e2
	bl       Sub_02077D90             ; 02075978 040900eb
	add      sl, sp, #0               ; 0207597C 00a08de2
	mov      sb, #0x28                ; 02075980 2890a0e3
	mov      r0, sl                   ; 02075984 0a00a0e1
	mov      r1, #0x36                ; 02075988 3610a0e3
	mov      r2, sb                   ; 0207598C 0920a0e1
	bl       MiCpuFill8               ; 02075990 7c49feeb
	add      r0, r7, #0x348           ; 02075994 d20f87e2
	mov      r1, sl                   ; 02075998 0a10a0e1
	mov      r2, sb                   ; 0207599C 0920a0e1
	bl       Sub_02077D90             ; 020759A0 fa0800eb
	add      r0, r7, #0x348           ; 020759A4 d20f87e2
	add      r1, r7, #0x2e4           ; 020759A8 b91f87e2
	mov      r2, #8                   ; 020759AC 0820a0e3
	bl       Sub_02077D90             ; 020759B0 f60800eb
	add      r0, r7, #0x348           ; 020759B4 d20f87e2
	mov      r1, r6                   ; 020759B8 0610a0e1
	mov      r2, #1                   ; 020759BC 0120a0e3
	bl       Sub_02077D90             ; 020759C0 f20800eb
	add      r0, r7, #0x348           ; 020759C4 d20f87e2
	add      r1, r6, #3               ; 020759C8 031086e2
	add      r2, r4, #2               ; 020759CC 022084e2
	bl       Sub_02077D90             ; 020759D0 ee0800eb
	add      r8, sp, #0x30            ; 020759D4 30808de2
	add      r0, r7, #0x348           ; 020759D8 d20f87e2
	mov      r1, r8                   ; 020759DC 0810a0e1
	bl       Sub_02077E48             ; 020759E0 180900eb
	add      r0, r7, #0x348           ; 020759E4 d20f87e2
	bl       Sub_02077D3C             ; 020759E8 d30800eb
	ldr      r1, [r7, #0x1d4]         ; 020759EC d41197e5
	add      r0, r7, #0x348           ; 020759F0 d20f87e2
	mov      r2, r5                   ; 020759F4 0520a0e1
	bl       Sub_02077D90             ; 020759F8 e40800eb
	mov      r0, sl                   ; 020759FC 0a00a0e1
	mov      r1, #0x5c                ; 02075A00 5c10a0e3
	mov      r2, sb                   ; 02075A04 0920a0e1
	bl       MiCpuFill8               ; 02075A08 5e49feeb
	mov      r1, sl                   ; 02075A0C 0a10a0e1
	mov      r2, sb                   ; 02075A10 0920a0e1
	add      r0, r7, #0x348           ; 02075A14 d20f87e2
	bl       Sub_02077D90             ; 02075A18 dc0800eb
	add      r0, r7, #0x348           ; 02075A1C d20f87e2
	mov      r1, r8                   ; 02075A20 0810a0e1
	mov      r2, r5                   ; 02075A24 0520a0e1
	bl       Sub_02077D90             ; 02075A28 d80800eb
	mov      r1, r8                   ; 02075A2C 0810a0e1
	add      r0, r7, #0x348           ; 02075A30 d20f87e2
	bl       Sub_02077E48             ; 02075A34 030900eb
.loc_02075A38:
	add      r0, r6, #5               ; 02075A38 050086e2
	add      r1, sp, #0x30            ; 02075A3C 30108de2
	mov      r2, r5                   ; 02075A40 0520a0e1
	add      r0, r0, r4               ; 02075A44 040080e0
	bl       Strlen_0201C66C          ; 02075A48 079bfeeb
	cmp      r0, #0                   ; 02075A4C 000050e3
	movne    r0, #9                   ; 02075A50 0900a013
	strbne   r0, [r7, #0x455]         ; 02075A54 5504c715
	add      r0, r7, #0x2ec           ; 02075A58 bb0f87e2
	bl       Memcpy_020757E8          ; 02075A5C 61ffffeb
	add      r0, r4, #5               ; 02075A60 050084e2
	add      sp, sp, #0x44            ; 02075A64 44d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02075A68 f887bde8


Sub_02075A6C::
; General logic (not yet identified)
; arm at 0x02075A6C, 0x21C bytes
; calls: Sub_02077490, Sub_020774D8, MiCpuFill8, Sub_02077590, Sub_02077D3C, Sub_02077D90, Sub_02077E48, Memcpy_02077F58 ...
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02075A6C f0472de9
	sub      sp, sp, #0x30            ; 02075A70 30d04de2
	mov      r6, r1                   ; 02075A74 0160a0e1
	mov      r7, r0                   ; 02075A78 0070a0e1
	ldrh     r0, [r7, #0x32]          ; 02075A7C b203d7e1
	ldrb     r2, [r6, #3]             ; 02075A80 0320d6e5
	ldrb     r1, [r6, #4]             ; 02075A84 0410d6e5
	cmp      r0, #4                   ; 02075A88 040050e3
	add      r4, r6, #5               ; 02075A8C 054086e2
	add      r5, r1, r2, lsl #8       ; 02075A90 025481e0
	beq      .loc_02075AA4            ; 02075A94 0200000a
	cmp      r0, #5                   ; 02075A98 050050e3
	beq      .loc_02075B80            ; 02075A9C 3700000a
	b        .loc_02075C58            ; 02075AA0 6c0000ea
.loc_02075AA4:
	add      r0, r7, #0x3fc           ; 02075AA4 ff0f87e2
	bl       Sub_02077490             ; 02075AA8 780600eb
	mov      sl, #0x10                ; 02075AAC 10a0a0e3
	ldr      r1, [r7, #0xbc]          ; 02075AB0 bc1097e5
	mov      r2, sl                   ; 02075AB4 0a20a0e1
	add      r0, r7, #0x3fc           ; 02075AB8 ff0f87e2
	bl       Sub_020774D8             ; 02075ABC 850600eb
	add      sb, sp, #0               ; 02075AC0 00908de2
	mov      r8, #0x30                ; 02075AC4 3080a0e3
	mov      r0, sb                   ; 02075AC8 0900a0e1
	mov      r1, #0x36                ; 02075ACC 3610a0e3
	mov      r2, r8                   ; 02075AD0 0820a0e1
	bl       MiCpuFill8               ; 02075AD4 2b49feeb
	add      r0, r7, #0x3fc           ; 02075AD8 ff0f87e2
	mov      r1, sb                   ; 02075ADC 0910a0e1
	mov      r2, r8                   ; 02075AE0 0820a0e1
	bl       Sub_020774D8             ; 02075AE4 7b0600eb
	add      r0, r7, #0x3fc           ; 02075AE8 ff0f87e2
	add      r1, r7, #0x1cc           ; 02075AEC 731f87e2
	mov      r2, #8                   ; 02075AF0 0820a0e3
	bl       Sub_020774D8             ; 02075AF4 770600eb
	add      r0, r7, #0x3fc           ; 02075AF8 ff0f87e2
	mov      r1, r6                   ; 02075AFC 0610a0e1
	mov      r2, #1                   ; 02075B00 0120a0e3
	bl       Sub_020774D8             ; 02075B04 730600eb
	add      r0, r7, #0x3fc           ; 02075B08 ff0f87e2
	add      r1, r6, #3               ; 02075B0C 031086e2
	add      r2, r5, #2               ; 02075B10 022085e2
	bl       Sub_020774D8             ; 02075B14 6f0600eb
	add      r0, r7, #0x3fc           ; 02075B18 ff0f87e2
	add      r1, r4, r5               ; 02075B1C 051084e0
	bl       Sub_02077590             ; 02075B20 9a0600eb
	add      r0, r7, #0x3fc           ; 02075B24 ff0f87e2
	bl       Sub_02077490             ; 02075B28 580600eb
	ldr      r1, [r7, #0xbc]          ; 02075B2C bc1097e5
	add      r0, r7, #0x3fc           ; 02075B30 ff0f87e2
	mov      r2, sl                   ; 02075B34 0a20a0e1
	bl       Sub_020774D8             ; 02075B38 660600eb
	mov      r0, sb                   ; 02075B3C 0900a0e1
	mov      r1, #0x5c                ; 02075B40 5c10a0e3
	mov      r2, r8                   ; 02075B44 0820a0e1
	bl       MiCpuFill8               ; 02075B48 0e49feeb
	mov      r1, sb                   ; 02075B4C 0910a0e1
	mov      r2, r8                   ; 02075B50 0820a0e1
	add      r0, r7, #0x3fc           ; 02075B54 ff0f87e2
	bl       Sub_020774D8             ; 02075B58 5e0600eb
	mov      r2, sl                   ; 02075B5C 0a20a0e1
	add      r0, r7, #0x3fc           ; 02075B60 ff0f87e2
	add      r1, r4, r5               ; 02075B64 051084e0
	bl       Sub_020774D8             ; 02075B68 5a0600eb
	add      r1, r4, r5               ; 02075B6C 051084e0
	add      r0, r7, #0x3fc           ; 02075B70 ff0f87e2
	bl       Sub_02077590             ; 02075B74 850600eb
	add      r5, r5, #0x10            ; 02075B78 105085e2
	b        .loc_02075C58            ; 02075B7C 350000ea
.loc_02075B80:
	add      r0, r7, #0x348           ; 02075B80 d20f87e2
	bl       Sub_02077D3C             ; 02075B84 6c0800eb
	mov      sl, #0x14                ; 02075B88 14a0a0e3
	ldr      r1, [r7, #0xbc]          ; 02075B8C bc1097e5
	mov      r2, sl                   ; 02075B90 0a20a0e1
	add      r0, r7, #0x348           ; 02075B94 d20f87e2
	bl       Sub_02077D90             ; 02075B98 7c0800eb
	add      sb, sp, #0               ; 02075B9C 00908de2
	mov      r8, #0x28                ; 02075BA0 2880a0e3
	mov      r0, sb                   ; 02075BA4 0900a0e1
	mov      r1, #0x36                ; 02075BA8 3610a0e3
	mov      r2, r8                   ; 02075BAC 0820a0e1
	bl       MiCpuFill8               ; 02075BB0 f448feeb
	add      r0, r7, #0x348           ; 02075BB4 d20f87e2
	mov      r1, sb                   ; 02075BB8 0910a0e1
	mov      r2, r8                   ; 02075BBC 0820a0e1
	bl       Sub_02077D90             ; 02075BC0 720800eb
	add      r0, r7, #0x348           ; 02075BC4 d20f87e2
	add      r1, r7, #0x1cc           ; 02075BC8 731f87e2
	mov      r2, #8                   ; 02075BCC 0820a0e3
	bl       Sub_02077D90             ; 02075BD0 6e0800eb
	add      r0, r7, #0x348           ; 02075BD4 d20f87e2
	mov      r1, r6                   ; 02075BD8 0610a0e1
	mov      r2, #1                   ; 02075BDC 0120a0e3
	bl       Sub_02077D90             ; 02075BE0 6a0800eb
	add      r0, r7, #0x348           ; 02075BE4 d20f87e2
	add      r1, r6, #3               ; 02075BE8 031086e2
	add      r2, r5, #2               ; 02075BEC 022085e2
	bl       Sub_02077D90             ; 02075BF0 660800eb
	add      r0, r7, #0x348           ; 02075BF4 d20f87e2
	add      r1, r4, r5               ; 02075BF8 051084e0
	bl       Sub_02077E48             ; 02075BFC 910800eb
	add      r0, r7, #0x348           ; 02075C00 d20f87e2
	bl       Sub_02077D3C             ; 02075C04 4c0800eb
	ldr      r1, [r7, #0xbc]          ; 02075C08 bc1097e5
	add      r0, r7, #0x348           ; 02075C0C d20f87e2
	mov      r2, sl                   ; 02075C10 0a20a0e1
	bl       Sub_02077D90             ; 02075C14 5d0800eb
	mov      r0, sb                   ; 02075C18 0900a0e1
	mov      r1, #0x5c                ; 02075C1C 5c10a0e3
	mov      r2, r8                   ; 02075C20 0820a0e1
	bl       MiCpuFill8               ; 02075C24 d748feeb
	mov      r1, sb                   ; 02075C28 0910a0e1
	mov      r2, r8                   ; 02075C2C 0820a0e1
	add      r0, r7, #0x348           ; 02075C30 d20f87e2
	bl       Sub_02077D90             ; 02075C34 550800eb
	mov      r2, sl                   ; 02075C38 0a20a0e1
	add      r0, r7, #0x348           ; 02075C3C d20f87e2
	add      r1, r4, r5               ; 02075C40 051084e0
	bl       Sub_02077D90             ; 02075C44 510800eb
	add      r1, r4, r5               ; 02075C48 051084e0
	add      r0, r7, #0x348           ; 02075C4C d20f87e2
	bl       Sub_02077E48             ; 02075C50 7c0800eb
	add      r5, r5, #0x14            ; 02075C54 145085e2
.loc_02075C58:
	asr      r3, r5, #8               ; 02075C58 4534a0e1
	mov      r2, r5                   ; 02075C5C 0520a0e1
	add      r0, r7, #0xc8            ; 02075C60 c80087e2
	add      r1, r6, #5               ; 02075C64 051086e2
	strb     r3, [r6, #3]             ; 02075C68 0330c6e5
	strb     r5, [r6, #4]             ; 02075C6C 0450c6e5
	bl       Memcpy_02077F58          ; 02075C70 b80800eb
	add      r0, r7, #0x1d4           ; 02075C74 750f87e2
	bl       Memcpy_020757E8          ; 02075C78 dafeffeb
	add      r0, r5, #5               ; 02075C7C 050085e2
	add      sp, sp, #0x30            ; 02075C80 30d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02075C84 f087bde8


Sub_02075C88::
; Contains a loop
; arm at 0x02075C88, 0x6C bytes
; calls: Sub_02054644, MiCpuCopy8, Sub_02054740
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02075C88 f8402de9
	mov      r7, r0                   ; 02075C8C 0070a0e1
	mov      r6, r1                   ; 02075C90 0160a0e1
	mov      r5, r2                   ; 02075C94 0250a0e1
	add      r4, sp, #0               ; 02075C98 00408de2
.loc_02075C9C:
	mov      r0, r4                   ; 02075C9C 0400a0e1
	mov      r1, r5                   ; 02075CA0 0510a0e1
	bl       Sub_02054644             ; 02075CA4 667affeb
	ldr      r1, [sp]                 ; 02075CA8 00109de5
	cmp      r1, #0                   ; 02075CAC 000051e3
	mvneq    r0, #0                   ; 02075CB0 0000e003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02075CB4 f880bd08
	cmp      r1, r6                   ; 02075CB8 060051e1
	strhi    r6, [sp]                 ; 02075CBC 00608d85
	ldr      r2, [sp]                 ; 02075CC0 00209de5
	mov      r1, r7                   ; 02075CC4 0710a0e1
	bl       MiCpuCopy8               ; 02075CC8 0c49feeb
	ldr      r0, [sp]                 ; 02075CCC 00009de5
	mov      r1, r5                   ; 02075CD0 0510a0e1
	bl       Sub_02054740             ; 02075CD4 997affeb
	ldr      r0, [sp]                 ; 02075CD8 00009de5
	sub      r6, r6, r0               ; 02075CDC 006046e0
	cmp      r6, #0                   ; 02075CE0 000056e3
	add      r7, r7, r0               ; 02075CE4 007087e0
	bgt      .loc_02075C9C            ; 02075CE8 ebffffca
	mov      r0, #0                   ; 02075CEC 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02075CF0 f880bde8


Sub_02075CF4::
; General logic (not yet identified)
; arm at 0x02075CF4, 0x2C bytes
; calls: Sub_02077D90, Sub_020774D8
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02075CF4 70402de9
	mov      r6, r0                   ; 02075CF8 0060a0e1
	mov      r5, r1                   ; 02075CFC 0150a0e1
	mov      r4, r2                   ; 02075D00 0240a0e1
	add      r0, r6, #0x2ec           ; 02075D04 bb0f86e2
	bl       Sub_02077D90             ; 02075D08 200800eb
	mov      r1, r5                   ; 02075D0C 0510a0e1
	mov      r2, r4                   ; 02075D10 0420a0e1
	add      r0, r6, #0x3a4           ; 02075D14 e90f86e2
	bl       Sub_020774D8             ; 02075D18 ee0500eb
	pop      {r4, r5, r6, pc}         ; 02075D1C 7080bde8


Sub_02075D20::
; Contains a loop
; arm at 0x02075D20, 0x318 bytes
; calls: Sub_02075824, MiCpuFill8, Sub_02074F80, Timer_02075520, Sub_02074D3C, Sub_02074B1C, Sub_02075718, Sub_02075CF4
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02075D20 f84f2de9
	mov      sb, r0                   ; 02075D24 0090a0e1
	ldrb     r2, [sb, #0x455]         ; 02075D28 5524d9e5
	mov      sl, r1                   ; 02075D2C 01a0a0e1
	mov      r4, #9                   ; 02075D30 0940a0e3
	cmp      r2, #9                   ; 02075D34 090052e3
	bne      .loc_02075D50            ; 02075D38 0400001a
	ldr      r1, [pc, #0x2f0]         ; 02075D3C f0129fe5
	mov      r0, sl                   ; 02075D40 0a00a0e1
	ldr      r1, [r1]                 ; 02075D44 001091e5
	blx      r1                       ; 02075D48 31ff2fe1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02075D4C f88fbde8
.loc_02075D50:
	ldrb     r3, [sl, #3]             ; 02075D50 0330dae5
	ldrb     r1, [sl, #4]             ; 02075D54 0410dae5
	ldr      r0, [sb, #0x1d4]         ; 02075D58 d40199e5
	ldrb     r5, [sl]                 ; 02075D5C 0050dae5
	add      r1, r1, r3, lsl #8       ; 02075D60 031481e0
	cmp      r0, #0                   ; 02075D64 000050e3
	add      r6, r1, #5               ; 02075D68 056081e2
	beq      .loc_02075DC8            ; 02075D6C 1500000a
	add      r0, r2, #0xf9            ; 02075D70 f90082e2
	and      r0, r0, #0xff            ; 02075D74 ff0000e2
	cmp      r0, #1                   ; 02075D78 010050e3
	bhi      .loc_02075D88            ; 02075D7C 0100008a
	cmp      r5, #0x15                ; 02075D80 150055e3
	bne      .loc_02075D98            ; 02075D84 0300001a
.loc_02075D88:
	cmp      r5, #0x15                ; 02075D88 150055e3
	bne      .loc_02075DC8            ; 02075D8C 0d00001a
	cmp      r6, #7                   ; 02075D90 070056e3
	bls      .loc_02075DC8            ; 02075D94 0b00009a
.loc_02075D98:
	mov      r0, sb                   ; 02075D98 0900a0e1
	mov      r1, sl                   ; 02075D9C 0a10a0e1
	bl       Sub_02075824             ; 02075DA0 9ffeffeb
	ldrb     r2, [sb, #0x455]         ; 02075DA4 5524d9e5
	mov      r6, r0                   ; 02075DA8 0060a0e1
	cmp      r2, #9                   ; 02075DAC 090052e3
	bne      .loc_02075DC8            ; 02075DB0 0400001a
	ldr      r1, [pc, #0x278]         ; 02075DB4 78129fe5
	mov      r0, sl                   ; 02075DB8 0a00a0e1
	ldr      r1, [r1]                 ; 02075DBC 001091e5
	blx      r1                       ; 02075DC0 31ff2fe1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02075DC4 f88fbde8
.loc_02075DC8:
	sub      r0, r5, #0x14            ; 02075DC8 140045e2
	cmp      r0, #3                   ; 02075DCC 030050e3
	add      r5, sl, #5               ; 02075DD0 05508ae2
	sub      r6, r6, #5               ; 02075DD4 056046e2
	addls    pc, pc, r0, lsl #2       ; 02075DD8 00f18f90
	b        .loc_0207601C            ; 02075DDC 8e0000ea
.loc_02075DE0:
	b        .loc_02075DF0            ; 02075DE0 020000ea
.loc_02075DE4:
	b        .loc_02075E1C            ; 02075DE4 0c0000ea
.loc_02075DE8:
	b        .loc_02075E34            ; 02075DE8 110000ea
.loc_02075DEC:
	b        .loc_02075FF0            ; 02075DEC 7f0000ea
.loc_02075DF0:
	ldr      r0, [sb, #0x1d4]         ; 02075DF0 d40199e5
	cmp      r0, #0                   ; 02075DF4 000050e3
	strbeq   r4, [sb, #0x455]         ; 02075DF8 5544c905
	beq      .loc_02076020            ; 02075DFC 8700000a
	add      r0, sb, #0x2e4           ; 02075E00 b90f89e2
	mov      r1, #0                   ; 02075E04 0010a0e3
	mov      r2, #8                   ; 02075E08 0820a0e3
	bl       MiCpuFill8               ; 02075E0C 5d48feeb
	mov      r0, #7                   ; 02075E10 0700a0e3
	strb     r0, [sb, #0x455]         ; 02075E14 5504c9e5
	b        .loc_02076020            ; 02075E18 800000ea
.loc_02075E1C:
	cmp      r6, #2                   ; 02075E1C 020056e3
	bne      .loc_02075E30            ; 02075E20 0200001a
	ldrb     r0, [r5]                 ; 02075E24 0000d5e5
	cmp      r0, #2                   ; 02075E28 020050e3
	bne      .loc_02076020            ; 02075E2C 7b00001a
.loc_02075E30:
	b        .loc_0207601C            ; 02075E30 790000ea
.loc_02075E34:
	cmp      r6, #4                   ; 02075E34 040056e3
	strblo   r4, [sb, #0x455]         ; 02075E38 5544c935
	blo      .loc_02076020            ; 02075E3C 7700003a
	mov      fp, #0                   ; 02075E40 00b0a0e3
.loc_02075E44:
	ldrb     r3, [r5, #1]             ; 02075E44 0130d5e5
	ldrb     r7, [r5, #2]             ; 02075E48 0270d5e5
	ldrb     r1, [r5, #3]             ; 02075E4C 0310d5e5
	lsl      r3, r3, #0x10            ; 02075E50 0338a0e1
	add      r3, r3, r7, lsl #8       ; 02075E54 073483e0
	add      r8, r1, r3               ; 02075E58 038081e0
	ldrb     r0, [r5]                 ; 02075E5C 0000d5e5
	cmp      r8, r6                   ; 02075E60 060058e1
	movhi    r0, #9                   ; 02075E64 0900a083
	strbhi   r0, [sb, #0x455]         ; 02075E68 5504c985
	bhi      .loc_02076020            ; 02075E6C 6b00008a
	cmp      r0, #0xb                 ; 02075E70 0b0050e3
	add      r5, r5, #4               ; 02075E74 045085e2
	bgt      .loc_02075EA4            ; 02075E78 090000ca
	cmp      r0, #0xb                 ; 02075E7C 0b0050e3
	bge      .loc_02075F40            ; 02075E80 2e0000aa
	cmp      r0, #2                   ; 02075E84 020050e3
	bgt      .loc_02075FAC            ; 02075E88 470000ca
	cmp      r0, #1                   ; 02075E8C 010050e3
	blt      .loc_02075FAC            ; 02075E90 450000ba
	beq      .loc_02075ED4            ; 02075E94 0e00000a
	cmp      r0, #2                   ; 02075E98 020050e3
	beq      .loc_02075F1C            ; 02075E9C 1e00000a
	b        .loc_02075FAC            ; 02075EA0 410000ea
.loc_02075EA4:
	sub      r0, r0, #0xd             ; 02075EA4 0d0040e2
	cmp      r0, #7                   ; 02075EA8 070050e3
	addls    pc, pc, r0, lsl #2       ; 02075EAC 00f18f90
	b        .loc_02075FAC            ; 02075EB0 3d0000ea
.loc_02075EB4:
	b        .loc_02075F68            ; 02075EB4 2b0000ea
.loc_02075EB8:
	b        .loc_02075F80            ; 02075EB8 300000ea
.loc_02075EBC:
	b        .loc_02075FAC            ; 02075EBC 3a0000ea
.loc_02075EC0:
	b        .loc_02075EFC            ; 02075EC0 0d0000ea
.loc_02075EC4:
	b        .loc_02075FAC            ; 02075EC4 380000ea
.loc_02075EC8:
	b        .loc_02075FAC            ; 02075EC8 370000ea
.loc_02075ECC:
	b        .loc_02075FAC            ; 02075ECC 360000ea
.loc_02075ED0:
	b        .loc_02075F9C            ; 02075ED0 310000ea
.loc_02075ED4:
	ldrb     r0, [sb, #0x454]         ; 02075ED4 5404d9e5
	cmp      r0, #0                   ; 02075ED8 000050e3
	beq      .loc_02075EF8            ; 02075EDC 0500000a
	cmp      r2, #0                   ; 02075EE0 000052e3
	bne      .loc_02075EF8            ; 02075EE4 0300001a
	mov      r0, sb                   ; 02075EE8 0900a0e1
	mov      r1, r5                   ; 02075EEC 0510a0e1
	bl       Sub_02074F80             ; 02075EF0 22fcffeb
	b        .loc_02075FB0            ; 02075EF4 2d0000ea
.loc_02075EF8:
	b        .loc_02075FAC            ; 02075EF8 2b0000ea
.loc_02075EFC:
	ldrb     r0, [sb, #0x454]         ; 02075EFC 5404d9e5
	cmp      r0, #0                   ; 02075F00 000050e3
	strbeq   r4, [sb, #0x455]         ; 02075F04 5544c905
	beq      .loc_02075FB0            ; 02075F08 2800000a
	mov      r0, sb                   ; 02075F0C 0900a0e1
	mov      r1, r5                   ; 02075F10 0510a0e1
	bl       Timer_02075520           ; 02075F14 81fdffeb
	b        .loc_02075FB0            ; 02075F18 240000ea
.loc_02075F1C:
	cmp      r8, #0x26                ; 02075F1C 260058e3
	ldrbge   r0, [sb, #0x454]         ; 02075F20 5404d9a5
	cmpge    r0, #0                   ; 02075F24 000050a3
	strbne   r4, [sb, #0x455]         ; 02075F28 5544c915
	bne      .loc_02075FB0            ; 02075F2C 1f00001a
	mov      r0, sb                   ; 02075F30 0900a0e1
	mov      r1, r5                   ; 02075F34 0510a0e1
	bl       Sub_02074D3C             ; 02075F38 7ffbffeb
	b        .loc_02075FB0            ; 02075F3C 1b0000ea
.loc_02075F40:
	cmp      r2, #2                   ; 02075F40 020052e3
	ldrbeq   r0, [sb, #0x454]         ; 02075F44 5404d905
	cmpeq    r0, #0                   ; 02075F48 00005003
	strbne   r4, [sb, #0x455]         ; 02075F4C 5544c915
	bne      .loc_02075FB0            ; 02075F50 1600001a
	mov      r0, sb                   ; 02075F54 0900a0e1
	mov      r1, r5                   ; 02075F58 0510a0e1
	bl       Sub_02074B1C             ; 02075F5C eefaffeb
	strb     fp, [sb, #0x5ac]         ; 02075F60 acb5c9e5
	b        .loc_02075FB0            ; 02075F64 110000ea
.loc_02075F68:
	cmp      r2, #3                   ; 02075F68 030052e3
	ldrbeq   r0, [sb, #0x454]         ; 02075F6C 5404d905
	cmpeq    r0, #0                   ; 02075F70 00005003
	moveq    r0, #1                   ; 02075F74 0100a003
	strbeq   r0, [sb, #0x5ac]         ; 02075F78 ac05c905
	b        .loc_02075F94            ; 02075F7C 040000ea
.loc_02075F80:
	ldrb     r0, [sb, #0x454]         ; 02075F80 5404d9e5
	cmp      r0, #0                   ; 02075F84 000050e3
	cmpeq    r2, #3                   ; 02075F88 03005203
	moveq    r0, #4                   ; 02075F8C 0400a003
	strbeq   r0, [sb, #0x455]         ; 02075F90 5504c905
.loc_02075F94:
	strbne   r4, [sb, #0x455]         ; 02075F94 5544c915
	b        .loc_02075FB0            ; 02075F98 040000ea
.loc_02075F9C:
	mov      r0, sb                   ; 02075F9C 0900a0e1
	mov      r1, r5                   ; 02075FA0 0510a0e1
	bl       Sub_02075718             ; 02075FA4 dbfdffeb
	b        .loc_02075FB0            ; 02075FA8 000000ea
.loc_02075FAC:
	strb     r4, [sb, #0x455]         ; 02075FAC 5544c9e5
.loc_02075FB0:
	ldrb     r0, [sb, #0x455]         ; 02075FB0 5504d9e5
	cmp      r0, #9                   ; 02075FB4 090050e3
	beq      .loc_02075FD8            ; 02075FB8 0600000a
	add      r7, r8, #4               ; 02075FBC 047088e2
	mov      r0, sb                   ; 02075FC0 0900a0e1
	sub      r1, r5, #4               ; 02075FC4 041045e2
	mov      r2, r7                   ; 02075FC8 0720a0e1
	bl       Sub_02075CF4             ; 02075FCC 48ffffeb
	add      r5, r5, r8               ; 02075FD0 085085e0
	sub      r6, r6, r7               ; 02075FD4 076046e0
.loc_02075FD8:
	cmp      r6, #0                   ; 02075FD8 000056e3
	beq      .loc_02076020            ; 02075FDC 0f00000a
	ldrb     r2, [sb, #0x455]         ; 02075FE0 5524d9e5
	cmp      r2, #9                   ; 02075FE4 090052e3
	bne      .loc_02075E44            ; 02075FE8 95ffff1a
	b        .loc_02076020            ; 02075FEC 0b0000ea
.loc_02075FF0:
	cmp      r2, #8                   ; 02075FF0 080052e3
	strbne   r4, [sb, #0x455]         ; 02075FF4 5544c915
	bne      .loc_02076020            ; 02075FF8 0800001a
	add      r1, r6, #5               ; 02075FFC 051086e2
	mov      r2, #5                   ; 02076000 0520a0e3
	mov      r0, #1                   ; 02076004 0100a0e3
	str      sl, [sb, #0x824]         ; 02076008 24a889e5
	str      r2, [sb, #0x82c]         ; 0207600C 2c2889e5
	str      r1, [sb, #0x828]         ; 02076010 281889e5
	strb     r0, [sb, #0x456]         ; 02076014 5604c9e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02076018 f88fbde8
.loc_0207601C:
	strb     r4, [sb, #0x455]         ; 0207601C 5544c9e5
.loc_02076020:
	ldr      r1, [pc, #0xc]           ; 02076020 0c109fe5
	mov      r0, sl                   ; 02076024 0a00a0e1
	ldr      r1, [r1]                 ; 02076028 001091e5
	blx      r1                       ; 0207602C 31ff2fe1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02076030 f88fbde8
	.word    0x02164FCC          ; 02076034


Sub_02076038::
; Contains a loop
; arm at 0x02076038, 0x190 bytes
; calls: Sub_02054644, Sub_02054740, Sub_02075C88, Sub_02074EBC, Sub_02075CF4, Sub_02075D20
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02076038 f8402de9
	mov      r5, r0                   ; 0207603C 0050a0e1
	ldr      r4, [r5, #0xc]           ; 02076040 0c4095e5
	mov      r6, #9                   ; 02076044 0960a0e3
	add      r7, sp, #0               ; 02076048 00708de2
.loc_0207604C:
	mov      r0, r7                   ; 0207604C 0700a0e1
	mov      r1, r5                   ; 02076050 0510a0e1
	bl       Sub_02054644             ; 02076054 7a79ffeb
	ldr      r1, [sp]                 ; 02076058 00109de5
	cmp      r1, #5                   ; 0207605C 050051e3
	bhs      .loc_02076084            ; 02076060 0700002a
	cmp      r1, #0                   ; 02076064 000051e3
	beq      .loc_02076078            ; 02076068 0200000a
	ldrb     r0, [r5, #8]             ; 0207606C 0800d5e5
	cmp      r0, #0                   ; 02076070 000050e3
	bne      .loc_0207604C            ; 02076074 f4ffff1a
.loc_02076078:
	mov      r0, #9                   ; 02076078 0900a0e3
	strb     r0, [r4, #0x455]         ; 0207607C 5504c4e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02076080 f880bde8
.loc_02076084:
	ldrb     r1, [r0]                 ; 02076084 0010d0e5
	cmp      r1, #0x80                ; 02076088 800051e3
	bne      .loc_02076134            ; 0207608C 2800001a
	ldrb     r1, [r4, #0x454]         ; 02076090 5414d4e5
	cmp      r1, #0                   ; 02076094 000051e3
	beq      .loc_0207612C            ; 02076098 2300000a
	ldrb     r1, [r4, #0x455]         ; 0207609C 5514d4e5
	cmp      r1, #0                   ; 020760A0 000051e3
	bne      .loc_0207612C            ; 020760A4 2000001a
	ldrb     r2, [r0, #1]             ; 020760A8 0120d0e5
	mov      r1, r5                   ; 020760AC 0510a0e1
	mov      r0, #2                   ; 020760B0 0200a0e3
	str      r2, [sp]                 ; 020760B4 00208de5
	bl       Sub_02054740             ; 020760B8 a079ffeb
	ldr      r1, [pc, #0xf8]          ; 020760BC f8109fe5
	ldr      r0, [sp]                 ; 020760C0 00009de5
	ldr      r1, [r1]                 ; 020760C4 001091e5
	blx      r1                       ; 020760C8 31ff2fe1
	movs     r7, r0                   ; 020760CC 0070b0e1
	moveq    r0, #9                   ; 020760D0 0900a003
	strbeq   r0, [r4, #0x455]         ; 020760D4 5504c405
	popeq    {r3, r4, r5, r6, r7, pc} ; 020760D8 f880bd08
	ldr      r1, [sp]                 ; 020760DC 00109de5
	mov      r2, r5                   ; 020760E0 0520a0e1
	bl       Sub_02075C88             ; 020760E4 e7feffeb
	cmp      r0, #0                   ; 020760E8 000050e3
	ldrbeq   r0, [r7]                 ; 020760EC 0000d705
	cmpeq    r0, #1                   ; 020760F0 01005003
	strbne   r6, [r4, #0x455]         ; 020760F4 5564c415
	bne      .loc_02076108            ; 020760F8 0200001a
	mov      r0, r4                   ; 020760FC 0400a0e1
	add      r1, r7, #1               ; 02076100 011087e2
	bl       Sub_02074EBC             ; 02076104 6cfbffeb
.loc_02076108:
	ldr      r2, [sp]                 ; 02076108 00209de5
	mov      r0, r4                   ; 0207610C 0400a0e1
	mov      r1, r7                   ; 02076110 0710a0e1
	bl       Sub_02075CF4             ; 02076114 f6feffeb
	ldr      r1, [pc, #0xa0]          ; 02076118 a0109fe5
	mov      r0, r7                   ; 0207611C 0700a0e1
	ldr      r1, [r1]                 ; 02076120 001091e5
	blx      r1                       ; 02076124 31ff2fe1
	b        .loc_020761B4            ; 02076128 210000ea
.loc_0207612C:
	strb     r6, [r4, #0x455]         ; 0207612C 5564c4e5
	b        .loc_020761B4            ; 02076130 1f0000ea
.loc_02076134:
	ldrb     r2, [r0, #3]             ; 02076134 0320d0e5
	ldrb     r0, [r0, #4]             ; 02076138 0400d0e5
	ldr      r1, [pc, #0x80]          ; 0207613C 80109fe5
	add      r0, r0, r2, lsl #8       ; 02076140 020480e0
	add      r0, r0, #5               ; 02076144 050080e2
	str      r0, [sp]                 ; 02076148 00008de5
	cmp      r0, r1                   ; 0207614C 010050e1
	movhi    r0, #9                   ; 02076150 0900a083
	strbhi   r0, [r4, #0x455]         ; 02076154 5504c485
	pophi    {r3, r4, r5, r6, r7, pc} ; 02076158 f880bd88
	ldr      r1, [pc, #0x58]          ; 0207615C 58109fe5
	ldr      r1, [r1]                 ; 02076160 001091e5
	blx      r1                       ; 02076164 31ff2fe1
	movs     r6, r0                   ; 02076168 0060b0e1
	moveq    r0, #9                   ; 0207616C 0900a003
	strbeq   r0, [r4, #0x455]         ; 02076170 5504c405
	popeq    {r3, r4, r5, r6, r7, pc} ; 02076174 f880bd08
	ldr      r1, [sp]                 ; 02076178 00109de5
	mov      r2, r5                   ; 0207617C 0520a0e1
	bl       Sub_02075C88             ; 02076180 c0feffeb
	cmp      r0, #0                   ; 02076184 000050e3
	beq      .loc_020761A8            ; 02076188 0600000a
	ldr      r1, [pc, #0x2c]          ; 0207618C 2c109fe5
	mov      r0, r6                   ; 02076190 0600a0e1
	ldr      r1, [r1]                 ; 02076194 001091e5
	blx      r1                       ; 02076198 31ff2fe1
	mov      r0, #9                   ; 0207619C 0900a0e3
	strb     r0, [r4, #0x455]         ; 020761A0 5504c4e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020761A4 f880bde8
.loc_020761A8:
	mov      r0, r4                   ; 020761A8 0400a0e1
	mov      r1, r6                   ; 020761AC 0610a0e1
	bl       Sub_02075D20             ; 020761B0 dafeffeb
.loc_020761B4:
	ldrb     r0, [r4, #0x455]         ; 020761B4 5504d4e5
	pop      {r3, r4, r5, r6, r7, pc} ; 020761B8 f880bde8
	.word    0x02164F9C          ; 020761BC
	.word    0x02164FCC          ; 020761C0
	.word    0x00004805          ; 020761C4


Sub_020761C8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020761C8, 0x120 bytes
; calls: Sub_020762E8, Sub_02077D3C, OsDisableIrq, Sub_02077D90, Sub_02077EB0, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020761C8 f04f2de9
	sub      sp, sp, #0x74            ; 020761CC 74d04de2
	ldr      r2, [pc, #0x104]         ; 020761D0 04219fe5
	mov      sl, r0                   ; 020761D4 00a0a0e1
	ldrb     r0, [r2]                 ; 020761D8 0000d2e5
	mov      sb, r1                   ; 020761DC 0190a0e1
	cmp      r0, #0                   ; 020761E0 000050e3
	bne      .loc_02076228            ; 020761E4 0f00001a
	ldr      r2, [pc, #0xf0]          ; 020761E8 f0209fe5
	add      r0, sp, #0               ; 020761EC 00008de2
	ldm      r2, {r4, r5, r6}         ; 020761F0 700092e8
	umull    r7, r3, r6, r4           ; 020761F4 967483e0
	mla      r3, r6, r5, r3           ; 020761F8 963523e0
	ldr      r1, [r2, #0xc]           ; 020761FC 0c1092e5
	ldr      r6, [r2, #0x10]          ; 02076200 106092e5
	mla      r3, r1, r4, r3           ; 02076204 913423e0
	ldr      r1, [r2, #0x14]          ; 02076208 141092e5
	adds     r4, r6, r7               ; 0207620C 074096e0
	adc      r3, r1, r3               ; 02076210 0330a1e0
	str      r4, [r2]                 ; 02076214 004082e5
	mov      r1, #4                   ; 02076218 0410a0e3
	str      r3, [r2, #4]             ; 0207621C 043082e5
	str      r3, [sp]                 ; 02076220 00308de5
	bl       Sub_020762E8             ; 02076224 2f0000eb
.loc_02076228:
	cmp      sb, #0                   ; 02076228 000059e3
	mov      r8, #0                   ; 0207622C 0080a0e3
	addle    sp, sp, #0x74            ; 02076230 74d08dd2
	mov      r1, #0x14                ; 02076234 1410a0e3
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02076238 f08fbdd8
	ldr      r5, [pc, #0xa0]          ; 0207623C a0509fe5
	add      r4, sp, #4               ; 02076240 04408de2
	add      r6, sp, #0x18            ; 02076244 18608de2
	mov      fp, r1                   ; 02076248 01b0a0e1
.loc_0207624C:
	cmp      r1, #0x14                ; 0207624C 140051e3
	bne      .loc_020762B8            ; 02076250 1800001a
	mov      r0, r6                   ; 02076254 0600a0e1
	bl       Sub_02077D3C             ; 02076258 b70600eb
	bl       OsDisableIrq             ; 0207625C 2444feeb
	mov      r7, r0                   ; 02076260 0070a0e1
	mov      r0, r6                   ; 02076264 0600a0e1
	mov      r1, r5                   ; 02076268 0510a0e1
	mov      r2, fp                   ; 0207626C 0b20a0e1
	bl       Sub_02077D90             ; 02076270 c60600eb
	mov      r0, r6                   ; 02076274 0600a0e1
	mov      r1, r4                   ; 02076278 0410a0e1
	bl       Sub_02077EB0             ; 0207627C 0b0700eb
	mov      r1, #1                   ; 02076280 0110a0e3
	mov      r0, #0x13                ; 02076284 1300a0e3
.loc_02076288:
	ldrb     r3, [r5, r0]             ; 02076288 0030d5e7
	ldrb     r2, [r4, r0]             ; 0207628C 0020d4e7
	add      r2, r3, r2               ; 02076290 022083e0
	add      r2, r1, r2               ; 02076294 022081e0
	strb     r2, [r5, r0]             ; 02076298 0020c5e7
	lsr      r1, r2, #8               ; 0207629C 2214a0e1
	subs     r0, r0, #1               ; 020762A0 010050e2
	bpl      .loc_02076288            ; 020762A4 f7ffff5a
	mov      r0, r7                   ; 020762A8 0700a0e1
	str      r2, [sp]                 ; 020762AC 00208de5
	bl       OsRestoreIrq             ; 020762B0 1444feeb
	mov      r1, #0                   ; 020762B4 0010a0e3
.loc_020762B8:
	ldrb     r0, [r4, r1]             ; 020762B8 0100d4e7
	add      r1, r1, #1               ; 020762BC 011081e2
	cmp      r0, #0                   ; 020762C0 000050e3
	strbne   r0, [sl, r8]             ; 020762C4 0800ca17
	addne    r8, r8, #1               ; 020762C8 01808812
	cmp      r8, sb                   ; 020762CC 090058e1
	blt      .loc_0207624C            ; 020762D0 ddffffba
	add      sp, sp, #0x74            ; 020762D4 74d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020762D8 f08fbde8
	.word    0x02169A98          ; 020762DC
	.word    0x02165000          ; 020762E0
	.word    0x02169AA0          ; 020762E4


Sub_020762E8::
; General logic (not yet identified)
; arm at 0x020762E8, 0x78 bytes
; calls: Sub_02077D3C, OsDisableIrq, Sub_02077D90, Sub_02077E48, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020762E8 f8412de9
	sub      sp, sp, #0x5c            ; 020762EC 5cd04de2
	add      r6, sp, #0               ; 020762F0 00608de2
	mov      r8, r0                   ; 020762F4 0080a0e1
	mov      r0, r6                   ; 020762F8 0600a0e1
	mov      r7, r1                   ; 020762FC 0170a0e1
	bl       Sub_02077D3C             ; 02076300 8d0600eb
	bl       OsDisableIrq             ; 02076304 fa43feeb
	ldr      r4, [pc, #0x48]          ; 02076308 48409fe5
	mov      r5, r0                   ; 0207630C 0050a0e1
	mov      r0, r6                   ; 02076310 0600a0e1
	mov      r1, r4                   ; 02076314 0410a0e1
	mov      r2, #0x14                ; 02076318 1420a0e3
	bl       Sub_02077D90             ; 0207631C 9b0600eb
	mov      r1, r8                   ; 02076320 0810a0e1
	mov      r2, r7                   ; 02076324 0720a0e1
	mov      r0, r6                   ; 02076328 0600a0e1
	bl       Sub_02077D90             ; 0207632C 970600eb
	mov      r0, r6                   ; 02076330 0600a0e1
	mov      r1, r4                   ; 02076334 0410a0e1
	bl       Sub_02077E48             ; 02076338 c20600eb
	mov      r0, r5                   ; 0207633C 0500a0e1
	bl       OsRestoreIrq             ; 02076340 f043feeb
	ldr      r0, [pc, #0x10]          ; 02076344 10009fe5
	mov      r1, #1                   ; 02076348 0110a0e3
	strb     r1, [r0]                 ; 0207634C 0010c0e5
	add      sp, sp, #0x5c            ; 02076350 5cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02076354 f881bde8
	.word    0x02169AA0          ; 02076358
	.word    0x02169A98          ; 0207635C


Sub_02076360::
; General logic (not yet identified)
; arm at 0x02076360, 0x158 bytes
; calls: MiCpuFill8, MiCpuCopy8, Sub_0207555C, Sub_02075638, Sub_02075CF4, Sub_02075A6C, Timer_020549C4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02076360 f8472de9
	sub      sp, sp, #4               ; 02076364 04d04de2
	ldr      r1, [pc, #0x140]         ; 02076368 40119fe5
	mov      sb, r0                   ; 0207636C 0090a0e1
	ldr      r1, [r1]                 ; 02076370 001091e5
	mov      r0, #0x83                ; 02076374 8300a0e3
	ldr      r8, [sb, #0xc]           ; 02076378 0c8099e5
	blx      r1                       ; 0207637C 31ff2fe1
	movs     r7, r0                   ; 02076380 0070b0e1
	moveq    r0, #9                   ; 02076384 0900a003
	addeq    sp, sp, #4               ; 02076388 04d08d02
	strbeq   r0, [r8, #0x455]         ; 0207638C 5504c805
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02076390 f887bd08
	mov      r6, #0x14                ; 02076394 1460a0e3
	strb     r6, [r7]                 ; 02076398 0060c7e5
	mov      r4, #3                   ; 0207639C 0340a0e3
	mov      r5, #0                   ; 020763A0 0050a0e3
	strb     r4, [r7, #1]             ; 020763A4 0140c7e5
	strb     r5, [r7, #2]             ; 020763A8 0250c7e5
	strb     r5, [r7, #3]             ; 020763AC 0350c7e5
	mov      r3, #1                   ; 020763B0 0130a0e3
	strb     r3, [r7, #4]             ; 020763B4 0430c7e5
	mov      r1, r5                   ; 020763B8 0510a0e1
	add      r0, r8, #0x1cc           ; 020763BC 730f88e2
	mov      r2, #8                   ; 020763C0 0820a0e3
	strb     r3, [r7, #5]             ; 020763C4 0530c7e5
	bl       MiCpuFill8               ; 020763C8 ee46feeb
	mov      r0, #0x16                ; 020763CC 1600a0e3
	strb     r0, [r7, #6]             ; 020763D0 0600c7e5
	strb     r4, [r7, #7]             ; 020763D4 0740c7e5
	strb     r5, [r7, #8]             ; 020763D8 0850c7e5
	mov      sl, #0x58                ; 020763DC 58a0a0e3
	strb     r5, [r7, #9]             ; 020763E0 0950c7e5
	mov      r4, #0x28                ; 020763E4 2840a0e3
	strb     r4, [r7, #0xa]           ; 020763E8 0a40c7e5
	strb     r6, [r7, #0xb]           ; 020763EC 0b60c7e5
	strb     r5, [r7, #0xc]           ; 020763F0 0c50c7e5
	mov      r2, sl                   ; 020763F4 0a20a0e1
	strb     r5, [r7, #0xd]           ; 020763F8 0d50c7e5
	mov      r3, #0x24                ; 020763FC 2430a0e3
	add      r0, r8, #0x3a4           ; 02076400 e90f88e2
	add      r1, r8, #0x3fc           ; 02076404 ff1f88e2
	strb     r3, [r7, #0xe]           ; 02076408 0e30c7e5
	bl       MiCpuCopy8               ; 0207640C 3b47feeb
	mov      r0, r8                   ; 02076410 0800a0e1
	add      r1, r7, #0xf             ; 02076414 0f1087e2
	mov      r2, r5                   ; 02076418 0520a0e1
	bl       Sub_0207555C             ; 0207641C 4efcffeb
	mov      r2, sl                   ; 02076420 0a20a0e1
	add      r0, r8, #0x3fc           ; 02076424 ff0f88e2
	add      r1, r8, #0x3a4           ; 02076428 e91f88e2
	bl       MiCpuCopy8               ; 0207642C 3347feeb
	mov      r6, #0x5c                ; 02076430 5c60a0e3
	add      r0, r8, #0x2ec           ; 02076434 bb0f88e2
	add      r1, r8, #0x348           ; 02076438 d21f88e2
	mov      r2, r6                   ; 0207643C 0620a0e1
	bl       MiCpuCopy8               ; 02076440 2e47feeb
	mov      r0, r8                   ; 02076444 0800a0e1
	add      r1, r7, #0x1f            ; 02076448 1f1087e2
	mov      r2, r5                   ; 0207644C 0520a0e1
	bl       Sub_02075638             ; 02076450 78fcffeb
	mov      r2, r6                   ; 02076454 0620a0e1
	add      r0, r8, #0x348           ; 02076458 d20f88e2
	add      r1, r8, #0x2ec           ; 0207645C bb1f88e2
	bl       MiCpuCopy8               ; 02076460 2647feeb
	mov      r2, r4                   ; 02076464 0420a0e1
	mov      r0, r8                   ; 02076468 0800a0e1
	add      r1, r7, #0xb             ; 0207646C 0b1087e2
	bl       Sub_02075CF4             ; 02076470 1ffeffeb
	mov      r0, r8                   ; 02076474 0800a0e1
	add      r1, r7, #6               ; 02076478 061087e2
	bl       Sub_02075A6C             ; 0207647C 7afdffeb
	add      r1, r0, #6               ; 02076480 061080e2
	mov      r0, r7                   ; 02076484 0700a0e1
	mov      r2, r5                   ; 02076488 0520a0e1
	mov      r3, r5                   ; 0207648C 0530a0e1
	str      sb, [sp]                 ; 02076490 00908de5
	bl       Timer_020549C4           ; 02076494 4a79ffeb
	ldr      r1, [pc, #0x14]          ; 02076498 14109fe5
	mov      r0, r7                   ; 0207649C 0700a0e1
	ldr      r1, [r1]                 ; 020764A0 001091e5
	blx      r1                       ; 020764A4 31ff2fe1
	add      sp, sp, #4               ; 020764A8 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020764AC f887bde8
	.word    0x02164F9C          ; 020764B0
	.word    0x02164FCC          ; 020764B4


Sub_020764B8::
; Contains a loop
; arm at 0x020764B8, 0x1A0 bytes
; calls: Sub_020740DC, Sub_020761C8, MiCpuCopy8, Timer_02073EDC, Timer_020549C4, Sub_02075CF4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020764B8 f8412de9
	sub      sp, sp, #4               ; 020764BC 04d04de2
	ldr      r1, [pc, #0x184]         ; 020764C0 84119fe5
	mov      r7, r0                   ; 020764C4 0070a0e1
	ldr      r1, [r1]                 ; 020764C8 001091e5
	mov      r0, #0x98                ; 020764CC 9800a0e3
	ldr      r5, [r7, #0xc]           ; 020764D0 0c5097e5
	blx      r1                       ; 020764D4 31ff2fe1
	movs     r6, r0                   ; 020764D8 0060b0e1
	moveq    r0, #9                   ; 020764DC 0900a003
	addeq    sp, sp, #4               ; 020764E0 04d08d02
	strbeq   r0, [r5, #0x455]         ; 020764E4 5504c505
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 020764E8 f881bd08
	mov      r0, #3                   ; 020764EC 0300a0e3
	strb     r0, [r6, #9]             ; 020764F0 0900c6e5
	mov      r4, #0                   ; 020764F4 0040a0e3
	strb     r4, [r6, #0xa]           ; 020764F8 0a40c6e5
	bl       Sub_020740DC             ; 020764FC f6f6ffeb
	lsr      r1, r0, #0x18            ; 02076500 201ca0e1
	strb     r1, [r5, #0x34]          ; 02076504 3410c5e5
	lsr      r1, r0, #0x10            ; 02076508 2018a0e1
	strb     r1, [r5, #0x35]          ; 0207650C 3510c5e5
	lsr      r1, r0, #8               ; 02076510 2014a0e1
	strb     r1, [r5, #0x36]          ; 02076514 3610c5e5
	strb     r0, [r5, #0x37]          ; 02076518 3700c5e5
	add      r0, r5, #0x38            ; 0207651C 380085e2
	mov      r1, #0x1c                ; 02076520 1c10a0e3
	bl       Sub_020761C8             ; 02076524 27ffffeb
	mov      r8, #0x20                ; 02076528 2080a0e3
	mov      r2, r8                   ; 0207652C 0820a0e1
	add      r0, r5, #0x34            ; 02076530 340085e2
	add      r1, r6, #0xb             ; 02076534 0b1086e2
	bl       MiCpuCopy8               ; 02076538 f046feeb
	ldrh     r2, [r7, #0x18]          ; 0207653C b821d7e1
	ldr      r1, [r7, #0x1c]          ; 02076540 1c1097e5
	mov      r0, r5                   ; 02076544 0500a0e1
	bl       Timer_02073EDC           ; 02076548 63f6ffeb
	ldrb     r0, [r5, #0x30]          ; 0207654C 3000d5e5
	cmp      r0, #0                   ; 02076550 000050e3
	strbeq   r4, [r6, #0x2b]          ; 02076554 2b40c605
	addeq    r0, r6, #0x2c            ; 02076558 2c008602
	beq      .loc_02076578            ; 0207655C 0500000a
	mov      r2, r8                   ; 02076560 0820a0e1
	add      r0, r5, #0x74            ; 02076564 740085e2
	add      r1, r6, #0x2c            ; 02076568 2c1086e2
	strb     r8, [r6, #0x2b]          ; 0207656C 2b80c6e5
	bl       MiCpuCopy8               ; 02076570 e246feeb
	add      r0, r6, #0x4c            ; 02076574 4c0086e2
.loc_02076578:
	mov      r4, #0                   ; 02076578 0040a0e3
	strb     r4, [r0]                 ; 0207657C 0040c0e5
	mov      r1, #4                   ; 02076580 0410a0e3
	strb     r1, [r0, #1]             ; 02076584 0110c0e5
	; ptr 0x02151864
	ldr      r2, [pc, #0xc0]          ; 02076588 c0209fe5
	add      r0, r0, #2               ; 0207658C 020080e2
.loc_02076590:
	lsl      r3, r4, #1               ; 02076590 8430a0e1
	ldrh     r1, [r2, r3]             ; 02076594 b31092e1
	add      r4, r4, #1               ; 02076598 014084e2
	cmp      r4, #2                   ; 0207659C 020054e3
	asr      r1, r1, #8               ; 020765A0 4114a0e1
	strb     r1, [r0]                 ; 020765A4 0010c0e5
	ldrh     r1, [r2, r3]             ; 020765A8 b31092e1
	strb     r1, [r0, #1]             ; 020765AC 0110c0e5
	add      r0, r0, #2               ; 020765B0 020080e2
	blo      .loc_02076590            ; 020765B4 f5ffff3a
	mov      r3, #1                   ; 020765B8 0130a0e3
	mov      r2, #0                   ; 020765BC 0020a0e3
	strb     r3, [r0]                 ; 020765C0 0030c0e5
	add      r1, r0, #2               ; 020765C4 021080e2
	sub      r1, r1, r6               ; 020765C8 061041e0
	sub      r4, r1, #5               ; 020765CC 054041e2
	strb     r2, [r0, #1]             ; 020765D0 0120c0e5
	sub      r1, r4, #4               ; 020765D4 041044e2
	mov      r0, #0x16                ; 020765D8 1600a0e3
	strb     r0, [r6]                 ; 020765DC 0000c6e5
	mov      r0, #3                   ; 020765E0 0300a0e3
	strb     r0, [r6, #1]             ; 020765E4 0100c6e5
	strb     r2, [r6, #2]             ; 020765E8 0220c6e5
	asr      r0, r4, #8               ; 020765EC 4404a0e1
	strb     r0, [r6, #3]             ; 020765F0 0300c6e5
	strb     r4, [r6, #4]             ; 020765F4 0440c6e5
	strb     r3, [r6, #5]             ; 020765F8 0530c6e5
	asr      r0, r1, #0x10            ; 020765FC 4108a0e1
	strb     r0, [r6, #6]             ; 02076600 0600c6e5
	asr      r0, r1, #8               ; 02076604 4104a0e1
	strb     r0, [r6, #7]             ; 02076608 0700c6e5
	strb     r1, [r6, #8]             ; 0207660C 0810c6e5
	mov      r0, r6                   ; 02076610 0600a0e1
	mov      r3, r2                   ; 02076614 0230a0e1
	add      r1, r4, #5               ; 02076618 051084e2
	str      r7, [sp]                 ; 0207661C 00708de5
	bl       Timer_020549C4           ; 02076620 e778ffeb
	mov      r0, r5                   ; 02076624 0500a0e1
	mov      r2, r4                   ; 02076628 0420a0e1
	add      r1, r6, #5               ; 0207662C 051086e2
	bl       Sub_02075CF4             ; 02076630 affdffeb
	ldr      r1, [pc, #0x18]          ; 02076634 18109fe5
	mov      r0, r6                   ; 02076638 0600a0e1
	ldr      r1, [r1]                 ; 0207663C 001091e5
	blx      r1                       ; 02076640 31ff2fe1
	add      sp, sp, #4               ; 02076644 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02076648 f881bde8
	.word    0x02164F9C          ; 0207664C
	.word    0x02151864          ; 02076650
	.word    0x02164FCC          ; 02076654


Sub_02076658::
; Contains a loop
; arm at 0x02076658, 0x2B4 bytes
; calls: Timer_020549C4, Sub_020761C8, MiCpuCopy8, Sub_02078D64, Sub_0207413C, Sub_0207873C, Sub_02074184, Sub_02075CF4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02076658 f84f2de9
	sub      sp, sp, #8               ; 0207665C 08d04de2
	mov      sl, r0                   ; 02076660 00a0a0e1
	ldr      r4, [sl, #0xc]           ; 02076664 0c409ae5
	ldrb     r0, [r4, #0x5ac]         ; 02076668 ac05d4e5
	cmp      r0, #0                   ; 0207666C 000050e3
	beq      .loc_0207668C            ; 02076670 0500000a
	mov      r2, #0                   ; 02076674 0020a0e3
	; ptr 0x0211C408
	ldr      r0, [pc, #0x280]         ; 02076678 80029fe5
	mov      r3, r2                   ; 0207667C 0230a0e1
	mov      r1, #7                   ; 02076680 0710a0e3
	str      sl, [sp]                 ; 02076684 00a08de5
	bl       Timer_020549C4           ; 02076688 cd78ffeb
.loc_0207668C:
	mov      r0, #3                   ; 0207668C 0300a0e3
	strb     r0, [r4]                 ; 02076690 0000c4e5
	mov      r0, #0                   ; 02076694 0000a0e3
	strb     r0, [r4, #1]             ; 02076698 0100c4e5
	add      r0, r4, #2               ; 0207669C 020084e2
	mov      r1, #0x2e                ; 020766A0 2e10a0e3
	bl       Sub_020761C8             ; 020766A4 c7feffeb
	ldr      sb, [r4, #0x594]         ; 020766A8 949594e5
	lsl      r0, sb, #1               ; 020766AC 8900a0e1
	add      r1, r0, r0, lsr #31      ; 020766B0 a01f80e0
	ldr      r0, [pc, #0x248]         ; 020766B4 48029fe5
	asr      r7, r1, #1               ; 020766B8 c170a0e1
	ldr      r2, [r0]                 ; 020766BC 002090e5
	mov      r0, sb                   ; 020766C0 0900a0e1
	blx      r2                       ; 020766C4 32ff2fe1
	movs     r8, r0                   ; 020766C8 0080b0e1
	moveq    r0, #9                   ; 020766CC 0900a003
	addeq    sp, sp, #8               ; 020766D0 08d08d02
	strbeq   r0, [r4, #0x455]         ; 020766D4 5504c405
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020766D8 f88fbd08
	mov      r0, #0                   ; 020766DC 0000a0e3
	strb     r0, [r8]                 ; 020766E0 0000c8e5
	mov      r2, #2                   ; 020766E4 0220a0e3
	add      r0, r8, #2               ; 020766E8 020088e2
	sub      r1, sb, #0x33            ; 020766EC 331049e2
	strb     r2, [r8, #1]             ; 020766F0 0120c8e5
	bl       Sub_020761C8             ; 020766F4 b3feffeb
	sub      r3, sb, #0x31            ; 020766F8 313049e2
	mov      r1, #0                   ; 020766FC 0010a0e3
	add      r2, r8, sb               ; 02076700 092088e0
	strb     r1, [r8, r3]             ; 02076704 0310c8e7
	sub      r1, r2, #0x30            ; 02076708 301042e2
	mov      r0, r4                   ; 0207670C 0400a0e1
	mov      r2, #0x30                ; 02076710 3020a0e3
	bl       MiCpuCopy8               ; 02076714 7946feeb
	ldr      r0, [pc, #0x1e4]         ; 02076718 e4019fe5
	ldr      r1, [r0]                 ; 0207671C 001090e5
	lsl      r0, r7, #3               ; 02076720 8701a0e1
	blx      r1                       ; 02076724 31ff2fe1
	movs     r5, r0                   ; 02076728 0050b0e1
	bne      .loc_02076750            ; 0207672C 0700001a
	ldr      r1, [pc, #0x1d0]         ; 02076730 d0119fe5
	mov      r0, r8                   ; 02076734 0800a0e1
	ldr      r1, [r1]                 ; 02076738 001091e5
	blx      r1                       ; 0207673C 31ff2fe1
	mov      r0, #9                   ; 02076740 0900a0e3
	add      sp, sp, #8               ; 02076744 08d08de2
	strb     r0, [r4, #0x455]         ; 02076748 5504c4e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0207674C f88fbde8
.loc_02076750:
	add      r0, r5, r7, lsl #1       ; 02076750 870085e0
	add      fp, r0, r7, lsl #1       ; 02076754 87b080e0
	mov      r1, r8                   ; 02076758 0810a0e1
	mov      r2, sb                   ; 0207675C 0920a0e1
	mov      r3, r7                   ; 02076760 0730a0e1
	str      r0, [sp, #4]             ; 02076764 04008de5
	add      r6, fp, r7, lsl #1       ; 02076768 87608be0
	bl       Sub_02078D64             ; 0207676C 7c0900eb
	add      r1, r4, #0x198           ; 02076770 661f84e2
	ldr      r2, [r4, #0x5a0]         ; 02076774 a02594e5
	mov      r0, fp                   ; 02076778 0b00a0e1
	add      r1, r1, #0x400           ; 0207677C 011b81e2
	mov      r3, r7                   ; 02076780 0730a0e1
	bl       Sub_02078D64             ; 02076784 760900eb
	add      r1, r4, #0x94            ; 02076788 941084e2
	mov      r0, r6                   ; 0207678C 0600a0e1
	add      r1, r1, #0x400           ; 02076790 011b81e2
	mov      r2, sb                   ; 02076794 0920a0e1
	mov      r3, r7                   ; 02076798 0730a0e1
	bl       Sub_02078D64             ; 0207679C 700900eb
	bl       Sub_0207413C             ; 020767A0 65f6ffeb
	str      r6, [sp]                 ; 020767A4 00608de5
	mov      r6, r0                   ; 020767A8 0060a0e1
	ldr      r1, [sp, #4]             ; 020767AC 04109de5
	mov      r2, fp                   ; 020767B0 0b20a0e1
	mov      r3, r7                   ; 020767B4 0730a0e1
	mov      r0, r5                   ; 020767B8 0500a0e1
	bl       Sub_0207873C             ; 020767BC de0700eb
	mov      r0, r6                   ; 020767C0 0600a0e1
	bl       Sub_02074184             ; 020767C4 6ef6ffeb
	ldr      r0, [pc, #0x134]         ; 020767C8 34019fe5
	ldr      r1, [r0]                 ; 020767CC 001090e5
	add      r0, sb, #0x49            ; 020767D0 490089e2
	blx      r1                       ; 020767D4 31ff2fe1
	movs     r6, r0                   ; 020767D8 0060b0e1
	bne      .loc_0207680C            ; 020767DC 0a00001a
	ldr      r6, [pc, #0x120]         ; 020767E0 20619fe5
	mov      r0, r8                   ; 020767E4 0800a0e1
	ldr      r1, [r6]                 ; 020767E8 001096e5
	blx      r1                       ; 020767EC 31ff2fe1
	ldr      r1, [r6]                 ; 020767F0 001096e5
	mov      r0, r5                   ; 020767F4 0500a0e1
	blx      r1                       ; 020767F8 31ff2fe1
	mov      r0, #9                   ; 020767FC 0900a0e3
	add      sp, sp, #8               ; 02076800 08d08de2
	strb     r0, [r4, #0x455]         ; 02076804 5504c4e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02076808 f88fbde8
.loc_0207680C:
	mov      r0, #0x16                ; 0207680C 1600a0e3
	strb     r0, [r6]                 ; 02076810 0000c6e5
	mov      r0, #3                   ; 02076814 0300a0e3
	strb     r0, [r6, #1]             ; 02076818 0100c6e5
	mov      r0, #0                   ; 0207681C 0000a0e3
	add      r1, sb, #4               ; 02076820 041089e2
	strb     r0, [r6, #2]             ; 02076824 0200c6e5
	asr      r0, r1, #8               ; 02076828 4104a0e1
	strb     r0, [r6, #3]             ; 0207682C 0300c6e5
	strb     r1, [r6, #4]             ; 02076830 0410c6e5
	mov      r0, #0x10                ; 02076834 1000a0e3
	strb     r0, [r6, #5]             ; 02076838 0500c6e5
	asr      r0, sb, #0x10            ; 0207683C 4908a0e1
	strb     r0, [r6, #6]             ; 02076840 0600c6e5
	asr      r0, sb, #8               ; 02076844 4904a0e1
	strb     r0, [r6, #7]             ; 02076848 0700c6e5
	strb     sb, [r6, #8]             ; 0207684C 0890c6e5
	tst      sb, #1                   ; 02076850 010019e3
	add      r0, r6, #9               ; 02076854 090086e2
	beq      .loc_02076874            ; 02076858 0500000a
	add      r0, sb, sb, lsr #31      ; 0207685C a90f89e0
	asr      r0, r0, #1               ; 02076860 c000a0e1
	lsl      r0, r0, #1               ; 02076864 8000a0e1
	ldrh     r1, [r5, r0]             ; 02076868 b01095e1
	add      r0, r6, #0xa             ; 0207686C 0a0086e2
	strb     r1, [r6, #9]             ; 02076870 0910c6e5
.loc_02076874:
	add      r1, sb, sb, lsr #31      ; 02076874 a91f89e0
	asr      r1, r1, #1               ; 02076878 c110a0e1
	subs     r3, r1, #1               ; 0207687C 013051e2
	bmi      .loc_020768A8            ; 02076880 0800004a
.loc_02076884:
	lsl      r2, r3, #1               ; 02076884 8320a0e1
	ldrh     r1, [r5, r2]             ; 02076888 b21095e1
	subs     r3, r3, #1               ; 0207688C 013053e2
	asr      r1, r1, #8               ; 02076890 4114a0e1
	strb     r1, [r0]                 ; 02076894 0010c0e5
	ldrh     r1, [r5, r2]             ; 02076898 b21095e1
	strb     r1, [r0, #1]             ; 0207689C 0110c0e5
	add      r0, r0, #2               ; 020768A0 020080e2
	bpl      .loc_02076884            ; 020768A4 f6ffff5a
.loc_020768A8:
	mov      r2, #0                   ; 020768A8 0020a0e3
	mov      r0, r6                   ; 020768AC 0600a0e1
	mov      r3, r2                   ; 020768B0 0230a0e1
	add      r1, sb, #9               ; 020768B4 091089e2
	str      sl, [sp]                 ; 020768B8 00a08de5
	bl       Timer_020549C4           ; 020768BC 4078ffeb
	mov      r0, r4                   ; 020768C0 0400a0e1
	add      r1, r6, #5               ; 020768C4 051086e2
	add      r2, sb, #4               ; 020768C8 042089e2
	bl       Sub_02075CF4             ; 020768CC 08fdffeb
	ldr      r4, [pc, #0x30]          ; 020768D0 30409fe5
	mov      r0, r6                   ; 020768D4 0600a0e1
	ldr      r1, [r4]                 ; 020768D8 001094e5
	blx      r1                       ; 020768DC 31ff2fe1
	ldr      r1, [r4]                 ; 020768E0 001094e5
	mov      r0, r5                   ; 020768E4 0500a0e1
	blx      r1                       ; 020768E8 31ff2fe1
	ldr      r1, [r4]                 ; 020768EC 001094e5
	mov      r0, r8                   ; 020768F0 0800a0e1
	blx      r1                       ; 020768F4 31ff2fe1
	add      sp, sp, #8               ; 020768F8 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020768FC f88fbde8
	.word    0x0211C408          ; 02076900
	.word    0x02164F9C          ; 02076904
	.word    0x02164FCC          ; 02076908


Sub_0207690C::
; General logic (not yet identified)
; arm at 0x0207690C, 0x30 bytes
; calls: Sub_02076038
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0207690C 10402de9
	mov      r4, r0                   ; 02076910 0040a0e1
	bl       Sub_02076038             ; 02076914 c7fdffeb
	cmp      r0, #7                   ; 02076918 070050e3
	movne    r0, #1                   ; 0207691C 0100a013
	popne    {r4, pc}                 ; 02076920 1080bd18
	mov      r0, r4                   ; 02076924 0400a0e1
	bl       Sub_02076038             ; 02076928 c2fdffeb
	cmp      r0, #6                   ; 0207692C 060050e3
	movne    r0, #1                   ; 02076930 0100a013
	moveq    r0, #0                   ; 02076934 0000a003
	pop      {r4, pc}                 ; 02076938 1080bde8


Sub_0207693C::
; Contains a loop
; arm at 0x0207693C, 0xCC bytes
; calls: Sub_020764B8, Sub_02076038, Sub_02075368, Sub_0207690C, Sub_02076360, Sub_02076658, Sub_02075304, Timer_02073F80
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0207693C 38402de9
	mov      r5, r0                   ; 02076940 0050a0e1
	ldr      r4, [r5, #0xc]           ; 02076944 0c4095e5
	bl       Sub_020764B8             ; 02076948 dafeffeb
.loc_0207694C:
	mov      r0, r5                   ; 0207694C 0500a0e1
	bl       Sub_02076038             ; 02076950 b8fdffeb
	cmp      r0, #9                   ; 02076954 090050e3
	moveq    r0, #1                   ; 02076958 0100a003
	popeq    {r3, r4, r5, pc}         ; 0207695C 3880bd08
	cmp      r0, #4                   ; 02076960 040050e3
	beq      .loc_02076974            ; 02076964 0200000a
	ldrb     r0, [r4, #0x31]          ; 02076968 3100d4e5
	cmp      r0, #0                   ; 0207696C 000050e3
	beq      .loc_0207694C            ; 02076970 f5ffff0a
.loc_02076974:
	ldrb     r0, [r4, #0x31]          ; 02076974 3100d4e5
	cmp      r0, #0                   ; 02076978 000050e3
	beq      .loc_020769A8            ; 0207697C 0900000a
	mov      r0, r4                   ; 02076980 0400a0e1
	bl       Sub_02075368             ; 02076984 77faffeb
	mov      r0, r5                   ; 02076988 0500a0e1
	bl       Sub_0207690C             ; 0207698C deffffeb
	cmp      r0, #0                   ; 02076990 000050e3
	movne    r0, #1                   ; 02076994 0100a013
	popne    {r3, r4, r5, pc}         ; 02076998 3880bd18
	mov      r0, r5                   ; 0207699C 0500a0e1
	bl       Sub_02076360             ; 020769A0 6efeffeb
	b        .loc_020769F8            ; 020769A4 130000ea
.loc_020769A8:
	mov      r0, r5                   ; 020769A8 0500a0e1
	bl       Sub_02076658             ; 020769AC 29ffffeb
	mov      r0, r4                   ; 020769B0 0400a0e1
	bl       Sub_02075304             ; 020769B4 52faffeb
	ldrb     r0, [r4, #0x30]          ; 020769B8 3000d4e5
	cmp      r0, #0                   ; 020769BC 000050e3
	beq      .loc_020769D4            ; 020769C0 0300000a
	ldrh     r2, [r5, #0x18]          ; 020769C4 b821d5e1
	ldr      r1, [r5, #0x1c]          ; 020769C8 1c1095e5
	mov      r0, r4                   ; 020769CC 0400a0e1
	bl       Timer_02073F80           ; 020769D0 6af5ffeb
.loc_020769D4:
	mov      r0, r4                   ; 020769D4 0400a0e1
	bl       Sub_02075368             ; 020769D8 62faffeb
	mov      r0, r5                   ; 020769DC 0500a0e1
	bl       Sub_02076360             ; 020769E0 5efeffeb
	mov      r0, r5                   ; 020769E4 0500a0e1
	bl       Sub_0207690C             ; 020769E8 c7ffffeb
	cmp      r0, #0                   ; 020769EC 000050e3
	movne    r0, #1                   ; 020769F0 0100a013
	popne    {r3, r4, r5, pc}         ; 020769F4 3880bd18
.loc_020769F8:
	mov      r0, #8                   ; 020769F8 0800a0e3
	strb     r0, [r4, #0x455]         ; 020769FC 5504c4e5
	mov      r0, #0                   ; 02076A00 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02076A04 3880bde8


Sub_02076A08::
; General logic (not yet identified)
; arm at 0x02076A08, 0x54 bytes
; calls: Sub_020543DC, Sub_02077D3C, Sub_02077490, Sub_0207693C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02076A08 38402de9
	mov      r5, r0                   ; 02076A0C 0050a0e1
	ldrb     r1, [r5, #8]             ; 02076A10 0810d5e5
	ldr      r4, [r5, #0xc]           ; 02076A14 0c4095e5
	cmp      r1, #4                   ; 02076A18 040051e3
	beq      .loc_02076A30            ; 02076A1C 0300000a
	bl       Sub_020543DC             ; 02076A20 6d76ffeb
	cmp      r0, #0                   ; 02076A24 000050e3
	movne    r0, #1                   ; 02076A28 0100a013
	popne    {r3, r4, r5, pc}         ; 02076A2C 3880bd18
.loc_02076A30:
	mov      r1, #0                   ; 02076A30 0010a0e3
	strb     r1, [r4, #0x455]         ; 02076A34 5514c4e5
	str      r1, [r4, #0x1d4]         ; 02076A38 d41184e5
	add      r0, r4, #0x2ec           ; 02076A3C bb0f84e2
	strb     r1, [r4, #0x454]         ; 02076A40 5414c4e5
	bl       Sub_02077D3C             ; 02076A44 bc0400eb
	add      r0, r4, #0x3a4           ; 02076A48 e90f84e2
	bl       Sub_02077490             ; 02076A4C 8f0200eb
	mov      r0, r5                   ; 02076A50 0500a0e1
	bl       Sub_0207693C             ; 02076A54 b8ffffeb
	pop      {r3, r4, r5, pc}         ; 02076A58 3880bde8


Sub_02076A5C::
; Contains a loop
; arm at 0x02076A5C, 0xD8 bytes
; calls: Sub_02075C88, Sub_02075D20, Sub_02076038
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02076A5C 70402de9
	mov      r5, r1                   ; 02076A60 0150a0e1
	ldr      r4, [r5, #0xc]           ; 02076A64 0c4095e5
	mov      r6, r0                   ; 02076A68 0060a0e1
	ldr      ip, [r4, #0x824]         ; 02076A6C 24c894e5
	cmp      ip, #0                   ; 02076A70 00005ce3
	beq      .loc_02076AE0            ; 02076A74 1900000a
	ldrb     r0, [r4, #0x456]         ; 02076A78 5604d4e5
	cmp      r0, #0                   ; 02076A7C 000050e3
	bne      .loc_02076AE0            ; 02076A80 1600001a
	ldr      r3, [r4, #0x82c]         ; 02076A84 2c3894e5
	ldr      r1, [r4, #0x828]         ; 02076A88 281894e5
	mov      r2, r5                   ; 02076A8C 0520a0e1
	add      r0, ip, r3               ; 02076A90 03008ce0
	sub      r1, r1, r3               ; 02076A94 031041e0
	bl       Sub_02075C88             ; 02076A98 7afcffeb
	cmp      r0, #0                   ; 02076A9C 000050e3
	beq      .loc_02076AC4            ; 02076AA0 0700000a
	ldr      r1, [pc, #0x84]          ; 02076AA4 84109fe5
	ldr      r0, [r4, #0x824]         ; 02076AA8 240894e5
	ldr      r1, [r1]                 ; 02076AAC 001091e5
	blx      r1                       ; 02076AB0 31ff2fe1
	mov      r0, #0                   ; 02076AB4 0000a0e3
	str      r0, [r4, #0x824]         ; 02076AB8 240884e5
	str      r0, [r6]                 ; 02076ABC 000086e5
	pop      {r4, r5, r6, pc}         ; 02076AC0 7080bde8
.loc_02076AC4:
	ldr      r1, [r4, #0x824]         ; 02076AC4 241894e5
	mov      r0, r4                   ; 02076AC8 0400a0e1
	bl       Sub_02075D20             ; 02076ACC 93fcffeb
	ldrb     r0, [r4, #0x456]         ; 02076AD0 5604d4e5
	cmp      r0, #0                   ; 02076AD4 000050e3
	moveq    r0, #0                   ; 02076AD8 0000a003
	streq    r0, [r4, #0x824]         ; 02076ADC 24088405
.loc_02076AE0:
	ldr      r0, [r4, #0x824]         ; 02076AE0 240894e5
	cmp      r0, #0                   ; 02076AE4 000050e3
	bne      .loc_02076B10            ; 02076AE8 0800001a
.loc_02076AEC:
	mov      r0, r5                   ; 02076AEC 0500a0e1
	bl       Sub_02076038             ; 02076AF0 50fdffeb
	cmp      r0, #9                   ; 02076AF4 090050e3
	moveq    r0, #0                   ; 02076AF8 0000a003
	streq    r0, [r6]                 ; 02076AFC 00008605
	popeq    {r4, r5, r6, pc}         ; 02076B00 7080bd08
	ldr      r0, [r4, #0x824]         ; 02076B04 240894e5
	cmp      r0, #0                   ; 02076B08 000050e3
	beq      .loc_02076AEC            ; 02076B0C f6ffff0a
.loc_02076B10:
	ldr      r1, [r4, #0x828]         ; 02076B10 281894e5
	ldr      r0, [r4, #0x82c]         ; 02076B14 2c0894e5
	sub      r0, r1, r0               ; 02076B18 000041e0
	str      r0, [r6]                 ; 02076B1C 000086e5
	ldr      r1, [r4, #0x824]         ; 02076B20 241894e5
	ldr      r0, [r4, #0x82c]         ; 02076B24 2c0894e5
	add      r0, r1, r0               ; 02076B28 000081e0
	pop      {r4, r5, r6, pc}         ; 02076B2C 7080bde8
	.word    0x02164FCC          ; 02076B30


Sub_02076B34::
; Leaf function (calls nothing)
; arm at 0x02076B34, 0x50 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02076B34 10402de9
	ldr      r4, [r1, #0xc]           ; 02076B38 0c4091e5
	ldr      r2, [r4, #0x828]         ; 02076B3C 282894e5
	ldr      r1, [r4, #0x82c]         ; 02076B40 2c1894e5
	sub      r2, r2, r1               ; 02076B44 012042e0
	cmp      r0, r2                   ; 02076B48 020050e1
	blo      .loc_02076B74            ; 02076B4C 0800003a
	ldr      r0, [r4, #0x824]         ; 02076B50 240894e5
	cmp      r0, #0                   ; 02076B54 000050e3
	beq      .loc_02076B68            ; 02076B58 0200000a
	ldr      r1, [pc, #0x1c]          ; 02076B5C 1c109fe5
	ldr      r1, [r1]                 ; 02076B60 001091e5
	blx      r1                       ; 02076B64 31ff2fe1
.loc_02076B68:
	mov      r0, #0                   ; 02076B68 0000a0e3
	str      r0, [r4, #0x824]         ; 02076B6C 240884e5
	pop      {r4, pc}                 ; 02076B70 1080bde8
.loc_02076B74:
	add      r0, r1, r0               ; 02076B74 000081e0
	str      r0, [r4, #0x82c]         ; 02076B78 2c0884e5
	pop      {r4, pc}                 ; 02076B7C 1080bde8
	.word    0x02164FCC          ; 02076B80


Sub_02076B84::
; General logic (not yet identified)
; arm at 0x02076B84, 0x144 bytes
; calls: Sub_02054644, MiCpuCopy8, Sub_02054740, Sub_02075D20
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02076B84 78402de9
	sub      sp, sp, #4               ; 02076B88 04d04de2
	mov      r5, r0                   ; 02076B8C 0050a0e1
	ldr      r4, [r5, #0xc]           ; 02076B90 0c4095e5
	ldr      r0, [r4, #0x824]         ; 02076B94 240894e5
	cmp      r0, #0                   ; 02076B98 000050e3
	ldr      r0, [r5, #0x50]          ; 02076B9C 500095e5
	bne      .loc_02076C24            ; 02076BA0 1f00001a
	cmp      r0, #5                   ; 02076BA4 050050e3
	addlo    sp, sp, #4               ; 02076BA8 04d08d32
	poplo    {r3, r4, r5, r6, pc}     ; 02076BAC 7880bd38
	add      r0, sp, #0               ; 02076BB0 00008de2
	mov      r1, r5                   ; 02076BB4 0510a0e1
	bl       Sub_02054644             ; 02076BB8 a176ffeb
	ldrb     r2, [r0, #3]             ; 02076BBC 0320d0e5
	ldrb     r0, [r0, #4]             ; 02076BC0 0400d0e5
	ldr      r1, [pc, #0xf4]          ; 02076BC4 f4109fe5
	add      r0, r0, r2, lsl #8       ; 02076BC8 020480e0
	add      r0, r0, #5               ; 02076BCC 050080e2
	str      r0, [sp]                 ; 02076BD0 00008de5
	cmp      r0, r1                   ; 02076BD4 010050e1
	movhi    r0, #9                   ; 02076BD8 0900a083
	addhi    sp, sp, #4               ; 02076BDC 04d08d82
	strbhi   r0, [r4, #0x455]         ; 02076BE0 5504c485
	pophi    {r3, r4, r5, r6, pc}     ; 02076BE4 7880bd88
	ldr      r1, [pc, #0xd4]          ; 02076BE8 d4109fe5
	ldr      r1, [r1]                 ; 02076BEC 001091e5
	blx      r1                       ; 02076BF0 31ff2fe1
	cmp      r0, #0                   ; 02076BF4 000050e3
	str      r0, [r4, #0x824]         ; 02076BF8 240884e5
	moveq    r0, #9                   ; 02076BFC 0900a003
	addeq    sp, sp, #4               ; 02076C00 04d08d02
	strbeq   r0, [r4, #0x455]         ; 02076C04 5504c405
	popeq    {r3, r4, r5, r6, pc}     ; 02076C08 7880bd08
	ldr      r1, [sp]                 ; 02076C0C 00109de5
	mov      r0, #0                   ; 02076C10 0000a0e3
	str      r1, [r4, #0x828]         ; 02076C14 281884e5
	str      r0, [r4, #0x82c]         ; 02076C18 2c0884e5
	strb     r0, [r4, #0x456]         ; 02076C1C 5604c4e5
	b        .loc_02076C30            ; 02076C20 020000ea
.loc_02076C24:
	cmp      r0, #0                   ; 02076C24 000050e3
	addeq    sp, sp, #4               ; 02076C28 04d08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02076C2C 7880bd08
.loc_02076C30:
	add      r0, sp, #0               ; 02076C30 00008de2
	mov      r1, r5                   ; 02076C34 0510a0e1
	bl       Sub_02054644             ; 02076C38 8176ffeb
	ldr      r3, [r4, #0x828]         ; 02076C3C 283894e5
	ldr      r2, [r4, #0x82c]         ; 02076C40 2c2894e5
	ldr      r1, [sp]                 ; 02076C44 00109de5
	sub      r2, r3, r2               ; 02076C48 022043e0
	cmp      r1, r2                   ; 02076C4C 020051e1
	strhs    r2, [sp]                 ; 02076C50 00208d25
	movhs    r6, #1                   ; 02076C54 0160a023
	ldr      r3, [r4, #0x824]         ; 02076C58 243894e5
	ldr      r1, [r4, #0x82c]         ; 02076C5C 2c1894e5
	ldr      r2, [sp]                 ; 02076C60 00209de5
	add      r1, r3, r1               ; 02076C64 011083e0
	movlo    r6, #0                   ; 02076C68 0060a033
	bl       MiCpuCopy8               ; 02076C6C 2345feeb
	ldr      r0, [sp]                 ; 02076C70 00009de5
	mov      r1, r5                   ; 02076C74 0510a0e1
	bl       Sub_02054740             ; 02076C78 b076ffeb
	cmp      r6, #0                   ; 02076C7C 000056e3
	beq      .loc_02076CA8            ; 02076C80 0800000a
	ldr      r1, [r4, #0x824]         ; 02076C84 241894e5
	mov      r0, r4                   ; 02076C88 0400a0e1
	bl       Sub_02075D20             ; 02076C8C 23fcffeb
	ldrb     r0, [r4, #0x456]         ; 02076C90 5604d4e5
	add      sp, sp, #4               ; 02076C94 04d08de2
	cmp      r0, #0                   ; 02076C98 000050e3
	moveq    r0, #0                   ; 02076C9C 0000a003
	streq    r0, [r4, #0x824]         ; 02076CA0 24088405
	pop      {r3, r4, r5, r6, pc}     ; 02076CA4 7880bde8
.loc_02076CA8:
	ldr      r1, [r4, #0x82c]         ; 02076CA8 2c1894e5
	ldr      r0, [sp]                 ; 02076CAC 00009de5
	add      r0, r1, r0               ; 02076CB0 000081e0
	str      r0, [r4, #0x82c]         ; 02076CB4 2c0884e5
	add      sp, sp, #4               ; 02076CB8 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02076CBC 7880bde8
	.word    0x00004805          ; 02076CC0
	.word    0x02164F9C          ; 02076CC4


Sub_02076CC8::
; General logic (not yet identified)
; arm at 0x02076CC8, 0x78 bytes
; calls: Sub_02076B84
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02076CC8 38402de9
	mov      r5, r0                   ; 02076CCC 0050a0e1
	ldr      r4, [r5, #0xc]           ; 02076CD0 0c4095e5
	ldr      r0, [r4, #0x824]         ; 02076CD4 240894e5
	cmp      r0, #0                   ; 02076CD8 000050e3
	ldrbne   r0, [r4, #0x456]         ; 02076CDC 5604d415
	cmpne    r0, #0                   ; 02076CE0 00005013
	bne      .loc_02076CF0            ; 02076CE4 0100001a
	mov      r0, r5                   ; 02076CE8 0500a0e1
	bl       Sub_02076B84             ; 02076CEC a4ffffeb
.loc_02076CF0:
	ldr      r1, [r4, #0x824]         ; 02076CF0 241894e5
	cmp      r1, #0                   ; 02076CF4 000051e3
	ldrbne   r0, [r4, #0x456]         ; 02076CF8 5604d415
	cmpne    r0, #0                   ; 02076CFC 00005013
	ldrne    r1, [r4, #0x828]         ; 02076D00 28189415
	ldrne    r0, [r4, #0x82c]         ; 02076D04 2c089415
	subne    r0, r1, r0               ; 02076D08 00004110
	popne    {r3, r4, r5, pc}         ; 02076D0C 3880bd18
	cmp      r1, #0                   ; 02076D10 000051e3
	bne      .loc_02076D38            ; 02076D14 0700001a
	ldrb     r0, [r5, #8]             ; 02076D18 0800d5e5
	cmp      r0, #4                   ; 02076D1C 040050e3
	bne      .loc_02076D30            ; 02076D20 0200001a
	ldrb     r0, [r4, #0x455]         ; 02076D24 5504d4e5
	cmp      r0, #9                   ; 02076D28 090050e3
	bne      .loc_02076D38            ; 02076D2C 0100001a
.loc_02076D30:
	mvn      r0, #0                   ; 02076D30 0000e0e3
	pop      {r3, r4, r5, pc}         ; 02076D34 3880bde8
.loc_02076D38:
	mov      r0, #0                   ; 02076D38 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02076D3C 3880bde8


Timer_02076D40::
; Contains a loop
; arm at 0x02076D40, 0x138 bytes, class: timer
; calls: MiCpuCopy8, Sub_02075A6C, Timer_020549C4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02076D40 f04f2de9
	sub      sp, sp, #0xc             ; 02076D44 0cd04de2
	ldr      r4, [sp, #0x30]          ; 02076D48 30409de5
	mov      sb, r1                   ; 02076D4C 0190a0e1
	mov      r1, r4                   ; 02076D50 0410a0e1
	ldr      r1, [r1, #0xc]           ; 02076D54 0c1091e5
	mov      sl, r0                   ; 02076D58 00a0a0e1
	mov      r0, #0                   ; 02076D5C 0000a0e3
	str      r4, [sp, #0x30]          ; 02076D60 30408de5
	str      r1, [sp, #8]             ; 02076D64 08108de5
	mov      r8, r2                   ; 02076D68 0280a0e1
	add      r5, sb, r3               ; 02076D6C 035089e0
	str      r0, [sp, #4]             ; 02076D70 04008de5
.loc_02076D74:
	ldr      r0, [pc, #0xf0]          ; 02076D74 f0009fe5
	ldr      r1, [pc, #0xf0]          ; 02076D78 f0109fe5
	mov      r6, r0                   ; 02076D7C 0060a0e1
	cmp      r5, r0                   ; 02076D80 000055e1
	movle    r6, r5                   ; 02076D84 0560a0d1
	ldr      r1, [r1]                 ; 02076D88 001091e5
	add      r0, r6, #0x19            ; 02076D8C 190086e2
	blx      r1                       ; 02076D90 31ff2fe1
	movs     r4, r0                   ; 02076D94 0040b0e1
	beq      .loc_02076E60            ; 02076D98 3000000a
	mov      r7, r6                   ; 02076D9C 0670a0e1
	cmp      sb, r6                   ; 02076DA0 060059e1
	movlo    r7, sb                   ; 02076DA4 0970a031
	mov      r0, sl                   ; 02076DA8 0a00a0e1
	add      r1, r4, #5               ; 02076DAC 051084e2
	mov      r2, r7                   ; 02076DB0 0720a0e1
	sub      fp, r6, r7               ; 02076DB4 07b046e0
	bl       MiCpuCopy8               ; 02076DB8 d044feeb
	add      r1, r4, #5               ; 02076DBC 051084e2
	mov      r0, r8                   ; 02076DC0 0800a0e1
	add      r1, r1, r7               ; 02076DC4 071081e0
	mov      r2, fp                   ; 02076DC8 0b20a0e1
	add      sl, sl, r7               ; 02076DCC 07a08ae0
	sub      sb, sb, r7               ; 02076DD0 079049e0
	bl       MiCpuCopy8               ; 02076DD4 c944feeb
	mov      r0, #0x17                ; 02076DD8 1700a0e3
	strb     r0, [r4]                 ; 02076DDC 0000c4e5
	mov      r0, #3                   ; 02076DE0 0300a0e3
	strb     r0, [r4, #1]             ; 02076DE4 0100c4e5
	mov      r0, #0                   ; 02076DE8 0000a0e3
	strb     r0, [r4, #2]             ; 02076DEC 0200c4e5
	asr      r0, r6, #8               ; 02076DF0 4604a0e1
	strb     r0, [r4, #3]             ; 02076DF4 0300c4e5
	ldr      r0, [sp, #8]             ; 02076DF8 08009de5
	mov      r1, r4                   ; 02076DFC 0410a0e1
	add      r8, r8, fp               ; 02076E00 0b8088e0
	strb     r6, [r4, #4]             ; 02076E04 0460c4e5
	bl       Sub_02075A6C             ; 02076E08 17fbffeb
	ldr      r1, [sp, #0x30]          ; 02076E0C 30109de5
	mov      r7, r0                   ; 02076E10 0070a0e1
	mov      r2, #0                   ; 02076E14 0020a0e3
	str      r1, [sp]                 ; 02076E18 00108de5
	mov      r0, r4                   ; 02076E1C 0400a0e1
	mov      r1, r7                   ; 02076E20 0710a0e1
	mov      r3, r2                   ; 02076E24 0230a0e1
	bl       Timer_020549C4           ; 02076E28 e576ffeb
	cmp      r0, r7                   ; 02076E2C 070050e1
	ldr      r1, [pc, #0x3c]          ; 02076E30 3c109fe5
	mov      r0, r4                   ; 02076E34 0400a0e1
	ldr      r1, [r1]                 ; 02076E38 001091e5
	movlo    r6, #0                   ; 02076E3C 0060a033
	blx      r1                       ; 02076E40 31ff2fe1
	ldr      r0, [sp, #4]             ; 02076E44 04009de5
	subs     r5, r5, r6               ; 02076E48 065055e0
	add      r0, r0, r6               ; 02076E4C 060080e0
	str      r0, [sp, #4]             ; 02076E50 04008de5
	beq      .loc_02076E60            ; 02076E54 0100000a
	cmp      r6, #0                   ; 02076E58 000056e3
	bne      .loc_02076D74            ; 02076E5C c4ffff1a
.loc_02076E60:
	ldr      r0, [sp, #4]             ; 02076E60 04009de5
	add      sp, sp, #0xc             ; 02076E64 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02076E68 f08fbde8
	.word    0x00000B4F          ; 02076E6C
	.word    0x02164F9C          ; 02076E70
	.word    0x02164FCC          ; 02076E74


Timer_02076E78::
; General logic (not yet identified)
; arm at 0x02076E78, 0x84 bytes, class: timer
; calls: Sub_02075A6C, Timer_020549C4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02076E78 f8402de9
	sub      sp, sp, #0x20            ; 02076E7C 20d04de2
	mov      r5, r0                   ; 02076E80 0050a0e1
	ldr      r4, [r5, #0xc]           ; 02076E84 0c4095e5
	ldrb     r0, [r4, #0x455]         ; 02076E88 5504d4e5
	cmp      r0, #8                   ; 02076E8C 080050e3
	bne      .loc_02076EEC            ; 02076E90 1500001a
	add      r6, sp, #4               ; 02076E94 04608de2
	mov      r7, #0                   ; 02076E98 0070a0e3
	mov      lr, #0x15                ; 02076E9C 15e0a0e3
	mov      ip, #3                   ; 02076EA0 03c0a0e3
	mov      r3, #2                   ; 02076EA4 0230a0e3
	mov      r2, #1                   ; 02076EA8 0120a0e3
	mov      r0, r4                   ; 02076EAC 0400a0e1
	mov      r1, r6                   ; 02076EB0 0610a0e1
	strb     lr, [sp, #4]             ; 02076EB4 04e0cde5
	strb     ip, [sp, #5]             ; 02076EB8 05c0cde5
	strb     r7, [sp, #6]             ; 02076EBC 0670cde5
	strb     r7, [sp, #7]             ; 02076EC0 0770cde5
	strb     r3, [sp, #8]             ; 02076EC4 0830cde5
	strb     r2, [sp, #9]             ; 02076EC8 0920cde5
	strb     r7, [sp, #0xa]           ; 02076ECC 0a70cde5
	bl       Sub_02075A6C             ; 02076ED0 e5faffeb
	mov      r1, r0                   ; 02076ED4 0010a0e1
	mov      r0, r6                   ; 02076ED8 0600a0e1
	mov      r2, r7                   ; 02076EDC 0720a0e1
	mov      r3, r7                   ; 02076EE0 0730a0e1
	str      r5, [sp]                 ; 02076EE4 00508de5
	bl       Timer_020549C4           ; 02076EE8 b576ffeb
.loc_02076EEC:
	mov      r0, #0                   ; 02076EEC 0000a0e3
	strb     r0, [r4, #0x455]         ; 02076EF0 5504c4e5
	add      sp, sp, #0x20            ; 02076EF4 20d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02076EF8 f880bde8


Sub_02076EFC::
; Leaf function (calls nothing)
; arm at 0x02076EFC, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02076EFC 10402de9
	ldr      r4, [r0, #0xc]           ; 02076F00 0c4090e5
	mov      r0, #0                   ; 02076F04 0000a0e3
	strb     r0, [r4, #0x455]         ; 02076F08 5504c4e5
	ldr      r0, [r4, #0x824]         ; 02076F0C 240894e5
	cmp      r0, #0                   ; 02076F10 000050e3
	beq      .loc_02076F24            ; 02076F14 0200000a
	ldr      r1, [pc, #0x10]          ; 02076F18 10109fe5
	ldr      r1, [r1]                 ; 02076F1C 001091e5
	blx      r1                       ; 02076F20 31ff2fe1
.loc_02076F24:
	mov      r0, #0                   ; 02076F24 0000a0e3
	str      r0, [r4, #0x824]         ; 02076F28 240884e5
	pop      {r4, pc}                 ; 02076F2C 1080bde8
	.word    0x02164FCC          ; 02076F30


WifiNet_02076F34::
; References strings: "[SDK+UBIQUITOUS:SSL]"
; arm at 0x02076F34, 0x30 bytes, class: wifi_net
; calls: Thunk_02000B64
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02076F34 10402de9
	mov      r4, r0                   ; 02076F38 0040a0e1
	; string "[SDK+UBIQUITOUS:SSL]"
	ldr      r0, [pc, #0x18]          ; 02076F3C 18009fe5
	bl       Thunk_02000B64           ; 02076F40 0727feeb
	; ptr 0x0215C1E0
	ldr      r0, [pc, #0x14]          ; 02076F44 14009fe5
	ldr      r0, [r0, #4]             ; 02076F48 040090e5
	ldr      r0, [r0, #0xa4]          ; 02076F4C a40090e5
	cmp      r0, #0                   ; 02076F50 000050e3
	strbne   r4, [r0, #9]             ; 02076F54 0940c015
	pop      {r4, pc}                 ; 02076F58 1080bde8
	; ptr to string "[SDK+UBIQUITOUS:SSL]"
	.word    0x02000C44          ; 02076F5C
	.word    0x0215C1E0          ; 02076F60

