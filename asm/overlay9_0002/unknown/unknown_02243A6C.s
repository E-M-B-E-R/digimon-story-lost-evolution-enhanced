; unknown/unknown_02243A6C.s  0x02243A6C-0x0224B9DC  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


Sub_02243A6C::
; General logic (not yet identified)
; arm at 0x02243A6C, 0x4E8 bytes
; calls: Sub_02243514, BattleDrawStatPair, Sub_02242DD4
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 02243A6C 000050e3
	beq      .loc_02243A94            ; 02243A70 0700000a
	bl       Sub_02243514             ; 02243A74 a6feffeb
	ldr      r0, [r8]                 ; 02243A78 000098e5
	add      r0, r0, #0x148           ; 02243A7C 520f80e2
	add      r0, r0, #0x400           ; 02243A80 010b80e2
	bl       Sub_020CA8C8             ; 02243A84 8f1bfaeb
	ldr      r0, [r8]                 ; 02243A88 000098e5
	mov      r1, #0x258               ; 02243A8C 961fa0e3
	str      r1, [r0, #0x6c4]         ; 02243A90 c41680e5
.loc_02243A94:
	ldr      r2, [r8]                 ; 02243A94 002098e5
	ldr      r0, [r2, #0x6a0]         ; 02243A98 a00692e5
	cmp      r0, r4                   ; 02243A9C 040050e1
	beq      .loc_02243AB8            ; 02243AA0 0400000a
	ldr      r1, [r2, #0x550]         ; 02243AA4 501592e5
	ldr      r2, [r2, #0x554]         ; 02243AA8 542592e5
	add      r1, r1, #0x18            ; 02243AAC 181081e2
	sub      r2, r2, #0x18            ; 02243AB0 182042e2
	bl       Sub_0208D814             ; 02243AB4 5627f9eb
.loc_02243AB8:
	ldr      r2, [r8]                 ; 02243AB8 002098e5
	ldr      r0, [r2, #0x6ac]         ; 02243ABC ac0692e5
	cmp      r0, r4                   ; 02243AC0 040050e1
	beq      .loc_02243BCC            ; 02243AC4 4000000a
	b        .loc_02243BB8            ; 02243AC8 3a0000ea
.loc_02243ACC:
	bl       BattleDrawStatPair       ; 02243ACC 5bfdffeb
	ldr      r1, [r8]                 ; 02243AD0 001098e5
	ldr      r0, [r1, #0x6c4]         ; 02243AD4 c40691e5
	add      r0, r0, #1               ; 02243AD8 010080e2
	str      r0, [r1, #0x6c4]         ; 02243ADC c40681e5
.loc_02243AE0:
	ldr      r2, [r8]                 ; 02243AE0 002098e5
	mov      r0, #1                   ; 02243AE4 0100a0e3
	ldr      r1, [r2, #0x6c8]         ; 02243AE8 c81692e5
	cmp      r1, #0                   ; 02243AEC 000051e3
	movge    r1, #0                   ; 02243AF0 0010a0a3
	strge    r1, [r2, #0x6c8]         ; 02243AF4 c81682a5
	bge      .loc_02243B24            ; 02243AF8 090000aa
	add      r0, r1, #8               ; 02243AFC 080081e2
	str      r0, [r2, #0x6c8]         ; 02243B00 c80682e5
	mov      r0, #6                   ; 02243B04 0600a0e3
	bl       Sub_02242DD4             ; 02243B08 b1fcffeb
	ldr      r1, [r8]                 ; 02243B0C 001098e5
	mov      r0, #0                   ; 02243B10 0000a0e3
	add      r1, r1, #0x600           ; 02243B14 061c81e2
	ldrsh    r2, [r1, #0xfa]          ; 02243B18 fa2fd1e1
	add      r2, r2, #1               ; 02243B1C 012082e2
	strh     r2, [r1, #0xfa]          ; 02243B20 ba2fc1e1
.loc_02243B24:
	ldr      r2, [r8]                 ; 02243B24 002098e5
	ldr      r1, [r2, #0x550]         ; 02243B28 501592e5
	cmp      r1, #0                   ; 02243B2C 000051e3
	movge    r1, #0                   ; 02243B30 0010a0a3
	strge    r1, [r2, #0x550]         ; 02243B34 501582a5
	bge      .loc_02243B74            ; 02243B38 0d0000aa
	add      r0, r1, #8               ; 02243B3C 080081e2
	str      r0, [r2, #0x550]         ; 02243B40 500582e5
	ldr      r2, [r8]                 ; 02243B44 002098e5
	add      r0, r2, #0x144           ; 02243B48 510f82e2
	ldr      r1, [r2, #0x550]         ; 02243B4C 501592e5
	ldr      r2, [r2, #0x554]         ; 02243B50 542592e5
	add      r0, r0, #0x400           ; 02243B54 010b80e2
	bl       Sub_020CA8EC             ; 02243B58 631bfaeb
	ldr      r1, [r8]                 ; 02243B5C 001098e5
	mov      r0, #0                   ; 02243B60 0000a0e3
	add      r1, r1, #0x600           ; 02243B64 061c81e2
	ldrsh    r2, [r1, #0xfa]          ; 02243B68 fa2fd1e1
	add      r2, r2, #1               ; 02243B6C 012082e2
	strh     r2, [r1, #0xfa]          ; 02243B70 ba2fc1e1
.loc_02243B74:
	cmp      r0, #0                   ; 02243B74 000050e3
	ldrne    r0, [r8]                 ; 02243B78 00009815
	movne    r1, #0x64                ; 02243B7C 6410a013
	strne    r1, [r0, #0x6c4]         ; 02243B80 c4168015
	ldr      r2, [r8]                 ; 02243B84 002098e5
	ldr      r0, [r2, #0x6a0]         ; 02243B88 a00692e5
	cmp      r0, r4                   ; 02243B8C 040050e1
	beq      .loc_02243BA8            ; 02243B90 0400000a
	ldr      r1, [r2, #0x550]         ; 02243B94 501592e5
	ldr      r2, [r2, #0x554]         ; 02243B98 542592e5
	add      r1, r1, #0x18            ; 02243B9C 181081e2
	sub      r2, r2, #0x18            ; 02243BA0 182042e2
	bl       Sub_0208D814             ; 02243BA4 1a27f9eb
.loc_02243BA8:
	ldr      r2, [r8]                 ; 02243BA8 002098e5
	ldr      r0, [r2, #0x6ac]         ; 02243BAC ac0692e5
	cmp      r0, r4                   ; 02243BB0 040050e1
	beq      .loc_02243BCC            ; 02243BB4 0400000a
.loc_02243BB8:
	ldr      r1, [r2, #0x550]         ; 02243BB8 501592e5
	ldr      r2, [r2, #0x554]         ; 02243BBC 542592e5
	sub      r1, r1, #0xc             ; 02243BC0 0c1041e2
	sub      r2, r2, #0x14            ; 02243BC4 142042e2
	bl       Sub_0208D814             ; 02243BC8 1127f9eb
.loc_02243BCC:
	ldr      r1, [r8]                 ; 02243BCC 001098e5
	add      r0, r1, #0x700           ; 02243BD0 070c81e2
	ldrsh    r0, [r0, #0xe]           ; 02243BD4 fe00d0e1
	cmp      r0, #4                   ; 02243BD8 040050e3
	addls    pc, pc, r0, lsl #2       ; 02243BDC 00f18f90
	b        .loc_02243F38            ; 02243BE0 d40000ea
	.word    0xEA0000D3          ; 02243BE4
	.word    0xEA000002          ; 02243BE8
	.word    0xEA00004A          ; 02243BEC
	.word    0xEA00005B          ; 02243BF0
	.word    0xEA00008A          ; 02243BF4
	.word    0xE2810F52          ; 02243BF8
	.word    0xE2800B01          ; 02243BFC
	.word    0xEBFA1B30          ; 02243C00
	.word    0xE5982000          ; 02243C04
	.word    0xE5920550          ; 02243C08
	.word    0xE3500000          ; 02243C0C
	.word    0x128DD040          ; 02243C10
	.word    0x18BD8FF8          ; 02243C14
	.word    0xE2820C07          ; 02243C18
	.word    0xE1D000FC          ; 02243C1C
	.word    0xE3500000          ; 02243C20
	.word    0x0A000037          ; 02243C24
	.word    0xE5920548          ; 02243C28
	.word    0xE1500004          ; 02243C2C
	.word    0x1A00002A          ; 02243C30
	.word    0xE3A0101E          ; 02243C34
	.word    0xE5821714          ; 02243C38
	.word    0xE5983000          ; 02243C3C
	.word    0xE28D401C          ; 02243C40
	.word    0xE5932550          ; 02243C44
	.word    0xE5930714          ; 02243C48
	.word    0xE2822008          ; 02243C4C
	.word    0xE0820000          ; 02243C50
	.word    0xE5830558          ; 02243C54
	.word    0xE5983000          ; 02243C58
	.word    0xE1A00004          ; 02243C5C
	.word    0xE5932554          ; 02243C60
	.word    0xE2422020          ; 02243C64
	.word    0xE583255C          ; 02243C68
	.word    0xE5986000          ; 02243C6C
	.word    0xE3A03000          ; 02243C70
	.word    0xE5965558          ; 02243C74
	.word    0xE3A02001          ; 02243C78
	.word    0xE58D5000          ; 02243C7C
	.word    0xE596555C          ; 02243C80
	.word    0xE58D5004          ; 02243C84
	.word    0xEBFA1AC7          ; 02243C88
	.word    0xE5982000          ; 02243C8C
	.word    0xE3A00000          ; 02243C90
	.word    0xE88D0011          ; 02243C94
	.word    0xE2820C07          ; 02243C98
	.word    0xE1D030FC          ; 02243C9C
	.word    0xE2820F52          ; 02243CA0
	.word    0xE28D1008          ; 02243CA4
	.word    0xE7911103          ; 02243CA8
	.word    0xE3A02000          ; 02243CAC
	.word    0xE2800B01          ; 02243CB0
	.word    0xE3A03005          ; 02243CB4
	.word    0xEBFA1ADC          ; 02243CB8
	.word    0xE5980000          ; 02243CBC
	.word    0xE3A01A01          ; 02243CC0
	.word    0xE5801710          ; 02243CC4
	.word    0xE5980000          ; 02243CC8
	.word    0xE5901710          ; 02243CCC
	.word    0xE2800F52          ; 02243CD0
	.word    0xE1A02001          ; 02243CD4
	.word    0xE2800B01          ; 02243CD8
	.word    0xEBFA1B2C          ; 02243CDC
	.word    0xE5980000          ; 02243CE0
	.word    0xE2800C07          ; 02243CE4
	.word    0xE1D010FE          ; 02243CE8
	.word    0xE2811001          ; 02243CEC
	.word    0xE1C010BE          ; 02243CF0
	.word    0xE5980000          ; 02243CF4
	.word    0xE2800C06          ; 02243CF8
	.word    0xE1D01FFA          ; 02243CFC
	.word    0xE2811001          ; 02243D00
	.word    0xE1C01FBA          ; 02243D04
	.word    0xE5980000          ; 02243D08
	.word    0xE3A01019          ; 02243D0C
	.word    0xE5801718          ; 02243D10
	.word    0xE28DD040          ; 02243D14
	.word    0xE8BD8FF8          ; 02243D18
	.word    0xE5910718          ; 02243D1C
	.word    0xE28DD040          ; 02243D20
	.word    0xE3500000          ; 02243D24
	.word    0x12400001          ; 02243D28
	.word    0x15810718          ; 02243D2C
	.word    0xE5981000          ; 02243D30
	.word    0xE5910718          ; 02243D34
	.word    0xE3500000          ; 02243D38
	.word    0x02810C07          ; 02243D3C
	.word    0x01D010FE          ; 02243D40
	.word    0x02811001          ; 02243D44
	.word    0x01C010BE          ; 02243D48
	.word    0xE5980000          ; 02243D4C
	.word    0xE2800C06          ; 02243D50
	.word    0xE1D01FFA          ; 02243D54
	.word    0xE2811001          ; 02243D58
	.word    0xE1C01FBA          ; 02243D5C
	.word    0xE8BD8FF8          ; 02243D60
	.word    0xE5910714          ; 02243D64
	.word    0xE3500000          ; 02243D68
	.word    0x12400003          ; 02243D6C
	.word    0x15810714          ; 02243D70
	.word    0xE5982000          ; 02243D74
	.word    0xE5921550          ; 02243D78
	.word    0xE5920714          ; 02243D7C
	.word    0xE2811008          ; 02243D80
	.word    0xE0810000          ; 02243D84
	.word    0xE5820558          ; 02243D88
	.word    0xE5981000          ; 02243D8C
	.word    0xE5910554          ; 02243D90
	.word    0xE2400020          ; 02243D94
	.word    0xE581055C          ; 02243D98
	.word    0xE5981000          ; 02243D9C
	.word    0xE5910710          ; 02243DA0
	.word    0xE2400029          ; 02243DA4
	.word    0xE5810710          ; 02243DA8
	.word    0xE5981000          ; 02243DAC
	.word    0xE5910714          ; 02243DB0
	.word    0xE3500000          ; 02243DB4
	.word    0x1A000006          ; 02243DB8
	.word    0xE59F018C          ; 02243DBC
	.word    0xE5810710          ; 02243DC0
	.word    0xE5980000          ; 02243DC4
	.word    0xE2800C07          ; 02243DC8
	.word    0xE1D010FE          ; 02243DCC
	.word    0xE2811001          ; 02243DD0
	.word    0xE1C010BE          ; 02243DD4
	.word    0xE5980000          ; 02243DD8
	.word    0xE5901710          ; 02243DDC
	.word    0xE2800F52          ; 02243DE0
	.word    0xE1A02001          ; 02243DE4
	.word    0xE2800B01          ; 02243DE8
	.word    0xEBFA1AE8          ; 02243DEC
	.word    0xE5982000          ; 02243DF0
	.word    0xE2820F52          ; 02243DF4
	.word    0xE5921558          ; 02243DF8
	.word    0xE592255C          ; 02243DFC
	.word    0xE2800B01          ; 02243E00
	.word    0xEBFA1AB8          ; 02243E04
	.word    0xE5980000          ; 02243E08
	.word    0xE28DD040          ; 02243E0C
	.word    0xE2800C06          ; 02243E10
	.word    0xE1D01FFA          ; 02243E14
	.word    0xE2811001          ; 02243E18
	.word    0xE1C01FBA          ; 02243E1C
	.word    0xE8BD8FF8          ; 02243E20
	.word    0xE5910548          ; 02243E24
	.word    0xE1500004          ; 02243E28
	.word    0x1A00002B          ; 02243E2C
	.word    0xE3A00000          ; 02243E30
	.word    0xE5810714          ; 02243E34
	.word    0xE5982000          ; 02243E38
	.word    0xE28D401C          ; 02243E3C
	.word    0xE5921550          ; 02243E40
	.word    0xE5920714          ; 02243E44
	.word    0xE2811008          ; 02243E48
	.word    0xE0810000          ; 02243E4C
	.word    0xE5820558          ; 02243E50
	.word    0xE5982000          ; 02243E54
	.word    0xE1A00004          ; 02243E58
	.word    0xE5921554          ; 02243E5C
	.word    0xE3A03000          ; 02243E60
	.word    0xE2411020          ; 02243E64
	.word    0xE582155C          ; 02243E68
	.word    0xE5986000          ; 02243E6C
	.word    0xE3A0101E          ; 02243E70
	.word    0xE5965558          ; 02243E74
	.word    0xE3A02001          ; 02243E78
	.word    0xE58D5000          ; 02243E7C
	.word    0xE596555C          ; 02243E80
	.word    0xE58D5004          ; 02243E84
	.word    0xEBFA1A47          ; 02243E88
	.word    0xE5982000          ; 02243E8C
	.word    0xE3A00000          ; 02243E90
	.word    0xE88D0011          ; 02243E94
	.word    0xE2820C07          ; 02243E98
	.word    0xE1D030FC          ; 02243E9C
	.word    0xE2820F52          ; 02243EA0
	.word    0xE28D1008          ; 02243EA4
	.word    0xE7911103          ; 02243EA8
	.word    0xE3A02000          ; 02243EAC
	.word    0xE2800B01          ; 02243EB0
	.word    0xE3A03005          ; 02243EB4
	.word    0xEBFA1A5C          ; 02243EB8
	.word    0xE5980000          ; 02243EBC
	.word    0xE3A01A01          ; 02243EC0
	.word    0xE5801710          ; 02243EC4
	.word    0xE5980000          ; 02243EC8
	.word    0xE5901710          ; 02243ECC
	.word    0xE2800F52          ; 02243ED0
	.word    0xE1A02001          ; 02243ED4
	.word    0xE2800B01          ; 02243ED8
	.word    0xEBFA1AAC          ; 02243EDC
	.word    0xE5982000          ; 02243EE0
	.word    0xE5921550          ; 02243EE4
	.word    0xE5920714          ; 02243EE8
	.word    0xE2811008          ; 02243EEC
	.word    0xE0810000          ; 02243EF0
	.word    0xE5820558          ; 02243EF4
	.word    0xE5981000          ; 02243EF8
	.word    0xE5910554          ; 02243EFC
	.word    0xE2400020          ; 02243F00
	.word    0xE581055C          ; 02243F04
	.word    0xE5980000          ; 02243F08
	.word    0xE5901710          ; 02243F0C
	.word    0xE2800F52          ; 02243F10
	.word    0xE1A02001          ; 02243F14
	.word    0xE2800B01          ; 02243F18
	.word    0xEBFA1A9C          ; 02243F1C
	.word    0xE5982000          ; 02243F20
	.word    0xE2820F52          ; 02243F24
	.word    0xE5921558          ; 02243F28
	.word    0xE592255C          ; 02243F2C
	.word    0xE2800B01          ; 02243F30
	.word    0xEBFA1A6C          ; 02243F34
.loc_02243F38:
	add      sp, sp, #0x40            ; 02243F38 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02243F3C f88fbde8
	.word    0x0225F0B8          ; 02243F40
	.word    0x0225F900          ; 02243F44
	.word    0x0225FB7C          ; 02243F48
	.word    0x00000191          ; 02243F4C
	.word    0x00000E66          ; 02243F50


Sub_02243F54::
; Leaf function (calls nothing)
; arm at 0x02243F54, 0x20 bytes
; called from 13 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02243F54 f84f2de9
	ldr      r4, [pc, #0x224]         ; 02243F58 24429fe5
	mov      sl, r0                   ; 02243F5C 00a0a0e1
	ldr      r0, [r4]                 ; 02243F60 000094e5
	mov      r8, r3                   ; 02243F64 0380a0e1
	mov      sb, r1                   ; 02243F68 0190a0e1
	mov      r5, #0                   ; 02243F6C 0050a0e3
	mov      r3, #0x14                ; 02243F70 1430a0e3


Sub_02243F74::
; Uses multiply instructions
; arm at 0x02243F74, 0x19C bytes
; calls: BattleFindUnitIndex, Sub_02244110
; called from 1 known site(s)
	.arm
	mul      r7, r5, r3               ; 02243F74 950307e0
	add      r1, r0, r7               ; 02243F78 071080e0
	add      r1, r1, #0xa00           ; 02243F7C 0a1c81e2
	ldrh     r4, [r1]                 ; 02243F80 b040d1e1
	cmp      r4, #0                   ; 02243F84 000054e3
	bne      .loc_0224416C            ; 02243F88 7700001a
	ldr      r5, [pc, #0x1f0]         ; 02243F8C f0519fe5
	mov      r0, #1                   ; 02243F90 0100a0e3
	strh     r0, [r1]                 ; 02243F94 b000c1e1
	ldr      r1, [r5]                 ; 02243F98 001095e5
	ldr      r0, [pc, #0x1e4]         ; 02243F9C e4019fe5
	add      r1, r1, r7               ; 02243FA0 071081e0
	strb     sl, [r1, #0xa02]         ; 02243FA4 02aac1e5
	ldr      r1, [r5]                 ; 02243FA8 001095e5
	add      r3, sb, r0               ; 02243FAC 003089e0
	add      r0, r1, r7               ; 02243FB0 070081e0
	strb     r3, [r0, #0xa03]         ; 02243FB4 033ac0e5
	ldr      r0, [r5]                 ; 02243FB8 000095e5
	mov      fp, #0                   ; 02243FBC 00b0a0e3
	add      r0, r0, r7               ; 02243FC0 070080e0
	strb     r2, [r0, #0xa04]         ; 02243FC4 042ac0e5
	ldr      r0, [r5]                 ; 02243FC8 000095e5
	mov      r6, #0x30                ; 02243FCC 3060a0e3
	add      r0, r0, r7               ; 02243FD0 070080e0
	strb     fp, [r0, #0xa05]         ; 02243FD4 05bac0e5
	ldr      r0, [r5]                 ; 02243FD8 000095e5
	mov      r4, #0x114               ; 02243FDC 454fa0e3
	add      r1, r0, r7               ; 02243FE0 071080e0
	ldrb     r0, [r1, #0xa02]         ; 02243FE4 020ad1e5
	smulbb   r0, r0, r6               ; 02243FE8 800660e1
	add      r0, r0, #0x20            ; 02243FEC 200080e2
	str      r0, [r1, #0x9f4]         ; 02243FF0 f40981e5
	ldr      r0, [r5]                 ; 02243FF4 000095e5
	add      r3, r0, r7               ; 02243FF8 073080e0
	ldrb     r0, [r3, #0xa04]         ; 02243FFC 040ad3e5
	cmp      r0, #0                   ; 02244000 000050e3
	beq      .loc_02244084            ; 02244004 1e00000a
	mov      r2, #0xb0                ; 02244008 b020a0e3
	mov      r0, sl                   ; 0224400C 0a00a0e1
	mov      r1, fp                   ; 02244010 0b10a0e1
	str      r2, [r3, #0x9f8]         ; 02244014 f82983e5
	bl       BattleFindUnitIndex      ; 02244018 8f3100eb
	smulbb   r1, r0, r4               ; 0224401C 800461e1
	ldr      r0, [pc, #0x164]         ; 02244020 64019fe5
	ldrsb    r0, [r0, r1]             ; 02244024 d10090e1
	cmp      r0, #2                   ; 02244028 020050e3
	blt      Sub_02244110             ; 0224402C 370000ba
	cmp      r8, #0                   ; 02244030 000058e3
	beq      Sub_02244110             ; 02244034 3500000a
	mov      r0, sl                   ; 02244038 0a00a0e1
	mov      r1, fp                   ; 0224403C 0b10a0e1
	bl       BattleFindUnitIndex      ; 02244040 853100eb
	smulbb   r2, r0, r4               ; 02244044 800462e1
	ldr      r1, [pc, #0x140]         ; 02244048 40119fe5
	ldr      r0, [r5]                 ; 0224404C 000095e5
	ldrsb    r3, [r1, r2]             ; 02244050 d23091e1
	add      r2, r0, r7               ; 02244054 072080e0
	mov      r0, sl                   ; 02244058 0a00a0e1
	mul      r1, r3, r6               ; 0224405C 930601e0
	add      r3, r1, #0x20            ; 02244060 203081e2
	mov      r1, fp                   ; 02244064 0b10a0e1
	str      r3, [r2, #0x9f4]         ; 02244068 f43982e5
	bl       BattleFindUnitIndex      ; 0224406C 7a3100eb
	smulbb   r1, r0, r4               ; 02244070 800461e1
	ldr      r0, [pc, #0x110]         ; 02244074 10019fe5
	ldr      r2, [r5]                 ; 02244078 002095e5
	ldrsb    r1, [r0, r1]             ; 0224407C d11090e1
	b        .loc_022440F4            ; 02244080 1b0000ea
.loc_02244084:
	mov      r0, sl                   ; 02244084 0a00a0e1
	mov      r1, #1                   ; 02244088 0110a0e3
	str      r6, [r3, #0x9f8]         ; 0224408C f86983e5
	bl       BattleFindUnitIndex      ; 02244090 713100eb
	smulbb   r0, r0, r4               ; 02244094 800460e1
	ldr      fp, [pc, #0xec]          ; 02244098 ecb09fe5
	ldrsb    r0, [fp, r0]             ; 0224409C d0009be1
	cmp      r0, #2                   ; 022440A0 020050e3
	blt      Sub_02244110             ; 022440A4 190000ba
	cmp      r8, #0                   ; 022440A8 000058e3
	beq      Sub_02244110             ; 022440AC 1700000a
	mov      r0, sl                   ; 022440B0 0a00a0e1
	mov      r1, #1                   ; 022440B4 0110a0e3
	bl       BattleFindUnitIndex      ; 022440B8 673100eb
	smulbb   r2, r0, r4               ; 022440BC 800462e1
	ldr      r1, [pc, #0xc8]          ; 022440C0 c8109fe5
	ldr      r0, [r5]                 ; 022440C4 000095e5
	ldrsb    r3, [r1, r2]             ; 022440C8 d23091e1
	add      r2, r0, r7               ; 022440CC 072080e0
	mov      r0, sl                   ; 022440D0 0a00a0e1
	mul      r1, r3, r6               ; 022440D4 930601e0
	add      r3, r1, #0x20            ; 022440D8 203081e2
	mov      r1, #1                   ; 022440DC 0110a0e3
	str      r3, [r2, #0x9f4]         ; 022440E0 f43982e5
	bl       BattleFindUnitIndex      ; 022440E4 5c3100eb
	smulbb   r0, r0, r4               ; 022440E8 800460e1
	ldrsb    r1, [fp, r0]             ; 022440EC d0109be1
	ldr      r2, [r5]                 ; 022440F0 002095e5
.loc_022440F4:
	add      r0, r2, #0x1f4           ; 022440F4 7d0f82e2
	add      r3, r0, #0x800           ; 022440F8 023b80e2
	ldr      r2, [r3, r7]             ; 022440FC 072093e7
	sub      r1, r1, #1               ; 02244100 011041e2
	mov      r0, #0x18                ; 02244104 1800a0e3
	mla      r0, r1, r0, r2           ; 02244108 912020e0
	str      r0, [r3, r7]             ; 0224410C 070083e7


Sub_02244110::
; General logic (not yet identified)
; arm at 0x02244110, 0x88 bytes
; calls: Sub_02243F74
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x7c]          ; 02244110 7c009fe5
	add      r0, sb, r0               ; 02244114 000089e0
	lsl      r0, r0, #0x10            ; 02244118 0008a0e1
	asr      r0, r0, #0x10            ; 0224411C 4008a0e1
	lsl      r0, r0, #0x10            ; 02244120 0008a0e1
	lsr      r0, r0, #0x10            ; 02244124 2008a0e1
	cmp      r0, #1                   ; 02244128 010050e3
	bhi      .loc_02244154            ; 0224412C 0800008a
	ldr      r0, [pc, #0x4c]          ; 02244130 4c009fe5
	ldr      r0, [r0]                 ; 02244134 000090e5
	add      r1, r0, r7               ; 02244138 071080e0
	ldrb     r0, [r1, #0xa04]         ; 0224413C 040ad1e5
	cmp      r0, #0                   ; 02244140 000050e3
	movne    r0, #0x9c                ; 02244144 9c00a013
	strne    r0, [r1, #0x9f8]         ; 02244148 f8098115
	moveq    r0, #0x1c                ; 0224414C 1c00a003
	streq    r0, [r1, #0x9f8]         ; 02244150 f8098105
.loc_02244154:
	ldr      r0, [pc, #0x28]          ; 02244154 28009fe5
	ldr      r1, [r0]                 ; 02244158 001090e5
	ldr      r0, [r1, #0xa58]         ; 0224415C 580a91e5
	add      r0, r0, #1               ; 02244160 010080e2
	str      r0, [r1, #0xa58]         ; 02244164 580a81e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02244168 f88fbde8
.loc_0224416C:
	add      r1, r5, #1               ; 0224416C 011085e2
	lsl      r1, r1, #0x10            ; 02244170 0118a0e1
	lsr      r5, r1, #0x10            ; 02244174 2158a0e1
	cmp      r5, #5                   ; 02244178 050055e3
	blo      Sub_02243F74             ; 0224417C 7cffff3a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02244180 f88fbde8
	.word    0x0225F900          ; 02244184
	.word    0xFFFFD8F0          ; 02244188
	.word    0x0225FBEB          ; 0224418C
	.word    0x0225FBEA          ; 02244190
	.word    0xFFFFD8C6          ; 02244194


Sub_02244198::
; Leaf function (calls nothing)
; arm at 0x02244198, 0x10 bytes
; called from 8 known site(s)
	.arm
	ldr      r0, [pc, #0x3c]          ; 02244198 3c009fe5
	mov      r2, #0                   ; 0224419C 0020a0e3
	ldr      r3, [r0]                 ; 022441A0 003090e5
	mov      r1, #0x14                ; 022441A4 1410a0e3


Sub_022441A8::
; Uses multiply instructions
; arm at 0x022441A8, 0x38 bytes
; calls: Sub_022441A8
; called from 1 known site(s)
	.arm
	mla      r0, r2, r1, r3           ; 022441A8 923120e0
	add      r0, r0, #0xa00           ; 022441AC 0a0c80e2
	ldrh     r0, [r0]                 ; 022441B0 b000d0e1
	cmp      r0, #0                   ; 022441B4 000050e3
	movne    r0, #1                   ; 022441B8 0100a013
	bxne     lr                       ; 022441BC 1eff2f11
	add      r0, r2, #1               ; 022441C0 010082e2
	lsl      r0, r0, #0x10            ; 022441C4 0008a0e1
	lsr      r2, r0, #0x10            ; 022441C8 2028a0e1
	cmp      r2, #5                   ; 022441CC 050052e3
	blo      Sub_022441A8             ; 022441D0 f4ffff3a
	mov      r0, #0                   ; 022441D4 0000a0e3
	bx       lr                       ; 022441D8 1eff2fe1
	.word    0x0225F900          ; 022441DC


BattleSub_022441E0::
; Leaf function (calls nothing)
; arm at 0x022441E0, 0x1C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 022441E0 f0472de9
	mov      r8, #0                   ; 022441E4 0080a0e3
	mov      r6, #0x14                ; 022441E8 1460a0e3
	ldr      r4, [pc, #0x4c]          ; 022441EC 4c409fe5
	mov      r7, r8                   ; 022441F0 0870a0e1
	mvn      r5, #0                   ; 022441F4 0050e0e3
	mov      sl, r6                   ; 022441F8 06a0a0e1


Sub_022441FC::
; Uses multiply instructions
; arm at 0x022441FC, 0x48 bytes
; calls: Sub_022441FC
; called from 1 known site(s)
	.arm
	mul      sb, r8, sl               ; 022441FC 980a09e0
	ldr      r0, [r4]                 ; 02244200 000094e5
	mov      r1, r7                   ; 02244204 0710a0e1
	add      r0, r0, #0x1f4           ; 02244208 7d0f80e2
	add      r0, r0, #0x800           ; 0224420C 020b80e2
	mov      r2, r6                   ; 02244210 0620a0e1
	add      r0, r0, sb               ; 02244214 090080e0
	bl       MiCpuFill8               ; 02244218 5a0ff7eb
	add      r0, r8, #1               ; 0224421C 010088e2
	ldr      r1, [r4]                 ; 02244220 001094e5
	lsl      r0, r0, #0x10            ; 02244224 0008a0e1
	add      r1, r1, sb               ; 02244228 091081e0
	lsr      r8, r0, #0x10            ; 0224422C 2088a0e1
	str      r5, [r1, #0x9fc]         ; 02244230 fc5981e5
	cmp      r8, #5                   ; 02244234 050058e3
	blo      Sub_022441FC             ; 02244238 efffff3a
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224423C f087bde8
	.word    0x0225F900          ; 02244240


Sub_02244244::
; Leaf function (calls nothing)
; arm at 0x02244244, 0x1C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02244244 f0472de9
	mov      r8, #0                   ; 02244248 0080a0e3
	mov      r6, #0x14                ; 0224424C 1460a0e3
	ldr      r4, [pc, #0x60]          ; 02244250 60409fe5
	mov      r7, r8                   ; 02244254 0870a0e1
	mvn      r5, #0                   ; 02244258 0050e0e3
	mov      sl, r6                   ; 0224425C 06a0a0e1


Sub_02244260::
; Uses multiply instructions
; arm at 0x02244260, 0x5C bytes
; calls: Sub_02244260
; called from 1 known site(s)
	.arm
	mul      sb, r8, sl               ; 02244260 980a09e0
	ldr      r0, [r4]                 ; 02244264 000094e5
	add      r0, r0, #0x1fc           ; 02244268 7f0f80e2
	add      r0, r0, #0x800           ; 0224426C 020b80e2
	add      r0, r0, sb               ; 02244270 090080e0
	bl       Sub_020CA8C8             ; 02244274 9319faeb
	ldr      r0, [r4]                 ; 02244278 000094e5
	mov      r1, r7                   ; 0224427C 0710a0e1
	add      r0, r0, #0x1f4           ; 02244280 7d0f80e2
	add      r0, r0, #0x800           ; 02244284 020b80e2
	mov      r2, r6                   ; 02244288 0620a0e1
	add      r0, r0, sb               ; 0224428C 090080e0
	bl       MiCpuFill8               ; 02244290 3c0ff7eb
	add      r0, r8, #1               ; 02244294 010088e2
	ldr      r1, [r4]                 ; 02244298 001094e5
	lsl      r0, r0, #0x10            ; 0224429C 0008a0e1
	add      r1, r1, sb               ; 022442A0 091081e0
	lsr      r8, r0, #0x10            ; 022442A4 2088a0e1
	str      r5, [r1, #0x9fc]         ; 022442A8 fc5981e5
	cmp      r8, #5                   ; 022442AC 050058e3
	blo      Sub_02244260             ; 022442B0 eaffff3a
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 022442B4 f087bde8
	.word    0x0225F900          ; 022442B8


Memcpy_022442BC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022442BC, 0x5C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022442BC f84f2de9
	sub      sp, sp, #0x58            ; 022442C0 58d04de2
	; ptr 0x0225F100
	ldr      r4, [pc, #0x1c4]         ; 022442C4 c4419fe5
	add      r3, sp, #8               ; 022442C8 08308de2
	mov      r2, #0x16                ; 022442CC 1620a0e3
.loc_022442D0:
	ldrb     r0, [r4, #1]             ; 022442D0 0100d4e5
	ldrb     r1, [r4], #2             ; 022442D4 0210d4e4
	subs     r2, r2, #1               ; 022442D8 012052e2
	strb     r0, [r3, #1]             ; 022442DC 0100c3e5
	strb     r1, [r3], #2             ; 022442E0 0210c3e4
	bne      .loc_022442D0            ; 022442E4 f9ffff1a
	ldr      r4, [pc, #0x1a4]         ; 022442E8 a4419fe5
	ldr      r0, [r4]                 ; 022442EC 000094e5
	ldr      r0, [r0, #0xa58]         ; 022442F0 580a90e5
	cmp      r0, #0                   ; 022442F4 000050e3
	addeq    sp, sp, #0x58            ; 022442F8 58d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022442FC f88fbd08
	mov      sb, #0                   ; 02244300 0090a0e3
	mvn      r5, #0                   ; 02244304 0050e0e3
	add      r8, sp, #0x34            ; 02244308 34808de2
	mov      r7, sb                   ; 0224430C 0970a0e1
	add      r6, sp, #8               ; 02244310 08608de2
	mov      fp, #0x14                ; 02244314 14b0a0e3


Sub_02244318::
; Uses multiply instructions
; arm at 0x02244318, 0x15C bytes
; calls: Sub_02244474
; called from 1 known site(s)
	.arm
	mul      sl, sb, fp               ; 02244318 990b0ae0
	ldr      r0, [r4]                 ; 0224431C 000094e5
	add      r1, r0, sl               ; 02244320 0a1080e0
	add      r0, r1, #0xa00           ; 02244324 0a0c81e2
	ldrh     r0, [r0]                 ; 02244328 b000d0e1
	cmp      r0, #1                   ; 0224432C 010050e3
	bne      .loc_022443B8            ; 02244330 2000001a
	ldr      r2, [r1, #0x9f4]         ; 02244334 f42991e5
	mov      r0, r8                   ; 02244338 0800a0e1
	str      r2, [sp]                 ; 0224433C 00208de5
	ldr      r2, [r1, #0x9f8]         ; 02244340 f82991e5
	mov      r1, #8                   ; 02244344 0810a0e3
	str      r2, [sp, #4]             ; 02244348 04208de5
	mov      r2, r7                   ; 0224434C 0720a0e1
	mov      r3, r7                   ; 02244350 0730a0e1
	bl       Sub_020CA7AC             ; 02244354 1419faeb
	ldr      r1, [r4]                 ; 02244358 001094e5
	mov      r2, r7                   ; 0224435C 0720a0e1
	add      r0, r1, sl               ; 02244360 0a0081e0
	ldrb     r3, [r0, #0xa03]         ; 02244364 033ad0e5
	add      r0, r1, #0x1fc           ; 02244368 7f0f81e2
	add      r0, r0, #0x800           ; 0224436C 020b80e2
	add      r1, r3, #0x97            ; 02244370 971083e2
	add      r1, r1, #0x600           ; 02244374 061c81e2
	lsl      r1, r1, #0x10            ; 02244378 0118a0e1
	ldrb     r3, [r6, r3]             ; 0224437C 0330d6e7
	stm      sp, {r7, r8}             ; 02244380 80018de8
	add      r0, r0, sl               ; 02244384 0a0080e0
	asr      r1, r1, #0x10            ; 02244388 4118a0e1
	bl       Sub_020CA7D4             ; 0224438C 1019faeb
	ldr      r0, [r4]                 ; 02244390 000094e5
	add      r0, r0, sl               ; 02244394 0a0080e0
	strb     r7, [r0, #0xa05]         ; 02244398 057ac0e5
	ldr      r0, [r4]                 ; 0224439C 000094e5
	add      r0, r0, sl               ; 022443A0 0a0080e0
	add      r0, r0, #0xa00           ; 022443A4 0a0c80e2
	ldrh     r1, [r0]                 ; 022443A8 b010d0e1
	add      r1, r1, #1               ; 022443AC 011081e2
	strh     r1, [r0]                 ; 022443B0 b010c0e1
	b        Sub_02244474             ; 022443B4 2e0000ea
.loc_022443B8:
	cmp      r0, #2                   ; 022443B8 020050e3
	bne      Sub_02244474             ; 022443BC 2c00001a
	ldrb     r0, [r1, #0xa03]         ; 022443C0 030ad1e5
	cmp      r0, #0x2a                ; 022443C4 2a0050e3
	cmpne    r0, #0x2b                ; 022443C8 2b005013
	beq      .loc_022443E4            ; 022443CC 0400000a
	ldrb     r0, [r1, #0xa05]         ; 022443D0 050ad1e5
	tst      r0, #1                   ; 022443D4 010010e3
	ldrne    r0, [r1, #0x9f8]         ; 022443D8 f8099115
	subne    r0, r0, #1               ; 022443DC 01004012
	strne    r0, [r1, #0x9f8]         ; 022443E0 f8098115
.loc_022443E4:
	ldr      r0, [r4]                 ; 022443E4 000094e5
	add      r2, r0, sl               ; 022443E8 0a2080e0
	add      r0, r0, #0x1fc           ; 022443EC 7f0f80e2
	add      r0, r0, #0x800           ; 022443F0 020b80e2
	ldr      r1, [r2, #0x9f4]         ; 022443F4 f41992e5
	add      r0, r0, sl               ; 022443F8 0a0080e0
	ldr      r2, [r2, #0x9f8]         ; 022443FC f82992e5
	bl       Sub_020CA8EC             ; 02244400 3919faeb
	ldr      r0, [r4]                 ; 02244404 000094e5
	add      r1, r0, sl               ; 02244408 0a1080e0
	ldrb     r0, [r1, #0xa05]         ; 0224440C 050ad1e5
	add      r0, r0, #1               ; 02244410 010080e2
	strb     r0, [r1, #0xa05]         ; 02244414 050ac1e5
	ldr      r1, [r4]                 ; 02244418 001094e5
	add      r0, r1, sl               ; 0224441C 0a0081e0
	ldrb     r0, [r0, #0xa05]         ; 02244420 050ad0e5
	cmp      r0, #0x27                ; 02244424 270050e3
	bls      Sub_02244474             ; 02244428 1100009a
	add      r0, r1, #0x1fc           ; 0224442C 7f0f81e2
	add      r0, r0, #0x800           ; 02244430 020b80e2
	add      r0, r0, sl               ; 02244434 0a0080e0
	bl       Sub_020CA8C8             ; 02244438 2219faeb
	ldr      r0, [r4]                 ; 0224443C 000094e5
	mov      r1, #0                   ; 02244440 0010a0e3
	add      r0, r0, #0x1f4           ; 02244444 7d0f80e2
	add      r0, r0, #0x800           ; 02244448 020b80e2
	add      r0, r0, sl               ; 0224444C 0a0080e0
	mov      r2, #0x14                ; 02244450 1420a0e3
	bl       MiCpuFill8               ; 02244454 cb0ef7eb
	ldr      r0, [r4]                 ; 02244458 000094e5
	add      r0, r0, sl               ; 0224445C 0a0080e0
	str      r5, [r0, #0x9fc]         ; 02244460 fc5980e5
	ldr      r1, [r4]                 ; 02244464 001094e5
	ldr      r0, [r1, #0xa58]         ; 02244468 580a91e5
	sub      r0, r0, #1               ; 0224446C 010040e2
	str      r0, [r1, #0xa58]         ; 02244470 580a81e5


Sub_02244474::
; General logic (not yet identified)
; arm at 0x02244474, 0x24 bytes
; calls: Sub_02244318
; called from 1 known site(s)
	.arm
	add      r0, sb, #1               ; 02244474 010089e2
	lsl      r0, r0, #0x10            ; 02244478 0008a0e1
	lsr      sb, r0, #0x10            ; 0224447C 2098a0e1
	cmp      sb, #5                   ; 02244480 050059e3
	blo      Sub_02244318             ; 02244484 a3ffff3a
	add      sp, sp, #0x58            ; 02244488 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224448C f88fbde8
	.word    0x0225F100          ; 02244490
	.word    0x0225F900          ; 02244494


Sub_02244498::
; General logic (not yet identified)
; arm at 0x02244498, 0x60 bytes
; calls: Sub_02244FB8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02244498 10402de9
	ldr      r1, [pc, #0x50]          ; 0224449C 50109fe5
	mov      r4, r0                   ; 022444A0 0040a0e1
	ldr      r0, [r1]                 ; 022444A4 000091e5
	ldr      r0, [r0, #0x20]          ; 022444A8 200090e5
	cmp      r0, #0                   ; 022444AC 000050e3
	beq      .loc_022444B8            ; 022444B0 0000000a
	bl       Sub_02244FB8             ; 022444B4 bf0200eb
.loc_022444B8:
	ldr      r0, [pc, #0x34]          ; 022444B8 34009fe5
	mov      ip, #1                   ; 022444BC 01c0a0e3
	ldr      r1, [r0]                 ; 022444C0 001090e5
	mov      r3, #0                   ; 022444C4 0030a0e3
	str      r4, [r1, #0x1c]          ; 022444C8 1c4081e5
	ldr      r2, [r0]                 ; 022444CC 002090e5
	mov      r1, #0x40                ; 022444D0 4010a0e3
	str      ip, [r2, #0x20]          ; 022444D4 20c082e5
	ldr      r2, [r0]                 ; 022444D8 002090e5
	str      r3, [r2, #4]             ; 022444DC 043082e5
	ldr      r2, [r0]                 ; 022444E0 002090e5
	str      r3, [r2, #8]             ; 022444E4 083082e5
	ldr      r0, [r0]                 ; 022444E8 000090e5
	strb     r1, [r0, #0x24]          ; 022444EC 2410c0e5
	pop      {r4, pc}                 ; 022444F0 1080bde8
	.word    0x0225F900          ; 022444F4


Sub_022444F8::
; Leaf function (calls nothing)
; arm at 0x022444F8, 0x24 bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 022444F8 000050e3
	ldrne    r0, [pc, #0x14]          ; 022444FC 14009f15
	ldrne    r0, [r0]                 ; 02244500 00009015
	ldrne    r0, [r0, #8]             ; 02244504 08009015
	ldreq    r0, [pc, #8]             ; 02244508 08009f05
	ldreq    r0, [r0]                 ; 0224450C 00009005
	ldreq    r0, [r0, #4]             ; 02244510 04009005
	bx       lr                       ; 02244514 1eff2fe1
	.word    0x0225F900          ; 02244518


Sub_0224451C::
; Leaf function (calls nothing)
; arm at 0x0224451C, 0x11C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x110]         ; 0224451C 10119fe5
	cmp      r0, #6                   ; 02244520 060050e3
	addls    pc, pc, r0, lsl #2       ; 02244524 00f18f90
	bx       lr                       ; 02244528 1eff2fe1
	.word    0xEA000005          ; 0224452C
	.word    0xEA000009          ; 02244530
	.word    0xEA000011          ; 02244534
	.word    0xEA000019          ; 02244538
	.word    0xEA000021          ; 0224453C
	.word    0xEA000029          ; 02244540
	.word    0xEA000031          ; 02244544
	.word    0xE5911000          ; 02244548
	.word    0xE5D10024          ; 0224454C
	.word    0xE2000040          ; 02244550
	.word    0xE5C10024          ; 02244554
	.word    0xE12FFF1E          ; 02244558
	.word    0xE5912000          ; 0224455C
	.word    0xE5D20024          ; 02244560
	.word    0xE2000040          ; 02244564
	.word    0xE5C20024          ; 02244568
	.word    0xE5911000          ; 0224456C
	.word    0xE5D10024          ; 02244570
	.word    0xE3800001          ; 02244574
	.word    0xE5C10024          ; 02244578
	.word    0xE12FFF1E          ; 0224457C
	.word    0xE5912000          ; 02244580
	.word    0xE5D20024          ; 02244584
	.word    0xE2000040          ; 02244588
	.word    0xE5C20024          ; 0224458C
	.word    0xE5911000          ; 02244590
	.word    0xE5D10024          ; 02244594
	.word    0xE3800002          ; 02244598
	.word    0xE5C10024          ; 0224459C
	.word    0xE12FFF1E          ; 022445A0
	.word    0xE5912000          ; 022445A4
	.word    0xE5D20024          ; 022445A8
	.word    0xE2000040          ; 022445AC
	.word    0xE5C20024          ; 022445B0
	.word    0xE5911000          ; 022445B4
	.word    0xE5D10024          ; 022445B8
	.word    0xE3800004          ; 022445BC
	.word    0xE5C10024          ; 022445C0
	.word    0xE12FFF1E          ; 022445C4
	.word    0xE5912000          ; 022445C8
	.word    0xE5D20024          ; 022445CC
	.word    0xE2000040          ; 022445D0
	.word    0xE5C20024          ; 022445D4
	.word    0xE5911000          ; 022445D8
	.word    0xE5D10024          ; 022445DC
	.word    0xE3800008          ; 022445E0
	.word    0xE5C10024          ; 022445E4
	.word    0xE12FFF1E          ; 022445E8
	.word    0xE5912000          ; 022445EC
	.word    0xE5D20024          ; 022445F0
	.word    0xE2000040          ; 022445F4
	.word    0xE5C20024          ; 022445F8
	.word    0xE5911000          ; 022445FC
	.word    0xE5D10024          ; 02244600
	.word    0xE3800010          ; 02244604
	.word    0xE5C10024          ; 02244608
	.word    0xE12FFF1E          ; 0224460C
	.word    0xE5912000          ; 02244610
	.word    0xE5D20024          ; 02244614
	.word    0xE2000040          ; 02244618
	.word    0xE5C20024          ; 0224461C
	.word    0xE5911000          ; 02244620
	.word    0xE5D10024          ; 02244624
	.word    0xE3800020          ; 02244628
	.word    0xE5C10024          ; 0224462C
	.word    0xE12FFF1E          ; 02244630
	.word    0x0225F900          ; 02244634


Sub_02244638::
; Leaf function (calls nothing)
; arm at 0x02244638, 0x18 bytes
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02244638 38402de9
	cmp      r0, #0                   ; 0224463C 000050e3
	popeq    {r3, r4, r5, pc}         ; 02244640 3880bd08
	mov      r1, #0                   ; 02244644 0010a0e3
	mov      r3, r1                   ; 02244648 0130a0e1
	mov      r4, #1                   ; 0224464C 0140a0e3


Sub_02244650::
; General logic (not yet identified)
; arm at 0x02244650, 0x34 bytes
; calls: Sub_02244650
; called from 1 known site(s)
	.arm
	tst      r0, r4, lsl r3           ; 02244650 140310e1
	bne      .loc_02244678            ; 02244654 0700001a
	add      r3, r3, #1               ; 02244658 013083e2
	add      r1, r1, #1               ; 0224465C 011081e2
	lsl      r3, r3, #0x10            ; 02244660 0338a0e1
	lsl      r1, r1, #0x10            ; 02244664 0118a0e1
	lsr      r3, r3, #0x10            ; 02244668 2338a0e1
	cmp      r3, #5                   ; 0224466C 050053e3
	lsr      r1, r1, #0x10            ; 02244670 2118a0e1
	blo      Sub_02244650             ; 02244674 f5ffff3a
.loc_02244678:
	mov      r4, #0                   ; 02244678 0040a0e3
	mov      r5, r4                   ; 0224467C 0450a0e1
	mov      ip, #1                   ; 02244680 01c0a0e3


Sub_02244684::
; Uses multiply instructions
; arm at 0x02244684, 0xE8 bytes
; calls: Sub_02244684, BattleFindUnitIndex
; called from 1 known site(s)
	.arm
	rsb      r3, r5, #4               ; 02244684 043065e2
	tst      r0, ip, lsl r3           ; 02244688 1c0310e1
	bne      .loc_022446B0            ; 0224468C 0700001a
	add      r3, r5, #1               ; 02244690 013085e2
	add      r5, r4, #1               ; 02244694 015084e2
	lsl      r4, r3, #0x10            ; 02244698 0348a0e1
	lsl      r3, r5, #0x10            ; 0224469C 0538a0e1
	lsr      r5, r4, #0x10            ; 022446A0 2458a0e1
	cmp      r5, #5                   ; 022446A4 050055e3
	lsr      r4, r3, #0x10            ; 022446A8 2348a0e1
	blo      Sub_02244684             ; 022446AC f4ffff3a
.loc_022446B0:
	rsb      r0, r4, #4               ; 022446B0 040064e2
	lsl      r0, r0, #0x10            ; 022446B4 0008a0e1
	rsb      r0, r1, r0, lsr #16      ; 022446B8 200861e0
	add      r0, r0, #1               ; 022446BC 010080e2
	lsl      r0, r0, #0x10            ; 022446C0 0008a0e1
	lsr      r0, r0, #0x10            ; 022446C4 2008a0e1
	mov      r4, #0x2c                ; 022446C8 2c40a0e3
	mul      r3, r0, r4               ; 022446CC 900403e0
	mov      r0, #0x58                ; 022446D0 5800a0e3
	mla      r0, r1, r0, r3           ; 022446D4 913020e0
	ldr      r5, [pc, #0x84]          ; 022446D8 84509fe5
	sub      ip, r0, #0x70            ; 022446DC 70c040e2
	ldr      r0, [r5]                 ; 022446E0 000095e5
	mov      r3, #0x20                ; 022446E4 2030a0e3
	str      ip, [r0, #0x14]          ; 022446E8 14c080e5
	ldr      ip, [r5]                 ; 022446EC 00c095e5
	cmp      r2, #0                   ; 022446F0 000052e3
	ldr      r0, [ip, #0x14]          ; 022446F4 14009ce5
	bic      r0, r0, #7               ; 022446F8 0700c0e3
	str      r0, [ip, #0x14]          ; 022446FC 14008ce5
	ldr      r0, [r5]                 ; 02244700 000095e5
	str      r3, [r0, #0x18]          ; 02244704 183080e5
	ldr      r2, [r5]                 ; 02244708 002095e5
	ldrb     r0, [r2, #0x24]          ; 0224470C 2400d2e5
	and      r0, r0, #0x40            ; 02244710 400000e2
	strb     r0, [r2, #0x24]          ; 02244714 2400c2e5
	ldr      r2, [r5]                 ; 02244718 002095e5
	ldrb     r0, [r2, #0x24]          ; 0224471C 2400d2e5
	orr      r0, r0, #0x80            ; 02244720 800080e3
	strb     r0, [r2, #0x24]          ; 02244724 2400c2e5
	popeq    {r3, r4, r5, pc}         ; 02244728 3880bd08
	and      r0, r1, #0xff            ; 0224472C ff0001e2
	mov      r1, #1                   ; 02244730 0110a0e3
	bl       BattleFindUnitIndex      ; 02244734 c82f00eb
	mov      r1, #0x114               ; 02244738 451fa0e3
	smulbb   r1, r0, r1               ; 0224473C 800161e1
	ldr      r0, [pc, #0x20]          ; 02244740 20009fe5
	ldrsb    r0, [r0, r1]             ; 02244744 d10090e1
	cmp      r0, #2                   ; 02244748 020050e3
	ldrge    r2, [r5]                 ; 0224474C 002095a5
	subge    r0, r0, #1               ; 02244750 010040a2
	ldrge    r1, [r2, #0x14]          ; 02244754 141092a5
	mlage    r1, r0, r4, r1           ; 02244758 901421a0
	strge    r1, [r2, #0x14]          ; 0224475C 141082a5
	pop      {r3, r4, r5, pc}         ; 02244760 3880bde8
	.word    0x0225F900          ; 02244764
	.word    0x0225FBEB          ; 02244768


Sub_0224476C::
; Leaf function (calls nothing)
; arm at 0x0224476C, 0x20 bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 0224476C 14009fe5
	ldr      r0, [r0]                 ; 02244770 000090e5
	ldrb     r0, [r0, #0x25]          ; 02244774 2500d0e5
	cmp      r0, #0                   ; 02244778 000050e3
	movne    r0, #1                   ; 0224477C 0100a013
	moveq    r0, #0                   ; 02244780 0000a003
	bx       lr                       ; 02244784 1eff2fe1
	.word    0x0225F900          ; 02244788


Sub_0224478C::
; Leaf function (calls nothing)
; arm at 0x0224478C, 0x40 bytes
; called from 2 known site(s)
	.arm
	cmp      r1, #0                   ; 0224478C 000051e3
	ldrne    r1, [pc, #0x30]          ; 02244790 30109f15
	ldrne    r2, [r1]                 ; 02244794 00209115
	ldrbne   r1, [r2, #0x24]          ; 02244798 2410d215
	orrne    r0, r1, r0               ; 0224479C 00008111
	strbne   r0, [r2, #0x24]          ; 022447A0 2400c215
	bxne     lr                       ; 022447A4 1eff2f11
	ldr      r1, [pc, #0x18]          ; 022447A8 18109fe5
	mvn      r0, r0                   ; 022447AC 0000e0e1
	ldr      r2, [r1]                 ; 022447B0 002091e5
	and      r0, r0, #0xff            ; 022447B4 ff0000e2
	ldrb     r1, [r2, #0x24]          ; 022447B8 2410d2e5
	and      r0, r1, r0               ; 022447BC 000001e0
	strb     r0, [r2, #0x24]          ; 022447C0 2400c2e5
	bx       lr                       ; 022447C4 1eff2fe1
	.word    0x0225F900          ; 022447C8


Sub_022447CC::
; Leaf function (calls nothing)
; arm at 0x022447CC, 0x2C bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022447CC 08402de9
	mov      r0, #0                   ; 022447D0 0000a0e3
	mov      r1, #0x40                ; 022447D4 4010a0e3
	bl       Sub_0207F010             ; 022447D8 0ceaf8eb
	ldr      r1, [pc, #0x10]          ; 022447DC 10109fe5
	mov      r2, #0x180               ; 022447E0 062da0e3
	ldr      r1, [r1]                 ; 022447E4 001091e5
	add      r1, r1, #0x28            ; 022447E8 281081e2
	bl       MiCpuCopy8               ; 022447EC 430ef7eb
	pop      {r3, pc}                 ; 022447F0 0880bde8
	.word    0x0225F900          ; 022447F4


Sub_022447F8::
; Leaf function (calls nothing)
; arm at 0x022447F8, 0x28 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 022447F8 18109fe5
	; func pointer
	ldr      ip, [pc, #0x18]          ; 022447FC 18c09fe5
	ldr      r2, [r1]                 ; 02244800 002091e5
	mov      r0, #0                   ; 02244804 0000a0e3
	add      r3, r2, #0x28            ; 02244808 283082e2
	mov      r1, #0x40                ; 0224480C 4010a0e3
	mov      r2, #0xc0                ; 02244810 c020a0e3
	bx       ip                       ; 02244814 1cff2fe1
	.word    0x0225F900          ; 02244818
	.word    0x0207EFDC          ; 0224481C


Sub_02244820::
; Leaf function (calls nothing)
; arm at 0x02244820, 0x34 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02244820 f0472de9
	ldr      r1, [pc, #0xf4]          ; 02244824 f4109fe5
	mov      r5, r0                   ; 02244828 0050a0e1
	ldr      r0, [r1]                 ; 0224482C 000091e5
	mov      r1, #0x180               ; 02244830 061da0e3
	mov      r2, #4                   ; 02244834 0420a0e3
	bl       HeapAlloc                ; 02244838 a38ff7eb
	movs     r4, r0                   ; 0224483C 0040b0e1
	beq      .loc_02244848            ; 02244840 0000000a
	bl       AllocCountInc            ; 02244844 33d6f8eb
.loc_02244848:
	ldr      r6, [pc, #0xd4]          ; 02244848 d4609fe5
	ldr      ip, [pc, #0xd4]          ; 0224484C d4c09fe5
	mov      r3, #0                   ; 02244850 0030a0e3


Sub_02244854::
; Uses multiply instructions
; arm at 0x02244854, 0xD8 bytes
; calls: Sub_02244854
; called from 1 known site(s)
	.arm
	ldr      r0, [r6]                 ; 02244854 000096e5
	add      r1, r3, #1               ; 02244858 011083e2
	add      r0, r0, r3, lsl #1       ; 0224485C 830080e0
	ldrh     r0, [r0, #0x28]          ; 02244860 b802d0e1
	lsl      lr, r1, #0x10            ; 02244864 01e8a0e1
	lsl      r2, r3, #1               ; 02244868 8320a0e1
	and      r1, r0, #0x3e0           ; 0224486C 3e1e00e2
	lsl      r1, r1, #0xb             ; 02244870 8115a0e1
	lsr      r1, r1, #0x10            ; 02244874 2118a0e1
	mul      sb, r1, r5               ; 02244878 910509e0
	and      r3, r0, #0x7c00          ; 0224487C 1f3b00e2
	lsl      r1, r3, #6               ; 02244880 0313a0e1
	and      r3, r0, #0x1f            ; 02244884 1f3000e2
	lsr      r0, r1, #0x10            ; 02244888 2108a0e1
	smull    r1, sl, ip, sb           ; 0224488C 9c19cae0
	mul      r7, r0, r5               ; 02244890 900507e0
	smull    r1, r8, ip, r7           ; 02244894 9c17c8e0
	mul      r0, r3, r5               ; 02244898 930500e0
	smull    r3, r1, ip, r0           ; 0224489C 9c30c1e0
	add      r1, r0, r1               ; 022448A0 011080e0
	lsr      r0, r0, #0x1f            ; 022448A4 a00fa0e1
	add      sl, sb, sl               ; 022448A8 0aa089e0
	lsr      sb, sb, #0x1f            ; 022448AC a99fa0e1
	add      r1, r0, r1, asr #4       ; 022448B0 411280e0
	add      sl, sb, sl, asr #4       ; 022448B4 4aa289e0
	lsl      r0, r1, #0x10            ; 022448B8 0108a0e1
	lsr      r3, lr, #0x10            ; 022448BC 2e38a0e1
	lsl      sb, sl, #0x10            ; 022448C0 0a98a0e1
	add      r8, r7, r8               ; 022448C4 088087e0
	lsr      r1, r7, #0x1f            ; 022448C8 a71fa0e1
	add      r8, r1, r8, asr #4       ; 022448CC 488281e0
	lsr      lr, sb, #0xb             ; 022448D0 a9e5a0e1
	lsl      r1, r8, #0x10            ; 022448D4 0818a0e1
	orr      r1, lr, r1, lsr #6       ; 022448D8 21138ee1
	orr      r0, r1, r0, lsr #16      ; 022448DC 200881e1
	cmp      r3, #0xc0                ; 022448E0 c00053e3
	strh     r0, [r4, r2]             ; 022448E4 b20084e1
	blo      Sub_02244854             ; 022448E8 d9ffff3a
	mov      r3, r4                   ; 022448EC 0430a0e1
	mov      r0, #0                   ; 022448F0 0000a0e3
	mov      r1, #0x40                ; 022448F4 4010a0e3
	mov      r2, #0xc0                ; 022448F8 c020a0e3
	bl       Sub_0207EFDC             ; 022448FC b6e9f8eb
	cmp      r4, #0                   ; 02244900 000054e3
	beq      .loc_0224490C            ; 02244904 0000000a
	bl       AllocCountDec            ; 02244908 08d6f8eb
.loc_0224490C:
	ldr      r0, [pc, #0xc]           ; 0224490C 0c009fe5
	mov      r1, r4                   ; 02244910 0410a0e1
	ldr      r0, [r0]                 ; 02244914 000090e5
	bl       HeapFree                 ; 02244918 778ff7eb
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224491C f087bde8
	.word    0x02173614          ; 02244920
	.word    0x0225F900          ; 02244924
	.word    0x84210843          ; 02244928


Sub_0224492C::
; General logic (not yet identified)
; arm at 0x0224492C, 0x110 bytes
; calls: Sub_022503F4, Sub_02244638
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0224492C 70402de9
	mov      r5, #1                   ; 02244930 0150a0e3
	mov      r4, #0                   ; 02244934 0040a0e3
	mov      r0, r5                   ; 02244938 0500a0e1
	mov      r1, r4                   ; 0224493C 0410a0e1
	bl       Sub_022503F4             ; 02244940 ab2e00eb
	ldr      r6, [pc, #0xec]          ; 02244944 ec609fe5
	tst      r0, #4                   ; 02244948 040010e3
	ldr      r2, [r6]                 ; 0224494C 002096e5
	ldrb     r1, [r2, #0x24]          ; 02244950 2410d2e5
	and      r1, r1, #0x60            ; 02244954 601001e2
	strb     r1, [r2, #0x24]          ; 02244958 2410c2e5
	beq      .loc_0224497C            ; 0224495C 0600000a
	mov      r0, #4                   ; 02244960 0400a0e3
	mov      r1, r0                   ; 02244964 0010a0e1
	mov      r2, r5                   ; 02244968 0520a0e1
	bl       Sub_02244638             ; 0224496C 31ffffeb
	ldr      r0, [r6]                 ; 02244970 000096e5
	mov      r1, #2                   ; 02244974 0210a0e3
	b        .loc_02244A10            ; 02244978 240000ea
.loc_0224497C:
	tst      r0, #2                   ; 0224497C 020010e3
	beq      .loc_022449A4            ; 02244980 0700000a
	mov      r0, #2                   ; 02244984 0200a0e3
	mov      r1, r0                   ; 02244988 0010a0e1
	mov      r2, r5                   ; 0224498C 0520a0e1
	bl       Sub_02244638             ; 02244990 28ffffeb
	ldr      r0, [r6]                 ; 02244994 000096e5
	add      r0, r0, #0xa00           ; 02244998 0a0c80e2
	strh     r5, [r0, #0xfc]          ; 0224499C bc5fc0e1
	b        .loc_02244A18            ; 022449A0 1c0000ea
.loc_022449A4:
	tst      r0, #8                   ; 022449A4 080010e3
	beq      .loc_022449C8            ; 022449A8 0600000a
	mov      r0, #8                   ; 022449AC 0800a0e3
	mov      r1, r0                   ; 022449B0 0010a0e1
	mov      r2, r5                   ; 022449B4 0520a0e1
	bl       Sub_02244638             ; 022449B8 1effffeb
	ldr      r0, [r6]                 ; 022449BC 000096e5
	mov      r1, #3                   ; 022449C0 0310a0e3
	b        .loc_02244A10            ; 022449C4 110000ea
.loc_022449C8:
	tst      r0, #1                   ; 022449C8 010010e3
	beq      .loc_022449F0            ; 022449CC 0700000a
	mov      r0, r5                   ; 022449D0 0500a0e1
	mov      r1, r5                   ; 022449D4 0510a0e1
	mov      r2, r5                   ; 022449D8 0520a0e1
	bl       Sub_02244638             ; 022449DC 15ffffeb
	ldr      r0, [r6]                 ; 022449E0 000096e5
	add      r0, r0, #0xa00           ; 022449E4 0a0c80e2
	strh     r4, [r0, #0xfc]          ; 022449E8 bc4fc0e1
	b        .loc_02244A18            ; 022449EC 090000ea
.loc_022449F0:
	tst      r0, #0x10                ; 022449F0 100010e3
	beq      .loc_02244A18            ; 022449F4 0700000a
	mov      r0, #0x10                ; 022449F8 1000a0e3
	mov      r1, r0                   ; 022449FC 0010a0e1
	mov      r2, r5                   ; 02244A00 0520a0e1
	bl       Sub_02244638             ; 02244A04 0bffffeb
	ldr      r0, [r6]                 ; 02244A08 000096e5
	mov      r1, #4                   ; 02244A0C 0410a0e3
.loc_02244A10:
	add      r0, r0, #0xa00           ; 02244A10 0a0c80e2
	strh     r1, [r0, #0xfc]          ; 02244A14 bc1fc0e1
.loc_02244A18:
	ldr      r0, [pc, #0x18]          ; 02244A18 18009fe5
	ldr      r2, [r0]                 ; 02244A1C 002090e5
	ldr      r1, [r2, #0x14]          ; 02244A20 141092e5
	str      r1, [r2, #4]             ; 02244A24 041082e5
	ldr      r1, [r0]                 ; 02244A28 001090e5
	ldr      r0, [r1, #0x18]          ; 02244A2C 180091e5
	str      r0, [r1, #8]             ; 02244A30 080081e5
	pop      {r4, r5, r6, pc}         ; 02244A34 7080bde8
	.word    0x0225F900          ; 02244A38


Sub_02244A3C::
; Leaf function (calls nothing)
; arm at 0x02244A3C, 0x25A bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 02244A3C f0402de9
	sub      sp, sp, #0xc             ; 02244A40 0cd04de2
	ldr      r4, [pc, #0x564]         ; 02244A44 64459fe5
	mov      r5, #1                   ; 02244A48 0150a0e3
	ldr      r2, [r4]                 ; 02244A4C 002094e5
	mov      r6, #0                   ; 02244A50 0060a0e3
	ldr      r1, [r2, #0x20]          ; 02244A54 201092e5
	; ptr 0x0225F3D8
	ldr      r0, [pc, #0x554]         ; 02244A58 54059fe5
	cmp      r1, #0                   ; 02244A5C 000051e3
	addeq    sp, sp, #0xc             ; 02244A60 0cd08d02
	popeq    {r4, r5, r6, r7, pc}     ; 02244A64 f080bd08
	cmp      r1, #1                   ; 02244A68 010051e3
	beq      .loc_02244A80            ; 02244A6C 0300000a
	cmp      r1, #2                   ; 02244A70 020051e3
	beq      .loc_02244AD8            ; 02244A74 1700000a
	add      sp, sp, #0xc             ; 02244A78 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02244A7C f080bde8
.loc_02244A80:
	ldr      r0, [r2, #0x1c]          ; 02244A80 1c0092e5
	bl       Thunk_02088128           ; 02244A84 a70df9eb
	mov      r0, #4                   ; 02244A88 0400a0e3
	stm      sp, {r0, r6}             ; 02244A8C 41008de8
	str      r6, [sp, #8]             ; 02244A90 08608de5
	ldr      r1, [r4]                 ; 02244A94 001094e5
	mov      r0, r6                   ; 02244A98 0600a0e1
	ldr      r2, [r1, #0x1c]          ; 02244A9C 1c2091e5
	mov      r3, r6                   ; 02244AA0 0630a0e1
	mov      r1, #3                   ; 02244AA4 0310a0e3
	bl       Sub_02087A48             ; 02244AA8 e60bf9eb
	ldr      r0, [r4]                 ; 02244AAC 000094e5
	ldr      r0, [r0, #0x1c]          ; 02244AB0 1c0090e5
	bl       Sub_020881FC             ; 02244AB4 d00df9eb
	ldr      r0, [r4]                 ; 02244AB8 000094e5
	add      sp, sp, #0xc             ; 02244ABC 0cd08de2
	strb     r6, [r0, #0x25]          ; 02244AC0 2560c0e5
	ldr      r1, [r4]                 ; 02244AC4 001094e5
	ldr      r0, [r1, #0x20]          ; 02244AC8 200091e5
	add      r0, r0, #1               ; 02244ACC 010080e2
	str      r0, [r1, #0x20]          ; 02244AD0 200081e5
	pop      {r4, r5, r6, r7, pc}     ; 02244AD4 f080bde8
.loc_02244AD8:
	ldrb     r1, [r2, #0x24]          ; 02244AD8 2410d2e5
	tst      r1, #0x9f                ; 02244ADC 9f0011e3
	beq      .loc_02244BA4            ; 02244AE0 2f00000a
	tst      r1, #1                   ; 02244AE4 010011e3
	ldrne    r1, [r0]                 ; 02244AE8 00109015
	strne    r1, [r2, #0xc]           ; 02244AEC 0c108215
	ldrne    r2, [r0, #4]             ; 02244AF0 04209015
	ldrne    r1, [r4]                 ; 02244AF4 00109415
	strne    r2, [r1, #0x10]          ; 02244AF8 10208115
	ldr      r2, [r4]                 ; 02244AFC 002094e5
	ldrb     r1, [r2, #0x24]          ; 02244B00 2410d2e5
	tst      r1, #2                   ; 02244B04 020011e3
	ldrne    r1, [r0, #8]             ; 02244B08 08109015
	strne    r1, [r2, #0xc]           ; 02244B0C 0c108215
	ldrne    r2, [r0, #0xc]           ; 02244B10 0c209015
	ldrne    r1, [r4]                 ; 02244B14 00109415
	strne    r2, [r1, #0x10]          ; 02244B18 10208115
	ldr      r2, [r4]                 ; 02244B1C 002094e5
	ldrb     r1, [r2, #0x24]          ; 02244B20 2410d2e5
	tst      r1, #4                   ; 02244B24 040011e3
	ldrne    r1, [r0, #0x10]          ; 02244B28 10109015
	strne    r1, [r2, #0xc]           ; 02244B2C 0c108215
	ldrne    r2, [r0, #0x14]          ; 02244B30 14209015
	ldrne    r1, [r4]                 ; 02244B34 00109415
	strne    r2, [r1, #0x10]          ; 02244B38 10208115
	ldr      r2, [r4]                 ; 02244B3C 002094e5
	ldrb     r1, [r2, #0x24]          ; 02244B40 2410d2e5
	tst      r1, #8                   ; 02244B44 080011e3
	ldrne    r1, [r0, #0x18]          ; 02244B48 18109015
	strne    r1, [r2, #0xc]           ; 02244B4C 0c108215
	ldrne    r2, [r0, #0x1c]          ; 02244B50 1c209015
	ldrne    r1, [r4]                 ; 02244B54 00109415
	strne    r2, [r1, #0x10]          ; 02244B58 10208115
	ldr      r2, [r4]                 ; 02244B5C 002094e5
	ldrb     r1, [r2, #0x24]          ; 02244B60 2410d2e5
	tst      r1, #0x10                ; 02244B64 100011e3
	ldrne    r1, [r0, #0x20]          ; 02244B68 20109015
	strne    r1, [r2, #0xc]           ; 02244B6C 0c108215
	ldrne    r1, [r0, #0x24]          ; 02244B70 24109015
	ldrne    r0, [r4]                 ; 02244B74 00009415
	strne    r1, [r0, #0x10]          ; 02244B78 10108015
	ldr      r1, [r4]                 ; 02244B7C 001094e5
	ldrb     r0, [r1, #0x24]          ; 02244B80 2400d1e5
	tst      r0, #0x80                ; 02244B84 800010e3
	beq      .loc_02244C28            ; 02244B88 2600000a
	ldr      r0, [r1, #0x14]          ; 02244B8C 140091e5
	str      r0, [r1, #0xc]           ; 02244B90 0c0081e5
	ldr      r1, [r4]                 ; 02244B94 001094e5
	ldr      r0, [r1, #0x18]          ; 02244B98 180091e5
	str      r0, [r1, #0x10]          ; 02244B9C 100081e5
	b        .loc_02244C28            ; 02244BA0 200000ea
.loc_02244BA4:
	bl       TouchGetFlag             ; 02244BA4 edd9f8eb
	cmp      r0, #0                   ; 02244BA8 000050e3
	beq      .loc_02244BC4            ; 02244BAC 0400000a
	ldr      r0, [r4]                 ; 02244BB0 000094e5
	add      r0, r0, #0x100           ; 02244BB4 010c80e2
	ldrsh    r0, [r0, #0xa8]          ; 02244BB8 f80ad0e1
	cmp      r0, #0                   ; 02244BBC 000050e3
	bne      .loc_02244C28            ; 02244BC0 1800001a
.loc_02244BC4:
	ldr      r1, [r4]                 ; 02244BC4 001094e5
	ldrb     r0, [r1, #0x24]          ; 02244BC8 2400d1e5
	tst      r0, #0x40                ; 02244BCC 400010e3
	beq      .loc_02244C00            ; 02244BD0 0a00000a
	tst      r0, #0x20                ; 02244BD4 200010e3
	ldreq    r0, [r1, #0xc]           ; 02244BD8 0c009105
	subeq    r0, r0, #1               ; 02244BDC 01004002
	streq    r0, [r1, #0xc]           ; 02244BE0 0c008105
	ldr      r1, [r4]                 ; 02244BE4 001094e5
	ldr      r0, [r1, #0xc]           ; 02244BE8 0c0091e5
	cmp      r0, #0                   ; 02244BEC 000050e3
	ldrble   r0, [r1, #0x24]          ; 02244BF0 2400d1d5
	andle    r0, r0, #0xbf            ; 02244BF4 bf0000d2
	strble   r0, [r1, #0x24]          ; 02244BF8 2400c1d5
	b        .loc_02244C28            ; 02244BFC 090000ea
.loc_02244C00:
	tst      r0, #0x20                ; 02244C00 200010e3
	ldreq    r0, [r1, #0xc]           ; 02244C04 0c009105
	addeq    r0, r0, #1               ; 02244C08 01008002
	streq    r0, [r1, #0xc]           ; 02244C0C 0c008105
	ldr      r1, [r4]                 ; 02244C10 001094e5
	ldr      r0, [r1, #0xc]           ; 02244C14 0c0091e5
	cmp      r0, #0xd8                ; 02244C18 d80050e3
	ldrbge   r0, [r1, #0x24]          ; 02244C1C 2400d1a5
	orrge    r0, r0, #0x40            ; 02244C20 400080a3
	strbge   r0, [r1, #0x24]          ; 02244C24 2400c1a5
.loc_02244C28:
	ldr      r1, [r4]                 ; 02244C28 001094e5
	add      r0, r1, #0x100           ; 02244C2C 010c81e2
	ldrsh    r0, [r0, #0xa8]          ; 02244C30 f80ad0e1
	cmp      r0, #0                   ; 02244C34 000050e3
	beq      .loc_02244D20            ; 02244C38 3800000a
	.thumb
	lsrs     r7, r0, #0x10            ; 02244C3C 070c
	b        .loc_02245144            ; 02244C3E 81e2
	.word    0xE1D00EF6          ; 02244C40
	.word    0xE3500000          ; 02244C44
	.word    0x1A000034          ; 02244C48
	.word    0xE5D10024          ; 02244C4C
	.word    0xE310009F          ; 02244C50
	.word    0x1A000031          ; 02244C54
	.word    0xEBF8D9C0          ; 02244C58
	.word    0xE3500000          ; 02244C5C
	.word    0x0A00002E          ; 02244C60
	.word    0xEBF8D9D1          ; 02244C64
	.word    0xE1A07000          ; 02244C68
	.word    0xEBF8D9D3          ; 02244C6C
	.word    0xE3570078          ; 02244C70
	.word    0x2A000008          ; 02244C74
	.word    0xE5942000          ; 02244C78
	.word    0xE592100C          ; 02244C7C
	.hword   0x1004              ; 02244C80
.loc_02244C82:
	b        .loc_02245108            ; 02244C82 41e2
	.word    0xE582100C          ; 02244C84
	.word    0xE5942000          ; 02244C88
	.word    0xE592100C          ; 02244C8C
	.word    0xE3510000          ; 02244C90
	.hword   0x600C              ; 02244C94


Sub_02244C96::
; Leaf function (calls nothing)
; thumb at 0x02244C96, 0x58 bytes
; called from 0 known site(s)
	.thumb
	push     {r1, r7, lr}             ; 02244C96 82b5
	movs     r2, r1                   ; 02244C98 0a00
	and.w    r0, r0, r8, lsl #2       ; 02244C9A 00ea8800
	b        Sub_02245350             ; 02244C9E 57e3
	.word    0x9A000008          ; 02244CA0
	.word    0xE5942000          ; 02244CA4
	.word    0xE592100C          ; 02244CA8
	.word    0xE2811004          ; 02244CAC
	.word    0xE582100C          ; 02244CB0
	.word    0xE5942000          ; 02244CB4
	.word    0xE592100C          ; 02244CB8
	.word    0xE35100D8          ; 02244CBC
	.word    0xC3A010D8          ; 02244CC0
	.word    0xC582100C          ; 02244CC4
	.word    0xE350005A          ; 02244CC8
	.word    0x2A000008          ; 02244CCC
	.word    0xE5941000          ; 02244CD0
	.word    0xE5910010          ; 02244CD4
	.word    0xE2400004          ; 02244CD8
	.word    0xE5810010          ; 02244CDC
	.word    0xE5941000          ; 02244CE0
	.word    0xE5910010          ; 02244CE4
	.word    0xE3500000          ; 02244CE8
	.hword   0x6010              ; 02244CEC


Sub_02244CEE::
; Leaf function (calls nothing)
; thumb at 0x02244CEE, 0x2CA bytes
; called from 0 known site(s)
	.thumb
	push     {r0, r7, lr}             ; 02244CEE 81b5
	movs     r2, r1                   ; 02244CF0 0a00
	and.w    r0, r0, r6, asr #1       ; 02244CF2 00ea6600
	b        .loc_0224539A            ; 02244CF6 50e3
	.word    0x9A000008          ; 02244CF8
	.word    0xE5941000          ; 02244CFC
	.word    0xE5910010          ; 02244D00
	.word    0xE2800004          ; 02244D04
	.word    0xE5810010          ; 02244D08
	.word    0xE5941000          ; 02244D0C
	.word    0xE5910010          ; 02244D10
	.word    0xE350003F          ; 02244D14
	.word    0xC3A0003F          ; 02244D18
	.word    0xC5810010          ; 02244D1C
	.arm
.loc_02244D20:
	ldr      r1, [r4]                 ; 02244D20 001094e5
	ldrb     r0, [r1, #0x24]          ; 02244D24 2400d1e5
	tst      r0, #0x20                ; 02244D28 200010e3
	bne      .loc_02244EB8            ; 02244D2C 6100001a
	ldr      r0, [r1, #0xc]           ; 02244D30 0c0091e5
	cmp      r0, #0xd8                ; 02244D34 d80050e3
	movge    r0, #0xd8                ; 02244D38 d800a0a3
	strge    r0, [r1, #0xc]           ; 02244D3C 0c0081a5
	ldr      r1, [r4]                 ; 02244D40 001094e5
	ldr      r0, [r1, #0xc]           ; 02244D44 0c0091e5
	cmp      r0, #0                   ; 02244D48 000050e3
	strlt    r6, [r1, #0xc]           ; 02244D4C 0c6081b5
	.thumb
	movs     r0, r0                   ; 02244D50 0000
	b        .loc_0224487E            ; 02244D52 94e5
	.word    0xE5907004          ; 02244D54
	.word    0xE590300C          ; 02244D58
	.word    0xE0532007          ; 02244D5C
.loc_02244D60:
	asrs     r0, r0, #0x20            ; 02244D60 0010
	mvns     r0, r4                   ; 02244D62 e043
	lsls     r2, r2, #6               ; 02244D64 9201
	ands     r1, r0                   ; 02244D66 0140
	movs     r0, #1                   ; 02244D68 0120
	sbcs     r0, r4                   ; 02244D6A a041
	movs     r0, r4                   ; 02244D6C 2000
	b        .loc_02245416            ; 02244D6E 52e3
	.word    0xC3A02010          ; 02244D70
	.word    0xCA000008          ; 02244D74
	.word    0xE3520010          ; 02244D78
	.word    0xC3A02008          ; 02244D7C
	.word    0xCA000005          ; 02244D80
	.word    0xE3520008          ; 02244D84
	.word    0xC3A02004          ; 02244D88
	.word    0xCA000002          ; 02244D8C
	.word    0xE3520004          ; 02244D90
	.word    0xC3A02002          ; 02244D94
	.word    0xD3A02001          ; 02244D98
	.word    0xE1570003          ; 02244D9C
	.word    0xDA000008          ; 02244DA0
	.word    0xE5901004          ; 02244DA4
	.word    0xE0411002          ; 02244DA8
	.word    0xE5801004          ; 02244DAC
	.word    0xE5942000          ; 02244DB0
	.word    0xE592100C          ; 02244DB4
	.word    0xE5920004          ; 02244DB8
	.word    0xE1500001          ; 02244DBC
	.word    0xD5821004          ; 02244DC0
.loc_02244DC4:
	movs     r0, r1                   ; 02244DC4 0800
	and.w    r0, r0, r7               ; 02244DC6 00ea0700
	add      r2, sp, #0               ; 02244DCA 00aa
	asrs     r4, r0, #0x20            ; 02244DCC 0410
	b        .loc_022448F2            ; 02244DCE 90e5
	.word    0xE0811002          ; 02244DD0
	.word    0xE5801004          ; 02244DD4
	.word    0xE5942000          ; 02244DD8
	.word    0xE592100C          ; 02244DDC
	.word    0xE5920004          ; 02244DE0
	.word    0xE1500001          ; 02244DE4
	.word    0xA5821004          ; 02244DE8
	.word    0xE5943000          ; 02244DEC
	.word    0xE5932008          ; 02244DF0
	.word    0xE5931010          ; 02244DF4
	.word    0xE0517002          ; 02244DF8
	.word    0x43E00000          ; 02244DFC
	.word    0x40000097          ; 02244E00
	.word    0x41A07000          ; 02244E04
	.word    0xE3570040          ; 02244E08
	.word    0xC3A07020          ; 02244E0C
	.word    0xCA00000B          ; 02244E10
	.word    0xE3570020          ; 02244E14
	.word    0xC3A07010          ; 02244E18
	.word    0xCA000008          ; 02244E1C
	.word    0xE3570010          ; 02244E20
	.word    0xC3A07008          ; 02244E24
	.word    0xCA000005          ; 02244E28
	.word    0xE3570008          ; 02244E2C
	.word    0xC3A07004          ; 02244E30
	.word    0xCA000002          ; 02244E34
	.word    0xE3570004          ; 02244E38
	.word    0xC3A07002          ; 02244E3C
	.word    0xD3A07001          ; 02244E40
	.word    0xE1520001          ; 02244E44
	.word    0xDA000008          ; 02244E48
	.word    0xE5930008          ; 02244E4C
	.word    0xE0400007          ; 02244E50
	.word    0xE5830008          ; 02244E54
	.word    0xE5942000          ; 02244E58
	.word    0xE5921010          ; 02244E5C
	.word    0xE5920008          ; 02244E60
	.word    0xE1500001          ; 02244E64
	.word    0xD5821008          ; 02244E68
	.word    0xEA000008          ; 02244E6C
	.word    0xAA000007          ; 02244E70
	.word    0xE5930008          ; 02244E74
	.word    0xE0800007          ; 02244E78
	.word    0xE5830008          ; 02244E7C
	.word    0xE5942000          ; 02244E80
	.word    0xE5921010          ; 02244E84
	.word    0xE5920008          ; 02244E88
	.word    0xE1500001          ; 02244E8C
	.word    0xA5821008          ; 02244E90
	.word    0xE5942000          ; 02244E94
	.word    0xE5921004          ; 02244E98
	.word    0xE592000C          ; 02244E9C
	.word    0xE1510000          ; 02244EA0
	.word    0x05921008          ; 02244EA4
	.word    0x05920010          ; 02244EA8
	.word    0x01510000          ; 02244EAC
	.word    0x05C25025          ; 02244EB0
	.word    0x15C26025          ; 02244EB4
	.arm
.loc_02244EB8:
	ldr      r0, [r4]                 ; 02244EB8 000094e5
	mov      r1, #3                   ; 02244EBC 0310a0e3
	ldmib    r0, {r2, r3}             ; 02244EC0 0c0090e9
	mov      r0, r6                   ; 02244EC4 0600a0e1
	bl       Sub_0207FB50             ; 02244EC8 20ebf8eb
	ldr      r1, [r4]                 ; 02244ECC 001094e5
	ldrsh    r0, [r1, #0x26]          ; 02244ED0 f602d1e1
	cmp      r0, #1                   ; 02244ED4 010050e3
	bne      .loc_02244F4C            ; 02244ED8 1b00001a
	bl       #0x208ed0c               ; 02244EDC 8a27f9eb
	mov      r5, r0                   ; 02244EE0 0050a0e1
	tst      r5, #1                   ; 02244EE4 010015e3
	beq      .loc_02244EFC            ; 02244EE8 0300000a
	mov      r0, r6                   ; 02244EEC 0600a0e1
	mov      r2, r6                   ; 02244EF0 0620a0e1
	mov      r3, r6                   ; 02244EF4 0630a0e1
	b        .loc_02244F08            ; 02244EF8 020000ea
.loc_02244EFC:
	ldr      r1, [r4]                 ; 02244EFC 001094e5
	mov      r0, r6                   ; 02244F00 0600a0e1
	ldmib    r1, {r2, r3}             ; 02244F04 0c0091e9
.loc_02244F08:
	mov      r1, #2                   ; 02244F08 0210a0e3
	bl       Sub_0207FB50             ; 02244F0C 0febf8eb
	tst      r5, #2                   ; 02244F10 020015e3
	mov      r0, #0                   ; 02244F14 0000a0e3
	beq      .loc_02244F34            ; 02244F18 0500000a
	mov      r2, r0                   ; 02244F1C 0020a0e1
	mov      r3, r0                   ; 02244F20 0030a0e1
	mov      r1, #1                   ; 02244F24 0110a0e3
	bl       Sub_0207FB50             ; 02244F28 08ebf8eb
	add      sp, sp, #0xc             ; 02244F2C 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02244F30 f080bde8
.loc_02244F34:
	ldr      r1, [r4]                 ; 02244F34 001094e5
	ldmib    r1, {r2, r3}             ; 02244F38 0c0091e9
	mov      r1, #1                   ; 02244F3C 0110a0e3
	bl       Sub_0207FB50             ; 02244F40 02ebf8eb
	add      sp, sp, #0xc             ; 02244F44 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02244F48 f080bde8
.loc_02244F4C:
	cmp      r0, #2                   ; 02244F4C 020050e3
	bne      .loc_02244F80            ; 02244F50 0a00001a
	ldmib    r1, {r2, r3}             ; 02244F54 0c0091e9
	mov      r0, r6                   ; 02244F58 0600a0e1
	mov      r1, #2                   ; 02244F5C 0210a0e3
	bl       Sub_0207FB50             ; 02244F60 faeaf8eb
	mov      r0, r6                   ; 02244F64 0600a0e1
	mov      r2, r6                   ; 02244F68 0620a0e1
	mov      r3, r6                   ; 02244F6C 0630a0e1
	mov      r1, #1                   ; 02244F70 0110a0e3
	bl       Sub_0207FB50             ; 02244F74 f5eaf8eb
	add      sp, sp, #0xc             ; 02244F78 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02244F7C f080bde8
.loc_02244F80:
	mov      r0, r6                   ; 02244F80 0600a0e1
	mov      r2, r6                   ; 02244F84 0620a0e1
	mov      r3, r6                   ; 02244F88 0630a0e1
	mov      r1, #2                   ; 02244F8C 0210a0e3
	bl       Sub_0207FB50             ; 02244F90 eeeaf8eb
	mov      r0, r6                   ; 02244F94 0600a0e1
	mov      r2, r6                   ; 02244F98 0620a0e1
	mov      r3, r6                   ; 02244F9C 0630a0e1
	mov      r1, #1                   ; 02244FA0 0110a0e3
	bl       Sub_0207FB50             ; 02244FA4 e9eaf8eb
	add      sp, sp, #0xc             ; 02244FA8 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 02244FAC f080bde8
	.word    0x0225F900          ; 02244FB0
	.word    0x0225F3D8          ; 02244FB4


Sub_02244FB8::
; Leaf function (calls nothing)
; arm at 0x02244FB8, 0x48 bytes
; called from 2 known site(s)
	.arm
	stmdb    sp!, {lr}                ; 02244FB8 00402de9
	sub      sp, sp, #0xc             ; 02244FBC 0cd04de2
	ldr      r1, [pc, #0x34]          ; 02244FC0 34109fe5
	mov      r0, #0                   ; 02244FC4 0000a0e3
	ldr      r2, [r1]                 ; 02244FC8 002091e5
	.thumb
.loc_02244FCC:
	asrs     r0, r0, #1               ; 02244FCC 4010
	b        .loc_02245712            ; 02244FCE a0e3
	.word    0xE5820020          ; 02244FD0
	.word    0xE58D1000          ; 02244FD4
	.word    0xE3A01020          ; 02244FD8
	.word    0xE58D1004          ; 02244FDC
	.word    0xE1A02000          ; 02244FE0
	.word    0xE1A03000          ; 02244FE4
	.word    0xE3A01003          ; 02244FE8
	.word    0xE58D0008          ; 02244FEC
	.word    0xEBF8E13F          ; 02244FF0
	.word    0xE28DD00C          ; 02244FF4
	.word    0xE8BD8000          ; 02244FF8
	.word    0x0225F900          ; 02244FFC


Sub_02245000::
; Leaf function (calls nothing)
; arm at 0x02245000, 0x2C bytes
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02245000 f0472de9
	ldr      r6, [pc, #0x124]         ; 02245004 24619fe5
	mov      r2, #0                   ; 02245008 0020a0e3
	ldr      r0, [r6]                 ; 0224500C 000096e5
	mov      r1, #1                   ; 02245010 0110a0e3
	str      r1, [r0, #0x238]         ; 02245014 381280e5
	ldr      r0, [r6]                 ; 02245018 000096e5
	mov      r3, r2                   ; 0224501C 0230a0e1
	strb     r2, [r0, #0x23c]         ; 02245020 3c22c0e5
	mvn      r0, #0                   ; 02245024 0000e0e3
	mov      r4, #0x1c                ; 02245028 1c40a0e3


Sub_0224502C::
; Uses multiply instructions
; arm at 0x0224502C, 0x90 bytes
; calls: Sub_0224502C
; called from 1 known site(s)
	.arm
	mul      r1, r2, r4               ; 0224502C 920401e0
	ldr      r5, [r6]                 ; 02245030 005096e5
	add      r2, r2, #1               ; 02245034 012082e2
	add      r5, r5, r1               ; 02245038 015085e0
	str      r0, [r5, #0x1ac]         ; 0224503C ac0185e5
	ldr      r5, [r6]                 ; 02245040 005096e5
	cmp      r2, #5                   ; 02245044 050052e3
	add      r5, r5, r1               ; 02245048 015085e0
	str      r0, [r5, #0x1b0]         ; 0224504C b00185e5
	ldr      r5, [r6]                 ; 02245050 005096e5
	add      r5, r5, r1               ; 02245054 015085e0
	str      r3, [r5, #0x1bc]         ; 02245058 bc3185e5
	ldr      r5, [r6]                 ; 0224505C 005096e5
	add      r5, r5, r1               ; 02245060 015085e0
	str      r3, [r5, #0x1b4]         ; 02245064 b43185e5
	ldr      r5, [r6]                 ; 02245068 005096e5
	add      r5, r5, r1               ; 0224506C 015085e0
	str      r3, [r5, #0x1b8]         ; 02245070 b83185e5
	ldr      r5, [r6]                 ; 02245074 005096e5
	add      r5, r5, r1               ; 02245078 015085e0
	str      r3, [r5, #0x1c0]         ; 0224507C c03185e5
	ldr      r5, [r6]                 ; 02245080 005096e5
	add      r5, r5, r1               ; 02245084 015085e0
	add      r5, r5, #0x100           ; 02245088 015c85e2
	strh     r3, [r5, #0xc4]          ; 0224508C b43cc5e1
	ldr      r5, [r6]                 ; 02245090 005096e5
	add      r1, r5, r1               ; 02245094 011085e0
	add      r1, r1, #0x100           ; 02245098 011c81e2
	strh     r0, [r1, #0xc6]          ; 0224509C b60cc1e1
	blt      Sub_0224502C             ; 022450A0 e1ffffba
	; ptr 0x0225F400
	ldr      r0, [pc, #0x88]          ; 022450A4 88009fe5
	ldr      r2, [pc, #0x88]          ; 022450A8 88209fe5
	ldr      r6, [pc, #0x7c]          ; 022450AC 7c609fe5
	mov      ip, r3                   ; 022450B0 03c0a0e1
	mov      lr, #0x1c                ; 022450B4 1ce0a0e3
	mov      r4, #0x114               ; 022450B8 454fa0e3


Sub_022450BC::
; Uses multiply instructions
; arm at 0x022450BC, 0x64 bytes
; calls: Sub_02245120
; called from 1 known site(s)
	.arm
	mla      r1, ip, r4, r2           ; 022450BC 9c2421e0
	add      r5, r1, #0x600           ; 022450C0 065c81e2
	ldrsh    r1, [r5, #0xa0]          ; 022450C4 f01ad5e1
	cmp      r1, #0                   ; 022450C8 000051e3
	blt      Sub_02245120             ; 022450CC 130000ba
	mul      r1, r3, lr               ; 022450D0 930e01e0
	ldrsb    r8, [r5, #0xe6]          ; 022450D4 d68ed5e1
	ldr      r7, [r6]                 ; 022450D8 007096e5
	ldrsh    sb, [r5, #0xf4]          ; 022450DC f49fd5e1
	lsl      sl, r8, #1               ; 022450E0 88a0a0e1
	ldr      r8, [r0, sl, lsl #2]     ; 022450E4 0a8190e7
	add      r5, r7, r1               ; 022450E8 015087e0
	add      r7, sb, r8               ; 022450EC 087089e0
	str      r7, [r5, #0x1b4]         ; 022450F0 b47185e5
	add      r7, r0, sl, lsl #2       ; 022450F4 0a7180e0
	ldr      r5, [r6]                 ; 022450F8 005096e5
	ldr      r7, [r7, #4]             ; 022450FC 047097e5
	add      r5, r5, r1               ; 02245100 015085e0
	str      r7, [r5, #0x1b8]         ; 02245104 b87185e5
	.thumb
.loc_02245108:
	str      r0, [r0, r0]             ; 02245108 0050
	b        .loc_02244C3A            ; 0224510A 96e5
	.word    0xE28C7006          ; 0224510C
	.word    0xE0851001          ; 02245110
	.word    0xE2811C01          ; 02245114
	.word    0xE1C17CB6          ; 02245118
	.word    0xE2833001          ; 0224511C


Sub_02245120::
; General logic (not yet identified)
; arm at 0x02245120, 0x1C bytes
; calls: Sub_022450BC
; called from 1 known site(s)
	.arm
	add      ip, ip, #1               ; 02245120 01c08ce2
	cmp      ip, #5                   ; 02245124 05005ce3
	blt      Sub_022450BC             ; 02245128 e3ffffba
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224512C f087bde8
	.word    0x0225F900          ; 02245130
	.word    0x0225F400          ; 02245134
	.word    0x0225FB7C          ; 02245138


Sub_0224513C::
; Leaf function (calls nothing)
; arm at 0x0224513C, 0x78 bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0224513C f8432de9
	ldr      sb, [pc, #0x68]          ; 02245140 68909fe5
	.thumb
.loc_02245144:
	strb     r0, [r0]                 ; 02245144 0070
	b        .loc_0224548A            ; 02245146 a0e1
	.word    0xE1A06001          ; 02245148
	.word    0xE3A05000          ; 0224514C
	.word    0xE3A04001          ; 02245150
	.word    0xE3A0801C          ; 02245154
.loc_02245158:
	lsls     r4, r2, #0x14            ; 02245158 1405
	b        .loc_0224538C            ; 0224515A 17e1
	.word    0x0A00000F          ; 0224515C
	.word    0xE1A01004          ; 02245160
	.word    0xE20500FF          ; 02245164
	.word    0xEB002D3B          ; 02245168
	.word    0xE3500000          ; 0224516C
	.word    0xB8BD83F8          ; 02245170
	.word    0xEB00000E          ; 02245174
	.word    0xE1630880          ; 02245178
	.word    0xE5990000          ; 0224517C
	.word    0xE0800003          ; 02245180
	.word    0xE58061C0          ; 02245184
	.word    0xE5991000          ; 02245188
	.word    0xE0810003          ; 0224518C
	.word    0xE2812F6B          ; 02245190
	.word    0xE59011C0          ; 02245194
	.word    0xE0820003          ; 02245198
	.word    0xEBFA15E3          ; 0224519C
	.word    0xE2855001          ; 022451A0
	.word    0xE3550005          ; 022451A4
	.word    0xBAFFFFEA          ; 022451A8
	.word    0xE8BD83F8          ; 022451AC
	.word    0x0225F900          ; 022451B0


Sub_022451B4::
; Leaf function (calls nothing)
; arm at 0x022451B4, 0x10 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x3c]          ; 022451B4 3c109fe5
	mov      r3, #0                   ; 022451B8 0030a0e3
	ldr      ip, [r1]                 ; 022451BC 00c091e5
	mov      r2, #0x1c                ; 022451C0 1c20a0e3


Sub_022451C4::
; Uses multiply instructions
; arm at 0x022451C4, 0x38 bytes
; calls: Sub_022451C4
; called from 1 known site(s)
	.arm
	smlabb   r1, r3, r2, ip           ; 022451C4 83c201e1
	add      r1, r1, #0x100           ; 022451C8 011c81e2
	ldrsh    r1, [r1, #0xc6]          ; 022451CC f61cd1e1
	cmp      r0, r1                   ; 022451D0 010050e1
	moveq    r0, r3                   ; 022451D4 0300a001
	bxeq     lr                       ; 022451D8 1eff2f01
	add      r1, r3, #1               ; 022451DC 011083e2
	lsl      r1, r1, #0x10            ; 022451E0 0118a0e1
	asr      r3, r1, #0x10            ; 022451E4 4138a0e1
	cmp      r3, #5                   ; 022451E8 050053e3
	blt      Sub_022451C4             ; 022451EC f4ffffba
	mov      r0, #0                   ; 022451F0 0000a0e3
	bx       lr                       ; 022451F4 1eff2fe1
	.word    0x0225F900          ; 022451F8


Sub_022451FC::
; Leaf function (calls nothing)
; arm at 0x022451FC, 0x34 bytes
; called from 3 known site(s)
	.arm
	ldr      r1, [pc, #0x28]          ; 022451FC 28109fe5
	mov      ip, #0                   ; 02245200 00c0a0e3
	ldr      r2, [r1]                 ; 02245204 002091e5
	mov      r3, #0x64                ; 02245208 6430a0e3
	strb     ip, [r2, #0x23c]         ; 0224520C 3cc2c2e5
	ldr      r2, [r1]                 ; 02245210 002091e5
	strb     r3, [r2, #0x23d]         ; 02245214 3d32c2e5
	ldr      r2, [r1]                 ; 02245218 002091e5
	ldrb     r1, [r2, #0x23e]         ; 0224521C 3e12d2e5
	orr      r0, r1, r0               ; 02245220 000081e1
	strb     r0, [r2, #0x23e]         ; 02245224 3e02c2e5
	bx       lr                       ; 02245228 1eff2fe1
	.word    0x0225F900          ; 0224522C


Sub_02245230::
; Leaf function (calls nothing)
; arm at 0x02245230, 0x34 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x28]          ; 02245230 28109fe5
	mov      ip, #0x64                ; 02245234 64c0a0e3
	ldr      r2, [r1]                 ; 02245238 002091e5
	mov      r3, #0                   ; 0224523C 0030a0e3
	strb     ip, [r2, #0x23c]         ; 02245240 3cc2c2e5
	ldr      r2, [r1]                 ; 02245244 002091e5
	strb     r3, [r2, #0x23d]         ; 02245248 3d32c2e5
	ldr      r2, [r1]                 ; 0224524C 002091e5
	ldrb     r1, [r2, #0x23e]         ; 02245250 3e12d2e5
	orr      r0, r1, r0               ; 02245254 000081e1
	strb     r0, [r2, #0x23e]         ; 02245258 3e02c2e5
	bx       lr                       ; 0224525C 1eff2fe1
	.word    0x0225F900          ; 02245260


Sub_02245264::
; Leaf function (calls nothing)
; arm at 0x02245264, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 02245264 10109fe5
	ldr      r2, [r1]                 ; 02245268 002091e5
	ldrb     r1, [r2, #0x23f]         ; 0224526C 3f12d2e5
	orr      r0, r1, r0               ; 02245270 000081e1
	strb     r0, [r2, #0x23f]         ; 02245274 3f02c2e5
	bx       lr                       ; 02245278 1eff2fe1
	.word    0x0225F900          ; 0224527C


Sub_02245280::
; Leaf function (calls nothing)
; arm at 0x02245280, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x18]          ; 02245280 18109fe5
	mvn      r0, r0                   ; 02245284 0000e0e1
	ldr      r2, [r1]                 ; 02245288 002091e5
	and      r0, r0, #0xff            ; 0224528C ff0000e2
	ldrb     r1, [r2, #0x23f]         ; 02245290 3f12d2e5
	and      r0, r1, r0               ; 02245294 000001e0
	strb     r0, [r2, #0x23f]         ; 02245298 3f02c2e5
	bx       lr                       ; 0224529C 1eff2fe1
	.word    0x0225F900          ; 022452A0


Sub_022452A4::
; Leaf function (calls nothing)
; arm at 0x022452A4, 0x24 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022452A4 f04f2de9
	sub      sp, sp, #0xc             ; 022452A8 0cd04de2
	ldr      r5, [pc, #0x94]          ; 022452AC 94509fe5
	ldr      r4, [pc, #0x94]          ; 022452B0 94409fe5
	mov      sl, r0                   ; 022452B4 00a0a0e1
	mov      sb, r1                   ; 022452B8 0190a0e1
	mov      r7, #0                   ; 022452BC 0070a0e3
	mov      fp, #0x2000              ; 022452C0 02baa0e3
	mov      r6, #1                   ; 022452C4 0160a0e3


Sub_022452C8::
; Uses multiply instructions
; arm at 0x022452C8, 0x88 bytes
; calls: BattleFindUnitIndex, Sub_022451B4, Sub_022452C8
; called from 1 known site(s)
	.arm
	tst      sl, r6, lsl r7           ; 022452C8 16071ae1
	beq      .loc_02245334            ; 022452CC 1800000a
	mov      r1, r6                   ; 022452D0 0610a0e1
	and      r0, r7, #0xff            ; 022452D4 ff0007e2
	bl       BattleFindUnitIndex      ; 022452D8 df2c00eb
	cmp      r0, #0                   ; 022452DC 000050e3
	addlt    sp, sp, #0xc             ; 022452E0 0cd08db2
	poplt    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022452E4 f08fbdb8
	bl       Sub_022451B4             ; 022452E8 b1ffffeb
	mov      r1, #0x1c                ; 022452EC 1c10a0e3
	smulbb   r8, r0, r1               ; 022452F0 800168e1
	ldr      r1, [r4]                 ; 022452F4 001094e5
	add      r1, r1, r8               ; 022452F8 081081e0
	ldr      r1, [r1, #0x1bc]         ; 022452FC bc1191e5
	cmp      r1, #0                   ; 02245300 000051e3
	bne      .loc_02245334            ; 02245304 0a00001a
	stm      sp, {r5, fp}             ; 02245308 20088de8
	lsl      r1, r0, #8               ; 0224530C 0014a0e1
	mov      r0, #0x80                ; 02245310 8000a0e3
	mov      r2, #0x50                ; 02245314 5020a0e3
	add      r1, r1, #0x100           ; 02245318 011c81e2
	str      sb, [sp, #8]             ; 0224531C 08908de5
	mov      r3, r5                   ; 02245320 0530a0e1
	bl       Sub_0208AEC0             ; 02245324 e516f9eb
	ldr      r1, [r4]                 ; 02245328 001094e5
	add      r1, r1, r8               ; 0224532C 081081e0
	str      r0, [r1, #0x1bc]         ; 02245330 bc0181e5
.loc_02245334:
	add      r7, r7, #1               ; 02245334 017087e2
	cmp      r7, #5                   ; 02245338 050057e3
	blt      Sub_022452C8             ; 0224533C e1ffffba
	add      sp, sp, #0xc             ; 02245340 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245344 f08fbde8
	.word    0x00007FFF          ; 02245348
	.word    0x0225F900          ; 0224534C


Sub_02245350::
; Leaf function (calls nothing)
; thumb at 0x02245350, 0x5C bytes
; called from 1 known site(s)
	.thumb
	rors     r0, r6                   ; 02245350 f041
	.hword   0xE92D              ; 02245352
	.word    0xE59F804C          ; 02245354
	.word    0xE1A06000          ; 02245358
	.word    0xE3A05000          ; 0224535C
	.word    0xE3A04001          ; 02245360
	.word    0xE3A0701C          ; 02245364
	.word    0xE1160514          ; 02245368
	.word    0x0A000009          ; 0224536C
	.word    0xE1A01004          ; 02245370
	.word    0xE20500FF          ; 02245374
	.word    0xEB002CB7          ; 02245378
	.word    0xE3500000          ; 0224537C
	.word    0xB8BD81F0          ; 02245380
	.word    0xEBFFFF8A          ; 02245384
	.word    0xE5981000          ; 02245388
.loc_0224538C:
	asrs     r0, r0, #0x1e            ; 0224538C 8017
	b        .loc_02245592            ; 0224538E 00e1
	.word    0xE2800C01          ; 02245390
	.word    0xE1C04CB4          ; 02245394
	.hword   0x5001              ; 02245398
.loc_0224539A:
	b        .loc_022458A8            ; 0224539A 85e2
	.word    0xE3550005          ; 0224539C
	.word    0xBAFFFFF0          ; 022453A0
	.word    0xE8BD81F0          ; 022453A4
	.word    0x0225F900          ; 022453A8


Sub_022453AC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x022453AC, 0x80 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 022453AC f8432de9
	ldr      r4, [pc, #0x70]          ; 022453B0 70409fe5
	mov      r6, #0                   ; 022453B4 0060a0e3
	and      r5, r0, #0xff            ; 022453B8 ff5000e2
	mvn      r8, #0                   ; 022453BC 0080e0e3
	mov      sb, #0x1c                ; 022453C0 1c90a0e3
	smulbb   r7, r6, sb               ; 022453C4 860967e1
	.thumb
.loc_022453C8:
	movs     r0, r0                   ; 022453C8 0000
	b        .loc_02244EF6            ; 022453CA 94e5
	.word    0xE0801007          ; 022453CC
	.word    0xE2810C01          ; 022453D0
	.word    0xE1D00CF6          ; 022453D4
	.word    0xE3500000          ; 022453D8
	.word    0xBA00000B          ; 022453DC
	.word    0xE59101AC          ; 022453E0
	.word    0xE1500008          ; 022453E4
	.word    0x0A000001          ; 022453E8
	.word    0xE1A01005          ; 022453EC
	.word    0xEBF8FF0C          ; 022453F0
	.word    0xE5940000          ; 022453F4
	.word    0xE0800007          ; 022453F8
	.word    0xE59001B0          ; 022453FC
	.word    0xE1500008          ; 02245400
	.word    0x0A000001          ; 02245404
	.word    0xE1A01005          ; 02245408
	.word    0xEBF8FF05          ; 0224540C
	.word    0xE2860001          ; 02245410
	.hword   0x0800              ; 02245414
.loc_02245416:
	b        .loc_0224575A            ; 02245416 a0e1
	.word    0xE1A06840          ; 02245418
	.word    0xE3560005          ; 0224541C
	.word    0xBAFFFFE7          ; 02245420
	.word    0xE8BD83F8          ; 02245424
	.word    0x0225F900          ; 02245428


Sub_0224542C::
; Uses multiply instructions
; arm at 0x0224542C, 0x54 bytes
; calls: Sub_022451B4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224542C 38402de9
	mov      r5, r1                   ; 02245430 0150a0e1
	mov      r4, r2                   ; 02245434 0240a0e1
	bl       Sub_022451B4             ; 02245438 5dffffeb
	ldr      r2, [pc, #0x38]          ; 0224543C 38209fe5
	mov      r1, #0x1c                ; 02245440 1c10a0e3
	ldr      r3, [r2]                 ; 02245444 003092e5
	smulbb   ip, r0, r1               ; 02245448 80016ce1
	add      r0, r3, ip               ; 0224544C 0c0083e0
	ldr      r1, [r0, #0x1b4]         ; 02245450 b41190e5
	ldr      r0, [r3, #4]             ; 02245454 040093e5
	sub      r0, r1, r0               ; 02245458 000041e0
	strh     r0, [r5]                 ; 0224545C b000c5e1
	ldr      r2, [r2]                 ; 02245460 002092e5
	add      r0, r2, ip               ; 02245464 0c0082e0
	ldr      r1, [r0, #0x1b8]         ; 02245468 b81190e5
	ldr      r0, [r2, #8]             ; 0224546C 080092e5
	sub      r0, r1, r0               ; 02245470 000041e0
	strh     r0, [r4]                 ; 02245474 b000c4e1
	pop      {r3, r4, r5, pc}         ; 02245478 3880bde8
	.word    0x0225F900          ; 0224547C


Sub_02245480::
; Leaf function (calls nothing)
; arm at 0x02245480, 0x1C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02245480 f0412de9
	ldr      r1, [pc, #0x74]          ; 02245484 74109fe5
	; ptr 0x0225F400
	ldr      r0, [pc, #0x74]          ; 02245488 74009fe5
	ldr      r6, [pc, #0x74]          ; 0224548C 74609fe5
	mov      ip, #0                   ; 02245490 00c0a0e3
	mov      lr, #0x114               ; 02245494 45efa0e3
	mov      r4, #0x1c                ; 02245498 1c40a0e3


Sub_0224549C::
; Uses multiply instructions
; arm at 0x0224549C, 0x4C bytes
; calls: Sub_022454E8
; called from 1 known site(s)
	.arm
	mul      r3, ip, r4               ; 0224549C 9c0403e0
	ldr      r2, [r6]                 ; 022454A0 002096e5
	add      r2, r2, r3               ; 022454A4 032082e0
	add      r5, r2, #0x100           ; 022454A8 015c82e2
	ldrsh    r5, [r5, #0xc6]          ; 022454AC f65cd5e1
	cmp      r5, #0                   ; 022454B0 000055e3
	blt      Sub_022454E8             ; 022454B4 0b0000ba
	smlabb   r7, r5, lr, r1           ; 022454B8 851e07e1
	ldrsb    r5, [r7, #0x6e]          ; 022454BC de56d7e1
	ldrsh    r7, [r7, #0x7c]          ; 022454C0 fc77d7e1
	lsl      r5, r5, #1               ; 022454C4 8550a0e1
	ldr      r8, [r0, r5, lsl #2]     ; 022454C8 058190e7
	add      r5, r0, r5, lsl #2       ; 022454CC 055180e0
	add      r7, r8, r7               ; 022454D0 077088e0
	str      r7, [r2, #0x1b4]         ; 022454D4 b47182e5
	ldr      r2, [r6]                 ; 022454D8 002096e5
	ldr      r5, [r5, #4]             ; 022454DC 045095e5
	add      r2, r2, r3               ; 022454E0 032082e0
	str      r5, [r2, #0x1b8]         ; 022454E4 b85182e5


Sub_022454E8::
; General logic (not yet identified)
; arm at 0x022454E8, 0x24 bytes
; calls: Sub_0224549C
; called from 1 known site(s)
	.arm
	add      r2, ip, #1               ; 022454E8 01208ce2
	lsl      r2, r2, #0x10            ; 022454EC 0228a0e1
	asr      ip, r2, #0x10            ; 022454F0 42c8a0e1
	cmp      ip, #5                   ; 022454F4 05005ce3
	blt      Sub_0224549C             ; 022454F8 e7ffffba
	pop      {r4, r5, r6, r7, r8, pc} ; 022454FC f081bde8
	.word    0x0225FB7C          ; 02245500
	.word    0x0225F400          ; 02245504
	.word    0x0225F900          ; 02245508


BattleSub_0224550C::
; Leaf function (calls nothing)
; arm at 0x0224550C, 0x1C bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224550C f8402de9
	mov      ip, #0                   ; 02245510 00c0a0e3
	; ptr 0x0225F400
	ldr      r2, [pc, #0xac]          ; 02245514 ac209fe5
	ldr      r5, [pc, #0xac]          ; 02245518 ac509fe5
	mvn      r1, #0                   ; 0224551C 0010e0e3
	mov      r0, ip                   ; 02245520 0c00a0e1
	mov      lr, #0x1c                ; 02245524 1ce0a0e3


Sub_02245528::
; Uses multiply instructions
; arm at 0x02245528, 0xA8 bytes
; calls: Sub_02245528
; called from 1 known site(s)
	.arm
	lsl      r7, ip, #1               ; 02245528 8c70a0e1
	smulbb   r3, ip, lr               ; 0224552C 8c0e63e1
	ldr      r4, [r5]                 ; 02245530 004095e5
	ldr      r6, [r2, r7, lsl #2]     ; 02245534 076192e7
	add      r4, r4, r3               ; 02245538 034084e0
	str      r6, [r4, #0x1b4]         ; 0224553C b46184e5
	add      r6, r2, r7, lsl #2       ; 02245540 076182e0
	ldr      r4, [r5]                 ; 02245544 004095e5
	ldr      r6, [r6, #4]             ; 02245548 046096e5
	add      r4, r4, r3               ; 0224554C 034084e0
	str      r6, [r4, #0x1b8]         ; 02245550 b86184e5
	ldr      r6, [r5]                 ; 02245554 006095e5
	add      r4, ip, #1               ; 02245558 01408ce2
	add      r6, r6, r3               ; 0224555C 036086e0
	str      r1, [r6, #0x1ac]         ; 02245560 ac1186e5
	ldr      r6, [r5]                 ; 02245564 006095e5
	lsl      r4, r4, #0x10            ; 02245568 0448a0e1
	add      r6, r6, r3               ; 0224556C 036086e0
	str      r1, [r6, #0x1b0]         ; 02245570 b01186e5
	ldr      r6, [r5]                 ; 02245574 006095e5
	asr      ip, r4, #0x10            ; 02245578 44c8a0e1
	add      r4, r6, r3               ; 0224557C 034086e0
	str      r0, [r4, #0x1bc]         ; 02245580 bc0184e5
	ldr      r4, [r5]                 ; 02245584 004095e5
	cmp      ip, #5                   ; 02245588 05005ce3
	add      r4, r4, r3               ; 0224558C 034084e0
	add      r4, r4, #0x100           ; 02245590 014c84e2
	strh     r0, [r4, #0xc4]          ; 02245594 b40cc4e1
	ldr      r4, [r5]                 ; 02245598 004095e5
	add      r3, r4, r3               ; 0224559C 033084e0
	add      r3, r3, #0x100           ; 022455A0 013c83e2
	strh     r1, [r3, #0xc6]          ; 022455A4 b61cc3e1
	blt      Sub_02245528             ; 022455A8 deffffba
	ldr      r1, [pc, #0x18]          ; 022455AC 18109fe5
	ldr      r2, [r1]                 ; 022455B0 002091e5
	strb     r0, [r2, #0x23d]         ; 022455B4 3d02c2e5
	ldr      r1, [r1]                 ; 022455B8 001091e5
	ldrb     r0, [r1, #0x23d]         ; 022455BC 3d02d1e5
	strb     r0, [r1, #0x23c]         ; 022455C0 3c02c1e5
	pop      {r3, r4, r5, r6, r7, pc} ; 022455C4 f880bde8
	.word    0x0225F400          ; 022455C8
	.word    0x0225F900          ; 022455CC


Sub_022455D0::
; Leaf function (calls nothing)
; arm at 0x022455D0, 0x30 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 022455D0 08402de9
	ldr      r1, [pc, #0x20]          ; 022455D4 20109fe5
	mov      r0, #0                   ; 022455D8 0000a0e3
	ldr      r2, [r1]                 ; 022455DC 002091e5
	mov      r1, #1                   ; 022455E0 0110a0e3
	ldrb     ip, [r2, #0x23c]         ; 022455E4 3cc2d2e5
	mov      r2, #0x38                ; 022455E8 3820a0e3
	mov      r3, #0x64                ; 022455EC 6430a0e3
	str      ip, [sp]                 ; 022455F0 00c08de5
	bl       Sub_0207FEC4             ; 022455F4 32eaf8eb
	pop      {r3, pc}                 ; 022455F8 0880bde8
	.word    0x0225F900          ; 022455FC


Sub_02245600::
; Contains a loop
; arm at 0x02245600, 0xFC bytes
; calls: Sub_022455D0, Sub_022456FC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02245600 f84f2de9
	sub      sp, sp, #0x40            ; 02245604 40d04de2
	; ptr 0x0225F12C
	ldr      r4, [pc, #0x530]         ; 02245608 30459fe5
	add      r3, sp, #8               ; 0224560C 08308de2
	mov      r7, #0                   ; 02245610 0070a0e3
	mov      r2, #5                   ; 02245614 0520a0e3
.loc_02245618:
	ldrh     r0, [r4, #2]             ; 02245618 b200d4e1
	ldrh     r1, [r4], #4             ; 0224561C b410d4e0
	subs     r2, r2, #1               ; 02245620 012052e2
	strh     r0, [r3, #2]             ; 02245624 b200c3e1
	strh     r1, [r3], #4             ; 02245628 b410c3e0
	bne      .loc_02245618            ; 0224562C f9ffff1a
	ldr      r4, [pc, #0x50c]         ; 02245630 0c459fe5
	ldr      r2, [r4]                 ; 02245634 002094e5
	ldr      r0, [r2, #0x238]         ; 02245638 380292e5
	cmp      r0, #0                   ; 0224563C 000050e3
	addeq    sp, sp, #0x40            ; 02245640 40d08d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245644 f88fbd08
	ldrb     r1, [r2, #0x23c]         ; 02245648 3c12d2e5
	ldrb     r0, [r2, #0x23d]         ; 0224564C 3d02d2e5
	cmp      r1, r0                   ; 02245650 000051e1
	bhs      .loc_02245698            ; 02245654 0f00002a
	add      r0, r1, #2               ; 02245658 020081e2
	strb     r0, [r2, #0x23c]         ; 0224565C 3c02c2e5
	bl       Sub_022455D0             ; 02245660 daffffeb
	ldr      r3, [r4]                 ; 02245664 003094e5
	ldrb     r1, [r3, #0x23c]         ; 02245668 3c12d3e5
	ldrb     r0, [r3, #0x23d]         ; 0224566C 3d02d3e5
	cmp      r1, r0                   ; 02245670 000051e1
	bne      .loc_02245698            ; 02245674 0700001a
	ldrb     r2, [r3, #0x23f]         ; 02245678 3f22d3e5
	ldrb     r1, [r3, #0x23e]         ; 0224567C 3e12d3e5
	mov      r0, #0                   ; 02245680 0000a0e3
	orr      r1, r2, r1               ; 02245684 011082e1
	strb     r1, [r3, #0x23f]         ; 02245688 3f12c3e5
	ldr      r1, [r4]                 ; 0224568C 001094e5
	strb     r0, [r1, #0x23e]         ; 02245690 3e02c1e5
	bl       Sub_0207FF4C             ; 02245694 2ceaf8eb
.loc_02245698:
	ldr      r4, [pc, #0x4a4]         ; 02245698 a4449fe5
	ldr      r2, [r4]                 ; 0224569C 002094e5
	ldrb     r1, [r2, #0x23c]         ; 022456A0 3c12d2e5
	ldrb     r0, [r2, #0x23d]         ; 022456A4 3d02d2e5
	cmp      r1, r0                   ; 022456A8 000051e1
	bls      Sub_022456FC             ; 022456AC 1200009a
	ldrb     r0, [r2, #0x23e]         ; 022456B0 3e02d2e5
	ldrb     r1, [r2, #0x23f]         ; 022456B4 3f12d2e5
	mvn      r0, r0                   ; 022456B8 0000e0e1
	and      r0, r0, #0xff            ; 022456BC ff0000e2
	and      r0, r1, r0               ; 022456C0 000001e0
	strb     r0, [r2, #0x23f]         ; 022456C4 3f02c2e5
	ldr      r1, [r4]                 ; 022456C8 001094e5
	ldrb     r0, [r1, #0x23c]         ; 022456CC 3c02d1e5
	sub      r0, r0, #2               ; 022456D0 020040e2
	strb     r0, [r1, #0x23c]         ; 022456D4 3c02c1e5
	bl       Sub_022455D0             ; 022456D8 bcffffeb
	ldr      r2, [r4]                 ; 022456DC 002094e5
	ldrb     r1, [r2, #0x23c]         ; 022456E0 3c12d2e5
	ldrb     r0, [r2, #0x23d]         ; 022456E4 3d02d2e5
	cmp      r1, r0                   ; 022456E8 000051e1
	bne      Sub_022456FC             ; 022456EC 0200001a
	mov      r0, #0                   ; 022456F0 0000a0e3
	strb     r0, [r2, #0x23e]         ; 022456F4 3e02c2e5
	bl       Sub_0207FF4C             ; 022456F8 13eaf8eb


Sub_022456FC::
; Leaf function (calls nothing)
; arm at 0x022456FC, 0x30 bytes
; called from 1 known site(s)
	.arm
	ldr      r4, [pc, #0x440]         ; 022456FC 40449fe5
	ldr      r0, [r4]                 ; 02245700 000094e5
	ldr      r0, [r0, #0x238]         ; 02245704 380290e5
	cmp      r0, #1                   ; 02245708 010050e3
	beq      .loc_02245720            ; 0224570C 0300000a
	cmp      r0, #2                   ; 02245710 020050e3
	beq      .loc_02245914            ; 02245714 7e00000a
	add      sp, sp, #0x40            ; 02245718 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224571C f88fbde8
.loc_02245720:
	mov      sb, #0                   ; 02245720 0090a0e3
	mov      r8, sb                   ; 02245724 0980a0e1
	add      fp, sp, #0x1c            ; 02245728 1cb08de2


Sub_0224572C::
; Uses multiply instructions
; arm at 0x0224572C, 0x18C bytes
; calls: Sub_022458B8
; called from 1 known site(s)
	.arm
	mov      r0, #0x1c                ; 0224572C 1c00a0e3
	mul      sl, r8, r0               ; 02245730 98000ae0
	ldr      r1, [r4]                 ; 02245734 001094e5
	add      r2, r1, sl               ; 02245738 0a2081e0
	add      r0, r2, #0x100           ; 0224573C 010c82e2
	ldrsh    r0, [r0, #0xc6]          ; 02245740 f60cd0e1
	cmp      r0, #0                   ; 02245744 000050e3
	blt      Sub_022458B8             ; 02245748 5a0000ba
	ldr      r1, [r2, #0x1b4]         ; 0224574C b41192e5
	mov      r0, fp                   ; 02245750 0b00a0e1
	str      r1, [sp]                 ; 02245754 00108de5
	ldr      r2, [r2, #0x1b8]         ; 02245758 b82192e5
	mov      r1, #0x78                ; 0224575C 7810a0e3
	str      r2, [sp, #4]             ; 02245760 04208de5
	mov      r2, #2                   ; 02245764 0220a0e3
	mov      r3, r7                   ; 02245768 0730a0e1
	bl       Sub_020CA7AC             ; 0224576C 0e14faeb
	ldr      r1, [r4]                 ; 02245770 001094e5
	mov      r5, #0x114               ; 02245774 455fa0e3
	add      r0, r1, #0x1ac           ; 02245778 6b0f81e2
	add      r1, r1, sl               ; 0224577C 0a1081e0
	stm      sp, {r7, fp}             ; 02245780 80088de8
	add      r1, r1, #0x100           ; 02245784 011c81e2
	ldrsh    r6, [r1, #0xc6]          ; 02245788 f66cd1e1
	ldr      r1, [pc, #0x3b4]         ; 0224578C b4139fe5
	mov      r2, r7                   ; 02245790 0720a0e1
	smlabb   r1, r6, r5, r1           ; 02245794 861501e1
	ldrh     r1, [r1, #0x2c]          ; 02245798 bc12d1e1
	add      r0, r0, sl               ; 0224579C 0a0080e0
	and      r3, r8, #0xff            ; 022457A0 ff3008e2
	bl       Sub_020CA830             ; 022457A4 2114faeb
	ldr      r0, [r4]                 ; 022457A8 000094e5
	mov      r1, r7                   ; 022457AC 0710a0e1
	add      r0, r0, sl               ; 022457B0 0a0080e0
	ldr      r0, [r0, #0x1ac]         ; 022457B4 ac0190e5
	bl       Sub_020855E8             ; 022457B8 8afff8eb
	lsl      r0, r0, #0x10            ; 022457BC 0008a0e1
	add      r0, sb, r0, asr #16      ; 022457C0 400889e0
	lsl      r0, r0, #0x10            ; 022457C4 0008a0e1
	asr      sb, r0, #0x10            ; 022457C8 4098a0e1
	ldr      r0, [r4]                 ; 022457CC 000094e5
	mov      r1, #1                   ; 022457D0 0110a0e3
	add      r0, r0, #0x1ac           ; 022457D4 6b0f80e2
	add      r0, r0, sl               ; 022457D8 0a0080e0
	bl       Sub_020CA930             ; 022457DC 5314faeb
	ldr      r0, [r4]                 ; 022457E0 000094e5
	mov      r1, #0x10                ; 022457E4 1010a0e3
	add      r0, r0, sl               ; 022457E8 0a0080e0
	ldr      r0, [r0, #0x1ac]         ; 022457EC ac0190e5
	bl       ObjFlagsClear            ; 022457F0 2dfef8eb
	ldr      r0, [r4]                 ; 022457F4 000094e5
	mov      r1, r7                   ; 022457F8 0710a0e1
	add      r0, r0, sl               ; 022457FC 0a0080e0
	ldr      r0, [r0, #0x1ac]         ; 02245800 ac0190e5
	bl       Sub_02085530             ; 02245804 49fff8eb
	mov      r6, r0                   ; 02245808 0060a0e1
	ldr      r0, [r4]                 ; 0224580C 000094e5
	mov      r1, #1                   ; 02245810 0110a0e3
	add      r0, r0, sl               ; 02245814 0a0080e0
	ldr      r0, [r0, #0x1ac]         ; 02245818 ac0190e5
	bl       Sub_02085530             ; 0224581C 43fff8eb
	mov      r5, r0                   ; 02245820 0050a0e1
	ldr      r0, [r4]                 ; 02245824 000094e5
	mov      r1, #2                   ; 02245828 0210a0e3
	add      r0, r0, sl               ; 0224582C 0a0080e0
	ldr      r0, [r0, #0x1ac]         ; 02245830 ac0190e5
	bl       Sub_02085530             ; 02245834 3dfff8eb
	ldr      r1, [r4]                 ; 02245838 001094e5
	add      r2, r1, sl               ; 0224583C 0a2081e0
	ldr      r1, [r2, #0x1b4]         ; 02245840 b41192e5
	add      r1, r1, r5               ; 02245844 051081e0
	str      r1, [r2, #0x1b4]         ; 02245848 b41182e5
	ldr      r1, [r4]                 ; 0224584C 001094e5
	add      r2, r1, sl               ; 02245850 0a2081e0
	ldr      r1, [r2, #0x1b8]         ; 02245854 b81192e5
	add      r0, r1, r0               ; 02245858 000081e0
	str      r0, [r2, #0x1b8]         ; 0224585C b80182e5
	ldr      r0, [r4]                 ; 02245860 000094e5
	add      r2, r0, sl               ; 02245864 0a2080e0
	ldr      r0, [r2, #0x1ac]         ; 02245868 ac0192e5
	ldr      r1, [r2, #0x1b4]         ; 0224586C b41192e5
	ldr      r2, [r2, #0x1b8]         ; 02245870 b82192e5
	bl       ObjSetPosition           ; 02245874 7afdf8eb
	add      r0, r6, #0xcf            ; 02245878 cf0086e2
	add      r1, r0, #0x600           ; 0224587C 061c80e2
	mov      r0, #0x7f                ; 02245880 7f00a0e3
	strb     r0, [sp, #0x34]          ; 02245884 3400cde5
	ldr      r0, [r4]                 ; 02245888 000094e5
	mov      r2, r7                   ; 0224588C 0720a0e1
	add      r6, r0, sl               ; 02245890 0a6080e0
	ldr      r5, [r6, #0x1b4]         ; 02245894 b45196e5
	add      r0, r0, #0x1b0           ; 02245898 1b0e80e2
	str      r5, [sp, #0x20]          ; 0224589C 20508de5
	ldr      r5, [r6, #0x1b8]         ; 022458A0 b85196e5
	add      r0, r0, sl               ; 022458A4 0a0080e0
	.thumb
.loc_022458A8:
	str      r4, [r4, r0]             ; 022458A8 2450
	b        .loc_022453C8            ; 022458AA 8de5
	.word    0xE3A03004          ; 022458AC
	.word    0xE88D0880          ; 022458B0
	.word    0xEBFA13C6          ; 022458B4


Sub_022458B8::
; General logic (not yet identified)
; arm at 0x022458B8, 0x68 bytes
; calls: Sub_0224572C
; called from 1 known site(s)
	.arm
	add      r8, r8, #1               ; 022458B8 018088e2
	cmp      r8, #5                   ; 022458BC 050058e3
	blt      Sub_0224572C             ; 022458C0 99ffffba
	ldr      r0, [pc, #0x278]         ; 022458C4 78029fe5
	mov      r4, #2                   ; 022458C8 0240a0e3
	ldr      r1, [r0]                 ; 022458CC 001090e5
	mov      r3, #3                   ; 022458D0 0330a0e3
	strb     r4, [r1, #0x240]         ; 022458D4 4042c1e5
	ldr      r1, [r0]                 ; 022458D8 001090e5
	mov      r2, #1                   ; 022458DC 0120a0e3
	strb     r3, [r1, #0x241]         ; 022458E0 4132c1e5
	ldr      r1, [r0]                 ; 022458E4 001090e5
	add      sp, sp, #0x40            ; 022458E8 40d08de2
	strb     r2, [r1, #0x242]         ; 022458EC 4222c1e5
	ldr      r1, [r0]                 ; 022458F0 001090e5
	strb     r3, [r1, #0x243]         ; 022458F4 4332c1e5
	ldr      r1, [r0]                 ; 022458F8 001090e5
	strb     r4, [r1, #0x244]         ; 022458FC 4442c1e5
	ldr      r1, [r0]                 ; 02245900 001090e5
	ldr      r0, [r1, #0x238]         ; 02245904 380291e5
	add      r0, r0, #1               ; 02245908 010080e2
	str      r0, [r1, #0x238]         ; 0224590C 380281e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245910 f88fbde8
.loc_02245914:
	mov      sl, #0                   ; 02245914 00a0a0e3
	mov      r5, #1                   ; 02245918 0150a0e3
	mov      fp, #0x10                ; 0224591C 10b0a0e3


Sub_02245920::
; Uses multiply instructions
; arm at 0x02245920, 0xC4 bytes
; calls: Sub_02245B2C, Sub_022459E4
; called from 1 known site(s)
	.arm
	mov      r0, #0x1c                ; 02245920 1c00a0e3
	mul      sb, sl, r0               ; 02245924 9a0009e0
	ldr      r1, [r4]                 ; 02245928 001094e5
	add      r0, r1, sb               ; 0224592C 090081e0
	add      r0, r0, #0x100           ; 02245930 010c80e2
	ldrsh    r0, [r0, #0xc6]          ; 02245934 f60cd0e1
	cmp      r0, #0                   ; 02245938 000050e3
	blt      Sub_02245B2C             ; 0224593C 7a0000ba
	add      r1, r1, sl               ; 02245940 0a1081e0
	add      r0, r1, #0x200           ; 02245944 020c81e2
	ldrsb    r0, [r0, #0x40]          ; 02245948 d004d0e1
	cmp      r0, #0                   ; 0224594C 000050e3
	beq      .loc_02245984            ; 02245950 0b00000a
	sub      r0, r0, #1               ; 02245954 010040e2
	strb     r0, [r1, #0x240]         ; 02245958 4002c1e5
	ldr      r1, [r4]                 ; 0224595C 001094e5
	add      r0, r1, sl               ; 02245960 0a0081e0
	add      r0, r0, #0x200           ; 02245964 020c80e2
	ldrsb    r0, [r0, #0x40]          ; 02245968 d004d0e1
	cmp      r0, #0                   ; 0224596C 000050e3
	bne      .loc_02245984            ; 02245970 0300001a
	add      r0, r1, #0x1ac           ; 02245974 6b0f81e2
	add      r0, r0, sb               ; 02245978 090080e0
	mov      r1, r7                   ; 0224597C 0710a0e1
	bl       Sub_020CA930             ; 02245980 ea13faeb
.loc_02245984:
	ldr      r0, [r4]                 ; 02245984 000094e5
	mov      r2, #0x114               ; 02245988 452fa0e3
	add      r1, r0, sb               ; 0224598C 091080e0
	add      r1, r1, #0x100           ; 02245990 011c81e2
	ldrsh    r6, [r1, #0xc6]          ; 02245994 f66cd1e1
	ldr      r1, [pc, #0x1a8]         ; 02245998 a8119fe5
	ldrb     r3, [r0, #0x23f]         ; 0224599C 3f32d0e5
	smlabb   r1, r6, r2, r1           ; 022459A0 861201e1
	ldrsb    r6, [r1, #0x6e]          ; 022459A4 de66d1e1
	mov      r8, r7                   ; 022459A8 0780a0e1
	tst      r3, r5, lsl r6           ; 022459AC 150613e1
	bne      .loc_022459BC            ; 022459B0 0100001a
	cmp      r6, #0x10                ; 022459B4 100056e3
	blt      Sub_022459E4             ; 022459B8 090000ba
.loc_022459BC:
	add      r0, r0, #0x1ac           ; 022459BC 6b0f80e2
	add      r0, r0, sb               ; 022459C0 090080e0
	mov      r1, r7                   ; 022459C4 0710a0e1
	bl       UiObjSetFlag2            ; 022459C8 e513faeb
	ldr      r0, [r4]                 ; 022459CC 000094e5
	mov      r1, r7                   ; 022459D0 0710a0e1
	add      r0, r0, #0x1b0           ; 022459D4 1b0e80e2
	add      r0, r0, sb               ; 022459D8 090080e0
	bl       UiObjSetFlag2            ; 022459DC e013faeb
	b        Sub_02245B2C             ; 022459E0 510000ea


Sub_022459E4::
; Leaf function (calls nothing)
; arm at 0x022459E4, 0x148 bytes
; called from 1 known site(s)
	.arm
	add      r0, r0, #0x1ac           ; 022459E4 6b0f80e2
	add      r0, r0, sb               ; 022459E8 090080e0
	mov      r1, r5                   ; 022459EC 0510a0e1
	bl       UiObjSetFlag2            ; 022459F0 db13faeb
	ldr      r0, [r4]                 ; 022459F4 000094e5
	mov      r1, r5                   ; 022459F8 0510a0e1
	add      r0, r0, #0x1b0           ; 022459FC 1b0e80e2
	add      r0, r0, sb               ; 02245A00 090080e0
	bl       UiObjSetFlag2            ; 02245A04 d613faeb
	ldr      r0, [r4]                 ; 02245A08 000094e5
	add      r0, r0, sb               ; 02245A0C 090080e0
	add      r0, r0, #0x100           ; 02245A10 010c80e2
	ldrsh    r2, [r0, #0xc4]          ; 02245A14 f42cd0e1
	cmp      r2, #0                   ; 02245A18 000052e3
	beq      .loc_02245A4C            ; 02245A1C 0a00000a
	add      r1, r2, #1               ; 02245A20 011082e2
	strh     r1, [r0, #0xc4]          ; 02245A24 b41cc0e1
	lsl      r1, r2, #1               ; 02245A28 8210a0e1
	add      r0, sp, #8               ; 02245A2C 08008de2
	ldrsh    r8, [r0, r1]             ; 02245A30 f18090e1
	ldr      r0, [r4]                 ; 02245A34 000094e5
	add      r0, r0, sb               ; 02245A38 090080e0
	add      r0, r0, #0x100           ; 02245A3C 010c80e2
	ldrsh    r1, [r0, #0xc4]          ; 02245A40 f41cd0e1
	cmp      r1, #9                   ; 02245A44 090051e3
	strhgt   r7, [r0, #0xc4]          ; 02245A48 b47cc0c1
.loc_02245A4C:
	ldr      r1, [r4]                 ; 02245A4C 001094e5
	ldrb     r0, [r1, #0x23e]         ; 02245A50 3e02d1e5
	tst      r0, r5, lsl r6           ; 02245A54 150610e1
	add      r0, r1, sb               ; 02245A58 090081e0
	ldr      r0, [r0, #0x1ac]         ; 02245A5C ac0190e5
	beq      .loc_02245A84            ; 02245A60 0700000a
	mov      r1, fp                   ; 02245A64 0b10a0e1
	bl       ObjFlagsSet              ; 02245A68 85fdf8eb
	ldr      r0, [r4]                 ; 02245A6C 000094e5
	mov      r1, fp                   ; 02245A70 0b10a0e1
	add      r0, r0, sb               ; 02245A74 090080e0
	ldr      r0, [r0, #0x1b0]         ; 02245A78 b00190e5
	bl       ObjFlagsSet              ; 02245A7C 80fdf8eb
	b        .loc_02245AA0            ; 02245A80 060000ea
.loc_02245A84:
	mov      r1, #0x10                ; 02245A84 1010a0e3
	bl       ObjFlagsClear            ; 02245A88 87fdf8eb
	ldr      r0, [r4]                 ; 02245A8C 000094e5
	mov      r1, #0x10                ; 02245A90 1010a0e3
	add      r0, r0, sb               ; 02245A94 090080e0
	ldr      r0, [r0, #0x1b0]         ; 02245A98 b00190e5
	bl       ObjFlagsClear            ; 02245A9C 82fdf8eb
.loc_02245AA0:
	ldr      r1, [r4]                 ; 02245AA0 001094e5
	add      r2, r1, sb               ; 02245AA4 092081e0
	add      r0, r1, #0x1ac           ; 02245AA8 6b0f81e2
	add      r0, r0, sb               ; 02245AAC 090080e0
	ldr      r6, [r2, #0x1b4]         ; 02245AB0 b46192e5
	ldr      r2, [r2, #0x1b8]         ; 02245AB4 b82192e5
	ldr      r3, [r1, #4]             ; 02245AB8 043091e5
	ldr      r1, [r1, #8]             ; 02245ABC 081091e5
	sub      r3, r6, r3               ; 02245AC0 033046e0
	sub      r2, r2, r1               ; 02245AC4 012042e0
	add      r1, r8, r3               ; 02245AC8 031088e0
	sub      r2, r2, #0x60            ; 02245ACC 602042e2
	bl       Sub_020CA8EC             ; 02245AD0 8513faeb
	ldr      r1, [r4]                 ; 02245AD4 001094e5
	add      r2, r1, sb               ; 02245AD8 092081e0
	add      r0, r1, #0x1b0           ; 02245ADC 1b0e81e2
	add      r0, r0, sb               ; 02245AE0 090080e0
	ldr      ip, [r2, #0x1b4]         ; 02245AE4 b4c192e5
	ldr      r3, [r2, #0x1b8]         ; 02245AE8 b83192e5
	ldr      r6, [r1, #4]             ; 02245AEC 046091e5
	ldr      r2, [r1, #8]             ; 02245AF0 082091e5
	sub      r1, ip, r6               ; 02245AF4 06104ce0
	add      r1, r8, r1               ; 02245AF8 011088e0
	sub      r2, r3, r2               ; 02245AFC 022043e0
	bl       Sub_020CA8EC             ; 02245B00 7913faeb
	ldr      r0, [r4]                 ; 02245B04 000094e5
	add      r0, r0, sb               ; 02245B08 090080e0
	ldr      r0, [r0, #0x1bc]         ; 02245B0C bc0190e5
	cmp      r0, #0                   ; 02245B10 000050e3
	beq      Sub_02245B2C             ; 02245B14 0400000a
	bl       Sub_020791AC             ; 02245B18 a3cdf8eb
	cmp      r0, #1                   ; 02245B1C 010050e3
	ldreq    r0, [r4]                 ; 02245B20 00009405
	addeq    r0, r0, sb               ; 02245B24 09008000
	streq    r7, [r0, #0x1bc]         ; 02245B28 bc718005


Sub_02245B2C::
; General logic (not yet identified)
; arm at 0x02245B2C, 0x20 bytes
; calls: Sub_02245920
; called from 1 known site(s)
	.arm
	add      sl, sl, #1               ; 02245B2C 01a08ae2
	cmp      sl, #5                   ; 02245B30 05005ae3
	blt      Sub_02245920             ; 02245B34 79ffffba
	add      sp, sp, #0x40            ; 02245B38 40d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245B3C f88fbde8
	.word    0x0225F12C          ; 02245B40
	.word    0x0225F900          ; 02245B44
	.word    0x0225FB7C          ; 02245B48


Sub_02245B4C::
; Leaf function (calls nothing)
; arm at 0x02245B4C, 0x18 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02245B4C f0412de9
	mov      r8, #0                   ; 02245B50 0080a0e3
	ldr      r7, [pc, #0x44]          ; 02245B54 44709fe5
	mov      r5, r8                   ; 02245B58 0850a0e1
	mov      r4, #1                   ; 02245B5C 0140a0e3
	mov      r6, #0x1c                ; 02245B60 1c60a0e3


Sub_02245B64::
; Uses multiply instructions
; arm at 0x02245B64, 0x40 bytes
; calls: Sub_02245B64
; called from 1 known site(s)
	.arm
	ldr      r1, [r7]                 ; 02245B64 001097e5
	mov      r0, r5                   ; 02245B68 0500a0e1
	add      r1, r1, #0x1ac           ; 02245B6C 6b1f81e2
	smlabb   r2, r8, r6, r1           ; 02245B70 881602e1
	mov      r1, r4                   ; 02245B74 0410a0e1
	bl       Sub_020CA888             ; 02245B78 4213faeb
	add      r0, r8, #1               ; 02245B7C 010088e2
	lsl      r0, r0, #0x10            ; 02245B80 0008a0e1
	asr      r8, r0, #0x10            ; 02245B84 4088a0e1
	cmp      r8, #5                   ; 02245B88 050058e3
	blt      Sub_02245B64             ; 02245B8C f4ffffba
	ldr      r0, [pc, #8]             ; 02245B90 08009fe5
	ldr      r0, [r0]                 ; 02245B94 000090e5
	str      r5, [r0, #0x238]         ; 02245B98 385280e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02245B9C f081bde8
	.word    0x0225F900          ; 02245BA0


Sub_02245BA4::
; Leaf function (calls nothing)
; arm at 0x02245BA4, 0x28 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02245BA4 f8402de9
	ldr      r4, [pc, #0x94]          ; 02245BA8 94409fe5
	mov      r1, #0xff                ; 02245BAC ff10a0e3
	ldr      r0, [r4]                 ; 02245BB0 000094e5
	mov      r2, #0x60                ; 02245BB4 6020a0e3
	add      r0, r0, #0x338           ; 02245BB8 ce0f80e2
	add      r0, r0, #0xc00           ; 02245BBC 030b80e2
	bl       MiCpuFill8               ; 02245BC0 f008f7eb
	mov      r5, #0                   ; 02245BC4 0050a0e3
	mov      r6, r5                   ; 02245BC8 0560a0e1


Sub_02245BCC::
; General logic (not yet identified)
; arm at 0x02245BCC, 0x7C bytes
; calls: Sub_02245BCC
; called from 1 known site(s)
	.arm
	mov      r0, r6                   ; 02245BCC 0600a0e1
	bl       Sub_020AD3BC             ; 02245BD0 f99df9eb
	lsl      r1, r0, #0x10            ; 02245BD4 0018a0e1
	mov      r0, r6                   ; 02245BD8 0600a0e1
	asr      r7, r1, #0x10            ; 02245BDC 4178a0e1
	bl       Sub_020AC8E4             ; 02245BE0 3f9bf9eb
	cmp      r7, #0                   ; 02245BE4 000057e3
	beq      .loc_02245C28            ; 02245BE8 0e00000a
	ldr      r0, [r0, #0xc]           ; 02245BEC 0c0090e5
	ldrb     r0, [r0, #1]             ; 02245BF0 0100d0e5
	tst      r0, #1                   ; 02245BF4 010010e3
	beq      .loc_02245C28            ; 02245BF8 0a00000a
	ldr      r0, [r4]                 ; 02245BFC 000094e5
	add      r1, r5, #1               ; 02245C00 011085e2
	add      r0, r0, r5, lsl #2       ; 02245C04 050180e0
	add      r0, r0, #0xf00           ; 02245C08 0f0c80e2
	strh     r6, [r0, #0x38]          ; 02245C0C b863c0e1
	ldr      r0, [r4]                 ; 02245C10 000094e5
	lsl      r1, r1, #0x10            ; 02245C14 0118a0e1
	add      r0, r0, r5, lsl #2       ; 02245C18 050180e0
	add      r0, r0, #0xf00           ; 02245C1C 0f0c80e2
	strh     r7, [r0, #0x3a]          ; 02245C20 ba73c0e1
	asr      r5, r1, #0x10            ; 02245C24 4158a0e1
.loc_02245C28:
	add      r0, r6, #1               ; 02245C28 010086e2
	lsl      r0, r0, #0x10            ; 02245C2C 0008a0e1
	asr      r6, r0, #0x10            ; 02245C30 4068a0e1
	cmp      r6, #0x18                ; 02245C34 180056e3
	blt      Sub_02245BCC             ; 02245C38 e3ffffba
	mov      r0, r5                   ; 02245C3C 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02245C40 f880bde8
	.word    0x0225F900          ; 02245C44


Sub_02245C48::
; Leaf function (calls nothing)
; arm at 0x02245C48, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc, #0x28]          ; 02245C48 28c09fe5
	ldr      r3, [ip]                 ; 02245C4C 00309ce5
	add      r3, r3, r0, lsl #2       ; 02245C50 003183e0
	add      r3, r3, #0xf00           ; 02245C54 0f3c83e2
	ldrsh    r3, [r3, #0x38]          ; 02245C58 f833d3e1
	strh     r3, [r1]                 ; 02245C5C b030c1e1
	ldr      r1, [ip]                 ; 02245C60 00109ce5
	add      r0, r1, r0, lsl #2       ; 02245C64 000181e0
	add      r0, r0, #0xf00           ; 02245C68 0f0c80e2
	ldrsh    r0, [r0, #0x3a]          ; 02245C6C fa03d0e1
	strh     r0, [r2]                 ; 02245C70 b000c2e1
	bx       lr                       ; 02245C74 1eff2fe1
	.word    0x0225F900          ; 02245C78


Sub_02245C7C::
; General logic (not yet identified)
; arm at 0x02245C7C, 0x6C bytes
; calls: Sub_02245BA4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02245C7C 10402de9
	ldr      r4, [pc, #0x5c]          ; 02245C80 5c409fe5
	ldr      r0, [r4]                 ; 02245C84 000094e5
	add      r0, r0, #0xb00           ; 02245C88 0b0c80e2
	ldrsh    r0, [r0, #0xf0]          ; 02245C8C f00fd0e1
	cmp      r0, #0                   ; 02245C90 000050e3
	popne    {r4, pc}                 ; 02245C94 1080bd18
	bl       Sub_02245BA4             ; 02245C98 c1ffffeb
	ldr      r1, [r4]                 ; 02245C9C 001094e5
	add      r1, r1, #0xb00           ; 02245CA0 0b1c81e2
	strh     r0, [r1, #0xf2]          ; 02245CA4 b20fc1e1
	ldr      r0, [r4]                 ; 02245CA8 000094e5
	add      r0, r0, #0xb00           ; 02245CAC 0b0c80e2
	ldrsh    r1, [r0, #0xf2]          ; 02245CB0 f21fd0e1
	cmp      r1, #0                   ; 02245CB4 000051e3
	popeq    {r4, pc}                 ; 02245CB8 1080bd08
	mov      r1, #1                   ; 02245CBC 0110a0e3
	strh     r1, [r0, #0xf0]          ; 02245CC0 b01fc0e1
	ldr      r0, [r4]                 ; 02245CC4 000094e5
	mov      r1, #0                   ; 02245CC8 0010a0e3
	add      r0, r0, #0xb00           ; 02245CCC 0b0c80e2
	strh     r1, [r0, #0xf6]          ; 02245CD0 b61fc0e1
	ldr      r0, [r4]                 ; 02245CD4 000094e5
	add      r0, r0, #0xb00           ; 02245CD8 0b0c80e2
	strh     r1, [r0, #0xf8]          ; 02245CDC b81fc0e1
	pop      {r4, pc}                 ; 02245CE0 1080bde8
	.word    0x0225F900          ; 02245CE4


Sub_02245CE8::
; Leaf function (calls nothing)
; arm at 0x02245CE8, 0x40 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x34]          ; 02245CE8 34009fe5
	ldr      r0, [r0]                 ; 02245CEC 000090e5
	add      r0, r0, #0xb00           ; 02245CF0 0b0c80e2
	ldrsh    r1, [r0, #0xf0]          ; 02245CF4 f01fd0e1
	cmp      r1, #0                   ; 02245CF8 000051e3
	mvnne    r0, #1                   ; 02245CFC 0100e013
	bxne     lr                       ; 02245D00 1eff2f11
	ldrsh    r1, [r0, #0xf6]          ; 02245D04 f61fd0e1
	cmp      r1, #0                   ; 02245D08 000051e3
	mvnlt    r0, #0                   ; 02245D0C 0000e0b3
	ldrshge  r0, [r0, #0xf8]          ; 02245D10 f80fd0a1
	addge    r0, r1, r0               ; 02245D14 000081a0
	lslge    r0, r0, #0x10            ; 02245D18 0008a0a1
	asrge    r0, r0, #0x10            ; 02245D1C 4008a0a1
	bx       lr                       ; 02245D20 1eff2fe1
	.word    0x0225F900          ; 02245D24


BattleSub_02245D28::
; Leaf function (calls nothing)
; arm at 0x02245D28, 0x40 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02245D28 38402de9
	ldr      r4, [pc, #0x30]          ; 02245D2C 30409fe5
	mov      r5, #0                   ; 02245D30 0050a0e3
	ldr      r1, [r4]                 ; 02245D34 001094e5
	mov      r0, r5                   ; 02245D38 0500a0e1
	add      r2, r1, #0xbc0           ; 02245D3C 2f2d81e2
	mov      r1, #0xb                 ; 02245D40 0b10a0e3
	bl       Sub_020CA784             ; 02245D44 8e12faeb
	ldr      r0, [r4]                 ; 02245D48 000094e5
	add      r0, r0, #0xb00           ; 02245D4C 0b0c80e2
	strh     r5, [r0, #0xf0]          ; 02245D50 b05fc0e1
	ldr      r0, [r4]                 ; 02245D54 000094e5
	add      r0, r0, #0xb00           ; 02245D58 0b0c80e2
	strh     r5, [r0, #0xf2]          ; 02245D5C b25fc0e1
	pop      {r3, r4, r5, pc}         ; 02245D60 3880bde8
	.word    0x0225F900          ; 02245D64


Sub_02245D68::
; Leaf function (calls nothing)
; arm at 0x02245D68, 0x54 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02245D68 38402de9
	ldr      r4, [pc, #0x44]          ; 02245D6C 44409fe5
	mov      r5, #0                   ; 02245D70 0050a0e3
	ldr      r1, [r4]                 ; 02245D74 001094e5
	mov      r0, r5                   ; 02245D78 0500a0e1
	add      r2, r1, #0xbc0           ; 02245D7C 2f2d81e2
	mov      r1, #0xb                 ; 02245D80 0b10a0e3
	bl       Sub_020CA888             ; 02245D84 bf12faeb
	ldr      r1, [r4]                 ; 02245D88 001094e5
	ldrb     r0, [r1, #0xbbc]         ; 02245D8C bc0bd1e5
	cmp      r0, #0                   ; 02245D90 000050e3
	popeq    {r3, r4, r5, pc}         ; 02245D94 3880bd08
	add      r0, r1, #0xb20           ; 02245D98 b20e81e2
	bl       Sub_020892D0             ; 02245D9C 4b0df9eb
	ldr      r0, [r4]                 ; 02245DA0 000094e5
	add      r0, r0, #0xb20           ; 02245DA4 b20e80e2
	bl       GfxResourceFree          ; 02245DA8 1a0df9eb
	ldr      r0, [r4]                 ; 02245DAC 000094e5
	strb     r5, [r0, #0xbbc]         ; 02245DB0 bc5bc0e5
	pop      {r3, r4, r5, pc}         ; 02245DB4 3880bde8
	.byte    0x00                ; 02245DB8
	.byte    0xF9                ; 02245DB9
	.hword   0x0225              ; 02245DBA


Sub_02245DBC::
; Uses multiply instructions
; Contains a loop
; arm at 0x02245DBC, 0x144 bytes
; calls: Sub_0223EDBC, Sub_02245F00
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02245DBC f84f2de9
	sub      sp, sp, #0x28            ; 02245DC0 28d04de2
	; ptr 0x0225F140
	ldr      r4, [pc, #0x178]         ; 02245DC4 78419fe5
	add      r3, sp, #8               ; 02245DC8 08308de2
	mov      r2, #0xe                 ; 02245DCC 0e20a0e3
.loc_02245DD0:
	ldrb     r0, [r4, #1]             ; 02245DD0 0100d4e5
	ldrb     r1, [r4], #2             ; 02245DD4 0210d4e4
	subs     r2, r2, #1               ; 02245DD8 012052e2
	strb     r0, [r3, #1]             ; 02245DDC 0100c3e5
	strb     r1, [r3], #2             ; 02245DE0 0210c3e4
	bne      .loc_02245DD0            ; 02245DE4 f9ffff1a
	ldr      r0, [pc, #0x158]         ; 02245DE8 58019fe5
	ldrb     r1, [r4]                 ; 02245DEC 0010d4e5
	ldr      r2, [r0]                 ; 02245DF0 002090e5
	strb     r1, [r3]                 ; 02245DF4 0010c3e5
	add      r0, r2, #0xb00           ; 02245DF8 0b0c82e2
	ldrsh    sl, [r0, #0xf2]          ; 02245DFC f2afd0e1
	add      r0, r2, #0xb20           ; 02245E00 b20e82e2
	cmp      sl, #9                   ; 02245E04 09005ae3
	movgt    sl, #9                   ; 02245E08 09a0a0c3
	bl       Sub_020892D0             ; 02245E0C 2f0df9eb
	cmp      sl, #0                   ; 02245E10 00005ae3
	mov      sb, #0                   ; 02245E14 0090a0e3
	addle    sp, sp, #0x28            ; 02245E18 28d08dd2
	pople    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245E1C f88fbdd8
	ldr      fp, [pc, #0x124]         ; 02245E20 24b19fe5
	ldr      r4, [pc, #0x11c]         ; 02245E24 1c419fe5
	mvn      r6, #0                   ; 02245E28 0060e0e3
	add      r5, sp, #8               ; 02245E2C 08508de2
.loc_02245E30:
	ldr      r1, [r4]                 ; 02245E30 001094e5
	add      r0, r1, #0xb00           ; 02245E34 0b0c81e2
	ldrsh    r0, [r0, #0xf8]          ; 02245E38 f80fd0e1
	add      r0, sb, r0               ; 02245E3C 000089e0
	add      r0, r1, r0, lsl #2       ; 02245E40 000181e0
	add      r0, r0, #0xf00           ; 02245E44 0f0c80e2
	ldrsh    r0, [r0, #0x38]          ; 02245E48 f803d0e1
	bl       Sub_0223EDBC             ; 02245E4C dae3ffeb
	ldr      r8, [r4]                 ; 02245E50 008094e5
	lsl      r7, sb, #4               ; 02245E54 0972a0e1
	str      r6, [sp]                 ; 02245E58 00608de5
	str      r0, [sp, #4]             ; 02245E5C 04008de5
	add      r0, r8, #0xb20           ; 02245E60 b20e88e2
	mov      r1, #0x40                ; 02245E64 4010a0e3
	add      r2, r7, #0x10            ; 02245E68 102087e2
	mov      r3, #0                   ; 02245E6C 0030a0e3
	bl       Sub_0208927C             ; 02245E70 010df9eb
	add      r0, r8, #0xb20           ; 02245E74 b20e88e2
	bl       Sub_020892A4             ; 02245E78 090df9eb
	ldr      r8, [r4]                 ; 02245E7C 008094e5
	mov      r2, #0xa                 ; 02245E80 0a20a0e3
	add      r0, r8, #0xb00           ; 02245E84 0b0c88e2
	ldrsh    r0, [r0, #0xf8]          ; 02245E88 f80fd0e1
	add      r0, sb, r0               ; 02245E8C 000089e0
	add      r0, r8, r0, lsl #2       ; 02245E90 000188e0
	add      r0, r0, #0xf00           ; 02245E94 0f0c80e2
	ldrsh    r1, [r0, #0x3a]          ; 02245E98 fa13d0e1
	smull    r0, r3, fp, r1           ; 02245E9C 9b01c3e0
	lsr      r0, r1, #0x1f            ; 02245EA0 a10fa0e1
	add      r3, r0, r3, asr #2       ; 02245EA4 433180e0
	smull    r3, ip, r2, r3           ; 02245EA8 9233cce0
	sub      r3, r1, r3               ; 02245EAC 033041e0
	lsl      r2, r3, #1               ; 02245EB0 8320a0e1
	cmp      r1, #9                   ; 02245EB4 090051e3
	ldrsb    r2, [r5, r2]             ; 02245EB8 d22095e1
	add      r3, r5, r3, lsl #1       ; 02245EBC 833085e0
	ldrsble  r1, [sp, #0x1c]          ; 02245EC0 dc11ddd1
	strb     r2, [sp, #0x22]          ; 02245EC4 2220cde5
	ldrsb    r2, [r3, #1]             ; 02245EC8 d120d3e1
	ldrsble  r0, [sp, #0x1d]          ; 02245ECC dd01ddd1
	strb     r2, [sp, #0x23]          ; 02245ED0 2320cde5
	strble   r1, [sp, #0x20]          ; 02245ED4 2010cdd5
	strble   r0, [sp, #0x21]          ; 02245ED8 2100cdd5
	ble      Sub_02245F00             ; 02245EDC 070000da
	smull    r1, r2, fp, r1           ; 02245EE0 9b11c2e0
	add      r2, r0, r2, asr #2       ; 02245EE4 422180e0
	lsl      r0, r2, #1               ; 02245EE8 8200a0e1
	ldrsb    r0, [r5, r0]             ; 02245EEC d00095e1
	add      r1, r5, r2, lsl #1       ; 02245EF0 821085e0
	strb     r0, [sp, #0x20]          ; 02245EF4 2000cde5
	ldrsb    r0, [r1, #1]             ; 02245EF8 d100d1e1
	strb     r0, [sp, #0x21]          ; 02245EFC 2100cde5


Sub_02245F00::
; Leaf function (calls nothing)
; arm at 0x02245F00, 0x50 bytes
; called from 1 known site(s)
	.arm
	str      r6, [sp]                 ; 02245F00 00608de5
	add      r0, sp, #0x1e            ; 02245F04 1e008de2
	str      r0, [sp, #4]             ; 02245F08 04008de5
	add      r2, r7, #0x10            ; 02245F0C 102087e2
	add      r0, r8, #0xb20           ; 02245F10 b20e88e2
	mov      r1, #0xa8                ; 02245F14 a810a0e3
	mov      r3, #0                   ; 02245F18 0030a0e3
	bl       Sub_0208927C             ; 02245F1C d60cf9eb
	add      r0, r8, #0xb20           ; 02245F20 b20e88e2
	bl       Sub_020892A4             ; 02245F24 de0cf9eb
	add      r0, sb, #1               ; 02245F28 010089e2
	lsl      r0, r0, #0x10            ; 02245F2C 0008a0e1
	cmp      sl, r0, asr #16          ; 02245F30 40085ae1
	asr      sb, r0, #0x10            ; 02245F34 4098a0e1
	bgt      .loc_02245E30            ; 02245F38 bcffffca
	add      sp, sp, #0x28            ; 02245F3C 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245F40 f88fbde8
	.word    0x0225F140          ; 02245F44
	.word    0x0225F900          ; 02245F48
	.word    0x66666667          ; 02245F4C


Sub_02245F50::
; Leaf function (calls nothing)
; arm at 0x02245F50, 0xDE4 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02245F50 f04f2de9
	sub      sp, sp, #0x74            ; 02245F54 74d04de2
	mov      r0, #0                   ; 02245F58 0000a0e3
	ldr      r4, [pc, #0xdc0]         ; 02245F5C c04d9fe5
	str      r0, [sp, #0x14]          ; 02245F60 14008de5
	ldr      r1, [r4]                 ; 02245F64 001094e5
	mov      sl, r0                   ; 02245F68 00a0a0e1
	add      r2, r1, #0xb00           ; 02245F6C 0b2c81e2
	ldrsh    r0, [r2, #0xf0]          ; 02245F70 f00fd2e1
	mov      r6, sl                   ; 02245F74 0a60a0e1
	mov      r5, #0                   ; 02245F78 0050a0e3
	cmp      r0, #0                   ; 02245F7C 000050e3
	addeq    sp, sp, #0x74            ; 02245F80 74d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02245F84 f08fbd08
	cmp      r0, #4                   ; 02245F88 040050e3
	addls    pc, pc, r0, lsl #2       ; 02245F8C 00f18f90
	b        .loc_02246D1C            ; 02245F90 610300ea
	.word    0xEA000360          ; 02245F94
	.word    0xEA000002          ; 02245F98
	.word    0xEA0000B4          ; 02245F9C
	.word    0xEA000103          ; 02245FA0
	.word    0xEA0002F9          ; 02245FA4
	.word    0xE2811C01          ; 02245FA8
	.word    0xE1A0000A          ; 02245FAC
	.word    0xE1C10AB8          ; 02245FB0
	.word    0xE5940000          ; 02245FB4
	.word    0xE3A0B001          ; 02245FB8
	.word    0xE2800C0B          ; 02245FBC
	.word    0xE1D0AFF2          ; 02245FC0
	.word    0xE59F4D58          ; 02245FC4
	.word    0xE3A09000          ; 02245FC8
	.word    0xE35A0009          ; 02245FCC
	.word    0xC3A0A009          ; 02245FD0
	.word    0xE35A0000          ; 02245FD4
	.word    0xDA000023          ; 02245FD8
	.word    0xE3A08D05          ; 02245FDC
	.word    0xE28D7020          ; 02245FE0
	.word    0xE3A0600E          ; 02245FE4
	.word    0xE58D8000          ; 02245FE8
	.word    0xE1A00007          ; 02245FEC
	.word    0xE1A01006          ; 02245FF0
	.word    0xE1A0200B          ; 02245FF4
	.word    0xE1A03005          ; 02245FF8
	.word    0xE58D8004          ; 02245FFC
	.word    0xEBFA11E9          ; 02246000
	.word    0xE88D00A0          ; 02246004
	.word    0xE5940000          ; 02246008
	.word    0xE59F1D14          ; 0224600C
	.word    0xE2800D2F          ; 02246010
	.word    0xE0800109          ; 02246014
	.word    0xE1A02005          ; 02246018
	.word    0xE3A03009          ; 0224601C
	.word    0xEBFA11EB          ; 02246020
	.word    0xE5941000          ; 02246024
	.word    0xE2810C0B          ; 02246028
	.word    0xE1D00FF8          ; 0224602C
	.word    0xE0890000          ; 02246030
	.word    0xE0810100          ; 02246034
	.word    0xE2800C0F          ; 02246038
	.word    0xE1D003F8          ; 0224603C
	.word    0xEBFFE394          ; 02246040
	.word    0xE1A01080          ; 02246044
	.word    0xE5940000          ; 02246048
	.word    0xE2800D2F          ; 0224604C
	.word    0xE0800109          ; 02246050
	.word    0xEBFA1235          ; 02246054
	.word    0xE2890001          ; 02246058
	.word    0xE1A00800          ; 0224605C
	.word    0xE15A0840          ; 02246060
	.word    0xE1A09840          ; 02246064
	.word    0xCAFFFFDE          ; 02246068
	.word    0xE3A0A080          ; 0224606C
	.word    0xE28D9020          ; 02246070
	.word    0xE3A0B00E          ; 02246074
	.word    0xE3A08001          ; 02246078
	.word    0xE3A07000          ; 0224607C
	.word    0xE58DA000          ; 02246080
	.word    0xE3A04010          ; 02246084
	.word    0xE1A00009          ; 02246088
	.word    0xE1A0100B          ; 0224608C
	.word    0xE1A02008          ; 02246090
	.word    0xE1A03007          ; 02246094
	.word    0xE58D4004          ; 02246098
	.word    0xEBFA11C2          ; 0224609C
	.word    0xE59F6C84          ; 022460A0
	.word    0xE3A05009          ; 022460A4
	.word    0xE59F4C74          ; 022460A8
	.word    0xE88D0280          ; 022460AC
	.word    0xE5940000          ; 022460B0
	.word    0xE1A01006          ; 022460B4
	.word    0xE2800FF9          ; 022460B8
	.word    0xE2800B02          ; 022460BC
	.word    0xE1A02007          ; 022460C0
	.word    0xE1A03005          ; 022460C4
	.word    0xEBFA11C1          ; 022460C8
	.word    0xE58DA000          ; 022460CC
	.word    0xE3A000A0          ; 022460D0
	.word    0xE58D0004          ; 022460D4
	.word    0xE1A00009          ; 022460D8
	.word    0xE1A0100B          ; 022460DC
	.word    0xE1A02008          ; 022460E0
	.word    0xE1A03007          ; 022460E4
	.word    0xEBFA11AF          ; 022460E8
	.word    0xE88D0280          ; 022460EC
	.word    0xE5940000          ; 022460F0
	.word    0xE1A03005          ; 022460F4
	.word    0xE2800FFA          ; 022460F8
	.word    0xE2861001          ; 022460FC
	.word    0xE2800B02          ; 02246100
	.word    0xE1A02007          ; 02246104
	.word    0xEBFA11B1          ; 02246108
	.word    0xE5940000          ; 0224610C
	.word    0xE1A01007          ; 02246110
	.word    0xE2800FF9          ; 02246114
	.word    0xE2800B02          ; 02246118
	.word    0xEBFA1210          ; 0224611C
	.word    0xE5940000          ; 02246120
	.word    0xE1A01007          ; 02246124
	.word    0xE2800FFA          ; 02246128
	.word    0xE2800B02          ; 0224612C
	.word    0xEBFA120B          ; 02246130
	.word    0xE5940000          ; 02246134
	.word    0xE1A01008          ; 02246138
	.word    0xE2800FF9          ; 0224613C
	.word    0xE2800B02          ; 02246140
	.word    0xEBFA11F9          ; 02246144
	.word    0xE5940000          ; 02246148
	.word    0xE1A01008          ; 0224614C
	.word    0xE2800FFA          ; 02246150
	.word    0xE2800B02          ; 02246154
	.word    0xEBFA11F4          ; 02246158
	.word    0xE3A00D05          ; 0224615C
	.word    0xE58D0000          ; 02246160
	.word    0xE58D0004          ; 02246164
	.word    0xE1A0100B          ; 02246168
	.word    0xE1A00009          ; 0224616C
	.word    0xE1A02008          ; 02246170
	.word    0xE1A03007          ; 02246174
	.word    0xEBFA118B          ; 02246178
	.word    0xE88D0280          ; 0224617C
	.word    0xE5940000          ; 02246180
	.word    0xE286101C          ; 02246184
	.word    0xE2800FFB          ; 02246188
	.word    0xE1A02007          ; 0224618C
	.word    0xE2800B02          ; 02246190
	.word    0xE3A0300A          ; 02246194
	.word    0xEBFA118D          ; 02246198
	.word    0xE5942000          ; 0224619C
	.word    0xE28D5044          ; 022461A0
	.word    0xE5C28BBC          ; 022461A4
	.word    0xE1A01007          ; 022461A8
	.word    0xE1A00005          ; 022461AC
	.word    0xE3A02030          ; 022461B0
	.word    0xEBF70773          ; 022461B4
	.word    0xE5940000          ; 022461B8
	.word    0xE3A06003          ; 022461BC
	.word    0xE3A03020          ; 022461C0
	.word    0xE3A02018          ; 022461C4
	.word    0xE1A01005          ; 022461C8
	.word    0xE2800EB2          ; 022461CC
	.word    0xE58D7044          ; 022461D0
	.word    0xE58D7048          ; 022461D4
	.word    0xE58D704C          ; 022461D8
	.word    0xE58D8050          ; 022461DC
	.word    0xE58D7054          ; 022461E0
	.word    0xE58D6058          ; 022461E4
	.word    0xE58D705C          ; 022461E8
	.word    0xE58D8060          ; 022461EC
	.word    0xE1CD36B4          ; 022461F0
	.word    0xE1CD26B6          ; 022461F4
	.word    0xE1CD76B8          ; 022461F8
	.word    0xE1CD76BA          ; 022461FC
	.word    0xE1CD76BC          ; 02246200
	.word    0xEBF90B14          ; 02246204
	.word    0xE5940000          ; 02246208
	.word    0xE3A02C01          ; 0224620C
	.word    0xE2800C0B          ; 02246210
	.word    0xE1C07FB6          ; 02246214
	.word    0xE5940000          ; 02246218
	.word    0xE26210FF          ; 0224621C
	.word    0xE2800C0B          ; 02246220
	.word    0xE1D03FF0          ; 02246224
	.word    0xE2833001          ; 02246228
	.word    0xE1C03FB0          ; 0224622C
	.word    0xE5940000          ; 02246230
	.word    0xE2800C0B          ; 02246234
	.word    0xE1C02FB4          ; 02246238
	.word    0xE5940000          ; 0224623C
	.word    0xE2800C0B          ; 02246240
	.word    0xE1C01FBA          ; 02246244
	.word    0xEBFFFEDB          ; 02246248
	.word    0xE5941000          ; 0224624C
	.word    0xE1A00007          ; 02246250
	.word    0xE2811C0B          ; 02246254
	.word    0xE1D12FF4          ; 02246258
	.word    0xE1A01007          ; 0224625C
	.word    0xE1A03007          ; 02246260
	.word    0xE2622000          ; 02246264
	.word    0xEBF8E638          ; 02246268
	.word    0xE28DD074          ; 0224626C
	.word    0xE8BD8FF0          ; 02246270
	.word    0xE1D20FF4          ; 02246274
	.word    0xE59F4AA4          ; 02246278
	.word    0xE3500000          ; 0224627C
	.word    0x12400010          ; 02246280
	.word    0x11C20FB4          ; 02246284
	.word    0xE5941000          ; 02246288
	.word    0xE3A00000          ; 0224628C
	.word    0xE2811C0B          ; 02246290
	.word    0xE1D12FF4          ; 02246294
	.word    0xE1A01000          ; 02246298
	.word    0xE1A03000          ; 0224629C
	.word    0xE2622000          ; 022462A0
	.word    0xEBF8E629          ; 022462A4
	.word    0xE5940000          ; 022462A8
	.word    0xE3A06000          ; 022462AC
	.word    0xE2800C0B          ; 022462B0
	.word    0xE1D05FF2          ; 022462B4
	.word    0xE3550009          ; 022462B8
	.word    0xC3A05009          ; 022462BC
	.word    0xE3550000          ; 022462C0
	.word    0xDA00000D          ; 022462C4
	.word    0xE5943000          ; 022462C8
	.word    0xE1A02206          ; 022462CC
	.word    0xE2830C0B          ; 022462D0
	.word    0xE1D01FF4          ; 022462D4
	.word    0xE2830D2F          ; 022462D8
	.word    0xE0800106          ; 022462DC
	.word    0xE2811080          ; 022462E0
	.word    0xE2822018          ; 022462E4
	.word    0xEBFA117F          ; 022462E8
	.word    0xE2860001          ; 022462EC
	.word    0xE1A00800          ; 022462F0
	.word    0xE1550840          ; 022462F4
	.word    0xE1A06840          ; 022462F8
	.word    0xCAFFFFF1          ; 022462FC
	.word    0xE5943000          ; 02246300
	.word    0xE3A02010          ; 02246304
	.word    0xE2830C0B          ; 02246308
	.word    0xE1D01FF4          ; 0224630C
	.word    0xE2830FF9          ; 02246310
	.word    0xE2800B02          ; 02246314
	.word    0xE2811080          ; 02246318
	.word    0xEBFA1172          ; 0224631C
	.word    0xE5943000          ; 02246320
	.word    0xE3A020A0          ; 02246324
	.word    0xE2830C0B          ; 02246328
	.word    0xE1D01FF4          ; 0224632C
	.word    0xE2830FFA          ; 02246330
	.word    0xE2800B02          ; 02246334
	.word    0xE2811080          ; 02246338
	.word    0xEBFA116A          ; 0224633C
	.word    0xE5943000          ; 02246340
	.word    0xE3A020A8          ; 02246344
	.word    0xE2830C0B          ; 02246348
	.word    0xE1D01FF4          ; 0224634C
	.word    0xE2830FFB          ; 02246350
	.word    0xE2800B02          ; 02246354
	.word    0xE28110C0          ; 02246358
	.word    0xEBFA1162          ; 0224635C
	.word    0xE5940000          ; 02246360
	.word    0xE2800C0B          ; 02246364
	.word    0xE1D01FF4          ; 02246368
	.word    0xE3510000          ; 0224636C
	.word    0x128DD074          ; 02246370
	.word    0x18BD8FF0          ; 02246374
	.word    0xE1D01FF0          ; 02246378
	.word    0xE2811001          ; 0224637C
	.word    0xE1C01FB0          ; 02246380
	.word    0xE5942000          ; 02246384
	.word    0xE2820C0B          ; 02246388
	.word    0xE1D01FF6          ; 0224638C
	.word    0xE1D00FF8          ; 02246390
	.word    0xE0810000          ; 02246394
	.word    0xE0820100          ; 02246398
	.word    0xE2800C0F          ; 0224639C
	.word    0xE1D003F8          ; 022463A0
	.word    0xEBFFE289          ; 022463A4
	.word    0xEBFFD69A          ; 022463A8
	.word    0xE28DD074          ; 022463AC
	.word    0xE8BD8FF0          ; 022463B0
	.word    0xE1D28FF2          ; 022463B4
	.word    0xE59F4964          ; 022463B8
	.word    0xE3580009          ; 022463BC
	.word    0xDA000018          ; 022463C0
	.word    0xE1D20FF8          ; 022463C4
	.word    0xE3A08009          ; 022463C8
	.word    0xE3500000          ; 022463CC
	.word    0xE2810FF9          ; 022463D0
	.word    0x0A000002          ; 022463D4
	.word    0xE2800B02          ; 022463D8
	.word    0xE3A01001          ; 022463DC
	.word    0xEA000001          ; 022463E0
	.word    0xE1A0100A          ; 022463E4
	.word    0xE2800B02          ; 022463E8
	.word    0xEBFA115C          ; 022463EC
	.word    0xE5942000          ; 022463F0
	.word    0xE2820C0B          ; 022463F4
	.word    0xE1D01FF8          ; 022463F8
	.word    0xE1D00FF2          ; 022463FC
	.word    0xE2811008          ; 02246400
	.word    0xE2400001          ; 02246404
	.word    0xE1510000          ; 02246408
	.word    0xE2820FFA          ; 0224640C
	.word    0xE2800B02          ; 02246410
	.word    0x1A000001          ; 02246414
	.word    0xE3A01000          ; 02246418
	.word    0xEA000000          ; 0224641C
	.word    0xE3A01001          ; 02246420
	.word    0xEBFA114E          ; 02246424
	.word    0xE3A00000          ; 02246428
	.word    0xE58D000C          ; 0224642C
	.word    0xE58D0010          ; 02246430
	.word    0xE59D900C          ; 02246434
	.word    0xE3580000          ; 02246438
	.word    0xDA000031          ; 0224643C
	.word    0xE3E0B000          ; 02246440
	.word    0xE1A00209          ; 02246444
	.word    0xE2807018          ; 02246448
	.word    0xE1A01807          ; 0224644C
	.word    0xE58D5000          ; 02246450
	.word    0xE3A00080          ; 02246454
	.word    0xE1A01841          ; 02246458
	.word    0xE3A02090          ; 0224645C
	.word    0xE3A03010          ; 02246460
	.word    0xE58D5004          ; 02246464
	.word    0xEBFFE3CD          ; 02246468
	.word    0xE3500000          ; 0224646C
	.word    0x0A000007          ; 02246470
	.word    0xE5940000          ; 02246474
	.word    0xE2800C0B          ; 02246478
	.word    0xE1D01FF6          ; 0224647C
	.word    0xE1510009          ; 02246480
	.word    0x01D00FFA          ; 02246484
	.word    0x0150000B          ; 02246488
	.word    0x03A00001          ; 0224648C
	.word    0x058D0010          ; 02246490
	.word    0xE1A00807          ; 02246494
	.word    0xE1A01840          ; 02246498
	.word    0xE58D5000          ; 0224649C
	.word    0xE3A00002          ; 022464A0
	.word    0xE58D0004          ; 022464A4
	.word    0xE3A00080          ; 022464A8
	.word    0xE3A02090          ; 022464AC
	.word    0xE3A03010          ; 022464B0
	.word    0xEBFFE3BA          ; 022464B4
	.word    0xE3500000          ; 022464B8
	.word    0x15940000          ; 022464BC
	.word    0x12800C0B          ; 022464C0
	.word    0x11D01FF6          ; 022464C4
	.word    0x11510009          ; 022464C8
	.word    0x0A000008          ; 022464CC
	.word    0xE1C09FB6          ; 022464D0
	.word    0xE1A00005          ; 022464D4
	.word    0xEBF9173D          ; 022464D8
	.word    0xE2860001          ; 022464DC
	.word    0xE1A00800          ; 022464E0
	.word    0xE1A06840          ; 022464E4
	.word    0xE5940000          ; 022464E8
	.word    0xE2800C0B          ; 022464EC
	.word    0xE1C09FBA          ; 022464F0
	.word    0xE2890001          ; 022464F4
	.word    0xE1A00800          ; 022464F8
	.word    0xE1580840          ; 022464FC
	.word    0xE1A09840          ; 02246500
	.word    0xCAFFFFCE          ; 02246504
	.word    0xE59F4814          ; 02246508
	.word    0xE3A07000          ; 0224650C
	.word    0xE5940000          ; 02246510
	.word    0xE2800C0B          ; 02246514
	.word    0xE1D00FFA          ; 02246518
	.word    0xE3500000          ; 0224651C
	.word    0xBA000005          ; 02246520
	.word    0xEBF8D38D          ; 02246524
	.word    0xE3500000          ; 02246528
	.word    0x05940000          ; 0224652C
	.word    0x03E01000          ; 02246530
	.word    0x02800C0B          ; 02246534
	.word    0x01C01FBA          ; 02246538
	.word    0xE3A09010          ; 0224653C
	.word    0xE3A04080          ; 02246540
	.word    0xE1A00004          ; 02246544
	.word    0xE1A02009          ; 02246548
	.word    0xE1A03009          ; 0224654C
	.word    0xE58D7000          ; 02246550
	.word    0xE3A05001          ; 02246554
	.word    0xE3A01008          ; 02246558
	.word    0xE58D5004          ; 0224655C
	.word    0xEBFFE38F          ; 02246560
	.word    0xE3500000          ; 02246564
	.word    0x0A000012          ; 02246568
	.word    0xE59F47B0          ; 0224656C
	.word    0xE5940000          ; 02246570
	.word    0xE2802C0B          ; 02246574
	.word    0xE1D20FF8          ; 02246578
	.word    0xE3500000          ; 0224657C
	.word    0x0A00002B          ; 02246580
	.word    0xE2403001          ; 02246584
	.word    0xE28A0001          ; 02246588
	.word    0xE1A01800          ; 0224658C
	.word    0xE1A00007          ; 02246590
	.word    0xE1C23FB8          ; 02246594
	.word    0xE1A0A841          ; 02246598
	.word    0xEBF9170C          ; 0224659C
	.word    0xE5940000          ; 022465A0
	.word    0xE2861001          ; 022465A4
	.word    0xE2800C0B          ; 022465A8
	.word    0xE1A01801          ; 022465AC
	.word    0xE1C07FB6          ; 022465B0
	.word    0xEA00001D          ; 022465B4
	.word    0xE58D7000          ; 022465B8
	.word    0xE1A00004          ; 022465BC
	.word    0xE1A02009          ; 022465C0
	.word    0xE1A03009          ; 022465C4
	.word    0xE3A010A8          ; 022465C8
	.word    0xE58D5004          ; 022465CC
	.word    0xEBFFE373          ; 022465D0
	.word    0xE3500000          ; 022465D4
	.word    0x0A000015          ; 022465D8
	.word    0xE59F4740          ; 022465DC
	.word    0xE5940000          ; 022465E0
	.word    0xE2802C0B          ; 022465E4
	.word    0xE1D20FF2          ; 022465E8
	.word    0xE1D21FF8          ; 022465EC
	.word    0xE0400008          ; 022465F0
	.word    0xE1510000          ; 022465F4
	.word    0xAA00000D          ; 022465F8
	.word    0xE2813001          ; 022465FC
	.word    0xE28A0001          ; 02246600
	.word    0xE1A01800          ; 02246604
	.word    0xE1A00007          ; 02246608
	.word    0xE1C23FB8          ; 0224660C
	.word    0xE1A0A841          ; 02246610
	.word    0xEBF916EE          ; 02246614
	.word    0xE5942000          ; 02246618
	.word    0xE2860001          ; 0224661C
	.word    0xE1A01800          ; 02246620
	.word    0xE2483001          ; 02246624
	.word    0xE2820C0B          ; 02246628
	.word    0xE1C03FB6          ; 0224662C
	.word    0xE1A06841          ; 02246630
	.word    0xE3A00001          ; 02246634
	.word    0xE58D0000          ; 02246638
	.word    0xE3A01000          ; 0224663C
	.word    0xE58D1004          ; 02246640
	.word    0xE59F06D8          ; 02246644
	.word    0xE3A010A8          ; 02246648
	.word    0xE5900000          ; 0224664C
	.word    0xE3A02038          ; 02246650
	.word    0xE2800C0B          ; 02246654
	.word    0xE1D00FF4          ; 02246658
	.word    0xE3A03010          ; 0224665C
	.word    0xE28000C0          ; 02246660
	.word    0xE1A00800          ; 02246664
	.word    0xE1A00840          ; 02246668
	.word    0xEBFFE34C          ; 0224666C
	.word    0xE3500000          ; 02246670
	.word    0x159D000C          ; 02246674
	.word    0xE59F56A4          ; 02246678
	.word    0x12800001          ; 0224667C
	.word    0x11A00800          ; 02246680
	.word    0x11A00840          ; 02246684
	.word    0x158D000C          ; 02246688
	.word    0xEBF8CF53          ; 0224668C
	.word    0xE3100040          ; 02246690
	.word    0x0A000022          ; 02246694
	.word    0xE5950000          ; 02246698
	.word    0xE2863001          ; 0224669C
	.word    0xE2802C0B          ; 022466A0
	.word    0xE1D21FF6          ; 022466A4
	.word    0xE1A00803          ; 022466A8
	.word    0xE1A06840          ; 022466AC
	.word    0xE3510000          ; 022466B0
	.word    0x0A000003          ; 022466B4
	.word    0xE2411001          ; 022466B8
	.word    0xE3A00000          ; 022466BC
	.word    0xE1C21FB6          ; 022466C0
	.word    0xEA0000E5          ; 022466C4
	.word    0xE1D21FF8          ; 022466C8
	.word    0xE3510000          ; 022466CC
	.word    0x0A000002          ; 022466D0
	.word    0xE28A0001          ; 022466D4
	.word    0xE2413001          ; 022466D8
	.word    0xEA000026          ; 022466DC
	.word    0xEBF8CF36          ; 022466E0
	.word    0xE3100040          ; 022466E4
	.word    0x0A0000DD          ; 022466E8
	.word    0xE5950000          ; 022466EC
	.word    0xE28A1001          ; 022466F0
	.word    0xE2482001          ; 022466F4
	.word    0xE2800C0B          ; 022466F8
	.word    0xE1C02FB6          ; 022466FC
	.word    0xE5950000          ; 02246700
	.word    0xE1A02801          ; 02246704
	.word    0xE2801C0B          ; 02246708
	.word    0xE1D13FF2          ; 0224670C
	.word    0xE3A00000          ; 02246710
	.word    0xE1A0A842          ; 02246714
	.word    0xE0432008          ; 02246718
	.word    0xE1C12FB8          ; 0224671C
	.word    0xEAFFFFE7          ; 02246720
	.word    0xEBF8CF2D          ; 02246724
	.word    0xE3100080          ; 02246728
	.word    0x0A000025          ; 0224672C
	.word    0xE5950000          ; 02246730
	.word    0xE2861001          ; 02246734
	.word    0xE2802C0B          ; 02246738
	.word    0xE1D23FF6          ; 0224673C
	.word    0xE1A00801          ; 02246740
	.word    0xE2481001          ; 02246744
	.word    0xE1530001          ; 02246748
	.word    0xE1A06840          ; 0224674C
	.word    0xAA000001          ; 02246750
	.word    0xE2831001          ; 02246754
	.word    0xEAFFFFD7          ; 02246758
	.word    0xE1D21FF8          ; 0224675C
	.word    0xE1D20FF2          ; 02246760
	.word    0xE0813003          ; 02246764
	.word    0xE2400001          ; 02246768
	.word    0xE1530000          ; 0224676C
	.word    0xAA000006          ; 02246770
	.word    0xE28A0001          ; 02246774
	.word    0xE2813001          ; 02246778
	.word    0xE1A01800          ; 0224677C
	.word    0xE3A00000          ; 02246780
	.word    0xE1C23FB8          ; 02246784
	.word    0xE1A0A841          ; 02246788
	.word    0xEAFFFFCC          ; 0224678C
	.word    0xEBF8CF0A          ; 02246790
	.word    0xE3100080          ; 02246794
	.word    0x0A0000B1          ; 02246798
	.word    0xE5950000          ; 0224679C
	.word    0xE28A2001          ; 022467A0
	.word    0xE2801C0B          ; 022467A4
	.word    0xE3A00000          ; 022467A8
	.word    0xE1C10FB6          ; 022467AC
	.word    0xE5951000          ; 022467B0
	.word    0xE1A02802          ; 022467B4
	.word    0xE2811C0B          ; 022467B8
	.word    0xE1C10FB8          ; 022467BC
	.word    0xE1A0A842          ; 022467C0
	.word    0xEAFFFFBE          ; 022467C4
	.word    0xEBF8CEFC          ; 022467C8
	.word    0xE3100001          ; 022467CC
	.word    0x1A000002          ; 022467D0
	.word    0xE59D0010          ; 022467D4
	.word    0xE3500000          ; 022467D8
	.word    0x0A000090          ; 022467DC
	.word    0xE28D4018          ; 022467E0
	.word    0xE1A00004          ; 022467E4
	.word    0xEB00284D          ; 022467E8
	.word    0xE5952000          ; 022467EC
	.word    0xE3A05000          ; 022467F0
	.word    0xE2820C0B          ; 022467F4
	.word    0xE1D01FF6          ; 022467F8
	.word    0xE1D00FF8          ; 022467FC
	.word    0xE0810000          ; 02246800
	.word    0xE0820100          ; 02246804
	.word    0xE2800C0F          ; 02246808
	.word    0xE1D003F8          ; 0224680C
	.word    0xEBFFE19B          ; 02246810
	.word    0xE3500009          ; 02246814
	.word    0x8A000074          ; 02246818
	.word    0xE59F250C          ; 0224681C
	.word    0xE3A01F45          ; 02246820
	.word    0xE08FF100          ; 02246824
	.word    0xE1A00000          ; 02246828
	.word    0xEA00006F          ; 0224682C
	.word    0xEA00006E          ; 02246830
	.word    0xEA00006D          ; 02246834
	.word    0xEA000023          ; 02246838
	.word    0xEA000013          ; 0224683C
	.word    0xEA000030          ; 02246840
	.word    0xEA00003E          ; 02246844
	.word    0xEA00004C          ; 02246848
	.word    0xEA000067          ; 0224684C
	.word    0xEAFFFFFF          ; 02246850
	.word    0xE1A07005          ; 02246854
	.word    0xE19430D7          ; 02246858
	.word    0xE3530000          ; 0224685C
	.word    0xA0202193          ; 02246860
	.word    0xA5D00074          ; 02246864
	.word    0xA3500003          ; 02246868
	.word    0x02850001          ; 0224686C
	.word    0x01A00800          ; 02246870
	.word    0x01A05840          ; 02246874
	.word    0xE2870001          ; 02246878
	.word    0xE1A00800          ; 0224687C
	.word    0xE1A07840          ; 02246880
	.word    0xE3570005          ; 02246884
	.word    0xBAFFFFF2          ; 02246888
	.word    0xEA00005A          ; 0224688C
	.word    0xE1A07005          ; 02246890
	.word    0xE19430D7          ; 02246894
	.word    0xE3530000          ; 02246898
	.word    0xA0202193          ; 0224689C
	.word    0xA5D00074          ; 022468A0
	.word    0xA3500004          ; 022468A4
	.word    0x02850001          ; 022468A8
	.word    0x01A00800          ; 022468AC
	.word    0x01A05840          ; 022468B0
	.word    0xE2870001          ; 022468B4
	.word    0xE1A00800          ; 022468B8
	.word    0xE1A07840          ; 022468BC
	.word    0xE3570005          ; 022468C0
	.word    0xBAFFFFF2          ; 022468C4
	.word    0xEA00004B          ; 022468C8
	.word    0xE1A07005          ; 022468CC
	.word    0xE19430D7          ; 022468D0
	.word    0xE3530000          ; 022468D4
	.word    0xA0202193          ; 022468D8
	.word    0xA5D00074          ; 022468DC
	.word    0xA3500002          ; 022468E0
	.word    0x02850001          ; 022468E4
	.word    0x01A00800          ; 022468E8
	.word    0x01A05840          ; 022468EC
	.word    0xE2870001          ; 022468F0
	.word    0xE1A00800          ; 022468F4
	.word    0xE1A07840          ; 022468F8
	.word    0xE3570005          ; 022468FC
	.word    0xBAFFFFF2          ; 02246900
	.word    0xEA00003C          ; 02246904
	.word    0xE1A07005          ; 02246908
	.word    0xE19430D7          ; 0224690C
	.word    0xE3530000          ; 02246910
	.word    0xA0202193          ; 02246914
	.word    0xA5D00074          ; 02246918
	.word    0xA3500001          ; 0224691C
	.word    0x02850001          ; 02246920
	.word    0x01A00800          ; 02246924
	.word    0x01A05840          ; 02246928
	.word    0xE2870001          ; 0224692C
	.word    0xE1A00800          ; 02246930
	.word    0xE1A07840          ; 02246934
	.word    0xE3570005          ; 02246938
	.word    0xBAFFFFF2          ; 0224693C
	.word    0xEA00002D          ; 02246940
	.word    0xE1A07005          ; 02246944
	.word    0xE19430D7          ; 02246948
	.word    0xE3530000          ; 0224694C
	.word    0xA0202193          ; 02246950
	.word    0xA5D00074          ; 02246954
	.word    0xA3500005          ; 02246958
	.word    0x02850001          ; 0224695C
	.word    0x01A00800          ; 02246960
	.word    0x01A05840          ; 02246964
	.word    0xE2870001          ; 02246968
	.word    0xE1A00800          ; 0224696C
	.word    0xE1A07840          ; 02246970
	.word    0xE3570005          ; 02246974
	.word    0xBAFFFFF2          ; 02246978
	.word    0xEA00001E          ; 0224697C
	.word    0xE1A03005          ; 02246980
	.word    0xE19470D3          ; 02246984
	.word    0xE3570000          ; 02246988
	.word    0xBA000011          ; 0224698C
	.word    0xE0202197          ; 02246990
	.word    0xE5D00074          ; 02246994
	.word    0xE3500004          ; 02246998
	.word    0x02855001          ; 0224699C
	.word    0x01A05805          ; 022469A0
	.word    0x01A05845          ; 022469A4
	.word    0xE3500002          ; 022469A8
	.word    0x02855001          ; 022469AC
	.word    0x01A05805          ; 022469B0
	.word    0x01A05845          ; 022469B4
	.word    0xE3500001          ; 022469B8
	.word    0x02855001          ; 022469BC
	.word    0x01A05805          ; 022469C0
	.word    0x01A05845          ; 022469C4
	.word    0xE3500005          ; 022469C8
	.word    0x02850001          ; 022469CC
	.word    0x01A00800          ; 022469D0
	.word    0x01A05840          ; 022469D4
	.word    0xE2830001          ; 022469D8
	.word    0xE1A00800          ; 022469DC
	.word    0xE1A03840          ; 022469E0
	.word    0xE3530005          ; 022469E4
	.word    0xBAFFFFE5          ; 022469E8
	.word    0xEA000002          ; 022469EC
	.word    0xE2850001          ; 022469F0
	.word    0xE1A00800          ; 022469F4
	.word    0xE1A05840          ; 022469F8
	.word    0xE3550000          ; 022469FC
	.word    0x0A000005          ; 02246A00
	.word    0xE59D0014          ; 02246A04
	.word    0xE2800001          ; 02246A08
	.word    0xE1A01800          ; 02246A0C
	.word    0xE3A00001          ; 02246A10
	.word    0xE1A01841          ; 02246A14
	.word    0xEA00000F          ; 02246A18
	.word    0xE3A00003          ; 02246A1C
	.word    0xEAFFFF27          ; 02246A20
	.word    0xEBF8CE65          ; 02246A24
	.word    0xE3100002          ; 02246A28
	.word    0x059D000C          ; 02246A2C
	.word    0x03500000          ; 02246A30
	.word    0x0A00000A          ; 02246A34
	.word    0xE59D0014          ; 02246A38
	.word    0xE5951000          ; 02246A3C
	.word    0xE2800001          ; 02246A40
	.word    0xE1A02800          ; 02246A44
	.word    0xE2811C0B          ; 02246A48
	.word    0xE3E03000          ; 02246A4C
	.word    0xE1C13FB6          ; 02246A50
	.word    0xE3A00002          ; 02246A54
	.word    0xE1A01842          ; 02246A58
	.word    0xE58D1014          ; 02246A5C
	.word    0xEBF915DB          ; 02246A60
	.word    0xE59D0014          ; 02246A64
	.word    0xE59F42B4          ; 02246A68
	.word    0xE3500000          ; 02246A6C
	.word    0x0A000005          ; 02246A70
	.word    0xE5940000          ; 02246A74
	.word    0xE2800C0B          ; 02246A78
	.word    0xE1D01FF0          ; 02246A7C
	.word    0xE2811001          ; 02246A80
	.word    0xE1C01FB0          ; 02246A84
	.word    0xEBFFD554          ; 02246A88
	.word    0xE3560000          ; 02246A8C
	.word    0x0A000009          ; 02246A90
	.word    0xE5942000          ; 02246A94
	.word    0xE2820C0B          ; 02246A98
	.word    0xE1D01FF6          ; 02246A9C
	.word    0xE1D00FF8          ; 02246AA0
	.word    0xE0810000          ; 02246AA4
	.word    0xE0820100          ; 02246AA8
	.word    0xE2800C0F          ; 02246AAC
	.word    0xE1D003F8          ; 02246AB0
	.word    0xEBFFE0C5          ; 02246AB4
	.word    0xEBFFD4D6          ; 02246AB8
	.word    0xE35A0000          ; 02246ABC
	.word    0x0A000000          ; 02246AC0
	.word    0xEBFFFCBC          ; 02246AC4
	.word    0xE3580000          ; 02246AC8
	.word    0xE3A07000          ; 02246ACC
	.word    0xD28DD074          ; 02246AD0
	.word    0xD8BD8FF0          ; 02246AD4
	.word    0xE3A0500E          ; 02246AD8
	.word    0xE3A0600D          ; 02246ADC
	.word    0xE3E09000          ; 02246AE0
	.word    0xE5941000          ; 02246AE4
	.word    0xE2810C0B          ; 02246AE8
	.word    0xE1D00FF8          ; 02246AEC
	.word    0xE0870000          ; 02246AF0
	.word    0xE0810100          ; 02246AF4
	.word    0xE2800C0F          ; 02246AF8
	.word    0xE1D003F8          ; 02246AFC
	.word    0xEBFFE0E4          ; 02246B00
	.word    0xE5941000          ; 02246B04
	.word    0xE1A02000          ; 02246B08
	.word    0xE2810C0B          ; 02246B0C
	.word    0xE1D00FF6          ; 02246B10
	.word    0xE1570000          ; 02246B14
	.word    0xE2810D2F          ; 02246B18
	.word    0x1A00000A          ; 02246B1C
	.word    0xE1A01082          ; 02246B20
	.word    0xE0800107          ; 02246B24
	.word    0xE2811001          ; 02246B28
	.word    0xEBFA0F7F          ; 02246B2C
	.word    0xE5940000          ; 02246B30
	.word    0xE0800107          ; 02246B34
	.word    0xE5900BC0          ; 02246B38
	.word    0xE1500009          ; 02246B3C
	.word    0x0A00000B          ; 02246B40
	.word    0xE1A01006          ; 02246B44
	.word    0xEA000008          ; 02246B48
	.word    0xE0800107          ; 02246B4C
	.word    0xE1A01082          ; 02246B50
	.word    0xEBFA0F75          ; 02246B54
	.word    0xE5940000          ; 02246B58
	.word    0xE0800107          ; 02246B5C
	.word    0xE5900BC0          ; 02246B60
	.word    0xE1500009          ; 02246B64
	.word    0x0A000001          ; 02246B68
	.word    0xE1A01005          ; 02246B6C
	.word    0xEBF8F923          ; 02246B70
	.word    0xE2870001          ; 02246B74
	.word    0xE1A00800          ; 02246B78
	.word    0xE1580840          ; 02246B7C
	.word    0xE1A07840          ; 02246B80
	.word    0xCAFFFFD6          ; 02246B84
	.word    0xE28DD074          ; 02246B88
	.word    0xE8BD8FF0          ; 02246B8C
	.word    0xE1D23FF4          ; 02246B90
	.word    0xE1A0000A          ; 02246B94
	.word    0xE1A0100A          ; 02246B98
	.word    0xE2833010          ; 02246B9C
	.word    0xE1C23FB4          ; 02246BA0
	.word    0xE5942000          ; 02246BA4
	.word    0xE59D3014          ; 02246BA8
	.word    0xE2822C0B          ; 02246BAC
	.word    0xE1D22FF4          ; 02246BB0
	.word    0xE3A06001          ; 02246BB4
	.word    0xE2622000          ; 02246BB8
	.word    0xEBF8E3E3          ; 02246BBC
	.word    0xE5940000          ; 02246BC0
	.word    0xE3A08000          ; 02246BC4
	.word    0xE2800C0B          ; 02246BC8
	.word    0xE1D07FF2          ; 02246BCC
	.word    0xE3570009          ; 02246BD0
	.word    0xC3A07009          ; 02246BD4
	.word    0xE3570000          ; 02246BD8
	.word    0xDA00000D          ; 02246BDC
	.word    0xE5943000          ; 02246BE0
	.word    0xE1A02208          ; 02246BE4
	.word    0xE2830C0B          ; 02246BE8
	.word    0xE1D01FF4          ; 02246BEC
	.word    0xE2830D2F          ; 02246BF0
	.word    0xE0800108          ; 02246BF4
	.word    0xE2811080          ; 02246BF8
	.word    0xE2822018          ; 02246BFC
	.word    0xEBFA0F39          ; 02246C00
	.word    0xE2880001          ; 02246C04
	.word    0xE1A00800          ; 02246C08
	.word    0xE1570840          ; 02246C0C
	.word    0xE1A08840          ; 02246C10
	.word    0xCAFFFFF1          ; 02246C14
	.word    0xE5943000          ; 02246C18
	.word    0xE3A02010          ; 02246C1C
	.word    0xE2830C0B          ; 02246C20
	.word    0xE1D01FF4          ; 02246C24
	.word    0xE2830FF9          ; 02246C28
	.word    0xE2800B02          ; 02246C2C
	.word    0xE2811080          ; 02246C30
	.word    0xEBFA0F2C          ; 02246C34
	.word    0xE5943000          ; 02246C38
	.word    0xE3A020A0          ; 02246C3C
	.word    0xE2830C0B          ; 02246C40
	.word    0xE1D01FF4          ; 02246C44
	.word    0xE2830FFA          ; 02246C48
	.word    0xE2800B02          ; 02246C4C
	.word    0xE2811080          ; 02246C50
	.word    0xEBFA0F24          ; 02246C54
	.word    0xE5943000          ; 02246C58
	.word    0xE3A020A8          ; 02246C5C
	.word    0xE2830C0B          ; 02246C60
	.word    0xE1D01FF4          ; 02246C64
	.word    0xE2830FFB          ; 02246C68
	.word    0xE2800B02          ; 02246C6C
	.word    0xE28110C0          ; 02246C70
	.word    0xEBFA0F1C          ; 02246C74
	.word    0xE5941000          ; 02246C78
	.word    0xE2810C0B          ; 02246C7C
	.word    0xE1D00FF4          ; 02246C80
	.word    0xE3500C01          ; 02246C84
	.word    0x128DD074          ; 02246C88
	.word    0x18BD8FF0          ; 02246C8C
	.word    0xE5D10BBC          ; 02246C90
	.word    0xE3500000          ; 02246C94
	.word    0x0A000006          ; 02246C98
	.word    0xE2810EB2          ; 02246C9C
	.word    0xEBF9098A          ; 02246CA0
	.word    0xE5940000          ; 02246CA4
	.word    0xE2800EB2          ; 02246CA8
	.word    0xEBF90959          ; 02246CAC
	.word    0xE5940000          ; 02246CB0
	.word    0xE5C05BBC          ; 02246CB4
	.word    0xE3A00020          ; 02246CB8
	.word    0xE58D0000          ; 02246CBC
	.word    0xE58D0004          ; 02246CC0
	.word    0xE1A00005          ; 02246CC4
	.word    0xE1A01005          ; 02246CC8
	.word    0xE1A02005          ; 02246CCC
	.word    0xE1A03005          ; 02246CD0
	.word    0xE58D5008          ; 02246CD4
	.word    0xEBF8DA05          ; 02246CD8
	.word    0xE5941000          ; 02246CDC
	.word    0xE1A00005          ; 02246CE0
	.word    0xE2811C0B          ; 02246CE4
	.word    0xE1C15FB0          ; 02246CE8
	.word    0xE5942000          ; 02246CEC
	.word    0xE3A0100B          ; 02246CF0
	.word    0xE2822D2F          ; 02246CF4
	.word    0xEBFA0EE2          ; 02246CF8
	.word    0xE1A00005          ; 02246CFC
	.word    0xE1A01005          ; 02246D00
	.word    0xE1A02005          ; 02246D04
	.word    0xE1A03005          ; 02246D08
	.word    0xEBF8E38F          ; 02246D0C
	.word    0xE5940000          ; 02246D10
	.word    0xE2800C01          ; 02246D14
	.word    0xE1C06AB8          ; 02246D18
.loc_02246D1C:
	add      sp, sp, #0x74            ; 02246D1C 74d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02246D20 f08fbde8
	.word    0x0225F900          ; 02246D24
	.word    0x000006F2          ; 02246D28
	.word    0x000006F3          ; 02246D2C
	.word    0x0225FB7C          ; 02246D30


Sub_02246D34::
; General logic (not yet identified)
; arm at 0x02246D34, 0xEC bytes
; calls: Sub_0223EEFC
; called from 4 known site(s)
	.arm
	push     {r4, lr}                 ; 02246D34 10402de9
	sub      sp, sp, #8               ; 02246D38 08d04de2
	ldr      r4, [pc, #0xd8]          ; 02246D3C d8409fe5
	ldr      lr, [r4]                 ; 02246D40 00e094e5
	ldr      ip, [lr, #0xa64]         ; 02246D44 64ca9ee5
	cmp      ip, #0                   ; 02246D48 00005ce3
	bne      .loc_02246DA0            ; 02246D4C 1300001a
	str      r2, [lr, #0xa60]         ; 02246D50 602a8ee5
	ldr      r2, [r4]                 ; 02246D54 002094e5
	ldr      lr, [sp, #0x10]          ; 02246D58 10e09de5
	add      r2, r2, #0xa00           ; 02246D5C 0a2c82e2
	strh     r3, [r2, #0x68]          ; 02246D60 b836c2e1
	ldr      r2, [r4]                 ; 02246D64 002094e5
	mov      ip, #1                   ; 02246D68 01c0a0e3
	add      r2, r2, #0xa00           ; 02246D6C 0a2c82e2
	strh     lr, [r2, #0x6a]          ; 02246D70 bae6c2e1
	ldr      r3, [r4]                 ; 02246D74 003094e5
	ldrb     r2, [sp, #0x14]          ; 02246D78 1420dde5
	str      ip, [r3, #0xa64]         ; 02246D7C 64ca83e5
	ldr      r3, [r4]                 ; 02246D80 003094e5
	add      sp, sp, #8               ; 02246D84 08d08de2
	str      r0, [r3, #0xa6c]         ; 02246D88 6c0a83e5
	ldr      r0, [r4]                 ; 02246D8C 000094e5
	str      r1, [r0, #0xa70]         ; 02246D90 701a80e5
	ldr      r0, [r4]                 ; 02246D94 000094e5
	strb     r2, [r0, #0xac4]         ; 02246D98 c42ac0e5
	pop      {r4, pc}                 ; 02246D9C 1080bde8
.loc_02246DA0:
	cmp      ip, #2                   ; 02246DA0 02005ce3
	addne    sp, sp, #8               ; 02246DA4 08d08d12
	popne    {r4, pc}                 ; 02246DA8 1080bd18
	str      r2, [lr, #0xa60]         ; 02246DAC 602a8ee5
	ldr      r0, [r4]                 ; 02246DB0 000094e5
	ldr      r1, [sp, #0x10]          ; 02246DB4 10109de5
	add      r0, r0, #0xa00           ; 02246DB8 0a0c80e2
	strh     r1, [r0, #0x6a]          ; 02246DBC ba16c0e1
	ldr      r0, [r4]                 ; 02246DC0 000094e5
	add      r0, r0, #0x274           ; 02246DC4 9d0f80e2
	add      r0, r0, #0x800           ; 02246DC8 020b80e2
	bl       Sub_020892D0             ; 02246DCC 3f09f9eb
	ldr      r0, [r4]                 ; 02246DD0 000094e5
	ldr      r0, [r0, #0xa60]         ; 02246DD4 600a90e5
	lsl      r0, r0, #0x10            ; 02246DD8 0008a0e1
	asr      r0, r0, #0x10            ; 02246DDC 4008a0e1
	bl       Sub_0223EEFC             ; 02246DE0 45e0ffeb
	mov      r1, #0                   ; 02246DE4 0010a0e3
	ldr      r3, [r4]                 ; 02246DE8 003094e5
	mvn      r2, #0                   ; 02246DEC 0020e0e3
	str      r2, [sp]                 ; 02246DF0 00208de5
	add      r4, r3, #0x274           ; 02246DF4 9d4f83e2
	str      r0, [sp, #4]             ; 02246DF8 04008de5
	mov      r2, r1                   ; 02246DFC 0120a0e1
	mov      r3, r1                   ; 02246E00 0130a0e1
	add      r0, r4, #0x800           ; 02246E04 020b84e2
	bl       Sub_0208927C             ; 02246E08 1b09f9eb
	add      r0, r4, #0x800           ; 02246E0C 020b84e2
	bl       Sub_020892A4             ; 02246E10 2309f9eb
	add      sp, sp, #8               ; 02246E14 08d08de2
	pop      {r4, pc}                 ; 02246E18 1080bde8
	.word    0x0225F900          ; 02246E1C


Sub_02246E20::
; Leaf function (calls nothing)
; arm at 0x02246E20, 0x20 bytes
; called from 4 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02246E20 14009fe5
	ldr      r0, [r0]                 ; 02246E24 000090e5
	ldr      r0, [r0, #0xa64]         ; 02246E28 640a90e5
	cmp      r0, #0                   ; 02246E2C 000050e3
	movne    r0, #1                   ; 02246E30 0100a013
	moveq    r0, #0                   ; 02246E34 0000a003
	bx       lr                       ; 02246E38 1eff2fe1
	.word    0x0225F900          ; 02246E3C


BattleSub_02246E40::
; Leaf function (calls nothing)
; arm at 0x02246E40, 0x44 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x38]          ; 02246E40 38109fe5
	mov      r3, #0                   ; 02246E44 0030a0e3
	ldr      r0, [r1]                 ; 02246E48 000091e5
	sub      r2, r3, #1               ; 02246E4C 012043e2
	str      r3, [r0, #0xa64]         ; 02246E50 643a80e5
	ldr      r0, [r1]                 ; 02246E54 000091e5
	str      r3, [r0, #0xa60]         ; 02246E58 603a80e5
	ldr      r0, [r1]                 ; 02246E5C 000091e5
	add      r0, r0, #0xa00           ; 02246E60 0a0c80e2
	strh     r3, [r0, #0x68]          ; 02246E64 b836c0e1
	ldr      r0, [r1]                 ; 02246E68 000091e5
	add      r0, r0, #0xa00           ; 02246E6C 0a0c80e2
	strh     r3, [r0, #0x6a]          ; 02246E70 ba36c0e1
	ldr      r0, [r1]                 ; 02246E74 000091e5
	str      r2, [r0, #0xa5c]         ; 02246E78 5c2a80e5
	bx       lr                       ; 02246E7C 1eff2fe1
	.word    0x0225F900          ; 02246E80


Sub_02246E84::
; Leaf function (calls nothing)
; arm at 0x02246E84, 0xA8 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02246E84 30402de9
	sub      sp, sp, #0xc             ; 02246E88 0cd04de2
	ldr      r5, [pc, #0x94]          ; 02246E8C 94509fe5
	ldr      r1, [r5]                 ; 02246E90 001095e5
	ldr      r0, [r1, #0xa64]         ; 02246E94 640a91e5
	cmp      r0, #0                   ; 02246E98 000050e3
	addeq    sp, sp, #0xc             ; 02246E9C 0cd08d02
	popeq    {r4, r5, pc}             ; 02246EA0 3080bd08
	add      r0, r1, #0x25c           ; 02246EA4 970f81e2
	add      r0, r0, #0x800           ; 02246EA8 020b80e2
	bl       Sub_020CA8C8             ; 02246EAC 850efaeb
	ldr      r0, [r5]                 ; 02246EB0 000095e5
	add      r0, r0, #0x274           ; 02246EB4 9d0f80e2
	add      r0, r0, #0x800           ; 02246EB8 020b80e2
	bl       Sub_020892D0             ; 02246EBC 0309f9eb
	ldr      r0, [r5]                 ; 02246EC0 000095e5
	add      r0, r0, #0x274           ; 02246EC4 9d0f80e2
	add      r0, r0, #0x800           ; 02246EC8 020b80e2
	bl       GfxResourceFree          ; 02246ECC d108f9eb
	mov      r4, #0                   ; 02246ED0 0040a0e3
	mov      r0, #0x40                ; 02246ED4 4000a0e3
	str      r0, [sp]                 ; 02246ED8 00008de5
	mov      r0, #0x20                ; 02246EDC 2000a0e3
	stmib    sp, {r0, r4}             ; 02246EE0 11008de9
	mov      r0, r4                   ; 02246EE4 0400a0e1
	mov      r1, r4                   ; 02246EE8 0410a0e1
	mov      r2, r4                   ; 02246EEC 0420a0e1
	mov      r3, r4                   ; 02246EF0 0430a0e1
	bl       GfxDrawClipped           ; 02246EF4 7ed9f8eb
	ldr      r0, [r5]                 ; 02246EF8 000095e5
	str      r4, [r0, #0xa64]         ; 02246EFC 644a80e5
	ldr      r0, [r5]                 ; 02246F00 000095e5
	str      r4, [r0, #0xa60]         ; 02246F04 604a80e5
	ldr      r0, [r5]                 ; 02246F08 000095e5
	add      r0, r0, #0xa00           ; 02246F0C 0a0c80e2
	strh     r4, [r0, #0x68]          ; 02246F10 b846c0e1
	ldr      r0, [r5]                 ; 02246F14 000095e5
	add      r0, r0, #0xa00           ; 02246F18 0a0c80e2
	strh     r4, [r0, #0x6a]          ; 02246F1C ba46c0e1
	add      sp, sp, #0xc             ; 02246F20 0cd08de2
	pop      {r4, r5, pc}             ; 02246F24 3080bde8
	.word    0x0225F900          ; 02246F28


Sub_02246F2C::
; General logic (not yet identified)
; arm at 0x02246F2C, 0x324 bytes
; calls: Sub_0223EEFC, Sub_0223EB58, Sub_0223EDBC, Sub_02246E84
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02246F2C 78402de9
	sub      sp, sp, #0x5c            ; 02246F30 5cd04de2
	ldr      r4, [pc, #0x308]         ; 02246F34 08439fe5
	ldr      r0, [r4]                 ; 02246F38 000094e5
	ldr      r1, [r0, #0xa64]         ; 02246F3C 641a90e5
	cmp      r1, #0                   ; 02246F40 000051e3
	addeq    sp, sp, #0x5c            ; 02246F44 5cd08d02
	popeq    {r3, r4, r5, r6, pc}     ; 02246F48 7880bd08
	cmp      r1, #1                   ; 02246F4C 010051e3
	beq      .loc_02246F64            ; 02246F50 0300000a
	cmp      r1, #2                   ; 02246F54 020051e3
	beq      .loc_02247204            ; 02246F58 a900000a
	add      sp, sp, #0x5c            ; 02246F5C 5cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02246F60 7880bde8
.loc_02246F64:
	add      r1, r0, #0xa00           ; 02246F64 0a1c80e2
	ldrsh    r1, [r1, #0x68]          ; 02246F68 f816d1e1
	cmp      r1, #0                   ; 02246F6C 000051e3
	bne      .loc_02246FD8            ; 02246F70 1800001a
	ldr      r2, [r0, #0xa6c]         ; 02246F74 6c2a90e5
	mov      r6, #0                   ; 02246F78 0060a0e3
	asr      r1, r2, #2               ; 02246F7C 4211a0e1
	add      r1, r2, r1, lsr #29      ; 02246F80 a11e82e0
	asr      r1, r1, #3               ; 02246F84 c111a0e1
	lsl      r1, r1, #3               ; 02246F88 8111a0e1
	str      r1, [sp]                 ; 02246F8C 00108de5
	ldr      r0, [r0, #0xa70]         ; 02246F90 700a90e5
	add      r5, sp, #0x38            ; 02246F94 38508de2
	add      r2, r0, #0x40            ; 02246F98 402080e2
	asr      r0, r2, #2               ; 02246F9C 4201a0e1
	add      r0, r2, r0, lsr #29      ; 02246FA0 a00e82e0
	asr      r0, r0, #3               ; 02246FA4 c001a0e1
	lsl      ip, r0, #3               ; 02246FA8 80c1a0e1
	mov      r1, #1                   ; 02246FAC 0110a0e3
	mov      r0, r5                   ; 02246FB0 0500a0e1
	mov      r2, r1                   ; 02246FB4 0120a0e1
	mov      r3, r6                   ; 02246FB8 0630a0e1
	str      ip, [sp, #4]             ; 02246FBC 04c08de5
	bl       Sub_020CA7AC             ; 02246FC0 f90dfaeb
	str      r6, [sp]                 ; 02246FC4 00608de5
	str      r5, [sp, #4]             ; 02246FC8 04508de5
	ldr      r0, [r4]                 ; 02246FCC 000094e5
	ldr      r1, [pc, #0x270]         ; 02246FD0 70129fe5
	b        .loc_02247044            ; 02246FD4 1a0000ea
.loc_02246FD8:
	cmp      r1, #1                   ; 02246FD8 010051e3
	bne      .loc_02247058            ; 02246FDC 1d00001a
	ldr      r1, [r0, #0xa6c]         ; 02246FE0 6c1a90e5
	mov      r6, #0                   ; 02246FE4 0060a0e3
	add      r2, r1, #0x30            ; 02246FE8 302081e2
	asr      r1, r2, #2               ; 02246FEC 4211a0e1
	add      r1, r2, r1, lsr #29      ; 02246FF0 a11e82e0
	asr      r1, r1, #3               ; 02246FF4 c111a0e1
	lsl      r1, r1, #3               ; 02246FF8 8111a0e1
	str      r1, [sp]                 ; 02246FFC 00108de5
	ldr      r0, [r0, #0xa70]         ; 02247000 700a90e5
	add      r5, sp, #0x38            ; 02247004 38508de2
	add      r2, r0, #0x20            ; 02247008 202080e2
	asr      r0, r2, #2               ; 0224700C 4201a0e1
	add      r0, r2, r0, lsr #29      ; 02247010 a00e82e0
	asr      r0, r0, #3               ; 02247014 c001a0e1
	lsl      ip, r0, #3               ; 02247018 80c1a0e1
	mov      r1, #1                   ; 0224701C 0110a0e3
	mov      r0, r5                   ; 02247020 0500a0e1
	mov      r2, r1                   ; 02247024 0120a0e1
	mov      r3, r6                   ; 02247028 0630a0e1
	str      ip, [sp, #4]             ; 0224702C 04c08de5
	bl       Sub_020CA7AC             ; 02247030 dd0dfaeb
	str      r6, [sp]                 ; 02247034 00608de5
	str      r5, [sp, #4]             ; 02247038 04508de5
	ldr      r0, [r4]                 ; 0224703C 000094e5
	ldr      r1, [pc, #0x204]         ; 02247040 04129fe5
.loc_02247044:
	add      r0, r0, #0x25c           ; 02247044 970f80e2
	mov      r2, r6                   ; 02247048 0620a0e1
	add      r0, r0, #0x800           ; 0224704C 020b80e2
	mov      r3, #0xe                 ; 02247050 0e30a0e3
	bl       Sub_020CA7D4             ; 02247054 de0dfaeb
.loc_02247058:
	ldr      r0, [pc, #0x1e4]         ; 02247058 e4019fe5
	mov      r5, #0                   ; 0224705C 0050a0e3
	ldr      r0, [r0]                 ; 02247060 000090e5
	mov      r4, #1                   ; 02247064 0140a0e3
	mov      r1, #3                   ; 02247068 0310a0e3
	mov      r3, #0xf                 ; 0224706C 0f30a0e3
	mov      r2, #2                   ; 02247070 0220a0e3
	str      r5, [sp, #8]             ; 02247074 08508de5
	str      r5, [sp, #0xc]           ; 02247078 0c508de5
	str      r5, [sp, #0x10]          ; 0224707C 10508de5
	str      r4, [sp, #0x14]          ; 02247080 14408de5
	str      r5, [sp, #0x18]          ; 02247084 18508de5
	str      r1, [sp, #0x1c]          ; 02247088 1c108de5
	str      r5, [sp, #0x20]          ; 0224708C 20508de5
	str      r4, [sp, #0x24]          ; 02247090 24408de5
	strh     r3, [sp, #0x28]          ; 02247094 b832cde1
	strh     r2, [sp, #0x2a]          ; 02247098 ba22cde1
	add      r1, r0, #0xa00           ; 0224709C 0a1c80e2
	ldrsh    r1, [r1, #0x68]          ; 022470A0 f816d1e1
	cmp      r1, #0                   ; 022470A4 000051e3
	bne      .loc_022470BC            ; 022470A8 0300001a
	mov      r1, #4                   ; 022470AC 0410a0e3
	strh     r3, [sp, #0x28]          ; 022470B0 b832cde1
	strh     r1, [sp, #0x2a]          ; 022470B4 ba12cde1
	b        .loc_022470D0            ; 022470B8 040000ea
.loc_022470BC:
	cmp      r1, #1                   ; 022470BC 010051e3
	bne      .loc_02247100            ; 022470C0 0e00001a
	mov      r1, #0x2d                ; 022470C4 2d10a0e3
	strh     r1, [sp, #0x28]          ; 022470C8 b812cde1
	strh     r2, [sp, #0x2a]          ; 022470CC ba22cde1
.loc_022470D0:
	ldr      r2, [r0, #0xa6c]         ; 022470D0 6c2a90e5
	asr      r1, r2, #2               ; 022470D4 4211a0e1
	add      r1, r2, r1, lsr #29      ; 022470D8 a11e82e0
	asr      r1, r1, #3               ; 022470DC c111a0e1
	sub      r1, r1, #2               ; 022470E0 021041e2
	strh     r1, [sp, #0x2c]          ; 022470E4 bc12cde1
	ldr      r2, [r0, #0xa70]         ; 022470E8 702a90e5
	asr      r1, r2, #2               ; 022470EC 4211a0e1
	add      r1, r2, r1, lsr #29      ; 022470F0 a11e82e0
	asr      r1, r1, #3               ; 022470F4 c111a0e1
	add      r1, r1, #1               ; 022470F8 011081e2
	strh     r1, [sp, #0x2e]          ; 022470FC be12cde1
.loc_02247100:
	add      r0, r0, #0x274           ; 02247100 9d0f80e2
	mov      r4, #0                   ; 02247104 0040a0e3
	add      r1, sp, #8               ; 02247108 08108de2
	add      r0, r0, #0x800           ; 0224710C 020b80e2
	strh     r4, [sp, #0x30]          ; 02247110 b043cde1
	bl       Thunk_02088E5C           ; 02247114 5007f9eb
	ldr      r5, [pc, #0x124]         ; 02247118 24519fe5
	ldr      r1, [r5]                 ; 0224711C 001095e5
	ldrb     r0, [r1, #0xac4]         ; 02247120 c40ad1e5
	cmp      r0, #0                   ; 02247124 000050e3
	bne      .loc_02247140            ; 02247128 0400001a
	ldr      r0, [r1, #0xa60]         ; 0224712C 600a91e5
	lsl      r0, r0, #0x10            ; 02247130 0008a0e1
	asr      r0, r0, #0x10            ; 02247134 4008a0e1
	bl       Sub_0223EEFC             ; 02247138 6fdfffeb
	b        .loc_022471B8            ; 0224713C 1d0000ea
.loc_02247140:
	cmp      r0, #1                   ; 02247140 010050e3
	bne      .loc_022471A0            ; 02247144 1500001a
	ldr      r0, [r1, #0xa60]         ; 02247148 600a91e5
	lsl      r0, r0, #0x10            ; 0224714C 0008a0e1
	asr      r0, r0, #0x10            ; 02247150 4008a0e1
	bl       Sub_0223EB58             ; 02247154 7fdeffeb
	bl       Memcpy_0201AD98          ; 02247158 0e4ff7eb
	ldr      r1, [r5]                 ; 0224715C 001095e5
	mov      r6, r0                   ; 02247160 0060a0e1
	ldr      r0, [r1, #0xa60]         ; 02247164 600a91e5
	lsl      r0, r0, #0x10            ; 02247168 0008a0e1
	asr      r0, r0, #0x10            ; 0224716C 4008a0e1
	bl       Sub_0223EB58             ; 02247170 78deffeb
	ldr      r2, [r5]                 ; 02247174 002095e5
	lsl      r1, r6, #1               ; 02247178 8610a0e1
	add      r5, r2, #0x274           ; 0224717C 9d5f82e2
	mov      r1, #0                   ; 02247180 0010a0e3
	sub      r2, r4, #1               ; 02247184 012044e2
	str      r2, [sp]                 ; 02247188 00208de5
	str      r0, [sp, #4]             ; 0224718C 04008de5
	add      r0, r5, #0x800           ; 02247190 020b85e2
	mov      r2, r4                   ; 02247194 0420a0e1
	mov      r3, r4                   ; 02247198 0430a0e1
	b        .loc_022471DC            ; 0224719C 0e0000ea
.loc_022471A0:
	cmp      r0, #2                   ; 022471A0 020050e3
	bne      .loc_022471E8            ; 022471A4 0f00001a
	ldr      r0, [r1, #0xa60]         ; 022471A8 600a91e5
	lsl      r0, r0, #0x10            ; 022471AC 0008a0e1
	asr      r0, r0, #0x10            ; 022471B0 4008a0e1
	bl       Sub_0223EDBC             ; 022471B4 00dfffeb
.loc_022471B8:
	ldr      r2, [r5]                 ; 022471B8 002095e5
	sub      r1, r4, #1               ; 022471BC 011044e2
	str      r1, [sp]                 ; 022471C0 00108de5
	add      r5, r2, #0x274           ; 022471C4 9d5f82e2
	str      r0, [sp, #4]             ; 022471C8 04008de5
	mov      r1, r4                   ; 022471CC 0410a0e1
	mov      r2, r4                   ; 022471D0 0420a0e1
	mov      r3, r4                   ; 022471D4 0430a0e1
	add      r0, r5, #0x800           ; 022471D8 020b85e2
.loc_022471DC:
	bl       Sub_0208927C             ; 022471DC 2608f9eb
	add      r0, r5, #0x800           ; 022471E0 020b85e2
	bl       Sub_020892A4             ; 022471E4 2e08f9eb
.loc_022471E8:
	ldr      r0, [pc, #0x54]          ; 022471E8 54009fe5
	add      sp, sp, #0x5c            ; 022471EC 5cd08de2
	ldr      r1, [r0]                 ; 022471F0 001090e5
	ldr      r0, [r1, #0xa64]         ; 022471F4 640a91e5
	add      r0, r0, #1               ; 022471F8 010080e2
	str      r0, [r1, #0xa64]         ; 022471FC 640a81e5
	pop      {r3, r4, r5, r6, pc}     ; 02247200 7880bde8
.loc_02247204:
	add      r0, r0, #0xa00           ; 02247204 0a0c80e2
	ldrsh    r1, [r0, #0x6a]          ; 02247208 fa16d0e1
	cmp      r1, #0                   ; 0224720C 000051e3
	addle    sp, sp, #0x5c            ; 02247210 5cd08dd2
	pople    {r3, r4, r5, r6, pc}     ; 02247214 7880bdd8
	sub      r1, r1, #1               ; 02247218 011041e2
	strh     r1, [r0, #0x6a]          ; 0224721C ba16c0e1
	ldr      r0, [r4]                 ; 02247220 000094e5
	add      r0, r0, #0xa00           ; 02247224 0a0c80e2
	ldrsh    r0, [r0, #0x6a]          ; 02247228 fa06d0e1
	cmp      r0, #0                   ; 0224722C 000050e3
	addne    sp, sp, #0x5c            ; 02247230 5cd08d12
	popne    {r3, r4, r5, r6, pc}     ; 02247234 7880bd18
	bl       Sub_02246E84             ; 02247238 11ffffeb
	add      sp, sp, #0x5c            ; 0224723C 5cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02247240 7880bde8
	.word    0x0225F900          ; 02247244
	.word    0x000006D7          ; 02247248
	.word    0x000006E9          ; 0224724C


Sub_02247250::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x02247250, 0x3C bytes
; called from 4 known site(s)
	.arm
	push     {r3, lr}                 ; 02247250 08402de9
	cmp      r2, #0                   ; 02247254 000052e3
	mov      r2, #0x30                ; 02247258 3020a0e3
	mul      r2, r0, r2               ; 0224725C 900202e0
	str      r1, [sp]                 ; 02247260 00108de5
	mov      r0, #0                   ; 02247264 0000a0e3
	mov      r1, #4                   ; 02247268 0410a0e3
	add      r2, r2, #0x12            ; 0224726C 122082e2
	beq      .loc_02247280            ; 02247270 0200000a
	mov      r3, #0xb0                ; 02247274 b030a0e3
	bl       Sub_021117BC             ; 02247278 4f29fbeb
	pop      {r3, pc}                 ; 0224727C 0880bde8
.loc_02247280:
	mov      r3, #0x28                ; 02247280 2830a0e3
	bl       Sub_021117BC             ; 02247284 4c29fbeb
	pop      {r3, pc}                 ; 02247288 0880bde8


Thunk_0224728C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0224728C, 0xC bytes
; called from 4 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0224728C 00c09fe5
	bx       ip                       ; 02247290 1cff2fe1
	.word    0x02111918          ; 02247294


Sub_02247298::
; Leaf function (calls nothing)
; arm at 0x02247298, 0x30 bytes
; called from 2 known site(s)
	.arm
	cmp      r0, #0                   ; 02247298 000050e3
	ldrne    r0, [pc, #0x20]          ; 0224729C 20009f15
	ldrne    r1, [r0]                 ; 022472A0 00109015
	ldrne    r0, [r1, #0x504]         ; 022472A4 04059115
	orrne    r0, r0, #0x10            ; 022472A8 10008013
	ldreq    r0, [pc, #0x10]          ; 022472AC 10009f05
	ldreq    r1, [r0]                 ; 022472B0 00109005
	ldreq    r0, [r1, #0x504]         ; 022472B4 04059105
	biceq    r0, r0, #0x10            ; 022472B8 1000c003
	str      r0, [r1, #0x504]         ; 022472BC 040581e5
	bx       lr                       ; 022472C0 1eff2fe1
	.word    0x0225F900          ; 022472C4


Sub_022472C8::
; Leaf function (calls nothing)
; arm at 0x022472C8, 0x60 bytes
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022472C8 f84f2de9
	ldr      r3, [pc, #0x718]         ; 022472CC 18379fe5
	mov      r6, #0xf0                ; 022472D0 f060a0e3
	ldr      r2, [r3]                 ; 022472D4 002093e5
	mov      r1, #0x30                ; 022472D8 3010a0e3
	str      r0, [r2, #0x4fc]         ; 022472DC fc0482e5
	ldr      r4, [r3]                 ; 022472E0 004093e5
	mov      r0, #0                   ; 022472E4 0000a0e3
	ldr      r2, [r4, #0x4fc]         ; 022472E8 fc2494e5
	cmp      r2, #0x64                ; 022472EC 640052e3
	beq      .loc_02247308            ; 022472F0 0400000a
	cmp      r2, #0x12c               ; 022472F4 4b0f52e3
	beq      .loc_022475D0            ; 022472F8 b400000a
	cmp      r2, #0x3e8               ; 022472FC fa0f52e3
	beq      .loc_0224783C            ; 02247300 4d01000a
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02247304 f88fbde8
.loc_02247308:
	ldr      r1, [r4, #0x504]         ; 02247308 041594e5
	tst      r1, #1                   ; 0224730C 010011e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02247310 f88fbd18
	ldr      r6, [pc, #0x6d4]         ; 02247314 d4669fe5
	ldr      r2, [pc, #0x6cc]         ; 02247318 cc269fe5
	mov      ip, #0xf0                ; 0224731C f0c0a0e3
	mov      r1, #0x30                ; 02247320 3010a0e3
	mov      r5, #0xff                ; 02247324 ff50a0e3


Sub_02247328::
; General logic (not yet identified)
; arm at 0x02247328, 0x20 bytes
; calls: Sub_02247328
; called from 1 known site(s)
	.arm
	ldr      r4, [r3]                 ; 02247328 004093e5
	add      r4, r4, r0               ; 0224732C 004084e0
	add      r0, r0, #1               ; 02247330 010080e2
	strb     r5, [r4, #0x4f4]         ; 02247334 f454c4e5
	cmp      r0, #8                   ; 02247338 080050e3
	blt      Sub_02247328             ; 0224733C f9ffffba
	mov      r4, #0                   ; 02247340 0040a0e3
	mov      r0, r4                   ; 02247344 0400a0e1


Sub_02247348::
; General logic (not yet identified)
; arm at 0x02247348, 0x30 bytes
; calls: Sub_02247348
; called from 1 known site(s)
	.arm
	ldr      r3, [r2]                 ; 02247348 003092e5
	add      r3, r3, r4               ; 0224734C 043083e0
	add      r4, r4, #1               ; 02247350 014084e2
	strb     r0, [r3, #0x526]         ; 02247354 2605c3e5
	cmp      r4, #3                   ; 02247358 030054e3
	blt      Sub_02247348             ; 0224735C f9ffffba
	ldr      r3, [r2]                 ; 02247360 003092e5
	add      r3, r3, #0x500           ; 02247364 053c83e2
	strh     r0, [r3, #0x2e]          ; 02247368 be02c3e1
	ldr      r3, [r2]                 ; 0224736C 003092e5
	add      r3, r3, #0x500           ; 02247370 053c83e2
	strh     r0, [r3, #0x40]          ; 02247374 b004c3e1


Sub_02247378::
; Uses multiply instructions
; arm at 0x02247378, 0x40 bytes
; calls: Sub_02247378
; called from 1 known site(s)
	.arm
	mul      r4, r0, r1               ; 02247378 900104e0
	ldr      r3, [r2]                 ; 0224737C 003092e5
	add      r4, r4, #8               ; 02247380 084084e2
	add      r3, r3, r0, lsl #3       ; 02247384 803183e0
	str      r4, [r3, #0x2fc]         ; 02247388 fc4283e5
	ldr      r3, [r2]                 ; 0224738C 003092e5
	mov      r8, #0x114               ; 02247390 458fa0e3
	add      r3, r3, r0, lsl #3       ; 02247394 803183e0
	add      r0, r0, #1               ; 02247398 010080e2
	str      ip, [r3, #0x300]         ; 0224739C 00c383e5
	cmp      r0, #5                   ; 022473A0 050050e3
	blt      Sub_02247378             ; 022473A4 f3ffffba
	mov      lr, #0                   ; 022473A8 00e0a0e3
	mov      r7, lr                   ; 022473AC 0e70a0e1
	mov      r4, #0xd8                ; 022473B0 d840a0e3
	mov      r3, #0xc0                ; 022473B4 c030a0e3


Sub_022473B8::
; Uses multiply instructions
; arm at 0x022473B8, 0xA4 bytes
; calls: Sub_022473B8
; called from 1 known site(s)
	.arm
	mla      r5, r7, r8, r6           ; 022473B8 976825e0
	ldrb     r0, [r5, #0x70]          ; 022473BC 7000d5e5
	cmp      r0, #0                   ; 022473C0 000050e3
	ldrsbne  r0, [r5, #0x6e]          ; 022473C4 de06d511
	cmpne    r0, #0x10                ; 022473C8 10005013
	bge      .loc_02247438            ; 022473CC 190000aa
	ldr      r0, [r2]                 ; 022473D0 000092e5
	add      r0, r0, lr               ; 022473D4 0e0080e0
	strb     r7, [r0, #0x4f4]         ; 022473D8 f474c0e5
	ldrsb    r0, [r5, #0x6e]          ; 022473DC de06d5e1
	ldr      sb, [r2]                 ; 022473E0 009092e5
	mul      r5, r0, r1               ; 022473E4 900105e0
	add      r0, r5, #8               ; 022473E8 080085e2
	add      sb, sb, lr, lsl #3       ; 022473EC 8e9189e0
	str      r0, [sb, #0x34c]         ; 022473F0 4c0389e5
	ldr      sb, [r2]                 ; 022473F4 009092e5
	add      r5, r5, #0x18            ; 022473F8 185085e2
	add      sb, sb, lr, lsl #3       ; 022473FC 8e9189e0
	str      ip, [sb, #0x350]         ; 02247400 50c389e5
	ldr      sb, [r2]                 ; 02247404 009092e5
	add      sb, sb, lr, lsl #3       ; 02247408 8e9189e0
	str      r0, [sb, #0x38c]         ; 0224740C 8c0389e5
	ldr      r0, [r2]                 ; 02247410 000092e5
	add      r0, r0, lr, lsl #3       ; 02247414 8e0180e0
	str      r4, [r0, #0x390]         ; 02247418 904380e5
	ldr      r0, [r2]                 ; 0224741C 000092e5
	add      r0, r0, lr, lsl #3       ; 02247420 8e0180e0
	str      r5, [r0, #0x3cc]         ; 02247424 cc5380e5
	ldr      r0, [r2]                 ; 02247428 000092e5
	add      r0, r0, lr, lsl #3       ; 0224742C 8e0180e0
	str      r3, [r0, #0x3d0]         ; 02247430 d03380e5
	add      lr, lr, #1               ; 02247434 01e08ee2
.loc_02247438:
	add      r7, r7, #1               ; 02247438 017087e2
	cmp      r7, #6                   ; 0224743C 060057e3
	ldr      r0, [pc, #0x5a4]         ; 02247440 a4059fe5
	mov      r5, #0x30                ; 02247444 3050a0e3
	blt      Sub_022473B8             ; 02247448 daffffba
	mov      r3, #0                   ; 0224744C 0030a0e3
	ldr      r2, [pc, #0x598]         ; 02247450 98259fe5
	mov      r4, r3                   ; 02247454 0340a0e1
	mov      r7, #0x114               ; 02247458 457fa0e3


Sub_0224745C::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224745C, 0x194 bytes
; calls: Sub_0224745C
; called from 1 known site(s)
	.arm
	mla      r8, r4, r7, r2           ; 0224745C 942728e0
	ldrb     r1, [r8, #0x6e8]         ; 02247460 e816d8e5
	cmp      r1, #0                   ; 02247464 000051e3
	beq      .loc_02247584            ; 02247468 4500000a
	ldr      r1, [r0]                 ; 0224746C 001090e5
	add      r6, r4, #6               ; 02247470 066084e2
	add      r1, r1, r3               ; 02247474 031081e0
	strb     r6, [r1, #0x4f7]         ; 02247478 f764c1e5
	add      r6, r8, #0x600           ; 0224747C 066c88e2
	ldrsb    r8, [r6, #0xe6]          ; 02247480 d68ed6e1
	ldr      r1, [r0]                 ; 02247484 001090e5
	mul      sb, r8, r5               ; 02247488 980509e0
	add      r8, r1, r3, lsl #3       ; 0224748C 838181e0
	add      r1, sb, #8               ; 02247490 081089e2
	str      r1, [r8, #0x364]         ; 02247494 641388e5
	ldrsb    r8, [r6, #0xe7]          ; 02247498 d78ed6e1
	cmp      r8, #2                   ; 0224749C 020058e3
	bne      .loc_022474D0            ; 022474A0 0a00001a
	ldrsb    r6, [r6, #0xe6]          ; 022474A4 d66ed6e1
	ldr      r1, [r0]                 ; 022474A8 001090e5
	mul      r8, r6, r5               ; 022474AC 960508e0
	add      r6, r8, #0x28            ; 022474B0 286088e2
	add      r1, r1, r3, lsl #3       ; 022474B4 831181e0
	str      r6, [r1, #0x3e4]         ; 022474B8 e46381e5
	ldr      r1, [r0]                 ; 022474BC 001090e5
	add      r6, r8, #0x18            ; 022474C0 186088e2
.loc_022474C4:
	add      r1, r1, r3, lsl #3       ; 022474C4 831181e0
	str      r6, [r1, #0x3a4]         ; 022474C8 a46381e5
	b        .loc_02247580            ; 022474CC 2b0000ea
.loc_022474D0:
	cmp      r8, #3                   ; 022474D0 030058e3
	bne      .loc_02247504            ; 022474D4 0a00001a
	ldr      r1, [r0]                 ; 022474D8 001090e5
	add      r8, sb, #0x40            ; 022474DC 408089e2
	add      r1, r1, r3, lsl #3       ; 022474E0 831181e0
	str      r8, [r1, #0x3e4]         ; 022474E4 e48381e5
	ldrsb    r6, [r6, #0xe6]          ; 022474E8 d66ed6e1
	ldr      r1, [r0]                 ; 022474EC 001090e5
	add      r6, r6, #1               ; 022474F0 016086e2
	mul      r8, r6, r5               ; 022474F4 960508e0
	add      r1, r1, r3, lsl #3       ; 022474F8 831181e0
	str      r8, [r1, #0x3a4]         ; 022474FC a48381e5
	b        .loc_02247580            ; 02247500 1e0000ea
.loc_02247504:
	cmp      r8, #4                   ; 02247504 040058e3
	bne      .loc_02247530            ; 02247508 0800001a
	ldrsb    r6, [r6, #0xe6]          ; 0224750C d66ed6e1
	ldr      r1, [r0]                 ; 02247510 001090e5
	mul      r8, r6, r5               ; 02247514 960508e0
	add      r6, r8, #0x58            ; 02247518 586088e2
	add      r1, r1, r3, lsl #3       ; 0224751C 831181e0
	str      r6, [r1, #0x3e4]         ; 02247520 e46381e5
	ldr      r1, [r0]                 ; 02247524 001090e5
	add      r6, r8, #0x48            ; 02247528 486088e2
	b        .loc_022474C4            ; 0224752C e4ffffea
.loc_02247530:
	cmp      r8, #5                   ; 02247530 050058e3
	bne      .loc_0224755C            ; 02247534 0800001a
	ldrsb    r6, [r6, #0xe6]          ; 02247538 d66ed6e1
	ldr      r1, [r0]                 ; 0224753C 001090e5
	mul      r8, r6, r5               ; 02247540 960508e0
	add      r6, r8, #0x70            ; 02247544 706088e2
	add      r1, r1, r3, lsl #3       ; 02247548 831181e0
	str      r6, [r1, #0x3e4]         ; 0224754C e46381e5
	ldr      r1, [r0]                 ; 02247550 001090e5
	add      r6, r8, #0x60            ; 02247554 606088e2
	b        .loc_022474C4            ; 02247558 d9ffffea
.loc_0224755C:
	ldrsb    r8, [r6, #0xe6]          ; 0224755C d68ed6e1
	ldr      r6, [r0]                 ; 02247560 006090e5
	mul      sb, r8, r5               ; 02247564 980509e0
	add      r8, sb, #0x18            ; 02247568 188089e2
	add      r6, r6, r3, lsl #3       ; 0224756C 836186e0
	str      r8, [r6, #0x3e4]         ; 02247570 e48386e5
	ldr      r6, [r0]                 ; 02247574 006090e5
	add      r6, r6, r3, lsl #3       ; 02247578 836186e0
	str      r1, [r6, #0x3a4]         ; 0224757C a41386e5
.loc_02247580:
	add      r3, r3, #1               ; 02247580 013083e2
.loc_02247584:
	add      r4, r4, #1               ; 02247584 014084e2
	cmp      r4, #5                   ; 02247588 050054e3
	blt      Sub_0224745C             ; 0224758C b2ffffba
	ldr      r0, [pc, #0x454]         ; 02247590 54049fe5
	mov      r3, #0xf0                ; 02247594 f030a0e3
	ldr      r2, [r0]                 ; 02247598 002090e5
	ldr      r1, [r2, #0x504]         ; 0224759C 041592e5
	tst      r1, #0x10                ; 022475A0 100011e3
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022475A4 f88fbd08
	mov      r1, #0xc0                ; 022475A8 c010a0e3
	str      r1, [r2, #0x40c]         ; 022475AC 0c1482e5
	ldr      r1, [r0]                 ; 022475B0 001090e5
	mov      r2, #0x80                ; 022475B4 8020a0e3
	str      r3, [r1, #0x410]         ; 022475B8 103481e5
	ldr      r1, [r0]                 ; 022475BC 001090e5
	str      r2, [r1, #0x414]         ; 022475C0 142481e5
	ldr      r0, [r0]                 ; 022475C4 000090e5
	str      r3, [r0, #0x418]         ; 022475C8 183480e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022475CC f88fbde8
.loc_022475D0:
	ldr      r1, [r4, #0x504]         ; 022475D0 041594e5
	tst      r1, #2                   ; 022475D4 020011e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022475D8 f88fbd18
	ldr      r5, [pc, #0x40c]         ; 022475DC 0c549fe5
	ldr      r2, [pc, #0x404]         ; 022475E0 04249fe5
	mov      r4, r0                   ; 022475E4 0040a0e1
	mov      r1, #0x30                ; 022475E8 3010a0e3
	mov      r7, #0xff                ; 022475EC ff70a0e3


Sub_022475F0::
; General logic (not yet identified)
; arm at 0x022475F0, 0x38 bytes
; calls: Sub_022475F0
; called from 1 known site(s)
	.arm
	ldr      r6, [r3]                 ; 022475F0 006093e5
	add      r6, r6, r0               ; 022475F4 006086e0
	add      r0, r0, #1               ; 022475F8 010080e2
	strb     r7, [r6, #0x4f4]         ; 022475FC f474c6e5
	cmp      r0, #8                   ; 02247600 080050e3
	blt      Sub_022475F0             ; 02247604 f9ffffba
	ldr      r0, [r2]                 ; 02247608 000092e5
	mov      r3, #0                   ; 0224760C 0030a0e3
	add      r0, r0, #0x500           ; 02247610 050c80e2
	strh     r3, [r0, #0x30]          ; 02247614 b033c0e1
	ldr      r0, [r2]                 ; 02247618 000092e5
	add      r0, r0, #0x500           ; 0224761C 050c80e2
	strh     r3, [r0, #0x40]          ; 02247620 b034c0e1
	mov      r0, r3                   ; 02247624 0300a0e1


Sub_02247628::
; Uses multiply instructions
; arm at 0x02247628, 0x40 bytes
; calls: Sub_02247628
; called from 1 known site(s)
	.arm
	mul      r7, r3, r1               ; 02247628 930107e0
	ldr      r6, [r2]                 ; 0224762C 006092e5
	add      r7, r7, #8               ; 02247630 087087e2
	add      r6, r6, r3, lsl #3       ; 02247634 836186e0
	str      r7, [r6, #0x324]         ; 02247638 247386e5
	ldr      r6, [r2]                 ; 0224763C 006092e5
	mov      r7, #0x114               ; 02247640 457fa0e3
	add      r6, r6, r3, lsl #3       ; 02247644 836186e0
	str      r0, [r6, #0x328]         ; 02247648 280386e5
	ldr      r6, [r2]                 ; 0224764C 006092e5
	add      r6, r6, r3               ; 02247650 036086e0
	add      r3, r3, #1               ; 02247654 013083e2
	strb     r0, [r6, #0x529]         ; 02247658 2905c6e5
	cmp      r3, #5                   ; 0224765C 050053e3
	blt      Sub_02247628             ; 02247660 f0ffffba
	mov      r3, r0                   ; 02247664 0030a0e1


Sub_02247668::
; Uses multiply instructions
; arm at 0x02247668, 0x80 bytes
; calls: Sub_02247668
; called from 1 known site(s)
	.arm
	mla      r8, r3, r7, r5           ; 02247668 935728e0
	ldrb     r6, [r8, #0x70]          ; 0224766C 7060d8e5
	cmp      r6, #0                   ; 02247670 000056e3
	ldrsbne  r6, [r8, #0x6e]          ; 02247674 de66d811
	cmpne    r6, #0x10                ; 02247678 10005613
	bge      .loc_022476C4            ; 0224767C 100000aa
	ldr      r6, [r2]                 ; 02247680 006092e5
	add      r6, r6, r0               ; 02247684 006086e0
	strb     r3, [r6, #0x4f4]         ; 02247688 f434c6e5
	ldrsb    r8, [r8, #0x6e]          ; 0224768C de86d8e1
	ldr      r6, [r2]                 ; 02247690 006092e5
	mul      sl, r8, r1               ; 02247694 98010ae0
	add      sb, sl, #8               ; 02247698 08908ae2
	add      r6, r6, r0, lsl #3       ; 0224769C 806186e0
	str      sb, [r6, #0x34c]         ; 022476A0 4c9386e5
	ldr      r6, [r2]                 ; 022476A4 006092e5
	add      r8, sl, #0x18            ; 022476A8 18808ae2
	add      r6, r6, r0, lsl #3       ; 022476AC 806186e0
	str      sb, [r6, #0x38c]         ; 022476B0 8c9386e5
	ldr      r6, [r2]                 ; 022476B4 006092e5
	add      r6, r6, r0, lsl #3       ; 022476B8 806186e0
	str      r8, [r6, #0x3cc]         ; 022476BC cc8386e5
	add      r0, r0, #1               ; 022476C0 010080e2
.loc_022476C4:
	add      r3, r3, #1               ; 022476C4 013083e2
	cmp      r3, #6                   ; 022476C8 060053e3
	mov      sl, #0x114               ; 022476CC 45afa0e3
	ldr      r6, [pc, #0x318]         ; 022476D0 18639fe5
	blt      Sub_02247668             ; 022476D4 e3ffffba
	mov      r7, #0                   ; 022476D8 0070a0e3
	mvn      r0, #0x2f                ; 022476DC 2f00e0e3
	mov      r8, r7                   ; 022476E0 0780a0e1
	add      fp, r0, #0x18            ; 022476E4 18b080e2


Sub_022476E8::
; Uses multiply instructions
; Contains a loop
; arm at 0x022476E8, 0x16C bytes
; calls: Sub_022476E8
; called from 1 known site(s)
	.arm
	mla      r5, r8, sl, r6           ; 022476E8 986a25e0
	ldrb     r3, [r5, #0x6e8]         ; 022476EC e836d5e5
	cmp      r3, #0                   ; 022476F0 000053e3
	beq      .loc_0224782C            ; 022476F4 4c00000a
	add      sb, r5, #0x600           ; 022476F8 069c85e2
	add      r5, r8, #6               ; 022476FC 065088e2
	ldr      r3, [r2]                 ; 02247700 003092e5
	add      r3, r3, r7               ; 02247704 073083e0
	strb     r5, [r3, #0x4f7]         ; 02247708 f754c3e5
	ldrsb    ip, [sb, #0xe6]          ; 0224770C d6ced9e1
	ldr      r3, [r2]                 ; 02247710 003092e5
	mul      r5, ip, r1               ; 02247714 9c0105e0
	add      ip, r3, r7, lsl #3       ; 02247718 87c183e0
	add      r3, r5, #8               ; 0224771C 083085e2
	str      r3, [ip, #0x364]         ; 02247720 64338ce5
	ldr      ip, [r2]                 ; 02247724 00c092e5
	add      ip, ip, r7, lsl #3       ; 02247728 87c18ce0
	str      r4, [ip, #0x368]         ; 0224772C 68438ce5
	ldrsb    ip, [sb, #0xe7]          ; 02247730 d7ced9e1
	cmp      ip, #2                   ; 02247734 02005ce3
	bne      .loc_02247768            ; 02247738 0a00001a
	ldrsb    r5, [sb, #0xe6]          ; 0224773C d65ed9e1
	ldr      r3, [r2]                 ; 02247740 003092e5
	mul      sb, r5, r1               ; 02247744 950109e0
	add      r3, r3, r7, lsl #3       ; 02247748 873183e0
	add      r5, sb, #0x28            ; 0224774C 285089e2
	str      r5, [r3, #0x3e4]         ; 02247750 e45383e5
	add      r5, sb, #0x18            ; 02247754 185089e2
.loc_02247758:
	ldr      r3, [r2]                 ; 02247758 003092e5
	add      r3, r3, r7, lsl #3       ; 0224775C 873183e0
	str      r5, [r3, #0x3a4]         ; 02247760 a45383e5
	b        .loc_02247810            ; 02247764 290000ea
.loc_02247768:
	cmp      ip, #3                   ; 02247768 03005ce3
	bne      .loc_0224779C            ; 0224776C 0a00001a
	add      r5, r5, #0x40            ; 02247770 405085e2
	ldr      r3, [r2]                 ; 02247774 003092e5
	add      r3, r3, r7, lsl #3       ; 02247778 873183e0
	str      r5, [r3, #0x3e4]         ; 0224777C e45383e5
	ldrsb    r5, [sb, #0xe6]          ; 02247780 d65ed9e1
	ldr      r3, [r2]                 ; 02247784 003092e5
	add      r5, r5, #1               ; 02247788 015085e2
	mul      sb, r5, r1               ; 0224778C 950109e0
	add      r3, r3, r7, lsl #3       ; 02247790 873183e0
	str      sb, [r3, #0x3a4]         ; 02247794 a49383e5
	b        .loc_02247810            ; 02247798 1c0000ea
.loc_0224779C:
	cmp      ip, #4                   ; 0224779C 04005ce3
	bne      .loc_022477C4            ; 022477A0 0700001a
	ldrsb    r5, [sb, #0xe6]          ; 022477A4 d65ed9e1
	ldr      r3, [r2]                 ; 022477A8 003092e5
	mul      sb, r5, r1               ; 022477AC 950109e0
	add      r3, r3, r7, lsl #3       ; 022477B0 873183e0
	add      r5, sb, #0x58            ; 022477B4 585089e2
	str      r5, [r3, #0x3e4]         ; 022477B8 e45383e5
	add      r5, sb, #0x48            ; 022477BC 485089e2
	b        .loc_02247758            ; 022477C0 e4ffffea
.loc_022477C4:
	cmp      ip, #5                   ; 022477C4 05005ce3
	bne      .loc_022477EC            ; 022477C8 0700001a
	ldrsb    r5, [sb, #0xe6]          ; 022477CC d65ed9e1
	ldr      r3, [r2]                 ; 022477D0 003092e5
	mul      sb, r5, r1               ; 022477D4 950109e0
	add      r3, r3, r7, lsl #3       ; 022477D8 873183e0
	add      r5, sb, #0x70            ; 022477DC 705089e2
	str      r5, [r3, #0x3e4]         ; 022477E0 e45383e5
	add      r5, sb, #0x60            ; 022477E4 605089e2
	b        .loc_02247758            ; 022477E8 daffffea
.loc_022477EC:
	ldrsb    sb, [sb, #0xe6]          ; 022477EC d69ed9e1
	ldr      r5, [r2]                 ; 022477F0 005092e5
	mul      ip, sb, r1               ; 022477F4 99010ce0
	add      sb, ip, #0x18            ; 022477F8 18908ce2
	add      r5, r5, r7, lsl #3       ; 022477FC 875185e0
	str      sb, [r5, #0x3e4]         ; 02247800 e49385e5
	ldr      r5, [r2]                 ; 02247804 005092e5
	add      r5, r5, r7, lsl #3       ; 02247808 875185e0
	str      r3, [r5, #0x3a4]         ; 0224780C a43385e5
.loc_02247810:
	ldr      r3, [r2]                 ; 02247810 003092e5
	add      r3, r3, r7, lsl #3       ; 02247814 873183e0
	str      r0, [r3, #0x3e8]         ; 02247818 e80383e5
	ldr      r3, [r2]                 ; 0224781C 003092e5
	add      r3, r3, r7, lsl #3       ; 02247820 873183e0
	str      fp, [r3, #0x3a8]         ; 02247824 a8b383e5
	add      r7, r7, #1               ; 02247828 017087e2
.loc_0224782C:
	add      r8, r8, #1               ; 0224782C 018088e2
	cmp      r8, #5                   ; 02247830 050058e3
	blt      Sub_022476E8             ; 02247834 abffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02247838 f88fbde8
.loc_0224783C:
	ldr      r2, [r4, #0x504]         ; 0224783C 042594e5
	tst      r2, #8                   ; 02247840 080012e3
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02247844 f88fbd18
	mov      r7, r0                   ; 02247848 0070a0e1
	mov      r5, #0xff                ; 0224784C ff50a0e3
	mov      r2, r0                   ; 02247850 0020a0e1


Sub_02247854::
; General logic (not yet identified)
; arm at 0x02247854, 0x30 bytes
; calls: Sub_02247854
; called from 1 known site(s)
	.arm
	ldr      r4, [r3]                 ; 02247854 004093e5
	add      r4, r4, r7               ; 02247858 074084e0
	strb     r5, [r4, #0x4f4]         ; 0224785C f454c4e5
	ldr      r4, [r3]                 ; 02247860 004093e5
	add      r4, r4, r7               ; 02247864 074084e0
	add      r7, r7, #1               ; 02247868 017087e2
	strb     r2, [r4, #0x526]         ; 0224786C 2625c4e5
	cmp      r7, #8                   ; 02247870 080057e3
	blt      Sub_02247854             ; 02247874 f6ffffba
	ldr      r4, [r3]                 ; 02247878 004093e5
	add      r4, r4, #0x500           ; 0224787C 054c84e2
	strh     r2, [r4, #0x32]          ; 02247880 b223c4e1


Sub_02247884::
; Uses multiply instructions
; arm at 0x02247884, 0x34 bytes
; calls: Sub_02247884
; called from 1 known site(s)
	.arm
	mul      r5, r2, r1               ; 02247884 920105e0
	ldr      r4, [r3]                 ; 02247888 004093e5
	add      r5, r5, #8               ; 0224788C 085085e2
	add      r4, r4, r2, lsl #3       ; 02247890 824184e0
	str      r5, [r4, #0x2fc]         ; 02247894 fc5284e5
	ldr      r4, [r3]                 ; 02247898 004093e5
	add      r4, r4, r2, lsl #3       ; 0224789C 824184e0
	add      r2, r2, #1               ; 022478A0 012082e2
	str      r6, [r4, #0x300]         ; 022478A4 006384e5
	cmp      r2, #5                   ; 022478A8 050052e3
	blt      Sub_02247884             ; 022478AC f4ffffba
	mov      r7, #5                   ; 022478B0 0570a0e3
	mov      r4, #0x150               ; 022478B4 154ea0e3


Sub_022478B8::
; Uses multiply instructions
; arm at 0x022478B8, 0x3C bytes
; calls: Sub_022478B8
; called from 1 known site(s)
	.arm
	mul      r5, r7, r1               ; 022478B8 970105e0
	ldr      r2, [r3]                 ; 022478BC 002093e5
	sub      r5, r5, #0x88            ; 022478C0 885045e2
	add      r2, r2, r7, lsl #3       ; 022478C4 872182e0
	str      r5, [r2, #0x2fc]         ; 022478C8 fc5282e5
	ldr      r2, [r3]                 ; 022478CC 002093e5
	ldr      r5, [pc, #0x118]         ; 022478D0 18519fe5
	add      r2, r2, r7, lsl #3       ; 022478D4 872182e0
	add      r7, r7, #1               ; 022478D8 017087e2
	str      r4, [r2, #0x300]         ; 022478DC 004382e5
	cmp      r7, #8                   ; 022478E0 080057e3
	blt      Sub_022478B8             ; 022478E4 f3ffffba
	mov      sl, #0x114               ; 022478E8 45afa0e3
	mov      sb, #0                   ; 022478EC 0090a0e3
	mov      r4, #0x150               ; 022478F0 154ea0e3


Sub_022478F4::
; Uses multiply instructions
; arm at 0x022478F4, 0x100 bytes
; calls: Sub_022478F4
; called from 1 known site(s)
	.arm
	mla      r7, sb, sl, r5           ; 022478F4 995a27e0
	ldrb     r2, [r7, #0x70]          ; 022478F8 7020d7e5
	cmp      r2, #0                   ; 022478FC 000052e3
	beq      .loc_0224798C            ; 02247900 2100000a
	ldrsb    r7, [r7, #0x6e]          ; 02247904 de76d7e1
	cmp      r7, #0x10                ; 02247908 100057e3
	mullt    r2, r7, r1               ; 0224790C 970102b0
	addlt    r7, r2, #8               ; 02247910 087082b2
	andge    r2, r7, #0xf             ; 02247914 0f2007a2
	mulge    r7, r2, r1               ; 02247918 920107a0
	ldr      r2, [r3]                 ; 0224791C 002093e5
	addge    r7, r7, #0x68            ; 02247920 687087a2
	add      r2, r2, r0               ; 02247924 002082e0
	strb     sb, [r2, #0x4f4]         ; 02247928 f494c2e5
	ldr      r2, [r3]                 ; 0224792C 002093e5
	movlt    r8, r6                   ; 02247930 0680a0b1
	add      r2, r2, r0, lsl #3       ; 02247934 802182e0
	str      r7, [r2, #0x34c]         ; 02247938 4c7382e5
	movge    r8, r4                   ; 0224793C 0480a0a1
	ldr      fp, [r3]                 ; 02247940 00b093e5
	sub      lr, r8, #0x18            ; 02247944 18e048e2
	add      fp, fp, r0, lsl #3       ; 02247948 80b18be0
	sub      r2, r8, #0x30            ; 0224794C 302048e2
	str      r8, [fp, #0x350]         ; 02247950 50838be5
	ldr      r8, [r3]                 ; 02247954 008093e5
	add      ip, r7, #0x10            ; 02247958 10c087e2
	add      r8, r8, r0, lsl #3       ; 0224795C 808188e0
	str      r7, [r8, #0x38c]         ; 02247960 8c7388e5
	ldr      r7, [r3]                 ; 02247964 007093e5
	add      r7, r7, r0, lsl #3       ; 02247968 807187e0
	str      lr, [r7, #0x390]         ; 0224796C 90e387e5
	ldr      r7, [r3]                 ; 02247970 007093e5
	add      r7, r7, r0, lsl #3       ; 02247974 807187e0
	str      ip, [r7, #0x3cc]         ; 02247978 ccc387e5
	ldr      r7, [r3]                 ; 0224797C 007093e5
	add      r7, r7, r0, lsl #3       ; 02247980 807187e0
	str      r2, [r7, #0x3d0]         ; 02247984 d02387e5
	add      r0, r0, #1               ; 02247988 010080e2
.loc_0224798C:
	add      sb, sb, #1               ; 0224798C 019089e2
	cmp      sb, #6                   ; 02247990 060059e3
	ldr      r2, [pc, #0x50]          ; 02247994 50209fe5
	mov      r7, #0x30                ; 02247998 3070a0e3
	blt      Sub_022478F4             ; 0224799C d4ffffba
	ldr      r1, [r2]                 ; 022479A0 001092e5
	mov      r3, #0xf0                ; 022479A4 f030a0e3
	ldr      r0, [r1, #0x504]         ; 022479A8 040591e5
	tst      r0, #0x10                ; 022479AC 100010e3
	beq      .loc_022479D8            ; 022479B0 0800000a
	mov      r0, #0xc0                ; 022479B4 c000a0e3
	str      r0, [r1, #0x40c]         ; 022479B8 0c0481e5
	ldr      r0, [r2]                 ; 022479BC 000092e5
	mov      r1, #0x80                ; 022479C0 8010a0e3
	str      r3, [r0, #0x410]         ; 022479C4 103480e5
	ldr      r0, [r2]                 ; 022479C8 000092e5
	str      r1, [r0, #0x414]         ; 022479CC 141480e5
	ldr      r0, [r2]                 ; 022479D0 000092e5
	str      r3, [r0, #0x418]         ; 022479D4 183480e5
.loc_022479D8:
	ldr      r0, [r2]                 ; 022479D8 000092e5
	str      r7, [r0, #0x41c]         ; 022479DC 1c7480e5
	ldr      r0, [r2]                 ; 022479E0 000092e5
	str      r3, [r0, #0x420]         ; 022479E4 203480e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022479E8 f88fbde8
	.word    0x0225F900          ; 022479EC
	.word    0x0225FB7C          ; 022479F0


Sub_022479F4::
; Leaf function (calls nothing)
; arm at 0x022479F4, 0x34 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [pc, #0x24]          ; 022479F4 24309fe5
	ldr      ip, [pc, #0x24]          ; 022479F8 24c09fe5
	ldr      r2, [r3]                 ; 022479FC 002093e5
	str      ip, [r2, #0x4fc]         ; 02247A00 fcc482e5
	ldr      r2, [r3]                 ; 02247A04 002093e5
	add      r2, r2, #0x500           ; 02247A08 052c82e2
	strh     r0, [r2, #0x34]          ; 02247A0C b403c2e1
	ldr      r0, [r3]                 ; 02247A10 000093e5
	add      r0, r0, #0x500           ; 02247A14 050c80e2
	strh     r1, [r0, #0x36]          ; 02247A18 b613c0e1
	bx       lr                       ; 02247A1C 1eff2fe1
	.word    0x0225F900          ; 02247A20
	.word    0x00000514          ; 02247A24


Sub_02247A28::
; Leaf function (calls nothing)
; arm at 0x02247A28, 0x20 bytes
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02247A28 70402de9
	cmp      r1, #0                   ; 02247A2C 000051e3
	mov      r6, #0                   ; 02247A30 0060a0e3
	mov      r2, #0x114               ; 02247A34 452fa0e3
	bne      .loc_02247A90            ; 02247A38 1400001a
	ldr      r5, [pc, #0xa0]          ; 02247A3C a0509fe5
	ldr      r3, [pc, #0xa0]          ; 02247A40 a0309fe5
	mov      r4, r6                   ; 02247A44 0640a0e1


Sub_02247A48::
; Uses multiply instructions
; arm at 0x02247A48, 0x54 bytes
; calls: Sub_02247A48
; called from 1 known site(s)
	.arm
	ldr      lr, [r3]                 ; 02247A48 00e093e5
	add      r1, lr, r6, lsl #3       ; 02247A4C 86118ee0
	ldr      r1, [r1, #0x34c]         ; 02247A50 4c1391e5
	cmp      r1, #0                   ; 02247A54 000051e3
	beq      .loc_02247A78            ; 02247A58 0600000a
	add      r1, lr, r6               ; 02247A5C 06108ee0
	ldrb     ip, [r1, #0x4f4]         ; 02247A60 f4c4d1e5
	mla      r1, ip, r2, r5           ; 02247A64 9c5221e0
	ldrsb    r1, [r1, #0x6e]          ; 02247A68 de16d1e1
	cmp      r0, r1                   ; 02247A6C 010050e1
	addeq    r1, lr, r6, lsl #2       ; 02247A70 06118e00
	streq    r4, [r1, #0x460]         ; 02247A74 60448105
.loc_02247A78:
	add      r1, r6, #1               ; 02247A78 011086e2
	lsl      r1, r1, #0x10            ; 02247A7C 0118a0e1
	lsr      r6, r1, #0x10            ; 02247A80 2168a0e1
	cmp      r6, #3                   ; 02247A84 030056e3
	blo      Sub_02247A48             ; 02247A88 eeffff3a
	pop      {r4, r5, r6, pc}         ; 02247A8C 7080bde8
.loc_02247A90:
	ldr      lr, [pc, #0x4c]          ; 02247A90 4ce09fe5
	ldr      r3, [pc, #0x4c]          ; 02247A94 4c309fe5
	mov      ip, r6                   ; 02247A98 06c0a0e1


Sub_02247A9C::
; Uses multiply instructions
; arm at 0x02247A9C, 0x50 bytes
; calls: Sub_02247A9C
; called from 1 known site(s)
	.arm
	ldr      r5, [r3]                 ; 02247A9C 005093e5
	add      r1, r5, r6, lsl #3       ; 02247AA0 861185e0
	ldr      r1, [r1, #0x364]         ; 02247AA4 641391e5
	cmp      r1, #0                   ; 02247AA8 000051e3
	beq      .loc_02247ACC            ; 02247AAC 0600000a
	add      r1, r5, r6               ; 02247AB0 061085e0
	ldrb     r4, [r1, #0x4f7]         ; 02247AB4 f744d1e5
	mla      r1, r4, r2, lr           ; 02247AB8 94e221e0
	ldrsb    r1, [r1, #0x6e]          ; 02247ABC de16d1e1
	cmp      r0, r1                   ; 02247AC0 010050e1
	addeq    r1, r5, r6, lsl #2       ; 02247AC4 06118500
	streq    ip, [r1, #0x46c]         ; 02247AC8 6cc48105
.loc_02247ACC:
	add      r1, r6, #1               ; 02247ACC 011086e2
	lsl      r1, r1, #0x10            ; 02247AD0 0118a0e1
	lsr      r6, r1, #0x10            ; 02247AD4 2168a0e1
	cmp      r6, #5                   ; 02247AD8 050056e3
	blo      Sub_02247A9C             ; 02247ADC eeffff3a
	pop      {r4, r5, r6, pc}         ; 02247AE0 7080bde8
	.word    0x0225FB7C          ; 02247AE4
	.word    0x0225F900          ; 02247AE8


Sub_02247AEC::
; General logic (not yet identified)
; arm at 0x02247AEC, 0xC bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x34]          ; 02247AEC 34009fe5
	mov      r1, #0                   ; 02247AF0 0010a0e3
	ldr      r2, [r0]                 ; 02247AF4 002090e5


Sub_02247AF8::
; General logic (not yet identified)
; arm at 0x02247AF8, 0x34 bytes
; calls: Sub_02247AF8
; called from 1 known site(s)
	.arm
	add      r0, r2, r1, lsl #2       ; 02247AF8 010182e0
	ldr      r0, [r0, #0x460]         ; 02247AFC 600490e5
	cmp      r0, #0                   ; 02247B00 000050e3
	movge    r0, #1                   ; 02247B04 0100a0a3
	bxge     lr                       ; 02247B08 1eff2fa1
	add      r0, r1, #1               ; 02247B0C 010081e2
	lsl      r0, r0, #0x10            ; 02247B10 0008a0e1
	lsr      r1, r0, #0x10            ; 02247B14 2018a0e1
	cmp      r1, #8                   ; 02247B18 080051e3
	blo      Sub_02247AF8             ; 02247B1C f5ffff3a
	mov      r0, #0                   ; 02247B20 0000a0e3
	bx       lr                       ; 02247B24 1eff2fe1
	.word    0x0225F900          ; 02247B28


Sub_02247B2C::
; Leaf function (calls nothing)
; arm at 0x02247B2C, 0x50 bytes
; called from 7 known site(s)
	.arm
	ldr      r0, [pc, #0x44]          ; 02247B2C 44009fe5
	ldr      r0, [r0]                 ; 02247B30 000090e5
	ldr      r0, [r0, #0x4fc]         ; 02247B34 fc0490e5
	cmp      r0, #0x1f4               ; 02247B38 7d0f50e3
	bgt      .loc_02247B50            ; 02247B3C 030000ca
	bge      .loc_02247B68            ; 02247B40 080000aa
	cmp      r0, #0                   ; 02247B44 000050e3
	beq      .loc_02247B68            ; 02247B48 0600000a
	b        .loc_02247B70            ; 02247B4C 070000ea
.loc_02247B50:
	cmp      r0, #0x258               ; 02247B50 960f50e3
	bgt      .loc_02247B60            ; 02247B54 010000ca
	beq      .loc_02247B68            ; 02247B58 0200000a
	b        .loc_02247B70            ; 02247B5C 030000ea
.loc_02247B60:
	cmp      r0, #0x4b0               ; 02247B60 4b0e50e3
	bne      .loc_02247B70            ; 02247B64 0100001a
.loc_02247B68:
	mov      r0, #0                   ; 02247B68 0000a0e3
	bx       lr                       ; 02247B6C 1eff2fe1
.loc_02247B70:
	mov      r0, #1                   ; 02247B70 0100a0e3
	bx       lr                       ; 02247B74 1eff2fe1
	.word    0x0225F900          ; 02247B78


Sub_02247B7C::
; Leaf function (calls nothing)
; arm at 0x02247B7C, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02247B7C 14009fe5
	ldr      r0, [r0]                 ; 02247B80 000090e5
	ldr      r0, [r0, #0x500]         ; 02247B84 000590e5
	cmp      r0, #0                   ; 02247B88 000050e3
	movne    r0, #1                   ; 02247B8C 0100a013
	moveq    r0, #0                   ; 02247B90 0000a003
	bx       lr                       ; 02247B94 1eff2fe1
	.word    0x0225F900          ; 02247B98


BattleHpMpBarRetargetB::
; Leaf function (calls nothing)
; arm at 0x02247B9C, 0x14 bytes
; called from 11 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02247B9C f84f2de9
	ldr      fp, [pc, #0x2b8]         ; 02247BA0 b8b29fe5
	ldr      r5, [pc, #0x2b8]         ; 02247BA4 b8529fe5
	mov      sl, #0                   ; 02247BA8 00a0a0e3
	mvn      r4, #0                   ; 02247BAC 0040e0e3


Sub_02247BB0::
; Uses multiply instructions
; arm at 0x02247BB0, 0x88 bytes
; calls: Sub_02247C38
; called from 1 known site(s)
	.arm
	lsl      sb, sl, #1               ; 02247BB0 8a90a0e1
	ldr      r1, [r5]                 ; 02247BB4 001095e5
	add      r0, r1, sb, lsl #2       ; 02247BB8 090181e0
	ldr      r0, [r0, #0x424]         ; 02247BBC 240490e5
	cmp      r0, r4                   ; 02247BC0 040050e1
	beq      .loc_02247D24            ; 02247BC4 5600000a
	add      r1, r1, sl               ; 02247BC8 0a1081e0
	ldrb     r3, [r1, #0x4f4]         ; 02247BCC f434d1e5
	ldr      r1, [pc, #0x290]         ; 02247BD0 90129fe5
	mov      r2, #0x114               ; 02247BD4 452fa0e3
	mla      r1, r3, r2, r1           ; 02247BD8 931221e0
	cmp      r0, r4                   ; 02247BDC 040050e1
	ldr      r8, [r1, #0x34]          ; 02247BE0 348091e5
	ldrsh    r7, [r1, #0x3c]          ; 02247BE4 fc73d1e1
	beq      .loc_02247C60            ; 02247BE8 1c00000a
	bl       Sub_0209AD9C             ; 02247BEC 6a4cf9eb
	cmp      r0, r8                   ; 02247BF0 080050e1
	beq      .loc_02247C60            ; 02247BF4 1900000a
	sub      r0, r0, r8               ; 02247BF8 080040e0
	bl       Sub_02023CB0             ; 02247BFC 2b70f7eb
	mov      r1, r0                   ; 02247C00 0010a0e1
	ldr      r0, [pc, #0x260]         ; 02247C04 60029fe5
	bl       Sub_020246D8             ; 02247C08 b272f7eb
	mov      r6, r0                   ; 02247C0C 0060a0e1
	mov      r1, #0                   ; 02247C10 0010a0e3
	bl       Sub_02023AA4             ; 02247C14 a26ff7eb
	mov      r1, r6                   ; 02247C18 0610a0e1
	mov      r0, fp                   ; 02247C1C 0b00a0e1
	bls      Sub_02247C38             ; 02247C20 0400009a
	bl       Sub_020246D8             ; 02247C24 ab72f7eb
	mov      r1, r0                   ; 02247C28 0010a0e1
	mov      r0, #0x3f000000          ; 02247C2C 3f04a0e3
	bl       Sub_020248B8             ; 02247C30 2073f7eb
	b        .loc_02247C44            ; 02247C34 020000ea


Sub_02247C38::
; General logic (not yet identified)
; arm at 0x02247C38, 0x90 bytes
; calls: Sub_02247CC8
; called from 1 known site(s)
	.arm
	bl       Sub_020246D8             ; 02247C38 a672f7eb
	mov      r1, #0x3f000000          ; 02247C3C 3f14a0e3
	bl       Sub_02024AE8             ; 02247C40 a873f7eb
.loc_02247C44:
	bl       Sub_02024358             ; 02247C44 c371f7eb
	mov      r1, r8                   ; 02247C48 0810a0e1
	mov      r2, r0                   ; 02247C4C 0020a0e1
	ldr      r0, [r5]                 ; 02247C50 000095e5
	add      r0, r0, sb, lsl #2       ; 02247C54 090180e0
	ldr      r0, [r0, #0x424]         ; 02247C58 240490e5
	bl       Sub_0209AC94             ; 02247C5C 0c4cf9eb
.loc_02247C60:
	ldr      r0, [r5]                 ; 02247C60 000095e5
	add      r0, r0, sb, lsl #2       ; 02247C64 090180e0
	ldr      r0, [r0, #0x428]         ; 02247C68 280490e5
	cmp      r0, r4                   ; 02247C6C 040050e1
	beq      .loc_02247CF0            ; 02247C70 1e00000a
	bl       Sub_0209AD9C             ; 02247C74 484cf9eb
	lsl      r0, r0, #0x10            ; 02247C78 0008a0e1
	asr      r0, r0, #0x10            ; 02247C7C 4008a0e1
	cmp      r0, r7                   ; 02247C80 070050e1
	beq      .loc_02247CF0            ; 02247C84 1900000a
	sub      r0, r0, r7               ; 02247C88 070040e0
	bl       Sub_02023CB0             ; 02247C8C 0770f7eb
	mov      r1, r0                   ; 02247C90 0010a0e1
	ldr      r0, [pc, #0x1d0]         ; 02247C94 d0019fe5
	bl       Sub_020246D8             ; 02247C98 8e72f7eb
	mov      r6, r0                   ; 02247C9C 0060a0e1
	mov      r1, #0                   ; 02247CA0 0010a0e3
	bl       Sub_02023AA4             ; 02247CA4 7e6ff7eb
	mov      r1, r6                   ; 02247CA8 0610a0e1
	mov      r0, fp                   ; 02247CAC 0b00a0e1
	bls      Sub_02247CC8             ; 02247CB0 0400009a
	bl       Sub_020246D8             ; 02247CB4 8772f7eb
	mov      r1, r0                   ; 02247CB8 0010a0e1
	mov      r0, #0x3f000000          ; 02247CBC 3f04a0e3
	bl       Sub_020248B8             ; 02247CC0 fc72f7eb
	b        .loc_02247CD4            ; 02247CC4 020000ea


Sub_02247CC8::
; Uses multiply instructions
; arm at 0x02247CC8, 0x88 bytes
; calls: Sub_0223E8BC, Sub_02247BB0
; called from 1 known site(s)
	.arm
	bl       Sub_020246D8             ; 02247CC8 8272f7eb
	mov      r1, #0x3f000000          ; 02247CCC 3f14a0e3
	bl       Sub_02024AE8             ; 02247CD0 8473f7eb
.loc_02247CD4:
	bl       Sub_02024358             ; 02247CD4 9f71f7eb
	mov      r1, r7                   ; 02247CD8 0710a0e1
	mov      r2, r0                   ; 02247CDC 0020a0e1
	ldr      r0, [r5]                 ; 02247CE0 000095e5
	add      r0, r0, sb, lsl #2       ; 02247CE4 090180e0
	ldr      r0, [r0, #0x428]         ; 02247CE8 280490e5
	bl       Sub_0209AC94             ; 02247CEC e84bf9eb
.loc_02247CF0:
	ldr      r0, [r5]                 ; 02247CF0 000095e5
	mov      r1, #0x114               ; 02247CF4 451fa0e3
	add      r0, r0, sl               ; 02247CF8 0a0080e0
	ldrb     r2, [r0, #0x4f4]         ; 02247CFC f424d0e5
	ldr      r0, [pc, #0x160]         ; 02247D00 60019fe5
	mla      r0, r2, r1, r0           ; 02247D04 920120e0
	bl       Sub_0223E8BC             ; 02247D08 ebdaffeb
	ldr      r2, [r5]                 ; 02247D0C 002095e5
	mov      r1, r0                   ; 02247D10 0010a0e1
	add      r0, sl, #0x12            ; 02247D14 12008ae2
	add      r2, r2, #0x268           ; 02247D18 9a2f82e2
	add      r0, r2, r0, lsl #2       ; 02247D1C 000182e0
	bl       Sub_020CA930             ; 02247D20 020bfaeb
.loc_02247D24:
	add      r0, sl, #1               ; 02247D24 01008ae2
	lsl      r0, r0, #0x10            ; 02247D28 0008a0e1
	asr      sl, r0, #0x10            ; 02247D2C 40a8a0e1
	cmp      sl, #3                   ; 02247D30 03005ae3
	blt      Sub_02247BB0             ; 02247D34 9dffffba
	ldr      r6, [pc, #0x120]         ; 02247D38 20619fe5
	ldr      r8, [pc, #0x124]         ; 02247D3C 24819fe5
	ldr      r5, [pc, #0x11c]         ; 02247D40 1c519fe5
	mov      fp, #0x3f000000          ; 02247D44 3fb4a0e3
	mov      sb, #0                   ; 02247D48 0090a0e3
	mvn      r4, #0                   ; 02247D4C 0040e0e3


Sub_02247D50::
; Uses multiply instructions
; arm at 0x02247D50, 0x74 bytes
; calls: Sub_02247DC4
; called from 1 known site(s)
	.arm
	ldr      r1, [r5]                 ; 02247D50 001095e5
	add      r0, r1, sb, lsl #2       ; 02247D54 090181e0
	ldr      r0, [r0, #0x43c]         ; 02247D58 3c0490e5
	cmp      r0, r4                   ; 02247D5C 040050e1
	beq      .loc_02247E1C            ; 02247D60 2d00000a
	add      r1, r1, sb               ; 02247D64 091081e0
	ldrb     r2, [r1, #0x4f7]         ; 02247D68 f724d1e5
	mov      r1, #0x114               ; 02247D6C 451fa0e3
	cmp      r0, r4                   ; 02247D70 040050e1
	mla      r1, r2, r1, r8           ; 02247D74 928121e0
	ldr      sl, [r1, #0x34]          ; 02247D78 34a091e5
	beq      .loc_02247DEC            ; 02247D7C 1a00000a
	bl       Sub_0209AD9C             ; 02247D80 054cf9eb
	sub      r0, r0, sl               ; 02247D84 0a0040e0
	bl       Sub_02023CB0             ; 02247D88 c86ff7eb
	mov      r1, r0                   ; 02247D8C 0010a0e1
	ldr      r0, [pc, #0xd4]          ; 02247D90 d4009fe5
	bl       Sub_020246D8             ; 02247D94 4f72f7eb
	mov      r7, r0                   ; 02247D98 0070a0e1
	mov      r1, #0                   ; 02247D9C 0010a0e3
	bl       Sub_02023AA4             ; 02247DA0 3f6ff7eb
	mov      r0, r6                   ; 02247DA4 0600a0e1
	mov      r1, r7                   ; 02247DA8 0710a0e1
	bls      Sub_02247DC4             ; 02247DAC 0400009a
	bl       Sub_020246D8             ; 02247DB0 4872f7eb
	mov      r1, r0                   ; 02247DB4 0010a0e1
	mov      r0, fp                   ; 02247DB8 0b00a0e1
	bl       Sub_020248B8             ; 02247DBC bd72f7eb
	b        .loc_02247DD0            ; 02247DC0 020000ea


Sub_02247DC4::
; Uses multiply instructions
; arm at 0x02247DC4, 0x78 bytes
; calls: Sub_0223E8BC, Sub_02247D50
; called from 1 known site(s)
	.arm
	bl       Sub_020246D8             ; 02247DC4 4372f7eb
	mov      r1, fp                   ; 02247DC8 0b10a0e1
	bl       Sub_02024AE8             ; 02247DCC 4573f7eb
.loc_02247DD0:
	bl       Sub_02024358             ; 02247DD0 6071f7eb
	mov      r1, sl                   ; 02247DD4 0a10a0e1
	mov      r2, r0                   ; 02247DD8 0020a0e1
	ldr      r0, [r5]                 ; 02247DDC 000095e5
	add      r0, r0, sb, lsl #2       ; 02247DE0 090180e0
	ldr      r0, [r0, #0x43c]         ; 02247DE4 3c0490e5
	bl       Sub_0209AC94             ; 02247DE8 a94bf9eb
.loc_02247DEC:
	ldr      r0, [r5]                 ; 02247DEC 000095e5
	add      r0, r0, sb               ; 02247DF0 090080e0
	ldrb     r1, [r0, #0x4f7]         ; 02247DF4 f714d0e5
	mov      r0, #0x114               ; 02247DF8 450fa0e3
	mla      r0, r1, r0, r8           ; 02247DFC 918020e0
	bl       Sub_0223E8BC             ; 02247E00 addaffeb
	ldr      r2, [r5]                 ; 02247E04 002095e5
	mov      r1, r0                   ; 02247E08 0010a0e1
	add      r2, r2, #0x268           ; 02247E0C 9a2f82e2
	add      r0, sb, #0x15            ; 02247E10 150089e2
	add      r0, r2, r0, lsl #2       ; 02247E14 000182e0
	bl       Sub_020CA930             ; 02247E18 c40afaeb
.loc_02247E1C:
	add      r0, sb, #1               ; 02247E1C 010089e2
	lsl      r0, r0, #0x10            ; 02247E20 0008a0e1
	asr      sb, r0, #0x10            ; 02247E24 4098a0e1
	cmp      sb, #5                   ; 02247E28 050059e3
	blt      Sub_02247D50             ; 02247E2C c7ffffba
	mov      r3, #0                   ; 02247E30 0030a0e3
	ldr      r1, [pc, #0x28]          ; 02247E34 28109fe5
	mov      r4, r3                   ; 02247E38 0340a0e1


Sub_02247E3C::
; General logic (not yet identified)
; arm at 0x02247E3C, 0x34 bytes
; calls: Sub_02247E3C
; called from 1 known site(s)
	.arm
	add      r0, r4, #1               ; 02247E3C 010084e2
	ldr      r2, [r1]                 ; 02247E40 002091e5
	lsl      r0, r0, #0x10            ; 02247E44 0008a0e1
	add      r2, r2, r4               ; 02247E48 042082e0
	asr      r4, r0, #0x10            ; 02247E4C 4048a0e1
	strb     r3, [r2, #0x526]         ; 02247E50 2635c2e5
	cmp      r4, #8                   ; 02247E54 080054e3
	blt      Sub_02247E3C             ; 02247E58 f7ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02247E5C f88fbde8
	.word    0x45800000          ; 02247E60
	.word    0x0225F900          ; 02247E64
	.word    0x0225FB7C          ; 02247E68
	.word    0x3C23D70A          ; 02247E6C


Sub_02247E70::
; Leaf function (calls nothing)
; arm at 0x02247E70, 0x50 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x44]          ; 02247E70 44109fe5
	ldr      r2, [r1]                 ; 02247E74 002091e5
	ldr      r1, [r2, #0x500]         ; 02247E78 001592e5
	cmp      r1, #0                   ; 02247E7C 000051e3
	moveq    r1, #0x64                ; 02247E80 6410a003
	streq    r1, [r2, #0x500]         ; 02247E84 00158205
	ldr      r1, [pc, #0x2c]          ; 02247E88 2c109fe5
	ldr      r2, [r1]                 ; 02247E8C 002091e5
	ldr      r1, [r2, #0x500]         ; 02247E90 001592e5
	cmp      r1, #0xc8                ; 02247E94 c80051e3
	moveq    r1, #1                   ; 02247E98 0110a003
	strbeq   r1, [r2, #0x518]         ; 02247E9C 1815c205
	ldr      r1, [pc, #0x14]          ; 02247EA0 14109fe5
	mov      r2, #0x1f                ; 02247EA4 1f20a0e3
	ldr      r3, [r1]                 ; 02247EA8 003091e5
	strb     r0, [r3, #0x519]         ; 02247EAC 1905c3e5
	ldr      r0, [r1]                 ; 02247EB0 000091e5
	strb     r2, [r0, #0x51d]         ; 02247EB4 1d25c0e5
	bx       lr                       ; 02247EB8 1eff2fe1
	.word    0x0225F900          ; 02247EBC


Sub_02247EC0::
; Leaf function (calls nothing)
; arm at 0x02247EC0, 0x44 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x38]          ; 02247EC0 38109fe5
	ldr      r2, [r1]                 ; 02247EC4 002091e5
	ldr      r1, [r2, #0x500]         ; 02247EC8 001592e5
	cmp      r1, #0                   ; 02247ECC 000051e3
	moveq    r1, #0x190               ; 02247ED0 191ea003
	streq    r1, [r2, #0x500]         ; 02247ED4 00158205
	ldr      r1, [pc, #0x20]          ; 02247ED8 20109fe5
	ldr      r2, [r1]                 ; 02247EDC 002091e5
	ldr      r1, [r2, #0x500]         ; 02247EE0 001592e5
	cmp      r1, #0x1f4               ; 02247EE4 7d0f51e3
	moveq    r1, #1                   ; 02247EE8 0110a003
	strbeq   r1, [r2, #0x518]         ; 02247EEC 1815c205
	ldr      r1, [pc, #8]             ; 02247EF0 08109fe5
	ldr      r1, [r1]                 ; 02247EF4 001091e5
	strb     r0, [r1, #0x519]         ; 02247EF8 1905c1e5
	bx       lr                       ; 02247EFC 1eff2fe1
	.word    0x0225F900          ; 02247F00


Sub_02247F04::
; Leaf function (calls nothing)
; arm at 0x02247F04, 0x48 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x38]          ; 02247F04 38109fe5
	ldr      r3, [r1]                 ; 02247F08 003091e5
	ldr      r2, [r3, #0x500]         ; 02247F0C 002593e5
	cmp      r2, #0                   ; 02247F10 000052e3
	moveq    r2, #0x3e8               ; 02247F14 fa2fa003
	streq    r2, [r3, #0x500]         ; 02247F18 00258305
	ldreq    r1, [r1]                 ; 02247F1C 00109105
	strbeq   r0, [r1, #0x51f]         ; 02247F20 1f05c105
	ldr      r1, [pc, #0x18]          ; 02247F24 18109fe5
	ldr      r0, [pc, #0x18]          ; 02247F28 18009fe5
	ldr      r2, [r1]                 ; 02247F2C 002091e5
	ldr      r1, [r2, #0x500]         ; 02247F30 001592e5
	cmp      r1, r0                   ; 02247F34 000051e1
	moveq    r0, #1                   ; 02247F38 0100a003
	strbeq   r0, [r2, #0x518]         ; 02247F3C 1805c205
	bx       lr                       ; 02247F40 1eff2fe1
	.word    0x0225F900          ; 02247F44
	.word    0x0000044C          ; 02247F48


Sub_02247F4C::
; Leaf function (calls nothing)
; arm at 0x02247F4C, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #8]             ; 02247F4C 08109fe5
	ldr      r1, [r1]                 ; 02247F50 001091e5
	strb     r0, [r1, #0x51d]         ; 02247F54 1d05c1e5
	bx       lr                       ; 02247F58 1eff2fe1
	.word    0x0225F900          ; 02247F5C


Sub_02247F60::
; General logic (not yet identified)
; arm at 0x02247F60, 0xC4 bytes
; calls: Sub_0225EAFC
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02247F60 30402de9
	sub      sp, sp, #0xc             ; 02247F64 0cd04de2
	mov      r4, #0                   ; 02247F68 0040a0e3
	mov      r0, r4                   ; 02247F6C 0400a0e1
	mov      r1, #5                   ; 02247F70 0510a0e3
	mov      r2, #0x3a                ; 02247F74 3a20a0e3
	mov      r3, #0x64                ; 02247F78 6430a0e3
	str      r4, [sp]                 ; 02247F7C 00408de5
	bl       Sub_0207FEC4             ; 02247F80 cfdff8eb
	mov      r0, #0x20                ; 02247F84 2000a0e3
	str      r0, [sp]                 ; 02247F88 00008de5
	mov      r0, #0x18                ; 02247F8C 1800a0e3
	str      r0, [sp, #4]             ; 02247F90 04008de5
	mov      r0, r4                   ; 02247F94 0400a0e1
	mov      r1, r4                   ; 02247F98 0410a0e1
	mov      r2, r4                   ; 02247F9C 0420a0e1
	mov      r3, r4                   ; 02247FA0 0430a0e1
	str      r4, [sp, #8]             ; 02247FA4 08408de5
	bl       GfxDrawClipped           ; 02247FA8 51d5f8eb
	ldr      r5, [pc, #0x6c]          ; 02247FAC 6c509fe5
	ldr      r1, [r5]                 ; 02247FB0 001095e5
	ldr      r0, [r1, #0x504]         ; 02247FB4 040591e5
	tst      r0, #4                   ; 02247FB8 040010e3
	beq      .loc_02247FF8            ; 02247FBC 0d00000a
	add      r0, r1, #0x500           ; 02247FC0 050c81e2
	ldrsh    r0, [r0, #0x42]          ; 02247FC4 f204d0e1
	cmp      r0, #0                   ; 02247FC8 000050e3
	beq      .loc_02247FE4            ; 02247FCC 0400000a
	mov      r0, #0xec                ; 02247FD0 ec00a0e3
	bl       Sub_020881FC             ; 02247FD4 8800f9eb
	ldr      r0, [r5]                 ; 02247FD8 000095e5
	add      r0, r0, #0x500           ; 02247FDC 050c80e2
	strh     r4, [r0, #0x42]          ; 02247FE0 b244c0e1
.loc_02247FE4:
	ldr      r0, [pc, #0x34]          ; 02247FE4 34009fe5
	ldr      r1, [r0]                 ; 02247FE8 001090e5
	ldr      r0, [r1, #0x504]         ; 02247FEC 040591e5
	bic      r0, r0, #4               ; 02247FF0 0400c0e3
	str      r0, [r1, #0x504]         ; 02247FF4 040581e5
.loc_02247FF8:
	ldr      r0, [pc, #0x20]          ; 02247FF8 20009fe5
	mov      r2, #0                   ; 02247FFC 0020a0e3
	ldr      r1, [r0]                 ; 02248000 001090e5
	str      r2, [r1, #0x500]         ; 02248004 002581e5
	ldr      r0, [r0]                 ; 02248008 000090e5
	add      r0, r0, #0x500           ; 0224800C 050c80e2
	strh     r2, [r0, #0x22]          ; 02248010 b222c0e1
	bl       Sub_0225EAFC             ; 02248014 b85a00eb
	add      sp, sp, #0xc             ; 02248018 0cd08de2
	pop      {r4, r5, pc}             ; 0224801C 3080bde8
	.word    0x0225F900          ; 02248020


Sub_02248024::
; Leaf function (calls nothing)
; arm at 0x02248024, 0x20 bytes
; called from 2 known site(s)
	.arm
	ldr      r0, [pc, #0x14]          ; 02248024 14009fe5
	ldr      r1, [r0]                 ; 02248028 001090e5
	ldr      r0, [r1, #0x500]         ; 0224802C 000591e5
	cmp      r0, #0                   ; 02248030 000050e3
	ldrbeq   r0, [r1, #0x519]         ; 02248034 1905d105
	movne    r0, #0xff                ; 02248038 ff00a013
	bx       lr                       ; 0224803C 1eff2fe1
	.word    0x0225F900          ; 02248040


Sub_02248044::
; Leaf function (calls nothing)
; arm at 0x02248044, 0x18 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0xc]           ; 02248044 0c109fe5
	ldr      r1, [r1]                 ; 02248048 001091e5
	add      r1, r1, #0x500           ; 0224804C 051c81e2
	strh     r0, [r1, #0x22]          ; 02248050 b202c1e1
	bx       lr                       ; 02248054 1eff2fe1
	.word    0x0225F900          ; 02248058


Sub_0224805C::
; Leaf function (calls nothing)
; arm at 0x0224805C, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [pc, #0x10]          ; 0224805C 10109fe5
	mov      r0, #1                   ; 02248060 0100a0e3
	ldr      r1, [r1]                 ; 02248064 001091e5
	add      r1, r1, #0x500           ; 02248068 051c81e2
	strh     r0, [r1, #0x40]          ; 0224806C b004c1e1
	bx       lr                       ; 02248070 1eff2fe1
	.word    0x0225F900          ; 02248074


BattleSub_02248078::
; Leaf function (calls nothing)
; arm at 0x02248078, 0x14 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02248078 70402de9
	mov      r5, #0                   ; 0224807C 0050a0e3
	ldr      r4, [pc, #0x124]         ; 02248080 24419fe5
	mov      r2, r5                   ; 02248084 0520a0e1
	mvn      r1, #0                   ; 02248088 0010e0e3


Sub_0224808C::
; General logic (not yet identified)
; arm at 0x0224808C, 0x2C bytes
; calls: Sub_0224808C
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 0224808C 000094e5
	add      r0, r0, r2, lsl #2       ; 02248090 020180e0
	str      r1, [r0, #0x268]         ; 02248094 681280e5
	ldr      r0, [r4]                 ; 02248098 000094e5
	add      r0, r0, r2, lsl #2       ; 0224809C 020180e0
	add      r2, r2, #1               ; 022480A0 012082e2
	str      r1, [r0, #0x460]         ; 022480A4 601480e5
	cmp      r2, #0x25                ; 022480A8 250052e3
	blt      Sub_0224808C             ; 022480AC f6ffffba
	mov      r2, #0                   ; 022480B0 0020a0e3
	mvn      r1, #0                   ; 022480B4 0010e0e3


Sub_022480B8::
; General logic (not yet identified)
; arm at 0x022480B8, 0x20 bytes
; calls: Sub_022480B8
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 022480B8 000094e5
	add      r0, r0, r2, lsl #2       ; 022480BC 020180e0
	add      r2, r2, #1               ; 022480C0 012082e2
	str      r1, [r0, #0x424]         ; 022480C4 241480e5
	cmp      r2, #0xf                 ; 022480C8 0f0052e3
	blt      Sub_022480B8             ; 022480CC f9ffffba
	mov      r2, #0                   ; 022480D0 0020a0e3
	mvn      r1, #0                   ; 022480D4 0010e0e3


Sub_022480D8::
; General logic (not yet identified)
; arm at 0x022480D8, 0xA0 bytes
; calls: Sub_022480D8
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 022480D8 000094e5
	add      r0, r0, r2, lsl #2       ; 022480DC 020180e0
	add      r2, r2, #1               ; 022480E0 012082e2
	str      r1, [r0, #0x248]         ; 022480E4 481280e5
	cmp      r2, #8                   ; 022480E8 080052e3
	blt      Sub_022480D8             ; 022480EC f9ffffba
	ldr      r0, [r4]                 ; 022480F0 000094e5
	mov      r2, #0x32                ; 022480F4 3220a0e3
	str      r5, [r0, #0x4fc]         ; 022480F8 fc5480e5
	ldr      r0, [r4]                 ; 022480FC 000094e5
	ldr      r3, [pc, #0xa8]          ; 02248100 a8309fe5
	str      r5, [r0, #0x504]         ; 02248104 045580e5
	ldr      r0, [r4]                 ; 02248108 000094e5
	mov      r1, #0x100               ; 0224810C 011ca0e3
	str      r5, [r0, #0x500]         ; 02248110 005580e5
	ldr      r0, [r4]                 ; 02248114 000094e5
	strb     r2, [r0, #0x51b]         ; 02248118 1b25c0e5
	ldr      r0, [r4]                 ; 0224811C 000094e5
	mov      r2, #4                   ; 02248120 0420a0e3
	strb     r5, [r0, #0x51c]         ; 02248124 1c55c0e5
	ldr      r0, [r4]                 ; 02248128 000094e5
	add      r0, r0, #0x500           ; 0224812C 050c80e2
	strh     r5, [r0, #0x22]          ; 02248130 b252c0e1
	ldr      r0, [r3]                 ; 02248134 000093e5
	bl       HeapAlloc                ; 02248138 6381f7eb
	movs     r6, r0                   ; 0224813C 0060b0e1
	beq      .loc_02248148            ; 02248140 0000000a
	bl       AllocCountInc            ; 02248144 f3c7f8eb
.loc_02248148:
	ldr      r0, [r4]                 ; 02248148 000094e5
	mov      r1, #0                   ; 0224814C 0010a0e3
	str      r6, [r0, #0x53c]         ; 02248150 3c6580e5
	ldr      r0, [r4]                 ; 02248154 000094e5
	add      r0, r0, #0x500           ; 02248158 050c80e2
	strh     r1, [r0, #0x2e]          ; 0224815C be12c0e1
	ldr      r0, [r4]                 ; 02248160 000094e5
	add      r0, r0, #0x500           ; 02248164 050c80e2
	strh     r1, [r0, #0x30]          ; 02248168 b013c0e1
	ldr      r0, [r4]                 ; 0224816C 000094e5
	add      r0, r0, #0x500           ; 02248170 050c80e2
	strh     r1, [r0, #0x32]          ; 02248174 b213c0e1


Sub_02248178::
; General logic (not yet identified)
; arm at 0x02248178, 0x3C bytes
; calls: Sub_02248178
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 02248178 000094e5
	add      r0, r0, r1               ; 0224817C 010080e0
	add      r1, r1, #1               ; 02248180 011081e2
	strb     r5, [r0, #0x526]         ; 02248184 2655c0e5
	cmp      r1, #8                   ; 02248188 080051e3
	blt      Sub_02248178             ; 0224818C f9ffffba
	ldr      r0, [r4]                 ; 02248190 000094e5
	add      r0, r0, #0x500           ; 02248194 050c80e2
	strh     r5, [r0, #0x40]          ; 02248198 b054c0e1
	ldr      r0, [r4]                 ; 0224819C 000094e5
	add      r0, r0, #0x500           ; 022481A0 050c80e2
	strh     r5, [r0, #0x42]          ; 022481A4 b254c0e1
	pop      {r4, r5, r6, pc}         ; 022481A8 7080bde8
	.word    0x0225F900          ; 022481AC
	.word    0x02173614          ; 022481B0


Sub_022481B4::
; Leaf function (calls nothing)
; arm at 0x022481B4, 0x60 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 022481B4 70402de9
	ldr      r4, [pc, #0x130]         ; 022481B8 30419fe5
	mov      r5, #0                   ; 022481BC 0050a0e3
	ldr      r1, [r4]                 ; 022481C0 001094e5
	ldr      r0, [r1, #0x504]         ; 022481C4 040591e5
	tst      r0, #4                   ; 022481C8 040010e3
	bicne    r0, r0, #4               ; 022481CC 0400c013
	strne    r0, [r1, #0x504]         ; 022481D0 04058115
	ldr      r0, [r4]                 ; 022481D4 000094e5
	add      r0, r0, #0x500           ; 022481D8 050c80e2
	ldrsh    r0, [r0, #0x42]          ; 022481DC f204d0e1
	cmp      r0, #0                   ; 022481E0 000050e3
	beq      .loc_022481FC            ; 022481E4 0400000a
	mov      r0, #0xec                ; 022481E8 ec00a0e3
	bl       Thunk_02088148           ; 022481EC d5fff8eb
	ldr      r0, [r4]                 ; 022481F0 000094e5
	add      r0, r0, #0x500           ; 022481F4 050c80e2
	strh     r5, [r0, #0x42]          ; 022481F8 b254c0e1
.loc_022481FC:
	ldr      r1, [r4]                 ; 022481FC 001094e5
	mov      r6, #0                   ; 02248200 0060a0e3
	add      r2, r1, #0x268           ; 02248204 9a2f81e2
	mov      r0, r6                   ; 02248208 0600a0e1
	mov      r1, #0x24                ; 0224820C 2410a0e3
	bl       Sub_020CA888             ; 02248210 9c09faeb


Sub_02248214::
; General logic (not yet identified)
; arm at 0x02248214, 0x2C bytes
; calls: Sub_02248214
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 02248214 000094e5
	add      r0, r0, #0x24            ; 02248218 240080e2
	add      r0, r0, #0x400           ; 0224821C 010b80e2
	add      r0, r0, r6, lsl #2       ; 02248220 060180e0
	bl       Sub_020CA9B0             ; 02248224 e109faeb
	add      r0, r6, #1               ; 02248228 010086e2
	lsl      r0, r0, #0x10            ; 0224822C 0008a0e1
	lsr      r6, r0, #0x10            ; 02248230 2068a0e1
	cmp      r6, #0xf                 ; 02248234 0f0056e3
	blo      Sub_02248214             ; 02248238 f5ffff3a
	mov      r6, #0                   ; 0224823C 0060a0e3


Sub_02248240::
; General logic (not yet identified)
; arm at 0x02248240, 0x8C bytes
; calls: Sub_02248240
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 02248240 000094e5
	add      r0, r0, #0x248           ; 02248244 920f80e2
	add      r0, r0, r6, lsl #2       ; 02248248 060180e0
	bl       Sub_020CA9D4             ; 0224824C e009faeb
	add      r0, r6, #1               ; 02248250 010086e2
	lsl      r0, r0, #0x10            ; 02248254 0008a0e1
	lsr      r6, r0, #0x10            ; 02248258 2068a0e1
	cmp      r6, #8                   ; 0224825C 080056e3
	blo      Sub_02248240             ; 02248260 f6ffff3a
	ldr      r0, [r4]                 ; 02248264 000094e5
	str      r5, [r0, #0x4fc]         ; 02248268 fc5480e5
	ldr      r0, [r4]                 ; 0224826C 000094e5
	str      r5, [r0, #0x504]         ; 02248270 045580e5
	ldr      r0, [r4]                 ; 02248274 000094e5
	ldr      r6, [r0, #0x53c]         ; 02248278 3c6590e5
	cmp      r6, #0                   ; 0224827C 000056e3
	beq      .loc_022482A4            ; 02248280 0700000a
	beq      .loc_0224828C            ; 02248284 0000000a
	bl       AllocCountDec            ; 02248288 a8c7f8eb
.loc_0224828C:
	ldr      r0, [pc, #0x60]          ; 0224828C 60009fe5
	mov      r1, r6                   ; 02248290 0610a0e1
	ldr      r0, [r0]                 ; 02248294 000090e5
	bl       HeapFree                 ; 02248298 1781f7eb
	ldr      r0, [r4]                 ; 0224829C 000094e5
	str      r5, [r0, #0x53c]         ; 022482A0 3c5580e5
.loc_022482A4:
	ldr      r0, [r4]                 ; 022482A4 000094e5
	mov      r2, #0                   ; 022482A8 0020a0e3
	add      r0, r0, #0x500           ; 022482AC 050c80e2
	strh     r2, [r0, #0x2e]          ; 022482B0 be22c0e1
	ldr      r0, [r4]                 ; 022482B4 000094e5
	add      r0, r0, #0x500           ; 022482B8 050c80e2
	strh     r2, [r0, #0x30]          ; 022482BC b023c0e1
	ldr      r0, [r4]                 ; 022482C0 000094e5
	add      r0, r0, #0x500           ; 022482C4 050c80e2
	strh     r2, [r0, #0x32]          ; 022482C8 b223c0e1


Sub_022482CC::
; General logic (not yet identified)
; arm at 0x022482CC, 0x2C bytes
; calls: Sub_022482CC
; called from 1 known site(s)
	.arm
	add      r0, r2, #1               ; 022482CC 010082e2
	ldr      r1, [r4]                 ; 022482D0 001094e5
	lsl      r0, r0, #0x10            ; 022482D4 0008a0e1
	add      r1, r1, r2               ; 022482D8 021081e0
	lsr      r2, r0, #0x10            ; 022482DC 2028a0e1
	strb     r5, [r1, #0x526]         ; 022482E0 2655c1e5
	cmp      r2, #8                   ; 022482E4 080052e3
	blo      Sub_022482CC             ; 022482E8 f7ffff3a
	pop      {r4, r5, r6, pc}         ; 022482EC 7080bde8
	.word    0x0225F900          ; 022482F0
	.word    0x02173614          ; 022482F4


Sub_022482F8::
; General logic (not yet identified)
; arm at 0x022482F8, 0x94 bytes
; calls: Sub_0224838C
; called from 12 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 022482F8 f0472de9
	sub      sp, sp, #0x40            ; 022482FC 40d04de2
	; ptr 0x0225F170
	ldr      r8, [pc, #0x698]         ; 02248300 98869fe5
	add      r4, sp, #0               ; 02248304 00408de2
	movs     sl, r3                   ; 02248308 03a0b0e1
	mov      r7, r0                   ; 0224830C 0070a0e1
	mov      r6, r1                   ; 02248310 0160a0e1
	mov      r5, r2                   ; 02248314 0250a0e1
	mov      ip, r4                   ; 02248318 04c0a0e1
	ldm      r8!, {r0, r1, r2, r3}    ; 0224831C 0f00b8e8
	stm      r4!, {r0, r1, r2, r3}    ; 02248320 0f00a4e8
	ldm      r8!, {r0, r1, r2, r3}    ; 02248324 0f00b8e8
	stm      r4!, {r0, r1, r2, r3}    ; 02248328 0f00a4e8
	ldm      r8!, {r0, r1, r2, r3}    ; 0224832C 0f00b8e8
	stm      r4!, {r0, r1, r2, r3}    ; 02248330 0f00a4e8
	ldm      r8, {r0, r1, r2, r3}     ; 02248334 0f0098e8
	stm      r4, {r0, r1, r2, r3}     ; 02248338 0f0084e8
	mov      sb, #0                   ; 0224833C 0090a0e3
	bne      .loc_0224858C            ; 02248340 9100001a
	ldr      r8, [pc, #0x658]         ; 02248344 58869fe5
	mvn      r4, #0                   ; 02248348 0040e0e3
	ldr      r1, [r8]                 ; 0224834C 001098e5
	add      r0, r1, r7, lsl #2       ; 02248350 070181e0
	ldr      r2, [r0, #0x460]         ; 02248354 602490e5
	cmp      r2, #0                   ; 02248358 000052e3
	blt      Sub_0224838C             ; 0224835C 0a0000ba
	add      r1, r1, #0x460           ; 02248360 461e81e2
	ldr      r0, [r1, r7, lsl #2]     ; 02248364 070191e7
	ldr      sb, [ip, r2, lsl #2]     ; 02248368 02919ce7
	add      r0, r0, #1               ; 0224836C 010080e2
	str      r0, [r1, r7, lsl #2]     ; 02248370 070181e7
	ldr      r1, [r8]                 ; 02248374 001098e5
	mov      r0, r4                   ; 02248378 0400a0e1
	add      r2, r1, r7, lsl #2       ; 0224837C 072181e0
	ldr      r1, [r2, #0x460]         ; 02248380 601492e5
	cmp      r1, #0xf                 ; 02248384 0f0051e3
	strgt    r0, [r2, #0x460]         ; 02248388 600482c5


Sub_0224838C::
; General logic (not yet identified)
; arm at 0x0224838C, 0x254 bytes
; calls: Sub_022485E0
; called from 1 known site(s)
	.arm
	ldr      r1, [r8]                 ; 0224838C 001098e5
	add      r0, r7, #0xa             ; 02248390 0a0087e2
	add      r2, r1, #0x2fc           ; 02248394 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248398 801192e7
	add      r1, r1, r6               ; 0224839C 061081e0
	str      r1, [r2, r0, lsl #3]     ; 022483A0 801182e7
	ldr      r1, [r8]                 ; 022483A4 001098e5
	add      r2, r1, #0x300           ; 022483A8 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022483AC 801192e7
	add      r1, r1, r5               ; 022483B0 051081e0
	str      r1, [r2, r0, lsl #3]     ; 022483B4 801182e7
	ldr      r3, [r8]                 ; 022483B8 003098e5
	add      r2, r3, r0, lsl #3       ; 022483BC 802183e0
	ldr      r1, [r2, #0x2fc]         ; 022483C0 fc1292e5
	add      r3, r3, #0x268           ; 022483C4 9a3f83e2
	ldr      r2, [r2, #0x300]         ; 022483C8 002392e5
	add      r0, r3, r0, lsl #2       ; 022483CC 000183e0
	add      r1, sb, r1               ; 022483D0 011089e0
	bl       Sub_020CA8EC             ; 022483D4 4409faeb
	ldr      r1, [r8]                 ; 022483D8 001098e5
	add      r0, r7, #0x12            ; 022483DC 120087e2
	add      r2, r1, #0x2fc           ; 022483E0 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022483E4 801192e7
	add      r1, r1, r6               ; 022483E8 061081e0
	str      r1, [r2, r0, lsl #3]     ; 022483EC 801182e7
	ldr      r1, [r8]                 ; 022483F0 001098e5
	add      r2, r1, #0x300           ; 022483F4 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022483F8 801192e7
	add      r1, r1, r5               ; 022483FC 051081e0
	str      r1, [r2, r0, lsl #3]     ; 02248400 801182e7
	ldr      r3, [r8]                 ; 02248404 003098e5
	add      r2, r3, r0, lsl #3       ; 02248408 802183e0
	ldr      r1, [r2, #0x2fc]         ; 0224840C fc1292e5
	add      r3, r3, #0x268           ; 02248410 9a3f83e2
	ldr      r2, [r2, #0x300]         ; 02248414 002392e5
	add      r0, r3, r0, lsl #2       ; 02248418 000183e0
	add      r1, sb, r1               ; 0224841C 011089e0
	bl       Sub_020CA8EC             ; 02248420 3109faeb
	ldr      r1, [r8]                 ; 02248424 001098e5
	add      r0, r7, #0x1a            ; 02248428 1a0087e2
	add      r2, r1, #0x2fc           ; 0224842C bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248430 801192e7
	add      r1, r1, r6               ; 02248434 061081e0
	str      r1, [r2, r0, lsl #3]     ; 02248438 801182e7
	ldr      r1, [r8]                 ; 0224843C 001098e5
	add      r2, r1, #0x300           ; 02248440 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248444 801192e7
	add      r1, r1, r5               ; 02248448 051081e0
	str      r1, [r2, r0, lsl #3]     ; 0224844C 801182e7
	ldr      r3, [r8]                 ; 02248450 003098e5
	add      r2, r3, r0, lsl #3       ; 02248454 802183e0
	ldr      r1, [r2, #0x2fc]         ; 02248458 fc1292e5
	add      r3, r3, #0x268           ; 0224845C 9a3f83e2
	ldr      r2, [r2, #0x300]         ; 02248460 002392e5
	add      r0, r3, r0, lsl #2       ; 02248464 000183e0
	add      r1, sb, r1               ; 02248468 011089e0
	bl       Sub_020CA8EC             ; 0224846C 1e09faeb
	ldr      r2, [r8]                 ; 02248470 002098e5
	lsl      r5, r7, #1               ; 02248474 8750a0e1
	add      r0, r2, r5, lsl #2       ; 02248478 050182e0
	ldr      r0, [r0, #0x424]         ; 0224847C 240490e5
	cmp      r0, r4                   ; 02248480 040050e1
	beq      .loc_022484A8            ; 02248484 0700000a
	add      r1, r7, #0xa             ; 02248488 0a1087e2
	add      r2, r2, r1, lsl #3       ; 0224848C 812182e0
	ldr      r1, [r2, #0x2fc]         ; 02248490 fc1292e5
	ldr      r2, [r2, #0x300]         ; 02248494 002392e5
	add      r1, r1, #0x10            ; 02248498 101081e2
	add      r1, sb, r1               ; 0224849C 011089e0
	sub      r2, r2, #0x10            ; 022484A0 102042e2
	bl       Sub_0209ADD4             ; 022484A4 4a4af9eb
.loc_022484A8:
	ldr      r2, [r8]                 ; 022484A8 002098e5
	add      r0, r5, #1               ; 022484AC 010085e2
	add      r0, r2, r0, lsl #2       ; 022484B0 000182e0
	ldr      r0, [r0, #0x424]         ; 022484B4 240490e5
	cmp      r0, r4                   ; 022484B8 040050e1
	beq      .loc_022484E0            ; 022484BC 0700000a
	add      r1, r7, #0xa             ; 022484C0 0a1087e2
	add      r2, r2, r1, lsl #3       ; 022484C4 812182e0
	ldr      r1, [r2, #0x2fc]         ; 022484C8 fc1292e5
	ldr      r2, [r2, #0x300]         ; 022484CC 002392e5
	add      r1, r1, #0x10            ; 022484D0 101081e2
	add      r1, sb, r1               ; 022484D4 011089e0
	sub      r2, r2, #8               ; 022484D8 082042e2
	bl       Sub_0209ADD4             ; 022484DC 3c4af9eb
.loc_022484E0:
	ldr      r2, [r8]                 ; 022484E0 002098e5
	add      r0, r2, r7, lsl #2       ; 022484E4 070182e0
	ldr      r0, [r0, #0x248]         ; 022484E8 480290e5
	cmp      r0, r4                   ; 022484EC 040050e1
	beq      .loc_02248514            ; 022484F0 0700000a
	add      r1, r7, #0xa             ; 022484F4 0a1087e2
	add      r2, r2, r1, lsl #3       ; 022484F8 812182e0
	ldr      r1, [r2, #0x2fc]         ; 022484FC fc1292e5
	ldr      r2, [r2, #0x300]         ; 02248500 002392e5
	sub      r1, r1, #0x10            ; 02248504 101041e2
	add      r1, sb, r1               ; 02248508 011089e0
	sub      r2, r2, #0x18            ; 0224850C 182042e2
	bl       Sub_0208D814             ; 02248510 bf14f9eb
.loc_02248514:
	ldr      r1, [r8]                 ; 02248514 001098e5
	ldr      r0, [r1, #0x504]         ; 02248518 040591e5
	tst      r0, #0x10                ; 0224851C 100010e3
	addeq    sp, sp, #0x40            ; 02248520 40d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02248524 f087bd08
	mov      r0, #0xc0                ; 02248528 c000a0e3
	str      r0, [r1, #0x40c]         ; 0224852C 0c0481e5
	ldr      r1, [r8]                 ; 02248530 001098e5
	ldr      r0, [r1, #0x300]         ; 02248534 000391e5
	add      r0, r0, #0x10            ; 02248538 100080e2
	str      r0, [r1, #0x410]         ; 0224853C 100481e5
	ldr      r0, [r8]                 ; 02248540 000098e5
	ldr      r1, [r0, #0x40c]         ; 02248544 0c1490e5
	ldr      r2, [r0, #0x410]         ; 02248548 102490e5
	add      r0, r0, #0x2f0           ; 0224854C 2f0e80e2
	bl       Sub_020CA8EC             ; 02248550 e508faeb
	ldr      r0, [r8]                 ; 02248554 000098e5
	mov      r1, #0x80                ; 02248558 8010a0e3
	str      r1, [r0, #0x414]         ; 0224855C 141480e5
	ldr      r1, [r8]                 ; 02248560 001098e5
	ldr      r0, [r1, #0x300]         ; 02248564 000391e5
	add      r0, r0, #0x10            ; 02248568 100080e2
	str      r0, [r1, #0x418]         ; 0224856C 180481e5
	ldr      r0, [r8]                 ; 02248570 000098e5
	ldr      r1, [r0, #0x414]         ; 02248574 141490e5
	ldr      r2, [r0, #0x418]         ; 02248578 182490e5
	add      r0, r0, #0x2f4           ; 0224857C bd0f80e2
	bl       Sub_020CA8EC             ; 02248580 d908faeb
	add      sp, sp, #0x40            ; 02248584 40d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02248588 f087bde8
.loc_0224858C:
	cmp      sl, #1                   ; 0224858C 01005ae3
	mvn      r4, #0                   ; 02248590 0040e0e3
	ldr      r8, [pc, #0x408]         ; 02248594 08849fe5
	bne      .loc_02248780            ; 02248598 7800001a
	ldr      r1, [r8]                 ; 0224859C 001098e5
	add      r4, r7, #3               ; 022485A0 034087e2
	add      r0, r1, r4, lsl #2       ; 022485A4 040181e0
	ldr      r2, [r0, #0x460]         ; 022485A8 602490e5
	cmp      r2, #0                   ; 022485AC 000052e3
	blt      Sub_022485E0             ; 022485B0 0a0000ba
	add      r1, r1, #0x460           ; 022485B4 461e81e2
	ldr      r0, [r1, r4, lsl #2]     ; 022485B8 040191e7
	ldr      sb, [ip, r2, lsl #2]     ; 022485BC 02919ce7
	add      r0, r0, #1               ; 022485C0 010080e2
	str      r0, [r1, r4, lsl #2]     ; 022485C4 040181e7
	ldr      r1, [r8]                 ; 022485C8 001098e5
	mvn      r0, #0                   ; 022485CC 0000e0e3
	add      r2, r1, r4, lsl #2       ; 022485D0 042181e0
	ldr      r1, [r2, #0x460]         ; 022485D4 601492e5
	cmp      r1, #0xf                 ; 022485D8 0f0051e3
	strgt    r0, [r2, #0x460]         ; 022485DC 600482c5


Sub_022485E0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x022485E0, 0x3CC bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [r8]                 ; 022485E0 000098e5
	add      sl, r7, #0xd             ; 022485E4 0da087e2
	add      r1, r0, #0x2fc           ; 022485E8 bf1f80e2
	ldr      r0, [r1, sl, lsl #3]     ; 022485EC 8a0191e7
	add      r0, r0, r6               ; 022485F0 060080e0
	str      r0, [r1, sl, lsl #3]     ; 022485F4 8a0181e7
	ldr      r0, [r8]                 ; 022485F8 000098e5
	add      r1, r0, #0x300           ; 022485FC 031c80e2
	ldr      r0, [r1, sl, lsl #3]     ; 02248600 8a0191e7
	add      r0, r0, r5               ; 02248604 050080e0
	str      r0, [r1, sl, lsl #3]     ; 02248608 8a0181e7
	ldr      r2, [r8]                 ; 0224860C 002098e5
	add      r0, r2, sl, lsl #3       ; 02248610 8a0182e0
	ldr      r1, [r0, #0x2fc]         ; 02248614 fc1290e5
	add      r3, r2, #0x268           ; 02248618 9a3f82e2
	ldr      r2, [r0, #0x300]         ; 0224861C 002390e5
	add      r0, r3, sl, lsl #2       ; 02248620 0a0183e0
	add      r1, sb, r1               ; 02248624 011089e0
	bl       Sub_020CA8EC             ; 02248628 af08faeb
	ldr      r1, [r8]                 ; 0224862C 001098e5
	add      r0, r7, #0x15            ; 02248630 150087e2
	add      r2, r1, #0x2fc           ; 02248634 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248638 801192e7
	add      r1, r1, r6               ; 0224863C 061081e0
	str      r1, [r2, r0, lsl #3]     ; 02248640 801182e7
	ldr      r1, [r8]                 ; 02248644 001098e5
	add      r2, r1, #0x300           ; 02248648 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 0224864C 801192e7
	add      r1, r1, r5               ; 02248650 051081e0
	str      r1, [r2, r0, lsl #3]     ; 02248654 801182e7
	ldr      r3, [r8]                 ; 02248658 003098e5
	add      r2, r3, r0, lsl #3       ; 0224865C 802183e0
	ldr      r1, [r2, #0x2fc]         ; 02248660 fc1292e5
	add      r3, r3, #0x268           ; 02248664 9a3f83e2
	ldr      r2, [r2, #0x300]         ; 02248668 002392e5
	add      r0, r3, r0, lsl #2       ; 0224866C 000183e0
	add      r1, sb, r1               ; 02248670 011089e0
	bl       Sub_020CA8EC             ; 02248674 9c08faeb
	ldr      r1, [r8]                 ; 02248678 001098e5
	add      r0, r7, #0x1d            ; 0224867C 1d0087e2
	add      r2, r1, #0x2fc           ; 02248680 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248684 801192e7
	add      r1, r1, r6               ; 02248688 061081e0
	str      r1, [r2, r0, lsl #3]     ; 0224868C 801182e7
	ldr      r1, [r8]                 ; 02248690 001098e5
	add      r2, r1, #0x300           ; 02248694 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248698 801192e7
	add      r1, r1, r5               ; 0224869C 051081e0
	str      r1, [r2, r0, lsl #3]     ; 022486A0 801182e7
	ldr      r1, [r8]                 ; 022486A4 001098e5
	add      r2, r1, r0, lsl #3       ; 022486A8 802181e0
	add      r1, r1, #0x268           ; 022486AC 9a1f81e2
	add      r0, r1, r0, lsl #2       ; 022486B0 000181e0
	ldr      r1, [r2, #0x2fc]         ; 022486B4 fc1292e5
	ldr      r2, [r2, #0x300]         ; 022486B8 002392e5
	add      r1, sb, r1               ; 022486BC 011089e0
	bl       Sub_020CA8EC             ; 022486C0 8908faeb
	ldr      r2, [r8]                 ; 022486C4 002098e5
	add      r0, r7, #6               ; 022486C8 060087e2
	add      r0, r2, r0, lsl #2       ; 022486CC 000182e0
	ldr      r0, [r0, #0x424]         ; 022486D0 240490e5
	mvn      r5, #0                   ; 022486D4 0050e0e3
	cmp      r0, r5                   ; 022486D8 050050e1
	ldr      r6, [pc, #0x2c0]         ; 022486DC c0629fe5
	beq      .loc_02248704            ; 022486E0 0700000a
	mov      r1, sl                   ; 022486E4 0a10a0e1
	add      r2, r2, r1, lsl #3       ; 022486E8 812182e0
	ldr      r1, [r2, #0x2fc]         ; 022486EC fc1292e5
	ldr      r2, [r2, #0x300]         ; 022486F0 002392e5
	add      r1, r1, #0x10            ; 022486F4 101081e2
	add      r1, sb, r1               ; 022486F8 011089e0
	sub      r2, r2, #0x10            ; 022486FC 102042e2
	bl       Sub_0209ADD4             ; 02248700 b349f9eb
.loc_02248704:
	ldr      r1, [r6]                 ; 02248704 001096e5
	add      r0, r1, r4, lsl #2       ; 02248708 040181e0
	ldr      r0, [r0, #0x248]         ; 0224870C 480290e5
	cmp      r0, r5                   ; 02248710 050050e1
	addeq    sp, sp, #0x40            ; 02248714 40d08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02248718 f087bd08
	add      r2, r1, r4               ; 0224871C 042081e0
	ldrb     r3, [r2, #0x4f4]         ; 02248720 f434d2e5
	add      r5, r1, sl, lsl #3       ; 02248724 8a5181e0
	mov      r2, #0x114               ; 02248728 452fa0e3
	mul      r4, r3, r2               ; 0224872C 930204e0
	ldr      r2, [pc, #0x270]         ; 02248730 70229fe5
	ldr      r5, [r5, #0x2fc]         ; 02248734 fc5295e5
	ldrsb    r2, [r2, r4]             ; 02248738 d42092e1
	mov      r3, r5                   ; 0224873C 0530a0e1
	add      r1, r1, sl, lsl #3       ; 02248740 8a1181e0
	cmp      r2, #2                   ; 02248744 020052e3
	addeq    r3, r5, #0x10            ; 02248748 10308502
	cmp      r2, #3                   ; 0224874C 030052e3
	addeq    r3, r5, #0x28            ; 02248750 28308502
	cmp      r2, #4                   ; 02248754 040052e3
	addeq    r3, r5, #0x40            ; 02248758 40308502
	cmp      r2, #5                   ; 0224875C 050052e3
	ldr      r2, [r1, #0x300]         ; 02248760 002391e5
	addeq    r3, r5, #0x58            ; 02248764 58308502
	sub      r1, r3, #0x10            ; 02248768 101043e2
	add      r1, r1, sb               ; 0224876C 091081e0
	sub      r2, r2, #0x18            ; 02248770 182042e2
	bl       Sub_0208D814             ; 02248774 2614f9eb
	add      sp, sp, #0x40            ; 02248778 40d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224877C f087bde8
.loc_02248780:
	cmp      sl, #2                   ; 02248780 02005ae3
	addne    sp, sp, #0x40            ; 02248784 40d08d12
	popne    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02248788 f087bd18
	ldr      r1, [r8]                 ; 0224878C 001098e5
	add      r0, r7, #0xa             ; 02248790 0a0087e2
	add      r2, r1, #0x2fc           ; 02248794 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248798 801192e7
	add      r1, r1, r6               ; 0224879C 061081e0
	str      r1, [r2, r0, lsl #3]     ; 022487A0 801182e7
	ldr      r1, [r8]                 ; 022487A4 001098e5
	add      r2, r1, #0x300           ; 022487A8 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022487AC 801192e7
	add      r1, r1, r5               ; 022487B0 051081e0
	str      r1, [r2, r0, lsl #3]     ; 022487B4 801182e7
	ldr      r1, [r8]                 ; 022487B8 001098e5
	add      r2, r1, r0, lsl #3       ; 022487BC 802181e0
	add      r3, r1, #0x268           ; 022487C0 9a3f81e2
	ldr      r1, [r2, #0x2fc]         ; 022487C4 fc1292e5
	ldr      r2, [r2, #0x300]         ; 022487C8 002392e5
	add      r0, r3, r0, lsl #2       ; 022487CC 000183e0
	bl       Sub_020CA8EC             ; 022487D0 4508faeb
	ldr      r1, [r8]                 ; 022487D4 001098e5
	add      r0, r7, #0x12            ; 022487D8 120087e2
	add      r2, r1, #0x2fc           ; 022487DC bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022487E0 801192e7
	add      r1, r1, r6               ; 022487E4 061081e0
	str      r1, [r2, r0, lsl #3]     ; 022487E8 801182e7
	ldr      r1, [r8]                 ; 022487EC 001098e5
	add      r2, r1, #0x300           ; 022487F0 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 022487F4 801192e7
	add      r1, r1, r5               ; 022487F8 051081e0
	str      r1, [r2, r0, lsl #3]     ; 022487FC 801182e7
	ldr      r1, [r8]                 ; 02248800 001098e5
	add      r2, r1, r0, lsl #3       ; 02248804 802181e0
	add      r3, r1, #0x268           ; 02248808 9a3f81e2
	ldr      r1, [r2, #0x2fc]         ; 0224880C fc1292e5
	ldr      r2, [r2, #0x300]         ; 02248810 002392e5
	add      r0, r3, r0, lsl #2       ; 02248814 000183e0
	bl       Sub_020CA8EC             ; 02248818 3308faeb
	ldr      r1, [r8]                 ; 0224881C 001098e5
	add      r0, r7, #0x1a            ; 02248820 1a0087e2
	add      r2, r1, #0x2fc           ; 02248824 bf2f81e2
	ldr      r1, [r2, r0, lsl #3]     ; 02248828 801192e7
	add      r1, r1, r6               ; 0224882C 061081e0
	str      r1, [r2, r0, lsl #3]     ; 02248830 801182e7
	ldr      r1, [r8]                 ; 02248834 001098e5
	add      r2, r1, #0x300           ; 02248838 032c81e2
	ldr      r1, [r2, r0, lsl #3]     ; 0224883C 801192e7
	add      r1, r1, r5               ; 02248840 051081e0
	str      r1, [r2, r0, lsl #3]     ; 02248844 801182e7
	ldr      r1, [r8]                 ; 02248848 001098e5
	add      r2, r1, r0, lsl #3       ; 0224884C 802181e0
	add      r3, r1, #0x268           ; 02248850 9a3f81e2
	ldr      r1, [r2, #0x2fc]         ; 02248854 fc1292e5
	ldr      r2, [r2, #0x300]         ; 02248858 002392e5
	add      r0, r3, r0, lsl #2       ; 0224885C 000183e0
	bl       Sub_020CA8EC             ; 02248860 2108faeb
	ldr      r2, [r8]                 ; 02248864 002098e5
	lsl      r5, r7, #1               ; 02248868 8750a0e1
	add      r0, r2, r5, lsl #2       ; 0224886C 050182e0
	ldr      r0, [r0, #0x424]         ; 02248870 240490e5
	sub      r1, sb, #1               ; 02248874 011049e2
	cmp      r0, r1                   ; 02248878 010050e1
	beq      .loc_0224889C            ; 0224887C 0600000a
	add      r1, r7, #0xa             ; 02248880 0a1087e2
	add      r2, r2, r1, lsl #3       ; 02248884 812182e0
	ldr      r1, [r2, #0x2fc]         ; 02248888 fc1292e5
	ldr      r2, [r2, #0x300]         ; 0224888C 002392e5
	add      r1, r1, #0x10            ; 02248890 101081e2
	sub      r2, r2, #0x10            ; 02248894 102042e2
	bl       Sub_0209ADD4             ; 02248898 4d49f9eb
.loc_0224889C:
	ldr      r2, [r8]                 ; 0224889C 002098e5
	add      r0, r5, #1               ; 022488A0 010085e2
	add      r0, r2, r0, lsl #2       ; 022488A4 000182e0
	ldr      r0, [r0, #0x424]         ; 022488A8 240490e5
	cmp      r0, r4                   ; 022488AC 040050e1
	beq      .loc_022488D0            ; 022488B0 0600000a
	add      r1, r7, #0xa             ; 022488B4 0a1087e2
	add      r2, r2, r1, lsl #3       ; 022488B8 812182e0
	ldr      r1, [r2, #0x2fc]         ; 022488BC fc1292e5
	ldr      r2, [r2, #0x300]         ; 022488C0 002392e5
	add      r1, r1, #0x10            ; 022488C4 101081e2
	sub      r2, r2, #8               ; 022488C8 082042e2
	bl       Sub_0209ADD4             ; 022488CC 4049f9eb
.loc_022488D0:
	ldr      r2, [r8]                 ; 022488D0 002098e5
	add      r0, r2, r7, lsl #2       ; 022488D4 070182e0
	ldr      r0, [r0, #0x248]         ; 022488D8 480290e5
	cmp      r0, r4                   ; 022488DC 040050e1
	beq      .loc_02248900            ; 022488E0 0600000a
	add      r1, r7, #0xa             ; 022488E4 0a1087e2
	add      r2, r2, r1, lsl #3       ; 022488E8 812182e0
	ldr      r1, [r2, #0x2fc]         ; 022488EC fc1292e5
	ldr      r2, [r2, #0x300]         ; 022488F0 002392e5
	sub      r1, r1, #0x10            ; 022488F4 101041e2
	sub      r2, r2, #0x18            ; 022488F8 182042e2
	bl       Sub_0208D814             ; 022488FC c413f9eb
.loc_02248900:
	ldr      r1, [r8]                 ; 02248900 001098e5
	ldr      r0, [r1, #0x504]         ; 02248904 040591e5
	tst      r0, #0x10                ; 02248908 100010e3
	beq      .loc_0224896C            ; 0224890C 1600000a
	mov      r0, #0xc0                ; 02248910 c000a0e3
	str      r0, [r1, #0x40c]         ; 02248914 0c0481e5
	ldr      r1, [r8]                 ; 02248918 001098e5
	ldr      r0, [r1, #0x300]         ; 0224891C 000391e5
	add      r0, r0, #0x68            ; 02248920 680080e2
	str      r0, [r1, #0x410]         ; 02248924 100481e5
	ldr      r0, [r8]                 ; 02248928 000098e5
	ldr      r1, [r0, #0x40c]         ; 0224892C 0c1490e5
	ldr      r2, [r0, #0x410]         ; 02248930 102490e5
	add      r0, r0, #0x2f0           ; 02248934 2f0e80e2
	bl       Sub_020CA8EC             ; 02248938 eb07faeb
	ldr      r0, [r8]                 ; 0224893C 000098e5
	mov      r1, #0x80                ; 02248940 8010a0e3
	str      r1, [r0, #0x414]         ; 02248944 141480e5
	ldr      r1, [r8]                 ; 02248948 001098e5
	ldr      r0, [r1, #0x300]         ; 0224894C 000391e5
	add      r0, r0, #0x68            ; 02248950 680080e2
	str      r0, [r1, #0x418]         ; 02248954 180481e5
	ldr      r0, [r8]                 ; 02248958 000098e5
	ldr      r1, [r0, #0x414]         ; 0224895C 141490e5
	ldr      r2, [r0, #0x418]         ; 02248960 182490e5
	add      r0, r0, #0x2f4           ; 02248964 bd0f80e2
	bl       Sub_020CA8EC             ; 02248968 df07faeb
.loc_0224896C:
	ldr      r0, [r8]                 ; 0224896C 000098e5
	mov      r1, #0x18                ; 02248970 1810a0e3
	str      r1, [r0, #0x41c]         ; 02248974 1c1480e5
	ldr      r1, [r8]                 ; 02248978 001098e5
	ldr      r0, [r1, #0x328]         ; 0224897C 280391e5
	str      r0, [r1, #0x420]         ; 02248980 200481e5
	ldr      r0, [r8]                 ; 02248984 000098e5
	ldr      r1, [r0, #0x41c]         ; 02248988 1c1490e5
	ldr      r2, [r0, #0x420]         ; 0224898C 202490e5
	add      r0, r0, #0x2f8           ; 02248990 be0f80e2
	bl       Sub_020CA8EC             ; 02248994 d407faeb
	add      sp, sp, #0x40            ; 02248998 40d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 0224899C f087bde8
	.word    0x0225F170          ; 022489A0
	.word    0x0225F900          ; 022489A4
	.word    0x0225FBEB          ; 022489A8


Memcpy_022489AC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x022489AC, 0x54 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 022489AC f84f2de9
	sub      sp, sp, #0x90            ; 022489B0 90d04de2
	ldr      r6, [pc, #0xe74]         ; 022489B4 746e9fe5
	ldr      r4, [pc, #0xe74]         ; 022489B8 744e9fe5
	; ptr 0x0225F168
	ldr      r5, [pc, #0xe74]         ; 022489BC 745e9fe5
	add      r3, sp, #0x5a            ; 022489C0 5a308de2
	mov      r8, #0x114               ; 022489C4 458fa0e3
	mov      sb, #0                   ; 022489C8 0090a0e3
	mov      r2, #4                   ; 022489CC 0420a0e3
.loc_022489D0:
	ldrb     r0, [r5, #1]             ; 022489D0 0100d5e5
	ldrb     r1, [r5], #2             ; 022489D4 0210d5e4
	subs     r2, r2, #1               ; 022489D8 012052e2
	strb     r0, [r3, #1]             ; 022489DC 0100c3e5
	strb     r1, [r3], #2             ; 022489E0 0210c3e4
	bne      .loc_022489D0            ; 022489E4 f9ffff1a
	ldr      r0, [r4]                 ; 022489E8 000094e5
	ldr      r0, [r0, #0x504]         ; 022489EC 040590e5
	tst      r0, #1                   ; 022489F0 010010e3
	beq      .loc_02248A6C            ; 022489F4 1c00000a
	mov      r7, #0x12                ; 022489F8 1270a0e3
	mov      r5, #0xb                 ; 022489FC 0b50a0e3


Sub_02248A00::
; Uses multiply instructions
; arm at 0x02248A00, 0x8C bytes
; calls: Sub_0223E8BC, Sub_02248A00
; called from 1 known site(s)
	.arm
	ldr      r1, [r4]                 ; 02248A00 001094e5
	add      r0, r1, r7, lsl #3       ; 02248A04 870181e0
	ldr      r0, [r0, #0x2fc]         ; 02248A08 fc0290e5
	cmp      r0, #0                   ; 02248A0C 000050e3
	beq      .loc_02248A60            ; 02248A10 1200000a
	add      r0, r1, r7               ; 02248A14 070081e0
	ldrb     r2, [r0, #0x4e2]         ; 02248A18 e224d0e5
	mla      r0, r2, r8, r6           ; 02248A1C 926820e0
	ldrsb    r2, [r0, #0x78]          ; 02248A20 d827d0e1
	cmp      r2, #0                   ; 02248A24 000052e3
	beq      .loc_02248A48            ; 02248A28 0600000a
	ldr      r2, [r1]                 ; 02248A2C 002091e5
	tst      r2, #0x10                ; 02248A30 100012e3
	beq      .loc_02248A44            ; 02248A34 0200000a
	add      r0, r1, #0x268           ; 02248A38 9a0f81e2
	mov      r1, r5                   ; 02248A3C 0510a0e1
	b        .loc_02248A58            ; 02248A40 040000ea
.loc_02248A44:
	b        .loc_02248A48            ; 02248A44 ffffffea
.loc_02248A48:
	bl       Sub_0223E8BC             ; 02248A48 9bd7ffeb
	ldr      r2, [r4]                 ; 02248A4C 002094e5
	mov      r1, r0                   ; 02248A50 0010a0e1
	add      r0, r2, #0x268           ; 02248A54 9a0f82e2
.loc_02248A58:
	add      r0, r0, r7, lsl #2       ; 02248A58 070180e0
	bl       Sub_020CA930             ; 02248A5C b307faeb
.loc_02248A60:
	add      r7, r7, #1               ; 02248A60 017087e2
	cmp      r7, #0x15                ; 02248A64 150057e3
	blt      Sub_02248A00             ; 02248A68 e4ffffba
.loc_02248A6C:
	ldr      r0, [r4]                 ; 02248A6C 000094e5
	ldr      r6, [pc, #0xdb8]         ; 02248A70 b86d9fe5
	ldr      r0, [r0, #0x504]         ; 02248A74 040590e5
	mov      r8, #0x114               ; 02248A78 458fa0e3
	tst      r0, #2                   ; 02248A7C 020010e3
	beq      .loc_02248AF8            ; 02248A80 1c00000a
	mov      r7, #0x15                ; 02248A84 1570a0e3
	mov      r5, #0xb                 ; 02248A88 0b50a0e3


Sub_02248A8C::
; Uses multiply instructions
; arm at 0x02248A8C, 0x8C bytes
; calls: Sub_0223E8BC, Sub_02248A8C
; called from 1 known site(s)
	.arm
	ldr      r1, [r4]                 ; 02248A8C 001094e5
	add      r0, r1, r7, lsl #3       ; 02248A90 870181e0
	ldr      r0, [r0, #0x2fc]         ; 02248A94 fc0290e5
	cmp      r0, #0                   ; 02248A98 000050e3
	beq      .loc_02248AEC            ; 02248A9C 1200000a
	add      r0, r1, r7               ; 02248AA0 070081e0
	ldrb     r2, [r0, #0x4e2]         ; 02248AA4 e224d0e5
	mla      r0, r2, r8, r6           ; 02248AA8 926820e0
	ldrsb    r2, [r0, #0x78]          ; 02248AAC d827d0e1
	cmp      r2, #0                   ; 02248AB0 000052e3
	beq      .loc_02248AD4            ; 02248AB4 0600000a
	ldr      r2, [r1]                 ; 02248AB8 002091e5
	tst      r2, #0x10                ; 02248ABC 100012e3
	beq      .loc_02248AD0            ; 02248AC0 0200000a
	add      r0, r1, #0x268           ; 02248AC4 9a0f81e2
	mov      r1, r5                   ; 02248AC8 0510a0e1
	b        .loc_02248AE4            ; 02248ACC 040000ea
.loc_02248AD0:
	b        .loc_02248AD4            ; 02248AD0 ffffffea
.loc_02248AD4:
	bl       Sub_0223E8BC             ; 02248AD4 78d7ffeb
	ldr      r2, [r4]                 ; 02248AD8 002094e5
	mov      r1, r0                   ; 02248ADC 0010a0e1
	add      r0, r2, #0x268           ; 02248AE0 9a0f82e2
.loc_02248AE4:
	add      r0, r0, r7, lsl #2       ; 02248AE4 070180e0
	bl       Sub_020CA930             ; 02248AE8 9007faeb
.loc_02248AEC:
	add      r7, r7, #1               ; 02248AEC 017087e2
	cmp      r7, #0x1a                ; 02248AF0 1a0057e3
	blt      Sub_02248A8C             ; 02248AF4 e4ffffba
.loc_02248AF8:
	ldr      r0, [r4]                 ; 02248AF8 000094e5
	ldr      r6, [pc, #0xd2c]         ; 02248AFC 2c6d9fe5
	ldr      r0, [r0, #0x504]         ; 02248B00 040590e5
	mov      r8, #0x114               ; 02248B04 458fa0e3
	tst      r0, #8                   ; 02248B08 080010e3
	beq      .loc_02248B84            ; 02248B0C 1c00000a
	mov      r7, #0x12                ; 02248B10 1270a0e3
	mov      r5, #0xb                 ; 02248B14 0b50a0e3


Sub_02248B18::
; Uses multiply instructions
; arm at 0x02248B18, 0x1C4 bytes
; calls: Sub_0223E8BC, Sub_02248B18, Sub_0224A754
; called from 1 known site(s)
	.arm
	ldr      r1, [r4]                 ; 02248B18 001094e5
	add      r0, r1, r7, lsl #3       ; 02248B1C 870181e0
	ldr      r0, [r0, #0x2fc]         ; 02248B20 fc0290e5
	cmp      r0, #0                   ; 02248B24 000050e3
	beq      .loc_02248B78            ; 02248B28 1200000a
	add      r0, r1, r7               ; 02248B2C 070081e0
	ldrb     r2, [r0, #0x4e2]         ; 02248B30 e224d0e5
	mla      r0, r2, r8, r6           ; 02248B34 926820e0
	ldrsb    r2, [r0, #0x78]          ; 02248B38 d827d0e1
	cmp      r2, #0                   ; 02248B3C 000052e3
	beq      .loc_02248B60            ; 02248B40 0600000a
	ldr      r2, [r1]                 ; 02248B44 002091e5
	tst      r2, #0x10                ; 02248B48 100012e3
	beq      .loc_02248B5C            ; 02248B4C 0200000a
	add      r0, r1, #0x268           ; 02248B50 9a0f81e2
	mov      r1, r5                   ; 02248B54 0510a0e1
	b        .loc_02248B70            ; 02248B58 040000ea
.loc_02248B5C:
	b        .loc_02248B60            ; 02248B5C ffffffea
.loc_02248B60:
	bl       Sub_0223E8BC             ; 02248B60 55d7ffeb
	ldr      r2, [r4]                 ; 02248B64 002094e5
	mov      r1, r0                   ; 02248B68 0010a0e1
	add      r0, r2, #0x268           ; 02248B6C 9a0f82e2
.loc_02248B70:
	add      r0, r0, r7, lsl #2       ; 02248B70 070180e0
	bl       Sub_020CA930             ; 02248B74 6d07faeb
.loc_02248B78:
	add      r7, r7, #1               ; 02248B78 017087e2
	cmp      r7, #0x18                ; 02248B7C 180057e3
	blt      Sub_02248B18             ; 02248B80 e4ffffba
.loc_02248B84:
	ldr      r1, [r4]                 ; 02248B84 001094e5
	mov      r5, #5                   ; 02248B88 0550a0e3
	ldr      r0, [r1, #0x4fc]         ; 02248B8C fc0491e5
	mov      r8, #2                   ; 02248B90 0280a0e3
	cmp      r0, #0x1f4               ; 02248B94 7d0f50e3
	mov      r6, #3                   ; 02248B98 0360a0e3
	mov      sl, #0x114               ; 02248B9C 45afa0e3
	mov      r7, #1                   ; 02248BA0 0170a0e3
	bgt      .loc_02248C30            ; 02248BA4 210000ca
	cmp      r0, #0x1f4               ; 02248BA8 7d0f50e3
	mov      sl, #8                   ; 02248BAC 08a0a0e3
	add      r8, sp, #0x6c            ; 02248BB0 6c808de2
	bge      .loc_02249A34            ; 02248BB4 9e0300aa
	cmp      r0, #0xc8                ; 02248BB8 c80050e3
	bgt      .loc_02248C04            ; 02248BBC 100000ca
	cmp      r0, #0xc8                ; 02248BC0 c80050e3
	mvn      r2, #0                   ; 02248BC4 0020e0e3
	bge      .loc_022491D4            ; 02248BC8 810100aa
	cmp      r0, #0                   ; 02248BCC 000050e3
	mov      r7, #0x1f4               ; 02248BD0 7d7fa0e3
	bgt      .loc_02248BE4            ; 02248BD4 020000ca
	cmp      r0, #0                   ; 02248BD8 000050e3
	beq      .loc_02248CD8            ; 02248BDC 3d00000a
	b        Sub_0224A754             ; 02248BE0 db0600ea
.loc_02248BE4:
	cmp      r0, #0x65                ; 02248BE4 650050e3
	bgt      Sub_0224A754             ; 02248BE8 d90600ca
	cmp      r0, #0x64                ; 02248BEC 640050e3
	blt      Sub_0224A754             ; 02248BF0 d70600ba
	beq      .loc_02248CF8            ; 02248BF4 3f00000a
	cmp      r0, #0x65                ; 02248BF8 650050e3
	beq      .loc_0224913C            ; 02248BFC 4e01000a
	b        Sub_0224A754             ; 02248C00 d30600ea
.loc_02248C04:
	ldr      r2, [pc, #0xc30]         ; 02248C04 302c9fe5
	cmp      r0, r2                   ; 02248C08 020050e1
	bgt      .loc_02248C24            ; 02248C0C 040000ca
	movge    r6, sl                   ; 02248C10 0a60a0a1
	bge      .loc_022497B0            ; 02248C14 e50200aa
	cmp      r0, #0x12c               ; 02248C18 4b0f50e3
	beq      .loc_022493BC            ; 02248C1C e601000a
	b        Sub_0224A754             ; 02248C20 cb0600ea
.loc_02248C24:
	cmp      r0, #0x190               ; 02248C24 190e50e3
	beq      .loc_02249864            ; 02248C28 0d03000a
	b        Sub_0224A754             ; 02248C2C c80600ea
.loc_02248C30:
	ldr      r2, [pc, #0xc08]         ; 02248C30 082c9fe5
	cmp      r0, r2                   ; 02248C34 020050e1
	bgt      .loc_02248C7C            ; 02248C38 0f0000ca
	cmp      r0, r2                   ; 02248C3C 020050e1
	mov      fp, r5                   ; 02248C40 05b0a0e1
	movge    r6, #8                   ; 02248C44 0860a0a3
	bge      .loc_0224A558            ; 02248C48 420600aa
	cmp      r0, #0x3e8               ; 02248C4C fa0f50e3
	bgt      .loc_02248C6C            ; 02248C50 050000ca
	cmp      r0, #0x3e8               ; 02248C54 fa0f50e3
	add      r8, sp, #0x6c            ; 02248C58 6c808de2
	bge      .loc_0224A030            ; 02248C5C f30400aa
	cmp      r0, #0x258               ; 02248C60 960f50e3
	beq      .loc_02249A34            ; 02248C64 7203000a
	b        Sub_0224A754             ; 02248C68 b90600ea
.loc_02248C6C:
	sub      r1, r2, #0x63            ; 02248C6C 631042e2
	cmp      r0, r1                   ; 02248C70 010050e1
	beq      .loc_0224A4D0            ; 02248C74 1506000a
	b        Sub_0224A754             ; 02248C78 b50600ea
.loc_02248C7C:
	add      r3, r2, #0xc8            ; 02248C7C c83082e2
	cmp      r0, r3                   ; 02248C80 030050e1
	mov      r6, #0x1f4               ; 02248C84 7d6fa0e3
	ldr      r5, [pc, #0xba0]         ; 02248C88 a05b9fe5
	bgt      .loc_02248CA0            ; 02248C8C 030000ca
	add      r2, r2, #0xc8            ; 02248C90 c82082e2
	cmp      r0, r2                   ; 02248C94 020050e1
	bge      .loc_02249AB4            ; 02248C98 850300aa
	b        Sub_0224A754             ; 02248C9C ac0600ea
.loc_02248CA0:
	add      r3, r2, #0xcb            ; 02248CA0 cb3082e2
	cmp      r0, r3                   ; 02248CA4 030050e1
	bgt      Sub_0224A754             ; 02248CA8 a90600ca
	add      r3, r2, #0xc9            ; 02248CAC c93082e2
	cmp      r0, r3                   ; 02248CB0 030050e1
	blt      Sub_0224A754             ; 02248CB4 a60600ba
	beq      .loc_02249C3C            ; 02248CB8 df03000a
	add      r3, r2, #0xca            ; 02248CBC ca3082e2
	cmp      r0, r3                   ; 02248CC0 030050e1
	beq      .loc_02249FD0            ; 02248CC4 c104000a
	add      r2, r2, #0xcb            ; 02248CC8 cb2082e2
	cmp      r0, r2                   ; 02248CCC 020050e1
	beq      .loc_02249FF4            ; 02248CD0 c704000a
	b        Sub_0224A754             ; 02248CD4 9e0600ea
.loc_02248CD8:
	mov      r1, #0                   ; 02248CD8 0010a0e3


Sub_02248CDC::
; General logic (not yet identified)
; arm at 0x02248CDC, 0x44 bytes
; calls: Sub_02248CDC
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 02248CDC 000094e5
	add      r0, r0, r1, lsl #2       ; 02248CE0 010180e0
	add      r1, r1, #1               ; 02248CE4 011081e2
	str      r2, [r0, #0x460]         ; 02248CE8 602480e5
	cmp      r1, #8                   ; 02248CEC 080051e3
	blt      Sub_02248CDC             ; 02248CF0 f9ffffba
	b        Sub_0224A754             ; 02248CF4 960600ea
.loc_02248CF8:
	ldr      r2, [r1, #0x504]         ; 02248CF8 042591e5
	tst      r2, #1                   ; 02248CFC 010012e3
	addne    sp, sp, #0x90            ; 02248D00 90d08d12
	strne    sb, [r1, #0x4fc]         ; 02248D04 fc948115
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02248D08 f88fbd18
	add      r0, r0, #1               ; 02248D0C 010080e2
	ldr      fp, [pc, #0xb2c]         ; 02248D10 2cbb9fe5
	str      r0, [r1, #0x4fc]         ; 02248D14 fc0481e5
	mov      sl, #0                   ; 02248D18 00a0a0e3
	mov      r7, #0x69                ; 02248D1C 6970a0e3


Sub_02248D20::
; General logic (not yet identified)
; arm at 0x02248D20, 0x7C bytes
; calls: Sub_02248D20
; called from 1 known site(s)
	.arm
	ldr      r1, [r4]                 ; 02248D20 001094e5
	mov      r0, r8                   ; 02248D24 0800a0e1
	add      r3, r1, sl, lsl #3       ; 02248D28 8a3181e0
	ldr      r2, [r3, #0x2fc]         ; 02248D2C fc2293e5
	mov      r1, r7                   ; 02248D30 0710a0e1
	str      r2, [sp]                 ; 02248D34 00208de5
	ldr      ip, [r3, #0x300]         ; 02248D38 00c393e5
	mov      r2, r6                   ; 02248D3C 0620a0e1
	mov      r3, sb                   ; 02248D40 0930a0e1
	str      ip, [sp, #4]             ; 02248D44 04c08de5
	bl       Sub_020CA7AC             ; 02248D48 9706faeb
	str      sb, [sp]                 ; 02248D4C 00908de5
	str      r8, [sp, #4]             ; 02248D50 04808de5
	ldr      r0, [r4]                 ; 02248D54 000094e5
	mov      r1, fp                   ; 02248D58 0b10a0e1
	add      r0, r0, #0x268           ; 02248D5C 9a0f80e2
	add      r0, r0, sl, lsl #2       ; 02248D60 0a0180e0
	mov      r2, sb                   ; 02248D64 0920a0e1
	mov      r3, r5                   ; 02248D68 0530a0e1
	bl       Sub_020CA7D4             ; 02248D6C 9806faeb
	add      sl, sl, #1               ; 02248D70 01a08ae2
	cmp      sl, #5                   ; 02248D74 05005ae3
	blt      Sub_02248D20             ; 02248D78 e8ffffba
	ldr      r4, [pc, #0xab0]         ; 02248D7C b04a9fe5
	ldr      r5, [pc, #0xac0]         ; 02248D80 c05a9fe5
	add      sb, sp, #0x6c            ; 02248D84 6c908de2
	mov      r7, #3                   ; 02248D88 0370a0e3
	mov      fp, #1                   ; 02248D8C 01b0a0e3
	mov      r6, #0                   ; 02248D90 0060a0e3
	mov      sl, #0xa                 ; 02248D94 0aa0a0e3
	mov      r8, #0x68                ; 02248D98 6880a0e3


Sub_02248D9C::
; General logic (not yet identified)
; arm at 0x02248D9C, 0x78 bytes
; calls: Sub_02248D9C
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 02248D9C 000094e5
	add      r1, r0, sl, lsl #3       ; 02248DA0 8a1180e0
	ldr      r0, [r1, #0x2fc]         ; 02248DA4 fc0291e5
	cmp      r0, #0                   ; 02248DA8 000050e3
	beq      .loc_02248DF0            ; 02248DAC 0f00000a
	str      r0, [sp]                 ; 02248DB0 00008de5
	ldr      ip, [r1, #0x300]         ; 02248DB4 00c391e5
	mov      r0, sb                   ; 02248DB8 0900a0e1
	mov      r1, r8                   ; 02248DBC 0810a0e1
	mov      r2, r7                   ; 02248DC0 0720a0e1
	mov      r3, r6                   ; 02248DC4 0630a0e1
	str      ip, [sp, #4]             ; 02248DC8 04c08de5
	bl       Sub_020CA7AC             ; 02248DCC 7606faeb
	stm      sp, {r6, sb}             ; 02248DD0 40028de8
	ldr      r0, [r4]                 ; 02248DD4 000094e5
	mov      r1, r5                   ; 02248DD8 0510a0e1
	add      r0, r0, #0x268           ; 02248DDC 9a0f80e2
	add      r0, r0, sl, lsl #2       ; 02248DE0 0a0180e0
	mov      r2, r6                   ; 02248DE4 0620a0e1
	mov      r3, fp                   ; 02248DE8 0b30a0e1
	bl       Sub_020CA7D4             ; 02248DEC 7806faeb
.loc_02248DF0:
	add      sl, sl, #1               ; 02248DF0 01a08ae2
	cmp      sl, #0xd                 ; 02248DF4 0d005ae3
	blt      Sub_02248D9C             ; 02248DF8 e7ffffba
	ldr      r7, [pc, #0xa2c]         ; 02248DFC 2c7a9fe5
	add      r6, sp, #0x6c            ; 02248E00 6c608de2
	mov      r5, #0x67                ; 02248E04 6750a0e3
	mov      fp, #3                   ; 02248E08 03b0a0e3
	mov      r4, #0x114               ; 02248E0C 454fa0e3
	mov      sl, #0x12                ; 02248E10 12a0a0e3


Sub_02248E14::
; Uses multiply instructions
; arm at 0x02248E14, 0xB4 bytes
; calls: Sub_0223E8BC, Sub_02248E14
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0xa18]         ; 02248E14 180a9fe5
	ldr      sb, [r0]                 ; 02248E18 009090e5
	add      r0, sb, sl, lsl #3       ; 02248E1C 8a0189e0
	ldr      r8, [r0, #0x2fc]         ; 02248E20 fc8290e5
	cmp      r8, #0                   ; 02248E24 000058e3
	beq      .loc_02248E88            ; 02248E28 1600000a
	add      r0, sb, sl               ; 02248E2C 0a0089e0
	ldrb     r1, [r0, #0x4e2]         ; 02248E30 e214d0e5
	mla      r0, r1, r4, r7           ; 02248E34 917420e0
	bl       Sub_0223E8BC             ; 02248E38 9fd6ffeb
	mov      r3, r0                   ; 02248E3C 0030a0e1
	str      r8, [sp]                 ; 02248E40 00808de5
	add      r1, sb, sl, lsl #3       ; 02248E44 8a1189e0
	ldr      r1, [r1, #0x300]         ; 02248E48 001391e5
	mov      r0, r6                   ; 02248E4C 0600a0e1
	str      r1, [sp, #4]             ; 02248E50 04108de5
	mov      r1, r5                   ; 02248E54 0510a0e1
	mov      r2, fp                   ; 02248E58 0b20a0e1
	bl       Sub_020CA7AC             ; 02248E5C 5206faeb
	mov      r0, #0                   ; 02248E60 0000a0e3
	stm      sp, {r0, r6}             ; 02248E64 41008de8
	ldr      r0, [pc, #0x9c4]         ; 02248E68 c4099fe5
	mov      r2, #0                   ; 02248E6C 0020a0e3
	ldr      r0, [r0]                 ; 02248E70 000090e5
	ldr      r1, [pc, #0x9d0]         ; 02248E74 d0199fe5
	add      r0, r0, #0x268           ; 02248E78 9a0f80e2
	add      r0, r0, sl, lsl #2       ; 02248E7C 0a0180e0
	mov      r3, r2                   ; 02248E80 0230a0e1
	bl       Sub_020CA7D4             ; 02248E84 5206faeb
.loc_02248E88:
	add      sl, sl, #1               ; 02248E88 01a08ae2
	cmp      sl, #0x15                ; 02248E8C 15005ae3
	blt      Sub_02248E14             ; 02248E90 dfffffba
	ldr      r6, [pc, #0x998]         ; 02248E94 98699fe5
	mov      sl, #0x1a                ; 02248E98 1aa0a0e3
	ldr      r1, [r6]                 ; 02248E9C 001096e5
	mov      r0, sl                   ; 02248EA0 0a00a0e1
	add      r2, r1, #0x268           ; 02248EA4 9a2f81e2
	mov      r1, #0x1c                ; 02248EA8 1c10a0e3
	add      r8, sp, #0x6c            ; 02248EAC 6c808de2
	ldr      sb, [pc, #0x978]         ; 02248EB0 78999fe5
	mov      fp, #3                   ; 02248EB4 03b0a0e3
	mov      r4, #0x114               ; 02248EB8 454fa0e3
	bl       Sub_020CA888             ; 02248EBC 7106faeb
	ldr      r5, [pc, #0x988]         ; 02248EC0 88599fe5
	mov      r7, #0x67                ; 02248EC4 6770a0e3


Sub_02248EC8::
; Uses multiply instructions
; arm at 0x02248EC8, 0xFC bytes
; calls: Sub_02248EC8
; called from 1 known site(s)
	.arm
	ldr      r2, [r6]                 ; 02248EC8 002096e5
	add      r1, r2, sl, lsl #3       ; 02248ECC 8a1182e0
	ldr      r0, [r1, #0x2fc]         ; 02248ED0 fc0291e5
	cmp      r0, #0                   ; 02248ED4 000050e3
	addne    r2, r2, sl               ; 02248ED8 0a208210
	ldrbne   r3, [r2, #0x4da]         ; 02248EDC da34d215
	mlane    r2, r3, r4, sb           ; 02248EE0 93942210
	ldrhne   r2, [r2, #0x2a]          ; 02248EE4 ba22d211
	cmpne    r2, r5                   ; 02248EE8 05005211
	beq      .loc_02248F44            ; 02248EEC 1400000a
	str      r0, [sp]                 ; 02248EF0 00008de5
	ldr      r3, [r1, #0x300]         ; 02248EF4 003391e5
	mov      r0, r8                   ; 02248EF8 0800a0e1
	str      r3, [sp, #4]             ; 02248EFC 04308de5
	mov      r1, r7                   ; 02248F00 0710a0e1
	mov      r2, fp                   ; 02248F04 0b20a0e1
	mov      r3, #0                   ; 02248F08 0030a0e3
	bl       Sub_020CA7AC             ; 02248F0C 2606faeb
	mov      r2, #0                   ; 02248F10 0020a0e3
	ldr      r1, [r6]                 ; 02248F14 001096e5
	mov      r0, r2                   ; 02248F18 0200a0e1
	stm      sp, {r0, r8}             ; 02248F1C 01018de8
	add      r0, r1, #0x268           ; 02248F20 9a0f81e2
	add      r1, r1, sl               ; 02248F24 0a1081e0
	ldrb     r1, [r1, #0x4da]         ; 02248F28 da14d1e5
	sub      r3, sl, #0x14            ; 02248F2C 14304ae2
	add      r0, r0, sl, lsl #2       ; 02248F30 0a0180e0
	mla      ip, r1, r4, sb           ; 02248F34 91942ce0
	ldrh     r1, [ip, #0x2a]          ; 02248F38 ba12dce1
	and      r3, r3, #0xff            ; 02248F3C ff3003e2
	bl       Sub_020CA7D4             ; 02248F40 2306faeb
.loc_02248F44:
	add      sl, sl, #1               ; 02248F44 01a08ae2
	cmp      sl, #0x1d                ; 02248F48 1d005ae3
	blt      Sub_02248EC8             ; 02248F4C ddffffba
	ldr      sl, [pc, #0x8dc]         ; 02248F50 dca89fe5
	ldr      r6, [pc, #0x8d4]         ; 02248F54 d4689fe5
	ldr      r1, [sl]                 ; 02248F58 00109ae5
	mov      r4, #3                   ; 02248F5C 0340a0e3
	ldr      r0, [r1, #0x504]         ; 02248F60 040591e5
	mov      sb, #0x114               ; 02248F64 459fa0e3
	tst      r0, #0x10                ; 02248F68 100010e3
	mov      r7, #0                   ; 02248F6C 0070a0e3
	beq      .loc_02248FBC            ; 02248F70 1100000a
	ldr      r0, [r1, #0x40c]         ; 02248F74 0c0491e5
	add      r5, sp, #0x6c            ; 02248F78 6c508de2
	str      r0, [sp]                 ; 02248F7C 00008de5
	ldr      r1, [r1, #0x410]         ; 02248F80 101491e5
	mov      r0, r5                   ; 02248F84 0500a0e1
	str      r1, [sp, #4]             ; 02248F88 04108de5
	mov      r3, r7                   ; 02248F8C 0730a0e1
	mov      r1, #0x67                ; 02248F90 6710a0e3
	mov      r2, r4                   ; 02248F94 0420a0e1
	bl       Sub_020CA7AC             ; 02248F98 0306faeb
	str      r7, [sp]                 ; 02248F9C 00708de5
	str      r5, [sp, #4]             ; 02248FA0 04508de5
	ldr      r0, [sl]                 ; 02248FA4 00009ae5
	ldr      r1, [pc, #0x8a4]         ; 02248FA8 a4189fe5
	add      r0, r0, #0x2f0           ; 02248FAC 2f0e80e2
	mov      r2, r7                   ; 02248FB0 0720a0e1
	mov      r3, #0xe                 ; 02248FB4 0e30a0e3
	bl       Sub_020CA7D4             ; 02248FB8 0506faeb
.loc_02248FBC:
	mov      r5, #0x64                ; 02248FBC 6450a0e3
	mov      r8, #0                   ; 02248FC0 0080a0e3


Sub_02248FC4::
; Uses multiply instructions
; arm at 0x02248FC4, 0xE4 bytes
; calls: Sub_0223F0E0, Sub_02248FC4
; called from 1 known site(s)
	.arm
	ldr      r0, [sl]                 ; 02248FC4 00009ae5
	add      r1, r0, r8, lsl #3       ; 02248FC8 881180e0
	ldr      r2, [r1, #0x34c]         ; 02248FCC 4c2391e5
	cmp      r2, #0                   ; 02248FD0 000052e3
	beq      .loc_0224907C            ; 02248FD4 2800000a
	add      r0, r0, r8               ; 02248FD8 080080e0
	ldrb     fp, [r0, #0x4f4]         ; 02248FDC f4b4d0e5
	ldr      r3, [r1, #0x350]         ; 02248FE0 503391e5
	mov      r0, r7                   ; 02248FE4 0700a0e1
	mla      r1, fp, sb, r6           ; 02248FE8 9b6921e0
	sub      r3, r3, #0x10            ; 02248FEC 103043e2
	stm      sp, {r3, r5}             ; 02248FF0 28008de8
	str      r4, [sp, #8]             ; 02248FF4 08408de5
	ldr      fp, [r1, #0x34]          ; 02248FF8 34b091e5
	add      r3, r2, #0x10            ; 02248FFC 103082e2
	str      fp, [sp, #0xc]           ; 02249000 0cb08de5
	ldr      r2, [r1, #0x38]          ; 02249004 382091e5
	mov      r1, r7                   ; 02249008 0710a0e1
	str      r2, [sp, #0x10]          ; 0224900C 10208de5
	mov      r2, #4                   ; 02249010 0420a0e3
	bl       Sub_0223F0E0             ; 02249014 31d8ffeb
	ldr      r2, [sl]                 ; 02249018 00209ae5
	mov      r1, #1                   ; 0224901C 0110a0e3
	add      r2, r2, r8, lsl #3       ; 02249020 882182e0
	str      r0, [r2, #0x424]         ; 02249024 240482e5
	ldr      r3, [sl]                 ; 02249028 00309ae5
	mov      r0, r7                   ; 0224902C 0700a0e1
	add      r2, r3, r8               ; 02249030 082083e0
	ldrb     ip, [r2, #0x4f4]         ; 02249034 f4c4d2e5
	add      r3, r3, r8, lsl #3       ; 02249038 883183e0
	ldr      r2, [r3, #0x350]         ; 0224903C 502393e5
	mla      fp, ip, sb, r6           ; 02249040 9c692be0
	sub      r2, r2, #8               ; 02249044 082042e2
	stm      sp, {r2, r5}             ; 02249048 24008de8
	str      r4, [sp, #8]             ; 0224904C 08408de5
	ldrsh    ip, [fp, #0x3c]          ; 02249050 fcc3dbe1
	mov      r2, #4                   ; 02249054 0420a0e3
	str      ip, [sp, #0xc]           ; 02249058 0cc08de5
	ldrsh    fp, [fp, #0x3e]          ; 0224905C feb3dbe1
	str      fp, [sp, #0x10]          ; 02249060 10b08de5
	ldr      r3, [r3, #0x34c]         ; 02249064 4c3393e5
	add      r3, r3, #0x10            ; 02249068 103083e2
	bl       Sub_0223F0E0             ; 0224906C 1bd8ffeb
	ldr      r1, [sl]                 ; 02249070 00109ae5
	add      r1, r1, r8, lsl #3       ; 02249074 881181e0
	str      r0, [r1, #0x428]         ; 02249078 280481e5
.loc_0224907C:
	add      r8, r8, #1               ; 0224907C 018088e2
	cmp      r8, #3                   ; 02249080 030058e3
	blt      Sub_02248FC4             ; 02249084 ceffffba
	mov      r7, #0                   ; 02249088 0070a0e3
	ldr      r6, [pc, #0x79c]         ; 0224908C 9c679fe5
	ldr      r5, [pc, #0x79c]         ; 02249090 9c579fe5
	; ptr 0x0225F428
	ldr      fp, [pc, #0x7bc]         ; 02249094 bcb79fe5
	mov      sb, #0x64                ; 02249098 6490a0e3
	mov      r8, #3                   ; 0224909C 0380a0e3
	mov      r4, #0x114               ; 022490A0 454fa0e3
	mov      sl, r7                   ; 022490A4 07a0a0e1


Sub_022490A8::
; Uses multiply instructions
; arm at 0x022490A8, 0x9C bytes
; calls: Sub_0223F138, Sub_022490A8, Sub_0224C8E8
; called from 1 known site(s)
	.arm
	ldr      r0, [r5]                 ; 022490A8 000095e5
	add      r1, r0, sl, lsl #3       ; 022490AC 8a1180e0
	ldr      r0, [r1, #0x34c]         ; 022490B0 4c0391e5
	cmp      r0, #0                   ; 022490B4 000050e3
	beq      .loc_02249118            ; 022490B8 1600000a
	add      r0, r0, #8               ; 022490BC 080080e2
	str      r0, [sp]                 ; 022490C0 00008de5
	ldr      r1, [r1, #0x350]         ; 022490C4 501391e5
	mov      r0, r7                   ; 022490C8 0700a0e1
	sub      r1, r1, #0x10            ; 022490CC 101041e2
	stmib    sp, {r1, sb}             ; 022490D0 02028de9
	mov      r1, #1                   ; 022490D4 0110a0e3
	mov      r2, r1                   ; 022490D8 0120a0e1
	mov      r3, r8                   ; 022490DC 0830a0e1
	str      r8, [sp, #0xc]           ; 022490E0 0c808de5
	bl       Sub_0223F138             ; 022490E4 13d8ffeb
	ldr      r2, [r5]                 ; 022490E8 002095e5
	mov      r1, fp                   ; 022490EC 0b10a0e1
	add      r2, r2, sl, lsl #2       ; 022490F0 0a2182e0
	str      r0, [r2, #0x248]         ; 022490F4 480282e5
	ldr      r2, [r5]                 ; 022490F8 002095e5
	add      r0, r2, sl, lsl #2       ; 022490FC 0a0182e0
	add      r2, r2, sl               ; 02249100 0a2082e0
	ldrb     r3, [r2, #0x4f4]         ; 02249104 f434d2e5
	ldr      r0, [r0, #0x248]         ; 02249108 480290e5
	mla      r2, r3, r4, r6           ; 0224910C 936422e0
	ldrb     r2, [r2, #0x70]          ; 02249110 7020d2e5
	bl       Sub_0208D8E0             ; 02249114 f111f9eb
.loc_02249118:
	add      sl, sl, #1               ; 02249118 01a08ae2
	cmp      sl, #3                   ; 0224911C 03005ae3
	ldr      r0, [pc, #0x70c]         ; 02249120 0c079fe5
	blt      Sub_022490A8             ; 02249124 dfffffba
	ldr      r1, [r0]                 ; 02249128 001090e5
	ldr      r0, [r1, #0x504]         ; 0224912C 040591e5
	orr      r0, r0, #1               ; 02249130 010080e3
.loc_02249134:
	str      r0, [r1, #0x504]         ; 02249134 040581e5
	b        Sub_0224A754             ; 02249138 850500ea
.loc_0224913C:
	bl       Sub_0224C8E8             ; 0224913C e90d00eb
	mov      r5, #0                   ; 02249140 0050a0e3


Sub_02249144::
; General logic (not yet identified)
; arm at 0x02249144, 0x44 bytes
; calls: Sub_02249144
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 02249144 000094e5
	add      r1, r0, r5, lsl #3       ; 02249148 851180e0
	ldr      r0, [r1, #0x300]         ; 0224914C 000391e5
	sub      r0, r0, #8               ; 02249150 080040e2
	str      r0, [r1, #0x300]         ; 02249154 000381e5
	ldr      r1, [r4]                 ; 02249158 001094e5
	add      r0, r1, r5, lsl #3       ; 0224915C 850181e0
	add      r3, r1, #0x268           ; 02249160 9a3f81e2
	ldr      r1, [r0, #0x2fc]         ; 02249164 fc1290e5
	ldr      r2, [r0, #0x300]         ; 02249168 002390e5
	add      r0, r3, r5, lsl #2       ; 0224916C 050183e0
	bl       Sub_020CA8EC             ; 02249170 dd05faeb
	add      r5, r5, #1               ; 02249174 015085e2
	cmp      r5, #5                   ; 02249178 050055e3
	blt      Sub_02249144             ; 0224917C f0ffffba
	mov      r6, #0                   ; 02249180 0060a0e3
	mvn      r5, #7                   ; 02249184 0750e0e3


Sub_02249188::
; General logic (not yet identified)
; arm at 0x02249188, 0x64 bytes
; calls: Sub_022482F8, Sub_02249188
; called from 1 known site(s)
	.arm
	lsl      r0, r6, #0x10            ; 02249188 0608a0e1
	mov      r1, sb                   ; 0224918C 0910a0e1
	mov      r2, r5                   ; 02249190 0520a0e1
	mov      r3, sb                   ; 02249194 0930a0e1
	asr      r0, r0, #0x10            ; 02249198 4008a0e1
	bl       Sub_022482F8             ; 0224919C 55fcffeb
	add      r6, r6, #1               ; 022491A0 016086e2
	cmp      r6, #3                   ; 022491A4 030056e3
	blt      Sub_02249188             ; 022491A8 f6ffffba
	ldr      r1, [r4]                 ; 022491AC 001094e5
	ldr      r0, [r1, #0x504]         ; 022491B0 040591e5
	tst      r0, #0x10                ; 022491B4 100010e3
	ldr      r0, [r1, #0x300]         ; 022491B8 000391e5
	beq      .loc_022491C8            ; 022491BC 0100000a
	cmp      r0, #0x98                ; 022491C0 980050e3
	b        .loc_022491CC            ; 022491C4 000000ea
.loc_022491C8:
	cmp      r0, #0xb8                ; 022491C8 b80050e3
.loc_022491CC:
	strle    r7, [r1, #0x4fc]         ; 022491CC fc7481d5
	b        Sub_0224A754             ; 022491D0 5f0500ea
.loc_022491D4:
	ldr      r0, [r1, #0x504]         ; 022491D4 040591e5
	tst      r0, #1                   ; 022491D8 010010e3
	addeq    sp, sp, #0x90            ; 022491DC 90d08d02
	streq    sb, [r1, #0x4fc]         ; 022491E0 fc948105
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022491E4 f88fbd08
	mov      r5, #0                   ; 022491E8 0050a0e3


Sub_022491EC::
; General logic (not yet identified)
; arm at 0x022491EC, 0x44 bytes
; calls: Sub_022491EC
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 022491EC 000094e5
	add      r1, r0, r5, lsl #3       ; 022491F0 851180e0
	ldr      r0, [r1, #0x300]         ; 022491F4 000391e5
	add      r0, r0, #8               ; 022491F8 080080e2
	str      r0, [r1, #0x300]         ; 022491FC 000381e5
	ldr      r1, [r4]                 ; 02249200 001094e5
	add      r0, r1, r5, lsl #3       ; 02249204 850181e0
	add      r3, r1, #0x268           ; 02249208 9a3f81e2
	ldr      r1, [r0, #0x2fc]         ; 0224920C fc1290e5
	ldr      r2, [r0, #0x300]         ; 02249210 002390e5
	add      r0, r3, r5, lsl #2       ; 02249214 050183e0
	bl       Sub_020CA8EC             ; 02249218 b305faeb
	add      r5, r5, #1               ; 0224921C 015085e2
	cmp      r5, #5                   ; 02249220 050055e3
	blt      Sub_022491EC             ; 02249224 f0ffffba
	mov      r6, #0                   ; 02249228 0060a0e3
	mov      r5, r6                   ; 0224922C 0650a0e1


Sub_02249230::
; General logic (not yet identified)
; arm at 0x02249230, 0x8C bytes
; calls: Sub_022482F8, Sub_02249230, Sub_0224A754
; called from 1 known site(s)
	.arm
	lsl      r0, r6, #0x10            ; 02249230 0608a0e1
	mov      r1, r5                   ; 02249234 0510a0e1
	mov      r2, sl                   ; 02249238 0a20a0e1
	mov      r3, r5                   ; 0224923C 0530a0e1
	asr      r0, r0, #0x10            ; 02249240 4008a0e1
	bl       Sub_022482F8             ; 02249244 2bfcffeb
	add      r6, r6, #1               ; 02249248 016086e2
	cmp      r6, #3                   ; 0224924C 030056e3
	blt      Sub_02249230             ; 02249250 f6ffffba
	ldr      r1, [r4]                 ; 02249254 001094e5
	ldr      r0, [r1, #0x300]         ; 02249258 000391e5
	cmp      r0, #0x100               ; 0224925C 010c50e3
	blt      Sub_0224A754             ; 02249260 3b0500ba
	str      r5, [r1, #0x4fc]         ; 02249264 fc5481e5
	ldr      r1, [r4]                 ; 02249268 001094e5
	mov      r0, r5                   ; 0224926C 0500a0e1
	add      r2, r1, #0x268           ; 02249270 9a2f81e2
	mov      r1, #4                   ; 02249274 0410a0e3
	bl       Sub_020CA888             ; 02249278 8205faeb
	ldr      r1, [r4]                 ; 0224927C 001094e5
	mov      r0, #0xa                 ; 02249280 0a00a0e3
	add      r2, r1, #0x268           ; 02249284 9a2f81e2
	mov      r1, #0xc                 ; 02249288 0c10a0e3
	bl       Sub_020CA888             ; 0224928C 7d05faeb
	ldr      r1, [r4]                 ; 02249290 001094e5
	mov      r0, #0x12                ; 02249294 1200a0e3
	add      r2, r1, #0x268           ; 02249298 9a2f81e2
	mov      r1, #0x14                ; 0224929C 1410a0e3
	bl       Sub_020CA888             ; 022492A0 7805faeb
	ldr      r1, [r4]                 ; 022492A4 001094e5
	mov      r0, #0x1a                ; 022492A8 1a00a0e3
	add      r2, r1, #0x268           ; 022492AC 9a2f81e2
	mov      r1, #0x1c                ; 022492B0 1c10a0e3
	bl       Sub_020CA888             ; 022492B4 7305faeb
	mov      r0, #0                   ; 022492B8 0000a0e3


Sub_022492BC::
; General logic (not yet identified)
; arm at 0x022492BC, 0x30 bytes
; calls: Sub_022492BC
; called from 1 known site(s)
	.arm
	ldr      r1, [r4]                 ; 022492BC 001094e5
	add      r1, r1, r5, lsl #3       ; 022492C0 851181e0
	str      r0, [r1, #0x300]         ; 022492C4 000381e5
	ldr      r1, [r4]                 ; 022492C8 001094e5
	add      r2, r1, r5, lsl #3       ; 022492CC 852181e0
	ldr      r1, [r2, #0x300]         ; 022492D0 001392e5
	add      r5, r5, #1               ; 022492D4 015085e2
	str      r1, [r2, #0x2fc]         ; 022492D8 fc1282e5
	cmp      r5, #5                   ; 022492DC 050055e3
	blt      Sub_022492BC             ; 022492E0 f5ffffba
	ldr      r1, [pc, #0x548]         ; 022492E4 48159fe5
	mov      r4, #0                   ; 022492E8 0040a0e3


Sub_022492EC::
; General logic (not yet identified)
; arm at 0x022492EC, 0x64 bytes
; calls: Sub_022492EC
; called from 1 known site(s)
	.arm
	ldr      r2, [r1]                 ; 022492EC 002091e5
	add      r2, r2, r0, lsl #3       ; 022492F0 802182e0
	str      r4, [r2, #0x350]         ; 022492F4 504382e5
	ldr      r2, [r1]                 ; 022492F8 002091e5
	add      r3, r2, r0, lsl #3       ; 022492FC 803182e0
	ldr      r2, [r3, #0x350]         ; 02249300 502393e5
	str      r2, [r3, #0x34c]         ; 02249304 4c2383e5
	ldr      r2, [r1]                 ; 02249308 002091e5
	add      r2, r2, r0, lsl #3       ; 0224930C 802182e0
	str      r4, [r2, #0x390]         ; 02249310 904382e5
	ldr      r2, [r1]                 ; 02249314 002091e5
	add      r3, r2, r0, lsl #3       ; 02249318 803182e0
	ldr      r2, [r3, #0x390]         ; 0224931C 902393e5
	str      r2, [r3, #0x38c]         ; 02249320 8c2383e5
	ldr      r2, [r1]                 ; 02249324 002091e5
	add      r2, r2, r0, lsl #3       ; 02249328 802182e0
	str      r4, [r2, #0x3d0]         ; 0224932C d04382e5
	ldr      r2, [r1]                 ; 02249330 002091e5
	add      r3, r2, r0, lsl #3       ; 02249334 803182e0
	ldr      r2, [r3, #0x3d0]         ; 02249338 d02393e5
	add      r0, r0, #1               ; 0224933C 010080e2
	str      r2, [r3, #0x3cc]         ; 02249340 cc2383e5
	cmp      r0, #3                   ; 02249344 030050e3
	blt      Sub_022492EC             ; 02249348 e7ffffba
	ldr      r5, [pc, #0x4e0]         ; 0224934C e0549fe5


Sub_02249350::
; General logic (not yet identified)
; arm at 0x02249350, 0x40 bytes
; calls: Sub_02249350
; called from 1 known site(s)
	.arm
	ldr      r0, [r5]                 ; 02249350 000095e5
	add      r0, r0, #0x24            ; 02249354 240080e2
	add      r0, r0, #0x400           ; 02249358 010b80e2
	add      r0, r0, r4, lsl #3       ; 0224935C 840180e0
	bl       Sub_020CA9B0             ; 02249360 9205faeb
	ldr      r0, [r5]                 ; 02249364 000095e5
	lsl      r1, r4, #1               ; 02249368 8410a0e1
	add      r0, r0, #0x24            ; 0224936C 240080e2
	add      r2, r0, #0x400           ; 02249370 012b80e2
	add      r0, r1, #1               ; 02249374 010081e2
	add      r0, r2, r0, lsl #2       ; 02249378 000182e0
	bl       Sub_020CA9B0             ; 0224937C 8b05faeb
	add      r4, r4, #1               ; 02249380 014084e2
	cmp      r4, #3                   ; 02249384 030054e3
	blt      Sub_02249350             ; 02249388 f0ffffba
	mov      r4, #0                   ; 0224938C 0040a0e3


Sub_02249390::
; General logic (not yet identified)
; arm at 0x02249390, 0x54 bytes
; calls: Sub_02249390
; called from 1 known site(s)
	.arm
	ldr      r0, [r5]                 ; 02249390 000095e5
	add      r0, r0, #0x248           ; 02249394 920f80e2
	add      r0, r0, r4, lsl #2       ; 02249398 040180e0
	bl       Sub_020CA9D4             ; 0224939C 8c05faeb
	add      r4, r4, #1               ; 022493A0 014084e2
	cmp      r4, #3                   ; 022493A4 030054e3
	blt      Sub_02249390             ; 022493A8 f8ffffba
	ldr      r1, [r5]                 ; 022493AC 001095e5
	ldr      r0, [r1, #0x504]         ; 022493B0 040591e5
	bic      r0, r0, #1               ; 022493B4 0100c0e3
	b        .loc_0224A728            ; 022493B8 da0400ea
.loc_022493BC:
	ldr      r2, [r1, #0x504]         ; 022493BC 042591e5
	tst      r2, #2                   ; 022493C0 020012e3
	addne    sp, sp, #0x90            ; 022493C4 90d08d12
	strne    sb, [r1, #0x4fc]         ; 022493C8 fc948115
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022493CC f88fbd18
	add      r0, r0, #1               ; 022493D0 010080e2
	ldr      fp, [pc, #0x468]         ; 022493D4 68b49fe5
	str      r0, [r1, #0x4fc]         ; 022493D8 fc0481e5
	mov      sl, r5                   ; 022493DC 05a0a0e1
	mov      r7, #0x69                ; 022493E0 6970a0e3


Sub_022493E4::
; General logic (not yet identified)
; arm at 0x022493E4, 0x78 bytes
; calls: Sub_022493E4
; called from 1 known site(s)
	.arm
	ldr      r1, [r4]                 ; 022493E4 001094e5
	mov      r0, r8                   ; 022493E8 0800a0e1
	add      r3, r1, sl, lsl #3       ; 022493EC 8a3181e0
	ldr      r2, [r3, #0x2fc]         ; 022493F0 fc2293e5
	mov      r1, r7                   ; 022493F4 0710a0e1
	str      r2, [sp]                 ; 022493F8 00208de5
	ldr      ip, [r3, #0x300]         ; 022493FC 00c393e5
	mov      r2, r6                   ; 02249400 0620a0e1
	mov      r3, sb                   ; 02249404 0930a0e1
	str      ip, [sp, #4]             ; 02249408 04c08de5
	bl       Sub_020CA7AC             ; 0224940C e604faeb
	str      sb, [sp]                 ; 02249410 00908de5
	str      r8, [sp, #4]             ; 02249414 04808de5
	ldr      r0, [r4]                 ; 02249418 000094e5
	mov      r1, fp                   ; 0224941C 0b10a0e1
	add      r0, r0, #0x268           ; 02249420 9a0f80e2
	add      r0, r0, sl, lsl #2       ; 02249424 0a0180e0
	mov      r2, sb                   ; 02249428 0920a0e1
	mov      r3, r5                   ; 0224942C 0530a0e1
	bl       Sub_020CA7D4             ; 02249430 e704faeb
	add      sl, sl, #1               ; 02249434 01a08ae2
	cmp      sl, #0xa                 ; 02249438 0a005ae3
	blt      Sub_022493E4             ; 0224943C e8ffffba
	ldr      r7, [pc, #0x414]         ; 02249440 14749fe5
	ldr      fp, [pc, #0x3e4]         ; 02249444 e4b39fe5
	ldr      r4, [pc, #0x3e4]         ; 02249448 e4439fe5
	add      r6, sp, #0x6c            ; 0224944C 6c608de2
	mov      r5, #0                   ; 02249450 0050a0e3
	mov      sl, #0xd                 ; 02249454 0da0a0e3
	sub      r8, r7, #1               ; 02249458 018047e2


Sub_0224945C::
; Uses multiply instructions
; arm at 0x0224945C, 0xB4 bytes
; calls: Sub_0224945C
; called from 1 known site(s)
	.arm
	ldr      r1, [r4]                 ; 0224945C 001094e5
	add      r0, r1, sl, lsl #3       ; 02249460 8a0181e0
	ldr      r0, [r0, #0x2fc]         ; 02249464 fc0290e5
	cmp      r0, #0                   ; 02249468 000050e3
	beq      .loc_022494EC            ; 0224946C 1e00000a
	add      r2, r1, sl               ; 02249470 0a2081e0
	ldrb     r3, [r2, #0x4ea]         ; 02249474 ea34d2e5
	mov      r2, #0x114               ; 02249478 452fa0e3
	mov      sb, r8                   ; 0224947C 0890a0e1
	mla      r2, r3, r2, fp           ; 02249480 93b222e0
	ldrsb    r2, [r2, #0x6f]          ; 02249484 df26d2e1
	mov      r3, r5                   ; 02249488 0530a0e1
	str      r0, [sp]                 ; 0224948C 00008de5
	add      r0, r1, sl, lsl #3       ; 02249490 8a0181e0
	ldr      r1, [r0, #0x300]         ; 02249494 001390e5
	cmp      r2, #2                   ; 02249498 020052e3
	moveq    sb, r7                   ; 0224949C 0790a001
	cmp      r2, #3                   ; 022494A0 030052e3
	addeq    sb, r7, #1               ; 022494A4 01908702
	cmp      r2, #4                   ; 022494A8 040052e3
	addeq    sb, r7, #2               ; 022494AC 02908702
	cmp      r2, #5                   ; 022494B0 050052e3
	str      r1, [sp, #4]             ; 022494B4 04108de5
	mov      r0, r6                   ; 022494B8 0600a0e1
	mov      r1, #0x68                ; 022494BC 6810a0e3
	mov      r2, #3                   ; 022494C0 0320a0e3
	addeq    sb, r7, #3               ; 022494C4 03908702
	bl       Sub_020CA7AC             ; 022494C8 b704faeb
	stm      sp, {r5, r6}             ; 022494CC 60008de8
	ldr      r0, [r4]                 ; 022494D0 000094e5
	mov      r1, sb                   ; 022494D4 0910a0e1
	add      r0, r0, #0x268           ; 022494D8 9a0f80e2
	mov      r2, r5                   ; 022494DC 0520a0e1
	add      r0, r0, sl, lsl #2       ; 022494E0 0a0180e0
	mov      r3, #1                   ; 022494E4 0130a0e3
	bl       Sub_020CA7D4             ; 022494E8 b904faeb
.loc_022494EC:
	add      sl, sl, #1               ; 022494EC 01a08ae2
	cmp      sl, #0x12                ; 022494F0 12005ae3
	blt      Sub_0224945C             ; 022494F4 d8ffffba
	ldr      r7, [pc, #0x330]         ; 022494F8 30739fe5
	ldr      r4, [pc, #0x330]         ; 022494FC 30439fe5
	add      r6, sp, #0x6c            ; 02249500 6c608de2
	mov      fp, #0x114               ; 02249504 45bfa0e3
	mov      r5, #0                   ; 02249508 0050a0e3
	mov      sl, #0x15                ; 0224950C 15a0a0e3


Sub_02249510::
; Uses multiply instructions
; arm at 0x02249510, 0xA8 bytes
; calls: Sub_0223E8BC, Sub_02249510
; called from 1 known site(s)
	.arm
	ldr      sb, [r4]                 ; 02249510 009094e5
	add      r0, sb, sl, lsl #3       ; 02249514 8a0189e0
	ldr      r8, [r0, #0x2fc]         ; 02249518 fc8290e5
	cmp      r8, #0                   ; 0224951C 000058e3
	beq      .loc_02249578            ; 02249520 1400000a
	add      r0, sb, sl               ; 02249524 0a0089e0
	ldrb     r1, [r0, #0x4e2]         ; 02249528 e214d0e5
	mla      r0, r1, fp, r7           ; 0224952C 917b20e0
	bl       Sub_0223E8BC             ; 02249530 e1d4ffeb
	mov      r3, r0                   ; 02249534 0030a0e1
	str      r8, [sp]                 ; 02249538 00808de5
	add      r1, sb, sl, lsl #3       ; 0224953C 8a1189e0
	ldr      r1, [r1, #0x300]         ; 02249540 001391e5
	mov      r0, r6                   ; 02249544 0600a0e1
	str      r1, [sp, #4]             ; 02249548 04108de5
	mov      r1, #0x67                ; 0224954C 6710a0e3
	mov      r2, #3                   ; 02249550 0320a0e3
	bl       Sub_020CA7AC             ; 02249554 9404faeb
	stm      sp, {r5, r6}             ; 02249558 60008de8
	ldr      r0, [r4]                 ; 0224955C 000094e5
	ldr      r1, [pc, #0x2e4]         ; 02249560 e4129fe5
	add      r0, r0, #0x268           ; 02249564 9a0f80e2
	add      r0, r0, sl, lsl #2       ; 02249568 0a0180e0
	mov      r2, r5                   ; 0224956C 0520a0e1
	mov      r3, r5                   ; 02249570 0530a0e1
	bl       Sub_020CA7D4             ; 02249574 9604faeb
.loc_02249578:
	add      sl, sl, #1               ; 02249578 01a08ae2
	cmp      sl, #0x1a                ; 0224957C 1a005ae3
	blt      Sub_02249510             ; 02249580 e2ffffba
	ldr      r6, [pc, #0x2a8]         ; 02249584 a8629fe5
	mov      sl, #0x1d                ; 02249588 1da0a0e3
	ldr      r1, [r6]                 ; 0224958C 001096e5
	mov      r0, sl                   ; 02249590 0a00a0e1
	add      r2, r1, #0x268           ; 02249594 9a2f81e2
	mov      r1, #0x21                ; 02249598 2110a0e3
	add      r8, sp, #0x6c            ; 0224959C 6c808de2
	ldr      sb, [pc, #0x288]         ; 022495A0 88929fe5
	mov      fp, #3                   ; 022495A4 03b0a0e3
	mov      r4, #0x114               ; 022495A8 454fa0e3
	bl       Sub_020CA888             ; 022495AC b504faeb
	ldr      r5, [pc, #0x298]         ; 022495B0 98529fe5
	mov      r7, #0x67                ; 022495B4 6770a0e3


Sub_022495B8::
; Uses multiply instructions
; arm at 0x022495B8, 0xA4 bytes
; calls: Sub_022495B8
; called from 1 known site(s)
	.arm
	ldr      r2, [r6]                 ; 022495B8 002096e5
	add      r1, r2, sl, lsl #3       ; 022495BC 8a1182e0
	ldr      r0, [r1, #0x2fc]         ; 022495C0 fc0291e5
	cmp      r0, #0                   ; 022495C4 000050e3
	addne    r2, r2, sl               ; 022495C8 0a208210
	ldrbne   r3, [r2, #0x4da]         ; 022495CC da34d215
	mlane    r2, r3, r4, sb           ; 022495D0 93942210
	ldrhne   r2, [r2, #0x2a]          ; 022495D4 ba22d211
	cmpne    r2, r5                   ; 022495D8 05005211
	beq      .loc_02249634            ; 022495DC 1400000a
	str      r0, [sp]                 ; 022495E0 00008de5
	ldr      r3, [r1, #0x300]         ; 022495E4 003391e5
	mov      r0, r8                   ; 022495E8 0800a0e1
	str      r3, [sp, #4]             ; 022495EC 04308de5
	mov      r1, r7                   ; 022495F0 0710a0e1
	mov      r2, fp                   ; 022495F4 0b20a0e1
	mov      r3, #0                   ; 022495F8 0030a0e3
	bl       Sub_020CA7AC             ; 022495FC 6a04faeb
	mov      r2, #0                   ; 02249600 0020a0e3
	ldr      r1, [r6]                 ; 02249604 001096e5
	mov      r0, r2                   ; 02249608 0200a0e1
	stm      sp, {r0, r8}             ; 0224960C 01018de8
	add      r0, r1, #0x268           ; 02249610 9a0f81e2
	add      r1, r1, sl               ; 02249614 0a1081e0
	ldrb     r1, [r1, #0x4da]         ; 02249618 da14d1e5
	sub      r3, sl, #0x14            ; 0224961C 14304ae2
	add      r0, r0, sl, lsl #2       ; 02249620 0a0180e0
	mla      ip, r1, r4, sb           ; 02249624 91942ce0
	ldrh     r1, [ip, #0x2a]          ; 02249628 ba12dce1
	and      r3, r3, #0xff            ; 0224962C ff3003e2
	bl       Sub_020CA7D4             ; 02249630 6704faeb
.loc_02249634:
	add      sl, sl, #1               ; 02249634 01a08ae2
	cmp      sl, #0x22                ; 02249638 22005ae3
	blt      Sub_022495B8             ; 0224963C ddffffba
	mov      r8, #0                   ; 02249640 0080a0e3
	ldr      r4, [pc, #0x1e4]         ; 02249644 e4419fe5
	ldr      r7, [pc, #0x1e4]         ; 02249648 e4719fe5
	mov      sl, #0x64                ; 0224964C 64a0a0e3
	mov      sb, #3                   ; 02249650 0390a0e3
	mov      r6, #0x114               ; 02249654 456fa0e3
	mov      r5, r8                   ; 02249658 0850a0e1


Sub_0224965C::
; Uses multiply instructions
; arm at 0x0224965C, 0xC4 bytes
; calls: Sub_0223F0E0, Sub_0224965C
; called from 1 known site(s)
	.arm
	ldr      r1, [r7]                 ; 0224965C 001097e5
	add      r0, r1, r5, lsl #3       ; 02249660 850181e0
	ldr      r0, [r0, #0x364]         ; 02249664 640390e5
	cmp      r0, #0                   ; 02249668 000050e3
	beq      .loc_022496F4            ; 0224966C 2000000a
	add      r1, r1, r5               ; 02249670 051081e0
	ldrb     r3, [r1, #0x4f7]         ; 02249674 f734d1e5
	mov      r2, #4                   ; 02249678 0420a0e3
	ldr      fp, [r7]                 ; 0224967C 00b097e5
	mla      r1, r3, r6, r4           ; 02249680 934621e0
	ldrsb    r1, [r1, #0x6f]          ; 02249684 df16d1e1
	add      r3, r0, #0x10            ; 02249688 103080e2
	mov      r0, r8                   ; 0224968C 0800a0e1
	cmp      r1, #2                   ; 02249690 020051e3
	moveq    r2, #0xa                 ; 02249694 0a20a003
	cmp      r1, #3                   ; 02249698 030051e3
	moveq    r2, #0x10                ; 0224969C 1020a003
	cmp      r1, #4                   ; 022496A0 040051e3
	moveq    r2, #0x16                ; 022496A4 1620a003
	cmp      r1, #5                   ; 022496A8 050051e3
	add      r1, fp, r5               ; 022496AC 05108be0
	add      fp, fp, r5, lsl #3       ; 022496B0 85b18be0
	ldrb     r1, [r1, #0x4f7]         ; 022496B4 f714d1e5
	ldr      ip, [fp, #0x368]         ; 022496B8 68c39be5
	moveq    r2, #0x1c                ; 022496BC 1c20a003
	mla      fp, r1, r6, r4           ; 022496C0 91462be0
	sub      r1, ip, #0x10            ; 022496C4 10104ce2
	stm      sp, {r1, sl}             ; 022496C8 02048de8
	str      sb, [sp, #8]             ; 022496CC 08908de5
	ldr      ip, [fp, #0x34]          ; 022496D0 34c09be5
	mov      r1, r8                   ; 022496D4 0810a0e1
	str      ip, [sp, #0xc]           ; 022496D8 0cc08de5
	ldr      fp, [fp, #0x38]          ; 022496DC 38b09be5
	str      fp, [sp, #0x10]          ; 022496E0 10b08de5
	bl       Sub_0223F0E0             ; 022496E4 7dd6ffeb
	ldr      r1, [r7]                 ; 022496E8 001097e5
	add      r1, r1, r5, lsl #2       ; 022496EC 051181e0
	str      r0, [r1, #0x43c]         ; 022496F0 3c0481e5
.loc_022496F4:
	add      r5, r5, #1               ; 022496F4 015085e2
	cmp      r5, #5                   ; 022496F8 050055e3
	blt      Sub_0224965C             ; 022496FC d6ffffba
	mov      r7, #0                   ; 02249700 0070a0e3
	ldr      r6, [pc, #0x124]         ; 02249704 24619fe5
	ldr      r5, [pc, #0x124]         ; 02249708 24519fe5
	; ptr 0x0225F42C
	ldr      fp, [pc, #0x14c]         ; 0224970C 4cb19fe5
	mov      sb, #0x64                ; 02249710 6490a0e3
	mov      r8, #3                   ; 02249714 0380a0e3
	mov      r4, #0x114               ; 02249718 454fa0e3
	mov      sl, r7                   ; 0224971C 07a0a0e1


Sub_02249720::
; Uses multiply instructions
; arm at 0x02249720, 0x94 bytes
; calls: Sub_0223F138, Sub_02249720, Sub_0224C8E8
; called from 1 known site(s)
	.arm
	ldr      r0, [r5]                 ; 02249720 000095e5
	add      r1, r0, sl, lsl #3       ; 02249724 8a1180e0
	ldr      r0, [r1, #0x364]         ; 02249728 640391e5
	cmp      r0, #0                   ; 0224972C 000050e3
	beq      .loc_02249790            ; 02249730 1600000a
	add      r0, r0, #8               ; 02249734 080080e2
	str      r0, [sp]                 ; 02249738 00008de5
	ldr      r1, [r1, #0x368]         ; 0224973C 681391e5
	mov      r0, r7                   ; 02249740 0700a0e1
	sub      r1, r1, #0x10            ; 02249744 101041e2
	stmib    sp, {r1, sb}             ; 02249748 02028de9
	mov      r1, #1                   ; 0224974C 0110a0e3
	mov      r2, r1                   ; 02249750 0120a0e1
	mov      r3, r8                   ; 02249754 0830a0e1
	str      r8, [sp, #0xc]           ; 02249758 0c808de5
	bl       Sub_0223F138             ; 0224975C 75d6ffeb
	ldr      r2, [r5]                 ; 02249760 002095e5
	mov      r1, fp                   ; 02249764 0b10a0e1
	add      r2, r2, sl, lsl #2       ; 02249768 0a2182e0
	str      r0, [r2, #0x254]         ; 0224976C 540282e5
	ldr      r2, [r5]                 ; 02249770 002095e5
	add      r0, r2, sl, lsl #2       ; 02249774 0a0182e0
	add      r2, r2, sl               ; 02249778 0a2082e0
	ldrb     r3, [r2, #0x4f7]         ; 0224977C f734d2e5
	ldr      r0, [r0, #0x254]         ; 02249780 540290e5
	mla      r2, r3, r4, r6           ; 02249784 936422e0
	ldrb     r2, [r2, #0x70]          ; 02249788 7020d2e5
	bl       Sub_0208D8E0             ; 0224978C 5310f9eb
.loc_02249790:
	add      sl, sl, #1               ; 02249790 01a08ae2
	cmp      sl, #5                   ; 02249794 05005ae3
	ldr      r0, [pc, #0x94]          ; 02249798 94009fe5
	blt      Sub_02249720             ; 0224979C dfffffba
	ldr      r1, [r0]                 ; 022497A0 001090e5
	ldr      r0, [r1, #0x504]         ; 022497A4 040591e5
	orr      r0, r0, #2               ; 022497A8 020080e3
	b        .loc_02249134            ; 022497AC 60feffea
.loc_022497B0:
	bl       Sub_0224C8E8             ; 022497B0 4c0c00eb


Sub_022497B4::
; General logic (not yet identified)
; arm at 0x022497B4, 0x40 bytes
; calls: Sub_022497B4
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 022497B4 000094e5
	add      r1, r0, r5, lsl #3       ; 022497B8 851180e0
	ldr      r0, [r1, #0x300]         ; 022497BC 000391e5
	add      r0, r0, #8               ; 022497C0 080080e2
	str      r0, [r1, #0x300]         ; 022497C4 000381e5
	ldr      r1, [r4]                 ; 022497C8 001094e5
	add      r0, r1, r5, lsl #3       ; 022497CC 850181e0
	add      r3, r1, #0x268           ; 022497D0 9a3f81e2
	ldr      r1, [r0, #0x2fc]         ; 022497D4 fc1290e5
	ldr      r2, [r0, #0x300]         ; 022497D8 002390e5
	add      r0, r3, r5, lsl #2       ; 022497DC 050183e0
	bl       Sub_020CA8EC             ; 022497E0 4104faeb
	add      r5, r5, #1               ; 022497E4 015085e2
	cmp      r5, #0xa                 ; 022497E8 0a0055e3
	blt      Sub_022497B4             ; 022497EC f0ffffba
	mov      r5, #0                   ; 022497F0 0050a0e3


Sub_022497F4::
; General logic (not yet identified)
; arm at 0x022497F4, 0x84 bytes
; calls: Sub_022482F8, Sub_022497F4
; called from 1 known site(s)
	.arm
	lsl      r0, r5, #0x10            ; 022497F4 0508a0e1
	mov      r1, sb                   ; 022497F8 0910a0e1
	mov      r2, r6                   ; 022497FC 0620a0e1
	mov      r3, r7                   ; 02249800 0730a0e1
	asr      r0, r0, #0x10            ; 02249804 4008a0e1
	bl       Sub_022482F8             ; 02249808 bafaffeb
	add      r5, r5, #1               ; 0224980C 015085e2
	cmp      r5, #5                   ; 02249810 050055e3
	blt      Sub_022497F4             ; 02249814 f6ffffba
	ldr      r1, [r4]                 ; 02249818 001094e5
	ldr      r0, [r1, #0x328]         ; 0224981C 280391e5
	cmp      r0, #0x30                ; 02249820 300050e3
	movge    r0, #0x258               ; 02249824 960fa0a3
	strge    r0, [r1, #0x4fc]         ; 02249828 fc0481a5
	b        Sub_0224A754             ; 0224982C c80300ea
	.word    0x0225FB7C          ; 02249830
	.word    0x0225F900          ; 02249834
	.word    0x0225F168          ; 02249838
	.word    0x0000012D          ; 0224983C
	.word    0x0000044C          ; 02249840
	.word    0x00000696          ; 02249844
	.word    0x000006C8          ; 02249848
	.word    0x000006C7          ; 0224984C
	.word    0x0000FFFF          ; 02249850
	.word    0x0000070F          ; 02249854
	.word    0x0225F428          ; 02249858
	.word    0x000006CA          ; 0224985C
	.word    0x0225F42C          ; 02249860
.loc_02249864:
	ldr      r0, [r1, #0x504]         ; 02249864 040591e5
	tst      r0, #2                   ; 02249868 020010e3
	addeq    sp, sp, #0x90            ; 0224986C 90d08d02
	streq    sb, [r1, #0x4fc]         ; 02249870 fc948105
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02249874 f88fbd08


Sub_02249878::
; General logic (not yet identified)
; arm at 0x02249878, 0x48 bytes
; calls: Sub_02249878
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 02249878 000094e5
	add      r1, r0, r5, lsl #3       ; 0224987C 851180e0
	ldr      r0, [r1, #0x300]         ; 02249880 000391e5
	sub      r0, r0, #8               ; 02249884 080040e2
	str      r0, [r1, #0x300]         ; 02249888 000381e5
	ldr      r1, [r4]                 ; 0224988C 001094e5
	add      r0, r1, r5, lsl #3       ; 02249890 850181e0
	add      r3, r1, #0x268           ; 02249894 9a3f81e2
	ldr      r1, [r0, #0x2fc]         ; 02249898 fc1290e5
	ldr      r2, [r0, #0x300]         ; 0224989C 002390e5
	add      r0, r3, r5, lsl #2       ; 022498A0 050183e0
	bl       Sub_020CA8EC             ; 022498A4 1004faeb
	add      r5, r5, #1               ; 022498A8 015085e2
	cmp      r5, #0xa                 ; 022498AC 0a0055e3
	blt      Sub_02249878             ; 022498B0 f0ffffba
	mov      r8, #0                   ; 022498B4 0080a0e3
	mov      r5, r8                   ; 022498B8 0850a0e1
	mvn      r6, #7                   ; 022498BC 0760e0e3


Sub_022498C0::
; General logic (not yet identified)
; arm at 0x022498C0, 0x8C bytes
; calls: Sub_022482F8, Sub_022498C0
; called from 1 known site(s)
	.arm
	lsl      r0, r8, #0x10            ; 022498C0 0808a0e1
	mov      r1, r5                   ; 022498C4 0510a0e1
	mov      r2, r6                   ; 022498C8 0620a0e1
	mov      r3, r7                   ; 022498CC 0730a0e1
	asr      r0, r0, #0x10            ; 022498D0 4008a0e1
	bl       Sub_022482F8             ; 022498D4 87faffeb
	add      r8, r8, #1               ; 022498D8 018088e2
	cmp      r8, #5                   ; 022498DC 050058e3
	blt      Sub_022498C0             ; 022498E0 f6ffffba
	ldr      r1, [r4]                 ; 022498E4 001094e5
	ldr      r0, [r1, #0x328]         ; 022498E8 280391e5
	cmn      r0, #0x10                ; 022498EC 100070e3
	bgt      Sub_0224A754             ; 022498F0 970300ca
	str      r5, [r1, #0x4fc]         ; 022498F4 fc5481e5
	ldr      r1, [r4]                 ; 022498F8 001094e5
	mov      r0, #5                   ; 022498FC 0500a0e3
	add      r2, r1, #0x268           ; 02249900 9a2f81e2
	mov      r1, #9                   ; 02249904 0910a0e3
	bl       Sub_020CA888             ; 02249908 de03faeb
	ldr      r1, [r4]                 ; 0224990C 001094e5
	mov      r0, #0xd                 ; 02249910 0d00a0e3
	add      r2, r1, #0x268           ; 02249914 9a2f81e2
	mov      r1, #0x11                ; 02249918 1110a0e3
	bl       Sub_020CA888             ; 0224991C d903faeb
	ldr      r1, [r4]                 ; 02249920 001094e5
	mov      r0, #0x15                ; 02249924 1500a0e3
	add      r2, r1, #0x268           ; 02249928 9a2f81e2
	mov      r1, #0x19                ; 0224992C 1910a0e3
	bl       Sub_020CA888             ; 02249930 d403faeb
	ldr      r1, [r4]                 ; 02249934 001094e5
	mov      r0, #0x1d                ; 02249938 1d00a0e3
	add      r2, r1, #0x268           ; 0224993C 9a2f81e2
	mov      r1, #0x21                ; 02249940 2110a0e3
	bl       Sub_020CA888             ; 02249944 cf03faeb
	mov      r0, #0                   ; 02249948 0000a0e3


Sub_0224994C::
; General logic (not yet identified)
; arm at 0x0224994C, 0x30 bytes
; calls: Sub_0224994C
; called from 1 known site(s)
	.arm
	ldr      r1, [r4]                 ; 0224994C 001094e5
	add      r1, r1, r5, lsl #3       ; 02249950 851181e0
	str      r0, [r1, #0x328]         ; 02249954 280381e5
	ldr      r1, [r4]                 ; 02249958 001094e5
	add      r2, r1, r5, lsl #3       ; 0224995C 852181e0
	ldr      r1, [r2, #0x328]         ; 02249960 281392e5
	add      r5, r5, #1               ; 02249964 015085e2
	str      r1, [r2, #0x324]         ; 02249968 241382e5
	cmp      r5, #5                   ; 0224996C 050055e3
	blt      Sub_0224994C             ; 02249970 f5ffffba
	ldr      r1, [pc, #-0x148]        ; 02249974 48111fe5
	mov      r4, #0                   ; 02249978 0040a0e3


Sub_0224997C::
; General logic (not yet identified)
; arm at 0x0224997C, 0x64 bytes
; calls: Sub_0224997C
; called from 1 known site(s)
	.arm
	ldr      r2, [r1]                 ; 0224997C 002091e5
	add      r2, r2, r0, lsl #3       ; 02249980 802182e0
	str      r4, [r2, #0x368]         ; 02249984 684382e5
	ldr      r2, [r1]                 ; 02249988 002091e5
	add      r3, r2, r0, lsl #3       ; 0224998C 803182e0
	ldr      r2, [r3, #0x368]         ; 02249990 682393e5
	str      r2, [r3, #0x364]         ; 02249994 642383e5
	ldr      r2, [r1]                 ; 02249998 002091e5
	add      r2, r2, r0, lsl #3       ; 0224999C 802182e0
	str      r4, [r2, #0x3a8]         ; 022499A0 a84382e5
	ldr      r2, [r1]                 ; 022499A4 002091e5
	add      r3, r2, r0, lsl #3       ; 022499A8 803182e0
	ldr      r2, [r3, #0x3a8]         ; 022499AC a82393e5
	str      r2, [r3, #0x3a4]         ; 022499B0 a42383e5
	ldr      r2, [r1]                 ; 022499B4 002091e5
	add      r2, r2, r0, lsl #3       ; 022499B8 802182e0
	str      r4, [r2, #0x3e8]         ; 022499BC e84382e5
	ldr      r2, [r1]                 ; 022499C0 002091e5
	add      r3, r2, r0, lsl #3       ; 022499C4 803182e0
	ldr      r2, [r3, #0x3e8]         ; 022499C8 e82393e5
	add      r0, r0, #1               ; 022499CC 010080e2
	str      r2, [r3, #0x3e4]         ; 022499D0 e42383e5
	cmp      r0, #3                   ; 022499D4 030050e3
	blt      Sub_0224997C             ; 022499D8 e7ffffba
	ldr      r5, [pc, #-0x1b0]        ; 022499DC b0511fe5


Sub_022499E0::
; General logic (not yet identified)
; arm at 0x022499E0, 0x28 bytes
; calls: Sub_022499E0
; called from 1 known site(s)
	.arm
	ldr      r0, [r5]                 ; 022499E0 000095e5
	add      r1, r4, #6               ; 022499E4 061084e2
	add      r0, r0, #0x24            ; 022499E8 240080e2
	add      r0, r0, #0x400           ; 022499EC 010b80e2
	add      r0, r0, r1, lsl #2       ; 022499F0 010180e0
	bl       Sub_020CA9B0             ; 022499F4 ed03faeb
	add      r4, r4, #1               ; 022499F8 014084e2
	cmp      r4, #5                   ; 022499FC 050054e3
	blt      Sub_022499E0             ; 02249A00 f6ffffba
	mov      r4, #3                   ; 02249A04 0340a0e3


Sub_02249A08::
; General logic (not yet identified)
; arm at 0x02249A08, 0x34 bytes
; calls: Sub_02249A08, Sub_0224C8E8
; called from 1 known site(s)
	.arm
	ldr      r0, [r5]                 ; 02249A08 000095e5
	add      r0, r0, #0x248           ; 02249A0C 920f80e2
	add      r0, r0, r4, lsl #2       ; 02249A10 040180e0
	bl       Sub_020CA9D4             ; 02249A14 ee03faeb
	add      r4, r4, #1               ; 02249A18 014084e2
	cmp      r4, #8                   ; 02249A1C 080054e3
	blt      Sub_02249A08             ; 02249A20 f8ffffba
	ldr      r1, [r5]                 ; 02249A24 001095e5
	ldr      r0, [r1, #0x504]         ; 02249A28 040591e5
	bic      r0, r0, #2               ; 02249A2C 0200c0e3
	b        .loc_02249134            ; 02249A30 bffdffea
.loc_02249A34:
	bl       Sub_0224C8E8             ; 02249A34 ab0b00eb
	mov      r5, #0                   ; 02249A38 0050a0e3


Sub_02249A3C::
; General logic (not yet identified)
; arm at 0x02249A3C, 0x2C bytes
; calls: Sub_02249A68, Sub_022482F8
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 02249A3C 000094e5
	add      r0, r0, r5, lsl #2       ; 02249A40 050180e0
	ldr      r0, [r0, #0x460]         ; 02249A44 600490e5
	cmp      r0, #0                   ; 02249A48 000050e3
	blt      Sub_02249A68             ; 02249A4C 050000ba
	lsl      r0, r5, #0x10            ; 02249A50 0508a0e1
	mov      r1, sb                   ; 02249A54 0910a0e1
	mov      r2, sb                   ; 02249A58 0920a0e1
	mov      r3, sb                   ; 02249A5C 0930a0e1
	asr      r0, r0, #0x10            ; 02249A60 4008a0e1
	bl       Sub_022482F8             ; 02249A64 23faffeb


Sub_02249A68::
; General logic (not yet identified)
; arm at 0x02249A68, 0x10 bytes
; calls: Sub_02249A3C
; called from 1 known site(s)
	.arm
	add      r5, r5, #1               ; 02249A68 015085e2
	cmp      r5, #3                   ; 02249A6C 030055e3
	blt      Sub_02249A3C             ; 02249A70 f1ffffba
	mov      r5, #0                   ; 02249A74 0050a0e3


Sub_02249A78::
; General logic (not yet identified)
; arm at 0x02249A78, 0x2C bytes
; calls: Sub_02249AA4, Sub_022482F8
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 02249A78 000094e5
	add      r0, r0, r5, lsl #2       ; 02249A7C 050180e0
	ldr      r0, [r0, #0x46c]         ; 02249A80 6c0490e5
	cmp      r0, #0                   ; 02249A84 000050e3
	blt      Sub_02249AA4             ; 02249A88 050000ba
	lsl      r0, r5, #0x10            ; 02249A8C 0508a0e1
	mov      r1, sb                   ; 02249A90 0910a0e1
	mov      r2, sb                   ; 02249A94 0920a0e1
	mov      r3, r7                   ; 02249A98 0730a0e1
	asr      r0, r0, #0x10            ; 02249A9C 4008a0e1
	bl       Sub_022482F8             ; 02249AA0 14faffeb


Sub_02249AA4::
; Uses multiply instructions
; arm at 0x02249AA4, 0x30 bytes
; calls: Sub_02249A78, BattleFindUnitIndex
; called from 1 known site(s)
	.arm
	add      r5, r5, #1               ; 02249AA4 015085e2
	cmp      r5, #5                   ; 02249AA8 050055e3
	blt      Sub_02249A78             ; 02249AAC f1ffffba
	b        Sub_0224A754             ; 02249AB0 270300ea
.loc_02249AB4:
	add      r0, r1, #0x500           ; 02249AB4 050c81e2
	ldrsh    r0, [r0, #0x34]          ; 02249AB8 f403d0e1
	mov      r6, #0                   ; 02249ABC 0060a0e3
	mov      r1, r6                   ; 02249AC0 0610a0e1
	and      r0, r0, #0xff            ; 02249AC4 ff0000e2
	bl       BattleFindUnitIndex      ; 02249AC8 e31a00eb
	mov      r8, r0                   ; 02249ACC 0080a0e1
	smlabb   sb, r8, sl, r5           ; 02249AD0 885a09e1


Sub_02249AD4::
; General logic (not yet identified)
; arm at 0x02249AD4, 0x10C bytes
; calls: Sub_022482F8, Sub_02249C2C
; called from 1 known site(s)
	.arm
	ldr      r1, [r4]                 ; 02249AD4 001094e5
	add      r0, r1, r6               ; 02249AD8 060081e0
	ldrb     r0, [r0, #0x4f4]         ; 02249ADC f404d0e5
	cmp      r8, r0                   ; 02249AE0 000058e1
	bne      Sub_02249C2C             ; 02249AE4 5000001a
	add      r0, r1, #0x500           ; 02249AE8 050c81e2
	strh     r6, [r0, #0x38]          ; 02249AEC b863c0e1
	ldr      r0, [r4]                 ; 02249AF0 000094e5
	mov      r7, #0                   ; 02249AF4 0070a0e3
	add      r0, r0, #0x500           ; 02249AF8 050c80e2
	ldrsh    r0, [r0, #0x38]          ; 02249AFC f803d0e1
	mov      r1, r7                   ; 02249B00 0710a0e1
	mov      r3, r7                   ; 02249B04 0730a0e1
	mov      r2, #8                   ; 02249B08 0820a0e3
	bl       Sub_022482F8             ; 02249B0C f9f9ffeb
	ldr      r1, [r4]                 ; 02249B10 001094e5
	add      r0, r1, #0x500           ; 02249B14 050c81e2
	ldrsh    r2, [r0, #0x38]          ; 02249B18 f823d0e1
	add      r0, r1, r2, lsl #3       ; 02249B1C 820181e0
	ldr      r0, [r0, #0x350]         ; 02249B20 500390e5
	cmp      r0, #0x100               ; 02249B24 010c50e3
	blt      Sub_02249C2C             ; 02249B28 3f0000ba
	add      r1, r1, #0x268           ; 02249B2C 9a1f81e2
	add      r0, r2, #0xa             ; 02249B30 0a0082e2
	add      r0, r1, r0, lsl #2       ; 02249B34 000181e0
	ldr      r5, [pc, #-0x310]        ; 02249B38 10531fe5
	bl       Sub_020CA8C8             ; 02249B3C 6103faeb
	ldr      r1, [r4]                 ; 02249B40 001094e5
	add      r0, r1, #0x500           ; 02249B44 050c81e2
	ldrsh    r0, [r0, #0x38]          ; 02249B48 f803d0e1
	add      r1, r1, #0x268           ; 02249B4C 9a1f81e2
	add      r0, r0, #0x12            ; 02249B50 120080e2
	add      r0, r1, r0, lsl #2       ; 02249B54 000181e0
	bl       Sub_020CA8C8             ; 02249B58 5a03faeb
	ldr      r1, [r4]                 ; 02249B5C 001094e5
	add      r0, r1, #0x500           ; 02249B60 050c81e2
	ldrsh    r0, [r0, #0x38]          ; 02249B64 f803d0e1
	add      r1, r1, #0x268           ; 02249B68 9a1f81e2
	add      r0, r0, #0x1a            ; 02249B6C 1a0080e2
	add      r0, r1, r0, lsl #2       ; 02249B70 000181e0
	bl       Sub_020CA8C8             ; 02249B74 5303faeb
	ldr      r0, [r4]                 ; 02249B78 000094e5
	add      r1, r0, #0x500           ; 02249B7C 051c80e2
	add      r0, r0, #0x24            ; 02249B80 240080e2
	add      r2, r0, #0x400           ; 02249B84 012b80e2
	ldrsh    r0, [r1, #0x38]          ; 02249B88 f803d1e1
	add      r0, r2, r0, lsl #3       ; 02249B8C 800182e0
	bl       Sub_020CA9B0             ; 02249B90 8603faeb
	ldr      r2, [r4]                 ; 02249B94 002094e5
	add      r0, r2, #0x24            ; 02249B98 240082e2
	add      r1, r0, #0x400           ; 02249B9C 011b80e2
	add      r0, r2, #0x500           ; 02249BA0 050c82e2
	ldrsh    r0, [r0, #0x38]          ; 02249BA4 f803d0e1
	lsl      r0, r0, #1               ; 02249BA8 8000a0e1
	add      r0, r0, #1               ; 02249BAC 010080e2
	add      r0, r1, r0, lsl #2       ; 02249BB0 000181e0
	bl       Sub_020CA9B0             ; 02249BB4 7d03faeb
	ldr      r0, [r4]                 ; 02249BB8 000094e5
	add      r1, r0, #0x248           ; 02249BBC 921f80e2
	add      r0, r0, #0x500           ; 02249BC0 050c80e2
	ldrsh    r0, [r0, #0x38]          ; 02249BC4 f803d0e1
	add      r0, r1, r0, lsl #2       ; 02249BC8 000181e0
	bl       Sub_020CA9D4             ; 02249BCC 8003faeb
	ldr      r0, [r4]                 ; 02249BD0 000094e5
	mov      r1, #0x1f4               ; 02249BD4 7d1fa0e3
	str      r1, [r0, #0x4fc]         ; 02249BD8 fc1480e5
	ldr      r1, [pc, #0xf68]         ; 02249BDC 681f9fe5


Sub_02249BE0::
; Uses multiply instructions
; arm at 0x02249BE0, 0x4C bytes
; calls: Sub_02249BE0
; called from 1 known site(s)
	.arm
	mla      r0, r7, sl, r5           ; 02249BE0 975a20e0
	ldr      r3, [r4]                 ; 02249BE4 003094e5
	ldrsb    r2, [r0, #0x6e]          ; 02249BE8 de26d0e1
	add      r0, r3, #0x500           ; 02249BEC 050c83e2
	ldrsh    r0, [r0, #0x36]          ; 02249BF0 f603d0e1
	cmp      r0, r2                   ; 02249BF4 020050e1
	add      r0, r7, #1               ; 02249BF8 010087e2
	lsl      r0, r0, #0x18            ; 02249BFC 000ca0e1
	asr      r7, r0, #0x18            ; 02249C00 407ca0e1
	streq    r1, [r3, #0x4fc]         ; 02249C04 fc148305
	cmp      r7, #6                   ; 02249C08 060057e3
	ldr      r0, [pc, #-0x3e0]        ; 02249C0C e0031fe5
	blt      Sub_02249BE0             ; 02249C10 f2ffffba
	ldr      r1, [r0]                 ; 02249C14 001090e5
	ldr      r0, [r1, #0x4fc]         ; 02249C18 fc0491e5
	cmp      r0, #0x1f4               ; 02249C1C 7d0f50e3
	addeq    r0, r1, #0x500           ; 02249C20 050c8102
	ldrsheq  r0, [r0, #0x36]          ; 02249C24 f603d001
	strbeq   r0, [sb, #0x6e]          ; 02249C28 6e00c905


Sub_02249C2C::
; General logic (not yet identified)
; arm at 0x02249C2C, 0x34 bytes
; calls: Sub_02249AD4, BattleFindUnitIndex
; called from 1 known site(s)
	.arm
	add      r6, r6, #1               ; 02249C2C 016086e2
	cmp      r6, #3                   ; 02249C30 030056e3
	blt      Sub_02249AD4             ; 02249C34 a6ffffba
	b        Sub_0224A754             ; 02249C38 c50200ea
.loc_02249C3C:
	add      r0, r1, #0x500           ; 02249C3C 050c81e2
	ldrsh    r0, [r0, #0x34]          ; 02249C40 f403d0e1
	mov      r6, #0                   ; 02249C44 0060a0e3
	mov      r1, r6                   ; 02249C48 0610a0e1
	and      r0, r0, #0xff            ; 02249C4C ff0000e2
	bl       BattleFindUnitIndex      ; 02249C50 811a00eb
	ldr      r1, [r4]                 ; 02249C54 001094e5
	add      r1, r1, #0x500           ; 02249C58 051c81e2
	ldrsh    r2, [r1, #0x36]          ; 02249C5C f623d1e1


Sub_02249C60::
; Uses multiply instructions
; arm at 0x02249C60, 0x3F8 bytes
; calls: Sub_0223E8BC, Sub_0223F0E0, Sub_0223F138, Sub_02249C60, Sub_0224CB5C, Sub_0224C8E8, Sub_022482F8
; called from 1 known site(s)
	.arm
	mul      r8, r6, sl               ; 02249C60 960a08e0
	add      r1, r5, r8               ; 02249C64 081085e0
	ldrsb    r1, [r1, #0x6e]          ; 02249C68 de16d1e1
	cmp      r2, r1                   ; 02249C6C 010052e1
	bne      .loc_02249FB8            ; 02249C70 d000001a
	ldr      r3, [r4]                 ; 02249C74 003094e5
	smulbb   r2, r0, sl               ; 02249C78 800a62e1
	add      r1, r3, #0x500           ; 02249C7C 051c83e2
	ldrsh    r1, [r1, #0x38]          ; 02249C80 f813d1e1
	add      r0, r3, r1               ; 02249C84 010083e0
	strb     r6, [r0, #0x4f4]         ; 02249C88 f464c0e5
	ldr      r0, [r4]                 ; 02249C8C 000094e5
	ldr      r3, [pc, #0xeb8]         ; 02249C90 b83e9fe5
	add      r1, r0, #0x500           ; 02249C94 051c80e2
	ldrsh    r6, [r1, #0x36]          ; 02249C98 f663d1e1
	strb     r6, [r3, r2]             ; 02249C9C 0260c3e7
	ldrsh    r2, [r1, #0x34]          ; 02249CA0 f423d1e1
	strb     r2, [r3, r8]             ; 02249CA4 0820c3e7
	ldrsh    r1, [r1, #0x38]          ; 02249CA8 f813d1e1
	add      r2, r1, #0xa             ; 02249CAC 0a2081e2
	add      r1, r0, r2, lsl #2       ; 02249CB0 021180e0
	ldr      r1, [r1, #0x268]         ; 02249CB4 681291e5
	cmn      r1, #1                   ; 02249CB8 010071e3
	bne      .loc_02249F8C            ; 02249CBC b200001a
	add      r1, r0, r2, lsl #3       ; 02249CC0 821180e0
	ldr      r0, [r1, #0x2fc]         ; 02249CC4 fc0291e5
	add      fp, sp, #0x6c            ; 02249CC8 6cb08de2
	str      r0, [sp]                 ; 02249CCC 00008de5
	ldr      r7, [r1, #0x300]         ; 02249CD0 007391e5
	mov      r6, #0x68                ; 02249CD4 6860a0e3
	mov      r0, fp                   ; 02249CD8 0b00a0e1
	mov      r1, r6                   ; 02249CDC 0610a0e1
	mov      r2, #3                   ; 02249CE0 0320a0e3
	mov      r3, sb                   ; 02249CE4 0930a0e1
	str      r7, [sp, #4]             ; 02249CE8 04708de5
	bl       Sub_020CA7AC             ; 02249CEC ae02faeb
	ldr      r0, [r4]                 ; 02249CF0 000094e5
	add      r1, r6, #0x660           ; 02249CF4 661e86e2
	add      r6, r0, #0x268           ; 02249CF8 9a6f80e2
	stm      sp, {sb, fp}             ; 02249CFC 000a8de8
	add      r0, r0, #0x500           ; 02249D00 050c80e2
	ldrsh    r0, [r0, #0x38]          ; 02249D04 f803d0e1
	mov      r2, sb                   ; 02249D08 0920a0e1
	mov      r3, #1                   ; 02249D0C 0130a0e3
	add      r0, r0, #0xa             ; 02249D10 0a0080e2
	add      r0, r6, r0, lsl #2       ; 02249D14 000186e0
	bl       Sub_020CA7D4             ; 02249D18 ad02faeb
	ldr      r7, [r4]                 ; 02249D1C 007094e5
	add      r0, r7, #0x500           ; 02249D20 050c87e2
	ldrsh    r0, [r0, #0x38]          ; 02249D24 f803d0e1
	add      r6, r0, #0x12            ; 02249D28 126080e2
	add      r0, r7, r0               ; 02249D2C 000087e0
	ldrb     r1, [r0, #0x4f4]         ; 02249D30 f414d0e5
	mla      r0, r1, sl, r5           ; 02249D34 915a20e0
	bl       Sub_0223E8BC             ; 02249D38 dfd2ffeb
	add      r2, r7, r6, lsl #3       ; 02249D3C 862187e0
	ldr      r1, [r2, #0x2fc]         ; 02249D40 fc1292e5
	mov      r3, r0                   ; 02249D44 0030a0e1
	str      r1, [sp]                 ; 02249D48 00108de5
	ldr      r1, [r2, #0x300]         ; 02249D4C 001392e5
	mov      r6, #0x67                ; 02249D50 6760a0e3
	str      r1, [sp, #4]             ; 02249D54 04108de5
	mov      r0, fp                   ; 02249D58 0b00a0e1
	mov      r1, r6                   ; 02249D5C 0610a0e1
	mov      r2, #3                   ; 02249D60 0320a0e3
	bl       Sub_020CA7AC             ; 02249D64 9002faeb
	ldr      r0, [r4]                 ; 02249D68 000094e5
	add      r1, r6, #0x660           ; 02249D6C 661e86e2
	add      r5, r0, #0x268           ; 02249D70 9a5f80e2
	stm      sp, {sb, fp}             ; 02249D74 000a8de8
	add      r0, r0, #0x500           ; 02249D78 050c80e2
	ldrsh    r0, [r0, #0x38]          ; 02249D7C f803d0e1
	mov      r2, sb                   ; 02249D80 0920a0e1
	mov      r3, sb                   ; 02249D84 0930a0e1
	add      r0, r0, #0x12            ; 02249D88 120080e2
	add      r0, r5, r0, lsl #2       ; 02249D8C 000185e0
	bl       Sub_020CA7D4             ; 02249D90 8f02faeb
	ldr      r5, [pc, #0xdb8]         ; 02249D94 b85d9fe5
	mov      r0, #1                   ; 02249D98 0100a0e3
	ldrh     r1, [r5, r8]             ; 02249D9C b81095e1
	rsb      r0, r0, #0x10000         ; 02249DA0 010860e2
	cmp      r1, r0                   ; 02249DA4 000051e1
	beq      .loc_02249E2C            ; 02249DA8 1f00000a
	ldr      r7, [r4]                 ; 02249DAC 007094e5
	mov      r0, fp                   ; 02249DB0 0b00a0e1
	add      r1, r7, #0x500           ; 02249DB4 051c87e2
	ldrsh    r3, [r1, #0x38]          ; 02249DB8 f833d1e1
	mov      r1, r6                   ; 02249DBC 0610a0e1
	mov      r2, #3                   ; 02249DC0 0320a0e3
	add      r3, r3, #0x1a            ; 02249DC4 1a3083e2
	add      r7, r7, r3, lsl #3       ; 02249DC8 837187e0
	ldr      r6, [r7, #0x2fc]         ; 02249DCC fc6297e5
	mov      r3, sb                   ; 02249DD0 0930a0e1
	str      r6, [sp]                 ; 02249DD4 00608de5
	ldr      r6, [r7, #0x300]         ; 02249DD8 006397e5
	str      r6, [sp, #4]             ; 02249DDC 04608de5
	bl       Sub_020CA7AC             ; 02249DE0 7102faeb
	ldr      r3, [r4]                 ; 02249DE4 003094e5
	mov      r2, sb                   ; 02249DE8 0920a0e1
	add      r0, r3, #0x500           ; 02249DEC 050c83e2
	ldrsh    r1, [r0, #0x38]          ; 02249DF0 f813d0e1
	add      r6, r3, #0x268           ; 02249DF4 9a6f83e2
	add      r0, r1, #0x1a            ; 02249DF8 1a0081e2
	add      r3, r1, #6               ; 02249DFC 063081e2
	stm      sp, {sb, fp}             ; 02249E00 000a8de8
	ldrh     r1, [r5, r8]             ; 02249E04 b81095e1
	add      r0, r6, r0, lsl #2       ; 02249E08 000186e0
	and      r3, r3, #0xff            ; 02249E0C ff3003e2
	bl       Sub_020CA7D4             ; 02249E10 6f02faeb
	ldr      r1, [r4]                 ; 02249E14 001094e5
	add      r0, r1, #0x500           ; 02249E18 050c81e2
	ldrsh    r0, [r0, #0x38]          ; 02249E1C f803d0e1
	add      r1, r1, r0               ; 02249E20 001081e0
	mov      r0, #1                   ; 02249E24 0100a0e3
	strb     r0, [r1, #0x526]         ; 02249E28 2605c1e5
.loc_02249E2C:
	ldr      r4, [pc, #-0x600]        ; 02249E2C 00461fe5
	mov      sb, #0x64                ; 02249E30 6490a0e3
	ldr      sl, [r4]                 ; 02249E34 00a094e5
	mov      r7, #3                   ; 02249E38 0370a0e3
	add      r0, sl, #0x500           ; 02249E3C 050c8ae2
	ldrsh    r0, [r0, #0x38]          ; 02249E40 f803d0e1
	mov      r6, #0                   ; 02249E44 0060a0e3
	mov      r5, #4                   ; 02249E48 0450a0e3
	add      r0, r0, #0xa             ; 02249E4C 0a0080e2
	add      r1, sl, r0, lsl #3       ; 02249E50 80118ae0
	ldr      r2, [r1, #0x300]         ; 02249E54 002391e5
	ldr      r0, [pc, #0xcf8]         ; 02249E58 f80c9fe5
	sub      r2, r2, #0x10            ; 02249E5C 102042e2
	stm      sp, {r2, sb}             ; 02249E60 04028de8
	str      r7, [sp, #8]             ; 02249E64 08708de5
	ldr      r2, [r0, r8]             ; 02249E68 082090e7
	ldr      r0, [pc, #0xce8]         ; 02249E6C e80c9fe5
	str      r2, [sp, #0xc]           ; 02249E70 0c208de5
	ldr      r2, [r0, r8]             ; 02249E74 082090e7
	mov      r0, r6                   ; 02249E78 0600a0e1
	str      r2, [sp, #0x10]          ; 02249E7C 10208de5
	ldr      r3, [r1, #0x2fc]         ; 02249E80 fc3291e5
	mov      r1, r6                   ; 02249E84 0610a0e1
	mov      r2, r5                   ; 02249E88 0520a0e1
	add      r3, r3, #0x10            ; 02249E8C 103083e2
	bl       Sub_0223F0E0             ; 02249E90 92d4ffeb
	add      r1, sl, #0x500           ; 02249E94 051c8ae2
	ldrsh    r1, [r1, #0x38]          ; 02249E98 f813d1e1
	mov      r2, r5                   ; 02249E9C 0520a0e1
	ldr      fp, [pc, #0xcb8]         ; 02249EA0 b8bc9fe5
	add      r1, sl, r1, lsl #3       ; 02249EA4 81118ae0
	str      r0, [r1, #0x424]         ; 02249EA8 240481e5
	ldr      sl, [r4]                 ; 02249EAC 00a094e5
	ldr      r3, [pc, #0xcac]         ; 02249EB0 ac3c9fe5
	add      r0, sl, #0x500           ; 02249EB4 050c8ae2
	ldrsh    r5, [r0, #0x38]          ; 02249EB8 f853d0e1
	mov      r0, r6                   ; 02249EBC 0600a0e1
	mov      r1, #1                   ; 02249EC0 0110a0e3
	add      r5, r5, #0xa             ; 02249EC4 0a5085e2
	add      r5, sl, r5, lsl #3       ; 02249EC8 85518ae0
	ldr      ip, [r5, #0x300]         ; 02249ECC 00c395e5
	sub      ip, ip, #8               ; 02249ED0 08c04ce2
	str      ip, [sp]                 ; 02249ED4 00c08de5
	str      sb, [sp, #4]             ; 02249ED8 04908de5
	str      r7, [sp, #8]             ; 02249EDC 08708de5
	ldrsh    fp, [fp, r8]             ; 02249EE0 f8b09be1
	str      fp, [sp, #0xc]           ; 02249EE4 0cb08de5
	ldrsh    r3, [r3, r8]             ; 02249EE8 f83093e1
	str      r3, [sp, #0x10]          ; 02249EEC 10308de5
	ldr      r3, [r5, #0x2fc]         ; 02249EF0 fc3295e5
	add      r3, r3, #0x10            ; 02249EF4 103083e2
	bl       Sub_0223F0E0             ; 02249EF8 78d4ffeb
	add      r1, sl, #0x500           ; 02249EFC 051c8ae2
	ldrsh    r3, [r1, #0x38]          ; 02249F00 f833d1e1
	mov      r1, #1                   ; 02249F04 0110a0e3
	mov      r2, r1                   ; 02249F08 0120a0e1
	lsl      r3, r3, #1               ; 02249F0C 8330a0e1
	add      r3, r3, #1               ; 02249F10 013083e2
	add      r3, sl, r3, lsl #2       ; 02249F14 03318ae0
	str      r0, [r3, #0x424]         ; 02249F18 240483e5
	ldr      r5, [r4]                 ; 02249F1C 005094e5
	mov      r0, r6                   ; 02249F20 0600a0e1
	add      r6, r5, #0x500           ; 02249F24 056c85e2
	ldrsh    r6, [r6, #0x38]          ; 02249F28 f863d6e1
	mov      r3, r7                   ; 02249F2C 0730a0e1
	add      r6, r6, #0xa             ; 02249F30 0a6086e2
	add      sl, r5, r6, lsl #3       ; 02249F34 86a185e0
	ldr      r6, [sl, #0x2fc]         ; 02249F38 fc629ae5
	add      r6, r6, #8               ; 02249F3C 086086e2
	str      r6, [sp]                 ; 02249F40 00608de5
	ldr      r6, [sl, #0x300]         ; 02249F44 00639ae5
	sub      r6, r6, #0x10            ; 02249F48 106046e2
	stmib    sp, {r6, sb}             ; 02249F4C 40028de9
	str      r7, [sp, #0xc]           ; 02249F50 0c708de5
	bl       Sub_0223F138             ; 02249F54 77d4ffeb
	add      r1, r5, #0x500           ; 02249F58 051c85e2
	ldrsh    r3, [r1, #0x38]          ; 02249F5C f833d1e1
	ldr      r2, [pc, #0xc00]         ; 02249F60 002c9fe5
	; ptr 0x0225F430
	ldr      r1, [pc, #0xc00]         ; 02249F64 001c9fe5
	add      r3, r5, r3, lsl #2       ; 02249F68 033185e0
	str      r0, [r3, #0x248]         ; 02249F6C 480283e5
	ldr      r3, [r4]                 ; 02249F70 003094e5
	ldrb     r2, [r2, r8]             ; 02249F74 0820d2e7
	add      r0, r3, #0x500           ; 02249F78 050c83e2
	ldrsh    r0, [r0, #0x38]          ; 02249F7C f803d0e1
	add      r0, r3, r0, lsl #2       ; 02249F80 000183e0
	ldr      r0, [r0, #0x248]         ; 02249F84 480290e5
	bl       Sub_0208D8E0             ; 02249F88 540ef9eb
.loc_02249F8C:
	ldr      r0, [pc, #-0x760]        ; 02249F8C 60071fe5
	ldr      r3, [pc, #0xbd8]         ; 02249F90 d83b9fe5
	ldr      r2, [r0]                 ; 02249F94 002090e5
	mov      r1, #0                   ; 02249F98 0010a0e3
	str      r3, [r2, #0x4fc]         ; 02249F9C fc3482e5
	ldr      r2, [r0]                 ; 02249FA0 002090e5
	add      r0, r2, #0x500           ; 02249FA4 050c82e2
	ldrsh    r0, [r0, #0x38]          ; 02249FA8 f803d0e1
	add      r0, r2, r0               ; 02249FAC 000082e0
	strb     r1, [r0, #0x526]         ; 02249FB0 2615c0e5
	b        Sub_0224A754             ; 02249FB4 e60100ea
.loc_02249FB8:
	add      r1, r6, #1               ; 02249FB8 011086e2
	lsl      r1, r1, #0x18            ; 02249FBC 011ca0e1
	asr      r6, r1, #0x18            ; 02249FC0 416ca0e1
	cmp      r6, #6                   ; 02249FC4 060056e3
	blt      Sub_02249C60             ; 02249FC8 24ffffba
	b        Sub_0224A754             ; 02249FCC e00100ea
.loc_02249FD0:
	add      r0, r1, #0x500           ; 02249FD0 050c81e2
	ldrsh    r0, [r0, #0x38]          ; 02249FD4 f803d0e1
	bl       Sub_0224CB5C             ; 02249FD8 df0a00eb
	bl       Sub_0224C8E8             ; 02249FDC 410a00eb
	ldr      r1, [r4]                 ; 02249FE0 001094e5
	ldr      r0, [r1, #0x4fc]         ; 02249FE4 fc0491e5
	add      r0, r0, #1               ; 02249FE8 010080e2
	str      r0, [r1, #0x4fc]         ; 02249FEC fc0481e5
	b        Sub_0224A754             ; 02249FF0 d70100ea
.loc_02249FF4:
	add      r0, r1, #0x500           ; 02249FF4 050c81e2
	ldrsh    r0, [r0, #0x38]          ; 02249FF8 f803d0e1
	mov      r1, #0                   ; 02249FFC 0010a0e3
	mov      r3, r1                   ; 0224A000 0130a0e1
	sub      r2, r1, #8               ; 0224A004 082041e2
	bl       Sub_022482F8             ; 0224A008 baf8ffeb
	ldr      r1, [r4]                 ; 0224A00C 001094e5
	add      r0, r1, #0x500           ; 0224A010 050c81e2
	ldrsh    r0, [r0, #0x38]          ; 0224A014 f803d0e1
	add      r0, r0, #0xa             ; 0224A018 0a0080e2
	add      r0, r1, r0, lsl #3       ; 0224A01C 800181e0
	ldr      r0, [r0, #0x300]         ; 0224A020 000390e5
	cmp      r0, #0xb8                ; 0224A024 b80050e3
	strle    r6, [r1, #0x4fc]         ; 0224A028 fc6481d5
	b        Sub_0224A754             ; 0224A02C c80100ea
.loc_0224A030:
	ldr      r2, [r1, #0x504]         ; 0224A030 042591e5
	tst      r2, #8                   ; 0224A034 080012e3
	addne    sp, sp, #0x90            ; 0224A038 90d08d12
	strne    sb, [r1, #0x4fc]         ; 0224A03C fc948115
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224A040 f88fbd18
	add      r0, r0, #1               ; 0224A044 010080e2
	ldr      r5, [pc, #-0x80c]        ; 0224A048 0c581fe5
	str      r0, [r1, #0x4fc]         ; 0224A04C fc0481e5
	mov      sl, #0                   ; 0224A050 00a0a0e3
	mov      r7, #0x69                ; 0224A054 6970a0e3


Sub_0224A058::
; General logic (not yet identified)
; arm at 0x0224A058, 0x7C bytes
; calls: Sub_0224A058
; called from 1 known site(s)
	.arm
	ldr      r1, [r4]                 ; 0224A058 001094e5
	mov      r0, r8                   ; 0224A05C 0800a0e1
	add      r3, r1, sl, lsl #3       ; 0224A060 8a3181e0
	ldr      r2, [r3, #0x2fc]         ; 0224A064 fc2293e5
	mov      r1, r7                   ; 0224A068 0710a0e1
	str      r2, [sp]                 ; 0224A06C 00208de5
	ldr      ip, [r3, #0x300]         ; 0224A070 00c393e5
	mov      r2, r6                   ; 0224A074 0620a0e1
	mov      r3, sb                   ; 0224A078 0930a0e1
	str      ip, [sp, #4]             ; 0224A07C 04c08de5
	bl       Sub_020CA7AC             ; 0224A080 c901faeb
	str      sb, [sp]                 ; 0224A084 00908de5
	str      r8, [sp, #4]             ; 0224A088 04808de5
	ldr      r0, [r4]                 ; 0224A08C 000094e5
	mov      r1, r5                   ; 0224A090 0510a0e1
	add      r0, r0, #0x268           ; 0224A094 9a0f80e2
	add      r0, r0, sl, lsl #2       ; 0224A098 0a0180e0
	mov      r2, sb                   ; 0224A09C 0920a0e1
	mov      r3, fp                   ; 0224A0A0 0b30a0e1
	bl       Sub_020CA7D4             ; 0224A0A4 ca01faeb
	add      sl, sl, #1               ; 0224A0A8 01a08ae2
	cmp      sl, #8                   ; 0224A0AC 08005ae3
	blt      Sub_0224A058             ; 0224A0B0 e8ffffba
	ldr      r4, [pc, #-0x888]        ; 0224A0B4 88481fe5
	ldr      r5, [pc, #-0x878]        ; 0224A0B8 78581fe5
	add      sb, sp, #0x6c            ; 0224A0BC 6c908de2
	mov      r7, #3                   ; 0224A0C0 0370a0e3
	mov      fp, #1                   ; 0224A0C4 01b0a0e3
	mov      r6, #0                   ; 0224A0C8 0060a0e3
	mov      sl, #0xa                 ; 0224A0CC 0aa0a0e3
	mov      r8, #0x68                ; 0224A0D0 6880a0e3


Sub_0224A0D4::
; General logic (not yet identified)
; arm at 0x0224A0D4, 0x78 bytes
; calls: Sub_0224A0D4
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 0224A0D4 000094e5
	add      r1, r0, sl, lsl #3       ; 0224A0D8 8a1180e0
	ldr      r0, [r1, #0x2fc]         ; 0224A0DC fc0291e5
	cmp      r0, #0                   ; 0224A0E0 000050e3
	beq      .loc_0224A128            ; 0224A0E4 0f00000a
	str      r0, [sp]                 ; 0224A0E8 00008de5
	ldr      ip, [r1, #0x300]         ; 0224A0EC 00c391e5
	mov      r0, sb                   ; 0224A0F0 0900a0e1
	mov      r1, r8                   ; 0224A0F4 0810a0e1
	mov      r2, r7                   ; 0224A0F8 0720a0e1
	mov      r3, r6                   ; 0224A0FC 0630a0e1
	str      ip, [sp, #4]             ; 0224A100 04c08de5
	bl       Sub_020CA7AC             ; 0224A104 a801faeb
	stm      sp, {r6, sb}             ; 0224A108 40028de8
	ldr      r0, [r4]                 ; 0224A10C 000094e5
	mov      r1, r5                   ; 0224A110 0510a0e1
	add      r0, r0, #0x268           ; 0224A114 9a0f80e2
	add      r0, r0, sl, lsl #2       ; 0224A118 0a0180e0
	mov      r2, r6                   ; 0224A11C 0620a0e1
	mov      r3, fp                   ; 0224A120 0b30a0e1
	bl       Sub_020CA7D4             ; 0224A124 aa01faeb
.loc_0224A128:
	add      sl, sl, #1               ; 0224A128 01a08ae2
	cmp      sl, #0x10                ; 0224A12C 10005ae3
	blt      Sub_0224A0D4             ; 0224A130 e7ffffba
	ldr      r7, [pc, #-0x90c]        ; 0224A134 0c791fe5
	add      r6, sp, #0x6c            ; 0224A138 6c608de2
	mov      r5, #0x67                ; 0224A13C 6750a0e3
	mov      fp, #3                   ; 0224A140 03b0a0e3
	mov      r4, #0x114               ; 0224A144 454fa0e3
	mov      sl, #0x12                ; 0224A148 12a0a0e3


Sub_0224A14C::
; Uses multiply instructions
; arm at 0x0224A14C, 0xB4 bytes
; calls: Sub_0223E8BC, Sub_0224A14C
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #-0x920]        ; 0224A14C 20091fe5
	ldr      sb, [r0]                 ; 0224A150 009090e5
	add      r0, sb, sl, lsl #3       ; 0224A154 8a0189e0
	ldr      r8, [r0, #0x2fc]         ; 0224A158 fc8290e5
	cmp      r8, #0                   ; 0224A15C 000058e3
	beq      .loc_0224A1C0            ; 0224A160 1600000a
	add      r0, sb, sl               ; 0224A164 0a0089e0
	ldrb     r1, [r0, #0x4e2]         ; 0224A168 e214d0e5
	mla      r0, r1, r4, r7           ; 0224A16C 917420e0
	bl       Sub_0223E8BC             ; 0224A170 d1d1ffeb
	mov      r3, r0                   ; 0224A174 0030a0e1
	str      r8, [sp]                 ; 0224A178 00808de5
	add      r1, sb, sl, lsl #3       ; 0224A17C 8a1189e0
	ldr      r1, [r1, #0x300]         ; 0224A180 001391e5
	mov      r0, r6                   ; 0224A184 0600a0e1
	str      r1, [sp, #4]             ; 0224A188 04108de5
	mov      r1, r5                   ; 0224A18C 0510a0e1
	mov      r2, fp                   ; 0224A190 0b20a0e1
	bl       Sub_020CA7AC             ; 0224A194 8401faeb
	mov      r0, #0                   ; 0224A198 0000a0e3
	stm      sp, {r0, r6}             ; 0224A19C 41008de8
	ldr      r0, [pc, #-0x974]        ; 0224A1A0 74091fe5
	mov      r2, #0                   ; 0224A1A4 0020a0e3
	ldr      r0, [r0]                 ; 0224A1A8 000090e5
	ldr      r1, [pc, #-0x968]        ; 0224A1AC 68191fe5
	add      r0, r0, #0x268           ; 0224A1B0 9a0f80e2
	add      r0, r0, sl, lsl #2       ; 0224A1B4 0a0180e0
	mov      r3, r2                   ; 0224A1B8 0230a0e1
	bl       Sub_020CA7D4             ; 0224A1BC 8401faeb
.loc_0224A1C0:
	add      sl, sl, #1               ; 0224A1C0 01a08ae2
	cmp      sl, #0x18                ; 0224A1C4 18005ae3
	blt      Sub_0224A14C             ; 0224A1C8 dfffffba
	ldr      r6, [pc, #-0x9a0]        ; 0224A1CC a0691fe5
	mov      sl, #0x1a                ; 0224A1D0 1aa0a0e3
	ldr      r1, [r6]                 ; 0224A1D4 001096e5
	mov      r0, sl                   ; 0224A1D8 0a00a0e1
	add      r2, r1, #0x268           ; 0224A1DC 9a2f81e2
	mov      r1, #0x1f                ; 0224A1E0 1f10a0e3
	add      r8, sp, #0x6c            ; 0224A1E4 6c808de2
	ldr      sb, [pc, #-0x9c0]        ; 0224A1E8 c0991fe5
	mov      fp, #3                   ; 0224A1EC 03b0a0e3
	mov      r4, #0x114               ; 0224A1F0 454fa0e3
	bl       Sub_020CA888             ; 0224A1F4 a301faeb
	ldr      r5, [pc, #-0x9b0]        ; 0224A1F8 b0591fe5
	mov      r7, #0x67                ; 0224A1FC 6770a0e3


Sub_0224A200::
; Uses multiply instructions
; arm at 0x0224A200, 0x154 bytes
; calls: Sub_0224A200
; called from 1 known site(s)
	.arm
	ldr      r1, [r6]                 ; 0224A200 001096e5
	add      r0, r1, sl               ; 0224A204 0a0081e0
	ldrb     r3, [r0, #0x4da]         ; 0224A208 da34d0e5
	cmp      r3, #0xff                ; 0224A20C ff0053e3
	addne    r2, r1, sl, lsl #3       ; 0224A210 8a218110
	ldrne    r1, [r2, #0x2fc]         ; 0224A214 fc129215
	cmpne    r1, #0                   ; 0224A218 00005113
	mlane    r0, r3, r4, sb           ; 0224A21C 93942010
	ldrhne   r0, [r0, #0x2a]          ; 0224A220 ba02d011
	cmpne    r0, r5                   ; 0224A224 05005011
	beq      .loc_0224A280            ; 0224A228 1400000a
	str      r1, [sp]                 ; 0224A22C 00108de5
	ldr      r3, [r2, #0x300]         ; 0224A230 003392e5
	mov      r0, r8                   ; 0224A234 0800a0e1
	str      r3, [sp, #4]             ; 0224A238 04308de5
	mov      r1, r7                   ; 0224A23C 0710a0e1
	mov      r2, fp                   ; 0224A240 0b20a0e1
	mov      r3, #0                   ; 0224A244 0030a0e3
	bl       Sub_020CA7AC             ; 0224A248 5701faeb
	mov      r2, #0                   ; 0224A24C 0020a0e3
	ldr      r1, [r6]                 ; 0224A250 001096e5
	mov      r0, r2                   ; 0224A254 0200a0e1
	stm      sp, {r0, r8}             ; 0224A258 01018de8
	add      r0, r1, #0x268           ; 0224A25C 9a0f81e2
	add      r1, r1, sl               ; 0224A260 0a1081e0
	ldrb     r1, [r1, #0x4da]         ; 0224A264 da14d1e5
	sub      r3, sl, #0x14            ; 0224A268 14304ae2
	add      r0, r0, sl, lsl #2       ; 0224A26C 0a0180e0
	mla      ip, r1, r4, sb           ; 0224A270 91942ce0
	ldrh     r1, [ip, #0x2a]          ; 0224A274 ba12dce1
	and      r3, r3, #0xff            ; 0224A278 ff3003e2
	bl       Sub_020CA7D4             ; 0224A27C 5401faeb
.loc_0224A280:
	add      sl, sl, #1               ; 0224A280 01a08ae2
	cmp      sl, #0x20                ; 0224A284 20005ae3
	blt      Sub_0224A200             ; 0224A288 dcffffba
	ldr      sl, [pc, #-0xa60]        ; 0224A28C 60aa1fe5
	mov      sb, #0                   ; 0224A290 0090a0e3
	ldr      r1, [sl]                 ; 0224A294 00109ae5
	add      r4, sp, #0x6c            ; 0224A298 6c408de2
	ldr      r0, [r1, #0x504]         ; 0224A29C 040591e5
	mov      r7, #0x67                ; 0224A2A0 6770a0e3
	orr      r0, r0, #0x10            ; 0224A2A4 100080e3
	str      r0, [r1, #0x504]         ; 0224A2A8 040581e5
	ldr      r2, [sl]                 ; 0224A2AC 00209ae5
	mov      r6, #3                   ; 0224A2B0 0360a0e3
	ldr      r1, [r2, #0x40c]         ; 0224A2B4 0c1492e5
	mov      r0, r4                   ; 0224A2B8 0400a0e1
	str      r1, [sp]                 ; 0224A2BC 00108de5
	ldr      r5, [r2, #0x410]         ; 0224A2C0 105492e5
	mov      r1, r7                   ; 0224A2C4 0710a0e1
	str      r5, [sp, #4]             ; 0224A2C8 04508de5
	mov      r2, r6                   ; 0224A2CC 0620a0e1
	mov      r3, sb                   ; 0224A2D0 0930a0e1
	mov      r5, sb                   ; 0224A2D4 0950a0e1
	bl       Sub_020CA7AC             ; 0224A2D8 3301faeb
	str      sb, [sp]                 ; 0224A2DC 00908de5
	str      r4, [sp, #4]             ; 0224A2E0 04408de5
	ldr      r0, [sl]                 ; 0224A2E4 00009ae5
	ldr      r1, [pc, #-0xa9c]        ; 0224A2E8 9c1a1fe5
	mov      r2, sb                   ; 0224A2EC 0920a0e1
	add      r0, r0, #0x2f0           ; 0224A2F0 2f0e80e2
	mov      r3, #0xe                 ; 0224A2F4 0e30a0e3
	bl       Sub_020CA7D4             ; 0224A2F8 3501faeb
	mov      r1, r7                   ; 0224A2FC 0710a0e1
	ldr      r7, [sl]                 ; 0224A300 00709ae5
	mov      r2, r6                   ; 0224A304 0620a0e1
	ldr      r6, [r7, #0x41c]         ; 0224A308 1c6497e5
	mov      r0, r4                   ; 0224A30C 0400a0e1
	str      r6, [sp]                 ; 0224A310 00608de5
	ldr      r6, [r7, #0x420]         ; 0224A314 206497e5
	mov      r3, sb                   ; 0224A318 0930a0e1
	str      r6, [sp, #4]             ; 0224A31C 04608de5
	bl       Sub_020CA7AC             ; 0224A320 2101faeb
	str      sb, [sp]                 ; 0224A324 00908de5
	str      r4, [sp, #4]             ; 0224A328 04408de5
	ldr      r0, [sl]                 ; 0224A32C 00009ae5
	mov      r1, #0x710               ; 0224A330 711ea0e3
	add      r0, r0, #0x2f8           ; 0224A334 be0f80e2
	mov      r2, sb                   ; 0224A338 0920a0e1
	mov      r3, #5                   ; 0224A33C 0530a0e3
	bl       Sub_020CA7D4             ; 0224A340 2301faeb
	ldr      r8, [pc, #-0xb1c]        ; 0224A344 1c8b1fe5
	mov      r7, #0x64                ; 0224A348 6470a0e3
	mov      r6, #3                   ; 0224A34C 0360a0e3
	mov      r4, #4                   ; 0224A350 0440a0e3


Sub_0224A354::
; Uses multiply instructions
; arm at 0x0224A354, 0xEC bytes
; calls: Sub_0223F0E0, Sub_0224A354
; called from 1 known site(s)
	.arm
	ldr      r0, [sl]                 ; 0224A354 00009ae5
	add      r1, r0, sb, lsl #3       ; 0224A358 891180e0
	ldr      r2, [r1, #0x34c]         ; 0224A35C 4c2391e5
	cmp      r2, #0                   ; 0224A360 000052e3
	beq      .loc_0224A414            ; 0224A364 2a00000a
	add      r0, r0, sb               ; 0224A368 090080e0
	ldrb     fp, [r0, #0x4f4]         ; 0224A36C f4b4d0e5
	ldr      r3, [r1, #0x350]         ; 0224A370 503391e5
	mov      r1, #0x114               ; 0224A374 451fa0e3
	mla      r1, fp, r1, r8           ; 0224A378 9b8121e0
	sub      r3, r3, #0x10            ; 0224A37C 103043e2
	stm      sp, {r3, r7}             ; 0224A380 88008de8
	str      r6, [sp, #8]             ; 0224A384 08608de5
	ldr      fp, [r1, #0x34]          ; 0224A388 34b091e5
	add      r3, r2, #0x10            ; 0224A38C 103082e2
	str      fp, [sp, #0xc]           ; 0224A390 0cb08de5
	ldr      r2, [r1, #0x38]          ; 0224A394 382091e5
	mov      r0, r5                   ; 0224A398 0500a0e1
	str      r2, [sp, #0x10]          ; 0224A39C 10208de5
	mov      r1, r5                   ; 0224A3A0 0510a0e1
	mov      r2, r4                   ; 0224A3A4 0420a0e1
	bl       Sub_0223F0E0             ; 0224A3A8 4cd3ffeb
	ldr      r2, [sl]                 ; 0224A3AC 00209ae5
	mov      r1, #1                   ; 0224A3B0 0110a0e3
	add      r2, r2, sb, lsl #3       ; 0224A3B4 892182e0
	str      r0, [r2, #0x424]         ; 0224A3B8 240482e5
	ldr      r3, [sl]                 ; 0224A3BC 00309ae5
	mov      r0, r5                   ; 0224A3C0 0500a0e1
	add      r2, r3, sb               ; 0224A3C4 092083e0
	add      fp, r3, sb, lsl #3       ; 0224A3C8 89b183e0
	ldrb     ip, [r2, #0x4f4]         ; 0224A3CC f4c4d2e5
	mov      r3, #0x114               ; 0224A3D0 453fa0e3
	ldr      r2, [fp, #0x350]         ; 0224A3D4 50239be5
	mla      r3, ip, r3, r8           ; 0224A3D8 9c8323e0
	sub      r2, r2, #8               ; 0224A3DC 082042e2
	stm      sp, {r2, r7}             ; 0224A3E0 84008de8
	str      r6, [sp, #8]             ; 0224A3E4 08608de5
	ldrsh    ip, [r3, #0x3c]          ; 0224A3E8 fcc3d3e1
	mov      r2, r4                   ; 0224A3EC 0420a0e1
	str      ip, [sp, #0xc]           ; 0224A3F0 0cc08de5
	ldrsh    r3, [r3, #0x3e]          ; 0224A3F4 fe33d3e1
	str      r3, [sp, #0x10]          ; 0224A3F8 10308de5
	ldr      r3, [fp, #0x34c]         ; 0224A3FC 4c339be5
	add      r3, r3, #0x10            ; 0224A400 103083e2
	bl       Sub_0223F0E0             ; 0224A404 35d3ffeb
	ldr      r1, [sl]                 ; 0224A408 00109ae5
	add      r1, r1, sb, lsl #3       ; 0224A40C 891181e0
	str      r0, [r1, #0x428]         ; 0224A410 280481e5
.loc_0224A414:
	add      sb, sb, #1               ; 0224A414 019089e2
	cmp      sb, #6                   ; 0224A418 060059e3
	blt      Sub_0224A354             ; 0224A41C ccffffba
	mov      r7, #0                   ; 0224A420 0070a0e3
	ldr      r6, [pc, #-0xbfc]        ; 0224A424 fc6b1fe5
	ldr      r5, [pc, #-0xbfc]        ; 0224A428 fc5b1fe5
	; ptr 0x0225F434
	ldr      fp, [pc, #0x740]         ; 0224A42C 40b79fe5
	mov      sb, #0x64                ; 0224A430 6490a0e3
	mov      r8, #3                   ; 0224A434 0380a0e3
	mov      r4, #0x114               ; 0224A438 454fa0e3
	mov      sl, r7                   ; 0224A43C 07a0a0e1


Sub_0224A440::
; Uses multiply instructions
; arm at 0x0224A440, 0x98 bytes
; calls: Sub_0223F138, Sub_0224A440, Sub_0224C8E8
; called from 1 known site(s)
	.arm
	ldr      r0, [r5]                 ; 0224A440 000095e5
	add      r1, r0, sl, lsl #3       ; 0224A444 8a1180e0
	ldr      r0, [r1, #0x34c]         ; 0224A448 4c0391e5
	cmp      r0, #0                   ; 0224A44C 000050e3
	beq      .loc_0224A4B0            ; 0224A450 1600000a
	add      r0, r0, #8               ; 0224A454 080080e2
	str      r0, [sp]                 ; 0224A458 00008de5
	ldr      r1, [r1, #0x350]         ; 0224A45C 501391e5
	mov      r0, r7                   ; 0224A460 0700a0e1
	sub      r1, r1, #0x10            ; 0224A464 101041e2
	stmib    sp, {r1, sb}             ; 0224A468 02028de9
	mov      r1, #1                   ; 0224A46C 0110a0e3
	mov      r2, r1                   ; 0224A470 0120a0e1
	mov      r3, r8                   ; 0224A474 0830a0e1
	str      r8, [sp, #0xc]           ; 0224A478 0c808de5
	bl       Sub_0223F138             ; 0224A47C 2dd3ffeb
	ldr      r2, [r5]                 ; 0224A480 002095e5
	mov      r1, fp                   ; 0224A484 0b10a0e1
	add      r2, r2, sl, lsl #2       ; 0224A488 0a2182e0
	str      r0, [r2, #0x248]         ; 0224A48C 480282e5
	ldr      r2, [r5]                 ; 0224A490 002095e5
	add      r0, r2, sl, lsl #2       ; 0224A494 0a0182e0
	add      r2, r2, sl               ; 0224A498 0a2082e0
	ldrb     r3, [r2, #0x4f4]         ; 0224A49C f434d2e5
	ldr      r0, [r0, #0x248]         ; 0224A4A0 480290e5
	mla      r2, r3, r4, r6           ; 0224A4A4 936422e0
	ldrb     r2, [r2, #0x70]          ; 0224A4A8 7020d2e5
	bl       Sub_0208D8E0             ; 0224A4AC 0b0df9eb
.loc_0224A4B0:
	add      sl, sl, #1               ; 0224A4B0 01a08ae2
	cmp      sl, #6                   ; 0224A4B4 06005ae3
	ldr      r0, [pc, #-0xc8c]        ; 0224A4B8 8c0c1fe5
	blt      Sub_0224A440             ; 0224A4BC dfffffba
	ldr      r1, [r0]                 ; 0224A4C0 001090e5
	ldr      r0, [r1, #0x504]         ; 0224A4C4 040591e5
	orr      r0, r0, #8               ; 0224A4C8 080080e3
	b        .loc_02249134            ; 0224A4CC 18fbffea
.loc_0224A4D0:
	bl       Sub_0224C8E8             ; 0224A4D0 040900eb
	mov      r5, #0                   ; 0224A4D4 0050a0e3


Sub_0224A4D8::
; General logic (not yet identified)
; arm at 0x0224A4D8, 0x44 bytes
; calls: Sub_0224A4D8
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 0224A4D8 000094e5
	add      r1, r0, r5, lsl #3       ; 0224A4DC 851180e0
	ldr      r0, [r1, #0x300]         ; 0224A4E0 000391e5
	sub      r0, r0, #8               ; 0224A4E4 080040e2
	str      r0, [r1, #0x300]         ; 0224A4E8 000381e5
	ldr      r1, [r4]                 ; 0224A4EC 001094e5
	add      r0, r1, r5, lsl #3       ; 0224A4F0 850181e0
	add      r3, r1, #0x268           ; 0224A4F4 9a3f81e2
	ldr      r1, [r0, #0x2fc]         ; 0224A4F8 fc1290e5
	ldr      r2, [r0, #0x300]         ; 0224A4FC 002390e5
	add      r0, r3, r5, lsl #2       ; 0224A500 050183e0
	bl       Sub_020CA8EC             ; 0224A504 f800faeb
	add      r5, r5, #1               ; 0224A508 015085e2
	cmp      r5, #8                   ; 0224A50C 080055e3
	blt      Sub_0224A4D8             ; 0224A510 f0ffffba
	mov      r6, #0                   ; 0224A514 0060a0e3
	mvn      r5, #7                   ; 0224A518 0750e0e3


Sub_0224A51C::
; General logic (not yet identified)
; arm at 0x0224A51C, 0x40 bytes
; calls: Sub_022482F8, Sub_0224A51C
; called from 1 known site(s)
	.arm
	lsl      r0, r6, #0x10            ; 0224A51C 0608a0e1
	mov      r1, sb                   ; 0224A520 0910a0e1
	mov      r2, r5                   ; 0224A524 0520a0e1
	mov      r3, r8                   ; 0224A528 0830a0e1
	asr      r0, r0, #0x10            ; 0224A52C 4008a0e1
	bl       Sub_022482F8             ; 0224A530 70f7ffeb
	add      r6, r6, #1               ; 0224A534 016086e2
	cmp      r6, #6                   ; 0224A538 060056e3
	blt      Sub_0224A51C             ; 0224A53C f6ffffba
	ldr      r1, [r4]                 ; 0224A540 001094e5
	ldr      r0, [r1, #0x300]         ; 0224A544 000391e5
	cmp      r0, #0x40                ; 0224A548 400050e3
	movle    r0, #0x4b0               ; 0224A54C 4b0ea0d3
	strle    r0, [r1, #0x4fc]         ; 0224A550 fc0481d5
	b        Sub_0224A754             ; 0224A554 7e0000ea
.loc_0224A558:
	mov      r5, #0                   ; 0224A558 0050a0e3


Sub_0224A55C::
; General logic (not yet identified)
; arm at 0x0224A55C, 0x44 bytes
; calls: Sub_0224A55C
; called from 1 known site(s)
	.arm
	ldr      r0, [r4]                 ; 0224A55C 000094e5
	add      r1, r0, r5, lsl #3       ; 0224A560 851180e0
	ldr      r0, [r1, #0x300]         ; 0224A564 000391e5
	add      r0, r0, #8               ; 0224A568 080080e2
	str      r0, [r1, #0x300]         ; 0224A56C 000381e5
	ldr      r1, [r4]                 ; 0224A570 001094e5
	add      r0, r1, r5, lsl #3       ; 0224A574 850181e0
	add      r3, r1, #0x268           ; 0224A578 9a3f81e2
	ldr      r1, [r0, #0x2fc]         ; 0224A57C fc1290e5
	ldr      r2, [r0, #0x300]         ; 0224A580 002390e5
	add      r0, r3, r5, lsl #2       ; 0224A584 050183e0
	bl       Sub_020CA8EC             ; 0224A588 d700faeb
	add      r5, r5, #1               ; 0224A58C 015085e2
	cmp      r5, #8                   ; 0224A590 080055e3
	blt      Sub_0224A55C             ; 0224A594 f0ffffba
	mov      r7, #0                   ; 0224A598 0070a0e3
	mov      r5, r7                   ; 0224A59C 0750a0e1


Sub_0224A5A0::
; General logic (not yet identified)
; arm at 0x0224A5A0, 0x1B4 bytes
; calls: Sub_022482F8, Sub_0224A5A0, Sub_0224A754
; called from 1 known site(s)
	.arm
	lsl      r0, r7, #0x10            ; 0224A5A0 0708a0e1
	mov      r1, r5                   ; 0224A5A4 0510a0e1
	mov      r2, r6                   ; 0224A5A8 0620a0e1
	mov      r3, r8                   ; 0224A5AC 0830a0e1
	asr      r0, r0, #0x10            ; 0224A5B0 4008a0e1
	bl       Sub_022482F8             ; 0224A5B4 4ff7ffeb
	add      r7, r7, #1               ; 0224A5B8 017087e2
	cmp      r7, #6                   ; 0224A5BC 060057e3
	blt      Sub_0224A5A0             ; 0224A5C0 f6ffffba
	ldr      r1, [r4]                 ; 0224A5C4 001094e5
	ldr      r0, [r1, #0x300]         ; 0224A5C8 000391e5
	cmp      r0, #0xf0                ; 0224A5CC f00050e3
	blt      Sub_0224A754             ; 0224A5D0 5f0000ba
	str      r5, [r1, #0x4fc]         ; 0224A5D4 fc5481e5
	ldr      r1, [r4]                 ; 0224A5D8 001094e5
	mov      r0, r5                   ; 0224A5DC 0500a0e1
	add      r2, r1, #0x268           ; 0224A5E0 9a2f81e2
	mov      r1, #7                   ; 0224A5E4 0710a0e3
	bl       Sub_020CA888             ; 0224A5E8 a600faeb
	ldr      r1, [r4]                 ; 0224A5EC 001094e5
	mov      r0, #0xa                 ; 0224A5F0 0a00a0e3
	add      r2, r1, #0x268           ; 0224A5F4 9a2f81e2
	mov      r1, #0xf                 ; 0224A5F8 0f10a0e3
	bl       Sub_020CA888             ; 0224A5FC a100faeb
	ldr      r1, [r4]                 ; 0224A600 001094e5
	mov      r0, #0x12                ; 0224A604 1200a0e3
	add      r2, r1, #0x268           ; 0224A608 9a2f81e2
	mov      r1, #0x17                ; 0224A60C 1710a0e3
	bl       Sub_020CA888             ; 0224A610 9c00faeb
	ldr      r1, [r4]                 ; 0224A614 001094e5
	mov      r0, #0x1a                ; 0224A618 1a00a0e3
	add      r2, r1, #0x268           ; 0224A61C 9a2f81e2
	mov      r1, #0x1f                ; 0224A620 1f10a0e3
	bl       Sub_020CA888             ; 0224A624 9700faeb
	mov      r0, #0                   ; 0224A628 0000a0e3
	ldr      r1, [r4]                 ; 0224A62C 001094e5
	add      r1, r1, r5, lsl #3       ; 0224A630 851181e0
	str      r0, [r1, #0x300]         ; 0224A634 000381e5
	ldr      r1, [r4]                 ; 0224A638 001094e5
	add      r2, r1, r5, lsl #3       ; 0224A63C 852181e0
	ldr      r1, [r2, #0x300]         ; 0224A640 001392e5
	.thumb
.loc_0224A644:
	str      r1, [r0, r0]             ; 0224A644 0150
	b        .loc_0224AB54            ; 0224A646 85e2
	.word    0xE58212FC          ; 0224A648
	.word    0xE3550008          ; 0224A64C
	.word    0xBAFFFFF5          ; 0224A650
	.word    0xE51F1E28          ; 0224A654
	.word    0xE3A04000          ; 0224A658
	.word    0xE5912000          ; 0224A65C
	.word    0xE0822180          ; 0224A660
	.word    0xE5824350          ; 0224A664
	.word    0xE5912000          ; 0224A668
	.word    0xE0823180          ; 0224A66C
	.word    0xE5932350          ; 0224A670
	.word    0xE583234C          ; 0224A674
	.word    0xE5912000          ; 0224A678
	.word    0xE0822180          ; 0224A67C
	.word    0xE5824390          ; 0224A680
	.word    0xE5912000          ; 0224A684
	.word    0xE0823180          ; 0224A688
	.word    0xE5932390          ; 0224A68C
	.word    0xE583238C          ; 0224A690
	.word    0xE5912000          ; 0224A694
	.word    0xE0822180          ; 0224A698
	.word    0xE58243D0          ; 0224A69C
	.word    0xE5912000          ; 0224A6A0
	.word    0xE0823180          ; 0224A6A4
	.word    0xE59323D0          ; 0224A6A8
	.word    0xE2800001          ; 0224A6AC
	.word    0xE58323CC          ; 0224A6B0
	.word    0xE3500006          ; 0224A6B4
	.word    0xBAFFFFE7          ; 0224A6B8
	.word    0xE51F5E90          ; 0224A6BC
	.word    0xE5950000          ; 0224A6C0
	.word    0xE2800024          ; 0224A6C4
	.word    0xE2800B01          ; 0224A6C8
	.word    0xE0800184          ; 0224A6CC
	.word    0xEBFA00B6          ; 0224A6D0
	.word    0xE5950000          ; 0224A6D4
	.word    0xE1A01084          ; 0224A6D8
	.word    0xE2800024          ; 0224A6DC
	.word    0xE2802B01          ; 0224A6E0
	.word    0xE2810001          ; 0224A6E4
	.word    0xE0820100          ; 0224A6E8
	.word    0xEBFA00AF          ; 0224A6EC
	.word    0xE2844001          ; 0224A6F0
	.word    0xE3540006          ; 0224A6F4
	.word    0xBAFFFFF0          ; 0224A6F8
	.word    0xE3A04000          ; 0224A6FC
	.word    0xE5950000          ; 0224A700
	.word    0xE2800F92          ; 0224A704
	.word    0xE0800104          ; 0224A708
	.word    0xEBFA00B0          ; 0224A70C
	.word    0xE2844001          ; 0224A710
	.word    0xE3540006          ; 0224A714
	.word    0xBAFFFFF8          ; 0224A718
	.word    0xE5951000          ; 0224A71C
	.word    0xE5910504          ; 0224A720
	.word    0xE3C00008          ; 0224A724
	.arm
.loc_0224A728:
	str      r0, [r1, #0x504]         ; 0224A728 040581e5
	ldr      r1, [r5]                 ; 0224A72C 001095e5
	ldr      r0, [r1, #0x504]         ; 0224A730 040591e5
	bic      r0, r0, #0x10            ; 0224A734 1000c0e3
	str      r0, [r1, #0x504]         ; 0224A738 040581e5
	ldr      r0, [r5]                 ; 0224A73C 000095e5
	add      r0, r0, #0x2f0           ; 0224A740 2f0e80e2
	bl       Sub_020CA8C8             ; 0224A744 5f00faeb
	ldr      r0, [r5]                 ; 0224A748 000095e5
	add      r0, r0, #0x2f4           ; 0224A74C bd0f80e2
	bl       Sub_020CA8C8             ; 0224A750 5c00faeb


Sub_0224A754::
; General logic (not yet identified)
; arm at 0x0224A754, 0x234 bytes
; calls: Sub_0224C870, Sub_022503F4
; called from 3 known site(s)
	.arm
	ldr      r4, [pc, #-0xf28]        ; 0224A754 284f1fe5
	mov      fp, #4                   ; 0224A758 04b0a0e3
	ldr      r1, [r4]                 ; 0224A75C 001094e5
	add      sl, sp, #0x62            ; 0224A760 62a08de2
	ldr      r0, [r1, #0x500]         ; 0224A764 000591e5
	mov      r8, #3                   ; 0224A768 0380a0e3
	cmp      r0, #0x2bc               ; 0224A76C af0f50e3
	mov      r5, #0x114               ; 0224A770 455fa0e3
	mov      r7, #1                   ; 0224A774 0170a0e3
	mov      r6, #0                   ; 0224A778 0060a0e3
	bgt      .loc_0224A838            ; 0224A77C 2d0000ca
	cmp      r0, #0x2bc               ; 0224A780 af0f50e3
	mov      sb, #0x30                ; 0224A784 3090a0e3
	movge    r5, #0x18                ; 0224A788 1850a0a3
	movge    r8, #0x20                ; 0224A78C 2080a0a3
	bge      .loc_0224B524            ; 0224A790 630300aa
	cmp      r0, #0x190               ; 0224A794 190e50e3
	bgt      .loc_0224A7EC            ; 0224A798 130000ca
	mov      r5, #0x30                ; 0224A79C 3050a0e3
	cmp      r0, #0x190               ; 0224A7A0 190e50e3
	mov      sb, #0x18                ; 0224A7A4 1890a0e3
	mov      r8, #0x20                ; 0224A7A8 2080a0e3
	movge    r5, #0x1f4               ; 0224A7AC 7d5fa0a3
	bge      .loc_0224AF14            ; 0224A7B0 d70100aa
	cmp      r0, #0xc8                ; 0224A7B4 c80050e3
	bgt      .loc_0224A7E0            ; 0224A7B8 080000ca
	bge      .loc_0224AA28            ; 0224A7BC 990000aa
	cmp      r0, #0x65                ; 0224A7C0 650050e3
	bgt      Sub_0224C870             ; 0224A7C4 290800ca
	cmp      r0, #0x64                ; 0224A7C8 640050e3
	blt      Sub_0224C870             ; 0224A7CC 270800ba
	beq      .loc_0224A8DC            ; 0224A7D0 4100000a
	cmp      r0, #0x65                ; 0224A7D4 650050e3
	beq      .loc_0224AA10            ; 0224A7D8 8c00000a
	b        Sub_0224C870             ; 0224A7DC 230800ea
.loc_0224A7E0:
	cmp      r0, #0x12c               ; 0224A7E0 4b0f50e3
	beq      .loc_0224AE84            ; 0224A7E4 a601000a
	b        Sub_0224C870             ; 0224A7E8 200800ea
.loc_0224A7EC:
	cmp      r0, #0x258               ; 0224A7EC 960f50e3
	mov      sl, #0x1f4               ; 0224A7F0 7dafa0e3
	bgt      .loc_0224A80C            ; 0224A7F4 040000ca
	cmp      r0, #0x258               ; 0224A7F8 960f50e3
	bge      .loc_0224B3D8            ; 0224A7FC f50200aa
	cmp      r0, #0x1f4               ; 0224A800 7d0f50e3
	beq      .loc_0224B004            ; 0224A804 fe01000a
	b        Sub_0224C870             ; 0224A808 180800ea
.loc_0224A80C:
	ldr      r3, [pc, #0x364]         ; 0224A80C 64339fe5
	cmp      r0, r3                   ; 0224A810 030050e1
	bgt      Sub_0224C870             ; 0224A814 150800ca
	sub      r2, r3, #1               ; 0224A818 012043e2
	cmp      r0, r2                   ; 0224A81C 020050e1
	blt      Sub_0224C870             ; 0224A820 120800ba
	beq      .loc_0224B430            ; 0224A824 0103000a
	cmp      r0, r3                   ; 0224A828 030050e1
	ldr      r8, [pc, #0x31c]         ; 0224A82C 1c839fe5
	beq      .loc_0224B494            ; 0224A830 1703000a
	b        Sub_0224C870             ; 0224A834 0d0800ea
.loc_0224A838:
	ldr      sb, [pc, #0x33c]         ; 0224A838 3c939fe5
	cmp      r0, sb                   ; 0224A83C 090050e1
	bgt      .loc_0224A888            ; 0224A840 100000ca
	cmp      r0, sb                   ; 0224A844 090050e1
	mov      r5, #0x20                ; 0224A848 2050a0e3
	movge    r8, #0x18                ; 0224A84C 1880a0a3
	bge      .loc_0224B708            ; 0224A850 ac0300aa
	sub      r2, sb, #0xc8            ; 0224A854 c82049e2
	cmp      r0, r2                   ; 0224A858 020050e1
	bgt      .loc_0224A878            ; 0224A85C 050000ca
	cmp      r0, r2                   ; 0224A860 020050e1
	mov      r5, #0x30                ; 0224A864 3050a0e3
	bge      .loc_0224B784            ; 0224A868 c50300aa
	cmp      r0, #0x3e8               ; 0224A86C fa0f50e3
	beq      .loc_0224B5C8            ; 0224A870 5403000a
	b        Sub_0224C870             ; 0224A874 fd0700ea
.loc_0224A878:
	cmp      r0, #0x4b0               ; 0224A878 4b0e50e3
	mov      sb, #0x30                ; 0224A87C 3090a0e3
	beq      .loc_0224BED4            ; 0224A880 9305000a
	b        Sub_0224C870             ; 0224A884 f90700ea
.loc_0224A888:
	add      r1, sb, #0x65            ; 0224A888 651089e2
	.thumb
.loc_0224A88C:
	movs     r1, r0                   ; 0224A88C 0100
	b        .loc_0224AB32            ; 0224A88E 50e1
	.word    0xE59F72B8          ; 0224A890
	.word    0xCA000005          ; 0224A894
	.word    0xE1500001          ; 0224A898
	.word    0xAA000753          ; 0224A89C
	.word    0xE2891064          ; 0224A8A0
	.word    0xE1500001          ; 0224A8A4
	.word    0x0A00071B          ; 0224A8A8
	.word    0xEA0007EF          ; 0224A8AC
	.word    0xE2891067          ; 0224A8B0
	.word    0xE1500001          ; 0224A8B4
	.word    0xCA0007EC          ; 0224A8B8
	.word    0xE2891066          ; 0224A8BC
	.word    0xE1500001          ; 0224A8C0
	.word    0xBA0007E9          ; 0224A8C4
	.word    0x0A000776          ; 0224A8C8
	.word    0xE2891067          ; 0224A8CC
	.word    0xE1500001          ; 0224A8D0
	.word    0x0A0007A7          ; 0224A8D4
	.word    0xEA0007E4          ; 0224A8D8
	.arm
.loc_0224A8DC:
	mov      r0, r6                   ; 0224A8DC 0600a0e1
	add      r5, r1, #0x100           ; 0224A8E0 015c81e2
	mov      r1, r0                   ; 0224A8E4 0010a0e1
	mov      r2, r0                   ; 0224A8E8 0020a0e1
	mov      r3, r0                   ; 0224A8EC 0030a0e1
	strh     r0, [r5, #0xa8]          ; 0224A8F0 b80ac5e1
	bl       Sub_0207FB50             ; 0224A8F4 95d4f8eb
	ldr      r0, [r4]                 ; 0224A8F8 000094e5
	add      r0, r0, #0x500           ; 0224A8FC 050c80e2
	ldrsh    r0, [r0, #0x42]          ; 0224A900 f204d0e1
	cmp      r0, #0                   ; 0224A904 000050e3
	bne      .loc_0224A920            ; 0224A908 0400001a
	mov      r0, #0xec                ; 0224A90C ec00a0e3
	bl       Thunk_02088128           ; 0224A910 04f6f8eb
	ldr      r0, [r4]                 ; 0224A914 000094e5
	add      r0, r0, #0x500           ; 0224A918 050c80e2
	strh     r7, [r0, #0x42]          ; 0224A91C b274c0e1
.loc_0224A920:
	ldr      r1, [r4]                 ; 0224A920 001094e5
	mov      r5, #0                   ; 0224A924 0050a0e3
	ldr      r0, [r1, #0x504]         ; 0224A928 040591e5
	orr      r0, r0, #4               ; 0224A92C 040080e3
	str      r0, [r1, #0x504]         ; 0224A930 040581e5
	ldr      r3, [r4]                 ; 0224A934 003094e5
	mov      r0, r5                   ; 0224A938 0500a0e1
	ldr      r2, [r3, #0x500]         ; 0224A93C 002593e5
	mov      r1, r5                   ; 0224A940 0510a0e1
	add      r2, r2, #1               ; 0224A944 012082e2
	str      r2, [r3, #0x500]         ; 0224A948 002583e5
	str      r8, [sp]                 ; 0224A94C 00808de5
	str      r8, [sp, #4]             ; 0224A950 04808de5
	mov      r2, r5                   ; 0224A954 0520a0e1
	mov      r3, r5                   ; 0224A958 0530a0e1
	str      r5, [sp, #8]             ; 0224A95C 08508de5
	bl       GfxDrawClipped           ; 0224A960 e3caf8eb
	ldr      r1, [r4]                 ; 0224A964 001094e5
	mov      r0, r5                   ; 0224A968 0500a0e1
	add      r1, r1, #0x500           ; 0224A96C 051c81e2
	ldrsh    r1, [r1, #0x22]          ; 0224A970 f212d1e1
	bl       Sub_022503F4             ; 0224A974 9e1600eb
	ldr      r3, [r4]                 ; 0224A978 003094e5
	ldrb     r2, [r3, #0x519]         ; 0224A97C 1925d3e5
	tst      r2, r0                   ; 0224A980 000012e1
	bne      .loc_0224A9BC            ; 0224A984 0c00001a


Sub_0224A988::
; General logic (not yet identified)
; arm at 0x0224A988, 0x48 bytes
; calls: Sub_0224A988
; called from 1 known site(s)
	.arm
	asr      r1, r2, #1               ; 0224A988 c210a0e1
	and      r2, r1, #0xff            ; 0224A98C ff2001e2
	tst      r0, r2                   ; 0224A990 020010e1
	beq      .loc_0224A9A8            ; 0224A994 0300000a
	ldrb     r1, [r3, #0x51d]         ; 0224A998 1d15d3e5
	tst      r1, r2                   ; 0224A99C 020011e1
	strbne   r2, [r3, #0x519]         ; 0224A9A0 1925c315
	bne      .loc_0224A9BC            ; 0224A9A4 0400001a
.loc_0224A9A8:
	tst      r2, #1                   ; 0224A9A8 010012e3
	bne      .loc_0224A9BC            ; 0224A9AC 0200001a
	add      r5, r5, #1               ; 0224A9B0 015085e2
	cmp      r5, #4                   ; 0224A9B4 040055e3
	blt      Sub_0224A988             ; 0224A9B8 f2ffffba
.loc_0224A9BC:
	ldr      r2, [r4]                 ; 0224A9BC 002094e5
	ldrb     r5, [r2, #0x519]         ; 0224A9C0 1955d2e5
	tst      r5, r0                   ; 0224A9C4 000015e1
	bne      .loc_0224AA04            ; 0224A9C8 0d00001a
	mov      r3, #0                   ; 0224A9CC 0030a0e3


Sub_0224A9D0::
; General logic (not yet identified)
; arm at 0x0224A9D0, 0x88 bytes
; calls: Sub_0224A9D0, Sub_02247B2C, Sub_022503F4
; called from 1 known site(s)
	.arm
	lsl      r1, r5, #1               ; 0224A9D0 8510a0e1
	and      r5, r1, #0xff            ; 0224A9D4 ff5001e2
	tst      r0, r5                   ; 0224A9D8 050010e1
	beq      .loc_0224A9F0            ; 0224A9DC 0300000a
	ldrb     r1, [r2, #0x51d]         ; 0224A9E0 1d15d2e5
	tst      r1, r5                   ; 0224A9E4 050011e1
	strbne   r5, [r2, #0x519]         ; 0224A9E8 1955c215
	bne      .loc_0224AA04            ; 0224A9EC 0400001a
.loc_0224A9F0:
	tst      r5, #0x10                ; 0224A9F0 100015e3
	bne      .loc_0224AA04            ; 0224A9F4 0200001a
	add      r3, r3, #1               ; 0224A9F8 013083e2
	cmp      r3, #4                   ; 0224A9FC 040053e3
	blt      Sub_0224A9D0             ; 0224AA00 f2ffffba
.loc_0224AA04:
	ldr      r0, [r4]                 ; 0224AA04 000094e5
	strb     r7, [r0, #0x518]         ; 0224AA08 1875c0e5
	b        Sub_0224C870             ; 0224AA0C 970700ea
.loc_0224AA10:
	bl       Sub_02247B2C             ; 0224AA10 45f4ffeb
	cmp      r0, #0                   ; 0224AA14 000050e3
	ldreq    r0, [r4]                 ; 0224AA18 00009405
	moveq    r1, #0xc8                ; 0224AA1C c810a003
	streq    r1, [r0, #0x500]         ; 0224AA20 00158005
	b        Sub_0224C870             ; 0224AA24 910700ea
.loc_0224AA28:
	add      r0, r1, #0x500           ; 0224AA28 050c81e2
	ldrsh    r1, [r0, #0x22]          ; 0224AA2C f212d0e1
	mov      r0, r6                   ; 0224AA30 0600a0e1
	str      r0, [sp, #0x1c]          ; 0224AA34 1c008de5
	bl       Sub_022503F4             ; 0224AA38 6d1600eb
	mov      sb, r0                   ; 0224AA3C 0090a0e1
	ldr      r0, [sp, #0x1c]          ; 0224AA40 1c009de5
	str      r0, [sp, #0x20]          ; 0224AA44 20008de5
	ldr      sl, [sp, #0x1c]          ; 0224AA48 1ca09de5
	mov      r0, sl                   ; 0224AA4C 0a00a0e1
	sub      r8, r0, #1               ; 0224AA50 018040e2
	mov      fp, r8                   ; 0224AA54 08b0a0e1


Sub_0224AA58::
; Uses multiply instructions
; arm at 0x0224AA58, 0x154 bytes
; calls: Sub_0223F3A4, Sub_0224AA58, Sub_022508A8, Sub_0224ABF4
; called from 1 known site(s)
	.arm
	str      r6, [sp]                 ; 0224AA58 00608de5
	str      r6, [sp, #4]             ; 0224AA5C 04608de5
	mul      r1, sl, r5               ; 0224AA60 9a0501e0
	ldr      r0, [r4]                 ; 0224AA64 000094e5
	add      r2, r1, #0x20            ; 0224AA68 202081e2
	add      r0, r0, sl, lsl #3       ; 0224AA6C 8a0180e0
	ldr      r1, [r0, #0x300]         ; 0224AA70 001390e5
	lsl      r0, r2, #0x10            ; 0224AA74 0208a0e1
	sub      r1, r1, #0x18            ; 0224AA78 181041e2
	lsl      r1, r1, #0x10            ; 0224AA7C 0118a0e1
	mov      r2, r5                   ; 0224AA80 0520a0e1
	asr      r0, r0, #0x10            ; 0224AA84 4008a0e1
	asr      r1, r1, #0x10            ; 0224AA88 4118a0e1
	mov      r3, r5                   ; 0224AA8C 0530a0e1
	bl       Sub_0223F3A4             ; 0224AA90 43d2ffeb
	cmp      r0, #0                   ; 0224AA94 000050e3
	beq      .loc_0224AAB8            ; 0224AA98 0600000a
	ldr      r1, [r4]                 ; 0224AA9C 001094e5
	lsl      r0, sl, #0x10            ; 0224AAA0 0a08a0e1
	ldrb     r1, [r1, #0x51d]         ; 0224AAA4 1d15d1e5
	asr      r8, r0, #0x10            ; 0224AAA8 4088a0e1
	and      r0, r1, sb               ; 0224AAAC 090001e0
	tst      r0, r7, lsl sl           ; 0224AAB0 170a10e1
	moveq    r8, fp                   ; 0224AAB4 0b80a001
.loc_0224AAB8:
	add      sl, sl, #1               ; 0224AAB8 01a08ae2
	cmp      sl, #5                   ; 0224AABC 05005ae3
	blt      Sub_0224AA58             ; 0224AAC0 e4ffffba
	cmn      r8, #1                   ; 0224AAC4 010078e3
	mov      r6, #1                   ; 0224AAC8 0160a0e3
	ldr      r5, [pc, #0xac]          ; 0224AACC ac509fe5
	mov      r4, #0                   ; 0224AAD0 0040a0e3
	beq      .loc_0224AC08            ; 0224AAD4 4b00000a
	ldr      r0, [r5]                 ; 0224AAD8 000095e5
	mov      r7, r4                   ; 0224AADC 0470a0e1
	ldrb     r0, [r0, #0x519]         ; 0224AAE0 1905d0e5
	mov      r1, r7                   ; 0224AAE4 0710a0e1
	bl       Sub_022508A8             ; 0224AAE8 6e1700eb
	cmp      r8, r0                   ; 0224AAEC 000058e1
	bge      .loc_0224AB84            ; 0224AAF0 230000aa
	mov      r0, r7                   ; 0224AAF4 0700a0e1
	bl       Sub_0208C1D4             ; 0224AAF8 b505f9eb
	ldr      r0, [r5]                 ; 0224AAFC 000095e5
	ldrb     r2, [r0, #0x519]         ; 0224AB00 1925d0e5
	asr      r0, r2, #1               ; 0224AB04 c200a0e1
	and      r2, r0, #0xff            ; 0224AB08 ff2000e2
	tst      sb, r2                   ; 0224AB0C 020019e1
	beq      .loc_0224AB2C            ; 0224AB10 0500000a
	.thumb
	asrs     r0, r0, #0x20            ; 0224AB14 0010
	b        .loc_0224A644            ; 0224AB16 95e5
	.word    0xE5D1051D          ; 0224AB18
	.word    0xE1100002          ; 0224AB1C
	.word    0x15C12519          ; 0224AB20
	.word    0x15950000          ; 0224AB24
	.word    0x15C06518          ; 0224AB28
	.arm
.loc_0224AB2C:
	tst      r2, #1                   ; 0224AB2C 010012e3
	bne      .loc_0224AC08            ; 0224AB30 3400001a
	.thumb
	lsrs     r6, r2, #0x20            ; 0224AB34 1608
	b        .loc_0224AD5E            ; 0224AB36 12e1
	.word    0x1A000032          ; 0224AB38
	.word    0xE2877001          ; 0224AB3C
	.word    0xE3570004          ; 0224AB40
	.word    0xBAFFFFEE          ; 0224AB44
	.word    0xEA00002E          ; 0224AB48
	.word    0x00000515          ; 0224AB4C
	.word    0x0225FBEA          ; 0224AB50
.loc_0224AB54:
	.word    0x0225FBA6          ; 0224AB54
	.word    0x0225FBB0          ; 0224AB58
	.word    0x0225FBB4          ; 0224AB5C
	.word    0x0225FBB8          ; 0224AB60
	.word    0x0225FBBA          ; 0224AB64
	.word    0x0225FBEC          ; 0224AB68
	.word    0x0225F430          ; 0224AB6C
	.word    0x00000516          ; 0224AB70
	.word    0x0225F434          ; 0224AB74
	.word    0x0000025A          ; 0224AB78
	.word    0x00000514          ; 0224AB7C
	.word    0x0225F900          ; 0224AB80
	.arm
.loc_0224AB84:
	ldr      r0, [r5]                 ; 0224AB84 000095e5
	mov      r1, r6                   ; 0224AB88 0610a0e1
	ldrb     r0, [r0, #0x519]         ; 0224AB8C 1905d0e5
	bl       Sub_022508A8             ; 0224AB90 441700eb
	cmp      r8, r0                   ; 0224AB94 000058e1
	ble      Sub_0224ABF4             ; 0224AB98 150000da
	mov      r0, r7                   ; 0224AB9C 0700a0e1
	bl       Sub_0208C1D4             ; 0224ABA0 8b05f9eb
	ldr      r0, [r5]                 ; 0224ABA4 000095e5
	ldrb     r2, [r0, #0x519]         ; 0224ABA8 1925d0e5


Sub_0224ABAC::
; General logic (not yet identified)
; arm at 0x0224ABAC, 0x48 bytes
; calls: Sub_0224ABAC
; called from 1 known site(s)
	.arm
	lsl      r0, r2, #1               ; 0224ABAC 8200a0e1
	and      r2, r0, #0xff            ; 0224ABB0 ff2000e2
	tst      sb, r2                   ; 0224ABB4 020019e1
	beq      .loc_0224ABD4            ; 0224ABB8 0500000a
	ldr      r1, [r5]                 ; 0224ABBC 001095e5
	ldrb     r0, [r1, #0x51d]         ; 0224ABC0 1d05d1e5
	tst      r0, r2                   ; 0224ABC4 020010e1
	strbne   r2, [r1, #0x519]         ; 0224ABC8 1925c115
	ldrne    r0, [r5]                 ; 0224ABCC 00009515
	strbne   r6, [r0, #0x518]         ; 0224ABD0 1865c015
.loc_0224ABD4:
	tst      r2, #0x10                ; 0224ABD4 100012e3
	bne      .loc_0224AC08            ; 0224ABD8 0a00001a
	tst      r2, r6, lsl r8           ; 0224ABDC 160812e1
	bne      .loc_0224AC08            ; 0224ABE0 0800001a
	add      r7, r7, #1               ; 0224ABE4 017087e2
	cmp      r7, #4                   ; 0224ABE8 040057e3
	blt      Sub_0224ABAC             ; 0224ABEC eeffffba
	b        .loc_0224AC08            ; 0224ABF0 040000ea


Sub_0224ABF4::
; General logic (not yet identified)
; arm at 0x0224ABF4, 0x70 bytes
; calls: Sub_0223F3A4
; called from 1 known site(s)
	.arm
	ldr      r0, [sp, #0x20]          ; 0224ABF4 20009de5
	add      r0, r0, #1               ; 0224ABF8 010080e2
	lsl      r0, r0, #0x10            ; 0224ABFC 0008a0e1
	asr      r0, r0, #0x10            ; 0224AC00 4008a0e1
	str      r0, [sp, #0x20]          ; 0224AC04 20008de5
.loc_0224AC08:
	str      r6, [sp]                 ; 0224AC08 00608de5
	mov      r0, #0xc0                ; 0224AC0C c000a0e3
	mov      r1, #0xa8                ; 0224AC10 a810a0e3
	mov      r2, #0x38                ; 0224AC14 3820a0e3
	mov      r3, #0x10                ; 0224AC18 1030a0e3
	str      r4, [sp, #4]             ; 0224AC1C 04408de5
	bl       Sub_0223F3A4             ; 0224AC20 dfd1ffeb
	cmp      r0, #0                   ; 0224AC24 000050e3
	ldrne    r0, [sp, #0x1c]          ; 0224AC28 1c009d15
	addne    r0, r0, #1               ; 0224AC2C 01008012
	lslne    r0, r0, #0x10            ; 0224AC30 0008a011
	asrne    r0, r0, #0x10            ; 0224AC34 4008a011
	strne    r0, [sp, #0x1c]          ; 0224AC38 1c008d15
	bl       Thunk_0207A3E0           ; 0224AC3C e7bdf8eb
	tst      r0, #0x20                ; 0224AC40 200010e3
	beq      .loc_0224ACB0            ; 0224AC44 1900000a
	ldr      r1, [r5]                 ; 0224AC48 001095e5
	ldrb     r3, [r1, #0x519]         ; 0224AC4C 1935d1e5
	cmp      r3, #0x1f                ; 0224AC50 1f0053e3
	beq      .loc_0224AD08            ; 0224AC54 2b00000a
	tst      r3, #1                   ; 0224AC58 010013e3
	bne      .loc_0224AD08            ; 0224AC5C 2900001a
	mov      r2, #0                   ; 0224AC60 0020a0e3


Sub_0224AC64::
; Contains a loop
; arm at 0x0224AC64, 0x178 bytes
; calls: Sub_0224AC64
; called from 1 known site(s)
	.arm
	asr      r0, r3, #1               ; 0224AC64 c300a0e1
	and      r3, r0, #0xff            ; 0224AC68 ff3000e2
	tst      sb, r3                   ; 0224AC6C 030019e1
	beq      .loc_0224AC98            ; 0224AC70 0800000a
	ldrb     r0, [r1, #0x51d]         ; 0224AC74 1d05d1e5
	.thumb
.loc_0224AC78:
	movs     r3, r0                   ; 0224AC78 0300
	b        .loc_0224AE9E            ; 0224AC7A 10e1
	.word    0x0A000005          ; 0224AC7C
	.word    0xE5C13519          ; 0224AC80
	.word    0xE5951000          ; 0224AC84
	.word    0xE3A00000          ; 0224AC88
	.word    0xE5C16518          ; 0224AC8C
	.word    0xEBF9054F          ; 0224AC90
	.word    0xEA00001B          ; 0224AC94
	.arm
.loc_0224AC98:
	tst      r3, #1                   ; 0224AC98 010013e3
	bne      .loc_0224AD08            ; 0224AC9C 1900001a
	add      r2, r2, #1               ; 0224ACA0 012082e2
	cmp      r2, #4                   ; 0224ACA4 040052e3
	blt      Sub_0224AC64             ; 0224ACA8 edffffba
	b        .loc_0224AD08            ; 0224ACAC 150000ea
.loc_0224ACB0:
	bl       Thunk_0207A3E0           ; 0224ACB0 cabdf8eb
	tst      r0, #0x10                ; 0224ACB4 100010e3
	ldrne    r1, [r5]                 ; 0224ACB8 00109515
	ldrbne   r3, [r1, #0x519]         ; 0224ACBC 1935d115
	cmpne    r3, #0x1f                ; 0224ACC0 1f005313
	beq      .loc_0224AD08            ; 0224ACC4 0f00000a
	tst      r3, #0x10                ; 0224ACC8 100013e3
	bne      .loc_0224AD08            ; 0224ACCC 0d00001a
	mov      r2, #0                   ; 0224ACD0 0020a0e3
	lsl      r0, r3, #1               ; 0224ACD4 8300a0e1
	and      r3, r0, #0xff            ; 0224ACD8 ff3000e2
	tst      sb, r3                   ; 0224ACDC 030019e1
	.thumb
.loc_0224ACE0:
	movs     r3, r0                   ; 0224ACE0 0300
	lsrs     r0, r0, #8               ; 0224ACE2 000a
	lsls     r5, r3, #0x14            ; 0224ACE4 1d05
	b        .loc_0224A88C            ; 0224ACE6 d1e5
	.word    0xE1100003          ; 0224ACE8
	.word    0x0A000000          ; 0224ACEC
	.word    0xEAFFFFE2          ; 0224ACF0
	.word    0xE3130010          ; 0224ACF4
	.word    0x1A000002          ; 0224ACF8
	.word    0xE2822001          ; 0224ACFC
	.word    0xE3520004          ; 0224AD00
	.word    0xBAFFFFF2          ; 0224AD04
	.arm
.loc_0224AD08:
	mov      r6, #0x20                ; 0224AD08 2060a0e3
	mov      sb, #1                   ; 0224AD0C 0190a0e3
	bl       Thunk_0207A3C0           ; 0224AD10 aabdf8eb
	tst      r0, #1                   ; 0224AD14 010010e3
	ldreq    r0, [sp, #0x20]          ; 0224AD18 20009d05
	cmpeq    r0, #0                   ; 0224AD1C 00005003
	beq      .loc_0224AD3C            ; 0224AD20 0500000a
	ldr      r1, [r5]                 ; 0224AD24 001095e5
	mov      r2, #0x12c               ; 0224AD28 4b2fa0e3
	mov      r0, #1                   ; 0224AD2C 0100a0e3
	str      r2, [r1, #0x500]         ; 0224AD30 002581e5
.loc_0224AD34:
	bl       Sub_0208C1D4             ; 0224AD34 2605f9eb
	b        .loc_0224AD94            ; 0224AD38 150000ea
.loc_0224AD3C:
	bl       Thunk_0207A3C0           ; 0224AD3C 9fbdf8eb
	tst      r0, #2                   ; 0224AD40 020010e3
	ldreq    r0, [sp, #0x1c]          ; 0224AD44 1c009d05
	cmpeq    r0, #0                   ; 0224AD48 00005003
	ldr      r0, [r5]                 ; 0224AD4C 000095e5
	beq      .loc_0224AD6C            ; 0224AD50 0500000a
	mov      r1, #0x12c               ; 0224AD54 4b1fa0e3
	str      r1, [r0, #0x500]         ; 0224AD58 001580e5
	ldr      r1, [r5]                 ; 0224AD5C 001095e5
	mov      r0, #2                   ; 0224AD60 0200a0e3
	strb     r4, [r1, #0x519]         ; 0224AD64 1945c1e5
	b        .loc_0224AD34            ; 0224AD68 f1ffffea
.loc_0224AD6C:
	add      r0, r0, #0x500           ; 0224AD6C 050c80e2
	.thumb
.loc_0224AD70:
	asrs     r0, r6, #0x13            ; 0224AD70 f014
	b        .loc_0224B116            ; 0224AD72 d0e1
	.word    0xE3510000          ; 0224AD74
	.word    0x0A000005          ; 0224AD78
	.word    0xE1C044B0          ; 0224AD7C
	.word    0xE5950000          ; 0224AD80
	.word    0xE3A01F4B          ; 0224AD84
	.word    0xE5801500          ; 0224AD88
	.word    0xE5950000          ; 0224AD8C
	.word    0xE5C04519          ; 0224AD90
	.arm
.loc_0224AD94:
	ldr      r0, [r5]                 ; 0224AD94 000095e5
	ldrb     r0, [r0, #0x518]         ; 0224AD98 1805d0e5
	cmp      r0, #0                   ; 0224AD9C 000050e3
	mov      r0, #0x18                ; 0224ADA0 1800a0e3
	beq      .loc_0224AE60            ; 0224ADA4 2d00000a
	mov      sl, #0                   ; 0224ADA8 00a0a0e3
	str      r6, [sp]                 ; 0224ADAC 00608de5
	str      r0, [sp, #4]             ; 0224ADB0 04008de5
	mov      r0, sl                   ; 0224ADB4 0a00a0e1
	mov      r1, sl                   ; 0224ADB8 0a10a0e1
	mov      r2, sl                   ; 0224ADBC 0a20a0e1
	mov      r3, sl                   ; 0224ADC0 0a30a0e1
	str      sl, [sp, #8]             ; 0224ADC4 08a08de5
	bl       GfxDrawClipped           ; 0224ADC8 c9c9f8eb
	mov      r7, #0x10                ; 0224ADCC 1070a0e3
	mov      r8, #0xc                 ; 0224ADD0 0c80a0e3
	mov      r6, #6                   ; 0224ADD4 0660a0e3
	mov      fp, #8                   ; 0224ADD8 08b0a0e3


Sub_0224ADDC::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x0224ADDC, 0x40 bytes
; called from 1 known site(s)
	.arm
	ldr      r1, [r5]                 ; 0224ADDC 001095e5
	ldrb     r0, [r1, #0x519]         ; 0224ADE0 1905d1e5
	tst      r0, sb, lsl sl           ; 0224ADE4 190a10e1
	beq      .loc_0224AE44            ; 0224ADE8 1500000a
	mov      r0, #6                   ; 0224ADEC 0600a0e3
	mul      r0, sl, r0               ; 0224ADF0 9a0000e0
	add      r0, r0, #1               ; 0224ADF4 010080e2
	strh     r0, [sp, #0x56]          ; 0224ADF8 b605cde1
	ldr      r0, [r1, #0x504]         ; 0224ADFC 040591e5
	add      r1, sp, #0x56            ; 0224AE00 56108de2
	tst      r0, #0x10                ; 0224AE04 100010e3
	strhne   r8, [sp, #0x58]          ; 0224AE08 b885cd11
	strheq   r7, [sp, #0x58]          ; 0224AE0C b875cd01
	strh     r4, [sp, #0x4e]          ; 0224AE10 be44cde1
	strh     r4, [sp, #0x50]          ; 0224AE14 b045cde1
	strh     r6, [sp, #0x52]          ; 0224AE18 b265cde1


Sub_0224AE1C::
; General logic (not yet identified)
; thumb at 0x0224AE1C, 0x170 bytes
; calls: Sub_0224ADDC
; called from 0 known site(s)
	.thumb
	push     {r2, r4, r5, r7, lr}     ; 0224AE1C b4b5
	b        .loc_0224B1BC            ; 0224AE1E cde1
	.word    0xE58D9000          ; 0224AE20
	.word    0xE28D004E          ; 0224AE24
	.word    0xE58D0004          ; 0224AE28
	.word    0xE58D1008          ; 0224AE2C
	.word    0xE1A00004          ; 0224AE30
	.word    0xE1A01004          ; 0224AE34
	.word    0xE3A020EC          ; 0224AE38
	.word    0xE1A03004          ; 0224AE3C
	.word    0xEBF8F300          ; 0224AE40
	.arm
.loc_0224AE44:
	add      sl, sl, #1               ; 0224AE44 01a08ae2
	cmp      sl, #5                   ; 0224AE48 05005ae3
	blt      Sub_0224ADDC             ; 0224AE4C e2ffffba
	ldr      r0, [pc, #-0x2d8]        ; 0224AE50 d8021fe5
	mov      r1, #0                   ; 0224AE54 0010a0e3
	ldr      r0, [r0]                 ; 0224AE58 000090e5
	strb     r1, [r0, #0x518]         ; 0224AE5C 1815c0e5
.loc_0224AE60:
	mov      r0, #0x46                ; 0224AE60 4600a0e3
	str      r0, [sp]                 ; 0224AE64 00008de5
	ldr      r1, [r5]                 ; 0224AE68 001095e5
	ldrb     r3, [r1, #0x51b]         ; 0224AE6C 1b35d1e5
	mov      r0, #0                   ; 0224AE70 0000a0e3
	mov      r1, #5                   ; 0224AE74 0510a0e3
	mov      r2, #0x3a                ; 0224AE78 3a20a0e3
	bl       Sub_0207FEC4             ; 0224AE7C 10d4f8eb
	b        Sub_0224C870             ; 0224AE80 7a0600ea
.loc_0224AE84:
	mov      r0, r6                   ; 0224AE84 0600a0e1
	mov      r1, #5                   ; 0224AE88 0510a0e3
	mov      r2, #0x3a                ; 0224AE8C 3a20a0e3
	mov      r3, #0x64                ; 0224AE90 6430a0e3
	str      r6, [sp]                 ; 0224AE94 00608de5
	bl       Sub_0207FEC4             ; 0224AE98 09d4f8eb
	stm      sp, {r8, sb}             ; 0224AE9C 00038de8
	mov      r0, r6                   ; 0224AEA0 0600a0e1
	mov      r1, r6                   ; 0224AEA4 0610a0e1
	mov      r2, r6                   ; 0224AEA8 0620a0e1
	mov      r3, r6                   ; 0224AEAC 0630a0e1
	str      r6, [sp, #8]             ; 0224AEB0 08608de5
	bl       GfxDrawClipped           ; 0224AEB4 8ec9f8eb
	ldr      r1, [r4]                 ; 0224AEB8 001094e5
	ldr      r0, [r1, #0x504]         ; 0224AEBC 040591e5
	tst      r0, #4                   ; 0224AEC0 040010e3
	beq      .loc_0224AEFC            ; 0224AEC4 0c00000a
	add      r0, r1, #0x500           ; 0224AEC8 050c81e2
	ldrsh    r0, [r0, #0x42]          ; 0224AECC f204d0e1
	cmp      r0, #0                   ; 0224AED0 000050e3
	beq      .loc_0224AEEC            ; 0224AED4 0400000a
	mov      r0, #0xec                ; 0224AED8 ec00a0e3
	bl       Sub_020881FC             ; 0224AEDC c6f4f8eb
	ldr      r0, [r4]                 ; 0224AEE0 000094e5
	add      r0, r0, #0x500           ; 0224AEE4 050c80e2
	strh     r6, [r0, #0x42]          ; 0224AEE8 b264c0e1
.loc_0224AEEC:
	ldr      r1, [r4]                 ; 0224AEEC 001094e5
	ldr      r0, [r1, #0x504]         ; 0224AEF0 040591e5
	bic      r0, r0, #4               ; 0224AEF4 0400c0e3
	str      r0, [r1, #0x504]         ; 0224AEF8 040581e5
.loc_0224AEFC:
	ldr      r0, [r4]                 ; 0224AEFC 000094e5
	str      r6, [r0, #0x500]         ; 0224AF00 006580e5
	ldr      r0, [r4]                 ; 0224AF04 000094e5
	add      r0, r0, #0x500           ; 0224AF08 050c80e2
	strh     r6, [r0, #0x22]          ; 0224AF0C b262c0e1
	b        Sub_0224C870             ; 0224AF10 560600ea
.loc_0224AF14:
	mov      r0, r6                   ; 0224AF14 0600a0e1
	add      r6, r1, #0x100           ; 0224AF18 016c81e2
	mov      r1, r0                   ; 0224AF1C 0010a0e1
	mov      r2, r0                   ; 0224AF20 0020a0e1
	mov      r3, r0                   ; 0224AF24 0030a0e1
	strh     r0, [r6, #0xa8]          ; 0224AF28 b80ac6e1
	bl       Sub_0207FB50             ; 0224AF2C 07d3f8eb
	ldr      r0, [r4]                 ; 0224AF30 000094e5
	add      r0, r0, #0x500           ; 0224AF34 050c80e2
	ldrsh    r0, [r0, #0x42]          ; 0224AF38 f204d0e1
	cmp      r0, #0                   ; 0224AF3C 000050e3
	bne      .loc_0224AF58            ; 0224AF40 0400001a
	mov      r0, #0xec                ; 0224AF44 ec00a0e3
	bl       Thunk_02088128           ; 0224AF48 76f4f8eb
	ldr      r0, [r4]                 ; 0224AF4C 000094e5
	add      r0, r0, #0x500           ; 0224AF50 050c80e2
	strh     r7, [r0, #0x42]          ; 0224AF54 b274c0e1
.loc_0224AF58:
	ldr      r1, [r4]                 ; 0224AF58 001094e5
	mov      r6, #0                   ; 0224AF5C 0060a0e3
	ldr      r0, [r1, #0x504]         ; 0224AF60 040591e5
	mov      r2, r6                   ; 0224AF64 0620a0e1
	orr      r0, r0, #4               ; 0224AF68 040080e3
	str      r0, [r1, #0x504]         ; 0224AF6C 040581e5
	ldr      r0, [r4]                 ; 0224AF70 000094e5
	mov      r1, r6                   ; 0224AF74 0610a0e1
	str      r5, [r0, #0x500]         ; 0224AF78 005580e5
	ldr      r0, [r4]                 ; 0224AF7C 000094e5
	mov      r3, r6                   ; 0224AF80 0630a0e1
	strb     r7, [r0, #0x518]         ; 0224AF84 1875c0e5
	ldr      r0, [r4]                 ; 0224AF88 000094e5


Sub_0224AF8C::
; General logic (not yet identified)
; thumb at 0x0224AF8C, 0xAC bytes
; calls: Sub_022503F4
; called from 0 known site(s)
	.thumb
	push     {r0, r3, r4, lr}         ; 0224AF8C 19b5
	b        .loc_0224AB12            ; 0224AF8E c0e5
	.word    0xE58D8000          ; 0224AF90
	.word    0xE58D8004          ; 0224AF94
	.word    0xE1A00006          ; 0224AF98
	.word    0xE58D6008          ; 0224AF9C
	.word    0xEBF8C953          ; 0224AFA0
	.word    0xE1A00006          ; 0224AFA4
	.word    0xE3A01003          ; 0224AFA8
	.word    0xEB001510          ; 0224AFAC
	.word    0xE59F1F9C          ; 0224AFB0
	.word    0xE28D8048          ; 0224AFB4
	.word    0xE5D17000          ; 0224AFB8
	.word    0xE5D15001          ; 0224AFBC
	.word    0xE5D13002          ; 0224AFC0
	.word    0xE5D12003          ; 0224AFC4
	.word    0xE5D11004          ; 0224AFC8
	.word    0xE5CD7048          ; 0224AFCC
	.word    0xE5CD5049          ; 0224AFD0
	.word    0xE5CD304A          ; 0224AFD4
	.word    0xE5CD204B          ; 0224AFD8
	.word    0xE5CD104C          ; 0224AFDC
	.word    0xE7D82006          ; 0224AFE0
	.word    0xE2866001          ; 0224AFE4
	.word    0xE1100002          ; 0224AFE8
	.word    0x05941000          ; 0224AFEC
	.word    0x05C12519          ; 0224AFF0
	.word    0xE3560005          ; 0224AFF4
	.word    0xBAFFFFF8          ; 0224AFF8
	.word    0xE3A00000          ; 0224AFFC
	.arm
.loc_0224B000:
	b        .loc_0224C86C            ; 0224B000 190600ea
.loc_0224B004:
	add      r0, r1, #0x500           ; 0224B004 050c81e2
	ldrsh    r1, [r0, #0x22]          ; 0224B008 f212d0e1
	mov      r0, r6                   ; 0224B00C 0600a0e1
	str      r0, [sp, #0x18]          ; 0224B010 18008de5
	bl       Sub_022503F4             ; 0224B014 f61400eb
	ldr      r0, [sp, #0x18]          ; 0224B018 18009de5
	mov      r1, r8                   ; 0224B01C 0810a0e1
	bl       Sub_022503F4             ; 0224B020 f31400eb
	mov      r5, r0                   ; 0224B024 0050a0e1
	ldr      r0, [sp, #0x18]          ; 0224B028 18009de5
	sub      r7, r8, #4               ; 0224B02C 047048e2
	str      r0, [sp, #0x14]          ; 0224B030 14008de5
	ldr      sl, [sp, #0x18]          ; 0224B034 18a09de5


Sub_0224B038::
; Uses multiply instructions
; arm at 0x0224B038, 0x90 bytes
; calls: Sub_0223F3A4, Sub_0224B038, Sub_022508A8
; called from 1 known site(s)
	.arm
	mul      r1, sl, sb               ; 0224B038 9a0901e0
	str      r6, [sp]                 ; 0224B03C 00608de5
	str      r6, [sp, #4]             ; 0224B040 04608de5
	ldr      r0, [r4]                 ; 0224B044 000094e5
	add      r2, r1, #0x20            ; 0224B048 202081e2
	add      r0, r0, sl, lsl #3       ; 0224B04C 8a0180e0
	ldr      r1, [r0, #0x300]         ; 0224B050 001390e5
	lsl      r0, r2, #0x10            ; 0224B054 0208a0e1
	sub      r1, r1, #0x18            ; 0224B058 181041e2
	lsl      r1, r1, #0x10            ; 0224B05C 0118a0e1
	mov      r2, sb                   ; 0224B060 0920a0e1
	mov      r3, sb                   ; 0224B064 0930a0e1
	asr      r0, r0, #0x10            ; 0224B068 4008a0e1
	asr      r1, r1, #0x10            ; 0224B06C 4118a0e1
	bl       Sub_0223F3A4             ; 0224B070 cbd0ffeb
	cmp      r0, #0                   ; 0224B074 000050e3
	lslne    r0, sl, #0x10            ; 0224B078 0a08a011
	add      sl, sl, #1               ; 0224B07C 01a08ae2
	asrne    r7, r0, #0x10            ; 0224B080 4078a011
	cmp      sl, #5                   ; 0224B084 05005ae3
	mov      r8, #0                   ; 0224B088 0080a0e3
	blt      Sub_0224B038             ; 0224B08C e9ffffba
	cmn      r7, #1                   ; 0224B090 010077e3
	mov      r6, #1                   ; 0224B094 0160a0e3
	ldr      r4, [pc, #-0x520]        ; 0224B098 20451fe5
	beq      .loc_0224B18C            ; 0224B09C 3a00000a
	ldr      r0, [r4]                 ; 0224B0A0 000094e5
	mov      sb, r8                   ; 0224B0A4 0890a0e1
	ldrb     r0, [r0, #0x519]         ; 0224B0A8 1905d0e5
	mov      r1, sb                   ; 0224B0AC 0910a0e1
	bl       Sub_022508A8             ; 0224B0B0 fc1500eb
	cmp      r7, r0                   ; 0224B0B4 000057e1
	ldr      r0, [r4]                 ; 0224B0B8 000094e5
	bge      .loc_0224B110            ; 0224B0BC 130000aa
	ldrb     sl, [r0, #0x519]         ; 0224B0C0 19a5d0e5
	mov      fp, r6                   ; 0224B0C4 06b0a0e1


Sub_0224B0C8::
; Leaf function (calls nothing)
; arm at 0x0224B0C8, 0x28 bytes
; called from 1 known site(s)
	.arm
	tst      sl, #1                   ; 0224B0C8 01001ae3
	bne      .loc_0224B18C            ; 0224B0CC 2e00001a
	asr      r0, sl, #1               ; 0224B0D0 ca00a0e1
	and      sl, r0, #0xff            ; 0224B0D4 ffa000e2
	tst      r5, sl                   ; 0224B0D8 0a0015e1
	bne      .loc_0224B0F8            ; 0224B0DC 0500001a
	ldr      r1, [r4]                 ; 0224B0E0 001094e5
	mov      r0, r8                   ; 0224B0E4 0800a0e1
	strb     sl, [r1, #0x519]         ; 0224B0E8 19a5c1e5
	ldr      r1, [r4]                 ; 0224B0EC 001094e5


Sub_0224B0F0::
; General logic (not yet identified)
; thumb at 0x0224B0F0, 0x40 bytes
; calls: Sub_0224B0C8, Sub_022508A8, Sub_0224B178
; called from 0 known site(s)
	.thumb
	push     {r3, r4, lr}             ; 0224B0F0 18b5
	b        .loc_0224AC78            ; 0224B0F2 c1e5
	.word    0xEBF90436          ; 0224B0F4
	.arm
.loc_0224B0F8:
	tst      sl, fp, lsl r7           ; 0224B0F8 1b071ae1
	bne      .loc_0224B18C            ; 0224B0FC 2200001a
	add      sb, sb, #1               ; 0224B100 019089e2
	cmp      sb, #4                   ; 0224B104 040059e3
	blt      Sub_0224B0C8             ; 0224B108 eeffffba
	b        .loc_0224B18C            ; 0224B10C 1e0000ea
.loc_0224B110:
	ldrb     r0, [r0, #0x519]         ; 0224B110 1905d0e5
	mov      r1, r6                   ; 0224B114 0610a0e1
	bl       Sub_022508A8             ; 0224B118 e21500eb
	cmp      r7, r0                   ; 0224B11C 000057e1
	ble      Sub_0224B178             ; 0224B120 140000da
	ldr      r0, [r4]                 ; 0224B124 000094e5
	mov      fp, r6                   ; 0224B128 06b0a0e1
	ldrb     sl, [r0, #0x519]         ; 0224B12C 19a5d0e5


Sub_0224B130::
; Leaf function (calls nothing)
; arm at 0x0224B130, 0x28 bytes
; called from 1 known site(s)
	.arm
	tst      sl, #0x10                ; 0224B130 10001ae3
	bne      .loc_0224B18C            ; 0224B134 1400001a
	lsl      r0, sl, #1               ; 0224B138 8a00a0e1
	and      sl, r0, #0xff            ; 0224B13C ffa000e2
	tst      r5, sl                   ; 0224B140 0a0015e1
	bne      .loc_0224B160            ; 0224B144 0500001a
	ldr      r1, [r4]                 ; 0224B148 001094e5
	mov      r0, r8                   ; 0224B14C 0800a0e1
	strb     sl, [r1, #0x519]         ; 0224B150 19a5c1e5
	ldr      r1, [r4]                 ; 0224B154 001094e5


Sub_0224B158::
; General logic (not yet identified)
; thumb at 0x0224B158, 0x20 bytes
; calls: Sub_0224B130
; called from 0 known site(s)
	.thumb
	push     {r3, r4, lr}             ; 0224B158 18b5
	b        .loc_0224ACE0            ; 0224B15A c1e5
	.word    0xEBF9041C          ; 0224B15C
	.arm
.loc_0224B160:
	tst      sl, r6, lsl r7           ; 0224B160 16071ae1
	bne      .loc_0224B18C            ; 0224B164 0800001a
	add      sb, sb, #1               ; 0224B168 019089e2
	cmp      sb, #4                   ; 0224B16C 040059e3
	blt      Sub_0224B130             ; 0224B170 eeffffba
	b        .loc_0224B18C            ; 0224B174 040000ea


Sub_0224B178::
; Uses multiply instructions
; arm at 0x0224B178, 0x2F8 bytes
; calls: Sub_0223F3A4, Sub_022482F8, Sub_0224C870, Sub_02250868, Sub_0224B470
; called from 1 known site(s)
	.arm
	ldr      r0, [sp, #0x14]          ; 0224B178 14009de5
	add      r0, r0, #1               ; 0224B17C 010080e2
	lsl      r0, r0, #0x10            ; 0224B180 0008a0e1
	asr      r0, r0, #0x10            ; 0224B184 4008a0e1
	str      r0, [sp, #0x14]          ; 0224B188 14008de5
.loc_0224B18C:
	stm      sp, {r6, r8}             ; 0224B18C 40018de8
	mov      r0, #0xc0                ; 0224B190 c000a0e3
	mov      r1, #0xa8                ; 0224B194 a810a0e3
	mov      r2, #0x38                ; 0224B198 3820a0e3
	mov      r3, #0x10                ; 0224B19C 1030a0e3
	bl       Sub_0223F3A4             ; 0224B1A0 7fd0ffeb
	cmp      r0, #0                   ; 0224B1A4 000050e3
	ldrne    r0, [sp, #0x18]          ; 0224B1A8 18009d15
	addne    r0, r0, #1               ; 0224B1AC 01008012
	lslne    r0, r0, #0x10            ; 0224B1B0 0008a011
	asrne    r0, r0, #0x10            ; 0224B1B4 4008a011
	strne    r0, [sp, #0x18]          ; 0224B1B8 18008d15
	.thumb
.loc_0224B1BC:
	pop      {r0, r1, r2, r7}         ; 0224B1BC 87bc
	.hword   0xEBF8              ; 0224B1BE
	.word    0xE3100020          ; 0224B1C0
	.word    0x0A00000F          ; 0224B1C4
	.word    0xE5941000          ; 0224B1C8
	.word    0xE5D10519          ; 0224B1CC
	.word    0xE3100001          ; 0224B1D0
	.word    0x1A000047          ; 0224B1D4
	.word    0xE1A000C0          ; 0224B1D8
	.word    0xE20000FF          ; 0224B1DC
	.word    0xE1100005          ; 0224B1E0
	.hword   0xFFF9              ; 0224B1E4
.loc_0224B1E6:
	subs     r7, r7, r3               ; 0224B1E6 ff1a
	lsls     r1, r3, #0x14            ; 0224B1E8 1905
	b        .loc_0224AD70            ; 0224B1EA c1e5
	.word    0xE5942000          ; 0224B1EC
	.word    0xE3A00000          ; 0224B1F0
	.word    0xE5D21518          ; 0224B1F4
	.word    0xE2811001          ; 0224B1F8
	.word    0xE5C21518          ; 0224B1FC
	.word    0xEBF903F3          ; 0224B200
	.word    0xEA00003B          ; 0224B204
	.word    0xEBF8BC74          ; 0224B208
	.word    0xE3100010          ; 0224B20C
	.word    0x0A000008          ; 0224B210
	.word    0xE5941000          ; 0224B214
	.word    0xE5D10519          ; 0224B218
	.word    0xE3100010          ; 0224B21C
	.word    0x1A000034          ; 0224B220
	.word    0xE1A00080          ; 0224B224
	.word    0xE20000FF          ; 0224B228
	.word    0xE1100005          ; 0224B22C
	.word    0x1AFFFFF9          ; 0224B230
	.word    0xEAFFFFEB          ; 0224B234
	.word    0xEBF8BC60          ; 0224B238
	.word    0xE3100001          ; 0224B23C
	.word    0x1A000002          ; 0224B240
	.word    0xE59D0014          ; 0224B244
	.word    0xE3500000          ; 0224B248
	.word    0x0A000013          ; 0224B24C
	.word    0xE5940000          ; 0224B250
	.word    0xE3A01F96          ; 0224B254
	.word    0xE5801500          ; 0224B258
	.word    0xE3A05000          ; 0224B25C
	.word    0xE5943000          ; 0224B260
	.word    0xE2830C07          ; 0224B264
	.word    0xE0831005          ; 0224B268
	.word    0xE1D020F8          ; 0224B26C
	.word    0xE5D104F4          ; 0224B270
	.word    0xE1520000          ; 0224B274
	.word    0x05C3551E          ; 0224B278
	.word    0xE2855001          ; 0224B27C
	.word    0xE3550003          ; 0224B280
	.word    0xBAFFFFF5          ; 0224B284
	.word    0xE5940000          ; 0224B288
	.word    0xE2800C05          ; 0224B28C
	.word    0xE1C082B0          ; 0224B290
	.word    0xEB004E18          ; 0224B294
	.word    0xE3A00001          ; 0224B298
	.word    0xEAFFFFD7          ; 0224B29C
	.word    0xEBF8BC46          ; 0224B2A0
	.word    0xE3100002          ; 0224B2A4
	.word    0x059D0018          ; 0224B2A8
	.word    0x03500000          ; 0224B2AC
	.word    0x0A000005          ; 0224B2B0
	.word    0xE5940000          ; 0224B2B4
	.word    0xE3A01FAF          ; 0224B2B8
	.word    0xE5801500          ; 0224B2BC
.loc_0224B2C0:
	ldr      r6, [pc, #0x34]          ; 0224B2C0 0d4e
	add.w    r0, r0, r2               ; 0224B2C2 00eb0200
	b        .loc_0224BA0A            ; 0224B2C6 a0e3
	.word    0xEAFFFFCC          ; 0224B2C8
	.word    0xE5941000          ; 0224B2CC
	.word    0xE2810C05          ; 0224B2D0
	.word    0xE1D004F0          ; 0224B2D4
	.word    0xE3500000          ; 0224B2D8
	.word    0x0A000005          ; 0224B2DC
	.word    0xE3A00FAF          ; 0224B2E0
	.word    0xE5810500          ; 0224B2E4
	.word    0xEB004E03          ; 0224B2E8
	.word    0xE5940000          ; 0224B2EC
	.word    0xE2800C05          ; 0224B2F0
	.word    0xE1C084B0          ; 0224B2F4
	.word    0xE5940000          ; 0224B2F8
	.word    0xE3A01020          ; 0224B2FC
	.word    0xE5D00518          ; 0224B300
	.word    0xE3500000          ; 0224B304
	.word    0xE3A00018          ; 0224B308
	.word    0x0A00002D          ; 0224B30C
	.word    0xE3A0A000          ; 0224B310
	.word    0xE58D1000          ; 0224B314
	.word    0xE58D0004          ; 0224B318
	.word    0xE1A0000A          ; 0224B31C
	.word    0xE1A0100A          ; 0224B320
	.word    0xE1A0200A          ; 0224B324
	.word    0xE1A0300A          ; 0224B328
	.word    0xE58DA008          ; 0224B32C
	.word    0xEBF8C86F          ; 0224B330
	.word    0xE3A07010          ; 0224B334
	.word    0xE3A0900C          ; 0224B338
	.word    0xE3A05006          ; 0224B33C
	.word    0xE3A0B008          ; 0224B340
	.word    0xE5941000          ; 0224B344
	.word    0xE5D10519          ; 0224B348
	.word    0xE1100A16          ; 0224B34C
	.word    0x0A000015          ; 0224B350
	.word    0xE3A00006          ; 0224B354
	.word    0xE000009A          ; 0224B358
	.word    0xE2800001          ; 0224B35C
	.word    0xE1CD04B4          ; 0224B360
	.word    0xE5910504          ; 0224B364
	.word    0xE28D1044          ; 0224B368
	.word    0xE3100010          ; 0224B36C
	.word    0x11CD94B6          ; 0224B370
	.word    0x01CD74B6          ; 0224B374
	.word    0xE1CD83BC          ; 0224B378
	.word    0xE1CD83BE          ; 0224B37C
	.word    0xE1CD54B0          ; 0224B380
	.word    0xE1CDB4B2          ; 0224B384
	.word    0xE58D6000          ; 0224B388
	.word    0xE28D003C          ; 0224B38C
	.word    0xE58D0004          ; 0224B390
	.word    0xE58D1008          ; 0224B394
	.word    0xE1A00008          ; 0224B398
	.word    0xE1A01008          ; 0224B39C
	.word    0xE3A020EC          ; 0224B3A0
	.word    0xE1A03008          ; 0224B3A4
	.word    0xEBF8F1A6          ; 0224B3A8
	.word    0xE28AA001          ; 0224B3AC
	.word    0xE35A0005          ; 0224B3B0
	.word    0xBAFFFFE2          ; 0224B3B4
	.word    0xE51F0840          ; 0224B3B8
	.word    0xE3A01000          ; 0224B3BC
	.word    0xE5900000          ; 0224B3C0
	.word    0xE5C01518          ; 0224B3C4
	.word    0xE3A00046          ; 0224B3C8
	.word    0xE58D0000          ; 0224B3CC
	.word    0xE5941000          ; 0224B3D0
	.word    0xEAFFFEA4          ; 0224B3D4
	.arm
.loc_0224B3D8:
	ldrb     r0, [r1, #0x51e]         ; 0224B3D8 1e05d1e5
	mov      r1, r6                   ; 0224B3DC 0610a0e1
	mov      r3, r6                   ; 0224B3E0 0630a0e1
	sub      r2, r6, #4               ; 0224B3E4 042046e2
	bl       Sub_022482F8             ; 0224B3E8 c2f3ffeb
	ldr      r0, [r4]                 ; 0224B3EC 000094e5
	add      r0, r0, #0x500           ; 0224B3F0 050c80e2
	ldrsh    r1, [r0, #0x20]          ; 0224B3F4 f012d0e1
	add      r1, r1, #1               ; 0224B3F8 011081e2
	strh     r1, [r0, #0x20]          ; 0224B3FC b012c0e1
	ldr      r1, [r4]                 ; 0224B400 001094e5
	add      r0, r1, #0x500           ; 0224B404 050c81e2
	ldrsh    r0, [r0, #0x20]          ; 0224B408 f002d0e1
	cmp      r0, #0xc                 ; 0224B40C 0c0050e3
	blt      Sub_0224C870             ; 0224B410 160500ba
	ldr      r0, [r1, #0x500]         ; 0224B414 000591e5
	add      r0, r0, #1               ; 0224B418 010080e2
	str      r0, [r1, #0x500]         ; 0224B41C 000581e5
	ldr      r0, [r4]                 ; 0224B420 000094e5
	add      r0, r0, #0x500           ; 0224B424 050c80e2
	strh     r6, [r0, #0x20]          ; 0224B428 b062c0e1
	b        Sub_0224C870             ; 0224B42C 0f0500ea
.loc_0224B430:
	ldrb     r0, [r1, #0x519]         ; 0224B430 1905d1e5
	bl       Sub_02250868             ; 0224B434 0b1500eb
	mul      r1, r0, sb               ; 0224B438 900901e0
	ldr      r2, [r4]                 ; 0224B43C 002094e5
	add      r3, r1, #8               ; 0224B440 083081e2
	ldrb     r0, [r2, #0x51e]         ; 0224B444 1e05d2e5
	add      r1, r0, #0xa             ; 0224B448 0a1080e2
	add      r1, r2, r1, lsl #3       ; 0224B44C 811182e0
	ldr      r1, [r1, #0x2fc]         ; 0224B450 fc1291e5
	cmp      r1, r3                   ; 0224B454 030051e1
	ble      Sub_0224B470             ; 0224B458 040000da
	.thumb
	movs     r0, #6                   ; 0224B45C 0620
.loc_0224B45E:
	b        .loc_0224B7A2            ; 0224B45E a0e1
	.word    0xE1A03002          ; 0224B460
	.word    0xE2491034          ; 0224B464
	.word    0xEBFFF3A2          ; 0224B468
	.word    0xEA0004FF          ; 0224B46C


Sub_0224B470::
; Uses multiply instructions
; arm at 0x0224B470, 0x26C bytes
; calls: Sub_022482F8, Sub_0224C870, Sub_02250868, Sub_02250924
; called from 1 known site(s)
	.arm
	ldrge    r0, [r2, #0x500]         ; 0224B470 000592a5
	addge    r0, r0, #1               ; 0224B474 010080a2
	strge    r0, [r2, #0x500]         ; 0224B478 000582a5
	bge      Sub_0224C870             ; 0224B47C fb0400aa
	mov      r2, r6                   ; 0224B480 0620a0e1
	mov      r3, r2                   ; 0224B484 0230a0e1
	mov      r1, fp                   ; 0224B488 0b10a0e1
	bl       Sub_022482F8             ; 0224B48C 99f3ffeb
	b        Sub_0224C870             ; 0224B490 f60400ea
.loc_0224B494:
	ldrb     r0, [r1, #0x51e]         ; 0224B494 1e05d1e5
	mov      r1, r6                   ; 0224B498 0610a0e1
	mov      r3, r6                   ; 0224B49C 0630a0e1
	mov      r2, fp                   ; 0224B4A0 0b20a0e1
	bl       Sub_022482F8             ; 0224B4A4 93f3ffeb
	ldr      r0, [r4]                 ; 0224B4A8 000094e5
	add      r0, r0, #0x500           ; 0224B4AC 050c80e2
	ldrsh    r1, [r0, #0x20]          ; 0224B4B0 f012d0e1
	add      r1, r1, #1               ; 0224B4B4 011081e2
	strh     r1, [r0, #0x20]          ; 0224B4B8 b012c0e1
	ldr      r1, [r4]                 ; 0224B4BC 001094e5
	add      r0, r1, #0x500           ; 0224B4C0 050c81e2
	ldrsh    r0, [r0, #0x20]          ; 0224B4C4 f002d0e1
	cmp      r0, #0xc                 ; 0224B4C8 0c0050e3
	blt      Sub_0224C870             ; 0224B4CC e70400ba
	str      sl, [r1, #0x500]         ; 0224B4D0 00a581e5
	ldr      r0, [r4]                 ; 0224B4D4 000094e5
	add      r0, r0, #0x500           ; 0224B4D8 050c80e2
	strh     r6, [r0, #0x20]          ; 0224B4DC b062c0e1
	ldr      sl, [r4]                 ; 0224B4E0 00a094e5
	add      r0, sl, #0x700           ; 0224B4E4 070c8ae2
	ldrsh    r1, [r0, #8]             ; 0224B4E8 f810d0e1
	ldrb     r0, [sl, #0x519]         ; 0224B4EC 1905dae5
	smulbb   r1, r1, r5               ; 0224B4F0 810561e1
	ldrb     sb, [r8, r1]             ; 0224B4F4 0190d8e7
	bl       Sub_02250868             ; 0224B4F8 da1400eb
	add      r1, sl, #0x700           ; 0224B4FC 071c8ae2
	ldrsh    r2, [r1, #8]             ; 0224B500 f820d1e1
	lsl      r1, r7, sb               ; 0224B504 1719a0e1
	smulbb   r2, r2, r5               ; 0224B508 820562e1
	strb     r0, [r8, r2]             ; 0224B50C 0200c8e7
	strb     r1, [sl, #0x519]         ; 0224B510 1915cae5
	ldr      r2, [r4]                 ; 0224B514 002094e5
	mov      r0, r6                   ; 0224B518 0600a0e1
	ldrb     r1, [r2, #0x518]         ; 0224B51C 1815d2e5
	b        .loc_0224C864            ; 0224B520 cf0400ea
.loc_0224B524:
	mov      r0, r6                   ; 0224B524 0600a0e1
	mov      r1, #5                   ; 0224B528 0510a0e3
	mov      r2, #0x3a                ; 0224B52C 3a20a0e3
	mov      r3, #0x64                ; 0224B530 6430a0e3
	str      r6, [sp]                 ; 0224B534 00608de5
	bl       Sub_0207FEC4             ; 0224B538 61d2f8eb
	str      r8, [sp]                 ; 0224B53C 00808de5
	stmib    sp, {r5, r6}             ; 0224B540 60008de9
	mov      r0, r6                   ; 0224B544 0600a0e1
	mov      r1, r6                   ; 0224B548 0610a0e1
	mov      r2, r6                   ; 0224B54C 0620a0e1
	mov      r3, r6                   ; 0224B550 0630a0e1
	bl       GfxDrawClipped           ; 0224B554 e6c7f8eb
	ldr      r1, [r4]                 ; 0224B558 001094e5
	ldr      r0, [r1, #0x504]         ; 0224B55C 040591e5
	tst      r0, #4                   ; 0224B560 040010e3
	beq      .loc_0224B59C            ; 0224B564 0c00000a
	add      r0, r1, #0x500           ; 0224B568 050c81e2
	ldrsh    r0, [r0, #0x42]          ; 0224B56C f204d0e1
	cmp      r0, #0                   ; 0224B570 000050e3
	beq      .loc_0224B58C            ; 0224B574 0400000a
	mov      r0, #0xec                ; 0224B578 ec00a0e3
	bl       Sub_020881FC             ; 0224B57C 1ef3f8eb
	ldr      r0, [r4]                 ; 0224B580 000094e5
	add      r0, r0, #0x500           ; 0224B584 050c80e2
	strh     r6, [r0, #0x42]          ; 0224B588 b264c0e1
.loc_0224B58C:
	ldr      r1, [r4]                 ; 0224B58C 001094e5
	ldr      r0, [r1, #0x504]         ; 0224B590 040591e5
	bic      r0, r0, #4               ; 0224B594 0400c0e3
	str      r0, [r1, #0x504]         ; 0224B598 040581e5
.loc_0224B59C:
	ldr      r0, [r4]                 ; 0224B59C 000094e5
	str      r6, [r0, #0x500]         ; 0224B5A0 006580e5
	ldr      r0, [r4]                 ; 0224B5A4 000094e5
	add      r0, r0, #0x500           ; 0224B5A8 050c80e2
	strh     r6, [r0, #0x22]          ; 0224B5AC b262c0e1
	ldr      r0, [r4]                 ; 0224B5B0 000094e5
	strb     r6, [r0, #0x519]         ; 0224B5B4 1965c0e5
	ldr      r0, [r4]                 ; 0224B5B8 000094e5
	add      r0, r0, #0x100           ; 0224B5BC 010c80e2
	strh     r7, [r0, #0xa8]          ; 0224B5C0 b87ac0e1
	b        Sub_0224C870             ; 0224B5C4 a90400ea
.loc_0224B5C8:
	add      r1, r1, #0x100           ; 0224B5C8 011c81e2
	add      r0, sp, #0x62            ; 0224B5CC 62008de2
	strh     r6, [r1, #0xa8]          ; 0224B5D0 b86ac1e1
	bl       Sub_02250924             ; 0224B5D4 d21400eb
	mov      r0, r6                   ; 0224B5D8 0600a0e1
	mov      r1, r6                   ; 0224B5DC 0610a0e1
	mov      r2, r6                   ; 0224B5E0 0620a0e1
	mov      r3, r6                   ; 0224B5E4 0630a0e1
	bl       Sub_0207FB50             ; 0224B5E8 58d1f8eb
	ldr      r0, [r4]                 ; 0224B5EC 000094e5
	add      r0, r0, #0x500           ; 0224B5F0 050c80e2
	ldrsh    r0, [r0, #0x42]          ; 0224B5F4 f204d0e1
	cmp      r0, #0                   ; 0224B5F8 000050e3
	bne      .loc_0224B614            ; 0224B5FC 0400001a
	mov      r0, #0xec                ; 0224B600 ec00a0e3
	bl       Thunk_02088128           ; 0224B604 c7f2f8eb
	ldr      r0, [r4]                 ; 0224B608 000094e5
	add      r0, r0, #0x500           ; 0224B60C 050c80e2
	strh     r7, [r0, #0x42]          ; 0224B610 b274c0e1
.loc_0224B614:
	ldr      r2, [r4]                 ; 0224B614 002094e5
	ldr      r1, [pc, #0x938]         ; 0224B618 38199fe5
	ldr      r0, [r2, #0x504]         ; 0224B61C 040592e5
	mov      r3, #2                   ; 0224B620 0230a0e3
	orr      r0, r0, #4               ; 0224B624 040080e3
	str      r0, [r2, #0x504]         ; 0224B628 040582e5
	ldr      r0, [r4]                 ; 0224B62C 000094e5
	mov      r2, #4                   ; 0224B630 0420a0e3
	str      r1, [r0, #0x500]         ; 0224B634 001580e5
	ldr      r0, [r4]                 ; 0224B638 000094e5
	mov      r1, #0x20                ; 0224B63C 2010a0e3
	strb     r7, [r0, #0x518]         ; 0224B640 1875c0e5
	ldr      r0, [r4]                 ; 0224B644 000094e5
	strb     r3, [r0, #0x519]         ; 0224B648 1935c0e5
	ldrsb    r0, [sp, #0x64]          ; 0224B64C d406dde1
	cmp      r0, #0                   ; 0224B650 000050e3
	ldrge    r0, [r4]                 ; 0224B654 000094a5
	strbge   r3, [r0, #0x519]         ; 0224B658 1935c0a5
	bge      .loc_0224B6AC            ; 0224B65C 120000aa
	ldrsb    r0, [sp, #0x63]          ; 0224B660 d306dde1
	cmp      r0, #0                   ; 0224B664 000050e3
	ldrge    r0, [r4]                 ; 0224B668 000094a5
	strbge   r7, [r0, #0x519]         ; 0224B66C 1975c0a5
	bge      .loc_0224B6AC            ; 0224B670 0d0000aa
	ldrsb    r0, [sp, #0x65]          ; 0224B674 d506dde1
	cmp      r0, #0                   ; 0224B678 000050e3
	ldrge    r0, [r4]                 ; 0224B67C 000094a5
	strbge   r8, [r0, #0x519]         ; 0224B680 1985c0a5
	bge      .loc_0224B6AC            ; 0224B684 080000aa
	ldrsb    r0, [sp, #0x62]          ; 0224B688 d206dde1
	cmp      r0, #0                   ; 0224B68C 000050e3
	ldrge    r0, [r4]                 ; 0224B690 000094a5
	strbge   r6, [r0, #0x519]         ; 0224B694 1965c0a5
	bge      .loc_0224B6AC            ; 0224B698 030000aa
	ldrsb    r0, [sp, #0x66]          ; 0224B69C d606dde1
	cmp      r0, #0                   ; 0224B6A0 000050e3
	ldrge    r0, [r4]                 ; 0224B6A4 000094a5
	strbge   r2, [r0, #0x519]         ; 0224B6A8 1925c0a5
.loc_0224B6AC:
	ldr      r0, [r4]                 ; 0224B6AC 000094e5
	mov      r5, #0                   ; 0224B6B0 0050a0e3
	add      r0, r0, #0x500           ; 0224B6B4 050c80e2
	strh     r5, [r0, #0x24]          ; 0224B6B8 b452c0e1
	str      r1, [sp]                 ; 0224B6BC 00108de5
	str      r1, [sp, #4]             ; 0224B6C0 04108de5
	mov      r0, r5                   ; 0224B6C4 0500a0e1
	mov      r1, r5                   ; 0224B6C8 0510a0e1
	mov      r2, r5                   ; 0224B6CC 0520a0e1
	mov      r3, r5                   ; 0224B6D0 0530a0e1
	str      r5, [sp, #8]             ; 0224B6D4 08508de5
	bl       GfxDrawClipped           ; 0224B6D8 85c7f8eb


Sub_0224B6DC::
; General logic (not yet identified)
; arm at 0x0224B6DC, 0xC0 bytes
; calls: Sub_0224B6DC, Sub_02250924
; called from 1 known site(s)
	.arm
	ldr      r2, [r4]                 ; 0224B6DC 002094e5
	ldrsb    r1, [sl, r5]             ; 0224B6E0 d5109ae1
	add      r0, r2, #0x700           ; 0224B6E4 070c82e2
	ldrsh    r0, [r0, #8]             ; 0224B6E8 f800d0e1
	cmp      r1, r0                   ; 0224B6EC 000051e1
	strbeq   r5, [r2, #0x519]         ; 0224B6F0 1955c205
	add      r5, r5, #1               ; 0224B6F4 015085e2
	cmp      r5, #8                   ; 0224B6F8 080055e3
	blt      Sub_0224B6DC             ; 0224B6FC f6ffffba
	mov      r0, #1                   ; 0224B700 0100a0e3
	b        .loc_0224B000            ; 0224B704 3dfeffea
.loc_0224B708:
	mov      r0, r6                   ; 0224B708 0600a0e1
	mov      r1, #5                   ; 0224B70C 0510a0e3
	mov      r2, #0x3a                ; 0224B710 3a20a0e3
	mov      r3, #0x64                ; 0224B714 6430a0e3
	str      r6, [sp]                 ; 0224B718 00608de5
	bl       Sub_0207FEC4             ; 0224B71C e8d1f8eb
	stm      sp, {r5, r8}             ; 0224B720 20018de8
	mov      r0, r6                   ; 0224B724 0600a0e1
	mov      r1, r6                   ; 0224B728 0610a0e1
	mov      r2, r6                   ; 0224B72C 0620a0e1
	mov      r3, r6                   ; 0224B730 0630a0e1
	str      r6, [sp, #8]             ; 0224B734 08608de5
	bl       GfxDrawClipped           ; 0224B738 6dc7f8eb
	ldr      r1, [r4]                 ; 0224B73C 001094e5
	ldr      r0, [r1, #0x504]         ; 0224B740 040591e5
	tst      r0, #4                   ; 0224B744 040010e3
	beq      .loc_0224B780            ; 0224B748 0c00000a
	add      r0, r1, #0x500           ; 0224B74C 050c81e2
	ldrsh    r0, [r0, #0x42]          ; 0224B750 f204d0e1
	cmp      r0, #0                   ; 0224B754 000050e3
	beq      .loc_0224B770            ; 0224B758 0400000a
	mov      r0, #0xec                ; 0224B75C ec00a0e3
	bl       Sub_020881FC             ; 0224B760 a5f2f8eb
	ldr      r0, [r4]                 ; 0224B764 000094e5
	add      r0, r0, #0x500           ; 0224B768 050c80e2
	strh     r6, [r0, #0x42]          ; 0224B76C b264c0e1
.loc_0224B770:
	ldr      r1, [r4]                 ; 0224B770 001094e5
	ldr      r0, [r1, #0x504]         ; 0224B774 040591e5
	bic      r0, r0, #4               ; 0224B778 0400c0e3
	str      r0, [r1, #0x504]         ; 0224B77C 040581e5
.loc_0224B780:
	b        .loc_0224B59C            ; 0224B780 85ffffea
.loc_0224B784:
	add      r0, sp, #0x62            ; 0224B784 62008de2
	bl       Sub_02250924             ; 0224B788 651400eb
	mov      fp, r6                   ; 0224B78C 06b0a0e1
	mov      r7, fp                   ; 0224B790 0b70a0e1
	mov      r8, fp                   ; 0224B794 0b80a0e1
	mvn      sb, #0                   ; 0224B798 0090e0e3


Sub_0224B79C::
; Uses multiply instructions
; arm at 0x0224B79C, 0x68 bytes
; calls: Sub_0223F3A4, Sub_0224B79C
; called from 1 known site(s)
	.arm
	mul      r1, r8, r5               ; 0224B79C 980501e0
	str      r6, [sp]                 ; 0224B7A0 00608de5
	str      r6, [sp, #4]             ; 0224B7A4 04608de5
	ldr      r0, [r4]                 ; 0224B7A8 000094e5
	add      r2, r1, #0x20            ; 0224B7AC 202081e2
	add      r0, r0, r8, lsl #3       ; 0224B7B0 880180e0
	ldr      r1, [r0, #0x300]         ; 0224B7B4 001390e5
	lsl      r0, r2, #0x10            ; 0224B7B8 0208a0e1
	sub      r1, r1, #0x18            ; 0224B7BC 181041e2
	lsl      r1, r1, #0x10            ; 0224B7C0 0118a0e1
	mov      r2, r5                   ; 0224B7C4 0520a0e1
	mov      r3, r5                   ; 0224B7C8 0530a0e1
	asr      r0, r0, #0x10            ; 0224B7CC 4008a0e1
	asr      r1, r1, #0x10            ; 0224B7D0 4118a0e1
	bl       Sub_0223F3A4             ; 0224B7D4 f2ceffeb
	cmp      r0, #0                   ; 0224B7D8 000050e3
	lslne    r0, r8, #0x10            ; 0224B7DC 0808a011
	add      r8, r8, #1               ; 0224B7E0 018088e2
	asrne    sb, r0, #0x10            ; 0224B7E4 4098a011
	cmp      r8, #5                   ; 0224B7E8 050058e3
	mov      sl, #0                   ; 0224B7EC 00a0a0e3
	blt      Sub_0224B79C             ; 0224B7F0 e9ffffba
	cmp      sb, #0                   ; 0224B7F4 000059e3
	mov      r4, #0x30                ; 0224B7F8 3040a0e3
	bge      .loc_0224B860            ; 0224B7FC 170000aa
	mov      r5, sl                   ; 0224B800 0a50a0e1


Sub_0224B804::
; Uses multiply instructions
; arm at 0x0224B804, 0xD8 bytes
; calls: Sub_0223F3A4, Sub_0224B804, BattleFindUnitIndex, Sub_0224B920
; called from 1 known site(s)
	.arm
	mul      r1, r5, r4               ; 0224B804 950401e0
	str      sl, [sp]                 ; 0224B808 00a08de5
	ldr      r0, [pc, #-0xc94]        ; 0224B80C 940c1fe5
	str      sl, [sp, #4]             ; 0224B810 04a08de5
	ldr      r0, [r0]                 ; 0224B814 000090e5
	add      r2, r1, #0x80            ; 0224B818 802081e2
	add      r0, r0, r5, lsl #3       ; 0224B81C 850180e0
	ldr      r1, [r0, #0x328]         ; 0224B820 281390e5
	lsl      r0, r2, #0x10            ; 0224B824 0208a0e1
	sub      r1, r1, #0x18            ; 0224B828 181041e2
	lsl      r1, r1, #0x10            ; 0224B82C 0118a0e1
	mov      r2, r4                   ; 0224B830 0420a0e1
	mov      r3, r4                   ; 0224B834 0430a0e1
	asr      r0, r0, #0x10            ; 0224B838 4008a0e1
	asr      r1, r1, #0x10            ; 0224B83C 4118a0e1
	bl       Sub_0223F3A4             ; 0224B840 d7ceffeb
	cmp      r0, #0                   ; 0224B844 000050e3
	addne    r0, r5, #5               ; 0224B848 05008512
	lslne    r0, r0, #0x10            ; 0224B84C 0008a011
	add      r5, r5, #1               ; 0224B850 015085e2
	asrne    sb, r0, #0x10            ; 0224B854 4098a011
	cmp      r5, #3                   ; 0224B858 030055e3
	blt      Sub_0224B804             ; 0224B85C e8ffffba
.loc_0224B860:
	cmn      sb, #1                   ; 0224B860 010079e3
	ldr      r1, [pc, #0x6f0]         ; 0224B864 f0169fe5
	mov      r6, #0x114               ; 0224B868 456fa0e3
	mov      r5, #1                   ; 0224B86C 0150a0e3
	ldr      r8, [pc, #-0xcf8]        ; 0224B870 f88c1fe5
	beq      Sub_0224B920             ; 0224B874 2900000a
	cmp      sb, #5                   ; 0224B878 050059e3
	bge      .loc_0224B8D4            ; 0224B87C 140000aa
	mov      r1, #0                   ; 0224B880 0010a0e3
	and      r0, sb, #0xff            ; 0224B884 ff0009e2
	bl       BattleFindUnitIndex      ; 0224B888 731300eb
	cmp      r0, #0                   ; 0224B88C 000050e3
	blt      Sub_0224B920             ; 0224B890 220000ba
	ldr      r0, [r8]                 ; 0224B894 000098e5
	ldrb     r0, [r0, #0x519]         ; 0224B898 1905d0e5
	cmp      r0, sb                   ; 0224B89C 090050e1
	addeq    r0, r7, #1               ; 0224B8A0 01008702
	lsleq    r0, r0, #0x10            ; 0224B8A4 0008a001
	asreq    r7, r0, #0x10            ; 0224B8A8 4078a001
	beq      .loc_0224B8B8            ; 0224B8AC 0100000a
	mov      r0, #0                   ; 0224B8B0 0000a0e3
	bl       Sub_0208C1D4             ; 0224B8B4 4602f9eb
.loc_0224B8B8:
	ldr      r0, [r8]                 ; 0224B8B8 000098e5
	strb     sb, [r0, #0x519]         ; 0224B8BC 1995c0e5
	ldr      r1, [r8]                 ; 0224B8C0 001098e5
	ldrb     r0, [r1, #0x518]         ; 0224B8C4 1805d1e5
	add      r0, r0, #1               ; 0224B8C8 010080e2
	strb     r0, [r1, #0x518]         ; 0224B8CC 1805c1e5
	b        Sub_0224B920             ; 0224B8D0 120000ea
.loc_0224B8D4:
	add      r2, sb, #0xb             ; 0224B8D4 0b2089e2
	mov      r3, #0                   ; 0224B8D8 0030a0e3


Sub_0224B8DC::
; Uses multiply instructions
; arm at 0x0224B8DC, 0x44 bytes
; calls: Sub_0224B8DC
; called from 1 known site(s)
	.arm
	mla      r0, r3, r6, r1           ; 0224B8DC 931620e0
	ldrsb    r0, [r0, #0x6e]          ; 0224B8E0 de06d0e1
	cmp      r2, r0                   ; 0224B8E4 000052e1
	bne      .loc_0224B914            ; 0224B8E8 0900001a
	ldr      r0, [r8]                 ; 0224B8EC 000098e5
	ldrb     r0, [r0, #0x519]         ; 0224B8F0 1905d0e5
	cmp      r0, sb                   ; 0224B8F4 090050e1
	addeq    r0, r7, #1               ; 0224B8F8 01008702
	lsleq    r0, r0, #0x10            ; 0224B8FC 0008a001
	asreq    r7, r0, #0x10            ; 0224B900 4078a001
	beq      .loc_0224B910            ; 0224B904 0100000a
	mov      r0, #0                   ; 0224B908 0000a0e3
	bl       Sub_0208C1D4             ; 0224B90C 3002f9eb
.loc_0224B910:
	b        .loc_0224B8B8            ; 0224B910 e8ffffea
.loc_0224B914:
	add      r3, r3, #1               ; 0224B914 013083e2
	cmp      r3, #6                   ; 0224B918 060053e3
	blt      Sub_0224B8DC             ; 0224B91C eeffffba


Sub_0224B920::
; General logic (not yet identified)
; arm at 0x0224B920, 0x80 bytes
; calls: Sub_0223F3A4
; called from 1 known site(s)
	.arm
	str      r5, [sp]                 ; 0224B920 00508de5
	mov      r4, #0                   ; 0224B924 0040a0e3
	mov      r0, #0xc0                ; 0224B928 c000a0e3
	mov      r1, #0xa8                ; 0224B92C a810a0e3
	mov      r2, #0x38                ; 0224B930 3820a0e3
	mov      r3, #0x10                ; 0224B934 1030a0e3
	str      r4, [sp, #4]             ; 0224B938 04408de5
	bl       Sub_0223F3A4             ; 0224B93C 98ceffeb
	cmp      r0, #0                   ; 0224B940 000050e3
	addne    r0, fp, #1               ; 0224B944 01008b12
	lslne    r0, r0, #0x10            ; 0224B948 0008a011
	asrne    fp, r0, #0x10            ; 0224B94C 40b8a011
	mov      sl, #4                   ; 0224B950 04a0a0e3
	ldr      sb, [pc, #0x600]         ; 0224B954 00969fe5
	add      r4, sp, #0x62            ; 0224B958 62408de2
	bl       Thunk_0207A3E0           ; 0224B95C 9fbaf8eb
	tst      r0, #0x20                ; 0224B960 200010e3
	beq      .loc_0224BA00            ; 0224B964 2500000a
	ldr      r1, [r8]                 ; 0224B968 001098e5
	ldrb     r0, [r1, #0x519]         ; 0224B96C 1905d1e5
	cmp      r0, #5                   ; 0224B970 050050e3
	addlo    r1, r1, #0x500           ; 0224B974 051c8132
	movlo    r0, #0                   ; 0224B978 0000a033
	strhlo   r0, [r1, #0x24]          ; 0224B97C b402c131
	addhs    r0, r1, #0x500           ; 0224B980 050c8122
	strhhs   r5, [r0, #0x24]          ; 0224B984 b452c021
	ldr      r2, [r8]                 ; 0224B988 002098e5
	add      r0, r2, #0x500           ; 0224B98C 050c82e2
	ldrsh    r1, [r0, #0x24]          ; 0224B990 f412d0e1
	ldrsb    r3, [r0, #0x19]          ; 0224B994 d931d0e1
	cmp      r1, #0                   ; 0224B998 000051e3
	bne      Sub_0224B9DC             ; 0224B99C 0e00001a


Sub_0224B9A0::
; General logic (not yet identified)
; arm at 0x0224B9A0, 0x3C bytes
; calls: Sub_0224B9A0
; called from 1 known site(s)
	.arm
	cmp      r3, #0                   ; 0224B9A0 000053e3
	beq      Sub_0224BDC4             ; 0224B9A4 0601000a
	sub      r0, r3, #1               ; 0224B9A8 010043e2
	lsl      r0, r0, #0x18            ; 0224B9AC 000ca0e1
	asr      r3, r0, #0x18            ; 0224B9B0 403ca0e1
	ldrsb    r0, [r4, r3]             ; 0224B9B4 d30094e1
	cmp      r0, #0                   ; 0224B9B8 000050e3
	blt      Sub_0224B9A0             ; 0224B9BC f7ffffba
.loc_0224B9C0:
	strb     r3, [r2, #0x519]         ; 0224B9C0 1935c2e5
.loc_0224B9C4:
	ldr      r2, [r8]                 ; 0224B9C4 002098e5
	mov      r0, #0                   ; 0224B9C8 0000a0e3
	ldrb     r1, [r2, #0x518]         ; 0224B9CC 1815d2e5
	add      r1, r1, #1               ; 0224B9D0 011081e2
	strb     r1, [r2, #0x518]         ; 0224B9D4 1815c2e5
.loc_0224B9D8:
	b        .loc_0224BDC0            ; 0224B9D8 f80000ea

