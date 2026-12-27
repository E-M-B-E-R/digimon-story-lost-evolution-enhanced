; format/format_020F58FC.s  0x020F58FC-0x020F7A8C  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


Format_020F58FC::
; References strings: "Evolve=%d"
; arm at 0x020F58FC, 0x460 bytes, class: format
; calls: TaskGetCurrent, Thunk_0207B40C, Sub_020F5D70, Sub_020F5F20, ScreenEffectIsIdle, Sub_020E2DB4, Thunk_020E2EF4, Sub_020F6008 ...
; called from 0 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020F58FC f0412de9
	sub      sp, sp, #0x50            ; 020F5900 50d04de2
	bl       TaskGetCurrent           ; 020F5904 0d0efeeb
	mov      r5, r0                   ; 020F5908 0050a0e1
	mov      r4, #0                   ; 020F590C 0040a0e3
	ldr      r3, [r5, #0x2c]          ; 020F5910 2c3095e5
	; string "Evolve=%d"
	ldr      r2, [pc, #0x434]         ; 020F5914 34249fe5
	mov      r0, r4                   ; 020F5918 0400a0e1
	mov      r1, #4                   ; 020F591C 0410a0e3
	bl       Thunk_0207B40C           ; 020F5920 b916feeb
	ldr      r1, [r5, #0x2c]          ; 020F5924 2c1095e5
	ldr      r6, [pc, #0x424]         ; 020F5928 24649fe5
	cmp      r1, r6                   ; 020F592C 060051e1
	bgt      .loc_020F595C            ; 020F5930 090000ca
	bge      .loc_020F59D0            ; 020F5934 250000aa
	cmp      r1, #0                   ; 020F5938 000051e3
	bgt      .loc_020F594C            ; 020F593C 020000ca
	beq      .loc_020F5990            ; 020F5940 1200000a
	add      sp, sp, #0x50            ; 020F5944 50d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020F5948 f081bde8
.loc_020F594C:
	cmp      r1, #0x3e8               ; 020F594C fa0f51e3
	beq      .loc_020F59B0            ; 020F5950 1600000a
	add      sp, sp, #0x50            ; 020F5954 50d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020F5958 f081bde8
.loc_020F595C:
	ldr      r6, [pc, #0x3f4]         ; 020F595C f4639fe5
	cmp      r1, r6                   ; 020F5960 060051e1
	bgt      .loc_020F597C            ; 020F5964 040000ca
	bge      .loc_020F5CE0            ; 020F5968 dc0000aa
	cmp      r1, #0x7d0               ; 020F596C 7d0e51e3
	beq      .loc_020F5CA4            ; 020F5970 cb00000a
	add      sp, sp, #0x50            ; 020F5974 50d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020F5978 f081bde8
.loc_020F597C:
	add      r0, r6, #0x64            ; 020F597C 640086e2
	cmp      r1, r0                   ; 020F5980 000051e1
	beq      .loc_020F5D18            ; 020F5984 e300000a
	add      sp, sp, #0x50            ; 020F5988 50d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020F598C f081bde8
.loc_020F5990:
	mov      r0, r5                   ; 020F5990 0500a0e1
	bl       Sub_020F5D70             ; 020F5994 f50000eb
	mov      r0, r5                   ; 020F5998 0500a0e1
	bl       Sub_020F5F20             ; 020F599C 5f0100eb
	mov      r0, #0x3e8               ; 020F59A0 fa0fa0e3
	add      sp, sp, #0x50            ; 020F59A4 50d08de2
	str      r0, [r5, #0x2c]          ; 020F59A8 2c0085e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020F59AC f081bde8
.loc_020F59B0:
	mov      r0, #3                   ; 020F59B0 0300a0e3
	bl       ScreenEffectIsIdle       ; 020F59B4 d90ffeeb
	cmp      r0, #0                   ; 020F59B8 000050e3
	addeq    sp, sp, #0x50            ; 020F59BC 50d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020F59C0 f081bd08
	mov      r0, r4                   ; 020F59C4 0400a0e1
	bl       Sub_020E2DB4             ; 020F59C8 f9b4ffeb
	str      r6, [r5, #0x2c]          ; 020F59CC 2c6085e5
.loc_020F59D0:
	bl       Thunk_020E2EF4           ; 020F59D0 47b5ffeb
	mov      r6, r0                   ; 020F59D4 0060a0e1
	ldr      r0, [r5, #0x24]          ; 020F59D8 240095e5
	ldr      r1, [r5, #0x28]          ; 020F59DC 281095e5
	bl       Sub_020F6008             ; 020F59E0 880100eb
	bl       Sub_020E3354             ; 020F59E4 5ab6ffeb
	cmp      r0, #0                   ; 020F59E8 000050e3
	ldr      r0, [r5, #0x20]          ; 020F59EC 200095e5
	beq      .loc_020F5A18            ; 020F59F0 0800000a
	tst      r0, #4                   ; 020F59F4 040010e3
	bne      .loc_020F5A3C            ; 020F59F8 0f00001a
	mov      r1, #0                   ; 020F59FC 0010a0e3
	ldr      r0, [r5, #0x48]          ; 020F5A00 480095e5
	mov      r2, r1                   ; 020F5A04 0120a0e1
	bl       Sub_020E01E0             ; 020F5A08 f4a9ffeb
	ldr      r0, [r5, #0x20]          ; 020F5A0C 200095e5
	orr      r0, r0, #4               ; 020F5A10 040080e3
	b        .loc_020F5A38            ; 020F5A14 070000ea
.loc_020F5A18:
	tst      r0, #4                   ; 020F5A18 040010e3
	beq      .loc_020F5A3C            ; 020F5A1C 0600000a
	ldr      r0, [r5, #0x48]          ; 020F5A20 480095e5
	mov      r1, #0                   ; 020F5A24 0010a0e3
	mov      r2, #1                   ; 020F5A28 0120a0e3
	bl       Sub_020E01E0             ; 020F5A2C eba9ffeb
	ldr      r0, [r5, #0x20]          ; 020F5A30 200095e5
	bic      r0, r0, #4               ; 020F5A34 0400c0e3
.loc_020F5A38:
	str      r0, [r5, #0x20]          ; 020F5A38 200085e5
.loc_020F5A3C:
	ldr      r0, [r5, #0x20]          ; 020F5A3C 200095e5
	tst      r0, #4                   ; 020F5A40 040010e3
	bne      .loc_020F5A8C            ; 020F5A44 1000001a
	bl       Thunk_0207B370           ; 020F5A48 4816feeb
	cmp      r0, #0                   ; 020F5A4C 000050e3
	beq      .loc_020F5A8C            ; 020F5A50 0d00000a
	bl       TouchGetX                ; 020F5A54 5516feeb
	mov      r7, r0                   ; 020F5A58 0070a0e1
	bl       TouchGetY                ; 020F5A5C 5716feeb
	mov      r3, r0                   ; 020F5A60 0030a0e1
	ldr      r0, [r5, #0x48]          ; 020F5A64 480095e5
	mov      r2, r7                   ; 020F5A68 0720a0e1
	mov      r1, #0                   ; 020F5A6C 0010a0e3
	bl       CacheMpu_020E00F0        ; 020F5A70 9ea9ffeb
	mvn      r1, #0                   ; 020F5A74 0010e0e3
	cmp      r0, r1                   ; 020F5A78 010050e1
	beq      .loc_020F5A8C            ; 020F5A7C 0200000a
	mov      r0, #2                   ; 020F5A80 0200a0e3
	sub      r6, r1, #1               ; 020F5A84 016041e2
	bl       SoundEffectPlay          ; 020F5A88 d159feeb
.loc_020F5A8C:
	bl       PadGetHeld               ; 020F5A8C 4712feeb
	tst      r0, #0xf0                ; 020F5A90 f00010e3
	bne      .loc_020F5ABC            ; 020F5A94 0800001a
	bl       Sub_020936E4             ; 020F5A98 1177feeb
	cmp      r0, #0                   ; 020F5A9C 000050e3
	bne      .loc_020F5ABC            ; 020F5AA0 0500001a
	bl       Sub_020EE21C             ; 020F5AA4 dce1ffeb
	cmp      r0, #0                   ; 020F5AA8 000050e3
	beq      .loc_020F5ABC            ; 020F5AAC 0200000a
	bl       Sub_020ECFF8             ; 020F5AB0 50ddffeb
	cmp      r0, #0                   ; 020F5AB4 000050e3
	bne      .loc_020F5AC4            ; 020F5AB8 0100001a
.loc_020F5ABC:
	str      r4, [r5, #0x50]          ; 020F5ABC 504085e5
	b        .loc_020F5AD4            ; 020F5AC0 030000ea
.loc_020F5AC4:
	ldr      r0, [r5, #0x50]          ; 020F5AC4 500095e5
	cmp      r0, #0xf                 ; 020F5AC8 0f0050e3
	addlt    r0, r0, #1               ; 020F5ACC 010080b2
	strlt    r0, [r5, #0x50]          ; 020F5AD0 500085b5
.loc_020F5AD4:
	cmn      r6, #3                   ; 020F5AD4 030076e3
	movne    r0, #0xf                 ; 020F5AD8 0f00a013
	strne    r0, [r5, #0x50]          ; 020F5ADC 50008515
	ldr      r0, [r5, #0x28]          ; 020F5AE0 280095e5
	cmp      r0, #0                   ; 020F5AE4 000050e3
	ble      .loc_020F5B2C            ; 020F5AE8 0f0000da
	ldr      r0, [r5, #0x50]          ; 020F5AEC 500095e5
	cmp      r0, #0xf                 ; 020F5AF0 0f0050e3
	bne      .loc_020F5B2C            ; 020F5AF4 0c00001a
	ldr      r1, [r5, #0x24]          ; 020F5AF8 241095e5
	ldr      r8, [r5, #0x3c]          ; 020F5AFC 3c8095e5
	ldr      r2, [r5, #0x40]          ; 020F5B00 402095e5
	ldm      r1, {r0, r1}             ; 020F5B04 030091e8
	cmp      r2, r1                   ; 020F5B08 010052e1
	cmpeq    r8, r0                   ; 020F5B0C 00005801
	beq      .loc_020F5B2C            ; 020F5B10 0500000a
	str      r0, [r5, #0x3c]          ; 020F5B14 3c0085e5
	str      r1, [r5, #0x40]          ; 020F5B18 401085e5
	bl       Sub_020EE33C             ; 020F5B1C 06e2ffeb
	ldr      r0, [r5, #0x3c]          ; 020F5B20 3c0095e5
	ldr      r1, [r5, #0x40]          ; 020F5B24 401095e5
	bl       Sub_020ED0C4             ; 020F5B28 65ddffeb
.loc_020F5B2C:
	cmn      r6, #3                   ; 020F5B2C 030076e3
	addeq    sp, sp, #0x50            ; 020F5B30 50d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020F5B34 f081bd08
	mov      r7, #1                   ; 020F5B38 0170a0e3
	mov      r0, r7                   ; 020F5B3C 0700a0e1
	bl       Sub_020E2DB4             ; 020F5B40 9bb4ffeb
	sub      r0, r7, #3               ; 020F5B44 030047e2
	cmp      r6, r0                   ; 020F5B48 000056e1
	ldreq    r0, [pc, #0x204]         ; 020F5B4C 04029f05
	streq    r7, [r5, #0x34]          ; 020F5B50 34708505
	addeq    sp, sp, #0x50            ; 020F5B54 50d08d02
	streq    r0, [r5, #0x2c]          ; 020F5B58 2c008505
	popeq    {r4, r5, r6, r7, r8, pc} ; 020F5B5C f081bd08
	ldr      r1, [r5, #0x24]          ; 020F5B60 241095e5
	ldm      r1, {r0, r1}             ; 020F5B64 030091e8
	bl       DigimonFindByUid         ; 020F5B68 cfe0feeb
	bl       Sub_020F57E8             ; 020F5B6C 1dffffeb
	movs     r6, r0                   ; 020F5B70 0060b0e1
	moveq    r1, #2                   ; 020F5B74 0210a003
	ldreq    r0, [pc, #0x1d8]         ; 020F5B78 d8019f05
	streq    r1, [r5, #0x34]          ; 020F5B7C 34108505
	addeq    sp, sp, #0x50            ; 020F5B80 50d08d02
	streq    r0, [r5, #0x2c]          ; 020F5B84 2c008505
	popeq    {r4, r5, r6, r7, r8, pc} ; 020F5B88 f081bd08
	mov      r0, #0                   ; 020F5B8C 0000a0e3
	str      r0, [sp]                 ; 020F5B90 00008de5
	tst      r6, #1                   ; 020F5B94 010016e3
	beq      .loc_020F5BAC            ; 020F5B98 0300000a
	ldr      r0, [r5, #0x1c]          ; 020F5B9C 1c0095e5
	mov      r1, #0x1c                ; 020F5BA0 1c10a0e3
	bl       MsgGetString             ; 020F5BA4 30bffeeb
	str      r0, [sp]                 ; 020F5BA8 00008de5
.loc_020F5BAC:
	tst      r6, #2                   ; 020F5BAC 020016e3
	beq      .loc_020F5BC4            ; 020F5BB0 0300000a
	ldr      r0, [r5, #0x1c]          ; 020F5BB4 1c0095e5
	mov      r1, #0x1d                ; 020F5BB8 1d10a0e3
	bl       MsgGetString             ; 020F5BBC 2abffeeb
	str      r0, [sp]                 ; 020F5BC0 00008de5
.loc_020F5BC4:
	tst      r6, #4                   ; 020F5BC4 040016e3
	beq      .loc_020F5BDC            ; 020F5BC8 0300000a
	ldr      r0, [r5, #0x1c]          ; 020F5BCC 1c0095e5
	mov      r1, #0x1e                ; 020F5BD0 1e10a0e3
	bl       MsgGetString             ; 020F5BD4 24bffeeb
	str      r0, [sp]                 ; 020F5BD8 00008de5
.loc_020F5BDC:
	tst      r6, #8                   ; 020F5BDC 080016e3
	beq      .loc_020F5BF4            ; 020F5BE0 0300000a
	ldr      r0, [r5, #0x1c]          ; 020F5BE4 1c0095e5
	mov      r1, #0x1f                ; 020F5BE8 1f10a0e3
	bl       MsgGetString             ; 020F5BEC 1ebffeeb
	str      r0, [sp]                 ; 020F5BF0 00008de5
.loc_020F5BF4:
	tst      r6, #0x10                ; 020F5BF4 100016e3
	beq      .loc_020F5C0C            ; 020F5BF8 0300000a
	ldr      r0, [r5, #0x1c]          ; 020F5BFC 1c0095e5
	mov      r1, #0x20                ; 020F5C00 2010a0e3
	bl       MsgGetString             ; 020F5C04 18bffeeb
	str      r0, [sp]                 ; 020F5C08 00008de5
.loc_020F5C0C:
	cmp      r0, #0                   ; 020F5C0C 000050e3
	bne      .loc_020F5C20            ; 020F5C10 0200001a
	mov      r0, #0                   ; 020F5C14 0000a0e3
	bl       MsgGetStringBank7        ; 020F5C18 154200eb
	str      r0, [sp]                 ; 020F5C1C 00008de5
.loc_020F5C20:
	mov      r0, #0x10                ; 020F5C20 1000a0e3
	orr      r6, r0, #0x200000        ; 020F5C24 026680e3
	sub      r8, r4, #1               ; 020F5C28 018044e2
	mov      r7, #0xb                 ; 020F5C2C 0b70a0e3
	mov      lr, #0xc                 ; 020F5C30 0ce0a0e3
	mov      ip, #0xd                 ; 020F5C34 0dc0a0e3
	mov      r3, #4                   ; 020F5C38 0430a0e3
	add      r0, sp, #4               ; 020F5C3C 04008de2
	add      r2, sp, #0               ; 020F5C40 00208de2
	mov      r1, r4                   ; 020F5C44 0410a0e1
	str      r4, [sp, #4]             ; 020F5C48 04408de5
	str      r4, [sp, #8]             ; 020F5C4C 08408de5
	str      r8, [sp, #0xc]           ; 020F5C50 0c808de5
	strb     r7, [sp, #0x10]          ; 020F5C54 1070cde5
	strb     lr, [sp, #0x11]          ; 020F5C58 11e0cde5
	strb     ip, [sp, #0x12]          ; 020F5C5C 12c0cde5
	str      r4, [sp, #0x14]          ; 020F5C60 14408de5
	str      r4, [sp, #0x18]          ; 020F5C64 18408de5
	str      r4, [sp, #0x28]          ; 020F5C68 28408de5
	str      r4, [sp, #0x30]          ; 020F5C6C 30408de5
	str      r6, [sp, #0x2c]          ; 020F5C70 2c608de5
	strb     r3, [sp, #0x38]          ; 020F5C74 3830cde5
	bl       MsgWindowOpen            ; 020F5C78 908cfeeb
	ldr      r0, [r5, #0x48]          ; 020F5C7C 480095e5
	mov      r1, r4                   ; 020F5C80 0410a0e1
	mov      r2, r4                   ; 020F5C84 0420a0e1
	bl       Sub_020E01E0             ; 020F5C88 54a9ffeb
	mov      r0, r4                   ; 020F5C8C 0400a0e1
	bl       Sub_020E2DDC             ; 020F5C90 51b4ffeb
	mov      r0, #0x7d0               ; 020F5C94 7d0ea0e3
	add      sp, sp, #0x50            ; 020F5C98 50d08de2
	str      r0, [r5, #0x2c]          ; 020F5C9C 2c0085e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020F5CA0 f081bde8
.loc_020F5CA4:
	bl       MsgWindowIsClosed        ; 020F5CA4 af93feeb
	cmp      r0, #0                   ; 020F5CA8 000050e3
	addeq    sp, sp, #0x50            ; 020F5CAC 50d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020F5CB0 f081bd08
	mov      r6, #1                   ; 020F5CB4 0160a0e3
	ldr      r0, [r5, #0x48]          ; 020F5CB8 480095e5
	mov      r1, r4                   ; 020F5CBC 0410a0e1
	mov      r2, r6                   ; 020F5CC0 0620a0e1
	bl       Sub_020E01E0             ; 020F5CC4 45a9ffeb
	mov      r0, r6                   ; 020F5CC8 0600a0e1
	bl       Sub_020E2DDC             ; 020F5CCC 42b4ffeb
	mov      r0, #0x3e8               ; 020F5CD0 fa0fa0e3
	add      sp, sp, #0x50            ; 020F5CD4 50d08de2
	str      r0, [r5, #0x2c]          ; 020F5CD8 2c0085e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020F5CDC f081bde8
.loc_020F5CE0:
	ldr      r0, [r5, #0x34]          ; 020F5CE0 340095e5
	str      r0, [r5, #0x30]          ; 020F5CE4 300085e5
	ldr      r0, [r5, #0x20]          ; 020F5CE8 200095e5
	tst      r0, #1                   ; 020F5CEC 010010e3
	addeq    sp, sp, #0x50            ; 020F5CF0 50d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020F5CF4 f081bd08
	mov      r0, r5                   ; 020F5CF8 0500a0e1
	bl       Sub_020F5FF0             ; 020F5CFC bb0000eb
	bl       Sub_020EE234             ; 020F5D00 4be1ffeb
	bl       Sub_020ED010             ; 020F5D04 c1dcffeb
	add      r0, r6, #0x64            ; 020F5D08 640086e2
	add      sp, sp, #0x50            ; 020F5D0C 50d08de2
	str      r0, [r5, #0x2c]          ; 020F5D10 2c0085e5
	pop      {r4, r5, r6, r7, r8, pc} ; 020F5D14 f081bde8
.loc_020F5D18:
	bl       Sub_020EE258             ; 020F5D18 4ee1ffeb
	cmp      r0, #0                   ; 020F5D1C 000050e3
	addeq    sp, sp, #0x50            ; 020F5D20 50d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020F5D24 f081bd08
	bl       Sub_020ED034             ; 020F5D28 c1dcffeb
	cmp      r0, #0                   ; 020F5D2C 000050e3
	addeq    sp, sp, #0x50            ; 020F5D30 50d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 020F5D34 f081bd08
	mov      r0, r5                   ; 020F5D38 0500a0e1
	bl       Sub_020F5EDC             ; 020F5D3C 660000eb
	mov      r0, r5                   ; 020F5D40 0500a0e1
	bl       TaskDelete               ; 020F5D44 f30cfeeb
	add      sp, sp, #0x50            ; 020F5D48 50d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020F5D4C f081bde8
	; ptr to string "Evolve=%d"
	.word    0x0215B0AC          ; 020F5D50
	.word    0x0000044C          ; 020F5D54
	.word    0x00002328          ; 020F5D58


Sub_020F5D5C::
; Leaf function (calls nothing)
; arm at 0x020F5D5C, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [pc, #8]             ; 020F5D5C 08009fe5
	mov      r1, #0                   ; 020F5D60 0010a0e3
	str      r1, [r0]                 ; 020F5D64 001080e5
	bx       lr                       ; 020F5D68 1eff2fe1
	.word    0x0223B588          ; 020F5D6C


Sub_020F5D70::
; General logic (not yet identified)
; arm at 0x020F5D70, 0x16C bytes
; calls: ObjCreate, CacheMpu_020EE1D0, CacheMpu_020ECFAC, Sub_020ECC44, MsgGetString, Sub_020ECEE0, Sub_020DFEAC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 020F5D70 f0472de9
	sub      sp, sp, #0x60            ; 020F5D74 60d04de2
	mov      sb, #0                   ; 020F5D78 0090a0e3
	mov      r2, #0x61                ; 020F5D7C 6120a0e3
	mov      r1, #0x14                ; 020F5D80 1410a0e3
	mov      r8, #3                   ; 020F5D84 0380a0e3
	str      r2, [sp, #0x3c]          ; 020F5D88 3c208de5
	mov      r6, #1                   ; 020F5D8C 0160a0e3
	strb     r1, [sp, #0x54]          ; 020F5D90 5410cde5
	add      r4, sp, #0x3c            ; 020F5D94 3c408de2
	str      sb, [sp, #0x40]          ; 020F5D98 40908de5
	str      sb, [sp, #0x44]          ; 020F5D9C 44908de5
	strb     r8, [sp, #0x55]          ; 020F5DA0 5580cde5
	mov      r7, #0x1b                ; 020F5DA4 1b70a0e3
	mov      sl, r0                   ; 020F5DA8 00a0a0e1
	mov      r0, r7                   ; 020F5DAC 0700a0e1
	mov      r1, r6                   ; 020F5DB0 0610a0e1
	mov      r2, sb                   ; 020F5DB4 0920a0e1
	mov      r3, sb                   ; 020F5DB8 0930a0e1
	str      r4, [sp]                 ; 020F5DBC 00408de5
	bl       ObjCreate                ; 020F5DC0 f93afeeb
	str      r0, [sl, #0x38]          ; 020F5DC4 38008ae5
	mov      r5, #2                   ; 020F5DC8 0250a0e3
	mov      r0, #6                   ; 020F5DCC 0600a0e3
	mov      r1, #0xb                 ; 020F5DD0 0b10a0e3
	strh     r0, [sp, #0x2e]          ; 020F5DD4 be02cde1
	mov      r0, #4                   ; 020F5DD8 0400a0e3
	mov      r4, #0xa                 ; 020F5DDC 0a40a0e3
	strb     r1, [sp, #0x31]          ; 020F5DE0 3110cde5
	mov      r1, #5                   ; 020F5DE4 0510a0e3
	strb     r0, [sp, #0x39]          ; 020F5DE8 3900cde5
	add      r0, sp, #0x24            ; 020F5DEC 24008de2
	strb     r1, [sp, #0x3a]          ; 020F5DF0 3a10cde5
	str      r6, [sp, #0x24]          ; 020F5DF4 24608de5
	str      r5, [sp, #0x28]          ; 020F5DF8 28508de5
	strh     r6, [sp, #0x2c]          ; 020F5DFC bc62cde1
	strb     r4, [sp, #0x30]          ; 020F5E00 3040cde5
	strb     r5, [sp, #0x32]          ; 020F5E04 3250cde5
	strb     sb, [sp, #0x33]          ; 020F5E08 3390cde5
	strh     r6, [sp, #0x34]          ; 020F5E0C b463cde1
	strb     r6, [sp, #0x36]          ; 020F5E10 3660cde5
	strb     r5, [sp, #0x37]          ; 020F5E14 3750cde5
	strb     r8, [sp, #0x38]          ; 020F5E18 3880cde5
	bl       CacheMpu_020EE1D0        ; 020F5E1C ebe0ffeb
	mov      r0, #0xc8                ; 020F5E20 c800a0e3
	str      r0, [sp, #0x14]          ; 020F5E24 14008de5
	strb     r4, [sp, #0x1c]          ; 020F5E28 1c40cde5
	strb     r4, [sp, #0x21]          ; 020F5E2C 2140cde5
	mov      r4, #0x98                ; 020F5E30 9840a0e3
	str      r5, [sp, #0x10]          ; 020F5E34 10508de5
	str      r6, [sp, #0xc]           ; 020F5E38 0c608de5
	strb     sb, [sp, #0x1d]          ; 020F5E3C 1d90cde5
	strb     r8, [sp, #0x1e]          ; 020F5E40 1e80cde5
	strb     r8, [sp, #0x1f]          ; 020F5E44 1f80cde5
	str      r4, [sp, #0x18]          ; 020F5E48 18408de5
	strb     sb, [sp, #0x20]          ; 020F5E4C 2090cde5
	add      r0, sp, #0xc             ; 020F5E50 0c008de2
	bl       CacheMpu_020ECFAC        ; 020F5E54 54dcffeb
	sub      r0, r4, #0x99            ; 020F5E58 990044e2
	str      sb, [sl, #0x3c]          ; 020F5E5C 3c908ae5
	str      sb, [sl, #0x40]          ; 020F5E60 40908ae5
	str      r0, [sp]                 ; 020F5E64 00008de5
	mov      r0, #7                   ; 020F5E68 0700a0e3
	stmib    sp, {r0, sb}             ; 020F5E6C 01028de9
	mov      r0, sb                   ; 020F5E70 0900a0e1
	mov      r1, r6                   ; 020F5E74 0610a0e1
	mov      r2, r6                   ; 020F5E78 0620a0e1
	mov      r3, sb                   ; 020F5E7C 0930a0e1
	bl       Sub_020ECC44             ; 020F5E80 6fdbffeb
	str      r0, [sl, #0x44]          ; 020F5E84 44008ae5
	ldrh     r2, [r0, #0x12]          ; 020F5E88 b221d0e1
	mov      r1, r7                   ; 020F5E8C 0710a0e1
	orr      r2, r2, #3               ; 020F5E90 032082e3
	strh     r2, [r0, #0x12]          ; 020F5E94 b221c0e1
	ldr      r0, [sl, #0x1c]          ; 020F5E98 1c009ae5
	bl       MsgGetString             ; 020F5E9C 72befeeb
	mov      r1, r0                   ; 020F5EA0 0010a0e1
	ldr      r0, [sl, #0x44]          ; 020F5EA4 44009ae5
	bl       Sub_020ECEE0             ; 020F5EA8 0cdcffeb
	mov      r4, #0xf                 ; 020F5EAC 0f40a0e3
	; ptr 0x02145234
	ldr      r1, [pc, #0x20]          ; 020F5EB0 20109fe5
	mov      r2, r6                   ; 020F5EB4 0620a0e1
	mov      r0, sb                   ; 020F5EB8 0900a0e1
	mov      r3, r4                   ; 020F5EBC 0430a0e1
	str      sb, [sp]                 ; 020F5EC0 00908de5
	bl       Sub_020DFEAC             ; 020F5EC4 f8a7ffeb
	str      r0, [sl, #0x48]          ; 020F5EC8 48008ae5
	str      r4, [sl, #0x50]          ; 020F5ECC 50408ae5
	add      sp, sp, #0x60            ; 020F5ED0 60d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020F5ED4 f087bde8
	.word    0x02145234          ; 020F5ED8


Sub_020F5EDC::
; General logic (not yet identified)
; arm at 0x020F5EDC, 0x44 bytes
; calls: ObjDestroy, Sub_020ECE34, Sub_020DFFD8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020F5EDC 38402de9
	mov      r5, r0                   ; 020F5EE0 0050a0e1
	ldr      r0, [r5, #0x38]          ; 020F5EE4 380095e5
	mvn      r4, #0                   ; 020F5EE8 0040e0e3
	cmp      r0, r4                   ; 020F5EEC 040050e1
	beq      .loc_020F5EFC            ; 020F5EF0 0100000a
	bl       ObjDestroy               ; 020F5EF4 aa3bfeeb
	str      r4, [r5, #0x38]          ; 020F5EF8 384085e5
.loc_020F5EFC:
	ldr      r0, [r5, #0x44]          ; 020F5EFC 440095e5
	bl       Sub_020ECE34             ; 020F5F00 cbdbffeb
	mov      r4, #0                   ; 020F5F04 0040a0e3
	ldr      r0, [r5, #0x48]          ; 020F5F08 480095e5
	str      r4, [r5, #0x44]          ; 020F5F0C 444085e5
	bl       Sub_020DFFD8             ; 020F5F10 30a8ffeb
	sub      r0, r4, #1               ; 020F5F14 010044e2
	str      r0, [r5, #0x48]          ; 020F5F18 480085e5
	pop      {r3, r4, r5, pc}         ; 020F5F1C 3880bde8


Sub_020F5F20::
; Contains a loop
; arm at 0x020F5F20, 0xD0 bytes
; calls: Sub_020E2CCC, Sub_020E2DB4, SaveDigimonGet, DigimonUidValid, Sub_020F57E8, Memcpy_020E3120, StorageCount
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020F5F20 f8412de9
	sub      sp, sp, #0x24            ; 020F5F24 24d04de2
	mov      r4, #0                   ; 020F5F28 0040a0e3
	mov      r1, #2                   ; 020F5F2C 0210a0e3
	mov      r5, r0                   ; 020F5F30 0050a0e1
	str      r1, [sp, #4]             ; 020F5F34 04108de5
	str      r4, [sp]                 ; 020F5F38 00408de5
	str      r4, [sp, #8]             ; 020F5F3C 08408de5
	strh     r4, [sp, #0xc]           ; 020F5F40 bc40cde1
	strh     r4, [sp, #0xe]           ; 020F5F44 be40cde1
	strh     r4, [sp, #0x10]          ; 020F5F48 b041cde1
	ldr      r7, [r5, #0x24]          ; 020F5F4C 247095e5
	mov      r0, #0xff                ; 020F5F50 ff00a0e3
	ldrsh    r3, [r7, #0xc]           ; 020F5F54 fc30d7e1
	orr      r2, r0, #0xe000          ; 020F5F58 0e2a80e3
	add      r1, sp, #0               ; 020F5F5C 00108de2
	strh     r3, [sp, #0x12]          ; 020F5F60 b231cde1
	ldrsh    r6, [r7, #0xa]           ; 020F5F64 fa60d7e1
	mov      r3, #5                   ; 020F5F68 0530a0e3
	mov      r0, #0x200               ; 020F5F6C 020ca0e3
	strh     r6, [sp, #0x14]          ; 020F5F70 b461cde1
	ldrsh    r6, [r7, #8]             ; 020F5F74 f860d7e1
	strh     r6, [sp, #0x16]          ; 020F5F78 b661cde1
	strb     r3, [sp, #0x20]          ; 020F5F7C 2030cde5
	str      r2, [sp, #0x1c]          ; 020F5F80 1c208de5
	bl       Sub_020E2CCC             ; 020F5F84 50b3ffeb
	mov      r0, #1                   ; 020F5F88 0100a0e3
	bl       Sub_020E2DB4             ; 020F5F8C 88b3ffeb
	mov      r6, r4                   ; 020F5F90 0460a0e1
	mov      r7, #1                   ; 020F5F94 0170a0e3
.loc_020F5F98:
	mov      r0, r4                   ; 020F5F98 0400a0e1
	bl       SaveDigimonGet           ; 020F5F9C b0dffeeb
	mov      r8, r0                   ; 020F5FA0 0080a0e1
	bl       DigimonUidValid          ; 020F5FA4 b7dffeeb
	cmp      r0, #0                   ; 020F5FA8 000050e3
	beq      .loc_020F5FD4            ; 020F5FAC 0800000a
	mov      r0, r8                   ; 020F5FB0 0800a0e1
	bl       Sub_020F57E8             ; 020F5FB4 0bfeffeb
	cmp      r0, #0                   ; 020F5FB8 000050e3
	movne    r0, r7                   ; 020F5FBC 0700a011
	moveq    r0, r6                   ; 020F5FC0 0600a001
	lsl      r2, r0, #0x10            ; 020F5FC4 0028a0e1
	asr      r2, r2, #0x10            ; 020F5FC8 4228a0e1
	ldm      r8, {r0, r1}             ; 020F5FCC 030098e8
	bl       Memcpy_020E3120          ; 020F5FD0 52b4ffeb
.loc_020F5FD4:
	add      r4, r4, #1               ; 020F5FD4 014084e2
	cmp      r4, #0x28                ; 020F5FD8 280054e3
	blt      .loc_020F5F98            ; 020F5FDC edffffba
	bl       StorageCount             ; 020F5FE0 58e0feeb
	str      r0, [r5, #0x28]          ; 020F5FE4 280085e5
	add      sp, sp, #0x24            ; 020F5FE8 24d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020F5FEC f881bde8


Sub_020F5FF0::
; General logic (not yet identified)
; arm at 0x020F5FF0, 0x18 bytes
; calls: Sub_020E2D90, Sub_020E2D64
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F5FF0 08402de9
	bl       Sub_020E2D90             ; 020F5FF4 65b3ffeb
	cmp      r0, #0                   ; 020F5FF8 000050e3
	popeq    {r3, pc}                 ; 020F5FFC 0880bd08
	bl       Sub_020E2D64             ; 020F6000 57b3ffeb
	pop      {r3, pc}                 ; 020F6004 0880bde8


Sub_020F6008::
; General logic (not yet identified)
; arm at 0x020F6008, 0x50 bytes
; calls: Sub_020E2E8C, Sub_020E2F1C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020F6008 10402de9
	mov      r4, r0                   ; 020F600C 0040a0e1
	cmp      r1, #0                   ; 020F6010 000051e3
	bne      .loc_020F6038            ; 020F6014 0700001a
	mov      r0, #0                   ; 020F6018 0000a0e3
	str      r0, [r4]                 ; 020F601C 000084e5
	str      r0, [r4, #4]             ; 020F6020 040084e5
	strh     r0, [r4, #0xc]           ; 020F6024 bc00c4e1
	strh     r0, [r4, #8]             ; 020F6028 b800c4e1
	strh     r0, [r4, #0xa]           ; 020F602C ba00c4e1
	strh     r0, [r4, #0xe]           ; 020F6030 be00c4e1
	pop      {r4, pc}                 ; 020F6034 1080bde8
.loc_020F6038:
	bl       Sub_020E2E8C             ; 020F6038 93b3ffeb
	stm      r4, {r0, r1}             ; 020F603C 030084e8
	add      r0, r4, #0xe             ; 020F6040 0e0084e2
	add      r1, r4, #0xc             ; 020F6044 0c1084e2
	add      r2, r4, #0xa             ; 020F6048 0a2084e2
	add      r3, r4, #8               ; 020F604C 083084e2
	bl       Sub_020E2F1C             ; 020F6050 b1b3ffeb
	pop      {r4, pc}                 ; 020F6054 1080bde8


Sub_020F6058::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020F6058, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x021452A4
	ldr      r2, [pc, #8]             ; 020F6058 08209fe5
	mov      r1, #0xa                 ; 020F605C 0a10a0e3
	mla      r0, r1, r0, r2           ; 020F6060 912020e0
	bx       lr                       ; 020F6064 1eff2fe1
	.word    0x021452A4          ; 020F6068


Thunk_020F606C::
; Thunk/veneer: forwards control to another routine
; arm at 0x020F606C, 0x10 bytes
; called from 2 known site(s)
	.arm
	; ptr 0x021452EC
	ldr      r1, [pc, #4]             ; 020F606C 04109fe5
	add      r0, r1, r0, lsl #4       ; 020F6070 000281e0
	bx       lr                       ; 020F6074 1eff2fe1
	.word    0x021452EC          ; 020F6078


Sub_020F607C::
; Leaf function (calls nothing)
; arm at 0x020F607C, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02145262
	ldr      r1, [pc, #8]             ; 020F607C 08109fe5
	lsl      r0, r0, #1               ; 020F6080 8000a0e1
	ldrsh    r0, [r1, r0]             ; 020F6084 f00091e1
	bx       lr                       ; 020F6088 1eff2fe1
	.word    0x02145262          ; 020F608C


Thunk_020F6090::
; Thunk/veneer: forwards control to another routine
; arm at 0x020F6090, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145252
	ldr      r1, [pc, #4]             ; 020F6090 04109fe5
	add      r0, r1, r0, lsl #4       ; 020F6094 000281e0
	bx       lr                       ; 020F6098 1eff2fe1
	.word    0x02145252          ; 020F609C


Sub_020F60A0::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020F60A0, 0x14 bytes
; called from 3 known site(s)
	.arm
	; ptr 0x02145244
	ldr      r2, [pc, #8]             ; 020F60A0 08209fe5
	mov      r1, #0xe                 ; 020F60A4 0e10a0e3
	mla      r0, r1, r0, r2           ; 020F60A8 912020e0
	bx       lr                       ; 020F60AC 1eff2fe1
	.word    0x02145244          ; 020F60B0


Thunk_020F60B4::
; Thunk/veneer: forwards control to another routine
; arm at 0x020F60B4, 0x10 bytes
; called from 1 known site(s)
	.arm
	; ptr 0x02145282
	ldr      r1, [pc, #4]             ; 020F60B4 04109fe5
	add      r0, r1, r0, lsl #1       ; 020F60B8 800081e0
	bx       lr                       ; 020F60BC 1eff2fe1
	.word    0x02145282          ; 020F60C0


Sub_020F60C4::
; General logic (not yet identified)
; arm at 0x020F60C4, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F60C4 08402de9
	ldr      r0, [pc, #0x14]          ; 020F60C8 14009fe5
	ldr      r0, [r0]                 ; 020F60CC 000090e5
	cmp      r0, #0                   ; 020F60D0 000050e3
	moveq    r0, #0                   ; 020F60D4 0000a003
	popeq    {r3, pc}                 ; 020F60D8 0880bd08
	bl       TaskFindById             ; 020F60DC 1e0cfeeb
	pop      {r3, pc}                 ; 020F60E0 0880bde8
	.word    0x0223B58C          ; 020F60E4


Sub_020F60E8::
; Contains a loop
; arm at 0x020F60E8, 0x348 bytes
; calls: CacheMpu_02079040, MsgAllocSlot, SpeciesGetInfo, MsgLoadPack, HeapAlloc, AllocCountInc, Sub_0208D780, MsgGetStringBank7 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020F60E8 f8412de9
	sub      sp, sp, #0x24            ; 020F60EC 24d04de2
	mov      r8, r0                   ; 020F60F0 0080a0e1
	mov      r5, r1                   ; 020F60F4 0150a0e1
	mov      r7, r2                   ; 020F60F8 0270a0e1
	; func pointer
	ldr      r0, [pc, #0x31c]         ; 020F60FC 1c039fe5
	; func pointer
	ldr      r1, [pc, #0x31c]         ; 020F6100 1c139fe5
	mov      r2, #0x200               ; 020F6104 022ca0e3
	mov      r6, r3                   ; 020F6108 0360a0e1
	bl       CacheMpu_02079040        ; 020F610C cb0bfeeb
	mov      r4, r0                   ; 020F6110 0040a0e1
	ldr      r1, [r4, #0x14]          ; 020F6114 141094e5
	ldr      r0, [pc, #0x308]         ; 020F6118 08039fe5
	str      r1, [r0]                 ; 020F611C 001080e5
	str      r8, [r4, #0x1c]          ; 020F6120 1c8084e5
	str      r5, [r4, #0x20]          ; 020F6124 205084e5
	bl       MsgAllocSlot             ; 020F6128 26befeeb
	str      r0, [r4, #0x24]          ; 020F612C 240084e5
	ldrb     r2, [sp, #0x40]          ; 020F6130 4020dde5
	ldrb     r1, [sp, #0x44]          ; 020F6134 4410dde5
	ldrb     r0, [sp, #0x48]          ; 020F6138 4800dde5
	strb     r2, [r4, #0x28]          ; 020F613C 2820c4e5
	strb     r1, [r4, #0x29]          ; 020F6140 2910c4e5
	strb     r0, [r4, #0x2a]          ; 020F6144 2a00c4e5
	ldrb     r1, [sp, #0x4c]          ; 020F6148 4c10dde5
	ldrb     r0, [sp, #0x50]          ; 020F614C 5000dde5
	mov      r5, #0                   ; 020F6150 0050a0e3
	strb     r1, [r4, #0x2b]          ; 020F6154 2b10c4e5
	strb     r0, [r4, #0x2c]          ; 020F6158 2c00c4e5
	str      r5, [r4, #0x30]          ; 020F615C 305084e5
	str      r5, [r4, #0x34]          ; 020F6160 345084e5
	str      r5, [r4, #0x38]          ; 020F6164 385084e5
	mov      r0, r7                   ; 020F6168 0700a0e1
	strh     r7, [r4, #0x3c]          ; 020F616C bc73c4e1
	bl       SpeciesGetInfo           ; 020F6170 98d9feeb
	str      r0, [r4, #0x40]          ; 020F6174 400084e5
	mov      r0, r6                   ; 020F6178 0600a0e1
	strh     r6, [r4, #0x44]          ; 020F617C b464c4e1
	bl       SpeciesGetInfo           ; 020F6180 94d9feeb
	str      r0, [r4, #0x48]          ; 020F6184 480084e5
	sub      r0, r5, #1               ; 020F6188 010045e2
	str      r0, [r4, #0x4c]          ; 020F618C 4c0084e5
	mov      r3, r5                   ; 020F6190 0530a0e1
.loc_020F6194:
	add      r1, r4, r5, lsl #2       ; 020F6194 051184e0
	add      r0, r4, r5, lsl #3       ; 020F6198 850184e0
	str      r3, [r1, #0x50]          ; 020F619C 503081e5
	str      r3, [r0, #0x5c]          ; 020F61A0 5c3080e5
	add      r5, r5, #1               ; 020F61A4 015085e2
	str      r3, [r0, #0x60]          ; 020F61A8 603080e5
	cmp      r5, #3                   ; 020F61AC 030055e3
	blt      .loc_020F6194            ; 020F61B0 f7ffffba
	str      r3, [r4, #0x74]          ; 020F61B4 743084e5
	str      r3, [r4, #0x7c]          ; 020F61B8 7c3084e5
	str      r3, [r4, #0x78]          ; 020F61BC 783084e5
	ldr      r0, [r4, #0x24]          ; 020F61C0 240094e5
	mov      r1, #1                   ; 020F61C4 0110a0e3
	mov      r2, #9                   ; 020F61C8 0920a0e3
	bl       MsgLoadPack              ; 020F61CC 21bdfeeb
	ldr      r0, [pc, #0x254]         ; 020F61D0 54029fe5
	mov      r1, #0x41                ; 020F61D4 4110a0e3
	ldr      r0, [r0]                 ; 020F61D8 000090e5
	mov      r2, #4                   ; 020F61DC 0420a0e3
	bl       HeapAlloc                ; 020F61E0 39c9fceb
	movs     r5, r0                   ; 020F61E4 0050b0e1
	beq      .loc_020F61F0            ; 020F61E8 0000000a
	bl       AllocCountInc            ; 020F61EC c90ffeeb
.loc_020F61F0:
	mov      r6, #0                   ; 020F61F0 0060a0e3
	strb     r6, [r5]                 ; 020F61F4 0060c5e5
	ldr      r2, [r4, #0x1c]          ; 020F61F8 1c2094e5
	mov      r1, #4                   ; 020F61FC 0410a0e3
	mov      r0, #6                   ; 020F6200 0600a0e3
	str      r2, [sp]                 ; 020F6204 00208de5
	str      r6, [sp, #4]             ; 020F6208 04608de5
	str      r1, [sp, #8]             ; 020F620C 08108de5
	str      r6, [sp, #0x10]          ; 020F6210 10608de5
	str      r6, [sp, #0x14]          ; 020F6214 14608de5
	str      r0, [sp, #0xc]           ; 020F6218 0c008de5
	ldrb     r0, [r4, #0x2c]          ; 020F621C 2c00d4e5
	sub      r2, r1, #0x104           ; 020F6220 412f41e2
	mov      r7, #1                   ; 020F6224 0170a0e3
	str      r0, [sp, #0x18]          ; 020F6228 18008de5
	ldrb     r3, [r4, #0x2b]          ; 020F622C 2b30d4e5
	mov      r1, #0xac                ; 020F6230 ac10a0e3
	add      r0, sp, #0               ; 020F6234 00008de2
	str      r3, [sp, #0x1c]          ; 020F6238 1c308de5
	ldrb     r3, [r4, #0x29]          ; 020F623C 2930d4e5
	str      r3, [sp, #0x20]          ; 020F6240 20308de5
	str      r7, [sp, #4]             ; 020F6244 04708de5
	str      r2, [sp, #0x10]          ; 020F6248 10208de5
	str      r1, [sp, #0x14]          ; 020F624C 14108de5
	bl       Sub_0208D780             ; 020F6250 4a5dfeeb
	str      r0, [r4, #0x50]          ; 020F6254 500084e5
	ldr      r0, [sp, #0x10]          ; 020F6258 10009de5
	ldr      r1, [sp, #0x14]          ; 020F625C 14109de5
	lsl      r0, r0, #0xc             ; 020F6260 0006a0e1
	str      r0, [r4, #0x5c]          ; 020F6264 5c0084e5
	lsl      r0, r1, #0xc             ; 020F6268 0106a0e1
	str      r0, [r4, #0x60]          ; 020F626C 600084e5
	ldr      r0, [r4, #0x40]          ; 020F6270 400094e5
	ldr      r0, [r0, #4]             ; 020F6274 040090e5
	ldrsh    r0, [r0, #0xe]           ; 020F6278 fe00d0e1
	bl       MsgGetStringBank7        ; 020F627C 7c4000eb
	mov      r1, r0                   ; 020F6280 0010a0e1
	mov      r0, r6                   ; 020F6284 0600a0e1
	bl       MsgNameSlotSet           ; 020F6288 abbbfeeb
	ldr      r0, [r4, #0x24]          ; 020F628C 240094e5
	mov      r1, #3                   ; 020F6290 0310a0e3
	bl       MsgGetString             ; 020F6294 74bdfeeb
	mov      r6, #0x20                ; 020F6298 2060a0e3
	mov      r1, r5                   ; 020F629C 0510a0e1
	mov      r2, r6                   ; 020F62A0 0620a0e1
	bl       MsgExpandEscapes         ; 020F62A4 a5b9feeb
	ldr      r1, [r4, #0x48]          ; 020F62A8 481094e5
	ldr      r0, [r4, #0x40]          ; 020F62AC 400094e5
	ldr      r1, [r1]                 ; 020F62B0 001091e5
	ldr      r0, [r0]                 ; 020F62B4 000090e5
	ldrsb    r1, [r1, #2]             ; 020F62B8 d210d1e1
	ldrsb    r0, [r0, #2]             ; 020F62BC d200d0e1
	cmp      r1, r0                   ; 020F62C0 000051e1
	ldr      r0, [r4, #0x24]          ; 020F62C4 240094e5
	blt      .loc_020F62D4            ; 020F62C8 010000ba
	mov      r1, r7                   ; 020F62CC 0710a0e1
	b        .loc_020F62D8            ; 020F62D0 000000ea
.loc_020F62D4:
	mov      r1, #2                   ; 020F62D4 0210a0e3
.loc_020F62D8:
	bl       MsgGetString             ; 020F62D8 63bdfeeb
	mov      r1, r5                   ; 020F62DC 0510a0e1
	mov      r2, r6                   ; 020F62E0 0620a0e1
	bl       MsgExpandEscapes         ; 020F62E4 95b9feeb
	ldr      r0, [r4, #0x50]          ; 020F62E8 500094e5
	mov      r1, r5                   ; 020F62EC 0510a0e1
	bl       Sub_0208D950             ; 020F62F0 965dfeeb
	mov      r8, #0                   ; 020F62F4 0080a0e3
	add      r7, sp, #0               ; 020F62F8 00708de2
	sub      r1, r8, #0x100           ; 020F62FC 011c48e2
	mov      r0, r7                   ; 020F6300 0700a0e1
	str      r8, [sp, #4]             ; 020F6304 04808de5
	str      r1, [sp, #0x10]          ; 020F6308 10108de5
	str      r8, [sp, #0x14]          ; 020F630C 14808de5
	bl       Sub_0208D780             ; 020F6310 1a5dfeeb
	str      r0, [r4, #0x54]          ; 020F6314 540084e5
	ldr      r0, [sp, #0x10]          ; 020F6318 10009de5
	ldr      r1, [sp, #0x14]          ; 020F631C 14109de5
	lsl      r0, r0, #0xc             ; 020F6320 0006a0e1
	str      r0, [r4, #0x64]          ; 020F6324 640084e5
	lsl      r0, r1, #0xc             ; 020F6328 0106a0e1
	str      r0, [r4, #0x68]          ; 020F632C 680084e5
	ldr      r0, [r4, #0x48]          ; 020F6330 480094e5
	ldr      r0, [r0]                 ; 020F6334 000090e5
	ldrsb    r0, [r0, #2]             ; 020F6338 d200d0e1
	add      r0, r0, #0x12            ; 020F633C 120080e2
	add      r0, r0, #0xa00           ; 020F6340 0a0c80e2
	bl       MsgGetStringBank7        ; 020F6344 4a4000eb
	mov      r1, r0                   ; 020F6348 0010a0e1
	mov      r0, r8                   ; 020F634C 0800a0e1
	bl       MsgNameSlotSet           ; 020F6350 79bbfeeb
	ldr      r0, [r4, #0x24]          ; 020F6354 240094e5
	mov      r1, #3                   ; 020F6358 0310a0e3
	bl       MsgGetString             ; 020F635C 42bdfeeb
	mov      r6, #0x20                ; 020F6360 2060a0e3
	mov      r1, r5                   ; 020F6364 0510a0e1
	mov      r2, r6                   ; 020F6368 0620a0e1
	bl       MsgExpandEscapes         ; 020F636C 73b9feeb
	ldr      r0, [r4, #0x54]          ; 020F6370 540094e5
	mov      r1, r5                   ; 020F6374 0510a0e1
	bl       Sub_0208D950             ; 020F6378 745dfeeb
	mov      r1, #1                   ; 020F637C 0110a0e3
	str      r1, [sp, #4]             ; 020F6380 04108de5
	mov      r1, #0x100               ; 020F6384 011ca0e3
	str      r1, [sp, #0x10]          ; 020F6388 10108de5
	mov      r1, #0xac                ; 020F638C ac10a0e3
	mov      r0, r7                   ; 020F6390 0700a0e1
	str      r1, [sp, #0x14]          ; 020F6394 14108de5
	bl       Sub_0208D780             ; 020F6398 f85cfeeb
	str      r0, [r4, #0x58]          ; 020F639C 580084e5
	ldr      r0, [sp, #0x10]          ; 020F63A0 10009de5
	ldr      r1, [sp, #0x14]          ; 020F63A4 14109de5
	lsl      r0, r0, #0xc             ; 020F63A8 0006a0e1
	lsl      r1, r1, #0xc             ; 020F63AC 0116a0e1
	str      r0, [r4, #0x6c]          ; 020F63B0 6c0084e5
	str      r1, [r4, #0x70]          ; 020F63B4 701084e5
	ldr      r0, [r4, #0x48]          ; 020F63B8 480094e5
	ldr      r0, [r0, #4]             ; 020F63BC 040090e5
	ldrsh    r0, [r0, #0xe]           ; 020F63C0 fe00d0e1
	bl       MsgGetStringBank7        ; 020F63C4 2a4000eb
	mov      r1, r0                   ; 020F63C8 0010a0e1
	mov      r0, r8                   ; 020F63CC 0800a0e1
	bl       MsgNameSlotSet           ; 020F63D0 59bbfeeb
	ldr      r0, [r4, #0x24]          ; 020F63D4 240094e5
	mov      r1, #5                   ; 020F63D8 0510a0e3
	bl       MsgGetString             ; 020F63DC 22bdfeeb
	mov      r2, r6                   ; 020F63E0 0620a0e1
	mov      r1, r5                   ; 020F63E4 0510a0e1
	bl       MsgExpandEscapes         ; 020F63E8 54b9feeb
	ldr      r0, [r4, #0x58]          ; 020F63EC 580094e5
	mov      r1, r5                   ; 020F63F0 0510a0e1
	bl       Sub_0208D950             ; 020F63F4 555dfeeb
	cmp      r5, #0                   ; 020F63F8 000055e3
	beq      .loc_020F6404            ; 020F63FC 0000000a
	bl       AllocCountDec            ; 020F6400 4a0ffeeb
.loc_020F6404:
	ldr      r0, [pc, #0x20]          ; 020F6404 20009fe5
	mov      r1, r5                   ; 020F6408 0510a0e1
	ldr      r0, [r0]                 ; 020F640C 000090e5
	bl       HeapFree                 ; 020F6410 b9c8fceb
	mov      r0, #1                   ; 020F6414 0100a0e3
	add      sp, sp, #0x24            ; 020F6418 24d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020F641C f881bde8
	; func pointer -> Sub_020F6430
	.word    0x020F6430          ; 020F6420
	; func pointer -> Sub_020F6A80
	.word    0x020F6A80          ; 020F6424
	.word    0x0223B58C          ; 020F6428
	.word    0x02173614          ; 020F642C


Sub_020F6430::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F6430, 0x650 bytes
; calls: TaskGetCurrent, CacheMpu_0208938C, Sub_02106154, ObjCreate, Sub_0208AE1C, PaletteAnimIsRunning, SoundEffectPlay, Sub_02079BE8 ...
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020F6430 f8412de9
	sub      sp, sp, #0x7c            ; 020F6434 7cd04de2
	mov      r6, #1                   ; 020F6438 0160a0e3
	mov      r4, #0x3c                ; 020F643C 3c40a0e3
	mov      r5, #0                   ; 020F6440 0050a0e3
	bl       TaskGetCurrent           ; 020F6444 3d0bfeeb
	mov      r7, r0                   ; 020F6448 0070a0e1
	ldr      r0, [r7, #0x30]          ; 020F644C 300097e5
	cmp      r0, #0x12                ; 020F6450 120050e3
	addls    pc, pc, r0, lsl #2       ; 020F6454 00f18f90
	b        .loc_020F6A2C            ; 020F6458 730100ea
.loc_020F645C:
	b        .loc_020F64A8            ; 020F645C 110000ea
.loc_020F6460:
	b        .loc_020F64E4            ; 020F6460 1f0000ea
.loc_020F6464:
	b        .loc_020F65B8            ; 020F6464 530000ea
.loc_020F6468:
	b        .loc_020F65D8            ; 020F6468 5a0000ea
.loc_020F646C:
	b        .loc_020F65FC            ; 020F646C 620000ea
.loc_020F6470:
	b        .loc_020F6624            ; 020F6470 6b0000ea
.loc_020F6474:
	b        .loc_020F6644            ; 020F6474 720000ea
.loc_020F6478:
	b        .loc_020F6690            ; 020F6478 840000ea
.loc_020F647C:
	b        .loc_020F6714            ; 020F647C a40000ea
.loc_020F6480:
	b        .loc_020F6750            ; 020F6480 b20000ea
.loc_020F6484:
	b        .loc_020F684C            ; 020F6484 f00000ea
.loc_020F6488:
	b        .loc_020F68A4            ; 020F6488 050100ea
.loc_020F648C:
	b        .loc_020F68C8            ; 020F648C 0d0100ea
.loc_020F6490:
	b        .loc_020F6910            ; 020F6490 1e0100ea
.loc_020F6494:
	b        .loc_020F6930            ; 020F6494 250100ea
.loc_020F6498:
	b        .loc_020F6940            ; 020F6498 280100ea
.loc_020F649C:
	b        .loc_020F69A4            ; 020F649C 400100ea
.loc_020F64A0:
	b        .loc_020F69BC            ; 020F64A0 450100ea
.loc_020F64A4:
	b        .loc_020F69D0            ; 020F64A4 490100ea
.loc_020F64A8:
	ldr      r1, [r7, #0x1c]          ; 020F64A8 1c1097e5
	add      r0, sp, #0x64            ; 020F64AC 64008de2
	str      r1, [sp, #0x64]          ; 020F64B0 64108de5
	ldr      r1, [r7, #0x20]          ; 020F64B4 201097e5
	str      r1, [sp, #0x68]          ; 020F64B8 68108de5
	ldrb     r2, [r7, #0x28]          ; 020F64BC 2820d7e5
	mov      r1, #0x1e                ; 020F64C0 1e10a0e3
	str      r2, [sp, #0x6c]          ; 020F64C4 6c208de5
	str      r5, [sp, #0x70]          ; 020F64C8 70508de5
	str      r5, [sp, #0x74]          ; 020F64CC 74508de5
	str      r1, [sp, #0x78]          ; 020F64D0 78108de5
	bl       CacheMpu_0208938C        ; 020F64D4 ac4bfeeb
	str      r4, [r7, #0x38]          ; 020F64D8 384087e5
	str      r6, [r7, #0x30]          ; 020F64DC 306087e5
	b        .loc_020F6A2C            ; 020F64E0 510100ea
.loc_020F64E4:
	ldr      r0, [r7, #0x38]          ; 020F64E4 380097e5
	sub      r0, r0, #1               ; 020F64E8 010040e2
	str      r0, [r7, #0x38]          ; 020F64EC 380087e5
	cmp      r0, #0                   ; 020F64F0 000050e3
	bgt      .loc_020F6A2C            ; 020F64F4 4c0100ca
	ldr      r0, [r7, #0x40]          ; 020F64F8 400097e5
	mvn      r4, #0                   ; 020F64FC 0040e0e3
	ldr      r0, [r0, #4]             ; 020F6500 040090e5
	add      r1, sp, #0x18            ; 020F6504 18108de2
	cmp      r0, #0                   ; 020F6508 000050e3
	ldrshne  r4, [r0, #6]             ; 020F650C f640d011
	ldrsh    r0, [r7, #0x3c]          ; 020F6510 fc03d7e1
	add      r2, sp, #0x14            ; 020F6514 14208de2
	cmp      r4, #0                   ; 020F6518 000054e3
	ldrlt    r4, [pc, #0x548]         ; 020F651C 48459fb5
	bl       Sub_02106154             ; 020F6520 0b3f00eb
	ldr      r1, [sp, #0x18]          ; 020F6524 18109de5
	ldr      r0, [sp, #0x14]          ; 020F6528 14009de5
	add      r1, r1, #0x80            ; 020F652C 801081e2
	mov      r2, #0x61                ; 020F6530 6120a0e3
	add      r0, r0, #0x38            ; 020F6534 380080e2
	str      r2, [sp, #0x40]          ; 020F6538 40208de5
	str      r1, [sp, #0x44]          ; 020F653C 44108de5
	str      r0, [sp, #0x48]          ; 020F6540 48008de5
	ldrb     r0, [r7, #0x2b]          ; 020F6544 2b00d7e5
	add      r2, sp, #0x40            ; 020F6548 40208de2
	mov      r1, #0                   ; 020F654C 0010a0e3
	strb     r0, [sp, #0x59]          ; 020F6550 5900cde5
	ldrb     r0, [r7, #0x2c]          ; 020F6554 2c00d7e5
	mov      r3, #0                   ; 020F6558 0030a0e3
	strb     r0, [sp, #0x58]          ; 020F655C 5800cde5
	ldr      r0, [r7, #0x1c]          ; 020F6560 1c0097e5
	cmp      r0, #0                   ; 020F6564 000050e3
	str      r2, [sp]                 ; 020F6568 00208de5
	ldrb     r2, [r7, #0x2a]          ; 020F656C 2a20d7e5
	movne    r1, #1                   ; 020F6570 0110a013
	mov      r0, r4                   ; 020F6574 0400a0e1
	bl       ObjCreate                ; 020F6578 0b39feeb
	str      r0, [r7, #0x4c]          ; 020F657C 4c0087e5
	ldr      r1, [pc, #0x4e8]         ; 020F6580 e8149fe5
	mov      r0, #0x6000              ; 020F6584 060aa0e3
	str      r1, [sp]                 ; 020F6588 00108de5
	str      r0, [sp, #4]             ; 020F658C 04008de5
	ldrb     r1, [r7, #0x2a]          ; 020F6590 2a10d7e5
	ldr      r3, [pc, #0x4d8]         ; 020F6594 d8349fe5
	mov      r0, #0x20                ; 020F6598 2000a0e3
	lsl      r1, r1, #8               ; 020F659C 0114a0e1
	add      r1, r1, #0x100           ; 020F65A0 011c81e2
	mov      r2, #0x100               ; 020F65A4 012ca0e3
	bl       Sub_0208AE1C             ; 020F65A8 1b52feeb
	str      r0, [r7, #0x7c]          ; 020F65AC 7c0087e5
	mov      r0, #2                   ; 020F65B0 0200a0e3
	b        .loc_020F6844            ; 020F65B4 a20000ea
.loc_020F65B8:
	ldr      r0, [r7, #0x7c]          ; 020F65B8 7c0097e5
	bl       PaletteAnimIsRunning     ; 020F65BC 6252feeb
	cmp      r0, #0                   ; 020F65C0 000050e3
	streq    r5, [r7, #0x7c]          ; 020F65C4 7c508705
	streq    r4, [r7, #0x38]          ; 020F65C8 38408705
	moveq    r0, #3                   ; 020F65CC 0300a003
	streq    r0, [r7, #0x30]          ; 020F65D0 30008705
	b        .loc_020F6A2C            ; 020F65D4 140100ea
.loc_020F65D8:
	ldr      r0, [r7, #0x38]          ; 020F65D8 380097e5
	sub      r0, r0, #1               ; 020F65DC 010040e2
	str      r0, [r7, #0x38]          ; 020F65E0 380087e5
	cmp      r0, #0                   ; 020F65E4 000050e3
	bgt      .loc_020F6A2C            ; 020F65E8 0f0100ca
	mov      r0, #6                   ; 020F65EC 0600a0e3
	bl       SoundEffectPlay          ; 020F65F0 f756feeb
	mov      r0, #4                   ; 020F65F4 0400a0e3
	b        .loc_020F6844            ; 020F65F8 910000ea
.loc_020F65FC:
	mov      r1, r5                   ; 020F65FC 0510a0e1
	ldr      r0, [r7, #0x5c]          ; 020F6600 5c0097e5
	sub      r2, r1, #0x4000          ; 020F6604 012941e2
	bl       Sub_02079BE8             ; 020F6608 760dfeeb
	str      r0, [r7, #0x5c]          ; 020F660C 5c0087e5
	cmp      r0, #0                   ; 020F6610 000050e3
	movge    r0, #0x78                ; 020F6614 7800a0a3
	strge    r0, [r7, #0x38]          ; 020F6618 380087a5
	movge    r0, #5                   ; 020F661C 0500a0a3
	b        .loc_020F6688            ; 020F6620 180000ea
.loc_020F6624:
	ldr      r0, [r7, #0x38]          ; 020F6624 380097e5
	sub      r0, r0, #1               ; 020F6628 010040e2
	str      r0, [r7, #0x38]          ; 020F662C 380087e5
	cmp      r0, #0                   ; 020F6630 000050e3
	movle    r0, #0x1000              ; 020F6634 010aa0d3
	strle    r0, [r7, #0x74]          ; 020F6638 740087d5
	movle    r0, #6                   ; 020F663C 0600a0d3
	b        .loc_020F699C            ; 020F6640 d50000ea
.loc_020F6644:
	ldr      r1, [r7, #0x74]          ; 020F6644 741097e5
	ldr      r0, [pc, #0x428]         ; 020F6648 28049fe5
	umull    r3, r2, r1, r0           ; 020F664C 913082e0
	mla      r2, r1, r5, r2           ; 020F6650 912522e0
	asr      r1, r1, #0x1f            ; 020F6654 c11fa0e1
	mla      r2, r1, r0, r2           ; 020F6658 912022e0
	adds     r3, r3, #0x800           ; 020F665C 023b93e2
	adc      r0, r2, r5               ; 020F6660 0500a2e0
	lsr      r1, r3, #0xc             ; 020F6664 2316a0e1
	orr      r1, r1, r0, lsl #20      ; 020F6668 001a81e1
	str      r1, [r7, #0x74]          ; 020F666C 741087e5
	ldr      r0, [r7, #0x5c]          ; 020F6670 5c0097e5
	add      r0, r0, r1               ; 020F6674 010080e0
	str      r0, [r7, #0x5c]          ; 020F6678 5c0087e5
	cmp      r0, #0x100000            ; 020F667C 010650e3
	strge    r4, [r7, #0x38]          ; 020F6680 384087a5
	movge    r0, #7                   ; 020F6684 0700a0a3
.loc_020F6688:
	strge    r0, [r7, #0x30]          ; 020F6688 300087a5
	b        .loc_020F6A2C            ; 020F668C e60000ea
.loc_020F6690:
	ldr      r0, [r7, #0x38]          ; 020F6690 380097e5
	sub      r0, r0, #1               ; 020F6694 010040e2
	str      r0, [r7, #0x38]          ; 020F6698 380087e5
	cmp      r0, #0                   ; 020F669C 000050e3
	bgt      .loc_020F6A2C            ; 020F66A0 e10000ca
	ldr      r5, [pc, #0x3d0]         ; 020F66A4 d0539fe5
	mov      r8, #0x100               ; 020F66A8 018ca0e3
	str      r5, [sp]                 ; 020F66AC 00508de5
	mov      r4, #0x6000              ; 020F66B0 064aa0e3
	stmib    sp, {r4, r6}             ; 020F66B4 50008de9
	ldrb     r0, [r7, #0x28]          ; 020F66B8 2800d7e5
	rsb      r6, r6, #0x8000          ; 020F66BC 026966e2
	mov      r2, r8                   ; 020F66C0 0820a0e1
	lsl      r0, r0, #8               ; 020F66C4 0004a0e1
	add      r0, r0, #0x100           ; 020F66C8 010c80e2
	lsl      r0, r0, #0x10            ; 020F66CC 0008a0e1
	lsr      r1, r0, #0x10            ; 020F66D0 2018a0e1
	mov      r3, r6                   ; 020F66D4 0630a0e1
	mov      r0, #0xc4                ; 020F66D8 c400a0e3
	bl       PaletteFlashStart        ; 020F66DC f751feeb
	str      r0, [r7, #0x78]          ; 020F66E0 780087e5
	str      r5, [sp]                 ; 020F66E4 00508de5
	str      r4, [sp, #4]             ; 020F66E8 04408de5
	ldrb     r0, [r7, #0x2a]          ; 020F66EC 2a00d7e5
	mov      r2, r8                   ; 020F66F0 0820a0e1
	mov      r3, r6                   ; 020F66F4 0630a0e1
	lsl      r0, r0, #8               ; 020F66F8 0004a0e1
	add      r1, r0, #0x100           ; 020F66FC 011c80e2
	mov      r0, #0                   ; 020F6700 0000a0e3
	bl       Sub_0208AE1C             ; 020F6704 c451feeb
	str      r0, [r7, #0x7c]          ; 020F6708 7c0087e5
	mov      r0, #8                   ; 020F670C 0800a0e3
	b        .loc_020F6844            ; 020F6710 4b0000ea
.loc_020F6714:
	ldr      r0, [r7, #0x7c]          ; 020F6714 7c0097e5
	bl       PaletteAnimIsRunning     ; 020F6718 0b52feeb
	cmp      r0, #0                   ; 020F671C 000050e3
	bne      .loc_020F6A2C            ; 020F6720 c100001a
	ldr      r0, [r7, #0x78]          ; 020F6724 780097e5
	bl       Sub_0208AF98             ; 020F6728 1a52feeb
	cmp      r0, #0                   ; 020F672C 000050e3
	beq      .loc_020F6A2C            ; 020F6730 bd00000a
	str      r5, [r7, #0x7c]          ; 020F6734 7c5087e5
	ldr      r0, [r7, #0x4c]          ; 020F6738 4c0097e5
	bl       ObjDestroy               ; 020F673C 9839feeb
	sub      r0, r5, #1               ; 020F6740 010045e2
	str      r0, [r7, #0x4c]          ; 020F6744 4c0087e5
	mov      r0, #9                   ; 020F6748 0900a0e3
	b        .loc_020F6844            ; 020F674C 3c0000ea
.loc_020F6750:
	ldr      r0, [r7, #0x48]          ; 020F6750 480097e5
	mvn      r4, #0                   ; 020F6754 0040e0e3
	ldr      r0, [r0, #4]             ; 020F6758 040090e5
	add      r1, sp, #0x10            ; 020F675C 10108de2
	cmp      r0, #0                   ; 020F6760 000050e3
	ldrshne  r4, [r0, #6]             ; 020F6764 f640d011
	ldrsh    r0, [r7, #0x44]          ; 020F6768 f404d7e1
	add      r2, sp, #0xc             ; 020F676C 0c208de2
	cmp      r4, #0                   ; 020F6770 000054e3
	ldrlt    r4, [pc, #0x2f0]         ; 020F6774 f0429fb5
	bl       Sub_02106154             ; 020F6778 753e00eb
	ldr      r1, [sp, #0x10]          ; 020F677C 10109de5
	ldr      r0, [sp, #0xc]           ; 020F6780 0c009de5
	add      r1, r1, #0x80            ; 020F6784 801081e2
	mov      r2, #0x61                ; 020F6788 6120a0e3
	add      r0, r0, #0x38            ; 020F678C 380080e2
	str      r1, [sp, #0x20]          ; 020F6790 20108de5
	str      r2, [sp, #0x1c]          ; 020F6794 1c208de5
	str      r0, [sp, #0x24]          ; 020F6798 24008de5
	ldrb     r0, [r7, #0x2b]          ; 020F679C 2b00d7e5
	mov      r1, #0                   ; 020F67A0 0010a0e3
	mov      r3, r5                   ; 020F67A4 0530a0e1
	strb     r0, [sp, #0x35]          ; 020F67A8 3500cde5
	ldrb     r0, [r7, #0x2c]          ; 020F67AC 2c00d7e5
	strb     r0, [sp, #0x34]          ; 020F67B0 3400cde5
	ldr      r0, [r7, #0x1c]          ; 020F67B4 1c0097e5
	cmp      r0, #0                   ; 020F67B8 000050e3
	add      r0, sp, #0x1c            ; 020F67BC 1c008de2
	str      r0, [sp]                 ; 020F67C0 00008de5
	ldrb     r2, [r7, #0x2a]          ; 020F67C4 2a20d7e5
	movne    r1, #1                   ; 020F67C8 0110a013
	mov      r0, r4                   ; 020F67CC 0400a0e1
	bl       ObjCreate                ; 020F67D0 7538feeb
	str      r0, [r7, #0x4c]          ; 020F67D4 4c0087e5
	ldr      r1, [pc, #0x290]         ; 020F67D8 90129fe5
	mov      r0, #0x6000              ; 020F67DC 060aa0e3
	str      r1, [sp]                 ; 020F67E0 00108de5
	str      r0, [sp, #4]             ; 020F67E4 04008de5
	ldrb     r1, [r7, #0x2a]          ; 020F67E8 2a10d7e5
	ldr      r3, [pc, #0x280]         ; 020F67EC 80329fe5
	mov      r0, #0x20                ; 020F67F0 2000a0e3
	lsl      r1, r1, #8               ; 020F67F4 0114a0e1
	add      r1, r1, #0x100           ; 020F67F8 011c81e2
	mov      r2, #0x100               ; 020F67FC 012ca0e3
	bl       Sub_0208AE1C             ; 020F6800 8551feeb
	mov      r1, #1                   ; 020F6804 0110a0e3
	str      r0, [r7, #0x7c]          ; 020F6808 7c0087e5
	bl       Sub_0208AF64             ; 020F680C d451feeb
	mov      r4, #0x1e                ; 020F6810 1e40a0e3
	mov      r0, r5                   ; 020F6814 0500a0e1
	mov      r1, r4                   ; 020F6818 0410a0e1
	bl       Sub_02089498             ; 020F681C 1d4bfeeb
	mov      r0, r4                   ; 020F6820 0400a0e1
	mov      r1, #0x3c                ; 020F6824 3c10a0e3
	bl       Sub_02089430             ; 020F6828 004bfeeb
	ldr      r0, [r7, #0x78]          ; 020F682C 780097e5
	mov      r1, r5                   ; 020F6830 0510a0e1
	bl       Sub_0208AF64             ; 020F6834 ca51feeb
	mov      r0, #0x96                ; 020F6838 9600a0e3
	str      r0, [r7, #0x38]          ; 020F683C 380087e5
	mov      r0, #0xa                 ; 020F6840 0a00a0e3
.loc_020F6844:
	str      r0, [r7, #0x30]          ; 020F6844 300087e5
	b        .loc_020F6A2C            ; 020F6848 770000ea
.loc_020F684C:
	ldr      r0, [r7, #0x38]          ; 020F684C 380097e5
	cmp      r0, #0                   ; 020F6850 000050e3
	ble      .loc_020F6870            ; 020F6854 050000da
	subs     r0, r0, #1               ; 020F6858 010050e2
	str      r0, [r7, #0x38]          ; 020F685C 380087e5
	bne      .loc_020F6870            ; 020F6860 0200001a
	ldr      r0, [r7, #0x7c]          ; 020F6864 7c0097e5
	mov      r1, r5                   ; 020F6868 0510a0e1
	bl       Sub_0208AF64             ; 020F686C bc51feeb
.loc_020F6870:
	ldr      r0, [r7, #0x78]          ; 020F6870 780097e5
	bl       PaletteAnimIsRunning     ; 020F6874 b451feeb
	cmp      r0, #0                   ; 020F6878 000050e3
	bne      .loc_020F6A2C            ; 020F687C 6a00001a
	ldr      r0, [r7, #0x7c]          ; 020F6880 7c0097e5
	bl       PaletteAnimIsRunning     ; 020F6884 b051feeb
	cmp      r0, #0                   ; 020F6888 000050e3
	bne      .loc_020F6A2C            ; 020F688C 6600001a
	str      r5, [r7, #0x78]          ; 020F6890 785087e5
	str      r5, [r7, #0x7c]          ; 020F6894 7c5087e5
	str      r4, [r7, #0x38]          ; 020F6898 384087e5
	mov      r0, #0xb                 ; 020F689C 0b00a0e3
	b        .loc_020F6844            ; 020F68A0 e7ffffea
.loc_020F68A4:
	ldr      r0, [r7, #0x38]          ; 020F68A4 380097e5
	sub      r0, r0, #1               ; 020F68A8 010040e2
	str      r0, [r7, #0x38]          ; 020F68AC 380087e5
	cmp      r0, #0                   ; 020F68B0 000050e3
	bgt      .loc_020F6A2C            ; 020F68B4 5c0000ca
	mov      r0, #6                   ; 020F68B8 0600a0e3
	bl       SoundEffectPlay          ; 020F68BC 4456feeb
	mov      r0, #0xc                 ; 020F68C0 0c00a0e3
	b        .loc_020F6844            ; 020F68C4 deffffea
.loc_020F68C8:
	sub      r4, r5, #0x4000          ; 020F68C8 014945e2
	ldr      r0, [r7, #0x64]          ; 020F68CC 640097e5
	mov      r1, r5                   ; 020F68D0 0510a0e1
	mov      r2, r4                   ; 020F68D4 0420a0e1
	bl       Sub_02079BE8             ; 020F68D8 c20cfeeb
	str      r0, [r7, #0x64]          ; 020F68DC 640087e5
	ldr      r0, [r7, #0x6c]          ; 020F68E0 6c0097e5
	mov      r1, r5                   ; 020F68E4 0510a0e1
	mov      r2, r4                   ; 020F68E8 0420a0e1
	bl       Sub_02079BE8             ; 020F68EC bd0cfeeb
	str      r0, [r7, #0x6c]          ; 020F68F0 6c0087e5
	ldr      r0, [r7, #0x64]          ; 020F68F4 640097e5
	cmp      r0, #0                   ; 020F68F8 000050e3
	blt      .loc_020F6A2C            ; 020F68FC 4a0000ba
	ldr      r0, [r7, #0x6c]          ; 020F6900 6c0097e5
	cmp      r0, #0                   ; 020F6904 000050e3
	movle    r0, #0xd                 ; 020F6908 0d00a0d3
	b        .loc_020F699C            ; 020F690C 220000ea
.loc_020F6910:
	bl       PadGetPressed            ; 020F6910 aa0efeeb
	tst      r0, #1                   ; 020F6914 010010e3
	bne      .loc_020F6928            ; 020F6918 0200001a
	bl       Thunk_0207B370           ; 020F691C 9312feeb
	cmp      r0, #0                   ; 020F6920 000050e3
	beq      .loc_020F6A2C            ; 020F6924 4000000a
.loc_020F6928:
	mov      r0, #0xe                 ; 020F6928 0e00a0e3
	b        .loc_020F6844            ; 020F692C c4ffffea
.loc_020F6930:
	mov      r0, #0x1000              ; 020F6930 010aa0e3
	str      r0, [r7, #0x74]          ; 020F6934 740087e5
	mov      r0, #0xf                 ; 020F6938 0f00a0e3
	b        .loc_020F6844            ; 020F693C c0ffffea
.loc_020F6940:
	ldr      r1, [r7, #0x74]          ; 020F6940 741097e5
	ldr      r0, [pc, #0x12c]         ; 020F6944 2c019fe5
	umull    r3, r2, r1, r0           ; 020F6948 913082e0
	mla      r2, r1, r5, r2           ; 020F694C 912522e0
	asr      r1, r1, #0x1f            ; 020F6950 c11fa0e1
	mla      r2, r1, r0, r2           ; 020F6954 912022e0
	adds     r3, r3, #0x800           ; 020F6958 023b93e2
	adc      r0, r2, r5               ; 020F695C 0500a2e0
	lsr      r2, r3, #0xc             ; 020F6960 2326a0e1
	orr      r2, r2, r0, lsl #20      ; 020F6964 002a82e1
	str      r2, [r7, #0x74]          ; 020F6968 742087e5
	ldr      r0, [r7, #0x64]          ; 020F696C 640097e5
	add      r1, r0, r2               ; 020F6970 021080e0
	str      r1, [r7, #0x64]          ; 020F6974 641087e5
	ldr      r0, [r7, #0x6c]          ; 020F6978 6c0097e5
	cmp      r1, #0x100000            ; 020F697C 010651e3
	sub      r0, r0, r2               ; 020F6980 020040e0
	str      r0, [r7, #0x6c]          ; 020F6984 6c0087e5
	blt      .loc_020F6A2C            ; 020F6988 270000ba
	ldr      r1, [r7, #0x6c]          ; 020F698C 6c1097e5
	sub      r0, r5, #0x100000        ; 020F6990 010645e2
	cmp      r1, r0                   ; 020F6994 000051e1
	movle    r0, #0x10                ; 020F6998 1000a0d3
.loc_020F699C:
	strle    r0, [r7, #0x30]          ; 020F699C 300087d5
	b        .loc_020F6A2C            ; 020F69A0 210000ea
.loc_020F69A4:
	ldr      r0, [r7, #0x34]          ; 020F69A4 340097e5
	tst      r0, #1                   ; 020F69A8 010010e3
	beq      .loc_020F6A2C            ; 020F69AC 1e00000a
	bl       Sub_020893F8             ; 020F69B0 904afeeb
	mov      r0, #0x11                ; 020F69B4 1100a0e3
	b        .loc_020F6844            ; 020F69B8 a1ffffea
.loc_020F69BC:
	bl       Sub_02089414             ; 020F69BC 944afeeb
	cmp      r0, #0                   ; 020F69C0 000050e3
	movne    r0, #0x12                ; 020F69C4 1200a013
	strne    r0, [r7, #0x30]          ; 020F69C8 30008715
	b        .loc_020F6A2C            ; 020F69CC 160000ea
.loc_020F69D0:
	ldr      r0, [r7, #0x4c]          ; 020F69D0 4c0097e5
	mvn      r4, #0                   ; 020F69D4 0040e0e3
	cmp      r0, r4                   ; 020F69D8 040050e1
	beq      .loc_020F69E8            ; 020F69DC 0100000a
	bl       ObjDestroy               ; 020F69E0 ef38feeb
	str      r4, [r7, #0x4c]          ; 020F69E4 4c4087e5
.loc_020F69E8:
	ldr      r0, [r7, #0x50]          ; 020F69E8 500097e5
	cmp      r0, #0                   ; 020F69EC 000050e3
	beq      .loc_020F69FC            ; 020F69F0 0100000a
	bl       Sub_0208D7D4             ; 020F69F4 765bfeeb
	str      r5, [r7, #0x50]          ; 020F69F8 505087e5
.loc_020F69FC:
	ldr      r0, [r7, #0x54]          ; 020F69FC 540097e5
	cmp      r0, #0                   ; 020F6A00 000050e3
	beq      .loc_020F6A10            ; 020F6A04 0100000a
	bl       Sub_0208D7D4             ; 020F6A08 715bfeeb
	str      r5, [r7, #0x54]          ; 020F6A0C 545087e5
.loc_020F6A10:
	ldr      r0, [r7, #0x58]          ; 020F6A10 580097e5
	cmp      r0, #0                   ; 020F6A14 000050e3
	beq      .loc_020F6A24            ; 020F6A18 0100000a
	bl       Sub_0208D7D4             ; 020F6A1C 6c5bfeeb
	str      r5, [r7, #0x58]          ; 020F6A20 585087e5
.loc_020F6A24:
	mov      r0, r7                   ; 020F6A24 0700a0e1
	bl       TaskDelete               ; 020F6A28 ba09feeb
.loc_020F6A2C:
	mov      r4, #0                   ; 020F6A2C 0040a0e3
.loc_020F6A30:
	add      r0, r7, r4, lsl #2       ; 020F6A30 040187e0
	ldr      r0, [r0, #0x50]          ; 020F6A34 500090e5
	cmp      r0, #0                   ; 020F6A38 000050e3
	beq      .loc_020F6A58            ; 020F6A3C 0500000a
	add      r2, r7, r4, lsl #3       ; 020F6A40 842187e0
	ldr      r1, [r2, #0x5c]          ; 020F6A44 5c1092e5
	ldr      r2, [r2, #0x60]          ; 020F6A48 602092e5
	asr      r1, r1, #0xc             ; 020F6A4C 4116a0e1
	asr      r2, r2, #0xc             ; 020F6A50 4226a0e1
	bl       Sub_0208D814             ; 020F6A54 6e5bfeeb
.loc_020F6A58:
	add      r4, r4, #1               ; 020F6A58 014084e2
	cmp      r4, #3                   ; 020F6A5C 030054e3
	blt      .loc_020F6A30            ; 020F6A60 f2ffffba
	add      sp, sp, #0x7c            ; 020F6A64 7cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020F6A68 f881bde8
	.word    0x00000401          ; 020F6A6C
	.word    0x00000842          ; 020F6A70
	.word    0x00007FFF          ; 020F6A74
	.word    0x00001333          ; 020F6A78
	.word    0x00000421          ; 020F6A7C


Sub_020F6A80::
; General logic (not yet identified)
; arm at 0x020F6A80, 0x24 bytes
; calls: TaskGetCurrent, MsgFreeSlot
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F6A80 08402de9
	bl       TaskGetCurrent           ; 020F6A84 ad09feeb
	ldr      r0, [r0, #0x24]          ; 020F6A88 240090e5
	bl       MsgFreeSlot              ; 020F6A8C 61bbfeeb
	ldr      r0, [pc, #8]             ; 020F6A90 08009fe5
	mov      r1, #0                   ; 020F6A94 0010a0e3
	str      r1, [r0]                 ; 020F6A98 001080e5
	pop      {r3, pc}                 ; 020F6A9C 0880bde8
	.word    0x0223B58C          ; 020F6AA0


Sub_020F6AA4::
; General logic (not yet identified)
; arm at 0x020F6AA4, 0x28 bytes
; calls: Sub_020F60C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F6AA4 08402de9
	bl       Sub_020F60C4             ; 020F6AA8 85fdffeb
	cmp      r0, #0                   ; 020F6AAC 000050e3
	moveq    r0, #0                   ; 020F6AB0 0000a003
	popeq    {r3, pc}                 ; 020F6AB4 0880bd08
	ldr      r0, [r0, #0x30]          ; 020F6AB8 300090e5
	cmp      r0, #0x10                ; 020F6ABC 100050e3
	moveq    r0, #1                   ; 020F6AC0 0100a003
	movne    r0, #0                   ; 020F6AC4 0000a013
	pop      {r3, pc}                 ; 020F6AC8 0880bde8


Sub_020F6ACC::
; General logic (not yet identified)
; arm at 0x020F6ACC, 0x20 bytes
; calls: Sub_020F60C4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F6ACC 08402de9
	bl       Sub_020F60C4             ; 020F6AD0 7bfdffeb
	cmp      r0, #0                   ; 020F6AD4 000050e3
	ldrne    r1, [r0, #0x34]          ; 020F6AD8 34109015
	orrne    r1, r1, #1               ; 020F6ADC 01108113
	strne    r1, [r0, #0x34]          ; 020F6AE0 34108015
	mov      r0, #1                   ; 020F6AE4 0100a0e3
	pop      {r3, pc}                 ; 020F6AE8 0880bde8


Sub_020F6AEC::
; Leaf function (calls nothing)
; arm at 0x020F6AEC, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F6AEC 10009fe5
	ldr      r0, [r0]                 ; 020F6AF0 000090e5
	cmp      r0, #0                   ; 020F6AF4 000050e3
	moveq    r0, #1                   ; 020F6AF8 0100a003
	movne    r0, #0                   ; 020F6AFC 0000a013
	bx       lr                       ; 020F6B00 1eff2fe1
	.word    0x0223B58C          ; 020F6B04


Sub_020F6B08::
; General logic (not yet identified)
; arm at 0x020F6B08, 0x24 bytes
; calls: TaskFindById
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F6B08 08402de9
	ldr      r0, [pc, #0x14]          ; 020F6B0C 14009fe5
	ldr      r0, [r0]                 ; 020F6B10 000090e5
	cmp      r0, #0                   ; 020F6B14 000050e3
	moveq    r0, #0                   ; 020F6B18 0000a003
	popeq    {r3, pc}                 ; 020F6B1C 0880bd08
	bl       TaskFindById             ; 020F6B20 8d09feeb
	pop      {r3, pc}                 ; 020F6B24 0880bde8
	.word    0x0223B590          ; 020F6B28


CacheMpu_020F6B2C::
; General logic (not yet identified)
; arm at 0x020F6B2C, 0x7C bytes, class: cache_mpu
; calls: CacheMpu_02079040, HeapAlloc, AllocCountInc, Sub_020F6CC0
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020F6B2C 70402de9
	ldr      r4, [pc, #0x60]          ; 020F6B30 60409fe5
	mov      r6, r0                   ; 020F6B34 0060a0e1
	ldr      r0, [r4]                 ; 020F6B38 000094e5
	cmp      r0, #0                   ; 020F6B3C 000050e3
	movne    r0, #0                   ; 020F6B40 0000a013
	popne    {r4, r5, r6, pc}         ; 020F6B44 7080bd18
	; func pointer
	ldr      r0, [pc, #0x4c]          ; 020F6B48 4c009fe5
	; func pointer
	ldr      r1, [pc, #0x4c]          ; 020F6B4C 4c109fe5
	mov      r2, #0x200               ; 020F6B50 022ca0e3
	bl       CacheMpu_02079040        ; 020F6B54 3909feeb
	mov      r5, r0                   ; 020F6B58 0050a0e1
	ldr      r0, [pc, #0x40]          ; 020F6B5C 40009fe5
	ldr      r3, [r5, #0x14]          ; 020F6B60 143095e5
	ldr      r0, [r0]                 ; 020F6B64 000090e5
	mov      r1, #0x11c               ; 020F6B68 471fa0e3
	mov      r2, #4                   ; 020F6B6C 0420a0e3
	str      r3, [r4]                 ; 020F6B70 003084e5
	bl       HeapAlloc                ; 020F6B74 d4c6fceb
	movs     r4, r0                   ; 020F6B78 0040b0e1
	beq      .loc_020F6B84            ; 020F6B7C 0000000a
	bl       AllocCountInc            ; 020F6B80 640dfeeb
.loc_020F6B84:
	mov      r0, r5                   ; 020F6B84 0500a0e1
	mov      r1, r6                   ; 020F6B88 0610a0e1
	str      r4, [r5, #0x38]          ; 020F6B8C 384085e5
	bl       Sub_020F6CC0             ; 020F6B90 4a0000eb
	pop      {r4, r5, r6, pc}         ; 020F6B94 7080bde8
	.word    0x0223B590          ; 020F6B98
	; func pointer -> Sub_020F6C70
	.word    0x020F6C70          ; 020F6B9C
	; func pointer -> Sub_020F6C80
	.word    0x020F6C80          ; 020F6BA0
	.word    0x02173614          ; 020F6BA4


Sub_020F6BA8::
; General logic (not yet identified)
; arm at 0x020F6BA8, 0x18 bytes
; calls: Sub_020F6BE4
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 020F6BA8 08402de9
	bl       Sub_020F6BE4             ; 020F6BAC 0c0000eb
	cmp      r0, #0                   ; 020F6BB0 000050e3
	moveq    r0, #1                   ; 020F6BB4 0100a003
	movne    r0, #0                   ; 020F6BB8 0000a013
	pop      {r3, pc}                 ; 020F6BBC 0880bde8


Sub_020F6BC0::
; General logic (not yet identified)
; arm at 0x020F6BC0, 0x24 bytes
; calls: Sub_020F6B08
; called from 2 known site(s)
	.arm
	push     {r3, lr}                 ; 020F6BC0 08402de9
	bl       Sub_020F6B08             ; 020F6BC4 cfffffeb
	cmp      r0, #0                   ; 020F6BC8 000050e3
	moveq    r0, #0                   ; 020F6BCC 0000a003
	ldrne    r1, [r0, #0x2c]          ; 020F6BD0 2c109015
	orrne    r1, r1, #0x80000000      ; 020F6BD4 02118113
	strne    r1, [r0, #0x2c]          ; 020F6BD8 2c108015
	movne    r0, #1                   ; 020F6BDC 0100a013
	pop      {r3, pc}                 ; 020F6BE0 0880bde8


Sub_020F6BE4::
; Leaf function (calls nothing)
; arm at 0x020F6BE4, 0x1C bytes
; called from 3 known site(s)
	.arm
	ldr      r0, [pc, #0x10]          ; 020F6BE4 10009fe5
	ldr      r0, [r0]                 ; 020F6BE8 000090e5
	cmp      r0, #0                   ; 020F6BEC 000050e3
	moveq    r0, #1                   ; 020F6BF0 0100a003
	movne    r0, #0                   ; 020F6BF4 0000a013
	bx       lr                       ; 020F6BF8 1eff2fe1
	.word    0x0223B590          ; 020F6BFC


Sub_020F6C00::
; General logic (not yet identified)
; arm at 0x020F6C00, 0x70 bytes
; calls: Sub_020F6B08, SpeciesGetInfo
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020F6C00 70402de9
	mov      r6, r0                   ; 020F6C04 0060a0e1
	mov      r5, r1                   ; 020F6C08 0150a0e1
	bl       Sub_020F6B08             ; 020F6C0C bdffffeb
	movs     r4, r0                   ; 020F6C10 0040b0e1
	moveq    r0, #0                   ; 020F6C14 0000a003
	popeq    {r4, r5, r6, pc}         ; 020F6C18 7080bd08
	ldr      r0, [r4, #0x2c]          ; 020F6C1C 2c0094e5
	cmp      r6, #0                   ; 020F6C20 000056e3
	bic      r0, r0, #6               ; 020F6C24 0600c0e3
	str      r0, [r4, #0x2c]          ; 020F6C28 2c0084e5
	blt      .loc_020F6C40            ; 020F6C2C 030000ba
	mov      r0, r6                   ; 020F6C30 0600a0e1
	bl       SpeciesGetInfo           ; 020F6C34 e7d6feeb
	cmp      r0, #0                   ; 020F6C38 000050e3
	bne      .loc_020F6C54            ; 020F6C3C 0400001a
.loc_020F6C40:
	ldr      r1, [r4, #0x2c]          ; 020F6C40 2c1094e5
	mov      r0, #1                   ; 020F6C44 0100a0e3
	orr      r1, r1, #4               ; 020F6C48 041081e3
	str      r1, [r4, #0x2c]          ; 020F6C4C 2c1084e5
	pop      {r4, r5, r6, pc}         ; 020F6C50 7080bde8
.loc_020F6C54:
	ldr      r1, [r4, #0x2c]          ; 020F6C54 2c1094e5
	mov      r0, #1                   ; 020F6C58 0100a0e3
	orr      r1, r1, #2               ; 020F6C5C 021081e3
	str      r1, [r4, #0x2c]          ; 020F6C60 2c1084e5
	str      r6, [r4, #0x30]          ; 020F6C64 306084e5
	str      r5, [r4, #0x34]          ; 020F6C68 345084e5
	pop      {r4, r5, r6, pc}         ; 020F6C6C 7080bde8


Sub_020F6C70::
; General logic (not yet identified)
; arm at 0x020F6C70, 0x10 bytes
; calls: TaskGetCurrent, Sub_020F7014
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 020F6C70 08402de9
	bl       TaskGetCurrent           ; 020F6C74 3109feeb
	bl       Sub_020F7014             ; 020F6C78 e50000eb
	pop      {r3, pc}                 ; 020F6C7C 0880bde8


Sub_020F6C80::
; General logic (not yet identified)
; arm at 0x020F6C80, 0x40 bytes
; calls: TaskGetCurrent, AllocCountDec, HeapFree
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 020F6C80 10402de9
	bl       TaskGetCurrent           ; 020F6C84 2d09feeb
	ldr      r4, [r0, #0x38]          ; 020F6C88 384090e5
	cmp      r4, #0                   ; 020F6C8C 000054e3
	beq      .loc_020F6C98            ; 020F6C90 0000000a
	bl       AllocCountDec            ; 020F6C94 250dfeeb
.loc_020F6C98:
	ldr      r0, [pc, #0x18]          ; 020F6C98 18009fe5
	mov      r1, r4                   ; 020F6C9C 0410a0e1
	ldr      r0, [r0]                 ; 020F6CA0 000090e5
	bl       HeapFree                 ; 020F6CA4 94c6fceb
	ldr      r0, [pc, #0xc]           ; 020F6CA8 0c009fe5
	mov      r1, #0                   ; 020F6CAC 0010a0e3
	str      r1, [r0]                 ; 020F6CB0 001080e5
	pop      {r4, pc}                 ; 020F6CB4 1080bde8
	.word    0x02173614          ; 020F6CB8
	.word    0x0223B590          ; 020F6CBC


Sub_020F6CC0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F6CC0, 0x354 bytes
; calls: ResourceRefAcquire, Thunk_02088138, Sub_02087A48, Sub_02088154, Sub_020881FC, HeapAlloc, AllocCountInc, Thunk_02088E5C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F6CC0 f04f2de9
	sub      sp, sp, #0x94            ; 020F6CC4 94d04de2
	mov      sl, r0                   ; 020F6CC8 00a0a0e1
	mov      r6, #0                   ; 020F6CCC 0060a0e3
	ldr      r7, [sl, #0x38]          ; 020F6CD0 38709ae5
	mov      r4, #1                   ; 020F6CD4 0140a0e3
	mov      r3, r6                   ; 020F6CD8 0630a0e1
	mvn      r2, #0                   ; 020F6CDC 0020e0e3
.loc_020F6CE0:
	add      r0, r7, r3, lsl #2       ; 020F6CE0 030187e0
	add      r3, r3, #1               ; 020F6CE4 013083e2
	str      r2, [r0, #0xe4]          ; 020F6CE8 e42080e5
	cmp      r3, #8                   ; 020F6CEC 080053e3
	blt      .loc_020F6CE0            ; 020F6CF0 faffffba
	add      r5, sl, #0x1c            ; 020F6CF4 1c508ae2
	ldm      r1, {r0, r1, r2, r3}     ; 020F6CF8 0f0091e8
	stm      r5, {r0, r1, r2, r3}     ; 020F6CFC 0f0085e8
	mov      r0, #0                   ; 020F6D00 0000a0e3
	bl       ResourceRefAcquire       ; 020F6D04 0848feeb
	mov      r5, #0x33                ; 020F6D08 3350a0e3
	mov      r0, r5                   ; 020F6D0C 0500a0e1
	bl       Thunk_02088138           ; 020F6D10 0845feeb
	; ptr 0x02145440
	ldr      r0, [pc, #0x2ec]         ; 020F6D14 ec029fe5
	ldrh     r8, [sl, #0x28]          ; 020F6D18 b882dae1
	ldrh     r3, [r0]                 ; 020F6D1C b030d0e1
	ldrh     r2, [r0, #2]             ; 020F6D20 b220d0e1
	; ptr 0x0214543C
	ldr      fp, [pc, #0x2e0]         ; 020F6D24 e0b29fe5
	strh     r3, [sp, #0x10]          ; 020F6D28 b031cde1
	strh     r2, [sp, #0x12]          ; 020F6D2C b221cde1
	ldrh     r3, [r0, #4]             ; 020F6D30 b430d0e1
	ldrh     ip, [r0, #6]             ; 020F6D34 b6c0d0e1
	ldrh     r0, [fp]                 ; 020F6D38 b000dbe1
	add      sb, sp, #0x10            ; 020F6D3C 10908de2
	strh     r3, [sp, #0x14]          ; 020F6D40 b431cde1
	strh     ip, [sp, #0x16]          ; 020F6D44 b6c1cde1
	ldrh     fp, [fp, #2]             ; 020F6D48 b2b0dbe1
	add      r1, sp, #0xc             ; 020F6D4C 0c108de2
	mov      r2, r5                   ; 020F6D50 0520a0e1
	strh     fp, [sp, #0xe]           ; 020F6D54 beb0cde1
	strh     r0, [sp, #0xc]           ; 020F6D58 bc00cde1
	ldrb     r0, [sl, #0x24]          ; 020F6D5C 2400dae5
	mov      r3, r8                   ; 020F6D60 0830a0e1
	stm      sp, {r0, sb}             ; 020F6D64 01028de8
	str      r1, [sp, #8]             ; 020F6D68 08108de5
	ldr      r0, [sl, #0x1c]          ; 020F6D6C 1c009ae5
	ldr      r1, [sl, #0x20]          ; 020F6D70 20109ae5
	bl       Sub_02087A48             ; 020F6D74 3343feeb
	mov      r0, r5                   ; 020F6D78 0500a0e1
	bl       Sub_02088154             ; 020F6D7C f444feeb
	add      r0, r8, r0               ; 020F6D80 000088e0
	lsl      r0, r0, #0x10            ; 020F6D84 0008a0e1
	lsr      r8, r0, #0x10            ; 020F6D88 2088a0e1
	mov      r0, r5                   ; 020F6D8C 0500a0e1
	bl       Sub_020881FC             ; 020F6D90 1945feeb
	ldr      r0, [pc, #0x274]         ; 020F6D94 74029fe5
	mov      r1, #0x230               ; 020F6D98 231ea0e3
	ldr      r0, [r0]                 ; 020F6D9C 000090e5
	mov      r2, #4                   ; 020F6DA0 0420a0e3
	bl       HeapAlloc                ; 020F6DA4 48c6fceb
	movs     r5, r0                   ; 020F6DA8 0050b0e1
	beq      .loc_020F6DB4            ; 020F6DAC 0000000a
	bl       AllocCountInc            ; 020F6DB0 d80cfeeb
.loc_020F6DB4:
	str      r5, [r7, #4]             ; 020F6DB4 045087e5
	mov      sb, #0                   ; 020F6DB8 0090a0e3
	mov      fp, #0x1c                ; 020F6DBC 1cb0a0e3
	mov      r5, #7                   ; 020F6DC0 0750a0e3
.loc_020F6DC4:
	ldr      r0, [sl, #0x1c]          ; 020F6DC4 1c009ae5
	lsr      r1, sb, #0x1f            ; 020F6DC8 a91fa0e1
	str      r0, [sp, #0x64]          ; 020F6DCC 64008de5
	ldr      r2, [sl, #0x20]          ; 020F6DD0 20209ae5
	rsb      r0, r1, sb, lsl #31      ; 020F6DD4 890f61e0
	adds     r0, r1, r0, ror #31      ; 020F6DD8 e00f91e0
	str      r2, [sp, #0x68]          ; 020F6DDC 68208de5
	str      r6, [sp, #0x6c]          ; 020F6DE0 6c608de5
	str      r5, [sp, #0x70]          ; 020F6DE4 70508de5
	ldrb     r0, [sl, #0x24]          ; 020F6DE8 2400dae5
	add      r1, sp, #0x64            ; 020F6DEC 64108de2
	add      r0, r0, #3               ; 020F6DF0 030080e2
	str      r0, [sp, #0x74]          ; 020F6DF4 74008de5
	movne    r0, #0xf                 ; 020F6DF8 0f00a013
	moveq    r0, #0xe                 ; 020F6DFC 0e00a003
	str      r0, [sp, #0x7c]          ; 020F6E00 7c008de5
	mov      r0, #2                   ; 020F6E04 0200a0e3
	strh     r0, [sp, #0x86]          ; 020F6E08 b608cde1
	strh     r0, [sp, #0x88]          ; 020F6E0C b808cde1
	lsl      r0, sb, #1               ; 020F6E10 8900a0e1
	add      r0, r0, #9               ; 020F6E14 090080e2
	strh     r0, [sp, #0x8a]          ; 020F6E18 ba08cde1
	str      r4, [sp, #0x78]          ; 020F6E1C 78408de5
	str      r8, [sp, #0x80]          ; 020F6E20 80808de5
	strh     fp, [sp, #0x84]          ; 020F6E24 b4b8cde1
	strh     r6, [sp, #0x8c]          ; 020F6E28 bc68cde1
	ldr      r2, [r7, #4]             ; 020F6E2C 042097e5
	mov      r0, #0x50                ; 020F6E30 5000a0e3
	mla      r0, sb, r0, r2           ; 020F6E34 992020e0
	bl       Thunk_02088E5C           ; 020F6E38 0748feeb
	add      sb, sb, #1               ; 020F6E3C 019089e2
	ldrsh    r1, [sp, #0x84]          ; 020F6E40 f418dde1
	ldrsh    r0, [sp, #0x86]          ; 020F6E44 f608dde1
	cmp      sb, #7                   ; 020F6E48 070059e3
	smulbb   r0, r1, r0               ; 020F6E4C 810060e1
	lsl      r0, r0, #0x11            ; 020F6E50 8008a0e1
	add      r0, r8, r0, lsr #16      ; 020F6E54 200888e0
	lsl      r0, r0, #0x10            ; 020F6E58 0008a0e1
	lsr      r8, r0, #0x10            ; 020F6E5C 2088a0e1
	blt      .loc_020F6DC4            ; 020F6E60 d7ffffba
	mov      r4, #0xd                 ; 020F6E64 0d40a0e3
	mov      r0, #1                   ; 020F6E68 0100a0e3
	mov      r1, r4                   ; 020F6E6C 0410a0e1
	mov      r5, #0                   ; 020F6E70 0050a0e3
	bl       Memcpy_020A5950          ; 020F6E74 b5bafeeb
	sub      r1, r4, #0xe             ; 020F6E78 0e1044e2
	str      r0, [r7]                 ; 020F6E7C 000087e5
	cmp      r0, r1                   ; 020F6E80 010050e1
	bne      .loc_020F6EAC            ; 020F6E84 0800001a
	bl       MsgAllocSlot             ; 020F6E88 cebafeeb
	mov      r1, #1                   ; 020F6E8C 0110a0e3
	mov      r2, r4                   ; 020F6E90 0420a0e1
	mov      r3, r6                   ; 020F6E94 0630a0e1
	str      r0, [r7]                 ; 020F6E98 000087e5
	bl       MsgLoadPack              ; 020F6E9C edb9feeb
	ldr      r0, [sl, #0x2c]          ; 020F6EA0 2c009ae5
	orr      r0, r0, #8               ; 020F6EA4 080080e3
	str      r0, [sl, #0x2c]          ; 020F6EA8 2c008ae5
.loc_020F6EAC:
	ldr      r1, [sl, #0x1c]          ; 020F6EAC 1c109ae5
	mov      r6, #2                   ; 020F6EB0 0260a0e3
	mov      r0, #0x10                ; 020F6EB4 1000a0e3
	mov      r4, #0x28                ; 020F6EB8 2840a0e3
	str      r1, [sp, #0x50]          ; 020F6EBC 50108de5
	str      r0, [sp, #0x58]          ; 020F6EC0 58008de5
	str      r6, [sp, #0x54]          ; 020F6EC4 54608de5
	str      r4, [sp, #0x5c]          ; 020F6EC8 5c408de5
	ldrb     r2, [sl, #0x25]          ; 020F6ECC 2520dae5
	add      r1, sp, #0x50            ; 020F6ED0 50108de2
	add      r0, r7, #0x84            ; 020F6ED4 840087e2
	strb     r2, [sp, #0x60]          ; 020F6ED8 6020cde5
	ldrb     r2, [sl, #0x26]          ; 020F6EDC 2620dae5
	strb     r2, [sp, #0x61]          ; 020F6EE0 6120cde5
	ldrb     r2, [sl, #0x27]          ; 020F6EE4 2720dae5
	strb     r2, [sp, #0x62]          ; 020F6EE8 6220cde5
	bl       Sub_020F8B30             ; 020F6EEC 0f0700eb
	ldr      r1, [sl, #0x1c]          ; 020F6EF0 1c109ae5
	mov      r0, #0x90                ; 020F6EF4 9000a0e3
	str      r1, [sp, #0x3c]          ; 020F6EF8 3c108de5
	str      r0, [sp, #0x44]          ; 020F6EFC 44008de5
	str      r6, [sp, #0x40]          ; 020F6F00 40608de5
	str      r4, [sp, #0x48]          ; 020F6F04 48408de5
	ldrb     r2, [sl, #0x25]          ; 020F6F08 2520dae5
	add      r1, sp, #0x3c            ; 020F6F0C 3c108de2
	add      r0, r7, #0xb4            ; 020F6F10 b40087e2
	strb     r2, [sp, #0x4c]          ; 020F6F14 4c20cde5
	ldrb     r2, [sl, #0x26]          ; 020F6F18 2620dae5
	strb     r2, [sp, #0x4d]          ; 020F6F1C 4d20cde5
	ldrb     r2, [sl, #0x27]          ; 020F6F20 2720dae5
	strb     r2, [sp, #0x4e]          ; 020F6F24 4e20cde5
	bl       Sub_020F8B30             ; 020F6F28 000700eb
	mov      r1, #0x61                ; 020F6F2C 6110a0e3
	mov      r0, #0x70                ; 020F6F30 7000a0e3
	str      r1, [sp, #0x18]          ; 020F6F34 18108de5
	mov      sb, #0                   ; 020F6F38 0090a0e3
	str      r4, [sp, #0x20]          ; 020F6F3C 20408de5
	str      r0, [sp, #0x1c]          ; 020F6F40 1c008de5
	ldrb     r0, [sl, #0x27]          ; 020F6F44 2700dae5
	add      r8, sp, #0x18            ; 020F6F48 18808de2
	mov      r1, #0                   ; 020F6F4C 0010a0e3
	strb     r0, [sp, #0x30]          ; 020F6F50 3000cde5
	ldrb     r0, [sl, #0x26]          ; 020F6F54 2600dae5
	mov      r3, sb                   ; 020F6F58 0930a0e1
	strb     r0, [sp, #0x31]          ; 020F6F5C 3100cde5
	ldr      r0, [sl, #0x1c]          ; 020F6F60 1c009ae5
	cmp      r0, #0                   ; 020F6F64 000050e3
	str      r8, [sp]                 ; 020F6F68 00808de5
	ldrb     r2, [sl, #0x25]          ; 020F6F6C 2520dae5
	movne    r1, #1                   ; 020F6F70 0110a013
	mov      r0, #0x35                ; 020F6F74 3500a0e3
	add      r2, r2, #4               ; 020F6F78 042082e2
	and      r2, r2, #0xff            ; 020F6F7C ff2002e2
	bl       ObjCreate                ; 020F6F80 8936feeb
	mov      r1, #2                   ; 020F6F84 0210a0e3
	str      r0, [r7, #0xe4]          ; 020F6F88 e40087e5
	bl       ObjFlagsSet              ; 020F6F8C 3c38feeb
	mov      r4, #0x35                ; 020F6F90 3540a0e3
	mov      fp, #2                   ; 020F6F94 02b0a0e3
	mov      r6, #0x94                ; 020F6F98 9460a0e3
.loc_020F6F9C:
	add      r0, sb, #5               ; 020F6F9C 050089e2
	lsl      r0, r0, #4               ; 020F6FA0 0002a0e1
	sub      r0, r0, #8               ; 020F6FA4 080040e2
	str      r6, [sp, #0x1c]          ; 020F6FA8 1c608de5
	str      r0, [sp, #0x20]          ; 020F6FAC 20008de5
	ldr      r0, [sl, #0x1c]          ; 020F6FB0 1c009ae5
	mov      r1, r5                   ; 020F6FB4 0510a0e1
	str      r8, [sp]                 ; 020F6FB8 00808de5
	ldrb     r2, [sl, #0x25]          ; 020F6FBC 2520dae5
	cmp      r0, #0                   ; 020F6FC0 000050e3
	movne    r1, #1                   ; 020F6FC4 0110a013
	add      r2, r2, #4               ; 020F6FC8 042082e2
	mov      r0, r4                   ; 020F6FCC 0400a0e1
	mov      r3, r5                   ; 020F6FD0 0530a0e1
	and      r2, r2, #0xff            ; 020F6FD4 ff2002e2
	bl       ObjCreate                ; 020F6FD8 7336feeb
	add      r2, r7, sb, lsl #2       ; 020F6FDC 092187e0
	mov      r1, fp                   ; 020F6FE0 0b10a0e1
	str      r0, [r2, #0xe8]          ; 020F6FE4 e80082e5
	bl       ObjFlagsSet              ; 020F6FE8 2538feeb
	add      sb, sb, #1               ; 020F6FEC 019089e2
	cmp      sb, #7                   ; 020F6FF0 070059e3
	blt      .loc_020F6F9C            ; 020F6FF4 e8ffffba
	str      r5, [sl, #0x3c]          ; 020F6FF8 3c508ae5
	mov      r0, #1                   ; 020F6FFC 0100a0e3
	add      sp, sp, #0x94            ; 020F7000 94d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F7004 f08fbde8
	.word    0x02145440          ; 020F7008
	.word    0x0214543C          ; 020F700C
	.word    0x02173614          ; 020F7010


Sub_020F7014::
; General logic (not yet identified)
; arm at 0x020F7014, 0x9C bytes
; calls: Sub_020F70B0, TaskDelete, Sub_020F7238, Sub_020F71B4
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020F7014 10402de9
	mov      r4, r0                   ; 020F7018 0040a0e1
	ldr      r1, [r4, #0x2c]          ; 020F701C 2c1094e5
	tst      r1, #0x80000000          ; 020F7020 020111e3
	beq      .loc_020F703C            ; 020F7024 0400000a
	bl       Sub_020F70B0             ; 020F7028 200000eb
	mov      r0, r4                   ; 020F702C 0400a0e1
	bl       TaskDelete               ; 020F7030 3808feeb
	mov      r0, #1                   ; 020F7034 0100a0e3
	pop      {r4, pc}                 ; 020F7038 1080bde8
.loc_020F703C:
	ldr      r0, [r4, #0x3c]          ; 020F703C 3c0094e5
	cmp      r0, #0                   ; 020F7040 000050e3
	subgt    r0, r0, #1               ; 020F7044 010040c2
	strgt    r0, [r4, #0x3c]          ; 020F7048 3c0084c5
	movgt    r0, #1                   ; 020F704C 0100a0c3
	popgt    {r4, pc}                 ; 020F7050 1080bdc8
	tst      r1, #2                   ; 020F7054 020011e3
	beq      .loc_020F7080            ; 020F7058 0800000a
	ldr      r0, [r4, #0x38]          ; 020F705C 380094e5
	ldr      r1, [r4, #0x30]          ; 020F7060 301094e5
	ldr      r2, [r4, #0x34]          ; 020F7064 342094e5
	bl       Sub_020F7238             ; 020F7068 720000eb
	ldr      r1, [r4, #0x2c]          ; 020F706C 2c1094e5
	mov      r0, #0xf                 ; 020F7070 0f00a0e3
	bic      r1, r1, #2               ; 020F7074 0210c1e3
	str      r1, [r4, #0x2c]          ; 020F7078 2c1084e5
	str      r0, [r4, #0x3c]          ; 020F707C 3c0084e5
.loc_020F7080:
	ldr      r0, [r4, #0x2c]          ; 020F7080 2c0094e5
	tst      r0, #4                   ; 020F7084 040010e3
	beq      .loc_020F70A8            ; 020F7088 0600000a
	ldr      r0, [r4, #0x38]          ; 020F708C 380094e5
	bl       Sub_020F71B4             ; 020F7090 470000eb
	ldr      r1, [r4, #0x2c]          ; 020F7094 2c1094e5
	mov      r0, #0xf                 ; 020F7098 0f00a0e3
	bic      r1, r1, #4               ; 020F709C 0410c1e3
	str      r1, [r4, #0x2c]          ; 020F70A0 2c1084e5
	str      r0, [r4, #0x3c]          ; 020F70A4 3c0084e5
.loc_020F70A8:
	mov      r0, #1                   ; 020F70A8 0100a0e3
	pop      {r4, pc}                 ; 020F70AC 1080bde8


Sub_020F70B0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F70B0, 0x104 bytes
; calls: Sub_020F71B4, ObjDestroy, Sub_020F8F1C, MsgFreeSlot, GfxResourceFree, AllocCountDec, HeapFree, Sub_0207B7B0 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, lr}     ; 020F70B0 f0402de9
	sub      sp, sp, #0xc             ; 020F70B4 0cd04de2
	mov      r5, r0                   ; 020F70B8 0050a0e1
	ldr      r4, [r5, #0x38]          ; 020F70BC 384095e5
	mov      r0, r4                   ; 020F70C0 0400a0e1
	bl       Sub_020F71B4             ; 020F70C4 3a0000eb
	mov      r7, #0                   ; 020F70C8 0070a0e3
	mvn      r6, #0                   ; 020F70CC 0060e0e3
.loc_020F70D0:
	add      r0, r4, r7, lsl #2       ; 020F70D0 070184e0
	ldr      r0, [r0, #0xe4]          ; 020F70D4 e40090e5
	cmp      r0, r6                   ; 020F70D8 060050e1
	beq      .loc_020F70EC            ; 020F70DC 0200000a
	bl       ObjDestroy               ; 020F70E0 2f37feeb
	add      r0, r4, r7, lsl #2       ; 020F70E4 070184e0
	str      r6, [r0, #0xe4]          ; 020F70E8 e46080e5
.loc_020F70EC:
	add      r7, r7, #1               ; 020F70EC 017087e2
	cmp      r7, #8                   ; 020F70F0 080057e3
	blt      .loc_020F70D0            ; 020F70F4 f5ffffba
	add      r0, r4, #0x84            ; 020F70F8 840084e2
	bl       Sub_020F8F1C             ; 020F70FC 860700eb
	add      r0, r4, #0xb4            ; 020F7100 b40084e2
	bl       Sub_020F8F1C             ; 020F7104 840700eb
	ldr      r0, [r5, #0x2c]          ; 020F7108 2c0095e5
	tst      r0, #8                   ; 020F710C 080010e3
	beq      .loc_020F711C            ; 020F7110 0100000a
	ldr      r0, [r4]                 ; 020F7114 000094e5
	bl       MsgFreeSlot              ; 020F7118 beb9feeb
.loc_020F711C:
	mov      r7, #0                   ; 020F711C 0070a0e3
	mov      r6, #0x50                ; 020F7120 5060a0e3
.loc_020F7124:
	ldr      r0, [r4, #4]             ; 020F7124 040094e5
	mla      r0, r7, r6, r0           ; 020F7128 970620e0
	bl       GfxResourceFree          ; 020F712C 3948feeb
	add      r7, r7, #1               ; 020F7130 017087e2
	cmp      r7, #7                   ; 020F7134 070057e3
	blt      .loc_020F7124            ; 020F7138 f9ffffba
	ldr      r4, [r4, #4]             ; 020F713C 044094e5
	cmp      r4, #0                   ; 020F7140 000054e3
	beq      .loc_020F714C            ; 020F7144 0000000a
	bl       AllocCountDec            ; 020F7148 f80bfeeb
.loc_020F714C:
	ldr      r0, [pc, #0x5c]          ; 020F714C 5c009fe5
	mov      r1, r4                   ; 020F7150 0410a0e1
	ldr      r0, [r0]                 ; 020F7154 000090e5
	bl       HeapFree                 ; 020F7158 67c5fceb
	mov      r4, #0                   ; 020F715C 0040a0e3
	mov      r6, #0x20                ; 020F7160 2060a0e3
	str      r6, [sp]                 ; 020F7164 00608de5
	ldr      r0, [r5, #0x1c]          ; 020F7168 1c0095e5
	ldr      r1, [r5, #0x20]          ; 020F716C 201095e5
	mov      r2, r4                   ; 020F7170 0420a0e1
	mov      r3, r4                   ; 020F7174 0430a0e1
	bl       Sub_0207B7B0             ; 020F7178 8c11feeb
	str      r6, [sp]                 ; 020F717C 00608de5
	mov      r0, #0x18                ; 020F7180 1800a0e3
	stmib    sp, {r0, r4}             ; 020F7184 11008de9
	ldr      r0, [r5, #0x1c]          ; 020F7188 1c0095e5
	ldr      r1, [r5, #0x20]          ; 020F718C 201095e5
	mov      r2, r4                   ; 020F7190 0420a0e1
	mov      r3, r4                   ; 020F7194 0430a0e1
	bl       GfxDrawClipped           ; 020F7198 d518feeb
	mov      r0, r4                   ; 020F719C 0400a0e1
	bl       ResourceRefRelease       ; 020F71A0 ff46feeb
	mov      r0, #1                   ; 020F71A4 0100a0e3
	add      sp, sp, #0xc             ; 020F71A8 0cd08de2
	pop      {r4, r5, r6, r7, pc}     ; 020F71AC f080bde8
	.word    0x02173614          ; 020F71B0


Sub_020F71B4::
; Uses multiply instructions
; Contains a loop
; arm at 0x020F71B4, 0x84 bytes
; calls: Sub_020F8FB8, ObjFlagsSet, CanvasClear, CanvasUpload
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F71B4 f8402de9
	mov      r6, #0                   ; 020F71B8 0060a0e3
	mov      r4, r0                   ; 020F71BC 0040a0e1
	sub      r5, r6, #1               ; 020F71C0 015046e2
	mov      r1, r6                   ; 020F71C4 0610a0e1
	mov      r2, r5                   ; 020F71C8 0520a0e1
	add      r0, r4, #0x84            ; 020F71CC 840084e2
	bl       Sub_020F8FB8             ; 020F71D0 780700eb
	mov      r1, r6                   ; 020F71D4 0610a0e1
	mov      r2, r5                   ; 020F71D8 0520a0e1
	add      r0, r4, #0xb4            ; 020F71DC b40084e2
	bl       Sub_020F8FB8             ; 020F71E0 740700eb
	mov      r5, #2                   ; 020F71E4 0250a0e3
.loc_020F71E8:
	add      r0, r4, r6, lsl #2       ; 020F71E8 060184e0
	ldr      r0, [r0, #0xe4]          ; 020F71EC e40090e5
	mov      r1, r5                   ; 020F71F0 0510a0e1
	bl       ObjFlagsSet              ; 020F71F4 a237feeb
	add      r6, r6, #1               ; 020F71F8 016086e2
	cmp      r6, #8                   ; 020F71FC 080056e3
	blt      .loc_020F71E8            ; 020F7200 f8ffffba
	mov      r7, #0                   ; 020F7204 0070a0e3
	mov      r5, #0x50                ; 020F7208 5050a0e3
.loc_020F720C:
	mul      r6, r7, r5               ; 020F720C 970506e0
	ldr      r0, [r4, #4]             ; 020F7210 040094e5
	add      r0, r0, r6               ; 020F7214 060080e0
	bl       CanvasClear              ; 020F7218 2c48feeb
	ldr      r0, [r4, #4]             ; 020F721C 040094e5
	add      r0, r0, r6               ; 020F7220 060080e0
	bl       CanvasUpload             ; 020F7224 1e48feeb
	add      r7, r7, #1               ; 020F7228 017087e2
	cmp      r7, #7                   ; 020F722C 070057e3
	blt      .loc_020F720C            ; 020F7230 f5ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 020F7234 f880bde8


Sub_020F7238::
; References strings: "%3d/%3d"
; Uses multiply instructions
; Contains a loop
; arm at 0x020F7238, 0x59C bytes
; calls: Sub_020F8FB8, DigimonChangeSpecies, Sub_02089268, MsgGetString, CanvasDrawText, CanvasUpload, Sub_0201B7F0, Sub_020E9B74 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020F7238 f84f2de9
	sub      sp, sp, #0x48            ; 020F723C 48d04de2
	; ptr 0x02145448
	ldr      r3, [pc, #0x548]         ; 020F7240 48359fe5
	mov      r8, r2                   ; 020F7244 0280a0e1
	add      r5, sp, #0x38            ; 020F7248 38508de2
	mov      sl, r0                   ; 020F724C 00a0a0e1
	mov      r4, r1                   ; 020F7250 0140a0e1
	mov      r2, #3                   ; 020F7254 0320a0e3
.loc_020F7258:
	ldrh     r0, [r3, #2]             ; 020F7258 b200d3e1
	ldrh     r1, [r3], #4             ; 020F725C b410d3e0
	subs     r2, r2, #1               ; 020F7260 012052e2
	strh     r0, [r5, #2]             ; 020F7264 b200c5e1
	strh     r1, [r5], #4             ; 020F7268 b410c5e0
	bne      .loc_020F7258            ; 020F726C f9ffff1a
	ldrh     r3, [r3]                 ; 020F7270 b030d3e1
	ldrsh    r2, [r8, #0xc]           ; 020F7274 fc20d8e1
	mov      r1, r8                   ; 020F7278 0810a0e1
	add      r0, sl, #0x84            ; 020F727C 84008ae2
	strh     r3, [r5]                 ; 020F7280 b030c5e1
	bl       Sub_020F8FB8             ; 020F7284 4b0700eb
	mov      r2, r4                   ; 020F7288 0420a0e1
	add      r0, sl, #0xb4            ; 020F728C b4008ae2
	mov      r1, #0                   ; 020F7290 0010a0e3
	bl       Sub_020F8FB8             ; 020F7294 470700eb
	mov      r7, r8                   ; 020F7298 0870a0e1
	add      r6, sl, #0xc             ; 020F729C 0c608ae2
	mov      r5, #7                   ; 020F72A0 0750a0e3
.loc_020F72A4:
	ldm      r7!, {r0, r1, r2, r3}    ; 020F72A4 0f00b7e8
	stm      r6!, {r0, r1, r2, r3}    ; 020F72A8 0f00a6e8
	subs     r5, r5, #1               ; 020F72AC 015055e2
	bne      .loc_020F72A4            ; 020F72B0 fbffff1a
	ldm      r7, {r0, r1}             ; 020F72B4 030097e8
	stm      r6, {r0, r1}             ; 020F72B8 030086e8
	mov      r1, r4                   ; 020F72BC 0410a0e1
	add      r0, sl, #0xc             ; 020F72C0 0c008ae2
	bl       DigimonChangeSpecies     ; 020F72C4 ede4feeb
	mov      r6, #0                   ; 020F72C8 0060a0e3
	add      fp, sp, #0x38            ; 020F72CC 38b08de2
	mvn      r4, #0                   ; 020F72D0 0040e0e3
	mov      r7, r6                   ; 020F72D4 0670a0e1
.loc_020F72D8:
	mov      r0, #0x50                ; 020F72D8 5000a0e3
	mul      sb, r6, r0               ; 020F72DC 960009e0
	ldr      r0, [sl, #4]             ; 020F72E0 04009ae5
	mov      r1, #9                   ; 020F72E4 0910a0e3
	add      r0, r0, sb               ; 020F72E8 090080e0
	bl       Sub_02089268             ; 020F72EC dd47feeb
	lsl      r0, r6, #1               ; 020F72F0 8600a0e1
	ldrh     r1, [fp, r0]             ; 020F72F4 b0109be1
	ldr      r0, [sl]                 ; 020F72F8 00009ae5
	bl       MsgGetString             ; 020F72FC 5ab9feeb
	ldr      r5, [sl, #4]             ; 020F7300 04509ae5
	mov      r1, r7                   ; 020F7304 0710a0e1
	str      r4, [sp]                 ; 020F7308 00408de5
	str      r0, [sp, #4]             ; 020F730C 04008de5
	add      r0, r5, sb               ; 020F7310 090085e0
	mov      r2, r7                   ; 020F7314 0720a0e1
	mov      r3, r7                   ; 020F7318 0730a0e1
	bl       CanvasDrawText           ; 020F731C d647feeb
	add      r0, r5, sb               ; 020F7320 090085e0
	bl       CanvasUpload             ; 020F7324 de47feeb
	add      r6, r6, #1               ; 020F7328 016086e2
	cmp      r6, #7                   ; 020F732C 070056e3
	blt      .loc_020F72D8            ; 020F7330 e8ffffba
	add      r5, sl, #0x10c           ; 020F7334 435f8ae2
	mvn      fp, #0                   ; 020F7338 00b0e0e3
	mov      sb, #0                   ; 020F733C 0090a0e3
.loc_020F7340:
	mov      r0, #0x50                ; 020F7340 5000a0e3
	mul      r6, r7, r0               ; 020F7344 970006e0
	ldr      r0, [sl, #4]             ; 020F7348 04009ae5
	mov      r1, #1                   ; 020F734C 0110a0e3
	add      r0, r0, r6               ; 020F7350 060080e0
	bl       Sub_02089268             ; 020F7354 c347feeb
	cmp      r7, #0                   ; 020F7358 000057e3
	bne      .loc_020F7378            ; 020F735C 0500001a
	ldrsh    r3, [r8, #0x2a]          ; 020F7360 fa32d8e1
	; ptr 0x0215B0B8
	ldr      r2, [pc, #0x428]         ; 020F7364 28249fe5
	add      r0, sl, #0x104           ; 020F7368 410f8ae2
	mov      r1, #8                   ; 020F736C 0810a0e3
	strh     r3, [sp, #0x28]          ; 020F7370 b832cde1
	bl       Sub_0201B7F0             ; 020F7374 1d91fceb
.loc_020F7378:
	cmp      r7, #1                   ; 020F7378 010057e3
	bne      .loc_020F7398            ; 020F737C 0500001a
	ldrsh    r3, [r8, #0x2e]          ; 020F7380 fe32d8e1
	; ptr 0x0215B0BC
	ldr      r2, [pc, #0x40c]         ; 020F7384 0c249fe5
	add      r0, sl, #0x104           ; 020F7388 410f8ae2
	mov      r1, #8                   ; 020F738C 0810a0e3
	strh     r3, [sp, #0x2a]          ; 020F7390 ba32cde1
	bl       Sub_0201B7F0             ; 020F7394 1591fceb
.loc_020F7398:
	cmp      r7, #2                   ; 020F7398 020057e3
	bne      .loc_020F73B8            ; 020F739C 0500001a
	ldrsh    r3, [r8, #0x30]          ; 020F73A0 f033d8e1
	; ptr 0x0215B0C0
	ldr      r2, [pc, #0x3f0]         ; 020F73A4 f0239fe5
	add      r0, sl, #0x104           ; 020F73A8 410f8ae2
	mov      r1, #8                   ; 020F73AC 0810a0e3
	strh     r3, [sp, #0x2c]          ; 020F73B0 bc32cde1
	bl       Sub_0201B7F0             ; 020F73B4 0d91fceb
.loc_020F73B8:
	cmp      r7, #3                   ; 020F73B8 030057e3
	bne      .loc_020F73D8            ; 020F73BC 0500001a
	ldrsh    r3, [r8, #0x32]          ; 020F73C0 f233d8e1
	; ptr 0x0215B0C4
	ldr      r2, [pc, #0x3d4]         ; 020F73C4 d4239fe5
	add      r0, sl, #0x104           ; 020F73C8 410f8ae2
	mov      r1, #8                   ; 020F73CC 0810a0e3
	strh     r3, [sp, #0x2e]          ; 020F73D0 be32cde1
	bl       Sub_0201B7F0             ; 020F73D4 0591fceb
.loc_020F73D8:
	cmp      r7, #4                   ; 020F73D8 040057e3
	bne      .loc_020F73F8            ; 020F73DC 0500001a
	ldrsh    r3, [r8, #0x34]          ; 020F73E0 f433d8e1
	; ptr 0x0215B0C8
	ldr      r2, [pc, #0x3b8]         ; 020F73E4 b8239fe5
	add      r0, sl, #0x104           ; 020F73E8 410f8ae2
	mov      r1, #8                   ; 020F73EC 0810a0e3
	strh     r3, [sp, #0x30]          ; 020F73F0 b033cde1
	bl       Sub_0201B7F0             ; 020F73F4 fd90fceb
.loc_020F73F8:
	cmp      r7, #5                   ; 020F73F8 050057e3
	bne      .loc_020F7424            ; 020F73FC 0800001a
	ldrsh    r1, [r8, #0x38]          ; 020F7400 f813d8e1
	ldrsh    r3, [r8, #0x36]          ; 020F7404 f633d8e1
	; string "%3d/%3d"
	ldr      r2, [pc, #0x398]         ; 020F7408 98239fe5
	add      r0, sl, #0x104           ; 020F740C 410f8ae2
	strh     r1, [sp, #0x36]          ; 020F7410 b613cde1
	str      r1, [sp]                 ; 020F7414 00108de5
	mov      r1, #8                   ; 020F7418 0810a0e3
	strh     r3, [sp, #0x32]          ; 020F741C b233cde1
	bl       Sub_0201B7F0             ; 020F7420 f290fceb
.loc_020F7424:
	cmp      r7, #6                   ; 020F7424 060057e3
	bne      .loc_020F7444            ; 020F7428 0500001a
	ldrsb    r3, [r8, #0x3d]          ; 020F742C dd33d8e1
	; ptr 0x0215B0D4
	ldr      r2, [pc, #0x374]         ; 020F7430 74239fe5
	add      r0, sl, #0x104           ; 020F7434 410f8ae2
	mov      r1, #8                   ; 020F7438 0810a0e3
	strh     r3, [sp, #0x34]          ; 020F743C b433cde1
	bl       Sub_0201B7F0             ; 020F7440 ea90fceb
.loc_020F7444:
	mov      r0, #1                   ; 020F7444 0100a0e3
	add      r1, sl, #0x104           ; 020F7448 411f8ae2
	mov      r2, r5                   ; 020F744C 0520a0e1
	mov      r3, #0x10                ; 020F7450 1030a0e3
	bl       Sub_020E9B74             ; 020F7454 c6c9ffeb
	ldr      r4, [sl, #4]             ; 020F7458 04409ae5
	mov      r1, #0x48                ; 020F745C 4810a0e3
	str      fp, [sp]                 ; 020F7460 00b08de5
	add      r0, r4, r6               ; 020F7464 060084e0
	mov      r2, sb                   ; 020F7468 0920a0e1
	mov      r3, sb                   ; 020F746C 0930a0e1
	str      r5, [sp, #4]             ; 020F7470 04508de5
	bl       CanvasDrawText           ; 020F7474 8047feeb
	add      r0, r4, r6               ; 020F7478 060084e0
	bl       CanvasUpload             ; 020F747C 8847feeb
	add      r7, r7, #1               ; 020F7480 017087e2
	cmp      r7, #7                   ; 020F7484 070057e3
	blt      .loc_020F7340            ; 020F7488 acffffba
	ldrsh    r0, [sp, #0x32]          ; 020F748C f203dde1
	mov      r6, #1                   ; 020F7490 0160a0e3
	mov      fp, #8                   ; 020F7494 08b0a0e3
	str      r0, [sp, #0xc]           ; 020F7498 0c008de5
	ldrsh    r0, [sp, #0x36]          ; 020F749C f603dde1
	add      r5, sl, #0x10c           ; 020F74A0 435f8ae2
	mvn      r4, #0                   ; 020F74A4 0040e0e3
	str      r0, [sp, #8]             ; 020F74A8 08008de5
.loc_020F74AC:
	mov      r0, #0x50                ; 020F74AC 5000a0e3
	mul      r7, sb, r0               ; 020F74B0 990007e0
	ldr      r0, [sl, #4]             ; 020F74B4 04009ae5
	mov      r1, r6                   ; 020F74B8 0610a0e1
	add      r0, r0, r7               ; 020F74BC 070080e0
	bl       Sub_02089268             ; 020F74C0 6847feeb
	cmp      sb, #0                   ; 020F74C4 000059e3
	bne      .loc_020F74E4            ; 020F74C8 0500001a
	ldrsh    r3, [sl, #0x36]          ; 020F74CC f633dae1
	; ptr 0x0215B0D8
	ldr      r2, [pc, #0x2d8]         ; 020F74D0 d8229fe5
	add      r0, sl, #0x104           ; 020F74D4 410f8ae2
	mov      r1, fp                   ; 020F74D8 0b10a0e1
	strh     r3, [sp, #0x18]          ; 020F74DC b831cde1
	bl       Sub_0201B7F0             ; 020F74E0 c290fceb
.loc_020F74E4:
	cmp      sb, #1                   ; 020F74E4 010059e3
	bne      .loc_020F7504            ; 020F74E8 0500001a
	ldrsh    r3, [sl, #0x3a]          ; 020F74EC fa33dae1
	; ptr 0x0215B0DC
	ldr      r2, [pc, #0x2bc]         ; 020F74F0 bc229fe5
	add      r0, sl, #0x104           ; 020F74F4 410f8ae2
	mov      r1, fp                   ; 020F74F8 0b10a0e1
	strh     r3, [sp, #0x1a]          ; 020F74FC ba31cde1
	bl       Sub_0201B7F0             ; 020F7500 ba90fceb
.loc_020F7504:
	cmp      sb, #2                   ; 020F7504 020059e3
	bne      .loc_020F7524            ; 020F7508 0500001a
	ldrsh    r3, [sl, #0x3c]          ; 020F750C fc33dae1
	; ptr 0x0215B0E0
	ldr      r2, [pc, #0x2a0]         ; 020F7510 a0229fe5
	add      r0, sl, #0x104           ; 020F7514 410f8ae2
	mov      r1, fp                   ; 020F7518 0b10a0e1
	strh     r3, [sp, #0x1c]          ; 020F751C bc31cde1
	bl       Sub_0201B7F0             ; 020F7520 b290fceb
.loc_020F7524:
	cmp      sb, #3                   ; 020F7524 030059e3
	bne      .loc_020F7544            ; 020F7528 0500001a
	ldrsh    r3, [sl, #0x3e]          ; 020F752C fe33dae1
	; ptr 0x0215B0E4
	ldr      r2, [pc, #0x284]         ; 020F7530 84229fe5
	add      r0, sl, #0x104           ; 020F7534 410f8ae2
	mov      r1, fp                   ; 020F7538 0b10a0e1
	strh     r3, [sp, #0x1e]          ; 020F753C be31cde1
	bl       Sub_0201B7F0             ; 020F7540 aa90fceb
.loc_020F7544:
	cmp      sb, #4                   ; 020F7544 040059e3
	bne      .loc_020F7564            ; 020F7548 0500001a
	ldrsh    r3, [sl, #0x40]          ; 020F754C f034dae1
	; ptr 0x0215B0E8
	ldr      r2, [pc, #0x268]         ; 020F7550 68229fe5
	add      r0, sl, #0x104           ; 020F7554 410f8ae2
	mov      r1, fp                   ; 020F7558 0b10a0e1
	strh     r3, [sp, #0x20]          ; 020F755C b032cde1
	bl       Sub_0201B7F0             ; 020F7560 a290fceb
.loc_020F7564:
	cmp      sb, #6                   ; 020F7564 060059e3
	bne      .loc_020F7584            ; 020F7568 0500001a
	ldrsb    r3, [sl, #0x49]          ; 020F756C d934dae1
	; ptr 0x0215B0EC
	ldr      r2, [pc, #0x24c]         ; 020F7570 4c229fe5
	add      r0, sl, #0x104           ; 020F7574 410f8ae2
	mov      r1, fp                   ; 020F7578 0b10a0e1
	strh     r3, [sp, #0x24]          ; 020F757C b432cde1
	bl       Sub_0201B7F0             ; 020F7580 9a90fceb
.loc_020F7584:
	cmp      sb, #5                   ; 020F7584 050059e3
	bne      .loc_020F76E8            ; 020F7588 5600001a
	ldrsh    r0, [sl, #0x44]          ; 020F758C f404dae1
	ldrsh    r2, [sl, #0x42]          ; 020F7590 f224dae1
	mov      r1, r6                   ; 020F7594 0610a0e1
	strh     r0, [sp, #0x26]          ; 020F7598 b602cde1
	ldr      r0, [sp, #0xc]           ; 020F759C 0c009de5
	strh     r2, [sp, #0x22]          ; 020F75A0 b222cde1
	cmp      r0, r2                   ; 020F75A4 020050e1
	ldr      r0, [sp, #0xc]           ; 020F75A8 0c009de5
	movlt    r1, #7                   ; 020F75AC 0710a0b3
	cmp      r0, r2                   ; 020F75B0 020050e1
	mov      r0, #0x50                ; 020F75B4 5000a0e3
	mul      r8, sb, r0               ; 020F75B8 990008e0
	ldr      r0, [sl, #4]             ; 020F75BC 04009ae5
	movgt    r1, #5                   ; 020F75C0 0510a0c3
	and      r1, r1, #0xff            ; 020F75C4 ff1001e2
	add      r0, r0, r8               ; 020F75C8 080080e0
	bl       Sub_02089268             ; 020F75CC 2547feeb
	ldrsh    r3, [sl, #0x42]          ; 020F75D0 f234dae1
	; ptr 0x0215B0F0
	ldr      r2, [pc, #0x1ec]         ; 020F75D4 ec219fe5
	add      r0, sl, #0x104           ; 020F75D8 410f8ae2
	mov      r1, fp                   ; 020F75DC 0b10a0e1
	bl       Sub_0201B7F0             ; 020F75E0 8290fceb
	mov      r0, r6                   ; 020F75E4 0600a0e1
	add      r1, sl, #0x104           ; 020F75E8 411f8ae2
	mov      r2, r5                   ; 020F75EC 0520a0e1
	mov      r3, #0x10                ; 020F75F0 1030a0e3
	bl       Sub_020E9B74             ; 020F75F4 5ec9ffeb
	ldr      r0, [sl, #4]             ; 020F75F8 04009ae5
	mov      r2, #0                   ; 020F75FC 0020a0e3
	str      r0, [sp, #0x10]          ; 020F7600 10008de5
	mov      r1, #0xa8                ; 020F7604 a810a0e3
	add      r0, r0, r8               ; 020F7608 080080e0
	mov      r3, r2                   ; 020F760C 0230a0e1
	stm      sp, {r4, r5}             ; 020F7610 30008de8
	bl       CanvasDrawText           ; 020F7614 1847feeb
	ldr      r0, [sp, #0x10]          ; 020F7618 10009de5
	add      r0, r0, r8               ; 020F761C 080080e0
	bl       CanvasUpload             ; 020F7620 1f47feeb
	ldr      r0, [sl, #4]             ; 020F7624 04009ae5
	mov      r1, r6                   ; 020F7628 0610a0e1
	add      r0, r0, r8               ; 020F762C 080080e0
	bl       Sub_02089268             ; 020F7630 0c47feeb
	; ptr 0x0215B0F4
	ldr      r2, [pc, #0x190]         ; 020F7634 90219fe5
	add      r0, sl, #0x104           ; 020F7638 410f8ae2
	mov      r1, fp                   ; 020F763C 0b10a0e1
	bl       Sub_0201B7F0             ; 020F7640 6a90fceb
	mov      r0, r6                   ; 020F7644 0600a0e1
	add      r1, sl, #0x104           ; 020F7648 411f8ae2
	mov      r2, r5                   ; 020F764C 0520a0e1
	mov      r3, #0x10                ; 020F7650 1030a0e3
	bl       Sub_020E9B74             ; 020F7654 46c9ffeb
	ldr      r0, [sl, #4]             ; 020F7658 04009ae5
	mov      r2, #0                   ; 020F765C 0020a0e3
	str      r0, [sp, #0x14]          ; 020F7660 14008de5
	mov      r1, #0xc0                ; 020F7664 c010a0e3
	add      r0, r0, r8               ; 020F7668 080080e0
	mov      r3, r2                   ; 020F766C 0230a0e1
	stm      sp, {r4, r5}             ; 020F7670 30008de8
	bl       CanvasDrawText           ; 020F7674 0047feeb
	ldr      r0, [sp, #0x14]          ; 020F7678 14009de5
	add      r0, r0, r8               ; 020F767C 080080e0
	bl       CanvasUpload             ; 020F7680 0747feeb
	ldrsh    r1, [sp, #0x26]          ; 020F7684 f612dde1
	ldr      r0, [sp, #8]             ; 020F7688 08009de5
	mov      r2, r6                   ; 020F768C 0620a0e1
	cmp      r0, r1                   ; 020F7690 010050e1
	ldr      r0, [sp, #8]             ; 020F7694 08009de5
	movlt    r2, #7                   ; 020F7698 0720a0b3
	cmp      r0, r1                   ; 020F769C 010050e1
	ldr      r0, [sl, #4]             ; 020F76A0 04009ae5
	movgt    r2, #5                   ; 020F76A4 0520a0c3
	and      r1, r2, #0xff            ; 020F76A8 ff1002e2
	add      r0, r0, r7               ; 020F76AC 070080e0
	bl       Sub_02089268             ; 020F76B0 ec46feeb
	ldrsh    r3, [sl, #0x44]          ; 020F76B4 f434dae1
	; ptr 0x0215B0F8
	ldr      r2, [pc, #0x110]         ; 020F76B8 10219fe5
	add      r0, sl, #0x104           ; 020F76BC 410f8ae2
	mov      r1, fp                   ; 020F76C0 0b10a0e1
	bl       Sub_0201B7F0             ; 020F76C4 4990fceb
	mov      r0, r6                   ; 020F76C8 0600a0e1
	add      r1, sl, #0x104           ; 020F76CC 411f8ae2
	mov      r2, r5                   ; 020F76D0 0520a0e1
	mov      r3, #0x10                ; 020F76D4 1030a0e3
	bl       Sub_020E9B74             ; 020F76D8 25c9ffeb
	ldr      r8, [sl, #4]             ; 020F76DC 04809ae5
	mov      r1, #0xc8                ; 020F76E0 c810a0e3
	b        .loc_020F773C            ; 020F76E4 140000ea
.loc_020F76E8:
	lsl      r1, sb, #1               ; 020F76E8 8910a0e1
	add      r0, sp, #0x18            ; 020F76EC 18008de2
	ldrsh    r2, [r0, r1]             ; 020F76F0 f12090e1
	add      r0, sp, #0x28            ; 020F76F4 28008de2
	ldrsh    r0, [r0, r1]             ; 020F76F8 f10090e1
	mov      r8, r6                   ; 020F76FC 0680a0e1
	add      r1, sl, #0x104           ; 020F7700 411f8ae2
	cmp      r0, r2                   ; 020F7704 020050e1
	movlt    r8, #7                   ; 020F7708 0780a0b3
	cmp      r0, r2                   ; 020F770C 020050e1
	mov      r0, r6                   ; 020F7710 0600a0e1
	mov      r2, r5                   ; 020F7714 0520a0e1
	mov      r3, #0x10                ; 020F7718 1030a0e3
	movgt    r8, #5                   ; 020F771C 0580a0c3
	bl       Sub_020E9B74             ; 020F7720 13c9ffeb
	ldr      r0, [sl, #4]             ; 020F7724 04009ae5
	and      r1, r8, #0xff            ; 020F7728 ff1008e2
	add      r0, r0, r7               ; 020F772C 070080e0
	bl       Sub_02089268             ; 020F7730 cc46feeb
	ldr      r8, [sl, #4]             ; 020F7734 04809ae5
	mov      r1, #0xa8                ; 020F7738 a810a0e3
.loc_020F773C:
	mov      r2, #0                   ; 020F773C 0020a0e3
	add      r0, r8, r7               ; 020F7740 070088e0
	mov      r3, r2                   ; 020F7744 0230a0e1
	stm      sp, {r4, r5}             ; 020F7748 30008de8
	bl       CanvasDrawText           ; 020F774C ca46feeb
	add      r0, r8, r7               ; 020F7750 070088e0
	bl       CanvasUpload             ; 020F7754 d246feeb
	add      sb, sb, #1               ; 020F7758 019089e2
	cmp      sb, #7                   ; 020F775C 070059e3
	blt      .loc_020F74AC            ; 020F7760 51ffffba
	mov      r5, #0                   ; 020F7764 0050a0e3
	mov      r4, #2                   ; 020F7768 0240a0e3
.loc_020F776C:
	add      r0, sl, r5, lsl #2       ; 020F776C 05018ae0
	ldr      r0, [r0, #0xe4]          ; 020F7770 e40090e5
	mov      r1, r4                   ; 020F7774 0410a0e1
	bl       ObjFlagsClear            ; 020F7778 4b36feeb
	add      r5, r5, #1               ; 020F777C 015085e2
	cmp      r5, #8                   ; 020F7780 080055e3
	blt      .loc_020F776C            ; 020F7784 f8ffffba
	add      sp, sp, #0x48            ; 020F7788 48d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020F778C f88fbde8
	.word    0x02145448          ; 020F7790
	.word    0x0215B0B8          ; 020F7794
	.word    0x0215B0BC          ; 020F7798
	.word    0x0215B0C0          ; 020F779C
	.word    0x0215B0C4          ; 020F77A0
	.word    0x0215B0C8          ; 020F77A4
	; ptr to string "%3d/%3d"
	.word    0x0215B0CC          ; 020F77A8
	.word    0x0215B0D4          ; 020F77AC
	.word    0x0215B0D8          ; 020F77B0
	.word    0x0215B0DC          ; 020F77B4
	.word    0x0215B0E0          ; 020F77B8
	.word    0x0215B0E4          ; 020F77BC
	.word    0x0215B0E8          ; 020F77C0
	.word    0x0215B0EC          ; 020F77C4
	.word    0x0215B0F0          ; 020F77C8
	.word    0x0215B0F4          ; 020F77CC
	.word    0x0215B0F8          ; 020F77D0


Sub_020F77D4::
; General logic (not yet identified)
; arm at 0x020F77D4, 0x8C bytes
; calls: Sub_020F799C, Sub_020F78F8, Sub_020F79BC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 020F77D4 78402de9
	sub      sp, sp, #0x1c            ; 020F77D8 1cd04de2
	movs     r4, r0                   ; 020F77DC 0040b0e1
	bne      .loc_020F77E8            ; 020F77E0 0000001a
	bl       Sub_020F799C             ; 020F77E4 6c0000eb
.loc_020F77E8:
	ldr      r0, [pc, #0x6c]          ; 020F77E8 6c009fe5
	ldr      r0, [r0]                 ; 020F77EC 000090e5
	cmp      r0, #0                   ; 020F77F0 000050e3
	bne      .loc_020F784C            ; 020F77F4 1400001a
	mov      r6, #1                   ; 020F77F8 0160a0e3
	mov      r3, #0                   ; 020F77FC 0030a0e3
	mov      r5, #2                   ; 020F7800 0250a0e3
	mov      lr, #0xe                 ; 020F7804 0ee0a0e3
	mov      ip, #0xa                 ; 020F7808 0ac0a0e3
	mov      r2, #6                   ; 020F780C 0620a0e3
	add      r1, sp, #0               ; 020F7810 00108de2
	rsb      r0, r6, #0x204           ; 020F7814 810f66e2
	str      r6, [sp]                 ; 020F7818 00608de5
	str      r5, [sp, #4]             ; 020F781C 04508de5
	strh     lr, [sp, #8]             ; 020F7820 b8e0cde1
	strh     ip, [sp, #0xa]           ; 020F7824 bac0cde1
	strh     r3, [sp, #0xc]           ; 020F7828 bc30cde1
	strh     r3, [sp, #0xe]           ; 020F782C be30cde1
	strh     r6, [sp, #0x10]          ; 020F7830 b061cde1
	strh     r2, [sp, #0x12]          ; 020F7834 b221cde1
	str      r4, [sp, #0x14]          ; 020F7838 14408de5
	str      r3, [sp, #0x18]          ; 020F783C 18308de5
	bl       Sub_020F78F8             ; 020F7840 2c0000eb
	add      sp, sp, #0x1c            ; 020F7844 1cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020F7848 7880bde8
.loc_020F784C:
	mov      r0, r4                   ; 020F784C 0400a0e1
	bl       Sub_020F79BC             ; 020F7850 590000eb
	add      sp, sp, #0x1c            ; 020F7854 1cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 020F7858 7880bde8
	.word    0x0223B594          ; 020F785C


Sub_020F7860::
; General logic (not yet identified)
; arm at 0x020F7860, 0x98 bytes
; calls: Sub_020F799C, Sub_020F78F8, Sub_020F79BC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 020F7860 f8412de9
	sub      sp, sp, #0x1c            ; 020F7864 1cd04de2
	movs     r4, r0                   ; 020F7868 0040b0e1
	bne      .loc_020F7874            ; 020F786C 0000001a
	bl       Sub_020F799C             ; 020F7870 490000eb
.loc_020F7874:
	ldr      r0, [pc, #0x74]          ; 020F7874 74009fe5
	ldr      r0, [r0]                 ; 020F7878 000090e5
	cmp      r0, #0                   ; 020F787C 000050e3
	bne      .loc_020F78E0            ; 020F7880 1600001a
	mov      r8, #1                   ; 020F7884 0180a0e3
	mov      r5, #0xa                 ; 020F7888 0a50a0e3
	mov      r7, #2                   ; 020F788C 0270a0e3
	; func pointer
	ldr      r2, [pc, #0x5c]          ; 020F7890 5c209fe5
	sub      lr, r5, #0xb             ; 020F7894 0be045e2
	mov      r6, #0xe                 ; 020F7898 0e60a0e3
	mov      ip, #0                   ; 020F789C 00c0a0e3
	mov      r3, #8                   ; 020F78A0 0830a0e3
	add      r1, sp, #0               ; 020F78A4 00108de2
	rsb      r0, r8, #0x204           ; 020F78A8 810f68e2
	str      r8, [sp]                 ; 020F78AC 00808de5
	str      r7, [sp, #4]             ; 020F78B0 04708de5
	strh     r6, [sp, #8]             ; 020F78B4 b860cde1
	strh     r5, [sp, #0xa]           ; 020F78B8 ba50cde1
	strh     lr, [sp, #0xc]           ; 020F78BC bce0cde1
	strh     ip, [sp, #0xe]           ; 020F78C0 bec0cde1
	strh     r3, [sp, #0x10]          ; 020F78C4 b031cde1
	strh     r7, [sp, #0x12]          ; 020F78C8 b271cde1
	str      r4, [sp, #0x14]          ; 020F78CC 14408de5
	str      r2, [sp, #0x18]          ; 020F78D0 18208de5
	bl       Sub_020F78F8             ; 020F78D4 070000eb
	add      sp, sp, #0x1c            ; 020F78D8 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020F78DC f881bde8
.loc_020F78E0:
	mov      r0, r4                   ; 020F78E0 0400a0e1
	bl       Sub_020F79BC             ; 020F78E4 340000eb
	add      sp, sp, #0x1c            ; 020F78E8 1cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 020F78EC f881bde8
	.word    0x0223B594          ; 020F78F0
	; func pointer -> Sub_020F88D8
	.word    0x020F88D8          ; 020F78F4


Sub_020F78F8::
; General logic (not yet identified)
; arm at 0x020F78F8, 0xA4 bytes
; calls: TaskCreate, HeapAlloc, AllocCountInc, MiCpuFill8, MiCpuCopy8, CacheMpu_020F7A48
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020F78F8 70402de9
	ldr      r5, [pc, #0x84]          ; 020F78FC 84509fe5
	mov      r2, r0                   ; 020F7900 0020a0e1
	ldr      r0, [r5]                 ; 020F7904 000095e5
	mov      r4, r1                   ; 020F7908 0140a0e1
	cmp      r0, #0                   ; 020F790C 000050e3
	popne    {r4, r5, r6, pc}         ; 020F7910 7080bd18
	; func pointer
	ldr      r0, [pc, #0x70]          ; 020F7914 70009fe5
	mov      r1, r2                   ; 020F7918 0210a0e1
	bl       TaskCreate               ; 020F791C c205feeb
	; func pointer
	ldr      r2, [pc, #0x68]          ; 020F7920 68209fe5
	str      r0, [r5]                 ; 020F7924 000085e5
	str      r2, [r0, #0x10]          ; 020F7928 102080e5
	ldr      r1, [pc, #0x60]          ; 020F792C 60109fe5
	mov      r2, #4                   ; 020F7930 0420a0e3
	ldr      r0, [r1]                 ; 020F7934 000091e5
	ldr      r1, [pc, #0x58]          ; 020F7938 58109fe5
	bl       HeapAlloc                ; 020F793C 62c3fceb
	movs     r6, r0                   ; 020F7940 0060b0e1
	beq      .loc_020F794C            ; 020F7944 0000000a
	bl       AllocCountInc            ; 020F7948 f209feeb
.loc_020F794C:
	ldr      r5, [pc, #0x34]          ; 020F794C 34509fe5
	ldr      r2, [pc, #0x40]          ; 020F7950 40209fe5
	ldr      r0, [r5]                 ; 020F7954 000095e5
	mov      r1, #0                   ; 020F7958 0010a0e3
	str      r6, [r0, #0x1c]          ; 020F795C 1c6080e5
	ldr      r0, [r5]                 ; 020F7960 000095e5
	ldr      r0, [r0, #0x1c]          ; 020F7964 1c0090e5
	bl       MiCpuFill8               ; 020F7968 8641fceb
	ldr      r1, [r5]                 ; 020F796C 001095e5
	mov      r0, r4                   ; 020F7970 0400a0e1
	ldr      r1, [r1, #0x1c]          ; 020F7974 1c1091e5
	mov      r2, #0x1c                ; 020F7978 1c20a0e3
	bl       MiCpuCopy8               ; 020F797C df41fceb
	bl       CacheMpu_020F7A48        ; 020F7980 300000eb
	pop      {r4, r5, r6, pc}         ; 020F7984 7080bde8
	.word    0x0223B594          ; 020F7988
	; func pointer -> Sub_020F7BCC
	.word    0x020F7BCC          ; 020F798C
	; func pointer -> Sub_020F7A8C
	.word    0x020F7A8C          ; 020F7990
	.word    0x02173614          ; 020F7994
	.word    0x000004EC          ; 020F7998


Sub_020F799C::
; General logic (not yet identified)
; arm at 0x020F799C, 0x20 bytes
; calls: TaskDelete
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020F799C 08402de9
	ldr      r0, [pc, #0x10]          ; 020F79A0 10009fe5
	ldr      r0, [r0]                 ; 020F79A4 000090e5
	cmp      r0, #0                   ; 020F79A8 000050e3
	popeq    {r3, pc}                 ; 020F79AC 0880bd08
	bl       TaskDelete               ; 020F79B0 d805feeb
	pop      {r3, pc}                 ; 020F79B4 0880bde8
	.word    0x0223B594          ; 020F79B8


Sub_020F79BC::
; Leaf function (calls nothing)
; arm at 0x020F79BC, 0x2C bytes
; called from 2 known site(s)
	.arm
	ldr      r1, [pc, #0x20]          ; 020F79BC 20109fe5
	mov      r2, #1                   ; 020F79C0 0120a0e3
	ldr      r3, [r1]                 ; 020F79C4 003091e5
	ldr      r3, [r3, #0x1c]          ; 020F79C8 1c3093e5
	str      r0, [r3, #0x14]          ; 020F79CC 140083e5
	ldr      r0, [r1]                 ; 020F79D0 000091e5
	ldr      r0, [r0, #0x1c]          ; 020F79D4 1c0090e5
	add      r0, r0, #0x400           ; 020F79D8 010b80e2
	strh     r2, [r0, #0xe6]          ; 020F79DC b62ec0e1
	bx       lr                       ; 020F79E0 1eff2fe1
	.word    0x0223B594          ; 020F79E4


Sub_020F79E8::
; Uses multiply instructions
; arm at 0x020F79E8, 0x60 bytes
; calls: Strcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020F79E8 f8402de9
	ldr      r7, [pc, #0x50]          ; 020F79EC 50709fe5
	mov      r4, #0x14                ; 020F79F0 1440a0e3
	ldr      r5, [r7]                 ; 020F79F4 005097e5
	smulbb   r4, r1, r4               ; 020F79F8 810464e1
	ldr      r1, [r5, #0x1c]          ; 020F79FC 1c1095e5
	mov      r6, r2                   ; 020F7A00 0260a0e1
	add      r5, r1, #0x3f0           ; 020F7A04 3f5e81e2
	mov      r1, r0                   ; 020F7A08 0010a0e1
	add      r0, r5, r4               ; 020F7A0C 040085e0
	mov      r5, r3                   ; 020F7A10 0350a0e1
	bl       Strcpy                   ; 020F7A14 888cfceb
	ldr      r0, [r7]                 ; 020F7A18 000097e5
	ldr      r0, [r0, #0x1c]          ; 020F7A1C 1c0090e5
	add      r0, r0, r4               ; 020F7A20 040080e0
	add      r0, r0, #0x400           ; 020F7A24 010b80e2
	strh     r6, [r0]                 ; 020F7A28 b060c0e1
	ldr      r0, [r7]                 ; 020F7A2C 000097e5
	ldr      r0, [r0, #0x1c]          ; 020F7A30 1c0090e5
	add      r0, r0, r4               ; 020F7A34 040080e0
	add      r0, r0, #0x400           ; 020F7A38 010b80e2
	strh     r5, [r0, #2]             ; 020F7A3C b250c0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020F7A40 f880bde8
	.word    0x0223B594          ; 020F7A44


CacheMpu_020F7A48::
; General logic (not yet identified)
; arm at 0x020F7A48, 0x44 bytes, class: cache_mpu
; calls: ResourceRefAcquire, Memset_020CA784
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020F7A48 10402de9
	mov      r4, #0                   ; 020F7A4C 0040a0e3
	mov      r0, r4                   ; 020F7A50 0400a0e1
	bl       ResourceRefAcquire       ; 020F7A54 b444feeb
	mov      r0, #3                   ; 020F7A58 0300a0e3
	bl       ResourceRefAcquire       ; 020F7A5C b244feeb
	mov      r0, #1                   ; 020F7A60 0100a0e3
	bl       ResourceRefAcquire       ; 020F7A64 b044feeb
	ldr      r1, [pc, #0x18]          ; 020F7A68 18109fe5
	mov      r0, r4                   ; 020F7A6C 0400a0e1
	ldr      r2, [r1]                 ; 020F7A70 002091e5
	mov      r1, #4                   ; 020F7A74 0410a0e3
	ldr      r2, [r2, #0x1c]          ; 020F7A78 1c2092e5
	add      r2, r2, #0x1c            ; 020F7A7C 1c2082e2
	bl       Memset_020CA784          ; 020F7A80 3f4bffeb
	pop      {r4, pc}                 ; 020F7A84 1080bde8
	.word    0x0223B594          ; 020F7A88

