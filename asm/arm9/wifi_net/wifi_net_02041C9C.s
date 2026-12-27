; wifi_net/wifi_net_02041C9C.s  0x02041C9C-0x02042208  (wifi_net)
; Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings). Categories are heuristic.

	.text


Gamespy_02041C9C::
; References strings: "Out of memory." | "There was an error creating a socket." | "There was an error making a socket non-b"
; arm at 0x02041C9C, 0x1F4 bytes, class: wifi_net
; calls: Sub_02035FB4, Sub_02044AEC, Sub_02035304, Sub_02044AC8, Sub_0203B9A8, Socket_020355CC, Sub_02073814, Sub_02035398 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02041C9C f0472de9
	sub      sp, sp, #8               ; 02041CA0 08d04de2
	mov      sb, r1                   ; 02041CA4 0190a0e1
	ldr      r8, [sb, #4]             ; 02041CA8 048099e5
	mov      r1, #0x1000              ; 02041CAC 011aa0e3
	mov      sl, r0                   ; 02041CB0 00a0a0e1
	str      r1, [r8, #0xc]           ; 02041CB4 0c1088e5
	add      r0, r1, #1               ; 02041CB8 010081e2
	bl       Sub_02035FB4             ; 02041CBC bcd0ffeb
	str      r0, [r8, #8]             ; 02041CC0 080088e5
	cmp      r0, #0                   ; 02041CC4 000050e3
	bne      .loc_02041CE4            ; 02041CC8 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x1a0]         ; 02041CCC a0119fe5
	mov      r0, sl                   ; 02041CD0 0a00a0e1
	bl       Sub_02044AEC             ; 02041CD4 840b00eb
	add      sp, sp, #8               ; 02041CD8 08d08de2
	mov      r0, #1                   ; 02041CDC 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02041CE0 f087bde8
.loc_02041CE4:
	mov      r7, #2                   ; 02041CE4 0270a0e3
	mov      r6, #1                   ; 02041CE8 0160a0e3
	mov      r5, #0                   ; 02041CEC 0050a0e3
	mov      r0, r7                   ; 02041CF0 0700a0e1
	mov      r1, r6                   ; 02041CF4 0610a0e1
	mov      r2, r5                   ; 02041CF8 0520a0e1
	bl       Sub_02035304             ; 02041CFC 80cdffeb
	sub      r1, r5, #1               ; 02041D00 011045e2
	str      r0, [r8, #4]             ; 02041D04 040088e5
	cmp      r0, r1                   ; 02041D08 010050e1
	bne      .loc_02041D40            ; 02041D0C 0b00001a
	; string "There was an error creating a socket."
	ldr      r2, [pc, #0x160]         ; 02041D10 60219fe5
	mov      r0, sl                   ; 02041D14 0a00a0e1
	mov      r1, #5                   ; 02041D18 0510a0e3
	bl       Sub_02044AC8             ; 02041D1C 690b00eb
	mov      r4, #3                   ; 02041D20 0340a0e3
	mov      r0, sl                   ; 02041D24 0a00a0e1
	mov      r1, r4                   ; 02041D28 0410a0e1
	mov      r2, r6                   ; 02041D2C 0620a0e1
	bl       Sub_0203B9A8             ; 02041D30 1ce7ffeb
	add      sp, sp, #8               ; 02041D34 08d08de2
	mov      r0, r4                   ; 02041D38 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02041D3C f087bde8
.loc_02041D40:
	mov      r1, r5                   ; 02041D40 0510a0e1
	bl       Socket_020355CC          ; 02041D44 20ceffeb
	cmp      r0, #0                   ; 02041D48 000050e3
	bne      .loc_02041D80            ; 02041D4C 0b00001a
	; string "There was an error making a socket non-blocking."
	ldr      r2, [pc, #0x124]         ; 02041D50 24219fe5
	mov      r0, sl                   ; 02041D54 0a00a0e1
	mov      r1, #5                   ; 02041D58 0510a0e3
	bl       Sub_02044AC8             ; 02041D5C 590b00eb
	mov      r4, #3                   ; 02041D60 0340a0e3
	mov      r0, sl                   ; 02041D64 0a00a0e1
	mov      r1, r4                   ; 02041D68 0410a0e1
	mov      r2, r6                   ; 02041D6C 0620a0e1
	bl       Sub_0203B9A8             ; 02041D70 0ce7ffeb
	add      sp, sp, #8               ; 02041D74 08d08de2
	mov      r0, r4                   ; 02041D78 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02041D7C f087bde8
.loc_02041D80:
	; string "gpsp.gs.nintendowifi.net"
	ldr      r0, [pc, #0xf8]          ; 02041D80 f8009fe5
	bl       Sub_02073814             ; 02041D84 a2c600eb
	cmp      r0, #0                   ; 02041D88 000050e3
	bne      .loc_02041DC0            ; 02041D8C 0b00001a
	; string "Could not resolve search mananger host name."
	ldr      r2, [pc, #0xec]          ; 02041D90 ec209fe5
	mov      r0, sl                   ; 02041D94 0a00a0e1
	mov      r1, #5                   ; 02041D98 0510a0e3
	bl       Sub_02044AC8             ; 02041D9C 490b00eb
	mov      r4, #3                   ; 02041DA0 0340a0e3
	mov      r0, sl                   ; 02041DA4 0a00a0e1
	mov      r1, r4                   ; 02041DA8 0410a0e1
	mov      r2, r6                   ; 02041DAC 0620a0e1
	bl       Sub_0203B9A8             ; 02041DB0 fce6ffeb
	add      sp, sp, #8               ; 02041DB4 08d08de2
	mov      r0, r4                   ; 02041DB8 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02041DBC f087bde8
.loc_02041DC0:
	add      r1, sp, #0               ; 02041DC0 00108de2
	str      r5, [r1]                 ; 02041DC4 005081e5
	str      r5, [r1, #4]             ; 02041DC8 045081e5
	strb     r7, [sp, #1]             ; 02041DCC 0170cde5
	ldr      r2, [r0, #0xc]           ; 02041DD0 0c2090e5
	ldr      r0, [pc, #0xac]          ; 02041DD4 ac009fe5
	ldr      r3, [r2]                 ; 02041DD8 003092e5
	mov      r4, #8                   ; 02041DDC 0840a0e3
	ldr      r3, [r3]                 ; 02041DE0 003093e5
	mov      r2, r4                   ; 02041DE4 0420a0e1
	str      r3, [sp, #4]             ; 02041DE8 04308de5
	strh     r0, [sp, #2]             ; 02041DEC b200cde1
	ldr      r0, [r8, #4]             ; 02041DF0 040098e5
	bl       Sub_02035398             ; 02041DF4 67cdffeb
	sub      r1, r4, #9               ; 02041DF8 091044e2
	cmp      r0, r1                   ; 02041DFC 010050e1
	bne      .loc_02041E58            ; 02041E00 1400001a
	ldr      r0, [r8, #4]             ; 02041E04 040098e5
	bl       Thunk_020354D0           ; 02041E08 b0cdffeb
	sub      r1, r4, #0xe             ; 02041E0C 0e1044e2
	cmp      r0, r1                   ; 02041E10 010050e1
	subne    r1, r4, #0x22            ; 02041E14 22104412
	cmpne    r0, r1                   ; 02041E18 01005011
	subne    r1, r4, #0x54            ; 02041E1C 54104412
	cmpne    r0, r1                   ; 02041E20 01005011
	beq      .loc_02041E58            ; 02041E24 0b00000a
	; string "There was an error connecting a socket."
	ldr      r2, [pc, #0x5c]          ; 02041E28 5c209fe5
	mov      r0, sl                   ; 02041E2C 0a00a0e1
	mov      r1, #5                   ; 02041E30 0510a0e3
	bl       Sub_02044AC8             ; 02041E34 230b00eb
	mov      r4, #3                   ; 02041E38 0340a0e3
	mov      r0, sl                   ; 02041E3C 0a00a0e1
	mov      r1, r4                   ; 02041E40 0410a0e1
	mov      r2, r6                   ; 02041E44 0620a0e1
	bl       Sub_0203B9A8             ; 02041E48 d6e6ffeb
	add      sp, sp, #8               ; 02041E4C 08d08de2
	mov      r0, r4                   ; 02041E50 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02041E54 f087bde8
.loc_02041E58:
	mov      r0, #1                   ; 02041E58 0100a0e3
	str      r0, [sb, #0x14]          ; 02041E5C 140089e5
	bl       Timer_020358B4           ; 02041E60 93ceffeb
	str      r0, [r8, #0x148]         ; 02041E64 480188e5
	mov      r0, #0                   ; 02041E68 0000a0e3
	add      sp, sp, #8               ; 02041E6C 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02041E70 f087bde8
	; ptr to string "Out of memory."
	.word    0x0214DBAC          ; 02041E74
	; ptr to string "There was an error creating a socket."
	.word    0x0214DBBC          ; 02041E78
	; ptr to string "There was an error making a socket non-blocking."
	.word    0x0214DBE4          ; 02041E7C
	; ptr to string "gpsp.gs.nintendowifi.net"
	.word    0x0214DB6C          ; 02041E80
	; ptr to string "Could not resolve search mananger host name."
	.word    0x0214DC18          ; 02041E84
	.word    0x0000CD74          ; 02041E88
	; ptr to string "There was an error connecting a socket."
	.word    0x0214DC48          ; 02041E8C


WifiNet_02041E90::
; References strings: "Out of memory."
; arm at 0x02041E90, 0xAC bytes, class: wifi_net
; calls: Sub_02035FB4, Sub_02044AEC, Sub_0201C62C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02041E90 f8432de9
	mov      r8, #0x154               ; 02041E94 558fa0e3
	mov      r5, r0                   ; 02041E98 0050a0e1
	mov      r0, r8                   ; 02041E9C 0800a0e1
	mov      r4, r1                   ; 02041EA0 0140a0e1
	mov      sb, r2                   ; 02041EA4 0290a0e1
	bl       Sub_02035FB4             ; 02041EA8 41d0ffeb
	movs     r7, r0                   ; 02041EAC 0070b0e1
	bne      .loc_02041EC8            ; 02041EB0 0400001a
	; string "Out of memory."
	ldr      r1, [pc, #0x7c]          ; 02041EB4 7c109fe5
	mov      r0, r5                   ; 02041EB8 0500a0e1
	bl       Sub_02044AEC             ; 02041EBC 0a0b00eb
	mov      r0, #1                   ; 02041EC0 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02041EC4 f883bde8
.loc_02041EC8:
	mov      r6, #0                   ; 02041EC8 0060a0e3
	mov      r1, r6                   ; 02041ECC 0610a0e1
	mov      r2, r8                   ; 02041ED0 0820a0e1
	bl       Sub_0201C62C             ; 02041ED4 d469ffeb
	str      sb, [r7]                 ; 02041ED8 009087e5
	sub      r0, r6, #1               ; 02041EDC 010046e2
	stmib    r7, {r0, r6}             ; 02041EE0 410087e9
	str      r6, [r7, #0x10]          ; 02041EE4 106087e5
	str      r6, [r7, #0x14]          ; 02041EE8 146087e5
	str      r6, [r7, #0xc]           ; 02041EEC 0c6087e5
	str      r6, [r7, #0x20]          ; 02041EF0 206087e5
	mov      r0, #0x1000              ; 02041EF4 010aa0e3
	str      r6, [r7, #0x24]          ; 02041EF8 246087e5
	str      r0, [r7, #0x1c]          ; 02041EFC 1c0087e5
	add      r0, r0, #1               ; 02041F00 010080e2
	bl       Sub_02035FB4             ; 02041F04 2ad0ffeb
	str      r0, [r7, #0x18]          ; 02041F08 180087e5
	cmp      r0, #0                   ; 02041F0C 000050e3
	strne    r6, [r7, #0x140]         ; 02041F10 40618715
	strne    r6, [r7, #0x144]         ; 02041F14 44618715
	movne    r0, r6                   ; 02041F18 0600a011
	strne    r7, [r4]                 ; 02041F1C 00708415
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02041F20 f883bd18
	; string "Out of memory."
	ldr      r1, [pc, #0xc]           ; 02041F24 0c109fe5
	mov      r0, r5                   ; 02041F28 0500a0e1
	bl       Sub_02044AEC             ; 02041F2C ee0a00eb
	mov      r0, #1                   ; 02041F30 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02041F34 f883bde8
	; ptr to string "Out of memory."
	.word    0x0214DBAC          ; 02041F38


WifiNet_02041F3C::
; General logic (not yet identified)
; arm at 0x02041F3C, 0x90 bytes, class: wifi_net
; calls: Sub_0203FC40, Gamespy_02041C9C, Filesys_02038DD8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02041F3C 38402de9
	sub      sp, sp, #0x10            ; 02041F40 10d04de2
	mov      r5, r0                   ; 02041F44 0050a0e1
	ldr      r4, [r5]                 ; 02041F48 004095e5
	ldr      ip, [sp, #0x20]          ; 02041F4C 20c09de5
	ldr      lr, [r4, #0x238]         ; 02041F50 38e294e5
	add      lr, lr, #1               ; 02041F54 01e08ee2
	str      lr, [r4, #0x238]         ; 02041F58 38e284e5
	stm      sp, {r2, r3}             ; 02041F5C 0c008de8
	mov      r2, r1                   ; 02041F60 0120a0e1
	add      r3, sp, #0xc             ; 02041F64 0c308de2
	mov      r1, #3                   ; 02041F68 0310a0e3
	str      ip, [sp, #8]             ; 02041F6C 08c08de5
	bl       Sub_0203FC40             ; 02041F70 32f7ffeb
	cmp      r0, #0                   ; 02041F74 000050e3
	addne    sp, sp, #0x10            ; 02041F78 10d08d12
	popne    {r3, r4, r5, pc}         ; 02041F7C 3880bd18
	ldr      r1, [sp, #0xc]           ; 02041F80 0c109de5
	mov      r0, r5                   ; 02041F84 0500a0e1
	bl       Gamespy_02041C9C         ; 02041F88 43ffffeb
	cmp      r0, #0                   ; 02041F8C 000050e3
	addne    sp, sp, #0x10            ; 02041F90 10d08d12
	popne    {r3, r4, r5, pc}         ; 02041F94 3880bd18
	ldr      r1, [sp, #0xc]           ; 02041F98 0c109de5
	ldr      r0, [r1, #8]             ; 02041F9C 080091e5
	cmp      r0, #0                   ; 02041FA0 000050e3
	beq      .loc_02041FC0            ; 02041FA4 0500000a
	ldr      r1, [r1, #0x18]          ; 02041FA8 181091e5
	mov      r0, r5                   ; 02041FAC 0500a0e1
	bl       Filesys_02038DD8         ; 02041FB0 88dbffeb
	cmp      r0, #0                   ; 02041FB4 000050e3
	addne    sp, sp, #0x10            ; 02041FB8 10d08d12
	popne    {r3, r4, r5, pc}         ; 02041FBC 3880bd18
.loc_02041FC0:
	mov      r0, #0                   ; 02041FC0 0000a0e3
	add      sp, sp, #0x10            ; 02041FC4 10d08de2
	pop      {r3, r4, r5, pc}         ; 02041FC8 3880bde8


WifiNet_02041FCC::
; References strings: "No search criteria."
; arm at 0x02041FCC, 0x1D0 bytes, class: wifi_net
; calls: Sub_02044AEC, WifiNet_02041E90, Sub_020446D4, Memcpy_0203586C, WifiNet_02041F3C
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02041FCC f0472de9
	sub      sp, sp, #8               ; 02041FD0 08d04de2
	movs     sb, r1                   ; 02041FD4 0190b0e1
	mov      sl, r0                   ; 02041FD8 00a0a0e1
	mov      r8, r2                   ; 02041FDC 0280a0e1
	mov      r7, r3                   ; 02041FE0 0370a0e1
	ldr      r6, [sp, #0x28]          ; 02041FE4 28609de5
	ldr      r5, [sp, #0x2c]          ; 02041FE8 2c509de5
	mov      r4, #0                   ; 02041FEC 0040a0e3
	beq      .loc_02042000            ; 02041FF0 0200000a
	ldrsb    r0, [sb]                 ; 02041FF4 d000d9e1
	cmp      r0, #0                   ; 02041FF8 000050e3
	bne      .loc_02042070            ; 02041FFC 1b00001a
.loc_02042000:
	cmp      r7, #0                   ; 02042000 000057e3
	beq      .loc_02042014            ; 02042004 0200000a
	ldrsb    r0, [r7]                 ; 02042008 d000d7e1
	cmp      r0, #0                   ; 0204200C 000050e3
	bne      .loc_02042070            ; 02042010 1600001a
.loc_02042014:
	cmp      r6, #0                   ; 02042014 000056e3
	beq      .loc_02042028            ; 02042018 0200000a
	ldrsb    r0, [r6]                 ; 0204201C d000d6e1
	cmp      r0, #0                   ; 02042020 000050e3
	bne      .loc_02042070            ; 02042024 1100001a
.loc_02042028:
	cmp      r5, #0                   ; 02042028 000055e3
	beq      .loc_0204203C            ; 0204202C 0200000a
	ldrsb    r0, [r5]                 ; 02042030 d000d5e1
	cmp      r0, #0                   ; 02042034 000050e3
	bne      .loc_02042070            ; 02042038 0c00001a
.loc_0204203C:
	ldr      r0, [sp, #0x30]          ; 0204203C 30009de5
	cmp      r0, #0                   ; 02042040 000050e3
	bne      .loc_02042070            ; 02042044 0900001a
	cmp      r8, #0                   ; 02042048 000058e3
	ldrsbne  r0, [r8]                 ; 0204204C d000d811
	cmpne    r0, #0                   ; 02042050 00005013
	bne      .loc_02042070            ; 02042054 0500001a
	; string "No search criteria."
	ldr      r1, [pc, #0x138]         ; 02042058 38119fe5
	mov      r0, sl                   ; 0204205C 0a00a0e1
	bl       Sub_02044AEC             ; 02042060 a10a00eb
	add      sp, sp, #8               ; 02042064 08d08de2
	mov      r0, #2                   ; 02042068 0200a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0204206C f087bde8
.loc_02042070:
	add      r1, sp, #4               ; 02042070 04108de2
	mov      r0, sl                   ; 02042074 0a00a0e1
	mov      r2, #1                   ; 02042078 0120a0e3
	bl       WifiNet_02041E90         ; 0204207C 83ffffeb
	cmp      r0, #0                   ; 02042080 000050e3
	addne    sp, sp, #8               ; 02042084 08d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02042088 f087bd18
	cmp      sb, #0                   ; 0204208C 000059e3
	ldreq    r0, [sp, #4]             ; 02042090 04009d05
	strbeq   r4, [r0, #0x28]          ; 02042094 2840c005
	beq      .loc_020420B0            ; 02042098 0400000a
	ldr      r0, [sp, #4]             ; 0204209C 04009de5
	mov      r1, sb                   ; 020420A0 0910a0e1
	add      r0, r0, #0x28            ; 020420A4 280080e2
	mov      r2, #0x1f                ; 020420A8 1f20a0e3
	bl       Sub_020446D4             ; 020420AC 880900eb
.loc_020420B0:
	cmp      r8, #0                   ; 020420B0 000058e3
	ldreq    r0, [sp, #4]             ; 020420B4 04009d05
	strbeq   r4, [r0, #0x47]          ; 020420B8 4740c005
	beq      .loc_020420D4            ; 020420BC 0400000a
	ldr      r0, [sp, #4]             ; 020420C0 04009de5
	mov      r1, r8                   ; 020420C4 0810a0e1
	add      r0, r0, #0x47            ; 020420C8 470080e2
	mov      r2, #0x15                ; 020420CC 1520a0e3
	bl       Sub_020446D4             ; 020420D0 7f0900eb
.loc_020420D4:
	cmp      r7, #0                   ; 020420D4 000057e3
	ldreq    r0, [sp, #4]             ; 020420D8 04009d05
	strbeq   r4, [r0, #0x5c]          ; 020420DC 5c40c005
	beq      .loc_020420F8            ; 020420E0 0400000a
	ldr      r0, [sp, #4]             ; 020420E4 04009de5
	mov      r1, r7                   ; 020420E8 0710a0e1
	add      r0, r0, #0x5c            ; 020420EC 5c0080e2
	mov      r2, #0x33                ; 020420F0 3320a0e3
	bl       Sub_020446D4             ; 020420F4 760900eb
.loc_020420F8:
	ldr      r0, [sp, #4]             ; 020420F8 04009de5
	add      r0, r0, #0x5c            ; 020420FC 5c0080e2
	bl       Memcpy_0203586C          ; 02042100 d9cdffeb
	cmp      r6, #0                   ; 02042104 000056e3
	ldreq    r0, [sp, #4]             ; 02042108 04009d05
	strbeq   r4, [r0, #0x8f]          ; 0204210C 8f40c005
	beq      .loc_02042128            ; 02042110 0400000a
	ldr      r0, [sp, #4]             ; 02042114 04009de5
	mov      r1, r6                   ; 02042118 0610a0e1
	add      r0, r0, #0x8f            ; 0204211C 8f0080e2
	mov      r2, #0x1f                ; 02042120 1f20a0e3
	bl       Sub_020446D4             ; 02042124 6a0900eb
.loc_02042128:
	cmp      r5, #0                   ; 02042128 000055e3
	ldreq    r0, [sp, #4]             ; 0204212C 04009d05
	strbeq   r4, [r0, #0xae]          ; 02042130 ae40c005
	beq      .loc_0204214C            ; 02042134 0400000a
	ldr      r0, [sp, #4]             ; 02042138 04009de5
	mov      r1, r5                   ; 0204213C 0510a0e1
	add      r0, r0, #0xae            ; 02042140 ae0080e2
	mov      r2, #0x1f                ; 02042144 1f20a0e3
	bl       Sub_020446D4             ; 02042148 610900eb
.loc_0204214C:
	ldr      r1, [sp, #0x30]          ; 0204214C 30109de5
	ldr      r0, [sp, #4]             ; 02042150 04009de5
	ldr      r2, [sp, #0x34]          ; 02042154 34209de5
	str      r1, [r0, #0x134]         ; 02042158 341180e5
	cmp      r2, #0                   ; 0204215C 000052e3
	ldr      r1, [sp, #4]             ; 02042160 04109de5
	movlt    r2, #0                   ; 02042164 0020a0b3
	str      r2, [r1, #0x138]         ; 02042168 382181e5
	ldr      r0, [sp, #0x40]          ; 0204216C 40009de5
	ldr      r2, [sp, #0x38]          ; 02042170 38209de5
	str      r0, [sp]                 ; 02042174 00008de5
	ldr      r1, [sp, #4]             ; 02042178 04109de5
	ldr      r3, [sp, #0x3c]          ; 0204217C 3c309de5
	mov      r0, sl                   ; 02042180 0a00a0e1
	bl       WifiNet_02041F3C         ; 02042184 6cffffeb
	cmp      r0, #0                   ; 02042188 000050e3
	moveq    r0, #0                   ; 0204218C 0000a003
	add      sp, sp, #8               ; 02042190 08d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02042194 f087bde8
	; ptr to string "No search criteria."
	.word    0x0214DC70          ; 02042198


WifiNet_0204219C::
; General logic (not yet identified)
; arm at 0x0204219C, 0x6C bytes, class: wifi_net
; calls: WifiNet_02041E90, WifiNet_02041F3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0204219C f8402de9
	sub      sp, sp, #8               ; 020421A0 08d04de2
	mov      r6, r1                   ; 020421A4 0160a0e1
	mov      r5, r2                   ; 020421A8 0250a0e1
	add      r1, sp, #4               ; 020421AC 04108de2
	mov      r2, #9                   ; 020421B0 0920a0e3
	mov      r7, r0                   ; 020421B4 0070a0e1
	mov      r4, r3                   ; 020421B8 0340a0e1
	bl       WifiNet_02041E90         ; 020421BC 33ffffeb
	cmp      r0, #0                   ; 020421C0 000050e3
	addne    sp, sp, #8               ; 020421C4 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 020421C8 f880bd18
	ldr      r1, [sp, #4]             ; 020421CC 04109de5
	ldr      r0, [sp, #0x24]          ; 020421D0 24009de5
	str      r6, [r1, #0x14c]         ; 020421D4 4c6181e5
	ldr      r1, [sp, #4]             ; 020421D8 04109de5
	ldr      r3, [sp, #0x20]          ; 020421DC 20309de5
	str      r5, [r1, #0x150]         ; 020421E0 505181e5
	str      r0, [sp]                 ; 020421E4 00008de5
	ldr      r1, [sp, #4]             ; 020421E8 04109de5
	mov      r0, r7                   ; 020421EC 0700a0e1
	mov      r2, r4                   ; 020421F0 0420a0e1
	bl       WifiNet_02041F3C         ; 020421F4 50ffffeb
	cmp      r0, #0                   ; 020421F8 000050e3
	moveq    r0, #0                   ; 020421FC 0000a003
	add      sp, sp, #8               ; 02042200 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02042204 f880bde8

