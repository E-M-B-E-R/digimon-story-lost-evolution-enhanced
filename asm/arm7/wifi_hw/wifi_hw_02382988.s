; wifi_hw/wifi_hw_02382988.s  0x02382988-0x0238304C  (wifi_hw)
; WiFi hardware access. Categories are heuristic.

	.text


WifiHw_02382988::
; Accesses hardware: WiFi hardware
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02382988, 0x140 bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02382988 f84f2de9
	ldr      fp, [pc, #0x1b0]         ; 0238298C b0b19fe5
	mov      sl, #2                   ; 02382990 02a0a0e3
	ldr      r1, [fp]                 ; 02382994 00109be5
	mov      r5, #0                   ; 02382998 0050a0e3
	add      r0, r1, #0x2c            ; 0238299C 2c0081e2
	add      r8, r0, #0x400           ; 023829A0 018b80e2
	; HW: WiFi hardware
	ldr      r0, [pc, #0x19c]         ; 023829A4 9c019fe5
	add      r7, r1, #0x344           ; 023829A8 d17f81e2
	; HW: WiFi hardware
	add      r4, r0, #0x6e            ; 023829AC 6e4080e2
.loc_023829B0:
	mov      r0, #0x14                ; 023829B0 1400a0e3
	lsl      r6, sl, #2               ; 023829B4 0a61a0e1
	mla      sb, sl, r0, r8           ; 023829B8 9a8029e0
	add      r0, r6, #0x4800000       ; 023829BC 120586e2
	add      r0, r0, #0x8000          ; 023829C0 020980e2
	ldrh     r0, [r0, #0xa0]          ; 023829C4 b00ad0e1
	tst      r0, #0x8000              ; 023829C8 020910e3
	bne      .loc_02382B34            ; 023829CC 5800001a
	ldrh     r0, [sb]                 ; 023829D0 b000d9e1
	cmp      r0, #0                   ; 023829D4 000050e3
	beq      .loc_02382B34            ; 023829D8 5500000a
	ldr      r1, [sb, #0xc]           ; 023829DC 0c1099e5
	cmp      r1, #0                   ; 023829E0 000051e3
	beq      .loc_02382B14            ; 023829E4 4a00000a
	ldr      r0, [sb, #8]             ; 023829E8 080099e5
	ldrh     r0, [r0]                 ; 023829EC b000d0e1
	strh     r0, [r1, #8]             ; 023829F0 b800c1e1
	ldr      r1, [sb, #8]             ; 023829F4 081099e5
	ldr      r0, [sb, #0xc]           ; 023829F8 0c0099e5
	ldrh     r1, [r1, #0xc]           ; 023829FC bc10d1e1
	strh     r1, [r0, #0x14]          ; 02382A00 b411c0e1
	ldr      r0, [sb, #8]             ; 02382A04 080099e5
	ldrh     r1, [r0, #0xc]           ; 02382A08 bc10d0e1
	tst      r1, #0x4000              ; 02382A0C 010911e3
	beq      .loc_02382AEC            ; 02382A10 3500000a
	ldr      r1, [fp]                 ; 02382A14 00109be5
	add      r1, r1, #0x600           ; 02382A18 061c81e2
	ldrh     r1, [r1, #0x94]          ; 02382A1C b419d1e1
	tst      r1, #8                   ; 02382A20 080011e3
	beq      .loc_02382ACC            ; 02382A24 2800000a
	ldrh     r1, [r0, #0xa]           ; 02382A28 ba10d0e1
	add      r2, r0, #0xc             ; 02382A2C 0c2080e2
	add      r1, r2, r1               ; 02382A30 011082e0
	sub      r1, r1, #7               ; 02382A34 071041e2
	bic      r2, r1, #1               ; 02382A38 0120c1e3
	ldrh     r1, [r2]                 ; 02382A3C b010d2e1
	cmp      r1, #0                   ; 02382A40 000051e3
	ldrheq   r1, [r2, #2]             ; 02382A44 b210d201
	cmpeq    r1, #0                   ; 02382A48 00005103
	bne      .loc_02382ACC            ; 02382A4C 1e00001a
	; HW: WiFi hardware
	ldr      r0, [pc, #0xf0]          ; 02382A50 f0009fe5
	mov      r1, #0x8000              ; 02382A54 0219a0e3
	; HW: WiFi hardware
	strh     r5, [r0]                 ; 02382A58 b050c0e1
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 02382A5C b010c0e1
	ldrh     r0, [r7, #0xba]          ; 02382A60 ba0bd7e1
	add      r0, r0, #1               ; 02382A64 010080e2
	strh     r0, [r7, #0xba]          ; 02382A68 ba0bc7e1
	ldr      r0, [sb, #0xc]           ; 02382A6C 0c0099e5
	bl       #0x1379418               ; 02382A70 68dabfeb
	cmp      r0, #0                   ; 02382A74 000050e3
	ldreq    r0, [sb, #0xc]           ; 02382A78 0c009905
	strheq   r5, [r0, #0xc]           ; 02382A7C bc50c001
	ldrheq   r0, [r6, r4]             ; 02382A80 b4009601
	orreq    r0, r0, #0x8000          ; 02382A84 02098003
	strheq   r0, [r6, r4]             ; 02382A88 b4008601
	beq      .loc_02382B34            ; 02382A8C 2800000a
	ldr      r2, [sb, #0xc]           ; 02382A90 0c2099e5
	mov      r0, #2                   ; 02382A94 0200a0e3
	strh     r0, [r2, #8]             ; 02382A98 b800c2e1
	ldrh     r0, [sb, #4]             ; 02382A9C b400d9e1
	mov      r1, #1                   ; 02382AA0 0110a0e3
	add      r0, r0, #1               ; 02382AA4 010080e2
	strh     r0, [sb, #4]             ; 02382AA8 b400c9e1
	ldrh     r0, [r8, #0xae]          ; 02382AAC be0ad8e1
	add      r0, r0, #1               ; 02382AB0 010080e2
	strh     r0, [r8, #0xae]          ; 02382AB4 be0ac8e1
	ldr      r0, [sb, #0xc]           ; 02382AB8 0c0099e5
	ldr      r2, [sb, #0x10]          ; 02382ABC 102099e5
	mov      lr, pc                   ; 02382AC0 0fe0a0e1
	bx       r2                       ; 02382AC4 12ff2fe1


WifiHw_02382AC8::
; Leaf function (calls nothing)
; arm at 0x02382AC8, 0x84 bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	b        .loc_02382B34            ; 02382AC8 190000ea
.loc_02382ACC:
	ldrh     r0, [r0, #4]             ; 02382ACC b400d0e1
	ldr      r2, [sb, #0xc]           ; 02382AD0 0c2099e5
	and      r0, r0, #0xff            ; 02382AD4 ff0000e2
	lsl      r0, r0, #0x10            ; 02382AD8 0008a0e1
	ldrh     r1, [r2, #0xc]           ; 02382ADC bc10d2e1
	add      r0, r1, r0, lsr #16      ; 02382AE0 200881e0
	strh     r0, [r2, #0xc]           ; 02382AE4 bc00c2e1
	b        .loc_02382AFC            ; 02382AE8 030000ea
.loc_02382AEC:
	ldrh     r1, [r0, #4]             ; 02382AEC b410d0e1
	ldr      r0, [sb, #0xc]           ; 02382AF0 0c0099e5
	and      r1, r1, #0xff            ; 02382AF4 ff1001e2
	strh     r1, [r0, #0xc]           ; 02382AF8 bc10c0e1
.loc_02382AFC:
	ldrh     r0, [sb, #4]             ; 02382AFC b400d9e1
	mov      r1, #2                   ; 02382B00 0210a0e3
	add      r0, r0, #1               ; 02382B04 010080e2
	strh     r0, [sb, #4]             ; 02382B08 b400c9e1
	ldr      r0, [sb, #0xc]           ; 02382B0C 0c0099e5
	b        .loc_02382B28            ; 02382B10 040000ea
.loc_02382B14:
	ldrh     r0, [sb, #4]             ; 02382B14 b400d9e1
	mov      r1, #3                   ; 02382B18 0310a0e3
	add      r0, r0, #1               ; 02382B1C 010080e2
	strh     r0, [sb, #4]             ; 02382B20 b400c9e1
	ldr      r0, [sb, #8]             ; 02382B24 080099e5
.loc_02382B28:
	ldr      r2, [sb, #0x10]          ; 02382B28 102099e5
	mov      lr, pc                   ; 02382B2C 0fe0a0e1
	bx       r2                       ; 02382B30 12ff2fe1
.loc_02382B34:
	subs     sl, sl, #1               ; 02382B34 01a05ae2
	bpl      .loc_023829B0            ; 02382B38 9cffff5a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02382B3C f84fbde8
	bx       lr                       ; 02382B40 1eff2fe1
	.word    0x0380FFF4          ; 02382B44
	; HW: WiFi hardware
	.word    0x04808032          ; 02382B48


WifiHw_02382B4C::
; Accesses hardware: WiFi hardware
; Contains a loop
; arm at 0x02382B4C, 0x30C bytes, class: wifi_hw
; calls: WifiHw_023828B4, Irq_02382FDC, Irq_02380BF4, Irq_02380808, Irq_02380B74
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02382B4C f84f2de9
	ldr      r5, [pc, #0x2e4]         ; 02382B50 e4529fe5
	; HW: WiFi hardware
	ldr      fp, [pc, #0x2e4]         ; 02382B54 e4b29fe5
	ldr      r4, [r5]                 ; 02382B58 004095e5
	add      r0, r4, #0xdc            ; 02382B5C dc0084e2
	add      r6, r0, #0x400           ; 02382B60 016b80e2
.loc_02382B64:
	; HW: WiFi hardware
	ldrh     r7, [fp]                 ; 02382B64 b070dbe1
	ldrh     r0, [r6, #4]             ; 02382B68 b400d6e1
	cmp      r7, r0                   ; 02382B6C 000057e1
	beq      .loc_02382E34            ; 02382B70 af00000a
	ldr      r0, [pc, #0x2c8]         ; 02382B74 c8029fe5
	cmp      r7, r0                   ; 02382B78 000057e1
	blo      .loc_02382B84            ; 02382B7C 0000003a
	bl       #0x13733f8               ; 02382B80 1cc2bfeb
.loc_02382B84:
	lsl      r7, r7, #1               ; 02382B84 8770a0e1
	add      r0, r7, #0x4000          ; 02382B88 010987e2
	add      r8, r0, #0x4800000       ; 02382B8C 128580e2
	add      r0, r8, #2               ; 02382B90 020088e2
	bl       WifiHw_023828B4          ; 02382B94 46ffffeb
	add      r1, r7, #0x4800000       ; 02382B98 121587e2
	add      r1, r1, #0x4000          ; 02382B9C 011981e2
	ldrh     r2, [r1]                 ; 02382BA0 b020d1e1
	ldr      r1, [pc, #0x29c]         ; 02382BA4 9c129fe5
	ldrh     r7, [r0]                 ; 02382BA8 b070d0e1
	cmp      r2, r1                   ; 02382BAC 010052e1
	; HW: WiFi hardware
	strheq   r7, [fp]                 ; 02382BB0 b070cb01
	beq      .loc_02382B64            ; 02382BB4 eaffff0a
	add      r0, r8, #8               ; 02382BB8 080088e2
	bl       WifiHw_023828B4          ; 02382BBC 3cffffeb
	ldrh     r1, [r0]                 ; 02382BC0 b010d0e1
	mov      r0, r8                   ; 02382BC4 0800a0e1
	bl       Irq_02382FDC             ; 02382BC8 030100eb
	movs     sb, r0                   ; 02382BCC 0090b0e1
	; HW: WiFi hardware
	strh     r7, [fp]                 ; 02382BD0 b070cbe1
	bne      .loc_02382BFC            ; 02382BD4 0800001a
	ldrh     r0, [r8]                 ; 02382BD8 b000d8e1
	and      r0, r0, #0xf             ; 02382BDC 0f0000e2
	cmp      r0, #0xc                 ; 02382BE0 0c0050e3
	bne      .loc_02382BF0            ; 02382BE4 0100001a
	mov      r0, #0x10                ; 02382BE8 1000a0e3
	b        .loc_02382BF4            ; 02382BEC 000000ea
.loc_02382BF0:
	mov      r0, #8                   ; 02382BF0 0800a0e3
.loc_02382BF4:
	bl       #0x1374280               ; 02382BF4 a1c5bfeb
	b        .loc_02382B64            ; 02382BF8 d9ffffea
.loc_02382BFC:
	ldr      r0, [r5]                 ; 02382BFC 000095e5
	add      r0, r0, #0x600           ; 02382C00 060c80e2
	ldrh     r0, [r0, #0x94]          ; 02382C04 b409d0e1
	tst      r0, #8                   ; 02382C08 080010e3
	beq      .loc_02382C20            ; 02382C0C 0300000a
	ldrh     r0, [sb, #0x14]          ; 02382C10 b401d9e1
	tst      r0, #0x4000              ; 02382C14 010910e3
	movne    r0, #0                   ; 02382C18 0000a013
	strhne   r0, [r6, #2]             ; 02382C1C b200c611
.loc_02382C20:
	ldrh     r0, [sb, #8]             ; 02382C20 b800d9e1
	mov      sl, #1                   ; 02382C24 01a0a0e3
	mov      r7, sl                   ; 02382C28 0a70a0e1
	tst      r0, #0x200               ; 02382C2C 020c10e3
	beq      .loc_02382C78            ; 02382C30 1000000a
	ldrh     r0, [sb, #0x14]          ; 02382C34 b401d9e1
	lsl      r0, r0, #0x15            ; 02382C38 800aa0e1
	lsr      r0, r0, #0x1f            ; 02382C3C a00fa0e1
	cmp      r0, #1                   ; 02382C40 010050e3
	beq      .loc_02382C58            ; 02382C44 0300000a
	ldrh     r0, [sb, #0x2a]          ; 02382C48 ba02d9e1
	lsl      r0, r0, #0x1c            ; 02382C4C 000ea0e1
	lsrs     r0, r0, #0x1c            ; 02382C50 200eb0e1
	beq      .loc_02382DD8            ; 02382C54 5f00000a
.loc_02382C58:
	add      r0, r4, #0x188           ; 02382C58 620f84e2
	add      r1, r4, #0x1e8           ; 02382C5C 7a1f84e2
	sub      r2, sb, #0x10            ; 02382C60 102049e2
	mov      r7, #0                   ; 02382C64 0070a0e3
	bl       Irq_02380BF4             ; 02382C68 e1f7ffeb
	mov      r0, #2                   ; 02382C6C 0200a0e3
	mov      r1, #9                   ; 02382C70 0910a0e3
.loc_02382C74:
	b        .loc_02382D20            ; 02382C74 290000ea
.loc_02382C78:
	and      r0, r0, #0xf             ; 02382C78 0f0000e2
	cmp      r0, #0xf                 ; 02382C7C 0f0050e3
	bhi      .loc_02382DD8            ; 02382C80 5400008a
	add      r0, pc, r0, lsl #1       ; 02382C84 80008fe0
	ldrh     r0, [r0, #4]             ; 02382C88 b400d0e1
	add      pc, pc, r0               ; 02382C8C 00f08fe0
	.word    0x004C0064          ; 02382C90
	.word    0x01440144          ; 02382C94
	.word    0x00940144          ; 02382C98
	.word    0x01440144          ; 02382C9C
	.word    0x0144001C          ; 02382CA0
	.word    0x01440144          ; 02382CA4
	.word    0x011400CC          ; 02382CA8
	.word    0x00AC00AC          ; 02382CAC
.loc_02382CB0:
	ldrh     r0, [sb, #0x14]          ; 02382CB0 b401d9e1
	and      r0, r0, #0xf             ; 02382CB4 0f0000e2
	cmp      r0, #8                   ; 02382CB8 080050e3
	bne      .loc_02382DD8            ; 02382CBC 4500001a
	add      r0, r4, #0x188           ; 02382CC0 620f84e2
	add      r1, r4, #0x1c4           ; 02382CC4 711f84e2
	sub      r2, sb, #0x10            ; 02382CC8 102049e2
	mov      r7, #0                   ; 02382CCC 0070a0e3
	bl       Irq_02380BF4             ; 02382CD0 c7f7ffeb
	mov      r0, #2                   ; 02382CD4 0200a0e3
	mov      r1, #6                   ; 02382CD8 0610a0e3
	b        .loc_02382C74            ; 02382CDC e4ffffea
.loc_02382CE0:
	ldrh     r0, [sb, #0x14]          ; 02382CE0 b401d9e1
	cmp      r0, #0x80                ; 02382CE4 800050e3
	bne      .loc_02382DD8            ; 02382CE8 3a00001a
	mov      r0, sb                   ; 02382CEC 0900a0e1
	bl       #0x137b994               ; 02382CF0 27e3bfeb
	b        .loc_02382DD8            ; 02382CF4 370000ea
.loc_02382CF8:
	ldrh     r0, [sb, #0x14]          ; 02382CF8 b401d9e1
	tst      r0, #0xf                 ; 02382CFC 0f0010e3
	bne      .loc_02382DD8            ; 02382D00 3400001a
.loc_02382D04:
	add      r0, r4, #0x188           ; 02382D04 620f84e2
	add      r1, r4, #0x1dc           ; 02382D08 771f84e2
	sub      r2, sb, #0x10            ; 02382D0C 102049e2
	mov      r7, #0                   ; 02382D10 0070a0e3
	bl       Irq_02380BF4             ; 02382D14 b6f7ffeb
	mov      r0, sl                   ; 02382D18 0a00a0e1
	mov      r1, #7                   ; 02382D1C 0710a0e3
.loc_02382D20:
	bl       Irq_02380808             ; 02382D20 b8f6ffeb
	b        .loc_02382DD8            ; 02382D24 2b0000ea
.loc_02382D28:
	ldrh     r1, [sb, #0x14]          ; 02382D28 b411d9e1
	rsb      r0, sl, #0xe800          ; 02382D2C 3a0b6ae2
	and      r0, r1, r0               ; 02382D30 000001e0
	cmp      r0, #0xa4                ; 02382D34 a40050e3
	bne      .loc_02382DD8            ; 02382D38 2600001a
	b        .loc_02382D04            ; 02382D3C f0ffffea
.loc_02382D40:
	ldrh     r1, [sb, #0x14]          ; 02382D40 b411d9e1
	ldr      r0, [pc, #0x100]         ; 02382D44 00019fe5
	and      r0, r1, r0               ; 02382D48 000001e0
	cmp      r0, #0x118               ; 02382D4C 460f50e3
	bne      .loc_02382DD8            ; 02382D50 2000001a
	mov      r0, sb                   ; 02382D54 0900a0e1
	bl       #0x137b714               ; 02382D58 6de2bfeb
	b        .loc_02382DD8            ; 02382D5C 1d0000ea
.loc_02382D60:
	ldrh     r1, [sb, #0x14]          ; 02382D60 b411d9e1
	rsb      r0, sl, #0xe800          ; 02382D64 3a0b6ae2
	and      r0, r1, r0               ; 02382D68 000001e0
	cmp      r0, #0x228               ; 02382D6C 8a0f50e3
	bne      .loc_02382DD8            ; 02382D70 1800001a
	ldr      r0, [r5]                 ; 02382D74 000095e5
	add      r0, r0, #0x300           ; 02382D78 030c80e2
	ldrh     r0, [r0, #0x54]          ; 02382D7C b405d0e1
	cmp      r0, #0                   ; 02382D80 000050e3
	; HW: WiFi hardware
	ldreq    r0, [pc, #0xc4]          ; 02382D84 c4009f05
	; HW: WiFi hardware
	strheq   sl, [r0]                 ; 02382D88 b0a0c001
	ldr      r2, [r5]                 ; 02382D8C 002095e5
	mov      r0, sb                   ; 02382D90 0900a0e1
	ldr      r1, [r2, #0x5b0]         ; 02382D94 b01592e5
	add      r1, r1, #1               ; 02382D98 011081e2
	str      r1, [r2, #0x5b0]         ; 02382D9C b01582e5
	bl       #0x137b584               ; 02382DA0 f7e1bfeb
	b        .loc_02382DD4            ; 02382DA4 0a0000ea
.loc_02382DA8:
	ldrh     r1, [sb, #0x14]          ; 02382DA8 b411d9e1
	rsb      r0, sl, #0xe800          ; 02382DAC 3a0b6ae2
	and      r0, r1, r0               ; 02382DB0 000001e0
	cmp      r0, #0x218               ; 02382DB4 860f50e3
	bne      .loc_02382DD8            ; 02382DB8 0600001a
	ldr      r2, [r5]                 ; 02382DBC 002095e5
	mov      r0, sb                   ; 02382DC0 0900a0e1
	ldr      r1, [r2, #0x5b4]         ; 02382DC4 b41592e5
	add      r1, r1, #1               ; 02382DC8 011081e2
	str      r1, [r2, #0x5b4]         ; 02382DCC b41582e5
	bl       #0x137b8c0               ; 02382DD0 bae2bfeb
.loc_02382DD4:
	mov      r7, r0                   ; 02382DD4 0070a0e1
.loc_02382DD8:
	cmp      r7, #0                   ; 02382DD8 000057e3
	beq      .loc_02382DEC            ; 02382DDC 0200000a
	add      r0, r4, #0x188           ; 02382DE0 620f84e2
	sub      r1, sb, #0x10            ; 02382DE4 101049e2
	bl       Irq_02380B74             ; 02382DE8 61f7ffeb
.loc_02382DEC:
	ldr      r0, [r5]                 ; 02382DEC 000095e5
	add      r0, r0, #0x600           ; 02382DF0 060c80e2
	ldrh     r0, [r0, #0x94]          ; 02382DF4 b409d0e1
	tst      r0, #1                   ; 02382DF8 010010e3
	beq      .loc_02382B64            ; 02382DFC 58ffff0a
	ldr      r2, [pc, #0x40]          ; 02382E00 40209fe5
	; HW: WiFi hardware
	ldr      r1, [pc, #0x48]          ; 02382E04 48109fe5
	mov      r3, #0                   ; 02382E08 0030a0e3
.loc_02382E0C:
	cmp      r8, r1                   ; 02382E0C 010058e1
	ldrhs    r0, [r5]                 ; 02382E10 00009525
	add      r3, r3, #1               ; 02382E14 013083e2
	addhs    r0, r0, #0x300           ; 02382E18 030c8022
	ldrhhs   r0, [r0, #0xde]          ; 02382E1C be0dd021
	subhs    r8, r8, r0               ; 02382E20 00804820
	cmp      r3, #7                   ; 02382E24 070053e3
	strh     r2, [r8], #2             ; 02382E28 b220c8e0
	blo      .loc_02382E0C            ; 02382E2C f6ffff3a
	b        .loc_02382B64            ; 02382E30 4bffffea
.loc_02382E34:
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02382E34 f84fbde8
	bx       lr                       ; 02382E38 1eff2fe1
	.word    0x0380FFF4          ; 02382E3C
	; HW: WiFi hardware
	.word    0x0480805A          ; 02382E40
	.word    0x000008C6          ; 02382E44
	.word    0x0000FFFF          ; 02382E48
	.word    0x0000E7BF          ; 02382E4C
	; HW: WiFi hardware
	.word    0x0480803C          ; 02382E50
	; HW: WiFi hardware
	.word    0x04805F60          ; 02382E54


WifiHw_02382E58::
; General logic (not yet identified)
; arm at 0x02382E58, 0xC8 bytes, class: wifi_hw
; calls: WifiHw_02382B4C, Irq_02380FB4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02382E58 38402de9
	ldr      r4, [pc, #0xb8]          ; 02382E5C b8409fe5
	ldr      r0, [r4]                 ; 02382E60 000094e5
	add      r0, r0, #0x2c            ; 02382E64 2c0080e2
	add      r5, r0, #0x400           ; 02382E68 015b80e2
	ldrh     r0, [r5, #0x3c]          ; 02382E6C bc03d5e1
	cmp      r0, #0                   ; 02382E70 000050e3
	beq      .loc_02382F14            ; 02382E74 2600000a
	ldr      r1, [r5, #0x90]          ; 02382E78 901095e5
	ldr      r0, [r5, #0x44]          ; 02382E7C 440095e5
	ldrh     r1, [r1, #0x10]          ; 02382E80 b011d1e1
	ldrh     r0, [r0, #2]             ; 02382E84 b200d0e1
	cmp      r1, r0                   ; 02382E88 000051e1
	beq      .loc_02382E94            ; 02382E8C 0000000a
	bl       WifiHw_02382B4C          ; 02382E90 2dffffeb
.loc_02382E94:
	ldr      r0, [r5, #0x44]          ; 02382E94 440095e5
	ldr      r1, [r4]                 ; 02382E98 001094e5
	ldrh     r0, [r0, #4]             ; 02382E9C b400d0e1
	ands     r2, r0, #0xff            ; 02382EA0 ff2010e2
	ldr      r0, [r1, #0x5a4]         ; 02382EA4 a40591e5
	addne    r0, r0, r2               ; 02382EA8 02008010
	addeq    r0, r0, #1               ; 02382EAC 01008002
	str      r0, [r1, #0x5a4]         ; 02382EB0 a40581e5
	ldrh     r1, [r5, #0x40]          ; 02382EB4 b014d5e1
	mov      r0, #0                   ; 02382EB8 0000a0e3
	add      r1, r1, #1               ; 02382EBC 011081e2
	strh     r1, [r5, #0x40]          ; 02382EC0 b014c5e1
	ldr      r3, [r5, #0x90]          ; 02382EC4 903095e5
	ldr      r1, [r5, #0x44]          ; 02382EC8 441095e5
	ldrh     r2, [r3, #0x10]          ; 02382ECC b021d3e1
	ldrh     r1, [r1, #2]             ; 02382ED0 b210d1e1
	eor      r1, r2, r1               ; 02382ED4 011022e0
	strh     r1, [r3, #0x12]          ; 02382ED8 b211c3e1
	ldr      r1, [r5, #0x90]          ; 02382EDC 901095e5
	ldrh     r1, [r1, #0x10]          ; 02382EE0 b011d1e1
	strh     r1, [r5, #0xa0]          ; 02382EE4 b01ac5e1
	strh     r0, [r5, #0x3c]          ; 02382EE8 bc03c5e1
	ldr      r0, [r4]                 ; 02382EEC 000094e5
	add      r0, r0, #0x300           ; 02382EF0 030c80e2
	ldrh     r0, [r0, #0xea]          ; 02382EF4 ba0ed0e1
	cmp      r0, #0                   ; 02382EF8 000050e3
	beq      .loc_02382F04            ; 02382EFC 0000000a
	bl       #0x13730e8               ; 02382F00 78c0bfeb
.loc_02382F04:
	ldr      r0, [r4]                 ; 02382F04 000094e5
	ldr      r1, [r5, #0x90]          ; 02382F08 901095e5
	add      r0, r0, #0x188           ; 02382F0C 620f80e2
	bl       Irq_02380FB4             ; 02382F10 27f8ffeb
.loc_02382F14:
	pop      {r3, r4, r5, lr}         ; 02382F14 3840bde8
	bx       lr                       ; 02382F18 1eff2fe1
	.word    0x0380FFF4          ; 02382F1C


WifiHw_02382F20::
; Accesses hardware: WiFi hardware
; Leaf function (calls nothing)
; arm at 0x02382F20, 0xBC bytes, class: wifi_hw
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02382F20 10402de9
	ldr      r0, [pc, #0xa4]          ; 02382F24 a4009fe5
	; HW: WiFi hardware
	ldr      r2, [pc, #0xa4]          ; 02382F28 a4209fe5
	ldr      r1, [r0]                 ; 02382F2C 001090e5
	; HW: WiFi hardware
	ldrh     r0, [r2]                 ; 02382F30 b000d2e1
	add      r4, r1, #0x17c           ; 02382F34 5f4f81e2
	cmp      r0, #0                   ; 02382F38 000050e3
	bne      .loc_02382F5C            ; 02382F3C 0600001a
	ldrh     r0, [r4, #0x38]          ; 02382F40 b803d4e1
	cmp      r0, #0                   ; 02382F44 000050e3
	beq      .loc_02382F5C            ; 02382F48 0300000a
	mov      r1, #8                   ; 02382F4C 0810a0e3
	mov      r0, #2                   ; 02382F50 0200a0e3
	; HW: WiFi hardware
	strh     r1, [r2, #0x26]          ; 02382F54 b612c2e1
	b        .loc_02382FC4            ; 02382F58 190000ea
.loc_02382F5C:
	add      r0, r1, #0x500           ; 02382F5C 050c81e2
	ldrh     r1, [r0, #0x36]          ; 02382F60 b613d0e1
	ldrh     r2, [r0, #0x32]          ; 02382F64 b223d0e1
	mvn      r0, r1                   ; 02382F68 0100e0e1
	tst      r2, r0                   ; 02382F6C 000012e1
	bne      .loc_02382F94            ; 02382F70 0700001a
	; HW: WiFi hardware
	ldr      r0, [pc, #0x5c]          ; 02382F74 5c009fe5
	mov      r1, #8                   ; 02382F78 0810a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 02382F7C b010c0e1
	ldrh     r0, [r4, #0x38]          ; 02382F80 b803d4e1
	cmp      r0, #0                   ; 02382F84 000050e3
	beq      .loc_02382F94            ; 02382F88 0100000a
	mov      r0, #2                   ; 02382F8C 0200a0e3
	bl       #0x1379094               ; 02382F90 3fd8bfeb
.loc_02382F94:
	; HW: WiFi hardware
	ldr      r0, [pc, #0x3c]          ; 02382F94 3c009fe5
	mov      r1, #5                   ; 02382F98 0510a0e3
	; HW: WiFi hardware
	strh     r1, [r0]                 ; 02382F9C b010c0e1
	ldrh     r0, [r4, #0x2c]          ; 02382FA0 bc02d4e1
	cmp      r0, #0                   ; 02382FA4 000050e3
	beq      .loc_02382FB4            ; 02382FA8 0100000a
	mov      r0, #1                   ; 02382FAC 0100a0e3
	bl       #0x1379094               ; 02382FB0 37d8bfeb
.loc_02382FB4:
	ldrh     r0, [r4, #0x20]          ; 02382FB4 b002d4e1
	cmp      r0, #0                   ; 02382FB8 000050e3
	beq      .loc_02382FC8            ; 02382FBC 0100000a
	mov      r0, #0                   ; 02382FC0 0000a0e3
.loc_02382FC4:
	bl       #0x1379094               ; 02382FC4 32d8bfeb
.loc_02382FC8:
	pop      {r4, lr}                 ; 02382FC8 1040bde8
	bx       lr                       ; 02382FCC 1eff2fe1
	.word    0x0380FFF4          ; 02382FD0
	; HW: WiFi hardware
	.word    0x04808088          ; 02382FD4
	; HW: WiFi hardware
	.word    0x048080AE          ; 02382FD8


Irq_02382FDC::
; General logic (not yet identified)
; arm at 0x02382FDC, 0x70 bytes, class: irq
; calls: Irq_02380ADC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02382FDC 70402de9
	ldr      r2, [pc, #0x60]          ; 02382FE0 60209fe5
	mov      r5, r1                   ; 02382FE4 0150a0e1
	ldr      r1, [r2]                 ; 02382FE8 001092e5
	mov      r6, r0                   ; 02382FEC 0060a0e1
	add      r0, r1, #0x188           ; 02382FF0 620f81e2
	add      r1, r5, #0x22            ; 02382FF4 221085e2
	bl       Irq_02380ADC             ; 02382FF8 b7f6ffeb
	movs     r4, r0                   ; 02382FFC 0040b0e1
	moveq    r0, #0                   ; 02383000 0000a003
	beq      .loc_02383040            ; 02383004 0d00000a
	mov      r1, r6                   ; 02383008 0610a0e1
	add      r0, r4, #0x18            ; 0238300C 180084e2
	add      r2, r5, #0xc             ; 02383010 0c2085e2
	bl       #0x1373e10               ; 02383014 7dc3bfeb
	sub      r0, r5, #0x18            ; 02383018 180045e2
	strh     r0, [r4, #0x16]          ; 0238301C b601c4e1
	ldrh     r0, [r4, #0x22]          ; 02383020 b202d4e1
	ldrh     r1, [r4, #0x1e]          ; 02383024 be11d4e1
	and      r0, r0, #0xff            ; 02383028 ff0000e2
	and      r1, r1, #0xff            ; 0238302C ff1001e2
	lsl      r0, r0, #0x10            ; 02383030 0008a0e1
	orr      r0, r1, r0, lsr #8       ; 02383034 200481e1
	strh     r0, [r4, #0x1e]          ; 02383038 be01c4e1
	add      r0, r4, #0x10            ; 0238303C 100084e2
.loc_02383040:
	pop      {r4, r5, r6, lr}         ; 02383040 7040bde8
	bx       lr                       ; 02383044 1eff2fe1
	.word    0x0380FFF4          ; 02383048

