; ipc/ipc_0238FB8C.s  0x0238FB8C-0x02392094  (ipc)
; Inter-processor communication (ARM9<->ARM7 FIFO/sync). Categories are heuristic.

	.text


Arm7Sub_0238FB8C::
; Accesses hardware: IME/IE/IF interrupt regs
; Leaf function (calls nothing)
; arm at 0x0238FB8C, 0x1C bytes, class: irq
; called from 1 known site(s)
	.arm
	; HW: IME/IE/IF interrupt regs
	ldr      r0, [pc, #0xc]           ; 0238FB8C 0c009fe5
	mov      r1, #0                   ; 0238FB90 0010a0e3
	ldr      ip, [pc, #8]             ; 0238FB94 08c09fe5
	; HW: IME/IE/IF interrupt regs
	strh     r1, [r0]                 ; 0238FB98 b010c0e1
	bx       ip                       ; 0238FB9C 1cff2fe1
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 0238FBA0
	.word    0x038078C4          ; 0238FBA4


Ipc_0238FBA8::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); IME/IE/IF interrupt regs; IPC sync/FIFO
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238FBA8, 0x74 bytes, class: ipc
; called from 0 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 0238FBA8 01c3a0e3
	; HW: IME/IE/IF interrupt regs
	str      ip, [ip, #0x208]         ; 0238FBAC 08c28ce5
	ldr      r1, [pc, #0x58]          ; 0238FBB0 58109fe5
	mov      r0, #0                   ; 0238FBB4 0000a0e3
	str      r0, [r1]                 ; 0238FBB8 000081e5
	; HW: IPC sync/FIFO
	ldr      r1, [pc, #0x50]          ; 0238FBBC 50109fe5
	mov      r0, #0x100               ; 0238FBC0 010ca0e3
	; HW: IPC sync/FIFO
	strh     r0, [r1]                 ; 0238FBC4 b000c1e1
.loc_0238FBC8:
	; HW: IPC sync/FIFO
	ldrh     r0, [r1]                 ; 0238FBC8 b000d1e1
	and      r0, r0, #0xf             ; 0238FBCC 0f0000e2
	cmp      r0, #1                   ; 0238FBD0 010050e3
	bne      .loc_0238FBC8            ; 0238FBD4 fbffff1a
	; HW: IPC sync/FIFO
	ldr      r1, [pc, #0x34]          ; 0238FBD8 34109fe5
	mov      r0, #0                   ; 0238FBDC 0000a0e3
	; HW: IPC sync/FIFO
	strh     r0, [r1]                 ; 0238FBE0 b000c1e1
.loc_0238FBE4:
	; HW: IPC sync/FIFO
	ldrh     r0, [r1]                 ; 0238FBE4 b000d1e1
	cmp      r0, #1                   ; 0238FBE8 010050e3
	beq      .loc_0238FBE4            ; 0238FBEC fcffff0a
	ldr      r3, [pc, #0x20]          ; 0238FBF0 20309fe5
	ldr      ip, [r3, #0x34]          ; 0238FBF4 34c093e5
	mov      lr, ip                   ; 0238FBF8 0ce0a0e1
	mov      r0, #0                   ; 0238FBFC 0000a0e3
	mov      r1, #0                   ; 0238FC00 0010a0e3
	mov      r2, #0                   ; 0238FC04 0020a0e3
	mov      r3, #0                   ; 0238FC08 0030a0e3
	bx       ip                       ; 0238FC0C 1cff2fe1
	.word    0x0380FFFC          ; 0238FC10
	; HW: IPC sync/FIFO
	.word    0x04000180          ; 0238FC14
	.word    0x02FFFE00          ; 0238FC18


Ipc_0238FC1C::
; Contains a loop
; arm at 0x0238FC1C, 0x4C bytes, class: ipc
; calls: Thunk_023841F0, Ipc_02386EC8, Thunk_02385128
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0238FC1C f8402de9
	mov      r7, r0                   ; 0238FC20 0070a0e1
	mov      r6, #0x100               ; 0238FC24 016ca0e3
	mov      r5, #0xa                 ; 0238FC28 0a50a0e3
	mov      r4, #0                   ; 0238FC2C 0040a0e3
	b        .loc_0238FC3C            ; 0238FC30 010000ea
.loc_0238FC34:
	mov      r0, r6                   ; 0238FC34 0600a0e1
	bl       Thunk_023841F0           ; 0238FC38 6cd1ffeb
.loc_0238FC3C:
	mov      r0, r5                   ; 0238FC3C 0500a0e1
	mov      r1, r7                   ; 0238FC40 0710a0e1
	mov      r2, r4                   ; 0238FC44 0420a0e1
	bl       Ipc_02386EC8             ; 0238FC48 9edcffeb
	cmp      r0, #0                   ; 0238FC4C 000050e3
	blt      .loc_0238FC34            ; 0238FC50 f7ffffba
	ldr      r0, [pc, #8]             ; 0238FC54 08009fe5
	bl       Thunk_02385128           ; 0238FC58 32d5ffeb
	pop      {r3, r4, r5, r6, r7, lr} ; 0238FC5C f840bde8
	bx       lr                       ; 0238FC60 1eff2fe1
	.word    0x027F8CDC          ; 0238FC64


Sub_0238FC68::
; Contains a loop
; arm at 0x0238FC68, 0x54 bytes
; calls: Sub_023850D4, Thunk_023841F0
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0238FC68 38402de9
	ldr      r0, [pc, #0x3c]          ; 0238FC6C 3c009fe5
	bl       Sub_023850D4             ; 0238FC70 17d5ffeb
	ldr      r4, [pc, #0x38]          ; 0238FC74 38409fe5
	mov      r5, #0x100               ; 0238FC78 015ca0e3
	b        .loc_0238FC88            ; 0238FC7C 010000ea
.loc_0238FC80:
	mov      r0, r5                   ; 0238FC80 0500a0e1
	bl       Thunk_023841F0           ; 0238FC84 59d1ffeb
.loc_0238FC88:
	ldrh     r1, [r4]                 ; 0238FC88 b010d4e1
	tst      r1, #1                   ; 0238FC8C 010011e3
	bne      .loc_0238FC80            ; 0238FC90 faffff1a
	ldr      r0, [pc, #0x1c]          ; 0238FC94 1c009fe5
	orr      r1, r1, #1               ; 0238FC98 011081e3
	strh     r1, [r4]                 ; 0238FC9C b010c4e1
	ldr      r0, [r0, #0x54c]         ; 0238FCA0 4c0590e5
	ldr      r0, [r0, #8]             ; 0238FCA4 080090e5
	pop      {r3, r4, r5, lr}         ; 0238FCA8 3840bde8
	bx       lr                       ; 0238FCAC 1eff2fe1
	.word    0x027F8CDC          ; 0238FCB0
	.word    0x02FFFF96          ; 0238FCB4
	.word    0x027F87B4          ; 0238FCB8


Arm7Sub_0238FCBC::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0238FCBC, 0x214 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0238FCBC 70402de9
	ldr      r2, [pc, #0xdc]          ; 0238FCC0 dc209fe5
	mov      r1, #1                   ; 0238FCC4 0110a0e3
	and      r0, r0, r2               ; 0238FCC8 020000e0
	lsl      r0, r0, #0x10            ; 0238FCCC 0008a0e1
	lsrs     r6, r0, #0x10            ; 0238FCD0 2068b0e1
	mov      r0, #0                   ; 0238FCD4 0000a0e3
	beq      .loc_0238FD9C            ; 0238FCD8 2f00000a
	b        .loc_0238FCEC            ; 0238FCDC 020000ea
.loc_0238FCE0:
	tst      r6, r1, lsl r0           ; 0238FCE0 110016e1
	bne      .loc_0238FCF4            ; 0238FCE4 0200001a
	add      r0, r0, #1               ; 0238FCE8 010080e2
.loc_0238FCEC:
	cmp      r0, #0x10                ; 0238FCEC 100050e3
	blt      .loc_0238FCE0            ; 0238FCF0 faffffba
.loc_0238FCF4:
	mov      ip, #0xf                 ; 0238FCF4 0fc0a0e3
	b        .loc_0238FD08            ; 0238FCF8 020000ea
.loc_0238FCFC:
	tst      r6, r1, lsl ip           ; 0238FCFC 110c16e1
	bne      .loc_0238FD10            ; 0238FD00 0200001a
	sub      ip, ip, #1               ; 0238FD04 01c04ce2
.loc_0238FD08:
	cmp      ip, #0                   ; 0238FD08 00005ce3
	bne      .loc_0238FCFC            ; 0238FD0C faffff1a
.loc_0238FD10:
	sub      r5, ip, r0               ; 0238FD10 00504ce0
	cmp      r5, #5                   ; 0238FD14 050055e3
	lsllt    r0, r1, r0               ; 0238FD18 1100a0b1
	lsllt    r0, r0, #0x10            ; 0238FD1C 0008a0b1
	lsrlt    r0, r0, #0x10            ; 0238FD20 2008a0b1
	blt      .loc_0238FD9C            ; 0238FD24 1c0000ba
	add      r2, ip, r0               ; 0238FD28 00208ce0
	add      r2, r2, r2, lsr #31      ; 0238FD2C a22f82e0
	asr      lr, r2, #1               ; 0238FD30 c2e0a0e1
	mov      r4, #0                   ; 0238FD34 0040a0e3
	b        .loc_0238FD60            ; 0238FD38 080000ea
.loc_0238FD3C:
	lsr      r3, r4, #0x1f            ; 0238FD3C a43fa0e1
	rsb      r2, r3, r4, lsl #31      ; 0238FD40 842f63e0
	add      r2, r3, r2, ror #31      ; 0238FD44 e22f83e0
	lsl      r2, r2, #1               ; 0238FD48 8220a0e1
	sub      r2, r2, #1               ; 0238FD4C 012042e2
	mla      lr, r4, r2, lr           ; 0238FD50 94e22ee0
	tst      r6, r1, lsl lr           ; 0238FD54 110e16e1
	bne      .loc_0238FD68            ; 0238FD58 0200001a
	add      r4, r4, #1               ; 0238FD5C 014084e2
.loc_0238FD60:
	cmp      r4, r5                   ; 0238FD60 050054e1
	blt      .loc_0238FD3C            ; 0238FD64 f4ffffba
.loc_0238FD68:
	sub      r2, ip, lr               ; 0238FD68 0e204ce0
	cmp      r2, #5                   ; 0238FD6C 050052e3
	subge    r2, lr, r0               ; 0238FD70 00204ea0
	cmpge    r2, #5                   ; 0238FD74 050052a3
	lsllt    r2, r1, ip               ; 0238FD78 112ca0b1
	orrlt    r0, r2, r1, lsl r0       ; 0238FD7C 110082b1
	lslge    r2, r1, lr               ; 0238FD80 112ea0a1
	lsllt    r0, r0, #0x10            ; 0238FD84 0008a0b1
	orrge    r2, r2, r1, lsl ip       ; 0238FD88 112c82a1
	lsrlt    r0, r0, #0x10            ; 0238FD8C 2008a0b1
	orrge    r0, r2, r1, lsl r0       ; 0238FD90 110082a1
	lslge    r0, r0, #0x10            ; 0238FD94 0008a0a1
	lsrge    r0, r0, #0x10            ; 0238FD98 2008a0a1
.loc_0238FD9C:
	pop      {r4, r5, r6, lr}         ; 0238FD9C 7040bde8
	bx       lr                       ; 0238FDA0 1eff2fe1
	.word    0x00001FFF          ; 0238FDA4
	.word    0x00090008          ; 0238FDA8
	.word    0x000B000A          ; 0238FDAC
	.word    0x00040003          ; 0238FDB0
	.word    0x00060005          ; 0238FDB4
	.word    0x00000000          ; 0238FDB8
	.word    0x037FBBD8          ; 0238FDBC
	.word    0x037FBAC8          ; 0238FDC0
	.word    0x037FBAC8          ; 0238FDC4
	.word    0x037FBB98          ; 0238FDC8
	.word    0x037FBBA8          ; 0238FDCC
	.word    0x037FBBB8          ; 0238FDD0
	.word    0x037FBBC8          ; 0238FDD4
	.word    0x037FBAC8          ; 0238FDD8
	.word    0x037FBB58          ; 0238FDDC
	.word    0x037FBB68          ; 0238FDE0
	.word    0x037FBB78          ; 0238FDE4
	.word    0x037FBB88          ; 0238FDE8
	.word    0x037FBAC8          ; 0238FDEC
	.word    0x037FBAC8          ; 0238FDF0
	.word    0x037FBAC8          ; 0238FDF4
	.word    0x037FBAC8          ; 0238FDF8
	.word    0x037FBAC8          ; 0238FDFC
	.word    0x037FBAC8          ; 0238FE00
	.word    0x037FBAC8          ; 0238FE04
	.word    0x037FBAC8          ; 0238FE08
	.word    0x037FBAC8          ; 0238FE0C
	.word    0x037FBAC8          ; 0238FE10
	.word    0x037FBAC8          ; 0238FE14
	.word    0x037FBAC8          ; 0238FE18
	.word    0x037FBAC8          ; 0238FE1C
	.word    0xFFFFFFFF          ; 0238FE20
	.word    0x12345678          ; 0238FE24
	.word    0x00000001          ; 0238FE28
	.word    0x00000000          ; 0238FE2C
	.word    0xAA000000          ; 0238FE30
	.word    0x00010008          ; 0238FE34
	.word    0x00000000          ; 0238FE38
	.word    0xCC000000          ; 0238FE3C
	.word    0x00010008          ; 0238FE40
	.word    0x00000000          ; 0238FE44
	.word    0xE3800000          ; 0238FE48
	.word    0x0001000C          ; 0238FE4C
	.word    0x00000000          ; 0238FE50
	.word    0xF0F00000          ; 0238FE54
	.word    0x00010010          ; 0238FE58
	.word    0x00000000          ; 0238FE5C
	.word    0xF83E0000          ; 0238FE60
	.word    0x00010014          ; 0238FE64
	.word    0x00000000          ; 0238FE68
	.word    0xFC000000          ; 0238FE6C
	.word    0x0001000C          ; 0238FE70
	.word    0x00000000          ; 0238FE74
	.word    0xFF000000          ; 0238FE78
	.word    0x00010010          ; 0238FE7C
	.word    0x00000000          ; 0238FE80
	.word    0xFFC00000          ; 0238FE84
	.word    0x00010014          ; 0238FE88
	.word    0x00000000          ; 0238FE8C
	.word    0xFF000000          ; 0238FE90
	.word    0x00010020          ; 0238FE94
	.word    0x00000000          ; 0238FE98
	.word    0xFF00FF00          ; 0238FE9C
	.word    0x00010020          ; 0238FEA0
	.word    0x00000000          ; 0238FEA4
	.word    0xFFFFFF00          ; 0238FEA8
	.word    0x00010020          ; 0238FEAC
	.word    0x00000000          ; 0238FEB0
	.word    0xC3000000          ; 0238FEB4
	.word    0x00020028          ; 0238FEB8
	.word    0x00000001          ; 0238FEBC
	.word    0x00000001          ; 0238FEC0
	.word    0xFFFFFFFF          ; 0238FEC4
	.word    0x00000001          ; 0238FEC8
	.word    0xFFFFFFFF          ; 0238FECC


Sub_0238FED0::
; Uses multiply instructions
; arm at 0x0238FED0, 0x280 bytes
; calls: Sub_02390BE0, Rtc_02390C44, Rtc_02390C0C, Rtc_02390C70, Sub_0239087C, Rtc_02390680, Rtc_023908A8, Sub_02390734
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0238FED0 f8412de9
	sub      sp, sp, #0xc             ; 0238FED4 0cd04de2
	mov      r8, r0                   ; 0238FED8 0080a0e1
	bl       #0x33ae3cc               ; 0238FEDC 3a7940eb
	ldr      r2, [pc, #0x244]         ; 0238FEE0 44229fe5
	ldrh     r1, [r2]                 ; 0238FEE4 b010d2e1
	cmp      r1, #0                   ; 0238FEE8 000051e3
	beq      .loc_0238FEF4            ; 0238FEEC 0000000a
	b        .loc_0239011C            ; 0238FEF0 890000ea
.loc_0238FEF4:
	ldr      r1, [pc, #0x234]         ; 0238FEF4 34129fe5
	mov      r3, #1                   ; 0238FEF8 0130a0e3
	strh     r3, [r2]                 ; 0238FEFC b030c2e1
	str      r3, [r1, #0x1d4]         ; 0238FF00 d43181e5
	bl       #0x33ae3e0               ; 0238FF04 357940eb
	add      r0, sp, #8               ; 0238FF08 08008de2
	bl       Sub_02390BE0             ; 0238FF0C 330300eb
	add      r0, sp, #0xa             ; 0238FF10 0a008de2
	bl       Rtc_02390C44             ; 0238FF14 4a0300eb
	ldrh     r0, [sp, #8]             ; 0238FF18 b800dde1
	lsl      r1, r0, #0x18            ; 0238FF1C 001ca0e1
	lsrs     r1, r1, #0x1f            ; 0238FF20 a11fb0e1
	bne      .loc_0238FF44            ; 0238FF24 0600001a
	lsl      r0, r0, #0x19            ; 0238FF28 800ca0e1
	lsrs     r0, r0, #0x1f            ; 0238FF2C a00fb0e1
	bne      .loc_0238FF44            ; 0238FF30 0300001a
	ldrh     r0, [sp, #0xa]           ; 0238FF34 ba00dde1
	lsl      r0, r0, #0x18            ; 0238FF38 000ca0e1
	lsrs     r0, r0, #0x1f            ; 0238FF3C a00fb0e1
	beq      .loc_0238FF5C            ; 0238FF40 0500000a
.loc_0238FF44:
	ldrh     r1, [sp, #8]             ; 0238FF44 b810dde1
	add      r0, sp, #8               ; 0238FF48 08008de2
	bic      r1, r1, #1               ; 0238FF4C 0110c1e3
	orr      r1, r1, #1               ; 0238FF50 011081e3
	strh     r1, [sp, #8]             ; 0238FF54 b810cde1
	bl       Rtc_02390C0C             ; 0238FF58 2b0300eb
.loc_0238FF5C:
	ldrh     r0, [sp, #8]             ; 0238FF5C b800dde1
	lsl      r1, r0, #0x1b            ; 0238FF60 801da0e1
	lsrs     r1, r1, #0x1f            ; 0238FF64 a11fb0e1
	bne      .loc_0238FF78            ; 0238FF68 0200001a
	lsl      r0, r0, #0x1a            ; 0238FF6C 000da0e1
	lsrs     r0, r0, #0x1f            ; 0238FF70 a00fb0e1
	beq      .loc_0238FF98            ; 0238FF74 0700000a
.loc_0238FF78:
	ldrh     r1, [sp, #0xa]           ; 0238FF78 ba10dde1
	add      r0, sp, #0xa             ; 0238FF7C 0a008de2
	bic      r1, r1, #0xf             ; 0238FF80 0f10c1e3
	strh     r1, [sp, #0xa]           ; 0238FF84 ba10cde1
	ldrh     r1, [sp, #0xa]           ; 0238FF88 ba10dde1
	bic      r1, r1, #0x40            ; 0238FF8C 4010c1e3
	strh     r1, [sp, #0xa]           ; 0238FF90 ba10cde1
	bl       Rtc_02390C70             ; 0238FF94 350300eb
.loc_0238FF98:
	ldr      r4, [pc, #0x194]         ; 0238FF98 94419fe5
	mov      r0, r4                   ; 0238FF9C 0400a0e1
	bl       Sub_0239087C             ; 0238FFA0 350200eb
	ldr      r0, [r4]                 ; 0238FFA4 000094e5
	lsl      r0, r0, #0xa             ; 0238FFA8 0005a0e1
	lsr      r0, r0, #0x1a            ; 0238FFAC 200da0e1
	bl       Rtc_02390680             ; 0238FFB0 b20100eb
	ldr      r1, [r4]                 ; 0238FFB4 001094e5
	mov      r5, r0                   ; 0238FFB8 0050a0e1
	lsl      r0, r1, #0x13            ; 0238FFBC 8109a0e1
	lsr      r0, r0, #0x1b            ; 0238FFC0 a00da0e1
	bl       Rtc_02390680             ; 0238FFC4 ad0100eb
	ldr      r1, [r4]                 ; 0238FFC8 001094e5
	mov      r6, r0                   ; 0238FFCC 0060a0e1
	lsl      r0, r1, #0x18            ; 0238FFD0 010ca0e1
	lsr      r0, r0, #0x18            ; 0238FFD4 200ca0e1
	bl       Rtc_02390680             ; 0238FFD8 a80100eb
	sub      r1, r6, #1               ; 0238FFDC 011046e2
	cmp      r1, #1                   ; 0238FFE0 010051e3
	add      r7, r0, #0x7d0           ; 0238FFE4 7d7e80e2
	subls    r7, r7, #1               ; 0238FFE8 01704792
	mov      r0, r7                   ; 0238FFEC 0700a0e1
	mov      r1, #0x190               ; 0238FFF0 191ea0e3
	addls    r6, r6, #0xc             ; 0238FFF4 0c608692
	bl       #0x33ab638               ; 0238FFF8 8e6d40eb
	mov      r4, r0                   ; 0238FFFC 0040a0e1
	mov      r0, r7                   ; 02390000 0700a0e1
	mov      r1, #0x64                ; 02390004 6410a0e3
	bl       #0x33ab638               ; 02390008 8a6d40eb
	mov      r1, #0xd                 ; 0239000C 0d10a0e3
	mul      r1, r6, r1               ; 02390010 960101e0
	mov      r6, r0                   ; 02390014 0060a0e1
	add      r0, r1, #8               ; 02390018 080081e2
	mov      r1, #5                   ; 0239001C 0510a0e3
	bl       #0x33ab638               ; 02390020 846d40eb
	add      r1, r7, r7, lsr #2       ; 02390024 271187e0
	sub      r1, r1, r6               ; 02390028 061041e0
	add      r1, r4, r1               ; 0239002C 011084e0
	add      r0, r1, r0               ; 02390030 000081e0
	add      r0, r5, r0               ; 02390034 000085e0
	mov      r1, #7                   ; 02390038 0710a0e3
	bl       #0x33ab638               ; 0239003C 7d6d40eb
	ldr      r0, [pc, #0xec]          ; 02390040 ec009fe5
	ldr      r2, [r0]                 ; 02390044 002090e5
	lsl      r3, r2, #5               ; 02390048 8232a0e1
	lsr      r3, r3, #0x1d            ; 0239004C a33ea0e1
	cmp      r3, r1                   ; 02390050 010053e1
	beq      .loc_0239006C            ; 02390054 0400000a
	bic      r2, r2, #0x7000000       ; 02390058 0724c2e3
	lsl      r1, r1, #0x1d            ; 0239005C 811ea0e1
	orr      r1, r2, r1, lsr #5       ; 02390060 a11282e1
	str      r1, [r0]                 ; 02390064 001080e5
	bl       Rtc_023908A8             ; 02390068 0e0200eb
.loc_0239006C:
	mov      r0, #1                   ; 0239006C 0100a0e3
	bl       Sub_02390734             ; 02390070 af0100eb
	ldr      r4, [pc, #0xb4]          ; 02390074 b4409fe5
	ldr      r1, [pc, #0xb8]          ; 02390078 b8109fe5
	mov      r0, r4                   ; 0239007C 0400a0e1
	mov      r2, #4                   ; 02390080 0420a0e3
	bl       #0x33acad8               ; 02390084 937240eb
	mov      r6, #0                   ; 02390088 0060a0e3
	ldr      r0, [pc, #0x98]          ; 0239008C 98009fe5
	mov      r1, #2                   ; 02390090 0210a0e3
	strh     r1, [r0]                 ; 02390094 b010c0e1
	str      r6, [r4, #0x1d4]         ; 02390098 d46184e5
	bl       #0x33ae95c               ; 0239009C 2e7a40eb
	ldr      r1, [pc, #0x94]          ; 023900A0 94109fe5
	mov      r0, #5                   ; 023900A4 0500a0e3
	bl       #0x33aea44               ; 023900A8 657a40eb
	ldr      r4, [pc, #0x8c]          ; 023900AC 8c409fe5
	ldr      r3, [pc, #0x8c]          ; 023900B0 8c309fe5
	mov      r5, #0x100               ; 023900B4 015ca0e3
	ldr      r1, [pc, #0x88]          ; 023900B8 88109fe5
	mov      r0, r4                   ; 023900BC 0400a0e1
	mov      r2, r6                   ; 023900C0 0620a0e1
	add      r3, r3, #0x100           ; 023900C4 013c83e2
	stm      sp, {r5, r8}             ; 023900C8 20018de8
	bl       #0x33ac4a0               ; 023900CC f37040eb
	mov      r0, r4                   ; 023900D0 0400a0e1
	bl       #0x33ac79c               ; 023900D4 b07140eb
	mov      r0, #0x8000              ; 023900D8 0209a0e3
	bl       #0x33aec78               ; 023900DC e57a40eb
	mov      r1, r6                   ; 023900E0 0610a0e1
	mov      r0, #0x40                ; 023900E4 4000a0e3
	bl       #0x33aec58               ; 023900E8 da7a40eb
	mov      r0, r5                   ; 023900EC 0500a0e1
	mov      r1, r5                   ; 023900F0 0510a0e1
	bl       #0x33aec58               ; 023900F4 d77a40eb
	bl       #0x33ae3cc               ; 023900F8 b37840eb
	ldr      r1, [pc, #0x48]          ; 023900FC 48109fe5
	mov      r4, #0x80                ; 02390100 8040a0e3
	mov      r5, r0                   ; 02390104 0050a0e1
	mov      r0, r4                   ; 02390108 0400a0e1
	bl       #0x33abb1c               ; 0239010C 826e40eb
	mov      r0, r4                   ; 02390110 0400a0e1
	bl       #0x33abc4c               ; 02390114 cc6e40eb
	mov      r0, r5                   ; 02390118 0500a0e1
.loc_0239011C:
	bl       #0x33ae3e0               ; 0239011C af7840eb
	add      sp, sp, #0xc             ; 02390120 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, lr} ; 02390124 f841bde8
	bx       lr                       ; 02390128 1eff2fe1
	.word    0x027F6488          ; 0239012C
	.word    0x027F648C          ; 02390130
	.word    0x02FFFDE8          ; 02390134
	.word    0x027F64AC          ; 02390138
	.word    0x027E02F8          ; 0239013C
	.word    0x027F64BC          ; 02390140
	.word    0x027F6560          ; 02390144
	.word    0x027E03C8          ; 02390148
	.word    0x027E0728          ; 0239014C


Sub_02390150::
; Leaf function (calls nothing)
; arm at 0x02390150, 0x78 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0x29                ; 02390150 290050e3
	bhi      .loc_023901C0            ; 02390154 1900008a
	add      r0, pc, r0, lsl #1       ; 02390158 80008fe0
	ldrh     r0, [r0, #4]             ; 0239015C b400d0e1
	add      pc, pc, r0               ; 02390160 00f08fe0
	.word    0x00500050          ; 02390164
	.word    0x00580058          ; 02390168
	.word    0x00580058          ; 0239016C
	.word    0x00580058          ; 02390170
	.word    0x00580058          ; 02390174
	.word    0x00580058          ; 02390178
	.word    0x00580058          ; 0239017C
	.word    0x00580058          ; 02390180
	.word    0x00500050          ; 02390184
	.word    0x00500050          ; 02390188
	.word    0x00500050          ; 0239018C
	.word    0x00500050          ; 02390190
	.word    0x00500050          ; 02390194
	.word    0x00580058          ; 02390198
	.word    0x00580058          ; 0239019C
	.word    0x00580058          ; 023901A0
	.word    0x00580058          ; 023901A4
	.word    0x00500058          ; 023901A8
	.word    0x00500050          ; 023901AC
	.word    0x00500050          ; 023901B0
	.word    0x00500050          ; 023901B4
.loc_023901B8:
	mov      r0, #1                   ; 023901B8 0100a0e3
	bx       lr                       ; 023901BC 1eff2fe1
.loc_023901C0:
	mov      r0, #0                   ; 023901C0 0000a0e3
	bx       lr                       ; 023901C4 1eff2fe1


Sub_023901C8::
; General logic (not yet identified)
; arm at 0x023901C8, 0x90 bytes
; calls: Sub_02390150, Memcpy_02390258
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 023901C8 10402de9
	cmp      r2, #0                   ; 023901CC 000052e3
	bne      .loc_02390248            ; 023901D0 1c00001a
	and      r0, r1, #0x7f00          ; 023901D4 7f0c01e2
	lsl      r0, r0, #8               ; 023901D8 0004a0e1
	lsr      r4, r0, #0x10            ; 023901DC 2048a0e1
	mov      r0, r4                   ; 023901E0 0400a0e1
	bl       Sub_02390150             ; 023901E4 d9ffffeb
	cmp      r0, #1                   ; 023901E8 010050e3
	bne      .loc_0239023C            ; 023901EC 1200001a
	ldr      r0, [pc, #0x58]          ; 023901F0 58009fe5
	ldr      r1, [r0, #0x1d4]         ; 023901F4 d41190e5
	cmp      r1, #0                   ; 023901F8 000051e3
	beq      .loc_0239020C            ; 023901FC 0200000a
	mov      r0, r4                   ; 02390200 0400a0e1
	mov      r1, #3                   ; 02390204 0310a0e3
	b        .loc_02390244            ; 02390208 0d0000ea
.loc_0239020C:
	ldr      r3, [pc, #0x40]          ; 0239020C 40309fe5
	mov      r1, #1                   ; 02390210 0110a0e3
	str      r1, [r0, #0x1d4]         ; 02390214 d41180e5
	mov      r1, #0                   ; 02390218 0010a0e3
	mov      r2, r1                   ; 0239021C 0120a0e1
	strh     r4, [r3, #0xd8]          ; 02390220 b84dc3e1
	bl       #0x33acb00               ; 02390224 357240eb
	cmp      r0, #0                   ; 02390228 000050e3
	bne      .loc_02390248            ; 0239022C 0500001a
	mov      r0, r4                   ; 02390230 0400a0e1
	mov      r1, #4                   ; 02390234 0410a0e3
	b        .loc_02390244            ; 02390238 010000ea
.loc_0239023C:
	mov      r0, r4                   ; 0239023C 0400a0e1
	mov      r1, #1                   ; 02390240 0110a0e3
.loc_02390244:
	bl       Memcpy_02390258          ; 02390244 030000eb
.loc_02390248:
	pop      {r4, lr}                 ; 02390248 1040bde8
	bx       lr                       ; 0239024C 1eff2fe1
	.word    0x027F648C          ; 02390250
	.word    0x027F658C          ; 02390254


Memcpy_02390258::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02390258, 0x40 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02390258 70402de9
	lsl      r0, r0, #8               ; 0239025C 0004a0e1
	and      r0, r0, #0x7f00          ; 02390260 7f0c00e2
	orr      r2, r0, #0x8000          ; 02390264 022980e3
	and      r0, r1, #0xff            ; 02390268 ff0001e2
	orr      r6, r2, r0               ; 0239026C 006082e1
	mov      r5, #5                   ; 02390270 0550a0e3
	mov      r4, #0                   ; 02390274 0040a0e3
.loc_02390278:
	mov      r0, r5                   ; 02390278 0500a0e1
	mov      r1, r6                   ; 0239027C 0610a0e1
	mov      r2, r4                   ; 02390280 0420a0e1
	bl       #0x33aeab4               ; 02390284 0a7a40eb
	cmp      r0, #0                   ; 02390288 000050e3
	blt      .loc_02390278            ; 0239028C f9ffffba
	pop      {r4, r5, r6, lr}         ; 02390290 7040bde8
	bx       lr                       ; 02390294 1eff2fe1


Sub_02390298::
; Contains a loop
; arm at 0x02390298, 0x360 bytes
; calls: Rtc_023906F0, Sub_02390734, Sub_0239087C, Sub_023908E0, Sub_0239090C, Sub_02390970, Sub_02390A48, Sub_02390B18 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02390298 f84f2de9
	ldr      r8, [pc, #0x348]         ; 0239029C 48839fe5
	mov      r7, #0                   ; 023902A0 0070a0e3
	ldr      sb, [pc, #0x344]         ; 023902A4 44939fe5
	mov      r6, r7                   ; 023902A8 0760a0e1
	mov      r5, r7                   ; 023902AC 0750a0e1
	mov      r4, r7                   ; 023902B0 0740a0e1
	mov      sl, r7                   ; 023902B4 07a0a0e1
	mov      fp, r7                   ; 023902B8 07b0a0e1
.loc_023902BC:
	mov      r0, sb                   ; 023902BC 0900a0e1
	add      r1, sp, #0               ; 023902C0 00108de2
	mov      r2, #1                   ; 023902C4 0120a0e3
	bl       #0x33acb8c               ; 023902C8 2f7240eb
	ldr      r0, [pc, #0x320]         ; 023902CC 20039fe5
	ldrh     r0, [r0, #0xd8]          ; 023902D0 b80dd0e1
	cmp      r0, #0x29                ; 023902D4 290050e3
	bhi      .loc_023905D8            ; 023902D8 be00008a
	add      r1, pc, r0, lsl #1       ; 023902DC 80108fe0
	ldrh     r1, [r1, #4]             ; 023902E0 b410d1e1
	add      pc, pc, r1               ; 023902E4 01f08fe0
	.word    0x00640050          ; 023902E8
	.word    0x02EC02EC          ; 023902EC
	.word    0x02EC02EC          ; 023902F0
	.word    0x02EC02EC          ; 023902F4
	.word    0x02EC02EC          ; 023902F8
	.word    0x02EC02EC          ; 023902FC
	.word    0x02EC02EC          ; 02390300
	.word    0x02EC02EC          ; 02390304
	.word    0x00A00088          ; 02390308
	.word    0x00D000B8          ; 0239030C
	.word    0x012C0100          ; 02390310
	.word    0x01700158          ; 02390314
	.word    0x01A00188          ; 02390318
	.word    0x02EC02EC          ; 0239031C
	.word    0x02EC02EC          ; 02390320
	.word    0x02EC02EC          ; 02390324
	.word    0x01D001B8          ; 02390328
	.word    0x020801F0          ; 0239032C
	.word    0x02600234          ; 02390330
	.word    0x02A4028C          ; 02390334
	.word    0x02D402BC          ; 02390338
.loc_0239033C:
	bl       Rtc_023906F0             ; 0239033C eb0000eb
	mov      r0, #0                   ; 02390340 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390344 d40189e5
	mov      r1, r0                   ; 02390348 0010a0e1
	b        .loc_023905E4            ; 0239034C a40000ea
.loc_02390350:
	ldrh     r0, [r8]                 ; 02390350 b000d8e1
	lsl      r0, r0, #0x1e            ; 02390354 000fa0e1
	lsr      r0, r0, #0x1f            ; 02390358 a00fa0e1
	bl       Sub_02390734             ; 0239035C f40000eb
	mov      r0, #0                   ; 02390360 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390364 d40189e5
	mov      r0, #1                   ; 02390368 0100a0e3
.loc_0239036C:
	mov      r1, #0                   ; 0239036C 0010a0e3
	b        .loc_023905E4            ; 02390370 9b0000ea
.loc_02390374:
	mov      r0, r8                   ; 02390374 0800a0e1
	bl       Sub_0239087C             ; 02390378 3f0100eb
	mov      r0, #0                   ; 0239037C 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390380 d40189e5
	mov      r0, #0x10                ; 02390384 1000a0e3
	b        .loc_0239036C            ; 02390388 f7ffffea
.loc_0239038C:
	mov      r0, r8                   ; 0239038C 0800a0e1
	bl       Sub_023908E0             ; 02390390 520100eb
	mov      r0, #0                   ; 02390394 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390398 d40189e5
	mov      r0, #0x11                ; 0239039C 1100a0e3
	b        .loc_0239036C            ; 023903A0 f1ffffea
.loc_023903A4:
	add      r0, r8, #4               ; 023903A4 040088e2
	bl       Sub_0239090C             ; 023903A8 570100eb
	mov      r0, #0                   ; 023903AC 0000a0e3
	str      r0, [sb, #0x1d4]         ; 023903B0 d40189e5
	mov      r0, #0x12                ; 023903B4 1200a0e3
	b        .loc_0239036C            ; 023903B8 ebffffea
.loc_023903BC:
	add      r0, r8, #4               ; 023903BC 040088e2
	bl       Sub_02390970             ; 023903C0 6a0100eb
	cmp      r0, #0                   ; 023903C4 000050e3
	bne      .loc_023903DC            ; 023903C8 0300001a
	str      r7, [sb, #0x1d4]         ; 023903CC d47189e5
	mov      r0, #0x13                ; 023903D0 1300a0e3
.loc_023903D4:
	mov      r1, #2                   ; 023903D4 0210a0e3
	b        .loc_023905E4            ; 023903D8 810000ea
.loc_023903DC:
	mov      r0, #0                   ; 023903DC 0000a0e3
	str      r0, [sb, #0x1d4]         ; 023903E0 d40189e5
	mov      r0, #0x13                ; 023903E4 1300a0e3
	b        .loc_0239036C            ; 023903E8 dfffffea
.loc_023903EC:
	add      r0, r8, #4               ; 023903EC 040088e2
	bl       Sub_02390A48             ; 023903F0 940100eb
	cmp      r0, #0                   ; 023903F4 000050e3
	bne      .loc_02390408            ; 023903F8 0200001a
	str      r6, [sb, #0x1d4]         ; 023903FC d46189e5
	mov      r0, #0x14                ; 02390400 1400a0e3
	b        .loc_023903D4            ; 02390404 f2ffffea
.loc_02390408:
	mov      r0, #0                   ; 02390408 0000a0e3
	str      r0, [sb, #0x1d4]         ; 0239040C d40189e5
	mov      r0, #0x14                ; 02390410 1400a0e3
	b        .loc_0239036C            ; 02390414 d4ffffea
.loc_02390418:
	add      r0, r8, #4               ; 02390418 040088e2
	bl       Sub_02390B18             ; 0239041C bd0100eb
	cmp      r0, #0                   ; 02390420 000050e3
	bne      .loc_02390434            ; 02390424 0200001a
	str      r5, [sb, #0x1d4]         ; 02390428 d45189e5
	mov      r0, #0x15                ; 0239042C 1500a0e3
	b        .loc_023903D4            ; 02390430 e7ffffea
.loc_02390434:
	mov      r0, #0                   ; 02390434 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390438 d40189e5
	mov      r0, #0x15                ; 0239043C 1500a0e3
	b        .loc_0239036C            ; 02390440 c9ffffea
.loc_02390444:
	mov      r0, r8                   ; 02390444 0800a0e1
	bl       Sub_02390BE0             ; 02390448 e40100eb
	mov      r0, #0                   ; 0239044C 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390450 d40189e5
	mov      r0, #0x16                ; 02390454 1600a0e3
	b        .loc_0239036C            ; 02390458 c3ffffea
.loc_0239045C:
	add      r0, r8, #2               ; 0239045C 020088e2
	bl       Rtc_02390C44             ; 02390460 f70100eb
	mov      r0, #0                   ; 02390464 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390468 d40189e5
	mov      r0, #0x17                ; 0239046C 1700a0e3
	b        .loc_0239036C            ; 02390470 bdffffea
.loc_02390474:
	add      r0, r8, #4               ; 02390474 040088e2
	bl       Rtc_02390CA8             ; 02390478 0a0200eb
	mov      r0, #0                   ; 0239047C 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390480 d40189e5
	mov      r0, #0x18                ; 02390484 1800a0e3
	b        .loc_0239036C            ; 02390488 b7ffffea
.loc_0239048C:
	add      r0, r8, #4               ; 0239048C 040088e2
	bl       Rtc_02390D0C             ; 02390490 1d0200eb
	mov      r0, #0                   ; 02390494 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390498 d40189e5
	mov      r0, #0x19                ; 0239049C 1900a0e3
	b        .loc_0239036C            ; 023904A0 b1ffffea
.loc_023904A4:
	mov      r0, r8                   ; 023904A4 0800a0e1
	bl       Rtc_023908A8             ; 023904A8 fe0000eb
	mov      r0, #0                   ; 023904AC 0000a0e3
	str      r0, [sb, #0x1d4]         ; 023904B0 d40189e5
	mov      r0, #0x20                ; 023904B4 2000a0e3
	b        .loc_0239036C            ; 023904B8 abffffea
.loc_023904BC:
	add      r0, r8, #4               ; 023904BC 040088e2
	bl       Sub_0239090C             ; 023904C0 110100eb
	mov      r0, r8                   ; 023904C4 0800a0e1
	bl       Rtc_023908A8             ; 023904C8 f60000eb
	mov      r0, #0                   ; 023904CC 0000a0e3
	str      r0, [sb, #0x1d4]         ; 023904D0 d40189e5
	mov      r0, #0x21                ; 023904D4 2100a0e3
	b        .loc_0239036C            ; 023904D8 a3ffffea
.loc_023904DC:
	add      r0, r8, #4               ; 023904DC 040088e2
	bl       Rtc_02390938             ; 023904E0 140100eb
	mov      r0, #0                   ; 023904E4 0000a0e3
	str      r0, [sb, #0x1d4]         ; 023904E8 d40189e5
	mov      r0, #0x22                ; 023904EC 2200a0e3
	b        .loc_0239036C            ; 023904F0 9dffffea
.loc_023904F4:
	add      r0, r8, #4               ; 023904F4 040088e2
	bl       Sub_023909D8             ; 023904F8 360100eb
	cmp      r0, #0                   ; 023904FC 000050e3
	bne      .loc_02390510            ; 02390500 0200001a
	str      r4, [sb, #0x1d4]         ; 02390504 d44189e5
	mov      r0, #0x23                ; 02390508 2300a0e3
	b        .loc_023903D4            ; 0239050C b0ffffea
.loc_02390510:
	mov      r0, #0                   ; 02390510 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390514 d40189e5
	mov      r0, #0x23                ; 02390518 2300a0e3
	b        .loc_0239036C            ; 0239051C 92ffffea
.loc_02390520:
	add      r0, r8, #4               ; 02390520 040088e2
	bl       Sub_02390AAC             ; 02390524 600100eb
	cmp      r0, #0                   ; 02390528 000050e3
	bne      .loc_0239053C            ; 0239052C 0200001a
	str      sl, [sb, #0x1d4]         ; 02390530 d4a189e5
	mov      r0, #0x24                ; 02390534 2400a0e3
	b        .loc_023903D4            ; 02390538 a5ffffea
.loc_0239053C:
	mov      r0, #0                   ; 0239053C 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390540 d40189e5
	mov      r0, #0x24                ; 02390544 2400a0e3
	b        .loc_0239036C            ; 02390548 87ffffea
.loc_0239054C:
	add      r0, r8, #4               ; 0239054C 040088e2
	bl       Sub_02390B78             ; 02390550 880100eb
	cmp      r0, #0                   ; 02390554 000050e3
	bne      .loc_02390568            ; 02390558 0200001a
	str      fp, [sb, #0x1d4]         ; 0239055C d4b189e5
	mov      r0, #0x25                ; 02390560 2500a0e3
	b        .loc_023903D4            ; 02390564 9affffea
.loc_02390568:
	mov      r0, #0                   ; 02390568 0000a0e3
	str      r0, [sb, #0x1d4]         ; 0239056C d40189e5
	mov      r0, #0x25                ; 02390570 2500a0e3
	b        .loc_0239036C            ; 02390574 7cffffea
.loc_02390578:
	mov      r0, r8                   ; 02390578 0800a0e1
	bl       Rtc_02390C0C             ; 0239057C a20100eb
	mov      r0, #0                   ; 02390580 0000a0e3
	str      r0, [sb, #0x1d4]         ; 02390584 d40189e5
	mov      r0, #0x26                ; 02390588 2600a0e3
	b        .loc_0239036C            ; 0239058C 76ffffea
.loc_02390590:
	add      r0, r8, #2               ; 02390590 020088e2
	bl       Rtc_02390C70             ; 02390594 b50100eb
	mov      r0, #0                   ; 02390598 0000a0e3
	str      r0, [sb, #0x1d4]         ; 0239059C d40189e5
	mov      r0, #0x27                ; 023905A0 2700a0e3
	b        .loc_0239036C            ; 023905A4 70ffffea
.loc_023905A8:
	add      r0, r8, #4               ; 023905A8 040088e2
	bl       Rtc_02390CD4             ; 023905AC c80100eb
	mov      r0, #0                   ; 023905B0 0000a0e3
	str      r0, [sb, #0x1d4]         ; 023905B4 d40189e5
	mov      r0, #0x28                ; 023905B8 2800a0e3
	b        .loc_0239036C            ; 023905BC 6affffea
.loc_023905C0:
	add      r0, r8, #4               ; 023905C0 040088e2
	bl       Rtc_02390D38             ; 023905C4 db0100eb
	mov      r0, #0                   ; 023905C8 0000a0e3
	str      r0, [sb, #0x1d4]         ; 023905CC d40189e5
	mov      r0, #0x29                ; 023905D0 2900a0e3
	b        .loc_0239036C            ; 023905D4 64ffffea
.loc_023905D8:
	mov      r1, #0                   ; 023905D8 0010a0e3
	str      r1, [sb, #0x1d4]         ; 023905DC d41189e5
	mov      r1, #1                   ; 023905E0 0110a0e3
.loc_023905E4:
	bl       Memcpy_02390258          ; 023905E4 1bffffeb
	b        .loc_023902BC            ; 023905E8 33ffffea
	.word    0x02FFFDE8          ; 023905EC
	.word    0x027F648C          ; 023905F0
	.word    0x027F658C          ; 023905F4


Rtc_023905F8::
; General logic (not yet identified)
; arm at 0x023905F8, 0x88 bytes, class: rtc
; calls: Sub_02390BE0, Rtc_02390C44, Rtc_02390C70, Memcpy_02390258
; called from 0 known site(s)
	.arm
	push     {r2, r3, r4, lr}         ; 023905F8 1c402de9
	add      r0, sp, #2               ; 023905FC 02008de2
	bl       Sub_02390BE0             ; 02390600 760100eb
	ldrh     r0, [sp, #2]             ; 02390604 b200dde1
	lsl      r1, r0, #0x1b            ; 02390608 801da0e1
	lsrs     r1, r1, #0x1f            ; 0239060C a11fb0e1
	bne      .loc_02390620            ; 02390610 0200001a
	lsl      r0, r0, #0x1a            ; 02390614 000da0e1
	lsrs     r0, r0, #0x1f            ; 02390618 a00fb0e1
	beq      .loc_02390678            ; 0239061C 1500000a
.loc_02390620:
	add      r0, sp, #0               ; 02390620 00008de2
	bl       Rtc_02390C44             ; 02390624 860100eb
	ldrh     r0, [sp, #2]             ; 02390628 b200dde1
	mov      r4, #0                   ; 0239062C 0040a0e3
	lsl      r0, r0, #0x1b            ; 02390630 800da0e1
	lsrs     r0, r0, #0x1f            ; 02390634 a00fb0e1
	ldrhne   r0, [sp]                 ; 02390638 b000dd11
	orrne    r4, r4, #1               ; 0239063C 01408413
	bicne    r0, r0, #0xf             ; 02390640 0f00c013
	strhne   r0, [sp]                 ; 02390644 b000cd11
	ldrh     r0, [sp, #2]             ; 02390648 b200dde1
	lsl      r0, r0, #0x1a            ; 0239064C 000da0e1
	lsrs     r0, r0, #0x1f            ; 02390650 a00fb0e1
	ldrhne   r0, [sp]                 ; 02390654 b000dd11
	orrne    r4, r4, #2               ; 02390658 02408413
	bicne    r0, r0, #0x40            ; 0239065C 4000c013
	strhne   r0, [sp]                 ; 02390660 b000cd11
	add      r0, sp, #0               ; 02390664 00008de2
	bl       Rtc_02390C70             ; 02390668 800100eb
	mov      r1, r4                   ; 0239066C 0410a0e1
	mov      r0, #0x30                ; 02390670 3000a0e3
	bl       Memcpy_02390258          ; 02390674 f7feffeb
.loc_02390678:
	pop      {r2, r3, r4, lr}         ; 02390678 1c40bde8
	bx       lr                       ; 0239067C 1eff2fe1


Rtc_02390680::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02390680, 0x70 bytes, class: rtc
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02390680 10402de9
	mov      ip, #0                   ; 02390684 00c0a0e3
	mov      r2, ip                   ; 02390688 0c20a0e1
	b        .loc_023906AC            ; 0239068C 060000ea
.loc_02390690:
	lsl      r1, r2, #2               ; 02390690 0211a0e1
	lsr      r1, r0, r1               ; 02390694 3011a0e1
	and      r1, r1, #0xf             ; 02390698 0f1001e2
	cmp      r1, #0xa                 ; 0239069C 0a0051e3
	movhs    r0, #0                   ; 023906A0 0000a023
	bhs      .loc_023906E8            ; 023906A4 0f00002a
	add      r2, r2, #1               ; 023906A8 012082e2
.loc_023906AC:
	cmp      r2, #8                   ; 023906AC 080052e3
	blt      .loc_02390690            ; 023906B0 f6ffffba
	mov      r4, #0                   ; 023906B4 0040a0e3
	mov      lr, #1                   ; 023906B8 01e0a0e3
	mov      r2, #0xa                 ; 023906BC 0a20a0e3
.loc_023906C0:
	lsl      r1, r4, #2               ; 023906C0 0411a0e1
	lsr      r1, r0, r1               ; 023906C4 3011a0e1
	and      r3, r1, #0xf             ; 023906C8 0f3001e2
	mul      r1, lr, r2               ; 023906CC 9e0201e0
	mla      ip, lr, r3, ip           ; 023906D0 9ec32ce0
	add      r4, r4, #1               ; 023906D4 014084e2
	mov      lr, r1                   ; 023906D8 01e0a0e1
	cmp      r4, #8                   ; 023906DC 080054e3
	blt      .loc_023906C0            ; 023906E0 f6ffffba
	mov      r0, ip                   ; 023906E4 0c00a0e1
.loc_023906E8:
	pop      {r4, lr}                 ; 023906E8 1040bde8
	bx       lr                       ; 023906EC 1eff2fe1


Rtc_023906F0::
; General logic (not yet identified)
; arm at 0x023906F0, 0x44 bytes, class: rtc
; calls: RtcCsBegin, RtcWriteCmdByte, RtcWriteBytes, RtcCsEnd
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 023906F0 08402de9
	mov      r0, #0x8000              ; 023906F4 0209a0e3
	bl       #0x33aec78               ; 023906F8 5e7940eb
	ldrh     r0, [sp]                 ; 023906FC b000dde1
	bic      r0, r0, #1               ; 02390700 0100c0e3
	orr      r0, r0, #1               ; 02390704 010080e3
	strh     r0, [sp]                 ; 02390708 b000cde1
	bl       RtcCsBegin               ; 0239070C 140200eb
	mov      r0, #6                   ; 02390710 0600a0e3
	mov      r1, #0                   ; 02390714 0010a0e3
	bl       RtcWriteCmdByte          ; 02390718 2e0200eb
	add      r0, sp, #0               ; 0239071C 00008de2
	mov      r1, #1                   ; 02390720 0110a0e3
	bl       RtcWriteBytes            ; 02390724 470200eb
	bl       RtcCsEnd                 ; 02390728 1d0200eb
	pop      {r3, lr}                 ; 0239072C 0840bde8
	bx       lr                       ; 02390730 1eff2fe1


Sub_02390734::
; General logic (not yet identified)
; arm at 0x02390734, 0x148 bytes
; calls: RtcCommand, RtcCsBegin, RtcWriteCmdByte, RtcWriteBytes, RtcCsEnd, Sub_02390D70, Sub_02390E40
; called from 2 known site(s)
	.arm
	push     {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02390734 fe4f2de9
	mov      sl, r0                   ; 02390738 00a0a0e1
	lsr      r1, sl, #0x1f            ; 0239073C aa1fa0e1
	rsb      r0, r1, sl, lsl #31      ; 02390740 8a0f61e0
	add      r0, r1, r0, ror #31      ; 02390744 e00f81e0
	lsl      r0, r0, #0x10            ; 02390748 0008a0e1
	lsr      sl, r0, #0x10            ; 0239074C 20a8a0e1
	add      r5, sp, #4               ; 02390750 04508de2
	cmp      sl, #1                   ; 02390754 01005ae3
	mov      r4, #3                   ; 02390758 0340a0e3
	bne      .loc_02390874            ; 0239075C 4400001a
	mov      sb, #0x8000              ; 02390760 0299a0e3
	mov      r0, sb                   ; 02390764 0900a0e1
	bl       #0x33aec78               ; 02390768 427940eb
	add      r6, sp, #0               ; 0239076C 00608de2
	mov      r8, #0x86                ; 02390770 8680a0e3
	mov      r7, #0                   ; 02390774 0070a0e3
	mov      fp, #1                   ; 02390778 01b0a0e3
	mov      r0, r8                   ; 0239077C 0800a0e1
	mov      r1, r7                   ; 02390780 0710a0e1
	mov      r2, r6                   ; 02390784 0620a0e1
	mov      r3, fp                   ; 02390788 0b30a0e1
	bl       RtcCommand               ; 0239078C dd0100eb
	ldrh     r0, [sp]                 ; 02390790 b000dde1
	lsl      r1, r0, #0x1e            ; 02390794 001fa0e1
	lsr      r1, r1, #0x1f            ; 02390798 a11fa0e1
	cmp      r1, sl                   ; 0239079C 0a0051e1
	beq      .loc_02390874            ; 023907A0 3300000a
	bic      r1, r0, #2               ; 023907A4 0210c0e3
	lsl      r0, sl, #0x1f            ; 023907A8 8a0fa0e1
	orr      r1, r1, r0, lsr #30      ; 023907AC 201f81e1
	mov      r0, sb                   ; 023907B0 0900a0e1
	strh     r1, [sp]                 ; 023907B4 b010cde1
	bl       #0x33aec78               ; 023907B8 2e7940eb
	bl       RtcCsBegin               ; 023907BC e80100eb
	mov      r1, r7                   ; 023907C0 0710a0e1
	mov      r0, #6                   ; 023907C4 0600a0e3
	bl       RtcWriteCmdByte          ; 023907C8 020200eb
	mov      r0, r6                   ; 023907CC 0600a0e1
	mov      r1, fp                   ; 023907D0 0b10a0e1
	bl       RtcWriteBytes            ; 023907D4 1b0200eb
	bl       RtcCsEnd                 ; 023907D8 f10100eb
	mov      r0, r8                   ; 023907DC 0800a0e1
	mov      r1, #0x10                ; 023907E0 1010a0e3
	mov      r2, r5                   ; 023907E4 0520a0e1
	mov      r3, r4                   ; 023907E8 0430a0e1
	bl       RtcCommand               ; 023907EC c50100eb
	cmp      sl, #0                   ; 023907F0 00005ae3
	mov      r0, r5                   ; 023907F4 0500a0e1
	bne      .loc_02390804            ; 023907F8 0100001a
	bl       Sub_02390D70             ; 023907FC 5b0100eb
	b        .loc_02390808            ; 02390800 000000ea
.loc_02390804:
	bl       Sub_02390E40             ; 02390804 8d0100eb
.loc_02390808:
	bl       RtcCsBegin               ; 02390808 d50100eb
	mov      r0, #6                   ; 0239080C 0600a0e3
	mov      r1, #0x10                ; 02390810 1010a0e3
	bl       RtcWriteCmdByte          ; 02390814 ef0100eb
	mov      r0, r5                   ; 02390818 0500a0e1
	mov      r1, r4                   ; 0239081C 0410a0e1
	bl       RtcWriteBytes            ; 02390820 080200eb
	bl       RtcCsEnd                 ; 02390824 de0100eb
	mov      r3, r4                   ; 02390828 0430a0e1
	mov      r0, #0x86                ; 0239082C 8600a0e3
	mov      r1, #0x50                ; 02390830 5010a0e3
	mov      r2, r5                   ; 02390834 0520a0e1
	bl       RtcCommand               ; 02390838 b20100eb
	cmp      sl, #0                   ; 0239083C 00005ae3
	mov      r0, r5                   ; 02390840 0500a0e1
	bne      .loc_02390850            ; 02390844 0100001a
	bl       Sub_02390D70             ; 02390848 480100eb
	b        .loc_02390854            ; 0239084C 000000ea
.loc_02390850:
	bl       Sub_02390E40             ; 02390850 7a0100eb
.loc_02390854:
	bl       RtcCsBegin               ; 02390854 c20100eb
	mov      r0, #6                   ; 02390858 0600a0e3
	mov      r1, #0x50                ; 0239085C 5010a0e3
	bl       RtcWriteCmdByte          ; 02390860 dc0100eb
	add      r0, sp, #4               ; 02390864 04008de2
	mov      r1, #3                   ; 02390868 0310a0e3
	bl       RtcWriteBytes            ; 0239086C f50100eb
	bl       RtcCsEnd                 ; 02390870 cb0100eb
.loc_02390874:
	pop      {r1, r2, r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02390874 fe4fbde8
	bx       lr                       ; 02390878 1eff2fe1


Sub_0239087C::
; General logic (not yet identified)
; arm at 0x0239087C, 0x2C bytes
; calls: RtcCommand
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0239087C 10402de9
	mov      r4, r0                   ; 02390880 0040a0e1
	mov      r0, #0x8000              ; 02390884 0209a0e3
	bl       #0x33aec78               ; 02390888 fa7840eb
	mov      r2, r4                   ; 0239088C 0420a0e1
	mov      r0, #0x86                ; 02390890 8600a0e3
	mov      r1, #0x20                ; 02390894 2010a0e3
	mov      r3, #7                   ; 02390898 0730a0e3
	bl       RtcCommand               ; 0239089C 990100eb
	pop      {r4, lr}                 ; 023908A0 1040bde8
	bx       lr                       ; 023908A4 1eff2fe1


Rtc_023908A8::
; General logic (not yet identified)
; arm at 0x023908A8, 0x38 bytes, class: rtc
; calls: RtcCsBegin, RtcWriteCmdByte, RtcWriteBytes, RtcCsEnd
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 023908A8 10402de9
	mov      r4, r0                   ; 023908AC 0040a0e1
	mov      r0, #0x8000              ; 023908B0 0209a0e3
	bl       #0x33aec78               ; 023908B4 ef7840eb
	bl       RtcCsBegin               ; 023908B8 a90100eb
	mov      r0, #6                   ; 023908BC 0600a0e3
	mov      r1, #0x20                ; 023908C0 2010a0e3
	bl       RtcWriteCmdByte          ; 023908C4 c30100eb
	mov      r0, r4                   ; 023908C8 0400a0e1
	mov      r1, #7                   ; 023908CC 0710a0e3
	bl       RtcWriteBytes            ; 023908D0 dc0100eb
	bl       RtcCsEnd                 ; 023908D4 b20100eb
	pop      {r4, lr}                 ; 023908D8 1040bde8
	bx       lr                       ; 023908DC 1eff2fe1


Sub_023908E0::
; General logic (not yet identified)
; arm at 0x023908E0, 0x2C bytes
; calls: RtcCommand
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 023908E0 10402de9
	mov      r4, r0                   ; 023908E4 0040a0e1
	mov      r0, #0x8000              ; 023908E8 0209a0e3
	bl       #0x33aec78               ; 023908EC e17840eb
	mov      r2, r4                   ; 023908F0 0420a0e1
	mov      r0, #0x86                ; 023908F4 8600a0e3
	mov      r1, #0x20                ; 023908F8 2010a0e3
	mov      r3, #4                   ; 023908FC 0430a0e3
	bl       RtcCommand               ; 02390900 800100eb
	pop      {r4, lr}                 ; 02390904 1040bde8
	bx       lr                       ; 02390908 1eff2fe1


Sub_0239090C::
; General logic (not yet identified)
; arm at 0x0239090C, 0x2C bytes
; calls: RtcCommand
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0239090C 10402de9
	mov      r4, r0                   ; 02390910 0040a0e1
	mov      r0, #0x8000              ; 02390914 0209a0e3
	bl       #0x33aec78               ; 02390918 d67840eb
	mov      r2, r4                   ; 0239091C 0420a0e1
	mov      r0, #0x86                ; 02390920 8600a0e3
	mov      r1, #0x60                ; 02390924 6010a0e3
	mov      r3, #3                   ; 02390928 0330a0e3
	bl       RtcCommand               ; 0239092C 750100eb
	pop      {r4, lr}                 ; 02390930 1040bde8
	bx       lr                       ; 02390934 1eff2fe1


Rtc_02390938::
; General logic (not yet identified)
; arm at 0x02390938, 0x38 bytes, class: rtc
; calls: RtcCsBegin, RtcWriteCmdByte, RtcWriteBytes, RtcCsEnd
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02390938 10402de9
	mov      r4, r0                   ; 0239093C 0040a0e1
	mov      r0, #0x8000              ; 02390940 0209a0e3
	bl       #0x33aec78               ; 02390944 cb7840eb
	bl       RtcCsBegin               ; 02390948 850100eb
	mov      r0, #6                   ; 0239094C 0600a0e3
	mov      r1, #0x60                ; 02390950 6010a0e3
	bl       RtcWriteCmdByte          ; 02390954 9f0100eb
	mov      r0, r4                   ; 02390958 0400a0e1
	mov      r1, #3                   ; 0239095C 0310a0e3
	bl       RtcWriteBytes            ; 02390960 b80100eb
	bl       RtcCsEnd                 ; 02390964 8e0100eb
	pop      {r4, lr}                 ; 02390968 1040bde8
	bx       lr                       ; 0239096C 1eff2fe1


Sub_02390970::
; General logic (not yet identified)
; arm at 0x02390970, 0x68 bytes
; calls: RtcCommand
; called from 1 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 02390970 7c402de9
	mov      r6, r0                   ; 02390974 0060a0e1
	mov      r0, #0x8000              ; 02390978 0209a0e3
	bl       #0x33aec78               ; 0239097C bd7840eb
	mov      r5, #0x86                ; 02390980 8650a0e3
	mov      r4, #1                   ; 02390984 0140a0e3
	add      r2, sp, #0               ; 02390988 00208de2
	mov      r0, r5                   ; 0239098C 0500a0e1
	mov      r3, r4                   ; 02390990 0430a0e1
	mov      r1, #0x40                ; 02390994 4010a0e3
	bl       RtcCommand               ; 02390998 5a0100eb
	ldrh     r0, [sp]                 ; 0239099C b000dde1
	lsl      r0, r0, #0x1c            ; 023909A0 000ea0e1
	lsr      r0, r0, #0x1c            ; 023909A4 200ea0e1
	and      r0, r0, #0xb             ; 023909A8 0b0000e2
	cmp      r0, #1                   ; 023909AC 010050e3
	movne    r0, #0                   ; 023909B0 0000a013
	bne      .loc_023909D0            ; 023909B4 0500001a
	mov      r0, r5                   ; 023909B8 0500a0e1
	mov      r2, r6                   ; 023909BC 0620a0e1
	mov      r3, r4                   ; 023909C0 0430a0e1
	mov      r1, #0x10                ; 023909C4 1010a0e3
	bl       RtcCommand               ; 023909C8 4e0100eb
	mov      r0, r4                   ; 023909CC 0400a0e1
.loc_023909D0:
	pop      {r2, r3, r4, r5, r6, lr} ; 023909D0 7c40bde8
	bx       lr                       ; 023909D4 1eff2fe1


Sub_023909D8::
; General logic (not yet identified)
; arm at 0x023909D8, 0x70 bytes
; calls: RtcCommand, RtcCsBegin, RtcWriteCmdByte, RtcWriteBytes, RtcCsEnd
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023909D8 38402de9
	mov      r5, r0                   ; 023909DC 0050a0e1
	mov      r0, #0x8000              ; 023909E0 0209a0e3
	bl       #0x33aec78               ; 023909E4 a37840eb
	mov      r4, #1                   ; 023909E8 0140a0e3
	add      r2, sp, #0               ; 023909EC 00208de2
	mov      r3, r4                   ; 023909F0 0430a0e1
	mov      r0, #0x86                ; 023909F4 8600a0e3
	mov      r1, #0x40                ; 023909F8 4010a0e3
	bl       RtcCommand               ; 023909FC 410100eb
	ldrh     r0, [sp]                 ; 02390A00 b000dde1
	lsl      r0, r0, #0x1c            ; 02390A04 000ea0e1
	lsr      r0, r0, #0x1c            ; 02390A08 200ea0e1
	and      r0, r0, #0xb             ; 02390A0C 0b0000e2
	cmp      r0, #1                   ; 02390A10 010050e3
	movne    r0, #0                   ; 02390A14 0000a013
	bne      .loc_02390A40            ; 02390A18 0800001a
	bl       RtcCsBegin               ; 02390A1C 500100eb
	mov      r0, #6                   ; 02390A20 0600a0e3
	mov      r1, #0x10                ; 02390A24 1010a0e3
	bl       RtcWriteCmdByte          ; 02390A28 6a0100eb
	mov      r0, r5                   ; 02390A2C 0500a0e1
	mov      r1, r4                   ; 02390A30 0410a0e1
	bl       RtcWriteBytes            ; 02390A34 830100eb
	bl       RtcCsEnd                 ; 02390A38 590100eb
	mov      r0, r4                   ; 02390A3C 0400a0e1
.loc_02390A40:
	pop      {r3, r4, r5, lr}         ; 02390A40 3840bde8
	bx       lr                       ; 02390A44 1eff2fe1


Sub_02390A48::
; General logic (not yet identified)
; arm at 0x02390A48, 0x64 bytes
; calls: RtcCommand
; called from 1 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 02390A48 7c402de9
	mov      r6, r0                   ; 02390A4C 0060a0e1
	mov      r0, #0x8000              ; 02390A50 0209a0e3
	bl       #0x33aec78               ; 02390A54 877840eb
	mov      r5, #0x86                ; 02390A58 8650a0e3
	mov      r4, #1                   ; 02390A5C 0140a0e3
	add      r2, sp, #0               ; 02390A60 00208de2
	mov      r0, r5                   ; 02390A64 0500a0e1
	mov      r3, r4                   ; 02390A68 0430a0e1
	mov      r1, #0x40                ; 02390A6C 4010a0e3
	bl       RtcCommand               ; 02390A70 240100eb
	ldrh     r0, [sp]                 ; 02390A74 b000dde1
	lsl      r0, r0, #0x1c            ; 02390A78 000ea0e1
	lsr      r0, r0, #0x1c            ; 02390A7C 200ea0e1
	cmp      r0, #4                   ; 02390A80 040050e3
	movne    r0, #0                   ; 02390A84 0000a013
	bne      .loc_02390AA4            ; 02390A88 0500001a
	mov      r0, r5                   ; 02390A8C 0500a0e1
	mov      r2, r6                   ; 02390A90 0620a0e1
	mov      r1, #0x10                ; 02390A94 1010a0e3
	mov      r3, #3                   ; 02390A98 0330a0e3
	bl       RtcCommand               ; 02390A9C 190100eb
	mov      r0, r4                   ; 02390AA0 0400a0e1
.loc_02390AA4:
	pop      {r2, r3, r4, r5, r6, lr} ; 02390AA4 7c40bde8
	bx       lr                       ; 02390AA8 1eff2fe1


Sub_02390AAC::
; General logic (not yet identified)
; arm at 0x02390AAC, 0x6C bytes
; calls: RtcCommand, RtcCsBegin, RtcWriteCmdByte, RtcWriteBytes, RtcCsEnd
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02390AAC 38402de9
	mov      r5, r0                   ; 02390AB0 0050a0e1
	mov      r0, #0x8000              ; 02390AB4 0209a0e3
	bl       #0x33aec78               ; 02390AB8 6e7840eb
	mov      r4, #1                   ; 02390ABC 0140a0e3
	add      r2, sp, #0               ; 02390AC0 00208de2
	mov      r3, r4                   ; 02390AC4 0430a0e1
	mov      r0, #0x86                ; 02390AC8 8600a0e3
	mov      r1, #0x40                ; 02390ACC 4010a0e3
	bl       RtcCommand               ; 02390AD0 0c0100eb
	ldrh     r0, [sp]                 ; 02390AD4 b000dde1
	lsl      r0, r0, #0x1c            ; 02390AD8 000ea0e1
	lsr      r0, r0, #0x1c            ; 02390ADC 200ea0e1
	cmp      r0, #4                   ; 02390AE0 040050e3
	movne    r0, #0                   ; 02390AE4 0000a013
	bne      .loc_02390B10            ; 02390AE8 0800001a
	bl       RtcCsBegin               ; 02390AEC 1c0100eb
	mov      r0, #6                   ; 02390AF0 0600a0e3
	mov      r1, #0x10                ; 02390AF4 1010a0e3
	bl       RtcWriteCmdByte          ; 02390AF8 360100eb
	mov      r0, r5                   ; 02390AFC 0500a0e1
	mov      r1, #3                   ; 02390B00 0310a0e3
	bl       RtcWriteBytes            ; 02390B04 4f0100eb
	bl       RtcCsEnd                 ; 02390B08 250100eb
	mov      r0, r4                   ; 02390B0C 0400a0e1
.loc_02390B10:
	pop      {r3, r4, r5, lr}         ; 02390B10 3840bde8
	bx       lr                       ; 02390B14 1eff2fe1


Sub_02390B18::
; General logic (not yet identified)
; arm at 0x02390B18, 0x60 bytes
; calls: RtcCommand
; called from 1 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, lr} ; 02390B18 7c402de9
	mov      r6, r0                   ; 02390B1C 0060a0e1
	mov      r0, #0x8000              ; 02390B20 0209a0e3
	bl       #0x33aec78               ; 02390B24 537840eb
	mov      r5, #0x86                ; 02390B28 8650a0e3
	mov      r4, #1                   ; 02390B2C 0140a0e3
	add      r2, sp, #0               ; 02390B30 00208de2
	mov      r0, r5                   ; 02390B34 0500a0e1
	mov      r3, r4                   ; 02390B38 0430a0e1
	mov      r1, #0x40                ; 02390B3C 4010a0e3
	bl       RtcCommand               ; 02390B40 f00000eb
	ldrh     r0, [sp]                 ; 02390B44 b000dde1
	lsl      r0, r0, #0x19            ; 02390B48 800ca0e1
	lsrs     r0, r0, #0x1f            ; 02390B4C a00fb0e1
	moveq    r0, #0                   ; 02390B50 0000a003
	beq      .loc_02390B70            ; 02390B54 0500000a
	mov      r0, r5                   ; 02390B58 0500a0e1
	mov      r2, r6                   ; 02390B5C 0620a0e1
	mov      r1, #0x50                ; 02390B60 5010a0e3
	mov      r3, #3                   ; 02390B64 0330a0e3
	bl       RtcCommand               ; 02390B68 e60000eb
	mov      r0, r4                   ; 02390B6C 0400a0e1
.loc_02390B70:
	pop      {r2, r3, r4, r5, r6, lr} ; 02390B70 7c40bde8
	bx       lr                       ; 02390B74 1eff2fe1


Sub_02390B78::
; General logic (not yet identified)
; arm at 0x02390B78, 0x68 bytes
; calls: RtcCommand, RtcCsBegin, RtcWriteCmdByte, RtcWriteBytes, RtcCsEnd
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02390B78 38402de9
	mov      r5, r0                   ; 02390B7C 0050a0e1
	mov      r0, #0x8000              ; 02390B80 0209a0e3
	bl       #0x33aec78               ; 02390B84 3b7840eb
	mov      r4, #1                   ; 02390B88 0140a0e3
	add      r2, sp, #0               ; 02390B8C 00208de2
	mov      r3, r4                   ; 02390B90 0430a0e1
	mov      r0, #0x86                ; 02390B94 8600a0e3
	mov      r1, #0x40                ; 02390B98 4010a0e3
	bl       RtcCommand               ; 02390B9C d90000eb
	ldrh     r0, [sp]                 ; 02390BA0 b000dde1
	lsl      r0, r0, #0x19            ; 02390BA4 800ca0e1
	lsrs     r0, r0, #0x1f            ; 02390BA8 a00fb0e1
	moveq    r0, #0                   ; 02390BAC 0000a003
	beq      .loc_02390BD8            ; 02390BB0 0800000a
	bl       RtcCsBegin               ; 02390BB4 ea0000eb
	mov      r0, #6                   ; 02390BB8 0600a0e3
	mov      r1, #0x50                ; 02390BBC 5010a0e3
	bl       RtcWriteCmdByte          ; 02390BC0 040100eb
	mov      r0, r5                   ; 02390BC4 0500a0e1
	mov      r1, #3                   ; 02390BC8 0310a0e3
	bl       RtcWriteBytes            ; 02390BCC 1d0100eb
	bl       RtcCsEnd                 ; 02390BD0 f30000eb
	mov      r0, r4                   ; 02390BD4 0400a0e1
.loc_02390BD8:
	pop      {r3, r4, r5, lr}         ; 02390BD8 3840bde8
	bx       lr                       ; 02390BDC 1eff2fe1


Sub_02390BE0::
; General logic (not yet identified)
; arm at 0x02390BE0, 0x2C bytes
; calls: RtcCommand
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02390BE0 10402de9
	mov      r4, r0                   ; 02390BE4 0040a0e1
	mov      r0, #0x8000              ; 02390BE8 0209a0e3
	bl       #0x33aec78               ; 02390BEC 217840eb
	mov      r2, r4                   ; 02390BF0 0420a0e1
	mov      r0, #0x86                ; 02390BF4 8600a0e3
	mov      r1, #0                   ; 02390BF8 0010a0e3
	mov      r3, #1                   ; 02390BFC 0130a0e3
	bl       RtcCommand               ; 02390C00 c00000eb
	pop      {r4, lr}                 ; 02390C04 1040bde8
	bx       lr                       ; 02390C08 1eff2fe1


Rtc_02390C0C::
; General logic (not yet identified)
; arm at 0x02390C0C, 0x38 bytes, class: rtc
; calls: RtcCsBegin, RtcWriteCmdByte, RtcWriteBytes, RtcCsEnd
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02390C0C 10402de9
	mov      r4, r0                   ; 02390C10 0040a0e1
	mov      r0, #0x8000              ; 02390C14 0209a0e3
	bl       #0x33aec78               ; 02390C18 167840eb
	bl       RtcCsBegin               ; 02390C1C d00000eb
	mov      r0, #6                   ; 02390C20 0600a0e3
	mov      r1, #0                   ; 02390C24 0010a0e3
	bl       RtcWriteCmdByte          ; 02390C28 ea0000eb
	mov      r0, r4                   ; 02390C2C 0400a0e1
	mov      r1, #1                   ; 02390C30 0110a0e3
	bl       RtcWriteBytes            ; 02390C34 030100eb
	bl       RtcCsEnd                 ; 02390C38 d90000eb
	pop      {r4, lr}                 ; 02390C3C 1040bde8
	bx       lr                       ; 02390C40 1eff2fe1


Rtc_02390C44::
; General logic (not yet identified)
; arm at 0x02390C44, 0x2C bytes, class: rtc
; calls: RtcCommand
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02390C44 10402de9
	mov      r4, r0                   ; 02390C48 0040a0e1
	mov      r0, #0x8000              ; 02390C4C 0209a0e3
	bl       #0x33aec78               ; 02390C50 087840eb
	mov      r2, r4                   ; 02390C54 0420a0e1
	mov      r0, #0x86                ; 02390C58 8600a0e3
	mov      r1, #0x40                ; 02390C5C 4010a0e3
	mov      r3, #1                   ; 02390C60 0130a0e3
	bl       RtcCommand               ; 02390C64 a70000eb
	pop      {r4, lr}                 ; 02390C68 1040bde8
	bx       lr                       ; 02390C6C 1eff2fe1


Rtc_02390C70::
; General logic (not yet identified)
; arm at 0x02390C70, 0x38 bytes, class: rtc
; calls: RtcCsBegin, RtcWriteCmdByte, RtcWriteBytes, RtcCsEnd
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02390C70 10402de9
	mov      r4, r0                   ; 02390C74 0040a0e1
	mov      r0, #0x8000              ; 02390C78 0209a0e3
	bl       #0x33aec78               ; 02390C7C fd7740eb
	bl       RtcCsBegin               ; 02390C80 b70000eb
	mov      r0, #6                   ; 02390C84 0600a0e3
	mov      r1, #0x40                ; 02390C88 4010a0e3
	bl       RtcWriteCmdByte          ; 02390C8C d10000eb
	mov      r0, r4                   ; 02390C90 0400a0e1
	mov      r1, #1                   ; 02390C94 0110a0e3
	bl       RtcWriteBytes            ; 02390C98 ea0000eb
	bl       RtcCsEnd                 ; 02390C9C c00000eb
	pop      {r4, lr}                 ; 02390CA0 1040bde8
	bx       lr                       ; 02390CA4 1eff2fe1


Rtc_02390CA8::
; General logic (not yet identified)
; arm at 0x02390CA8, 0x2C bytes, class: rtc
; calls: RtcCommand
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02390CA8 10402de9
	mov      r4, r0                   ; 02390CAC 0040a0e1
	mov      r0, #0x8000              ; 02390CB0 0209a0e3
	bl       #0x33aec78               ; 02390CB4 ef7740eb
	mov      r2, r4                   ; 02390CB8 0420a0e1
	mov      r0, #0x86                ; 02390CBC 8600a0e3
	mov      r1, #0x30                ; 02390CC0 3010a0e3
	mov      r3, #1                   ; 02390CC4 0130a0e3
	bl       RtcCommand               ; 02390CC8 8e0000eb
	pop      {r4, lr}                 ; 02390CCC 1040bde8
	bx       lr                       ; 02390CD0 1eff2fe1


Rtc_02390CD4::
; General logic (not yet identified)
; arm at 0x02390CD4, 0x38 bytes, class: rtc
; calls: RtcCsBegin, RtcWriteCmdByte, RtcWriteBytes, RtcCsEnd
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02390CD4 10402de9
	mov      r4, r0                   ; 02390CD8 0040a0e1
	mov      r0, #0x8000              ; 02390CDC 0209a0e3
	bl       #0x33aec78               ; 02390CE0 e47740eb
	bl       RtcCsBegin               ; 02390CE4 9e0000eb
	mov      r0, #6                   ; 02390CE8 0600a0e3
	mov      r1, #0x30                ; 02390CEC 3010a0e3
	bl       RtcWriteCmdByte          ; 02390CF0 b80000eb
	mov      r0, r4                   ; 02390CF4 0400a0e1
	mov      r1, #1                   ; 02390CF8 0110a0e3
	bl       RtcWriteBytes            ; 02390CFC d10000eb
	bl       RtcCsEnd                 ; 02390D00 a70000eb
	pop      {r4, lr}                 ; 02390D04 1040bde8
	bx       lr                       ; 02390D08 1eff2fe1


Rtc_02390D0C::
; General logic (not yet identified)
; arm at 0x02390D0C, 0x2C bytes, class: rtc
; calls: RtcCommand
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02390D0C 10402de9
	mov      r4, r0                   ; 02390D10 0040a0e1
	mov      r0, #0x8000              ; 02390D14 0209a0e3
	bl       #0x33aec78               ; 02390D18 d67740eb
	mov      r2, r4                   ; 02390D1C 0420a0e1
	mov      r0, #0x86                ; 02390D20 8600a0e3
	mov      r1, #0x70                ; 02390D24 7010a0e3
	mov      r3, #1                   ; 02390D28 0130a0e3
	bl       RtcCommand               ; 02390D2C 750000eb
	pop      {r4, lr}                 ; 02390D30 1040bde8
	bx       lr                       ; 02390D34 1eff2fe1


Rtc_02390D38::
; General logic (not yet identified)
; arm at 0x02390D38, 0x38 bytes, class: rtc
; calls: RtcCsBegin, RtcWriteCmdByte, RtcWriteBytes, RtcCsEnd
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02390D38 10402de9
	mov      r4, r0                   ; 02390D3C 0040a0e1
	mov      r0, #0x8000              ; 02390D40 0209a0e3
	bl       #0x33aec78               ; 02390D44 cb7740eb
	bl       RtcCsBegin               ; 02390D48 850000eb
	mov      r0, #6                   ; 02390D4C 0600a0e3
	mov      r1, #0x70                ; 02390D50 7010a0e3
	bl       RtcWriteCmdByte          ; 02390D54 9f0000eb
	mov      r0, r4                   ; 02390D58 0400a0e1
	mov      r1, #1                   ; 02390D5C 0110a0e3
	bl       RtcWriteBytes            ; 02390D60 b80000eb
	bl       RtcCsEnd                 ; 02390D64 8e0000eb
	pop      {r4, lr}                 ; 02390D68 1040bde8
	bx       lr                       ; 02390D6C 1eff2fe1


Sub_02390D70::
; Leaf function (calls nothing)
; arm at 0x02390D70, 0xD0 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0]                 ; 02390D70 002090e5
	lsl      r1, r2, #0x12            ; 02390D74 0219a0e1
	lsr      r1, r1, #0x1a            ; 02390D78 211da0e1
	cmp      r1, #0x23                ; 02390D7C 230051e3
	bhi      .loc_02390E2C            ; 02390D80 2900008a
	add      r1, pc, r1, lsl #1       ; 02390D84 81108fe0
	ldrh     r1, [r1, #4]             ; 02390D88 b410d1e1
	add      pc, pc, r1               ; 02390D8C 01f08fe0
	.word    0x00440044          ; 02390D90
	.word    0x00440044          ; 02390D94
	.word    0x00440044          ; 02390D98
	.word    0x00440044          ; 02390D9C
	.word    0x00440044          ; 02390DA0
	.word    0x00980098          ; 02390DA4
	.word    0x00980098          ; 02390DA8
	.word    0x00980098          ; 02390DAC
	.word    0x00440044          ; 02390DB0
	.word    0x00500050          ; 02390DB4
	.word    0x00500050          ; 02390DB8
	.word    0x00500050          ; 02390DBC
	.word    0x00500050          ; 02390DC0
	.word    0x00980098          ; 02390DC4
	.word    0x00980098          ; 02390DC8
	.word    0x00980098          ; 02390DCC
	.word    0x00740074          ; 02390DD0
	.word    0x00500050          ; 02390DD4
.loc_02390DD8:
	bic      r1, r2, #0x4000          ; 02390DD8 0119c2e3
	str      r1, [r0]                 ; 02390DDC 001080e5
	bx       lr                       ; 02390DE0 1eff2fe1
.loc_02390DE4:
	orr      r2, r2, #0x4000          ; 02390DE4 012982e3
	lsl      r1, r2, #0x12            ; 02390DE8 0219a0e1
	lsr      r1, r1, #0x1a            ; 02390DEC 211da0e1
	sub      r1, r1, #0x12            ; 02390DF0 121041e2
	bic      r2, r2, #0x3f00          ; 02390DF4 3f2cc2e3
	lsl      r1, r1, #0x1a            ; 02390DF8 011da0e1
	orr      r1, r2, r1, lsr #18      ; 02390DFC 211982e1
	str      r1, [r0]                 ; 02390E00 001080e5
	bx       lr                       ; 02390E04 1eff2fe1
.loc_02390E08:
	orr      r2, r2, #0x4000          ; 02390E08 012982e3
	lsl      r1, r2, #0x12            ; 02390E0C 0219a0e1
	lsr      r1, r1, #0x1a            ; 02390E10 211da0e1
	sub      r1, r1, #0x18            ; 02390E14 181041e2
	bic      r2, r2, #0x3f00          ; 02390E18 3f2cc2e3
	lsl      r1, r1, #0x1a            ; 02390E1C 011da0e1
	orr      r1, r2, r1, lsr #18      ; 02390E20 211982e1
	str      r1, [r0]                 ; 02390E24 001080e5
	bx       lr                       ; 02390E28 1eff2fe1
.loc_02390E2C:
	ldr      r1, [r0]                 ; 02390E2C 001090e5
	bic      r1, r1, #0x4000          ; 02390E30 0119c1e3
	bic      r1, r1, #0x3f00          ; 02390E34 3f1cc1e3
	str      r1, [r0]                 ; 02390E38 001080e5
	bx       lr                       ; 02390E3C 1eff2fe1


Sub_02390E40::
; Leaf function (calls nothing)
; arm at 0x02390E40, 0xC8 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0]                 ; 02390E40 002090e5
	lsl      r1, r2, #0x12            ; 02390E44 0219a0e1
	lsr      r3, r1, #0x1a            ; 02390E48 213da0e1
	cmp      r3, #0x23                ; 02390E4C 230053e3
	bhi      .loc_02390EF4            ; 02390E50 2700008a
	add      r1, pc, r3, lsl #1       ; 02390E54 83108fe0
	ldrh     r1, [r1, #4]             ; 02390E58 b410d1e1
	add      pc, pc, r1               ; 02390E5C 01f08fe0
	.word    0x00440044          ; 02390E60
	.word    0x00440044          ; 02390E64
	.word    0x00440044          ; 02390E68
	.word    0x00440044          ; 02390E6C
	.word    0x00640064          ; 02390E70
	.word    0x00900090          ; 02390E74
	.word    0x00900090          ; 02390E78
	.word    0x00900090          ; 02390E7C
	.word    0x00440044          ; 02390E80
	.word    0x00840084          ; 02390E84
	.word    0x00840084          ; 02390E88
	.word    0x00840084          ; 02390E8C
	.word    0x00840084          ; 02390E90
	.word    0x00900090          ; 02390E94
	.word    0x00900090          ; 02390E98
	.word    0x00900090          ; 02390E9C
	.word    0x00840084          ; 02390EA0
	.word    0x00840084          ; 02390EA4
.loc_02390EA8:
	lsl      r1, r2, #0x11            ; 02390EA8 8218a0e1
	lsrs     r1, r1, #0x1f            ; 02390EAC a11fb0e1
	addne    r1, r3, #0x12            ; 02390EB0 12108312
	bicne    r2, r2, #0x3f00          ; 02390EB4 3f2cc213
	lslne    r1, r1, #0x1a            ; 02390EB8 011da011
	orrne    r1, r2, r1, lsr #18      ; 02390EBC 21198211
	strne    r1, [r0]                 ; 02390EC0 00108015
	bx       lr                       ; 02390EC4 1eff2fe1
.loc_02390EC8:
	lsl      r1, r2, #0x11            ; 02390EC8 8218a0e1
	lsrs     r1, r1, #0x1f            ; 02390ECC a11fb0e1
	addne    r1, r3, #0x18            ; 02390ED0 18108312
	bicne    r2, r2, #0x3f00          ; 02390ED4 3f2cc213
	lslne    r1, r1, #0x1a            ; 02390ED8 011da011
	orrne    r1, r2, r1, lsr #18      ; 02390EDC 21198211
	strne    r1, [r0]                 ; 02390EE0 00108015
	bx       lr                       ; 02390EE4 1eff2fe1
.loc_02390EE8:
	orr      r1, r2, #0x4000          ; 02390EE8 011982e3
	str      r1, [r0]                 ; 02390EEC 001080e5
	bx       lr                       ; 02390EF0 1eff2fe1
.loc_02390EF4:
	ldr      r1, [r0]                 ; 02390EF4 001090e5
	bic      r1, r1, #0x4000          ; 02390EF8 0119c1e3
	bic      r1, r1, #0x3f00          ; 02390EFC 3f1cc1e3
	str      r1, [r0]                 ; 02390F00 001080e5
	bx       lr                       ; 02390F04 1eff2fe1


RtcCommand::
; General logic (not yet identified)
; arm at 0x02390F08, 0x5C bytes
; calls: RtcCsBegin, RtcWriteCmdByte, RtcReadBytes, RtcWriteBytes, RtcCsEnd
; called from 14 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02390F08 f8402de9
	mov      r7, r0                   ; 02390F0C 0070a0e1
	mov      r6, r1                   ; 02390F10 0160a0e1
	mov      r5, r2                   ; 02390F14 0250a0e1
	mov      r4, r3                   ; 02390F18 0340a0e1
	bl       RtcCsBegin               ; 02390F1C 100000eb
	mov      r0, r7                   ; 02390F20 0700a0e1
	mov      r1, r6                   ; 02390F24 0610a0e1
	bl       RtcWriteCmdByte          ; 02390F28 2a0000eb
	cmp      r7, #6                   ; 02390F2C 060057e3
	beq      .loc_02390F4C            ; 02390F30 0500000a
	cmp      r7, #0x86                ; 02390F34 860057e3
	bne      .loc_02390F58            ; 02390F38 0600001a
	mov      r0, r5                   ; 02390F3C 0500a0e1
	mov      r1, r4                   ; 02390F40 0410a0e1
	bl       RtcReadBytes             ; 02390F44 630000eb
	b        .loc_02390F58            ; 02390F48 020000ea
.loc_02390F4C:
	mov      r0, r5                   ; 02390F4C 0500a0e1
	mov      r1, r4                   ; 02390F50 0410a0e1
	bl       RtcWriteBytes            ; 02390F54 3b0000eb
.loc_02390F58:
	bl       RtcCsEnd                 ; 02390F58 110000eb
	pop      {r3, r4, r5, r6, r7, lr} ; 02390F5C f840bde8
	bx       lr                       ; 02390F60 1eff2fe1


RtcCsBegin::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); RTC
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02390F64, 0x40 bytes, class: rtc
; called from 12 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 02390F64 01c3a0e3
	; HW: RTC
	add      ip, ip, #0x138           ; 02390F68 4ecf8ce2
	; HW: RTC
	ldrh     r0, [ip]                 ; 02390F6C b000dce1
	bic      r0, r0, #0x77            ; 02390F70 7700c0e3
	orr      r0, r0, #0x72            ; 02390F74 720080e3
	; HW: RTC
	strh     r0, [ip]                 ; 02390F78 b000cce1
	mov      r3, #2                   ; 02390F7C 0230a0e3
.loc_02390F80:
	subs     r3, r3, #1               ; 02390F80 013053e2
	bne      .loc_02390F80            ; 02390F84 fdffff1a
	bic      r0, r0, #4               ; 02390F88 0400c0e3
	orr      r0, r0, #4               ; 02390F8C 040080e3
	; HW: RTC
	strh     r0, [ip]                 ; 02390F90 b000cce1
	mov      r3, #2                   ; 02390F94 0230a0e3
.loc_02390F98:
	subs     r3, r3, #1               ; 02390F98 013053e2
	bne      .loc_02390F98            ; 02390F9C fdffff1a
	bx       lr                       ; 02390FA0 1eff2fe1


RtcCsEnd::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); RTC
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02390FA4, 0x34 bytes, class: rtc
; called from 12 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 02390FA4 01c3a0e3
	; HW: RTC
	add      ip, ip, #0x138           ; 02390FA8 4ecf8ce2
	mov      r3, #2                   ; 02390FAC 0230a0e3
.loc_02390FB0:
	subs     r3, r3, #1               ; 02390FB0 013053e2
	bne      .loc_02390FB0            ; 02390FB4 fdffff1a
	; HW: RTC
	ldrh     r0, [ip]                 ; 02390FB8 b000dce1
	bic      r0, r0, #4               ; 02390FBC 0400c0e3
	orr      r0, r0, #0               ; 02390FC0 000080e3
	; HW: RTC
	strh     r0, [ip]                 ; 02390FC4 b000cce1
	mov      r3, #2                   ; 02390FC8 0230a0e3
.loc_02390FCC:
	subs     r3, r3, #1               ; 02390FCC 013053e2
	bne      .loc_02390FCC            ; 02390FD0 fdffff1a
	bx       lr                       ; 02390FD4 1eff2fe1


RtcWriteCmdByte::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); RTC
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02390FD8, 0x70 bytes, class: rtc
; called from 12 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 02390FD8 01c3a0e3
	; HW: RTC
	add      ip, ip, #0x138           ; 02390FDC 4ecf8ce2
	orr      r1, r0, r1               ; 02390FE0 011080e1
	; HW: RTC
	ldrh     r0, [ip]                 ; 02390FE4 b000dce1
	bic      r0, r0, #0x77            ; 02390FE8 7700c0e3
	orr      r0, r0, #0x74            ; 02390FEC 740080e3
	mov      r2, #0                   ; 02390FF0 0020a0e3
.loc_02390FF4:
	bic      r0, r0, #3               ; 02390FF4 0300c0e3
	orr      r0, r0, #0               ; 02390FF8 000080e3
	mov      r3, #1                   ; 02390FFC 0130a0e3
	tst      r3, r1, lsr r2           ; 02391000 310213e1
	movne    r3, #1                   ; 02391004 0130a013
	moveq    r3, #0                   ; 02391008 0030a003
	orr      r0, r0, r3               ; 0239100C 030080e1
	; HW: RTC
	strh     r0, [ip]                 ; 02391010 b000cce1
	mov      r3, #9                   ; 02391014 0930a0e3
.loc_02391018:
	subs     r3, r3, #1               ; 02391018 013053e2
	bne      .loc_02391018            ; 0239101C fdffff1a
	bic      r0, r0, #2               ; 02391020 0200c0e3
	orr      r0, r0, #2               ; 02391024 020080e3
	; HW: RTC
	strh     r0, [ip]                 ; 02391028 b000cce1
	mov      r3, #9                   ; 0239102C 0930a0e3
.loc_02391030:
	subs     r3, r3, #1               ; 02391030 013053e2
	bne      .loc_02391030            ; 02391034 fdffff1a
	add      r2, r2, #1               ; 02391038 012082e2
	cmp      r2, #8                   ; 0239103C 080052e3
	bne      .loc_02390FF4            ; 02391040 ebffff1a
	bx       lr                       ; 02391044 1eff2fe1


RtcWriteBytes::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); RTC
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02391048, 0x90 bytes, class: rtc
; called from 12 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 02391048 01c3a0e3
	; HW: RTC
	add      ip, ip, #0x138           ; 0239104C 4ecf8ce2
.loc_02391050:
	push     {r0, r1}                 ; 02391050 03002de9
	tst      r0, #1                   ; 02391054 010010e3
	ldrheq   r1, [r0]                 ; 02391058 b010d001
	ldrhne   r1, [r0, #-1]            ; 0239105C b1105011
	lsrne    r1, r1, #8               ; 02391060 2114a011
	; HW: RTC
	ldrh     r0, [ip]                 ; 02391064 b000dce1
	bic      r0, r0, #0x77            ; 02391068 7700c0e3
	orr      r0, r0, #0x74            ; 0239106C 740080e3
	mov      r2, #0                   ; 02391070 0020a0e3
.loc_02391074:
	bic      r0, r0, #3               ; 02391074 0300c0e3
	orr      r0, r0, #0               ; 02391078 000080e3
	mov      r3, #1                   ; 0239107C 0130a0e3
	tst      r3, r1, lsr r2           ; 02391080 310213e1
	movne    r3, #1                   ; 02391084 0130a013
	moveq    r3, #0                   ; 02391088 0030a003
	orr      r0, r0, r3               ; 0239108C 030080e1
	; HW: RTC
	strh     r0, [ip]                 ; 02391090 b000cce1
	mov      r3, #9                   ; 02391094 0930a0e3
.loc_02391098:
	subs     r3, r3, #1               ; 02391098 013053e2
	bne      .loc_02391098            ; 0239109C fdffff1a
	bic      r0, r0, #2               ; 023910A0 0200c0e3
	orr      r0, r0, #2               ; 023910A4 020080e3
	; HW: RTC
	strh     r0, [ip]                 ; 023910A8 b000cce1
	mov      r3, #9                   ; 023910AC 0930a0e3
.loc_023910B0:
	subs     r3, r3, #1               ; 023910B0 013053e2
	bne      .loc_023910B0            ; 023910B4 fdffff1a
	add      r2, r2, #1               ; 023910B8 012082e2
	cmp      r2, #8                   ; 023910BC 080052e3
	bne      .loc_02391074            ; 023910C0 ebffff1a
	pop      {r0, r1}                 ; 023910C4 0300bde8
	add      r0, r0, #1               ; 023910C8 010080e2
	subs     r1, r1, #1               ; 023910CC 011051e2
	bne      .loc_02391050            ; 023910D0 deffff1a
	bx       lr                       ; 023910D4 1eff2fe1


RtcReadBytes::
; Accesses hardware: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend); RTC
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x023910D8, 0xB8 bytes, class: rtc
; called from 1 known site(s)
	.arm
	; HW: Engine A display regs (DISPCNT/BGxCNT/scroll/window/blend)
	mov      ip, #0x4000000           ; 023910D8 01c3a0e3
	; HW: RTC
	add      ip, ip, #0x138           ; 023910DC 4ecf8ce2
.loc_023910E0:
	push     {r0, r1}                 ; 023910E0 03002de9
	; HW: RTC
	ldrh     r0, [ip]                 ; 023910E4 b000dce1
	bic      r0, r0, #0x77            ; 023910E8 7700c0e3
	orr      r0, r0, #0x64            ; 023910EC 640080e3
	mov      r2, #0                   ; 023910F0 0020a0e3
	mov      r1, #0                   ; 023910F4 0010a0e3
.loc_023910F8:
	bic      r0, r0, #3               ; 023910F8 0300c0e3
	orr      r0, r0, #0               ; 023910FC 000080e3
	; HW: RTC
	strh     r0, [ip]                 ; 02391100 b000cce1
	mov      r3, #9                   ; 02391104 0930a0e3
.loc_02391108:
	subs     r3, r3, #1               ; 02391108 013053e2
	bne      .loc_02391108            ; 0239110C fdffff1a
	; HW: RTC
	ldrh     r0, [ip]                 ; 02391110 b000dce1
	and      r3, r0, #1               ; 02391114 013000e2
	cmp      r3, #1                   ; 02391118 010053e3
	moveq    r3, #0x80                ; 0239111C 8030a003
	movne    r3, #0                   ; 02391120 0030a013
	orr      r2, r3, r2, lsr #1       ; 02391124 a22083e1
	bic      r0, r0, #2               ; 02391128 0200c0e3
	orr      r0, r0, #2               ; 0239112C 020080e3
	; HW: RTC
	strh     r0, [ip]                 ; 02391130 b000cce1
	mov      r3, #9                   ; 02391134 0930a0e3
.loc_02391138:
	subs     r3, r3, #1               ; 02391138 013053e2
	bne      .loc_02391138            ; 0239113C fdffff1a
	add      r1, r1, #1               ; 02391140 011081e2
	cmp      r1, #8                   ; 02391144 080051e3
	bne      .loc_023910F8            ; 02391148 eaffff1a
	pop      {r0, r1}                 ; 0239114C 0300bde8
	tst      r0, #1                   ; 02391150 010010e3
	beq      .loc_02391170            ; 02391154 0500000a
	ldrh     r3, [r0, #-1]            ; 02391158 b13050e1
	bic      r3, r3, #0xff00          ; 0239115C ff3cc3e3
	lsl      r2, r2, #8               ; 02391160 0224a0e1
	orr      r3, r2, r3               ; 02391164 033082e1
	strh     r3, [r0, #-1]            ; 02391168 b13040e1
	b        .loc_02391180            ; 0239116C 030000ea
.loc_02391170:
	ldrh     r3, [r0]                 ; 02391170 b030d0e1
	bic      r3, r3, #0xff            ; 02391174 ff30c3e3
	orr      r3, r3, r2               ; 02391178 023083e1
	strh     r3, [r0]                 ; 0239117C b030c0e1
.loc_02391180:
	add      r0, r0, #1               ; 02391180 010080e2
	subs     r1, r1, #1               ; 02391184 011051e2
	bne      .loc_023910E0            ; 02391188 d4ffff1a
	bx       lr                       ; 0239118C 1eff2fe1


Power_02391190::
; General logic (not yet identified)
; arm at 0x02391190, 0x40 bytes, class: power
; calls: Power_0239120C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02391190 38402de9
	ldr      r4, [pc, #0x2c]          ; 02391194 2c409fe5
	mov      r5, r0                   ; 02391198 0050a0e1
	mov      r1, #0                   ; 0239119C 0010a0e3
	ldr      r0, [pc, #0x24]          ; 023911A0 24009fe5
	stmib    r4, {r1, r5}             ; 023911A4 220084e9
	mov      r2, #0xa4                ; 023911A8 a420a0e3
	bl       #0x33ae6b4               ; 023911AC 407540eb
	mov      r0, r5                   ; 023911B0 0500a0e1
	bl       Power_0239120C           ; 023911B4 140000eb
	mov      r0, #3                   ; 023911B8 0300a0e3
	strb     r0, [r4]                 ; 023911BC 0000c4e5
	pop      {r3, r4, r5, lr}         ; 023911C0 3840bde8
	bx       lr                       ; 023911C4 1eff2fe1
	.word    0x027F6840          ; 023911C8
	.word    0x027F6850          ; 023911CC


Power_023911D0::
; Accesses hardware: POSTFLG/POWCNT
; Leaf function (calls nothing)
; arm at 0x023911D0, 0x3C bytes, class: power
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 023911D0 10402de9
	; HW: POSTFLG/POWCNT
	ldr      r3, [pc, #0x28]          ; 023911D4 28309fe5
	mov      r4, #1                   ; 023911D8 0140a0e3
	; HW: POSTFLG/POWCNT
	ldrh     r2, [r3]                 ; 023911DC b020d3e1
	ldr      r1, [pc, #0x20]          ; 023911E0 20109fe5
	mov      r0, r4                   ; 023911E4 0400a0e1
	and      r1, r2, r1               ; 023911E8 011002e0
	; HW: POSTFLG/POWCNT
	strh     r1, [r3]                 ; 023911EC b010c3e1
	bl       #0x33b38d8               ; 023911F0 b88940eb
	mov      r0, r4                   ; 023911F4 0400a0e1
	bl       #0x33b3514               ; 023911F8 c58840eb
	pop      {r4, lr}                 ; 023911FC 1040bde8
	bx       lr                       ; 02391200 1eff2fe1
	; HW: POSTFLG/POWCNT
	.word    0x04000304          ; 02391204
	.word    0x0000FFFD          ; 02391208


Power_0239120C::
; General logic (not yet identified)
; arm at 0x0239120C, 0xA4 bytes, class: power
; calls: Power_023912B0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 0239120C f0472de9
	sub      sp, sp, #0x50            ; 02391210 50d04de2
	str      r0, [sp, #0x44]          ; 02391214 44008de5
	ldr      r0, [pc, #0x84]          ; 02391218 84009fe5
	mov      sb, #4                   ; 0239121C 0490a0e3
	mov      r7, #8                   ; 02391220 0870a0e3
	mov      r4, #3                   ; 02391224 0340a0e3
	ldr      r1, [pc, #0x78]          ; 02391228 78109fe5
	ldr      r6, [pc, #0x78]          ; 0239122C 78609fe5
	mov      sl, #0x600               ; 02391230 06aca0e3
	mov      r8, #0                   ; 02391234 0080a0e3
	mov      r5, #0x1c0               ; 02391238 075da0e3
	mov      lr, #0x40                ; 0239123C 40e0a0e3
	mov      ip, #5                   ; 02391240 05c0a0e3
	mov      r3, #7                   ; 02391244 0730a0e3
	mov      r2, #9                   ; 02391248 0920a0e3
	str      r0, [sp, #0x1c]          ; 0239124C 1c008de5
	str      r1, [sp, #0x20]          ; 02391250 20108de5
	add      r0, sp, #0x1c            ; 02391254 1c008de2
	add      r1, sp, #0               ; 02391258 00108de2
	str      sl, [sp, #0x24]          ; 0239125C 24a08de5
	str      sb, [sp, #0x28]          ; 02391260 28908de5
	str      r8, [sp, #0x3c]          ; 02391264 3c808de5
	str      r7, [sp, #0x40]          ; 02391268 40708de5
	str      r6, [sp, #0x48]          ; 0239126C 48608de5
	str      r5, [sp, #0x4c]          ; 02391270 4c508de5
	str      r4, [sp]                 ; 02391274 00408de5
	str      lr, [sp, #0x38]          ; 02391278 38e08de5
	str      r4, [sp, #8]             ; 0239127C 08408de5
	str      sb, [sp, #0x18]          ; 02391280 18908de5
	str      ip, [sp, #0x10]          ; 02391284 10c08de5
	str      r3, [sp, #4]             ; 02391288 04308de5
	str      r7, [sp, #0x14]          ; 0239128C 14708de5
	str      r2, [sp, #0xc]           ; 02391290 0c208de5
	bl       Power_023912B0           ; 02391294 050000eb
	add      sp, sp, #0x50            ; 02391298 50d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, lr} ; 0239129C f047bde8
	bx       lr                       ; 023912A0 1eff2fe1
	.word    0x027F70B4          ; 023912A4
	.word    0x027F70B4          ; 023912A8
	.word    0x027F68F4          ; 023912AC


Power_023912B0::
; Contains a loop
; arm at 0x023912B0, 0x1C8 bytes, class: power
; calls: Power_02399804
; called from 1 known site(s)
	.arm
	push     {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 023912B0 fc472de9
	mov      r6, r1                   ; 023912B4 0160a0e1
	ldr      r1, [r6]                 ; 023912B8 001096e5
	ldr      r8, [pc, #0x174]         ; 023912BC 74819fe5
	mov      r7, r0                   ; 023912C0 0070a0e1
	str      r1, [r8, #0x540]         ; 023912C4 401588e5
	ldr      r0, [r7, #0x24]          ; 023912C8 240097e5
	ldr      r4, [pc, #0x168]         ; 023912CC 68419fe5
	str      r0, [r8, #0x544]         ; 023912D0 440588e5
	ldr      r0, [r7, #0x28]          ; 023912D4 280097e5
	ldr      r1, [pc, #0x160]         ; 023912D8 60119fe5
	str      r0, [r8, #0x548]         ; 023912DC 480588e5
	mov      r5, #0                   ; 023912E0 0050a0e3
	str      r5, [r8, #0x54c]         ; 023912E4 4c5588e5
	mov      r0, r4                   ; 023912E8 0400a0e1
	mov      r2, #2                   ; 023912EC 0220a0e3
	str      r5, [r8, #0x550]         ; 023912F0 505588e5
	bl       #0x33acad8               ; 023912F4 f76d40eb
	ldr      sl, [pc, #0x144]         ; 023912F8 44a19fe5
	mov      sb, #4                   ; 023912FC 0490a0e3
	ldr      r1, [pc, #0x140]         ; 02391300 40119fe5
	mov      r0, sl                   ; 02391304 0a00a0e1
	mov      r2, sb                   ; 02391308 0920a0e1
	bl       #0x33acad8               ; 0239130C f16d40eb
	mov      r2, sb                   ; 02391310 0920a0e1
	ldr      r0, [pc, #0x130]         ; 02391314 30019fe5
	ldr      r1, [pc, #0x130]         ; 02391318 30119fe5
	bl       #0x33acad8               ; 0239131C ed6d40eb
	ldr      r0, [pc, #0x12c]         ; 02391320 2c019fe5
	ldr      r1, [pc, #0x12c]         ; 02391324 2c119fe5
	mov      r2, #0x20                ; 02391328 2020a0e3
	bl       #0x33acad8               ; 0239132C e96d40eb
	str      sl, [r7, #0x14]          ; 02391330 14a087e5
	str      r4, [r7, #0x10]          ; 02391334 104087e5
	ldr      r0, [r6, #8]             ; 02391338 080096e5
	ldr      sb, [pc, #0x118]         ; 0239133C 18919fe5
	str      r0, [r8, #0x578]         ; 02391340 780588e5
	ldr      r1, [r6, #0x18]          ; 02391344 181096e5
	mov      r0, sb                   ; 02391348 0900a0e1
	str      r1, [r8, #0x57c]         ; 0239134C 7c1588e5
	ldr      r1, [r6, #0x10]          ; 02391350 101096e5
	str      r1, [r8, #0x580]         ; 02391354 801588e5
	ldr      r1, [r6, #4]             ; 02391358 041096e5
	str      r1, [r8, #0x584]         ; 0239135C 841588e5
	ldr      r1, [r6, #0x14]          ; 02391360 141096e5
	str      r1, [r8, #0x588]         ; 02391364 881588e5
	ldr      r1, [r6, #0xc]           ; 02391368 0c1096e5
	str      r1, [r8, #0x58c]         ; 0239136C 8c1588e5
	bl       #0x33acc9c               ; 02391370 496e40eb
	mov      r3, sb                   ; 02391374 0930a0e1
	mov      r0, #0x400               ; 02391378 010ba0e3
	str      r0, [sp]                 ; 0239137C 00008de5
	ldr      r0, [r6, #4]             ; 02391380 040096e5
	ldr      r8, [pc, #0xd4]          ; 02391384 d4809fe5
	str      r0, [sp, #4]             ; 02391388 04008de5
	mov      r0, r8                   ; 0239138C 0800a0e1
	ldr      r1, [pc, #0xcc]          ; 02391390 cc109fe5
	mov      r2, r5                   ; 02391394 0520a0e1
	bl       #0x33ac4a0               ; 02391398 406c40eb
	mov      r0, r8                   ; 0239139C 0800a0e1
	bl       #0x33ac79c               ; 023913A0 fd6c40eb
	mov      r0, #0x1000              ; 023913A4 010aa0e3
	str      r0, [sp]                 ; 023913A8 00008de5
	ldr      r0, [r6, #0xc]           ; 023913AC 0c0096e5
	ldr      r8, [pc, #0xb0]          ; 023913B0 b0809fe5
	str      r0, [sp, #4]             ; 023913B4 04008de5
	mov      r0, r8                   ; 023913B8 0800a0e1
	ldr      r1, [pc, #0xa8]          ; 023913BC a8109fe5
	mov      r2, r5                   ; 023913C0 0520a0e1
	ldr      r3, [pc, #0xa4]          ; 023913C4 a4309fe5
	bl       #0x33ac4a0               ; 023913C8 346c40eb
	mov      r0, r8                   ; 023913CC 0800a0e1
	bl       #0x33ac79c               ; 023913D0 f16c40eb
	mov      r1, r5                   ; 023913D4 0510a0e1
.loc_023913D8:
	add      r0, r4, r5               ; 023913D8 050084e0
	add      r0, r0, #0x1000          ; 023913DC 010a80e2
	add      r5, r5, #1               ; 023913E0 015085e2
	strb     r1, [r0, #0x554]         ; 023913E4 5415c0e5
	cmp      r5, #0x20                ; 023913E8 200055e3
	blt      .loc_023913D8            ; 023913EC f9ffffba
	ldr      r0, [pc, #0x40]          ; 023913F0 40009fe5
	str      r1, [r0, #0x574]         ; 023913F4 741580e5
	bl       #0x33ade88               ; 023913F8 a27240eb
	cmp      r0, #0                   ; 023913FC 000050e3
	bne      .loc_02391408            ; 02391400 0000001a
	bl       #0x33ade44               ; 02391404 8e7240eb
.loc_02391408:
	bl       #0x33ae95c               ; 02391408 537540eb
	ldr      r1, [pc, #0x60]          ; 0239140C 60109fe5
	mov      r0, #0xa                 ; 02391410 0a00a0e3
	bl       #0x33aea44               ; 02391414 8a7540eb
	mov      r0, #2                   ; 02391418 0200a0e3
	str      r0, [r7, #0x18]          ; 0239141C 180087e5
	ldr      r1, [r6, #0x14]          ; 02391420 141096e5
	mov      r0, r7                   ; 02391424 0700a0e1
	str      r1, [r7, #0xc]           ; 02391428 0c1087e5
	bl       Power_02399804           ; 0239142C f42000eb
	pop      {r2, r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02391430 fc47bde8
	bx       lr                       ; 02391434 1eff2fe1
	.word    0x027F87B4          ; 02391438
	.word    0x027F77B4          ; 0239143C
	.word    0x027F77D4          ; 02391440
	.word    0x027F77DC          ; 02391444
	.word    0x027F77FC          ; 02391448
	.word    0x027F780C          ; 0239144C
	.word    0x027F782C          ; 02391450
	.word    0x027F783C          ; 02391454
	.word    0x027F785C          ; 02391458
	.word    0x027F8CDC          ; 0239145C
	.word    0x0380A398          ; 02391460
	.word    0x027E1C48          ; 02391464
	.word    0x0380A2F4          ; 02391468
	.word    0x027E3008          ; 0239146C
	.word    0x027F88DC          ; 02391470
	.word    0x027E1624          ; 02391474


Sub_02391478::
; Leaf function (calls nothing)
; arm at 0x02391478, 0x7C bytes
; called from 25 known site(s)
	.arm
	push     {r2, r3, r4, lr}         ; 02391478 1c402de9
	mov      r1, r0                   ; 0239147C 0010a0e1
	ldr      r0, [pc, #0x64]          ; 02391480 64009fe5
	mov      r4, #1                   ; 02391484 0140a0e3
	mov      r2, r4                   ; 02391488 0420a0e1
	bl       #0x33acb00               ; 0239148C 9b6d40eb
	ldr      r0, [pc, #0x58]          ; 02391490 58009fe5
	add      r1, sp, #0               ; 02391494 00108de2
	mov      r2, r4                   ; 02391498 0420a0e1
	bl       #0x33acb8c               ; 0239149C ba6d40eb
	ldr      r1, [sp]                 ; 023914A0 00109de5
	ldrh     r0, [r1, #0xe]           ; 023914A4 be00d1e1
	add      r0, r1, r0, lsl #1       ; 023914A8 800081e0
	ldrh     r0, [r0, #0x14]          ; 023914AC b401d0e1
	cmp      r0, #0xe                 ; 023914B0 0e0050e3
	bne      .loc_023914E0            ; 023914B4 0900001a
	bl       #0x33b7854               ; 023914B8 e59840eb
	mov      r1, #0x80                ; 023914BC 8010a0e3
	strh     r1, [r0]                 ; 023914C0 b010c0e1
	mov      r1, #0x13                ; 023914C4 1310a0e3
	strh     r1, [r0, #2]             ; 023914C8 b210c0e1
	mov      r1, #0x18                ; 023914CC 1810a0e3
	strh     r1, [r0, #4]             ; 023914D0 b410c0e1
	bl       #0x33b7808               ; 023914D4 cb9840eb
	bl       #0x33aecfc               ; 023914D8 077640eb
	bl       #0x33ae4d4               ; 023914DC fc7340eb
.loc_023914E0:
	ldr      r0, [sp]                 ; 023914E0 00009de5
	pop      {r2, r3, r4, lr}         ; 023914E4 1c40bde8
	bx       lr                       ; 023914E8 1eff2fe1
	.word    0x027F77B4          ; 023914EC
	.word    0x027F780C          ; 023914F0


Sub_023914F4::
; Leaf function (calls nothing)
; arm at 0x023914F4, 0x68 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023914F4 38402de9
	mov      r5, r1                   ; 023914F8 0150a0e1
	cmp      r2, #0                   ; 023914FC 000052e3
	bne      .loc_0239154C            ; 02391500 1100001a
	ldr      r0, [pc, #0x48]          ; 02391504 48009fe5
	mov      r4, #0                   ; 02391508 0040a0e3
	mov      r2, r4                   ; 0239150C 0420a0e1
	bl       #0x33acb00               ; 02391510 7a6d40eb
	cmp      r0, #0                   ; 02391514 000050e3
	bne      .loc_0239154C            ; 02391518 0b00001a
	ldr      r0, [pc, #0x34]          ; 0239151C 34009fe5
	ldr      r0, [r0, #0x54c]         ; 02391520 4c0590e5
	cmp      r0, #0                   ; 02391524 000050e3
	beq      .loc_0239154C            ; 02391528 0700000a
	bl       #0x33b7854               ; 0239152C c89840eb
	ldrh     r2, [r5]                 ; 02391530 b020d5e1
	mov      r1, #8                   ; 02391534 0810a0e3
	strh     r2, [r0]                 ; 02391538 b020c0e1
	strh     r1, [r0, #2]             ; 0239153C b210c0e1
	strh     r4, [r0, #4]             ; 02391540 b440c0e1
	strh     r4, [r0, #6]             ; 02391544 b640c0e1
	bl       #0x33b7808               ; 02391548 ae9840eb
.loc_0239154C:
	pop      {r3, r4, r5, lr}         ; 0239154C 3840bde8
	bx       lr                       ; 02391550 1eff2fe1
	.word    0x027F783C          ; 02391554
	.word    0x027F87B4          ; 02391558


Sub_0239155C::
; Leaf function (calls nothing)
; arm at 0x0239155C, 0x60 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x54]          ; 0239155C 54109fe5
	ldrb     r2, [r0]                 ; 02391560 0020d0e5
	ldr      r3, [r1, #0x550]         ; 02391564 503591e5
	ldrb     r1, [r3, #0xe0]          ; 02391568 e010d3e5
	cmp      r2, r1                   ; 0239156C 010052e1
	ldrbeq   r2, [r0, #1]             ; 02391570 0120d005
	ldrbeq   r1, [r3, #0xe1]          ; 02391574 e110d305
	cmpeq    r2, r1                   ; 02391578 01005201
	ldrbeq   r2, [r0, #2]             ; 0239157C 0220d005
	ldrbeq   r1, [r3, #0xe2]          ; 02391580 e210d305
	cmpeq    r2, r1                   ; 02391584 01005201
	ldrbeq   r2, [r0, #3]             ; 02391588 0320d005
	ldrbeq   r1, [r3, #0xe3]          ; 0239158C e310d305
	cmpeq    r2, r1                   ; 02391590 01005201
	ldrbeq   r2, [r0, #4]             ; 02391594 0420d005
	ldrbeq   r1, [r3, #0xe4]          ; 02391598 e410d305
	cmpeq    r2, r1                   ; 0239159C 01005201
	ldrbeq   r1, [r0, #5]             ; 023915A0 0510d005
	ldrbeq   r0, [r3, #0xe5]          ; 023915A4 e500d305
	cmpeq    r1, r0                   ; 023915A8 00005101
	moveq    r0, #1                   ; 023915AC 0100a003
	movne    r0, #0                   ; 023915B0 0000a013
	bx       lr                       ; 023915B4 1eff2fe1
	.word    0x027F87B4          ; 023915B8


Sub_023915BC::
; Leaf function (calls nothing)
; arm at 0x023915BC, 0xC4 bytes
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 023915BC 10402de9
	ldr      r3, [r1, #8]             ; 023915C0 083091e5
	mov      r2, r0                   ; 023915C4 0020a0e1
	str      r3, [r2, #4]             ; 023915C8 043082e5
	ldrh     r3, [r1, #0xc]           ; 023915CC bc30d1e1
	mov      r0, #0                   ; 023915D0 0000a0e3
	strh     r3, [r2, #8]             ; 023915D4 b830c2e1
	ldrh     r3, [r1, #0x12]          ; 023915D8 b231d1e1
	mov      ip, #2                   ; 023915DC 02c0a0e3
	cmp      r3, #0                   ; 023915E0 000053e3
	ldrh     r3, [r1, #0xe]           ; 023915E4 be30d1e1
	moveq    ip, r0                   ; 023915E8 00c0a001
	cmp      r3, #0                   ; 023915EC 000053e3
	mov      lr, #1                   ; 023915F0 01e0a0e3
	ldrh     r3, [r1, #0x14]          ; 023915F4 b431d1e1
	moveq    lr, #0                   ; 023915F8 00e0a003
	cmp      r3, #0                   ; 023915FC 000053e3
	mov      r4, #4                   ; 02391600 0440a0e3
	moveq    r4, #0                   ; 02391604 0040a003
	orr      r3, lr, ip               ; 02391608 0c308ee1
	orr      r3, r4, r3               ; 0239160C 033084e1
	strb     r3, [r2, #0xb]           ; 02391610 0b30c2e5
	ldrh     ip, [r1, #4]             ; 02391614 b4c0d1e1
	mov      r3, #1                   ; 02391618 0130a0e3
	strb     ip, [r2, #0xa]           ; 0239161C 0ac0c2e5
	strh     r3, [r2]                 ; 02391620 b030c2e1
	strb     r3, [r2, #2]             ; 02391624 0230c2e5
	strb     r0, [r2, #3]             ; 02391628 0300c2e5
	ldrh     r0, [r1, #0x34]          ; 0239162C b403d1e1
	strh     r0, [r2, #0xc]           ; 02391630 bc00c2e1
	ldrh     r0, [r1, #0x12]          ; 02391634 b201d1e1
	cmp      r0, #0                   ; 02391638 000050e3
	beq      .loc_02391650            ; 0239163C 0300000a
	ldrh     r0, [r1, #0x36]          ; 02391640 b603d1e1
	cmp      r0, #8                   ; 02391644 080050e3
	movhs    r0, #8                   ; 02391648 0800a023
	bhs      .loc_02391654            ; 0239164C 0000002a
.loc_02391650:
	ldrh     r0, [r1, #0x36]          ; 02391650 b603d1e1
.loc_02391654:
	ldrb     r3, [r2, #0xa]           ; 02391654 0a30d2e5
	strh     r0, [r2, #0xe]           ; 02391658 be00c2e1
	cmp      r3, #0                   ; 0239165C 000053e3
	beq      .loc_02391678            ; 02391660 0400000a
	ldr      r0, [r1]                 ; 02391664 000091e5
	add      r3, r3, #1               ; 02391668 013083e2
	add      r1, r2, #0x10            ; 0239166C 101082e2
	bic      r2, r3, #1               ; 02391670 0120c3e3
	bl       #0x33ae748               ; 02391674 337440eb
.loc_02391678:
	pop      {r4, lr}                 ; 02391678 1040bde8
	bx       lr                       ; 0239167C 1eff2fe1


Sub_02391680::
; General logic (not yet identified)
; arm at 0x02391680, 0x144 bytes
; calls: Sub_023935F0
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02391680 f0412de9
	ldr      r2, [pc, #0x130]         ; 02391684 30219fe5
	mov      r7, r1                   ; 02391688 0170a0e1
	ldr      r6, [r2, #0x550]         ; 0239168C 506592e5
	mov      r8, r0                   ; 02391690 0080a0e1
	add      r0, r6, #0xe0            ; 02391694 e00086e2
	add      r1, r7, #0x10            ; 02391698 101087e2
	mov      r2, #6                   ; 0239169C 0620a0e3
	mov      r4, #1                   ; 023916A0 0140a0e3
	mov      r5, #0                   ; 023916A4 0050a0e3
	bl       #0x33ae748               ; 023916A8 267440eb
	mov      r0, #7                   ; 023916AC 0700a0e3
	strh     r0, [r7, #0x16]          ; 023916B0 b601c7e1
	add      r0, r6, #0x100           ; 023916B4 010c86e2
	ldrh     r1, [r0, #0xf4]          ; 023916B8 b41fd0e1
	mov      r2, #0x50                ; 023916BC 5020a0e3
	strh     r1, [r7, #0x18]          ; 023916C0 b811c7e1
	ldrh     r1, [r0, #0xec]          ; 023916C4 bc1ed0e1
	strh     r1, [r7, #0x1e]          ; 023916C8 be11c7e1
	ldrh     r1, [r6, #0xe6]          ; 023916CC b61ed6e1
	strh     r1, [r7, #0x1c]          ; 023916D0 bc11c7e1
	ldr      r1, [r6, #0x198]         ; 023916D4 981196e5
	cmp      r1, #0                   ; 023916D8 000051e3
	bne      .loc_023916FC            ; 023916DC 0600001a
	mov      r0, r5                   ; 023916E0 0500a0e1
	add      r1, r7, #0x24            ; 023916E4 241087e2
	strh     r5, [r7, #0x20]          ; 023916E8 b052c7e1
	strh     r5, [r7, #0x22]          ; 023916EC b252c7e1
	bl       #0x33ae608               ; 023916F0 c47340eb
	strh     r5, [r7, #0x9e]          ; 023916F4 be59c7e1
	b        .loc_0239171C            ; 023916F8 070000ea
.loc_023916FC:
	ldrh     r1, [r0, #0x96]          ; 023916FC b619d0e1
	add      r0, r6, #0x19c           ; 02391700 670f86e2
	strh     r1, [r7, #0x20]          ; 02391704 b012c7e1
	ldrh     r3, [r6, #0xc4]          ; 02391708 b43cd6e1
	add      r1, r7, #0x24            ; 0239170C 241087e2
	strh     r3, [r7, #0x22]          ; 02391710 b232c7e1
	bl       #0x33ae748               ; 02391714 0b7440eb
	strh     r4, [r7, #0x9e]          ; 02391718 be49c7e1
.loc_0239171C:
	strh     r4, [r7, #0x74]          ; 0239171C b447c7e1
	strh     r4, [r7, #0x76]          ; 02391720 b647c7e1
	ldrh     r0, [r6, #0xe6]          ; 02391724 b60ed6e1
	add      r1, r7, #0x7c            ; 02391728 7c1087e2
	cmp      r0, #1                   ; 0239172C 010050e3
	strheq   r5, [r7, #0x78]          ; 02391730 b857c701
	movne    r0, #0x10                ; 02391734 1000a013
	strhne   r0, [r7, #0x78]          ; 02391738 b807c711
	mov      r0, #0xa                 ; 0239173C 0a00a0e3
	strh     r0, [r7, #0x7a]          ; 02391740 ba07c7e1
	cmp      r8, #0x26                ; 02391744 260058e3
	mov      r0, #0                   ; 02391748 0000a0e3
	bne      .loc_02391758            ; 0239174C 0100001a
	mov      r2, #0x20                ; 02391750 2020a0e3
	b        .loc_0239176C            ; 02391754 040000ea
.loc_02391758:
	mov      r2, #8                   ; 02391758 0820a0e3
	bl       #0x33ae608               ; 0239175C a97340eb
	ldr      r0, [pc, #0x58]          ; 02391760 58009fe5
	add      r1, r7, #0x84            ; 02391764 841087e2
	mov      r2, #0x18                ; 02391768 1820a0e3
.loc_0239176C:
	bl       #0x33ae608               ; 0239176C a57340eb
	add      r0, r6, #0x100           ; 02391770 010c86e2
	ldrh     r1, [r0, #0xee]          ; 02391774 be1ed0e1
	mov      r0, r7                   ; 02391778 0700a0e1
	strh     r1, [r7, #0x9c]          ; 0239177C bc19c7e1
	bl       Sub_023935F0             ; 02391780 9a0700eb
	ldrh     r5, [r0, #4]             ; 02391784 b450d0e1
	cmp      r5, #0                   ; 02391788 000055e3
	moveq    r0, #1                   ; 0239178C 0100a003
	beq      .loc_023917B4            ; 02391790 0700000a
	bl       #0x33b7854               ; 02391794 2e9840eb
	strh     r8, [r0]                 ; 02391798 b080c0e1
	strh     r4, [r0, #2]             ; 0239179C b240c0e1
	mov      r1, #0x200               ; 023917A0 021ca0e3
	strh     r1, [r0, #4]             ; 023917A4 b410c0e1
	strh     r5, [r0, #6]             ; 023917A8 b650c0e1
	bl       #0x33b7808               ; 023917AC 159840eb
	mov      r0, #0                   ; 023917B0 0000a0e3
.loc_023917B4:
	pop      {r4, r5, r6, r7, r8, lr} ; 023917B4 f041bde8
	bx       lr                       ; 023917B8 1eff2fe1
	.word    0x027F87B4          ; 023917BC
	.word    0x0000FFFF          ; 023917C0


Sub_023917C4::
; Leaf function (calls nothing)
; arm at 0x023917C4, 0x44 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x30]          ; 023917C4 30109fe5
	ldr      r3, [pc, #0x30]          ; 023917C8 30309fe5
	ldr      ip, [r1, #0x574]         ; 023917CC 74c591e5
	ldr      r2, [pc, #0x2c]          ; 023917D0 2c209fe5
	strb     r0, [r3, ip]             ; 023917D4 0c00c3e7
	ldr      r3, [r1, #0x574]         ; 023917D8 743591e5
	add      r3, r3, #1               ; 023917DC 013083e2
	and      r3, r3, #0x1f            ; 023917E0 1f3003e2
	str      r3, [r1, #0x574]         ; 023917E4 743581e5
	ldrh     r1, [r2]                 ; 023917E8 b010d2e1
	eor      r0, r0, r1, lsl #1       ; 023917EC 810020e0
	eor      r0, r0, r0, lsr #16      ; 023917F0 200820e0
	strh     r0, [r2]                 ; 023917F4 b000c2e1
	bx       lr                       ; 023917F8 1eff2fe1
	.word    0x027F87B4          ; 023917FC
	.word    0x027F8D08          ; 02391800
	.word    0x02FFFF98          ; 02391804


Memcpy_02391808::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02391808, 0x38 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x28]          ; 02391808 28209fe5
	mov      r3, #0                   ; 0239180C 0030a0e3
.loc_02391810:
	add      r1, r2, r3               ; 02391810 031082e0
	add      r1, r1, #0x1000          ; 02391814 011a81e2
	add      r3, r3, #1               ; 02391818 013083e2
	strb     r0, [r1, #0x554]         ; 0239181C 5405c1e5
	cmp      r3, #0x20                ; 02391820 200053e3
	blt      .loc_02391810            ; 02391824 f9ffffba
	ldr      r0, [pc, #0xc]           ; 02391828 0c009fe5
	mov      r1, #0                   ; 0239182C 0010a0e3
	str      r1, [r0, #0x574]         ; 02391830 741580e5
	bx       lr                       ; 02391834 1eff2fe1
	.word    0x027F77B4          ; 02391838
	.word    0x027F87B4          ; 0239183C


Strlen_02391840::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02391840, 0x3C bytes, class: strlen
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x2c]          ; 02391840 2c109fe5
	mov      r3, #0                   ; 02391844 0030a0e3
	mov      r2, r3                   ; 02391848 0320a0e1
.loc_0239184C:
	add      r0, r1, r2               ; 0239184C 020081e0
	add      r0, r0, #0x1000          ; 02391850 010a80e2
	ldrb     r0, [r0, #0x554]         ; 02391854 5405d0e5
	add      r2, r2, #1               ; 02391858 012082e2
	cmp      r2, #0x20                ; 0239185C 200052e3
	add      r3, r3, r0               ; 02391860 003083e0
	blt      .loc_0239184C            ; 02391864 f8ffffba
	ldr      ip, [pc, #8]             ; 02391868 08c09fe5
	lsr      r0, r3, #5               ; 0239186C a302a0e1
	bx       ip                       ; 02391870 1cff2fe1
	.word    0x027F77B4          ; 02391874
	.word    0x027E19AC          ; 02391878


Sub_0239187C::
; Leaf function (calls nothing)
; arm at 0x0239187C, 0x68 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x5c]          ; 0239187C 5c109fe5
	ldr      r1, [r1, #0x54c]         ; 02391880 4c1591e5
	ldrb     r1, [r1, #0x53]          ; 02391884 5310d1e5
	cmp      r1, #8                   ; 02391888 080051e3
	bne      .loc_023918B8            ; 0239188C 0900001a
	cmp      r0, #0x16                ; 02391890 160050e3
	movlo    r0, #0                   ; 02391894 0000a033
	bxlo     lr                       ; 02391898 1eff2f31
	cmp      r0, #0x1c                ; 0239189C 1c0050e3
	movlo    r0, #1                   ; 023918A0 0100a033
	bxlo     lr                       ; 023918A4 1eff2f31
	cmp      r0, #0x22                ; 023918A8 220050e3
	movlo    r0, #2                   ; 023918AC 0200a033
	movhs    r0, #3                   ; 023918B0 0300a023
	bx       lr                       ; 023918B4 1eff2fe1
.loc_023918B8:
	cmp      r0, #8                   ; 023918B8 080050e3
	movlo    r0, #0                   ; 023918BC 0000a033
	bxlo     lr                       ; 023918C0 1eff2f31
	cmp      r0, #0xe                 ; 023918C4 0e0050e3
	movlo    r0, #1                   ; 023918C8 0100a033
	bxlo     lr                       ; 023918CC 1eff2f31
	cmp      r0, #0x14                ; 023918D0 140050e3
	movlo    r0, #2                   ; 023918D4 0200a033
	movhs    r0, #3                   ; 023918D8 0300a023
	bx       lr                       ; 023918DC 1eff2fe1
	.word    0x027F87B4          ; 023918E0


Sub_023918E4::
; General logic (not yet identified)
; arm at 0x023918E4, 0x58 bytes
; calls: Sub_023999BC
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 023918E4 38402de9
	bl       #0x33ae3cc               ; 023918E8 b77240eb
	mov      r5, r0                   ; 023918EC 0050a0e1
	bl       #0x33ac9a0               ; 023918F0 2a6c40eb
	ldr      r4, [pc, #0x34]          ; 023918F4 34409fe5
	ldr      r0, [pc, #0x34]          ; 023918F8 34009fe5
	ldr      r1, [r4, #0x58c]         ; 023918FC 8c1594e5
	bl       #0x33ac7f4               ; 02391900 bb6b40eb
	bl       Sub_023999BC             ; 02391904 2c2000eb
	ldr      r1, [r4, #0x588]         ; 02391908 881594e5
	bl       #0x33ac7f4               ; 0239190C b86b40eb
	ldr      r1, [r4, #0x584]         ; 02391910 841594e5
	ldr      r0, [pc, #0x1c]          ; 02391914 1c009fe5
	bl       #0x33ac7f4               ; 02391918 b56b40eb
	bl       #0x33ac9d4               ; 0239191C 2c6c40eb
	mov      r0, r5                   ; 02391920 0500a0e1
	bl       #0x33ae3e0               ; 02391924 ad7240eb
	pop      {r3, r4, r5, lr}         ; 02391928 3840bde8
	bx       lr                       ; 0239192C 1eff2fe1
	.word    0x027F87B4          ; 02391930
	.word    0x0380A2F4          ; 02391934
	.word    0x0380A398          ; 02391938


Sub_0239193C::
; General logic (not yet identified)
; arm at 0x0239193C, 0x58 bytes
; calls: Sub_023999BC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0239193C 38402de9
	bl       #0x33ae3cc               ; 02391940 a17240eb
	mov      r5, r0                   ; 02391944 0050a0e1
	bl       #0x33ac9a0               ; 02391948 146c40eb
	ldr      r4, [pc, #0x34]          ; 0239194C 34409fe5
	ldr      r0, [pc, #0x34]          ; 02391950 34009fe5
	ldr      r1, [r4, #0x578]         ; 02391954 781594e5
	bl       #0x33ac7f4               ; 02391958 a56b40eb
	bl       Sub_023999BC             ; 0239195C 162000eb
	ldr      r1, [r4, #0x57c]         ; 02391960 7c1594e5
	bl       #0x33ac7f4               ; 02391964 a26b40eb
	ldr      r1, [r4, #0x580]         ; 02391968 801594e5
	ldr      r0, [pc, #0x1c]          ; 0239196C 1c009fe5
	bl       #0x33ac7f4               ; 02391970 9f6b40eb
	bl       #0x33ac9d4               ; 02391974 166c40eb
	mov      r0, r5                   ; 02391978 0500a0e1
	bl       #0x33ae3e0               ; 0239197C 977240eb
	pop      {r3, r4, r5, lr}         ; 02391980 3840bde8
	bx       lr                       ; 02391984 1eff2fe1
	.word    0x027F87B4          ; 02391988
	.word    0x0380A398          ; 0239198C
	.word    0x0380A2F4          ; 02391990


Memcpy_02391994::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02391994, 0x68 bytes, class: memcpy
; called from 7 known site(s)
	.arm
	push     {r4, lr}                 ; 02391994 10402de9
	mov      r4, #0                   ; 02391998 0040a0e3
	bl       #0x33ae3cc               ; 0239199C 8a7240eb
	ldr      r1, [pc, #0x50]          ; 023919A0 50109fe5
	ldr      r2, [r1, #0x54c]         ; 023919A4 4c2591e5
	cmp      r2, #0                   ; 023919A8 000052e3
	beq      .loc_023919E8            ; 023919AC 0d00000a
	mov      r3, r4                   ; 023919B0 0430a0e1
	b        .loc_023919E0            ; 023919B4 090000ea
.loc_023919B8:
	add      r1, r2, r3, lsl #4       ; 023919B8 031282e0
	ldr      r1, [r1, #0xd0]          ; 023919BC d01091e5
	tst      r1, #0x8000              ; 023919C0 020911e3
	addne    r2, r2, #0xd0            ; 023919C4 d0208212
	addne    r4, r2, r3, lsl #4       ; 023919C8 03428210
	ldrne    r1, [r4]                 ; 023919CC 00109415
	bicne    r1, r1, #0x8000          ; 023919D0 0219c113
	strne    r1, [r2, r3, lsl #4]     ; 023919D4 03128217
	bne      .loc_023919E8            ; 023919D8 0200001a
	add      r3, r3, #1               ; 023919DC 013083e2
.loc_023919E0:
	cmp      r3, #0x20                ; 023919E0 200053e3
	blt      .loc_023919B8            ; 023919E4 f3ffffba
.loc_023919E8:
	bl       #0x33ae3e0               ; 023919E8 7c7240eb
	mov      r0, r4                   ; 023919EC 0400a0e1
	pop      {r4, lr}                 ; 023919F0 1040bde8
	bx       lr                       ; 023919F4 1eff2fe1
	.word    0x027F87B4          ; 023919F8


Sub_023919FC::
; Leaf function (calls nothing)
; arm at 0x023919FC, 0x34 bytes
; called from 5 known site(s)
	.arm
	ldr      r0, [pc, #0x28]          ; 023919FC 28009fe5
	mov      r1, #0                   ; 02391A00 0010a0e3
	ldr      r0, [r0, #0x550]         ; 02391A04 500590e5
	strh     r1, [r0, #0x38]          ; 02391A08 b813c0e1
	strh     r1, [r0, #0x3a]          ; 02391A0C ba13c0e1
	strh     r1, [r0, #0x30]          ; 02391A10 b013c0e1
	strh     r1, [r0, #0x32]          ; 02391A14 b213c0e1
	strh     r1, [r0, #0x3c]          ; 02391A18 bc13c0e1
	strh     r1, [r0, #0x3e]          ; 02391A1C be13c0e1
	strh     r1, [r0, #0x34]          ; 02391A20 b413c0e1
	strh     r1, [r0, #0x36]          ; 02391A24 b613c0e1
	bx       lr                       ; 02391A28 1eff2fe1
	.word    0x027F87B4          ; 02391A2C


Sub_02391A30::
; Leaf function (calls nothing)
; arm at 0x02391A30, 0x48 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x3c]          ; 02391A30 3c109fe5
	cmp      r0, #0x200               ; 02391A34 020c50e3
	ldr      r2, [r1, #0x550]         ; 02391A38 502591e5
	movhi    r0, #0x200               ; 02391A3C 020ca083
	strh     r0, [r2, #0x30]          ; 02391A40 b003c2e1
	strh     r0, [r2, #0x34]          ; 02391A44 b403c2e1
	add      r1, r2, #0x100           ; 02391A48 011c82e2
	ldrh     r1, [r1, #0x88]          ; 02391A4C b818d1e1
	add      r0, r0, #4               ; 02391A50 040080e2
	lsl      r0, r0, #0x10            ; 02391A54 0008a0e1
	lsr      r0, r0, #0x10            ; 02391A58 2008a0e1
	cmp      r1, #0                   ; 02391A5C 000051e3
	strheq   r0, [r2, #0x3c]          ; 02391A60 bc03c201
	strheq   r0, [r2, #0x38]          ; 02391A64 b803c201
	strhne   r0, [r2, #0x3e]          ; 02391A68 be03c211
	strhne   r0, [r2, #0x3a]          ; 02391A6C ba03c211
	bx       lr                       ; 02391A70 1eff2fe1
	.word    0x027F87B4          ; 02391A74


Sub_02391A78::
; Leaf function (calls nothing)
; arm at 0x02391A78, 0x48 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x3c]          ; 02391A78 3c109fe5
	cmp      r0, #0x200               ; 02391A7C 020c50e3
	ldr      r2, [r1, #0x550]         ; 02391A80 502591e5
	movhi    r0, #0x200               ; 02391A84 020ca083
	strh     r0, [r2, #0x36]          ; 02391A88 b603c2e1
	strh     r0, [r2, #0x32]          ; 02391A8C b203c2e1
	add      r1, r2, #0x100           ; 02391A90 011c82e2
	ldrh     r1, [r1, #0x88]          ; 02391A94 b818d1e1
	add      r0, r0, #2               ; 02391A98 020080e2
	lsl      r0, r0, #0x10            ; 02391A9C 0008a0e1
	lsr      r0, r0, #0x10            ; 02391AA0 2008a0e1
	cmp      r1, #0                   ; 02391AA4 000051e3
	strheq   r0, [r2, #0x3e]          ; 02391AA8 be03c201
	strheq   r0, [r2, #0x3a]          ; 02391AAC ba03c201
	strhne   r0, [r2, #0x3c]          ; 02391AB0 bc03c211
	strhne   r0, [r2, #0x38]          ; 02391AB4 b803c211
	bx       lr                       ; 02391AB8 1eff2fe1
	.word    0x027F87B4          ; 02391ABC


Sub_02391AC0::
; Leaf function (calls nothing)
; arm at 0x02391AC0, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x20]          ; 02391AC0 20109fe5
	ldr      r2, [r1, #0x550]         ; 02391AC4 502591e5
	strh     r0, [r2, #0x30]          ; 02391AC8 b003c2e1
	add      r1, r2, #0x100           ; 02391ACC 011c82e2
	ldrh     r1, [r1, #0x88]          ; 02391AD0 b818d1e1
	add      r0, r0, #4               ; 02391AD4 040080e2
	cmp      r1, #0                   ; 02391AD8 000051e3
	strheq   r0, [r2, #0x38]          ; 02391ADC b803c201
	strhne   r0, [r2, #0x3a]          ; 02391AE0 ba03c211
	bx       lr                       ; 02391AE4 1eff2fe1
	.word    0x027F87B4          ; 02391AE8


Sub_02391AEC::
; Leaf function (calls nothing)
; arm at 0x02391AEC, 0x2C bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x20]          ; 02391AEC 20109fe5
	ldr      r2, [r1, #0x550]         ; 02391AF0 502591e5
	strh     r0, [r2, #0x32]          ; 02391AF4 b203c2e1
	add      r1, r2, #0x100           ; 02391AF8 011c82e2
	ldrh     r1, [r1, #0x88]          ; 02391AFC b818d1e1
	add      r0, r0, #2               ; 02391B00 020080e2
	cmp      r1, #0                   ; 02391B04 000051e3
	strheq   r0, [r2, #0x3a]          ; 02391B08 ba03c201
	strhne   r0, [r2, #0x38]          ; 02391B0C b803c211
	bx       lr                       ; 02391B10 1eff2fe1
	.word    0x027F87B4          ; 02391B14


Sub_02391B18::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02391B18, 0xFC bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02391B18 f04f2de9
	sub      sp, sp, #0x44            ; 02391B1C 44d04de2
	mov      r4, #1                   ; 02391B20 0140a0e3
	mov      r5, #0                   ; 02391B24 0050a0e3
.loc_02391B28:
	ldr      r0, [pc, #0xf8c]         ; 02391B28 8c0f9fe5
	add      r1, sp, #0x40            ; 02391B2C 40108de2
	add      r0, r0, #0x28            ; 02391B30 280080e2
	mov      r2, #1                   ; 02391B34 0120a0e3
	bl       #0x33acb8c               ; 02391B38 136c40eb
	ldr      sb, [sp, #0x40]          ; 02391B3C 40909de5
	cmp      sb, #0                   ; 02391B40 000059e3
	bne      .loc_02391B50            ; 02391B44 0100001a
	bl       #0x33ac59c               ; 02391B48 936a40eb
	b        .loc_02392C00            ; 02391B4C 2b0400ea
.loc_02391B50:
	ldrh     r0, [sb, #0xc]           ; 02391B50 bc00d9e1
	and      r1, r0, #0xff            ; 02391B54 ff1000e2
	and      r0, r0, #0xff00          ; 02391B58 ff0c00e2
	lsl      r0, r0, #0x10            ; 02391B5C 0008a0e1
	lsrs     r0, r0, #0x10            ; 02391B60 2008b0e1
	beq      .loc_02391B70            ; 02391B64 0100000a
	cmp      r0, #0x100               ; 02391B68 010c50e3
	bne      .loc_02392BE8            ; 02391B6C 1d04001a
.loc_02391B70:
	tst      r1, #0x80                ; 02391B70 800011e3
	beq      .loc_02392BE8            ; 02391B74 1b04000a
	ldr      r0, [pc, #0xf40]         ; 02391B78 400f9fe5
	ldr      r0, [r0, #0x54c]         ; 02391B7C 4c0590e5
	cmp      r0, #0                   ; 02391B80 000050e3
	ldrne    r0, [pc, #0xf34]         ; 02391B84 340f9f15
	ldrne    r8, [r0, #0x550]         ; 02391B88 50859015
	ldrhne   r3, [r8]                 ; 02391B8C b030d811
	cmpne    r3, #1                   ; 02391B90 01005313
	beq      .loc_02391B28            ; 02391B94 e3ffff0a
	ldrh     r2, [sb, #0xc]           ; 02391B98 bc20d9e1
	ldr      r1, [pc, #0xf20]         ; 02391B9C 201f9fe5
	cmp      r2, r1                   ; 02391BA0 010052e1
	bgt      .loc_02391BE8            ; 02391BA4 0f0000ca
	bge      .loc_02392228            ; 02391BA8 9e0100aa
	cmp      r2, #0x8d                ; 02391BAC 8d0052e3
	bgt      .loc_02391BDC            ; 02391BB0 090000ca
	subs     r0, r2, #0x84            ; 02391BB4 840052e2
	bmi      .loc_02392BDC            ; 02391BB8 0704004a
	add      r0, pc, r0, lsl #1       ; 02391BBC 80008fe0
	ldrh     r0, [r0, #4]             ; 02391BC0 b400d0e1
	add      pc, pc, r0               ; 02391BC4 00f08fe0
	.word    0x00640048          ; 02391BC8
	.word    0x044C02E8          ; 02391BCC
	.word    0x10100464          ; 02391BD0
	.word    0x047C1010          ; 02391BD4
	.word    0x04C804A0          ; 02391BD8
.loc_02391BDC:
	cmp      r2, #0x180               ; 02391BDC 060d52e3
	beq      .loc_02392178            ; 02391BE0 6401000a
	b        .loc_02392BDC            ; 02391BE4 fc0300ea
.loc_02391BE8:
	add      r0, r1, #3               ; 02391BE8 030081e2
	cmp      r2, r0                   ; 02391BEC 000052e1
	bgt      .loc_02391C04            ; 02391BF0 030000ca
	bge      .loc_023928B4            ; 02391BF4 2e0300aa
	cmp      r2, #0x184               ; 02391BF8 610f52e3
	beq      .loc_02392514            ; 02391BFC 4402000a
	b        .loc_02392BDC            ; 02391C00 f50300ea
.loc_02391C04:
	add      r0, r1, #4               ; 02391C04 040081e2
	cmp      r2, r0                   ; 02391C08 000052e1
	beq      .loc_02392AFC            ; 02391C0C ba03000a
	b        .loc_02392BDC            ; 02391C10 f10300ea


Sub_02391C14::
; Leaf function (calls nothing)
; arm at 0x02391C14, 0x1C bytes
; called from 0 known site(s)
	.arm
	bl       #0x33b7854               ; 02391C14 0e9740eb
	mov      r1, #0x80                ; 02391C18 8010a0e3
	strh     r1, [r0]                 ; 02391C1C b010c0e1
	strh     r5, [r0, #2]             ; 02391C20 b250c0e1
	mov      r1, #0x13                ; 02391C24 1310a0e3
.loc_02391C28:
	strh     r1, [r0, #4]             ; 02391C28 b410c0e1
.loc_02391C2C:
	b        .loc_02392BD8            ; 02391C2C e90300ea


Sub_02391C30::
; Uses multiply instructions
; Contains a loop
; arm at 0x02391C30, 0x1A8 bytes
; calls: Sub_023986C0
; called from 0 known site(s)
	.arm
	cmp      r3, #7                   ; 02391C30 070053e3
	beq      .loc_02391C40            ; 02391C34 0100000a
	cmp      r3, #9                   ; 02391C38 090053e3
	bne      .loc_02391DB4            ; 02391C3C 5c00001a
.loc_02391C40:
	add      r0, sb, #0x10            ; 02391C40 100089e2
	add      r1, sp, #0x38            ; 02391C44 38108de2
	mov      r2, #6                   ; 02391C48 0620a0e3
	bl       #0x33ae748               ; 02391C4C bd7240eb
	mov      r7, #0                   ; 02391C50 0070a0e3
	mov      r6, r7                   ; 02391C54 0760a0e1
	add      sl, r8, #0x100           ; 02391C58 01ac88e2
	b        .loc_02391D34            ; 02391C5C 340000ea
.loc_02391C60:
	bl       #0x33ae3cc               ; 02391C60 d97140eb
	str      r0, [sp, #0x10]          ; 02391C64 10008de5
	ldrh     r0, [sl, #0x82]          ; 02391C68 b208dae1
	add      r1, r6, #1               ; 02391C6C 011086e2
	tst      r0, r4, lsl r1           ; 02391C70 140110e1
	beq      .loc_02391D28            ; 02391C74 2b00000a
	mov      r0, #6                   ; 02391C78 0600a0e3
	mul      r2, r6, r0               ; 02391C7C 960002e0
	add      r0, r8, r2               ; 02391C80 020088e0
	ldrb     fp, [sp, #0x38]          ; 02391C84 38b0dde5
	ldrb     r3, [r0, #0x128]         ; 02391C88 2831d0e5
	cmp      fp, r3                   ; 02391C8C 03005be1
	ldrbeq   fp, [sp, #0x39]          ; 02391C90 39b0dd05
	ldrbeq   r3, [r0, #0x129]         ; 02391C94 2931d005
	cmpeq    fp, r3                   ; 02391C98 03005b01
	ldrbeq   fp, [sp, #0x3a]          ; 02391C9C 3ab0dd05
	ldrbeq   r3, [r0, #0x12a]         ; 02391CA0 2a31d005
	cmpeq    fp, r3                   ; 02391CA4 03005b01
	ldrbeq   fp, [sp, #0x3b]          ; 02391CA8 3bb0dd05
	ldrbeq   r3, [r0, #0x12b]         ; 02391CAC 2b31d005
	cmpeq    fp, r3                   ; 02391CB0 03005b01
	ldrbeq   fp, [sp, #0x3c]          ; 02391CB4 3cb0dd05
	ldrbeq   r3, [r0, #0x12c]         ; 02391CB8 2c31d005
	cmpeq    fp, r3                   ; 02391CBC 03005b01
	ldrbeq   r0, [r0, #0x12d]         ; 02391CC0 2d01d005
	ldrbeq   r3, [sp, #0x3d]          ; 02391CC4 3d30dd05
	cmpeq    r3, r0                   ; 02391CC8 00005301
	bne      .loc_02391D28            ; 02391CCC 1500001a
	lsl      r0, r1, #0x10            ; 02391CD0 0108a0e1
	add      r3, r8, #0x100           ; 02391CD4 013c88e2
	lsr      r7, r0, #0x10            ; 02391CD8 2078a0e1
	mvn      r0, r4, lsl r7           ; 02391CDC 1407e0e1
	ldrh     r6, [r3, #0x82]          ; 02391CE0 b268d3e1
	lsl      r0, r0, #0x10            ; 02391CE4 0008a0e1
	and      r6, r6, r0, lsr #16      ; 02391CE8 206806e0
	strh     r6, [r3, #0x82]          ; 02391CEC b268c3e1
	ldrh     r6, [r8, #0x86]          ; 02391CF0 b668d8e1
	mov      r1, #0                   ; 02391CF4 0010a0e3
	and      r0, r6, r0, lsr #16      ; 02391CF8 200806e0
	strh     r0, [r8, #0x86]          ; 02391CFC b608c8e1
	add      r3, r8, r7, lsl #3       ; 02391D00 873188e0
	str      r1, [r3, #0x738]         ; 02391D04 381783e5
	add      r0, r8, #0x128           ; 02391D08 4a0f88e2
	add      r0, r0, r2               ; 02391D0C 020080e0
	mov      r2, #6                   ; 02391D10 0620a0e3
	str      r1, [r3, #0x73c]         ; 02391D14 3c1783e5
	bl       #0x33ae6b4               ; 02391D18 657240eb
	ldr      r0, [sp, #0x10]          ; 02391D1C 10009de5
	bl       #0x33ae3e0               ; 02391D20 ae7140eb
	b        .loc_02391D3C            ; 02391D24 040000ea
.loc_02391D28:
	ldr      r0, [sp, #0x10]          ; 02391D28 10009de5
	bl       #0x33ae3e0               ; 02391D2C ab7140eb
	add      r6, r6, #1               ; 02391D30 016086e2
.loc_02391D34:
	cmp      r6, #0xf                 ; 02391D34 0f0056e3
	blt      .loc_02391C60            ; 02391D38 c8ffffba
.loc_02391D3C:
	cmp      r7, #0                   ; 02391D3C 000057e3
	beq      .loc_02392BDC            ; 02391D40 a503000a
	bl       #0x33b7854               ; 02391D44 c29640eb
	mov      r6, r0                   ; 02391D48 0060a0e1
	mov      r0, #8                   ; 02391D4C 0800a0e3
	strh     r0, [r6]                 ; 02391D50 b000c6e1
	strh     r5, [r6, #2]             ; 02391D54 b250c6e1
	mov      r0, #9                   ; 02391D58 0900a0e3
	strh     r0, [r6, #8]             ; 02391D5C b800c6e1
	ldrh     r1, [sb, #0x16]          ; 02391D60 b611d9e1
	add      r0, sb, #0x10            ; 02391D64 100089e2
	strh     r1, [r6, #0x12]          ; 02391D68 b211c6e1
	strh     r7, [r6, #0x10]          ; 02391D6C b071c6e1
	add      r1, r6, #0xa             ; 02391D70 0a1086e2
	mov      r2, #6                   ; 02391D74 0620a0e3
	bl       #0x33ae748               ; 02391D78 727240eb
	ldrh     r1, [r8, #0x30]          ; 02391D7C b013d8e1
	mov      r0, r6                   ; 02391D80 0600a0e1
	strh     r1, [r6, #0x2c]          ; 02391D84 bc12c6e1
	ldrh     r1, [r8, #0x32]          ; 02391D88 b213d8e1
	strh     r1, [r6, #0x2e]          ; 02391D8C be12c6e1
	bl       #0x33b7808               ; 02391D90 9c9640eb
	ldr      r0, [r8, #0xc]           ; 02391D94 0c0098e5
	cmp      r0, #1                   ; 02391D98 010050e3
	bne      .loc_02392BDC            ; 02391D9C 8e03001a
	lsl      r0, r4, r7               ; 02391DA0 1407a0e1
	lsl      r0, r0, #0x10            ; 02391DA4 0008a0e1
	lsr      r0, r0, #0x10            ; 02391DA8 2008a0e1
.loc_02391DAC:
	bl       Sub_023986C0             ; 02391DAC 431a00eb
	b        .loc_02392BDC            ; 02391DB0 890300ea
.loc_02391DB4:
	mov      r7, r5                   ; 02391DB4 0570a0e1
	bl       #0x33ae3cc               ; 02391DB8 837140eb
	add      r1, r8, #0x100           ; 02391DBC 011c88e2
	ldrh     r1, [r1, #0x82]          ; 02391DC0 b218d1e1
	mov      r6, r0                   ; 02391DC4 0060a0e1
	cmp      r1, #0                   ; 02391DC8 000051e3
	bne      Sub_02391DD8             ; 02391DCC 0100001a
.loc_02391DD0:
	bl       #0x33ae3e0               ; 02391DD0 827140eb
	b        .loc_02392BDC            ; 02391DD4 800300ea


Sub_02391DD8::
; General logic (not yet identified)
; arm at 0x02391DD8, 0xDC bytes
; calls: Thunk_02396A50, Sub_02398378, Sub_023918E4, Sub_023919FC
; called from 0 known site(s)
	.arm
	ldr      r0, [r8, #0xc]           ; 02391DD8 0c0098e5
	cmp      r0, #1                   ; 02391DDC 010050e3
	bne      .loc_02391E00            ; 02391DE0 0600001a
	str      r5, [r8, #0xc]           ; 02391DE4 0c5088e5
	mov      r7, #1                   ; 02391DE8 0170a0e3
	bl       Thunk_02396A50           ; 02391DEC 171300eb
	mov      r0, r5                   ; 02391DF0 0500a0e1
	mov      r1, r5                   ; 02391DF4 0510a0e1
	bl       Sub_02398378             ; 02391DF8 5e1900eb
	bl       Sub_023918E4             ; 02391DFC b8feffeb
.loc_02391E00:
	add      r0, r8, #0x100           ; 02391E00 010c88e2
	strh     r5, [r0, #0x82]          ; 02391E04 b258c0e1
	strh     r5, [r8, #0x86]          ; 02391E08 b658c8e1
	str      r5, [r8, #0x14]          ; 02391E0C 145088e5
	str      r5, [r8, #0x10]          ; 02391E10 105088e5
	str      r5, [r8, #0x1c]          ; 02391E14 1c5088e5
	str      r5, [r8, #0x198]         ; 02391E18 985188e5
	strh     r5, [r0, #0x96]          ; 02391E1C b659c0e1
	add      r0, r8, #0x19c           ; 02391E20 670f88e2
	mov      r1, r5                   ; 02391E24 0510a0e1
	mov      r2, #0x50                ; 02391E28 5020a0e3
	bl       #0x33ae6b4               ; 02391E2C 207240eb
	bl       Sub_023919FC             ; 02391E30 f1feffeb
	strh     r5, [r8, #0xc2]          ; 02391E34 b25cc8e1
	mov      r1, #3                   ; 02391E38 0310a0e3
	mov      r0, r6                   ; 02391E3C 0600a0e1
	strh     r1, [r8]                 ; 02391E40 b010c8e1
	bl       #0x33ae3e0               ; 02391E44 657140eb
	bl       #0x33b7854               ; 02391E48 819640eb
	mov      r6, r0                   ; 02391E4C 0060a0e1
	mov      r0, #0xc                 ; 02391E50 0c00a0e3
	strh     r0, [r6]                 ; 02391E54 b000c6e1
	strh     r5, [r6, #2]             ; 02391E58 b250c6e1
	mov      r0, #9                   ; 02391E5C 0900a0e3
	strh     r0, [r6, #8]             ; 02391E60 b800c6e1
	ldrh     r1, [sb, #0x16]          ; 02391E64 b611d9e1
	add      r0, r8, #0x100           ; 02391E68 010c88e2
	strh     r1, [r6, #0xc]           ; 02391E6C bc10c6e1
	ldrh     r1, [r0, #0x88]          ; 02391E70 b818d0e1
	add      r0, r8, #0x8a            ; 02391E74 8a0088e2
	strh     r1, [r6, #0xa]           ; 02391E78 ba10c6e1
	add      r0, r0, #0x100           ; 02391E7C 010c80e2
	add      r1, r6, #0x10            ; 02391E80 101086e2
	mov      r2, #6                   ; 02391E84 0620a0e3
	bl       #0x33ae748               ; 02391E88 2e7240eb
	ldrh     r1, [r8, #0x30]          ; 02391E8C b013d8e1
	mov      r0, r6                   ; 02391E90 0600a0e1
	strh     r1, [r6, #0x16]          ; 02391E94 b611c6e1
	ldrh     r1, [r8, #0x32]          ; 02391E98 b213d8e1
	strh     r1, [r6, #0x18]          ; 02391E9C b811c6e1
	bl       #0x33b7808               ; 02391EA0 589640eb
	cmp      r7, #0                   ; 02391EA4 000057e3
	beq      .loc_02392BDC            ; 02391EA8 4b03000a
	mov      r0, #1                   ; 02391EAC 0100a0e3
	b        .loc_02391DAC            ; 02391EB0 bdffffea


Sub_02391EB4::
; Uses multiply instructions
; arm at 0x02391EB4, 0x164 bytes
; calls: Memcpy_02391994
; called from 0 known site(s)
	.arm
	ldrh     r6, [sb, #0x16]          ; 02391EB4 b661d9e1
	cmp      r6, #0                   ; 02391EB8 000056e3
	beq      .loc_02392BDC            ; 02391EBC 4603000a
	cmp      r6, #0x10                ; 02391EC0 100056e3
	bhs      .loc_02392BDC            ; 02391EC4 4403002a
	ldrh     r0, [r8, #0xf6]          ; 02391EC8 b60fd8e1
	cmp      r0, #0                   ; 02391ECC 000050e3
	bne      .loc_02391F3C            ; 02391ED0 1900001a
	bl       Memcpy_02391994          ; 02391ED4 aefeffeb
	movs     r6, r0                   ; 02391ED8 0060b0e1
	moveq    r0, #0                   ; 02391EDC 0000a003
	beq      .loc_02391F0C            ; 02391EE0 0900000a
	mov      r0, #0x22                ; 02391EE4 2200a0e3
	str      r0, [r6]                 ; 02391EE8 000086e5
	add      r0, sb, #0x10            ; 02391EEC 100089e2
	add      r1, r6, #4               ; 02391EF0 041086e2
	mov      r2, #6                   ; 02391EF4 0620a0e3
	bl       #0x33ae748               ; 02391EF8 127240eb
	mov      r1, r6                   ; 02391EFC 0610a0e1
	ldr      r0, [pc, #0xbc0]         ; 02391F00 c00b9fe5
	mov      r2, #0                   ; 02391F04 0020a0e3
	bl       #0x33acb00               ; 02391F08 fc6a40eb
.loc_02391F0C:
	cmp      r0, #0                   ; 02391F0C 000050e3
	bne      .loc_02392BDC            ; 02391F10 3103001a
	bl       #0x33b7854               ; 02391F14 4e9640eb
	mov      r1, #0x80                ; 02391F18 8010a0e3
	strh     r1, [r0]                 ; 02391F1C b010c0e1
	mov      r1, #8                   ; 02391F20 0810a0e3
	strh     r1, [r0, #2]             ; 02391F24 b210c0e1
	mov      r1, #0x16                ; 02391F28 1610a0e3
	strh     r1, [r0, #4]             ; 02391F2C b410c0e1
	mov      r1, #0x22                ; 02391F30 2210a0e3
	strh     r1, [r0, #6]             ; 02391F34 b610c0e1
	b        .loc_02391C2C            ; 02391F38 3bffffea
.loc_02391F3C:
	bl       #0x33ae3cc               ; 02391F3C 227140eb
	add      r1, r8, #0x100           ; 02391F40 011c88e2
	mov      r7, r0                   ; 02391F44 0070a0e1
	lsl      r0, r4, r6               ; 02391F48 1406a0e1
	ldrh     r3, [r1, #0x82]          ; 02391F4C b238d1e1
	lsl      r0, r0, #0x10            ; 02391F50 0008a0e1
	orr      r0, r3, r0, lsr #16      ; 02391F54 200883e1
	strh     r0, [r1, #0x82]          ; 02391F58 b208c1e1
	mvn      r2, r4, lsl r6           ; 02391F5C 1426e0e1
	ldrh     r1, [r8, #0x86]          ; 02391F60 b618d8e1
	lsl      r0, r2, #0x10            ; 02391F64 0208a0e1
	and      r0, r1, r0, lsr #16      ; 02391F68 200801e0
	strh     r0, [r8, #0x86]          ; 02391F6C b608c8e1
	bl       #0x33ad924               ; 02391F70 6b6e40eb
	orr      r2, r0, r4               ; 02391F74 042080e1
	add      r0, r8, r6, lsl #3       ; 02391F78 860188e0
	str      r2, [r0, #0x738]         ; 02391F7C 382780e5
	orr      r1, r1, r5               ; 02391F80 051081e1
	str      r1, [r0, #0x73c]         ; 02391F84 3c1780e5
	add      r3, r8, #0x128           ; 02391F88 4a3f88e2
	sub      r2, r6, #1               ; 02391F8C 012046e2
	mov      r1, #6                   ; 02391F90 0610a0e3
	mla      r1, r2, r1, r3           ; 02391F94 923121e0
	add      r0, sb, #0x10            ; 02391F98 100089e2
	mov      r2, #6                   ; 02391F9C 0620a0e3
	bl       #0x33ae748               ; 02391FA0 e87140eb
	mov      r0, r7                   ; 02391FA4 0700a0e1
	bl       #0x33ae3e0               ; 02391FA8 0c7140eb
	add      r1, r8, #0x1f8           ; 02391FAC 7e1f88e2
	mov      r0, r4                   ; 02391FB0 0400a0e1
	add      r1, r1, r6, lsl #4       ; 02391FB4 061281e0
	mov      r2, #0x10                ; 02391FB8 1020a0e3
	bl       #0x33ae608               ; 02391FBC 917140eb
	bl       #0x33b7854               ; 02391FC0 239640eb
	mov      r7, r0                   ; 02391FC4 0070a0e1
	mov      r0, #8                   ; 02391FC8 0800a0e3
	strh     r0, [r7]                 ; 02391FCC b000c7e1
	strh     r5, [r7, #2]             ; 02391FD0 b250c7e1
	mov      r0, #7                   ; 02391FD4 0700a0e3
	strh     r0, [r7, #8]             ; 02391FD8 b800c7e1
	mov      r2, #6                   ; 02391FDC 0620a0e3
	add      r0, sb, #0x10            ; 02391FE0 100089e2
	add      r1, r7, #0xa             ; 02391FE4 0a1087e2
	bl       #0x33ae748               ; 02391FE8 d67140eb
	strh     r6, [r7, #0x10]          ; 02391FEC b061c7e1
	add      r0, sb, #0x22            ; 02391FF0 220089e2
	add      r1, r7, #0x14            ; 02391FF4 141087e2
	mov      r2, #0x18                ; 02391FF8 1820a0e3
	bl       #0x33ae620               ; 02391FFC 877140eb
	ldrh     r1, [r8, #0x30]          ; 02392000 b013d8e1
	mov      r0, r7                   ; 02392004 0700a0e1
	strh     r1, [r7, #0x2c]          ; 02392008 bc12c7e1
	ldrh     r1, [r8, #0x32]          ; 0239200C b213d8e1
	strh     r1, [r7, #0x2e]          ; 02392010 be12c7e1
	b        .loc_02391C2C            ; 02392014 04ffffea


Sub_02392018::
; Leaf function (calls nothing)
; arm at 0x02392018, 0x18 bytes
; called from 0 known site(s)
	.arm
	bl       #0x33b7854               ; 02392018 0d9640eb
	mov      r1, #0x80                ; 0239201C 8010a0e3
	strh     r1, [r0]                 ; 02392020 b010c0e1
	strh     r5, [r0, #2]             ; 02392024 b250c0e1
	mov      r1, #0x12                ; 02392028 1210a0e3
	b        .loc_02391C28            ; 0239202C fdfeffea


Sub_02392030::
; Leaf function (calls nothing)
; arm at 0x02392030, 0x18 bytes
; called from 0 known site(s)
	.arm
	bl       #0x33b7854               ; 02392030 079640eb
	mov      r1, #0x80                ; 02392034 8010a0e3
	strh     r1, [r0]                 ; 02392038 b010c0e1
	strh     r5, [r0, #2]             ; 0239203C b250c0e1
	mov      r1, #0x11                ; 02392040 1110a0e3
	b        .loc_02391C28            ; 02392044 f7feffea


Sub_02392048::
; Leaf function (calls nothing)
; arm at 0x02392048, 0x24 bytes
; called from 0 known site(s)
	.arm
	ldrh     r0, [r8, #0xc2]          ; 02392048 b20cd8e1
	cmp      r0, #0                   ; 0239204C 000050e3
	beq      .loc_02392BDC            ; 02392050 e102000a
	bl       #0x33b7854               ; 02392054 fe9540eb
	mov      r1, #0xc                 ; 02392058 0c10a0e3
	strh     r1, [r0]                 ; 0239205C b010c0e1
	strh     r5, [r0, #2]             ; 02392060 b250c0e1
	mov      r1, #8                   ; 02392064 0810a0e3
	b        .loc_0239208C            ; 02392068 070000ea


Sub_0239206C::
; Leaf function (calls nothing)
; arm at 0x0239206C, 0x28 bytes
; called from 0 known site(s)
	.arm
	ldrh     r0, [r8, #0xc2]          ; 0239206C b20cd8e1
	cmp      r0, #0                   ; 02392070 000050e3
	beq      .loc_02392BDC            ; 02392074 d802000a
	bl       #0x33b7854               ; 02392078 f59540eb
	mov      r1, #8                   ; 0239207C 0810a0e3
	strh     r1, [r0]                 ; 02392080 b010c0e1
	strh     r5, [r0, #2]             ; 02392084 b250c0e1
	mov      r1, #2                   ; 02392088 0210a0e3
.loc_0239208C:
	strh     r1, [r0, #8]             ; 0239208C b810c0e1
	b        .loc_02391C2C            ; 02392090 e5feffea

