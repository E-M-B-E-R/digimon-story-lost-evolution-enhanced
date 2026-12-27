; cache_mpu/cache_mpu_02106DC4.s  0x02106DC4-0x021093BC  (cache_mpu)
; CP15 cache, protection unit and TCM control. Categories are heuristic.

	.text


Sub_02106DC4::
; General logic (not yet identified)
; arm at 0x02106DC4, 0x18 bytes
; calls: Sub_02106CDC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02106DC4 08402de9
	bl       Sub_02106CDC             ; 02106DC8 c3ffffeb
	cmp      r0, #0                   ; 02106DCC 000050e3
	ldrne    r0, [r0, #0x40]          ; 02106DD0 40009015
	mvneq    r0, #0                   ; 02106DD4 0000e003
	pop      {r3, pc}                 ; 02106DD8 0880bde8


Sub_02106DDC::
; General logic (not yet identified)
; arm at 0x02106DDC, 0x24 bytes
; calls: Sub_02106CDC
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02106DDC 08402de9
	bl       Sub_02106CDC             ; 02106DE0 bdffffeb
	cmp      r0, #0                   ; 02106DE4 000050e3
	moveq    r0, #0                   ; 02106DE8 0000a003
	ldrhne   r1, [r0, #0x20]          ; 02106DEC b012d011
	orrne    r1, r1, #1               ; 02106DF0 01108113
	strhne   r1, [r0, #0x20]          ; 02106DF4 b012c011
	movne    r0, #1                   ; 02106DF8 0100a013
	pop      {r3, pc}                 ; 02106DFC 0880bde8


Sub_02106E00::
; Leaf function (calls nothing)
; arm at 0x02106E00, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02106E00 10009fe5
	ldr      r0, [r0]                 ; 02106E04 000090e5
	cmp      r0, #0                   ; 02106E08 000050e3
	moveq    r0, #1                   ; 02106E0C 0100a003
	movne    r0, #0                   ; 02106E10 0000a013
	bx       lr                       ; 02106E14 1eff2fe1
	.word    0x0223BB68          ; 02106E18


Sub_02106E1C::
; Uses multiply instructions
; Contains a loop
; arm at 0x02106E1C, 0xF6C bytes
; calls: TaskGetCurrent, PadGetPressed, Sub_020815E0, Sub_02081558, ScreenEffectIsIdle, Thunk_0207B370, Sub_020E01E0, SoundEffectPlay ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02106E1C f04f2de9
	sub      sp, sp, #0x64            ; 02106E20 64d04de2
	mov      r6, #0                   ; 02106E24 0060a0e3
	mvn      sl, #0                   ; 02106E28 00a0e0e3
	mov      sb, #0x3c                ; 02106E2C 3c90a0e3
	mov      r5, #4                   ; 02106E30 0450a0e3
	mov      fp, #1                   ; 02106E34 01b0a0e3
	bl       TaskGetCurrent           ; 02106E38 c0c8fdeb
	mov      r7, r0                   ; 02106E3C 0070a0e1
	mov      r8, r6                   ; 02106E40 0680a0e1
	bl       PadGetPressed            ; 02106E44 5dcdfdeb
	tst      r0, #0x2000              ; 02106E48 020a10e3
	beq      .loc_02106E60            ; 02106E4C 0300000a
	mov      r0, r8                   ; 02106E50 0800a0e1
	bl       Sub_020815E0             ; 02106E54 e1e9fdeb
	mov      r0, r8                   ; 02106E58 0800a0e1
	bl       Sub_02081558             ; 02106E5C bde9fdeb
.loc_02106E60:
	ldr      r0, [r7, #0x3c]          ; 02106E60 3c0097e5
	ldr      r4, [pc, #0xed0]         ; 02106E64 d04e9fe5
	cmp      r0, r4                   ; 02106E68 040050e1
	bgt      .loc_02106F14            ; 02106E6C 280000ca
	cmp      r0, r4                   ; 02106E70 040050e1
	mov      sl, #2                   ; 02106E74 02a0a0e3
	bge      .loc_02107774            ; 02106E78 3d0200aa
	ldr      sl, [pc, #0xebc]         ; 02106E7C bcae9fe5
	cmp      r0, sl                   ; 02106E80 0a0050e1
	bgt      .loc_02106EC0            ; 02106E84 0d0000ca
	bge      .loc_021075A0            ; 02106E88 c40100aa
	cmp      r0, #0xa                 ; 02106E8C 0a0050e3
	bgt      .loc_02106EA4            ; 02106E90 030000ca
	bge      .loc_02107018            ; 02106E94 5f0000aa
	cmp      r0, #0                   ; 02106E98 000050e3
	beq      .loc_02106FBC            ; 02106E9C 4600000a
	b        .loc_02107D2C            ; 02106EA0 a10300ea
.loc_02106EA4:
	cmp      r0, #0x3e8               ; 02106EA4 fa0f50e3
	bgt      .loc_02106EB4            ; 02106EA8 010000ca
	beq      .loc_02107034            ; 02106EAC 6000000a
	b        .loc_02107D2C            ; 02106EB0 9d0300ea
.loc_02106EB4:
	cmp      r0, #0x7d0               ; 02106EB4 7d0e50e3
	beq      .loc_02107484            ; 02106EB8 7101000a
	b        .loc_02107D2C            ; 02106EBC 9a0300ea
.loc_02106EC0:
	sub      r1, r4, #0x3e8           ; 02106EC0 fa1f44e2
	cmp      r0, r1                   ; 02106EC4 010050e1
	bgt      .loc_02106EF4            ; 02106EC8 090000ca
	bge      .loc_02107620            ; 02106ECC d30100aa
	add      r1, sl, #0x64            ; 02106ED0 64108ae2
	cmp      r0, r1                   ; 02106ED4 010050e1
	bgt      .loc_02106EE4            ; 02106ED8 010000ca
	beq      .loc_021075C4            ; 02106EDC b801000a
	b        .loc_02107D2C            ; 02106EE0 910300ea
.loc_02106EE4:
	add      r1, sl, #0x384           ; 02106EE4 e11f8ae2
	cmp      r0, r1                   ; 02106EE8 010050e1
	beq      .loc_021075F8            ; 02106EEC c101000a
	b        .loc_02107D2C            ; 02106EF0 8d0300ea
.loc_02106EF4:
	add      r1, sl, #0x398           ; 02106EF4 e61f8ae2
	cmp      r0, r1                   ; 02106EF8 010050e1
	bgt      .loc_02106F08            ; 02106EFC 010000ca
	beq      .loc_021076AC            ; 02106F00 e901000a
	b        .loc_02107D2C            ; 02106F04 880300ea
.loc_02106F08:
	cmp      r0, #0xfa0               ; 02106F08 fa0e50e3
	beq      .loc_021076F8            ; 02106F0C f901000a
	b        .loc_02107D2C            ; 02106F10 850300ea
.loc_02106F14:
	ldr      r8, [pc, #0xe28]         ; 02106F14 288e9fe5
	cmp      r0, r8                   ; 02106F18 080050e1
	bgt      .loc_02106F68            ; 02106F1C 110000ca
	bge      .loc_02107978            ; 02106F20 940200aa
	add      r1, r4, #0x14            ; 02106F24 141084e2
	cmp      r0, r1                   ; 02106F28 010050e1
	bgt      .loc_02106F44            ; 02106F2C 040000ca
	bge      .loc_02107820            ; 02106F30 3a0200aa
	sub      r1, r8, #0x3e8           ; 02106F34 fa1f48e2
	cmp      r0, r1                   ; 02106F38 010050e1
	beq      .loc_021077D8            ; 02106F3C 2502000a
	b        .loc_02107D2C            ; 02106F40 790300ea
.loc_02106F44:
	sub      r1, r8, #0x14            ; 02106F44 141048e2
	cmp      r0, r1                   ; 02106F48 010050e1
	bgt      .loc_02106F58            ; 02106F4C 010000ca
	beq      .loc_0210789C            ; 02106F50 5102000a
	b        .loc_02107D2C            ; 02106F54 740300ea
.loc_02106F58:
	sub      r1, r8, #0xa             ; 02106F58 0a1048e2
	cmp      r0, r1                   ; 02106F5C 010050e1
	beq      .loc_02107920            ; 02106F60 6e02000a
	b        .loc_02107D2C            ; 02106F64 700300ea
.loc_02106F68:
	ldr      r2, [pc, #0xdd8]         ; 02106F68 d82d9fe5
	cmp      r0, r2                   ; 02106F6C 020050e1
	bgt      .loc_02106F9C            ; 02106F70 090000ca
	bge      .loc_02107C5C            ; 02106F74 380300aa
	sub      r1, r2, #0xc8            ; 02106F78 c81042e2
	cmp      r0, r1                   ; 02106F7C 010050e1
	bgt      .loc_02106F8C            ; 02106F80 010000ca
	beq      .loc_021079A4            ; 02106F84 8602000a
	b        .loc_02107D2C            ; 02106F88 670300ea
.loc_02106F8C:
	sub      r1, r2, #0x64            ; 02106F8C 641042e2
	cmp      r0, r1                   ; 02106F90 010050e1
	beq      .loc_02107C28            ; 02106F94 2303000a
	b        .loc_02107D2C            ; 02106F98 630300ea
.loc_02106F9C:
	cmp      r0, #0x1f40              ; 02106F9C 7d0d50e3
	bgt      .loc_02106FAC            ; 02106FA0 010000ca
	beq      .loc_02107CF4            ; 02106FA4 5203000a
	b        .loc_02107D2C            ; 02106FA8 5f0300ea
.loc_02106FAC:
	ldr      r1, [pc, #0xd98]         ; 02106FAC 981d9fe5
	cmp      r0, r1                   ; 02106FB0 010050e1
	beq      .loc_02107D10            ; 02106FB4 5503000a
	b        .loc_02107D2C            ; 02106FB8 5b0300ea
.loc_02106FBC:
	mov      r4, #3                   ; 02106FBC 0340a0e3
	mov      r0, r4                   ; 02106FC0 0400a0e1
	bl       ScreenEffectIsIdle       ; 02106FC4 55cafdeb
	cmp      r0, #0                   ; 02106FC8 000050e3
	beq      .loc_02107D2C            ; 02106FCC 5603000a
	bl       Thunk_0207B370           ; 02106FD0 e6d0fdeb
	cmp      r0, #0                   ; 02106FD4 000050e3
	beq      .loc_02107D2C            ; 02106FD8 5303000a
	ldr      r0, [r7, #0x38]          ; 02106FDC 380097e5
	mov      r1, r6                   ; 02106FE0 0610a0e1
	mov      r2, #1                   ; 02106FE4 0120a0e3
	bl       Sub_020E01E0             ; 02106FE8 7c64ffeb
	ldr      r0, [r7, #0x38]          ; 02106FEC 380097e5
	mov      r1, r4                   ; 02106FF0 0410a0e1
	mov      r2, r6                   ; 02106FF4 0620a0e1
	bl       Sub_020E01E0             ; 02106FF8 7864ffeb
	ldrh     r1, [r7, #0x64]          ; 02106FFC b416d7e1
	mov      r0, #9                   ; 02107000 0900a0e3
	orr      r1, r1, #2               ; 02107004 021081e3
	strh     r1, [r7, #0x64]          ; 02107008 b416c7e1
	bl       SoundEffectPlay          ; 0210700C 7014feeb
	mov      r0, #0xa                 ; 02107010 0a00a0e3
	b        .loc_02107894            ; 02107014 1e0200ea
.loc_02107018:
	ldr      r0, [r7, #0x38]          ; 02107018 380097e5
	mov      r1, #1                   ; 0210701C 0110a0e3
	mov      r2, #4                   ; 02107020 0420a0e3
	bl       Sub_020E0014             ; 02107024 fa63ffeb
	cmp      r0, #0                   ; 02107028 000050e3
	moveq    r0, #0x3e8               ; 0210702C fa0fa003
	b        .loc_021075F0            ; 02107030 6e0100ea
.loc_02107034:
	bl       Thunk_0207B3A0           ; 02107034 d9d0fdeb
	cmp      r0, #0                   ; 02107038 000050e3
	beq      .loc_02107138            ; 0210703C 3d00000a
	ldrh     r0, [r7, #0x20]          ; 02107040 b002d7e1
	tst      r0, #0x20                ; 02107044 200010e3
	bne      .loc_02107138            ; 02107048 3a00001a
	bl       TouchGetX                ; 0210704C d7d0fdeb
	mov      r4, r0                   ; 02107050 0040a0e1
	bl       TouchGetY                ; 02107054 d9d0fdeb
	mov      r3, r0                   ; 02107058 0030a0e1
	ldr      r0, [r7, #0x38]          ; 0210705C 380097e5
	mov      r2, r4                   ; 02107060 0420a0e1
	mvn      r1, #0                   ; 02107064 0010e0e3
	bl       CacheMpu_020E00F0        ; 02107068 2064ffeb
	cmp      r0, #2                   ; 0210706C 020050e3
	cmpne    r0, #1                   ; 02107070 01005013
	beq      .loc_02107D2C            ; 02107074 2c03000a
	ldr      r0, [r7, #0x4c]          ; 02107078 4c0097e5
	ldr      sb, [r7, #0x50]          ; 0210707C 509097e5
	ldr      r4, [r0, #8]             ; 02107080 084090e5
	ldr      r5, [r0, #0xc]           ; 02107084 0c5090e5
	ldr      sl, [r7, #0x54]          ; 02107088 54a097e5
	bl       TouchGetX                ; 0210708C c7d0fdeb
	sub      r0, r0, #0x80            ; 02107090 800040e2
	add      r4, r4, r0, lsl #12      ; 02107094 004684e0
	bl       TouchGetY                ; 02107098 c8d0fdeb
	sub      r0, r0, #0x60            ; 0210709C 600040e2
	add      r2, r7, #0x54            ; 021070A0 542087e2
	add      r1, r5, r0, lsl #12      ; 021070A4 001685e0
	str      r2, [sp]                 ; 021070A8 00208de5
	mov      r0, r4                   ; 021070AC 0400a0e1
	mov      r2, r6                   ; 021070B0 0620a0e1
	add      r3, r7, #0x50            ; 021070B4 503087e2
	bl       Sub_0210B1AC             ; 021070B8 3b1000eb
	cmp      r0, #0                   ; 021070BC 000050e3
	streq    r6, [r7, #0x50]          ; 021070C0 50608705
	streq    r6, [r7, #0x54]          ; 021070C4 54608705
	ldr      r0, [r7, #0x50]          ; 021070C8 500097e5
	cmp      sb, r0                   ; 021070CC 000059e1
	ldreq    r0, [r7, #0x54]          ; 021070D0 54009705
	cmpeq    sl, r0                   ; 021070D4 00005a01
	bne      .loc_021070E8            ; 021070D8 0200001a
	ldrh     r0, [r7, #0x20]          ; 021070DC b002d7e1
	tst      r0, #4                   ; 021070E0 040010e3
	beq      .loc_021070FC            ; 021070E4 0400000a
.loc_021070E8:
	mov      r4, #0xfe                ; 021070E8 fe40a0e3
	mov      r0, r4                   ; 021070EC 0400a0e1
	bl       SoundEffectStop          ; 021070F0 7914feeb
	mov      r0, r4                   ; 021070F4 0400a0e1
	bl       SoundEffectPlay          ; 021070F8 3514feeb
.loc_021070FC:
	ldr      r1, [r7, #0x50]          ; 021070FC 501097e5
	ldr      r0, [r7, #0x54]          ; 02107100 540097e5
	lsl      r1, r1, #0x18            ; 02107104 011ca0e1
	lsl      r2, r0, #0x18            ; 02107108 002ca0e1
	ldr      r0, [r7, #0x4c]          ; 0210710C 4c0097e5
	asr      r1, r1, #0x18            ; 02107110 411ca0e1
	asr      r2, r2, #0x18            ; 02107114 422ca0e1
	bl       Sub_0210B438             ; 02107118 c61000eb
	mov      r0, r7                   ; 0210711C 0700a0e1
	bl       Sub_02107EC8             ; 02107120 680300eb
	ldrh     r1, [r7, #0x20]          ; 02107124 b012d7e1
	ldr      r0, [pc, #0xc20]         ; 02107128 200c9fe5
	and      r0, r1, r0               ; 0210712C 000001e0
	strh     r0, [r7, #0x20]          ; 02107130 b002c7e1
	b        .loc_0210745C            ; 02107134 c80000ea
.loc_02107138:
	bl       Thunk_0207B370           ; 02107138 8cd0fdeb
	cmp      r0, #0                   ; 0210713C 000050e3
	beq      .loc_02107220            ; 02107140 3600000a
	ldrh     r0, [r7, #0x20]          ; 02107144 b002d7e1
	tst      r0, #0x20                ; 02107148 200010e3
	bne      .loc_02107220            ; 0210714C 3300001a
	bl       TouchGetX                ; 02107150 96d0fdeb
	mov      r5, r0                   ; 02107154 0050a0e1
	bl       TouchGetY                ; 02107158 98d0fdeb
	mov      r4, r0                   ; 0210715C 0040a0e1
	str      r5, [sp]                 ; 02107160 00508de5
	str      r4, [sp, #4]             ; 02107164 04408de5
	ldrsb    r1, [r7, #0x70]          ; 02107168 d017d7e1
	ldr      r0, [r7, #0x68]          ; 0210716C 680097e5
	ldrsb    r2, [r7, #0x71]          ; 02107170 d127d7e1
	ldrsb    r3, [r7, #0x72]          ; 02107174 d237d7e1
	bl       Sub_02108670             ; 02107178 3c0500eb
	cmp      r0, #0                   ; 0210717C 000050e3
	beq      .loc_021071A4            ; 02107180 0700000a
	mov      r1, #0                   ; 02107184 0010a0e3
	ldr      r0, [r7, #0x38]          ; 02107188 380097e5
	mov      r2, r1                   ; 0210718C 0120a0e1
	bl       Sub_020E01E0             ; 02107190 1264ffeb
	ldrh     r1, [r7, #0x64]          ; 02107194 b416d7e1
	mov      r0, #0x7d0               ; 02107198 7d0ea0e3
	orr      r1, r1, #4               ; 0210719C 041081e3
	b        .loc_02107618            ; 021071A0 1c0100ea
.loc_021071A4:
	ldr      r0, [r7, #0x38]          ; 021071A4 380097e5
	mov      r2, r5                   ; 021071A8 0520a0e1
	mov      r3, r4                   ; 021071AC 0430a0e1
	mvn      r1, #0                   ; 021071B0 0010e0e3
	bl       CacheMpu_020E00F0        ; 021071B4 cd63ffeb
	cmp      r0, #0                   ; 021071B8 000050e3
	moveq    r8, #1                   ; 021071BC 0180a003
	beq      .loc_0210745C            ; 021071C0 a500000a
	cmp      r0, #1                   ; 021071C4 010050e3
	bne      .loc_02107204            ; 021071C8 0d00001a
	ldr      r0, [r7, #0x60]          ; 021071CC 600097e5
	cmp      r0, #0                   ; 021071D0 000050e3
	ldrheq   r0, [r7, #0x64]          ; 021071D4 b406d701
	orreq    r0, r0, #1               ; 021071D8 01008003
	strheq   r0, [r7, #0x64]          ; 021071DC b406c701
	ldr      r0, [r7, #0x60]          ; 021071E0 600097e5
	cmp      r0, #1                   ; 021071E4 010050e3
	ldrheq   r0, [r7, #0x64]          ; 021071E8 b406d701
	orreq    r0, r0, #2               ; 021071EC 02008003
	strheq   r0, [r7, #0x64]          ; 021071F0 b406c701
	ldrh     r0, [r7, #0x20]          ; 021071F4 b002d7e1
	orr      r0, r0, #0x20            ; 021071F8 200080e3
	strh     r0, [r7, #0x20]          ; 021071FC b002c7e1
	b        .loc_02107D2C            ; 02107200 c90200ea
.loc_02107204:
	cmp      r0, #2                   ; 02107204 020050e3
	ldrheq   r0, [r7, #0x20]          ; 02107208 b002d701
	orreq    r0, r0, #0x20            ; 0210720C 20008003
	strheq   r0, [r7, #0x20]          ; 02107210 b002c701
	strne    r5, [r7, #0x58]          ; 02107214 58508715
	strne    r4, [r7, #0x5c]          ; 02107218 5c408715
	b        .loc_0210745C            ; 0210721C 8e0000ea
.loc_02107220:
	bl       Thunk_0207B380           ; 02107220 56d0fdeb
	cmp      r0, #0                   ; 02107224 000050e3
	ldrhne   r1, [r7, #0x20]          ; 02107228 b012d711
	ldrne    r0, [pc, #0xb20]         ; 0210722C 200b9f15
	andne    r0, r1, r0               ; 02107230 00000110
	strhne   r0, [r7, #0x20]          ; 02107234 b002c711
	bne      .loc_0210745C            ; 02107238 8700001a
	bl       TouchGetFlag             ; 0210723C 47d0fdeb
	cmp      r0, #0                   ; 02107240 000050e3
	beq      .loc_02107304            ; 02107244 2e00000a
	ldrh     r0, [r7, #0x20]          ; 02107248 b002d7e1
	tst      r0, #0x20                ; 0210724C 200010e3
	bne      .loc_02107304            ; 02107250 2b00001a
	bl       TouchGetX                ; 02107254 55d0fdeb
	ldr      r1, [r7, #0x58]          ; 02107258 581097e5
	sub      r4, r1, r0               ; 0210725C 004041e0
	bl       TouchGetY                ; 02107260 56d0fdeb
	ldr      r1, [r7, #0x5c]          ; 02107264 5c1097e5
	mov      r5, r4                   ; 02107268 0450a0e1
	cmp      r4, #0                   ; 0210726C 000054e3
	sub      r3, r1, r0               ; 02107270 003041e0
	ldr      r0, [r7, #0x4c]          ; 02107274 4c0097e5
	rsblt    r5, r4, #0               ; 02107278 005064b2
	cmp      r5, #2                   ; 0210727C 020055e3
	movle    r4, #0                   ; 02107280 0040a0d3
	mov      r5, r3                   ; 02107284 0350a0e1
	cmp      r3, #0                   ; 02107288 000053e3
	rsblt    r5, r3, #0               ; 0210728C 005063b2
	cmp      r5, #2                   ; 02107290 020055e3
	movle    r3, #0                   ; 02107294 0030a0d3
	ldr      r1, [r0, #8]             ; 02107298 081090e5
	ldr      r2, [r0, #0xc]           ; 0210729C 0c2090e5
	cmp      r4, #0                   ; 021072A0 000054e3
	bne      .loc_021072B0            ; 021072A4 0100001a
	cmp      r3, #0                   ; 021072A8 000053e3
	beq      .loc_0210745C            ; 021072AC 6a00000a
.loc_021072B0:
	add      r1, r4, r1, asr #12      ; 021072B0 411684e0
	cmp      r1, #0x200               ; 021072B4 020c51e3
	movgt    r1, #0x200               ; 021072B8 021ca0c3
	bgt      .loc_021072C8            ; 021072BC 010000ca
	cmp      r1, #0                   ; 021072C0 000051e3
	movlt    r1, #0                   ; 021072C4 0010a0b3
.loc_021072C8:
	add      r2, r3, r2, asr #12      ; 021072C8 422683e0
	cmp      r2, #0x200               ; 021072CC 020c52e3
	movgt    r2, #0x200               ; 021072D0 022ca0c3
	bgt      .loc_021072E0            ; 021072D4 010000ca
	cmp      r2, #0                   ; 021072D8 000052e3
	movlt    r2, #0                   ; 021072DC 0020a0b3
.loc_021072E0:
	bl       Sub_0210B4A0             ; 021072E0 6e1000eb
	ldrh     r0, [r7, #0x20]          ; 021072E4 b002d7e1
	orr      r0, r0, #4               ; 021072E8 040080e3
	strh     r0, [r7, #0x20]          ; 021072EC b002c7e1
	bl       TouchGetX                ; 021072F0 2ed0fdeb
	str      r0, [r7, #0x58]          ; 021072F4 580087e5
	bl       TouchGetY                ; 021072F8 30d0fdeb
	str      r0, [r7, #0x5c]          ; 021072FC 5c0087e5
	b        .loc_0210745C            ; 02107300 550000ea
.loc_02107304:
	bl       PadGetPressed            ; 02107304 2dccfdeb
	tst      r0, #2                   ; 02107308 020010e3
	movne    r8, #1                   ; 0210730C 0180a013
	bne      .loc_0210745C            ; 02107310 5100001a
	bl       PadGetRepeat             ; 02107314 35ccfdeb
	tst      r0, #0xf0                ; 02107318 f00010e3
	beq      .loc_0210745C            ; 0210731C 4e00000a
	ldrh     r0, [r7, #0x20]          ; 02107320 b002d7e1
	tst      r0, #4                   ; 02107324 040010e3
	beq      .loc_02107380            ; 02107328 1400000a
	ldr      r1, [r7, #0x4c]          ; 0210732C 4c1097e5
	add      r0, r7, #0x54            ; 02107330 540087e2
	str      r0, [sp]                 ; 02107334 00008de5
	ldr      r0, [r1, #8]             ; 02107338 080091e5
	ldr      r1, [r1, #0xc]           ; 0210733C 0c1091e5
	mov      r2, r6                   ; 02107340 0620a0e1
	add      r3, r7, #0x50            ; 02107344 503087e2
	bl       Sub_0210B1AC             ; 02107348 970f00eb
	cmp      r0, #0                   ; 0210734C 000050e3
	mov      r4, #0xfe                ; 02107350 fe40a0e3
	streq    r6, [r7, #0x50]          ; 02107354 50608705
	mov      r0, r4                   ; 02107358 0400a0e1
	streq    r6, [r7, #0x54]          ; 0210735C 54608705
	bl       SoundEffectStop          ; 02107360 dd13feeb
	mov      r0, r4                   ; 02107364 0400a0e1
	bl       SoundEffectPlay          ; 02107368 9913feeb
	ldrh     r1, [r7, #0x20]          ; 0210736C b012d7e1
	ldr      r0, [pc, #0x9d8]         ; 02107370 d8099fe5
	and      r0, r1, r0               ; 02107374 000001e0
	strh     r0, [r7, #0x20]          ; 02107378 b002c7e1
	b        .loc_02107434            ; 0210737C 2c0000ea
.loc_02107380:
	ldr      r4, [r7, #0x50]          ; 02107380 504097e5
	ldr      sb, [r7, #0x54]          ; 02107384 549097e5
	bl       PadGetRepeat             ; 02107388 18ccfdeb
	tst      r0, #0x40                ; 0210738C 400010e3
	ldrne    r0, [r7, #0x54]          ; 02107390 54009715
	subne    r0, r0, #1               ; 02107394 01004012
	strne    r0, [r7, #0x54]          ; 02107398 54008715
	bl       PadGetRepeat             ; 0210739C 13ccfdeb
	tst      r0, #0x80                ; 021073A0 800010e3
	ldrne    r0, [r7, #0x54]          ; 021073A4 54009715
	addne    r0, r0, #1               ; 021073A8 01008012
	strne    r0, [r7, #0x54]          ; 021073AC 54008715
	bl       PadGetRepeat             ; 021073B0 0eccfdeb
	tst      r0, #0x20                ; 021073B4 200010e3
	ldrne    r0, [r7, #0x50]          ; 021073B8 50009715
	subne    r0, r0, #1               ; 021073BC 01004012
	strne    r0, [r7, #0x50]          ; 021073C0 50008715
	bl       PadGetRepeat             ; 021073C4 09ccfdeb
	tst      r0, #0x10                ; 021073C8 100010e3
	ldrne    r0, [r7, #0x50]          ; 021073CC 50009715
	addne    r0, r0, #1               ; 021073D0 01008012
	strne    r0, [r7, #0x50]          ; 021073D4 50008715
	ldr      r0, [r7, #0x50]          ; 021073D8 500097e5
	cmp      r0, #4                   ; 021073DC 040050e3
	strgt    r5, [r7, #0x50]          ; 021073E0 505087c5
	bgt      .loc_021073F0            ; 021073E4 010000ca
	cmp      r0, #0                   ; 021073E8 000050e3
	strlt    r6, [r7, #0x50]          ; 021073EC 506087b5
.loc_021073F0:
	ldr      r0, [r7, #0x54]          ; 021073F0 540097e5
	cmp      r0, #5                   ; 021073F4 050050e3
	movgt    r0, #5                   ; 021073F8 0500a0c3
	strgt    r0, [r7, #0x54]          ; 021073FC 540087c5
	bgt      .loc_0210740C            ; 02107400 010000ca
	cmp      r0, #0                   ; 02107404 000050e3
	strlt    r6, [r7, #0x54]          ; 02107408 546087b5
.loc_0210740C:
	ldr      r0, [r7, #0x50]          ; 0210740C 500097e5
	cmp      r4, r0                   ; 02107410 000054e1
	ldreq    r0, [r7, #0x54]          ; 02107414 54009705
	cmpeq    sb, r0                   ; 02107418 00005901
	beq      .loc_02107434            ; 0210741C 0400000a
	mov      r4, #0xfe                ; 02107420 fe40a0e3
	mov      r0, r4                   ; 02107424 0400a0e1
	bl       SoundEffectStop          ; 02107428 ab13feeb
	mov      r0, r4                   ; 0210742C 0400a0e1
	bl       SoundEffectPlay          ; 02107430 6713feeb
.loc_02107434:
	ldr      r1, [r7, #0x50]          ; 02107434 501097e5
	ldr      r0, [r7, #0x54]          ; 02107438 540097e5
	lsl      r1, r1, #0x18            ; 0210743C 011ca0e1
	lsl      r2, r0, #0x18            ; 02107440 002ca0e1
	ldr      r0, [r7, #0x4c]          ; 02107444 4c0097e5
	asr      r1, r1, #0x18            ; 02107448 411ca0e1
	asr      r2, r2, #0x18            ; 0210744C 422ca0e1
	bl       Sub_0210B438             ; 02107450 f80f00eb
	mov      r0, r7                   ; 02107454 0700a0e1
	bl       Sub_02107EC8             ; 02107458 9a0200eb
.loc_0210745C:
	cmp      r8, #0                   ; 0210745C 000058e3
	beq      .loc_02107478            ; 02107460 0400000a
	mov      r0, #2                   ; 02107464 0200a0e3
	str      fp, [r7, #0x44]          ; 02107468 44b087e5
	bl       SoundEffectPlay          ; 0210746C 5813feeb
	ldr      r0, [pc, #0x8d4]         ; 02107470 d4089fe5
	b        .loc_02107894            ; 02107474 060100ea
.loc_02107478:
	ldr      r0, [r7, #0x4c]          ; 02107478 4c0097e5
	bl       Format_0210B2D0          ; 0210747C 930f00eb
	b        .loc_02107D2C            ; 02107480 290200ea
.loc_02107484:
	bl       TouchGetX                ; 02107484 c9cffdeb
	str      r0, [r7, #0x74]          ; 02107488 740087e5
	bl       TouchGetY                ; 0210748C cbcffdeb
	str      r0, [r7, #0x78]          ; 02107490 780087e5
	bl       Thunk_0207B380           ; 02107494 b9cffdeb
	cmp      r0, #0                   ; 02107498 000050e3
	beq      .loc_02107D2C            ; 0210749C 2202000a
	; ptr 0x021454CC
	ldr      r0, [pc, #0x8b0]         ; 021074A0 b0089fe5
	mov      r6, #0                   ; 021074A4 0060a0e3
	ldr      r4, [r0, #4]             ; 021074A8 044090e5
	ldr      r5, [r0]                 ; 021074AC 005090e5
	add      r2, sp, #0x18            ; 021074B0 18208de2
	str      r5, [sp, #0xc]           ; 021074B4 0c508de5
	add      r3, sp, #0x14            ; 021074B8 14308de2
	mov      r0, r6                   ; 021074BC 0600a0e1
	mov      r1, #4                   ; 021074C0 0410a0e3
	str      r4, [sp, #0x10]          ; 021074C4 10408de5
	add      r5, sp, #0xc             ; 021074C8 0c508de2
	bl       Sub_0207FB88             ; 021074CC ade1fdeb
	add      r0, sp, #0x10            ; 021074D0 10008de2
	str      r0, [sp]                 ; 021074D4 00008de5
	ldr      r3, [r7, #0x74]          ; 021074D8 743097e5
	ldr      r2, [sp, #0x18]          ; 021074DC 18209de5
	ldr      r1, [r7, #0x78]          ; 021074E0 781097e5
	ldr      r0, [sp, #0x14]          ; 021074E4 14009de5
	add      r8, r3, r2               ; 021074E8 028083e0
	add      r1, r1, r0               ; 021074EC 001081e0
	mov      r4, #0x18                ; 021074F0 1840a0e3
	mov      r2, r4                   ; 021074F4 0420a0e1
	mov      r3, r5                   ; 021074F8 0530a0e1
	lsl      r0, r8, #0xc             ; 021074FC 0806a0e1
	lsl      r1, r1, #0xc             ; 02107500 0116a0e1
	bl       Sub_0210B1AC             ; 02107504 280f00eb
	ldr      r1, [sp, #0xc]           ; 02107508 0c109de5
	sub      r0, r4, #0x19            ; 0210750C 190044e2
	cmp      r1, r0                   ; 02107510 000051e1
	ldrne    r0, [sp, #0x10]          ; 02107514 10009d15
	subne    r2, r4, #0x19            ; 02107518 19204412
	cmpne    r0, r2                   ; 0210751C 02005011
	beq      .loc_02107558            ; 02107520 0c00000a
	ldr      r2, [r7, #0x48]          ; 02107524 482097e5
	mla      r3, r0, sb, r2           ; 02107528 902923e0
	mov      r2, #0xc                 ; 0210752C 0c20a0e3
	mla      r2, r1, r2, r3           ; 02107530 913222e0
	ldrh     r2, [r2, #0xc]           ; 02107534 bc20d2e1
	tst      r2, #1                   ; 02107538 010012e3
	beq      .loc_02107558            ; 0210753C 0500000a
	ldrsb    r2, [r7, #0x34]          ; 02107540 d423d7e1
	cmp      r2, r1                   ; 02107544 010052e1
	ldrsbeq  r1, [r7, #0x35]          ; 02107548 d513d701
	cmpeq    r1, r0                   ; 0210754C 00005101
	moveq    r6, #2                   ; 02107550 0260a003
	movne    r6, #1                   ; 02107554 0160a013
.loc_02107558:
	cmp      r6, #1                   ; 02107558 010056e3
	bhi      .loc_02107570            ; 0210755C 0300008a
.loc_02107560:
	ldrh     r1, [r7, #0x64]          ; 02107560 b416d7e1
	ldr      r0, [pc, #0x7d4]         ; 02107564 d4079fe5
	orr      r1, r1, #8               ; 02107568 081081e3
	b        .loc_02107618            ; 0210756C 290000ea
.loc_02107570:
	cmp      r6, #2                   ; 02107570 020056e3
	bne      .loc_0210759C            ; 02107574 0800001a
	ldrh     r0, [r7, #0x64]          ; 02107578 b406d7e1
	orr      r0, r0, #0x10            ; 0210757C 100080e3
	strh     r0, [r7, #0x64]          ; 02107580 b406c7e1
	ldrsb    r1, [r7, #0x34]          ; 02107584 d413d7e1
	ldrsb    r2, [r7, #0x35]          ; 02107588 d523d7e1
	ldr      r0, [r7, #0x4c]          ; 0210758C 4c0097e5
	bl       Sub_0210B438             ; 02107590 a80f00eb
	ldr      r0, [pc, #0x7c0]         ; 02107594 c0079fe5
	b        .loc_02107894            ; 02107598 bd0000ea
.loc_0210759C:
	b        .loc_02107560            ; 0210759C efffffea
.loc_021075A0:
	ldrh     r0, [r7, #0x20]          ; 021075A0 b002d7e1
	tst      r0, #0x10                ; 021075A4 100010e3
	beq      .loc_02107D2C            ; 021075A8 df01000a
	ldr      r0, [r7, #0x38]          ; 021075AC 380097e5
	mov      r1, #0                   ; 021075B0 0010a0e3
	mov      r2, #1                   ; 021075B4 0120a0e3
	bl       Sub_020E01E0             ; 021075B8 0863ffeb
	mov      r0, #0x3e8               ; 021075BC fa0fa0e3
	b        .loc_02107894            ; 021075C0 b30000ea
.loc_021075C4:
	ldr      r0, [r7, #0x4c]          ; 021075C4 4c0097e5
	bl       Format_0210B2D0          ; 021075C8 400f00eb
	ldr      r0, [r7, #0x4c]          ; 021075CC 4c0097e5
	bl       Sub_0210B4B8             ; 021075D0 b80f00eb
	cmp      r0, #1                   ; 021075D4 010050e3
	beq      .loc_02107D2C            ; 021075D8 d301000a
	ldrh     r0, [r7, #0x20]          ; 021075DC b002d7e1
	tst      r0, #0x10                ; 021075E0 100010e3
	moveq    r0, #0x1e                ; 021075E4 1e00a003
	streq    r0, [r7, #0x7c]          ; 021075E8 7c008705
	addeq    r0, sl, #0x384           ; 021075EC e10f8a02
.loc_021075F0:
	streq    r0, [r7, #0x3c]          ; 021075F0 3c008705
	b        .loc_02107D2C            ; 021075F4 cc0100ea
.loc_021075F8:
	ldr      r0, [r7, #0x7c]          ; 021075F8 7c0097e5
	sub      r0, r0, #1               ; 021075FC 010040e2
	str      r0, [r7, #0x7c]          ; 02107600 7c0087e5
	cmp      r0, #0                   ; 02107604 000050e3
	bgt      .loc_02107D2C            ; 02107608 c70100ca
	ldrh     r1, [r7, #0x64]          ; 0210760C b416d7e1
	sub      r0, r4, #0x3e8           ; 02107610 fa0f44e2
	orr      r1, r1, #0x20            ; 02107614 201081e3
.loc_02107618:
	strh     r1, [r7, #0x64]          ; 02107618 b416c7e1
	b        .loc_02107894            ; 0210761C 9c0000ea
.loc_02107620:
	ldrh     r0, [r7, #0x20]          ; 02107620 b002d7e1
	tst      r0, #0x10                ; 02107624 100010e3
	bne      .loc_02107D2C            ; 02107628 bf01001a
	ldrh     r1, [r7, #0x64]          ; 0210762C b416d7e1
	mov      r0, #0xc                 ; 02107630 0c00a0e3
	orr      r1, r1, #0x40            ; 02107634 401081e3
	strh     r1, [r7, #0x64]          ; 02107638 b416c7e1
	ldr      r1, [r7, #0x48]          ; 0210763C 481097e5
	ldrsb    r2, [r7, #0x35]          ; 02107640 d523d7e1
	add      r3, r1, #0xc             ; 02107644 0c3081e2
	ldr      r1, [r7, #0x28]          ; 02107648 281097e5
	mla      r3, r2, sb, r3           ; 0210764C 923923e0
	ldrsb    r2, [r7, #0x34]          ; 02107650 d423d7e1
	lsl      r1, r1, #0x10            ; 02107654 0118a0e1
	mla      r3, r2, r0, r3           ; 02107658 923023e0
	ldrh     r0, [r3, #8]             ; 0210765C b800d3e1
	lsl      r2, r0, #0x12            ; 02107660 0029a0e1
	lsr      r2, r2, #0x12            ; 02107664 2229a0e1
	cmp      r2, r1, lsr #16          ; 02107668 210852e1
	orreq    r0, r0, #0x8000          ; 0210766C 02098003
	strheq   r0, [r3, #8]             ; 02107670 b800c301
	beq      .loc_02107690            ; 02107674 0500000a
	ldrh     r0, [r3, #0xa]           ; 02107678 ba00d3e1
	lsl      r2, r0, #0x12            ; 0210767C 0029a0e1
	lsr      r2, r2, #0x12            ; 02107680 2229a0e1
	cmp      r2, r1, lsr #16          ; 02107684 210852e1
	orreq    r0, r0, #0x8000          ; 02107688 02098003
	strheq   r0, [r3, #0xa]           ; 0210768C ba00c301
.loc_02107690:
	ldrsb    r1, [r7, #0x34]          ; 02107690 d413d7e1
	ldrsb    r2, [r7, #0x35]          ; 02107694 d523d7e1
	ldr      r0, [r7, #0x4c]          ; 02107698 4c0097e5
	bl       Sub_0210B4E4             ; 0210769C 900f00eb
	mov      r1, #0x1e                ; 021076A0 1e10a0e3
	ldr      r0, [pc, #0x6b4]         ; 021076A4 b4069fe5
	b        .loc_0210799C            ; 021076A8 bb0000ea
.loc_021076AC:
	ldr      r0, [r7, #0x7c]          ; 021076AC 7c0097e5
	sub      r0, r0, #1               ; 021076B0 010040e2
	str      r0, [r7, #0x7c]          ; 021076B4 7c0087e5
	cmp      r0, #0                   ; 021076B8 000050e3
	bgt      .loc_02107D2C            ; 021076BC 9a0100ca
	ldr      r0, [r7, #0x48]          ; 021076C0 480097e5
	mov      r1, #1                   ; 021076C4 0110a0e3
	bl       Sub_0210A7F0             ; 021076C8 480c00eb
	cmp      r0, #0                   ; 021076CC 000050e3
	ldreq    r0, [pc, #0x68c]         ; 021076D0 8c069f05
	streq    r6, [r7, #0x7c]          ; 021076D4 7c608705
	streq    r0, [r7, #0x3c]          ; 021076D8 3c008705
	beq      .loc_02107D2C            ; 021076DC 9201000a
	str      r6, [r7, #0x90]          ; 021076E0 906087e5
	str      r6, [r7, #0x8c]          ; 021076E4 8c6087e5
	sub      r0, r6, #1               ; 021076E8 010046e2
	str      r0, [r7, #0x98]          ; 021076EC 980087e5
	mov      r0, #0xfa0               ; 021076F0 fa0ea0e3
	b        .loc_02107894            ; 021076F4 660000ea
.loc_021076F8:
	ldr      r0, [r7, #0x4c]          ; 021076F8 4c0097e5
	mov      r1, #7                   ; 021076FC 0710a0e3
	bl       Sub_0210B54C             ; 02107700 910f00eb
	mov      sb, #0x10                ; 02107704 1090a0e3
	mov      r0, r6                   ; 02107708 0600a0e1
	mov      r1, sb                   ; 0210770C 0910a0e1
	bl       Sub_0207F010             ; 02107710 3edefdeb
	mov      r8, r0                   ; 02107714 0080a0e1
	mov      r5, #0x70                ; 02107718 7050a0e3
	mov      r0, r6                   ; 0210771C 0600a0e1
	mov      r1, r5                   ; 02107720 0510a0e1
	mov      r2, sb                   ; 02107724 0920a0e1
	mov      r3, r8                   ; 02107728 0830a0e1
	bl       Sub_0207EFDC             ; 0210772C 2adefdeb
	mov      r3, r8                   ; 02107730 0830a0e1
	mov      r0, fp                   ; 02107734 0b00a0e1
	mov      r1, r5                   ; 02107738 0510a0e1
	mov      r2, sb                   ; 0210773C 0920a0e1
	bl       Sub_0207EFDC             ; 02107740 25defdeb
	mov      r0, r6                   ; 02107744 0600a0e1
	mov      r1, r5                   ; 02107748 0510a0e1
	mov      r2, sb                   ; 0210774C 0920a0e1
	bl       Sub_0207F03C             ; 02107750 39defdeb
	mov      r0, fp                   ; 02107754 0b00a0e1
	mov      r1, r5                   ; 02107758 0510a0e1
	mov      r2, sb                   ; 0210775C 0920a0e1
	bl       Sub_0207F03C             ; 02107760 35defdeb
	ldr      r0, [r7, #0x4c]          ; 02107764 4c0097e5
	bl       Format_0210B2D0          ; 02107768 d80e00eb
	str      r4, [r7, #0x3c]          ; 0210776C 3c4087e5
	b        .loc_02107D2C            ; 02107770 6d0100ea
.loc_02107774:
	ldr      sb, [pc, #0x5ec]         ; 02107774 ec959fe5
	ldr      fp, [pc, #0x5ec]         ; 02107778 ecb59fe5
	str      sb, [sp]                 ; 0210777C 00908de5
	mov      r8, #0x1000              ; 02107780 018aa0e3
	mov      r6, #0x70                ; 02107784 7060a0e3
	mov      r4, #0x10                ; 02107788 1040a0e3
	stmib    sp, {r8, sl}             ; 0210778C 00058de9
	mov      r0, r5                   ; 02107790 0500a0e1
	mov      r1, r6                   ; 02107794 0610a0e1
	mov      r2, r4                   ; 02107798 0420a0e1
	mov      r3, fp                   ; 0210779C 0b30a0e1
	bl       PaletteFlashStart        ; 021077A0 c60dfeeb
	str      r0, [r7, #0x8c]          ; 021077A4 8c0087e5
	str      sb, [sp]                 ; 021077A8 00908de5
	stmib    sp, {r8, sl}             ; 021077AC 00058de9
	mov      r1, r6                   ; 021077B0 0610a0e1
	mov      r2, r4                   ; 021077B4 0420a0e1
	mov      r3, fp                   ; 021077B8 0b30a0e1
	mov      r0, #6                   ; 021077BC 0600a0e3
	bl       PaletteFlashStart        ; 021077C0 be0dfeeb
	str      r0, [r7, #0x90]          ; 021077C4 900087e5
	mov      r0, #0xed                ; 021077C8 ed00a0e3
	bl       SoundEffectPlay          ; 021077CC 8012feeb
	add      r0, r5, #0xfb0           ; 021077D0 fb0e85e2
	b        .loc_02107894            ; 021077D4 2e0000ea
.loc_021077D8:
	ldr      r0, [r7, #0x8c]          ; 021077D8 8c0097e5
	bl       PaletteAnimIsRunning     ; 021077DC da0dfeeb
	cmp      r0, #1                   ; 021077E0 010050e3
	beq      .loc_02107D2C            ; 021077E4 5001000a
	ldr      r0, [r7, #0x90]          ; 021077E8 900097e5
	bl       PaletteAnimIsRunning     ; 021077EC d60dfeeb
	cmp      r0, #1                   ; 021077F0 010050e3
	beq      .loc_02107D2C            ; 021077F4 4c01000a
	str      r6, [r7, #0x8c]          ; 021077F8 8c6087e5
	mov      r4, #0xee                ; 021077FC ee40a0e3
	str      r6, [r7, #0x90]          ; 02107800 906087e5
	mov      r0, #0xf                 ; 02107804 0f00a0e3
	str      r0, [r7, #0x94]          ; 02107808 940087e5
	mov      r0, r4                   ; 0210780C 0400a0e1
	str      r5, [r7, #0x7c]          ; 02107810 7c5087e5
	bl       SoundEffectPlay          ; 02107814 6e12feeb
	add      r0, r4, #0xed0           ; 02107818 ed0e84e2
	b        .loc_02107894            ; 0210781C 1c0000ea
.loc_02107820:
	ldr      r0, [r7, #0x7c]          ; 02107820 7c0097e5
	sub      r0, r0, #1               ; 02107824 010040e2
	str      r0, [r7, #0x7c]          ; 02107828 7c0087e5
	cmp      r0, #0                   ; 0210782C 000050e3
	bgt      .loc_02107D2C            ; 02107830 3d0100ca
	ldr      r1, [r7, #0x94]          ; 02107834 941097e5
	mov      r0, r6                   ; 02107838 0600a0e1
	bl       Sub_0207F010             ; 0210783C f3ddfdeb
	mov      r4, r0                   ; 02107840 0040a0e1
	ldr      r1, [r7, #0x94]          ; 02107844 941097e5
	ldrh     r3, [r4]                 ; 02107848 b030d4e1
	mov      r0, r6                   ; 0210784C 0600a0e1
	mov      r2, fp                   ; 02107850 0b20a0e1
	add      r1, r1, #0x70            ; 02107854 701081e2
	bl       Sub_0207EF80             ; 02107858 c8ddfdeb
	ldr      r0, [r7, #0x94]          ; 0210785C 940097e5
	ldrh     r3, [r4]                 ; 02107860 b030d4e1
	add      r1, r0, #0x70            ; 02107864 701080e2
	mov      r0, fp                   ; 02107868 0b00a0e1
	mov      r2, fp                   ; 0210786C 0b20a0e1
	bl       Sub_0207EF80             ; 02107870 c2ddfdeb
	ldr      r0, [r7, #0x94]          ; 02107874 940097e5
	subs     r0, r0, #1               ; 02107878 010050e2
	str      r0, [r7, #0x94]          ; 0210787C 940087e5
	strpl    r5, [r7, #0x7c]          ; 02107880 7c508755
	bpl      .loc_02107D2C            ; 02107884 2801005a
	mov      r0, #0xee                ; 02107888 ee00a0e3
	bl       SoundEffectStop          ; 0210788C 9212feeb
	sub      r0, r8, #0x14            ; 02107890 140048e2
.loc_02107894:
	str      r0, [r7, #0x3c]          ; 02107894 3c0087e5
	b        .loc_02107D2C            ; 02107898 230100ea
.loc_0210789C:
	ldr      r1, [r7, #0x48]          ; 0210789C 481097e5
	ldrsb    r0, [r7, #0x35]          ; 021078A0 d503d7e1
	add      r1, r1, #0xc             ; 021078A4 0c1081e2
	ldrsb    r2, [r7, #0x34]          ; 021078A8 d423d7e1
	mla      r3, r0, sb, r1           ; 021078AC 901923e0
	mov      r1, #0xc                 ; 021078B0 0c10a0e3
	mla      r1, r2, r1, r3           ; 021078B4 923121e0
	mov      r0, #0                   ; 021078B8 0000a0e3
	mov      r4, r0                   ; 021078BC 0040a0e1
	mov      r5, r0                   ; 021078C0 0050a0e1
	add      r3, r1, #8               ; 021078C4 083081e2
.loc_021078C8:
	lsl      r2, r5, #1               ; 021078C8 8520a0e1
	ldrh     r1, [r3, r2]             ; 021078CC b21093e1
	add      r5, r5, #1               ; 021078D0 015085e2
	lsl      r1, r1, #0x11            ; 021078D4 8118a0e1
	lsr      r1, r1, #0x1f            ; 021078D8 a11fa0e1
	cmp      r1, #1                   ; 021078DC 010051e3
	ldrh     r1, [r3, r2]             ; 021078E0 b21093e1
	addeq    r0, r0, #1               ; 021078E4 01008002
	lsl      r1, r1, #0x10            ; 021078E8 0118a0e1
	lsr      r1, r1, #0x1f            ; 021078EC a11fa0e1
	cmp      r1, #1                   ; 021078F0 010051e3
	addeq    r4, r4, #1               ; 021078F4 01408402
	cmp      r5, #2                   ; 021078F8 020055e3
	blt      .loc_021078C8            ; 021078FC f1ffffba
	cmp      r4, r0                   ; 02107900 000054e1
	movlt    r1, #0x1e                ; 02107904 1e10a0b3
	ldrlt    r0, [pc, #0x460]         ; 02107908 60049fb5
	strlt    r1, [r7, #0x7c]          ; 0210790C 7c1087b5
	strlt    r0, [r7, #0x3c]          ; 02107910 3c0087b5
	ldrge    r0, [pc, #0x458]         ; 02107914 58049fa5
	strge    r0, [r7, #0x3c]          ; 02107918 3c0087a5
	b        .loc_02107D2C            ; 0210791C 020100ea
.loc_02107920:
	ldr      r4, [pc, #0x450]         ; 02107920 50449fe5
	mov      r1, #0                   ; 02107924 0010a0e3
	mov      r3, #0x80                ; 02107928 8030a0e3
	mov      r2, #0x60                ; 0210792C 6020a0e3
	str      r3, [sp, #0x44]          ; 02107930 44308de5
	str      r2, [sp, #0x48]          ; 02107934 48208de5
	add      r0, sp, #0x40            ; 02107938 40008de2
	str      r4, [sp, #0x40]          ; 0210793C 40408de5
	strb     r1, [sp, #0x58]          ; 02107940 5810cde5
	strb     r1, [sp, #0x59]          ; 02107944 5910cde5
	str      r1, [sp, #0x50]          ; 02107948 50108de5
	strh     fp, [sp, #0x54]          ; 0210794C b4b5cde1
	str      r0, [sp]                 ; 02107950 00008de5
	mov      r3, r1                   ; 02107954 0130a0e1
	mov      r0, #0x3c                ; 02107958 3c00a0e3
	mov      r2, #3                   ; 0210795C 0320a0e3
	bl       ObjCreate                ; 02107960 11f4fdeb
	str      r0, [r7, #0x98]          ; 02107964 980087e5
	mov      r0, #0xec                ; 02107968 ec00a0e3
	bl       SoundEffectPlay          ; 0210796C 1812feeb
	str      r8, [r7, #0x3c]          ; 02107970 3c8087e5
	b        .loc_02107D2C            ; 02107974 ec0000ea
.loc_02107978:
	ldr      r0, [r7, #0x98]          ; 02107978 980097e5
	bl       ObjGetFlags              ; 0210797C d5f5fdeb
	tst      r0, #0x40                ; 02107980 400010e3
	beq      .loc_02107D2C            ; 02107984 e800000a
	ldr      r0, [r7, #0x98]          ; 02107988 980097e5
	bl       ObjDestroy               ; 0210798C 04f5fdeb
	ldr      r0, [pc, #0x3d8]         ; 02107990 d8039fe5
	str      sl, [r7, #0x98]          ; 02107994 98a087e5
	mov      r1, #0x1e                ; 02107998 1e10a0e3
.loc_0210799C:
	str      r1, [r7, #0x7c]          ; 0210799C 7c1087e5
	b        .loc_02107894            ; 021079A0 bbffffea
.loc_021079A4:
	ldr      r0, [r7, #0x7c]          ; 021079A4 7c0097e5
	subs     r0, r0, #1               ; 021079A8 010050e2
	str      r0, [r7, #0x7c]          ; 021079AC 7c0087e5
	bpl      .loc_02107D2C            ; 021079B0 dd00005a
	ldr      r1, [r7, #0x48]          ; 021079B4 481097e5
	ldrsb    r0, [r7, #0x35]          ; 021079B8 d503d7e1
	add      r1, r1, #0xc             ; 021079BC 0c1081e2
	ldrsb    r2, [r7, #0x34]          ; 021079C0 d423d7e1
	mla      r4, r0, sb, r1           ; 021079C4 901924e0
	ldr      r0, [pc, #0x3ac]         ; 021079C8 ac039fe5
	mov      r3, #0xc                 ; 021079CC 0c30a0e3
	mla      sb, r2, r3, r4           ; 021079D0 924329e0
	ldr      r0, [r0]                 ; 021079D4 000090e5
	mov      r1, #0x80                ; 021079D8 8010a0e3
	mov      r2, #4                   ; 021079DC 0420a0e3
	sub      r4, r3, #0xd             ; 021079E0 0d4043e2
	bl       HeapAlloc                ; 021079E4 3883fceb
	movs     r8, r0                   ; 021079E8 0080b0e1
	beq      .loc_021079F4            ; 021079EC 0000000a
	bl       AllocCountInc            ; 021079F0 c8c9fdeb
.loc_021079F4:
	mov      r2, #0                   ; 021079F4 0020a0e3
	str      r8, [r7, #0x9c]          ; 021079F8 9c8087e5
	str      r2, [r7, #0xa0]          ; 021079FC a02087e5
	sub      r0, r2, #1               ; 02107A00 010042e2
	str      r0, [r7, #0xa4]          ; 02107A04 a40087e5
	str      r0, [r7, #0xa8]          ; 02107A08 a80087e5
	ldr      sl, [sb, #4]             ; 02107A0C 04a099e5
	ldrsb    r0, [sl, #2]             ; 02107A10 d200dae1
	cmp      r0, #0                   ; 02107A14 000050e3
	bne      .loc_02107A68            ; 02107A18 1200001a
	mov      r3, r2                   ; 02107A1C 0230a0e1
	mov      r8, r2                   ; 02107A20 0280a0e1
	add      r1, sb, #8               ; 02107A24 081089e2
.loc_02107A28:
	lsl      r0, r8, #1               ; 02107A28 8800a0e1
	ldrh     sb, [r1, r0]             ; 02107A2C b09091e1
	ldrh     r0, [r1, r0]             ; 02107A30 b00091e1
	add      r8, r8, #1               ; 02107A34 018088e2
	lsl      sb, sb, #0x11            ; 02107A38 8998a0e1
	lsl      r0, r0, #0x10            ; 02107A3C 0008a0e1
	lsr      sb, sb, #0x1f            ; 02107A40 a99fa0e1
	cmp      sb, #1                   ; 02107A44 010059e3
	lsr      r0, r0, #0x1f            ; 02107A48 a00fa0e1
	addeq    r2, r2, #1               ; 02107A4C 01208202
	cmp      r0, #1                   ; 02107A50 010050e3
	addeq    r3, r3, #1               ; 02107A54 01308302
	cmp      r8, #2                   ; 02107A58 020058e3
	blt      .loc_02107A28            ; 02107A5C f1ffffba
	cmp      r2, r3                   ; 02107A60 030052e1
	ldrsheq  r4, [sl, #4]             ; 02107A64 f440da01
.loc_02107A68:
	mov      r0, #0x1f                ; 02107A68 1f00a0e3
	bl       MusicSetVolume           ; 02107A6C 7112feeb
	cmp      r4, #0                   ; 02107A70 000054e3
	blt      .loc_02107B54            ; 02107A74 360000ba
	mov      r0, r4                   ; 02107A78 0400a0e1
	bl       SpeciesGetInfo           ; 02107A7C 5593feeb
	mov      r1, #8                   ; 02107A80 0810a0e3
	str      r1, [sp]                 ; 02107A84 00108de5
	str      r1, [sp, #4]             ; 02107A88 04108de5
	mov      r4, r0                   ; 02107A8C 0040a0e1
	mov      r0, r6                   ; 02107A90 0600a0e1
	mov      r1, r6                   ; 02107A94 0610a0e1
	mov      r2, fp                   ; 02107A98 0b20a0e1
	mov      r3, r6                   ; 02107A9C 0630a0e1
	str      r5, [sp, #8]             ; 02107AA0 08508de5
	bl       Sub_021108E8             ; 02107AA4 8f2300eb
	mov      r1, fp                   ; 02107AA8 0b10a0e1
	str      r0, [r7, #0xa0]          ; 02107AAC a00087e5
	bl       Thunk_02110CC8           ; 02107AB0 842400eb
	ldr      r0, [r4, #4]             ; 02107AB4 040094e5
	ldrsh    r0, [r0, #0xe]           ; 02107AB8 fe00d0e1
	bl       MsgGetStringBank7        ; 02107ABC 6cfaffeb
	mov      r1, r0                   ; 02107AC0 0010a0e1
	mov      r0, r6                   ; 02107AC4 0600a0e1
	bl       MsgNameSlotSet           ; 02107AC8 9b75feeb
	ldr      r0, [r7, #0x1c]          ; 02107ACC 1c0097e5
	mov      r1, #0x4c                ; 02107AD0 4c10a0e3
	bl       MsgGetString             ; 02107AD4 6477feeb
	ldr      r1, [r7, #0x9c]          ; 02107AD8 9c1097e5
	mov      r2, #0x3c                ; 02107ADC 3c20a0e3
	bl       MsgExpandEscapes         ; 02107AE0 9673feeb
	cmp      r4, #0                   ; 02107AE4 000054e3
	ldrne    r0, [r4, #4]             ; 02107AE8 04009415
	cmpne    r0, #0                   ; 02107AEC 00005013
	beq      .loc_02107B04            ; 02107AF0 0300000a
	ldrsh    r0, [r0]                 ; 02107AF4 f000d0e1
	cmp      r0, #0                   ; 02107AF8 000050e3
	ldrge    r0, [pc, #0x27c]         ; 02107AFC 7c029fa5
	strge    r0, [sp, #0x1c]          ; 02107B00 1c008da5
.loc_02107B04:
	mov      r1, #0                   ; 02107B04 0010a0e3
	mov      r3, #0x80                ; 02107B08 8030a0e3
	mov      r2, #0x88                ; 02107B0C 8820a0e3
	str      r3, [sp, #0x20]          ; 02107B10 20308de5
	str      r2, [sp, #0x24]          ; 02107B14 24208de5
	add      r0, sp, #0x1c            ; 02107B18 1c008de2
	str      r1, [sp, #0x2c]          ; 02107B1C 2c108de5
	strb     r1, [sp, #0x34]          ; 02107B20 3410cde5
	strb     r1, [sp, #0x35]          ; 02107B24 3510cde5
	str      r0, [sp]                 ; 02107B28 00008de5
	ldr      r0, [r4, #4]             ; 02107B2C 040094e5
	mov      r3, r1                   ; 02107B30 0130a0e1
	ldrsh    r0, [r0]                 ; 02107B34 f000d0e1
	mov      r2, #5                   ; 02107B38 0520a0e3
	bl       ObjCreate                ; 02107B3C 9af3fdeb
	str      r0, [r7, #0xa4]          ; 02107B40 a40087e5
	mov      r0, #0xff                ; 02107B44 ff00a0e3
	mov      r5, #0xe8                ; 02107B48 e850a0e3
	mov      r6, #0x78                ; 02107B4C 7860a0e3
	b        .loc_02107BCC            ; 02107B50 1d0000ea
.loc_02107B54:
	ldr      r0, [r7, #0x28]          ; 02107B54 280097e5
	bl       ItemGetRecord            ; 02107B58 6193feeb
	mov      r1, #8                   ; 02107B5C 0810a0e3
	str      r1, [sp]                 ; 02107B60 00108de5
	str      r1, [sp, #4]             ; 02107B64 04108de5
	mov      r4, #3                   ; 02107B68 0340a0e3
	mov      r5, r0                   ; 02107B6C 0050a0e1
	mov      r0, r6                   ; 02107B70 0600a0e1
	mov      r1, r6                   ; 02107B74 0610a0e1
	mov      r2, fp                   ; 02107B78 0b20a0e1
	mov      r3, r6                   ; 02107B7C 0630a0e1
	str      r4, [sp, #8]             ; 02107B80 08408de5
	bl       Sub_021108E8             ; 02107B84 572300eb
	mov      r1, fp                   ; 02107B88 0b10a0e1
	str      r0, [r7, #0xa0]          ; 02107B8C a00087e5
	bl       Thunk_02110CC8           ; 02107B90 4c2400eb
	ldrsh    r0, [r5, #4]             ; 02107B94 f400d5e1
	bl       MsgGetStringBank7        ; 02107B98 35faffeb
	mov      r1, r0                   ; 02107B9C 0010a0e1
	mov      r0, r6                   ; 02107BA0 0600a0e1
	bl       MsgNameSlotSet           ; 02107BA4 6475feeb
	ldr      r0, [r7, #0x1c]          ; 02107BA8 1c0097e5
	mov      r1, #0x4e                ; 02107BAC 4e10a0e3
	bl       MsgGetString             ; 02107BB0 2d77feeb
	ldr      r1, [r7, #0x9c]          ; 02107BB4 9c1097e5
	mov      r2, #0x3c                ; 02107BB8 3c20a0e3
	bl       MsgExpandEscapes         ; 02107BBC 5f73feeb
	mov      r5, #0xe8                ; 02107BC0 e850a0e3
	mov      r6, #0x58                ; 02107BC4 5860a0e3
	mov      r0, #0x7f                ; 02107BC8 7f00a0e3
.loc_02107BCC:
	bl       SoundEffectPlay          ; 02107BCC 8011feeb
	ldr      r0, [r7, #0xa0]          ; 02107BD0 a00097e5
	ldr      r1, [r7, #0x9c]          ; 02107BD4 9c1097e5
	bl       Sub_02110BBC             ; 02107BD8 f72300eb
	mov      r1, #0                   ; 02107BDC 0010a0e3
	ldr      r0, [pc, #0x198]         ; 02107BE0 98019fe5
	add      r4, sp, #0x1c            ; 02107BE4 1c408de2
	str      r0, [sp, #0x1c]          ; 02107BE8 1c008de5
	mov      r2, #2                   ; 02107BEC 0220a0e3
	mov      r3, r1                   ; 02107BF0 0130a0e1
	str      r1, [sp, #0x2c]          ; 02107BF4 2c108de5
	str      r5, [sp, #0x20]          ; 02107BF8 20508de5
	str      r6, [sp, #0x24]          ; 02107BFC 24608de5
	strb     r1, [sp, #0x34]          ; 02107C00 3410cde5
	strb     r1, [sp, #0x35]          ; 02107C04 3510cde5
	mov      r0, #0x10                ; 02107C08 1000a0e3
	str      r4, [sp]                 ; 02107C0C 00408de5
	bl       ObjCreate                ; 02107C10 65f3fdeb
	mov      r1, #2                   ; 02107C14 0210a0e3
	str      r0, [r7, #0xa8]          ; 02107C18 a80087e5
	bl       ObjFlagsSet              ; 02107C1C 18f5fdeb
	ldr      r0, [pc, #0x15c]         ; 02107C20 5c019fe5
	b        .loc_02107894            ; 02107C24 1affffea
.loc_02107C28:
	mov      r0, sl                   ; 02107C28 0a00a0e1
	bl       SoundEffectIsPlaying     ; 02107C2C e311feeb
	cmp      r0, #0                   ; 02107C30 000050e3
	bne      .loc_02107D2C            ; 02107C34 3c00001a
	mov      r0, #0x7f                ; 02107C38 7f00a0e3
	bl       MusicSetVolume           ; 02107C3C fd11feeb
	ldr      r0, [r7, #0xa8]          ; 02107C40 a80097e5
	cmp      r0, sl                   ; 02107C44 0a0050e1
	beq      .loc_02107C54            ; 02107C48 0100000a
	mov      r1, #2                   ; 02107C4C 0210a0e3
	bl       ObjFlagsClear            ; 02107C50 15f5fdeb
.loc_02107C54:
	ldr      r0, [pc, #0xec]          ; 02107C54 ec009fe5
	b        .loc_02107894            ; 02107C58 0dffffea
.loc_02107C5C:
	bl       PadGetPressed            ; 02107C5C d7c9fdeb
	tst      r0, #1                   ; 02107C60 010010e3
	bne      .loc_02107C80            ; 02107C64 0500001a
	bl       Thunk_0207B370           ; 02107C68 c0cdfdeb
	cmp      r0, #0                   ; 02107C6C 000050e3
	bne      .loc_02107C80            ; 02107C70 0200001a
	bl       PadGetPressed            ; 02107C74 d1c9fdeb
	tst      r0, #2                   ; 02107C78 020010e3
	beq      .loc_02107D2C            ; 02107C7C 2a00000a
.loc_02107C80:
	ldr      r0, [r7, #0xa8]          ; 02107C80 a80097e5
	cmp      r0, sl                   ; 02107C84 0a0050e1
	beq      .loc_02107C94            ; 02107C88 0100000a
	bl       ObjDestroy               ; 02107C8C 44f4fdeb
	str      sl, [r7, #0xa8]          ; 02107C90 a8a087e5
.loc_02107C94:
	ldr      r0, [r7, #0xa4]          ; 02107C94 a40097e5
	cmp      r0, sl                   ; 02107C98 0a0050e1
	beq      .loc_02107CA8            ; 02107C9C 0100000a
	bl       ObjDestroy               ; 02107CA0 3ff4fdeb
	str      sl, [r7, #0xa4]          ; 02107CA4 a4a087e5
.loc_02107CA8:
	ldr      r4, [r7, #0x9c]          ; 02107CA8 9c4097e5
	cmp      r4, #0                   ; 02107CAC 000054e3
	beq      .loc_02107CD0            ; 02107CB0 0600000a
	beq      .loc_02107CBC            ; 02107CB4 0000000a
	bl       AllocCountDec            ; 02107CB8 1cc9fdeb
.loc_02107CBC:
	ldr      r0, [pc, #0xb8]          ; 02107CBC b8009fe5
	mov      r1, r4                   ; 02107CC0 0410a0e1
	ldr      r0, [r0]                 ; 02107CC4 000090e5
	bl       HeapFree                 ; 02107CC8 8b82fceb
	str      r6, [r7, #0x9c]          ; 02107CCC 9c6087e5
.loc_02107CD0:
	ldr      r0, [r7, #0xa0]          ; 02107CD0 a00097e5
	cmp      r0, #0                   ; 02107CD4 000050e3
	beq      .loc_02107CE4            ; 02107CD8 0100000a
	bl       Sub_02110AF4             ; 02107CDC 842300eb
	str      r6, [r7, #0xa0]          ; 02107CE0 a06087e5
.loc_02107CE4:
	mov      r0, #1                   ; 02107CE4 0100a0e3
	bl       SoundEffectPlay          ; 02107CE8 3911feeb
	mov      r0, #0x1f40              ; 02107CEC 7d0da0e3
	b        .loc_02107894            ; 02107CF0 e7feffea
.loc_02107CF4:
	ldr      r0, [r7, #0x28]          ; 02107CF4 280097e5
	bl       InventoryItemMarkNew     ; 02107CF8 2096feeb
	mov      r0, #2                   ; 02107CFC 0200a0e3
	ldr      r1, [pc, #0x44]          ; 02107D00 44109fe5
	str      r0, [r7, #0x44]          ; 02107D04 440087e5
	str      r1, [r7, #0x3c]          ; 02107D08 3c1087e5
	b        .loc_02107D2C            ; 02107D0C 060000ea
.loc_02107D10:
	ldr      r0, [r7, #0x44]          ; 02107D10 440097e5
	str      r0, [r7, #0x40]          ; 02107D14 400087e5
	ldrh     r0, [r7, #0x20]          ; 02107D18 b002d7e1
	tst      r0, #1                   ; 02107D1C 010010e3
	beq      .loc_02107D2C            ; 02107D20 0100000a
	mov      r0, r7                   ; 02107D24 0700a0e1
	bl       TaskDelete               ; 02107D28 fac4fdeb
.loc_02107D2C:
	mov      r0, r7                   ; 02107D2C 0700a0e1
	bl       Sub_021082C0             ; 02107D30 620100eb
	add      sp, sp, #0x64            ; 02107D34 64d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02107D38 f08fbde8
	.word    0x00000FAA          ; 02107D3C
	.word    0x00000834          ; 02107D40
	.word    0x0000139C          ; 02107D44
	.word    0x00001C20          ; 02107D48
	.word    0x00002328          ; 02107D4C
	.word    0x0000FFFB          ; 02107D50
	.word    0x0000FFDF          ; 02107D54
	.word    0x021454CC          ; 02107D58
	.word    0x00000898          ; 02107D5C
	.word    0x00000BCC          ; 02107D60
	.word    0x00001388          ; 02107D64
	.word    0x0000294A          ; 02107D68
	.word    0x00007FFF          ; 02107D6C
	.word    0x00001B58          ; 02107D70
	.word    0x00001392          ; 02107D74
	.word    0x0002006D          ; 02107D78
	.word    0x02173614          ; 02107D7C
	.word    0x00020065          ; 02107D80
	.word    0x00001BBC          ; 02107D84


Sub_02107D88::
; General logic (not yet identified)
; arm at 0x02107D88, 0x20 bytes
; calls: TaskGetCurrent, Sub_02107E98
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02107D88 08402de9
	bl       TaskGetCurrent           ; 02107D8C ebc4fdeb
	bl       Sub_02107E98             ; 02107D90 400000eb
	ldr      r0, [pc, #8]             ; 02107D94 08009fe5
	mov      r1, #0                   ; 02107D98 0010a0e3
	str      r1, [r0]                 ; 02107D9C 001080e5
	pop      {r3, pc}                 ; 02107DA0 0880bde8
	.word    0x0223BB68          ; 02107DA4


Sub_02107DA8::
; General logic (not yet identified)
; arm at 0x02107DA8, 0xF0 bytes
; calls: Sub_0210A73C, Sub_0210A7F0, Sub_021086E8, Sub_021087D4, Sub_0210B260, Sub_020DFEAC, Sub_020DFF38, Sub_02108100 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02107DA8 38402de9
	mov      r4, r0                   ; 02107DAC 0040a0e1
	ldr      r0, [r4, #0x24]          ; 02107DB0 240094e5
	mov      r5, #0                   ; 02107DB4 0050a0e3
	ldrsh    r0, [r0]                 ; 02107DB8 f000d0e1
	mov      r1, r5                   ; 02107DBC 0510a0e1
	bl       Sub_0210A73C             ; 02107DC0 5d0a00eb
	mov      r1, r5                   ; 02107DC4 0510a0e1
	str      r0, [r4, #0x48]          ; 02107DC8 480084e5
	bl       Sub_0210A7F0             ; 02107DCC 870a00eb
	ldr      r0, [r4, #0x28]          ; 02107DD0 280094e5
	add      r1, r4, #0x2c            ; 02107DD4 2c1084e2
	add      r2, r4, #0x30            ; 02107DD8 302084e2
	bl       Sub_021086E8             ; 02107DDC 410200eb
	cmp      r0, #0                   ; 02107DE0 000050e3
	ldreq    r1, [pc, #0xa0]          ; 02107DE4 a0109f05
	rsbeq    r0, r1, #0x9f0           ; 02107DE8 9f0e6102
	streq    r0, [r4, #0x30]          ; 02107DEC 30008405
	mov      r0, r4                   ; 02107DF0 0400a0e1
	streq    r1, [r4, #0x2c]          ; 02107DF4 2c108405
	bl       Sub_021087D4             ; 02107DF8 750200eb
	ldr      r2, [r4, #0x24]          ; 02107DFC 242094e5
	ldr      r0, [r4, #0x48]          ; 02107E00 480094e5
	ldrsh    r1, [r2, #2]             ; 02107E04 f210d2e1
	ldrsh    r2, [r2, #4]             ; 02107E08 f420d2e1
	lsl      r1, r1, #0x18            ; 02107E0C 011ca0e1
	lsl      r2, r2, #0x18            ; 02107E10 022ca0e1
	asr      r1, r1, #0x18            ; 02107E14 411ca0e1
	asr      r2, r2, #0x18            ; 02107E18 422ca0e1
	bl       Sub_0210B260             ; 02107E1C 0f0d00eb
	str      r0, [r4, #0x4c]          ; 02107E20 4c0084e5
	ldrsb    r2, [r0, #4]             ; 02107E24 d420d0e1
	mov      r5, #0                   ; 02107E28 0050a0e3
	; ptr 0x0215B238
	ldr      r1, [pc, #0x5c]          ; 02107E2C 5c109fe5
	str      r2, [r4, #0x50]          ; 02107E30 502084e5
	ldrsb    r2, [r0, #5]             ; 02107E34 d520d0e1
	mov      r0, r5                   ; 02107E38 0500a0e1
	mov      r3, r5                   ; 02107E3C 0530a0e1
	str      r2, [r4, #0x54]          ; 02107E40 542084e5
	mov      r2, #4                   ; 02107E44 0420a0e3
	str      r5, [sp]                 ; 02107E48 00508de5
	bl       Sub_020DFEAC             ; 02107E4C 1660ffeb
	; ptr 0x0215B278
	ldr      r1, [pc, #0x3c]          ; 02107E50 3c109fe5
	str      r0, [r4, #0x38]          ; 02107E54 380084e5
	bl       Sub_020DFF38             ; 02107E58 3660ffeb
	mov      r0, r4                   ; 02107E5C 0400a0e1
	mov      r1, #1                   ; 02107E60 0110a0e3
	bl       Sub_02108100             ; 02107E64 a50000eb
	ldr      r0, [r4, #0x38]          ; 02107E68 380094e5
	mov      r1, r5                   ; 02107E6C 0510a0e1
	mov      r2, r5                   ; 02107E70 0520a0e1
	bl       Sub_020E01E0             ; 02107E74 d960ffeb
	mov      r0, r4                   ; 02107E78 0400a0e1
	bl       Sub_02107EDC             ; 02107E7C 160000eb
	mov      r0, r4                   ; 02107E80 0400a0e1
	bl       Sub_02107EC8             ; 02107E84 0f0000eb
	pop      {r3, r4, r5, pc}         ; 02107E88 3880bde8
	.word    0x000009F1          ; 02107E8C
	.word    0x0215B238          ; 02107E90
	.word    0x0215B278          ; 02107E94


Sub_02107E98::
; General logic (not yet identified)
; arm at 0x02107E98, 0x30 bytes
; calls: Sub_021080AC, Sub_02108634, Sub_020DFFD8, Sub_0210B404, Sub_0210A7B8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02107E98 10402de9
	mov      r4, r0                   ; 02107E9C 0040a0e1
	bl       Sub_021080AC             ; 02107EA0 810000eb
	mov      r0, r4                   ; 02107EA4 0400a0e1
	bl       Sub_02108634             ; 02107EA8 e10100eb
	ldr      r0, [r4, #0x38]          ; 02107EAC 380094e5
	bl       Sub_020DFFD8             ; 02107EB0 4860ffeb
	ldr      r0, [r4, #0x4c]          ; 02107EB4 4c0094e5
	bl       Sub_0210B404             ; 02107EB8 510d00eb
	ldr      r0, [r4, #0x48]          ; 02107EBC 480094e5
	bl       Sub_0210A7B8             ; 02107EC0 3c0a00eb
	pop      {r4, pc}                 ; 02107EC4 1080bde8


Sub_02107EC8::
; Leaf function (calls nothing)
; arm at 0x02107EC8, 0x14 bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [r0, #0x50]          ; 02107EC8 501090e5
	ldr      r2, [r0, #0x54]          ; 02107ECC 542090e5
	; func pointer
	ldr      ip, [pc]                 ; 02107ED0 00c09fe5
	bx       ip                       ; 02107ED4 1cff2fe1
	; func pointer -> Thunk_021080A8
	.word    0x021080A8          ; 02107ED8


Sub_02107EDC::
; General logic (not yet identified)
; arm at 0x02107EDC, 0x1CC bytes
; calls: Thunk_02088138, Sub_02087A48, Sub_02088154, Sub_020881FC, Sub_0208D780, ObjCreate, EvolutionGetLine, MsgGetStringBank7 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02107EDC f0472de9
	sub      sp, sp, #0x60            ; 02107EE0 60d04de2
	; ptr 0x021454D4
	ldr      r2, [pc, #0x1b0]         ; 02107EE4 b0219fe5
	; ptr 0x021454C8
	ldr      r1, [pc, #0x1b0]         ; 02107EE8 b0119fe5
	ldrh     r5, [r2]                 ; 02107EEC b050d2e1
	ldrh     r4, [r2, #2]             ; 02107EF0 b240d2e1
	ldrh     r3, [r1]                 ; 02107EF4 b030d1e1
	strh     r5, [sp, #0x10]          ; 02107EF8 b051cde1
	strh     r4, [sp, #0x12]          ; 02107EFC b241cde1
	ldrh     r4, [r2, #4]             ; 02107F00 b440d2e1
	ldrh     r2, [r2, #6]             ; 02107F04 b620d2e1
	mov      sb, #0x33                ; 02107F08 3390a0e3
	mov      r8, r0                   ; 02107F0C 0080a0e1
	strh     r4, [sp, #0x14]          ; 02107F10 b441cde1
	strh     r2, [sp, #0x16]          ; 02107F14 b621cde1
	ldrh     r1, [r1, #2]             ; 02107F18 b210d1e1
	mov      r0, sb                   ; 02107F1C 0900a0e1
	add      r7, sp, #0x10            ; 02107F20 10708de2
	strh     r3, [sp, #0xc]           ; 02107F24 bc30cde1
	strh     r1, [sp, #0xe]           ; 02107F28 be10cde1
	add      sl, sp, #0xc             ; 02107F2C 0ca08de2
	bl       Thunk_02088138           ; 02107F30 8000feeb
	mov      r5, #1                   ; 02107F34 0150a0e3
	mov      r4, #0                   ; 02107F38 0040a0e3
	mov      r6, #8                   ; 02107F3C 0860a0e3
	mov      r0, r5                   ; 02107F40 0500a0e1
	mov      r1, r4                   ; 02107F44 0410a0e1
	mov      r2, sb                   ; 02107F48 0920a0e1
	mov      r3, r5                   ; 02107F4C 0530a0e1
	stm      sp, {r6, r7, sl}         ; 02107F50 c0048de8
	bl       Sub_02087A48             ; 02107F54 bbfefdeb
	mov      r0, sb                   ; 02107F58 0900a0e1
	bl       Sub_02088154             ; 02107F5C 7c00feeb
	mov      r0, sb                   ; 02107F60 0900a0e1
	bl       Sub_020881FC             ; 02107F64 a400feeb
	mov      r0, #2                   ; 02107F68 0200a0e3
	str      r0, [sp, #0x40]          ; 02107F6C 40008de5
	mov      r0, #6                   ; 02107F70 0600a0e3
	str      r0, [sp, #0x48]          ; 02107F74 48008de5
	mov      r0, #5                   ; 02107F78 0500a0e3
	mov      sb, #0x18                ; 02107F7C 1890a0e3
	add      r7, sp, #0x3c            ; 02107F80 3c708de2
	str      r0, [sp, #0x44]          ; 02107F84 44008de5
	str      r5, [sp, #0x3c]          ; 02107F88 3c508de5
	str      r4, [sp, #0x54]          ; 02107F8C 54408de5
	str      r4, [sp, #0x58]          ; 02107F90 58408de5
	str      r4, [sp, #0x5c]          ; 02107F94 5c408de5
	str      r4, [sp, #0x50]          ; 02107F98 50408de5
	str      sb, [sp, #0x4c]          ; 02107F9C 4c908de5
	mov      r0, r7                   ; 02107FA0 0700a0e1
	bl       Sub_0208D780             ; 02107FA4 f515feeb
	str      r0, [r8, #0x84]          ; 02107FA8 840088e5
	sub      r1, sb, #0x28            ; 02107FAC 281049e2
	str      r1, [sp, #0x4c]          ; 02107FB0 4c108de5
	ldr      r1, [sp, #0x40]          ; 02107FB4 40109de5
	mov      r0, r7                   ; 02107FB8 0700a0e1
	mov      r7, #0x10                ; 02107FBC 1070a0e3
	orr      r1, r1, #1               ; 02107FC0 011081e3
	str      r1, [sp, #0x40]          ; 02107FC4 40108de5
	str      r7, [sp, #0x50]          ; 02107FC8 50708de5
	bl       Sub_0208D780             ; 02107FCC eb15feeb
	str      r0, [r8, #0x88]          ; 02107FD0 880088e5
	ldr      r1, [pc, #0xc8]          ; 02107FD4 c8109fe5
	mov      r0, #0x23                ; 02107FD8 2300a0e3
	str      r1, [sp, #0x18]          ; 02107FDC 18108de5
	str      r0, [sp, #0x28]          ; 02107FE0 28008de5
	str      r6, [sp, #0x1c]          ; 02107FE4 1c608de5
	str      r7, [sp, #0x20]          ; 02107FE8 20708de5
	strb     r4, [sp, #0x30]          ; 02107FEC 3040cde5
	strb     r4, [sp, #0x31]          ; 02107FF0 3140cde5
	add      r1, sp, #0x18            ; 02107FF4 18108de2
	str      r1, [sp]                 ; 02107FF8 00108de5
	mov      r0, #0x37                ; 02107FFC 3700a0e3
	mov      r1, r5                   ; 02108000 0510a0e1
	mov      r2, r5                   ; 02108004 0520a0e1
	mov      r3, r4                   ; 02108008 0430a0e1
	bl       ObjCreate                ; 0210800C 66f2fdeb
	str      r0, [r8, #0x80]          ; 02108010 800088e5
	ldr      r0, [r8, #0x24]          ; 02108014 240098e5
	ldrsh    r0, [r0]                 ; 02108018 f000d0e1
	bl       EvolutionGetLine         ; 0210801C 481dffeb
	cmp      r0, #0                   ; 02108020 000050e3
	beq      .loc_0210806C            ; 02108024 1000000a
	ldrsh    r0, [r0, #4]             ; 02108028 f400d0e1
	cmp      r0, #0                   ; 0210802C 000050e3
	movlt    r0, r4                   ; 02108030 0400a0b1
	bl       MsgGetStringBank7        ; 02108034 0ef9ffeb
	mov      r1, r0                   ; 02108038 0010a0e1
	ldr      r0, [r8, #0x84]          ; 0210803C 840098e5
	bl       Sub_0208D950             ; 02108040 4216feeb
	ldr      r0, [r8, #0x24]          ; 02108044 240098e5
	ldrsh    r0, [r0]                 ; 02108048 f000d0e1
	bl       Sub_0210C28C             ; 0210804C 8e1000eb
	cmp      r0, #0                   ; 02108050 000050e3
	blt      .loc_0210806C            ; 02108054 040000ba
	mov      r1, #0                   ; 02108058 0010a0e3
	bl       Sub_02106018             ; 0210805C edf7ffeb
	mov      r1, r0                   ; 02108060 0010a0e1
	ldr      r0, [r8, #0x80]          ; 02108064 800098e5
	bl       ObjSetAnim               ; 02108068 a4f3fdeb
.loc_0210806C:
	ldr      r0, [r8, #0x28]          ; 0210806C 280098e5
	mov      r4, #0                   ; 02108070 0040a0e3
	bl       ItemGetRecord            ; 02108074 1a92feeb
	cmp      r0, #0                   ; 02108078 000050e3
	ldrshne  r4, [r0, #4]             ; 0210807C f440d011
	mov      r0, r4                   ; 02108080 0400a0e1
	bl       MsgGetStringBank7        ; 02108084 faf8ffeb
	mov      r1, r0                   ; 02108088 0010a0e1
	ldr      r0, [r8, #0x88]          ; 0210808C 880098e5
	bl       Sub_0208D950             ; 02108090 2e16feeb
	add      sp, sp, #0x60            ; 02108094 60d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02108098 f087bde8
	.word    0x021454D4          ; 0210809C
	.word    0x021454C8          ; 021080A0
	.word    0x00020065          ; 021080A4


Thunk_021080A8::
; Thunk/veneer: forwards control to another routine
; arm at 0x021080A8, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 021080A8 1eff2fe1


Sub_021080AC::
; General logic (not yet identified)
; arm at 0x021080AC, 0x54 bytes
; calls: ObjDestroy, Sub_0208D7D4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021080AC 38402de9
	mov      r5, r0                   ; 021080B0 0050a0e1
	ldr      r0, [r5, #0x80]          ; 021080B4 800095e5
	mvn      r4, #0                   ; 021080B8 0040e0e3
	cmp      r0, r4                   ; 021080BC 040050e1
	beq      .loc_021080CC            ; 021080C0 0100000a
	bl       ObjDestroy               ; 021080C4 36f3fdeb
	str      r4, [r5, #0x80]          ; 021080C8 804085e5
.loc_021080CC:
	ldr      r0, [r5, #0x84]          ; 021080CC 840095e5
	cmp      r0, #0                   ; 021080D0 000050e3
	beq      .loc_021080E4            ; 021080D4 0200000a
	bl       Sub_0208D7D4             ; 021080D8 bd15feeb
	mov      r0, #0                   ; 021080DC 0000a0e3
	str      r0, [r5, #0x84]          ; 021080E0 840085e5
.loc_021080E4:
	ldr      r0, [r5, #0x88]          ; 021080E4 880095e5
	cmp      r0, #0                   ; 021080E8 000050e3
	popeq    {r3, r4, r5, pc}         ; 021080EC 3880bd08
	bl       Sub_0208D7D4             ; 021080F0 b715feeb
	mov      r0, #0                   ; 021080F4 0000a0e3
	str      r0, [r5, #0x88]          ; 021080F8 880085e5
	pop      {r3, r4, r5, pc}         ; 021080FC 3880bde8


Sub_02108100::
; General logic (not yet identified)
; arm at 0x02108100, 0x1C0 bytes
; calls: ObjCreate, Sub_02085530, Sub_020DFF58, ObjSetPosition
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02108100 f0412de9
	sub      sp, sp, #0x28            ; 02108104 28d04de2
	mov      r6, r0                   ; 02108108 0060a0e1
	ldr      r0, [r6, #0x30]          ; 0210810C 300096e5
	mov      r3, #4                   ; 02108110 0430a0e3
	mov      r4, #0                   ; 02108114 0040a0e3
	cmp      r0, #0                   ; 02108118 000050e3
	moveq    r3, #5                   ; 0210811C 0530a003
	cmp      r0, #1                   ; 02108120 010050e3
	ldr      r2, [pc, #0x190]         ; 02108124 90219fe5
	mov      r5, r1                   ; 02108128 0150a0e1
	moveq    r3, #6                   ; 0210812C 0630a003
	sub      r1, r4, #0x100           ; 02108130 011c44e2
	sub      r0, r4, #0xc0            ; 02108134 c00044e2
	str      r1, [sp, #8]             ; 02108138 08108de5
	str      r3, [sp, #0x14]          ; 0210813C 14308de5
	add      r7, sp, #4               ; 02108140 04708de2
	str      r2, [sp, #4]             ; 02108144 04208de5
	mov      r8, #2                   ; 02108148 0280a0e3
	strb     r4, [sp, #0x1c]          ; 0210814C 1c40cde5
	strb     r4, [sp, #0x1d]          ; 02108150 1d40cde5
	str      r0, [sp, #0xc]           ; 02108154 0c008de5
	str      r7, [sp]                 ; 02108158 00708de5
	ldr      r0, [r6, #0x2c]          ; 0210815C 2c0096e5
	mov      r1, r4                   ; 02108160 0410a0e1
	mov      r2, r8                   ; 02108164 0820a0e1
	mov      r3, r4                   ; 02108168 0430a0e1
	bl       ObjCreate                ; 0210816C 0ef2fdeb
	str      r0, [r6, #0x68]          ; 02108170 680086e5
	str      r7, [sp]                 ; 02108174 00708de5
	mov      r7, #1                   ; 02108178 0170a0e3
	ldr      r0, [r6, #0x2c]          ; 0210817C 2c0096e5
	mov      r1, r7                   ; 02108180 0710a0e1
	mov      r2, r8                   ; 02108184 0820a0e1
	mov      r3, r4                   ; 02108188 0430a0e1
	bl       ObjCreate                ; 0210818C 06f2fdeb
	ldr      r1, [r6, #0x30]          ; 02108190 301096e5
	str      r0, [r6, #0x6c]          ; 02108194 6c0086e5
	add      r0, r1, #1               ; 02108198 010081e2
	cmp      r0, #1                   ; 0210819C 010050e3
	mov      r0, #0                   ; 021081A0 0000a0e3
	sub      r7, r7, #2               ; 021081A4 027047e2
	movls    r7, r4                   ; 021081A8 0470a091
	cmp      r1, #1                   ; 021081AC 010051e3
	moveq    r7, #3                   ; 021081B0 0370a003
	strb     r0, [r6, #0x70]          ; 021081B4 7000c6e5
	strb     r0, [r6, #0x71]          ; 021081B8 7100c6e5
	strb     r0, [r6, #0x72]          ; 021081BC 7200c6e5
	cmp      r7, #0                   ; 021081C0 000057e3
	blt      .loc_021081F8            ; 021081C4 0b0000ba
	ldr      r0, [r6, #0x68]          ; 021081C8 680096e5
	mov      r1, r7                   ; 021081CC 0710a0e1
	bl       Sub_02085530             ; 021081D0 d6f4fdeb
	strb     r0, [r6, #0x70]          ; 021081D4 7000c6e5
	ldr      r0, [r6, #0x68]          ; 021081D8 680096e5
	add      r1, r7, #1               ; 021081DC 011087e2
	bl       Sub_02085530             ; 021081E0 d2f4fdeb
	strb     r0, [r6, #0x71]          ; 021081E4 7100c6e5
	ldr      r0, [r6, #0x68]          ; 021081E8 680096e5
	add      r1, r7, #2               ; 021081EC 021087e2
	bl       Sub_02085530             ; 021081F0 cef4fdeb
	strb     r0, [r6, #0x72]          ; 021081F4 7200c6e5
.loc_021081F8:
	ldrsb    r0, [r6, #0x72]          ; 021081F8 d207d6e1
	cmp      r0, #0                   ; 021081FC 000050e3
	moveq    r0, #0x10                ; 02108200 1000a003
	strbeq   r0, [r6, #0x72]          ; 02108204 7200c605
	cmp      r5, #0                   ; 02108208 000055e3
	beq      .loc_02108258            ; 0210820C 1100000a
	mov      r4, #1                   ; 02108210 0140a0e3
	ldr      r0, [r6, #0x38]          ; 02108214 380096e5
	mov      r1, r4                   ; 02108218 0410a0e1
	bl       Sub_020DFF58             ; 0210821C 4d5fffeb
	ldr      r0, [r6, #0x38]          ; 02108220 380096e5
	mov      r1, #0xc                 ; 02108224 0c10a0e3
	bl       Sub_020DFF58             ; 02108228 4a5fffeb
	ldrsb    r1, [r6, #0x70]          ; 0210822C d017d6e1
	ldrsb    r2, [r6, #0x71]          ; 02108230 d127d6e1
	ldr      r0, [r6, #0x68]          ; 02108234 680096e5
	rsb      r1, r1, #0x130           ; 02108238 131e61e2
	rsb      r2, r2, #0x88            ; 0210823C 882062e2
	bl       ObjSetPosition           ; 02108240 07f3fdeb
	ldrsb    r1, [r6, #0x70]          ; 02108244 d017d6e1
	ldrsb    r2, [r6, #0x71]          ; 02108248 d127d6e1
	ldr      r0, [r6, #0x6c]          ; 0210824C 6c0096e5
	rsb      r1, r1, #0x130           ; 02108250 131e61e2
	b        .loc_0210829C            ; 02108254 100000ea
.loc_02108258:
	mov      r4, #0                   ; 02108258 0040a0e3
	ldr      r0, [r6, #0x38]          ; 0210825C 380096e5
	mov      r1, r4                   ; 02108260 0410a0e1
	bl       Sub_020DFF58             ; 02108264 3b5fffeb
	ldr      r0, [r6, #0x38]          ; 02108268 380096e5
	mov      r1, #0xc                 ; 0210826C 0c10a0e3
	bl       Sub_020DFF58             ; 02108270 385fffeb
	ldrsb    r1, [r6, #0x70]          ; 02108274 d017d6e1
	ldrsb    r2, [r6, #0x71]          ; 02108278 d127d6e1
	ldr      r0, [r6, #0x68]          ; 0210827C 680096e5
	rsb      r1, r1, #0xd8            ; 02108280 d81061e2
	rsb      r2, r2, #0x88            ; 02108284 882062e2
	bl       ObjSetPosition           ; 02108288 f5f2fdeb
	ldrsb    r1, [r6, #0x70]          ; 0210828C d017d6e1
	ldrsb    r2, [r6, #0x71]          ; 02108290 d127d6e1
	ldr      r0, [r6, #0x6c]          ; 02108294 6c0096e5
	rsb      r1, r1, #0xd8            ; 02108298 d81061e2
.loc_0210829C:
	rsb      r2, r2, #0x148           ; 0210829C 522f62e2
	bl       ObjSetPosition           ; 021082A0 eff2fdeb
	ldr      r0, [r6, #0x38]          ; 021082A4 380096e5
	mov      r1, #0xc                 ; 021082A8 0c10a0e3
	str      r4, [r6, #0x60]          ; 021082AC 604086e5
	bl       Sub_020DFF58             ; 021082B0 285fffeb
	add      sp, sp, #0x28            ; 021082B4 28d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 021082B8 f081bde8
	.word    0x00020065          ; 021082BC


Sub_021082C0::
; Contains a loop
; arm at 0x021082C0, 0x374 bytes
; calls: Sub_020DFF58, Sub_020851EC, SoundEffectPlay, ObjSetPosition, ObjGetFlags
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 021082C0 78402de9
	sub      sp, sp, #4               ; 021082C4 04d04de2
	mov      r5, r0                   ; 021082C8 0050a0e1
	ldr      r0, [r5, #0x60]          ; 021082CC 600095e5
	mov      r4, #0x1000              ; 021082D0 014aa0e3
	cmp      r0, #0                   ; 021082D4 000050e3
	rsb      r4, r4, #0               ; 021082D8 004064e2
	bne      .loc_021083A0            ; 021082DC 2f00001a
	ldrh     r0, [r5, #0x64]          ; 021082E0 b406d5e1
	tst      r0, #1                   ; 021082E4 010010e3
	beq      .loc_02108358            ; 021082E8 1a00000a
	ldr      r0, [r5, #0x38]          ; 021082EC 380095e5
	mov      r1, #3                   ; 021082F0 0310a0e3
	bl       Sub_020DFF58             ; 021082F4 175fffeb
	str      r4, [sp]                 ; 021082F8 00408de5
	ldrsb    r1, [r5, #0x70]          ; 021082FC d017d5e1
	ldrsb    r2, [r5, #0x71]          ; 02108300 d127d5e1
	ldr      r0, [r5, #0x68]          ; 02108304 680095e5
	mov      r3, r4                   ; 02108308 0430a0e1
	rsb      r1, r1, #0x130           ; 0210830C 131e61e2
	rsb      r2, r2, #0x88            ; 02108310 882062e2
	bl       Sub_020851EC             ; 02108314 b4f3fdeb
	str      r4, [sp]                 ; 02108318 00408de5
	ldrsb    r1, [r5, #0x70]          ; 0210831C d017d5e1
	ldrsb    r2, [r5, #0x71]          ; 02108320 d127d5e1
	ldr      r0, [r5, #0x6c]          ; 02108324 6c0095e5
	mov      r3, r4                   ; 02108328 0430a0e1
	rsb      r1, r1, #0x130           ; 0210832C 131e61e2
	rsb      r2, r2, #0x148           ; 02108330 522f62e2
	bl       Sub_020851EC             ; 02108334 acf3fdeb
	mov      r2, #1                   ; 02108338 0120a0e3
	ldrh     r3, [r5, #0x64]          ; 0210833C b436d5e1
	ldr      r1, [pc, #0x2d0]         ; 02108340 d0129fe5
	mov      r0, #8                   ; 02108344 0800a0e3
	and      r1, r3, r1               ; 02108348 011003e0
	strh     r1, [r5, #0x64]          ; 0210834C b416c5e1
	str      r2, [r5, #0x60]          ; 02108350 602085e5
	bl       SoundEffectPlay          ; 02108354 9e0ffeeb
.loc_02108358:
	ldrh     r0, [r5, #0x64]          ; 02108358 b406d5e1
	tst      r0, #4                   ; 0210835C 040010e3
	beq      .loc_021085EC            ; 02108360 a100000a
	ldr      r0, [r5, #0x38]          ; 02108364 380095e5
	mov      r1, #3                   ; 02108368 0310a0e3
	bl       Sub_020DFF58             ; 0210836C f95effeb
	ldr      r0, [r5, #0x38]          ; 02108370 380095e5
	mov      r1, #0xa                 ; 02108374 0a10a0e3
	bl       Sub_020DFF58             ; 02108378 f65effeb
	mov      r2, #2                   ; 0210837C 0220a0e3
	ldrh     r3, [r5, #0x64]          ; 02108380 b436d5e1
	ldr      r1, [pc, #0x290]         ; 02108384 90129fe5
	mov      r0, #0xfc                ; 02108388 fc00a0e3
.loc_0210838C:
	and      r1, r3, r1               ; 0210838C 011003e0
	strh     r1, [r5, #0x64]          ; 02108390 b416c5e1
	str      r2, [r5, #0x60]          ; 02108394 602085e5
	bl       SoundEffectPlay          ; 02108398 8d0ffeeb
	b        .loc_021085EC            ; 0210839C 920000ea
.loc_021083A0:
	cmp      r0, #1                   ; 021083A0 010050e3
	bne      .loc_02108438            ; 021083A4 2300001a
	ldrh     r0, [r5, #0x64]          ; 021083A8 b406d5e1
	tst      r0, #2                   ; 021083AC 020010e3
	beq      .loc_02108420            ; 021083B0 1a00000a
	ldr      r0, [r5, #0x38]          ; 021083B4 380095e5
	mov      r1, #2                   ; 021083B8 0210a0e3
	bl       Sub_020DFF58             ; 021083BC e55effeb
	str      r4, [sp]                 ; 021083C0 00408de5
	ldrsb    r1, [r5, #0x70]          ; 021083C4 d017d5e1
	ldrsb    r2, [r5, #0x71]          ; 021083C8 d127d5e1
	ldr      r0, [r5, #0x68]          ; 021083CC 680095e5
	mov      r3, r4                   ; 021083D0 0430a0e1
	rsb      r1, r1, #0xd8            ; 021083D4 d81061e2
	rsb      r2, r2, #0x88            ; 021083D8 882062e2
	bl       Sub_020851EC             ; 021083DC 82f3fdeb
	str      r4, [sp]                 ; 021083E0 00408de5
	ldrsb    r1, [r5, #0x70]          ; 021083E4 d017d5e1
	ldrsb    r2, [r5, #0x71]          ; 021083E8 d127d5e1
	ldr      r0, [r5, #0x6c]          ; 021083EC 6c0095e5
	mov      r3, r4                   ; 021083F0 0430a0e1
	rsb      r1, r1, #0xd8            ; 021083F4 d81061e2
	rsb      r2, r2, #0x148           ; 021083F8 522f62e2
	bl       Sub_020851EC             ; 021083FC 7af3fdeb
	mov      r2, #0                   ; 02108400 0020a0e3
	ldrh     r3, [r5, #0x64]          ; 02108404 b436d5e1
	ldr      r1, [pc, #0x210]         ; 02108408 10129fe5
	mov      r0, #8                   ; 0210840C 0800a0e3
	and      r1, r3, r1               ; 02108410 011003e0
	strh     r1, [r5, #0x64]          ; 02108414 b416c5e1
	str      r2, [r5, #0x60]          ; 02108418 602085e5
	bl       SoundEffectPlay          ; 0210841C 6c0ffeeb
.loc_02108420:
	ldrh     r1, [r5, #0x64]          ; 02108420 b416d5e1
	tst      r1, #4                   ; 02108424 040011e3
	ldrne    r0, [pc, #0x1ec]         ; 02108428 ec019f15
	andne    r0, r1, r0               ; 0210842C 00000110
	strhne   r0, [r5, #0x64]          ; 02108430 b406c511
	b        .loc_021085EC            ; 02108434 6c0000ea
.loc_02108438:
	cmp      r0, #2                   ; 02108438 020050e3
	bne      .loc_02108540            ; 0210843C 3f00001a
	ldrh     r0, [r5, #0x64]          ; 02108440 b406d5e1
	tst      r0, #8                   ; 02108444 080010e3
	beq      .loc_021084AC            ; 02108448 1700000a
	ldr      r0, [r5, #0x38]          ; 0210844C 380095e5
	mov      r1, #0xc                 ; 02108450 0c10a0e3
	bl       Sub_020DFF58             ; 02108454 bf5effeb
	str      r4, [sp]                 ; 02108458 00408de5
	ldrsb    r1, [r5, #0x70]          ; 0210845C d017d5e1
	ldrsb    r2, [r5, #0x71]          ; 02108460 d127d5e1
	ldr      r0, [r5, #0x68]          ; 02108464 680095e5
	mov      r3, r4                   ; 02108468 0430a0e1
	rsb      r1, r1, #0x130           ; 0210846C 131e61e2
	rsb      r2, r2, #0x88            ; 02108470 882062e2
	bl       Sub_020851EC             ; 02108474 5cf3fdeb
	str      r4, [sp]                 ; 02108478 00408de5
	ldrsb    r1, [r5, #0x70]          ; 0210847C d017d5e1
	ldrsb    r2, [r5, #0x71]          ; 02108480 d127d5e1
	ldr      r0, [r5, #0x6c]          ; 02108484 6c0095e5
	mov      r3, r4                   ; 02108488 0430a0e1
	rsb      r1, r1, #0x130           ; 0210848C 131e61e2
	rsb      r2, r2, #0x148           ; 02108490 522f62e2
	bl       Sub_020851EC             ; 02108494 54f3fdeb
	mov      r2, #1                   ; 02108498 0120a0e3
	ldrh     r3, [r5, #0x64]          ; 0210849C b436d5e1
	ldr      r1, [pc, #0x17c]         ; 021084A0 7c119fe5
	mov      r0, #0xfd                ; 021084A4 fd00a0e3
	b        .loc_0210838C            ; 021084A8 b7ffffea
.loc_021084AC:
	tst      r0, #0x10                ; 021084AC 100010e3
	beq      .loc_021084F8            ; 021084B0 1000000a
	str      r4, [sp]                 ; 021084B4 00408de5
	mov      r6, #0x80                ; 021084B8 8060a0e3
	ldr      r0, [r5, #0x68]          ; 021084BC 680095e5
	mov      r1, r6                   ; 021084C0 0610a0e1
	mov      r3, r4                   ; 021084C4 0430a0e1
	mov      r2, #0x58                ; 021084C8 5820a0e3
	bl       Sub_020851EC             ; 021084CC 46f3fdeb
	str      r4, [sp]                 ; 021084D0 00408de5
	ldr      r0, [r5, #0x6c]          ; 021084D4 6c0095e5
	mov      r1, r6                   ; 021084D8 0610a0e1
	mov      r3, r4                   ; 021084DC 0430a0e1
	mov      r2, #0x118               ; 021084E0 462fa0e3
	bl       Sub_020851EC             ; 021084E4 40f3fdeb
	mov      r1, #3                   ; 021084E8 0310a0e3
	ldrh     r2, [r5, #0x64]          ; 021084EC b426d5e1
	ldr      r0, [pc, #0x130]         ; 021084F0 30019fe5
	b        .loc_021085E0            ; 021084F4 390000ea
.loc_021084F8:
	ldrsb    r1, [r5, #0x70]          ; 021084F8 d017d5e1
	ldr      r4, [r5, #0x74]          ; 021084FC 744095e5
	ldrsb    r2, [r5, #0x71]          ; 02108500 d127d5e1
	ldr      r3, [r5, #0x78]          ; 02108504 783095e5
	ldr      r0, [r5, #0x68]          ; 02108508 680095e5
	sub      r1, r4, r1               ; 0210850C 011044e0
	sub      r2, r3, r2               ; 02108510 022043e0
	bl       ObjSetPosition           ; 02108514 52f2fdeb
	ldrsb    r0, [r5, #0x71]          ; 02108518 d107d5e1
	ldr      r1, [r5, #0x78]          ; 0210851C 781095e5
	ldrsb    r3, [r5, #0x70]          ; 02108520 d037d5e1
	ldr      r4, [r5, #0x74]          ; 02108524 744095e5
	sub      r2, r1, r0               ; 02108528 002041e0
	ldr      r0, [r5, #0x6c]          ; 0210852C 6c0095e5
	sub      r1, r4, r3               ; 02108530 031044e0
	add      r2, r2, #0xc0            ; 02108534 c02082e2
	bl       ObjSetPosition           ; 02108538 49f2fdeb
	b        .loc_021085EC            ; 0210853C 2a0000ea
.loc_02108540:
	cmp      r0, #3                   ; 02108540 030050e3
	bne      .loc_0210859C            ; 02108544 1400001a
	ldrh     r0, [r5, #0x64]          ; 02108548 b406d5e1
	tst      r0, #0x20                ; 0210854C 200010e3
	beq      .loc_021085EC            ; 02108550 2500000a
	str      r4, [sp]                 ; 02108554 00408de5
	mov      r6, #0x80                ; 02108558 8060a0e3
	ldr      r0, [r5, #0x68]          ; 0210855C 680095e5
	mov      r1, r6                   ; 02108560 0610a0e1
	mov      r3, r4                   ; 02108564 0430a0e1
	mov      r2, #0x60                ; 02108568 6020a0e3
	bl       Sub_020851EC             ; 0210856C 1ef3fdeb
	str      r4, [sp]                 ; 02108570 00408de5
	ldr      r0, [r5, #0x6c]          ; 02108574 6c0095e5
	mov      r1, r6                   ; 02108578 0610a0e1
	mov      r3, r4                   ; 0210857C 0430a0e1
	mov      r2, #0x120               ; 02108580 122ea0e3
	bl       Sub_020851EC             ; 02108584 18f3fdeb
	mov      r2, #4                   ; 02108588 0420a0e3
	ldrh     r3, [r5, #0x64]          ; 0210858C b436d5e1
	ldr      r1, [pc, #0x94]          ; 02108590 94109fe5
	mov      r0, #0xeb                ; 02108594 eb00a0e3
	b        .loc_0210838C            ; 02108598 7bffffea
.loc_0210859C:
	cmp      r0, #4                   ; 0210859C 040050e3
	bne      .loc_021085EC            ; 021085A0 1100001a
	ldrh     r0, [r5, #0x64]          ; 021085A4 b406d5e1
	tst      r0, #0x40                ; 021085A8 400010e3
	beq      .loc_021085EC            ; 021085AC 0e00000a
	mvn      r4, #0xff                ; 021085B0 ff40e0e3
	ldr      r0, [r5, #0x68]          ; 021085B4 680095e5
	mov      r1, r4                   ; 021085B8 0410a0e1
	add      r2, r4, #0x40            ; 021085BC 402084e2
	bl       ObjSetPosition           ; 021085C0 27f2fdeb
	ldr      r0, [r5, #0x6c]          ; 021085C4 6c0095e5
	mov      r1, r4                   ; 021085C8 0410a0e1
	mov      r2, #0                   ; 021085CC 0020a0e3
	bl       ObjSetPosition           ; 021085D0 23f2fdeb
	mov      r1, #5                   ; 021085D4 0510a0e3
	ldrh     r2, [r5, #0x64]          ; 021085D8 b426d5e1
	ldr      r0, [pc, #0x4c]          ; 021085DC 4c009fe5
.loc_021085E0:
	and      r0, r2, r0               ; 021085E0 000002e0
	str      r1, [r5, #0x60]          ; 021085E4 601085e5
	strh     r0, [r5, #0x64]          ; 021085E8 b406c5e1
.loc_021085EC:
	ldr      r0, [r5, #0x68]          ; 021085EC 680095e5
	bl       ObjGetFlags              ; 021085F0 b8f2fdeb
	tst      r0, #0x30                ; 021085F4 300010e3
	ldrhne   r0, [r5, #0x20]          ; 021085F8 b002d511
	ldrheq   r1, [r5, #0x20]          ; 021085FC b012d501
	orrne    r0, r0, #0x10            ; 02108600 10008013
	ldreq    r0, [pc, #0x1c]          ; 02108604 1c009f05
	andeq    r0, r1, r0               ; 02108608 00000100
	strh     r0, [r5, #0x20]          ; 0210860C b002c5e1
	add      sp, sp, #4               ; 02108610 04d08de2
	pop      {r3, r4, r5, r6, pc}     ; 02108614 7880bde8
	.word    0x0000FFFE          ; 02108618
	.word    0x0000FFFB          ; 0210861C
	.word    0x0000FFFD          ; 02108620
	.word    0x0000FFF7          ; 02108624
	.word    0x0000FFEF          ; 02108628
	.word    0x0000FFDF          ; 0210862C
	.word    0x0000FFBF          ; 02108630


Sub_02108634::
; General logic (not yet identified)
; arm at 0x02108634, 0x3C bytes
; calls: ObjDestroy
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02108634 38402de9
	mov      r5, r0                   ; 02108638 0050a0e1
	ldr      r0, [r5, #0x68]          ; 0210863C 680095e5
	mvn      r4, #0                   ; 02108640 0040e0e3
	cmp      r0, r4                   ; 02108644 040050e1
	beq      .loc_02108654            ; 02108648 0100000a
	bl       ObjDestroy               ; 0210864C d4f1fdeb
	str      r4, [r5, #0x68]          ; 02108650 684085e5
.loc_02108654:
	ldr      r0, [r5, #0x6c]          ; 02108654 6c0095e5
	mvn      r4, #0                   ; 02108658 0040e0e3
	cmp      r0, r4                   ; 0210865C 040050e1
	popeq    {r3, r4, r5, pc}         ; 02108660 3880bd08
	bl       ObjDestroy               ; 02108664 cef1fdeb
	str      r4, [r5, #0x6c]          ; 02108668 6c4085e5
	pop      {r3, r4, r5, pc}         ; 0210866C 3880bde8


Sub_02108670::
; Uses multiply instructions
; arm at 0x02108670, 0x78 bytes
; calls: ObjGetPosition
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02108670 70402de9
	sub      sp, sp, #8               ; 02108674 08d04de2
	mov      r5, r1                   ; 02108678 0150a0e1
	mov      r6, r2                   ; 0210867C 0260a0e1
	add      r1, sp, #0               ; 02108680 00108de2
	add      r2, sp, #4               ; 02108684 04208de2
	mov      r4, r3                   ; 02108688 0340a0e1
	bl       ObjGetPosition           ; 0210868C 00f2fdeb
	cmp      r0, #0                   ; 02108690 000050e3
	addeq    sp, sp, #8               ; 02108694 08d08d02
	moveq    r0, #0                   ; 02108698 0000a003
	popeq    {r4, r5, r6, pc}         ; 0210869C 7080bd08
	ldr      r1, [sp, #4]             ; 021086A0 04109de5
	ldr      r0, [sp, #0x1c]          ; 021086A4 1c009de5
	add      r3, r1, r6               ; 021086A8 063081e0
	sub      r1, r3, r0               ; 021086AC 001043e0
	mul      r0, r1, r1               ; 021086B0 910100e0
	ldr      r2, [sp]                 ; 021086B4 00209de5
	ldr      r1, [sp, #0x18]          ; 021086B8 18109de5
	add      r5, r2, r5               ; 021086BC 055082e0
	sub      r2, r5, r1               ; 021086C0 012045e0
	mla      r1, r2, r2, r0           ; 021086C4 920221e0
	mul      r0, r4, r4               ; 021086C8 940400e0
	cmp      r1, r0                   ; 021086CC 000051e1
	movle    r0, #1                   ; 021086D0 0100a0d3
	str      r5, [sp]                 ; 021086D4 00508de5
	str      r3, [sp, #4]             ; 021086D8 04308de5
	movgt    r0, #0                   ; 021086DC 0000a0c3
	add      sp, sp, #8               ; 021086E0 08d08de2
	pop      {r4, r5, r6, pc}         ; 021086E4 7080bde8


Sub_021086E8::
; General logic (not yet identified)
; arm at 0x021086E8, 0xEC bytes
; calls: Sub_0210CCC8, ItemGetRecord, SpeciesGetInfo
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 021086E8 70402de9
	mov      r6, r0                   ; 021086EC 0060a0e1
	mov      r5, r1                   ; 021086F0 0150a0e1
	mov      r4, r2                   ; 021086F4 0240a0e1
	bl       Sub_0210CCC8             ; 021086F8 721100eb
	cmp      r0, #0                   ; 021086FC 000050e3
	bge      .loc_02108748            ; 02108700 100000aa
	mov      r0, r6                   ; 02108704 0600a0e1
	bl       ItemGetRecord            ; 02108708 7590feeb
	cmp      r6, #0                   ; 0210870C 000056e3
	beq      .loc_02108720            ; 02108710 0200000a
	ldrsb    r1, [r0]                 ; 02108714 d010d0e1
	cmp      r1, #4                   ; 02108718 040051e3
	beq      .loc_02108728            ; 0210871C 0100000a
.loc_02108720:
	mov      r0, #0                   ; 02108720 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02108724 7080bde8
.loc_02108728:
	cmp      r5, #0                   ; 02108728 000055e3
	ldrne    r0, [r0, #0xc]           ; 0210872C 0c009015
	ldrshne  r0, [r0, #2]             ; 02108730 f200d011
	strne    r0, [r5]                 ; 02108734 00008515
	cmp      r4, #0                   ; 02108738 000054e3
	mvnne    r0, #0                   ; 0210873C 0000e013
	strne    r0, [r4]                 ; 02108740 00008415
	b        .loc_021087CC            ; 02108744 200000ea
.loc_02108748:
	bl       SpeciesGetInfo           ; 02108748 2290feeb
	cmp      r0, #0                   ; 0210874C 000050e3
	ldrne    r1, [r0]                 ; 02108750 00109015
	cmpne    r1, #0                   ; 02108754 00005113
	ldrne    r1, [r0, #4]             ; 02108758 04109015
	cmpne    r1, #0                   ; 0210875C 00005113
	beq      .loc_02108770            ; 02108760 0200000a
	ldrsh    r1, [r1, #0xa]           ; 02108764 fa10d1e1
	cmp      r1, #0                   ; 02108768 000051e3
	bge      .loc_02108778            ; 0210876C 010000aa
.loc_02108770:
	mov      r0, #0                   ; 02108770 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02108774 7080bde8
.loc_02108778:
	cmp      r5, #0                   ; 02108778 000055e3
	strne    r1, [r5]                 ; 0210877C 00108515
	cmp      r4, #0                   ; 02108780 000054e3
	beq      .loc_021087CC            ; 02108784 1000000a
	ldr      r1, [r0]                 ; 02108788 001090e5
	ldrsh    r0, [r1, #0x26]          ; 0210878C f602d1e1
	cmp      r0, r6                   ; 02108790 060050e1
	ldrsh    r0, [r1, #0x28]          ; 02108794 f802d1e1
	bne      .loc_021087B4            ; 02108798 0500001a
	cmp      r0, #0                   ; 0210879C 000050e3
	movlt    r0, #1                   ; 021087A0 0100a0b3
	movge    r0, #0                   ; 021087A4 0000a0a3
	rsb      r0, r0, #0               ; 021087A8 000060e2
	str      r0, [r4]                 ; 021087AC 000084e5
	b        .loc_021087CC            ; 021087B0 050000ea
.loc_021087B4:
	cmp      r0, r6                   ; 021087B4 060050e1
	moveq    r0, #1                   ; 021087B8 0100a003
	streq    r0, [r4]                 ; 021087BC 00008405
	beq      .loc_021087CC            ; 021087C0 0100000a
	mov      r0, #0                   ; 021087C4 0000a0e3
	pop      {r4, r5, r6, pc}         ; 021087C8 7080bde8
.loc_021087CC:
	mov      r0, #1                   ; 021087CC 0100a0e3
	pop      {r4, r5, r6, pc}         ; 021087D0 7080bde8


Sub_021087D4::
; Uses multiply instructions
; Contains a loop
; arm at 0x021087D4, 0xC4 bytes
; calls: Sub_0210CCC8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 021087D4 f84f2de9
	mov      sl, r0                   ; 021087D8 00a0a0e1
	mvn      r0, #0                   ; 021087DC 0000e0e3
	mov      r7, #0                   ; 021087E0 0070a0e3
	strb     r0, [sl, #0x34]          ; 021087E4 3400cae5
	strb     r0, [sl, #0x35]          ; 021087E8 3500cae5
	mov      fp, r7                   ; 021087EC 07b0a0e1
.loc_021087F0:
	mov      r0, #0x3c                ; 021087F0 3c00a0e3
	mul      sb, r7, r0               ; 021087F4 970009e0
	mov      r6, fp                   ; 021087F8 0b60a0e1
	mvn      r4, #0                   ; 021087FC 0040e0e3
	mov      r5, #0xc                 ; 02108800 0c50a0e3
.loc_02108804:
	ldr      r0, [sl, #0x48]          ; 02108804 48009ae5
	add      r0, sb, r0               ; 02108808 000089e0
	mla      r1, r6, r5, r0           ; 0210880C 960521e0
	ldrh     r0, [r1, #0xc]           ; 02108810 bc00d1e1
	tst      r0, #1                   ; 02108814 010010e3
	beq      .loc_0210886C            ; 02108818 1300000a
	ldr      r8, [r1, #0x10]          ; 0210881C 108091e5
	ldrsb    r0, [r8, #2]             ; 02108820 d200d8e1
	cmp      r0, #0                   ; 02108824 000050e3
	bne      .loc_0210884C            ; 02108828 0700001a
	ldr      r0, [sl, #0x28]          ; 0210882C 28009ae5
	bl       Sub_0210CCC8             ; 02108830 241100eb
	ldrsh    r1, [r8, #4]             ; 02108834 f410d8e1
	cmp      r1, r0                   ; 02108838 000051e1
	bne      .loc_0210886C            ; 0210883C 0a00001a
	strb     r6, [sl, #0x34]          ; 02108840 3460cae5
	strb     r7, [sl, #0x35]          ; 02108844 3570cae5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02108848 f88fbde8
.loc_0210884C:
	cmp      r0, r4                   ; 0210884C 040050e1
	beq      .loc_0210886C            ; 02108850 0500000a
	ldrsh    r1, [r8, #4]             ; 02108854 f410d8e1
	ldr      r0, [sl, #0x28]          ; 02108858 28009ae5
	cmp      r1, r0                   ; 0210885C 000051e1
	strbeq   r6, [sl, #0x34]          ; 02108860 3460ca05
	strbeq   r7, [sl, #0x35]          ; 02108864 3570ca05
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02108868 f88fbd08
.loc_0210886C:
	add      r0, r6, #1               ; 0210886C 010086e2
	lsl      r0, r0, #0x18            ; 02108870 000ca0e1
	asr      r6, r0, #0x18            ; 02108874 406ca0e1
	cmp      r6, #5                   ; 02108878 050056e3
	blt      .loc_02108804            ; 0210887C e0ffffba
	add      r0, r7, #1               ; 02108880 010087e2
	lsl      r0, r0, #0x18            ; 02108884 000ca0e1
	asr      r7, r0, #0x18            ; 02108888 407ca0e1
	cmp      r7, #6                   ; 0210888C 060057e3
	blt      .loc_021087F0            ; 02108890 d6ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02108894 f88fbde8


Sub_02108898::
; General logic (not yet identified)
; arm at 0x02108898, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 02108898 08402de9
	ldr      r0, [pc, #0x14]          ; 0210889C 14009fe5
	ldr      r0, [r0]                 ; 021088A0 000090e5
	cmp      r0, #0                   ; 021088A4 000050e3
	moveq    r0, #0                   ; 021088A8 0000a003
	popeq    {r3, pc}                 ; 021088AC 0880bd08
	bl       TaskFindById             ; 021088B0 29c2fdeb
	pop      {r3, pc}                 ; 021088B4 0880bde8
	.word    0x0223BB6C          ; 021088B8


Sub_021088BC::
; Leaf function (calls nothing)
; arm at 0x021088BC, 0x20 bytes
; called from 1 known site(s)
	.arm
	mov      r1, #0                   ; 021088BC 0010a0e3
	mvn      r2, #0                   ; 021088C0 0020e0e3
	str      r2, [r0]                 ; 021088C4 002080e5
	strh     r1, [r0, #8]             ; 021088C8 b810c0e1
	strh     r1, [r0, #0xa]           ; 021088CC ba10c0e1
	strh     r1, [r0, #0xc]           ; 021088D0 bc10c0e1
	strh     r1, [r0, #0xe]           ; 021088D4 be10c0e1
	bx       lr                       ; 021088D8 1eff2fe1


CacheMpu_021088DC::
; General logic (not yet identified)
; arm at 0x021088DC, 0x68 bytes, class: cache_mpu
; calls: CacheMpu_02079040
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 021088DC 70402de9
	ldr      r4, [pc, #0x50]          ; 021088E0 50409fe5
	mov      r6, r0                   ; 021088E4 0060a0e1
	ldr      r0, [r4]                 ; 021088E8 000094e5
	mov      r5, r1                   ; 021088EC 0150a0e1
	cmp      r0, #0                   ; 021088F0 000050e3
	movne    r0, #0                   ; 021088F4 0000a013
	popne    {r4, r5, r6, pc}         ; 021088F8 7080bd18
	; func pointer
	ldr      r0, [pc, #0x38]          ; 021088FC 38009fe5
	; func pointer
	ldr      r1, [pc, #0x38]          ; 02108900 38109fe5
	mov      r2, #0x200               ; 02108904 022ca0e3
	bl       CacheMpu_02079040        ; 02108908 ccc1fdeb
	ldr      r2, [r0, #0x14]          ; 0210890C 142090e5
	mov      r1, #0                   ; 02108910 0010a0e3
	str      r2, [r4]                 ; 02108914 002084e5
	str      r1, [r0, #0x20]          ; 02108918 201080e5
	str      r1, [r0, #0x24]          ; 0210891C 241080e5
	str      r1, [r0, #0x30]          ; 02108920 301080e5
	str      r5, [r0, #0x28]          ; 02108924 285080e5
	str      r1, [r0, #0x1c]          ; 02108928 1c1080e5
	str      r6, [r0, #0x34]          ; 0210892C 346080e5
	mov      r0, #1                   ; 02108930 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02108934 7080bde8
	.word    0x0223BB6C          ; 02108938
	; func pointer -> Sub_0210899C
	.word    0x0210899C          ; 0210893C
	; func pointer -> Sub_02108C28
	.word    0x02108C28          ; 02108940


Sub_02108944::
; General logic (not yet identified)
; arm at 0x02108944, 0x18 bytes
; calls: Sub_02108898
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02108944 08402de9
	bl       Sub_02108898             ; 02108948 d2ffffeb
	cmp      r0, #0                   ; 0210894C 000050e3
	ldrne    r0, [r0, #0x20]          ; 02108950 20009015
	mvneq    r0, #0                   ; 02108954 0000e003
	pop      {r3, pc}                 ; 02108958 0880bde8


Sub_0210895C::
; General logic (not yet identified)
; arm at 0x0210895C, 0x24 bytes
; calls: Sub_02108898
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0210895C 08402de9
	bl       Sub_02108898             ; 02108960 ccffffeb
	cmp      r0, #0                   ; 02108964 000050e3
	moveq    r0, #0                   ; 02108968 0000a003
	ldrne    r1, [r0, #0x1c]          ; 0210896C 1c109015
	orrne    r1, r1, #1               ; 02108970 01108113
	strne    r1, [r0, #0x1c]          ; 02108974 1c108015
	movne    r0, #1                   ; 02108978 0100a013
	pop      {r3, pc}                 ; 0210897C 0880bde8


Sub_02108980::
; Leaf function (calls nothing)
; arm at 0x02108980, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 02108980 10009fe5
	ldr      r0, [r0]                 ; 02108984 000090e5
	cmp      r0, #0                   ; 02108988 000050e3
	moveq    r0, #1                   ; 0210898C 0100a003
	movne    r0, #0                   ; 02108990 0000a013
	bx       lr                       ; 02108994 1eff2fe1
	.word    0x0223BB6C          ; 02108998


Sub_0210899C::
; Uses multiply instructions
; arm at 0x0210899C, 0x28C bytes
; calls: TaskGetCurrent, Sub_02108C3C, ScreenEffectIsIdle, Sub_020930A8, Sub_020DFF58, Sub_020931C0, Sub_02109134, Thunk_0207B370 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0210899C f0412de9
	bl       TaskGetCurrent           ; 021089A0 e6c1fdeb
	mov      r4, r0                   ; 021089A4 0040a0e1
	ldr      r2, [r4, #0x30]          ; 021089A8 302094e5
	ldr      r5, [pc, #0x26c]         ; 021089AC 6c529fe5
	cmp      r2, r5                   ; 021089B0 050052e1
	bgt      .loc_021089D8            ; 021089B4 070000ca
	bge      .loc_02108A34            ; 021089B8 1d0000aa
	cmp      r2, #0                   ; 021089BC 000052e3
	bgt      .loc_021089CC            ; 021089C0 010000ca
	beq      .loc_021089FC            ; 021089C4 0c00000a
	pop      {r4, r5, r6, r7, r8, pc} ; 021089C8 f081bde8
.loc_021089CC:
	cmp      r2, #0x3e8               ; 021089CC fa0f52e3
	beq      .loc_02108A0C            ; 021089D0 0d00000a
	pop      {r4, r5, r6, r7, r8, pc} ; 021089D4 f081bde8
.loc_021089D8:
	ldr      r1, [pc, #0x244]         ; 021089D8 44129fe5
	cmp      r2, r1                   ; 021089DC 010052e1
	bgt      .loc_021089EC            ; 021089E0 010000ca
	beq      .loc_02108BF4            ; 021089E4 8200000a
	pop      {r4, r5, r6, r7, r8, pc} ; 021089E8 f081bde8
.loc_021089EC:
	add      r1, r1, #0x64            ; 021089EC 641081e2
	cmp      r2, r1                   ; 021089F0 010052e1
	beq      .loc_02108C10            ; 021089F4 8500000a
	pop      {r4, r5, r6, r7, r8, pc} ; 021089F8 f081bde8
.loc_021089FC:
	bl       Sub_02108C3C             ; 021089FC 8e0000eb
	mov      r0, #0x3e8               ; 02108A00 fa0fa0e3
	str      r0, [r4, #0x30]          ; 02108A04 300084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02108A08 f081bde8
.loc_02108A0C:
	mov      r0, #3                   ; 02108A0C 0300a0e3
	bl       ScreenEffectIsIdle       ; 02108A10 c2c3fdeb
	cmp      r0, #0                   ; 02108A14 000050e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02108A18 f081bd08
	mov      r0, #0                   ; 02108A1C 0000a0e3
	bl       Sub_020930A8             ; 02108A20 a029feeb
	ldr      r0, [r4, #0x38]          ; 02108A24 380094e5
	mov      r1, #1                   ; 02108A28 0110a0e3
	bl       Sub_020DFF58             ; 02108A2C 495dffeb
	str      r5, [r4, #0x30]          ; 02108A30 305084e5
.loc_02108A34:
	bl       Sub_020931C0             ; 02108A34 e129feeb
	mov      r5, r0                   ; 02108A38 0050a0e1
	ldr      r0, [r4, #0x28]          ; 02108A3C 280094e5
	add      r1, r4, #0x40            ; 02108A40 401084e2
	bl       Sub_02109134             ; 02108A44 ba0100eb
	ldr      r0, [r4, #0x1c]          ; 02108A48 1c0094e5
	bic      r0, r0, #4               ; 02108A4C 0400c0e3
	str      r0, [r4, #0x1c]          ; 02108A50 1c0084e5
	bl       Thunk_0207B370           ; 02108A54 45cafdeb
	cmp      r0, #0                   ; 02108A58 000050e3
	beq      .loc_02108AD8            ; 02108A5C 1d00000a
	bl       TouchGetX                ; 02108A60 52cafdeb
	mov      r8, r0                   ; 02108A64 0080a0e1
	bl       TouchGetY                ; 02108A68 54cafdeb
	mov      r7, r0                   ; 02108A6C 0070a0e1
	mov      r6, #0                   ; 02108A70 0060a0e3
	ldr      r0, [r4, #0x38]          ; 02108A74 380094e5
	mov      r1, r6                   ; 02108A78 0610a0e1
	mov      r2, r8                   ; 02108A7C 0820a0e1
	mov      r3, r7                   ; 02108A80 0730a0e1
	bl       CacheMpu_020E00F0        ; 02108A84 995dffeb
	sub      r1, r6, #1               ; 02108A88 011046e2
	cmp      r0, r1                   ; 02108A8C 010050e1
	beq      .loc_02108AA4            ; 02108A90 0300000a
	mov      r0, #2                   ; 02108A94 0200a0e3
	sub      r5, r6, #2               ; 02108A98 025046e2
	bl       SoundEffectPlay          ; 02108A9C cc0dfeeb
	b        .loc_02108AF8            ; 02108AA0 140000ea
.loc_02108AA4:
	mov      r6, #1                   ; 02108AA4 0160a0e3
	ldr      r0, [r4, #0x38]          ; 02108AA8 380094e5
	mov      r1, r6                   ; 02108AAC 0610a0e1
	mov      r2, r8                   ; 02108AB0 0820a0e1
	mov      r3, r7                   ; 02108AB4 0730a0e1
	bl       CacheMpu_020E00F0        ; 02108AB8 8c5dffeb
	sub      r1, r6, #2               ; 02108ABC 021046e2
	cmp      r0, r1                   ; 02108AC0 010050e1
	ldrne    r0, [r4, #0x40]          ; 02108AC4 40009415
	cmpne    r0, #0                   ; 02108AC8 00005013
	ldrgt    r0, [r4, #0x1c]          ; 02108ACC 1c0094c5
	subgt    r5, r6, #3               ; 02108AD0 035046c2
	b        .loc_02108AF0            ; 02108AD4 050000ea
.loc_02108AD8:
	bl       PadGetPressed            ; 02108AD8 38c6fdeb
	tst      r0, #0x800               ; 02108ADC 020b10e3
	ldrne    r0, [r4, #0x40]          ; 02108AE0 40009415
	cmpne    r0, #0                   ; 02108AE4 00005013
	ldrgt    r0, [r4, #0x1c]          ; 02108AE8 1c0094c5
	mvngt    r5, #1                   ; 02108AEC 0150e0c3
.loc_02108AF0:
	orrgt    r0, r0, #4               ; 02108AF0 040080c3
	strgt    r0, [r4, #0x1c]          ; 02108AF4 1c0084c5
.loc_02108AF8:
	bl       PadGetHeld               ; 02108AF8 2cc6fdeb
	tst      r0, #0xf0                ; 02108AFC f00010e3
	bne      .loc_02108B10            ; 02108B00 0200001a
	bl       Sub_020936E4             ; 02108B04 f62afeeb
	cmp      r0, #0                   ; 02108B08 000050e3
	beq      .loc_02108B1C            ; 02108B0C 0200000a
.loc_02108B10:
	mov      r0, #0                   ; 02108B10 0000a0e3
	str      r0, [r4, #0x50]          ; 02108B14 500084e5
	b        .loc_02108B2C            ; 02108B18 030000ea
.loc_02108B1C:
	ldr      r0, [r4, #0x50]          ; 02108B1C 500094e5
	cmp      r0, #0xf                 ; 02108B20 0f0050e3
	addlt    r0, r0, #1               ; 02108B24 010080b2
	strlt    r0, [r4, #0x50]          ; 02108B28 500084b5
.loc_02108B2C:
	cmn      r5, #3                   ; 02108B2C 030075e3
	movne    r0, #0xf                 ; 02108B30 0f00a013
	strne    r0, [r4, #0x50]          ; 02108B34 50008415
	ldr      r0, [r4, #0x40]          ; 02108B38 400094e5
	cmp      r0, #0                   ; 02108B3C 000050e3
	ble      .loc_02108B94            ; 02108B40 130000da
	ldr      r0, [r4, #0x50]          ; 02108B44 500094e5
	cmp      r0, #0xf                 ; 02108B48 0f0050e3
	bne      .loc_02108B94            ; 02108B4C 1000001a
	ldr      r1, [r4, #0x28]          ; 02108B50 281094e5
	ldr      r0, [r4, #0x48]          ; 02108B54 480094e5
	ldr      r2, [r1]                 ; 02108B58 002091e5
	cmp      r0, r2                   ; 02108B5C 020050e1
	beq      .loc_02108B94            ; 02108B60 0b00000a
	str      r2, [r4, #0x48]          ; 02108B64 482084e5
	ldr      r1, [r4, #0x28]          ; 02108B68 281094e5
	lsl      r0, r2, #0x10            ; 02108B6C 0208a0e1
	ldrsh    r3, [r1, #0xc]           ; 02108B70 fc30d1e1
	ldrsh    r2, [r1, #0xa]           ; 02108B74 fa20d1e1
	ldr      r6, [r4, #0x44]          ; 02108B78 446094e5
	mov      r1, #0x14                ; 02108B7C 1410a0e3
	add      r2, r3, r2               ; 02108B80 022083e0
	mla      r1, r2, r1, r6           ; 02108B84 926121e0
	ldrsb    r1, [r1, #5]             ; 02108B88 d510d1e1
	asr      r0, r0, #0x10            ; 02108B8C 4008a0e1
	bl       Sub_02091D0C             ; 02108B90 5d24feeb
.loc_02108B94:
	cmn      r5, #3                   ; 02108B94 030075e3
	popeq    {r4, r5, r6, r7, r8, pc} ; 02108B98 f081bd08
	mov      r6, #1                   ; 02108B9C 0160a0e3
	mov      r0, r6                   ; 02108BA0 0600a0e1
	bl       Sub_020930A8             ; 02108BA4 3f29feeb
	sub      r0, r6, #3               ; 02108BA8 030046e2
	cmp      r5, r0                   ; 02108BAC 000055e1
	bne      .loc_02108BE0            ; 02108BB0 0a00001a
	ldr      r0, [r4, #0x1c]          ; 02108BB4 1c0094e5
	tst      r0, #4                   ; 02108BB8 040010e3
	streq    r6, [r4, #0x24]          ; 02108BBC 24608405
	beq      .loc_02108BD4            ; 02108BC0 0300000a
	mov      r1, #2                   ; 02108BC4 0210a0e3
	mov      r0, r6                   ; 02108BC8 0600a0e1
	str      r1, [r4, #0x24]          ; 02108BCC 241084e5
	bl       SoundEffectPlay          ; 02108BD0 7f0dfeeb
.loc_02108BD4:
	ldr      r0, [pc, #0x48]          ; 02108BD4 48009fe5
	str      r0, [r4, #0x30]          ; 02108BD8 300084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02108BDC f081bde8
.loc_02108BE0:
	mov      r1, #3                   ; 02108BE0 0310a0e3
	ldr      r0, [pc, #0x38]          ; 02108BE4 38009fe5
	str      r1, [r4, #0x24]          ; 02108BE8 241084e5
	str      r0, [r4, #0x30]          ; 02108BEC 300084e5
	pop      {r4, r5, r6, r7, r8, pc} ; 02108BF0 f081bde8
.loc_02108BF4:
	ldr      r0, [r4, #0x24]          ; 02108BF4 240094e5
	str      r0, [r4, #0x20]          ; 02108BF8 200084e5
	ldr      r0, [r4, #0x1c]          ; 02108BFC 1c0094e5
	tst      r0, #1                   ; 02108C00 010010e3
	addne    r0, r1, #0x64            ; 02108C04 64008112
	strne    r0, [r4, #0x30]          ; 02108C08 30008415
	pop      {r4, r5, r6, r7, r8, pc} ; 02108C0C f081bde8
.loc_02108C10:
	bl       Sub_02108F40             ; 02108C10 ca0000eb
	mov      r0, r4                   ; 02108C14 0400a0e1
	bl       TaskDelete               ; 02108C18 3ec1fdeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02108C1C f081bde8
	.word    0x0000044C          ; 02108C20
	.word    0x00002328          ; 02108C24


Sub_02108C28::
; Leaf function (calls nothing)
; arm at 0x02108C28, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 02108C28 08009fe5
	mov      r1, #0                   ; 02108C2C 0010a0e3
	str      r1, [r0]                 ; 02108C30 001080e5
	bx       lr                       ; 02108C34 1eff2fe1
	.word    0x0223BB6C          ; 02108C38


Sub_02108C3C::
; Uses multiply instructions
; Contains a loop
; arm at 0x02108C3C, 0x304 bytes
; calls: ObjCreate, MsgAllocSlot, Sub_0208F134, InventoryItemIsNew, InventoryGetCount, HeapAlloc, AllocCountInc, MiCpuFill8 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02108C3C f84f2de9
	sub      sp, sp, #0x30            ; 02108C40 30d04de2
	mov      r4, #0                   ; 02108C44 0040a0e3
	mov      r2, #0x41                ; 02108C48 4120a0e3
	mov      r1, #1                   ; 02108C4C 0110a0e3
	mov      sl, r0                   ; 02108C50 00a0a0e1
	str      r2, [sp, #0xc]           ; 02108C54 0c208de5
	add      r0, sp, #0xc             ; 02108C58 0c008de2
	str      r4, [sp, #0x10]          ; 02108C5C 10408de5
	str      r4, [sp, #0x14]          ; 02108C60 14408de5
	strb     r1, [sp, #0x25]          ; 02108C64 2510cde5
	str      r0, [sp]                 ; 02108C68 00008de5
	mov      r2, r4                   ; 02108C6C 0420a0e1
	mov      r3, r4                   ; 02108C70 0430a0e1
	mov      r0, #0x17                ; 02108C74 1700a0e3
	bl       ObjCreate                ; 02108C78 4beffdeb
	str      r0, [sl, #0x3c]          ; 02108C7C 3c008ae5
	bl       MsgAllocSlot             ; 02108C80 5073feeb
	mov      r1, r0                   ; 02108C84 0010a0e1
	mov      r5, #0x200               ; 02108C88 025ca0e3
	mov      r0, r5                   ; 02108C8C 0500a0e1
	str      r1, [sl, #0x2c]          ; 02108C90 2c108ae5
	bl       Sub_0208F134             ; 02108C94 2619feeb
	sub      r6, r5, #0xe2            ; 02108C98 e26045e2
	ldr      r5, [pc, #0x288]         ; 02108C9C 88529fe5
	str      r4, [sl, #0x40]          ; 02108CA0 40408ae5
	str      r4, [sl, #0x44]          ; 02108CA4 44408ae5
.loc_02108CA8:
	mov      r0, r6                   ; 02108CA8 0600a0e1
	bl       InventoryItemIsNew       ; 02108CAC 3c92feeb
	cmp      r0, #0                   ; 02108CB0 000050e3
	bne      .loc_02108CC8            ; 02108CB4 0300001a
	mov      r0, r6                   ; 02108CB8 0600a0e1
	bl       InventoryGetCount        ; 02108CBC 1192feeb
	cmp      r0, #0                   ; 02108CC0 000050e3
	bgt      .loc_02108CD4            ; 02108CC4 020000ca
.loc_02108CC8:
	ldr      r0, [sl, #0x1c]          ; 02108CC8 1c009ae5
	tst      r0, #2                   ; 02108CCC 020010e3
	beq      .loc_02108CE0            ; 02108CD0 0200000a
.loc_02108CD4:
	ldr      r0, [sl, #0x40]          ; 02108CD4 40009ae5
	add      r0, r0, #1               ; 02108CD8 010080e2
	str      r0, [sl, #0x40]          ; 02108CDC 40008ae5
.loc_02108CE0:
	add      r6, r6, #1               ; 02108CE0 016086e2
	cmp      r6, r5                   ; 02108CE4 050056e1
	ble      .loc_02108CA8            ; 02108CE8 eeffffda
	ldr      r2, [sl, #0x40]          ; 02108CEC 40209ae5
	cmp      r2, #0                   ; 02108CF0 000052e3
	streq    r4, [sl, #0x44]          ; 02108CF4 44408a05
	beq      .loc_02108E7C            ; 02108CF8 5f00000a
	mov      r0, #0x14                ; 02108CFC 1400a0e3
	mul      r1, r2, r0               ; 02108D00 920001e0
	ldr      r0, [pc, #0x224]         ; 02108D04 24029fe5
	mov      r2, #4                   ; 02108D08 0420a0e3
	ldr      r0, [r0]                 ; 02108D0C 000090e5
	bl       HeapAlloc                ; 02108D10 6d7efceb
	movs     r5, r0                   ; 02108D14 0050b0e1
	beq      .loc_02108D20            ; 02108D18 0000000a
	bl       AllocCountInc            ; 02108D1C fdc4fdeb
.loc_02108D20:
	ldr      sb, [pc, #0x20c]         ; 02108D20 0c929fe5
	str      r5, [sl, #0x44]          ; 02108D24 44508ae5
	mov      r5, #0                   ; 02108D28 0050a0e3
	add      fp, sb, #0xfc            ; 02108D2C fcb089e2
.loc_02108D30:
	mov      r0, sb                   ; 02108D30 0900a0e1
	bl       InventoryItemIsNew       ; 02108D34 1a92feeb
	cmp      r0, #0                   ; 02108D38 000050e3
	bne      .loc_02108D50            ; 02108D3C 0300001a
	mov      r0, sb                   ; 02108D40 0900a0e1
	bl       InventoryGetCount        ; 02108D44 ef91feeb
	cmp      r0, #0                   ; 02108D48 000050e3
	bgt      .loc_02108D5C            ; 02108D4C 020000ca
.loc_02108D50:
	ldr      r0, [sl, #0x1c]          ; 02108D50 1c009ae5
	tst      r0, #2                   ; 02108D54 020010e3
	beq      .loc_02108E70            ; 02108D58 4400000a
.loc_02108D5C:
	mov      r0, #0x14                ; 02108D5C 1400a0e3
	mul      r8, r5, r0               ; 02108D60 950008e0
	ldr      r0, [sl, #0x44]          ; 02108D64 44009ae5
	mov      r1, r4                   ; 02108D68 0410a0e1
	strh     sb, [r0, r8]             ; 02108D6C b89080e1
	ldr      r0, [sl, #0x44]          ; 02108D70 44009ae5
	mov      r2, #0xd                 ; 02108D74 0d20a0e3
	add      r0, r0, r8               ; 02108D78 080080e0
	strh     r4, [r0, #2]             ; 02108D7C b240c0e1
	ldr      r0, [sl, #0x44]          ; 02108D80 44009ae5
	add      r3, r0, r8               ; 02108D84 083080e0
	mov      r0, #0x23                ; 02108D88 2300a0e3
	strb     r0, [r3, #4]             ; 02108D8C 0400c3e5
	ldr      r0, [sl, #0x44]          ; 02108D90 44009ae5
	add      r0, r0, r8               ; 02108D94 080080e0
	add      r0, r0, #6               ; 02108D98 060080e2
	bl       MiCpuFill8               ; 02108D9C 79fcfbeb
	mov      r0, sb                   ; 02108DA0 0900a0e1
	bl       Sub_0210CF30             ; 02108DA4 611000eb
	cmp      r0, #0                   ; 02108DA8 000050e3
	ldrlt    r0, [sl, #0x44]          ; 02108DAC 44009ab5
	addlt    r1, r0, r8               ; 02108DB0 081080b0
	movlt    r0, #9                   ; 02108DB4 0900a0b3
	blt      .loc_02108DCC            ; 02108DB8 030000ba
	mov      r1, r4                   ; 02108DBC 0410a0e1
	bl       Sub_02106018             ; 02108DC0 94f4ffeb
	ldr      r1, [sl, #0x44]          ; 02108DC4 44109ae5
	add      r1, r1, r8               ; 02108DC8 081081e0
.loc_02108DCC:
	strb     r0, [r1, #4]             ; 02108DCC 0400c1e5
	mov      r0, sb                   ; 02108DD0 0900a0e1
	bl       ItemGetRecord            ; 02108DD4 c28efeeb
	movs     r6, r0                   ; 02108DD8 0060b0e1
	beq      .loc_02108E14            ; 02108DDC 0c00000a
	ldr      r0, [sl, #0x44]          ; 02108DE0 44009ae5
	ldrsh    r1, [r6, #4]             ; 02108DE4 f410d6e1
	add      r0, r0, r8               ; 02108DE8 080080e0
	strh     r1, [r0, #2]             ; 02108DEC b210c0e1
	ldr      r0, [sl, #0x44]          ; 02108DF0 44009ae5
	add      r0, r0, r8               ; 02108DF4 080080e0
	ldrsh    r0, [r0, #2]             ; 02108DF8 f200d0e1
	bl       MsgGetStringBank7        ; 02108DFC 9cf5ffeb
	ldr      r1, [sl, #0x44]          ; 02108E00 44109ae5
	mov      r2, #0xc                 ; 02108E04 0c20a0e3
	add      r1, r1, r8               ; 02108E08 081081e0
	add      r1, r1, #6               ; 02108E0C 061081e2
	bl       Sub_020E9CAC             ; 02108E10 a583ffeb
.loc_02108E14:
	mov      r0, sb                   ; 02108E14 0900a0e1
	mov      r7, #2                   ; 02108E18 0270a0e3
	bl       Sub_0210CE1C             ; 02108E1C fe0f00eb
	cmp      r0, #0                   ; 02108E20 000050e3
	beq      .loc_02108E60            ; 02108E24 0d00000a
	cmp      r6, #0                   ; 02108E28 000056e3
	mov      r7, r4                   ; 02108E2C 0470a0e1
	beq      .loc_02108E60            ; 02108E30 0a00000a
	ldrsb    r0, [r6]                 ; 02108E34 d000d6e1
	cmp      r0, #4                   ; 02108E38 040050e3
	bne      .loc_02108E60            ; 02108E3C 0700001a
	ldr      r0, [r6, #0xc]           ; 02108E40 0c0096e5
	ldrsh    r0, [r0]                 ; 02108E44 f000d0e1
	cmp      r0, #0                   ; 02108E48 000050e3
	beq      .loc_02108E60            ; 02108E4C 0300000a
	mov      r0, sb                   ; 02108E50 0900a0e1
	bl       InventoryItemIsNew       ; 02108E54 d291feeb
	cmp      r0, #0                   ; 02108E58 000050e3
	moveq    r7, #1                   ; 02108E5C 0170a003
.loc_02108E60:
	ldr      r0, [sl, #0x44]          ; 02108E60 44009ae5
	add      r5, r5, #1               ; 02108E64 015085e2
	add      r0, r0, r8               ; 02108E68 080080e0
	strb     r7, [r0, #5]             ; 02108E6C 0570c0e5
.loc_02108E70:
	add      sb, sb, #1               ; 02108E70 019089e2
	cmp      sb, fp                   ; 02108E74 0b0059e1
	ble      .loc_02108D30            ; 02108E78 acffffda
.loc_02108E7C:
	add      r0, sl, #0x40            ; 02108E7C 40008ae2
	bl       Sub_021091FC             ; 02108E80 dd0000eb
	ldr      r0, [sl, #0x34]          ; 02108E84 34009ae5
	mov      r1, #0x36                ; 02108E88 3610a0e3
	bl       MsgGetString             ; 02108E8C 7672feeb
	mov      r2, r0                   ; 02108E90 0020a0e1
	ldr      r0, [sl, #0x28]          ; 02108E94 28009ae5
	add      r1, sl, #0x40            ; 02108E98 40108ae2
	bl       Sub_02109060             ; 02108E9C 6f0000eb
	mov      r5, #0                   ; 02108EA0 0050a0e3
	mov      r4, #2                   ; 02108EA4 0240a0e3
	; ptr 0x0215B32E
	ldr      r1, [pc, #0x88]          ; 02108EA8 88109fe5
	mov      r0, r5                   ; 02108EAC 0500a0e1
	mov      r2, r4                   ; 02108EB0 0420a0e1
	mov      r3, r5                   ; 02108EB4 0530a0e1
	str      r5, [sp]                 ; 02108EB8 00508de5
	bl       Sub_020DFEAC             ; 02108EBC fa5bffeb
	; ptr 0x0215B314
	ldr      r1, [pc, #0x74]          ; 02108EC0 74109fe5
	str      r0, [sl, #0x38]          ; 02108EC4 38008ae5
	bl       Sub_020DFF38             ; 02108EC8 1a5cffeb
	sub      r4, r4, #3               ; 02108ECC 034044e2
	mov      r1, #1                   ; 02108ED0 0110a0e3
	str      r4, [sp]                 ; 02108ED4 00408de5
	mov      r0, #7                   ; 02108ED8 0700a0e3
	stmib    sp, {r0, r5}             ; 02108EDC 21008de9
	mov      r0, r5                   ; 02108EE0 0500a0e1
	mov      r3, r5                   ; 02108EE4 0530a0e1
	mov      r2, r1                   ; 02108EE8 0120a0e1
	bl       Sub_020ECC44             ; 02108EEC 548fffeb
	str      r0, [sl, #0x4c]          ; 02108EF0 4c008ae5
	ldrh     r2, [r0, #0x12]          ; 02108EF4 b221d0e1
	mov      r1, #0x4a                ; 02108EF8 4a10a0e3
	orr      r2, r2, #3               ; 02108EFC 032082e3
	strh     r2, [r0, #0x12]          ; 02108F00 b221c0e1
	ldr      r0, [sl, #0x34]          ; 02108F04 34009ae5
	bl       MsgGetString             ; 02108F08 5772feeb
	mov      r1, r0                   ; 02108F0C 0010a0e1
	ldr      r0, [sl, #0x4c]          ; 02108F10 4c009ae5
	bl       Sub_020ECEE0             ; 02108F14 f18fffeb
	mov      r0, #0xf                 ; 02108F18 0f00a0e3
	str      r4, [sl, #0x48]          ; 02108F1C 48408ae5
	str      r0, [sl, #0x50]          ; 02108F20 50008ae5
	add      sp, sp, #0x30            ; 02108F24 30d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02108F28 f88fbde8
	.word    0x0000021A          ; 02108F2C
	.word    0x02173614          ; 02108F30
	.word    0x0000011E          ; 02108F34
	.word    0x0215B32E          ; 02108F38
	.word    0x0215B314          ; 02108F3C


Sub_02108F40::
; General logic (not yet identified)
; arm at 0x02108F40, 0x7C bytes
; calls: ObjDestroy, Sub_0208F2F8, Thunk_02109128, AllocCountDec, HeapFree, Sub_020DFFD8, Sub_020ECE34
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02108F40 38402de9
	mov      r5, r0                   ; 02108F44 0050a0e1
	ldr      r0, [r5, #0x3c]          ; 02108F48 3c0095e5
	mvn      r4, #0                   ; 02108F4C 0040e0e3
	cmp      r0, r4                   ; 02108F50 040050e1
	beq      .loc_02108F60            ; 02108F54 0100000a
	bl       ObjDestroy               ; 02108F58 91effdeb
	str      r4, [r5, #0x3c]          ; 02108F5C 3c4085e5
.loc_02108F60:
	bl       Sub_0208F2F8             ; 02108F60 e418feeb
	bl       Thunk_02109128           ; 02108F64 6f0000eb
	ldr      r4, [r5, #0x44]          ; 02108F68 444095e5
	cmp      r4, #0                   ; 02108F6C 000054e3
	beq      .loc_02108F94            ; 02108F70 0700000a
	beq      .loc_02108F7C            ; 02108F74 0000000a
	bl       AllocCountDec            ; 02108F78 6cc4fdeb
.loc_02108F7C:
	ldr      r0, [pc, #0x34]          ; 02108F7C 34009fe5
	mov      r1, r4                   ; 02108F80 0410a0e1
	ldr      r0, [r0]                 ; 02108F84 000090e5
	bl       HeapFree                 ; 02108F88 db7dfceb
	mov      r0, #0                   ; 02108F8C 0000a0e3
	str      r0, [r5, #0x44]          ; 02108F90 440085e5
.loc_02108F94:
	ldr      r0, [r5, #0x38]          ; 02108F94 380095e5
	bl       Sub_020DFFD8             ; 02108F98 0e5cffeb
	mvn      r1, #0                   ; 02108F9C 0010e0e3
	ldr      r0, [r5, #0x4c]          ; 02108FA0 4c0095e5
	str      r1, [r5, #0x38]          ; 02108FA4 381085e5
	bl       Sub_020ECE34             ; 02108FA8 a18fffeb
	mov      r0, #0                   ; 02108FAC 0000a0e3
	str      r0, [r5, #0x4c]          ; 02108FB0 4c0085e5
	pop      {r3, r4, r5, pc}         ; 02108FB4 3880bde8
	.word    0x02173614          ; 02108FB8


Sub_02108FBC::
; Uses multiply instructions
; Contains a loop
; arm at 0x02108FBC, 0xA4 bytes
; calls: Sub_02093754, Sub_0209310C, Sub_02093244, MsgGetStringBank7, Sub_02093398
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02108FBC f0432de9
	sub      sp, sp, #0xc             ; 02108FC0 0cd04de2
	bl       Sub_02093754             ; 02108FC4 e229feeb
	movs     r7, r0                   ; 02108FC8 0070b0e1
	addeq    sp, sp, #0xc             ; 02108FCC 0cd08d02
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02108FD0 f083bd08
	add      r0, sp, #8               ; 02108FD4 08008de2
	add      r1, sp, #6               ; 02108FD8 06108de2
	add      r2, sp, #4               ; 02108FDC 04208de2
	bl       Sub_0209310C             ; 02108FE0 4928feeb
	ldrsh    r0, [sp, #8]             ; 02108FE4 f800dde1
	mov      r6, #0                   ; 02108FE8 0060a0e3
	cmp      r0, #0                   ; 02108FEC 000050e3
	addle    sp, sp, #0xc             ; 02108FF0 0cd08dd2
	pople    {r4, r5, r6, r7, r8, sb, pc} ; 02108FF4 f083bdd8
	mov      r5, r6                   ; 02108FF8 0650a0e1
	mov      r4, #0x18                ; 02108FFC 1840a0e3
	mov      r8, #0x14                ; 02109000 1480a0e3
.loc_02109004:
	ldrsh    r1, [sp, #6]             ; 02109004 f610dde1
	ldr      r2, [r7, #4]             ; 02109008 042097e5
	mov      r0, r6                   ; 0210900C 0600a0e1
	add      r1, r6, r1               ; 02109010 011086e0
	mla      sb, r1, r8, r2           ; 02109014 912829e0
	ldrsb    r1, [sb, #4]             ; 02109018 d410d9e1
	bl       Sub_02093244             ; 0210901C 8828feeb
	ldrsh    r0, [sb, #2]             ; 02109020 f200d9e1
	bl       MsgGetStringBank7        ; 02109024 12f5ffeb
	str      r0, [sp]                 ; 02109028 00008de5
	mov      r0, r6                   ; 0210902C 0600a0e1
	mov      r1, r5                   ; 02109030 0510a0e1
	mov      r2, r4                   ; 02109034 0420a0e1
	mov      r3, r5                   ; 02109038 0530a0e1
	bl       Sub_02093398             ; 0210903C d528feeb
	add      r0, r6, #1               ; 02109040 010086e2
	lsl      r0, r0, #0x10            ; 02109044 0008a0e1
	asr      r6, r0, #0x10            ; 02109048 4068a0e1
	ldrsh    r1, [sp, #8]             ; 0210904C f810dde1
	cmp      r1, r0, asr #16          ; 02109050 400851e1
	bgt      .loc_02109004            ; 02109054 eaffffca
	add      sp, sp, #0xc             ; 02109058 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0210905C f083bde8


Sub_02109060::
; General logic (not yet identified)
; arm at 0x02109060, 0xC8 bytes
; calls: Sub_02092E88, Sub_02092ECC, Sub_02092EF8, Sub_020930A8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02109060 f0412de9
	sub      sp, sp, #0x48            ; 02109064 48d04de2
	mov      r5, #0x200               ; 02109068 025ca0e3
	mov      r8, r0                   ; 0210906C 0080a0e1
	mov      r0, r5                   ; 02109070 0500a0e1
	mov      r7, r1                   ; 02109074 0170a0e1
	mov      r6, r2                   ; 02109078 0260a0e1
	bl       Sub_02092E88             ; 0210907C 8127feeb
	mov      r1, #0                   ; 02109080 0010a0e3
	mov      r0, #2                   ; 02109084 0200a0e3
	; func pointer
	ldr      r2, [pc, #0x94]          ; 02109088 94209fe5
	mov      r4, #1                   ; 0210908C 0140a0e3
	strh     r5, [sp, #0x18]          ; 02109090 b851cde1
	mov      r3, #4                   ; 02109094 0430a0e3
	str      r1, [sp]                 ; 02109098 00108de5
	str      r1, [sp, #8]             ; 0210909C 08108de5
	str      r1, [sp, #0x10]          ; 021090A0 10108de5
	str      r0, [sp, #0x14]          ; 021090A4 14008de5
	strh     r4, [sp, #0x1a]          ; 021090A8 ba41cde1
	strh     r0, [sp, #0x1c]          ; 021090AC bc01cde1
	strh     r0, [sp, #0x20]          ; 021090B0 b002cde1
	strh     r1, [sp, #0x1e]          ; 021090B4 be11cde1
	str      r2, [sp, #4]             ; 021090B8 04208de5
	ldr      r2, [r7]                 ; 021090BC 002097e5
	add      r0, sp, #0               ; 021090C0 00008de2
	strh     r4, [sp, #0x24]          ; 021090C4 b442cde1
	strh     r3, [sp, #0x26]          ; 021090C8 b632cde1
	strh     r2, [sp, #0x22]          ; 021090CC b222cde1
	ldrsh    r2, [r8, #0xa]           ; 021090D0 fa20d8e1
	sub      ip, r3, #5               ; 021090D4 05c043e2
	orr      r5, r1, #0x1800          ; 021090D8 065b81e3
	strh     r2, [sp, #0x28]          ; 021090DC b822cde1
	ldrsh    r8, [r8, #0xc]           ; 021090E0 fc80d8e1
	mov      r3, #0x37                ; 021090E4 3730a0e3
	mov      r2, #0x10                ; 021090E8 1020a0e3
	strh     r8, [sp, #0x2a]          ; 021090EC ba82cde1
	strh     ip, [sp, #0x2c]          ; 021090F0 bcc2cde1
	strh     r1, [sp, #0x34]          ; 021090F4 b413cde1
	str      r7, [sp, #0xc]           ; 021090F8 0c708de5
	str      r6, [sp, #0x3c]          ; 021090FC 3c608de5
	str      r5, [sp, #0x30]          ; 02109100 30508de5
	str      r3, [sp, #0x40]          ; 02109104 40308de5
	strh     r2, [sp, #0x44]          ; 02109108 b424cde1
	bl       Sub_02092ECC             ; 0210910C 6e27feeb
	bl       Sub_02092EF8             ; 02109110 7827feeb
	mov      r0, r4                   ; 02109114 0400a0e1
	bl       Sub_020930A8             ; 02109118 e227feeb
	add      sp, sp, #0x48            ; 0210911C 48d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 02109120 f081bde8
	; func pointer -> Sub_02108FBC
	.word    0x02108FBC          ; 02109124


Thunk_02109128::
; Thunk/veneer: forwards control to another routine
; arm at 0x02109128, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02109128 00c09fe5
	bx       ip                       ; 0210912C 1cff2fe1
	; func pointer -> Sub_02092F3C
	.word    0x02092F3C          ; 02109130


Sub_02109134::
; Uses multiply instructions
; arm at 0x02109134, 0x6C bytes
; calls: Sub_0209310C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02109134 38402de9
	mov      r5, r1                   ; 02109138 0150a0e1
	ldr      r1, [r5]                 ; 0210913C 001095e5
	mov      r4, r0                   ; 02109140 0040a0e1
	cmp      r1, #0                   ; 02109144 000051e3
	bne      .loc_0210916C            ; 02109148 0700001a
	mov      r0, #0                   ; 0210914C 0000a0e3
	mvn      r1, #0                   ; 02109150 0010e0e3
	str      r1, [r4]                 ; 02109154 001084e5
	strh     r0, [r4, #8]             ; 02109158 b800c4e1
	strh     r0, [r4, #0xc]           ; 0210915C bc00c4e1
	strh     r0, [r4, #0xa]           ; 02109160 ba00c4e1
	strh     r0, [r4, #0xe]           ; 02109164 be00c4e1
	pop      {r3, r4, r5, pc}         ; 02109168 3880bde8
.loc_0210916C:
	add      r0, r4, #0xe             ; 0210916C 0e0084e2
	add      r1, r4, #0xc             ; 02109170 0c1084e2
	add      r2, r4, #0xa             ; 02109174 0a2084e2
	bl       Sub_0209310C             ; 02109178 e327feeb
	ldrsh    r2, [r4, #0xc]           ; 0210917C fc20d4e1
	ldrsh    r1, [r4, #0xa]           ; 02109180 fa10d4e1
	mov      r0, #0x14                ; 02109184 1400a0e3
	ldr      r3, [r5, #4]             ; 02109188 043095e5
	add      r1, r2, r1               ; 0210918C 011082e0
	mul      r0, r1, r0               ; 02109190 910000e0
	ldrsh    r0, [r3, r0]             ; 02109194 f00093e1
	str      r0, [r4]                 ; 02109198 000084e5
	pop      {r3, r4, r5, pc}         ; 0210919C 3880bde8


Sub_021091A0::
; Leaf function (calls nothing)
; arm at 0x021091A0, 0x14 bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #8]             ; 021091A0 08c09fe5
	add      r0, r0, #6               ; 021091A4 060080e2
	add      r1, r1, #6               ; 021091A8 061081e2
	bx       ip                       ; 021091AC 1cff2fe1
	; func pointer -> Strlen_020CABAC
	.word    0x020CABAC          ; 021091B0


Sub_021091B4::
; Leaf function (calls nothing)
; arm at 0x021091B4, 0x20 bytes
; called from 1 known site(s)
	.arm
	ldrsh    r1, [r1]                 ; 021091B4 f010d1e1
	ldrsh    r0, [r0]                 ; 021091B8 f000d0e1
	cmp      r0, r1                   ; 021091BC 010050e1
	mvnlt    r0, #0                   ; 021091C0 0000e0b3
	bxlt     lr                       ; 021091C4 1eff2fb1
	movgt    r0, #1                   ; 021091C8 0100a0c3
	movle    r0, #0                   ; 021091CC 0000a0d3
	bx       lr                       ; 021091D0 1eff2fe1


Sub_021091D4::
; General logic (not yet identified)
; arm at 0x021091D4, 0x28 bytes
; calls: Sub_021091A0, Sub_021091B4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021091D4 38402de9
	mov      r5, r0                   ; 021091D8 0050a0e1
	mov      r4, r1                   ; 021091DC 0140a0e1
	bl       Sub_021091A0             ; 021091E0 eeffffeb
	cmp      r0, #0                   ; 021091E4 000050e3
	popne    {r3, r4, r5, pc}         ; 021091E8 3880bd18
	mov      r0, r5                   ; 021091EC 0500a0e1
	mov      r1, r4                   ; 021091F0 0410a0e1
	bl       Sub_021091B4             ; 021091F4 eeffffeb
	pop      {r3, r4, r5, pc}         ; 021091F8 3880bde8


Sub_021091FC::
; General logic (not yet identified)
; arm at 0x021091FC, 0xA4 bytes
; calls: HeapAlloc, AllocCountInc, Sub_0201A5E8, AllocCountDec, HeapFree
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 021091FC 38402de9
	movs     r4, r0                   ; 02109200 0040b0e1
	ldrne    r0, [r4]                 ; 02109204 00009415
	cmpne    r0, #0                   ; 02109208 00005013
	pople    {r3, r4, r5, pc}         ; 0210920C 3880bdd8
	ldr      r1, [r4]                 ; 02109210 001094e5
	mov      r0, r1                   ; 02109214 0100a0e1
	clz      r0, r0                   ; 02109218 100f6fe1
	rsb      r0, r0, #0x1f            ; 0210921C 1f0060e2
	cmp      r0, #0                   ; 02109220 000050e3
	bgt      .loc_02109230            ; 02109224 010000ca
	mov      r1, #4                   ; 02109228 0410a0e3
	b        .loc_02109244            ; 0210922C 040000ea
.loc_02109230:
	clz      r1, r1                   ; 02109230 111f6fe1
	rsb      r0, r1, #0x1f            ; 02109234 1f0061e2
	add      r0, r0, #1               ; 02109238 010080e2
	lsl      r0, r0, #2               ; 0210923C 0001a0e1
	lsl      r1, r0, #1               ; 02109240 8010a0e1
.loc_02109244:
	ldr      r0, [pc, #0x4c]          ; 02109244 4c009fe5
	mov      r2, #4                   ; 02109248 0420a0e3
	ldr      r0, [r0]                 ; 0210924C 000090e5
	bl       HeapAlloc                ; 02109250 1d7dfceb
	movs     r5, r0                   ; 02109254 0050b0e1
	beq      .loc_02109260            ; 02109258 0000000a
	bl       AllocCountInc            ; 0210925C adc3fdeb
.loc_02109260:
	str      r5, [sp]                 ; 02109260 00508de5
	ldr      r0, [r4, #4]             ; 02109264 040094e5
	ldr      r1, [r4]                 ; 02109268 001094e5
	; func pointer
	ldr      r3, [pc, #0x28]          ; 0210926C 28309fe5
	mov      r2, #0x14                ; 02109270 1420a0e3
	bl       Sub_0201A5E8             ; 02109274 db44fceb
	cmp      r5, #0                   ; 02109278 000055e3
	beq      .loc_02109284            ; 0210927C 0000000a
	bl       AllocCountDec            ; 02109280 aac3fdeb
.loc_02109284:
	ldr      r0, [pc, #0xc]           ; 02109284 0c009fe5
	mov      r1, r5                   ; 02109288 0510a0e1
	ldr      r0, [r0]                 ; 0210928C 000090e5
	bl       HeapFree                 ; 02109290 197dfceb
	pop      {r3, r4, r5, pc}         ; 02109294 3880bde8
	.word    0x02173614          ; 02109298
	; func pointer -> Sub_021091D4
	.word    0x021091D4          ; 0210929C


Sub_021092A0::
; General logic (not yet identified)
; arm at 0x021092A0, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 021092A0 08402de9
	ldr      r0, [pc, #0x14]          ; 021092A4 14009fe5
	ldr      r0, [r0]                 ; 021092A8 000090e5
	cmp      r0, #0                   ; 021092AC 000050e3
	moveq    r0, #0                   ; 021092B0 0000a003
	popeq    {r3, pc}                 ; 021092B4 0880bd08
	bl       TaskFindById             ; 021092B8 a7bffdeb
	pop      {r3, pc}                 ; 021092BC 0880bde8
	.word    0x0223BB70          ; 021092C0


Sub_021092C4::
; Leaf function (calls nothing)
; arm at 0x021092C4, 0x2C bytes
; called from 1 known site(s)
	.arm
	cmp      r1, #0x23                ; 021092C4 230051e3
	movgt    r1, #0x23                ; 021092C8 2310a0c3
	bgt      .loc_021092D8            ; 021092CC 010000ca
	cmp      r1, #0                   ; 021092D0 000051e3
	movlt    r1, #0                   ; 021092D4 0010a0b3
.loc_021092D8:
	mvn      r2, #0                   ; 021092D8 0020e0e3
	strh     r1, [r0]                 ; 021092DC b010c0e1
	strh     r2, [r0, #2]             ; 021092E0 b220c0e1
	strh     r2, [r0, #4]             ; 021092E4 b420c0e1
	strh     r2, [r0, #6]             ; 021092E8 b620c0e1
	bx       lr                       ; 021092EC 1eff2fe1


CacheMpu_021092F0::
; General logic (not yet identified)
; arm at 0x021092F0, 0x74 bytes, class: cache_mpu
; calls: CacheMpu_02079040, Sub_021099E0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 021092F0 70402de9
	ldr      r4, [pc, #0x5c]          ; 021092F4 5c409fe5
	mov      r6, r0                   ; 021092F8 0060a0e1
	ldr      r0, [r4]                 ; 021092FC 000094e5
	mov      r5, r1                   ; 02109300 0150a0e1
	cmp      r0, #0                   ; 02109304 000050e3
	movne    r0, #0                   ; 02109308 0000a013
	popne    {r4, r5, r6, pc}         ; 0210930C 7080bd18
	; func pointer
	ldr      r0, [pc, #0x44]          ; 02109310 44009fe5
	; func pointer
	ldr      r1, [pc, #0x44]          ; 02109314 44109fe5
	mov      r2, #0x200               ; 02109318 022ca0e3
	bl       CacheMpu_02079040        ; 0210931C 47bffdeb
	ldr      r2, [r0, #0x14]          ; 02109320 142090e5
	mov      r1, #0                   ; 02109324 0010a0e3
	str      r2, [r4]                 ; 02109328 002084e5
	str      r6, [r0, #0x1c]          ; 0210932C 1c6080e5
	str      r1, [r0, #0x34]          ; 02109330 341080e5
	str      r1, [r0, #0x38]          ; 02109334 381080e5
	str      r5, [r0, #0x24]          ; 02109338 245080e5
	str      r1, [r0, #0x28]          ; 0210933C 281080e5
	str      r1, [r0, #0x20]          ; 02109340 201080e5
	str      r1, [r0, #0x3c]          ; 02109344 3c1080e5
	str      r1, [r0, #0x40]          ; 02109348 401080e5
	bl       Sub_021099E0             ; 0210934C a30100eb
	mov      r0, #1                   ; 02109350 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02109354 7080bde8
	.word    0x0223BB70          ; 02109358
	; func pointer -> Format_021093BC
	.word    0x021093BC          ; 0210935C
	; func pointer -> Sub_021099C0
	.word    0x021099C0          ; 02109360


Sub_02109364::
; General logic (not yet identified)
; arm at 0x02109364, 0x18 bytes
; calls: Sub_021092A0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02109364 08402de9
	bl       Sub_021092A0             ; 02109368 ccffffeb
	cmp      r0, #0                   ; 0210936C 000050e3
	ldrne    r0, [r0, #0x34]          ; 02109370 34009015
	mvneq    r0, #0                   ; 02109374 0000e003
	pop      {r3, pc}                 ; 02109378 0880bde8


Sub_0210937C::
; General logic (not yet identified)
; arm at 0x0210937C, 0x24 bytes
; calls: Sub_021092A0
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 0210937C 08402de9
	bl       Sub_021092A0             ; 02109380 c6ffffeb
	cmp      r0, #0                   ; 02109384 000050e3
	moveq    r0, #0                   ; 02109388 0000a003
	ldrne    r1, [r0, #0x20]          ; 0210938C 20109015
	orrne    r1, r1, #1               ; 02109390 01108113
	strne    r1, [r0, #0x20]          ; 02109394 20108015
	movne    r0, #1                   ; 02109398 0100a013
	pop      {r3, pc}                 ; 0210939C 0880bde8


Sub_021093A0::
; Leaf function (calls nothing)
; arm at 0x021093A0, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 021093A0 10009fe5
	ldr      r0, [r0]                 ; 021093A4 000090e5
	cmp      r0, #0                   ; 021093A8 000050e3
	moveq    r0, #1                   ; 021093AC 0100a003
	movne    r0, #0                   ; 021093B0 0000a013
	bx       lr                       ; 021093B4 1eff2fe1
	.word    0x0223BB70          ; 021093B8

