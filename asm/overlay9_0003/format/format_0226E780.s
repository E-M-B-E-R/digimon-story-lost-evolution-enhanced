; format/format_0226E780.s  0x0226E780-0x0227017C  (format)
; Text formatting (printf-style) helpers. Categories are heuristic.

	.text


NetStepWf::
; References strings: "wfStep=%d"
; Uses multiply instructions
; arm at 0x0226E780, 0xCC bytes, class: format
; calls: NetSub_0226E84C, NetSub_0226EA74, NetSub_0226EBAC, NetSub_0226F24C, NetSub_0226F3A0, NetSub_0226F608, NetSub_0226F634, NetFormatFriendCode ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226E780 38402de9
	mov      r5, r0                   ; 0226E784 0050a0e1
	ldr      r3, [r5, #0x1c]          ; 0226E788 1c3095e5
	; string "wfStep=%d"
	ldr      r2, [pc, #0xb0]          ; 0226E78C b0209fe5
	mov      r0, #0                   ; 0226E790 0000a0e3
	mov      r1, #0x14                ; 0226E794 1410a0e3
	bl       Thunk_0207B40C           ; 0226E798 1b33f8eb
	ldr      r1, [r5, #0x1c]          ; 0226E79C 1c1095e5
	ldr      r2, [pc, #0xa0]          ; 0226E7A0 a0209fe5
	lsr      r0, r1, #0x1f            ; 0226E7A4 a10fa0e1
	smull    r1, r4, r2, r1           ; 0226E7A8 9211c4e0
	adds     r4, r0, r4, asr #13      ; 0226E7AC c44690e0
	bne      .loc_0226E7BC            ; 0226E7B0 0100001a
	mov      r0, r5                   ; 0226E7B4 0500a0e1
	bl       NetSub_0226E84C          ; 0226E7B8 230000eb
.loc_0226E7BC:
	cmp      r4, #1                   ; 0226E7BC 010054e3
	bne      .loc_0226E7CC            ; 0226E7C0 0100001a
	mov      r0, r5                   ; 0226E7C4 0500a0e1
	bl       NetSub_0226EA74          ; 0226E7C8 a90000eb
.loc_0226E7CC:
	cmp      r4, #2                   ; 0226E7CC 020054e3
	bne      .loc_0226E7DC            ; 0226E7D0 0100001a
	mov      r0, r5                   ; 0226E7D4 0500a0e1
	bl       NetSub_0226EBAC          ; 0226E7D8 f30000eb
.loc_0226E7DC:
	cmp      r4, #3                   ; 0226E7DC 030054e3
	bne      .loc_0226E7EC            ; 0226E7E0 0100001a
	mov      r0, r5                   ; 0226E7E4 0500a0e1
	bl       NetSub_0226F24C          ; 0226E7E8 970200eb
.loc_0226E7EC:
	cmp      r4, #4                   ; 0226E7EC 040054e3
	bne      .loc_0226E7FC            ; 0226E7F0 0100001a
	mov      r0, r5                   ; 0226E7F4 0500a0e1
	bl       NetSub_0226F3A0          ; 0226E7F8 e80200eb
.loc_0226E7FC:
	cmp      r4, #6                   ; 0226E7FC 060054e3
	bne      .loc_0226E80C            ; 0226E800 0100001a
	mov      r0, r5                   ; 0226E804 0500a0e1
	bl       NetSub_0226F608          ; 0226E808 7e0300eb
.loc_0226E80C:
	cmp      r4, #7                   ; 0226E80C 070054e3
	bne      .loc_0226E81C            ; 0226E810 0100001a
	mov      r0, r5                   ; 0226E814 0500a0e1
	bl       NetSub_0226F634          ; 0226E818 850300eb
.loc_0226E81C:
	cmp      r4, #8                   ; 0226E81C 080054e3
	bne      .loc_0226E82C            ; 0226E820 0100001a
	mov      r0, r5                   ; 0226E824 0500a0e1
	bl       NetFormatFriendCode      ; 0226E828 eb0300eb
.loc_0226E82C:
	cmp      r4, #9                   ; 0226E82C 090054e3
	bne      .loc_0226E83C            ; 0226E830 0100001a
	mov      r0, r5                   ; 0226E834 0500a0e1
	bl       NetSub_0226FBFC          ; 0226E838 ef0400eb
.loc_0226E83C:
	mov      r0, #1                   ; 0226E83C 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0226E840 3880bde8
	; ptr to string "wfStep=%d"
	.word    0x02275940          ; 0226E844
	.word    0x14F8B589          ; 0226E848


NetSub_0226E84C::
; General logic (not yet identified)
; arm at 0x0226E84C, 0x228 bytes
; calls: Sub_0226AFE8, Sub_0226AEE8, Sub_02266B3C, Sub_02269FF0, Sub_0226A11C, Sub_02266FA8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0226E84C f8412de9
	sub      sp, sp, #0x14            ; 0226E850 14d04de2
	; ptr 0x022749C4
	ldr      r1, [pc, #0x1fc]         ; 0226E854 fc119fe5
	mov      r5, r0                   ; 0226E858 0050a0e1
	add      r3, sp, #8               ; 0226E85C 08308de2
	ldm      r1, {r0, r1, r2}         ; 0226E860 070091e8
	stm      r3, {r0, r1, r2}         ; 0226E864 070083e8
	ldr      r0, [r5, #0x1c]          ; 0226E868 1c0095e5
	mov      r4, #0                   ; 0226E86C 0040a0e3
	cmp      r0, #0                   ; 0226E870 000050e3
	beq      .loc_0226E884            ; 0226E874 0200000a
	cmp      r0, #0x64                ; 0226E878 640050e3
	beq      .loc_0226E9F8            ; 0226E87C 5d00000a
	b        .loc_0226EA4C            ; 0226E880 710000ea
.loc_0226E884:
	mov      r0, r3                   ; 0226E884 0300a0e1
	mov      r1, r3                   ; 0226E888 0310a0e1
	bl       Sub_021061D0             ; 0226E88C 4f5efaeb
	ldr      r1, [r5, #0x38]          ; 0226E890 381095e5
	str      r0, [r5, #0x20]          ; 0226E894 200085e5
	cmp      r1, #5                   ; 0226E898 050051e3
	bne      .loc_0226E8C0            ; 0226E89C 0700001a
	mov      r0, #1                   ; 0226E8A0 0100a0e3
	; ptr 0x02274994
	ldr      r1, [pc, #0x1b0]         ; 0226E8A4 b0119fe5
	mov      r3, r0                   ; 0226E8A8 0030a0e1
	str      r4, [sp]                 ; 0226E8AC 00408de5
	mov      r2, #3                   ; 0226E8B0 0320a0e3
	bl       Sub_020DFEAC             ; 0226E8B4 7cc5f9eb
	str      r0, [r5, #0x54]          ; 0226E8B8 540085e5
	b        .loc_0226E948            ; 0226E8BC 210000ea
.loc_0226E8C0:
	mov      r7, #1                   ; 0226E8C0 0170a0e3
	mov      r6, #3                   ; 0226E8C4 0360a0e3
	; ptr 0x02274964
	ldr      r1, [pc, #0x190]         ; 0226E8C8 90119fe5
	mov      r0, r7                   ; 0226E8CC 0700a0e1
	mov      r2, r6                   ; 0226E8D0 0620a0e1
	mov      r3, r7                   ; 0226E8D4 0730a0e1
	str      r4, [sp]                 ; 0226E8D8 00408de5
	bl       Sub_020DFEAC             ; 0226E8DC 72c5f9eb
	str      r0, [r5, #0x54]          ; 0226E8E0 540085e5
	sub      r6, r6, #4               ; 0226E8E4 046046e2
	ldr      r0, [r5, #0x34]          ; 0226E8E8 340095e5
	mov      r1, r6                   ; 0226E8EC 0610a0e1
	bl       Sub_0226AFE8             ; 0226E8F0 bcf1ffeb
	movs     r2, r0                   ; 0226E8F4 0020b0e1
	ldr      r0, [r5, #0x54]          ; 0226E8F8 540095e5
	mov      r1, r7                   ; 0226E8FC 0710a0e1
	bpl      .loc_0226E910            ; 0226E900 0200005a
	mov      r2, r4                   ; 0226E904 0420a0e1
	bl       Sub_020E01E0             ; 0226E908 34c6f9eb
	b        .loc_0226E918            ; 0226E90C 010000ea
.loc_0226E910:
	mov      r3, r6                   ; 0226E910 0630a0e1
	bl       Sub_020E0288             ; 0226E914 5bc6f9eb
.loc_0226E918:
	ldr      r0, [r5, #0x34]          ; 0226E918 340095e5
	ldr      r1, [r5, #0x38]          ; 0226E91C 381095e5
	bl       Sub_0226AFE8             ; 0226E920 b0f1ffeb
	movs     r2, r0                   ; 0226E924 0020b0e1
	mov      r1, #2                   ; 0226E928 0210a0e3
	ldr      r0, [r5, #0x54]          ; 0226E92C 540095e5
	bpl      .loc_0226E940            ; 0226E930 0200005a
	mov      r2, #0                   ; 0226E934 0020a0e3
	bl       Sub_020E01E0             ; 0226E938 28c6f9eb
	b        .loc_0226E948            ; 0226E93C 010000ea
.loc_0226E940:
	sub      r3, r1, #3               ; 0226E940 033041e2
	bl       Sub_020E0288             ; 0226E944 4fc6f9eb
.loc_0226E948:
	mov      r7, #1                   ; 0226E948 0170a0e3
	; ptr 0x02274954
	ldr      r1, [pc, #0x110]         ; 0226E94C 10119fe5
	mov      r0, r4                   ; 0226E950 0400a0e1
	mov      r2, r7                   ; 0226E954 0720a0e1
	mov      r3, r7                   ; 0226E958 0730a0e1
	str      r4, [sp]                 ; 0226E95C 00408de5
	bl       Sub_020DFEAC             ; 0226E960 51c5f9eb
	ldr      r1, [r5, #0x28]          ; 0226E964 281095e5
	str      r0, [r5, #0x50]          ; 0226E968 500085e5
	cmp      r1, #1                   ; 0226E96C 010051e3
	bne      .loc_0226E9BC            ; 0226E970 1100001a
	ldr      r8, [r5, #0x38]          ; 0226E974 388095e5
	mov      r0, r8                   ; 0226E978 0800a0e1
	bl       Sub_0226AEE8             ; 0226E97C 59f1ffeb
	mov      r6, #2                   ; 0226E980 0260a0e3
	mov      r1, r0                   ; 0226E984 0010a0e1
	mov      r0, r6                   ; 0226E988 0600a0e1
	mov      r2, r8                   ; 0226E98C 0820a0e1
	bl       Sub_02266B3C             ; 0226E990 69e0ffeb
	sub      r1, r6, #3               ; 0226E994 031046e2
	str      r4, [sp]                 ; 0226E998 00408de5
	mov      r0, r7                   ; 0226E99C 0700a0e1
	mov      r2, r1                   ; 0226E9A0 0120a0e1
	mov      r3, r4                   ; 0226E9A4 0430a0e1
	str      r4, [sp, #4]             ; 0226E9A8 04408de5
	bl       Sub_02269FF0             ; 0226E9AC 8fedffeb
	mov      r0, r4                   ; 0226E9B0 0400a0e1
	bl       Sub_0226A11C             ; 0226E9B4 d8edffeb
	b        .loc_0226E9D8            ; 0226E9B8 060000ea
.loc_0226E9BC:
	sub      r1, r7, #2               ; 0226E9BC 021047e2
	str      r4, [sp]                 ; 0226E9C0 00408de5
	mov      r0, r7                   ; 0226E9C4 0700a0e1
	mov      r2, r1                   ; 0226E9C8 0120a0e1
	mov      r3, r4                   ; 0226E9CC 0430a0e1
	str      r4, [sp, #4]             ; 0226E9D0 04408de5
	bl       Sub_02269FF0             ; 0226E9D4 85edffeb
.loc_0226E9D8:
	mov      r1, #0                   ; 0226E9D8 0010a0e3
	mov      r2, r1                   ; 0226E9DC 0120a0e1
	sub      r3, r1, #1               ; 0226E9E0 013041e2
	mov      r0, #3                   ; 0226E9E4 0300a0e3
	bl       ScreenEffectStart        ; 0226E9E8 7f2bf8eb
	mov      r0, #0x64                ; 0226E9EC 6400a0e3
	str      r0, [r5, #0x1c]          ; 0226E9F0 1c0085e5
	b        .loc_0226EA4C            ; 0226E9F4 140000ea
.loc_0226E9F8:
	mov      r0, #3                   ; 0226E9F8 0300a0e3
	bl       ScreenEffectIsIdle       ; 0226E9FC c72bf8eb
	cmp      r0, #0                   ; 0226EA00 000050e3
	beq      .loc_0226EA4C            ; 0226EA04 1000000a
	ldr      r0, [r5, #0x28]          ; 0226EA08 280095e5
	cmp      r0, #1                   ; 0226EA0C 010050e3
	ldreq    r0, [pc, #0x50]          ; 0226EA10 50009f05
	streq    r0, [r5, #0x1c]          ; 0226EA14 1c008505
	beq      .loc_0226EA4C            ; 0226EA18 0b00000a
	mov      r0, #0x69                ; 0226EA1C 6900a0e3
	bl       EventFlagTest            ; 0226EA20 adf9f8eb
	cmp      r0, #0                   ; 0226EA24 000050e3
	ldrne    r0, [pc, #0x3c]          ; 0226EA28 3c009f15
	strne    r0, [r5, #0x1c]          ; 0226EA2C 1c008515
	bne      .loc_0226EA4C            ; 0226EA30 0500001a
	bl       Sub_02266FA8             ; 0226EA34 5be1ffeb
	cmp      r0, #0                   ; 0226EA38 000050e3
	ldrne    r0, [pc, #0x2c]          ; 0226EA3C 2c009f15
	strne    r0, [r5, #0x1c]          ; 0226EA40 1c008515
	ldreq    r0, [pc, #0x20]          ; 0226EA44 20009f05
	streq    r0, [r5, #0x1c]          ; 0226EA48 1c008505
.loc_0226EA4C:
	mov      r0, #1                   ; 0226EA4C 0100a0e3
	add      sp, sp, #0x14            ; 0226EA50 14d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0226EA54 f881bde8
	.word    0x022749C4          ; 0226EA58
	.word    0x02274994          ; 0226EA5C
	.word    0x02274964          ; 0226EA60
	.word    0x02274954          ; 0226EA64
	.word    0x000186A0          ; 0226EA68
	.word    0x000C38E8          ; 0226EA6C
	.word    0x000AAE60          ; 0226EA70


NetSub_0226EA74::
; Contains a loop
; arm at 0x0226EA74, 0x138 bytes
; calls: NetSub_02266AF4, Sub_0226AE7C, NetSub_0226E55C, NetSub_02266C1C, NetSub_0226AF08, NetSub_02266CA8, NetSub_02266CE8, NetSub_02266C5C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226EA74 38402de9
	sub      sp, sp, #0x58            ; 0226EA78 58d04de2
	mov      r4, r0                   ; 0226EA7C 0040a0e1
	ldr      r1, [r4, #0x1c]          ; 0226EA80 1c1094e5
	ldr      r5, [pc, #0x114]         ; 0226EA84 14519fe5
	cmp      r1, r5                   ; 0226EA88 050051e1
	bgt      .loc_0226EAB8            ; 0226EA8C 090000ca
	bge      .loc_0226EB10            ; 0226EA90 1e0000aa
	sub      r0, r5, #0x7d0           ; 0226EA94 7d0e45e2
	cmp      r1, r0                   ; 0226EA98 000051e1
	bgt      .loc_0226EAA8            ; 0226EA9C 010000ca
	beq      .loc_0226EAE8            ; 0226EAA0 1000000a
	b        .loc_0226EB94            ; 0226EAA4 3a0000ea
.loc_0226EAA8:
	sub      r0, r5, #0x3e8           ; 0226EAA8 fa0f45e2
	cmp      r1, r0                   ; 0226EAAC 000051e1
	beq      .loc_0226EB08            ; 0226EAB0 1400000a
	b        .loc_0226EB94            ; 0226EAB4 360000ea
.loc_0226EAB8:
	add      r0, r5, #0x3e8           ; 0226EAB8 fa0f85e2
	cmp      r1, r0                   ; 0226EABC 000051e1
	bgt      .loc_0226EAD8            ; 0226EAC0 040000ca
	bge      .loc_0226EB44            ; 0226EAC4 1e0000aa
	add      r0, r5, #0x64            ; 0226EAC8 640085e2
	cmp      r1, r0                   ; 0226EACC 000051e1
	beq      .loc_0226EB30            ; 0226EAD0 1600000a
	b        .loc_0226EB94            ; 0226EAD4 2e0000ea
.loc_0226EAD8:
	ldr      r0, [pc, #0xc4]          ; 0226EAD8 c4009fe5
	cmp      r1, r0                   ; 0226EADC 000051e1
	beq      .loc_0226EB84            ; 0226EAE0 2700000a
	b        .loc_0226EB94            ; 0226EAE4 2a0000ea
.loc_0226EAE8:
	bl       NetSub_02266AF4          ; 0226EAE8 01e0ffeb
	cmp      r0, #4                   ; 0226EAEC 040050e3
	subeq    r0, r5, #0x3e8           ; 0226EAF0 fa0f4502
	streq    r0, [r4, #0x1c]          ; 0226EAF4 1c008405
	beq      .loc_0226EB94            ; 0226EAF8 2500000a
	cmp      r0, #3                   ; 0226EAFC 030050e3
	streq    r5, [r4, #0x1c]          ; 0226EB00 1c508405
	b        .loc_0226EB38            ; 0226EB04 0b0000ea
.loc_0226EB08:
	bl       CacheMpu_020076A4        ; 0226EB08 e562f6eb
	b        .loc_0226EB94            ; 0226EB0C 200000ea
.loc_0226EB10:
	mov      r0, #0x69                ; 0226EB10 6900a0e3
	bl       Sub_0226AE7C             ; 0226EB14 d8f0ffeb
	mov      r1, r0                   ; 0226EB18 0010a0e1
	mov      r0, #0                   ; 0226EB1C 0000a0e3
	bl       NetSub_0226E55C          ; 0226EB20 8dfeffeb
	add      r0, r5, #0x64            ; 0226EB24 640085e2
.loc_0226EB28:
	str      r0, [r4, #0x1c]          ; 0226EB28 1c0084e5
	b        .loc_0226EB94            ; 0226EB2C 180000ea
.loc_0226EB30:
	bl       Sub_02111304             ; 0226EB30 f389faeb
	cmp      r0, #0                   ; 0226EB34 000050e3
.loc_0226EB38:
	addne    r0, r5, #0x3e8           ; 0226EB38 fa0f8512
	strne    r0, [r4, #0x1c]          ; 0226EB3C 1c008415
	b        .loc_0226EB94            ; 0226EB40 130000ea
.loc_0226EB44:
	mov      r0, #1                   ; 0226EB44 0100a0e3
	mov      r1, #0                   ; 0226EB48 0010a0e3
	bl       NetSub_02266C1C          ; 0226EB4C 32e0ffeb
	add      r5, sp, #0               ; 0226EB50 00508de2
	mov      r0, r5                   ; 0226EB54 0500a0e1
	bl       NetSub_0226AF08          ; 0226EB58 eaf0ffeb
	mov      r0, r5                   ; 0226EB5C 0500a0e1
	bl       NetSub_02266CA8          ; 0226EB60 50e0ffeb
	ldr      r1, [r4, #0x2c]          ; 0226EB64 2c1094e5
	mov      r0, r5                   ; 0226EB68 0500a0e1
	mov      r2, #0x58                ; 0226EB6C 5820a0e3
	bl       MiCpuCopy8               ; 0226EB70 6265f6eb
	bl       GetPlayerNamePtr         ; 0226EB74 c7fbf8eb
	bl       NetSub_02266CE8          ; 0226EB78 5ae0ffeb
	ldr      r0, [pc, #0x20]          ; 0226EB7C 20009fe5
	b        .loc_0226EB28            ; 0226EB80 e8ffffea
.loc_0226EB84:
	bl       NetSub_02266C5C          ; 0226EB84 34e0ffeb
	cmp      r0, #1                   ; 0226EB88 010050e3
	ldreq    r0, [pc, #0x14]          ; 0226EB8C 14009f05
	streq    r0, [r4, #0x1c]          ; 0226EB90 1c008405
.loc_0226EB94:
	mov      r0, #1                   ; 0226EB94 0100a0e3
	add      sp, sp, #0x58            ; 0226EB98 58d08de2
	pop      {r3, r4, r5, pc}         ; 0226EB9C 3880bde8
	.word    0x00018E70          ; 0226EBA0
	.word    0x000192BC          ; 0226EBA4
	.word    0x00030D40          ; 0226EBA8


NetSub_0226EBAC::
; Contains a loop
; arm at 0x0226EBAC, 0x6A0 bytes
; calls: Thunk_022661D8, NetSub_022661F8, NetSub_02266228, NetSub_0226E6D0, Sub_0226AE7C, NetSub_0226E4E0, Sub_0226A11C, NetSub_02266C5C ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 0226EBAC f8412de9
	sub      sp, sp, #0x64            ; 0226EBB0 64d04de2
	mov      r4, r0                   ; 0226EBB4 0040a0e1
	ldr      r0, [r4, #0x1c]          ; 0226EBB8 1c0094e5
	ldr      r5, [pc, #0x64c]         ; 0226EBBC 4c569fe5
	add      r6, sp, #0x18            ; 0226EBC0 18608de2
	cmp      r0, r5                   ; 0226EBC4 050050e1
	mov      r7, #0                   ; 0226EBC8 0070a0e3
	bgt      .loc_0226ECA4            ; 0226EBCC 340000ca
	cmp      r0, r5                   ; 0226EBD0 050050e1
	bge      .loc_0226EF78            ; 0226EBD4 e70000aa
	ldr      r8, [pc, #0x634]         ; 0226EBD8 34869fe5
	cmp      r0, r8                   ; 0226EBDC 080050e1
	bgt      .loc_0226EC40            ; 0226EBE0 160000ca
	bge      .loc_0226EE80            ; 0226EBE4 a50000aa
	ldr      r5, [pc, #0x628]         ; 0226EBE8 28569fe5
	cmp      r0, r5                   ; 0226EBEC 050050e1
	bgt      .loc_0226EC1C            ; 0226EBF0 090000ca
	bge      .loc_0226EDFC            ; 0226EBF4 800000aa
	ldr      r7, [pc, #0x61c]         ; 0226EBF8 1c769fe5
	cmp      r0, r7                   ; 0226EBFC 070050e1
	bgt      .loc_0226EC0C            ; 0226EC00 010000ca
	beq      .loc_0226ED70            ; 0226EC04 5900000a
	b        .loc_0226F204            ; 0226EC08 7d0100ea
.loc_0226EC0C:
	add      r1, r7, #0x3e8           ; 0226EC0C fa1f87e2
	cmp      r0, r1                   ; 0226EC10 010050e1
	beq      .loc_0226EDA8            ; 0226EC14 6300000a
	b        .loc_0226F204            ; 0226EC18 790100ea
.loc_0226EC1C:
	add      r1, r5, #0x384           ; 0226EC1C e11f85e2
	cmp      r0, r1                   ; 0226EC20 010050e1
	bgt      .loc_0226EC30            ; 0226EC24 010000ca
	beq      .loc_0226EE20            ; 0226EC28 7c00000a
	b        .loc_0226F204            ; 0226EC2C 740100ea
.loc_0226EC30:
	add      r1, r5, #0x3e8           ; 0226EC30 fa1f85e2
	cmp      r0, r1                   ; 0226EC34 010050e1
	beq      .loc_0226EE44            ; 0226EC38 8100000a
	b        .loc_0226F204            ; 0226EC3C 700100ea
.loc_0226EC40:
	sub      r1, r5, #0x7d0           ; 0226EC40 7d1e45e2
	cmp      r0, r1                   ; 0226EC44 010050e1
	bgt      .loc_0226EC74            ; 0226EC48 090000ca
	bge      .loc_0226EF00            ; 0226EC4C ab0000aa
	add      r1, r8, #0x64            ; 0226EC50 641088e2
	cmp      r0, r1                   ; 0226EC54 010050e1
	bgt      .loc_0226EC64            ; 0226EC58 010000ca
	beq      .loc_0226EE9C            ; 0226EC5C 8e00000a
	b        .loc_0226F204            ; 0226EC60 670100ea
.loc_0226EC64:
	add      r1, r8, #0x3e8           ; 0226EC64 fa1f88e2
	cmp      r0, r1                   ; 0226EC68 010050e1
	beq      .loc_0226EEAC            ; 0226EC6C 8e00000a
	b        .loc_0226F204            ; 0226EC70 630100ea
.loc_0226EC74:
	sub      r1, r5, #0x3e8           ; 0226EC74 fa1f45e2
	cmp      r0, r1                   ; 0226EC78 010050e1
	bgt      .loc_0226EC94            ; 0226EC7C 040000ca
	bge      .loc_0226EF48            ; 0226EC80 b00000aa
	add      r1, r8, #0x7d0           ; 0226EC84 7d1e88e2
	cmp      r0, r1                   ; 0226EC88 010050e1
	beq      .loc_0226EF2C            ; 0226EC8C a600000a
	b        .loc_0226F204            ; 0226EC90 5b0100ea
.loc_0226EC94:
	sub      r1, r5, #0x64            ; 0226EC94 641045e2
	cmp      r0, r1                   ; 0226EC98 010050e1
	beq      .loc_0226EF58            ; 0226EC9C ad00000a
	b        .loc_0226F204            ; 0226ECA0 570100ea
.loc_0226ECA4:
	ldr      r5, [pc, #0x574]         ; 0226ECA4 74559fe5
	cmp      r0, r5                   ; 0226ECA8 050050e1
	bgt      .loc_0226ED0C            ; 0226ECAC 160000ca
	bge      .loc_0226F08C            ; 0226ECB0 f50000aa
	ldr      r6, [pc, #0x568]         ; 0226ECB4 68659fe5
	cmp      r0, r6                   ; 0226ECB8 060050e1
	bgt      .loc_0226ECE8            ; 0226ECBC 090000ca
	bge      .loc_0226F010            ; 0226ECC0 d20000aa
	sub      r1, r6, #0x3e8           ; 0226ECC4 fa1f46e2
	cmp      r0, r1                   ; 0226ECC8 010050e1
	bgt      .loc_0226ECD8            ; 0226ECCC 010000ca
	beq      .loc_0226EFBC            ; 0226ECD0 b900000a
	b        .loc_0226F204            ; 0226ECD4 4a0100ea
.loc_0226ECD8:
	sub      r1, r6, #0x384           ; 0226ECD8 e11f46e2
	cmp      r0, r1                   ; 0226ECDC 010050e1
	beq      .loc_0226EFE0            ; 0226ECE0 be00000a
	b        .loc_0226F204            ; 0226ECE4 460100ea
.loc_0226ECE8:
	add      r1, r6, #0x64            ; 0226ECE8 641086e2
	cmp      r0, r1                   ; 0226ECEC 010050e1
	bgt      .loc_0226ECFC            ; 0226ECF0 010000ca
	beq      .loc_0226F048            ; 0226ECF4 d300000a
	b        .loc_0226F204            ; 0226ECF8 410100ea
.loc_0226ECFC:
	add      r1, r6, #0x3e8           ; 0226ECFC fa1f86e2
	cmp      r0, r1                   ; 0226ED00 010050e1
	beq      .loc_0226F074            ; 0226ED04 da00000a
	b        .loc_0226F204            ; 0226ED08 3d0100ea
.loc_0226ED0C:
	ldr      r5, [pc, #0x514]         ; 0226ED0C 14559fe5
	cmp      r0, r5                   ; 0226ED10 050050e1
	bgt      .loc_0226ED40            ; 0226ED14 090000ca
	bge      .loc_0226F144            ; 0226ED18 090100aa
	sub      r1, r5, #0x3e8           ; 0226ED1C fa1f45e2
	cmp      r0, r1                   ; 0226ED20 010050e1
	bgt      .loc_0226ED30            ; 0226ED24 010000ca
	beq      .loc_0226F0B8            ; 0226ED28 e200000a
	b        .loc_0226F204            ; 0226ED2C 340100ea
.loc_0226ED30:
	sub      r1, r5, #0x384           ; 0226ED30 e11f45e2
	cmp      r0, r1                   ; 0226ED34 010050e1
	beq      .loc_0226F10C            ; 0226ED38 f300000a
	b        .loc_0226F204            ; 0226ED3C 300100ea
.loc_0226ED40:
	add      r1, r5, #0x3e8           ; 0226ED40 fa1f85e2
	cmp      r0, r1                   ; 0226ED44 010050e1
	bgt      .loc_0226ED60            ; 0226ED48 040000ca
	bge      .loc_0226F1E8            ; 0226ED4C 250100aa
	add      r1, r5, #0x64            ; 0226ED50 641085e2
	cmp      r0, r1                   ; 0226ED54 010050e1
	beq      .loc_0226F1B0            ; 0226ED58 1401000a
	b        .loc_0226F204            ; 0226ED5C 280100ea
.loc_0226ED60:
	add      r1, r5, #0x7d0           ; 0226ED60 7d1e85e2
	cmp      r0, r1                   ; 0226ED64 010050e1
	beq      .loc_0226F1EC            ; 0226ED68 1f01000a
	b        .loc_0226F204            ; 0226ED6C 240100ea
.loc_0226ED70:
	ldr      r0, [r4, #0x5c]          ; 0226ED70 5c0094e5
	bl       Thunk_022661D8           ; 0226ED74 17ddffeb
	ldr      r0, [r4, #0x5c]          ; 0226ED78 5c0094e5
	bl       NetSub_022661F8          ; 0226ED7C 1dddffeb
	cmp      r0, #1                   ; 0226ED80 010050e3
	ldreq    r0, [pc, #0x4a0]         ; 0226ED84 a0049f05
	streq    r0, [r4, #0x1c]          ; 0226ED88 1c008405
	beq      .loc_0226F204            ; 0226ED8C 1c01000a
	ldr      r0, [r4, #0x5c]          ; 0226ED90 5c0094e5
	bl       NetSub_02266228          ; 0226ED94 23ddffeb
	cmp      r0, #0                   ; 0226ED98 000050e3
	streq    r8, [r4, #0x1c]          ; 0226ED9C 1c808405
	addne    r0, r7, #0x3e8           ; 0226EDA0 fa0f8712
	b        .loc_0226F200            ; 0226EDA4 150100ea
.loc_0226EDA8:
	mov      r2, #0                   ; 0226EDA8 0020a0e3
	mov      r0, r6                   ; 0226EDAC 0600a0e1
	sub      r1, r2, #1               ; 0226EDB0 011042e2
	add      r3, r4, #0x44            ; 0226EDB4 443084e2
	str      r2, [sp]                 ; 0226EDB8 00208de5
	bl       NetSub_0226E6D0          ; 0226EDBC 43feffeb
	mov      r0, #0x6a                ; 0226EDC0 6a00a0e3
.loc_0226EDC4:
	bl       Sub_0226AE7C             ; 0226EDC4 2cf0ffeb
	mov      r7, r0                   ; 0226EDC8 0070a0e1
	mov      r0, #0x75                ; 0226EDCC 7500a0e3
	bl       Sub_0226AE7C             ; 0226EDD0 29f0ffeb
	str      r0, [sp, #4]             ; 0226EDD4 04008de5
	mov      r0, #0x76                ; 0226EDD8 7600a0e3
	bl       Sub_0226AE7C             ; 0226EDDC 26f0ffeb
	str      r0, [sp, #8]             ; 0226EDE0 08008de5
	mov      r1, r7                   ; 0226EDE4 0710a0e1
	mov      r0, r6                   ; 0226EDE8 0600a0e1
	add      r2, sp, #4               ; 0226EDEC 04208de2
	bl       MsgWindowOpen            ; 0226EDF0 32a8f8eb
.loc_0226EDF4:
	str      r5, [r4, #0x1c]          ; 0226EDF4 1c5084e5
	b        .loc_0226F204            ; 0226EDF8 010100ea
.loc_0226EDFC:
	bl       MsgWindowIsClosed        ; 0226EDFC 59aff8eb
	cmp      r0, #0                   ; 0226EE00 000050e3
	beq      .loc_0226F204            ; 0226EE04 fe00000a
	ldr      r0, [r4, #0x44]          ; 0226EE08 440094e5
	cmp      r0, #0                   ; 0226EE0C 000050e3
	addne    r0, r8, #0x1f40          ; 0226EE10 7d0d8812
	strne    r0, [r4, #0x1c]          ; 0226EE14 1c008415
	bne      .loc_0226F204            ; 0226EE18 f900001a
	b        .loc_0226EF98            ; 0226EE1C 5d0000ea
.loc_0226EE20:
	mov      r0, #0x70                ; 0226EE20 7000a0e3
	bl       Sub_0226AE7C             ; 0226EE24 14f0ffeb
	mov      r1, r0                   ; 0226EE28 0010a0e1
	mov      r0, r7                   ; 0226EE2C 0700a0e1
	bl       NetSub_0226E4E0          ; 0226EE30 aafdffeb
	mov      r0, #1                   ; 0226EE34 0100a0e3
	bl       Sub_0226A11C             ; 0226EE38 b7ecffeb
	add      r0, r5, #0x3e8           ; 0226EE3C fa0f85e2
	b        .loc_0226F070            ; 0226EE40 8a0000ea
.loc_0226EE44:
	bl       SaveSub_02111320         ; 0226EE44 3589faeb
	cmp      r0, #0                   ; 0226EE48 000050e3
	bne      .loc_0226F204            ; 0226EE4C ec00001a
	bl       NetSub_02266C5C          ; 0226EE50 81dfffeb
	cmp      r0, #0xe                 ; 0226EE54 0e0050e3
	bne      .loc_0226EE68            ; 0226EE58 0200001a
	bl       Sub_0211129C             ; 0226EE5C 0e89faeb
	ldr      r0, [pc, #0x3c8]         ; 0226EE60 c8039fe5
	b        .loc_0226F070            ; 0226EE64 810000ea
.loc_0226EE68:
	bl       NetSub_02266C5C          ; 0226EE68 7bdfffeb
	cmp      r0, #5                   ; 0226EE6C 050050e3
	bne      .loc_0226F204            ; 0226EE70 e300001a
	bl       Sub_0211129C             ; 0226EE74 0889faeb
	ldr      r0, [pc, #0x3b4]         ; 0226EE78 b4039fe5
	b        .loc_0226F070            ; 0226EE7C 7b0000ea
.loc_0226EE80:
	mov      r0, #0x6d                ; 0226EE80 6d00a0e3
	bl       Sub_0226AE7C             ; 0226EE84 fcefffeb
	mov      r1, r0                   ; 0226EE88 0010a0e1
	mov      r0, r7                   ; 0226EE8C 0700a0e1
	bl       NetSub_0226E51C          ; 0226EE90 a1fdffeb
	add      r0, r8, #0x64            ; 0226EE94 640088e2
	b        .loc_0226F070            ; 0226EE98 740000ea
.loc_0226EE9C:
	bl       Sub_02111304             ; 0226EE9C 1889faeb
	cmp      r0, #0                   ; 0226EEA0 000050e3
	addne    r0, r8, #0x3e8           ; 0226EEA4 fa0f8812
	b        .loc_0226F200            ; 0226EEA8 d40000ea
.loc_0226EEAC:
	mov      r0, r6                   ; 0226EEAC 0600a0e1
	add      r3, r4, #0x44            ; 0226EEB0 443084e2
	mov      r1, #6                   ; 0226EEB4 0610a0e3
	mov      r2, #1                   ; 0226EEB8 0120a0e3
	str      r7, [sp]                 ; 0226EEBC 00708de5
	bl       NetSub_0226E6D0          ; 0226EEC0 02feffeb
	mov      r0, #0x6e                ; 0226EEC4 6e00a0e3
	bl       Sub_0226AE7C             ; 0226EEC8 ebefffeb
	mov      r7, r0                   ; 0226EECC 0070a0e1
	mov      r0, #0x75                ; 0226EED0 7500a0e3
	bl       Sub_0226AE7C             ; 0226EED4 e8efffeb
	str      r0, [sp, #4]             ; 0226EED8 04008de5
	mov      r0, #0x76                ; 0226EEDC 7600a0e3
	bl       Sub_0226AE7C             ; 0226EEE0 e5efffeb
	str      r0, [sp, #8]             ; 0226EEE4 08008de5
	mov      r1, r7                   ; 0226EEE8 0710a0e1
	mov      r0, r6                   ; 0226EEEC 0600a0e1
	add      r2, sp, #4               ; 0226EEF0 04208de2
	bl       MsgWindowOpen            ; 0226EEF4 f1a7f8eb
	sub      r0, r5, #0x7d0           ; 0226EEF8 7d0e45e2
	b        .loc_0226F070            ; 0226EEFC 5b0000ea
.loc_0226EF00:
	bl       MsgWindowIsClosed        ; 0226EF00 18aff8eb
	cmp      r0, #0                   ; 0226EF04 000050e3
	beq      .loc_0226F204            ; 0226EF08 bd00000a
	ldr      r0, [r4, #0x44]          ; 0226EF0C 440094e5
	cmp      r0, #0                   ; 0226EF10 000050e3
	addeq    r0, r8, #0x7d0           ; 0226EF14 7d0e8802
	streq    r0, [r4, #0x1c]          ; 0226EF18 1c008405
	beq      .loc_0226F204            ; 0226EF1C b800000a
	cmp      r0, #1                   ; 0226EF20 010050e3
	addeq    r0, r8, #0x1f40          ; 0226EF24 7d0d8802
	b        .loc_0226EFB4            ; 0226EF28 210000ea
.loc_0226EF2C:
	mov      r0, #0x89                ; 0226EF2C 8900a0e3
	bl       Sub_0226AE7C             ; 0226EF30 d1efffeb
	mov      r1, r0                   ; 0226EF34 0010a0e1
	mov      r0, #1                   ; 0226EF38 0100a0e3
	bl       NetSub_0226E51C          ; 0226EF3C 76fdffeb
	sub      r0, r5, #0x3e8           ; 0226EF40 fa0f45e2
	b        .loc_0226F070            ; 0226EF44 490000ea
.loc_0226EF48:
	bl       Sub_02111304             ; 0226EF48 ed88faeb
	cmp      r0, #0                   ; 0226EF4C 000050e3
	subne    r0, r5, #0x64            ; 0226EF50 64004512
	b        .loc_0226F200            ; 0226EF54 a90000ea
.loc_0226EF58:
	mov      r0, r6                   ; 0226EF58 0600a0e1
	add      r3, r4, #0x44            ; 0226EF5C 443084e2
	mov      r1, #4                   ; 0226EF60 0410a0e3
	mov      r2, #1                   ; 0226EF64 0120a0e3
	str      r7, [sp]                 ; 0226EF68 00708de5
	bl       NetSub_0226E6D0          ; 0226EF6C d7fdffeb
	mov      r0, #0x6f                ; 0226EF70 6f00a0e3
	b        .loc_0226EDC4            ; 0226EF74 92ffffea
.loc_0226EF78:
	bl       MsgWindowIsClosed        ; 0226EF78 faaef8eb
	cmp      r0, #0                   ; 0226EF7C 000050e3
	beq      .loc_0226F204            ; 0226EF80 9f00000a
	ldr      r0, [r4, #0x44]          ; 0226EF84 440094e5
	cmp      r0, #0                   ; 0226EF88 000050e3
	bne      .loc_0226EFAC            ; 0226EF8C 0600001a
	ldr      r0, [r4, #0x5c]          ; 0226EF90 5c0094e5
	bl       NetSub_022661E8          ; 0226EF94 93dcffeb
.loc_0226EF98:
	mov      r0, #8                   ; 0226EF98 0800a0e3
	mov      r1, r7                   ; 0226EF9C 0710a0e1
	bl       NetSub_02266C1C          ; 0226EFA0 1ddfffeb
	add      r0, r5, #0x384           ; 0226EFA4 e10f85e2
	b        .loc_0226F070            ; 0226EFA8 300000ea
.loc_0226EFAC:
	cmp      r0, #1                   ; 0226EFAC 010050e3
	ldreq    r0, [pc, #0x25c]         ; 0226EFB0 5c029f05
.loc_0226EFB4:
	streq    r0, [r4, #0x1c]          ; 0226EFB4 1c008405
	b        .loc_0226F204            ; 0226EFB8 910000ea
.loc_0226EFBC:
	mov      r0, #0x70                ; 0226EFBC 7000a0e3
	bl       Sub_0226AE7C             ; 0226EFC0 adefffeb
	mov      r1, r0                   ; 0226EFC4 0010a0e1
	mov      r0, r7                   ; 0226EFC8 0700a0e1
	bl       NetSub_0226E4E0          ; 0226EFCC 43fdffeb
	mov      r0, #1                   ; 0226EFD0 0100a0e3
	bl       Sub_0226A11C             ; 0226EFD4 50ecffeb
	sub      r0, r6, #0x384           ; 0226EFD8 e10f46e2
	b        .loc_0226F070            ; 0226EFDC 230000ea
.loc_0226EFE0:
	bl       NetSub_02266C5C          ; 0226EFE0 1ddfffeb
	cmp      r0, #0xe                 ; 0226EFE4 0e0050e3
	bne      .loc_0226EFF8            ; 0226EFE8 0200001a
	bl       Sub_0211129C             ; 0226EFEC aa88faeb
	add      r0, r6, #0xfa0           ; 0226EFF0 fa0e86e2
	b        .loc_0226F070            ; 0226EFF4 1d0000ea
.loc_0226EFF8:
	bl       NetSub_02266C5C          ; 0226EFF8 17dfffeb
	cmp      r0, #5                   ; 0226EFFC 050050e3
	bne      .loc_0226F204            ; 0226F000 7f00001a
	bl       Sub_0211129C             ; 0226F004 a488faeb
	str      r6, [r4, #0x1c]          ; 0226F008 1c6084e5
	b        .loc_0226F204            ; 0226F00C 7c0000ea
.loc_0226F010:
	ldr      r0, [r4, #0x5c]          ; 0226F010 5c0094e5
	bl       Sub_022662DC             ; 0226F014 b0dcffeb
	add      r1, sp, #0xc             ; 0226F018 0c108de2
	add      r0, r4, #0x4c            ; 0226F01C 4c0084e2
	mov      r2, #6                   ; 0226F020 0620a0e3
	str      r7, [sp, #0xc]           ; 0226F024 0c708de5
	str      r7, [sp, #0x10]          ; 0226F028 10708de5
	strb     r7, [sp, #0x14]          ; 0226F02C 1470cde5
	strb     r7, [sp, #0x15]          ; 0226F030 1570cde5
	strb     r7, [sp, #0x16]          ; 0226F034 1670cde5
	strb     r7, [sp, #0x17]          ; 0226F038 1770cde5
	bl       SaveScreenStart          ; 0226F03C 2387faeb
	add      r0, r6, #0x64            ; 0226F040 640086e2
	b        .loc_0226F070            ; 0226F044 090000ea
.loc_0226F048:
	ldr      r0, [r4, #0x4c]          ; 0226F048 4c0094e5
	cmp      r0, #0                   ; 0226F04C 000050e3
	beq      .loc_0226F204            ; 0226F050 6b00000a
	cmp      r0, #2                   ; 0226F054 020050e3
	addne    r0, r6, #0x3e8           ; 0226F058 fa0f8612
	strne    r0, [r4, #0x1c]          ; 0226F05C 1c008415
	bne      .loc_0226F204            ; 0226F060 6700001a
	mov      r0, #0x69                ; 0226F064 6900a0e3
	bl       EventFlagSet             ; 0226F068 fbf7f8eb
	ldr      r0, [pc, #0x1c4]         ; 0226F06C c4019fe5
.loc_0226F070:
	b        .loc_0226F0A0            ; 0226F070 0a0000ea
.loc_0226F074:
	mov      r0, #0x6c                ; 0226F074 6c00a0e3
	bl       Sub_0226AE7C             ; 0226F078 7fefffeb
	mov      r1, r0                   ; 0226F07C 0010a0e1
	mov      r0, r7                   ; 0226F080 0700a0e1
	bl       NetSub_0226E51C          ; 0226F084 24fdffeb
	b        .loc_0226EDF4            ; 0226F088 59ffffea
.loc_0226F08C:
	bl       Sub_02266FA8             ; 0226F08C c5dfffeb
	cmp      r0, #0                   ; 0226F090 000050e3
	beq      .loc_0226F0A8            ; 0226F094 0300000a
.loc_0226F098:
	bl       Sub_0211129C             ; 0226F098 7f88faeb
	ldr      r0, [pc, #0x198]         ; 0226F09C 98019fe5
.loc_0226F0A0:
	str      r0, [r4, #0x1c]          ; 0226F0A0 1c0084e5
	b        .loc_0226F204            ; 0226F0A4 560000ea
.loc_0226F0A8:
	bl       Sub_02111304             ; 0226F0A8 9588faeb
	cmp      r0, #0                   ; 0226F0AC 000050e3
	ldrne    r0, [pc, #0x17c]         ; 0226F0B0 7c019f15
	b        .loc_0226F200            ; 0226F0B4 510000ea
.loc_0226F0B8:
	mov      r0, r6                   ; 0226F0B8 0600a0e1
	add      r3, r4, #0x44            ; 0226F0BC 443084e2
	mov      r1, #6                   ; 0226F0C0 0610a0e3
	mov      r2, #1                   ; 0226F0C4 0120a0e3
	str      r7, [sp]                 ; 0226F0C8 00708de5
	bl       NetSub_0226E6D0          ; 0226F0CC 7ffdffeb
	mov      r0, #0x6b                ; 0226F0D0 6b00a0e3
	bl       Sub_0226AE7C             ; 0226F0D4 68efffeb
	mov      r7, r0                   ; 0226F0D8 0070a0e1
	mov      r0, #0x75                ; 0226F0DC 7500a0e3
	bl       Sub_0226AE7C             ; 0226F0E0 65efffeb
	str      r0, [sp, #4]             ; 0226F0E4 04008de5
	mov      r0, #0x76                ; 0226F0E8 7600a0e3
	bl       Sub_0226AE7C             ; 0226F0EC 62efffeb
	str      r0, [sp, #8]             ; 0226F0F0 08008de5
	mov      r1, r7                   ; 0226F0F4 0710a0e1
	mov      r0, r6                   ; 0226F0F8 0600a0e1
	add      r2, sp, #4               ; 0226F0FC 04208de2
	bl       MsgWindowOpen            ; 0226F100 6ea7f8eb
	sub      r0, r5, #0x384           ; 0226F104 e10f45e2
	b        .loc_0226F070            ; 0226F108 d8ffffea
.loc_0226F10C:
	bl       MsgWindowIsClosed        ; 0226F10C 95aef8eb
	cmp      r0, #0                   ; 0226F110 000050e3
	beq      .loc_0226F204            ; 0226F114 3a00000a
	ldr      r0, [r4, #0x44]          ; 0226F118 440094e5
	cmp      r0, #0                   ; 0226F11C 000050e3
	bne      .loc_0226F138            ; 0226F120 0400001a
	mov      r0, #8                   ; 0226F124 0800a0e3
	mov      r1, r7                   ; 0226F128 0710a0e1
	bl       NetSub_02266C1C          ; 0226F12C badeffeb
	sub      r0, r5, #0xfa0           ; 0226F130 fa0e45e2
	b        .loc_0226F070            ; 0226F134 cdffffea
.loc_0226F138:
	cmp      r0, #1                   ; 0226F138 010050e3
	streq    r5, [r4, #0x1c]          ; 0226F13C 1c508405
	b        .loc_0226F204            ; 0226F140 2f0000ea
.loc_0226F144:
	ldr      r0, [r4, #0x38]          ; 0226F144 380094e5
	cmp      r0, #5                   ; 0226F148 050050e3
	addeq    r0, r5, #0x64            ; 0226F14C 64008502
	streq    r7, [r4, #0x44]          ; 0226F150 44708405
	streq    r0, [r4, #0x1c]          ; 0226F154 1c008405
	beq      .loc_0226F204            ; 0226F158 2900000a
	mov      r0, r6                   ; 0226F15C 0600a0e1
	sub      r1, r7, #1               ; 0226F160 011047e2
	add      r3, r4, #0x44            ; 0226F164 443084e2
	mov      r2, #1                   ; 0226F168 0120a0e3
	str      r7, [sp]                 ; 0226F16C 00708de5
	bl       NetSub_0226E6D0          ; 0226F170 56fdffeb
	mov      r0, #0xb                 ; 0226F174 0b00a0e3
	bl       Sub_0226AE7C             ; 0226F178 3fefffeb
	mov      r7, r0                   ; 0226F17C 0070a0e1
	mov      r0, #0xc                 ; 0226F180 0c00a0e3
	bl       Sub_0226AE7C             ; 0226F184 3cefffeb
	str      r0, [sp, #4]             ; 0226F188 04008de5
	mov      r0, #0xd                 ; 0226F18C 0d00a0e3
	bl       Sub_0226AE7C             ; 0226F190 39efffeb
	str      r0, [sp, #8]             ; 0226F194 08008de5
	mov      r1, r7                   ; 0226F198 0710a0e1
	mov      r0, r6                   ; 0226F19C 0600a0e1
	add      r2, sp, #4               ; 0226F1A0 04208de2
	bl       MsgWindowOpen            ; 0226F1A4 45a7f8eb
	add      r0, r5, #0x64            ; 0226F1A8 640085e2
	b        .loc_0226F070            ; 0226F1AC afffffea
.loc_0226F1B0:
	bl       MsgWindowIsClosed        ; 0226F1B0 6caef8eb
	cmp      r0, #0                   ; 0226F1B4 000050e3
	beq      .loc_0226F204            ; 0226F1B8 1100000a
	mov      r5, #2                   ; 0226F1BC 0250a0e3
	mov      r0, r5                   ; 0226F1C0 0500a0e1
	mov      r1, r7                   ; 0226F1C4 0710a0e1
	bl       NetSub_02266C1C          ; 0226F1C8 93deffeb
	ldr      r0, [r4, #0x44]          ; 0226F1CC 440094e5
	cmp      r0, #0                   ; 0226F1D0 000050e3
	ldreq    r0, [pc, #0x64]          ; 0226F1D4 64009f05
	streq    r5, [r4, #0x3c]          ; 0226F1D8 3c508405
	streq    r0, [r4, #0x1c]          ; 0226F1DC 1c008405
	ldrne    r0, [pc, #0x5c]          ; 0226F1E0 5c009f15
	b        .loc_0226F200            ; 0226F1E4 050000ea
.loc_0226F1E8:
	b        .loc_0226F098            ; 0226F1E8 aaffffea
.loc_0226F1EC:
	ldr      r0, [r4, #0x38]          ; 0226F1EC 380094e5
	cmp      r0, #5                   ; 0226F1F0 050050e3
	ldreq    r0, [pc, #0x3c]          ; 0226F1F4 3c009f05
	streq    r0, [r4, #0x1c]          ; 0226F1F8 1c008405
	ldrne    r0, [pc, #0x44]          ; 0226F1FC 44009f15
.loc_0226F200:
	strne    r0, [r4, #0x1c]          ; 0226F200 1c008415
.loc_0226F204:
	mov      r0, #1                   ; 0226F204 0100a0e3
	add      sp, sp, #0x64            ; 0226F208 64d08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 0226F20C f881bde8
	.word    0x00032514          ; 0226F210
	.word    0x000318F8          ; 0226F214
	.word    0x0003118C          ; 0226F218
	.word    0x00030D40          ; 0226F21C
	.word    0x000330CC          ; 0226F220
	.word    0x00032C80          ; 0226F224
	.word    0x00033838          ; 0226F228
	.word    0x00033450          ; 0226F22C
	.word    0x00033C20          ; 0226F230
	.word    0x00034008          ; 0226F234
	.word    0x000C38E8          ; 0226F238
	.word    0x000AAE60          ; 0226F23C
	.word    0x000DBBA0          ; 0226F240
	.word    0x000186A0          ; 0226F244
	.word    0x000493E0          ; 0226F248


NetSub_0226F24C::
; Contains a loop
; arm at 0x0226F24C, 0x154 bytes
; calls: Sub_02266FA8, NetSub_02270A84, NetSub_02266DAC, Sub_0226AE7C, NetSub_0226E55C, NetSub_02270B0C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 0226F24C 70402de9
	mov      r4, r0                   ; 0226F250 0040a0e1
	bl       Sub_02266FA8             ; 0226F254 53dfffeb
	cmp      r0, #0                   ; 0226F258 000050e3
	beq      .loc_0226F274            ; 0226F25C 0400000a
	bl       Sub_0211129C             ; 0226F260 0d88faeb
	ldr      r1, [pc, #0x11c]         ; 0226F264 1c119fe5
	mov      r0, #1                   ; 0226F268 0100a0e3
	str      r1, [r4, #0x1c]          ; 0226F26C 1c1084e5
	pop      {r4, r5, r6, pc}         ; 0226F270 7080bde8
.loc_0226F274:
	ldr      r1, [r4, #0x1c]          ; 0226F274 1c1094e5
	ldr      r6, [pc, #0x10c]         ; 0226F278 0c619fe5
	cmp      r1, r6                   ; 0226F27C 060051e1
	bgt      .loc_0226F2AC            ; 0226F280 090000ca
	bge      .loc_0226F334            ; 0226F284 2a0000aa
	ldr      r5, [pc, #0x100]         ; 0226F288 00519fe5
	cmp      r1, r5                   ; 0226F28C 050051e1
	bgt      .loc_0226F29C            ; 0226F290 010000ca
	beq      .loc_0226F2DC            ; 0226F294 1000000a
	b        .loc_0226F380            ; 0226F298 380000ea
.loc_0226F29C:
	add      r0, r5, #0x3e8           ; 0226F29C fa0f85e2
	cmp      r1, r0                   ; 0226F2A0 000051e1
	beq      .loc_0226F318            ; 0226F2A4 1b00000a
	b        .loc_0226F380            ; 0226F2A8 340000ea
.loc_0226F2AC:
	ldr      r5, [pc, #0xe0]          ; 0226F2AC e0509fe5
	cmp      r1, r5                   ; 0226F2B0 050051e1
	bgt      .loc_0226F2CC            ; 0226F2B4 040000ca
	bge      .loc_0226F348            ; 0226F2B8 220000aa
	sub      r0, r5, #0x3e8           ; 0226F2BC fa0f45e2
	cmp      r1, r0                   ; 0226F2C0 000051e1
	ldreq    r0, [pc, #0xcc]          ; 0226F2C4 cc009f05
	b        .loc_0226F37C            ; 0226F2C8 2b0000ea
.loc_0226F2CC:
	add      r0, r5, #0x3e8           ; 0226F2CC fa0f85e2
	cmp      r1, r0                   ; 0226F2D0 000051e1
	beq      .loc_0226F35C            ; 0226F2D4 2000000a
	b        .loc_0226F380            ; 0226F2D8 280000ea
.loc_0226F2DC:
	ldr      r0, [r4, #0x34]          ; 0226F2DC 340094e5
	cmp      r0, #1                   ; 0226F2E0 010050e3
	bne      .loc_0226F2FC            ; 0226F2E4 0400001a
	mov      r0, #0                   ; 0226F2E8 0000a0e3
	bl       NetSub_02270A84          ; 0226F2EC e40500eb
	ldr      r0, [pc, #0xa4]          ; 0226F2F0 a4009fe5
.loc_0226F2F4:
	str      r0, [r4, #0x1c]          ; 0226F2F4 1c0084e5
	b        .loc_0226F380            ; 0226F2F8 200000ea
.loc_0226F2FC:
	mov      r0, #2                   ; 0226F2FC 0200a0e3
	bl       NetSub_02266DAC          ; 0226F300 a9deffeb
	cmp      r0, #1                   ; 0226F304 010050e3
	addeq    r0, r5, #0x3e8           ; 0226F308 fa0f8502
	streq    r0, [r4, #0x1c]          ; 0226F30C 1c008405
	ldrne    r0, [pc, #0x7c]          ; 0226F310 7c009f15
	b        .loc_0226F340            ; 0226F314 090000ea
.loc_0226F318:
	mov      r0, #0x71                ; 0226F318 7100a0e3
	bl       Sub_0226AE7C             ; 0226F31C d6eeffeb
	mov      r1, r0                   ; 0226F320 0010a0e1
	mov      r0, #0                   ; 0226F324 0000a0e3
	bl       NetSub_0226E55C          ; 0226F328 8bfcffeb
	str      r6, [r4, #0x1c]          ; 0226F32C 1c6084e5
	b        .loc_0226F380            ; 0226F330 120000ea
.loc_0226F334:
	bl       Sub_02111304             ; 0226F334 f287faeb
	cmp      r0, #0                   ; 0226F338 000050e3
	addne    r0, r6, #0x384           ; 0226F33C e10f8612
.loc_0226F340:
	strne    r0, [r4, #0x1c]          ; 0226F340 1c008415
	b        .loc_0226F380            ; 0226F344 0d0000ea
.loc_0226F348:
	ldr      r1, [r4, #0x34]          ; 0226F348 341094e5
	add      r0, r4, #0x48            ; 0226F34C 480084e2
	bl       NetSub_02270B0C          ; 0226F350 ed0500eb
	add      r0, r5, #0x3e8           ; 0226F354 fa0f85e2
	b        .loc_0226F2F4            ; 0226F358 e5ffffea
.loc_0226F35C:
	ldr      r0, [r4, #0x48]          ; 0226F35C 480094e5
	cmp      r0, #0                   ; 0226F360 000050e3
	beq      .loc_0226F380            ; 0226F364 0500000a
	bl       Sub_02266FA8             ; 0226F368 0edfffeb
	cmp      r0, #0                   ; 0226F36C 000050e3
	ldrne    r0, [pc, #0x10]          ; 0226F370 10009f15
	strne    r0, [r4, #0x1c]          ; 0226F374 1c008415
	ldreq    r0, [pc, #0x1c]          ; 0226F378 1c009f05
.loc_0226F37C:
	streq    r0, [r4, #0x1c]          ; 0226F37C 1c008405
.loc_0226F380:
	mov      r0, #1                   ; 0226F380 0100a0e3
	pop      {r4, r5, r6, pc}         ; 0226F384 7080bde8
	.word    0x000AAE60          ; 0226F388
	.word    0x0004982C          ; 0226F38C
	.word    0x000493E0          ; 0226F390
	.word    0x00049F98          ; 0226F394
	.word    0x000C38E8          ; 0226F398
	.word    0x00061A80          ; 0226F39C


NetSub_0226F3A0::
; General logic (not yet identified)
; arm at 0x0226F3A0, 0x268 bytes
; calls: Sub_02266FA8, Sub_0226AE7C, NetSub_0226E4E0, NetSub_02266C1C, NetSub_02266C5C, NetSub_02266D6C, NetSub_0226E59C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0226F3A0 f8402de9
	mov      r6, r0                   ; 0226F3A4 0060a0e1
	mov      r7, #1                   ; 0226F3A8 0170a0e3
	mov      r5, #0                   ; 0226F3AC 0050a0e3
	bl       Sub_02266FA8             ; 0226F3B0 fcdeffeb
	cmp      r0, #0                   ; 0226F3B4 000050e3
	beq      .loc_0226F3E0            ; 0226F3B8 0800000a
	bl       Sub_0211129C             ; 0226F3BC b687faeb
	ldr      r0, [r6, #0x50]          ; 0226F3C0 500096e5
	mvn      r1, #0                   ; 0226F3C4 0010e0e3
	mov      r2, r5                   ; 0226F3C8 0520a0e1
	bl       Sub_020E01E0             ; 0226F3CC 83c3f9eb
	ldr      r1, [pc, #0x218]         ; 0226F3D0 18129fe5
	mov      r0, r7                   ; 0226F3D4 0700a0e1
	str      r1, [r6, #0x1c]          ; 0226F3D8 1c1086e5
	pop      {r3, r4, r5, r6, r7, pc} ; 0226F3DC f880bde8
.loc_0226F3E0:
	ldr      r1, [r6, #0x1c]          ; 0226F3E0 1c1096e5
	ldr      r4, [pc, #0x208]         ; 0226F3E4 08429fe5
	cmp      r1, r4                   ; 0226F3E8 040051e1
	bgt      .loc_0226F418            ; 0226F3EC 090000ca
	bge      .loc_0226F4AC            ; 0226F3F0 2d0000aa
	sub      r0, r4, #0x3e8           ; 0226F3F4 fa0f44e2
	cmp      r1, r0                   ; 0226F3F8 000051e1
	bgt      .loc_0226F408            ; 0226F3FC 010000ca
	beq      .loc_0226F448            ; 0226F400 1000000a
	b        .loc_0226F5E8            ; 0226F404 770000ea
.loc_0226F408:
	sub      r0, r4, #0x384           ; 0226F408 e10f44e2
	cmp      r1, r0                   ; 0226F40C 000051e1
	beq      .loc_0226F464            ; 0226F410 1300000a
	b        .loc_0226F5E8            ; 0226F414 730000ea
.loc_0226F418:
	add      r0, r4, #0x7d0           ; 0226F418 7d0e84e2
	cmp      r1, r0                   ; 0226F41C 000051e1
	bgt      .loc_0226F438            ; 0226F420 040000ca
	bge      .loc_0226F5B4            ; 0226F424 620000aa
	add      r0, r4, #0x3e8           ; 0226F428 fa0f84e2
	cmp      r1, r0                   ; 0226F42C 000051e1
	beq      .loc_0226F598            ; 0226F430 5800000a
	b        .loc_0226F5E8            ; 0226F434 6b0000ea
.loc_0226F438:
	ldr      r0, [pc, #0x1b8]         ; 0226F438 b8019fe5
	cmp      r1, r0                   ; 0226F43C 000051e1
	beq      .loc_0226F5D0            ; 0226F440 6200000a
	b        .loc_0226F5E8            ; 0226F444 670000ea
.loc_0226F448:
	mov      r0, #0x8b                ; 0226F448 8b00a0e3
	bl       Sub_0226AE7C             ; 0226F44C 8aeeffeb
	mov      r1, r0                   ; 0226F450 0010a0e1
	mov      r0, r5                   ; 0226F454 0500a0e1
	bl       NetSub_0226E4E0          ; 0226F458 20fcffeb
	sub      r0, r4, #0x384           ; 0226F45C e10f44e2
	b        .loc_0226F5E4            ; 0226F460 5f0000ea
.loc_0226F464:
	bl       SaveSub_02111320         ; 0226F464 ad87faeb
	cmp      r0, #0                   ; 0226F468 000050e3
	bne      .loc_0226F5E8            ; 0226F46C 5d00001a
	ldr      r0, [r6, #0x34]          ; 0226F470 340096e5
	cmp      r0, #1                   ; 0226F474 010050e3
	bne      .loc_0226F484            ; 0226F478 0100001a
	mov      r0, #0xa                 ; 0226F47C 0a00a0e3
	b        .loc_0226F488            ; 0226F480 000000ea
.loc_0226F484:
	mov      r0, #9                   ; 0226F484 0900a0e3
.loc_0226F488:
	mov      r1, r5                   ; 0226F488 0510a0e1
	bl       NetSub_02266C1C          ; 0226F48C e2ddffeb
	ldr      r0, [r6, #0x50]          ; 0226F490 500096e5
	mvn      r1, #0                   ; 0226F494 0010e0e3
	mov      r2, #1                   ; 0226F498 0120a0e3
	bl       Sub_020E01E0             ; 0226F49C 4fc3f9eb
	ldr      r0, [pc, #0x14c]         ; 0226F4A0 4c019fe5
	str      r5, [r6, #0x44]          ; 0226F4A4 445086e5
	b        .loc_0226F5E4            ; 0226F4A8 4d0000ea
.loc_0226F4AC:
	bl       NetSub_02266C5C          ; 0226F4AC eaddffeb
	cmp      r0, #9                   ; 0226F4B0 090050e3
	bne      .loc_0226F4E0            ; 0226F4B4 0900001a
	ldr      r1, [r6, #0x30]          ; 0226F4B8 301096e5
	mov      r0, r5                   ; 0226F4BC 0500a0e1
	bl       NetSub_02266D6C          ; 0226F4C0 29deffeb
	bl       Sub_0211129C             ; 0226F4C4 7487faeb
	ldr      r0, [r6, #0x50]          ; 0226F4C8 500096e5
	mov      r2, r5                   ; 0226F4CC 0520a0e1
	sub      r1, r5, #1               ; 0226F4D0 011045e2
	bl       Sub_020E01E0             ; 0226F4D4 41c3f9eb
	add      r0, r4, #0x7d0           ; 0226F4D8 7d0e84e2
	b        .loc_0226F5E4            ; 0226F4DC 400000ea
.loc_0226F4E0:
	ldr      r0, [r6, #0x44]          ; 0226F4E0 440096e5
	cmp      r0, #0                   ; 0226F4E4 000050e3
	bne      .loc_0226F50C            ; 0226F4E8 0700001a
	bl       NetSub_02266C5C          ; 0226F4EC daddffeb
	cmp      r0, #7                   ; 0226F4F0 070050e3
	blt      .loc_0226F50C            ; 0226F4F4 040000ba
	ldr      r0, [r6, #0x50]          ; 0226F4F8 500096e5
	mvn      r1, #0                   ; 0226F4FC 0010e0e3
	mov      r2, r5                   ; 0226F500 0520a0e1
	bl       Sub_020E01E0             ; 0226F504 35c3f9eb
	str      r7, [r6, #0x44]          ; 0226F508 447086e5
.loc_0226F50C:
	ldr      r0, [r6, #0x44]          ; 0226F50C 440096e5
	cmp      r0, #1                   ; 0226F510 010050e3
	beq      .loc_0226F5E8            ; 0226F514 3300000a
	mov      r7, #0                   ; 0226F518 0070a0e3
	bl       PadGetPressed            ; 0226F51C a72bf8eb
	tst      r0, #2                   ; 0226F520 020010e3
	movne    r7, #1                   ; 0226F524 0170a013
	bl       Thunk_0207B370           ; 0226F528 902ff8eb
	cmp      r0, #0                   ; 0226F52C 000050e3
	beq      .loc_0226F560            ; 0226F530 0a00000a
	bl       TouchGetX                ; 0226F534 9d2ff8eb
	mov      r4, r0                   ; 0226F538 0040a0e1
	bl       TouchGetY                ; 0226F53C 9f2ff8eb
	mov      r3, r0                   ; 0226F540 0030a0e1
	ldr      r0, [r6, #0x50]          ; 0226F544 500096e5
	mov      r2, r4                   ; 0226F548 0420a0e1
	mov      r1, r5                   ; 0226F54C 0510a0e1
	bl       CacheMpu_020E00F0        ; 0226F550 e6c2f9eb
	sub      r1, r5, #1               ; 0226F554 011045e2
	cmp      r0, r1                   ; 0226F558 010050e1
	movne    r7, #1                   ; 0226F55C 0170a013
.loc_0226F560:
	cmp      r7, #0                   ; 0226F560 000057e3
	beq      .loc_0226F5E8            ; 0226F564 1f00000a
	mov      r0, #2                   ; 0226F568 0200a0e3
	bl       SoundEffectPlay          ; 0226F56C 1873f8eb
	bl       Sub_0211129C             ; 0226F570 4987faeb
	mov      r1, r5                   ; 0226F574 0510a0e1
	mov      r0, #0xb                 ; 0226F578 0b00a0e3
	bl       NetSub_02266C1C          ; 0226F57C a6ddffeb
	ldr      r0, [r6, #0x50]          ; 0226F580 500096e5
	mov      r2, r5                   ; 0226F584 0520a0e1
	sub      r1, r5, #1               ; 0226F588 011045e2
	bl       Sub_020E01E0             ; 0226F58C 13c3f9eb
	ldr      r0, [pc, #0x64]          ; 0226F590 64009fe5
	b        .loc_0226F5E4            ; 0226F594 120000ea
.loc_0226F598:
	bl       NetSub_02266C5C          ; 0226F598 afddffeb
	cmp      r0, #5                   ; 0226F59C 050050e3
	ldreq    r0, [pc, #0x58]          ; 0226F5A0 58009f05
	subeq    r1, r4, #0x3e8           ; 0226F5A4 fa1f4402
	streq    r1, [r6, #0x58]          ; 0226F5A8 58108605
	streq    r0, [r6, #0x1c]          ; 0226F5AC 1c008605
	b        .loc_0226F5E8            ; 0226F5B0 0c0000ea
.loc_0226F5B4:
	mov      r0, #0x8c                ; 0226F5B4 8c00a0e3
	bl       Sub_0226AE7C             ; 0226F5B8 2feeffeb
	mov      r1, r0                   ; 0226F5BC 0010a0e1
	mov      r0, r5                   ; 0226F5C0 0500a0e1
	bl       NetSub_0226E59C          ; 0226F5C4 f4fbffeb
	ldr      r0, [pc, #0x28]          ; 0226F5C8 28009fe5
	b        .loc_0226F5E4            ; 0226F5CC 040000ea
.loc_0226F5D0:
	bl       Sub_02111348             ; 0226F5D0 5c87faeb
	cmp      r0, #0                   ; 0226F5D4 000050e3
	beq      .loc_0226F5E8            ; 0226F5D8 0200000a
	bl       Sub_0211129C             ; 0226F5DC 2e87faeb
	ldr      r0, [pc, #0x1c]          ; 0226F5E0 1c009fe5
.loc_0226F5E4:
	str      r0, [r6, #0x1c]          ; 0226F5E4 1c0086e5
.loc_0226F5E8:
	mov      r0, #1                   ; 0226F5E8 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 0226F5EC f880bde8
	.word    0x000AAE60          ; 0226F5F0
	.word    0x00061E68          ; 0226F5F4
	.word    0x0006269C          ; 0226F5F8
	.word    0x00062250          ; 0226F5FC
	.word    0x000C3500          ; 0226F600
	.word    0x000927C0          ; 0226F604


NetSub_0226F608::
; Leaf function (calls nothing)
; arm at 0x0226F608, 0x2C bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [r0, #0x1c]          ; 0226F608 1c2090e5
	ldr      r1, [pc, #0x18]          ; 0226F60C 18109fe5
	cmp      r2, r1                   ; 0226F610 010052e1
	ldreq    r1, [pc, #0x14]          ; 0226F614 14109f05
	moveq    r2, #1                   ; 0226F618 0120a003
	streq    r2, [r0, #0x3c]          ; 0226F61C 3c208005
	streq    r1, [r0, #0x1c]          ; 0226F620 1c108005
	mov      r0, #1                   ; 0226F624 0100a0e3
	bx       lr                       ; 0226F628 1eff2fe1
	.word    0x000927C0          ; 0226F62C
	.word    0x000DBBA0          ; 0226F630


NetSub_0226F634::
; Contains a loop
; arm at 0x0226F634, 0x1A8 bytes
; calls: NetSub_0226E5E0, NetSub_02266DAC, Sub_0226A11C, NetSub_02266FC4, NetSub_02266C1C, NetSub_02266C5C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226F634 38402de9
	mov      r4, r0                   ; 0226F638 0040a0e1
	ldr      r1, [r4, #0x1c]          ; 0226F63C 1c1094e5
	ldr      r5, [pc, #0x178]         ; 0226F640 78519fe5
	cmp      r1, r5                   ; 0226F644 050051e1
	bgt      .loc_0226F680            ; 0226F648 0c0000ca
	bge      .loc_0226F754            ; 0226F64C 400000aa
	sub      r0, r5, #0x7d0           ; 0226F650 7d0e45e2
	cmp      r1, r0                   ; 0226F654 000051e1
	bgt      .loc_0226F670            ; 0226F658 040000ca
	bge      .loc_0226F708            ; 0226F65C 290000aa
	ldr      r0, [pc, #0x15c]         ; 0226F660 5c019fe5
	cmp      r1, r0                   ; 0226F664 000051e1
	beq      .loc_0226F6B4            ; 0226F668 1100000a
	b        .loc_0226F7B8            ; 0226F66C 510000ea
.loc_0226F670:
	sub      r0, r5, #0x3e8           ; 0226F670 fa0f45e2
	cmp      r1, r0                   ; 0226F674 000051e1
	beq      .loc_0226F734            ; 0226F678 2d00000a
	b        .loc_0226F7B8            ; 0226F67C 4d0000ea
.loc_0226F680:
	ldr      r5, [pc, #0x140]         ; 0226F680 40519fe5
	cmp      r1, r5                   ; 0226F684 050051e1
	bgt      .loc_0226F6A0            ; 0226F688 040000ca
	bge      .loc_0226F770            ; 0226F68C 370000aa
	sub      r0, r5, #0x64            ; 0226F690 640045e2
	cmp      r1, r0                   ; 0226F694 000051e1
	beq      .loc_0226F75C            ; 0226F698 2f00000a
	b        .loc_0226F7B8            ; 0226F69C 450000ea
.loc_0226F6A0:
	add      r0, r5, #0x64            ; 0226F6A0 640085e2
	cmp      r1, r0                   ; 0226F6A4 000051e1
	bgt      .loc_0226F7B8            ; 0226F6A8 420000ca
	beq      .loc_0226F784            ; 0226F6AC 3400000a
	b        .loc_0226F7B8            ; 0226F6B0 400000ea
.loc_0226F6B4:
	bl       NetSub_0226E5E0          ; 0226F6B4 c9fbffeb
	str      r0, [r4, #0x60]          ; 0226F6B8 600084e5
	mov      r0, #3                   ; 0226F6BC 0300a0e3
	bl       NetSub_02266DAC          ; 0226F6C0 b9ddffeb
	cmp      r0, #0                   ; 0226F6C4 000050e3
	bne      .loc_0226F6D4            ; 0226F6C8 0100001a
	mov      r0, #0                   ; 0226F6CC 0000a0e3
	bl       Sub_0226A11C             ; 0226F6D0 91eaffeb
.loc_0226F6D4:
	ldr      r0, [r4, #0x60]          ; 0226F6D4 600094e5
	cmp      r0, #0                   ; 0226F6D8 000050e3
	ldreq    r0, [pc, #0xe8]          ; 0226F6DC e8009f05
	streq    r0, [r4, #0x1c]          ; 0226F6E0 1c008405
	beq      .loc_0226F7B8            ; 0226F6E4 3300000a
	cmp      r0, #1                   ; 0226F6E8 010050e3
	ldreq    r0, [pc, #0xdc]          ; 0226F6EC dc009f05
	streq    r0, [r4, #0x1c]          ; 0226F6F0 1c008405
	beq      .loc_0226F7B8            ; 0226F6F4 2f00000a
	cmp      r0, #2                   ; 0226F6F8 020050e3
	ldreq    r0, [pc, #0xbc]          ; 0226F6FC bc009f05
	streq    r0, [r4, #0x1c]          ; 0226F700 1c008405
	b        .loc_0226F7B8            ; 0226F704 2b0000ea
.loc_0226F708:
	bl       NetSub_02266FC4          ; 0226F708 2ddeffeb
	cmp      r0, #7                   ; 0226F70C 070050e3
	bne      .loc_0226F724            ; 0226F710 0300001a
.loc_0226F714:
	bl       Sub_0211129C             ; 0226F714 e086faeb
	ldr      r0, [pc, #0xa4]          ; 0226F718 a4009fe5
.loc_0226F71C:
	str      r0, [r4, #0x1c]          ; 0226F71C 1c0084e5
	b        .loc_0226F7B8            ; 0226F720 240000ea
.loc_0226F724:
	bl       Sub_02111304             ; 0226F724 f686faeb
	cmp      r0, #0                   ; 0226F728 000050e3
	ldrne    r0, [pc, #0xa0]          ; 0226F72C a0009f15
	b        .loc_0226F7B4            ; 0226F730 1f0000ea
.loc_0226F734:
	bl       NetSub_02266FC4          ; 0226F734 22deffeb
	cmp      r0, #7                   ; 0226F738 070050e3
	bne      .loc_0226F744            ; 0226F73C 0000001a
	b        .loc_0226F714            ; 0226F740 f3ffffea
.loc_0226F744:
	bl       Sub_02111304             ; 0226F744 ee86faeb
	cmp      r0, #0                   ; 0226F748 000050e3
	addne    r0, r5, #0x3e8           ; 0226F74C fa0f8512
	b        .loc_0226F7B4            ; 0226F750 170000ea
.loc_0226F754:
	add      r0, r5, #0x3e8           ; 0226F754 fa0f85e2
	b        .loc_0226F71C            ; 0226F758 efffffea
.loc_0226F75C:
	mov      r0, #7                   ; 0226F75C 0700a0e3
	mov      r1, #0                   ; 0226F760 0010a0e3
	bl       NetSub_02266C1C          ; 0226F764 2cddffeb
	str      r5, [r4, #0x1c]          ; 0226F768 1c5084e5
	b        .loc_0226F7B8            ; 0226F76C 110000ea
.loc_0226F770:
	mov      r0, #2                   ; 0226F770 0200a0e3
	mov      r1, #0                   ; 0226F774 0010a0e3
	bl       NetSub_02266C1C          ; 0226F778 27ddffeb
	add      r0, r5, #0x64            ; 0226F77C 640085e2
	b        .loc_0226F71C            ; 0226F780 e5ffffea
.loc_0226F784:
	bl       NetSub_02266C5C          ; 0226F784 34ddffeb
	cmp      r0, #0                   ; 0226F788 000050e3
	bne      .loc_0226F7B8            ; 0226F78C 0900001a
	mov      r0, #0                   ; 0226F790 0000a0e3
	bl       Sub_0226A11C             ; 0226F794 60eaffeb
	ldr      r0, [r4, #0x60]          ; 0226F798 600094e5
	cmp      r0, #2                   ; 0226F79C 020050e3
	addeq    r0, r5, #0x384           ; 0226F7A0 e10f8502
	streq    r0, [r4, #0x1c]          ; 0226F7A4 1c008405
	movne    r1, #2                   ; 0226F7A8 0210a013
	ldrne    r0, [pc, #0x24]          ; 0226F7AC 24009f15
	strne    r1, [r4, #0x3c]          ; 0226F7B0 3c108415
.loc_0226F7B4:
	strne    r0, [r4, #0x1c]          ; 0226F7B4 1c008415
.loc_0226F7B8:
	mov      r0, #1                   ; 0226F7B8 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0226F7BC 3880bde8
	.word    0x000ABA18          ; 0226F7C0
	.word    0x000AAE60          ; 0226F7C4
	.word    0x000ABE64          ; 0226F7C8
	.word    0x000AB248          ; 0226F7CC
	.word    0x000AB630          ; 0226F7D0
	.word    0x000C38E8          ; 0226F7D4
	.word    0x000DBBA0          ; 0226F7D8


NetFormatFriendCode::
; References strings: "%012lld"
; Contains a loop
; arm at 0x0226F7DC, 0x420 bytes
; calls: NetSub_0226E6D0, Sub_0226AE7C, NetSub_02266C1C, NetSub_0226E4E0, NetSub_02266C5C, Sub_0226A11C, NetSub_0226E51C, Sub_0226629C ...
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 0226F7DC f0412de9
	sub      sp, sp, #0x80            ; 0226F7E0 80d04de2
	mov      r7, r0                   ; 0226F7E4 0070a0e1
	ldr      r0, [r7, #0x1c]          ; 0226F7E8 1c0097e5
	ldr      r5, [pc, #0x3e8]         ; 0226F7EC e8539fe5
	mov      r6, #0                   ; 0226F7F0 0060a0e3
	cmp      r0, r5                   ; 0226F7F4 050050e1
	bgt      .loc_0226F870            ; 0226F7F8 1c0000ca
	bge      .loc_0226FA20            ; 0226F7FC 870000aa
	ldr      r4, [pc, #0x3d8]         ; 0226F800 d8439fe5
	cmp      r0, r4                   ; 0226F804 040050e1
	bgt      .loc_0226F840            ; 0226F808 0c0000ca
	bge      .loc_0226F99C            ; 0226F80C 620000aa
	sub      r1, r4, #0x3e8           ; 0226F810 fa1f44e2
	cmp      r0, r1                   ; 0226F814 010050e1
	bgt      .loc_0226F830            ; 0226F818 040000ca
	bge      .loc_0226F92C            ; 0226F81C 420000aa
	ldr      r4, [pc, #0x3bc]         ; 0226F820 bc439fe5
	cmp      r0, r4                   ; 0226F824 040050e1
	beq      .loc_0226F8D4            ; 0226F828 2900000a
	b        .loc_0226FBD0            ; 0226F82C e70000ea
.loc_0226F830:
	sub      r1, r4, #0x64            ; 0226F830 641044e2
	cmp      r0, r1                   ; 0226F834 010050e1
	beq      .loc_0226F974            ; 0226F838 4d00000a
	b        .loc_0226FBD0            ; 0226F83C e30000ea
.loc_0226F840:
	add      r1, r4, #0x384           ; 0226F840 e11f84e2
	cmp      r0, r1                   ; 0226F844 010050e1
	bgt      .loc_0226F860            ; 0226F848 040000ca
	bge      .loc_0226F9F0            ; 0226F84C 670000aa
	add      r1, r4, #0x64            ; 0226F850 641084e2
	cmp      r0, r1                   ; 0226F854 010050e1
	beq      .loc_0226F9B8            ; 0226F858 5600000a
	b        .loc_0226FBD0            ; 0226F85C db0000ea
.loc_0226F860:
	add      r1, r4, #0x3e8           ; 0226F860 fa1f84e2
	cmp      r0, r1                   ; 0226F864 010050e1
	beq      .loc_0226FA10            ; 0226F868 6800000a
	b        .loc_0226FBD0            ; 0226F86C d70000ea
.loc_0226F870:
	ldr      r4, [pc, #0x370]         ; 0226F870 70439fe5
	cmp      r0, r4                   ; 0226F874 040050e1
	bgt      .loc_0226F8B0            ; 0226F878 0c0000ca
	bge      .loc_0226FAE8            ; 0226F87C 990000aa
	add      r1, r5, #0x3e8           ; 0226F880 fa1f85e2
	cmp      r0, r1                   ; 0226F884 010050e1
	bgt      .loc_0226F8A0            ; 0226F888 040000ca
	bge      .loc_0226FA80            ; 0226F88C 7b0000aa
	sub      r1, r4, #0x7d0           ; 0226F890 7d1e44e2
	cmp      r0, r1                   ; 0226F894 010050e1
	beq      .loc_0226FA70            ; 0226F898 7400000a
	b        .loc_0226FBD0            ; 0226F89C cb0000ea
.loc_0226F8A0:
	sub      r1, r4, #0x64            ; 0226F8A0 641044e2
	cmp      r0, r1                   ; 0226F8A4 010050e1
	beq      .loc_0226FAB0            ; 0226F8A8 8000000a
	b        .loc_0226FBD0            ; 0226F8AC c70000ea
.loc_0226F8B0:
	add      r1, r4, #0x384           ; 0226F8B0 e11f84e2
	cmp      r0, r1                   ; 0226F8B4 010050e1
	bgt      .loc_0226F8C4            ; 0226F8B8 010000ca
	bge      .loc_0226FB30            ; 0226F8BC 9b0000aa
	b        .loc_0226FBD0            ; 0226F8C0 c20000ea
.loc_0226F8C4:
	add      r1, r4, #0x3e8           ; 0226F8C4 fa1f84e2
	cmp      r0, r1                   ; 0226F8C8 010050e1
	beq      .loc_0226FBB8            ; 0226F8CC b900000a
	b        .loc_0226FBD0            ; 0226F8D0 be0000ea
.loc_0226F8D4:
	add      r8, sp, #0x34            ; 0226F8D4 34808de2
	mov      r0, r8                   ; 0226F8D8 0800a0e1
	sub      r1, r6, #1               ; 0226F8DC 011046e2
	add      r3, r7, #0x44            ; 0226F8E0 443087e2
	mov      r2, #1                   ; 0226F8E4 0120a0e3
	str      r6, [sp]                 ; 0226F8E8 00608de5
	bl       NetSub_0226E6D0          ; 0226F8EC 77fbffeb
	mov      r0, #0x72                ; 0226F8F0 7200a0e3
	bl       Sub_0226AE7C             ; 0226F8F4 60edffeb
	mov      r5, r0                   ; 0226F8F8 0050a0e1
	mov      r0, #0x75                ; 0226F8FC 7500a0e3
	bl       Sub_0226AE7C             ; 0226F900 5dedffeb
	str      r0, [sp, #4]             ; 0226F904 04008de5
	mov      r0, #0x76                ; 0226F908 7600a0e3
	bl       Sub_0226AE7C             ; 0226F90C 5aedffeb
	str      r0, [sp, #8]             ; 0226F910 08008de5
	mov      r1, r5                   ; 0226F914 0510a0e1
	mov      r0, r8                   ; 0226F918 0800a0e1
	add      r2, sp, #4               ; 0226F91C 04208de2
	bl       MsgWindowOpen            ; 0226F920 66a5f8eb
.loc_0226F924:
	add      r0, r4, #0x64            ; 0226F924 640084e2
	b        .loc_0226FA08            ; 0226F928 360000ea
.loc_0226F92C:
	bl       MsgWindowIsClosed        ; 0226F92C 8dacf8eb
	cmp      r0, #0                   ; 0226F930 000050e3
	beq      .loc_0226FBD0            ; 0226F934 a500000a
	ldr      r0, [r7, #0x44]          ; 0226F938 440097e5
	cmp      r0, #0                   ; 0226F93C 000050e3
	subeq    r0, r4, #0x64            ; 0226F940 64004402
	moveq    r1, #2                   ; 0226F944 0210a003
	streq    r1, [r7, #0x3c]          ; 0226F948 3c108705
	streq    r0, [r7, #0x1c]          ; 0226F94C 1c008705
	beq      .loc_0226FBD0            ; 0226F950 9e00000a
	ldr      r1, [r7, #0x58]          ; 0226F954 581097e5
	cmp      r1, #0                   ; 0226F958 000051e3
	mvnge    r0, #0                   ; 0226F95C 0000e0a3
	strge    r0, [r7, #0x58]          ; 0226F960 580087a5
	ldrlt    r0, [pc, #0x278]         ; 0226F964 78029fb5
	strge    r1, [r7, #0x1c]          ; 0226F968 1c1087a5
	strlt    r0, [r7, #0x1c]          ; 0226F96C 1c0087b5
	b        .loc_0226FBD0            ; 0226F970 960000ea
.loc_0226F974:
	mov      r1, r6                   ; 0226F974 0610a0e1
	mov      r0, #7                   ; 0226F978 0700a0e3
	bl       NetSub_02266C1C          ; 0226F97C a6dcffeb
	mov      r0, #0x73                ; 0226F980 7300a0e3
	bl       Sub_0226AE7C             ; 0226F984 3cedffeb
	mov      r1, r0                   ; 0226F988 0010a0e1
	mov      r0, r6                   ; 0226F98C 0600a0e1
	bl       NetSub_0226E4E0          ; 0226F990 d2faffeb
.loc_0226F994:
	str      r4, [r7, #0x1c]          ; 0226F994 1c4087e5
	b        .loc_0226FBD0            ; 0226F998 8c0000ea
.loc_0226F99C:
	bl       SaveSub_02111320         ; 0226F99C 5f86faeb
	cmp      r0, #0                   ; 0226F9A0 000050e3
	bne      .loc_0226FBD0            ; 0226F9A4 8900001a
	mov      r0, #2                   ; 0226F9A8 0200a0e3
	mov      r1, r6                   ; 0226F9AC 0610a0e1
	bl       NetSub_02266C1C          ; 0226F9B0 99dcffeb
	b        .loc_0226F924            ; 0226F9B4 daffffea
.loc_0226F9B8:
	bl       NetSub_02266C5C          ; 0226F9B8 a7dcffeb
	cmp      r0, #0                   ; 0226F9BC 000050e3
	bne      .loc_0226FBD0            ; 0226F9C0 8200001a
	bl       Sub_0211129C             ; 0226F9C4 3486faeb
	mov      r0, r6                   ; 0226F9C8 0600a0e1
	bl       Sub_0226A11C             ; 0226F9CC d2e9ffeb
	mov      r0, #0x69                ; 0226F9D0 6900a0e3
	bl       EventFlagTest            ; 0226F9D4 c0f5f8eb
	cmp      r0, #0                   ; 0226F9D8 000050e3
	addne    r0, r5, #0x7d0           ; 0226F9DC 7d0e8512
	strne    r0, [r7, #0x1c]          ; 0226F9E0 1c008715
	addeq    r0, r4, #0x384           ; 0226F9E4 e10f8402
	streq    r0, [r7, #0x1c]          ; 0226F9E8 1c008705
	b        .loc_0226FBD0            ; 0226F9EC 770000ea
.loc_0226F9F0:
	mov      r0, #0x74                ; 0226F9F0 7400a0e3
	bl       Sub_0226AE7C             ; 0226F9F4 20edffeb
	mov      r1, r0                   ; 0226F9F8 0010a0e1
	mov      r0, r6                   ; 0226F9FC 0600a0e1
	bl       NetSub_0226E51C          ; 0226FA00 c5faffeb
.loc_0226FA04:
	add      r0, r4, #0x3e8           ; 0226FA04 fa0f84e2
.loc_0226FA08:
	str      r0, [r7, #0x1c]          ; 0226FA08 1c0087e5
	b        .loc_0226FBD0            ; 0226FA0C 6f0000ea
.loc_0226FA10:
	bl       Sub_02111304             ; 0226FA10 3b86faeb
	cmp      r0, #0                   ; 0226FA14 000050e3
	strne    r5, [r7, #0x1c]          ; 0226FA18 1c508715
	b        .loc_0226FBD0            ; 0226FA1C 6b0000ea
.loc_0226FA20:
	ldr      r0, [r7, #0x5c]          ; 0226FA20 5c0097e5
	bl       Sub_0226629C             ; 0226FA24 1cdaffeb
	cmp      r0, #0                   ; 0226FA28 000050e3
	addeq    r0, r5, #0x3e8           ; 0226FA2C fa0f8502
	streq    r0, [r7, #0x1c]          ; 0226FA30 1c008705
	beq      .loc_0226FBD0            ; 0226FA34 6500000a
	ldr      r0, [r7, #0x5c]          ; 0226FA38 5c0097e5
	bl       Sub_022662DC             ; 0226FA3C 26daffeb
	mov      r2, r6                   ; 0226FA40 0620a0e1
	add      r1, sp, #0x28            ; 0226FA44 28108de2
	add      r0, r7, #0x4c            ; 0226FA48 4c0087e2
	str      r2, [sp, #0x28]          ; 0226FA4C 28208de5
	str      r2, [sp, #0x2c]          ; 0226FA50 2c208de5
	strb     r2, [sp, #0x30]          ; 0226FA54 3020cde5
	strb     r2, [sp, #0x31]          ; 0226FA58 3120cde5
	strb     r2, [sp, #0x32]          ; 0226FA5C 3220cde5
	strb     r2, [sp, #0x33]          ; 0226FA60 3320cde5
	bl       SaveScreenStart          ; 0226FA64 9984faeb
	add      r0, r5, #0x64            ; 0226FA68 640085e2
.loc_0226FA6C:
	b        .loc_0226FA08            ; 0226FA6C e5ffffea
.loc_0226FA70:
	ldr      r0, [r7, #0x4c]          ; 0226FA70 4c0097e5
	cmp      r0, #0                   ; 0226FA74 000050e3
	addne    r0, r5, #0x3e8           ; 0226FA78 fa0f8512
	b        .loc_0226FBCC            ; 0226FA7C 520000ea
.loc_0226FA80:
	ldr      r0, [r7, #0x38]          ; 0226FA80 380097e5
	cmp      r0, #5                   ; 0226FA84 050050e3
	bne      .loc_0226FAA0            ; 0226FA88 0400001a
	bl       Sub_02266FA8             ; 0226FA8C 45ddffeb
	cmp      r0, #0                   ; 0226FA90 000050e3
	addeq    r0, r4, #0x384           ; 0226FA94 e10f8402
	streq    r0, [r7, #0x1c]          ; 0226FA98 1c008705
	beq      .loc_0226FBD0            ; 0226FA9C 4b00000a
.loc_0226FAA0:
	ldr      r0, [pc, #0x144]         ; 0226FAA0 44019fe5
	mov      r1, #2                   ; 0226FAA4 0210a0e3
	str      r1, [r7, #0x3c]          ; 0226FAA8 3c1087e5
	b        .loc_0226FA6C            ; 0226FAAC eeffffea
.loc_0226FAB0:
	bl       Sub_02111110             ; 0226FAB0 9685faeb
	; ptr 0x02274950
	ldr      r0, [pc, #0x134]         ; 0226FAB4 34019fe5
	bl       Sub_02111140             ; 0226FAB8 a085faeb
	mov      r0, #0x1e                ; 0226FABC 1e00a0e3
	bl       Thunk_02111190           ; 0226FAC0 b285faeb
	mov      r0, #0x74                ; 0226FAC4 7400a0e3
	bl       Sub_0226AE7C             ; 0226FAC8 ebecffeb
	str      r0, [sp]                 ; 0226FACC 00008de5
	mov      r0, r6                   ; 0226FAD0 0600a0e1
	mov      r1, r0                   ; 0226FAD4 0010a0e1
	mov      r2, r0                   ; 0226FAD8 0020a0e1
	mov      r3, r0                   ; 0226FADC 0030a0e1
	bl       Sub_021111B0             ; 0226FAE0 b285faeb
	b        .loc_0226F994            ; 0226FAE4 aaffffea
.loc_0226FAE8:
	bl       Sub_02111348             ; 0226FAE8 1686faeb
	cmp      r0, #0                   ; 0226FAEC 000050e3
	beq      .loc_0226FBD0            ; 0226FAF0 3600000a
	bl       Sub_0211129C             ; 0226FAF4 e885faeb
	bl       Sub_02111110             ; 0226FAF8 8485faeb
	; ptr 0x02274950
	ldr      r0, [pc, #0xec]          ; 0226FAFC ec009fe5
	bl       Sub_02111140             ; 0226FB00 8e85faeb
	mov      r0, r6                   ; 0226FB04 0600a0e1
	bl       SaveSub_021111A0         ; 0226FB08 a485faeb
	mov      r0, #0x2a                ; 0226FB0C 2a00a0e3
	bl       MsgGetStringBank7        ; 0226FB10 575afaeb
	str      r0, [sp]                 ; 0226FB14 00008de5
	mov      r0, r6                   ; 0226FB18 0600a0e1
	mov      r1, r6                   ; 0226FB1C 0610a0e1
	mov      r2, r6                   ; 0226FB20 0620a0e1
	mov      r3, #0x100               ; 0226FB24 013ca0e3
	bl       Sub_021111B0             ; 0226FB28 a085faeb
	b        .loc_0226F924            ; 0226FB2C 7cffffea
.loc_0226FB30:
	add      r8, sp, #0xc             ; 0226FB30 0c808de2
	mov      r5, #0x1a                ; 0226FB34 1a50a0e3
	mov      r0, r6                   ; 0226FB38 0600a0e1
	mov      r1, r8                   ; 0226FB3C 0810a0e1
	mov      r2, r5                   ; 0226FB40 0520a0e1
	bl       Memset_02007E90          ; 0226FB44 d160f6eb
	ldr      r0, [r7, #0x5c]          ; 0226FB48 5c0097e5
	bl       Sub_02266258             ; 0226FB4C c1d9ffeb
	mov      r3, r0                   ; 0226FB50 0030a0e1
	str      r1, [sp]                 ; 0226FB54 00108de5
	; string "%012lld"
	ldr      r2, [pc, #0x94]          ; 0226FB58 94209fe5
	mov      r1, r5                   ; 0226FB5C 0510a0e1
	mov      r0, r8                   ; 0226FB60 0800a0e1
	bl       Sub_020E9FC8             ; 0226FB64 17e9f9eb
	mov      r1, r8                   ; 0226FB68 0810a0e1
	mov      r0, r6                   ; 0226FB6C 0600a0e1
	bl       MsgNameSlotSet           ; 0226FB70 71d5f8eb
	mov      r0, #0x32                ; 0226FB74 3200a0e3
	bl       Sub_0226AE7C             ; 0226FB78 bfecffeb
	mov      r1, #0x3c                ; 0226FB7C 3c10a0e3
	bl       Sub_020EA074             ; 0226FB80 3be9f9eb
	mov      r5, r0                   ; 0226FB84 0050a0e1
	bl       Sub_02111110             ; 0226FB88 6085faeb
	; ptr 0x02274950
	ldr      r0, [pc, #0x5c]          ; 0226FB8C 5c009fe5
	bl       Sub_02111140             ; 0226FB90 6a85faeb
	ldr      r3, [pc, #0x5c]          ; 0226FB94 5c309fe5
	mov      r0, r6                   ; 0226FB98 0600a0e1
	mov      r1, r6                   ; 0226FB9C 0610a0e1
	mov      r2, r6                   ; 0226FBA0 0620a0e1
	str      r5, [sp]                 ; 0226FBA4 00508de5
	bl       Sub_021111B0             ; 0226FBA8 8085faeb
	mov      r0, r5                   ; 0226FBAC 0500a0e1
	bl       Sub_020EA0D8             ; 0226FBB0 48e9f9eb
	b        .loc_0226FA04            ; 0226FBB4 92ffffea
.loc_0226FBB8:
	bl       Sub_02111304             ; 0226FBB8 d185faeb
	cmp      r0, #0                   ; 0226FBBC 000050e3
	movne    r1, #1                   ; 0226FBC0 0110a013
	ldrne    r0, [pc, #0x20]          ; 0226FBC4 20009f15
	strne    r1, [r7, #0x3c]          ; 0226FBC8 3c108715
.loc_0226FBCC:
	strne    r0, [r7, #0x1c]          ; 0226FBCC 1c008715
.loc_0226FBD0:
	mov      r0, #1                   ; 0226FBD0 0100a0e3
	add      sp, sp, #0x80            ; 0226FBD4 80d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 0226FBD8 f081bde8
	.word    0x000C40B8          ; 0226FBDC
	.word    0x000C394C          ; 0226FBE0
	.word    0x000C3500          ; 0226FBE4
	.word    0x000C48EC          ; 0226FBE8
	.word    0x000DBBA0          ; 0226FBEC
	.word    0x02274950          ; 0226FBF0
	; ptr to string "%012lld"
	.word    0x0227594C          ; 0226FBF4
	.word    0x00000401          ; 0226FBF8


NetSub_0226FBFC::
; General logic (not yet identified)
; arm at 0x0226FBFC, 0xBC bytes
; calls: Sub_0226A0C4, Sub_02266B3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226FBFC 38402de9
	mov      r4, r0                   ; 0226FC00 0040a0e1
	ldr      r1, [r4, #0x1c]          ; 0226FC04 1c1094e5
	ldr      r5, [pc, #0xa4]          ; 0226FC08 a4509fe5
	cmp      r1, r5                   ; 0226FC0C 050051e1
	beq      .loc_0226FC24            ; 0226FC10 0300000a
	add      r0, r5, #0x64            ; 0226FC14 640085e2
	cmp      r1, r0                   ; 0226FC18 000051e1
	beq      .loc_0226FC44            ; 0226FC1C 0800000a
	b        .loc_0226FCAC            ; 0226FC20 210000ea
.loc_0226FC24:
	mov      r2, #0                   ; 0226FC24 0020a0e3
	sub      r3, r2, #1               ; 0226FC28 013042e2
	mov      r0, #3                   ; 0226FC2C 0300a0e3
	mov      r1, #1                   ; 0226FC30 0110a0e3
	bl       ScreenEffectStart        ; 0226FC34 ec26f8eb
	add      r0, r5, #0x64            ; 0226FC38 640085e2
	str      r0, [r4, #0x1c]          ; 0226FC3C 1c0084e5
	b        .loc_0226FCAC            ; 0226FC40 190000ea
.loc_0226FC44:
	mov      r0, #3                   ; 0226FC44 0300a0e3
	bl       ScreenEffectIsIdle       ; 0226FC48 3427f8eb
	cmp      r0, #0                   ; 0226FC4C 000050e3
	beq      .loc_0226FCAC            ; 0226FC50 1500000a
	bl       Sub_0226A0C4             ; 0226FC54 1ae9ffeb
	ldr      r0, [r4, #0x28]          ; 0226FC58 280094e5
	cmp      r0, #1                   ; 0226FC5C 010050e3
	bne      .loc_0226FC84            ; 0226FC60 0700001a
	ldr      r0, [r4, #0x3c]          ; 0226FC64 3c0094e5
	cmp      r0, #2                   ; 0226FC68 020050e3
	bne      .loc_0226FC9C            ; 0226FC6C 0a00001a
	mov      r0, #0                   ; 0226FC70 0000a0e3
	mov      r1, r0                   ; 0226FC74 0010a0e1
	sub      r2, r0, #1               ; 0226FC78 012040e2
	bl       Sub_02266B3C             ; 0226FC7C aedbffeb
	b        .loc_0226FC9C            ; 0226FC80 050000ea
.loc_0226FC84:
	mov      r0, #0                   ; 0226FC84 0000a0e3
	mov      r1, r0                   ; 0226FC88 0010a0e1
	sub      r2, r0, #1               ; 0226FC8C 012040e2
	bl       Sub_02266B3C             ; 0226FC90 a9dbffeb
	mov      r0, #1                   ; 0226FC94 0100a0e3
	str      r0, [r4, #0x3c]          ; 0226FC98 3c0084e5
.loc_0226FC9C:
	ldr      r0, [r4, #0x20]          ; 0226FC9C 200094e5
	bl       Sub_02106358             ; 0226FCA0 ac59faeb
	mov      r0, r4                   ; 0226FCA4 0400a0e1
	bl       TaskDelete               ; 0226FCA8 1a25f8eb
.loc_0226FCAC:
	mov      r0, #1                   ; 0226FCAC 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0226FCB0 3880bde8
	.word    0x000DBBA0          ; 0226FCB4


Sub_0226FCB8::
; Leaf function (calls nothing)
; arm at 0x0226FCB8, 0x70 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 0226FCB8 38402de9
	mov      r5, r0                   ; 0226FCBC 0050a0e1
	; func pointer
	ldr      r0, [pc, #0x54]          ; 0226FCC0 54009fe5
	; func pointer
	ldr      r1, [pc, #0x54]          ; 0226FCC4 54109fe5
	mov      r2, #0x200               ; 0226FCC8 022ca0e3
	bl       CacheMpu_02079040        ; 0226FCCC db24f8eb
	mov      r4, r0                   ; 0226FCD0 0040a0e1
	str      r5, [r4, #0x1c]          ; 0226FCD4 1c5084e5
	mov      r1, #0                   ; 0226FCD8 0010a0e3
	str      r1, [r5]                 ; 0226FCDC 001085e5
	str      r1, [r4, #0x20]          ; 0226FCE0 201084e5
	ldr      r0, [pc, #0x38]          ; 0226FCE4 38009fe5
	mov      r1, #0x2d8               ; 0226FCE8 b61fa0e3
	ldr      r0, [r0]                 ; 0226FCEC 000090e5
	mov      r2, #4                   ; 0226FCF0 0420a0e3
	bl       HeapAlloc                ; 0226FCF4 74e2f6eb
	movs     r5, r0                   ; 0226FCF8 0050b0e1
	beq      .loc_0226FD04            ; 0226FCFC 0000000a
	bl       AllocCountInc            ; 0226FD00 0429f8eb
.loc_0226FD04:
	str      r5, [r4, #0x28]          ; 0226FD04 285084e5
	mov      r0, #0                   ; 0226FD08 0000a0e3
	str      r0, [r4, #0x2c]          ; 0226FD0C 2c0084e5
	str      r0, [r4, #0x30]          ; 0226FD10 300084e5
	mov      r0, #1                   ; 0226FD14 0100a0e3
	pop      {r3, r4, r5, pc}         ; 0226FD18 3880bde8
	; func pointer -> NetStepBattle
	.word    0x0226FD28          ; 0226FD1C
	; func pointer -> Sub_02270114
	.word    0x02270114          ; 0226FD20
	.word    0x02173614          ; 0226FD24


NetStepBattle::
; References strings: "btl step=%d"
; Uses multiply instructions
; Contains a loop
; arm at 0x0226FD28, 0x3EC bytes, class: format
; calls: NetSub_0227059C, Sub_02266FA8, NetSub_02270FA8, NetSub_02271538, NetSub_02271F10
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, lr} ; 0226FD28 f8472de9
	sub      sp, sp, #0x144           ; 0226FD2C 51df4de2
	ldr      r4, [pc, #0x3c4]         ; 0226FD30 c4439fe5
	bl       TaskGetCurrent           ; 0226FD34 0125f8eb
	mov      r6, r0                   ; 0226FD38 0060a0e1
	mov      r7, #0                   ; 0226FD3C 0070a0e3
	mov      r5, #0x14                ; 0226FD40 1450a0e3
	ldr      r3, [r6, #0x20]          ; 0226FD44 203096e5
	; string "btl step=%d"
	ldr      r2, [pc, #0x3b0]         ; 0226FD48 b0239fe5
	mov      r0, r7                   ; 0226FD4C 0700a0e1
	mov      r1, r5                   ; 0226FD50 0510a0e1
	bl       Thunk_0207B40C           ; 0226FD54 ac2df8eb
	ldr      r0, [r6, #0x20]          ; 0226FD58 200096e5
	rsb      r1, r5, #0xc30           ; 0226FD5C c31e65e2
	cmp      r0, r1                   ; 0226FD60 010050e1
	bgt      .loc_0226FDD8            ; 0226FD64 1b0000ca
	bge      .loc_0226FF08            ; 0226FD68 660000aa
	rsb      r1, r5, #0x460           ; 0226FD6C 461e65e2
	cmp      r0, r1                   ; 0226FD70 010050e1
	bgt      .loc_0226FDA4            ; 0226FD74 0a0000ca
	bge      .loc_0226FE6C            ; 0226FD78 3b0000aa
	cmp      r0, #0                   ; 0226FD7C 000050e3
	bgt      .loc_0226FD94            ; 0226FD80 030000ca
	moveq    r0, #0x3e8               ; 0226FD84 fa0fa003
	add      sp, sp, #0x144           ; 0226FD88 51df8de2
	streq    r0, [r6, #0x20]          ; 0226FD8C 20008605
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FD90 f887bde8
.loc_0226FD94:
	cmp      r0, #0x3e8               ; 0226FD94 fa0f50e3
	beq      .loc_0226FE50            ; 0226FD98 2c00000a
	add      sp, sp, #0x144           ; 0226FD9C 51df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FDA0 f887bde8
.loc_0226FDA4:
	add      r1, r5, #0x820           ; 0226FDA4 821e85e2
	cmp      r0, r1                   ; 0226FDA8 010050e1
	bgt      .loc_0226FDC4            ; 0226FDAC 040000ca
	bge      .loc_0226FEBC            ; 0226FDB0 410000aa
	cmp      r0, #0x7d0               ; 0226FDB4 7d0e50e3
	beq      .loc_0226FE98            ; 0226FDB8 3600000a
	add      sp, sp, #0x144           ; 0226FDBC 51df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FDC0 f887bde8
.loc_0226FDC4:
	ldr      r4, [pc, #0x338]         ; 0226FDC4 38439fe5
	cmp      r0, r4                   ; 0226FDC8 040050e1
	beq      .loc_0226FEE8            ; 0226FDCC 4500000a
	add      sp, sp, #0x144           ; 0226FDD0 51df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FDD4 f887bde8
.loc_0226FDD8:
	rsb      r1, r5, #0x1400          ; 0226FDD8 051b65e2
	cmp      r0, r1                   ; 0226FDDC 010050e1
	bgt      .loc_0226FE1C            ; 0226FDE0 0d0000ca
	bge      .loc_02270050            ; 0226FDE4 990000aa
	add      r1, r5, #0xff0           ; 0226FDE8 ff1e85e2
	cmp      r0, r1                   ; 0226FDEC 010050e1
	bgt      .loc_0226FE08            ; 0226FDF0 040000ca
	bge      .loc_0226FF64            ; 0226FDF4 5a0000aa
	cmp      r0, #0xfa0               ; 0226FDF8 fa0e50e3
	beq      .loc_0226FF38            ; 0226FDFC 4d00000a
	add      sp, sp, #0x144           ; 0226FE00 51df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FE04 f887bde8
.loc_0226FE08:
	ldr      r1, [pc, #0x2f8]         ; 0226FE08 f8129fe5
	cmp      r0, r1                   ; 0226FE0C 010050e1
	beq      .loc_0226FF9C            ; 0226FE10 6100000a
	add      sp, sp, #0x144           ; 0226FE14 51df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FE18 f887bde8
.loc_0226FE1C:
	add      r1, r5, #0x17c0          ; 0226FE1C 5f1d85e2
	cmp      r0, r1                   ; 0226FE20 010050e1
	bgt      .loc_0226FE40            ; 0226FE24 050000ca
	bge      .loc_022700B4            ; 0226FE28 a10000aa
	ldr      r4, [pc, #0x2d8]         ; 0226FE2C d8429fe5
	cmp      r0, r4                   ; 0226FE30 040050e1
	beq      .loc_02270084            ; 0226FE34 9200000a
	add      sp, sp, #0x144           ; 0226FE38 51df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FE3C f887bde8
.loc_0226FE40:
	cmp      r0, r4                   ; 0226FE40 040050e1
	beq      .loc_022700E0            ; 0226FE44 a500000a
	add      sp, sp, #0x144           ; 0226FE48 51df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FE4C f887bde8
.loc_0226FE50:
	mov      r1, r7                   ; 0226FE50 0710a0e1
	add      r0, r6, #0x24            ; 0226FE54 240086e2
	bl       NetSub_0227059C          ; 0226FE58 cf0100eb
	rsb      r0, r5, #0x460           ; 0226FE5C 460e65e2
	add      sp, sp, #0x144           ; 0226FE60 51df8de2
	str      r0, [r6, #0x20]          ; 0226FE64 200086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FE68 f887bde8
.loc_0226FE6C:
	ldr      r0, [r6, #0x24]          ; 0226FE6C 240096e5
	cmp      r0, #0                   ; 0226FE70 000050e3
	addeq    sp, sp, #0x144           ; 0226FE74 51df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FE78 f887bd08
	bl       Sub_02266FA8             ; 0226FE7C 49dcffeb
	cmp      r0, #0                   ; 0226FE80 000050e3
	strne    r4, [r6, #0x20]          ; 0226FE84 20408615
	moveq    r0, #0x7d0               ; 0226FE88 7d0ea003
	add      sp, sp, #0x144           ; 0226FE8C 51df8de2
	streq    r0, [r6, #0x20]          ; 0226FE90 20008605
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FE94 f887bde8
.loc_0226FE98:
	ldr      r0, [r6, #0x28]          ; 0226FE98 280096e5
	mov      r1, r7                   ; 0226FE9C 0710a0e1
	mov      r2, #0x2d8               ; 0226FEA0 b62fa0e3
	bl       MiCpuFill8               ; 0226FEA4 3760f6eb
	bl       Sub_020FDB40             ; 0226FEA8 2437faeb
	add      r0, r5, #0x820           ; 0226FEAC 820e85e2
	add      sp, sp, #0x144           ; 0226FEB0 51df8de2
	str      r0, [r6, #0x20]          ; 0226FEB4 200086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FEB8 f887bde8
.loc_0226FEBC:
	bl       Sub_020FDB88             ; 0226FEBC 3137faeb
	cmp      r0, #0                   ; 0226FEC0 000050e3
	addeq    sp, sp, #0x144           ; 0226FEC4 51df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FEC8 f887bd08
	bl       Sub_02266FA8             ; 0226FECC 35dcffeb
	cmp      r0, #0                   ; 0226FED0 000050e3
	ldreq    r0, [pc, #0x228]         ; 0226FED4 28029f05
	strne    r4, [r6, #0x20]          ; 0226FED8 20408615
	add      sp, sp, #0x144           ; 0226FEDC 51df8de2
	streq    r0, [r6, #0x20]          ; 0226FEE0 20008605
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FEE4 f887bde8
.loc_0226FEE8:
	ldr      r1, [r6, #0x28]          ; 0226FEE8 281096e5
	add      r0, r6, #0x24            ; 0226FEEC 240086e2
	add      r2, r1, #0x16c           ; 0226FEF0 5b2f81e2
	bl       NetSub_02270FA8          ; 0226FEF4 2b0400eb
	add      r0, r4, #0x64            ; 0226FEF8 640084e2
	add      sp, sp, #0x144           ; 0226FEFC 51df8de2
	str      r0, [r6, #0x20]          ; 0226FF00 200086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FF04 f887bde8
.loc_0226FF08:
	ldr      r1, [r6, #0x24]          ; 0226FF08 241096e5
	sub      r0, r5, #0x15            ; 0226FF0C 150045e2
	cmp      r1, r0                   ; 0226FF10 000051e1
	addeq    sp, sp, #0x144           ; 0226FF14 51df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FF18 f887bd08
	bl       Sub_02266FA8             ; 0226FF1C 21dcffeb
	cmp      r0, #0                   ; 0226FF20 000050e3
	strne    r4, [r6, #0x20]          ; 0226FF24 20408615
	moveq    r0, #0xfa0               ; 0226FF28 fa0ea003
	add      sp, sp, #0x144           ; 0226FF2C 51df8de2
	streq    r0, [r6, #0x20]          ; 0226FF30 20008605
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FF34 f887bde8
.loc_0226FF38:
	ldr      r2, [r6, #0x28]          ; 0226FF38 282096e5
	add      r0, r6, #0x24            ; 0226FF3C 240086e2
	add      r1, r2, #0x6b            ; 0226FF40 6b1082e2
	add      r2, r2, #0xd7            ; 0226FF44 d72082e2
	add      r1, r1, #0x100           ; 0226FF48 011c81e2
	add      r2, r2, #0x200           ; 0226FF4C 022c82e2
	bl       NetSub_02271538          ; 0226FF50 780500eb
	add      r0, r5, #0xff0           ; 0226FF54 ff0e85e2
	add      sp, sp, #0x144           ; 0226FF58 51df8de2
	str      r0, [r6, #0x20]          ; 0226FF5C 200086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FF60 f887bde8
.loc_0226FF64:
	ldr      r0, [r6, #0x24]          ; 0226FF64 240096e5
	cmp      r0, #0                   ; 0226FF68 000050e3
	addeq    sp, sp, #0x144           ; 0226FF6C 51df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FF70 f887bd08
	bl       Sub_02266FA8             ; 0226FF74 0bdcffeb
	cmp      r0, #0                   ; 0226FF78 000050e3
	addne    sp, sp, #0x144           ; 0226FF7C 51df8d12
	strne    r4, [r6, #0x20]          ; 0226FF80 20408615
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FF84 f887bd18
	bl       Sub_0208C0BC             ; 0226FF88 4b70f8eb
	ldr      r0, [pc, #0x174]         ; 0226FF8C 74019fe5
	add      sp, sp, #0x144           ; 0226FF90 51df8de2
	str      r0, [r6, #0x20]          ; 0226FF94 200086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0226FF98 f887bde8
.loc_0226FF9C:
	mov      sl, #0x34                ; 0226FF9C 34a0a0e3
	add      r5, sp, #0               ; 0226FFA0 00508de2
	mov      sb, #0x78                ; 0226FFA4 7890a0e3
	mov      r4, sl                   ; 0226FFA8 0a40a0e1
.loc_0226FFAC:
	ldr      r3, [r6, #0x28]          ; 0226FFAC 283096e5
	mul      r8, r7, sb               ; 0226FFB0 970908e0
	add      r0, r3, r7               ; 0226FFB4 070083e0
	add      r1, r0, #0x100           ; 0226FFB8 011c80e2
	mla      r0, r7, sl, r5           ; 0226FFBC 975a20e0
	ldrsb    r2, [r1, #0x68]          ; 0226FFC0 d826d1e1
	add      r1, r3, r8               ; 0226FFC4 081083e0
	bl       Sub_020CBCB0             ; 0226FFC8 386ff9eb
	ldr      r3, [r6, #0x28]          ; 0226FFCC 283096e5
	add      r2, r7, #3               ; 0226FFD0 032087e2
	add      r0, r3, r7               ; 0226FFD4 070083e0
	add      r1, r0, #0x200           ; 0226FFD8 021c80e2
	add      r3, r3, #0x16c           ; 0226FFDC 5b3f83e2
	mla      r0, r2, r4, r5           ; 0226FFE0 925420e0
	ldrsb    r2, [r1, #0xd4]          ; 0226FFE4 d42dd1e1
	add      r1, r3, r8               ; 0226FFE8 081083e0
	bl       Sub_020CBCB0             ; 0226FFEC 2f6ff9eb
	add      r7, r7, #1               ; 0226FFF0 017087e2
	cmp      r7, #3                   ; 0226FFF4 030057e3
	blt      .loc_0226FFAC            ; 0226FFF8 ebffffba
	mov      r2, #0xe                 ; 0226FFFC 0e20a0e3
	add      r1, sp, #0x100           ; 02270000 011c8de2
	mov      r0, #0x29                ; 02270004 2900a0e3
	strh     r2, [r1, #0x3a]          ; 02270008 ba23c1e1
	strh     r0, [r1, #0x3c]          ; 0227000C bc03c1e1
	ldr      r2, [r6, #0x28]          ; 02270010 282096e5
	mov      r0, #2                   ; 02270014 0200a0e3
	add      r2, r2, #0x100           ; 02270018 012c82e2
	ldrsb    r2, [r2, #0x6b]          ; 0227001C db26d2e1
	strh     r2, [r1, #0x3e]          ; 02270020 be23c1e1
	ldr      r2, [r6, #0x28]          ; 02270024 282096e5
	add      r2, r2, #0x200           ; 02270028 022c82e2
	ldrsb    r2, [r2, #0xd7]          ; 0227002C d72dd2e1
	strh     r2, [r1, #0x40]          ; 02270030 b024c1e1
	bl       OverlayLoad              ; 02270034 776af8eb
	mov      r0, r5                   ; 02270038 0500a0e1
	bl       #0x2254f74               ; 0227003C cc93ffeb
	ldr      r0, [pc, #0xc8]          ; 02270040 c8009fe5
	add      sp, sp, #0x144           ; 02270044 51df8de2
	str      r0, [r6, #0x20]          ; 02270048 200086e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0227004C f887bde8
.loc_02270050:
	bl       #0x2254e50               ; 02270050 7e93ffeb
	cmp      r0, #0                   ; 02270054 000050e3
	addne    sp, sp, #0x144           ; 02270058 51df8d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 0227005C f887bd18
	mov      r0, r7                   ; 02270060 0700a0e1
	bl       MusicPlay                ; 02270064 dd6ff8eb
	bl       Sub_02266FA8             ; 02270068 cedbffeb
	cmp      r0, #0                   ; 0227006C 000050e3
	ldreq    r0, [pc, #0x94]          ; 02270070 94009f05
	strne    r4, [r6, #0x20]          ; 02270074 20408615
	add      sp, sp, #0x144           ; 02270078 51df8de2
	streq    r0, [r6, #0x20]          ; 0227007C 20008605
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 02270080 f887bde8
.loc_02270084:
	add      r0, r6, #0x24            ; 02270084 240086e2
	add      r1, r6, #0x2c            ; 02270088 2c1086e2
	add      r2, r6, #0x30            ; 0227008C 302086e2
	bl       NetSub_02271F10          ; 02270090 9e0700eb
	bl       Sub_02266FA8             ; 02270094 c3dbffeb
	cmp      r0, #0                   ; 02270098 000050e3
	addne    r0, r4, #0x3e8           ; 0227009C fa0f8412
	strne    r0, [r6, #0x20]          ; 022700A0 20008615
	addeq    r0, r4, #0x64            ; 022700A4 64008402
	add      sp, sp, #0x144           ; 022700A8 51df8de2
	streq    r0, [r6, #0x20]          ; 022700AC 20008605
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 022700B0 f887bde8
.loc_022700B4:
	ldr      r1, [r6, #0x24]          ; 022700B4 241096e5
	sub      r0, r5, #0x15            ; 022700B8 150045e2
	cmp      r1, r0                   ; 022700BC 000051e1
	addeq    sp, sp, #0x144           ; 022700C0 51df8d02
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 022700C4 f887bd08
	cmp      r1, #0                   ; 022700C8 000051e3
	moveq    r0, #0x7d0               ; 022700CC 7d0ea003
	streq    r0, [r6, #0x20]          ; 022700D0 20008605
	add      sp, sp, #0x144           ; 022700D4 51df8de2
	strne    r4, [r6, #0x20]          ; 022700D8 20408615
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 022700DC f887bde8
.loc_022700E0:
	ldr      r1, [r6, #0x1c]          ; 022700E0 1c1096e5
	mov      r2, #1                   ; 022700E4 0120a0e3
	mov      r0, r6                   ; 022700E8 0600a0e1
	str      r2, [r1]                 ; 022700EC 002081e5
	bl       TaskDelete               ; 022700F0 0824f8eb
	add      sp, sp, #0x144           ; 022700F4 51df8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, pc} ; 022700F8 f887bde8
	.word    0x00001B58          ; 022700FC
	; ptr to string "btl step=%d"
	.word    0x02275954          ; 02270100
	.word    0x00000BB8          ; 02270104
	.word    0x00001388          ; 02270108
	.word    0x00001770          ; 0227010C
	.word    0x000013EC          ; 02270110


Sub_02270114::
; Leaf function (calls nothing)
; arm at 0x02270114, 0x30 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02270114 10402de9
	bl       TaskGetCurrent           ; 02270118 0824f8eb
	ldr      r4, [r0, #0x28]          ; 0227011C 284090e5
	cmp      r4, #0                   ; 02270120 000054e3
	beq      .loc_0227012C            ; 02270124 0000000a
	bl       AllocCountDec            ; 02270128 0028f8eb
.loc_0227012C:
	ldr      r0, [pc, #0xc]           ; 0227012C 0c009fe5
	mov      r1, r4                   ; 02270130 0410a0e1
	ldr      r0, [r0]                 ; 02270134 000090e5
	bl       HeapFree                 ; 02270138 6fe1f6eb
	pop      {r4, pc}                 ; 0227013C 1080bde8
	.word    0x02173614          ; 02270140


Sub_02270144::
; Leaf function (calls nothing)
; arm at 0x02270144, 0x38 bytes
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02270144 38402de9
	mov      r5, r0                   ; 02270148 0050a0e1
	mov      r4, r1                   ; 0227014C 0140a0e1
	; func pointer
	ldr      r0, [pc, #0x20]          ; 02270150 20009fe5
	mov      r1, #0x200               ; 02270154 021ca0e3
	bl       TaskCreate               ; 02270158 b323f8eb
	str      r5, [r0, #0x1c]          ; 0227015C 1c5080e5
	mov      r1, #0                   ; 02270160 0010a0e3
	str      r1, [r5]                 ; 02270164 001085e5
	str      r1, [r0, #0x20]          ; 02270168 201080e5
	str      r4, [r0, #0x28]          ; 0227016C 284080e5
	mov      r0, #1                   ; 02270170 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02270174 3880bde8
	; func pointer -> NetStepMatch
	.word    0x0227017C          ; 02270178

