; unknown/unknown_022489AC.s  0x022489AC-0x0224F760  (unknown)
; Game/library logic not yet identified; grouped by address proximity. Categories are heuristic.

	.text


UnitPanelsUpdate::
; Uses multiply instructions
; Contains a loop
; arm at 0x022489AC, 0x3F3C bytes
; calls: UnitGetMood, Sub_0223F0E0, Sub_0223F138, UnitSub_0224C8E8, UnitSub_022482F8, BattleFindUnitIndex, UnitSub_0224CB5C, BattleGetTargets ...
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
.loc_02248A00:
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
	bl       UnitGetMood              ; 02248A48 9bd7ffeb
	ldr      r2, [r4]                 ; 02248A4C 002094e5
	mov      r1, r0                   ; 02248A50 0010a0e1
	add      r0, r2, #0x268           ; 02248A54 9a0f82e2
.loc_02248A58:
	add      r0, r0, r7, lsl #2       ; 02248A58 070180e0
	bl       Sub_020CA930             ; 02248A5C b307faeb
.loc_02248A60:
	add      r7, r7, #1               ; 02248A60 017087e2
	cmp      r7, #0x15                ; 02248A64 150057e3
	blt      .loc_02248A00            ; 02248A68 e4ffffba
.loc_02248A6C:
	ldr      r0, [r4]                 ; 02248A6C 000094e5
	ldr      r6, [pc, #0xdb8]         ; 02248A70 b86d9fe5
	ldr      r0, [r0, #0x504]         ; 02248A74 040590e5
	mov      r8, #0x114               ; 02248A78 458fa0e3
	tst      r0, #2                   ; 02248A7C 020010e3
	beq      .loc_02248AF8            ; 02248A80 1c00000a
	mov      r7, #0x15                ; 02248A84 1570a0e3
	mov      r5, #0xb                 ; 02248A88 0b50a0e3
.loc_02248A8C:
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
	bl       UnitGetMood              ; 02248AD4 78d7ffeb
	ldr      r2, [r4]                 ; 02248AD8 002094e5
	mov      r1, r0                   ; 02248ADC 0010a0e1
	add      r0, r2, #0x268           ; 02248AE0 9a0f82e2
.loc_02248AE4:
	add      r0, r0, r7, lsl #2       ; 02248AE4 070180e0
	bl       Sub_020CA930             ; 02248AE8 9007faeb
.loc_02248AEC:
	add      r7, r7, #1               ; 02248AEC 017087e2
	cmp      r7, #0x1a                ; 02248AF0 1a0057e3
	blt      .loc_02248A8C            ; 02248AF4 e4ffffba
.loc_02248AF8:
	ldr      r0, [r4]                 ; 02248AF8 000094e5
	ldr      r6, [pc, #0xd2c]         ; 02248AFC 2c6d9fe5
	ldr      r0, [r0, #0x504]         ; 02248B00 040590e5
	mov      r8, #0x114               ; 02248B04 458fa0e3
	tst      r0, #8                   ; 02248B08 080010e3
	beq      .loc_02248B84            ; 02248B0C 1c00000a
	mov      r7, #0x12                ; 02248B10 1270a0e3
	mov      r5, #0xb                 ; 02248B14 0b50a0e3
.loc_02248B18:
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
	bl       UnitGetMood              ; 02248B60 55d7ffeb
	ldr      r2, [r4]                 ; 02248B64 002094e5
	mov      r1, r0                   ; 02248B68 0010a0e1
	add      r0, r2, #0x268           ; 02248B6C 9a0f82e2
.loc_02248B70:
	add      r0, r0, r7, lsl #2       ; 02248B70 070180e0
	bl       Sub_020CA930             ; 02248B74 6d07faeb
.loc_02248B78:
	add      r7, r7, #1               ; 02248B78 017087e2
	cmp      r7, #0x18                ; 02248B7C 180057e3
	blt      .loc_02248B18            ; 02248B80 e4ffffba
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
	b        .loc_0224A754            ; 02248BE0 db0600ea
.loc_02248BE4:
	cmp      r0, #0x65                ; 02248BE4 650050e3
	bgt      .loc_0224A754            ; 02248BE8 d90600ca
	cmp      r0, #0x64                ; 02248BEC 640050e3
	blt      .loc_0224A754            ; 02248BF0 d70600ba
	beq      .loc_02248CF8            ; 02248BF4 3f00000a
	cmp      r0, #0x65                ; 02248BF8 650050e3
	beq      .loc_0224913C            ; 02248BFC 4e01000a
	b        .loc_0224A754            ; 02248C00 d30600ea
.loc_02248C04:
	ldr      r2, [pc, #0xc30]         ; 02248C04 302c9fe5
	cmp      r0, r2                   ; 02248C08 020050e1
	bgt      .loc_02248C24            ; 02248C0C 040000ca
	movge    r6, sl                   ; 02248C10 0a60a0a1
	bge      .loc_022497B0            ; 02248C14 e50200aa
	cmp      r0, #0x12c               ; 02248C18 4b0f50e3
	beq      .loc_022493BC            ; 02248C1C e601000a
	b        .loc_0224A754            ; 02248C20 cb0600ea
.loc_02248C24:
	cmp      r0, #0x190               ; 02248C24 190e50e3
	beq      .loc_02249864            ; 02248C28 0d03000a
	b        .loc_0224A754            ; 02248C2C c80600ea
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
	b        .loc_0224A754            ; 02248C68 b90600ea
.loc_02248C6C:
	sub      r1, r2, #0x63            ; 02248C6C 631042e2
	cmp      r0, r1                   ; 02248C70 010050e1
	beq      .loc_0224A4D0            ; 02248C74 1506000a
	b        .loc_0224A754            ; 02248C78 b50600ea
.loc_02248C7C:
	add      r3, r2, #0xc8            ; 02248C7C c83082e2
	cmp      r0, r3                   ; 02248C80 030050e1
	mov      r6, #0x1f4               ; 02248C84 7d6fa0e3
	ldr      r5, [pc, #0xba0]         ; 02248C88 a05b9fe5
	bgt      .loc_02248CA0            ; 02248C8C 030000ca
	add      r2, r2, #0xc8            ; 02248C90 c82082e2
	cmp      r0, r2                   ; 02248C94 020050e1
	bge      .loc_02249AB4            ; 02248C98 850300aa
	b        .loc_0224A754            ; 02248C9C ac0600ea
.loc_02248CA0:
	add      r3, r2, #0xcb            ; 02248CA0 cb3082e2
	cmp      r0, r3                   ; 02248CA4 030050e1
	bgt      .loc_0224A754            ; 02248CA8 a90600ca
	add      r3, r2, #0xc9            ; 02248CAC c93082e2
	cmp      r0, r3                   ; 02248CB0 030050e1
	blt      .loc_0224A754            ; 02248CB4 a60600ba
	beq      .loc_02249C3C            ; 02248CB8 df03000a
	add      r3, r2, #0xca            ; 02248CBC ca3082e2
	cmp      r0, r3                   ; 02248CC0 030050e1
	beq      .loc_02249FD0            ; 02248CC4 c104000a
	add      r2, r2, #0xcb            ; 02248CC8 cb2082e2
	cmp      r0, r2                   ; 02248CCC 020050e1
	beq      .loc_02249FF4            ; 02248CD0 c704000a
	b        .loc_0224A754            ; 02248CD4 9e0600ea
.loc_02248CD8:
	mov      r1, #0                   ; 02248CD8 0010a0e3
.loc_02248CDC:
	ldr      r0, [r4]                 ; 02248CDC 000094e5
	add      r0, r0, r1, lsl #2       ; 02248CE0 010180e0
	add      r1, r1, #1               ; 02248CE4 011081e2
	str      r2, [r0, #0x460]         ; 02248CE8 602480e5
	cmp      r1, #8                   ; 02248CEC 080051e3
	blt      .loc_02248CDC            ; 02248CF0 f9ffffba
	b        .loc_0224A754            ; 02248CF4 960600ea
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
.loc_02248D20:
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
	blt      .loc_02248D20            ; 02248D78 e8ffffba
	ldr      r4, [pc, #0xab0]         ; 02248D7C b04a9fe5
	ldr      r5, [pc, #0xac0]         ; 02248D80 c05a9fe5
	add      sb, sp, #0x6c            ; 02248D84 6c908de2
	mov      r7, #3                   ; 02248D88 0370a0e3
	mov      fp, #1                   ; 02248D8C 01b0a0e3
	mov      r6, #0                   ; 02248D90 0060a0e3
	mov      sl, #0xa                 ; 02248D94 0aa0a0e3
	mov      r8, #0x68                ; 02248D98 6880a0e3
.loc_02248D9C:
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
	blt      .loc_02248D9C            ; 02248DF8 e7ffffba
	ldr      r7, [pc, #0xa2c]         ; 02248DFC 2c7a9fe5
	add      r6, sp, #0x6c            ; 02248E00 6c608de2
	mov      r5, #0x67                ; 02248E04 6750a0e3
	mov      fp, #3                   ; 02248E08 03b0a0e3
	mov      r4, #0x114               ; 02248E0C 454fa0e3
	mov      sl, #0x12                ; 02248E10 12a0a0e3
.loc_02248E14:
	ldr      r0, [pc, #0xa18]         ; 02248E14 180a9fe5
	ldr      sb, [r0]                 ; 02248E18 009090e5
	add      r0, sb, sl, lsl #3       ; 02248E1C 8a0189e0
	ldr      r8, [r0, #0x2fc]         ; 02248E20 fc8290e5
	cmp      r8, #0                   ; 02248E24 000058e3
	beq      .loc_02248E88            ; 02248E28 1600000a
	add      r0, sb, sl               ; 02248E2C 0a0089e0
	ldrb     r1, [r0, #0x4e2]         ; 02248E30 e214d0e5
	mla      r0, r1, r4, r7           ; 02248E34 917420e0
	bl       UnitGetMood              ; 02248E38 9fd6ffeb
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
	blt      .loc_02248E14            ; 02248E90 dfffffba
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
.loc_02248EC8:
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
	blt      .loc_02248EC8            ; 02248F4C ddffffba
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
.loc_02248FC4:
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
	blt      .loc_02248FC4            ; 02249084 ceffffba
	mov      r7, #0                   ; 02249088 0070a0e3
	ldr      r6, [pc, #0x79c]         ; 0224908C 9c679fe5
	ldr      r5, [pc, #0x79c]         ; 02249090 9c579fe5
	; ptr 0x0225F428
	ldr      fp, [pc, #0x7bc]         ; 02249094 bcb79fe5
	mov      sb, #0x64                ; 02249098 6490a0e3
	mov      r8, #3                   ; 0224909C 0380a0e3
	mov      r4, #0x114               ; 022490A0 454fa0e3
	mov      sl, r7                   ; 022490A4 07a0a0e1
.loc_022490A8:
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
	blt      .loc_022490A8            ; 02249124 dfffffba
	ldr      r1, [r0]                 ; 02249128 001090e5
	ldr      r0, [r1, #0x504]         ; 0224912C 040591e5
	orr      r0, r0, #1               ; 02249130 010080e3
.loc_02249134:
	str      r0, [r1, #0x504]         ; 02249134 040581e5
	b        .loc_0224A754            ; 02249138 850500ea
.loc_0224913C:
	bl       UnitSub_0224C8E8         ; 0224913C e90d00eb
	mov      r5, #0                   ; 02249140 0050a0e3
.loc_02249144:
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
	blt      .loc_02249144            ; 0224917C f0ffffba
	mov      r6, #0                   ; 02249180 0060a0e3
	mvn      r5, #7                   ; 02249184 0750e0e3
.loc_02249188:
	lsl      r0, r6, #0x10            ; 02249188 0608a0e1
	mov      r1, sb                   ; 0224918C 0910a0e1
	mov      r2, r5                   ; 02249190 0520a0e1
	mov      r3, sb                   ; 02249194 0930a0e1
	asr      r0, r0, #0x10            ; 02249198 4008a0e1
	bl       UnitSub_022482F8         ; 0224919C 55fcffeb
	add      r6, r6, #1               ; 022491A0 016086e2
	cmp      r6, #3                   ; 022491A4 030056e3
	blt      .loc_02249188            ; 022491A8 f6ffffba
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
	b        .loc_0224A754            ; 022491D0 5f0500ea
.loc_022491D4:
	ldr      r0, [r1, #0x504]         ; 022491D4 040591e5
	tst      r0, #1                   ; 022491D8 010010e3
	addeq    sp, sp, #0x90            ; 022491DC 90d08d02
	streq    sb, [r1, #0x4fc]         ; 022491E0 fc948105
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 022491E4 f88fbd08
	mov      r5, #0                   ; 022491E8 0050a0e3
.loc_022491EC:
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
	blt      .loc_022491EC            ; 02249224 f0ffffba
	mov      r6, #0                   ; 02249228 0060a0e3
	mov      r5, r6                   ; 0224922C 0650a0e1
.loc_02249230:
	lsl      r0, r6, #0x10            ; 02249230 0608a0e1
	mov      r1, r5                   ; 02249234 0510a0e1
	mov      r2, sl                   ; 02249238 0a20a0e1
	mov      r3, r5                   ; 0224923C 0530a0e1
	asr      r0, r0, #0x10            ; 02249240 4008a0e1
	bl       UnitSub_022482F8         ; 02249244 2bfcffeb
	add      r6, r6, #1               ; 02249248 016086e2
	cmp      r6, #3                   ; 0224924C 030056e3
	blt      .loc_02249230            ; 02249250 f6ffffba
	ldr      r1, [r4]                 ; 02249254 001094e5
	ldr      r0, [r1, #0x300]         ; 02249258 000391e5
	cmp      r0, #0x100               ; 0224925C 010c50e3
	blt      .loc_0224A754            ; 02249260 3b0500ba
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
.loc_022492BC:
	ldr      r1, [r4]                 ; 022492BC 001094e5
	add      r1, r1, r5, lsl #3       ; 022492C0 851181e0
	str      r0, [r1, #0x300]         ; 022492C4 000381e5
	ldr      r1, [r4]                 ; 022492C8 001094e5
	add      r2, r1, r5, lsl #3       ; 022492CC 852181e0
	ldr      r1, [r2, #0x300]         ; 022492D0 001392e5
	add      r5, r5, #1               ; 022492D4 015085e2
	str      r1, [r2, #0x2fc]         ; 022492D8 fc1282e5
	cmp      r5, #5                   ; 022492DC 050055e3
	blt      .loc_022492BC            ; 022492E0 f5ffffba
	ldr      r1, [pc, #0x548]         ; 022492E4 48159fe5
	mov      r4, #0                   ; 022492E8 0040a0e3
.loc_022492EC:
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
	blt      .loc_022492EC            ; 02249348 e7ffffba
	ldr      r5, [pc, #0x4e0]         ; 0224934C e0549fe5
.loc_02249350:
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
	blt      .loc_02249350            ; 02249388 f0ffffba
	mov      r4, #0                   ; 0224938C 0040a0e3
.loc_02249390:
	ldr      r0, [r5]                 ; 02249390 000095e5
	add      r0, r0, #0x248           ; 02249394 920f80e2
	add      r0, r0, r4, lsl #2       ; 02249398 040180e0
	bl       Sub_020CA9D4             ; 0224939C 8c05faeb
	add      r4, r4, #1               ; 022493A0 014084e2
	cmp      r4, #3                   ; 022493A4 030054e3
	blt      .loc_02249390            ; 022493A8 f8ffffba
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
.loc_022493E4:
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
	blt      .loc_022493E4            ; 0224943C e8ffffba
	ldr      r7, [pc, #0x414]         ; 02249440 14749fe5
	ldr      fp, [pc, #0x3e4]         ; 02249444 e4b39fe5
	ldr      r4, [pc, #0x3e4]         ; 02249448 e4439fe5
	add      r6, sp, #0x6c            ; 0224944C 6c608de2
	mov      r5, #0                   ; 02249450 0050a0e3
	mov      sl, #0xd                 ; 02249454 0da0a0e3
	sub      r8, r7, #1               ; 02249458 018047e2
.loc_0224945C:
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
	blt      .loc_0224945C            ; 022494F4 d8ffffba
	ldr      r7, [pc, #0x330]         ; 022494F8 30739fe5
	ldr      r4, [pc, #0x330]         ; 022494FC 30439fe5
	add      r6, sp, #0x6c            ; 02249500 6c608de2
	mov      fp, #0x114               ; 02249504 45bfa0e3
	mov      r5, #0                   ; 02249508 0050a0e3
	mov      sl, #0x15                ; 0224950C 15a0a0e3
.loc_02249510:
	ldr      sb, [r4]                 ; 02249510 009094e5
	add      r0, sb, sl, lsl #3       ; 02249514 8a0189e0
	ldr      r8, [r0, #0x2fc]         ; 02249518 fc8290e5
	cmp      r8, #0                   ; 0224951C 000058e3
	beq      .loc_02249578            ; 02249520 1400000a
	add      r0, sb, sl               ; 02249524 0a0089e0
	ldrb     r1, [r0, #0x4e2]         ; 02249528 e214d0e5
	mla      r0, r1, fp, r7           ; 0224952C 917b20e0
	bl       UnitGetMood              ; 02249530 e1d4ffeb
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
	blt      .loc_02249510            ; 02249580 e2ffffba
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
.loc_022495B8:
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
	blt      .loc_022495B8            ; 0224963C ddffffba
	mov      r8, #0                   ; 02249640 0080a0e3
	ldr      r4, [pc, #0x1e4]         ; 02249644 e4419fe5
	ldr      r7, [pc, #0x1e4]         ; 02249648 e4719fe5
	mov      sl, #0x64                ; 0224964C 64a0a0e3
	mov      sb, #3                   ; 02249650 0390a0e3
	mov      r6, #0x114               ; 02249654 456fa0e3
	mov      r5, r8                   ; 02249658 0850a0e1
.loc_0224965C:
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
	blt      .loc_0224965C            ; 022496FC d6ffffba
	mov      r7, #0                   ; 02249700 0070a0e3
	ldr      r6, [pc, #0x124]         ; 02249704 24619fe5
	ldr      r5, [pc, #0x124]         ; 02249708 24519fe5
	; ptr 0x0225F42C
	ldr      fp, [pc, #0x14c]         ; 0224970C 4cb19fe5
	mov      sb, #0x64                ; 02249710 6490a0e3
	mov      r8, #3                   ; 02249714 0380a0e3
	mov      r4, #0x114               ; 02249718 454fa0e3
	mov      sl, r7                   ; 0224971C 07a0a0e1
.loc_02249720:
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
	blt      .loc_02249720            ; 0224979C dfffffba
	ldr      r1, [r0]                 ; 022497A0 001090e5
	ldr      r0, [r1, #0x504]         ; 022497A4 040591e5
	orr      r0, r0, #2               ; 022497A8 020080e3
	b        .loc_02249134            ; 022497AC 60feffea
.loc_022497B0:
	bl       UnitSub_0224C8E8         ; 022497B0 4c0c00eb
.loc_022497B4:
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
	blt      .loc_022497B4            ; 022497EC f0ffffba
	mov      r5, #0                   ; 022497F0 0050a0e3
.loc_022497F4:
	lsl      r0, r5, #0x10            ; 022497F4 0508a0e1
	mov      r1, sb                   ; 022497F8 0910a0e1
	mov      r2, r6                   ; 022497FC 0620a0e1
	mov      r3, r7                   ; 02249800 0730a0e1
	asr      r0, r0, #0x10            ; 02249804 4008a0e1
	bl       UnitSub_022482F8         ; 02249808 bafaffeb
	add      r5, r5, #1               ; 0224980C 015085e2
	cmp      r5, #5                   ; 02249810 050055e3
	blt      .loc_022497F4            ; 02249814 f6ffffba
	ldr      r1, [r4]                 ; 02249818 001094e5
	ldr      r0, [r1, #0x328]         ; 0224981C 280391e5
	cmp      r0, #0x30                ; 02249820 300050e3
	movge    r0, #0x258               ; 02249824 960fa0a3
	strge    r0, [r1, #0x4fc]         ; 02249828 fc0481a5
	b        .loc_0224A754            ; 0224982C c80300ea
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
.loc_02249878:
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
	blt      .loc_02249878            ; 022498B0 f0ffffba
	mov      r8, #0                   ; 022498B4 0080a0e3
	mov      r5, r8                   ; 022498B8 0850a0e1
	mvn      r6, #7                   ; 022498BC 0760e0e3
.loc_022498C0:
	lsl      r0, r8, #0x10            ; 022498C0 0808a0e1
	mov      r1, r5                   ; 022498C4 0510a0e1
	mov      r2, r6                   ; 022498C8 0620a0e1
	mov      r3, r7                   ; 022498CC 0730a0e1
	asr      r0, r0, #0x10            ; 022498D0 4008a0e1
	bl       UnitSub_022482F8         ; 022498D4 87faffeb
	add      r8, r8, #1               ; 022498D8 018088e2
	cmp      r8, #5                   ; 022498DC 050058e3
	blt      .loc_022498C0            ; 022498E0 f6ffffba
	ldr      r1, [r4]                 ; 022498E4 001094e5
	ldr      r0, [r1, #0x328]         ; 022498E8 280391e5
	cmn      r0, #0x10                ; 022498EC 100070e3
	bgt      .loc_0224A754            ; 022498F0 970300ca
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
.loc_0224994C:
	ldr      r1, [r4]                 ; 0224994C 001094e5
	add      r1, r1, r5, lsl #3       ; 02249950 851181e0
	str      r0, [r1, #0x328]         ; 02249954 280381e5
	ldr      r1, [r4]                 ; 02249958 001094e5
	add      r2, r1, r5, lsl #3       ; 0224995C 852181e0
	ldr      r1, [r2, #0x328]         ; 02249960 281392e5
	add      r5, r5, #1               ; 02249964 015085e2
	str      r1, [r2, #0x324]         ; 02249968 241382e5
	cmp      r5, #5                   ; 0224996C 050055e3
	blt      .loc_0224994C            ; 02249970 f5ffffba
	ldr      r1, [pc, #-0x148]        ; 02249974 48111fe5
	mov      r4, #0                   ; 02249978 0040a0e3
.loc_0224997C:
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
	blt      .loc_0224997C            ; 022499D8 e7ffffba
	ldr      r5, [pc, #-0x1b0]        ; 022499DC b0511fe5
.loc_022499E0:
	ldr      r0, [r5]                 ; 022499E0 000095e5
	add      r1, r4, #6               ; 022499E4 061084e2
	add      r0, r0, #0x24            ; 022499E8 240080e2
	add      r0, r0, #0x400           ; 022499EC 010b80e2
	add      r0, r0, r1, lsl #2       ; 022499F0 010180e0
	bl       Sub_020CA9B0             ; 022499F4 ed03faeb
	add      r4, r4, #1               ; 022499F8 014084e2
	cmp      r4, #5                   ; 022499FC 050054e3
	blt      .loc_022499E0            ; 02249A00 f6ffffba
	mov      r4, #3                   ; 02249A04 0340a0e3
.loc_02249A08:
	ldr      r0, [r5]                 ; 02249A08 000095e5
	add      r0, r0, #0x248           ; 02249A0C 920f80e2
	add      r0, r0, r4, lsl #2       ; 02249A10 040180e0
	bl       Sub_020CA9D4             ; 02249A14 ee03faeb
	add      r4, r4, #1               ; 02249A18 014084e2
	cmp      r4, #8                   ; 02249A1C 080054e3
	blt      .loc_02249A08            ; 02249A20 f8ffffba
	ldr      r1, [r5]                 ; 02249A24 001095e5
	ldr      r0, [r1, #0x504]         ; 02249A28 040591e5
	bic      r0, r0, #2               ; 02249A2C 0200c0e3
	b        .loc_02249134            ; 02249A30 bffdffea
.loc_02249A34:
	bl       UnitSub_0224C8E8         ; 02249A34 ab0b00eb
	mov      r5, #0                   ; 02249A38 0050a0e3
.loc_02249A3C:
	ldr      r0, [r4]                 ; 02249A3C 000094e5
	add      r0, r0, r5, lsl #2       ; 02249A40 050180e0
	ldr      r0, [r0, #0x460]         ; 02249A44 600490e5
	cmp      r0, #0                   ; 02249A48 000050e3
	blt      .loc_02249A68            ; 02249A4C 050000ba
	lsl      r0, r5, #0x10            ; 02249A50 0508a0e1
	mov      r1, sb                   ; 02249A54 0910a0e1
	mov      r2, sb                   ; 02249A58 0920a0e1
	mov      r3, sb                   ; 02249A5C 0930a0e1
	asr      r0, r0, #0x10            ; 02249A60 4008a0e1
	bl       UnitSub_022482F8         ; 02249A64 23faffeb
.loc_02249A68:
	add      r5, r5, #1               ; 02249A68 015085e2
	cmp      r5, #3                   ; 02249A6C 030055e3
	blt      .loc_02249A3C            ; 02249A70 f1ffffba
	mov      r5, #0                   ; 02249A74 0050a0e3
.loc_02249A78:
	ldr      r0, [r4]                 ; 02249A78 000094e5
	add      r0, r0, r5, lsl #2       ; 02249A7C 050180e0
	ldr      r0, [r0, #0x46c]         ; 02249A80 6c0490e5
	cmp      r0, #0                   ; 02249A84 000050e3
	blt      .loc_02249AA4            ; 02249A88 050000ba
	lsl      r0, r5, #0x10            ; 02249A8C 0508a0e1
	mov      r1, sb                   ; 02249A90 0910a0e1
	mov      r2, sb                   ; 02249A94 0920a0e1
	mov      r3, r7                   ; 02249A98 0730a0e1
	asr      r0, r0, #0x10            ; 02249A9C 4008a0e1
	bl       UnitSub_022482F8         ; 02249AA0 14faffeb
.loc_02249AA4:
	add      r5, r5, #1               ; 02249AA4 015085e2
	cmp      r5, #5                   ; 02249AA8 050055e3
	blt      .loc_02249A78            ; 02249AAC f1ffffba
	b        .loc_0224A754            ; 02249AB0 270300ea
.loc_02249AB4:
	add      r0, r1, #0x500           ; 02249AB4 050c81e2
	ldrsh    r0, [r0, #0x34]          ; 02249AB8 f403d0e1
	mov      r6, #0                   ; 02249ABC 0060a0e3
	mov      r1, r6                   ; 02249AC0 0610a0e1
	and      r0, r0, #0xff            ; 02249AC4 ff0000e2
	bl       BattleFindUnitIndex      ; 02249AC8 e31a00eb
	mov      r8, r0                   ; 02249ACC 0080a0e1
	smlabb   sb, r8, sl, r5           ; 02249AD0 885a09e1
.loc_02249AD4:
	ldr      r1, [r4]                 ; 02249AD4 001094e5
	add      r0, r1, r6               ; 02249AD8 060081e0
	ldrb     r0, [r0, #0x4f4]         ; 02249ADC f404d0e5
	cmp      r8, r0                   ; 02249AE0 000058e1
	bne      .loc_02249C2C            ; 02249AE4 5000001a
	add      r0, r1, #0x500           ; 02249AE8 050c81e2
	strh     r6, [r0, #0x38]          ; 02249AEC b863c0e1
	ldr      r0, [r4]                 ; 02249AF0 000094e5
	mov      r7, #0                   ; 02249AF4 0070a0e3
	add      r0, r0, #0x500           ; 02249AF8 050c80e2
	ldrsh    r0, [r0, #0x38]          ; 02249AFC f803d0e1
	mov      r1, r7                   ; 02249B00 0710a0e1
	mov      r3, r7                   ; 02249B04 0730a0e1
	mov      r2, #8                   ; 02249B08 0820a0e3
	bl       UnitSub_022482F8         ; 02249B0C f9f9ffeb
	ldr      r1, [r4]                 ; 02249B10 001094e5
	add      r0, r1, #0x500           ; 02249B14 050c81e2
	ldrsh    r2, [r0, #0x38]          ; 02249B18 f823d0e1
	add      r0, r1, r2, lsl #3       ; 02249B1C 820181e0
	ldr      r0, [r0, #0x350]         ; 02249B20 500390e5
	cmp      r0, #0x100               ; 02249B24 010c50e3
	blt      .loc_02249C2C            ; 02249B28 3f0000ba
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
.loc_02249BE0:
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
	blt      .loc_02249BE0            ; 02249C10 f2ffffba
	ldr      r1, [r0]                 ; 02249C14 001090e5
	ldr      r0, [r1, #0x4fc]         ; 02249C18 fc0491e5
	cmp      r0, #0x1f4               ; 02249C1C 7d0f50e3
	addeq    r0, r1, #0x500           ; 02249C20 050c8102
	ldrsheq  r0, [r0, #0x36]          ; 02249C24 f603d001
	strbeq   r0, [sb, #0x6e]          ; 02249C28 6e00c905
.loc_02249C2C:
	add      r6, r6, #1               ; 02249C2C 016086e2
	cmp      r6, #3                   ; 02249C30 030056e3
	blt      .loc_02249AD4            ; 02249C34 a6ffffba
	b        .loc_0224A754            ; 02249C38 c50200ea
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
.loc_02249C60:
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
	bl       UnitGetMood              ; 02249D38 dfd2ffeb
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
	b        .loc_0224A754            ; 02249FB4 e60100ea
.loc_02249FB8:
	add      r1, r6, #1               ; 02249FB8 011086e2
	lsl      r1, r1, #0x18            ; 02249FBC 011ca0e1
	asr      r6, r1, #0x18            ; 02249FC0 416ca0e1
	cmp      r6, #6                   ; 02249FC4 060056e3
	blt      .loc_02249C60            ; 02249FC8 24ffffba
	b        .loc_0224A754            ; 02249FCC e00100ea
.loc_02249FD0:
	add      r0, r1, #0x500           ; 02249FD0 050c81e2
	ldrsh    r0, [r0, #0x38]          ; 02249FD4 f803d0e1
	bl       UnitSub_0224CB5C         ; 02249FD8 df0a00eb
	bl       UnitSub_0224C8E8         ; 02249FDC 410a00eb
	ldr      r1, [r4]                 ; 02249FE0 001094e5
	ldr      r0, [r1, #0x4fc]         ; 02249FE4 fc0491e5
	add      r0, r0, #1               ; 02249FE8 010080e2
	str      r0, [r1, #0x4fc]         ; 02249FEC fc0481e5
	b        .loc_0224A754            ; 02249FF0 d70100ea
.loc_02249FF4:
	add      r0, r1, #0x500           ; 02249FF4 050c81e2
	ldrsh    r0, [r0, #0x38]          ; 02249FF8 f803d0e1
	mov      r1, #0                   ; 02249FFC 0010a0e3
	mov      r3, r1                   ; 0224A000 0130a0e1
	sub      r2, r1, #8               ; 0224A004 082041e2
	bl       UnitSub_022482F8         ; 0224A008 baf8ffeb
	ldr      r1, [r4]                 ; 0224A00C 001094e5
	add      r0, r1, #0x500           ; 0224A010 050c81e2
	ldrsh    r0, [r0, #0x38]          ; 0224A014 f803d0e1
	add      r0, r0, #0xa             ; 0224A018 0a0080e2
	add      r0, r1, r0, lsl #3       ; 0224A01C 800181e0
	ldr      r0, [r0, #0x300]         ; 0224A020 000390e5
	cmp      r0, #0xb8                ; 0224A024 b80050e3
	strle    r6, [r1, #0x4fc]         ; 0224A028 fc6481d5
	b        .loc_0224A754            ; 0224A02C c80100ea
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
.loc_0224A058:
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
	blt      .loc_0224A058            ; 0224A0B0 e8ffffba
	ldr      r4, [pc, #-0x888]        ; 0224A0B4 88481fe5
	ldr      r5, [pc, #-0x878]        ; 0224A0B8 78581fe5
	add      sb, sp, #0x6c            ; 0224A0BC 6c908de2
	mov      r7, #3                   ; 0224A0C0 0370a0e3
	mov      fp, #1                   ; 0224A0C4 01b0a0e3
	mov      r6, #0                   ; 0224A0C8 0060a0e3
	mov      sl, #0xa                 ; 0224A0CC 0aa0a0e3
	mov      r8, #0x68                ; 0224A0D0 6880a0e3
.loc_0224A0D4:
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
	blt      .loc_0224A0D4            ; 0224A130 e7ffffba
	ldr      r7, [pc, #-0x90c]        ; 0224A134 0c791fe5
	add      r6, sp, #0x6c            ; 0224A138 6c608de2
	mov      r5, #0x67                ; 0224A13C 6750a0e3
	mov      fp, #3                   ; 0224A140 03b0a0e3
	mov      r4, #0x114               ; 0224A144 454fa0e3
	mov      sl, #0x12                ; 0224A148 12a0a0e3
.loc_0224A14C:
	ldr      r0, [pc, #-0x920]        ; 0224A14C 20091fe5
	ldr      sb, [r0]                 ; 0224A150 009090e5
	add      r0, sb, sl, lsl #3       ; 0224A154 8a0189e0
	ldr      r8, [r0, #0x2fc]         ; 0224A158 fc8290e5
	cmp      r8, #0                   ; 0224A15C 000058e3
	beq      .loc_0224A1C0            ; 0224A160 1600000a
	add      r0, sb, sl               ; 0224A164 0a0089e0
	ldrb     r1, [r0, #0x4e2]         ; 0224A168 e214d0e5
	mla      r0, r1, r4, r7           ; 0224A16C 917420e0
	bl       UnitGetMood              ; 0224A170 d1d1ffeb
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
	blt      .loc_0224A14C            ; 0224A1C8 dfffffba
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
.loc_0224A200:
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
	blt      .loc_0224A200            ; 0224A288 dcffffba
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
.loc_0224A354:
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
	blt      .loc_0224A354            ; 0224A41C ccffffba
	mov      r7, #0                   ; 0224A420 0070a0e3
	ldr      r6, [pc, #-0xbfc]        ; 0224A424 fc6b1fe5
	ldr      r5, [pc, #-0xbfc]        ; 0224A428 fc5b1fe5
	; ptr 0x0225F434
	ldr      fp, [pc, #0x740]         ; 0224A42C 40b79fe5
	mov      sb, #0x64                ; 0224A430 6490a0e3
	mov      r8, #3                   ; 0224A434 0380a0e3
	mov      r4, #0x114               ; 0224A438 454fa0e3
	mov      sl, r7                   ; 0224A43C 07a0a0e1
.loc_0224A440:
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
	blt      .loc_0224A440            ; 0224A4BC dfffffba
	ldr      r1, [r0]                 ; 0224A4C0 001090e5
	ldr      r0, [r1, #0x504]         ; 0224A4C4 040591e5
	orr      r0, r0, #8               ; 0224A4C8 080080e3
	b        .loc_02249134            ; 0224A4CC 18fbffea
.loc_0224A4D0:
	bl       UnitSub_0224C8E8         ; 0224A4D0 040900eb
	mov      r5, #0                   ; 0224A4D4 0050a0e3
.loc_0224A4D8:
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
	blt      .loc_0224A4D8            ; 0224A510 f0ffffba
	mov      r6, #0                   ; 0224A514 0060a0e3
	mvn      r5, #7                   ; 0224A518 0750e0e3
.loc_0224A51C:
	lsl      r0, r6, #0x10            ; 0224A51C 0608a0e1
	mov      r1, sb                   ; 0224A520 0910a0e1
	mov      r2, r5                   ; 0224A524 0520a0e1
	mov      r3, r8                   ; 0224A528 0830a0e1
	asr      r0, r0, #0x10            ; 0224A52C 4008a0e1
	bl       UnitSub_022482F8         ; 0224A530 70f7ffeb
	add      r6, r6, #1               ; 0224A534 016086e2
	cmp      r6, #6                   ; 0224A538 060056e3
	blt      .loc_0224A51C            ; 0224A53C f6ffffba
	ldr      r1, [r4]                 ; 0224A540 001094e5
	ldr      r0, [r1, #0x300]         ; 0224A544 000391e5
	cmp      r0, #0x40                ; 0224A548 400050e3
	movle    r0, #0x4b0               ; 0224A54C 4b0ea0d3
	strle    r0, [r1, #0x4fc]         ; 0224A550 fc0481d5
	b        .loc_0224A754            ; 0224A554 7e0000ea
.loc_0224A558:
	mov      r5, #0                   ; 0224A558 0050a0e3
.loc_0224A55C:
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
	blt      .loc_0224A55C            ; 0224A594 f0ffffba
	mov      r7, #0                   ; 0224A598 0070a0e3
	mov      r5, r7                   ; 0224A59C 0750a0e1
.loc_0224A5A0:
	lsl      r0, r7, #0x10            ; 0224A5A0 0708a0e1
	mov      r1, r5                   ; 0224A5A4 0510a0e1
	mov      r2, r6                   ; 0224A5A8 0620a0e1
	mov      r3, r8                   ; 0224A5AC 0830a0e1
	asr      r0, r0, #0x10            ; 0224A5B0 4008a0e1
	bl       UnitSub_022482F8         ; 0224A5B4 4ff7ffeb
	add      r7, r7, #1               ; 0224A5B8 017087e2
	cmp      r7, #6                   ; 0224A5BC 060057e3
	blt      .loc_0224A5A0            ; 0224A5C0 f6ffffba
	ldr      r1, [r4]                 ; 0224A5C4 001094e5
	ldr      r0, [r1, #0x300]         ; 0224A5C8 000391e5
	cmp      r0, #0xf0                ; 0224A5CC f00050e3
	blt      .loc_0224A754            ; 0224A5D0 5f0000ba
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
.loc_0224A62C:
	ldr      r1, [r4]                 ; 0224A62C 001094e5
	add      r1, r1, r5, lsl #3       ; 0224A630 851181e0
	str      r0, [r1, #0x300]         ; 0224A634 000381e5
	ldr      r1, [r4]                 ; 0224A638 001094e5
	add      r2, r1, r5, lsl #3       ; 0224A63C 852181e0
	ldr      r1, [r2, #0x300]         ; 0224A640 001392e5
	add      r5, r5, #1               ; 0224A644 015085e2
	str      r1, [r2, #0x2fc]         ; 0224A648 fc1282e5
	cmp      r5, #8                   ; 0224A64C 080055e3
	blt      .loc_0224A62C            ; 0224A650 f5ffffba
	ldr      r1, [pc, #-0xe28]        ; 0224A654 281e1fe5
	mov      r4, #0                   ; 0224A658 0040a0e3
.loc_0224A65C:
	ldr      r2, [r1]                 ; 0224A65C 002091e5
	add      r2, r2, r0, lsl #3       ; 0224A660 802182e0
	str      r4, [r2, #0x350]         ; 0224A664 504382e5
	ldr      r2, [r1]                 ; 0224A668 002091e5
	add      r3, r2, r0, lsl #3       ; 0224A66C 803182e0
	ldr      r2, [r3, #0x350]         ; 0224A670 502393e5
	str      r2, [r3, #0x34c]         ; 0224A674 4c2383e5
	ldr      r2, [r1]                 ; 0224A678 002091e5
	add      r2, r2, r0, lsl #3       ; 0224A67C 802182e0
	str      r4, [r2, #0x390]         ; 0224A680 904382e5
	ldr      r2, [r1]                 ; 0224A684 002091e5
	add      r3, r2, r0, lsl #3       ; 0224A688 803182e0
	ldr      r2, [r3, #0x390]         ; 0224A68C 902393e5
	str      r2, [r3, #0x38c]         ; 0224A690 8c2383e5
	ldr      r2, [r1]                 ; 0224A694 002091e5
	add      r2, r2, r0, lsl #3       ; 0224A698 802182e0
	str      r4, [r2, #0x3d0]         ; 0224A69C d04382e5
	ldr      r2, [r1]                 ; 0224A6A0 002091e5
	add      r3, r2, r0, lsl #3       ; 0224A6A4 803182e0
	ldr      r2, [r3, #0x3d0]         ; 0224A6A8 d02393e5
	add      r0, r0, #1               ; 0224A6AC 010080e2
	str      r2, [r3, #0x3cc]         ; 0224A6B0 cc2383e5
	cmp      r0, #6                   ; 0224A6B4 060050e3
	blt      .loc_0224A65C            ; 0224A6B8 e7ffffba
	ldr      r5, [pc, #-0xe90]        ; 0224A6BC 905e1fe5
.loc_0224A6C0:
	ldr      r0, [r5]                 ; 0224A6C0 000095e5
	add      r0, r0, #0x24            ; 0224A6C4 240080e2
	add      r0, r0, #0x400           ; 0224A6C8 010b80e2
	add      r0, r0, r4, lsl #3       ; 0224A6CC 840180e0
	bl       Sub_020CA9B0             ; 0224A6D0 b600faeb
	ldr      r0, [r5]                 ; 0224A6D4 000095e5
	lsl      r1, r4, #1               ; 0224A6D8 8410a0e1
	add      r0, r0, #0x24            ; 0224A6DC 240080e2
	add      r2, r0, #0x400           ; 0224A6E0 012b80e2
	add      r0, r1, #1               ; 0224A6E4 010081e2
	add      r0, r2, r0, lsl #2       ; 0224A6E8 000182e0
	bl       Sub_020CA9B0             ; 0224A6EC af00faeb
	add      r4, r4, #1               ; 0224A6F0 014084e2
	cmp      r4, #6                   ; 0224A6F4 060054e3
	blt      .loc_0224A6C0            ; 0224A6F8 f0ffffba
	mov      r4, #0                   ; 0224A6FC 0040a0e3
.loc_0224A700:
	ldr      r0, [r5]                 ; 0224A700 000095e5
	add      r0, r0, #0x248           ; 0224A704 920f80e2
	add      r0, r0, r4, lsl #2       ; 0224A708 040180e0
	bl       Sub_020CA9D4             ; 0224A70C b000faeb
	add      r4, r4, #1               ; 0224A710 014084e2
	cmp      r4, #6                   ; 0224A714 060054e3
	blt      .loc_0224A700            ; 0224A718 f8ffffba
	ldr      r1, [r5]                 ; 0224A71C 001095e5
	ldr      r0, [r1, #0x504]         ; 0224A720 040591e5
	bic      r0, r0, #8               ; 0224A724 0800c0e3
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
.loc_0224A754:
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
	bgt      .loc_0224C870            ; 0224A7C4 290800ca
	cmp      r0, #0x64                ; 0224A7C8 640050e3
	blt      .loc_0224C870            ; 0224A7CC 270800ba
	beq      .loc_0224A8DC            ; 0224A7D0 4100000a
	cmp      r0, #0x65                ; 0224A7D4 650050e3
	beq      .loc_0224AA10            ; 0224A7D8 8c00000a
	b        .loc_0224C870            ; 0224A7DC 230800ea
.loc_0224A7E0:
	cmp      r0, #0x12c               ; 0224A7E0 4b0f50e3
	beq      .loc_0224AE84            ; 0224A7E4 a601000a
	b        .loc_0224C870            ; 0224A7E8 200800ea
.loc_0224A7EC:
	cmp      r0, #0x258               ; 0224A7EC 960f50e3
	mov      sl, #0x1f4               ; 0224A7F0 7dafa0e3
	bgt      .loc_0224A80C            ; 0224A7F4 040000ca
	cmp      r0, #0x258               ; 0224A7F8 960f50e3
	bge      .loc_0224B3D8            ; 0224A7FC f50200aa
	cmp      r0, #0x1f4               ; 0224A800 7d0f50e3
	beq      .loc_0224B004            ; 0224A804 fe01000a
	b        .loc_0224C870            ; 0224A808 180800ea
.loc_0224A80C:
	ldr      r3, [pc, #0x364]         ; 0224A80C 64339fe5
	cmp      r0, r3                   ; 0224A810 030050e1
	bgt      .loc_0224C870            ; 0224A814 150800ca
	sub      r2, r3, #1               ; 0224A818 012043e2
	cmp      r0, r2                   ; 0224A81C 020050e1
	blt      .loc_0224C870            ; 0224A820 120800ba
	beq      .loc_0224B430            ; 0224A824 0103000a
	cmp      r0, r3                   ; 0224A828 030050e1
	ldr      r8, [pc, #0x31c]         ; 0224A82C 1c839fe5
	beq      .loc_0224B494            ; 0224A830 1703000a
	b        .loc_0224C870            ; 0224A834 0d0800ea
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
	b        .loc_0224C870            ; 0224A874 fd0700ea
.loc_0224A878:
	cmp      r0, #0x4b0               ; 0224A878 4b0e50e3
	mov      sb, #0x30                ; 0224A87C 3090a0e3
	beq      .loc_0224BED4            ; 0224A880 9305000a
	b        .loc_0224C870            ; 0224A884 f90700ea
.loc_0224A888:
	add      r1, sb, #0x65            ; 0224A888 651089e2
	cmp      r0, r1                   ; 0224A88C 010050e1
	ldr      r7, [pc, #0x2b8]         ; 0224A890 b8729fe5
	bgt      .loc_0224A8B0            ; 0224A894 050000ca
	cmp      r0, r1                   ; 0224A898 010050e1
	bge      .loc_0224C5F0            ; 0224A89C 530700aa
	add      r1, sb, #0x64            ; 0224A8A0 641089e2
	cmp      r0, r1                   ; 0224A8A4 010050e1
	beq      .loc_0224C51C            ; 0224A8A8 1b07000a
	b        .loc_0224C870            ; 0224A8AC ef0700ea
.loc_0224A8B0:
	add      r1, sb, #0x67            ; 0224A8B0 671089e2
	cmp      r0, r1                   ; 0224A8B4 010050e1
	bgt      .loc_0224C870            ; 0224A8B8 ec0700ca
	add      r1, sb, #0x66            ; 0224A8BC 661089e2
	cmp      r0, r1                   ; 0224A8C0 010050e1
	blt      .loc_0224C870            ; 0224A8C4 e90700ba
	beq      .loc_0224C6A8            ; 0224A8C8 7607000a
	add      r1, sb, #0x67            ; 0224A8CC 671089e2
	cmp      r0, r1                   ; 0224A8D0 010050e1
	beq      .loc_0224C778            ; 0224A8D4 a707000a
	b        .loc_0224C870            ; 0224A8D8 e40700ea
.loc_0224A8DC:
	mov      r0, r6                   ; 0224A8DC 0600a0e1
	add      r5, r1, #0x100           ; 0224A8E0 015c81e2
	mov      r1, r0                   ; 0224A8E4 0010a0e1
	mov      r2, r0                   ; 0224A8E8 0020a0e1
	mov      r3, r0                   ; 0224A8EC 0030a0e1
	strh     r0, [r5, #0xa8]          ; 0224A8F0 b80ac5e1
	bl       BgSetScroll              ; 0224A8F4 95d4f8eb
	ldr      r0, [r4]                 ; 0224A8F8 000094e5
	add      r0, r0, #0x500           ; 0224A8FC 050c80e2
	ldrsh    r0, [r0, #0x42]          ; 0224A900 f204d0e1
	cmp      r0, #0                   ; 0224A904 000050e3
	bne      .loc_0224A920            ; 0224A908 0400001a
	mov      r0, #0xec                ; 0224A90C ec00a0e3
	bl       ImageLoad                ; 0224A910 04f6f8eb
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
	bl       BattleGetTargets         ; 0224A974 9e1600eb
	ldr      r3, [r4]                 ; 0224A978 003094e5
	ldrb     r2, [r3, #0x519]         ; 0224A97C 1925d3e5
	tst      r2, r0                   ; 0224A980 000012e1
	bne      .loc_0224A9BC            ; 0224A984 0c00001a
.loc_0224A988:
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
	blt      .loc_0224A988            ; 0224A9B8 f2ffffba
.loc_0224A9BC:
	ldr      r2, [r4]                 ; 0224A9BC 002094e5
	ldrb     r5, [r2, #0x519]         ; 0224A9C0 1955d2e5
	tst      r5, r0                   ; 0224A9C4 000015e1
	bne      .loc_0224AA04            ; 0224A9C8 0d00001a
	mov      r3, #0                   ; 0224A9CC 0030a0e3
.loc_0224A9D0:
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
	blt      .loc_0224A9D0            ; 0224AA00 f2ffffba
.loc_0224AA04:
	ldr      r0, [r4]                 ; 0224AA04 000094e5
	strb     r7, [r0, #0x518]         ; 0224AA08 1875c0e5
	b        .loc_0224C870            ; 0224AA0C 970700ea
.loc_0224AA10:
	bl       UnitPanelsBusy           ; 0224AA10 45f4ffeb
	cmp      r0, #0                   ; 0224AA14 000050e3
	ldreq    r0, [r4]                 ; 0224AA18 00009405
	moveq    r1, #0xc8                ; 0224AA1C c810a003
	streq    r1, [r0, #0x500]         ; 0224AA20 00158005
	b        .loc_0224C870            ; 0224AA24 910700ea
.loc_0224AA28:
	add      r0, r1, #0x500           ; 0224AA28 050c81e2
	ldrsh    r1, [r0, #0x22]          ; 0224AA2C f212d0e1
	mov      r0, r6                   ; 0224AA30 0600a0e1
	str      r0, [sp, #0x1c]          ; 0224AA34 1c008de5
	bl       BattleGetTargets         ; 0224AA38 6d1600eb
	mov      sb, r0                   ; 0224AA3C 0090a0e1
	ldr      r0, [sp, #0x1c]          ; 0224AA40 1c009de5
	str      r0, [sp, #0x20]          ; 0224AA44 20008de5
	ldr      sl, [sp, #0x1c]          ; 0224AA48 1ca09de5
	mov      r0, sl                   ; 0224AA4C 0a00a0e1
	sub      r8, r0, #1               ; 0224AA50 018040e2
	mov      fp, r8                   ; 0224AA54 08b0a0e1
.loc_0224AA58:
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
	blt      .loc_0224AA58            ; 0224AAC0 e4ffffba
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
	bl       SoundEffectPlay          ; 0224AAF8 b505f9eb
	ldr      r0, [r5]                 ; 0224AAFC 000095e5
	ldrb     r2, [r0, #0x519]         ; 0224AB00 1925d0e5
.loc_0224AB04:
	asr      r0, r2, #1               ; 0224AB04 c200a0e1
	and      r2, r0, #0xff            ; 0224AB08 ff2000e2
	tst      sb, r2                   ; 0224AB0C 020019e1
	beq      .loc_0224AB2C            ; 0224AB10 0500000a
	ldr      r1, [r5]                 ; 0224AB14 001095e5
	ldrb     r0, [r1, #0x51d]         ; 0224AB18 1d05d1e5
	tst      r0, r2                   ; 0224AB1C 020010e1
	strbne   r2, [r1, #0x519]         ; 0224AB20 1925c115
	ldrne    r0, [r5]                 ; 0224AB24 00009515
	strbne   r6, [r0, #0x518]         ; 0224AB28 1865c015
.loc_0224AB2C:
	tst      r2, #1                   ; 0224AB2C 010012e3
	bne      .loc_0224AC08            ; 0224AB30 3400001a
	tst      r2, r6, lsl r8           ; 0224AB34 160812e1
	bne      .loc_0224AC08            ; 0224AB38 3200001a
	add      r7, r7, #1               ; 0224AB3C 017087e2
	cmp      r7, #4                   ; 0224AB40 040057e3
	blt      .loc_0224AB04            ; 0224AB44 eeffffba
	b        .loc_0224AC08            ; 0224AB48 2e0000ea
	.word    0x00000515          ; 0224AB4C
	.word    0x0225FBEA          ; 0224AB50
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
.loc_0224AB84:
	ldr      r0, [r5]                 ; 0224AB84 000095e5
	mov      r1, r6                   ; 0224AB88 0610a0e1
	ldrb     r0, [r0, #0x519]         ; 0224AB8C 1905d0e5
	bl       Sub_022508A8             ; 0224AB90 441700eb
	cmp      r8, r0                   ; 0224AB94 000058e1
	ble      .loc_0224ABF4            ; 0224AB98 150000da
	mov      r0, r7                   ; 0224AB9C 0700a0e1
	bl       SoundEffectPlay          ; 0224ABA0 8b05f9eb
	ldr      r0, [r5]                 ; 0224ABA4 000095e5
	ldrb     r2, [r0, #0x519]         ; 0224ABA8 1925d0e5
.loc_0224ABAC:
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
	blt      .loc_0224ABAC            ; 0224ABEC eeffffba
	b        .loc_0224AC08            ; 0224ABF0 040000ea
.loc_0224ABF4:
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
.loc_0224AC64:
	asr      r0, r3, #1               ; 0224AC64 c300a0e1
	and      r3, r0, #0xff            ; 0224AC68 ff3000e2
	tst      sb, r3                   ; 0224AC6C 030019e1
	beq      .loc_0224AC98            ; 0224AC70 0800000a
	ldrb     r0, [r1, #0x51d]         ; 0224AC74 1d05d1e5
	tst      r0, r3                   ; 0224AC78 030010e1
	beq      .loc_0224AC98            ; 0224AC7C 0500000a
.loc_0224AC80:
	strb     r3, [r1, #0x519]         ; 0224AC80 1935c1e5
	ldr      r1, [r5]                 ; 0224AC84 001095e5
	mov      r0, #0                   ; 0224AC88 0000a0e3
	strb     r6, [r1, #0x518]         ; 0224AC8C 1865c1e5
	bl       SoundEffectPlay          ; 0224AC90 4f05f9eb
	b        .loc_0224AD08            ; 0224AC94 1b0000ea
.loc_0224AC98:
	tst      r3, #1                   ; 0224AC98 010013e3
	bne      .loc_0224AD08            ; 0224AC9C 1900001a
	add      r2, r2, #1               ; 0224ACA0 012082e2
	cmp      r2, #4                   ; 0224ACA4 040052e3
	blt      .loc_0224AC64            ; 0224ACA8 edffffba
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
.loc_0224ACD4:
	lsl      r0, r3, #1               ; 0224ACD4 8300a0e1
	and      r3, r0, #0xff            ; 0224ACD8 ff3000e2
	tst      sb, r3                   ; 0224ACDC 030019e1
	beq      .loc_0224ACF4            ; 0224ACE0 0300000a
	ldrb     r0, [r1, #0x51d]         ; 0224ACE4 1d05d1e5
	tst      r0, r3                   ; 0224ACE8 030010e1
	beq      .loc_0224ACF4            ; 0224ACEC 0000000a
	b        .loc_0224AC80            ; 0224ACF0 e2ffffea
.loc_0224ACF4:
	tst      r3, #0x10                ; 0224ACF4 100013e3
	bne      .loc_0224AD08            ; 0224ACF8 0200001a
	add      r2, r2, #1               ; 0224ACFC 012082e2
	cmp      r2, #4                   ; 0224AD00 040052e3
	blt      .loc_0224ACD4            ; 0224AD04 f2ffffba
.loc_0224AD08:
	mov      r6, #0x20                ; 0224AD08 2060a0e3
	mov      sb, #1                   ; 0224AD0C 0190a0e3
	bl       PadGetPressed            ; 0224AD10 aabdf8eb
	tst      r0, #1                   ; 0224AD14 010010e3
	ldreq    r0, [sp, #0x20]          ; 0224AD18 20009d05
	cmpeq    r0, #0                   ; 0224AD1C 00005003
	beq      .loc_0224AD3C            ; 0224AD20 0500000a
	ldr      r1, [r5]                 ; 0224AD24 001095e5
	mov      r2, #0x12c               ; 0224AD28 4b2fa0e3
	mov      r0, #1                   ; 0224AD2C 0100a0e3
	str      r2, [r1, #0x500]         ; 0224AD30 002581e5
.loc_0224AD34:
	bl       SoundEffectPlay          ; 0224AD34 2605f9eb
	b        .loc_0224AD94            ; 0224AD38 150000ea
.loc_0224AD3C:
	bl       PadGetPressed            ; 0224AD3C 9fbdf8eb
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
	ldrsh    r1, [r0, #0x40]          ; 0224AD70 f014d0e1
	cmp      r1, #0                   ; 0224AD74 000051e3
	beq      .loc_0224AD94            ; 0224AD78 0500000a
	strh     r4, [r0, #0x40]          ; 0224AD7C b044c0e1
	ldr      r0, [r5]                 ; 0224AD80 000095e5
	mov      r1, #0x12c               ; 0224AD84 4b1fa0e3
	str      r1, [r0, #0x500]         ; 0224AD88 001580e5
	ldr      r0, [r5]                 ; 0224AD8C 000095e5
	strb     r4, [r0, #0x519]         ; 0224AD90 1945c0e5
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
.loc_0224ADDC:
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
	strh     fp, [sp, #0x54]          ; 0224AE1C b4b5cde1
	str      sb, [sp]                 ; 0224AE20 00908de5
	add      r0, sp, #0x4e            ; 0224AE24 4e008de2
	str      r0, [sp, #4]             ; 0224AE28 04008de5
	str      r1, [sp, #8]             ; 0224AE2C 08108de5
	mov      r0, r4                   ; 0224AE30 0400a0e1
	mov      r1, r4                   ; 0224AE34 0410a0e1
	mov      r2, #0xec                ; 0224AE38 ec20a0e3
	mov      r3, r4                   ; 0224AE3C 0430a0e1
	bl       Sub_02087A48             ; 0224AE40 00f3f8eb
.loc_0224AE44:
	add      sl, sl, #1               ; 0224AE44 01a08ae2
	cmp      sl, #5                   ; 0224AE48 05005ae3
	blt      .loc_0224ADDC            ; 0224AE4C e2ffffba
	ldr      r0, [pc, #-0x2d8]        ; 0224AE50 d8021fe5
	mov      r1, #0                   ; 0224AE54 0010a0e3
	ldr      r0, [r0]                 ; 0224AE58 000090e5
	strb     r1, [r0, #0x518]         ; 0224AE5C 1815c0e5
.loc_0224AE60:
	mov      r0, #0x46                ; 0224AE60 4600a0e3
	str      r0, [sp]                 ; 0224AE64 00008de5
	ldr      r1, [r5]                 ; 0224AE68 001095e5
.loc_0224AE6C:
	ldrb     r3, [r1, #0x51b]         ; 0224AE6C 1b35d1e5
	mov      r0, #0                   ; 0224AE70 0000a0e3
	mov      r1, #5                   ; 0224AE74 0510a0e3
	mov      r2, #0x3a                ; 0224AE78 3a20a0e3
	bl       BlendSetPercent          ; 0224AE7C 10d4f8eb
	b        .loc_0224C870            ; 0224AE80 7a0600ea
.loc_0224AE84:
	mov      r0, r6                   ; 0224AE84 0600a0e1
	mov      r1, #5                   ; 0224AE88 0510a0e3
	mov      r2, #0x3a                ; 0224AE8C 3a20a0e3
	mov      r3, #0x64                ; 0224AE90 6430a0e3
	str      r6, [sp]                 ; 0224AE94 00608de5
	bl       BlendSetPercent          ; 0224AE98 09d4f8eb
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
	b        .loc_0224C870            ; 0224AF10 560600ea
.loc_0224AF14:
	mov      r0, r6                   ; 0224AF14 0600a0e1
	add      r6, r1, #0x100           ; 0224AF18 016c81e2
	mov      r1, r0                   ; 0224AF1C 0010a0e1
	mov      r2, r0                   ; 0224AF20 0020a0e1
	mov      r3, r0                   ; 0224AF24 0030a0e1
	strh     r0, [r6, #0xa8]          ; 0224AF28 b80ac6e1
	bl       BgSetScroll              ; 0224AF2C 07d3f8eb
	ldr      r0, [r4]                 ; 0224AF30 000094e5
	add      r0, r0, #0x500           ; 0224AF34 050c80e2
	ldrsh    r0, [r0, #0x42]          ; 0224AF38 f204d0e1
	cmp      r0, #0                   ; 0224AF3C 000050e3
	bne      .loc_0224AF58            ; 0224AF40 0400001a
	mov      r0, #0xec                ; 0224AF44 ec00a0e3
	bl       ImageLoad                ; 0224AF48 76f4f8eb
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
	strb     fp, [r0, #0x519]         ; 0224AF8C 19b5c0e5
	str      r8, [sp]                 ; 0224AF90 00808de5
	str      r8, [sp, #4]             ; 0224AF94 04808de5
	mov      r0, r6                   ; 0224AF98 0600a0e1
	str      r6, [sp, #8]             ; 0224AF9C 08608de5
	bl       GfxDrawClipped           ; 0224AFA0 53c9f8eb
	mov      r0, r6                   ; 0224AFA4 0600a0e1
	mov      r1, #3                   ; 0224AFA8 0310a0e3
	bl       BattleGetTargets         ; 0224AFAC 101500eb
	; ptr 0x0225F160
	ldr      r1, [pc, #0xf9c]         ; 0224AFB0 9c1f9fe5
	add      r8, sp, #0x48            ; 0224AFB4 48808de2
	ldrb     r7, [r1]                 ; 0224AFB8 0070d1e5
	ldrb     r5, [r1, #1]             ; 0224AFBC 0150d1e5
	ldrb     r3, [r1, #2]             ; 0224AFC0 0230d1e5
	ldrb     r2, [r1, #3]             ; 0224AFC4 0320d1e5
	ldrb     r1, [r1, #4]             ; 0224AFC8 0410d1e5
	strb     r7, [sp, #0x48]          ; 0224AFCC 4870cde5
	strb     r5, [sp, #0x49]          ; 0224AFD0 4950cde5
	strb     r3, [sp, #0x4a]          ; 0224AFD4 4a30cde5
	strb     r2, [sp, #0x4b]          ; 0224AFD8 4b20cde5
	strb     r1, [sp, #0x4c]          ; 0224AFDC 4c10cde5
.loc_0224AFE0:
	ldrb     r2, [r8, r6]             ; 0224AFE0 0620d8e7
	add      r6, r6, #1               ; 0224AFE4 016086e2
	tst      r0, r2                   ; 0224AFE8 020010e1
	ldreq    r1, [r4]                 ; 0224AFEC 00109405
	strbeq   r2, [r1, #0x519]         ; 0224AFF0 1925c105
	cmp      r6, #5                   ; 0224AFF4 050056e3
	blt      .loc_0224AFE0            ; 0224AFF8 f8ffffba
	mov      r0, #0                   ; 0224AFFC 0000a0e3
.loc_0224B000:
	b        .loc_0224C86C            ; 0224B000 190600ea
.loc_0224B004:
	add      r0, r1, #0x500           ; 0224B004 050c81e2
	ldrsh    r1, [r0, #0x22]          ; 0224B008 f212d0e1
	mov      r0, r6                   ; 0224B00C 0600a0e1
	str      r0, [sp, #0x18]          ; 0224B010 18008de5
	bl       BattleGetTargets         ; 0224B014 f61400eb
	ldr      r0, [sp, #0x18]          ; 0224B018 18009de5
	mov      r1, r8                   ; 0224B01C 0810a0e1
	bl       BattleGetTargets         ; 0224B020 f31400eb
	mov      r5, r0                   ; 0224B024 0050a0e1
	ldr      r0, [sp, #0x18]          ; 0224B028 18009de5
	sub      r7, r8, #4               ; 0224B02C 047048e2
	str      r0, [sp, #0x14]          ; 0224B030 14008de5
	ldr      sl, [sp, #0x18]          ; 0224B034 18a09de5
.loc_0224B038:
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
	blt      .loc_0224B038            ; 0224B08C e9ffffba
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
.loc_0224B0C8:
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
	strb     fp, [r1, #0x518]         ; 0224B0F0 18b5c1e5
	bl       SoundEffectPlay          ; 0224B0F4 3604f9eb
.loc_0224B0F8:
	tst      sl, fp, lsl r7           ; 0224B0F8 1b071ae1
	bne      .loc_0224B18C            ; 0224B0FC 2200001a
	add      sb, sb, #1               ; 0224B100 019089e2
	cmp      sb, #4                   ; 0224B104 040059e3
	blt      .loc_0224B0C8            ; 0224B108 eeffffba
	b        .loc_0224B18C            ; 0224B10C 1e0000ea
.loc_0224B110:
	ldrb     r0, [r0, #0x519]         ; 0224B110 1905d0e5
	mov      r1, r6                   ; 0224B114 0610a0e1
	bl       Sub_022508A8             ; 0224B118 e21500eb
	cmp      r7, r0                   ; 0224B11C 000057e1
	ble      .loc_0224B178            ; 0224B120 140000da
	ldr      r0, [r4]                 ; 0224B124 000094e5
	mov      fp, r6                   ; 0224B128 06b0a0e1
	ldrb     sl, [r0, #0x519]         ; 0224B12C 19a5d0e5
.loc_0224B130:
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
	strb     fp, [r1, #0x518]         ; 0224B158 18b5c1e5
	bl       SoundEffectPlay          ; 0224B15C 1c04f9eb
.loc_0224B160:
	tst      sl, r6, lsl r7           ; 0224B160 16071ae1
	bne      .loc_0224B18C            ; 0224B164 0800001a
	add      sb, sb, #1               ; 0224B168 019089e2
	cmp      sb, #4                   ; 0224B16C 040059e3
	blt      .loc_0224B130            ; 0224B170 eeffffba
	b        .loc_0224B18C            ; 0224B174 040000ea
.loc_0224B178:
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
	bl       Thunk_0207A3E0           ; 0224B1BC 87bcf8eb
	tst      r0, #0x20                ; 0224B1C0 200010e3
	beq      .loc_0224B208            ; 0224B1C4 0f00000a
	ldr      r1, [r4]                 ; 0224B1C8 001094e5
	ldrb     r0, [r1, #0x519]         ; 0224B1CC 1905d1e5
.loc_0224B1D0:
	tst      r0, #1                   ; 0224B1D0 010010e3
	bne      .loc_0224B2F8            ; 0224B1D4 4700001a
	asr      r0, r0, #1               ; 0224B1D8 c000a0e1
	and      r0, r0, #0xff            ; 0224B1DC ff0000e2
	tst      r0, r5                   ; 0224B1E0 050010e1
	bne      .loc_0224B1D0            ; 0224B1E4 f9ffff1a
.loc_0224B1E8:
	strb     r0, [r1, #0x519]         ; 0224B1E8 1905c1e5
	ldr      r2, [r4]                 ; 0224B1EC 002094e5
	mov      r0, #0                   ; 0224B1F0 0000a0e3
	ldrb     r1, [r2, #0x518]         ; 0224B1F4 1815d2e5
	add      r1, r1, #1               ; 0224B1F8 011081e2
	strb     r1, [r2, #0x518]         ; 0224B1FC 1815c2e5
.loc_0224B200:
	bl       SoundEffectPlay          ; 0224B200 f303f9eb
	b        .loc_0224B2F8            ; 0224B204 3b0000ea
.loc_0224B208:
	bl       Thunk_0207A3E0           ; 0224B208 74bcf8eb
	tst      r0, #0x10                ; 0224B20C 100010e3
	beq      .loc_0224B238            ; 0224B210 0800000a
	ldr      r1, [r4]                 ; 0224B214 001094e5
	ldrb     r0, [r1, #0x519]         ; 0224B218 1905d1e5
.loc_0224B21C:
	tst      r0, #0x10                ; 0224B21C 100010e3
	bne      .loc_0224B2F8            ; 0224B220 3400001a
	lsl      r0, r0, #1               ; 0224B224 8000a0e1
	and      r0, r0, #0xff            ; 0224B228 ff0000e2
	tst      r0, r5                   ; 0224B22C 050010e1
	bne      .loc_0224B21C            ; 0224B230 f9ffff1a
	b        .loc_0224B1E8            ; 0224B234 ebffffea
.loc_0224B238:
	bl       PadGetPressed            ; 0224B238 60bcf8eb
	tst      r0, #1                   ; 0224B23C 010010e3
	bne      .loc_0224B250            ; 0224B240 0200001a
	ldr      r0, [sp, #0x14]          ; 0224B244 14009de5
	cmp      r0, #0                   ; 0224B248 000050e3
	beq      .loc_0224B2A0            ; 0224B24C 1300000a
.loc_0224B250:
	ldr      r0, [r4]                 ; 0224B250 000094e5
	mov      r1, #0x258               ; 0224B254 961fa0e3
	str      r1, [r0, #0x500]         ; 0224B258 001580e5
	mov      r5, #0                   ; 0224B25C 0050a0e3
.loc_0224B260:
	ldr      r3, [r4]                 ; 0224B260 003094e5
	add      r0, r3, #0x700           ; 0224B264 070c83e2
	add      r1, r3, r5               ; 0224B268 051083e0
	ldrsh    r2, [r0, #8]             ; 0224B26C f820d0e1
	ldrb     r0, [r1, #0x4f4]         ; 0224B270 f404d1e5
	cmp      r2, r0                   ; 0224B274 000052e1
	strbeq   r5, [r3, #0x51e]         ; 0224B278 1e55c305
	add      r5, r5, #1               ; 0224B27C 015085e2
	cmp      r5, #3                   ; 0224B280 030055e3
	blt      .loc_0224B260            ; 0224B284 f5ffffba
	ldr      r0, [r4]                 ; 0224B288 000094e5
	add      r0, r0, #0x500           ; 0224B28C 050c80e2
	strh     r8, [r0, #0x20]          ; 0224B290 b082c0e1
	bl       Sub_0225EAFC             ; 0224B294 184e00eb
	mov      r0, #1                   ; 0224B298 0100a0e3
	b        .loc_0224B200            ; 0224B29C d7ffffea
.loc_0224B2A0:
	bl       PadGetPressed            ; 0224B2A0 46bcf8eb
	tst      r0, #2                   ; 0224B2A4 020010e3
	ldreq    r0, [sp, #0x18]          ; 0224B2A8 18009d05
	cmpeq    r0, #0                   ; 0224B2AC 00005003
	beq      .loc_0224B2CC            ; 0224B2B0 0500000a
	ldr      r0, [r4]                 ; 0224B2B4 000094e5
	mov      r1, #0x2bc               ; 0224B2B8 af1fa0e3
	str      r1, [r0, #0x500]         ; 0224B2BC 001580e5
	bl       Sub_0225EAFC             ; 0224B2C0 0d4e00eb
	mov      r0, #2                   ; 0224B2C4 0200a0e3
	b        .loc_0224B200            ; 0224B2C8 ccffffea
.loc_0224B2CC:
	ldr      r1, [r4]                 ; 0224B2CC 001094e5
	add      r0, r1, #0x500           ; 0224B2D0 050c81e2
	ldrsh    r0, [r0, #0x40]          ; 0224B2D4 f004d0e1
	cmp      r0, #0                   ; 0224B2D8 000050e3
	beq      .loc_0224B2F8            ; 0224B2DC 0500000a
	mov      r0, #0x2bc               ; 0224B2E0 af0fa0e3
	str      r0, [r1, #0x500]         ; 0224B2E4 000581e5
	bl       Sub_0225EAFC             ; 0224B2E8 034e00eb
	ldr      r0, [r4]                 ; 0224B2EC 000094e5
	add      r0, r0, #0x500           ; 0224B2F0 050c80e2
	strh     r8, [r0, #0x40]          ; 0224B2F4 b084c0e1
.loc_0224B2F8:
	ldr      r0, [r4]                 ; 0224B2F8 000094e5
	mov      r1, #0x20                ; 0224B2FC 2010a0e3
	ldrb     r0, [r0, #0x518]         ; 0224B300 1805d0e5
	cmp      r0, #0                   ; 0224B304 000050e3
	mov      r0, #0x18                ; 0224B308 1800a0e3
	beq      .loc_0224B3C8            ; 0224B30C 2d00000a
	mov      sl, #0                   ; 0224B310 00a0a0e3
	str      r1, [sp]                 ; 0224B314 00108de5
	str      r0, [sp, #4]             ; 0224B318 04008de5
	mov      r0, sl                   ; 0224B31C 0a00a0e1
	mov      r1, sl                   ; 0224B320 0a10a0e1
	mov      r2, sl                   ; 0224B324 0a20a0e1
	mov      r3, sl                   ; 0224B328 0a30a0e1
	str      sl, [sp, #8]             ; 0224B32C 08a08de5
	bl       GfxDrawClipped           ; 0224B330 6fc8f8eb
	mov      r7, #0x10                ; 0224B334 1070a0e3
	mov      sb, #0xc                 ; 0224B338 0c90a0e3
	mov      r5, #6                   ; 0224B33C 0650a0e3
	mov      fp, #8                   ; 0224B340 08b0a0e3
.loc_0224B344:
	ldr      r1, [r4]                 ; 0224B344 001094e5
	ldrb     r0, [r1, #0x519]         ; 0224B348 1905d1e5
	tst      r0, r6, lsl sl           ; 0224B34C 160a10e1
	beq      .loc_0224B3AC            ; 0224B350 1500000a
	mov      r0, #6                   ; 0224B354 0600a0e3
	mul      r0, sl, r0               ; 0224B358 9a0000e0
	add      r0, r0, #1               ; 0224B35C 010080e2
	strh     r0, [sp, #0x44]          ; 0224B360 b404cde1
	ldr      r0, [r1, #0x504]         ; 0224B364 040591e5
	add      r1, sp, #0x44            ; 0224B368 44108de2
	tst      r0, #0x10                ; 0224B36C 100010e3
	strhne   sb, [sp, #0x46]          ; 0224B370 b694cd11
	strheq   r7, [sp, #0x46]          ; 0224B374 b674cd01
	strh     r8, [sp, #0x3c]          ; 0224B378 bc83cde1
	strh     r8, [sp, #0x3e]          ; 0224B37C be83cde1
	strh     r5, [sp, #0x40]          ; 0224B380 b054cde1
	strh     fp, [sp, #0x42]          ; 0224B384 b2b4cde1
	str      r6, [sp]                 ; 0224B388 00608de5
	add      r0, sp, #0x3c            ; 0224B38C 3c008de2
	str      r0, [sp, #4]             ; 0224B390 04008de5
	str      r1, [sp, #8]             ; 0224B394 08108de5
	mov      r0, r8                   ; 0224B398 0800a0e1
	mov      r1, r8                   ; 0224B39C 0810a0e1
	mov      r2, #0xec                ; 0224B3A0 ec20a0e3
	mov      r3, r8                   ; 0224B3A4 0830a0e1
	bl       Sub_02087A48             ; 0224B3A8 a6f1f8eb
.loc_0224B3AC:
	add      sl, sl, #1               ; 0224B3AC 01a08ae2
	cmp      sl, #5                   ; 0224B3B0 05005ae3
	blt      .loc_0224B344            ; 0224B3B4 e2ffffba
	ldr      r0, [pc, #-0x840]        ; 0224B3B8 40081fe5
	mov      r1, #0                   ; 0224B3BC 0010a0e3
	ldr      r0, [r0]                 ; 0224B3C0 000090e5
	strb     r1, [r0, #0x518]         ; 0224B3C4 1815c0e5
.loc_0224B3C8:
	mov      r0, #0x46                ; 0224B3C8 4600a0e3
	str      r0, [sp]                 ; 0224B3CC 00008de5
	ldr      r1, [r4]                 ; 0224B3D0 001094e5
	b        .loc_0224AE6C            ; 0224B3D4 a4feffea
.loc_0224B3D8:
	ldrb     r0, [r1, #0x51e]         ; 0224B3D8 1e05d1e5
	mov      r1, r6                   ; 0224B3DC 0610a0e1
	mov      r3, r6                   ; 0224B3E0 0630a0e1
	sub      r2, r6, #4               ; 0224B3E4 042046e2
	bl       UnitSub_022482F8         ; 0224B3E8 c2f3ffeb
	ldr      r0, [r4]                 ; 0224B3EC 000094e5
	add      r0, r0, #0x500           ; 0224B3F0 050c80e2
	ldrsh    r1, [r0, #0x20]          ; 0224B3F4 f012d0e1
	add      r1, r1, #1               ; 0224B3F8 011081e2
	strh     r1, [r0, #0x20]          ; 0224B3FC b012c0e1
	ldr      r1, [r4]                 ; 0224B400 001094e5
	add      r0, r1, #0x500           ; 0224B404 050c81e2
	ldrsh    r0, [r0, #0x20]          ; 0224B408 f002d0e1
	cmp      r0, #0xc                 ; 0224B40C 0c0050e3
	blt      .loc_0224C870            ; 0224B410 160500ba
	ldr      r0, [r1, #0x500]         ; 0224B414 000591e5
	add      r0, r0, #1               ; 0224B418 010080e2
	str      r0, [r1, #0x500]         ; 0224B41C 000581e5
	ldr      r0, [r4]                 ; 0224B420 000094e5
	add      r0, r0, #0x500           ; 0224B424 050c80e2
	strh     r6, [r0, #0x20]          ; 0224B428 b062c0e1
	b        .loc_0224C870            ; 0224B42C 0f0500ea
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
	ble      .loc_0224B470            ; 0224B458 040000da
	mov      r2, r6                   ; 0224B45C 0620a0e1
	mov      r3, r2                   ; 0224B460 0230a0e1
	sub      r1, sb, #0x34            ; 0224B464 341049e2
	bl       UnitSub_022482F8         ; 0224B468 a2f3ffeb
	b        .loc_0224C870            ; 0224B46C ff0400ea
.loc_0224B470:
	ldrge    r0, [r2, #0x500]         ; 0224B470 000592a5
	addge    r0, r0, #1               ; 0224B474 010080a2
	strge    r0, [r2, #0x500]         ; 0224B478 000582a5
	bge      .loc_0224C870            ; 0224B47C fb0400aa
	mov      r2, r6                   ; 0224B480 0620a0e1
	mov      r3, r2                   ; 0224B484 0230a0e1
	mov      r1, fp                   ; 0224B488 0b10a0e1
	bl       UnitSub_022482F8         ; 0224B48C 99f3ffeb
	b        .loc_0224C870            ; 0224B490 f60400ea
.loc_0224B494:
	ldrb     r0, [r1, #0x51e]         ; 0224B494 1e05d1e5
	mov      r1, r6                   ; 0224B498 0610a0e1
	mov      r3, r6                   ; 0224B49C 0630a0e1
	mov      r2, fp                   ; 0224B4A0 0b20a0e1
	bl       UnitSub_022482F8         ; 0224B4A4 93f3ffeb
	ldr      r0, [r4]                 ; 0224B4A8 000094e5
	add      r0, r0, #0x500           ; 0224B4AC 050c80e2
	ldrsh    r1, [r0, #0x20]          ; 0224B4B0 f012d0e1
	add      r1, r1, #1               ; 0224B4B4 011081e2
	strh     r1, [r0, #0x20]          ; 0224B4B8 b012c0e1
	ldr      r1, [r4]                 ; 0224B4BC 001094e5
	add      r0, r1, #0x500           ; 0224B4C0 050c81e2
	ldrsh    r0, [r0, #0x20]          ; 0224B4C4 f002d0e1
	cmp      r0, #0xc                 ; 0224B4C8 0c0050e3
	blt      .loc_0224C870            ; 0224B4CC e70400ba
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
	bl       BlendSetPercent          ; 0224B538 61d2f8eb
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
	b        .loc_0224C870            ; 0224B5C4 a90400ea
.loc_0224B5C8:
	add      r1, r1, #0x100           ; 0224B5C8 011c81e2
	add      r0, sp, #0x62            ; 0224B5CC 62008de2
	strh     r6, [r1, #0xa8]          ; 0224B5D0 b86ac1e1
	bl       BattleListPlayers        ; 0224B5D4 d21400eb
	mov      r0, r6                   ; 0224B5D8 0600a0e1
	mov      r1, r6                   ; 0224B5DC 0610a0e1
	mov      r2, r6                   ; 0224B5E0 0620a0e1
	mov      r3, r6                   ; 0224B5E4 0630a0e1
	bl       BgSetScroll              ; 0224B5E8 58d1f8eb
	ldr      r0, [r4]                 ; 0224B5EC 000094e5
	add      r0, r0, #0x500           ; 0224B5F0 050c80e2
	ldrsh    r0, [r0, #0x42]          ; 0224B5F4 f204d0e1
	cmp      r0, #0                   ; 0224B5F8 000050e3
	bne      .loc_0224B614            ; 0224B5FC 0400001a
	mov      r0, #0xec                ; 0224B600 ec00a0e3
	bl       ImageLoad                ; 0224B604 c7f2f8eb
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
.loc_0224B6DC:
	ldr      r2, [r4]                 ; 0224B6DC 002094e5
	ldrsb    r1, [sl, r5]             ; 0224B6E0 d5109ae1
	add      r0, r2, #0x700           ; 0224B6E4 070c82e2
	ldrsh    r0, [r0, #8]             ; 0224B6E8 f800d0e1
	cmp      r1, r0                   ; 0224B6EC 000051e1
	strbeq   r5, [r2, #0x519]         ; 0224B6F0 1955c205
	add      r5, r5, #1               ; 0224B6F4 015085e2
	cmp      r5, #8                   ; 0224B6F8 080055e3
	blt      .loc_0224B6DC            ; 0224B6FC f6ffffba
	mov      r0, #1                   ; 0224B700 0100a0e3
	b        .loc_0224B000            ; 0224B704 3dfeffea
.loc_0224B708:
	mov      r0, r6                   ; 0224B708 0600a0e1
	mov      r1, #5                   ; 0224B70C 0510a0e3
	mov      r2, #0x3a                ; 0224B710 3a20a0e3
	mov      r3, #0x64                ; 0224B714 6430a0e3
	str      r6, [sp]                 ; 0224B718 00608de5
	bl       BlendSetPercent          ; 0224B71C e8d1f8eb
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
	bl       BattleListPlayers        ; 0224B788 651400eb
	mov      fp, r6                   ; 0224B78C 06b0a0e1
	mov      r7, fp                   ; 0224B790 0b70a0e1
	mov      r8, fp                   ; 0224B794 0b80a0e1
	mvn      sb, #0                   ; 0224B798 0090e0e3
.loc_0224B79C:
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
	blt      .loc_0224B79C            ; 0224B7F0 e9ffffba
	cmp      sb, #0                   ; 0224B7F4 000059e3
	mov      r4, #0x30                ; 0224B7F8 3040a0e3
	bge      .loc_0224B860            ; 0224B7FC 170000aa
	mov      r5, sl                   ; 0224B800 0a50a0e1
.loc_0224B804:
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
	blt      .loc_0224B804            ; 0224B85C e8ffffba
.loc_0224B860:
	cmn      sb, #1                   ; 0224B860 010079e3
	ldr      r1, [pc, #0x6f0]         ; 0224B864 f0169fe5
	mov      r6, #0x114               ; 0224B868 456fa0e3
	mov      r5, #1                   ; 0224B86C 0150a0e3
	ldr      r8, [pc, #-0xcf8]        ; 0224B870 f88c1fe5
	beq      .loc_0224B920            ; 0224B874 2900000a
	cmp      sb, #5                   ; 0224B878 050059e3
	bge      .loc_0224B8D4            ; 0224B87C 140000aa
	mov      r1, #0                   ; 0224B880 0010a0e3
	and      r0, sb, #0xff            ; 0224B884 ff0009e2
	bl       BattleFindUnitIndex      ; 0224B888 731300eb
	cmp      r0, #0                   ; 0224B88C 000050e3
	blt      .loc_0224B920            ; 0224B890 220000ba
	ldr      r0, [r8]                 ; 0224B894 000098e5
	ldrb     r0, [r0, #0x519]         ; 0224B898 1905d0e5
	cmp      r0, sb                   ; 0224B89C 090050e1
	addeq    r0, r7, #1               ; 0224B8A0 01008702
	lsleq    r0, r0, #0x10            ; 0224B8A4 0008a001
	asreq    r7, r0, #0x10            ; 0224B8A8 4078a001
	beq      .loc_0224B8B8            ; 0224B8AC 0100000a
	mov      r0, #0                   ; 0224B8B0 0000a0e3
	bl       SoundEffectPlay          ; 0224B8B4 4602f9eb
.loc_0224B8B8:
	ldr      r0, [r8]                 ; 0224B8B8 000098e5
	strb     sb, [r0, #0x519]         ; 0224B8BC 1995c0e5
	ldr      r1, [r8]                 ; 0224B8C0 001098e5
	ldrb     r0, [r1, #0x518]         ; 0224B8C4 1805d1e5
	add      r0, r0, #1               ; 0224B8C8 010080e2
	strb     r0, [r1, #0x518]         ; 0224B8CC 1805c1e5
	b        .loc_0224B920            ; 0224B8D0 120000ea
.loc_0224B8D4:
	add      r2, sb, #0xb             ; 0224B8D4 0b2089e2
	mov      r3, #0                   ; 0224B8D8 0030a0e3
.loc_0224B8DC:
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
	bl       SoundEffectPlay          ; 0224B90C 3002f9eb
.loc_0224B910:
	b        .loc_0224B8B8            ; 0224B910 e8ffffea
.loc_0224B914:
	add      r3, r3, #1               ; 0224B914 013083e2
	cmp      r3, #6                   ; 0224B918 060053e3
	blt      .loc_0224B8DC            ; 0224B91C eeffffba
.loc_0224B920:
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
	bne      .loc_0224B9DC            ; 0224B99C 0e00001a
.loc_0224B9A0:
	cmp      r3, #0                   ; 0224B9A0 000053e3
	beq      .loc_0224BDC4            ; 0224B9A4 0601000a
	sub      r0, r3, #1               ; 0224B9A8 010043e2
	lsl      r0, r0, #0x18            ; 0224B9AC 000ca0e1
	asr      r3, r0, #0x18            ; 0224B9B0 403ca0e1
	ldrsb    r0, [r4, r3]             ; 0224B9B4 d30094e1
	cmp      r0, #0                   ; 0224B9B8 000050e3
	blt      .loc_0224B9A0            ; 0224B9BC f7ffffba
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
.loc_0224B9DC:
	cmp      r3, #5                   ; 0224B9DC 050053e3
	beq      .loc_0224BDC4            ; 0224B9E0 f700000a
	sub      r0, r3, #1               ; 0224B9E4 010043e2
	lsl      r0, r0, #0x18            ; 0224B9E8 000ca0e1
	asr      r3, r0, #0x18            ; 0224B9EC 403ca0e1
	ldrsb    r0, [r4, r3]             ; 0224B9F0 d30094e1
	cmp      r0, #0                   ; 0224B9F4 000050e3
	blt      .loc_0224B9DC            ; 0224B9F8 f7ffffba
	b        .loc_0224B9C0            ; 0224B9FC efffffea
.loc_0224BA00:
	bl       Thunk_0207A3E0           ; 0224BA00 76baf8eb
	tst      r0, #0x10                ; 0224BA04 100010e3
	beq      .loc_0224BA8C            ; 0224BA08 1f00000a
	ldr      r1, [r8]                 ; 0224BA0C 001098e5
	ldrb     r0, [r1, #0x519]         ; 0224BA10 1905d1e5
	cmp      r0, #5                   ; 0224BA14 050050e3
	addlo    r1, r1, #0x500           ; 0224BA18 051c8132
	movlo    r0, #0                   ; 0224BA1C 0000a033
	strhlo   r0, [r1, #0x24]          ; 0224BA20 b402c131
	addhs    r0, r1, #0x500           ; 0224BA24 050c8122
	strhhs   r5, [r0, #0x24]          ; 0224BA28 b452c021
	ldr      r2, [r8]                 ; 0224BA2C 002098e5
	add      r0, r2, #0x500           ; 0224BA30 050c82e2
	ldrsh    r1, [r0, #0x24]          ; 0224BA34 f412d0e1
	ldrsb    r3, [r0, #0x19]          ; 0224BA38 d931d0e1
	cmp      r1, #0                   ; 0224BA3C 000051e3
	bne      .loc_0224BA68            ; 0224BA40 0800001a
.loc_0224BA44:
	add      r0, r3, #1               ; 0224BA44 010083e2
	lsl      r0, r0, #0x18            ; 0224BA48 000ca0e1
	asr      r3, r0, #0x18            ; 0224BA4C 403ca0e1
	cmp      r3, #4                   ; 0224BA50 040053e3
	bgt      .loc_0224BDC4            ; 0224BA54 da0000ca
	ldrsb    r0, [r4, r3]             ; 0224BA58 d30094e1
	cmp      r0, #0                   ; 0224BA5C 000050e3
	blt      .loc_0224BA44            ; 0224BA60 f7ffffba
	b        .loc_0224B9C0            ; 0224BA64 d5ffffea
.loc_0224BA68:
	add      r0, r3, #1               ; 0224BA68 010083e2
	lsl      r0, r0, #0x18            ; 0224BA6C 000ca0e1
	asr      r3, r0, #0x18            ; 0224BA70 403ca0e1
	cmp      r3, #8                   ; 0224BA74 080053e3
	bge      .loc_0224BDC4            ; 0224BA78 d10000aa
	ldrsb    r0, [r4, r3]             ; 0224BA7C d30094e1
	cmp      r0, #0                   ; 0224BA80 000050e3
	blt      .loc_0224BA68            ; 0224BA84 f7ffffba
	b        .loc_0224B9C0            ; 0224BA88 ccffffea
.loc_0224BA8C:
	bl       Thunk_0207A3E0           ; 0224BA8C 53baf8eb
	tst      r0, #0x40                ; 0224BA90 400010e3
	beq      .loc_0224BB48            ; 0224BA94 2b00000a
	ldr      r1, [r8]                 ; 0224BA98 001098e5
	add      r0, r1, #0x500           ; 0224BA9C 050c81e2
	ldrsh    r0, [r0, #0x24]          ; 0224BAA0 f402d0e1
	cmp      r0, #0                   ; 0224BAA4 000050e3
	beq      .loc_0224BDC4            ; 0224BAA8 c500000a
	mov      r3, #0                   ; 0224BAAC 0030a0e3
	mov      r2, r3                   ; 0224BAB0 0320a0e1
.loc_0224BAB4:
	ldrsb    r0, [r4, r2]             ; 0224BAB4 d20094e1
	add      r2, r2, #1               ; 0224BAB8 012082e2
	cmp      r0, #0                   ; 0224BABC 000050e3
	addge    r0, r3, #1               ; 0224BAC0 010083a2
	lslge    r0, r0, #0x18            ; 0224BAC4 000ca0a1
	asrge    r3, r0, #0x18            ; 0224BAC8 403ca0a1
	cmp      r2, #5                   ; 0224BACC 050052e3
	blt      .loc_0224BAB4            ; 0224BAD0 f7ffffba
	cmp      r3, #0                   ; 0224BAD4 000053e3
	beq      .loc_0224BDC4            ; 0224BAD8 b900000a
	add      r1, r1, #0x500           ; 0224BADC 051c81e2
	mov      r0, #0                   ; 0224BAE0 0000a0e3
	strh     r0, [r1, #0x24]          ; 0224BAE4 b402c1e1
	ldr      r1, [r8]                 ; 0224BAE8 001098e5
	mov      r3, #0                   ; 0224BAEC 0030a0e3
	add      r0, r1, #0x500           ; 0224BAF0 050c81e2
	ldrsb    r0, [r0, #0x19]          ; 0224BAF4 d901d0e1
	cmp      r0, #5                   ; 0224BAF8 050050e3
	moveq    r0, #2                   ; 0224BAFC 0200a003
	cmp      r0, #6                   ; 0224BB00 060050e3
	moveq    r0, #3                   ; 0224BB04 0300a003
	cmp      r0, #7                   ; 0224BB08 070050e3
	moveq    r0, #4                   ; 0224BB0C 0400a003
	strb     r0, [r1, #0x519]         ; 0224BB10 1905c1e5
.loc_0224BB14:
	ldr      r2, [r8]                 ; 0224BB14 002098e5
	ldrb     r1, [r2, #0x519]         ; 0224BB18 1915d2e5
	ldrsb    r0, [r4, r1]             ; 0224BB1C d10094e1
	cmp      r0, #0                   ; 0224BB20 000050e3
	bge      .loc_0224BB44            ; 0224BB24 060000aa
	cmp      r1, #0                   ; 0224BB28 000051e3
	subne    r0, r1, #1               ; 0224BB2C 01004112
	strbne   r0, [r2, #0x519]         ; 0224BB30 1905c215
	add      r3, r3, #1               ; 0224BB34 013083e2
	strbeq   sl, [r2, #0x519]         ; 0224BB38 19a5c205
	cmp      r3, #5                   ; 0224BB3C 050053e3
	blt      .loc_0224BB14            ; 0224BB40 f3ffffba
.loc_0224BB44:
	b        .loc_0224B9C4            ; 0224BB44 9effffea
.loc_0224BB48:
	mov      sl, #7                   ; 0224BB48 07a0a0e3
	bl       Thunk_0207A3E0           ; 0224BB4C 23baf8eb
	tst      r0, #0x80                ; 0224BB50 800010e3
	beq      .loc_0224BC0C            ; 0224BB54 2c00000a
	ldrsb    r0, [sp, #0x67]          ; 0224BB58 d706dde1
	cmp      r0, #0                   ; 0224BB5C 000050e3
	ldrsblt  r0, [sp, #0x68]          ; 0224BB60 d806ddb1
	cmplt    r0, #0                   ; 0224BB64 000050b3
	bge      .loc_0224BB78            ; 0224BB68 020000aa
	ldrsb    r0, [sp, #0x69]          ; 0224BB6C d906dde1
	cmp      r0, #0                   ; 0224BB70 000050e3
	blt      .loc_0224BDC4            ; 0224BB74 920000ba
.loc_0224BB78:
	ldr      r0, [r8]                 ; 0224BB78 000098e5
	add      r0, r0, #0x500           ; 0224BB7C 050c80e2
	ldrsh    r1, [r0, #0x24]          ; 0224BB80 f412d0e1
	cmp      r1, #0                   ; 0224BB84 000051e3
	bne      .loc_0224BDC4            ; 0224BB88 8d00001a
	strh     r5, [r0, #0x24]          ; 0224BB8C b452c0e1
	ldr      r1, [r8]                 ; 0224BB90 001098e5
	add      r0, r1, #0x500           ; 0224BB94 050c81e2
	ldrsb    r0, [r0, #0x19]          ; 0224BB98 d901d0e1
	cmp      r0, #2                   ; 0224BB9C 020050e3
	movle    r0, #5                   ; 0224BBA0 0500a0d3
	cmp      r0, #3                   ; 0224BBA4 030050e3
	moveq    r0, #6                   ; 0224BBA8 0600a003
	cmp      r0, #4                   ; 0224BBAC 040050e3
	moveq    r0, #7                   ; 0224BBB0 0700a003
	strb     r0, [r1, #0x519]         ; 0224BBB4 1905c1e5
	ldr      r2, [r8]                 ; 0224BBB8 002098e5
	mov      r0, #0                   ; 0224BBBC 0000a0e3
	ldrb     r1, [r2, #0x518]         ; 0224BBC0 1815d2e5
	add      r1, r1, #1               ; 0224BBC4 011081e2
	strb     r1, [r2, #0x518]         ; 0224BBC8 1815c2e5
.loc_0224BBCC:
	ldr      r3, [r8]                 ; 0224BBCC 003098e5
	ldrb     r2, [r3, #0x519]         ; 0224BBD0 1925d3e5
	ldrsb    r1, [r4, r2]             ; 0224BBD4 d21094e1
	cmp      r1, #0                   ; 0224BBD8 000051e3
	bge      .loc_0224BC04            ; 0224BBDC 080000aa
	sub      r1, r2, #1               ; 0224BBE0 011042e2
	strb     r1, [r3, #0x519]         ; 0224BBE4 1915c3e5
	ldr      r2, [r8]                 ; 0224BBE8 002098e5
	add      r0, r0, #1               ; 0224BBEC 010080e2
	ldrb     r1, [r2, #0x519]         ; 0224BBF0 1915d2e5
	cmp      r1, #5                   ; 0224BBF4 050051e3
	strblo   sl, [r2, #0x519]         ; 0224BBF8 19a5c235
	cmp      r0, #3                   ; 0224BBFC 030050e3
	blt      .loc_0224BBCC            ; 0224BC00 f1ffffba
.loc_0224BC04:
	mov      r0, #0                   ; 0224BC04 0000a0e3
	b        .loc_0224B9D8            ; 0224BC08 72ffffea
.loc_0224BC0C:
	bl       PadGetPressed            ; 0224BC0C ebb9f8eb
	tst      r0, #1                   ; 0224BC10 010010e3
	bne      .loc_0224BC20            ; 0224BC14 0100001a
	cmp      r7, #0                   ; 0224BC18 000057e3
	beq      .loc_0224BD40            ; 0224BC1C 4700000a
.loc_0224BC20:
	ldr      r1, [r8]                 ; 0224BC20 001098e5
	add      r0, r1, #0x500           ; 0224BC24 050c81e2
	ldrsb    r0, [r0, #0x1f]          ; 0224BC28 df01d0e1
	cmp      r0, #0                   ; 0224BC2C 000050e3
	bne      .loc_0224BCB0            ; 0224BC30 1e00001a
	mov      r3, #0                   ; 0224BC34 0030a0e3
	mov      r2, r3                   ; 0224BC38 0320a0e1
.loc_0224BC3C:
	ldrsb    r0, [r4, r2]             ; 0224BC3C d20094e1
	add      r2, r2, #1               ; 0224BC40 012082e2
	cmp      r0, #0                   ; 0224BC44 000050e3
	addlt    r0, r3, #1               ; 0224BC48 010083b2
	lsllt    r0, r0, #0x18            ; 0224BC4C 000ca0b1
	asrlt    r3, r0, #0x18            ; 0224BC50 403ca0b1
	cmp      r2, #5                   ; 0224BC54 050052e3
	blt      .loc_0224BC3C            ; 0224BC58 f7ffffba
	cmp      r3, #4                   ; 0224BC5C 040053e3
	blt      .loc_0224BC74            ; 0224BC60 030000ba
	ldrb     r0, [r1, #0x519]         ; 0224BC64 1905d1e5
	cmp      r0, #5                   ; 0224BC68 050050e3
	bhs      .loc_0224BC74            ; 0224BC6C 0000002a
	b        .loc_0224BDBC            ; 0224BC70 510000ea
.loc_0224BC74:
	mov      r0, #0x4b0               ; 0224BC74 4b0ea0e3
	str      r0, [r1, #0x500]         ; 0224BC78 000581e5
	ldr      r2, [r8]                 ; 0224BC7C 002098e5
	mov      r0, #1                   ; 0224BC80 0100a0e3
	ldrb     r1, [r2, #0x519]         ; 0224BC84 1915d2e5
	strb     r1, [r2, #0x51a]         ; 0224BC88 1a15c2e5
	bl       SoundEffectPlay          ; 0224BC8C 5001f9eb
	ldr      r1, [r8]                 ; 0224BC90 001098e5
	ldrb     r0, [r1, #0x51a]         ; 0224BC94 1a05d1e5
	cmp      r0, #5                   ; 0224BC98 050050e3
	lsl      r0, r0, #0x18            ; 0224BC9C 000ca0e1
	asr      r0, r0, #0x18            ; 0224BCA0 400ca0e1
	bhs      .loc_0224BCAC            ; 0224BCA4 0000002a
	b        .loc_0224BCE4            ; 0224BCA8 0d0000ea
.loc_0224BCAC:
	b        .loc_0224BD10            ; 0224BCAC 170000ea
.loc_0224BCB0:
	mov      r0, #0x4b0               ; 0224BCB0 4b0ea0e3
	str      r0, [r1, #0x500]         ; 0224BCB4 000581e5
	ldr      r2, [r8]                 ; 0224BCB8 002098e5
	mov      r0, #1                   ; 0224BCBC 0100a0e3
	ldrb     r1, [r2, #0x519]         ; 0224BCC0 1915d2e5
	strb     r1, [r2, #0x51a]         ; 0224BCC4 1a15c2e5
	bl       SoundEffectPlay          ; 0224BCC8 4101f9eb
	ldr      r1, [r8]                 ; 0224BCCC 001098e5
	ldrb     r0, [r1, #0x51a]         ; 0224BCD0 1a05d1e5
	cmp      r0, #5                   ; 0224BCD4 050050e3
	lsl      r0, r0, #0x18            ; 0224BCD8 000ca0e1
	asr      r0, r0, #0x18            ; 0224BCDC 400ca0e1
	bhs      .loc_0224BD10            ; 0224BCE0 0a00002a
.loc_0224BCE4:
	cmp      r0, #2                   ; 0224BCE4 020050e3
	movle    r0, #5                   ; 0224BCE8 0500a0d3
	cmp      r0, #3                   ; 0224BCEC 030050e3
	moveq    r0, #6                   ; 0224BCF0 0600a003
	cmp      r0, #4                   ; 0224BCF4 040050e3
	moveq    r0, #7                   ; 0224BCF8 0700a003
	strb     r0, [r1, #0x51a]         ; 0224BCFC 1a05c1e5
	ldr      r0, [r8]                 ; 0224BD00 000098e5
	add      r0, r0, #0x500           ; 0224BD04 050c80e2
	strh     r5, [r0, #0x24]          ; 0224BD08 b452c0e1
	b        .loc_0224BDC4            ; 0224BD0C 2c0000ea
.loc_0224BD10:
	cmp      r0, #5                   ; 0224BD10 050050e3
	moveq    r0, #2                   ; 0224BD14 0200a003
	cmp      r0, #6                   ; 0224BD18 060050e3
	moveq    r0, #3                   ; 0224BD1C 0300a003
	cmp      r0, #7                   ; 0224BD20 070050e3
	moveq    r0, #4                   ; 0224BD24 0400a003
	strb     r0, [r1, #0x51a]         ; 0224BD28 1a05c1e5
	ldr      r0, [r8]                 ; 0224BD2C 000098e5
	add      r1, r0, #0x500           ; 0224BD30 051c80e2
	mov      r0, #0                   ; 0224BD34 0000a0e3
	strh     r0, [r1, #0x24]          ; 0224BD38 b402c1e1
	b        .loc_0224BDC4            ; 0224BD3C 200000ea
.loc_0224BD40:
	bl       PadGetPressed            ; 0224BD40 9eb9f8eb
	tst      r0, #2                   ; 0224BD44 020010e3
	bne      .loc_0224BD54            ; 0224BD48 0100001a
	cmp      fp, #0                   ; 0224BD4C 00005be3
	beq      .loc_0224BDC4            ; 0224BD50 1b00000a
.loc_0224BD54:
	mov      r3, #0                   ; 0224BD54 0030a0e3
	mov      r2, r3                   ; 0224BD58 0320a0e1
.loc_0224BD5C:
	mla      r1, r2, r6, sb           ; 0224BD5C 929621e0
	ldrsb    r0, [r1, #0x6e]          ; 0224BD60 de06d1e1
	cmp      r0, #0x10                ; 0224BD64 100050e3
	bge      .loc_0224BD80            ; 0224BD68 040000aa
	ldr      r0, [r1, #0x34]          ; 0224BD6C 340091e5
	cmp      r0, #0                   ; 0224BD70 000050e3
	addne    r0, r3, #1               ; 0224BD74 01008312
	lslne    r0, r0, #0x18            ; 0224BD78 000ca011
	asrne    r3, r0, #0x18            ; 0224BD7C 403ca011
.loc_0224BD80:
	add      r2, r2, #1               ; 0224BD80 012082e2
	cmp      r2, #6                   ; 0224BD84 060052e3
	blt      .loc_0224BD5C            ; 0224BD88 f3ffffba
	cmp      r3, #0                   ; 0224BD8C 000053e3
	beq      .loc_0224BDBC            ; 0224BD90 0900000a
	mov      r0, #2                   ; 0224BD94 0200a0e3
	bl       SoundEffectPlay          ; 0224BD98 0d01f9eb
	ldr      r0, [r8]                 ; 0224BD9C 000098e5
	ldr      r1, [pc, #0x1b8]         ; 0224BDA0 b8119fe5
	str      r1, [r0, #0x500]         ; 0224BDA4 001580e5
	ldr      r1, [r8]                 ; 0224BDA8 001098e5
	mov      r0, #0                   ; 0224BDAC 0000a0e3
	strb     r0, [r1, #0x519]         ; 0224BDB0 1905c1e5
	bl       Sub_0225EAFC             ; 0224BDB4 504b00eb
	b        .loc_0224BDC4            ; 0224BDB8 010000ea
.loc_0224BDBC:
	mov      r0, #3                   ; 0224BDBC 0300a0e3
.loc_0224BDC0:
	bl       SoundEffectPlay          ; 0224BDC0 0301f9eb
.loc_0224BDC4:
	ldr      r0, [r8]                 ; 0224BDC4 000098e5
	mov      r6, #6                   ; 0224BDC8 0660a0e3
	ldrb     r1, [r0, #0x518]         ; 0224BDCC 1815d0e5
	mov      r0, #0x18                ; 0224BDD0 1800a0e3
	cmp      r1, #0                   ; 0224BDD4 000051e3
	mov      r1, #0x20                ; 0224BDD8 2010a0e3
	beq      .loc_0224BEA4            ; 0224BDDC 3000000a
	str      r1, [sp]                 ; 0224BDE0 00108de5
	str      r0, [sp, #4]             ; 0224BDE4 04008de5
	mov      r0, #0                   ; 0224BDE8 0000a0e3
	mov      r4, r0                   ; 0224BDEC 0040a0e1
	mov      r1, r0                   ; 0224BDF0 0010a0e1
	mov      r2, r0                   ; 0224BDF4 0020a0e1
	mov      r3, r0                   ; 0224BDF8 0030a0e1
	str      r4, [sp, #8]             ; 0224BDFC 08408de5
	bl       GfxDrawClipped           ; 0224BE00 bbc5f8eb
	ldr      r0, [r8]                 ; 0224BE04 000098e5
	ldrb     r1, [r0, #0x519]         ; 0224BE08 1915d0e5
	cmp      r1, #5                   ; 0224BE0C 050051e3
	bhs      .loc_0224BE40            ; 0224BE10 0a00002a
	mov      r2, r6                   ; 0224BE14 0620a0e1
	mul      r0, r1, r2               ; 0224BE18 910200e0
	add      r0, r0, #1               ; 0224BE1C 010080e2
	strh     r0, [sp, #0x38]          ; 0224BE20 b803cde1
	mov      r0, r4                   ; 0224BE24 0400a0e1
	mov      r1, #8                   ; 0224BE28 0810a0e3
	strh     r5, [sp, #0x3a]          ; 0224BE2C ba53cde1
	strh     r0, [sp, #0x30]          ; 0224BE30 b003cde1
	strh     r0, [sp, #0x32]          ; 0224BE34 b203cde1
	strh     r2, [sp, #0x34]          ; 0224BE38 b423cde1
	b        .loc_0224BE6C            ; 0224BE3C 0a0000ea
.loc_0224BE40:
	sub      r0, r1, #5               ; 0224BE40 050041e2
	mul      r1, r0, r6               ; 0224BE44 900601e0
	add      r2, r1, #0xd             ; 0224BE48 0d2081e2
	mov      r0, #0xd                 ; 0224BE4C 0d00a0e3
	strh     r0, [sp, #0x3a]          ; 0224BE50 ba03cde1
	mov      r0, r4                   ; 0224BE54 0400a0e1
	mov      r1, #8                   ; 0224BE58 0810a0e3
	strh     r2, [sp, #0x38]          ; 0224BE5C b823cde1
	strh     r0, [sp, #0x30]          ; 0224BE60 b003cde1
	strh     r0, [sp, #0x32]          ; 0224BE64 b203cde1
	strh     r6, [sp, #0x34]          ; 0224BE68 b463cde1
.loc_0224BE6C:
	strh     r1, [sp, #0x36]          ; 0224BE6C b613cde1
	add      r0, sp, #0x30            ; 0224BE70 30008de2
	str      r5, [sp]                 ; 0224BE74 00508de5
	str      r0, [sp, #4]             ; 0224BE78 04008de5
	mov      r0, #0                   ; 0224BE7C 0000a0e3
	add      r4, sp, #0x38            ; 0224BE80 38408de2
	mov      r1, r0                   ; 0224BE84 0010a0e1
	mov      r3, r0                   ; 0224BE88 0030a0e1
	mov      r2, #0xec                ; 0224BE8C ec20a0e3
	str      r4, [sp, #8]             ; 0224BE90 08408de5
	bl       Sub_02087A48             ; 0224BE94 ebeef8eb
	ldr      r1, [r8]                 ; 0224BE98 001098e5
	mov      r0, #0                   ; 0224BE9C 0000a0e3
	strb     r0, [r1, #0x518]         ; 0224BEA0 1805c1e5
.loc_0224BEA4:
	mov      r0, #0x46                ; 0224BEA4 4600a0e3
	str      r0, [sp]                 ; 0224BEA8 00008de5
	ldr      r1, [r8]                 ; 0224BEAC 001098e5
	mov      r0, #0                   ; 0224BEB0 0000a0e3
	ldrb     r3, [r1, #0x51b]         ; 0224BEB4 1b35d1e5
	mov      r1, #5                   ; 0224BEB8 0510a0e3
	mov      r2, #0x3a                ; 0224BEBC 3a20a0e3
	bl       BlendSetPercent          ; 0224BEC0 ffcff8eb
	ldr      r1, [r8]                 ; 0224BEC4 001098e5
	ldr      r0, [r1, #0x500]         ; 0224BEC8 000591e5
	cmp      r0, #0x4b0               ; 0224BECC 4b0e50e3
	b        .loc_0224C50C            ; 0224BED0 8d0100ea
.loc_0224BED4:
	add      r0, sp, #0x62            ; 0224BED4 62008de2
	bl       BattleListPlayers        ; 0224BED8 911200eb
	ldr      r0, [r4]                 ; 0224BEDC 000094e5
	mov      r7, r6                   ; 0224BEE0 0670a0e1
	ldrb     r0, [r0, #0x519]         ; 0224BEE4 1905d0e5
	mov      r8, r7                   ; 0224BEE8 0780a0e1
	mvn      r5, #0                   ; 0224BEEC 0050e0e3
	cmp      r0, #5                   ; 0224BEF0 050050e3
	mov      sl, r7                   ; 0224BEF4 07a0a0e1
	blo      .loc_0224BF64            ; 0224BEF8 1900003a
.loc_0224BEFC:
	mul      r1, sl, sb               ; 0224BEFC 9a0901e0
	str      r6, [sp]                 ; 0224BF00 00608de5
	str      r6, [sp, #4]             ; 0224BF04 04608de5
	ldr      r0, [r4]                 ; 0224BF08 000094e5
	add      r2, r1, #0x20            ; 0224BF0C 202081e2
	add      r0, r0, sl, lsl #3       ; 0224BF10 8a0180e0
	ldr      r1, [r0, #0x300]         ; 0224BF14 001390e5
	lsl      r0, r2, #0x10            ; 0224BF18 0208a0e1
	sub      r1, r1, #0x18            ; 0224BF1C 181041e2
	lsl      r1, r1, #0x10            ; 0224BF20 0118a0e1
	mov      r2, sb                   ; 0224BF24 0920a0e1
	mov      r3, sb                   ; 0224BF28 0930a0e1
	asr      r0, r0, #0x10            ; 0224BF2C 4008a0e1
	asr      r1, r1, #0x10            ; 0224BF30 4118a0e1
	bl       Sub_0223F3A4             ; 0224BF34 1acdffeb
	cmp      r0, #0                   ; 0224BF38 000050e3
	lslne    r0, sl, #0x10            ; 0224BF3C 0a08a011
	add      sl, sl, #1               ; 0224BF40 01a08ae2
	asrne    r5, r0, #0x10            ; 0224BF44 4058a011
	cmp      sl, #5                   ; 0224BF48 05005ae3
	blt      .loc_0224BEFC            ; 0224BF4C eaffffba
	b        .loc_0224BFBC            ; 0224BF50 190000ea
	.word    0x0225F160          ; 0224BF54
	.word    0x0000044C          ; 0224BF58
	.word    0x0225FB7C          ; 0224BF5C
	.word    0x00000514          ; 0224BF60
.loc_0224BF64:
	mul      r1, sl, sb               ; 0224BF64 9a0901e0
	str      r6, [sp]                 ; 0224BF68 00608de5
	str      r6, [sp, #4]             ; 0224BF6C 04608de5
	ldr      r0, [r4]                 ; 0224BF70 000094e5
	add      r2, r1, #0x80            ; 0224BF74 802081e2
	add      r0, r0, sl, lsl #3       ; 0224BF78 8a0180e0
	ldr      r1, [r0, #0x328]         ; 0224BF7C 281390e5
	lsl      r0, r2, #0x10            ; 0224BF80 0208a0e1
	sub      r1, r1, #0x18            ; 0224BF84 181041e2
	lsl      r1, r1, #0x10            ; 0224BF88 0118a0e1
	mov      r2, sb                   ; 0224BF8C 0920a0e1
	mov      r3, sb                   ; 0224BF90 0930a0e1
	asr      r0, r0, #0x10            ; 0224BF94 4008a0e1
	asr      r1, r1, #0x10            ; 0224BF98 4118a0e1
	bl       Sub_0223F3A4             ; 0224BF9C 00cdffeb
	cmp      r0, #0                   ; 0224BFA0 000050e3
	addne    r0, sl, #5               ; 0224BFA4 05008a12
	lslne    r0, r0, #0x10            ; 0224BFA8 0008a011
	add      sl, sl, #1               ; 0224BFAC 01a08ae2
	asrne    r5, r0, #0x10            ; 0224BFB0 4058a011
	cmp      sl, #3                   ; 0224BFB4 03005ae3
	blt      .loc_0224BF64            ; 0224BFB8 e9ffffba
.loc_0224BFBC:
	cmn      r5, #1                   ; 0224BFBC 010075e3
	mov      r6, #0x114               ; 0224BFC0 456fa0e3
	mov      r4, #1                   ; 0224BFC4 0140a0e3
	ldr      sb, [pc, #0x908]         ; 0224BFC8 08999fe5
	mov      fp, #0                   ; 0224BFCC 00b0a0e3
	beq      .loc_0224C054            ; 0224BFD0 1f00000a
	ldr      r1, [sb]                 ; 0224BFD4 001099e5
	ldrb     r0, [r1, #0x519]         ; 0224BFD8 1905d1e5
	cmp      r5, r0                   ; 0224BFDC 000055e1
	beq      .loc_0224C048            ; 0224BFE0 1800000a
	cmp      r5, #5                   ; 0224BFE4 050055e3
	ldrb     r0, [r1, #0x51a]         ; 0224BFE8 1a05d1e5
	bge      .loc_0224C028            ; 0224BFEC 0d0000aa
	cmp      r0, r5                   ; 0224BFF0 050050e1
	addeq    r0, r8, #1               ; 0224BFF4 01008802
	lsleq    r0, r0, #0x10            ; 0224BFF8 0008a001
	asreq    r8, r0, #0x10            ; 0224BFFC 4088a001
	beq      .loc_0224C00C            ; 0224C000 0100000a
	mov      r0, fp                   ; 0224C004 0b00a0e1
	bl       SoundEffectPlay          ; 0224C008 7100f9eb
.loc_0224C00C:
	ldr      r0, [sb]                 ; 0224C00C 000099e5
	strb     r5, [r0, #0x51a]         ; 0224C010 1a55c0e5
	ldr      r1, [sb]                 ; 0224C014 001099e5
	ldrb     r0, [r1, #0x518]         ; 0224C018 1805d1e5
	add      r0, r0, #1               ; 0224C01C 010080e2
	strb     r0, [r1, #0x518]         ; 0224C020 1805c1e5
	b        .loc_0224C054            ; 0224C024 0a0000ea
.loc_0224C028:
	cmp      r0, r5                   ; 0224C028 050050e1
	addeq    r0, r8, #1               ; 0224C02C 01008802
	lsleq    r0, r0, #0x10            ; 0224C030 0008a001
	asreq    r8, r0, #0x10            ; 0224C034 4088a001
	beq      .loc_0224C044            ; 0224C038 0100000a
	mov      r0, fp                   ; 0224C03C 0b00a0e1
	bl       SoundEffectPlay          ; 0224C040 6300f9eb
.loc_0224C044:
	b        .loc_0224C00C            ; 0224C044 f0ffffea
.loc_0224C048:
	add      r0, r8, #1               ; 0224C048 010088e2
	lsl      r0, r0, #0x10            ; 0224C04C 0008a0e1
	asr      r8, r0, #0x10            ; 0224C050 4088a0e1
.loc_0224C054:
	mov      r0, #0xc0                ; 0224C054 c000a0e3
	mov      r1, #0xa8                ; 0224C058 a810a0e3
	mov      r2, #0x38                ; 0224C05C 3820a0e3
	mov      r3, #0x10                ; 0224C060 1030a0e3
	stm      sp, {r4, fp}             ; 0224C064 10088de8
	bl       Sub_0223F3A4             ; 0224C068 cdccffeb
	cmp      r0, #0                   ; 0224C06C 000050e3
	addne    r0, r7, #1               ; 0224C070 01008712
	lslne    r0, r0, #0x10            ; 0224C074 0008a011
	asrne    r7, r0, #0x10            ; 0224C078 4078a011
	ldr      r5, [pc, #-0x12c]        ; 0224C07C 2c511fe5
	add      sl, sp, #0x62            ; 0224C080 62a08de2
	bl       Thunk_0207A3E0           ; 0224C084 d5b8f8eb
	tst      r0, #0x20                ; 0224C088 200010e3
	beq      .loc_0224C10C            ; 0224C08C 1e00000a
	ldr      r2, [sb]                 ; 0224C090 002099e5
	add      r0, r2, #0x500           ; 0224C094 050c82e2
	ldrsh    r1, [r0, #0x24]          ; 0224C098 f412d0e1
	ldrsb    r0, [r0, #0x1a]          ; 0224C09C da01d0e1
	cmp      r1, #0                   ; 0224C0A0 000051e3
	bne      .loc_0224C0E8            ; 0224C0A4 0f00001a
.loc_0224C0A8:
	cmp      r0, #0                   ; 0224C0A8 000050e3
	beq      .loc_0224C394            ; 0224C0AC b800000a
	sub      r0, r0, #1               ; 0224C0B0 010040e2
	lsl      r0, r0, #0x18            ; 0224C0B4 000ca0e1
	ldrb     r1, [r2, #0x519]         ; 0224C0B8 1915d2e5
	asr      r0, r0, #0x18            ; 0224C0BC 400ca0e1
	cmp      r0, r1                   ; 0224C0C0 010050e1
	beq      .loc_0224C0A8            ; 0224C0C4 f7ffff0a
.loc_0224C0C8:
	strb     r0, [r2, #0x51a]         ; 0224C0C8 1a05c2e5
.loc_0224C0CC:
	ldr      r2, [sb]                 ; 0224C0CC 002099e5
	mov      r0, #0                   ; 0224C0D0 0000a0e3
	ldrb     r1, [r2, #0x518]         ; 0224C0D4 1815d2e5
	add      r1, r1, #1               ; 0224C0D8 011081e2
	strb     r1, [r2, #0x518]         ; 0224C0DC 1815c2e5
.loc_0224C0E0:
	bl       SoundEffectPlay          ; 0224C0E0 3b00f9eb
	b        .loc_0224C394            ; 0224C0E4 aa0000ea
.loc_0224C0E8:
	cmp      r0, #5                   ; 0224C0E8 050050e3
	beq      .loc_0224C394            ; 0224C0EC a800000a
	sub      r0, r0, #1               ; 0224C0F0 010040e2
	lsl      r0, r0, #0x18            ; 0224C0F4 000ca0e1
	ldrb     r1, [r2, #0x519]         ; 0224C0F8 1915d2e5
	asr      r0, r0, #0x18            ; 0224C0FC 400ca0e1
	cmp      r0, r1                   ; 0224C100 010050e1
	beq      .loc_0224C0E8            ; 0224C104 f7ffff0a
	b        .loc_0224C0C8            ; 0224C108 eeffffea
.loc_0224C10C:
	bl       Thunk_0207A3E0           ; 0224C10C b3b8f8eb
	tst      r0, #0x10                ; 0224C110 100010e3
	beq      .loc_0224C17C            ; 0224C114 1800000a
	ldr      r2, [sb]                 ; 0224C118 002099e5
	add      r0, r2, #0x500           ; 0224C11C 050c82e2
	ldrsh    r1, [r0, #0x24]          ; 0224C120 f412d0e1
	ldrsb    r3, [r0, #0x1a]          ; 0224C124 da31d0e1
	cmp      r1, #0                   ; 0224C128 000051e3
	bne      .loc_0224C154            ; 0224C12C 0800001a
.loc_0224C130:
	add      r0, r3, #1               ; 0224C130 010083e2
	lsl      r0, r0, #0x18            ; 0224C134 000ca0e1
	asr      r3, r0, #0x18            ; 0224C138 403ca0e1
	cmp      r3, #4                   ; 0224C13C 040053e3
	bgt      .loc_0224C394            ; 0224C140 930000ca
	ldrb     r0, [r2, #0x519]         ; 0224C144 1905d2e5
	cmp      r3, r0                   ; 0224C148 000053e1
	beq      .loc_0224C130            ; 0224C14C f7ffff0a
	b        .loc_0224C174            ; 0224C150 070000ea
.loc_0224C154:
	add      r0, r3, #1               ; 0224C154 010083e2
	lsl      r0, r0, #0x18            ; 0224C158 000ca0e1
	asr      r3, r0, #0x18            ; 0224C15C 403ca0e1
	cmp      r3, #8                   ; 0224C160 080053e3
	bge      .loc_0224C394            ; 0224C164 8a0000aa
	ldrb     r0, [r2, #0x519]         ; 0224C168 1905d2e5
	cmp      r3, r0                   ; 0224C16C 000053e1
	beq      .loc_0224C154            ; 0224C170 f7ffff0a
.loc_0224C174:
	strb     r3, [r2, #0x51a]         ; 0224C174 1a35c2e5
	b        .loc_0224C0CC            ; 0224C178 d3ffffea
.loc_0224C17C:
	bl       PadGetPressed            ; 0224C17C 8fb8f8eb
	tst      r0, #1                   ; 0224C180 010010e3
	bne      .loc_0224C190            ; 0224C184 0100001a
	cmp      r8, #0                   ; 0224C188 000058e3
	beq      .loc_0224C350            ; 0224C18C 6f00000a
.loc_0224C190:
	ldr      r0, [sb]                 ; 0224C190 000099e5
	add      r1, r0, #0x500           ; 0224C194 051c80e2
	ldrsb    r3, [r1, #0x1f]          ; 0224C198 df31d1e1
	cmp      r3, #0                   ; 0224C19C 000053e3
	bne      .loc_0224C1E8            ; 0224C1A0 1000001a
	ldrb     r2, [r0, #0x519]         ; 0224C1A4 1925d0e5
	mov      r1, #0                   ; 0224C1A8 0010a0e3
	cmp      r2, #5                   ; 0224C1AC 050052e3
	bhs      .loc_0224C1E4            ; 0224C1B0 0b00002a
	mov      r4, r1                   ; 0224C1B4 0140a0e1
.loc_0224C1B8:
	ldrsb    r2, [sl, r4]             ; 0224C1B8 d4209ae1
	add      r4, r4, #1               ; 0224C1BC 014084e2
	cmp      r2, #0                   ; 0224C1C0 000052e3
	addge    r1, r1, #1               ; 0224C1C4 011081a2
	lslge    r1, r1, #0x18            ; 0224C1C8 011ca0a1
	asrge    r1, r1, #0x18            ; 0224C1CC 411ca0a1
	cmp      r4, #5                   ; 0224C1D0 050054e3
	blt      .loc_0224C1B8            ; 0224C1D4 f7ffffba
	cmp      r1, #1                   ; 0224C1D8 010051e3
	movle    r1, #0                   ; 0224C1DC 0010a0d3
	b        .loc_0224C1EC            ; 0224C1E0 010000ea
.loc_0224C1E4:
	b        .loc_0224C1E8            ; 0224C1E4 ffffffea
.loc_0224C1E8:
	mov      r1, #1                   ; 0224C1E8 0110a0e3
.loc_0224C1EC:
	cmp      r3, #0                   ; 0224C1EC 000053e3
	ldr      r4, [pc, #-0x29c]        ; 0224C1F0 9c421fe5
	ldrb     r2, [r0, #0x519]         ; 0224C1F4 1925d0e5
	bne      .loc_0224C240            ; 0224C1F8 1000001a
	ldrsb    r3, [sl, r2]             ; 0224C1FC d2309ae1
	cmp      r3, #0                   ; 0224C200 000053e3
	ldrbge   r2, [r0, #0x51a]         ; 0224C204 1a25d0a5
	ldrsbge  r5, [sl, r2]             ; 0224C208 d2509aa1
	cmpge    r5, #0                   ; 0224C20C 000055a3
	blt      .loc_0224C260            ; 0224C210 120000ba
	mul      r2, r3, r6               ; 0224C214 930602e0
	ldr      r3, [pc, #0x6bc]         ; 0224C218 bc369fe5
	ldr      r2, [r3, r2]             ; 0224C21C 022093e7
	cmp      r2, #0                   ; 0224C220 000052e3
	mulne    r2, r5, r6               ; 0224C224 95060210
	ldrne    r2, [r3, r2]             ; 0224C228 02209317
	cmpne    r2, #0                   ; 0224C22C 00005213
	addne    r1, r1, #1               ; 0224C230 01108112
	lslne    r1, r1, #0x18            ; 0224C234 011ca011
	asrne    r1, r1, #0x18            ; 0224C238 411ca011
	b        .loc_0224C260            ; 0224C23C 070000ea
.loc_0224C240:
	ldrsb    r2, [sl, r2]             ; 0224C240 d2209ae1
	cmp      r2, #0                   ; 0224C244 000052e3
	ldrbge   r2, [r0, #0x51a]         ; 0224C248 1a25d0a5
	ldrsbge  r2, [sl, r2]             ; 0224C24C d2209aa1
	cmpge    r2, #0                   ; 0224C250 000052a3
	addge    r1, r1, #1               ; 0224C254 011081a2
	lslge    r1, r1, #0x18            ; 0224C258 011ca0a1
	asrge    r1, r1, #0x18            ; 0224C25C 411ca0a1
.loc_0224C260:
	mov      r5, #0                   ; 0224C260 0050a0e3
	mov      r7, r5                   ; 0224C264 0570a0e1
.loc_0224C268:
	mla      r3, r5, r6, r4           ; 0224C268 954623e0
	ldrb     r2, [r3, #0x70]          ; 0224C26C 7020d3e5
	add      r5, r5, #1               ; 0224C270 015085e2
	cmp      r2, #0                   ; 0224C274 000052e3
	ldrsbne  r2, [r3, #0x6e]          ; 0224C278 de26d311
	add      r3, sp, #0x62            ; 0224C27C 62308de2
	cmpne    r2, #0x10                ; 0224C280 10005213
	addlt    r7, r7, #1               ; 0224C284 017087b2
	cmp      r5, #6                   ; 0224C288 060055e3
	blt      .loc_0224C268            ; 0224C28C f5ffffba
	cmp      r7, #3                   ; 0224C290 030057e3
	bne      .loc_0224C2B0            ; 0224C294 0500001a
	ldrb     r2, [r0, #0x51a]         ; 0224C298 1a25d0e5
	cmp      r2, #5                   ; 0224C29C 050052e3
	bhs      .loc_0224C2B0            ; 0224C2A0 0200002a
	ldrsb    r2, [r3, r2]             ; 0224C2A4 d22093e1
	cmp      r2, #0                   ; 0224C2A8 000052e3
	movlt    r1, #0                   ; 0224C2AC 0010a0b3
.loc_0224C2B0:
	ldrb     r0, [r0, #0x51a]         ; 0224C2B0 1a05d0e5
	cmp      r0, #5                   ; 0224C2B4 050050e3
	blo      .loc_0224C2C8            ; 0224C2B8 0200003a
	ldrsb    r0, [r3, r0]             ; 0224C2BC d00093e1
	cmp      r0, #0                   ; 0224C2C0 000050e3
	movlt    r1, #0                   ; 0224C2C4 0010a0b3
.loc_0224C2C8:
	cmp      r1, #0                   ; 0224C2C8 000051e3
	bne      .loc_0224C2D8            ; 0224C2CC 0100001a
	mov      r0, #3                   ; 0224C2D0 0300a0e3
	b        .loc_0224C0E0            ; 0224C2D4 81ffffea
.loc_0224C2D8:
	mov      r0, #1                   ; 0224C2D8 0100a0e3
	bl       SoundEffectPlay          ; 0224C2DC bcfff8eb
	ldr      r0, [sb]                 ; 0224C2E0 000099e5
	ldr      r1, [pc, #0x5f4]         ; 0224C2E4 f4159fe5
	str      r1, [r0, #0x500]         ; 0224C2E8 001580e5
	ldr      r0, [sb]                 ; 0224C2EC 000099e5
	add      r0, r0, #0x500           ; 0224C2F0 050c80e2
	strh     fp, [r0, #0x20]          ; 0224C2F4 b0b2c0e1
	ldr      r1, [sb]                 ; 0224C2F8 001099e5
	ldrb     r0, [r1, #0x51a]         ; 0224C2FC 1a05d1e5
	add      r0, r1, r0, lsl #3       ; 0224C300 800181e0
	ldr      r0, [r0, #0x2fc]         ; 0224C304 fc0290e5
	str      r0, [r1, #0x508]         ; 0224C308 080581e5
	ldr      r1, [sb]                 ; 0224C30C 001099e5
	ldrb     r0, [r1, #0x51a]         ; 0224C310 1a05d1e5
	add      r0, r1, r0, lsl #3       ; 0224C314 800181e0
	ldr      r0, [r0, #0x300]         ; 0224C318 000390e5
	str      r0, [r1, #0x50c]         ; 0224C31C 0c0581e5
	ldr      r1, [sb]                 ; 0224C320 001099e5
	ldrb     r0, [r1, #0x519]         ; 0224C324 1905d1e5
	add      r0, r1, r0, lsl #3       ; 0224C328 800181e0
	ldr      r0, [r0, #0x2fc]         ; 0224C32C fc0290e5
	str      r0, [r1, #0x510]         ; 0224C330 100581e5
	ldr      r1, [sb]                 ; 0224C334 001099e5
	ldrb     r0, [r1, #0x519]         ; 0224C338 1905d1e5
	add      r0, r1, r0, lsl #3       ; 0224C33C 800181e0
	ldr      r0, [r0, #0x300]         ; 0224C340 000390e5
	str      r0, [r1, #0x514]         ; 0224C344 140581e5
	bl       Sub_0225EAFC             ; 0224C348 eb4900eb
	b        .loc_0224C394            ; 0224C34C 100000ea
.loc_0224C350:
	bl       PadGetPressed            ; 0224C350 1ab8f8eb
	tst      r0, #2                   ; 0224C354 020010e3
	bne      .loc_0224C364            ; 0224C358 0100001a
	cmp      r7, #0                   ; 0224C35C 000057e3
	beq      .loc_0224C394            ; 0224C360 0b00000a
.loc_0224C364:
	mov      r0, #2                   ; 0224C364 0200a0e3
	bl       SoundEffectPlay          ; 0224C368 99fff8eb
	ldr      r0, [sb]                 ; 0224C36C 000099e5
	str      r5, [r0, #0x500]         ; 0224C370 005580e5
	ldr      r0, [sb]                 ; 0224C374 000099e5
	strb     fp, [r0, #0x51a]         ; 0224C378 1ab5c0e5
	ldr      r1, [sb]                 ; 0224C37C 001099e5
	ldrb     r0, [r1, #0x519]         ; 0224C380 1905d1e5
	cmp      r0, #5                   ; 0224C384 050050e3
	add      r0, r1, #0x500           ; 0224C388 050c81e2
	strhlo   fp, [r0, #0x24]          ; 0224C38C b4b2c031
	strhhs   r4, [r0, #0x24]          ; 0224C390 b442c021
.loc_0224C394:
	ldr      r7, [pc, #0x53c]         ; 0224C394 3c759fe5
	ldr      r6, [pc, #-0x448]        ; 0224C398 48641fe5
	ldr      r0, [r7]                 ; 0224C39C 000097e5
	mov      r1, #0x20                ; 0224C3A0 2010a0e3
	ldrb     r2, [r0, #0x518]         ; 0224C3A4 1825d0e5
	mov      r0, #0x18                ; 0224C3A8 1800a0e3
	mov      r4, #6                   ; 0224C3AC 0640a0e3
	cmp      r2, #0                   ; 0224C3B0 000052e3
	mov      r5, #1                   ; 0224C3B4 0150a0e3
	beq      .loc_0224C4E0            ; 0224C3B8 4800000a
	str      r1, [sp]                 ; 0224C3BC 00108de5
	str      r0, [sp, #4]             ; 0224C3C0 04008de5
	mov      r0, fp                   ; 0224C3C4 0b00a0e1
	mov      r1, fp                   ; 0224C3C8 0b10a0e1
	mov      r2, fp                   ; 0224C3CC 0b20a0e1
	mov      r3, fp                   ; 0224C3D0 0b30a0e1
	str      fp, [sp, #8]             ; 0224C3D4 08b08de5
	bl       GfxDrawClipped           ; 0224C3D8 45c4f8eb
	ldr      r0, [r7]                 ; 0224C3DC 000097e5
	mov      r1, r4                   ; 0224C3E0 0410a0e1
	ldrb     r2, [r0, #0x519]         ; 0224C3E4 1925d0e5
	add      r8, sp, #0x2c            ; 0224C3E8 2c808de2
	cmp      r2, #5                   ; 0224C3EC 050052e3
	bhs      .loc_0224C40C            ; 0224C3F0 0500002a
	mul      r0, r2, r1               ; 0224C3F4 920100e0
	add      r2, r0, #1               ; 0224C3F8 012080e2
	mov      r0, #8                   ; 0224C3FC 0800a0e3
	strh     r2, [sp, #0x2c]          ; 0224C400 bc22cde1
	strh     r5, [sp, #0x2e]          ; 0224C404 be52cde1
	b        .loc_0224C428            ; 0224C408 060000ea
.loc_0224C40C:
	sub      r0, r2, #5               ; 0224C40C 050042e2
	mul      r2, r0, r1               ; 0224C410 900102e0
	add      r3, r2, #0xd             ; 0224C414 0d3082e2
	mov      r2, #0xd                 ; 0224C418 0d20a0e3
	mov      r0, #8                   ; 0224C41C 0800a0e3
	strh     r3, [sp, #0x2c]          ; 0224C420 bc32cde1
	strh     r2, [sp, #0x2e]          ; 0224C424 be22cde1
.loc_0224C428:
	strh     r1, [sp, #0x28]          ; 0224C428 b812cde1
	strh     r0, [sp, #0x2a]          ; 0224C42C ba02cde1
	strh     fp, [sp, #0x24]          ; 0224C430 b4b2cde1
	strh     fp, [sp, #0x26]          ; 0224C434 b6b2cde1
	add      r0, sp, #0x24            ; 0224C438 24008de2
	str      r5, [sp]                 ; 0224C43C 00508de5
	str      r0, [sp, #4]             ; 0224C440 04008de5
	mov      r0, fp                   ; 0224C444 0b00a0e1
	mov      r1, fp                   ; 0224C448 0b10a0e1
	mov      r3, fp                   ; 0224C44C 0b30a0e1
	mov      r2, #0xec                ; 0224C450 ec20a0e3
	str      r8, [sp, #8]             ; 0224C454 08808de5
	bl       Sub_02087A48             ; 0224C458 7aedf8eb
	ldr      r0, [r7]                 ; 0224C45C 000097e5
	mov      r1, #0xd                 ; 0224C460 0d10a0e3
	ldrb     r0, [r0, #0x51a]         ; 0224C464 1a05d0e5
	mov      r3, #8                   ; 0224C468 0830a0e3
	cmp      r0, #5                   ; 0224C46C 050050e3
	bhs      .loc_0224C48C            ; 0224C470 0500002a
	mul      r1, r0, r4               ; 0224C474 900401e0
	add      r1, r1, #1               ; 0224C478 011081e2
	mov      r0, #0                   ; 0224C47C 0000a0e3
	strh     r1, [sp, #0x2c]          ; 0224C480 bc12cde1
	strh     r5, [sp, #0x2e]          ; 0224C484 be52cde1
	b        .loc_0224C4A4            ; 0224C488 050000ea
.loc_0224C48C:
	sub      r0, r0, #5               ; 0224C48C 050040e2
	mul      r2, r0, r4               ; 0224C490 900402e0
	add      r2, r2, #0xd             ; 0224C494 0d2082e2
	mov      r0, #0                   ; 0224C498 0000a0e3
	strh     r2, [sp, #0x2c]          ; 0224C49C bc22cde1
	strh     r1, [sp, #0x2e]          ; 0224C4A0 be12cde1
.loc_0224C4A4:
	strh     r4, [sp, #0x28]          ; 0224C4A4 b842cde1
	strh     r3, [sp, #0x2a]          ; 0224C4A8 ba32cde1
	strh     r0, [sp, #0x24]          ; 0224C4AC b402cde1
	strh     r0, [sp, #0x26]          ; 0224C4B0 b602cde1
	add      r1, sp, #0x24            ; 0224C4B4 24108de2
	str      r5, [sp]                 ; 0224C4B8 00508de5
	str      r1, [sp, #4]             ; 0224C4BC 04108de5
	add      r4, sp, #0x2c            ; 0224C4C0 2c408de2
	mov      r1, r0                   ; 0224C4C4 0010a0e1
	mov      r3, r0                   ; 0224C4C8 0030a0e1
	mov      r2, #0xec                ; 0224C4CC ec20a0e3
	str      r4, [sp, #8]             ; 0224C4D0 08408de5
	bl       Sub_02087A48             ; 0224C4D4 5bedf8eb
	ldr      r0, [r7]                 ; 0224C4D8 000097e5
	strb     fp, [r0, #0x518]         ; 0224C4DC 18b5c0e5
.loc_0224C4E0:
	mov      r0, #0x46                ; 0224C4E0 4600a0e3
	str      r0, [sp]                 ; 0224C4E4 00008de5
	ldr      r1, [r7]                 ; 0224C4E8 001097e5
	mov      r0, #0                   ; 0224C4EC 0000a0e3
	ldrb     r3, [r1, #0x51b]         ; 0224C4F0 1b35d1e5
	mov      r1, #5                   ; 0224C4F4 0510a0e3
	mov      r2, #0x3a                ; 0224C4F8 3a20a0e3
	bl       BlendSetPercent          ; 0224C4FC 70cef8eb
	ldr      r1, [r7]                 ; 0224C500 001097e5
	ldr      r0, [r1, #0x500]         ; 0224C504 000591e5
	cmp      r0, r6                   ; 0224C508 060050e1
.loc_0224C50C:
	ldrbeq   r0, [r1, #0x518]         ; 0224C50C 1805d105
	addeq    r0, r0, #1               ; 0224C510 01008002
	strbeq   r0, [r1, #0x518]         ; 0224C514 1805c105
	b        .loc_0224C870            ; 0224C518 d40000ea
.loc_0224C51C:
	mov      r0, sl                   ; 0224C51C 0a00a0e1
	bl       BattleListPlayers        ; 0224C520 ff1000eb
	ldr      r3, [r4]                 ; 0224C524 003094e5
	ldrb     r0, [r3, #0x519]         ; 0224C528 1905d3e5
	ldrsb    r0, [sl, r0]             ; 0224C52C d0009ae1
	cmp      r0, #0                   ; 0224C530 000050e3
	blt      .loc_0224C570            ; 0224C534 0d0000ba
	add      r1, r0, #0xa             ; 0224C538 0a1080e2
	add      r1, r3, r1, lsl #3       ; 0224C53C 811183e0
	ldr      r2, [r1, #0x300]         ; 0224C540 002391e5
	ldr      r1, [r3, #0x50c]         ; 0224C544 0c1593e5
	cmp      r2, r1                   ; 0224C548 010052e1
	bge      .loc_0224C55C            ; 0224C54C 020000aa
	mov      r1, r6                   ; 0224C550 0610a0e1
	mov      r2, fp                   ; 0224C554 0b20a0e1
	b        .loc_0224C568            ; 0224C558 020000ea
.loc_0224C55C:
	ble      .loc_0224C570            ; 0224C55C 030000da
	mov      r1, r6                   ; 0224C560 0610a0e1
	sub      r2, r1, #4               ; 0224C564 042041e2
.loc_0224C568:
	mov      r3, #2                   ; 0224C568 0230a0e3
	bl       UnitSub_022482F8         ; 0224C56C 61efffeb
.loc_0224C570:
	ldr      r3, [r4]                 ; 0224C570 003094e5
	ldrb     r0, [r3, #0x51a]         ; 0224C574 1a05d3e5
	ldrsb    r0, [sl, r0]             ; 0224C578 d0009ae1
	cmp      r0, #0                   ; 0224C57C 000050e3
	blt      .loc_0224C5BC            ; 0224C580 0d0000ba
	add      r1, r0, #0xa             ; 0224C584 0a1080e2
	add      r1, r3, r1, lsl #3       ; 0224C588 811183e0
	ldr      r2, [r1, #0x300]         ; 0224C58C 002391e5
	ldr      r1, [r3, #0x514]         ; 0224C590 141593e5
	cmp      r2, r1                   ; 0224C594 010052e1
	bge      .loc_0224C5A8            ; 0224C598 020000aa
	mov      r1, #0                   ; 0224C59C 0010a0e3
	mov      r2, #4                   ; 0224C5A0 0420a0e3
	b        .loc_0224C5B4            ; 0224C5A4 020000ea
.loc_0224C5A8:
	ble      .loc_0224C5BC            ; 0224C5A8 030000da
	mov      r1, #0                   ; 0224C5AC 0010a0e3
	sub      r2, r1, #4               ; 0224C5B0 042041e2
.loc_0224C5B4:
	mov      r3, #2                   ; 0224C5B4 0230a0e3
	bl       UnitSub_022482F8         ; 0224C5B8 4eefffeb
.loc_0224C5BC:
	ldr      r0, [r4]                 ; 0224C5BC 000094e5
	add      r0, r0, #0x500           ; 0224C5C0 050c80e2
	ldrsh    r1, [r0, #0x20]          ; 0224C5C4 f012d0e1
	add      r1, r1, #1               ; 0224C5C8 011081e2
	strh     r1, [r0, #0x20]          ; 0224C5CC b012c0e1
	ldr      r1, [r4]                 ; 0224C5D0 001094e5
	add      r0, r1, #0x500           ; 0224C5D4 050c81e2
	ldrsh    r0, [r0, #0x20]          ; 0224C5D8 f002d0e1
	cmp      r0, #0xc                 ; 0224C5DC 0c0050e3
	ldrge    r0, [r1, #0x500]         ; 0224C5E0 000591a5
	addge    r0, r0, #1               ; 0224C5E4 010080a2
	strge    r0, [r1, #0x500]         ; 0224C5E8 000581a5
	b        .loc_0224C870            ; 0224C5EC 9f0000ea
.loc_0224C5F0:
	mov      r0, sl                   ; 0224C5F0 0a00a0e1
	bl       BattleListPlayers        ; 0224C5F4 ca1000eb
	ldr      r3, [r4]                 ; 0224C5F8 003094e5
	ldrb     r0, [r3, #0x519]         ; 0224C5FC 1905d3e5
	ldrsb    r0, [sl, r0]             ; 0224C600 d0009ae1
	cmp      r0, #0                   ; 0224C604 000050e3
	blt      .loc_0224C640            ; 0224C608 0c0000ba
	add      r1, r0, #0xa             ; 0224C60C 0a1080e2
	add      r1, r3, r1, lsl #3       ; 0224C610 811183e0
	ldr      r2, [r1, #0x2fc]         ; 0224C614 fc2291e5
	ldr      r1, [r3, #0x508]         ; 0224C618 081593e5
	cmp      r2, r1                   ; 0224C61C 010052e1
	bge      .loc_0224C62C            ; 0224C620 010000aa
	mov      r1, fp                   ; 0224C624 0b10a0e1
	b        .loc_0224C634            ; 0224C628 010000ea
.loc_0224C62C:
	ble      .loc_0224C640            ; 0224C62C 030000da
	rsb      r1, sb, #0x510           ; 0224C630 511e69e2
.loc_0224C634:
	mov      r2, r6                   ; 0224C634 0620a0e1
	mov      r3, #2                   ; 0224C638 0230a0e3
	bl       UnitSub_022482F8         ; 0224C63C 2defffeb
.loc_0224C640:
	ldr      r3, [r4]                 ; 0224C640 003094e5
	ldrb     r0, [r3, #0x51a]         ; 0224C644 1a05d3e5
	ldrsb    r0, [sl, r0]             ; 0224C648 d0009ae1
	cmp      r0, #0                   ; 0224C64C 000050e3
	blt      .loc_0224C688            ; 0224C650 0c0000ba
	add      r1, r0, #0xa             ; 0224C654 0a1080e2
	add      r1, r3, r1, lsl #3       ; 0224C658 811183e0
	ldr      r2, [r1, #0x2fc]         ; 0224C65C fc2291e5
	ldr      r1, [r3, #0x510]         ; 0224C660 101593e5
	cmp      r2, r1                   ; 0224C664 010052e1
	bge      .loc_0224C674            ; 0224C668 010000aa
	mov      r1, #4                   ; 0224C66C 0410a0e3
	b        .loc_0224C67C            ; 0224C670 010000ea
.loc_0224C674:
	ble      .loc_0224C688            ; 0224C674 030000da
	mvn      r1, #3                   ; 0224C678 0310e0e3
.loc_0224C67C:
	mov      r2, #0                   ; 0224C67C 0020a0e3
	mov      r3, #2                   ; 0224C680 0230a0e3
	bl       UnitSub_022482F8         ; 0224C684 1befffeb
.loc_0224C688:
	ldr      r2, [r4]                 ; 0224C688 002094e5
	ldrb     r0, [r2, #0x519]         ; 0224C68C 1905d2e5
	ldr      r1, [r2, #0x508]         ; 0224C690 081592e5
	ldrsb    r0, [sl, r0]             ; 0224C694 d0009ae1
	add      r0, r0, #0xa             ; 0224C698 0a0080e2
	add      r0, r2, r0, lsl #3       ; 0224C69C 800182e0
	ldr      r0, [r0, #0x2fc]         ; 0224C6A0 fc0290e5
	b        .loc_0224C764            ; 0224C6A4 2e0000ea
.loc_0224C6A8:
	mov      r0, sl                   ; 0224C6A8 0a00a0e1
	bl       BattleListPlayers        ; 0224C6AC 9c1000eb
	ldr      r3, [r4]                 ; 0224C6B0 003094e5
	ldrb     r0, [r3, #0x519]         ; 0224C6B4 1905d3e5
	ldrsb    r0, [sl, r0]             ; 0224C6B8 d0009ae1
	cmp      r0, #0                   ; 0224C6BC 000050e3
	blt      .loc_0224C6FC            ; 0224C6C0 0d0000ba
	add      r1, r0, #0xa             ; 0224C6C4 0a1080e2
	add      r1, r3, r1, lsl #3       ; 0224C6C8 811183e0
	ldr      r2, [r1, #0x300]         ; 0224C6CC 002391e5
	ldr      r1, [r3, #0x50c]         ; 0224C6D0 0c1593e5
	cmp      r2, r1                   ; 0224C6D4 010052e1
	bge      .loc_0224C6E8            ; 0224C6D8 020000aa
	mov      r1, r6                   ; 0224C6DC 0610a0e1
	mov      r2, fp                   ; 0224C6E0 0b20a0e1
	b        .loc_0224C6F4            ; 0224C6E4 020000ea
.loc_0224C6E8:
	ble      .loc_0224C6FC            ; 0224C6E8 030000da
	mov      r1, r6                   ; 0224C6EC 0610a0e1
	sub      r2, r1, #4               ; 0224C6F0 042041e2
.loc_0224C6F4:
	mov      r3, #2                   ; 0224C6F4 0230a0e3
	bl       UnitSub_022482F8         ; 0224C6F8 feeeffeb
.loc_0224C6FC:
	ldr      r3, [r4]                 ; 0224C6FC 003094e5
	ldrb     r0, [r3, #0x51a]         ; 0224C700 1a05d3e5
	ldrsb    r0, [sl, r0]             ; 0224C704 d0009ae1
	cmp      r0, #0                   ; 0224C708 000050e3
	blt      .loc_0224C748            ; 0224C70C 0d0000ba
	add      r1, r0, #0xa             ; 0224C710 0a1080e2
	add      r1, r3, r1, lsl #3       ; 0224C714 811183e0
	ldr      r2, [r1, #0x300]         ; 0224C718 002391e5
	ldr      r1, [r3, #0x514]         ; 0224C71C 141593e5
	cmp      r2, r1                   ; 0224C720 010052e1
	bge      .loc_0224C734            ; 0224C724 020000aa
	mov      r1, #0                   ; 0224C728 0010a0e3
	mov      r2, #4                   ; 0224C72C 0420a0e3
	b        .loc_0224C740            ; 0224C730 020000ea
.loc_0224C734:
	ble      .loc_0224C748            ; 0224C734 030000da
	mov      r1, #0                   ; 0224C738 0010a0e3
	sub      r2, r1, #4               ; 0224C73C 042041e2
.loc_0224C740:
	mov      r3, #2                   ; 0224C740 0230a0e3
	bl       UnitSub_022482F8         ; 0224C744 ebeeffeb
.loc_0224C748:
	ldr      r2, [r4]                 ; 0224C748 002094e5
	ldrb     r0, [r2, #0x519]         ; 0224C74C 1905d2e5
	ldr      r1, [r2, #0x50c]         ; 0224C750 0c1592e5
	ldrsb    r0, [sl, r0]             ; 0224C754 d0009ae1
	add      r0, r0, #0xa             ; 0224C758 0a0080e2
	add      r0, r2, r0, lsl #3       ; 0224C75C 800182e0
	ldr      r0, [r0, #0x300]         ; 0224C760 000390e5
.loc_0224C764:
	cmp      r1, r0                   ; 0224C764 000051e1
	ldreq    r0, [r2, #0x500]         ; 0224C768 00059205
	addeq    r0, r0, #1               ; 0224C76C 01008002
	streq    r0, [r2, #0x500]         ; 0224C770 00058205
	b        .loc_0224C870            ; 0224C774 3d0000ea
.loc_0224C778:
	mov      r0, sl                   ; 0224C778 0a00a0e1
	bl       BattleListPlayers        ; 0224C77C 681000eb
	ldr      r2, [r4]                 ; 0224C780 002094e5
	ldrb     r0, [r2, #0x519]         ; 0224C784 1905d2e5
	ldrsb    r1, [sl, r0]             ; 0224C788 d0109ae1
	cmp      r1, #0                   ; 0224C78C 000051e3
	ldrbge   r8, [r2, #0x51a]         ; 0224C790 1a85d2a5
	ldrsbge  r3, [sl, r8]             ; 0224C794 d8309aa1
	cmpge    r3, #0                   ; 0224C798 000053a3
	blt      .loc_0224C7D0            ; 0224C79C 0b0000ba
	mul      r0, r1, r5               ; 0224C7A0 910500e0
	add      r3, sp, #0x5a            ; 0224C7A4 5a308de2
	ldrsb    r1, [r3, r8]             ; 0224C7A8 d81093e1
	ldr      r7, [pc, #0x130]         ; 0224C7AC 30719fe5
	strb     r1, [r7, r0]             ; 0224C7B0 0010c7e7
	ldrb     r0, [r2, #0x51a]         ; 0224C7B4 1a05d2e5
	ldrb     r1, [r2, #0x519]         ; 0224C7B8 1915d2e5
	ldrsb    r0, [sl, r0]             ; 0224C7BC d0009ae1
	ldrsb    r3, [r3, r1]             ; 0224C7C0 d13093e1
	mul      r1, r0, r5               ; 0224C7C4 900501e0
	strb     r3, [r7, r1]             ; 0224C7C8 0130c7e7
	b        .loc_0224C81C            ; 0224C7CC 120000ea
.loc_0224C7D0:
	cmp      r1, #0                   ; 0224C7D0 000051e3
	blt      .loc_0224C7F8            ; 0224C7D4 070000ba
	ldrb     r8, [r2, #0x51a]         ; 0224C7D8 1a85d2e5
	ldrsb    r3, [sl, r8]             ; 0224C7DC d8309ae1
	cmp      r3, #0                   ; 0224C7E0 000053e3
	mullt    r0, r1, r5               ; 0224C7E4 910500b0
	addlt    r1, sp, #0x5a            ; 0224C7E8 5a108db2
	ldrsblt  r1, [r1, r8]             ; 0224C7EC d81091b1
	strblt   r1, [r7, r0]             ; 0224C7F0 0010c7b7
	blt      .loc_0224C81C            ; 0224C7F4 080000ba
.loc_0224C7F8:
	cmp      r1, #0                   ; 0224C7F8 000051e3
	bge      .loc_0224C81C            ; 0224C7FC 060000aa
	ldrb     r1, [r2, #0x51a]         ; 0224C800 1a15d2e5
	ldrsb    r3, [sl, r1]             ; 0224C804 d1309ae1
	cmp      r3, #0                   ; 0224C808 000053e3
	mulge    r1, r3, r5               ; 0224C80C 930501a0
	addge    r3, sp, #0x5a            ; 0224C810 5a308da2
	ldrsbge  r0, [r3, r0]             ; 0224C814 d00093a1
	strbge   r0, [r7, r1]             ; 0224C818 0100c7a7
.loc_0224C81C:
	ldr      r0, [pc, #-0x8cc]        ; 0224C81C cc081fe5
	str      r0, [r2, #0x500]         ; 0224C820 000582e5
	ldr      r2, [r4]                 ; 0224C824 002094e5
	mov      r0, sl                   ; 0224C828 0a00a0e1
	ldrb     r1, [r2, #0x51a]         ; 0224C82C 1a15d2e5
	strb     r1, [r2, #0x519]         ; 0224C830 1915c2e5
	ldr      r1, [r4]                 ; 0224C834 001094e5
	strb     r6, [r1, #0x51a]         ; 0224C838 1a65c1e5
	bl       BattleListPlayers        ; 0224C83C 381000eb
.loc_0224C840:
	ldr      r2, [r4]                 ; 0224C840 002094e5
	ldrb     r1, [r2, #0x519]         ; 0224C844 1915d2e5
	ldrsb    r0, [sl, r1]             ; 0224C848 d1009ae1
	cmp      r0, #0                   ; 0224C84C 000050e3
	sublt    r0, r1, #1               ; 0224C850 010041b2
	strblt   r0, [r2, #0x519]         ; 0224C854 1905c2b5
	blt      .loc_0224C840            ; 0224C858 f8ffffba
	ldrb     r1, [r2, #0x518]         ; 0224C85C 1815d2e5
	mov      r0, #1                   ; 0224C860 0100a0e3
.loc_0224C864:
	add      r1, r1, #1               ; 0224C864 011081e2
	strb     r1, [r2, #0x518]         ; 0224C868 1815c2e5
.loc_0224C86C:
	bl       UnitSub_0225EAA0         ; 0224C86C 8b4800eb
.loc_0224C870:
	ldr      r0, [pc, #0x60]          ; 0224C870 60009fe5
	mov      r1, #0                   ; 0224C874 0010a0e3
	ldr      r3, [r0]                 ; 0224C878 003090e5
	ldrb     r2, [r3, #0x51c]         ; 0224C87C 1c25d3e5
	cmp      r2, #0                   ; 0224C880 000052e3
	bne      .loc_0224C8B4            ; 0224C884 0a00001a
	ldrb     r1, [r3, #0x51b]         ; 0224C888 1b15d3e5
	add      sp, sp, #0x90            ; 0224C88C 90d08de2
	add      r1, r1, #1               ; 0224C890 011081e2
	strb     r1, [r3, #0x51b]         ; 0224C894 1b15c3e5
	ldr      r1, [r0]                 ; 0224C898 001090e5
	ldrb     r0, [r1, #0x51b]         ; 0224C89C 1b05d1e5
	cmp      r0, #0x64                ; 0224C8A0 640050e3
	ldrbhs   r0, [r1, #0x51c]         ; 0224C8A4 1c05d125
	addhs    r0, r0, #1               ; 0224C8A8 01008022
	strbhs   r0, [r1, #0x51c]         ; 0224C8AC 1c05c125
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224C8B0 f88fbde8
.loc_0224C8B4:
	ldrb     r2, [r3, #0x51b]         ; 0224C8B4 1b25d3e5
	sub      r2, r2, #1               ; 0224C8B8 012042e2
	strb     r2, [r3, #0x51b]         ; 0224C8BC 1b25c3e5
	ldr      r2, [r0]                 ; 0224C8C0 002090e5
	ldrb     r0, [r2, #0x51b]         ; 0224C8C4 1b05d2e5
	cmp      r0, #0x28                ; 0224C8C8 280050e3
	strbls   r1, [r2, #0x51c]         ; 0224C8CC 1c15c295
	add      sp, sp, #0x90            ; 0224C8D0 90d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224C8D4 f88fbde8
	.word    0x0225F900          ; 0224C8D8
	.word    0x0225FBB0          ; 0224C8DC
	.word    0x00000578          ; 0224C8E0
	.word    0x0225FBEA          ; 0224C8E4


UnitSub_0224C8E8::
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224C8E8, 0x274 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224C8E8 f84f2de9
	sub      sp, sp, #0x20            ; 0224C8EC 20d04de2
	ldr      r0, [pc, #0x258]         ; 0224C8F0 58029fe5
	ldr      r0, [r0]                 ; 0224C8F4 000090e5
	add      r0, r0, #0x500           ; 0224C8F8 050c80e2
	ldrsh    r1, [r0, #0x2e]          ; 0224C8FC fe12d0e1
	cmp      r1, #0                   ; 0224C900 000051e3
	bne      .loc_0224C934            ; 0224C904 0a00001a
	add      r2, r1, #1               ; 0224C908 012081e2
	mov      r4, #0x60                ; 0224C90C 6040a0e3
	strh     r2, [r0, #0x2e]          ; 0224C910 be22c0e1
	mov      r1, r4                   ; 0224C914 0410a0e1
	mov      r0, #0                   ; 0224C918 0000a0e3
	bl       PaletteGetPtr            ; 0224C91C 47cbf8eb
	ldr      r1, [pc, #0x228]         ; 0224C920 28129fe5
	mov      r2, r4                   ; 0224C924 0420a0e1
	ldr      r1, [r1]                 ; 0224C928 001091e5
	ldr      r1, [r1, #0x53c]         ; 0224C92C 3c1591e5
	bl       MiCpuCopy8               ; 0224C930 f2edf6eb
.loc_0224C934:
	ldr      r0, [pc, #0x214]         ; 0224C934 14029fe5
	ldr      r0, [r0]                 ; 0224C938 000090e5
	add      r0, r0, #0x500           ; 0224C93C 050c80e2
	ldrsh    r1, [r0, #0x30]          ; 0224C940 f013d0e1
	cmp      r1, #0                   ; 0224C944 000051e3
	bne      .loc_0224C978            ; 0224C948 0a00001a
	add      r1, r1, #1               ; 0224C94C 011081e2
	strh     r1, [r0, #0x30]          ; 0224C950 b013c0e1
	mov      r0, #0                   ; 0224C954 0000a0e3
	mov      r1, #0x90                ; 0224C958 9010a0e3
	bl       PaletteGetPtr            ; 0224C95C 37cbf8eb
	ldr      r1, [pc, #0x1e8]         ; 0224C960 e8119fe5
	mov      r2, #0xa0                ; 0224C964 a020a0e3
	ldr      r1, [r1]                 ; 0224C968 001091e5
	ldr      r1, [r1, #0x53c]         ; 0224C96C 3c1591e5
	add      r1, r1, #0x60            ; 0224C970 601081e2
	bl       MiCpuCopy8               ; 0224C974 e1edf6eb
.loc_0224C978:
	ldr      r0, [pc, #0x1d0]         ; 0224C978 d0019fe5
	ldr      r0, [r0]                 ; 0224C97C 000090e5
	add      r0, r0, #0x500           ; 0224C980 050c80e2
	ldrsh    r1, [r0, #0x32]          ; 0224C984 f213d0e1
	cmp      r1, #0                   ; 0224C988 000051e3
	bne      .loc_0224C9B8            ; 0224C98C 0900001a
	add      r1, r1, #1               ; 0224C990 011081e2
	strh     r1, [r0, #0x32]          ; 0224C994 b213c0e1
	mov      r0, #0                   ; 0224C998 0000a0e3
	mov      r1, #0x60                ; 0224C99C 6010a0e3
	bl       PaletteGetPtr            ; 0224C9A0 26cbf8eb
	ldr      r1, [pc, #0x1a4]         ; 0224C9A4 a4119fe5
	mov      r2, #0xc0                ; 0224C9A8 c020a0e3
	ldr      r1, [r1]                 ; 0224C9AC 001091e5
	ldr      r1, [r1, #0x53c]         ; 0224C9B0 3c1591e5
	bl       MiCpuCopy8               ; 0224C9B4 d1edf6eb
.loc_0224C9B8:
	mov      r4, #0                   ; 0224C9B8 0040a0e3
.loc_0224C9BC:
	ldr      r0, [pc, #0x18c]         ; 0224C9BC 8c019fe5
	ldr      ip, [r0]                 ; 0224C9C0 00c090e5
	add      r1, ip, r4               ; 0224C9C4 04108ce0
	add      r0, r1, #0x500           ; 0224C9C8 050c81e2
	ldrsb    r0, [r0, #0x26]          ; 0224C9CC d602d0e1
	cmp      r0, #0                   ; 0224C9D0 000050e3
	bne      .loc_0224CB34            ; 0224C9D4 5600001a
	add      r0, ip, r4, lsl #2       ; 0224C9D8 04018ce0
	ldr      r0, [r0, #0x290]         ; 0224C9DC 900290e5
	cmn      r0, #1                   ; 0224C9E0 010070e3
	beq      .loc_0224CB20            ; 0224C9E4 4d00000a
	ldrb     r2, [r1, #0x4f4]         ; 0224C9E8 f424d1e5
	ldr      r1, [pc, #0x160]         ; 0224C9EC 60119fe5
	mov      r0, #0x114               ; 0224C9F0 450fa0e3
	mla      r0, r2, r0, r1           ; 0224C9F4 921020e0
	ldr      r0, [r0, #0x34]          ; 0224C9F8 340090e5
	lsl      r2, r4, #4               ; 0224C9FC 0422a0e1
	cmp      r0, #0                   ; 0224CA00 000050e3
	mov      r3, #0                   ; 0224CA04 0030a0e3
	bne      .loc_0224CAB0            ; 0224CA08 2800001a
	mov      fp, #0x32                ; 0224CA0C 32b0a0e3
	ldr      r7, [pc, #0x140]         ; 0224CA10 40719fe5
	add      r8, sp, #0               ; 0224CA14 00808de2
	mov      r6, fp                   ; 0224CA18 0b60a0e1
.loc_0224CA1C:
	ldr      r5, [ip, #0x53c]         ; 0224CA1C 3c559ce5
	add      r0, r3, #1               ; 0224CA20 010083e2
	lsl      r1, r3, #1               ; 0224CA24 8310a0e1
	add      r3, r5, r2, lsl #1       ; 0224CA28 823085e0
	ldrh     sb, [r1, r3]             ; 0224CA2C b39091e1
	lsl      r0, r0, #0x10            ; 0224CA30 0008a0e1
	asr      r3, r0, #0x10            ; 0224CA34 4038a0e1
	and      sl, sb, #0x1f            ; 0224CA38 1fa009e2
	mov      r0, #0x32                ; 0224CA3C 3200a0e3
	smulbb   r5, sl, r0               ; 0224CA40 8a0065e1
	and      r0, sb, #0x3e0           ; 0224CA44 3e0e09e2
	and      sb, sb, #0x7c00          ; 0224CA48 1f9b09e2
	lsl      r0, r0, #0xb             ; 0224CA4C 8005a0e1
	lsl      sb, sb, #6               ; 0224CA50 0993a0e1
	lsr      r0, r0, #0x10            ; 0224CA54 2008a0e1
	lsr      sl, sb, #0x10            ; 0224CA58 29a8a0e1
	mul      sb, r0, fp               ; 0224CA5C 900b09e0
	mul      r0, sl, r6               ; 0224CA60 9a0600e0
	smull    lr, sl, r7, r5           ; 0224CA64 97e5cae0
	lsr      r5, r5, #0x1f            ; 0224CA68 a55fa0e1
	add      sl, r5, sl, asr #5       ; 0224CA6C caa285e0
	lsl      lr, sl, #0x10            ; 0224CA70 0ae8a0e1
	smull    r5, sl, r7, sb           ; 0224CA74 9759cae0
	lsr      r5, sb, #0x1f            ; 0224CA78 a95fa0e1
	add      sl, r5, sl, asr #5       ; 0224CA7C caa285e0
	lsl      r5, sl, #0x10            ; 0224CA80 0a58a0e1
	lsr      sb, r5, #0xb             ; 0224CA84 a595a0e1
	smull    r5, sl, r7, r0           ; 0224CA88 9750cae0
	lsr      r0, r0, #0x1f            ; 0224CA8C a00fa0e1
	add      sl, r0, sl, asr #5       ; 0224CA90 caa280e0
	lsl      r0, sl, #0x10            ; 0224CA94 0a08a0e1
	orr      r0, sb, r0, lsr #6       ; 0224CA98 200389e1
	orr      r0, r0, lr, lsr #16      ; 0224CA9C 2e0880e1
	cmp      r3, #0x10                ; 0224CAA0 100053e3
	strh     r0, [r8, r1]             ; 0224CAA4 b10088e1
	blt      .loc_0224CA1C            ; 0224CAA8 dbffffba
	b        .loc_0224CB08            ; 0224CAAC 150000ea
.loc_0224CAB0:
	add      r7, sp, #0               ; 0224CAB0 00708de2
.loc_0224CAB4:
	ldr      r0, [ip, #0x53c]         ; 0224CAB4 3c059ce5
	add      r5, r3, #1               ; 0224CAB8 015083e2
	lsl      r1, r3, #1               ; 0224CABC 8310a0e1
	add      r0, r0, r2, lsl #1       ; 0224CAC0 820080e0
	ldrh     r0, [r1, r0]             ; 0224CAC4 b00091e1
	lsl      r3, r5, #0x10            ; 0224CAC8 0538a0e1
	asr      r3, r3, #0x10            ; 0224CACC 4338a0e1
	and      r5, r0, #0x3e0           ; 0224CAD0 3e5e00e2
	and      r6, r0, #0x7c00          ; 0224CAD4 1f6b00e2
	asr      r5, r5, #5               ; 0224CAD8 c552a0e1
	asr      r8, r6, #0xa             ; 0224CADC 4685a0e1
	lsl      r6, r5, #0x10            ; 0224CAE0 0568a0e1
	and      r0, r0, #0x1f            ; 0224CAE4 1f0000e2
	lsl      r5, r8, #0x10            ; 0224CAE8 0858a0e1
	lsr      r6, r6, #0xb             ; 0224CAEC a665a0e1
	lsl      r0, r0, #0x10            ; 0224CAF0 0008a0e1
	orr      r5, r6, r5, lsr #6       ; 0224CAF4 255386e1
	orr      r0, r5, r0, lsr #16      ; 0224CAF8 200885e1
	strh     r0, [r7, r1]             ; 0224CAFC b10087e1
	cmp      r3, #0x10                ; 0224CB00 100053e3
	blt      .loc_0224CAB4            ; 0224CB04 eaffffba
.loc_0224CB08:
	add      r0, r4, #6               ; 0224CB08 060084e2
	lsl      r1, r0, #4               ; 0224CB0C 0012a0e1
	add      r3, sp, #0               ; 0224CB10 00308de2
	mov      r0, #0                   ; 0224CB14 0000a0e3
	mov      r2, #0x10                ; 0224CB18 1020a0e3
	bl       Sub_0207F60C             ; 0224CB1C bacaf8eb
.loc_0224CB20:
	ldr      r0, [pc, #0x28]          ; 0224CB20 28009fe5
	mov      r1, #1                   ; 0224CB24 0110a0e3
	ldr      r0, [r0]                 ; 0224CB28 000090e5
	add      r0, r0, r4               ; 0224CB2C 040080e0
	strb     r1, [r0, #0x526]         ; 0224CB30 2615c0e5
.loc_0224CB34:
	add      r0, r4, #1               ; 0224CB34 010084e2
	lsl      r0, r0, #0x10            ; 0224CB38 0008a0e1
	asr      r4, r0, #0x10            ; 0224CB3C 4048a0e1
	cmp      r4, #8                   ; 0224CB40 080054e3
	blt      .loc_0224C9BC            ; 0224CB44 9cffffba
	add      sp, sp, #0x20            ; 0224CB48 20d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224CB4C f88fbde8
	.word    0x0225F900          ; 0224CB50
	.word    0x0225FB7C          ; 0224CB54
	.word    0x51EB851F          ; 0224CB58


UnitSub_0224CB5C::
; Leaf function (calls nothing)
; arm at 0x0224CB5C, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224CB5C 10402de9
	mov      r4, r0                   ; 0224CB60 0040a0e1
	add      r0, r4, #6               ; 0224CB64 060084e2
	lsl      r1, r0, #4               ; 0224CB68 0012a0e1
	mov      r0, #0                   ; 0224CB6C 0000a0e3
	bl       PaletteGetPtr            ; 0224CB70 b2caf8eb
	ldr      r1, [pc, #0x14]          ; 0224CB74 14109fe5
	mov      r2, #0x20                ; 0224CB78 2020a0e3
	ldr      r1, [r1]                 ; 0224CB7C 001091e5
	ldr      r1, [r1, #0x53c]         ; 0224CB80 3c1591e5
	add      r1, r1, r4, lsl #5       ; 0224CB84 841281e0
	bl       MiCpuCopy8               ; 0224CB88 5cedf6eb
	pop      {r4, pc}                 ; 0224CB8C 1080bde8
	.word    0x0225F900          ; 0224CB90


BattleSub_0224CB94::
; General logic (not yet identified)
; arm at 0x0224CB94, 0x6C bytes
; calls: BattleGetTargets
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224CB94 10402de9
	ldr      r4, [pc, #0x5c]          ; 0224CB98 5c409fe5
	mov      lr, #1                   ; 0224CB9C 01e0a0e3
	ldr      r2, [r4]                 ; 0224CBA0 002094e5
	mov      ip, #0                   ; 0224CBA4 00c0a0e3
	add      r2, r2, #0x900           ; 0224CBA8 092c82e2
	strh     lr, [r2, #0xea]          ; 0224CBAC baeec2e1
	ldr      r2, [r4]                 ; 0224CBB0 002094e5
	mov      r3, #0x20                ; 0224CBB4 2030a0e3
	add      r2, r2, #0x900           ; 0224CBB8 092c82e2
	strh     ip, [r2, #0xf2]          ; 0224CBBC b2cfc2e1
	ldr      r2, [r4]                 ; 0224CBC0 002094e5
	strb     r0, [r2, #0x9f0]         ; 0224CBC4 f009c2e5
	ldr      r2, [r4]                 ; 0224CBC8 002094e5
	mov      r0, lr                   ; 0224CBCC 0e00a0e1
	strb     r1, [r2, #0x9ef]         ; 0224CBD0 ef19c2e5
	ldr      r2, [r4]                 ; 0224CBD4 002094e5
	mov      r1, ip                   ; 0224CBD8 0c10a0e1
	strb     ip, [r2, #0x9ee]         ; 0224CBDC eec9c2e5
	ldr      r2, [r4]                 ; 0224CBE0 002094e5
	add      r2, r2, #0x900           ; 0224CBE4 092c82e2
	strh     r3, [r2, #0xec]          ; 0224CBE8 bc3ec2e1
	bl       BattleGetTargets         ; 0224CBEC 000e00eb
	ldr      r1, [r4]                 ; 0224CBF0 001094e5
	strb     r0, [r1, #0x9f1]         ; 0224CBF4 f109c1e5
	pop      {r4, pc}                 ; 0224CBF8 1080bde8
	.word    0x0225F900          ; 0224CBFC


BattleSub_0224CC00::
; Leaf function (calls nothing)
; arm at 0x0224CC00, 0x14 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 0224CC00 08009fe5
	ldr      r0, [r0]                 ; 0224CC04 000090e5
	ldrb     r0, [r0, #0x9f0]         ; 0224CC08 f009d0e5
	bx       lr                       ; 0224CC0C 1eff2fe1
	.word    0x0225F900          ; 0224CC10


BattleSub_0224CC14::
; Leaf function (calls nothing)
; arm at 0x0224CC14, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0224CC14 18009fe5
	ldr      r0, [r0]                 ; 0224CC18 000090e5
	add      r0, r0, #0x900           ; 0224CC1C 090c80e2
	ldrsh    r0, [r0, #0xea]          ; 0224CC20 fa0ed0e1
	cmp      r0, #0                   ; 0224CC24 000050e3
	moveq    r0, #1                   ; 0224CC28 0100a003
	movne    r0, #0                   ; 0224CC2C 0000a013
	bx       lr                       ; 0224CC30 1eff2fe1
	.word    0x0225F900          ; 0224CC34


BattleSub_0224CC38::
; Leaf function (calls nothing)
; arm at 0x0224CC38, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0224CC38 18009fe5
	ldr      r0, [r0]                 ; 0224CC3C 000090e5
	add      r0, r0, #0x900           ; 0224CC40 090c80e2
	ldrsh    r1, [r0, #0xea]          ; 0224CC44 fa1ed0e1
	cmp      r1, #0                   ; 0224CC48 000051e3
	movne    r1, #1                   ; 0224CC4C 0110a013
	strhne   r1, [r0, #0xf2]          ; 0224CC50 b21fc011
	bx       lr                       ; 0224CC54 1eff2fe1
	.word    0x0225F900          ; 0224CC58


BattleSub_0224CC5C::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224CC5C, 0xB8 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0224CC5C 30402de9
	sub      sp, sp, #0xc             ; 0224CC60 0cd04de2
	ldr      r5, [pc, #0xa4]          ; 0224CC64 a4509fe5
	mov      r4, #0                   ; 0224CC68 0040a0e3
	ldr      r1, [r5]                 ; 0224CC6C 001095e5
	mov      r0, r4                   ; 0224CC70 0400a0e1
	add      r1, r1, #0x1a4           ; 0224CC74 691f81e2
	add      r2, r1, #0x800           ; 0224CC78 022b81e2
	mov      r1, #0xb                 ; 0224CC7C 0b10a0e3
	bl       Memset_020CA784          ; 0224CC80 bff6f9eb
	mvn      r2, #0                   ; 0224CC84 0020e0e3
.loc_0224CC88:
	ldr      r1, [r5]                 ; 0224CC88 001095e5
	add      r0, r4, #1               ; 0224CC8C 010084e2
	add      r1, r1, r4, lsl #2       ; 0224CC90 041181e0
	str      r2, [r1, #0x990]         ; 0224CC94 902981e5
	ldr      r1, [r5]                 ; 0224CC98 001095e5
	lsl      r0, r0, #0x10            ; 0224CC9C 0008a0e1
	add      r1, r1, r4, lsl #2       ; 0224CCA0 041181e0
	str      r2, [r1, #0x968]         ; 0224CCA4 682981e5
	ldr      r1, [r5]                 ; 0224CCA8 001095e5
	add      r1, r1, r4, lsl #2       ; 0224CCAC 041181e0
	asr      r4, r0, #0x10            ; 0224CCB0 4048a0e1
	str      r2, [r1, #0x97c]         ; 0224CCB4 7c2981e5
	cmp      r4, #5                   ; 0224CCB8 050054e3
	blt      .loc_0224CC88            ; 0224CCBC f1ffffba
	mov      r0, #0x40                ; 0224CCC0 4000a0e3
	mov      r4, #0                   ; 0224CCC4 0040a0e3
	str      r0, [sp]                 ; 0224CCC8 00008de5
	mov      r0, #0x20                ; 0224CCCC 2000a0e3
	str      r0, [sp, #4]             ; 0224CCD0 04008de5
	mov      r0, r4                   ; 0224CCD4 0400a0e1
	mov      r2, r4                   ; 0224CCD8 0420a0e1
	mov      r3, r4                   ; 0224CCDC 0430a0e1
	mov      r1, #1                   ; 0224CCE0 0110a0e3
	str      r4, [sp, #8]             ; 0224CCE4 08408de5
	bl       GfxDrawClipped           ; 0224CCE8 01c2f8eb
	ldr      r1, [pc, #0x1c]          ; 0224CCEC 1c109fe5
	ldr      r0, [r1]                 ; 0224CCF0 000091e5
	add      r0, r0, #0x900           ; 0224CCF4 090c80e2
	strh     r4, [r0, #0xea]          ; 0224CCF8 ba4ec0e1
	ldr      r0, [r1]                 ; 0224CCFC 000091e5
	add      r0, r0, #0x900           ; 0224CD00 090c80e2
	strh     r4, [r0, #0xe8]          ; 0224CD04 b84ec0e1
	add      sp, sp, #0xc             ; 0224CD08 0cd08de2
	pop      {r4, r5, pc}             ; 0224CD0C 3080bde8
	.word    0x0225F900          ; 0224CD10


BattleSub_0224CD14::
; General logic (not yet identified)
; arm at 0x0224CD14, 0x74 bytes
; calls: BattleSub_0224CD88, BattleSub_022423B8, BattleSub_022422E8
; called from 2 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0224CD14 30402de9
	sub      sp, sp, #0xc             ; 0224CD18 0cd04de2
	bl       BattleSub_0224CD88       ; 0224CD1C 190000eb
	mov      r5, #0                   ; 0224CD20 0050a0e3
	mov      r0, #0x40                ; 0224CD24 4000a0e3
	mov      r4, #1                   ; 0224CD28 0140a0e3
	str      r0, [sp]                 ; 0224CD2C 00008de5
	mov      r0, #0x20                ; 0224CD30 2000a0e3
	str      r0, [sp, #4]             ; 0224CD34 04008de5
	mov      r0, r5                   ; 0224CD38 0500a0e1
	mov      r1, r4                   ; 0224CD3C 0410a0e1
	mov      r2, r5                   ; 0224CD40 0520a0e1
	mov      r3, r5                   ; 0224CD44 0530a0e1
	str      r5, [sp, #8]             ; 0224CD48 08508de5
	bl       GfxDrawClipped           ; 0224CD4C e8c1f8eb
	mov      r3, #0x64                ; 0224CD50 6430a0e3
	mov      r0, r5                   ; 0224CD54 0500a0e1
	mov      r1, #2                   ; 0224CD58 0210a0e3
	mov      r2, #0x38                ; 0224CD5C 3820a0e3
	str      r3, [sp]                 ; 0224CD60 00308de5
	bl       BlendSetPercent          ; 0224CD64 56ccf8eb
	mov      r0, r5                   ; 0224CD68 0500a0e1
	bl       BattleSub_022423B8       ; 0224CD6C 91d5ffeb
	mov      r2, r4                   ; 0224CD70 0420a0e1
	mov      r0, r5                   ; 0224CD74 0500a0e1
	mov      r1, r5                   ; 0224CD78 0510a0e1
	bl       BattleSub_022422E8       ; 0224CD7C 59d5ffeb
	add      sp, sp, #0xc             ; 0224CD80 0cd08de2
	pop      {r4, r5, pc}             ; 0224CD84 3080bde8


BattleSub_0224CD88::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224CD88, 0x7C bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224CD88 38402de9
	ldr      r5, [pc, #0x6c]          ; 0224CD8C 6c509fe5
	mov      r4, #0                   ; 0224CD90 0040a0e3
.loc_0224CD94:
	ldr      r0, [r5]                 ; 0224CD94 000095e5
	add      r0, r0, #0x990           ; 0224CD98 990e80e2
	add      r0, r0, r4, lsl #2       ; 0224CD9C 040180e0
	bl       Sub_020CA9B0             ; 0224CDA0 02f7f9eb
	ldr      r0, [r5]                 ; 0224CDA4 000095e5
	add      r0, r0, #0x168           ; 0224CDA8 5a0f80e2
	add      r0, r0, #0x800           ; 0224CDAC 020b80e2
	add      r0, r0, r4, lsl #2       ; 0224CDB0 040180e0
	bl       Sub_020CA9D4             ; 0224CDB4 06f7f9eb
	ldr      r0, [r5]                 ; 0224CDB8 000095e5
	add      r0, r0, #0x17c           ; 0224CDBC 5f0f80e2
	add      r0, r0, #0x800           ; 0224CDC0 020b80e2
	add      r0, r0, r4, lsl #2       ; 0224CDC4 040180e0
	bl       Sub_020CA9D4             ; 0224CDC8 01f7f9eb
	add      r0, r4, #1               ; 0224CDCC 010084e2
	lsl      r0, r0, #0x10            ; 0224CDD0 0008a0e1
	asr      r4, r0, #0x10            ; 0224CDD4 4048a0e1
	cmp      r4, #5                   ; 0224CDD8 050054e3
	blt      .loc_0224CD94            ; 0224CDDC ecffffba
	ldr      r1, [pc, #0x18]          ; 0224CDE0 18109fe5
	mov      r0, #0                   ; 0224CDE4 0000a0e3
	ldr      r2, [r1]                 ; 0224CDE8 002091e5
	mov      r1, #0xb                 ; 0224CDEC 0b10a0e3
	add      r2, r2, #0x1a4           ; 0224CDF0 692f82e2
	add      r2, r2, #0x800           ; 0224CDF4 022b82e2
	bl       Sub_020CA888             ; 0224CDF8 a2f6f9eb
	pop      {r3, r4, r5, pc}         ; 0224CDFC 3880bde8
	.word    0x0225F900          ; 0224CE00


BattleSub_0224CE04::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224CE04, 0x164 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0224CE04 f8432de9
	ldr      r0, [pc, #0x154]         ; 0224CE08 54019fe5
	mov      r2, #0                   ; 0224CE0C 0020a0e3
	ldr      ip, [r0]                 ; 0224CE10 00c090e5
	mov      r6, r2                   ; 0224CE14 0260a0e1
	ldrb     r4, [ip, #0x9f0]         ; 0224CE18 f049dce5
	mov      r1, r2                   ; 0224CE1C 0210a0e1
	mov      r5, #1                   ; 0224CE20 0150a0e3
	mov      r0, r4                   ; 0224CE24 0400a0e1
.loc_0224CE28:
	tst      r4, r5, lsl r6           ; 0224CE28 150614e1
	beq      .loc_0224CE44            ; 0224CE2C 0400000a
	ldrb     r3, [ip, #0x9f1]         ; 0224CE30 f139dce5
	tst      r3, r5, lsl r6           ; 0224CE34 150613e1
	addne    r2, r2, #1               ; 0224CE38 01208212
	lslne    r2, r2, #0x10            ; 0224CE3C 0228a011
	asrne    r2, r2, #0x10            ; 0224CE40 4228a011
.loc_0224CE44:
	add      r3, r6, #1               ; 0224CE44 013086e2
	lsl      r3, r3, #0x10            ; 0224CE48 0338a0e1
	asr      r6, r3, #0x10            ; 0224CE4C 4368a0e1
	cmp      r6, #5                   ; 0224CE50 050056e3
	blt      .loc_0224CE28            ; 0224CE54 f3ffffba
	mov      r3, r4                   ; 0224CE58 0430a0e1
	tst      r4, #1                   ; 0224CE5C 010014e3
	bne      .loc_0224CEDC            ; 0224CE60 1d00001a
	ldrb     lr, [ip, #0x9f1]         ; 0224CE64 f1e9dce5
	mov      r7, #0                   ; 0224CE68 0070a0e3
	mov      r6, #1                   ; 0224CE6C 0160a0e3
.loc_0224CE70:
	asr      r3, r3, #1               ; 0224CE70 c330a0e1
	and      r3, r3, #0xff            ; 0224CE74 ff3003e2
	tst      lr, r3                   ; 0224CE78 03001ee1
	beq      .loc_0224CEC0            ; 0224CE7C 0f00000a
	mov      r8, r1                   ; 0224CE80 0180a0e1
	mov      sb, r1                   ; 0224CE84 0190a0e1
.loc_0224CE88:
	tst      r3, r6, lsl sb           ; 0224CE88 160913e1
	beq      .loc_0224CEA0            ; 0224CE8C 0300000a
	tst      lr, r6, lsl sb           ; 0224CE90 16091ee1
	addne    r5, r8, #1               ; 0224CE94 01508812
	lslne    r5, r5, #0x10            ; 0224CE98 0558a011
	asrne    r8, r5, #0x10            ; 0224CE9C 4588a011
.loc_0224CEA0:
	add      r5, sb, #1               ; 0224CEA0 015089e2
	lsl      r5, r5, #0x10            ; 0224CEA4 0558a0e1
	asr      sb, r5, #0x10            ; 0224CEA8 4598a0e1
	cmp      sb, #5                   ; 0224CEAC 050059e3
	blt      .loc_0224CE88            ; 0224CEB0 f4ffffba
	cmp      r2, r8                   ; 0224CEB4 080052e1
	movlt    r2, r8                   ; 0224CEB8 0820a0b1
	movlt    r0, r3                   ; 0224CEBC 0300a0b1
.loc_0224CEC0:
	tst      r3, #1                   ; 0224CEC0 010013e3
	bne      .loc_0224CEDC            ; 0224CEC4 0400001a
	add      r5, r7, #1               ; 0224CEC8 015087e2
	lsl      r5, r5, #0x10            ; 0224CECC 0558a0e1
	asr      r7, r5, #0x10            ; 0224CED0 4578a0e1
	cmp      r7, #4                   ; 0224CED4 040057e3
	blt      .loc_0224CE70            ; 0224CED8 e4ffffba
.loc_0224CEDC:
	mov      r5, #0                   ; 0224CEDC 0050a0e3
	tst      r4, #0x10                ; 0224CEE0 100014e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224CEE4 f883bd18
	ldrb     r6, [ip, #0x9f1]         ; 0224CEE8 f169dce5
	mov      sb, r5                   ; 0224CEEC 0590a0e1
	mov      r3, #1                   ; 0224CEF0 0130a0e3
.loc_0224CEF4:
	lsl      r1, r4, #1               ; 0224CEF4 8410a0e1
	and      r4, r1, #0xff            ; 0224CEF8 ff4001e2
	tst      r6, r4                   ; 0224CEFC 040016e1
	beq      .loc_0224CF44            ; 0224CF00 0f00000a
	mov      r7, r5                   ; 0224CF04 0570a0e1
	mov      r8, r5                   ; 0224CF08 0580a0e1
.loc_0224CF0C:
	tst      r4, r3, lsl r8           ; 0224CF0C 130814e1
	beq      .loc_0224CF24            ; 0224CF10 0300000a
	tst      r6, r3, lsl r8           ; 0224CF14 130816e1
	addne    r1, r7, #1               ; 0224CF18 01108712
	lslne    r1, r1, #0x10            ; 0224CF1C 0118a011
	asrne    r7, r1, #0x10            ; 0224CF20 4178a011
.loc_0224CF24:
	add      r1, r8, #1               ; 0224CF24 011088e2
	lsl      r1, r1, #0x10            ; 0224CF28 0118a0e1
	asr      r8, r1, #0x10            ; 0224CF2C 4188a0e1
	cmp      r8, #5                   ; 0224CF30 050058e3
	blt      .loc_0224CF0C            ; 0224CF34 f4ffffba
	cmp      r2, r7                   ; 0224CF38 070052e1
	movlt    r2, r7                   ; 0224CF3C 0720a0b1
	movlt    r0, r4                   ; 0224CF40 0400a0b1
.loc_0224CF44:
	tst      r4, #0x10                ; 0224CF44 100014e3
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224CF48 f883bd18
	add      r1, sb, #1               ; 0224CF4C 011089e2
	lsl      r1, r1, #0x10            ; 0224CF50 0118a0e1
	asr      sb, r1, #0x10            ; 0224CF54 4198a0e1
	cmp      sb, #4                   ; 0224CF58 040059e3
	blt      .loc_0224CEF4            ; 0224CF5C e4ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0224CF60 f883bde8
	.word    0x0225F900          ; 0224CF64


BattleSub_0224CF68::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224CF68, 0xCD0 bytes
; calls: BattleFindUnitIndex, UnitGetScreenPosition, UnitGetName, BattleSub_0224CE04, BattleSub_022423B8, Sub_0223F3A4, BattleSub_0223F4BC, BattleSub_0224CD14 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224CF68 f04f2de9
	sub      sp, sp, #0x7c            ; 0224CF6C 7cd04de2
	ldr      r5, [pc, #0xcac]         ; 0224CF70 ac5c9fe5
	mov      r8, #2                   ; 0224CF74 0280a0e3
	ldr      r0, [r5]                 ; 0224CF78 000095e5
	add      r0, r0, #0x900           ; 0224CF7C 090c80e2
	ldrsh    r0, [r0, #0xea]          ; 0224CF80 fa0ed0e1
	cmp      r0, #0                   ; 0224CF84 000050e3
	addeq    sp, sp, #0x7c            ; 0224CF88 7cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224CF8C f08fbd08
	mov      fp, #0                   ; 0224CF90 00b0a0e3
	mov      r4, #0x26                ; 0224CF94 2640a0e3
	mov      r7, #0x38                ; 0224CF98 3870a0e3
	mov      r6, #0x50                ; 0224CF9C 5060a0e3
	mov      r0, fp                   ; 0224CFA0 0b00a0e1
	mov      r1, r8                   ; 0224CFA4 0810a0e1
	mov      r2, r7                   ; 0224CFA8 0720a0e1
	mov      r3, r6                   ; 0224CFAC 0630a0e1
	str      r4, [sp]                 ; 0224CFB0 00408de5
	bl       BlendSetPercent          ; 0224CFB4 c2cbf8eb
	ldr      r0, [r5]                 ; 0224CFB8 000095e5
	add      r1, r0, #0x900           ; 0224CFBC 091c80e2
	ldrsh    r3, [r1, #0xea]          ; 0224CFC0 fa3ed1e1
	cmp      r3, #1                   ; 0224CFC4 010053e3
	bne      .loc_0224D384            ; 0224CFC8 ed00001a
	mov      r0, #0x140               ; 0224CFCC 050da0e3
	mov      r4, #1                   ; 0224CFD0 0140a0e3
	add      r7, sp, #0x58            ; 0224CFD4 58708de2
	str      r0, [sp]                 ; 0224CFD8 00008de5
	mov      r1, #0xa8                ; 0224CFDC a810a0e3
	str      r1, [sp, #4]             ; 0224CFE0 04108de5
	mov      r0, r7                   ; 0224CFE4 0700a0e1
	mov      r2, r4                   ; 0224CFE8 0420a0e1
	mov      r3, fp                   ; 0224CFEC 0b30a0e1
	mov      r1, #0xe                 ; 0224CFF0 0e10a0e3
	bl       Sub_020CA7AC             ; 0224CFF4 ecf5f9eb
	str      fp, [sp]                 ; 0224CFF8 00b08de5
	str      r7, [sp, #4]             ; 0224CFFC 04708de5
	ldr      r0, [r5]                 ; 0224D000 000095e5
	mov      r2, fp                   ; 0224D004 0b20a0e1
	add      r0, r0, #0x1a4           ; 0224D008 690f80e2
	add      r0, r0, #0x800           ; 0224D00C 020b80e2
	rsb      r1, r4, #0x710           ; 0224D010 711e64e2
	mov      r3, #0xb                 ; 0224D014 0b30a0e3
	bl       Sub_020CA7D4             ; 0224D018 edf5f9eb
	ldr      r0, [r5]                 ; 0224D01C 000095e5
	mov      sl, fp                   ; 0224D020 0ba0a0e1
	add      r0, r0, #0x900           ; 0224D024 090c80e2
	strh     r6, [r0, #0xe8]          ; 0224D028 b86ec0e1
	mov      r6, fp                   ; 0224D02C 0b60a0e1
	mvn      r4, #0                   ; 0224D030 0040e0e3
.loc_0224D034:
	and      r0, sl, #0xff            ; 0224D034 ff000ae2
	mov      r1, #2                   ; 0224D038 0210a0e3
	bl       BattleFindUnitIndex      ; 0224D03C 860d00eb
	movs     r8, r0                   ; 0224D040 0080b0e1
	bmi      .loc_0224D2D0            ; 0224D044 a100004a
	add      r1, sp, #0xe             ; 0224D048 0e108de2
	add      r2, sp, #0xc             ; 0224D04C 0c208de2
	bl       UnitGetScreenPosition    ; 0224D050 f5e0ffeb
	ldrsh    r2, [sp, #0xe]           ; 0224D054 fe20dde1
	mov      r0, r7                   ; 0224D058 0700a0e1
	mov      r1, #0x32                ; 0224D05C 3210a0e3
	str      r2, [sp]                 ; 0224D060 00208de5
	ldrsh    sb, [sp, #0xc]           ; 0224D064 fc90dde1
	mov      r2, #1                   ; 0224D068 0120a0e3
	mov      r3, r6                   ; 0224D06C 0630a0e1
	str      sb, [sp, #4]             ; 0224D070 04908de5
	bl       Sub_020CA7AC             ; 0224D074 ccf5f9eb
	stm      sp, {r6, r7}             ; 0224D078 c0008de8
	ldr      r0, [r5]                 ; 0224D07C 000095e5
	add      r1, sl, #2               ; 0224D080 02108ae2
	add      r0, r0, #0x1a4           ; 0224D084 690f80e2
	add      r0, r0, #0x800           ; 0224D088 020b80e2
	add      r0, r0, r1, lsl #2       ; 0224D08C 010180e0
	ldr      r1, [pc, #0xb90]         ; 0224D090 901b9fe5
	mov      r2, r6                   ; 0224D094 0620a0e1
	mov      r3, #6                   ; 0224D098 0630a0e3
	bl       Sub_020CA7D4             ; 0224D09C ccf5f9eb
	ldrsh    r2, [sp, #0xe]           ; 0224D0A0 fe20dde1
	mov      r0, r7                   ; 0224D0A4 0700a0e1
	mov      r1, #0x32                ; 0224D0A8 3210a0e3
	sub      r2, r2, #0x10            ; 0224D0AC 102042e2
	str      r2, [sp]                 ; 0224D0B0 00208de5
	ldrsh    sb, [sp, #0xc]           ; 0224D0B4 fc90dde1
	mov      r2, #1                   ; 0224D0B8 0120a0e3
	mov      r3, r6                   ; 0224D0BC 0630a0e1
	str      sb, [sp, #4]             ; 0224D0C0 04908de5
	bl       Sub_020CA7AC             ; 0224D0C4 b8f5f9eb
	stm      sp, {r6, r7}             ; 0224D0C8 c0008de8
	ldr      r0, [r5]                 ; 0224D0CC 000095e5
	add      r1, sl, #7               ; 0224D0D0 07108ae2
	add      r0, r0, #0x1a4           ; 0224D0D4 690f80e2
	add      r0, r0, #0x800           ; 0224D0D8 020b80e2
	add      r0, r0, r1, lsl #2       ; 0224D0DC 010180e0
	mov      r1, #0x2d                ; 0224D0E0 2d10a0e3
	mov      r2, r6                   ; 0224D0E4 0620a0e1
	mov      r3, #7                   ; 0224D0E8 0730a0e3
	bl       Sub_020CA7D4             ; 0224D0EC b8f5f9eb
	mov      r0, #2                   ; 0224D0F0 0200a0e3
	strb     r0, [sp, #0x3c]          ; 0224D0F4 3c00cde5
	mov      r0, #4                   ; 0224D0F8 0400a0e3
	str      r0, [sp, #0x40]          ; 0224D0FC 40008de5
	ldrsh    r2, [sp, #0xe]           ; 0224D100 fe20dde1
	ldr      r0, [pc, #0xb20]         ; 0224D104 200b9fe5
	mov      r1, #0x114               ; 0224D108 451fa0e3
	mla      sb, r8, r1, r0           ; 0224D10C 980129e0
	ldrsb    r1, [sb, #0x6f]          ; 0224D110 df16d9e1
	str      r6, [sp, #0x34]          ; 0224D114 34608de5
	str      r6, [sp, #0x38]          ; 0224D118 38608de5
	cmp      r1, #2                   ; 0224D11C 020051e3
	moveq    r0, #0xa                 ; 0224D120 0a00a003
	streq    r0, [sp, #0x40]          ; 0224D124 40008d05
	cmp      r1, #3                   ; 0224D128 030051e3
	moveq    r0, #0x10                ; 0224D12C 1000a003
	streq    r0, [sp, #0x40]          ; 0224D130 40008d05
	cmp      r1, #4                   ; 0224D134 040051e3
	moveq    r0, #0x16                ; 0224D138 1600a003
	streq    r0, [sp, #0x40]          ; 0224D13C 40008d05
	cmp      r1, #5                   ; 0224D140 050051e3
	moveq    r0, #0x1c                ; 0224D144 1c00a003
	streq    r0, [sp, #0x40]          ; 0224D148 40008d05
	mov      r0, #0x31                ; 0224D14C 3100a0e3
	ldrsh    r1, [sp, #0xc]           ; 0224D150 fc10dde1
	strb     r0, [sp, #0x4c]          ; 0224D154 4c00cde5
	mov      r0, #1                   ; 0224D158 0100a0e3
	strb     r0, [sp, #0x4d]          ; 0224D15C 4d00cde5
	ldr      r0, [sb, #0x34]          ; 0224D160 340099e5
	str      r1, [sp, #0x48]          ; 0224D164 48108de5
	ldr      r1, [sb, #0x38]          ; 0224D168 381099e5
	str      r0, [sp, #0x50]          ; 0224D16C 50008de5
	add      r0, sp, #0x34            ; 0224D170 34008de2
	str      r2, [sp, #0x44]          ; 0224D174 44208de5
	str      r1, [sp, #0x54]          ; 0224D178 54108de5
	bl       BarCreate                ; 0224D17C aa36f9eb
	ldr      r1, [r5]                 ; 0224D180 001095e5
	add      r1, r1, sl, lsl #2       ; 0224D184 0a1181e0
	str      r0, [r1, #0x990]         ; 0224D188 900981e5
	ldr      r0, [r5]                 ; 0224D18C 000095e5
	add      r0, r0, sl, lsl #2       ; 0224D190 0a0180e0
	ldr      r0, [r0, #0x968]         ; 0224D194 680990e5
	cmp      r0, r4                   ; 0224D198 040050e1
	bne      .loc_0224D200            ; 0224D19C 1700001a
	mov      r0, #0                   ; 0224D1A0 0000a0e3
	str      r0, [sp, #0x10]          ; 0224D1A4 10008de5
	str      r0, [sp, #0x14]          ; 0224D1A8 14008de5
	mov      r0, #2                   ; 0224D1AC 0200a0e3
	str      r0, [sp, #0x18]          ; 0224D1B0 18008de5
	mov      r0, #4                   ; 0224D1B4 0400a0e3
	str      r0, [sp, #0x1c]          ; 0224D1B8 1c008de5
	mov      r0, #0x31                ; 0224D1BC 3100a0e3
	ldrsh    r2, [sp, #0xe]           ; 0224D1C0 fe20dde1
	ldrsh    r1, [sp, #0xc]           ; 0224D1C4 fc10dde1
	str      r0, [sp, #0x28]          ; 0224D1C8 28008de5
	mov      r0, #1                   ; 0224D1CC 0100a0e3
	str      r0, [sp, #0x2c]          ; 0224D1D0 2c008de5
	mov      r0, #3                   ; 0224D1D4 0300a0e3
	str      r0, [sp, #0x30]          ; 0224D1D8 30008de5
	sub      r2, r2, #0x18            ; 0224D1DC 182042e2
	add      r1, r1, #8               ; 0224D1E0 081081e2
	add      r0, sp, #0x10            ; 0224D1E4 10008de2
	str      r2, [sp, #0x20]          ; 0224D1E8 20208de5
	str      r1, [sp, #0x24]          ; 0224D1EC 24108de5
	bl       Sub_0208D780             ; 0224D1F0 6201f9eb
	ldr      r1, [r5]                 ; 0224D1F4 001095e5
	add      r1, r1, sl, lsl #2       ; 0224D1F8 0a1181e0
	str      r0, [r1, #0x968]         ; 0224D1FC 680981e5
.loc_0224D200:
	mov      r0, r8                   ; 0224D200 0800a0e1
	bl       UnitGetName              ; 0224D204 a4c7ffeb
	mov      r1, r0                   ; 0224D208 0010a0e1
	ldr      r0, [r5]                 ; 0224D20C 000095e5
	add      r0, r0, sl, lsl #2       ; 0224D210 0a0180e0
	ldr      r0, [r0, #0x968]         ; 0224D214 680990e5
	bl       Sub_0208D950             ; 0224D218 cc01f9eb
	mov      r0, r8                   ; 0224D21C 0800a0e1
	bl       UnitGetName              ; 0224D220 9dc7ffeb
	bl       Memcpy_0201AD98          ; 0224D224 db36f7eb
	ldr      r1, [r5]                 ; 0224D228 001095e5
	add      r1, r1, sl, lsl #1       ; 0224D22C 8a1081e0
	add      r1, r1, #0x900           ; 0224D230 091c81e2
	strh     r0, [r1, #0xd4]          ; 0224D234 b40dc1e1
	ldrsb    r0, [sb, #0x6f]          ; 0224D238 df06d9e1
	ldr      r1, [r5]                 ; 0224D23C 001095e5
	sub      r2, r0, #1               ; 0224D240 012040e2
	mov      r0, #0x18                ; 0224D244 1800a0e3
	mul      r3, r2, r0               ; 0224D248 920003e0
	add      r0, r1, sl, lsl #1       ; 0224D24C 8a0081e0
	add      r0, r0, #0x900           ; 0224D250 090c80e2
	strh     r3, [r0, #0xde]          ; 0224D254 be3dc0e1
	ldr      r0, [r5]                 ; 0224D258 000095e5
	add      r0, r0, sl, lsl #2       ; 0224D25C 0a0180e0
	ldr      r0, [r0, #0x97c]         ; 0224D260 7c0990e5
	cmp      r0, r4                   ; 0224D264 040050e1
	bne      .loc_0224D2B8            ; 0224D268 1200001a
	mov      r0, #0                   ; 0224D26C 0000a0e3
	ldrsh    r2, [sp, #0xe]           ; 0224D270 fe20dde1
	ldrsh    r1, [sp, #0xc]           ; 0224D274 fc10dde1
	str      r0, [sp, #0x10]          ; 0224D278 10008de5
	mov      r0, #1                   ; 0224D27C 0100a0e3
	sub      r2, r2, #0x28            ; 0224D280 282042e2
	add      r1, r1, #0xc             ; 0224D284 0c1081e2
	str      r0, [sp, #0x14]          ; 0224D288 14008de5
	str      r0, [sp, #0x18]          ; 0224D28C 18008de5
	mov      r0, #3                   ; 0224D290 0300a0e3
	str      r0, [sp, #0x1c]          ; 0224D294 1c008de5
	str      r0, [sp, #0x30]          ; 0224D298 30008de5
	add      r0, sp, #0x10            ; 0224D29C 10008de2
	str      r2, [sp, #0x20]          ; 0224D2A0 20208de5
	str      r1, [sp, #0x24]          ; 0224D2A4 24108de5
	bl       Sub_0208D780             ; 0224D2A8 3401f9eb
	ldr      r1, [r5]                 ; 0224D2AC 001095e5
	add      r1, r1, sl, lsl #2       ; 0224D2B0 0a1181e0
	str      r0, [r1, #0x97c]         ; 0224D2B4 7c0981e5
.loc_0224D2B8:
	ldr      r0, [r5]                 ; 0224D2B8 000095e5
	ldrb     r2, [sb, #0x70]          ; 0224D2BC 7020d9e5
	add      r0, r0, sl, lsl #2       ; 0224D2C0 0a0180e0
	; ptr 0x0225F438
	ldr      r1, [pc, #0x964]         ; 0224D2C4 64199fe5
	ldr      r0, [r0, #0x97c]         ; 0224D2C8 7c0990e5
	bl       Sub_0208D8E0             ; 0224D2CC 8301f9eb
.loc_0224D2D0:
	add      r0, sl, #1               ; 0224D2D0 01008ae2
	lsl      r0, r0, #0x10            ; 0224D2D4 0008a0e1
	lsr      sl, r0, #0x10            ; 0224D2D8 20a8a0e1
	cmp      sl, #5                   ; 0224D2DC 05005ae3
	blo      .loc_0224D034            ; 0224D2E0 53ffff3a
	mov      r4, #0xeb                ; 0224D2E4 eb40a0e3
	mov      r0, r4                   ; 0224D2E8 0400a0e1
	bl       ImageLoad                ; 0224D2EC 8debf8eb
	mov      r1, #2                   ; 0224D2F0 0210a0e3
	mov      r0, #0                   ; 0224D2F4 0000a0e3
	str      r1, [sp]                 ; 0224D2F8 00108de5
	str      r0, [sp, #4]             ; 0224D2FC 04008de5
	mov      r2, r4                   ; 0224D300 0420a0e1
	mov      r3, r0                   ; 0224D304 0030a0e1
	mov      r1, #1                   ; 0224D308 0110a0e3
	str      r0, [sp, #8]             ; 0224D30C 08008de5
	bl       Sub_02087A48             ; 0224D310 cce9f8eb
	mov      r0, r4                   ; 0224D314 0400a0e1
	bl       Sub_020881FC             ; 0224D318 b7ebf8eb
	ldr      r4, [pc, #0x900]         ; 0224D31C 00499fe5
	ldr      r1, [r4]                 ; 0224D320 001094e5
	ldrb     r0, [r1, #0x9ef]         ; 0224D324 ef09d1e5
	cmp      r0, #0                   ; 0224D328 000050e3
	add      r0, r1, #0x900           ; 0224D32C 090c81e2
	beq      .loc_0224D340            ; 0224D330 0200000a
	mov      r1, #0x64                ; 0224D334 6410a0e3
	strh     r1, [r0, #0xea]          ; 0224D338 ba1ec0e1
	b        .loc_0224D354            ; 0224D33C 040000ea
.loc_0224D340:
	mov      r1, #0xc8                ; 0224D340 c810a0e3
	strh     r1, [r0, #0xea]          ; 0224D344 ba1ec0e1
	bl       BattleSub_0224CE04       ; 0224D348 adfeffeb
	ldr      r1, [r4]                 ; 0224D34C 001094e5
	strb     r0, [r1, #0x9f0]         ; 0224D350 f009c1e5
.loc_0224D354:
	ldr      r2, [r4]                 ; 0224D354 002094e5
	ldrb     r1, [r2, #0x9f0]         ; 0224D358 f019d2e5
	ldrb     r0, [r2, #0x9f1]         ; 0224D35C f109d2e5
	tst      r1, r0                   ; 0224D360 000011e1
	addeq    r0, r2, #0x900           ; 0224D364 090c8202
	moveq    r1, #0x12c               ; 0224D368 4b1fa003
	strheq   r1, [r0, #0xea]          ; 0224D36C ba1ec001
	mov      r0, #1                   ; 0224D370 0100a0e3
	bl       BattleSub_022423B8       ; 0224D374 0fd4ffeb
	add      r0, fp, #1               ; 0224D378 01008be2
	and      fp, r0, #0xff            ; 0224D37C ffb000e2
	b        .loc_0224D8D0            ; 0224D380 520100ea
.loc_0224D384:
	cmp      r3, #0x64                ; 0224D384 640053e3
	mov      r4, fp                   ; 0224D388 0b40a0e1
	bne      .loc_0224D3B0            ; 0224D38C 0700001a
	mov      r0, #0x65                ; 0224D390 6500a0e3
	strh     r0, [r1, #0xea]          ; 0224D394 ba0ec1e1
	ldr      r4, [r5]                 ; 0224D398 004095e5
	mov      r0, fp                   ; 0224D39C 0b00a0e1
	add      r1, r4, #0x900           ; 0224D3A0 091c84e2
	ldrh     r2, [r1, #0xec]          ; 0224D3A4 bc2ed1e1
	mov      r1, r8                   ; 0224D3A8 0810a0e1
	b        .loc_0224D8C0            ; 0224D3AC 430100ea
.loc_0224D3B0:
	cmp      r3, #0x65                ; 0224D3B0 650053e3
	mov      r2, #1                   ; 0224D3B4 0120a0e3
	bne      .loc_0224D4B8            ; 0224D3B8 3e00001a
	mov      r0, r2                   ; 0224D3BC 0200a0e1
	str      r0, [sp]                 ; 0224D3C0 00008de5
	mov      r2, r7                   ; 0224D3C4 0720a0e1
	mov      r0, #0xc0                ; 0224D3C8 c000a0e3
	mov      r1, #0xa8                ; 0224D3CC a810a0e3
	mov      r3, #0x10                ; 0224D3D0 1030a0e3
	mov      r6, fp                   ; 0224D3D4 0b60a0e1
	mov      r7, fp                   ; 0224D3D8 0b70a0e1
	str      fp, [sp, #4]             ; 0224D3DC 04b08de5
	bl       Sub_0223F3A4             ; 0224D3E0 efc7ffeb
	cmp      r0, #0                   ; 0224D3E4 000050e3
	addne    r0, fp, #1               ; 0224D3E8 01008b12
	lslne    r0, r0, #0x10            ; 0224D3EC 0008a011
	asrne    r6, r0, #0x10            ; 0224D3F0 4068a011
	bne      .loc_0224D40C            ; 0224D3F4 0400001a
	bl       BattleSub_0223F4BC       ; 0224D3F8 2fc8ffeb
	cmp      r0, #0                   ; 0224D3FC 000050e3
	addge    r0, fp, #1               ; 0224D400 01008ba2
	lslge    r0, r0, #0x10            ; 0224D404 0008a0a1
	asrge    r7, r0, #0x10            ; 0224D408 4078a0a1
.loc_0224D40C:
	bl       PadGetPressed            ; 0224D40C ebb3f8eb
	tst      r0, #1                   ; 0224D410 010010e3
	addne    r0, r7, #1               ; 0224D414 01008712
	lslne    r0, r0, #0x10            ; 0224D418 0008a011
	asrne    r7, r0, #0x10            ; 0224D41C 4078a011
	bne      .loc_0224D448            ; 0224D420 0800001a
	bl       PadGetPressed            ; 0224D424 e5b3f8eb
	tst      r0, #2                   ; 0224D428 020010e3
	ldreq    r0, [r5]                 ; 0224D42C 00009505
	addeq    r0, r0, #0x900           ; 0224D430 090c8002
	ldrsheq  r0, [r0, #0xf2]          ; 0224D434 f20fd001
	cmpeq    r0, #0                   ; 0224D438 00005003
	addne    r0, r6, #1               ; 0224D43C 01008612
	lslne    r0, r0, #0x10            ; 0224D440 0008a011
	asrne    r6, r0, #0x10            ; 0224D444 4068a011
.loc_0224D448:
	cmp      r7, #0                   ; 0224D448 000057e3
	beq      .loc_0224D464            ; 0224D44C 0400000a
	bl       BattleSub_0224CD14       ; 0224D450 2ffeffeb
	ldr      r0, [r5]                 ; 0224D454 000095e5
	add      r1, r0, #0x900           ; 0224D458 091c80e2
	mov      r0, #1                   ; 0224D45C 0100a0e3
	b        .loc_0224D490            ; 0224D460 0a0000ea
.loc_0224D464:
	cmp      r6, #0                   ; 0224D464 000056e3
	beq      .loc_0224D49C            ; 0224D468 0b00000a
	ldr      r0, [r5]                 ; 0224D46C 000095e5
	strb     r4, [r0, #0x9f0]         ; 0224D470 f049c0e5
	ldr      r0, [r5]                 ; 0224D474 000095e5
	add      r0, r0, #0x900           ; 0224D478 090c80e2
	strh     r4, [r0, #0xf2]          ; 0224D47C b24fc0e1
	bl       BattleSub_0224CD14       ; 0224D480 23feffeb
	ldr      r1, [r5]                 ; 0224D484 001095e5
	mov      r0, #2                   ; 0224D488 0200a0e3
	add      r1, r1, #0x900           ; 0224D48C 091c81e2
.loc_0224D490:
	strh     r4, [r1, #0xea]          ; 0224D490 ba4ec1e1
	bl       SoundEffectPlay          ; 0224D494 4efbf8eb
	bl       BattleSub_0224CD88       ; 0224D498 3afeffeb
.loc_0224D49C:
	ldr      r0, [r5]                 ; 0224D49C 000095e5
	add      r0, r0, #0x900           ; 0224D4A0 090c80e2
	ldrsh    r1, [r0, #0xe8]          ; 0224D4A4 f81ed0e1
	cmp      r1, #0                   ; 0224D4A8 000051e3
	subne    r1, r1, #8               ; 0224D4AC 08104112
	strhne   r1, [r0, #0xe8]          ; 0224D4B0 b81ec011
	b        .loc_0224D8AC            ; 0224D4B4 fc0000ea
.loc_0224D4B8:
	cmp      r3, #0xc8                ; 0224D4B8 c80053e3
	bne      .loc_0224D4FC            ; 0224D4BC 0e00001a
	ldrsh    r0, [r1, #0xe8]          ; 0224D4C0 f80ed1e1
	mov      r2, #0xc9                ; 0224D4C4 c920a0e3
	cmp      r0, #0                   ; 0224D4C8 000050e3
	subne    r0, r0, #8               ; 0224D4CC 08004012
	strhne   r0, [r1, #0xe8]          ; 0224D4D0 b80ec111
	ldr      r1, [r5]                 ; 0224D4D4 001095e5
	mov      r0, #0                   ; 0224D4D8 0000a0e3
	add      r1, r1, #0x900           ; 0224D4DC 091c81e2
	strh     r2, [r1, #0xea]          ; 0224D4E0 ba2ec1e1
	ldr      r4, [r5]                 ; 0224D4E4 004095e5
	mov      r3, r0                   ; 0224D4E8 0030a0e1
	add      r1, r4, #0x900           ; 0224D4EC 091c84e2
	ldrh     r2, [r1, #0xec]          ; 0224D4F0 bc2ed1e1
.loc_0224D4F4:
	mov      r1, #2                   ; 0224D4F4 0210a0e3
	b        .loc_0224D8C4            ; 0224D4F8 f10000ea
.loc_0224D4FC:
	cmp      r3, #0xc9                ; 0224D4FC c90053e3
	bne      .loc_0224D7D8            ; 0224D500 b400001a
	ldrb     r6, [r0, #0x9f0]         ; 0224D504 f069d0e5
	mov      r0, r2                   ; 0224D508 0200a0e1
	mov      r2, r7                   ; 0224D50C 0720a0e1
	str      r0, [sp]                 ; 0224D510 00008de5
	mov      r3, #0x10                ; 0224D514 1030a0e3
	mov      r0, #0xc0                ; 0224D518 c000a0e3
	mov      r1, #0xa8                ; 0224D51C a810a0e3
	mov      sl, fp                   ; 0224D520 0ba0a0e1
	mov      r7, fp                   ; 0224D524 0b70a0e1
	mov      r8, fp                   ; 0224D528 0b80a0e1
	str      fp, [sp, #4]             ; 0224D52C 04b08de5
	bl       Sub_0223F3A4             ; 0224D530 9bc7ffeb
	cmp      r0, #0                   ; 0224D534 000050e3
	addne    r0, fp, #1               ; 0224D538 01008b12
	lslne    r0, r0, #0x10            ; 0224D53C 0008a011
	asrne    r7, r0, #0x10            ; 0224D540 4078a011
	bne      .loc_0224D624            ; 0224D544 3600001a
	bl       BattleSub_0223F4BC       ; 0224D548 dbc7ffeb
	mov      sb, r0                   ; 0224D54C 0090a0e1
	mov      r0, #0x10                ; 0224D550 1000a0e3
	sub      r0, r0, #0x12            ; 0224D554 120040e2
	cmp      sb, r0                   ; 0224D558 000059e1
	addeq    r0, fp, #1               ; 0224D55C 01008b02
	lsleq    r0, r0, #0x10            ; 0224D560 0008a001
	asreq    sl, r0, #0x10            ; 0224D564 40a8a001
	beq      .loc_0224D624            ; 0224D568 2d00000a
	mov      r0, #0x10                ; 0224D56C 1000a0e3
	sub      r0, r0, #0x13            ; 0224D570 130040e2
	cmp      sb, r0                   ; 0224D574 000059e1
	addeq    r0, fp, #1               ; 0224D578 01008b02
	lsleq    r0, r0, #0x10            ; 0224D57C 0008a001
	asreq    r4, r0, #0x10            ; 0224D580 4048a001
	beq      .loc_0224D624            ; 0224D584 2600000a
	cmp      sb, #0                   ; 0224D588 000059e3
	blt      .loc_0224D624            ; 0224D58C 240000ba
	ldr      r1, [r5]                 ; 0224D590 001095e5
	ldrb     r0, [r1, #0x9f0]         ; 0224D594 f009d1e5
	ldrb     r1, [r1, #0x9f1]         ; 0224D598 f119d1e5
	tst      r1, r0                   ; 0224D59C 000011e1
	beq      .loc_0224D5BC            ; 0224D5A0 0500000a
	mov      r1, #1                   ; 0224D5A4 0110a0e3
	tst      r0, r1, lsl sb           ; 0224D5A8 110910e1
	addne    r0, fp, #1               ; 0224D5AC 01008b12
	lslne    r0, r0, #0x10            ; 0224D5B0 0008a011
	asrne    r8, r0, #0x10            ; 0224D5B4 4088a011
	bne      .loc_0224D624            ; 0224D5B8 1900001a
.loc_0224D5BC:
	mov      r5, #0                   ; 0224D5BC 0050a0e3
	mov      r1, r5                   ; 0224D5C0 0510a0e1
	bl       Sub_022508A8             ; 0224D5C4 b70c00eb
	cmp      sb, r0                   ; 0224D5C8 000059e1
	bge      .loc_0224D5D8            ; 0224D5CC 010000aa
	mov      r0, #1                   ; 0224D5D0 0100a0e3
	b        .loc_0224D5F0            ; 0224D5D4 050000ea
.loc_0224D5D8:
	ldr      r0, [pc, #0x644]         ; 0224D5D8 44069fe5
	mov      r1, #1                   ; 0224D5DC 0110a0e3
	ldr      r0, [r0]                 ; 0224D5E0 000090e5
	ldrb     r0, [r0, #0x9f0]         ; 0224D5E4 f009d0e5
	bl       Sub_022508A8             ; 0224D5E8 ae0c00eb
	mov      r0, r5                   ; 0224D5EC 0500a0e1
.loc_0224D5F0:
	bl       BattleSub_0224DC38       ; 0224D5F0 900100eb
	ldr      r0, [pc, #0x628]         ; 0224D5F4 28069fe5
	ldr      r0, [r0]                 ; 0224D5F8 000090e5
	ldrb     r0, [r0, #0x9f0]         ; 0224D5FC f009d0e5
	cmp      r0, r6                   ; 0224D600 060050e1
	beq      .loc_0224D624            ; 0224D604 0600000a
	mov      r5, #8                   ; 0224D608 0850a0e3
	mov      r0, r5                   ; 0224D60C 0500a0e1
	bl       SoundEffectStop          ; 0224D610 31fbf8eb
	mov      r0, r5                   ; 0224D614 0500a0e1
	bl       SoundEffectPlay          ; 0224D618 edfaf8eb
	add      r0, fp, #1               ; 0224D61C 01008be2
	and      fp, r0, #0xff            ; 0224D620 ffb000e2
.loc_0224D624:
	ldr      r5, [pc, #0x5f8]         ; 0224D624 f8559fe5
	mov      sb, #0                   ; 0224D628 0090a0e3
	ldr      r0, [r5]                 ; 0224D62C 000095e5
	add      r0, r0, #0x900           ; 0224D630 090c80e2
	ldrsh    r1, [r0, #0xe8]          ; 0224D634 f81ed0e1
	cmp      r1, #0                   ; 0224D638 000051e3
	subne    r1, r1, #8               ; 0224D63C 08104112
	strhne   r1, [r0, #0xe8]          ; 0224D640 b81ec011
	bl       Thunk_0207A3E0           ; 0224D644 65b3f8eb
	tst      r0, #0x20                ; 0224D648 200010e3
	bne      .loc_0224D658            ; 0224D64C 0100001a
	cmp      sl, #0                   ; 0224D650 00005ae3
	beq      .loc_0224D6BC            ; 0224D654 1800000a
.loc_0224D658:
	ldr      r3, [r5]                 ; 0224D658 003095e5
	ldrb     r1, [r3, #0x9f0]         ; 0224D65C f019d3e5
	tst      r1, #1                   ; 0224D660 010011e3
	bne      .loc_0224D6A8            ; 0224D664 0f00001a
	ldrb     r2, [r3, #0x9f1]         ; 0224D668 f129d3e5
	mov      r4, #0                   ; 0224D66C 0040a0e3
.loc_0224D670:
	asr      r0, r1, #1               ; 0224D670 c100a0e1
	and      r1, r0, #0xff            ; 0224D674 ff1000e2
	tst      r2, r1                   ; 0224D678 010012e1
	addne    r0, fp, #1               ; 0224D67C 01008b12
	strbne   r1, [r3, #0x9f0]         ; 0224D680 f019c315
	andne    fp, r0, #0xff            ; 0224D684 ffb00012
	bne      .loc_0224D6A8            ; 0224D688 0600001a
	tst      r1, #1                   ; 0224D68C 010011e3
	bne      .loc_0224D6A8            ; 0224D690 0400001a
	add      r0, r4, #1               ; 0224D694 010084e2
	lsl      r0, r0, #0x10            ; 0224D698 0008a0e1
	lsr      r4, r0, #0x10            ; 0224D69C 2048a0e1
	cmp      r4, #4                   ; 0224D6A0 040054e3
	blo      .loc_0224D670            ; 0224D6A4 f1ffff3a
.loc_0224D6A8:
	ldr      r0, [r5]                 ; 0224D6A8 000095e5
	ldrb     r0, [r0, #0x9f0]         ; 0224D6AC f009d0e5
	cmp      r0, r6                   ; 0224D6B0 060050e1
	beq      .loc_0224D7C0            ; 0224D6B4 4100000a
	b        .loc_0224D730            ; 0224D6B8 1c0000ea
.loc_0224D6BC:
	bl       Thunk_0207A3E0           ; 0224D6BC 47b3f8eb
	tst      r0, #0x10                ; 0224D6C0 100010e3
	bne      .loc_0224D6D0            ; 0224D6C4 0100001a
	cmp      r4, #0                   ; 0224D6C8 000054e3
	beq      .loc_0224D744            ; 0224D6CC 1c00000a
.loc_0224D6D0:
	ldr      r2, [r5]                 ; 0224D6D0 002095e5
	ldrb     r4, [r2, #0x9f0]         ; 0224D6D4 f049d2e5
	tst      r4, #0x10                ; 0224D6D8 100014e3
	bne      .loc_0224D720            ; 0224D6DC 0f00001a
	ldrb     r1, [r2, #0x9f1]         ; 0224D6E0 f119d2e5
	mov      r3, #0                   ; 0224D6E4 0030a0e3
.loc_0224D6E8:
	lsl      r0, r4, #1               ; 0224D6E8 8400a0e1
	and      r4, r0, #0xff            ; 0224D6EC ff4000e2
	tst      r1, r4                   ; 0224D6F0 040011e1
	addne    r0, fp, #1               ; 0224D6F4 01008b12
	strbne   r4, [r2, #0x9f0]         ; 0224D6F8 f049c215
	andne    fp, r0, #0xff            ; 0224D6FC ffb00012
	bne      .loc_0224D720            ; 0224D700 0600001a
	tst      r4, #0x10                ; 0224D704 100014e3
	bne      .loc_0224D720            ; 0224D708 0400001a
	add      r0, r3, #1               ; 0224D70C 010083e2
	lsl      r0, r0, #0x10            ; 0224D710 0008a0e1
	lsr      r3, r0, #0x10            ; 0224D714 2038a0e1
	cmp      r3, #4                   ; 0224D718 040053e3
	blo      .loc_0224D6E8            ; 0224D71C f1ffff3a
.loc_0224D720:
	ldr      r0, [r5]                 ; 0224D720 000095e5
	ldrb     r0, [r0, #0x9f0]         ; 0224D724 f009d0e5
	cmp      r0, r6                   ; 0224D728 060050e1
	beq      .loc_0224D7C0            ; 0224D72C 2300000a
.loc_0224D730:
	mov      r4, #8                   ; 0224D730 0840a0e3
	mov      r0, r4                   ; 0224D734 0400a0e1
	bl       SoundEffectStop          ; 0224D738 e7faf8eb
	mov      r0, r4                   ; 0224D73C 0400a0e1
	b        .loc_0224D7BC            ; 0224D740 1d0000ea
.loc_0224D744:
	bl       PadGetPressed            ; 0224D744 1db3f8eb
	tst      r0, #1                   ; 0224D748 010010e3
	cmpeq    r8, #0                   ; 0224D74C 00005803
	beq      .loc_0224D770            ; 0224D750 0600000a
	bl       BattleSub_0224CD14       ; 0224D754 6efdffeb
	ldr      r0, [r5]                 ; 0224D758 000095e5
	add      r0, r0, #0x900           ; 0224D75C 090c80e2
	strh     sb, [r0, #0xea]          ; 0224D760 ba9ec0e1
	bl       BattleSub_0224CD88       ; 0224D764 87fdffeb
	mov      r0, #1                   ; 0224D768 0100a0e3
	b        .loc_0224D7BC            ; 0224D76C 120000ea
.loc_0224D770:
	bl       PadGetPressed            ; 0224D770 12b3f8eb
	tst      r0, #2                   ; 0224D774 020010e3
	cmpeq    r7, #0                   ; 0224D778 00005703
	ldreq    r0, [r5]                 ; 0224D77C 00009505
	addeq    r0, r0, #0x900           ; 0224D780 090c8002
	ldrsheq  r0, [r0, #0xf2]          ; 0224D784 f20fd001
	cmpeq    r0, #0                   ; 0224D788 00005003
	beq      .loc_0224D7C0            ; 0224D78C 0b00000a
	ldr      r0, [r5]                 ; 0224D790 000095e5
	strb     sb, [r0, #0x9f0]         ; 0224D794 f099c0e5
	ldr      r0, [r5]                 ; 0224D798 000095e5
	add      r0, r0, #0x900           ; 0224D79C 090c80e2
	strh     sb, [r0, #0xf2]          ; 0224D7A0 b29fc0e1
	bl       BattleSub_0224CD14       ; 0224D7A4 5afdffeb
	ldr      r0, [r5]                 ; 0224D7A8 000095e5
	add      r0, r0, #0x900           ; 0224D7AC 090c80e2
	strh     sb, [r0, #0xea]          ; 0224D7B0 ba9ec0e1
	bl       BattleSub_0224CD88       ; 0224D7B4 73fdffeb
	mov      r0, #2                   ; 0224D7B8 0200a0e3
.loc_0224D7BC:
	bl       SoundEffectPlay          ; 0224D7BC 84faf8eb
.loc_0224D7C0:
	ldr      r4, [r5]                 ; 0224D7C0 004095e5
	mov      r0, #0                   ; 0224D7C4 0000a0e3
	add      r1, r4, #0x900           ; 0224D7C8 091c84e2
	ldrh     r2, [r1, #0xec]          ; 0224D7CC bc2ed1e1
	mov      r3, r0                   ; 0224D7D0 0030a0e1
	b        .loc_0224D4F4            ; 0224D7D4 46ffffea
.loc_0224D7D8:
	cmp      r3, #0x12c               ; 0224D7D8 4b0f53e3
	bne      .loc_0224D804            ; 0224D7DC 0800001a
	ldrsh    r0, [r1, #0xe8]          ; 0224D7E0 f80ed1e1
	cmp      r0, #0                   ; 0224D7E4 000050e3
	subne    r0, r0, #8               ; 0224D7E8 08004012
	strhne   r0, [r1, #0xe8]          ; 0224D7EC b80ec111
	ldr      r0, [r5]                 ; 0224D7F0 000095e5
	ldr      r1, [pc, #0x438]         ; 0224D7F4 38149fe5
	add      r0, r0, #0x900           ; 0224D7F8 090c80e2
	strh     r1, [r0, #0xea]          ; 0224D7FC ba1ec0e1
	b        .loc_0224D8D0            ; 0224D800 320000ea
.loc_0224D804:
	add      r0, r6, #0xdd            ; 0224D804 dd0086e2
	cmp      r3, r0                   ; 0224D808 000053e1
	bne      .loc_0224D8D0            ; 0224D80C 2f00001a
	ldrsh    r0, [r1, #0xe8]          ; 0224D810 f80ed1e1
	mov      r6, fp                   ; 0224D814 0b60a0e1
	mov      r3, #0x10                ; 0224D818 1030a0e3
	cmp      r0, #0                   ; 0224D81C 000050e3
	subne    r0, r0, #8               ; 0224D820 08004012
	strhne   r0, [r1, #0xe8]          ; 0224D824 b80ec111
	str      r2, [sp]                 ; 0224D828 00208de5
	mov      r0, #0xc0                ; 0224D82C c000a0e3
	mov      r1, #0xa8                ; 0224D830 a810a0e3
	mov      r2, #0x38                ; 0224D834 3820a0e3
	str      r4, [sp, #4]             ; 0224D838 04408de5
	bl       Sub_0223F3A4             ; 0224D83C d8c6ffeb
	cmp      r0, #0                   ; 0224D840 000050e3
	addne    r0, r6, #1               ; 0224D844 01008612
	lslne    r0, r0, #0x10            ; 0224D848 0008a011
	asrne    r6, r0, #0x10            ; 0224D84C 4068a011
	bl       PadGetPressed            ; 0224D850 dab2f8eb
	tst      r0, #2                   ; 0224D854 020010e3
	ldreq    r0, [r5]                 ; 0224D858 00009505
	addeq    r0, r0, #0x900           ; 0224D85C 090c8002
	ldrsheq  r0, [r0, #0xf2]          ; 0224D860 f20fd001
	cmpeq    r0, #0                   ; 0224D864 00005003
	addne    r0, r6, #1               ; 0224D868 01008612
	lslne    r0, r0, #0x10            ; 0224D86C 0008a011
	asrne    r6, r0, #0x10            ; 0224D870 4068a011
	cmp      r6, #0                   ; 0224D874 000056e3
	beq      .loc_0224D8AC            ; 0224D878 0b00000a
	ldr      r0, [r5]                 ; 0224D87C 000095e5
	strb     r4, [r0, #0x9f0]         ; 0224D880 f049c0e5
	ldr      r0, [r5]                 ; 0224D884 000095e5
	add      r0, r0, #0x900           ; 0224D888 090c80e2
	strh     r4, [r0, #0xf2]          ; 0224D88C b24fc0e1
	bl       BattleSub_0224CD14       ; 0224D890 1ffdffeb
	ldr      r1, [r5]                 ; 0224D894 001095e5
	mov      r0, #2                   ; 0224D898 0200a0e3
	add      r1, r1, #0x900           ; 0224D89C 091c81e2
	strh     r4, [r1, #0xea]          ; 0224D8A0 ba4ec1e1
	bl       SoundEffectPlay          ; 0224D8A4 4afaf8eb
	bl       BattleSub_0224CD88       ; 0224D8A8 36fdffeb
.loc_0224D8AC:
	ldr      r4, [r5]                 ; 0224D8AC 004095e5
	mov      r0, #0                   ; 0224D8B0 0000a0e3
	add      r1, r4, #0x900           ; 0224D8B4 091c84e2
	ldrh     r2, [r1, #0xec]          ; 0224D8B8 bc2ed1e1
	mov      r1, #2                   ; 0224D8BC 0210a0e3
.loc_0224D8C0:
	mov      r3, #1                   ; 0224D8C0 0130a0e3
.loc_0224D8C4:
	str      r2, [sp]                 ; 0224D8C4 00208de5
	ldrb     r2, [r4, #0x9f0]         ; 0224D8C8 f029d4e5
	bl       BattleSub_0223EA14       ; 0224D8CC 50c4ffeb
.loc_0224D8D0:
	ldr      r6, [pc, #0x34c]         ; 0224D8D0 4c639fe5
	mov      r1, #0                   ; 0224D8D4 0010a0e3
	ldr      r2, [r6]                 ; 0224D8D8 002096e5
	ldrb     r0, [r2, #0x9ee]         ; 0224D8DC ee09d2e5
	cmp      r0, #0                   ; 0224D8E0 000050e3
	add      r0, r2, #0x900           ; 0224D8E4 090c82e2
	bne      .loc_0224D918            ; 0224D8E8 0a00001a
	ldrh     r1, [r0, #0xec]          ; 0224D8EC bc1ed0e1
	add      r1, r1, #4               ; 0224D8F0 041081e2
	strh     r1, [r0, #0xec]          ; 0224D8F4 bc1ec0e1
	ldr      r1, [r6]                 ; 0224D8F8 001096e5
	add      r0, r1, #0x900           ; 0224D8FC 090c81e2
	ldrh     r0, [r0, #0xec]          ; 0224D900 bc0ed0e1
	cmp      r0, #0x64                ; 0224D904 640050e3
	ldrbhs   r0, [r1, #0x9ee]         ; 0224D908 ee09d125
	addhs    r0, r0, #1               ; 0224D90C 01008022
	strbhs   r0, [r1, #0x9ee]         ; 0224D910 ee09c125
	b        .loc_0224D938            ; 0224D914 070000ea
.loc_0224D918:
	ldrh     r2, [r0, #0xec]          ; 0224D918 bc2ed0e1
	sub      r2, r2, #4               ; 0224D91C 042042e2
	strh     r2, [r0, #0xec]          ; 0224D920 bc2ec0e1
	ldr      r2, [r6]                 ; 0224D924 002096e5
	add      r0, r2, #0x900           ; 0224D928 090c82e2
	ldrh     r0, [r0, #0xec]          ; 0224D92C bc0ed0e1
	cmp      r0, #0x20                ; 0224D930 200050e3
	strbls   r1, [r2, #0x9ee]         ; 0224D934 ee19c295
.loc_0224D938:
	cmp      fp, #0                   ; 0224D938 00005be3
	beq      .loc_0224D9CC            ; 0224D93C 2200000a
	mov      r4, #0                   ; 0224D940 0040a0e3
	mov      r7, r4                   ; 0224D944 0470a0e1
.loc_0224D948:
	add      r0, r4, #6               ; 0224D948 060084e2
	lsl      r0, r0, #0x10            ; 0224D94C 0008a0e1
	mov      r1, r7                   ; 0224D950 0710a0e1
	mov      r2, r7                   ; 0224D954 0720a0e1
	lsr      r0, r0, #0x10            ; 0224D958 2008a0e1
	bl       BattleSub_022422E8       ; 0224D95C 61d2ffeb
	add      r0, r4, #1               ; 0224D960 010084e2
	lsl      r0, r0, #0x10            ; 0224D964 0008a0e1
	lsr      r4, r0, #0x10            ; 0224D968 2048a0e1
	cmp      r4, #5                   ; 0224D96C 050054e3
	blo      .loc_0224D948            ; 0224D970 f4ffff3a
	ldr      r8, [pc, #0x2a8]         ; 0224D974 a8829fe5
	mov      r4, #0                   ; 0224D978 0040a0e3
	mov      r5, #1                   ; 0224D97C 0150a0e3
.loc_0224D980:
	mov      r1, r5                   ; 0224D980 0510a0e1
	and      r0, r7, #0xff            ; 0224D984 ff0007e2
	bl       BattleFindUnitIndex      ; 0224D988 330b00eb
	cmp      r0, #0                   ; 0224D98C 000050e3
	blt      .loc_0224D9B8            ; 0224D990 080000ba
	ldr      r1, [r8]                 ; 0224D994 001098e5
	ldrb     r1, [r1, #0x9f0]         ; 0224D998 f019d1e5
	tst      r1, r5, lsl r7           ; 0224D99C 150711e1
	beq      .loc_0224D9B8            ; 0224D9A0 0400000a
	lsl      r0, r0, #0x10            ; 0224D9A4 0008a0e1
	mov      r1, r5                   ; 0224D9A8 0510a0e1
	mov      r2, r4                   ; 0224D9AC 0420a0e1
	lsr      r0, r0, #0x10            ; 0224D9B0 2008a0e1
	bl       BattleSub_022422E8       ; 0224D9B4 4bd2ffeb
.loc_0224D9B8:
	add      r0, r7, #1               ; 0224D9B8 010087e2
	lsl      r0, r0, #0x10            ; 0224D9BC 0008a0e1
	lsr      r7, r0, #0x10            ; 0224D9C0 2078a0e1
	cmp      r7, #5                   ; 0224D9C4 050057e3
	blo      .loc_0224D980            ; 0224D9C8 ecffff3a
.loc_0224D9CC:
	ldr      r3, [r6]                 ; 0224D9CC 003096e5
	mov      r2, #0xa8                ; 0224D9D0 a820a0e3
	add      r0, r3, #0x900           ; 0224D9D4 090c83e2
	ldrsh    r1, [r0, #0xe8]          ; 0224D9D8 f81ed0e1
	add      r0, r3, #0x1a4           ; 0224D9DC 690f83e2
	add      r0, r0, #0x800           ; 0224D9E0 020b80e2
	add      r1, r1, #0xc0            ; 0224D9E4 c01081e2
	bl       Sub_020CA8EC             ; 0224D9E8 bff3f9eb
	ldr      r8, [pc, #0x238]         ; 0224D9EC 38829fe5
	mov      sl, #0                   ; 0224D9F0 00a0a0e3
	add      fp, sp, #0xe             ; 0224D9F4 0eb08de2
	mov      r7, #0x100               ; 0224D9F8 017ca0e3
	mvn      r4, #0                   ; 0224D9FC 0040e0e3
	mov      r5, #0x114               ; 0224DA00 455fa0e3
.loc_0224DA04:
	mov      r1, #2                   ; 0224DA04 0210a0e3
	and      r0, sl, #0xff            ; 0224DA08 ff000ae2
	bl       BattleFindUnitIndex      ; 0224DA0C 120b00eb
	cmp      r0, #0                   ; 0224DA10 000050e3
	blt      .loc_0224DC08            ; 0224DA14 7b0000ba
	smlabb   sb, r0, r5, r8           ; 0224DA18 808509e1
	ldr      r1, [sb, #0x34]          ; 0224DA1C 341099e5
	cmp      r1, #0                   ; 0224DA20 000051e3
	ble      .loc_0224DB68            ; 0224DA24 4f0000da
	mov      r1, fp                   ; 0224DA28 0b10a0e1
	add      r2, sp, #0xc             ; 0224DA2C 0c208de2
	bl       UnitGetScreenPosition    ; 0224DA30 7ddeffeb
	ldrsb    r0, [sb, #0x6f]          ; 0224DA34 df06d9e1
	ldrsh    r2, [sp, #0xc]           ; 0224DA38 fc20dde1
	cmp      r0, #1                   ; 0224DA3C 010050e3
	ldrsheq  r1, [sp, #0xe]           ; 0224DA40 fe10dd01
	sub      r2, r2, #3               ; 0224DA44 032042e2
	subeq    r1, r1, #0x10            ; 0224DA48 10104102
	strheq   r1, [sp, #0xe]           ; 0224DA4C be10cd01
	cmp      r0, #2                   ; 0224DA50 020050e3
	ldrsheq  r1, [sp, #0xe]           ; 0224DA54 fe10dd01
	subeq    r1, r1, #0x28            ; 0224DA58 28104102
	strheq   r1, [sp, #0xe]           ; 0224DA5C be10cd01
	cmp      r0, #3                   ; 0224DA60 030050e3
	ldrsheq  r1, [sp, #0xe]           ; 0224DA64 fe10dd01
	subeq    r1, r1, #0x40            ; 0224DA68 40104102
	strheq   r1, [sp, #0xe]           ; 0224DA6C be10cd01
	cmp      r0, #4                   ; 0224DA70 040050e3
	ldrsheq  r1, [sp, #0xe]           ; 0224DA74 fe10dd01
	subeq    r1, r1, #0x58            ; 0224DA78 58104102
	strheq   r1, [sp, #0xe]           ; 0224DA7C be10cd01
	cmp      r0, #5                   ; 0224DA80 050050e3
	ldrsheq  r0, [sp, #0xe]           ; 0224DA84 fe00dd01
	subeq    r0, r0, #0x70            ; 0224DA88 70004002
	strheq   r0, [sp, #0xe]           ; 0224DA8C be00cd01
	ldr      r0, [r6]                 ; 0224DA90 000096e5
	ldrsh    r1, [sp, #0xe]           ; 0224DA94 fe10dde1
	add      r0, r0, #0x1a4           ; 0224DA98 690f80e2
	add      r3, r0, #0x800           ; 0224DA9C 023b80e2
	add      r0, sl, #2               ; 0224DAA0 02008ae2
	add      r1, r1, #0xc             ; 0224DAA4 0c1081e2
	add      r0, r3, r0, lsl #2       ; 0224DAA8 000183e0
	bl       Sub_020CA8EC             ; 0224DAAC 8ef3f9eb
	ldr      r0, [r6]                 ; 0224DAB0 000096e5
	ldrsh    r2, [sp, #0xc]           ; 0224DAB4 fc20dde1
	add      r0, r0, #0x1a4           ; 0224DAB8 690f80e2
	add      r1, sl, #7               ; 0224DABC 07108ae2
	add      r0, r0, #0x800           ; 0224DAC0 020b80e2
	add      r0, r0, r1, lsl #2       ; 0224DAC4 010180e0
	ldrsh    r1, [sp, #0xe]           ; 0224DAC8 fe10dde1
	add      r2, r2, #5               ; 0224DACC 052082e2
	sub      r1, r1, #0x28            ; 0224DAD0 281041e2
	bl       Sub_020CA8EC             ; 0224DAD4 84f3f9eb
	ldr      r0, [r6]                 ; 0224DAD8 000096e5
	add      r0, r0, sl, lsl #2       ; 0224DADC 0a0180e0
	ldr      r0, [r0, #0x990]         ; 0224DAE0 900990e5
	cmp      r0, r4                   ; 0224DAE4 040050e1
	beq      .loc_0224DB00            ; 0224DAE8 0400000a
	ldrsh    r1, [sp, #0xe]           ; 0224DAEC fe10dde1
	ldrsh    r2, [sp, #0xc]           ; 0224DAF0 fc20dde1
	add      r1, r1, #0xc             ; 0224DAF4 0c1081e2
	sub      r2, r2, #3               ; 0224DAF8 032042e2
	bl       Sub_0209ADD4             ; 0224DAFC b434f9eb
.loc_0224DB00:
	ldr      r1, [r6]                 ; 0224DB00 001096e5
	add      r0, r1, sl, lsl #2       ; 0224DB04 0a0181e0
	ldr      r0, [r0, #0x968]         ; 0224DB08 680990e5
	cmp      r0, r4                   ; 0224DB0C 040050e1
	beq      .loc_0224DB40            ; 0224DB10 0a00000a
	add      r1, r1, sl, lsl #1       ; 0224DB14 8a1081e0
	add      r2, r1, #0x900           ; 0224DB18 092c81e2
	ldrsh    sb, [sp, #0xe]           ; 0224DB1C fe90dde1
	ldrsh    r1, [r2, #0xde]          ; 0224DB20 fe1dd2e1
	ldrsh    r3, [r2, #0xd4]          ; 0224DB24 f43dd2e1
	add      sb, sb, #0xe             ; 0224DB28 0e9089e2
	ldrsh    r2, [sp, #0xc]           ; 0224DB2C fc20dde1
	sub      r3, sb, r3, lsl #1       ; 0224DB30 833049e0
	add      r1, r1, r3               ; 0224DB34 031081e0
	add      r2, r2, #5               ; 0224DB38 052082e2
	bl       Sub_0208D814             ; 0224DB3C 34fff8eb
.loc_0224DB40:
	ldr      r0, [r6]                 ; 0224DB40 000096e5
	add      r0, r0, sl, lsl #2       ; 0224DB44 0a0180e0
	ldr      r0, [r0, #0x97c]         ; 0224DB48 7c0990e5
	cmp      r0, r4                   ; 0224DB4C 040050e1
	beq      .loc_0224DC08            ; 0224DB50 2c00000a
	ldrsh    r1, [sp, #0xe]           ; 0224DB54 fe10dde1
	ldrsh    r2, [sp, #0xc]           ; 0224DB58 fc20dde1
	sub      r1, r1, #0x24            ; 0224DB5C 241041e2
	sub      r2, r2, #3               ; 0224DB60 032042e2
	b        .loc_0224DC04            ; 0224DB64 260000ea
.loc_0224DB68:
	ldr      r0, [r6]                 ; 0224DB68 000096e5
	ldrsh    r1, [sp, #0xe]           ; 0224DB6C fe10dde1
	add      r0, r0, #0x1a4           ; 0224DB70 690f80e2
	add      r2, r0, #0x800           ; 0224DB74 022b80e2
	add      r0, sl, #2               ; 0224DB78 02008ae2
	add      r0, r2, r0, lsl #2       ; 0224DB7C 000182e0
	mov      r2, r7                   ; 0224DB80 0720a0e1
	bl       Sub_020CA8EC             ; 0224DB84 58f3f9eb
	ldr      r0, [r6]                 ; 0224DB88 000096e5
	add      r1, sl, #7               ; 0224DB8C 07108ae2
	add      r0, r0, #0x1a4           ; 0224DB90 690f80e2
	add      r0, r0, #0x800           ; 0224DB94 020b80e2
	add      r0, r0, r1, lsl #2       ; 0224DB98 010180e0
	ldrsh    r1, [sp, #0xe]           ; 0224DB9C fe10dde1
	mov      r2, r7                   ; 0224DBA0 0720a0e1
	bl       Sub_020CA8EC             ; 0224DBA4 50f3f9eb
	ldr      r0, [r6]                 ; 0224DBA8 000096e5
	add      r0, r0, sl, lsl #2       ; 0224DBAC 0a0180e0
	ldr      r0, [r0, #0x990]         ; 0224DBB0 900990e5
	cmp      r0, r4                   ; 0224DBB4 040050e1
	beq      .loc_0224DBC8            ; 0224DBB8 0200000a
	ldrsh    r1, [sp, #0xe]           ; 0224DBBC fe10dde1
	mov      r2, r7                   ; 0224DBC0 0720a0e1
	bl       Sub_0209ADD4             ; 0224DBC4 8234f9eb
.loc_0224DBC8:
	ldr      r0, [r6]                 ; 0224DBC8 000096e5
	add      r0, r0, sl, lsl #2       ; 0224DBCC 0a0180e0
	ldr      r0, [r0, #0x968]         ; 0224DBD0 680990e5
	cmp      r0, r4                   ; 0224DBD4 040050e1
	beq      .loc_0224DBE8            ; 0224DBD8 0200000a
	ldrsh    r1, [sp, #0xe]           ; 0224DBDC fe10dde1
	mov      r2, #0x100               ; 0224DBE0 012ca0e3
	bl       Sub_0208D814             ; 0224DBE4 0afff8eb
.loc_0224DBE8:
	ldr      r0, [r6]                 ; 0224DBE8 000096e5
	add      r0, r0, sl, lsl #2       ; 0224DBEC 0a0180e0
	ldr      r0, [r0, #0x97c]         ; 0224DBF0 7c0990e5
	cmp      r0, r4                   ; 0224DBF4 040050e1
	beq      .loc_0224DC08            ; 0224DBF8 0200000a
	ldrsh    r1, [sp, #0xe]           ; 0224DBFC fe10dde1
	mov      r2, #0x100               ; 0224DC00 012ca0e3
.loc_0224DC04:
	bl       Sub_0208D814             ; 0224DC04 02fff8eb
.loc_0224DC08:
	add      r0, sl, #1               ; 0224DC08 01008ae2
	lsl      r0, r0, #0x10            ; 0224DC0C 0008a0e1
	lsr      sl, r0, #0x10            ; 0224DC10 20a8a0e1
	cmp      sl, #5                   ; 0224DC14 05005ae3
	blo      .loc_0224DA04            ; 0224DC18 79ffff3a
	add      sp, sp, #0x7c            ; 0224DC1C 7cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224DC20 f08fbde8
	.word    0x0225F900          ; 0224DC24
	.word    0x000006CE          ; 0224DC28
	.word    0x0225FB7C          ; 0224DC2C
	.word    0x0225F438          ; 0224DC30
	.word    0x0000012D          ; 0224DC34


BattleSub_0224DC38::
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224DC38, 0xAC bytes
; called from 1 known site(s)
	.arm
	cmp      r0, #0                   ; 0224DC38 000050e3
	beq      .loc_0224DC90            ; 0224DC3C 1300000a
	ldr      r0, [pc, #0x98]          ; 0224DC40 98009fe5
	ldr      ip, [r0]                 ; 0224DC44 00c090e5
	ldrb     r2, [ip, #0x9f0]         ; 0224DC48 f029dce5
	tst      r2, #1                   ; 0224DC4C 010012e3
	bxne     lr                       ; 0224DC50 1eff2f11
	ldrb     r3, [ip, #0x9f1]         ; 0224DC54 f139dce5
	mov      r1, #0                   ; 0224DC58 0010a0e3
.loc_0224DC5C:
	asr      r0, r2, #1               ; 0224DC5C c200a0e1
	and      r2, r0, #0xff            ; 0224DC60 ff2000e2
	tst      r3, r2                   ; 0224DC64 020013e1
	strbne   r2, [ip, #0x9f0]         ; 0224DC68 f029cc15
	bxne     lr                       ; 0224DC6C 1eff2f11
	tst      r2, #1                   ; 0224DC70 010012e3
	bxne     lr                       ; 0224DC74 1eff2f11
	add      r0, r1, #1               ; 0224DC78 010081e2
	lsl      r0, r0, #0x10            ; 0224DC7C 0008a0e1
	asr      r1, r0, #0x10            ; 0224DC80 4018a0e1
	cmp      r1, #4                   ; 0224DC84 040051e3
	blt      .loc_0224DC5C            ; 0224DC88 f3ffffba
	bx       lr                       ; 0224DC8C 1eff2fe1
.loc_0224DC90:
	ldr      r0, [pc, #0x48]          ; 0224DC90 48009fe5
	ldr      r2, [r0]                 ; 0224DC94 002090e5
	ldrb     r3, [r2, #0x9f0]         ; 0224DC98 f039d2e5
	tst      r3, #0x10                ; 0224DC9C 100013e3
	bxne     lr                       ; 0224DCA0 1eff2f11
	ldrb     r1, [r2, #0x9f1]         ; 0224DCA4 f119d2e5
	mov      ip, #0                   ; 0224DCA8 00c0a0e3
.loc_0224DCAC:
	lsl      r0, r3, #1               ; 0224DCAC 8300a0e1
	and      r3, r0, #0xff            ; 0224DCB0 ff3000e2
	tst      r1, r3                   ; 0224DCB4 030011e1
	strbne   r3, [r2, #0x9f0]         ; 0224DCB8 f039c215
	bxne     lr                       ; 0224DCBC 1eff2f11
	tst      r3, #0x10                ; 0224DCC0 100013e3
	bxne     lr                       ; 0224DCC4 1eff2f11
	add      r0, ip, #1               ; 0224DCC8 01008ce2
	lsl      r0, r0, #0x10            ; 0224DCCC 0008a0e1
	asr      ip, r0, #0x10            ; 0224DCD0 40c8a0e1
	cmp      ip, #4                   ; 0224DCD4 04005ce3
	blt      .loc_0224DCAC            ; 0224DCD8 f3ffffba
	bx       lr                       ; 0224DCDC 1eff2fe1
	.word    0x0225F900          ; 0224DCE0


BattleSub_0224DCE4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224DCE4, 0xA0 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0224DCE4 10402de9
	ldr      r2, [pc, #0x88]          ; 0224DCE8 88209fe5
	mov      r4, #0                   ; 0224DCEC 0040a0e3
	ldr      r1, [r2]                 ; 0224DCF0 001092e5
	ldr      r3, [pc, #0x80]          ; 0224DCF4 80309fe5
	strb     r0, [r1, #0xbba]         ; 0224DCF8 ba0bc1e5
	ldr      r0, [r2]                 ; 0224DCFC 000092e5
	mov      r1, #0x114               ; 0224DD00 451fa0e3
	strb     r4, [r0, #0xbbb]         ; 0224DD04 bb4bc0e5
.loc_0224DD08:
	ldr      lr, [r2]                 ; 0224DD08 00e092e5
	ldrb     ip, [lr, #0xbba]         ; 0224DD0C bacbdee5
	mla      r0, ip, r1, r3           ; 0224DD10 9c3120e0
	add      r0, r0, r4, lsl #1       ; 0224DD14 840080e0
	ldrsh    r0, [r0, #0x40]          ; 0224DD18 f004d0e1
	cmp      r0, #0                   ; 0224DD1C 000050e3
	ldrbge   r0, [lr, #0xbbb]         ; 0224DD20 bb0bdea5
	addge    r0, r0, #1               ; 0224DD24 010080a2
	strbge   r0, [lr, #0xbbb]         ; 0224DD28 bb0bcea5
	add      r0, r4, #1               ; 0224DD2C 010084e2
	lsl      r0, r0, #0x10            ; 0224DD30 0008a0e1
	asr      r4, r0, #0x10            ; 0224DD34 4048a0e1
	cmp      r4, #4                   ; 0224DD38 040054e3
	blt      .loc_0224DD08            ; 0224DD3C f1ffffba
	ldr      r2, [pc, #0x30]          ; 0224DD40 30209fe5
	mov      r3, #1                   ; 0224DD44 0130a0e3
	ldr      r0, [r2]                 ; 0224DD48 000092e5
	mov      r1, #0x114               ; 0224DD4C 451fa0e3
	add      r0, r0, #0xb00           ; 0224DD50 0b0c80e2
	strh     r3, [r0, #0xb4]          ; 0224DD54 b43bc0e1
	ldr      r0, [r2]                 ; 0224DD58 000092e5
	ldr      r2, [pc, #0x1c]          ; 0224DD5C 1c209fe5
	ldrb     r3, [r0, #0xbba]         ; 0224DD60 ba3bd0e5
	add      r0, r0, #0xb00           ; 0224DD64 0b0c80e2
	mul      r1, r3, r1               ; 0224DD68 930101e0
	ldrsb    r1, [r2, r1]             ; 0224DD6C d11092e1
	strh     r1, [r0, #0xb8]          ; 0224DD70 b81bc0e1
	pop      {r4, pc}                 ; 0224DD74 1080bde8
	.word    0x0225F900          ; 0224DD78
	.word    0x0225FB7C          ; 0224DD7C
	.word    0x0225FBF6          ; 0224DD80


BattleSub_0224DD84::
; Leaf function (calls nothing)
; arm at 0x0224DD84, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x18]          ; 0224DD84 18009fe5
	ldr      r0, [r0]                 ; 0224DD88 000090e5
	add      r0, r0, #0xb00           ; 0224DD8C 0b0c80e2
	ldrsh    r0, [r0, #0xb4]          ; 0224DD90 f40bd0e1
	cmp      r0, #0                   ; 0224DD94 000050e3
	movne    r0, #1                   ; 0224DD98 0100a013
	moveq    r0, #0                   ; 0224DD9C 0000a003
	bx       lr                       ; 0224DDA0 1eff2fe1
	.word    0x0225F900          ; 0224DDA4


BattleSub_0224DDA8::
; Leaf function (calls nothing)
; arm at 0x0224DDA8, 0x30 bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x24]          ; 0224DDA8 24009fe5
	ldr      r0, [r0]                 ; 0224DDAC 000090e5
	add      r0, r0, #0xb00           ; 0224DDB0 0b0c80e2
	ldrsh    r1, [r0, #0xb4]          ; 0224DDB4 f41bd0e1
	cmp      r1, #0                   ; 0224DDB8 000051e3
	mvnne    r0, #1                   ; 0224DDBC 0100e013
	bxne     lr                       ; 0224DDC0 1eff2f11
	ldrsh    r0, [r0, #0xb8]          ; 0224DDC4 f80bd0e1
	cmp      r0, #0                   ; 0224DDC8 000050e3
	mvnlt    r0, #0                   ; 0224DDCC 0000e0b3
	bx       lr                       ; 0224DDD0 1eff2fe1
	.word    0x0225F900          ; 0224DDD4


BattleSub_0224DDD8::
; General logic (not yet identified)
; arm at 0x0224DDD8, 0xCC bytes
; calls: Sub_0223BFE0
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0224DDD8 18402de9
	sub      sp, sp, #0xc             ; 0224DDDC 0cd04de2
	ldr      r4, [pc, #0xb8]          ; 0224DDE0 b8409fe5
	ldr      r0, [r4]                 ; 0224DDE4 000094e5
	add      r0, r0, #0xb00           ; 0224DDE8 0b0c80e2
	ldrsh    r1, [r0, #0xb4]          ; 0224DDEC f41bd0e1
	cmp      r1, #3                   ; 0224DDF0 030051e3
	bne      .loc_0224DE8C            ; 0224DDF4 2400001a
	mvn      r1, #0                   ; 0224DDF8 0010e0e3
	strh     r1, [r0, #0xb8]          ; 0224DDFC b81bc0e1
	ldr      r1, [r4]                 ; 0224DE00 001094e5
	ldrb     r0, [r1, #0xbbc]         ; 0224DE04 bc0bd1e5
	cmp      r0, #0                   ; 0224DE08 000050e3
	beq      .loc_0224DE30            ; 0224DE0C 0700000a
	add      r0, r1, #0xb20           ; 0224DE10 b20e81e2
	bl       CanvasClear              ; 0224DE14 2dedf8eb
	ldr      r0, [r4]                 ; 0224DE18 000094e5
	add      r0, r0, #0xb20           ; 0224DE1C b20e80e2
	bl       GfxResourceFree          ; 0224DE20 fcecf8eb
	ldr      r0, [r4]                 ; 0224DE24 000094e5
	mov      r1, #0                   ; 0224DE28 0010a0e3
	strb     r1, [r0, #0xbbc]         ; 0224DE2C bc1bc0e5
.loc_0224DE30:
	ldr      r4, [pc, #0x68]          ; 0224DE30 68409fe5
	mov      r0, #0                   ; 0224DE34 0000a0e3
	ldr      r1, [r4]                 ; 0224DE38 001094e5
	mov      ip, #0x20                ; 0224DE3C 20c0a0e3
	add      r3, r1, #0xb00           ; 0224DE40 0b3c81e2
	ldrsh    lr, [r3, #0xb4]          ; 0224DE44 f4ebd3e1
	mov      r1, r0                   ; 0224DE48 0010a0e1
	mov      r2, r0                   ; 0224DE4C 0020a0e1
	add      lr, lr, #1               ; 0224DE50 01e08ee2
	strh     lr, [r3, #0xb4]          ; 0224DE54 b4ebc3e1
	str      ip, [sp]                 ; 0224DE58 00c08de5
	str      ip, [sp, #4]             ; 0224DE5C 04c08de5
	mov      r3, r0                   ; 0224DE60 0030a0e1
	str      r0, [sp, #8]             ; 0224DE64 08008de5
	bl       GfxDrawClipped           ; 0224DE68 a1bdf8eb
	bl       Sub_0223BFE0             ; 0224DE6C 5bb8ffeb
	ldr      r0, [r4]                 ; 0224DE70 000094e5
	mov      r1, #4                   ; 0224DE74 0410a0e3
	add      r0, r0, #0xb00           ; 0224DE78 0b0c80e2
	strh     r1, [r0, #0xb4]          ; 0224DE7C b41bc0e1
	add      sp, sp, #0xc             ; 0224DE80 0cd08de2
	mov      r0, #1                   ; 0224DE84 0100a0e3
	pop      {r3, r4, pc}             ; 0224DE88 1880bde8
.loc_0224DE8C:
	mov      r0, #1                   ; 0224DE8C 0100a0e3
	cmp      r1, #4                   ; 0224DE90 040051e3
	movne    r0, #0                   ; 0224DE94 0000a013
	add      sp, sp, #0xc             ; 0224DE98 0cd08de2
	pop      {r3, r4, pc}             ; 0224DE9C 1880bde8
	.word    0x0225F900          ; 0224DEA0


BattleSub_0224DEA4::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0224DEA4, 0x98 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224DEA4 38402de9
	ldr      r5, [pc, #0x88]          ; 0224DEA8 88509fe5
	mov      r4, #0                   ; 0224DEAC 0040a0e3
	ldr      r1, [r5]                 ; 0224DEB0 001095e5
	mov      r0, r4                   ; 0224DEB4 0400a0e1
	add      r2, r1, #0xb70           ; 0224DEB8 b72e81e2
	mov      r1, #0x10                ; 0224DEBC 1010a0e3
	bl       Memset_020CA784          ; 0224DEC0 2ff2f9eb
	mvn      r2, #0                   ; 0224DEC4 0020e0e3
.loc_0224DEC8:
	add      r0, r4, #1               ; 0224DEC8 010084e2
	ldr      r1, [r5]                 ; 0224DECC 001095e5
	lsl      r0, r0, #0x10            ; 0224DED0 0008a0e1
	add      r1, r1, r4, lsl #2       ; 0224DED4 041181e0
	asr      r4, r0, #0x10            ; 0224DED8 4048a0e1
	str      r2, [r1, #0xb00]         ; 0224DEDC 002b81e5
	cmp      r4, #8                   ; 0224DEE0 080054e3
	blt      .loc_0224DEC8            ; 0224DEE4 f7ffffba
	ldr      r1, [pc, #0x48]          ; 0224DEE8 48109fe5
	mov      r2, #1                   ; 0224DEEC 0120a0e3
	ldr      r0, [r1]                 ; 0224DEF0 000091e5
	mov      r3, #0                   ; 0224DEF4 0030a0e3
	strb     r2, [r0, #0xbbb]         ; 0224DEF8 bb2bc0e5
	ldr      r0, [r1]                 ; 0224DEFC 000091e5
	mov      r2, #0x100               ; 0224DF00 012ca0e3
	add      r0, r0, #0xb00           ; 0224DF04 0b0c80e2
	strh     r3, [r0, #0xb4]          ; 0224DF08 b43bc0e1
	ldr      r0, [r1]                 ; 0224DF0C 000091e5
	strb     r3, [r0, #0xbbc]         ; 0224DF10 bc3bc0e5
	ldr      r0, [r1]                 ; 0224DF14 000091e5
	add      r0, r0, #0xb00           ; 0224DF18 0b0c80e2
	strh     r2, [r0, #0xb6]          ; 0224DF1C b62bc0e1
	ldr      r0, [r1]                 ; 0224DF20 000091e5
	strb     r3, [r0, #0xbba]         ; 0224DF24 ba3bc0e5
	ldr      r0, [r1]                 ; 0224DF28 000091e5
	add      r0, r0, #0xb00           ; 0224DF2C 0b0c80e2
	strh     r3, [r0, #0xb8]          ; 0224DF30 b83bc0e1
	pop      {r3, r4, r5, pc}         ; 0224DF34 3880bde8
	.word    0x0225F900          ; 0224DF38


BattleSub_0224DF3C::
; Contains a loop
; arm at 0x0224DF3C, 0x84 bytes
; calls: Sub_0223BFE0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224DF3C 38402de9
	bl       Sub_0223BFE0             ; 0224DF40 26b8ffeb
	ldr      r4, [pc, #0x70]          ; 0224DF44 70409fe5
	mov      r5, #0                   ; 0224DF48 0050a0e3
	ldr      r1, [r4]                 ; 0224DF4C 001094e5
	mov      r0, r5                   ; 0224DF50 0500a0e1
	add      r2, r1, #0xb70           ; 0224DF54 b72e81e2
	mov      r1, #0x10                ; 0224DF58 1010a0e3
	bl       Sub_020CA888             ; 0224DF5C 49f2f9eb
	ldr      r1, [r4]                 ; 0224DF60 001094e5
	ldrb     r0, [r1, #0xbbc]         ; 0224DF64 bc0bd1e5
	cmp      r0, #0                   ; 0224DF68 000050e3
	beq      .loc_0224DF8C            ; 0224DF6C 0600000a
	add      r0, r1, #0xb20           ; 0224DF70 b20e81e2
	bl       CanvasClear              ; 0224DF74 d5ecf8eb
	ldr      r0, [r4]                 ; 0224DF78 000094e5
	add      r0, r0, #0xb20           ; 0224DF7C b20e80e2
	bl       GfxResourceFree          ; 0224DF80 a4ecf8eb
	ldr      r0, [r4]                 ; 0224DF84 000094e5
	strb     r5, [r0, #0xbbc]         ; 0224DF88 bc5bc0e5
.loc_0224DF8C:
	ldr      r4, [pc, #0x28]          ; 0224DF8C 28409fe5
	mov      r5, #0                   ; 0224DF90 0050a0e3
.loc_0224DF94:
	ldr      r0, [r4]                 ; 0224DF94 000094e5
	add      r0, r0, #0xb00           ; 0224DF98 0b0c80e2
	add      r0, r0, r5, lsl #2       ; 0224DF9C 050180e0
	bl       Sub_020CA9D4             ; 0224DFA0 8bf2f9eb
	add      r0, r5, #1               ; 0224DFA4 010085e2
	lsl      r0, r0, #0x10            ; 0224DFA8 0008a0e1
	asr      r5, r0, #0x10            ; 0224DFAC 4058a0e1
	cmp      r5, #8                   ; 0224DFB0 080055e3
	blt      .loc_0224DF94            ; 0224DFB4 f6ffffba
	pop      {r3, r4, r5, pc}         ; 0224DFB8 3880bde8
	.word    0x0225F900          ; 0224DFBC


BattleSub_0224DFC0::
; Leaf function (calls nothing)
; arm at 0x0224DFC0, 0xCC bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0224DFC0 f8402de9
	ldr      r7, [pc, #0xbc]          ; 0224DFC4 bc709fe5
	mov      r6, r0                   ; 0224DFC8 0060a0e1
	ldr      r0, [r7]                 ; 0224DFCC 000097e5
	mov      r5, r1                   ; 0224DFD0 0150a0e1
	add      r0, r0, #0xb70           ; 0224DFD4 b70e80e2
	add      r0, r0, r6, lsl #2       ; 0224DFD8 060180e0
	mov      r4, r2                   ; 0224DFDC 0240a0e1
	bl       Sub_020CA8EC             ; 0224DFE0 41f2f9eb
	ldr      r1, [r7]                 ; 0224DFE4 001097e5
	add      r0, r6, #4               ; 0224DFE8 040086e2
	add      r1, r1, #0xb70           ; 0224DFEC b71e81e2
	add      r0, r1, r0, lsl #2       ; 0224DFF0 000181e0
	sub      r1, r5, #0x30            ; 0224DFF4 301045e2
	sub      r2, r4, #2               ; 0224DFF8 022044e2
	bl       Sub_020CA8EC             ; 0224DFFC 3af2f9eb
	ldr      r1, [r7]                 ; 0224E000 001097e5
	add      r0, r6, #8               ; 0224E004 080086e2
	add      r1, r1, #0xb70           ; 0224E008 b71e81e2
	add      r0, r1, r0, lsl #2       ; 0224E00C 000181e0
	add      r1, r5, #0x2a            ; 0224E010 2a1085e2
	sub      r2, r4, #0xe             ; 0224E014 0e2044e2
	bl       Sub_020CA8EC             ; 0224E018 33f2f9eb
	ldr      r1, [r7]                 ; 0224E01C 001097e5
	add      r0, r6, #0xc             ; 0224E020 0c0086e2
	add      r1, r1, #0xb70           ; 0224E024 b71e81e2
	add      r0, r1, r0, lsl #2       ; 0224E028 000181e0
	mov      r1, r5                   ; 0224E02C 0510a0e1
	mov      r2, r4                   ; 0224E030 0420a0e1
	bl       Sub_020CA8EC             ; 0224E034 2cf2f9eb
	lsl      r6, r6, #1               ; 0224E038 8660a0e1
	ldr      r0, [r7]                 ; 0224E03C 000097e5
	add      r0, r0, r6, lsl #2       ; 0224E040 060180e0
	ldr      r0, [r0, #0xb00]         ; 0224E044 000b90e5
	cmn      r0, #1                   ; 0224E048 010070e3
	beq      .loc_0224E05C            ; 0224E04C 0200000a
	add      r1, r5, #1               ; 0224E050 011085e2
	add      r2, r4, #4               ; 0224E054 042084e2
	bl       Sub_0208D814             ; 0224E058 edfdf8eb
.loc_0224E05C:
	ldr      r0, [pc, #0x24]          ; 0224E05C 24009fe5
	add      r1, r6, #1               ; 0224E060 011086e2
	ldr      r0, [r0]                 ; 0224E064 000090e5
	add      r0, r0, r1, lsl #2       ; 0224E068 010180e0
	ldr      r0, [r0, #0xb00]         ; 0224E06C 000b90e5
	cmn      r0, #1                   ; 0224E070 010070e3
	popeq    {r3, r4, r5, r6, r7, pc} ; 0224E074 f880bd08
	add      r1, r5, #0x22            ; 0224E078 221085e2
	add      r2, r4, #4               ; 0224E07C 042084e2
	bl       Sub_0208D814             ; 0224E080 e3fdf8eb
	pop      {r3, r4, r5, r6, r7, pc} ; 0224E084 f880bde8
	.word    0x0225F900          ; 0224E088


BattleSub_0224E08C::
; Contains a loop
; arm at 0x0224E08C, 0x240 bytes
; calls: BattleSub_0224DFC0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0224E08C 38402de9
	ldr      r4, [pc, #0x22c]         ; 0224E090 2c429fe5
	ldr      r1, [r4]                 ; 0224E094 001094e5
	ldrb     r0, [r1, #0xbbb]         ; 0224E098 bb0bd1e5
	cmp      r0, #4                   ; 0224E09C 040050e3
	addls    pc, pc, r0, lsl #2       ; 0224E0A0 00f18f90
	b        .loc_0224E2A0            ; 0224E0A4 7d0000ea
.loc_0224E0A8:
	b        .loc_0224E2A0            ; 0224E0A8 7c0000ea
.loc_0224E0AC:
	b        .loc_0224E0BC            ; 0224E0AC 020000ea
.loc_0224E0B0:
	b        .loc_0224E0E8            ; 0224E0B0 0c0000ea
.loc_0224E0B4:
	b        .loc_0224E144            ; 0224E0B4 220000ea
.loc_0224E0B8:
	b        .loc_0224E1D8            ; 0224E0B8 460000ea
.loc_0224E0BC:
	sub      r0, r0, #1               ; 0224E0BC 010040e2
	lsl      r4, r0, #3               ; 0224E0C0 8041a0e1
	add      r0, r1, #0xb00           ; 0224E0C4 0b0c81e2
	; ptr 0x0225F43C
	ldr      r3, [pc, #0x1f8]         ; 0224E0C8 f8319fe5
	add      r1, r4, #1               ; 0224E0CC 011084e2
	ldrsh    r0, [r0, #0xb6]          ; 0224E0D0 f60bd0e1
	ldr      r2, [r3, r1, lsl #2]     ; 0224E0D4 012193e7
	ldr      r1, [r3, r4, lsl #2]     ; 0224E0D8 041193e7
	sub      r2, r2, r0               ; 0224E0DC 002042e0
	mov      r0, #0                   ; 0224E0E0 0000a0e3
.loc_0224E0E4:
	b        .loc_0224E29C            ; 0224E0E4 6c0000ea
.loc_0224E0E8:
	sub      r0, r0, #1               ; 0224E0E8 010040e2
	lsl      r3, r0, #3               ; 0224E0EC 8031a0e1
	add      r0, r1, #0xb00           ; 0224E0F0 0b0c81e2
	; ptr 0x0225F43C
	ldr      r5, [pc, #0x1cc]         ; 0224E0F4 cc519fe5
	add      r1, r3, #1               ; 0224E0F8 011083e2
	ldrsh    r0, [r0, #0xb6]          ; 0224E0FC f60bd0e1
	ldr      r2, [r5, r1, lsl #2]     ; 0224E100 012195e7
	ldr      r1, [r5, r3, lsl #2]     ; 0224E104 031195e7
	sub      r2, r2, r0               ; 0224E108 002042e0
	mov      r0, #0                   ; 0224E10C 0000a0e3
	bl       BattleSub_0224DFC0       ; 0224E110 aaffffeb
	ldr      r1, [r4]                 ; 0224E114 001094e5
	mov      r0, #1                   ; 0224E118 0100a0e3
	ldrb     r3, [r1, #0xbbb]         ; 0224E11C bb3bd1e5
	add      r1, r1, #0xb00           ; 0224E120 0b1c81e2
	ldrsh    r2, [r1, #0xb6]          ; 0224E124 f62bd1e1
	sub      r1, r3, #1               ; 0224E128 011043e2
	lsl      r3, r1, #3               ; 0224E12C 8131a0e1
	add      r1, r3, #3               ; 0224E130 031083e2
	add      r4, r3, #2               ; 0224E134 024083e2
	ldr      r3, [r5, r1, lsl #2]     ; 0224E138 013195e7
	ldr      r1, [r5, r4, lsl #2]     ; 0224E13C 041195e7
	b        .loc_0224E298            ; 0224E140 540000ea
.loc_0224E144:
	sub      r0, r0, #1               ; 0224E144 010040e2
	lsl      r3, r0, #3               ; 0224E148 8031a0e1
	add      r0, r1, #0xb00           ; 0224E14C 0b0c81e2
	; ptr 0x0225F43C
	ldr      r5, [pc, #0x170]         ; 0224E150 70519fe5
	add      r1, r3, #1               ; 0224E154 011083e2
	ldrsh    r0, [r0, #0xb6]          ; 0224E158 f60bd0e1
	ldr      r2, [r5, r1, lsl #2]     ; 0224E15C 012195e7
	ldr      r1, [r5, r3, lsl #2]     ; 0224E160 031195e7
	sub      r2, r2, r0               ; 0224E164 002042e0
	mov      r0, #0                   ; 0224E168 0000a0e3
	bl       BattleSub_0224DFC0       ; 0224E16C 93ffffeb
	ldr      r1, [r4]                 ; 0224E170 001094e5
	mov      r0, #1                   ; 0224E174 0100a0e3
	ldrb     r2, [r1, #0xbbb]         ; 0224E178 bb2bd1e5
	add      r1, r1, #0xb00           ; 0224E17C 0b1c81e2
	ldrsh    r1, [r1, #0xb6]          ; 0224E180 f61bd1e1
	sub      r2, r2, #1               ; 0224E184 012042e2
	lsl      r2, r2, #3               ; 0224E188 8221a0e1
	add      r3, r2, #2               ; 0224E18C 023082e2
	add      r2, r2, #3               ; 0224E190 032082e2
	ldr      r3, [r5, r3, lsl #2]     ; 0224E194 033195e7
	ldr      r2, [r5, r2, lsl #2]     ; 0224E198 022195e7
	sub      r1, r3, r1               ; 0224E19C 011043e0
	bl       BattleSub_0224DFC0       ; 0224E1A0 86ffffeb
	ldr      r1, [r4]                 ; 0224E1A4 001094e5
	mov      r0, #2                   ; 0224E1A8 0200a0e3
	ldrb     r2, [r1, #0xbbb]         ; 0224E1AC bb2bd1e5
	add      r1, r1, #0xb00           ; 0224E1B0 0b1c81e2
	ldrsh    r3, [r1, #0xb6]          ; 0224E1B4 f63bd1e1
	sub      r1, r2, #1               ; 0224E1B8 011042e2
	lsl      r1, r1, #3               ; 0224E1BC 8111a0e1
	add      r2, r1, #4               ; 0224E1C0 042081e2
	add      r1, r1, #5               ; 0224E1C4 051081e2
	ldr      r4, [r5, r2, lsl #2]     ; 0224E1C8 024195e7
	ldr      r2, [r5, r1, lsl #2]     ; 0224E1CC 012195e7
	add      r1, r4, r3               ; 0224E1D0 031084e0
	b        .loc_0224E0E4            ; 0224E1D4 c2ffffea
.loc_0224E1D8:
	sub      r0, r0, #1               ; 0224E1D8 010040e2
	lsl      r3, r0, #3               ; 0224E1DC 8031a0e1
	add      r0, r1, #0xb00           ; 0224E1E0 0b0c81e2
	; ptr 0x0225F43C
	ldr      r5, [pc, #0xdc]          ; 0224E1E4 dc509fe5
	add      r1, r3, #1               ; 0224E1E8 011083e2
	ldrsh    r0, [r0, #0xb6]          ; 0224E1EC f60bd0e1
	ldr      r2, [r5, r1, lsl #2]     ; 0224E1F0 012195e7
	ldr      r1, [r5, r3, lsl #2]     ; 0224E1F4 031195e7
	sub      r2, r2, r0               ; 0224E1F8 002042e0
	mov      r0, #0                   ; 0224E1FC 0000a0e3
	bl       BattleSub_0224DFC0       ; 0224E200 6effffeb
	ldr      r1, [r4]                 ; 0224E204 001094e5
	mov      r0, #1                   ; 0224E208 0100a0e3
	ldrb     r2, [r1, #0xbbb]         ; 0224E20C bb2bd1e5
	add      r1, r1, #0xb00           ; 0224E210 0b1c81e2
	ldrsh    r1, [r1, #0xb6]          ; 0224E214 f61bd1e1
	sub      r2, r2, #1               ; 0224E218 012042e2
	lsl      r2, r2, #3               ; 0224E21C 8221a0e1
	add      r3, r2, #2               ; 0224E220 023082e2
	add      r2, r2, #3               ; 0224E224 032082e2
	ldr      r3, [r5, r3, lsl #2]     ; 0224E228 033195e7
	ldr      r2, [r5, r2, lsl #2]     ; 0224E22C 022195e7
	sub      r1, r3, r1               ; 0224E230 011043e0
	bl       BattleSub_0224DFC0       ; 0224E234 61ffffeb
	ldr      r1, [r4]                 ; 0224E238 001094e5
	mov      r0, #2                   ; 0224E23C 0200a0e3
	ldrb     r2, [r1, #0xbbb]         ; 0224E240 bb2bd1e5
	add      r1, r1, #0xb00           ; 0224E244 0b1c81e2
	ldrsh    r1, [r1, #0xb6]          ; 0224E248 f61bd1e1
	sub      r2, r2, #1               ; 0224E24C 012042e2
	lsl      r2, r2, #3               ; 0224E250 8221a0e1
	add      r3, r2, #4               ; 0224E254 043082e2
	add      r2, r2, #5               ; 0224E258 052082e2
	ldr      r3, [r5, r3, lsl #2]     ; 0224E25C 033195e7
	ldr      r2, [r5, r2, lsl #2]     ; 0224E260 022195e7
	add      r1, r3, r1               ; 0224E264 011083e0
	bl       BattleSub_0224DFC0       ; 0224E268 54ffffeb
	ldr      r1, [r4]                 ; 0224E26C 001094e5
	mov      r0, #3                   ; 0224E270 0300a0e3
	ldrb     r3, [r1, #0xbbb]         ; 0224E274 bb3bd1e5
	add      r1, r1, #0xb00           ; 0224E278 0b1c81e2
	ldrsh    r2, [r1, #0xb6]          ; 0224E27C f62bd1e1
	sub      r1, r3, #1               ; 0224E280 011043e2
	lsl      r1, r1, #3               ; 0224E284 8111a0e1
	add      r3, r1, #7               ; 0224E288 073081e2
	add      r1, r1, #6               ; 0224E28C 061081e2
	ldr      r1, [r5, r1, lsl #2]     ; 0224E290 011195e7
	ldr      r3, [r5, r3, lsl #2]     ; 0224E294 033195e7
.loc_0224E298:
	add      r2, r3, r2               ; 0224E298 022083e0
.loc_0224E29C:
	bl       BattleSub_0224DFC0       ; 0224E29C 47ffffeb
.loc_0224E2A0:
	ldr      r0, [pc, #0x1c]          ; 0224E2A0 1c009fe5
	mov      r2, #0xa8                ; 0224E2A4 a820a0e3
	ldr      r3, [r0]                 ; 0224E2A8 003090e5
	add      r0, r3, #0xb00           ; 0224E2AC 0b0c83e2
	ldrsh    r1, [r0, #0xb6]          ; 0224E2B0 f61bd0e1
	add      r0, r3, #0xbb0           ; 0224E2B4 bb0e83e2
	add      r1, r1, #0xc0            ; 0224E2B8 c01081e2
	bl       Sub_020CA8EC             ; 0224E2BC 8af1f9eb
	pop      {r3, r4, r5, pc}         ; 0224E2C0 3880bde8
	.word    0x0225F900          ; 0224E2C4
	.word    0x0225F43C          ; 0224E2C8


BattleSub_0224E2CC::
; Uses multiply instructions
; Contains a loop
; arm at 0x0224E2CC, 0x1310 bytes
; calls: SkillGetMpCost, SkillGetElement, SkillGetTargets, SkillHitsAll, BattleSub_0223E978, SkillGetEffectValue, BattleSub_0224E08C, SkillGetName ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0224E2CC f04f2de9
	sub      sp, sp, #0x14c           ; 0224E2D0 53df4de2
	; ptr 0x0225F1B0
	ldr      r5, [pc, #0xed4]         ; 0224E2D4 d45e9fe5
	add      r4, sp, #0xbc            ; 0224E2D8 bc408de2
	ldm      r5!, {r0, r1, r2, r3}    ; 0224E2DC 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 0224E2E0 0f00a4e8
	ldm      r5, {r0, r1}             ; 0224E2E4 030095e8
	stm      r4, {r0, r1}             ; 0224E2E8 030084e8
	; ptr 0x0225F1C8
	ldr      r5, [pc, #0xec0]         ; 0224E2EC c05e9fe5
	add      r4, sp, #0xa4            ; 0224E2F0 a4408de2
	ldm      r5!, {r0, r1, r2, r3}    ; 0224E2F4 0f00b5e8
	stm      r4!, {r0, r1, r2, r3}    ; 0224E2F8 0f00a4e8
	ldm      r5, {r0, r1}             ; 0224E2FC 030095e8
	stm      r4, {r0, r1}             ; 0224E300 030084e8
	ldr      r5, [pc, #0xeac]         ; 0224E304 ac5e9fe5
	; ptr 0x0225F1E0
	ldr      r4, [pc, #0xeac]         ; 0224E308 ac4e9fe5
	add      r3, sp, #0x8c            ; 0224E30C 8c308de2
	mov      r2, #6                   ; 0224E310 0620a0e3
.loc_0224E314:
	ldrh     r0, [r4, #2]             ; 0224E314 b200d4e1
	ldrh     r1, [r4], #4             ; 0224E318 b410d4e0
	subs     r2, r2, #1               ; 0224E31C 012052e2
	strh     r0, [r3, #2]             ; 0224E320 b200c3e1
	strh     r1, [r3], #4             ; 0224E324 b410c3e0
	bne      .loc_0224E314            ; 0224E328 f9ffff1a
	; ptr 0x0225F1F8
	ldr      r4, [pc, #0xe8c]         ; 0224E32C 8c4e9fe5
	add      r3, sp, #0x6c            ; 0224E330 6c308de2
	mov      r2, #8                   ; 0224E334 0820a0e3
.loc_0224E338:
	ldrh     r0, [r4, #2]             ; 0224E338 b200d4e1
	ldrh     r1, [r4], #4             ; 0224E33C b410d4e0
	subs     r2, r2, #1               ; 0224E340 012052e2
	strh     r0, [r3, #2]             ; 0224E344 b200c3e1
	strh     r1, [r3], #4             ; 0224E348 b410c3e0
	bne      .loc_0224E338            ; 0224E34C f9ffff1a
	; ptr 0x0225F218
	ldr      r4, [pc, #0xe6c]         ; 0224E350 6c4e9fe5
	add      r3, sp, #0x44            ; 0224E354 44308de2
	mov      r2, #0xa                 ; 0224E358 0a20a0e3
.loc_0224E35C:
	ldrh     r0, [r4, #2]             ; 0224E35C b200d4e1
	ldrh     r1, [r4], #4             ; 0224E360 b410d4e0
	subs     r2, r2, #1               ; 0224E364 012052e2
	strh     r0, [r3, #2]             ; 0224E368 b200c3e1
	strh     r1, [r3], #4             ; 0224E36C b410c3e0
	bne      .loc_0224E35C            ; 0224E370 f9ffff1a
	; ptr 0x0225F240
	ldr      r4, [pc, #0xe4c]         ; 0224E374 4c4e9fe5
	add      r3, sp, #0x14            ; 0224E378 14308de2
	mov      r2, #0xc                 ; 0224E37C 0c20a0e3
.loc_0224E380:
	ldrh     r0, [r4, #2]             ; 0224E380 b200d4e1
	ldrh     r1, [r4], #4             ; 0224E384 b410d4e0
	subs     r2, r2, #1               ; 0224E388 012052e2
	strh     r0, [r3, #2]             ; 0224E38C b200c3e1
	strh     r1, [r3], #4             ; 0224E390 b410c3e0
	bne      .loc_0224E380            ; 0224E394 f9ffff1a
	ldr      r2, [r5]                 ; 0224E398 002095e5
	add      r0, r2, #0xb00           ; 0224E39C 0b0c82e2
	ldrsh    r1, [r0, #0xb4]          ; 0224E3A0 f41bd0e1
	cmp      r1, #0                   ; 0224E3A4 000051e3
	addeq    sp, sp, #0x14c           ; 0224E3A8 53df8d02
	popeq    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224E3AC f08fbd08
	mov      r4, #0                   ; 0224E3B0 0040a0e3
	mov      sb, r4                   ; 0224E3B4 0490a0e1
	mov      sl, r4                   ; 0224E3B8 04a0a0e1
	mov      r8, r4                   ; 0224E3BC 0480a0e1
	cmp      r1, #4                   ; 0224E3C0 040051e3
	addls    pc, pc, r1, lsl #2       ; 0224E3C4 01f18f90
	b        .loc_0224F5D4            ; 0224E3C8 810400ea
.loc_0224E3CC:
	b        .loc_0224F5D4            ; 0224E3CC 800400ea
.loc_0224E3D0:
	b        .loc_0224E3E0            ; 0224E3D0 020000ea
.loc_0224E3D4:
	b        .loc_0224E8E4            ; 0224E3D4 420100ea
.loc_0224E3D8:
	b        .loc_0224E9F4            ; 0224E3D8 850100ea
.loc_0224E3DC:
	b        .loc_0224F558            ; 0224E3DC 5d0400ea
.loc_0224E3E0:
	add      r0, r2, #0x100           ; 0224E3E0 010c82e2
	strh     r4, [r0, #0xa8]          ; 0224E3E4 b84ac0e1
	ldr      r1, [r5]                 ; 0224E3E8 001095e5
	mov      fp, #0x180               ; 0224E3EC 06bda0e3
	ldrb     r0, [r1, #0xbbb]         ; 0224E3F0 bb0bd1e5
	ldr      sl, [pc, #0xdd0]         ; 0224E3F4 d0ad9fe5
	mov      r6, #0x114               ; 0224E3F8 456fa0e3
	cmp      r0, #0                   ; 0224E3FC 000050e3
	ble      .loc_0224E4B0            ; 0224E400 2a0000da
	mov      r7, r4                   ; 0224E404 0470a0e1
	add      r8, sp, #0x128           ; 0224E408 4a8f8de2
.loc_0224E40C:
	ldrb     r0, [r1, #0xbba]         ; 0224E40C ba0bd1e5
	mla      r1, r0, r6, sl           ; 0224E410 90a621e0
	add      r1, r1, r4, lsl #1       ; 0224E414 841081e0
	ldrsh    r1, [r1, #0x40]          ; 0224E418 f014d1e1
	bl       SkillGetMpCost           ; 0224E41C 1ec2ffeb
	ldr      r1, [r5]                 ; 0224E420 001095e5
	mov      r3, sb                   ; 0224E424 0930a0e1
	ldrb     r2, [r1, #0xbba]         ; 0224E428 ba2bd1e5
	mla      r1, r2, r6, sl           ; 0224E42C 92a621e0
	ldrsh    r1, [r1, #0x3c]          ; 0224E430 fc13d1e1
	mov      r2, #1                   ; 0224E434 0120a0e3
	cmp      r0, r1                   ; 0224E438 010050e1
	str      fp, [sp]                 ; 0224E43C 00b08de5
	mov      r0, #0x140               ; 0224E440 050da0e3
	str      r0, [sp, #4]             ; 0224E444 04008de5
	movgt    r3, #2                   ; 0224E448 0230a0c3
	mov      r0, r8                   ; 0224E44C 0800a0e1
	mov      r1, #0xe                 ; 0224E450 0e10a0e3
	bl       Sub_020CA7AC             ; 0224E454 d4f0f9eb
	ldr      r0, [r5]                 ; 0224E458 000095e5
	ldrb     r1, [r0, #0xbba]         ; 0224E45C ba1bd0e5
	mla      r0, r1, r6, sl           ; 0224E460 91a620e0
	add      r0, r0, r4, lsl #1       ; 0224E464 840080e0
	ldrsh    r0, [r0, #0x40]          ; 0224E468 f004d0e1
	bl       SkillGetElement          ; 0224E46C 26c2ffeb
	stm      sp, {r7, r8}             ; 0224E470 80018de8
	add      r1, sp, #0xbc            ; 0224E474 bc108de2
	ldr      r1, [r1, r0, lsl #2]     ; 0224E478 001191e7
	ldr      r0, [r5]                 ; 0224E47C 000095e5
	mov      r2, r7                   ; 0224E480 0720a0e1
	add      r0, r0, #0xb70           ; 0224E484 b70e80e2
	add      r0, r0, r4, lsl #2       ; 0224E488 040180e0
	mov      r3, #8                   ; 0224E48C 0830a0e3
	bl       Sub_020CA7D4             ; 0224E490 cff0f9eb
	add      r0, r4, #1               ; 0224E494 010084e2
	lsl      r2, r0, #0x10            ; 0224E498 0028a0e1
	ldr      r1, [r5]                 ; 0224E49C 001095e5
	asr      r4, r2, #0x10            ; 0224E4A0 4248a0e1
	ldrb     r0, [r1, #0xbbb]         ; 0224E4A4 bb0bd1e5
	cmp      r0, r2, asr #16          ; 0224E4A8 420850e1
	bgt      .loc_0224E40C            ; 0224E4AC d6ffffca
.loc_0224E4B0:
	cmp      r0, #0                   ; 0224E4B0 000050e3
	add      r6, sp, #0x128           ; 0224E4B4 4a6f8de2
	mov      sb, #0x140               ; 0224E4B8 059da0e3
	mov      r7, #0x180               ; 0224E4BC 067da0e3
	mov      fp, #1                   ; 0224E4C0 01b0a0e3
	mov      r8, #0                   ; 0224E4C4 0080a0e3
	ldr      r4, [pc, #0xce8]         ; 0224E4C8 e84c9fe5
	ble      .loc_0224E534            ; 0224E4CC 180000da
	mov      r5, r8                   ; 0224E4D0 0850a0e1
	mov      sl, #0xd                 ; 0224E4D4 0da0a0e3
.loc_0224E4D8:
	stm      sp, {r7, sb}             ; 0224E4D8 80028de8
	mov      r0, r6                   ; 0224E4DC 0600a0e1
	mov      r1, sl                   ; 0224E4E0 0a10a0e1
	mov      r2, fp                   ; 0224E4E4 0b20a0e1
	mov      r3, r5                   ; 0224E4E8 0530a0e1
	bl       Sub_020CA7AC             ; 0224E4EC aef0f9eb
	stm      sp, {r5, r6}             ; 0224E4F0 60008de8
	ldr      r1, [r4]                 ; 0224E4F4 001094e5
	add      r3, r8, #0xb             ; 0224E4F8 0b3088e2
	add      r0, r8, #4               ; 0224E4FC 040088e2
	add      r1, r1, #0xb70           ; 0224E500 b71e81e2
	add      r0, r1, r0, lsl #2       ; 0224E504 000181e0
	ldr      r1, [pc, #0xcc0]         ; 0224E508 c01c9fe5
	mov      r2, r5                   ; 0224E50C 0520a0e1
	and      r3, r3, #0xff            ; 0224E510 ff3003e2
	bl       Sub_020CA7D4             ; 0224E514 aef0f9eb
	add      r0, r8, #1               ; 0224E518 010088e2
	lsl      r2, r0, #0x10            ; 0224E51C 0028a0e1
	ldr      r1, [r4]                 ; 0224E520 001094e5
	asr      r8, r2, #0x10            ; 0224E524 4288a0e1
	ldrb     r0, [r1, #0xbbb]         ; 0224E528 bb0bd1e5
	cmp      r0, r2, asr #16          ; 0224E52C 420850e1
	bgt      .loc_0224E4D8            ; 0224E530 e8ffffca
.loc_0224E534:
	cmp      r0, #0                   ; 0224E534 000050e3
	ldr      r4, [pc, #0xc8c]         ; 0224E538 8c4c9fe5
	mov      r6, #0x114               ; 0224E53C 456fa0e3
	mov      r5, #0                   ; 0224E540 0050a0e3
	ldr      r7, [pc, #0xc6c]         ; 0224E544 6c7c9fe5
	ble      .loc_0224E5B0            ; 0224E548 180000da
	mov      r8, r5                   ; 0224E54C 0580a0e1
.loc_0224E550:
	ldrb     r1, [r1, #0xbba]         ; 0224E550 ba1bd1e5
	mla      r0, r1, r6, r4           ; 0224E554 914620e0
	add      r0, r0, r5, lsl #1       ; 0224E558 850080e0
	ldrsh    r0, [r0, #0x40]          ; 0224E55C f004d0e1
	bl       SkillGetTargets          ; 0224E560 86c1ffeb
	ldr      r1, [r7]                 ; 0224E564 001097e5
	mov      sb, r0                   ; 0224E568 0090a0e1
	ldrb     r1, [r1, #0xbba]         ; 0224E56C ba1bd1e5
	mla      r0, r1, r6, r4           ; 0224E570 914620e0
	add      r0, r0, r5, lsl #1       ; 0224E574 850080e0
	ldrsh    r0, [r0, #0x40]          ; 0224E578 f004d0e1
	bl       SkillHitsAll             ; 0224E57C 9bc1ffeb
	mov      r2, sb                   ; 0224E580 0920a0e1
	mov      r3, r0                   ; 0224E584 0030a0e1
	mov      r0, r8                   ; 0224E588 0800a0e1
	add      r1, r5, #0xb             ; 0224E58C 0b1085e2
	bl       BattleSub_0223E978       ; 0224E590 f8c0ffeb
	add      r0, r5, #1               ; 0224E594 010085e2
	lsl      r2, r0, #0x10            ; 0224E598 0028a0e1
	asr      r5, r2, #0x10            ; 0224E59C 4258a0e1
	ldr      r1, [r7]                 ; 0224E5A0 001097e5
	ldrb     r0, [r1, #0xbbb]         ; 0224E5A4 bb0bd1e5
	cmp      r0, r2, asr #16          ; 0224E5A8 420850e1
	bgt      .loc_0224E550            ; 0224E5AC e7ffffca
.loc_0224E5B0:
	cmp      r0, #0                   ; 0224E5B0 000050e3
	add      r6, sp, #0x128           ; 0224E5B4 4a6f8de2
	mov      r7, #0x140               ; 0224E5B8 057da0e3
	mov      r8, #0x180               ; 0224E5BC 068da0e3
	ldr      sl, [pc, #0xc04]         ; 0224E5C0 04ac9fe5
	mov      sb, #0                   ; 0224E5C4 0090a0e3
	ldr      r4, [pc, #0xbe8]         ; 0224E5C8 e84b9fe5
	ble      .loc_0224E650            ; 0224E5CC 1f0000da
	mov      r5, sb                   ; 0224E5D0 0950a0e1
	add      fp, sp, #0xa4            ; 0224E5D4 a4b08de2
.loc_0224E5D8:
	str      r8, [sp]                 ; 0224E5D8 00808de5
	mov      r0, r6                   ; 0224E5DC 0600a0e1
	mov      r1, #0xd                 ; 0224E5E0 0d10a0e3
	str      r7, [sp, #4]             ; 0224E5E4 04708de5
	mov      r2, #1                   ; 0224E5E8 0120a0e3
	mov      r3, r5                   ; 0224E5EC 0530a0e1
	bl       Sub_020CA7AC             ; 0224E5F0 6df0f9eb
	ldr      r0, [r4]                 ; 0224E5F4 000094e5
	ldrb     r1, [r0, #0xbba]         ; 0224E5F8 ba1bd0e5
	mov      r0, #0x114               ; 0224E5FC 450fa0e3
	mla      r0, r1, r0, sl           ; 0224E600 91a020e0
	add      r0, r0, sb, lsl #1       ; 0224E604 890080e0
	ldrsh    r0, [r0, #0x40]          ; 0224E608 f004d0e1
	bl       SkillGetElement          ; 0224E60C bec1ffeb
	stm      sp, {r5, r6}             ; 0224E610 60008de8
	ldr      r2, [r4]                 ; 0224E614 002094e5
	ldr      r1, [fp, r0, lsl #2]     ; 0224E618 00119be7
	add      r0, sb, #8               ; 0224E61C 080089e2
	add      r2, r2, #0xb70           ; 0224E620 b72e82e2
	add      r0, r2, r0, lsl #2       ; 0224E624 000182e0
	mov      r2, r5                   ; 0224E628 0520a0e1
	mov      r3, #9                   ; 0224E62C 0930a0e3
	bl       Sub_020CA7D4             ; 0224E630 67f0f9eb
	add      r0, sb, #1               ; 0224E634 010089e2
	lsl      r1, r0, #0x10            ; 0224E638 0018a0e1
	ldr      r0, [r4]                 ; 0224E63C 000094e5
	asr      sb, r1, #0x10            ; 0224E640 4198a0e1
	ldrb     r0, [r0, #0xbbb]         ; 0224E644 bb0bd0e5
	cmp      r0, r1, asr #16          ; 0224E648 410850e1
	bgt      .loc_0224E5D8            ; 0224E64C e1ffffca
.loc_0224E650:
	cmp      r0, #0                   ; 0224E650 000050e3
	add      r7, sp, #0x128           ; 0224E654 4a7f8de2
	mov      r8, #0x140               ; 0224E658 058da0e3
	mov      sb, #0x180               ; 0224E65C 069da0e3
	mov      fp, #1                   ; 0224E660 01b0a0e3
	mov      sl, #0                   ; 0224E664 00a0a0e3
	ldr      r4, [pc, #0xb48]         ; 0224E668 484b9fe5
	ble      .loc_0224E6D4            ; 0224E66C 180000da
	mov      r5, sl                   ; 0224E670 0a50a0e1
	mov      r6, #0xd                 ; 0224E674 0d60a0e3
.loc_0224E678:
	str      sb, [sp]                 ; 0224E678 00908de5
	mov      r0, r7                   ; 0224E67C 0700a0e1
	mov      r1, r6                   ; 0224E680 0610a0e1
	mov      r2, fp                   ; 0224E684 0b20a0e1
	mov      r3, r5                   ; 0224E688 0530a0e1
	str      r8, [sp, #4]             ; 0224E68C 04808de5
	bl       Sub_020CA7AC             ; 0224E690 45f0f9eb
	stm      sp, {r5, r7}             ; 0224E694 a0008de8
	ldr      r1, [r4]                 ; 0224E698 001094e5
	add      r0, sl, #0xc             ; 0224E69C 0c008ae2
	add      r1, r1, #0xb70           ; 0224E6A0 b71e81e2
	add      r0, r1, r0, lsl #2       ; 0224E6A4 000181e0
	ldr      r1, [pc, #0xb24]         ; 0224E6A8 241b9fe5
	mov      r2, r5                   ; 0224E6AC 0520a0e1
	mov      r3, #0xf                 ; 0224E6B0 0f30a0e3
	bl       Sub_020CA7D4             ; 0224E6B4 46f0f9eb
	ldr      r1, [r4]                 ; 0224E6B8 001094e5
	add      r0, sl, #1               ; 0224E6BC 01008ae2
	lsl      r0, r0, #0x10            ; 0224E6C0 0008a0e1
	ldrb     r1, [r1, #0xbbb]         ; 0224E6C4 bb1bd1e5
	asr      sl, r0, #0x10            ; 0224E6C8 40a8a0e1
	cmp      r1, r0, asr #16          ; 0224E6CC 400851e1
	bgt      .loc_0224E678            ; 0224E6D0 e8ffffca
.loc_0224E6D4:
	mov      r8, #0x180               ; 0224E6D4 068da0e3
	add      sb, sp, #0x128           ; 0224E6D8 4a9f8de2
	mov      r5, #0xd                 ; 0224E6DC 0d50a0e3
	mov      r4, #1                   ; 0224E6E0 0140a0e3
	mov      sl, #0                   ; 0224E6E4 00a0a0e3
	str      r8, [sp]                 ; 0224E6E8 00808de5
	mov      r7, #0x140               ; 0224E6EC 057da0e3
	mov      r0, sb                   ; 0224E6F0 0900a0e1
	mov      r1, r5                   ; 0224E6F4 0510a0e1
	mov      r2, r4                   ; 0224E6F8 0420a0e1
	mov      r3, sl                   ; 0224E6FC 0a30a0e1
	str      r7, [sp, #4]             ; 0224E700 04708de5
	bl       Sub_020CA7AC             ; 0224E704 28f0f9eb
	str      sl, [sp]                 ; 0224E708 00a08de5
	ldr      r6, [pc, #0xaa4]         ; 0224E70C a46a9fe5
	str      sb, [sp, #4]             ; 0224E710 04908de5
	ldr      r0, [r6]                 ; 0224E714 000096e5
	mov      r2, sl                   ; 0224E718 0a20a0e1
	add      r0, r0, #0xbb0           ; 0224E71C bb0e80e2
	rsb      r1, r4, #0x710           ; 0224E720 711e64e2
	mov      r3, #0xa                 ; 0224E724 0a30a0e3
	bl       Sub_020CA7D4             ; 0224E728 29f0f9eb
	mov      r0, #3                   ; 0224E72C 0300a0e3
	ldr      r3, [r6]                 ; 0224E730 003096e5
	str      sl, [sp, #0xd4]          ; 0224E734 d4a08de5
	str      sl, [sp, #0xd8]          ; 0224E738 d8a08de5
	str      sl, [sp, #0xdc]          ; 0224E73C dca08de5
	str      r4, [sp, #0xe0]          ; 0224E740 e0408de5
	str      r8, [sp, #0xe4]          ; 0224E744 e4808de5
	str      r7, [sp, #0xe8]          ; 0224E748 e8708de5
	str      r5, [sp, #0xec]          ; 0224E74C ec508de5
	str      r4, [sp, #0xf0]          ; 0224E750 f0408de5
	str      r0, [sp, #0xf4]          ; 0224E754 f4008de5
	ldrb     r0, [r3, #0xbbb]         ; 0224E758 bb0bd3e5
	cmp      r0, #0                   ; 0224E75C 000050e3
	ble      .loc_0224E830            ; 0224E760 320000da
	mov      r4, #0x114               ; 0224E764 454fa0e3
	ldr      r7, [pc, #0xa5c]         ; 0224E768 5c7a9fe5
	add      r8, sp, #0xd4            ; 0224E76C d4808de2
	mov      fp, sl                   ; 0224E770 0ab0a0e1
	mov      r5, r4                   ; 0224E774 0450a0e1
.loc_0224E778:
	mov      r0, r8                   ; 0224E778 0800a0e1
	lsl      sb, sl, #1               ; 0224E77C 8a90a0e1
	bl       Sub_0208D780             ; 0224E780 fefbf8eb
	ldr      r1, [r6]                 ; 0224E784 001096e5
	add      r1, r1, sb, lsl #2       ; 0224E788 091181e0
	str      r0, [r1, #0xb00]         ; 0224E78C 000b81e5
	mov      r0, r8                   ; 0224E790 0800a0e1
	bl       Sub_0208D780             ; 0224E794 f9fbf8eb
	ldr      r2, [r6]                 ; 0224E798 002096e5
	mov      r1, fp                   ; 0224E79C 0b10a0e1
	add      r2, r2, sb, lsl #2       ; 0224E7A0 092182e0
	str      r0, [r2, #0xb04]         ; 0224E7A4 040b82e5
	ldr      r0, [r6]                 ; 0224E7A8 000096e5
	ldrb     r2, [r0, #0xbba]         ; 0224E7AC ba2bd0e5
	mla      r0, r2, r5, r7           ; 0224E7B0 927520e0
	add      r0, r0, sl, lsl #1       ; 0224E7B4 8a0080e0
	ldrsh    r0, [r0, #0x40]          ; 0224E7B8 f004d0e1
	bl       SkillGetEffectValue      ; 0224E7BC 2bc1ffeb
	movs     r2, r0                   ; 0224E7C0 0020b0e1
	rsbmi    r0, r2, #0               ; 0224E7C4 00006242
	lslmi    r0, r0, #0x10            ; 0224E7C8 0008a041
	asrmi    r2, r0, #0x10            ; 0224E7CC 4028a041
	ldr      r0, [r6]                 ; 0224E7D0 000096e5
	; ptr 0x0225F4BC
	ldr      r1, [pc, #0x9fc]         ; 0224E7D4 fc199fe5
	add      r0, r0, sb, lsl #2       ; 0224E7D8 090180e0
	ldr      r0, [r0, #0xb00]         ; 0224E7DC 000b90e5
	bl       Sub_0208D8E0             ; 0224E7E0 3efcf8eb
	ldr      r0, [r6]                 ; 0224E7E4 000096e5
	ldrb     r0, [r0, #0xbba]         ; 0224E7E8 ba0bd0e5
	mla      r1, r0, r4, r7           ; 0224E7EC 907421e0
	add      r1, r1, sl, lsl #1       ; 0224E7F0 8a1081e0
	ldrsh    r1, [r1, #0x40]          ; 0224E7F4 f014d1e1
	bl       SkillGetMpCost           ; 0224E7F8 27c1ffeb
	mov      r2, r0                   ; 0224E7FC 0020a0e1
	ldr      r0, [r6]                 ; 0224E800 000096e5
	; ptr 0x0225F4C0
	ldr      r1, [pc, #0x9d0]         ; 0224E804 d0199fe5
	add      r0, r0, sb, lsl #2       ; 0224E808 090180e0
	ldr      r0, [r0, #0xb04]         ; 0224E80C 040b90e5
	bl       Sub_0208D8E0             ; 0224E810 32fcf8eb
	ldr      r3, [r6]                 ; 0224E814 003096e5
	add      r0, sl, #1               ; 0224E818 01008ae2
	lsl      r0, r0, #0x10            ; 0224E81C 0008a0e1
	ldrb     r1, [r3, #0xbbb]         ; 0224E820 bb1bd3e5
	asr      sl, r0, #0x10            ; 0224E824 40a8a0e1
	cmp      r1, r0, asr #16          ; 0224E828 400851e1
	bgt      .loc_0224E778            ; 0224E82C d1ffffca
.loc_0224E830:
	add      r5, sp, #0xf8            ; 0224E830 f8508de2
	mov      r4, #0                   ; 0224E834 0040a0e3
	mov      r6, #1                   ; 0224E838 0160a0e3
	mov      r0, r5                   ; 0224E83C 0500a0e1
	mov      r1, r4                   ; 0224E840 0410a0e1
	mov      r2, #0x30                ; 0224E844 3020a0e3
	strb     r6, [r3, #0xbbc]         ; 0224E848 bc6bc3e5
	bl       MiCpuFill8               ; 0224E84C cde5f6eb
	mov      r2, #3                   ; 0224E850 0320a0e3
	ldr      r7, [pc, #0x95c]         ; 0224E854 5c799fe5
	str      r2, [sp, #0x10c]         ; 0224E858 0c218de5
	ldr      r0, [r7]                 ; 0224E85C 000097e5
	mov      r8, #0x20                ; 0224E860 2080a0e3
	str      r4, [sp, #0xf8]          ; 0224E864 f8408de5
	str      r4, [sp, #0xfc]          ; 0224E868 fc408de5
	str      r4, [sp, #0x100]         ; 0224E86C 00418de5
	str      r6, [sp, #0x104]         ; 0224E870 04618de5
	str      r4, [sp, #0x108]         ; 0224E874 08418de5
	str      r4, [sp, #0x110]         ; 0224E878 10418de5
	str      r6, [sp, #0x114]         ; 0224E87C 14618de5
	add      r2, sp, #0x114           ; 0224E880 452f8de2
	mov      r3, #0x16                ; 0224E884 1630a0e3
	strh     r8, [r2, #4]             ; 0224E888 b480c2e1
	strh     r3, [r2, #6]             ; 0224E88C b630c2e1
	strh     r4, [r2, #8]             ; 0224E890 b840c2e1
	strh     r4, [r2, #0xa]           ; 0224E894 ba40c2e1
	mov      r1, r5                   ; 0224E898 0510a0e1
	add      r0, r0, #0xb20           ; 0224E89C b20e80e2
	strh     r4, [r2, #0xc]           ; 0224E8A0 bc40c2e1
	bl       Thunk_02088E5C           ; 0224E8A4 6ce9f8eb
	ldr      r0, [r7]                 ; 0224E8A8 000097e5
	mov      r1, #0x100               ; 0224E8AC 011ca0e3
	add      r0, r0, #0xb00           ; 0224E8B0 0b0c80e2
	strh     r1, [r0, #0xb6]          ; 0224E8B4 b61bc0e1
	ldr      r0, [r7]                 ; 0224E8B8 000097e5
	rsb      r1, r1, #0xff            ; 0224E8BC ff1061e2
	add      r0, r0, #0xb00           ; 0224E8C0 0b0c80e2
	ldrsh    r2, [r0, #0xb4]          ; 0224E8C4 f42bd0e1
	add      sp, sp, #0x14c           ; 0224E8C8 53df8de2
	add      r2, r2, #1               ; 0224E8CC 012082e2
	strh     r2, [r0, #0xb4]          ; 0224E8D0 b42bc0e1
	ldr      r0, [r7]                 ; 0224E8D4 000097e5
	add      r0, r0, #0xb00           ; 0224E8D8 0b0c80e2
	strh     r1, [r0, #0xfa]          ; 0224E8DC ba1fc0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224E8E0 f08fbde8
.loc_0224E8E4:
	ldrsh    r1, [r0, #0xb6]          ; 0224E8E4 f61bd0e1
	mvn      r6, #0                   ; 0224E8E8 0060e0e3
	sub      r1, r1, #0x10            ; 0224E8EC 101041e2
	strh     r1, [r0, #0xb6]          ; 0224E8F0 b61bc0e1
	bl       BattleSub_0224E08C       ; 0224E8F4 e4fdffeb
	ldr      r2, [r5]                 ; 0224E8F8 002095e5
	add      r0, r2, #0xb00           ; 0224E8FC 0b0c82e2
	ldrsh    r0, [r0, #0xb6]          ; 0224E900 f60bd0e1
	cmp      r0, #0                   ; 0224E904 000050e3
	addne    sp, sp, #0x14c           ; 0224E908 53df8d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224E90C f08fbd18
	ldrb     r0, [r2, #0xbbb]         ; 0224E910 bb0bd2e5
	cmp      r0, #0                   ; 0224E914 000050e3
	ble      .loc_0224E9AC            ; 0224E918 230000da
	; ptr 0x0225F43C
	ldr      r8, [pc, #0x8bc]         ; 0224E91C bc889fe5
	mov      fp, r4                   ; 0224E920 04b0a0e1
.loc_0224E924:
	ldr      r0, [r5]                 ; 0224E924 000095e5
	mov      r1, #0x114               ; 0224E928 451fa0e3
	ldrb     r2, [r0, #0xbba]         ; 0224E92C ba2bd0e5
	ldrb     r3, [r0, #0xbbb]         ; 0224E930 bb3bd0e5
	ldr      r0, [pc, #0x890]         ; 0224E934 90089fe5
	mla      r0, r2, r1, r0           ; 0224E938 920120e0
	sub      r1, r3, #1               ; 0224E93C 011043e2
	lsl      r1, r1, #3               ; 0224E940 8111a0e1
	add      r2, r1, r4, lsl #1       ; 0224E944 842081e0
	add      r0, r0, r4, lsl #1       ; 0224E948 840080e0
	add      r1, r8, r2, lsl #2       ; 0224E94C 021188e0
	ldr      r2, [r1]                 ; 0224E950 002091e5
	ldr      r1, [r1, #4]             ; 0224E954 041091e5
	ldrsh    r0, [r0, #0x40]          ; 0224E958 f004d0e1
	sub      sb, r2, #0x30            ; 0224E95C 309042e2
	sub      sl, r1, #0xe             ; 0224E960 0ea041e2
	bl       SkillGetName             ; 0224E964 7bc0ffeb
	ldr      r7, [r5]                 ; 0224E968 007095e5
	mov      r1, sb                   ; 0224E96C 0910a0e1
	str      r6, [sp]                 ; 0224E970 00608de5
	str      r0, [sp, #4]             ; 0224E974 04008de5
	mov      r2, sl                   ; 0224E978 0a20a0e1
	add      r0, r7, #0xb20           ; 0224E97C b20e87e2
	mov      r3, fp                   ; 0224E980 0b30a0e1
	bl       CanvasDrawText           ; 0224E984 3ceaf8eb
	add      r0, r7, #0xb20           ; 0224E988 b20e87e2
	bl       CanvasUpload             ; 0224E98C 44eaf8eb
	ldr      r2, [r5]                 ; 0224E990 002095e5
	add      r0, r4, #1               ; 0224E994 010084e2
	lsl      r0, r0, #0x10            ; 0224E998 0008a0e1
	ldrb     r1, [r2, #0xbbb]         ; 0224E99C bb1bd2e5
	asr      r4, r0, #0x10            ; 0224E9A0 4048a0e1
	cmp      r1, r0, asr #16          ; 0224E9A4 400851e1
	bgt      .loc_0224E924            ; 0224E9A8 ddffffca
.loc_0224E9AC:
	add      r0, r2, #0xb00           ; 0224E9AC 0b0c82e2
	ldrsh    r3, [r0, #0xb4]          ; 0224E9B0 f43bd0e1
	ldr      r1, [pc, #0x7fc]         ; 0224E9B4 fc179fe5
	ldr      r2, [pc, #0x824]         ; 0224E9B8 24289fe5
	add      r3, r3, #1               ; 0224E9BC 013083e2
	strh     r3, [r0, #0xb4]          ; 0224E9C0 b43bc0e1
	ldr      r1, [r1]                 ; 0224E9C4 001091e5
	mov      r0, #0x114               ; 0224E9C8 450fa0e3
	ldrb     r3, [r1, #0xbba]         ; 0224E9CC ba3bd1e5
	add      r1, r1, #0xb00           ; 0224E9D0 0b1c81e2
	ldrsh    r1, [r1, #0xb8]          ; 0224E9D4 f81bd1e1
	mla      r0, r3, r0, r2           ; 0224E9D8 932020e0
	lsl      r1, r1, #1               ; 0224E9DC 8110a0e1
	ldrsh    r0, [r1, r0]             ; 0224E9E0 f00091e1
	bl       SkillGetDescription      ; 0224E9E4 85c1ffeb
	bl       Sub_0223BE18             ; 0224E9E8 0ab5ffeb
	add      sp, sp, #0x14c           ; 0224E9EC 53df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224E9F0 f08fbde8
.loc_0224E9F4:
	ldrb     r1, [r2, #0xbbb]         ; 0224E9F4 bb1bd2e5
	ldrsh    r0, [r0, #0xb8]          ; 0224E9F8 f80bd0e1
	ldr      r6, [pc, #0x7b4]         ; 0224E9FC b4679fe5
	mov      r7, r4                   ; 0224EA00 0470a0e1
	str      r0, [sp, #0xc]           ; 0224EA04 0c008de5
	cmp      r1, #4                   ; 0224EA08 040051e3
	addls    pc, pc, r1, lsl #2       ; 0224EA0C 01f18f90
	b        .loc_0224F398            ; 0224EA10 600200ea
.loc_0224EA14:
	b        .loc_0224F398            ; 0224EA14 5f0200ea
.loc_0224EA18:
	b        .loc_0224EA28            ; 0224EA18 020000ea
.loc_0224EA1C:
	b        .loc_0224EBD8            ; 0224EA1C 6d0000ea
.loc_0224EA20:
	b        .loc_0224EE10            ; 0224EA20 fa0000ea
.loc_0224EA24:
	b        .loc_0224F084            ; 0224EA24 960100ea
.loc_0224EA28:
	add      r0, sp, #0x8c            ; 0224EA28 8c008de2
	mov      r1, r4                   ; 0224EA2C 0410a0e1
	bl       Sub_020CA4BC             ; 0224EA30 a1eef9eb
	cmp      r0, #0                   ; 0224EA34 000050e3
	addeq    r0, r4, #1               ; 0224EA38 01008402
	lsleq    r0, r0, #0x10            ; 0224EA3C 0008a001
	asreq    sb, r0, #0x10            ; 0224EA40 4098a001
	beq      .loc_0224EA74            ; 0224EA44 0a00000a
	cmp      r0, #1                   ; 0224EA48 010050e3
	ldreq    r0, [r5]                 ; 0224EA4C 00009505
	addeq    r0, r0, #0xb00           ; 0224EA50 0b0c8002
	ldrsheq  r1, [r0, #0xb8]          ; 0224EA54 f81bd001
	cmpeq    r1, #0                   ; 0224EA58 00005103
	ldrsheq  r1, [r0, #0xfa]          ; 0224EA5C fa1fd001
	subeq    r0, r4, #1               ; 0224EA60 01004402
	cmpeq    r1, r0                   ; 0224EA64 00005101
	addeq    r0, r4, #1               ; 0224EA68 01008402
	lsleq    r0, r0, #0x10            ; 0224EA6C 0008a001
	asreq    sl, r0, #0x10            ; 0224EA70 40a8a001
.loc_0224EA74:
	add      r0, sp, #0x8c            ; 0224EA74 8c008de2
	mov      r1, #2                   ; 0224EA78 0210a0e3
	str      r4, [sp, #0x10]          ; 0224EA7C 10408de5
	mov      fp, #0x114               ; 0224EA80 45bfa0e3
	bl       Sub_020CA4BC             ; 0224EA84 8ceef9eb
	cmp      r0, #1                   ; 0224EA88 010050e3
	bne      .loc_0224EAB4            ; 0224EA8C 0800001a
	ldr      r0, [r6]                 ; 0224EA90 000096e5
	add      r1, r4, #1               ; 0224EA94 011084e2
	add      r0, r0, #0xb00           ; 0224EA98 0b0c80e2
	strh     r4, [r0, #0xb8]          ; 0224EA9C b84bc0e1
	ldr      r0, [r6]                 ; 0224EAA0 000096e5
	lsl      r1, r1, #0x10            ; 0224EAA4 0118a0e1
	add      r0, r0, #0xb00           ; 0224EAA8 0b0c80e2
	strh     r4, [r0, #0xfa]          ; 0224EAAC ba4fc0e1
	asr      r4, r1, #0x10            ; 0224EAB0 4148a0e1
.loc_0224EAB4:
	ldr      r0, [r6]                 ; 0224EAB4 000096e5
	add      r0, r0, #0xb00           ; 0224EAB8 0b0c80e2
	ldrsh    r0, [r0, #0xfa]          ; 0224EABC fa0fd0e1
	cmp      r0, #0                   ; 0224EAC0 000050e3
	blt      .loc_0224EAE0            ; 0224EAC4 050000ba
	mvn      r5, #0                   ; 0224EAC8 0050e0e3
	bl       TouchGetFlag             ; 0224EACC 23b2f8eb
	cmp      r0, #0                   ; 0224EAD0 000050e3
	ldreq    r0, [r6]                 ; 0224EAD4 00009605
	addeq    r0, r0, #0xb00           ; 0224EAD8 0b0c8002
	strheq   r5, [r0, #0xfa]          ; 0224EADC ba5fc001
.loc_0224EAE0:
	bl       PadGetPressed            ; 0224EAE0 36aef8eb
	tst      r0, #1                   ; 0224EAE4 010010e3
	bne      .loc_0224EAF8            ; 0224EAE8 0200001a
	cmp      sl, #0                   ; 0224EAEC 00005ae3
	mvn      r5, #0                   ; 0224EAF0 0050e0e3
	beq      .loc_0224EBC0            ; 0224EAF4 3100000a
.loc_0224EAF8:
	ldr      r0, [r6]                 ; 0224EAF8 000096e5
	ldrb     r2, [r0, #0xbba]         ; 0224EAFC ba2bd0e5
	add      r1, r0, #0xb00           ; 0224EB00 0b1c80e2
	ldr      r0, [pc, #0x6d8]         ; 0224EB04 d8069fe5
	mla      r0, r2, fp, r0           ; 0224EB08 920b20e0
	ldrsh    r2, [r1, #0xb8]          ; 0224EB0C f82bd1e1
	ldr      r1, [sp, #0x10]          ; 0224EB10 10109de5
	lsl      r2, r2, #1               ; 0224EB14 8220a0e1
	ldrsh    r0, [r2, r0]             ; 0224EB18 f00092e1
	bl       SkillGetEffectType       ; 0224EB1C 3dc0ffeb
	cmp      r0, #0xf                 ; 0224EB20 0f0050e3
	bne      .loc_0224EB48            ; 0224EB24 0700001a
	ldr      r0, [sp, #0x10]          ; 0224EB28 10009de5
	mov      r1, #1                   ; 0224EB2C 0110a0e3
	bl       BattleGetTargets         ; 0224EB30 2f0600eb
	cmp      r0, #0                   ; 0224EB34 000050e3
	bne      .loc_0224EB48            ; 0224EB38 0200001a
.loc_0224EB3C:
	mov      r0, #3                   ; 0224EB3C 0300a0e3
	bl       SoundEffectPlay          ; 0224EB40 a3f5f8eb
	b        .loc_0224F398            ; 0224EB44 130200ea
.loc_0224EB48:
	ldr      r1, [r6]                 ; 0224EB48 001096e5
	ldrb     r0, [r1, #0xbba]         ; 0224EB4C ba0bd1e5
	add      r2, r1, #0xb00           ; 0224EB50 0b2c81e2
	ldr      r1, [pc, #0x688]         ; 0224EB54 88169fe5
	ldrsh    r2, [r2, #0xb8]          ; 0224EB58 f82bd2e1
	mla      r1, r0, fp, r1           ; 0224EB5C 901b21e0
	lsl      r2, r2, #1               ; 0224EB60 8220a0e1
	ldrsh    r1, [r2, r1]             ; 0224EB64 f11092e1
	bl       SkillGetMpCost           ; 0224EB68 4bc0ffeb
	ldr      r2, [r6]                 ; 0224EB6C 002096e5
	ldr      r1, [pc, #0x670]         ; 0224EB70 70169fe5
	ldrb     r2, [r2, #0xbba]         ; 0224EB74 ba2bd2e5
	mul      r3, r2, fp               ; 0224EB78 920b03e0
	ldrsh    r1, [r1, r3]             ; 0224EB7C f31091e1
	cmp      r0, r1                   ; 0224EB80 010050e1
	ble      .loc_0224EB8C            ; 0224EB84 000000da
	b        .loc_0224EB3C            ; 0224EB88 ebffffea
.loc_0224EB8C:
	mov      r0, #1                   ; 0224EB8C 0100a0e3
	bl       SoundEffectPlay          ; 0224EB90 8ff5f8eb
	ldr      r0, [r6]                 ; 0224EB94 000096e5
	add      r3, r8, #1               ; 0224EB98 013088e2
	ldrb     r2, [r0, #0xbba]         ; 0224EB9C ba2bd0e5
	add      r1, r0, #0xb00           ; 0224EBA0 0b1c80e2
	lsl      r0, r3, #0x10            ; 0224EBA4 0308a0e1
	mul      r3, r2, fp               ; 0224EBA8 920b03e0
	ldrsh    r2, [r1, #0xb8]          ; 0224EBAC f82bd1e1
	ldr      r1, [pc, #0x634]         ; 0224EBB0 34169fe5
	asr      r8, r0, #0x10            ; 0224EBB4 4088a0e1
	strb     r2, [r1, r3]             ; 0224EBB8 0320c1e7
	b        .loc_0224F398            ; 0224EBBC f50100ea
.loc_0224EBC0:
	bl       PadGetPressed            ; 0224EBC0 feadf8eb
	tst      r0, #2                   ; 0224EBC4 020010e3
	bne      .loc_0224EBD4            ; 0224EBC8 0100001a
	cmp      sb, #0                   ; 0224EBCC 000059e3
	beq      .loc_0224F398            ; 0224EBD0 f001000a
.loc_0224EBD4:
	b        .loc_0224F378            ; 0224EBD4 e70100ea
.loc_0224EBD8:
	add      r0, sp, #0x6c            ; 0224EBD8 6c008de2
	mov      r1, r4                   ; 0224EBDC 0410a0e1
	mov      fp, r4                   ; 0224EBE0 04b0a0e1
	bl       Sub_020CA4BC             ; 0224EBE4 34eef9eb
	cmp      r0, #0                   ; 0224EBE8 000050e3
	addeq    r0, r4, #1               ; 0224EBEC 01008402
	lsleq    r0, r0, #0x10            ; 0224EBF0 0008a001
	asreq    sb, r0, #0x10            ; 0224EBF4 4098a001
	beq      .loc_0224EC48            ; 0224EBF8 1200000a
	cmp      r0, #1                   ; 0224EBFC 010050e3
	bne      .loc_0224EC18            ; 0224EC00 0400001a
	ldr      r0, [r5]                 ; 0224EC04 000095e5
	add      r0, r0, #0xb00           ; 0224EC08 0b0c80e2
	ldrsh    r1, [r0, #0xb8]          ; 0224EC0C f81bd0e1
	cmp      r1, #0                   ; 0224EC10 000051e3
	b        .loc_0224EC2C            ; 0224EC14 040000ea
.loc_0224EC18:
	cmp      r0, #2                   ; 0224EC18 020050e3
	ldreq    r0, [r5]                 ; 0224EC1C 00009505
	addeq    r0, r0, #0xb00           ; 0224EC20 0b0c8002
	ldrsheq  r1, [r0, #0xb8]          ; 0224EC24 f81bd001
	cmpeq    r1, #1                   ; 0224EC28 01005103
.loc_0224EC2C:
	ldrsheq  r1, [r0, #0xfa]          ; 0224EC2C fa1fd001
	subeq    r0, r4, #1               ; 0224EC30 01004402
	cmpeq    r1, r0                   ; 0224EC34 00005101
	addeq    r0, r4, #1               ; 0224EC38 01008402
	lsleq    r0, r0, #0x10            ; 0224EC3C 0008a001
	asreq    sl, r0, #0x10            ; 0224EC40 40a8a001
	moveq    r4, sl                   ; 0224EC44 0a40a001
.loc_0224EC48:
	add      r0, sp, #0x6c            ; 0224EC48 6c008de2
	mov      r1, #2                   ; 0224EC4C 0210a0e3
	mov      r5, #1                   ; 0224EC50 0150a0e3
	bl       Sub_020CA4BC             ; 0224EC54 18eef9eb
	cmp      r0, #1                   ; 0224EC58 010050e3
	bne      .loc_0224EC84            ; 0224EC5C 0800001a
	ldr      r0, [r6]                 ; 0224EC60 000096e5
	add      r1, r4, #1               ; 0224EC64 011084e2
	add      r0, r0, #0xb00           ; 0224EC68 0b0c80e2
	strh     fp, [r0, #0xb8]          ; 0224EC6C b8bbc0e1
	ldr      r0, [r6]                 ; 0224EC70 000096e5
	lsl      r1, r1, #0x10            ; 0224EC74 0118a0e1
	add      r0, r0, #0xb00           ; 0224EC78 0b0c80e2
	strh     fp, [r0, #0xfa]          ; 0224EC7C babfc0e1
	b        .loc_0224ECAC            ; 0224EC80 090000ea
.loc_0224EC84:
	cmp      r0, #2                   ; 0224EC84 020050e3
	bne      .loc_0224ECB0            ; 0224EC88 0800001a
	ldr      r0, [r6]                 ; 0224EC8C 000096e5
	add      r1, r4, #1               ; 0224EC90 011084e2
	add      r0, r0, #0xb00           ; 0224EC94 0b0c80e2
	strh     r5, [r0, #0xb8]          ; 0224EC98 b85bc0e1
	ldr      r0, [r6]                 ; 0224EC9C 000096e5
	lsl      r1, r1, #0x10            ; 0224ECA0 0118a0e1
	add      r0, r0, #0xb00           ; 0224ECA4 0b0c80e2
	strh     r5, [r0, #0xfa]          ; 0224ECA8 ba5fc0e1
.loc_0224ECAC:
	asr      r4, r1, #0x10            ; 0224ECAC 4148a0e1
.loc_0224ECB0:
	ldr      r0, [r6]                 ; 0224ECB0 000096e5
	add      r0, r0, #0xb00           ; 0224ECB4 0b0c80e2
	ldrsh    r0, [r0, #0xfa]          ; 0224ECB8 fa0fd0e1
	cmp      r0, #0                   ; 0224ECBC 000050e3
	blt      .loc_0224ECDC            ; 0224ECC0 050000ba
	mvn      r5, #0                   ; 0224ECC4 0050e0e3
	bl       TouchGetFlag             ; 0224ECC8 a4b1f8eb
	cmp      r0, #0                   ; 0224ECCC 000050e3
	ldreq    r0, [r6]                 ; 0224ECD0 00009605
	addeq    r0, r0, #0xb00           ; 0224ECD4 0b0c8002
	strheq   r5, [r0, #0xfa]          ; 0224ECD8 ba5fc001
.loc_0224ECDC:
	mov      r5, #1                   ; 0224ECDC 0150a0e3
	bl       PadGetPressed            ; 0224ECE0 b6adf8eb
	tst      r0, #0x40                ; 0224ECE4 400010e3
	ldrne    r0, [r6]                 ; 0224ECE8 00009615
	addne    r0, r0, #0xb00           ; 0224ECEC 0b0c8012
	strhne   fp, [r0, #0xb8]          ; 0224ECF0 b8bbc011
	bne      .loc_0224F398            ; 0224ECF4 a701001a
	bl       PadGetPressed            ; 0224ECF8 b0adf8eb
	tst      r0, #0x80                ; 0224ECFC 800010e3
	ldrne    r0, [r6]                 ; 0224ED00 00009615
	addne    r0, r0, #0xb00           ; 0224ED04 0b0c8012
	strhne   r5, [r0, #0xb8]          ; 0224ED08 b85bc011
	bne      .loc_0224F398            ; 0224ED0C a101001a
	bl       PadGetPressed            ; 0224ED10 aaadf8eb
	tst      r0, #1                   ; 0224ED14 010010e3
	bne      .loc_0224ED28            ; 0224ED18 0200001a
	cmp      sl, #0                   ; 0224ED1C 00005ae3
	mvn      r5, #0                   ; 0224ED20 0050e0e3
	beq      .loc_0224EDF8            ; 0224ED24 3300000a
.loc_0224ED28:
	ldr      r0, [r6]                 ; 0224ED28 000096e5
	mov      r1, #0x114               ; 0224ED2C 451fa0e3
	ldrb     r3, [r0, #0xbba]         ; 0224ED30 ba3bd0e5
	add      r2, r0, #0xb00           ; 0224ED34 0b2c80e2
	ldr      r0, [pc, #0x4a4]         ; 0224ED38 a4049fe5
	ldrsh    r2, [r2, #0xb8]          ; 0224ED3C f82bd2e1
	mla      r0, r3, r1, r0           ; 0224ED40 930120e0
	lsl      r2, r2, #1               ; 0224ED44 8220a0e1
	ldrsh    r0, [r2, r0]             ; 0224ED48 f00092e1
	mov      r1, fp                   ; 0224ED4C 0b10a0e1
	bl       SkillGetEffectType       ; 0224ED50 b0bfffeb
	cmp      r0, #0xf                 ; 0224ED54 0f0050e3
	bne      .loc_0224ED74            ; 0224ED58 0500001a
	mov      r0, fp                   ; 0224ED5C 0b00a0e1
	mov      r1, #1                   ; 0224ED60 0110a0e3
	bl       BattleGetTargets         ; 0224ED64 a20500eb
	cmp      r0, #0                   ; 0224ED68 000050e3
	bne      .loc_0224ED74            ; 0224ED6C 0000001a
	b        .loc_0224EB3C            ; 0224ED70 71ffffea
.loc_0224ED74:
	ldr      r1, [r6]                 ; 0224ED74 001096e5
	mov      r2, #0x114               ; 0224ED78 452fa0e3
	ldrb     r0, [r1, #0xbba]         ; 0224ED7C ba0bd1e5
	add      r3, r1, #0xb00           ; 0224ED80 0b3c81e2
	ldr      r1, [pc, #0x458]         ; 0224ED84 58149fe5
	mla      r1, r0, r2, r1           ; 0224ED88 901221e0
	ldrsh    r2, [r3, #0xb8]          ; 0224ED8C f82bd3e1
	lsl      r2, r2, #1               ; 0224ED90 8220a0e1
	ldrsh    r1, [r2, r1]             ; 0224ED94 f11092e1
	bl       SkillGetMpCost           ; 0224ED98 bfbfffeb
	ldr      r1, [r6]                 ; 0224ED9C 001096e5
	ldr      r2, [pc, #0x440]         ; 0224EDA0 40249fe5
	ldrb     r3, [r1, #0xbba]         ; 0224EDA4 ba3bd1e5
	mov      r1, #0x114               ; 0224EDA8 451fa0e3
	mul      r1, r3, r1               ; 0224EDAC 930101e0
	ldrsh    r1, [r2, r1]             ; 0224EDB0 f11092e1
	cmp      r0, r1                   ; 0224EDB4 010050e1
	ble      .loc_0224EDC0            ; 0224EDB8 000000da
	b        .loc_0224EB3C            ; 0224EDBC 5effffea
.loc_0224EDC0:
	mov      r0, #1                   ; 0224EDC0 0100a0e3
	bl       SoundEffectPlay          ; 0224EDC4 02f5f8eb
	ldr      r0, [r6]                 ; 0224EDC8 000096e5
	add      r1, r8, #1               ; 0224EDCC 011088e2
	add      r2, r0, #0xb00           ; 0224EDD0 0b2c80e2
	ldrb     r3, [r0, #0xbba]         ; 0224EDD4 ba3bd0e5
	mov      r0, #0x114               ; 0224EDD8 450fa0e3
	ldrsh    r2, [r2, #0xb8]          ; 0224EDDC f82bd2e1
	mul      r5, r3, r0               ; 0224EDE0 930005e0
	ldr      r0, [pc, #0x400]         ; 0224EDE4 00049fe5
	lsl      r1, r1, #0x10            ; 0224EDE8 0118a0e1
	asr      r8, r1, #0x10            ; 0224EDEC 4188a0e1
	strb     r2, [r0, r5]             ; 0224EDF0 0520c0e7
	b        .loc_0224F398            ; 0224EDF4 670100ea
.loc_0224EDF8:
	bl       PadGetPressed            ; 0224EDF8 70adf8eb
	tst      r0, #2                   ; 0224EDFC 020010e3
	bne      .loc_0224EE0C            ; 0224EE00 0100001a
	cmp      sb, #0                   ; 0224EE04 000059e3
	beq      .loc_0224F398            ; 0224EE08 6201000a
.loc_0224EE0C:
	b        .loc_0224F378            ; 0224EE0C 590100ea
.loc_0224EE10:
	add      r0, sp, #0x44            ; 0224EE10 44008de2
	mov      r1, r4                   ; 0224EE14 0410a0e1
	mov      fp, r4                   ; 0224EE18 04b0a0e1
	bl       Sub_020CA4BC             ; 0224EE1C a6edf9eb
	cmp      r0, #0                   ; 0224EE20 000050e3
	addeq    r0, r4, #1               ; 0224EE24 01008402
	lsleq    r0, r0, #0x10            ; 0224EE28 0008a001
	asreq    sb, r0, #0x10            ; 0224EE2C 4098a001
	beq      .loc_0224EE9C            ; 0224EE30 1900000a
	cmp      r0, #1                   ; 0224EE34 010050e3
	bne      .loc_0224EE50            ; 0224EE38 0400001a
	ldr      r0, [r5]                 ; 0224EE3C 000095e5
	add      r0, r0, #0xb00           ; 0224EE40 0b0c80e2
	ldrsh    r1, [r0, #0xb8]          ; 0224EE44 f81bd0e1
	cmp      r1, #0                   ; 0224EE48 000051e3
	b        .loc_0224EE80            ; 0224EE4C 0b0000ea
.loc_0224EE50:
	cmp      r0, #2                   ; 0224EE50 020050e3
	bne      .loc_0224EE6C            ; 0224EE54 0400001a
	ldr      r0, [r5]                 ; 0224EE58 000095e5
	add      r0, r0, #0xb00           ; 0224EE5C 0b0c80e2
	ldrsh    r1, [r0, #0xb8]          ; 0224EE60 f81bd0e1
	cmp      r1, #1                   ; 0224EE64 010051e3
	b        .loc_0224EE80            ; 0224EE68 040000ea
.loc_0224EE6C:
	cmp      r0, #3                   ; 0224EE6C 030050e3
	ldreq    r0, [r5]                 ; 0224EE70 00009505
	addeq    r0, r0, #0xb00           ; 0224EE74 0b0c8002
	ldrsheq  r1, [r0, #0xb8]          ; 0224EE78 f81bd001
	cmpeq    r1, #2                   ; 0224EE7C 02005103
.loc_0224EE80:
	ldrsheq  r1, [r0, #0xfa]          ; 0224EE80 fa1fd001
	subeq    r0, r4, #1               ; 0224EE84 01004402
	cmpeq    r1, r0                   ; 0224EE88 00005101
	addeq    r0, r4, #1               ; 0224EE8C 01008402
	lsleq    r0, r0, #0x10            ; 0224EE90 0008a001
	asreq    sl, r0, #0x10            ; 0224EE94 40a8a001
	moveq    r4, sl                   ; 0224EE98 0a40a001
.loc_0224EE9C:
	mov      r5, #2                   ; 0224EE9C 0250a0e3
	add      r0, sp, #0x44            ; 0224EEA0 44008de2
	mov      r1, r5                   ; 0224EEA4 0510a0e1
	bl       Sub_020CA4BC             ; 0224EEA8 83edf9eb
	cmp      r0, #1                   ; 0224EEAC 010050e3
	bne      .loc_0224EEDC            ; 0224EEB0 0900001a
	ldr      r0, [r6]                 ; 0224EEB4 000096e5
	add      r1, r4, #1               ; 0224EEB8 011084e2
	add      r0, r0, #0xb00           ; 0224EEBC 0b0c80e2
	mov      r2, #0                   ; 0224EEC0 0020a0e3
	strh     r2, [r0, #0xb8]          ; 0224EEC4 b82bc0e1
	ldr      r0, [r6]                 ; 0224EEC8 000096e5
	lsl      r1, r1, #0x10            ; 0224EECC 0118a0e1
	add      r0, r0, #0xb00           ; 0224EED0 0b0c80e2
	strh     r2, [r0, #0xfa]          ; 0224EED4 ba2fc0e1
	b        .loc_0224EF38            ; 0224EED8 160000ea
.loc_0224EEDC:
	cmp      r0, #2                   ; 0224EEDC 020050e3
	mov      r1, #1                   ; 0224EEE0 0110a0e3
	bne      .loc_0224EF10            ; 0224EEE4 0900001a
	ldr      r0, [r6]                 ; 0224EEE8 000096e5
	add      r2, r4, #1               ; 0224EEEC 012084e2
	add      r0, r0, #0xb00           ; 0224EEF0 0b0c80e2
	strh     r1, [r0, #0xb8]          ; 0224EEF4 b81bc0e1
	ldr      r0, [r6]                 ; 0224EEF8 000096e5
	lsl      r2, r2, #0x10            ; 0224EEFC 0228a0e1
	add      r0, r0, #0xb00           ; 0224EF00 0b0c80e2
	strh     r1, [r0, #0xfa]          ; 0224EF04 ba1fc0e1
	asr      r4, r2, #0x10            ; 0224EF08 4248a0e1
	b        .loc_0224EF3C            ; 0224EF0C 0a0000ea
.loc_0224EF10:
	cmp      r0, #3                   ; 0224EF10 030050e3
	bne      .loc_0224EF3C            ; 0224EF14 0800001a
	ldr      r0, [r6]                 ; 0224EF18 000096e5
	add      r1, r4, #1               ; 0224EF1C 011084e2
	add      r0, r0, #0xb00           ; 0224EF20 0b0c80e2
	strh     r5, [r0, #0xb8]          ; 0224EF24 b85bc0e1
	ldr      r0, [r6]                 ; 0224EF28 000096e5
	lsl      r1, r1, #0x10            ; 0224EF2C 0118a0e1
	add      r0, r0, #0xb00           ; 0224EF30 0b0c80e2
	strh     r5, [r0, #0xfa]          ; 0224EF34 ba5fc0e1
.loc_0224EF38:
	asr      r4, r1, #0x10            ; 0224EF38 4148a0e1
.loc_0224EF3C:
	ldr      r0, [r6]                 ; 0224EF3C 000096e5
	add      r0, r0, #0xb00           ; 0224EF40 0b0c80e2
	ldrsh    r0, [r0, #0xfa]          ; 0224EF44 fa0fd0e1
	cmp      r0, #0                   ; 0224EF48 000050e3
	blt      .loc_0224EF68            ; 0224EF4C 050000ba
	mvn      r5, #0                   ; 0224EF50 0050e0e3
	bl       TouchGetFlag             ; 0224EF54 01b1f8eb
	cmp      r0, #0                   ; 0224EF58 000050e3
	ldreq    r0, [r6]                 ; 0224EF5C 00009605
	addeq    r0, r0, #0xb00           ; 0224EF60 0b0c8002
	strheq   r5, [r0, #0xfa]          ; 0224EF64 ba5fc001
.loc_0224EF68:
	mov      r5, #1                   ; 0224EF68 0150a0e3
	bl       PadGetPressed            ; 0224EF6C 13adf8eb
	tst      r0, #0x40                ; 0224EF70 400010e3
	ldrne    r0, [r6]                 ; 0224EF74 00009615
	addne    r0, r0, #0xb00           ; 0224EF78 0b0c8012
	strhne   fp, [r0, #0xb8]          ; 0224EF7C b8bbc011
	bne      .loc_0224F398            ; 0224EF80 0401001a
	bl       PadGetPressed            ; 0224EF84 0dadf8eb
	tst      r0, #0x20                ; 0224EF88 200010e3
	ldrne    r0, [r6]                 ; 0224EF8C 00009615
	addne    r0, r0, #0xb00           ; 0224EF90 0b0c8012
	strhne   r5, [r0, #0xb8]          ; 0224EF94 b85bc011
	bne      .loc_0224F398            ; 0224EF98 fe00001a
	mov      r5, #2                   ; 0224EF9C 0250a0e3
	bl       PadGetPressed            ; 0224EFA0 06adf8eb
	tst      r0, #0x10                ; 0224EFA4 100010e3
	ldrne    r0, [r6]                 ; 0224EFA8 00009615
	addne    r0, r0, #0xb00           ; 0224EFAC 0b0c8012
	strhne   r5, [r0, #0xb8]          ; 0224EFB0 b85bc011
	bne      .loc_0224F398            ; 0224EFB4 f700001a
	bl       PadGetPressed            ; 0224EFB8 00adf8eb
	tst      r0, #1                   ; 0224EFBC 010010e3
	bne      .loc_0224EFD0            ; 0224EFC0 0200001a
	cmp      sl, #0                   ; 0224EFC4 00005ae3
	mvn      r5, #0                   ; 0224EFC8 0050e0e3
	beq      .loc_0224F06C            ; 0224EFCC 2600000a
.loc_0224EFD0:
	ldr      r0, [r6]                 ; 0224EFD0 000096e5
	mov      r1, #0x114               ; 0224EFD4 451fa0e3
	ldrb     r3, [r0, #0xbba]         ; 0224EFD8 ba3bd0e5
	add      r2, r0, #0xb00           ; 0224EFDC 0b2c80e2
	ldr      r0, [pc, #0x1fc]         ; 0224EFE0 fc019fe5
	ldrsh    r2, [r2, #0xb8]          ; 0224EFE4 f82bd2e1
	mla      r0, r3, r1, r0           ; 0224EFE8 930120e0
	lsl      r2, r2, #1               ; 0224EFEC 8220a0e1
	ldrsh    r0, [r2, r0]             ; 0224EFF0 f00092e1
	mov      r1, fp                   ; 0224EFF4 0b10a0e1
	bl       SkillGetEffectType       ; 0224EFF8 06bfffeb
	cmp      r0, #0xf                 ; 0224EFFC 0f0050e3
	bne      .loc_0224F01C            ; 0224F000 0500001a
	mov      r0, fp                   ; 0224F004 0b00a0e1
	mov      r1, #1                   ; 0224F008 0110a0e3
	bl       BattleGetTargets         ; 0224F00C f80400eb
	cmp      r0, #0                   ; 0224F010 000050e3
	bne      .loc_0224F01C            ; 0224F014 0000001a
	b        .loc_0224EB3C            ; 0224F018 c7feffea
.loc_0224F01C:
	ldr      r1, [r6]                 ; 0224F01C 001096e5
	mov      r2, #0x114               ; 0224F020 452fa0e3
	ldrb     r0, [r1, #0xbba]         ; 0224F024 ba0bd1e5
	add      r3, r1, #0xb00           ; 0224F028 0b3c81e2
	ldr      r1, [pc, #0x1b0]         ; 0224F02C b0119fe5
	mla      r1, r0, r2, r1           ; 0224F030 901221e0
	ldrsh    r2, [r3, #0xb8]          ; 0224F034 f82bd3e1
	lsl      r2, r2, #1               ; 0224F038 8220a0e1
	ldrsh    r1, [r2, r1]             ; 0224F03C f11092e1
	bl       SkillGetMpCost           ; 0224F040 15bfffeb
	ldr      r1, [r6]                 ; 0224F044 001096e5
	ldr      r2, [pc, #0x198]         ; 0224F048 98219fe5
	ldrb     r3, [r1, #0xbba]         ; 0224F04C ba3bd1e5
	mov      r1, #0x114               ; 0224F050 451fa0e3
	mul      r1, r3, r1               ; 0224F054 930101e0
	ldrsh    r1, [r2, r1]             ; 0224F058 f11092e1
	cmp      r0, r1                   ; 0224F05C 010050e1
	ble      .loc_0224F068            ; 0224F060 000000da
	b        .loc_0224EB3C            ; 0224F064 b4feffea
.loc_0224F068:
	b        .loc_0224EDC0            ; 0224F068 54ffffea
.loc_0224F06C:
	bl       PadGetPressed            ; 0224F06C d3acf8eb
	tst      r0, #2                   ; 0224F070 020010e3
	bne      .loc_0224F080            ; 0224F074 0100001a
	cmp      sb, #0                   ; 0224F078 000059e3
	beq      .loc_0224F398            ; 0224F07C c500000a
.loc_0224F080:
	b        .loc_0224F378            ; 0224F080 bc0000ea
.loc_0224F084:
	add      r0, sp, #0x14            ; 0224F084 14008de2
	mov      r1, r4                   ; 0224F088 0410a0e1
	mov      fp, r4                   ; 0224F08C 04b0a0e1
	bl       Sub_020CA4BC             ; 0224F090 09edf9eb
	cmp      r0, #0                   ; 0224F094 000050e3
	addeq    r0, r4, #1               ; 0224F098 01008402
	lsleq    r0, r0, #0x10            ; 0224F09C 0008a001
	asreq    sb, r0, #0x10            ; 0224F0A0 4098a001
	beq      .loc_0224F12C            ; 0224F0A4 2000000a
	cmp      r0, #1                   ; 0224F0A8 010050e3
	bne      .loc_0224F0C4            ; 0224F0AC 0400001a
	ldr      r0, [r5]                 ; 0224F0B0 000095e5
	add      r0, r0, #0xb00           ; 0224F0B4 0b0c80e2
	ldrsh    r1, [r0, #0xb8]          ; 0224F0B8 f81bd0e1
	cmp      r1, #0                   ; 0224F0BC 000051e3
	b        .loc_0224F110            ; 0224F0C0 120000ea
.loc_0224F0C4:
	cmp      r0, #2                   ; 0224F0C4 020050e3
	bne      .loc_0224F0E0            ; 0224F0C8 0400001a
	ldr      r0, [r5]                 ; 0224F0CC 000095e5
	add      r0, r0, #0xb00           ; 0224F0D0 0b0c80e2
	ldrsh    r1, [r0, #0xb8]          ; 0224F0D4 f81bd0e1
	cmp      r1, #1                   ; 0224F0D8 010051e3
	b        .loc_0224F110            ; 0224F0DC 0b0000ea
.loc_0224F0E0:
	cmp      r0, #3                   ; 0224F0E0 030050e3
	bne      .loc_0224F0FC            ; 0224F0E4 0400001a
	ldr      r0, [r5]                 ; 0224F0E8 000095e5
	add      r0, r0, #0xb00           ; 0224F0EC 0b0c80e2
	ldrsh    r1, [r0, #0xb8]          ; 0224F0F0 f81bd0e1
	cmp      r1, #2                   ; 0224F0F4 020051e3
	b        .loc_0224F110            ; 0224F0F8 040000ea
.loc_0224F0FC:
	cmp      r0, #4                   ; 0224F0FC 040050e3
	ldreq    r0, [r5]                 ; 0224F100 00009505
	addeq    r0, r0, #0xb00           ; 0224F104 0b0c8002
	ldrsheq  r1, [r0, #0xb8]          ; 0224F108 f81bd001
	cmpeq    r1, #3                   ; 0224F10C 03005103
.loc_0224F110:
	ldrsheq  r1, [r0, #0xfa]          ; 0224F110 fa1fd001
	subeq    r0, r4, #1               ; 0224F114 01004402
	cmpeq    r1, r0                   ; 0224F118 00005101
	addeq    r0, r4, #1               ; 0224F11C 01008402
	lsleq    r0, r0, #0x10            ; 0224F120 0008a001
	asreq    sl, r0, #0x10            ; 0224F124 40a8a001
	moveq    r4, sl                   ; 0224F128 0a40a001
.loc_0224F12C:
	mov      r5, #2                   ; 0224F12C 0250a0e3
	add      r0, sp, #0x14            ; 0224F130 14008de2
	mov      r1, r5                   ; 0224F134 0510a0e1
	bl       Sub_020CA4BC             ; 0224F138 dfecf9eb
	cmp      r0, #1                   ; 0224F13C 010050e3
	bne      .loc_0224F170            ; 0224F140 0a00001a
	ldr      r0, [r6]                 ; 0224F144 000096e5
	add      r1, r4, #1               ; 0224F148 011084e2
	add      r0, r0, #0xb00           ; 0224F14C 0b0c80e2
	mov      r2, #0                   ; 0224F150 0020a0e3
	strh     r2, [r0, #0xb8]          ; 0224F154 b82bc0e1
	ldr      r0, [r6]                 ; 0224F158 000096e5
	lsl      r1, r1, #0x10            ; 0224F15C 0118a0e1
	add      r0, r0, #0xb00           ; 0224F160 0b0c80e2
	strh     r2, [r0, #0xfa]          ; 0224F164 ba2fc0e1
.loc_0224F168:
	asr      r4, r1, #0x10            ; 0224F168 4148a0e1
	b        .loc_0224F21C            ; 0224F16C 2a0000ea
.loc_0224F170:
	cmp      r0, #2                   ; 0224F170 020050e3
	mov      r1, #1                   ; 0224F174 0110a0e3
	bne      .loc_0224F180            ; 0224F178 0000001a
	b        .loc_0224F1F8            ; 0224F17C 1d0000ea
.loc_0224F180:
	cmp      r0, #3                   ; 0224F180 030050e3
	mov      r1, #3                   ; 0224F184 0310a0e3
	bne      .loc_0224F1F0            ; 0224F188 1800001a
	ldr      r0, [r6]                 ; 0224F18C 000096e5
	add      r1, r4, #1               ; 0224F190 011084e2
	add      r0, r0, #0xb00           ; 0224F194 0b0c80e2
	strh     r5, [r0, #0xb8]          ; 0224F198 b85bc0e1
	ldr      r0, [r6]                 ; 0224F19C 000096e5
	lsl      r1, r1, #0x10            ; 0224F1A0 0118a0e1
	add      r0, r0, #0xb00           ; 0224F1A4 0b0c80e2
	strh     r5, [r0, #0xfa]          ; 0224F1A8 ba5fc0e1
	b        .loc_0224F168            ; 0224F1AC edffffea
	.word    0x0225F1B0          ; 0224F1B0
	.word    0x0225F1C8          ; 0224F1B4
	.word    0x0225F900          ; 0224F1B8
	.word    0x0225F1E0          ; 0224F1BC
	.word    0x0225F1F8          ; 0224F1C0
	.word    0x0225F218          ; 0224F1C4
	.word    0x0225F240          ; 0224F1C8
	.word    0x0225FB7C          ; 0224F1CC
	.word    0x000006E8          ; 0224F1D0
	.word    0x00000708          ; 0224F1D4
	.word    0x0225F4BC          ; 0224F1D8
	.word    0x0225F4C0          ; 0224F1DC
	.word    0x0225F43C          ; 0224F1E0
	.word    0x0225FBBC          ; 0224F1E4
	.word    0x0225FBB8          ; 0224F1E8
	.word    0x0225FBF6          ; 0224F1EC
.loc_0224F1F0:
	cmp      r0, #4                   ; 0224F1F0 040050e3
	bne      .loc_0224F21C            ; 0224F1F4 0800001a
.loc_0224F1F8:
	ldr      r0, [r6]                 ; 0224F1F8 000096e5
	add      r2, r4, #1               ; 0224F1FC 012084e2
	add      r0, r0, #0xb00           ; 0224F200 0b0c80e2
	strh     r1, [r0, #0xb8]          ; 0224F204 b81bc0e1
	ldr      r0, [r6]                 ; 0224F208 000096e5
	lsl      r2, r2, #0x10            ; 0224F20C 0228a0e1
	add      r0, r0, #0xb00           ; 0224F210 0b0c80e2
	strh     r1, [r0, #0xfa]          ; 0224F214 ba1fc0e1
	asr      r4, r2, #0x10            ; 0224F218 4248a0e1
.loc_0224F21C:
	ldr      r0, [r6]                 ; 0224F21C 000096e5
	add      r0, r0, #0xb00           ; 0224F220 0b0c80e2
	ldrsh    r0, [r0, #0xfa]          ; 0224F224 fa0fd0e1
	cmp      r0, #0                   ; 0224F228 000050e3
	blt      .loc_0224F248            ; 0224F22C 050000ba
	mvn      r5, #0                   ; 0224F230 0050e0e3
	bl       TouchGetFlag             ; 0224F234 49b0f8eb
	cmp      r0, #0                   ; 0224F238 000050e3
	ldreq    r0, [r6]                 ; 0224F23C 00009605
	addeq    r0, r0, #0xb00           ; 0224F240 0b0c8002
	strheq   r5, [r0, #0xfa]          ; 0224F244 ba5fc001
.loc_0224F248:
	mov      r5, #1                   ; 0224F248 0150a0e3
	bl       PadGetPressed            ; 0224F24C 5bacf8eb
	tst      r0, #0x40                ; 0224F250 400010e3
	ldrne    r0, [r6]                 ; 0224F254 00009615
	addne    r0, r0, #0xb00           ; 0224F258 0b0c8012
	strhne   fp, [r0, #0xb8]          ; 0224F25C b8bbc011
	bne      .loc_0224F398            ; 0224F260 4c00001a
	bl       PadGetPressed            ; 0224F264 55acf8eb
	tst      r0, #0x20                ; 0224F268 200010e3
	ldrne    r0, [r6]                 ; 0224F26C 00009615
	addne    r0, r0, #0xb00           ; 0224F270 0b0c8012
	strhne   r5, [r0, #0xb8]          ; 0224F274 b85bc011
	bne      .loc_0224F398            ; 0224F278 4600001a
	mov      r5, #3                   ; 0224F27C 0350a0e3
	bl       PadGetPressed            ; 0224F280 4eacf8eb
	tst      r0, #0x10                ; 0224F284 100010e3
	ldrne    r0, [r6]                 ; 0224F288 00009615
	movne    r1, #2                   ; 0224F28C 0210a013
	addne    r0, r0, #0xb00           ; 0224F290 0b0c8012
	strhne   r1, [r0, #0xb8]          ; 0224F294 b81bc011
	bne      .loc_0224F398            ; 0224F298 3e00001a
	bl       PadGetPressed            ; 0224F29C 47acf8eb
	tst      r0, #0x80                ; 0224F2A0 800010e3
	ldrne    r0, [r6]                 ; 0224F2A4 00009615
	addne    r0, r0, #0xb00           ; 0224F2A8 0b0c8012
	strhne   r5, [r0, #0xb8]          ; 0224F2AC b85bc011
	bne      .loc_0224F398            ; 0224F2B0 3800001a
	bl       PadGetPressed            ; 0224F2B4 41acf8eb
	tst      r0, #1                   ; 0224F2B8 010010e3
	bne      .loc_0224F2CC            ; 0224F2BC 0200001a
	cmp      sl, #0                   ; 0224F2C0 00005ae3
	mvn      r5, #0                   ; 0224F2C4 0050e0e3
	beq      .loc_0224F368            ; 0224F2C8 2600000a
.loc_0224F2CC:
	ldr      r0, [r6]                 ; 0224F2CC 000096e5
	mov      r1, #0x114               ; 0224F2D0 451fa0e3
	ldrb     r3, [r0, #0xbba]         ; 0224F2D4 ba3bd0e5
	add      r2, r0, #0xb00           ; 0224F2D8 0b2c80e2
	ldr      r0, [pc, #-0x100]        ; 0224F2DC 00011fe5
	ldrsh    r2, [r2, #0xb8]          ; 0224F2E0 f82bd2e1
	mla      r0, r3, r1, r0           ; 0224F2E4 930120e0
	lsl      r2, r2, #1               ; 0224F2E8 8220a0e1
	ldrsh    r0, [r2, r0]             ; 0224F2EC f00092e1
	mov      r1, fp                   ; 0224F2F0 0b10a0e1
	bl       SkillGetEffectType       ; 0224F2F4 47beffeb
	cmp      r0, #0xf                 ; 0224F2F8 0f0050e3
	bne      .loc_0224F318            ; 0224F2FC 0500001a
	mov      r0, fp                   ; 0224F300 0b00a0e1
	mov      r1, #1                   ; 0224F304 0110a0e3
	bl       BattleGetTargets         ; 0224F308 390400eb
	cmp      r0, #0                   ; 0224F30C 000050e3
	bne      .loc_0224F318            ; 0224F310 0000001a
	b        .loc_0224EB3C            ; 0224F314 08feffea
.loc_0224F318:
	ldr      r1, [r6]                 ; 0224F318 001096e5
	mov      r2, #0x114               ; 0224F31C 452fa0e3
	ldrb     r0, [r1, #0xbba]         ; 0224F320 ba0bd1e5
	add      r3, r1, #0xb00           ; 0224F324 0b3c81e2
	ldr      r1, [pc, #-0x14c]        ; 0224F328 4c111fe5
	mla      r1, r0, r2, r1           ; 0224F32C 901221e0
	ldrsh    r2, [r3, #0xb8]          ; 0224F330 f82bd3e1
	lsl      r2, r2, #1               ; 0224F334 8220a0e1
	ldrsh    r1, [r2, r1]             ; 0224F338 f11092e1
	bl       SkillGetMpCost           ; 0224F33C 56beffeb
	ldr      r1, [r6]                 ; 0224F340 001096e5
	ldr      r2, [pc, #-0x164]        ; 0224F344 64211fe5
	ldrb     r3, [r1, #0xbba]         ; 0224F348 ba3bd1e5
	mov      r1, #0x114               ; 0224F34C 451fa0e3
	mul      r1, r3, r1               ; 0224F350 930101e0
	ldrsh    r1, [r2, r1]             ; 0224F354 f11092e1
	cmp      r0, r1                   ; 0224F358 010050e1
	ble      .loc_0224F364            ; 0224F35C 000000da
	b        .loc_0224EB3C            ; 0224F360 f5fdffea
.loc_0224F364:
	b        .loc_0224EDC0            ; 0224F364 95feffea
.loc_0224F368:
	bl       PadGetPressed            ; 0224F368 14acf8eb
	tst      r0, #2                   ; 0224F36C 020010e3
	cmpeq    sb, #0                   ; 0224F370 00005903
	beq      .loc_0224F398            ; 0224F374 0700000a
.loc_0224F378:
	ldr      r0, [r6]                 ; 0224F378 000096e5
	add      r1, r0, #0xb00           ; 0224F37C 0b1c80e2
	mov      r0, #2                   ; 0224F380 0200a0e3
	strh     r5, [r1, #0xb8]          ; 0224F384 b85bc1e1
	bl       SoundEffectPlay          ; 0224F388 91f3f8eb
	add      r0, r8, #1               ; 0224F38C 010088e2
	lsl      r0, r0, #0x10            ; 0224F390 0008a0e1
	asr      r8, r0, #0x10            ; 0224F394 4088a0e1
.loc_0224F398:
	ldr      r0, [r6]                 ; 0224F398 000096e5
	mov      fp, #3                   ; 0224F39C 03b0a0e3
	add      r0, r0, #0xb00           ; 0224F3A0 0b0c80e2
	ldrsh    r1, [r0, #0xb8]          ; 0224F3A4 f81bd0e1
	ldr      r0, [sp, #0xc]           ; 0224F3A8 0c009de5
	mov      sb, #1                   ; 0224F3AC 0190a0e3
	cmp      r1, r0                   ; 0224F3B0 000051e1
	mov      r5, #0x114               ; 0224F3B4 455fa0e3
	cmnne    r1, #1                   ; 0224F3B8 01007113
	beq      .loc_0224F3C8            ; 0224F3BC 0100000a
	mov      r0, #0                   ; 0224F3C0 0000a0e3
	bl       SoundEffectPlay          ; 0224F3C4 82f3f8eb
.loc_0224F3C8:
	ldr      sl, [pc, #-0x1ec]        ; 0224F3C8 eca11fe5
	bl       PadGetPressed            ; 0224F3CC fbabf8eb
	tst      r0, #0x40                ; 0224F3D0 400010e3
	bne      .loc_0224F400            ; 0224F3D4 0900001a
	bl       PadGetPressed            ; 0224F3D8 f8abf8eb
	tst      r0, #0x20                ; 0224F3DC 200010e3
	bne      .loc_0224F400            ; 0224F3E0 0600001a
	bl       PadGetPressed            ; 0224F3E4 f5abf8eb
	tst      r0, #0x10                ; 0224F3E8 100010e3
	bne      .loc_0224F400            ; 0224F3EC 0300001a
	bl       PadGetPressed            ; 0224F3F0 f2abf8eb
	tst      r0, #0x80                ; 0224F3F4 800010e3
	cmpeq    r4, #0                   ; 0224F3F8 00005403
	beq      .loc_0224F424            ; 0224F3FC 0800000a
.loc_0224F400:
	ldr      r0, [r6]                 ; 0224F400 000096e5
	ldrb     r2, [r0, #0xbba]         ; 0224F404 ba2bd0e5
	add      r0, r0, #0xb00           ; 0224F408 0b0c80e2
	ldrsh    r0, [r0, #0xb8]          ; 0224F40C f80bd0e1
	mla      r1, r2, r5, sl           ; 0224F410 92a521e0
	lsl      r0, r0, #1               ; 0224F414 8000a0e1
	ldrsh    r0, [r0, r1]             ; 0224F418 f10090e1
	bl       SkillGetDescription      ; 0224F41C f7beffeb
	bl       Sub_0223BE18             ; 0224F420 7cb2ffeb
.loc_0224F424:
	cmp      r8, #0                   ; 0224F424 000058e3
	ldr      r8, [pc, #-0x264]        ; 0224F428 64821fe5
	beq      .loc_0224F498            ; 0224F42C 1900000a
	ldr      r1, [r6]                 ; 0224F430 001096e5
	ldrb     r0, [r1, #0xbbc]         ; 0224F434 bc0bd1e5
	cmp      r0, #0                   ; 0224F438 000050e3
	beq      .loc_0224F45C            ; 0224F43C 0600000a
	add      r0, r1, #0xb20           ; 0224F440 b20e81e2
	bl       CanvasClear              ; 0224F444 a1e7f8eb
	ldr      r0, [r6]                 ; 0224F448 000096e5
	add      r0, r0, #0xb20           ; 0224F44C b20e80e2
	bl       GfxResourceFree          ; 0224F450 70e7f8eb
	ldr      r0, [r6]                 ; 0224F454 000096e5
	strb     r7, [r0, #0xbbc]         ; 0224F458 bc7bc0e5
.loc_0224F45C:
	ldr      r1, [r6]                 ; 0224F45C 001096e5
	mov      r3, #0x20                ; 0224F460 2030a0e3
	add      r2, r1, #0xb00           ; 0224F464 0b2c81e2
	ldrsh    r4, [r2, #0xb4]          ; 0224F468 f44bd2e1
	mov      r0, #0                   ; 0224F46C 0000a0e3
	mov      r1, r0                   ; 0224F470 0010a0e1
	add      r4, r4, #1               ; 0224F474 014084e2
	strh     r4, [r2, #0xb4]          ; 0224F478 b44bc2e1
	str      r3, [sp]                 ; 0224F47C 00308de5
	str      r3, [sp, #4]             ; 0224F480 04308de5
	mov      r2, r0                   ; 0224F484 0020a0e1
	mov      r3, r0                   ; 0224F488 0030a0e1
	str      r0, [sp, #8]             ; 0224F48C 08008de5
	bl       GfxDrawClipped           ; 0224F490 17b8f8eb
	bl       Sub_0223BFE0             ; 0224F494 d1b2ffeb
.loc_0224F498:
	ldr      r2, [r6]                 ; 0224F498 002096e5
	mov      r4, #0                   ; 0224F49C 0040a0e3
	ldrb     r0, [r2, #0xbbb]         ; 0224F4A0 bb0bd2e5
	cmp      r0, #0                   ; 0224F4A4 000050e3
	addle    sp, sp, #0x14c           ; 0224F4A8 53df8dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F4AC f08fbdd8
.loc_0224F4B0:
	add      r0, r2, #0xb00           ; 0224F4B0 0b0c82e2
	ldrsh    r0, [r0, #0xb8]          ; 0224F4B4 f80bd0e1
	ldr      sl, [r6]                 ; 0224F4B8 00a096e5
	cmp      r0, r4                   ; 0224F4BC 040050e1
	ldrb     r0, [sl, #0xbba]         ; 0224F4C0 ba0bdae5
	mla      r1, r0, r5, r8           ; 0224F4C4 908521e0
	add      r1, r1, r4, lsl #1       ; 0224F4C8 841081e0
	bne      .loc_0224F500            ; 0224F4CC 0b00001a
	ldrsh    r1, [r1, #0x40]          ; 0224F4D0 f014d1e1
	bl       SkillGetMpCost           ; 0224F4D4 f0bdffeb
	ldrb     r2, [sl, #0xbba]         ; 0224F4D8 ba2bdae5
	mla      r1, r2, r5, r8           ; 0224F4DC 928521e0
	ldrsh    r1, [r1, #0x3c]          ; 0224F4E0 fc13d1e1
	cmp      r0, r1                   ; 0224F4E4 010050e1
	add      r0, sl, #0xb70           ; 0224F4E8 b70e8ae2
	bgt      .loc_0224F4F8            ; 0224F4EC 010000ca
	mov      r1, sb                   ; 0224F4F0 0910a0e1
	b        .loc_0224F52C            ; 0224F4F4 0c0000ea
.loc_0224F4F8:
	mov      r1, fp                   ; 0224F4F8 0b10a0e1
	b        .loc_0224F52C            ; 0224F4FC 0a0000ea
.loc_0224F500:
	ldrsh    r1, [r1, #0x40]          ; 0224F500 f014d1e1
	bl       SkillGetMpCost           ; 0224F504 e4bdffeb
	ldrb     r2, [sl, #0xbba]         ; 0224F508 ba2bdae5
	mla      r1, r2, r5, r8           ; 0224F50C 928521e0
	ldrsh    r1, [r1, #0x3c]          ; 0224F510 fc13d1e1
	cmp      r0, r1                   ; 0224F514 010050e1
	add      r0, sl, #0xb70           ; 0224F518 b70e8ae2
	bgt      .loc_0224F528            ; 0224F51C 010000ca
	mov      r1, r7                   ; 0224F520 0710a0e1
	b        .loc_0224F52C            ; 0224F524 000000ea
.loc_0224F528:
	mov      r1, #2                   ; 0224F528 0210a0e3
.loc_0224F52C:
	add      r0, r0, r4, lsl #2       ; 0224F52C 040180e0
	bl       Sub_020CA930             ; 0224F530 feecf9eb
	ldr      r2, [r6]                 ; 0224F534 002096e5
	add      r0, r4, #1               ; 0224F538 010084e2
	ldrb     r1, [r2, #0xbbb]         ; 0224F53C bb1bd2e5
	lsl      r0, r0, #0x10            ; 0224F540 0008a0e1
	asr      r4, r0, #0x10            ; 0224F544 4048a0e1
	cmp      r1, r0, asr #16          ; 0224F548 400851e1
	bgt      .loc_0224F4B0            ; 0224F54C d7ffffca
	add      sp, sp, #0x14c           ; 0224F550 53df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F554 f08fbde8
.loc_0224F558:
	ldrsh    r1, [r0, #0xb6]          ; 0224F558 f61bd0e1
	mov      r6, #1                   ; 0224F55C 0160a0e3
	add      r1, r1, #0x10            ; 0224F560 101081e2
	strh     r1, [r0, #0xb6]          ; 0224F564 b61bc0e1
	bl       BattleSub_0224E08C       ; 0224F568 c7faffeb
	ldr      r1, [r5]                 ; 0224F56C 001095e5
	add      r0, r1, #0xb00           ; 0224F570 0b0c81e2
	ldrsh    r0, [r0, #0xb6]          ; 0224F574 f60bd0e1
	cmp      r0, #0x100               ; 0224F578 010c50e3
	addne    sp, sp, #0x14c           ; 0224F57C 53df8d12
	popne    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F580 f08fbd18
	add      r2, r1, #0xb70           ; 0224F584 b72e81e2
	mov      r0, r4                   ; 0224F588 0400a0e1
	mov      r1, #0x10                ; 0224F58C 1010a0e3
	bl       Sub_020CA888             ; 0224F590 bcecf9eb
	mov      r7, r4                   ; 0224F594 0470a0e1
.loc_0224F598:
	ldr      r0, [r5]                 ; 0224F598 000095e5
	add      r0, r0, #0xb00           ; 0224F59C 0b0c80e2
	add      r0, r0, r4, lsl #2       ; 0224F5A0 040180e0
	bl       Sub_020CA9D4             ; 0224F5A4 0aedf9eb
	add      r0, r4, #1               ; 0224F5A8 010084e2
	lsl      r0, r0, #0x10            ; 0224F5AC 0008a0e1
	asr      r4, r0, #0x10            ; 0224F5B0 4048a0e1
	cmp      r4, #8                   ; 0224F5B4 080054e3
	blt      .loc_0224F598            ; 0224F5B8 f6ffffba
	ldr      r0, [r5]                 ; 0224F5BC 000095e5
	add      r0, r0, #0xb00           ; 0224F5C0 0b0c80e2
	strh     r7, [r0, #0xb4]          ; 0224F5C4 b47bc0e1
	ldr      r0, [r5]                 ; 0224F5C8 000095e5
	add      r0, r0, #0x100           ; 0224F5CC 010c80e2
	strh     r6, [r0, #0xa8]          ; 0224F5D0 b86ac0e1
.loc_0224F5D4:
	add      sp, sp, #0x14c           ; 0224F5D4 53df8de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0224F5D8 f08fbde8


BattleSub_0224F5DC::
; Leaf function (calls nothing)
; arm at 0x0224F5DC, 0x5C bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, lr}             ; 0224F5DC 30402de9
	sub      sp, sp, #0xc             ; 0224F5E0 0cd04de2
	mov      r5, #0xcb                ; 0224F5E4 cb50a0e3
	mov      r0, r5                   ; 0224F5E8 0500a0e1
	bl       ImageLoad                ; 0224F5EC cde2f8eb
	mov      r4, #0                   ; 0224F5F0 0040a0e3
	str      r4, [sp]                 ; 0224F5F4 00408de5
	str      r4, [sp, #4]             ; 0224F5F8 04408de5
	mov      r2, r5                   ; 0224F5FC 0520a0e1
	mov      r3, r4                   ; 0224F600 0430a0e1
	mov      r0, #1                   ; 0224F604 0100a0e3
	mov      r1, #2                   ; 0224F608 0210a0e3
	str      r4, [sp, #8]             ; 0224F60C 08408de5
	bl       Sub_02087A48             ; 0224F610 0ce1f8eb
	mov      r0, r5                   ; 0224F614 0500a0e1
	bl       Sub_020881FC             ; 0224F618 f7e2f8eb
	ldr      r0, [pc, #0x10]          ; 0224F61C 10009fe5
	ldr      r0, [r0]                 ; 0224F620 000090e5
	add      r0, r0, #0x700           ; 0224F624 070c80e2
	strh     r4, [r0, #0x1e]          ; 0224F628 be41c0e1
	add      sp, sp, #0xc             ; 0224F62C 0cd08de2
	pop      {r4, r5, pc}             ; 0224F630 3080bde8
	.word    0x0225F900          ; 0224F634


BattleSub_0224F638::
; Leaf function (calls nothing)
; arm at 0x0224F638, 0x128 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0224F638 f8472de9
	sub      sp, sp, #0x3c            ; 0224F63C 3cd04de2
	mov      sl, #0xcc                ; 0224F640 cca0a0e3
	mov      sb, #0                   ; 0224F644 0090a0e3
	mov      r8, #0x20                ; 0224F648 2080a0e3
	mov      r7, #8                   ; 0224F64C 0870a0e3
	mov      r1, #0x10                ; 0224F650 1010a0e3
	mov      r0, sl                   ; 0224F654 0a00a0e1
	strh     sb, [sp, #0x10]          ; 0224F658 b091cde1
	strh     sb, [sp, #0x12]          ; 0224F65C b291cde1
	strh     r8, [sp, #0x14]          ; 0224F660 b481cde1
	strh     r7, [sp, #0x16]          ; 0224F664 b671cde1
	strh     sb, [sp, #0xc]           ; 0224F668 bc90cde1
	strh     r1, [sp, #0xe]           ; 0224F66C be10cde1
	bl       ImageLoad                ; 0224F670 ace2f8eb
	mov      r6, #1                   ; 0224F674 0160a0e3
	add      r5, sp, #0x10            ; 0224F678 10508de2
	str      r6, [sp]                 ; 0224F67C 00608de5
	add      r4, sp, #0xc             ; 0224F680 0c408de2
	str      r5, [sp, #4]             ; 0224F684 04508de5
	mov      r0, r6                   ; 0224F688 0600a0e1
	mov      r1, r6                   ; 0224F68C 0610a0e1
	mov      r2, sl                   ; 0224F690 0a20a0e1
	mov      r3, sb                   ; 0224F694 0930a0e1
	str      r4, [sp, #8]             ; 0224F698 08408de5
	bl       Sub_02087A48             ; 0224F69C e9e0f8eb
	mov      r0, sl                   ; 0224F6A0 0a00a0e1
	bl       Sub_020881FC             ; 0224F6A4 d4e2f8eb
	mov      r0, #0x11                ; 0224F6A8 1100a0e3
	strh     r8, [sp, #0x16]          ; 0224F6AC b681cde1
	strh     r0, [sp, #0x14]          ; 0224F6B0 b401cde1
	mov      r0, #0xe                 ; 0224F6B4 0e00a0e3
	mov      r8, #0xca                ; 0224F6B8 ca80a0e3
	strh     r0, [sp, #0xc]           ; 0224F6BC bc00cde1
	mov      r0, r8                   ; 0224F6C0 0800a0e1
	strh     sb, [sp, #0x10]          ; 0224F6C4 b091cde1
	strh     sb, [sp, #0x12]          ; 0224F6C8 b291cde1
	strh     sb, [sp, #0xe]           ; 0224F6CC be90cde1
	bl       ImageLoad                ; 0224F6D0 94e2f8eb
	mov      r0, #2                   ; 0224F6D4 0200a0e3
	stm      sp, {r0, r5}             ; 0224F6D8 21008de8
	mov      r0, r6                   ; 0224F6DC 0600a0e1
	mov      r1, sb                   ; 0224F6E0 0910a0e1
	mov      r2, r8                   ; 0224F6E4 0820a0e1
	mov      r3, sb                   ; 0224F6E8 0930a0e1
	str      r4, [sp, #8]             ; 0224F6EC 08408de5
	bl       Sub_02087A48             ; 0224F6F0 d4e0f8eb
	mov      r0, r8                   ; 0224F6F4 0800a0e1
	bl       Sub_020881FC             ; 0224F6F8 bfe2f8eb
	mov      r0, #0x61                ; 0224F6FC 6100a0e3
	str      r0, [sp, #0x18]          ; 0224F700 18008de5
	mov      r0, #0x80                ; 0224F704 8000a0e3
	str      r0, [sp, #0x20]          ; 0224F708 20008de5
	mov      r0, #0x64                ; 0224F70C 6400a0e3
	strb     r0, [sp, #0x30]          ; 0224F710 3000cde5
	str      r7, [sp, #0x1c]          ; 0224F714 1c708de5
	strb     sb, [sp, #0x31]          ; 0224F718 3190cde5
	ldr      r4, [pc, #0x34]          ; 0224F71C 34409fe5
	str      sb, [sp]                 ; 0224F720 00908de5
	add      r0, sp, #0x18            ; 0224F724 18008de2
	str      r0, [sp, #4]             ; 0224F728 04008de5
	ldr      r0, [r4]                 ; 0224F72C 000094e5
	ldr      r1, [pc, #0x24]          ; 0224F730 24109fe5
	add      r0, r0, #0x720           ; 0224F734 720e80e2
	mov      r2, r6                   ; 0224F738 0620a0e1
	mov      r3, #5                   ; 0224F73C 0530a0e3
	bl       Sub_020CA7D4             ; 0224F740 23ecf9eb
	ldr      r0, [r4]                 ; 0224F744 000094e5
	add      r0, r0, #0x700           ; 0224F748 070c80e2
	strh     r6, [r0, #0x1e]          ; 0224F74C be61c0e1
	add      sp, sp, #0x3c            ; 0224F750 3cd08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0224F754 f887bde8
	.word    0x0225F900          ; 0224F758
	.word    0x000006D5          ; 0224F75C

