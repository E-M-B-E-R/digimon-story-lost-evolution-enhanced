; filesys/filesys_0203D8DC.s  0x0203D8DC-0x0203FE44  (filesys)
; ROM file-system access. Categories are heuristic.

	.text


GamespySub_0203D8DC::
; References strings: "\pi\" | "Unexpected data was received from the se" | "\profileid\"
; Contains a loop
; arm at 0x0203D8DC, 0x844 bytes, class: filesys
; calls: Sub_020446F4, Strlen_0201EC70, Sub_02044AC8, Sub_0203B9A8, Sub_020447D0, Sub_020201C0, Sub_020418B8, Thunk_0201FCE8 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0203D8DC f84f2de9
	sub      sp, sp, #0x268           ; 0203D8E0 9adf4de2
	mov      sl, r0                   ; 0203D8E4 00a0a0e1
	mov      r5, r2                   ; 0203D8E8 0250a0e1
	mov      r4, #1                   ; 0203D8EC 0140a0e3
	mov      fp, r1                   ; 0203D8F0 01b0a0e1
	mov      r1, r5                   ; 0203D8F4 0510a0e1
	mov      r2, r4                   ; 0203D8F8 0420a0e1
	ldr      r6, [sl]                 ; 0203D8FC 00609ae5
	add      r7, sp, #0xec            ; 0203D900 ec708de2
	bl       Sub_020446F4             ; 0203D904 7a1b00eb
	cmp      r0, #0                   ; 0203D908 000050e3
	addne    sp, sp, #0x268           ; 0203D90C 9adf8d12
	movne    r0, #4                   ; 0203D910 0400a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203D914 f88fbd18
	; string "\pi\"
	ldr      r1, [pc, #0x780]         ; 0203D918 80179fe5
	mov      r0, r5                   ; 0203D91C 0500a0e1
	mov      r2, #4                   ; 0203D920 0420a0e3
	bl       Strlen_0201EC70          ; 0203D924 d184ffeb
	cmp      r0, #0                   ; 0203D928 000050e3
	beq      .loc_0203D960            ; 0203D92C 0b00000a
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0x76c]         ; 0203D930 6c279fe5
	mov      r0, sl                   ; 0203D934 0a00a0e1
	mov      r1, r4                   ; 0203D938 0410a0e1
	bl       Sub_02044AC8             ; 0203D93C 611c00eb
	mov      r5, #3                   ; 0203D940 0350a0e3
	mov      r0, sl                   ; 0203D944 0a00a0e1
	mov      r1, r5                   ; 0203D948 0510a0e1
	mov      r2, r4                   ; 0203D94C 0420a0e1
	bl       Sub_0203B9A8             ; 0203D950 14f8ffeb
	add      sp, sp, #0x268           ; 0203D954 9adf8de2
	mov      r0, r5                   ; 0203D958 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203D95C f88fbde8
.loc_0203D960:
	; string "\profileid\"
	ldr      r1, [pc, #0x740]         ; 0203D960 40179fe5
	mov      r0, r5                   ; 0203D964 0500a0e1
	mov      r2, r7                   ; 0203D968 0720a0e1
	mov      r3, #0x40                ; 0203D96C 4030a0e3
	bl       Sub_020447D0             ; 0203D970 961b00eb
	cmp      r0, #0                   ; 0203D974 000050e3
	bne      .loc_0203D9AC            ; 0203D978 0b00001a
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0x720]         ; 0203D97C 20279fe5
	mov      r0, sl                   ; 0203D980 0a00a0e1
	mov      r1, r4                   ; 0203D984 0410a0e1
	bl       Sub_02044AC8             ; 0203D988 4e1c00eb
	mov      r5, #3                   ; 0203D98C 0350a0e3
	mov      r0, sl                   ; 0203D990 0a00a0e1
	mov      r1, r5                   ; 0203D994 0510a0e1
	mov      r2, r4                   ; 0203D998 0420a0e1
	bl       Sub_0203B9A8             ; 0203D99C 01f8ffeb
	add      sp, sp, #0x268           ; 0203D9A0 9adf8de2
	mov      r0, r5                   ; 0203D9A4 0500a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203D9A8 f88fbde8
.loc_0203D9AC:
	mov      r0, r7                   ; 0203D9AC 0700a0e1
	bl       Sub_020201C0             ; 0203D9B0 028affeb
	mov      sb, r0                   ; 0203D9B4 0090a0e1
	add      r2, sp, #0x10            ; 0203D9B8 10208de2
	mov      r0, sl                   ; 0203D9BC 0a00a0e1
	mov      r1, sb                   ; 0203D9C0 0910a0e1
	bl       Sub_020418B8             ; 0203D9C4 bb0f00eb
	mov      r0, #0                   ; 0203D9C8 0000a0e3
	add      r7, sp, #0x178           ; 0203D9CC 5e7f8de2
	mov      r1, r0                   ; 0203D9D0 0010a0e1
	mov      r2, r0                   ; 0203D9D4 0020a0e1
	mov      r3, r0                   ; 0203D9D8 0030a0e1
	mov      r4, #7                   ; 0203D9DC 0740a0e3
.loc_0203D9E0:
	stm      r7!, {r0, r1, r2, r3}    ; 0203D9E0 0f00a7e8
	stm      r7!, {r0, r1, r2, r3}    ; 0203D9E4 0f00a7e8
	subs     r4, r4, #1               ; 0203D9E8 014054e2
	bne      .loc_0203D9E0            ; 0203D9EC fbffff1a
	stm      r7!, {r0, r1, r2, r3}    ; 0203D9F0 0f00a7e8
	add      r3, sp, #0xb8            ; 0203D9F4 b8308de2
	add      r1, sp, #0x66            ; 0203D9F8 66108de2
	add      r2, sp, #0xcd            ; 0203D9FC cd208de2
	add      r4, sp, #0x85            ; 0203DA00 85408de2
	add      r0, sp, #0x47            ; 0203DA04 47008de2
	str      r3, [sp, #0x17c]         ; 0203DA08 7c318de5
	add      r3, sp, #0x12c           ; 0203DA0C 4b3f8de2
	str      r1, [sp, #0x184]         ; 0203DA10 84118de5
	str      r4, [sp, #0x180]         ; 0203DA14 80418de5
	add      r4, sp, #0x14            ; 0203DA18 14408de2
	str      r0, [sp, #0x188]         ; 0203DA1C 88018de5
	str      r3, [sp, #0x18c]         ; 0203DA20 8c318de5
	; string "\nick\"
	ldr      r1, [pc, #0x680]         ; 0203DA24 80169fe5
	mov      r0, r5                   ; 0203DA28 0500a0e1
	mov      r3, #0x1f                ; 0203DA2C 1f30a0e3
	str      r2, [sp, #0x178]         ; 0203DA30 78218de5
	str      r4, [sp, #0x240]         ; 0203DA34 40428de5
	bl       Sub_020447D0             ; 0203DA38 641b00eb
	cmp      r0, #0                   ; 0203DA3C 000050e3
	ldreq    r0, [sp, #0x178]         ; 0203DA40 78019d05
	moveq    r1, #0                   ; 0203DA44 0010a003
	strbeq   r1, [r0]                 ; 0203DA48 0010c005
	ldr      r2, [sp, #0x17c]         ; 0203DA4C 7c219de5
	; string "\uniquenick\"
	ldr      r1, [pc, #0x658]         ; 0203DA50 58169fe5
	mov      r0, r5                   ; 0203DA54 0500a0e1
	mov      r3, #0x15                ; 0203DA58 1530a0e3
	mov      r4, #0                   ; 0203DA5C 0040a0e3
	bl       Sub_020447D0             ; 0203DA60 5a1b00eb
	cmp      r0, #0                   ; 0203DA64 000050e3
	ldreq    r0, [sp, #0x17c]         ; 0203DA68 7c019d05
	moveq    r1, r4                   ; 0203DA6C 0410a001
	strbeq   r1, [r0]                 ; 0203DA70 0010c005
	ldr      r2, [sp, #0x180]         ; 0203DA74 80219de5
	; string "\email\"
	ldr      r1, [pc, #0x634]         ; 0203DA78 34169fe5
	mov      r0, r5                   ; 0203DA7C 0500a0e1
	mov      r3, #0x33                ; 0203DA80 3330a0e3
	bl       Sub_020447D0             ; 0203DA84 511b00eb
	cmp      r0, #0                   ; 0203DA88 000050e3
	ldreq    r0, [sp, #0x180]         ; 0203DA8C 80019d05
	moveq    r1, #0                   ; 0203DA90 0010a003
	strbeq   r1, [r0]                 ; 0203DA94 0010c005
	ldr      r2, [sp, #0x184]         ; 0203DA98 84219de5
	; string "\firstname\"
	ldr      r1, [pc, #0x614]         ; 0203DA9C 14169fe5
	mov      r0, r5                   ; 0203DAA0 0500a0e1
	mov      r3, #0x1f                ; 0203DAA4 1f30a0e3
	bl       Sub_020447D0             ; 0203DAA8 481b00eb
	cmp      r0, #0                   ; 0203DAAC 000050e3
	ldreq    r0, [sp, #0x184]         ; 0203DAB0 84019d05
	moveq    r1, #0                   ; 0203DAB4 0010a003
	strbeq   r1, [r0]                 ; 0203DAB8 0010c005
	ldr      r2, [sp, #0x188]         ; 0203DABC 88219de5
	; string "\lastname\"
	ldr      r1, [pc, #0x5f4]         ; 0203DAC0 f4159fe5
	mov      r0, r5                   ; 0203DAC4 0500a0e1
	mov      r3, #0x1f                ; 0203DAC8 1f30a0e3
	bl       Sub_020447D0             ; 0203DACC 3f1b00eb
	cmp      r0, #0                   ; 0203DAD0 000050e3
	ldreq    r0, [sp, #0x188]         ; 0203DAD4 88019d05
	add      r7, sp, #0xec            ; 0203DAD8 ec708de2
	strbeq   r4, [r0]                 ; 0203DADC 0040c005
	mov      r4, #0x40                ; 0203DAE0 4040a0e3
	; string "\icquin\"
	ldr      r1, [pc, #0x5d4]         ; 0203DAE4 d4159fe5
	mov      r0, r5                   ; 0203DAE8 0500a0e1
	mov      r2, r7                   ; 0203DAEC 0720a0e1
	mov      r3, r4                   ; 0203DAF0 0430a0e1
	bl       Sub_020447D0             ; 0203DAF4 351b00eb
	cmp      r0, #0                   ; 0203DAF8 000050e3
	subeq    r0, r4, #0x41            ; 0203DAFC 41004402
	streq    r0, [sp, #0x190]         ; 0203DB00 90018d05
	beq      .loc_0203DB14            ; 0203DB04 0200000a
	mov      r0, r7                   ; 0203DB08 0700a0e1
	bl       Sub_020201C0             ; 0203DB0C ab89ffeb
	str      r0, [sp, #0x190]         ; 0203DB10 90018de5
.loc_0203DB14:
	ldr      r2, [sp, #0x18c]         ; 0203DB14 8c219de5
	; string "\homepage\"
	ldr      r1, [pc, #0x5a4]         ; 0203DB18 a4159fe5
	mov      r0, r5                   ; 0203DB1C 0500a0e1
	mov      r3, #0x4c                ; 0203DB20 4c30a0e3
	mov      r4, #0                   ; 0203DB24 0040a0e3
	bl       Sub_020447D0             ; 0203DB28 281b00eb
	cmp      r0, #0                   ; 0203DB2C 000050e3
	ldreq    r0, [sp, #0x18c]         ; 0203DB30 8c019d05
	moveq    r1, r4                   ; 0203DB34 0410a001
	strbeq   r1, [r0]                 ; 0203DB38 0010c005
	; string "\zipcode\"
	ldr      r1, [pc, #0x584]         ; 0203DB3C 84159fe5
	add      r2, sp, #0x194           ; 0203DB40 652f8de2
	mov      r0, r5                   ; 0203DB44 0500a0e1
	mov      r3, #0xb                 ; 0203DB48 0b30a0e3
	bl       Sub_020447D0             ; 0203DB4C 1f1b00eb
	cmp      r0, #0                   ; 0203DB50 000050e3
	moveq    r0, #0                   ; 0203DB54 0000a003
	add      r2, sp, #0x100           ; 0203DB58 012c8de2
	strbeq   r0, [sp, #0x194]         ; 0203DB5C 9401cd05
	; string "\countrycode\"
	ldr      r1, [pc, #0x564]         ; 0203DB60 64159fe5
	add      r2, r2, #0x9f            ; 0203DB64 9f2082e2
	mov      r0, r5                   ; 0203DB68 0500a0e1
	mov      r3, #3                   ; 0203DB6C 0330a0e3
	bl       Sub_020447D0             ; 0203DB70 161b00eb
	cmp      r0, #0                   ; 0203DB74 000050e3
	strbeq   r4, [sp, #0x19f]         ; 0203DB78 9f41cd05
	add      r4, sp, #0xec            ; 0203DB7C ec408de2
	; string "\lon\"
	ldr      r1, [pc, #0x548]         ; 0203DB80 48159fe5
	mov      r0, r5                   ; 0203DB84 0500a0e1
	mov      r2, r4                   ; 0203DB88 0420a0e1
	mov      r3, #0x40                ; 0203DB8C 4030a0e3
	bl       Sub_020447D0             ; 0203DB90 0e1b00eb
	cmp      r0, #0                   ; 0203DB94 000050e3
	moveq    r0, #0                   ; 0203DB98 0000a003
	streq    r0, [sp, #0x1a4]         ; 0203DB9C a4018d05
	beq      .loc_0203DBB4            ; 0203DBA0 0300000a
	mov      r0, r4                   ; 0203DBA4 0400a0e1
	bl       Thunk_0201FCE8           ; 0203DBA8 4e88ffeb
	bl       DoubleToFloat            ; 0203DBAC 8996ffeb
	str      r0, [sp, #0x1a4]         ; 0203DBB0 a4018de5
.loc_0203DBB4:
	add      r4, sp, #0xec            ; 0203DBB4 ec408de2
	; string "\lat\"
	ldr      r1, [pc, #0x514]         ; 0203DBB8 14159fe5
	mov      r0, r5                   ; 0203DBBC 0500a0e1
	mov      r2, r4                   ; 0203DBC0 0420a0e1
	mov      r3, #0x40                ; 0203DBC4 4030a0e3
	bl       Sub_020447D0             ; 0203DBC8 001b00eb
	cmp      r0, #0                   ; 0203DBCC 000050e3
	moveq    r0, #0                   ; 0203DBD0 0000a003
	streq    r0, [sp, #0x1a8]         ; 0203DBD4 a8018d05
	beq      .loc_0203DBEC            ; 0203DBD8 0300000a
	mov      r0, r4                   ; 0203DBDC 0400a0e1
	bl       Thunk_0201FCE8           ; 0203DBE0 4088ffeb
	bl       DoubleToFloat            ; 0203DBE4 7b96ffeb
	str      r0, [sp, #0x1a8]         ; 0203DBE8 a8018de5
.loc_0203DBEC:
	; string "\loc\"
	ldr      r1, [pc, #0x4e4]         ; 0203DBEC e4149fe5
	add      r2, sp, #0x1ac           ; 0203DBF0 6b2f8de2
	mov      r0, r5                   ; 0203DBF4 0500a0e1
	mov      r3, #0x80                ; 0203DBF8 8030a0e3
	mov      r4, #0                   ; 0203DBFC 0040a0e3
	bl       Sub_020447D0             ; 0203DC00 f21a00eb
	cmp      r0, #0                   ; 0203DC04 000050e3
	strbeq   r4, [sp, #0x1ac]         ; 0203DC08 ac41cd05
	add      r4, sp, #0xec            ; 0203DC0C ec408de2
	; string "\birthday\"
	ldr      r1, [pc, #0x4c4]         ; 0203DC10 c4149fe5
	mov      r0, r5                   ; 0203DC14 0500a0e1
	mov      r2, r4                   ; 0203DC18 0420a0e1
	mov      r3, #0x40                ; 0203DC1C 4030a0e3
	bl       Sub_020447D0             ; 0203DC20 ea1a00eb
	cmp      r0, #0                   ; 0203DC24 000050e3
	moveq    r0, #0                   ; 0203DC28 0000a003
	streq    r0, [sp, #0x22c]         ; 0203DC2C 2c028d05
	streq    r0, [sp, #0x230]         ; 0203DC30 30028d05
	streq    r0, [sp, #0x234]         ; 0203DC34 34028d05
	beq      .loc_0203DC6C            ; 0203DC38 0b00000a
	mov      r0, r4                   ; 0203DC3C 0400a0e1
	bl       Sub_020201C0             ; 0203DC40 5e89ffeb
	add      r4, sp, #0x234           ; 0203DC44 8d4f8de2
	mov      r1, r0                   ; 0203DC48 0010a0e1
	add      r2, sp, #0x22c           ; 0203DC4C 8b2f8de2
	add      r3, sp, #0x230           ; 0203DC50 233e8de2
	mov      r0, sl                   ; 0203DC54 0a00a0e1
	str      r4, [sp]                 ; 0203DC58 00408de5
	bl       GamespySub_0203D694      ; 0203DC5C 8cfeffeb
	cmp      r0, #0                   ; 0203DC60 000050e3
	addne    sp, sp, #0x268           ; 0203DC64 9adf8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203DC68 f88fbd18
.loc_0203DC6C:
	; string "\sex\"
	ldr      r1, [pc, #0x46c]         ; 0203DC6C 6c149fe5
	add      r2, sp, #0xec            ; 0203DC70 ec208de2
	mov      r0, r5                   ; 0203DC74 0500a0e1
	mov      r3, #0x40                ; 0203DC78 4030a0e3
	add      r7, sp, #0xec            ; 0203DC7C ec708de2
	bl       Sub_020447D0             ; 0203DC80 d21a00eb
	cmp      r0, #0                   ; 0203DC84 000050e3
	ldreq    r0, [pc, #0x454]         ; 0203DC88 54049f05
	streq    r0, [sp, #0x238]         ; 0203DC8C 38028d05
	beq      .loc_0203DCBC            ; 0203DC90 0900000a
	ldrsb    r0, [sp, #0xec]          ; 0203DC94 dc0edde1
	cmp      r0, #0x30                ; 0203DC98 300050e3
	moveq    r0, #0x500               ; 0203DC9C 050ca003
	streq    r0, [sp, #0x238]         ; 0203DCA0 38028d05
	beq      .loc_0203DCBC            ; 0203DCA4 0400000a
	cmp      r0, #0x31                ; 0203DCA8 310050e3
	ldreq    r0, [pc, #0x434]         ; 0203DCAC 34049f05
	streq    r0, [sp, #0x238]         ; 0203DCB0 38028d05
	ldrne    r0, [pc, #0x428]         ; 0203DCB4 28049f15
	strne    r0, [sp, #0x238]         ; 0203DCB8 38028d15
.loc_0203DCBC:
	mov      r4, #0x40                ; 0203DCBC 4040a0e3
	; string "\pmask\"
	ldr      r1, [pc, #0x424]         ; 0203DCC0 24149fe5
	mov      r0, r5                   ; 0203DCC4 0500a0e1
	mov      r2, r7                   ; 0203DCC8 0720a0e1
	mov      r3, r4                   ; 0203DCCC 0430a0e1
	bl       Sub_020447D0             ; 0203DCD0 be1a00eb
	cmp      r0, #0                   ; 0203DCD4 000050e3
	subeq    r0, r4, #0x41            ; 0203DCD8 41004402
	streq    r0, [sp, #0x23c]         ; 0203DCDC 3c028d05
	beq      .loc_0203DCF0            ; 0203DCE0 0200000a
	mov      r0, r7                   ; 0203DCE4 0700a0e1
	bl       Sub_020201C0             ; 0203DCE8 3489ffeb
	str      r0, [sp, #0x23c]         ; 0203DCEC 3c028de5
.loc_0203DCF0:
	ldr      r2, [sp, #0x240]         ; 0203DCF0 40229de5
	; string "\aim\"
	ldr      r1, [pc, #0x3f4]         ; 0203DCF4 f4139fe5
	mov      r0, r5                   ; 0203DCF8 0500a0e1
	mov      r3, #0x33                ; 0203DCFC 3330a0e3
	mov      r4, #0                   ; 0203DD00 0040a0e3
	bl       Sub_020447D0             ; 0203DD04 b11a00eb
	cmp      r0, #0                   ; 0203DD08 000050e3
	ldreq    r0, [sp, #0x240]         ; 0203DD0C 40029d05
	; string "\pic\"
	ldr      r1, [pc, #0x3dc]         ; 0203DD10 dc139fe5
	strbeq   r4, [r0]                 ; 0203DD14 0040c005
	add      r4, sp, #0xec            ; 0203DD18 ec408de2
	mov      r0, r5                   ; 0203DD1C 0500a0e1
	mov      r2, r4                   ; 0203DD20 0420a0e1
	mov      r3, #0x40                ; 0203DD24 4030a0e3
	bl       Sub_020447D0             ; 0203DD28 a81a00eb
	cmp      r0, #0                   ; 0203DD2C 000050e3
	moveq    r0, #0                   ; 0203DD30 0000a003
	streq    r0, [sp, #0x244]         ; 0203DD34 44028d05
	beq      .loc_0203DD48            ; 0203DD38 0200000a
	mov      r0, r4                   ; 0203DD3C 0400a0e1
	bl       Sub_020201C0             ; 0203DD40 1e89ffeb
	str      r0, [sp, #0x244]         ; 0203DD44 44028de5
.loc_0203DD48:
	add      r4, sp, #0xec            ; 0203DD48 ec408de2
	; string "\occ\"
	ldr      r1, [pc, #0x3a4]         ; 0203DD4C a4139fe5
	mov      r0, r5                   ; 0203DD50 0500a0e1
	mov      r2, r4                   ; 0203DD54 0420a0e1
	mov      r3, #0x40                ; 0203DD58 4030a0e3
	bl       Sub_020447D0             ; 0203DD5C 9b1a00eb
	cmp      r0, #0                   ; 0203DD60 000050e3
	moveq    r0, #0                   ; 0203DD64 0000a003
	streq    r0, [sp, #0x248]         ; 0203DD68 48028d05
	beq      .loc_0203DD7C            ; 0203DD6C 0200000a
	mov      r0, r4                   ; 0203DD70 0400a0e1
	bl       Sub_020201C0             ; 0203DD74 1189ffeb
	str      r0, [sp, #0x248]         ; 0203DD78 48028de5
.loc_0203DD7C:
	add      r4, sp, #0xec            ; 0203DD7C ec408de2
	; string "\ind\"
	ldr      r1, [pc, #0x374]         ; 0203DD80 74139fe5
	mov      r0, r5                   ; 0203DD84 0500a0e1
	mov      r2, r4                   ; 0203DD88 0420a0e1
	mov      r3, #0x40                ; 0203DD8C 4030a0e3
	bl       Sub_020447D0             ; 0203DD90 8e1a00eb
	cmp      r0, #0                   ; 0203DD94 000050e3
	moveq    r0, #0                   ; 0203DD98 0000a003
	streq    r0, [sp, #0x24c]         ; 0203DD9C 4c028d05
	beq      .loc_0203DDB0            ; 0203DDA0 0200000a
	mov      r0, r4                   ; 0203DDA4 0400a0e1
	bl       Sub_020201C0             ; 0203DDA8 0489ffeb
	str      r0, [sp, #0x24c]         ; 0203DDAC 4c028de5
.loc_0203DDB0:
	add      r4, sp, #0xec            ; 0203DDB0 ec408de2
	; string "\inc\"
	ldr      r1, [pc, #0x344]         ; 0203DDB4 44139fe5
	mov      r0, r5                   ; 0203DDB8 0500a0e1
	mov      r2, r4                   ; 0203DDBC 0420a0e1
	mov      r3, #0x40                ; 0203DDC0 4030a0e3
	bl       Sub_020447D0             ; 0203DDC4 811a00eb
	cmp      r0, #0                   ; 0203DDC8 000050e3
	moveq    r0, #0                   ; 0203DDCC 0000a003
	streq    r0, [sp, #0x250]         ; 0203DDD0 50028d05
	beq      .loc_0203DDE4            ; 0203DDD4 0200000a
	mov      r0, r4                   ; 0203DDD8 0400a0e1
	bl       Sub_020201C0             ; 0203DDDC f788ffeb
	str      r0, [sp, #0x250]         ; 0203DDE0 50028de5
.loc_0203DDE4:
	add      r4, sp, #0xec            ; 0203DDE4 ec408de2
	; string "\mar\"
	ldr      r1, [pc, #0x314]         ; 0203DDE8 14139fe5
	mov      r0, r5                   ; 0203DDEC 0500a0e1
	mov      r2, r4                   ; 0203DDF0 0420a0e1
	mov      r3, #0x40                ; 0203DDF4 4030a0e3
	bl       Sub_020447D0             ; 0203DDF8 741a00eb
	cmp      r0, #0                   ; 0203DDFC 000050e3
	moveq    r0, #0                   ; 0203DE00 0000a003
	streq    r0, [sp, #0x254]         ; 0203DE04 54028d05
	beq      .loc_0203DE18            ; 0203DE08 0200000a
	mov      r0, r4                   ; 0203DE0C 0400a0e1
	bl       Sub_020201C0             ; 0203DE10 ea88ffeb
	str      r0, [sp, #0x254]         ; 0203DE14 54028de5
.loc_0203DE18:
	add      r4, sp, #0xec            ; 0203DE18 ec408de2
	; string "\chc\"
	ldr      r1, [pc, #0x2e4]         ; 0203DE1C e4129fe5
	mov      r0, r5                   ; 0203DE20 0500a0e1
	mov      r2, r4                   ; 0203DE24 0420a0e1
	mov      r3, #0x40                ; 0203DE28 4030a0e3
	bl       Sub_020447D0             ; 0203DE2C 671a00eb
	cmp      r0, #0                   ; 0203DE30 000050e3
	moveq    r0, #0                   ; 0203DE34 0000a003
	streq    r0, [sp, #0x258]         ; 0203DE38 58028d05
	beq      .loc_0203DE4C            ; 0203DE3C 0200000a
	mov      r0, r4                   ; 0203DE40 0400a0e1
	bl       Sub_020201C0             ; 0203DE44 dd88ffeb
	str      r0, [sp, #0x258]         ; 0203DE48 58028de5
.loc_0203DE4C:
	add      r4, sp, #0xec            ; 0203DE4C ec408de2
	; string "\i1\"
	ldr      r1, [pc, #0x2b4]         ; 0203DE50 b4129fe5
	mov      r0, r5                   ; 0203DE54 0500a0e1
	mov      r2, r4                   ; 0203DE58 0420a0e1
	mov      r3, #0x40                ; 0203DE5C 4030a0e3
	bl       Sub_020447D0             ; 0203DE60 5a1a00eb
	cmp      r0, #0                   ; 0203DE64 000050e3
	moveq    r0, #0                   ; 0203DE68 0000a003
	streq    r0, [sp, #0x25c]         ; 0203DE6C 5c028d05
	beq      .loc_0203DE80            ; 0203DE70 0200000a
	mov      r0, r4                   ; 0203DE74 0400a0e1
	bl       Sub_020201C0             ; 0203DE78 d088ffeb
	str      r0, [sp, #0x25c]         ; 0203DE7C 5c028de5
.loc_0203DE80:
	add      r4, sp, #0xec            ; 0203DE80 ec408de2
	; string "\o1\"
	ldr      r1, [pc, #0x284]         ; 0203DE84 84129fe5
	mov      r0, r5                   ; 0203DE88 0500a0e1
	mov      r2, r4                   ; 0203DE8C 0420a0e1
	mov      r3, #0x40                ; 0203DE90 4030a0e3
	bl       Sub_020447D0             ; 0203DE94 4d1a00eb
	cmp      r0, #0                   ; 0203DE98 000050e3
	moveq    r0, #0                   ; 0203DE9C 0000a003
	streq    r0, [sp, #0x260]         ; 0203DEA0 60028d05
	beq      .loc_0203DEB4            ; 0203DEA4 0200000a
	mov      r0, r4                   ; 0203DEA8 0400a0e1
	bl       Sub_020201C0             ; 0203DEAC c388ffeb
	str      r0, [sp, #0x260]         ; 0203DEB0 60028de5
.loc_0203DEB4:
	add      r4, sp, #0xec            ; 0203DEB4 ec408de2
	; string "\conn\"
	ldr      r1, [pc, #0x254]         ; 0203DEB8 54129fe5
	mov      r0, r5                   ; 0203DEBC 0500a0e1
	mov      r2, r4                   ; 0203DEC0 0420a0e1
	mov      r3, #0x40                ; 0203DEC4 4030a0e3
	bl       Sub_020447D0             ; 0203DEC8 401a00eb
	cmp      r0, #0                   ; 0203DECC 000050e3
	moveq    r0, #0                   ; 0203DED0 0000a003
	streq    r0, [sp, #0x264]         ; 0203DED4 64028d05
	beq      .loc_0203DEE8            ; 0203DED8 0200000a
	mov      r0, r4                   ; 0203DEDC 0400a0e1
	bl       Sub_020201C0             ; 0203DEE0 b688ffeb
	str      r0, [sp, #0x264]         ; 0203DEE4 64028de5
.loc_0203DEE8:
	; string "\sig\"
	ldr      r1, [pc, #0x228]         ; 0203DEE8 28129fe5
	add      r2, sp, #0xec            ; 0203DEEC ec208de2
	mov      r0, r5                   ; 0203DEF0 0500a0e1
	mov      r3, #0x40                ; 0203DEF4 4030a0e3
	bl       Sub_020447D0             ; 0203DEF8 341a00eb
	cmp      r0, #0                   ; 0203DEFC 000050e3
	bne      .loc_0203DF38            ; 0203DF00 0c00001a
	mov      r5, #1                   ; 0203DF04 0150a0e3
	; string "Unexpected data was received from the server."
	ldr      r2, [pc, #0x194]         ; 0203DF08 94219fe5
	mov      r0, sl                   ; 0203DF0C 0a00a0e1
	mov      r1, r5                   ; 0203DF10 0510a0e1
	bl       Sub_02044AC8             ; 0203DF14 eb1a00eb
	mov      r4, #3                   ; 0203DF18 0340a0e3
	mov      r0, sl                   ; 0203DF1C 0a00a0e1
	mov      r1, r4                   ; 0203DF20 0410a0e1
	mov      r2, r5                   ; 0203DF24 0520a0e1
	bl       Sub_0203B9A8             ; 0203DF28 9ef6ffeb
	add      sp, sp, #0x268           ; 0203DF2C 9adf8de2
	mov      r0, r4                   ; 0203DF30 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203DF34 f88fbde8
.loc_0203DF38:
	ldr      r7, [r6, #0x5d4]         ; 0203DF38 d47596e5
	ldr      r8, [r6, #0x100]         ; 0203DF3C 008196e5
	cmp      r7, #0                   ; 0203DF40 000057e3
	beq      .loc_0203DF94            ; 0203DF44 1200000a
	mov      r5, #0x66                ; 0203DF48 6650a0e3
	mov      r4, #1                   ; 0203DF4C 0140a0e3
.loc_0203DF50:
	ldr      r0, [r7, #0x10]          ; 0203DF50 100097e5
	cmp      r0, sb                   ; 0203DF54 090050e1
	ldreq    r0, [r7]                 ; 0203DF58 00009705
	cmpeq    r0, #0x65                ; 0203DF5C 65005003
	bne      .loc_0203DF88            ; 0203DF60 0800001a
	ldr      r0, [sp, #0x10]          ; 0203DF64 10009de5
	cmp      r0, #0                   ; 0203DF68 000050e3
	bne      .loc_0203DF80            ; 0203DF6C 0300001a
	mov      r0, sl                   ; 0203DF70 0a00a0e1
	mov      r1, sb                   ; 0203DF74 0910a0e1
	bl       GamespySub_02041800      ; 0203DF78 200e00eb
	str      r0, [sp, #0x10]          ; 0203DF7C 10008de5
.loc_0203DF80:
	mov      r8, r4                   ; 0203DF80 0480a0e1
	str      r5, [r7]                 ; 0203DF84 005087e5
.loc_0203DF88:
	ldr      r7, [r7, #0x4c]          ; 0203DF88 4c7097e5
	cmp      r7, #0                   ; 0203DF8C 000057e3
	bne      .loc_0203DF50            ; 0203DF90 eeffff1a
.loc_0203DF94:
	ldr      r0, [sp, #0x10]          ; 0203DF94 10009de5
	cmp      r0, #0                   ; 0203DF98 000050e3
	bne      .loc_0203DFBC            ; 0203DF9C 0600001a
	ldr      r0, [r6, #0x100]         ; 0203DFA0 000196e5
	cmp      r0, #0                   ; 0203DFA4 000050e3
	beq      .loc_0203DFBC            ; 0203DFA8 0300000a
	mov      r0, sl                   ; 0203DFAC 0a00a0e1
	mov      r1, sb                   ; 0203DFB0 0910a0e1
	bl       GamespySub_02041800      ; 0203DFB4 110e00eb
	str      r0, [sp, #0x10]          ; 0203DFB8 10008de5
.loc_0203DFBC:
	cmp      r8, #0                   ; 0203DFBC 000058e3
	beq      .loc_0203DFEC            ; 0203DFC0 0900000a
	ldr      r0, [sp, #0x10]          ; 0203DFC4 10009de5
	ldr      r0, [r0, #0x1c]          ; 0203DFC8 1c0090e5
	bl       Sub_02035FE4             ; 0203DFCC 04e0ffeb
	ldr      r2, [sp, #0x10]          ; 0203DFD0 10209de5
	mov      r1, #0                   ; 0203DFD4 0010a0e3
	add      r0, sp, #0xec            ; 0203DFD8 ec008de2
	str      r1, [r2, #0x1c]          ; 0203DFDC 1c1082e5
	bl       Sub_02035838             ; 0203DFE0 14deffeb
	ldr      r1, [sp, #0x10]          ; 0203DFE4 10109de5
	str      r0, [r1, #0x1c]          ; 0203DFE8 1c0081e5
.loc_0203DFEC:
	ldr      r0, [r6, #0x100]         ; 0203DFEC 000196e5
	cmp      r0, #0                   ; 0203DFF0 000050e3
	beq      .loc_0203E008            ; 0203DFF4 0300000a
	ldr      r1, [sp, #0x10]          ; 0203DFF8 10109de5
	add      r2, sp, #0x178           ; 0203DFFC 5e2f8de2
	mov      r0, sl                   ; 0203E000 0a00a0e1
	bl       GamespySub_0203F178      ; 0203E004 5b0400eb
.loc_0203E008:
	ldr      r1, [fp, #0xc]           ; 0203E008 0c109be5
	ldr      r0, [fp, #0x10]          ; 0203E00C 10009be5
	str      r1, [sp, #8]             ; 0203E010 08108de5
	str      r0, [sp, #0xc]           ; 0203E014 0c008de5
	cmp      r1, #0                   ; 0203E018 000051e3
	add      r5, sp, #8               ; 0203E01C 08508de2
	beq      .loc_0203E088            ; 0203E020 1800000a
	mov      r0, #0x204               ; 0203E024 810fa0e3
	bl       Sub_02035FB4             ; 0203E028 e1dfffeb
	movs     r4, r0                   ; 0203E02C 0040b0e1
	bne      .loc_0203E04C            ; 0203E030 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0xe0]          ; 0203E034 e0109fe5
	mov      r0, sl                   ; 0203E038 0a00a0e1
	bl       Sub_02044AEC             ; 0203E03C aa1a00eb
	add      sp, sp, #0x268           ; 0203E040 9adf8de2
	mov      r0, #1                   ; 0203E044 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203E048 f88fbde8
.loc_0203E04C:
	add      r0, sp, #0x178           ; 0203E04C 5e0f8de2
	mov      r1, r4                   ; 0203E050 0410a0e1
	bl       Sub_0203D700             ; 0203E054 a9fdffeb
	mov      r0, #0                   ; 0203E058 0000a0e3
	stm      r4, {r0, sb}             ; 0203E05C 010284e8
	str      fp, [sp]                 ; 0203E060 00b08de5
	mov      r1, #0                   ; 0203E064 0010a0e3
	str      r1, [sp, #4]             ; 0203E068 04108de5
	mov      r0, sl                   ; 0203E06C 0a00a0e1
	mov      r3, r4                   ; 0203E070 0430a0e1
	ldm      r5, {r1, r2}             ; 0203E074 060095e8
	bl       Sub_0203BA2C             ; 0203E078 6bf6ffeb
	cmp      r0, #0                   ; 0203E07C 000050e3
	addne    sp, sp, #0x268           ; 0203E080 9adf8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203E084 f88fbd18
.loc_0203E088:
	mov      r0, sl                   ; 0203E088 0a00a0e1
	mov      r1, fp                   ; 0203E08C 0b10a0e1
	bl       Sub_0203FD6C             ; 0203E090 350700eb
	mov      r0, #0                   ; 0203E094 0000a0e3
	add      sp, sp, #0x268           ; 0203E098 9adf8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203E09C f88fbde8
	; ptr to string "\pi\"
	.word    0x0214D3EC          ; 0203E0A0
	; ptr to string "Unexpected data was received from the server."
	.word    0x0214D3F4          ; 0203E0A4
	; ptr to string "\profileid\"
	.word    0x0214D424          ; 0203E0A8
	; ptr to string "\nick\"
	.word    0x0214D430          ; 0203E0AC
	; ptr to string "\uniquenick\"
	.word    0x0214D438          ; 0203E0B0
	; ptr to string "\email\"
	.word    0x0214D448          ; 0203E0B4
	; ptr to string "\firstname\"
	.word    0x0214D450          ; 0203E0B8
	; ptr to string "\lastname\"
	.word    0x0214D45C          ; 0203E0BC
	; ptr to string "\icquin\"
	.word    0x0214D468          ; 0203E0C0
	; ptr to string "\homepage\"
	.word    0x0214D474          ; 0203E0C4
	; ptr to string "\zipcode\"
	.word    0x0214D480          ; 0203E0C8
	; ptr to string "\countrycode\"
	.word    0x0214D48C          ; 0203E0CC
	; ptr to string "\lon\"
	.word    0x0214D49C          ; 0203E0D0
	; ptr to string "\lat\"
	.word    0x0214D4A4          ; 0203E0D4
	; ptr to string "\loc\"
	.word    0x0214D4AC          ; 0203E0D8
	; ptr to string "\birthday\"
	.word    0x0214D4B4          ; 0203E0DC
	; ptr to string "\sex\"
	.word    0x0214D4C0          ; 0203E0E0
	.word    0x00000502          ; 0203E0E4
	.word    0x00000501          ; 0203E0E8
	; ptr to string "\pmask\"
	.word    0x0214D4C8          ; 0203E0EC
	; ptr to string "\aim\"
	.word    0x0214D4D0          ; 0203E0F0
	; ptr to string "\pic\"
	.word    0x0214D4D8          ; 0203E0F4
	; ptr to string "\occ\"
	.word    0x0214D4E0          ; 0203E0F8
	; ptr to string "\ind\"
	.word    0x0214D4E8          ; 0203E0FC
	; ptr to string "\inc\"
	.word    0x0214D4F0          ; 0203E100
	; ptr to string "\mar\"
	.word    0x0214D4F8          ; 0203E104
	; ptr to string "\chc\"
	.word    0x0214D500          ; 0203E108
	; ptr to string "\i1\"
	.word    0x0214D508          ; 0203E10C
	; ptr to string "\o1\"
	.word    0x0214D510          ; 0203E110
	; ptr to string "\conn\"
	.word    0x0214D518          ; 0203E114
	; ptr to string "\sig\"
	.word    0x0214D520          ; 0203E118
	; ptr to string "Out of memory."
	.word    0x0214D528          ; 0203E11C


Gamespy_0203E120::
; References strings: "\updatepro\\sesskey\" | "\partnerid\" | "\final\"
; arm at 0x0203E120, 0xE8 bytes
; calls: TextDrawCstr, Sub_0203B0CC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0203E120 70402de9
	mov      r6, r0                   ; 0203E124 0060a0e1
	ldr      r4, [r6]                 ; 0203E128 004096e5
	mov      r5, r1                   ; 0203E12C 0150a0e1
	ldr      r2, [r4, #0x5e8]         ; 0203E130 e82594e5
	cmp      r2, #0                   ; 0203E134 000052e3
	ble      .loc_0203E19C            ; 0203E138 170000da
	; string "\updatepro\\sesskey\"
	ldr      r2, [pc, #0xb4]          ; 0203E13C b4209fe5
	bl       TextDrawCstr             ; 0203E140 d5f3ffeb
	ldr      r2, [r4, #0x198]         ; 0203E144 982194e5
	mov      r0, r6                   ; 0203E148 0600a0e1
	mov      r1, r5                   ; 0203E14C 0510a0e1
	bl       Sub_0203B0CC             ; 0203E150 ddf3ffeb
	ldr      r2, [r4, #0x5e0]         ; 0203E154 e02594e5
	mov      r0, r6                   ; 0203E158 0600a0e1
	mov      r1, r5                   ; 0203E15C 0510a0e1
	bl       TextDrawCstr             ; 0203E160 cdf3ffeb
	; string "\partnerid\"
	ldr      r2, [pc, #0x90]          ; 0203E164 90209fe5
	mov      r0, r6                   ; 0203E168 0600a0e1
	mov      r1, r5                   ; 0203E16C 0510a0e1
	bl       TextDrawCstr             ; 0203E170 c9f3ffeb
	mov      r0, r6                   ; 0203E174 0600a0e1
	mov      r1, r5                   ; 0203E178 0510a0e1
	ldr      r2, [r4, #0x1a4]         ; 0203E17C a42194e5
	bl       Sub_0203B0CC             ; 0203E180 d1f3ffeb
	mov      r0, r6                   ; 0203E184 0600a0e1
	mov      r1, r5                   ; 0203E188 0510a0e1
	; string "\final\"
	ldr      r2, [pc, #0x6c]          ; 0203E18C 6c209fe5
	bl       TextDrawCstr             ; 0203E190 c1f3ffeb
	mov      r0, #0                   ; 0203E194 0000a0e3
	str      r0, [r4, #0x5e8]         ; 0203E198 e80584e5
.loc_0203E19C:
	ldr      r0, [r4, #0x5f8]         ; 0203E19C f80594e5
	cmp      r0, #0                   ; 0203E1A0 000050e3
	ble      .loc_0203E1F0            ; 0203E1A4 110000da
	; string "\updateui\\sesskey\"
	ldr      r2, [pc, #0x54]          ; 0203E1A8 54209fe5
	mov      r0, r6                   ; 0203E1AC 0600a0e1
	mov      r1, r5                   ; 0203E1B0 0510a0e1
	bl       TextDrawCstr             ; 0203E1B4 b8f3ffeb
	ldr      r2, [r4, #0x198]         ; 0203E1B8 982194e5
	mov      r0, r6                   ; 0203E1BC 0600a0e1
	mov      r1, r5                   ; 0203E1C0 0510a0e1
	bl       Sub_0203B0CC             ; 0203E1C4 c0f3ffeb
	ldr      r2, [r4, #0x5f0]         ; 0203E1C8 f02594e5
	mov      r0, r6                   ; 0203E1CC 0600a0e1
	mov      r1, r5                   ; 0203E1D0 0510a0e1
	bl       TextDrawCstr             ; 0203E1D4 b0f3ffeb
	; string "\final\"
	ldr      r2, [pc, #0x20]          ; 0203E1D8 20209fe5
	mov      r0, r6                   ; 0203E1DC 0600a0e1
	mov      r1, r5                   ; 0203E1E0 0510a0e1
	bl       TextDrawCstr             ; 0203E1E4 acf3ffeb
	mov      r0, #0                   ; 0203E1E8 0000a0e3
	str      r0, [r4, #0x5f8]         ; 0203E1EC f80584e5
.loc_0203E1F0:
	mov      r0, #0                   ; 0203E1F0 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0203E1F4 7080bde8
	; ptr to string "\updatepro\\sesskey\"
	.word    0x0214D538          ; 0203E1F8
	; ptr to string "\partnerid\"
	.word    0x0214D550          ; 0203E1FC
	; ptr to string "\final\"
	.word    0x0214D55C          ; 0203E200
	; ptr to string "\updateui\\sesskey\"
	.word    0x0214D564          ; 0203E204


Sub_0203E208::
; General logic (not yet identified)
; arm at 0x0203E208, 0x40 bytes
; calls: TextDrawCstr
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0203E208 70402de9
	mov      r6, r0                   ; 0203E20C 0060a0e1
	ldr      r4, [r6]                 ; 0203E210 004096e5
	mov      r5, r2                   ; 0203E214 0250a0e1
	mov      r2, r1                   ; 0203E218 0120a0e1
	add      r1, r4, #0x5e0           ; 0203E21C 5e1e84e2
	bl       TextDrawCstr             ; 0203E220 9df3ffeb
	cmp      r0, #0                   ; 0203E224 000050e3
	popne    {r4, r5, r6, pc}         ; 0203E228 7080bd18
	mov      r0, r6                   ; 0203E22C 0600a0e1
	mov      r2, r5                   ; 0203E230 0520a0e1
	add      r1, r4, #0x5e0           ; 0203E234 5e1e84e2
	bl       TextDrawCstr             ; 0203E238 97f3ffeb
	cmp      r0, #0                   ; 0203E23C 000050e3
	moveq    r0, #0                   ; 0203E240 0000a003
	pop      {r4, r5, r6, pc}         ; 0203E244 7080bde8


Sub_0203E248::
; General logic (not yet identified)
; arm at 0x0203E248, 0x40 bytes
; calls: TextDrawCstr
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0203E248 70402de9
	mov      r6, r0                   ; 0203E24C 0060a0e1
	ldr      r4, [r6]                 ; 0203E250 004096e5
	mov      r5, r2                   ; 0203E254 0250a0e1
	mov      r2, r1                   ; 0203E258 0120a0e1
	add      r1, r4, #0x5f0           ; 0203E25C 5f1e84e2
	bl       TextDrawCstr             ; 0203E260 8df3ffeb
	cmp      r0, #0                   ; 0203E264 000050e3
	popne    {r4, r5, r6, pc}         ; 0203E268 7080bd18
	mov      r0, r6                   ; 0203E26C 0600a0e1
	mov      r2, r5                   ; 0203E270 0520a0e1
	add      r1, r4, #0x5f0           ; 0203E274 5f1e84e2
	bl       TextDrawCstr             ; 0203E278 87f3ffeb
	cmp      r0, #0                   ; 0203E27C 000050e3
	moveq    r0, #0                   ; 0203E280 0000a003
	pop      {r4, r5, r6, pc}         ; 0203E284 7080bde8


Sub_0203E288::
; References strings: "Invalid zipcode." | "\zipcode\" | "\sex\"
; arm at 0x0203E288, 0x4D4 bytes
; calls: Sub_02044AEC, Sub_02004F4C, Sub_0203E208, Sub_0203E248
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0203E288 38402de9
	sub      sp, sp, #0x10            ; 0203E28C 10d04de2
	sub      r1, r1, #6               ; 0203E290 061041e2
	sub      r1, r1, #0x700           ; 0203E294 071c41e2
	mov      r5, r0                   ; 0203E298 0050a0e1
	cmp      r1, #0x18                ; 0203E29C 180051e3
	add      r4, sp, #0               ; 0203E2A0 00408de2
	addls    pc, pc, r1, lsl #2       ; 0203E2A4 01f18f90
	b        .loc_0203E6D0            ; 0203E2A8 080100ea
.loc_0203E2AC:
	b        .loc_0203E3E4            ; 0203E2AC 4c0000ea
.loc_0203E2B0:
	b        .loc_0203E6D0            ; 0203E2B0 060100ea
.loc_0203E2B4:
	b        .loc_0203E310            ; 0203E2B4 150000ea
.loc_0203E2B8:
	b        .loc_0203E6D0            ; 0203E2B8 040100ea
.loc_0203E2BC:
	b        .loc_0203E6D0            ; 0203E2BC 030100ea
.loc_0203E2C0:
	b        .loc_0203E358            ; 0203E2C0 240000ea
.loc_0203E2C4:
	b        .loc_0203E410            ; 0203E2C4 510000ea
.loc_0203E2C8:
	b        .loc_0203E43C            ; 0203E2C8 5b0000ea
.loc_0203E2CC:
	b        .loc_0203E468            ; 0203E2CC 650000ea
.loc_0203E2D0:
	b        .loc_0203E6D0            ; 0203E2D0 fe0000ea
.loc_0203E2D4:
	b        .loc_0203E4A0            ; 0203E2D4 710000ea
.loc_0203E2D8:
	b        .loc_0203E6D0            ; 0203E2D8 fc0000ea
.loc_0203E2DC:
	b        .loc_0203E4D8            ; 0203E2DC 7d0000ea
.loc_0203E2E0:
	b        .loc_0203E510            ; 0203E2E0 8a0000ea
.loc_0203E2E4:
	b        .loc_0203E53C            ; 0203E2E4 940000ea
.loc_0203E2E8:
	b        .loc_0203E568            ; 0203E2E8 9e0000ea
.loc_0203E2EC:
	b        .loc_0203E6D0            ; 0203E2EC f70000ea
.loc_0203E2F0:
	b        .loc_0203E6D0            ; 0203E2F0 f60000ea
.loc_0203E2F4:
	b        .loc_0203E59C            ; 0203E2F4 a80000ea
.loc_0203E2F8:
	b        .loc_0203E5C8            ; 0203E2F8 b20000ea
.loc_0203E2FC:
	b        .loc_0203E5F4            ; 0203E2FC bc0000ea
.loc_0203E300:
	b        .loc_0203E620            ; 0203E300 c60000ea
.loc_0203E304:
	b        .loc_0203E64C            ; 0203E304 d00000ea
.loc_0203E308:
	b        .loc_0203E678            ; 0203E308 da0000ea
.loc_0203E30C:
	b        .loc_0203E6A4            ; 0203E30C e40000ea
.loc_0203E310:
	cmp      r2, #0                   ; 0203E310 000052e3
	bge      .loc_0203E32C            ; 0203E314 040000aa
	; string "Invalid zipcode."
	ldr      r1, [pc, #0x3d4]         ; 0203E318 d4139fe5
	bl       Sub_02044AEC             ; 0203E31C f21900eb
	add      sp, sp, #0x10            ; 0203E320 10d08de2
	mov      r0, #2                   ; 0203E324 0200a0e3
	pop      {r3, r4, r5, pc}         ; 0203E328 3880bde8
.loc_0203E32C:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x3c4]         ; 0203E32C c4139fe5
	mov      r0, r4                   ; 0203E330 0400a0e1
	bl       Sub_02004F4C             ; 0203E334 041bffeb
	; string "\zipcode\"
	ldr      r1, [pc, #0x3bc]         ; 0203E338 bc139fe5
	mov      r0, r5                   ; 0203E33C 0500a0e1
	mov      r2, r4                   ; 0203E340 0420a0e1
	bl       Sub_0203E208             ; 0203E344 afffffeb
	cmp      r0, #0                   ; 0203E348 000050e3
	beq      .loc_0203E6E8            ; 0203E34C e500000a
	add      sp, sp, #0x10            ; 0203E350 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E354 3880bde8
.loc_0203E358:
	cmp      r2, #0x500               ; 0203E358 050c52e3
	beq      .loc_0203E37C            ; 0203E35C 0600000a
	ldr      r1, [pc, #0x398]         ; 0203E360 98139fe5
	cmp      r2, r1                   ; 0203E364 010052e1
	beq      .loc_0203E398            ; 0203E368 0a00000a
	add      r1, r1, #1               ; 0203E36C 011081e2
	cmp      r2, r1                   ; 0203E370 010052e1
	beq      .loc_0203E3B4            ; 0203E374 0e00000a
	b        .loc_0203E3D0            ; 0203E378 140000ea
.loc_0203E37C:
	; string "\sex\"
	ldr      r1, [pc, #0x380]         ; 0203E37C 80139fe5
	; ptr 0x0214D590
	ldr      r2, [pc, #0x380]         ; 0203E380 80239fe5
	bl       Sub_0203E208             ; 0203E384 9fffffeb
	cmp      r0, #0                   ; 0203E388 000050e3
	beq      .loc_0203E6E8            ; 0203E38C d500000a
	add      sp, sp, #0x10            ; 0203E390 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E394 3880bde8
.loc_0203E398:
	; string "\sex\"
	ldr      r1, [pc, #0x364]         ; 0203E398 64139fe5
	; ptr 0x0214D594
	ldr      r2, [pc, #0x368]         ; 0203E39C 68239fe5
	bl       Sub_0203E208             ; 0203E3A0 98ffffeb
	cmp      r0, #0                   ; 0203E3A4 000050e3
	beq      .loc_0203E6E8            ; 0203E3A8 ce00000a
	add      sp, sp, #0x10            ; 0203E3AC 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E3B0 3880bde8
.loc_0203E3B4:
	; string "\sex\"
	ldr      r1, [pc, #0x348]         ; 0203E3B4 48139fe5
	; ptr 0x0214D598
	ldr      r2, [pc, #0x350]         ; 0203E3B8 50239fe5
	bl       Sub_0203E208             ; 0203E3BC 91ffffeb
	cmp      r0, #0                   ; 0203E3C0 000050e3
	beq      .loc_0203E6E8            ; 0203E3C4 c700000a
	add      sp, sp, #0x10            ; 0203E3C8 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E3CC 3880bde8
.loc_0203E3D0:
	; string "Invalid sex."
	ldr      r1, [pc, #0x33c]         ; 0203E3D0 3c139fe5
	bl       Sub_02044AEC             ; 0203E3D4 c41900eb
	add      sp, sp, #0x10            ; 0203E3D8 10d08de2
	mov      r0, #2                   ; 0203E3DC 0200a0e3
	pop      {r3, r4, r5, pc}         ; 0203E3E0 3880bde8
.loc_0203E3E4:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x30c]         ; 0203E3E4 0c139fe5
	mov      r0, r4                   ; 0203E3E8 0400a0e1
	bl       Sub_02004F4C             ; 0203E3EC d61affeb
	; string "\icquin\"
	ldr      r1, [pc, #0x320]         ; 0203E3F0 20139fe5
	mov      r0, r5                   ; 0203E3F4 0500a0e1
	mov      r2, r4                   ; 0203E3F8 0420a0e1
	bl       Sub_0203E208             ; 0203E3FC 81ffffeb
	cmp      r0, #0                   ; 0203E400 000050e3
	beq      .loc_0203E6E8            ; 0203E404 b700000a
	add      sp, sp, #0x10            ; 0203E408 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E40C 3880bde8
.loc_0203E410:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x2e0]         ; 0203E410 e0129fe5
	mov      r0, r4                   ; 0203E414 0400a0e1
	bl       Sub_02004F4C             ; 0203E418 cb1affeb
	; string "\cpubrandid\"
	ldr      r1, [pc, #0x2f8]         ; 0203E41C f8129fe5
	mov      r0, r5                   ; 0203E420 0500a0e1
	mov      r2, r4                   ; 0203E424 0420a0e1
	bl       Sub_0203E248             ; 0203E428 86ffffeb
	cmp      r0, #0                   ; 0203E42C 000050e3
	beq      .loc_0203E6E8            ; 0203E430 ac00000a
	add      sp, sp, #0x10            ; 0203E434 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E438 3880bde8
.loc_0203E43C:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x2b4]         ; 0203E43C b4129fe5
	mov      r0, r4                   ; 0203E440 0400a0e1
	bl       Sub_02004F4C             ; 0203E444 c01affeb
	; string "\cpuspeed\"
	ldr      r1, [pc, #0x2d0]         ; 0203E448 d0129fe5
	mov      r0, r5                   ; 0203E44C 0500a0e1
	mov      r2, r4                   ; 0203E450 0420a0e1
	bl       Sub_0203E248             ; 0203E454 7bffffeb
	cmp      r0, #0                   ; 0203E458 000050e3
	beq      .loc_0203E6E8            ; 0203E45C a100000a
	add      sp, sp, #0x10            ; 0203E460 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E464 3880bde8
.loc_0203E468:
	asr      r0, r2, #3               ; 0203E468 c201a0e1
	add      r2, r2, r0, lsr #28      ; 0203E46C 202e82e0
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x280]         ; 0203E470 80129fe5
	mov      r0, r4                   ; 0203E474 0400a0e1
	asr      r2, r2, #4               ; 0203E478 4222a0e1
	bl       Sub_02004F4C             ; 0203E47C b21affeb
	; string "\memory\"
	ldr      r1, [pc, #0x29c]         ; 0203E480 9c129fe5
	mov      r0, r5                   ; 0203E484 0500a0e1
	mov      r2, r4                   ; 0203E488 0420a0e1
	bl       Sub_0203E248             ; 0203E48C 6dffffeb
	cmp      r0, #0                   ; 0203E490 000050e3
	beq      .loc_0203E6E8            ; 0203E494 9300000a
	add      sp, sp, #0x10            ; 0203E498 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E49C 3880bde8
.loc_0203E4A0:
	asr      r0, r2, #1               ; 0203E4A0 c200a0e1
	add      r2, r2, r0, lsr #30      ; 0203E4A4 202f82e0
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x248]         ; 0203E4A8 48129fe5
	mov      r0, r4                   ; 0203E4AC 0400a0e1
	asr      r2, r2, #2               ; 0203E4B0 4221a0e1
	bl       Sub_02004F4C             ; 0203E4B4 a41affeb
	; string "\videocard1ram\"
	ldr      r1, [pc, #0x268]         ; 0203E4B8 68129fe5
	mov      r0, r5                   ; 0203E4BC 0500a0e1
	mov      r2, r4                   ; 0203E4C0 0420a0e1
	bl       Sub_0203E248             ; 0203E4C4 5fffffeb
	cmp      r0, #0                   ; 0203E4C8 000050e3
	beq      .loc_0203E6E8            ; 0203E4CC 8500000a
	add      sp, sp, #0x10            ; 0203E4D0 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E4D4 3880bde8
.loc_0203E4D8:
	asr      r0, r2, #1               ; 0203E4D8 c200a0e1
	add      r2, r2, r0, lsr #30      ; 0203E4DC 202f82e0
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x210]         ; 0203E4E0 10129fe5
	mov      r0, r4                   ; 0203E4E4 0400a0e1
	asr      r2, r2, #2               ; 0203E4E8 4221a0e1
	bl       Sub_02004F4C             ; 0203E4EC 961affeb
	; string "\videocard2ram\"
	ldr      r1, [pc, #0x234]         ; 0203E4F0 34129fe5
	mov      r0, r5                   ; 0203E4F4 0500a0e1
	mov      r2, r4                   ; 0203E4F8 0420a0e1
	bl       Sub_0203E248             ; 0203E4FC 51ffffeb
	cmp      r0, #0                   ; 0203E500 000050e3
	beq      .loc_0203E6E8            ; 0203E504 7700000a
	add      sp, sp, #0x10            ; 0203E508 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E50C 3880bde8
.loc_0203E510:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x1e0]         ; 0203E510 e0119fe5
	mov      r0, r4                   ; 0203E514 0400a0e1
	bl       Sub_02004F4C             ; 0203E518 8b1affeb
	; string "\connectionid\"
	ldr      r1, [pc, #0x20c]         ; 0203E51C 0c129fe5
	mov      r0, r5                   ; 0203E520 0500a0e1
	mov      r2, r4                   ; 0203E524 0420a0e1
	bl       Sub_0203E248             ; 0203E528 46ffffeb
	cmp      r0, #0                   ; 0203E52C 000050e3
	beq      .loc_0203E6E8            ; 0203E530 6c00000a
	add      sp, sp, #0x10            ; 0203E534 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E538 3880bde8
.loc_0203E53C:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x1b4]         ; 0203E53C b4119fe5
	mov      r0, r4                   ; 0203E540 0400a0e1
	bl       Sub_02004F4C             ; 0203E544 801affeb
	; string "\connectionspeed\"
	ldr      r1, [pc, #0x1e4]         ; 0203E548 e4119fe5
	mov      r0, r5                   ; 0203E54C 0500a0e1
	mov      r2, r4                   ; 0203E550 0420a0e1
	bl       Sub_0203E248             ; 0203E554 3bffffeb
	cmp      r0, #0                   ; 0203E558 000050e3
	beq      .loc_0203E6E8            ; 0203E55C 6100000a
	add      sp, sp, #0x10            ; 0203E560 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E564 3880bde8
.loc_0203E568:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x188]         ; 0203E568 88119fe5
	cmp      r2, #0                   ; 0203E56C 000052e3
	movne    r2, #1                   ; 0203E570 0120a013
	mov      r0, r4                   ; 0203E574 0400a0e1
	bl       Sub_02004F4C             ; 0203E578 731affeb
	; string "\hasnetwork\"
	ldr      r1, [pc, #0x1b4]         ; 0203E57C b4119fe5
	mov      r0, r5                   ; 0203E580 0500a0e1
	mov      r2, r4                   ; 0203E584 0420a0e1
	bl       Sub_0203E248             ; 0203E588 2effffeb
	cmp      r0, #0                   ; 0203E58C 000050e3
	beq      .loc_0203E6E8            ; 0203E590 5400000a
	add      sp, sp, #0x10            ; 0203E594 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E598 3880bde8
.loc_0203E59C:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x154]         ; 0203E59C 54119fe5
	mov      r0, r4                   ; 0203E5A0 0400a0e1
	bl       Sub_02004F4C             ; 0203E5A4 681affeb
	; string "\pic\"
	ldr      r1, [pc, #0x18c]         ; 0203E5A8 8c119fe5
	mov      r0, r5                   ; 0203E5AC 0500a0e1
	mov      r2, r4                   ; 0203E5B0 0420a0e1
	bl       Sub_0203E208             ; 0203E5B4 13ffffeb
	cmp      r0, #0                   ; 0203E5B8 000050e3
	beq      .loc_0203E6E8            ; 0203E5BC 4900000a
	add      sp, sp, #0x10            ; 0203E5C0 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E5C4 3880bde8
.loc_0203E5C8:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x128]         ; 0203E5C8 28119fe5
	mov      r0, r4                   ; 0203E5CC 0400a0e1
	bl       Sub_02004F4C             ; 0203E5D0 5d1affeb
	; string "\occ\"
	ldr      r1, [pc, #0x164]         ; 0203E5D4 64119fe5
	mov      r0, r5                   ; 0203E5D8 0500a0e1
	mov      r2, r4                   ; 0203E5DC 0420a0e1
	bl       Sub_0203E208             ; 0203E5E0 08ffffeb
	cmp      r0, #0                   ; 0203E5E4 000050e3
	beq      .loc_0203E6E8            ; 0203E5E8 3e00000a
	add      sp, sp, #0x10            ; 0203E5EC 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E5F0 3880bde8
.loc_0203E5F4:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0xfc]          ; 0203E5F4 fc109fe5
	mov      r0, r4                   ; 0203E5F8 0400a0e1
	bl       Sub_02004F4C             ; 0203E5FC 521affeb
	; string "\ind\"
	ldr      r1, [pc, #0x13c]         ; 0203E600 3c119fe5
	mov      r0, r5                   ; 0203E604 0500a0e1
	mov      r2, r4                   ; 0203E608 0420a0e1
	bl       Sub_0203E208             ; 0203E60C fdfeffeb
	cmp      r0, #0                   ; 0203E610 000050e3
	beq      .loc_0203E6E8            ; 0203E614 3300000a
	add      sp, sp, #0x10            ; 0203E618 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E61C 3880bde8
.loc_0203E620:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0xd0]          ; 0203E620 d0109fe5
	mov      r0, r4                   ; 0203E624 0400a0e1
	bl       Sub_02004F4C             ; 0203E628 471affeb
	; string "\inc\"
	ldr      r1, [pc, #0x114]         ; 0203E62C 14119fe5
	mov      r0, r5                   ; 0203E630 0500a0e1
	mov      r2, r4                   ; 0203E634 0420a0e1
	bl       Sub_0203E208             ; 0203E638 f2feffeb
	cmp      r0, #0                   ; 0203E63C 000050e3
	beq      .loc_0203E6E8            ; 0203E640 2800000a
	add      sp, sp, #0x10            ; 0203E644 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E648 3880bde8
.loc_0203E64C:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0xa4]          ; 0203E64C a4109fe5
	mov      r0, r4                   ; 0203E650 0400a0e1
	bl       Sub_02004F4C             ; 0203E654 3c1affeb
	; string "\mar\"
	ldr      r1, [pc, #0xec]          ; 0203E658 ec109fe5
	mov      r0, r5                   ; 0203E65C 0500a0e1
	mov      r2, r4                   ; 0203E660 0420a0e1
	bl       Sub_0203E208             ; 0203E664 e7feffeb
	cmp      r0, #0                   ; 0203E668 000050e3
	beq      .loc_0203E6E8            ; 0203E66C 1d00000a
	add      sp, sp, #0x10            ; 0203E670 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E674 3880bde8
.loc_0203E678:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x78]          ; 0203E678 78109fe5
	mov      r0, r4                   ; 0203E67C 0400a0e1
	bl       Sub_02004F4C             ; 0203E680 311affeb
	; string "\chc\"
	ldr      r1, [pc, #0xc4]          ; 0203E684 c4109fe5
	mov      r0, r5                   ; 0203E688 0500a0e1
	mov      r2, r4                   ; 0203E68C 0420a0e1
	bl       Sub_0203E208             ; 0203E690 dcfeffeb
	cmp      r0, #0                   ; 0203E694 000050e3
	beq      .loc_0203E6E8            ; 0203E698 1200000a
	add      sp, sp, #0x10            ; 0203E69C 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E6A0 3880bde8
.loc_0203E6A4:
	; ptr 0x0214D58C
	ldr      r1, [pc, #0x4c]          ; 0203E6A4 4c109fe5
	mov      r0, r4                   ; 0203E6A8 0400a0e1
	bl       Sub_02004F4C             ; 0203E6AC 261affeb
	; string "\i1\"
	ldr      r1, [pc, #0x9c]          ; 0203E6B0 9c109fe5
	mov      r0, r5                   ; 0203E6B4 0500a0e1
	mov      r2, r4                   ; 0203E6B8 0420a0e1
	bl       Sub_0203E208             ; 0203E6BC d1feffeb
	cmp      r0, #0                   ; 0203E6C0 000050e3
	beq      .loc_0203E6E8            ; 0203E6C4 0700000a
	add      sp, sp, #0x10            ; 0203E6C8 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E6CC 3880bde8
.loc_0203E6D0:
	; string "Invalid info."
	ldr      r1, [pc, #0x80]          ; 0203E6D0 80109fe5
	mov      r0, r5                   ; 0203E6D4 0500a0e1
	bl       Sub_02044AEC             ; 0203E6D8 031900eb
	add      sp, sp, #0x10            ; 0203E6DC 10d08de2
	mov      r0, #2                   ; 0203E6E0 0200a0e3
	pop      {r3, r4, r5, pc}         ; 0203E6E4 3880bde8
.loc_0203E6E8:
	mov      r0, #0                   ; 0203E6E8 0000a0e3
	add      sp, sp, #0x10            ; 0203E6EC 10d08de2
	pop      {r3, r4, r5, pc}         ; 0203E6F0 3880bde8
	; ptr to string "Invalid zipcode."
	.word    0x0214D578          ; 0203E6F4
	.word    0x0214D58C          ; 0203E6F8
	; ptr to string "\zipcode\"
	.word    0x0214D480          ; 0203E6FC
	.word    0x00000501          ; 0203E700
	; ptr to string "\sex\"
	.word    0x0214D4C0          ; 0203E704
	.word    0x0214D590          ; 0203E708
	.word    0x0214D594          ; 0203E70C
	.word    0x0214D598          ; 0203E710
	; ptr to string "Invalid sex."
	.word    0x0214D59C          ; 0203E714
	; ptr to string "\icquin\"
	.word    0x0214D468          ; 0203E718
	; ptr to string "\cpubrandid\"
	.word    0x0214D5AC          ; 0203E71C
	; ptr to string "\cpuspeed\"
	.word    0x0214D5BC          ; 0203E720
	; ptr to string "\memory\"
	.word    0x0214D5C8          ; 0203E724
	; ptr to string "\videocard1ram\"
	.word    0x0214D5D4          ; 0203E728
	; ptr to string "\videocard2ram\"
	.word    0x0214D5E4          ; 0203E72C
	; ptr to string "\connectionid\"
	.word    0x0214D5F4          ; 0203E730
	; ptr to string "\connectionspeed\"
	.word    0x0214D604          ; 0203E734
	; ptr to string "\hasnetwork\"
	.word    0x0214D618          ; 0203E738
	; ptr to string "\pic\"
	.word    0x0214D4D8          ; 0203E73C
	; ptr to string "\occ\"
	.word    0x0214D4E0          ; 0203E740
	; ptr to string "\ind\"
	.word    0x0214D4E8          ; 0203E744
	; ptr to string "\inc\"
	.word    0x0214D4F0          ; 0203E748
	; ptr to string "\mar\"
	.word    0x0214D4F8          ; 0203E74C
	; ptr to string "\chc\"
	.word    0x0214D500          ; 0203E750
	; ptr to string "\i1\"
	.word    0x0214D508          ; 0203E754
	; ptr to string "Invalid info."
	.word    0x0214D628          ; 0203E758


Sub_0203E75C::
; References strings: "Invalid value." | "\nick\" | "\uniquenick\"
; arm at 0x0203E75C, 0x7E4 bytes
; calls: Sub_02044AEC, Sub_020446D4, Sub_0203E208, Memcpy_0203586C, Sub_0203E248, Sub_02044B00, Strlen, Sub_020201C0 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0203E75C f0412de9
	sub      sp, sp, #0x130           ; 0203E760 13de4de2
	mov      r7, r0                   ; 0203E764 0070a0e1
	movs     r6, r2                   ; 0203E768 0260b0e1
	ldr      r5, [r7]                 ; 0203E76C 005097e5
	add      r4, sp, #0x2d            ; 0203E770 2d408de2
	bne      .loc_0203E78C            ; 0203E774 0400001a
	; string "Invalid value."
	ldr      r1, [pc, #0x738]         ; 0203E778 38179fe5
	bl       Sub_02044AEC             ; 0203E77C da1800eb
	add      sp, sp, #0x130           ; 0203E780 13de8de2
	mov      r0, #2                   ; 0203E784 0200a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0203E788 f081bde8
.loc_0203E78C:
	sub      r1, r1, #0x700           ; 0203E78C 071c41e2
	cmp      r1, #0x1e                ; 0203E790 1e0051e3
	addls    pc, pc, r1, lsl #2       ; 0203E794 01f18f90
	b        .loc_0203EE94            ; 0203E798 bd0100ea
.loc_0203E79C:
	b        .loc_0203E818            ; 0203E79C 1d0000ea
.loc_0203E7A0:
	b        .loc_0203E87C            ; 0203E7A0 350000ea
.loc_0203E7A4:
	b        .loc_0203E8E4            ; 0203E7A4 4e0000ea
.loc_0203E7A8:
	b        .loc_0203E950            ; 0203E7A8 680000ea
.loc_0203E7AC:
	b        .loc_0203E9CC            ; 0203E7AC 860000ea
.loc_0203E7B0:
	b        .loc_0203E9FC            ; 0203E7B0 910000ea
.loc_0203E7B4:
	b        .loc_0203EB64            ; 0203E7B4 ea0000ea
.loc_0203E7B8:
	b        .loc_0203EA2C            ; 0203E7B8 9b0000ea
.loc_0203E7BC:
	b        .loc_0203EA5C            ; 0203E7BC a60000ea
.loc_0203E7C0:
	b        .loc_0203EA8C            ; 0203E7C0 b10000ea
.loc_0203E7C4:
	b        .loc_0203EE94            ; 0203E7C4 b20100ea
.loc_0203E7C8:
	b        .loc_0203EAE4            ; 0203E7C8 c50000ea
.loc_0203E7CC:
	b        .loc_0203EE94            ; 0203E7CC b00100ea
.loc_0203E7D0:
	b        .loc_0203EB94            ; 0203E7D0 ef0000ea
.loc_0203E7D4:
	b        .loc_0203EBBC            ; 0203E7D4 f80000ea
.loc_0203E7D8:
	b        .loc_0203EBE4            ; 0203E7D8 010100ea
.loc_0203E7DC:
	b        .loc_0203EC14            ; 0203E7DC 0c0100ea
.loc_0203E7E0:
	b        .loc_0203EC3C            ; 0203E7E0 150100ea
.loc_0203E7E4:
	b        .loc_0203EC6C            ; 0203E7E4 200100ea
.loc_0203E7E8:
	b        .loc_0203EE94            ; 0203E7E8 a90100ea
.loc_0203E7EC:
	b        .loc_0203EC94            ; 0203E7EC 280100ea
.loc_0203E7F0:
	b        .loc_0203ECBC            ; 0203E7F0 310100ea
.loc_0203E7F4:
	b        .loc_0203ECE4            ; 0203E7F4 3a0100ea
.loc_0203E7F8:
	b        .loc_0203ED14            ; 0203E7F8 450100ea
.loc_0203E7FC:
	b        .loc_0203ED44            ; 0203E7FC 500100ea
.loc_0203E800:
	b        .loc_0203ED74            ; 0203E800 5b0100ea
.loc_0203E804:
	b        .loc_0203EDA4            ; 0203E804 660100ea
.loc_0203E808:
	b        .loc_0203EDD4            ; 0203E808 710100ea
.loc_0203E80C:
	b        .loc_0203EE04            ; 0203E80C 7c0100ea
.loc_0203E810:
	b        .loc_0203EE34            ; 0203E810 870100ea
.loc_0203E814:
	b        .loc_0203EE64            ; 0203E814 920100ea
.loc_0203E818:
	ldrsb    r1, [r6]                 ; 0203E818 d010d6e1
	cmp      r1, #0                   ; 0203E81C 000051e3
	bne      .loc_0203E838            ; 0203E820 0400001a
	; string "Invalid value."
	ldr      r1, [pc, #0x68c]         ; 0203E824 8c169fe5
	bl       Sub_02044AEC             ; 0203E828 af1800eb
	add      sp, sp, #0x130           ; 0203E82C 13de8de2
	mov      r0, #2                   ; 0203E830 0200a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0203E834 f081bde8
.loc_0203E838:
	mov      r8, #0x1f                ; 0203E838 1f80a0e3
	mov      r0, r4                   ; 0203E83C 0400a0e1
	mov      r1, r6                   ; 0203E840 0610a0e1
	mov      r2, r8                   ; 0203E844 0820a0e1
	bl       Sub_020446D4             ; 0203E848 a11700eb
	mov      r1, r4                   ; 0203E84C 0410a0e1
	mov      r2, r8                   ; 0203E850 0820a0e1
	add      r0, r5, #0x110           ; 0203E854 110e85e2
	bl       Sub_020446D4             ; 0203E858 9d1700eb
	; string "\nick\"
	ldr      r1, [pc, #0x658]         ; 0203E85C 58169fe5
	mov      r0, r7                   ; 0203E860 0700a0e1
	mov      r2, r4                   ; 0203E864 0420a0e1
	bl       Sub_0203E208             ; 0203E868 66feffeb
	cmp      r0, #0                   ; 0203E86C 000050e3
	beq      .loc_0203EEAC            ; 0203E870 8d01000a
	add      sp, sp, #0x130           ; 0203E874 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203E878 f081bde8
.loc_0203E87C:
	ldrsb    r1, [r6]                 ; 0203E87C d010d6e1
	cmp      r1, #0                   ; 0203E880 000051e3
	bne      .loc_0203E89C            ; 0203E884 0400001a
	; string "Invalid value."
	ldr      r1, [pc, #0x628]         ; 0203E888 28169fe5
	bl       Sub_02044AEC             ; 0203E88C 961800eb
	add      sp, sp, #0x130           ; 0203E890 13de8de2
	mov      r0, #2                   ; 0203E894 0200a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0203E898 f081bde8
.loc_0203E89C:
	mov      r8, #0x15                ; 0203E89C 1580a0e3
	mov      r0, r4                   ; 0203E8A0 0400a0e1
	mov      r1, r6                   ; 0203E8A4 0610a0e1
	mov      r2, r8                   ; 0203E8A8 0820a0e1
	bl       Sub_020446D4             ; 0203E8AC 881700eb
	add      r0, r5, #0x2f            ; 0203E8B0 2f0085e2
	mov      r1, r4                   ; 0203E8B4 0410a0e1
	mov      r2, r8                   ; 0203E8B8 0820a0e1
	add      r0, r0, #0x100           ; 0203E8BC 010c80e2
	bl       Sub_020446D4             ; 0203E8C0 831700eb
	; string "\uniquenick\"
	ldr      r1, [pc, #0x5f4]         ; 0203E8C4 f4159fe5
	mov      r0, r7                   ; 0203E8C8 0700a0e1
	mov      r2, r4                   ; 0203E8CC 0420a0e1
	bl       Sub_0203E208             ; 0203E8D0 4cfeffeb
	cmp      r0, #0                   ; 0203E8D4 000050e3
	beq      .loc_0203EEAC            ; 0203E8D8 7301000a
	add      sp, sp, #0x130           ; 0203E8DC 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203E8E0 f081bde8
.loc_0203E8E4:
	ldrsb    r1, [r6]                 ; 0203E8E4 d010d6e1
	cmp      r1, #0                   ; 0203E8E8 000051e3
	bne      .loc_0203E904            ; 0203E8EC 0400001a
	; string "Invalid value."
	ldr      r1, [pc, #0x5c0]         ; 0203E8F0 c0159fe5
	bl       Sub_02044AEC             ; 0203E8F4 7c1800eb
	add      sp, sp, #0x130           ; 0203E8F8 13de8de2
	mov      r0, #2                   ; 0203E8FC 0200a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0203E900 f081bde8
.loc_0203E904:
	mov      r8, #0x33                ; 0203E904 3380a0e3
	mov      r0, r4                   ; 0203E908 0400a0e1
	mov      r1, r6                   ; 0203E90C 0610a0e1
	mov      r2, r8                   ; 0203E910 0820a0e1
	bl       Sub_020446D4             ; 0203E914 6e1700eb
	mov      r0, r4                   ; 0203E918 0400a0e1
	bl       Memcpy_0203586C          ; 0203E91C d2dbffeb
	mov      r1, r4                   ; 0203E920 0410a0e1
	mov      r2, r8                   ; 0203E924 0820a0e1
	add      r0, r5, #0x144           ; 0203E928 510f85e2
	bl       Sub_020446D4             ; 0203E92C 681700eb
	; string "\email\"
	ldr      r1, [pc, #0x58c]         ; 0203E930 8c159fe5
	mov      r0, r7                   ; 0203E934 0700a0e1
	mov      r2, r4                   ; 0203E938 0420a0e1
	bl       Sub_0203E248             ; 0203E93C 41feffeb
	cmp      r0, #0                   ; 0203E940 000050e3
	beq      .loc_0203EEAC            ; 0203E944 5801000a
	add      sp, sp, #0x130           ; 0203E948 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203E94C f081bde8
.loc_0203E950:
	ldrsb    r1, [r6]                 ; 0203E950 d010d6e1
	cmp      r1, #0                   ; 0203E954 000051e3
	bne      .loc_0203E970            ; 0203E958 0400001a
	; string "Invalid value."
	ldr      r1, [pc, #0x554]         ; 0203E95C 54159fe5
	bl       Sub_02044AEC             ; 0203E960 611800eb
	add      sp, sp, #0x130           ; 0203E964 13de8de2
	mov      r0, #2                   ; 0203E968 0200a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0203E96C f081bde8
.loc_0203E970:
	mov      r8, #0x1f                ; 0203E970 1f80a0e3
	mov      r0, r4                   ; 0203E974 0400a0e1
	mov      r1, r6                   ; 0203E978 0610a0e1
	mov      r2, r8                   ; 0203E97C 0820a0e1
	bl       Sub_020446D4             ; 0203E980 531700eb
	add      r0, r5, #0x77            ; 0203E984 770085e2
	mov      r1, r4                   ; 0203E988 0410a0e1
	mov      r2, r8                   ; 0203E98C 0820a0e1
	add      r0, r0, #0x100           ; 0203E990 010c80e2
	bl       Sub_020446D4             ; 0203E994 4e1700eb
	add      r4, sp, #0               ; 0203E998 00408de2
	add      r0, r5, #0x77            ; 0203E99C 770085e2
	mov      r1, r4                   ; 0203E9A0 0410a0e1
	add      r0, r0, #0x100           ; 0203E9A4 010c80e2
	bl       Sub_02044B00             ; 0203E9A8 541800eb
	; string "\passwordenc\"
	ldr      r1, [pc, #0x514]         ; 0203E9AC 14159fe5
	mov      r0, r7                   ; 0203E9B0 0700a0e1
	mov      r2, r4                   ; 0203E9B4 0420a0e1
	bl       Sub_0203E248             ; 0203E9B8 22feffeb
	cmp      r0, #0                   ; 0203E9BC 000050e3
	beq      .loc_0203EEAC            ; 0203E9C0 3901000a
	add      sp, sp, #0x130           ; 0203E9C4 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203E9C8 f081bde8
.loc_0203E9CC:
	mov      r0, r4                   ; 0203E9CC 0400a0e1
	mov      r1, r6                   ; 0203E9D0 0610a0e1
	mov      r2, #0x1f                ; 0203E9D4 1f20a0e3
	bl       Sub_020446D4             ; 0203E9D8 3d1700eb
	; string "\firstname\"
	ldr      r1, [pc, #0x4e8]         ; 0203E9DC e8149fe5
	mov      r0, r7                   ; 0203E9E0 0700a0e1
	mov      r2, r4                   ; 0203E9E4 0420a0e1
	bl       Sub_0203E208             ; 0203E9E8 06feffeb
	cmp      r0, #0                   ; 0203E9EC 000050e3
	beq      .loc_0203EEAC            ; 0203E9F0 2d01000a
	add      sp, sp, #0x130           ; 0203E9F4 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203E9F8 f081bde8
.loc_0203E9FC:
	mov      r0, r4                   ; 0203E9FC 0400a0e1
	mov      r1, r6                   ; 0203EA00 0610a0e1
	mov      r2, #0x1f                ; 0203EA04 1f20a0e3
	bl       Sub_020446D4             ; 0203EA08 311700eb
	; string "\lastname\"
	ldr      r1, [pc, #0x4bc]         ; 0203EA0C bc149fe5
	mov      r0, r7                   ; 0203EA10 0700a0e1
	mov      r2, r4                   ; 0203EA14 0420a0e1
	bl       Sub_0203E208             ; 0203EA18 fafdffeb
	cmp      r0, #0                   ; 0203EA1C 000050e3
	beq      .loc_0203EEAC            ; 0203EA20 2101000a
	add      sp, sp, #0x130           ; 0203EA24 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EA28 f081bde8
.loc_0203EA2C:
	mov      r0, r4                   ; 0203EA2C 0400a0e1
	mov      r1, r6                   ; 0203EA30 0610a0e1
	mov      r2, #0x4c                ; 0203EA34 4c20a0e3
	bl       Sub_020446D4             ; 0203EA38 251700eb
	; string "\homepage\"
	ldr      r1, [pc, #0x490]         ; 0203EA3C 90149fe5
	mov      r0, r7                   ; 0203EA40 0700a0e1
	mov      r2, r4                   ; 0203EA44 0420a0e1
	bl       Sub_0203E208             ; 0203EA48 eefdffeb
	cmp      r0, #0                   ; 0203EA4C 000050e3
	beq      .loc_0203EEAC            ; 0203EA50 1501000a
	add      sp, sp, #0x130           ; 0203EA54 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EA58 f081bde8
.loc_0203EA5C:
	mov      r0, r4                   ; 0203EA5C 0400a0e1
	mov      r1, r6                   ; 0203EA60 0610a0e1
	mov      r2, #0xb                 ; 0203EA64 0b20a0e3
	bl       Sub_020446D4             ; 0203EA68 191700eb
	; string "\zipcode\"
	ldr      r1, [pc, #0x464]         ; 0203EA6C 64149fe5
	mov      r0, r7                   ; 0203EA70 0700a0e1
	mov      r2, r4                   ; 0203EA74 0420a0e1
	bl       Sub_0203E208             ; 0203EA78 e2fdffeb
	cmp      r0, #0                   ; 0203EA7C 000050e3
	beq      .loc_0203EEAC            ; 0203EA80 0901000a
	add      sp, sp, #0x130           ; 0203EA84 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EA88 f081bde8
.loc_0203EA8C:
	mov      r0, r6                   ; 0203EA8C 0600a0e1
	bl       Strlen                   ; 0203EA90 d87fffeb
	cmp      r0, #2                   ; 0203EA94 020050e3
	beq      .loc_0203EAB4            ; 0203EA98 0500000a
	; string "Invalid countrycode."
	ldr      r1, [pc, #0x438]         ; 0203EA9C 38149fe5
	mov      r0, r7                   ; 0203EAA0 0700a0e1
	bl       Sub_02044AEC             ; 0203EAA4 101800eb
	add      sp, sp, #0x130           ; 0203EAA8 13de8de2
	mov      r0, #2                   ; 0203EAAC 0200a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EAB0 f081bde8
.loc_0203EAB4:
	mov      r0, r4                   ; 0203EAB4 0400a0e1
	mov      r1, r6                   ; 0203EAB8 0610a0e1
	mov      r2, #3                   ; 0203EABC 0320a0e3
	bl       Sub_020446D4             ; 0203EAC0 031700eb
	; string "\countrycode\"
	ldr      r1, [pc, #0x414]         ; 0203EAC4 14149fe5
	mov      r0, r7                   ; 0203EAC8 0700a0e1
	mov      r2, r4                   ; 0203EACC 0420a0e1
	bl       Sub_0203E208             ; 0203EAD0 ccfdffeb
	cmp      r0, #0                   ; 0203EAD4 000050e3
	beq      .loc_0203EEAC            ; 0203EAD8 f300000a
	add      sp, sp, #0x130           ; 0203EADC 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EAE0 f081bde8
.loc_0203EAE4:
	ldrsb    r1, [r6]                 ; 0203EAE4 d010d6e1
	cmp      r1, #0                   ; 0203EAE8 000051e3
	blt      .loc_0203EAFC            ; 0203EAEC 020000ba
	cmp      r1, #0x80                ; 0203EAF0 800051e3
	; ptr 0x0211BD88
	ldrlt    r0, [pc, #0x3e8]         ; 0203EAF4 e8039fb5
	ldrblt   r1, [r0, r1]             ; 0203EAF8 0110d0b7
.loc_0203EAFC:
	lsl      r0, r1, #0x18            ; 0203EAFC 010ca0e1
	asr      r0, r0, #0x18            ; 0203EB00 400ca0e1
	cmp      r0, #0x4d                ; 0203EB04 4d0050e3
	bne      .loc_0203EB14            ; 0203EB08 0100001a
	; ptr 0x0214D590
	ldr      r0, [pc, #0x3d4]         ; 0203EB0C d4039fe5
	b        .loc_0203EB34            ; 0203EB10 070000ea
.loc_0203EB14:
	cmp      r0, #0x46                ; 0203EB14 460050e3
	; ptr 0x0214D598
	ldrne    r0, [pc, #0x3cc]         ; 0203EB18 cc039f15
	ldrbne   r1, [r0]                 ; 0203EB1C 0010d015
	ldrbne   r0, [r0, #1]             ; 0203EB20 0100d015
	strbne   r1, [r4]                 ; 0203EB24 0010c415
	strbne   r0, [r4, #1]             ; 0203EB28 0100c415
	bne      .loc_0203EB44            ; 0203EB2C 0400001a
	; ptr 0x0214D594
	ldr      r0, [pc, #0x3b8]         ; 0203EB30 b8039fe5
.loc_0203EB34:
	ldrb     r1, [r0]                 ; 0203EB34 0010d0e5
	ldrb     r0, [r0, #1]             ; 0203EB38 0100d0e5
	strb     r1, [r4]                 ; 0203EB3C 0010c4e5
	strb     r0, [r4, #1]             ; 0203EB40 0100c4e5
.loc_0203EB44:
	; string "\sex\"
	ldr      r1, [pc, #0x3a8]         ; 0203EB44 a8139fe5
	add      r2, sp, #0x2d            ; 0203EB48 2d208de2
	mov      r0, r7                   ; 0203EB4C 0700a0e1
	bl       Sub_0203E208             ; 0203EB50 acfdffeb
	cmp      r0, #0                   ; 0203EB54 000050e3
	beq      .loc_0203EEAC            ; 0203EB58 d300000a
	add      sp, sp, #0x130           ; 0203EB5C 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EB60 f081bde8
.loc_0203EB64:
	mov      r0, r4                   ; 0203EB64 0400a0e1
	mov      r1, r6                   ; 0203EB68 0610a0e1
	mov      r2, #0x100               ; 0203EB6C 012ca0e3
	bl       Sub_020446D4             ; 0203EB70 d71600eb
	; string "\icquin\"
	ldr      r1, [pc, #0x37c]         ; 0203EB74 7c139fe5
	mov      r0, r7                   ; 0203EB78 0700a0e1
	mov      r2, r4                   ; 0203EB7C 0420a0e1
	bl       Sub_0203E208             ; 0203EB80 a0fdffeb
	cmp      r0, #0                   ; 0203EB84 000050e3
	beq      .loc_0203EEAC            ; 0203EB88 c700000a
	add      sp, sp, #0x130           ; 0203EB8C 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EB90 f081bde8
.loc_0203EB94:
	mov      r0, r6                   ; 0203EB94 0600a0e1
	bl       Sub_020201C0             ; 0203EB98 8885ffeb
	mov      r2, r0                   ; 0203EB9C 0020a0e1
	ldr      r1, [pc, #0x354]         ; 0203EBA0 54139fe5
	mov      r0, r7                   ; 0203EBA4 0700a0e1
	bl       Sub_0203E288             ; 0203EBA8 b6fdffeb
	cmp      r0, #0                   ; 0203EBAC 000050e3
	beq      .loc_0203EEAC            ; 0203EBB0 bd00000a
	add      sp, sp, #0x130           ; 0203EBB4 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EBB8 f081bde8
.loc_0203EBBC:
	mov      r0, r6                   ; 0203EBBC 0600a0e1
	bl       Sub_020201C0             ; 0203EBC0 7e85ffeb
	mov      r2, r0                   ; 0203EBC4 0020a0e1
	ldr      r1, [pc, #0x330]         ; 0203EBC8 30139fe5
	mov      r0, r7                   ; 0203EBCC 0700a0e1
	bl       Sub_0203E288             ; 0203EBD0 acfdffeb
	cmp      r0, #0                   ; 0203EBD4 000050e3
	beq      .loc_0203EEAC            ; 0203EBD8 b300000a
	add      sp, sp, #0x130           ; 0203EBDC 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EBE0 f081bde8
.loc_0203EBE4:
	mov      r0, r4                   ; 0203EBE4 0400a0e1
	mov      r1, r6                   ; 0203EBE8 0610a0e1
	mov      r2, #0x100               ; 0203EBEC 012ca0e3
	bl       Sub_020446D4             ; 0203EBF0 b71600eb
	; string "\videocard1string\"
	ldr      r1, [pc, #0x308]         ; 0203EBF4 08139fe5
	mov      r0, r7                   ; 0203EBF8 0700a0e1
	mov      r2, r4                   ; 0203EBFC 0420a0e1
	bl       Sub_0203E208             ; 0203EC00 80fdffeb
	cmp      r0, #0                   ; 0203EC04 000050e3
	beq      .loc_0203EEAC            ; 0203EC08 a700000a
	add      sp, sp, #0x130           ; 0203EC0C 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EC10 f081bde8
.loc_0203EC14:
	mov      r0, r6                   ; 0203EC14 0600a0e1
	bl       Sub_020201C0             ; 0203EC18 6885ffeb
	mov      r2, r0                   ; 0203EC1C 0020a0e1
	mov      r0, r7                   ; 0203EC20 0700a0e1
	mov      r1, #0x710               ; 0203EC24 711ea0e3
	bl       Sub_0203E288             ; 0203EC28 96fdffeb
	cmp      r0, #0                   ; 0203EC2C 000050e3
	beq      .loc_0203EEAC            ; 0203EC30 9d00000a
	add      sp, sp, #0x130           ; 0203EC34 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EC38 f081bde8
.loc_0203EC3C:
	mov      r0, r4                   ; 0203EC3C 0400a0e1
	mov      r1, r6                   ; 0203EC40 0610a0e1
	mov      r2, #0x100               ; 0203EC44 012ca0e3
	bl       Sub_020446D4             ; 0203EC48 a11600eb
	; string "\videocard2string\"
	ldr      r1, [pc, #0x2b4]         ; 0203EC4C b4129fe5
	mov      r0, r7                   ; 0203EC50 0700a0e1
	mov      r2, r4                   ; 0203EC54 0420a0e1
	bl       Sub_0203E208             ; 0203EC58 6afdffeb
	cmp      r0, #0                   ; 0203EC5C 000050e3
	beq      .loc_0203EEAC            ; 0203EC60 9100000a
	add      sp, sp, #0x130           ; 0203EC64 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EC68 f081bde8
.loc_0203EC6C:
	mov      r0, r6                   ; 0203EC6C 0600a0e1
	bl       Sub_020201C0             ; 0203EC70 5285ffeb
	mov      r2, r0                   ; 0203EC74 0020a0e1
	ldr      r1, [pc, #0x28c]         ; 0203EC78 8c129fe5
	mov      r0, r7                   ; 0203EC7C 0700a0e1
	bl       Sub_0203E288             ; 0203EC80 80fdffeb
	cmp      r0, #0                   ; 0203EC84 000050e3
	beq      .loc_0203EEAC            ; 0203EC88 8700000a
	add      sp, sp, #0x130           ; 0203EC8C 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EC90 f081bde8
.loc_0203EC94:
	mov      r0, r6                   ; 0203EC94 0600a0e1
	bl       Sub_020201C0             ; 0203EC98 4885ffeb
	mov      r2, r0                   ; 0203EC9C 0020a0e1
	ldr      r1, [pc, #0x268]         ; 0203ECA0 68129fe5
	mov      r0, r7                   ; 0203ECA4 0700a0e1
	bl       Sub_0203E288             ; 0203ECA8 76fdffeb
	cmp      r0, #0                   ; 0203ECAC 000050e3
	beq      .loc_0203EEAC            ; 0203ECB0 7d00000a
	add      sp, sp, #0x130           ; 0203ECB4 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203ECB8 f081bde8
.loc_0203ECBC:
	mov      r0, r6                   ; 0203ECBC 0600a0e1
	bl       Sub_020201C0             ; 0203ECC0 3e85ffeb
	mov      r2, r0                   ; 0203ECC4 0020a0e1
	ldr      r1, [pc, #0x244]         ; 0203ECC8 44129fe5
	mov      r0, r7                   ; 0203ECCC 0700a0e1
	bl       Sub_0203E288             ; 0203ECD0 6cfdffeb
	cmp      r0, #0                   ; 0203ECD4 000050e3
	beq      .loc_0203EEAC            ; 0203ECD8 7300000a
	add      sp, sp, #0x130           ; 0203ECDC 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203ECE0 f081bde8
.loc_0203ECE4:
	mov      r0, r4                   ; 0203ECE4 0400a0e1
	mov      r1, r6                   ; 0203ECE8 0610a0e1
	mov      r2, #0x100               ; 0203ECEC 012ca0e3
	bl       Sub_020446D4             ; 0203ECF0 771600eb
	; string "\osstring\"
	ldr      r1, [pc, #0x21c]         ; 0203ECF4 1c129fe5
	mov      r0, r7                   ; 0203ECF8 0700a0e1
	mov      r2, r4                   ; 0203ECFC 0420a0e1
	bl       Sub_0203E208             ; 0203ED00 40fdffeb
	cmp      r0, #0                   ; 0203ED04 000050e3
	beq      .loc_0203EEAC            ; 0203ED08 6700000a
	add      sp, sp, #0x130           ; 0203ED0C 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203ED10 f081bde8
.loc_0203ED14:
	mov      r0, r4                   ; 0203ED14 0400a0e1
	mov      r1, r6                   ; 0203ED18 0610a0e1
	mov      r2, #0x33                ; 0203ED1C 3320a0e3
	bl       Sub_020446D4             ; 0203ED20 6b1600eb
	; string "\aim\"
	ldr      r1, [pc, #0x1f0]         ; 0203ED24 f0119fe5
	mov      r0, r7                   ; 0203ED28 0700a0e1
	mov      r2, r4                   ; 0203ED2C 0420a0e1
	bl       Sub_0203E208             ; 0203ED30 34fdffeb
	cmp      r0, #0                   ; 0203ED34 000050e3
	beq      .loc_0203EEAC            ; 0203ED38 5b00000a
	add      sp, sp, #0x130           ; 0203ED3C 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203ED40 f081bde8
.loc_0203ED44:
	mov      r0, r4                   ; 0203ED44 0400a0e1
	mov      r1, r6                   ; 0203ED48 0610a0e1
	mov      r2, #0x100               ; 0203ED4C 012ca0e3
	bl       Sub_020446D4             ; 0203ED50 5f1600eb
	; string "\pic\"
	ldr      r1, [pc, #0x1c4]         ; 0203ED54 c4119fe5
	mov      r0, r7                   ; 0203ED58 0700a0e1
	mov      r2, r4                   ; 0203ED5C 0420a0e1
	bl       Sub_0203E208             ; 0203ED60 28fdffeb
	cmp      r0, #0                   ; 0203ED64 000050e3
	beq      .loc_0203EEAC            ; 0203ED68 4f00000a
	add      sp, sp, #0x130           ; 0203ED6C 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203ED70 f081bde8
.loc_0203ED74:
	mov      r0, r4                   ; 0203ED74 0400a0e1
	mov      r1, r6                   ; 0203ED78 0610a0e1
	mov      r2, #0x100               ; 0203ED7C 012ca0e3
	bl       Sub_020446D4             ; 0203ED80 531600eb
	; string "\occ\"
	ldr      r1, [pc, #0x198]         ; 0203ED84 98119fe5
	mov      r0, r7                   ; 0203ED88 0700a0e1
	mov      r2, r4                   ; 0203ED8C 0420a0e1
	bl       Sub_0203E208             ; 0203ED90 1cfdffeb
	cmp      r0, #0                   ; 0203ED94 000050e3
	beq      .loc_0203EEAC            ; 0203ED98 4300000a
	add      sp, sp, #0x130           ; 0203ED9C 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EDA0 f081bde8
.loc_0203EDA4:
	mov      r0, r4                   ; 0203EDA4 0400a0e1
	mov      r1, r6                   ; 0203EDA8 0610a0e1
	mov      r2, #0x100               ; 0203EDAC 012ca0e3
	bl       Sub_020446D4             ; 0203EDB0 471600eb
	; string "\ind\"
	ldr      r1, [pc, #0x16c]         ; 0203EDB4 6c119fe5
	mov      r0, r7                   ; 0203EDB8 0700a0e1
	mov      r2, r4                   ; 0203EDBC 0420a0e1
	bl       Sub_0203E208             ; 0203EDC0 10fdffeb
	cmp      r0, #0                   ; 0203EDC4 000050e3
	beq      .loc_0203EEAC            ; 0203EDC8 3700000a
	add      sp, sp, #0x130           ; 0203EDCC 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EDD0 f081bde8
.loc_0203EDD4:
	mov      r0, r4                   ; 0203EDD4 0400a0e1
	mov      r1, r6                   ; 0203EDD8 0610a0e1
	mov      r2, #0x100               ; 0203EDDC 012ca0e3
	bl       Sub_020446D4             ; 0203EDE0 3b1600eb
	; string "\inc\"
	ldr      r1, [pc, #0x140]         ; 0203EDE4 40119fe5
	mov      r0, r7                   ; 0203EDE8 0700a0e1
	mov      r2, r4                   ; 0203EDEC 0420a0e1
	bl       Sub_0203E208             ; 0203EDF0 04fdffeb
	cmp      r0, #0                   ; 0203EDF4 000050e3
	beq      .loc_0203EEAC            ; 0203EDF8 2b00000a
	add      sp, sp, #0x130           ; 0203EDFC 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EE00 f081bde8
.loc_0203EE04:
	mov      r0, r4                   ; 0203EE04 0400a0e1
	mov      r1, r6                   ; 0203EE08 0610a0e1
	mov      r2, #0x100               ; 0203EE0C 012ca0e3
	bl       Sub_020446D4             ; 0203EE10 2f1600eb
	; string "\mar\"
	ldr      r1, [pc, #0x114]         ; 0203EE14 14119fe5
	mov      r0, r7                   ; 0203EE18 0700a0e1
	mov      r2, r4                   ; 0203EE1C 0420a0e1
	bl       Sub_0203E208             ; 0203EE20 f8fcffeb
	cmp      r0, #0                   ; 0203EE24 000050e3
	beq      .loc_0203EEAC            ; 0203EE28 1f00000a
	add      sp, sp, #0x130           ; 0203EE2C 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EE30 f081bde8
.loc_0203EE34:
	mov      r0, r4                   ; 0203EE34 0400a0e1
	mov      r1, r6                   ; 0203EE38 0610a0e1
	mov      r2, #0x100               ; 0203EE3C 012ca0e3
	bl       Sub_020446D4             ; 0203EE40 231600eb
	; string "\chc\"
	ldr      r1, [pc, #0xe8]          ; 0203EE44 e8109fe5
	mov      r0, r7                   ; 0203EE48 0700a0e1
	mov      r2, r4                   ; 0203EE4C 0420a0e1
	bl       Sub_0203E208             ; 0203EE50 ecfcffeb
	cmp      r0, #0                   ; 0203EE54 000050e3
	beq      .loc_0203EEAC            ; 0203EE58 1300000a
	add      sp, sp, #0x130           ; 0203EE5C 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EE60 f081bde8
.loc_0203EE64:
	mov      r0, r4                   ; 0203EE64 0400a0e1
	mov      r1, r6                   ; 0203EE68 0610a0e1
	mov      r2, #0x100               ; 0203EE6C 012ca0e3
	bl       Sub_020446D4             ; 0203EE70 171600eb
	; string "\i1\"
	ldr      r1, [pc, #0xbc]          ; 0203EE74 bc109fe5
	mov      r0, r7                   ; 0203EE78 0700a0e1
	mov      r2, r4                   ; 0203EE7C 0420a0e1
	bl       Sub_0203E208             ; 0203EE80 e0fcffeb
	cmp      r0, #0                   ; 0203EE84 000050e3
	beq      .loc_0203EEAC            ; 0203EE88 0700000a
	add      sp, sp, #0x130           ; 0203EE8C 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EE90 f081bde8
.loc_0203EE94:
	; string "Invalid info."
	ldr      r1, [pc, #0xa0]          ; 0203EE94 a0109fe5
	mov      r0, r7                   ; 0203EE98 0700a0e1
	bl       Sub_02044AEC             ; 0203EE9C 121700eb
	add      sp, sp, #0x130           ; 0203EEA0 13de8de2
	mov      r0, #2                   ; 0203EEA4 0200a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EEA8 f081bde8
.loc_0203EEAC:
	mov      r0, #0                   ; 0203EEAC 0000a0e3
	add      sp, sp, #0x130           ; 0203EEB0 13de8de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0203EEB4 f081bde8
	; ptr to string "Invalid value."
	.word    0x0214D638          ; 0203EEB8
	; ptr to string "\nick\"
	.word    0x0214D430          ; 0203EEBC
	; ptr to string "\uniquenick\"
	.word    0x0214D438          ; 0203EEC0
	; ptr to string "\email\"
	.word    0x0214D448          ; 0203EEC4
	; ptr to string "\passwordenc\"
	.word    0x0214D648          ; 0203EEC8
	; ptr to string "\firstname\"
	.word    0x0214D450          ; 0203EECC
	; ptr to string "\lastname\"
	.word    0x0214D45C          ; 0203EED0
	; ptr to string "\homepage\"
	.word    0x0214D474          ; 0203EED4
	; ptr to string "\zipcode\"
	.word    0x0214D480          ; 0203EED8
	; ptr to string "Invalid countrycode."
	.word    0x0214D658          ; 0203EEDC
	; ptr to string "\countrycode\"
	.word    0x0214D48C          ; 0203EEE0
	.word    0x0211BD88          ; 0203EEE4
	.word    0x0214D590          ; 0203EEE8
	.word    0x0214D598          ; 0203EEEC
	.word    0x0214D594          ; 0203EEF0
	; ptr to string "\sex\"
	.word    0x0214D4C0          ; 0203EEF4
	; ptr to string "\icquin\"
	.word    0x0214D468          ; 0203EEF8
	.word    0x0000070D          ; 0203EEFC
	.word    0x0000070E          ; 0203EF00
	; ptr to string "\videocard1string\"
	.word    0x0214D670          ; 0203EF04
	; ptr to string "\videocard2string\"
	.word    0x0214D684          ; 0203EF08
	.word    0x00000712          ; 0203EF0C
	.word    0x00000714          ; 0203EF10
	.word    0x00000715          ; 0203EF14
	; ptr to string "\osstring\"
	.word    0x0214D698          ; 0203EF18
	; ptr to string "\aim\"
	.word    0x0214D4D0          ; 0203EF1C
	; ptr to string "\pic\"
	.word    0x0214D4D8          ; 0203EF20
	; ptr to string "\occ\"
	.word    0x0214D4E0          ; 0203EF24
	; ptr to string "\ind\"
	.word    0x0214D4E8          ; 0203EF28
	; ptr to string "\inc\"
	.word    0x0214D4F0          ; 0203EF2C
	; ptr to string "\mar\"
	.word    0x0214D4F8          ; 0203EF30
	; ptr to string "\chc\"
	.word    0x0214D500          ; 0203EF34
	; ptr to string "\i1\"
	.word    0x0214D508          ; 0203EF38
	; ptr to string "Invalid info."
	.word    0x0214D628          ; 0203EF3C


Gamespy_0203EF40::
; References strings: "\getprofile\\sesskey\" | "\profileid\" | "\id\"
; arm at 0x0203EF40, 0x98 bytes
; calls: TextDrawCstr, Sub_0203B0CC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0203EF40 f8402de9
	mov      r7, r0                   ; 0203EF44 0070a0e1
	ldr      r4, [r7]                 ; 0203EF48 004097e5
	mov      r5, r2                   ; 0203EF4C 0250a0e1
	mov      r6, r1                   ; 0203EF50 0160a0e1
	; string "\getprofile\\sesskey\"
	ldr      r2, [pc, #0x6c]          ; 0203EF54 6c209fe5
	add      r1, r4, #0x210           ; 0203EF58 211e84e2
	bl       TextDrawCstr             ; 0203EF5C 4ef0ffeb
	ldr      r2, [r4, #0x198]         ; 0203EF60 982194e5
	mov      r0, r7                   ; 0203EF64 0700a0e1
	add      r1, r4, #0x210           ; 0203EF68 211e84e2
	bl       Sub_0203B0CC             ; 0203EF6C 56f0ffeb
	; string "\profileid\"
	ldr      r2, [pc, #0x54]          ; 0203EF70 54209fe5
	mov      r0, r7                   ; 0203EF74 0700a0e1
	add      r1, r4, #0x210           ; 0203EF78 211e84e2
	bl       TextDrawCstr             ; 0203EF7C 46f0ffeb
	mov      r2, r6                   ; 0203EF80 0620a0e1
	mov      r0, r7                   ; 0203EF84 0700a0e1
	add      r1, r4, #0x210           ; 0203EF88 211e84e2
	bl       Sub_0203B0CC             ; 0203EF8C 4ef0ffeb
	mov      r0, r7                   ; 0203EF90 0700a0e1
	add      r1, r4, #0x210           ; 0203EF94 211e84e2
	; string "\id\"
	ldr      r2, [pc, #0x30]          ; 0203EF98 30209fe5
	bl       TextDrawCstr             ; 0203EF9C 3ef0ffeb
	mov      r2, r5                   ; 0203EFA0 0520a0e1
	mov      r0, r7                   ; 0203EFA4 0700a0e1
	add      r1, r4, #0x210           ; 0203EFA8 211e84e2
	bl       Sub_0203B0CC             ; 0203EFAC 46f0ffeb
	mov      r0, r7                   ; 0203EFB0 0700a0e1
	add      r1, r4, #0x210           ; 0203EFB4 211e84e2
	; string "\final\"
	ldr      r2, [pc, #0x14]          ; 0203EFB8 14209fe5
	bl       TextDrawCstr             ; 0203EFBC 36f0ffeb
	mov      r0, #0                   ; 0203EFC0 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0203EFC4 f880bde8
	; ptr to string "\getprofile\\sesskey\"
	.word    0x0214D6A4          ; 0203EFC8
	; ptr to string "\profileid\"
	.word    0x0214D424          ; 0203EFCC
	; ptr to string "\id\"
	.word    0x0214D6BC          ; 0203EFD0
	; ptr to string "\final\"
	.word    0x0214D55C          ; 0203EFD4


Sub_0203EFD8::
; References strings: "Out of memory."
; arm at 0x0203EFD8, 0x1A0 bytes
; calls: Sub_020418B8, Sub_02035FB4, Sub_02044AEC, Sub_0203D700, Sub_0203FC40, Sub_0203BA2C, Sub_0203FD6C, Gamespy_0203EF40 ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 0203EFD8 f0432de9
	sub      sp, sp, #0x1c            ; 0203EFDC 1cd04de2
	mov      sb, r0                   ; 0203EFE0 0090a0e1
	ldr      r0, [sb]                 ; 0203EFE4 000099e5
	mov      r5, #0                   ; 0203EFE8 0050a0e3
	str      r5, [sp, #0x14]          ; 0203EFEC 14508de5
	ldr      r0, [r0, #0x100]         ; 0203EFF0 000190e5
	cmp      r2, #1                   ; 0203EFF4 010052e3
	mov      r4, r5                   ; 0203EFF8 0540a0e1
	moveq    r5, #1                   ; 0203EFFC 0150a003
	cmp      r0, #0                   ; 0203F000 000050e3
	ldr      r6, [sp, #0x38]          ; 0203F004 38609de5
	moveq    r5, #0                   ; 0203F008 0050a003
	cmp      r6, #0                   ; 0203F00C 000056e3
	mov      r8, r1                   ; 0203F010 0180a0e1
	mov      r7, r3                   ; 0203F014 0370a0e1
	cmpne    r5, #0                   ; 0203F018 00005513
	beq      .loc_0203F0F4            ; 0203F01C 3400000a
	add      r2, sp, #0x18            ; 0203F020 18208de2
	mov      r0, sb                   ; 0203F024 0900a0e1
	mov      r1, r8                   ; 0203F028 0810a0e1
	bl       Sub_020418B8             ; 0203F02C 210a00eb
	cmp      r0, #0                   ; 0203F030 000050e3
	ldrne    r0, [sp, #0x18]          ; 0203F034 18009d15
	ldrne    r0, [r0, #0x10]          ; 0203F038 10009015
	cmpne    r0, #0                   ; 0203F03C 00005013
	beq      .loc_0203F0F4            ; 0203F040 2b00000a
	mov      r0, #0x204               ; 0203F044 810fa0e3
	bl       Sub_02035FB4             ; 0203F048 d9dbffeb
	movs     r5, r0                   ; 0203F04C 0050b0e1
	bne      .loc_0203F06C            ; 0203F050 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x118]         ; 0203F054 18119fe5
	mov      r0, sb                   ; 0203F058 0900a0e1
	bl       Sub_02044AEC             ; 0203F05C a21600eb
	add      sp, sp, #0x1c            ; 0203F060 1cd08de2
	mov      r0, #1                   ; 0203F064 0100a0e3
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0203F068 f083bde8
.loc_0203F06C:
	ldr      r0, [sp, #0x18]          ; 0203F06C 18009de5
	mov      r1, r5                   ; 0203F070 0510a0e1
	ldr      r0, [r0, #0x10]          ; 0203F074 100090e5
	bl       Sub_0203D700             ; 0203F078 a0f9ffeb
	ldr      ip, [sp, #0x3c]          ; 0203F07C 3cc09de5
	stm      r5, {r4, r8}             ; 0203F080 100185e8
	mov      r0, #1                   ; 0203F084 0100a0e3
	stm      sp, {r0, r6}             ; 0203F088 41008de8
	add      r3, sp, #0x14            ; 0203F08C 14308de2
	mov      r0, sb                   ; 0203F090 0900a0e1
	mov      r2, r4                   ; 0203F094 0420a0e1
	mov      r1, #2                   ; 0203F098 0210a0e3
	str      r6, [sp, #0xc]           ; 0203F09C 0c608de5
	str      ip, [sp, #0x10]          ; 0203F0A0 10c08de5
	str      ip, [sp, #8]             ; 0203F0A4 08c08de5
	bl       Sub_0203FC40             ; 0203F0A8 e40200eb
	cmp      r0, #0                   ; 0203F0AC 000050e3
	addne    sp, sp, #0x1c            ; 0203F0B0 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0203F0B4 f083bd18
	ldr      r2, [sp, #0x14]          ; 0203F0B8 14209de5
	add      r1, sp, #0xc             ; 0203F0BC 0c108de2
	ldr      r6, [r2, #0x18]          ; 0203F0C0 186092e5
	mov      r0, sb                   ; 0203F0C4 0900a0e1
	stm      sp, {r2, r4}             ; 0203F0C8 14008de8
	mov      r3, r5                   ; 0203F0CC 0530a0e1
	ldm      r1, {r1, r2}             ; 0203F0D0 060091e8
	bl       Sub_0203BA2C             ; 0203F0D4 54f2ffeb
	cmp      r0, #0                   ; 0203F0D8 000050e3
	addne    sp, sp, #0x1c            ; 0203F0DC 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0203F0E0 f083bd18
	ldr      r1, [sp, #0x14]          ; 0203F0E4 14109de5
	mov      r0, sb                   ; 0203F0E8 0900a0e1
	bl       Sub_0203FD6C             ; 0203F0EC 1e0300eb
	b        .loc_0203F148            ; 0203F0F0 140000ea
.loc_0203F0F4:
	str      r7, [sp]                 ; 0203F0F4 00708de5
	ldr      r4, [sp, #0x3c]          ; 0203F0F8 3c409de5
	str      r6, [sp, #4]             ; 0203F0FC 04608de5
	add      r3, sp, #0x14            ; 0203F100 14308de2
	mov      r0, sb                   ; 0203F104 0900a0e1
	mov      r1, #2                   ; 0203F108 0210a0e3
	mov      r2, #0                   ; 0203F10C 0020a0e3
	str      r4, [sp, #8]             ; 0203F110 08408de5
	bl       Sub_0203FC40             ; 0203F114 c90200eb
	cmp      r0, #0                   ; 0203F118 000050e3
	addne    sp, sp, #0x1c            ; 0203F11C 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0203F120 f083bd18
	ldr      r1, [sp, #0x14]          ; 0203F124 14109de5
	mov      r0, sb                   ; 0203F128 0900a0e1
	ldr      r6, [r1, #0x18]          ; 0203F12C 186091e5
	mov      r1, r8                   ; 0203F130 0810a0e1
	mov      r2, r6                   ; 0203F134 0620a0e1
	bl       Gamespy_0203EF40         ; 0203F138 80ffffeb
	cmp      r0, #0                   ; 0203F13C 000050e3
	addne    sp, sp, #0x1c            ; 0203F140 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0203F144 f083bd18
.loc_0203F148:
	cmp      r7, #0                   ; 0203F148 000057e3
	beq      .loc_0203F168            ; 0203F14C 0500000a
	mov      r0, sb                   ; 0203F150 0900a0e1
	mov      r1, r6                   ; 0203F154 0610a0e1
	bl       Filesys_02038DD8         ; 0203F158 1ee7ffeb
	cmp      r0, #0                   ; 0203F15C 000050e3
	addne    sp, sp, #0x1c            ; 0203F160 1cd08d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 0203F164 f083bd18
.loc_0203F168:
	mov      r0, #0                   ; 0203F168 0000a0e3
	add      sp, sp, #0x1c            ; 0203F16C 1cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 0203F170 f083bde8
	; ptr to string "Out of memory."
	.word    0x0214D528          ; 0203F174


GamespySub_0203F178::
; Contains a loop
; arm at 0x0203F178, 0xD8 bytes
; calls: Sub_0203F250, Sub_02035FB4, Sub_02035838
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0203F178 70402de9
	ldr      r0, [r0]                 ; 0203F17C 000090e5
	mov      r5, r1                   ; 0203F180 0150a0e1
	ldr      r0, [r0, #0x100]         ; 0203F184 000190e5
	mov      r4, r2                   ; 0203F188 0240a0e1
	cmp      r0, #0                   ; 0203F18C 000050e3
	moveq    r0, #1                   ; 0203F190 0100a003
	popeq    {r4, r5, r6, pc}         ; 0203F194 7080bd08
	mov      r0, r5                   ; 0203F198 0500a0e1
	bl       Sub_0203F250             ; 0203F19C 2b0000eb
	mov      r0, #0xf0                ; 0203F1A0 f000a0e3
	bl       Sub_02035FB4             ; 0203F1A4 82dbffeb
	movs     r6, r0                   ; 0203F1A8 0060b0e1
	str      r6, [r5, #0x10]          ; 0203F1AC 106085e5
	beq      .loc_0203F23C            ; 0203F1B0 2100000a
	mov      lr, r4                   ; 0203F1B4 04e0a0e1
	mov      ip, #0xf                 ; 0203F1B8 0fc0a0e3
.loc_0203F1BC:
	ldm      lr!, {r0, r1, r2, r3}    ; 0203F1BC 0f00bee8
	stm      r6!, {r0, r1, r2, r3}    ; 0203F1C0 0f00a6e8
	subs     ip, ip, #1               ; 0203F1C4 01c05ce2
	bne      .loc_0203F1BC            ; 0203F1C8 fbffff1a
	ldr      r0, [r4]                 ; 0203F1CC 000094e5
	bl       Sub_02035838             ; 0203F1D0 98d9ffeb
	ldr      r1, [r5, #0x10]          ; 0203F1D4 101095e5
	str      r0, [r1]                 ; 0203F1D8 000081e5
	ldr      r0, [r4, #4]             ; 0203F1DC 040094e5
	bl       Sub_02035838             ; 0203F1E0 94d9ffeb
	ldr      r1, [r5, #0x10]          ; 0203F1E4 101095e5
	str      r0, [r1, #4]             ; 0203F1E8 040081e5
	ldr      r0, [r4, #8]             ; 0203F1EC 080094e5
	bl       Sub_02035838             ; 0203F1F0 90d9ffeb
	ldr      r1, [r5, #0x10]          ; 0203F1F4 101095e5
	str      r0, [r1, #8]             ; 0203F1F8 080081e5
	ldr      r0, [r4, #0xc]           ; 0203F1FC 0c0094e5
	bl       Sub_02035838             ; 0203F200 8cd9ffeb
	ldr      r1, [r5, #0x10]          ; 0203F204 101095e5
	str      r0, [r1, #0xc]           ; 0203F208 0c0081e5
	ldr      r0, [r4, #0x10]          ; 0203F20C 100094e5
	bl       Sub_02035838             ; 0203F210 88d9ffeb
	ldr      r1, [r5, #0x10]          ; 0203F214 101095e5
	str      r0, [r1, #0x10]          ; 0203F218 100081e5
	ldr      r0, [r4, #0x14]          ; 0203F21C 140094e5
	bl       Sub_02035838             ; 0203F220 84d9ffeb
	ldr      r1, [r5, #0x10]          ; 0203F224 101095e5
	str      r0, [r1, #0x14]          ; 0203F228 140081e5
	ldr      r0, [r4, #0xc8]          ; 0203F22C c80094e5
	bl       Sub_02035838             ; 0203F230 80d9ffeb
	ldr      r1, [r5, #0x10]          ; 0203F234 101095e5
	str      r0, [r1, #0xc8]          ; 0203F238 c80081e5
.loc_0203F23C:
	ldr      r0, [r5, #0x10]          ; 0203F23C 100095e5
	cmp      r0, #0                   ; 0203F240 000050e3
	movne    r0, #1                   ; 0203F244 0100a013
	moveq    r0, #0                   ; 0203F248 0000a003
	pop      {r4, r5, r6, pc}         ; 0203F24C 7080bde8


Sub_0203F250::
; General logic (not yet identified)
; arm at 0x0203F250, 0xB0 bytes
; calls: Sub_02035FE4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0203F250 38402de9
	mov      r5, r0                   ; 0203F254 0050a0e1
	ldr      r0, [r5, #0x10]          ; 0203F258 100095e5
	cmp      r0, #0                   ; 0203F25C 000050e3
	popeq    {r3, r4, r5, pc}         ; 0203F260 3880bd08
	ldr      r0, [r0]                 ; 0203F264 000090e5
	bl       Sub_02035FE4             ; 0203F268 5ddbffeb
	ldr      r0, [r5, #0x10]          ; 0203F26C 100095e5
	mov      r4, #0                   ; 0203F270 0040a0e3
	str      r4, [r0]                 ; 0203F274 004080e5
	ldr      r0, [r5, #0x10]          ; 0203F278 100095e5
	ldr      r0, [r0, #4]             ; 0203F27C 040090e5
	bl       Sub_02035FE4             ; 0203F280 57dbffeb
	ldr      r0, [r5, #0x10]          ; 0203F284 100095e5
	str      r4, [r0, #4]             ; 0203F288 044080e5
	ldr      r0, [r5, #0x10]          ; 0203F28C 100095e5
	ldr      r0, [r0, #8]             ; 0203F290 080090e5
	bl       Sub_02035FE4             ; 0203F294 52dbffeb
	ldr      r0, [r5, #0x10]          ; 0203F298 100095e5
	str      r4, [r0, #8]             ; 0203F29C 084080e5
	ldr      r0, [r5, #0x10]          ; 0203F2A0 100095e5
	ldr      r0, [r0, #0xc]           ; 0203F2A4 0c0090e5
	bl       Sub_02035FE4             ; 0203F2A8 4ddbffeb
	ldr      r0, [r5, #0x10]          ; 0203F2AC 100095e5
	str      r4, [r0, #0xc]           ; 0203F2B0 0c4080e5
	ldr      r0, [r5, #0x10]          ; 0203F2B4 100095e5
	ldr      r0, [r0, #0x10]          ; 0203F2B8 100090e5
	bl       Sub_02035FE4             ; 0203F2BC 48dbffeb
	ldr      r0, [r5, #0x10]          ; 0203F2C0 100095e5
	str      r4, [r0, #0x10]          ; 0203F2C4 104080e5
	ldr      r0, [r5, #0x10]          ; 0203F2C8 100095e5
	ldr      r0, [r0, #0x14]          ; 0203F2CC 140090e5
	bl       Sub_02035FE4             ; 0203F2D0 43dbffeb
	ldr      r0, [r5, #0x10]          ; 0203F2D4 100095e5
	str      r4, [r0, #0x14]          ; 0203F2D8 144080e5
	ldr      r0, [r5, #0x10]          ; 0203F2DC 100095e5
	ldr      r0, [r0, #0xc8]          ; 0203F2E0 c80090e5
	bl       Sub_02035FE4             ; 0203F2E4 3edbffeb
	ldr      r0, [r5, #0x10]          ; 0203F2E8 100095e5
	str      r4, [r0, #0xc8]          ; 0203F2EC c84080e5
	ldr      r0, [r5, #0x10]          ; 0203F2F0 100095e5
	bl       Sub_02035FE4             ; 0203F2F4 3adbffeb
	str      r4, [r5, #0x10]          ; 0203F2F8 104085e5
	pop      {r3, r4, r5, pc}         ; 0203F2FC 3880bde8


Sub_0203F300::
; General logic (not yet identified)
; arm at 0x0203F300, 0x28 bytes
; calls: Sub_02035FE4
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0203F300 38402de9
	mov      r5, r0                   ; 0203F304 0050a0e1
	ldr      r0, [r5]                 ; 0203F308 000095e5
	bl       Sub_02035FE4             ; 0203F30C 34dbffeb
	mov      r4, #0                   ; 0203F310 0040a0e3
	ldr      r0, [r5, #4]             ; 0203F314 040095e5
	str      r4, [r5]                 ; 0203F318 004085e5
	bl       Sub_02035FE4             ; 0203F31C 30dbffeb
	str      r4, [r5, #4]             ; 0203F320 044085e5
	pop      {r3, r4, r5, pc}         ; 0203F324 3880bde8


Sub_0203F328::
; References strings: "Out of memory."
; arm at 0x0203F328, 0x4C bytes
; calls: Sub_02033B54, Sub_02044AEC
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0203F328 70402de9
	mov      r6, r0                   ; 0203F32C 0060a0e1
	mov      r4, #1                   ; 0203F330 0140a0e3
	ldr      r5, [r6]                 ; 0203F334 005096e5
	; func pointer
	ldr      r2, [pc, #0x2c]          ; 0203F338 2c209fe5
	mov      r1, r4                   ; 0203F33C 0410a0e1
	mov      r0, #8                   ; 0203F340 0800a0e3
	bl       Sub_02033B54             ; 0203F344 02d2ffeb
	str      r0, [r5, #0x3b4]         ; 0203F348 b40385e5
	cmp      r0, #0                   ; 0203F34C 000050e3
	movne    r0, #0                   ; 0203F350 0000a013
	popne    {r4, r5, r6, pc}         ; 0203F354 7080bd18
	; string "Out of memory."
	ldr      r1, [pc, #0x10]          ; 0203F358 10109fe5
	mov      r0, r6                   ; 0203F35C 0600a0e1
	bl       Sub_02044AEC             ; 0203F360 e11500eb
	mov      r0, r4                   ; 0203F364 0400a0e1
	pop      {r4, r5, r6, pc}         ; 0203F368 7080bde8
	; func pointer -> Sub_0203F300
	.word    0x0203F300          ; 0203F36C
	; ptr to string "Out of memory."
	.word    0x0214D6C4          ; 0203F370


Sub_0203F374::
; General logic (not yet identified)
; arm at 0x0203F374, 0x24 bytes
; calls: Sub_02033BA8
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 0203F374 10402de9
	ldr      r4, [r0]                 ; 0203F378 004090e5
	ldr      r0, [r4, #0x3b4]         ; 0203F37C b40394e5
	cmp      r0, #0                   ; 0203F380 000050e3
	popeq    {r4, pc}                 ; 0203F384 1080bd08
	bl       Sub_02033BA8             ; 0203F388 06d2ffeb
	mov      r0, #0                   ; 0203F38C 0000a0e3
	str      r0, [r4, #0x3b4]         ; 0203F390 b40384e5
	pop      {r4, pc}                 ; 0203F394 1080bde8


Sub_0203F398::
; Leaf function (calls nothing)
; arm at 0x0203F398, 0x14 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0]                 ; 0203F398 000090e5
	ldr      r1, [r1]                 ; 0203F39C 001091e5
	; func pointer
	ldr      ip, [pc]                 ; 0203F3A0 00c09fe5
	bx       ip                       ; 0203F3A4 1cff2fe1
	; func pointer -> Sub_0201EB5C
	.word    0x0201EB5C          ; 0203F3A8


Sub_0203F3AC::
; References strings: "Invalid key name" | "Invalid key value"
; arm at 0x0203F3AC, 0x88 bytes
; calls: Sub_02044AEC, Sub_02035838, Sub_02033CC0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0203F3AC 38402de9
	sub      sp, sp, #8               ; 0203F3B0 08d04de2
	mov      r5, r1                   ; 0203F3B4 0150a0e1
	mov      r4, r3                   ; 0203F3B8 0340a0e1
	cmp      r2, #0                   ; 0203F3BC 000052e3
	bne      .loc_0203F3D8            ; 0203F3C0 0400001a
	; string "Invalid key name"
	ldr      r1, [pc, #0x5c]          ; 0203F3C4 5c109fe5
	bl       Sub_02044AEC             ; 0203F3C8 c71500eb
	add      sp, sp, #8               ; 0203F3CC 08d08de2
	mov      r0, #2                   ; 0203F3D0 0200a0e3
	pop      {r3, r4, r5, pc}         ; 0203F3D4 3880bde8
.loc_0203F3D8:
	cmp      r4, #0                   ; 0203F3D8 000054e3
	bne      .loc_0203F3F4            ; 0203F3DC 0400001a
	; string "Invalid key value"
	ldr      r1, [pc, #0x44]          ; 0203F3E0 44109fe5
	bl       Sub_02044AEC             ; 0203F3E4 c01500eb
	add      sp, sp, #8               ; 0203F3E8 08d08de2
	mov      r0, #2                   ; 0203F3EC 0200a0e3
	pop      {r3, r4, r5, pc}         ; 0203F3F0 3880bde8
.loc_0203F3F4:
	mov      r0, r2                   ; 0203F3F4 0200a0e1
	bl       Sub_02035838             ; 0203F3F8 0ed9ffeb
	str      r0, [sp]                 ; 0203F3FC 00008de5
	mov      r0, r4                   ; 0203F400 0400a0e1
	bl       Sub_02035838             ; 0203F404 0bd9ffeb
	str      r0, [sp, #4]             ; 0203F408 04008de5
	; func pointer
	ldr      r2, [pc, #0x1c]          ; 0203F40C 1c209fe5
	add      r1, sp, #0               ; 0203F410 00108de2
	mov      r0, r5                   ; 0203F414 0500a0e1
	bl       Sub_02033CC0             ; 0203F418 28d2ffeb
	mov      r0, #0                   ; 0203F41C 0000a0e3
	add      sp, sp, #8               ; 0203F420 08d08de2
	pop      {r3, r4, r5, pc}         ; 0203F424 3880bde8
	; ptr to string "Invalid key name"
	.word    0x0214D6D4          ; 0203F428
	; ptr to string "Invalid key value"
	.word    0x0214D6E8          ; 0203F42C
	; func pointer -> Sub_0203F398
	.word    0x0203F398          ; 0203F430


Sub_0203F434::
; References strings: "Invalid key name"
; arm at 0x0203F434, 0xA8 bytes
; calls: Sub_02044AEC, Sub_02035838, Sub_02033DD8, ArrayGetElement, Sub_02035FE4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0203F434 78402de9
	sub      sp, sp, #0xc             ; 0203F438 0cd04de2
	mov      r6, r1                   ; 0203F43C 0160a0e1
	mov      r5, r3                   ; 0203F440 0350a0e1
	cmp      r2, #0                   ; 0203F444 000052e3
	bne      .loc_0203F460            ; 0203F448 0400001a
	; string "Invalid key name"
	ldr      r1, [pc, #0x80]          ; 0203F44C 80109fe5
	bl       Sub_02044AEC             ; 0203F450 a51500eb
	add      sp, sp, #0xc             ; 0203F454 0cd08de2
	mov      r0, #2                   ; 0203F458 0200a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0203F45C 7880bde8
.loc_0203F460:
	mov      r0, r2                   ; 0203F460 0200a0e1
	bl       Sub_02035838             ; 0203F464 f3d8ffeb
	mov      r4, #0                   ; 0203F468 0040a0e3
	str      r0, [sp, #4]             ; 0203F46C 04008de5
	mov      ip, #1                   ; 0203F470 01c0a0e3
	; func pointer
	ldr      r2, [pc, #0x5c]          ; 0203F474 5c209fe5
	add      r1, sp, #4               ; 0203F478 04108de2
	mov      r0, r6                   ; 0203F47C 0600a0e1
	mov      r3, r4                   ; 0203F480 0430a0e1
	str      ip, [sp]                 ; 0203F484 00c08de5
	bl       Sub_02033DD8             ; 0203F488 52d2ffeb
	mov      r1, r0                   ; 0203F48C 0010a0e1
	sub      r0, r4, #1               ; 0203F490 010044e2
	cmp      r1, r0                   ; 0203F494 000051e1
	beq      .loc_0203F4BC            ; 0203F498 0700000a
	mov      r0, r6                   ; 0203F49C 0600a0e1
	bl       ArrayGetElement          ; 0203F4A0 d4d1ffeb
	mov      r4, r0                   ; 0203F4A4 0040a0e1
	ldr      r0, [r4, #4]             ; 0203F4A8 040094e5
	bl       Sub_02035FE4             ; 0203F4AC ccdaffeb
	mov      r0, r5                   ; 0203F4B0 0500a0e1
	bl       Sub_02035838             ; 0203F4B4 dfd8ffeb
	str      r0, [r4, #4]             ; 0203F4B8 040084e5
.loc_0203F4BC:
	ldr      r0, [sp, #4]             ; 0203F4BC 04009de5
	bl       Sub_02035FE4             ; 0203F4C0 c7daffeb
	mov      r0, #0                   ; 0203F4C4 0000a0e3
	str      r0, [sp, #4]             ; 0203F4C8 04008de5
	add      sp, sp, #0xc             ; 0203F4CC 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0203F4D0 7880bde8
	; ptr to string "Invalid key name"
	.word    0x0214D6D4          ; 0203F4D4
	; func pointer -> Sub_0203F398
	.word    0x0203F398          ; 0203F4D8


Sub_0203F4DC::
; References strings: "Invalid key name"
; arm at 0x0203F4DC, 0x98 bytes
; calls: Sub_02044AEC, Sub_02035838, Sub_02033DD8, ArrayGetElement, Sub_02035FE4
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 0203F4DC 78402de9
	sub      sp, sp, #0xc             ; 0203F4E0 0cd04de2
	mov      r6, r1                   ; 0203F4E4 0160a0e1
	mov      r5, r3                   ; 0203F4E8 0350a0e1
	cmp      r2, #0                   ; 0203F4EC 000052e3
	bne      .loc_0203F508            ; 0203F4F0 0400001a
	; string "Invalid key name"
	ldr      r1, [pc, #0x70]          ; 0203F4F4 70109fe5
	bl       Sub_02044AEC             ; 0203F4F8 7b1500eb
	add      sp, sp, #0xc             ; 0203F4FC 0cd08de2
	mov      r0, #2                   ; 0203F500 0200a0e3
	pop      {r3, r4, r5, r6, pc}     ; 0203F504 7880bde8
.loc_0203F508:
	mov      r0, r2                   ; 0203F508 0200a0e1
	bl       Sub_02035838             ; 0203F50C c9d8ffeb
	mov      r4, #0                   ; 0203F510 0040a0e3
	str      r0, [sp, #4]             ; 0203F514 04008de5
	mov      ip, #1                   ; 0203F518 01c0a0e3
	; func pointer
	ldr      r2, [pc, #0x4c]          ; 0203F51C 4c209fe5
	add      r1, sp, #4               ; 0203F520 04108de2
	mov      r0, r6                   ; 0203F524 0600a0e1
	mov      r3, r4                   ; 0203F528 0430a0e1
	str      ip, [sp]                 ; 0203F52C 00c08de5
	bl       Sub_02033DD8             ; 0203F530 28d2ffeb
	mov      r1, r0                   ; 0203F534 0010a0e1
	sub      r0, r4, #1               ; 0203F538 010044e2
	cmp      r1, r0                   ; 0203F53C 000051e1
	beq      .loc_0203F554            ; 0203F540 0300000a
	mov      r0, r6                   ; 0203F544 0600a0e1
	bl       ArrayGetElement          ; 0203F548 aad1ffeb
	ldr      r0, [r0, #4]             ; 0203F54C 040090e5
	str      r0, [r5]                 ; 0203F550 000085e5
.loc_0203F554:
	ldr      r0, [sp, #4]             ; 0203F554 04009de5
	bl       Sub_02035FE4             ; 0203F558 a1daffeb
	mov      r0, #0                   ; 0203F55C 0000a0e3
	str      r0, [sp, #4]             ; 0203F560 04008de5
	add      sp, sp, #0xc             ; 0203F564 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 0203F568 7880bde8
	; ptr to string "Invalid key name"
	.word    0x0214D6D4          ; 0203F56C
	; func pointer -> Sub_0203F398
	.word    0x0203F398          ; 0203F570


Format_0203F574::
; References strings: "\keys\%d" | "gpiSaveKeysToBuffer: buffer Out of memor" | "Out of memory."
; Uses multiply instructions
; Contains a loop
; arm at 0x0203F574, 0x340 bytes, class: format
; calls: ArrayGetCount, Sub_02004F4C, ArrayGetElement, Strlen, Sub_02035FB4, Sub_02035E3C, Sub_02044AEC, Memcpy_0201EB2C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0203F574 f04f2de9
	sub      sp, sp, #0x4c            ; 0203F578 4cd04de2
	str      r0, [sp]                 ; 0203F57C 00008de5
	ldr      r0, [r0]                 ; 0203F580 000090e5
	str      r1, [sp, #4]             ; 0203F584 04108de5
	str      r0, [sp, #8]             ; 0203F588 08008de5
	ldr      r0, [r0, #0x3b4]         ; 0203F58C b40390e5
	mov      r5, #3                   ; 0203F590 0350a0e3
	mov      r8, #0                   ; 0203F594 0080a0e3
	bl       ArrayGetCount            ; 0203F598 94d1ffeb
	mov      fp, r0                   ; 0203F59C 00b0a0e1
	; string "\keys\%d"
	ldr      r1, [pc, #0x2f8]         ; 0203F5A0 f8129fe5
	add      r0, sp, #0xc             ; 0203F5A4 0c008de2
	mov      r2, fp                   ; 0203F5A8 0b20a0e1
	bl       Sub_02004F4C             ; 0203F5AC 6616ffeb
	mov      sb, r8                   ; 0203F5B0 0890a0e1
	cmp      fp, #0                   ; 0203F5B4 00005be3
	ble      .loc_0203F6BC            ; 0203F5B8 3f0000da
	ldr      r6, [pc, #0x2e0]         ; 0203F5BC e0629fe5
.loc_0203F5C0:
	ldr      r0, [sp, #8]             ; 0203F5C0 08009de5
	mov      r1, sb                   ; 0203F5C4 0910a0e1
	ldr      r0, [r0, #0x3b4]         ; 0203F5C8 b40390e5
	bl       ArrayGetElement          ; 0203F5CC 89d1ffeb
	mov      r7, r0                   ; 0203F5D0 0070a0e1
	ldr      sl, [r7]                 ; 0203F5D4 00a097e5
	mov      r0, sl                   ; 0203F5D8 0a00a0e1
	bl       Strlen                   ; 0203F5DC 057dffeb
	umull    r1, r2, r0, r6           ; 0203F5E0 901682e0
	lsr      r2, r2, #1               ; 0203F5E4 a220a0e1
	umull    r1, r2, r5, r2           ; 0203F5E8 951282e0
	subs     r2, r0, r1               ; 0203F5EC 012050e0
	mov      r0, sl                   ; 0203F5F0 0a00a0e1
	beq      .loc_0203F62C            ; 0203F5F4 0c00000a
	bl       Strlen                   ; 0203F5F8 fe7cffeb
	mov      r4, r0                   ; 0203F5FC 0040a0e1
	mov      r0, sl                   ; 0203F600 0a00a0e1
	bl       Strlen                   ; 0203F604 fb7cffeb
	lsl      r1, r0, #2               ; 0203F608 0011a0e1
	umull    r0, r2, r1, r6           ; 0203F60C 910682e0
	umull    r0, r1, r4, r6           ; 0203F610 940681e0
	lsr      r1, r1, #1               ; 0203F614 a110a0e1
	umull    r0, r1, r5, r1           ; 0203F618 950181e0
	sub      r1, r4, r0               ; 0203F61C 001044e0
	rsb      r0, r1, #4               ; 0203F620 040061e2
	add      r4, r0, r2, lsr #1       ; 0203F624 a24080e0
	b        .loc_0203F63C            ; 0203F628 030000ea
.loc_0203F62C:
	bl       Strlen                   ; 0203F62C f17cffeb
	lsl      r1, r0, #2               ; 0203F630 0011a0e1
	umull    r0, r4, r1, r6           ; 0203F634 910684e0
	lsr      r4, r4, #1               ; 0203F638 a440a0e1
.loc_0203F63C:
	ldr      sl, [r7, #4]             ; 0203F63C 04a097e5
	mov      r0, sl                   ; 0203F640 0a00a0e1
	bl       Strlen                   ; 0203F644 eb7cffeb
	umull    r1, r2, r0, r6           ; 0203F648 901682e0
	lsr      r2, r2, #1               ; 0203F64C a220a0e1
	umull    r1, r2, r5, r2           ; 0203F650 951282e0
	subs     r2, r0, r1               ; 0203F654 012050e0
	mov      r0, sl                   ; 0203F658 0a00a0e1
	beq      .loc_0203F694            ; 0203F65C 0c00000a
	bl       Strlen                   ; 0203F660 e47cffeb
	mov      r7, r0                   ; 0203F664 0070a0e1
	mov      r0, sl                   ; 0203F668 0a00a0e1
	bl       Strlen                   ; 0203F66C e17cffeb
	lsl      r1, r0, #2               ; 0203F670 0011a0e1
	umull    r0, r2, r1, r6           ; 0203F674 910682e0
	umull    r0, r1, r7, r6           ; 0203F678 970681e0
	lsr      r1, r1, #1               ; 0203F67C a110a0e1
	umull    r0, r1, r5, r1           ; 0203F680 950181e0
	sub      r1, r7, r0               ; 0203F684 001047e0
	rsb      r0, r1, #4               ; 0203F688 040061e2
	add      r2, r0, r2, lsr #1       ; 0203F68C a22080e0
	b        .loc_0203F6A4            ; 0203F690 030000ea
.loc_0203F694:
	bl       Strlen                   ; 0203F694 d77cffeb
	lsl      r1, r0, #2               ; 0203F698 0011a0e1
	umull    r0, r2, r1, r6           ; 0203F69C 910682e0
	lsr      r2, r2, #1               ; 0203F6A0 a220a0e1
.loc_0203F6A4:
	add      r0, r4, #2               ; 0203F6A4 020084e2
	add      r0, r0, r2               ; 0203F6A8 020080e0
	add      sb, sb, #1               ; 0203F6AC 019089e2
	cmp      sb, fp                   ; 0203F6B0 0b0059e1
	add      r8, r8, r0               ; 0203F6B4 008088e0
	blt      .loc_0203F5C0            ; 0203F6B8 c0ffffba
.loc_0203F6BC:
	add      r5, sp, #0xc             ; 0203F6BC 0c508de2
	mov      r0, r5                   ; 0203F6C0 0500a0e1
	mov      r4, #3                   ; 0203F6C4 0340a0e3
	bl       Strlen                   ; 0203F6C8 ca7cffeb
	add      r0, r8, r0               ; 0203F6CC 000088e0
	add      r0, r0, #1               ; 0203F6D0 010080e2
	bl       Sub_02035FB4             ; 0203F6D4 36daffeb
	ldr      r1, [sp, #4]             ; 0203F6D8 04109de5
	cmp      r0, #0                   ; 0203F6DC 000050e3
	str      r0, [r1]                 ; 0203F6E0 000081e5
	bne      .loc_0203F718            ; 0203F6E4 0b00001a
	mov      r4, #1                   ; 0203F6E8 0140a0e3
	; string "gpiSaveKeysToBuffer: buffer Out of memory."
	ldr      r3, [pc, #0x1b4]         ; 0203F6EC b4319fe5
	mov      r0, r4                   ; 0203F6F0 0400a0e1
	mov      r2, r4                   ; 0203F6F4 0420a0e1
	mov      r1, #2                   ; 0203F6F8 0210a0e3
	bl       Sub_02035E3C             ; 0203F6FC ced9ffeb
	; string "Out of memory."
	ldr      r1, [pc, #0x1a4]         ; 0203F700 a4119fe5
	ldr      r0, [sp]                 ; 0203F704 00009de5
	bl       Sub_02044AEC             ; 0203F708 f71400eb
	add      sp, sp, #0x4c            ; 0203F70C 4cd08de2
	mov      r0, r4                   ; 0203F710 0400a0e1
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203F714 f08fbde8
.loc_0203F718:
	mov      r1, r5                   ; 0203F718 0510a0e1
	bl       Sub_02004F4C             ; 0203F71C 0a16ffeb
	ldr      r1, [sp, #4]             ; 0203F720 04109de5
	cmp      fp, #0                   ; 0203F724 00005be3
	ldr      r1, [r1]                 ; 0203F728 001091e5
	mov      sl, #0                   ; 0203F72C 00a0a0e3
	add      r7, r1, r0               ; 0203F730 007081e0
	ble      .loc_0203F894            ; 0203F734 560000da
	ldr      r5, [pc, #0x164]         ; 0203F738 64519fe5
.loc_0203F73C:
	ldr      r0, [sp, #8]             ; 0203F73C 08009de5
	mov      r1, sl                   ; 0203F740 0a10a0e1
	ldr      r0, [r0, #0x3b4]         ; 0203F744 b40390e5
	bl       ArrayGetElement          ; 0203F748 2ad1ffeb
	mov      r8, r0                   ; 0203F74C 0080a0e1
	; ptr 0x0214D734
	ldr      r1, [pc, #0x158]         ; 0203F750 58119fe5
	mov      r0, r7                   ; 0203F754 0700a0e1
	bl       Memcpy_0201EB2C          ; 0203F758 f37cffeb
	ldr      r6, [r8]                 ; 0203F75C 006098e5
	add      r7, r7, #1               ; 0203F760 017087e2
	mov      r0, r6                   ; 0203F764 0600a0e1
	bl       Strlen                   ; 0203F768 a27cffeb
	mov      r2, r0                   ; 0203F76C 0020a0e1
	mov      r0, r6                   ; 0203F770 0600a0e1
	mov      r1, r7                   ; 0203F774 0710a0e1
	mov      r3, #2                   ; 0203F778 0230a0e3
	bl       Sub_02035C48             ; 0203F77C 31d9ffeb
	ldr      sb, [r8]                 ; 0203F780 009098e5
	mov      r0, sb                   ; 0203F784 0900a0e1
	bl       Strlen                   ; 0203F788 9a7cffeb
	umull    r1, r2, r0, r5           ; 0203F78C 901582e0
	lsr      r2, r2, #1               ; 0203F790 a220a0e1
	umull    r1, r2, r4, r2           ; 0203F794 941282e0
	subs     r2, r0, r1               ; 0203F798 012050e0
	mov      r0, sb                   ; 0203F79C 0900a0e1
	beq      .loc_0203F7DC            ; 0203F7A0 0d00000a
	bl       Strlen                   ; 0203F7A4 937cffeb
	mov      r6, r0                   ; 0203F7A8 0060a0e1
	mov      r0, sb                   ; 0203F7AC 0900a0e1
	bl       Strlen                   ; 0203F7B0 907cffeb
	lsl      r1, r0, #2               ; 0203F7B4 0011a0e1
	umull    r0, r2, r1, r5           ; 0203F7B8 910582e0
	umull    r0, r1, r6, r5           ; 0203F7BC 960581e0
	lsr      r1, r1, #1               ; 0203F7C0 a110a0e1
	umull    r0, r1, r4, r1           ; 0203F7C4 940181e0
	sub      r1, r6, r0               ; 0203F7C8 001046e0
	rsb      r0, r1, #4               ; 0203F7CC 040061e2
	add      r0, r0, r2, lsr #1       ; 0203F7D0 a20080e0
	add      r7, r7, r0               ; 0203F7D4 007087e0
	b        .loc_0203F7EC            ; 0203F7D8 030000ea
.loc_0203F7DC:
	bl       Strlen                   ; 0203F7DC 857cffeb
	lsl      r1, r0, #2               ; 0203F7E0 0011a0e1
	umull    r0, r2, r1, r5           ; 0203F7E4 910582e0
	add      r7, r7, r2, lsr #1       ; 0203F7E8 a27087e0
.loc_0203F7EC:
	; ptr 0x0214D734
	ldr      r1, [pc, #0xbc]          ; 0203F7EC bc109fe5
	mov      r0, r7                   ; 0203F7F0 0700a0e1
	bl       Memcpy_0201EB2C          ; 0203F7F4 cc7cffeb
	ldr      r6, [r8, #4]             ; 0203F7F8 046098e5
	add      r7, r7, #1               ; 0203F7FC 017087e2
	mov      r0, r6                   ; 0203F800 0600a0e1
	bl       Strlen                   ; 0203F804 7b7cffeb
	mov      r2, r0                   ; 0203F808 0020a0e1
	mov      r0, r6                   ; 0203F80C 0600a0e1
	mov      r1, r7                   ; 0203F810 0710a0e1
	mov      r3, #2                   ; 0203F814 0230a0e3
	bl       Sub_02035C48             ; 0203F818 0ad9ffeb
	ldr      r8, [r8, #4]             ; 0203F81C 048098e5
	mov      r0, r8                   ; 0203F820 0800a0e1
	bl       Strlen                   ; 0203F824 737cffeb
	umull    r1, r2, r0, r5           ; 0203F828 901582e0
	lsr      r2, r2, #1               ; 0203F82C a220a0e1
	umull    r1, r2, r4, r2           ; 0203F830 941282e0
	subs     r2, r0, r1               ; 0203F834 012050e0
	mov      r0, r8                   ; 0203F838 0800a0e1
	beq      .loc_0203F878            ; 0203F83C 0d00000a
	bl       Strlen                   ; 0203F840 6c7cffeb
	mov      r6, r0                   ; 0203F844 0060a0e1
	mov      r0, r8                   ; 0203F848 0800a0e1
	bl       Strlen                   ; 0203F84C 697cffeb
	lsl      r1, r0, #2               ; 0203F850 0011a0e1
	umull    r0, r2, r1, r5           ; 0203F854 910582e0
	umull    r0, r1, r6, r5           ; 0203F858 960581e0
	lsr      r1, r1, #1               ; 0203F85C a110a0e1
	umull    r0, r1, r4, r1           ; 0203F860 940181e0
	sub      r1, r6, r0               ; 0203F864 001046e0
	rsb      r0, r1, #4               ; 0203F868 040061e2
	add      r0, r0, r2, lsr #1       ; 0203F86C a20080e0
	add      r7, r7, r0               ; 0203F870 007087e0
	b        .loc_0203F888            ; 0203F874 030000ea
.loc_0203F878:
	bl       Strlen                   ; 0203F878 5e7cffeb
	lsl      r1, r0, #2               ; 0203F87C 0011a0e1
	umull    r0, r2, r1, r5           ; 0203F880 910582e0
	add      r7, r7, r2, lsr #1       ; 0203F884 a27087e0
.loc_0203F888:
	add      sl, sl, #1               ; 0203F888 01a08ae2
	cmp      sl, fp                   ; 0203F88C 0b005ae1
	blt      .loc_0203F73C            ; 0203F890 a9ffffba
.loc_0203F894:
	mov      r0, #0                   ; 0203F894 0000a0e3
	add      sp, sp, #0x4c            ; 0203F898 4cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203F89C f08fbde8
	; ptr to string "\keys\%d"
	.word    0x0214D6FC          ; 0203F8A0
	.word    0xAAAAAAAB          ; 0203F8A4
	; ptr to string "gpiSaveKeysToBuffer: buffer Out of memory."
	.word    0x0214D708          ; 0203F8A8
	; ptr to string "Out of memory."
	.word    0x0214D6C4          ; 0203F8AC
	.word    0x0214D734          ; 0203F8B0


Sub_0203F8B4::
; References strings: "Out of memory."
; Contains a loop
; arm at 0x0203F8B4, 0x38C bytes
; calls: Sub_02035FB4, Sub_02044AEC, Sub_0201C62C, Sub_0203BA2C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0203F8B4 f8432de9
	sub      sp, sp, #0x10            ; 0203F8B8 10d04de2
	mov      r7, r1                   ; 0203F8BC 0170a0e1
	ldr      r2, [r7, #0xc]           ; 0203F8C0 0c2097e5
	ldr      r1, [r7, #0x10]          ; 0203F8C4 101097e5
	mov      r8, r0                   ; 0203F8C8 0080a0e1
	str      r2, [sp, #8]             ; 0203F8CC 08208de5
	str      r1, [sp, #0xc]           ; 0203F8D0 0c108de5
	cmp      r2, #0                   ; 0203F8D4 000052e3
	ldr      r6, [r8]                 ; 0203F8D8 006098e5
	mov      r4, #0                   ; 0203F8DC 0040a0e3
	add      r5, sp, #8               ; 0203F8E0 08508de2
	beq      .loc_0203FC2C            ; 0203F8E4 d000000a
	ldr      r0, [r7]                 ; 0203F8E8 000097e5
	cmp      r0, #6                   ; 0203F8EC 060050e3
	addls    pc, pc, r0, lsl #2       ; 0203F8F0 00f18f90
	b        .loc_0203FC2C            ; 0203F8F4 cc0000ea
.loc_0203F8F8:
	b        .loc_0203F914            ; 0203F8F8 050000ea
.loc_0203F8FC:
	b        .loc_0203F998            ; 0203F8FC 250000ea
.loc_0203F900:
	b        .loc_0203FA80            ; 0203F900 5e0000ea
.loc_0203F904:
	b        .loc_0203FAE8            ; 0203F904 770000ea
.loc_0203F908:
	b        .loc_0203FB68            ; 0203F908 960000ea
.loc_0203F90C:
	b        .loc_0203FA0C            ; 0203F90C 3e0000ea
.loc_0203F910:
	b        .loc_0203FBCC            ; 0203F910 ad0000ea
.loc_0203F914:
	mov      sb, #0x20                ; 0203F914 2090a0e3
	mov      r0, sb                   ; 0203F918 0900a0e1
	bl       Sub_02035FB4             ; 0203F91C a4d9ffeb
	movs     r5, r0                   ; 0203F920 0050b0e1
	bne      .loc_0203F940            ; 0203F924 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x308]         ; 0203F928 08139fe5
	mov      r0, r8                   ; 0203F92C 0800a0e1
	bl       Sub_02044AEC             ; 0203F930 6d1400eb
	add      sp, sp, #0x10            ; 0203F934 10d08de2
	mov      r0, #1                   ; 0203F938 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203F93C f883bde8
.loc_0203F940:
	mov      r1, r4                   ; 0203F940 0410a0e1
	mov      r2, sb                   ; 0203F944 0920a0e1
	bl       Sub_0201C62C             ; 0203F948 3773ffeb
	ldr      r1, [r7, #0x1c]          ; 0203F94C 1c1097e5
	ldr      r0, [pc, #0x2e4]         ; 0203F950 e4029fe5
	str      r1, [r5]                 ; 0203F954 001085e5
	ldr      r1, [r6, #0x5b8]         ; 0203F958 b81596e5
	mov      r3, r5                   ; 0203F95C 0530a0e1
	cmp      r1, r0                   ; 0203F960 000051e1
	ldreq    r0, [r6, #0x1a0]         ; 0203F964 a0019605
	add      r1, sp, #8               ; 0203F968 08108de2
	streq    r0, [r5, #4]             ; 0203F96C 04008505
	streq    r4, [r6, #0x1a0]         ; 0203F970 a0418605
	str      r7, [sp]                 ; 0203F974 00708de5
	mov      r0, r8                   ; 0203F978 0800a0e1
	str      r4, [sp, #4]             ; 0203F97C 04408de5
	ldm      r1, {r1, r2}             ; 0203F980 060091e8
	bl       Sub_0203BA2C             ; 0203F984 28f0ffeb
	cmp      r0, #0                   ; 0203F988 000050e3
	beq      .loc_0203FC2C            ; 0203F98C a600000a
	add      sp, sp, #0x10            ; 0203F990 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203F994 f883bde8
.loc_0203F998:
	mov      r0, #8                   ; 0203F998 0800a0e3
	bl       Sub_02035FB4             ; 0203F99C 84d9ffeb
	movs     r3, r0                   ; 0203F9A0 0030b0e1
	bne      .loc_0203F9C0            ; 0203F9A4 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x288]         ; 0203F9A8 88129fe5
	mov      r0, r8                   ; 0203F9AC 0800a0e1
	bl       Sub_02044AEC             ; 0203F9B0 4d1400eb
	add      sp, sp, #0x10            ; 0203F9B4 10d08de2
	mov      r0, #1                   ; 0203F9B8 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203F9BC f883bde8
.loc_0203F9C0:
	strb     r4, [r3]                 ; 0203F9C0 0040c3e5
	strb     r4, [r3, #1]             ; 0203F9C4 0140c3e5
	strb     r4, [r3, #2]             ; 0203F9C8 0240c3e5
	strb     r4, [r3, #3]             ; 0203F9CC 0340c3e5
	strb     r4, [r3, #4]             ; 0203F9D0 0440c3e5
	strb     r4, [r3, #5]             ; 0203F9D4 0540c3e5
	strb     r4, [r3, #6]             ; 0203F9D8 0640c3e5
	ldr      r0, [r7, #0x1c]          ; 0203F9DC 1c0097e5
	strb     r4, [r3, #7]             ; 0203F9E0 0740c3e5
	str      r0, [r3]                 ; 0203F9E4 000083e5
	str      r7, [sp]                 ; 0203F9E8 00708de5
	mov      r0, r8                   ; 0203F9EC 0800a0e1
	str      r4, [sp, #4]             ; 0203F9F0 04408de5
	ldm      r5, {r1, r2}             ; 0203F9F4 060095e8
	bl       Sub_0203BA2C             ; 0203F9F8 0bf0ffeb
	cmp      r0, #0                   ; 0203F9FC 000050e3
	beq      .loc_0203FC2C            ; 0203FA00 8900000a
	add      sp, sp, #0x10            ; 0203FA04 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FA08 f883bde8
.loc_0203FA0C:
	mov      r0, #8                   ; 0203FA0C 0800a0e3
	bl       Sub_02035FB4             ; 0203FA10 67d9ffeb
	movs     r3, r0                   ; 0203FA14 0030b0e1
	bne      .loc_0203FA34            ; 0203FA18 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x214]         ; 0203FA1C 14129fe5
	mov      r0, r8                   ; 0203FA20 0800a0e1
	bl       Sub_02044AEC             ; 0203FA24 301400eb
	add      sp, sp, #0x10            ; 0203FA28 10d08de2
	mov      r0, #1                   ; 0203FA2C 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FA30 f883bde8
.loc_0203FA34:
	strb     r4, [r3]                 ; 0203FA34 0040c3e5
	strb     r4, [r3, #1]             ; 0203FA38 0140c3e5
	strb     r4, [r3, #2]             ; 0203FA3C 0240c3e5
	strb     r4, [r3, #3]             ; 0203FA40 0340c3e5
	strb     r4, [r3, #4]             ; 0203FA44 0440c3e5
	strb     r4, [r3, #5]             ; 0203FA48 0540c3e5
	strb     r4, [r3, #6]             ; 0203FA4C 0640c3e5
	ldr      r0, [r7, #0x1c]          ; 0203FA50 1c0097e5
	strb     r4, [r3, #7]             ; 0203FA54 0740c3e5
	str      r0, [r3]                 ; 0203FA58 000083e5
	str      r7, [sp]                 ; 0203FA5C 00708de5
	mov      r0, r8                   ; 0203FA60 0800a0e1
	str      r4, [sp, #4]             ; 0203FA64 04408de5
	ldm      r5, {r1, r2}             ; 0203FA68 060095e8
	bl       Sub_0203BA2C             ; 0203FA6C eeefffeb
	cmp      r0, #0                   ; 0203FA70 000050e3
	beq      .loc_0203FC2C            ; 0203FA74 6c00000a
	add      sp, sp, #0x10            ; 0203FA78 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FA7C f883bde8
.loc_0203FA80:
	mov      sb, #0x204               ; 0203FA80 819fa0e3
	mov      r0, sb                   ; 0203FA84 0900a0e1
	bl       Sub_02035FB4             ; 0203FA88 49d9ffeb
	movs     r6, r0                   ; 0203FA8C 0060b0e1
	bne      .loc_0203FAAC            ; 0203FA90 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x19c]         ; 0203FA94 9c119fe5
	mov      r0, r8                   ; 0203FA98 0800a0e1
	bl       Sub_02044AEC             ; 0203FA9C 121400eb
	add      sp, sp, #0x10            ; 0203FAA0 10d08de2
	mov      r0, #1                   ; 0203FAA4 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FAA8 f883bde8
.loc_0203FAAC:
	mov      r1, r4                   ; 0203FAAC 0410a0e1
	mov      r2, sb                   ; 0203FAB0 0920a0e1
	bl       Sub_0201C62C             ; 0203FAB4 dc72ffeb
	ldr      r1, [r7, #0x1c]          ; 0203FAB8 1c1097e5
	mov      r0, r8                   ; 0203FABC 0800a0e1
	str      r1, [r6]                 ; 0203FAC0 001086e5
	str      r7, [sp]                 ; 0203FAC4 00708de5
	mov      r3, r6                   ; 0203FAC8 0630a0e1
	str      r4, [sp, #4]             ; 0203FACC 04408de5
	ldm      r5, {r1, r2}             ; 0203FAD0 060095e8
	bl       Sub_0203BA2C             ; 0203FAD4 d4efffeb
	cmp      r0, #0                   ; 0203FAD8 000050e3
	beq      .loc_0203FC2C            ; 0203FADC 5200000a
	add      sp, sp, #0x10            ; 0203FAE0 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FAE4 f883bde8
.loc_0203FAE8:
	mov      r0, #0x10                ; 0203FAE8 1000a0e3
	bl       Sub_02035FB4             ; 0203FAEC 30d9ffeb
	movs     r3, r0                   ; 0203FAF0 0030b0e1
	bne      .loc_0203FB10            ; 0203FAF4 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x138]         ; 0203FAF8 38119fe5
	mov      r0, r8                   ; 0203FAFC 0800a0e1
	bl       Sub_02044AEC             ; 0203FB00 f91300eb
	add      sp, sp, #0x10            ; 0203FB04 10d08de2
	mov      r0, #1                   ; 0203FB08 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FB0C f883bde8
.loc_0203FB10:
	mov      r1, r3                   ; 0203FB10 0310a0e1
	mov      r0, #4                   ; 0203FB14 0400a0e3
.loc_0203FB18:
	strb     r4, [r1]                 ; 0203FB18 0040c1e5
	strb     r4, [r1, #1]             ; 0203FB1C 0140c1e5
	strb     r4, [r1, #2]             ; 0203FB20 0240c1e5
	strb     r4, [r1, #3]             ; 0203FB24 0340c1e5
	add      r1, r1, #4               ; 0203FB28 041081e2
	subs     r0, r0, #1               ; 0203FB2C 010050e2
	bne      .loc_0203FB18            ; 0203FB30 f8ffff1a
	ldr      r0, [r7, #0x1c]          ; 0203FB34 1c0097e5
	add      r1, sp, #8               ; 0203FB38 08108de2
	str      r0, [r3]                 ; 0203FB3C 000083e5
	str      r4, [r3, #0xc]           ; 0203FB40 0c4083e5
	str      r7, [sp]                 ; 0203FB44 00708de5
	mov      r0, r8                   ; 0203FB48 0800a0e1
	str      r4, [sp, #4]             ; 0203FB4C 04408de5
	ldm      r1, {r1, r2}             ; 0203FB50 060091e8
	bl       Sub_0203BA2C             ; 0203FB54 b4efffeb
	cmp      r0, #0                   ; 0203FB58 000050e3
	beq      .loc_0203FC2C            ; 0203FB5C 3200000a
	add      sp, sp, #0x10            ; 0203FB60 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FB64 f883bde8
.loc_0203FB68:
	mov      r0, #4                   ; 0203FB68 0400a0e3
	bl       Sub_02035FB4             ; 0203FB6C 10d9ffeb
	movs     r3, r0                   ; 0203FB70 0030b0e1
	bne      .loc_0203FB90            ; 0203FB74 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0xb8]          ; 0203FB78 b8109fe5
	mov      r0, r8                   ; 0203FB7C 0800a0e1
	bl       Sub_02044AEC             ; 0203FB80 d91300eb
	add      sp, sp, #0x10            ; 0203FB84 10d08de2
	mov      r0, #1                   ; 0203FB88 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FB8C f883bde8
.loc_0203FB90:
	strb     r4, [r3]                 ; 0203FB90 0040c3e5
	strb     r4, [r3, #1]             ; 0203FB94 0140c3e5
	strb     r4, [r3, #2]             ; 0203FB98 0240c3e5
	ldr      r0, [r7, #0x1c]          ; 0203FB9C 1c0097e5
	strb     r4, [r3, #3]             ; 0203FBA0 0340c3e5
	str      r0, [r3]                 ; 0203FBA4 000083e5
	str      r7, [sp]                 ; 0203FBA8 00708de5
	mov      r0, r8                   ; 0203FBAC 0800a0e1
	str      r4, [sp, #4]             ; 0203FBB0 04408de5
	ldm      r5, {r1, r2}             ; 0203FBB4 060095e8
	bl       Sub_0203BA2C             ; 0203FBB8 9befffeb
	cmp      r0, #0                   ; 0203FBBC 000050e3
	beq      .loc_0203FC2C            ; 0203FBC0 1900000a
	add      sp, sp, #0x10            ; 0203FBC4 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FBC8 f883bde8
.loc_0203FBCC:
	mov      r0, #4                   ; 0203FBCC 0400a0e3
	bl       Sub_02035FB4             ; 0203FBD0 f7d8ffeb
	movs     r3, r0                   ; 0203FBD4 0030b0e1
	bne      .loc_0203FBF4            ; 0203FBD8 0500001a
	; string "Out of memory."
	ldr      r1, [pc, #0x54]          ; 0203FBDC 54109fe5
	mov      r0, r8                   ; 0203FBE0 0800a0e1
	bl       Sub_02044AEC             ; 0203FBE4 c01300eb
	add      sp, sp, #0x10            ; 0203FBE8 10d08de2
	mov      r0, #1                   ; 0203FBEC 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FBF0 f883bde8
.loc_0203FBF4:
	strb     r4, [r3]                 ; 0203FBF4 0040c3e5
	strb     r4, [r3, #1]             ; 0203FBF8 0140c3e5
	strb     r4, [r3, #2]             ; 0203FBFC 0240c3e5
	ldr      r0, [r7, #0x1c]          ; 0203FC00 1c0097e5
	strb     r4, [r3, #3]             ; 0203FC04 0340c3e5
	str      r0, [r3]                 ; 0203FC08 000083e5
	str      r7, [sp]                 ; 0203FC0C 00708de5
	mov      r0, r8                   ; 0203FC10 0800a0e1
	str      r4, [sp, #4]             ; 0203FC14 04408de5
	ldm      r5, {r1, r2}             ; 0203FC18 060095e8
	bl       Sub_0203BA2C             ; 0203FC1C 82efffeb
	cmp      r0, #0                   ; 0203FC20 000050e3
	addne    sp, sp, #0x10            ; 0203FC24 10d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FC28 f883bd18
.loc_0203FC2C:
	mov      r0, #0                   ; 0203FC2C 0000a0e3
	add      sp, sp, #0x10            ; 0203FC30 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 0203FC34 f883bde8
	; ptr to string "Out of memory."
	.word    0x0214D738          ; 0203FC38
	.word    0x00000201          ; 0203FC3C


Sub_0203FC40::
; References strings: "Out of memory."
; arm at 0x0203FC40, 0xB8 bytes
; calls: Sub_02035FB4, Sub_02044AEC
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0203FC40 f0412de9
	mov      r8, r0                   ; 0203FC44 0080a0e1
	mov      r0, #0x24                ; 0203FC48 2400a0e3
	mov      r7, r1                   ; 0203FC4C 0170a0e1
	mov      r6, r2                   ; 0203FC50 0260a0e1
	mov      r5, r3                   ; 0203FC54 0350a0e1
	ldr      r4, [r8]                 ; 0203FC58 004098e5
	bl       Sub_02035FB4             ; 0203FC5C d4d8ffeb
	cmp      r0, #0                   ; 0203FC60 000050e3
	bne      .loc_0203FC7C            ; 0203FC64 0400001a
	; string "Out of memory."
	ldr      r1, [pc, #0x84]          ; 0203FC68 84109fe5
	mov      r0, r8                   ; 0203FC6C 0800a0e1
	bl       Sub_02044AEC             ; 0203FC70 9d1300eb
	mov      r0, #1                   ; 0203FC74 0100a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 0203FC78 f081bde8
.loc_0203FC7C:
	str      r7, [r0]                 ; 0203FC7C 007080e5
	ldr      r1, [sp, #0x18]          ; 0203FC80 18109de5
	str      r6, [r0, #4]             ; 0203FC84 046080e5
	str      r1, [r0, #8]             ; 0203FC88 081080e5
	mov      r1, #0                   ; 0203FC8C 0010a0e3
	str      r1, [r0, #0x14]          ; 0203FC90 141080e5
	cmp      r7, #0                   ; 0203FC94 000057e3
	moveq    r1, #1                   ; 0203FC98 0110a003
	streq    r1, [r0, #0x18]          ; 0203FC9C 18108005
	beq      .loc_0203FCC4            ; 0203FCA0 0700000a
	ldr      r2, [r4, #0x234]         ; 0203FCA4 342294e5
	add      r1, r2, #1               ; 0203FCA8 011082e2
	str      r1, [r4, #0x234]         ; 0203FCAC 341284e5
	str      r2, [r0, #0x18]          ; 0203FCB0 182080e5
	ldr      r1, [r4, #0x234]         ; 0203FCB4 341294e5
	cmp      r1, #2                   ; 0203FCB8 020051e3
	movlt    r1, #2                   ; 0203FCBC 0210a0b3
	strlt    r1, [r4, #0x234]         ; 0203FCC0 341284b5
.loc_0203FCC4:
	mov      r3, #0                   ; 0203FCC4 0030a0e3
	ldr      r2, [sp, #0x1c]          ; 0203FCC8 1c209de5
	str      r3, [r0, #0x1c]          ; 0203FCCC 1c3080e5
	ldr      r1, [sp, #0x20]          ; 0203FCD0 20109de5
	str      r2, [r0, #0xc]           ; 0203FCD4 0c2080e5
	str      r1, [r0, #0x10]          ; 0203FCD8 101080e5
	ldr      r1, [r4, #0x5c4]         ; 0203FCDC c41594e5
	str      r1, [r0, #0x20]          ; 0203FCE0 201080e5
	str      r0, [r4, #0x5c4]         ; 0203FCE4 c40584e5
	str      r0, [r5]                 ; 0203FCE8 000085e5
	mov      r0, r3                   ; 0203FCEC 0300a0e1
	pop      {r4, r5, r6, r7, r8, pc} ; 0203FCF0 f081bde8
	; ptr to string "Out of memory."
	.word    0x0214D738          ; 0203FCF4


Sub_0203FCF8::
; General logic (not yet identified)
; arm at 0x0203FCF8, 0x74 bytes
; calls: Sub_0203532C, Sub_02035318, Sub_02035FE4
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0203FCF8 70402de9
	mov      r4, r1                   ; 0203FCFC 0140a0e1
	ldr      r1, [r4]                 ; 0203FD00 001094e5
	ldr      r2, [r0]                 ; 0203FD04 002090e5
	cmp      r1, #3                   ; 0203FD08 030051e3
	bne      .loc_0203FD50            ; 0203FD0C 0f00001a
	ldr      r0, [r2, #0x238]         ; 0203FD10 380292e5
	ldr      r6, [r4, #4]             ; 0203FD14 046094e5
	sub      r0, r0, #1               ; 0203FD18 010040e2
	str      r0, [r2, #0x238]         ; 0203FD1C 380282e5
	ldr      r0, [r6, #4]             ; 0203FD20 040096e5
	mov      r1, #2                   ; 0203FD24 0210a0e3
	bl       Sub_0203532C             ; 0203FD28 7fd5ffeb
	ldr      r0, [r6, #4]             ; 0203FD2C 040096e5
	bl       Sub_02035318             ; 0203FD30 78d5ffeb
	ldr      r0, [r6, #0x18]          ; 0203FD34 180096e5
	bl       Sub_02035FE4             ; 0203FD38 a9d8ffeb
	mov      r5, #0                   ; 0203FD3C 0050a0e3
	str      r5, [r6, #0x18]          ; 0203FD40 185086e5
	ldr      r0, [r6, #8]             ; 0203FD44 080096e5
	bl       Sub_02035FE4             ; 0203FD48 a5d8ffeb
	str      r5, [r6, #8]             ; 0203FD4C 085086e5
.loc_0203FD50:
	ldr      r0, [r4, #4]             ; 0203FD50 040094e5
	bl       Sub_02035FE4             ; 0203FD54 a2d8ffeb
	mov      r1, #0                   ; 0203FD58 0010a0e3
	mov      r0, r4                   ; 0203FD5C 0400a0e1
	str      r1, [r4, #4]             ; 0203FD60 041084e5
	bl       Sub_02035FE4             ; 0203FD64 9ed8ffeb
	pop      {r4, r5, r6, pc}         ; 0203FD68 7080bde8


Sub_0203FD6C::
; Contains a loop
; arm at 0x0203FD6C, 0x50 bytes
; calls: Sub_0203FCF8
; called from 11 known site(s)
	.arm
	push     {r3, lr}                 ; 0203FD6C 08402de9
	ldr      r3, [r0]                 ; 0203FD70 003090e5
	mov      ip, #0                   ; 0203FD74 00c0a0e3
	ldr      r2, [r3, #0x5c4]         ; 0203FD78 c42593e5
	cmp      r2, #0                   ; 0203FD7C 000052e3
	popeq    {r3, pc}                 ; 0203FD80 0880bd08
.loc_0203FD84:
	cmp      r2, r1                   ; 0203FD84 010052e1
	bne      .loc_0203FDA8            ; 0203FD88 0600001a
	cmp      ip, #0                   ; 0203FD8C 00005ce3
	ldreq    r2, [r2, #0x20]          ; 0203FD90 20209205
	streq    r2, [r3, #0x5c4]         ; 0203FD94 c4258305
	ldrne    r2, [r1, #0x20]          ; 0203FD98 20209115
	strne    r2, [ip, #0x20]          ; 0203FD9C 20208c15
	bl       Sub_0203FCF8             ; 0203FDA0 d4ffffeb
	pop      {r3, pc}                 ; 0203FDA4 0880bde8
.loc_0203FDA8:
	mov      ip, r2                   ; 0203FDA8 02c0a0e1
	ldr      r2, [r2, #0x20]          ; 0203FDAC 202092e5
	cmp      r2, #0                   ; 0203FDB0 000052e3
	bne      .loc_0203FD84            ; 0203FDB4 f2ffff1a
	pop      {r3, pc}                 ; 0203FDB8 0880bde8


Memcpy_0203FDBC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0203FDBC, 0x4C bytes, class: memcpy
; called from 2 known site(s)
	.arm
	ldr      r0, [r0]                 ; 0203FDBC 000090e5
	ldr      r3, [r0, #0x5c4]         ; 0203FDC0 c43590e5
	cmp      r3, #0                   ; 0203FDC4 000053e3
	beq      .loc_0203FDF4            ; 0203FDC8 0900000a
.loc_0203FDCC:
	ldr      r0, [r3, #0x18]          ; 0203FDCC 180093e5
	cmp      r0, r2                   ; 0203FDD0 020050e1
	bne      .loc_0203FDE8            ; 0203FDD4 0300001a
	cmp      r1, #0                   ; 0203FDD8 000051e3
	strne    r3, [r1]                 ; 0203FDDC 00308115
	mov      r0, #1                   ; 0203FDE0 0100a0e3
	bx       lr                       ; 0203FDE4 1eff2fe1
.loc_0203FDE8:
	ldr      r3, [r3, #0x20]          ; 0203FDE8 203093e5
	cmp      r3, #0                   ; 0203FDEC 000053e3
	bne      .loc_0203FDCC            ; 0203FDF0 f5ffff1a
.loc_0203FDF4:
	cmp      r1, #0                   ; 0203FDF4 000051e3
	movne    r0, #0                   ; 0203FDF8 0000a013
	strne    r0, [r1]                 ; 0203FDFC 00008115
	mov      r0, #0                   ; 0203FE00 0000a0e3
	bx       lr                       ; 0203FE04 1eff2fe1


GamespySub_0203FE08::
; Small leaf loop that only reads memory (strlen/compare/scan-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0203FE08, 0x3C bytes, class: strlen
; called from 1 known site(s)
	.arm
	ldr      r0, [r0]                 ; 0203FE08 000090e5
	ldr      r1, [r0, #0x5c4]         ; 0203FE0C c41590e5
	cmp      r1, #0                   ; 0203FE10 000051e3
	beq      .loc_0203FE3C            ; 0203FE14 0800000a
.loc_0203FE18:
	ldr      r0, [r1, #8]             ; 0203FE18 080091e5
	cmp      r0, #0                   ; 0203FE1C 000050e3
	ldrne    r0, [r1]                 ; 0203FE20 00009115
	cmpne    r0, #3                   ; 0203FE24 03005013
	movne    r0, #1                   ; 0203FE28 0100a013
	bxne     lr                       ; 0203FE2C 1eff2f11
	ldr      r1, [r1, #0x20]          ; 0203FE30 201091e5
	cmp      r1, #0                   ; 0203FE34 000051e3
	bne      .loc_0203FE18            ; 0203FE38 f6ffff1a
.loc_0203FE3C:
	mov      r0, #0                   ; 0203FE3C 0000a0e3
	bx       lr                       ; 0203FE40 1eff2fe1

