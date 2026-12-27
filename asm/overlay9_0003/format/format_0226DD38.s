; format/format_0226DD38.s  0x0226DD38-0x0226E780  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_0226DD38::
; General logic (not yet identified)
; arm at 0x0226DD38, 0x10 bytes, class: format
; calls: NetStepWlB
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0226DD38 08402de9
	bl       TaskGetCurrent           ; 0226DD3C ff2cf8eb
	bl       NetStepWlB               ; 0226DD40 180000eb
	pop      {r3, pc}                 ; 0226DD44 0880bde8


Format_0226DD48::
; Leaf function (calls nothing)
; arm at 0x0226DD48, 0x60 bytes, class: format
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226DD48 38402de9
	bl       TaskGetCurrent           ; 0226DD4C fb2cf8eb
	mov      r4, r0                   ; 0226DD50 0040a0e1
	ldr      r5, [r4, #0x60]          ; 0226DD54 605094e5
	cmp      r5, #0                   ; 0226DD58 000055e3
	beq      .loc_0226DD80            ; 0226DD5C 0700000a
	beq      .loc_0226DD68            ; 0226DD60 0000000a
	bl       AllocCountDec            ; 0226DD64 f130f8eb
.loc_0226DD68:
	ldr      r0, [pc, #0x30]          ; 0226DD68 30009fe5
	mov      r1, r5                   ; 0226DD6C 0510a0e1
	ldr      r0, [r0]                 ; 0226DD70 000090e5
	bl       HeapFree                 ; 0226DD74 60eaf6eb
	mov      r0, #0                   ; 0226DD78 0000a0e3
	str      r0, [r4, #0x60]          ; 0226DD7C 600084e5
.loc_0226DD80:
	bl       Display_02083B54         ; 0226DD80 7357f8eb
	ldr      r2, [r4, #0x34]          ; 0226DD84 342094e5
	ldr      r1, [r4, #0x38]          ; 0226DD88 381094e5
	ldr      r0, [pc, #0x10]          ; 0226DD8C 10009fe5
	str      r2, [r1]                 ; 0226DD90 002081e5
	mov      r1, #0                   ; 0226DD94 0010a0e3
	str      r1, [r0]                 ; 0226DD98 001080e5
	pop      {r3, r4, r5, pc}         ; 0226DD9C 3880bde8
	.word    0x02173614          ; 0226DDA0
	.word    0x02278364          ; 0226DDA4


NetStepWlB::
; References strings: "wlStep=%d"
; arm at 0x0226DDA8, 0x578 bytes, class: format
; calls: Sub_0226AFE8, Sub_02269FF0, Sub_0226A11C, NetSub_02270A84, Sub_02266FA8, Sub_02266F0C, Sub_02266FFC, Sub_02267038 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0226DDA8 f04f2de9
	sub      sp, sp, #0x14            ; 0226DDAC 14d04de2
	; ptr 0x022747E4
	ldr      r1, [pc, #0x538]         ; 0226DDB0 38159fe5
	add      sb, sp, #8               ; 0226DDB4 08908de2
	mov      sl, r0                   ; 0226DDB8 00a0a0e1
	ldm      r1, {r0, r1, r2}         ; 0226DDBC 070091e8
	stm      sb, {r0, r1, r2}         ; 0226DDC0 070089e8
	mov      fp, #0                   ; 0226DDC4 00b0a0e3
	ldr      r3, [sl, #0x1c]          ; 0226DDC8 1c309ae5
	; string "wlStep=%d"
	ldr      r2, [pc, #0x520]         ; 0226DDCC 20259fe5
	mov      r0, fp                   ; 0226DDD0 0b00a0e1
	mov      r1, #0x14                ; 0226DDD4 1410a0e3
	mov      r7, #3                   ; 0226DDD8 0370a0e3
	mov      r4, #2                   ; 0226DDDC 0240a0e3
	mov      r8, #1                   ; 0226DDE0 0180a0e3
	bl       Thunk_0207B40C           ; 0226DDE4 8835f8eb
	ldr      r0, [sl, #0x1c]          ; 0226DDE8 1c009ae5
	ldr      r6, [pc, #0x504]         ; 0226DDEC 04659fe5
	cmp      r0, r6                   ; 0226DDF0 060050e1
	bgt      .loc_0226DE74            ; 0226DDF4 1e0000ca
	bge      .loc_0226E128            ; 0226DDF8 ca0000aa
	ldr      r5, [pc, #0x4f8]         ; 0226DDFC f8549fe5
	cmp      r0, r5                   ; 0226DE00 050050e1
	bgt      .loc_0226DE34            ; 0226DE04 0a0000ca
	bge      .loc_0226E25C            ; 0226DE08 130100aa
	cmp      r0, #0xa                 ; 0226DE0C 0a0050e3
	bgt      .loc_0226DE24            ; 0226DE10 030000ca
	bge      .loc_0226DFFC            ; 0226DE14 780000aa
	cmp      r0, #0                   ; 0226DE18 000050e3
	beq      .loc_0226DEE8            ; 0226DE1C 3100000a
	b        .loc_0226E2E4            ; 0226DE20 2f0100ea
.loc_0226DE24:
	sub      r1, r5, #0xa             ; 0226DE24 0a1045e2
	cmp      r0, r1                   ; 0226DE28 010050e1
	beq      .loc_0226E240            ; 0226DE2C 0301000a
	b        .loc_0226E2E4            ; 0226DE30 2b0100ea
.loc_0226DE34:
	add      r1, r5, #0x3e8           ; 0226DE34 fa1f85e2
	cmp      r0, r1                   ; 0226DE38 010050e1
	bgt      .loc_0226DE54            ; 0226DE3C 040000ca
	bge      .loc_0226E070            ; 0226DE40 8a0000aa
	ldr      r4, [pc, #0x4b4]         ; 0226DE44 b4449fe5
	cmp      r0, r4                   ; 0226DE48 040050e1
	beq      .loc_0226E050            ; 0226DE4C 7f00000a
	b        .loc_0226E2E4            ; 0226DE50 230100ea
.loc_0226DE54:
	cmp      r0, #0x1f40              ; 0226DE54 7d0d50e3
	bgt      .loc_0226DE64            ; 0226DE58 010000ca
	beq      .loc_0226E0A8            ; 0226DE5C 9100000a
	b        .loc_0226E2E4            ; 0226DE60 1f0100ea
.loc_0226DE64:
	add      r1, r5, #0x7d0           ; 0226DE64 7d1e85e2
	cmp      r0, r1                   ; 0226DE68 010050e1
	beq      .loc_0226E114            ; 0226DE6C a800000a
	b        .loc_0226E2E4            ; 0226DE70 1b0100ea
.loc_0226DE74:
	ldr      r4, [pc, #0x488]         ; 0226DE74 88449fe5
	cmp      r0, r4                   ; 0226DE78 040050e1
	bgt      .loc_0226DEB4            ; 0226DE7C 0c0000ca
	bge      .loc_0226E1B0            ; 0226DE80 ca0000aa
	add      r1, r6, #0x14            ; 0226DE84 141086e2
	cmp      r0, r1                   ; 0226DE88 010050e1
	bgt      .loc_0226DEA4            ; 0226DE8C 040000ca
	bge      .loc_0226E2E4            ; 0226DE90 130100aa
	sub      r1, r4, #0x384           ; 0226DE94 e11f44e2
	cmp      r0, r1                   ; 0226DE98 010050e1
	beq      .loc_0226E15C            ; 0226DE9C ae00000a
	b        .loc_0226E2E4            ; 0226DEA0 0f0100ea
.loc_0226DEA4:
	sub      r1, r4, #0xa             ; 0226DEA4 0a1044e2
	cmp      r0, r1                   ; 0226DEA8 010050e1
	beq      .loc_0226E174            ; 0226DEAC b000000a
	b        .loc_0226E2E4            ; 0226DEB0 0b0100ea
.loc_0226DEB4:
	add      r1, r4, #0x14            ; 0226DEB4 141084e2
	cmp      r0, r1                   ; 0226DEB8 010050e1
	bgt      .loc_0226DED4            ; 0226DEBC 040000ca
	bge      .loc_0226E20C            ; 0226DEC0 d10000aa
	add      r1, r4, #0xa             ; 0226DEC4 0a1084e2
	cmp      r0, r1                   ; 0226DEC8 010050e1
	beq      .loc_0226E1D0            ; 0226DECC bf00000a
	b        .loc_0226E2E4            ; 0226DED0 030100ea
.loc_0226DED4:
	ldr      r4, [pc, #0x42c]         ; 0226DED4 2c449fe5
	cmp      r0, r4                   ; 0226DED8 040050e1
	bgt      .loc_0226E2E4            ; 0226DEDC 000100ca
	beq      .loc_0226E2A8            ; 0226DEE0 f000000a
	b        .loc_0226E2E4            ; 0226DEE4 fe0000ea
.loc_0226DEE8:
	mov      r0, sb                   ; 0226DEE8 0900a0e1
	mov      r1, sb                   ; 0226DEEC 0910a0e1
	bl       Sub_021061D0             ; 0226DEF0 b660faeb
	ldr      r1, [sl, #0x30]          ; 0226DEF4 30109ae5
	str      r0, [sl, #0x20]          ; 0226DEF8 20008ae5
	cmp      r1, #6                   ; 0226DEFC 060051e3
	bne      .loc_0226DF24            ; 0226DF00 0700001a
	mov      r0, r8                   ; 0226DF04 0800a0e1
	; ptr 0x02274784
	ldr      r1, [pc, #0x3fc]         ; 0226DF08 fc139fe5
	mov      r3, r0                   ; 0226DF0C 0030a0e1
	str      fp, [sp]                 ; 0226DF10 00b08de5
	mov      r2, r7                   ; 0226DF14 0720a0e1
	bl       Sub_020DFEAC             ; 0226DF18 e3c7f9eb
	str      r0, [sl, #0x44]          ; 0226DF1C 44008ae5
	b        .loc_0226DFA4            ; 0226DF20 1f0000ea
.loc_0226DF24:
	; ptr 0x022747B4
	ldr      r1, [pc, #0x3e4]         ; 0226DF24 e4139fe5
	mov      r0, r8                   ; 0226DF28 0800a0e1
	mov      r2, r7                   ; 0226DF2C 0720a0e1
	mov      r3, r8                   ; 0226DF30 0830a0e1
	str      fp, [sp]                 ; 0226DF34 00b08de5
	bl       Sub_020DFEAC             ; 0226DF38 dbc7f9eb
	str      r0, [sl, #0x44]          ; 0226DF3C 44008ae5
	sub      r4, r7, #4               ; 0226DF40 044047e2
	ldr      r0, [sl, #0x2c]          ; 0226DF44 2c009ae5
	mov      r1, r4                   ; 0226DF48 0410a0e1
	bl       Sub_0226AFE8             ; 0226DF4C 25f4ffeb
	movs     r2, r0                   ; 0226DF50 0020b0e1
	ldr      r0, [sl, #0x44]          ; 0226DF54 44009ae5
	mov      r1, r8                   ; 0226DF58 0810a0e1
	bpl      .loc_0226DF6C            ; 0226DF5C 0200005a
	mov      r2, fp                   ; 0226DF60 0b20a0e1
	bl       Sub_020E01E0             ; 0226DF64 9dc8f9eb
	b        .loc_0226DF74            ; 0226DF68 010000ea
.loc_0226DF6C:
	mov      r3, r4                   ; 0226DF6C 0430a0e1
	bl       Sub_020E0288             ; 0226DF70 c4c8f9eb
.loc_0226DF74:
	ldr      r0, [sl, #0x2c]          ; 0226DF74 2c009ae5
	ldr      r1, [sl, #0x30]          ; 0226DF78 30109ae5
	bl       Sub_0226AFE8             ; 0226DF7C 19f4ffeb
	movs     r2, r0                   ; 0226DF80 0020b0e1
	mov      r1, #2                   ; 0226DF84 0210a0e3
	ldr      r0, [sl, #0x44]          ; 0226DF88 44009ae5
	bpl      .loc_0226DF9C            ; 0226DF8C 0200005a
	mov      r2, #0                   ; 0226DF90 0020a0e3
	bl       Sub_020E01E0             ; 0226DF94 91c8f9eb
	b        .loc_0226DFA4            ; 0226DF98 010000ea
.loc_0226DF9C:
	sub      r3, r1, #3               ; 0226DF9C 033041e2
	bl       Sub_020E0288             ; 0226DFA0 b8c8f9eb
.loc_0226DFA4:
	sub      r4, r8, #2               ; 0226DFA4 024048e2
	mov      r5, #0                   ; 0226DFA8 0050a0e3
	str      r5, [sp]                 ; 0226DFAC 00508de5
	mov      r0, r8                   ; 0226DFB0 0800a0e1
	mov      r1, r4                   ; 0226DFB4 0410a0e1
	mov      r2, r4                   ; 0226DFB8 0420a0e1
	mov      r3, #0xf                 ; 0226DFBC 0f30a0e3
	str      r5, [sp, #4]             ; 0226DFC0 04508de5
	bl       Sub_02269FF0             ; 0226DFC4 09f0ffeb
	mov      r0, r8                   ; 0226DFC8 0800a0e1
	bl       Sub_0226A11C             ; 0226DFCC 52f0ffeb
	mov      r0, r5                   ; 0226DFD0 0500a0e1
	bl       NetSub_02270A84          ; 0226DFD4 aa0a00eb
	mov      r0, #0x1e                ; 0226DFD8 1e00a0e3
	str      r0, [sl, #0x50]          ; 0226DFDC 50008ae5
	mov      r3, r4                   ; 0226DFE0 0430a0e1
	mov      r0, #3                   ; 0226DFE4 0300a0e3
	mov      r1, r5                   ; 0226DFE8 0510a0e1
	mov      r2, r5                   ; 0226DFEC 0520a0e1
	bl       ScreenEffectStart        ; 0226DFF0 fd2df8eb
	mov      r0, #0xa                 ; 0226DFF4 0a00a0e3
	b        .loc_0226E2E0            ; 0226DFF8 b80000ea
.loc_0226DFFC:
	mov      r0, r7                   ; 0226DFFC 0700a0e1
	bl       ScreenEffectIsIdle       ; 0226E000 462ef8eb
	cmp      r0, #0                   ; 0226E004 000050e3
	beq      .loc_0226E2E4            ; 0226E008 b500000a
	ldr      r0, [sl, #0x50]          ; 0226E00C 50009ae5
	sub      r0, r0, #1               ; 0226E010 010040e2
	str      r0, [sl, #0x50]          ; 0226E014 50008ae5
	cmp      r0, #0                   ; 0226E018 000050e3
	bgt      .loc_0226E2E4            ; 0226E01C b00000ca
	mov      r0, #0x69                ; 0226E020 6900a0e3
	bl       EventFlagTest            ; 0226E024 2cfcf8eb
	cmp      r0, #0                   ; 0226E028 000050e3
	addne    r0, r6, #0x384           ; 0226E02C e10f8612
	strne    r0, [sl, #0x1c]          ; 0226E030 1c008a15
	bne      .loc_0226E2E4            ; 0226E034 aa00001a
	bl       Sub_02266FA8             ; 0226E038 dae3ffeb
	cmp      r0, #0                   ; 0226E03C 000050e3
	movne    r0, #0x1f40              ; 0226E040 7d0da013
	strne    r0, [sl, #0x1c]          ; 0226E044 1c008a15
	ldreq    r0, [pc, #0x2b0]         ; 0226E048 b0029f05
	b        .loc_0226E238            ; 0226E04C 790000ea
.loc_0226E050:
	bl       Sub_02266F0C             ; 0226E050 ade3ffeb
	cmp      r0, #0                   ; 0226E054 000050e3
	bne      .loc_0226E2E4            ; 0226E058 a100001a
	mov      r0, r8                   ; 0226E05C 0800a0e1
	bl       Sub_02266FFC             ; 0226E060 e5e3ffeb
	cmp      r0, #0                   ; 0226E064 000050e3
	addne    r0, r4, #0xa             ; 0226E068 0a008412
	b        .loc_0226E120            ; 0226E06C 2b0000ea
.loc_0226E070:
	bl       Sub_02266FA8             ; 0226E070 cce3ffeb
	cmp      r0, #0                   ; 0226E074 000050e3
	movne    r0, #0x1f40              ; 0226E078 7d0da013
	strne    r0, [sl, #0x1c]          ; 0226E07C 1c008a15
	bne      .loc_0226E2E4            ; 0226E080 9700001a
	bl       Sub_02266F0C             ; 0226E084 a0e3ffeb
	cmp      r0, #0                   ; 0226E088 000050e3
	bne      .loc_0226E2E4            ; 0226E08C 9400001a
	bl       Sub_02267038             ; 0226E090 e8e3ffeb
	cmp      r0, #1                   ; 0226E094 010050e3
	bne      .loc_0226E2E4            ; 0226E098 9100001a
	bl       Sub_02267054             ; 0226E09C ece3ffeb
	add      r0, r6, #0x384           ; 0226E0A0 e10f86e2
	b        .loc_0226E2E0            ; 0226E0A4 8d0000ea
.loc_0226E0A8:
	mov      r0, r8                   ; 0226E0A8 0800a0e1
	bl       NetSub_02266DAC          ; 0226E0AC 3ee3ffeb
	cmp      r0, #1                   ; 0226E0B0 010050e3
	bne      .loc_0226E0CC            ; 0226E0B4 0400001a
	mov      r1, fp                   ; 0226E0B8 0b10a0e1
	mov      r0, r4                   ; 0226E0BC 0400a0e1
	bl       NetSub_02266C1C          ; 0226E0C0 d5e2ffeb
	str      r6, [sl, #0x1c]          ; 0226E0C4 1c608ae5
	b        .loc_0226E2E4            ; 0226E0C8 850000ea
.loc_0226E0CC:
	bl       Sub_02111110             ; 0226E0CC 0f8cfaeb
	; ptr 0x02274780
	ldr      r0, [pc, #0x23c]         ; 0226E0D0 3c029fe5
	bl       Sub_02111140             ; 0226E0D4 198cfaeb
	mov      r0, #0x3c                ; 0226E0D8 3c00a0e3
	bl       Thunk_02111190           ; 0226E0DC 2b8cfaeb
	mov      r0, #0x1e                ; 0226E0E0 1e00a0e3
	bl       Sub_0226AE7C             ; 0226E0E4 64f3ffeb
	str      r0, [sp]                 ; 0226E0E8 00008de5
	mov      r0, fp                   ; 0226E0EC 0b00a0e1
	mov      r1, fp                   ; 0226E0F0 0b10a0e1
	mov      r2, fp                   ; 0226E0F4 0b20a0e1
	add      r3, r8, #0x500           ; 0226E0F8 053c88e2
	bl       Sub_021111B0             ; 0226E0FC 2b8cfaeb
	ldr      r0, [sl, #0x30]          ; 0226E100 30009ae5
	cmp      r0, #6                   ; 0226E104 060050e3
	streq    r8, [sl, #0x64]          ; 0226E108 64808a05
	ldr      r0, [pc, #0x204]         ; 0226E10C 04029fe5
	b        .loc_0226E2E0            ; 0226E110 720000ea
.loc_0226E114:
	bl       Sub_02111304             ; 0226E114 7a8cfaeb
	cmp      r0, #0                   ; 0226E118 000050e3
	addne    r0, r6, #0x384           ; 0226E11C e10f8612
.loc_0226E120:
	strne    r0, [sl, #0x1c]          ; 0226E120 1c008a15
	b        .loc_0226E2E4            ; 0226E124 6e0000ea
.loc_0226E128:
	bl       Sub_02111110             ; 0226E128 f88bfaeb
	; ptr 0x02274780
	ldr      r0, [pc, #0x1e0]         ; 0226E12C e0019fe5
	bl       Sub_02111140             ; 0226E130 028cfaeb
	mov      r0, #0x15                ; 0226E134 1500a0e3
	bl       Sub_0226AE7C             ; 0226E138 4ff3ffeb
	str      r0, [sp]                 ; 0226E13C 00008de5
	mov      r0, fp                   ; 0226E140 0b00a0e1
	mov      r1, fp                   ; 0226E144 0b10a0e1
	mov      r2, fp                   ; 0226E148 0b20a0e1
	mov      r3, #0x100               ; 0226E14C 013ca0e3
	bl       Sub_021111B0             ; 0226E150 168cfaeb
	add      r0, r6, #0xa             ; 0226E154 0a0086e2
	b        .loc_0226E2E0            ; 0226E158 600000ea
.loc_0226E15C:
	bl       NetSub_02266C5C          ; 0226E15C bee2ffeb
	cmp      r0, #0                   ; 0226E160 000050e3
	bne      .loc_0226E2E4            ; 0226E164 5e00001a
	bl       Sub_0226A0C4             ; 0226E168 d5efffeb
	add      r0, r6, #0x14            ; 0226E16C 140086e2
	b        .loc_0226E2E0            ; 0226E170 5a0000ea
.loc_0226E174:
	bl       Sub_02111110             ; 0226E174 e58bfaeb
	; ptr 0x02274780
	ldr      r0, [pc, #0x194]         ; 0226E178 94019fe5
	bl       Sub_02111140             ; 0226E17C ef8bfaeb
	mov      r0, #0x3c                ; 0226E180 3c00a0e3
	bl       Thunk_02111190           ; 0226E184 018cfaeb
	mov      r0, #0x1d                ; 0226E188 1d00a0e3
	bl       Sub_0226AE7C             ; 0226E18C 3af3ffeb
	str      r0, [sp]                 ; 0226E190 00008de5
	mov      r0, fp                   ; 0226E194 0b00a0e1
	mov      r1, fp                   ; 0226E198 0b10a0e1
	mov      r2, fp                   ; 0226E19C 0b20a0e1
	mov      r3, fp                   ; 0226E1A0 0b30a0e1
	bl       Sub_021111B0             ; 0226E1A4 018cfaeb
	str      r4, [sl, #0x1c]          ; 0226E1A8 1c408ae5
	b        .loc_0226E2E4            ; 0226E1AC 4c0000ea
.loc_0226E1B0:
	bl       Sub_02111348             ; 0226E1B0 648cfaeb
	cmp      r0, #0                   ; 0226E1B4 000050e3
	bne      .loc_0226E2E4            ; 0226E1B8 4900001a
	mov      r1, fp                   ; 0226E1BC 0b10a0e1
	mov      r0, #2                   ; 0226E1C0 0200a0e3
	bl       NetSub_02266C1C          ; 0226E1C4 94e2ffeb
	add      r0, r4, #0xa             ; 0226E1C8 0a0084e2
	b        .loc_0226E2E0            ; 0226E1CC 430000ea
.loc_0226E1D0:
	bl       NetSub_02266C5C          ; 0226E1D0 a1e2ffeb
	cmp      r0, #0xe                 ; 0226E1D4 0e0050e3
	bne      .loc_0226E1EC            ; 0226E1D8 0300001a
	mov      r1, fp                   ; 0226E1DC 0b10a0e1
	mov      r0, #2                   ; 0226E1E0 0200a0e3
	bl       NetSub_02266C1C          ; 0226E1E4 8ce2ffeb
	b        .loc_0226E2E4            ; 0226E1E8 3d0000ea
.loc_0226E1EC:
	bl       NetSub_02266C5C          ; 0226E1EC 9ae2ffeb
	cmp      r0, #0                   ; 0226E1F0 000050e3
	bne      .loc_0226E2E4            ; 0226E1F4 3a00001a
	bl       Sub_0226A0C4             ; 0226E1F8 b1efffeb
	add      r0, r4, #0x14            ; 0226E1FC 140084e2
	mov      r1, #0x1e                ; 0226E200 1e10a0e3
	str      r1, [sl, #0x50]          ; 0226E204 50108ae5
	b        .loc_0226E2E0            ; 0226E208 340000ea
.loc_0226E20C:
	ldr      r0, [sl, #0x50]          ; 0226E20C 50009ae5
	subs     r0, r0, #1               ; 0226E210 010050e2
	str      r0, [sl, #0x50]          ; 0226E214 50008ae5
	bpl      .loc_0226E2E4            ; 0226E218 3100005a
	bl       Sub_0211129C             ; 0226E21C 1e8cfaeb
	mov      r0, #0x69                ; 0226E220 6900a0e3
	bl       EventFlagTest            ; 0226E224 acfbf8eb
	cmp      r0, #0                   ; 0226E228 000050e3
	ldrne    r0, [pc, #0xd4]          ; 0226E22C d4009f15
	strne    r0, [sl, #0x1c]          ; 0226E230 1c008a15
	ldreq    r0, [pc, #0xe0]          ; 0226E234 e0009f05
.loc_0226E238:
	streq    r0, [sl, #0x1c]          ; 0226E238 1c008a05
	b        .loc_0226E2E4            ; 0226E23C 280000ea
.loc_0226E240:
	mov      r1, r8                   ; 0226E240 0810a0e1
	mov      r2, fp                   ; 0226E244 0b20a0e1
	sub      r3, r1, #2               ; 0226E248 023041e2
	mov      r0, r7                   ; 0226E24C 0700a0e1
	bl       ScreenEffectStart        ; 0226E250 652df8eb
	str      r5, [sl, #0x1c]          ; 0226E254 1c508ae5
	b        .loc_0226E2E4            ; 0226E258 210000ea
.loc_0226E25C:
	mov      r0, r7                   ; 0226E25C 0700a0e1
	bl       ScreenEffectIsIdle       ; 0226E260 ae2df8eb
	cmp      r0, #0                   ; 0226E264 000050e3
	beq      .loc_0226E2E4            ; 0226E268 1d00000a
	ldr      r0, [sl, #0x44]          ; 0226E26C 44009ae5
	cmp      r0, #0                   ; 0226E270 000050e3
	blt      .loc_0226E284            ; 0226E274 020000ba
	bl       Sub_020DFFD8             ; 0226E278 56c7f9eb
	sub      r0, r7, #4               ; 0226E27C 040047e2
	str      r0, [sl, #0x44]          ; 0226E280 44008ae5
.loc_0226E284:
	ldr      r0, [sl, #0x64]          ; 0226E284 64009ae5
	str      r8, [sl, #0x34]          ; 0226E288 34808ae5
	cmp      r0, #0                   ; 0226E28C 000050e3
	ldr      r0, [sl, #0x20]          ; 0226E290 20009ae5
	strne    r4, [sl, #0x34]          ; 0226E294 34408a15
	bl       Sub_02106358             ; 0226E298 2e60faeb
	mov      r0, sl                   ; 0226E29C 0a00a0e1
	bl       TaskDelete               ; 0226E2A0 9c2bf8eb
	b        .loc_0226E2E4            ; 0226E2A4 0e0000ea
.loc_0226E2A8:
	bl       Sub_02111110             ; 0226E2A8 988bfaeb
	; ptr 0x02274780
	ldr      r0, [pc, #0x60]          ; 0226E2AC 60009fe5
	bl       Sub_02111140             ; 0226E2B0 a28bfaeb
	mov      r0, fp                   ; 0226E2B4 0b00a0e1
	bl       SaveSub_021111A0         ; 0226E2B8 b88bfaeb
	mov      r0, #0x2a                ; 0226E2BC 2a00a0e3
	bl       MsgGetStringBank7        ; 0226E2C0 6b60faeb
	str      r0, [sp]                 ; 0226E2C4 00008de5
	mov      r0, fp                   ; 0226E2C8 0b00a0e1
	mov      r1, fp                   ; 0226E2CC 0b10a0e1
	mov      r2, fp                   ; 0226E2D0 0b20a0e1
	mov      r3, #0x100               ; 0226E2D4 013ca0e3
	bl       Sub_021111B0             ; 0226E2D8 b48bfaeb
	add      r0, r4, #0x64            ; 0226E2DC 640084e2
.loc_0226E2E0:
	str      r0, [sl, #0x1c]          ; 0226E2E0 1c008ae5
.loc_0226E2E4:
	mov      r0, #1                   ; 0226E2E4 0100a0e3
	add      sp, sp, #0x14            ; 0226E2E8 14d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0226E2EC f08fbde8
	.word    0x022747E4          ; 0226E2F0
	; ptr to string "wlStep=%d"
	.word    0x02275934          ; 0226E2F4
	.word    0x00001FA4          ; 0226E2F8
	.word    0x0000177A          ; 0226E2FC
	.word    0x00001B58          ; 0226E300
	.word    0x00002332          ; 0226E304
	.word    0x00002710          ; 0226E308
	.word    0x02274784          ; 0226E30C
	.word    0x022747B4          ; 0226E310
	.word    0x02274780          ; 0226E314
	.word    0x00001F4A          ; 0226E318
	.word    0x00001770          ; 0226E31C


Sub_0226E320::
; Leaf function (calls nothing)
; arm at 0x0226E320, 0xB0 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0226E320 f8432de9
	ldr      r4, [pc, #0x98]          ; 0226E324 98409fe5
	mov      sb, r0                   ; 0226E328 0090a0e1
	ldr      r0, [r4]                 ; 0226E32C 000094e5
	mov      r8, r1                   ; 0226E330 0180a0e1
	cmp      r0, #0                   ; 0226E334 000050e3
	mov      r7, r2                   ; 0226E338 0270a0e1
	mov      r6, r3                   ; 0226E33C 0360a0e1
	movne    r0, #0                   ; 0226E340 0000a013
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226E344 f883bd18
	; func pointer
	ldr      r0, [pc, #0x78]          ; 0226E348 78009fe5
	; func pointer
	ldr      r1, [pc, #0x78]          ; 0226E34C 78109fe5
	mov      r2, #0x200               ; 0226E350 022ca0e3
	bl       CacheMpu_02079040        ; 0226E354 392bf8eb
	mov      r5, r0                   ; 0226E358 0050a0e1
	ldr      r1, [r5, #0x14]          ; 0226E35C 141095e5
	mov      r0, #0xe                 ; 0226E360 0e00a0e3
	str      r1, [r4]                 ; 0226E364 001084e5
	bl       ModeChange               ; 0226E368 e755f8eb
	mov      r4, #1                   ; 0226E36C 0140a0e3
	str      r4, [r5, #0x28]          ; 0226E370 284085e5
	str      r8, [r5, #0x34]          ; 0226E374 348085e5
	str      r7, [r5, #0x38]          ; 0226E378 387085e5
	mov      r7, #0                   ; 0226E37C 0070a0e3
	ldr      r0, [sp, #0x20]          ; 0226E380 20009de5
	str      r6, [r5, #0x2c]          ; 0226E384 2c6085e5
	str      r0, [r5, #0x30]          ; 0226E388 300085e5
	str      r7, [r5, #0x3c]          ; 0226E38C 3c7085e5
	str      sb, [r5, #0x40]          ; 0226E390 409085e5
	str      r7, [sb]                 ; 0226E394 007089e5
	sub      r6, r7, #1               ; 0226E398 016047e2
	str      r6, [r5, #0x58]          ; 0226E39C 586085e5
	bl       Sub_020AD398             ; 0226E3A0 fcfbf8eb
	str      r0, [r5, #0x5c]          ; 0226E3A4 5c0085e5
	str      r7, [r5, #0x20]          ; 0226E3A8 207085e5
	str      r7, [r5, #0x1c]          ; 0226E3AC 1c7085e5
	str      r6, [r5, #0x50]          ; 0226E3B0 506085e5
	str      r6, [r5, #0x54]          ; 0226E3B4 546085e5
	mov      r0, r4                   ; 0226E3B8 0400a0e1
	str      r7, [r5, #0x60]          ; 0226E3BC 607085e5
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226E3C0 f883bde8
	.word    0x02278368          ; 0226E3C4
	; func pointer -> Format_0226E470
	.word    0x0226E470          ; 0226E3C8
	; func pointer -> Sub_0226E480
	.word    0x0226E480          ; 0226E3CC


Sub_0226E3D0::
; Leaf function (calls nothing)
; arm at 0x0226E3D0, 0xA0 bytes
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0226E3D0 f0412de9
	ldr      r8, [pc, #0x88]          ; 0226E3D4 88809fe5
	mov      r7, r0                   ; 0226E3D8 0070a0e1
	ldr      r0, [r8]                 ; 0226E3DC 000098e5
	mov      r6, r1                   ; 0226E3E0 0160a0e1
	cmp      r0, #0                   ; 0226E3E4 000050e3
	mov      r5, r2                   ; 0226E3E8 0250a0e1
	movne    r0, #0                   ; 0226E3EC 0000a013
	popne    {r4, r5, r6, r7, r8, pc} ; 0226E3F0 f081bd18
	; func pointer
	ldr      r0, [pc, #0x6c]          ; 0226E3F4 6c009fe5
	; func pointer
	ldr      r1, [pc, #0x6c]          ; 0226E3F8 6c109fe5
	mov      r2, #0x200               ; 0226E3FC 022ca0e3
	bl       CacheMpu_02079040        ; 0226E400 0e2bf8eb
	mov      r4, r0                   ; 0226E404 0040a0e1
	ldr      r1, [r4, #0x14]          ; 0226E408 141094e5
	mov      r0, #0xe                 ; 0226E40C 0e00a0e3
	str      r1, [r8]                 ; 0226E410 001088e5
	bl       ModeChange               ; 0226E414 bc55f8eb
	mov      r8, #0                   ; 0226E418 0080a0e3
	str      r8, [r4, #0x28]          ; 0226E41C 288084e5
	str      r6, [r4, #0x34]          ; 0226E420 346084e5
	str      r5, [r4, #0x38]          ; 0226E424 385084e5
	str      r8, [r4, #0x2c]          ; 0226E428 2c8084e5
	str      r8, [r4, #0x30]          ; 0226E42C 308084e5
	str      r8, [r4, #0x3c]          ; 0226E430 3c8084e5
	str      r7, [r4, #0x40]          ; 0226E434 407084e5
	str      r8, [r7]                 ; 0226E438 008087e5
	sub      r5, r8, #1               ; 0226E43C 015048e2
	str      r5, [r4, #0x58]          ; 0226E440 585084e5
	bl       Sub_020AD398             ; 0226E444 d3fbf8eb
	str      r0, [r4, #0x5c]          ; 0226E448 5c0084e5
	str      r8, [r4, #0x20]          ; 0226E44C 208084e5
	str      r8, [r4, #0x1c]          ; 0226E450 1c8084e5
	str      r5, [r4, #0x50]          ; 0226E454 505084e5
	str      r5, [r4, #0x54]          ; 0226E458 545084e5
	mov      r0, #1                   ; 0226E45C 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0226E460 f081bde8
	.word    0x02278368          ; 0226E464
	; func pointer -> Format_0226E470
	.word    0x0226E470          ; 0226E468
	; func pointer -> Sub_0226E480
	.word    0x0226E480          ; 0226E46C


Format_0226E470::
; General logic (not yet identified)
; arm at 0x0226E470, 0x10 bytes, class: format
; calls: NetStepWf
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 0226E470 08402de9
	bl       TaskGetCurrent           ; 0226E474 312bf8eb
	bl       NetStepWf                ; 0226E478 c00000eb
	pop      {r3, pc}                 ; 0226E47C 0880bde8


Sub_0226E480::
; Leaf function (calls nothing)
; arm at 0x0226E480, 0x60 bytes
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226E480 38402de9
	bl       TaskGetCurrent           ; 0226E484 2d2bf8eb
	mov      r5, r0                   ; 0226E488 0050a0e1
	ldr      r0, [r5, #0x50]          ; 0226E48C 500095e5
	mvn      r4, #0                   ; 0226E490 0040e0e3
	cmp      r0, r4                   ; 0226E494 040050e1
	beq      .loc_0226E4A4            ; 0226E498 0100000a
	bl       Sub_020DFFD8             ; 0226E49C cdc6f9eb
	str      r4, [r5, #0x50]          ; 0226E4A0 504085e5
.loc_0226E4A4:
	ldr      r0, [r5, #0x54]          ; 0226E4A4 540095e5
	mvn      r4, #0                   ; 0226E4A8 0040e0e3
	cmp      r0, r4                   ; 0226E4AC 040050e1
	beq      .loc_0226E4BC            ; 0226E4B0 0100000a
	bl       Sub_020DFFD8             ; 0226E4B4 c7c6f9eb
	str      r4, [r5, #0x54]          ; 0226E4B8 544085e5
.loc_0226E4BC:
	bl       Display_02083B54         ; 0226E4BC a455f8eb
	ldr      r2, [r5, #0x3c]          ; 0226E4C0 3c2095e5
	ldr      r1, [r5, #0x40]          ; 0226E4C4 401095e5
	ldr      r0, [pc, #0xc]           ; 0226E4C8 0c009fe5
	str      r2, [r1]                 ; 0226E4CC 002081e5
	mov      r1, #0                   ; 0226E4D0 0010a0e3
	str      r1, [r0]                 ; 0226E4D4 001080e5
	pop      {r3, r4, r5, pc}         ; 0226E4D8 3880bde8
	.word    0x02278368          ; 0226E4DC


NetSub_0226E4E0::
; Leaf function (calls nothing)
; arm at 0x0226E4E0, 0x3C bytes
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226E4E0 38402de9
	mov      r5, r0                   ; 0226E4E4 0050a0e1
	mov      r4, r1                   ; 0226E4E8 0140a0e1
	bl       Sub_0211129C             ; 0226E4EC 6a8bfaeb
	bl       Sub_02111110             ; 0226E4F0 068bfaeb
	; ptr 0x02274950
	ldr      r0, [pc, #0x1c]          ; 0226E4F4 1c009fe5
	bl       Sub_02111140             ; 0226E4F8 108bfaeb
	str      r4, [sp]                 ; 0226E4FC 00408de5
	mov      r2, r5                   ; 0226E500 0520a0e1
	mov      r0, #0                   ; 0226E504 0000a0e3
	mov      r1, r0                   ; 0226E508 0010a0e1
	mov      r3, r0                   ; 0226E50C 0030a0e1
	bl       Sub_021111B0             ; 0226E510 268bfaeb
	pop      {r3, r4, r5, pc}         ; 0226E514 3880bde8
	.word    0x02274950          ; 0226E518


NetSub_0226E51C::
; Leaf function (calls nothing)
; arm at 0x0226E51C, 0x40 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226E51C 38402de9
	mov      r5, r0                   ; 0226E520 0050a0e1
	mov      r4, r1                   ; 0226E524 0140a0e1
	bl       Sub_0211129C             ; 0226E528 5b8bfaeb
	bl       Sub_02111110             ; 0226E52C f78afaeb
	; ptr 0x02274950
	ldr      r0, [pc, #0x1c]          ; 0226E530 1c009fe5
	bl       Sub_02111140             ; 0226E534 018bfaeb
	str      r4, [sp]                 ; 0226E538 00408de5
	mov      r2, r5                   ; 0226E53C 0520a0e1
	mov      r0, #0                   ; 0226E540 0000a0e3
	mov      r1, r0                   ; 0226E544 0010a0e1
	ldr      r3, [pc, #8]             ; 0226E548 08309fe5
	bl       Sub_021111B0             ; 0226E54C 178bfaeb
	pop      {r3, r4, r5, pc}         ; 0226E550 3880bde8
	.word    0x02274950          ; 0226E554
	.word    0x00000401          ; 0226E558


NetSub_0226E55C::
; Leaf function (calls nothing)
; arm at 0x0226E55C, 0x40 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226E55C 38402de9
	mov      r5, r0                   ; 0226E560 0050a0e1
	mov      r4, r1                   ; 0226E564 0140a0e1
	bl       Sub_0211129C             ; 0226E568 4b8bfaeb
	bl       Sub_02111110             ; 0226E56C e78afaeb
	; ptr 0x02274950
	ldr      r0, [pc, #0x1c]          ; 0226E570 1c009fe5
	bl       Sub_02111140             ; 0226E574 f18afaeb
	str      r4, [sp]                 ; 0226E578 00408de5
	mov      r2, r5                   ; 0226E57C 0520a0e1
	mov      r0, #0                   ; 0226E580 0000a0e3
	mov      r1, r0                   ; 0226E584 0010a0e1
	ldr      r3, [pc, #8]             ; 0226E588 08309fe5
	bl       Sub_021111B0             ; 0226E58C 078bfaeb
	pop      {r3, r4, r5, pc}         ; 0226E590 3880bde8
	.word    0x02274950          ; 0226E594
	.word    0x00000501          ; 0226E598


NetSub_0226E59C::
; Leaf function (calls nothing)
; arm at 0x0226E59C, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226E59C 38402de9
	mov      r5, r0                   ; 0226E5A0 0050a0e1
	mov      r4, r1                   ; 0226E5A4 0140a0e1
	bl       Sub_0211129C             ; 0226E5A8 3b8bfaeb
	bl       Sub_02111110             ; 0226E5AC d78afaeb
	; ptr 0x02274950
	ldr      r0, [pc, #0x24]          ; 0226E5B0 24009fe5
	bl       Sub_02111140             ; 0226E5B4 e18afaeb
	mov      r0, #0x3c                ; 0226E5B8 3c00a0e3
	bl       Thunk_02111190           ; 0226E5BC f38afaeb
	str      r4, [sp]                 ; 0226E5C0 00408de5
	mov      r2, r5                   ; 0226E5C4 0520a0e1
	mov      r0, #0                   ; 0226E5C8 0000a0e3
	mov      r1, r0                   ; 0226E5CC 0010a0e1
	mov      r3, #0x200               ; 0226E5D0 023ca0e3
	bl       Sub_021111B0             ; 0226E5D4 f58afaeb
	pop      {r3, r4, r5, pc}         ; 0226E5D8 3880bde8
	.word    0x02274950          ; 0226E5DC


NetSub_0226E5E0::
; General logic (not yet identified)
; arm at 0x0226E5E0, 0xF0 bytes
; calls: Sub_02266FA8, NetSub_02266FC4, NetSub_0227333C, Sub_0226AE7C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0226E5E0 f8432de9
	bl       Sub_0211129C             ; 0226E5E4 2c8bfaeb
	bl       Sub_02266FA8             ; 0226E5E8 6ee2ffeb
	mov      r7, r0                   ; 0226E5EC 0070a0e1
	bl       NetSub_02266FC4          ; 0226E5F0 73e2ffeb
	mov      r1, r0                   ; 0226E5F4 0010a0e1
	mov      r0, r7                   ; 0226E5F8 0700a0e1
	bl       NetSub_0227333C          ; 0226E5FC 4e1300eb
	rsb      r1, r7, #0               ; 0226E600 001067e2
	mov      r6, r0                   ; 0226E604 0060a0e1
	mov      r5, #0                   ; 0226E608 0050a0e3
	mov      sb, #1                   ; 0226E60C 0190a0e3
	mov      r8, #0x100               ; 0226E610 018ca0e3
	cmp      r6, #0x84                ; 0226E614 840056e3
	mov      r0, r5                   ; 0226E618 0500a0e1
	asr      r2, r1, #0x1f            ; 0226E61C c12fa0e1
	mov      r3, #5                   ; 0226E620 0530a0e3
	ldrne    r8, [pc, #0x9c]          ; 0226E624 9c809f15
	str      sb, [sp]                 ; 0226E628 00908de5
	bl       Sub_020A5168             ; 0226E62C cddaf8eb
	mov      r0, r6                   ; 0226E630 0600a0e1
	bl       Sub_0226AE7C             ; 0226E634 10f2ffeb
	mov      r1, #0xf0                ; 0226E638 f010a0e3
	bl       Sub_020EA074             ; 0226E63C 8ceef9eb
	mov      r4, r0                   ; 0226E640 0040a0e1
	bl       Sub_02111110             ; 0226E644 b18afaeb
	; ptr 0x02274950
	ldr      r0, [pc, #0x7c]          ; 0226E648 7c009fe5
	bl       Sub_02111140             ; 0226E64C bb8afaeb
	mov      r3, r8                   ; 0226E650 0830a0e1
	mov      r0, r5                   ; 0226E654 0500a0e1
	mov      r1, r5                   ; 0226E658 0510a0e1
	mov      r2, sb                   ; 0226E65C 0920a0e1
	str      r4, [sp]                 ; 0226E660 00408de5
	bl       Sub_021111B0             ; 0226E664 d18afaeb
	mov      r0, r4                   ; 0226E668 0400a0e1
	bl       Sub_020EA0D8             ; 0226E66C 99eef9eb
	cmp      r7, #0                   ; 0226E670 000057e3
	movgt    r0, r5                   ; 0226E674 0500a0c1
	popgt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226E678 f883bdc8
	cmp      r6, #0x7f                ; 0226E67C 7f0056e3
	moveq    r0, r5                   ; 0226E680 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226E684 f883bd08
	cmp      r6, #0x80                ; 0226E688 800056e3
	moveq    r0, r5                   ; 0226E68C 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226E690 f883bd08
	cmp      r6, #0x81                ; 0226E694 810056e3
	moveq    r0, r5                   ; 0226E698 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226E69C f883bd08
	cmp      r6, #0x82                ; 0226E6A0 820056e3
	moveq    r0, r5                   ; 0226E6A4 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226E6A8 f883bd08
	cmp      r6, #0x83                ; 0226E6AC 830056e3
	moveq    r0, r5                   ; 0226E6B0 0500a001
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226E6B4 f883bd08
	cmp      r6, #0x84                ; 0226E6B8 840056e3
	moveq    sb, #2                   ; 0226E6BC 0290a003
	mov      r0, sb                   ; 0226E6C0 0900a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0226E6C4 f883bde8
	.word    0x00000501          ; 0226E6C8
	.word    0x02274950          ; 0226E6CC


NetSub_0226E6D0::
; Leaf function (calls nothing)
; arm at 0x0226E6D0, 0xB0 bytes
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0226E6D0 f8402de9
	cmp      r2, #1                   ; 0226E6D4 010052e3
	mov      r7, r0                   ; 0226E6D8 0070a0e1
	mov      r6, r1                   ; 0226E6DC 0160a0e1
	movgt    r2, #1                   ; 0226E6E0 0120a0c3
	bgt      .loc_0226E6F0            ; 0226E6E4 010000ca
	cmp      r2, #0                   ; 0226E6E8 000052e3
	movlt    r2, #0                   ; 0226E6EC 0020a0b3
.loc_0226E6F0:
	mov      r5, #0                   ; 0226E6F0 0050a0e3
	sub      lr, r5, #1               ; 0226E6F4 01e045e2
	str      r5, [r7]                 ; 0226E6F8 005087e5
	stmib    r7, {r5, lr}             ; 0226E6FC 204087e9
	mov      r4, #1                   ; 0226E700 0140a0e3
	mov      ip, #2                   ; 0226E704 02c0a0e3
	mov      r1, #0x20                ; 0226E708 2010a0e3
	mov      r0, #4                   ; 0226E70C 0400a0e3
	strb     r5, [r7, #0xc]           ; 0226E710 0c50c7e5
	strb     r4, [r7, #0xd]           ; 0226E714 0d40c7e5
	strb     ip, [r7, #0xe]           ; 0226E718 0ec0c7e5
	str      r5, [r7, #0x10]          ; 0226E71C 105087e5
	str      r2, [r7, #0x14]          ; 0226E720 142087e5
	str      r3, [r7, #0x24]          ; 0226E724 243087e5
	str      r1, [r7, #0x28]          ; 0226E728 281087e5
	bl       Sub_0209ABDC             ; 0226E72C 2ab1f8eb
	ldr      r1, [sp, #0x18]          ; 0226E730 18109de5
	str      r0, [r7, #0x10]          ; 0226E734 100087e5
	cmp      r1, #0                   ; 0226E738 000051e3
	ldrne    r0, [r7, #0x28]          ; 0226E73C 28009715
	str      r5, [r7, #0x2c]          ; 0226E740 2c5087e5
	orrne    r0, r0, #0x10000         ; 0226E744 01088013
	strne    r4, [r7, #0x18]          ; 0226E748 18408715
	strne    r0, [r7, #0x28]          ; 0226E74C 28008715
	cmp      r6, #0                   ; 0226E750 000056e3
	pople    {r3, r4, r5, r6, r7, pc} ; 0226E754 f880bdd8
	cmp      r6, #6                   ; 0226E758 060056e3
	movgt    r6, #6                   ; 0226E75C 0660a0c3
	bgt      .loc_0226E76C            ; 0226E760 010000ca
	cmp      r6, #2                   ; 0226E764 020056e3
	movlt    r6, #2                   ; 0226E768 0260a0b3
.loc_0226E76C:
	ldr      r0, [r7, #0x28]          ; 0226E76C 280097e5
	strh     r6, [r7, #0x44]          ; 0226E770 b464c7e1
	orr      r0, r0, #0x8000000       ; 0226E774 020380e3
	str      r0, [r7, #0x28]          ; 0226E778 280087e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0226E77C f880bde8

