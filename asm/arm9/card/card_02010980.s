; card/card_02010980.s  0x02010980-0x0201AC70  (card)
; Game card bus access. Categories are heuristic.

	.text


Card_02010980::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02010980, 0x80 bytes, class: card
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02010980 38402de9
	lsl      r0, r0, #0x18            ; 02010984 000ca0e1
	orr      r2, r0, r1, lsr #8       ; 02010988 212480e1
	lsl      r3, r1, #0x18            ; 0201098C 013ca0e1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r1, [pc, #0x60]          ; 02010990 60109fe5
.loc_02010994:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [r1]                 ; 02010994 000091e5
	tst      r0, #0x80000000          ; 02010998 020110e3
	bne      .loc_02010994            ; 0201099C fcffff1a
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [pc, #0x54]          ; 020109A0 54009fe5
	and      r1, r2, #0xff0000        ; 020109A4 ff1802e2
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldrh     r5, [r0]                 ; 020109A8 b050d0e1
	and      ip, r3, #0xff0000        ; 020109AC ffc803e2
	and      lr, r2, #0xff000000      ; 020109B0 ffe402e2
	lsr      r4, r1, #8               ; 020109B4 2144a0e1
	bic      r1, r5, #0x2000          ; 020109B8 021ac5e3
	orr      r1, r1, #0xc000          ; 020109BC 031981e3
	and      r5, r2, #0xff00          ; 020109C0 ff5c02e2
	orr      r4, r4, lr, lsr #24      ; 020109C4 2e4c84e1
	orr      r5, r4, r5, lsl #8       ; 020109C8 055484e1
	and      lr, r3, #0xff000000      ; 020109CC ffe403e2
	lsr      ip, ip, #8               ; 020109D0 2cc4a0e1
	and      r4, r3, #0xff00          ; 020109D4 ff4c03e2
	orr      ip, ip, lr, lsr #24      ; 020109D8 2ecc8ce1
	orr      r4, ip, r4, lsl #8       ; 020109DC 04448ce1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	strh     r1, [r0]                 ; 020109E0 b010c0e1
	orr      r1, r5, r2, lsl #24      ; 020109E4 021c85e1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	str      r1, [r0, #8]             ; 020109E8 081080e5
	orr      r1, r4, r3, lsl #24      ; 020109EC 031c84e1
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	str      r1, [r0, #0xc]           ; 020109F0 0c1080e5
	pop      {r3, r4, r5, pc}         ; 020109F4 3880bde8
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A4          ; 020109F8
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A0          ; 020109FC


Card_02010A00::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
; arm at 0x02010A00, 0x34 bytes, class: card
; calls: Card_02010980
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02010A00 08402de9
	mov      r1, r0                   ; 02010A04 0010a0e1
	mov      r0, #0xb7                ; 02010A08 b700a0e3
	bl       Card_02010980            ; 02010A0C dbffffeb
	ldr      r1, [pc, #0x14]          ; 02010A10 14109fe5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [pc, #0x14]          ; 02010A14 14009fe5
	ldr      r1, [r1]                 ; 02010A18 001091e5
	bic      r1, r1, #0x7000000       ; 02010A1C 0714c1e3
	orr      r1, r1, #0xa1000000      ; 02010A20 a11481e3
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	str      r1, [r0]                 ; 02010A24 001080e5
	pop      {r3, pc}                 ; 02010A28 0880bde8
	.word    0x02FFFAE0          ; 02010A2C
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A4          ; 02010A30


Card_02010A34::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands); Game card data
; Contains a loop
; arm at 0x02010A34, 0x58 bytes, class: card
; calls: Card_02010980
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 02010A34 10402de9
	mov      r4, #0                   ; 02010A38 0040a0e3
	mov      r1, r4                   ; 02010A3C 0410a0e1
	mov      r0, #0xb8                ; 02010A40 b800a0e3
	bl       Card_02010980            ; 02010A44 cdffffeb
	ldr      r1, [pc, #0x30]          ; 02010A48 30109fe5
	sub      r0, r4, #0x2000          ; 02010A4C 020a44e2
	ldr      r2, [r1]                 ; 02010A50 002091e5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r1, [pc, #0x28]          ; 02010A54 28109fe5
	bic      r2, r2, #0x7000000       ; 02010A58 0724c2e3
	orr      r2, r2, #0xa7000000      ; 02010A5C a72482e3
	and      r0, r2, r0               ; 02010A60 000002e0
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	str      r0, [r1]                 ; 02010A64 000081e5
.loc_02010A68:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [r1]                 ; 02010A68 000091e5
	tst      r0, #0x800000            ; 02010A6C 020510e3
	beq      .loc_02010A68            ; 02010A70 fcffff0a
	; HW: Game card data
	ldr      r0, [pc, #0xc]           ; 02010A74 0c009fe5
	ldr      r0, [r0]                 ; 02010A78 000090e5
	pop      {r4, pc}                 ; 02010A7C 1080bde8
	.word    0x02FFFAE0          ; 02010A80
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A4          ; 02010A84
	; HW: Game card data
	.word    0x04100010          ; 02010A88


Card_02010A8C::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands); Game card data
; Contains a loop
; arm at 0x02010A8C, 0x68 bytes, class: card
; calls: Card_02010980
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02010A8C 38402de9
	ldr      r5, [pc, #0x50]          ; 02010A90 50509fe5
	ldr      r0, [r5]                 ; 02010A94 000095e5
	tst      r0, #0x20000000          ; 02010A98 020210e3
	moveq    r0, #0x20                ; 02010A9C 2000a003
	popeq    {r3, r4, r5, pc}         ; 02010AA0 3880bd08
	mov      r4, #0                   ; 02010AA4 0040a0e3
	mov      r1, r4                   ; 02010AA8 0410a0e1
	mov      r0, #0xd6                ; 02010AAC d600a0e3
	bl       Card_02010980            ; 02010AB0 b2ffffeb
	ldr      r1, [r5, #-0x120]        ; 02010AB4 201115e5
	sub      r0, r4, #0x2000          ; 02010AB8 020a44e2
	bic      r1, r1, #0x7000000       ; 02010ABC 0714c1e3
	orr      r2, r1, #0xa7000000      ; 02010AC0 a72481e3
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r1, [pc, #0x20]          ; 02010AC4 20109fe5
	and      r0, r2, r0               ; 02010AC8 000002e0
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	str      r0, [r1]                 ; 02010ACC 000081e5
.loc_02010AD0:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [r1]                 ; 02010AD0 000091e5
	tst      r0, #0x800000            ; 02010AD4 020510e3
	beq      .loc_02010AD0            ; 02010AD8 fcffff0a
	; HW: Game card data
	ldr      r0, [pc, #0xc]           ; 02010ADC 0c009fe5
	ldr      r0, [r0]                 ; 02010AE0 000090e5
	pop      {r3, r4, r5, pc}         ; 02010AE4 3880bde8
	.word    0x02FFFC00          ; 02010AE8
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A4          ; 02010AEC
	; HW: Game card data
	.word    0x04100010          ; 02010AF0


Card_02010AF4::
; Contains a loop
; arm at 0x02010AF4, 0x60 bytes, class: card
; calls: Card_02010A8C, Card_02010B54, Thunk_02006BB0, Sub_02005934
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02010AF4 38402de9
	mov      r4, r0                   ; 02010AF8 0040a0e1
	bl       Card_02010A8C            ; 02010AFC e2ffffeb
	tst      r4, r0                   ; 02010B00 000014e1
	popeq    {r3, r4, r5, pc}         ; 02010B04 3880bd08
	bl       Card_02010B54            ; 02010B08 110000eb
	bl       Card_02010A8C            ; 02010B0C deffffeb
	tst      r0, #0x20                ; 02010B10 200010e3
	popne    {r3, r4, r5, pc}         ; 02010B14 3880bd18
	; ptr 0x0215C1D0
	ldr      r4, [pc, #0x30]          ; 02010B18 30409fe5
	mov      r5, #1                   ; 02010B1C 0150a0e3
.loc_02010B20:
	ldr      r0, [r4]                 ; 02010B20 000094e5
	cmp      r0, #0                   ; 02010B24 000050e3
	beq      .loc_02010B40            ; 02010B28 0400000a
	bl       Thunk_02006BB0           ; 02010B2C 1fd8ffeb
	cmp      r0, #0                   ; 02010B30 000050e3
	beq      .loc_02010B40            ; 02010B34 0100000a
	mov      r0, r5                   ; 02010B38 0500a0e1
	bl       Sub_02005934             ; 02010B3C 7cd3ffeb
.loc_02010B40:
	bl       Card_02010A8C            ; 02010B40 d1ffffeb
	tst      r0, #0x20                ; 02010B44 200010e3
	beq      .loc_02010B20            ; 02010B48 f4ffff0a
	pop      {r3, r4, r5, pc}         ; 02010B4C 3880bde8
	.word    0x0215C1D0          ; 02010B50


Card_02010B54::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands)
; Contains a loop
; arm at 0x02010B54, 0x4C bytes, class: card
; calls: Card_02010980
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02010B54 10402de9
	mov      r4, #0                   ; 02010B58 0040a0e3
	mov      r1, r4                   ; 02010B5C 0410a0e1
	mov      r0, #0xb5                ; 02010B60 b500a0e3
	bl       Card_02010980            ; 02010B64 85ffffeb
	ldr      r1, [pc, #0x28]          ; 02010B68 28109fe5
	sub      r0, r4, #0x2000          ; 02010B6C 020a44e2
	ldr      r2, [r1]                 ; 02010B70 002091e5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r1, [pc, #0x20]          ; 02010B74 20109fe5
	bic      r2, r2, #0x7000000       ; 02010B78 0724c2e3
	orr      r2, r2, #0xa0000000      ; 02010B7C 0a2282e3
	and      r0, r2, r0               ; 02010B80 000002e0
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	str      r0, [r1]                 ; 02010B84 000081e5
.loc_02010B88:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r0, [r1]                 ; 02010B88 000091e5
	tst      r0, #0x80000000          ; 02010B8C 020110e3
	bne      .loc_02010B88            ; 02010B90 fcffff1a
	pop      {r4, pc}                 ; 02010B94 1080bde8
	.word    0x02FFFAE0          ; 02010B98
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A4          ; 02010B9C


Card_02010BA0::
; Accesses hardware: Game card bus (AUXSPICNT/ROMCTRL/commands); Game card data
; Contains a loop
; arm at 0x02010BA0, 0x11C bytes, class: card
; calls: Card_02010A00, MiCpuCopy8, Card_02010A34, CacheMpu_0201122C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02010BA0 f84f2de9
	sub      sp, sp, #8               ; 02010BA4 08d04de2
	; ptr 0x0214618C
	ldr      r0, [pc, #0xfc]          ; 02010BA8 fc009fe5
	mov      r8, r3                   ; 02010BAC 0380a0e1
	ldr      r0, [r0]                 ; 02010BB0 000090e5
	mov      sl, r1                   ; 02010BB4 01a0a0e1
	mov      sb, r2                   ; 02010BB8 0290a0e1
	str      r8, [sp, #4]             ; 02010BBC 04808de5
	str      r0, [sp]                 ; 02010BC0 00008de5
	; HW: Game card data
	ldr      fp, [pc, #0xe4]          ; 02010BC4 e4b09fe5
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r4, [pc, #0xe4]          ; 02010BC8 e4409fe5
	b        .loc_02010C84            ; 02010BCC 2c0000ea
.loc_02010BD0:
	mov      r0, #0x200               ; 02010BD0 020ca0e3
	rsb      r0, r0, #0               ; 02010BD4 000060e2
	and      r6, sb, r0               ; 02010BD8 006009e0
	ldr      r0, [sp]                 ; 02010BDC 00009de5
	mov      r5, sl                   ; 02010BE0 0a50a0e1
	cmp      r6, r0                   ; 02010BE4 000056e1
	mov      r7, #0x200               ; 02010BE8 027ca0e3
	ldreq    r5, [pc, #0xc4]          ; 02010BEC c4509f05
	beq      .loc_02010C48            ; 02010BF0 1400000a
	cmp      r6, sb                   ; 02010BF4 090056e1
	bne      .loc_02010C10            ; 02010BF8 0400001a
	tst      sl, #3                   ; 02010BFC 03001ae3
	bne      .loc_02010C10            ; 02010C00 0200001a
	mov      r0, r7                   ; 02010C04 0700a0e1
	cmp      r8, r0                   ; 02010C08 000058e1
	bhs      .loc_02010C18            ; 02010C0C 0100002a
.loc_02010C10:
	ldr      r5, [pc, #0xa0]          ; 02010C10 a0509fe5
	str      r6, [sp]                 ; 02010C14 00608de5
.loc_02010C18:
	mov      r0, r6                   ; 02010C18 0600a0e1
	bl       Card_02010A00            ; 02010C1C 77ffffeb
	mov      r3, #0                   ; 02010C20 0030a0e3
.loc_02010C24:
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	ldr      r2, [r4]                 ; 02010C24 002094e5
	tst      r2, #0x800000            ; 02010C28 020512e3
	beq      .loc_02010C40            ; 02010C2C 0300000a
	; HW: Game card data
	ldr      r1, [fp]                 ; 02010C30 00109be5
	cmp      r3, #0x80                ; 02010C34 800053e3
	strlo    r1, [r5, r3, lsl #2]     ; 02010C38 03118537
	addlo    r3, r3, #1               ; 02010C3C 01308332
.loc_02010C40:
	tst      r2, #0x80000000          ; 02010C40 020112e3
	bne      .loc_02010C24            ; 02010C44 f6ffff1a
.loc_02010C48:
	ldr      r0, [pc, #0x68]          ; 02010C48 68009fe5
	cmp      r5, r0                   ; 02010C4C 000055e1
	bne      .loc_02010C78            ; 02010C50 0800001a
	sub      r3, sb, r6               ; 02010C54 063049e0
	rsb      r7, r3, #0x200           ; 02010C58 027c63e2
	ldr      r0, [pc, #0x54]          ; 02010C5C 54009fe5
	cmp      r8, r7                   ; 02010C60 070058e1
	movls    r7, r8                   ; 02010C64 0870a091
	mov      r1, sl                   ; 02010C68 0a10a0e1
	mov      r2, r7                   ; 02010C6C 0720a0e1
	add      r0, r0, r3               ; 02010C70 030080e0
	bl       MiCpuCopy8               ; 02010C74 21ddffeb
.loc_02010C78:
	add      sl, sl, r7               ; 02010C78 07a08ae0
	add      sb, sb, r7               ; 02010C7C 079089e0
	sub      r8, r8, r7               ; 02010C80 078048e0
.loc_02010C84:
	cmp      r8, #0                   ; 02010C84 000058e3
	bne      .loc_02010BD0            ; 02010C88 d0ffff1a
	bl       Card_02010A34            ; 02010C8C 68ffffeb
	bl       CacheMpu_0201122C        ; 02010C90 650100eb
	; ptr 0x0214618C
	ldr      r2, [pc, #0x10]          ; 02010C94 10209fe5
	ldr      r1, [sp]                 ; 02010C98 00109de5
	ldr      r0, [sp, #4]             ; 02010C9C 04009de5
	str      r1, [r2]                 ; 02010CA0 001082e5
	add      sp, sp, #8               ; 02010CA4 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02010CA8 f88fbde8
	.word    0x0214618C          ; 02010CAC
	; HW: Game card data
	.word    0x04100010          ; 02010CB0
	; HW: Game card bus (AUXSPICNT/ROMCTRL/commands)
	.word    0x040001A4          ; 02010CB4
	.word    0x0215EBC0          ; 02010CB8


Card_02010CBC::
; General logic (not yet identified)
; arm at 0x02010CBC, 0xA0 bytes, class: card
; calls: Card_02010A00, Irq_02004AB0, Irq_02004AE0, Card_02010A34, CacheMpu_0201122C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02010CBC 70402de9
	ldr      r5, [pc, #0x8c]          ; 02010CC0 8c509fe5
	ldr      r4, [r5, #8]             ; 02010CC4 084095e5
	cmp      r4, #0                   ; 02010CC8 000054e3
	popeq    {r4, r5, r6, pc}         ; 02010CCC 7080bd08
	ldr      r0, [r4, #0xc]           ; 02010CD0 0c0094e5
	add      r0, r0, #0x200           ; 02010CD4 020c80e2
	str      r0, [r4, #0xc]           ; 02010CD8 0c0084e5
	ldr      r0, [r4, #0x10]          ; 02010CDC 100094e5
	add      r0, r0, #0x200           ; 02010CE0 020c80e2
	str      r0, [r4, #0x10]          ; 02010CE4 100084e5
	ldr      r0, [r4, #0x14]          ; 02010CE8 140094e5
	subs     r0, r0, #0x200           ; 02010CEC 020c50e2
	str      r0, [r4, #0x14]          ; 02010CF0 140084e5
	beq      .loc_02010D04            ; 02010CF4 0200000a
	ldr      r0, [r4, #0xc]           ; 02010CF8 0c0094e5
	bl       Card_02010A00            ; 02010CFC 3fffffeb
	pop      {r4, r5, r6, pc}         ; 02010D00 7080bde8
.loc_02010D04:
	ldr      r0, [pc, #0x4c]          ; 02010D04 4c009fe5
	ldr      r1, [r0, #0x50c]         ; 02010D08 0c1590e5
	ldr      r0, [r0, #0x508]         ; 02010D0C 080590e5
	ldr      r1, [r1, #4]             ; 02010D10 041091e5
	blx      r1                       ; 02010D14 31ff2fe1
	mov      r6, #0x80000             ; 02010D18 0267a0e3
	mov      r0, r6                   ; 02010D1C 0600a0e1
	bl       Irq_02004AB0             ; 02010D20 62cfffeb
	mov      r0, r6                   ; 02010D24 0600a0e1
	bl       Irq_02004AE0             ; 02010D28 6ccfffeb
	mov      r0, #0                   ; 02010D2C 0000a0e3
	str      r0, [r5, #8]             ; 02010D30 080085e5
	bl       Card_02010A34            ; 02010D34 3effffeb
	bl       CacheMpu_0201122C        ; 02010D38 3b0100eb
	ldr      r1, [r4, #4]             ; 02010D3C 041094e5
	cmp      r1, #0                   ; 02010D40 000051e3
	popeq    {r4, r5, r6, pc}         ; 02010D44 7080bd08
	ldr      r0, [r4, #8]             ; 02010D48 080094e5
	blx      r1                       ; 02010D4C 31ff2fe1
	pop      {r4, r5, r6, pc}         ; 02010D50 7080bde8
	.word    0x0215EB00          ; 02010D54
	.word    0x0215E4C0          ; 02010D58


Card_02010D5C::
; Accesses hardware: Game card data
; arm at 0x02010D5C, 0x7C bytes, class: card
; calls: OsDisableIrq, Memcpy_020048B4, Irq_02004AE0, Irq_02004A80, OsRestoreIrq, Card_02010A00
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02010D5C 70402de9
	mov      r6, r0                   ; 02010D60 0060a0e1
	bl       OsDisableIrq             ; 02010D64 62d9ffeb
	ldr      r2, [pc, #0x58]          ; 02010D68 58209fe5
	mov      r4, #0x80000             ; 02010D6C 0247a0e3
	mov      r5, r0                   ; 02010D70 0050a0e1
	; func pointer
	ldr      r1, [pc, #0x50]          ; 02010D74 50109fe5
	mov      r0, r4                   ; 02010D78 0400a0e1
	str      r6, [r2, #8]             ; 02010D7C 086082e5
	bl       Memcpy_020048B4          ; 02010D80 cbceffeb
	mov      r0, r4                   ; 02010D84 0400a0e1
	bl       Irq_02004AE0             ; 02010D88 54cfffeb
	mov      r0, r4                   ; 02010D8C 0400a0e1
	bl       Irq_02004A80             ; 02010D90 3acfffeb
	mov      r0, r5                   ; 02010D94 0500a0e1
	bl       OsRestoreIrq             ; 02010D98 5ad9ffeb
	ldr      r2, [pc, #0x2c]          ; 02010D9C 2c209fe5
	; HW: Game card data
	ldr      r1, [pc, #0x2c]          ; 02010DA0 2c109fe5
	ldr      r0, [r2, #0x508]         ; 02010DA4 080592e5
	ldr      r3, [r2, #0x50c]         ; 02010DA8 0c3592e5
	ldr      r2, [r6, #0x10]          ; 02010DAC 102096e5
	ldr      ip, [r3]                 ; 02010DB0 00c093e5
	mov      r3, #0x200               ; 02010DB4 023ca0e3
	blx      ip                       ; 02010DB8 3cff2fe1
	ldr      r0, [r6, #0xc]           ; 02010DBC 0c0096e5
	bl       Card_02010A00            ; 02010DC0 0effffeb
	pop      {r4, r5, r6, pc}         ; 02010DC4 7080bde8
	.word    0x0215EB00          ; 02010DC8
	; func pointer -> Card_02010CBC
	.word    0x02010CBC          ; 02010DCC
	.word    0x0215E4C0          ; 02010DD0
	; HW: Game card data
	.word    0x04100010          ; 02010DD4


Card_02010DD8::
; General logic (not yet identified)
; arm at 0x02010DD8, 0x30 bytes, class: card
; calls: Card_02010A34, CacheMpu_0201122C, Card_02010AF4, Sub_02010068
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02010DD8 08402de9
	bl       Card_02010A34            ; 02010DDC 14ffffeb
	bl       CacheMpu_0201122C        ; 02010DE0 110100eb
	mov      r0, #8                   ; 02010DE4 0800a0e3
	bl       Card_02010AF4            ; 02010DE8 41ffffeb
	ldr      r0, [pc, #0x10]          ; 02010DEC 10009fe5
	mov      r2, #0                   ; 02010DF0 0020a0e3
	ldr      r1, [r0]                 ; 02010DF4 001090e5
	str      r2, [r1]                 ; 02010DF8 002081e5
	bl       Sub_02010068             ; 02010DFC 99fcffeb
	pop      {r3, pc}                 ; 02010E00 0880bde8
	.word    0x0215E4C0          ; 02010E04


CacheMpu_02010E08::
; General logic (not yet identified)
; arm at 0x02010E08, 0xB4 bytes, class: cache_mpu
; calls: CacheMpu_020065E8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02010E08 f8432de9
	mov      r4, #0                   ; 02010E0C 0040a0e3
	mov      sb, r1                   ; 02010E10 0190a0e1
	mov      r8, r2                   ; 02010E14 0280a0e1
	mov      r7, r3                   ; 02010E18 0370a0e1
	mov      r5, r4                   ; 02010E1C 0450a0e1
	mov      r2, r4                   ; 02010E20 0420a0e1
	cmp      r0, #3                   ; 02010E24 030050e3
	bhi      .loc_02010E60            ; 02010E28 0c00008a
	cmp      r7, #0                   ; 02010E2C 000057e3
	beq      .loc_02010E60            ; 02010E30 0a00000a
	tst      sb, #0x1f                ; 02010E34 1f0019e3
	bne      .loc_02010E60            ; 02010E38 0800001a
	ldr      r0, [pc, #0x70]          ; 02010E3C 70009fe5
	add      r1, sb, r7               ; 02010E40 071089e0
	cmp      r1, r0                   ; 02010E44 000051e1
	mov      r0, #1                   ; 02010E48 0100a0e3
	bls      .loc_02010E58            ; 02010E4C 0100009a
	cmp      sb, #0x2000000           ; 02010E50 020459e3
	movlo    r0, r4                   ; 02010E54 0400a031
.loc_02010E58:
	cmp      r0, #0                   ; 02010E58 000050e3
	movne    r2, #1                   ; 02010E5C 0120a013
.loc_02010E60:
	cmp      r2, #0                   ; 02010E60 000052e3
	beq      .loc_02010E94            ; 02010E64 0a00000a
	mov      r6, #1                   ; 02010E68 0160a0e3
	bl       CacheMpu_020065E8        ; 02010E6C ddd5ffeb
	add      r1, sb, r7               ; 02010E70 071089e0
	cmp      r1, r0                   ; 02010E74 000051e1
	bls      .loc_02010E8C            ; 02010E78 0300009a
	bl       CacheMpu_020065E8        ; 02010E7C d9d5ffeb
	add      r0, r0, #0x4000          ; 02010E80 010980e2
	cmp      sb, r0                   ; 02010E84 000059e1
	movlo    r6, #0                   ; 02010E88 0060a033
.loc_02010E8C:
	cmp      r6, #0                   ; 02010E8C 000056e3
	movne    r5, #1                   ; 02010E90 0150a013
.loc_02010E94:
	cmp      r5, #0                   ; 02010E94 000055e3
	beq      .loc_02010EAC            ; 02010E98 0300000a
	ldr      r0, [pc, #0x14]          ; 02010E9C 14009fe5
	orr      r1, r8, r7               ; 02010EA0 071088e1
	tst      r1, r0                   ; 02010EA4 000011e1
	moveq    r4, #1                   ; 02010EA8 0140a003
.loc_02010EAC:
	mov      r0, r4                   ; 02010EAC 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02010EB0 f883bde8
	.word    0x01FF8000          ; 02010EB4
	.word    0x000001FF          ; 02010EB8


Card_02010EBC::
; General logic (not yet identified)
; arm at 0x02010EBC, 0x4C bytes, class: card
; calls: Card_02010A34, CacheMpu_0201122C, Card_02010AF4
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02010EBC 10402de9
	ldr      ip, [pc, #0x38]          ; 02010EC0 38c09fe5
	mov      r4, #0                   ; 02010EC4 0040a0e3
	ldr      r1, [r0, #0x500]         ; 02010EC8 001590e5
	ldr      r2, [r0, #0x4fc]         ; 02010ECC fc2490e5
	ldr      r3, [r0, #0x504]         ; 02010ED0 043590e5
	ldr      ip, [ip, #0xc]           ; 02010ED4 0cc09ce5
	mov      r0, r4                   ; 02010ED8 0400a0e1
	blx      ip                       ; 02010EDC 3cff2fe1
	bl       Card_02010A34            ; 02010EE0 d3feffeb
	bl       CacheMpu_0201122C        ; 02010EE4 d00000eb
	mov      r0, #8                   ; 02010EE8 0800a0e3
	bl       Card_02010AF4            ; 02010EEC 00ffffeb
	ldr      r0, [pc, #0xc]           ; 02010EF0 0c009fe5
	ldr      r0, [r0]                 ; 02010EF4 000090e5
	str      r4, [r0]                 ; 02010EF8 004080e5
	pop      {r4, pc}                 ; 02010EFC 1080bde8
	.word    0x0215EB00          ; 02010F00
	.word    0x0215E4C0          ; 02010F04


Sub_02010F08::
; General logic (not yet identified)
; arm at 0x02010F08, 0x188 bytes
; calls: CacheMpu_0200FBE8, Sub_0200FDF8, CacheMpu_020076A4, Sub_0200FFF0, CacheMpu_020100B4, CacheMpu_02010E08, OsDisableIrq, CacheMpu_020100F0 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02010F08 f8432de9
	mov      sb, r0                   ; 02010F0C 0090a0e1
	mov      r7, r1                   ; 02010F10 0170a0e1
	mov      r6, r2                   ; 02010F14 0260a0e1
	mov      r5, r3                   ; 02010F18 0350a0e1
	ldr      r4, [pc, #0x150]         ; 02010F1C 50419fe5
	bl       CacheMpu_0200FBE8        ; 02010F20 30fbffeb
	bl       Sub_0200FDF8             ; 02010F24 b3fbffeb
	tst      r0, #4                   ; 02010F28 040010e3
	bne      .loc_02010F34            ; 02010F2C 0000001a
	bl       CacheMpu_020076A4        ; 02010F30 dbd9ffeb
.loc_02010F34:
	mov      r8, #1                   ; 02010F34 0180a0e3
	ldr      r2, [sp, #0x20]          ; 02010F38 20209de5
	ldr      r3, [sp, #0x24]          ; 02010F3C 24309de5
	mov      r0, r4                   ; 02010F40 0400a0e1
	mov      r1, r8                   ; 02010F44 0810a0e1
	bl       Sub_0200FFF0             ; 02010F48 28fcffeb
	mov      r0, sb                   ; 02010F4C 0900a0e1
	bl       CacheMpu_020100B4        ; 02010F50 57fcffeb
	str      r0, [r4, #0x50c]         ; 02010F54 0c0584e5
	cmp      r0, #0                   ; 02010F58 000050e3
	andne    r0, sb, #3               ; 02010F5C 03000912
	subeq    r0, r8, #2               ; 02010F60 02004802
	str      r0, [r4, #0x508]         ; 02010F64 080584e5
	cmp      r0, #3                   ; 02010F68 030050e3
	bhi      .loc_02010F7C            ; 02010F6C 0200008a
	ldr      r1, [r4, #0x50c]         ; 02010F70 0c1594e5
	ldr      r1, [r1, #4]             ; 02010F74 041091e5
	blx      r1                       ; 02010F78 31ff2fe1
.loc_02010F7C:
	ldr      r8, [pc, #0xf4]          ; 02010F7C f4809fe5
	; func pointer
	ldr      r0, [pc, #0xf4]          ; 02010F80 f4009fe5
	ldr      r1, [r8]                 ; 02010F84 001098e5
	str      r6, [r4, #0x500]         ; 02010F88 006584e5
	add      r2, r7, r1               ; 02010F8C 012087e0
	str      r2, [r4, #0x4fc]         ; 02010F90 fc2484e5
	str      r5, [r4, #0x504]         ; 02010F94 045584e5
	str      r0, [r8, #0x14]          ; 02010F98 140088e5
	mov      r0, #0                   ; 02010F9C 0000a0e3
	str      r0, [r8, #0x18]          ; 02010FA0 180088e5
	str      r2, [r8, #0x1c]          ; 02010FA4 1c2088e5
	str      r6, [r8, #0x20]          ; 02010FA8 206088e5
	str      r5, [r8, #0x24]          ; 02010FAC 245088e5
	str      r0, [r8, #0x28]          ; 02010FB0 280088e5
	ldr      r1, [r8, #0xc]           ; 02010FB4 0c1098e5
	; func pointer
	ldr      r0, [pc, #0xc0]          ; 02010FB8 c0009fe5
	cmp      r1, r0                   ; 02010FBC 000051e1
	bne      .loc_02011044            ; 02010FC0 1f00001a
	ldr      r0, [r4, #0x508]         ; 02010FC4 080594e5
	mov      r1, r6                   ; 02010FC8 0610a0e1
	mov      r3, r5                   ; 02010FCC 0530a0e1
	bl       CacheMpu_02010E08        ; 02010FD0 8cffffeb
	cmp      r0, #0                   ; 02010FD4 000050e3
	beq      .loc_02011044            ; 02010FD8 1900000a
	bl       OsDisableIrq             ; 02010FDC c4d8ffeb
	ldr      r1, [r8, #4]             ; 02010FE0 041098e5
	mov      r5, r0                   ; 02010FE4 0050a0e1
	cmp      r1, #0                   ; 02010FE8 000051e3
	beq      .loc_02011000            ; 02010FEC 0300000a
	ldr      r0, [r4, #0x500]         ; 02010FF0 000594e5
	ldr      r1, [r4, #0x504]         ; 02010FF4 041594e5
	ldr      r2, [r4, #0xc]           ; 02010FF8 0c2094e5
	bl       CacheMpu_020100F0        ; 02010FFC 3bfcffeb
.loc_02011000:
	; ptr 0x0214618C
	ldr      r0, [pc, #0x7c]          ; 02011000 7c009fe5
	ldr      r0, [r0, #4]             ; 02011004 040090e5
	cmp      r0, #0                   ; 02011008 000050e3
	beq      .loc_02011020            ; 0201100C 0300000a
	ldr      r0, [r4, #0x500]         ; 02011010 000594e5
	ldr      r1, [r4, #0x504]         ; 02011014 041594e5
	ldr      r2, [r4, #0x10]          ; 02011018 102094e5
	bl       CacheMpu_0201010C        ; 0201101C 3afcffeb
.loc_02011020:
	mov      r0, r5                   ; 02011020 0500a0e1
	bl       OsRestoreIrq             ; 02011024 b7d8ffeb
	ldr      r0, [pc, #0x58]          ; 02011028 58009fe5
	bl       Card_02010D5C            ; 0201102C 4affffeb
	ldr      r0, [sp, #0x28]          ; 02011030 28009de5
	cmp      r0, #0                   ; 02011034 000050e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02011038 f883bd18
	bl       Thunk_02011108           ; 0201103C 310000eb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02011040 f883bde8
.loc_02011044:
	ldr      r0, [pc, #0x2c]          ; 02011044 2c009fe5
	ldr      r0, [r0, #4]             ; 02011048 040090e5
	cmp      r0, #0                   ; 0201104C 000050e3
	beq      .loc_02011064            ; 02011050 0300000a
	ldr      r0, [r4, #0x500]         ; 02011054 000594e5
	ldr      r1, [r4, #0x504]         ; 02011058 041594e5
	ldr      r2, [r4, #0xc]           ; 0201105C 0c2094e5
	bl       CacheMpu_020100F0        ; 02011060 22fcffeb
.loc_02011064:
	ldr      r1, [sp, #0x28]          ; 02011064 28109de5
	; func pointer
	ldr      r0, [pc, #0x1c]          ; 02011068 1c009fe5
	bl       Sub_0200FF30             ; 0201106C affbffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02011070 f883bde8
	.word    0x0215E4C0          ; 02011074
	.word    0x0215EB00          ; 02011078
	; func pointer -> Card_02010DD8
	.word    0x02010DD8          ; 0201107C
	; func pointer -> Card_02010BA0
	.word    0x02010BA0          ; 02011080
	.word    0x0214618C          ; 02011084
	.word    0x0215EB10          ; 02011088
	; func pointer -> Card_02010EBC
	.word    0x02010EBC          ; 0201108C


Sub_02011090::
; General logic (not yet identified)
; arm at 0x02011090, 0x78 bytes
; calls: Sub_020073AC, Thunk_0200FC30, Sub_02004EC4, Sub_0200FC3C, Card_02010BA0, CacheMpu_0200FCAC, Sub_02004F1C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02011090 10402de9
	; func pointer
	ldr      r1, [pc, #0x60]          ; 02011094 60109fe5
	ldr      r0, [pc, #0x60]          ; 02011098 60009fe5
	str      r1, [r0, #0xc]           ; 0201109C 0c1080e5
	bl       Sub_020073AC             ; 020110A0 c1d8ffeb
	cmp      r0, #1                   ; 020110A4 010050e3
	popne    {r4, pc}                 ; 020110A8 1080bd18
	bl       Thunk_0200FC30           ; 020110AC dffaffeb
	ldr      r0, [r0, #0x80]          ; 020110B0 800090e5
	cmp      r0, #0                   ; 020110B4 000050e3
	popeq    {r4, pc}                 ; 020110B8 1080bd08
	bl       Sub_02004EC4             ; 020110BC 80cfffeb
	lsl      r0, r0, #0x10            ; 020110C0 0008a0e1
	lsr      r4, r0, #0x10            ; 020110C4 2048a0e1
	mov      r0, r4                   ; 020110C8 0400a0e1
	bl       Sub_0200FC3C             ; 020110CC dafaffeb
	bl       Thunk_0200FC30           ; 020110D0 d6faffeb
	ldr      r2, [r0, #0x80]          ; 020110D4 802090e5
	ldr      r1, [pc, #0x24]          ; 020110D8 24109fe5
	mov      r0, #0                   ; 020110DC 0000a0e3
	mov      r3, #0x88                ; 020110E0 8830a0e3
	bl       Card_02010BA0            ; 020110E4 adfeffeb
	mov      r0, r4                   ; 020110E8 0400a0e1
	bl       CacheMpu_0200FCAC        ; 020110EC eefaffeb
	mov      r0, r4                   ; 020110F0 0400a0e1
	bl       Sub_02004F1C             ; 020110F4 88cfffeb
	pop      {r4, pc}                 ; 020110F8 1080bde8
	; func pointer -> Card_02010BA0
	.word    0x02010BA0          ; 020110FC
	.word    0x0215EB00          ; 02011100
	.word    0x0215EB2C          ; 02011104


Thunk_02011108::
; Thunk/veneer: forwards control to another routine
; arm at 0x02011108, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02011108 00c09fe5
	bx       ip                       ; 0201110C 1cff2fe1
	; func pointer -> Sub_0200FE10
	.word    0x0200FE10          ; 02011110


Thunk_02011114::
; Thunk/veneer: forwards control to another routine
; arm at 0x02011114, 0xC bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc]                 ; 02011114 00009fe5
	bx       lr                       ; 02011118 1eff2fe1
	.word    0x0215EB2C          ; 0201111C


Sub_02011120::
; General logic (not yet identified)
; arm at 0x02011120, 0x34 bytes
; calls: Thunk_02009CE0, Sub_02009DE8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02011120 38402de9
	bl       Thunk_02009CE0           ; 02011124 ede2ffeb
	ldr      r4, [pc, #0x1c]          ; 02011128 1c409fe5
	mov      r5, #0                   ; 0201112C 0050a0e3
	str      r5, [r4]                 ; 02011130 005084e5
	; func pointer
	ldr      r1, [pc, #0x14]          ; 02011134 14109fe5
	mov      r0, #0xe                 ; 02011138 0e00a0e3
	str      r5, [r4, #4]             ; 0201113C 045084e5
	bl       Sub_02009DE8             ; 02011140 28e3ffeb
	str      r5, [r4, #8]             ; 02011144 085084e5
	pop      {r3, r4, r5, pc}         ; 02011148 3880bde8
	.word    0x0215EDC0          ; 0201114C
	; func pointer -> CacheMpu_02011154
	.word    0x02011154          ; 02011150


CacheMpu_02011154::
; General logic (not yet identified)
; arm at 0x02011154, 0x90 bytes, class: cache_mpu
; calls: Sub_0200FEC0, CacheMpu_020111F4, CacheMpu_020076A4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02011154 38402de9
	and      r0, r1, #0x3f            ; 02011158 3f0001e2
	cmp      r0, #0x11                ; 0201115C 110050e3
	bne      .loc_020111AC            ; 02011160 1100001a
	ldr      r4, [pc, #0x74]          ; 02011164 74409fe5
	ldr      r0, [r4, #4]             ; 02011168 040094e5
	cmp      r0, #0                   ; 0201116C 000050e3
	popne    {r3, r4, r5, pc}         ; 02011170 3880bd18
	mov      r5, #1                   ; 02011174 0150a0e3
	mov      r0, r5                   ; 02011178 0500a0e1
	str      r5, [r4, #4]             ; 0201117C 045084e5
	mov      r1, #0                   ; 02011180 0010a0e3
	bl       Sub_0200FEC0             ; 02011184 4dfbffeb
	ldr      r0, [r4, #8]             ; 02011188 080094e5
	cmp      r0, #0                   ; 0201118C 000050e3
	beq      .loc_0201119C            ; 02011190 0100000a
	blx      r0                       ; 02011194 30ff2fe1
	mov      r5, r0                   ; 02011198 0050a0e1
.loc_0201119C:
	cmp      r5, #0                   ; 0201119C 000055e3
	popeq    {r3, r4, r5, pc}         ; 020111A0 3880bd08
	bl       CacheMpu_020111F4        ; 020111A4 120000eb
	pop      {r3, r4, r5, pc}         ; 020111A8 3880bde8
.loc_020111AC:
	cmp      r0, #2                   ; 020111AC 020050e3
	bne      .loc_020111D8            ; 020111B0 0800001a
	ldr      r2, [pc, #0x24]          ; 020111B4 24209fe5
	mov      r1, #0                   ; 020111B8 0010a0e3
	ldr      r3, [r2]                 ; 020111BC 003092e5
	mov      r0, #2                   ; 020111C0 0200a0e3
	add      r3, r3, #1               ; 020111C4 013083e2
	str      r3, [r2]                 ; 020111C8 003082e5
	str      r1, [r2, #4]             ; 020111CC 041082e5
	bl       Sub_0200FEC0             ; 020111D0 3afbffeb
	pop      {r3, r4, r5, pc}         ; 020111D4 3880bde8
.loc_020111D8:
	bl       CacheMpu_020076A4        ; 020111D8 31d9ffeb
	pop      {r3, r4, r5, pc}         ; 020111DC 3880bde8
	.word    0x0215EDC0          ; 020111E0


Thunk_020111E4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020111E4, 0x10 bytes, class: cache_mpu
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 020111E4 04009fe5
	ldr      r0, [r0, #4]             ; 020111E8 040090e5
	bx       lr                       ; 020111EC 1eff2fe1
	.word    0x0215EDC0          ; 020111F0


CacheMpu_020111F4::
; General logic (not yet identified)
; arm at 0x020111F4, 0x38 bytes, class: cache_mpu
; calls: Sub_0200E544, Sub_0201127C, Sub_02007D14, CacheMpu_020076A4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020111F4 08402de9
	ldr      r0, [pc, #0x28]          ; 020111F8 28009fe5
	ldrh     r0, [r0]                 ; 020111FC b000d0e1
	and      r0, r0, #0x8000          ; 02011200 020900e2
	asrs     r0, r0, #0xf             ; 02011204 c007b0e1
	beq      .loc_02011210            ; 02011208 0000000a
	bl       Sub_0200E544             ; 0201120C ccf4ffeb
.loc_02011210:
	mov      r0, #1                   ; 02011210 0100a0e3
	mov      r1, r0                   ; 02011214 0010a0e1
	bl       Sub_0201127C             ; 02011218 170000eb
	bl       Sub_02007D14             ; 0201121C bcdaffeb
	bl       CacheMpu_020076A4        ; 02011220 1fd9ffeb
	pop      {r3, pc}                 ; 02011224 0880bde8
	.word    0x02FFFFA8          ; 02011228


CacheMpu_0201122C::
; General logic (not yet identified)
; arm at 0x0201122C, 0x50 bytes, class: cache_mpu
; calls: OsDisableIrq, CacheMpu_02011154, OsRestoreIrq
; called from 4 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0201122C 18402de9
	sub      sp, sp, #4               ; 02011230 04d04de2
	ldr      r1, [pc, #0x3c]          ; 02011234 3c109fe5
	ldr      r1, [r1]                 ; 02011238 001091e5
	str      r1, [sp]                 ; 0201123C 00108de5
	ldr      r1, [sp]                 ; 02011240 00109de5
	cmp      r0, r1                   ; 02011244 010050e1
	addeq    sp, sp, #4               ; 02011248 04d08d02
	popeq    {r3, r4, pc}             ; 0201124C 1880bd08
	bl       OsDisableIrq             ; 02011250 27d8ffeb
	mov      r4, r0                   ; 02011254 0040a0e1
	mov      r0, #0xe                 ; 02011258 0e00a0e3
	mov      r1, #0x11                ; 0201125C 1110a0e3
	mov      r2, #0                   ; 02011260 0020a0e3
	bl       CacheMpu_02011154        ; 02011264 baffffeb
	mov      r0, r4                   ; 02011268 0400a0e1
	bl       OsRestoreIrq             ; 0201126C 25d8ffeb
	add      sp, sp, #4               ; 02011270 04d08de2
	pop      {r3, r4, pc}             ; 02011274 1880bde8
	.word    0x02FFFC00          ; 02011278


Sub_0201127C::
; Contains a loop
; arm at 0x0201127C, 0x50 bytes
; calls: Ipc_02009E58, BiosWaitbyloop_0200068A
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0201127C f8402de9
	mov      r7, r0                   ; 02011280 0070a0e1
	mov      r6, r1                   ; 02011284 0160a0e1
	mov      r1, r7                   ; 02011288 0710a0e1
	mov      r0, #0xe                 ; 0201128C 0e00a0e3
	mov      r2, #0                   ; 02011290 0020a0e3
	bl       Ipc_02009E58             ; 02011294 efe2ffeb
	cmp      r0, #0                   ; 02011298 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0201129C f880bd08
	mov      r5, #0xe                 ; 020112A0 0e50a0e3
	mov      r4, #0                   ; 020112A4 0040a0e3
.loc_020112A8:
	mov      r0, r6                   ; 020112A8 0600a0e1
	blx      BiosWaitbyloop_0200068A  ; 020112AC f5bcfffb
	mov      r0, r5                   ; 020112B0 0500a0e1
	mov      r1, r7                   ; 020112B4 0710a0e1
	mov      r2, r4                   ; 020112B8 0420a0e1
	bl       Ipc_02009E58             ; 020112BC e5e2ffeb
	cmp      r0, #0                   ; 020112C0 000050e3
	bne      .loc_020112A8            ; 020112C4 f7ffff1a
	pop      {r3, r4, r5, r6, r7, pc} ; 020112C8 f880bde8


Sub_020112CC::
; General logic (not yet identified)
; arm at 0x020112CC, 0x28 bytes
; calls: Sub_020112F4
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020112CC 08402de9
	mov      r2, #0xf00               ; 020112D0 0f2ca0e3
	bl       Sub_020112F4             ; 020112D4 060000eb
	cmp      r0, #0                   ; 020112D8 000050e3
	ldreq    r1, [pc, #0xc]           ; 020112DC 0c109f05
	moveq    r2, #0                   ; 020112E0 0020a003
	ldreq    r1, [r1, #4]             ; 020112E4 04109105
	strheq   r2, [r1, #0x16]          ; 020112E8 b621c101
	pop      {r3, pc}                 ; 020112EC 0880bde8
	.word    0x0215EDCC          ; 020112F0


Sub_020112F4::
; Contains a loop
; arm at 0x020112F4, 0x22C bytes
; calls: OsDisableIrq, OsRestoreIrq, Sub_020065C4, Thunk_02009CE0, Sub_02009E34, DcacheInvalidateRange, Memcpy_020077F8, Sub_02011C0C ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 020112F4 f8472de9
	sub      sp, sp, #4               ; 020112F8 04d04de2
	mov      r8, r0                   ; 020112FC 0080a0e1
	mov      r7, r1                   ; 02011300 0170a0e1
	mov      r5, r2                   ; 02011304 0250a0e1
	bl       OsDisableIrq             ; 02011308 f9d7ffeb
	ldr      sb, [pc, #0x1f8]         ; 0201130C f8919fe5
	mov      r6, r0                   ; 02011310 0060a0e1
	ldrh     r1, [sb]                 ; 02011314 b010d9e1
	cmp      r1, #0                   ; 02011318 000051e3
	beq      .loc_02011330            ; 0201131C 0300000a
	bl       OsRestoreIrq             ; 02011320 f8d7ffeb
	add      sp, sp, #4               ; 02011324 04d08de2
	mov      r0, #3                   ; 02011328 0300a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0201132C f887bde8
.loc_02011330:
	cmp      r8, #0                   ; 02011330 000058e3
	bne      .loc_02011348            ; 02011334 0300001a
	bl       OsRestoreIrq             ; 02011338 f2d7ffeb
	add      sp, sp, #4               ; 0201133C 04d08de2
	mov      r0, #6                   ; 02011340 0600a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02011344 f887bde8
.loc_02011348:
	mov      r0, r8                   ; 02011348 0800a0e1
	bl       Sub_020065C4             ; 0201134C 9cd4ffeb
	cmp      r0, #0                   ; 02011350 000050e3
	beq      .loc_0201136C            ; 02011354 0400000a
	mov      r0, r6                   ; 02011358 0600a0e1
	bl       OsRestoreIrq             ; 0201135C e9d7ffeb
	add      sp, sp, #4               ; 02011360 04d08de2
	mov      r0, #6                   ; 02011364 0600a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02011368 f887bde8
.loc_0201136C:
	cmp      r7, #3                   ; 0201136C 030057e3
	bls      .loc_02011388            ; 02011370 0400009a
	mov      r0, r6                   ; 02011374 0600a0e1
	bl       OsRestoreIrq             ; 02011378 e2d7ffeb
	add      sp, sp, #4               ; 0201137C 04d08de2
	mov      r0, #6                   ; 02011380 0600a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02011384 f887bde8
.loc_02011388:
	tst      r8, #0x1f                ; 02011388 1f0018e3
	beq      .loc_020113A4            ; 0201138C 0400000a
	mov      r0, r6                   ; 02011390 0600a0e1
	bl       OsRestoreIrq             ; 02011394 dbd7ffeb
	add      sp, sp, #4               ; 02011398 04d08de2
	mov      r0, #6                   ; 0201139C 0600a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020113A0 f887bde8
.loc_020113A4:
	bl       Thunk_02009CE0           ; 020113A4 4de2ffeb
	mov      sl, #1                   ; 020113A8 01a0a0e3
	mov      r1, sl                   ; 020113AC 0a10a0e1
	mov      r0, #0xa                 ; 020113B0 0a00a0e3
	bl       Sub_02009E34             ; 020113B4 9ee2ffeb
	cmp      r0, #0                   ; 020113B8 000050e3
	bne      .loc_020113D4            ; 020113BC 0400001a
	mov      r0, r6                   ; 020113C0 0600a0e1
	bl       OsRestoreIrq             ; 020113C4 cfd7ffeb
	add      sp, sp, #4               ; 020113C8 04d08de2
	mov      r0, #4                   ; 020113CC 0400a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 020113D0 f887bde8
.loc_020113D4:
	mov      r0, r8                   ; 020113D4 0800a0e1
	mov      r1, r5                   ; 020113D8 0510a0e1
	bl       DcacheInvalidateRange    ; 020113DC 4ed3ffeb
	mov      r4, #0                   ; 020113E0 0040a0e3
	mov      r0, r7                   ; 020113E4 0700a0e1
	mov      r1, r8                   ; 020113E8 0810a0e1
	mov      r2, r4                   ; 020113EC 0420a0e1
	str      sl, [sp]                 ; 020113F0 00a08de5
	mov      r3, r5                   ; 020113F4 0530a0e1
	bl       Memcpy_020077F8          ; 020113F8 fed8ffeb
	str      r8, [sb, #4]             ; 020113FC 048089e5
	add      r0, r8, #0x200           ; 02011400 020c88e2
	str      r0, [r8]                 ; 02011404 000088e5
	ldr      r1, [sb, #4]             ; 02011408 041099e5
	ldr      r0, [r1]                 ; 0201140C 000091e5
	add      r0, r0, #0x300           ; 02011410 030c80e2
	str      r0, [r1, #4]             ; 02011414 040081e5
	ldr      r1, [sb, #4]             ; 02011418 041099e5
	ldr      r0, [r1, #4]             ; 0201141C 040091e5
	add      r0, r0, #0x800           ; 02011420 020b80e2
	str      r0, [r1, #0xc]           ; 02011424 0c0081e5
	ldr      r1, [sb, #4]             ; 02011428 041099e5
	ldr      r0, [r1, #0xc]           ; 0201142C 0c0091e5
	add      r0, r0, #0x100           ; 02011430 010c80e2
	str      r0, [r1, #0x10]          ; 02011434 100081e5
	bl       Sub_02011C0C             ; 02011438 f30100eb
	ldr      r0, [sb, #4]             ; 0201143C 040099e5
	mov      r1, r4                   ; 02011440 0410a0e1
	strh     r7, [r0, #0x14]          ; 02011444 b471c0e1
	ldr      r0, [sb, #4]             ; 02011448 040099e5
	str      r4, [r0, #0x14c]         ; 0201144C 4c4180e5
	ldr      r0, [sb, #4]             ; 02011450 040099e5
	add      r0, r0, #0x100           ; 02011454 010c80e2
	strh     r4, [r0, #0x50]          ; 02011458 b045c0e1
	b        .loc_0201147C            ; 0201145C 060000ea
.loc_02011460:
	ldr      r0, [sb, #4]             ; 02011460 040099e5
	add      r0, r0, r4, lsl #2       ; 02011464 040180e0
	str      r1, [r0, #0xcc]          ; 02011468 cc1080e5
	ldr      r0, [sb, #4]             ; 0201146C 040099e5
	add      r0, r0, r4, lsl #2       ; 02011470 040180e0
	str      r1, [r0, #0x10c]         ; 02011474 0c1180e5
	add      r4, r4, #1               ; 02011478 014084e2
.loc_0201147C:
	cmp      r4, #0x10                ; 0201147C 100054e3
	blt      .loc_02011460            ; 02011480 f6ffffba
	ldr      r5, [pc, #0x84]          ; 02011484 84509fe5
	ldr      r1, [pc, #0x84]          ; 02011488 84109fe5
	mov      r0, r5                   ; 0201148C 0500a0e1
	mov      r2, #0xa                 ; 02011490 0a20a0e3
	bl       Sub_02005BF8             ; 02011494 d7d1ffeb
	mov      r7, #0                   ; 02011498 0070a0e3
	mov      r4, #0x8000              ; 0201149C 0249a0e3
	ldr      sl, [pc, #0x70]          ; 020114A0 70a09fe5
	mov      sb, #2                   ; 020114A4 0290a0e3
	mov      r8, #1                   ; 020114A8 0180a0e3
	b        .loc_020114D8            ; 020114AC 090000ea
.loc_020114B0:
	lsl      r2, r7, #8               ; 020114B0 0724a0e1
	mov      r1, sb                   ; 020114B4 0910a0e1
	add      r0, sl, r7, lsl #8       ; 020114B8 07048ae0
	strh     r4, [sl, r2]             ; 020114BC b2408ae1
	bl       CacheMpu_02006138        ; 020114C0 1cd3ffeb
	mov      r0, r5                   ; 020114C4 0500a0e1
	mov      r2, r8                   ; 020114C8 0820a0e1
	add      r1, sl, r7, lsl #8       ; 020114CC 07148ae0
	bl       Sub_02005C20             ; 020114D0 d2d1ffeb
	add      r7, r7, #1               ; 020114D4 017087e2
.loc_020114D8:
	cmp      r7, #0xa                 ; 020114D8 0a0057e3
	blt      .loc_020114B0            ; 020114DC f3ffffba
	; func pointer
	ldr      r1, [pc, #0x34]          ; 020114E0 34109fe5
	mov      r0, #0xa                 ; 020114E4 0a00a0e3
	bl       Sub_02009DE8             ; 020114E8 3ee2ffeb
	ldr      r1, [pc, #0x18]          ; 020114EC 18109fe5
	mov      r2, #1                   ; 020114F0 0120a0e3
	mov      r0, r6                   ; 020114F4 0600a0e1
	strh     r2, [r1]                 ; 020114F8 b020c1e1
	bl       OsRestoreIrq             ; 020114FC 81d7ffeb
	mov      r0, #0                   ; 02011500 0000a0e3
	add      sp, sp, #4               ; 02011504 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02011508 f887bde8
	.word    0x0215EDCC          ; 0201150C
	.word    0x0215EDE4          ; 02011510
	.word    0x0215EE04          ; 02011514
	.word    0x0215EE80          ; 02011518
	; func pointer -> Sub_02011824
	.word    0x02011824          ; 0201151C


Sub_02011520::
; General logic (not yet identified)
; arm at 0x02011520, 0x70 bytes
; calls: OsDisableIrq, Sub_02011734, OsRestoreIrq, CacheMpu_02011794, Sub_02011C0C, Sub_02009DE8
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02011520 38402de9
	bl       OsDisableIrq             ; 02011524 72d7ffeb
	mov      r5, r0                   ; 02011528 0050a0e1
	bl       Sub_02011734             ; 0201152C 800000eb
	cmp      r0, #0                   ; 02011530 000050e3
	beq      .loc_02011548            ; 02011534 0300000a
	mov      r0, r5                   ; 02011538 0500a0e1
	bl       OsRestoreIrq             ; 0201153C 71d7ffeb
	mov      r0, #3                   ; 02011540 0300a0e3
	pop      {r3, r4, r5, pc}         ; 02011544 3880bde8
.loc_02011548:
	mov      r4, #0                   ; 02011548 0040a0e3
	mov      r1, r4                   ; 0201154C 0410a0e1
	mov      r0, #1                   ; 02011550 0100a0e3
	bl       CacheMpu_02011794        ; 02011554 8e0000eb
	cmp      r0, #0                   ; 02011558 000050e3
	popne    {r3, r4, r5, pc}         ; 0201155C 3880bd18
	bl       Sub_02011C0C             ; 02011560 a90100eb
	mov      r1, r4                   ; 02011564 0410a0e1
	mov      r0, #0xa                 ; 02011568 0a00a0e3
	bl       Sub_02009DE8             ; 0201156C 1de2ffeb
	ldr      r1, [pc, #0x14]          ; 02011570 14109fe5
	mov      r0, r5                   ; 02011574 0500a0e1
	str      r4, [r1, #4]             ; 02011578 044081e5
	strh     r4, [r1]                 ; 0201157C b040c1e1
	bl       OsRestoreIrq             ; 02011580 60d7ffeb
	mov      r0, r4                   ; 02011584 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02011588 3880bde8
	.word    0x0215EDCC          ; 0201158C


Sub_02011590::
; Leaf function (calls nothing)
; arm at 0x02011590, 0x18 bytes
; called from 26 known site(s)
	.arm
	ldr      r2, [pc, #0xc]           ; 02011590 0c209fe5
	ldr      r2, [r2, #4]             ; 02011594 042092e5
	add      r0, r2, r0, lsl #2       ; 02011598 000182e0
	str      r1, [r0, #0x18]          ; 0201159C 181080e5
	bx       lr                       ; 020115A0 1eff2fe1
	.word    0x0215EDCC          ; 020115A4


CacheMpu_020115A8::
; General logic (not yet identified)
; arm at 0x020115A8, 0x60 bytes, class: cache_mpu
; calls: Sub_02005CB4, DcacheInvalidateRange, Sub_02005D54
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020115A8 38402de9
	ldr      r5, [pc, #0x50]          ; 020115AC 50509fe5
	mov      r4, #0                   ; 020115B0 0040a0e3
	add      r1, sp, #0               ; 020115B4 00108de2
	mov      r0, r5                   ; 020115B8 0500a0e1
	mov      r2, r4                   ; 020115BC 0420a0e1
	bl       Sub_02005CB4             ; 020115C0 bbd1ffeb
	cmp      r0, #0                   ; 020115C4 000050e3
	moveq    r0, r4                   ; 020115C8 0400a001
	popeq    {r3, r4, r5, pc}         ; 020115CC 3880bd08
	ldr      r0, [sp]                 ; 020115D0 00009de5
	mov      r1, #2                   ; 020115D4 0210a0e3
	bl       DcacheInvalidateRange    ; 020115D8 cfd2ffeb
	ldr      r1, [sp]                 ; 020115DC 00109de5
	ldrh     r0, [r1]                 ; 020115E0 b000d1e1
	tst      r0, #0x8000              ; 020115E4 020910e3
	movne    r0, r1                   ; 020115E8 0100a011
	popne    {r3, r4, r5, pc}         ; 020115EC 3880bd18
	mov      r0, r5                   ; 020115F0 0500a0e1
	mov      r2, #1                   ; 020115F4 0120a0e3
	bl       Sub_02005D54             ; 020115F8 d5d1ffeb
	mov      r0, r4                   ; 020115FC 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02011600 3880bde8
	.word    0x0215EDE4          ; 02011604


Sub_02011608::
; General logic (not yet identified)
; arm at 0x02011608, 0x4 bytes
; called from 23 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02011608 0f002de9


Sub_0201160C::
; Contains a loop
; arm at 0x0201160C, 0xA8 bytes
; calls: CacheMpu_020115A8, CacheMpu_02006138, Ipc_02009E58, Sub_02005C20
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0201160C 38402de9
	mov      r5, r0                   ; 02011610 0050a0e1
	bl       CacheMpu_020115A8        ; 02011614 e3ffffeb
	movs     r4, r0                   ; 02011618 0040b0e1
	moveq    r0, #8                   ; 0201161C 0800a003
	popeq    {r3, r4, r5, lr}         ; 02011620 3840bd08
	addeq    sp, sp, #0x10            ; 02011624 10d08d02
	bxeq     lr                       ; 02011628 1eff2f01
	strh     r5, [r4]                 ; 0201162C b050c4e1
	ldrh     r5, [sp, #0x14]          ; 02011630 b451dde1
	add      r0, sp, #0x14            ; 02011634 14008de2
	bic      r0, r0, #3               ; 02011638 0300c0e3
	mov      r3, #0                   ; 0201163C 0030a0e3
	cmp      r5, #0                   ; 02011640 000055e3
	add      r2, r0, #4               ; 02011644 042080e2
	ble      .loc_02011668            ; 02011648 060000da
.loc_0201164C:
	add      r2, r2, #4               ; 0201164C 042082e2
	ldr      r1, [r2, #-4]            ; 02011650 041012e5
	add      r0, r4, r3, lsl #2       ; 02011654 030184e0
	add      r3, r3, #1               ; 02011658 013083e2
	str      r1, [r0, #4]             ; 0201165C 041080e5
	cmp      r3, r5                   ; 02011660 050053e1
	blt      .loc_0201164C            ; 02011664 f8ffffba
.loc_02011668:
	mov      r0, r4                   ; 02011668 0400a0e1
	mov      r1, #0x100               ; 0201166C 011ca0e3
	bl       CacheMpu_02006138        ; 02011670 b0d2ffeb
	mov      r1, r4                   ; 02011674 0410a0e1
	mov      r0, #0xa                 ; 02011678 0a00a0e3
	mov      r2, #0                   ; 0201167C 0020a0e3
	bl       Ipc_02009E58             ; 02011680 f4e1ffeb
	mov      r5, r0                   ; 02011684 0050a0e1
	ldr      r0, [pc, #0x20]          ; 02011688 20009fe5
	mov      r1, r4                   ; 0201168C 0410a0e1
	mov      r2, #1                   ; 02011690 0120a0e3
	bl       Sub_02005C20             ; 02011694 61d1ffeb
	mov      r0, #8                   ; 02011698 0800a0e3
	cmp      r5, #0                   ; 0201169C 000055e3
	movge    r0, #2                   ; 020116A0 0200a0a3
	pop      {r3, r4, r5, lr}         ; 020116A4 3840bde8
	add      sp, sp, #0x10            ; 020116A8 10d08de2
	bx       lr                       ; 020116AC 1eff2fe1
	.word    0x0215EDE4          ; 020116B0


Sub_020116B4::
; General logic (not yet identified)
; arm at 0x020116B4, 0x70 bytes
; calls: CacheMpu_020115A8, MiCpuCopy8, CacheMpu_02006138, Ipc_02009E58, Sub_02005C20
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020116B4 70402de9
	mov      r6, r0                   ; 020116B8 0060a0e1
	mov      r4, r1                   ; 020116BC 0140a0e1
	bl       CacheMpu_020115A8        ; 020116C0 b8ffffeb
	movs     r5, r0                   ; 020116C4 0050b0e1
	moveq    r0, #8                   ; 020116C8 0800a003
	popeq    {r4, r5, r6, pc}         ; 020116CC 7080bd08
	mov      r0, r6                   ; 020116D0 0600a0e1
	mov      r1, r5                   ; 020116D4 0510a0e1
	mov      r2, r4                   ; 020116D8 0420a0e1
	bl       MiCpuCopy8               ; 020116DC 87daffeb
	mov      r0, r5                   ; 020116E0 0500a0e1
	mov      r1, r4                   ; 020116E4 0410a0e1
	bl       CacheMpu_02006138        ; 020116E8 92d2ffeb
	mov      r1, r5                   ; 020116EC 0510a0e1
	mov      r0, #0xa                 ; 020116F0 0a00a0e3
	mov      r2, #0                   ; 020116F4 0020a0e3
	bl       Ipc_02009E58             ; 020116F8 d6e1ffeb
	mov      r4, r0                   ; 020116FC 0040a0e1
	ldr      r0, [pc, #0x18]          ; 02011700 18009fe5
	mov      r1, r5                   ; 02011704 0510a0e1
	mov      r2, #1                   ; 02011708 0120a0e3
	bl       Sub_02005C20             ; 0201170C 43d1ffeb
	mov      r0, #8                   ; 02011710 0800a0e3
	cmp      r4, #0                   ; 02011714 000054e3
	movge    r0, #2                   ; 02011718 0200a0a3
	pop      {r4, r5, r6, pc}         ; 0201171C 7080bde8
	.word    0x0215EDE4          ; 02011720


Thunk_02011724::
; Thunk/veneer: forwards control to another routine
; arm at 0x02011724, 0x10 bytes
; called from 20 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02011724 04009fe5
	ldr      r0, [r0, #4]             ; 02011728 040090e5
	bx       lr                       ; 0201172C 1eff2fe1
	.word    0x0215EDCC          ; 02011730


Sub_02011734::
; Leaf function (calls nothing)
; arm at 0x02011734, 0x1C bytes
; called from 10 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02011734 10009fe5
	ldrh     r0, [r0]                 ; 02011738 b000d0e1
	cmp      r0, #0                   ; 0201173C 000050e3
	movne    r0, #0                   ; 02011740 0000a013
	moveq    r0, #3                   ; 02011744 0300a003
	bx       lr                       ; 02011748 1eff2fe1
	.word    0x0215EDCC          ; 0201174C


CacheMpu_02011750::
; General logic (not yet identified)
; arm at 0x02011750, 0x44 bytes, class: cache_mpu
; calls: Sub_02011734, DcacheInvalidateRange
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 02011750 10402de9
	bl       Sub_02011734             ; 02011754 f6ffffeb
	cmp      r0, #0                   ; 02011758 000050e3
	popne    {r4, pc}                 ; 0201175C 1080bd18
	ldr      r4, [pc, #0x28]          ; 02011760 28409fe5
	mov      r1, #2                   ; 02011764 0210a0e3
	ldr      r0, [r4, #4]             ; 02011768 040094e5
	ldr      r0, [r0, #4]             ; 0201176C 040090e5
	bl       DcacheInvalidateRange    ; 02011770 69d2ffeb
	ldr      r0, [r4, #4]             ; 02011774 040094e5
	ldr      r0, [r0, #4]             ; 02011778 040090e5
	ldrh     r0, [r0]                 ; 0201177C b000d0e1
	cmp      r0, #1                   ; 02011780 010050e3
	movls    r0, #3                   ; 02011784 0300a093
	movhi    r0, #0                   ; 02011788 0000a083
	pop      {r4, pc}                 ; 0201178C 1080bde8
	.word    0x0215EDCC          ; 02011790


CacheMpu_02011794::
; General logic (not yet identified)
; arm at 0x02011794, 0x4 bytes, class: cache_mpu
; called from 26 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02011794 0f002de9


CacheMpu_02011798::
; Contains a loop
; arm at 0x02011798, 0x8C bytes, class: cache_mpu
; calls: Sub_02011734, DcacheInvalidateRange
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02011798 10402de9
	bl       Sub_02011734             ; 0201179C e4ffffeb
	cmp      r0, #0                   ; 020117A0 000050e3
	popne    {r4, lr}                 ; 020117A4 1040bd18
	addne    sp, sp, #0x10            ; 020117A8 10d08d12
	bxne     lr                       ; 020117AC 1eff2f11
	ldr      r4, [pc, #0x68]          ; 020117B0 68409fe5
	mov      r1, #2                   ; 020117B4 0210a0e3
	ldr      r0, [r4, #4]             ; 020117B8 040094e5
	ldr      r0, [r0, #4]             ; 020117BC 040090e5
	bl       DcacheInvalidateRange    ; 020117C0 55d2ffeb
	ldr      r1, [r4, #4]             ; 020117C4 041094e5
	add      r0, sp, #8               ; 020117C8 08008de2
	ldr      r1, [r1, #4]             ; 020117CC 041091e5
	ldr      r3, [sp, #8]             ; 020117D0 08309de5
	bic      r0, r0, #3               ; 020117D4 0300c0e3
	add      r4, r0, #4               ; 020117D8 044080e2
	cmp      r3, #0                   ; 020117DC 000053e3
	ldrh     ip, [r1]                 ; 020117E0 b0c0d1e1
	mov      r0, #3                   ; 020117E4 0300a0e3
	popeq    {r4, lr}                 ; 020117E8 1040bd08
	addeq    sp, sp, #0x10            ; 020117EC 10d08d02
	bxeq     lr                       ; 020117F0 1eff2f01
	mov      r1, #0                   ; 020117F4 0010a0e3
.loc_020117F8:
	add      r4, r4, #4               ; 020117F8 044084e2
	ldr      r2, [r4, #-4]            ; 020117FC 042014e5
	cmp      r2, ip                   ; 02011800 0c0052e1
	moveq    r0, r1                   ; 02011804 0100a001
	subs     r3, r3, #1               ; 02011808 013053e2
	str      r3, [sp, #8]             ; 0201180C 08308de5
	bne      .loc_020117F8            ; 02011810 f8ffff1a
	pop      {r4, lr}                 ; 02011814 1040bde8
	add      sp, sp, #0x10            ; 02011818 10d08de2
	bx       lr                       ; 0201181C 1eff2fe1
	.word    0x0215EDCC          ; 02011820


Sub_02011824::
; Contains a loop
; arm at 0x02011824, 0x3E8 bytes
; calls: DcacheInvalidateRange, CacheMpu_020076A4, Thunk_02011CE8, Sub_02011520, MiCpuFill8, MiCpuCopy8, Memcpy_02007EA8, Memset_02007E90 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02011824 f84f2de9
	sub      sp, sp, #8               ; 02011828 08d04de2
	ldr      r0, [pc, #0x3c4]         ; 0201182C c4039fe5
	cmp      r2, #0                   ; 02011830 000052e3
	ldr      r4, [r0, #4]             ; 02011834 044090e5
	mov      sl, r1                   ; 02011838 01a0a0e1
	addne    sp, sp, #8               ; 0201183C 08d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02011840 f88fbd18
	ldr      r0, [r4, #0x10]          ; 02011844 100094e5
	mov      r1, #0x100               ; 02011848 011ca0e3
	bl       DcacheInvalidateRange    ; 0201184C 32d2ffeb
	ldrh     r0, [r4, #0x16]          ; 02011850 b601d4e1
	cmp      r0, #0                   ; 02011854 000050e3
	bne      .loc_02011868            ; 02011858 0200001a
	ldr      r0, [r4, #4]             ; 0201185C 040094e5
	mov      r1, #0x800               ; 02011860 021ba0e3
	bl       DcacheInvalidateRange    ; 02011864 2cd2ffeb
.loc_02011868:
	ldr      r0, [r4, #0x10]          ; 02011868 100094e5
	cmp      sl, r0                   ; 0201186C 00005ae1
	beq      .loc_02011880            ; 02011870 0200000a
	mov      r0, sl                   ; 02011874 0a00a0e1
	mov      r1, #0x100               ; 02011878 011ca0e3
	bl       DcacheInvalidateRange    ; 0201187C 26d2ffeb
.loc_02011880:
	ldrh     r0, [sl]                 ; 02011880 b000dae1
	cmp      r0, #0x2c                ; 02011884 2c0050e3
	blo      .loc_0201192C            ; 02011888 2700003a
	cmp      r0, #0x80                ; 0201188C 800050e3
	bne      .loc_020118BC            ; 02011890 0900001a
	ldrh     r0, [sl, #2]             ; 02011894 b200dae1
	cmp      r0, #0x13                ; 02011898 130050e3
	bne      .loc_020118A4            ; 0201189C 0000001a
	bl       CacheMpu_020076A4        ; 020118A0 7fd7ffeb
.loc_020118A4:
	ldr      r1, [r4, #0xc8]          ; 020118A4 c81094e5
	cmp      r1, #0                   ; 020118A8 000051e3
	beq      .loc_02011BB4            ; 020118AC c000000a
.loc_020118B0:
	mov      r0, sl                   ; 020118B0 0a00a0e1
.loc_020118B4:
	blx      r1                       ; 020118B4 31ff2fe1
	b        .loc_02011BB4            ; 020118B8 bd0000ea
.loc_020118BC:
	cmp      r0, #0x82                ; 020118BC 820050e3
	bne      .loc_0201190C            ; 020118C0 1100001a
	ldrh     r0, [sl, #6]             ; 020118C4 b600dae1
	add      r1, r4, r0, lsl #2       ; 020118C8 001184e0
	ldr      r0, [r1, #0xcc]          ; 020118CC cc0091e5
	cmp      r0, #0                   ; 020118D0 000050e3
	beq      .loc_02011BB4            ; 020118D4 b600000a
	ldr      r0, [r1, #0x10c]         ; 020118D8 0c0191e5
	str      r0, [sl, #0x1c]          ; 020118DC 1c008ae5
	ldr      r0, [r4, #0x14c]         ; 020118E0 4c0194e5
	strh     r0, [sl, #0x22]          ; 020118E4 b202cae1
	ldr      r1, [r4, #4]             ; 020118E8 041094e5
	ldr      r0, [sl, #8]             ; 020118EC 08009ae5
	ldrh     r1, [r1, #0x72]          ; 020118F0 b217d1e1
	bl       DcacheInvalidateRange    ; 020118F4 08d2ffeb
	ldrh     r1, [sl, #6]             ; 020118F8 b610dae1
	mov      r0, sl                   ; 020118FC 0a00a0e1
	add      r1, r4, r1, lsl #2       ; 02011900 011184e0
	ldr      r1, [r1, #0xcc]          ; 02011904 cc1091e5
	b        .loc_020118B4            ; 02011908 e9ffffea
.loc_0201190C:
	cmp      r0, #0x81                ; 0201190C 810050e3
	bne      .loc_02011BB4            ; 02011910 a700001a
	mov      r0, #0xf                 ; 02011914 0f00a0e3
	strh     r0, [sl]                 ; 02011918 b000cae1
	ldr      r1, [sl, #0x1c]          ; 0201191C 1c109ae5
	cmp      r1, #0                   ; 02011920 000051e3
	beq      .loc_02011BB4            ; 02011924 a200000a
	b        .loc_020118B0            ; 02011928 e0ffffea
.loc_0201192C:
	cmp      r0, #0xe                 ; 0201192C 0e0050e3
	bne      .loc_0201196C            ; 02011930 0d00001a
	ldrh     r0, [sl, #4]             ; 02011934 b400dae1
	add      r0, r0, #0xf5            ; 02011938 f50080e2
	add      r0, r0, #0xff00          ; 0201193C ff0c80e2
	lsl      r0, r0, #0x10            ; 02011940 0008a0e1
	lsr      r0, r0, #0x10            ; 02011944 2008a0e1
	cmp      r0, #1                   ; 02011948 010050e3
	bhi      .loc_0201196C            ; 0201194C 0600008a
	ldrh     r0, [sl, #2]             ; 02011950 b200dae1
	cmp      r0, #0                   ; 02011954 000050e3
	bne      .loc_0201196C            ; 02011958 0300001a
	ldr      r1, [r4, #4]             ; 0201195C 041094e5
	ldr      r0, [sl, #8]             ; 02011960 08009ae5
	ldrh     r1, [r1, #0x72]          ; 02011964 b217d1e1
	bl       DcacheInvalidateRange    ; 02011968 ebd1ffeb
.loc_0201196C:
	ldrh     r1, [sl]                 ; 0201196C b010dae1
	cmp      r1, #4                   ; 02011970 040051e3
	cmpne    r1, #2                   ; 02011974 02005113
	bne      .loc_02011988            ; 02011978 0200001a
	ldrh     r0, [sl, #2]             ; 0201197C b200dae1
	cmp      r0, #0                   ; 02011980 000050e3
	beq      .loc_020119A4            ; 02011984 0600000a
.loc_02011988:
	cmp      r1, #3                   ; 02011988 030051e3
	beq      .loc_02011998            ; 0201198C 0100000a
	cmp      r1, #0                   ; 02011990 000051e3
	bne      .loc_020119A8            ; 02011994 0300001a
.loc_02011998:
	ldrh     r0, [sl, #2]             ; 02011998 b200dae1
	cmp      r0, #0                   ; 0201199C 000050e3
	beq      .loc_020119A8            ; 020119A0 0000000a
.loc_020119A4:
	bl       Thunk_02011CE8           ; 020119A4 cf0000eb
.loc_020119A8:
	ldrh     r1, [sl]                 ; 020119A8 b010dae1
	cmp      r1, #2                   ; 020119AC 020051e3
	ldrheq   r0, [sl, #2]             ; 020119B0 b200da01
	cmpeq    r0, #0                   ; 020119B4 00005003
	add      r0, r4, r1, lsl #2       ; 020119B8 010184e0
	bne      .loc_020119E4            ; 020119BC 0800001a
	ldr      r4, [r0, #0x18]          ; 020119C0 184090e5
	bl       Sub_02011520             ; 020119C4 d5feffeb
	cmp      r4, #0                   ; 020119C8 000054e3
	addeq    sp, sp, #8               ; 020119CC 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020119D0 f88fbd08
	mov      r0, sl                   ; 020119D4 0a00a0e1
	blx      r4                       ; 020119D8 34ff2fe1
	add      sp, sp, #8               ; 020119DC 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020119E0 f88fbde8
.loc_020119E4:
	ldr      r1, [r0, #0x18]          ; 020119E4 181090e5
	cmp      r1, #0                   ; 020119E8 000051e3
	beq      .loc_02011A0C            ; 020119EC 0600000a
	mov      r0, sl                   ; 020119F0 0a00a0e1
	blx      r1                       ; 020119F4 31ff2fe1
	ldr      r0, [pc, #0x1f8]         ; 020119F8 f8019fe5
	ldrh     r0, [r0]                 ; 020119FC b000d0e1
	cmp      r0, #0                   ; 02011A00 000050e3
	addeq    sp, sp, #8               ; 02011A04 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02011A08 f88fbd08
.loc_02011A0C:
	ldrh     r0, [sl]                 ; 02011A0C b000dae1
	cmp      r0, #8                   ; 02011A10 080050e3
	beq      .loc_02011A20            ; 02011A14 0100000a
	cmp      r0, #0xc                 ; 02011A18 0c0050e3
	bne      .loc_02011BB4            ; 02011A1C 6400001a
.loc_02011A20:
	cmp      r0, #8                   ; 02011A20 080050e3
	bne      .loc_02011A54            ; 02011A24 0a00001a
	add      r0, sl, #0xa             ; 02011A28 0a008ae2
	str      r0, [sp]                 ; 02011A2C 00008de5
	ldrh     r5, [sl, #8]             ; 02011A30 b850dae1
	ldrh     r6, [sl, #0x10]          ; 02011A34 b061dae1
	ldrh     r0, [sl, #0x12]          ; 02011A38 b201dae1
	add      fp, sl, #0x14            ; 02011A3C 14b08ae2
	mov      r7, #0                   ; 02011A40 0070a0e3
	str      r0, [sp, #4]             ; 02011A44 04008de5
	ldrh     r8, [sl, #0x2c]          ; 02011A48 bc82dae1
	ldrh     sb, [sl, #0x2e]          ; 02011A4C be92dae1
	b        .loc_02011A84            ; 02011A50 0b0000ea
.loc_02011A54:
	cmp      r0, #0xc                 ; 02011A54 0c0050e3
	bne      .loc_02011A84            ; 02011A58 0900001a
	ldrh     r5, [sl, #8]             ; 02011A5C b850dae1
	ldrh     r7, [sl, #0xa]           ; 02011A60 ba70dae1
	ldrh     r0, [sl, #0xc]           ; 02011A64 bc00dae1
	mov      r6, #0                   ; 02011A68 0060a0e3
	mov      fp, r6                   ; 02011A6C 06b0a0e1
	str      r0, [sp, #4]             ; 02011A70 04008de5
	add      r0, sl, #0x10            ; 02011A74 10008ae2
	ldrh     r8, [sl, #0x16]          ; 02011A78 b681dae1
	ldrh     sb, [sl, #0x18]          ; 02011A7C b891dae1
	str      r0, [sp]                 ; 02011A80 00008de5
.loc_02011A84:
	cmp      r5, #7                   ; 02011A84 070055e3
	cmpne    r5, #9                   ; 02011A88 09005513
	beq      .loc_02011A98            ; 02011A8C 0100000a
	cmp      r5, #0x1a                ; 02011A90 1a0055e3
	bne      .loc_02011BB4            ; 02011A94 4600001a
.loc_02011A98:
	cmp      r5, #7                   ; 02011A98 070055e3
	ldreq    r1, [r4, #0x14c]         ; 02011A9C 4c119405
	mov      r0, #1                   ; 02011AA0 0100a0e3
	orreq    r0, r1, r0, lsl r6       ; 02011AA4 10068101
	mvnne    r0, r0, lsl r6           ; 02011AA8 1006e011
	ldrne    r1, [r4, #0x14c]         ; 02011AAC 4c119415
	mov      r2, #0x44                ; 02011AB0 4420a0e3
	andne    r0, r1, r0               ; 02011AB4 00000110
	str      r0, [r4, #0x14c]         ; 02011AB8 4c0184e5
	add      r1, r4, #0x100           ; 02011ABC 011c84e2
	strh     r7, [r1, #0x50]          ; 02011AC0 b075c1e1
	ldr      r0, [pc, #0x130]         ; 02011AC4 30019fe5
	mov      r1, #0                   ; 02011AC8 0010a0e3
	bl       MiCpuFill8               ; 02011ACC 2dd9ffeb
	ldr      r1, [pc, #0x124]         ; 02011AD0 24119fe5
	mov      r2, #0x82                ; 02011AD4 8220a0e3
	strh     r2, [r1]                 ; 02011AD8 b020c1e1
	mov      r2, #0                   ; 02011ADC 0020a0e3
	strh     r2, [r1, #2]             ; 02011AE0 b220c1e1
	strh     r5, [r1, #4]             ; 02011AE4 b450c1e1
	str      r2, [r1, #8]             ; 02011AE8 082081e5
	str      r2, [r1, #0xc]           ; 02011AEC 0c2081e5
	strh     r2, [r1, #0x10]          ; 02011AF0 b021c1e1
	strh     r6, [r1, #0x12]          ; 02011AF4 b261c1e1
	strh     r7, [r1, #0x20]          ; 02011AF8 b072c1e1
	ldr      r3, [r4, #0x14c]         ; 02011AFC 4c3194e5
	ldr      r2, [pc, #0xf8]          ; 02011B00 f8209fe5
	strh     r3, [r1, #0x22]          ; 02011B04 b232c1e1
	strh     r2, [r1, #0x1a]          ; 02011B08 ba21c1e1
	ldr      r3, [sp, #4]             ; 02011B0C 04309de5
	ldr      r2, [pc, #0xe4]          ; 02011B10 e4209fe5
	ldr      r0, [sp]                 ; 02011B14 00009de5
	strh     r3, [r2, #0x3c]          ; 02011B18 bc33c2e1
	ldr      r1, [pc, #0xe0]          ; 02011B1C e0109fe5
	mov      r2, #6                   ; 02011B20 0620a0e3
	bl       MiCpuCopy8               ; 02011B24 75d9ffeb
	cmp      fp, #0                   ; 02011B28 00005be3
	mov      r2, #0x18                ; 02011B2C 1820a0e3
	beq      .loc_02011B44            ; 02011B30 0300000a
	ldr      r1, [pc, #0xcc]          ; 02011B34 cc109fe5
	mov      r0, fp                   ; 02011B38 0b00a0e1
	bl       Memcpy_02007EA8          ; 02011B3C d9d8ffeb
	b        .loc_02011B50            ; 02011B40 020000ea
.loc_02011B44:
	ldr      r1, [pc, #0xbc]          ; 02011B44 bc109fe5
	mov      r0, #0                   ; 02011B48 0000a0e3
	bl       Memset_02007E90          ; 02011B4C cfd8ffeb
.loc_02011B50:
	mov      r1, r8                   ; 02011B50 0810a0e1
	cmp      r7, #0                   ; 02011B54 000057e3
	movne    r1, sb                   ; 02011B58 0910a011
	ldr      r0, [pc, #0x98]          ; 02011B5C 98009fe5
	cmp      r7, #0                   ; 02011B60 000057e3
	ldr      r5, [pc, #0x90]          ; 02011B64 90509fe5
	strh     r1, [r0, #0x40]          ; 02011B68 b014c0e1
	movne    sb, r8                   ; 02011B6C 0890a011
	mov      r6, #0                   ; 02011B70 0060a0e3
	strh     sb, [r5, #0x42]          ; 02011B74 b294c5e1
.loc_02011B78:
	strh     r6, [r5, #6]             ; 02011B78 b660c5e1
	add      r2, r4, r6, lsl #2       ; 02011B7C 062184e0
	ldr      r0, [r2, #0xcc]          ; 02011B80 cc0092e5
	cmp      r0, #0                   ; 02011B84 000050e3
	beq      .loc_02011BA0            ; 02011B88 0400000a
	ldr      r1, [r2, #0x10c]         ; 02011B8C 0c1192e5
	mov      r0, r5                   ; 02011B90 0500a0e1
	str      r1, [r5, #0x1c]          ; 02011B94 1c1085e5
	ldr      r1, [r2, #0xcc]          ; 02011B98 cc1092e5
	blx      r1                       ; 02011B9C 31ff2fe1
.loc_02011BA0:
	add      r0, r6, #1               ; 02011BA0 010086e2
	lsl      r0, r0, #0x10            ; 02011BA4 0008a0e1
	lsr      r6, r0, #0x10            ; 02011BA8 2068a0e1
	cmp      r6, #0x10                ; 02011BAC 100056e3
	blo      .loc_02011B78            ; 02011BB0 f0ffff3a
.loc_02011BB4:
	mov      r5, #0x100               ; 02011BB4 015ca0e3
	ldr      r0, [r4, #0x10]          ; 02011BB8 100094e5
	mov      r1, r5                   ; 02011BBC 0510a0e1
	bl       DcacheInvalidateRange    ; 02011BC0 55d1ffeb
	bl       Sub_02011C0C             ; 02011BC4 100000eb
	ldr      r0, [r4, #0x10]          ; 02011BC8 100094e5
	cmp      sl, r0                   ; 02011BCC 00005ae1
	addeq    sp, sp, #8               ; 02011BD0 08d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02011BD4 f88fbd08
	ldrh     r2, [sl]                 ; 02011BD8 b020dae1
	mov      r0, sl                   ; 02011BDC 0a00a0e1
	mov      r1, r5                   ; 02011BE0 0510a0e1
	orr      r2, r2, #0x8000          ; 02011BE4 022982e3
	strh     r2, [sl]                 ; 02011BE8 b020cae1
	bl       CacheMpu_02006138        ; 02011BEC 51d1ffeb
	add      sp, sp, #8               ; 02011BF0 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02011BF4 f88fbde8
	.word    0x0215EDCC          ; 02011BF8
	.word    0x0215EE2C          ; 02011BFC
	.word    0x0000FFFF          ; 02011C00
	.word    0x0215EE40          ; 02011C04
	.word    0x0215EE50          ; 02011C08


Sub_02011C0C::
; Leaf function (calls nothing)
; arm at 0x02011C0C, 0x24 bytes
; called from 3 known site(s)
	.arm
	ldr      r2, [pc, #0x14]          ; 02011C0C 14209fe5
	ldrh     r1, [r2]                 ; 02011C10 b010d2e1
	tst      r1, #1                   ; 02011C14 010011e3
	ldrne    r0, [pc, #0xc]           ; 02011C18 0c009f15
	andne    r0, r1, r0               ; 02011C1C 00000110
	strhne   r0, [r2]                 ; 02011C20 b000c211
	bx       lr                       ; 02011C24 1eff2fe1
	.word    0x02FFFF96          ; 02011C28
	.word    0x0000FFFE          ; 02011C2C


Sub_02011C30::
; General logic (not yet identified)
; arm at 0x02011C30, 0x24 bytes
; calls: Sub_02011734
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02011C30 08402de9
	bl       Sub_02011734             ; 02011C34 befeffeb
	cmp      r0, #0                   ; 02011C38 000050e3
	movne    r0, #0                   ; 02011C3C 0000a013
	ldreq    r0, [pc, #8]             ; 02011C40 08009f05
	ldreq    r0, [r0, #4]             ; 02011C44 04009005
	ldreq    r0, [r0, #4]             ; 02011C48 04009005
	pop      {r3, pc}                 ; 02011C4C 0880bde8
	.word    0x0215EDCC          ; 02011C50


Sub_02011C54::
; General logic (not yet identified)
; arm at 0x02011C54, 0x30 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 5 known site(s)
	.arm
	push     {r4, lr}                 ; 02011C54 10402de9
	bl       OsDisableIrq             ; 02011C58 a5d5ffeb
	ldr      r1, [pc, #0x1c]          ; 02011C5C 1c109fe5
	ldr      r1, [r1, #4]             ; 02011C60 041091e5
	cmp      r1, #0                   ; 02011C64 000051e3
	addne    r1, r1, #0x100           ; 02011C68 011c8112
	ldrhne   r4, [r1, #0x50]          ; 02011C6C b045d111
	moveq    r4, #0                   ; 02011C70 0040a003
	bl       OsRestoreIrq             ; 02011C74 a3d5ffeb
	mov      r0, r4                   ; 02011C78 0400a0e1
	pop      {r4, pc}                 ; 02011C7C 1080bde8
	.word    0x0215EDCC          ; 02011C80


Sub_02011C84::
; General logic (not yet identified)
; arm at 0x02011C84, 0x30 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 02011C84 10402de9
	bl       OsDisableIrq             ; 02011C88 99d5ffeb
	ldr      r1, [pc, #0x1c]          ; 02011C8C 1c109fe5
	ldr      r1, [r1, #4]             ; 02011C90 041091e5
	cmp      r1, #0                   ; 02011C94 000051e3
	ldrne    r4, [r1, #0x14c]         ; 02011C98 4c419115
	moveq    r4, #0                   ; 02011C9C 0040a003
	bl       OsRestoreIrq             ; 02011CA0 98d5ffeb
	lsl      r0, r4, #0x10            ; 02011CA4 0408a0e1
	lsr      r0, r0, #0x10            ; 02011CA8 2008a0e1
	pop      {r4, pc}                 ; 02011CAC 1080bde8
	.word    0x0215EDCC          ; 02011CB0


Sub_02011CB4::
; Leaf function (calls nothing)
; arm at 0x02011CB4, 0x34 bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      r1, [pc, #0x1c]          ; 02011CB4 1c109fe5
	ldr      r2, [pc, #0x1c]          ; 02011CB8 1c209fe5
	ldr      r0, [pc, #0x1c]          ; 02011CBC 1c009fe5
	str      r1, [r2, #8]             ; 02011CC0 081082e5
	mov      r3, #0                   ; 02011CC4 0030a0e3
	; func pointer
	ldr      ip, [pc, #0x14]          ; 02011CC8 14c09fe5
	mov      r1, #0x3e8               ; 02011CCC fa1fa0e3
	str      r3, [r2, #0xc]           ; 02011CD0 0c3082e5
	bx       ip                       ; 02011CD4 1cff2fe1
	; func pointer -> Thunk_02011CFC
	.word    0x02011CFC          ; 02011CD8
	.word    0x0215EDCC          ; 02011CDC
	.word    0x0215EDD4          ; 02011CE0
	; func pointer -> Sub_0200EDB8
	.word    0x0200EDB8          ; 02011CE4


Thunk_02011CE8::
; Thunk/veneer: forwards control to another routine
; arm at 0x02011CE8, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 02011CE8 04009fe5
	; func pointer
	ldr      ip, [pc, #4]             ; 02011CEC 04c09fe5
	bx       ip                       ; 02011CF0 1cff2fe1
	.word    0x0215EDD4          ; 02011CF4
	; func pointer -> Sub_0200EDDC
	.word    0x0200EDDC          ; 02011CF8


Thunk_02011CFC::
; Thunk/veneer: forwards control to another routine
; arm at 0x02011CFC, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02011CFC 00c09fe5
	bx       ip                       ; 02011D00 1cff2fe1
	; func pointer -> CacheMpu_020076A4
	.word    0x020076A4          ; 02011D04


Sub_02011D08::
; General logic (not yet identified)
; arm at 0x02011D08, 0x44 bytes
; calls: OsDisableIrq, Sub_02011734, OsRestoreIrq, Thunk_02011724
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02011D08 70402de9
	mov      r6, r0                   ; 02011D0C 0060a0e1
	bl       OsDisableIrq             ; 02011D10 77d5ffeb
	mov      r5, r0                   ; 02011D14 0050a0e1
	bl       Sub_02011734             ; 02011D18 85feffeb
	movs     r4, r0                   ; 02011D1C 0040b0e1
	beq      .loc_02011D34            ; 02011D20 0300000a
	mov      r0, r5                   ; 02011D24 0500a0e1
	bl       OsRestoreIrq             ; 02011D28 76d5ffeb
	mov      r0, r4                   ; 02011D2C 0400a0e1
	pop      {r4, r5, r6, pc}         ; 02011D30 7080bde8
.loc_02011D34:
	bl       Thunk_02011724           ; 02011D34 7afeffeb
	str      r6, [r0, #0xc8]          ; 02011D38 c86080e5
	mov      r0, r5                   ; 02011D3C 0500a0e1
	bl       OsRestoreIrq             ; 02011D40 70d5ffeb
	mov      r0, #0                   ; 02011D44 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02011D48 7080bde8


Sub_02011D4C::
; General logic (not yet identified)
; arm at 0x02011D4C, 0xD8 bytes
; calls: MiCpuFill8, Sub_0200747C, OsDisableIrq, Sub_02011734, OsRestoreIrq, Thunk_02011724, Sub_02011C84, Sub_02011C54
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02011D4C f8412de9
	sub      sp, sp, #0x44            ; 02011D50 44d04de2
	movs     r5, r1                   ; 02011D54 0150b0e1
	mov      r6, r0                   ; 02011D58 0060a0e1
	mov      r4, r2                   ; 02011D5C 0240a0e1
	beq      .loc_02011DB4            ; 02011D60 1300000a
	mov      r7, #0                   ; 02011D64 0070a0e3
	add      r0, sp, #0               ; 02011D68 00008de2
	mov      r1, r7                   ; 02011D6C 0710a0e1
	mov      r2, #0x44                ; 02011D70 4420a0e3
	bl       MiCpuFill8               ; 02011D74 83d8ffeb
	ldr      r1, [pc, #0xa0]          ; 02011D78 a0109fe5
	mov      r3, #0x82                ; 02011D7C 8230a0e3
	mov      r2, #0x19                ; 02011D80 1920a0e3
	add      r0, sp, #0x14            ; 02011D84 14008de2
	strh     r3, [sp]                 ; 02011D88 b030cde1
	strh     r7, [sp, #2]             ; 02011D8C b270cde1
	strh     r2, [sp, #4]             ; 02011D90 b420cde1
	strh     r6, [sp, #6]             ; 02011D94 b660cde1
	str      r7, [sp, #8]             ; 02011D98 08708de5
	str      r7, [sp, #0xc]           ; 02011D9C 0c708de5
	strh     r7, [sp, #0x10]          ; 02011DA0 b071cde1
	strh     r1, [sp, #0x1a]          ; 02011DA4 ba11cde1
	str      r4, [sp, #0x1c]          ; 02011DA8 1c408de5
	strh     r7, [sp, #0x12]          ; 02011DAC b271cde1
	bl       Sub_0200747C             ; 02011DB0 b1d5ffeb
.loc_02011DB4:
	bl       OsDisableIrq             ; 02011DB4 4ed5ffeb
	mov      r8, r0                   ; 02011DB8 0080a0e1
	bl       Sub_02011734             ; 02011DBC 5cfeffeb
	movs     r7, r0                   ; 02011DC0 0070b0e1
	beq      .loc_02011DDC            ; 02011DC4 0400000a
	mov      r0, r8                   ; 02011DC8 0800a0e1
	bl       OsRestoreIrq             ; 02011DCC 4dd5ffeb
	add      sp, sp, #0x44            ; 02011DD0 44d08de2
	mov      r0, r7                   ; 02011DD4 0700a0e1
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02011DD8 f881bde8
.loc_02011DDC:
	bl       Thunk_02011724           ; 02011DDC 50feffeb
	add      r0, r0, r6, lsl #2       ; 02011DE0 060180e0
	str      r5, [r0, #0xcc]          ; 02011DE4 cc5080e5
	str      r4, [r0, #0x10c]         ; 02011DE8 0c4180e5
	cmp      r5, #0                   ; 02011DEC 000055e3
	beq      .loc_02011E0C            ; 02011DF0 0500000a
	bl       Sub_02011C84             ; 02011DF4 a2ffffeb
	strh     r0, [sp, #0x22]          ; 02011DF8 b202cde1
	bl       Sub_02011C54             ; 02011DFC 94ffffeb
	strh     r0, [sp, #0x20]          ; 02011E00 b002cde1
	add      r0, sp, #0               ; 02011E04 00008de2
	blx      r5                       ; 02011E08 35ff2fe1
.loc_02011E0C:
	mov      r0, r8                   ; 02011E0C 0800a0e1
	bl       OsRestoreIrq             ; 02011E10 3cd5ffeb
	mov      r0, #0                   ; 02011E14 0000a0e3
	add      sp, sp, #0x44            ; 02011E18 44d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02011E1C f881bde8
	.word    0x0000FFFF          ; 02011E20


CacheMpu_02011E24::
; General logic (not yet identified)
; arm at 0x02011E24, 0x50 bytes, class: cache_mpu
; calls: Thunk_02011724, Sub_02011734, DcacheInvalidateRange, Memcpy_02007F3C
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02011E24 70402de9
	mov      r6, r0                   ; 02011E28 0060a0e1
	bl       Thunk_02011724           ; 02011E2C 3cfeffeb
	mov      r5, r0                   ; 02011E30 0050a0e1
	bl       Sub_02011734             ; 02011E34 3efeffeb
	cmp      r0, #0                   ; 02011E38 000050e3
	popne    {r4, r5, r6, pc}         ; 02011E3C 7080bd18
	cmp      r6, #0                   ; 02011E40 000056e3
	moveq    r0, #6                   ; 02011E44 0600a003
	popeq    {r4, r5, r6, pc}         ; 02011E48 7080bd08
	mov      r4, #0x7d0               ; 02011E4C 7d4ea0e3
	ldr      r0, [r5, #4]             ; 02011E50 040095e5
	mov      r1, r4                   ; 02011E54 0410a0e1
	bl       DcacheInvalidateRange    ; 02011E58 afd0ffeb
	ldr      r0, [r5, #4]             ; 02011E5C 040095e5
	mov      r1, r6                   ; 02011E60 0610a0e1
	mov      r2, r4                   ; 02011E64 0420a0e1
	bl       Memcpy_02007F3C          ; 02011E68 33d8ffeb
	mov      r0, #0                   ; 02011E6C 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02011E70 7080bde8


CacheMpu_02011E74::
; General logic (not yet identified)
; arm at 0x02011E74, 0x70 bytes, class: cache_mpu
; calls: Thunk_02011724, CacheMpu_02011794, DcacheInvalidateRange
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02011E74 38402de9
	bl       Thunk_02011724           ; 02011E78 29feffeb
	mov      r5, r0                   ; 02011E7C 0050a0e1
	mov      r0, #2                   ; 02011E80 0200a0e3
	mov      r1, #7                   ; 02011E84 0710a0e3
	mov      r2, #8                   ; 02011E88 0820a0e3
	bl       CacheMpu_02011794        ; 02011E8C 40feffeb
	cmp      r0, #0                   ; 02011E90 000050e3
	movne    r0, #0                   ; 02011E94 0000a013
	popne    {r3, r4, r5, pc}         ; 02011E98 3880bd18
	ldr      r0, [r5, #4]             ; 02011E9C 040095e5
	mov      r4, #4                   ; 02011EA0 0440a0e3
	mov      r1, r4                   ; 02011EA4 0410a0e1
	add      r0, r0, #0xc             ; 02011EA8 0c0080e2
	bl       DcacheInvalidateRange    ; 02011EAC 9ad0ffeb
	ldr      r2, [r5, #4]             ; 02011EB0 042095e5
	ldr      r0, [r2, #0xc]           ; 02011EB4 0c0092e5
	cmp      r0, #1                   ; 02011EB8 010050e3
	moveq    r0, #0                   ; 02011EBC 0000a003
	popeq    {r3, r4, r5, pc}         ; 02011EC0 3880bd08
	mov      r1, r4                   ; 02011EC4 0410a0e1
	add      r0, r2, #0x3c            ; 02011EC8 3c0082e2
	bl       DcacheInvalidateRange    ; 02011ECC 92d0ffeb
	ldr      r0, [r5, #4]             ; 02011ED0 040095e5
	ldrh     r0, [r0, #0x3c]          ; 02011ED4 bc03d0e1
	add      r0, r0, #0x1f            ; 02011ED8 1f0080e2
	bic      r0, r0, #0x1f            ; 02011EDC 1f00c0e3
	pop      {r3, r4, r5, pc}         ; 02011EE0 3880bde8


CacheMpu_02011EE4::
; Uses multiply instructions
; arm at 0x02011EE4, 0xCC bytes, class: cache_mpu
; calls: Thunk_02011724, CacheMpu_02011794, DcacheInvalidateRange
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02011EE4 70402de9
	bl       Thunk_02011724           ; 02011EE8 0dfeffeb
	mov      r5, #2                   ; 02011EEC 0250a0e3
	mov      r4, r0                   ; 02011EF0 0040a0e1
	mov      r0, r5                   ; 02011EF4 0500a0e1
	mov      r1, #7                   ; 02011EF8 0710a0e3
	mov      r2, #8                   ; 02011EFC 0820a0e3
	bl       CacheMpu_02011794        ; 02011F00 23feffeb
	cmp      r0, #0                   ; 02011F04 000050e3
	movne    r0, #0                   ; 02011F08 0000a013
	popne    {r4, r5, r6, pc}         ; 02011F0C 7080bd18
	ldr      r0, [r4, #4]             ; 02011F10 040094e5
	mov      r1, #4                   ; 02011F14 0410a0e3
	add      r0, r0, #0xc             ; 02011F18 0c0080e2
	bl       DcacheInvalidateRange    ; 02011F1C 7ed0ffeb
	ldr      r2, [r4, #4]             ; 02011F20 042094e5
	ldr      r0, [r2, #0xc]           ; 02011F24 0c0092e5
	cmp      r0, #1                   ; 02011F28 010050e3
	moveq    r0, #0                   ; 02011F2C 0000a003
	popeq    {r4, r5, r6, pc}         ; 02011F30 7080bd08
	mov      r1, r5                   ; 02011F34 0510a0e1
	add      r0, r2, #0x188           ; 02011F38 620f82e2
	bl       DcacheInvalidateRange    ; 02011F3C 76d0ffeb
	ldr      r2, [r4, #4]             ; 02011F40 042094e5
	mov      r5, #2                   ; 02011F44 0250a0e3
	add      r0, r2, #0x100           ; 02011F48 010c82e2
	ldrh     r0, [r0, #0x88]          ; 02011F4C b808d0e1
	mov      r6, #1                   ; 02011F50 0160a0e3
	mov      r1, r5                   ; 02011F54 0510a0e1
	cmp      r0, #0                   ; 02011F58 000050e3
	add      r0, r2, #0x3e            ; 02011F5C 3e0082e2
	movne    r6, #0                   ; 02011F60 0060a013
	bl       DcacheInvalidateRange    ; 02011F64 6cd0ffeb
	ldr      r0, [r4, #4]             ; 02011F68 040094e5
	cmp      r6, #1                   ; 02011F6C 010056e3
	ldrh     r6, [r0, #0x3e]          ; 02011F70 be63d0e1
	addne    r0, r6, #0x51            ; 02011F74 51008612
	bicne    r0, r0, #0x1f            ; 02011F78 1f00c013
	lslne    r0, r0, #1               ; 02011F7C 8000a011
	popne    {r4, r5, r6, pc}         ; 02011F80 7080bd18
	mov      r1, r5                   ; 02011F84 0510a0e1
	add      r0, r0, #0xf8            ; 02011F88 f80080e2
	bl       DcacheInvalidateRange    ; 02011F8C 62d0ffeb
	ldr      r0, [r4, #4]             ; 02011F90 040094e5
	add      r1, r6, #0xc             ; 02011F94 0c1086e2
	ldrh     r0, [r0, #0xf8]          ; 02011F98 b80fd0e1
	mul      r0, r1, r0               ; 02011F9C 910000e0
	add      r0, r0, #0x29            ; 02011FA0 290080e2
	bic      r0, r0, #0x1f            ; 02011FA4 1f00c0e3
	lsl      r0, r0, #1               ; 02011FA8 8000a0e1
	pop      {r4, r5, r6, pc}         ; 02011FAC 7080bde8


CacheMpu_02011FB0::
; Contains a loop
; arm at 0x02011FB0, 0xF0 bytes, class: cache_mpu
; calls: Thunk_02011724, Sub_02011734, DcacheInvalidateRange
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02011FB0 78402de9
	sub      sp, sp, #0x3c            ; 02011FB4 3cd04de2
	mov      r5, r0                   ; 02011FB8 0050a0e1
	mov      r4, r1                   ; 02011FBC 0140a0e1
	bl       Thunk_02011724           ; 02011FC0 d7fdffeb
	mov      r6, r0                   ; 02011FC4 0060a0e1
	bl       Sub_02011734             ; 02011FC8 d9fdffeb
	cmp      r0, #0                   ; 02011FCC 000050e3
	addne    sp, sp, #0x3c            ; 02011FD0 3cd08d12
	movne    r0, #0                   ; 02011FD4 0000a013
	popne    {r3, r4, r5, r6, pc}     ; 02011FD8 7880bd18
	cmp      r4, #1                   ; 02011FDC 010054e3
	blo      .loc_02011FEC            ; 02011FE0 0100003a
	cmp      r4, #0xf                 ; 02011FE4 0f0054e3
	bls      .loc_02011FF8            ; 02011FE8 0200009a
.loc_02011FEC:
	add      sp, sp, #0x3c            ; 02011FEC 3cd08de2
	mov      r0, #0                   ; 02011FF0 0000a0e3
	pop      {r3, r4, r5, r6, pc}     ; 02011FF4 7880bde8
.loc_02011FF8:
	ldr      r0, [r6, #4]             ; 02011FF8 040096e5
	mov      r1, #2                   ; 02011FFC 0210a0e3
	add      r0, r0, #0x82            ; 02012000 820080e2
	add      r0, r0, #0x100           ; 02012004 010c80e2
	bl       DcacheInvalidateRange    ; 02012008 43d0ffeb
	ldr      r0, [r6, #4]             ; 0201200C 040096e5
	mov      r1, #1                   ; 02012010 0110a0e3
	add      r0, r0, #0x100           ; 02012014 010c80e2
	ldrh     r0, [r0, #0x82]          ; 02012018 b208d0e1
	tst      r0, r1, lsl r4           ; 0201201C 110410e1
	addeq    sp, sp, #0x3c            ; 02012020 3cd08d02
	moveq    r0, #0                   ; 02012024 0000a003
	popeq    {r3, r4, r5, r6, pc}     ; 02012028 7880bd08
	ldrh     r0, [r5, #4]             ; 0201202C b400d5e1
	cmp      r0, #0                   ; 02012030 000050e3
	beq      .loc_02012040            ; 02012034 0100000a
	cmp      r0, #0xf                 ; 02012038 0f0050e3
	bls      .loc_0201204C            ; 0201203C 0200009a
.loc_02012040:
	add      sp, sp, #0x3c            ; 02012040 3cd08de2
	mov      r0, #0                   ; 02012044 0000a0e3
	pop      {r3, r4, r5, r6, pc}     ; 02012048 7880bde8
.loc_0201204C:
	add      r0, r5, #0xa             ; 0201204C 0a0085e2
	str      r0, [sp]                 ; 02012050 00008de5
	mov      r6, #0                   ; 02012054 0060a0e3
	add      r3, sp, #0               ; 02012058 00308de2
.loc_0201205C:
	ldr      r0, [r3, r6, lsl #2]     ; 0201205C 060193e7
	ldrh     r1, [r0, #4]             ; 02012060 b410d0e1
	cmp      r4, r1                   ; 02012064 010054e1
	addeq    sp, sp, #0x3c            ; 02012068 3cd08d02
	popeq    {r3, r4, r5, r6, pc}     ; 0201206C 7880bd08
	add      r6, r6, #1               ; 02012070 016086e2
	add      r1, r3, r6, lsl #2       ; 02012074 061183e0
	ldrh     r0, [r5, #4]             ; 02012078 b400d5e1
	ldrh     r2, [r5, #6]             ; 0201207C b620d5e1
	ldr      r1, [r1, #-4]            ; 02012080 041011e5
	cmp      r6, r0                   ; 02012084 000056e1
	add      r0, r2, r1               ; 02012088 010082e0
	str      r0, [r3, r6, lsl #2]     ; 0201208C 060183e7
	blt      .loc_0201205C            ; 02012090 f1ffffba
	mov      r0, #0                   ; 02012094 0000a0e3
	add      sp, sp, #0x3c            ; 02012098 3cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0201209C 7880bde8


CacheMpu_020120A0::
; General logic (not yet identified)
; arm at 0x020120A0, 0x20 bytes, class: cache_mpu
; calls: Sub_02011734
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 020120A0 08402de9
	bl       Sub_02011734             ; 020120A4 a2fdffeb
	cmp      r0, #0                   ; 020120A8 000050e3
	movne    r0, #0x8000              ; 020120AC 0209a013
	ldreq    r0, [pc, #4]             ; 020120B0 04009f05
	ldrheq   r0, [r0]                 ; 020120B4 b000d001
	pop      {r3, pc}                 ; 020120B8 0880bde8
	.word    0x02FFFCFA          ; 020120BC


CacheMpu_020120C0::
; General logic (not yet identified)
; arm at 0x020120C0, 0x94 bytes, class: cache_mpu
; calls: Thunk_02011724, Sub_02011734, DcacheInvalidateRange
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020120C0 38402de9
	bl       Thunk_02011724           ; 020120C4 96fdffeb
	mov      r5, r0                   ; 020120C8 0050a0e1
	bl       Sub_02011734             ; 020120CC 98fdffeb
	cmp      r0, #0                   ; 020120D0 000050e3
	movne    r0, #0                   ; 020120D4 0000a013
	popne    {r3, r4, r5, pc}         ; 020120D8 3880bd18
	mov      r4, #2                   ; 020120DC 0240a0e3
	ldr      r0, [r5, #4]             ; 020120E0 040095e5
	mov      r1, r4                   ; 020120E4 0410a0e1
	bl       DcacheInvalidateRange    ; 020120E8 0bd0ffeb
	ldr      r1, [r5, #4]             ; 020120EC 041095e5
	ldrh     r0, [r1]                 ; 020120F0 b000d1e1
	cmp      r0, #9                   ; 020120F4 090050e3
	beq      .loc_0201210C            ; 020120F8 0300000a
	cmp      r0, #0xa                 ; 020120FC 0a0050e3
	cmpne    r0, #0xb                 ; 02012100 0b005013
	beq      .loc_02012134            ; 02012104 0a00000a
	b        .loc_0201214C            ; 02012108 0f0000ea
.loc_0201210C:
	add      r0, r1, #0x82            ; 0201210C 820081e2
	mov      r1, r4                   ; 02012110 0410a0e1
	add      r0, r0, #0x100           ; 02012114 010c80e2
	bl       DcacheInvalidateRange    ; 02012118 ffcfffeb
	ldr      r1, [r5, #4]             ; 0201211C 041095e5
	add      r0, r1, #0x100           ; 02012120 010c81e2
	ldrh     r0, [r0, #0x82]          ; 02012124 b208d0e1
	cmp      r0, #0                   ; 02012128 000050e3
	moveq    r0, #0                   ; 0201212C 0000a003
	popeq    {r3, r4, r5, pc}         ; 02012130 3880bd08
.loc_02012134:
	add      r0, r1, #0xbc            ; 02012134 bc0081e2
	mov      r1, #2                   ; 02012138 0210a0e3
	bl       DcacheInvalidateRange    ; 0201213C f6cfffeb
	ldr      r0, [r5, #4]             ; 02012140 040095e5
	ldrh     r0, [r0, #0xbc]          ; 02012144 bc0bd0e1
	pop      {r3, r4, r5, pc}         ; 02012148 3880bde8
.loc_0201214C:
	mov      r0, #0                   ; 0201214C 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02012150 3880bde8


Sub_02012154::
; Uses multiply instructions
; Contains a loop
; arm at 0x02012154, 0x94 bytes
; calls: Sub_0200747C
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02012154 10402de9
	sub      sp, sp, #8               ; 02012158 08d04de2
	add      r4, sp, #0               ; 0201215C 00408de2
	mov      r0, r4                   ; 02012160 0400a0e1
	bl       Sub_0200747C             ; 02012164 c4d4ffeb
	mov      r2, #0                   ; 02012168 0020a0e3
	mov      r1, r2                   ; 0201216C 0210a0e1
.loc_02012170:
	ldrb     r0, [r4, r2]             ; 02012170 0200d4e7
	add      r2, r2, #1               ; 02012174 012082e2
	cmp      r2, #6                   ; 02012178 060052e3
	add      r0, r1, r0               ; 0201217C 000081e0
	lsl      r0, r0, #0x10            ; 02012180 0008a0e1
	lsr      r1, r0, #0x10            ; 02012184 2018a0e1
	blt      .loc_02012170            ; 02012188 f8ffffba
	ldr      r0, [pc, #0x4c]          ; 0201218C 4c009fe5
	ldr      ip, [pc, #0x4c]          ; 02012190 4cc09fe5
	ldr      r0, [r0]                 ; 02012194 000090e5
	mov      r3, #0x14                ; 02012198 1430a0e3
	lsl      r0, r0, #0x10            ; 0201219C 0008a0e1
	add      r0, r1, r0, lsr #16      ; 020121A0 200881e0
	lsl      r0, r0, #0x10            ; 020121A4 0008a0e1
	lsr      r0, r0, #0x10            ; 020121A8 2008a0e1
	rsb      r0, r0, r0, lsl #3       ; 020121AC 800160e0
	lsl      r0, r0, #0x10            ; 020121B0 0008a0e1
	lsr      r2, r0, #0x10            ; 020121B4 2028a0e1
	lsr      r1, r2, #0x1f            ; 020121B8 a21fa0e1
	smull    r2, lr, ip, r2           ; 020121BC 9c22cee0
	add      lr, r1, lr, asr #3       ; 020121C0 cee181e0
	smull    r1, r2, r3, lr           ; 020121C4 931ec2e0
	rsb      lr, r1, r0, lsr #16      ; 020121C8 20e861e0
	add      r0, lr, #0xc8            ; 020121CC c8008ee2
	lsl      r0, r0, #0x10            ; 020121D0 0008a0e1
	lsr      r0, r0, #0x10            ; 020121D4 2008a0e1
	add      sp, sp, #8               ; 020121D8 08d08de2
	pop      {r4, pc}                 ; 020121DC 1080bde8
	.word    0x02FFFC3C          ; 020121E0
	.word    0x66666667          ; 020121E4


Sub_020121E8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020121E8, 0x98 bytes
; calls: Sub_0200747C
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 020121E8 10402de9
	sub      sp, sp, #8               ; 020121EC 08d04de2
	add      r4, sp, #0               ; 020121F0 00408de2
	mov      r0, r4                   ; 020121F4 0400a0e1
	bl       Sub_0200747C             ; 020121F8 9fd4ffeb
	mov      r1, #0                   ; 020121FC 0010a0e3
	mov      r2, r1                   ; 02012200 0120a0e1
.loc_02012204:
	ldrb     r0, [r4, r1]             ; 02012204 0100d4e7
	add      r1, r1, #1               ; 02012208 011081e2
	cmp      r1, #6                   ; 0201220C 060051e3
	add      r0, r2, r0               ; 02012210 000082e0
	lsl      r0, r0, #0x10            ; 02012214 0008a0e1
	lsr      r2, r0, #0x10            ; 02012218 2028a0e1
	blt      .loc_02012204            ; 0201221C f8ffffba
	ldr      r0, [pc, #0x50]          ; 02012220 50009fe5
	mov      r1, #0xd                 ; 02012224 0d10a0e3
	ldr      r0, [r0]                 ; 02012228 000090e5
	ldr      r3, [pc, #0x48]          ; 0201222C 48309fe5
	lsl      r0, r0, #0x10            ; 02012230 0008a0e1
	add      r0, r2, r0, lsr #16      ; 02012234 200882e0
	lsl      r0, r0, #0x10            ; 02012238 0008a0e1
	lsr      r2, r0, #0x10            ; 0201223C 2028a0e1
	mul      r0, r2, r1               ; 02012240 920100e0
	lsl      r0, r0, #0x10            ; 02012244 0008a0e1
	lsr      r2, r0, #0x10            ; 02012248 2028a0e1
	lsr      r1, r2, #0x1f            ; 0201224C a21fa0e1
	smull    r2, ip, r3, r2           ; 02012250 9322cce0
	add      ip, r1, ip, asr #2       ; 02012254 4cc181e0
	mov      r3, #0xa                 ; 02012258 0a30a0e3
	smull    r1, r2, r3, ip           ; 0201225C 931cc2e0
	rsb      ip, r1, r0, lsr #16      ; 02012260 20c861e0
	add      r0, ip, #0x1e            ; 02012264 1e008ce2
	lsl      r0, r0, #0x10            ; 02012268 0008a0e1
	lsr      r0, r0, #0x10            ; 0201226C 2008a0e1
	add      sp, sp, #8               ; 02012270 08d08de2
	pop      {r4, pc}                 ; 02012274 1080bde8
	.word    0x02FFFC3C          ; 02012278
	.word    0x66666667          ; 0201227C


Sub_02012280::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02012280, 0x158 bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02012280 f0402de9
	sub      sp, sp, #0x84            ; 02012284 84d04de2
	ldrh     r2, [r1, #0x3c]          ; 02012288 bc23d1e1
	mov      lr, r0                   ; 0201228C 00e0a0e1
	cmp      r2, #0                   ; 02012290 000052e3
	beq      .loc_020122C8            ; 02012294 0b00000a
	mov      r0, #0                   ; 02012298 0000a0e3
	add      r5, sp, #0               ; 0201229C 00508de2
	strb     r0, [sp]                 ; 020122A0 0000cde5
	mov      r4, #8                   ; 020122A4 0840a0e3
.loc_020122A8:
	ldm      r5!, {r0, r1, r2, r3}    ; 020122A8 0f00b5e8
	stm      lr!, {r0, r1, r2, r3}    ; 020122AC 0f00aee8
	subs     r4, r4, #1               ; 020122B0 014054e2
	bne      .loc_020122A8            ; 020122B4 fbffff1a
	ldr      r0, [r5]                 ; 020122B8 000095e5
	add      sp, sp, #0x84            ; 020122BC 84d08de2
	str      r0, [lr]                 ; 020122C0 00008ee5
	pop      {r4, r5, r6, r7, pc}     ; 020122C4 f080bde8
.loc_020122C8:
	ldrh     r0, [r1, #0x3e]          ; 020122C8 be03d1e1
	strb     r0, [sp]                 ; 020122CC 0000cde5
	ands     r0, r0, #0xff            ; 020122D0 ff0010e2
	bne      .loc_02012300            ; 020122D4 0900001a
	add      r5, sp, #0               ; 020122D8 00508de2
	mov      r4, #8                   ; 020122DC 0840a0e3
.loc_020122E0:
	ldm      r5!, {r0, r1, r2, r3}    ; 020122E0 0f00b5e8
	stm      lr!, {r0, r1, r2, r3}    ; 020122E4 0f00aee8
	subs     r4, r4, #1               ; 020122E8 014054e2
	bne      .loc_020122E0            ; 020122EC fbffff1a
	ldr      r0, [r5]                 ; 020122F0 000095e5
	add      sp, sp, #0x84            ; 020122F4 84d08de2
	str      r0, [lr]                 ; 020122F8 00008ee5
	pop      {r4, r5, r6, r7, pc}     ; 020122FC f080bde8
.loc_02012300:
	ldrh     r2, [r1]                 ; 02012300 b020d1e1
	cmp      r0, #0x10                ; 02012304 100050e3
	movhi    r0, #0x10                ; 02012308 1000a083
	strbhi   r0, [sp]                 ; 0201230C 0000cd85
	ldrb     r0, [sp]                 ; 02012310 0000dde5
	lsl      r2, r2, #1               ; 02012314 8220a0e1
	sub      r4, r2, #0x40            ; 02012318 404042e2
	mov      r3, #0                   ; 0201231C 0030a0e3
	cmp      r0, #0                   ; 02012320 000050e3
	mov      r2, r3                   ; 02012324 0320a0e1
	add      r0, r1, #0x40            ; 02012328 400081e2
	lsl      r4, r4, #0x10            ; 0201232C 0448a0e1
	ble      .loc_020123B0            ; 02012330 1e0000da
	add      ip, sp, #0               ; 02012334 00c08de2
.loc_02012338:
	ldrb     r5, [r0, #1]             ; 02012338 0150d0e5
	ldrb     r7, [r0]                 ; 0201233C 0070d0e5
	add      r6, ip, r2, lsl #3       ; 02012340 82618ce0
	add      r1, r5, #2               ; 02012344 021085e2
	lsl      r1, r1, #0x10            ; 02012348 0118a0e1
	add      r3, r3, r1, lsr #16      ; 0201234C 213883e0
	strb     r7, [r6, #4]             ; 02012350 0470c6e5
	lsl      r3, r3, #0x10            ; 02012354 0338a0e1
	lsr      r3, r3, #0x10            ; 02012358 2338a0e1
	strb     r5, [r6, #5]             ; 0201235C 0550c6e5
	add      r5, r0, #2               ; 02012360 025080e2
	str      r5, [r6, #8]             ; 02012364 085086e5
	cmp      r3, r4, lsr #16          ; 02012368 240853e1
	bls      .loc_0201239C            ; 0201236C 0a00009a
	mov      r0, #0                   ; 02012370 0000a0e3
	strb     r0, [sp]                 ; 02012374 0000cde5
	mov      r4, #8                   ; 02012378 0840a0e3
.loc_0201237C:
	ldm      ip!, {r0, r1, r2, r3}    ; 0201237C 0f00bce8
	stm      lr!, {r0, r1, r2, r3}    ; 02012380 0f00aee8
	subs     r4, r4, #1               ; 02012384 014054e2
	bne      .loc_0201237C            ; 02012388 fbffff1a
	ldr      r0, [ip]                 ; 0201238C 00009ce5
	add      sp, sp, #0x84            ; 02012390 84d08de2
	str      r0, [lr]                 ; 02012394 00008ee5
	pop      {r4, r5, r6, r7, pc}     ; 02012398 f080bde8
.loc_0201239C:
	ldrb     r5, [sp]                 ; 0201239C 0050dde5
	add      r2, r2, #1               ; 020123A0 012082e2
	add      r0, r0, r1, lsr #16      ; 020123A4 210880e0
	cmp      r2, r5                   ; 020123A8 050052e1
	blt      .loc_02012338            ; 020123AC e1ffffba
.loc_020123B0:
	add      ip, sp, #0               ; 020123B0 00c08de2
	mov      r4, #8                   ; 020123B4 0840a0e3
.loc_020123B8:
	ldm      ip!, {r0, r1, r2, r3}    ; 020123B8 0f00bce8
	stm      lr!, {r0, r1, r2, r3}    ; 020123BC 0f00aee8
	subs     r4, r4, #1               ; 020123C0 014054e2
	bne      .loc_020123B8            ; 020123C4 fbffff1a
	ldr      r0, [ip]                 ; 020123C8 00009ce5
	str      r0, [lr]                 ; 020123CC 00008ee5
	add      sp, sp, #0x84            ; 020123D0 84d08de2
	pop      {r4, r5, r6, r7, pc}     ; 020123D4 f080bde8


Sub_020123D8::
; General logic (not yet identified)
; arm at 0x020123D8, 0x70 bytes
; calls: Sub_0200EED0, Sub_0200F054
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020123D8 18402de9
	sub      sp, sp, #0xc             ; 020123DC 0cd04de2
	; ptr 0x02146194
	ldr      r4, [pc, #0x5c]          ; 020123E0 5c409fe5
	ldr      r0, [r4]                 ; 020123E4 000094e5
	cmp      r0, #0x10000             ; 020123E8 010850e3
	bne      .loc_0201241C            ; 020123EC 0a00001a
	bl       Sub_0200EED0             ; 020123F0 b6f2ffeb
	add      r0, sp, #0               ; 020123F4 00008de2
	bl       Sub_0200F054             ; 020123F8 15f3ffeb
	cmp      r0, #0                   ; 020123FC 000050e3
	bne      .loc_0201241C            ; 02012400 0500001a
	ldr      r1, [sp, #8]             ; 02012404 08109de5
	ldr      r0, [sp, #4]             ; 02012408 04009de5
	add      r0, r1, r0, lsl #8       ; 0201240C 000481e0
	lsl      r0, r0, #0x10            ; 02012410 0008a0e1
	lsr      r0, r0, #0x10            ; 02012414 2008a0e1
	str      r0, [r4]                 ; 02012418 000084e5
.loc_0201241C:
	; ptr 0x02146194
	ldr      r1, [pc, #0x20]          ; 0201241C 20109fe5
	ldr      r0, [r1]                 ; 02012420 000091e5
	add      r0, r0, #1               ; 02012424 010080e2
	lsl      r0, r0, #0x10            ; 02012428 0008a0e1
	lsr      r2, r0, #0x10            ; 0201242C 2028a0e1
	lsl      r0, r2, #0x10            ; 02012430 0208a0e1
	str      r2, [r1]                 ; 02012434 002081e5
	lsr      r0, r0, #0x10            ; 02012438 2008a0e1
	add      sp, sp, #0xc             ; 0201243C 0cd08de2
	pop      {r3, r4, pc}             ; 02012440 1880bde8
	.word    0x02146194          ; 02012444


Thunk_02012448::
; Thunk/veneer: forwards control to another routine
; arm at 0x02012448, 0x10 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02012448 04c09fe5
	mov      r1, #0                   ; 0201244C 0010a0e3
	bx       ip                       ; 02012450 1cff2fe1
	; func pointer -> Sub_02012458
	.word    0x02012458          ; 02012454


Sub_02012458::
; General logic (not yet identified)
; arm at 0x02012458, 0x6C bytes
; calls: CacheMpu_02011794, Sub_02011590, Sub_02011CB4, Thunk_02011724, Sub_02011608
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02012458 70402de9
	sub      sp, sp, #8               ; 0201245C 08d04de2
	mov      r6, r0                   ; 02012460 0060a0e1
	mov      r5, r1                   ; 02012464 0150a0e1
	mov      r0, #1                   ; 02012468 0100a0e3
	mov      r1, #0                   ; 0201246C 0010a0e3
	bl       CacheMpu_02011794        ; 02012470 c7fcffeb
	cmp      r0, #0                   ; 02012474 000050e3
	addne    sp, sp, #8               ; 02012478 08d08d12
	popne    {r4, r5, r6, pc}         ; 0201247C 7080bd18
	mov      r4, #3                   ; 02012480 0340a0e3
	mov      r0, r4                   ; 02012484 0400a0e1
	mov      r1, r6                   ; 02012488 0610a0e1
	bl       Sub_02011590             ; 0201248C 3ffcffeb
	bl       Sub_02011CB4             ; 02012490 07feffeb
	bl       Thunk_02011724           ; 02012494 a2fcffeb
	mov      r3, r0                   ; 02012498 0030a0e1
	ldr      r2, [r3, #0x10]          ; 0201249C 102093e5
	mov      r0, r4                   ; 020124A0 0400a0e1
	stm      sp, {r2, r5}             ; 020124A4 24008de8
	mov      r1, #4                   ; 020124A8 0410a0e3
	ldm      r3, {r2, r3}             ; 020124AC 0c0093e8
	bl       Sub_02011608             ; 020124B0 54fcffeb
	cmp      r0, #0                   ; 020124B4 000050e3
	moveq    r0, #2                   ; 020124B8 0200a003
	add      sp, sp, #8               ; 020124BC 08d08de2
	pop      {r4, r5, r6, pc}         ; 020124C0 7080bde8


Sub_020124C4::
; General logic (not yet identified)
; arm at 0x020124C4, 0x44 bytes
; calls: CacheMpu_02011794, Sub_02011590, Sub_02011608
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020124C4 38402de9
	mov      r5, r0                   ; 020124C8 0050a0e1
	mov      r0, #1                   ; 020124CC 0100a0e3
	mov      r1, r0                   ; 020124D0 0010a0e1
	bl       CacheMpu_02011794        ; 020124D4 aefcffeb
	cmp      r0, #0                   ; 020124D8 000050e3
	popne    {r3, r4, r5, pc}         ; 020124DC 3880bd18
	mov      r4, #4                   ; 020124E0 0440a0e3
	mov      r0, r4                   ; 020124E4 0400a0e1
	mov      r1, r5                   ; 020124E8 0510a0e1
	bl       Sub_02011590             ; 020124EC 27fcffeb
	mov      r0, r4                   ; 020124F0 0400a0e1
	mov      r1, #0                   ; 020124F4 0010a0e3
	bl       Sub_02011608             ; 020124F8 42fcffeb
	cmp      r0, #0                   ; 020124FC 000050e3
	moveq    r0, #2                   ; 02012500 0200a003
	pop      {r3, r4, r5, pc}         ; 02012504 3880bde8


Sub_02012508::
; General logic (not yet identified)
; arm at 0x02012508, 0x44 bytes
; calls: CacheMpu_02011794, Sub_02011590, Sub_02011608
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02012508 38402de9
	mov      r5, r0                   ; 0201250C 0050a0e1
	mov      r0, #1                   ; 02012510 0100a0e3
	mov      r1, r0                   ; 02012514 0010a0e1
	bl       CacheMpu_02011794        ; 02012518 9dfcffeb
	cmp      r0, #0                   ; 0201251C 000050e3
	popne    {r3, r4, r5, pc}         ; 02012520 3880bd18
	mov      r4, #5                   ; 02012524 0540a0e3
	mov      r0, r4                   ; 02012528 0400a0e1
	mov      r1, r5                   ; 0201252C 0510a0e1
	bl       Sub_02011590             ; 02012530 16fcffeb
	mov      r0, r4                   ; 02012534 0400a0e1
	mov      r1, #0                   ; 02012538 0010a0e3
	bl       Sub_02011608             ; 0201253C 31fcffeb
	cmp      r0, #0                   ; 02012540 000050e3
	moveq    r0, #2                   ; 02012544 0200a003
	pop      {r3, r4, r5, pc}         ; 02012548 3880bde8


Sub_0201254C::
; General logic (not yet identified)
; arm at 0x0201254C, 0x48 bytes
; calls: CacheMpu_02011794, Sub_02011590, Sub_02011608
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0201254C 70402de9
	mov      r5, #2                   ; 02012550 0250a0e3
	mov      r6, r0                   ; 02012554 0060a0e1
	mov      r1, r5                   ; 02012558 0510a0e1
	mov      r0, #1                   ; 0201255C 0100a0e3
	bl       CacheMpu_02011794        ; 02012560 8bfcffeb
	cmp      r0, #0                   ; 02012564 000050e3
	popne    {r4, r5, r6, pc}         ; 02012568 7080bd18
	mov      r4, #6                   ; 0201256C 0640a0e3
	mov      r0, r4                   ; 02012570 0400a0e1
	mov      r1, r6                   ; 02012574 0610a0e1
	bl       Sub_02011590             ; 02012578 04fcffeb
	mov      r0, r4                   ; 0201257C 0400a0e1
	mov      r1, #0                   ; 02012580 0010a0e3
	bl       Sub_02011608             ; 02012584 1ffcffeb
	cmp      r0, #0                   ; 02012588 000050e3
	moveq    r0, r5                   ; 0201258C 0500a001
	pop      {r4, r5, r6, pc}         ; 02012590 7080bde8


Thunk_02012594::
; Thunk/veneer: forwards control to another routine
; arm at 0x02012594, 0x10 bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02012594 04c09fe5
	mov      r3, #0                   ; 02012598 0030a0e3
	bx       ip                       ; 0201259C 1cff2fe1
	; func pointer -> Sub_020125A4
	.word    0x020125A4          ; 020125A0


Sub_020125A4::
; General logic (not yet identified)
; arm at 0x020125A4, 0x68 bytes
; calls: Sub_020112CC, Sub_02011590, Sub_02011CB4, Thunk_02011724, Sub_02011608
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020125A4 70402de9
	sub      sp, sp, #8               ; 020125A8 08d04de2
	mov      r6, r1                   ; 020125AC 0160a0e1
	mov      r1, r2                   ; 020125B0 0210a0e1
	mov      r5, r3                   ; 020125B4 0350a0e1
	bl       Sub_020112CC             ; 020125B8 43fbffeb
	cmp      r0, #0                   ; 020125BC 000050e3
	addne    sp, sp, #8               ; 020125C0 08d08d12
	popne    {r4, r5, r6, pc}         ; 020125C4 7080bd18
	mov      r4, #0                   ; 020125C8 0040a0e3
	mov      r0, r4                   ; 020125CC 0400a0e1
	mov      r1, r6                   ; 020125D0 0610a0e1
	bl       Sub_02011590             ; 020125D4 edfbffeb
	bl       Sub_02011CB4             ; 020125D8 b5fdffeb
	bl       Thunk_02011724           ; 020125DC 50fcffeb
	mov      r3, r0                   ; 020125E0 0030a0e1
	ldr      r2, [r3, #0x10]          ; 020125E4 102093e5
	mov      r0, r4                   ; 020125E8 0400a0e1
	stm      sp, {r2, r5}             ; 020125EC 24008de8
	mov      r1, #4                   ; 020125F0 0410a0e3
	ldm      r3, {r2, r3}             ; 020125F4 0c0093e8
	bl       Sub_02011608             ; 020125F8 02fcffeb
	cmp      r0, #0                   ; 020125FC 000050e3
	moveq    r0, #2                   ; 02012600 0200a003
	add      sp, sp, #8               ; 02012604 08d08de2
	pop      {r4, r5, r6, pc}         ; 02012608 7080bde8


CacheMpu_0201260C::
; General logic (not yet identified)
; arm at 0x0201260C, 0x3C bytes, class: cache_mpu
; calls: CacheMpu_02011750, Sub_02011590, Sub_02011608
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0201260C 38402de9
	mov      r5, r0                   ; 02012610 0050a0e1
	bl       CacheMpu_02011750        ; 02012614 4dfcffeb
	cmp      r0, #0                   ; 02012618 000050e3
	popne    {r3, r4, r5, pc}         ; 0201261C 3880bd18
	mov      r4, #1                   ; 02012620 0140a0e3
	mov      r0, r4                   ; 02012624 0400a0e1
	mov      r1, r5                   ; 02012628 0510a0e1
	bl       Sub_02011590             ; 0201262C d7fbffeb
	mov      r0, r4                   ; 02012630 0400a0e1
	mov      r1, #0                   ; 02012634 0010a0e3
	bl       Sub_02011608             ; 02012638 f2fbffeb
	cmp      r0, #0                   ; 0201263C 000050e3
	moveq    r0, #2                   ; 02012640 0200a003
	pop      {r3, r4, r5, pc}         ; 02012644 3880bde8


Sub_02012648::
; General logic (not yet identified)
; arm at 0x02012648, 0x44 bytes
; calls: CacheMpu_02011794, Sub_02011590, Sub_02011608
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02012648 38402de9
	mov      r4, #2                   ; 0201264C 0240a0e3
	mov      r5, r0                   ; 02012650 0050a0e1
	mov      r1, r4                   ; 02012654 0410a0e1
	mov      r0, #1                   ; 02012658 0100a0e3
	bl       CacheMpu_02011794        ; 0201265C 4cfcffeb
	cmp      r0, #0                   ; 02012660 000050e3
	popne    {r3, r4, r5, pc}         ; 02012664 3880bd18
	mov      r0, r4                   ; 02012668 0400a0e1
	mov      r1, r5                   ; 0201266C 0510a0e1
	bl       Sub_02011590             ; 02012670 c6fbffeb
	mov      r0, r4                   ; 02012674 0400a0e1
	mov      r1, #0                   ; 02012678 0010a0e3
	bl       Sub_02011608             ; 0201267C e1fbffeb
	cmp      r0, #0                   ; 02012680 000050e3
	moveq    r0, r4                   ; 02012684 0400a001
	pop      {r3, r4, r5, pc}         ; 02012688 3880bde8


Sub_0201268C::
; General logic (not yet identified)
; arm at 0x0201268C, 0xDC bytes
; calls: CacheMpu_02011794, Sub_02012768, Sub_02011590, CacheMpu_02006138, Sub_02011608
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0201268C 38402de9
	mov      r5, r0                   ; 02012690 0050a0e1
	mov      r4, r1                   ; 02012694 0140a0e1
	mov      r0, #1                   ; 02012698 0100a0e3
	mov      r1, #2                   ; 0201269C 0210a0e3
	bl       CacheMpu_02011794        ; 020126A0 3bfcffeb
	cmp      r0, #0                   ; 020126A4 000050e3
	popne    {r3, r4, r5, pc}         ; 020126A8 3880bd18
	cmp      r4, #0                   ; 020126AC 000054e3
	moveq    r0, #6                   ; 020126B0 0600a003
	popeq    {r3, r4, r5, pc}         ; 020126B4 3880bd08
	ldrh     r0, [r4, #4]             ; 020126B8 b400d4e1
	cmp      r0, #0                   ; 020126BC 000050e3
	beq      .loc_020126D4            ; 020126C0 0300000a
	ldr      r0, [r4]                 ; 020126C4 000094e5
	cmp      r0, #0                   ; 020126C8 000050e3
	moveq    r0, #6                   ; 020126CC 0600a003
	popeq    {r3, r4, r5, pc}         ; 020126D0 3880bd08
.loc_020126D4:
	ldrh     r1, [r4, #0x14]          ; 020126D4 b411d4e1
	ldrh     r0, [r4, #0x34]          ; 020126D8 b403d4e1
	mov      r2, #0x2a                ; 020126DC 2a20a0e3
	cmp      r1, #0                   ; 020126E0 000051e3
	moveq    r2, #0                   ; 020126E4 0020a003
	add      r0, r0, r2               ; 020126E8 020080e0
	cmp      r0, #0x200               ; 020126EC 020c50e3
	bgt      .loc_02012710            ; 020126F0 060000ca
	ldrh     r0, [r4, #0x36]          ; 020126F4 b603d4e1
	cmp      r1, #0                   ; 020126F8 000051e3
	movne    r1, #6                   ; 020126FC 0610a013
	moveq    r1, #0                   ; 02012700 0010a003
	add      r0, r0, r1               ; 02012704 010080e0
	cmp      r0, #0x200               ; 02012708 020c50e3
	ble      .loc_02012718            ; 0201270C 010000da
.loc_02012710:
	mov      r0, #6                   ; 02012710 0600a0e3
	pop      {r3, r4, r5, pc}         ; 02012714 3880bde8
.loc_02012718:
	mov      r0, r4                   ; 02012718 0400a0e1
	bl       Sub_02012768             ; 0201271C 110000eb
	mov      r1, r5                   ; 02012720 0510a0e1
	mov      r0, #7                   ; 02012724 0700a0e3
	bl       Sub_02011590             ; 02012728 98fbffeb
	mov      r0, r4                   ; 0201272C 0400a0e1
	mov      r1, #0x40                ; 02012730 4010a0e3
	bl       CacheMpu_02006138        ; 02012734 7fceffeb
	ldrh     r1, [r4, #4]             ; 02012738 b410d4e1
	cmp      r1, #0                   ; 0201273C 000051e3
	beq      .loc_0201274C            ; 02012740 0100000a
	ldr      r0, [r4]                 ; 02012744 000094e5
	bl       CacheMpu_02006138        ; 02012748 7aceffeb
.loc_0201274C:
	mov      r2, r4                   ; 0201274C 0420a0e1
	mov      r0, #7                   ; 02012750 0700a0e3
	mov      r1, #1                   ; 02012754 0110a0e3
	bl       Sub_02011608             ; 02012758 aafbffeb
	cmp      r0, #0                   ; 0201275C 000050e3
	moveq    r0, #2                   ; 02012760 0200a003
	pop      {r3, r4, r5, pc}         ; 02012764 3880bde8


Sub_02012768::
; Leaf function (calls nothing)
; arm at 0x02012768, 0x50 bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0, #4]             ; 02012768 b410d0e1
	cmp      r1, #0x70                ; 0201276C 700051e3
	movhi    r0, #0                   ; 02012770 0000a083
	bxhi     lr                       ; 02012774 1eff2f81
	ldrh     r1, [r0, #0x18]          ; 02012778 b811d0e1
	cmp      r1, #0xa                 ; 0201277C 0a0051e3
	blo      .loc_0201278C            ; 02012780 0100003a
	cmp      r1, #0x3e8               ; 02012784 fa0f51e3
	bls      .loc_02012794            ; 02012788 0100009a
.loc_0201278C:
	mov      r0, #0                   ; 0201278C 0000a0e3
	bx       lr                       ; 02012790 1eff2fe1
.loc_02012794:
	ldrh     r0, [r0, #0x32]          ; 02012794 b203d0e1
	cmp      r0, #1                   ; 02012798 010050e3
	blo      .loc_020127A8            ; 0201279C 0100003a
	cmp      r0, #0xe                 ; 020127A0 0e0050e3
	bls      .loc_020127B0            ; 020127A4 0100009a
.loc_020127A8:
	mov      r0, #0                   ; 020127A8 0000a0e3
	bx       lr                       ; 020127AC 1eff2fe1
.loc_020127B0:
	mov      r0, #1                   ; 020127B0 0100a0e3
	bx       lr                       ; 020127B4 1eff2fe1


Sub_020127B8::
; General logic (not yet identified)
; arm at 0x020127B8, 0x68 bytes
; calls: CacheMpu_02011794, Thunk_02011724, Sub_02011590, Sub_02011608
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020127B8 f0412de9
	mov      r6, #1                   ; 020127BC 0160a0e3
	mov      r8, r0                   ; 020127C0 0080a0e1
	mov      r5, #2                   ; 020127C4 0250a0e3
	mov      r7, r1                   ; 020127C8 0170a0e1
	mov      r0, r6                   ; 020127CC 0600a0e1
	mov      r1, r5                   ; 020127D0 0510a0e1
	bl       CacheMpu_02011794        ; 020127D4 eefbffeb
	cmp      r0, #0                   ; 020127D8 000050e3
	popne    {r4, r5, r6, r7, r8, pc} ; 020127DC f081bd18
	bl       Thunk_02011724           ; 020127E0 cffbffeb
	add      r1, r0, #0x100           ; 020127E4 011c80e2
	mov      r2, #0                   ; 020127E8 0020a0e3
	strh     r2, [r1, #0x50]          ; 020127EC b025c1e1
	mov      r4, #8                   ; 020127F0 0840a0e3
	str      r2, [r0, #0x14c]         ; 020127F4 4c2180e5
	mov      r0, r4                   ; 020127F8 0400a0e1
	mov      r1, r8                   ; 020127FC 0810a0e1
	bl       Sub_02011590             ; 02012800 62fbffeb
	mov      r0, r4                   ; 02012804 0400a0e1
	mov      r1, r6                   ; 02012808 0610a0e1
	mov      r2, r7                   ; 0201280C 0720a0e1
	bl       Sub_02011608             ; 02012810 7cfbffeb
	cmp      r0, #0                   ; 02012814 000050e3
	moveq    r0, r5                   ; 02012818 0500a001
	pop      {r4, r5, r6, r7, r8, pc} ; 0201281C f081bde8


Thunk_02012820::
; Thunk/veneer: forwards control to another routine
; arm at 0x02012820, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 02012820 04c09fe5
	mov      r1, #1                   ; 02012824 0110a0e3
	bx       ip                       ; 02012828 1cff2fe1
	; func pointer -> Sub_020127B8
	.word    0x020127B8          ; 0201282C


Sub_02012830::
; General logic (not yet identified)
; arm at 0x02012830, 0x44 bytes
; calls: CacheMpu_02011794, Sub_02011590, Sub_02011608
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02012830 38402de9
	mov      r5, r0                   ; 02012834 0050a0e1
	mov      r0, #1                   ; 02012838 0100a0e3
	mov      r1, #7                   ; 0201283C 0710a0e3
	bl       CacheMpu_02011794        ; 02012840 d3fbffeb
	cmp      r0, #0                   ; 02012844 000050e3
	popne    {r3, r4, r5, pc}         ; 02012848 3880bd18
	mov      r4, #9                   ; 0201284C 0940a0e3
	mov      r0, r4                   ; 02012850 0400a0e1
	mov      r1, r5                   ; 02012854 0510a0e1
	bl       Sub_02011590             ; 02012858 4cfbffeb
	mov      r0, r4                   ; 0201285C 0400a0e1
	mov      r1, #0                   ; 02012860 0010a0e3
	bl       Sub_02011608             ; 02012864 67fbffeb
	cmp      r0, #0                   ; 02012868 000050e3
	moveq    r0, #2                   ; 0201286C 0200a003
	pop      {r3, r4, r5, pc}         ; 02012870 3880bde8


Sub_02012874::
; General logic (not yet identified)
; arm at 0x02012874, 0x150 bytes
; calls: CacheMpu_02011794, Sub_02011590, MiCpuCopy8, Sub_020116B4
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02012874 78402de9
	sub      sp, sp, #0x3c            ; 02012878 3cd04de2
	mov      r5, r0                   ; 0201287C 0050a0e1
	mov      r0, #3                   ; 02012880 0300a0e3
	mov      r4, r1                   ; 02012884 0140a0e1
	mov      r2, r0                   ; 02012888 0020a0e1
	mov      r1, #2                   ; 0201288C 0210a0e3
	mov      r3, #5                   ; 02012890 0530a0e3
	bl       CacheMpu_02011794        ; 02012894 befbffeb
	cmp      r0, #0                   ; 02012898 000050e3
	addne    sp, sp, #0x3c            ; 0201289C 3cd08d12
	popne    {r3, r4, r5, r6, pc}     ; 020128A0 7880bd18
	cmp      r4, #0                   ; 020128A4 000054e3
	addeq    sp, sp, #0x3c            ; 020128A8 3cd08d02
	moveq    r0, #6                   ; 020128AC 0600a003
	popeq    {r3, r4, r5, r6, pc}     ; 020128B0 7880bd08
	ldr      r0, [r4]                 ; 020128B4 000094e5
	cmp      r0, #0                   ; 020128B8 000050e3
	addeq    sp, sp, #0x3c            ; 020128BC 3cd08d02
	moveq    r0, #6                   ; 020128C0 0600a003
	popeq    {r3, r4, r5, r6, pc}     ; 020128C4 7880bd08
	ldrh     r0, [r4, #4]             ; 020128C8 b400d4e1
	cmp      r0, #0x400               ; 020128CC 010b50e3
	addhi    sp, sp, #0x3c            ; 020128D0 3cd08d82
	movhi    r0, #6                   ; 020128D4 0600a083
	pophi    {r3, r4, r5, r6, pc}     ; 020128D8 7880bd88
	ldrh     r0, [r4, #0x12]          ; 020128DC b201d4e1
	cmp      r0, #0x20                ; 020128E0 200050e3
	addhi    sp, sp, #0x3c            ; 020128E4 3cd08d82
	movhi    r0, #6                   ; 020128E8 0600a083
	pophi    {r3, r4, r5, r6, pc}     ; 020128EC 7880bd88
	ldrh     r0, [r4, #0x10]          ; 020128F0 b001d4e1
	cmp      r0, #0                   ; 020128F4 000050e3
	cmpne    r0, #1                   ; 020128F8 01005013
	cmpne    r0, #2                   ; 020128FC 02005013
	cmpne    r0, #3                   ; 02012900 03005013
	addne    sp, sp, #0x3c            ; 02012904 3cd08d12
	movne    r0, #6                   ; 02012908 0600a013
	popne    {r3, r4, r5, r6, pc}     ; 0201290C 7880bd18
	add      r0, r0, #0xfe            ; 02012910 fe0080e2
	add      r0, r0, #0xff00          ; 02012914 ff0c80e2
	lsl      r0, r0, #0x10            ; 02012918 0008a0e1
	lsr      r0, r0, #0x10            ; 0201291C 2008a0e1
	cmp      r0, #1                   ; 02012920 010050e3
	bhi      .loc_0201293C            ; 02012924 0400008a
	ldrh     r0, [r4, #0x34]          ; 02012928 b403d4e1
	cmp      r0, #0x20                ; 0201292C 200050e3
	addhi    sp, sp, #0x3c            ; 02012930 3cd08d82
	movhi    r0, #6                   ; 02012934 0600a083
	pophi    {r3, r4, r5, r6, pc}     ; 02012938 7880bd88
.loc_0201293C:
	mov      r6, #0x26                ; 0201293C 2660a0e3
	mov      r0, r6                   ; 02012940 0600a0e1
	mov      r1, r5                   ; 02012944 0510a0e1
	bl       Sub_02011590             ; 02012948 10fbffeb
	ldrh     lr, [r4, #6]             ; 0201294C b6e0d4e1
	ldrh     r5, [r4, #4]             ; 02012950 b450d4e1
	ldrh     r3, [r4, #8]             ; 02012954 b830d4e1
	ldr      ip, [r4]                 ; 02012958 00c094e5
	add      r1, sp, #0xc             ; 0201295C 0c108de2
	add      r0, r4, #0xa             ; 02012960 0a0084e2
	mov      r2, #6                   ; 02012964 0620a0e3
	strh     r6, [sp]                 ; 02012968 b060cde1
	strh     lr, [sp, #2]             ; 0201296C b2e0cde1
	str      ip, [sp, #4]             ; 02012970 04c08de5
	strh     r5, [sp, #8]             ; 02012974 b850cde1
	strh     r3, [sp, #0xa]           ; 02012978 ba30cde1
	bl       MiCpuCopy8               ; 0201297C dfd5ffeb
	ldrh     ip, [r4, #0x10]          ; 02012980 b0c1d4e1
	ldrh     r5, [r4, #0x34]          ; 02012984 b453d4e1
	ldrh     r3, [r4, #0x12]          ; 02012988 b231d4e1
	add      r1, sp, #0x16            ; 0201298C 16108de2
	add      r0, r4, #0x14            ; 02012990 140084e2
	mov      r2, #0x20                ; 02012994 2020a0e3
	strh     ip, [sp, #0x12]          ; 02012998 b2c1cde1
	strh     r5, [sp, #0x36]          ; 0201299C b653cde1
	strh     r3, [sp, #0x14]          ; 020129A0 b431cde1
	bl       MiCpuCopy8               ; 020129A4 d5d5ffeb
	add      r0, sp, #0               ; 020129A8 00008de2
	mov      r1, #0x3c                ; 020129AC 3c10a0e3
	bl       Sub_020116B4             ; 020129B0 3ffbffeb
	cmp      r0, #0                   ; 020129B4 000050e3
	moveq    r0, #2                   ; 020129B8 0200a003
	add      sp, sp, #0x3c            ; 020129BC 3cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020129C0 7880bde8


Sub_020129C4::
; General logic (not yet identified)
; arm at 0x020129C4, 0x44 bytes
; calls: CacheMpu_02011794, Sub_02011590, Sub_02011608
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020129C4 38402de9
	mov      r5, r0                   ; 020129C8 0050a0e1
	mov      r0, #1                   ; 020129CC 0100a0e3
	mov      r1, #5                   ; 020129D0 0510a0e3
	bl       CacheMpu_02011794        ; 020129D4 6efbffeb
	cmp      r0, #0                   ; 020129D8 000050e3
	popne    {r3, r4, r5, pc}         ; 020129DC 3880bd18
	mov      r4, #0xb                 ; 020129E0 0b40a0e3
	mov      r0, r4                   ; 020129E4 0400a0e1
	mov      r1, r5                   ; 020129E8 0510a0e1
	bl       Sub_02011590             ; 020129EC e7faffeb
	mov      r0, r4                   ; 020129F0 0400a0e1
	mov      r1, #0                   ; 020129F4 0010a0e3
	bl       Sub_02011608             ; 020129F8 02fbffeb
	cmp      r0, #0                   ; 020129FC 000050e3
	moveq    r0, #2                   ; 02012A00 0200a003
	pop      {r3, r4, r5, pc}         ; 02012A04 3880bde8


Sub_02012A08::
; General logic (not yet identified)
; arm at 0x02012A08, 0xCC bytes
; calls: CacheMpu_02011794, CacheMpu_02006138, Thunk_02011724, Sub_02011590, MiCpuCopy8, MiCpuFill8, Sub_020116B4
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02012A08 f8432de9
	sub      sp, sp, #0x28            ; 02012A0C 28d04de2
	mov      r7, r0                   ; 02012A10 0070a0e1
	mov      r6, r1                   ; 02012A14 0160a0e1
	mov      r0, #1                   ; 02012A18 0100a0e3
	mov      r1, #2                   ; 02012A1C 0210a0e3
	mov      r5, r2                   ; 02012A20 0250a0e1
	mov      r4, r3                   ; 02012A24 0340a0e1
	bl       CacheMpu_02011794        ; 02012A28 59fbffeb
	cmp      r0, #0                   ; 02012A2C 000050e3
	addne    sp, sp, #0x28            ; 02012A30 28d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02012A34 f883bd18
	cmp      r6, #0                   ; 02012A38 000056e3
	addeq    sp, sp, #0x28            ; 02012A3C 28d08d02
	moveq    r0, #6                   ; 02012A40 0600a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02012A44 f883bd08
	ldrh     r1, [r6]                 ; 02012A48 b010d6e1
	mov      r0, r6                   ; 02012A4C 0600a0e1
	lsl      r1, r1, #1               ; 02012A50 8110a0e1
	bl       CacheMpu_02006138        ; 02012A54 b7cdffeb
	bl       Thunk_02011724           ; 02012A58 31fbffeb
	add      r1, r0, #0x100           ; 02012A5C 011c80e2
	mov      sb, #0                   ; 02012A60 0090a0e3
	strh     sb, [r1, #0x50]          ; 02012A64 b095c1e1
	mov      r8, #0xc                 ; 02012A68 0c80a0e3
	str      sb, [r0, #0x14c]         ; 02012A6C 4c9180e5
	mov      r0, r8                   ; 02012A70 0800a0e1
	mov      r1, r7                   ; 02012A74 0710a0e1
	bl       Sub_02011590             ; 02012A78 c4faffeb
	strh     r8, [sp]                 ; 02012A7C b080cde1
	str      r6, [sp, #4]             ; 02012A80 04608de5
	cmp      r5, #0                   ; 02012A84 000055e3
	mov      r2, #0x18                ; 02012A88 1820a0e3
	beq      .loc_02012AA0            ; 02012A8C 0300000a
	add      r1, sp, #8               ; 02012A90 08108de2
	mov      r0, r5                   ; 02012A94 0500a0e1
	bl       MiCpuCopy8               ; 02012A98 98d5ffeb
	b        .loc_02012AAC            ; 02012A9C 020000ea
.loc_02012AA0:
	add      r0, sp, #8               ; 02012AA0 08008de2
	mov      r1, sb                   ; 02012AA4 0910a0e1
	bl       MiCpuFill8               ; 02012AA8 36d5ffeb
.loc_02012AAC:
	ldrh     r2, [sp, #0x48]          ; 02012AAC b824dde1
	add      r0, sp, #0               ; 02012AB0 00008de2
	mov      r1, #0x28                ; 02012AB4 2810a0e3
	str      r4, [sp, #0x20]          ; 02012AB8 20408de5
	strh     r2, [sp, #0x26]          ; 02012ABC b622cde1
	bl       Sub_020116B4             ; 02012AC0 fbfaffeb
	cmp      r0, #0                   ; 02012AC4 000050e3
	moveq    r0, #2                   ; 02012AC8 0200a003
	add      sp, sp, #0x28            ; 02012ACC 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02012AD0 f883bde8


Sub_02012AD4::
; General logic (not yet identified)
; arm at 0x02012AD4, 0xF0 bytes
; calls: Thunk_02011724, CacheMpu_02011794, DcacheInvalidateRange, Sub_02011590, Sub_02011608
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02012AD4 f8402de9
	sub      sp, sp, #8               ; 02012AD8 08d04de2
	mov      r5, r0                   ; 02012ADC 0050a0e1
	mov      r4, r1                   ; 02012AE0 0140a0e1
	bl       Thunk_02011724           ; 02012AE4 0efbffeb
	mov      r1, #0xa                 ; 02012AE8 0a10a0e3
	mov      r7, r0                   ; 02012AEC 0070a0e1
	str      r1, [sp]                 ; 02012AF0 00108de5
	mov      r6, #0xb                 ; 02012AF4 0b60a0e3
	mov      r0, #5                   ; 02012AF8 0500a0e3
	mov      r1, #7                   ; 02012AFC 0710a0e3
	mov      r2, #9                   ; 02012B00 0920a0e3
	mov      r3, #8                   ; 02012B04 0830a0e3
	str      r6, [sp, #4]             ; 02012B08 04608de5
	bl       CacheMpu_02011794        ; 02012B0C 20fbffeb
	cmp      r0, #0                   ; 02012B10 000050e3
	addne    sp, sp, #8               ; 02012B14 08d08d12
	popne    {r3, r4, r5, r6, r7, pc} ; 02012B18 f880bd18
	ldr      r1, [r7, #4]             ; 02012B1C 041097e5
	ldrh     r0, [r1]                 ; 02012B20 b000d1e1
	cmp      r0, #7                   ; 02012B24 070050e3
	beq      .loc_02012B34            ; 02012B28 0100000a
	cmp      r0, #9                   ; 02012B2C 090050e3
	bne      .loc_02012B84            ; 02012B30 1300001a
.loc_02012B34:
	cmp      r4, #1                   ; 02012B34 010054e3
	blo      .loc_02012B44            ; 02012B38 0100003a
	cmp      r4, #0xf                 ; 02012B3C 0f0054e3
	bls      .loc_02012B50            ; 02012B40 0200009a
.loc_02012B44:
	add      sp, sp, #8               ; 02012B44 08d08de2
	mov      r0, #6                   ; 02012B48 0600a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02012B4C f880bde8
.loc_02012B50:
	add      r0, r1, #0x82            ; 02012B50 820081e2
	add      r0, r0, #0x100           ; 02012B54 010c80e2
	mov      r1, #2                   ; 02012B58 0210a0e3
	bl       DcacheInvalidateRange    ; 02012B5C 6ecdffeb
	ldr      r0, [r7, #4]             ; 02012B60 040097e5
	mov      r1, #1                   ; 02012B64 0110a0e3
	add      r0, r0, #0x100           ; 02012B68 010c80e2
	ldrh     r0, [r0, #0x82]          ; 02012B6C b208d0e1
	tst      r0, r1, lsl r4           ; 02012B70 110410e1
	bne      .loc_02012B94            ; 02012B74 0600001a
	add      sp, sp, #8               ; 02012B78 08d08de2
	mov      r0, #7                   ; 02012B7C 0700a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02012B80 f880bde8
.loc_02012B84:
	cmp      r4, #0                   ; 02012B84 000054e3
	addne    sp, sp, #8               ; 02012B88 08d08d12
	movne    r0, #6                   ; 02012B8C 0600a013
	popne    {r3, r4, r5, r6, r7, pc} ; 02012B90 f880bd18
.loc_02012B94:
	mov      r6, #0xd                 ; 02012B94 0d60a0e3
	mov      r0, r6                   ; 02012B98 0600a0e1
	mov      r1, r5                   ; 02012B9C 0510a0e1
	bl       Sub_02011590             ; 02012BA0 7afaffeb
	mov      r1, #1                   ; 02012BA4 0110a0e3
	lsl      r2, r1, r4               ; 02012BA8 1124a0e1
	mov      r0, r6                   ; 02012BAC 0600a0e1
	bl       Sub_02011608             ; 02012BB0 94faffeb
	cmp      r0, #0                   ; 02012BB4 000050e3
	moveq    r0, #2                   ; 02012BB8 0200a003
	add      sp, sp, #8               ; 02012BBC 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02012BC0 f880bde8


Sub_02012BC4::
; General logic (not yet identified)
; arm at 0x02012BC4, 0x180 bytes
; calls: Thunk_02011724, CacheMpu_02011794, DcacheInvalidateRange, CacheMpu_02011EE4, CacheMpu_02011E74, Sub_02011590, Memset_02007EC4, Memcpy_02007ED8 ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02012BC4 f0472de9
	sub      sp, sp, #0x40            ; 02012BC8 40d04de2
	mov      r8, r0                   ; 02012BCC 0080a0e1
	mov      r6, r1                   ; 02012BD0 0160a0e1
	mov      r5, r2                   ; 02012BD4 0250a0e1
	mov      r4, r3                   ; 02012BD8 0340a0e1
	bl       Thunk_02011724           ; 02012BDC d0faffeb
	mov      sb, #2                   ; 02012BE0 0290a0e3
	ldr      r7, [r0, #4]             ; 02012BE4 047090e5
	mov      r0, sb                   ; 02012BE8 0900a0e1
	mov      r1, #7                   ; 02012BEC 0710a0e3
	mov      r2, #8                   ; 02012BF0 0820a0e3
	bl       CacheMpu_02011794        ; 02012BF4 e6faffeb
	cmp      r0, #0                   ; 02012BF8 000050e3
	addne    sp, sp, #0x40            ; 02012BFC 40d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02012C00 f087bd18
	mov      r1, sb                   ; 02012C04 0910a0e1
	add      r0, r7, #0x188           ; 02012C08 620f87e2
	bl       DcacheInvalidateRange    ; 02012C0C 42cdffeb
	mov      r1, sb                   ; 02012C10 0910a0e1
	add      r0, r7, #0xc6            ; 02012C14 c60087e2
	bl       DcacheInvalidateRange    ; 02012C18 3fcdffeb
	add      r0, r7, #0x100           ; 02012C1C 010c87e2
	ldrh     r0, [r0, #0x88]          ; 02012C20 b808d0e1
	cmp      r0, #0                   ; 02012C24 000050e3
	ldrhne   r0, [r7, #0xc6]          ; 02012C28 b60cd711
	cmpne    r0, #1                   ; 02012C2C 01005013
	addne    sp, sp, #0x40            ; 02012C30 40d08d12
	movne    r0, #3                   ; 02012C34 0300a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02012C38 f087bd18
	add      r0, r7, #0xc             ; 02012C3C 0c0087e2
	mov      r1, #4                   ; 02012C40 0410a0e3
	bl       DcacheInvalidateRange    ; 02012C44 34cdffeb
	ldr      r0, [r7, #0xc]           ; 02012C48 0c0097e5
	cmp      r0, #1                   ; 02012C4C 010050e3
	addeq    sp, sp, #0x40            ; 02012C50 40d08d02
	moveq    r0, #3                   ; 02012C54 0300a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02012C58 f087bd08
	tst      r5, #0x3f                ; 02012C5C 3f0015e3
	addne    sp, sp, #0x40            ; 02012C60 40d08d12
	movne    r0, #6                   ; 02012C64 0600a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02012C68 f087bd18
	ldrh     sb, [sp, #0x60]          ; 02012C6C b096dde1
	tst      sb, #0x1f                ; 02012C70 1f0019e3
	addne    sp, sp, #0x40            ; 02012C74 40d08d12
	movne    r0, #6                   ; 02012C78 0600a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02012C7C f087bd18
	add      r0, r7, #0x9c            ; 02012C80 9c0087e2
	mov      r1, #2                   ; 02012C84 0210a0e3
	bl       DcacheInvalidateRange    ; 02012C88 23cdffeb
	ldrh     r0, [r7, #0x9c]          ; 02012C8C bc09d7e1
	cmp      r0, #0                   ; 02012C90 000050e3
	bne      .loc_02012CC0            ; 02012C94 0900001a
	bl       CacheMpu_02011EE4        ; 02012C98 91fcffeb
	cmp      r5, r0                   ; 02012C9C 000055e1
	addlt    sp, sp, #0x40            ; 02012CA0 40d08db2
	movlt    r0, #6                   ; 02012CA4 0600a0b3
	poplt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02012CA8 f087bdb8
	bl       CacheMpu_02011E74        ; 02012CAC 70fcffeb
	cmp      sb, r0                   ; 02012CB0 000059e1
	addlt    sp, sp, #0x40            ; 02012CB4 40d08db2
	movlt    r0, #6                   ; 02012CB8 0600a0b3
	poplt    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02012CBC f087bdb8
.loc_02012CC0:
	mov      sl, #0xe                 ; 02012CC0 0ea0a0e3
	mov      r0, sl                   ; 02012CC4 0a00a0e1
	mov      r1, r8                   ; 02012CC8 0810a0e1
	bl       Sub_02011590             ; 02012CCC 2ffaffeb
	add      r8, sp, #0               ; 02012CD0 00808de2
	mov      sb, #0                   ; 02012CD4 0090a0e3
	mov      r7, #0x40                ; 02012CD8 4070a0e3
	mov      r0, sb                   ; 02012CDC 0900a0e1
	mov      r1, r8                   ; 02012CE0 0810a0e1
	mov      r2, r7                   ; 02012CE4 0720a0e1
	bl       Memset_02007EC4          ; 02012CE8 75d4ffeb
	ldrh     r3, [sp, #0x60]          ; 02012CEC b036dde1
	lsr      r5, r5, #1               ; 02012CF0 a550a0e1
	add      r1, sp, #0x14            ; 02012CF4 14108de2
	mov      r0, sb                   ; 02012CF8 0900a0e1
	mov      r2, #0x1c                ; 02012CFC 1c20a0e3
	strh     sl, [sp]                 ; 02012D00 b0a0cde1
	str      r6, [sp, #4]             ; 02012D04 04608de5
	str      r5, [sp, #8]             ; 02012D08 08508de5
	str      r4, [sp, #0xc]           ; 02012D0C 0c408de5
	str      r3, [sp, #0x10]          ; 02012D10 10308de5
	bl       Memset_02007EC4          ; 02012D14 6ad4ffeb
	ldr      r0, [sp, #0x64]          ; 02012D18 64009de5
	add      r1, sp, #0x30            ; 02012D1C 30108de2
	mov      r2, #0x10                ; 02012D20 1020a0e3
	bl       Memcpy_02007ED8          ; 02012D24 6bd4ffeb
	mov      r0, r8                   ; 02012D28 0800a0e1
	mov      r1, r7                   ; 02012D2C 0710a0e1
	bl       Sub_020116B4             ; 02012D30 5ffaffeb
	cmp      r0, #0                   ; 02012D34 000050e3
	moveq    r0, #2                   ; 02012D38 0200a003
	add      sp, sp, #0x40            ; 02012D3C 40d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02012D40 f087bde8


Sub_02012D44::
; General logic (not yet identified)
; arm at 0x02012D44, 0xA4 bytes
; calls: Memset_02007EC4, Sub_02012BC4
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02012D44 f0412de9
	sub      sp, sp, #0x18            ; 02012D48 18d04de2
	mov      r7, r1                   ; 02012D4C 0170a0e1
	mov      r8, r0                   ; 02012D50 0080a0e1
	mov      r6, r2                   ; 02012D54 0260a0e1
	add      r1, sp, #8               ; 02012D58 08108de2
	mov      r0, #0                   ; 02012D5C 0000a0e3
	mov      r2, #0x10                ; 02012D60 1020a0e3
	mov      r5, r3                   ; 02012D64 0350a0e1
	ldr      r4, [sp, #0x34]          ; 02012D68 34409de5
	bl       Memset_02007EC4          ; 02012D6C 54d4ffeb
	ldr      r1, [sp, #0x48]          ; 02012D70 48109de5
	ldrh     ip, [sp, #0x38]          ; 02012D74 b8c3dde1
	ldr      r0, [sp, #0x44]          ; 02012D78 44009de5
	ldr      lr, [pc, #0x60]          ; 02012D7C 60e09fe5
	ldr      r3, [sp, #0x3c]          ; 02012D80 3c309de5
	ldr      r2, [sp, #0x40]          ; 02012D84 40209de5
	strb     r1, [sp, #0x16]          ; 02012D88 1610cde5
	cmp      r0, #0                   ; 02012D8C 000050e3
	cmpne    r4, #0                   ; 02012D90 00005413
	strb     r3, [sp, #0x14]          ; 02012D94 1430cde5
	strb     r2, [sp, #0x15]          ; 02012D98 1520cde5
	ldrh     r1, [sp, #0x30]          ; 02012D9C b013dde1
	str      lr, [sp, #8]             ; 02012DA0 08e08de5
	orrne    r0, lr, #4               ; 02012DA4 04008e13
	strne    r0, [sp, #8]             ; 02012DA8 08008d15
	strh     ip, [sp, #0x12]          ; 02012DAC b2c1cde1
	strh     r4, [sp, #0xc]           ; 02012DB0 bc40cde1
	strh     r4, [sp, #0xe]           ; 02012DB4 be40cde1
	strhne   r4, [sp, #0x10]          ; 02012DB8 b041cd11
	str      r1, [sp]                 ; 02012DBC 00108de5
	add      r4, sp, #8               ; 02012DC0 08408de2
	mov      r0, r8                   ; 02012DC4 0800a0e1
	mov      r1, r7                   ; 02012DC8 0710a0e1
	mov      r2, r6                   ; 02012DCC 0620a0e1
	mov      r3, r5                   ; 02012DD0 0530a0e1
	str      r4, [sp, #4]             ; 02012DD4 04408de5
	bl       Sub_02012BC4             ; 02012DD8 79ffffeb
	add      sp, sp, #0x18            ; 02012DDC 18d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02012DE0 f081bde8
	.word    0x00001E03          ; 02012DE4


Sub_02012DE8::
; General logic (not yet identified)
; arm at 0x02012DE8, 0x68 bytes
; calls: Memset_02007EC4, Sub_02012BC4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02012DE8 f0412de9
	sub      sp, sp, #0x18            ; 02012DEC 18d04de2
	add      r4, sp, #8               ; 02012DF0 08408de2
	mov      r8, r0                   ; 02012DF4 0080a0e1
	mov      r7, r1                   ; 02012DF8 0170a0e1
	mov      r6, r2                   ; 02012DFC 0260a0e1
	mov      r1, r4                   ; 02012E00 0410a0e1
	mov      r0, #0                   ; 02012E04 0000a0e3
	mov      r2, #0x10                ; 02012E08 1020a0e3
	mov      r5, r3                   ; 02012E0C 0350a0e1
	bl       Memset_02007EC4          ; 02012E10 2bd4ffeb
	ldrh     ip, [sp, #0x34]          ; 02012E14 b4c3dde1
	mov      r0, r8                   ; 02012E18 0800a0e1
	mov      r1, r7                   ; 02012E1C 0710a0e1
	strh     ip, [sp, #0xc]           ; 02012E20 bcc0cde1
	strh     ip, [sp, #0xe]           ; 02012E24 bec0cde1
	mov      ip, #3                   ; 02012E28 03c0a0e3
	str      ip, [sp, #8]             ; 02012E2C 08c08de5
	ldrh     ip, [sp, #0x30]          ; 02012E30 b0c3dde1
	mov      r2, r6                   ; 02012E34 0620a0e1
	mov      r3, r5                   ; 02012E38 0530a0e1
	str      ip, [sp]                 ; 02012E3C 00c08de5
	str      r4, [sp, #4]             ; 02012E40 04408de5
	bl       Sub_02012BC4             ; 02012E44 5effffeb
	add      sp, sp, #0x18            ; 02012E48 18d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02012E4C f081bde8


Sub_02012E50::
; General logic (not yet identified)
; arm at 0x02012E50, 0x138 bytes
; calls: Thunk_02011724, CacheMpu_02011794, DcacheInvalidateRange, CacheMpu_02006138, Sub_02011608
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02012E50 f8472de9
	sub      sp, sp, #0x14            ; 02012E54 14d04de2
	mov      r8, r0                   ; 02012E58 0080a0e1
	mov      r7, r1                   ; 02012E5C 0170a0e1
	mov      r6, r2                   ; 02012E60 0260a0e1
	mov      r5, r3                   ; 02012E64 0350a0e1
	mov      sl, #1                   ; 02012E68 01a0a0e3
	bl       Thunk_02011724           ; 02012E6C 2cfaffeb
	mov      sb, #2                   ; 02012E70 0290a0e3
	ldr      r4, [r0, #4]             ; 02012E74 044090e5
	mov      r0, sb                   ; 02012E78 0900a0e1
	mov      r1, #9                   ; 02012E7C 0910a0e3
	mov      r2, #0xa                 ; 02012E80 0a20a0e3
	bl       CacheMpu_02011794        ; 02012E84 42faffeb
	cmp      r0, #0                   ; 02012E88 000050e3
	addne    sp, sp, #0x14            ; 02012E8C 14d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02012E90 f887bd18
	mov      r1, sb                   ; 02012E94 0910a0e1
	add      r0, r4, #0x188           ; 02012E98 620f84e2
	bl       DcacheInvalidateRange    ; 02012E9C 9eccffeb
	add      r0, r4, #0x100           ; 02012EA0 010c84e2
	ldrh     r0, [r0, #0x88]          ; 02012EA4 b808d0e1
	cmp      r0, #0                   ; 02012EA8 000050e3
	bne      .loc_02012ED4            ; 02012EAC 0800001a
	add      r0, r4, #0x82            ; 02012EB0 820084e2
	mov      r1, sb                   ; 02012EB4 0910a0e1
	add      r0, r0, #0x100           ; 02012EB8 010c80e2
	bl       DcacheInvalidateRange    ; 02012EBC 96ccffeb
	add      r2, r4, #0x100           ; 02012EC0 012c84e2
	mov      r1, sb                   ; 02012EC4 0910a0e1
	add      r0, r4, #0x86            ; 02012EC8 860084e2
	ldrh     sl, [r2, #0x82]          ; 02012ECC b2a8d2e1
	bl       DcacheInvalidateRange    ; 02012ED0 91ccffeb
.loc_02012ED4:
	cmp      r6, #0                   ; 02012ED4 000056e3
	addeq    sp, sp, #0x14            ; 02012ED8 14d08d02
	moveq    r0, #6                   ; 02012EDC 0600a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02012EE0 f887bd08
	cmp      sl, #0                   ; 02012EE4 00005ae3
	addeq    sp, sp, #0x14            ; 02012EE8 14d08d02
	moveq    r0, #7                   ; 02012EEC 0700a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02012EF0 f887bd08
	mov      sb, #2                   ; 02012EF4 0290a0e3
	mov      r1, sb                   ; 02012EF8 0910a0e1
	add      r0, r4, #0x7c            ; 02012EFC 7c0084e2
	bl       DcacheInvalidateRange    ; 02012F00 85ccffeb
	ldr      r0, [r4, #0x7c]          ; 02012F04 7c0094e5
	cmp      r6, r0                   ; 02012F08 000056e1
	addeq    sp, sp, #0x14            ; 02012F0C 14d08d02
	moveq    r0, #6                   ; 02012F10 0600a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02012F14 f887bd08
	cmp      r5, #0x200               ; 02012F18 020c55e3
	addhi    sp, sp, #0x14            ; 02012F1C 14d08d82
	movhi    r0, #6                   ; 02012F20 0600a083
	pophi    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02012F24 f887bd88
	cmp      r5, #0                   ; 02012F28 000055e3
	addeq    sp, sp, #0x14            ; 02012F2C 14d08d02
	moveq    r0, #6                   ; 02012F30 0600a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02012F34 f887bd08
	mov      r0, r6                   ; 02012F38 0600a0e1
	mov      r1, r5                   ; 02012F3C 0510a0e1
	bl       CacheMpu_02006138        ; 02012F40 7cccffeb
	ldrh     r2, [sp, #0x38]          ; 02012F44 b823dde1
	ldrh     r1, [sp, #0x3c]          ; 02012F48 bc13dde1
	ldrh     r0, [sp, #0x40]          ; 02012F4C b004dde1
	str      r2, [sp]                 ; 02012F50 00208de5
	str      r1, [sp, #4]             ; 02012F54 04108de5
	str      r0, [sp, #8]             ; 02012F58 08008de5
	str      r8, [sp, #0xc]           ; 02012F5C 0c808de5
	mov      r2, r6                   ; 02012F60 0620a0e1
	mov      r3, r5                   ; 02012F64 0530a0e1
	mov      r0, #0xf                 ; 02012F68 0f00a0e3
	mov      r1, #7                   ; 02012F6C 0710a0e3
	str      r7, [sp, #0x10]          ; 02012F70 10708de5
	bl       Sub_02011608             ; 02012F74 a3f9ffeb
	cmp      r0, #0                   ; 02012F78 000050e3
	moveq    r0, sb                   ; 02012F7C 0900a001
	add      sp, sp, #0x14            ; 02012F80 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02012F84 f887bde8


Sub_02012F88::
; General logic (not yet identified)
; arm at 0x02012F88, 0x78 bytes
; calls: Thunk_02011724, CacheMpu_02011794, DcacheInvalidateRange, Sub_02011590, Sub_02011608
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02012F88 70402de9
	mov      r6, r0                   ; 02012F8C 0060a0e1
	bl       Thunk_02011724           ; 02012F90 e3f9ffeb
	mov      r5, #2                   ; 02012F94 0250a0e3
	mov      r4, r0                   ; 02012F98 0040a0e1
	mov      r0, r5                   ; 02012F9C 0500a0e1
	mov      r1, #9                   ; 02012FA0 0910a0e3
	mov      r2, #0xa                 ; 02012FA4 0a20a0e3
	bl       CacheMpu_02011794        ; 02012FA8 f9f9ffeb
	cmp      r0, #0                   ; 02012FAC 000050e3
	popne    {r4, r5, r6, pc}         ; 02012FB0 7080bd18
	ldr      r0, [r4, #4]             ; 02012FB4 040094e5
	mov      r1, #4                   ; 02012FB8 0410a0e3
	add      r0, r0, #0xc             ; 02012FBC 0c0080e2
	bl       DcacheInvalidateRange    ; 02012FC0 55ccffeb
	ldr      r0, [r4, #4]             ; 02012FC4 040094e5
	ldr      r0, [r0, #0xc]           ; 02012FC8 0c0090e5
	cmp      r0, #0                   ; 02012FCC 000050e3
	moveq    r0, #3                   ; 02012FD0 0300a003
	popeq    {r4, r5, r6, pc}         ; 02012FD4 7080bd08
	mov      r4, #0x10                ; 02012FD8 1040a0e3
	mov      r0, r4                   ; 02012FDC 0400a0e1
	mov      r1, r6                   ; 02012FE0 0610a0e1
	bl       Sub_02011590             ; 02012FE4 69f9ffeb
	mov      r0, r4                   ; 02012FE8 0400a0e1
	mov      r1, #0                   ; 02012FEC 0010a0e3
	bl       Sub_02011608             ; 02012FF0 84f9ffeb
	cmp      r0, #0                   ; 02012FF4 000050e3
	moveq    r0, r5                   ; 02012FF8 0500a001
	pop      {r4, r5, r6, pc}         ; 02012FFC 7080bde8


Sub_02013000::
; General logic (not yet identified)
; arm at 0x02013000, 0xA8 bytes
; calls: Thunk_02011724, CacheMpu_02011794, DcacheInvalidateRange, CacheMpu_02006138, Sub_02011590, Sub_02011608
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02013000 f8402de9
	mov      r6, r0                   ; 02013004 0060a0e1
	mov      r5, r1                   ; 02013008 0150a0e1
	mov      r4, r2                   ; 0201300C 0240a0e1
	bl       Thunk_02011724           ; 02013010 c3f9ffeb
	mov      r7, r0                   ; 02013014 0070a0e1
	mov      r0, #1                   ; 02013018 0100a0e3
	mov      r1, #8                   ; 0201301C 0810a0e3
	bl       CacheMpu_02011794        ; 02013020 dbf9ffeb
	cmp      r0, #0                   ; 02013024 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02013028 f880bd18
	ldr      r0, [r7, #4]             ; 0201302C 040097e5
	mov      r1, #4                   ; 02013030 0410a0e3
	add      r0, r0, #0x10            ; 02013034 100080e2
	bl       DcacheInvalidateRange    ; 02013038 37ccffeb
	ldr      r0, [r7, #4]             ; 0201303C 040097e5
	ldr      r0, [r0, #0x10]          ; 02013040 100090e5
	cmp      r0, #1                   ; 02013044 010050e3
	moveq    r0, #3                   ; 02013048 0300a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0201304C f880bd08
	cmp      r4, #0x10                ; 02013050 100054e3
	movlo    r0, #6                   ; 02013054 0600a033
	poplo    {r3, r4, r5, r6, r7, pc} ; 02013058 f880bd38
	cmp      r5, #0                   ; 0201305C 000055e3
	moveq    r0, #6                   ; 02013060 0600a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02013064 f880bd08
	mov      r0, r5                   ; 02013068 0500a0e1
	mov      r1, r4                   ; 0201306C 0410a0e1
	bl       CacheMpu_02006138        ; 02013070 30ccffeb
	mov      r7, #0x11                ; 02013074 1170a0e3
	mov      r0, r7                   ; 02013078 0700a0e1
	mov      r1, r6                   ; 0201307C 0610a0e1
	bl       Sub_02011590             ; 02013080 42f9ffeb
	mov      r6, #2                   ; 02013084 0260a0e3
	mov      r0, r7                   ; 02013088 0700a0e1
	mov      r1, r6                   ; 0201308C 0610a0e1
	mov      r2, r5                   ; 02013090 0520a0e1
	mov      r3, r4                   ; 02013094 0430a0e1
	bl       Sub_02011608             ; 02013098 5af9ffeb
	cmp      r0, #0                   ; 0201309C 000050e3
	moveq    r0, r6                   ; 020130A0 0600a001
	pop      {r3, r4, r5, r6, r7, pc} ; 020130A4 f880bde8


Sub_020130A8::
; General logic (not yet identified)
; arm at 0x020130A8, 0xD0 bytes
; calls: Thunk_02011724, CacheMpu_02011794, DcacheInvalidateRange, CacheMpu_02006138, Sub_02011590, MiCpuCopy8, Sub_02011608
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020130A8 f8432de9
	sub      sp, sp, #0x10            ; 020130AC 10d04de2
	mov      r8, r0                   ; 020130B0 0080a0e1
	mov      r7, r1                   ; 020130B4 0170a0e1
	mov      r6, r2                   ; 020130B8 0260a0e1
	mov      r5, r3                   ; 020130BC 0350a0e1
	bl       Thunk_02011724           ; 020130C0 97f9ffeb
	mov      sb, r0                   ; 020130C4 0090a0e1
	mov      r0, #1                   ; 020130C8 0100a0e3
	mov      r1, #0xb                 ; 020130CC 0b10a0e3
	bl       CacheMpu_02011794        ; 020130D0 aff9ffeb
	cmp      r0, #0                   ; 020130D4 000050e3
	addne    sp, sp, #0x10            ; 020130D8 10d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020130DC f883bd18
	ldr      r0, [sb, #4]             ; 020130E0 040099e5
	mov      r4, #4                   ; 020130E4 0440a0e3
	mov      r1, r4                   ; 020130E8 0410a0e1
	add      r0, r0, #0x10            ; 020130EC 100080e2
	bl       DcacheInvalidateRange    ; 020130F0 09ccffeb
	ldr      r0, [sb, #4]             ; 020130F4 040099e5
	ldr      r0, [r0, #0x10]          ; 020130F8 100090e5
	cmp      r0, #0                   ; 020130FC 000050e3
	addeq    sp, sp, #0x10            ; 02013100 10d08d02
	moveq    r0, #3                   ; 02013104 0300a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02013108 f883bd08
	add      r0, r4, #0x5e0           ; 0201310C 5e0e84e2
	cmp      r5, r0                   ; 02013110 000055e1
	addhi    sp, sp, #0x10            ; 02013114 10d08d82
	movhi    r0, #6                   ; 02013118 0600a083
	pophi    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0201311C f883bd88
	mov      r0, r6                   ; 02013120 0600a0e1
	mov      r1, r5                   ; 02013124 0510a0e1
	bl       CacheMpu_02006138        ; 02013128 02ccffeb
	mov      sb, #0x12                ; 0201312C 1290a0e3
	mov      r0, sb                   ; 02013130 0900a0e1
	mov      r1, r8                   ; 02013134 0810a0e1
	bl       Sub_02011590             ; 02013138 14f9ffeb
	add      r1, sp, #8               ; 0201313C 08108de2
	mov      r0, r7                   ; 02013140 0700a0e1
	mov      r2, #6                   ; 02013144 0620a0e3
	bl       MiCpuCopy8               ; 02013148 ecd3ffeb
	str      r6, [sp]                 ; 0201314C 00608de5
	str      r5, [sp, #4]             ; 02013150 04508de5
	ldr      r2, [sp, #8]             ; 02013154 08209de5
	ldr      r3, [sp, #0xc]           ; 02013158 0c309de5
	mov      r0, sb                   ; 0201315C 0900a0e1
	mov      r1, r4                   ; 02013160 0410a0e1
	bl       Sub_02011608             ; 02013164 27f9ffeb
	cmp      r0, #0                   ; 02013168 000050e3
	moveq    r0, #2                   ; 0201316C 0200a003
	add      sp, sp, #0x10            ; 02013170 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02013174 f883bde8


Sub_02013178::
; General logic (not yet identified)
; arm at 0x02013178, 0x70 bytes
; calls: Thunk_02011724, CacheMpu_02011794, DcacheInvalidateRange, Sub_02011590, Sub_02011608
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02013178 38402de9
	mov      r5, r0                   ; 0201317C 0050a0e1
	bl       Thunk_02011724           ; 02013180 67f9ffeb
	mov      r4, r0                   ; 02013184 0040a0e1
	mov      r0, #1                   ; 02013188 0100a0e3
	mov      r1, #0xb                 ; 0201318C 0b10a0e3
	bl       CacheMpu_02011794        ; 02013190 7ff9ffeb
	cmp      r0, #0                   ; 02013194 000050e3
	popne    {r3, r4, r5, pc}         ; 02013198 3880bd18
	ldr      r0, [r4, #4]             ; 0201319C 040094e5
	mov      r1, #4                   ; 020131A0 0410a0e3
	add      r0, r0, #0x10            ; 020131A4 100080e2
	bl       DcacheInvalidateRange    ; 020131A8 dbcbffeb
	ldr      r0, [r4, #4]             ; 020131AC 040094e5
	ldr      r0, [r0, #0x10]          ; 020131B0 100090e5
	cmp      r0, #0                   ; 020131B4 000050e3
	moveq    r0, #3                   ; 020131B8 0300a003
	popeq    {r3, r4, r5, pc}         ; 020131BC 3880bd08
	mov      r4, #0x13                ; 020131C0 1340a0e3
	mov      r0, r4                   ; 020131C4 0400a0e1
	mov      r1, r5                   ; 020131C8 0510a0e1
	bl       Sub_02011590             ; 020131CC eff8ffeb
	mov      r0, r4                   ; 020131D0 0400a0e1
	mov      r1, #0                   ; 020131D4 0010a0e3
	bl       Sub_02011608             ; 020131D8 0af9ffeb
	cmp      r0, #0                   ; 020131DC 000050e3
	moveq    r0, #2                   ; 020131E0 0200a003
	pop      {r3, r4, r5, pc}         ; 020131E4 3880bde8


Sub_020131E8::
; Uses multiply instructions
; Contains a loop
; arm at 0x020131E8, 0x240 bytes
; calls: CacheMpu_02011794, Sub_02011C54, Sub_02011C84, Memcpy_02007EF0, Sub_0201981C, Sub_02011D4C, Sub_02012E50
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020131E8 f04f2de9
	sub      sp, sp, #0xc             ; 020131EC 0cd04de2
	mov      sl, r0                   ; 020131F0 00a0a0e1
	mov      sb, r1                   ; 020131F4 0190a0e1
	mov      r6, r2                   ; 020131F8 0260a0e1
	mov      r0, #2                   ; 020131FC 0200a0e3
	mov      r1, #9                   ; 02013200 0910a0e3
	mov      r2, #0xa                 ; 02013204 0a20a0e3
	mov      r5, r3                   ; 02013208 0350a0e1
	mov      r8, #1                   ; 0201320C 0180a0e3
	bl       CacheMpu_02011794        ; 02013210 5ff9ffeb
	cmp      r0, #0                   ; 02013214 000050e3
	addne    sp, sp, #0xc             ; 02013218 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0201321C f08fbd18
	cmp      sl, #0                   ; 02013220 00005ae3
	addeq    sp, sp, #0xc             ; 02013224 0cd08d02
	moveq    r0, #6                   ; 02013228 0600a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0201322C f08fbd08
	cmp      sb, #0x10                ; 02013230 100059e3
	addhs    sp, sp, #0xc             ; 02013234 0cd08d22
	movhs    r0, #6                   ; 02013238 0600a023
	pophs    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0201323C f08fbd28
	cmp      r6, #0                   ; 02013240 000056e3
	addeq    sp, sp, #0xc             ; 02013244 0cd08d02
	moveq    r0, #6                   ; 02013248 0600a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0201324C f08fbd08
	bl       Sub_02011C54             ; 02013250 7ffaffeb
	movs     fp, r0                   ; 02013254 00b0b0e1
	bne      .loc_02013264            ; 02013258 0100001a
	bl       Sub_02011C84             ; 0201325C 88faffeb
	mov      r8, r0                   ; 02013260 0080a0e1
.loc_02013264:
	mov      r4, #0                   ; 02013264 0040a0e3
	mov      r0, r4                   ; 02013268 0400a0e1
	mov      r1, sl                   ; 0201326C 0a10a0e1
	mov      r2, #0x820               ; 02013270 822ea0e3
	bl       Memcpy_02007EF0          ; 02013274 1dd3ffeb
	add      r0, sl, #0x800           ; 02013278 020b8ae2
	ldr      r1, [sp, #0x30]          ; 0201327C 30109de5
	mov      r7, #1                   ; 02013280 0170a0e3
	cmp      r1, #0                   ; 02013284 000051e3
	strh     r4, [r0, #8]             ; 02013288 b840c0e1
	strh     r4, [r0, #0xa]           ; 0201328C ba40c0e1
	strh     r4, [r0, #0xc]           ; 02013290 bc40c0e1
	strh     r4, [r0, #0xe]           ; 02013294 be40c0e1
	strh     r5, [r0, #0x10]          ; 02013298 b051c0e1
	strh     sb, [r0, #0x16]          ; 0201329C b691c0e1
	lsl      r0, r7, fp               ; 020132A0 170ba0e1
	lsl      r0, r0, #0x10            ; 020132A4 0008a0e1
	movne    r4, #1                   ; 020132A8 0140a013
	add      r1, sl, #0x800           ; 020132AC 021b8ae2
	orr      r0, r6, r0, lsr #16      ; 020132B0 200886e1
	strh     r4, [r1, #0x18]          ; 020132B4 b841c1e1
	strh     r0, [r1, #0xe]           ; 020132B8 be00c1e1
	bl       Sub_0201981C             ; 020132BC 561900eb
	add      r3, sl, #0x800           ; 020132C0 023b8ae2
	mul      r1, r5, r0               ; 020132C4 950001e0
	strh     r1, [r3, #0x14]          ; 020132C8 b411c3e1
	ldrh     r1, [r3, #0x14]          ; 020132CC b411d3e1
	strh     r0, [r3, #0x12]          ; 020132D0 b201c3e1
	cmp      r1, #0x1fc               ; 020132D4 7f0f51e3
	movhi    r0, #0                   ; 020132D8 0000a083
	strhhi   r0, [r3, #0xe]           ; 020132DC be00c381
	addhi    sp, sp, #0xc             ; 020132E0 0cd08d82
	movhi    r0, #6                   ; 020132E4 0600a083
	pophi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020132E8 f08fbd88
	add      r0, r1, #4               ; 020132EC 040081e2
	strh     r0, [r3, #0x14]          ; 020132F0 b401c3e1
	strh     r7, [r3, #0x1c]          ; 020132F4 bc71c3e1
	cmp      fp, #0                   ; 020132F8 00005be3
	bne      .loc_020133F4            ; 020132FC 3c00001a
	orr      r4, r8, #1               ; 02013300 014088e3
	mov      r2, #0                   ; 02013304 0020a0e3
.loc_02013308:
	ldrh     r1, [r3, #0xe]           ; 02013308 be10d3e1
	lsl      r0, r2, #9               ; 0201330C 8204a0e1
	add      r2, r2, #1               ; 02013310 012082e2
	and      r1, r1, r4               ; 02013314 041001e0
	strh     r1, [sl, r0]             ; 02013318 b0108ae1
	cmp      r2, #4                   ; 0201331C 040052e3
	blt      .loc_02013308            ; 02013320 f8ffffba
	; func pointer
	ldr      r1, [pc, #0xec]          ; 02013324 ec109fe5
	mov      r0, sb                   ; 02013328 0900a0e1
	mov      r2, sl                   ; 0201332C 0a20a0e1
	bl       Sub_02011D4C             ; 02013330 85faffeb
	mov      sb, #0                   ; 02013334 0090a0e3
	add      r4, sl, #0x800           ; 02013338 024b8ae2
	mov      fp, #2                   ; 0201333C 02b0a0e3
	; func pointer
	ldr      r6, [pc, #0xd4]          ; 02013340 d4609fe5
	ldr      r5, [pc, #0xd4]          ; 02013344 d4509fe5
	b        .loc_020133D8            ; 02013348 220000ea
.loc_0201334C:
	ldrh     r2, [r4, #8]             ; 0201334C b820d4e1
	ldrh     r1, [r4, #0xe]           ; 02013350 be10d4e1
	mov      r0, r6                   ; 02013354 0600a0e1
	add      r2, r2, #1               ; 02013358 012082e2
	and      r1, r1, r8               ; 0201335C 081001e0
	and      r2, r2, #3               ; 02013360 032002e2
	lsl      r1, r1, #0x10            ; 02013364 0118a0e1
	strh     r2, [r4, #8]             ; 02013368 b820c4e1
	lsr      r1, r1, #0x10            ; 0201336C 2118a0e1
	str      r1, [sp]                 ; 02013370 00108de5
	ldrh     r3, [r4, #0x16]          ; 02013374 b631d4e1
	mov      r1, sl                   ; 02013378 0a10a0e1
	add      r2, sl, sb, lsl #9       ; 0201337C 89248ae0
	stmib    sp, {r3, r7}             ; 02013380 88008de9
	ldrh     r3, [r4, #0x14]          ; 02013384 b431d4e1
	bl       Sub_02012E50             ; 02013388 b0feffeb
	cmp      r0, #7                   ; 0201338C 070050e3
	bne      .loc_020133B4            ; 02013390 0700001a
	add      r0, sl, sb, lsl #1       ; 02013394 89008ae0
	add      r0, r0, #0x800           ; 02013398 020b80e2
	strh     r5, [r0]                 ; 0201339C b050c0e1
	ldrh     r0, [r4, #0xa]           ; 020133A0 ba00d4e1
	add      r0, r0, #1               ; 020133A4 010080e2
	and      r0, r0, #3               ; 020133A8 030000e2
	strh     r0, [r4, #0xa]           ; 020133AC ba00c4e1
	b        .loc_020133D4            ; 020133B0 070000ea
.loc_020133B4:
	cmp      r0, #0                   ; 020133B4 000050e3
	cmpne    r0, #2                   ; 020133B8 02005013
	addne    r1, sl, #0x800           ; 020133BC 021b8a12
	movne    r2, #5                   ; 020133C0 0520a013
	strhne   r2, [r1, #0x1c]          ; 020133C4 bc21c111
	addne    sp, sp, #0xc             ; 020133C8 0cd08d12
	movne    r0, r7                   ; 020133CC 0700a011
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020133D0 f08fbd18
.loc_020133D4:
	add      sb, sb, #1               ; 020133D4 019089e2
.loc_020133D8:
	ldrh     r0, [r4, #0x18]          ; 020133D8 b801d4e1
	cmp      r0, #1                   ; 020133DC 010050e3
	movne    r0, r7                   ; 020133E0 0700a011
	moveq    r0, fp                   ; 020133E4 0b00a001
	cmp      sb, r0                   ; 020133E8 000059e1
	blt      .loc_0201334C            ; 020133EC d6ffffba
	b        .loc_0201340C            ; 020133F0 050000ea
.loc_020133F4:
	; func pointer
	ldr      r1, [pc, #0x28]          ; 020133F4 28109fe5
	mov      r4, #3                   ; 020133F8 0340a0e3
	mov      r0, sb                   ; 020133FC 0900a0e1
	mov      r2, sl                   ; 02013400 0a20a0e1
	strh     r4, [r3, #0xa]           ; 02013404 ba40c3e1
	bl       Sub_02011D4C             ; 02013408 4ffaffeb
.loc_0201340C:
	mov      r0, #0                   ; 0201340C 0000a0e3
	add      sp, sp, #0xc             ; 02013410 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02013414 f08fbde8
	; func pointer -> Sub_0201387C
	.word    0x0201387C          ; 02013418
	; func pointer -> Sub_020137A4
	.word    0x020137A4          ; 0201341C
	.word    0x0000FFFF          ; 02013420
	; func pointer -> Sub_020139B0
	.word    0x020139B0          ; 02013424


Sub_02013428::
; General logic (not yet identified)
; arm at 0x02013428, 0x4C bytes
; calls: Sub_02011D4C
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02013428 38402de9
	movs     r5, r0                   ; 0201342C 0050b0e1
	moveq    r0, #6                   ; 02013430 0600a003
	popeq    {r3, r4, r5, pc}         ; 02013434 3880bd08
	add      r0, r5, #0x800           ; 02013438 020b85e2
	ldrh     r1, [r0, #0xe]           ; 0201343C be10d0e1
	cmp      r1, #0                   ; 02013440 000051e3
	moveq    r0, #3                   ; 02013444 0300a003
	popeq    {r3, r4, r5, pc}         ; 02013448 3880bd08
	ldrh     r0, [r0, #0x16]          ; 0201344C b601d0e1
	mov      r4, #0                   ; 02013450 0040a0e3
	mov      r1, r4                   ; 02013454 0410a0e1
	mov      r2, r4                   ; 02013458 0420a0e1
	bl       Sub_02011D4C             ; 0201345C 3afaffeb
	add      r1, r5, #0x800           ; 02013460 021b85e2
	mov      r0, r4                   ; 02013464 0400a0e1
	strh     r4, [r1, #0xe]           ; 02013468 be40c1e1
	strh     r4, [r1, #0x1c]          ; 0201346C bc41c1e1
	pop      {r3, r4, r5, pc}         ; 02013470 3880bde8


Sub_02013474::
; General logic (not yet identified)
; arm at 0x02013474, 0x330 bytes
; calls: CacheMpu_02011794, Sub_02011C54, Sub_02011C84, Sub_02012E50, Memcpy_02007EA8, Sub_02013B64, Sub_02013A94
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02013474 f84f2de9
	sub      sp, sp, #0x10            ; 02013478 10d04de2
	mov      sl, r0                   ; 0201347C 00a0a0e1
	mov      sb, r1                   ; 02013480 0190a0e1
	mov      r8, r2                   ; 02013484 0280a0e1
	mov      r0, #2                   ; 02013488 0200a0e3
	mov      r1, #9                   ; 0201348C 0910a0e3
	mov      r2, #0xa                 ; 02013490 0a20a0e3
	mov      r5, #0                   ; 02013494 0050a0e3
	mov      fp, #1                   ; 02013498 01b0a0e3
	bl       CacheMpu_02011794        ; 0201349C bcf8ffeb
	cmp      r0, #0                   ; 020134A0 000050e3
	addne    sp, sp, #0x10            ; 020134A4 10d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020134A8 f88fbd18
	cmp      sl, #0                   ; 020134AC 00005ae3
	addeq    sp, sp, #0x10            ; 020134B0 10d08d02
	moveq    r0, #6                   ; 020134B4 0600a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020134B8 f88fbd08
	cmp      sb, #0                   ; 020134BC 000059e3
	addeq    sp, sp, #0x10            ; 020134C0 10d08d02
	moveq    r0, #6                   ; 020134C4 0600a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020134C8 f88fbd08
	cmp      r8, #0                   ; 020134CC 000058e3
	addeq    sp, sp, #0x10            ; 020134D0 10d08d02
	moveq    r0, #6                   ; 020134D4 0600a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020134D8 f88fbd08
	bl       Sub_02011C54             ; 020134DC dcf9ffeb
	movs     r6, r0                   ; 020134E0 0060b0e1
	bne      .loc_020134F0            ; 020134E4 0100001a
	bl       Sub_02011C84             ; 020134E8 e5f9ffeb
	mov      r4, r0                   ; 020134EC 0040a0e1
.loc_020134F0:
	add      r0, sl, #0x800           ; 020134F0 020b8ae2
	ldrh     r0, [r0, #0x1c]          ; 020134F4 bc01d0e1
	cmp      r0, #5                   ; 020134F8 050050e3
	addeq    sp, sp, #0x10            ; 020134FC 10d08d02
	moveq    r0, #1                   ; 02013500 0100a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02013504 f88fbd08
	cmp      r0, #1                   ; 02013508 010050e3
	cmpne    r0, #4                   ; 0201350C 04005013
	addne    sp, sp, #0x10            ; 02013510 10d08d12
	movne    r0, #3                   ; 02013514 0300a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02013518 f88fbd18
	cmp      r6, #0                   ; 0201351C 000056e3
	mov      r7, #5                   ; 02013520 0570a0e3
	bne      .loc_020136A8            ; 02013524 5f00001a
	mov      r5, #0                   ; 02013528 0050a0e3
	str      r5, [sp, #0xc]           ; 0201352C 0c508de5
	cmp      r0, #4                   ; 02013530 040050e3
	bne      .loc_020135C8            ; 02013534 2300001a
	add      r2, sl, #0x800           ; 02013538 022b8ae2
	ldrh     r1, [r2, #0xe]           ; 0201353C be10d2e1
	ldrh     r0, [r2, #8]             ; 02013540 b800d2e1
	strh     fp, [r2, #0x1c]          ; 02013544 bcb1c2e1
	and      r1, r1, r4               ; 02013548 041001e0
	lsl      r1, r1, #0x10            ; 0201354C 0118a0e1
	lsr      r1, r1, #0x10            ; 02013550 2118a0e1
	str      r1, [sp]                 ; 02013554 00108de5
	ldrh     r1, [r2, #0x16]          ; 02013558 b611d2e1
	add      r0, r0, #3               ; 0201355C 030080e2
	and      r6, r0, #3               ; 02013560 036000e2
	stmib    sp, {r1, fp}             ; 02013564 02088de9
	ldrh     r3, [r2, #0x14]          ; 02013568 b431d2e1
	; func pointer
	ldr      r0, [pc, #0x22c]         ; 0201356C 2c029fe5
	mov      r1, sl                   ; 02013570 0a10a0e1
	add      r2, sl, r6, lsl #9       ; 02013574 86248ae0
	bl       Sub_02012E50             ; 02013578 34feffeb
	cmp      r0, #7                   ; 0201357C 070050e3
	bne      .loc_020135AC            ; 02013580 0900001a
	add      r0, sl, r6, lsl #1       ; 02013584 86008ae0
	rsb      r1, fp, #0x10000         ; 02013588 01186be2
	add      r0, r0, #0x800           ; 0201358C 020b80e2
	strh     r1, [r0]                 ; 02013590 b010c0e1
	add      r0, sl, #0x800           ; 02013594 020b8ae2
	ldrh     r1, [r0, #0xa]           ; 02013598 ba10d0e1
	add      r1, r1, #1               ; 0201359C 011081e2
	and      r1, r1, #3               ; 020135A0 031001e2
	strh     r1, [r0, #0xa]           ; 020135A4 ba10c0e1
	b        .loc_020135C8            ; 020135A8 060000ea
.loc_020135AC:
	cmp      r0, #0                   ; 020135AC 000050e3
	cmpne    r0, #2                   ; 020135B0 02005013
	addne    r1, sl, #0x800           ; 020135B4 021b8a12
	addne    sp, sp, #0x10            ; 020135B8 10d08d12
	movne    r0, fp                   ; 020135BC 0b00a011
	strhne   r7, [r1, #0x1c]          ; 020135C0 bc71c111
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020135C4 f88fbd18
.loc_020135C8:
	add      r0, sl, #0x800           ; 020135C8 020b8ae2
	ldrh     r2, [r0, #0xc]           ; 020135CC bc20d0e1
	ldrh     r1, [r0, #0xa]           ; 020135D0 ba10d0e1
	cmp      r2, r1                   ; 020135D4 010052e1
	beq      .loc_02013660            ; 020135D8 2000000a
	lsl      r5, r2, #9               ; 020135DC 8254a0e1
	ldrh     r3, [sl, r5]             ; 020135E0 b5309ae1
	mov      r1, r8                   ; 020135E4 0810a0e1
	mov      r2, #0x200               ; 020135E8 022ca0e3
	orr      r3, r3, #1               ; 020135EC 013083e3
	strh     r3, [sl, r5]             ; 020135F0 b5308ae1
	ldrh     r0, [r0, #0xc]           ; 020135F4 bc00d0e1
	add      r0, sl, r0, lsl #9       ; 020135F8 80048ae0
	bl       Memcpy_02007EA8          ; 020135FC 29d2ffeb
	add      r1, sl, #0x800           ; 02013600 021b8ae2
	ldrh     r6, [r1, #0xc]           ; 02013604 bc60d1e1
	ldrh     r2, [r1, #0x18]          ; 02013608 b821d1e1
	mov      r5, #1                   ; 0201360C 0150a0e3
	add      r0, sl, r6, lsl #1       ; 02013610 86008ae0
	add      r0, r0, #0x800           ; 02013614 020b80e2
	ldrh     r3, [r0]                 ; 02013618 b030d0e1
	add      r0, r6, #1               ; 0201361C 010086e2
	and      r0, r0, #3               ; 02013620 030000e2
	strh     r3, [r1, #0x1a]          ; 02013624 ba31c1e1
	strh     r0, [r1, #0xc]           ; 02013628 bc00c1e1
	cmp      r2, #0                   ; 0201362C 000052e3
	mov      r7, #0                   ; 02013630 0070a0e3
	bne      .loc_02013658            ; 02013634 0700001a
	cmp      r4, #0                   ; 02013638 000054e3
	beq      .loc_02013658            ; 0201363C 0500000a
	ldrh     r0, [r1, #8]             ; 02013640 b800d1e1
	lsl      r0, r0, #9               ; 02013644 8004a0e1
	ldrh     r0, [sl, r0]             ; 02013648 b0009ae1
	cmp      r0, #1                   ; 0201364C 010050e3
	streq    r5, [sp, #0xc]           ; 02013650 0c508d05
	beq      .loc_02013660            ; 02013654 0100000a
.loc_02013658:
	mov      r0, #0                   ; 02013658 0000a0e3
	str      r0, [sp, #0xc]           ; 0201365C 0c008de5
.loc_02013660:
	mov      r4, #0                   ; 02013660 0040a0e3
	mov      r0, sl                   ; 02013664 0a00a0e1
	mov      r1, r4                   ; 02013668 0410a0e1
	bl       Sub_02013B64             ; 0201366C 3c0100eb
	cmp      r5, #0                   ; 02013670 000055e3
	beq      .loc_02013794            ; 02013674 4600000a
	mov      r0, sl                   ; 02013678 0a00a0e1
	mov      r1, r4                   ; 0201367C 0410a0e1
	mov      r2, sb                   ; 02013680 0920a0e1
	bl       Sub_02013A94             ; 02013684 020100eb
	add      r0, sl, #0x800           ; 02013688 020b8ae2
	ldrh     r0, [r0, #0x18]          ; 0201368C b801d0e1
	cmp      r0, #0                   ; 02013690 000050e3
	bne      .loc_02013794            ; 02013694 3e00001a
	ldr      r1, [sp, #0xc]           ; 02013698 0c109de5
	mov      r0, sl                   ; 0201369C 0a00a0e1
	bl       Sub_02013B64             ; 020136A0 2f0100eb
	b        .loc_02013794            ; 020136A4 3a0000ea
.loc_020136A8:
	cmp      r0, #4                   ; 020136A8 040050e3
	add      r0, sl, #0x800           ; 020136AC 020b8ae2
	moveq    r5, #1                   ; 020136B0 0150a003
	strheq   r5, [r0, #0x1c]          ; 020136B4 bc51c001
	beq      .loc_02013720            ; 020136B8 1800000a
	ldrh     r1, [r0, #0xc]           ; 020136BC bc10d0e1
	ldrh     r0, [r0, #8]             ; 020136C0 b800d0e1
	cmp      r1, r0                   ; 020136C4 000051e1
	beq      .loc_02013720            ; 020136C8 1400000a
	lsl      r2, r1, #9               ; 020136CC 8124a0e1
	ldrh     r0, [sl, r2]             ; 020136D0 b2009ae1
	tst      r0, #1                   ; 020136D4 010010e3
	orreq    r0, r0, #1               ; 020136D8 01008003
	strheq   r0, [sl, r2]             ; 020136DC b2008a01
	beq      .loc_02013720            ; 020136E0 0e00000a
	mov      r1, r8                   ; 020136E4 0810a0e1
	add      r0, sl, r2               ; 020136E8 02008ae0
	mov      r2, #0x200               ; 020136EC 022ca0e3
	bl       Memcpy_02007EA8          ; 020136F0 ecd1ffeb
	add      r1, sl, #0x800           ; 020136F4 021b8ae2
	ldrh     r3, [r1, #0xc]           ; 020136F8 bc30d1e1
	mov      r7, r5                   ; 020136FC 0570a0e1
	mov      r5, #1                   ; 02013700 0150a0e3
	add      r0, sl, r3, lsl #1       ; 02013704 83008ae0
	add      r0, r0, #0x800           ; 02013708 020b80e2
	ldrh     r2, [r0]                 ; 0201370C b020d0e1
	add      r0, r3, #1               ; 02013710 010083e2
	and      r0, r0, #3               ; 02013714 030000e2
	strh     r2, [r1, #0x1a]          ; 02013718 ba21c1e1
	strh     r0, [r1, #0xc]           ; 0201371C bc00c1e1
.loc_02013720:
	cmp      r5, #0                   ; 02013720 000055e3
	beq      .loc_02013794            ; 02013724 1a00000a
	add      r0, sl, #0x800           ; 02013728 020b8ae2
	ldrh     r1, [r0, #0xa]           ; 0201372C ba10d0e1
	ldrh     r2, [r0, #0x10]          ; 02013730 b021d0e1
	mov      r0, sb                   ; 02013734 0900a0e1
	add      r5, sl, r1, lsl #9       ; 02013738 81548ae0
	add      r1, r5, #0x20            ; 0201373C 201085e2
	bl       Memcpy_02007EA8          ; 02013740 d8d1ffeb
	add      r3, sl, #0x800           ; 02013744 023b8ae2
	ldrh     r1, [r3, #0xe]           ; 02013748 be10d3e1
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 0201374C 4c009fe5
	add      r2, r5, #0x20            ; 02013750 202085e2
	str      r1, [sp]                 ; 02013754 00108de5
	ldrh     r4, [r3, #0x16]          ; 02013758 b641d3e1
	mov      r1, sl                   ; 0201375C 0a10a0e1
	stmib    sp, {r4, fp}             ; 02013760 10088de9
	ldrh     r3, [r3, #0x10]          ; 02013764 b031d3e1
	bl       Sub_02012E50             ; 02013768 b8fdffeb
	add      r1, sl, #0x800           ; 0201376C 021b8ae2
	ldrh     r2, [r1, #0xa]           ; 02013770 ba20d1e1
	cmp      r0, #2                   ; 02013774 020050e3
	cmpne    r0, #0                   ; 02013778 00005013
	add      r2, r2, #1               ; 0201377C 012082e2
	and      r2, r2, #3               ; 02013780 032002e2
	movne    r0, #5                   ; 02013784 0500a013
	strh     r2, [r1, #0xa]           ; 02013788 ba20c1e1
	movne    r7, fp                   ; 0201378C 0b70a011
	strhne   r0, [r1, #0x1c]          ; 02013790 bc01c111
.loc_02013794:
	mov      r0, r7                   ; 02013794 0700a0e1
	add      sp, sp, #0x10            ; 02013798 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0201379C f88fbde8
	; func pointer -> Sub_020137A4
	.word    0x020137A4          ; 020137A0


Sub_020137A4::
; General logic (not yet identified)
; arm at 0x020137A4, 0xD8 bytes
; calls: Thunk_02011724, Sub_02011C54
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020137A4 38402de9
	mov      r5, r0                   ; 020137A8 0050a0e1
	bl       Thunk_02011724           ; 020137AC dcf7ffeb
	ldrh     r2, [r5, #0xa]           ; 020137B0 ba20d5e1
	; func pointer
	ldr      r1, [pc, #0xb8]          ; 020137B4 b8109fe5
	add      r0, r0, r2, lsl #2       ; 020137B8 020180e0
	ldr      r2, [r0, #0xcc]          ; 020137BC cc2090e5
	ldr      r4, [r0, #0x10c]         ; 020137C0 0c4190e5
	cmp      r2, r1                   ; 020137C4 010052e1
	beq      .loc_020137D8            ; 020137C8 0200000a
	; func pointer
	ldr      r0, [pc, #0xa4]          ; 020137CC a4009fe5
	cmp      r2, r0                   ; 020137D0 000052e1
	popne    {r3, r4, r5, pc}         ; 020137D4 3880bd18
.loc_020137D8:
	cmp      r4, #0                   ; 020137D8 000054e3
	popeq    {r3, r4, r5, pc}         ; 020137DC 3880bd08
	ldr      r0, [r5, #0x20]          ; 020137E0 200095e5
	cmp      r4, r0                   ; 020137E4 000054e1
	popne    {r3, r4, r5, pc}         ; 020137E8 3880bd18
	bl       Sub_02011C54             ; 020137EC 18f9ffeb
	ldrh     r1, [r5, #2]             ; 020137F0 b210d5e1
	cmp      r1, #0                   ; 020137F4 000051e3
	bne      .loc_02013834            ; 020137F8 0d00001a
	cmp      r0, #0                   ; 020137FC 000050e3
	popne    {r3, r4, r5, pc}         ; 02013800 3880bd18
	add      r1, r4, #0x800           ; 02013804 021b84e2
	ldrh     r0, [r1, #0xa]           ; 02013808 ba00d1e1
	ldrh     r2, [r5, #0x1a]          ; 0201380C ba21d5e1
	add      r0, r4, r0, lsl #1       ; 02013810 800084e0
	asr      r2, r2, #1               ; 02013814 c220a0e1
	add      r0, r0, #0x800           ; 02013818 020b80e2
	strh     r2, [r0]                 ; 0201381C b020c0e1
	ldrh     r0, [r1, #0xa]           ; 02013820 ba00d1e1
	add      r0, r0, #1               ; 02013824 010080e2
	and      r0, r0, #3               ; 02013828 030000e2
	strh     r0, [r1, #0xa]           ; 0201382C ba00c1e1
	pop      {r3, r4, r5, pc}         ; 02013830 3880bde8
.loc_02013834:
	cmp      r1, #0xa                 ; 02013834 0a0051e3
	bne      .loc_02013864            ; 02013838 0900001a
	cmp      r0, #0                   ; 0201383C 000050e3
	addne    r0, r4, #0x800           ; 02013840 020b8412
	ldrhne   r1, [r0, #0xa]           ; 02013844 ba10d011
	addne    r1, r1, #3               ; 02013848 03108112
	andne    r1, r1, #3               ; 0201384C 03100112
	strhne   r1, [r0, #0xa]           ; 02013850 ba10c011
	add      r0, r4, #0x800           ; 02013854 020b84e2
	mov      r1, #4                   ; 02013858 0410a0e3
	strh     r1, [r0, #0x1c]          ; 0201385C bc11c0e1
	pop      {r3, r4, r5, pc}         ; 02013860 3880bde8
.loc_02013864:
	add      r0, r4, #0x800           ; 02013864 020b84e2
	mov      r1, #5                   ; 02013868 0510a0e3
	strh     r1, [r0, #0x1c]          ; 0201386C bc11c0e1
	pop      {r3, r4, r5, pc}         ; 02013870 3880bde8
	; func pointer -> Sub_0201387C
	.word    0x0201387C          ; 02013874
	; func pointer -> Sub_020139B0
	.word    0x020139B0          ; 02013878


Sub_0201387C::
; General logic (not yet identified)
; arm at 0x0201387C, 0x134 bytes
; calls: Sub_02013A94, Sub_02013B64, OsDisableIrq, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0201387C 70402de9
	ldr      r4, [r0, #0x1c]          ; 02013880 1c4090e5
	cmp      r4, #0                   ; 02013884 000054e3
	popeq    {r4, r5, r6, pc}         ; 02013888 7080bd08
	ldrh     r1, [r0, #2]             ; 0201388C b210d0e1
	cmp      r1, #0                   ; 02013890 000051e3
	bne      .loc_020139A0            ; 02013894 4100001a
	ldrh     r1, [r0, #4]             ; 02013898 b410d0e1
	cmp      r1, #0x15                ; 0201389C 150051e3
	bgt      .loc_020138C8            ; 020138A0 080000ca
	bge      .loc_020138E8            ; 020138A4 0f0000aa
	cmp      r1, #9                   ; 020138A8 090051e3
	popgt    {r4, r5, r6, pc}         ; 020138AC 7080bdc8
	cmp      r1, #7                   ; 020138B0 070051e3
	poplt    {r4, r5, r6, pc}         ; 020138B4 7080bdb8
	beq      .loc_02013908            ; 020138B8 1200000a
	cmp      r1, #9                   ; 020138BC 090051e3
	beq      .loc_02013918            ; 020138C0 1400000a
	pop      {r4, r5, r6, pc}         ; 020138C4 7080bde8
.loc_020138C8:
	cmp      r1, #0x1a                ; 020138C8 1a0051e3
	popgt    {r4, r5, r6, pc}         ; 020138CC 7080bdc8
	cmp      r1, #0x19                ; 020138D0 190051e3
	poplt    {r4, r5, r6, pc}         ; 020138D4 7080bdb8
	popeq    {r4, r5, r6, pc}         ; 020138D8 7080bd08
	cmp      r1, #0x1a                ; 020138DC 1a0051e3
	beq      .loc_02013918            ; 020138E0 0c00000a
	pop      {r4, r5, r6, pc}         ; 020138E4 7080bde8
.loc_020138E8:
	ldrh     r1, [r0, #0x12]          ; 020138E8 b211d0e1
	ldr      r2, [r0, #0xc]           ; 020138EC 0c2090e5
	mov      r0, r4                   ; 020138F0 0400a0e1
	bl       Sub_02013A94             ; 020138F4 660000eb
	mov      r0, r4                   ; 020138F8 0400a0e1
	mov      r1, #0                   ; 020138FC 0010a0e3
	bl       Sub_02013B64             ; 02013900 970000eb
	pop      {r4, r5, r6, pc}         ; 02013904 7080bde8
.loc_02013908:
	mov      r0, r4                   ; 02013908 0400a0e1
	mov      r1, #0                   ; 0201390C 0010a0e3
	bl       Sub_02013B64             ; 02013910 930000eb
	pop      {r4, r5, r6, pc}         ; 02013914 7080bde8
.loc_02013918:
	ldrh     r5, [r0, #0x12]          ; 02013918 b251d0e1
	mov      r6, #1                   ; 0201391C 0160a0e3
	bl       OsDisableIrq             ; 02013920 73ceffeb
	add      r1, r4, #0x800           ; 02013924 021b84e2
	ldrh     ip, [r1, #8]             ; 02013928 b8c0d1e1
	mvn      r2, r6, lsl r5           ; 0201392C 1625e0e1
	lsl      r5, ip, #9               ; 02013930 8c54a0e1
	ldrh     r3, [r4, r5]             ; 02013934 b53094e1
	lsl      r2, r2, #0x10            ; 02013938 0228a0e1
	and      r3, r3, r2, lsr #16      ; 0201393C 223803e0
	strh     r3, [r4, r5]             ; 02013940 b53084e1
	ldrh     r1, [r1, #0x18]          ; 02013944 b811d1e1
	cmp      r1, #1                   ; 02013948 010051e3
	bne      .loc_0201396C            ; 0201394C 0600001a
	add      r1, ip, #1               ; 02013950 01108ce2
	and      r1, r1, #3               ; 02013954 031001e2
	lsl      r1, r1, #0x10            ; 02013958 0118a0e1
	lsr      r3, r1, #7               ; 0201395C a133a0e1
	ldrh     r1, [r4, r3]             ; 02013960 b31094e1
	and      r1, r1, r2, lsr #16      ; 02013964 221801e0
	strh     r1, [r4, r3]             ; 02013968 b31084e1
.loc_0201396C:
	bl       OsRestoreIrq             ; 0201396C 65ceffeb
	mov      r5, #0                   ; 02013970 0050a0e3
	mov      r0, r4                   ; 02013974 0400a0e1
	mov      r1, r5                   ; 02013978 0510a0e1
	bl       Sub_02013B64             ; 0201397C 780000eb
	add      r0, r4, #0x800           ; 02013980 020b84e2
	ldrh     r0, [r0, #0x18]          ; 02013984 b801d0e1
	cmp      r0, #1                   ; 02013988 010050e3
	popne    {r4, r5, r6, pc}         ; 0201398C 7080bd18
	mov      r0, r4                   ; 02013990 0400a0e1
	mov      r1, r5                   ; 02013994 0510a0e1
	bl       Sub_02013B64             ; 02013998 710000eb
	pop      {r4, r5, r6, pc}         ; 0201399C 7080bde8
.loc_020139A0:
	add      r0, r4, #0x800           ; 020139A0 020b84e2
	mov      r1, #5                   ; 020139A4 0510a0e3
	strh     r1, [r0, #0x1c]          ; 020139A8 bc11c0e1
	pop      {r4, r5, r6, pc}         ; 020139AC 7080bde8


Sub_020139B0::
; General logic (not yet identified)
; arm at 0x020139B0, 0xE4 bytes
; calls: Sub_02011C54, Memcpy_02007EA8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020139B0 f0412de9
	mov      r8, r0                   ; 020139B4 0080a0e1
	ldr      r4, [r8, #0x1c]          ; 020139B8 1c4098e5
	cmp      r4, #0                   ; 020139BC 000054e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 020139C0 f081bd08
	ldrh     r0, [r8, #2]             ; 020139C4 b200d8e1
	cmp      r0, #0                   ; 020139C8 000050e3
	bne      .loc_02013A84            ; 020139CC 2c00001a
	ldrh     r0, [r8, #4]             ; 020139D0 b400d8e1
	cmp      r0, #0x15                ; 020139D4 150050e3
	bgt      .loc_020139F0            ; 020139D8 040000ca
	bge      .loc_02013A00            ; 020139DC 070000aa
	cmp      r0, #9                   ; 020139E0 090050e3
	popgt    {r4, r5, r6, r7, r8, pc} ; 020139E4 f081bdc8
	cmp      r0, #7                   ; 020139E8 070050e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020139EC f081bde8
.loc_020139F0:
	cmp      r0, #0x1a                ; 020139F0 1a0050e3
	popgt    {r4, r5, r6, r7, r8, pc} ; 020139F4 f081bdc8
	cmp      r0, #0x19                ; 020139F8 190050e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020139FC f081bde8
.loc_02013A00:
	ldr      r7, [r8, #0xc]           ; 02013A00 0c7098e5
	ldrh     r5, [r8, #0x10]          ; 02013A04 b051d8e1
	ldrh     r6, [r7]                 ; 02013A08 b060d7e1
	bl       Sub_02011C54             ; 02013A0C 90f8ffeb
	add      r1, r4, #0x800           ; 02013A10 021b84e2
	ldrh     r1, [r1, #0x14]          ; 02013A14 b411d1e1
	cmp      r5, r1                   ; 02013A18 010055e1
	beq      .loc_02013A28            ; 02013A1C 0100000a
	cmp      r5, #0x200               ; 02013A20 020c55e3
	movhi    r5, #0x200               ; 02013A24 025ca083
.loc_02013A28:
	cmp      r5, #4                   ; 02013A28 040055e3
	poplo    {r4, r5, r6, r7, r8, pc} ; 02013A2C f081bd38
	mov      r1, #1                   ; 02013A30 0110a0e3
	tst      r6, r1, lsl r0           ; 02013A34 110016e1
	popeq    {r4, r5, r6, r7, r8, pc} ; 02013A38 f081bd08
	add      r0, r4, #0x800           ; 02013A3C 020b84e2
	ldrh     r1, [r0, #8]             ; 02013A40 b810d0e1
	mov      r0, r7                   ; 02013A44 0700a0e1
	mov      r2, r5                   ; 02013A48 0520a0e1
	add      r1, r4, r1, lsl #9       ; 02013A4C 811484e0
	bl       Memcpy_02007EA8          ; 02013A50 14d1ffeb
	add      r1, r4, #0x800           ; 02013A54 021b84e2
	ldrh     r0, [r1, #8]             ; 02013A58 b800d1e1
	ldrh     r2, [r8, #0x1a]          ; 02013A5C ba21d8e1
	add      r0, r4, r0, lsl #1       ; 02013A60 800084e0
	asr      r2, r2, #1               ; 02013A64 c220a0e1
	add      r0, r0, #0x800           ; 02013A68 020b80e2
	strh     r2, [r0]                 ; 02013A6C b020c0e1
	ldrh     r0, [r1, #8]             ; 02013A70 b800d1e1
	add      r0, r0, #1               ; 02013A74 010080e2
	and      r0, r0, #3               ; 02013A78 030000e2
	strh     r0, [r1, #8]             ; 02013A7C b800c1e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02013A80 f081bde8
.loc_02013A84:
	add      r0, r4, #0x800           ; 02013A84 020b84e2
	mov      r1, #5                   ; 02013A88 0510a0e3
	strh     r1, [r0, #0x1c]          ; 02013A8C bc11c0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02013A90 f081bde8


Sub_02013A94::
; General logic (not yet identified)
; arm at 0x02013A94, 0xD0 bytes
; calls: Sub_02013D08, Memcpy_02007EA8, Memset_02007E90, OsDisableIrq, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02013A94 f8402de9
	mov      r6, r0                   ; 02013A98 0060a0e1
	mov      r3, r1                   ; 02013A9C 0130a0e1
	mov      r1, #1                   ; 02013AA0 0110a0e3
	lsl      r4, r1, r3               ; 02013AA4 1143a0e1
	add      r0, r6, #0x800           ; 02013AA8 020b86e2
	ldrh     r1, [r0, #0xe]           ; 02013AAC be10d0e1
	lsl      r7, r4, #0x10            ; 02013AB0 0478a0e1
	mov      r5, r2                   ; 02013AB4 0250a0e1
	tst      r1, r7, lsr #16          ; 02013AB8 270811e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02013ABC f880bd08
	ldrh     r4, [r0, #8]             ; 02013AC0 b840d0e1
	lsl      r2, r4, #9               ; 02013AC4 8424a0e1
	ldrh     r2, [r6, r2]             ; 02013AC8 b22096e1
	tst      r2, r7, lsr #16          ; 02013ACC 270812e1
	bne      .loc_02013AF8            ; 02013AD0 0800001a
	ldrh     r0, [r0, #0x18]          ; 02013AD4 b801d0e1
	cmp      r0, #1                   ; 02013AD8 010050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02013ADC f880bd18
	add      r0, r4, #1               ; 02013AE0 010084e2
	and      r4, r0, #3               ; 02013AE4 034000e2
	lsl      r0, r4, #9               ; 02013AE8 8404a0e1
	ldrh     r0, [r6, r0]             ; 02013AEC b00096e1
	tst      r0, r7, lsr #16          ; 02013AF0 270810e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02013AF4 f880bd08
.loc_02013AF8:
	add      r2, r6, r4, lsl #9       ; 02013AF8 842486e0
	mov      r0, r6                   ; 02013AFC 0600a0e1
	add      r2, r2, #4               ; 02013B00 042082e2
	bl       Sub_02013D08             ; 02013B04 7f0000eb
	mov      r1, r0                   ; 02013B08 0010a0e1
	add      r0, r6, #0x800           ; 02013B0C 020b86e2
	cmp      r5, #0                   ; 02013B10 000055e3
	ldrh     r2, [r0, #0x10]          ; 02013B14 b021d0e1
	beq      .loc_02013B28            ; 02013B18 0200000a
	mov      r0, r5                   ; 02013B1C 0500a0e1
	bl       Memcpy_02007EA8          ; 02013B20 e0d0ffeb
	b        .loc_02013B30            ; 02013B24 010000ea
.loc_02013B28:
	mov      r0, #0                   ; 02013B28 0000a0e3
	bl       Memset_02007E90          ; 02013B2C d7d0ffeb
.loc_02013B30:
	bl       OsDisableIrq             ; 02013B30 efcdffeb
	lsl      r4, r4, #9               ; 02013B34 8444a0e1
	mvn      r1, r7, lsr #16          ; 02013B38 2718e0e1
	ldrh     r3, [r6, r4]             ; 02013B3C b43096e1
	lsl      r1, r1, #0x10            ; 02013B40 0118a0e1
	add      r2, r6, #2               ; 02013B44 022086e2
	and      r1, r3, r1, lsr #16      ; 02013B48 211803e0
	strh     r1, [r6, r4]             ; 02013B4C b41086e1
	ldrh     r1, [r2, r4]             ; 02013B50 b41092e1
	orr      r1, r1, r7, lsr #16      ; 02013B54 271881e1
	strh     r1, [r2, r4]             ; 02013B58 b41082e1
	bl       OsRestoreIrq             ; 02013B5C e9cdffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02013B60 f880bde8


Sub_02013B64::
; General logic (not yet identified)
; arm at 0x02013B64, 0x150 bytes
; calls: OsDisableIrq, Sub_02011C84, Memset_02007E90, OsRestoreIrq, Sub_02012E50
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 02013B64 f8472de9
	sub      sp, sp, #0xc             ; 02013B68 0cd04de2
	mov      sl, r0                   ; 02013B6C 00a0a0e1
	mov      sb, r1                   ; 02013B70 0190a0e1
	bl       OsDisableIrq             ; 02013B74 decdffeb
	add      r1, sl, #0x800           ; 02013B78 021b8ae2
	ldrh     r1, [r1, #8]             ; 02013B7C b810d1e1
	mov      r4, r0                   ; 02013B80 0040a0e1
	lsl      r1, r1, #9               ; 02013B84 8114a0e1
	ldrh     r1, [sl, r1]             ; 02013B88 b1109ae1
	cmp      r1, #0                   ; 02013B8C 000051e3
	bne      .loc_02013CA0            ; 02013B90 4200001a
	bl       Sub_02011C84             ; 02013B94 3af8ffeb
	add      r1, sl, #0x800           ; 02013B98 021b8ae2
	ldrh     r6, [r1, #8]             ; 02013B9C b860d1e1
	ldrh     r1, [r1, #0x18]          ; 02013BA0 b811d1e1
	mov      r7, r0                   ; 02013BA4 0070a0e1
	add      r0, r6, #1               ; 02013BA8 010086e2
	and      r5, r0, #3               ; 02013BAC 035000e2
	cmp      r1, #1                   ; 02013BB0 010051e3
	addeq    r0, r5, #1               ; 02013BB4 01008502
	andeq    r8, r0, #3               ; 02013BB8 03800002
	movne    r8, r5                   ; 02013BBC 0580a011
	add      r1, sl, r8, lsl #9       ; 02013BC0 88148ae0
	mov      r0, #0                   ; 02013BC4 0000a0e3
	mov      r2, #0x200               ; 02013BC8 022ca0e3
	bl       Memset_02007E90          ; 02013BCC afd0ffeb
	add      r0, sl, #0x800           ; 02013BD0 020b8ae2
	ldrh     r3, [r0, #0xe]           ; 02013BD4 be30d0e1
	orr      r2, r7, #1               ; 02013BD8 012087e3
	lsl      r1, r8, #9               ; 02013BDC 8814a0e1
	and      r2, r3, r2               ; 02013BE0 022003e0
	strh     r2, [sl, r1]             ; 02013BE4 b1208ae1
	ldrh     r1, [r0, #0xe]           ; 02013BE8 be10d0e1
	strh     r5, [r0, #8]             ; 02013BEC b850c0e1
	lsl      r2, r6, #9               ; 02013BF0 8624a0e1
	cmp      sb, #1                   ; 02013BF4 010059e3
	strh     r1, [sl, r2]             ; 02013BF8 b2108ae1
	ldrheq   r1, [sl, r2]             ; 02013BFC b2109a01
	ldreq    r0, [pc, #0xa4]          ; 02013C00 a4009f05
	andeq    r0, r1, r0               ; 02013C04 00000100
	strheq   r0, [sl, r2]             ; 02013C08 b2008a01
	mov      r0, r4                   ; 02013C0C 0400a0e1
	bl       OsRestoreIrq             ; 02013C10 bccdffeb
	add      r3, sl, #0x800           ; 02013C14 023b8ae2
	ldrh     r1, [r3, #0xe]           ; 02013C18 be10d3e1
	mov      r4, #1                   ; 02013C1C 0140a0e3
	; func pointer
	ldr      r0, [pc, #0x88]          ; 02013C20 88009fe5
	and      r1, r1, r7               ; 02013C24 071001e0
	lsl      r1, r1, #0x10            ; 02013C28 0118a0e1
	lsr      r1, r1, #0x10            ; 02013C2C 2118a0e1
	str      r1, [sp]                 ; 02013C30 00108de5
	ldrh     r5, [r3, #0x16]          ; 02013C34 b651d3e1
	mov      r1, sl                   ; 02013C38 0a10a0e1
	add      r2, sl, r6, lsl #9       ; 02013C3C 86248ae0
	str      r5, [sp, #4]             ; 02013C40 04508de5
	str      r4, [sp, #8]             ; 02013C44 08408de5
	ldrh     r3, [r3, #0x14]          ; 02013C48 b431d3e1
	bl       Sub_02012E50             ; 02013C4C 7ffcffeb
	cmp      r0, #7                   ; 02013C50 070050e3
	bne      .loc_02013C84            ; 02013C54 0a00001a
	add      r0, sl, r6, lsl #1       ; 02013C58 86008ae0
	rsb      r1, r4, #0x10000         ; 02013C5C 011864e2
	add      r0, r0, #0x800           ; 02013C60 020b80e2
	strh     r1, [r0]                 ; 02013C64 b010c0e1
	add      r0, sl, #0x800           ; 02013C68 020b8ae2
	ldrh     r1, [r0, #0xa]           ; 02013C6C ba10d0e1
	add      sp, sp, #0xc             ; 02013C70 0cd08de2
	add      r1, r1, #1               ; 02013C74 011081e2
	and      r1, r1, #3               ; 02013C78 031001e2
	strh     r1, [r0, #0xa]           ; 02013C7C ba10c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02013C80 f887bde8
.loc_02013C84:
	cmp      r0, #0                   ; 02013C84 000050e3
	cmpne    r0, #2                   ; 02013C88 02005013
	addne    r0, sl, #0x800           ; 02013C8C 020b8a12
	movne    r1, #5                   ; 02013C90 0510a013
	strhne   r1, [r0, #0x1c]          ; 02013C94 bc11c011
	add      sp, sp, #0xc             ; 02013C98 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02013C9C f887bde8
.loc_02013CA0:
	bl       OsRestoreIrq             ; 02013CA0 98cdffeb
	add      sp, sp, #0xc             ; 02013CA4 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02013CA8 f887bde8
	.word    0x0000FFFE          ; 02013CAC
	; func pointer -> Sub_020137A4
	.word    0x020137A4          ; 02013CB0


Sub_02013CB4::
; General logic (not yet identified)
; arm at 0x02013CB4, 0x54 bytes
; calls: Sub_02013D08
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02013CB4 08402de9
	mov      r3, r2                   ; 02013CB8 0230a0e1
	cmp      r0, #0                   ; 02013CBC 000050e3
	mov      lr, r1                   ; 02013CC0 01e0a0e1
	mov      ip, #1                   ; 02013CC4 01c0a0e3
	moveq    r0, #0                   ; 02013CC8 0000a003
	popeq    {r3, pc}                 ; 02013CCC 0880bd08
	cmp      lr, #0                   ; 02013CD0 00005ee3
	moveq    r0, #0                   ; 02013CD4 0000a003
	popeq    {r3, pc}                 ; 02013CD8 0880bd08
	ldrh     r1, [lr]                 ; 02013CDC b010dee1
	ldrh     r2, [lr, #2]             ; 02013CE0 b220dee1
	tst      r1, ip, lsl r3           ; 02013CE4 1c0311e1
	moveq    r0, #0                   ; 02013CE8 0000a003
	popeq    {r3, pc}                 ; 02013CEC 0880bd08
	tst      r2, ip, lsl r3           ; 02013CF0 1c0312e1
	moveq    r0, #0                   ; 02013CF4 0000a003
	popeq    {r3, pc}                 ; 02013CF8 0880bd08
	add      r2, lr, #4               ; 02013CFC 04208ee2
	bl       Sub_02013D08             ; 02013D00 000000eb
	pop      {r3, pc}                 ; 02013D04 0880bde8


Sub_02013D08::
; Uses multiply instructions
; arm at 0x02013D08, 0x30 bytes
; calls: Sub_0201981C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02013D08 38402de9
	mov      ip, #1                   ; 02013D0C 01c0a0e3
	lsl      r3, ip, r3               ; 02013D10 1c33a0e1
	sub      r3, r3, #1               ; 02013D14 013043e2
	mov      r5, r0                   ; 02013D18 0050a0e1
	and      r0, r1, r3               ; 02013D1C 030001e0
	mov      r4, r2                   ; 02013D20 0240a0e1
	bl       Sub_0201981C             ; 02013D24 bc1600eb
	add      r1, r5, #0x800           ; 02013D28 021b85e2
	ldrh     r1, [r1, #0x10]          ; 02013D2C b011d1e1
	mla      r0, r1, r0, r4           ; 02013D30 914020e0
	pop      {r3, r4, r5, pc}         ; 02013D34 3880bde8


Sub_02013D38::
; General logic (not yet identified)
; arm at 0x02013D38, 0x1C bytes
; calls: Sub_020131E8
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02013D38 08402de9
	mov      ip, #1                   ; 02013D3C 01c0a0e3
	rsb      r2, ip, #0x10000         ; 02013D40 01286ce2
	mov      r3, #2                   ; 02013D44 0230a0e3
	str      ip, [sp]                 ; 02013D48 00c08de5
	bl       Sub_020131E8             ; 02013D4C 25fdffeb
	pop      {r3, pc}                 ; 02013D50 0880bde8


Thunk_02013D54::
; Thunk/veneer: forwards control to another routine
; arm at 0x02013D54, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02013D54 00c09fe5
	bx       ip                       ; 02013D58 1cff2fe1
	; func pointer -> Sub_02013428
	.word    0x02013428          ; 02013D5C


CacheMpu_02013D60::
; General logic (not yet identified)
; arm at 0x02013D60, 0x7C bytes, class: cache_mpu
; calls: CacheMpu_02011750, CacheMpu_02006138, Sub_02011590, Sub_02011608
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02013D60 f8402de9
	mov      r4, r0                   ; 02013D64 0040a0e1
	mov      r7, r1                   ; 02013D68 0170a0e1
	mov      r6, r2                   ; 02013D6C 0260a0e1
	bl       CacheMpu_02011750        ; 02013D70 76f6ffeb
	cmp      r0, #0                   ; 02013D74 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 02013D78 f880bd18
	cmp      r7, #3                   ; 02013D7C 030057e3
	movhi    r0, #6                   ; 02013D80 0600a083
	pophi    {r3, r4, r5, r6, r7, pc} ; 02013D84 f880bd88
	cmp      r7, #0                   ; 02013D88 000057e3
	beq      .loc_02013DA8            ; 02013D8C 0500000a
	cmp      r6, #0                   ; 02013D90 000056e3
	moveq    r0, #6                   ; 02013D94 0600a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02013D98 f880bd08
	mov      r0, r6                   ; 02013D9C 0600a0e1
	mov      r1, #0x50                ; 02013DA0 5010a0e3
	bl       CacheMpu_02006138        ; 02013DA4 e3c8ffeb
.loc_02013DA8:
	mov      r5, #0x14                ; 02013DA8 1450a0e3
	mov      r0, r5                   ; 02013DAC 0500a0e1
	mov      r1, r4                   ; 02013DB0 0410a0e1
	bl       Sub_02011590             ; 02013DB4 f5f5ffeb
	mov      r4, #2                   ; 02013DB8 0240a0e3
	mov      r0, r5                   ; 02013DBC 0500a0e1
	mov      r1, r4                   ; 02013DC0 0410a0e1
	mov      r2, r7                   ; 02013DC4 0720a0e1
	mov      r3, r6                   ; 02013DC8 0630a0e1
	bl       Sub_02011608             ; 02013DCC 0df6ffeb
	cmp      r0, #0                   ; 02013DD0 000050e3
	moveq    r0, r4                   ; 02013DD4 0400a001
	pop      {r3, r4, r5, r6, r7, pc} ; 02013DD8 f880bde8


CacheMpu_02013DDC::
; General logic (not yet identified)
; arm at 0x02013DDC, 0x94 bytes, class: cache_mpu
; calls: CacheMpu_02011750, CacheMpu_02006138, Sub_02011590, Sub_02011608
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02013DDC f8412de9
	sub      sp, sp, #4               ; 02013DE0 04d04de2
	mov      r8, r0                   ; 02013DE4 0080a0e1
	mov      r7, r1                   ; 02013DE8 0170a0e1
	mov      r6, r2                   ; 02013DEC 0260a0e1
	mov      r5, r3                   ; 02013DF0 0350a0e1
	bl       CacheMpu_02011750        ; 02013DF4 55f6ffeb
	cmp      r0, #0                   ; 02013DF8 000050e3
	addne    sp, sp, #4               ; 02013DFC 04d08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02013E00 f881bd18
	cmp      r7, #3                   ; 02013E04 030057e3
	addhi    sp, sp, #4               ; 02013E08 04d08d82
	movhi    r0, #6                   ; 02013E0C 0600a083
	pophi    {r3, r4, r5, r6, r7, r8, pc} ; 02013E10 f881bd88
	cmp      r7, #0                   ; 02013E14 000057e3
	beq      .loc_02013E38            ; 02013E18 0600000a
	cmp      r5, #0                   ; 02013E1C 000055e3
	addeq    sp, sp, #4               ; 02013E20 04d08d02
	moveq    r0, #6                   ; 02013E24 0600a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02013E28 f881bd08
	mov      r0, r5                   ; 02013E2C 0500a0e1
	mov      r1, #0x50                ; 02013E30 5010a0e3
	bl       CacheMpu_02006138        ; 02013E34 bfc8ffeb
.loc_02013E38:
	mov      r4, #0x27                ; 02013E38 2740a0e3
	mov      r0, r4                   ; 02013E3C 0400a0e1
	mov      r1, r8                   ; 02013E40 0810a0e1
	bl       Sub_02011590             ; 02013E44 d1f5ffeb
	mov      r0, r4                   ; 02013E48 0400a0e1
	mov      r2, r7                   ; 02013E4C 0720a0e1
	mov      r3, r5                   ; 02013E50 0530a0e1
	mov      r1, #3                   ; 02013E54 0310a0e3
	str      r6, [sp]                 ; 02013E58 00608de5
	bl       Sub_02011608             ; 02013E5C e9f5ffeb
	cmp      r0, #0                   ; 02013E60 000050e3
	moveq    r0, #2                   ; 02013E64 0200a003
	add      sp, sp, #4               ; 02013E68 04d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02013E6C f881bde8


CacheMpu_02013E70::
; General logic (not yet identified)
; arm at 0x02013E70, 0xC4 bytes, class: cache_mpu
; calls: CacheMpu_02011794, Memcpy_02007EA8, CacheMpu_02006138, Sub_02011590, Sub_02011608
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02013E70 f0432de9
	sub      sp, sp, #0xc             ; 02013E74 0cd04de2
	mov      r6, #2                   ; 02013E78 0260a0e3
	mov      sb, r0                   ; 02013E7C 0090a0e1
	mov      r4, r1                   ; 02013E80 0140a0e1
	mov      r8, r2                   ; 02013E84 0280a0e1
	mov      r0, r6                   ; 02013E88 0600a0e1
	mov      r1, #7                   ; 02013E8C 0710a0e3
	mov      r2, #9                   ; 02013E90 0920a0e3
	mov      r7, r3                   ; 02013E94 0370a0e1
	bl       CacheMpu_02011794        ; 02013E98 3df6ffeb
	cmp      r0, #0                   ; 02013E9C 000050e3
	addne    sp, sp, #0xc             ; 02013EA0 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 02013EA4 f083bd18
	cmp      r4, #0                   ; 02013EA8 000054e3
	addeq    sp, sp, #0xc             ; 02013EAC 0cd08d02
	moveq    r0, #6                   ; 02013EB0 0600a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02013EB4 f083bd08
	cmp      r8, #0x70                ; 02013EB8 700058e3
	addhi    sp, sp, #0xc             ; 02013EBC 0cd08d82
	movhi    r0, #6                   ; 02013EC0 0600a083
	pophi    {r4, r5, r6, r7, r8, sb, pc} ; 02013EC4 f083bd88
	ldr      r5, [pc, #0x60]          ; 02013EC8 60509fe5
	mov      r0, r4                   ; 02013ECC 0400a0e1
	mov      r1, r5                   ; 02013ED0 0510a0e1
	mov      r2, r8                   ; 02013ED4 0820a0e1
	bl       Memcpy_02007EA8          ; 02013ED8 f2cfffeb
	mov      r0, r5                   ; 02013EDC 0500a0e1
	mov      r1, r8                   ; 02013EE0 0810a0e1
	bl       CacheMpu_02006138        ; 02013EE4 93c8ffeb
	mov      r4, #0x18                ; 02013EE8 1840a0e3
	mov      r1, sb                   ; 02013EEC 0910a0e1
	mov      r0, r4                   ; 02013EF0 0400a0e1
	bl       Sub_02011590             ; 02013EF4 a5f5ffeb
	ldrh     lr, [sp, #0x28]          ; 02013EF8 b8e2dde1
	str      r7, [sp]                 ; 02013EFC 00708de5
	ldrb     ip, [sp, #0x2c]          ; 02013F00 2cc0dde5
	str      lr, [sp, #4]             ; 02013F04 04e08de5
	mov      r0, r4                   ; 02013F08 0400a0e1
	mov      r2, r5                   ; 02013F0C 0520a0e1
	mov      r3, r8                   ; 02013F10 0830a0e1
	mov      r1, #5                   ; 02013F14 0510a0e3
	str      ip, [sp, #8]             ; 02013F18 08c08de5
	bl       Sub_02011608             ; 02013F1C b9f5ffeb
	cmp      r0, #0                   ; 02013F20 000050e3
	moveq    r0, r6                   ; 02013F24 0600a001
	add      sp, sp, #0xc             ; 02013F28 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02013F2C f083bde8
	.word    0x0215F880          ; 02013F30


CacheMpu_02013F34::
; General logic (not yet identified)
; arm at 0x02013F34, 0x54 bytes, class: cache_mpu
; calls: CacheMpu_02011750, Sub_02011590, Sub_02011608
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02013F34 70402de9
	mov      r6, r0                   ; 02013F38 0060a0e1
	mov      r5, r1                   ; 02013F3C 0150a0e1
	bl       CacheMpu_02011750        ; 02013F40 02f6ffeb
	cmp      r0, #0                   ; 02013F44 000050e3
	popne    {r4, r5, r6, pc}         ; 02013F48 7080bd18
	cmp      r5, #0                   ; 02013F4C 000055e3
	cmpne    r5, #1                   ; 02013F50 01005513
	movne    r0, #6                   ; 02013F54 0600a013
	popne    {r4, r5, r6, pc}         ; 02013F58 7080bd18
	mov      r4, #0x19                ; 02013F5C 1940a0e3
	mov      r0, r4                   ; 02013F60 0400a0e1
	mov      r1, r6                   ; 02013F64 0610a0e1
	bl       Sub_02011590             ; 02013F68 88f5ffeb
	mov      r0, r4                   ; 02013F6C 0400a0e1
	mov      r2, r5                   ; 02013F70 0520a0e1
	mov      r1, #1                   ; 02013F74 0110a0e3
	bl       Sub_02011608             ; 02013F78 a2f5ffeb
	cmp      r0, #0                   ; 02013F7C 000050e3
	moveq    r0, #2                   ; 02013F80 0200a003
	pop      {r4, r5, r6, pc}         ; 02013F84 7080bde8


CacheMpu_02013F88::
; General logic (not yet identified)
; arm at 0x02013F88, 0x64 bytes, class: cache_mpu
; calls: CacheMpu_02011750, Sub_02011590, Sub_02011608
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02013F88 f0412de9
	sub      sp, sp, #8               ; 02013F8C 08d04de2
	mov      r8, r0                   ; 02013F90 0080a0e1
	mov      r7, r1                   ; 02013F94 0170a0e1
	mov      r6, r2                   ; 02013F98 0260a0e1
	mov      r5, r3                   ; 02013F9C 0350a0e1
	bl       CacheMpu_02011750        ; 02013FA0 eaf5ffeb
	cmp      r0, #0                   ; 02013FA4 000050e3
	addne    sp, sp, #8               ; 02013FA8 08d08d12
	popne    {r4, r5, r6, r7, r8, pc} ; 02013FAC f081bd18
	mov      r4, #0x1d                ; 02013FB0 1d40a0e3
	mov      r0, r4                   ; 02013FB4 0400a0e1
	mov      r1, r8                   ; 02013FB8 0810a0e1
	bl       Sub_02011590             ; 02013FBC 73f5ffeb
	ldrh     ip, [sp, #0x20]          ; 02013FC0 b0c2dde1
	mov      r0, r4                   ; 02013FC4 0400a0e1
	mov      r2, r7                   ; 02013FC8 0720a0e1
	mov      r3, r6                   ; 02013FCC 0630a0e1
	mov      r1, #4                   ; 02013FD0 0410a0e3
	stm      sp, {r5, ip}             ; 02013FD4 20108de8
	bl       Sub_02011608             ; 02013FD8 8af5ffeb
	cmp      r0, #0                   ; 02013FDC 000050e3
	moveq    r0, #2                   ; 02013FE0 0200a003
	add      sp, sp, #8               ; 02013FE4 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02013FE8 f081bde8


Sub_02013FEC::
; General logic (not yet identified)
; arm at 0x02013FEC, 0x7C bytes
; calls: Thunk_02011724, CacheMpu_02011794, Sub_02011590, Sub_020116B4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02013FEC f0432de9
	sub      sp, sp, #0xc             ; 02013FF0 0cd04de2
	mov      sb, r0                   ; 02013FF4 0090a0e1
	mov      r8, r1                   ; 02013FF8 0180a0e1
	mov      r7, r2                   ; 02013FFC 0270a0e1
	mov      r6, r3                   ; 02014000 0360a0e1
	bl       Thunk_02011724           ; 02014004 c6f5ffeb
	mov      r5, #2                   ; 02014008 0250a0e3
	mov      r1, r5                   ; 0201400C 0510a0e1
	mov      r0, #1                   ; 02014010 0100a0e3
	bl       CacheMpu_02011794        ; 02014014 def5ffeb
	cmp      r0, #0                   ; 02014018 000050e3
	addne    sp, sp, #0xc             ; 0201401C 0cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 02014020 f083bd18
	mov      r4, #0x1e                ; 02014024 1e40a0e3
	mov      r0, r4                   ; 02014028 0400a0e1
	mov      r1, sb                   ; 0201402C 0910a0e1
	bl       Sub_02011590             ; 02014030 56f5ffeb
	ldrh     r2, [sp, #0x28]          ; 02014034 b822dde1
	add      r0, sp, #0               ; 02014038 00008de2
	mov      r1, #0xa                 ; 0201403C 0a10a0e3
	strh     r4, [sp]                 ; 02014040 b040cde1
	strh     r8, [sp, #2]             ; 02014044 b280cde1
	strh     r7, [sp, #4]             ; 02014048 b470cde1
	strh     r6, [sp, #6]             ; 0201404C b660cde1
	strh     r2, [sp, #8]             ; 02014050 b820cde1
	bl       Sub_020116B4             ; 02014054 96f5ffeb
	cmp      r0, #0                   ; 02014058 000050e3
	moveq    r0, r5                   ; 0201405C 0500a001
	add      sp, sp, #0xc             ; 02014060 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02014064 f083bde8


Sub_02014068::
; General logic (not yet identified)
; arm at 0x02014068, 0x54 bytes
; calls: CacheMpu_02011794, Sub_02011590, Sub_02011608
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02014068 f8402de9
	mov      r5, #2                   ; 0201406C 0250a0e3
	mov      r7, r0                   ; 02014070 0070a0e1
	mov      r6, r1                   ; 02014074 0160a0e1
	mov      r0, r5                   ; 02014078 0500a0e1
	mov      r1, #7                   ; 0201407C 0710a0e3
	mov      r2, #9                   ; 02014080 0920a0e3
	bl       CacheMpu_02011794        ; 02014084 c2f5ffeb
	cmp      r0, #0                   ; 02014088 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0201408C f880bd18
	mov      r4, #0x21                ; 02014090 2140a0e3
	mov      r0, r4                   ; 02014094 0400a0e1
	mov      r1, r7                   ; 02014098 0710a0e1
	bl       Sub_02011590             ; 0201409C 3bf5ffeb
	mov      r0, r4                   ; 020140A0 0400a0e1
	mov      r2, r6                   ; 020140A4 0620a0e1
	mov      r1, #1                   ; 020140A8 0110a0e3
	bl       Sub_02011608             ; 020140AC 55f5ffeb
	cmp      r0, #0                   ; 020140B0 000050e3
	moveq    r0, r5                   ; 020140B4 0500a001
	pop      {r3, r4, r5, r6, r7, pc} ; 020140B8 f880bde8


Sub_020140BC::
; General logic (not yet identified)
; arm at 0x020140BC, 0x28 bytes
; calls: OsDisableIrq, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020140BC 10402de9
	mov      r4, r0                   ; 020140C0 0040a0e1
	bl       OsDisableIrq             ; 020140C4 8accffeb
	ldr      r1, [pc, #0x10]          ; 020140C8 10109fe5
	ldr      r1, [r1]                 ; 020140CC 001091e5
	add      r1, r1, #0x1000          ; 020140D0 011a81e2
	str      r4, [r1, #0x4e4]         ; 020140D4 e44481e5
	bl       OsRestoreIrq             ; 020140D8 8accffeb
	pop      {r4, pc}                 ; 020140DC 1080bde8
	.word    0x0215F9C0          ; 020140E0


Sub_020140E4::
; Uses multiply instructions
; arm at 0x020140E4, 0x7C bytes
; calls: OsDisableIrq, Sub_020153F8, MiCpuCopy8, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020140E4 70402de9
	mov      r6, r0                   ; 020140E8 0060a0e1
	bl       OsDisableIrq             ; 020140EC 80ccffeb
	ldr      r4, [pc, #0x64]          ; 020140F0 64409fe5
	mov      r5, r0                   ; 020140F4 0050a0e1
	ldr      r0, [r4]                 ; 020140F8 000094e5
	cmp      r0, #0                   ; 020140FC 000050e3
	beq      .loc_0201414C            ; 02014100 1100000a
	mov      r0, r6                   ; 02014104 0600a0e1
	bl       Sub_020153F8             ; 02014108 ba0400eb
	cmp      r0, #0                   ; 0201410C 000050e3
	beq      .loc_0201414C            ; 02014110 0d00000a
	ldr      r3, [r4]                 ; 02014114 003094e5
	sub      r1, r6, #1               ; 02014118 011046e2
	add      r0, r3, #0x1340          ; 0201411C 4d0d83e2
	mov      r2, #0x16                ; 02014120 1620a0e3
	mla      r0, r1, r2, r0           ; 02014124 910220e0
	add      r1, r3, #0x72            ; 02014128 721083e2
	add      r1, r1, #0x1700          ; 0201412C 171c81e2
	bl       MiCpuCopy8               ; 02014130 f2cfffeb
	mov      r0, r5                   ; 02014134 0500a0e1
	bl       OsRestoreIrq             ; 02014138 72ccffeb
	ldr      r0, [r4]                 ; 0201413C 000094e5
	add      r0, r0, #0x72            ; 02014140 720080e2
	add      r0, r0, #0x1700          ; 02014144 170c80e2
	pop      {r4, r5, r6, pc}         ; 02014148 7080bde8
.loc_0201414C:
	mov      r0, r5                   ; 0201414C 0500a0e1
	bl       OsRestoreIrq             ; 02014150 6cccffeb
	mov      r0, #0                   ; 02014154 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02014158 7080bde8
	.word    0x0215F9C0          ; 0201415C


Sub_02014160::
; General logic (not yet identified)
; arm at 0x02014160, 0x50 bytes
; calls: Sub_020153F8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02014160 38402de9
	ldr      r4, [pc, #0x40]          ; 02014164 40409fe5
	mov      r5, r0                   ; 02014168 0050a0e1
	ldr      r1, [r4]                 ; 0201416C 001094e5
	cmp      r1, #0                   ; 02014170 000051e3
	beq      .loc_020141A4            ; 02014174 0a00000a
	bl       Sub_020153F8             ; 02014178 9e0400eb
	cmp      r0, #0                   ; 0201417C 000050e3
	beq      .loc_020141A4            ; 02014180 0700000a
	ldr      r1, [r4]                 ; 02014184 001094e5
	sub      r0, r5, #1               ; 02014188 010045e2
	add      r0, r1, r0, lsl #2       ; 0201418C 000181e0
	add      r0, r0, #0x1000          ; 02014190 010a80e2
	ldr      r0, [r0, #0x4e8]         ; 02014194 e80490e5
	cmp      r0, #7                   ; 02014198 070050e3
	moveq    r0, #1                   ; 0201419C 0100a003
	popeq    {r3, r4, r5, pc}         ; 020141A0 3880bd08
.loc_020141A4:
	mov      r0, #0                   ; 020141A4 0000a0e3
	pop      {r3, r4, r5, pc}         ; 020141A8 3880bde8
	.word    0x0215F9C0          ; 020141AC


Sub_020141B0::
; General logic (not yet identified)
; arm at 0x020141B0, 0xDC bytes
; calls: OsDisableIrq, OsRestoreIrq, Sub_020153F8
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020141B0 f0412de9
	mov      r4, r1                   ; 020141B4 0140a0e1
	mov      r7, r0                   ; 020141B8 0070a0e1
	bl       OsDisableIrq             ; 020141BC 4cccffeb
	mov      r6, r0                   ; 020141C0 0060a0e1
	cmp      r4, #3                   ; 020141C4 030054e3
	addls    pc, pc, r4, lsl #2       ; 020141C8 04f18f90
	b        .loc_02014210            ; 020141CC 0f0000ea
.loc_020141D0:
	b        .loc_020141E0            ; 020141D0 020000ea
.loc_020141D4:
	b        .loc_020141EC            ; 020141D4 040000ea
.loc_020141D8:
	b        .loc_020141F8            ; 020141D8 060000ea
.loc_020141DC:
	b        .loc_02014204            ; 020141DC 080000ea
.loc_020141E0:
	mov      r5, #0xa                 ; 020141E0 0a50a0e3
	mov      r4, #4                   ; 020141E4 0440a0e3
	b        .loc_02014220            ; 020141E8 0c0000ea
.loc_020141EC:
	mov      r5, #0xa                 ; 020141EC 0a50a0e3
	mov      r4, #3                   ; 020141F0 0340a0e3
	b        .loc_02014220            ; 020141F4 090000ea
.loc_020141F8:
	mov      r5, #0xe                 ; 020141F8 0e50a0e3
	mov      r4, #2                   ; 020141FC 0240a0e3
	b        .loc_02014220            ; 02014200 060000ea
.loc_02014204:
	mov      r5, #7                   ; 02014204 0750a0e3
	mov      r4, #5                   ; 02014208 0540a0e3
	b        .loc_02014220            ; 0201420C 030000ea
.loc_02014210:
	mov      r0, r6                   ; 02014210 0600a0e1
	bl       OsRestoreIrq             ; 02014214 3bccffeb
	mov      r0, #0                   ; 02014218 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0201421C f081bde8
.loc_02014220:
	ldr      r8, [pc, #0x60]          ; 02014220 60809fe5
	ldr      r0, [r8]                 ; 02014224 000098e5
	cmp      r0, #0                   ; 02014228 000050e3
	beq      .loc_02014278            ; 0201422C 1100000a
	mov      r0, r7                   ; 02014230 0700a0e1
	bl       Sub_020153F8             ; 02014234 6f0400eb
	cmp      r0, #0                   ; 02014238 000050e3
	beq      .loc_02014278            ; 0201423C 0d00000a
	ldr      r1, [r8]                 ; 02014240 001098e5
	sub      r2, r7, #1               ; 02014244 012047e2
	add      r0, r1, r2, lsl #2       ; 02014248 020181e0
	add      r0, r0, #0x1000          ; 0201424C 010a80e2
	ldr      r0, [r0, #0x4e8]         ; 02014250 e80490e5
	cmp      r5, r0                   ; 02014254 000055e1
	bne      .loc_02014278            ; 02014258 0600001a
	add      r0, r1, r2, lsl #1       ; 0201425C 820081e0
	add      r1, r0, #0x1700          ; 02014260 171c80e2
	mov      r0, r6                   ; 02014264 0600a0e1
	strh     r4, [r1, #0x54]          ; 02014268 b445c1e1
	bl       OsRestoreIrq             ; 0201426C 25ccffeb
	mov      r0, #1                   ; 02014270 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02014274 f081bde8
.loc_02014278:
	mov      r0, r6                   ; 02014278 0600a0e1
	bl       OsRestoreIrq             ; 0201427C 21ccffeb
	mov      r0, #0                   ; 02014280 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02014284 f081bde8
	.word    0x0215F9C0          ; 02014288


Sub_0201428C::
; General logic (not yet identified)
; arm at 0x0201428C, 0x4C bytes
; calls: Sub_020153F8, Sub_020142D8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0201428C 70402de9
	mov      r6, r0                   ; 02014290 0060a0e1
	mov      r5, r1                   ; 02014294 0150a0e1
	mov      r4, r2                   ; 02014298 0240a0e1
	bl       Sub_020153F8             ; 0201429C 550400eb
	cmp      r0, #0                   ; 020142A0 000050e3
	beq      .loc_020142C0            ; 020142A4 0500000a
	ldr      r0, [pc, #0x24]          ; 020142A8 24009fe5
	sub      r1, r6, #1               ; 020142AC 011046e2
	ldr      r0, [r0]                 ; 020142B0 000090e5
	add      r0, r0, r1, lsl #2       ; 020142B4 010180e0
	add      r0, r0, #0x1000          ; 020142B8 010a80e2
	str      r5, [r0, #0x4e8]         ; 020142BC e85480e5
.loc_020142C0:
	mov      r0, r6                   ; 020142C0 0600a0e1
	mov      r1, r5                   ; 020142C4 0510a0e1
	mov      r2, r4                   ; 020142C8 0420a0e1
	bl       Sub_020142D8             ; 020142CC 010000eb
	pop      {r4, r5, r6, pc}         ; 020142D0 7080bde8
	.word    0x0215F9C0          ; 020142D4


Sub_020142D8::
; Leaf function (calls nothing)
; arm at 0x020142D8, 0x28 bytes
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020142D8 08402de9
	ldr      r3, [pc, #0x18]          ; 020142DC 18309fe5
	ldr      r3, [r3]                 ; 020142E0 003093e5
	add      r3, r3, #0x1000          ; 020142E4 013a83e2
	ldr      r3, [r3, #0x4e4]         ; 020142E8 e43493e5
	cmp      r3, #0                   ; 020142EC 000053e3
	popeq    {r3, pc}                 ; 020142F0 0880bd08
	blx      r3                       ; 020142F4 33ff2fe1
	pop      {r3, pc}                 ; 020142F8 0880bde8
	.word    0x0215F9C0          ; 020142FC


Sub_02014300::
; Uses multiply instructions
; Contains a loop
; arm at 0x02014300, 0x480 bytes
; calls: Sub_0201428C, MiCpuFill8, Sub_02018D68, CacheMpu_02014C40, CacheMpu_020151CC, Sub_020163B4, Sub_020187A4, Sub_020187B8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02014300 f8432de9
	mov      r7, r0                   ; 02014304 0070a0e1
	mov      r6, r1                   ; 02014308 0160a0e1
	cmp      r7, #0x19                ; 0201430C 190057e3
	ldr      r8, [pc, #0x460]         ; 02014310 60849fe5
	mov      r5, #0                   ; 02014314 0050a0e3
	bgt      .loc_02014364            ; 02014318 110000ca
	cmp      r7, #0x19                ; 0201431C 190057e3
	bge      .loc_020145A0            ; 02014320 9e0000aa
	cmp      r7, #0x11                ; 02014324 110057e3
	bgt      .loc_02014358            ; 02014328 0a0000ca
	bge      .loc_02014730            ; 0201432C ff0000aa
	cmp      r7, #3                   ; 02014330 030057e3
	bgt      .loc_02014730            ; 02014334 fd0000ca
	cmp      r7, #0                   ; 02014338 000057e3
	blt      .loc_02014730            ; 0201433C fb0000ba
	beq      .loc_0201439C            ; 02014340 1500000a
	cmp      r7, #1                   ; 02014344 010057e3
	beq      .loc_020143BC            ; 02014348 1b00000a
	cmp      r7, #3                   ; 0201434C 030057e3
	beq      .loc_02014594            ; 02014350 8f00000a
	b        .loc_02014730            ; 02014354 f50000ea
.loc_02014358:
	cmp      r7, #0x15                ; 02014358 150057e3
	beq      .loc_02014388            ; 0201435C 0900000a
	b        .loc_02014730            ; 02014360 f20000ea
.loc_02014364:
	cmp      r7, #0xff                ; 02014364 ff0057e3
	bgt      .loc_0201437C            ; 02014368 030000ca
	bge      .loc_02014638            ; 0201436C b10000aa
	cmp      r7, #0x1c                ; 02014370 1c0057e3
	beq      .loc_020145A8            ; 02014374 8b00000a
	b        .loc_02014730            ; 02014378 ec0000ea
.loc_0201437C:
	cmp      r7, #0x100               ; 0201437C 010c57e3
	beq      .loc_02014698            ; 02014380 c400000a
	b        .loc_02014730            ; 02014384 e90000ea
.loc_02014388:
	mov      r2, r6                   ; 02014388 0620a0e1
	mov      r0, r5                   ; 0201438C 0500a0e1
	mov      r1, #1                   ; 02014390 0110a0e3
.loc_02014394:
	bl       Sub_0201428C             ; 02014394 bcffffeb
	b        .loc_02014730            ; 02014398 e40000ea
.loc_0201439C:
	ldrh     r0, [r6, #0x10]          ; 0201439C b001d6e1
	cmp      r0, #0                   ; 020143A0 000050e3
	beq      .loc_02014730            ; 020143A4 e100000a
	cmp      r0, #0x10                ; 020143A8 100050e3
	bhs      .loc_02014730            ; 020143AC df00002a
	mov      r2, r6                   ; 020143B0 0620a0e1
	mov      r1, #2                   ; 020143B4 0210a0e3
	b        .loc_02014394            ; 020143B8 f5ffffea
.loc_020143BC:
	ldrh     r0, [r6, #0x10]          ; 020143BC b001d6e1
	cmp      r0, #0                   ; 020143C0 000050e3
	beq      .loc_02014730            ; 020143C4 d900000a
	cmp      r0, #0x10                ; 020143C8 100050e3
	bhs      .loc_02014730            ; 020143CC d700002a
	ldr      r1, [r8]                 ; 020143D0 001098e5
	sub      r0, r0, #1               ; 020143D4 010040e2
	add      r0, r1, r0, lsl #1       ; 020143D8 800081e0
	add      r0, r0, #0x1400          ; 020143DC 050b80e2
	strh     r5, [r0, #0x8a]          ; 020143E0 ba58c0e1
	ldr      r0, [r8]                 ; 020143E4 000098e5
	ldrh     r1, [r6, #0x10]          ; 020143E8 b011d6e1
	add      r0, r0, #0xa8            ; 020143EC a80080e2
	mov      r4, #4                   ; 020143F0 0440a0e3
	add      r3, r0, #0x1400          ; 020143F4 053b80e2
	sub      r0, r1, #1               ; 020143F8 010041e2
	mov      r1, r5                   ; 020143FC 0510a0e1
	mov      r2, r4                   ; 02014400 0420a0e1
	add      r0, r3, r0, lsl #2       ; 02014404 000183e0
	bl       MiCpuFill8               ; 02014408 deceffeb
	ldr      r1, [r8]                 ; 0201440C 001098e5
	ldrh     r0, [r6, #0x10]          ; 02014410 b001d6e1
	add      r2, r1, #0x1340          ; 02014414 4d2d81e2
	mov      sb, #0x16                ; 02014418 1690a0e3
	sub      r1, r0, #1               ; 0201441C 011040e2
	mla      r0, r1, sb, r2           ; 02014420 912920e0
	mov      r1, r5                   ; 02014424 0510a0e1
	mov      r2, sb                   ; 02014428 0920a0e1
	bl       MiCpuFill8               ; 0201442C d5ceffeb
	ldrh     r0, [r6, #0x10]          ; 02014430 b001d6e1
	bl       Sub_02018D68             ; 02014434 4b1200eb
	ldrh     r0, [r6, #0x10]          ; 02014438 b001d6e1
	ldr      r2, [r8]                 ; 0201443C 002098e5
	sub      r1, sb, #0x17            ; 02014440 171049e2
	sub      r0, r0, #1               ; 02014444 010040e2
	add      r0, r2, r0, lsl #1       ; 02014448 800082e0
	add      r0, r0, #0x1700          ; 0201444C 170c80e2
	strh     r5, [r0, #0x54]          ; 02014450 b455c0e1
	ldrh     ip, [r6, #0x10]          ; 02014454 b0c1d6e1
	ldr      r3, [r8]                 ; 02014458 003098e5
	sub      r2, ip, #1               ; 0201445C 01204ce2
	add      r0, r3, r2               ; 02014460 020083e0
	add      r0, r0, #0x1500          ; 02014464 150c80e2
	ldrsb    r0, [r0, #0x26]          ; 02014468 d602d0e1
	cmp      r0, r1                   ; 0201446C 010050e1
	beq      .loc_020144EC            ; 02014470 1d00000a
	and      r1, r0, #0xff            ; 02014474 ff1000e2
	add      r0, r4, #0x5d0           ; 02014478 5d0e84e2
	mul      r0, r1, r0               ; 0201447C 910000e0
	mov      r1, #1                   ; 02014480 0110a0e3
	add      r3, r3, r0               ; 02014484 003083e0
	add      r4, r3, #0x1d00          ; 02014488 1d4c83e2
	mvn      r3, r1, lsl ip           ; 0201448C 113ce0e1
	ldrh     sb, [r4, #0x4e]          ; 02014490 be94d4e1
	lsl      r3, r3, #0x10            ; 02014494 0338a0e1
	lsl      ip, r1, ip               ; 02014498 11cca0e1
	and      sb, sb, r3, lsr #16      ; 0201449C 239809e0
	strh     sb, [r4, #0x4e]          ; 020144A0 be94c4e1
	ldr      sb, [r8]                 ; 020144A4 009098e5
	lsl      r4, ip, #0x10            ; 020144A8 0c48a0e1
	add      sb, sb, r0               ; 020144AC 009089e0
	add      sb, sb, #0x1d00          ; 020144B0 1d9c89e2
	ldrh     lr, [sb, #0x50]          ; 020144B4 b0e5d9e1
	sub      ip, r1, #2               ; 020144B8 02c041e2
	orr      r1, lr, r4, lsr #16      ; 020144BC 24188ee1
	strh     r1, [sb, #0x50]          ; 020144C0 b015c9e1
	ldr      r1, [r8]                 ; 020144C4 001098e5
	add      r1, r1, r2               ; 020144C8 021081e0
	add      r1, r1, #0x1000          ; 020144CC 011a81e2
	strb     ip, [r1, #0x526]         ; 020144D0 26c5c1e5
	ldr      r1, [r8]                 ; 020144D4 001098e5
	add      r0, r1, r0               ; 020144D8 000081e0
	add      r0, r0, #0x1d00          ; 020144DC 1d0c80e2
	ldrh     r1, [r0, #0x4c]          ; 020144E0 bc14d0e1
	and      r1, r1, r3, lsr #16      ; 020144E4 231801e0
	strh     r1, [r0, #0x4c]          ; 020144E8 bc14c0e1
.loc_020144EC:
	ldr      r4, [pc, #0x284]         ; 020144EC 84429fe5
	ldrh     r2, [r6, #0x10]          ; 020144F0 b021d6e1
	ldr      r3, [r4]                 ; 020144F4 003094e5
	mov      r0, #1                   ; 020144F8 0100a0e3
	add      r1, r3, #0x1500          ; 020144FC 151c83e2
	ldrh     r1, [r1, #0x36]          ; 02014500 b613d1e1
	tst      r1, r0, lsl r2           ; 02014504 100211e1
	beq      .loc_0201453C            ; 02014508 0b00000a
	add      r1, r3, #0x1000          ; 0201450C 011a83e2
	ldrb     r2, [r1, #0x535]         ; 02014510 3525d1e5
	sub      r2, r2, #1               ; 02014514 012042e2
	strb     r2, [r1, #0x535]         ; 02014518 3525c1e5
	ldr      r1, [r4]                 ; 0201451C 001094e5
	ldrh     r2, [r6, #0x10]          ; 02014520 b021d6e1
	add      r1, r1, #0x1500          ; 02014524 151c81e2
	ldrh     r3, [r1, #0x36]          ; 02014528 b633d1e1
	mvn      r0, r0, lsl r2           ; 0201452C 1002e0e1
	lsl      r0, r0, #0x10            ; 02014530 0008a0e1
	and      r0, r3, r0, lsr #16      ; 02014534 200803e0
	strh     r0, [r1, #0x36]          ; 02014538 b603c1e1
.loc_0201453C:
	ldrh     r0, [r6, #0x10]          ; 0201453C b001d6e1
	ldr      r2, [r4]                 ; 02014540 002094e5
	sub      r1, r0, #1               ; 02014544 011040e2
	add      r1, r2, r1, lsl #2       ; 02014548 011182e0
	add      r1, r1, #0x1000          ; 0201454C 011a81e2
	ldr      r1, [r1, #0x4e8]         ; 02014550 e81491e5
	cmp      r1, #8                   ; 02014554 080051e3
	bne      .loc_02014568            ; 02014558 0200001a
	mov      r1, #9                   ; 0201455C 0910a0e3
	mov      r2, #0                   ; 02014560 0020a0e3
	bl       Sub_0201428C             ; 02014564 48ffffeb
.loc_02014568:
	ldrh     r0, [r6, #0x10]          ; 02014568 b001d6e1
	mov      r2, r6                   ; 0201456C 0620a0e1
	mov      r1, #3                   ; 02014570 0310a0e3
	bl       Sub_0201428C             ; 02014574 44ffffeb
	ldrh     r0, [r6, #0x10]          ; 02014578 b001d6e1
	ldr      r1, [r4]                 ; 0201457C 001094e5
	sub      r0, r0, #1               ; 02014580 010040e2
	add      r0, r1, r0, lsl #2       ; 02014584 000181e0
	add      r0, r0, #0x1000          ; 02014588 010a80e2
	str      r5, [r0, #0x4e8]         ; 0201458C e85480e5
	b        .loc_02014730            ; 02014590 660000ea
.loc_02014594:
	mov      r0, r6                   ; 02014594 0600a0e1
	bl       CacheMpu_02014C40        ; 02014598 a80100eb
	b        .loc_02014730            ; 0201459C 630000ea
.loc_020145A0:
	bl       CacheMpu_020151CC        ; 020145A0 090300eb
	b        .loc_02014730            ; 020145A4 610000ea
.loc_020145A8:
	ldr      r4, [pc, #0x1cc]         ; 020145A8 cc419fe5
	mov      r6, r5                   ; 020145AC 0560a0e1
.loc_020145B0:
	mul      sb, r6, r4               ; 020145B0 960409e0
	ldr      r1, [r8]                 ; 020145B4 001098e5
	add      r2, r1, sb               ; 020145B8 092081e0
	add      r0, r2, #0x1000          ; 020145BC 010a82e2
	ldrb     r0, [r0, #0xd52]         ; 020145C0 520dd0e5
	cmp      r0, #0                   ; 020145C4 000050e3
	addne    r2, r2, #0x1d00          ; 020145C8 1d2c8212
	ldrhne   r3, [r2, #0x50]          ; 020145CC b035d211
	cmpne    r3, #0                   ; 020145D0 00005313
	beq      .loc_02014600            ; 020145D4 0900000a
	add      r0, r1, #0x6c            ; 020145D8 6c0081e2
	add      r0, r0, #0x1800          ; 020145DC 060b80e2
	ldrh     r2, [r2, #0x4e]          ; 020145E0 be24d2e1
	add      r0, r0, sb               ; 020145E4 090080e0
	add      r1, r1, #0x1340          ; 020145E8 4d1d81e2
	bl       Sub_020163B4             ; 020145EC 700700eb
	ldr      r0, [r8]                 ; 020145F0 000098e5
	add      r0, r0, sb               ; 020145F4 090080e0
	add      r0, r0, #0x1d00          ; 020145F8 1d0c80e2
	strh     r5, [r0, #0x50]          ; 020145FC b055c0e1
.loc_02014600:
	add      r0, r6, #1               ; 02014600 010086e2
	and      r6, r0, #0xff            ; 02014604 ff6000e2
	cmp      r6, #0x10                ; 02014608 100056e3
	blo      .loc_020145B0            ; 0201460C e7ffff3a
	bl       Sub_020187A4             ; 02014610 631000eb
	mov      r5, r0                   ; 02014614 0050a0e1
	bl       Sub_020187B8             ; 02014618 661000eb
	mov      r4, r0                   ; 0201461C 0040a0e1
	bl       Sub_020187CC             ; 02014620 691000eb
	mov      r2, r0                   ; 02014624 0020a0e1
	mov      r0, r5                   ; 02014628 0500a0e1
	mov      r1, r4                   ; 0201462C 0410a0e1
	bl       Sub_020164E0             ; 02014630 aa0700eb
	b        .loc_02014730            ; 02014634 3d0000ea
.loc_02014638:
	ldrh     r0, [r6, #2]             ; 02014638 b200d6e1
	cmp      r0, #0xf                 ; 0201463C 0f0050e3
	addls    pc, pc, r0, lsl #2       ; 02014640 00f18f90
	b        .loc_02014694            ; 02014644 120000ea
.loc_02014648:
	b        .loc_02014694            ; 02014648 110000ea
.loc_0201464C:
	b        .loc_02014688            ; 0201464C 0d0000ea
.loc_02014650:
	b        .loc_02014694            ; 02014650 0f0000ea
.loc_02014654:
	b        .loc_02014694            ; 02014654 0e0000ea
.loc_02014658:
	b        .loc_02014688            ; 02014658 0a0000ea
.loc_0201465C:
	b        .loc_02014688            ; 0201465C 090000ea
.loc_02014660:
	b        .loc_02014688            ; 02014660 080000ea
.loc_02014664:
	b        .loc_02014694            ; 02014664 0a0000ea
.loc_02014668:
	b        .loc_02014688            ; 02014668 060000ea
.loc_0201466C:
	b        .loc_02014688            ; 0201466C 050000ea
.loc_02014670:
	b        .loc_02014694            ; 02014670 070000ea
.loc_02014674:
	b        .loc_02014694            ; 02014674 060000ea
.loc_02014678:
	b        .loc_02014694            ; 02014678 050000ea
.loc_0201467C:
	b        .loc_02014694            ; 0201467C 040000ea
.loc_02014680:
	b        .loc_02014694            ; 02014680 030000ea
.loc_02014684:
	b        .loc_02014694            ; 02014684 020000ea
.loc_02014688:
	mov      r0, r5                   ; 02014688 0500a0e1
	mov      r1, #9                   ; 0201468C 0910a0e3
	b        .loc_0201472C            ; 02014690 250000ea
.loc_02014694:
	b        .loc_02014724            ; 02014694 220000ea
.loc_02014698:
	ldrh     r0, [r6]                 ; 02014698 b000d6e1
	cmp      r0, #0x1d                ; 0201469C 1d0050e3
	addls    pc, pc, r0, lsl #2       ; 020146A0 00f18f90
	b        .loc_02014724            ; 020146A4 1e0000ea
.loc_020146A8:
	b        .loc_02014720            ; 020146A8 1c0000ea
.loc_020146AC:
	b        .loc_02014724            ; 020146AC 1c0000ea
.loc_020146B0:
	b        .loc_02014724            ; 020146B0 1b0000ea
.loc_020146B4:
	b        .loc_02014724            ; 020146B4 1a0000ea
.loc_020146B8:
	b        .loc_02014724            ; 020146B8 190000ea
.loc_020146BC:
	b        .loc_02014724            ; 020146BC 180000ea
.loc_020146C0:
	b        .loc_02014724            ; 020146C0 170000ea
.loc_020146C4:
	b        .loc_02014720            ; 020146C4 150000ea
.loc_020146C8:
	b        .loc_02014720            ; 020146C8 140000ea
.loc_020146CC:
	b        .loc_02014724            ; 020146CC 140000ea
.loc_020146D0:
	b        .loc_02014724            ; 020146D0 130000ea
.loc_020146D4:
	b        .loc_02014724            ; 020146D4 120000ea
.loc_020146D8:
	b        .loc_02014724            ; 020146D8 110000ea
.loc_020146DC:
	b        .loc_02014720            ; 020146DC 0f0000ea
.loc_020146E0:
	b        .loc_02014720            ; 020146E0 0e0000ea
.loc_020146E4:
	b        .loc_02014720            ; 020146E4 0d0000ea
.loc_020146E8:
	b        .loc_02014724            ; 020146E8 0d0000ea
.loc_020146EC:
	b        .loc_02014720            ; 020146EC 0b0000ea
.loc_020146F0:
	b        .loc_02014720            ; 020146F0 0a0000ea
.loc_020146F4:
	b        .loc_02014724            ; 020146F4 0a0000ea
.loc_020146F8:
	b        .loc_02014724            ; 020146F8 090000ea
.loc_020146FC:
	b        .loc_02014720            ; 020146FC 070000ea
.loc_02014700:
	b        .loc_02014724            ; 02014700 070000ea
.loc_02014704:
	b        .loc_02014724            ; 02014704 060000ea
.loc_02014708:
	b        .loc_02014724            ; 02014708 050000ea
.loc_0201470C:
	b        .loc_02014720            ; 0201470C 030000ea
.loc_02014710:
	b        .loc_02014724            ; 02014710 030000ea
.loc_02014714:
	b        .loc_02014724            ; 02014714 020000ea
.loc_02014718:
	b        .loc_02014724            ; 02014718 010000ea
.loc_0201471C:
	b        .loc_02014720            ; 0201471C ffffffea
.loc_02014720:
	b        .loc_02014688            ; 02014720 d8ffffea
.loc_02014724:
	mov      r0, #0                   ; 02014724 0000a0e3
	mov      r1, #8                   ; 02014728 0810a0e3
.loc_0201472C:
	bl       Sub_02015414             ; 0201472C 380300eb
.loc_02014730:
	ldr      r4, [pc, #0x40]          ; 02014730 40409fe5
	mov      r5, #0                   ; 02014734 0050a0e3
	cmp      r7, #0x11                ; 02014738 110057e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0201473C f883bd18
	ldr      r1, [r4]                 ; 02014740 001094e5
	mov      r2, #0x7d00              ; 02014744 7d2ca0e3
	add      r0, r1, #0x1000          ; 02014748 010a81e2
	ldr      r6, [r0, #0x4e4]         ; 0201474C e46490e5
	mov      r0, r5                   ; 02014750 0500a0e1
	bl       Memcpy_02007EF0          ; 02014754 e5cdffeb
	str      r5, [r4]                 ; 02014758 005084e5
	cmp      r6, #0                   ; 0201475C 000056e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 02014760 f883bd08
	mov      r0, r5                   ; 02014764 0500a0e1
	mov      r2, r5                   ; 02014768 0520a0e1
	mov      r1, #0xc                 ; 0201476C 0c10a0e3
	blx      r6                       ; 02014770 36ff2fe1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02014774 f883bde8
	.word    0x0215F9C0          ; 02014778
	.word    0x000005D4          ; 0201477C


Sub_02014780::
; Uses multiply instructions
; Contains a loop
; arm at 0x02014780, 0x4C0 bytes
; calls: Sub_02018E20, MiCpuCopy8, Sub_0201428C, Sub_020153E4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02014780 f04f2de9
	sub      sp, sp, #0x34            ; 02014784 34d04de2
	ldr      sb, [pc, #0x4a4]         ; 02014788 a4949fe5
	movs     r6, r1                   ; 0201478C 0160b0e1
	ldr      r7, [pc, #0x4a0]         ; 02014790 a0749fe5
	addeq    sp, sp, #0x34            ; 02014794 34d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014798 f08fbd08
	cmp      r6, #0xf                 ; 0201479C 0f0056e3
	addhi    sp, sp, #0x34            ; 020147A0 34d08d82
	pophi    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020147A4 f08fbd88
	add      r1, sp, #0x20            ; 020147A8 20108de2
	mov      r2, r6                   ; 020147AC 0620a0e1
	add      r0, r0, #0xa             ; 020147B0 0a0080e2
	bl       Sub_02018E20             ; 020147B4 991100eb
	ldrb     r8, [sp, #0x20]          ; 020147B8 2080dde5
	ldr      r1, [sb]                 ; 020147BC 001099e5
	sub      r3, r6, #1               ; 020147C0 013046e2
	add      r2, r1, r3, lsl #2       ; 020147C4 032181e0
	add      r2, r2, #0x1000          ; 020147C8 012a82e2
	ldr      r4, [r2, #0x4e8]         ; 020147CC e84492e5
	mov      r5, r0                   ; 020147D0 0050a0e1
	cmp      r8, #0xb                 ; 020147D4 0b0058e3
	addls    pc, pc, r8, lsl #2       ; 020147D8 08f18f90
	b        .loc_02014C2C            ; 020147DC 120100ea
.loc_020147E0:
	b        .loc_02014C2C            ; 020147E0 110100ea
.loc_020147E4:
	b        .loc_02014C2C            ; 020147E4 100100ea
.loc_020147E8:
	b        .loc_02014C2C            ; 020147E8 0f0100ea
.loc_020147EC:
	b        .loc_02014C2C            ; 020147EC 0e0100ea
.loc_020147F0:
	b        .loc_02014C2C            ; 020147F0 0d0100ea
.loc_020147F4:
	b        .loc_02014C2C            ; 020147F4 0c0100ea
.loc_020147F8:
	b        .loc_02014C2C            ; 020147F8 0b0100ea
.loc_020147FC:
	b        .loc_02014810            ; 020147FC 030000ea
.loc_02014800:
	b        .loc_02014A90            ; 02014800 a20000ea
.loc_02014804:
	b        .loc_02014B38            ; 02014804 cb0000ea
.loc_02014808:
	b        .loc_02014BA0            ; 02014808 e40000ea
.loc_0201480C:
	b        .loc_02014C2C            ; 0201480C 060100ea
.loc_02014810:
	cmp      r5, #0                   ; 02014810 000055e3
	mov      sl, #1                   ; 02014814 01a0a0e3
	mov      r8, sb                   ; 02014818 0980a0e1
	addeq    sp, sp, #0x34            ; 0201481C 34d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014820 f08fbd08
	cmp      r4, #2                   ; 02014824 020054e3
	bne      .loc_020148B8            ; 02014828 2200001a
	add      r1, sp, #0               ; 0201482C 00108de2
	mov      r2, #0x1d                ; 02014830 1d20a0e3
	bl       MiCpuCopy8               ; 02014834 31ceffeb
	ldr      r1, [sb]                 ; 02014838 001099e5
	sub      r0, r6, #1               ; 0201483C 010046e2
	add      r1, r1, r0, lsl #2       ; 02014840 001181e0
	ldr      r2, [sp]                 ; 02014844 00209de5
	add      r1, r1, #0x1000          ; 02014848 011a81e2
	str      r2, [r1, #0x4a8]         ; 0201484C a82481e5
	ldr      r1, [sb]                 ; 02014850 001099e5
	ldrh     r2, [sp, #0x1a]          ; 02014854 ba21dde1
	add      r1, r1, r0, lsl #1       ; 02014858 801081e0
	add      r1, r1, #0x1400          ; 0201485C 051b81e2
	strh     r2, [r1, #0x8a]          ; 02014860 ba28c1e1
	ldr      r1, [sb]                 ; 02014864 001099e5
	mov      fp, #0x16                ; 02014868 16b0a0e3
	add      r1, r1, #0x1340          ; 0201486C 4d1d81e2
	mla      r1, r0, fp, r1           ; 02014870 901b21e0
	add      r0, sp, #4               ; 02014874 04008de2
	mov      r2, fp                   ; 02014878 0b20a0e1
	bl       MiCpuCopy8               ; 0201487C 1fceffeb
	ldr      r0, [sb]                 ; 02014880 000099e5
	sub      r3, r6, #1               ; 02014884 013046e2
	add      r1, r0, #0x1340          ; 02014888 4d1d80e2
	mul      r0, r3, fp               ; 0201488C 930b00e0
	ldrb     sb, [r1, r0]             ; 02014890 0090d1e7
	and      r3, r6, #0xff            ; 02014894 ff3006e2
	lsl      r3, r3, #0x1c            ; 02014898 033ea0e1
	bic      sb, sb, #0xf0            ; 0201489C f090c9e3
	orr      r3, sb, r3, lsr #24      ; 020148A0 233c89e1
	strb     r3, [r1, r0]             ; 020148A4 0030c1e7
	add      r2, sp, #4               ; 020148A8 04208de2
	mov      r0, r6                   ; 020148AC 0600a0e1
	mov      r1, #0xa                 ; 020148B0 0a10a0e3
	bl       Sub_0201428C             ; 020148B4 74feffeb
.loc_020148B8:
	cmp      r4, #0xa                 ; 020148B8 0a0054e3
	addne    sp, sp, #0x34            ; 020148BC 34d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020148C0 f08fbd18
	ldrb     r5, [r5, #0x1c]          ; 020148C4 1c50d5e5
	mov      r1, #0                   ; 020148C8 0010a0e3
	cmp      r5, #0x10                ; 020148CC 100055e3
	bhs      .loc_0201490C            ; 020148D0 0d00002a
	ldr      r4, [r8]                 ; 020148D4 004098e5
	mla      r0, r5, r7, r4           ; 020148D8 954720e0
	add      r2, r0, #0x1000          ; 020148DC 012a80e2
	ldrb     r3, [r2, #0xd52]         ; 020148E0 523dd2e5
	cmp      r3, #0                   ; 020148E4 000053e3
	beq      .loc_0201490C            ; 020148E8 0700000a
	sub      r3, r6, #1               ; 020148EC 013046e2
	add      r4, r4, r3, lsl #2       ; 020148F0 034184e0
	ldr      r3, [r2, #0xd40]         ; 020148F4 403d92e5
	add      r2, r4, #0x1000          ; 020148F8 012a84e2
	ldr      r4, [r2, #0x4a8]         ; 020148FC a84492e5
	ldr      r2, [r3, #0x14]          ; 02014900 142093e5
	cmp      r4, r2                   ; 02014904 020054e1
	beq      .loc_02014928            ; 02014908 0600000a
.loc_0201490C:
	ldr      r1, [r8]                 ; 0201490C 001098e5
	sub      r0, r6, #1               ; 02014910 010046e2
	add      r0, r1, r0, lsl #1       ; 02014914 800081e0
	add      r0, r0, #0x1700          ; 02014918 170c80e2
	mov      r1, #4                   ; 0201491C 0410a0e3
	strh     r1, [r0, #0x54]          ; 02014920 b415c0e1
	b        .loc_02014998            ; 02014924 1b0000ea
.loc_02014928:
	mov      r3, r1                   ; 02014928 0130a0e1
	add      r0, r0, #0x1d00          ; 0201492C 1d0c80e2
	b        .loc_0201494C            ; 02014930 050000ea
.loc_02014934:
	ldrh     r2, [r0, #0x4e]          ; 02014934 be24d0e1
	tst      r2, sl, lsl r3           ; 02014938 1a0312e1
	addne    r1, r1, #1               ; 0201493C 01108112
	add      r2, r3, #1               ; 02014940 012083e2
	andne    r1, r1, #0xff            ; 02014944 ff100112
	and      r3, r2, #0xff            ; 02014948 ff3002e2
.loc_0201494C:
	cmp      r3, #0x10                ; 0201494C 100053e3
	blo      .loc_02014934            ; 02014950 f7ffff3a
	ldr      r2, [r8]                 ; 02014954 002098e5
	mla      r0, r5, r7, r2           ; 02014958 952720e0
	add      r0, r0, #0x1000          ; 0201495C 010a80e2
	ldr      r0, [r0, #0xd40]         ; 02014960 400d90e5
	ldrb     r0, [r0, #0x18]          ; 02014964 1800d0e5
	cmp      r1, r0                   ; 02014968 000051e1
	blo      .loc_02014998            ; 0201496C 0900003a
	sub      r0, r6, #1               ; 02014970 010046e2
	add      r1, r2, r0, lsl #1       ; 02014974 801082e0
	add      r3, r1, #0x1700          ; 02014978 173c81e2
	mov      r2, #0                   ; 0201497C 0020a0e3
	mov      r0, r6                   ; 02014980 0600a0e1
	mov      r1, #0xb                 ; 02014984 0b10a0e3
	strh     r2, [r3, #0x54]          ; 02014988 b425c3e1
	bl       Sub_0201428C             ; 0201498C 3efeffeb
	add      sp, sp, #0x34            ; 02014990 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014994 f08fbde8
.loc_02014998:
	ldr      sb, [r8]                 ; 02014998 009098e5
	sub      r4, r6, #1               ; 0201499C 014046e2
	add      r0, sb, r4, lsl #1       ; 020149A0 840089e0
	add      r3, r0, #0x1700          ; 020149A4 173c80e2
	ldrh     r0, [r3, #0x54]          ; 020149A8 b405d3e1
	mov      r1, #1                   ; 020149AC 0110a0e3
	cmp      r0, #3                   ; 020149B0 030050e3
	beq      .loc_020149C8            ; 020149B4 0300000a
	cmp      r0, #4                   ; 020149B8 040050e3
	beq      .loc_02014A74            ; 020149BC 2c00000a
	add      sp, sp, #0x34            ; 020149C0 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020149C4 f08fbde8
.loc_020149C8:
	add      r0, sb, #0x1500          ; 020149C8 150c89e2
	ldrh     r0, [r0, #0x36]          ; 020149CC b603d0e1
	lsl      r2, r1, r6               ; 020149D0 1126a0e1
	tst      r0, r1, lsl r6           ; 020149D4 110610e1
	addne    sp, sp, #0x34            ; 020149D8 34d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020149DC f08fbd18
	add      r0, sb, #0x1000          ; 020149E0 010a89e2
	ldrb     r1, [r0, #0x535]         ; 020149E4 3515d0e5
	lsl      sb, r2, #0x10            ; 020149E8 0298a0e1
	mul      r3, r5, r7               ; 020149EC 950703e0
	add      r1, r1, #1               ; 020149F0 011081e2
	strb     r1, [r0, #0x535]         ; 020149F4 3515c0e5
	ldr      r0, [r8]                 ; 020149F8 000098e5
	mov      r2, #0                   ; 020149FC 0020a0e3
	add      r1, r0, #0x1500          ; 02014A00 151c80e2
	ldrh     r7, [r1, #0x36]          ; 02014A04 b673d1e1
	mov      r0, r6                   ; 02014A08 0600a0e1
	orr      r6, r7, sb, lsr #16      ; 02014A0C 296887e1
	strh     r6, [r1, #0x36]          ; 02014A10 b663c1e1
	ldr      r6, [r8]                 ; 02014A14 006098e5
	mov      r1, #5                   ; 02014A18 0510a0e3
	add      r6, r6, r4               ; 02014A1C 046086e0
	add      r6, r6, #0x1000          ; 02014A20 016a86e2
	strb     r5, [r6, #0x526]         ; 02014A24 2655c6e5
	ldr      r5, [r8]                 ; 02014A28 005098e5
	add      r5, r5, #0x4e            ; 02014A2C 4e5085e2
	add      r6, r5, #0x1d00          ; 02014A30 1d6c85e2
	ldrh     r5, [r6, r3]             ; 02014A34 b35096e1
	orr      r5, r5, sb, lsr #16      ; 02014A38 295885e1
	strh     r5, [r6, r3]             ; 02014A3C b35086e1
	ldr      r5, [r8]                 ; 02014A40 005098e5
	add      r5, r5, #0xd50           ; 02014A44 d55e85e2
	add      r6, r5, #0x1000          ; 02014A48 016a85e2
	ldrh     r5, [r6, r3]             ; 02014A4C b35096e1
	orr      r5, r5, sb, lsr #16      ; 02014A50 295885e1
	strh     r5, [r6, r3]             ; 02014A54 b35086e1
	ldr      r3, [r8]                 ; 02014A58 003098e5
	add      r3, r3, r4, lsl #1       ; 02014A5C 843083e0
	add      r3, r3, #0x1700          ; 02014A60 173c83e2
	strh     r2, [r3, #0x54]          ; 02014A64 b425c3e1
	bl       Sub_0201428C             ; 02014A68 07feffeb
	add      sp, sp, #0x34            ; 02014A6C 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014A70 f08fbde8
.loc_02014A74:
	mov      r2, #0                   ; 02014A74 0020a0e3
	mov      r0, r6                   ; 02014A78 0600a0e1
	mov      r1, #4                   ; 02014A7C 0410a0e3
	strh     r2, [r3, #0x54]          ; 02014A80 b425c3e1
	bl       Sub_0201428C             ; 02014A84 00feffeb
	add      sp, sp, #0x34            ; 02014A88 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014A8C f08fbde8
.loc_02014A90:
	cmp      r4, #5                   ; 02014A90 050054e3
	mov      r5, #1                   ; 02014A94 0150a0e3
	mov      r2, r7                   ; 02014A98 0720a0e1
	bne      .loc_02014AB8            ; 02014A9C 0500001a
	mov      r0, r6                   ; 02014AA0 0600a0e1
	mov      r1, #0xe                 ; 02014AA4 0e10a0e3
	mov      r2, #0                   ; 02014AA8 0020a0e3
	bl       Sub_0201428C             ; 02014AAC f6fdffeb
	add      sp, sp, #0x34            ; 02014AB0 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014AB4 f08fbde8
.loc_02014AB8:
	cmp      r4, #0xe                 ; 02014AB8 0e0054e3
	addeq    r0, r1, r3, lsl #1       ; 02014ABC 83008100
	addeq    r0, r0, #0x1700          ; 02014AC0 170c8002
	ldrheq   r0, [r0, #0x54]          ; 02014AC4 b405d001
	cmpeq    r0, #2                   ; 02014AC8 02005003
	addne    sp, sp, #0x34            ; 02014ACC 34d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014AD0 f08fbd18
	add      r0, r1, r3               ; 02014AD4 030081e0
	add      r0, r0, #0x1000          ; 02014AD8 010a80e2
	ldrb     r7, [r0, #0x526]         ; 02014ADC 2675d0e5
	add      r0, r1, #0x14c           ; 02014AE0 530f81e2
	mul      r4, r7, r2               ; 02014AE4 970204e0
	add      r7, r0, #0x1c00          ; 02014AE8 077b80e2
	lsl      r0, r5, r6               ; 02014AEC 1506a0e1
	ldrh     r1, [r7, r4]             ; 02014AF0 b41097e1
	lsl      r0, r0, #0x10            ; 02014AF4 0008a0e1
	mov      r2, #0                   ; 02014AF8 0020a0e3
	orr      r0, r1, r0, lsr #16      ; 02014AFC 200881e1
	strh     r0, [r7, r4]             ; 02014B00 b40087e1
	ldr      r1, [sb]                 ; 02014B04 001099e5
	mov      r0, r6                   ; 02014B08 0600a0e1
	add      r1, r1, r4               ; 02014B0C 041081e0
	add      r1, r1, #0x1d00          ; 02014B10 1d1c81e2
	strh     r2, [r1, #0x48]          ; 02014B14 b824c1e1
	ldr      r4, [sb]                 ; 02014B18 004099e5
	mov      r1, #6                   ; 02014B1C 0610a0e3
	add      r3, r4, r3, lsl #1       ; 02014B20 833084e0
	add      r3, r3, #0x1700          ; 02014B24 173c83e2
	strh     r2, [r3, #0x54]          ; 02014B28 b425c3e1
	bl       Sub_0201428C             ; 02014B2C d6fdffeb
	add      sp, sp, #0x34            ; 02014B30 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014B34 f08fbde8
.loc_02014B38:
	cmp      r4, #6                   ; 02014B38 060054e3
	mov      r4, #1                   ; 02014B3C 0140a0e3
	mov      r6, r7                   ; 02014B40 0760a0e1
	addne    sp, sp, #0x34            ; 02014B44 34d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014B48 f08fbd18
	add      r0, r1, r3               ; 02014B4C 030081e0
	add      r0, r0, #0x1000          ; 02014B50 010a80e2
	ldrb     r5, [r0, #0x526]         ; 02014B54 2655d0e5
	cmp      r5, #0xff                ; 02014B58 ff0055e3
	addeq    sp, sp, #0x34            ; 02014B5C 34d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014B60 f08fbd08
	mla      r0, r5, r6, r1           ; 02014B64 951620e0
	add      r0, r0, #0x1d00          ; 02014B68 1d0c80e2
	ldrh     r0, [r0, #0x4a]          ; 02014B6C ba04d0e1
	ldrh     r1, [sp, #0x22]          ; 02014B70 b212dde1
	bl       Sub_020153E4             ; 02014B74 1a0200eb
	ldr      r1, [sb]                 ; 02014B78 001099e5
	ldr      r2, [pc, #0xb8]          ; 02014B7C b8209fe5
	mla      r1, r5, r6, r1           ; 02014B80 951621e0
	add      r1, r1, #0x1d00          ; 02014B84 1d1c81e2
	strh     r0, [r1, #0x4a]          ; 02014B88 ba04c1e1
	ldr      r0, [r2]                 ; 02014B8C 000092e5
	add      sp, sp, #0x34            ; 02014B90 34d08de2
	orr      r0, r0, r4, lsl r5       ; 02014B94 140580e1
	str      r0, [r2]                 ; 02014B98 000082e5
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014B9C f08fbde8
.loc_02014BA0:
	cmp      r4, #6                   ; 02014BA0 060054e3
	mov      r2, #1                   ; 02014BA4 0120a0e3
	bne      .loc_02014BFC            ; 02014BA8 1300001a
	add      r0, r1, r3               ; 02014BAC 030081e0
	add      r0, r0, #0x1000          ; 02014BB0 010a80e2
	ldrb     r0, [r0, #0x526]         ; 02014BB4 2605d0e5
	cmp      r0, #0xff                ; 02014BB8 ff0050e3
	addeq    sp, sp, #0x34            ; 02014BBC 34d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014BC0 f08fbd08
	mul      r4, r0, r7               ; 02014BC4 900704e0
	add      r0, r1, #0x14c           ; 02014BC8 530f81e2
	add      r5, r0, #0x1c00          ; 02014BCC 075b80e2
	mvn      r0, r2, lsl r6           ; 02014BD0 1206e0e1
	lsl      r1, r0, #0x10            ; 02014BD4 0018a0e1
	ldrh     r2, [r5, r4]             ; 02014BD8 b42095e1
	mov      r0, r6                   ; 02014BDC 0600a0e1
	and      r3, r2, r1, lsr #16      ; 02014BE0 213802e0
	mov      r1, #7                   ; 02014BE4 0710a0e3
	mov      r2, #0                   ; 02014BE8 0020a0e3
	strh     r3, [r5, r4]             ; 02014BEC b43085e1
	bl       Sub_0201428C             ; 02014BF0 a5fdffeb
	add      sp, sp, #0x34            ; 02014BF4 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014BF8 f08fbde8
.loc_02014BFC:
	cmp      r4, #7                   ; 02014BFC 070054e3
	addeq    r0, r1, r3, lsl #1       ; 02014C00 83008100
	addeq    r3, r0, #0x1700          ; 02014C04 173c8002
	ldrheq   r0, [r3, #0x54]          ; 02014C08 b405d301
	cmpeq    r0, #5                   ; 02014C0C 05005003
	addne    sp, sp, #0x34            ; 02014C10 34d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014C14 f08fbd18
	mov      r2, #0                   ; 02014C18 0020a0e3
	mov      r0, r6                   ; 02014C1C 0600a0e1
	mov      r1, #8                   ; 02014C20 0810a0e3
	strh     r2, [r3, #0x54]          ; 02014C24 b425c3e1
	bl       Sub_0201428C             ; 02014C28 97fdffeb
.loc_02014C2C:
	add      sp, sp, #0x34            ; 02014C2C 34d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02014C30 f08fbde8
	.word    0x0215F9C0          ; 02014C34
	.word    0x000005D4          ; 02014C38
	.word    0x0215F900          ; 02014C3C


CacheMpu_02014C40::
; Uses multiply instructions
; Contains a loop
; arm at 0x02014C40, 0xAC bytes, class: cache_mpu
; calls: CacheMpu_02011FB0, Sub_02014780
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02014C40 70402de9
	mov      ip, #0                   ; 02014C44 00c0a0e3
	ldr      r2, [pc, #0x8c]          ; 02014C48 8c209fe5
	ldr      r1, [pc, #0x8c]          ; 02014C4C 8c109fe5
	mov      r4, r0                   ; 02014C50 0040a0e1
	mov      r3, ip                   ; 02014C54 0c30a0e1
.loc_02014C58:
	ldr      r0, [r2]                 ; 02014C58 000092e5
	mla      r5, ip, r1, r0           ; 02014C5C 9c0125e0
	add      r0, r5, #0x1000          ; 02014C60 010a85e2
	ldrb     r0, [r0, #0xd52]         ; 02014C64 520dd0e5
	cmp      r0, #0                   ; 02014C68 000050e3
	addne    r0, r5, #0x1d00          ; 02014C6C 1d0c8512
	strhne   r3, [r0, #0x4a]          ; 02014C70 ba34c011
	add      r0, ip, #1               ; 02014C74 01008ce2
	lsl      r0, r0, #0x10            ; 02014C78 0008a0e1
	lsr      ip, r0, #0x10            ; 02014C7C 20c8a0e1
	cmp      ip, #0x10                ; 02014C80 10005ce3
	blo      .loc_02014C58            ; 02014C84 f3ffff3a
	ldr      r0, [pc, #0x54]          ; 02014C88 54009fe5
	mov      r1, #0                   ; 02014C8C 0010a0e3
	ldr      r5, [pc, #0x50]          ; 02014C90 50509fe5
	str      r1, [r0]                 ; 02014C94 001080e5
	mov      r6, #1                   ; 02014C98 0160a0e3
.loc_02014C9C:
	mov      r0, r4                   ; 02014C9C 0400a0e1
	mov      r1, r6                   ; 02014CA0 0610a0e1
	bl       CacheMpu_02011FB0        ; 02014CA4 c1f4ffeb
	cmp      r0, #0                   ; 02014CA8 000050e3
	ldrhne   r1, [r0]                 ; 02014CAC b010d011
	cmpne    r1, r5                   ; 02014CB0 05005111
	cmpne    r1, #0                   ; 02014CB4 00005113
	beq      .loc_02014CC4            ; 02014CB8 0100000a
	mov      r1, r6                   ; 02014CBC 0610a0e1
	bl       Sub_02014780             ; 02014CC0 aefeffeb
.loc_02014CC4:
	add      r0, r6, #1               ; 02014CC4 010086e2
	lsl      r0, r0, #0x10            ; 02014CC8 0008a0e1
	lsr      r6, r0, #0x10            ; 02014CCC 2068a0e1
	cmp      r6, #0xf                 ; 02014CD0 0f0056e3
	bls      .loc_02014C9C            ; 02014CD4 f0ffff9a
	pop      {r4, r5, r6, pc}         ; 02014CD8 7080bde8
	.word    0x0215F9C0          ; 02014CDC
	.word    0x000005D4          ; 02014CE0
	.word    0x0215F900          ; 02014CE4
	.word    0x0000FFFF          ; 02014CE8


CacheMpu_02014CEC::
; General logic (not yet identified)
; arm at 0x02014CEC, 0x3C bytes, class: cache_mpu
; calls: Sub_02018DA8, CacheMpu_02016198
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02014CEC 38402de9
	sub      sp, sp, #8               ; 02014CF0 08d04de2
	ldr      r4, [pc, #0x28]          ; 02014CF4 28409fe5
	mov      r5, r1                   ; 02014CF8 0150a0e1
	ldr      r1, [r4]                 ; 02014CFC 001094e5
	strb     r0, [sp]                 ; 02014D00 0000cde5
	add      r0, sp, #0               ; 02014D04 00008de2
	bl       Sub_02018DA8             ; 02014D08 261000eb
	ldr      r2, [r4]                 ; 02014D0C 002094e5
	mov      r1, r5                   ; 02014D10 0510a0e1
	mov      r0, #6                   ; 02014D14 0600a0e3
	bl       CacheMpu_02016198        ; 02014D18 1e0500eb
	add      sp, sp, #8               ; 02014D1C 08d08de2
	pop      {r3, r4, r5, pc}         ; 02014D20 3880bde8
	.word    0x0215F9C0          ; 02014D24


CacheMpu_02014D28::
; Uses multiply instructions
; Contains a loop
; arm at 0x02014D28, 0x190 bytes, class: cache_mpu
; calls: MiCpuFill8, Sub_02018DA8, MiCpuCopy8, CacheMpu_02016198
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02014D28 70402de9
	sub      sp, sp, #0x18            ; 02014D2C 18d04de2
	add      r4, sp, #6               ; 02014D30 06408de2
	mov      r6, #0                   ; 02014D34 0060a0e3
	mov      r0, r4                   ; 02014D38 0400a0e1
	mov      r1, r6                   ; 02014D3C 0610a0e1
	mov      r2, #0x10                ; 02014D40 1020a0e3
	mvn      r5, #0                   ; 02014D44 0050e0e3
	bl       MiCpuFill8               ; 02014D48 8eccffeb
	ldr      r1, [pc, #0x158]         ; 02014D4C 58119fe5
	mov      r0, #1                   ; 02014D50 0100a0e3
	ldr      r1, [r1]                 ; 02014D54 001091e5
.loc_02014D58:
	add      r2, r1, r0, lsl #2       ; 02014D58 002181e0
	add      r2, r2, #0x1000          ; 02014D5C 012a82e2
	ldr      r2, [r2, #0x4e4]         ; 02014D60 e42492e5
	cmp      r2, #5                   ; 02014D64 050052e3
	bne      .loc_02014D84            ; 02014D68 0500001a
	add      r2, r1, r0               ; 02014D6C 002081e0
	add      r2, r2, #0x1500          ; 02014D70 152c82e2
	ldrsb    r3, [r2, #0x25]          ; 02014D74 d532d2e1
	ldrb     r2, [r4, r3]             ; 02014D78 0320d4e7
	add      r2, r2, #1               ; 02014D7C 012082e2
	strb     r2, [r4, r3]             ; 02014D80 0320c4e7
.loc_02014D84:
	add      r0, r0, #1               ; 02014D84 010080e2
	lsl      r0, r0, #0x10            ; 02014D88 0008a0e1
	lsr      r0, r0, #0x10            ; 02014D8C 2008a0e1
	cmp      r0, #0xf                 ; 02014D90 0f0050e3
	bls      .loc_02014D58            ; 02014D94 efffff9a
	; ptr 0x02146198
	ldr      r2, [pc, #0x110]         ; 02014D98 10219fe5
	ldr      r4, [pc, #0x110]         ; 02014D9C 10419fe5
	ldrb     r3, [r2]                 ; 02014DA0 0030d2e5
	mov      r0, #0                   ; 02014DA4 0000a0e3
	add      ip, sp, #6               ; 02014DA8 06c08de2
.loc_02014DAC:
	add      r2, r3, #1               ; 02014DAC 012083e2
	lsr      r3, r2, #0x1f            ; 02014DB0 a23fa0e1
	rsb      r2, r3, r2, lsl #28      ; 02014DB4 022e63e0
	add      r2, r3, r2, ror #28      ; 02014DB8 622e83e0
	and      r3, r2, #0xff            ; 02014DBC ff3002e2
	mla      r2, r3, r4, r1           ; 02014DC0 931422e0
	add      r2, r2, #0x1000          ; 02014DC4 012a82e2
	ldrb     r2, [r2, #0xd52]         ; 02014DC8 522dd2e5
	cmp      r2, #0                   ; 02014DCC 000052e3
	ldrbne   r2, [ip, r3]             ; 02014DD0 0320dc17
	cmpne    r2, #0                   ; 02014DD4 00005213
	lslne    r0, r3, #0x18            ; 02014DD8 030ca011
	asrne    r5, r0, #0x18            ; 02014DDC 405ca011
	bne      .loc_02014DF4            ; 02014DE0 0300001a
	add      r0, r0, #1               ; 02014DE4 010080e2
	and      r0, r0, #0xff            ; 02014DE8 ff0000e2
	cmp      r0, #0x10                ; 02014DEC 100050e3
	blo      .loc_02014DAC            ; 02014DF0 edffff3a
.loc_02014DF4:
	cmn      r5, #1                   ; 02014DF4 010075e3
	addeq    sp, sp, #0x18            ; 02014DF8 18d08d02
	moveq    r0, #0x15                ; 02014DFC 1500a003
	popeq    {r4, r5, r6, pc}         ; 02014E00 7080bd08
	; ptr 0x02146198
	ldr      r2, [pc, #0xa4]          ; 02014E04 a4209fe5
	mov      r0, #1                   ; 02014E08 0100a0e3
	strb     r5, [r2]                 ; 02014E0C 0050c2e5
	mov      r3, r0                   ; 02014E10 0030a0e1
.loc_02014E14:
	add      r2, r1, r0, lsl #2       ; 02014E14 002181e0
	add      r2, r2, #0x1000          ; 02014E18 012a82e2
	ldr      r2, [r2, #0x4e4]         ; 02014E1C e42492e5
	cmp      r2, #5                   ; 02014E20 050052e3
	addeq    r2, r1, r0               ; 02014E24 00208100
	addeq    r2, r2, #0x1500          ; 02014E28 152c8202
	ldrsbeq  r2, [r2, #0x25]          ; 02014E2C d522d201
	cmpeq    r5, r2                   ; 02014E30 02005501
	lsleq    r2, r3, r0               ; 02014E34 1320a001
	add      r0, r0, #1               ; 02014E38 010080e2
	lsl      r0, r0, #0x10            ; 02014E3C 0008a0e1
	lsleq    r2, r2, #0x10            ; 02014E40 0228a001
	lsr      r0, r0, #0x10            ; 02014E44 2008a0e1
	orreq    r6, r6, r2, lsr #16      ; 02014E48 22688601
	cmp      r0, #0xf                 ; 02014E4C 0f0050e3
	bls      .loc_02014E14            ; 02014E50 efffff9a
	mov      r2, #3                   ; 02014E54 0320a0e3
	add      r0, sp, #0               ; 02014E58 00008de2
	strb     r2, [sp]                 ; 02014E5C 0020cde5
	strh     r5, [sp, #2]             ; 02014E60 b250cde1
	bl       Sub_02018DA8             ; 02014E64 cf0f00eb
	movs     r1, r0                   ; 02014E68 0010b0e1
	beq      .loc_02014E90            ; 02014E6C 0700000a
	ldr      r0, [pc, #0x34]          ; 02014E70 34009fe5
	ldr      r3, [pc, #0x38]          ; 02014E74 38309fe5
	ldr      r0, [r0]                 ; 02014E78 000090e5
	mov      r2, #0xe4                ; 02014E7C e420a0e3
	add      r0, r0, #0x388           ; 02014E80 e20f80e2
	add      r0, r0, #0x1400          ; 02014E84 050b80e2
	mla      r0, r5, r3, r0           ; 02014E88 950320e0
	bl       MiCpuCopy8               ; 02014E8C 9bccffeb
.loc_02014E90:
	ldr      r0, [pc, #0x14]          ; 02014E90 14009fe5
	mov      r1, r6                   ; 02014E94 0610a0e1
	ldr      r2, [r0]                 ; 02014E98 002090e5
	mov      r0, #0xea                ; 02014E9C ea00a0e3
	bl       CacheMpu_02016198        ; 02014EA0 bc0400eb
	add      sp, sp, #0x18            ; 02014EA4 18d08de2
	pop      {r4, r5, r6, pc}         ; 02014EA8 7080bde8
	.word    0x0215F9C0          ; 02014EAC
	.word    0x02146198          ; 02014EB0
	.word    0x000005D4          ; 02014EB4


Sub_02014EB8::
; General logic (not yet identified)
; arm at 0x02014EB8, 0x9C bytes
; calls: Sub_0200A854, Sub_0200B2EC, Sub_0200B3A4, Sub_0200B5B0, Sub_0200B4C0
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02014EB8 f0402de9
	sub      sp, sp, #0x4c            ; 02014EBC 4cd04de2
	ldr      r4, [r0, #0x14]          ; 02014EC0 144090e5
	ldr      r5, [r0, #0x10]          ; 02014EC4 105090e5
	ldr      r1, [r4, #0x14]          ; 02014EC8 141094e5
	add      r0, r4, #0x10            ; 02014ECC 100084e2
	ldr      r7, [r5, #4]             ; 02014ED0 047095e5
	bl       Sub_0200A854             ; 02014ED4 5ed6ffeb
	movs     r6, r0                   ; 02014ED8 0060b0e1
	ldreq    r6, [r4, #0x18]          ; 02014EDC 18609405
	add      r4, sp, #4               ; 02014EE0 04408de2
	mov      r0, r4                   ; 02014EE4 0400a0e1
	bl       Sub_0200B2EC             ; 02014EE8 ffd8ffeb
	ldr      r2, [r5]                 ; 02014EEC 002095e5
	mvn      ip, #0                   ; 02014EF0 00c0e0e3
	mov      r0, r4                   ; 02014EF4 0400a0e1
	mov      r1, r6                   ; 02014EF8 0610a0e1
	add      r3, r2, r7               ; 02014EFC 073082e0
	str      ip, [sp]                 ; 02014F00 00c08de5
	bl       Sub_0200B3A4             ; 02014F04 26d9ffeb
	cmp      r0, #0                   ; 02014F08 000050e3
	beq      .loc_02014F34            ; 02014F0C 0800000a
	ldr      r1, [r5, #8]             ; 02014F10 081095e5
	mov      r0, r4                   ; 02014F14 0400a0e1
	mov      r2, r7                   ; 02014F18 0720a0e1
	bl       Sub_0200B5B0             ; 02014F1C a3d9ffeb
	cmp      r7, r0                   ; 02014F20 000057e1
	moveq    r0, #2                   ; 02014F24 0200a003
	streq    r0, [r5, #0xc]           ; 02014F28 0c008505
	add      r0, sp, #4               ; 02014F2C 04008de2
	bl       Sub_0200B4C0             ; 02014F30 62d9ffeb
.loc_02014F34:
	ldr      r0, [r5, #0xc]           ; 02014F34 0c0095e5
	cmp      r0, #2                   ; 02014F38 020050e3
	movne    r0, #0                   ; 02014F3C 0000a013
	strne    r0, [r5]                 ; 02014F40 00008515
	movne    r0, #2                   ; 02014F44 0200a013
	strne    r0, [r5, #0xc]           ; 02014F48 0c008515
	add      sp, sp, #0x4c            ; 02014F4C 4cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02014F50 f080bde8


Sub_02014F54::
; Uses multiply instructions
; Contains a loop
; arm at 0x02014F54, 0x278 bytes
; calls: Sub_02015368, Sub_02015F6C, Sub_02018DA8, Sub_02018900, Sub_02018B58, CacheMpu_020076A4, Sub_02018B70, CacheMpu_02016198
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02014F54 f8402de9
	sub      sp, sp, #0x18            ; 02014F58 18d04de2
	ldr      r5, [pc, #0x25c]         ; 02014F5C 5c529fe5
	ldr      r0, [r5]                 ; 02014F60 000095e5
	add      r0, r0, #0x1000          ; 02014F64 010a80e2
	ldrb     r0, [r0, #0x524]         ; 02014F68 2405d0e5
	cmp      r0, #0                   ; 02014F6C 000050e3
	addeq    sp, sp, #0x18            ; 02014F70 18d08d02
	moveq    r0, #0x15                ; 02014F74 1500a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02014F78 f880bd08
	ldr      r4, [pc, #0x240]         ; 02014F7C 40429fe5
	mov      r1, #0                   ; 02014F80 0010a0e3
.loc_02014F84:
	ldr      r0, [r5]                 ; 02014F84 000095e5
	add      r3, r0, #0x1000          ; 02014F88 013a80e2
	ldrb     r0, [r3, #0x525]         ; 02014F8C 2505d3e5
	add      r0, r0, #1               ; 02014F90 010080e2
	lsr      r2, r0, #0x1f            ; 02014F94 a02fa0e1
	rsb      r0, r2, r0, lsl #28      ; 02014F98 000e62e0
	add      r0, r2, r0, ror #28      ; 02014F9C 600e82e0
	strb     r0, [r3, #0x525]         ; 02014FA0 2505c3e5
	ldr      r2, [r5]                 ; 02014FA4 002095e5
	add      r0, r2, #0x1000          ; 02014FA8 010a82e2
	ldrb     r0, [r0, #0x525]         ; 02014FAC 2505d0e5
	mla      r3, r0, r4, r2           ; 02014FB0 902423e0
	add      r2, r3, #0x1000          ; 02014FB4 012a83e2
	ldrb     r2, [r2, #0xd52]         ; 02014FB8 522dd2e5
	cmp      r2, #0                   ; 02014FBC 000052e3
	addne    r2, r3, #0x1d00          ; 02014FC0 1d2c8312
	ldrhne   r2, [r2, #0x4c]          ; 02014FC4 bc24d211
	cmpne    r2, #0                   ; 02014FC8 00005213
	bne      .loc_02014FE0            ; 02014FCC 0300001a
	add      r1, r1, #1               ; 02014FD0 011081e2
	and      r1, r1, #0xff            ; 02014FD4 ff1001e2
	cmp      r1, #0x10                ; 02014FD8 100051e3
	blo      .loc_02014F84            ; 02014FDC e8ffff3a
.loc_02014FE0:
	cmp      r1, #0x10                ; 02014FE0 100051e3
	addeq    sp, sp, #0x18            ; 02014FE4 18d08d02
	moveq    r0, #0x15                ; 02014FE8 1500a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02014FEC f880bd08
	bl       Sub_02015368             ; 02014FF0 dc0000eb
	ldr      r5, [pc, #0x1c4]         ; 02014FF4 c4519fe5
	ldr      r4, [pc, #0x1c4]         ; 02014FF8 c4419fe5
	ldr      r7, [r5]                 ; 02014FFC 007095e5
	add      r0, sp, #8               ; 02015000 08008de2
	add      r1, r7, #0x1000          ; 02015004 011a87e2
	ldrb     r2, [r1, #0x525]         ; 02015008 2525d1e5
	add      r1, r7, #0x12c           ; 0201500C 4b1f87e2
	add      r3, r7, #0x388           ; 02015010 e23f87e2
	mul      r6, r2, r4               ; 02015014 920406e0
	add      r2, r7, r6               ; 02015018 062087e0
	add      r2, r2, #0x1d00          ; 0201501C 1d2c82e2
	add      r1, r1, #0x1c00          ; 02015020 071b81e2
	add      r3, r3, #0x1400          ; 02015024 053b83e2
	ldrh     r2, [r2, #0x48]          ; 02015028 b824d2e1
	add      r1, r1, r6               ; 0201502C 061081e0
	add      r3, r3, r6               ; 02015030 063083e0
	bl       Sub_02015F6C             ; 02015034 cc0300eb
	cmp      r0, #0                   ; 02015038 000050e3
	addeq    sp, sp, #0x18            ; 0201503C 18d08d02
	moveq    r0, #0x15                ; 02015040 1500a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02015044 f880bd08
	ldr      r1, [r5]                 ; 02015048 001095e5
	mov      r0, #4                   ; 0201504C 0400a0e3
	strb     r0, [sp]                 ; 02015050 0000cde5
	add      r2, r1, #0x1000          ; 02015054 012a81e2
	ldrb     r3, [r2, #0x525]         ; 02015058 2535d2e5
	add      r0, sp, #0               ; 0201505C 00008de2
	strh     r3, [sp, #2]             ; 02015060 b230cde1
	ldrb     r3, [r2, #0x525]         ; 02015064 2535d2e5
	mla      r2, r3, r4, r1           ; 02015068 931422e0
	add      r2, r2, #0x1d00          ; 0201506C 1d2c82e2
	ldrh     r2, [r2, #0x48]          ; 02015070 b824d2e1
	strh     r2, [sp, #4]             ; 02015074 b420cde1
	bl       Sub_02018DA8             ; 02015078 4a0f00eb
	ldr      r6, [r5]                 ; 0201507C 006095e5
	ldrb     r1, [sp, #0x14]          ; 02015080 1410dde5
	add      r2, r6, #0x1000          ; 02015084 012a86e2
	ldrb     r2, [r2, #0x525]         ; 02015088 2525d2e5
	ldr      ip, [sp, #0x10]          ; 0201508C 10c09de5
	ldr      r3, [sp, #0xc]           ; 02015090 0c309de5
	mla      r6, r2, r4, r6           ; 02015094 926426e0
	add      r2, r6, r1, lsl #2       ; 02015098 012186e0
	add      r7, r6, #0x1000          ; 0201509C 017a86e2
	ldr      r6, [r7, #0xd58]         ; 020150A0 586d97e5
	add      r2, r2, #0x1000          ; 020150A4 012a82e2
	ldr      r2, [r2, #0xd2c]         ; 020150A8 2c2d92e5
	ldr      r1, [r6, r1, lsl #2]     ; 020150AC 011196e7
	sub      r2, ip, r2               ; 020150B0 02204ce0
	add      r6, r2, r1               ; 020150B4 016082e0
	ldr      r7, [r7, #0xd54]         ; 020150B8 547d97e5
	mov      r2, r0                   ; 020150BC 0020a0e1
	mov      r0, r7                   ; 020150C0 0700a0e1
	mov      r1, r6                   ; 020150C4 0610a0e1
	bl       Sub_02018900             ; 020150C8 0c0e00eb
	cmp      r0, #0                   ; 020150CC 000050e3
	bne      .loc_02015194            ; 020150D0 2f00001a
	ldr      r0, [r5]                 ; 020150D4 000095e5
	add      r0, r0, #0xce0           ; 020150D8 ce0e80e2
	add      r4, r0, #0x7000          ; 020150DC 074a80e2
	mov      r0, r4                   ; 020150E0 0400a0e1
	bl       Sub_02018B58             ; 020150E4 9b0e00eb
	cmp      r0, #0                   ; 020150E8 000050e3
	bne      .loc_02015188            ; 020150EC 2500001a
	ldr      r0, [r7]                 ; 020150F0 000097e5
	cmp      r0, #0                   ; 020150F4 000050e3
	subne    r0, r0, #1               ; 020150F8 01004012
	strne    r0, [r7]                 ; 020150FC 00008715
	bne      .loc_02015188            ; 02015100 2000001a
	mov      r5, #0                   ; 02015104 0050a0e3
	mov      r3, r5                   ; 02015108 0530a0e1
	add      r2, r7, #0x30            ; 0201510C 302087e2
.loc_02015110:
	add      r0, r2, r3, lsl #4       ; 02015110 030282e0
	ldr      r0, [r0, #0xc]           ; 02015114 0c0090e5
	cmp      r0, #2                   ; 02015118 020050e3
	bne      .loc_0201513C            ; 0201511C 0600001a
	cmp      r5, #0                   ; 02015120 000055e3
	beq      .loc_02015138            ; 02015124 0300000a
	ldr      r1, [r5]                 ; 02015128 001095e5
	ldr      r0, [r2, r3, lsl #4]     ; 0201512C 030292e7
	cmp      r1, r0                   ; 02015130 000051e1
	bls      .loc_0201513C            ; 02015134 0000009a
.loc_02015138:
	add      r5, r2, r3, lsl #4       ; 02015138 035282e0
.loc_0201513C:
	add      r3, r3, #1               ; 0201513C 013083e2
	cmp      r3, #4                   ; 02015140 040053e3
	blt      .loc_02015110            ; 02015144 f1ffffba
	cmp      r5, #0                   ; 02015148 000055e3
	bne      .loc_02015154            ; 0201514C 0000001a
	bl       CacheMpu_020076A4        ; 02015150 53c9ffeb
.loc_02015154:
	mov      r0, #2                   ; 02015154 0200a0e3
	str      r0, [r7]                 ; 02015158 000087e5
	mov      r0, #1                   ; 0201515C 0100a0e3
	str      r0, [r5, #0xc]           ; 02015160 0c0085e5
	bic      r0, r6, #0x1f            ; 02015164 1f00c6e3
	str      r0, [r5]                 ; 02015168 000085e5
	str      r5, [r4, #0x10]          ; 0201516C 105084e5
	; func pointer
	ldr      r1, [pc, #0x50]          ; 02015170 50109fe5
	mov      r0, r4                   ; 02015174 0400a0e1
	mov      r2, #0                   ; 02015178 0020a0e3
	mov      r3, #4                   ; 0201517C 0430a0e3
	str      r7, [r4, #0x14]          ; 02015180 147084e5
	bl       Sub_02018B70             ; 02015184 790e00eb
.loc_02015188:
	add      sp, sp, #0x18            ; 02015188 18d08de2
	mov      r0, #0x15                ; 0201518C 1500a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02015190 f880bde8
.loc_02015194:
	ldr      r2, [r5]                 ; 02015194 002095e5
	ldr      r1, [sp, #0xc]           ; 02015198 0c109de5
	add      r0, r2, #0x1000          ; 0201519C 010a82e2
	ldrb     r3, [r0, #0x525]         ; 020151A0 2535d0e5
	add      r0, r1, #6               ; 020151A4 060081e2
	mla      r1, r3, r4, r2           ; 020151A8 932421e0
	add      r1, r1, #0x1d00          ; 020151AC 1d1c81e2
	ldrh     r1, [r1, #0x4c]          ; 020151B0 bc14d1e1
	bl       CacheMpu_02016198        ; 020151B4 f70300eb
	add      sp, sp, #0x18            ; 020151B8 18d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020151BC f880bde8
	.word    0x0215F9C0          ; 020151C0
	.word    0x000005D4          ; 020151C4
	; func pointer -> Sub_02014EB8
	.word    0x02014EB8          ; 020151C8


CacheMpu_020151CC::
; Contains a loop
; arm at 0x020151CC, 0x19C bytes, class: cache_mpu
; calls: Memset_02007E90, CacheMpu_02014CEC, CacheMpu_02014D28, Sub_02014F54
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020151CC f8412de9
	sub      sp, sp, #0xc             ; 020151D0 0cd04de2
	mov      r4, #1                   ; 020151D4 0140a0e3
	add      r1, sp, #0               ; 020151D8 00108de2
	mov      r0, #0                   ; 020151DC 0000a0e3
	mov      r2, #0xa                 ; 020151E0 0a20a0e3
	mov      r5, r4                   ; 020151E4 0450a0e1
	mov      r6, r4                   ; 020151E8 0460a0e1
	mov      r7, r4                   ; 020151EC 0470a0e1
	mov      r8, r4                   ; 020151F0 0480a0e1
	bl       Memset_02007E90          ; 020151F4 25cbffeb
	ldr      r1, [pc, #0x160]         ; 020151F8 60119fe5
	mov      r0, r4                   ; 020151FC 0400a0e1
	ldr      r1, [r1]                 ; 02015200 001091e5
.loc_02015204:
	add      r2, r1, r0, lsl #2       ; 02015204 002181e0
	add      r2, r2, #0x1000          ; 02015208 012a82e2
	ldr      r2, [r2, #0x4e4]         ; 0201520C e42492e5
	cmp      r2, #0xb                 ; 02015210 0b0052e3
	addls    pc, pc, r2, lsl #2       ; 02015214 02f18f90
	b        .loc_020152C0            ; 02015218 280000ea
.loc_0201521C:
	b        .loc_020152C0            ; 0201521C 270000ea
.loc_02015220:
	b        .loc_020152C0            ; 02015220 260000ea
.loc_02015224:
	b        .loc_0201524C            ; 02015224 080000ea
.loc_02015228:
	b        .loc_020152C0            ; 02015228 240000ea
.loc_0201522C:
	b        .loc_0201527C            ; 0201522C 120000ea
.loc_02015230:
	b        .loc_02015264            ; 02015230 0b0000ea
.loc_02015234:
	b        .loc_020152C0            ; 02015234 210000ea
.loc_02015238:
	b        .loc_020152C0            ; 02015238 200000ea
.loc_0201523C:
	b        .loc_02015294            ; 0201523C 140000ea
.loc_02015240:
	b        .loc_020152C0            ; 02015240 1e0000ea
.loc_02015244:
	b        .loc_020152C0            ; 02015244 1d0000ea
.loc_02015248:
	b        .loc_020152AC            ; 02015248 170000ea
.loc_0201524C:
	lsl      r2, r8, r0               ; 0201524C 1820a0e1
	ldrh     r3, [sp]                 ; 02015250 b030dde1
	lsl      r2, r2, #0x10            ; 02015254 0228a0e1
	orr      r2, r3, r2, lsr #16      ; 02015258 222883e1
	strh     r2, [sp]                 ; 0201525C b020cde1
	b        .loc_020152C0            ; 02015260 160000ea
.loc_02015264:
	lsl      r2, r7, r0               ; 02015264 1720a0e1
	ldrh     r3, [sp, #2]             ; 02015268 b230dde1
	lsl      r2, r2, #0x10            ; 0201526C 0228a0e1
	orr      r2, r3, r2, lsr #16      ; 02015270 222883e1
	strh     r2, [sp, #2]             ; 02015274 b220cde1
	b        .loc_020152C0            ; 02015278 100000ea
.loc_0201527C:
	lsl      r2, r6, r0               ; 0201527C 1620a0e1
	ldrh     r3, [sp, #4]             ; 02015280 b430dde1
	lsl      r2, r2, #0x10            ; 02015284 0228a0e1
	orr      r2, r3, r2, lsr #16      ; 02015288 222883e1
	strh     r2, [sp, #4]             ; 0201528C b420cde1
	b        .loc_020152C0            ; 02015290 0a0000ea
.loc_02015294:
	lsl      r2, r5, r0               ; 02015294 1520a0e1
	ldrh     r3, [sp, #6]             ; 02015298 b630dde1
	lsl      r2, r2, #0x10            ; 0201529C 0228a0e1
	orr      r2, r3, r2, lsr #16      ; 020152A0 222883e1
	strh     r2, [sp, #6]             ; 020152A4 b620cde1
	b        .loc_020152C0            ; 020152A8 040000ea
.loc_020152AC:
	lsl      r2, r4, r0               ; 020152AC 1420a0e1
	ldrh     r3, [sp, #8]             ; 020152B0 b830dde1
	lsl      r2, r2, #0x10            ; 020152B4 0228a0e1
	orr      r2, r3, r2, lsr #16      ; 020152B8 222883e1
	strh     r2, [sp, #8]             ; 020152BC b820cde1
.loc_020152C0:
	add      r0, r0, #1               ; 020152C0 010080e2
	lsl      r0, r0, #0x10            ; 020152C4 0008a0e1
	lsr      r0, r0, #0x10            ; 020152C8 2008a0e1
	cmp      r0, #0xf                 ; 020152CC 0f0050e3
	bls      .loc_02015204            ; 020152D0 cbffff9a
	ldrh     r1, [sp, #6]             ; 020152D4 b610dde1
	cmp      r1, #0                   ; 020152D8 000051e3
	beq      .loc_020152EC            ; 020152DC 0200000a
	mov      r0, #5                   ; 020152E0 0500a0e3
.loc_020152E4:
	bl       CacheMpu_02014CEC        ; 020152E4 80feffeb
	b        .loc_02015340            ; 020152E8 140000ea
.loc_020152EC:
	ldrh     r1, [sp]                 ; 020152EC b010dde1
	cmp      r1, #0                   ; 020152F0 000051e3
	beq      .loc_02015300            ; 020152F4 0100000a
	mov      r0, #1                   ; 020152F8 0100a0e3
	b        .loc_020152E4            ; 020152FC f8ffffea
.loc_02015300:
	ldrh     r1, [sp, #8]             ; 02015300 b810dde1
	cmp      r1, #0                   ; 02015304 000051e3
	beq      .loc_02015314            ; 02015308 0100000a
	mov      r0, #6                   ; 0201530C 0600a0e3
	b        .loc_020152E4            ; 02015310 f3ffffea
.loc_02015314:
	ldrh     r1, [sp, #4]             ; 02015314 b410dde1
	cmp      r1, #0                   ; 02015318 000051e3
	beq      .loc_02015328            ; 0201531C 0100000a
	mov      r0, #2                   ; 02015320 0200a0e3
	b        .loc_020152E4            ; 02015324 eeffffea
.loc_02015328:
	ldrh     r0, [sp, #2]             ; 02015328 b200dde1
	cmp      r0, #0                   ; 0201532C 000050e3
	beq      .loc_0201533C            ; 02015330 0100000a
	bl       CacheMpu_02014D28        ; 02015334 7bfeffeb
	b        .loc_02015340            ; 02015338 000000ea
.loc_0201533C:
	bl       Sub_02014F54             ; 0201533C 04ffffeb
.loc_02015340:
	cmp      r0, #0x15                ; 02015340 150050e3
	addne    sp, sp, #0xc             ; 02015344 0cd08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02015348 f881bd18
	ldr      r1, [pc, #0x10]          ; 0201534C 10109fe5
	mov      r0, #0                   ; 02015350 0000a0e3
	bl       CacheMpu_02014CEC        ; 02015354 64feffeb
	add      sp, sp, #0xc             ; 02015358 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0201535C f881bde8
	.word    0x0215F9C0          ; 02015360
	.word    0x0000FFFF          ; 02015364


Sub_02015368::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02015368, 0x7C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x68]          ; 02015368 68109fe5
	mov      r2, #1                   ; 0201536C 0120a0e3
	ldr      r1, [r1]                 ; 02015370 001091e5
	tst      r1, r2, lsl r0           ; 02015374 120011e1
	bxeq     lr                       ; 02015378 1eff2f01
	ldr      r2, [pc, #0x58]          ; 0201537C 58209fe5
	ldr      r1, [pc, #0x58]          ; 02015380 58109fe5
	ldr      r2, [r2]                 ; 02015384 002092e5
	mla      ip, r0, r1, r2           ; 02015388 90212ce0
	add      r0, ip, #0x1000          ; 0201538C 010a8ce2
	ldrb     r0, [r0, #0xd52]         ; 02015390 520dd0e5
	cmp      r0, #0                   ; 02015394 000050e3
	addne    r0, ip, #0x1d00          ; 02015398 1d0c8c12
	ldrhne   r1, [r0, #0x4c]          ; 0201539C bc14d011
	cmpne    r1, #0                   ; 020153A0 00005113
	bxeq     lr                       ; 020153A4 1eff2f01
	ldrh     r2, [r0, #0x48]          ; 020153A8 b824d0e1
	ldrh     r3, [r0, #0x4a]          ; 020153AC ba34d0e1
	cmp      r3, r2                   ; 020153B0 020053e1
	bhi      .loc_020153CC            ; 020153B4 0400008a
	add      r1, r3, #2               ; 020153B8 021083e2
	cmp      r2, r1                   ; 020153BC 010052e1
	addle    r1, r2, #1               ; 020153C0 011082d2
	strhle   r1, [r0, #0x48]          ; 020153C4 b814c0d1
	bxle     lr                       ; 020153C8 1eff2fd1
.loc_020153CC:
	add      r0, ip, #0x1d00          ; 020153CC 1d0c8ce2
	strh     r3, [r0, #0x48]          ; 020153D0 b834c0e1
	bx       lr                       ; 020153D4 1eff2fe1
	.word    0x0215F900          ; 020153D8
	.word    0x0215F9C0          ; 020153DC
	.word    0x000005D4          ; 020153E0


Sub_020153E4::
; Leaf function (calls nothing)
; arm at 0x020153E4, 0x14 bytes
; called from 1 known site(s)
	.arm
	cmp      r1, r0                   ; 020153E4 000051e1
	movls    r1, r0                   ; 020153E8 0010a091
	lsl      r0, r1, #0x10            ; 020153EC 0108a0e1
	lsr      r0, r0, #0x10            ; 020153F0 2008a0e1
	bx       lr                       ; 020153F4 1eff2fe1


Sub_020153F8::
; Leaf function (calls nothing)
; arm at 0x020153F8, 0x1C bytes
; called from 4 known site(s)
	.arm
	cmp      r0, #1                   ; 020153F8 010050e3
	blo      .loc_0201540C            ; 020153FC 0200003a
	cmp      r0, #0xf                 ; 02015400 0f0050e3
	movls    r0, #1                   ; 02015404 0100a093
	bxls     lr                       ; 02015408 1eff2f91
.loc_0201540C:
	mov      r0, #0                   ; 0201540C 0000a0e3
	bx       lr                       ; 02015410 1eff2fe1


Sub_02015414::
; General logic (not yet identified)
; arm at 0x02015414, 0x18 bytes
; calls: Sub_020142D8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02015414 08402de9
	strh     r1, [sp]                 ; 02015418 b010cde1
	add      r2, sp, #0               ; 0201541C 00208de2
	mov      r1, #0xd                 ; 02015420 0d10a0e3
	bl       Sub_020142D8             ; 02015424 abfbffeb
	pop      {r3, pc}                 ; 02015428 0880bde8


Sub_0201542C::
; General logic (not yet identified)
; arm at 0x0201542C, 0x84 bytes
; calls: Sub_0200B52C, Sub_0200B5B0, Sub_0200B584
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0201542C f0412de9
	sub      sp, sp, #0x60            ; 02015430 60d04de2
	mov      r5, #0                   ; 02015434 0050a0e3
	movs     r8, r0                   ; 02015438 0080b0e1
	mov      r6, r5                   ; 0201543C 0560a0e1
	beq      .loc_0201547C            ; 02015440 0d00000a
	bl       Sub_0200B52C             ; 02015444 38d8ffeb
	add      r4, sp, #0               ; 02015448 00408de2
	mov      r7, r0                   ; 0201544C 0070a0e1
	mov      r0, r8                   ; 02015450 0800a0e1
	mov      r1, r4                   ; 02015454 0410a0e1
	mov      r2, #0x60                ; 02015458 6020a0e3
	bl       Sub_0200B5B0             ; 0201545C 53d8ffeb
	cmp      r0, #0x60                ; 02015460 600050e3
	mov      r0, r8                   ; 02015464 0800a0e1
	mov      r1, r7                   ; 02015468 0710a0e1
	mov      r2, #0                   ; 0201546C 0020a0e3
	movhs    r5, r4                   ; 02015470 0450a021
	bl       Sub_0200B584             ; 02015474 42d8ffeb
	b        .loc_02015480            ; 02015478 000000ea
.loc_0201547C:
	ldr      r5, [pc, #0x28]          ; 0201547C 28509fe5
.loc_02015480:
	cmp      r5, #0                   ; 02015480 000055e3
	beq      .loc_020154A0            ; 02015484 0500000a
	ldr      r1, [r5, #0x2c]          ; 02015488 2c1095e5
	ldr      r0, [r5, #0x3c]          ; 0201548C 3c0095e5
	add      r1, r1, #0x268           ; 02015490 9a1f81e2
	add      r6, r1, r0               ; 02015494 006081e0
	cmp      r6, #0x10000             ; 02015498 010856e3
	movlo    r6, #0x10000             ; 0201549C 0168a033
.loc_020154A0:
	mov      r0, r6                   ; 020154A0 0600a0e1
	add      sp, sp, #0x60            ; 020154A4 60d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020154A8 f081bde8
	.word    0x02FFFE00          ; 020154AC


Sub_020154B0::
; Contains a loop
; arm at 0x020154B0, 0x52C bytes
; calls: Thunk_0200FC30, Sub_0200B52C, Sub_0200B5B0, Sub_0200B2EC, Sub_0200A854, Sub_0200B3A4, MiCpuCopy8, Thunk_02011114 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020154B0 f04f2de9
	sub      sp, sp, #0x6c            ; 020154B4 6cd04de2
	movs     sl, r0                   ; 020154B8 00a0b0e1
	mov      r0, #0                   ; 020154BC 0000a0e3
	mov      sb, r1                   ; 020154C0 0190a0e1
	str      r2, [sp, #4]             ; 020154C4 04208de5
	str      r0, [sp, #0x10]          ; 020154C8 10008de5
	bne      .loc_020154F4            ; 020154CC 0800001a
	bl       Thunk_0200FC30           ; 020154D0 d6e9ffeb
	ldrb     r0, [r0, #0x12]          ; 020154D4 1200d0e5
	tst      r0, #2                   ; 020154D8 020010e3
	; ptr 0x0211BCB0
	ldreq    r1, [pc, #0x4dc]         ; 020154DC dc149f05
	; ptr 0x0214619C
	ldreq    r0, [pc, #0x4dc]         ; 020154E0 dc049f05
	streq    r1, [r0]                 ; 020154E4 00108005
	; ptr 0x0211BCC8
	ldrne    r1, [pc, #0x4d8]         ; 020154E8 d8149f15
	; ptr 0x0214619C
	ldrne    r0, [pc, #0x4d0]         ; 020154EC d0049f15
	strne    r1, [r0]                 ; 020154F0 00108015
.loc_020154F4:
	ldr      r0, [sp, #4]             ; 020154F4 04009de5
	cmp      r0, #0x164               ; 020154F8 590f50e3
	blo      .loc_020159B4            ; 020154FC 2c01003a
	mov      r6, #0                   ; 02015500 0060a0e3
	str      r6, [sp, #0xc]           ; 02015504 0c608de5
	mov      fp, r6                   ; 02015508 06b0a0e1
	cmp      sl, #0                   ; 0201550C 00005ae3
	add      r5, sb, #0x160           ; 02015510 165e89e2
	sub      r4, r0, #0x160           ; 02015514 164e40e2
	beq      .loc_02015550            ; 02015518 0c00000a
	mov      r0, sl                   ; 0201551C 0a00a0e1
	bl       Sub_0200B52C             ; 02015520 01d8ffeb
	str      r0, [sp, #8]             ; 02015524 08008de5
	mov      r0, sl                   ; 02015528 0a00a0e1
	mov      r1, sb                   ; 0201552C 0910a0e1
	mov      r2, #0x160               ; 02015530 162ea0e3
	bl       Sub_0200B5B0             ; 02015534 1dd8ffeb
	cmp      r0, #0x160               ; 02015538 160e50e3
	ldr      r7, [sb, #0x80]          ; 0201553C 807099e5
	movlt    r4, r6                   ; 02015540 0640a0b1
	cmp      r7, #0                   ; 02015544 000057e3
	moveq    r7, #0x1000000           ; 02015548 0174a003
	b        .loc_020155DC            ; 0201554C 220000ea
.loc_02015550:
	ldr      r0, [pc, #0x474]         ; 02015550 74049fe5
	add      sl, sp, #0x24            ; 02015554 24a08de2
	ldr      r7, [r0, #0x80]          ; 02015558 807090e5
	mov      r0, #1                   ; 0201555C 0100a0e3
	str      r0, [sp, #0xc]           ; 02015560 0c008de5
	cmp      r7, #0                   ; 02015564 000057e3
	mov      r0, sl                   ; 02015568 0a00a0e1
	moveq    r7, #0x1000000           ; 0201556C 0174a003
	bl       Sub_0200B2EC             ; 02015570 5dd7ffeb
	mov      r8, #3                   ; 02015574 0380a0e3
	; ptr 0x021461A0
	ldr      r0, [pc, #0x450]         ; 02015578 50049fe5
	mov      r1, r8                   ; 0201557C 0810a0e1
	bl       Sub_0200A854             ; 02015580 b3d4ffeb
	sub      r1, r8, #4               ; 02015584 041048e2
	str      r1, [sp]                 ; 02015588 00108de5
	mov      r1, r0                   ; 0201558C 0010a0e1
	mov      r0, sl                   ; 02015590 0a00a0e1
	mov      r2, #0                   ; 02015594 0020a0e3
	add      r3, r7, #0x88            ; 02015598 883087e2
	bl       Sub_0200B3A4             ; 0201559C 80d7ffeb
	cmp      r0, #0                   ; 020155A0 000050e3
	addeq    sp, sp, #0x6c            ; 020155A4 6cd08d02
	moveq    r0, #0                   ; 020155A8 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020155AC f08fbd08
	mov      r0, sl                   ; 020155B0 0a00a0e1
	bl       Sub_0200B52C             ; 020155B4 dcd7ffeb
	str      r0, [sp, #8]             ; 020155B8 08008de5
	ldr      r0, [pc, #0x408]         ; 020155BC 08049fe5
	mov      r1, sb                   ; 020155C0 0910a0e1
	mov      r2, #0x160               ; 020155C4 162ea0e3
	bl       MiCpuCopy8               ; 020155C8 cccaffeb
	ldr      r0, [sb, #0x60]          ; 020155CC 600099e5
	orr      r0, r0, #0x6000          ; 020155D0 060a80e3
	orr      r0, r0, #0x400000        ; 020155D4 010580e3
	str      r0, [sb, #0x60]          ; 020155D8 600089e5
.loc_020155DC:
	cmp      r4, #0x88                ; 020155DC 880054e3
	blo      .loc_02015634            ; 020155E0 1300003a
	ldr      r0, [sp, #0xc]           ; 020155E4 0c009de5
	cmp      r0, #0                   ; 020155E8 000050e3
	beq      .loc_02015604            ; 020155EC 0400000a
	bl       Thunk_02011114           ; 020155F0 c7eeffeb
	mov      r1, r5                   ; 020155F4 0510a0e1
	mov      r2, #0x88                ; 020155F8 8820a0e3
	bl       MiCpuCopy8               ; 020155FC bfcaffeb
	b        .loc_02015628            ; 02015600 080000ea
.loc_02015604:
	ldr      r1, [sp, #8]             ; 02015604 08109de5
	mov      r0, sl                   ; 02015608 0a00a0e1
	add      r1, r1, r7               ; 0201560C 071081e0
	mov      r2, #0                   ; 02015610 0020a0e3
	bl       Sub_0200B584             ; 02015614 dad7ffeb
	mov      r0, sl                   ; 02015618 0a00a0e1
	mov      r1, r5                   ; 0201561C 0510a0e1
	mov      r2, #0x88                ; 02015620 8820a0e3
	bl       Sub_0200B5B0             ; 02015624 e1d7ffeb
.loc_02015628:
	add      r5, r5, #0x88            ; 02015628 885085e2
	sub      r4, r4, #0x88            ; 0201562C 884044e2
	b        .loc_02015638            ; 02015630 000000ea
.loc_02015634:
	mov      r4, #0                   ; 02015634 0040a0e3
.loc_02015638:
	cmp      r4, #0x70                ; 02015638 700054e3
	blo      .loc_020156B0            ; 0201563C 1b00003a
	mov      r0, r5                   ; 02015640 0500a0e1
	mov      r6, r5                   ; 02015644 0560a0e1
	bl       Sub_02018884             ; 02015648 8d0c00eb
	mov      r0, #3                   ; 0201564C 0300a0e3
	mov      r7, #0                   ; 02015650 0070a0e3
	str      r0, [sp]                 ; 02015654 00008de5
	mov      r0, r6                   ; 02015658 0600a0e1
	mov      r1, r7                   ; 0201565C 0710a0e1
	mov      r2, #0x160               ; 02015660 162ea0e3
	mov      r3, sb                   ; 02015664 0930a0e1
	add      r5, r5, #0x70            ; 02015668 705085e2
	sub      r4, r4, #0x70            ; 0201566C 704044e2
	bl       CacheMpu_02018898        ; 02015670 880c00eb
	ldr      r8, [sl, #8]             ; 02015674 08809ae5
	b        .loc_02015680            ; 02015678 000000ea
.loc_0201567C:
	add      r7, r7, #1               ; 0201567C 017087e2
.loc_02015680:
	cmp      r7, #3                   ; 02015680 030057e3
	bge      .loc_02015694            ; 02015684 020000aa
	ldrsb    r0, [r8, r7]             ; 02015688 d70098e1
	cmp      r0, #0                   ; 0201568C 000050e3
	bne      .loc_0201567C            ; 02015690 f9ffff1a
.loc_02015694:
	mov      r0, r8                   ; 02015694 0800a0e1
	mov      r2, r7                   ; 02015698 0720a0e1
	add      r1, r6, #0x10            ; 0201569C 101086e2
	bl       MiCpuCopy8               ; 020156A0 96caffeb
	str      r7, [r6, #0x14]          ; 020156A4 147086e5
	str      r8, [r6, #0x18]          ; 020156A8 188086e5
	b        .loc_020156B4            ; 020156AC 000000ea
.loc_020156B0:
	mov      r4, #0                   ; 020156B0 0040a0e3
.loc_020156B4:
	cmp      r4, #0x10                ; 020156B4 100054e3
	movlo    r4, #0                   ; 020156B8 0040a033
	blo      .loc_0201570C            ; 020156BC 1200003a
	mov      r1, #0                   ; 020156C0 0010a0e3
	mov      r0, sl                   ; 020156C4 0a00a0e1
	str      r1, [r5]                 ; 020156C8 001085e5
	mov      fp, r5                   ; 020156CC 05b0a0e1
	bl       Thunk_0200D180           ; 020156D0 aadeffeb
	ldr      r1, [sp, #8]             ; 020156D4 08109de5
	ldr      r2, [sb, #0x20]          ; 020156D8 202099e5
	add      r1, r1, r0               ; 020156DC 001081e0
	add      r1, r2, r1               ; 020156E0 011082e0
	mov      r0, sl                   ; 020156E4 0a00a0e1
	str      r1, [r5, #4]             ; 020156E8 041085e5
	bl       Thunk_0200D180           ; 020156EC a3deffeb
	ldr      r1, [sp, #8]             ; 020156F0 08109de5
	ldr      r2, [sb, #0x30]          ; 020156F4 302099e5
	add      r0, r1, r0               ; 020156F8 000081e0
	add      r0, r2, r0               ; 020156FC 000082e0
	str      r0, [r5, #8]             ; 02015700 080085e5
	add      r5, r5, #0x10            ; 02015704 105085e2
	sub      r4, r4, #0x10            ; 02015708 104044e2
.loc_0201570C:
	ldr      r1, [sb, #0x2c]          ; 0201570C 2c1099e5
	ldr      r0, [sb, #0x3c]          ; 02015710 3c0099e5
	add      r0, r1, r0               ; 02015714 000081e0
	cmp      r4, r0                   ; 02015718 000054e1
	blo      .loc_020157D4            ; 0201571C 2c00003a
	mov      r0, sl                   ; 02015720 0a00a0e1
	bl       Thunk_0200D180           ; 02015724 95deffeb
	mov      r4, r0                   ; 02015728 0040a0e1
	ldr      r1, [fp, #4]             ; 0201572C 04109be5
	ldr      r0, [sp, #0xc]           ; 02015730 0c009de5
	mov      r8, r5                   ; 02015734 0580a0e1
	cmp      r0, #0                   ; 02015738 000050e3
	sub      r1, r1, r4               ; 0201573C 041041e0
	ldr      r7, [sb, #0x2c]          ; 02015740 2c7099e5
	beq      .loc_0201575C            ; 02015744 0400000a
	cmp      r1, #0x8000              ; 02015748 020951e3
	rsblo    r0, r1, #0x8000          ; 0201574C 02096132
	sublo    r7, r7, r0               ; 02015750 00704730
	addlo    r8, r5, r0               ; 02015754 00808530
	movlo    r1, #0x8000              ; 02015758 0219a033
.loc_0201575C:
	mov      r0, sl                   ; 0201575C 0a00a0e1
	mov      r2, #0                   ; 02015760 0020a0e3
	bl       Sub_0200B584             ; 02015764 86d7ffeb
	mov      r1, r8                   ; 02015768 0810a0e1
	mov      r2, r7                   ; 0201576C 0720a0e1
	mov      r0, sl                   ; 02015770 0a00a0e1
	bl       Sub_0200B5B0             ; 02015774 8dd7ffeb
	mov      r8, #3                   ; 02015778 0380a0e3
	str      r8, [sp]                 ; 0201577C 00808de5
	ldr      r1, [fp, #4]             ; 02015780 04109be5
	ldr      r2, [sb, #0x2c]          ; 02015784 2c2099e5
	mov      r0, r6                   ; 02015788 0600a0e1
	mov      r3, r5                   ; 0201578C 0530a0e1
	bl       CacheMpu_02018898        ; 02015790 400c00eb
	ldr      r1, [fp, #8]             ; 02015794 08109be5
	mov      r2, #0                   ; 02015798 0020a0e3
	ldr      r7, [sb, #0x2c]          ; 0201579C 2c7099e5
	mov      r0, sl                   ; 020157A0 0a00a0e1
	sub      r1, r1, r4               ; 020157A4 041041e0
	bl       Sub_0200B584             ; 020157A8 75d7ffeb
	ldr      r2, [sb, #0x3c]          ; 020157AC 3c2099e5
	mov      r0, sl                   ; 020157B0 0a00a0e1
	add      r1, r5, r7               ; 020157B4 071085e0
	bl       Sub_0200B5B0             ; 020157B8 7cd7ffeb
	str      r8, [sp]                 ; 020157BC 00808de5
	add      r3, r5, r7               ; 020157C0 073085e0
	ldr      r1, [fp, #8]             ; 020157C4 08109be5
	mov      r0, r6                   ; 020157C8 0600a0e1
	ldr      r2, [sb, #0x3c]          ; 020157CC 3c2099e5
	b        .loc_020158CC            ; 020157D0 3d0000ea
.loc_020157D4:
	cmp      r4, #0xcc00              ; 020157D4 330b54e3
	blo      .loc_020158D8            ; 020157D8 3e00003a
	mov      r0, sl                   ; 020157DC 0a00a0e1
	bl       Thunk_0200D180           ; 020157E0 66deffeb
	ldr      r8, [fp, #4]             ; 020157E4 04809be5
	mov      r4, r0                   ; 020157E8 0040a0e1
	ldr      r0, [sp, #0xc]           ; 020157EC 0c009de5
	mov      fp, r5                   ; 020157F0 05b0a0e1
	cmp      r0, #0                   ; 020157F4 000050e3
	sub      r1, r8, r4               ; 020157F8 041048e0
	mov      r7, #0x4400              ; 020157FC 117ba0e3
	beq      .loc_02015818            ; 02015800 0400000a
	cmp      r1, #0x8000              ; 02015804 020951e3
	rsblo    r0, r1, #0x8000          ; 02015808 02096132
	sublo    r7, r7, r0               ; 0201580C 00704730
	addlo    fp, r5, r0               ; 02015810 00b08530
	movlo    r1, #0x8000              ; 02015814 0219a033
.loc_02015818:
	mov      r0, sl                   ; 02015818 0a00a0e1
	mov      r2, #0                   ; 0201581C 0020a0e3
	bl       Sub_0200B584             ; 02015820 57d7ffeb
	mov      r1, fp                   ; 02015824 0b10a0e1
	mov      r2, r7                   ; 02015828 0720a0e1
	mov      r0, sl                   ; 0201582C 0a00a0e1
	bl       Sub_0200B5B0             ; 02015830 5ed7ffeb
	mov      r0, #3                   ; 02015834 0300a0e3
	mov      fp, #0x4400              ; 02015838 11bba0e3
	str      r0, [sp]                 ; 0201583C 00008de5
	mov      r0, r6                   ; 02015840 0600a0e1
	mov      r1, r8                   ; 02015844 0810a0e1
	mov      r2, fp                   ; 02015848 0b20a0e1
	mov      r3, r5                   ; 0201584C 0530a0e1
	bl       CacheMpu_02018898        ; 02015850 100c00eb
	add      r1, r8, #0x4400          ; 02015854 111b88e2
	mov      r0, sl                   ; 02015858 0a00a0e1
	sub      r1, r1, r4               ; 0201585C 041041e0
	mov      r2, #0                   ; 02015860 0020a0e3
	bl       Sub_0200B584             ; 02015864 46d7ffeb
	mov      r0, sl                   ; 02015868 0a00a0e1
	add      r1, r5, #0x4400          ; 0201586C 111b85e2
	mov      r2, fp                   ; 02015870 0b20a0e1
	bl       Sub_0200B5B0             ; 02015874 4dd7ffeb
	mov      r7, #2                   ; 02015878 0270a0e3
	mov      r0, r6                   ; 0201587C 0600a0e1
	add      r1, r8, #0x4400          ; 02015880 111b88e2
	mov      r2, fp                   ; 02015884 0b20a0e1
	add      r3, r5, #0x4400          ; 02015888 113b85e2
	str      r7, [sp]                 ; 0201588C 00708de5
	bl       CacheMpu_02018898        ; 02015890 000c00eb
	add      r1, r8, #0x8800          ; 02015894 221b88e2
	mov      r2, #0                   ; 02015898 0020a0e3
	mov      r0, sl                   ; 0201589C 0a00a0e1
	sub      r1, r1, r4               ; 020158A0 041041e0
	bl       Sub_0200B584             ; 020158A4 36d7ffeb
	mov      r0, sl                   ; 020158A8 0a00a0e1
	add      r1, r5, #0x8800          ; 020158AC 221b85e2
	mov      r2, fp                   ; 020158B0 0b20a0e1
	bl       Sub_0200B5B0             ; 020158B4 3dd7ffeb
	str      r7, [sp]                 ; 020158B8 00708de5
	add      r1, r8, #0x8800          ; 020158BC 221b88e2
	mov      r2, fp                   ; 020158C0 0b20a0e1
	add      r3, r5, #0x8800          ; 020158C4 223b85e2
	mov      r0, r6                   ; 020158C8 0600a0e1
.loc_020158CC:
	bl       CacheMpu_02018898        ; 020158CC f10b00eb
	mov      r0, #1                   ; 020158D0 0100a0e3
	str      r0, [sp, #0x10]          ; 020158D4 10008de5
.loc_020158D8:
	ldr      r1, [sp, #8]             ; 020158D8 08109de5
	mov      r0, sl                   ; 020158DC 0a00a0e1
	mov      r2, #0                   ; 020158E0 0020a0e3
	bl       Sub_0200B584             ; 020158E4 26d7ffeb
	ldr      r0, [sp, #0xc]           ; 020158E8 0c009de5
	cmp      r0, #0                   ; 020158EC 000050e3
	beq      .loc_0201599C            ; 020158F0 2900000a
	add      r0, sp, #0x24            ; 020158F4 24008de2
	bl       Sub_0200B4C0             ; 020158F8 f0d6ffeb
	ldr      r0, [sp, #0x10]          ; 020158FC 10009de5
	cmp      r0, #0                   ; 02015900 000050e3
	beq      .loc_0201599C            ; 02015904 2400000a
	ldr      r2, [sb, #0x20]          ; 02015908 202099e5
	; ptr 0x0214619C
	ldr      r0, [pc, #0xb0]          ; 0201590C b0009fe5
	str      r2, [sp, #0x14]          ; 02015910 14208de5
	ldr      r1, [sb, #0x28]          ; 02015914 281099e5
	add      r4, sp, #0x14            ; 02015918 14408de2
	sub      r1, r1, r2               ; 0201591C 021041e0
	str      r1, [sp, #0x18]          ; 02015920 18108de5
	ldr      r1, [r6, #0x48]          ; 02015924 481096e5
	ldr      r5, [r0]                 ; 02015928 005090e5
	sub      r1, r1, r2               ; 0201592C 021041e0
	str      r1, [sp, #0x1c]          ; 02015930 1c108de5
	ldr      r1, [sp, #4]             ; 02015934 04109de5
	mov      r0, r4                   ; 02015938 0400a0e1
	str      r1, [sp, #0x20]          ; 0201593C 20108de5
	mov      r1, #0x4000              ; 02015940 0119a0e3
	mov      r2, #0x8000              ; 02015944 0229a0e3
	mov      r3, #1                   ; 02015948 0130a0e3
	bl       Sub_020159DC             ; 0201594C 220000eb
	ldr      r0, [r5, #4]             ; 02015950 040095e5
	cmp      r0, #0                   ; 02015954 000050e3
	beq      .loc_02015984            ; 02015958 0900000a
	mov      r7, #0                   ; 0201595C 0070a0e3
.loc_02015960:
	ldm      r5, {r1, r2}             ; 02015960 060095e8
	mov      r0, r4                   ; 02015964 0400a0e1
	mov      r3, r7                   ; 02015968 0730a0e1
	add      r2, r1, r2               ; 0201596C 022081e0
	bl       Sub_020159DC             ; 02015970 190000eb
	add      r5, r5, #8               ; 02015974 085085e2
	ldr      r0, [r5, #4]             ; 02015978 040095e5
	cmp      r0, #0                   ; 0201597C 000050e3
	bne      .loc_02015960            ; 02015980 f6ffff1a
.loc_02015984:
	ldr      r1, [sb, #0x28]          ; 02015984 281099e5
	; ptr 0x02000A74
	ldr      r2, [pc, #0x44]          ; 02015988 44209fe5
	ldr      r3, [r6, #0x48]          ; 0201598C 483096e5
	ldr      r0, [pc, #0x40]          ; 02015990 40009fe5
	sub      r1, r2, r1               ; 02015994 011042e0
	str      r0, [r3, r1]             ; 02015998 010083e7
.loc_0201599C:
	ldr      r0, [sp, #0x10]          ; 0201599C 10009de5
	cmp      r0, #0                   ; 020159A0 000050e3
	beq      .loc_020159B4            ; 020159A4 0200000a
	ldr      r1, [sp, #4]             ; 020159A8 04109de5
	mov      r0, sb                   ; 020159AC 0900a0e1
	bl       CacheMpu_02006154        ; 020159B0 e7c1ffeb
.loc_020159B4:
	ldr      r0, [sp, #0x10]          ; 020159B4 10009de5
	add      sp, sp, #0x6c            ; 020159B8 6cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020159BC f08fbde8
	.word    0x0211BCB0          ; 020159C0
	.word    0x0214619C          ; 020159C4
	.word    0x0211BCC8          ; 020159C8
	.word    0x02FFFE00          ; 020159CC
	.word    0x021461A0          ; 020159D0
	.word    0x02000A74          ; 020159D4
	.word    0xE12FFF1E          ; 020159D8


Sub_020159DC::
; General logic (not yet identified)
; arm at 0x020159DC, 0x78 bytes
; calls: MiCpuFill8, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020159DC 08402de9
	mov      lr, r1                   ; 020159E0 01e0a0e1
	ldr      ip, [r0]                 ; 020159E4 00c090e5
	ldr      r1, [r0, #0xc]           ; 020159E8 0c1090e5
	cmp      lr, #0x4000              ; 020159EC 01095ee3
	movlo    lr, #0x4000              ; 020159F0 01e9a033
	cmp      r2, #0x8000              ; 020159F4 020952e3
	movhi    r2, #0x8000              ; 020159F8 0229a083
	cmp      lr, ip                   ; 020159FC 0c005ee1
	add      r1, ip, r1               ; 02015A00 01108ce0
	movlo    lr, ip                   ; 02015A04 0ce0a031
	cmp      r2, r1                   ; 02015A08 010052e1
	movhi    r2, r1                   ; 02015A0C 0120a081
	cmp      lr, r2                   ; 02015A10 02005ee1
	pophs    {r3, pc}                 ; 02015A14 0880bd28
	cmp      r3, #0                   ; 02015A18 000053e3
	beq      .loc_02015A38            ; 02015A1C 0500000a
	ldr      r0, [r0, #8]             ; 02015A20 080090e5
	sub      r2, r2, lr               ; 02015A24 0e2042e0
	add      r0, r0, lr               ; 02015A28 0e0080e0
	mov      r1, #0                   ; 02015A2C 0010a0e3
	bl       MiCpuFill8               ; 02015A30 54c9ffeb
	pop      {r3, pc}                 ; 02015A34 0880bde8
.loc_02015A38:
	ldr      r3, [r0, #4]             ; 02015A38 043090e5
	ldr      r1, [r0, #8]             ; 02015A3C 081090e5
	add      r0, r3, lr               ; 02015A40 0e0083e0
	add      r1, r1, lr               ; 02015A44 0e1081e0
	sub      r2, r2, lr               ; 02015A48 0e2042e0
	bl       MiCpuCopy8               ; 02015A4C abc9ffeb
	pop      {r3, pc}                 ; 02015A50 0880bde8


Sub_02015A54::
; Uses multiply instructions
; Contains a loop
; arm at 0x02015A54, 0x278 bytes
; calls: OsDisableIrq, Sub_0201882C, OsRestoreIrq, CacheMpu_02015CCC, MiCpuCopy8, Sub_02015EA0, Sub_0201621C, Memcpy_0201644C ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02015A54 f0472de9
	mov      r7, r0                   ; 02015A58 0070a0e1
	mov      r6, r1                   ; 02015A5C 0160a0e1
	mov      sl, #0xff                ; 02015A60 ffa0a0e3
	bl       OsDisableIrq             ; 02015A64 22c6ffeb
	mov      r4, r0                   ; 02015A68 0040a0e1
	bl       Sub_0201882C             ; 02015A6C 6e0b00eb
	cmp      r0, #0                   ; 02015A70 000050e3
	bne      .loc_02015A88            ; 02015A74 0300001a
	mov      r0, r4                   ; 02015A78 0400a0e1
	bl       OsRestoreIrq             ; 02015A7C 21c6ffeb
	mov      r0, #0                   ; 02015A80 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02015A84 f087bde8
.loc_02015A88:
	ldr      r0, [pc, #0x230]         ; 02015A88 30029fe5
	ldr      r0, [r0]                 ; 02015A8C 000090e5
	add      r1, r0, #0x1000          ; 02015A90 011a80e2
	ldrb     r1, [r1, #0x524]         ; 02015A94 2415d1e5
	add      r1, r1, #1               ; 02015A98 011081e2
	cmp      r1, #0x10                ; 02015A9C 100051e3
	ble      .loc_02015AB4            ; 02015AA0 030000da
	mov      r0, r4                   ; 02015AA4 0400a0e1
	bl       OsRestoreIrq             ; 02015AA8 16c6ffeb
	mov      r0, #0                   ; 02015AAC 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02015AB0 f087bde8
.loc_02015AB4:
	ldr      r1, [pc, #0x208]         ; 02015AB4 08129fe5
	mov      r5, #0                   ; 02015AB8 0050a0e3
.loc_02015ABC:
	mla      r2, r5, r1, r0           ; 02015ABC 950122e0
	add      r2, r2, #0x1000          ; 02015AC0 012a82e2
	ldr      r3, [r2, #0xd40]         ; 02015AC4 403d92e5
	cmp      r3, r7                   ; 02015AC8 070053e1
	bne      .loc_02015AE0            ; 02015ACC 0300001a
	mov      r0, r4                   ; 02015AD0 0400a0e1
	bl       OsRestoreIrq             ; 02015AD4 0bc6ffeb
	mov      r0, #0                   ; 02015AD8 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02015ADC f087bde8
.loc_02015AE0:
	ldrb     r2, [r2, #0xd52]         ; 02015AE0 522dd2e5
	cmp      r2, #0                   ; 02015AE4 000052e3
	moveq    sl, r5                   ; 02015AE8 05a0a001
	beq      .loc_02015B00            ; 02015AEC 0300000a
	add      r2, r5, #1               ; 02015AF0 012085e2
	and      r5, r2, #0xff            ; 02015AF4 ff5002e2
	cmp      r5, #0x10                ; 02015AF8 100055e3
	blo      .loc_02015ABC            ; 02015AFC eeffff3a
.loc_02015B00:
	cmp      r5, #0x10                ; 02015B00 100055e3
	bne      .loc_02015B18            ; 02015B04 0300001a
	mov      r0, r4                   ; 02015B08 0400a0e1
	bl       OsRestoreIrq             ; 02015B0C fdc5ffeb
	mov      r0, #0                   ; 02015B10 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02015B14 f087bde8
.loc_02015B18:
	ldr      r1, [pc, #0x1a4]         ; 02015B18 a4119fe5
	ldr      r8, [pc, #0x19c]         ; 02015B1C 9c819fe5
	mul      r5, sl, r1               ; 02015B20 9a0105e0
	add      r0, r0, r5               ; 02015B24 050080e0
	add      r0, r0, #0x1000          ; 02015B28 010a80e2
	str      r7, [r0, #0xd40]         ; 02015B2C 407d80e5
	ldr      r0, [r8]                 ; 02015B30 000098e5
	mov      r1, r6                   ; 02015B34 0610a0e1
	add      r0, r0, #0x388           ; 02015B38 e20f80e2
	add      r0, r0, #0x1400          ; 02015B3C 050b80e2
	add      sb, r0, r5               ; 02015B40 059080e0
	mov      r0, sb                   ; 02015B44 0900a0e1
	bl       CacheMpu_02015CCC        ; 02015B48 5f0000eb
	add      r0, r7, #0x1c            ; 02015B4C 1c0087e2
	add      r1, sb, #0xc4            ; 02015B50 c41089e2
	mov      r2, #0x20                ; 02015B54 2020a0e3
	bl       MiCpuCopy8               ; 02015B58 68c9ffeb
	ldr      r0, [r8]                 ; 02015B5C 000098e5
	mov      r1, sb                   ; 02015B60 0910a0e1
	add      r0, r0, #0x12c           ; 02015B64 4b0f80e2
	add      r0, r0, #0x1c00          ; 02015B68 070b80e2
	add      r0, r0, r5               ; 02015B6C 050080e0
	bl       Sub_02015EA0             ; 02015B70 ca0000eb
	cmp      r0, #0                   ; 02015B74 000050e3
	bne      .loc_02015B8C            ; 02015B78 0300001a
	mov      r0, r4                   ; 02015B7C 0400a0e1
	bl       OsRestoreIrq             ; 02015B80 e0c5ffeb
	mov      r0, #0                   ; 02015B84 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02015B88 f087bde8
.loc_02015B8C:
	ldr      r2, [r8]                 ; 02015B8C 002098e5
	mov      r1, r7                   ; 02015B90 0710a0e1
	add      r0, r2, #0x6c            ; 02015B94 6c0082e2
	add      r0, r0, #0x1800          ; 02015B98 060b80e2
	add      r0, r0, r5               ; 02015B9C 050080e0
	add      r2, r2, #0x1300          ; 02015BA0 132c82e2
	bl       Sub_0201621C             ; 02015BA4 9c0100eb
	ldr      r0, [r8]                 ; 02015BA8 000098e5
	add      r0, r0, r5               ; 02015BAC 050080e0
	add      r0, r0, #0x1000          ; 02015BB0 010a80e2
	strb     sl, [r0, #0xd21]         ; 02015BB4 21adc0e5
	ldr      r0, [r8]                 ; 02015BB8 000098e5
	add      r0, r0, #0x6c            ; 02015BBC 6c0080e2
	add      r0, r0, #0x1800          ; 02015BC0 060b80e2
	add      r0, r0, r5               ; 02015BC4 050080e0
	bl       Memcpy_0201644C          ; 02015BC8 1f0200eb
	ldr      r2, [pc, #0xf4]          ; 02015BCC f4209fe5
	ldr      r1, [r8]                 ; 02015BD0 001098e5
	ldrb     r0, [r2]                 ; 02015BD4 0000d2e5
	add      r1, r1, r5               ; 02015BD8 051081e0
	add      r1, r1, #0x1000          ; 02015BDC 011a81e2
	strb     r0, [r1, #0xd1f]         ; 02015BE0 1f0dc1e5
	ldr      r1, [r8]                 ; 02015BE4 001098e5
	mov      r3, #1                   ; 02015BE8 0130a0e3
	add      r1, r1, r5               ; 02015BEC 051081e0
	add      r1, r1, #0x1d00          ; 02015BF0 1d1c81e2
	strh     r3, [r1, #0x4e]          ; 02015BF4 be34c1e1
	ldr      r1, [r8]                 ; 02015BF8 001098e5
	add      r7, r6, #0x1e8           ; 02015BFC 7a7f86e2
	add      r1, r1, r5               ; 02015C00 051081e0
	add      r1, r1, #0x1000          ; 02015C04 011a81e2
	str      r6, [r1, #0xd44]         ; 02015C08 446d81e5
	ldr      r1, [r8]                 ; 02015C0C 001098e5
	add      r3, r6, #0x258           ; 02015C10 963f86e2
	add      r1, r1, r5               ; 02015C14 051081e0
	add      r1, r1, #0x1000          ; 02015C18 011a81e2
	str      r7, [r1, #0xd54]         ; 02015C1C 547d81e5
	ldr      r1, [r8]                 ; 02015C20 001098e5
	add      r6, r0, #1               ; 02015C24 016080e2
	add      r0, r1, r5               ; 02015C28 050081e0
	add      r0, r0, #0x1000          ; 02015C2C 010a80e2
	str      r3, [r0, #0xd58]         ; 02015C30 583d80e5
	ldr      r0, [r8]                 ; 02015C34 000098e5
	strb     r6, [r2]                 ; 02015C38 0060c2e5
	add      r0, r0, r5               ; 02015C3C 050080e0
	add      r0, r0, #0x1000          ; 02015C40 010a80e2
	ldr      r0, [r0, #0xd54]         ; 02015C44 540d90e5
	ldr      r0, [r0, #0x6c]          ; 02015C48 6c0090e5
	cmp      r0, #0                   ; 02015C4C 000050e3
	beq      .loc_02015C84            ; 02015C50 0b00000a
	bl       Sub_02018B28             ; 02015C54 b30b00eb
	cmp      r0, #0                   ; 02015C58 000050e3
	bne      .loc_02015C84            ; 02015C5C 0800001a
	ldr      r0, [r8]                 ; 02015C60 000098e5
	add      r0, r0, #0xce0           ; 02015C64 ce0e80e2
	add      r0, r0, #0x7000          ; 02015C68 070a80e2
	bl       Sub_02018B44             ; 02015C6C b40b00eb
	ldr      r0, [r8]                 ; 02015C70 000098e5
	mov      r1, #0x800               ; 02015C74 021ba0e3
	add      r0, r0, #0x4e0           ; 02015C78 4e0e80e2
	add      r0, r0, #0x7000          ; 02015C7C 070a80e2
	bl       Sub_02018AA8             ; 02015C80 880b00eb
.loc_02015C84:
	ldr      r2, [pc, #0x34]          ; 02015C84 34209fe5
	mov      r6, #1                   ; 02015C88 0160a0e3
	ldr      r1, [r2]                 ; 02015C8C 001092e5
	mov      r0, r4                   ; 02015C90 0400a0e1
	add      r1, r1, r5               ; 02015C94 051081e0
	add      r1, r1, #0x1000          ; 02015C98 011a81e2
	strb     r6, [r1, #0xd52]         ; 02015C9C 526dc1e5
	ldr      r1, [r2]                 ; 02015CA0 001092e5
	add      r1, r1, #0x1000          ; 02015CA4 011a81e2
	ldrb     r2, [r1, #0x524]         ; 02015CA8 2425d1e5
	add      r2, r2, #1               ; 02015CAC 012082e2
	strb     r2, [r1, #0x524]         ; 02015CB0 2425c1e5
	bl       OsRestoreIrq             ; 02015CB4 93c5ffeb
	mov      r0, r6                   ; 02015CB8 0600a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02015CBC f087bde8
	.word    0x0215F9C0          ; 02015CC0
	.word    0x000005D4          ; 02015CC4
	.word    0x0215F904          ; 02015CC8


CacheMpu_02015CCC::
; Contains a loop
; arm at 0x02015CCC, 0x74 bytes, class: cache_mpu
; calls: CacheMpu_02015D40, MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02015CCC f8432de9
	mov      r4, r1                   ; 02015CD0 0140a0e1
	mov      r5, r0                   ; 02015CD4 0050a0e1
	mov      r2, #0x22c0000           ; 02015CD8 8b27a0e3
	ldr      r1, [r4, #0x24]          ; 02015CDC 241094e5
	str      r2, [sp]                 ; 02015CE0 00208de5
	ldr      r0, [r4, #0x34]          ; 02015CE4 340094e5
	; ptr 0x0211BCA4
	ldr      r7, [pc, #0x4c]          ; 02015CE8 4c709fe5
	str      r1, [r5]                 ; 02015CEC 001085e5
	str      r0, [r5, #4]             ; 02015CF0 040085e5
	add      r8, r5, #0xc             ; 02015CF4 0c8085e2
	mov      sb, #0                   ; 02015CF8 0090a0e3
	add      r6, sp, #0               ; 02015CFC 00608de2
.loc_02015D00:
	mov      r0, r4                   ; 02015D00 0400a0e1
	mov      r1, r7                   ; 02015D04 0710a0e1
	mov      r2, r8                   ; 02015D08 0820a0e1
	mov      r3, r6                   ; 02015D0C 0630a0e1
	bl       CacheMpu_02015D40        ; 02015D10 0a0000eb
	add      sb, sb, #1               ; 02015D14 019089e2
	cmp      sb, #3                   ; 02015D18 030059e3
	add      r8, r8, #0x10            ; 02015D1C 108088e2
	add      r7, r7, #4               ; 02015D20 047087e2
	blt      .loc_02015D00            ; 02015D24 f5ffffba
	add      r0, r4, #0x160           ; 02015D28 160e84e2
	add      r1, r5, #0x3c            ; 02015D2C 3c1085e2
	mov      r2, #0x88                ; 02015D30 8820a0e3
	bl       MiCpuCopy8               ; 02015D34 f1c8ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02015D38 f883bde8
	.word    0x0211BCA4          ; 02015D3C


CacheMpu_02015D40::
; General logic (not yet identified)
; arm at 0x02015D40, 0x160 bytes, class: cache_mpu
; calls: CacheMpu_020076A4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02015D40 f8402de9
	ldr      r1, [r1]                 ; 02015D44 001091e5
	mov      r7, r0                   ; 02015D48 0070a0e1
	mov      r6, r2                   ; 02015D4C 0260a0e1
	mov      r5, r3                   ; 02015D50 0350a0e1
	cmp      r1, #0                   ; 02015D54 000051e3
	beq      .loc_02015D70            ; 02015D58 0400000a
	cmp      r1, #1                   ; 02015D5C 010051e3
	beq      .loc_02015DB8            ; 02015D60 1400000a
	cmp      r1, #2                   ; 02015D64 020051e3
	beq      .loc_02015E74            ; 02015D68 4100000a
	pop      {r3, r4, r5, r6, r7, pc} ; 02015D6C f880bde8
.loc_02015D70:
	ldr      r2, [r7, #0x28]          ; 02015D70 282097e5
	cmp      r2, #0x2000000           ; 02015D74 020452e3
	blo      .loc_02015DB0            ; 02015D78 0c00003a
	cmp      r2, #0x22c0000           ; 02015D7C 8b0752e3
	bhs      .loc_02015DB0            ; 02015D80 0a00002a
	ldr      r1, [r7, #0x2c]          ; 02015D84 2c1097e5
	add      r0, r2, r1               ; 02015D88 010082e0
	cmp      r0, #0x22c0000           ; 02015D8C 8b0750e3
	bhi      .loc_02015DB0            ; 02015D90 0600008a
	ldr      r0, [r6, #0xc]           ; 02015D94 0c0096e5
	str      r1, [r6, #8]             ; 02015D98 081086e5
	bic      r0, r0, #1               ; 02015D9C 0100c0e3
	str      r2, [r6, #4]             ; 02015DA0 042086e5
	str      r2, [r6]                 ; 02015DA4 002086e5
	str      r0, [r6, #0xc]           ; 02015DA8 0c0086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02015DAC f880bde8
.loc_02015DB0:
	bl       CacheMpu_020076A4        ; 02015DB0 3bc6ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02015DB4 f880bde8
.loc_02015DB8:
	ldr      ip, [r7, #0x38]          ; 02015DB8 38c097e5
	ldr      r1, [r7, #0x3c]          ; 02015DBC 3c1097e5
	mov      r2, #0                   ; 02015DC0 0020a0e3
	mov      r4, r2                   ; 02015DC4 0240a0e1
	cmp      ip, #0x2000000           ; 02015DC8 02045ce3
	add      r3, ip, r1               ; 02015DCC 01308ce0
	blo      .loc_02015E00            ; 02015DD0 0a00003a
	ldr      r0, [pc, #0xb8]          ; 02015DD4 b8009fe5
	cmp      ip, r0                   ; 02015DD8 00005ce1
	bhs      .loc_02015E00            ; 02015DDC 0700002a
	cmp      r3, #0x2300000           ; 02015DE0 230653e3
	bls      .loc_02015E2C            ; 02015DE4 1000009a
	cmp      r3, r0                   ; 02015DE8 000053e1
	bhs      .loc_02015DFC            ; 02015DEC 0200002a
	cmp      r1, #0x40000             ; 02015DF0 010751e3
	movls    r4, #1                   ; 02015DF4 0140a093
	bls      .loc_02015E2C            ; 02015DF8 0b00009a
.loc_02015DFC:
	b        .loc_02015E28            ; 02015DFC 090000ea
.loc_02015E00:
	ldr      r1, [pc, #0x90]          ; 02015E00 90109fe5
	cmp      ip, r1                   ; 02015E04 01005ce1
	blo      .loc_02015E28            ; 02015E08 0600003a
	add      r0, r1, #0x17000         ; 02015E0C 170a81e2
	cmp      ip, r0                   ; 02015E10 00005ce1
	bhs      .loc_02015E28            ; 02015E14 0300002a
	cmp      r3, r0                   ; 02015E18 000053e1
	movls    r4, #1                   ; 02015E1C 0140a093
	movhi    r2, #1                   ; 02015E20 0120a083
	b        .loc_02015E2C            ; 02015E24 000000ea
.loc_02015E28:
	mov      r2, #1                   ; 02015E28 0120a0e3
.loc_02015E2C:
	cmp      r2, #1                   ; 02015E2C 010052e3
	bne      .loc_02015E38            ; 02015E30 0000001a
	bl       CacheMpu_020076A4        ; 02015E34 1ac6ffeb
.loc_02015E38:
	ldr      r1, [r7, #0x3c]          ; 02015E38 3c1097e5
	ldr      r0, [r7, #0x38]          ; 02015E3C 380097e5
	cmp      r4, #0                   ; 02015E40 000054e3
	stmib    r6, {r0, r1}             ; 02015E44 030086e9
	streq    r0, [r6]                 ; 02015E48 00008605
	ldrne    r0, [r5]                 ; 02015E4C 00009515
	strne    r0, [r6]                 ; 02015E50 00008615
	ldrne    r0, [r5]                 ; 02015E54 00009515
	addne    r0, r0, r1               ; 02015E58 01008010
	strne    r0, [r5]                 ; 02015E5C 00008515
	ldr      r0, [r6, #0xc]           ; 02015E60 0c0096e5
	bic      r0, r0, #1               ; 02015E64 0100c0e3
	orr      r0, r0, #1               ; 02015E68 010080e3
	str      r0, [r6, #0xc]           ; 02015E6C 0c0086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02015E70 f880bde8
.loc_02015E74:
	ldr      r0, [r6, #0xc]           ; 02015E74 0c0096e5
	ldr      r1, [pc, #0x1c]          ; 02015E78 1c109fe5
	mov      r2, #0x160               ; 02015E7C 162ea0e3
	stmib    r6, {r1, r2}             ; 02015E80 060086e9
	bic      r0, r0, #1               ; 02015E84 0100c0e3
	str      r1, [r6]                 ; 02015E88 001086e5
	str      r0, [r6, #0xc]           ; 02015E8C 0c0086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02015E90 f880bde8
	.word    0x023FE800          ; 02015E94
	.word    0x037F8000          ; 02015E98
	.word    0x027FFE00          ; 02015E9C


Sub_02015EA0::
; Contains a loop
; arm at 0x02015EA0, 0xCC bytes
; calls: DivmodU32, Sub_020160CC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02015EA0 f0472de9
	mov      sl, r0                   ; 02015EA4 00a0a0e1
	add      r6, sl, #0xc             ; 02015EA8 0c608ae2
	cmp      r1, #0                   ; 02015EAC 000051e3
	mov      r0, #0                   ; 02015EB0 0000a0e3
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02015EB4 f087bd08
	mov      r2, r0                   ; 02015EB8 0020a0e1
.loc_02015EBC:
	str      r0, [sl, r2, lsl #2]     ; 02015EBC 02018ae7
	add      r3, r1, r2, lsl #4       ; 02015EC0 023281e0
	add      r2, r2, #1               ; 02015EC4 012082e2
	ldr      r3, [r3, #0x14]          ; 02015EC8 143093e5
	and      r2, r2, #0xff            ; 02015ECC ff2002e2
	cmp      r2, #3                   ; 02015ED0 030052e3
	add      r0, r0, r3               ; 02015ED4 030080e0
	blo      .loc_02015EBC            ; 02015ED8 f7ffff3a
	mov      sb, #0                   ; 02015EDC 0090a0e3
	ldr      r4, [pc, #0x80]          ; 02015EE0 80409fe5
	strh     sb, [r6]                 ; 02015EE4 b090c6e1
	add      r5, r1, #0xc             ; 02015EE8 0c5081e2
.loc_02015EEC:
	ldr      r0, [r4]                 ; 02015EEC 000094e5
	add      r7, r5, sb, lsl #4       ; 02015EF0 097285e0
	add      r0, r0, #0x1000          ; 02015EF4 010a80e2
	ldr      r1, [r0, #0x318]         ; 02015EF8 181390e5
	ldr      r8, [r7, #8]             ; 02015EFC 088097e5
	add      r0, r8, r1               ; 02015F00 010088e0
	sub      r0, r0, #1               ; 02015F04 010040e2
	bl       DivmodU32                ; 02015F08 993800eb
	lsl      r1, sb, #1               ; 02015F0C 8910a0e1
	ldrh     r3, [r6, r1]             ; 02015F10 b13096e1
	lsl      r2, r0, #0x10            ; 02015F14 0028a0e1
	ldr      r1, [r7, #4]             ; 02015F18 041097e5
	add      r2, r3, r2, lsr #16      ; 02015F1C 222883e0
	lsl      r3, r2, #0x10            ; 02015F20 0238a0e1
	mov      r0, sb                   ; 02015F24 0900a0e1
	mov      r2, r8                   ; 02015F28 0820a0e1
	lsr      r7, r3, #0x10            ; 02015F2C 2378a0e1
	bl       Sub_020160CC             ; 02015F30 650000eb
	cmp      r0, #0                   ; 02015F34 000050e3
	moveq    r0, #0                   ; 02015F38 0000a003
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02015F3C f087bd08
	cmp      sb, #2                   ; 02015F40 020059e3
	addlo    r0, r6, sb, lsl #1       ; 02015F44 89008630
	strhlo   r7, [r0, #2]             ; 02015F48 b270c031
	add      r0, sb, #1               ; 02015F4C 010089e2
	and      sb, r0, #0xff            ; 02015F50 ff9000e2
	strhhs   r7, [sl, #0x12]          ; 02015F54 b271ca21
	cmp      sb, #3                   ; 02015F58 030059e3
	blo      .loc_02015EEC            ; 02015F5C e2ffff3a
	mov      r0, #1                   ; 02015F60 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02015F64 f087bde8
	.word    0x0215F9C0          ; 02015F68


Sub_02015F6C::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02015F6C, 0xB4 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02015F6C 38402de9
	ldrh     r4, [r1, #0x12]          ; 02015F70 b241d1e1
	cmp      r2, r4                   ; 02015F74 040052e1
	movhs    r0, #0                   ; 02015F78 0000a023
	pophs    {r3, r4, r5, pc}         ; 02015F7C 3880bd28
	mov      ip, #2                   ; 02015F80 02c0a0e3
.loc_02015F84:
	add      r4, r1, ip, lsl #1       ; 02015F84 8c4081e0
	ldrh     r4, [r4, #0xc]           ; 02015F88 bc40d4e1
	cmp      r2, r4                   ; 02015F8C 040052e1
	bhs      .loc_02015FA4            ; 02015F90 0300002a
	sub      r4, ip, #1               ; 02015F94 01404ce2
	lsl      ip, r4, #0x18            ; 02015F98 04cca0e1
	asrs     ip, ip, #0x18            ; 02015F9C 4cccb0e1
	bpl      .loc_02015F84            ; 02015FA0 f7ffff5a
.loc_02015FA4:
	cmp      ip, #0                   ; 02015FA4 00005ce3
	movlt    r0, #0                   ; 02015FA8 0000a0b3
	poplt    {r3, r4, r5, pc}         ; 02015FAC 3880bdb8
	ldr      r4, [pc, #0x64]          ; 02015FB0 64409fe5
	add      r5, r1, ip, lsl #1       ; 02015FB4 8c5081e0
	ldr      lr, [r4]                 ; 02015FB8 00e094e5
	ldrh     r5, [r5, #0xc]           ; 02015FBC bc50d5e1
	add      lr, lr, #0x1000          ; 02015FC0 01ea8ee2
	ldr      lr, [lr, #0x318]         ; 02015FC4 18e39ee5
	sub      r5, r2, r5               ; 02015FC8 055042e0
	mul      r2, r5, lr               ; 02015FCC 950e02e0
	add      r3, r3, #0xc             ; 02015FD0 0c3083e2
	add      r5, r3, ip, lsl #4       ; 02015FD4 0c5283e0
	ldr      r3, [r5, #8]             ; 02015FD8 083095e5
	sub      lr, r3, r2               ; 02015FDC 02e043e0
	str      lr, [r0, #4]             ; 02015FE0 04e080e5
	ldr      r3, [r4]                 ; 02015FE4 003094e5
	add      r3, r3, #0x1000          ; 02015FE8 013a83e2
	ldr      r3, [r3, #0x318]         ; 02015FEC 183393e5
	cmp      lr, r3                   ; 02015FF0 03005ee1
	strhi    r3, [r0, #4]             ; 02015FF4 04308085
	ldr      r1, [r1, ip, lsl #2]     ; 02015FF8 0c1191e7
	add      r1, r2, r1               ; 02015FFC 011082e0
	str      r1, [r0, #8]             ; 02016000 081080e5
	ldr      r1, [r5]                 ; 02016004 001095e5
	add      r1, r2, r1               ; 02016008 011082e0
	str      r1, [r0]                 ; 0201600C 001080e5
	strb     ip, [r0, #0xc]           ; 02016010 0cc0c0e5
	mov      r0, #1                   ; 02016014 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02016018 3880bde8
	.word    0x0215F9C0          ; 0201601C


Sub_02016020::
; Leaf function (calls nothing)
; arm at 0x02016020, 0xAC bytes
; called from 1 known site(s)
	.arm
	; ptr 0x0211BCA4
	ldr      r3, [pc, #0x9c]          ; 02016020 9c309fe5
	ldr      r0, [r3, r0, lsl #2]     ; 02016024 000193e7
	cmp      r0, #0                   ; 02016028 000050e3
	beq      .loc_02016064            ; 0201602C 0c00000a
	cmp      r0, #1                   ; 02016030 010050e3
	beq      .loc_02016080            ; 02016034 1100000a
	cmp      r0, #2                   ; 02016038 020050e3
	bne      .loc_020160B4            ; 0201603C 1c00001a
	ldr      r0, [pc, #0x80]          ; 02016040 80009fe5
	cmp      r1, r0                   ; 02016044 000051e1
	blo      .loc_020160BC            ; 02016048 1b00003a
	add      r1, r1, r2               ; 0201604C 021081e0
	add      r0, r0, #0x160           ; 02016050 160e80e2
	cmp      r1, r0                   ; 02016054 000051e1
	bhi      .loc_020160BC            ; 02016058 1700008a
	mov      r0, #1                   ; 0201605C 0100a0e3
	bx       lr                       ; 02016060 1eff2fe1
.loc_02016064:
	cmp      r1, #0x2000000           ; 02016064 020451e3
	blo      .loc_020160BC            ; 02016068 1300003a
	add      r0, r1, r2               ; 0201606C 020081e0
	cmp      r0, #0x22c0000           ; 02016070 8b0750e3
	bhi      .loc_020160BC            ; 02016074 1000008a
	mov      r0, #1                   ; 02016078 0100a0e3
	bx       lr                       ; 0201607C 1eff2fe1
.loc_02016080:
	cmp      r1, #0x22c0000           ; 02016080 8b0751e3
	blo      .loc_02016098            ; 02016084 0300003a
	add      r0, r1, r2               ; 02016088 020081e0
	cmp      r0, #0x2300000           ; 0201608C 230650e3
	movls    r0, #1                   ; 02016090 0100a093
	bxls     lr                       ; 02016094 1eff2f91
.loc_02016098:
	cmp      r1, #0x2000000           ; 02016098 020451e3
	blo      .loc_020160BC            ; 0201609C 0600003a
	add      r0, r1, r2               ; 020160A0 020081e0
	cmp      r0, #0x2300000           ; 020160A4 230650e3
	bhi      .loc_020160BC            ; 020160A8 0300008a
	mov      r0, #1                   ; 020160AC 0100a0e3
	bx       lr                       ; 020160B0 1eff2fe1
.loc_020160B4:
	mov      r0, #0                   ; 020160B4 0000a0e3
	bx       lr                       ; 020160B8 1eff2fe1
.loc_020160BC:
	mov      r0, #0                   ; 020160BC 0000a0e3
	bx       lr                       ; 020160C0 1eff2fe1
	.word    0x0211BCA4          ; 020160C4
	.word    0x027FFE00          ; 020160C8


Sub_020160CC::
; General logic (not yet identified)
; arm at 0x020160CC, 0xCC bytes
; calls: Sub_02016020
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020160CC 08402de9
	; ptr 0x0211BCA4
	ldr      r3, [pc, #0xb4]          ; 020160D0 b4309fe5
	ldr      r3, [r3, r0, lsl #2]     ; 020160D4 003193e7
	cmp      r3, #0                   ; 020160D8 000053e3
	beq      .loc_020160F0            ; 020160DC 0300000a
	cmp      r3, #1                   ; 020160E0 010053e3
	beq      .loc_020160F8            ; 020160E4 0300000a
	cmp      r3, #2                   ; 020160E8 020053e3
	bne      .loc_0201617C            ; 020160EC 2200001a
.loc_020160F0:
	bl       Sub_02016020             ; 020160F0 caffffeb
	pop      {r3, pc}                 ; 020160F4 0880bde8
.loc_020160F8:
	cmp      r1, #0x2000000           ; 020160F8 020451e3
	blo      .loc_02016150            ; 020160FC 1300003a
	ldr      r0, [pc, #0x88]          ; 02016100 88009fe5
	cmp      r1, r0                   ; 02016104 000051e1
	bhs      .loc_02016150            ; 02016108 1000002a
	cmp      r1, #0x2300000           ; 0201610C 230651e3
	add      r1, r1, r2               ; 02016110 021081e0
	bhs      .loc_02016124            ; 02016114 0200002a
	cmp      r1, #0x2300000           ; 02016118 230651e3
	movhi    r0, #0                   ; 0201611C 0000a083
	pophi    {r3, pc}                 ; 02016120 0880bd88
.loc_02016124:
	cmp      r1, #0x2300000           ; 02016124 230651e3
	movls    r0, #1                   ; 02016128 0100a093
	popls    {r3, pc}                 ; 0201612C 0880bd98
	ldr      r0, [pc, #0x58]          ; 02016130 58009fe5
	cmp      r1, r0                   ; 02016134 000051e1
	bhs      .loc_02016148            ; 02016138 0200002a
	cmp      r2, #0x40000             ; 0201613C 010752e3
	movls    r0, #1                   ; 02016140 0100a093
	popls    {r3, pc}                 ; 02016144 0880bd98
.loc_02016148:
	mov      r0, #0                   ; 02016148 0000a0e3
	pop      {r3, pc}                 ; 0201614C 0880bde8
.loc_02016150:
	ldr      r3, [pc, #0x3c]          ; 02016150 3c309fe5
	cmp      r1, r3                   ; 02016154 030051e1
	blo      .loc_02016184            ; 02016158 0900003a
	add      r0, r3, #0x17000         ; 0201615C 170a83e2
	cmp      r1, r0                   ; 02016160 000051e1
	bhs      .loc_02016184            ; 02016164 0600002a
	add      r1, r1, r2               ; 02016168 021081e0
	cmp      r1, r0                   ; 0201616C 000051e1
	movls    r0, #1                   ; 02016170 0100a093
	movhi    r0, #0                   ; 02016174 0000a083
	pop      {r3, pc}                 ; 02016178 0880bde8
.loc_0201617C:
	mov      r0, #0                   ; 0201617C 0000a0e3
	pop      {r3, pc}                 ; 02016180 0880bde8
.loc_02016184:
	mov      r0, #0                   ; 02016184 0000a0e3
	pop      {r3, pc}                 ; 02016188 0880bde8
	.word    0x0211BCA4          ; 0201618C
	.word    0x023FE800          ; 02016190
	.word    0x037F8000          ; 02016194


CacheMpu_02016198::
; General logic (not yet identified)
; arm at 0x02016198, 0x38 bytes, class: cache_mpu
; calls: CacheMpu_02006154, Thunk_02006178, Sub_020186BC
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02016198 70402de9
	mov      r6, r0                   ; 0201619C 0060a0e1
	mov      r4, r2                   ; 020161A0 0240a0e1
	add      r2, r6, #0x1f            ; 020161A4 1f2086e2
	mov      r5, r1                   ; 020161A8 0150a0e1
	mov      r0, r4                   ; 020161AC 0400a0e1
	bic      r1, r2, #0x1f            ; 020161B0 1f10c2e3
	bl       CacheMpu_02006154        ; 020161B4 e6bfffeb
	bl       Thunk_02006178           ; 020161B8 eebfffeb
	mov      r0, r4                   ; 020161BC 0400a0e1
	mov      r1, r6                   ; 020161C0 0610a0e1
	mov      r2, r5                   ; 020161C4 0520a0e1
	bl       Sub_020186BC             ; 020161C8 3b0900eb
	pop      {r4, r5, r6, pc}         ; 020161CC 7080bde8


Strlen_020161D0::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020161D0, 0x4C bytes, class: strlen
; called from 2 known site(s)
	.arm
	asr      r3, r1, #1               ; 020161D0 c130a0e1
	cmp      r3, #0                   ; 020161D4 000053e3
	mov      r2, #0                   ; 020161D8 0020a0e3
	ble      .loc_020161F4            ; 020161DC 040000da
.loc_020161E0:
	ldrh     r1, [r0], #2             ; 020161E0 b210d0e0
	sub      r3, r3, #1               ; 020161E4 013043e2
	cmp      r3, #0                   ; 020161E8 000053e3
	add      r2, r2, r1               ; 020161EC 012082e0
	bgt      .loc_020161E0            ; 020161F0 faffffca
.loc_020161F4:
	lsl      r0, r2, #0x10            ; 020161F4 0208a0e1
	lsr      r0, r0, #0x10            ; 020161F8 2008a0e1
	add      r1, r0, r2, lsr #16      ; 020161FC 221880e0
	ldr      r0, [pc, #0x10]          ; 02016200 10009fe5
	add      r1, r1, r1, lsr #16      ; 02016204 211881e0
	eor      r0, r1, r0               ; 02016208 000021e0
	lsl      r0, r0, #0x10            ; 0201620C 0008a0e1
	lsr      r0, r0, #0x10            ; 02016210 2008a0e1
	bx       lr                       ; 02016214 1eff2fe1
	.word    0x0000FFFF          ; 02016218


Sub_0201621C::
; General logic (not yet identified)
; arm at 0x0201621C, 0xF0 bytes
; calls: Memset_02007E90, Sub_0201630C, Memcpy_02007EF0, Memcpy_02007EA8, Strlen_02016424
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0201621C f0412de9
	mov      r6, r0                   ; 02016220 0060a0e1
	mov      r7, #0                   ; 02016224 0070a0e3
	mov      r5, r1                   ; 02016228 0150a0e1
	mov      r4, r2                   ; 0201622C 0240a0e1
	mov      r0, r7                   ; 02016230 0700a0e1
	mov      r1, r6                   ; 02016234 0610a0e1
	mov      r2, #0x4c0               ; 02016238 132da0e3
	bl       Memset_02007E90          ; 0201623C 13c7ffeb
	mov      r8, #1                   ; 02016240 0180a0e3
	ldr      r0, [r5, #0xc]           ; 02016244 0c0095e5
	mov      r1, r6                   ; 02016248 0610a0e1
	mov      r2, r8                   ; 0201624C 0820a0e1
	strb     r7, [r6, #0x4b2]         ; 02016250 b274c6e5
	bl       Sub_0201630C             ; 02016254 2c0000eb
	cmp      r0, #0                   ; 02016258 000050e3
	movne    r8, r7                   ; 0201625C 0780a011
	mov      r7, #0                   ; 02016260 0070a0e3
	ldr      r0, [r5, #0x10]          ; 02016264 100095e5
	mov      r1, r6                   ; 02016268 0610a0e1
	mov      r2, r7                   ; 0201626C 0720a0e1
	bl       Sub_0201630C             ; 02016270 250000eb
	cmp      r0, #0                   ; 02016274 000050e3
	moveq    r7, #1                   ; 02016278 0170a003
	orrs     r0, r8, r7               ; 0201627C 070098e1
	beq      .loc_0201629C            ; 02016280 0500000a
	mov      r3, #1                   ; 02016284 0130a0e3
	mov      r1, r6                   ; 02016288 0610a0e1
	mov      r0, #0                   ; 0201628C 0000a0e3
	mov      r2, #0x220               ; 02016290 222ea0e3
	strb     r3, [r6, #0x4b2]         ; 02016294 b234c6e5
	bl       Memcpy_02007EF0          ; 02016298 14c7ffeb
.loc_0201629C:
	ldr      r0, [r5, #0x14]          ; 0201629C 140095e5
	cmp      r4, #0                   ; 020162A0 000054e3
	str      r0, [r6, #0x4b8]         ; 020162A4 b80486e5
	beq      .loc_020162BC            ; 020162A8 0300000a
	mov      r0, r4                   ; 020162AC 0400a0e1
	add      r1, r6, #0x220           ; 020162B0 221e86e2
	mov      r2, #0x16                ; 020162B4 1620a0e3
	bl       Memcpy_02007EA8          ; 020162B8 fac6ffeb
.loc_020162BC:
	ldrb     r1, [r5, #0x18]          ; 020162BC 1810d5e5
	ldr      r0, [r5, #4]             ; 020162C0 040095e5
	strb     r1, [r6, #0x236]         ; 020162C4 3612c6e5
	bl       Strlen_02016424          ; 020162C8 550000eb
	lsl      r2, r0, #0x11            ; 020162CC 8028a0e1
	ldr      r0, [r5, #4]             ; 020162D0 040095e5
	add      r1, r6, #0x238           ; 020162D4 8e1f86e2
	lsr      r2, r2, #0x10            ; 020162D8 2228a0e1
	bl       Memcpy_02007EA8          ; 020162DC f1c6ffeb
	ldr      r0, [r5, #8]             ; 020162E0 080095e5
	add      r1, r6, #0x298           ; 020162E4 a61f86e2
	mov      r2, #0xc0                ; 020162E8 c020a0e3
	bl       Memcpy_02007EA8          ; 020162EC edc6ffeb
	mov      r2, #1                   ; 020162F0 0120a0e3
	add      r0, r6, #0x300           ; 020162F4 030c86e2
	add      r1, r6, #0x400           ; 020162F8 011b86e2
	strb     r2, [r6, #0x358]         ; 020162FC 5823c6e5
	strh     r2, [r0, #0x5a]          ; 02016300 ba25c0e1
	strh     r2, [r1, #0xb0]          ; 02016304 b02bc1e1
	pop      {r4, r5, r6, r7, r8, pc} ; 02016308 f081bde8


Sub_0201630C::
; General logic (not yet identified)
; arm at 0x0201630C, 0xA8 bytes
; calls: Sub_0200B2EC, Sub_0200B43C, Sub_0200B4D4, Sub_0200B4C0, Sub_0200B5B0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0201630C f0412de9
	sub      sp, sp, #0x48            ; 02016310 48d04de2
	mov      r8, r0                   ; 02016314 0080a0e1
	mov      r7, r1                   ; 02016318 0170a0e1
	mov      r6, #0x200               ; 0201631C 026ca0e3
	cmp      r2, #0                   ; 02016320 000052e3
	moveq    r6, #0x20                ; 02016324 2060a003
	cmp      r2, #0                   ; 02016328 000052e3
	addne    r7, r7, #0x20            ; 0201632C 20708712
	cmp      r8, #0                   ; 02016330 000058e3
	addeq    sp, sp, #0x48            ; 02016334 48d08d02
	moveq    r0, #0                   ; 02016338 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0201633C f081bd08
	add      r5, sp, #0               ; 02016340 00508de2
	mov      r0, r5                   ; 02016344 0500a0e1
	bl       Sub_0200B2EC             ; 02016348 e7d3ffeb
	mov      r4, #1                   ; 0201634C 0140a0e3
	mov      r0, r5                   ; 02016350 0500a0e1
	mov      r1, r8                   ; 02016354 0810a0e1
	mov      r2, r4                   ; 02016358 0420a0e1
	bl       Sub_0200B43C             ; 0201635C 36d4ffeb
	cmp      r0, #0                   ; 02016360 000050e3
	addeq    sp, sp, #0x48            ; 02016364 48d08d02
	moveq    r0, #0                   ; 02016368 0000a003
	popeq    {r4, r5, r6, r7, r8, pc} ; 0201636C f081bd08
	mov      r0, r5                   ; 02016370 0500a0e1
	bl       Sub_0200B4D4             ; 02016374 56d4ffeb
	cmp      r6, r0                   ; 02016378 000056e1
	mov      r0, r5                   ; 0201637C 0500a0e1
	beq      .loc_02016394            ; 02016380 0300000a
	bl       Sub_0200B4C0             ; 02016384 4dd4ffeb
	add      sp, sp, #0x48            ; 02016388 48d08de2
	mov      r0, #0                   ; 0201638C 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02016390 f081bde8
.loc_02016394:
	mov      r1, r7                   ; 02016394 0710a0e1
	mov      r2, r6                   ; 02016398 0620a0e1
	bl       Sub_0200B5B0             ; 0201639C 83d4ffeb
	mov      r0, r5                   ; 020163A0 0500a0e1
	bl       Sub_0200B4C0             ; 020163A4 45d4ffeb
	mov      r0, r4                   ; 020163A8 0400a0e1
	add      sp, sp, #0x48            ; 020163AC 48d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020163B0 f081bde8


Sub_020163B4::
; Contains a loop
; arm at 0x020163B4, 0x70 bytes
; calls: Memcpy_02007EA8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020163B4 f8402de9
	mov      r7, r0                   ; 020163B8 0070a0e1
	mov      r6, r2                   ; 020163BC 0260a0e1
	add      r4, r7, #0x5e            ; 020163C0 5e4087e2
	mov      r0, r1                   ; 020163C4 0100a0e1
	add      r1, r4, #0x300           ; 020163C8 031c84e2
	ldr      r2, [pc, #0x4c]          ; 020163CC 4c209fe5
	mov      r5, r3                   ; 020163D0 0350a0e1
	mov      r4, #1                   ; 020163D4 0140a0e3
	bl       Memcpy_02007EA8          ; 020163D8 b2c6ffeb
	mov      r2, #0                   ; 020163DC 0020a0e3
	mov      r1, #2                   ; 020163E0 0210a0e3
.loc_020163E4:
	tst      r6, r1, lsl r2           ; 020163E4 110216e1
	addne    r0, r4, #1               ; 020163E8 01008412
	add      r2, r2, #1               ; 020163EC 012082e2
	andne    r4, r0, #0xff            ; 020163F0 ff400012
	cmp      r2, #0xf                 ; 020163F4 0f0052e3
	blt      .loc_020163E4            ; 020163F8 f9ffffba
	ldrb     r1, [r7, #0x4b4]         ; 020163FC b414d7e5
	add      r0, r7, #0x300           ; 02016400 030c87e2
	orr      r2, r6, #1               ; 02016404 012086e3
	add      r1, r1, #1               ; 02016408 011081e2
	strb     r4, [r7, #0x358]         ; 0201640C 5843c7e5
	strh     r2, [r0, #0x5a]          ; 02016410 ba25c0e1
	strh     r5, [r0, #0x5c]          ; 02016414 bc55c0e1
	strb     r1, [r7, #0x4b4]         ; 02016418 b414c7e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0201641C f880bde8
	.word    0x0000014A          ; 02016420


Strlen_02016424::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02016424, 0x28 bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0], #2             ; 02016424 b210d0e0
	mov      r2, #0                   ; 02016428 0020a0e3
	cmp      r1, #0                   ; 0201642C 000051e3
	beq      .loc_02016444            ; 02016430 0300000a
.loc_02016434:
	ldrh     r1, [r0], #2             ; 02016434 b210d0e0
	add      r2, r2, #1               ; 02016438 012082e2
	cmp      r1, #0                   ; 0201643C 000051e3
	bne      .loc_02016434            ; 02016440 fbffff1a
.loc_02016444:
	mov      r0, r2                   ; 02016444 0200a0e1
	bx       lr                       ; 02016448 1eff2fe1


Memcpy_0201644C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0201644C, 0x44 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x38]          ; 0201644C 38109fe5
	ldr      r2, [r1, #0x18]          ; 02016450 182091e5
	cmp      r2, #0                   ; 02016454 000052e3
	streq    r0, [r1, #0x18]          ; 02016458 18008105
	beq      .loc_02016480            ; 0201645C 0700000a
	ldr      r1, [r2, #0x4bc]         ; 02016460 bc1492e5
	cmp      r1, #0                   ; 02016464 000051e3
	beq      .loc_0201647C            ; 02016468 0300000a
.loc_0201646C:
	mov      r2, r1                   ; 0201646C 0120a0e1
	ldr      r1, [r1, #0x4bc]         ; 02016470 bc1491e5
	cmp      r1, #0                   ; 02016474 000051e3
	bne      .loc_0201646C            ; 02016478 fbffff1a
.loc_0201647C:
	str      r0, [r2, #0x4bc]         ; 0201647C bc0482e5
.loc_02016480:
	mov      r1, #0                   ; 02016480 0010a0e3
	str      r1, [r0, #0x4bc]         ; 02016484 bc1480e5
	bx       lr                       ; 02016488 1eff2fe1
	.word    0x0215F908          ; 0201648C


Sub_02016490::
; Leaf function (calls nothing)
; arm at 0x02016490, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x1c]          ; 02016490 1c009fe5
	mov      r2, #0                   ; 02016494 0020a0e3
	str      r2, [r0, #0x18]          ; 02016498 182080e5
	str      r2, [r0, #0x1c]          ; 0201649C 1c2080e5
	mov      r1, #1                   ; 020164A0 0110a0e3
	strb     r1, [r0, #0x24]          ; 020164A4 2410c0e5
	; func pointer
	ldr      ip, [pc, #8]             ; 020164A8 08c09fe5
	str      r2, [r0, #0x14]          ; 020164AC 142080e5
	bx       ip                       ; 020164B0 1cff2fe1
	.word    0x0215F908          ; 020164B4
	; func pointer -> Sub_020164BC
	.word    0x020164BC          ; 020164B8


Sub_020164BC::
; Leaf function (calls nothing)
; arm at 0x020164BC, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 020164BC 18009fe5
	mov      r1, #0                   ; 020164C0 0010a0e3
	strb     r1, [r0, #0x25]          ; 020164C4 2510c0e5
	strb     r1, [r0, #0x26]          ; 020164C8 2610c0e5
	strb     r1, [r0, #0x27]          ; 020164CC 2710c0e5
	strb     r1, [r0, #0x28]          ; 020164D0 2810c0e5
	strb     r1, [r0, #0x29]          ; 020164D4 2910c0e5
	bx       lr                       ; 020164D8 1eff2fe1
	.word    0x0215F908          ; 020164DC


Sub_020164E0::
; Contains a loop
; arm at 0x020164E0, 0x8C bytes
; calls: Sub_0201656C, Sub_0201660C, Sub_02016658, Sub_020167BC, Sub_020167EC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020164E0 f8402de9
	ldr      r4, [pc, #0x7c]          ; 020164E4 7c409fe5
	mov      r7, r0                   ; 020164E8 0070a0e1
	mov      r6, r1                   ; 020164EC 0160a0e1
	mov      r5, r2                   ; 020164F0 0250a0e1
.loc_020164F4:
	ldrb     r0, [r4, #0x24]          ; 020164F4 2400d4e5
	cmp      r0, #6                   ; 020164F8 060050e3
	addls    pc, pc, r0, lsl #2       ; 020164FC 00f18f90
	b        .loc_020164F4            ; 02016500 fbffffea
.loc_02016504:
	b        .loc_02016520            ; 02016504 050000ea
.loc_02016508:
	b        .loc_02016520            ; 02016508 040000ea
.loc_0201650C:
	b        .loc_02016530            ; 0201650C 070000ea
.loc_02016510:
	b        .loc_02016538            ; 02016510 080000ea
.loc_02016514:
	b        .loc_0201654C            ; 02016514 0c0000ea
.loc_02016518:
	b        .loc_02016554            ; 02016518 0d0000ea
.loc_0201651C:
	b        .loc_020164F4            ; 0201651C f4ffffea
.loc_02016520:
	bl       Sub_0201656C             ; 02016520 110000eb
	cmp      r0, #0                   ; 02016524 000050e3
	bne      .loc_020164F4            ; 02016528 f1ffff1a
	pop      {r3, r4, r5, r6, r7, pc} ; 0201652C f880bde8
.loc_02016530:
	bl       Sub_0201660C             ; 02016530 350000eb
	b        .loc_020164F4            ; 02016534 eeffffea
.loc_02016538:
	mov      r0, r7                   ; 02016538 0700a0e1
	mov      r1, r6                   ; 0201653C 0610a0e1
	mov      r2, r5                   ; 02016540 0520a0e1
	bl       Sub_02016658             ; 02016544 430000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02016548 f880bde8
.loc_0201654C:
	bl       Sub_020167BC             ; 0201654C 9a0000eb
	b        .loc_020164F4            ; 02016550 e7ffffea
.loc_02016554:
	mov      r0, r7                   ; 02016554 0700a0e1
	mov      r1, r6                   ; 02016558 0610a0e1
	mov      r2, r5                   ; 0201655C 0520a0e1
	bl       Sub_020167EC             ; 02016560 a10000eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02016564 f880bde8
	.word    0x0215F908          ; 02016568


Sub_0201656C::
; General logic (not yet identified)
; arm at 0x0201656C, 0xA0 bytes
; calls: Sub_020187A4, Sub_020187B8, CacheMpu_02013E70, Sub_020164BC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0201656C 38402de9
	sub      sp, sp, #8               ; 02016570 08d04de2
	ldr      r0, [pc, #0x88]          ; 02016574 88009fe5
	ldr      r1, [r0, #0x18]          ; 02016578 181090e5
	cmp      r1, #0                   ; 0201657C 000051e3
	bne      .loc_020165C0            ; 02016580 0e00001a
	bl       Sub_020187A4             ; 02016584 860800eb
	mov      r5, r0                   ; 02016588 0050a0e1
	bl       Sub_020187B8             ; 0201658C 890800eb
	mov      r4, #0                   ; 02016590 0040a0e3
	str      r0, [sp]                 ; 02016594 00008de5
	mov      ip, #8                   ; 02016598 08c0a0e3
	ldr      r1, [pc, #0x64]          ; 0201659C 64109fe5
	mov      r0, r4                   ; 020165A0 0400a0e1
	mov      r3, r5                   ; 020165A4 0530a0e1
	mov      r2, #0x70                ; 020165A8 7020a0e3
	str      ip, [sp, #4]             ; 020165AC 04c08de5
	bl       CacheMpu_02013E70        ; 020165B0 2ef6ffeb
	add      sp, sp, #8               ; 020165B4 08d08de2
	mov      r0, r4                   ; 020165B8 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020165BC 3880bde8
.loc_020165C0:
	ldr      r0, [r0, #0x1c]          ; 020165C0 1c0090e5
	ldr      r4, [pc, #0x38]          ; 020165C4 38409fe5
	cmp      r0, #0                   ; 020165C8 000050e3
	ldrne    r0, [r0, #0x4bc]         ; 020165CC bc049015
	cmpne    r0, #0                   ; 020165D0 00005013
	ldreq    r0, [pc, #0x28]          ; 020165D4 28009f05
	ldreq    r0, [r0, #0x18]          ; 020165D8 18009005
	str      r0, [r4, #0x1c]          ; 020165DC 1c0084e5
	bl       Sub_020164BC             ; 020165E0 b5ffffeb
	ldr      r0, [r4, #0x1c]          ; 020165E4 1c0094e5
	mov      r1, #2                   ; 020165E8 0210a0e3
	ldrb     r2, [r0, #0x4b4]         ; 020165EC b424d0e5
	mov      r0, #1                   ; 020165F0 0100a0e3
	strb     r2, [r4, #0x26]          ; 020165F4 2620c4e5
	strb     r1, [r4, #0x24]          ; 020165F8 2410c4e5
	add      sp, sp, #8               ; 020165FC 08d08de2
	pop      {r3, r4, r5, pc}         ; 02016600 3880bde8
	.word    0x0215F908          ; 02016604
	.word    0x0215F940          ; 02016608


Sub_0201660C::
; Leaf function (calls nothing)
; arm at 0x0201660C, 0x4C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x40]          ; 0201660C 40009fe5
	ldrb     r1, [r0, #0x24]          ; 02016610 2410d0e5
	cmp      r1, #2                   ; 02016614 020051e3
	bxne     lr                       ; 02016618 1eff2f11
	ldr      r2, [r0, #0x1c]          ; 0201661C 1c2090e5
	ldrb     r1, [r2, #0x4b2]         ; 02016620 b214d2e5
	cmp      r1, #0                   ; 02016624 000051e3
	moveq    r1, #9                   ; 02016628 0910a003
	strbeq   r1, [r0, #0x28]          ; 0201662C 2810c005
	streq    r2, [r0, #0x20]          ; 02016630 20208005
	movne    r1, #4                   ; 02016634 0410a013
	strbne   r1, [r0, #0x28]          ; 02016638 2810c015
	addne    r1, r2, #0x220           ; 0201663C 221e8212
	strne    r1, [r0, #0x20]          ; 02016640 20108015
	ldr      r0, [pc, #8]             ; 02016644 08009fe5
	mov      r1, #3                   ; 02016648 0310a0e3
	strb     r1, [r0, #0x24]          ; 0201664C 2410c0e5
	bx       lr                       ; 02016650 1eff2fe1
	.word    0x0215F908          ; 02016654


Sub_02016658::
; General logic (not yet identified)
; arm at 0x02016658, 0x164 bytes
; calls: Memset_02007E90, Memcpy_02007EA8, Strlen_020161D0, CacheMpu_02013E70
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02016658 f0412de9
	sub      sp, sp, #8               ; 0201665C 08d04de2
	ldr      r3, [pc, #0x144]         ; 02016660 44319fe5
	mov      r6, r0                   ; 02016664 0060a0e1
	ldr      r4, [r3, #0x1c]          ; 02016668 1c4093e5
	ldr      r0, [r3, #0x20]          ; 0201666C 200093e5
	add      r7, r4, #0x358           ; 02016670 d67f84e2
	add      r3, r0, #0x62            ; 02016674 623080e2
	cmp      r3, r7                   ; 02016678 070053e1
	mov      r5, r1                   ; 0201667C 0150a0e1
	ldrls    r0, [pc, #0x128]         ; 02016680 28019f95
	movls    r1, #0x62                ; 02016684 6210a093
	mov      r4, r2                   ; 02016688 0240a0e1
	strbls   r1, [r0, #0xc]           ; 0201668C 0c10c095
	bls      .loc_020166B8            ; 02016690 0800009a
	sub      r7, r7, r0               ; 02016694 007047e0
	and      r1, r7, #0xff            ; 02016698 ff1007e2
	ldr      r0, [pc, #0x110]         ; 0201669C 10019fe5
	ldr      r3, [pc, #0x108]         ; 020166A0 08319fe5
	rsb      r2, r1, #0x62            ; 020166A4 622061e2
	add      r1, r0, r1               ; 020166A8 011080e0
	mov      r0, #0                   ; 020166AC 0000a0e3
	strb     r7, [r3, #0xc]           ; 020166B0 0c70c3e5
	bl       Memset_02007E90          ; 020166B4 f5c5ffeb
.loc_020166B8:
	ldr      r8, [pc, #0xf0]          ; 020166B8 f0809fe5
	ldr      r7, [pc, #0xe8]          ; 020166BC e8709fe5
	ldrb     r2, [r8, #0xc]           ; 020166C0 0c20d8e5
	ldr      r0, [r7, #0x20]          ; 020166C4 200097e5
	ldr      r1, [pc, #0xe4]          ; 020166C8 e4109fe5
	bl       Memcpy_02007EA8          ; 020166CC f5c5ffeb
	ldrb     r0, [r7, #0x27]          ; 020166D0 2700d7e5
	ldr      r2, [r7, #0x1c]          ; 020166D4 1c2097e5
	mov      r3, #0                   ; 020166D8 0030a0e3
	strb     r0, [r8, #0xa]           ; 020166DC 0a00c8e5
	ldrb     ip, [r7, #0x28]          ; 020166E0 28c0d7e5
	ldr      r0, [pc, #0xcc]          ; 020166E4 cc009fe5
	mov      r1, #0x68                ; 020166E8 6810a0e3
	strb     ip, [r8, #0xb]           ; 020166EC 0bc0c8e5
	ldrb     lr, [r8, #4]             ; 020166F0 04e0d8e5
	ldrb     ip, [r2, #0x4b2]         ; 020166F4 b2c4d2e5
	bic      lr, lr, #3               ; 020166F8 03e0cee3
	and      ip, ip, #3               ; 020166FC 03c00ce2
	orr      ip, lr, ip               ; 02016700 0cc08ee1
	strb     ip, [r8, #4]             ; 02016704 04c0c8e5
	ldrb     lr, [r2, #0x4b3]         ; 02016708 b3e4d2e5
	and      ip, ip, #0xff            ; 0201670C ffc00ce2
	bic      ip, ip, #0xfc            ; 02016710 fcc0cce3
	strb     lr, [r8, #5]             ; 02016714 05e0c8e5
	ldrb     lr, [r7, #0x26]          ; 02016718 26e0d7e5
	strb     lr, [r8, #6]             ; 0201671C 06e0c8e5
	ldr      lr, [r2, #0x4b8]         ; 02016720 b8e492e5
	str      lr, [r8]                 ; 02016724 00e088e5
	ldrb     r2, [r2, #0x4b5]         ; 02016728 b524d2e5
	lsl      r2, r2, #0x1a            ; 0201672C 022da0e1
	orr      r2, ip, r2, lsr #24      ; 02016730 222c8ce1
	strb     r2, [r8, #4]             ; 02016734 0420c8e5
	ldrb     ip, [r7, #0x29]          ; 02016738 29c0d7e5
	add      r2, ip, #1               ; 0201673C 01208ce2
	strb     r2, [r7, #0x29]          ; 02016740 2920c7e5
	strb     ip, [r8, #7]             ; 02016744 07c0c8e5
	strh     r3, [r8, #8]             ; 02016748 b830c8e1
	bl       Strlen_020161D0          ; 0201674C 9ffeffeb
	strh     r0, [r8, #8]             ; 02016750 b800c8e1
	ldrb     r0, [r7, #0x27]          ; 02016754 2700d7e5
	mov      r3, r6                   ; 02016758 0630a0e1
	mov      r2, #0x70                ; 0201675C 7020a0e3
	add      r1, r0, #1               ; 02016760 011080e2
	strb     r1, [r7, #0x27]          ; 02016764 2710c7e5
	ldrb     r0, [r7, #0x28]          ; 02016768 2800d7e5
	and      r1, r1, #0xff            ; 0201676C ff1001e2
	cmp      r1, r0                   ; 02016770 000051e1
	ldrlo    r0, [r7, #0x20]          ; 02016774 20009735
	ldr      r1, [pc, #0x30]          ; 02016778 30109fe5
	addlo    r0, r0, #0x62            ; 0201677C 62008032
	strlo    r0, [r7, #0x20]          ; 02016780 20008735
	movhs    r0, #4                   ; 02016784 0400a023
	strbhs   r0, [r7, #0x24]          ; 02016788 2400c725
	orr      r0, r4, #3               ; 0201678C 030084e3
	and      r4, r0, #0xff            ; 02016790 ff4000e2
	str      r5, [sp]                 ; 02016794 00508de5
	mov      r0, #0                   ; 02016798 0000a0e3
	str      r4, [sp, #4]             ; 0201679C 04408de5
	bl       CacheMpu_02013E70        ; 020167A0 b2f5ffeb
	add      sp, sp, #8               ; 020167A4 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020167A8 f081bde8
	.word    0x0215F908          ; 020167AC
	.word    0x0215F940          ; 020167B0
	.word    0x0215F94E          ; 020167B4
	.word    0x0215F948          ; 020167B8


Sub_020167BC::
; Leaf function (calls nothing)
; arm at 0x020167BC, 0x30 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x24]          ; 020167BC 24109fe5
	mov      r3, #1                   ; 020167C0 0130a0e3
	ldr      r0, [r1, #0x1c]          ; 020167C4 1c0091e5
	mov      r2, #5                   ; 020167C8 0520a0e3
	add      r0, r0, #0x400           ; 020167CC 010b80e2
	strh     r3, [r0, #0xb0]          ; 020167D0 b03bc0e1
	ldr      r0, [r1, #0x1c]          ; 020167D4 1c0091e5
	ldrb     r0, [r0, #0x4b4]         ; 020167D8 b404d0e5
	strb     r0, [r1, #0x26]          ; 020167DC 2600c1e5
	strb     r2, [r1, #0x24]          ; 020167E0 2420c1e5
	bx       lr                       ; 020167E4 1eff2fe1
	.word    0x0215F908          ; 020167E8


Sub_020167EC::
; Uses multiply instructions
; Contains a loop
; arm at 0x020167EC, 0x264 bytes
; calls: Sub_020167BC, Memset_02007E90, Memcpy_02007EA8, Strlen_020161D0, CacheMpu_02013E70
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020167EC f04f2de9
	sub      sp, sp, #0x14            ; 020167F0 14d04de2
	ldr      r7, [pc, #0x240]         ; 020167F4 40729fe5
	str      r0, [sp, #8]             ; 020167F8 08008de5
	ldr      r0, [r7, #0x1c]          ; 020167FC 1c0097e5
	ldrb     r3, [r7, #0x26]          ; 02016800 2630d7e5
	ldrb     r0, [r0, #0x4b4]         ; 02016804 b404d0e5
	str      r1, [sp, #0xc]           ; 02016808 0c108de5
	str      r2, [sp, #0x10]          ; 0201680C 10208de5
	cmp      r3, r0                   ; 02016810 000053e1
	beq      .loc_0201681C            ; 02016814 0000000a
	bl       Sub_020167BC             ; 02016818 e7ffffeb
.loc_0201681C:
	ldr      r2, [pc, #0x21c]         ; 0201681C 1c229fe5
	ldrb     r0, [r2, #4]             ; 02016820 0400d2e5
	bic      r0, r0, #3               ; 02016824 0300c0e3
	orr      r1, r0, #2               ; 02016828 021080e3
	strb     r1, [r2, #4]             ; 0201682C 0410c2e5
	ldr      r0, [r7, #0x1c]          ; 02016830 1c0097e5
	and      r1, r1, #0xff            ; 02016834 ff1001e2
	ldrb     r3, [r0, #0x4b3]         ; 02016838 b334d0e5
	bic      r4, r1, #0xfc            ; 0201683C fc40c1e3
	add      r1, r0, #0x300           ; 02016840 031c80e2
	strb     r3, [r2, #5]             ; 02016844 0530c2e5
	ldrb     r3, [r7, #0x26]          ; 02016848 2630d7e5
	strb     r3, [r2, #6]             ; 0201684C 0630c2e5
	ldr      r3, [r0, #0x4b8]         ; 02016850 b83490e5
	str      r3, [r2]                 ; 02016854 003082e5
	ldrb     r3, [r0, #0x4b5]         ; 02016858 b534d0e5
	lsl      r3, r3, #0x1a            ; 0201685C 033da0e1
	orr      r3, r4, r3, lsr #24      ; 02016860 233c84e1
	strb     r3, [r2, #4]             ; 02016864 0430c2e5
	ldrb     r4, [r7, #0x29]          ; 02016868 2940d7e5
	add      r3, r4, #1               ; 0201686C 013084e2
	strb     r3, [r7, #0x29]          ; 02016870 2930c7e5
	strb     r4, [r2, #7]             ; 02016874 0740c2e5
	ldrb     r3, [r0, #0x358]         ; 02016878 5833d0e5
	strb     r3, [r2, #0xa]           ; 0201687C 0a30c2e5
	ldrh     r3, [r1, #0x5a]          ; 02016880 ba35d1e1
	strh     r3, [r2, #0xc]           ; 02016884 bc30c2e1
	ldrh     r1, [r1, #0x5c]          ; 02016888 bc15d1e1
	strh     r1, [r2, #0xe]           ; 0201688C be10c2e1
	ldr      r1, [r7, #0x10]          ; 02016890 101097e5
	cmp      r1, #0                   ; 02016894 000051e3
	bne      .loc_020168B0            ; 02016898 0400001a
	ldr      r1, [r7, #0x14]          ; 0201689C 141097e5
	cmp      r1, #0                   ; 020168A0 000051e3
	beq      .loc_020168B0            ; 020168A4 0100000a
	ldr      r0, [r0, #0x4b8]         ; 020168A8 b80490e5
	blx      r1                       ; 020168AC 31ff2fe1
.loc_020168B0:
	mov      sb, #0                   ; 020168B0 0090a0e3
	ldr      r2, [r7, #0x1c]          ; 020168B4 1c2097e5
	ldr      r0, [pc, #0x184]         ; 020168B8 84019fe5
	b        .loc_020168D0            ; 020168BC 030000ea
.loc_020168C0:
	add      r1, r2, sb               ; 020168C0 091082e0
	ldrb     r1, [r1, #0x4a8]         ; 020168C4 a814d1e5
	strb     r1, [r0, sb]             ; 020168C8 0910c0e7
	add      sb, sb, #1               ; 020168CC 019089e2
.loc_020168D0:
	cmp      sb, #8                   ; 020168D0 080059e3
	blt      .loc_020168C0            ; 020168D4 f9ffffba
	ldr      fp, [pc, #0x168]         ; 020168D8 68b19fe5
	mov      sl, #0                   ; 020168DC 00a0a0e3
	mov      r0, sl                   ; 020168E0 0a00a0e1
	mov      r1, fp                   ; 020168E4 0b10a0e1
	mov      r2, #0x58                ; 020168E8 5820a0e3
	bl       Memset_02007E90          ; 020168EC 67c5ffeb
	ldr      r1, [r7, #0x1c]          ; 020168F0 1c1097e5
	mov      r4, #0x16                ; 020168F4 1640a0e3
	add      r0, r1, #0x400           ; 020168F8 010b81e2
	add      r1, r1, #0x300           ; 020168FC 031c81e2
	ldrh     r2, [r0, #0xb0]          ; 02016900 b02bd0e1
	ldrh     r0, [r1, #0x5a]          ; 02016904 ba05d1e1
	mov      sb, sl                   ; 02016908 0a90a0e1
	mov      r8, #2                   ; 0201690C 0280a0e3
	eor      r0, r2, r0               ; 02016910 000022e0
	lsl      r6, r0, #0x10            ; 02016914 0068a0e1
	mov      r5, r4                   ; 02016918 0450a0e1
	b        .loc_02016974            ; 0201691C 140000ea
.loc_02016920:
	lsl      r0, r8, sb               ; 02016920 1809a0e1
	tst      r0, r6, lsr #16          ; 02016924 260810e1
	beq      .loc_02016970            ; 02016928 1000000a
	ldr      r0, [r7, #0x1c]          ; 0201692C 1c0097e5
	mla      r1, sl, r5, fp           ; 02016930 9ab521e0
	add      r0, r0, #0x5e            ; 02016934 5e0080e2
	add      r0, r0, #0x300           ; 02016938 030c80e2
	mla      r0, sb, r4, r0           ; 0201693C 990420e0
	mov      r2, #0x16                ; 02016940 1620a0e3
	bl       Memcpy_02007EA8          ; 02016944 57c5ffeb
	ldr      r1, [r7, #0x1c]          ; 02016948 1c1097e5
	lsl      r0, r8, sb               ; 0201694C 1809a0e1
	add      r1, r1, #0x400           ; 02016950 011b81e2
	add      sl, sl, #1               ; 02016954 01a08ae2
	ldrh     r2, [r1, #0xb0]          ; 02016958 b02bd1e1
	lsl      r0, r0, #0x10            ; 0201695C 0008a0e1
	cmp      sl, #4                   ; 02016960 04005ae3
	orr      r0, r2, r0, lsr #16      ; 02016964 200882e1
	strh     r0, [r1, #0xb0]          ; 02016968 b00bc1e1
	beq      .loc_0201697C            ; 0201696C 0200000a
.loc_02016970:
	add      sb, sb, #1               ; 02016970 019089e2
.loc_02016974:
	cmp      sb, #0xf                 ; 02016974 0f0059e3
	blt      .loc_02016920            ; 02016978 e8ffffba
.loc_0201697C:
	cmp      sl, #4                   ; 0201697C 04005ae3
	ldr      r4, [pc, #0xb4]          ; 02016980 b4409fe5
	bhs      .loc_020169A0            ; 02016984 0500002a
	mov      r0, #0x16                ; 02016988 1600a0e3
	mul      r1, sl, r0               ; 0201698C 9a0001e0
	ldr      r2, [pc, #0xb0]          ; 02016990 b0209fe5
	ldrb     r0, [r2, r1]             ; 02016994 0100d2e7
	bic      r0, r0, #0xf0            ; 02016998 f000c0e3
	strb     r0, [r2, r1]             ; 0201699C 0100c2e7
.loc_020169A0:
	ldr      r5, [pc, #0x98]          ; 020169A0 98509fe5
	mov      r1, #0                   ; 020169A4 0010a0e3
	strh     r1, [r5, #8]             ; 020169A8 b810c5e1
	ldr      r0, [pc, #0x98]          ; 020169AC 98009fe5
	mov      r1, #0x68                ; 020169B0 6810a0e3
	bl       Strlen_020161D0          ; 020169B4 05feffeb
	strh     r0, [r5, #8]             ; 020169B8 b800c5e1
	ldr      r1, [r4, #0x1c]          ; 020169BC 1c1094e5
	ldr      r3, [sp, #8]             ; 020169C0 08309de5
	add      r0, r1, #0x400           ; 020169C4 010b81e2
	add      r1, r1, #0x300           ; 020169C8 031c81e2
	ldrh     r2, [r0, #0xb0]          ; 020169CC b02bd0e1
	ldrh     r0, [r1, #0x5a]          ; 020169D0 ba05d1e1
	ldr      r1, [pc, #0x64]          ; 020169D4 64109fe5
	cmp      r2, r0                   ; 020169D8 000052e1
	moveq    r0, #1                   ; 020169DC 0100a003
	strbeq   r0, [r4, #0x24]          ; 020169E0 2400c405
	ldr      r0, [sp, #0x10]          ; 020169E4 10009de5
	orr      r2, r0, #3               ; 020169E8 032080e3
	ldr      r0, [sp, #0xc]           ; 020169EC 0c009de5
	and      r5, r2, #0xff            ; 020169F0 ff5002e2
	str      r0, [sp]                 ; 020169F4 00008de5
	mov      r0, #0                   ; 020169F8 0000a0e3
	mov      r2, #0x70                ; 020169FC 7020a0e3
	str      r5, [sp, #4]             ; 02016A00 04508de5
	bl       CacheMpu_02013E70        ; 02016A04 19f5ffeb
	ldr      r0, [r4, #0x10]          ; 02016A08 100094e5
	cmp      r0, #1                   ; 02016A0C 010050e3
	addne    sp, sp, #0x14            ; 02016A10 14d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02016A14 f08fbd18
	ldr      r1, [r4, #0x14]          ; 02016A18 141094e5
	cmp      r1, #0                   ; 02016A1C 000051e3
	addeq    sp, sp, #0x14            ; 02016A20 14d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02016A24 f08fbd08
	ldr      r0, [r4, #0x1c]          ; 02016A28 1c0094e5
	ldr      r0, [r0, #0x4b8]         ; 02016A2C b80490e5
	blx      r1                       ; 02016A30 31ff2fe1
	add      sp, sp, #0x14            ; 02016A34 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02016A38 f08fbde8
	.word    0x0215F908          ; 02016A3C
	.word    0x0215F940          ; 02016A40
	.word    0x0215F9A8          ; 02016A44
	.word    0x0215F950          ; 02016A48
	.word    0x0215F948          ; 02016A4C


Sub_02016A50::
; Leaf function (calls nothing)
; arm at 0x02016A50, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldrh     r1, [r0, #0x40]          ; 02016A50 b014d0e1
	cmp      r1, #1                   ; 02016A54 010051e3
	bne      .loc_02016A68            ; 02016A58 0200001a
	ldrb     r0, [r0, #0x4b]          ; 02016A5C 4b00d0e5
	tst      r0, #2                   ; 02016A60 020010e3
	bne      .loc_02016A70            ; 02016A64 0100001a
.loc_02016A68:
	mov      r0, #0                   ; 02016A68 0000a0e3
	bx       lr                       ; 02016A6C 1eff2fe1
.loc_02016A70:
	mov      r0, #1                   ; 02016A70 0100a0e3
	bx       lr                       ; 02016A74 1eff2fe1


Sub_02016A78::
; Contains a loop
; arm at 0x02016A78, 0x68 bytes
; calls: CacheMpu_020120A0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02016A78 10402de9
	mov      r4, r0                   ; 02016A7C 0040a0e1
	bl       CacheMpu_020120A0        ; 02016A80 86edffeb
	cmp      r0, #0                   ; 02016A84 000050e3
	moveq    r0, #0                   ; 02016A88 0000a003
	popeq    {r4, pc}                 ; 02016A8C 1080bd08
	ldrh     ip, [r4, #6]             ; 02016A90 b6c0d4e1
	mov      r3, #0                   ; 02016A94 0030a0e3
	mov      r2, #1                   ; 02016A98 0120a0e3
	mov      lr, ip                   ; 02016A9C 0ce0a0e1
.loc_02016AA0:
	tst      r0, lr                   ; 02016AA0 0e0010e1
	cmpne    ip, lr                   ; 02016AA4 0e005c11
	strhne   lr, [r4, #6]             ; 02016AA8 b6e0c411
	bne      .loc_02016AD8            ; 02016AAC 0900001a
	add      r1, r3, #1               ; 02016AB0 011083e2
	lsl      r1, r1, #0x10            ; 02016AB4 0118a0e1
	cmp      lr, #0                   ; 02016AB8 00005ee3
	lsr      r3, r1, #0x10            ; 02016ABC 2138a0e1
	moveq    r1, r2                   ; 02016AC0 0210a001
	lslne    r1, lr, #1               ; 02016AC4 8e10a011
	lsl      r1, r1, #0x10            ; 02016AC8 0118a0e1
	cmp      r3, #0x10                ; 02016ACC 100053e3
	lsr      lr, r1, #0x10            ; 02016AD0 21e8a0e1
	blo      .loc_02016AA0            ; 02016AD4 f1ffff3a
.loc_02016AD8:
	mov      r0, #1                   ; 02016AD8 0100a0e3
	pop      {r4, pc}                 ; 02016ADC 1080bde8


Sub_02016AE0::
; Leaf function (calls nothing)
; arm at 0x02016AE0, 0x60 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x54]          ; 02016AE0 54109fe5
	mov      r0, #0                   ; 02016AE4 0000a0e3
	ldr      ip, [r1, #0xc]           ; 02016AE8 0cc091e5
	mov      r3, r0                   ; 02016AEC 0030a0e1
	add      r1, ip, #0x500           ; 02016AF0 051c8ce2
	ldrh     r1, [r1, #0x28]          ; 02016AF4 b812d1e1
	mov      r2, r0                   ; 02016AF8 0020a0e1
	cmp      r1, #1                   ; 02016AFC 010051e3
	ldrbeq   r1, [ip, #0x50c]         ; 02016B00 0c15dc05
	cmpeq    r1, #0                   ; 02016B04 00005103
	moveq    r3, #1                   ; 02016B08 0130a003
	cmp      r3, #0                   ; 02016B0C 000053e3
	beq      .loc_02016B24            ; 02016B10 0300000a
	add      r1, ip, #0x500           ; 02016B14 051c8ce2
	ldrh     r1, [r1, #0x26]          ; 02016B18 b612d1e1
	cmp      r1, #0                   ; 02016B1C 000051e3
	moveq    r2, #1                   ; 02016B20 0120a003
.loc_02016B24:
	cmp      r2, #0                   ; 02016B24 000052e3
	addne    r1, ip, #0x500           ; 02016B28 051c8c12
	ldrhne   r1, [r1, #0x2a]          ; 02016B2C ba12d111
	cmpne    r1, #0                   ; 02016B30 00005113
	movne    r0, #1                   ; 02016B34 0100a013
	bx       lr                       ; 02016B38 1eff2fe1
	.word    0x0215F9B0          ; 02016B3C


CacheMpu_02016B40::
; General logic (not yet identified)
; arm at 0x02016B40, 0x5C bytes, class: cache_mpu
; calls: Sub_02011D08, Sub_0201884C, CacheMpu_02013F88
; called from 2 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02016B40 18402de9
	sub      sp, sp, #4               ; 02016B44 04d04de2
	; func pointer
	ldr      r4, [pc, #0x44]          ; 02016B48 44409fe5
	mov      r0, r4                   ; 02016B4C 0400a0e1
	bl       Sub_02011D08             ; 02016B50 6cecffeb
	mov      r1, r0                   ; 02016B54 0010a0e1
	mov      r0, #0x80                ; 02016B58 8000a0e3
	bl       Sub_0201884C             ; 02016B5C 3a0700eb
	; ptr 0x021461A4
	ldr      r3, [pc, #0x30]          ; 02016B60 30309fe5
	mov      r0, r4                   ; 02016B64 0400a0e1
	ldrh     r1, [r3]                 ; 02016B68 b010d3e1
	str      r1, [sp]                 ; 02016B6C 00108de5
	ldrh     r1, [r3, #4]             ; 02016B70 b410d3e1
	ldrh     r2, [r3, #2]             ; 02016B74 b220d3e1
	ldrh     r3, [r3, #6]             ; 02016B78 b630d3e1
	bl       CacheMpu_02013F88        ; 02016B7C 01f5ffeb
	mov      r1, r0                   ; 02016B80 0010a0e1
	mov      r0, #0x1d                ; 02016B84 1d00a0e3
	bl       Sub_0201884C             ; 02016B88 2f0700eb
	add      sp, sp, #4               ; 02016B8C 04d08de2
	pop      {r3, r4, pc}             ; 02016B90 1880bde8
	; func pointer -> Sub_02016BE0
	.word    0x02016BE0          ; 02016B94
	.word    0x021461A4          ; 02016B98


Sub_02016B9C::
; Leaf function (calls nothing)
; arm at 0x02016B9C, 0x44 bytes
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 02016B9C 08402de9
	ldr      r2, [pc, #0x34]          ; 02016BA0 34209fe5
	mov      ip, #0                   ; 02016BA4 00c0a0e3
	ldr      r3, [r2, #0xc]           ; 02016BA8 0c3092e5
	mov      r1, r0                   ; 02016BAC 0010a0e1
	strb     ip, [r3, #0x50d]         ; 02016BB0 0dc5c3e5
	ldr      r0, [r2, #0x10]          ; 02016BB4 100092e5
	add      r0, r0, #0x1300          ; 02016BB8 130c80e2
	strh     ip, [r0, #0x16]          ; 02016BBC b6c1c0e1
	ldr      r0, [r2, #0xc]           ; 02016BC0 0c0092e5
	ldr      r2, [r0, #0x51c]         ; 02016BC4 1c2590e5
	cmp      r2, #0                   ; 02016BC8 000052e3
	popeq    {r3, pc}                 ; 02016BCC 0880bd08
	mov      r0, #0x11                ; 02016BD0 1100a0e3
	blx      r2                       ; 02016BD4 32ff2fe1
	pop      {r3, pc}                 ; 02016BD8 0880bde8
	.word    0x0215F9B0          ; 02016BDC


Sub_02016BE0::
; Contains a loop
; arm at 0x02016BE0, 0x7D4 bytes
; calls: CacheMpu_02016B40, Sub_0201268C, Sub_0201884C, CacheMpu_02013F34, Sub_020127B8, Sub_02016B9C, Sub_02012D44, Sub_02016AE0 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02016BE0 f8412de9
	sub      sp, sp, #0x1c            ; 02016BE4 1cd04de2
	mov      r8, r0                   ; 02016BE8 0080a0e1
	ldrh     r1, [r8]                 ; 02016BEC b010d8e1
	mov      r5, #1                   ; 02016BF0 0150a0e3
	mov      r6, #0                   ; 02016BF4 0060a0e3
	cmp      r1, #0x19                ; 02016BF8 190051e3
	ldr      r4, [pc, #0x7a0]         ; 02016BFC a0479fe5
	bgt      .loc_02016C58            ; 02016C00 140000ca
	cmp      r1, #0x19                ; 02016C04 190051e3
	bge      .loc_02016D24            ; 02016C08 450000aa
	cmp      r1, #0xf                 ; 02016C0C 0f0051e3
	addls    pc, pc, r1, lsl #2       ; 02016C10 01f18f90
	b        .loc_02017388            ; 02016C14 db0100ea
.loc_02016C18:
	b        .loc_02016C74            ; 02016C18 150000ea
.loc_02016C1C:
	b        .loc_02017180            ; 02016C1C 570100ea
.loc_02016C20:
	b        .loc_02017260            ; 02016C20 8e0100ea
.loc_02016C24:
	b        .loc_02017388            ; 02016C24 d70100ea
.loc_02016C28:
	b        .loc_02017388            ; 02016C28 d60100ea
.loc_02016C2C:
	b        .loc_02017388            ; 02016C2C d50100ea
.loc_02016C30:
	b        .loc_02017388            ; 02016C30 d40100ea
.loc_02016C34:
	b        .loc_02016CF0            ; 02016C34 2d0000ea
.loc_02016C38:
	b        .loc_02016DB8            ; 02016C38 5e0000ea
.loc_02016C3C:
	b        .loc_02017388            ; 02016C3C d10100ea
.loc_02016C40:
	b        .loc_02017388            ; 02016C40 d00100ea
.loc_02016C44:
	b        .loc_02017388            ; 02016C44 cf0100ea
.loc_02016C48:
	b        .loc_02017388            ; 02016C48 ce0100ea
.loc_02016C4C:
	b        .loc_020172A0            ; 02016C4C 930100ea
.loc_02016C50:
	b        .loc_02016FDC            ; 02016C50 e10000ea
.loc_02016C54:
	b        .loc_02017074            ; 02016C54 060100ea
.loc_02016C58:
	cmp      r1, #0x1d                ; 02016C58 1d0051e3
	bgt      .loc_02016C68            ; 02016C5C 010000ca
	beq      .loc_02016CA8            ; 02016C60 1000000a
	b        .loc_02017388            ; 02016C64 c70100ea
.loc_02016C68:
	cmp      r1, #0x80                ; 02016C68 800051e3
	beq      .loc_020172D8            ; 02016C6C 9901000a
	b        .loc_02017388            ; 02016C70 c40100ea
.loc_02016C74:
	ldrh     r0, [r8, #2]             ; 02016C74 b200d8e1
	cmp      r0, #0                   ; 02016C78 000050e3
	beq      .loc_02016C9C            ; 02016C7C 0600000a
	ldr      r0, [r4, #0xc]           ; 02016C80 0c0094e5
	mov      r1, r8                   ; 02016C84 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02016C88 1c2590e5
	mov      r0, #0x100               ; 02016C8C 010ca0e3
	blx      r2                       ; 02016C90 32ff2fe1
	add      sp, sp, #0x1c            ; 02016C94 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016C98 f881bde8
.loc_02016C9C:
	bl       CacheMpu_02016B40        ; 02016C9C a7ffffeb
	add      sp, sp, #0x1c            ; 02016CA0 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016CA4 f881bde8
.loc_02016CA8:
	ldrh     r0, [r8, #2]             ; 02016CA8 b200d8e1
	cmp      r0, #0                   ; 02016CAC 000050e3
	beq      .loc_02016CD0            ; 02016CB0 0600000a
	ldr      r0, [r4, #0xc]           ; 02016CB4 0c0094e5
	mov      r1, r8                   ; 02016CB8 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02016CBC 1c2590e5
	mov      r0, #0x100               ; 02016CC0 010ca0e3
	blx      r2                       ; 02016CC4 32ff2fe1
	add      sp, sp, #0x1c            ; 02016CC8 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016CCC f881bde8
.loc_02016CD0:
	ldr      r1, [r4, #0xc]           ; 02016CD0 0c1094e5
	; func pointer
	ldr      r0, [pc, #0x6cc]         ; 02016CD4 cc069fe5
	bl       Sub_0201268C             ; 02016CD8 6beeffeb
	mov      r1, r0                   ; 02016CDC 0010a0e1
	mov      r0, #7                   ; 02016CE0 0700a0e3
	bl       Sub_0201884C             ; 02016CE4 d80600eb
	add      sp, sp, #0x1c            ; 02016CE8 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016CEC f881bde8
.loc_02016CF0:
	ldr      r0, [r4, #0xc]           ; 02016CF0 0c0094e5
	mov      r1, r8                   ; 02016CF4 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02016CF8 1c2590e5
	mov      r0, #0x15                ; 02016CFC 1500a0e3
	blx      r2                       ; 02016D00 32ff2fe1
	; func pointer
	ldr      r0, [pc, #0x69c]         ; 02016D04 9c069fe5
	mov      r1, r5                   ; 02016D08 0510a0e1
	bl       CacheMpu_02013F34        ; 02016D0C 88f4ffeb
	mov      r1, r0                   ; 02016D10 0010a0e1
	mov      r0, #0x19                ; 02016D14 1900a0e3
	bl       Sub_0201884C             ; 02016D18 cb0600eb
	add      sp, sp, #0x1c            ; 02016D1C 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016D20 f881bde8
.loc_02016D24:
	ldr      r3, [r4, #0xc]           ; 02016D24 0c3094e5
	add      r1, r3, #0x500           ; 02016D28 051c83e2
	ldrh     r2, [r1, #0x26]          ; 02016D2C b622d1e1
	cmp      r2, #0                   ; 02016D30 000052e3
	bne      .loc_02016D80            ; 02016D34 1100001a
	ldrh     r0, [r8, #2]             ; 02016D38 b200d8e1
	cmp      r0, #0                   ; 02016D3C 000050e3
	beq      .loc_02016D5C            ; 02016D40 0500000a
	ldr      r2, [r3, #0x51c]         ; 02016D44 1c2593e5
	mov      r1, r8                   ; 02016D48 0810a0e1
	mov      r0, #0x100               ; 02016D4C 010ca0e3
	blx      r2                       ; 02016D50 32ff2fe1
	add      sp, sp, #0x1c            ; 02016D54 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016D58 f881bde8
.loc_02016D5C:
	; ptr 0x021461A4
	ldr      r1, [pc, #0x648]         ; 02016D5C 48169fe5
	; func pointer
	ldr      r0, [pc, #0x640]         ; 02016D60 40069fe5
	ldr      r1, [r1, #8]             ; 02016D64 081091e5
	bl       Sub_020127B8             ; 02016D68 92eeffeb
	mov      r1, r0                   ; 02016D6C 0010a0e1
	mov      r0, #8                   ; 02016D70 0800a0e3
	bl       Sub_0201884C             ; 02016D74 b40600eb
	add      sp, sp, #0x1c            ; 02016D78 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016D7C f881bde8
.loc_02016D80:
	ldrh     r2, [r8, #2]             ; 02016D80 b220d8e1
	cmp      r2, #0                   ; 02016D84 000052e3
	beq      .loc_02016DAC            ; 02016D88 0700000a
	strh     r6, [r1, #0x26]          ; 02016D8C b662c1e1
	ldr      r0, [r4, #0xc]           ; 02016D90 0c0094e5
	mov      r1, r8                   ; 02016D94 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02016D98 1c2590e5
	mov      r0, #0x100               ; 02016D9C 010ca0e3
	blx      r2                       ; 02016DA0 32ff2fe1
	add      sp, sp, #0x1c            ; 02016DA4 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016DA8 f881bde8
.loc_02016DAC:
	bl       Sub_02016B9C             ; 02016DAC 7affffeb
	add      sp, sp, #0x1c            ; 02016DB0 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016DB4 f881bde8
.loc_02016DB8:
	ldrh     r0, [r8, #2]             ; 02016DB8 b200d8e1
	cmp      r0, #0                   ; 02016DBC 000050e3
	beq      .loc_02016DE0            ; 02016DC0 0600000a
	ldr      r0, [r4, #0xc]           ; 02016DC4 0c0094e5
	mov      r1, r8                   ; 02016DC8 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02016DCC 1c2590e5
	mov      r0, #0x100               ; 02016DD0 010ca0e3
	blx      r2                       ; 02016DD4 32ff2fe1
	add      sp, sp, #0x1c            ; 02016DD8 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016DDC f881bde8
.loc_02016DE0:
	ldrh     r0, [r8, #8]             ; 02016DE0 b800d8e1
	cmp      r0, #7                   ; 02016DE4 070050e3
	bgt      .loc_02016E10            ; 02016DE8 080000ca
	bge      .loc_02016E50            ; 02016DEC 170000aa
	cmp      r0, #2                   ; 02016DF0 020050e3
	bgt      .loc_02016FC0            ; 02016DF4 710000ca
	cmp      r0, #0                   ; 02016DF8 000050e3
	blt      .loc_02016FC0            ; 02016DFC 6f0000ba
	beq      .loc_02016E30            ; 02016E00 0a00000a
	cmp      r0, #2                   ; 02016E04 020050e3
	beq      .loc_02016F90            ; 02016E08 6000000a
	b        .loc_02016FC0            ; 02016E0C 6b0000ea
.loc_02016E10:
	cmp      r0, #9                   ; 02016E10 090050e3
	bgt      .loc_02016E20            ; 02016E14 010000ca
	beq      .loc_02016F54            ; 02016E18 4d00000a
	b        .loc_02016FC0            ; 02016E1C 670000ea
.loc_02016E20:
	cmp      r0, #0x1a                ; 02016E20 1a0050e3
	addeq    sp, sp, #0x1c            ; 02016E24 1cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02016E28 f881bd08
	b        .loc_02016FC0            ; 02016E2C 630000ea
.loc_02016E30:
	ldr      r0, [r4, #0xc]           ; 02016E30 0c0094e5
	add      sp, sp, #0x1c            ; 02016E34 1cd08de2
	add      r0, r0, #0x500           ; 02016E38 050c80e2
	strh     r6, [r0, #0x2a]          ; 02016E3C ba62c0e1
	ldr      r0, [r4, #0xc]           ; 02016E40 0c0094e5
	add      r0, r0, #0x500           ; 02016E44 050c80e2
	strh     r6, [r0, #0x28]          ; 02016E48 b862c0e1
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016E4C f881bde8
.loc_02016E50:
	ldr      r0, [r4, #0xc]           ; 02016E50 0c0094e5
	add      r2, r0, #0x500           ; 02016E54 052c80e2
	ldrh     r0, [r2, #0x26]          ; 02016E58 b602d2e1
	cmp      r0, #1                   ; 02016E5C 010050e3
	addeq    sp, sp, #0x1c            ; 02016E60 1cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02016E64 f881bd08
	ldrh     r0, [r8, #0x10]          ; 02016E68 b001d8e1
	mov      r7, r5                   ; 02016E6C 0570a0e1
	ldrh     r3, [r2, #0x2a]          ; 02016E70 ba32d2e1
	lsl      r0, r7, r0               ; 02016E74 1700a0e1
	lsl      r1, r0, #0x10            ; 02016E78 0018a0e1
	orr      r1, r3, r1, lsr #16      ; 02016E7C 211883e1
	strh     r1, [r2, #0x2a]          ; 02016E80 ba12c2e1
	ldr      r2, [r4, #0xc]           ; 02016E84 0c2094e5
	mov      r0, r6                   ; 02016E88 0600a0e1
	ldr      r2, [r2, #0x51c]         ; 02016E8C 1c2592e5
	mov      r1, r8                   ; 02016E90 0810a0e1
	blx      r2                       ; 02016E94 32ff2fe1
	ldr      r0, [r4, #0xc]           ; 02016E98 0c0094e5
	add      r0, r0, #0x500           ; 02016E9C 050c80e2
	ldrh     r0, [r0, #0x28]          ; 02016EA0 b802d0e1
	cmp      r0, #0                   ; 02016EA4 000050e3
	ldreq    r0, [r4, #0x10]          ; 02016EA8 10009405
	addeq    r0, r0, #0x1000          ; 02016EAC 010a8002
	ldreq    r1, [r0, #0x31c]         ; 02016EB0 1c139005
	cmpeq    r1, #0                   ; 02016EB4 00005103
	bne      .loc_02016F28            ; 02016EB8 1a00001a
	str      r7, [r0, #0x31c]         ; 02016EBC 1c7380e5
	ldr      r0, [r4, #0xc]           ; 02016EC0 0c0094e5
	ldr      r3, [r4, #0xc]           ; 02016EC4 0c3094e5
	add      r0, r0, #0x500           ; 02016EC8 050c80e2
	ldrh     r0, [r0, #0x2c]          ; 02016ECC bc02d0e1
	add      r1, r3, #0x500           ; 02016ED0 051c83e2
	ldrh     r2, [r1, #0x18]          ; 02016ED4 b821d1e1
	cmp      r0, #0                   ; 02016ED8 000050e3
	movne    r7, r6                   ; 02016EDC 0670a011
	lsl      r0, r7, #0x10            ; 02016EE0 0708a0e1
	lsr      r0, r0, #0x10            ; 02016EE4 2008a0e1
	str      r2, [sp]                 ; 02016EE8 00208de5
	stmib    sp, {r0, r6}             ; 02016EEC 41008de9
	str      r6, [sp, #0xc]           ; 02016EF0 0c608de5
	str      r6, [sp, #0x10]          ; 02016EF4 10608de5
	str      r5, [sp, #0x14]          ; 02016EF8 14508de5
	str      r5, [sp, #0x18]          ; 02016EFC 18508de5
	ldrh     r2, [r1, #0x1a]          ; 02016F00 ba21d1e1
	ldr      r1, [r3, #0x504]         ; 02016F04 041593e5
	; func pointer
	ldr      r0, [pc, #0x498]         ; 02016F08 98049fe5
	add      r3, r3, #0x40            ; 02016F0C 403083e2
	bl       Sub_02012D44             ; 02016F10 8befffeb
	mov      r1, r0                   ; 02016F14 0010a0e1
	mov      r0, #0xe                 ; 02016F18 0e00a0e3
	bl       Sub_0201884C             ; 02016F1C 4a0600eb
	add      sp, sp, #0x1c            ; 02016F20 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016F24 f881bde8
.loc_02016F28:
	bl       Sub_02016AE0             ; 02016F28 ecfeffeb
	cmp      r0, #0                   ; 02016F2C 000050e3
	addeq    sp, sp, #0x1c            ; 02016F30 1cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02016F34 f881bd08
	ldr      r1, [r4, #0xc]           ; 02016F38 0c1094e5
	mov      r0, #0x19                ; 02016F3C 1900a0e3
	ldr      r2, [r1, #0x51c]         ; 02016F40 1c2591e5
	mov      r1, #0                   ; 02016F44 0010a0e3
	blx      r2                       ; 02016F48 32ff2fe1
	add      sp, sp, #0x1c            ; 02016F4C 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016F50 f881bde8
.loc_02016F54:
	ldr      r0, [r4, #0xc]           ; 02016F54 0c0094e5
	ldrh     r1, [r8, #0x10]          ; 02016F58 b011d8e1
	add      r3, r0, #0x500           ; 02016F5C 053c80e2
	mov      r0, r5                   ; 02016F60 0500a0e1
	mvn      r1, r0, lsl r1           ; 02016F64 1011e0e1
	lsl      r2, r1, #0x10            ; 02016F68 0128a0e1
	ldrh     r5, [r3, #0x2a]          ; 02016F6C ba52d3e1
	mov      r1, r8                   ; 02016F70 0810a0e1
	and      r2, r5, r2, lsr #16      ; 02016F74 222805e0
	strh     r2, [r3, #0x2a]          ; 02016F78 ba22c3e1
	ldr      r2, [r4, #0xc]           ; 02016F7C 0c2094e5
	ldr      r2, [r2, #0x51c]         ; 02016F80 1c2592e5
	blx      r2                       ; 02016F84 32ff2fe1
	add      sp, sp, #0x1c            ; 02016F88 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016F8C f881bde8
.loc_02016F90:
	ldr      r1, [r4, #0xc]           ; 02016F90 0c1094e5
	add      r0, r1, #0x500           ; 02016F94 050c81e2
	ldrh     r0, [r0, #0x26]          ; 02016F98 b602d0e1
	cmp      r0, #1                   ; 02016F9C 010050e3
	addeq    sp, sp, #0x1c            ; 02016FA0 1cd08d02
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02016FA4 f881bd08
	ldr      r2, [r1, #0x51c]         ; 02016FA8 1c2591e5
	mov      r1, r8                   ; 02016FAC 0810a0e1
	mov      r0, #0x1c                ; 02016FB0 1c00a0e3
	blx      r2                       ; 02016FB4 32ff2fe1
	add      sp, sp, #0x1c            ; 02016FB8 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016FBC f881bde8
.loc_02016FC0:
	ldr      r0, [r4, #0xc]           ; 02016FC0 0c0094e5
	mov      r1, r8                   ; 02016FC4 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02016FC8 1c2590e5
	mov      r0, #0x100               ; 02016FCC 010ca0e3
	blx      r2                       ; 02016FD0 32ff2fe1
	add      sp, sp, #0x1c            ; 02016FD4 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02016FD8 f881bde8
.loc_02016FDC:
	ldr      r0, [r4, #0x10]          ; 02016FDC 100094e5
	mov      r1, r6                   ; 02016FE0 0610a0e1
	add      r0, r0, #0x1000          ; 02016FE4 010a80e2
	str      r1, [r0, #0x31c]         ; 02016FE8 1c1380e5
	ldrh     r0, [r8, #4]             ; 02016FEC b400d8e1
	cmp      r0, #0xa                 ; 02016FF0 0a0050e3
	beq      .loc_02017004            ; 02016FF4 0200000a
	cmp      r0, #0xb                 ; 02016FF8 0b0050e3
	beq      .loc_0201703C            ; 02016FFC 0e00000a
	b        .loc_02017058            ; 02017000 140000ea
.loc_02017004:
	ldr      r0, [r4, #0xc]           ; 02017004 0c0094e5
	add      r0, r0, #0x500           ; 02017008 050c80e2
	strh     r5, [r0, #0x28]          ; 0201700C b852c0e1
	ldr      r2, [r4, #0xc]           ; 02017010 0c2094e5
	add      r0, r2, #0x500           ; 02017014 050c82e2
	ldrh     r0, [r0, #0x26]          ; 02017018 b602d0e1
	cmp      r0, #0                   ; 0201701C 000050e3
	addne    sp, sp, #0x1c            ; 02017020 1cd08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02017024 f881bd18
	ldr      r2, [r2, #0x51c]         ; 02017028 1c2592e5
	mov      r0, #0x19                ; 0201702C 1900a0e3
	blx      r2                       ; 02017030 32ff2fe1
	add      sp, sp, #0x1c            ; 02017034 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02017038 f881bde8
.loc_0201703C:
	ldr      r0, [r4, #0xc]           ; 0201703C 0c0094e5
	ldr      r1, [r8, #8]             ; 02017040 081098e5
	ldr      r2, [r0, #0x51c]         ; 02017044 1c2590e5
	mov      r0, #3                   ; 02017048 0300a0e3
	blx      r2                       ; 0201704C 32ff2fe1
	add      sp, sp, #0x1c            ; 02017050 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02017054 f881bde8
.loc_02017058:
	ldr      r0, [r4, #0xc]           ; 02017058 0c0094e5
	mov      r1, r8                   ; 0201705C 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02017060 1c2590e5
	mov      r0, #0x100               ; 02017064 010ca0e3
	blx      r2                       ; 02017068 32ff2fe1
	add      sp, sp, #0x1c            ; 0201706C 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02017070 f881bde8
.loc_02017074:
	ldr      r3, [r4, #0x10]          ; 02017074 103094e5
	add      r0, r3, #0x7000          ; 02017078 070a83e2
	ldr      r0, [r0, #0x4c8]         ; 0201707C c80490e5
	cmp      r0, #0                   ; 02017080 000050e3
	beq      .loc_020170CC            ; 02017084 1000000a
	mov      r2, r6                   ; 02017088 0620a0e1
	mov      r1, r2                   ; 0201708C 0210a0e1
.loc_02017090:
	add      r0, r3, r1, lsl #2       ; 02017090 010183e0
	add      r0, r0, #0x1000          ; 02017094 010a80e2
	ldr      r0, [r0, #0x4e8]         ; 02017098 e80490e5
	cmp      r0, #0                   ; 0201709C 000050e3
	beq      .loc_020170B0            ; 020170A0 0200000a
	add      r2, r2, #1               ; 020170A4 012082e2
	cmp      r2, #2                   ; 020170A8 020052e3
	bhs      .loc_020170BC            ; 020170AC 0200002a
.loc_020170B0:
	add      r1, r1, #1               ; 020170B0 011081e2
	cmp      r1, #0xf                 ; 020170B4 0f0051e3
	blo      .loc_02017090            ; 020170B8 f4ffff3a
.loc_020170BC:
	cmp      r2, #1                   ; 020170BC 010052e3
	bne      .loc_020170CC            ; 020170C0 0100001a
	ldr      r0, [pc, #0x2e4]         ; 020170C4 e4029fe5
	bl       Sub_02007370             ; 020170C8 a8c0ffeb
.loc_020170CC:
	ldr      r0, [r4, #0xc]           ; 020170CC 0c0094e5
	strb     r6, [r0, #0x50c]         ; 020170D0 0c65c0e5
	ldrh     r0, [r8, #2]             ; 020170D4 b200d8e1
	cmp      r0, #0                   ; 020170D8 000050e3
	bne      .loc_02017124            ; 020170DC 1000001a
	ldr      r0, [r4, #0xc]           ; 020170E0 0c0094e5
	mov      r1, r8                   ; 020170E4 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 020170E8 1c2590e5
	mov      r0, #2                   ; 020170EC 0200a0e3
	blx      r2                       ; 020170F0 32ff2fe1
	ldr      r1, [r4, #0xc]           ; 020170F4 0c1094e5
	add      r0, r1, #0x500           ; 020170F8 050c81e2
	ldrh     r0, [r0, #0x26]          ; 020170FC b602d0e1
	cmp      r0, #0                   ; 02017100 000050e3
	addne    sp, sp, #0x1c            ; 02017104 1cd08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02017108 f881bd18
	ldr      r2, [r1, #0x51c]         ; 0201710C 1c2591e5
	mov      r1, r6                   ; 02017110 0610a0e1
	mov      r0, #0x19                ; 02017114 1900a0e3
	blx      r2                       ; 02017118 32ff2fe1
	add      sp, sp, #0x1c            ; 0201711C 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02017120 f881bde8
.loc_02017124:
	cmp      r0, #0xa                 ; 02017124 0a0050e3
	ldr      r0, [r4, #0xc]           ; 02017128 0c0094e5
	mov      r1, r8                   ; 0201712C 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02017130 1c2590e5
	bne      .loc_02017148            ; 02017134 0300001a
	mov      r0, #0x2a                ; 02017138 2a00a0e3
	blx      r2                       ; 0201713C 32ff2fe1
	add      sp, sp, #0x1c            ; 02017140 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02017144 f881bde8
.loc_02017148:
	mov      r0, #0x13                ; 02017148 1300a0e3
	blx      r2                       ; 0201714C 32ff2fe1
	ldr      r1, [r4, #0xc]           ; 02017150 0c1094e5
	add      r0, r1, #0x500           ; 02017154 050c81e2
	ldrh     r0, [r0, #0x26]          ; 02017158 b602d0e1
	cmp      r0, #0                   ; 0201715C 000050e3
	addne    sp, sp, #0x1c            ; 02017160 1cd08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02017164 f881bd18
	ldr      r2, [r1, #0x51c]         ; 02017168 1c2591e5
	mov      r1, r6                   ; 0201716C 0610a0e1
	mov      r0, #0x19                ; 02017170 1900a0e3
	blx      r2                       ; 02017174 32ff2fe1
	add      sp, sp, #0x1c            ; 02017178 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0201717C f881bde8
.loc_02017180:
	ldr      r0, [r4, #0x10]          ; 02017180 100094e5
	add      r0, r0, #0x1000          ; 02017184 010a80e2
	ldr      r0, [r0, #0x320]         ; 02017188 200390e5
	cmp      r0, #0                   ; 0201718C 000050e3
	bne      .loc_020171F4            ; 02017190 1700001a
	ldrh     r0, [r8, #2]             ; 02017194 b200d8e1
	cmp      r0, #0                   ; 02017198 000050e3
	ldr      r0, [r4, #0xc]           ; 0201719C 0c0094e5
	add      r0, r0, #0x500           ; 020171A0 050c80e2
	beq      .loc_020171C8            ; 020171A4 0700000a
	strh     r6, [r0, #0x26]          ; 020171A8 b662c0e1
	ldr      r0, [r4, #0xc]           ; 020171AC 0c0094e5
	mov      r1, r8                   ; 020171B0 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 020171B4 1c2590e5
	mov      r0, #0x100               ; 020171B8 010ca0e3
	blx      r2                       ; 020171BC 32ff2fe1
	add      sp, sp, #0x1c            ; 020171C0 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020171C4 f881bde8
.loc_020171C8:
	strh     r6, [r0, #0x2a]          ; 020171C8 ba62c0e1
	ldr      r1, [r4, #0xc]           ; 020171CC 0c1094e5
	; func pointer
	ldr      r0, [pc, #0x1d0]         ; 020171D0 d0019fe5
	add      r1, r1, #0x500           ; 020171D4 051c81e2
	strh     r6, [r1, #0x28]          ; 020171D8 b862c1e1
	bl       Sub_02012648             ; 020171DC 19edffeb
	mov      r1, r0                   ; 020171E0 0010a0e1
	mov      r0, #2                   ; 020171E4 0200a0e3
	bl       Sub_0201884C             ; 020171E8 970500eb
	add      sp, sp, #0x1c            ; 020171EC 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020171F0 f881bde8
.loc_020171F4:
	mov      r1, r6                   ; 020171F4 0610a0e1
	mov      r2, r6                   ; 020171F8 0620a0e1
	mov      r0, r5                   ; 020171FC 0500a0e1
	bl       Sub_02011D4C             ; 02017200 d1eaffeb
	mov      r0, r6                   ; 02017204 0600a0e1
	bl       Sub_02011D08             ; 02017208 beeaffeb
	ldrh     r0, [r8, #2]             ; 0201720C b200d8e1
	cmp      r0, #0                   ; 02017210 000050e3
	beq      .loc_02017240            ; 02017214 0900000a
	ldr      r0, [r4, #0xc]           ; 02017218 0c0094e5
	mov      r1, r8                   ; 0201721C 0810a0e1
	add      r0, r0, #0x500           ; 02017220 050c80e2
	strh     r6, [r0, #0x26]          ; 02017224 b662c0e1
	ldr      r2, [r4, #0xc]           ; 02017228 0c2094e5
	mov      r0, #0x100               ; 0201722C 010ca0e3
	ldr      r2, [r2, #0x51c]         ; 02017230 1c2592e5
	blx      r2                       ; 02017234 32ff2fe1
	add      sp, sp, #0x1c            ; 02017238 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0201723C f881bde8
.loc_02017240:
	; func pointer
	ldr      r0, [pc, #0x160]         ; 02017240 60019fe5
	mov      r1, r6                   ; 02017244 0610a0e1
	bl       CacheMpu_02013F34        ; 02017248 39f3ffeb
	mov      r1, r0                   ; 0201724C 0010a0e1
	mov      r0, #0x19                ; 02017250 1900a0e3
	bl       Sub_0201884C             ; 02017254 7c0500eb
	add      sp, sp, #0x1c            ; 02017258 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0201725C f881bde8
.loc_02017260:
	ldrh     r1, [r8, #2]             ; 02017260 b210d8e1
	cmp      r1, #0                   ; 02017264 000051e3
	beq      .loc_02017294            ; 02017268 0900000a
	ldr      r0, [r4, #0xc]           ; 0201726C 0c0094e5
	mov      r1, r8                   ; 02017270 0810a0e1
	add      r0, r0, #0x500           ; 02017274 050c80e2
	strh     r6, [r0, #0x26]          ; 02017278 b662c0e1
	ldr      r0, [r4, #0xc]           ; 0201727C 0c0094e5
	ldr      r2, [r0, #0x51c]         ; 02017280 1c2590e5
	mov      r0, #0x100               ; 02017284 010ca0e3
	blx      r2                       ; 02017288 32ff2fe1
	add      sp, sp, #0x1c            ; 0201728C 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02017290 f881bde8
.loc_02017294:
	bl       Sub_02016B9C             ; 02017294 40feffeb
	add      sp, sp, #0x1c            ; 02017298 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0201729C f881bde8
.loc_020172A0:
	ldrh     r0, [r8, #2]             ; 020172A0 b200d8e1
	cmp      r0, #0                   ; 020172A4 000050e3
	addne    sp, sp, #0x1c            ; 020172A8 1cd08d12
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 020172AC f881bd18
	ldr      r1, [r4, #0xc]           ; 020172B0 0c1094e5
	ldrh     r0, [r8, #0xa]           ; 020172B4 ba00d8e1
	add      r1, r1, #0x500           ; 020172B8 051c81e2
	ldrh     r2, [r1, #0x2a]          ; 020172BC ba22d1e1
	mvn      r0, r0                   ; 020172C0 0000e0e1
	lsl      r0, r0, #0x10            ; 020172C4 0008a0e1
	and      r0, r2, r0, lsr #16      ; 020172C8 200802e0
	strh     r0, [r1, #0x2a]          ; 020172CC ba02c1e1
	add      sp, sp, #0x1c            ; 020172D0 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020172D4 f881bde8
.loc_020172D8:
	ldrh     r0, [r8, #4]             ; 020172D8 b400d8e1
	sub      r0, r0, #0x10            ; 020172DC 100040e2
	cmp      r0, #7                   ; 020172E0 070050e3
	addls    pc, pc, r0, lsl #2       ; 020172E4 00f18f90
	b        .loc_0201739C            ; 020172E8 2b0000ea
.loc_020172EC:
	b        .loc_0201730C            ; 020172EC 060000ea
.loc_020172F0:
	b        .loc_02017328            ; 020172F0 0c0000ea
.loc_020172F4:
	b        .loc_02017344            ; 020172F4 120000ea
.loc_020172F8:
	b        .loc_02017360            ; 020172F8 180000ea
.loc_020172FC:
	b        .loc_0201739C            ; 020172FC 260000ea
.loc_02017300:
	b        .loc_0201739C            ; 02017300 250000ea
.loc_02017304:
	b        .loc_0201737C            ; 02017304 1c0000ea
.loc_02017308:
	b        .loc_0201739C            ; 02017308 230000ea
.loc_0201730C:
	ldr      r0, [r4, #0xc]           ; 0201730C 0c0094e5
	mov      r1, r8                   ; 02017310 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02017314 1c2590e5
	mov      r0, #0x1d                ; 02017318 1d00a0e3
	blx      r2                       ; 0201731C 32ff2fe1
	add      sp, sp, #0x1c            ; 02017320 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02017324 f881bde8
.loc_02017328:
	ldr      r0, [r4, #0xc]           ; 02017328 0c0094e5
	mov      r1, r8                   ; 0201732C 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02017330 1c2590e5
	mov      r0, #0x1f                ; 02017334 1f00a0e3
	blx      r2                       ; 02017338 32ff2fe1
	add      sp, sp, #0x1c            ; 0201733C 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02017340 f881bde8
.loc_02017344:
	ldr      r0, [r4, #0xc]           ; 02017344 0c0094e5
	mov      r1, r8                   ; 02017348 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 0201734C 1c2590e5
	mov      r0, #0x20                ; 02017350 2000a0e3
	blx      r2                       ; 02017354 32ff2fe1
	add      sp, sp, #0x1c            ; 02017358 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0201735C f881bde8
.loc_02017360:
	ldr      r0, [r4, #0xc]           ; 02017360 0c0094e5
	mov      r1, r8                   ; 02017364 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02017368 1c2590e5
	mov      r0, #0x21                ; 0201736C 2100a0e3
	blx      r2                       ; 02017370 32ff2fe1
	add      sp, sp, #0x1c            ; 02017374 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02017378 f881bde8
.loc_0201737C:
	bl       CacheMpu_020076A4        ; 0201737C c8c0ffeb
	add      sp, sp, #0x1c            ; 02017380 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02017384 f881bde8
.loc_02017388:
	ldr      r0, [r4, #0xc]           ; 02017388 0c0094e5
	mov      r1, r8                   ; 0201738C 0810a0e1
	ldr      r2, [r0, #0x51c]         ; 02017390 1c2590e5
	mov      r0, #0x100               ; 02017394 010ca0e3
	blx      r2                       ; 02017398 32ff2fe1
.loc_0201739C:
	add      sp, sp, #0x1c            ; 0201739C 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020173A0 f881bde8
	.word    0x0215F9B0          ; 020173A4
	; func pointer -> Sub_02016BE0
	.word    0x02016BE0          ; 020173A8
	.word    0x021461A4          ; 020173AC
	.word    0x00001964          ; 020173B0


Sub_020173B4::
; Leaf function (calls nothing)
; arm at 0x020173B4, 0x60 bytes
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020173B4 08402de9
	mov      r1, r0                   ; 020173B8 0010a0e1
	ldrh     r0, [r1, #2]             ; 020173BC b200d1e1
	cmp      r0, #0                   ; 020173C0 000050e3
	popne    {r3, pc}                 ; 020173C4 0880bd18
	ldrh     r0, [r1, #4]             ; 020173C8 b400d1e1
	cmp      r0, #0x15                ; 020173CC 150050e3
	bgt      .loc_020173E8            ; 020173D0 040000ca
	bge      .loc_020173F8            ; 020173D4 070000aa
	cmp      r0, #9                   ; 020173D8 090050e3
	popgt    {r3, pc}                 ; 020173DC 0880bdc8
	cmp      r0, #7                   ; 020173E0 070050e3
	pop      {r3, pc}                 ; 020173E4 0880bde8
.loc_020173E8:
	cmp      r0, #0x1a                ; 020173E8 1a0050e3
	popgt    {r3, pc}                 ; 020173EC 0880bdc8
	cmp      r0, #0x19                ; 020173F0 190050e3
	pop      {r3, pc}                 ; 020173F4 0880bde8
.loc_020173F8:
	ldr      r2, [pc, #0x10]          ; 020173F8 10209fe5
	mov      r0, #9                   ; 020173FC 0900a0e3
	ldr      r2, [r2, #0xc]           ; 02017400 0c2092e5
	ldr      r2, [r2, #0x51c]         ; 02017404 1c2592e5
	blx      r2                       ; 02017408 32ff2fe1
	pop      {r3, pc}                 ; 0201740C 0880bde8
	.word    0x0215F9B0          ; 02017410


Sub_02017414::
; Uses multiply instructions
; Contains a loop
; arm at 0x02017414, 0x9A0 bytes
; calls: CacheMpu_02013F88, Sub_0201884C, Sub_02012874, Sub_02016A50, DcacheInvalidateRange, CacheMpu_020079A4, MiCpuCopy8, Memcpy_02007EA8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02017414 f84f2de9
	sub      sp, sp, #0x28            ; 02017418 28d04de2
	ldrh     r2, [r0]                 ; 0201741C b020d0e1
	ldr      r4, [pc, #0x978]         ; 02017420 78499fe5
	str      r0, [sp, #0x1c]          ; 02017424 1c008de5
	ldr      r1, [pc, #0x974]         ; 02017428 74199fe5
	cmp      r2, #0x15                ; 0201742C 150052e3
	ldr      fp, [r4, #0xc]           ; 02017430 0cb094e5
	mov      r5, #0                   ; 02017434 0050a0e3
	mov      r6, #1                   ; 02017438 0160a0e3
	bgt      .loc_020174A0            ; 0201743C 170000ca
	cmp      r2, #0xe                 ; 02017440 0e0052e3
	blt      .loc_02017460            ; 02017444 050000ba
	beq      .loc_02017BCC            ; 02017448 df01000a
	cmp      r2, #0xf                 ; 0201744C 0f0052e3
	beq      .loc_02017C34            ; 02017450 f701000a
	cmp      r2, #0x15                ; 02017454 150052e3
	beq      .loc_02017D44            ; 02017458 3902000a
	b        .loc_02017D88            ; 0201745C 490200ea
.loc_02017460:
	cmp      r2, #0xb                 ; 02017460 0b0052e3
	bgt      .loc_02017494            ; 02017464 0a0000ca
	bge      .loc_02017A18            ; 02017468 6a0100aa
	cmp      r2, #2                   ; 0201746C 020052e3
	bgt      .loc_02017D88            ; 02017470 440200ca
	cmp      r2, #0                   ; 02017474 000052e3
	blt      .loc_02017D88            ; 02017478 420200ba
	beq      .loc_020174C4            ; 0201747C 1000000a
	cmp      r2, #1                   ; 02017480 010052e3
	beq      .loc_02017CA8            ; 02017484 0702000a
	cmp      r2, #2                   ; 02017488 020052e3
	beq      .loc_02017D08            ; 0201748C 1d02000a
	b        .loc_02017D88            ; 02017490 3c0200ea
.loc_02017494:
	cmp      r2, #0xc                 ; 02017494 0c0052e3
	beq      .loc_02017A68            ; 02017498 7201000a
	b        .loc_02017D88            ; 0201749C 390200ea
.loc_020174A0:
	cmp      r2, #0x26                ; 020174A0 260052e3
	bgt      .loc_020174B8            ; 020174A4 030000ca
	bge      .loc_020175B4            ; 020174A8 410000aa
	cmp      r2, #0x1d                ; 020174AC 1d0052e3
	beq      .loc_02017528            ; 020174B0 1c00000a
	b        .loc_02017D88            ; 020174B4 330200ea
.loc_020174B8:
	cmp      r2, #0x80                ; 020174B8 800052e3
	beq      .loc_02017D6C            ; 020174BC 2a02000a
	b        .loc_02017D88            ; 020174C0 300200ea
.loc_020174C4:
	ldrh     r0, [r0, #2]             ; 020174C4 b200d0e1
	ldr      r2, [fp, #0x51c]         ; 020174C8 1c259be5
	cmp      r0, #0                   ; 020174CC 000050e3
	beq      .loc_020174E8            ; 020174D0 0400000a
	ldr      r1, [sp, #0x1c]          ; 020174D4 1c109de5
	mov      r0, #0x100               ; 020174D8 010ca0e3
	blx      r2                       ; 020174DC 32ff2fe1
	add      sp, sp, #0x28            ; 020174E0 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020174E4 f88fbde8
.loc_020174E8:
	ldr      r1, [sp, #0x1c]          ; 020174E8 1c109de5
	mov      r0, #0x15                ; 020174EC 1500a0e3
	blx      r2                       ; 020174F0 32ff2fe1
	; ptr 0x021461A4
	ldr      r3, [pc, #0x8ac]         ; 020174F4 ac389fe5
	; func pointer
	ldr      r0, [pc, #0x8ac]         ; 020174F8 ac089fe5
	ldrh     r1, [r3]                 ; 020174FC b010d3e1
	str      r1, [sp]                 ; 02017500 00108de5
	ldrh     r1, [r3, #4]             ; 02017504 b410d3e1
	ldrh     r2, [r3, #2]             ; 02017508 b220d3e1
	ldrh     r3, [r3, #6]             ; 0201750C b630d3e1
	bl       CacheMpu_02013F88        ; 02017510 9cf2ffeb
	mov      r1, r0                   ; 02017514 0010a0e1
	mov      r0, #0x1d                ; 02017518 1d00a0e3
	bl       Sub_0201884C             ; 0201751C ca0400eb
	add      sp, sp, #0x28            ; 02017520 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017524 f88fbde8
.loc_02017528:
	ldrh     r0, [r0, #2]             ; 02017528 b200d0e1
	cmp      r0, #0                   ; 0201752C 000050e3
	beq      .loc_0201754C            ; 02017530 0500000a
	ldr      r2, [fp, #0x51c]         ; 02017534 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017538 1c109de5
	mov      r0, #0x100               ; 0201753C 010ca0e3
	blx      r2                       ; 02017540 32ff2fe1
	add      sp, sp, #0x28            ; 02017544 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017548 f88fbde8
.loc_0201754C:
	ldrh     r0, [r1, #6]             ; 0201754C b600d1e1
	cmp      r0, #0                   ; 02017550 000050e3
	strheq   r6, [r1, #6]             ; 02017554 b660c101
	ldrh     r0, [r1, #8]             ; 02017558 b800d1e1
	cmp      r0, #0                   ; 0201755C 000050e3
	moveq    r0, #0xc8                ; 02017560 c800a003
	strheq   r0, [r1, #8]             ; 02017564 b800c101
	ldr      r1, [pc, #0x834]         ; 02017568 34189fe5
	mov      r0, #0xff                ; 0201756C ff00a0e3
	strb     r0, [r1, #0xa]           ; 02017570 0a00c1e5
	strb     r0, [r1, #0xb]           ; 02017574 0b00c1e5
	strb     r0, [r1, #0xc]           ; 02017578 0c00c1e5
	strb     r0, [r1, #0xd]           ; 0201757C 0d00c1e5
	strb     r0, [r1, #0xe]           ; 02017580 0e00c1e5
	strb     r0, [r1, #0xf]           ; 02017584 0f00c1e5
	strh     r6, [r1, #0x10]          ; 02017588 b061c1e1
	strh     r5, [r1, #0x12]          ; 0201758C b251c1e1
	str      r6, [fp, #0x5e4]         ; 02017590 e4658be5
	; func pointer
	ldr      r0, [pc, #0x810]         ; 02017594 10089fe5
	str      r6, [fp, #0x5e8]         ; 02017598 e8658be5
	bl       Sub_02012874             ; 0201759C b4ecffeb
	mov      r1, r0                   ; 020175A0 0010a0e1
	mov      r0, #0x26                ; 020175A4 2600a0e3
	bl       Sub_0201884C             ; 020175A8 a70400eb
	add      sp, sp, #0x28            ; 020175AC 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020175B0 f88fbde8
.loc_020175B4:
	ldrh     r0, [r0, #2]             ; 020175B4 b200d0e1
	cmp      r0, #0                   ; 020175B8 000050e3
	beq      .loc_020175D8            ; 020175BC 0500000a
	ldr      r2, [fp, #0x51c]         ; 020175C0 1c259be5
	ldr      r1, [sp, #0x1c]          ; 020175C4 1c109de5
	mov      r0, #0x100               ; 020175C8 010ca0e3
	blx      r2                       ; 020175CC 32ff2fe1
	add      sp, sp, #0x28            ; 020175D0 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020175D4 f88fbde8
.loc_020175D8:
	ldr      r0, [sp, #0x1c]          ; 020175D8 1c009de5
	ldrh     r0, [r0, #8]             ; 020175DC b800d0e1
	cmp      r0, #3                   ; 020175E0 030050e3
	addeq    sp, sp, #0x28            ; 020175E4 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020175E8 f88fbd08
	cmp      r0, #4                   ; 020175EC 040050e3
	beq      .loc_020179A0            ; 020175F0 ea00000a
	cmp      r0, #5                   ; 020175F4 050050e3
	bne      .loc_02017A00            ; 020175F8 0001001a
	mov      r0, r5                   ; 020175FC 0500a0e1
	str      r0, [sp, #0x20]          ; 02017600 20008de5
	b        .loc_0201791C            ; 02017604 c40000ea
.loc_02017608:
	ldr      r1, [sp, #0x1c]          ; 02017608 1c109de5
	ldr      r0, [sp, #0x24]          ; 0201760C 24009de5
	mov      r2, #0                   ; 02017610 0020a0e3
	add      r0, r1, r0, lsl #2       ; 02017614 000181e0
	ldr      r4, [r0, #0x10]          ; 02017618 104090e5
	mov      r3, r2                   ; 0201761C 0230a0e1
	ldrh     r1, [r4, #0x3c]          ; 02017620 bc13d4e1
	mov      r6, r2                   ; 02017624 0260a0e1
	mov      r0, r2                   ; 02017628 0200a0e1
	cmp      r1, #0x10                ; 0201762C 100051e3
	add      r5, fp, #0x600           ; 02017630 065c8be2
	blo      .loc_02017640            ; 02017634 0100003a
	cmp      r1, #0x80                ; 02017638 800051e3
	movls    r0, #1                   ; 0201763C 0100a093
.loc_02017640:
	cmp      r0, #0                   ; 02017640 000050e3
	beq      .loc_02017658            ; 02017644 0300000a
	ldrb     r0, [r4, #0x4a]          ; 02017648 4a00d4e5
	add      r0, r0, #0x10            ; 0201764C 100080e2
	cmp      r1, r0                   ; 02017650 000051e1
	moveq    r6, #1                   ; 02017654 0160a003
.loc_02017658:
	cmp      r6, #0                   ; 02017658 000056e3
	mov      r7, #1                   ; 0201765C 0170a0e3
	beq      .loc_02017670            ; 02017660 0200000a
	ldrh     r0, [r4, #0x40]          ; 02017664 b004d4e1
	cmp      r0, #1                   ; 02017668 010050e3
	moveq    r3, r7                   ; 0201766C 0730a001
.loc_02017670:
	cmp      r3, #0                   ; 02017670 000053e3
	beq      .loc_0201768C            ; 02017674 0400000a
	ldrh     r0, [r4, #0x3c]          ; 02017678 bc03d4e1
	ldrh     r1, [r4]                 ; 0201767C b010d4e1
	add      r0, r0, #0x41            ; 02017680 410080e2
	cmp      r1, r0, lsr #1           ; 02017684 a00051e1
	moveq    r2, #1                   ; 02017688 0120a003
.loc_0201768C:
	cmp      r2, #0                   ; 0201768C 000052e3
	beq      .loc_020176A4            ; 02017690 0300000a
	mov      r0, r4                   ; 02017694 0400a0e1
	bl       Sub_02016A50             ; 02017698 ecfcffeb
	cmp      r0, #0                   ; 0201769C 000050e3
	bne      .loc_020176B8            ; 020176A0 0400001a
.loc_020176A4:
	ldr      r0, [sp, #0x20]          ; 020176A4 20009de5
	add      r0, r0, #1               ; 020176A8 010080e2
	and      r0, r0, #0xff            ; 020176AC ff0000e2
	str      r0, [sp, #0x20]          ; 020176B0 20008de5
	b        .loc_02017910            ; 020176B4 950000ea
.loc_020176B8:
	ldr      r0, [pc, #0x6e0]         ; 020176B8 e0069fe5
	ldr      r0, [r0, #8]             ; 020176BC 080090e5
	cmp      r0, #1                   ; 020176C0 010050e3
	bne      .loc_020176F8            ; 020176C4 0b00001a
	; ptr 0x021461A4
	ldr      r0, [pc, #0x6d8]         ; 020176C8 d8069fe5
	ldr      r2, [r4, #0x44]          ; 020176CC 442094e5
	ldr      r1, [r0, #0x14]          ; 020176D0 141090e5
	ldr      r0, [r0, #0x10]          ; 020176D4 100090e5
	and      r2, r2, r1               ; 020176D8 012002e0
	and      r0, r0, r1               ; 020176DC 010000e0
	cmp      r2, r0                   ; 020176E0 000052e1
	ldreq    r0, [sp, #0x20]          ; 020176E4 20009d05
	addeq    r0, r0, #1               ; 020176E8 01008002
	andeq    r0, r0, #0xff            ; 020176EC ff000002
	streq    r0, [sp, #0x20]          ; 020176F0 20008d05
	beq      .loc_02017910            ; 020176F4 8500000a
.loc_020176F8:
	mov      r6, #0                   ; 020176F8 0060a0e3
	add      r0, fp, #0x500           ; 020176FC 050c8be2
	b        .loc_02017850            ; 02017700 520000ea
.loc_02017704:
	mov      r1, #0x180               ; 02017704 061da0e3
	mla      r2, r6, r1, r5           ; 02017708 965122e0
	ldrb     r3, [r4, #4]             ; 0201770C 0430d4e5
	ldrb     r1, [r2, #0xca]          ; 02017710 ca10d2e5
	mov      ip, #0                   ; 02017714 00c0a0e3
	mov      sl, ip                   ; 02017718 0ca0a0e1
	cmp      r3, r1                   ; 0201771C 010053e1
	ldrbeq   r1, [r2, #0xcb]          ; 02017720 cb10d205
	ldrbeq   r2, [r4, #5]             ; 02017724 0520d405
	mov      lr, ip                   ; 02017728 0ce0a0e1
	mov      r8, ip                   ; 0201772C 0c80a0e1
	cmpeq    r2, r1                   ; 02017730 01005201
	moveq    sl, r7                   ; 02017734 07a0a001
	mov      sb, ip                   ; 02017738 0c90a0e1
	cmp      sl, #0                   ; 0201773C 00005ae3
	beq      .loc_0201775C            ; 02017740 0500000a
	mov      r2, #0x180               ; 02017744 062da0e3
	mla      r2, r6, r2, r5           ; 02017748 965222e0
	ldrb     r1, [r4, #6]             ; 0201774C 0610d4e5
	ldrb     r2, [r2, #0xcc]          ; 02017750 cc20d2e5
	cmp      r1, r2                   ; 02017754 020051e1
	moveq    sb, r7                   ; 02017758 0790a001
.loc_0201775C:
	cmp      sb, #0                   ; 0201775C 000059e3
	beq      .loc_0201777C            ; 02017760 0500000a
	mov      r1, #0x180               ; 02017764 061da0e3
	mla      r1, r6, r1, r5           ; 02017768 965121e0
	ldrb     r2, [r4, #7]             ; 0201776C 0720d4e5
	ldrb     r1, [r1, #0xcd]          ; 02017770 cd10d1e5
	cmp      r2, r1                   ; 02017774 010052e1
	moveq    r8, r7                   ; 02017778 0780a001
.loc_0201777C:
	cmp      r8, #0                   ; 0201777C 000058e3
	beq      .loc_0201779C            ; 02017780 0500000a
	mov      r1, #0x180               ; 02017784 061da0e3
	mla      r1, r6, r1, r5           ; 02017788 965121e0
	ldrb     r2, [r4, #8]             ; 0201778C 0820d4e5
	ldrb     r1, [r1, #0xce]          ; 02017790 ce10d1e5
	cmp      r2, r1                   ; 02017794 010052e1
	moveq    lr, r7                   ; 02017798 07e0a001
.loc_0201779C:
	cmp      lr, #0                   ; 0201779C 00005ee3
	beq      .loc_020177BC            ; 020177A0 0500000a
	mov      r1, #0x180               ; 020177A4 061da0e3
	mla      r1, r6, r1, r5           ; 020177A8 965121e0
	ldrb     r2, [r4, #9]             ; 020177AC 0920d4e5
	ldrb     r1, [r1, #0xcf]          ; 020177B0 cf10d1e5
	cmp      r2, r1                   ; 020177B4 010052e1
	moveq    ip, r7                   ; 020177B8 07c0a001
.loc_020177BC:
	cmp      ip, #0                   ; 020177BC 00005ce3
	beq      .loc_0201784C            ; 020177C0 2100000a
	mov      r0, #0x180               ; 020177C4 060da0e3
	mla      r0, r6, r0, r5           ; 020177C8 965020e0
	ldrh     r1, [r4, #0x3c]          ; 020177CC bc13d4e1
	add      r8, r4, #0x40            ; 020177D0 408084e2
	add      r7, r0, #0xf8            ; 020177D4 f87080e2
	strh     r1, [r0, #0xf6]          ; 020177D8 b61fc0e1
	mov      r5, #8                   ; 020177DC 0850a0e3
.loc_020177E0:
	ldm      r8!, {r0, r1, r2, r3}    ; 020177E0 0f00b8e8
	stm      r7!, {r0, r1, r2, r3}    ; 020177E4 0f00a7e8
	subs     r5, r5, #1               ; 020177E8 015055e2
	bne      .loc_020177E0            ; 020177EC fbffff1a
	add      r0, fp, #0x600           ; 020177F0 060c8be2
	mov      r7, #0x180               ; 020177F4 067da0e3
	mla      r0, r6, r7, r0           ; 020177F8 960720e0
	mov      r5, #0xc0                ; 020177FC c050a0e3
	mov      r1, r5                   ; 02017800 0510a0e1
	bl       DcacheInvalidateRange    ; 02017804 44baffeb
	add      r1, fp, #0x600           ; 02017808 061c8be2
	mla      r2, r6, r7, r1           ; 0201780C 961722e0
	ldr      r0, [pc, #0x588]         ; 02017810 88059fe5
	mov      r7, #1                   ; 02017814 0170a0e3
	ldrh     r0, [r0]                 ; 02017818 b000d0e1
	mov      r1, r4                   ; 0201781C 0410a0e1
	mov      r3, r5                   ; 02017820 0530a0e1
	str      r7, [sp]                 ; 02017824 00708de5
	bl       CacheMpu_020079A4        ; 02017828 5dc0ffeb
	ldr      r0, [sp, #0x1c]          ; 0201782C 1c009de5
	str      r6, [fp, #0x5ec]         ; 02017830 ec658be5
	add      r1, r0, #0x50            ; 02017834 501080e2
	ldr      r0, [sp, #0x24]          ; 02017838 24009de5
	ldr      r2, [fp, #0x51c]         ; 0201783C 1c259be5
	add      r1, r1, r0, lsl #1       ; 02017840 801081e0
	mov      r0, #4                   ; 02017844 0400a0e3
	b        .loc_0201794C            ; 02017848 3f0000ea
.loc_0201784C:
	add      r6, r6, #1               ; 0201784C 016086e2
.loc_02017850:
	ldrh     r1, [r0, #0xe0]          ; 02017850 b01ed0e1
	cmp      r6, r1                   ; 02017854 010056e1
	blt      .loc_02017704            ; 02017858 a9ffffba
	cmp      r6, #0x10                ; 0201785C 100056e3
	ldr      r8, [pc, #0x538]         ; 02017860 38859fe5
	mov      r7, #0x180               ; 02017864 067da0e3
	mov      sb, #1                   ; 02017868 0190a0e3
	bge      .loc_02017910            ; 0201786C 270000aa
	mla      r1, r6, r7, r5           ; 02017870 965721e0
	add      sl, r6, #1               ; 02017874 01a086e2
	add      r3, fp, #0x500           ; 02017878 053c8be2
	add      r0, r4, #4               ; 0201787C 040084e2
	add      r1, r1, #0xca            ; 02017880 ca1081e2
	mov      r2, #6                   ; 02017884 0620a0e3
	strh     sl, [r3, #0xe0]          ; 02017888 b0aec3e1
	bl       MiCpuCopy8               ; 0201788C 1bc2ffeb
	mla      r3, r6, r7, r5           ; 02017890 965723e0
	ldrh     r2, [r4, #0x36]          ; 02017894 b623d4e1
	ldr      r0, [sp, #0x24]          ; 02017898 24009de5
	ldr      r1, [sp, #0x1c]          ; 0201789C 1c109de5
	strh     r2, [r3, #0xd0]          ; 020178A0 b02dc3e1
	add      r1, r1, r0, lsl #1       ; 020178A4 801081e0
	ldrh     r5, [r1, #0x50]          ; 020178A8 b055d1e1
	add      r0, r4, #0x40            ; 020178AC 400084e2
	add      r1, r3, #0xf8            ; 020178B0 f81083e2
	mov      r2, #0x80                ; 020178B4 8020a0e3
	strh     r5, [r3, #0xd2]          ; 020178B8 b25dc3e1
	bl       Memcpy_02007EA8          ; 020178BC 79c1ffeb
	add      r0, fp, #0x600           ; 020178C0 060c8be2
	mov      r5, #0xc0                ; 020178C4 c050a0e3
	mla      r0, r6, r7, r0           ; 020178C8 960720e0
	mov      r1, r5                   ; 020178CC 0510a0e1
	bl       DcacheInvalidateRange    ; 020178D0 11baffeb
	add      r2, fp, #0x600           ; 020178D4 062c8be2
	ldrh     r0, [r8]                 ; 020178D8 b000d8e1
	mla      r2, r6, r7, r2           ; 020178DC 962722e0
	mov      r1, r4                   ; 020178E0 0410a0e1
	mov      r3, r5                   ; 020178E4 0530a0e1
	str      sb, [sp]                 ; 020178E8 00908de5
	bl       CacheMpu_020079A4        ; 020178EC 2cc0ffeb
	ldr      r0, [sp, #0x1c]          ; 020178F0 1c009de5
	str      r6, [fp, #0x5ec]         ; 020178F4 ec658be5
	add      r1, r0, #0x50            ; 020178F8 501080e2
	ldr      r0, [sp, #0x24]          ; 020178FC 24009de5
	ldr      r2, [fp, #0x51c]         ; 02017900 1c259be5
	add      r1, r1, r0, lsl #1       ; 02017904 801081e0
	mov      r0, #4                   ; 02017908 0400a0e3
	b        .loc_0201794C            ; 0201790C 0e0000ea
.loc_02017910:
	ldr      r0, [sp, #0x24]          ; 02017910 24009de5
	add      r0, r0, #1               ; 02017914 010080e2
	and      r0, r0, #0xff            ; 02017918 ff0000e2
.loc_0201791C:
	str      r0, [sp, #0x24]          ; 0201791C 24008de5
	ldr      r0, [sp, #0x1c]          ; 02017920 1c009de5
	ldrh     r1, [r0, #0xe]           ; 02017924 be10d0e1
	ldr      r0, [sp, #0x24]          ; 02017928 24009de5
	cmp      r0, r1                   ; 0201792C 010050e1
	blt      .loc_02017608            ; 02017930 34ffffba
	ldr      r0, [sp, #0x20]          ; 02017934 20009de5
	cmp      r1, r0                   ; 02017938 000051e1
	bne      .loc_02017950            ; 0201793C 0300001a
	ldr      r2, [fp, #0x51c]         ; 02017940 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017944 1c109de5
	mov      r0, #5                   ; 02017948 0500a0e3
.loc_0201794C:
	blx      r2                       ; 0201794C 32ff2fe1
.loc_02017950:
	ldr      r0, [fp, #0x5e4]         ; 02017950 e4059be5
	cmp      r0, #0                   ; 02017954 000050e3
	addeq    sp, sp, #0x28            ; 02017958 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0201795C f88fbd08
	ldr      r0, [fp, #0x5e8]         ; 02017960 e8059be5
	cmp      r0, #0                   ; 02017964 000050e3
	beq      .loc_02017980            ; 02017968 0400000a
	ldr      r0, [pc, #0x430]         ; 0201796C 30049fe5
	bl       Sub_02016A78             ; 02017970 40fcffeb
	cmp      r0, #0                   ; 02017974 000050e3
	bne      .loc_02017980            ; 02017978 0000001a
	bl       Sub_020183FC             ; 0201797C 9e0200eb
.loc_02017980:
	; func pointer
	ldr      r0, [pc, #0x424]         ; 02017980 24049fe5
	ldr      r1, [pc, #0x418]         ; 02017984 18149fe5
	bl       Sub_02012874             ; 02017988 b9ebffeb
	mov      r1, r0                   ; 0201798C 0010a0e1
	mov      r0, #0x26                ; 02017990 2600a0e3
	bl       Sub_0201884C             ; 02017994 ac0300eb
	add      sp, sp, #0x28            ; 02017998 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0201799C f88fbde8
.loc_020179A0:
	ldr      r2, [fp, #0x51c]         ; 020179A0 1c259be5
	ldr      r1, [sp, #0x1c]          ; 020179A4 1c109de5
	mov      r0, #5                   ; 020179A8 0500a0e3
	blx      r2                       ; 020179AC 32ff2fe1
	ldr      r0, [fp, #0x5e4]         ; 020179B0 e4059be5
	cmp      r0, #0                   ; 020179B4 000050e3
	addeq    sp, sp, #0x28            ; 020179B8 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020179BC f88fbd08
	ldr      r0, [fp, #0x5e8]         ; 020179C0 e8059be5
	cmp      r0, #0                   ; 020179C4 000050e3
	beq      .loc_020179E0            ; 020179C8 0400000a
	ldr      r0, [pc, #0x3d0]         ; 020179CC d0039fe5
	bl       Sub_02016A78             ; 020179D0 28fcffeb
	cmp      r0, #0                   ; 020179D4 000050e3
	bne      .loc_020179E0            ; 020179D8 0000001a
	bl       Sub_020183FC             ; 020179DC 860200eb
.loc_020179E0:
	; func pointer
	ldr      r0, [pc, #0x3c4]         ; 020179E0 c4039fe5
	ldr      r1, [pc, #0x3b8]         ; 020179E4 b8139fe5
	bl       Sub_02012874             ; 020179E8 a1ebffeb
	mov      r1, r0                   ; 020179EC 0010a0e1
	mov      r0, #0x26                ; 020179F0 2600a0e3
	bl       Sub_0201884C             ; 020179F4 940300eb
	add      sp, sp, #0x28            ; 020179F8 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020179FC f88fbde8
.loc_02017A00:
	ldr      r2, [fp, #0x51c]         ; 02017A00 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017A04 1c109de5
	mov      r0, #0x100               ; 02017A08 010ca0e3
	blx      r2                       ; 02017A0C 32ff2fe1
	add      sp, sp, #0x28            ; 02017A10 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017A14 f88fbde8
.loc_02017A18:
	ldrh     r0, [r0, #2]             ; 02017A18 b200d0e1
	cmp      r0, #0                   ; 02017A1C 000050e3
	beq      .loc_02017A3C            ; 02017A20 0500000a
	ldr      r2, [fp, #0x51c]         ; 02017A24 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017A28 1c109de5
	mov      r0, #0x100               ; 02017A2C 010ca0e3
	blx      r2                       ; 02017A30 32ff2fe1
	add      sp, sp, #0x28            ; 02017A34 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017A38 f88fbde8
.loc_02017A3C:
	ldr      r1, [fp, #0x520]         ; 02017A3C 20159be5
	mov      r2, r5                   ; 02017A40 0520a0e1
	; func pointer
	ldr      r0, [pc, #0x360]         ; 02017A44 60039fe5
	mov      r3, r6                   ; 02017A48 0630a0e1
	str      r2, [sp]                 ; 02017A4C 00208de5
	bl       Sub_02012A08             ; 02017A50 ecebffeb
	mov      r1, r0                   ; 02017A54 0010a0e1
	mov      r0, #0xc                 ; 02017A58 0c00a0e3
	bl       Sub_0201884C             ; 02017A5C 7a0300eb
	add      sp, sp, #0x28            ; 02017A60 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017A64 f88fbde8
.loc_02017A68:
	ldrh     r0, [r0, #2]             ; 02017A68 b200d0e1
	cmp      r0, #0                   ; 02017A6C 000050e3
	beq      .loc_02017A94            ; 02017A70 0700000a
	add      r0, fp, #0x500           ; 02017A74 050c8be2
	strh     r5, [r0, #0xe0]          ; 02017A78 b05ec0e1
	ldr      r2, [fp, #0x51c]         ; 02017A7C 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017A80 1c109de5
	mov      r0, #0xb                 ; 02017A84 0b00a0e3
	blx      r2                       ; 02017A88 32ff2fe1
	add      sp, sp, #0x28            ; 02017A8C 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017A90 f88fbde8
.loc_02017A94:
	ldr      r0, [sp, #0x1c]          ; 02017A94 1c009de5
	ldrh     r0, [r0, #8]             ; 02017A98 b800d0e1
	cmp      r0, #9                   ; 02017A9C 090050e3
	bgt      .loc_02017AC4            ; 02017AA0 070000ca
	cmp      r0, #6                   ; 02017AA4 060050e3
	blt      .loc_02017BB4            ; 02017AA8 410000ba
	beq      .loc_02017AD4            ; 02017AAC 0800000a
	cmp      r0, #7                   ; 02017AB0 070050e3
	beq      .loc_02017AE8            ; 02017AB4 0b00000a
	cmp      r0, #9                   ; 02017AB8 090050e3
	beq      .loc_02017B90            ; 02017ABC 3300000a
	b        .loc_02017BB4            ; 02017AC0 3b0000ea
.loc_02017AC4:
	cmp      r0, #0x1a                ; 02017AC4 1a0050e3
	addeq    sp, sp, #0x28            ; 02017AC8 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017ACC f88fbd08
	b        .loc_02017BB4            ; 02017AD0 370000ea
.loc_02017AD4:
	add      r0, fp, #0x500           ; 02017AD4 050c8be2
	strh     r5, [r0, #0x2a]          ; 02017AD8 ba52c0e1
	add      sp, sp, #0x28            ; 02017ADC 28d08de2
	strh     r6, [r0, #0x28]          ; 02017AE0 b862c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017AE4 f88fbde8
.loc_02017AE8:
	ldr      r0, [sp, #0x1c]          ; 02017AE8 1c009de5
	ldr      r1, [sp, #0x1c]          ; 02017AEC 1c109de5
	ldrh     r2, [r0, #0xa]           ; 02017AF0 ba20d0e1
	add      r0, fp, #0x500           ; 02017AF4 050c8be2
	strh     r2, [r0, #0xe2]          ; 02017AF8 b22ec0e1
	ldr      r2, [fp, #0x51c]         ; 02017AFC 1c259be5
	mov      r0, #6                   ; 02017B00 0600a0e3
	blx      r2                       ; 02017B04 32ff2fe1
	mov      r4, r5                   ; 02017B08 0540a0e1
	add      r3, fp, #0x500           ; 02017B0C 053c8be2
	; func pointer
	ldr      r1, [pc, #0x298]         ; 02017B10 98129fe5
	mov      r0, r6                   ; 02017B14 0600a0e1
	mov      r2, r4                   ; 02017B18 0420a0e1
	strh     r6, [r3, #0x2a]          ; 02017B1C ba62c3e1
	bl       Sub_02011D4C             ; 02017B20 89e8ffeb
	cmp      r0, #0                   ; 02017B24 000050e3
	addne    sp, sp, #0x28            ; 02017B28 28d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017B2C f88fbd18
	add      r0, fp, #0x500           ; 02017B30 050c8be2
	ldrh     r0, [r0, #0x2c]          ; 02017B34 bc02d0e1
	add      r1, fp, #0x500           ; 02017B38 051c8be2
	ldrh     r2, [r1, #0x18]          ; 02017B3C b821d1e1
	cmp      r0, #0                   ; 02017B40 000050e3
	moveq    r4, r6                   ; 02017B44 0640a001
	lsl      r0, r4, #0x10            ; 02017B48 0408a0e1
	lsr      r0, r0, #0x10            ; 02017B4C 2008a0e1
	str      r2, [sp]                 ; 02017B50 00208de5
	stmib    sp, {r0, r5}             ; 02017B54 21008de9
	str      r5, [sp, #0xc]           ; 02017B58 0c508de5
	str      r5, [sp, #0x10]          ; 02017B5C 10508de5
	str      r6, [sp, #0x14]          ; 02017B60 14608de5
	str      r6, [sp, #0x18]          ; 02017B64 18608de5
	ldrh     r2, [r1, #0x1a]          ; 02017B68 ba21d1e1
	ldr      r1, [fp, #0x504]         ; 02017B6C 04159be5
	; func pointer
	ldr      r0, [pc, #0x234]         ; 02017B70 34029fe5
	add      r3, fp, #0x40            ; 02017B74 40308be2
	bl       Sub_02012D44             ; 02017B78 71ecffeb
	mov      r1, r0                   ; 02017B7C 0010a0e1
	mov      r0, #0xe                 ; 02017B80 0e00a0e3
	bl       Sub_0201884C             ; 02017B84 300300eb
	add      sp, sp, #0x28            ; 02017B88 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017B8C f88fbde8
.loc_02017B90:
	ldr      r2, [fp, #0x51c]         ; 02017B90 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017B94 1c109de5
	mov      r0, #0xa                 ; 02017B98 0a00a0e3
	blx      r2                       ; 02017B9C 32ff2fe1
	add      r0, fp, #0x500           ; 02017BA0 050c8be2
	strh     r5, [r0, #0x2a]          ; 02017BA4 ba52c0e1
	add      sp, sp, #0x28            ; 02017BA8 28d08de2
	strh     r5, [r0, #0x28]          ; 02017BAC b852c0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017BB0 f88fbde8
.loc_02017BB4:
	ldr      r2, [fp, #0x51c]         ; 02017BB4 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017BB8 1c109de5
	mov      r0, #0x100               ; 02017BBC 010ca0e3
	blx      r2                       ; 02017BC0 32ff2fe1
	add      sp, sp, #0x28            ; 02017BC4 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017BC8 f88fbde8
.loc_02017BCC:
	ldrh     r0, [r0, #4]             ; 02017BCC b400d0e1
	cmp      r0, #0xa                 ; 02017BD0 0a0050e3
	beq      .loc_02017BEC            ; 02017BD4 0400000a
	cmp      r0, #0xc                 ; 02017BD8 0c0050e3
	cmpne    r0, #0xd                 ; 02017BDC 0d005013
	addeq    sp, sp, #0x28            ; 02017BE0 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017BE4 f88fbd08
	b        .loc_02017C1C            ; 02017BE8 0b0000ea
.loc_02017BEC:
	add      r0, fp, #0x500           ; 02017BEC 050c8be2
	strh     r6, [r0, #0x28]          ; 02017BF0 b862c0e1
	bl       Sub_02016AE0             ; 02017BF4 b9fbffeb
	cmp      r0, #0                   ; 02017BF8 000050e3
	addeq    sp, sp, #0x28            ; 02017BFC 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017C00 f88fbd08
	ldr      r2, [fp, #0x51c]         ; 02017C04 1c259be5
	mov      r0, #0x19                ; 02017C08 1900a0e3
	mov      r1, r5                   ; 02017C0C 0510a0e1
	blx      r2                       ; 02017C10 32ff2fe1
	add      sp, sp, #0x28            ; 02017C14 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017C18 f88fbde8
.loc_02017C1C:
	ldr      r2, [fp, #0x51c]         ; 02017C1C 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017C20 1c109de5
	mov      r0, #0x100               ; 02017C24 010ca0e3
	blx      r2                       ; 02017C28 32ff2fe1
	add      sp, sp, #0x28            ; 02017C2C 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017C30 f88fbde8
.loc_02017C34:
	strb     r5, [fp, #0x50c]         ; 02017C34 0c55cbe5
	ldrh     r0, [r0, #2]             ; 02017C38 b200d0e1
	cmp      r0, #0                   ; 02017C3C 000050e3
	bne      .loc_02017C54            ; 02017C40 0300001a
	ldr      r2, [fp, #0x51c]         ; 02017C44 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017C48 1c109de5
	mov      r0, #8                   ; 02017C4C 0800a0e3
	b        .loc_02017C74            ; 02017C50 070000ea
.loc_02017C54:
	cmp      r0, #9                   ; 02017C54 090050e3
	ldr      r2, [fp, #0x51c]         ; 02017C58 1c259be5
	bne      .loc_02017C6C            ; 02017C5C 0200001a
	ldr      r1, [sp, #0x1c]          ; 02017C60 1c109de5
	mov      r0, #0x29                ; 02017C64 2900a0e3
	b        .loc_02017C74            ; 02017C68 010000ea
.loc_02017C6C:
	ldr      r1, [sp, #0x1c]          ; 02017C6C 1c109de5
	mov      r0, #0x12                ; 02017C70 1200a0e3
.loc_02017C74:
	blx      r2                       ; 02017C74 32ff2fe1
	ldr      r0, [r4, #0xc]           ; 02017C78 0c0094e5
	add      r0, r0, #0x500           ; 02017C7C 050c80e2
	ldrh     r0, [r0, #0x26]          ; 02017C80 b602d0e1
	cmp      r0, #0                   ; 02017C84 000050e3
	addne    sp, sp, #0x28            ; 02017C88 28d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017C8C f88fbd18
	ldr      r2, [fp, #0x51c]         ; 02017C90 1c259be5
	mov      r0, #0x19                ; 02017C94 1900a0e3
	mov      r1, #0                   ; 02017C98 0010a0e3
	blx      r2                       ; 02017C9C 32ff2fe1
	add      sp, sp, #0x28            ; 02017CA0 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017CA4 f88fbde8
.loc_02017CA8:
	ldrh     r0, [r0, #2]             ; 02017CA8 b200d0e1
	cmp      r0, #0                   ; 02017CAC 000050e3
	beq      .loc_02017CD4            ; 02017CB0 0700000a
	add      r0, fp, #0x500           ; 02017CB4 050c8be2
	strh     r5, [r0, #0x26]          ; 02017CB8 b652c0e1
	ldr      r2, [fp, #0x51c]         ; 02017CBC 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017CC0 1c109de5
	mov      r0, #0x100               ; 02017CC4 010ca0e3
	blx      r2                       ; 02017CC8 32ff2fe1
	add      sp, sp, #0x28            ; 02017CCC 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017CD0 f88fbde8
.loc_02017CD4:
	ldr      r0, [r4, #0xc]           ; 02017CD4 0c0094e5
	add      r0, r0, #0x500           ; 02017CD8 050c80e2
	strh     r5, [r0, #0x2a]          ; 02017CDC ba52c0e1
	ldr      r1, [r4, #0xc]           ; 02017CE0 0c1094e5
	; func pointer
	ldr      r0, [pc, #0xc0]          ; 02017CE4 c0009fe5
	add      r1, r1, #0x500           ; 02017CE8 051c81e2
	strh     r5, [r1, #0x28]          ; 02017CEC b852c1e1
	bl       Sub_02012648             ; 02017CF0 54eaffeb
	mov      r1, r0                   ; 02017CF4 0010a0e1
	mov      r0, #2                   ; 02017CF8 0200a0e3
	bl       Sub_0201884C             ; 02017CFC d20200eb
	add      sp, sp, #0x28            ; 02017D00 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017D04 f88fbde8
.loc_02017D08:
	mov      r1, r0                   ; 02017D08 0010a0e1
	ldrh     r1, [r1, #2]             ; 02017D0C b210d1e1
	cmp      r1, #0                   ; 02017D10 000051e3
	beq      .loc_02017D38            ; 02017D14 0700000a
	add      r0, fp, #0x500           ; 02017D18 050c8be2
	strh     r5, [r0, #0x26]          ; 02017D1C b652c0e1
	ldr      r2, [fp, #0x51c]         ; 02017D20 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017D24 1c109de5
	mov      r0, #0x100               ; 02017D28 010ca0e3
	blx      r2                       ; 02017D2C 32ff2fe1
	add      sp, sp, #0x28            ; 02017D30 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017D34 f88fbde8
.loc_02017D38:
	bl       Sub_02016B9C             ; 02017D38 97fbffeb
	add      sp, sp, #0x28            ; 02017D3C 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017D40 f88fbde8
.loc_02017D44:
	bl       Sub_02016AE0             ; 02017D44 65fbffeb
	cmp      r0, #0                   ; 02017D48 000050e3
	addeq    sp, sp, #0x28            ; 02017D4C 28d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017D50 f88fbd08
	ldr      r2, [fp, #0x51c]         ; 02017D54 1c259be5
	mov      r0, #0x19                ; 02017D58 1900a0e3
	mov      r1, r5                   ; 02017D5C 0510a0e1
	blx      r2                       ; 02017D60 32ff2fe1
	add      sp, sp, #0x28            ; 02017D64 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017D68 f88fbde8
.loc_02017D6C:
	ldrh     r0, [r0, #4]             ; 02017D6C b400d0e1
	cmp      r0, #0x16                ; 02017D70 160050e3
	addne    sp, sp, #0x28            ; 02017D74 28d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017D78 f88fbd18
	bl       CacheMpu_020076A4        ; 02017D7C 48beffeb
	add      sp, sp, #0x28            ; 02017D80 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017D84 f88fbde8
.loc_02017D88:
	ldr      r2, [fp, #0x51c]         ; 02017D88 1c259be5
	ldr      r1, [sp, #0x1c]          ; 02017D8C 1c109de5
	mov      r0, #0x100               ; 02017D90 010ca0e3
	blx      r2                       ; 02017D94 32ff2fe1
	add      sp, sp, #0x28            ; 02017D98 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02017D9C f88fbde8
	.word    0x0215F9B0          ; 02017DA0
	.word    0x0215F9E0          ; 02017DA4
	.word    0x021461A4          ; 02017DA8
	; func pointer -> Sub_02017414
	.word    0x02017414          ; 02017DAC
	; func pointer -> Sub_020173B4
	.word    0x020173B4          ; 02017DB0


Sub_02017DB4::
; Uses multiply instructions
; Contains a loop
; arm at 0x02017DB4, 0x68 bytes
; calls: Sub_0200747C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02017DB4 10402de9
	sub      sp, sp, #8               ; 02017DB8 08d04de2
	add      r4, sp, #0               ; 02017DBC 00408de2
	mov      r0, r4                   ; 02017DC0 0400a0e1
	bl       Sub_0200747C             ; 02017DC4 acbdffeb
	mov      r1, #0                   ; 02017DC8 0010a0e3
	mov      r3, r1                   ; 02017DCC 0130a0e1
.loc_02017DD0:
	ldrb     r0, [r4, r1]             ; 02017DD0 0100d4e7
	add      r1, r1, #1               ; 02017DD4 011081e2
	cmp      r1, #6                   ; 02017DD8 060051e3
	add      r3, r3, r0               ; 02017DDC 003083e0
	blt      .loc_02017DD0            ; 02017DE0 faffffba
	ldr      r1, [pc, #0x28]          ; 02017DE4 28109fe5
	ldr      r0, [pc, #0x28]          ; 02017DE8 28009fe5
	ldr      r1, [r1]                 ; 02017DEC 001091e5
	mov      r2, #0x14                ; 02017DF0 1420a0e3
	add      r1, r3, r1               ; 02017DF4 011083e0
	rsb      r3, r1, r1, lsl #3       ; 02017DF8 813161e0
	umull    r1, r0, r3, r0           ; 02017DFC 931080e0
	lsr      r0, r0, #4               ; 02017E00 2002a0e1
	umull    r0, r1, r2, r0           ; 02017E04 920081e0
	sub      r0, r3, r0               ; 02017E08 000043e0
	add      sp, sp, #8               ; 02017E0C 08d08de2
	pop      {r4, pc}                 ; 02017E10 1080bde8
	.word    0x02FFFC3C          ; 02017E14
	.word    0xCCCCCCCD          ; 02017E18


Sub_02017E1C::
; Contains a loop
; arm at 0x02017E1C, 0x1D8 bytes
; calls: Sub_020123D8, OsDisableIrq, Memset_02007EC4, Memset_02007E90, MiCpuCopy8, Sub_02017DB4, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02017E1C f0472de9
	ldr      r4, [pc, #0x1c0]         ; 02017E20 c0419fe5
	mov      r7, r1                   ; 02017E24 0170a0e1
	ldr      r1, [r4, #0x10]          ; 02017E28 101094e5
	mov      r5, r2                   ; 02017E2C 0250a0e1
	cmp      r1, #0                   ; 02017E30 000051e3
	addne    r1, r1, #0x1300          ; 02017E34 131c8112
	ldrhne   r1, [r1, #0x16]          ; 02017E38 b611d111
	mov      r4, r3                   ; 02017E3C 0340a0e1
	cmpne    r1, #0                   ; 02017E40 00005113
	movne    r0, #2                   ; 02017E44 0200a013
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02017E48 f087bd18
	add      r0, r0, #0x1f            ; 02017E4C 1f0080e2
	bic      r8, r0, #0x1f            ; 02017E50 1f80c0e3
	add      r0, r8, #0x1f            ; 02017E54 1f0088e2
	add      r0, r0, #0x1e00          ; 02017E58 1e0c80e2
	cmp      r4, #0x10000             ; 02017E5C 010854e3
	bic      sb, r0, #0x1f            ; 02017E60 1f90c0e3
	bne      .loc_02017E70            ; 02017E64 0100001a
	bl       Sub_020123D8             ; 02017E68 5ae9ffeb
	mov      r4, r0                   ; 02017E6C 0040a0e1
.loc_02017E70:
	bl       OsDisableIrq             ; 02017E70 1fbdffeb
	ldr      r3, [pc, #0x170]         ; 02017E74 70319fe5
	; ptr 0x021461A4
	ldr      r1, [pc, #0x170]         ; 02017E78 70119fe5
	mov      r2, #5                   ; 02017E7C 0520a0e3
	strh     r3, [r1, #4]             ; 02017E80 b430c1e1
	strh     r2, [r1, #6]             ; 02017E84 b620c1e1
	mov      r2, #0x28                ; 02017E88 2820a0e3
	strh     r2, [r1, #2]             ; 02017E8C b220c1e1
	strh     r2, [r1]                 ; 02017E90 b020c1e1
	mov      r6, #1                   ; 02017E94 0160a0e3
	ldr      r2, [sp, #0x20]          ; 02017E98 20209de5
	ldr      r3, [pc, #0x144]         ; 02017E9C 44319fe5
	str      r6, [r1, #8]             ; 02017EA0 086081e5
	strh     r2, [r3]                 ; 02017EA4 b020c3e1
	str      r8, [r3, #0xc]           ; 02017EA8 0c8083e5
	mov      r6, #0                   ; 02017EAC 0060a0e3
	mov      sl, r0                   ; 02017EB0 00a0a0e1
	mov      r0, r6                   ; 02017EB4 0600a0e1
	mov      r1, r8                   ; 02017EB8 0810a0e1
	mov      r2, #0x1e00              ; 02017EBC 1e2ca0e3
	str      sb, [r3, #0x10]          ; 02017EC0 109083e5
	bl       Memset_02007EC4          ; 02017EC4 febfffeb
	mov      r0, r6                   ; 02017EC8 0600a0e1
	mov      r1, sb                   ; 02017ECC 0910a0e1
	mov      r2, #0x1340              ; 02017ED0 4d2da0e3
	bl       Memset_02007E90          ; 02017ED4 edbfffeb
	ldrb     r0, [r7, #1]             ; 02017ED8 0100d7e5
	add      r2, r8, #0x530           ; 02017EDC 532e88e2
	cmp      r0, #0                   ; 02017EE0 000050e3
	ble      .loc_02017F04            ; 02017EE4 060000da
.loc_02017EE8:
	add      r0, r7, r6, lsl #1       ; 02017EE8 860087e0
	ldrh     r1, [r0, #2]             ; 02017EEC b210d0e1
	ldrb     r0, [r7, #1]             ; 02017EF0 0100d7e5
	add      r6, r6, #1               ; 02017EF4 016086e2
	strh     r1, [r2], #2             ; 02017EF8 b210c2e0
	cmp      r6, r0                   ; 02017EFC 000056e1
	blt      .loc_02017EE8            ; 02017F00 f8ffffba
.loc_02017F04:
	add      r0, r8, #0x138           ; 02017F04 4e0f88e2
	add      r3, r0, #0x400           ; 02017F08 013b80e2
	; ptr 0x021461A4
	ldr      r0, [pc, #0xdc]          ; 02017F0C dc009fe5
	mov      r6, #0                   ; 02017F10 0060a0e3
	ldr      r1, [r0, #0xc]           ; 02017F14 0c1090e5
.loc_02017F18:
	ldrh     r2, [r1]                 ; 02017F18 b020d1e1
	cmp      r2, #0                   ; 02017F1C 000052e3
	beq      .loc_02017F3C            ; 02017F20 0500000a
	add      r1, r1, #2               ; 02017F24 021081e2
	add      r6, r6, #1               ; 02017F28 016086e2
	str      r1, [r0, #0xc]           ; 02017F2C 0c1080e5
	cmp      r6, #0x10                ; 02017F30 100056e3
	strh     r2, [r3], #2             ; 02017F34 b220c3e0
	blt      .loc_02017F18            ; 02017F38 f6ffffba
.loc_02017F3C:
	mov      r0, r7                   ; 02017F3C 0700a0e1
	add      r1, sb, #0x1300          ; 02017F40 131c89e2
	mov      r2, #0x16                ; 02017F44 1620a0e3
	bl       MiCpuCopy8               ; 02017F48 6cc0ffeb
	ldrb     r0, [r7, #1]             ; 02017F4C 0100d7e5
	mov      r7, #0                   ; 02017F50 0070a0e3
	mov      r6, #1                   ; 02017F54 0160a0e3
	cmp      r0, #0xa                 ; 02017F58 0a0050e3
	addlo    r0, sb, r0, lsl #1       ; 02017F5C 80008930
	addlo    r0, r0, #0x1300          ; 02017F60 130c8032
	movlo    r1, #0                   ; 02017F64 0010a033
	strhlo   r1, [r0, #2]             ; 02017F68 b210c031
	add      r0, r8, #0x500           ; 02017F6C 050c88e2
	mov      r1, #0x100               ; 02017F70 011ca0e3
	strh     r1, [r0]                 ; 02017F74 b010c0e1
	mov      r1, #8                   ; 02017F78 0810a0e3
	strh     r1, [r0, #2]             ; 02017F7C b210c0e1
	strh     r7, [r0, #0x18]          ; 02017F80 b871c0e1
	strh     r7, [r0, #0x1a]          ; 02017F84 ba71c0e1
	strh     r6, [r0, #0x2c]          ; 02017F88 bc62c0e1
	add      r0, sb, #0x400           ; 02017F8C 010b89e2
	str      r0, [r8, #0x504]         ; 02017F90 040588e5
	strh     r7, [r8, #0xe]           ; 02017F94 be70c8e1
	strh     r7, [r8, #0x12]          ; 02017F98 b271c8e1
	strh     r6, [r8, #0x16]          ; 02017F9C b661c8e1
	strh     r7, [r8, #0x14]          ; 02017FA0 b471c8e1
	str      r5, [r8, #8]             ; 02017FA4 085088e5
	strh     r4, [r8, #0xc]           ; 02017FA8 bc40c8e1
	bl       Sub_02017DB4             ; 02017FAC 80ffffeb
	add      r0, r0, #0xc8            ; 02017FB0 c80080e2
	strh     r0, [r8, #0x18]          ; 02017FB4 b801c8e1
	mov      r0, #0xf                 ; 02017FB8 0f00a0e3
	strh     r0, [r8, #0x10]          ; 02017FBC b001c8e1
	strb     r7, [r8, #0x50c]         ; 02017FC0 0c75c8e5
	strb     r7, [r8, #0x50d]         ; 02017FC4 0d75c8e5
	add      r1, sb, #0x1300          ; 02017FC8 131c89e2
	strh     r6, [r1, #0x16]          ; 02017FCC b661c1e1
	add      r1, sb, #0x1000          ; 02017FD0 011a89e2
	mov      r0, sl                   ; 02017FD4 0a00a0e1
	str      r7, [r1, #0x31c]         ; 02017FD8 1c7381e5
	bl       OsRestoreIrq             ; 02017FDC c9bcffeb
	mov      r0, r7                   ; 02017FE0 0700a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02017FE4 f087bde8
	.word    0x0215F9B0          ; 02017FE8
	.word    0x0000FFFF          ; 02017FEC
	.word    0x021461A4          ; 02017FF0


Sub_02017FF4::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02017FF4, 0x70 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x60]          ; 02017FF4 60309fe5
	cmp      r0, r3                   ; 02017FF8 030050e1
	bhi      .loc_02018008            ; 02017FFC 0100008a
	cmp      r0, #0xe4                ; 02018000 e40050e3
	bhs      .loc_02018010            ; 02018004 0100002a
.loc_02018008:
	mov      r0, #0                   ; 02018008 0000a0e3
	bx       lr                       ; 0201800C 1eff2fe1
.loc_02018010:
	cmp      r1, #0x10                ; 02018010 100051e3
	bhi      .loc_02018020            ; 02018014 0100008a
	cmp      r1, #8                   ; 02018018 080051e3
	bhs      .loc_02018028            ; 0201801C 0100002a
.loc_02018020:
	mov      r0, #0                   ; 02018020 0000a0e3
	bx       lr                       ; 02018024 1eff2fe1
.loc_02018028:
	add      r0, r0, #0x26            ; 02018028 260080e2
	lsl      r0, r0, #2               ; 0201802C 0001a0e1
	add      r1, r1, #0x20            ; 02018030 201081e2
	add      r0, r0, #0x4a            ; 02018034 4a0080e2
	lsl      r1, r1, #2               ; 02018038 0111a0e1
	add      r3, r0, #0x100           ; 0201803C 013c80e2
	add      r0, r1, #0x70            ; 02018040 700081e2
	mla      r1, r2, r0, r3           ; 02018044 923021e0
	ldr      r0, [pc, #0x10]          ; 02018048 10009fe5
	cmp      r1, r0                   ; 0201804C 000051e1
	movlt    r0, #1                   ; 02018050 0100a0b3
	movge    r0, #0                   ; 02018054 0000a0a3
	bx       lr                       ; 02018058 1eff2fe1
	.word    0x000001FE          ; 0201805C
	.word    0x000015E0          ; 02018060


Sub_02018064::
; General logic (not yet identified)
; arm at 0x02018064, 0x94 bytes
; calls: OsDisableIrq, OsRestoreIrq, Sub_02017FF4
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02018064 f0412de9
	mov      r7, r0                   ; 02018068 0070a0e1
	mov      r6, r1                   ; 0201806C 0160a0e1
	bl       OsDisableIrq             ; 02018070 9fbcffeb
	ldr      r8, [pc, #0x78]          ; 02018074 78809fe5
	mov      r5, r0                   ; 02018078 0050a0e1
	ldr      r1, [r8, #0xc]           ; 0201807C 0c1098e5
	ldrb     r1, [r1, #0x50d]         ; 02018080 0d15d1e5
	cmp      r1, #0                   ; 02018084 000051e3
	beq      .loc_02018098            ; 02018088 0200000a
	bl       OsRestoreIrq             ; 0201808C 9dbcffeb
	mov      r0, #0                   ; 02018090 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02018094 f081bde8
.loc_02018098:
	mov      r4, #8                   ; 02018098 0840a0e3
	mov      r0, r7                   ; 0201809C 0700a0e1
	mov      r1, r4                   ; 020180A0 0410a0e1
	mov      r2, r6                   ; 020180A4 0620a0e1
	bl       Sub_02017FF4             ; 020180A8 d1ffffeb
	cmp      r0, #0                   ; 020180AC 000050e3
	bne      .loc_020180C4            ; 020180B0 0300001a
	mov      r0, r5                   ; 020180B4 0500a0e1
	bl       OsRestoreIrq             ; 020180B8 92bcffeb
	mov      r0, #0                   ; 020180BC 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020180C0 f081bde8
.loc_020180C4:
	ldr      r1, [r8, #0xc]           ; 020180C4 0c1098e5
	mov      r0, r5                   ; 020180C8 0500a0e1
	strh     r6, [r1, #0x10]          ; 020180CC b061c1e1
	ldr      r1, [r8, #0xc]           ; 020180D0 0c1098e5
	add      r1, r1, #0x500           ; 020180D4 051c81e2
	strh     r7, [r1]                 ; 020180D8 b070c1e1
	ldr      r1, [r8, #0xc]           ; 020180DC 0c1098e5
	add      r1, r1, #0x500           ; 020180E0 051c81e2
	strh     r4, [r1, #2]             ; 020180E4 b240c1e1
	bl       OsRestoreIrq             ; 020180E8 86bcffeb
	mov      r0, #1                   ; 020180EC 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 020180F0 f081bde8
	.word    0x0215F9B0          ; 020180F4


CacheMpu_020180F8::
; Contains a loop
; arm at 0x020180F8, 0xCC bytes, class: cache_mpu
; calls: Thunk_02018660, Thunk_02012594, Sub_02011D08, CacheMpu_02016B40
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020180F8 38402de9
	ldr      r5, [pc, #0xbc]          ; 020180FC bc509fe5
	mov      r4, #0                   ; 02018100 0040a0e3
	ldr      r1, [r5, #0xc]           ; 02018104 0c1095e5
	mov      r0, #0x1e                ; 02018108 1e00a0e3
	add      r1, r1, #0x500           ; 0201810C 051c81e2
	strh     r4, [r1, #0x28]          ; 02018110 b842c1e1
	ldr      r1, [r5, #0xc]           ; 02018114 0c1095e5
	add      r1, r1, #0x500           ; 02018118 051c81e2
	strh     r4, [r1, #0x2a]          ; 0201811C ba42c1e1
	ldr      r1, [r5, #0xc]           ; 02018120 0c1095e5
	add      r1, r1, #0x500           ; 02018124 051c81e2
	strh     r4, [r1, #0x26]          ; 02018128 b642c1e1
	ldr      r1, [r5, #0xc]           ; 0201812C 0c1095e5
	add      r1, r1, #0x500           ; 02018130 051c81e2
	strh     r4, [r1, #0x48]          ; 02018134 b844c1e1
	bl       Thunk_02018660           ; 02018138 480100eb
	ldr      r0, [r5, #0x10]          ; 0201813C 100095e5
	add      r0, r0, #0x1000          ; 02018140 010a80e2
	ldr      r0, [r0, #0x320]         ; 02018144 200390e5
	cmp      r0, #0                   ; 02018148 000050e3
	bne      .loc_0201819C            ; 0201814C 1200001a
.loc_02018150:
	ldr      r1, [r5, #0xc]           ; 02018150 0c1095e5
	ldrh     r2, [r5]                 ; 02018154 b020d5e1
	ldr      r0, [r5, #4]             ; 02018158 040095e5
	ldr      r1, [r1, #0x508]         ; 0201815C 081591e5
	bl       Thunk_02012594           ; 02018160 0be9ffeb
	cmp      r0, #4                   ; 02018164 040050e3
	beq      .loc_02018150            ; 02018168 f8ffff0a
	cmp      r0, #2                   ; 0201816C 020050e3
	movne    r0, #8                   ; 02018170 0800a013
	popne    {r3, r4, r5, pc}         ; 02018174 3880bd18
	ldr      r4, [pc, #0x40]          ; 02018178 40409fe5
	ldr      r0, [r4, #0xc]           ; 0201817C 0c0094e5
	ldr      r0, [r0, #0x508]         ; 02018180 080590e5
	bl       Sub_02011D08             ; 02018184 dfe6ffeb
	ldr      r0, [r4, #0xc]           ; 02018188 0c0094e5
	mov      r1, #1                   ; 0201818C 0110a0e3
	strb     r1, [r0, #0x50d]         ; 02018190 0d15c0e5
	mov      r0, #0                   ; 02018194 0000a0e3
	pop      {r3, r4, r5, pc}         ; 02018198 3880bde8
.loc_0201819C:
	ldr      r0, [r5, #0xc]           ; 0201819C 0c0095e5
	ldr      r0, [r0, #0x508]         ; 020181A0 080590e5
	bl       Sub_02011D08             ; 020181A4 d7e6ffeb
	ldr      r0, [r5, #0xc]           ; 020181A8 0c0095e5
	mov      r1, #1                   ; 020181AC 0110a0e3
	strb     r1, [r0, #0x50d]         ; 020181B0 0d15c0e5
	bl       CacheMpu_02016B40        ; 020181B4 61faffeb
	mov      r0, r4                   ; 020181B8 0400a0e1
	pop      {r3, r4, r5, pc}         ; 020181BC 3880bde8
	.word    0x0215F9B0          ; 020181C0


Sub_020181C4::
; Contains a loop
; arm at 0x020181C4, 0x1D0 bytes
; calls: OsDisableIrq, Memset_02007E90, Sub_020140BC, Sub_02018D1C, Sub_02018D48, MiCpuFill8, Sub_02016490, CacheMpu_020180F8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020181C4 f8402de9
	mov      r5, r0                   ; 020181C8 0050a0e1
	bl       OsDisableIrq             ; 020181CC 48bcffeb
	ldr      r4, [pc, #0x1a8]         ; 020181D0 a8419fe5
	mov      r6, #0                   ; 020181D4 0060a0e3
	ldr      r1, [r4, #0xc]           ; 020181D8 0c1094e5
	mov      r7, r0                   ; 020181DC 0070a0e1
	strh     r5, [r1, #0x32]          ; 020181E0 b253c1e1
	ldr      r1, [r4, #0x10]          ; 020181E4 101094e5
	ldr      r2, [pc, #0x194]         ; 020181E8 94219fe5
	add      r0, r1, #0x1f            ; 020181EC 1f0081e2
	add      r0, r0, #0x7d00          ; 020181F0 7d0c80e2
	bic      r0, r0, #0x1f            ; 020181F4 1f00c0e3
	str      r0, [r4, #4]             ; 020181F8 040084e5
	add      r0, r1, #0x1000          ; 020181FC 010a81e2
	ldr      r5, [r0, #0x4e4]         ; 02018200 e45490e5
	mov      r0, r6                   ; 02018204 0600a0e1
	add      r1, r1, #0x1340          ; 02018208 4d1d81e2
	bl       Memset_02007E90          ; 0201820C 1fbfffeb
	mov      r0, r5                   ; 02018210 0500a0e1
	bl       Sub_020140BC             ; 02018214 a8efffeb
	ldr      r0, [r4, #0xc]           ; 02018218 0c0094e5
	ldr      r1, [r4, #0x10]          ; 0201821C 101094e5
	add      r0, r0, #0x500           ; 02018220 050c80e2
	ldrh     r2, [r0]                 ; 02018224 b020d0e1
	add      r0, r1, #0x1000          ; 02018228 010a81e2
	sub      r1, r2, #6               ; 0201822C 061042e2
	str      r1, [r0, #0x318]         ; 02018230 181380e5
	ldr      r0, [r4, #0xc]           ; 02018234 0c0094e5
	add      r0, r0, #0x500           ; 02018238 050c80e2
	ldrh     r0, [r0, #2]             ; 0201823C b200d0e1
	bl       Sub_02018D1C             ; 02018240 b50200eb
	ldr      r0, [r4, #0x10]          ; 02018244 100094e5
	add      r0, r0, #0x138           ; 02018248 4e0f80e2
	add      r0, r0, #0x1400          ; 0201824C 050b80e2
	bl       Sub_02018D48             ; 02018250 bc0200eb
	mov      r5, r6                   ; 02018254 0650a0e1
	mvn      r1, #0                   ; 02018258 0010e0e3
.loc_0201825C:
	ldr      r0, [r4, #0x10]          ; 0201825C 100094e5
	add      r0, r0, r6, lsl #2       ; 02018260 060180e0
	add      r0, r0, #0x1000          ; 02018264 010a80e2
	str      r5, [r0, #0x4e8]         ; 02018268 e85480e5
	ldr      r0, [r4, #0x10]          ; 0201826C 100094e5
	add      r0, r0, r6               ; 02018270 060080e0
	add      r0, r0, #0x1000          ; 02018274 010a80e2
	add      r6, r6, #1               ; 02018278 016086e2
	strb     r1, [r0, #0x526]         ; 0201827C 2615c0e5
	cmp      r6, #0xf                 ; 02018280 0f0056e3
	blt      .loc_0201825C            ; 02018284 f4ffffba
	ldr      r4, [pc, #0xf0]          ; 02018288 f0409fe5
	ldr      r2, [pc, #0xf4]          ; 0201828C f4209fe5
	ldr      r1, [r4, #0x10]          ; 02018290 101094e5
	mov      r0, r5                   ; 02018294 0500a0e1
	add      r1, r1, #0x1000          ; 02018298 011a81e2
	strb     r5, [r1, #0x524]         ; 0201829C 2455c1e5
	ldr      r1, [r4, #0x10]          ; 020182A0 101094e5
	add      r1, r1, #0x388           ; 020182A4 e21f81e2
	add      r1, r1, #0x1400          ; 020182A8 051b81e2
	bl       Memset_02007E90          ; 020182AC f7beffeb
	ldr      r0, [r4, #0x10]          ; 020182B0 100094e5
	mov      r1, r5                   ; 020182B4 0510a0e1
	add      r0, r0, #0x354           ; 020182B8 d50f80e2
	add      r0, r0, #0x1400          ; 020182BC 050b80e2
	mov      r2, #0x1e                ; 020182C0 1e20a0e3
	bl       MiCpuFill8               ; 020182C4 2fbfffeb
	ldr      r0, [r4, #0xc]           ; 020182C8 0c0094e5
	mov      r5, #1                   ; 020182CC 0150a0e3
	add      r0, r0, #0x500           ; 020182D0 050c80e2
	strh     r5, [r0, #0x24]          ; 020182D4 b452c0e1
	ldr      r0, [r4, #0xc]           ; 020182D8 0c0094e5
	; func pointer
	ldr      r2, [pc, #0xa8]          ; 020182DC a8209fe5
	; func pointer
	ldr      r1, [pc, #0xa8]          ; 020182E0 a8109fe5
	str      r2, [r0, #0x51c]         ; 020182E4 1c2580e5
	ldr      r0, [r4, #0xc]           ; 020182E8 0c0094e5
	str      r1, [r0, #0x508]         ; 020182EC 081580e5
	ldr      r1, [r4, #0xc]           ; 020182F0 0c1094e5
	add      r0, r1, #0x500           ; 020182F4 050c81e2
	ldrh     r0, [r0]                 ; 020182F8 b000d0e1
	strh     r0, [r1, #0x34]          ; 020182FC b403c1e1
	ldr      r0, [r4, #0xc]           ; 02018300 0c0094e5
	ldrh     r1, [r0, #0x34]          ; 02018304 b413d0e1
	add      r0, r0, #0x500           ; 02018308 050c80e2
	add      r1, r1, #0x23            ; 0201830C 231081e2
	bic      r1, r1, #0x1f            ; 02018310 1f10c1e3
	strh     r1, [r0, #0x18]          ; 02018314 b811c0e1
	ldr      r1, [r4, #0xc]           ; 02018318 0c1094e5
	add      r0, r1, #0x500           ; 0201831C 050c81e2
	ldrh     r0, [r0, #2]             ; 02018320 b200d0e1
	strh     r0, [r1, #0x36]          ; 02018324 b603c1e1
	ldr      r0, [r4, #0xc]           ; 02018328 0c0094e5
	ldrh     r1, [r0, #0x36]          ; 0201832C b613d0e1
	add      r0, r0, #0x500           ; 02018330 050c80e2
	add      r1, r1, #0xe             ; 02018334 0e1081e2
	rsb      r1, r1, r1, lsl #4       ; 02018338 011261e0
	add      r1, r1, #0x29            ; 0201833C 291081e2
	bic      r1, r1, #0x1f            ; 02018340 1f10c1e3
	lsl      r1, r1, #1               ; 02018344 8110a0e1
	strh     r1, [r0, #0x1a]          ; 02018348 ba11c0e1
	bl       Sub_02016490             ; 0201834C 4ff8ffeb
	bl       CacheMpu_020180F8        ; 02018350 68ffffeb
	mov      r6, r0                   ; 02018354 0060a0e1
	mov      r0, r7                   ; 02018358 0700a0e1
	bl       OsRestoreIrq             ; 0201835C e9bbffeb
	mov      r1, r5                   ; 02018360 0510a0e1
	mov      r0, #0xf                 ; 02018364 0f00a0e3
	bl       Sub_02009E34             ; 02018368 b1c6ffeb
	ldr      r1, [r4, #0x10]          ; 0201836C 101094e5
	add      r1, r1, #0x7000          ; 02018370 071a81e2
	str      r0, [r1, #0x4c8]         ; 02018374 c80481e5
	mov      r0, r6                   ; 02018378 0600a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 0201837C f880bde8
	.word    0x0215F9B0          ; 02018380
	.word    0x000069C0          ; 02018384
	.word    0x00005D40          ; 02018388
	; func pointer -> Sub_02014300
	.word    0x02014300          ; 0201838C
	; func pointer -> Sub_02016BE0
	.word    0x02016BE0          ; 02018390


Sub_02018394::
; Leaf function (calls nothing)
; arm at 0x02018394, 0x24 bytes
; called from 0 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 02018394 14109fe5
	; func pointer
	ldr      ip, [pc, #0x14]          ; 02018398 14c09fe5
	ldr      r1, [r1, #0x10]          ; 0201839C 101091e5
	mov      r2, #1                   ; 020183A0 0120a0e3
	add      r1, r1, #0x1000          ; 020183A4 011a81e2
	str      r2, [r1, #0x320]         ; 020183A8 202381e5
	bx       ip                       ; 020183AC 1cff2fe1
	.word    0x0215F9B0          ; 020183B0
	; func pointer -> Sub_020181C4
	.word    0x020181C4          ; 020183B4


CacheMpu_020183B8::
; General logic (not yet identified)
; arm at 0x020183B8, 0x38 bytes, class: cache_mpu
; calls: CacheMpu_0201260C, Sub_0201884C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020183B8 10402de9
	ldr      r0, [pc, #0x28]          ; 020183BC 28009fe5
	ldr      r0, [r0, #0xc]           ; 020183C0 0c0090e5
	ldr      r0, [r0, #0x508]         ; 020183C4 080590e5
	bl       CacheMpu_0201260C        ; 020183C8 8fe8ffeb
	mov      r4, r0                   ; 020183CC 0040a0e1
	mov      r1, r4                   ; 020183D0 0410a0e1
	mov      r0, #1                   ; 020183D4 0100a0e3
	bl       Sub_0201884C             ; 020183D8 1b0100eb
	cmp      r4, #2                   ; 020183DC 020054e3
	moveq    r4, #0                   ; 020183E0 0040a003
	mov      r0, r4                   ; 020183E4 0400a0e1
	pop      {r4, pc}                 ; 020183E8 1080bde8
	.word    0x0215F9B0          ; 020183EC


Thunk_020183F0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020183F0, 0xC bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020183F0 00c09fe5
	bx       ip                       ; 020183F4 1cff2fe1
	; func pointer -> CacheMpu_020183B8
	.word    0x020183B8          ; 020183F8


Sub_020183FC::
; General logic (not yet identified)
; arm at 0x020183FC, 0x90 bytes
; calls: OsDisableIrq, Sub_02016B9C, Sub_02018B28, Sub_02018CD4, CacheMpu_020183B8, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020183FC 70402de9
	mov      r4, #1                   ; 02018400 0140a0e3
	bl       OsDisableIrq             ; 02018404 babbffeb
	ldr      r1, [pc, #0x74]          ; 02018408 74109fe5
	mov      r5, r0                   ; 0201840C 0050a0e1
	ldr      r2, [r1, #0xc]           ; 02018410 0c2091e5
	ldrb     r0, [r2, #0x50d]         ; 02018414 0d05d2e5
	cmp      r0, #0                   ; 02018418 000050e3
	bne      .loc_0201842C            ; 0201841C 0200001a
	mov      r0, #0                   ; 02018420 0000a0e3
	bl       Sub_02016B9C             ; 02018424 dcf9ffeb
	b        .loc_02018474            ; 02018428 110000ea
.loc_0201842C:
	add      r0, r2, #0x500           ; 0201842C 050c82e2
	ldrh     r0, [r0, #0x26]          ; 02018430 b602d0e1
	cmp      r0, #0                   ; 02018434 000050e3
	bne      .loc_02018474            ; 02018438 0d00001a
	mov      r6, #0                   ; 0201843C 0060a0e3
	str      r6, [r2, #0x5e4]         ; 02018440 e46582e5
	ldr      r0, [r1, #0xc]           ; 02018444 0c0091e5
	add      r0, r0, #0x500           ; 02018448 050c80e2
	strh     r4, [r0, #0x26]          ; 0201844C b642c0e1
	bl       Sub_02018B28             ; 02018450 b40100eb
	cmp      r0, #0                   ; 02018454 000050e3
	beq      .loc_0201846C            ; 02018458 0300000a
	; func pointer
	ldr      r0, [pc, #0x24]          ; 0201845C 24009fe5
	bl       Sub_02018CD4             ; 02018460 1b0200eb
	mov      r4, r6                   ; 02018464 0640a0e1
	b        .loc_02018474            ; 02018468 010000ea
.loc_0201846C:
	bl       CacheMpu_020183B8        ; 0201846C d1ffffeb
	mov      r4, r0                   ; 02018470 0040a0e1
.loc_02018474:
	mov      r0, r5                   ; 02018474 0500a0e1
	bl       OsRestoreIrq             ; 02018478 a2bbffeb
	mov      r0, r4                   ; 0201847C 0400a0e1
	pop      {r4, r5, r6, pc}         ; 02018480 7080bde8
	.word    0x0215F9B0          ; 02018484
	; func pointer -> Thunk_020183F0
	.word    0x020183F0          ; 02018488


CacheMpu_0201848C::
; General logic (not yet identified)
; arm at 0x0201848C, 0x3C bytes, class: cache_mpu
; calls: OsDisableIrq, CacheMpu_020076A4, Sub_020183FC, OsRestoreIrq
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 0201848C 10402de9
	bl       OsDisableIrq             ; 02018490 97bbffeb
	ldr      r1, [pc, #0x28]          ; 02018494 28109fe5
	mov      r4, r0                   ; 02018498 0040a0e1
	ldr      r0, [r1, #0x10]          ; 0201849C 100091e5
	add      r0, r0, #0x1000          ; 020184A0 010a80e2
	ldr      r0, [r0, #0x320]         ; 020184A4 200390e5
	cmp      r0, #0                   ; 020184A8 000050e3
	bne      .loc_020184B4            ; 020184AC 0000001a
	bl       CacheMpu_020076A4        ; 020184B0 7bbcffeb
.loc_020184B4:
	bl       Sub_020183FC             ; 020184B4 d0ffffeb
	mov      r0, r4                   ; 020184B8 0400a0e1
	bl       OsRestoreIrq             ; 020184BC 91bbffeb
	pop      {r4, pc}                 ; 020184C0 1080bde8
	.word    0x0215F9B0          ; 020184C4


Sub_020184C8::
; Uses multiply instructions
; arm at 0x020184C8, 0x198 bytes
; calls: Sub_02012AD4, MiCpuFill8, Sub_02018D68
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020184C8 f8432de9
	mov      r8, r0                   ; 020184CC 0080a0e1
	; func pointer
	ldr      r0, [pc, #0x180]         ; 020184D0 80019fe5
	mov      r1, r8                   ; 020184D4 0810a0e1
	bl       Sub_02012AD4             ; 020184D8 7de9ffeb
	cmp      r8, #0                   ; 020184DC 000058e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020184E0 f883bd08
	cmp      r8, #0x10                ; 020184E4 100058e3
	pophs    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020184E8 f883bd28
	ldr      r4, [pc, #0x168]         ; 020184EC 68419fe5
	mov      r6, #0                   ; 020184F0 0060a0e3
	ldr      r0, [r4, #0x10]          ; 020184F4 100094e5
	sub      r7, r8, #1               ; 020184F8 017048e2
	add      r0, r0, r7, lsl #1       ; 020184FC 870080e0
	add      r0, r0, #0x1400          ; 02018500 050b80e2
	strh     r6, [r0, #0x8a]          ; 02018504 ba68c0e1
	ldr      r0, [r4, #0x10]          ; 02018508 100094e5
	mov      r5, #4                   ; 0201850C 0450a0e3
	add      r0, r0, #0xa8            ; 02018510 a80080e2
	add      r0, r0, #0x1400          ; 02018514 050b80e2
	mov      r1, r6                   ; 02018518 0610a0e1
	mov      r2, r5                   ; 0201851C 0520a0e1
	add      r0, r0, r7, lsl #2       ; 02018520 070180e0
	bl       MiCpuFill8               ; 02018524 97beffeb
	ldr      r0, [r4, #0x10]          ; 02018528 100094e5
	mov      sb, #0x16                ; 0201852C 1690a0e3
	add      r0, r0, #0x1340          ; 02018530 4d0d80e2
	mla      r0, r7, sb, r0           ; 02018534 970920e0
	mov      r1, r6                   ; 02018538 0610a0e1
	mov      r2, sb                   ; 0201853C 0920a0e1
	bl       MiCpuFill8               ; 02018540 90beffeb
	mov      r0, r8                   ; 02018544 0800a0e1
	bl       Sub_02018D68             ; 02018548 060200eb
	ldr      r0, [r4, #0x10]          ; 0201854C 100094e5
	sub      r1, sb, #0x17            ; 02018550 171049e2
	add      r0, r0, r7, lsl #1       ; 02018554 870080e0
	add      r0, r0, #0x1700          ; 02018558 170c80e2
	strh     r6, [r0, #0x54]          ; 0201855C b465c0e1
	ldr      r2, [r4, #0x10]          ; 02018560 102094e5
	add      r0, r2, r7               ; 02018564 070082e0
	add      r0, r0, #0x1500          ; 02018568 150c80e2
	ldrsb    r0, [r0, #0x26]          ; 0201856C d602d0e1
	cmp      r0, r1                   ; 02018570 010050e1
	beq      .loc_020185F4            ; 02018574 1e00000a
	and      r1, r0, #0xff            ; 02018578 ff1000e2
	add      r0, r5, #0x5d0           ; 0201857C 5d0e85e2
	mul      r0, r1, r0               ; 02018580 910000e0
	mov      r1, #1                   ; 02018584 0110a0e3
	add      r2, r2, r0               ; 02018588 002082e0
	add      r3, r2, #0x1d00          ; 0201858C 1d3c82e2
	mvn      r2, r1, lsl r8           ; 02018590 1128e0e1
	ldrh     r5, [r3, #0x4e]          ; 02018594 be54d3e1
	lsl      r2, r2, #0x10            ; 02018598 0228a0e1
	lsl      r6, r1, r8               ; 0201859C 1168a0e1
	and      r5, r5, r2, lsr #16      ; 020185A0 225805e0
	strh     r5, [r3, #0x4e]          ; 020185A4 be54c3e1
	ldr      r5, [r4, #0x10]          ; 020185A8 105094e5
	lsl      r3, r6, #0x10            ; 020185AC 0638a0e1
	add      r5, r5, r0               ; 020185B0 005085e0
	add      r5, r5, #0x1d00          ; 020185B4 1d5c85e2
	ldrh     lr, [r5, #0x50]          ; 020185B8 b0e5d5e1
	sub      ip, r1, #2               ; 020185BC 02c041e2
	mov      r6, r7                   ; 020185C0 0760a0e1
	orr      r1, lr, r3, lsr #16      ; 020185C4 23188ee1
	strh     r1, [r5, #0x50]          ; 020185C8 b015c5e1
	ldr      r1, [r4, #0x10]          ; 020185CC 101094e5
	add      r1, r1, r6               ; 020185D0 061081e0
	add      r1, r1, #0x1000          ; 020185D4 011a81e2
	strb     ip, [r1, #0x526]         ; 020185D8 26c5c1e5
	ldr      r1, [r4, #0x10]          ; 020185DC 101094e5
	add      r0, r1, r0               ; 020185E0 000081e0
	add      r0, r0, #0x1d00          ; 020185E4 1d0c80e2
	ldrh     r1, [r0, #0x4c]          ; 020185E8 bc14d0e1
	and      r1, r1, r2, lsr #16      ; 020185EC 221801e0
	strh     r1, [r0, #0x4c]          ; 020185F0 bc14c0e1
.loc_020185F4:
	ldr      r1, [pc, #0x60]          ; 020185F4 60109fe5
	mov      r4, #1                   ; 020185F8 0140a0e3
	ldr      r2, [r1, #0x10]          ; 020185FC 102091e5
	add      r0, r2, #0x1500          ; 02018600 150c82e2
	ldrh     r0, [r0, #0x36]          ; 02018604 b603d0e1
	tst      r0, r4, lsl r8           ; 02018608 140810e1
	beq      .loc_0201863C            ; 0201860C 0a00000a
	add      r0, r2, #0x1000          ; 02018610 010a82e2
	ldrb     r3, [r0, #0x535]         ; 02018614 3535d0e5
	mvn      r2, r4, lsl r8           ; 02018618 1428e0e1
	sub      r3, r3, #1               ; 0201861C 013043e2
	strb     r3, [r0, #0x535]         ; 02018620 3535c0e5
	ldr      r1, [r1, #0x10]          ; 02018624 101091e5
	lsl      r0, r2, #0x10            ; 02018628 0208a0e1
	add      r1, r1, #0x1500          ; 0201862C 151c81e2
	ldrh     r2, [r1, #0x36]          ; 02018630 b623d1e1
	and      r0, r2, r0, lsr #16      ; 02018634 200802e0
	strh     r0, [r1, #0x36]          ; 02018638 b603c1e1
.loc_0201863C:
	ldr      r0, [pc, #0x18]          ; 0201863C 18009fe5
	mov      r1, #0                   ; 02018640 0010a0e3
	ldr      r0, [r0, #0x10]          ; 02018644 100090e5
	add      r0, r0, r7, lsl #2       ; 02018648 070180e0
	add      r0, r0, #0x1000          ; 0201864C 010a80e2
	str      r1, [r0, #0x4e8]         ; 02018650 e81480e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02018654 f883bde8
	; func pointer -> Sub_02016BE0
	.word    0x02016BE0          ; 02018658
	.word    0x0215F9B0          ; 0201865C


Thunk_02018660::
; Thunk/veneer: forwards control to another routine
; arm at 0x02018660, 0x10 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #4]             ; 02018660 04109fe5
	strh     r0, [r1, #8]             ; 02018664 b800c1e1
	bx       lr                       ; 02018668 1eff2fe1
	.word    0x0215F9E0          ; 0201866C


Sub_02018670::
; General logic (not yet identified)
; arm at 0x02018670, 0x4C bytes
; calls: Sub_02012E50, Sub_0201884C
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 02018670 18402de9
	sub      sp, sp, #0xc             ; 02018674 0cd04de2
	ldrh     r4, [sp, #0x18]          ; 02018678 b841dde1
	mov      r3, r2                   ; 0201867C 0230a0e1
	mov      r2, r1                   ; 02018680 0120a0e1
	str      r4, [sp]                 ; 02018684 00408de5
	mov      r4, #1                   ; 02018688 0140a0e3
	str      r4, [sp, #4]             ; 0201868C 04408de5
	mov      r4, #3                   ; 02018690 0340a0e3
	mov      r1, #0                   ; 02018694 0010a0e3
	str      r4, [sp, #8]             ; 02018698 08408de5
	bl       Sub_02012E50             ; 0201869C ebe9ffeb
	mov      r4, r0                   ; 020186A0 0040a0e1
	mov      r1, r4                   ; 020186A4 0410a0e1
	mov      r0, #0xf                 ; 020186A8 0f00a0e3
	bl       Sub_0201884C             ; 020186AC 660000eb
	mov      r0, r4                   ; 020186B0 0400a0e1
	add      sp, sp, #0xc             ; 020186B4 0cd08de2
	pop      {r3, r4, pc}             ; 020186B8 1880bde8


Sub_020186BC::
; General logic (not yet identified)
; arm at 0x020186BC, 0xE8 bytes
; calls: Sub_02018670
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020186BC 78402de9
	sub      sp, sp, #4               ; 020186C0 04d04de2
	ldr      r5, [pc, #0xd0]          ; 020186C4 d0509fe5
	lsl      ip, r1, #0x10            ; 020186C8 01c8a0e1
	ldr      r3, [r5, #0xc]           ; 020186CC 0c3095e5
	lsl      lr, r2, #0x10            ; 020186D0 02e8a0e1
	add      r4, r3, #0x500           ; 020186D4 054c83e2
	ldrh     r6, [r4, #0x28]          ; 020186D8 b862d4e1
	mov      r1, r0                   ; 020186DC 0010a0e1
	lsr      r2, ip, #0x10            ; 020186E0 2c28a0e1
	cmp      r6, #0                   ; 020186E4 000056e3
	ldrhne   r0, [r4, #0x26]          ; 020186E8 b602d411
	lsr      r6, lr, #0x10            ; 020186EC 2e68a0e1
	cmpne    r0, #1                   ; 020186F0 01005013
	addeq    sp, sp, #4               ; 020186F4 04d08d02
	moveq    r0, #1                   ; 020186F8 0100a003
	popeq    {r3, r4, r5, r6, pc}     ; 020186FC 7880bd08
	ldrh     r0, [r4, #0x24]          ; 02018700 b402d4e1
	cmp      r0, #1                   ; 02018704 010050e3
	beq      .loc_02018718            ; 02018708 0200000a
	cmp      r0, #2                   ; 0201870C 020050e3
	beq      .loc_02018760            ; 02018710 1200000a
	b        .loc_02018790            ; 02018714 1d0000ea
.loc_02018718:
	ldrh     r0, [r4, #0x2c]          ; 02018718 bc02d4e1
	cmp      r0, #0                   ; 0201871C 000050e3
	moveq    r0, #0x3e8               ; 02018720 fa0fa003
	movne    r0, #0                   ; 02018724 0000a013
	str      r6, [sp]                 ; 02018728 00608de5
	lsl      ip, r0, #0x10            ; 0201872C 00c8a0e1
	ldr      r0, [r3, #0x508]         ; 02018730 080593e5
	lsr      r3, ip, #0x10            ; 02018734 2c38a0e1
	bl       Sub_02018670             ; 02018738 ccffffeb
	cmp      r0, #2                   ; 0201873C 020050e3
	ldreq    r1, [pc, #0x54]          ; 02018740 54109f05
	moveq    r2, #1                   ; 02018744 0120a003
	ldreq    r1, [r1, #0xc]           ; 02018748 0c109105
	add      sp, sp, #4               ; 0201874C 04d08de2
	strbeq   r2, [r1, #0x50c]         ; 02018750 0c25c105
	cmp      r0, #2                   ; 02018754 020050e3
	moveq    r0, #0                   ; 02018758 0000a003
	pop      {r3, r4, r5, r6, pc}     ; 0201875C 7880bde8
.loc_02018760:
	; func pointer
	ldr      r0, [pc, #0x38]          ; 02018760 38009fe5
	mov      r3, #0                   ; 02018764 0030a0e3
	str      r6, [sp]                 ; 02018768 00608de5
	bl       Sub_02018670             ; 0201876C bfffffeb
	cmp      r0, #2                   ; 02018770 020050e3
	ldreq    r1, [r5, #0xc]           ; 02018774 0c109505
	moveq    r2, #1                   ; 02018778 0120a003
	strbeq   r2, [r1, #0x50c]         ; 0201877C 0c25c105
	cmp      r0, #2                   ; 02018780 020050e3
	add      sp, sp, #4               ; 02018784 04d08de2
	moveq    r0, #0                   ; 02018788 0000a003
	pop      {r3, r4, r5, r6, pc}     ; 0201878C 7880bde8
.loc_02018790:
	mov      r0, #1                   ; 02018790 0100a0e3
	add      sp, sp, #4               ; 02018794 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02018798 7880bde8
	.word    0x0215F9B0          ; 0201879C
	; func pointer -> Sub_02017414
	.word    0x02017414          ; 020187A0


Sub_020187A4::
; Leaf function (calls nothing)
; arm at 0x020187A4, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020187A4 08009fe5
	ldr      r0, [r0, #0xc]           ; 020187A8 0c0090e5
	ldr      r0, [r0, #8]             ; 020187AC 080090e5
	bx       lr                       ; 020187B0 1eff2fe1
	.word    0x0215F9B0          ; 020187B4


Sub_020187B8::
; Leaf function (calls nothing)
; arm at 0x020187B8, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020187B8 08009fe5
	ldr      r0, [r0, #0xc]           ; 020187BC 0c0090e5
	ldrh     r0, [r0, #0xc]           ; 020187C0 bc00d0e1
	bx       lr                       ; 020187C4 1eff2fe1
	.word    0x0215F9B0          ; 020187C8


Sub_020187CC::
; Leaf function (calls nothing)
; arm at 0x020187CC, 0x60 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x54]          ; 020187CC 54009fe5
	mov      r2, #2                   ; 020187D0 0220a0e3
	ldr      r1, [r0, #0xc]           ; 020187D4 0c1090e5
	mov      r3, #1                   ; 020187D8 0130a0e3
	ldrh     r0, [r1, #0x12]          ; 020187DC b201d1e1
	mov      ip, #4                   ; 020187E0 04c0a0e3
	cmp      r0, #0                   ; 020187E4 000050e3
	ldrh     r0, [r1, #0xe]           ; 020187E8 be00d1e1
	moveq    r2, #0                   ; 020187EC 0020a003
	cmp      r0, #0                   ; 020187F0 000050e3
	ldrh     r0, [r1, #0x14]          ; 020187F4 b401d1e1
	moveq    r3, #0                   ; 020187F8 0030a003
	cmp      r0, #0                   ; 020187FC 000050e3
	ldrh     r0, [r1, #0x16]          ; 02018800 b601d1e1
	moveq    ip, #0                   ; 02018804 00c0a003
	mov      r1, #8                   ; 02018808 0810a0e3
	cmp      r0, #0                   ; 0201880C 000050e3
	orr      r0, r3, r2               ; 02018810 020083e1
	moveq    r1, #0                   ; 02018814 0010a003
	orr      r0, ip, r0               ; 02018818 00008ce1
	orr      r0, r1, r0               ; 0201881C 000081e1
	and      r0, r0, #0xff            ; 02018820 ff0000e2
	bx       lr                       ; 02018824 1eff2fe1
	.word    0x0215F9B0          ; 02018828


Sub_0201882C::
; Leaf function (calls nothing)
; arm at 0x0201882C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0201882C 14009fe5
	ldr      r0, [r0, #0xc]           ; 02018830 0c0090e5
	ldrb     r0, [r0, #0x50d]         ; 02018834 0d05d0e5
	cmp      r0, #1                   ; 02018838 010050e3
	moveq    r0, #1                   ; 0201883C 0100a003
	movne    r0, #0                   ; 02018840 0000a013
	bx       lr                       ; 02018844 1eff2fe1
	.word    0x0215F9B0          ; 02018848


Sub_0201884C::
; Leaf function (calls nothing)
; arm at 0x0201884C, 0x38 bytes
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 0201884C 08402de9
	cmp      r1, #2                   ; 02018850 020051e3
	cmpne    r1, #0                   ; 02018854 00005113
	popeq    {r3, pc}                 ; 02018858 0880bd08
	ldr      r2, [pc, #0x1c]          ; 0201885C 1c209fe5
	strh     r0, [sp]                 ; 02018860 b000cde1
	ldr      r0, [r2, #0xc]           ; 02018864 0c0092e5
	strh     r1, [sp, #2]             ; 02018868 b210cde1
	ldr      r2, [r0, #0x51c]         ; 0201886C 1c2590e5
	add      r1, sp, #0               ; 02018870 00108de2
	mov      r0, #0xff                ; 02018874 ff00a0e3
	blx      r2                       ; 02018878 32ff2fe1
	pop      {r3, pc}                 ; 0201887C 0880bde8
	.word    0x0215F9B0          ; 02018880


Sub_02018884::
; Leaf function (calls nothing)
; arm at 0x02018884, 0x14 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 02018884 08c09fe5
	mov      r1, #0                   ; 02018888 0010a0e3
	mov      r2, #0x70                ; 0201888C 7020a0e3
	bx       ip                       ; 02018890 1cff2fe1
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 02018894


CacheMpu_02018898::
; Contains a loop
; arm at 0x02018898, 0x68 bytes, class: cache_mpu
; calls: OsDisableIrq, CacheMpu_020076A4, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02018898 f8432de9
	mov      r4, r0                   ; 0201889C 0040a0e1
	mov      sb, r1                   ; 020188A0 0190a0e1
	mov      r8, r2                   ; 020188A4 0280a0e1
	mov      r7, r3                   ; 020188A8 0370a0e1
	bl       OsDisableIrq             ; 020188AC 90baffeb
	add      r6, r4, #0x30            ; 020188B0 306084e2
	mov      r5, r0                   ; 020188B4 0050a0e1
	add      r4, r4, #0x70            ; 020188B8 704084e2
.loc_020188BC:
	cmp      r6, r4                   ; 020188BC 040056e1
	blo      .loc_020188C8            ; 020188C0 0000003a
	bl       CacheMpu_020076A4        ; 020188C4 76bbffeb
.loc_020188C8:
	ldr      r0, [r6, #0xc]           ; 020188C8 0c0096e5
	cmp      r0, #0                   ; 020188CC 000050e3
	bne      .loc_020188EC            ; 020188D0 0500001a
	str      sb, [r6]                 ; 020188D4 009086e5
	str      r8, [r6, #4]             ; 020188D8 048086e5
	ldr      r0, [sp, #0x20]          ; 020188DC 20009de5
	str      r7, [r6, #8]             ; 020188E0 087086e5
	str      r0, [r6, #0xc]           ; 020188E4 0c0086e5
	b        .loc_020188F4            ; 020188E8 010000ea
.loc_020188EC:
	add      r6, r6, #0x10            ; 020188EC 106086e2
	b        .loc_020188BC            ; 020188F0 f1ffffea
.loc_020188F4:
	mov      r0, r5                   ; 020188F4 0500a0e1
	bl       OsRestoreIrq             ; 020188F8 82baffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020188FC f883bde8


Sub_02018900::
; Contains a loop
; arm at 0x02018900, 0x98 bytes
; calls: OsDisableIrq, MiCpuCopy8, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 02018900 f8432de9
	mov      sb, r0                   ; 02018904 0090a0e1
	mov      r8, r1                   ; 02018908 0180a0e1
	mov      r7, r2                   ; 0201890C 0270a0e1
	mov      r6, r3                   ; 02018910 0360a0e1
	mov      r4, #0                   ; 02018914 0040a0e3
	bl       OsDisableIrq             ; 02018918 75baffeb
	add      r2, sb, #0x30            ; 0201891C 302089e2
	add      r1, sb, #0x70            ; 02018920 701089e2
	mov      r5, r0                   ; 02018924 0050a0e1
	cmp      r2, r1                   ; 02018928 010052e1
	bhs      .loc_02018988            ; 0201892C 1500002a
.loc_02018930:
	ldr      r0, [r2, #0xc]           ; 02018930 0c0092e5
	cmp      r0, #2                   ; 02018934 020050e3
	blo      .loc_0201897C            ; 02018938 0f00003a
	ldr      r0, [r2]                 ; 0201893C 000092e5
	subs     r0, r8, r0               ; 02018940 000058e0
	bmi      .loc_0201897C            ; 02018944 0c00004a
	ldr      r3, [r2, #4]             ; 02018948 043092e5
	add      ip, r0, r6               ; 0201894C 06c080e0
	cmp      ip, r3                   ; 02018950 03005ce1
	bhi      .loc_0201897C            ; 02018954 0800008a
	ldr      r3, [r2, #8]             ; 02018958 083092e5
	mov      r1, r7                   ; 0201895C 0710a0e1
	mov      r2, r6                   ; 02018960 0620a0e1
	add      r0, r3, r0               ; 02018964 000083e0
	bl       MiCpuCopy8               ; 02018968 e4bdffeb
	mov      r0, #0                   ; 0201896C 0000a0e3
	str      r0, [sb]                 ; 02018970 000089e5
	mov      r4, #1                   ; 02018974 0140a0e3
	b        .loc_02018988            ; 02018978 020000ea
.loc_0201897C:
	add      r2, r2, #0x10            ; 0201897C 102082e2
	cmp      r2, r1                   ; 02018980 010052e1
	blo      .loc_02018930            ; 02018984 e9ffff3a
.loc_02018988:
	mov      r0, r5                   ; 02018988 0500a0e1
	bl       OsRestoreIrq             ; 0201898C 5dbaffeb
	mov      r0, r4                   ; 02018990 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02018994 f883bde8


Sub_02018998::
; Contains a loop
; arm at 0x02018998, 0x110 bytes
; calls: OsDisableIrq, Sub_02005884, Sub_020056AC, OsRestoreIrq, Thunk_0200592C, Sub_020054BC
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02018998 f8402de9
	mov      r7, r0                   ; 0201899C 0070a0e1
.loc_020189A0:
	bl       OsDisableIrq             ; 020189A0 53baffeb
	ldr      r1, [r7, #0xc0]          ; 020189A4 c01097e5
	mov      r5, r0                   ; 020189A8 0050a0e1
	cmp      r1, #0                   ; 020189AC 000051e3
	bne      .loc_020189D8            ; 020189B0 0800001a
	mov      r4, #0                   ; 020189B4 0040a0e3
.loc_020189B8:
	mov      r0, r7                   ; 020189B8 0700a0e1
	mov      r1, r4                   ; 020189BC 0410a0e1
	bl       Sub_02005884             ; 020189C0 afb3ffeb
	mov      r0, r4                   ; 020189C4 0400a0e1
	bl       Sub_020056AC             ; 020189C8 37b3ffeb
	ldr      r0, [r7, #0xc0]          ; 020189CC c00097e5
	cmp      r0, #0                   ; 020189D0 000050e3
	beq      .loc_020189B8            ; 020189D4 f7ffff0a
.loc_020189D8:
	ldr      r0, [r7, #0xc0]          ; 020189D8 c00097e5
	mov      r4, r0                   ; 020189DC 0040a0e1
	ldr      r1, [r0]                 ; 020189E0 001090e5
	mov      r0, r7                   ; 020189E4 0700a0e1
	str      r1, [r7, #0xc0]          ; 020189E8 c01087e5
	ldr      r1, [r4, #4]             ; 020189EC 041094e5
	lsr      r1, r1, #1               ; 020189F0 a110a0e1
	bl       Sub_02005884             ; 020189F4 a2b3ffeb
	mov      r0, r5                   ; 020189F8 0500a0e1
	bl       OsRestoreIrq             ; 020189FC 41baffeb
	ldr      r1, [r4, #8]             ; 02018A00 081094e5
	cmp      r1, #0                   ; 02018A04 000051e3
	beq      .loc_02018A14            ; 02018A08 0100000a
	mov      r0, r4                   ; 02018A0C 0400a0e1
	blx      r1                       ; 02018A10 31ff2fe1
.loc_02018A14:
	bl       OsDisableIrq             ; 02018A14 36baffeb
	mov      r5, r0                   ; 02018A18 0050a0e1
	mov      r0, r7                   ; 02018A1C 0700a0e1
	ldr      r6, [r4, #0xc]           ; 02018A20 0c6094e5
	bl       Thunk_0200592C           ; 02018A24 c0b3ffeb
	ldr      r1, [r7, #0xc0]          ; 02018A28 c01097e5
	cmp      r1, #0                   ; 02018A2C 000051e3
	moveq    r1, #0                   ; 02018A30 0010a003
	beq      .loc_02018A54            ; 02018A34 0600000a
	ldr      r1, [r7, #0xc0]          ; 02018A38 c01097e5
	ldr      r1, [r1, #4]             ; 02018A3C 041091e5
	cmp      r0, r1, lsr #1           ; 02018A40 a10050e1
	ldrlo    r1, [r7, #0xc0]          ; 02018A44 c0109735
	ldrlo    r1, [r1, #4]             ; 02018A48 04109135
	lsrlo    r1, r1, #1               ; 02018A4C a110a031
	movhs    r1, r0                   ; 02018A50 0010a021
.loc_02018A54:
	cmp      r1, r0                   ; 02018A54 000051e1
	beq      .loc_02018A64            ; 02018A58 0100000a
	mov      r0, r7                   ; 02018A5C 0700a0e1
	bl       Sub_02005884             ; 02018A60 87b3ffeb
.loc_02018A64:
	mov      r0, #0                   ; 02018A64 0000a0e3
	str      r0, [r4]                 ; 02018A68 000084e5
	ldr      r0, [r4, #4]             ; 02018A6C 040094e5
	cmp      r6, #0                   ; 02018A70 000056e3
	bic      r0, r0, #1               ; 02018A74 0100c0e3
	str      r0, [r4, #4]             ; 02018A78 040084e5
	beq      .loc_02018A88            ; 02018A7C 0100000a
	mov      r0, r4                   ; 02018A80 0400a0e1
	blx      r6                       ; 02018A84 36ff2fe1
.loc_02018A88:
	add      r0, r7, #0xc4            ; 02018A88 c40087e2
	cmp      r4, r0                   ; 02018A8C 000054e1
	beq      .loc_02018AA0            ; 02018A90 0200000a
	mov      r0, r5                   ; 02018A94 0500a0e1
	bl       OsRestoreIrq             ; 02018A98 1abaffeb
	b        .loc_020189A0            ; 02018A9C bfffffea
.loc_02018AA0:
	bl       Sub_020054BC             ; 02018AA0 85b2ffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02018AA4 f880bde8


Sub_02018AA8::
; General logic (not yet identified)
; arm at 0x02018AA8, 0x80 bytes
; calls: OsDisableIrq, Sub_02018B44, Sub_020053CC, Sub_02005764, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02018AA8 70402de9
	sub      sp, sp, #8               ; 02018AAC 08d04de2
	mov      r5, r0                   ; 02018AB0 0050a0e1
	mov      r6, r1                   ; 02018AB4 0160a0e1
	bl       OsDisableIrq             ; 02018AB8 0dbaffeb
	ldr      r1, [pc, #0x5c]          ; 02018ABC 5c109fe5
	mov      r4, r0                   ; 02018AC0 0040a0e1
	ldr      r0, [r1]                 ; 02018AC4 000091e5
	cmp      r0, #0                   ; 02018AC8 000050e3
	bne      .loc_02018B10            ; 02018ACC 0f00001a
	add      r0, r5, #0xc4            ; 02018AD0 c40085e2
	str      r5, [r1]                 ; 02018AD4 005081e5
	bl       Sub_02018B44             ; 02018AD8 190000eb
	sub      r0, r6, #0xe4            ; 02018ADC e40046e2
	mov      lr, #0                   ; 02018AE0 00e0a0e3
	bic      ip, r0, #3               ; 02018AE4 03c0c0e3
	add      r3, r5, #0xe4            ; 02018AE8 e43085e2
	str      lr, [r5, #0xc0]          ; 02018AEC c0e085e5
	; func pointer
	ldr      r1, [pc, #0x2c]          ; 02018AF0 2c109fe5
	mov      r0, r5                   ; 02018AF4 0500a0e1
	mov      r2, r5                   ; 02018AF8 0520a0e1
	add      r3, r3, ip               ; 02018AFC 0c3083e0
	stm      sp, {ip, lr}             ; 02018B00 00508de8
	bl       Sub_020053CC             ; 02018B04 30b2ffeb
	mov      r0, r5                   ; 02018B08 0500a0e1
	bl       Sub_02005764             ; 02018B0C 14b3ffeb
.loc_02018B10:
	mov      r0, r4                   ; 02018B10 0400a0e1
	bl       OsRestoreIrq             ; 02018B14 fbb9ffeb
	add      sp, sp, #8               ; 02018B18 08d08de2
	pop      {r4, r5, r6, pc}         ; 02018B1C 7080bde8
	.word    0x0215FA24          ; 02018B20
	; func pointer -> Sub_02018998
	.word    0x02018998          ; 02018B24


Sub_02018B28::
; Leaf function (calls nothing)
; arm at 0x02018B28, 0x1C bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02018B28 10009fe5
	ldr      r0, [r0]                 ; 02018B2C 000090e5
	cmp      r0, #0                   ; 02018B30 000050e3
	movne    r0, #1                   ; 02018B34 0100a013
	moveq    r0, #0                   ; 02018B38 0000a003
	bx       lr                       ; 02018B3C 1eff2fe1
	.word    0x0215FA24          ; 02018B40


Sub_02018B44::
; Leaf function (calls nothing)
; arm at 0x02018B44, 0x14 bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 02018B44 08c09fe5
	mov      r1, #0                   ; 02018B48 0010a0e3
	mov      r2, #0x20                ; 02018B4C 2020a0e3
	bx       ip                       ; 02018B50 1cff2fe1
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 02018B54


Sub_02018B58::
; Leaf function (calls nothing)
; arm at 0x02018B58, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r0, #4]             ; 02018B58 040090e5
	lsl      r0, r0, #0x1f            ; 02018B5C 800fa0e1
	lsrs     r0, r0, #0x1f            ; 02018B60 a00fb0e1
	movne    r0, #1                   ; 02018B64 0100a013
	moveq    r0, #0                   ; 02018B68 0000a003
	bx       lr                       ; 02018B6C 1eff2fe1


Sub_02018B70::
; Contains a loop
; arm at 0x02018B70, 0x164 bytes
; calls: Sub_02018B28, Thunk_0200592C, OsDisableIrq, Sub_02005764, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02018B70 f0412de9
	ldr      r4, [pc, #0x154]         ; 02018B74 54419fe5
	mov      r8, r0                   ; 02018B78 0080a0e1
	ldr      r4, [r4]                 ; 02018B7C 004094e5
	mov      r7, r1                   ; 02018B80 0170a0e1
	mov      r5, r2                   ; 02018B84 0250a0e1
	mov      r6, r3                   ; 02018B88 0360a0e1
	bl       Sub_02018B28             ; 02018B8C e5ffffeb
	cmp      r0, #0                   ; 02018B90 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02018B94 f081bd08
	ldr      r0, [r8, #4]             ; 02018B98 040098e5
	lsl      r0, r0, #0x1f            ; 02018B9C 800fa0e1
	lsrs     r0, r0, #0x1f            ; 02018BA0 a00fb0e1
	popne    {r4, r5, r6, r7, r8, pc} ; 02018BA4 f081bd18
	cmp      r6, #0x1f                ; 02018BA8 1f0056e3
	bls      .loc_02018BF4            ; 02018BAC 1000009a
	mov      r0, r4                   ; 02018BB0 0400a0e1
	bl       Thunk_0200592C           ; 02018BB4 5cb3ffeb
	cmp      r6, #0x20                ; 02018BB8 200056e3
	bne      .loc_02018BD0            ; 02018BBC 0300001a
	sub      r6, r0, #1               ; 02018BC0 016040e2
	cmp      r0, #0                   ; 02018BC4 000050e3
	moveq    r6, #0                   ; 02018BC8 0060a003
	b        .loc_02018BF4            ; 02018BCC 080000ea
.loc_02018BD0:
	cmp      r6, #0x21                ; 02018BD0 210056e3
	bne      .loc_02018BE8            ; 02018BD4 0300001a
	add      r6, r0, #1               ; 02018BD8 016080e2
	cmp      r0, #0x1f                ; 02018BDC 1f0050e3
	movhs    r6, #0x1f                ; 02018BE0 1f60a023
	b        .loc_02018BF4            ; 02018BE4 020000ea
.loc_02018BE8:
	cmp      r6, #0x22                ; 02018BE8 220056e3
	moveq    r6, r0                   ; 02018BEC 0060a001
	movne    r6, #0x1f                ; 02018BF0 1f60a013
.loc_02018BF4:
	bl       OsDisableIrq             ; 02018BF4 beb9ffeb
	ldr      r1, [r8, #4]             ; 02018BF8 041098e5
	str      r5, [r8, #0xc]           ; 02018BFC 0c5088e5
	bic      r1, r1, #1               ; 02018C00 0110c1e3
	orr      r1, r1, #1               ; 02018C04 011081e3
	and      r1, r1, #1               ; 02018C08 011001e2
	orr      r1, r1, r6, lsl #1       ; 02018C0C 861081e1
	mov      r5, r0                   ; 02018C10 0050a0e1
	str      r7, [r8, #8]             ; 02018C14 087088e5
	str      r1, [r8, #4]             ; 02018C18 041088e5
	ldr      r1, [r4, #0xc0]          ; 02018C1C c01094e5
	add      r0, r4, #0xc4            ; 02018C20 c40084e2
	cmp      r1, #0                   ; 02018C24 000051e3
	bne      .loc_02018C4C            ; 02018C28 0700001a
	cmp      r8, r0                   ; 02018C2C 000058e1
	ldreq    r0, [pc, #0x98]          ; 02018C30 98009f05
	moveq    r1, #0                   ; 02018C34 0010a003
	streq    r1, [r0]                 ; 02018C38 00108005
	mov      r0, r4                   ; 02018C3C 0400a0e1
	str      r8, [r4, #0xc0]          ; 02018C40 c08084e5
	bl       Sub_02005764             ; 02018C44 c6b2ffeb
	b        .loc_02018CC4            ; 02018C48 1d0000ea
.loc_02018C4C:
	cmp      r8, r0                   ; 02018C4C 000058e1
	ldr      r1, [r4, #0xc0]          ; 02018C50 c01094e5
	bne      .loc_02018C88            ; 02018C54 0b00001a
	ldr      r0, [r1]                 ; 02018C58 000091e5
	cmp      r0, #0                   ; 02018C5C 000050e3
	beq      .loc_02018C74            ; 02018C60 0300000a
.loc_02018C64:
	mov      r1, r0                   ; 02018C64 0010a0e1
	ldr      r0, [r0]                 ; 02018C68 000090e5
	cmp      r0, #0                   ; 02018C6C 000050e3
	bne      .loc_02018C64            ; 02018C70 fbffff1a
.loc_02018C74:
	ldr      r0, [pc, #0x54]          ; 02018C74 54009fe5
	str      r8, [r1]                 ; 02018C78 008081e5
	mov      r1, #0                   ; 02018C7C 0010a0e3
	str      r1, [r0]                 ; 02018C80 001080e5
	b        .loc_02018CC4            ; 02018C84 0e0000ea
.loc_02018C88:
	ldr      r0, [r1, #4]             ; 02018C88 040091e5
	cmp      r6, r0, lsr #1           ; 02018C8C a00056e1
	bhs      .loc_02018CA4            ; 02018C90 0300002a
	str      r8, [r4, #0xc0]          ; 02018C94 c08084e5
	str      r1, [r8]                 ; 02018C98 001088e5
	b        .loc_02018CC4            ; 02018C9C 080000ea
.loc_02018CA0:
	mov      r1, r2                   ; 02018CA0 0210a0e1
.loc_02018CA4:
	ldr      r2, [r1]                 ; 02018CA4 002091e5
	cmp      r2, #0                   ; 02018CA8 000052e3
	beq      .loc_02018CBC            ; 02018CAC 0200000a
	ldr      r0, [r2, #4]             ; 02018CB0 040092e5
	cmp      r6, r0, lsr #1           ; 02018CB4 a00056e1
	bhs      .loc_02018CA0            ; 02018CB8 f8ffff2a
.loc_02018CBC:
	str      r2, [r8]                 ; 02018CBC 002088e5
	str      r8, [r1]                 ; 02018CC0 008081e5
.loc_02018CC4:
	mov      r0, r5                   ; 02018CC4 0500a0e1
	bl       OsRestoreIrq             ; 02018CC8 8eb9ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02018CCC f081bde8
	.word    0x0215FA24          ; 02018CD0


Sub_02018CD4::
; General logic (not yet identified)
; arm at 0x02018CD4, 0x48 bytes
; calls: OsDisableIrq, Sub_02018B28, Sub_02018B70, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02018CD4 38402de9
	mov      r5, r0                   ; 02018CD8 0050a0e1
	bl       OsDisableIrq             ; 02018CDC 84b9ffeb
	mov      r4, r0                   ; 02018CE0 0040a0e1
	bl       Sub_02018B28             ; 02018CE4 8fffffeb
	cmp      r0, #0                   ; 02018CE8 000050e3
	beq      .loc_02018D0C            ; 02018CEC 0600000a
	ldr      r0, [pc, #0x20]          ; 02018CF0 20009fe5
	mov      r1, #0                   ; 02018CF4 0010a0e3
	ldr      r0, [r0]                 ; 02018CF8 000090e5
	mov      r2, r5                   ; 02018CFC 0520a0e1
	mov      r3, r1                   ; 02018D00 0130a0e1
	add      r0, r0, #0xc4            ; 02018D04 c40080e2
	bl       Sub_02018B70             ; 02018D08 98ffffeb
.loc_02018D0C:
	mov      r0, r4                   ; 02018D0C 0400a0e1
	bl       OsRestoreIrq             ; 02018D10 7cb9ffeb
	pop      {r3, r4, r5, pc}         ; 02018D14 3880bde8
	.word    0x0215FA24          ; 02018D18


Sub_02018D1C::
; General logic (not yet identified)
; arm at 0x02018D1C, 0x2C bytes
; calls: MathSdivSoft
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02018D1C 38402de9
	ldr      r4, [pc, #0x1c]          ; 02018D20 1c409fe5
	sub      r1, r0, #2               ; 02018D24 021040e2
	mov      r5, #0x1e                ; 02018D28 1e50a0e3
	mov      r0, r5                   ; 02018D2C 0500a0e1
	str      r1, [r4, #8]             ; 02018D30 081084e5
	bl       MathSdivSoft             ; 02018D34 8b2c00eb
	str      r0, [r4, #0xc]           ; 02018D38 0c0084e5
	str      r5, [r4, #0x10]          ; 02018D3C 105084e5
	pop      {r3, r4, r5, pc}         ; 02018D40 3880bde8
	.word    0x0215FA28          ; 02018D44


Sub_02018D48::
; Leaf function (calls nothing)
; arm at 0x02018D48, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x10]          ; 02018D48 10309fe5
	; func pointer
	ldr      ip, [pc, #0x10]          ; 02018D4C 10c09fe5
	mov      r1, #0                   ; 02018D50 0010a0e3
	mov      r2, #0x21c               ; 02018D54 872fa0e3
	str      r0, [r3, #4]             ; 02018D58 040083e5
	bx       ip                       ; 02018D5C 1cff2fe1
	.word    0x0215FA28          ; 02018D60
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 02018D64


Sub_02018D68::
; General logic (not yet identified)
; arm at 0x02018D68, 0x40 bytes
; calls: MiCpuFill8
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02018D68 70402de9
	ldr      r4, [pc, #0x30]          ; 02018D6C 30409fe5
	ldr      r2, [r4, #4]             ; 02018D70 042094e5
	cmp      r2, #0                   ; 02018D74 000052e3
	popeq    {r4, r5, r6, pc}         ; 02018D78 7080bd08
	sub      r6, r0, #1               ; 02018D7C 016040e2
	mov      r5, #0                   ; 02018D80 0050a0e3
	mov      r1, r5                   ; 02018D84 0510a0e1
	add      r0, r2, r6, lsl #5       ; 02018D88 860282e0
	mov      r2, #0x1e                ; 02018D8C 1e20a0e3
	bl       MiCpuFill8               ; 02018D90 7cbcffeb
	ldr      r0, [r4, #4]             ; 02018D94 040094e5
	add      r0, r0, r6, lsl #2       ; 02018D98 060180e0
	str      r5, [r0, #0x1e0]         ; 02018D9C e05180e5
	pop      {r4, r5, r6, pc}         ; 02018DA0 7080bde8
	.word    0x0215FA28          ; 02018DA4


Sub_02018DA8::
; Leaf function (calls nothing)
; arm at 0x02018DA8, 0x78 bytes
; called from 3 known site(s)
	.arm
	ldrb     r2, [r0]                 ; 02018DA8 0020d0e5
	mov      ip, r1                   ; 02018DAC 01c0a0e1
	add      ip, ip, #1               ; 02018DB0 01c08ce2
	strb     r2, [r1]                 ; 02018DB4 0020c1e5
	cmp      r2, #6                   ; 02018DB8 060052e3
	addls    pc, pc, r2, lsl #2       ; 02018DBC 02f18f90
	b        .loc_02018E10            ; 02018DC0 120000ea
.loc_02018DC4:
	b        .loc_02018E10            ; 02018DC4 110000ea
.loc_02018DC8:
	b        .loc_02018E18            ; 02018DC8 120000ea
.loc_02018DCC:
	b        .loc_02018E18            ; 02018DCC 110000ea
.loc_02018DD0:
	b        .loc_02018E18            ; 02018DD0 100000ea
.loc_02018DD4:
	b        .loc_02018DE0            ; 02018DD4 010000ea
.loc_02018DD8:
	b        .loc_02018E18            ; 02018DD8 0e0000ea
.loc_02018DDC:
	b        .loc_02018E18            ; 02018DDC 0d0000ea
.loc_02018DE0:
	ldrh     r3, [r0, #2]             ; 02018DE0 b230d0e1
	ldrh     r1, [r0, #4]             ; 02018DE4 b410d0e1
	and      r2, r3, #0xff00          ; 02018DE8 ff2c03e2
	and      r0, r1, #0xff00          ; 02018DEC ff0c01e2
	asr      r2, r2, #8               ; 02018DF0 4224a0e1
	asr      r0, r0, #8               ; 02018DF4 4004a0e1
	strb     r3, [ip]                 ; 02018DF8 0030cce5
	strb     r2, [ip, #1]             ; 02018DFC 0120cce5
	strb     r1, [ip, #2]             ; 02018E00 0210cce5
	strb     r0, [ip, #3]             ; 02018E04 0300cce5
	add      ip, ip, #4               ; 02018E08 04c08ce2
	b        .loc_02018E18            ; 02018E0C 010000ea
.loc_02018E10:
	mov      r0, #0                   ; 02018E10 0000a0e3
	bx       lr                       ; 02018E14 1eff2fe1
.loc_02018E18:
	mov      r0, ip                   ; 02018E18 0c00a0e1
	bx       lr                       ; 02018E1C 1eff2fe1


Sub_02018E20::
; General logic (not yet identified)
; arm at 0x02018E20, 0x11C bytes
; calls: Strlen_02018FBC, MiCpuCopy8, Sub_02018F3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02018E20 f8402de9
	mov      r6, r0                   ; 02018E24 0060a0e1
	ldrb     r0, [r6]                 ; 02018E28 0000d6e5
	mov      r5, r1                   ; 02018E2C 0150a0e1
	mov      r4, r2                   ; 02018E30 0240a0e1
	strb     r0, [r5]                 ; 02018E34 0000c5e5
	cmp      r0, #7                   ; 02018E38 070050e3
	beq      .loc_02018E54            ; 02018E3C 0400000a
	cmp      r0, #8                   ; 02018E40 080050e3
	beq      .loc_02018EB4            ; 02018E44 1a00000a
	cmp      r0, #9                   ; 02018E48 090050e3
	beq      .loc_02018EE0            ; 02018E4C 2300000a
	b        .loc_02018F28            ; 02018E50 340000ea
.loc_02018E54:
	mov      r0, r4                   ; 02018E54 0400a0e1
	bl       Strlen_02018FBC          ; 02018E58 570000eb
	cmp      r0, #0                   ; 02018E5C 000050e3
	ldrne    r0, [pc, #0xd0]          ; 02018E60 d0009f15
	subne    r1, r4, #1               ; 02018E64 01104412
	ldrne    r0, [r0, #4]             ; 02018E68 04009015
	addne    r0, r0, r1, lsl #5       ; 02018E6C 81028010
	popne    {r3, r4, r5, r6, r7, pc} ; 02018E70 f880bd18
	ldrb     r2, [r6, #1]             ; 02018E74 0120d6e5
	ldr      r0, [pc, #0xb8]          ; 02018E78 b8009fe5
	strb     r2, [r5, #2]             ; 02018E7C 0220c5e5
	ldr      r1, [r0, #0xc]           ; 02018E80 0c1090e5
	cmp      r2, r1                   ; 02018E84 010052e1
	movgt    r0, #0                   ; 02018E88 0000a0c3
	popgt    {r3, r4, r5, r6, r7, pc} ; 02018E8C f880bdc8
	ldr      r2, [r0, #8]             ; 02018E90 082090e5
	add      r0, r6, #2               ; 02018E94 020086e2
	add      r1, r5, #3               ; 02018E98 031085e2
	bl       MiCpuCopy8               ; 02018E9C 97bcffeb
	mov      r0, r5                   ; 02018EA0 0500a0e1
	mov      r1, r4                   ; 02018EA4 0410a0e1
	bl       Sub_02018F3C             ; 02018EA8 230000eb
	mov      r4, r0                   ; 02018EAC 0040a0e1
	b        .loc_02018F30            ; 02018EB0 1e0000ea
.loc_02018EB4:
	ldrb     r0, [r6, #1]             ; 02018EB4 0100d6e5
	add      r4, r6, #3               ; 02018EB8 034086e2
	strh     r0, [r5, #2]             ; 02018EBC b200c5e1
	ldrb     r0, [r6, #2]             ; 02018EC0 0200d6e5
	ldrh     r1, [r5, #2]             ; 02018EC4 b210d5e1
	lsl      r0, r0, #8               ; 02018EC8 0004a0e1
	and      r0, r0, #0xff00          ; 02018ECC ff0c00e2
	lsl      r0, r0, #0x10            ; 02018ED0 0008a0e1
	orr      r0, r1, r0, lsr #16      ; 02018ED4 200881e1
	strh     r0, [r5, #2]             ; 02018ED8 b200c5e1
	b        .loc_02018F30            ; 02018EDC 130000ea
.loc_02018EE0:
	ldrb     r0, [r6, #1]             ; 02018EE0 0100d6e5
	add      r4, r6, #3               ; 02018EE4 034086e2
	ldr      r7, [pc, #0x48]          ; 02018EE8 48709fe5
	strh     r0, [r5, #2]             ; 02018EEC b200c5e1
	ldrb     r1, [r6, #2]             ; 02018EF0 0210d6e5
	ldrh     r2, [r5, #2]             ; 02018EF4 b220d5e1
	mov      r0, r4                   ; 02018EF8 0400a0e1
	lsl      r1, r1, #8               ; 02018EFC 0114a0e1
	and      r1, r1, #0xff00          ; 02018F00 ff1c01e2
	lsl      r1, r1, #0x10            ; 02018F04 0118a0e1
	orr      r1, r2, r1, lsr #16      ; 02018F08 211882e1
	strh     r1, [r5, #2]             ; 02018F0C b210c5e1
	ldr      r2, [r7, #8]             ; 02018F10 082097e5
	add      r1, r5, #4               ; 02018F14 041085e2
	bl       MiCpuCopy8               ; 02018F18 78bcffeb
	ldr      r0, [r7, #8]             ; 02018F1C 080097e5
	add      r4, r4, r0               ; 02018F20 004084e0
	b        .loc_02018F30            ; 02018F24 010000ea
.loc_02018F28:
	mov      r0, #0                   ; 02018F28 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02018F2C f880bde8
.loc_02018F30:
	mov      r0, r4                   ; 02018F30 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02018F34 f880bde8
	.word    0x0215FA28          ; 02018F38


Sub_02018F3C::
; Uses multiply instructions
; arm at 0x02018F3C, 0x80 bytes
; calls: MiCpuCopy8, Strlen_02018FBC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02018F3C f8402de9
	ldr      r7, [pc, #0x70]          ; 02018F40 70709fe5
	mov      r6, r1                   ; 02018F44 0160a0e1
	ldr      r3, [r7, #4]             ; 02018F48 043097e5
	cmp      r3, #0                   ; 02018F4C 000053e3
	moveq    r0, #0                   ; 02018F50 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 02018F54 f880bd08
	ldrb     r5, [r0, #2]             ; 02018F58 0250d0e5
	ldr      r1, [r7, #0xc]           ; 02018F5C 0c1097e5
	cmp      r5, r1                   ; 02018F60 010055e1
	movgt    r0, #0                   ; 02018F64 0000a0c3
	popgt    {r3, r4, r5, r6, r7, pc} ; 02018F68 f880bdc8
	sub      r4, r6, #1               ; 02018F6C 014046e2
	ldr      r2, [r7, #8]             ; 02018F70 082097e5
	add      r1, r3, r4, lsl #5       ; 02018F74 841283e0
	mla      r1, r5, r2, r1           ; 02018F78 951221e0
	add      r0, r0, #3               ; 02018F7C 030080e2
	bl       MiCpuCopy8               ; 02018F80 5ebcffeb
	ldr      r0, [r7, #4]             ; 02018F84 040097e5
	mov      r1, #1                   ; 02018F88 0110a0e3
	add      r3, r0, #0x1e0           ; 02018F8C 1e3e80e2
	ldr      r2, [r3, r4, lsl #2]     ; 02018F90 042193e7
	mov      r0, r6                   ; 02018F94 0600a0e1
	orr      r1, r2, r1, lsl r5       ; 02018F98 111582e1
	str      r1, [r3, r4, lsl #2]     ; 02018F9C 041183e7
	bl       Strlen_02018FBC          ; 02018FA0 050000eb
	cmp      r0, #0                   ; 02018FA4 000050e3
	ldrne    r0, [r7, #4]             ; 02018FA8 04009715
	addne    r0, r0, r4, lsl #5       ; 02018FAC 84028010
	moveq    r0, #0                   ; 02018FB0 0000a003
	pop      {r3, r4, r5, r6, r7, pc} ; 02018FB4 f880bde8
	.word    0x0215FA28          ; 02018FB8


Strlen_02018FBC::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02018FBC, 0x54 bytes, class: strlen
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x48]          ; 02018FBC 48109fe5
	mov      r2, #0                   ; 02018FC0 0020a0e3
	ldr      ip, [r1, #0xc]           ; 02018FC4 0cc091e5
	cmp      ip, #0                   ; 02018FC8 00005ce3
	ble      .loc_02019004            ; 02018FCC 0c0000da
	ldr      r1, [r1, #4]             ; 02018FD0 041091e5
	sub      r0, r0, #1               ; 02018FD4 010040e2
	add      r0, r1, r0, lsl #2       ; 02018FD8 000181e0
	ldr      r3, [r0, #0x1e0]         ; 02018FDC e03190e5
	mov      r1, #1                   ; 02018FE0 0110a0e3
.loc_02018FE4:
	tst      r3, r1, lsl r2           ; 02018FE4 110213e1
	moveq    r0, #0                   ; 02018FE8 0000a003
	bxeq     lr                       ; 02018FEC 1eff2f01
	add      r0, r2, #1               ; 02018FF0 010082e2
	lsl      r0, r0, #0x10            ; 02018FF4 0008a0e1
	cmp      ip, r0, lsr #16          ; 02018FF8 20085ce1
	lsr      r2, r0, #0x10            ; 02018FFC 2028a0e1
	bgt      .loc_02018FE4            ; 02019000 f7ffffca
.loc_02019004:
	mov      r0, #1                   ; 02019004 0100a0e3
	bx       lr                       ; 02019008 1eff2fe1
	.word    0x0215FA28          ; 0201900C


Sub_02019010::
; Leaf function (calls nothing)
; arm at 0x02019010, 0x24 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x14]          ; 02019010 14109fe5
	ldr      r0, [pc, #0x14]          ; 02019014 14009fe5
	ldrh     r1, [r1]                 ; 02019018 b010d1e1
	cmp      r1, r0                   ; 0201901C 000051e1
	movne    r0, #1                   ; 02019020 0100a013
	moveq    r0, #0                   ; 02019024 0000a003
	bx       lr                       ; 02019028 1eff2fe1
	.word    0x02FFFC30          ; 0201902C
	.word    0x0000FFFF          ; 02019030


GfxMem_02019034::
; Accesses hardware: Palette RAM
; arm at 0x02019034, 0x38 bytes, class: gfx_mem
; calls: BiosCpuset_02000220, Sub_02004EC4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02019034 08402de9
	ldr      r1, [pc, #0x20]          ; 02019038 20109fe5
	mov      r3, #0                   ; 0201903C 0030a0e3
	; HW: Palette RAM
	ldr      r2, [pc, #0x1c]          ; 02019040 1c209fe5
	add      r0, sp, #0               ; 02019044 00008de2
	str      r3, [sp]                 ; 02019048 00308de5
	blx      BiosCpuset_02000220      ; 0201904C 739cfffa
	bl       Sub_02004EC4             ; 02019050 9bafffeb
	ldr      r1, [pc, #0xc]           ; 02019054 0c109fe5
	strh     r0, [r1, #6]             ; 02019058 b600c1e1
	pop      {r3, pc}                 ; 0201905C 0880bde8
	.word    0x0215FA40          ; 02019060
	; HW: Palette RAM
	.word    0x05000001          ; 02019064
	.word    0x0215FA3C          ; 02019068


Sub_0201906C::
; General logic (not yet identified)
; arm at 0x0201906C, 0x104 bytes
; calls: Sub_02019010, Sub_020191EC, Memctrl_02019170, Memctrl_020191B8, Sub_02019248
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0201906C 38402de9
	sub      sp, sp, #0x10            ; 02019070 10d04de2
	mov      r4, #1                   ; 02019074 0140a0e3
	bl       Sub_02019010             ; 02019078 e4ffffeb
	cmp      r0, #0                   ; 0201907C 000050e3
	addeq    sp, sp, #0x10            ; 02019080 10d08d02
	moveq    r0, #0                   ; 02019084 0000a003
	popeq    {r3, r4, r5, pc}         ; 02019088 3880bd08
	ldr      r5, [pc, #0xd0]          ; 0201908C d0509fe5
	ldrb     r0, [r5, #5]             ; 02019090 0500d5e5
	lsl      r0, r0, #0x1e            ; 02019094 000fa0e1
	lsr      r0, r0, #0x1f            ; 02019098 a00fa0e1
	cmp      r0, #1                   ; 0201909C 010050e3
	addeq    sp, sp, #0x10            ; 020190A0 10d08d02
	moveq    r0, #0                   ; 020190A4 0000a003
	popeq    {r3, r4, r5, pc}         ; 020190A8 3880bd08
	ldr      r0, [pc, #0xb4]          ; 020190AC b4009fe5
	add      r1, sp, #8               ; 020190B0 08108de2
	ldrh     r0, [r0, #6]             ; 020190B4 b600d0e1
	bl       Sub_020191EC             ; 020190B8 4b0000eb
	add      r0, sp, #0               ; 020190BC 00008de2
	bl       Memctrl_02019170         ; 020190C0 2a0000eb
	mov      r0, #0x8000000           ; 020190C4 0203a0e3
	ldrb     r2, [r0, #0xb2]          ; 020190C8 b220d0e5
	cmp      r2, #0x96                ; 020190CC 960052e3
	bne      .loc_020190E4            ; 020190D0 0300001a
	ldrh     r1, [r5]                 ; 020190D4 b010d5e1
	ldrh     r0, [r0, #0xbe]          ; 020190D8 be0bd0e1
	cmp      r1, r0                   ; 020190DC 000051e1
	bne      .loc_0201912C            ; 020190E0 1100001a
.loc_020190E4:
	cmp      r2, #0x96                ; 020190E4 960052e3
	beq      .loc_02019104            ; 020190E8 0500000a
	ldr      r1, [pc, #0x70]          ; 020190EC 70109fe5
	ldr      r0, [pc, #0x74]          ; 020190F0 74009fe5
	ldrh     r1, [r1]                 ; 020190F4 b010d1e1
	ldrh     r0, [r0]                 ; 020190F8 b000d0e1
	cmp      r1, r0                   ; 020190FC 000051e1
	bne      .loc_0201912C            ; 02019100 0900001a
.loc_02019104:
	ldr      r2, [pc, #0x58]          ; 02019104 58209fe5
	mov      r0, #0x8000000           ; 02019108 0203a0e3
	ldr      r1, [r2, #8]             ; 0201910C 081092e5
	ldr      r0, [r0, #0xac]          ; 02019110 ac0090e5
	cmp      r1, r0                   ; 02019114 000051e1
	beq      .loc_02019140            ; 02019118 0800000a
	ldrb     r0, [r2, #5]             ; 0201911C 0500d2e5
	lsl      r0, r0, #0x1f            ; 02019120 800fa0e1
	lsrs     r0, r0, #0x1f            ; 02019124 a00fb0e1
	beq      .loc_02019140            ; 02019128 0400000a
.loc_0201912C:
	ldr      r1, [pc, #0x30]          ; 0201912C 30109fe5
	mov      r4, #0                   ; 02019130 0040a0e3
	ldrb     r0, [r1, #5]             ; 02019134 0500d1e5
	orr      r0, r0, #2               ; 02019138 020080e3
	strb     r0, [r1, #5]             ; 0201913C 0500c1e5
.loc_02019140:
	add      r0, sp, #0               ; 02019140 00008de2
	bl       Memctrl_020191B8         ; 02019144 1b0000eb
	ldr      r0, [pc, #0x18]          ; 02019148 18009fe5
	add      r1, sp, #8               ; 0201914C 08108de2
	ldrh     r0, [r0, #6]             ; 02019150 b600d0e1
	bl       Sub_02019248             ; 02019154 3b0000eb
	mov      r0, r4                   ; 02019158 0400a0e1
	add      sp, sp, #0x10            ; 0201915C 10d08de2
	pop      {r3, r4, r5, pc}         ; 02019160 3880bde8
	.word    0x02FFFC30          ; 02019164
	.word    0x0215FA3C          ; 02019168
	.word    0x0801FFFE          ; 0201916C


Memctrl_02019170::
; Accesses hardware: EXMEMCNT
; Leaf function (calls nothing)
; arm at 0x02019170, 0x48 bytes, class: memctrl
; called from 2 known site(s)
	.arm
	; HW: EXMEMCNT
	ldr      r2, [pc, #0x3c]          ; 02019170 3c209fe5
	; HW: EXMEMCNT
	ldrh     r1, [r2]                 ; 02019174 b010d2e1
	and      r1, r1, #0xc             ; 02019178 0c1001e2
	asr      r1, r1, #2               ; 0201917C 4111a0e1
	str      r1, [r0]                 ; 02019180 001080e5
	; HW: EXMEMCNT
	ldrh     r1, [r2]                 ; 02019184 b010d2e1
	and      r1, r1, #0x10            ; 02019188 101001e2
	asr      r1, r1, #4               ; 0201918C 4112a0e1
	str      r1, [r0, #4]             ; 02019190 041080e5
	; HW: EXMEMCNT
	ldrh     r0, [r2]                 ; 02019194 b000d2e1
	bic      r0, r0, #0xc             ; 02019198 0c00c0e3
	orr      r0, r0, #0xc             ; 0201919C 0c0080e3
	; HW: EXMEMCNT
	strh     r0, [r2]                 ; 020191A0 b000c2e1
	; HW: EXMEMCNT
	ldrh     r0, [r2]                 ; 020191A4 b000d2e1
	bic      r0, r0, #0x10            ; 020191A8 1000c0e3
	; HW: EXMEMCNT
	strh     r0, [r2]                 ; 020191AC b000c2e1
	bx       lr                       ; 020191B0 1eff2fe1
	; HW: EXMEMCNT
	.word    0x04000204          ; 020191B4


Memctrl_020191B8::
; Accesses hardware: EXMEMCNT
; Leaf function (calls nothing)
; arm at 0x020191B8, 0x34 bytes, class: memctrl
; called from 2 known site(s)
	.arm
	; HW: EXMEMCNT
	ldr      r3, [pc, #0x28]          ; 020191B8 28309fe5
	ldr      r2, [r0]                 ; 020191BC 002090e5
	; HW: EXMEMCNT
	ldrh     r1, [r3]                 ; 020191C0 b010d3e1
	bic      r1, r1, #0xc             ; 020191C4 0c10c1e3
	orr      r1, r1, r2, lsl #2       ; 020191C8 021181e1
	; HW: EXMEMCNT
	strh     r1, [r3]                 ; 020191CC b010c3e1
	; HW: EXMEMCNT
	ldrh     r1, [r3]                 ; 020191D0 b010d3e1
	ldr      r2, [r0, #4]             ; 020191D4 042090e5
	bic      r0, r1, #0x10            ; 020191D8 1000c1e3
	orr      r0, r0, r2, lsl #4       ; 020191DC 020280e1
	; HW: EXMEMCNT
	strh     r0, [r3]                 ; 020191E0 b000c3e1
	bx       lr                       ; 020191E4 1eff2fe1
	; HW: EXMEMCNT
	.word    0x04000204          ; 020191E8


Sub_020191EC::
; Contains a loop
; arm at 0x020191EC, 0x54 bytes
; calls: OsDisableIrq, Thunk_02004EBC, Sub_02004E04, OsRestoreIrq, BiosWaitbyloop_0200068A
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020191EC f8402de9
	ldr      r5, [pc, #0x4c]          ; 020191F0 4c509fe5
	mov      r7, r0                   ; 020191F4 0070a0e1
	mov      r6, r1                   ; 020191F8 0160a0e1
	mov      r4, #1                   ; 020191FC 0140a0e3
.loc_02019200:
	bl       OsDisableIrq             ; 02019200 3bb8ffeb
	str      r0, [r6, #4]             ; 02019204 040086e5
	mov      r0, r5                   ; 02019208 0500a0e1
	bl       Thunk_02004EBC           ; 0201920C 2aafffeb
	ands     r0, r0, #0x40            ; 02019210 400010e2
	str      r0, [r6]                 ; 02019214 000086e5
	popne    {r3, r4, r5, r6, r7, pc} ; 02019218 f880bd18
	mov      r0, r7                   ; 0201921C 0700a0e1
	bl       Sub_02004E04             ; 02019220 f7aeffeb
	cmp      r0, #0                   ; 02019224 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02019228 f880bd08
	ldr      r0, [r6, #4]             ; 0201922C 040096e5
	bl       OsRestoreIrq             ; 02019230 34b8ffeb
	mov      r0, r4                   ; 02019234 0400a0e1
	blx      BiosWaitbyloop_0200068A  ; 02019238 129dfffb
	b        .loc_02019200            ; 0201923C efffffea


Sub_02019240::
; General logic (not yet identified)
; arm at 0x02019240, 0x8 bytes
; called from 0 known site(s)
	.arm
	pop      {r3, r4, r5, r6, r7, pc} ; 02019240 f880bde8
	.word    0x02FFFFE8          ; 02019244


Sub_02019248::
; General logic (not yet identified)
; arm at 0x02019248, 0x24 bytes
; calls: Thunk_02004DF8, OsRestoreIrq
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02019248 10402de9
	mov      r4, r1                   ; 0201924C 0140a0e1
	ldr      r1, [r4]                 ; 02019250 001094e5
	cmp      r1, #0                   ; 02019254 000051e3
	bne      .loc_02019260            ; 02019258 0000001a
	bl       Thunk_02004DF8           ; 0201925C e5aeffeb
.loc_02019260:
	ldr      r0, [r4, #4]             ; 02019260 040094e5
	bl       OsRestoreIrq             ; 02019264 27b8ffeb
	pop      {r4, pc}                 ; 02019268 1080bde8


Sub_0201926C::
; Contains a loop
; arm at 0x0201926C, 0x50 bytes
; calls: Ipc_02009E58, BiosWaitbyloop_0200068A
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0201926C f8402de9
	mov      r7, r0                   ; 02019270 0070a0e1
	mov      r1, r7                   ; 02019274 0710a0e1
	mov      r0, #0xd                 ; 02019278 0d00a0e3
	mov      r2, #0                   ; 0201927C 0020a0e3
	bl       Ipc_02009E58             ; 02019280 f4c2ffeb
	cmp      r0, #0                   ; 02019284 000050e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 02019288 f880bd08
	mov      r6, #1                   ; 0201928C 0160a0e3
	mov      r5, #0xd                 ; 02019290 0d50a0e3
	mov      r4, #0                   ; 02019294 0040a0e3
.loc_02019298:
	mov      r0, r6                   ; 02019298 0600a0e1
	blx      BiosWaitbyloop_0200068A  ; 0201929C f99cfffb
	mov      r0, r5                   ; 020192A0 0500a0e1
	mov      r1, r7                   ; 020192A4 0710a0e1
	mov      r2, r4                   ; 020192A8 0420a0e1
	bl       Ipc_02009E58             ; 020192AC e9c2ffeb
	cmp      r0, #0                   ; 020192B0 000050e3
	bne      .loc_02019298            ; 020192B4 f7ffff1a
	pop      {r3, r4, r5, r6, r7, pc} ; 020192B8 f880bde8


Sub_020192BC::
; General logic (not yet identified)
; arm at 0x020192BC, 0x90 bytes
; calls: OsDisableIrq, Sub_02019010, CacheMpu_0200665C, CacheMpu_020060E8, Thunk_02006178, CacheMpu_0200662C, CacheMpu_0200664C, CacheMpu_02006680 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020192BC 38402de9
	mov      r4, r0                   ; 020192C0 0040a0e1
	bl       OsDisableIrq             ; 020192C4 0ab8ffeb
	ldr      r1, [pc, #0x78]          ; 020192C8 78109fe5
	mov      r5, r0                   ; 020192CC 0050a0e1
	str      r4, [r1]                 ; 020192D0 004081e5
	bl       Sub_02019010             ; 020192D4 4dffffeb
	cmp      r0, #0                   ; 020192D8 000050e3
	beq      .loc_0201933C            ; 020192DC 1600000a
	mov      r1, #0x1000              ; 020192E0 011aa0e3
	cmp      r4, #0                   ; 020192E4 000054e3
	moveq    r1, #0x5000              ; 020192E8 051aa003
	mov      r0, #0xf000              ; 020192EC 0f0aa0e3
	bl       CacheMpu_0200665C        ; 020192F0 d9b4ffeb
	cmp      r4, #0                   ; 020192F4 000054e3
	mov      r4, #8                   ; 020192F8 0840a0e3
	beq      .loc_02019324            ; 020192FC 0800000a
	bl       CacheMpu_020060E8        ; 02019300 78b3ffeb
	bl       Thunk_02006178           ; 02019304 9bb3ffeb
	mov      r0, r4                   ; 02019308 0400a0e1
	bl       CacheMpu_0200662C        ; 0201930C c6b4ffeb
	mov      r0, r4                   ; 02019310 0400a0e1
	bl       CacheMpu_0200664C        ; 02019314 ccb4ffeb
	mov      r0, r4                   ; 02019318 0400a0e1
	bl       CacheMpu_02006680        ; 0201931C d7b4ffeb
	b        .loc_0201933C            ; 02019320 050000ea
.loc_02019324:
	mov      r0, r4                   ; 02019324 0400a0e1
	bl       CacheMpu_0200661C        ; 02019328 bbb4ffeb
	mov      r0, r4                   ; 0201932C 0400a0e1
	bl       CacheMpu_0200663C        ; 02019330 c1b4ffeb
	mov      r0, r4                   ; 02019334 0400a0e1
	bl       CacheMpu_02006670        ; 02019338 ccb4ffeb
.loc_0201933C:
	mov      r0, r5                   ; 0201933C 0500a0e1
	bl       OsRestoreIrq             ; 02019340 f0b7ffeb
	pop      {r3, r4, r5, pc}         ; 02019344 3880bde8
	.word    0x0215FA3C          ; 02019348


Sub_0201934C::
; Contains a loop
; arm at 0x0201934C, 0xB0 bytes
; calls: GfxMem_02019034, Thunk_02009CE0, Sub_02009E34, Sub_02009DE8, Irq_020193FC, Sub_0201968C, Sub_020192BC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0201934C 38402de9
	ldr      r4, [pc, #0x90]          ; 02019350 90409fe5
	ldr      r0, [r4, #8]             ; 02019354 080094e5
	cmp      r0, #0                   ; 02019358 000050e3
	popne    {r3, r4, r5, pc}         ; 0201935C 3880bd18
	mov      r0, #1                   ; 02019360 0100a0e3
	str      r0, [r4, #8]             ; 02019364 080084e5
	bl       GfxMem_02019034          ; 02019368 31ffffeb
	mov      r0, #0                   ; 0201936C 0000a0e3
	str      r0, [r4, #0xc]           ; 02019370 0c0084e5
	bl       Thunk_02009CE0           ; 02019374 59c2ffeb
	mov      r5, #0xd                 ; 02019378 0d50a0e3
	mov      r4, #1                   ; 0201937C 0140a0e3
.loc_02019380:
	mov      r0, r5                   ; 02019380 0500a0e1
	mov      r1, r4                   ; 02019384 0410a0e1
	bl       Sub_02009E34             ; 02019388 a9c2ffeb
	cmp      r0, #0                   ; 0201938C 000050e3
	beq      .loc_02019380            ; 02019390 faffff0a
	; func pointer
	ldr      r1, [pc, #0x50]          ; 02019394 50109fe5
	mov      r0, r5                   ; 02019398 0500a0e1
	bl       Sub_02009DE8             ; 0201939C 91c2ffeb
	bl       Irq_020193FC             ; 020193A0 150000eb
	mov      r4, #0                   ; 020193A4 0040a0e3
	mov      r0, r5                   ; 020193A8 0500a0e1
	mov      r1, r4                   ; 020193AC 0410a0e1
	bl       Sub_02009DE8             ; 020193B0 8cc2ffeb
	; func pointer
	ldr      r1, [pc, #0x34]          ; 020193B4 34109fe5
	mov      r0, r5                   ; 020193B8 0500a0e1
	bl       Sub_02009DE8             ; 020193BC 89c2ffeb
	ldr      r1, [pc, #0x20]          ; 020193C0 20109fe5
	ldr      r0, [pc, #0x28]          ; 020193C4 28009fe5
	str      r4, [r1, #0x18]          ; 020193C8 184081e5
	bl       Sub_0201968C             ; 020193CC ae0000eb
	; func pointer
	ldr      r1, [pc, #0x20]          ; 020193D0 20109fe5
	mov      r0, #0x11                ; 020193D4 1100a0e3
	bl       Sub_02009DE8             ; 020193D8 82c2ffeb
	mov      r0, r4                   ; 020193DC 0400a0e1
	bl       Sub_020192BC             ; 020193E0 b5ffffeb
	pop      {r3, r4, r5, pc}         ; 020193E4 3880bde8
	.word    0x0215FA44          ; 020193E8
	; func pointer -> CacheMpu_020195E0
	.word    0x020195E0          ; 020193EC
	; func pointer -> CacheMpu_02019608
	.word    0x02019608          ; 020193F0
	.word    0x0215FB20          ; 020193F4
	; func pointer -> Sub_02019678
	.word    0x02019678          ; 020193F8


Irq_020193FC::
; Accesses hardware: IME/IE/IF interrupt regs; POSTFLG/POWCNT
; Contains a loop
; arm at 0x020193FC, 0x1E4 bytes, class: irq
; calls: Irq_02004A54, Sub_020191EC, Memctrl_02019170, DcacheInvalidateRange, CacheMpu_020079A4, Memctrl_020191B8, Sub_02019248, Sub_0201906C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020193FC f04f2de9
	sub      sp, sp, #0x14            ; 02019400 14d04de2
	ldr      r0, [pc, #0x1ac]         ; 02019404 ac019fe5
	ldr      r1, [r0]                 ; 02019408 001090e5
	cmp      r1, #0                   ; 0201940C 000051e3
	addne    sp, sp, #0x14            ; 02019410 14d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02019414 f08fbd18
	; HW: POSTFLG/POWCNT
	ldr      r5, [pc, #0x19c]         ; 02019418 9c519fe5
	mov      r7, #1                   ; 0201941C 0170a0e3
	; HW: POSTFLG/POWCNT
	ldrh     r1, [r5]                 ; 02019420 b010d5e1
	str      r7, [r0]                 ; 02019424 007080e5
	tst      r1, #1                   ; 02019428 010011e3
	addeq    sp, sp, #0x14            ; 0201942C 14d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02019430 f08fbd08
	mov      r0, #0x40000             ; 02019434 0107a0e3
	bl       Irq_02004A54             ; 02019438 85adffeb
	sub      r1, r5, #0xf8            ; 0201943C f81045e2
	ldrh     sb, [r1]                 ; 02019440 b090d1e1
	ldr      r4, [pc, #0x174]         ; 02019444 74419fe5
	mov      r8, r0                   ; 02019448 0080a0e1
	strh     r7, [r1]                 ; 0201944C b070c1e1
	add      fp, sp, #0xc             ; 02019450 0cb08de2
	ldrh     r0, [r4, #2]             ; 02019454 b200d4e1
	mov      r1, fp                   ; 02019458 0b10a0e1
	bl       Sub_020191EC             ; 0201945C 62ffffeb
	sub      r6, r5, #0xfc            ; 02019460 fc6045e2
	ldrh     r0, [r6]                 ; 02019464 b000d6e1
	and      r0, r0, #0x8000          ; 02019468 020900e2
	asr      sl, r0, #0xf             ; 0201946C c0a7a0e1
	add      r0, sp, #4               ; 02019470 04008de2
	bl       Memctrl_02019170         ; 02019474 3dffffeb
	ldrh     r0, [r6]                 ; 02019478 b000d6e1
	ldr      r5, [pc, #0x140]         ; 0201947C 40519fe5
	mov      r1, #0x40                ; 02019480 4010a0e3
	bic      r0, r0, #0x8000          ; 02019484 0209c0e3
	strh     r0, [r6]                 ; 02019488 b000c6e1
	add      r0, r5, #0x80            ; 0201948C 800085e2
	bl       DcacheInvalidateRange    ; 02019490 21b3ffeb
	ldr      r1, [pc, #0x12c]         ; 02019494 2c119fe5
	add      r2, r5, #0x80            ; 02019498 802085e2
	mov      r3, #0x40                ; 0201949C 4030a0e3
	str      r7, [sp]                 ; 020194A0 00708de5
	mov      r0, r7                   ; 020194A4 0700a0e1
	bl       CacheMpu_020079A4        ; 020194A8 3db9ffeb
	ldrh     r1, [r6]                 ; 020194AC b010d6e1
	add      r0, sp, #4               ; 020194B0 04008de2
	bic      r1, r1, #0x8000          ; 020194B4 0219c1e3
	orr      r1, r1, sl, lsl #15      ; 020194B8 8a1781e1
	strh     r1, [r6]                 ; 020194BC b010c6e1
	bl       Memctrl_020191B8         ; 020194C0 3cffffeb
	ldrh     r0, [r4, #2]             ; 020194C4 b200d4e1
	mov      r1, fp                   ; 020194C8 0b10a0e1
	bl       Sub_02019248             ; 020194CC 5dffffeb
	ldr      r1, [pc, #0xf4]          ; 020194D0 f4109fe5
	ldrb     r0, [r1]                 ; 020194D4 0000d1e5
	cmp      r0, #0                   ; 020194D8 000050e3
	bne      .loc_020194EC            ; 020194DC 0200001a
	ldrb     r0, [r1, #-1]            ; 020194E0 010051e5
	cmp      r0, #0                   ; 020194E4 000050e3
	bne      .loc_02019550            ; 020194E8 1800001a
.loc_020194EC:
	ldr      r3, [pc, #0xd0]          ; 020194EC d0309fe5
	ldr      r4, [pc, #0xd8]          ; 020194F0 d8409fe5
	ldrh     r0, [r3, #0xbe]          ; 020194F4 be0bd3e1
	mov      r2, #0                   ; 020194F8 0020a0e3
	strh     r0, [r4]                 ; 020194FC b000c4e1
	b        .loc_02019518            ; 02019500 040000ea
.loc_02019504:
	add      r0, r3, r2               ; 02019504 020083e0
	ldrb     r1, [r0, #0xb5]          ; 02019508 b510d0e5
	add      r0, r4, r2               ; 0201950C 020084e0
	add      r2, r2, #1               ; 02019510 012082e2
	strb     r1, [r0, #2]             ; 02019514 0210c0e5
.loc_02019518:
	cmp      r2, #3                   ; 02019518 030052e3
	blt      .loc_02019504            ; 0201951C f8ffffba
	ldrh     r0, [r3, #0xb0]          ; 02019520 b00bd3e1
	strh     r0, [r4, #6]             ; 02019524 b600c4e1
	ldr      r0, [r3, #0xac]          ; 02019528 ac0093e5
	str      r0, [r4, #8]             ; 0201952C 080084e5
	bl       Sub_0201906C             ; 02019530 cdfeffeb
	cmp      r0, #0                   ; 02019534 000050e3
	mov      r2, #1                   ; 02019538 0120a0e3
	ldr      r1, [pc, #0x88]          ; 0201953C 88109fe5
	moveq    r2, #0                   ; 02019540 0020a003
	mov      r0, #1                   ; 02019544 0100a0e3
	strb     r2, [r1]                 ; 02019548 0020c1e5
	strb     r0, [r1, #-1]            ; 0201954C 010041e5
.loc_02019550:
	ldr      r0, [pc, #0x7c]          ; 02019550 7c009fe5
	ldr      r1, [pc, #0x7c]          ; 02019554 7c109fe5
	mov      r2, #0x9c                ; 02019558 9c20a0e3
	bl       Memcpy_02007ED8          ; 0201955C 5dbaffeb
	bl       CacheMpu_020060E8        ; 02019560 e0b2ffeb
	ldr      r0, [pc, #0x58]          ; 02019564 58009fe5
	add      r0, r0, #0xfe000000      ; 02019568 fe0480e2
	lsr      r0, r0, #5               ; 0201956C a002a0e1
	lsl      r0, r0, #6               ; 02019570 0003a0e1
	orr      r0, r0, #1               ; 02019574 010080e3
	bl       Sub_0201926C             ; 02019578 3bffffeb
	mov      r5, #1                   ; 0201957C 0150a0e3
	ldr      r4, [pc, #0x38]          ; 02019580 38409fe5
	b        .loc_02019590            ; 02019584 010000ea
.loc_02019588:
	mov      r0, r5                   ; 02019588 0500a0e1
	blx      BiosWaitbyloop_0200068A  ; 0201958C 3d9cfffb
.loc_02019590:
	ldrh     r0, [r4]                 ; 02019590 b000d4e1
	cmp      r0, #1                   ; 02019594 010050e3
	bne      .loc_02019588            ; 02019598 faffff1a
	; HW: IME/IE/IF interrupt regs
	ldr      r2, [pc, #0x38]          ; 0201959C 38209fe5
	mov      r0, r8                   ; 020195A0 0800a0e1
	; HW: IME/IE/IF interrupt regs
	ldrh     r1, [r2]                 ; 020195A4 b010d2e1
	; HW: IME/IE/IF interrupt regs
	strh     sb, [r2]                 ; 020195A8 b090c2e1
	bl       Irq_02004A54             ; 020195AC 28adffeb
	add      sp, sp, #0x14            ; 020195B0 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020195B4 f08fbde8
	.word    0x0215FA44          ; 020195B8
	; HW: POSTFLG/POWCNT
	.word    0x04000300          ; 020195BC
	.word    0x0215FA40          ; 020195C0
	.word    0x0215FA60          ; 020195C4
	.word    0x08000080          ; 020195C8
	.word    0x02FFFF9B          ; 020195CC
	.word    0x02FFFC30          ; 020195D0
	.word    0xFFFF0020          ; 020195D4
	.word    0x0215FA64          ; 020195D8
	; HW: IME/IE/IF interrupt regs
	.word    0x04000208          ; 020195DC


CacheMpu_020195E0::
; General logic (not yet identified)
; arm at 0x020195E0, 0x28 bytes, class: cache_mpu
; calls: CacheMpu_020076A4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020195E0 08402de9
	and      r0, r1, #0x3f            ; 020195E4 3f0001e2
	cmp      r0, #1                   ; 020195E8 010050e3
	ldreq    r0, [pc, #0x10]          ; 020195EC 10009f05
	moveq    r1, #1                   ; 020195F0 0110a003
	strheq   r1, [r0]                 ; 020195F4 b010c001
	popeq    {r3, pc}                 ; 020195F8 0880bd08
	bl       CacheMpu_020076A4        ; 020195FC 28b8ffeb
	pop      {r3, pc}                 ; 02019600 0880bde8
	.word    0x0215FA40          ; 02019604


CacheMpu_02019608::
; General logic (not yet identified)
; arm at 0x02019608, 0x5C bytes, class: cache_mpu
; calls: CacheMpu_02019664, CacheMpu_020076A4
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02019608 08402de9
	and      r0, r1, #0x3f            ; 0201960C 3f0001e2
	cmp      r0, #0x11                ; 02019610 110050e3
	bne      .loc_02019658            ; 02019614 0f00001a
	ldr      r0, [pc, #0x40]          ; 02019618 40009fe5
	ldr      r1, [r0, #0xc]           ; 0201961C 0c1090e5
	cmp      r1, #0                   ; 02019620 000051e3
	popne    {r3, pc}                 ; 02019624 0880bd18
	ldr      r1, [r0, #0x18]          ; 02019628 181090e5
	mov      r0, #0                   ; 0201962C 0000a0e3
	cmp      r1, #0                   ; 02019630 000051e3
	beq      .loc_0201963C            ; 02019634 0000000a
	blx      r1                       ; 02019638 31ff2fe1
.loc_0201963C:
	cmp      r0, #0                   ; 0201963C 000050e3
	beq      .loc_02019648            ; 02019640 0000000a
	bl       CacheMpu_02019664        ; 02019644 060000eb
.loc_02019648:
	ldr      r0, [pc, #0x10]          ; 02019648 10009fe5
	mov      r1, #1                   ; 0201964C 0110a0e3
	str      r1, [r0, #0xc]           ; 02019650 0c1080e5
	pop      {r3, pc}                 ; 02019654 0880bde8
.loc_02019658:
	bl       CacheMpu_020076A4        ; 02019658 11b8ffeb
	pop      {r3, pc}                 ; 0201965C 0880bde8
	.word    0x0215FA44          ; 02019660


CacheMpu_02019664::
; General logic (not yet identified)
; arm at 0x02019664, 0x14 bytes, class: cache_mpu
; calls: Sub_0201926C, CacheMpu_020076A4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02019664 08402de9
	mov      r0, #2                   ; 02019668 0200a0e3
	bl       Sub_0201926C             ; 0201966C fefeffeb
	bl       CacheMpu_020076A4        ; 02019670 0bb8ffeb
	pop      {r3, pc}                 ; 02019674 0880bde8


Sub_02019678::
; Leaf function (calls nothing)
; arm at 0x02019678, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02019678 08009fe5
	mov      r1, #0                   ; 0201967C 0010a0e3
	str      r1, [r0, #4]             ; 02019680 041080e5
	bx       lr                       ; 02019684 1eff2fe1
	.word    0x0215FA44          ; 02019688


Sub_0201968C::
; General logic (not yet identified)
; arm at 0x0201968C, 0x8C bytes
; calls: OsDisableIrq, Sub_02019718, Sub_020053CC, Sub_02005764, OsRestoreIrq
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0201968C 38402de9
	sub      sp, sp, #8               ; 02019690 08d04de2
	mov      r5, r0                   ; 02019694 0050a0e1
	bl       OsDisableIrq             ; 02019698 15b7ffeb
	ldr      r1, [pc, #0x64]          ; 0201969C 64109fe5
	mov      r4, r0                   ; 020196A0 0040a0e1
	ldr      r0, [r1]                 ; 020196A4 000091e5
	cmp      r0, #0                   ; 020196A8 000050e3
	bne      .loc_020196F8            ; 020196AC 1100001a
	add      r0, r5, #0xc4            ; 020196B0 c40085e2
	str      r5, [r1]                 ; 020196B4 005081e5
	bl       Sub_02019718             ; 020196B8 160000eb
	ldr      r0, [pc, #0x48]          ; 020196BC 48009fe5
	bl       Sub_02019718             ; 020196C0 140000eb
	mov      r0, #0                   ; 020196C4 0000a0e3
	str      r0, [r5, #0xc0]          ; 020196C8 c00085e5
	mov      r2, #0x400               ; 020196CC 012ba0e3
	; func pointer
	ldr      r1, [pc, #0x38]          ; 020196D0 38109fe5
	ldr      r3, [pc, #0x38]          ; 020196D4 38309fe5
	mov      r0, r5                   ; 020196D8 0500a0e1
	str      r2, [sp]                 ; 020196DC 00208de5
	mov      r2, #0x14                ; 020196E0 1420a0e3
	str      r2, [sp, #4]             ; 020196E4 04208de5
	mov      r2, r5                   ; 020196E8 0520a0e1
	bl       Sub_020053CC             ; 020196EC 36afffeb
	mov      r0, r5                   ; 020196F0 0500a0e1
	bl       Sub_02005764             ; 020196F4 1ab0ffeb
.loc_020196F8:
	mov      r0, r4                   ; 020196F8 0400a0e1
	bl       OsRestoreIrq             ; 020196FC 01b7ffeb
	add      sp, sp, #8               ; 02019700 08d08de2
	pop      {r3, r4, r5, pc}         ; 02019704 3880bde8
	.word    0x0215FC08          ; 02019708
	.word    0x0215FC0C          ; 0201970C
	; func pointer -> Sub_0201972C
	.word    0x0201972C          ; 02019710
	.word    0x02160030          ; 02019714


Sub_02019718::
; Leaf function (calls nothing)
; arm at 0x02019718, 0x14 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 02019718 08c09fe5
	mov      r1, #0                   ; 0201971C 0010a0e3
	mov      r2, #0x24                ; 02019720 2420a0e3
	bx       ip                       ; 02019724 1cff2fe1
	; func pointer -> MiCpuFill8
	.word    0x02007F88          ; 02019728


Sub_0201972C::
; Contains a loop
; arm at 0x0201972C, 0xF0 bytes
; calls: MiCpuFill8, OsDisableIrq, Sub_020056AC, OsRestoreIrq, Sub_020054BC
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0201972C f04f2de9
	sub      sp, sp, #0x24            ; 02019730 24d04de2
	mov      r4, #0                   ; 02019734 0040a0e3
	mov      r7, r0                   ; 02019738 0070a0e1
	add      r5, sp, #0               ; 0201973C 00508de2
	mov      sb, r4                   ; 02019740 0490a0e1
	mov      r8, r4                   ; 02019744 0480a0e1
	mov      fp, r4                   ; 02019748 04b0a0e1
.loc_0201974C:
	mov      r0, r5                   ; 0201974C 0500a0e1
	mov      r1, fp                   ; 02019750 0b10a0e1
	mov      r2, #0x24                ; 02019754 2420a0e3
	bl       MiCpuFill8               ; 02019758 0abaffeb
	bl       OsDisableIrq             ; 0201975C e4b6ffeb
	ldr      r1, [r7, #0xc0]          ; 02019760 c01097e5
	mov      r6, r0                   ; 02019764 0060a0e1
	cmp      r1, #0                   ; 02019768 000051e3
	bne      .loc_02019784            ; 0201976C 0400001a
.loc_02019770:
	mov      r0, r4                   ; 02019770 0400a0e1
	bl       Sub_020056AC             ; 02019774 ccafffeb
	ldr      r0, [r7, #0xc0]          ; 02019778 c00097e5
	cmp      r0, #0                   ; 0201977C 000050e3
	beq      .loc_02019770            ; 02019780 faffff0a
.loc_02019784:
	ldr      lr, [r7, #0xc0]          ; 02019784 c0e097e5
	add      ip, sp, #0               ; 02019788 00c08de2
	ldm      lr!, {r0, r1, r2, r3}    ; 0201978C 0f00bee8
	mov      sl, ip                   ; 02019790 0ca0a0e1
	stm      ip!, {r0, r1, r2, r3}    ; 02019794 0f00ace8
	ldm      lr!, {r0, r1, r2, r3}    ; 02019798 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0201979C 0f00ace8
	ldr      r1, [lr]                 ; 020197A0 00109ee5
	mov      r0, r6                   ; 020197A4 0600a0e1
	str      r1, [ip]                 ; 020197A8 00108ce5
	bl       OsRestoreIrq             ; 020197AC d5b6ffeb
	ldr      r1, [sp]                 ; 020197B0 00109de5
	cmp      r1, #0                   ; 020197B4 000051e3
	beq      .loc_020197C8            ; 020197B8 0200000a
	mov      r0, sl                   ; 020197BC 0a00a0e1
	blx      r1                       ; 020197C0 31ff2fe1
	str      r0, [sp, #8]             ; 020197C4 08008de5
.loc_020197C8:
	bl       OsDisableIrq             ; 020197C8 c9b6ffeb
	ldr      r2, [sp, #4]             ; 020197CC 04209de5
	ldr      r1, [pc, #0x40]          ; 020197D0 40109fe5
	mov      r6, r0                   ; 020197D4 0060a0e1
	strb     sb, [r1, #0x26]          ; 020197D8 2690c1e5
	cmp      r2, #0                   ; 020197DC 000052e3
	beq      .loc_020197EC            ; 020197E0 0100000a
	mov      r0, r5                   ; 020197E4 0500a0e1
	blx      r2                       ; 020197E8 32ff2fe1
.loc_020197EC:
	ldr      r0, [pc, #0x24]          ; 020197EC 24009fe5
	ldr      r0, [r0]                 ; 020197F0 000090e5
	cmp      r0, #0                   ; 020197F4 000050e3
	beq      .loc_0201980C            ; 020197F8 0300000a
	mov      r0, r6                   ; 020197FC 0600a0e1
	str      r8, [r7, #0xc0]          ; 02019800 c08087e5
	bl       OsRestoreIrq             ; 02019804 bfb6ffeb
	b        .loc_0201974C            ; 02019808 cfffffea
.loc_0201980C:
	bl       Sub_020054BC             ; 0201980C 2aafffeb
	add      sp, sp, #0x24            ; 02019810 24d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02019814 f08fbde8
	.word    0x0215FC08          ; 02019818


Sub_0201981C::
; Leaf function (calls nothing)
; arm at 0x0201981C, 0x44 bytes
; called from 4 known site(s)
	.arm
	ldr      r1, [pc, #0x30]          ; 0201981C 30109fe5
	ldr      r2, [pc, #0x30]          ; 02019820 30209fe5
	and      r1, r1, r0, lsr #1       ; 02019824 a01001e0
	sub      r0, r0, r1               ; 02019828 010040e0
	and      r1, r0, r2               ; 0201982C 021000e0
	and      r0, r2, r0, lsr #2       ; 02019830 200102e0
	add      r1, r1, r0               ; 02019834 001081e0
	ldr      r0, [pc, #0x1c]          ; 02019838 1c009fe5
	add      r1, r1, r1, lsr #4       ; 0201983C 211281e0
	and      r0, r1, r0               ; 02019840 000001e0
	add      r0, r0, r0, lsr #8       ; 02019844 200480e0
	add      r0, r0, r0, lsr #16      ; 02019848 200880e0
	and      r0, r0, #0xff            ; 0201984C ff0000e2
	bx       lr                       ; 02019850 1eff2fe1
	.word    0x55555555          ; 02019854
	.word    0x33333333          ; 02019858
	.word    0x0F0F0F0F          ; 0201985C


Sub_02019860::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02019860, 0x3B8 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02019860 f84f2de9
	ldm      r0, {r2, r3, ip}         ; 02019864 0c1090e8
	add      r4, r0, #0x18            ; 02019868 184080e2
	ldr      lr, [r0, #0xc]           ; 0201986C 0ce090e5
	; ptr 0x02146294
	ldr      r5, [pc, #0x398]         ; 02019870 98539fe5
	mov      r7, r4                   ; 02019874 0470a0e1
	mov      r8, #0                   ; 02019878 0080a0e3
.loc_0201987C:
	mvn      r1, r3                   ; 0201987C 0310e0e1
	and      r6, r3, ip               ; 02019880 0c6003e0
	and      r1, r1, lr               ; 02019884 0e1001e0
	orr      r1, r6, r1               ; 02019888 011086e1
	ldr      r6, [r7]                 ; 0201988C 006097e5
	add      r1, r2, r1               ; 02019890 011082e0
	ldr      r2, [r5]                 ; 02019894 002095e5
	add      r1, r6, r1               ; 02019898 011086e0
	add      r2, r2, r1               ; 0201989C 012082e0
	lsr      r1, r2, #0x19            ; 020198A0 a21ca0e1
	orr      r1, r1, r2, lsl #7       ; 020198A4 821381e1
	add      r2, r3, r1               ; 020198A8 012083e0
	mvn      r1, r2                   ; 020198AC 0210e0e1
	and      r6, r2, r3               ; 020198B0 036002e0
	and      r1, r1, ip               ; 020198B4 0c1001e0
	orr      r1, r6, r1               ; 020198B8 011086e1
	ldr      r6, [r7, #4]             ; 020198BC 046097e5
	add      r1, lr, r1               ; 020198C0 01108ee0
	ldr      sb, [r5, #4]             ; 020198C4 049095e5
	add      r1, r6, r1               ; 020198C8 011086e0
	add      r6, sb, r1               ; 020198CC 016089e0
	lsr      r1, r6, #0x14            ; 020198D0 261aa0e1
	orr      r1, r1, r6, lsl #12      ; 020198D4 061681e1
	add      lr, r2, r1               ; 020198D8 01e082e0
	mvn      r1, lr                   ; 020198DC 0e10e0e1
	and      r6, lr, r2               ; 020198E0 02600ee0
	and      r1, r1, r3               ; 020198E4 031001e0
	orr      r1, r6, r1               ; 020198E8 011086e1
	ldr      sb, [r7, #8]             ; 020198EC 089097e5
	add      r6, ip, r1               ; 020198F0 01608ce0
	ldr      r1, [r7, #0xc]           ; 020198F4 0c1097e5
	add      sb, sb, r6               ; 020198F8 069089e0
	ldr      sl, [r5, #8]             ; 020198FC 08a095e5
	ldr      r6, [r5, #0xc]           ; 02019900 0c6095e5
	add      sl, sl, sb               ; 02019904 09a08ae0
	lsr      sb, sl, #0xf             ; 02019908 aa97a0e1
	orr      sb, sb, sl, lsl #17      ; 0201990C 8a9889e1
	add      ip, lr, sb               ; 02019910 09c08ee0
	add      r5, r5, #0x10            ; 02019914 105085e2
	add      r7, r7, #0x10            ; 02019918 107087e2
	and      sl, ip, lr               ; 0201991C 0ea00ce0
	mvn      sb, ip                   ; 02019920 0c90e0e1
	and      sb, sb, r2               ; 02019924 029009e0
	orr      sb, sl, sb               ; 02019928 09908ae1
	add      r3, r3, sb               ; 0201992C 093083e0
	add      r1, r1, r3               ; 02019930 031081e0
	add      r3, r6, r1               ; 02019934 013086e0
	lsr      r1, r3, #0xa             ; 02019938 2315a0e1
	orr      r1, r1, r3, lsl #22      ; 0201993C 031b81e1
	add      r3, ip, r1               ; 02019940 01308ce0
	add      r8, r8, #1               ; 02019944 018088e2
	cmp      r8, #4                   ; 02019948 040058e3
	blt      .loc_0201987C            ; 0201994C caffffba
	; ptr 0x021461D4
	ldr      r1, [pc, #0x2bc]         ; 02019950 bc129fe5
	mov      r6, #0                   ; 02019954 0060a0e3
.loc_02019958:
	mvn      r7, lr                   ; 02019958 0e70e0e1
	ldr      sb, [r1]                 ; 0201995C 009091e5
	and      r8, r3, lr               ; 02019960 0e8003e0
	and      r7, ip, r7               ; 02019964 07700ce0
	orr      r7, r8, r7               ; 02019968 077088e1
	ldr      r8, [r4, sb, lsl #2]     ; 0201996C 098194e7
	add      r2, r2, r7               ; 02019970 072082e0
	ldr      r7, [r5]                 ; 02019974 007095e5
	add      r2, r8, r2               ; 02019978 022088e0
	add      r7, r7, r2               ; 0201997C 027087e0
	lsr      r2, r7, #0x1b            ; 02019980 a72da0e1
	orr      r2, r2, r7, lsl #5       ; 02019984 872282e1
	add      r2, r3, r2               ; 02019988 022083e0
	mvn      r8, ip                   ; 0201998C 0c80e0e1
	ldr      r7, [r1, #4]             ; 02019990 047091e5
	and      sb, r2, ip               ; 02019994 0c9002e0
	and      r8, r3, r8               ; 02019998 088003e0
	orr      sl, sb, r8               ; 0201999C 08a089e1
	mvn      r8, r3                   ; 020199A0 0380e0e1
	ldr      sb, [r1, #8]             ; 020199A4 089091e5
	ldr      fp, [r4, r7, lsl #2]     ; 020199A8 07b194e7
	add      r7, lr, sl               ; 020199AC 0a708ee0
	add      r7, fp, r7               ; 020199B0 07708be0
	ldr      sl, [r5, #4]             ; 020199B4 04a095e5
	ldr      sb, [r4, sb, lsl #2]     ; 020199B8 099194e7
	add      sl, sl, r7               ; 020199BC 07a08ae0
	ldr      r7, [r1, #0xc]           ; 020199C0 0c7091e5
	and      r8, r2, r8               ; 020199C4 088002e0
	ldr      r7, [r4, r7, lsl #2]     ; 020199C8 077194e7
	lsr      fp, sl, #0x17            ; 020199CC aabba0e1
	orr      sl, fp, sl, lsl #9       ; 020199D0 8aa48be1
	add      lr, r2, sl               ; 020199D4 0ae082e0
	ldr      sl, [r5, #8]             ; 020199D8 08a095e5
	and      fp, lr, r3               ; 020199DC 03b00ee0
	orr      r8, fp, r8               ; 020199E0 08808be1
	add      r8, ip, r8               ; 020199E4 08808ce0
	add      r8, sb, r8               ; 020199E8 088089e0
	add      sb, sl, r8               ; 020199EC 08908ae0
	lsr      r8, sb, #0x12            ; 020199F0 2989a0e1
	orr      r8, r8, sb, lsl #14      ; 020199F4 098788e1
	add      ip, lr, r8               ; 020199F8 08c08ee0
	mvn      r8, r2                   ; 020199FC 0280e0e1
	and      sb, lr, r8               ; 02019A00 08900ee0
	ldr      r8, [r5, #0xc]           ; 02019A04 0c8095e5
	add      r5, r5, #0x10            ; 02019A08 105085e2
	add      r1, r1, #0x10            ; 02019A0C 101081e2
	and      sl, ip, r2               ; 02019A10 02a00ce0
	orr      sb, sl, sb               ; 02019A14 09908ae1
	add      r3, r3, sb               ; 02019A18 093083e0
	add      r3, r7, r3               ; 02019A1C 033087e0
	add      r7, r8, r3               ; 02019A20 037088e0
	lsr      r3, r7, #0xc             ; 02019A24 2736a0e1
	orr      r3, r3, r7, lsl #20      ; 02019A28 073a83e1
	add      r3, ip, r3               ; 02019A2C 03308ce0
	add      r6, r6, #1               ; 02019A30 016086e2
	cmp      r6, #4                   ; 02019A34 040056e3
	blt      .loc_02019958            ; 02019A38 c6ffffba
	mov      r6, #0                   ; 02019A3C 0060a0e3
.loc_02019A40:
	ldr      r8, [r1]                 ; 02019A40 008091e5
	eor      r7, r3, ip               ; 02019A44 0c7023e0
	eor      r7, lr, r7               ; 02019A48 07702ee0
	ldr      r8, [r4, r8, lsl #2]     ; 02019A4C 088194e7
	add      r2, r2, r7               ; 02019A50 072082e0
	ldr      r7, [r5]                 ; 02019A54 007095e5
	add      r2, r8, r2               ; 02019A58 022088e0
	add      r7, r7, r2               ; 02019A5C 027087e0
	lsr      r2, r7, #0x1c            ; 02019A60 272ea0e1
	orr      r2, r2, r7, lsl #4       ; 02019A64 072282e1
	add      r2, r3, r2               ; 02019A68 022083e0
	ldr      r8, [r1, #4]             ; 02019A6C 048091e5
	eor      r7, r2, r3               ; 02019A70 037022e0
	eor      r7, ip, r7               ; 02019A74 07702ce0
	ldr      r8, [r4, r8, lsl #2]     ; 02019A78 088194e7
	add      r7, lr, r7               ; 02019A7C 07708ee0
	ldr      sb, [r1, #8]             ; 02019A80 089091e5
	ldr      sl, [r5, #4]             ; 02019A84 04a095e5
	add      r7, r8, r7               ; 02019A88 077088e0
	add      r8, sl, r7               ; 02019A8C 07808ae0
	lsr      r7, r8, #0x15            ; 02019A90 a87aa0e1
	orr      r7, r7, r8, lsl #11      ; 02019A94 887587e1
	add      lr, r2, r7               ; 02019A98 07e082e0
	eor      r8, lr, r2               ; 02019A9C 02802ee0
	ldr      r7, [r1, #0xc]           ; 02019AA0 0c7091e5
	ldr      sb, [r4, sb, lsl #2]     ; 02019AA4 099194e7
	eor      r8, r3, r8               ; 02019AA8 088023e0
	add      r8, ip, r8               ; 02019AAC 08808ce0
	add      sb, sb, r8               ; 02019AB0 089089e0
	ldr      sl, [r5, #8]             ; 02019AB4 08a095e5
	ldr      r8, [r4, r7, lsl #2]     ; 02019AB8 078194e7
	add      sb, sl, sb               ; 02019ABC 09908ae0
	lsr      r7, sb, #0x10            ; 02019AC0 2978a0e1
	orr      r7, r7, sb, lsl #16      ; 02019AC4 097887e1
	add      ip, lr, r7               ; 02019AC8 07c08ee0
	eor      r7, ip, lr               ; 02019ACC 0e702ce0
	eor      r7, r2, r7               ; 02019AD0 077022e0
	add      r3, r3, r7               ; 02019AD4 073083e0
	add      r3, r8, r3               ; 02019AD8 033088e0
	ldr      r7, [r5, #0xc]           ; 02019ADC 0c7095e5
	add      r5, r5, #0x10            ; 02019AE0 105085e2
	add      r7, r7, r3               ; 02019AE4 037087e0
	add      r1, r1, #0x10            ; 02019AE8 101081e2
	lsr      r3, r7, #9               ; 02019AEC a734a0e1
	orr      r3, r3, r7, lsl #23      ; 02019AF0 873b83e1
	add      r3, ip, r3               ; 02019AF4 03308ce0
	add      r6, r6, #1               ; 02019AF8 016086e2
	cmp      r6, #4                   ; 02019AFC 040056e3
	blt      .loc_02019A40            ; 02019B00 ceffffba
	mov      r8, #0                   ; 02019B04 0080a0e3
.loc_02019B08:
	mvn      r6, lr                   ; 02019B08 0e60e0e1
	ldr      r7, [r1]                 ; 02019B0C 007091e5
	orr      r6, r3, r6               ; 02019B10 066083e1
	eor      r6, ip, r6               ; 02019B14 06602ce0
	ldr      r7, [r4, r7, lsl #2]     ; 02019B18 077194e7
	add      r2, r2, r6               ; 02019B1C 062082e0
	ldr      r6, [r5]                 ; 02019B20 006095e5
	add      r2, r7, r2               ; 02019B24 022087e0
	add      r6, r6, r2               ; 02019B28 026086e0
	lsr      r2, r6, #0x1a            ; 02019B2C 262da0e1
	orr      r2, r2, r6, lsl #6       ; 02019B30 062382e1
	add      r2, r3, r2               ; 02019B34 022083e0
	mvn      r6, ip                   ; 02019B38 0c60e0e1
	ldr      sb, [r1, #4]             ; 02019B3C 049091e5
	orr      r6, r2, r6               ; 02019B40 066082e1
	eor      r7, r3, r6               ; 02019B44 067023e0
	ldr      r6, [r1, #8]             ; 02019B48 086091e5
	ldr      sb, [r4, sb, lsl #2]     ; 02019B4C 099194e7
	add      r7, lr, r7               ; 02019B50 07708ee0
	ldr      sl, [r5, #4]             ; 02019B54 04a095e5
	add      r7, sb, r7               ; 02019B58 077089e0
	add      sb, sl, r7               ; 02019B5C 07908ae0
	lsr      r7, sb, #0x16            ; 02019B60 297ba0e1
	orr      sb, r7, sb, lsl #10      ; 02019B64 099587e1
	ldr      r7, [r1, #0xc]           ; 02019B68 0c7091e5
	add      lr, r2, sb               ; 02019B6C 09e082e0
	mvn      sb, r3                   ; 02019B70 0390e0e1
	ldr      r6, [r4, r6, lsl #2]     ; 02019B74 066194e7
	orr      sb, lr, sb               ; 02019B78 09908ee1
	eor      sb, r2, sb               ; 02019B7C 099022e0
	add      sb, ip, sb               ; 02019B80 09908ce0
	add      sb, r6, sb               ; 02019B84 099086e0
	ldr      sl, [r5, #8]             ; 02019B88 08a095e5
	ldr      r6, [r4, r7, lsl #2]     ; 02019B8C 076194e7
	add      sb, sl, sb               ; 02019B90 09908ae0
	lsr      r7, sb, #0x11            ; 02019B94 a978a0e1
	orr      sb, r7, sb, lsl #15      ; 02019B98 899787e1
	ldr      r7, [r5, #0xc]           ; 02019B9C 0c7095e5
	add      ip, lr, sb               ; 02019BA0 09c08ee0
	add      r5, r5, #0x10            ; 02019BA4 105085e2
	add      r1, r1, #0x10            ; 02019BA8 101081e2
	mvn      sb, r2                   ; 02019BAC 0290e0e1
	orr      sb, ip, sb               ; 02019BB0 09908ce1
	eor      sb, lr, sb               ; 02019BB4 09902ee0
	add      r3, r3, sb               ; 02019BB8 093083e0
	add      r3, r6, r3               ; 02019BBC 033086e0
	add      r6, r7, r3               ; 02019BC0 036087e0
	lsr      r3, r6, #0xb             ; 02019BC4 a635a0e1
	orr      r3, r3, r6, lsl #21      ; 02019BC8 863a83e1
	add      r3, ip, r3               ; 02019BCC 03308ce0
	add      r8, r8, #1               ; 02019BD0 018088e2
	cmp      r8, #4                   ; 02019BD4 040058e3
	blt      .loc_02019B08            ; 02019BD8 caffffba
	ldr      r6, [r0]                 ; 02019BDC 006090e5
	ldr      r5, [r0, #4]             ; 02019BE0 045090e5
	ldr      r4, [r0, #8]             ; 02019BE4 084090e5
	ldr      r1, [r0, #0xc]           ; 02019BE8 0c1090e5
	add      r6, r6, r2               ; 02019BEC 026086e0
	add      r3, r5, r3               ; 02019BF0 033085e0
	add      r2, r4, ip               ; 02019BF4 0c2084e0
	add      r1, r1, lr               ; 02019BF8 0e1081e0
	str      r6, [r0]                 ; 02019BFC 006080e5
	str      r3, [r0, #4]             ; 02019C00 043080e5
	str      r2, [r0, #8]             ; 02019C04 082080e5
	str      r1, [r0, #0xc]           ; 02019C08 0c1080e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02019C0C f88fbde8
	.word    0x02146294          ; 02019C10
	.word    0x021461D4          ; 02019C14


Sub_02019C18::
; Leaf function (calls nothing)
; arm at 0x02019C18, 0x44 bytes
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 02019C18 08402de9
	ldr      lr, [pc, #0x28]          ; 02019C1C 28e09fe5
	mov      r2, #0                   ; 02019C20 0020a0e3
	ldr      ip, [pc, #0x24]          ; 02019C24 24c09fe5
	ldr      r3, [pc, #0x24]          ; 02019C28 24309fe5
	ldr      r1, [pc, #0x24]          ; 02019C2C 24109fe5
	str      lr, [r0]                 ; 02019C30 00e080e5
	str      ip, [r0, #4]             ; 02019C34 04c080e5
	str      r3, [r0, #8]             ; 02019C38 083080e5
	str      r1, [r0, #0xc]           ; 02019C3C 0c1080e5
	str      r2, [r0, #0x10]          ; 02019C40 102080e5
	str      r2, [r0, #0x14]          ; 02019C44 142080e5
	pop      {r3, pc}                 ; 02019C48 0880bde8
	.word    0x67452301          ; 02019C4C
	.word    0xEFCDAB89          ; 02019C50
	.word    0x98BADCFE          ; 02019C54
	.word    0x10325476          ; 02019C58


Sub_02019C5C::
; Contains a loop
; arm at 0x02019C5C, 0xC8 bytes
; calls: MiCpuCopy8, Sub_02019860
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02019C5C f0412de9
	mov      r7, r0                   ; 02019C60 0070a0e1
	ldr      r4, [r7, #0x10]          ; 02019C64 104097e5
	ldr      r0, [r7, #0x14]          ; 02019C68 140097e5
	mov      r5, r2                   ; 02019C6C 0250a0e1
	adds     ip, r4, r5               ; 02019C70 05c094e0
	and      r3, r4, #0x3f            ; 02019C74 3f3004e2
	adc      lr, r0, #0               ; 02019C78 00e0a0e2
	rsb      r4, r3, #0x40            ; 02019C7C 404063e2
	mov      r6, r1                   ; 02019C80 0160a0e1
	str      ip, [r7, #0x10]          ; 02019C84 10c087e5
	str      lr, [r7, #0x14]          ; 02019C88 14e087e5
	cmp      r4, r5                   ; 02019C8C 050054e1
	bls      .loc_02019CB0            ; 02019C90 0600009a
	cmp      r5, #0                   ; 02019C94 000055e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02019C98 f081bd08
	add      r1, r7, #0x18            ; 02019C9C 181087e2
	mov      r0, r6                   ; 02019CA0 0600a0e1
	add      r1, r1, r3               ; 02019CA4 031081e0
	bl       MiCpuCopy8               ; 02019CA8 14b9ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02019CAC f081bde8
.loc_02019CB0:
	add      r1, r7, #0x18            ; 02019CB0 181087e2
	mov      r0, r6                   ; 02019CB4 0600a0e1
	mov      r2, r4                   ; 02019CB8 0420a0e1
	add      r1, r1, r3               ; 02019CBC 031081e0
	bl       MiCpuCopy8               ; 02019CC0 0eb9ffeb
	mov      r0, r7                   ; 02019CC4 0700a0e1
	bl       Sub_02019860             ; 02019CC8 e4feffeb
	sub      r5, r5, r4               ; 02019CCC 045045e0
	lsr      r8, r5, #6               ; 02019CD0 2583a0e1
	cmp      r8, #0                   ; 02019CD4 000058e3
	add      r6, r6, r4               ; 02019CD8 046086e0
	ble      .loc_02019D0C            ; 02019CDC 0a0000da
	mov      r4, #0x40                ; 02019CE0 4040a0e3
.loc_02019CE4:
	mov      r0, r6                   ; 02019CE4 0600a0e1
	mov      r2, r4                   ; 02019CE8 0420a0e1
	add      r1, r7, #0x18            ; 02019CEC 181087e2
	bl       MiCpuCopy8               ; 02019CF0 02b9ffeb
	mov      r0, r7                   ; 02019CF4 0700a0e1
	add      r6, r6, #0x40            ; 02019CF8 406086e2
	bl       Sub_02019860             ; 02019CFC d7feffeb
	sub      r8, r8, #1               ; 02019D00 018048e2
	cmp      r8, #0                   ; 02019D04 000058e3
	bgt      .loc_02019CE4            ; 02019D08 f5ffffca
.loc_02019D0C:
	ands     r2, r5, #0x3f            ; 02019D0C 3f2015e2
	popeq    {r4, r5, r6, r7, r8, pc} ; 02019D10 f081bd08
	mov      r0, r6                   ; 02019D14 0600a0e1
	add      r1, r7, #0x18            ; 02019D18 181087e2
	bl       MiCpuCopy8               ; 02019D1C f7b8ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02019D20 f081bde8


Sub_02019D24::
; General logic (not yet identified)
; arm at 0x02019D24, 0xB4 bytes
; calls: Sub_02019C5C, MiCpuFill8, Sub_02019860, MiCpuCopy8
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02019D24 f0412de9
	mov      r5, r0                   ; 02019D28 0050a0e1
	ldr      r2, [r5, #0x14]          ; 02019D2C 142095e5
	mov      r4, r1                   ; 02019D30 0140a0e1
	ldr      ip, [r5, #0x10]          ; 02019D34 10c095e5
	lsl      r7, r2, #3               ; 02019D38 8271a0e1
	; ptr 0x021461D0
	ldr      r1, [pc, #0x90]          ; 02019D3C 90109fe5
	mov      r2, #1                   ; 02019D40 0120a0e3
	orr      r7, r7, ip, lsr #29      ; 02019D44 ac7e87e1
	lsl      r6, ip, #3               ; 02019D48 8c61a0e1
	bl       Sub_02019C5C             ; 02019D4C c2ffffeb
	ldr      r0, [r5, #0x10]          ; 02019D50 100095e5
	mov      r1, #0                   ; 02019D54 0010a0e3
	and      r8, r0, #0x3f            ; 02019D58 3f8000e2
	rsb      r2, r8, #0x40            ; 02019D5C 402068e2
	cmp      r2, #8                   ; 02019D60 080052e3
	bhs      .loc_02019D84            ; 02019D64 0600002a
	add      r0, r5, #0x18            ; 02019D68 180085e2
	add      r0, r0, r8               ; 02019D6C 080080e0
	mov      r8, r1                   ; 02019D70 0180a0e1
	bl       MiCpuFill8               ; 02019D74 83b8ffeb
	mov      r0, r5                   ; 02019D78 0500a0e1
	bl       Sub_02019860             ; 02019D7C b7feffeb
	mov      r2, #0x40                ; 02019D80 4020a0e3
.loc_02019D84:
	cmp      r2, #8                   ; 02019D84 080052e3
	bls      .loc_02019DA0            ; 02019D88 0400009a
	add      r0, r5, #0x18            ; 02019D8C 180085e2
	add      r0, r0, r8               ; 02019D90 080080e0
	sub      r2, r2, #8               ; 02019D94 082042e2
	mov      r1, #0                   ; 02019D98 0010a0e3
	bl       MiCpuFill8               ; 02019D9C 79b8ffeb
.loc_02019DA0:
	mov      r0, r5                   ; 02019DA0 0500a0e1
	str      r6, [r5, #0x50]          ; 02019DA4 506085e5
	str      r7, [r5, #0x54]          ; 02019DA8 547085e5
	bl       Sub_02019860             ; 02019DAC abfeffeb
	mov      r0, r5                   ; 02019DB0 0500a0e1
	mov      r1, r4                   ; 02019DB4 0410a0e1
	mov      r2, #0x10                ; 02019DB8 1020a0e3
	bl       MiCpuCopy8               ; 02019DBC cfb8ffeb
	mov      r0, r5                   ; 02019DC0 0500a0e1
	mov      r1, #0                   ; 02019DC4 0010a0e3
	mov      r2, #0x58                ; 02019DC8 5820a0e3
	bl       MiCpuFill8               ; 02019DCC 6db8ffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02019DD0 f081bde8
	.word    0x021461D0          ; 02019DD4


Sub_02019DD8::
; General logic (not yet identified)
; arm at 0x02019DD8, 0x2C bytes
; calls: Sub_0201A880
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02019DD8 70402de9
	mov      r6, r0                   ; 02019DDC 0060a0e1
	ldr      r4, [r6, #0x2c]          ; 02019DE0 2c4096e5
	mov      r1, #0                   ; 02019DE4 0010a0e3
	ldr      r5, [r6, #0x4c]          ; 02019DE8 4c5096e5
	str      r1, [r6, #0x2c]          ; 02019DEC 2c1086e5
	str      r1, [r6, #0x4c]          ; 02019DF0 4c1086e5
	bl       Sub_0201A880             ; 02019DF4 a10200eb
	str      r4, [r6, #0x2c]          ; 02019DF8 2c4086e5
	str      r5, [r6, #0x4c]          ; 02019DFC 4c5086e5
	pop      {r4, r5, r6, pc}         ; 02019E00 7080bde8


Sub_02019E04::
; Contains a loop
; arm at 0x02019E04, 0x90 bytes
; calls: MiCpuFill8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02019E04 f0472de9
	movs     r7, r2                   ; 02019E08 0270b0e1
	mov      sb, r0                   ; 02019E0C 0090a0e1
	mov      r8, r1                   ; 02019E10 0180a0e1
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02019E14 f087bd08
	; ptr 0x02146394
	ldr      sl, [pc, #0x70]          ; 02019E18 70a09fe5
	add      r5, sb, #0x14            ; 02019E1C 145089e2
	mov      r4, #0                   ; 02019E20 0040a0e3
.loc_02019E24:
	ldr      r0, [sb, #0x54]          ; 02019E24 540099e5
	mov      r1, r8                   ; 02019E28 0810a0e1
	rsb      r6, r0, #0x40            ; 02019E2C 406060e2
	cmp      r6, r7                   ; 02019E30 070056e1
	movhi    r6, r7                   ; 02019E34 0760a081
	mov      r2, r6                   ; 02019E38 0620a0e1
	add      r0, r5, r0               ; 02019E3C 000085e0
	bl       MiCpuFill8               ; 02019E40 50b8ffeb
	ldr      r0, [sb, #0x54]          ; 02019E44 540099e5
	sub      r7, r7, r6               ; 02019E48 067047e0
	add      r0, r0, r6               ; 02019E4C 060080e0
	str      r0, [sb, #0x54]          ; 02019E50 540089e5
	cmp      r0, #0x40                ; 02019E54 400050e3
	blo      .loc_02019E84            ; 02019E58 0900003a
	ldr      r1, [sl]                 ; 02019E5C 00109ae5
	mov      r0, sb                   ; 02019E60 0900a0e1
	blx      r1                       ; 02019E64 31ff2fe1
	ldr      r0, [sb, #0x58]          ; 02019E68 580099e5
	str      r4, [sb, #0x54]          ; 02019E6C 544089e5
	adds     r0, r0, #1               ; 02019E70 010090e2
	str      r0, [sb, #0x58]          ; 02019E74 580089e5
	ldreq    r0, [sb, #0x5c]          ; 02019E78 5c009905
	addeq    r0, r0, #1               ; 02019E7C 01008002
	streq    r0, [sb, #0x5c]          ; 02019E80 5c008905
.loc_02019E84:
	cmp      r7, #0                   ; 02019E84 000057e3
	bne      .loc_02019E24            ; 02019E88 e5ffff1a
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02019E8C f087bde8
	.word    0x02146394          ; 02019E90


OverlaySub_02019E94::
; Leaf function (calls nothing)
; arm at 0x02019E94, 0x3C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x24]          ; 02019E94 24109fe5
	cmp      r0, #0                   ; 02019E98 000050e3
	ldr      r2, [r1]                 ; 02019E9C 002091e5
	str      r0, [r1]                 ; 02019EA0 000081e5
	; func pointer
	ldrne    r1, [pc, #0x18]          ; 02019EA4 18109f15
	; ptr 0x02146394
	ldrne    r0, [pc, #0x18]          ; 02019EA8 18009f15
	; func pointer
	ldreq    r1, [pc, #0x18]          ; 02019EAC 18109f05
	; ptr 0x02146394
	ldreq    r0, [pc, #0x10]          ; 02019EB0 10009f05
	str      r1, [r0]                 ; 02019EB4 001080e5
	mov      r0, r2                   ; 02019EB8 0200a0e1
	bx       lr                       ; 02019EBC 1eff2fe1
	.word    0x02160030          ; 02019EC0
	; func pointer -> Sub_02019DD8
	.word    0x02019DD8          ; 02019EC4
	.word    0x02146394          ; 02019EC8
	; func pointer -> Sub_0201A880
	.word    0x0201A880          ; 02019ECC


Sub_02019ED0::
; Leaf function (calls nothing)
; arm at 0x02019ED0, 0x54 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02019ED0 10402de9
	ldr      lr, [pc, #0x34]          ; 02019ED4 34e09fe5
	mov      r4, #0                   ; 02019ED8 0040a0e3
	ldr      ip, [pc, #0x30]          ; 02019EDC 30c09fe5
	ldr      r3, [pc, #0x30]          ; 02019EE0 30309fe5
	ldr      r2, [pc, #0x30]          ; 02019EE4 30209fe5
	ldr      r1, [pc, #0x30]          ; 02019EE8 30109fe5
	str      r4, [r0, #0x58]          ; 02019EEC 584080e5
	str      r4, [r0, #0x5c]          ; 02019EF0 5c4080e5
	str      r4, [r0, #0x54]          ; 02019EF4 544080e5
	str      lr, [r0]                 ; 02019EF8 00e080e5
	str      ip, [r0, #4]             ; 02019EFC 04c080e5
	str      r3, [r0, #8]             ; 02019F00 083080e5
	str      r2, [r0, #0xc]           ; 02019F04 0c2080e5
	str      r1, [r0, #0x10]          ; 02019F08 101080e5
	pop      {r4, pc}                 ; 02019F0C 1080bde8
	.word    0x67452301          ; 02019F10
	.word    0xEFCDAB89          ; 02019F14
	.word    0x98BADCFE          ; 02019F18
	.word    0x10325476          ; 02019F1C
	.word    0xC3D2E1F0          ; 02019F20


Sub_02019F24::
; Contains a loop
; arm at 0x02019F24, 0x94 bytes
; calls: MiCpuCopy8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02019F24 f0472de9
	movs     r7, r2                   ; 02019F28 0270b0e1
	mov      sb, r0                   ; 02019F2C 0090a0e1
	mov      r8, r1                   ; 02019F30 0180a0e1
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02019F34 f087bd08
	; ptr 0x02146394
	ldr      sl, [pc, #0x74]          ; 02019F38 74a09fe5
	add      r5, sb, #0x14            ; 02019F3C 145089e2
	mov      r4, #0                   ; 02019F40 0040a0e3
.loc_02019F44:
	ldr      r1, [sb, #0x54]          ; 02019F44 541099e5
	mov      r0, r8                   ; 02019F48 0800a0e1
	rsb      r6, r1, #0x40            ; 02019F4C 406061e2
	cmp      r6, r7                   ; 02019F50 070056e1
	movhi    r6, r7                   ; 02019F54 0760a081
	mov      r2, r6                   ; 02019F58 0620a0e1
	add      r1, r5, r1               ; 02019F5C 011085e0
	bl       MiCpuCopy8               ; 02019F60 66b8ffeb
	ldr      r0, [sb, #0x54]          ; 02019F64 540099e5
	add      r8, r8, r6               ; 02019F68 068088e0
	add      r0, r0, r6               ; 02019F6C 060080e0
	str      r0, [sb, #0x54]          ; 02019F70 540089e5
	cmp      r0, #0x40                ; 02019F74 400050e3
	sub      r7, r7, r6               ; 02019F78 067047e0
	blo      .loc_02019FA8            ; 02019F7C 0900003a
	ldr      r1, [sl]                 ; 02019F80 00109ae5
	mov      r0, sb                   ; 02019F84 0900a0e1
	blx      r1                       ; 02019F88 31ff2fe1
	ldr      r0, [sb, #0x58]          ; 02019F8C 580099e5
	str      r4, [sb, #0x54]          ; 02019F90 544089e5
	adds     r0, r0, #1               ; 02019F94 010090e2
	str      r0, [sb, #0x58]          ; 02019F98 580089e5
	ldreq    r0, [sb, #0x5c]          ; 02019F9C 5c009905
	addeq    r0, r0, #1               ; 02019FA0 01008002
	streq    r0, [sb, #0x5c]          ; 02019FA4 5c008905
.loc_02019FA8:
	cmp      r7, #0                   ; 02019FA8 000057e3
	bne      .loc_02019F44            ; 02019FAC e4ffff1a
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02019FB0 f087bde8
	.word    0x02146394          ; 02019FB4


Sub_02019FB8::
; General logic (not yet identified)
; arm at 0x02019FB8, 0x1F8 bytes
; calls: Sub_02019F24, Sub_02019E04, MiCpuCopy8
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02019FB8 f8402de9
	sub      sp, sp, #8               ; 02019FBC 08d04de2
	mov      r4, r0                   ; 02019FC0 0040a0e1
	ldr      r3, [r4, #0x54]          ; 02019FC4 543094e5
	ldr      r2, [r4, #0x58]          ; 02019FC8 582094e5
	lsl      r3, r3, #3               ; 02019FCC 8331a0e1
	add      r7, r3, r2, lsl #9       ; 02019FD0 827483e0
	lsr      r5, r7, #0x18            ; 02019FD4 275ca0e1
	lsr      r3, r7, #8               ; 02019FD8 2734a0e1
	lsl      r6, r7, #8               ; 02019FDC 0764a0e1
	lsl      r7, r7, #0x18            ; 02019FE0 077ca0e1
	and      r5, r5, #0xff            ; 02019FE4 ff5005e2
	and      r3, r3, #0xff00          ; 02019FE8 ff3c03e2
	and      r6, r6, #0xff0000        ; 02019FEC ff6806e2
	orr      r3, r5, r3               ; 02019FF0 033085e1
	and      r5, r7, #0xff000000      ; 02019FF4 ff5407e2
	orr      r3, r6, r3               ; 02019FF8 033086e1
	orr      r3, r5, r3               ; 02019FFC 033085e1
	str      r3, [sp, #4]             ; 0201A000 04308de5
	ldr      r3, [r4, #0x5c]          ; 0201A004 5c3094e5
	lsr      r2, r2, #0x17            ; 0201A008 a22ba0e1
	add      r6, r2, r3, lsl #9       ; 0201A00C 836482e0
	lsr      r3, r6, #0x18            ; 0201A010 263ca0e1
	lsr      r2, r6, #8               ; 0201A014 2624a0e1
	lsl      r5, r6, #8               ; 0201A018 0654a0e1
	lsl      r7, r6, #0x18            ; 0201A01C 067ca0e1
	mov      r6, r1                   ; 0201A020 0160a0e1
	and      r3, r3, #0xff            ; 0201A024 ff3003e2
	and      r1, r2, #0xff00          ; 0201A028 ff1c02e2
	and      r2, r5, #0xff0000        ; 0201A02C ff2805e2
	orr      r1, r3, r1               ; 0201A030 011083e1
	and      r3, r7, #0xff000000      ; 0201A034 ff3407e2
	orr      r1, r2, r1               ; 0201A038 011082e1
	orr      r2, r3, r1               ; 0201A03C 012083e1
	; ptr 0x0211BCE0
	ldr      r1, [pc, #0x160]         ; 0201A040 60119fe5
	str      r2, [sp]                 ; 0201A044 00208de5
	mov      r2, #1                   ; 0201A048 0120a0e3
	bl       Sub_02019F24             ; 0201A04C b4ffffeb
	ldr      r0, [r4, #0x54]          ; 0201A050 540094e5
	rsb      r2, r0, #0x40            ; 0201A054 402060e2
	cmp      r2, #8                   ; 0201A058 080052e3
	bhs      .loc_0201A06C            ; 0201A05C 0200002a
	; ptr 0x0211BCE1
	ldr      r1, [pc, #0x144]         ; 0201A060 44119fe5
	mov      r0, r4                   ; 0201A064 0400a0e1
	bl       Sub_02019F24             ; 0201A068 adffffeb
.loc_0201A06C:
	ldr      r1, [r4, #0x54]          ; 0201A06C 541094e5
	mov      r0, r4                   ; 0201A070 0400a0e1
	rsb      r2, r1, #0x38            ; 0201A074 382061e2
	mov      r1, #0                   ; 0201A078 0010a0e3
	bl       Sub_02019E04             ; 0201A07C 60ffffeb
	add      r1, sp, #0               ; 0201A080 00108de2
	mov      r0, r4                   ; 0201A084 0400a0e1
	mov      r2, #8                   ; 0201A088 0820a0e3
	bl       Sub_02019F24             ; 0201A08C a4ffffeb
	ldm      r4, {r5, ip}             ; 0201A090 201094e8
	lsr      r1, r5, #0x18            ; 0201A094 251ca0e1
	and      r7, r1, #0xff            ; 0201A098 ff7001e2
	mov      r1, r6                   ; 0201A09C 0610a0e1
	lsl      r6, r5, #0x18            ; 0201A0A0 056ca0e1
	and      lr, r6, #0xff000000      ; 0201A0A4 ffe406e2
	lsl      r6, r5, #8               ; 0201A0A8 0564a0e1
	lsr      r5, r5, #8               ; 0201A0AC 2554a0e1
	and      r5, r5, #0xff00          ; 0201A0B0 ff5c05e2
	and      r6, r6, #0xff0000        ; 0201A0B4 ff6806e2
	orr      r5, r7, r5               ; 0201A0B8 055087e1
	orr      r5, r6, r5               ; 0201A0BC 055086e1
	orr      r5, lr, r5               ; 0201A0C0 05508ee1
	lsr      r6, ip, #0x18            ; 0201A0C4 2c6ca0e1
	str      r5, [r4]                 ; 0201A0C8 005084e5
	lsr      r5, ip, #8               ; 0201A0CC 2c54a0e1
	ldr      r3, [r4, #8]             ; 0201A0D0 083094e5
	and      r6, r6, #0xff            ; 0201A0D4 ff6006e2
	and      r5, r5, #0xff00          ; 0201A0D8 ff5c05e2
	orr      r6, r6, r5               ; 0201A0DC 056086e1
	lsr      r5, r3, #0x18            ; 0201A0E0 235ca0e1
	and      lr, r5, #0xff            ; 0201A0E4 ffe005e2
	lsl      r5, ip, #0x18            ; 0201A0E8 0c5ca0e1
	and      r7, r5, #0xff000000      ; 0201A0EC ff7405e2
	lsl      r5, ip, #8               ; 0201A0F0 0c54a0e1
	and      r5, r5, #0xff0000        ; 0201A0F4 ff5805e2
	orr      r5, r5, r6               ; 0201A0F8 065085e1
	orr      r6, r7, r5               ; 0201A0FC 056087e1
	lsr      r5, r3, #8               ; 0201A100 2354a0e1
	and      r5, r5, #0xff00          ; 0201A104 ff5c05e2
	ldr      r2, [r4, #0xc]           ; 0201A108 0c2094e5
	str      r6, [r4, #4]             ; 0201A10C 046084e5
	lsr      r6, r2, #0x18            ; 0201A110 226ca0e1
	orr      lr, lr, r5               ; 0201A114 05e08ee1
	lsr      r5, r2, #8               ; 0201A118 2254a0e1
	ldr      r0, [r4, #0x10]          ; 0201A11C 100094e5
	and      r6, r6, #0xff            ; 0201A120 ff6006e2
	and      r5, r5, #0xff00          ; 0201A124 ff5c05e2
	orr      ip, r6, r5               ; 0201A128 05c086e1
	lsr      r5, r0, #0x18            ; 0201A12C 205ca0e1
	and      r6, r5, #0xff            ; 0201A130 ff6005e2
	lsl      r5, r3, #0x18            ; 0201A134 035ca0e1
	lsl      r3, r3, #8               ; 0201A138 0334a0e1
	and      r3, r3, #0xff0000        ; 0201A13C ff3803e2
	and      r5, r5, #0xff000000      ; 0201A140 ff5405e2
	orr      r3, r3, lr               ; 0201A144 0e3083e1
	orr      r3, r5, r3               ; 0201A148 033085e1
	str      r3, [r4, #8]             ; 0201A14C 083084e5
	lsl      r3, r2, #8               ; 0201A150 0234a0e1
	lsl      r2, r2, #0x18            ; 0201A154 022ca0e1
	and      lr, r2, #0xff000000      ; 0201A158 ffe402e2
	and      r2, r3, #0xff0000        ; 0201A15C ff2803e2
	orr      r2, r2, ip               ; 0201A160 0c2082e1
	orr      r3, lr, r2               ; 0201A164 02308ee1
	lsr      r5, r0, #8               ; 0201A168 2054a0e1
	lsl      ip, r0, #8               ; 0201A16C 00c4a0e1
	and      r2, r5, #0xff00          ; 0201A170 ff2c05e2
	lsl      lr, r0, #0x18            ; 0201A174 00eca0e1
	orr      r0, r6, r2               ; 0201A178 020086e1
	and      r5, ip, #0xff0000        ; 0201A17C ff580ce2
	and      r2, lr, #0xff000000      ; 0201A180 ff240ee2
	orr      r0, r5, r0               ; 0201A184 000085e1
	orr      r5, r2, r0               ; 0201A188 005082e1
	mov      r0, r4                   ; 0201A18C 0400a0e1
	mov      r2, #0x14                ; 0201A190 1420a0e3
	str      r3, [r4, #0xc]           ; 0201A194 0c3084e5
	str      r5, [r4, #0x10]          ; 0201A198 105084e5
	bl       MiCpuCopy8               ; 0201A19C d7b7ffeb
	add      sp, sp, #8               ; 0201A1A0 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 0201A1A4 f880bde8
	.word    0x0211BCE0          ; 0201A1A8
	.word    0x0211BCE1          ; 0201A1AC


OverlaySub_0201A1B0::
; General logic (not yet identified)
; arm at 0x0201A1B0, 0x94 bytes
; calls: Sub_0201A244
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0201A1B0 f0412de9
	sub      sp, sp, #0x98            ; 0201A1B4 98d04de2
	; ptr 0x0211BCEC
	ldr      lr, [pc, #0x74]          ; 0201A1B8 74e09fe5
	add      ip, sp, #8               ; 0201A1BC 08c08de2
	mov      r8, r0                   ; 0201A1C0 0080a0e1
	mov      r7, r1                   ; 0201A1C4 0170a0e1
	mov      r6, r2                   ; 0201A1C8 0260a0e1
	mov      r5, r3                   ; 0201A1CC 0350a0e1
	mov      r4, ip                   ; 0201A1D0 0c40a0e1
	ldm      lr!, {r0, r1, r2, r3}    ; 0201A1D4 0f00bee8
	stm      ip!, {r0, r1, r2, r3}    ; 0201A1D8 0f00ace8
	ldm      lr, {r0, r1, r2}         ; 0201A1DC 07009ee8
	stm      ip, {r0, r1, r2}         ; 0201A1E0 07008ce8
	add      lr, sp, #0x38            ; 0201A1E4 38e08de2
	add      ip, sp, #0x24            ; 0201A1E8 24c08de2
	str      lr, [sp, #0x10]          ; 0201A1EC 10e08de5
	; func pointer
	ldr      lr, [pc, #0x40]          ; 0201A1F0 40e09fe5
	str      ip, [sp, #0x14]          ; 0201A1F4 14c08de5
	; func pointer
	ldr      ip, [pc, #0x3c]          ; 0201A1F8 3cc09fe5
	str      lr, [sp, #0x18]          ; 0201A1FC 18e08de5
	; func pointer
	ldr      lr, [pc, #0x38]          ; 0201A200 38e09fe5
	str      ip, [sp, #0x1c]          ; 0201A204 1cc08de5
	ldr      ip, [sp, #0xb0]          ; 0201A208 b0c09de5
	str      lr, [sp, #0x20]          ; 0201A20C 20e08de5
	str      ip, [sp]                 ; 0201A210 00c08de5
	mov      r3, r5                   ; 0201A214 0530a0e1
	mov      r0, r8                   ; 0201A218 0800a0e1
	mov      r1, r7                   ; 0201A21C 0710a0e1
	mov      r2, r6                   ; 0201A220 0620a0e1
	str      r4, [sp, #4]             ; 0201A224 04408de5
	bl       Sub_0201A244             ; 0201A228 050000eb
	add      sp, sp, #0x98            ; 0201A22C 98d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0201A230 f081bde8
	.word    0x0211BCEC          ; 0201A234
	; func pointer -> Sub_02019ED0
	.word    0x02019ED0          ; 0201A238
	; func pointer -> Sub_02019F24
	.word    0x02019F24          ; 0201A23C
	; func pointer -> Sub_02019FB8
	.word    0x02019FB8          ; 0201A240


Sub_0201A244::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0201A244, 0x1B0 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0201A244 f8432de9
	sub      sp, sp, #0xc0            ; 0201A248 c0d04de2
	ldr      r5, [sp, #0xe0]          ; 0201A24C e0509de5
	ldr      r4, [sp, #0xe4]          ; 0201A250 e4409de5
	mov      r8, r1                   ; 0201A254 0180a0e1
	movs     sb, r0                   ; 0201A258 0090b0e1
	mov      r7, r2                   ; 0201A25C 0270a0e1
	cmpne    r8, #0                   ; 0201A260 00005813
	mov      r6, r3                   ; 0201A264 0360a0e1
	cmpne    r7, #0                   ; 0201A268 00005713
	cmpne    r6, #0                   ; 0201A26C 00005613
	cmpne    r5, #0                   ; 0201A270 00005513
	cmpne    r4, #0                   ; 0201A274 00005413
	addeq    sp, sp, #0xc0            ; 0201A278 c0d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0201A27C f883bd08
	ldr      r0, [r4, #4]             ; 0201A280 040094e5
	cmp      r5, r0                   ; 0201A284 000055e1
	bls      .loc_0201A2C4            ; 0201A288 0d00009a
	ldr      r0, [r4, #8]             ; 0201A28C 080094e5
	ldr      r1, [r4, #0x10]          ; 0201A290 101094e5
	blx      r1                       ; 0201A294 31ff2fe1
	ldr      r0, [r4, #8]             ; 0201A298 080094e5
	ldr      r3, [r4, #0x14]          ; 0201A29C 143094e5
	mov      r1, r6                   ; 0201A2A0 0610a0e1
	mov      r2, r5                   ; 0201A2A4 0520a0e1
	blx      r3                       ; 0201A2A8 33ff2fe1
	add      r6, sp, #0x80            ; 0201A2AC 80608de2
	ldr      r0, [r4, #8]             ; 0201A2B0 080094e5
	ldr      r2, [r4, #0x18]          ; 0201A2B4 182094e5
	mov      r1, r6                   ; 0201A2B8 0610a0e1
	blx      r2                       ; 0201A2BC 32ff2fe1
	ldr      r5, [r4]                 ; 0201A2C0 005094e5
.loc_0201A2C4:
	cmp      r5, #0                   ; 0201A2C4 000055e3
	mov      r0, #0                   ; 0201A2C8 0000a0e3
	bls      .loc_0201A2EC            ; 0201A2CC 0600009a
	add      r1, sp, #0x40            ; 0201A2D0 40108de2
.loc_0201A2D4:
	ldrb     r2, [r6, r0]             ; 0201A2D4 0020d6e7
	eor      r2, r2, #0x36            ; 0201A2D8 362022e2
	strb     r2, [r1, r0]             ; 0201A2DC 0020c1e7
	add      r0, r0, #1               ; 0201A2E0 010080e2
	cmp      r0, r5                   ; 0201A2E4 050050e1
	blo      .loc_0201A2D4            ; 0201A2E8 f9ffff3a
.loc_0201A2EC:
	ldr      r1, [r4, #4]             ; 0201A2EC 041094e5
	cmp      r0, r1                   ; 0201A2F0 010050e1
	bhs      .loc_0201A314            ; 0201A2F4 0600002a
	mov      r3, #0x36                ; 0201A2F8 3630a0e3
	add      r2, sp, #0x40            ; 0201A2FC 40208de2
.loc_0201A300:
	strb     r3, [r2, r0]             ; 0201A300 0030c2e7
	ldr      r1, [r4, #4]             ; 0201A304 041094e5
	add      r0, r0, #1               ; 0201A308 010080e2
	cmp      r0, r1                   ; 0201A30C 010050e1
	blo      .loc_0201A300            ; 0201A310 faffff3a
.loc_0201A314:
	ldr      r0, [r4, #8]             ; 0201A314 080094e5
	ldr      r1, [r4, #0x10]          ; 0201A318 101094e5
	blx      r1                       ; 0201A31C 31ff2fe1
	ldr      r0, [r4, #8]             ; 0201A320 080094e5
	ldr      r2, [r4, #4]             ; 0201A324 042094e5
	ldr      r3, [r4, #0x14]          ; 0201A328 143094e5
	add      r1, sp, #0x40            ; 0201A32C 40108de2
	blx      r3                       ; 0201A330 33ff2fe1
	ldr      r0, [r4, #8]             ; 0201A334 080094e5
	ldr      r3, [r4, #0x14]          ; 0201A338 143094e5
	mov      r1, r8                   ; 0201A33C 0810a0e1
	mov      r2, r7                   ; 0201A340 0720a0e1
	blx      r3                       ; 0201A344 33ff2fe1
	ldr      r0, [r4, #8]             ; 0201A348 080094e5
	ldr      r1, [r4, #0xc]           ; 0201A34C 0c1094e5
	ldr      r2, [r4, #0x18]          ; 0201A350 182094e5
	blx      r2                       ; 0201A354 32ff2fe1
	cmp      r5, #0                   ; 0201A358 000055e3
	mov      r3, #0                   ; 0201A35C 0030a0e3
	bls      .loc_0201A380            ; 0201A360 0600009a
	add      r0, sp, #0               ; 0201A364 00008de2
.loc_0201A368:
	ldrb     r1, [r6, r3]             ; 0201A368 0310d6e7
	eor      r1, r1, #0x5c            ; 0201A36C 5c1021e2
	strb     r1, [r0, r3]             ; 0201A370 0310c0e7
	add      r3, r3, #1               ; 0201A374 013083e2
	cmp      r3, r5                   ; 0201A378 050053e1
	blo      .loc_0201A368            ; 0201A37C f9ffff3a
.loc_0201A380:
	ldr      r0, [r4, #4]             ; 0201A380 040094e5
	cmp      r3, r0                   ; 0201A384 000053e1
	bhs      .loc_0201A3A8            ; 0201A388 0600002a
	mov      r2, #0x5c                ; 0201A38C 5c20a0e3
	add      r1, sp, #0               ; 0201A390 00108de2
.loc_0201A394:
	strb     r2, [r1, r3]             ; 0201A394 0320c1e7
	ldr      r0, [r4, #4]             ; 0201A398 040094e5
	add      r3, r3, #1               ; 0201A39C 013083e2
	cmp      r3, r0                   ; 0201A3A0 000053e1
	blo      .loc_0201A394            ; 0201A3A4 faffff3a
.loc_0201A3A8:
	ldr      r0, [r4, #8]             ; 0201A3A8 080094e5
	ldr      r1, [r4, #0x10]          ; 0201A3AC 101094e5
	blx      r1                       ; 0201A3B0 31ff2fe1
	ldr      r0, [r4, #8]             ; 0201A3B4 080094e5
	ldr      r2, [r4, #4]             ; 0201A3B8 042094e5
	ldr      r3, [r4, #0x14]          ; 0201A3BC 143094e5
	add      r1, sp, #0               ; 0201A3C0 00108de2
	blx      r3                       ; 0201A3C4 33ff2fe1
	ldr      r0, [r4, #8]             ; 0201A3C8 080094e5
	ldr      r1, [r4, #0xc]           ; 0201A3CC 0c1094e5
	ldr      r2, [r4]                 ; 0201A3D0 002094e5
	ldr      r3, [r4, #0x14]          ; 0201A3D4 143094e5
	blx      r3                       ; 0201A3D8 33ff2fe1
	ldr      r0, [r4, #8]             ; 0201A3DC 080094e5
	ldr      r2, [r4, #0x18]          ; 0201A3E0 182094e5
	mov      r1, sb                   ; 0201A3E4 0910a0e1
	blx      r2                       ; 0201A3E8 32ff2fe1
	add      sp, sp, #0xc0            ; 0201A3EC c0d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0201A3F0 f883bde8


Memcpy_0201A3F4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0201A3F4, 0x40 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0201A3F4 08402de9
	mov      ip, #0                   ; 0201A3F8 00c0a0e3
	mov      r2, ip                   ; 0201A3FC 0c20a0e1
.loc_0201A400:
	mov      r3, ip                   ; 0201A400 0c30a0e1
	mov      lr, r2                   ; 0201A404 02e0a0e1
.loc_0201A408:
	tst      r3, #0x80                ; 0201A408 800013e3
	eorne    r3, r1, r3, lsl #1       ; 0201A40C 83302110
	add      lr, lr, #1               ; 0201A410 01e08ee2
	lsleq    r3, r3, #1               ; 0201A414 8330a001
	cmp      lr, #8                   ; 0201A418 08005ee3
	blo      .loc_0201A408            ; 0201A41C f9ffff3a
	strb     r3, [r0, ip]             ; 0201A420 0c30c0e7
	add      ip, ip, #1               ; 0201A424 01c08ce2
	cmp      ip, #0x100               ; 0201A428 010c5ce3
	blo      .loc_0201A400            ; 0201A42C f3ffff3a
	pop      {r3, pc}                 ; 0201A430 0880bde8


Memcpy_0201A434::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0201A434, 0x38 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0201A434 10402de9
	cmp      r3, #0                   ; 0201A438 000053e3
	ldrb     lr, [r1]                 ; 0201A43C 00e0d1e5
	mov      r4, #0                   ; 0201A440 0040a0e3
	bls      .loc_0201A464            ; 0201A444 0600009a
.loc_0201A448:
	ldrb     ip, [r2], #1             ; 0201A448 01c0d2e4
	add      r4, r4, #1               ; 0201A44C 014084e2
	cmp      r4, r3                   ; 0201A450 030054e1
	eor      ip, lr, ip               ; 0201A454 0cc02ee0
	and      ip, ip, #0xff            ; 0201A458 ffc00ce2
	ldrb     lr, [r0, ip]             ; 0201A45C 0ce0d0e7
	blo      .loc_0201A448            ; 0201A460 f8ffff3a
.loc_0201A464:
	strb     lr, [r1]                 ; 0201A464 00e0c1e5
	pop      {r4, pc}                 ; 0201A468 1080bde8


Memcpy_0201A46C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0201A46C, 0x44 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0201A46C 08402de9
	mov      lr, #0                   ; 0201A470 00e0a0e3
	mov      r3, lr                   ; 0201A474 0e30a0e1
.loc_0201A478:
	mov      ip, lr                   ; 0201A478 0ec0a0e1
	mov      r2, r3                   ; 0201A47C 0320a0e1
.loc_0201A480:
	tst      ip, #1                   ; 0201A480 01001ce3
	eorne    ip, r1, ip, lsr #1       ; 0201A484 acc02110
	add      r2, r2, #1               ; 0201A488 012082e2
	lsreq    ip, ip, #1               ; 0201A48C acc0a001
	cmp      r2, #8                   ; 0201A490 080052e3
	blo      .loc_0201A480            ; 0201A494 f9ffff3a
	lsl      r2, lr, #1               ; 0201A498 8e20a0e1
	add      lr, lr, #1               ; 0201A49C 01e08ee2
	strh     ip, [r0, r2]             ; 0201A4A0 b2c080e1
	cmp      lr, #0x100               ; 0201A4A4 010c5ee3
	blo      .loc_0201A478            ; 0201A4A8 f2ffff3a
	pop      {r3, pc}                 ; 0201A4AC 0880bde8


Memcpy_0201A4B0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0201A4B0, 0x40 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0201A4B0 10402de9
	cmp      r3, #0                   ; 0201A4B4 000053e3
	ldrh     lr, [r1]                 ; 0201A4B8 b0e0d1e1
	mov      r4, #0                   ; 0201A4BC 0040a0e3
	bls      .loc_0201A4E8            ; 0201A4C0 0800009a
.loc_0201A4C4:
	ldrb     ip, [r2], #1             ; 0201A4C4 01c0d2e4
	add      r4, r4, #1               ; 0201A4C8 014084e2
	cmp      r4, r3                   ; 0201A4CC 030054e1
	eor      ip, lr, ip               ; 0201A4D0 0cc02ee0
	lsl      ip, ip, #0x18            ; 0201A4D4 0ccca0e1
	lsr      ip, ip, #0x17            ; 0201A4D8 accba0e1
	ldrh     ip, [r0, ip]             ; 0201A4DC bcc090e1
	eor      lr, ip, lr, lsr #8       ; 0201A4E0 2ee42ce0
	blo      .loc_0201A4C4            ; 0201A4E4 f6ffff3a
.loc_0201A4E8:
	strh     lr, [r1]                 ; 0201A4E8 b0e0c1e1
	pop      {r4, pc}                 ; 0201A4EC 1080bde8


Memcpy_0201A4F0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0201A4F0, 0x40 bytes, class: memcpy
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0201A4F0 08402de9
	mov      ip, #0                   ; 0201A4F4 00c0a0e3
	mov      r2, ip                   ; 0201A4F8 0c20a0e1
.loc_0201A4FC:
	mov      r3, ip                   ; 0201A4FC 0c30a0e1
	mov      lr, r2                   ; 0201A500 02e0a0e1
.loc_0201A504:
	tst      r3, #1                   ; 0201A504 010013e3
	eorne    r3, r1, r3, lsr #1       ; 0201A508 a3302110
	add      lr, lr, #1               ; 0201A50C 01e08ee2
	lsreq    r3, r3, #1               ; 0201A510 a330a001
	cmp      lr, #8                   ; 0201A514 08005ee3
	blo      .loc_0201A504            ; 0201A518 f9ffff3a
	str      r3, [r0, ip, lsl #2]     ; 0201A51C 0c3180e7
	add      ip, ip, #1               ; 0201A520 01c08ce2
	cmp      ip, #0x100               ; 0201A524 010c5ce3
	blo      .loc_0201A4FC            ; 0201A528 f3ffff3a
	pop      {r3, pc}                 ; 0201A52C 0880bde8


Memcpy_0201A530::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0201A530, 0x3C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0201A530 10402de9
	cmp      r3, #0                   ; 0201A534 000053e3
	ldr      lr, [r1]                 ; 0201A538 00e091e5
	mov      r4, #0                   ; 0201A53C 0040a0e3
	bls      .loc_0201A564            ; 0201A540 0700009a
.loc_0201A544:
	ldrb     ip, [r2], #1             ; 0201A544 01c0d2e4
	add      r4, r4, #1               ; 0201A548 014084e2
	cmp      r4, r3                   ; 0201A54C 030054e1
	eor      ip, lr, ip               ; 0201A550 0cc02ee0
	and      ip, ip, #0xff            ; 0201A554 ffc00ce2
	ldr      ip, [r0, ip, lsl #2]     ; 0201A558 0cc190e7
	eor      lr, ip, lr, lsr #8       ; 0201A55C 2ee42ce0
	blo      .loc_0201A544            ; 0201A560 f7ffff3a
.loc_0201A564:
	str      lr, [r1]                 ; 0201A564 00e081e5
	pop      {r4, pc}                 ; 0201A568 1080bde8


Sub_0201A56C::
; General logic (not yet identified)
; arm at 0x0201A56C, 0x28 bytes
; calls: Memcpy_0201A434
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0201A56C 08402de9
	mov      lr, r1                   ; 0201A570 01e0a0e1
	mov      ip, #0                   ; 0201A574 00c0a0e3
	mov      r3, r2                   ; 0201A578 0230a0e1
	add      r1, sp, #0               ; 0201A57C 00108de2
	mov      r2, lr                   ; 0201A580 0e20a0e1
	strb     ip, [sp]                 ; 0201A584 00c0cde5
	bl       Memcpy_0201A434          ; 0201A588 a9ffffeb
	ldrb     r0, [sp]                 ; 0201A58C 0000dde5
	pop      {r3, pc}                 ; 0201A590 0880bde8


Sub_0201A594::
; General logic (not yet identified)
; arm at 0x0201A594, 0x28 bytes
; calls: Memcpy_0201A4B0
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0201A594 08402de9
	mov      lr, r1                   ; 0201A598 01e0a0e1
	mov      ip, #0                   ; 0201A59C 00c0a0e3
	mov      r3, r2                   ; 0201A5A0 0230a0e1
	add      r1, sp, #0               ; 0201A5A4 00108de2
	mov      r2, lr                   ; 0201A5A8 0e20a0e1
	strh     ip, [sp]                 ; 0201A5AC b0c0cde1
	bl       Memcpy_0201A4B0          ; 0201A5B0 beffffeb
	ldrh     r0, [sp]                 ; 0201A5B4 b000dde1
	pop      {r3, pc}                 ; 0201A5B8 0880bde8


Sub_0201A5BC::
; General logic (not yet identified)
; arm at 0x0201A5BC, 0x2C bytes
; calls: Memcpy_0201A530
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 0201A5BC 08402de9
	mov      lr, r1                   ; 0201A5C0 01e0a0e1
	mvn      ip, #0                   ; 0201A5C4 00c0e0e3
	mov      r3, r2                   ; 0201A5C8 0230a0e1
	add      r1, sp, #0               ; 0201A5CC 00108de2
	mov      r2, lr                   ; 0201A5D0 0e20a0e1
	str      ip, [sp]                 ; 0201A5D4 00c08de5
	bl       Memcpy_0201A530          ; 0201A5D8 d4ffffeb
	ldr      r0, [sp]                 ; 0201A5DC 00009de5
	mvn      r0, r0                   ; 0201A5E0 0000e0e1
	pop      {r3, pc}                 ; 0201A5E4 0880bde8


Sub_0201A5E8::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0201A5E8, 0x298 bytes
; called from 5 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0201A5E8 f04f2de9
	cmp      r1, #1                   ; 0201A5EC 010051e3
	ble      .loc_0201A868            ; 0201A5F0 9c0000da
	ldr      r4, [sp, #0x24]          ; 0201A5F4 24409de5
	mov      fp, r3                   ; 0201A5F8 03b0a0e1
	mov      r8, r2                   ; 0201A5FC 0280a0e1
	cmp      r4, #0                   ; 0201A600 000054e3
	bne      .loc_0201A620            ; 0201A604 0500001a
	clz      r2, r1                   ; 0201A608 112f6fe1
	rsb      r2, r2, #0x20            ; 0201A60C 202062e2
	lsl      r2, r2, #3               ; 0201A610 8221a0e1
	sub      sp, sp, r2               ; 0201A614 02d04de0
	mov      r4, sp                   ; 0201A618 0d40a0e1
	str      r2, [sp, #-4]!           ; 0201A61C 04202de5
.loc_0201A620:
	sub      r1, r1, #1               ; 0201A620 011041e2
	mla      r1, r1, r8, r0           ; 0201A624 910821e0
	mov      r5, r4                   ; 0201A628 0450a0e1
	str      r0, [r4], #4             ; 0201A62C 040084e4
	str      r1, [r4], #4             ; 0201A630 041084e4
	clz      r2, r8                   ; 0201A634 182f6fe1
	rsb      r2, r2, #0x20            ; 0201A638 202062e2
	str      r2, [sp, #-4]!           ; 0201A63C 04202de5
.loc_0201A640:
	cmp      r4, r5                   ; 0201A640 050054e1
	beq      .loc_0201A850            ; 0201A644 8100000a
	ldr      r7, [r4, #-4]            ; 0201A648 047014e5
	ldr      r6, [r4, #-8]!           ; 0201A64C 086034e5
	sub      r2, r7, r6               ; 0201A650 062047e0
	cmp      r2, r8                   ; 0201A654 080052e1
	bne      .loc_0201A6B4            ; 0201A658 1500001a
	mov      r0, r6                   ; 0201A65C 0600a0e1
	mov      r1, r7                   ; 0201A660 0710a0e1
	blx      fp                       ; 0201A664 3bff2fe1
	cmp      r0, #0                   ; 0201A668 000050e3
	ble      .loc_0201A640            ; 0201A66C f3ffffda
	mov      r0, r8                   ; 0201A670 0800a0e1
	tst      r0, #3                   ; 0201A674 030010e3
	beq      .loc_0201A698            ; 0201A678 0600000a
.loc_0201A67C:
	ldrb     r1, [r6]                 ; 0201A67C 0010d6e5
	subs     r0, r0, #1               ; 0201A680 010050e2
	swpb     r1, r1, [r7]             ; 0201A684 911047e1
	add      r7, r7, #1               ; 0201A688 017087e2
	strb     r1, [r6], #1             ; 0201A68C 0110c6e4
	bne      .loc_0201A67C            ; 0201A690 f9ffff1a
	b        .loc_0201A640            ; 0201A694 e9ffffea
.loc_0201A698:
	ldr      r1, [r6]                 ; 0201A698 001096e5
	subs     r0, r0, #4               ; 0201A69C 040050e2
	swp      r1, r1, [r7]             ; 0201A6A0 911007e1
	add      r7, r7, #4               ; 0201A6A4 047087e2
	str      r1, [r6], #4             ; 0201A6A8 041086e4
	bne      .loc_0201A698            ; 0201A6AC f9ffff1a
	b        .loc_0201A640            ; 0201A6B0 e2ffffea
.loc_0201A6B4:
	ldr      r3, [sp]                 ; 0201A6B4 00309de5
	sub      r2, r7, r6               ; 0201A6B8 062047e0
	lsr      r2, r2, r3               ; 0201A6BC 3223a0e1
	mla      r2, r2, r8, r6           ; 0201A6C0 926822e0
	mov      r3, r6                   ; 0201A6C4 0630a0e1
	mov      r0, r8                   ; 0201A6C8 0800a0e1
	mov      r2, r2                   ; 0201A6CC 0220a0e1
	tst      r0, #3                   ; 0201A6D0 030010e3
	beq      .loc_0201A6F4            ; 0201A6D4 0600000a
.loc_0201A6D8:
	ldrb     r1, [r2]                 ; 0201A6D8 0010d2e5
	subs     r0, r0, #1               ; 0201A6DC 010050e2
	swpb     r1, r1, [r3]             ; 0201A6E0 911043e1
	add      r3, r3, #1               ; 0201A6E4 013083e2
	strb     r1, [r2], #1             ; 0201A6E8 0110c2e4
	bne      .loc_0201A6D8            ; 0201A6EC f9ffff1a
	b        .loc_0201A70C            ; 0201A6F0 050000ea
.loc_0201A6F4:
	ldr      r1, [r2]                 ; 0201A6F4 001092e5
	subs     r0, r0, #4               ; 0201A6F8 040050e2
	swp      r1, r1, [r3]             ; 0201A6FC 911003e1
	add      r3, r3, #4               ; 0201A700 043083e2
	str      r1, [r2], #4             ; 0201A704 041082e4
	bne      .loc_0201A6F4            ; 0201A708 f9ffff1a
.loc_0201A70C:
	mov      sb, r6                   ; 0201A70C 0690a0e1
	mov      sl, r7                   ; 0201A710 07a0a0e1
	add      sb, sb, r8               ; 0201A714 089089e0
.loc_0201A718:
	cmp      sb, r7                   ; 0201A718 070059e1
	bge      .loc_0201A738            ; 0201A71C 050000aa
	mov      r1, r6                   ; 0201A720 0610a0e1
	mov      r0, sb                   ; 0201A724 0900a0e1
	blx      fp                       ; 0201A728 3bff2fe1
	cmp      r0, #0                   ; 0201A72C 000050e3
	addlt    sb, sb, r8               ; 0201A730 089089b0
	blt      .loc_0201A718            ; 0201A734 f7ffffba
.loc_0201A738:
	mov      r1, r6                   ; 0201A738 0610a0e1
	mov      r0, sl                   ; 0201A73C 0a00a0e1
	blx      fp                       ; 0201A740 3bff2fe1
	cmp      r0, #0                   ; 0201A744 000050e3
	subgt    sl, sl, r8               ; 0201A748 08a04ac0
	bgt      .loc_0201A738            ; 0201A74C f9ffffca
	cmp      sb, sl                   ; 0201A750 0a0059e1
	bge      .loc_0201A7B0            ; 0201A754 150000aa
	mov      r2, sb                   ; 0201A758 0920a0e1
	mov      r3, sl                   ; 0201A75C 0a30a0e1
	mov      r0, r8                   ; 0201A760 0800a0e1
	tst      r0, #3                   ; 0201A764 030010e3
	beq      .loc_0201A788            ; 0201A768 0600000a
.loc_0201A76C:
	ldrb     r1, [r2]                 ; 0201A76C 0010d2e5
	subs     r0, r0, #1               ; 0201A770 010050e2
	swpb     r1, r1, [r3]             ; 0201A774 911043e1
	add      r3, r3, #1               ; 0201A778 013083e2
	strb     r1, [r2], #1             ; 0201A77C 0110c2e4
	bne      .loc_0201A76C            ; 0201A780 f9ffff1a
	b        .loc_0201A7A0            ; 0201A784 050000ea
.loc_0201A788:
	ldr      r1, [r2]                 ; 0201A788 001092e5
	subs     r0, r0, #4               ; 0201A78C 040050e2
	swp      r1, r1, [r3]             ; 0201A790 911003e1
	add      r3, r3, #4               ; 0201A794 043083e2
	str      r1, [r2], #4             ; 0201A798 041082e4
	bne      .loc_0201A788            ; 0201A79C f9ffff1a
.loc_0201A7A0:
	add      sb, sb, r8               ; 0201A7A0 089089e0
	sub      sl, sl, r8               ; 0201A7A4 08a04ae0
	cmp      sb, sl                   ; 0201A7A8 0a0059e1
	ble      .loc_0201A718            ; 0201A7AC d9ffffda
.loc_0201A7B0:
	mov      r2, r6                   ; 0201A7B0 0620a0e1
	mov      r3, sl                   ; 0201A7B4 0a30a0e1
	mov      r0, r8                   ; 0201A7B8 0800a0e1
	tst      r0, #3                   ; 0201A7BC 030010e3
	beq      .loc_0201A7E0            ; 0201A7C0 0600000a
.loc_0201A7C4:
	ldrb     r1, [r2]                 ; 0201A7C4 0010d2e5
	subs     r0, r0, #1               ; 0201A7C8 010050e2
	swpb     r1, r1, [r3]             ; 0201A7CC 911043e1
	add      r3, r3, #1               ; 0201A7D0 013083e2
	strb     r1, [r2], #1             ; 0201A7D4 0110c2e4
	bne      .loc_0201A7C4            ; 0201A7D8 f9ffff1a
	b        .loc_0201A7F8            ; 0201A7DC 050000ea
.loc_0201A7E0:
	ldr      r1, [r2]                 ; 0201A7E0 001092e5
	subs     r0, r0, #4               ; 0201A7E4 040050e2
	swp      r1, r1, [r3]             ; 0201A7E8 911003e1
	add      r3, r3, #4               ; 0201A7EC 043083e2
	str      r1, [r2], #4             ; 0201A7F0 041082e4
	bne      .loc_0201A7E0            ; 0201A7F4 f9ffff1a
.loc_0201A7F8:
	sub      r2, sl, r6               ; 0201A7F8 06204ae0
	sub      r3, r7, sl               ; 0201A7FC 0a3047e0
	cmp      r2, r3                   ; 0201A800 030052e1
	ble      .loc_0201A82C            ; 0201A804 080000da
	sub      r2, sl, r8               ; 0201A808 08204ae0
	cmp      r6, r2                   ; 0201A80C 020056e1
	strlt    r6, [r4], #4             ; 0201A810 046084b4
	strlt    r2, [r4], #4             ; 0201A814 042084b4
	add      r2, sl, r8               ; 0201A818 08208ae0
	cmp      r2, r7                   ; 0201A81C 070052e1
	strlt    r2, [r4], #4             ; 0201A820 042084b4
	strlt    r7, [r4], #4             ; 0201A824 047084b4
	b        .loc_0201A640            ; 0201A828 84ffffea
.loc_0201A82C:
	add      r2, sl, r8               ; 0201A82C 08208ae0
	cmp      r2, r7                   ; 0201A830 070052e1
	strlt    r2, [r4], #4             ; 0201A834 042084b4
	strlt    r7, [r4], #4             ; 0201A838 047084b4
	sub      r2, sl, r8               ; 0201A83C 08204ae0
	cmp      r6, r2                   ; 0201A840 020056e1
	strlt    r6, [r4], #4             ; 0201A844 046084b4
	strlt    r2, [r4], #4             ; 0201A848 042084b4
	b        .loc_0201A640            ; 0201A84C 7bffffea
.loc_0201A850:
	add      sp, sp, #4               ; 0201A850 04d08de2
	sub      r4, r4, #4               ; 0201A854 044044e2
	cmp      r4, sp                   ; 0201A858 0d0054e1
	ldreq    r0, [sp]                 ; 0201A85C 00009d05
	addeq    r0, r0, #4               ; 0201A860 04008002
	addeq    sp, sp, r0               ; 0201A864 00d08d00
.loc_0201A868:
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0201A868 f04fbde8
	bx       lr                       ; 0201A86C 1eff2fe1
	.word    0x5A827999          ; 0201A870
	.word    0x6ED9EBA1          ; 0201A874
	.word    0x8F1BBCDC          ; 0201A878
	.word    0xCA62C1D6          ; 0201A87C


Sub_0201A880::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0201A880, 0x31C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, ip, lr} ; 0201A880 f05f2de9
	mov      fp, r0                   ; 0201A884 00b0a0e1
	sub      sp, sp, #0x40            ; 0201A888 40d04de2
	mov      ip, sp                   ; 0201A88C 0dc0a0e1
	mvn      r3, #0xff00              ; 0201A890 ff3ce0e3
	add      r8, fp, #0x14            ; 0201A894 14808be2
	mov      r1, ip                   ; 0201A898 0c10a0e1
	ldm      r8!, {r4, r5, r6, r7}    ; 0201A89C f000b8e8
	mov      sb, #0x10                ; 0201A8A0 1090a0e3
.loc_0201A8A4:
	eor      r2, r4, r4, ror #16      ; 0201A8A4 642824e0
	and      r2, r3, r2, lsr #8       ; 0201A8A8 222403e0
	eor      r4, r2, r4, ror #8       ; 0201A8AC 644422e0
	eor      r2, r5, r5, ror #16      ; 0201A8B0 652825e0
	and      r2, r3, r2, lsr #8       ; 0201A8B4 222403e0
	eor      r5, r2, r5, ror #8       ; 0201A8B8 655422e0
	eor      r2, r6, r6, ror #16      ; 0201A8BC 662826e0
	and      r2, r3, r2, lsr #8       ; 0201A8C0 222403e0
	eor      r6, r2, r6, ror #8       ; 0201A8C4 666422e0
	eor      r2, r7, r7, ror #16      ; 0201A8C8 672827e0
	and      r2, r3, r2, lsr #8       ; 0201A8CC 222403e0
	eor      r7, r2, r7, ror #8       ; 0201A8D0 677422e0
	stm      r1!, {r4, r5, r6, r7}    ; 0201A8D4 f000a1e8
	subs     sb, sb, #4               ; 0201A8D8 049059e2
	ldmne    r8!, {r4, r5, r6, r7}    ; 0201A8DC f000b818
	bne      .loc_0201A8A4            ; 0201A8E0 efffff1a
	ldm      fp, {r4, r5, r6, r7, r8} ; 0201A8E4 f0019be8
	ldr      ip, [pc, #-0x80]         ; 0201A8E8 80c01fe5
	mov      sb, #0                   ; 0201A8EC 0090a0e3
.loc_0201A8F0:
	and      sl, r5, r6               ; 0201A8F0 06a005e0
	mvn      lr, r5                   ; 0201A8F4 05e0e0e1
	and      lr, lr, r7               ; 0201A8F8 07e00ee0
	orr      sl, sl, lr               ; 0201A8FC 0ea08ae1
	add      sl, sl, ip               ; 0201A900 0ca08ae0
	and      lr, sb, #0xf             ; 0201A904 0fe009e2
	ldr      lr, [sp, lr, lsl #2]     ; 0201A908 0ee19de7
	add      sl, sl, r8               ; 0201A90C 08a08ae0
	add      sl, sl, lr               ; 0201A910 0ea08ae0
	add      sl, sl, r4, ror #27      ; 0201A914 e4ad8ae0
	mov      r8, r7                   ; 0201A918 0780a0e1
	mov      r7, r6                   ; 0201A91C 0670a0e1
	ror      r6, r5, #2               ; 0201A920 6561a0e1
	mov      r5, r4                   ; 0201A924 0450a0e1
	mov      r4, sl                   ; 0201A928 0a40a0e1
	add      sb, sb, #1               ; 0201A92C 019089e2
	cmp      sb, #0x10                ; 0201A930 100059e3
	bne      .loc_0201A8F0            ; 0201A934 edffff1a
.loc_0201A938:
	and      sl, r5, r6               ; 0201A938 06a005e0
	mvn      lr, r5                   ; 0201A93C 05e0e0e1
	and      lr, lr, r7               ; 0201A940 07e00ee0
	orr      sl, sl, lr               ; 0201A944 0ea08ae1
	add      sl, sl, ip               ; 0201A948 0ca08ae0
	sub      r2, sb, #0x10            ; 0201A94C 102049e2
	and      r2, r2, #0xf             ; 0201A950 0f2002e2
	sub      lr, sb, #0xe             ; 0201A954 0ee049e2
	and      lr, lr, #0xf             ; 0201A958 0fe00ee2
	ldr      r3, [sp, r2, lsl #2]     ; 0201A95C 02319de7
	ldr      r1, [sp, lr, lsl #2]     ; 0201A960 0e119de7
	sub      lr, sb, #8               ; 0201A964 08e049e2
	eor      r3, r3, r1               ; 0201A968 013023e0
	and      lr, lr, #0xf             ; 0201A96C 0fe00ee2
	ldr      r1, [sp, lr, lsl #2]     ; 0201A970 0e119de7
	sub      r2, sb, #3               ; 0201A974 032049e2
	eor      r3, r3, r1               ; 0201A978 013023e0
	and      r2, r2, #0xf             ; 0201A97C 0f2002e2
	ldr      r1, [sp, r2, lsl #2]     ; 0201A980 02119de7
	and      r2, sb, #0xf             ; 0201A984 0f2009e2
	eor      r3, r3, r1               ; 0201A988 013023e0
	ror      r3, r3, #0x1f            ; 0201A98C e33fa0e1
	str      r3, [sp, r2, lsl #2]     ; 0201A990 02318de7
	and      lr, sb, #0xf             ; 0201A994 0fe009e2
	ldr      lr, [sp, lr, lsl #2]     ; 0201A998 0ee19de7
	add      sl, sl, r8               ; 0201A99C 08a08ae0
	add      sl, sl, lr               ; 0201A9A0 0ea08ae0
	add      sl, sl, r4, ror #27      ; 0201A9A4 e4ad8ae0
	mov      r8, r7                   ; 0201A9A8 0780a0e1
	mov      r7, r6                   ; 0201A9AC 0670a0e1
	ror      r6, r5, #2               ; 0201A9B0 6561a0e1
	mov      r5, r4                   ; 0201A9B4 0450a0e1
	mov      r4, sl                   ; 0201A9B8 0a40a0e1
	add      sb, sb, #1               ; 0201A9BC 019089e2
	cmp      sb, #0x14                ; 0201A9C0 140059e3
	bne      .loc_0201A938            ; 0201A9C4 dbffff1a
	ldr      ip, [pc, #-0x15c]        ; 0201A9C8 5cc11fe5
.loc_0201A9CC:
	eor      sl, r5, r6               ; 0201A9CC 06a025e0
	eor      sl, sl, r7               ; 0201A9D0 07a02ae0
	add      sl, sl, ip               ; 0201A9D4 0ca08ae0
	sub      r2, sb, #0x10            ; 0201A9D8 102049e2
	and      r2, r2, #0xf             ; 0201A9DC 0f2002e2
	sub      lr, sb, #0xe             ; 0201A9E0 0ee049e2
	and      lr, lr, #0xf             ; 0201A9E4 0fe00ee2
	ldr      r3, [sp, r2, lsl #2]     ; 0201A9E8 02319de7
	ldr      r1, [sp, lr, lsl #2]     ; 0201A9EC 0e119de7
	sub      lr, sb, #8               ; 0201A9F0 08e049e2
	eor      r3, r3, r1               ; 0201A9F4 013023e0
	and      lr, lr, #0xf             ; 0201A9F8 0fe00ee2
	ldr      r1, [sp, lr, lsl #2]     ; 0201A9FC 0e119de7
	sub      r2, sb, #3               ; 0201AA00 032049e2
	eor      r3, r3, r1               ; 0201AA04 013023e0
	and      r2, r2, #0xf             ; 0201AA08 0f2002e2
	ldr      r1, [sp, r2, lsl #2]     ; 0201AA0C 02119de7
	and      r2, sb, #0xf             ; 0201AA10 0f2009e2
	eor      r3, r3, r1               ; 0201AA14 013023e0
	ror      r3, r3, #0x1f            ; 0201AA18 e33fa0e1
	str      r3, [sp, r2, lsl #2]     ; 0201AA1C 02318de7
	and      lr, sb, #0xf             ; 0201AA20 0fe009e2
	ldr      lr, [sp, lr, lsl #2]     ; 0201AA24 0ee19de7
	add      sl, sl, r8               ; 0201AA28 08a08ae0
	add      sl, sl, lr               ; 0201AA2C 0ea08ae0
	add      sl, sl, r4, ror #27      ; 0201AA30 e4ad8ae0
	mov      r8, r7                   ; 0201AA34 0780a0e1
	mov      r7, r6                   ; 0201AA38 0670a0e1
	ror      r6, r5, #2               ; 0201AA3C 6561a0e1
	mov      r5, r4                   ; 0201AA40 0450a0e1
	mov      r4, sl                   ; 0201AA44 0a40a0e1
	add      sb, sb, #1               ; 0201AA48 019089e2
	cmp      sb, #0x28                ; 0201AA4C 280059e3
	bne      .loc_0201A9CC            ; 0201AA50 ddffff1a
	ldr      ip, [pc, #-0x1e4]        ; 0201AA54 e4c11fe5
.loc_0201AA58:
	and      sl, r5, r6               ; 0201AA58 06a005e0
	and      lr, r5, r7               ; 0201AA5C 07e005e0
	orr      sl, sl, lr               ; 0201AA60 0ea08ae1
	and      lr, r6, r7               ; 0201AA64 07e006e0
	orr      sl, sl, lr               ; 0201AA68 0ea08ae1
	add      sl, sl, ip               ; 0201AA6C 0ca08ae0
	sub      r2, sb, #0x10            ; 0201AA70 102049e2
	and      r2, r2, #0xf             ; 0201AA74 0f2002e2
	sub      lr, sb, #0xe             ; 0201AA78 0ee049e2
	and      lr, lr, #0xf             ; 0201AA7C 0fe00ee2
	ldr      r3, [sp, r2, lsl #2]     ; 0201AA80 02319de7
	ldr      r1, [sp, lr, lsl #2]     ; 0201AA84 0e119de7
	sub      lr, sb, #8               ; 0201AA88 08e049e2
	eor      r3, r3, r1               ; 0201AA8C 013023e0
	and      lr, lr, #0xf             ; 0201AA90 0fe00ee2
	ldr      r1, [sp, lr, lsl #2]     ; 0201AA94 0e119de7
	sub      r2, sb, #3               ; 0201AA98 032049e2
	eor      r3, r3, r1               ; 0201AA9C 013023e0
	and      r2, r2, #0xf             ; 0201AAA0 0f2002e2
	ldr      r1, [sp, r2, lsl #2]     ; 0201AAA4 02119de7
	and      r2, sb, #0xf             ; 0201AAA8 0f2009e2
	eor      r3, r3, r1               ; 0201AAAC 013023e0
	ror      r3, r3, #0x1f            ; 0201AAB0 e33fa0e1
	str      r3, [sp, r2, lsl #2]     ; 0201AAB4 02318de7
	and      lr, sb, #0xf             ; 0201AAB8 0fe009e2
	ldr      lr, [sp, lr, lsl #2]     ; 0201AABC 0ee19de7
	add      sl, sl, r8               ; 0201AAC0 08a08ae0
	add      sl, sl, lr               ; 0201AAC4 0ea08ae0
	add      sl, sl, r4, ror #27      ; 0201AAC8 e4ad8ae0
	mov      r8, r7                   ; 0201AACC 0780a0e1
	mov      r7, r6                   ; 0201AAD0 0670a0e1
	ror      r6, r5, #2               ; 0201AAD4 6561a0e1
	mov      r5, r4                   ; 0201AAD8 0450a0e1
	mov      r4, sl                   ; 0201AADC 0a40a0e1
	add      sb, sb, #1               ; 0201AAE0 019089e2
	cmp      sb, #0x3c                ; 0201AAE4 3c0059e3
	bne      .loc_0201AA58            ; 0201AAE8 daffff1a
	ldr      ip, [pc, #-0x278]        ; 0201AAEC 78c21fe5
.loc_0201AAF0:
	eor      sl, r5, r6               ; 0201AAF0 06a025e0
	eor      sl, sl, r7               ; 0201AAF4 07a02ae0
	add      sl, sl, ip               ; 0201AAF8 0ca08ae0
	sub      r2, sb, #0x10            ; 0201AAFC 102049e2
	and      r2, r2, #0xf             ; 0201AB00 0f2002e2
	sub      lr, sb, #0xe             ; 0201AB04 0ee049e2
	and      lr, lr, #0xf             ; 0201AB08 0fe00ee2
	ldr      r3, [sp, r2, lsl #2]     ; 0201AB0C 02319de7
	ldr      r1, [sp, lr, lsl #2]     ; 0201AB10 0e119de7
	sub      lr, sb, #8               ; 0201AB14 08e049e2
	eor      r3, r3, r1               ; 0201AB18 013023e0
	and      lr, lr, #0xf             ; 0201AB1C 0fe00ee2
	ldr      r1, [sp, lr, lsl #2]     ; 0201AB20 0e119de7
	sub      r2, sb, #3               ; 0201AB24 032049e2
	eor      r3, r3, r1               ; 0201AB28 013023e0
	and      r2, r2, #0xf             ; 0201AB2C 0f2002e2
	ldr      r1, [sp, r2, lsl #2]     ; 0201AB30 02119de7
	and      r2, sb, #0xf             ; 0201AB34 0f2009e2
	eor      r3, r3, r1               ; 0201AB38 013023e0
	ror      r3, r3, #0x1f            ; 0201AB3C e33fa0e1
	str      r3, [sp, r2, lsl #2]     ; 0201AB40 02318de7
	and      lr, sb, #0xf             ; 0201AB44 0fe009e2
	ldr      lr, [sp, lr, lsl #2]     ; 0201AB48 0ee19de7
	add      sl, sl, r8               ; 0201AB4C 08a08ae0
	add      sl, sl, lr               ; 0201AB50 0ea08ae0
	add      sl, sl, r4, ror #27      ; 0201AB54 e4ad8ae0
	mov      r8, r7                   ; 0201AB58 0780a0e1
	mov      r7, r6                   ; 0201AB5C 0670a0e1
	ror      r6, r5, #2               ; 0201AB60 6561a0e1
	mov      r5, r4                   ; 0201AB64 0450a0e1
	mov      r4, sl                   ; 0201AB68 0a40a0e1
	add      sb, sb, #1               ; 0201AB6C 019089e2
	cmp      sb, #0x50                ; 0201AB70 500059e3
	bne      .loc_0201AAF0            ; 0201AB74 ddffff1a
	ldm      fp, {r1, r2, r3, sb, sl} ; 0201AB78 0e069be8
	add      r1, r1, r4               ; 0201AB7C 041081e0
	add      r2, r2, r5               ; 0201AB80 052082e0
	add      r3, r3, r6               ; 0201AB84 063083e0
	add      sb, sb, r7               ; 0201AB88 079089e0
	add      sl, sl, r8               ; 0201AB8C 08a08ae0
	stm      fp, {r1, r2, r3, sb, sl} ; 0201AB90 0e068be8
	add      sp, sp, #0x40            ; 0201AB94 40d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, ip, pc} ; 0201AB98 f09fbde8


CacheMpu_0201AB9C::
; General logic (not yet identified)
; arm at 0x0201AB9C, 0xA0 bytes, class: cache_mpu
; calls: MiCpuCopy8, CacheMpu_02006138
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0201AB9C 70402de9
	sub      sp, sp, #8               ; 0201ABA0 08d04de2
	movs     r6, r0                   ; 0201ABA4 0060b0e1
	addeq    sp, sp, #8               ; 0201ABA8 08d08d02
	moveq    r0, #0                   ; 0201ABAC 0000a003
	popeq    {r4, r5, r6, pc}         ; 0201ABB0 7080bd08
	ldrh     r0, [r6, #0x3c]          ; 0201ABB4 bc03d6e1
	cmp      r0, #0                   ; 0201ABB8 000050e3
	addeq    sp, sp, #8               ; 0201ABBC 08d08d02
	moveq    r0, #0                   ; 0201ABC0 0000a003
	popeq    {r4, r5, r6, pc}         ; 0201ABC4 7080bd08
	add      r5, sp, #0               ; 0201ABC8 00508de2
	mov      r4, #8                   ; 0201ABCC 0840a0e3
	mov      r1, r5                   ; 0201ABD0 0510a0e1
	mov      r2, r4                   ; 0201ABD4 0420a0e1
	add      r0, r6, #0x50            ; 0201ABD8 500086e2
	bl       MiCpuCopy8               ; 0201ABDC 47b5ffeb
	mov      r0, r5                   ; 0201ABE0 0500a0e1
	mov      r1, r4                   ; 0201ABE4 0410a0e1
	bl       CacheMpu_02006138        ; 0201ABE8 52adffeb
	ldr      r0, [r6, #0x44]          ; 0201ABEC 440096e5
	cmp      r0, #0                   ; 0201ABF0 000050e3
	bne      .loc_0201AC2C            ; 0201ABF4 0c00001a
	ldrh     r1, [sp]                 ; 0201ABF8 b010dde1
	add      r0, r4, #0x2340          ; 0201ABFC 8d0d84e2
	cmp      r1, r0                   ; 0201AC00 000051e1
	beq      .loc_0201AC18            ; 0201AC04 0300000a
	ldrh     r1, [sp]                 ; 0201AC08 b010dde1
	ldr      r0, [pc, #0x24]          ; 0201AC0C 24009fe5
	cmp      r1, r0                   ; 0201AC10 000051e1
	bne      .loc_0201AC2C            ; 0201AC14 0400001a
.loc_0201AC18:
	ldrh     r0, [sp, #6]             ; 0201AC18 b600dde1
	cmp      r0, #4                   ; 0201AC1C 040050e3
	addeq    sp, sp, #8               ; 0201AC20 08d08d02
	moveq    r0, #1                   ; 0201AC24 0100a003
	popeq    {r4, r5, r6, pc}         ; 0201AC28 7080bd08
.loc_0201AC2C:
	mov      r0, #0                   ; 0201AC2C 0000a0e3
	add      sp, sp, #8               ; 0201AC30 08d08de2
	pop      {r4, r5, r6, pc}         ; 0201AC34 7080bde8
	.word    0x0000BD8A          ; 0201AC38


Strcpy::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0201AC3C, 0x34 bytes, class: memcpy
; called from 18 known site(s)
	.arm
	ldrsb    r2, [r1]                 ; 0201AC3C d020d1e1
	mov      r3, r0                   ; 0201AC40 0030a0e1
	cmp      r2, #0                   ; 0201AC44 000052e3
	beq      .loc_0201AC60            ; 0201AC48 0400000a
.loc_0201AC4C:
	ldrsb    r2, [r1]                 ; 0201AC4C d020d1e1
	strb     r2, [r0], #1             ; 0201AC50 0120c0e4
	ldrsb    r2, [r1, #1]!            ; 0201AC54 d120f1e1
	cmp      r2, #0                   ; 0201AC58 000052e3
	bne      .loc_0201AC4C            ; 0201AC5C faffff1a
.loc_0201AC60:
	mov      r1, #0                   ; 0201AC60 0010a0e3
	strb     r1, [r0]                 ; 0201AC64 0010c0e5
	mov      r0, r3                   ; 0201AC68 0300a0e1
	bx       lr                       ; 0201AC6C 1eff2fe1

