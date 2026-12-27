; wifi_net/wifi_net_02031D48.s  0x02031D48-0x02036414  (wifi_net)
; Nintendo WiFi / networking library code (identified by HTTP/UDP/DWC strings). Categories are heuristic.

	.text


Gamespy_02031D48::
; References strings: "%s.ms%d.gs.nintendowifi.net"
; arm at 0x02031D48, 0x134 bytes, class: wifi_net
; calls: GamespySub_02031CF4, Sub_0201EA14, Sub_02004F4C, Sub_020354B4, Sub_02073814, Sub_02035304, Sub_02035398, Sub_02035318
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02031D48 70402de9
	sub      sp, sp, #0x88            ; 02031D4C 88d04de2
	mov      r4, r0                   ; 02031D50 0040a0e1
	add      r0, r4, #0xc             ; 02031D54 0c0084e2
	mov      r1, #0x14                ; 02031D58 1410a0e3
	bl       GamespySub_02031CF4      ; 02031D5C e4ffffeb
	ldr      r1, [pc, #0x108]         ; 02031D60 08119fe5
	mov      r3, r0                   ; 02031D64 0030a0e1
	ldr      r1, [r1]                 ; 02031D68 001091e5
	add      r0, sp, #8               ; 02031D6C 08008de2
	cmp      r1, #0                   ; 02031D70 000051e3
	beq      .loc_02031D80            ; 02031D74 0100000a
	bl       Sub_0201EA14             ; 02031D78 25b3ffeb
	b        .loc_02031D8C            ; 02031D7C 020000ea
.loc_02031D80:
	; string "%s.ms%d.gs.nintendowifi.net"
	ldr      r1, [pc, #0xec]          ; 02031D80 ec109fe5
	add      r2, r4, #0xc             ; 02031D84 0c2084e2
	bl       Sub_02004F4C             ; 02031D88 6f4cffeb
.loc_02031D8C:
	add      r5, sp, #8               ; 02031D8C 08508de2
	ldr      r1, [pc, #0xe0]          ; 02031D90 e0109fe5
	mov      r6, #2                   ; 02031D94 0260a0e3
	mov      r0, r5                   ; 02031D98 0500a0e1
	strb     r6, [sp, #1]             ; 02031D9C 0160cde5
	strh     r1, [sp, #2]             ; 02031DA0 b210cde1
	bl       Sub_020354B4             ; 02031DA4 c20d00eb
	sub      r1, r6, #3               ; 02031DA8 031046e2
	str      r0, [sp, #4]             ; 02031DAC 04008de5
	cmp      r0, r1                   ; 02031DB0 010050e1
	bne      .loc_02031DFC            ; 02031DB4 1000001a
	mov      r0, r5                   ; 02031DB8 0500a0e1
	bl       Sub_02073814             ; 02031DBC 940601eb
	cmp      r0, #0                   ; 02031DC0 000050e3
	addeq    sp, sp, #0x88            ; 02031DC4 88d08d02
	moveq    r0, r6                   ; 02031DC8 0600a001
	popeq    {r4, r5, r6, pc}         ; 02031DCC 7080bd08
	ldr      r0, [r0, #0xc]           ; 02031DD0 0c0090e5
	add      r3, sp, #4               ; 02031DD4 04308de2
	ldr      r2, [r0]                 ; 02031DD8 002090e5
	ldrb     r1, [r2]                 ; 02031DDC 0010d2e5
	ldrb     r0, [r2, #1]             ; 02031DE0 0100d2e5
	strb     r1, [r3]                 ; 02031DE4 0010c3e5
	strb     r0, [r3, #1]             ; 02031DE8 0100c3e5
	ldrb     r1, [r2, #2]             ; 02031DEC 0210d2e5
	ldrb     r0, [r2, #3]             ; 02031DF0 0300d2e5
	strb     r1, [r3, #2]             ; 02031DF4 0210c3e5
	strb     r0, [r3, #3]             ; 02031DF8 0300c3e5
.loc_02031DFC:
	ldr      r0, [r4, #0x6b4]         ; 02031DFC b40694e5
	mvn      r5, #0                   ; 02031E00 0050e0e3
	cmp      r0, r5                   ; 02031E04 050050e1
	bne      .loc_02031E34            ; 02031E08 0900001a
	mov      r6, #1                   ; 02031E0C 0160a0e3
	mov      r1, r6                   ; 02031E10 0610a0e1
	mov      r0, #2                   ; 02031E14 0200a0e3
	mov      r2, #0                   ; 02031E18 0020a0e3
	bl       Sub_02035304             ; 02031E1C 380d00eb
	cmp      r0, r5                   ; 02031E20 050050e1
	str      r0, [r4, #0x6b4]         ; 02031E24 b40684e5
	addeq    sp, sp, #0x88            ; 02031E28 88d08d02
	moveq    r0, r6                   ; 02031E2C 0600a001
	popeq    {r4, r5, r6, pc}         ; 02031E30 7080bd08
.loc_02031E34:
	mov      r5, #8                   ; 02031E34 0850a0e3
	add      r1, sp, #0               ; 02031E38 00108de2
	mov      r2, r5                   ; 02031E3C 0520a0e1
	bl       Sub_02035398             ; 02031E40 540d00eb
	cmp      r0, #0                   ; 02031E44 000050e3
	addeq    sp, sp, #0x88            ; 02031E48 88d08d02
	moveq    r0, #0                   ; 02031E4C 0000a003
	popeq    {r4, r5, r6, pc}         ; 02031E50 7080bd08
	ldr      r0, [r4, #0x6b4]         ; 02031E54 b40694e5
	bl       Sub_02035318             ; 02031E58 2e0d00eb
	sub      r0, r5, #9               ; 02031E5C 090045e2
	str      r0, [r4, #0x6b4]         ; 02031E60 b40684e5
	mov      r0, #3                   ; 02031E64 0300a0e3
	add      sp, sp, #0x88            ; 02031E68 88d08de2
	pop      {r4, r5, r6, pc}         ; 02031E6C 7080bde8
	.word    0x021641E4          ; 02031E70
	; ptr to string "%s.ms%d.gs.nintendowifi.net"
	.word    0x0214C298          ; 02031E74
	.word    0x0000EE70          ; 02031E78


Sub_02031E7C::
; General logic (not yet identified)
; arm at 0x02031E7C, 0x50 bytes
; calls: Strlen, Memcpy_0201C5C0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02031E7C f8402de9
	movs     r7, r1                   ; 02031E80 0170b0e1
	; ptr 0x0214C294
	ldreq    r7, [pc, #0x3c]          ; 02031E84 3c709f05
	mov      r4, r0                   ; 02031E88 0040a0e1
	mov      r0, r7                   ; 02031E8C 0700a0e1
	mov      r6, r2                   ; 02031E90 0260a0e1
	bl       Strlen                   ; 02031E94 d7b2ffeb
	add      r5, r0, #1               ; 02031E98 015080e2
	ldr      r0, [r4]                 ; 02031E9C 000094e5
	mov      r1, r7                   ; 02031EA0 0710a0e1
	mov      r2, r5                   ; 02031EA4 0520a0e1
	bl       Memcpy_0201C5C0          ; 02031EA8 c4a9ffeb
	ldr      r0, [r6]                 ; 02031EAC 000096e5
	add      r0, r0, r5               ; 02031EB0 050080e0
	str      r0, [r6]                 ; 02031EB4 000086e5
	ldr      r0, [r4]                 ; 02031EB8 000094e5
	add      r0, r0, r5               ; 02031EBC 050080e0
	str      r0, [r4]                 ; 02031EC0 000084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02031EC4 f880bde8
	.word    0x0214C294          ; 02031EC8


Sub_02031ECC::
; Leaf function (calls nothing)
; arm at 0x02031ECC, 0x24 bytes
; called from 1 known site(s)
	.arm
	ldr      r3, [r0]                 ; 02031ECC 003090e5
	strb     r1, [r3]                 ; 02031ED0 0010c3e5
	ldr      r1, [r2]                 ; 02031ED4 001092e5
	add      r1, r1, #1               ; 02031ED8 011081e2
	str      r1, [r2]                 ; 02031EDC 001082e5
	ldr      r1, [r0]                 ; 02031EE0 001090e5
	add      r1, r1, #1               ; 02031EE4 011081e2
	str      r1, [r0]                 ; 02031EE8 001080e5
	bx       lr                       ; 02031EEC 1eff2fe1


Sub_02031EF0::
; General logic (not yet identified)
; arm at 0x02031EF0, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02031EF0 0f002de9


Sub_02031EF4::
; Leaf function (calls nothing)
; arm at 0x02031EF4, 0x50 bytes
; called from 0 known site(s)
	.arm
	push     {r4, lr}                 ; 02031EF4 10402de9
	add      lr, sp, #0xc             ; 02031EF8 0ce08de2
	ldrb     ip, [lr]                 ; 02031EFC 00c0dee5
	ldr      r4, [r0]                 ; 02031F00 004090e5
	ldrb     r1, [lr, #1]             ; 02031F04 0110dee5
	strb     ip, [r4]                 ; 02031F08 00c0c4e5
	ldrb     r3, [lr, #2]             ; 02031F0C 0230dee5
	strb     r1, [r4, #1]             ; 02031F10 0110c4e5
	ldrb     r1, [lr, #3]             ; 02031F14 0310dee5
	strb     r3, [r4, #2]             ; 02031F18 0230c4e5
	strb     r1, [r4, #3]             ; 02031F1C 0310c4e5
	ldr      r1, [r2]                 ; 02031F20 001092e5
	add      r1, r1, #4               ; 02031F24 041081e2
	str      r1, [r2]                 ; 02031F28 001082e5
	ldr      r1, [r0]                 ; 02031F2C 001090e5
	add      r1, r1, #4               ; 02031F30 041081e2
	str      r1, [r0]                 ; 02031F34 001080e5
	pop      {r4, lr}                 ; 02031F38 1040bde8
	add      sp, sp, #0x10            ; 02031F3C 10d08de2
	bx       lr                       ; 02031F40 1eff2fe1


Sub_02031F44::
; General logic (not yet identified)
; arm at 0x02031F44, 0x58 bytes
; calls: Sub_02031EF0
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02031F44 10402de9
	lsr      ip, r1, #0x18            ; 02031F48 21cca0e1
	lsr      r3, r1, #8               ; 02031F4C 2134a0e1
	lsl      lr, r1, #8               ; 02031F50 01e4a0e1
	lsl      r4, r1, #0x18            ; 02031F54 014ca0e1
	and      ip, ip, #0xff            ; 02031F58 ffc00ce2
	and      r1, r3, #0xff00          ; 02031F5C ff1c03e2
	and      r3, lr, #0xff0000        ; 02031F60 ff380ee2
	orr      r1, ip, r1               ; 02031F64 01108ce1
	and      r4, r4, #0xff000000      ; 02031F68 ff4404e2
	orr      r1, r3, r1               ; 02031F6C 011083e1
	orr      r4, r4, r1               ; 02031F70 014084e1
	lsl      r1, r4, #0x18            ; 02031F74 041ca0e1
	orr      r3, r1, #0               ; 02031F78 003081e3
	and      r1, r4, #0xff00          ; 02031F7C ff1c04e2
	orr      r3, r3, r1, lsl #8       ; 02031F80 013483e1
	and      r1, r4, #0xff0000        ; 02031F84 ff1804e2
	orr      r3, r3, r1, lsr #8       ; 02031F88 213483e1
	and      r1, r4, #0xff000000      ; 02031F8C ff1404e2
	orr      r1, r3, r1, lsr #24      ; 02031F90 211c83e1
	bl       Sub_02031EF0             ; 02031F94 d5ffffeb
	pop      {r4, pc}                 ; 02031F98 1080bde8


Sub_02031F9C::
; General logic (not yet identified)
; arm at 0x02031F9C, 0x34 bytes
; calls: Memcpy_0201C5C0
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02031F9C 70402de9
	mov      r6, r0                   ; 02031FA0 0060a0e1
	ldr      r0, [r6]                 ; 02031FA4 000096e5
	mov      r4, r3                   ; 02031FA8 0340a0e1
	mov      r5, r2                   ; 02031FAC 0250a0e1
	bl       Memcpy_0201C5C0          ; 02031FB0 82a9ffeb
	ldr      r0, [r4]                 ; 02031FB4 000094e5
	add      r0, r0, r5               ; 02031FB8 050080e0
	str      r0, [r4]                 ; 02031FBC 000084e5
	ldr      r0, [r6]                 ; 02031FC0 000096e5
	add      r0, r0, r5               ; 02031FC4 050080e0
	str      r0, [r6]                 ; 02031FC8 000086e5
	pop      {r4, r5, r6, pc}         ; 02031FCC 7080bde8


Sub_02031FD0::
; Uses multiply instructions
; Contains a loop
; arm at 0x02031FD0, 0xEC bytes
; calls: Sub_0201E910
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02031FD0 f84f2de9
	mov      sl, r0                   ; 02031FD4 00a0a0e1
	bl       Sub_0201E910             ; 02031FD8 4cb2ffeb
	ldr      r5, [pc, #0xd4]          ; 02031FDC d4509fe5
	mov      r8, #0                   ; 02031FE0 0080a0e3
	smull    r2, r4, r5, r0           ; 02031FE4 9520c4e0
	lsr      r1, r0, #0x1f            ; 02031FE8 a01fa0e1
	add      r4, r1, r4, asr #4       ; 02031FEC 444281e0
	mov      r3, #0x5d                ; 02031FF0 5d30a0e3
	smull    r1, r2, r3, r4           ; 02031FF4 9314c2e0
	sub      r4, r0, r1               ; 02031FF8 014040e0
	add      r0, r4, #0x21            ; 02031FFC 210084e2
	mov      r7, #1                   ; 02032000 0170a0e3
	strb     r0, [sl, #0x74]          ; 02032004 7400cae5
	mov      fp, r8                   ; 02032008 08b0a0e1
	mov      r6, r7                   ; 0203200C 0760a0e1
	mov      r4, r3                   ; 02032010 0340a0e1
.loc_02032014:
	add      sb, sl, r7               ; 02032014 07908ae0
	ldrsb    r3, [sb, #0x73]          ; 02032018 d337d9e1
	ldrsb    r0, [sl, #0x74]          ; 0203201C d407dae1
	mov      r1, r6                   ; 02032020 0610a0e1
	mov      r2, #1                   ; 02032024 0120a0e3
	cmp      r3, r0                   ; 02032028 000053e1
	eor      r3, r7, r3               ; 0203202C 033027e0
	and      r3, r3, #1               ; 02032030 013003e2
	movge    r1, fp                   ; 02032034 0b10a0a1
	cmp      r0, #0x4f                ; 02032038 4f0050e3
	and      r0, r0, #1               ; 0203203C 010000e2
	eor      r3, r8, r3               ; 02032040 033028e0
	movge    r2, #0                   ; 02032044 0020a0a3
	eor      r0, r0, r3               ; 02032048 030020e0
	eor      r0, r0, r2               ; 0203204C 020020e0
	eor      r8, r0, r1               ; 02032050 018020e0
	bl       Sub_0201E910             ; 02032054 2db2ffeb
	smull    r2, r3, r5, r0           ; 02032058 9520c3e0
	lsr      r1, r0, #0x1f            ; 0203205C a01fa0e1
	add      r3, r1, r3, asr #4       ; 02032060 433281e0
	smull    r1, r2, r4, r3           ; 02032064 9413c2e0
	sub      r3, r0, r1               ; 02032068 013040e0
	add      r0, r3, #0x21            ; 0203206C 210083e2
	cmp      r8, #0                   ; 02032070 000058e3
	strb     r0, [sb, #0x74]          ; 02032074 7400c9e5
	beq      .loc_02032088            ; 02032078 0200000a
	ldrsb    r0, [sb, #0x74]          ; 0203207C d407d9e1
	tst      r0, #1                   ; 02032080 010010e3
	beq      .loc_0203209C            ; 02032084 0400000a
.loc_02032088:
	cmp      r8, #0                   ; 02032088 000058e3
	ldrsbeq  r0, [sb, #0x74]          ; 0203208C d407d901
	andeq    r0, r0, #1               ; 02032090 01000002
	cmpeq    r0, #1                   ; 02032094 01005003
	bne      .loc_020320A8            ; 02032098 0200001a
.loc_0203209C:
	ldrsb    r0, [sb, #0x74]          ; 0203209C d407d9e1
	add      r0, r0, #1               ; 020320A0 010080e2
	strb     r0, [sb, #0x74]          ; 020320A4 7400c9e5
.loc_020320A8:
	add      r7, r7, #1               ; 020320A8 017087e2
	cmp      r7, #8                   ; 020320AC 080057e3
	blt      .loc_02032014            ; 020320B0 d7ffffba
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020320B4 f88fbde8
	.word    0x2C0B02C1          ; 020320B8


Sub_020320BC::
; Contains a loop
; arm at 0x020320BC, 0xA4 bytes
; calls: Sub_02035420, Sub_02032448, Sub_02032160, Sub_02031C3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020320BC f84f2de9
	mov      sl, r0                   ; 020320C0 00a0a0e1
	mov      sb, r1                   ; 020320C4 0190a0e1
	mov      r8, r2                   ; 020320C8 0280a0e1
	mov      r7, #1                   ; 020320CC 0170a0e3
	mov      fp, #2                   ; 020320D0 02b0a0e3
	mov      r5, #0                   ; 020320D4 0050a0e3
.loc_020320D8:
	ldr      r0, [sl, #0x6b4]         ; 020320D8 b4069ae5
	mov      r1, sb                   ; 020320DC 0910a0e1
	mov      r2, r8                   ; 020320E0 0820a0e1
	mov      r3, r5                   ; 020320E4 0530a0e1
	sub      r7, r7, #1               ; 020320E8 017047e2
	bl       Sub_02035420             ; 020320EC cb0c00eb
	mov      r6, r0                   ; 020320F0 0060a0e1
	cmp      r6, #0                   ; 020320F4 000056e3
	bgt      .loc_02032150            ; 020320F8 140000ca
	cmp      r7, #0                   ; 020320FC 000057e3
	blt      .loc_02032150            ; 02032100 120000ba
	ldr      r0, [sl, #0x80]          ; 02032104 80009ae5
	cmp      r0, #0                   ; 02032108 000050e3
	bgt      .loc_02032150            ; 0203210C 0f0000ca
	mov      r0, sl                   ; 02032110 0a00a0e1
	bl       Sub_02032448             ; 02032114 cb0000eb
	mov      r0, sl                   ; 02032118 0a00a0e1
	mov      r1, r5                   ; 0203211C 0510a0e1
	mov      r2, r5                   ; 02032120 0520a0e1
	mov      r3, fp                   ; 02032124 0b30a0e1
	str      r5, [sp]                 ; 02032128 00508de5
	bl       Sub_02032160             ; 0203212C 0b0000eb
	movs     r4, r0                   ; 02032130 0040b0e1
	beq      .loc_02032148            ; 02032134 0300000a
	mov      r0, sl                   ; 02032138 0a00a0e1
	bl       Sub_02031C3C             ; 0203213C befeffeb
	mov      r0, r4                   ; 02032140 0400a0e1
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02032144 f88fbde8
.loc_02032148:
	cmp      r7, #0                   ; 02032148 000057e3
	bge      .loc_020320D8            ; 0203214C e1ffffaa
.loc_02032150:
	mov      r0, #3                   ; 02032150 0300a0e3
	cmp      r6, #0                   ; 02032154 000056e3
	movgt    r0, #0                   ; 02032158 0000a0c3
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203215C f88fbde8


Sub_02032160::
; General logic (not yet identified)
; arm at 0x02032160, 0x240 bytes
; calls: Strlen, Gamespy_02031D48, Sub_02031FD0, Sub_02031ECC, Sub_02031F44, Sub_02031E7C, Sub_02031F9C, Sub_02031EF0 ...
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02032160 f0432de9
	sub      sp, sp, #0x30c           ; 02032164 c3df4de2
	movs     r8, r1                   ; 02032168 0180b0e1
	; ptr 0x0214C294
	ldreq    r8, [pc, #0x228]         ; 0203216C 28829f05
	mov      r7, r2                   ; 02032170 0270a0e1
	mov      sb, r0                   ; 02032174 0090a0e1
	cmp      r7, #0                   ; 02032178 000057e3
	; ptr 0x0214C294
	ldreq    r7, [pc, #0x218]         ; 0203217C 18729f05
	mov      r0, r8                   ; 02032180 0800a0e1
	mov      r6, r3                   ; 02032184 0360a0e1
	bl       Strlen                   ; 02032188 1ab2ffeb
	cmp      r0, #0x100               ; 0203218C 010c50e3
	addhi    sp, sp, #0x30c           ; 02032190 c3df8d82
	movhi    r0, #6                   ; 02032194 0600a083
	pophi    {r4, r5, r6, r7, r8, sb, pc} ; 02032198 f083bd88
	mov      r0, r7                   ; 0203219C 0700a0e1
	bl       Strlen                   ; 020321A0 14b2ffeb
	cmp      r0, #0x100               ; 020321A4 010c50e3
	addhi    sp, sp, #0x30c           ; 020321A8 c3df8d82
	movhi    r0, #6                   ; 020321AC 0600a083
	pophi    {r4, r5, r6, r7, r8, sb, pc} ; 020321B0 f083bd88
	mov      r0, sb                   ; 020321B4 0900a0e1
	bl       Gamespy_02031D48         ; 020321B8 e2feffeb
	cmp      r0, #0                   ; 020321BC 000050e3
	addne    sp, sp, #0x30c           ; 020321C0 c3df8d12
	popne    {r4, r5, r6, r7, r8, sb, pc} ; 020321C4 f083bd18
	mov      r0, sb                   ; 020321C8 0900a0e1
	str      r6, [sb, #0x7c8]         ; 020321CC c86789e5
	bl       Sub_02031FD0             ; 020321D0 7effffeb
	add      r5, sp, #4               ; 020321D4 04508de2
	add      r4, sp, #8               ; 020321D8 08408de2
	mov      r1, #2                   ; 020321DC 0210a0e3
	add      r3, sp, #0xe             ; 020321E0 0e308de2
	str      r1, [sp, #8]             ; 020321E4 08108de5
	mov      r0, r5                   ; 020321E8 0500a0e1
	mov      r2, r4                   ; 020321EC 0420a0e1
	mov      r1, #0                   ; 020321F0 0010a0e3
	str      r3, [sp, #4]             ; 020321F4 04308de5
	bl       Sub_02031ECC             ; 020321F8 33ffffeb
	mov      r0, r5                   ; 020321FC 0500a0e1
	mov      r1, #1                   ; 02032200 0110a0e3
	mov      r2, r4                   ; 02032204 0420a0e1
	bl       Sub_02031ECC             ; 02032208 2fffffeb
	mov      r0, r5                   ; 0203220C 0500a0e1
	mov      r1, #3                   ; 02032210 0310a0e3
	mov      r2, r4                   ; 02032214 0420a0e1
	bl       Sub_02031ECC             ; 02032218 2bffffeb
	ldr      r1, [sb, #0x6bc]         ; 0203221C bc1699e5
	mov      r0, r5                   ; 02032220 0500a0e1
	mov      r2, r4                   ; 02032224 0420a0e1
	bl       Sub_02031F44             ; 02032228 45ffffeb
	mov      r0, r5                   ; 0203222C 0500a0e1
	add      r1, sb, #0xc             ; 02032230 0c1089e2
	mov      r2, r4                   ; 02032234 0420a0e1
	bl       Sub_02031E7C             ; 02032238 0fffffeb
	mov      r0, r5                   ; 0203223C 0500a0e1
	add      r1, sb, #0x30            ; 02032240 301089e2
	mov      r2, r4                   ; 02032244 0420a0e1
	bl       Sub_02031E7C             ; 02032248 0bffffeb
	mov      r0, r5                   ; 0203224C 0500a0e1
	add      r1, sb, #0x74            ; 02032250 741089e2
	mov      r2, #8                   ; 02032254 0820a0e3
	mov      r3, r4                   ; 02032258 0430a0e1
	bl       Sub_02031F9C             ; 0203225C 4effffeb
	mov      r1, r7                   ; 02032260 0710a0e1
	mov      r0, r5                   ; 02032264 0500a0e1
	mov      r2, r4                   ; 02032268 0420a0e1
	bl       Sub_02031E7C             ; 0203226C 02ffffeb
	mov      r1, r8                   ; 02032270 0810a0e1
	mov      r0, r5                   ; 02032274 0500a0e1
	mov      r2, r4                   ; 02032278 0420a0e1
	bl       Sub_02031E7C             ; 0203227C fefeffeb
	lsl      r2, r6, #8               ; 02032280 0624a0e1
	and      r7, r2, #0xff0000        ; 02032284 ff7802e2
	lsr      r2, r6, #0x18            ; 02032288 262ca0e1
	and      r3, r2, #0xff            ; 0203228C ff3002e2
	lsr      r2, r6, #8               ; 02032290 2624a0e1
	and      r2, r2, #0xff00          ; 02032294 ff2c02e2
	lsl      r1, r6, #0x18            ; 02032298 061ca0e1
	orr      r2, r3, r2               ; 0203229C 022083e1
	and      r1, r1, #0xff000000      ; 020322A0 ff1401e2
	orr      r2, r7, r2               ; 020322A4 022087e1
	orr      r1, r1, r2               ; 020322A8 021081e1
	mov      r0, r5                   ; 020322AC 0500a0e1
	mov      r2, r4                   ; 020322B0 0420a0e1
	bl       Sub_02031EF0             ; 020322B4 0dffffeb
	ldr      r0, [sb, #0x7c8]         ; 020322B8 c80799e5
	tst      r0, #8                   ; 020322BC 080010e3
	beq      .loc_020322D4            ; 020322C0 0300000a
	ldr      r1, [sb, #0x6a8]         ; 020322C4 a81699e5
	mov      r0, r5                   ; 020322C8 0500a0e1
	mov      r2, r4                   ; 020322CC 0420a0e1
	bl       Sub_02031EF0             ; 020322D0 06ffffeb
.loc_020322D4:
	ldr      r0, [sb, #0x7c8]         ; 020322D4 c80799e5
	tst      r0, #0x80                ; 020322D8 800010e3
	beq      .loc_020322F0            ; 020322DC 0300000a
	ldr      r1, [sp, #0x328]         ; 020322E0 28139de5
	add      r0, sp, #4               ; 020322E4 04008de2
	add      r2, sp, #8               ; 020322E8 08208de2
	bl       Sub_02031F44             ; 020322EC 14ffffeb
.loc_020322F0:
	ldr      r2, [sp, #8]             ; 020322F0 08209de5
	mov      r4, #0                   ; 020322F4 0040a0e3
	lsl      r0, r2, #0x10            ; 020322F8 0208a0e1
	lsr      r0, r0, #0x10            ; 020322FC 2008a0e1
	asr      r1, r0, #8               ; 02032300 4014a0e1
	lsl      r0, r0, #8               ; 02032304 0004a0e1
	and      r1, r1, #0xff            ; 02032308 ff1001e2
	and      r0, r0, #0xff00          ; 0203230C ff0c00e2
	orr      r1, r1, r0               ; 02032310 001081e1
	strh     r1, [sp]                 ; 02032314 b010cde1
	add      r0, sp, #0               ; 02032318 00008de2
	ldrb     r3, [r0]                 ; 0203231C 0030d0e5
	add      r1, sp, #0xc             ; 02032320 0c108de2
	ldrb     r0, [r0, #1]             ; 02032324 0100d0e5
	strb     r3, [r1]                 ; 02032328 0030c1e5
	mov      r3, r4                   ; 0203232C 0430a0e1
	strb     r0, [r1, #1]             ; 02032330 0100c1e5
	ldr      r0, [sb, #0x6b4]         ; 02032334 b40699e5
	bl       Sub_02035420             ; 02032338 380c00eb
	cmp      r0, #0                   ; 0203233C 000050e3
	bgt      .loc_02032358            ; 02032340 040000ca
	mov      r0, sb                   ; 02032344 0900a0e1
	bl       Sub_02032448             ; 02032348 3e0000eb
	add      sp, sp, #0x30c           ; 0203234C c3df8de2
	mov      r0, #3                   ; 02032350 0300a0e3
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02032354 f083bde8
.loc_02032358:
	ldr      r0, [sb, #0x7c]          ; 02032358 7c0099e5
	mov      r1, #3                   ; 0203235C 0310a0e3
	str      r1, [sb]                 ; 02032360 001089e5
	str      r4, [sb, #0x7cc]         ; 02032364 cc4789e5
	cmp      r0, #0                   ; 02032368 000050e3
	bne      .loc_02032390            ; 0203236C 0700001a
	mov      r0, #0x1000              ; 02032370 010aa0e3
	bl       Sub_02035FB4             ; 02032374 0e0f00eb
	cmp      r0, #0                   ; 02032378 000050e3
	str      r0, [sb, #0x7c]          ; 0203237C 7c0089e5
	addeq    sp, sp, #0x30c           ; 02032380 c3df8d02
	moveq    r0, #5                   ; 02032384 0500a003
	popeq    {r4, r5, r6, r7, r8, sb, pc} ; 02032388 f083bd08
	str      r4, [sb, #0x80]          ; 0203238C 804089e5
.loc_02032390:
	mov      r0, #0                   ; 02032390 0000a0e3
	add      sp, sp, #0x30c           ; 02032394 c3df8de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02032398 f083bde8
	.word    0x0214C294          ; 0203239C


Sub_020323A0::
; Contains a loop
; arm at 0x020323A0, 0x44 bytes
; calls: Sub_02031AC0
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020323A0 38402de9
	mov      r5, r0                   ; 020323A4 0050a0e1
	ldr      r0, [r5, #0x480]         ; 020323A8 800495e5
	mov      r4, #0                   ; 020323AC 0040a0e3
	cmp      r0, #0                   ; 020323B0 000050e3
	ble      .loc_020323D8            ; 020323B4 070000da
.loc_020323B8:
	add      r0, r5, r4, lsl #2       ; 020323B8 040185e0
	ldr      r1, [r0, #0x84]          ; 020323BC 841090e5
	mov      r0, r5                   ; 020323C0 0500a0e1
	bl       Sub_02031AC0             ; 020323C4 bdfdffeb
	ldr      r0, [r5, #0x480]         ; 020323C8 800495e5
	add      r4, r4, #1               ; 020323CC 014084e2
	cmp      r4, r0                   ; 020323D0 000054e1
	blt      .loc_020323B8            ; 020323D4 f7ffffba
.loc_020323D8:
	mov      r0, #0                   ; 020323D8 0000a0e3
	str      r0, [r5, #0x480]         ; 020323DC 800485e5
	pop      {r3, r4, r5, pc}         ; 020323E0 3880bde8


Sub_020323E4::
; Contains a loop
; arm at 0x020323E4, 0x64 bytes
; calls: ArrayGetCount, ArrayGetElement, Sub_02031AC0, Sub_02033BA8
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020323E4 38402de9
	mov      r5, r0                   ; 020323E8 0050a0e1
	ldr      r0, [r5, #8]             ; 020323EC 080095e5
	cmp      r0, #0                   ; 020323F0 000050e3
	popeq    {r3, r4, r5, pc}         ; 020323F4 3880bd08
	mov      r4, #0                   ; 020323F8 0040a0e3
	bl       ArrayGetCount            ; 020323FC fb0500eb
	cmp      r0, #0                   ; 02032400 000050e3
	ble      .loc_02032434            ; 02032404 0a0000da
.loc_02032408:
	ldr      r0, [r5, #8]             ; 02032408 080095e5
	mov      r1, r4                   ; 0203240C 0410a0e1
	bl       ArrayGetElement          ; 02032410 f80500eb
	ldr      r1, [r0]                 ; 02032414 001090e5
	mov      r0, r5                   ; 02032418 0500a0e1
	bl       Sub_02031AC0             ; 0203241C a7fdffeb
	ldr      r0, [r5, #8]             ; 02032420 080095e5
	add      r4, r4, #1               ; 02032424 014084e2
	bl       ArrayGetCount            ; 02032428 f00500eb
	cmp      r4, r0                   ; 0203242C 000054e1
	blt      .loc_02032408            ; 02032430 f4ffffba
.loc_02032434:
	ldr      r0, [r5, #8]             ; 02032434 080095e5
	bl       Sub_02033BA8             ; 02032438 da0500eb
	mov      r0, #0                   ; 0203243C 0000a0e3
	str      r0, [r5, #8]             ; 02032440 080085e5
	pop      {r3, r4, r5, pc}         ; 02032444 3880bde8


Sub_02032448::
; General logic (not yet identified)
; arm at 0x02032448, 0x60 bytes
; calls: Sub_02035FE4, Sub_02035318, Sub_020323E4, Sub_020323A0
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02032448 38402de9
	mov      r5, r0                   ; 0203244C 0050a0e1
	ldr      r0, [r5, #0x7c]          ; 02032450 7c0095e5
	cmp      r0, #0                   ; 02032454 000050e3
	beq      .loc_02032460            ; 02032458 0000000a
	bl       Sub_02035FE4             ; 0203245C e00e00eb
.loc_02032460:
	mov      r2, #0                   ; 02032460 0020a0e3
	ldr      r0, [r5, #0x6b4]         ; 02032464 b40695e5
	sub      r1, r2, #1               ; 02032468 011042e2
	str      r2, [r5, #0x7c]          ; 0203246C 7c2085e5
	str      r2, [r5, #0x80]          ; 02032470 802085e5
	cmp      r0, r1                   ; 02032474 010050e1
	beq      .loc_02032480            ; 02032478 0000000a
	bl       Sub_02035318             ; 0203247C a50b00eb
.loc_02032480:
	mvn      r4, #0                   ; 02032480 0040e0e3
	mov      r1, #1                   ; 02032484 0110a0e3
	mov      r0, r5                   ; 02032488 0500a0e1
	str      r4, [r5, #0x6b4]         ; 0203248C b44685e5
	str      r1, [r5]                 ; 02032490 001085e5
	bl       Sub_020323E4             ; 02032494 d2ffffeb
	mov      r0, r5                   ; 02032498 0500a0e1
	str      r4, [r5, #0x484]         ; 0203249C 844485e5
	bl       Sub_020323A0             ; 020324A0 beffffeb
	pop      {r3, r4, r5, pc}         ; 020324A4 3880bde8


Sub_020324A8::
; General logic (not yet identified)
; arm at 0x020324A8, 0x38 bytes
; calls: Sub_02032448, Sub_020319D0, Sub_020301AC, Sub_02033BA8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 020324A8 10402de9
	mov      r4, r0                   ; 020324AC 0040a0e1
	bl       Sub_02032448             ; 020324B0 e4ffffeb
	mov      r0, r4                   ; 020324B4 0400a0e1
	bl       Sub_020319D0             ; 020324B8 44fdffeb
	mov      r0, r4                   ; 020324BC 0400a0e1
	bl       Sub_020301AC             ; 020324C0 39f7ffeb
	ldr      r0, [r4, #4]             ; 020324C4 040094e5
	cmp      r0, #0                   ; 020324C8 000050e3
	beq      .loc_020324D4            ; 020324CC 0000000a
	bl       Sub_02033BA8             ; 020324D0 b40500eb
.loc_020324D4:
	mov      r0, #0                   ; 020324D4 0000a0e3
	str      r0, [r4, #4]             ; 020324D8 040084e5
	pop      {r4, pc}                 ; 020324DC 1080bde8


Sub_020324E0::
; Uses multiply instructions
; Contains a loop
; arm at 0x020324E0, 0x9C bytes
; calls: Strlen, MathSdivSoft, Sub_0202F4DC
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 020324E0 f8432de9
	mov      sb, r0                   ; 020324E4 0090a0e1
	mov      r7, r2                   ; 020324E8 0270a0e1
	add      r0, sb, #0x54            ; 020324EC 540089e2
	mov      r8, r1                   ; 020324F0 0180a0e1
	bl       Strlen                   ; 020324F4 3fb1ffeb
	mov      r5, r0                   ; 020324F8 0050a0e1
	cmp      r7, #0                   ; 020324FC 000057e3
	add      r6, sb, #0x54            ; 02032500 546089e2
	mov      r4, #0                   ; 02032504 0040a0e3
	ble      .loc_02032568            ; 02032508 160000da
.loc_0203250C:
	mov      r0, r4                   ; 0203250C 0400a0e1
	mov      r1, r5                   ; 02032510 0510a0e1
	bl       MathSdivSoft             ; 02032514 93c6ffeb
	ldrsb    r1, [r6, r1]             ; 02032518 d11096e1
	lsr      r2, r4, #0x1f            ; 0203251C a42fa0e1
	rsb      r0, r2, r4, lsl #29      ; 02032520 840e62e0
	mul      r3, r4, r1               ; 02032524 940103e0
	lsr      r1, r3, #0x1f            ; 02032528 a31fa0e1
	add      r2, r2, r0, ror #29      ; 0203252C e02e82e0
	rsb      r0, r1, r3, lsl #29      ; 02032530 830e61e0
	add      r2, sb, r2               ; 02032534 022089e0
	add      r3, r1, r0, ror #29      ; 02032538 e03e81e0
	ldrsb    r0, [r8, r4]             ; 0203253C d40098e1
	ldrsb    r1, [r2, #0x74]          ; 02032540 d417d2e1
	add      r2, sb, r3               ; 02032544 032089e0
	add      r4, r4, #1               ; 02032548 014084e2
	eor      r0, r1, r0               ; 0203254C 000021e0
	ldrsb    r1, [r2, #0x74]          ; 02032550 d417d2e1
	lsl      r0, r0, #0x18            ; 02032554 000ca0e1
	cmp      r4, r7                   ; 02032558 070054e1
	eor      r0, r1, r0, asr #24      ; 0203255C 400c21e0
	strb     r0, [r2, #0x74]          ; 02032560 7400c2e5
	blt      .loc_0203250C            ; 02032564 e8ffffba
.loc_02032568:
	add      r0, sb, #0x6c0           ; 02032568 1b0d89e2
	add      r1, sb, #0x74            ; 0203256C 741089e2
	mov      r2, #8                   ; 02032570 0820a0e3
	bl       Sub_0202F4DC             ; 02032574 d8f3ffeb
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02032578 f883bde8


Sub_0203257C::
; Leaf function (calls nothing)
; arm at 0x0203257C, 0x2C bytes
; called from 1 known site(s)
	.arm
	mov      r1, #5                   ; 0203257C 0510a0e3
	tst      r0, #2                   ; 02032580 020010e3
	addne    r1, r1, #4               ; 02032584 04108112
	tst      r0, #8                   ; 02032588 080010e3
	addne    r1, r1, #4               ; 0203258C 04108112
	tst      r0, #0x10                ; 02032590 100010e3
	addne    r1, r1, #2               ; 02032594 02108112
	tst      r0, #0x20                ; 02032598 200010e3
	addne    r1, r1, #2               ; 0203259C 02108112
	mov      r0, r1                   ; 020325A0 0100a0e1
	bx       lr                       ; 020325A4 1eff2fe1


Sub_020325A8::
; Contains a loop
; arm at 0x020325A8, 0x84 bytes
; calls: Strlen_02031B18
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020325A8 38402de9
	mov      r5, r0                   ; 020325AC 0050a0e1
	mov      r4, r1                   ; 020325B0 0140a0e1
	b        .loc_020325F8            ; 020325B4 0f0000ea
.loc_020325B8:
	mov      r0, r5                   ; 020325B8 0500a0e1
	mov      r1, r4                   ; 020325BC 0410a0e1
	bl       Strlen_02031B18          ; 020325C0 54fdffeb
	cmp      r0, #0                   ; 020325C4 000050e3
	movlt    r0, #0                   ; 020325C8 0000a0b3
	poplt    {r3, r4, r5, pc}         ; 020325CC 3880bdb8
	sub      r4, r4, r0               ; 020325D0 004044e0
	add      r5, r5, r0               ; 020325D4 005085e0
	mov      r0, r5                   ; 020325D8 0500a0e1
	mov      r1, r4                   ; 020325DC 0410a0e1
	bl       Strlen_02031B18          ; 020325E0 4cfdffeb
	cmp      r0, #0                   ; 020325E4 000050e3
	movlt    r0, #0                   ; 020325E8 0000a0b3
	poplt    {r3, r4, r5, pc}         ; 020325EC 3880bdb8
	add      r5, r5, r0               ; 020325F0 005085e0
	sub      r4, r4, r0               ; 020325F4 004044e0
.loc_020325F8:
	cmp      r4, #0                   ; 020325F8 000054e3
	ble      .loc_0203260C            ; 020325FC 020000da
	ldrsb    r0, [r5]                 ; 02032600 d000d5e1
	cmp      r0, #0                   ; 02032604 000050e3
	bne      .loc_020325B8            ; 02032608 eaffff1a
.loc_0203260C:
	cmp      r4, #0                   ; 0203260C 000054e3
	moveq    r0, #0                   ; 02032610 0000a003
	popeq    {r3, r4, r5, pc}         ; 02032614 3880bd08
	ldrsb    r0, [r5]                 ; 02032618 d000d5e1
	cmp      r0, #0                   ; 0203261C 000050e3
	moveq    r0, #1                   ; 02032620 0100a003
	movne    r0, #0                   ; 02032624 0000a013
	pop      {r3, r4, r5, pc}         ; 02032628 3880bde8


Sub_0203262C::
; Contains a loop
; arm at 0x0203262C, 0xD8 bytes
; calls: ArrayGetCount, ArrayGetElement, Strlen_02031B18
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, lr} ; 0203262C f8432de9
	mov      r8, r0                   ; 02032630 0080a0e1
	ldr      r0, [r8, #8]             ; 02032634 080098e5
	mov      r7, r1                   ; 02032638 0170a0e1
	mov      r6, r2                   ; 0203263C 0260a0e1
	bl       ArrayGetCount            ; 02032640 6a0500eb
	mov      r4, r0                   ; 02032644 0040a0e1
	cmp      r4, #0                   ; 02032648 000054e3
	mov      r5, #0                   ; 0203264C 0050a0e3
	ble      .loc_020326FC            ; 02032650 290000da
	mvn      sb, #0                   ; 02032654 0090e0e3
.loc_02032658:
	ldr      r0, [r8, #8]             ; 02032658 080098e5
	mov      r1, r5                   ; 0203265C 0510a0e1
	bl       ArrayGetElement          ; 02032660 640500eb
	ldr      r0, [r0, #4]             ; 02032664 040090e5
	cmp      r0, #0                   ; 02032668 000050e3
	beq      .loc_0203269C            ; 0203266C 0a00000a
	cmp      r0, #1                   ; 02032670 010050e3
	beq      .loc_02032684            ; 02032674 0200000a
	cmp      r0, #2                   ; 02032678 020050e3
	beq      .loc_02032690            ; 0203267C 0300000a
	b        .loc_020326DC            ; 02032680 150000ea
.loc_02032684:
	add      r7, r7, #1               ; 02032684 017087e2
	sub      r6, r6, #1               ; 02032688 016046e2
	b        .loc_020326E4            ; 0203268C 140000ea
.loc_02032690:
	add      r7, r7, #2               ; 02032690 027087e2
	sub      r6, r6, #2               ; 02032694 026046e2
	b        .loc_020326E4            ; 02032698 110000ea
.loc_0203269C:
	cmp      r6, #1                   ; 0203269C 010056e3
	movlt    r0, #0                   ; 020326A0 0000a0b3
	poplt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020326A4 f883bdb8
	ldrb     r0, [r7], #1             ; 020326A8 0100d7e4
	sub      r6, r6, #1               ; 020326AC 016046e2
	cmp      r0, #0xff                ; 020326B0 ff0050e3
	bne      .loc_020326E4            ; 020326B4 0a00001a
	mov      r0, r7                   ; 020326B8 0700a0e1
	mov      r1, r6                   ; 020326BC 0610a0e1
	bl       Strlen_02031B18          ; 020326C0 14fdffeb
	cmp      r0, sb                   ; 020326C4 090050e1
	moveq    r0, #0                   ; 020326C8 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020326CC f883bd08
	add      r7, r7, r0               ; 020326D0 007087e0
	sub      r6, r6, r0               ; 020326D4 006046e0
	b        .loc_020326E4            ; 020326D8 010000ea
.loc_020326DC:
	mov      r0, #0                   ; 020326DC 0000a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 020326E0 f883bde8
.loc_020326E4:
	cmp      r6, #0                   ; 020326E4 000056e3
	movlt    r0, #0                   ; 020326E8 0000a0b3
	poplt    {r3, r4, r5, r6, r7, r8, sb, pc} ; 020326EC f883bdb8
	add      r5, r5, #1               ; 020326F0 015085e2
	cmp      r5, r4                   ; 020326F4 040055e1
	blt      .loc_02032658            ; 020326F8 d6ffffba
.loc_020326FC:
	mov      r0, #1                   ; 020326FC 0100a0e3
	pop      {r3, r4, r5, r6, r7, r8, sb, pc} ; 02032700 f883bde8


Sub_02032704::
; Leaf function (calls nothing)
; arm at 0x02032704, 0x70 bytes
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02032704 10402de9
	cmp      r2, #5                   ; 02032708 050052e3
	poplt    {r4, pc}                 ; 0203270C 1080bdb8
	ldrb     r4, [r1]                 ; 02032710 0040d1e5
	ldrb     lr, [r1, #1]             ; 02032714 01e0d1e5
	ldrb     ip, [r1, #2]             ; 02032718 02c0d1e5
	tst      r4, #0x10                ; 0203271C 100014e3
	strb     lr, [r3]                 ; 02032720 00e0c3e5
	strb     ip, [r3, #1]             ; 02032724 01c0c3e5
	ldrb     lr, [r1, #3]             ; 02032728 03e0d1e5
	ldrb     ip, [r1, #4]             ; 0203272C 04c0d1e5
	strb     lr, [r3, #2]             ; 02032730 02e0c3e5
	strb     ip, [r3, #3]             ; 02032734 03c0c3e5
	beq      .loc_02032760            ; 02032738 0800000a
	sub      r0, r2, #5               ; 0203273C 050042e2
	cmp      r0, #2                   ; 02032740 020050e3
	poplt    {r4, pc}                 ; 02032744 1080bdb8
	ldrb     r2, [r1, #5]             ; 02032748 0520d1e5
	ldrb     r0, [r1, #6]             ; 0203274C 0600d1e5
	ldr      r1, [sp, #8]             ; 02032750 08109de5
	strb     r2, [r1]                 ; 02032754 0020c1e5
	strb     r0, [r1, #1]             ; 02032758 0100c1e5
	pop      {r4, pc}                 ; 0203275C 1080bde8
.loc_02032760:
	add      r0, r0, #0x600           ; 02032760 060c80e2
	ldrh     r1, [r0, #0xac]          ; 02032764 bc1ad0e1
	ldr      r0, [sp, #8]             ; 02032768 08009de5
	strh     r1, [r0]                 ; 0203276C b010c0e1
	pop      {r4, pc}                 ; 02032770 1080bde8


Sub_02032774::
; Contains a loop
; arm at 0x02032774, 0x2DC bytes
; calls: Thunk_02030B98, Thunk_02030BA0, Thunk_02030BAC, ArrayGetCount, ArrayGetElement, Sub_02030270, Sub_02030208, Strlen ...
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02032774 f04f2de9
	sub      sp, sp, #0xc             ; 02032778 0cd04de2
	mov      r8, r2                   ; 0203277C 0280a0e1
	ldrb     r5, [r8], #5             ; 02032780 0550d8e4
	mov      sb, r1                   ; 02032784 0190a0e1
	mov      sl, r0                   ; 02032788 00a0a0e1
	mov      r7, r3                   ; 0203278C 0370a0e1
	mov      r0, sb                   ; 02032790 0900a0e1
	mov      r1, r5                   ; 02032794 0510a0e1
	str      r7, [sp]                 ; 02032798 00708de5
	ldr      r6, [sp, #0x30]          ; 0203279C 30609de5
	bl       Thunk_02030B98           ; 020327A0 fcf8ffeb
	tst      r5, #0x10                ; 020327A4 100015e3
	sub      r7, r7, #5               ; 020327A8 057047e2
	addne    r8, r8, #2               ; 020327AC 02808812
	subne    r7, r7, #2               ; 020327B0 02704712
	tst      r5, #2                   ; 020327B4 020015e3
	moveq    r0, #0                   ; 020327B8 0000a003
	streq    r0, [sp, #8]             ; 020327BC 08008d05
	beq      .loc_020327F0            ; 020327C0 0a00000a
	ldrb     r3, [r8]                 ; 020327C4 0030d8e5
	ldrb     r2, [r8, #1]             ; 020327C8 0120d8e5
	add      r4, sp, #8               ; 020327CC 08408de2
	ldrb     r1, [r8, #2]             ; 020327D0 0210d8e5
	ldrb     r0, [r8, #3]             ; 020327D4 0300d8e5
	strb     r3, [r4]                 ; 020327D8 0030c4e5
	strb     r2, [r4, #1]             ; 020327DC 0120c4e5
	strb     r1, [r4, #2]             ; 020327E0 0210c4e5
	strb     r0, [r4, #3]             ; 020327E4 0300c4e5
	add      r8, r8, #4               ; 020327E8 048088e2
	sub      r7, r7, #4               ; 020327EC 047047e2
.loc_020327F0:
	tst      r5, #0x20                ; 020327F0 200015e3
	addeq    r0, sl, #0x600           ; 020327F4 060c8a02
	ldrheq   r0, [r0, #0xac]          ; 020327F8 bc0ad001
	strheq   r0, [sp, #4]             ; 020327FC b400cd01
	beq      .loc_02032820            ; 02032800 0600000a
	ldrb     r1, [r8]                 ; 02032804 0010d8e5
	ldrb     r0, [r8, #1]             ; 02032808 0100d8e5
	add      r2, sp, #4               ; 0203280C 04208de2
	add      r8, r8, #2               ; 02032810 028088e2
	strb     r1, [r2]                 ; 02032814 0010c2e5
	strb     r0, [r2, #1]             ; 02032818 0100c2e5
	sub      r7, r7, #2               ; 0203281C 027047e2
.loc_02032820:
	ldrh     r2, [sp, #4]             ; 02032820 b420dde1
	ldr      r1, [sp, #8]             ; 02032824 08109de5
	mov      r0, sb                   ; 02032828 0900a0e1
	bl       Thunk_02030BA0           ; 0203282C dbf8ffeb
	tst      r5, #8                   ; 02032830 080015e3
	beq      .loc_02032870            ; 02032834 0d00000a
	ldrb     r3, [r8]                 ; 02032838 0030d8e5
	ldrb     r2, [r8, #1]             ; 0203283C 0120d8e5
	add      r4, sp, #8               ; 02032840 08408de2
	ldrb     r0, [r8, #3]             ; 02032844 0300d8e5
	ldrb     r1, [r8, #2]             ; 02032848 0210d8e5
	strb     r3, [r4]                 ; 0203284C 0030c4e5
	strb     r0, [r4, #3]             ; 02032850 0300c4e5
	strb     r2, [r4, #1]             ; 02032854 0120c4e5
	strb     r1, [r4, #2]             ; 02032858 0210c4e5
	ldr      r1, [sp, #8]             ; 0203285C 08109de5
	mov      r0, sb                   ; 02032860 0900a0e1
	add      r8, r8, #4               ; 02032864 048088e2
	sub      r7, r7, #4               ; 02032868 047047e2
	bl       Thunk_02030BAC           ; 0203286C cef8ffeb
.loc_02032870:
	tst      r5, #0x40                ; 02032870 400015e3
	beq      .loc_02032998            ; 02032874 4700000a
	ldr      r0, [sl, #8]             ; 02032878 08009ae5
	bl       ArrayGetCount            ; 0203287C db0400eb
	mov      fp, r0                   ; 02032880 00b0a0e1
	cmp      fp, #0                   ; 02032884 00005be3
	mov      r4, #0                   ; 02032888 0040a0e3
	ble      .loc_02032980            ; 0203288C 3b0000da
.loc_02032890:
	ldr      r0, [sl, #8]             ; 02032890 08009ae5
	mov      r1, r4                   ; 02032894 0410a0e1
	bl       ArrayGetElement          ; 02032898 d60400eb
	ldr      r1, [r0, #4]             ; 0203289C 041090e5
	cmp      r1, #0                   ; 020328A0 000051e3
	beq      .loc_02032920            ; 020328A4 1d00000a
	cmp      r1, #1                   ; 020328A8 010051e3
	beq      .loc_020328BC            ; 020328AC 0200000a
	cmp      r1, #2                   ; 020328B0 020051e3
	beq      .loc_020328D4            ; 020328B4 0600000a
	b        .loc_02032974            ; 020328B8 2d0000ea
.loc_020328BC:
	ldrb     r2, [r8], #1             ; 020328BC 0120d8e4
	ldr      r1, [r0]                 ; 020328C0 001090e5
	mov      r0, sb                   ; 020328C4 0900a0e1
	bl       Sub_02030270             ; 020328C8 68f6ffeb
	sub      r7, r7, #1               ; 020328CC 017047e2
	b        .loc_02032974            ; 020328D0 270000ea
.loc_020328D4:
	ldrb     r3, [r8]                 ; 020328D4 0030d8e5
	ldrb     r2, [r8, #1]             ; 020328D8 0120d8e5
	ldr      r1, [r0]                 ; 020328DC 001090e5
	add      r0, sp, #6               ; 020328E0 06008de2
	strb     r3, [r0]                 ; 020328E4 0030c0e5
	strb     r2, [r0, #1]             ; 020328E8 0120c0e5
	ldrh     ip, [sp, #6]             ; 020328EC b6c0dde1
	mov      r0, sb                   ; 020328F0 0900a0e1
	asr      r2, ip, #8               ; 020328F4 4c24a0e1
	and      r3, r2, #0xff            ; 020328F8 ff3002e2
	lsl      r2, ip, #8               ; 020328FC 0c24a0e1
	and      r2, r2, #0xff00          ; 02032900 ff2c02e2
	orr      r2, r3, r2               ; 02032904 022083e1
	lsl      r2, r2, #0x10            ; 02032908 0228a0e1
	lsr      r2, r2, #0x10            ; 0203290C 2228a0e1
	bl       Sub_02030270             ; 02032910 56f6ffeb
	add      r8, r8, #2               ; 02032914 028088e2
	sub      r7, r7, #2               ; 02032918 027047e2
	b        .loc_02032974            ; 0203291C 140000ea
.loc_02032920:
	cmp      r6, #0                   ; 02032920 000056e3
	ldrbne   r1, [r8], #1             ; 02032924 0110d814
	subne    r7, r7, #1               ; 02032928 01704712
	moveq    r1, #0xff                ; 0203292C ff10a003
	cmp      r1, #0xff                ; 02032930 ff0051e3
	bne      .loc_02032960            ; 02032934 0900001a
	ldr      r1, [r0]                 ; 02032938 001090e5
	mov      r0, sb                   ; 0203293C 0900a0e1
	mov      r2, r8                   ; 02032940 0820a0e1
	bl       Sub_02030208             ; 02032944 2ff6ffeb
	mov      r0, r8                   ; 02032948 0800a0e1
	bl       Strlen                   ; 0203294C 29b0ffeb
	add      r0, r0, #1               ; 02032950 010080e2
	add      r8, r8, r0               ; 02032954 008088e0
	sub      r7, r7, r0               ; 02032958 007047e0
	b        .loc_02032974            ; 0203295C 040000ea
.loc_02032960:
	add      r2, sl, r1, lsl #2       ; 02032960 01218ae0
	ldr      r1, [r0]                 ; 02032964 001090e5
	ldr      r2, [r2, #0x84]          ; 02032968 842092e5
	mov      r0, sb                   ; 0203296C 0900a0e1
	bl       Sub_02030208             ; 02032970 24f6ffeb
.loc_02032974:
	add      r4, r4, #1               ; 02032974 014084e2
	cmp      r4, fp                   ; 02032978 0b0054e1
	blt      .loc_02032890            ; 0203297C c3ffffba
.loc_02032980:
	mov      r0, sb                   ; 02032980 0900a0e1
	bl       Thunk_02030BBC           ; 02032984 8cf8ffeb
	orr      r1, r0, #1               ; 02032988 011080e3
	mov      r0, sb                   ; 0203298C 0900a0e1
	and      r1, r1, #0xff            ; 02032990 ff1001e2
	bl       Thunk_02030BB4           ; 02032994 86f8ffeb
.loc_02032998:
	tst      r5, #0x80                ; 02032998 800015e3
	beq      .loc_02032A10            ; 0203299C 1b00000a
	b        .loc_020329E0            ; 020329A0 0e0000ea
.loc_020329A4:
	mov      r0, r8                   ; 020329A4 0800a0e1
	mov      r4, r8                   ; 020329A8 0840a0e1
	bl       Strlen                   ; 020329AC 11b0ffeb
	add      r3, r0, #1               ; 020329B0 013080e2
	add      r8, r8, r3               ; 020329B4 038088e0
	mov      r0, sb                   ; 020329B8 0900a0e1
	mov      r1, r4                   ; 020329BC 0410a0e1
	mov      r2, r8                   ; 020329C0 0820a0e1
	sub      r7, r7, r3               ; 020329C4 037047e0
	bl       Sub_02030208             ; 020329C8 0ef6ffeb
	mov      r0, r8                   ; 020329CC 0800a0e1
	bl       Strlen                   ; 020329D0 08b0ffeb
	add      r0, r0, #1               ; 020329D4 010080e2
	add      r8, r8, r0               ; 020329D8 008088e0
	sub      r7, r7, r0               ; 020329DC 007047e0
.loc_020329E0:
	ldrsb    r0, [r8]                 ; 020329E0 d000d8e1
	cmp      r0, #0                   ; 020329E4 000050e3
	beq      .loc_020329F4            ; 020329E8 0100000a
	cmp      r7, #0                   ; 020329EC 000057e3
	bgt      .loc_020329A4            ; 020329F0 ebffffca
.loc_020329F4:
	mov      r0, sb                   ; 020329F4 0900a0e1
	sub      r7, r7, #1               ; 020329F8 017047e2
	bl       Thunk_02030BBC           ; 020329FC 6ef8ffeb
	orr      r1, r0, #2               ; 02032A00 021080e3
	mov      r0, sb                   ; 02032A04 0900a0e1
	and      r1, r1, #0xff            ; 02032A08 ff1001e2
	bl       Thunk_02030BB4           ; 02032A0C 68f8ffeb
.loc_02032A10:
	mov      r0, sb                   ; 02032A10 0900a0e1
	bl       Thunk_02030BBC           ; 02032A14 68f8ffeb
	tst      r5, #0xc0                ; 02032A18 c00015e3
	bne      .loc_02032A40            ; 02032A1C 0700001a
	tst      r0, #1                   ; 02032A20 010010e3
	bne      .loc_02032A30            ; 02032A24 0100001a
	tst      r0, #2                   ; 02032A28 020010e3
	beq      .loc_02032A40            ; 02032A2C 0300000a
.loc_02032A30:
	and      r1, r0, #0xfc            ; 02032A30 fc1000e2
	mov      r0, sb                   ; 02032A34 0900a0e1
	and      r1, r1, #0xff            ; 02032A38 ff1001e2
	bl       Thunk_02030BB4           ; 02032A3C 5cf8ffeb
.loc_02032A40:
	ldr      r0, [sp]                 ; 02032A40 00009de5
	sub      r0, r0, r7               ; 02032A44 070040e0
	add      sp, sp, #0xc             ; 02032A48 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02032A4C f08fbde8


Sub_02032A50::
; General logic (not yet identified)
; arm at 0x02032A50, 0x134 bytes
; calls: Sub_0203257C, Sub_0203262C, Sub_020325A8, Strlen_0201C66C, Sub_02032704, Sub_02030AEC, Sub_02030BC4, Sub_02032774 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02032A50 f8412de9
	sub      sp, sp, #0xc             ; 02032A54 0cd04de2
	mov      r4, r2                   ; 02032A58 0240a0e1
	cmp      r4, #1                   ; 02032A5C 010054e3
	mov      r6, r0                   ; 02032A60 0060a0e1
	mov      r5, r1                   ; 02032A64 0150a0e1
	addlt    sp, sp, #0xc             ; 02032A68 0cd08db2
	movlt    r0, #0                   ; 02032A6C 0000a0b3
	poplt    {r3, r4, r5, r6, r7, r8, pc} ; 02032A70 f881bdb8
	ldrb     r8, [r5]                 ; 02032A74 0080d5e5
	mov      r0, r8                   ; 02032A78 0800a0e1
	bl       Sub_0203257C             ; 02032A7C befeffeb
	mov      r7, r0                   ; 02032A80 0070a0e1
	cmp      r4, r7                   ; 02032A84 070054e1
	addlt    sp, sp, #0xc             ; 02032A88 0cd08db2
	movlt    r0, #0                   ; 02032A8C 0000a0b3
	poplt    {r3, r4, r5, r6, r7, r8, pc} ; 02032A90 f881bdb8
	tst      r8, #0x40                ; 02032A94 400018e3
	beq      .loc_02032ABC            ; 02032A98 0700000a
	mov      r0, r6                   ; 02032A9C 0600a0e1
	add      r1, r5, r7               ; 02032AA0 071085e0
	sub      r2, r4, r7               ; 02032AA4 072044e0
	bl       Sub_0203262C             ; 02032AA8 dffeffeb
	cmp      r0, #0                   ; 02032AAC 000050e3
	addeq    sp, sp, #0xc             ; 02032AB0 0cd08d02
	moveq    r0, #0                   ; 02032AB4 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02032AB8 f881bd08
.loc_02032ABC:
	tst      r8, #0x80                ; 02032ABC 800018e3
	beq      .loc_02032AE0            ; 02032AC0 0600000a
	add      r0, r5, r7               ; 02032AC4 070085e0
	sub      r1, r4, r7               ; 02032AC8 071044e0
	bl       Sub_020325A8             ; 02032ACC b5feffeb
	cmp      r0, #0                   ; 02032AD0 000050e3
	addeq    sp, sp, #0xc             ; 02032AD4 0cd08d02
	moveq    r0, #0                   ; 02032AD8 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02032ADC f881bd08
.loc_02032AE0:
	mov      r8, #4                   ; 02032AE0 0480a0e3
	; ptr 0x0214C2B4
	ldr      r1, [pc, #0x94]          ; 02032AE4 94109fe5
	mov      r2, r8                   ; 02032AE8 0820a0e1
	add      r0, r5, #1               ; 02032AEC 010085e2
	bl       Strlen_0201C66C          ; 02032AF0 dda6ffeb
	cmp      r0, #0                   ; 02032AF4 000050e3
	addeq    sp, sp, #0xc             ; 02032AF8 0cd08d02
	subeq    r0, r8, #5               ; 02032AFC 05004802
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02032B00 f881bd08
	add      r7, sp, #4               ; 02032B04 04708de2
	add      r3, sp, #8               ; 02032B08 08308de2
	mov      r0, r6                   ; 02032B0C 0600a0e1
	mov      r1, r5                   ; 02032B10 0510a0e1
	mov      r2, r4                   ; 02032B14 0420a0e1
	str      r7, [sp]                 ; 02032B18 00708de5
	bl       Sub_02032704             ; 02032B1C f8feffeb
	ldrh     r2, [sp, #4]             ; 02032B20 b420dde1
	ldr      r1, [sp, #8]             ; 02032B24 08109de5
	mov      r0, r6                   ; 02032B28 0600a0e1
	bl       Sub_02030AEC             ; 02032B2C eef7ffeb
	mov      r7, r0                   ; 02032B30 0070a0e1
	bl       Sub_02030BC4             ; 02032B34 22f8ffeb
	cmp      r0, #0                   ; 02032B38 000050e3
	addne    sp, sp, #0xc             ; 02032B3C 0cd08d12
	subne    r0, r8, #6               ; 02032B40 06004812
	popne    {r3, r4, r5, r6, r7, r8, pc} ; 02032B44 f881bd18
	mov      ip, #1                   ; 02032B48 01c0a0e3
	mov      r0, r6                   ; 02032B4C 0600a0e1
	mov      r1, r7                   ; 02032B50 0710a0e1
	mov      r2, r5                   ; 02032B54 0520a0e1
	mov      r3, r4                   ; 02032B58 0430a0e1
	str      ip, [sp]                 ; 02032B5C 00c08de5
	bl       Sub_02032774             ; 02032B60 03ffffeb
	mov      r4, r0                   ; 02032B64 0040a0e1
	mov      r0, r6                   ; 02032B68 0600a0e1
	mov      r1, r7                   ; 02032B6C 0710a0e1
	bl       Sub_020317D8             ; 02032B70 18fbffeb
	mov      r0, r4                   ; 02032B74 0400a0e1
	add      sp, sp, #0xc             ; 02032B78 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02032B7C f881bde8
	.word    0x0214C2B4          ; 02032B80


Thunk_02032B84::
; Thunk/veneer: forwards control to another routine
; arm at 0x02032B84, 0x8 bytes
; called from 3 known site(s)
	.arm
	str      r1, [r0, #0x6b0]         ; 02032B84 b01680e5
	bx       lr                       ; 02032B88 1eff2fe1


Sub_02032B8C::
; Contains a loop
; arm at 0x02032B8C, 0x40C bytes
; calls: Sub_020324E0, Sub_0202F664, Strlen_02031B18, Thunk_02032B84, Sub_02033B54, ArrayGetCount, Sub_02031A50, Sub_02033C24 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02032B8C f84f2de9
	sub      sp, sp, #8               ; 02032B90 08d04de2
	mov      r7, r0                   ; 02032B94 0070a0e1
	ldr      r1, [r7, #0x7cc]         ; 02032B98 cc1797e5
	ldr      r5, [r7, #0x7c]          ; 02032B9C 7c5097e5
	ldr      r6, [r7, #0x80]          ; 02032BA0 806097e5
	cmp      r1, #4                   ; 02032BA4 040051e3
	mov      fp, #5                   ; 02032BA8 05b0a0e3
	mov      r4, #0                   ; 02032BAC 0040a0e3
	mvn      r8, #0                   ; 02032BB0 0080e0e3
	addls    pc, pc, r1, lsl #2       ; 02032BB4 01f18f90
	b        .loc_02032F58            ; 02032BB8 e60000ea
.loc_02032BBC:
	b        .loc_02032BD0            ; 02032BBC 030000ea
.loc_02032BC0:
	b        .loc_02032C54            ; 02032BC0 230000ea
.loc_02032BC4:
	b        .loc_02032D50            ; 02032BC4 610000ea
.loc_02032BC8:
	b        .loc_02032E34            ; 02032BC8 990000ea
.loc_02032BCC:
	b        .loc_02032ED4            ; 02032BCC c00000ea
.loc_02032BD0:
	cmp      r6, #1                   ; 02032BD0 010056e3
	ldrbge   r1, [r5]                 ; 02032BD4 0010d5a5
	eorge    r1, r1, #0xec            ; 02032BD8 ec1021a2
	addge    r3, r1, #2               ; 02032BDC 023081a2
	cmpge    r6, r3                   ; 02032BE0 030056a1
	subge    r1, r3, #1               ; 02032BE4 011043a2
	ldrbge   r1, [r5, r1]             ; 02032BE8 0110d5a7
	eorge    r2, r1, #0xea            ; 02032BEC ea2021a2
	addge    sb, r3, r2               ; 02032BF0 029083a0
	cmpge    r6, sb                   ; 02032BF4 090056a1
	blt      .loc_02032F58            ; 02032BF8 d60000ba
	add      r1, r5, r3               ; 02032BFC 031085e0
	bl       Sub_020324E0             ; 02032C00 36feffeb
	mov      r0, #1                   ; 02032C04 0100a0e3
	str      r0, [r7, #0x7cc]         ; 02032C08 cc0787e5
	ldrb     r2, [r5, #1]             ; 02032C0C 0120d5e5
	ldrb     r1, [r5, #2]             ; 02032C10 0210d5e5
	add      r0, r7, #0x700           ; 02032C14 070c87e2
	add      r5, r5, sb               ; 02032C18 095085e0
	strb     r2, [r7, #0x7d0]         ; 02032C1C d027c7e5
	strb     r1, [r7, #0x7d1]         ; 02032C20 d117c7e5
	ldrh     sl, [r0, #0xd0]          ; 02032C24 b0add0e1
	sub      r6, r6, sb               ; 02032C28 096046e0
	mov      r1, r5                   ; 02032C2C 0510a0e1
	asr      r2, sl, #8               ; 02032C30 4a24a0e1
	and      r3, r2, #0xff            ; 02032C34 ff3002e2
	lsl      r2, sl, #8               ; 02032C38 0a24a0e1
	and      r2, r2, #0xff00          ; 02032C3C ff2c02e2
	orr      r2, r3, r2               ; 02032C40 022083e1
	strh     r2, [r0, #0xd0]          ; 02032C44 b02dc0e1
	mov      r2, r6                   ; 02032C48 0620a0e1
	add      r0, r7, #0x6c0           ; 02032C4C 1b0d87e2
	bl       Sub_0202F664             ; 02032C50 83f2ffeb
.loc_02032C54:
	cmp      r6, #6                   ; 02032C54 060056e3
	blt      .loc_02032F58            ; 02032C58 be0000ba
	ldrb     r1, [r5]                 ; 02032C5C 0010d5e5
	ldrb     r0, [r5, #1]             ; 02032C60 0100d5e5
	ldr      sl, [pc, #0x324]         ; 02032C64 24a39fe5
	ldr      r3, [r7, #0x494]         ; 02032C68 943497e5
	strb     r1, [r7, #0x6a4]         ; 02032C6C a416c7e5
	strb     r0, [r7, #0x6a5]         ; 02032C70 a506c7e5
	ldrb     r2, [r5, #2]             ; 02032C74 0220d5e5
	ldrb     r1, [r5, #3]             ; 02032C78 0310d5e5
	ldr      sb, [r7, #0x488]         ; 02032C7C 889497e5
	mov      r0, r7                   ; 02032C80 0700a0e1
	strb     r2, [r7, #0x6a6]         ; 02032C84 a626c7e5
	strb     r1, [r7, #0x6a7]         ; 02032C88 a716c7e5
	ldr      r2, [sl]                 ; 02032C8C 00209ae5
	mov      r1, #6                   ; 02032C90 0610a0e3
	blx      sb                       ; 02032C94 39ff2fe1
	ldrb     r2, [r5, #4]             ; 02032C98 0420d5e5
	ldrb     r1, [r5, #5]             ; 02032C9C 0510d5e5
	add      r0, r7, #0x600           ; 02032CA0 060c87e2
	ldr      sb, [pc, #0x2e8]         ; 02032CA4 e8929fe5
	strb     r2, [r7, #0x6ac]         ; 02032CA8 ac26c7e5
	strb     r1, [r7, #0x6ad]         ; 02032CAC ad16c7e5
	ldrh     r0, [r0, #0xac]          ; 02032CB0 bc0ad0e1
	cmp      r0, sb                   ; 02032CB4 090050e1
	bne      .loc_02032D04            ; 02032CB8 1100001a
	add      r0, r5, #6               ; 02032CBC 060085e2
	sub      r1, r6, #6               ; 02032CC0 061046e2
	bl       Strlen_02031B18          ; 02032CC4 93fbffeb
	sub      r1, sb, #0x10000         ; 02032CC8 011849e2
	cmp      r0, r1                   ; 02032CCC 010050e1
	beq      .loc_02032F58            ; 02032CD0 a000000a
	mov      r0, r7                   ; 02032CD4 0700a0e1
	add      r1, r5, #6               ; 02032CD8 061085e2
	bl       Thunk_02032B84           ; 02032CDC a8ffffeb
	ldr      r2, [sl]                 ; 02032CE0 00209ae5
	ldr      r3, [r7, #0x494]         ; 02032CE4 943497e5
	ldr      sb, [r7, #0x488]         ; 02032CE8 889497e5
	mov      r0, r7                   ; 02032CEC 0700a0e1
	mov      r1, #5                   ; 02032CF0 0510a0e3
	blx      sb                       ; 02032CF4 39ff2fe1
	ldr      r0, [r7, #0x7c]          ; 02032CF8 7c0097e5
	cmp      r0, #0                   ; 02032CFC 000050e3
	beq      .loc_02032F58            ; 02032D00 9400000a
.loc_02032D04:
	ldr      r0, [r7, #0x7c8]         ; 02032D04 c80797e5
	add      r5, r5, #6               ; 02032D08 065085e2
	tst      r0, #2                   ; 02032D0C 020010e3
	sub      r6, r6, #6               ; 02032D10 066046e2
	mov      r1, #5                   ; 02032D14 0510a0e3
	bne      .loc_02032D30            ; 02032D18 0400001a
	add      r0, r7, #0x600           ; 02032D1C 060c87e2
	ldrh     r2, [r0, #0xac]          ; 02032D20 bc2ad0e1
	ldr      r0, [pc, #0x268]         ; 02032D24 68029fe5
	cmp      r2, r0                   ; 02032D28 000052e1
	bne      .loc_02032D40            ; 02032D2C 0300001a
.loc_02032D30:
	mov      r0, #2                   ; 02032D30 0200a0e3
	str      r1, [r7, #0x7cc]         ; 02032D34 cc1787e5
	str      r0, [r7]                 ; 02032D38 000087e5
	b        .loc_02032F58            ; 02032D3C 850000ea
.loc_02032D40:
	mov      r1, #2                   ; 02032D40 0210a0e3
	sub      r0, r1, #3               ; 02032D44 030041e2
	str      r1, [r7, #0x7cc]         ; 02032D48 cc1787e5
	str      r0, [r7, #0x484]         ; 02032D4C 840487e5
.loc_02032D50:
	ldr      r0, [r7, #0x484]         ; 02032D50 840497e5
	cmp      r0, r8                   ; 02032D54 080050e1
	bne      .loc_02032D94            ; 02032D58 0d00001a
	cmp      r6, #1                   ; 02032D5C 010056e3
	blt      .loc_02032F58            ; 02032D60 7c0000ba
	ldrb     r1, [r5]                 ; 02032D64 0010d5e5
	mov      r0, #8                   ; 02032D68 0800a0e3
	mov      r2, #0                   ; 02032D6C 0020a0e3
	str      r1, [r7, #0x484]         ; 02032D70 841487e5
	bl       Sub_02033B54             ; 02032D74 760300eb
	cmp      r0, #0                   ; 02032D78 000050e3
	str      r0, [r7, #8]             ; 02032D7C 080087e5
	addeq    sp, sp, #8               ; 02032D80 08d08d02
	moveq    r0, #5                   ; 02032D84 0500a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02032D88 f88fbd08
	add      r5, r5, #1               ; 02032D8C 015085e2
	sub      r6, r6, #1               ; 02032D90 016046e2
.loc_02032D94:
	ldr      r0, [r7, #8]             ; 02032D94 080097e5
	bl       ArrayGetCount            ; 02032D98 940300eb
	ldr      r1, [r7, #0x484]         ; 02032D9C 841497e5
	cmp      r1, r0                   ; 02032DA0 000051e1
	ble      .loc_02032E10            ; 02032DA4 190000da
	add      sb, sp, #0               ; 02032DA8 00908de2
.loc_02032DAC:
	cmp      r6, #2                   ; 02032DAC 020056e3
	blt      .loc_02032E10            ; 02032DB0 160000ba
	add      r0, r5, #1               ; 02032DB4 010085e2
	sub      r1, r6, #1               ; 02032DB8 011046e2
	bl       Strlen_02031B18          ; 02032DBC 55fbffeb
	mov      sl, r0                   ; 02032DC0 00a0a0e1
	cmp      sl, r8                   ; 02032DC4 08005ae1
	beq      .loc_02032E10            ; 02032DC8 1000000a
	ldrb     r2, [r5]                 ; 02032DCC 0020d5e5
	mov      r0, r7                   ; 02032DD0 0700a0e1
	add      r1, r5, #1               ; 02032DD4 011085e2
	str      r2, [sp, #4]             ; 02032DD8 04208de5
	bl       Sub_02031A50             ; 02032DDC 1bfbffeb
	str      r0, [sp]                 ; 02032DE0 00008de5
	ldr      r0, [r7, #8]             ; 02032DE4 080097e5
	mov      r1, sb                   ; 02032DE8 0910a0e1
	bl       Sub_02033C24             ; 02032DEC 8c0300eb
	add      r1, sl, #1               ; 02032DF0 01108ae2
	ldr      r0, [r7, #8]             ; 02032DF4 080097e5
	add      r5, r5, r1               ; 02032DF8 015085e0
	sub      r6, r6, r1               ; 02032DFC 016046e0
	bl       ArrayGetCount            ; 02032E00 7a0300eb
	ldr      r1, [r7, #0x484]         ; 02032E04 841497e5
	cmp      r1, r0                   ; 02032E08 000051e1
	bgt      .loc_02032DAC            ; 02032E0C e6ffffca
.loc_02032E10:
	ldr      r0, [r7, #8]             ; 02032E10 080097e5
	bl       ArrayGetCount            ; 02032E14 750300eb
	ldr      r1, [r7, #0x484]         ; 02032E18 841497e5
	cmp      r1, r0                   ; 02032E1C 000051e1
	bgt      .loc_02032F58            ; 02032E20 4c0000ca
	mov      r1, #3                   ; 02032E24 0310a0e3
	sub      r0, r1, #4               ; 02032E28 040041e2
	str      r1, [r7, #0x7cc]         ; 02032E2C cc1787e5
	str      r0, [r7, #0x484]         ; 02032E30 840487e5
.loc_02032E34:
	ldr      r0, [r7, #0x484]         ; 02032E34 840497e5
	cmp      r0, r8                   ; 02032E38 080050e1
	bne      .loc_02032E58            ; 02032E3C 0500001a
	cmp      r6, #1                   ; 02032E40 010056e3
	blt      .loc_02032F58            ; 02032E44 430000ba
	ldrb     r0, [r5], #1             ; 02032E48 0100d5e4
	sub      r6, r6, #1               ; 02032E4C 016046e2
	str      r0, [r7, #0x484]         ; 02032E50 840487e5
	str      r4, [r7, #0x480]         ; 02032E54 804487e5
.loc_02032E58:
	ldr      r1, [r7, #0x484]         ; 02032E58 841497e5
	ldr      r0, [r7, #0x480]         ; 02032E5C 800497e5
	cmp      r1, r0                   ; 02032E60 000051e1
	ble      .loc_02032EBC            ; 02032E64 140000da
.loc_02032E68:
	mov      r0, r5                   ; 02032E68 0500a0e1
	mov      r1, r6                   ; 02032E6C 0610a0e1
	bl       Strlen_02031B18          ; 02032E70 28fbffeb
	mov      sb, r0                   ; 02032E74 0090a0e1
	cmp      sb, r8                   ; 02032E78 080059e1
	beq      .loc_02032EBC            ; 02032E7C 0e00000a
	mov      r0, r7                   ; 02032E80 0700a0e1
	mov      r1, r5                   ; 02032E84 0510a0e1
	bl       Sub_02031A50             ; 02032E88 f0faffeb
	ldr      r1, [r7, #0x480]         ; 02032E8C 801497e5
	add      r5, r5, sb               ; 02032E90 095085e0
	mov      r2, r1                   ; 02032E94 0120a0e1
	add      r1, r1, #1               ; 02032E98 011081e2
	str      r1, [r7, #0x480]         ; 02032E9C 801487e5
	add      r1, r7, r2, lsl #2       ; 02032EA0 021187e0
	str      r0, [r1, #0x84]          ; 02032EA4 840081e5
	ldr      r1, [r7, #0x484]         ; 02032EA8 841497e5
	ldr      r0, [r7, #0x480]         ; 02032EAC 800497e5
	sub      r6, r6, sb               ; 02032EB0 096046e0
	cmp      r1, r0                   ; 02032EB4 000051e1
	bgt      .loc_02032E68            ; 02032EB8 eaffffca
.loc_02032EBC:
	ldr      r1, [r7, #0x484]         ; 02032EBC 841497e5
	ldr      r0, [r7, #0x480]         ; 02032EC0 800497e5
	cmp      r1, r0                   ; 02032EC4 000051e1
	bgt      .loc_02032F58            ; 02032EC8 220000ca
	mov      r0, #4                   ; 02032ECC 0400a0e3
	str      r0, [r7, #0x7cc]         ; 02032ED0 cc0787e5
.loc_02032ED4:
	cmp      r6, #5                   ; 02032ED4 050056e3
	blt      .loc_02032F58            ; 02032ED8 1e0000ba
	sub      sb, r8, #1               ; 02032EDC 019048e2
.loc_02032EE0:
	mov      r0, r7                   ; 02032EE0 0700a0e1
	mov      r1, r5                   ; 02032EE4 0510a0e1
	mov      r2, r6                   ; 02032EE8 0620a0e1
	bl       Sub_02032A50             ; 02032EEC d7feffeb
	cmp      r0, sb                   ; 02032EF0 090050e1
	addeq    sp, sp, #8               ; 02032EF4 08d08d02
	moveq    r0, #5                   ; 02032EF8 0500a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02032EFC f88fbd08
	cmp      r0, r8                   ; 02032F00 080050e1
	bne      .loc_02032F3C            ; 02032F04 0c00001a
	mov      r1, #2                   ; 02032F08 0210a0e3
	str      r1, [r7]                 ; 02032F0C 001087e5
	ldr      r0, [pc, #0x78]          ; 02032F10 78009fe5
	str      fp, [r7, #0x7cc]         ; 02032F14 ccb787e5
	ldr      r2, [r0]                 ; 02032F18 002090e5
	ldr      r3, [r7, #0x494]         ; 02032F1C 943497e5
	ldr      r4, [r7, #0x488]         ; 02032F20 884497e5
	mov      r0, r7                   ; 02032F24 0700a0e1
	mov      r1, #3                   ; 02032F28 0310a0e3
	sub      r6, r6, #5               ; 02032F2C 056046e2
	add      r5, r5, #5               ; 02032F30 055085e2
	blx      r4                       ; 02032F34 34ff2fe1
	b        .loc_02032F58            ; 02032F38 060000ea
.loc_02032F3C:
	ldr      r1, [r7, #0x7c]          ; 02032F3C 7c1097e5
	add      r5, r5, r0               ; 02032F40 005085e0
	cmp      r1, #0                   ; 02032F44 000051e3
	sub      r6, r6, r0               ; 02032F48 006046e0
	moveq    r0, r4                   ; 02032F4C 0400a001
	cmp      r0, #0                   ; 02032F50 000050e3
	bne      .loc_02032EE0            ; 02032F54 e1ffff1a
.loc_02032F58:
	ldr      r0, [r7, #0x7c]          ; 02032F58 7c0097e5
	cmp      r0, #0                   ; 02032F5C 000050e3
	addeq    sp, sp, #8               ; 02032F60 08d08d02
	moveq    r0, #0                   ; 02032F64 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02032F68 f88fbd08
	cmp      r6, #0                   ; 02032F6C 000056e3
	beq      .loc_02032F80            ; 02032F70 0200000a
	mov      r1, r5                   ; 02032F74 0510a0e1
	mov      r2, r6                   ; 02032F78 0620a0e1
	bl       Memcpy_0201C5E0          ; 02032F7C 97a5ffeb
.loc_02032F80:
	str      r6, [r7, #0x80]          ; 02032F80 806087e5
	mov      r0, #0                   ; 02032F84 0000a0e3
	add      sp, sp, #8               ; 02032F88 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02032F8C f88fbde8
	.word    0x021641E0          ; 02032F90
	.word    0x0000FFFF          ; 02032F94


Sub_02032F98::
; Contains a loop
; arm at 0x02032F98, 0xDC bytes
; calls: Sub_020323E4, Sub_02033B54, Strlen_02031B18, Sub_02031A50, Sub_02033C24
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02032F98 f84f2de9
	sub      sp, sp, #8               ; 02032F9C 08d04de2
	mov      sl, r0                   ; 02032FA0 00a0a0e1
	ldr      r3, [sl, #8]             ; 02032FA4 08309ae5
	mov      sb, r1                   ; 02032FA8 0190a0e1
	mov      r8, r2                   ; 02032FAC 0280a0e1
	cmp      r3, #0                   ; 02032FB0 000053e3
	sub      r8, r8, #1               ; 02032FB4 018048e2
	ldrb     r7, [sb], #1             ; 02032FB8 0170d9e4
	beq      .loc_02032FC4            ; 02032FBC 0000000a
	bl       Sub_020323E4             ; 02032FC0 07fdffeb
.loc_02032FC4:
	mov      r6, #0                   ; 02032FC4 0060a0e3
	mov      r1, r7                   ; 02032FC8 0710a0e1
	mov      r2, r6                   ; 02032FCC 0620a0e1
	mov      r0, #8                   ; 02032FD0 0800a0e3
	bl       Sub_02033B54             ; 02032FD4 de0200eb
	cmp      r0, #0                   ; 02032FD8 000050e3
	str      r0, [sl, #8]             ; 02032FDC 08008ae5
	addeq    sp, sp, #8               ; 02032FE0 08d08d02
	moveq    r0, #5                   ; 02032FE4 0500a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02032FE8 f88fbd08
	cmp      r7, #0                   ; 02032FEC 000057e3
	ble      .loc_02033068            ; 02032FF0 1c0000da
	add      fp, sp, #0               ; 02032FF4 00b08de2
	mvn      r4, #0                   ; 02032FF8 0040e0e3
.loc_02032FFC:
	cmp      r8, #2                   ; 02032FFC 020058e3
	addlt    sp, sp, #8               ; 02033000 08d08db2
	movlt    r0, #4                   ; 02033004 0400a0b3
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02033008 f88fbdb8
	add      r0, sb, #1               ; 0203300C 010089e2
	sub      r1, r8, #1               ; 02033010 011048e2
	bl       Strlen_02031B18          ; 02033014 bffaffeb
	mov      r5, r0                   ; 02033018 0050a0e1
	cmp      r5, r4                   ; 0203301C 040055e1
	addeq    sp, sp, #8               ; 02033020 08d08d02
	moveq    r0, #4                   ; 02033024 0400a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02033028 f88fbd08
	ldrb     r2, [sb]                 ; 0203302C 0020d9e5
	mov      r0, sl                   ; 02033030 0a00a0e1
	add      r1, sb, #1               ; 02033034 011089e2
	str      r2, [sp, #4]             ; 02033038 04208de5
	bl       Sub_02031A50             ; 0203303C 83faffeb
	str      r0, [sp]                 ; 02033040 00008de5
	ldr      r0, [sl, #8]             ; 02033044 08009ae5
	mov      r1, fp                   ; 02033048 0b10a0e1
	bl       Sub_02033C24             ; 0203304C f40200eb
	add      r0, r5, #1               ; 02033050 010085e2
	add      r6, r6, #1               ; 02033054 016086e2
	cmp      r6, r7                   ; 02033058 070056e1
	add      sb, sb, r0               ; 0203305C 009089e0
	sub      r8, r8, r0               ; 02033060 008048e0
	blt      .loc_02032FFC            ; 02033064 e4ffffba
.loc_02033068:
	mov      r0, #0                   ; 02033068 0000a0e3
	add      sp, sp, #8               ; 0203306C 08d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02033070 f88fbde8


Sub_02033074::
; Contains a loop
; arm at 0x02033074, 0x1C8 bytes
; calls: Strlen_02031B18
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02033074 f84f2de9
	sub      sp, sp, #0x28            ; 02033078 28d04de2
	mov      r8, r2                   ; 0203307C 0280a0e1
	cmp      r8, #2                   ; 02033080 020058e3
	mov      sl, r0                   ; 02033084 00a0a0e1
	mov      sb, r1                   ; 02033088 0190a0e1
	addlt    sp, sp, #0x28            ; 0203308C 28d08db2
	movlt    r0, #4                   ; 02033090 0400a0b3
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02033094 f88fbdb8
	ldrb     r0, [sb, #1]             ; 02033098 0100d9e5
	sub      r8, r8, #2               ; 0203309C 028048e2
	str      r0, [sp, #0xc]           ; 020330A0 0c008de5
	ldrb     r0, [sb], #2             ; 020330A4 0200d9e4
	str      r0, [sp, #0x18]          ; 020330A8 18008de5
	ldr      r0, [sp, #0xc]           ; 020330AC 0c009de5
	cmp      r0, #0                   ; 020330B0 000050e3
	mov      r0, #0                   ; 020330B4 0000a0e3
	str      r0, [sp, #0x10]          ; 020330B8 10008de5
	ble      .loc_020331FC            ; 020330BC 4e0000da
	add      r7, sp, #0x24            ; 020330C0 24708de2
	add      fp, sp, #0x20            ; 020330C4 20b08de2
	mvn      r4, #0                   ; 020330C8 0040e0e3
.loc_020330CC:
	mov      r0, sb                   ; 020330CC 0900a0e1
	mov      r1, r8                   ; 020330D0 0810a0e1
	str      sb, [sp, #0x14]          ; 020330D4 14908de5
	bl       Strlen_02031B18          ; 020330D8 8efaffeb
	cmp      r0, r4                   ; 020330DC 040050e1
	addeq    sp, sp, #0x28            ; 020330E0 28d08d02
	moveq    r0, #4                   ; 020330E4 0400a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020330E8 f88fbd08
	sub      r1, r8, r0               ; 020330EC 001048e0
	cmp      r1, #0xb                 ; 020330F0 0b0051e3
	add      r0, sb, r0               ; 020330F4 000089e0
	addlt    sp, sp, #0x28            ; 020330F8 28d08db2
	movlt    r0, #4                   ; 020330FC 0400a0b3
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02033100 f88fbdb8
	ldrb     r2, [r0, #6]             ; 02033104 0620d0e5
	ldrb     r3, [r0, #8]             ; 02033108 0830d0e5
	ldrb     r5, [r0, #7]             ; 0203310C 0750d0e5
	strb     r2, [fp]                 ; 02033110 0020cbe5
	ldrb     r2, [r0, #9]             ; 02033114 0920d0e5
	ldrb     r6, [r0]                 ; 02033118 0060d0e5
	strb     r3, [fp, #2]             ; 0203311C 0230cbe5
	strb     r2, [fp, #3]             ; 02033120 0320cbe5
	strb     r5, [fp, #1]             ; 02033124 0150cbe5
	ldr      r5, [sp, #0x20]          ; 02033128 20509de5
	strb     r6, [r7]                 ; 0203312C 0060c7e5
	lsr      r2, r5, #0x18            ; 02033130 252ca0e1
	and      r3, r2, #0xff            ; 02033134 ff3002e2
	lsr      r2, r5, #8               ; 02033138 2524a0e1
	and      r2, r2, #0xff00          ; 0203313C ff2c02e2
	orr      r2, r3, r2               ; 02033140 022083e1
	lsl      r3, r5, #8               ; 02033144 0534a0e1
	lsl      r5, r5, #0x18            ; 02033148 055ca0e1
	and      r3, r3, #0xff0000        ; 0203314C ff3803e2
	orr      r2, r3, r2               ; 02033150 022083e1
	and      r5, r5, #0xff000000      ; 02033154 ff5405e2
	orr      r5, r5, r2               ; 02033158 025085e1
	ldrb     r3, [r0, #2]             ; 0203315C 0230d0e5
	ldrb     r6, [r0, #1]             ; 02033160 0160d0e5
	ldrb     r2, [r0, #3]             ; 02033164 0320d0e5
	strb     r3, [r7, #2]             ; 02033168 0230c7e5
	strb     r6, [r7, #1]             ; 0203316C 0160c7e5
	strb     r2, [r7, #3]             ; 02033170 0320c7e5
	ldrb     r3, [r0, #5]             ; 02033174 0530d0e5
	ldrb     r6, [r0, #4]             ; 02033178 0460d0e5
	add      r2, sp, #0x1c            ; 0203317C 1c208de2
	add      sb, r0, #0xa             ; 02033180 0a9080e2
	sub      r8, r1, #0xa             ; 02033184 0a8041e2
	mov      r1, r2                   ; 02033188 0210a0e1
	strb     r3, [r1, #1]             ; 0203318C 0130c1e5
	mov      r0, sb                   ; 02033190 0900a0e1
	mov      r1, r8                   ; 02033194 0810a0e1
	strb     r6, [r2]                 ; 02033198 0060c2e5
	str      r5, [sp, #0x20]          ; 0203319C 20508de5
	bl       Strlen_02031B18          ; 020331A0 5cfaffeb
	mov      r6, r0                   ; 020331A4 0060a0e1
	cmp      r6, r4                   ; 020331A8 040056e1
	addeq    sp, sp, #0x28            ; 020331AC 28d08d02
	moveq    r0, #4                   ; 020331B0 0400a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020331B4 f88fbd08
	stm      sp, {r5, sb}             ; 020331B8 20028de8
	ldr      r0, [sl, #0x494]         ; 020331BC 94049ae5
	ldrh     r3, [sp, #0x1c]          ; 020331C0 bc31dde1
	str      r0, [sp, #8]             ; 020331C4 08008de5
	ldr      r2, [sp, #0x24]          ; 020331C8 24209de5
	ldr      r1, [sp, #0x14]          ; 020331CC 14109de5
	ldr      r5, [sl, #0x490]         ; 020331D0 90549ae5
	mov      r0, sl                   ; 020331D4 0a00a0e1
	blx      r5                       ; 020331D8 35ff2fe1
	ldr      r0, [sp, #0x10]          ; 020331DC 10009de5
	add      sb, sb, r6               ; 020331E0 069089e0
	add      r1, r0, #1               ; 020331E4 011080e2
	ldr      r0, [sp, #0xc]           ; 020331E8 0c009de5
	str      r1, [sp, #0x10]          ; 020331EC 10108de5
	cmp      r1, r0                   ; 020331F0 000051e1
	sub      r8, r8, r6               ; 020331F4 068048e0
	blt      .loc_020330CC            ; 020331F8 b3ffffba
.loc_020331FC:
	ldr      r0, [sp, #0x18]          ; 020331FC 18009de5
	cmp      r0, #0                   ; 02033200 000050e3
	beq      .loc_02033230            ; 02033204 0900000a
	mov      r1, #0                   ; 02033208 0010a0e3
	str      r1, [sp]                 ; 0203320C 00108de5
	str      r1, [sp, #4]             ; 02033210 04108de5
	ldr      r2, [sl, #0x494]         ; 02033214 94249ae5
	mov      r0, sl                   ; 02033218 0a00a0e1
	str      r2, [sp, #8]             ; 0203321C 08208de5
	ldr      r4, [sl, #0x490]         ; 02033220 90449ae5
	mov      r2, r1                   ; 02033224 0120a0e1
	mov      r3, r1                   ; 02033228 0130a0e1
	blx      r4                       ; 0203322C 34ff2fe1
.loc_02033230:
	mov      r0, #0                   ; 02033230 0000a0e3
	add      sp, sp, #0x28            ; 02033234 28d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02033238 f88fbde8


Sub_0203323C::
; Contains a loop
; arm at 0x0203323C, 0x180 bytes
; calls: Sub_02031868, Sub_02031964, Strlen_02031B18
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0203323C f84f2de9
	sub      sp, sp, #0x58            ; 02033240 58d04de2
	mov      r8, r2                   ; 02033244 0280a0e1
	cmp      r8, #0xb                 ; 02033248 0b0058e3
	mov      sl, r0                   ; 0203324C 00a0a0e1
	mov      sb, r1                   ; 02033250 0190a0e1
	addlt    sp, sp, #0x58            ; 02033254 58d08db2
	movlt    r0, #4                   ; 02033258 0400a0b3
	poplt    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 0203325C f88fbdb8
	ldrb     r1, [sb, #5]             ; 02033260 0510d9e5
	ldrb     r2, [sb, #4]             ; 02033264 0420d9e5
	add      r3, sp, #0xc             ; 02033268 0c308de2
	ldrb     r7, [sb]                 ; 0203326C 0070d9e5
	add      fp, sp, #0x10            ; 02033270 10b08de2
	ldrb     r6, [sb, #1]             ; 02033274 0160d9e5
	ldrb     r5, [sb, #2]             ; 02033278 0250d9e5
	ldrb     r4, [sb, #3]             ; 0203327C 0340d9e5
	strb     r1, [r3, #1]             ; 02033280 0110c3e5
	strb     r2, [r3]                 ; 02033284 0020c3e5
	strb     r7, [fp]                 ; 02033288 0070cbe5
	strb     r6, [fp, #1]             ; 0203328C 0160cbe5
	strb     r5, [fp, #2]             ; 02033290 0250cbe5
	strb     r4, [fp, #3]             ; 02033294 0340cbe5
	ldrh     r2, [sp, #0xc]           ; 02033298 bc20dde1
	ldr      r1, [sp, #0x10]          ; 0203329C 10109de5
	bl       Sub_02031868             ; 020332A0 70f9ffeb
	mov      r1, r0                   ; 020332A4 0010a0e1
	mvn      r4, #0                   ; 020332A8 0040e0e3
	cmp      r1, r4                   ; 020332AC 040051e1
	addeq    sp, sp, #0x58            ; 020332B0 58d08d02
	moveq    r0, #0                   ; 020332B4 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020332B8 f88fbd08
	mov      r0, sl                   ; 020332BC 0a00a0e1
	bl       Sub_02031964             ; 020332C0 a7f9ffeb
	ldrb     r5, [sb, #6]             ; 020332C4 0650d9e5
	add      r7, sp, #0x14            ; 020332C8 14708de2
	ldrb     r2, [sb, #8]             ; 020332CC 0820d9e5
	ldrb     r1, [sb, #9]             ; 020332D0 0910d9e5
	ldrb     r3, [sb, #7]             ; 020332D4 0730d9e5
	strb     r5, [r7]                 ; 020332D8 0050c7e5
	strb     r2, [r7, #2]             ; 020332DC 0220c7e5
	ldrb     r6, [sb, #0xa]           ; 020332E0 0a60d9e5
	strb     r1, [r7, #3]             ; 020332E4 0310c7e5
	strb     r3, [r7, #1]             ; 020332E8 0130c7e5
	ldr      r3, [sp, #0x14]          ; 020332EC 14309de5
	str      r0, [sp, #8]             ; 020332F0 08008de5
	lsr      r1, r3, #0x18            ; 020332F4 231ca0e1
	lsr      r0, r3, #8               ; 020332F8 2304a0e1
	lsl      r2, r3, #8               ; 020332FC 0324a0e1
	and      r1, r1, #0xff            ; 02033300 ff1001e2
	and      r0, r0, #0xff00          ; 02033304 ff0c00e2
	lsl      r3, r3, #0x18            ; 02033308 033ca0e1
	orr      r0, r1, r0               ; 0203330C 000081e1
	and      r2, r2, #0xff0000        ; 02033310 ff2802e2
	and      r1, r3, #0xff000000      ; 02033314 ff1403e2
	orr      r0, r2, r0               ; 02033318 000082e1
	orr      fp, r1, r0               ; 0203331C 00b081e1
	add      sb, sb, #0xb             ; 02033320 0b9089e2
	sub      r8, r8, #0xb             ; 02033324 0b8048e2
	mov      r7, #0                   ; 02033328 0070a0e3
	add      r5, sp, #0x18            ; 0203332C 18508de2
	b        .loc_02033368            ; 02033330 0c0000ea
.loc_02033334:
	cmp      r8, #1                   ; 02033334 010058e3
	blt      .loc_02033378            ; 02033338 0e0000ba
	mov      r0, sb                   ; 0203333C 0900a0e1
	mov      r1, r8                   ; 02033340 0810a0e1
	bl       Strlen_02031B18          ; 02033344 f3f9ffeb
	cmp      r0, r4                   ; 02033348 040050e1
	addeq    sp, sp, #0x58            ; 0203334C 58d08d02
	moveq    r0, #4                   ; 02033350 0400a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02033354 f88fbd08
	str      sb, [r5, r7, lsl #2]     ; 02033358 079185e7
	add      sb, sb, r0               ; 0203335C 009089e0
	sub      r8, r8, r0               ; 02033360 008048e0
	add      r7, r7, #1               ; 02033364 017087e2
.loc_02033368:
	cmp      r7, r6                   ; 02033368 060057e1
	bge      .loc_02033378            ; 0203336C 010000aa
	cmp      r7, #0x10                ; 02033370 100057e3
	blt      .loc_02033334            ; 02033374 eeffffba
.loc_02033378:
	ldr      r5, [sl, #0x48c]         ; 02033378 8c549ae5
	cmp      r5, #0                   ; 0203337C 000055e3
	addeq    sp, sp, #0x58            ; 02033380 58d08d02
	moveq    r0, #0                   ; 02033384 0000a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02033388 f88fbd08
	add      r1, sp, #0x18            ; 0203338C 18108de2
	str      r1, [sp]                 ; 02033390 00108de5
	ldr      r4, [sl, #0x494]         ; 02033394 94449ae5
	ldr      r1, [sp, #8]             ; 02033398 08109de5
	mov      r0, sl                   ; 0203339C 0a00a0e1
	mov      r2, fp                   ; 020333A0 0b20a0e1
	mov      r3, r7                   ; 020333A4 0730a0e1
	str      r4, [sp, #4]             ; 020333A8 04408de5
	blx      r5                       ; 020333AC 35ff2fe1
	mov      r0, #0                   ; 020333B0 0000a0e3
	add      sp, sp, #0x58            ; 020333B4 58d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 020333B8 f88fbde8


Sub_020333BC::
; General logic (not yet identified)
; arm at 0x020333BC, 0x88 bytes
; calls: Sub_02031868, Sub_02031908
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020333BC f8402de9
	sub      sp, sp, #8               ; 020333C0 08d04de2
	cmp      r2, #6                   ; 020333C4 060052e3
	mov      r4, r0                   ; 020333C8 0040a0e1
	addlt    sp, sp, #8               ; 020333CC 08d08db2
	movlt    r0, #4                   ; 020333D0 0400a0b3
	poplt    {r3, r4, r5, r6, r7, pc} ; 020333D4 f880bdb8
	ldrb     r3, [r1, #4]             ; 020333D8 0430d1e5
	ldrb     r2, [r1, #5]             ; 020333DC 0520d1e5
	add      ip, sp, #0               ; 020333E0 00c08de2
	ldrb     r6, [r1]                 ; 020333E4 0060d1e5
	add      r7, sp, #4               ; 020333E8 04708de2
	ldrb     r5, [r1, #1]             ; 020333EC 0150d1e5
	ldrb     lr, [r1, #2]             ; 020333F0 02e0d1e5
	ldrb     r1, [r1, #3]             ; 020333F4 0310d1e5
	strb     r3, [ip]                 ; 020333F8 0030cce5
	strb     r2, [ip, #1]             ; 020333FC 0120cce5
	strb     r6, [r7]                 ; 02033400 0060c7e5
	strb     r5, [r7, #1]             ; 02033404 0150c7e5
	strb     lr, [r7, #2]             ; 02033408 02e0c7e5
	strb     r1, [r7, #3]             ; 0203340C 0310c7e5
	ldrh     r2, [sp]                 ; 02033410 b020dde1
	ldr      r1, [sp, #4]             ; 02033414 04109de5
	bl       Sub_02031868             ; 02033418 12f9ffeb
	mov      r1, r0                   ; 0203341C 0010a0e1
	cmn      r1, #1                   ; 02033420 010071e3
	addeq    sp, sp, #8               ; 02033424 08d08d02
	moveq    r0, #0                   ; 02033428 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0203342C f880bd08
	mov      r0, r4                   ; 02033430 0400a0e1
	bl       Sub_02031908             ; 02033434 33f9ffeb
	mov      r0, #0                   ; 02033438 0000a0e3
	add      sp, sp, #8               ; 0203343C 08d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02033440 f880bde8


Sub_02033444::
; General logic (not yet identified)
; arm at 0x02033444, 0xF4 bytes
; calls: Sub_02032704, Sub_02031868, Sub_02030AEC, Sub_02030BC4, Sub_02031964, Sub_02032774, Sub_020317D8
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, lr} ; 02033444 f0432de9
	sub      sp, sp, #0xc             ; 02033448 0cd04de2
	mov      r8, r2                   ; 0203344C 0280a0e1
	cmp      r8, #5                   ; 02033450 050058e3
	mov      r4, r0                   ; 02033454 0040a0e1
	mov      sb, r1                   ; 02033458 0190a0e1
	addlt    sp, sp, #0xc             ; 0203345C 0cd08db2
	movlt    r0, #4                   ; 02033460 0400a0b3
	poplt    {r4, r5, r6, r7, r8, sb, pc} ; 02033464 f083bdb8
	add      r5, sp, #4               ; 02033468 04508de2
	add      r3, sp, #8               ; 0203346C 08308de2
	str      r5, [sp]                 ; 02033470 00508de5
	bl       Sub_02032704             ; 02033474 a2fcffeb
	ldrh     r2, [sp, #4]             ; 02033478 b420dde1
	ldr      r1, [sp, #8]             ; 0203347C 08109de5
	mov      r0, r4                   ; 02033480 0400a0e1
	bl       Sub_02031868             ; 02033484 f7f8ffeb
	mov      r7, r0                   ; 02033488 0070a0e1
	cmn      r7, #1                   ; 0203348C 010077e3
	bne      .loc_020334C0            ; 02033490 0a00001a
	ldrh     r2, [sp, #4]             ; 02033494 b420dde1
	ldr      r1, [sp, #8]             ; 02033498 08109de5
	mov      r0, r4                   ; 0203349C 0400a0e1
	bl       Sub_02030AEC             ; 020334A0 91f5ffeb
	mov      r6, r0                   ; 020334A4 0060a0e1
	bl       Sub_02030BC4             ; 020334A8 c5f5ffeb
	cmp      r0, #0                   ; 020334AC 000050e3
	beq      .loc_020334D0            ; 020334B0 0600000a
	add      sp, sp, #0xc             ; 020334B4 0cd08de2
	mov      r0, #5                   ; 020334B8 0500a0e3
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 020334BC f083bde8
.loc_020334C0:
	mov      r0, r4                   ; 020334C0 0400a0e1
	mov      r1, r7                   ; 020334C4 0710a0e1
	bl       Sub_02031964             ; 020334C8 25f9ffeb
	mov      r6, r0                   ; 020334CC 0060a0e1
.loc_020334D0:
	mov      r5, #0                   ; 020334D0 0050a0e3
	mov      r0, r4                   ; 020334D4 0400a0e1
	mov      r1, r6                   ; 020334D8 0610a0e1
	mov      r2, sb                   ; 020334DC 0920a0e1
	mov      r3, r8                   ; 020334E0 0830a0e1
	str      r5, [sp]                 ; 020334E4 00508de5
	bl       Sub_02032774             ; 020334E8 a1fcffeb
	cmp      r0, #0                   ; 020334EC 000050e3
	addlt    sp, sp, #0xc             ; 020334F0 0cd08db2
	movlt    r0, #4                   ; 020334F4 0400a0b3
	poplt    {r4, r5, r6, r7, r8, sb, pc} ; 020334F8 f083bdb8
	sub      r0, r5, #1               ; 020334FC 010045e2
	cmp      r7, r0                   ; 02033500 000057e1
	bne      .loc_02033514            ; 02033504 0200001a
	mov      r0, r4                   ; 02033508 0400a0e1
	mov      r1, r6                   ; 0203350C 0610a0e1
	bl       Sub_020317D8             ; 02033510 b0f8ffeb
.loc_02033514:
	ldr      r3, [r4, #0x494]         ; 02033514 943494e5
	ldr      ip, [r4, #0x488]         ; 02033518 88c494e5
	mov      r0, r4                   ; 0203351C 0400a0e1
	mov      r2, r6                   ; 02033520 0620a0e1
	mov      r1, #1                   ; 02033524 0110a0e3
	blx      ip                       ; 02033528 3cff2fe1
	mov      r0, #0                   ; 0203352C 0000a0e3
	add      sp, sp, #0xc             ; 02033530 0cd08de2
	pop      {r4, r5, r6, r7, r8, sb, pc} ; 02033534 f083bde8


Sub_02033538::
; Contains a loop
; arm at 0x02033538, 0x16C bytes
; calls: Sub_02032F98, Sub_02033444, Sub_02035420, Sub_020333BC, Sub_0203323C, Sub_02033074, Memcpy_0201C5E0, Sub_02031C3C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02033538 f8402de9
	mov      r7, r0                   ; 0203353C 0070a0e1
	ldr      r0, [r7, #0x80]          ; 02033540 800097e5
	mov      r6, #0                   ; 02033544 0060a0e3
	cmp      r0, #3                   ; 02033548 030050e3
	blt      .loc_0203368C            ; 0203354C 4e0000ba
	mov      r4, r6                   ; 02033550 0640a0e1
	add      r5, sp, #0               ; 02033554 00508de2
.loc_02033558:
	ldr      r1, [r7, #0x7c]          ; 02033558 7c1097e5
	ldrb     r2, [r1]                 ; 0203355C 0020d1e5
	ldrb     r0, [r1, #1]             ; 02033560 0100d1e5
	strb     r2, [r5]                 ; 02033564 0020c5e5
	strb     r0, [r5, #1]             ; 02033568 0100c5e5
	ldrh     r0, [sp]                 ; 0203356C b000dde1
	asr      r2, r0, #8               ; 02033570 4024a0e1
	lsl      r0, r0, #8               ; 02033574 0004a0e1
	and      r2, r2, #0xff            ; 02033578 ff2002e2
	and      r0, r0, #0xff00          ; 0203357C ff0c00e2
	orr      r0, r2, r0               ; 02033580 000082e1
	strh     r0, [sp]                 ; 02033584 b000cde1
	ldrh     r2, [sp]                 ; 02033588 b020dde1
	cmp      r2, #0x1000              ; 0203358C 010a52e3
	movhi    r6, #4                   ; 02033590 0460a083
	bhi      .loc_0203368C            ; 02033594 3c00008a
	ldr      r0, [r7, #0x80]          ; 02033598 800097e5
	cmp      r0, r2                   ; 0203359C 020050e1
	movlt    r0, #0                   ; 020335A0 0000a0b3
	poplt    {r3, r4, r5, r6, r7, pc} ; 020335A4 f880bdb8
	ldrsb    r0, [r1, #2]             ; 020335A8 d200d1e1
	cmp      r0, #6                   ; 020335AC 060050e3
	addls    pc, pc, r0, lsl #2       ; 020335B0 00f18f90
	b        .loc_02033654            ; 020335B4 260000ea
.loc_020335B8:
	b        .loc_02033654            ; 020335B8 250000ea
.loc_020335BC:
	b        .loc_020335D4            ; 020335BC 040000ea
.loc_020335C0:
	b        .loc_020335E8            ; 020335C0 080000ea
.loc_020335C4:
	b        .loc_020335FC            ; 020335C4 0c0000ea
.loc_020335C8:
	b        .loc_02033618            ; 020335C8 120000ea
.loc_020335CC:
	b        .loc_0203362C            ; 020335CC 160000ea
.loc_020335D0:
	b        .loc_02033640            ; 020335D0 1a0000ea
.loc_020335D4:
	mov      r0, r7                   ; 020335D4 0700a0e1
	add      r1, r1, #3               ; 020335D8 031081e2
	sub      r2, r2, #3               ; 020335DC 032042e2
	bl       Sub_02032F98             ; 020335E0 6cfeffeb
	b        .loc_02033650            ; 020335E4 190000ea
.loc_020335E8:
	mov      r0, r7                   ; 020335E8 0700a0e1
	add      r1, r1, #3               ; 020335EC 031081e2
	sub      r2, r2, #3               ; 020335F0 032042e2
	bl       Sub_02033444             ; 020335F4 92ffffeb
	b        .loc_02033650            ; 020335F8 140000ea
.loc_020335FC:
	ldr      r0, [r7, #0x6b4]         ; 020335FC b40697e5
	mov      r3, r4                   ; 02033600 0430a0e1
	bl       Sub_02035420             ; 02033604 850700eb
	cmp      r0, #0                   ; 02033608 000050e3
	bgt      .loc_02033654            ; 0203360C 100000ca
	mov      r0, #3                   ; 02033610 0300a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02033614 f880bde8
.loc_02033618:
	mov      r0, r7                   ; 02033618 0700a0e1
	add      r1, r1, #3               ; 0203361C 031081e2
	sub      r2, r2, #3               ; 02033620 032042e2
	bl       Sub_020333BC             ; 02033624 64ffffeb
	b        .loc_02033650            ; 02033628 080000ea
.loc_0203362C:
	mov      r0, r7                   ; 0203362C 0700a0e1
	add      r1, r1, #3               ; 02033630 031081e2
	sub      r2, r2, #3               ; 02033634 032042e2
	bl       Sub_0203323C             ; 02033638 fffeffeb
	b        .loc_02033650            ; 0203363C 030000ea
.loc_02033640:
	mov      r0, r7                   ; 02033640 0700a0e1
	add      r1, r1, #3               ; 02033644 031081e2
	sub      r2, r2, #3               ; 02033648 032042e2
	bl       Sub_02033074             ; 0203364C 88feffeb
.loc_02033650:
	mov      r6, r0                   ; 02033650 0060a0e1
.loc_02033654:
	ldrh     r1, [sp]                 ; 02033654 b010dde1
	ldr      r0, [r7, #0x80]          ; 02033658 800097e5
	subs     r2, r0, r1               ; 0203365C 012050e0
	ldrne    r0, [r7, #0x7c]          ; 02033660 7c009715
	str      r2, [r7, #0x80]          ; 02033664 802087e5
	cmpne    r0, #0                   ; 02033668 00005013
	beq      .loc_02033678            ; 0203366C 0100000a
	add      r1, r0, r1               ; 02033670 011080e0
	bl       Memcpy_0201C5E0          ; 02033674 d9a3ffeb
.loc_02033678:
	cmp      r6, #0                   ; 02033678 000056e3
	bne      .loc_0203368C            ; 0203367C 0200001a
	ldr      r0, [r7, #0x80]          ; 02033680 800097e5
	cmp      r0, #3                   ; 02033684 030050e3
	bge      .loc_02033558            ; 02033688 b2ffffaa
.loc_0203368C:
	cmp      r6, #0                   ; 0203368C 000056e3
	beq      .loc_0203369C            ; 02033690 0100000a
	mov      r0, r7                   ; 02033694 0700a0e1
	bl       Sub_02031C3C             ; 02033698 67f9ffeb
.loc_0203369C:
	mov      r0, r6                   ; 0203369C 0600a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 020336A0 f880bde8


Sub_020336A4::
; General logic (not yet identified)
; arm at 0x020336A4, 0xE4 bytes
; calls: Sub_0203567C, Sub_020353DC, Sub_02031C3C, Sub_0202F664, Sub_02032B8C, Sub_02033538
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020336A4 70402de9
	mov      r6, r0                   ; 020336A8 0060a0e1
	ldr      r0, [r6, #0x6b4]         ; 020336AC b40696e5
	bl       Sub_0203567C             ; 020336B0 f10700eb
	cmp      r0, #0                   ; 020336B4 000050e3
	moveq    r0, #0                   ; 020336B8 0000a003
	popeq    {r4, r5, r6, pc}         ; 020336BC 7080bd08
	ldr      r5, [r6, #0x80]          ; 020336C0 805096e5
	ldr      r1, [r6, #0x7c]          ; 020336C4 7c1096e5
	mov      r4, #0                   ; 020336C8 0040a0e3
	ldr      r0, [r6, #0x6b4]         ; 020336CC b40696e5
	mov      r3, r4                   ; 020336D0 0430a0e1
	add      r1, r1, r5               ; 020336D4 051081e0
	rsb      r2, r5, #0x1000          ; 020336D8 012a65e2
	bl       Sub_020353DC             ; 020336DC 3e0700eb
	add      r1, r0, #1               ; 020336E0 011080e2
	cmp      r1, #1                   ; 020336E4 010051e3
	bhi      .loc_020336FC            ; 020336E8 0300008a
	mov      r0, r6                   ; 020336EC 0600a0e1
	bl       Sub_02031C3C             ; 020336F0 51f9ffeb
	mov      r0, #3                   ; 020336F4 0300a0e3
	pop      {r4, r5, r6, pc}         ; 020336F8 7080bde8
.loc_020336FC:
	ldr      r2, [r6, #0x80]          ; 020336FC 802096e5
	ldr      r1, [r6]                 ; 02033700 001096e5
	add      r0, r2, r0               ; 02033704 000082e0
	str      r0, [r6, #0x80]          ; 02033708 800086e5
	cmp      r1, #2                   ; 0203370C 020051e3
	beq      .loc_02033720            ; 02033710 0200000a
	ldr      r0, [r6, #0x7cc]         ; 02033714 cc0796e5
	cmp      r0, #0                   ; 02033718 000050e3
	ble      .loc_02033738            ; 0203371C 050000da
.loc_02033720:
	ldr      r1, [r6, #0x7c]          ; 02033720 7c1096e5
	ldr      r2, [r6, #0x80]          ; 02033724 802096e5
	add      r0, r6, #0x6c0           ; 02033728 1b0d86e2
	add      r1, r1, r5               ; 0203372C 051081e0
	sub      r2, r2, r5               ; 02033730 052042e0
	bl       Sub_0202F664             ; 02033734 caefffeb
.loc_02033738:
	ldr      r0, [r6]                 ; 02033738 000096e5
	cmp      r0, #3                   ; 0203373C 030050e3
	bne      .loc_02033750            ; 02033740 0200001a
	mov      r0, r6                   ; 02033744 0600a0e1
	bl       Sub_02032B8C             ; 02033748 0ffdffeb
	mov      r4, r0                   ; 0203374C 0040a0e1
.loc_02033750:
	cmp      r4, #0                   ; 02033750 000054e3
	movne    r0, r4                   ; 02033754 0400a011
	popne    {r4, r5, r6, pc}         ; 02033758 7080bd18
	ldr      r0, [r6]                 ; 0203375C 000096e5
	cmp      r0, #2                   ; 02033760 020050e3
	bne      .loc_02033780            ; 02033764 0500001a
	ldr      r0, [r6, #0x80]          ; 02033768 800096e5
	cmp      r0, #0                   ; 0203376C 000050e3
	ble      .loc_02033780            ; 02033770 020000da
	mov      r0, r6                   ; 02033774 0600a0e1
	bl       Sub_02033538             ; 02033778 6effffeb
	pop      {r4, r5, r6, pc}         ; 0203377C 7080bde8
.loc_02033780:
	mov      r0, #0                   ; 02033780 0000a0e3
	pop      {r4, r5, r6, pc}         ; 02033784 7080bde8


Sub_02033788::
; General logic (not yet identified)
; arm at 0x02033788, 0x4 bytes
; called from 2 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02033788 0f002de9


Sub_0203378C::
; General logic (not yet identified)
; arm at 0x0203378C, 0x128 bytes
; calls: Sub_02032160, Sub_020320BC, Sub_02035420
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0203378C f84f2de9
	sub      sp, sp, #0x18            ; 02033790 18d04de2
	mov      r5, r0                   ; 02033794 0050a0e1
	ldr      r1, [r5]                 ; 02033798 001095e5
	mov      r4, r3                   ; 0203379C 0340a0e1
	cmp      r1, #1                   ; 020337A0 010051e3
	bne      .loc_020337BC            ; 020337A4 0400001a
	mov      r1, #0                   ; 020337A8 0010a0e3
	mov      r2, r1                   ; 020337AC 0120a0e1
	mov      r3, #2                   ; 020337B0 0230a0e3
	str      r1, [sp]                 ; 020337B4 00108de5
	bl       Sub_02032160             ; 020337B8 68faffeb
.loc_020337BC:
	ldr      r0, [r5]                 ; 020337BC 000095e5
	cmp      r0, #1                   ; 020337C0 010050e3
	addeq    sp, sp, #0x18            ; 020337C4 18d08d02
	moveq    r0, #3                   ; 020337C8 0300a003
	popeq    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020337CC f84fbd08
	addeq    sp, sp, #0x10            ; 020337D0 10d08d02
	bxeq     lr                       ; 020337D4 1eff2f01
	ldr      r0, [sp, #0x50]          ; 020337D8 50009de5
	add      r6, sp, #0x44            ; 020337DC 44608de2
	add      r0, r0, #9               ; 020337E0 090080e2
	lsl      r0, r0, #0x10            ; 020337E4 0008a0e1
	lsr      r0, r0, #0x10            ; 020337E8 2008a0e1
	asr      r2, r0, #8               ; 020337EC 4024a0e1
	lsl      r1, r0, #8               ; 020337F0 0014a0e1
	and      r2, r2, #0xff            ; 020337F4 ff2002e2
	and      r1, r1, #0xff00          ; 020337F8 ff1c01e2
	orr      r1, r2, r1               ; 020337FC 011082e1
	strh     r1, [sp, #4]             ; 02033800 b410cde1
	add      r2, sp, #4               ; 02033804 04208de2
	ldrb     r3, [r2]                 ; 02033808 0030d2e5
	add      r0, sp, #0x48            ; 0203380C 48008de2
	add      r1, sp, #6               ; 02033810 06108de2
	ldrb     r2, [r2, #1]             ; 02033814 0120d2e5
	strb     r3, [r1]                 ; 02033818 0030c1e5
	mov      fp, #2                   ; 0203381C 02b0a0e3
	strb     r2, [r1, #1]             ; 02033820 0120c1e5
	ldrb     sb, [r6]                 ; 02033824 0090d6e5
	add      sl, sp, #9               ; 02033828 09a08de2
	ldrb     r8, [r6, #1]             ; 0203382C 0180d6e5
	ldrb     r7, [r6, #2]             ; 02033830 0270d6e5
	ldrb     r6, [r6, #3]             ; 02033834 0360d6e5
	ldrb     ip, [r0]                 ; 02033838 00c0d0e5
	ldrb     r3, [r0, #1]             ; 0203383C 0130d0e5
	add      lr, sp, #0xd             ; 02033840 0de08de2
	mov      r0, r5                   ; 02033844 0500a0e1
	mov      r2, #9                   ; 02033848 0920a0e3
	strb     fp, [sp, #8]             ; 0203384C 08b0cde5
	strb     sb, [sl]                 ; 02033850 0090cae5
	strb     r8, [sl, #1]             ; 02033854 0180cae5
	strb     r7, [sl, #2]             ; 02033858 0270cae5
	strb     r6, [sl, #3]             ; 0203385C 0360cae5
	strb     ip, [lr]                 ; 02033860 00c0cee5
	strb     r3, [lr, #1]             ; 02033864 0130cee5
	bl       Sub_020320BC             ; 02033868 13faffeb
	cmp      r0, #0                   ; 0203386C 000050e3
	addne    sp, sp, #0x18            ; 02033870 18d08d12
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02033874 f84fbd18
	addne    sp, sp, #0x10            ; 02033878 10d08d12
	bxne     lr                       ; 0203387C 1eff2f11
	mov      r6, #0                   ; 02033880 0060a0e3
	ldr      r0, [r5, #0x6b4]         ; 02033884 b40695e5
	ldr      r2, [sp, #0x50]          ; 02033888 50209de5
	mov      r1, r4                   ; 0203388C 0410a0e1
	mov      r3, r6                   ; 02033890 0630a0e1
	bl       Sub_02035420             ; 02033894 e10600eb
	cmp      r0, #0                   ; 02033898 000050e3
	movlt    r6, #3                   ; 0203389C 0360a0b3
	mov      r0, r6                   ; 020338A0 0600a0e1
	add      sp, sp, #0x18            ; 020338A4 18d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020338A8 f84fbde8
	add      sp, sp, #0x10            ; 020338AC 10d08de2
	bx       lr                       ; 020338B0 1eff2fe1


Sub_020338B4::
; General logic (not yet identified)
; arm at 0x020338B4, 0x4 bytes
; called from 1 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 020338B4 0f002de9


Sub_020338B8::
; General logic (not yet identified)
; arm at 0x020338B8, 0xB4 bytes
; calls: Sub_02033788
; called from 0 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020338B8 f84f2de9
	sub      sp, sp, #0x10            ; 020338BC 10d04de2
	ldr      r5, [sp, #0x44]          ; 020338C0 44509de5
	mov      r7, #0xfd                ; 020338C4 fd70a0e3
	lsr      r4, r5, #0x18            ; 020338C8 254ca0e1
	lsl      r8, r5, #0x18            ; 020338CC 058ca0e1
	lsr      r3, r5, #8               ; 020338D0 2534a0e1
	lsl      r6, r5, #8               ; 020338D4 0564a0e1
	and      r5, r4, #0xff            ; 020338D8 ff5004e2
	and      r4, r3, #0xff00          ; 020338DC ff4c03e2
	orr      sb, r5, r4               ; 020338E0 049085e1
	and      r3, r6, #0xff0000        ; 020338E4 ff3806e2
	mov      r6, #0xfc                ; 020338E8 fc60a0e3
	mov      r5, #0x1e                ; 020338EC 1e50a0e3
	mov      r4, #0x66                ; 020338F0 6640a0e3
	mov      lr, #0x6a                ; 020338F4 6ae0a0e3
	mov      fp, #0xb2                ; 020338F8 b2b0a0e3
	strb     r4, [sp, #7]             ; 020338FC 0740cde5
	and      r8, r8, #0xff000000      ; 02033900 ff8408e2
	orr      r3, r3, sb               ; 02033904 093083e1
	orr      r8, r8, r3               ; 02033908 038088e1
	add      r3, sp, #0x44            ; 0203390C 44308de2
	str      r8, [sp, #0x44]          ; 02033910 44808de5
	strb     r7, [sp, #4]             ; 02033914 0470cde5
	ldrb     sl, [r3]                 ; 02033918 00a0d3e5
	add      ip, sp, #0xa             ; 0203391C 0ac08de2
	ldrb     sb, [r3, #1]             ; 02033920 0190d3e5
	ldrb     r8, [r3, #2]             ; 02033924 0280d3e5
	ldrb     r7, [r3, #3]             ; 02033928 0370d3e5
	add      r3, sp, #4               ; 0203392C 04308de2
	strb     r6, [sp, #5]             ; 02033930 0560cde5
	strb     r5, [sp, #6]             ; 02033934 0650cde5
	strb     lr, [sp, #8]             ; 02033938 08e0cde5
	strb     fp, [sp, #9]             ; 0203393C 09b0cde5
	strb     sl, [ip]                 ; 02033940 00a0cce5
	strb     sb, [ip, #1]             ; 02033944 0190cce5
	strb     r8, [ip, #2]             ; 02033948 0280cce5
	strb     r7, [ip, #3]             ; 0203394C 0370cce5
	mov      r4, #0xa                 ; 02033950 0a40a0e3
	str      r4, [sp]                 ; 02033954 00408de5
	bl       Sub_02033788             ; 02033958 8affffeb
	add      sp, sp, #0x10            ; 0203395C 10d08de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02033960 f84fbde8
	add      sp, sp, #0x10            ; 02033964 10d08de2
	bx       lr                       ; 02033968 1eff2fe1


Sub_0203396C::
; Contains a loop
; arm at 0x0203396C, 0x124 bytes
; calls: Sub_0203567C, Sub_020353F0, Sub_02031868, Sub_02030AEC, Sub_02030BC4, Thunk_02030B98, Sub_020317D8, Timer_020358B4 ...
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 0203396C f84f2de9
	sub      sp, sp, #0x5f0           ; 02033970 5fde4de2
	mov      r1, #8                   ; 02033974 0810a0e3
	mov      sl, r0                   ; 02033978 00a0a0e1
	str      r1, [sp, #8]             ; 0203397C 08108de5
	ldr      r0, [sl, #0x6b4]         ; 02033980 b4069ae5
	bl       Sub_0203567C             ; 02033984 3c0700eb
	cmp      r0, #0                   ; 02033988 000050e3
	beq      .loc_02033A34            ; 0203398C 2800000a
	ldr      r6, [pc, #0xf0]          ; 02033990 f0609fe5
	add      sb, sp, #0xc             ; 02033994 0c908de2
	add      r8, sp, #8               ; 02033998 08808de2
	add      r7, sp, #0x14            ; 0203399C 14708de2
	mov      fp, #0                   ; 020339A0 00b0a0e3
	mvn      r4, #0                   ; 020339A4 0040e0e3
.loc_020339A8:
	str      sb, [sp]                 ; 020339A8 00908de5
	str      r8, [sp, #4]             ; 020339AC 04808de5
	ldr      r0, [sl, #0x6b4]         ; 020339B0 b4069ae5
	mov      r1, r7                   ; 020339B4 0710a0e1
	mov      r2, r6                   ; 020339B8 0620a0e1
	mov      r3, fp                   ; 020339BC 0b30a0e1
	bl       Sub_020353F0             ; 020339C0 8a0600eb
	cmp      r0, r4                   ; 020339C4 040050e1
	beq      .loc_02033A24            ; 020339C8 1500000a
	ldrh     r2, [sp, #0xe]           ; 020339CC be20dde1
	ldr      r1, [sp, #0x10]          ; 020339D0 10109de5
	mov      r0, sl                   ; 020339D4 0a00a0e1
	bl       Sub_02031868             ; 020339D8 a2f7ffeb
	cmp      r0, r4                   ; 020339DC 040050e1
	bne      .loc_02033A24            ; 020339E0 0f00001a
	ldrh     r2, [sp, #0xe]           ; 020339E4 be20dde1
	ldr      r1, [sp, #0x10]          ; 020339E8 10109de5
	mov      r0, sl                   ; 020339EC 0a00a0e1
	bl       Sub_02030AEC             ; 020339F0 3df4ffeb
	mov      r5, r0                   ; 020339F4 0050a0e1
	bl       Sub_02030BC4             ; 020339F8 71f4ffeb
	cmp      r0, #0                   ; 020339FC 000050e3
	addne    sp, sp, #0x5f0           ; 02033A00 5fde8d12
	movne    r0, #5                   ; 02033A04 0500a013
	popne    {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02033A08 f88fbd18
	mov      r0, r5                   ; 02033A0C 0500a0e1
	mov      r1, #0x11                ; 02033A10 1110a0e3
	bl       Thunk_02030B98           ; 02033A14 5ff4ffeb
	mov      r0, sl                   ; 02033A18 0a00a0e1
	mov      r1, r5                   ; 02033A1C 0510a0e1
	bl       Sub_020317D8             ; 02033A20 6cf7ffeb
.loc_02033A24:
	ldr      r0, [sl, #0x6b4]         ; 02033A24 b4069ae5
	bl       Sub_0203567C             ; 02033A28 130700eb
	cmp      r0, #0                   ; 02033A2C 000050e3
	bne      .loc_020339A8            ; 02033A30 dcffff1a
.loc_02033A34:
	bl       Timer_020358B4           ; 02033A34 9e0700eb
	ldr      r1, [sl, #0x6b8]         ; 02033A38 b8169ae5
	sub      r0, r0, r1               ; 02033A3C 010040e0
	cmp      r0, #0x7d0               ; 02033A40 7d0e50e3
	bls      .loc_02033A7C            ; 02033A44 0c00009a
	ldr      r0, [sl, #0x6b4]         ; 02033A48 b4069ae5
	bl       Sub_02035318             ; 02033A4C 310600eb
	mvn      r2, #0                   ; 02033A50 0020e0e3
	mov      r1, #1                   ; 02033A54 0110a0e3
	ldr      r0, [pc, #0x2c]          ; 02033A58 2c009fe5
	str      r2, [sl, #0x6b4]         ; 02033A5C b4268ae5
	str      r1, [sl]                 ; 02033A60 00108ae5
	ldr      r2, [r0]                 ; 02033A64 002090e5
	ldr      r3, [sl, #0x494]         ; 02033A68 94349ae5
	ldr      r4, [sl, #0x488]         ; 02033A6C 88449ae5
	mov      r0, sl                   ; 02033A70 0a00a0e1
	mov      r1, #3                   ; 02033A74 0310a0e3
	blx      r4                       ; 02033A78 34ff2fe1
.loc_02033A7C:
	mov      r0, #0                   ; 02033A7C 0000a0e3
	add      sp, sp, #0x5f0           ; 02033A80 5fde8de2
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02033A84 f88fbde8
	.word    0x000005DB          ; 02033A88
	.word    0x021641E0          ; 02033A8C


Sub_02033A90::
; General logic (not yet identified)
; arm at 0x02033A90, 0x4C bytes
; calls: Sub_02031978, Sub_020336A4, Sub_0203396C
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02033A90 10402de9
	mov      r4, r0                   ; 02033A94 0040a0e1
	bl       Sub_02031978             ; 02033A98 b6f7ffeb
	ldr      r0, [r4]                 ; 02033A9C 000094e5
	cmp      r0, #3                   ; 02033AA0 030050e3
	addls    pc, pc, r0, lsl #2       ; 02033AA4 00f18f90
	b        .loc_02033AD4            ; 02033AA8 090000ea
.loc_02033AAC:
	b        .loc_02033AC8            ; 02033AAC 050000ea
.loc_02033AB0:
	b        .loc_02033AD4            ; 02033AB0 070000ea
.loc_02033AB4:
	b        .loc_02033ABC            ; 02033AB4 000000ea
.loc_02033AB8:
	b        .loc_02033ABC            ; 02033AB8 ffffffea
.loc_02033ABC:
	mov      r0, r4                   ; 02033ABC 0400a0e1
	bl       Sub_020336A4             ; 02033AC0 f7feffeb
	pop      {r4, pc}                 ; 02033AC4 1080bde8
.loc_02033AC8:
	mov      r0, r4                   ; 02033AC8 0400a0e1
	bl       Sub_0203396C             ; 02033ACC a6ffffeb
	pop      {r4, pc}                 ; 02033AD0 1080bde8
.loc_02033AD4:
	mov      r0, #0                   ; 02033AD4 0000a0e3
	pop      {r4, pc}                 ; 02033AD8 1080bde8


Sub_02033ADC::
; General logic (not yet identified)
; arm at 0x02033ADC, 0x24 bytes
; calls: ArrayGetElement
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02033ADC 10402de9
	mov      r4, r0                   ; 02033AE0 0040a0e1
	ldr      r2, [r4, #0x10]          ; 02033AE4 102094e5
	cmp      r2, #0                   ; 02033AE8 000052e3
	popeq    {r4, pc}                 ; 02033AEC 1080bd08
	bl       ArrayGetElement          ; 02033AF0 400000eb
	ldr      r1, [r4, #0x10]          ; 02033AF4 101094e5
	blx      r1                       ; 02033AF8 31ff2fe1
	pop      {r4, pc}                 ; 02033AFC 1080bde8


Sub_02033B00::
; Uses multiply instructions
; arm at 0x02033B00, 0x30 bytes
; calls: Sub_02035FCC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02033B00 10402de9
	mov      r4, r0                   ; 02033B04 0040a0e1
	ldr      r2, [r4, #4]             ; 02033B08 042094e5
	ldr      r1, [r4, #0xc]           ; 02033B0C 0c1094e5
	ldr      r0, [r4, #8]             ; 02033B10 080094e5
	add      r2, r2, r1               ; 02033B14 012082e0
	mul      r1, r2, r0               ; 02033B18 920001e0
	ldr      r0, [r4, #0x14]          ; 02033B1C 140094e5
	str      r2, [r4, #4]             ; 02033B20 042084e5
	bl       Sub_02035FCC             ; 02033B24 280900eb
	str      r0, [r4, #0x14]          ; 02033B28 140084e5
	pop      {r4, pc}                 ; 02033B2C 1080bde8


Sub_02033B30::
; General logic (not yet identified)
; arm at 0x02033B30, 0x24 bytes
; calls: ArrayGetElement, Memcpy_0201C5C0
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02033B30 38402de9
	mov      r4, r1                   ; 02033B34 0140a0e1
	mov      r5, r0                   ; 02033B38 0050a0e1
	mov      r1, r2                   ; 02033B3C 0210a0e1
	bl       ArrayGetElement          ; 02033B40 2c0000eb
	ldr      r2, [r5, #8]             ; 02033B44 082095e5
	mov      r1, r4                   ; 02033B48 0410a0e1
	bl       Memcpy_0201C5C0          ; 02033B4C 9ba2ffeb
	pop      {r3, r4, r5, pc}         ; 02033B50 3880bde8


Sub_02033B54::
; Uses multiply instructions
; arm at 0x02033B54, 0x54 bytes
; calls: Sub_02035FB4
; called from 12 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02033B54 f8402de9
	mov      r7, r0                   ; 02033B58 0070a0e1
	mov      r6, r1                   ; 02033B5C 0160a0e1
	mov      r0, #0x18                ; 02033B60 1800a0e3
	mov      r5, r2                   ; 02033B64 0250a0e1
	bl       Sub_02035FB4             ; 02033B68 110900eb
	mov      r4, r0                   ; 02033B6C 0040a0e1
	cmp      r6, #0                   ; 02033B70 000056e3
	moveq    r6, #8                   ; 02033B74 0860a003
	mov      r0, #0                   ; 02033B78 0000a0e3
	stm      r4, {r0, r6, r7}         ; 02033B7C c10084e8
	str      r6, [r4, #0xc]           ; 02033B80 0c6084e5
	str      r5, [r4, #0x10]          ; 02033B84 105084e5
	cmp      r6, #0                   ; 02033B88 000056e3
	beq      .loc_02033B9C            ; 02033B8C 0200000a
	ldr      r0, [r4, #8]             ; 02033B90 080094e5
	mul      r0, r6, r0               ; 02033B94 960000e0
	bl       Sub_02035FB4             ; 02033B98 050900eb
.loc_02033B9C:
	str      r0, [r4, #0x14]          ; 02033B9C 140084e5
	mov      r0, r4                   ; 02033BA0 0400a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02033BA4 f880bde8


Sub_02033BA8::
; Contains a loop
; arm at 0x02033BA8, 0x48 bytes
; calls: Sub_02033ADC, Sub_02035FE4
; called from 16 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02033BA8 38402de9
	mov      r5, r0                   ; 02033BAC 0050a0e1
	ldr      r0, [r5]                 ; 02033BB0 000095e5
	mov      r4, #0                   ; 02033BB4 0040a0e3
	cmp      r0, #0                   ; 02033BB8 000050e3
	ble      .loc_02033BDC            ; 02033BBC 060000da
.loc_02033BC0:
	mov      r0, r5                   ; 02033BC0 0500a0e1
	mov      r1, r4                   ; 02033BC4 0410a0e1
	bl       Sub_02033ADC             ; 02033BC8 c3ffffeb
	ldr      r0, [r5]                 ; 02033BCC 000095e5
	add      r4, r4, #1               ; 02033BD0 014084e2
	cmp      r4, r0                   ; 02033BD4 000054e1
	blt      .loc_02033BC0            ; 02033BD8 f8ffffba
.loc_02033BDC:
	ldr      r0, [r5, #0x14]          ; 02033BDC 140095e5
	bl       Sub_02035FE4             ; 02033BE0 ff0800eb
	mov      r0, r5                   ; 02033BE4 0500a0e1
	bl       Sub_02035FE4             ; 02033BE8 fd0800eb
	pop      {r3, r4, r5, pc}         ; 02033BEC 3880bde8


ArrayGetCount::
; Returns the element count (first word) of a counted array header.
; arm at 0x02033BF0, 0x8 bytes
; called from 41 known site(s)
	.arm
	ldr      r0, [r0]                 ; 02033BF0 000090e5
	bx       lr                       ; 02033BF4 1eff2fe1


ArrayGetElement::
; array_get_element(array, index): returns &data[index] using the header's
; element size (+8) and data pointer (+0x14), or 0 when index is out of range.
; arm at 0x02033BF8, 0x2C bytes
; called from 51 known site(s)
	.arm
	cmp      r1, #0                   ; 02033BF8 000051e3
	blt      .loc_02033C0C            ; 02033BFC 020000ba
	ldr      r2, [r0]                 ; 02033C00 002090e5
	cmp      r1, r2                   ; 02033C04 020051e1
	blt      .loc_02033C14            ; 02033C08 010000ba
.loc_02033C0C:
	mov      r0, #0                   ; 02033C0C 0000a0e3
	bx       lr                       ; 02033C10 1eff2fe1
.loc_02033C14:
	ldr      r3, [r0, #0x14]          ; 02033C14 143090e5
	ldr      r2, [r0, #8]             ; 02033C18 082090e5
	mla      r0, r2, r1, r3           ; 02033C1C 923120e0
	bx       lr                       ; 02033C20 1eff2fe1


Sub_02033C24::
; General logic (not yet identified)
; arm at 0x02033C24, 0x18 bytes
; calls: Sub_02033C3C
; called from 11 known site(s)
	.arm
	push     {r3, lr}                 ; 02033C24 08402de9
	cmp      r0, #0                   ; 02033C28 000050e3
	popeq    {r3, pc}                 ; 02033C2C 0880bd08
	ldr      r2, [r0]                 ; 02033C30 002090e5
	bl       Sub_02033C3C             ; 02033C34 000000eb
	pop      {r3, pc}                 ; 02033C38 0880bde8


Sub_02033C3C::
; Uses multiply instructions
; arm at 0x02033C3C, 0x84 bytes
; calls: Sub_02033B00, ArrayGetElement, Memcpy_0201C5E0, Sub_02033B30
; called from 2 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02033C3C f0412de9
	mov      r6, r0                   ; 02033C40 0060a0e1
	ldr      r7, [r6]                 ; 02033C44 007096e5
	ldr      r3, [r6, #4]             ; 02033C48 043096e5
	mov      r5, r1                   ; 02033C4C 0150a0e1
	mov      r4, r2                   ; 02033C50 0240a0e1
	cmp      r7, r3                   ; 02033C54 030057e1
	bne      .loc_02033C60            ; 02033C58 0000001a
	bl       Sub_02033B00             ; 02033C5C a7ffffeb
.loc_02033C60:
	ldr      r0, [r6]                 ; 02033C60 000096e5
	add      r0, r0, #1               ; 02033C64 010080e2
	sub      r8, r0, #1               ; 02033C68 018040e2
	str      r0, [r6]                 ; 02033C6C 000086e5
	cmp      r4, r8                   ; 02033C70 080054e1
	bge      .loc_02033CAC            ; 02033C74 0c0000aa
	mov      r0, r6                   ; 02033C78 0600a0e1
	add      r1, r4, #1               ; 02033C7C 011084e2
	bl       ArrayGetElement          ; 02033C80 dcffffeb
	mov      r7, r0                   ; 02033C84 0070a0e1
	mov      r0, r6                   ; 02033C88 0600a0e1
	mov      r1, r4                   ; 02033C8C 0410a0e1
	bl       ArrayGetElement          ; 02033C90 d8ffffeb
	mov      r1, r0                   ; 02033C94 0010a0e1
	ldr      r3, [r6, #8]             ; 02033C98 083096e5
	sub      r0, r8, r4               ; 02033C9C 040048e0
	mul      r2, r3, r0               ; 02033CA0 930002e0
	mov      r0, r7                   ; 02033CA4 0700a0e1
	bl       Memcpy_0201C5E0          ; 02033CA8 4ca2ffeb
.loc_02033CAC:
	mov      r0, r6                   ; 02033CAC 0600a0e1
	mov      r1, r5                   ; 02033CB0 0510a0e1
	mov      r2, r4                   ; 02033CB4 0420a0e1
	bl       Sub_02033B30             ; 02033CB8 9cffffeb
	pop      {r4, r5, r6, r7, r8, pc} ; 02033CBC f081bde8


Sub_02033CC0::
; General logic (not yet identified)
; arm at 0x02033CC0, 0x54 bytes
; calls: Memcpy_02033F9C, MathSdivSoft, Sub_02033C3C
; called from 2 known site(s)
	.arm
	push     {r4, r5, lr}             ; 02033CC0 30402de9
	sub      sp, sp, #0xc             ; 02033CC4 0cd04de2
	add      r3, sp, #8               ; 02033CC8 08308de2
	stm      sp, {r2, r3}             ; 02033CCC 0c008de8
	mov      r5, r0                   ; 02033CD0 0050a0e1
	mov      r4, r1                   ; 02033CD4 0140a0e1
	ldr      r1, [r5, #0x14]          ; 02033CD8 141095e5
	ldr      r2, [r5]                 ; 02033CDC 002095e5
	ldr      r3, [r5, #8]             ; 02033CE0 083095e5
	mov      r0, r4                   ; 02033CE4 0400a0e1
	bl       Memcpy_02033F9C          ; 02033CE8 ab0000eb
	ldr      r2, [r5, #0x14]          ; 02033CEC 142095e5
	ldr      r1, [r5, #8]             ; 02033CF0 081095e5
	sub      r0, r0, r2               ; 02033CF4 020040e0
	bl       MathSdivSoft             ; 02033CF8 9ac0ffeb
	mov      r2, r0                   ; 02033CFC 0020a0e1
	mov      r0, r5                   ; 02033D00 0500a0e1
	mov      r1, r4                   ; 02033D04 0410a0e1
	bl       Sub_02033C3C             ; 02033D08 cbffffeb
	add      sp, sp, #0xc             ; 02033D0C 0cd08de2
	pop      {r4, r5, pc}             ; 02033D10 3080bde8


Sub_02033D14::
; Uses multiply instructions
; arm at 0x02033D14, 0x58 bytes
; calls: ArrayGetElement, Memcpy_0201C5E0
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02033D14 f8402de9
	mov      r4, r0                   ; 02033D18 0040a0e1
	ldr      r2, [r4]                 ; 02033D1C 002094e5
	mov      r7, r1                   ; 02033D20 0170a0e1
	sub      r6, r2, #1               ; 02033D24 016042e2
	cmp      r7, r6                   ; 02033D28 060057e1
	bge      .loc_02033D5C            ; 02033D2C 0a0000aa
	bl       ArrayGetElement          ; 02033D30 b0ffffeb
	mov      r5, r0                   ; 02033D34 0050a0e1
	mov      r0, r4                   ; 02033D38 0400a0e1
	add      r1, r7, #1               ; 02033D3C 011087e2
	bl       ArrayGetElement          ; 02033D40 acffffeb
	mov      r1, r0                   ; 02033D44 0010a0e1
	ldr      r3, [r4, #8]             ; 02033D48 083094e5
	sub      r0, r6, r7               ; 02033D4C 070046e0
	mul      r2, r3, r0               ; 02033D50 930002e0
	mov      r0, r5                   ; 02033D54 0500a0e1
	bl       Memcpy_0201C5E0          ; 02033D58 20a2ffeb
.loc_02033D5C:
	ldr      r0, [r4]                 ; 02033D5C 000094e5
	sub      r0, r0, #1               ; 02033D60 010040e2
	str      r0, [r4]                 ; 02033D64 000084e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02033D68 f880bde8


Sub_02033D6C::
; General logic (not yet identified)
; arm at 0x02033D6C, 0x20 bytes
; calls: Sub_02033ADC, Sub_02033D14
; called from 12 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02033D6C 38402de9
	mov      r5, r0                   ; 02033D70 0050a0e1
	mov      r4, r1                   ; 02033D74 0140a0e1
	bl       Sub_02033ADC             ; 02033D78 57ffffeb
	mov      r0, r5                   ; 02033D7C 0500a0e1
	mov      r1, r4                   ; 02033D80 0410a0e1
	bl       Sub_02033D14             ; 02033D84 e2ffffeb
	pop      {r3, r4, r5, pc}         ; 02033D88 3880bde8


Sub_02033D8C::
; General logic (not yet identified)
; arm at 0x02033D8C, 0x2C bytes
; calls: Sub_02033ADC, Sub_02033B30
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02033D8C 70402de9
	mov      r4, r2                   ; 02033D90 0240a0e1
	mov      r5, r1                   ; 02033D94 0150a0e1
	mov      r6, r0                   ; 02033D98 0060a0e1
	mov      r1, r4                   ; 02033D9C 0410a0e1
	bl       Sub_02033ADC             ; 02033DA0 4dffffeb
	mov      r0, r6                   ; 02033DA4 0600a0e1
	mov      r1, r5                   ; 02033DA8 0510a0e1
	mov      r2, r4                   ; 02033DAC 0420a0e1
	bl       Sub_02033B30             ; 02033DB0 5effffeb
	pop      {r4, r5, r6, pc}         ; 02033DB4 7080bde8


Sub_02033DB8::
; Leaf function (calls nothing)
; arm at 0x02033DB8, 0x20 bytes
; called from 1 known site(s)
	.arm
	mov      r2, r0                   ; 02033DB8 0020a0e1
	mov      r3, r1                   ; 02033DBC 0130a0e1
	ldr      r0, [r2, #0x14]          ; 02033DC0 140092e5
	ldr      r1, [r2]                 ; 02033DC4 001092e5
	ldr      r2, [r2, #8]             ; 02033DC8 082092e5
	; func pointer
	ldr      ip, [pc]                 ; 02033DCC 00c09fe5
	bx       ip                       ; 02033DD0 1cff2fe1
	; func pointer -> Sub_0201E7D8
	.word    0x0201E7D8          ; 02033DD4


Sub_02033DD8::
; General logic (not yet identified)
; arm at 0x02033DD8, 0xB8 bytes
; calls: ArrayGetElement, Memcpy_02033F9C, Memcpy_02033F48, MathSdivSoft
; called from 14 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, lr} ; 02033DD8 f8412de9
	sub      sp, sp, #0xc             ; 02033DDC 0cd04de2
	mov      ip, #1                   ; 02033DE0 01c0a0e3
	movs     r7, r0                   ; 02033DE4 0070b0e1
	str      ip, [sp, #8]             ; 02033DE8 08c08de5
	ldrne    r8, [r7]                 ; 02033DEC 00809715
	mov      r6, r1                   ; 02033DF0 0160a0e1
	cmpne    r8, #0                   ; 02033DF4 00005813
	mov      r5, r2                   ; 02033DF8 0250a0e1
	mov      r4, r3                   ; 02033DFC 0340a0e1
	addeq    sp, sp, #0xc             ; 02033E00 0cd08d02
	mvneq    r0, #0                   ; 02033E04 0000e003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02033E08 f881bd08
	ldr      r1, [sp, #0x28]          ; 02033E0C 28109de5
	cmp      r1, #0                   ; 02033E10 000051e3
	mov      r1, r4                   ; 02033E14 0410a0e1
	beq      .loc_02033E44            ; 02033E18 0900000a
	bl       ArrayGetElement          ; 02033E1C 75ffffeb
	add      r1, sp, #8               ; 02033E20 08108de2
	str      r5, [sp]                 ; 02033E24 00508de5
	str      r1, [sp, #4]             ; 02033E28 04108de5
	mov      r1, r0                   ; 02033E2C 0010a0e1
	ldr      r3, [r7, #8]             ; 02033E30 083097e5
	mov      r0, r6                   ; 02033E34 0600a0e1
	sub      r2, r8, r4               ; 02033E38 042048e0
	bl       Memcpy_02033F9C          ; 02033E3C 560000eb
	b        .loc_02033E60            ; 02033E40 060000ea
.loc_02033E44:
	bl       ArrayGetElement          ; 02033E44 6bffffeb
	str      r5, [sp]                 ; 02033E48 00508de5
	mov      r1, r0                   ; 02033E4C 0010a0e1
	ldr      r3, [r7, #8]             ; 02033E50 083097e5
	mov      r0, r6                   ; 02033E54 0600a0e1
	sub      r2, r8, r4               ; 02033E58 042048e0
	bl       Memcpy_02033F48          ; 02033E5C 390000eb
.loc_02033E60:
	cmp      r0, #0                   ; 02033E60 000050e3
	ldrne    r1, [sp, #8]             ; 02033E64 08109d15
	cmpne    r1, #0                   ; 02033E68 00005113
	addeq    sp, sp, #0xc             ; 02033E6C 0cd08d02
	mvneq    r0, #0                   ; 02033E70 0000e003
	popeq    {r3, r4, r5, r6, r7, r8, pc} ; 02033E74 f881bd08
	ldr      r2, [r7, #0x14]          ; 02033E78 142097e5
	ldr      r1, [r7, #8]             ; 02033E7C 081097e5
	sub      r0, r0, r2               ; 02033E80 020040e0
	bl       MathSdivSoft             ; 02033E84 37c0ffeb
	add      sp, sp, #0xc             ; 02033E88 0cd08de2
	pop      {r3, r4, r5, r6, r7, r8, pc} ; 02033E8C f881bde8


Sub_02033E90::
; Contains a loop
; arm at 0x02033E90, 0x3C bytes
; calls: ArrayGetElement
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02033E90 f8402de9
	mov      r7, r0                   ; 02033E94 0070a0e1
	ldr      r0, [r7]                 ; 02033E98 000097e5
	mov      r6, r1                   ; 02033E9C 0160a0e1
	mov      r5, r2                   ; 02033EA0 0250a0e1
	subs     r4, r0, #1               ; 02033EA4 014050e2
	popmi    {r3, r4, r5, r6, r7, pc} ; 02033EA8 f880bd48
.loc_02033EAC:
	mov      r0, r7                   ; 02033EAC 0700a0e1
	mov      r1, r4                   ; 02033EB0 0410a0e1
	bl       ArrayGetElement          ; 02033EB4 4fffffeb
	mov      r1, r5                   ; 02033EB8 0510a0e1
	blx      r6                       ; 02033EBC 36ff2fe1
	subs     r4, r4, #1               ; 02033EC0 014054e2
	bpl      .loc_02033EAC            ; 02033EC4 f8ffff5a
	pop      {r3, r4, r5, r6, r7, pc} ; 02033EC8 f880bde8


Sub_02033ECC::
; Contains a loop
; arm at 0x02033ECC, 0x50 bytes
; calls: ArrayGetElement
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 02033ECC f0412de9
	mov      r8, r0                   ; 02033ED0 0080a0e1
	ldr      r0, [r8]                 ; 02033ED4 000098e5
	mov      r7, r1                   ; 02033ED8 0170a0e1
	mov      r6, r2                   ; 02033EDC 0260a0e1
	subs     r5, r0, #1               ; 02033EE0 015050e2
	bmi      .loc_02033F14            ; 02033EE4 0a00004a
.loc_02033EE8:
	mov      r0, r8                   ; 02033EE8 0800a0e1
	mov      r1, r5                   ; 02033EEC 0510a0e1
	bl       ArrayGetElement          ; 02033EF0 40ffffeb
	mov      r1, r6                   ; 02033EF4 0610a0e1
	mov      r4, r0                   ; 02033EF8 0040a0e1
	blx      r7                       ; 02033EFC 37ff2fe1
	cmp      r0, #0                   ; 02033F00 000050e3
	moveq    r0, r4                   ; 02033F04 0400a001
	popeq    {r4, r5, r6, r7, r8, pc} ; 02033F08 f081bd08
	subs     r5, r5, #1               ; 02033F0C 015055e2
	bpl      .loc_02033EE8            ; 02033F10 f4ffff5a
.loc_02033F14:
	mov      r0, #0                   ; 02033F14 0000a0e3
	pop      {r4, r5, r6, r7, r8, pc} ; 02033F18 f081bde8


Sub_02033F1C::
; Contains a loop
; arm at 0x02033F1C, 0x2C bytes
; calls: ArrayGetCount, Sub_02033D6C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02033F1C 38402de9
	mov      r5, r0                   ; 02033F20 0050a0e1
	bl       ArrayGetCount            ; 02033F24 31ffffeb
	subs     r4, r0, #1               ; 02033F28 014050e2
	popmi    {r3, r4, r5, pc}         ; 02033F2C 3880bd48
.loc_02033F30:
	mov      r0, r5                   ; 02033F30 0500a0e1
	mov      r1, r4                   ; 02033F34 0410a0e1
	bl       Sub_02033D6C             ; 02033F38 8bffffeb
	subs     r4, r4, #1               ; 02033F3C 014054e2
	bpl      .loc_02033F30            ; 02033F40 faffff5a
	pop      {r3, r4, r5, pc}         ; 02033F44 3880bde8


Memcpy_02033F48::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02033F48, 0x54 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02033F48 f0472de9
	mov      r8, r2                   ; 02033F4C 0280a0e1
	mov      sl, r0                   ; 02033F50 00a0a0e1
	mov      sb, r1                   ; 02033F54 0190a0e1
	mov      r7, r3                   ; 02033F58 0370a0e1
	cmp      r8, #0                   ; 02033F5C 000058e3
	ldr      r6, [sp, #0x20]          ; 02033F60 20609de5
	mov      r5, #0                   ; 02033F64 0050a0e3
	ble      .loc_02033F94            ; 02033F68 090000da
.loc_02033F6C:
	mul      r4, r7, r5               ; 02033F6C 970504e0
	mov      r0, sl                   ; 02033F70 0a00a0e1
	add      r1, sb, r4               ; 02033F74 041089e0
	blx      r6                       ; 02033F78 36ff2fe1
	cmp      r0, #0                   ; 02033F7C 000050e3
	addeq    r0, sb, r4               ; 02033F80 04008900
	popeq    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02033F84 f087bd08
	add      r5, r5, #1               ; 02033F88 015085e2
	cmp      r5, r8                   ; 02033F8C 080055e1
	blt      .loc_02033F6C            ; 02033F90 f5ffffba
.loc_02033F94:
	mov      r0, #0                   ; 02033F94 0000a0e3
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02033F98 f087bde8


Memcpy_02033F9C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Uses multiply instructions
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02033F9C, 0x64 bytes, class: memcpy
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02033F9C f84f2de9
	ldr      r7, [sp, #0x2c]          ; 02033FA0 2c709de5
	mov      r4, #0                   ; 02033FA4 0040a0e3
	mov      fp, r0                   ; 02033FA8 00b0a0e1
	mov      sl, r1                   ; 02033FAC 01a0a0e1
	mov      sb, r3                   ; 02033FB0 0390a0e1
	str      r4, [r7]                 ; 02033FB4 004087e5
	subs     r5, r2, #1               ; 02033FB8 015052e2
	ldr      r8, [sp, #0x28]          ; 02033FBC 28809de5
	bmi      .loc_02033FF8            ; 02033FC0 0c00004a
.loc_02033FC4:
	add      r0, r4, r5               ; 02033FC4 050084e0
	asr      r6, r0, #1               ; 02033FC8 c060a0e1
	mla      r0, r6, sb, sl           ; 02033FCC 96a920e0
	mov      r1, fp                   ; 02033FD0 0b10a0e1
	blx      r8                       ; 02033FD4 38ff2fe1
	cmp      r0, #0                   ; 02033FD8 000050e3
	moveq    r1, #1                   ; 02033FDC 0110a003
	streq    r1, [r7]                 ; 02033FE0 00108705
	cmp      r0, #0                   ; 02033FE4 000050e3
	addlt    r4, r6, #1               ; 02033FE8 014086b2
	subge    r5, r6, #1               ; 02033FEC 015046a2
	cmp      r4, r5                   ; 02033FF0 050054e1
	ble      .loc_02033FC4            ; 02033FF4 f2ffffda
.loc_02033FF8:
	mla      r0, r4, sb, sl           ; 02033FF8 94a920e0
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02033FFC f88fbde8


Sub_02034000::
; General logic (not yet identified)
; arm at 0x02034000, 0x28 bytes
; calls: Sub_02034028
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02034000 08402de9
	sub      sp, sp, #8               ; 02034004 08d04de2
	ldr      ip, [sp, #0x10]          ; 02034008 10c09de5
	str      r3, [sp]                 ; 0203400C 00308de5
	mov      r3, r2                   ; 02034010 0230a0e1
	mov      r2, #4                   ; 02034014 0420a0e3
	str      ip, [sp, #4]             ; 02034018 04c08de5
	bl       Sub_02034028             ; 0203401C 010000eb
	add      sp, sp, #8               ; 02034020 08d08de2
	pop      {r3, pc}                 ; 02034024 0880bde8


Sub_02034028::
; Contains a loop
; arm at 0x02034028, 0x7C bytes
; calls: Sub_02035FB4, Sub_02033B54
; called from 4 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02034028 f0472de9
	mov      sl, r0                   ; 0203402C 00a0a0e1
	mov      sb, r1                   ; 02034030 0190a0e1
	mov      r0, #0x14                ; 02034034 1400a0e3
	mov      r8, r2                   ; 02034038 0280a0e1
	mov      r7, r3                   ; 0203403C 0370a0e1
	ldr      r6, [sp, #0x24]          ; 02034040 24609de5
	bl       Sub_02035FB4             ; 02034044 da0700eb
	mov      r4, r0                   ; 02034048 0040a0e1
	lsl      r0, sb, #2               ; 0203404C 0901a0e1
	bl       Sub_02035FB4             ; 02034050 d70700eb
	str      r0, [r4]                 ; 02034054 000084e5
	cmp      sb, #0                   ; 02034058 000059e3
	mov      r5, #0                   ; 0203405C 0050a0e3
	ble      .loc_02034088            ; 02034060 080000da
.loc_02034064:
	mov      r0, sl                   ; 02034064 0a00a0e1
	mov      r1, r8                   ; 02034068 0810a0e1
	mov      r2, r6                   ; 0203406C 0620a0e1
	bl       Sub_02033B54             ; 02034070 b7feffeb
	ldr      r1, [r4]                 ; 02034074 001094e5
	str      r0, [r1, r5, lsl #2]     ; 02034078 050181e7
	add      r5, r5, #1               ; 0203407C 015085e2
	cmp      r5, sb                   ; 02034080 090055e1
	blt      .loc_02034064            ; 02034084 f6ffffba
.loc_02034088:
	str      sb, [r4, #4]             ; 02034088 049084e5
	ldr      r0, [sp, #0x20]          ; 0203408C 20009de5
	str      r6, [r4, #8]             ; 02034090 086084e5
	str      r0, [r4, #0x10]          ; 02034094 100084e5
	mov      r0, r4                   ; 02034098 0400a0e1
	str      r7, [r4, #0xc]           ; 0203409C 0c7084e5
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 020340A0 f087bde8


Sub_020340A4::
; Contains a loop
; arm at 0x020340A4, 0x4C bytes
; calls: Sub_02033BA8, Sub_02035FE4
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020340A4 38402de9
	movs     r5, r0                   ; 020340A8 0050b0e1
	popeq    {r3, r4, r5, pc}         ; 020340AC 3880bd08
	ldr      r0, [r5, #4]             ; 020340B0 040095e5
	mov      r4, #0                   ; 020340B4 0040a0e3
	cmp      r0, #0                   ; 020340B8 000050e3
	ble      .loc_020340DC            ; 020340BC 060000da
.loc_020340C0:
	ldr      r0, [r5]                 ; 020340C0 000095e5
	ldr      r0, [r0, r4, lsl #2]     ; 020340C4 040190e7
	bl       Sub_02033BA8             ; 020340C8 b6feffeb
	ldr      r0, [r5, #4]             ; 020340CC 040095e5
	add      r4, r4, #1               ; 020340D0 014084e2
	cmp      r4, r0                   ; 020340D4 000054e1
	blt      .loc_020340C0            ; 020340D8 f8ffffba
.loc_020340DC:
	ldr      r0, [r5]                 ; 020340DC 000095e5
	bl       Sub_02035FE4             ; 020340E0 bf0700eb
	mov      r0, r5                   ; 020340E4 0500a0e1
	bl       Sub_02035FE4             ; 020340E8 bd0700eb
	pop      {r3, r4, r5, pc}         ; 020340EC 3880bde8


Sub_020340F0::
; Contains a loop
; arm at 0x020340F0, 0x4C bytes
; calls: ArrayGetCount
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020340F0 70402de9
	movs     r6, r0                   ; 020340F4 0060b0e1
	mov      r5, #0                   ; 020340F8 0050a0e3
	moveq    r0, r5                   ; 020340FC 0500a001
	popeq    {r4, r5, r6, pc}         ; 02034100 7080bd08
	ldr      r0, [r6, #4]             ; 02034104 040096e5
	mov      r4, r5                   ; 02034108 0540a0e1
	cmp      r0, #0                   ; 0203410C 000050e3
	ble      .loc_02034134            ; 02034110 070000da
.loc_02034114:
	ldr      r0, [r6]                 ; 02034114 000096e5
	ldr      r0, [r0, r4, lsl #2]     ; 02034118 040190e7
	bl       ArrayGetCount            ; 0203411C b3feffeb
	ldr      r1, [r6, #4]             ; 02034120 041096e5
	add      r4, r4, #1               ; 02034124 014084e2
	cmp      r4, r1                   ; 02034128 010054e1
	add      r5, r5, r0               ; 0203412C 005085e0
	blt      .loc_02034114            ; 02034130 f7ffffba
.loc_02034134:
	mov      r0, r5                   ; 02034134 0500a0e1
	pop      {r4, r5, r6, pc}         ; 02034138 7080bde8


Sub_0203413C::
; General logic (not yet identified)
; arm at 0x0203413C, 0x70 bytes
; calls: Sub_02033DD8, Sub_02033C24, Sub_02033D8C
; called from 5 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0203413C f8402de9
	movs     r7, r0                   ; 02034140 0070b0e1
	mov      r4, r1                   ; 02034144 0140a0e1
	popeq    {r3, r4, r5, r6, r7, pc} ; 02034148 f880bd08
	ldr      r1, [r7, #4]             ; 0203414C 041097e5
	ldr      r2, [r7, #0xc]           ; 02034150 0c2097e5
	mov      r0, r4                   ; 02034154 0400a0e1
	blx      r2                       ; 02034158 32ff2fe1
	mov      r5, #0                   ; 0203415C 0050a0e3
	str      r5, [sp]                 ; 02034160 00508de5
	ldr      r1, [r7]                 ; 02034164 001097e5
	mov      r6, r0                   ; 02034168 0060a0e1
	ldr      r0, [r1, r6, lsl #2]     ; 0203416C 060191e7
	ldr      r2, [r7, #0x10]          ; 02034170 102097e5
	mov      r1, r4                   ; 02034174 0410a0e1
	mov      r3, r5                   ; 02034178 0530a0e1
	bl       Sub_02033DD8             ; 0203417C 15ffffeb
	mov      r2, r0                   ; 02034180 0020a0e1
	sub      r0, r5, #1               ; 02034184 010045e2
	cmp      r2, r0                   ; 02034188 000052e1
	ldr      r0, [r7]                 ; 0203418C 000097e5
	mov      r1, r4                   ; 02034190 0410a0e1
	ldr      r0, [r0, r6, lsl #2]     ; 02034194 060190e7
	bne      .loc_020341A4            ; 02034198 0100001a
	bl       Sub_02033C24             ; 0203419C a0feffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020341A0 f880bde8
.loc_020341A4:
	bl       Sub_02033D8C             ; 020341A4 f8feffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 020341A8 f880bde8


Sub_020341AC::
; General logic (not yet identified)
; arm at 0x020341AC, 0x70 bytes
; calls: Sub_02033DD8, Sub_02033D6C
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020341AC f8402de9
	movs     r7, r0                   ; 020341B0 0070b0e1
	mov      r6, r1                   ; 020341B4 0160a0e1
	moveq    r0, #0                   ; 020341B8 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 020341BC f880bd08
	ldr      r1, [r7, #4]             ; 020341C0 041097e5
	ldr      r2, [r7, #0xc]           ; 020341C4 0c2097e5
	mov      r0, r6                   ; 020341C8 0600a0e1
	blx      r2                       ; 020341CC 32ff2fe1
	mov      r4, #0                   ; 020341D0 0040a0e3
	str      r4, [sp]                 ; 020341D4 00408de5
	ldr      r1, [r7]                 ; 020341D8 001097e5
	mov      r5, r0                   ; 020341DC 0050a0e1
	ldr      r0, [r1, r5, lsl #2]     ; 020341E0 050191e7
	ldr      r2, [r7, #0x10]          ; 020341E4 102097e5
	mov      r1, r6                   ; 020341E8 0610a0e1
	mov      r3, r4                   ; 020341EC 0430a0e1
	bl       Sub_02033DD8             ; 020341F0 f8feffeb
	mov      r1, r0                   ; 020341F4 0010a0e1
	sub      r0, r4, #1               ; 020341F8 010044e2
	cmp      r1, r0                   ; 020341FC 000051e1
	moveq    r0, r4                   ; 02034200 0400a001
	popeq    {r3, r4, r5, r6, r7, pc} ; 02034204 f880bd08
	ldr      r0, [r7]                 ; 02034208 000097e5
	ldr      r0, [r0, r5, lsl #2]     ; 0203420C 050190e7
	bl       Sub_02033D6C             ; 02034210 d5feffeb
	mov      r0, #1                   ; 02034214 0100a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02034218 f880bde8


Sub_0203421C::
; General logic (not yet identified)
; arm at 0x0203421C, 0x70 bytes
; calls: Sub_02033DD8, ArrayGetElement
; called from 6 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0203421C f8402de9
	movs     r7, r0                   ; 02034220 0070b0e1
	mov      r6, r1                   ; 02034224 0160a0e1
	moveq    r0, #0                   ; 02034228 0000a003
	popeq    {r3, r4, r5, r6, r7, pc} ; 0203422C f880bd08
	ldr      r1, [r7, #4]             ; 02034230 041097e5
	ldr      r2, [r7, #0xc]           ; 02034234 0c2097e5
	mov      r0, r6                   ; 02034238 0600a0e1
	blx      r2                       ; 0203423C 32ff2fe1
	mov      r5, #0                   ; 02034240 0050a0e3
	str      r5, [sp]                 ; 02034244 00508de5
	ldr      r1, [r7]                 ; 02034248 001097e5
	mov      r4, r0                   ; 0203424C 0040a0e1
	ldr      r0, [r1, r4, lsl #2]     ; 02034250 040191e7
	ldr      r2, [r7, #0x10]          ; 02034254 102097e5
	mov      r1, r6                   ; 02034258 0610a0e1
	mov      r3, r5                   ; 0203425C 0530a0e1
	bl       Sub_02033DD8             ; 02034260 dcfeffeb
	mov      r1, r0                   ; 02034264 0010a0e1
	sub      r0, r5, #1               ; 02034268 010045e2
	cmp      r1, r0                   ; 0203426C 000051e1
	beq      .loc_02034284            ; 02034270 0300000a
	ldr      r0, [r7]                 ; 02034274 000097e5
	ldr      r0, [r0, r4, lsl #2]     ; 02034278 040190e7
	bl       ArrayGetElement          ; 0203427C 5dfeffeb
	mov      r5, r0                   ; 02034280 0050a0e1
.loc_02034284:
	mov      r0, r5                   ; 02034284 0500a0e1
	pop      {r3, r4, r5, r6, r7, pc} ; 02034288 f880bde8


Sub_0203428C::
; Contains a loop
; arm at 0x0203428C, 0x48 bytes
; calls: Sub_02033E90
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0203428C f8402de9
	mov      r7, r0                   ; 02034290 0070a0e1
	ldr      r0, [r7, #4]             ; 02034294 040097e5
	mov      r6, r1                   ; 02034298 0160a0e1
	mov      r5, r2                   ; 0203429C 0250a0e1
	mov      r4, #0                   ; 020342A0 0040a0e3
	cmp      r0, #0                   ; 020342A4 000050e3
	pople    {r3, r4, r5, r6, r7, pc} ; 020342A8 f880bdd8
.loc_020342AC:
	ldr      r0, [r7]                 ; 020342AC 000097e5
	mov      r1, r6                   ; 020342B0 0610a0e1
	ldr      r0, [r0, r4, lsl #2]     ; 020342B4 040190e7
	mov      r2, r5                   ; 020342B8 0520a0e1
	bl       Sub_02033E90             ; 020342BC f3feffeb
	ldr      r0, [r7, #4]             ; 020342C0 040097e5
	add      r4, r4, #1               ; 020342C4 014084e2
	cmp      r4, r0                   ; 020342C8 000054e1
	blt      .loc_020342AC            ; 020342CC f6ffffba
	pop      {r3, r4, r5, r6, r7, pc} ; 020342D0 f880bde8


Sub_020342D4::
; Contains a loop
; arm at 0x020342D4, 0x54 bytes
; calls: Sub_02033ECC
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020342D4 f8402de9
	mov      r7, r0                   ; 020342D8 0070a0e1
	ldr      r0, [r7, #4]             ; 020342DC 040097e5
	mov      r6, r1                   ; 020342E0 0160a0e1
	mov      r5, r2                   ; 020342E4 0250a0e1
	cmp      r0, #0                   ; 020342E8 000050e3
	mov      r4, #0                   ; 020342EC 0040a0e3
	ble      .loc_02034320            ; 020342F0 0a0000da
.loc_020342F4:
	ldr      r0, [r7]                 ; 020342F4 000097e5
	mov      r1, r6                   ; 020342F8 0610a0e1
	ldr      r0, [r0, r4, lsl #2]     ; 020342FC 040190e7
	mov      r2, r5                   ; 02034300 0520a0e1
	bl       Sub_02033ECC             ; 02034304 f0feffeb
	cmp      r0, #0                   ; 02034308 000050e3
	popne    {r3, r4, r5, r6, r7, pc} ; 0203430C f880bd18
	ldr      r0, [r7, #4]             ; 02034310 040097e5
	add      r4, r4, #1               ; 02034314 014084e2
	cmp      r4, r0                   ; 02034318 000054e1
	blt      .loc_020342F4            ; 0203431C f4ffffba
.loc_02034320:
	mov      r0, #0                   ; 02034320 0000a0e3
	pop      {r3, r4, r5, r6, r7, pc} ; 02034324 f880bde8


Sub_02034328::
; Leaf function (calls nothing)
; arm at 0x02034328, 0x44 bytes
; called from 1 known site(s)
	.arm
	push     {r3, lr}                 ; 02034328 08402de9
	ldr      ip, [pc, #0x28]          ; 0203432C 28c09fe5
	mov      lr, #0                   ; 02034330 00e0a0e3
	ldr      r3, [pc, #0x24]          ; 02034334 24309fe5
	ldr      r2, [pc, #0x24]          ; 02034338 24209fe5
	ldr      r1, [pc, #0x24]          ; 0203433C 24109fe5
	str      lr, [r0, #0x14]          ; 02034340 14e080e5
	str      lr, [r0, #0x10]          ; 02034344 10e080e5
	str      ip, [r0]                 ; 02034348 00c080e5
	str      r3, [r0, #4]             ; 0203434C 043080e5
	str      r2, [r0, #8]             ; 02034350 082080e5
	str      r1, [r0, #0xc]           ; 02034354 0c1080e5
	pop      {r3, pc}                 ; 02034358 0880bde8
	.word    0x67452301          ; 0203435C
	.word    0xEFCDAB89          ; 02034360
	.word    0x98BADCFE          ; 02034364
	.word    0x10325476          ; 02034368


Sub_0203436C::
; Contains a loop
; arm at 0x0203436C, 0xB8 bytes
; calls: Thunk_0203522C, Sub_020344A4
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0203436C f8402de9
	mov      r7, r0                   ; 02034370 0070a0e1
	ldr      r3, [r7, #0x10]          ; 02034374 103097e5
	mov      r5, r2                   ; 02034378 0250a0e1
	add      r0, r3, r5, lsl #3       ; 0203437C 850183e0
	str      r0, [r7, #0x10]          ; 02034380 100087e5
	cmp      r0, r5, lsl #3           ; 02034384 850150e1
	ldrlo    r0, [r7, #0x14]          ; 02034388 14009735
	lsr      r2, r3, #3               ; 0203438C a321a0e1
	addlo    r0, r0, #1               ; 02034390 01008032
	strlo    r0, [r7, #0x14]          ; 02034394 14008735
	ldr      r0, [r7, #0x14]          ; 02034398 140097e5
	and      r3, r2, #0x3f            ; 0203439C 3f3002e2
	rsb      r4, r3, #0x40            ; 020343A0 404063e2
	add      r0, r0, r5, lsr #29      ; 020343A4 a50e80e0
	mov      r6, r1                   ; 020343A8 0160a0e1
	str      r0, [r7, #0x14]          ; 020343AC 140087e5
	cmp      r5, r4                   ; 020343B0 040055e1
	blo      .loc_02034408            ; 020343B4 1300003a
	add      r0, r7, #0x18            ; 020343B8 180087e2
	mov      r1, r6                   ; 020343BC 0610a0e1
	mov      r2, r4                   ; 020343C0 0420a0e1
	add      r0, r0, r3               ; 020343C4 030080e0
	bl       Thunk_0203522C           ; 020343C8 970300eb
	mov      r0, r7                   ; 020343CC 0700a0e1
	add      r1, r7, #0x18            ; 020343D0 181087e2
	bl       Sub_020344A4             ; 020343D4 320000eb
	add      r0, r4, #0x3f            ; 020343D8 3f0084e2
	cmp      r0, r5                   ; 020343DC 050050e1
	bhs      .loc_02034400            ; 020343E0 0600002a
.loc_020343E4:
	mov      r0, r7                   ; 020343E4 0700a0e1
	add      r1, r6, r4               ; 020343E8 041086e0
	bl       Sub_020344A4             ; 020343EC 2c0000eb
	add      r4, r4, #0x40            ; 020343F0 404084e2
	add      r0, r4, #0x3f            ; 020343F4 3f0084e2
	cmp      r0, r5                   ; 020343F8 050050e1
	blo      .loc_020343E4            ; 020343FC f8ffff3a
.loc_02034400:
	mov      r3, #0                   ; 02034400 0030a0e3
	b        .loc_0203440C            ; 02034404 000000ea
.loc_02034408:
	mov      r4, #0                   ; 02034408 0040a0e3
.loc_0203440C:
	add      r0, r7, #0x18            ; 0203440C 180087e2
	add      r0, r0, r3               ; 02034410 030080e0
	add      r1, r6, r4               ; 02034414 041086e0
	sub      r2, r5, r4               ; 02034418 042045e0
	bl       Thunk_0203522C           ; 0203441C 820300eb
	pop      {r3, r4, r5, r6, r7, pc} ; 02034420 f880bde8


Sub_02034424::
; General logic (not yet identified)
; arm at 0x02034424, 0x80 bytes
; calls: Memcpy_02035188, Sub_0203436C, Thunk_02035238
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02034424 38402de9
	sub      sp, sp, #8               ; 02034428 08d04de2
	mov      r4, r1                   ; 0203442C 0140a0e1
	mov      r5, r0                   ; 02034430 0050a0e1
	add      r0, sp, #0               ; 02034434 00008de2
	add      r1, r4, #0x10            ; 02034438 101084e2
	mov      r2, #8                   ; 0203443C 0820a0e3
	bl       Memcpy_02035188          ; 02034440 500300eb
	ldr      r0, [r4, #0x10]          ; 02034444 100094e5
	; ptr 0x0214C2BC
	ldr      r1, [pc, #0x50]          ; 02034448 50109fe5
	lsr      r0, r0, #3               ; 0203444C a001a0e1
	and      r0, r0, #0x3f            ; 02034450 3f0000e2
	rsb      r2, r0, #0x38            ; 02034454 382060e2
	cmp      r0, #0x38                ; 02034458 380050e3
	rsbhs    r2, r0, #0x78            ; 0203445C 78206022
	mov      r0, r4                   ; 02034460 0400a0e1
	bl       Sub_0203436C             ; 02034464 c0ffffeb
	add      r1, sp, #0               ; 02034468 00108de2
	mov      r0, r4                   ; 0203446C 0400a0e1
	mov      r2, #8                   ; 02034470 0820a0e3
	bl       Sub_0203436C             ; 02034474 bcffffeb
	mov      r0, r5                   ; 02034478 0500a0e1
	mov      r1, r4                   ; 0203447C 0410a0e1
	mov      r2, #0x10                ; 02034480 1020a0e3
	bl       Memcpy_02035188          ; 02034484 3f0300eb
	mov      r0, r4                   ; 02034488 0400a0e1
	mov      r1, #0                   ; 0203448C 0010a0e3
	mov      r2, #0x58                ; 02034490 5820a0e3
	bl       Thunk_02035238           ; 02034494 670300eb
	add      sp, sp, #8               ; 02034498 08d08de2
	pop      {r3, r4, r5, pc}         ; 0203449C 3880bde8
	.word    0x0214C2BC          ; 020344A0


Sub_020344A4::
; General logic (not yet identified)
; arm at 0x020344A4, 0xCE4 bytes
; calls: Memcpy_020351E0, Thunk_02035238
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 020344A4 f04f2de9
	sub      sp, sp, #0x74            ; 020344A8 74d04de2
	mov      r4, r0                   ; 020344AC 0040a0e1
	add      r5, sp, #0x34            ; 020344B0 34508de2
	mov      fp, #0x40                ; 020344B4 40b0a0e3
	mov      r0, r5                   ; 020344B8 0500a0e1
	mov      r2, fp                   ; 020344BC 0b20a0e1
	ldr      r7, [r4, #0xc]           ; 020344C0 0c7094e5
	ldm      r4, {r6, sb, sl}         ; 020344C4 400694e8
	bl       Memcpy_020351E0          ; 020344C8 440300eb
	mvn      r0, sb                   ; 020344CC 0900e0e1
	and      r1, sb, sl               ; 020344D0 0a1009e0
	and      r0, r0, r7               ; 020344D4 070000e0
	orr      r1, r1, r0               ; 020344D8 001081e1
	ldr      r8, [sp, #0x34]          ; 020344DC 34809de5
	ldr      r0, [pc, #0xba0]         ; 020344E0 a00b9fe5
	add      r1, r8, r1               ; 020344E4 011088e0
	add      r0, r1, r0               ; 020344E8 000081e0
	add      r1, r6, r0               ; 020344EC 001086e0
	lsr      r0, r1, #0x19            ; 020344F0 a10ca0e1
	orr      r0, r0, r1, lsl #7       ; 020344F4 810380e1
	add      r1, r0, sb               ; 020344F8 091080e0
	mvn      r0, r1                   ; 020344FC 0100e0e1
	and      r2, r1, sb               ; 02034500 092001e0
	and      r0, r0, sl               ; 02034504 0a0000e0
	orr      r3, r2, r0               ; 02034508 003082e1
	ldr      r0, [sp, #0x38]          ; 0203450C 38009de5
	str      r0, [sp]                 ; 02034510 00008de5
	ldr      r2, [sp]                 ; 02034514 00209de5
	mov      r0, r5                   ; 02034518 0500a0e1
	add      r6, r2, r3               ; 0203451C 036082e0
	ldr      r3, [sp, #0x3c]          ; 02034520 3c309de5
	ldr      r5, [pc, #0xb60]         ; 02034524 605b9fe5
	str      r3, [sp, #4]             ; 02034528 04308de5
	add      r3, r6, r5               ; 0203452C 053086e0
	add      r5, r7, r3               ; 02034530 035087e0
	lsr      r3, r5, #0x14            ; 02034534 253aa0e1
	orr      r3, r3, r5, lsl #12      ; 02034538 053683e1
	mov      r2, fp                   ; 0203453C 0b20a0e1
	add      fp, r3, r1               ; 02034540 01b083e0
	mvn      r3, fp                   ; 02034544 0b30e0e1
	and      r5, fp, r1               ; 02034548 01500be0
	and      r3, r3, sb               ; 0203454C 093003e0
	orr      r5, r5, r3               ; 02034550 035085e1
	ldr      r3, [sp, #4]             ; 02034554 04309de5
	ldr      r7, [sp, #0x40]          ; 02034558 40709de5
	add      r5, r3, r5               ; 0203455C 055083e0
	ldr      r3, [pc, #0xb28]         ; 02034560 283b9fe5
	add      r3, r5, r3               ; 02034564 033085e0
	add      r5, sl, r3               ; 02034568 03508ae0
	lsr      r3, r5, #0xf             ; 0203456C a537a0e1
	orr      r3, r3, r5, lsl #17      ; 02034570 853883e1
	add      sl, r3, fp               ; 02034574 0ba083e0
	mvn      r3, sl                   ; 02034578 0a30e0e1
	and      r5, sl, fp               ; 0203457C 0b500ae0
	and      r3, r3, r1               ; 02034580 013003e0
	orr      r3, r5, r3               ; 02034584 033085e1
	add      r6, r7, r3               ; 02034588 036087e0
	ldr      r3, [sp, #0x44]          ; 0203458C 44309de5
	ldr      r5, [pc, #0xafc]         ; 02034590 fc5a9fe5
	str      r3, [sp, #8]             ; 02034594 08308de5
	add      r3, r6, r5               ; 02034598 053086e0
	add      r5, sb, r3               ; 0203459C 035089e0
	lsr      r3, r5, #0xa             ; 020345A0 2535a0e1
	orr      r3, r3, r5, lsl #22      ; 020345A4 053b83e1
	add      r5, r3, sl               ; 020345A8 0a5083e0
	mvn      r3, r5                   ; 020345AC 0530e0e1
	and      r6, r5, sl               ; 020345B0 0a6005e0
	and      r3, r3, fp               ; 020345B4 0b3003e0
	orr      r6, r6, r3               ; 020345B8 036086e1
	ldr      r3, [sp, #8]             ; 020345BC 08309de5
	add      sb, r3, r6               ; 020345C0 069083e0
	ldr      r3, [pc, #0xacc]         ; 020345C4 cc3a9fe5
	ldr      r6, [sp, #0x48]          ; 020345C8 48609de5
	add      r3, sb, r3               ; 020345CC 033089e0
	add      r3, r1, r3               ; 020345D0 033081e0
	lsr      r1, r3, #0x19            ; 020345D4 a31ca0e1
	orr      r1, r1, r3, lsl #7       ; 020345D8 831381e1
	add      r3, r1, r5               ; 020345DC 053081e0
	mvn      r1, r3                   ; 020345E0 0310e0e1
	and      sb, r3, r5               ; 020345E4 059003e0
	and      r1, r1, sl               ; 020345E8 0a1001e0
	orr      r1, sb, r1               ; 020345EC 011089e1
	add      ip, r6, r1               ; 020345F0 01c086e0
	ldr      r1, [sp, #0x4c]          ; 020345F4 4c109de5
	ldr      sb, [pc, #0xa9c]         ; 020345F8 9c9a9fe5
	str      r1, [sp, #0xc]           ; 020345FC 0c108de5
	add      r1, ip, sb               ; 02034600 09108ce0
	add      sb, fp, r1               ; 02034604 01908be0
	lsr      r1, sb, #0x14            ; 02034608 291aa0e1
	orr      r1, r1, sb, lsl #12      ; 0203460C 091681e1
	add      r1, r1, r3               ; 02034610 031081e0
	mvn      sb, r1                   ; 02034614 0190e0e1
	and      fp, r1, r3               ; 02034618 03b001e0
	and      sb, sb, r5               ; 0203461C 059009e0
	orr      fp, fp, sb               ; 02034620 09b08be1
	ldr      sb, [sp, #0xc]           ; 02034624 0c909de5
	add      ip, sb, fp               ; 02034628 0bc089e0
	ldr      sb, [sp, #0x50]          ; 0203462C 50909de5
	ldr      fp, [pc, #0xa68]         ; 02034630 68ba9fe5
	str      sb, [sp, #0x10]          ; 02034634 10908de5
	add      sb, ip, fp               ; 02034638 0b908ce0
	add      sl, sl, sb               ; 0203463C 09a08ae0
	lsr      sb, sl, #0xf             ; 02034640 aa97a0e1
	orr      sb, sb, sl, lsl #17      ; 02034644 8a9889e1
	add      sb, sb, r1               ; 02034648 019089e0
	mvn      sl, sb                   ; 0203464C 09a0e0e1
	and      fp, sb, r1               ; 02034650 01b009e0
	and      sl, sl, r3               ; 02034654 03a00ae0
	orr      fp, fp, sl               ; 02034658 0ab08be1
	ldr      sl, [sp, #0x10]          ; 0203465C 10a09de5
	add      ip, sl, fp               ; 02034660 0bc08ae0
	ldr      sl, [sp, #0x54]          ; 02034664 54a09de5
	ldr      fp, [pc, #0xa34]         ; 02034668 34ba9fe5
	str      sl, [sp, #0x14]          ; 0203466C 14a08de5
	add      sl, ip, fp               ; 02034670 0ba08ce0
	add      sl, r5, sl               ; 02034674 0aa085e0
	lsr      r5, sl, #0xa             ; 02034678 2a55a0e1
	orr      r5, r5, sl, lsl #22      ; 0203467C 0a5b85e1
	add      r5, r5, sb               ; 02034680 095085e0
	mvn      sl, r5                   ; 02034684 05a0e0e1
	and      fp, r5, sb               ; 02034688 09b005e0
	and      sl, sl, r1               ; 0203468C 01a00ae0
	orr      fp, fp, sl               ; 02034690 0ab08be1
	ldr      sl, [sp, #0x14]          ; 02034694 14a09de5
	add      ip, sl, fp               ; 02034698 0bc08ae0
	ldr      sl, [sp, #0x58]          ; 0203469C 58a09de5
	ldr      fp, [pc, #0xa00]         ; 020346A0 00ba9fe5
	str      sl, [sp, #0x18]          ; 020346A4 18a08de5
	add      sl, ip, fp               ; 020346A8 0ba08ce0
	add      sl, r3, sl               ; 020346AC 0aa083e0
	lsr      r3, sl, #0x19            ; 020346B0 aa3ca0e1
	orr      r3, r3, sl, lsl #7       ; 020346B4 8a3383e1
	add      r3, r3, r5               ; 020346B8 053083e0
	mvn      sl, r3                   ; 020346BC 03a0e0e1
	and      fp, r3, r5               ; 020346C0 05b003e0
	and      sl, sl, sb               ; 020346C4 09a00ae0
	orr      fp, fp, sl               ; 020346C8 0ab08be1
	ldr      sl, [sp, #0x18]          ; 020346CC 18a09de5
	add      ip, sl, fp               ; 020346D0 0bc08ae0
	ldr      sl, [sp, #0x5c]          ; 020346D4 5ca09de5
	ldr      fp, [pc, #0x9cc]         ; 020346D8 ccb99fe5
	str      sl, [sp, #0x1c]          ; 020346DC 1ca08de5
	add      sl, ip, fp               ; 020346E0 0ba08ce0
	add      sl, r1, sl               ; 020346E4 0aa081e0
	lsr      r1, sl, #0x14            ; 020346E8 2a1aa0e1
	orr      r1, r1, sl, lsl #12      ; 020346EC 0a1681e1
	add      r1, r1, r3               ; 020346F0 031081e0
	mvn      sl, r1                   ; 020346F4 01a0e0e1
	and      fp, r1, r3               ; 020346F8 03b001e0
	and      sl, sl, r5               ; 020346FC 05a00ae0
	orr      fp, fp, sl               ; 02034700 0ab08be1
	ldr      sl, [sp, #0x1c]          ; 02034704 1ca09de5
	add      ip, sl, fp               ; 02034708 0bc08ae0
	ldr      sl, [sp, #0x60]          ; 0203470C 60a09de5
	ldr      fp, [pc, #0x998]         ; 02034710 98b99fe5
	str      sl, [sp, #0x20]          ; 02034714 20a08de5
	add      sl, ip, fp               ; 02034718 0ba08ce0
	add      sl, sb, sl               ; 0203471C 0aa089e0
	lsr      sb, sl, #0xf             ; 02034720 aa97a0e1
	orr      sb, sb, sl, lsl #17      ; 02034724 8a9889e1
	add      sl, sb, r1               ; 02034728 01a089e0
	mvn      sb, sl                   ; 0203472C 0a90e0e1
	and      fp, sl, r1               ; 02034730 01b00ae0
	and      sb, sb, r3               ; 02034734 039009e0
	orr      fp, fp, sb               ; 02034738 09b08be1
	ldr      sb, [sp, #0x20]          ; 0203473C 20909de5
	add      ip, sb, fp               ; 02034740 0bc089e0
	ldr      sb, [sp, #0x64]          ; 02034744 64909de5
	ldr      fp, [pc, #0x964]         ; 02034748 64b99fe5
	str      sb, [sp, #0x24]          ; 0203474C 24908de5
	add      sb, ip, fp               ; 02034750 0b908ce0
	add      sb, r5, sb               ; 02034754 099085e0
	lsr      r5, sb, #0xa             ; 02034758 2955a0e1
	orr      r5, r5, sb, lsl #22      ; 0203475C 095b85e1
	add      r5, r5, sl               ; 02034760 0a5085e0
	mvn      sb, r5                   ; 02034764 0590e0e1
	and      fp, r5, sl               ; 02034768 0ab005e0
	and      sb, sb, r1               ; 0203476C 019009e0
	orr      fp, fp, sb               ; 02034770 09b08be1
	ldr      sb, [sp, #0x24]          ; 02034774 24909de5
	add      ip, sb, fp               ; 02034778 0bc089e0
	ldr      sb, [sp, #0x68]          ; 0203477C 68909de5
	ldr      fp, [pc, #0x930]         ; 02034780 30b99fe5
	str      sb, [sp, #0x28]          ; 02034784 28908de5
	add      sb, ip, fp               ; 02034788 0b908ce0
	add      sb, r3, sb               ; 0203478C 099083e0
	lsr      r3, sb, #0x19            ; 02034790 a93ca0e1
	orr      r3, r3, sb, lsl #7       ; 02034794 893383e1
	add      lr, r3, r5               ; 02034798 05e083e0
	mvn      r3, lr                   ; 0203479C 0e30e0e1
	and      sb, lr, r5               ; 020347A0 05900ee0
	and      r3, r3, sl               ; 020347A4 0a3003e0
	orr      sb, sb, r3               ; 020347A8 039089e1
	ldr      r3, [sp, #0x28]          ; 020347AC 28309de5
	add      fp, r3, sb               ; 020347B0 09b083e0
	ldr      r3, [sp, #0x6c]          ; 020347B4 6c309de5
	ldr      sb, [pc, #0x8fc]         ; 020347B8 fc989fe5
	str      r3, [sp, #0x2c]          ; 020347BC 2c308de5
	add      r3, fp, sb               ; 020347C0 09308be0
	add      r3, r1, r3               ; 020347C4 033081e0
	lsr      r1, r3, #0x14            ; 020347C8 231aa0e1
	orr      r1, r1, r3, lsl #12      ; 020347CC 031681e1
	add      ip, r1, lr               ; 020347D0 0ec081e0
	mvn      sb, ip                   ; 020347D4 0c90e0e1
	and      r3, ip, lr               ; 020347D8 0e300ce0
	and      r1, sb, r5               ; 020347DC 051009e0
	orr      r3, r3, r1               ; 020347E0 013083e1
	ldr      r1, [sp, #0x2c]          ; 020347E4 2c109de5
	ldr      fp, [pc, #0x8d0]         ; 020347E8 d0b89fe5
	add      r3, r1, r3               ; 020347EC 033081e0
	ldr      r1, [sp, #0x70]          ; 020347F0 70109de5
	str      r1, [sp, #0x30]          ; 020347F4 30108de5
	add      r1, r3, fp               ; 020347F8 0b1083e0
	add      r3, sl, r1               ; 020347FC 01308ae0
	lsr      r1, r3, #0xf             ; 02034800 a317a0e1
	orr      r1, r1, r3, lsl #17      ; 02034804 831881e1
	add      r3, r1, ip               ; 02034808 0c3081e0
	mvn      r1, r3                   ; 0203480C 0310e0e1
	and      fp, r3, sb               ; 02034810 09b003e0
	and      sl, r3, ip               ; 02034814 0ca003e0
	and      sb, r1, lr               ; 02034818 0e9001e0
	orr      sl, sl, sb               ; 0203481C 09a08ae1
	ldr      sb, [sp, #0x30]          ; 02034820 30909de5
	add      sl, sb, sl               ; 02034824 0aa089e0
	ldr      sb, [pc, #0x894]         ; 02034828 94989fe5
	add      sb, sl, sb               ; 0203482C 09908ae0
	add      sb, r5, sb               ; 02034830 099085e0
	lsr      r5, sb, #0xa             ; 02034834 2955a0e1
	orr      r5, r5, sb, lsl #22      ; 02034838 095b85e1
	add      r5, r5, r3               ; 0203483C 035085e0
	and      sb, r5, r1               ; 02034840 019005e0
	and      r1, r5, ip               ; 02034844 0c1005e0
	orr      sl, r1, fp               ; 02034848 0ba081e1
	ldr      r1, [sp]                 ; 0203484C 00109de5
	add      sl, r1, sl               ; 02034850 0aa081e0
	ldr      r1, [pc, #0x86c]         ; 02034854 6c189fe5
	add      r1, sl, r1               ; 02034858 01108ae0
	add      sl, lr, r1               ; 0203485C 01a08ee0
	lsr      r1, sl, #0x1b            ; 02034860 aa1da0e1
	orr      r1, r1, sl, lsl #5       ; 02034864 8a1281e1
	add      r1, r1, r5               ; 02034868 051081e0
	and      sl, r1, r3               ; 0203486C 03a001e0
	orr      sl, sl, sb               ; 02034870 09a08ae1
	ldr      sb, [sp, #0xc]           ; 02034874 0c909de5
	add      fp, sb, sl               ; 02034878 0ab089e0
	ldr      sb, [pc, #0x848]         ; 0203487C 48989fe5
	mvn      sl, r5                   ; 02034880 05a0e0e1
	add      sb, fp, sb               ; 02034884 09908be0
	add      fp, ip, sb               ; 02034888 09b08ce0
	and      sb, r1, sl               ; 0203488C 0a9001e0
	lsr      sl, fp, #0x17            ; 02034890 ababa0e1
	orr      sl, sl, fp, lsl #9       ; 02034894 8ba48ae1
	add      sl, sl, r1               ; 02034898 01a08ae0
	and      fp, sl, r5               ; 0203489C 05b00ae0
	orr      fp, fp, sb               ; 020348A0 09b08be1
	ldr      sb, [sp, #0x20]          ; 020348A4 20909de5
	add      ip, sb, fp               ; 020348A8 0bc089e0
	ldr      sb, [pc, #0x81c]         ; 020348AC 1c989fe5
	mvn      fp, r1                   ; 020348B0 01b0e0e1
	add      sb, ip, sb               ; 020348B4 09908ce0
	add      ip, r3, sb               ; 020348B8 09c083e0
	lsr      sb, ip, #0x12            ; 020348BC 2c99a0e1
	orr      sb, sb, ip, lsl #14      ; 020348C0 0c9789e1
	add      sb, sb, sl               ; 020348C4 0a9089e0
	and      r3, sl, fp               ; 020348C8 0b300ae0
	and      fp, sb, r1               ; 020348CC 01b009e0
	orr      r3, fp, r3               ; 020348D0 03308be1
	add      ip, r8, r3               ; 020348D4 03c088e0
	ldr      r3, [pc, #0x7f4]         ; 020348D8 f4379fe5
	mvn      fp, sl                   ; 020348DC 0ab0e0e1
	add      r3, ip, r3               ; 020348E0 03308ce0
	add      ip, r5, r3               ; 020348E4 03c085e0
	lsr      r3, ip, #0xc             ; 020348E8 2c36a0e1
	orr      r3, r3, ip, lsl #20      ; 020348EC 0c3a83e1
	add      r3, r3, sb               ; 020348F0 093083e0
	and      r5, sb, fp               ; 020348F4 0b5009e0
	and      fp, r3, sl               ; 020348F8 0ab003e0
	orr      r5, fp, r5               ; 020348FC 05508be1
	add      ip, r6, r5               ; 02034900 05c086e0
	ldr      r5, [pc, #0x7cc]         ; 02034904 cc579fe5
	mvn      fp, sb                   ; 02034908 09b0e0e1
	add      r5, ip, r5               ; 0203490C 05508ce0
	add      ip, r1, r5               ; 02034910 05c081e0
	lsr      r1, ip, #0x1b            ; 02034914 ac1da0e1
	orr      r1, r1, ip, lsl #5       ; 02034918 8c1281e1
	add      r1, r1, r3               ; 0203491C 031081e0
	and      r5, r3, fp               ; 02034920 0b5003e0
	and      fp, r1, sb               ; 02034924 09b001e0
	orr      fp, fp, r5               ; 02034928 05b08be1
	ldr      r5, [sp, #0x1c]          ; 0203492C 1c509de5
	add      ip, r5, fp               ; 02034930 0bc085e0
	ldr      r5, [pc, #0x7a0]         ; 02034934 a0579fe5
	mvn      fp, r3                   ; 02034938 03b0e0e1
	add      r5, ip, r5               ; 0203493C 05508ce0
	add      ip, sl, r5               ; 02034940 05c08ae0
	lsr      r5, ip, #0x17            ; 02034944 ac5ba0e1
	orr      r5, r5, ip, lsl #9       ; 02034948 8c5485e1
	add      r5, r5, r1               ; 0203494C 015085e0
	and      sl, r1, fp               ; 02034950 0ba001e0
	and      fp, r5, r3               ; 02034954 03b005e0
	orr      fp, fp, sl               ; 02034958 0ab08be1
	ldr      sl, [sp, #0x30]          ; 0203495C 30a09de5
	add      ip, sl, fp               ; 02034960 0bc08ae0
	ldr      sl, [pc, #0x774]         ; 02034964 74a79fe5
	mvn      fp, r1                   ; 02034968 01b0e0e1
	add      sl, ip, sl               ; 0203496C 0aa08ce0
	add      ip, sb, sl               ; 02034970 0ac089e0
	lsr      sb, ip, #0x12            ; 02034974 2c99a0e1
	orr      sb, sb, ip, lsl #14      ; 02034978 0c9789e1
	add      sb, sb, r5               ; 0203497C 059089e0
	and      sl, r5, fp               ; 02034980 0ba005e0
	and      fp, sb, r1               ; 02034984 01b009e0
	orr      fp, fp, sl               ; 02034988 0ab08be1
	ldr      sl, [sp, #8]             ; 0203498C 08a09de5
	add      ip, sl, fp               ; 02034990 0bc08ae0
	ldr      sl, [pc, #0x748]         ; 02034994 48a79fe5
	mvn      fp, r5                   ; 02034998 05b0e0e1
	add      sl, ip, sl               ; 0203499C 0aa08ce0
	add      ip, r3, sl               ; 020349A0 0ac083e0
	lsr      r3, ip, #0xc             ; 020349A4 2c36a0e1
	orr      r3, r3, ip, lsl #20      ; 020349A8 0c3a83e1
	add      r3, r3, sb               ; 020349AC 093083e0
	and      sl, sb, fp               ; 020349B0 0ba009e0
	and      fp, r3, r5               ; 020349B4 05b003e0
	orr      fp, fp, sl               ; 020349B8 0ab08be1
	ldr      sl, [sp, #0x18]          ; 020349BC 18a09de5
	add      ip, sl, fp               ; 020349C0 0bc08ae0
	ldr      sl, [pc, #0x71c]         ; 020349C4 1ca79fe5
	mvn      fp, sb                   ; 020349C8 09b0e0e1
	add      sl, ip, sl               ; 020349CC 0aa08ce0
	add      ip, r1, sl               ; 020349D0 0ac081e0
	lsr      r1, ip, #0x1b            ; 020349D4 ac1da0e1
	orr      r1, r1, ip, lsl #5       ; 020349D8 8c1281e1
	add      r1, r1, r3               ; 020349DC 031081e0
	and      sl, r3, fp               ; 020349E0 0ba003e0
	and      fp, r1, sb               ; 020349E4 09b001e0
	orr      fp, fp, sl               ; 020349E8 0ab08be1
	ldr      sl, [sp, #0x2c]          ; 020349EC 2ca09de5
	add      ip, sl, fp               ; 020349F0 0bc08ae0
	ldr      sl, [pc, #0x6f0]         ; 020349F4 f0a69fe5
	mvn      fp, r3                   ; 020349F8 03b0e0e1
	add      sl, ip, sl               ; 020349FC 0aa08ce0
	add      ip, r5, sl               ; 02034A00 0ac085e0
	lsr      r5, ip, #0x17            ; 02034A04 ac5ba0e1
	orr      r5, r5, ip, lsl #9       ; 02034A08 8c5485e1
	add      r5, r5, r1               ; 02034A0C 015085e0
	and      sl, r1, fp               ; 02034A10 0ba001e0
	and      fp, r5, r3               ; 02034A14 03b005e0
	orr      sl, fp, sl               ; 02034A18 0aa08be1
	add      ip, r7, sl               ; 02034A1C 0ac087e0
	ldr      sl, [pc, #0x6c8]         ; 02034A20 c8a69fe5
	mvn      fp, r1                   ; 02034A24 01b0e0e1
	add      sl, ip, sl               ; 02034A28 0aa08ce0
	add      ip, sb, sl               ; 02034A2C 0ac089e0
	lsr      sb, ip, #0x12            ; 02034A30 2c99a0e1
	orr      sb, sb, ip, lsl #14      ; 02034A34 0c9789e1
	add      sb, sb, r5               ; 02034A38 059089e0
	and      sl, r5, fp               ; 02034A3C 0ba005e0
	and      fp, sb, r1               ; 02034A40 01b009e0
	orr      fp, fp, sl               ; 02034A44 0ab08be1
	ldr      sl, [sp, #0x14]          ; 02034A48 14a09de5
	add      ip, sl, fp               ; 02034A4C 0bc08ae0
	ldr      sl, [pc, #0x69c]         ; 02034A50 9ca69fe5
	mvn      fp, r5                   ; 02034A54 05b0e0e1
	add      sl, ip, sl               ; 02034A58 0aa08ce0
	add      ip, r3, sl               ; 02034A5C 0ac083e0
	lsr      r3, ip, #0xc             ; 02034A60 2c36a0e1
	orr      r3, r3, ip, lsl #20      ; 02034A64 0c3a83e1
	add      r3, r3, sb               ; 02034A68 093083e0
	and      sl, sb, fp               ; 02034A6C 0ba009e0
	and      fp, r3, r5               ; 02034A70 05b003e0
	orr      fp, fp, sl               ; 02034A74 0ab08be1
	ldr      sl, [sp, #0x28]          ; 02034A78 28a09de5
	add      ip, sl, fp               ; 02034A7C 0bc08ae0
	ldr      sl, [pc, #0x670]         ; 02034A80 70a69fe5
	mvn      fp, sb                   ; 02034A84 09b0e0e1
	add      sl, ip, sl               ; 02034A88 0aa08ce0
	add      ip, r1, sl               ; 02034A8C 0ac081e0
	lsr      r1, ip, #0x1b            ; 02034A90 ac1da0e1
	orr      r1, r1, ip, lsl #5       ; 02034A94 8c1281e1
	add      r1, r1, r3               ; 02034A98 031081e0
	and      sl, r3, fp               ; 02034A9C 0ba003e0
	and      fp, r1, sb               ; 02034AA0 09b001e0
	orr      fp, fp, sl               ; 02034AA4 0ab08be1
	ldr      sl, [sp, #4]             ; 02034AA8 04a09de5
	add      ip, sl, fp               ; 02034AAC 0bc08ae0
	ldr      sl, [pc, #0x644]         ; 02034AB0 44a69fe5
	mvn      fp, r3                   ; 02034AB4 03b0e0e1
	add      sl, ip, sl               ; 02034AB8 0aa08ce0
	add      ip, r5, sl               ; 02034ABC 0ac085e0
	lsr      r5, ip, #0x17            ; 02034AC0 ac5ba0e1
	orr      r5, r5, ip, lsl #9       ; 02034AC4 8c5485e1
	add      r5, r5, r1               ; 02034AC8 015085e0
	and      sl, r1, fp               ; 02034ACC 0ba001e0
	and      fp, r5, r3               ; 02034AD0 03b005e0
	orr      fp, fp, sl               ; 02034AD4 0ab08be1
	ldr      sl, [sp, #0x10]          ; 02034AD8 10a09de5
	add      ip, sl, fp               ; 02034ADC 0bc08ae0
	ldr      sl, [pc, #0x618]         ; 02034AE0 18a69fe5
	mvn      fp, r1                   ; 02034AE4 01b0e0e1
	add      sl, ip, sl               ; 02034AE8 0aa08ce0
	add      ip, sb, sl               ; 02034AEC 0ac089e0
	lsr      sl, ip, #0x12            ; 02034AF0 2ca9a0e1
	orr      sl, sl, ip, lsl #14      ; 02034AF4 0ca78ae1
	add      sl, sl, r5               ; 02034AF8 05a08ae0
	and      sb, r5, fp               ; 02034AFC 0b9005e0
	and      fp, sl, r1               ; 02034B00 01b00ae0
	orr      fp, fp, sb               ; 02034B04 09b08be1
	ldr      sb, [sp, #0x24]          ; 02034B08 24909de5
	add      ip, sb, fp               ; 02034B0C 0bc089e0
	ldr      sb, [pc, #0x5ec]         ; 02034B10 ec959fe5
	ldr      fp, [pc, #0x5ec]         ; 02034B14 ecb59fe5
	add      sb, ip, sb               ; 02034B18 09908ce0
	add      sb, r3, sb               ; 02034B1C 099083e0
	lsr      r3, sb, #0xc             ; 02034B20 2936a0e1
	orr      r3, r3, sb, lsl #20      ; 02034B24 093a83e1
	add      sb, r3, sl               ; 02034B28 0a9083e0
	eor      r3, sb, sl               ; 02034B2C 0a3029e0
	eor      r3, r5, r3               ; 02034B30 033025e0
	add      r3, r6, r3               ; 02034B34 033086e0
	add      r3, r3, fp               ; 02034B38 0b3083e0
	add      r3, r1, r3               ; 02034B3C 033081e0
	lsr      r1, r3, #0x1c            ; 02034B40 231ea0e1
	orr      r1, r1, r3, lsl #4       ; 02034B44 031281e1
	add      r3, r1, sb               ; 02034B48 093081e0
	eor      r1, r3, sb               ; 02034B4C 091023e0
	eor      fp, sl, r1               ; 02034B50 01b02ae0
	ldr      r1, [sp, #0x14]          ; 02034B54 14109de5
	add      ip, r1, fp               ; 02034B58 0bc081e0
	ldr      fp, [pc, #0x5a8]         ; 02034B5C a8b59fe5
	ldr      r1, [pc, #0x5a8]         ; 02034B60 a8159fe5
	add      fp, ip, fp               ; 02034B64 0bb08ce0
	add      fp, r5, fp               ; 02034B68 0bb085e0
	lsr      r5, fp, #0x15            ; 02034B6C ab5aa0e1
	orr      r5, r5, fp, lsl #11      ; 02034B70 8b5585e1
	add      r5, r5, r3               ; 02034B74 035085e0
	eor      fp, r5, r3               ; 02034B78 03b025e0
	eor      ip, sb, fp               ; 02034B7C 0bc029e0
	ldr      fp, [sp, #0x20]          ; 02034B80 20b09de5
	add      fp, fp, ip               ; 02034B84 0cb08be0
	add      r1, fp, r1               ; 02034B88 01108be0
	add      sl, sl, r1               ; 02034B8C 01a08ae0
	lsr      r1, sl, #0x10            ; 02034B90 2a18a0e1
	orr      r1, r1, sl, lsl #16      ; 02034B94 0a1881e1
	add      sl, r1, r5               ; 02034B98 05a081e0
	eor      r1, sl, r5               ; 02034B9C 05102ae0
	eor      fp, r3, r1               ; 02034BA0 01b023e0
	ldr      r1, [sp, #0x2c]          ; 02034BA4 2c109de5
	add      ip, r1, fp               ; 02034BA8 0bc081e0
	ldr      fp, [pc, #0x560]         ; 02034BAC 60b59fe5
	ldr      r1, [pc, #0x560]         ; 02034BB0 60159fe5
	add      fp, ip, fp               ; 02034BB4 0bb08ce0
	add      fp, sb, fp               ; 02034BB8 0bb089e0
	lsr      sb, fp, #9               ; 02034BBC ab94a0e1
	orr      sb, sb, fp, lsl #23      ; 02034BC0 8b9b89e1
	add      sb, sb, sl               ; 02034BC4 0a9089e0
	eor      fp, sb, sl               ; 02034BC8 0ab029e0
	eor      ip, r5, fp               ; 02034BCC 0bc025e0
	ldr      fp, [sp]                 ; 02034BD0 00b09de5
	add      fp, fp, ip               ; 02034BD4 0cb08be0
	add      r1, fp, r1               ; 02034BD8 01108be0
	add      r3, r3, r1               ; 02034BDC 013083e0
	lsr      r1, r3, #0x1c            ; 02034BE0 231ea0e1
	orr      r1, r1, r3, lsl #4       ; 02034BE4 031281e1
	add      r3, r1, sb               ; 02034BE8 093081e0
	eor      r1, r3, sb               ; 02034BEC 091023e0
	eor      fp, sl, r1               ; 02034BF0 01b02ae0
	ldr      r1, [sp, #8]             ; 02034BF4 08109de5
	add      ip, r1, fp               ; 02034BF8 0bc081e0
	ldr      fp, [pc, #0x518]         ; 02034BFC 18b59fe5
	ldr      r1, [pc, #0x518]         ; 02034C00 18159fe5
	add      fp, ip, fp               ; 02034C04 0bb08ce0
	add      fp, r5, fp               ; 02034C08 0bb085e0
	lsr      r5, fp, #0x15            ; 02034C0C ab5aa0e1
	orr      r5, r5, fp, lsl #11      ; 02034C10 8b5585e1
	add      r5, r5, r3               ; 02034C14 035085e0
	eor      fp, r5, r3               ; 02034C18 03b025e0
	eor      ip, sb, fp               ; 02034C1C 0bc029e0
	ldr      fp, [sp, #0x10]          ; 02034C20 10b09de5
	add      fp, fp, ip               ; 02034C24 0cb08be0
	add      r1, fp, r1               ; 02034C28 01108be0
	add      sl, sl, r1               ; 02034C2C 01a08ae0
	lsr      r1, sl, #0x10            ; 02034C30 2a18a0e1
	orr      r1, r1, sl, lsl #16      ; 02034C34 0a1881e1
	add      sl, r1, r5               ; 02034C38 05a081e0
	eor      r1, sl, r5               ; 02034C3C 05102ae0
	eor      fp, r3, r1               ; 02034C40 01b023e0
	ldr      r1, [sp, #0x1c]          ; 02034C44 1c109de5
	add      ip, r1, fp               ; 02034C48 0bc081e0
	ldr      fp, [pc, #0x4d0]         ; 02034C4C d0b49fe5
	ldr      r1, [pc, #0x4d0]         ; 02034C50 d0149fe5
	add      fp, ip, fp               ; 02034C54 0bb08ce0
	add      fp, sb, fp               ; 02034C58 0bb089e0
	lsr      sb, fp, #9               ; 02034C5C ab94a0e1
	orr      sb, sb, fp, lsl #23      ; 02034C60 8b9b89e1
	add      sb, sb, sl               ; 02034C64 0a9089e0
	eor      fp, sb, sl               ; 02034C68 0ab029e0
	eor      ip, r5, fp               ; 02034C6C 0bc025e0
	ldr      fp, [sp, #0x28]          ; 02034C70 28b09de5
	add      fp, fp, ip               ; 02034C74 0cb08be0
	add      r1, fp, r1               ; 02034C78 01108be0
	add      r3, r3, r1               ; 02034C7C 013083e0
	lsr      r1, r3, #0x1c            ; 02034C80 231ea0e1
	orr      r1, r1, r3, lsl #4       ; 02034C84 031281e1
	add      r3, r1, sb               ; 02034C88 093081e0
	eor      r1, r3, sb               ; 02034C8C 091023e0
	eor      r1, sl, r1               ; 02034C90 01102ae0
	add      ip, r8, r1               ; 02034C94 01c088e0
	ldr      r1, [pc, #0x48c]         ; 02034C98 8c149fe5
	ldr      fp, [pc, #0x48c]         ; 02034C9C 8cb49fe5
	add      r1, ip, r1               ; 02034CA0 01108ce0
	add      r5, r5, r1               ; 02034CA4 015085e0
	lsr      r1, r5, #0x15            ; 02034CA8 a51aa0e1
	orr      r1, r1, r5, lsl #11      ; 02034CAC 851581e1
	add      r5, r1, r3               ; 02034CB0 035081e0
	eor      r1, r5, r3               ; 02034CB4 031025e0
	eor      r1, sb, r1               ; 02034CB8 011029e0
	add      r1, r7, r1               ; 02034CBC 011087e0
	add      r1, r1, fp               ; 02034CC0 0b1081e0
	add      sl, sl, r1               ; 02034CC4 01a08ae0
	lsr      r1, sl, #0x10            ; 02034CC8 2a18a0e1
	orr      r1, r1, sl, lsl #16      ; 02034CCC 0a1881e1
	add      sl, r1, r5               ; 02034CD0 05a081e0
	eor      r1, sl, r5               ; 02034CD4 05102ae0
	eor      fp, r3, r1               ; 02034CD8 01b023e0
	ldr      r1, [sp, #0xc]           ; 02034CDC 0c109de5
	add      ip, r1, fp               ; 02034CE0 0bc081e0
	ldr      fp, [pc, #0x448]         ; 02034CE4 48b49fe5
	ldr      r1, [pc, #0x448]         ; 02034CE8 48149fe5
	add      fp, ip, fp               ; 02034CEC 0bb08ce0
	add      fp, sb, fp               ; 02034CF0 0bb089e0
	lsr      sb, fp, #9               ; 02034CF4 ab94a0e1
	orr      sb, sb, fp, lsl #23      ; 02034CF8 8b9b89e1
	add      sb, sb, sl               ; 02034CFC 0a9089e0
	eor      fp, sb, sl               ; 02034D00 0ab029e0
	eor      ip, r5, fp               ; 02034D04 0bc025e0
	ldr      fp, [sp, #0x18]          ; 02034D08 18b09de5
	add      fp, fp, ip               ; 02034D0C 0cb08be0
	add      r1, fp, r1               ; 02034D10 01108be0
	add      r3, r3, r1               ; 02034D14 013083e0
	lsr      r1, r3, #0x1c            ; 02034D18 231ea0e1
	orr      r1, r1, r3, lsl #4       ; 02034D1C 031281e1
	add      r3, r1, sb               ; 02034D20 093081e0
	eor      r1, r3, sb               ; 02034D24 091023e0
	eor      fp, sl, r1               ; 02034D28 01b02ae0
	ldr      r1, [sp, #0x24]          ; 02034D2C 24109de5
	add      ip, r1, fp               ; 02034D30 0bc081e0
	ldr      fp, [pc, #0x400]         ; 02034D34 00b49fe5
	ldr      r1, [pc, #0x400]         ; 02034D38 00149fe5
	add      fp, ip, fp               ; 02034D3C 0bb08ce0
	add      fp, r5, fp               ; 02034D40 0bb085e0
	lsr      r5, fp, #0x15            ; 02034D44 ab5aa0e1
	orr      r5, r5, fp, lsl #11      ; 02034D48 8b5585e1
	add      r5, r5, r3               ; 02034D4C 035085e0
	eor      fp, r5, r3               ; 02034D50 03b025e0
	eor      ip, sb, fp               ; 02034D54 0bc029e0
	ldr      fp, [sp, #0x30]          ; 02034D58 30b09de5
	add      fp, fp, ip               ; 02034D5C 0cb08be0
	add      r1, fp, r1               ; 02034D60 01108be0
	add      sl, sl, r1               ; 02034D64 01a08ae0
	lsr      r1, sl, #0x10            ; 02034D68 2a18a0e1
	orr      r1, r1, sl, lsl #16      ; 02034D6C 0a1881e1
	add      r1, r1, r5               ; 02034D70 051081e0
	eor      sl, r1, r5               ; 02034D74 05a021e0
	eor      fp, r3, sl               ; 02034D78 0ab023e0
	ldr      sl, [sp, #4]             ; 02034D7C 04a09de5
	add      ip, sl, fp               ; 02034D80 0bc08ae0
	ldr      sl, [pc, #0x3b8]         ; 02034D84 b8a39fe5
	mvn      fp, r5                   ; 02034D88 05b0e0e1
	add      sl, ip, sl               ; 02034D8C 0aa08ce0
	add      sl, sb, sl               ; 02034D90 0aa089e0
	lsr      sb, sl, #9               ; 02034D94 aa94a0e1
	orr      sb, sb, sl, lsl #23      ; 02034D98 8a9b89e1
	add      sb, sb, r1               ; 02034D9C 019089e0
	orr      sl, sb, fp               ; 02034DA0 0ba089e1
	eor      sl, r1, sl               ; 02034DA4 0aa021e0
	add      fp, r8, sl               ; 02034DA8 0ab088e0
	ldr      r8, [pc, #0x394]         ; 02034DAC 94839fe5
	mvn      sl, r1                   ; 02034DB0 01a0e0e1
	add      r8, fp, r8               ; 02034DB4 08808be0
	add      r8, r3, r8               ; 02034DB8 088083e0
	lsr      r3, r8, #0x1a            ; 02034DBC 283da0e1
	orr      r3, r3, r8, lsl #6       ; 02034DC0 083383e1
	add      r3, r3, sb               ; 02034DC4 093083e0
	orr      r8, r3, sl               ; 02034DC8 0a8083e1
	eor      sl, sb, r8               ; 02034DCC 08a029e0
	ldr      r8, [sp, #0x10]          ; 02034DD0 10809de5
	add      fp, r8, sl               ; 02034DD4 0ab088e0
	ldr      r8, [pc, #0x36c]         ; 02034DD8 6c839fe5
	mvn      sl, sb                   ; 02034DDC 09a0e0e1
	add      r8, fp, r8               ; 02034DE0 08808be0
	add      r8, r5, r8               ; 02034DE4 088085e0
	lsr      r5, r8, #0x16            ; 02034DE8 285ba0e1
	orr      r5, r5, r8, lsl #10      ; 02034DEC 085585e1
	add      r5, r5, r3               ; 02034DF0 035085e0
	orr      r8, r5, sl               ; 02034DF4 0a8085e1
	eor      sl, r3, r8               ; 02034DF8 08a023e0
	ldr      r8, [sp, #0x2c]          ; 02034DFC 2c809de5
	add      fp, r8, sl               ; 02034E00 0ab088e0
	ldr      r8, [pc, #0x344]         ; 02034E04 44839fe5
	mvn      sl, r3                   ; 02034E08 03a0e0e1
	add      r8, fp, r8               ; 02034E0C 08808be0
	add      r8, r1, r8               ; 02034E10 088081e0
	lsr      r1, r8, #0x11            ; 02034E14 a818a0e1
	orr      r1, r1, r8, lsl #15      ; 02034E18 881781e1
	add      r1, r1, r5               ; 02034E1C 051081e0
	orr      r8, r1, sl               ; 02034E20 0a8081e1
	eor      r8, r5, r8               ; 02034E24 088025e0
	add      sl, r6, r8               ; 02034E28 08a086e0
	ldr      r6, [pc, #0x320]         ; 02034E2C 20639fe5
	mvn      r8, r5                   ; 02034E30 0580e0e1
	add      r6, sl, r6               ; 02034E34 06608ae0
	add      sb, sb, r6               ; 02034E38 069089e0
	lsr      r6, sb, #0xb             ; 02034E3C a965a0e1
	orr      r6, r6, sb, lsl #21      ; 02034E40 896a86e1
	add      r6, r6, r1               ; 02034E44 016086e0
	orr      r8, r6, r8               ; 02034E48 088086e1
	eor      sb, r1, r8               ; 02034E4C 089021e0
	ldr      r8, [sp, #0x24]          ; 02034E50 24809de5
	add      sl, r8, sb               ; 02034E54 09a088e0
	ldr      r8, [pc, #0x2f8]         ; 02034E58 f8829fe5
	mvn      sb, r1                   ; 02034E5C 0190e0e1
	add      r8, sl, r8               ; 02034E60 08808ae0
	add      r8, r3, r8               ; 02034E64 088083e0
	lsr      r3, r8, #0x1a            ; 02034E68 283da0e1
	orr      r3, r3, r8, lsl #6       ; 02034E6C 083383e1
	add      r3, r3, r6               ; 02034E70 063083e0
	orr      r8, r3, sb               ; 02034E74 098083e1
	eor      r8, r6, r8               ; 02034E78 088026e0
	add      sb, r7, r8               ; 02034E7C 089087e0
	ldr      r7, [pc, #0x2d4]         ; 02034E80 d4729fe5
	mvn      r8, r6                   ; 02034E84 0680e0e1
	add      r7, sb, r7               ; 02034E88 077089e0
	add      r7, r5, r7               ; 02034E8C 077085e0
	lsr      r5, r7, #0x16            ; 02034E90 275ba0e1
	orr      r5, r5, r7, lsl #10      ; 02034E94 075585e1
	add      r5, r5, r3               ; 02034E98 035085e0
	orr      r7, r5, r8               ; 02034E9C 087085e1
	eor      r8, r3, r7               ; 02034EA0 078023e0
	ldr      r7, [sp, #0x1c]          ; 02034EA4 1c709de5
	add      sb, r7, r8               ; 02034EA8 089087e0
	ldr      r7, [pc, #0x2ac]         ; 02034EAC ac729fe5
	mvn      r8, r3                   ; 02034EB0 0380e0e1
	add      r7, sb, r7               ; 02034EB4 077089e0
	add      r7, r1, r7               ; 02034EB8 077081e0
	lsr      r1, r7, #0x11            ; 02034EBC a718a0e1
	orr      r1, r1, r7, lsl #15      ; 02034EC0 871781e1
	add      r1, r1, r5               ; 02034EC4 051081e0
	orr      r7, r1, r8               ; 02034EC8 087081e1
	eor      r8, r5, r7               ; 02034ECC 078025e0
	ldr      r7, [sp]                 ; 02034ED0 00709de5
	add      sb, r7, r8               ; 02034ED4 089087e0
	ldr      r7, [pc, #0x284]         ; 02034ED8 84729fe5
	mvn      r8, r5                   ; 02034EDC 0580e0e1
	add      r7, sb, r7               ; 02034EE0 077089e0
	add      r7, r6, r7               ; 02034EE4 077086e0
	lsr      r6, r7, #0xb             ; 02034EE8 a765a0e1
	orr      r6, r6, r7, lsl #21      ; 02034EEC 876a86e1
	add      r6, r6, r1               ; 02034EF0 016086e0
	orr      r7, r6, r8               ; 02034EF4 087086e1
	eor      r8, r1, r7               ; 02034EF8 078021e0
	ldr      r7, [sp, #0x14]          ; 02034EFC 14709de5
	add      sb, r7, r8               ; 02034F00 089087e0
	ldr      r7, [pc, #0x25c]         ; 02034F04 5c729fe5
	mvn      r8, r1                   ; 02034F08 0180e0e1
	add      r7, sb, r7               ; 02034F0C 077089e0
	add      r7, r3, r7               ; 02034F10 077083e0
	lsr      r3, r7, #0x1a            ; 02034F14 273da0e1
	orr      r3, r3, r7, lsl #6       ; 02034F18 073383e1
	add      r3, r3, r6               ; 02034F1C 063083e0
	orr      r7, r3, r8               ; 02034F20 087083e1
	eor      r8, r6, r7               ; 02034F24 078026e0
	ldr      r7, [sp, #0x30]          ; 02034F28 30709de5
	add      sb, r7, r8               ; 02034F2C 089087e0
	ldr      r7, [pc, #0x234]         ; 02034F30 34729fe5
	mvn      r8, r6                   ; 02034F34 0680e0e1
	add      r7, sb, r7               ; 02034F38 077089e0
	add      r7, r5, r7               ; 02034F3C 077085e0
	lsr      r5, r7, #0x16            ; 02034F40 275ba0e1
	orr      r5, r5, r7, lsl #10      ; 02034F44 075585e1
	add      r5, r5, r3               ; 02034F48 035085e0
	orr      r7, r5, r8               ; 02034F4C 087085e1
	eor      r8, r3, r7               ; 02034F50 078023e0
	ldr      r7, [sp, #0xc]           ; 02034F54 0c709de5
	add      sb, r7, r8               ; 02034F58 089087e0
	ldr      r7, [pc, #0x20c]         ; 02034F5C 0c729fe5
	mvn      r8, r3                   ; 02034F60 0380e0e1
	add      r7, sb, r7               ; 02034F64 077089e0
	add      r7, r1, r7               ; 02034F68 077081e0
	lsr      r1, r7, #0x11            ; 02034F6C a718a0e1
	orr      r1, r1, r7, lsl #15      ; 02034F70 871781e1
	add      r1, r1, r5               ; 02034F74 051081e0
	orr      r7, r1, r8               ; 02034F78 087081e1
	eor      r8, r5, r7               ; 02034F7C 078025e0
	ldr      r7, [sp, #0x28]          ; 02034F80 28709de5
	add      sb, r7, r8               ; 02034F84 089087e0
	ldr      r7, [pc, #0x1e4]         ; 02034F88 e4719fe5
	mvn      r8, r5                   ; 02034F8C 0580e0e1
	add      r7, sb, r7               ; 02034F90 077089e0
	add      r7, r6, r7               ; 02034F94 077086e0
	lsr      r6, r7, #0xb             ; 02034F98 a765a0e1
	orr      r6, r6, r7, lsl #21      ; 02034F9C 876a86e1
	add      r6, r6, r1               ; 02034FA0 016086e0
	orr      r7, r6, r8               ; 02034FA4 087086e1
	eor      r8, r1, r7               ; 02034FA8 078021e0
	ldr      r7, [sp, #8]             ; 02034FAC 08709de5
	add      sb, r7, r8               ; 02034FB0 089087e0
	ldr      r7, [pc, #0x1bc]         ; 02034FB4 bc719fe5
	mvn      r8, r1                   ; 02034FB8 0180e0e1
	add      r7, sb, r7               ; 02034FBC 077089e0
	add      r7, r3, r7               ; 02034FC0 077083e0
	lsr      r3, r7, #0x1a            ; 02034FC4 273da0e1
	orr      r3, r3, r7, lsl #6       ; 02034FC8 073383e1
	add      r3, r3, r6               ; 02034FCC 063083e0
	orr      r7, r3, r8               ; 02034FD0 087083e1
	eor      r8, r6, r7               ; 02034FD4 078026e0
	ldr      r7, [sp, #0x20]          ; 02034FD8 20709de5
	add      sb, r7, r8               ; 02034FDC 089087e0
	ldr      r7, [pc, #0x194]         ; 02034FE0 94719fe5
	mvn      r8, r6                   ; 02034FE4 0680e0e1
	add      r7, sb, r7               ; 02034FE8 077089e0
	add      r7, r5, r7               ; 02034FEC 077085e0
	lsr      r5, r7, #0x16            ; 02034FF0 275ba0e1
	orr      r5, r5, r7, lsl #10      ; 02034FF4 075585e1
	add      r5, r5, r3               ; 02034FF8 035085e0
	orr      r7, r5, r8               ; 02034FFC 087085e1
	eor      r8, r3, r7               ; 02035000 078023e0
	ldr      r7, [sp, #4]             ; 02035004 04709de5
	add      sb, r7, r8               ; 02035008 089087e0
	ldr      r7, [pc, #0x16c]         ; 0203500C 6c719fe5
	mvn      r8, r3                   ; 02035010 0380e0e1
	add      r7, sb, r7               ; 02035014 077089e0
	add      r7, r1, r7               ; 02035018 077081e0
	lsr      r1, r7, #0x11            ; 0203501C a718a0e1
	orr      r1, r1, r7, lsl #15      ; 02035020 871781e1
	add      r1, r1, r5               ; 02035024 051081e0
	orr      r7, r1, r8               ; 02035028 087081e1
	eor      sb, r5, r7               ; 0203502C 079025e0
	ldr      r7, [sp, #0x18]          ; 02035030 18709de5
	ldr      r8, [r4]                 ; 02035034 008094e5
	add      sb, r7, sb               ; 02035038 099087e0
	ldr      r7, [pc, #0x140]         ; 0203503C 40719fe5
	add      r3, r8, r3               ; 02035040 033088e0
	add      r7, sb, r7               ; 02035044 077089e0
	add      r7, r6, r7               ; 02035048 077086e0
	lsr      r6, r7, #0xb             ; 0203504C a765a0e1
	orr      r8, r6, r7, lsl #21      ; 02035050 878a86e1
	ldr      r6, [r4, #0xc]           ; 02035054 0c6094e5
	ldr      r7, [r4, #8]             ; 02035058 087094e5
	add      r5, r6, r5               ; 0203505C 055086e0
	add      r7, r7, r1               ; 02035060 017087e0
	ldr      r6, [r4, #4]             ; 02035064 046094e5
	add      r1, r8, r1               ; 02035068 011088e0
	add      r6, r6, r1               ; 0203506C 016086e0
	stm      r4, {r3, r6, r7}         ; 02035070 c80084e8
	mov      r1, #0                   ; 02035074 0010a0e3
	str      r5, [r4, #0xc]           ; 02035078 0c5084e5
	bl       Thunk_02035238           ; 0203507C 6d0000eb
	add      sp, sp, #0x74            ; 02035080 74d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02035084 f08fbde8
	.word    0xD76AA478          ; 02035088
	.word    0xE8C7B756          ; 0203508C
	.word    0x242070DB          ; 02035090
	.word    0xC1BDCEEE          ; 02035094
	.word    0xF57C0FAF          ; 02035098
	.word    0x4787C62A          ; 0203509C
	.word    0xA8304613          ; 020350A0
	.word    0xFD469501          ; 020350A4
	.word    0x698098D8          ; 020350A8
	.word    0x8B44F7AF          ; 020350AC
	.word    0xFFFF5BB1          ; 020350B0
	.word    0x895CD7BE          ; 020350B4
	.word    0x6B901122          ; 020350B8
	.word    0xFD987193          ; 020350BC
	.word    0xA679438E          ; 020350C0
	.word    0x49B40821          ; 020350C4
	.word    0xF61E2562          ; 020350C8
	.word    0xC040B340          ; 020350CC
	.word    0x265E5A51          ; 020350D0
	.word    0xE9B6C7AA          ; 020350D4
	.word    0xD62F105D          ; 020350D8
	.word    0x02441453          ; 020350DC
	.word    0xD8A1E681          ; 020350E0
	.word    0xE7D3FBC8          ; 020350E4
	.word    0x21E1CDE6          ; 020350E8
	.word    0xC33707D6          ; 020350EC
	.word    0xF4D50D87          ; 020350F0
	.word    0x455A14ED          ; 020350F4
	.word    0xA9E3E905          ; 020350F8
	.word    0xFCEFA3F8          ; 020350FC
	.word    0x676F02D9          ; 02035100
	.word    0x8D2A4C8A          ; 02035104
	.word    0xFFFA3942          ; 02035108
	.word    0x8771F681          ; 0203510C
	.word    0x6D9D6122          ; 02035110
	.word    0xFDE5380C          ; 02035114
	.word    0xA4BEEA44          ; 02035118
	.word    0x4BDECFA9          ; 0203511C
	.word    0xF6BB4B60          ; 02035120
	.word    0xBEBFBC70          ; 02035124
	.word    0x289B7EC6          ; 02035128
	.word    0xEAA127FA          ; 0203512C
	.word    0xD4EF3085          ; 02035130
	.word    0x04881D05          ; 02035134
	.word    0xD9D4D039          ; 02035138
	.word    0xE6DB99E5          ; 0203513C
	.word    0x1FA27CF8          ; 02035140
	.word    0xC4AC5665          ; 02035144
	.word    0xF4292244          ; 02035148
	.word    0x432AFF97          ; 0203514C
	.word    0xAB9423A7          ; 02035150
	.word    0xFC93A039          ; 02035154
	.word    0x655B59C3          ; 02035158
	.word    0x8F0CCC92          ; 0203515C
	.word    0xFFEFF47D          ; 02035160
	.word    0x85845DD1          ; 02035164
	.word    0x6FA87E4F          ; 02035168
	.word    0xFE2CE6E0          ; 0203516C
	.word    0xA3014314          ; 02035170
	.word    0x4E0811A1          ; 02035174
	.word    0xF7537E82          ; 02035178
	.word    0xBD3AF235          ; 0203517C
	.word    0x2AD7D2BB          ; 02035180
	.word    0xEB86D391          ; 02035184


Memcpy_02035188::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02035188, 0x58 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02035188 10402de9
	mov      lr, #0                   ; 0203518C 00e0a0e3
	mov      r4, lr                   ; 02035190 0e40a0e1
	cmp      r2, #0                   ; 02035194 000052e3
	popls    {r4, pc}                 ; 02035198 1080bd98
.loc_0203519C:
	ldr      r3, [r1, lr, lsl #2]     ; 0203519C 0e3191e7
	add      ip, r0, r4               ; 020351A0 04c080e0
	strb     r3, [r0, r4]             ; 020351A4 0430c0e7
	ldr      r3, [r1, lr, lsl #2]     ; 020351A8 0e3191e7
	add      r4, r4, #4               ; 020351AC 044084e2
	lsr      r3, r3, #8               ; 020351B0 2334a0e1
	strb     r3, [ip, #1]             ; 020351B4 0130cce5
	ldr      r3, [r1, lr, lsl #2]     ; 020351B8 0e3191e7
	cmp      r4, r2                   ; 020351BC 020054e1
	lsr      r3, r3, #0x10            ; 020351C0 2338a0e1
	strb     r3, [ip, #2]             ; 020351C4 0230cce5
	ldr      r3, [r1, lr, lsl #2]     ; 020351C8 0e3191e7
	add      lr, lr, #1               ; 020351CC 01e08ee2
	lsr      r3, r3, #0x18            ; 020351D0 233ca0e1
	strb     r3, [ip, #3]             ; 020351D4 0330cce5
	blo      .loc_0203519C            ; 020351D8 efffff3a
	pop      {r4, pc}                 ; 020351DC 1080bde8


Memcpy_020351E0::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020351E0, 0x4C bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020351E0 70402de9
	mov      r5, #0                   ; 020351E4 0050a0e3
	mov      r6, r5                   ; 020351E8 0560a0e1
	cmp      r2, #0                   ; 020351EC 000052e3
	popls    {r4, r5, r6, pc}         ; 020351F0 7080bd98
.loc_020351F4:
	add      r4, r1, r6               ; 020351F4 064081e0
	ldrb     ip, [r1, r6]             ; 020351F8 06c0d1e7
	ldrb     r3, [r4, #1]             ; 020351FC 0130d4e5
	ldrb     lr, [r4, #2]             ; 02035200 02e0d4e5
	ldrb     r4, [r4, #3]             ; 02035204 0340d4e5
	orr      r3, ip, r3, lsl #8       ; 02035208 03348ce1
	orr      r3, r3, lr, lsl #16      ; 0203520C 0e3883e1
	orr      r3, r3, r4, lsl #24      ; 02035210 043c83e1
	add      r6, r6, #4               ; 02035214 046086e2
	str      r3, [r0, r5, lsl #2]     ; 02035218 053180e7
	cmp      r6, r2                   ; 0203521C 020056e1
	add      r5, r5, #1               ; 02035220 015085e2
	blo      .loc_020351F4            ; 02035224 f2ffff3a
	pop      {r4, r5, r6, pc}         ; 02035228 7080bde8


Thunk_0203522C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0203522C, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 0203522C 00c09fe5
	bx       ip                       ; 02035230 1cff2fe1
	; func pointer -> Memcpy_0201C5C0
	.word    0x0201C5C0          ; 02035234


Thunk_02035238::
; Thunk/veneer: forwards control to another routine
; arm at 0x02035238, 0xC bytes
; called from 2 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 02035238 00c09fe5
	bx       ip                       ; 0203523C 1cff2fe1
	; func pointer -> Sub_0201C62C
	.word    0x0201C62C          ; 02035240


Memcpy_02035244::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; References strings: "0123456789abcdef"
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x02035244, 0x54 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02035244 10402de9
	; string "0123456789abcdef"
	ldr      ip, [pc, #0x44]          ; 02035248 44c09fe5
	mov      r4, #0                   ; 0203524C 0040a0e3
.loc_02035250:
	ldrb     r2, [r0, r4]             ; 02035250 0420d0e7
	add      lr, r1, r4, lsl #1       ; 02035254 84e081e0
	lsr      r2, r2, #4               ; 02035258 2222a0e1
	ldrsb    r2, [ip, r2]             ; 0203525C d2209ce1
	strb     r2, [r1, r4, lsl #1]     ; 02035260 8420c1e7
	ldrb     r2, [r0, r4]             ; 02035264 0420d0e7
	add      r4, r4, #1               ; 02035268 014084e2
	cmp      r4, #0x10                ; 0203526C 100054e3
	lsr      r3, r2, #0x1f            ; 02035270 a23fa0e1
	rsb      r2, r3, r2, lsl #28      ; 02035274 022e63e0
	add      r2, r3, r2, ror #28      ; 02035278 622e83e0
	ldrsb    r2, [ip, r2]             ; 0203527C d2209ce1
	strb     r2, [lr, #1]             ; 02035280 0120cee5
	blo      .loc_02035250            ; 02035284 f1ffff3a
	mov      r0, #0                   ; 02035288 0000a0e3
	strb     r0, [r1, #0x20]          ; 0203528C 2000c1e5
	pop      {r4, pc}                 ; 02035290 1080bde8
	; ptr to string "0123456789abcdef"
	.word    0x0211C130          ; 02035294


GamespySub_02035298::
; General logic (not yet identified)
; arm at 0x02035298, 0x54 bytes
; calls: Sub_02034328, Sub_0203436C, Sub_02034424, Memcpy_02035244
; called from 3 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02035298 f8402de9
	sub      sp, sp, #0x68            ; 0203529C 68d04de2
	add      r5, sp, #0x10            ; 020352A0 10508de2
	mov      r7, r0                   ; 020352A4 0070a0e1
	mov      r4, r1                   ; 020352A8 0140a0e1
	mov      r0, r5                   ; 020352AC 0500a0e1
	mov      r6, r2                   ; 020352B0 0260a0e1
	bl       Sub_02034328             ; 020352B4 1bfcffeb
	mov      r0, r5                   ; 020352B8 0500a0e1
	mov      r1, r7                   ; 020352BC 0710a0e1
	mov      r2, r4                   ; 020352C0 0420a0e1
	bl       Sub_0203436C             ; 020352C4 28fcffeb
	add      r4, sp, #0               ; 020352C8 00408de2
	mov      r1, r5                   ; 020352CC 0510a0e1
	mov      r0, r4                   ; 020352D0 0400a0e1
	bl       Sub_02034424             ; 020352D4 52fcffeb
	mov      r0, r4                   ; 020352D8 0400a0e1
	mov      r1, r6                   ; 020352DC 0610a0e1
	bl       Memcpy_02035244          ; 020352E0 d7ffffeb
	add      sp, sp, #0x68            ; 020352E4 68d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 020352E8 f880bde8


Sub_020352EC::
; Leaf function (calls nothing)
; arm at 0x020352EC, 0x18 bytes
; called from 10 known site(s)
	.arm
	cmp      r0, #0                   ; 020352EC 000050e3
	ldrlt    r2, [pc, #8]             ; 020352F0 08209fb5
	strlt    r0, [r2, #4]             ; 020352F4 040082b5
	movlt    r0, r1                   ; 020352F8 0100a0b1
	bx       lr                       ; 020352FC 1eff2fe1
	.word    0x021641EC          ; 02035300


Sub_02035304::
; General logic (not yet identified)
; arm at 0x02035304, 0x14 bytes
; calls: Sub_020735EC, Sub_020352EC
; called from 7 known site(s)
	.arm
	push     {r3, lr}                 ; 02035304 08402de9
	bl       Sub_020735EC             ; 02035308 b7f800eb
	mvn      r1, #0                   ; 0203530C 0010e0e3
	bl       Sub_020352EC             ; 02035310 f5ffffeb
	pop      {r3, pc}                 ; 02035314 0880bde8


Sub_02035318::
; General logic (not yet identified)
; arm at 0x02035318, 0x14 bytes
; calls: Thunk_02073808, Sub_020352EC
; called from 13 known site(s)
	.arm
	push     {r3, lr}                 ; 02035318 08402de9
	bl       Thunk_02073808           ; 0203531C 39f900eb
	mvn      r1, #0                   ; 02035320 0010e0e3
	bl       Sub_020352EC             ; 02035324 f0ffffeb
	pop      {r3, pc}                 ; 02035328 0880bde8


Sub_0203532C::
; General logic (not yet identified)
; arm at 0x0203532C, 0x14 bytes
; calls: Thunk_020737FC, Sub_020352EC
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 0203532C 08402de9
	bl       Thunk_020737FC           ; 02035330 31f900eb
	mvn      r1, #0                   ; 02035334 0010e0e3
	bl       Sub_020352EC             ; 02035338 ebffffeb
	pop      {r3, pc}                 ; 0203533C 0880bde8


Sub_02035340::
; Contains a loop
; arm at 0x02035340, 0x58 bytes
; calls: Sub_02073618, Sub_020352EC
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 02035340 10402de9
	sub      sp, sp, #8               ; 02035344 08d04de2
	ldrh     r3, [r1, #2]             ; 02035348 b230d1e1
	cmp      r3, #0                   ; 0203534C 000053e3
	addeq    sp, sp, #8               ; 02035350 08d08d02
	moveq    r0, #0                   ; 02035354 0000a003
	popeq    {r4, pc}                 ; 02035358 1080bd08
	add      r4, sp, #0               ; 0203535C 00408de2
	mov      lr, #4                   ; 02035360 04e0a0e3
.loc_02035364:
	ldrb     r3, [r1, #1]             ; 02035364 0130d1e5
	ldrb     ip, [r1], #2             ; 02035368 02c0d1e4
	subs     lr, lr, #1               ; 0203536C 01e05ee2
	strb     r3, [r4, #1]             ; 02035370 0130c4e5
	strb     ip, [r4], #2             ; 02035374 02c0c4e4
	bne      .loc_02035364            ; 02035378 f9ffff1a
	add      r1, sp, #0               ; 0203537C 00108de2
	strb     r2, [sp]                 ; 02035380 0020cde5
	bl       Sub_02073618             ; 02035384 a3f800eb
	mvn      r1, #0                   ; 02035388 0010e0e3
	bl       Sub_020352EC             ; 0203538C d6ffffeb
	add      sp, sp, #8               ; 02035390 08d08de2
	pop      {r4, pc}                 ; 02035394 1080bde8


Sub_02035398::
; Contains a loop
; arm at 0x02035398, 0x44 bytes
; calls: Sub_02073644, Sub_020352EC
; called from 3 known site(s)
	.arm
	push     {r4, lr}                 ; 02035398 10402de9
	sub      sp, sp, #8               ; 0203539C 08d04de2
	add      r4, sp, #0               ; 020353A0 00408de2
	mov      lr, #4                   ; 020353A4 04e0a0e3
.loc_020353A8:
	ldrb     r3, [r1, #1]             ; 020353A8 0130d1e5
	ldrb     ip, [r1], #2             ; 020353AC 02c0d1e4
	subs     lr, lr, #1               ; 020353B0 01e05ee2
	strb     r3, [r4, #1]             ; 020353B4 0130c4e5
	strb     ip, [r4], #2             ; 020353B8 02c0c4e4
	bne      .loc_020353A8            ; 020353BC f9ffff1a
	add      r1, sp, #0               ; 020353C0 00108de2
	strb     r2, [sp]                 ; 020353C4 0020cde5
	bl       Sub_02073644             ; 020353C8 9df800eb
	mvn      r1, #0                   ; 020353CC 0010e0e3
	bl       Sub_020352EC             ; 020353D0 c5ffffeb
	add      sp, sp, #8               ; 020353D4 08d08de2
	pop      {r4, pc}                 ; 020353D8 1080bde8


Sub_020353DC::
; General logic (not yet identified)
; arm at 0x020353DC, 0x14 bytes
; calls: Sub_020736A0, Sub_020352EC
; called from 3 known site(s)
	.arm
	push     {r3, lr}                 ; 020353DC 08402de9
	bl       Sub_020736A0             ; 020353E0 aef800eb
	mvn      r1, #0                   ; 020353E4 0010e0e3
	bl       Sub_020352EC             ; 020353E8 bfffffeb
	pop      {r3, pc}                 ; 020353EC 0880bde8


Sub_020353F0::
; General logic (not yet identified)
; arm at 0x020353F0, 0x30 bytes
; calls: Sub_020736C4, Sub_020352EC
; called from 7 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020353F0 38402de9
	ldr      r4, [sp, #0x14]          ; 020353F4 14409de5
	ldr      r5, [sp, #0x10]          ; 020353F8 10509de5
	ldr      ip, [r4]                 ; 020353FC 00c094e5
	strb     ip, [r5]                 ; 02035400 00c0c5e5
	str      r5, [sp]                 ; 02035404 00508de5
	bl       Sub_020736C4             ; 02035408 adf800eb
	ldrb     r2, [r5]                 ; 0203540C 0020d5e5
	mvn      r1, #0                   ; 02035410 0010e0e3
	str      r2, [r4]                 ; 02035414 002084e5
	bl       Sub_020352EC             ; 02035418 b3ffffeb
	pop      {r3, r4, r5, pc}         ; 0203541C 3880bde8


Sub_02035420::
; General logic (not yet identified)
; arm at 0x02035420, 0x14 bytes
; calls: Sub_02073754, Sub_020352EC
; called from 5 known site(s)
	.arm
	push     {r3, lr}                 ; 02035420 08402de9
	bl       Sub_02073754             ; 02035424 caf800eb
	mvn      r1, #0                   ; 02035428 0010e0e3
	bl       Sub_020352EC             ; 0203542C aeffffeb
	pop      {r3, pc}                 ; 02035430 0880bde8


Sub_02035434::
; Contains a loop
; arm at 0x02035434, 0x54 bytes
; calls: Sub_02073778, Sub_020352EC
; called from 8 known site(s)
	.arm
	push     {r3, r4, r5, r6, lr}     ; 02035434 78402de9
	sub      sp, sp, #0xc             ; 02035438 0cd04de2
	ldr      r5, [sp, #0x20]          ; 0203543C 20509de5
	add      r6, sp, #4               ; 02035440 04608de2
	mov      r4, #4                   ; 02035444 0440a0e3
.loc_02035448:
	ldrb     lr, [r5]                 ; 02035448 00e0d5e5
	ldrb     ip, [r5, #1]             ; 0203544C 01c0d5e5
	add      r5, r5, #2               ; 02035450 025085e2
	subs     r4, r4, #1               ; 02035454 014054e2
	strb     ip, [r6, #1]             ; 02035458 01c0c6e5
	strb     lr, [r6], #2             ; 0203545C 02e0c6e4
	bne      .loc_02035448            ; 02035460 f8ffff1a
	ldr      lr, [sp, #0x24]          ; 02035464 24e09de5
	add      ip, sp, #4               ; 02035468 04c08de2
	strb     lr, [sp, #4]             ; 0203546C 04e0cde5
	str      ip, [sp]                 ; 02035470 00c08de5
	bl       Sub_02073778             ; 02035474 bff800eb
	mvn      r1, #0                   ; 02035478 0010e0e3
	bl       Sub_020352EC             ; 0203547C 9affffeb
	add      sp, sp, #0xc             ; 02035480 0cd08de2
	pop      {r3, r4, r5, r6, pc}     ; 02035484 7880bde8


Sub_02035488::
; General logic (not yet identified)
; arm at 0x02035488, 0x2C bytes
; calls: Sub_020738D8, Sub_020352EC
; called from 4 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02035488 38402de9
	mov      r4, r2                   ; 0203548C 0240a0e1
	ldr      r2, [r4]                 ; 02035490 002094e5
	mov      r5, r1                   ; 02035494 0150a0e1
	strb     r2, [r5]                 ; 02035498 0020c5e5
	bl       Sub_020738D8             ; 0203549C 0df900eb
	ldrb     r2, [r5]                 ; 020354A0 0020d5e5
	mvn      r1, #0                   ; 020354A4 0010e0e3
	str      r2, [r4]                 ; 020354A8 002084e5
	bl       Sub_020352EC             ; 020354AC 8effffeb
	pop      {r3, r4, r5, pc}         ; 020354B0 3880bde8


Sub_020354B4::
; General logic (not yet identified)
; arm at 0x020354B4, 0x1C bytes
; calls: Format_02073C94
; called from 8 known site(s)
	.arm
	push     {r3, lr}                 ; 020354B4 08402de9
	add      r1, sp, #0               ; 020354B8 00108de2
	bl       Format_02073C94          ; 020354BC f4f900eb
	cmp      r0, #0                   ; 020354C0 000050e3
	mvneq    r0, #0                   ; 020354C4 0000e003
	ldrne    r0, [sp]                 ; 020354C8 00009d15
	pop      {r3, pc}                 ; 020354CC 0880bde8


Thunk_020354D0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020354D0, 0x10 bytes
; called from 9 known site(s)
	.arm
	ldr      r0, [pc, #4]             ; 020354D0 04009fe5
	ldr      r0, [r0, #4]             ; 020354D4 040090e5
	bx       lr                       ; 020354D8 1eff2fe1
	.word    0x021641EC          ; 020354DC


Sub_020354E0::
; General logic (not yet identified)
; arm at 0x020354E0, 0xEC bytes
; calls: Sub_02073D90
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, lr} ; 020354E0 f0412de9
	sub      sp, sp, #8               ; 020354E4 08d04de2
	mov      r4, #0                   ; 020354E8 0040a0e3
	strh     r4, [sp, #4]             ; 020354EC b440cde1
	movs     r7, r1                   ; 020354F0 0170b0e1
	str      r0, [sp]                 ; 020354F4 00008de5
	ldrshne  r0, [sp, #4]             ; 020354F8 f400dd11
	mov      r6, r2                   ; 020354FC 0260a0e1
	mov      r2, #0                   ; 02035500 0020a0e3
	orrne    r0, r0, #1               ; 02035504 01008013
	strhne   r0, [sp, #4]             ; 02035508 b400cd11
	cmp      r6, #0                   ; 0203550C 000056e3
	ldrshne  r0, [sp, #4]             ; 02035510 f400dd11
	mov      r8, #1                   ; 02035514 0180a0e3
	mov      r5, r3                   ; 02035518 0350a0e1
	orrne    r0, r0, #8               ; 0203551C 08008013
	strhne   r0, [sp, #4]             ; 02035520 b400cd11
	add      r0, sp, #0               ; 02035524 00008de2
	mov      r1, r8                   ; 02035528 0810a0e1
	mov      r3, r2                   ; 0203552C 0230a0e1
	strh     r2, [sp, #6]             ; 02035530 b620cde1
	bl       Sub_02073D90             ; 02035534 15fa00eb
	cmp      r0, #0                   ; 02035538 000050e3
	addlt    sp, sp, #8               ; 0203553C 08d08db2
	sublt    r0, r8, #2               ; 02035540 020048b2
	poplt    {r4, r5, r6, r7, r8, pc} ; 02035544 f081bdb8
	cmp      r7, #0                   ; 02035548 000057e3
	beq      .loc_0203556C            ; 0203554C 0600000a
	cmp      r0, #0                   ; 02035550 000050e3
	ble      .loc_02035568            ; 02035554 030000da
	ldrsh    r1, [sp, #6]             ; 02035558 f610dde1
	tst      r1, #0x41                ; 0203555C 410011e3
	strne    r8, [r7]                 ; 02035560 00808715
	bne      .loc_0203556C            ; 02035564 0000001a
.loc_02035568:
	str      r4, [r7]                 ; 02035568 004087e5
.loc_0203556C:
	cmp      r6, #0                   ; 0203556C 000056e3
	beq      .loc_02035594            ; 02035570 0700000a
	cmp      r0, #0                   ; 02035574 000050e3
	ble      .loc_02035590            ; 02035578 040000da
	ldrsh    r1, [sp, #6]             ; 0203557C f610dde1
	tst      r1, #8                   ; 02035580 080011e3
	movne    r1, #1                   ; 02035584 0110a013
	strne    r1, [r6]                 ; 02035588 00108615
	bne      .loc_02035594            ; 0203558C 0000001a
.loc_02035590:
	str      r4, [r6]                 ; 02035590 004086e5
.loc_02035594:
	cmp      r5, #0                   ; 02035594 000055e3
	addeq    sp, sp, #8               ; 02035598 08d08d02
	popeq    {r4, r5, r6, r7, r8, pc} ; 0203559C f081bd08
	cmp      r0, #0                   ; 020355A0 000050e3
	ble      .loc_020355C0            ; 020355A4 050000da
	ldrsh    r1, [sp, #6]             ; 020355A8 f610dde1
	tst      r1, #0x20                ; 020355AC 200011e3
	movne    r1, #1                   ; 020355B0 0110a013
	addne    sp, sp, #8               ; 020355B4 08d08d12
	strne    r1, [r5]                 ; 020355B8 00108515
	popne    {r4, r5, r6, r7, r8, pc} ; 020355BC f081bd18
.loc_020355C0:
	str      r4, [r5]                 ; 020355C0 004085e5
	add      sp, sp, #8               ; 020355C4 08d08de2
	pop      {r4, r5, r6, r7, r8, pc} ; 020355C8 f081bde8


Socket_020355CC::
; References strings: "blocking" | "non-blocking"
; arm at 0x020355CC, 0xB0 bytes
; calls: SocketSub_02073A18, Sub_02035E3C
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 020355CC 38402de9
	sub      sp, sp, #8               ; 020355D0 08d04de2
	mov      r4, r1                   ; 020355D4 0140a0e1
	mov      r1, #3                   ; 020355D8 0310a0e3
	mov      r2, #0                   ; 020355DC 0020a0e3
	mov      r5, r0                   ; 020355E0 0050a0e1
	bl       SocketSub_02073A18       ; 020355E4 0bf900eb
	bic      r2, r0, #4               ; 020355E8 0420c0e3
	cmp      r4, #0                   ; 020355EC 000054e3
	orreq    r2, r0, #4               ; 020355F0 04208003
	mov      r0, r5                   ; 020355F4 0500a0e1
	mov      r1, #4                   ; 020355F8 0410a0e3
	bl       SocketSub_02073A18       ; 020355FC 05f900eb
	cmp      r0, #0                   ; 02035600 000050e3
	mov      r0, #0xa                 ; 02035604 0a00a0e3
	bne      .loc_0203563C            ; 02035608 0b00001a
	cmp      r4, #0                   ; 0203560C 000054e3
	; string "blocking"
	ldrne    r4, [pc, #0x54]          ; 02035610 54409f15
	; ptr 0x0214C4C0
	ldr      r3, [pc, #0x54]          ; 02035614 54309fe5
	; string "non-blocking"
	ldreq    r4, [pc, #0x54]          ; 02035618 54409f05
	str      r5, [sp]                 ; 0203561C 00508de5
	mov      r1, #0                   ; 02035620 0010a0e3
	mov      r2, #0x10                ; 02035624 1020a0e3
	str      r4, [sp, #4]             ; 02035628 04408de5
	bl       Sub_02035E3C             ; 0203562C 020200eb
	add      sp, sp, #8               ; 02035630 08d08de2
	mov      r0, #1                   ; 02035634 0100a0e3
	pop      {r3, r4, r5, pc}         ; 02035638 3880bde8
.loc_0203563C:
	; string "blocking"
	ldr      ip, [pc, #0x28]          ; 0203563C 28c09fe5
	cmp      r4, #0                   ; 02035640 000054e3
	; string "non-blocking"
	ldreq    ip, [pc, #0x28]          ; 02035644 28c09f05
	mov      r4, #0                   ; 02035648 0040a0e3
	; ptr 0x0214C4E8
	ldr      r3, [pc, #0x24]          ; 0203564C 24309fe5
	mov      r1, r4                   ; 02035650 0410a0e1
	mov      r2, #0x10                ; 02035654 1020a0e3
	stm      sp, {r5, ip}             ; 02035658 20108de8
	bl       Sub_02035E3C             ; 0203565C f60100eb
	mov      r0, r4                   ; 02035660 0400a0e1
	add      sp, sp, #8               ; 02035664 08d08de2
	pop      {r3, r4, r5, pc}         ; 02035668 3880bde8
	; ptr to string "blocking"
	.word    0x0214C4A4          ; 0203566C
	.word    0x0214C4C0          ; 02035670
	; ptr to string "non-blocking"
	.word    0x0214C4B0          ; 02035674
	.word    0x0214C4E8          ; 02035678


Sub_0203567C::
; General logic (not yet identified)
; arm at 0x0203567C, 0x34 bytes
; calls: Sub_020354E0
; called from 8 known site(s)
	.arm
	push     {r3, r4, lr}             ; 0203567C 18402de9
	sub      sp, sp, #4               ; 02035680 04d04de2
	mov      r4, #0                   ; 02035684 0040a0e3
	add      r1, sp, #0               ; 02035688 00108de2
	mov      r2, r4                   ; 0203568C 0420a0e1
	mov      r3, r4                   ; 02035690 0430a0e1
	str      r4, [sp]                 ; 02035694 00408de5
	bl       Sub_020354E0             ; 02035698 90ffffeb
	cmp      r0, #1                   ; 0203569C 010050e3
	ldreq    r4, [sp]                 ; 020356A0 00409d05
	mov      r0, r4                   ; 020356A4 0400a0e1
	add      sp, sp, #4               ; 020356A8 04d08de2
	pop      {r3, r4, pc}             ; 020356AC 1880bde8


Sub_020356B0::
; General logic (not yet identified)
; arm at 0x020356B0, 0x34 bytes
; calls: Sub_020354E0
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020356B0 18402de9
	sub      sp, sp, #4               ; 020356B4 04d04de2
	mov      r4, #0                   ; 020356B8 0040a0e3
	add      r2, sp, #0               ; 020356BC 00208de2
	mov      r1, r4                   ; 020356C0 0410a0e1
	mov      r3, r4                   ; 020356C4 0430a0e1
	str      r4, [sp]                 ; 020356C8 00408de5
	bl       Sub_020354E0             ; 020356CC 83ffffeb
	cmp      r0, #1                   ; 020356D0 010050e3
	ldreq    r4, [sp]                 ; 020356D4 00409d05
	mov      r0, r4                   ; 020356D8 0400a0e1
	add      sp, sp, #4               ; 020356DC 04d08de2
	pop      {r3, r4, pc}             ; 020356E0 1880bde8


Socket_020356E4::
; References strings: "localhost"
; arm at 0x020356E4, 0x80 bytes
; calls: Sub_0207310C, Sub_02073D70
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020356E4 70402de9
	; string "localhost"
	ldr      r1, [pc, #0x5c]          ; 020356E8 5c109fe5
	ldr      r4, [pc, #0x5c]          ; 020356EC 5c409fe5
	ldr      r0, [pc, #0x5c]          ; 020356F0 5c009fe5
	str      r1, [r4, #0x18]          ; 020356F4 181084e5
	str      r0, [r4, #0x1c]          ; 020356F8 1c0084e5
	mov      r0, #2                   ; 020356FC 0200a0e3
	strh     r0, [r4, #0x20]          ; 02035700 b002c4e1
	mov      r6, #0                   ; 02035704 0060a0e3
	ldr      r0, [pc, #0x48]          ; 02035708 48009fe5
	strh     r6, [r4, #0x22]          ; 0203570C b262c4e1
	str      r0, [r4, #0x24]          ; 02035710 240084e5
	str      r6, [r4, #0x3c]          ; 02035714 3c6084e5
	bl       Sub_0207310C             ; 02035718 7bf600eb
	ldr      r5, [pc, #0x38]          ; 0203571C 38509fe5
	mov      r1, r5                   ; 02035720 0510a0e1
	bl       Sub_02073D70             ; 02035724 91f900eb
	ldr      r0, [r4, #0x3c]          ; 02035728 3c0094e5
	cmp      r0, #0                   ; 0203572C 000050e3
	moveq    r0, r6                   ; 02035730 0600a001
	strne    r5, [r4, #0x50]          ; 02035734 50508415
	movne    r0, #4                   ; 02035738 0400a013
	strhne   r0, [r4, #0x22]          ; 0203573C b202c411
	ldrne    r0, [pc, #0x18]          ; 02035740 18009f15
	strne    r6, [r4, #0x54]          ; 02035744 54608415
	pop      {r4, r5, r6, pc}         ; 02035748 7080bde8
	; ptr to string "localhost"
	.word    0x0214C520          ; 0203574C
	.word    0x021641EC          ; 02035750
	.word    0x021641EC          ; 02035754
	.word    0x0216423C          ; 02035758
	.word    0x02164228          ; 0203575C
	.word    0x02164204          ; 02035760


Sub_02035764::
; Leaf function (calls nothing)
; arm at 0x02035764, 0x7C bytes
; called from 2 known site(s)
	.arm
	ldr      r3, [r0]                 ; 02035764 003090e5
	lsr      r1, r3, #0x18            ; 02035768 231ca0e1
	lsr      r0, r3, #8               ; 0203576C 2304a0e1
	lsl      r2, r3, #8               ; 02035770 0324a0e1
	and      r1, r1, #0xff            ; 02035774 ff1001e2
	and      r0, r0, #0xff00          ; 02035778 ff0c00e2
	lsl      r3, r3, #0x18            ; 0203577C 033ca0e1
	orr      r0, r1, r0               ; 02035780 000081e1
	and      r2, r2, #0xff0000        ; 02035784 ff2802e2
	and      r1, r3, #0xff000000      ; 02035788 ff1403e2
	orr      r0, r2, r0               ; 0203578C 000082e1
	orr      r1, r1, r0               ; 02035790 001081e1
	lsr      r0, r1, #0x18            ; 02035794 210ca0e1
	and      r2, r0, #0xff            ; 02035798 ff2000e2
	lsr      r0, r1, #0x10            ; 0203579C 2108a0e1
	and      r0, r0, #0xff            ; 020357A0 ff0000e2
	cmp      r2, #0xa                 ; 020357A4 0a0052e3
	moveq    r0, #1                   ; 020357A8 0100a003
	bxeq     lr                       ; 020357AC 1eff2f01
	cmp      r2, #0xac                ; 020357B0 ac0052e3
	bne      .loc_020357CC            ; 020357B4 0400001a
	cmp      r0, #0x10                ; 020357B8 100050e3
	blt      .loc_020357CC            ; 020357BC 020000ba
	cmp      r0, #0x1f                ; 020357C0 1f0050e3
	movle    r0, #1                   ; 020357C4 0100a0d3
	bxle     lr                       ; 020357C8 1eff2fd1
.loc_020357CC:
	cmp      r2, #0xc0                ; 020357CC c00052e3
	cmpeq    r0, #0xa8                ; 020357D0 a8005003
	moveq    r0, #1                   ; 020357D4 0100a003
	movne    r0, #0                   ; 020357D8 0000a013
	bx       lr                       ; 020357DC 1eff2fe1


Thunk_020357E0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020357E0, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020357E0 00c09fe5
	bx       ip                       ; 020357E4 1cff2fe1
	; func pointer -> Sub_02005E68
	.word    0x02005E68          ; 020357E8


Thunk_020357EC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020357EC, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020357EC 00c09fe5
	bx       ip                       ; 020357F0 1cff2fe1
	; func pointer -> Sub_02005E8C
	.word    0x02005E8C          ; 020357F4


Thunk_020357F8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020357F8, 0xC bytes
; called from 1 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020357F8 00c09fe5
	bx       ip                       ; 020357FC 1cff2fe1
	; func pointer -> Thunk_02005EDC
	.word    0x02005EDC          ; 02035800


Timer_02035804::
; General logic (not yet identified)
; arm at 0x02035804, 0x34 bytes, class: timer
; calls: OsGetTick, Thunk_02023F00
; called from 7 known site(s)
	.arm
	push     {r4, lr}                 ; 02035804 10402de9
	mov      r4, r0                   ; 02035808 0040a0e1
	bl       OsGetTick                ; 0203580C 8a44ffeb
	lsl      r1, r1, #6               ; 02035810 0113a0e1
	orr      r1, r1, r0, lsr #26      ; 02035814 201d81e1
	ldr      r2, [pc, #0x14]          ; 02035818 14209fe5
	lsl      r0, r0, #6               ; 0203581C 0003a0e1
	mov      r3, #0                   ; 02035820 0030a0e3
	bl       Thunk_02023F00           ; 02035824 b5b9ffeb
	cmp      r4, #0                   ; 02035828 000054e3
	strne    r0, [r4]                 ; 0203582C 00008415
	pop      {r4, pc}                 ; 02035830 1080bde8
	.word    0x01FF6210          ; 02035834


Sub_02035838::
; General logic (not yet identified)
; arm at 0x02035838, 0x34 bytes
; calls: Strlen, Sub_02035FB4, Sub_0201EA14
; called from 12 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02035838 38402de9
	movs     r5, r0                   ; 0203583C 0050b0e1
	moveq    r0, #0                   ; 02035840 0000a003
	popeq    {r3, r4, r5, pc}         ; 02035844 3880bd08
	bl       Strlen                   ; 02035848 6aa4ffeb
	add      r0, r0, #1               ; 0203584C 010080e2
	bl       Sub_02035FB4             ; 02035850 d70100eb
	movs     r4, r0                   ; 02035854 0040b0e1
	beq      .loc_02035864            ; 02035858 0100000a
	mov      r1, r5                   ; 0203585C 0510a0e1
	bl       Sub_0201EA14             ; 02035860 6ba4ffeb
.loc_02035864:
	mov      r0, r4                   ; 02035864 0400a0e1
	pop      {r3, r4, r5, pc}         ; 02035868 3880bde8


Memcpy_0203586C::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x0203586C, 0x40 bytes, class: memcpy
; called from 3 known site(s)
	.arm
	ldrsb    r3, [r0]                 ; 0203586C d030d0e1
	mov      r2, r0                   ; 02035870 0020a0e1
	cmp      r3, #0                   ; 02035874 000053e3
	beq      .loc_020358A0            ; 02035878 0800000a
	; ptr 0x0211BD08
	ldr      r1, [pc, #0x24]          ; 0203587C 24109fe5
.loc_02035880:
	cmp      r3, #0                   ; 02035880 000053e3
	blt      .loc_02035890            ; 02035884 010000ba
	cmp      r3, #0x80                ; 02035888 800053e3
	ldrblt   r3, [r1, r3]             ; 0203588C 0330d1b7
.loc_02035890:
	strb     r3, [r0]                 ; 02035890 0030c0e5
	ldrsb    r3, [r0, #1]!            ; 02035894 d130f0e1
	cmp      r3, #0                   ; 02035898 000053e3
	bne      .loc_02035880            ; 0203589C f7ffff1a
.loc_020358A0:
	mov      r0, r2                   ; 020358A0 0200a0e1
	bx       lr                       ; 020358A4 1eff2fe1
	.word    0x0211BD08          ; 020358A8


Thunk_020358AC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020358AC, 0x4 bytes
; called from 5 known site(s)
	.arm
	bx       lr                       ; 020358AC 1eff2fe1


Thunk_020358B0::
; Thunk/veneer: forwards control to another routine
; arm at 0x020358B0, 0x4 bytes
; called from 2 known site(s)
	.arm
	bx       lr                       ; 020358B0 1eff2fe1


Timer_020358B4::
; General logic (not yet identified)
; arm at 0x020358B4, 0x28 bytes, class: timer
; calls: OsGetTick, Thunk_02023F00
; called from 36 known site(s)
	.arm
	push     {r3, lr}                 ; 020358B4 08402de9
	bl       OsGetTick                ; 020358B8 5f44ffeb
	lsl      r1, r1, #6               ; 020358BC 0113a0e1
	orr      r1, r1, r0, lsr #26      ; 020358C0 201d81e1
	ldr      r2, [pc, #0xc]           ; 020358C4 0c209fe5
	lsl      r0, r0, #6               ; 020358C8 0003a0e1
	mov      r3, #0                   ; 020358CC 0030a0e3
	bl       Thunk_02023F00           ; 020358D0 8ab9ffeb
	pop      {r3, pc}                 ; 020358D4 0880bde8
	.word    0x000082EA          ; 020358D8


Thunk_020358DC::
; Thunk/veneer: forwards control to another routine
; arm at 0x020358DC, 0xC bytes
; called from 5 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc]                 ; 020358DC 00c09fe5
	bx       ip                       ; 020358E0 1cff2fe1
	; func pointer -> Sub_02005934
	.word    0x02005934          ; 020358E4


Sub_020358E8::
; Uses multiply instructions
; Leaf function (calls nothing)
; arm at 0x020358E8, 0x44 bytes
; called from 1 known site(s)
	.arm
	ldr      r2, [pc, #0x38]          ; 020358E8 38209fe5
	lsl      r1, r0, #0x10            ; 020358EC 0018a0e1
	lsr      r0, r0, #0x10            ; 020358F0 2008a0e1
	mul      r3, r0, r2               ; 020358F4 900203e0
	lsr      r1, r1, #0x10            ; 020358F8 2118a0e1
	mul      r2, r1, r2               ; 020358FC 910202e0
	lsl      r0, r3, #0x11            ; 02035900 8308a0e1
	add      r0, r2, r0, lsr #1       ; 02035904 a00082e0
	cmn      r0, #0x80000001          ; 02035908 060170e3
	bichi    r0, r0, #0x80000000      ; 0203590C 0201c083
	addhi    r0, r0, #1               ; 02035910 01008082
	add      r0, r0, r3, lsr #15      ; 02035914 a30780e0
	cmn      r0, #0x80000001          ; 02035918 060170e3
	bichi    r0, r0, #0x80000000      ; 0203591C 0201c083
	addhi    r0, r0, #1               ; 02035920 01008082
	bx       lr                       ; 02035924 1eff2fe1
	.word    0x000041A7          ; 02035928


Sub_0203592C::
; General logic (not yet identified)
; arm at 0x0203592C, 0x1C bytes
; calls: Sub_020358E8
; called from 1 known site(s)
	.arm
	push     {r4, lr}                 ; 0203592C 10402de9
	; ptr 0x0214C2FC
	ldr      r4, [pc, #0xc]           ; 02035930 0c409fe5
	ldr      r0, [r4, #4]             ; 02035934 040094e5
	bl       Sub_020358E8             ; 02035938 eaffffeb
	str      r0, [r4, #4]             ; 0203593C 040084e5
	pop      {r4, pc}                 ; 02035940 1080bde8
	.word    0x0214C2FC          ; 02035944


Sub_02035948::
; Leaf function (calls nothing)
; arm at 0x02035948, 0x1C bytes
; called from 2 known site(s)
	.arm
	bic      r1, r0, #0x80000000      ; 02035948 0211c0e3
	cmp      r0, #0                   ; 0203594C 000050e3
	; ptr 0x0214C2FC
	ldr      r0, [pc, #8]             ; 02035950 08009fe5
	moveq    r1, #1                   ; 02035954 0110a003
	str      r1, [r0, #4]             ; 02035958 041080e5
	bx       lr                       ; 0203595C 1eff2fe1
	.word    0x0214C2FC          ; 02035960


Sub_02035964::
; General logic (not yet identified)
; arm at 0x02035964, 0x24 bytes
; calls: Sub_0203592C, DivmodU32
; called from 2 known site(s)
	.arm
	push     {r3, r4, r5, lr}         ; 02035964 38402de9
	mov      r5, r0                   ; 02035968 0050a0e1
	subs     r4, r1, r5               ; 0203596C 054051e0
	popeq    {r3, r4, r5, pc}         ; 02035970 3880bd08
	bl       Sub_0203592C             ; 02035974 ecffffeb
	mov      r1, r4                   ; 02035978 0410a0e1
	bl       DivmodU32                ; 0203597C fcb9ffeb
	add      r0, r1, r5               ; 02035980 050081e0
	pop      {r3, r4, r5, pc}         ; 02035984 3880bde8


Sub_02035988::
; Leaf function (calls nothing)
; arm at 0x02035988, 0x54 bytes
; called from 1 known site(s)
	.arm
	cmp      r2, #2                   ; 02035988 020052e3
	ldrsbge  r3, [r0, #1]             ; 0203598C d130d0a1
	ldrsbge  ip, [r0]                 ; 02035990 d0c0d0a1
	asrge    r3, r3, #4               ; 02035994 4332a0a1
	orrge    r3, r3, ip, lsl #2       ; 02035998 0c3183a1
	strbge   r3, [r1]                 ; 0203599C 0030c1a5
	cmp      r2, #3                   ; 020359A0 030052e3
	blt      .loc_020359C0            ; 020359A4 050000ba
	ldrsb    ip, [r0, #1]             ; 020359A8 d1c0d0e1
	ldrsb    r3, [r0, #2]             ; 020359AC d230d0e1
	lsl      ip, ip, #0x1c            ; 020359B0 0ccea0e1
	asr      r3, r3, #2               ; 020359B4 4331a0e1
	orr      r3, r3, ip, lsr #24      ; 020359B8 2c3c83e1
	strb     r3, [r1, #1]             ; 020359BC 0130c1e5
.loc_020359C0:
	cmp      r2, #4                   ; 020359C0 040052e3
	ldrsbge  r2, [r0, #2]             ; 020359C4 d220d0a1
	ldrsbge  r0, [r0, #3]             ; 020359C8 d300d0a1
	lslge    r2, r2, #0x1e            ; 020359CC 022fa0a1
	orrge    r0, r0, r2, lsr #24      ; 020359D0 220c80a1
	strbge   r0, [r1, #2]             ; 020359D4 0200c1a5
	bx       lr                       ; 020359D8 1eff2fe1


Memcpy_020359DC::
; Small leaf loop that loads and stores memory (memcpy/copy-style)
; Leaf function (calls nothing)
; Contains a loop
; arm at 0x020359DC, 0x90 bytes, class: memcpy
; called from 1 known site(s)
	.arm
	push     {r3, r4, lr}             ; 020359DC 18402de9
	sub      sp, sp, #4               ; 020359E0 04d04de2
	cmp      r2, #0                   ; 020359E4 000052e3
	mov      ip, #0                   ; 020359E8 00c0a0e3
	ble      .loc_02035A08            ; 020359EC 050000da
	add      r3, sp, #0               ; 020359F0 00308de2
.loc_020359F4:
	ldrsb    r4, [r0, ip]             ; 020359F4 dc4090e1
	strb     r4, [r3, ip]             ; 020359F8 0c40c3e7
	add      ip, ip, #1               ; 020359FC 01c08ce2
	cmp      ip, r2                   ; 02035A00 02005ce1
	blt      .loc_020359F4            ; 02035A04 faffffba
.loc_02035A08:
	cmp      ip, #3                   ; 02035A08 03005ce3
	bge      .loc_02035A28            ; 02035A0C 050000aa
	mov      r2, #0                   ; 02035A10 0020a0e3
	add      r0, sp, #0               ; 02035A14 00008de2
.loc_02035A18:
	strb     r2, [r0, ip]             ; 02035A18 0c20c0e7
	add      ip, ip, #1               ; 02035A1C 01c08ce2
	cmp      ip, #3                   ; 02035A20 03005ce3
	blt      .loc_02035A18            ; 02035A24 fbffffba
.loc_02035A28:
	ldrb     r4, [sp]                 ; 02035A28 0040dde5
	ldrb     lr, [sp, #1]             ; 02035A2C 01e0dde5
	ldrb     r2, [sp, #2]             ; 02035A30 0220dde5
	lsl      r3, r4, #0x1e            ; 02035A34 043fa0e1
	asr      r0, lr, #4               ; 02035A38 4e02a0e1
	asr      r4, r4, #2               ; 02035A3C 4441a0e1
	orr      ip, r0, r3, lsr #26      ; 02035A40 23cd80e1
	and      r0, r2, #0x3f            ; 02035A44 3f0002e2
	lsl      r3, lr, #0x1c            ; 02035A48 0e3ea0e1
	asr      r2, r2, #6               ; 02035A4C 4223a0e1
	orr      r2, r2, r3, lsr #26      ; 02035A50 232d82e1
	strb     r4, [r1]                 ; 02035A54 0040c1e5
	strb     ip, [r1, #1]             ; 02035A58 01c0c1e5
	strb     r2, [r1, #2]             ; 02035A5C 0220c1e5
	strb     r0, [r1, #3]             ; 02035A60 0300c1e5
	add      sp, sp, #4               ; 02035A64 04d08de2
	pop      {r3, r4, pc}             ; 02035A68 1880bde8


Sub_02035A6C::
; References strings: "[]_+/=-_=" | "+/=-_="
; Contains a loop
; arm at 0x02035A6C, 0x1DC bytes
; calls: Sub_02035988, Sub_0201C62C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02035A6C f84f2de9
	ldr      r4, [sp, #0x28]          ; 02035A70 28409de5
	mov      r7, #0                   ; 02035A74 0070a0e3
	mov      sl, r0                   ; 02035A78 00a0a0e1
	mov      sb, r1                   ; 02035A7C 0190a0e1
	mov      r8, r2                   ; 02035A80 0280a0e1
	mov      fp, r3                   ; 02035A84 03b0a0e1
	mov      r6, r7                   ; 02035A88 0760a0e1
	cmp      r4, #1                   ; 02035A8C 010054e3
	mov      r0, r7                   ; 02035A90 0700a0e1
	beq      .loc_02035AA4            ; 02035A94 0200000a
	cmp      r4, #2                   ; 02035A98 020054e3
	beq      .loc_02035AAC            ; 02035A9C 0200000a
	b        .loc_02035AB4            ; 02035AA0 030000ea
.loc_02035AA4:
	; string "[]_+/=-_="
	ldr      r5, [pc, #0x190]         ; 02035AA4 90519fe5
	b        .loc_02035AB8            ; 02035AA8 020000ea
.loc_02035AAC:
	; ptr 0x0211C14B
	ldr      r5, [pc, #0x18c]         ; 02035AAC 8c519fe5
	b        .loc_02035AB8            ; 02035AB0 000000ea
.loc_02035AB4:
	; string "+/=-_="
	ldr      r5, [pc, #0x188]         ; 02035AB4 88519fe5
.loc_02035AB8:
	cmp      r8, #0                   ; 02035AB8 000058e3
	bgt      .loc_02035AD0            ; 02035ABC 030000ca
	cmp      fp, #0                   ; 02035AC0 00005be3
	strne    r0, [fp]                 ; 02035AC4 00008b15
	strb     r0, [sb]                 ; 02035AC8 0000c9e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02035ACC f88fbde8
.loc_02035AD0:
	add      r4, sp, #0               ; 02035AD0 00408de2
	b        .loc_02035BD0            ; 02035AD4 3d0000ea
.loc_02035AD8:
	cmp      r0, #0x30                ; 02035AD8 300050e3
	blt      .loc_02035B00            ; 02035ADC 070000ba
	cmp      r0, #0x39                ; 02035AE0 390050e3
	bgt      .loc_02035B00            ; 02035AE4 050000ca
	lsr      r2, r7, #0x1f            ; 02035AE8 a72fa0e1
	rsb      r1, r2, r7, lsl #30      ; 02035AEC 071f62e0
	add      r1, r2, r1, ror #30      ; 02035AF0 611f82e0
	add      r0, r0, #4               ; 02035AF4 040080e2
.loc_02035AF8:
	strb     r0, [r4, r1]             ; 02035AF8 0100c4e7
	b        .loc_02035BB0            ; 02035AFC 2b0000ea
.loc_02035B00:
	cmp      r0, #0x61                ; 02035B00 610050e3
	blt      .loc_02035B24            ; 02035B04 060000ba
	cmp      r0, #0x7a                ; 02035B08 7a0050e3
	bgt      .loc_02035B24            ; 02035B0C 040000ca
	lsr      r2, r7, #0x1f            ; 02035B10 a72fa0e1
	rsb      r1, r2, r7, lsl #30      ; 02035B14 071f62e0
	add      r1, r2, r1, ror #30      ; 02035B18 611f82e0
	sub      r0, r0, #0x47            ; 02035B1C 470040e2
	b        .loc_02035AF8            ; 02035B20 f4ffffea
.loc_02035B24:
	cmp      r0, #0x41                ; 02035B24 410050e3
	blt      .loc_02035B48            ; 02035B28 060000ba
	cmp      r0, #0x5a                ; 02035B2C 5a0050e3
	bgt      .loc_02035B48            ; 02035B30 040000ca
	lsr      r2, r7, #0x1f            ; 02035B34 a72fa0e1
	rsb      r1, r2, r7, lsl #30      ; 02035B38 071f62e0
	add      r1, r2, r1, ror #30      ; 02035B3C 611f82e0
	sub      r0, r0, #0x41            ; 02035B40 410040e2
	b        .loc_02035AF8            ; 02035B44 ebffffea
.loc_02035B48:
	ldrsb    r1, [r5]                 ; 02035B48 d010d5e1
	cmp      r1, r0                   ; 02035B4C 000051e1
	bne      .loc_02035B68            ; 02035B50 0400001a
	lsr      r1, r7, #0x1f            ; 02035B54 a71fa0e1
	rsb      r0, r1, r7, lsl #30      ; 02035B58 070f61e0
	add      r1, r1, r0, ror #30      ; 02035B5C 601f81e0
	mov      r0, #0x3e                ; 02035B60 3e00a0e3
	b        .loc_02035AF8            ; 02035B64 e3ffffea
.loc_02035B68:
	ldrsb    r1, [r5, #1]             ; 02035B68 d110d5e1
	cmp      r1, r0                   ; 02035B6C 000051e1
	bne      .loc_02035B88            ; 02035B70 0400001a
	lsr      r1, r7, #0x1f            ; 02035B74 a71fa0e1
	rsb      r0, r1, r7, lsl #30      ; 02035B78 070f61e0
	add      r1, r1, r0, ror #30      ; 02035B7C 601f81e0
	mov      r0, #0x3f                ; 02035B80 3f00a0e3
	b        .loc_02035AF8            ; 02035B84 dbffffea
.loc_02035B88:
	ldrsb    r2, [sl, r7]             ; 02035B88 d7209ae1
	ldrsb    r1, [r5, #2]             ; 02035B8C d210d5e1
	mov      r0, #0                   ; 02035B90 0000a0e3
	cmp      r1, r2                   ; 02035B94 020051e1
	cmpne    r2, #0                   ; 02035B98 00005213
	beq      .loc_02035BE8            ; 02035B9C 1100000a
	cmp      fp, #0                   ; 02035BA0 00005be3
	strne    r0, [fp]                 ; 02035BA4 00008b15
	strb     r0, [sb]                 ; 02035BA8 0000c9e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02035BAC f88fbde8
.loc_02035BB0:
	cmp      r1, #3                   ; 02035BB0 030051e3
	bne      .loc_02035BCC            ; 02035BB4 0400001a
	mov      r0, r4                   ; 02035BB8 0400a0e1
	mov      r2, #4                   ; 02035BBC 0420a0e3
	add      r1, sb, r6               ; 02035BC0 061089e0
	bl       Sub_02035988             ; 02035BC4 6fffffeb
	add      r6, r6, #3               ; 02035BC8 036086e2
.loc_02035BCC:
	add      r7, r7, #1               ; 02035BCC 017087e2
.loc_02035BD0:
	cmp      r7, r8                   ; 02035BD0 080057e1
	bge      .loc_02035BE8            ; 02035BD4 030000aa
	ldrsb    r0, [sl, r7]             ; 02035BD8 d7009ae1
	ldrsb    r1, [r5, #2]             ; 02035BDC d210d5e1
	cmp      r1, r0                   ; 02035BE0 000051e1
	bne      .loc_02035AD8            ; 02035BE4 bbffff1a
.loc_02035BE8:
	cmp      r7, #0                   ; 02035BE8 000057e3
	beq      .loc_02035C30            ; 02035BEC 0f00000a
	lsr      r1, r7, #0x1f            ; 02035BF0 a71fa0e1
	rsb      r0, r1, r7, lsl #30      ; 02035BF4 070f61e0
	adds     r7, r1, r0, ror #30      ; 02035BF8 607f91e0
	beq      .loc_02035C30            ; 02035BFC 0b00000a
	ldrsb    r1, [r5, #2]             ; 02035C00 d210d5e1
	add      r4, sp, #0               ; 02035C04 00408de2
	add      r0, r4, r7               ; 02035C08 070084e0
	rsb      r2, r7, #4               ; 02035C0C 042067e2
	bl       Sub_0201C62C             ; 02035C10 859affeb
	mov      r0, r4                   ; 02035C14 0400a0e1
	mov      r2, r7                   ; 02035C18 0720a0e1
	add      r1, sb, r6               ; 02035C1C 061089e0
	bl       Sub_02035988             ; 02035C20 58ffffeb
	cmp      r7, #3                   ; 02035C24 030057e3
	addeq    r6, r6, #2               ; 02035C28 02608602
	addne    r6, r6, #1               ; 02035C2C 01608612
.loc_02035C30:
	cmp      fp, #0                   ; 02035C30 00005be3
	strne    r6, [fp]                 ; 02035C34 00608b15
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02035C38 f88fbde8
	; ptr to string "[]_+/=-_="
	.word    0x0211C145          ; 02035C3C
	.word    0x0211C14B          ; 02035C40
	; ptr to string "+/=-_="
	.word    0x0211C148          ; 02035C44


Sub_02035C48::
; References strings: "[]_+/=-_=" | "+/=-_="
; Uses multiply instructions
; Contains a loop
; arm at 0x02035C48, 0x138 bytes
; calls: Memcpy_020359DC
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, lr} ; 02035C48 f0472de9
	mov      r7, r1                   ; 02035C4C 0170a0e1
	mov      r6, r2                   ; 02035C50 0260a0e1
	mov      sl, r0                   ; 02035C54 00a0a0e1
	mov      r5, r7                   ; 02035C58 0750a0e1
	mov      sb, r6                   ; 02035C5C 0690a0e1
	cmp      r3, #1                   ; 02035C60 010053e3
	beq      .loc_02035C74            ; 02035C64 0200000a
	cmp      r3, #2                   ; 02035C68 020053e3
	beq      .loc_02035C7C            ; 02035C6C 0200000a
	b        .loc_02035C84            ; 02035C70 030000ea
.loc_02035C74:
	; string "[]_+/=-_="
	ldr      r4, [pc, #0xf4]          ; 02035C74 f4409fe5
	b        .loc_02035C88            ; 02035C78 020000ea
.loc_02035C7C:
	; ptr 0x0211C14B
	ldr      r4, [pc, #0xf0]          ; 02035C7C f0409fe5
	b        .loc_02035C88            ; 02035C80 000000ea
.loc_02035C84:
	; string "+/=-_="
	ldr      r4, [pc, #0xec]          ; 02035C84 ec409fe5
.loc_02035C88:
	cmp      r6, #0                   ; 02035C88 000056e3
	ble      .loc_02035CC0            ; 02035C8C 0b0000da
	mov      r8, #3                   ; 02035C90 0380a0e3
.loc_02035C94:
	mov      r2, sb                   ; 02035C94 0920a0e1
	cmp      sb, #3                   ; 02035C98 030059e3
	movge    r2, r8                   ; 02035C9C 0820a0a1
	mov      r0, sl                   ; 02035CA0 0a00a0e1
	mov      r1, r7                   ; 02035CA4 0710a0e1
	bl       Memcpy_020359DC          ; 02035CA8 4bffffeb
	sub      sb, sb, #3               ; 02035CAC 039049e2
	cmp      sb, #0                   ; 02035CB0 000059e3
	add      r7, r7, #4               ; 02035CB4 047087e2
	add      sl, sl, #3               ; 02035CB8 03a08ae2
	bgt      .loc_02035C94            ; 02035CBC f4ffffca
.loc_02035CC0:
	ldr      r1, [pc, #0xb4]          ; 02035CC0 b4109fe5
	mov      r2, #3                   ; 02035CC4 0320a0e3
	smull    r0, r3, r1, r6           ; 02035CC8 9106c3e0
	add      r3, r3, r6, lsr #31      ; 02035CCC a63f83e0
	smull    r0, r1, r2, r3           ; 02035CD0 9203c1e0
	sub      r3, r6, r0               ; 02035CD4 003046e0
	mov      r1, r7                   ; 02035CD8 0710a0e1
	cmp      r3, #1                   ; 02035CDC 010053e3
	subeq    r1, r7, #2               ; 02035CE0 02104702
	beq      .loc_02035CF0            ; 02035CE4 0100000a
	cmp      r3, #2                   ; 02035CE8 020053e3
	subeq    r1, r7, #1               ; 02035CEC 01104702
.loc_02035CF0:
	mov      r0, #0                   ; 02035CF0 0000a0e3
	strb     r0, [r7]                 ; 02035CF4 0000c7e5
	cmp      r7, r5                   ; 02035CF8 050057e1
	popls    {r4, r5, r6, r7, r8, sb, sl, pc} ; 02035CFC f087bd98
.loc_02035D00:
	sub      r7, r7, #1               ; 02035D00 017047e2
	cmp      r7, r1                   ; 02035D04 010057e1
	ldrsbhs  r0, [r4, #2]             ; 02035D08 d200d421
	strbhs   r0, [r7]                 ; 02035D0C 0000c725
	bhs      .loc_02035D64            ; 02035D10 1300002a
	ldrsb    r0, [r7]                 ; 02035D14 d000d7e1
	cmp      r0, #0x19                ; 02035D18 190050e3
	addle    r0, r0, #0x41            ; 02035D1C 410080d2
	strble   r0, [r7]                 ; 02035D20 0000c7d5
	ble      .loc_02035D64            ; 02035D24 0e0000da
	cmp      r0, #0x33                ; 02035D28 330050e3
	addle    r0, r0, #0x47            ; 02035D2C 470080d2
	strble   r0, [r7]                 ; 02035D30 0000c7d5
	ble      .loc_02035D64            ; 02035D34 0a0000da
	cmp      r0, #0x3d                ; 02035D38 3d0050e3
	suble    r0, r0, #4               ; 02035D3C 040040d2
	strble   r0, [r7]                 ; 02035D40 0000c7d5
	ble      .loc_02035D64            ; 02035D44 060000da
	cmp      r0, #0x3e                ; 02035D48 3e0050e3
	ldrsbeq  r0, [r4]                 ; 02035D4C d000d401
	strbeq   r0, [r7]                 ; 02035D50 0000c705
	beq      .loc_02035D64            ; 02035D54 0200000a
	cmp      r0, #0x3f                ; 02035D58 3f0050e3
	ldrsbeq  r0, [r4, #1]             ; 02035D5C d100d401
	strbeq   r0, [r7]                 ; 02035D60 0000c705
.loc_02035D64:
	cmp      r7, r5                   ; 02035D64 050057e1
	bhi      .loc_02035D00            ; 02035D68 e4ffff8a
	pop      {r4, r5, r6, r7, r8, sb, sl, pc} ; 02035D6C f087bde8
	; ptr to string "[]_+/=-_="
	.word    0x0211C145          ; 02035D70
	.word    0x0211C14B          ; 02035D74
	; ptr to string "+/=-_="
	.word    0x0211C148          ; 02035D78
	.word    0x55555556          ; 02035D7C


Thunk_02035D80::
; Thunk/veneer: forwards control to another routine
; arm at 0x02035D80, 0x4 bytes
; called from 1 known site(s)
	.arm
	bx       lr                       ; 02035D80 1eff2fe1


Sub_02035D84::
; General logic (not yet identified)
; arm at 0x02035D84, 0xB8 bytes
; calls: Thunk_020357E0, Thunk_020357EC, Thunk_02035D80, Thunk_020357F8
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 02035D84 f8402de9
	ldr      ip, [pc, #0xa0]          ; 02035D88 a0c09fe5
	mov      r7, r0                   ; 02035D8C 0070a0e1
	ldr      r0, [ip, #4]             ; 02035D90 04009ce5
	mov      r6, r1                   ; 02035D94 0160a0e1
	mov      r5, r2                   ; 02035D98 0250a0e1
	mov      r4, r3                   ; 02035D9C 0340a0e1
	cmp      r0, #0                   ; 02035DA0 000050e3
	bne      .loc_02035DB8            ; 02035DA4 0300001a
	ldr      r0, [pc, #0x84]          ; 02035DA8 84009fe5
	mov      r1, #1                   ; 02035DAC 0110a0e3
	str      r1, [ip, #4]             ; 02035DB0 04108ce5
	bl       Thunk_020357E0           ; 02035DB4 89feffeb
.loc_02035DB8:
	ldr      r0, [pc, #0x74]          ; 02035DB8 74009fe5
	bl       Thunk_020357EC           ; 02035DBC 8afeffeb
	ldr      r0, [pc, #0x70]          ; 02035DC0 70009fe5
	add      r1, r7, r7, lsl #2       ; 02035DC4 071187e0
	add      r0, r0, r1               ; 02035DC8 010080e0
	ldrb     r0, [r6, r0]             ; 02035DCC 0000d6e7
	tst      r0, r5                   ; 02035DD0 050010e1
	beq      .loc_02035E24            ; 02035DD4 1200000a
	ldr      r0, [pc, #0x50]          ; 02035DD8 50009fe5
	ldr      lr, [r0]                 ; 02035DDC 00e090e5
	cmp      lr, #0                   ; 02035DE0 00005ee3
	beq      .loc_02035E08            ; 02035DE4 0700000a
	ldr      ip, [sp, #0x18]          ; 02035DE8 18c09de5
	mov      r0, r7                   ; 02035DEC 0700a0e1
	mov      r1, r6                   ; 02035DF0 0610a0e1
	mov      r2, r5                   ; 02035DF4 0520a0e1
	mov      r3, r4                   ; 02035DF8 0430a0e1
	str      ip, [sp]                 ; 02035DFC 00c08de5
	blx      lr                       ; 02035E00 3eff2fe1
	b        .loc_02035E24            ; 02035E04 060000ea
.loc_02035E08:
	ldr      ip, [sp, #0x18]          ; 02035E08 18c09de5
	mov      r0, r7                   ; 02035E0C 0700a0e1
	mov      r1, r6                   ; 02035E10 0610a0e1
	mov      r2, r5                   ; 02035E14 0520a0e1
	mov      r3, r4                   ; 02035E18 0430a0e1
	str      ip, [sp]                 ; 02035E1C 00c08de5
	bl       Thunk_02035D80           ; 02035E20 d6ffffeb
.loc_02035E24:
	ldr      r0, [pc, #8]             ; 02035E24 08009fe5
	bl       Thunk_020357F8           ; 02035E28 72feffeb
	pop      {r3, r4, r5, r6, r7, pc} ; 02035E2C f880bde8
	.word    0x02164294          ; 02035E30
	.word    0x0216429C          ; 02035E34
	.word    0x021642B4          ; 02035E38


Sub_02035E3C::
; General logic (not yet identified)
; arm at 0x02035E3C, 0x4 bytes
; called from 67 known site(s)
	.arm
	push     {r0, r1, r2, r3}         ; 02035E3C 0f002de9


Sub_02035E40::
; General logic (not yet identified)
; arm at 0x02035E40, 0x28 bytes
; calls: Sub_02035D84
; called from 0 known site(s)
	.arm
	push     {r3, lr}                 ; 02035E40 08402de9
	add      r3, sp, #0x14            ; 02035E44 14308de2
	bic      r3, r3, #3               ; 02035E48 0330c3e3
	add      r3, r3, #4               ; 02035E4C 043083e2
	str      r3, [sp]                 ; 02035E50 00308de5
	ldr      r3, [sp, #0x14]          ; 02035E54 14309de5
	bl       Sub_02035D84             ; 02035E58 c9ffffeb
	pop      {r3, lr}                 ; 02035E5C 0840bde8
	add      sp, sp, #0x10            ; 02035E60 10d08de2
	bx       lr                       ; 02035E64 1eff2fe1


Sub_02035E68::
; References strings: "%02X"
; Contains a loop
; arm at 0x02035E68, 0xAC bytes
; calls: Sub_0201C62C, Sub_02004F4C
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02035E68 f84f2de9
	mov      sb, r1                   ; 02035E6C 0190a0e1
	mov      r8, r2                   ; 02035E70 0280a0e1
	mov      sl, r0                   ; 02035E74 00a0a0e1
	mov      r0, sb                   ; 02035E78 0900a0e1
	mov      r1, #0x20                ; 02035E7C 2010a0e3
	mov      r2, #0x40                ; 02035E80 4020a0e3
	add      r6, sb, #0x29            ; 02035E84 296089e2
	and      r5, r8, #1               ; 02035E88 015008e2
	bl       Sub_0201C62C             ; 02035E8C e699ffeb
	cmp      r8, #0                   ; 02035E90 000058e3
	sub      r8, r8, #1               ; 02035E94 018048e2
	beq      .loc_02035EF8            ; 02035E98 1600000a
	; ptr 0x0211BE08
	ldr      r4, [pc, #0x68]          ; 02035E9C 68409fe5
	mov      fp, #0x2e                ; 02035EA0 2eb0a0e3
.loc_02035EA4:
	ldrb     r7, [sl], #1             ; 02035EA4 0170dae4
	; string "%02X"
	ldr      r1, [pc, #0x60]          ; 02035EA8 60109fe5
	mov      r0, sb                   ; 02035EAC 0900a0e1
	mov      r2, r7                   ; 02035EB0 0720a0e1
	bl       Sub_02004F4C             ; 02035EB4 243cffeb
	cmp      r7, #0x80                ; 02035EB8 800057e3
	movhs    r0, #0                   ; 02035EBC 0000a023
	lsllo    r0, r7, #1               ; 02035EC0 8700a031
	ldrhlo   r0, [r4, r0]             ; 02035EC4 b0009431
	add      sb, sb, #2               ; 02035EC8 029089e2
	andlo    r0, r0, #0x10            ; 02035ECC 10000032
	cmp      r0, #0                   ; 02035ED0 000050e3
	strbne   r7, [r6], #1             ; 02035ED4 0170c614
	and      r0, r8, #1               ; 02035ED8 010008e2
	strbeq   fp, [r6], #1             ; 02035EDC 01b0c604
	cmp      r0, r5                   ; 02035EE0 050050e1
	moveq    r0, #0x20                ; 02035EE4 2000a003
	strbeq   r0, [sb], #1             ; 02035EE8 0100c904
	cmp      r8, #0                   ; 02035EEC 000058e3
	sub      r8, r8, #1               ; 02035EF0 018048e2
	bne      .loc_02035EA4            ; 02035EF4 eaffff1a
.loc_02035EF8:
	mov      r0, #0x20                ; 02035EF8 2000a0e3
	strb     r0, [sb]                 ; 02035EFC 0000c9e5
	mov      r0, #0                   ; 02035F00 0000a0e3
	strb     r0, [r6]                 ; 02035F04 0000c6e5
	pop      {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02035F08 f88fbde8
	.word    0x0211BE08          ; 02035F0C
	; ptr to string "%02X"
	.word    0x0214C52C          ; 02035F10


Sub_02035F14::
; Contains a loop
; arm at 0x02035F14, 0x80 bytes
; calls: Sub_02035E68, Sub_02035E3C
; called from 3 known site(s)
	.arm
	push     {r4, r5, r6, r7, r8, sb, sl, fp, lr} ; 02035F14 f04f2de9
	sub      sp, sp, #0x54            ; 02035F18 54d04de2
	ldr      r5, [sp, #0x78]          ; 02035F1C 78509de5
	mov      sl, r0                   ; 02035F20 00a0a0e1
	cmp      r5, #0                   ; 02035F24 000055e3
	mov      sb, r1                   ; 02035F28 0190a0e1
	mov      r8, r2                   ; 02035F2C 0280a0e1
	mov      r7, r3                   ; 02035F30 0370a0e1
	addle    sp, sp, #0x54            ; 02035F34 54d08dd2
	pople    {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02035F38 f08fbdd8
	mov      fp, #0x10                ; 02035F3C 10b0a0e3
	add      r4, sp, #4               ; 02035F40 04408de2
.loc_02035F44:
	mov      r6, r5                   ; 02035F44 0560a0e1
	cmp      r5, #0x10                ; 02035F48 100055e3
	movge    r6, fp                   ; 02035F4C 0b60a0a1
	mov      r0, r7                   ; 02035F50 0700a0e1
	mov      r1, r4                   ; 02035F54 0410a0e1
	mov      r2, r6                   ; 02035F58 0620a0e1
	bl       Sub_02035E68             ; 02035F5C c1ffffeb
	; ptr 0x0214C534
	ldr      r3, [pc, #0x28]          ; 02035F60 28309fe5
	mov      r0, sl                   ; 02035F64 0a00a0e1
	mov      r1, sb                   ; 02035F68 0910a0e1
	mov      r2, r8                   ; 02035F6C 0820a0e1
	str      r4, [sp]                 ; 02035F70 00408de5
	bl       Sub_02035E3C             ; 02035F74 b0ffffeb
	sub      r5, r5, r6               ; 02035F78 065045e0
	add      r7, r7, r6               ; 02035F7C 067087e0
	cmp      r5, #0                   ; 02035F80 000055e3
	bgt      .loc_02035F44            ; 02035F84 eeffffca
	add      sp, sp, #0x54            ; 02035F88 54d08de2
	pop      {r4, r5, r6, r7, r8, sb, sl, fp, pc} ; 02035F8C f08fbde8
	.word    0x0214C534          ; 02035F90


Thunk_02035F94::
; Thunk/veneer: forwards control to another routine
; arm at 0x02035F94, 0x4 bytes
; called from 0 known site(s)
	.arm
	bx       lr                       ; 02035F94 1eff2fe1


GamespySub_02035F98::
; Leaf function (calls nothing)
; arm at 0x02035F98, 0x1C bytes
; called from 1 known site(s)
	.arm
	ldr      ip, [pc, #0x10]          ; 02035F98 10c09fe5
	str      r0, [ip, #8]             ; 02035F9C 08008ce5
	str      r1, [ip, #0xc]           ; 02035FA0 0c108ce5
	str      r2, [ip, #0x10]          ; 02035FA4 10208ce5
	str      r3, [ip, #0x14]          ; 02035FA8 14308ce5
	bx       lr                       ; 02035FAC 1eff2fe1
	.word    0x021641EC          ; 02035FB0


Sub_02035FB4::
; Leaf function (calls nothing)
; arm at 0x02035FB4, 0x18 bytes
; called from 39 known site(s)
	.arm
	push     {r3, lr}                 ; 02035FB4 08402de9
	ldr      r1, [pc, #8]             ; 02035FB8 08109fe5
	ldr      r1, [r1, #8]             ; 02035FBC 081091e5
	blx      r1                       ; 02035FC0 31ff2fe1
	pop      {r3, pc}                 ; 02035FC4 0880bde8
	.word    0x021641EC          ; 02035FC8


Sub_02035FCC::
; Leaf function (calls nothing)
; arm at 0x02035FCC, 0x18 bytes
; called from 8 known site(s)
	.arm
	push     {r3, lr}                 ; 02035FCC 08402de9
	ldr      r2, [pc, #8]             ; 02035FD0 08209fe5
	ldr      r2, [r2, #0x10]          ; 02035FD4 102092e5
	blx      r2                       ; 02035FD8 32ff2fe1
	pop      {r3, pc}                 ; 02035FDC 0880bde8
	.word    0x021641EC          ; 02035FE0


Sub_02035FE4::
; Leaf function (calls nothing)
; arm at 0x02035FE4, 0x20 bytes
; called from 46 known site(s)
	.arm
	push     {r3, lr}                 ; 02035FE4 08402de9
	cmp      r0, #0                   ; 02035FE8 000050e3
	popeq    {r3, pc}                 ; 02035FEC 0880bd08
	ldr      r1, [pc, #8]             ; 02035FF0 08109fe5
	ldr      r1, [r1, #0xc]           ; 02035FF4 0c1091e5
	blx      r1                       ; 02035FF8 31ff2fe1
	pop      {r3, pc}                 ; 02035FFC 0880bde8
	.word    0x021641EC          ; 02036000


GamespySub_02036004::
; General logic (not yet identified)
; arm at 0x02036004, 0x74 bytes
; calls: Sub_020354B4, Sub_02073814
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 02036004 70402de9
	lsl      r1, r1, #0x10            ; 02036008 0118a0e1
	lsr      r1, r1, #0x10            ; 0203600C 2118a0e1
	asr      r3, r1, #8               ; 02036010 4134a0e1
	lsl      r1, r1, #8               ; 02036014 0114a0e1
	and      r3, r3, #0xff            ; 02036018 ff3003e2
	and      r1, r1, #0xff00          ; 0203601C ff1c01e2
	mov      r4, r2                   ; 02036020 0240a0e1
	orr      r1, r3, r1               ; 02036024 011083e1
	mov      r5, #2                   ; 02036028 0250a0e3
	mov      r6, r0                   ; 0203602C 0060a0e1
	strb     r5, [r4, #1]             ; 02036030 0150c4e5
	strh     r1, [r4, #2]             ; 02036034 b210c4e1
	bl       Sub_020354B4             ; 02036038 1dfdffeb
	sub      r1, r5, #3               ; 0203603C 031045e2
	str      r0, [r4, #4]             ; 02036040 040084e5
	cmp      r0, r1                   ; 02036044 010050e1
	bne      .loc_02036070            ; 02036048 0800001a
	mov      r0, r6                   ; 0203604C 0600a0e1
	bl       Sub_02073814             ; 02036050 eff500eb
	cmp      r0, #0                   ; 02036054 000050e3
	moveq    r0, #0                   ; 02036058 0000a003
	popeq    {r4, r5, r6, pc}         ; 0203605C 7080bd08
	ldr      r0, [r0, #0xc]           ; 02036060 0c0090e5
	ldr      r0, [r0]                 ; 02036064 000090e5
	ldr      r0, [r0]                 ; 02036068 000090e5
	str      r0, [r4, #4]             ; 0203606C 040084e5
.loc_02036070:
	mov      r0, #1                   ; 02036070 0100a0e3
	pop      {r4, r5, r6, pc}         ; 02036074 7080bde8


Timer_02036078::
; General logic (not yet identified)
; arm at 0x02036078, 0x4C bytes, class: timer
; calls: Sub_02035434, Timer_020358B4
; called from 2 known site(s)
	.arm
	push     {r4, lr}                 ; 02036078 10402de9
	sub      sp, sp, #8               ; 0203607C 08d04de2
	ldr      r1, [pc, #0x30]          ; 02036080 30109fe5
	mov      r0, #8                   ; 02036084 0800a0e3
	str      r1, [sp]                 ; 02036088 00108de5
	ldr      r4, [pc, #0x28]          ; 0203608C 28409fe5
	str      r0, [sp, #4]             ; 02036090 04008de5
	ldr      r0, [r4]                 ; 02036094 000094e5
	ldr      r2, [r4, #0x4c]          ; 02036098 4c2094e5
	ldr      r1, [pc, #0x1c]          ; 0203609C 1c109fe5
	mov      r3, #0                   ; 020360A0 0030a0e3
	bl       Sub_02035434             ; 020360A4 e2fcffeb
	bl       Timer_020358B4           ; 020360A8 01feffeb
	str      r0, [r4, #0x50]          ; 020360AC 500084e5
	add      sp, sp, #8               ; 020360B0 08d08de2
	pop      {r4, pc}                 ; 020360B4 1080bde8
	.word    0x02164374          ; 020360B8
	.word    0x02164370          ; 020360BC
	.word    0x0216437C          ; 020360C0


Gamespy_020360C4::
; References strings: "%s.available.gs.nintendowifi.net"
; arm at 0x020360C4, 0xF0 bytes, class: wifi_net
; calls: Sub_0201EA14, Thunk_020358AC, Sub_02004F4C, GamespySub_02036004, Sub_02035304, Strlen, Memcpy_0201C5C0, Timer_02036078
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 020360C4 f8402de9
	sub      sp, sp, #0x40            ; 020360C8 40d04de2
	mov      r4, r0                   ; 020360CC 0040a0e1
	ldr      r0, [pc, #0xc0]          ; 020360D0 c0009fe5
	mov      r1, r4                   ; 020360D4 0410a0e1
	bl       Sub_0201EA14             ; 020360D8 4da2ffeb
	ldr      r0, [pc, #0xb8]          ; 020360DC b8009fe5
	mvn      r1, #0                   ; 020360E0 0010e0e3
	str      r1, [r0]                 ; 020360E4 001080e5
	bl       Thunk_020358AC           ; 020360E8 effdffeb
	ldr      r0, [pc, #0xac]          ; 020360EC ac009fe5
	ldrsb    r5, [r0]                 ; 020360F0 d050d0e1
	cmp      r5, #0                   ; 020360F4 000055e3
	bne      .loc_0203610C            ; 020360F8 0300001a
	; string "%s.available.gs.nintendowifi.net"
	ldr      r1, [pc, #0xa0]          ; 020360FC a0109fe5
	add      r0, sp, #0               ; 02036100 00008de2
	mov      r2, r4                   ; 02036104 0420a0e1
	bl       Sub_02004F4C             ; 02036108 8f3bffeb
.loc_0203610C:
	ldr      r0, [pc, #0x8c]          ; 0203610C 8c009fe5
	ldr      r1, [pc, #0x90]          ; 02036110 90109fe5
	cmp      r5, #0                   ; 02036114 000055e3
	ldr      r2, [pc, #0x8c]          ; 02036118 8c209fe5
	addeq    r0, sp, #0               ; 0203611C 00008d02
	bl       GamespySub_02036004      ; 02036120 b7ffffeb
	cmp      r0, #0                   ; 02036124 000050e3
	addeq    sp, sp, #0x40            ; 02036128 40d08d02
	popeq    {r3, r4, r5, r6, r7, pc} ; 0203612C f880bd08
	mov      r0, #2                   ; 02036130 0200a0e3
	mov      r7, #0                   ; 02036134 0070a0e3
	mov      r1, r0                   ; 02036138 0010a0e1
	mov      r2, r7                   ; 0203613C 0720a0e1
	bl       Sub_02035304             ; 02036140 6ffcffeb
	ldr      r5, [pc, #0x50]          ; 02036144 50509fe5
	sub      r1, r7, #1               ; 02036148 011047e2
	cmp      r0, r1                   ; 0203614C 010050e1
	addeq    sp, sp, #0x40            ; 02036150 40d08d02
	str      r0, [r5]                 ; 02036154 000085e5
	popeq    {r3, r4, r5, r6, r7, pc} ; 02036158 f880bd08
	mov      r1, #9                   ; 0203615C 0910a0e3
	mov      r0, r4                   ; 02036160 0400a0e1
	strb     r1, [r5, #0xc]           ; 02036164 0c10c5e5
	bl       Strlen                   ; 02036168 22a2ffeb
	mov      r6, r0                   ; 0203616C 0060a0e1
	ldr      r0, [pc, #0x38]          ; 02036170 38009fe5
	mov      r1, r4                   ; 02036174 0410a0e1
	add      r2, r6, #1               ; 02036178 012086e2
	bl       Memcpy_0201C5C0          ; 0203617C 0f99ffeb
	add      r0, r6, #6               ; 02036180 060086e2
	str      r0, [r5, #0x4c]          ; 02036184 4c0085e5
	bl       Timer_02036078           ; 02036188 baffffeb
	str      r7, [r5, #0x54]          ; 0203618C 547085e5
	add      sp, sp, #0x40            ; 02036190 40d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02036194 f880bde8
	.word    0x021642F0          ; 02036198
	.word    0x02164370          ; 0203619C
	.word    0x02164330          ; 020361A0
	; ptr to string "%s.available.gs.nintendowifi.net"
	.word    0x0214C53C          ; 020361A4
	.word    0x00006CFC          ; 020361A8
	.word    0x02164374          ; 020361AC
	.word    0x02164381          ; 020361B0


Sub_020361B4::
; General logic (not yet identified)
; arm at 0x020361B4, 0xB8 bytes
; calls: Strlen_0201C66C
; called from 1 known site(s)
	.arm
	push     {r4, r5, r6, lr}         ; 020361B4 70402de9
	mov      r5, r0                   ; 020361B8 0050a0e1
	cmp      r1, #7                   ; 020361BC 070051e3
	mov      r6, r2                   ; 020361C0 0260a0e1
	mov      r4, r3                   ; 020361C4 0340a0e1
	movlt    r0, #1                   ; 020361C8 0100a0b3
	poplt    {r4, r5, r6, pc}         ; 020361CC 7080bdb8
	ldr      r1, [pc, #0x88]          ; 020361D0 88109fe5
	add      r0, r6, #4               ; 020361D4 040086e2
	mov      r2, #4                   ; 020361D8 0420a0e3
	bl       Strlen_0201C66C          ; 020361DC 2299ffeb
	cmp      r0, #0                   ; 020361E0 000050e3
	movne    r0, #1                   ; 020361E4 0100a013
	popne    {r4, r5, r6, pc}         ; 020361E8 7080bd18
	ldr      r0, [pc, #0x70]          ; 020361EC 70009fe5
	ldrh     r1, [r6, #2]             ; 020361F0 b210d6e1
	ldrh     r0, [r0, #6]             ; 020361F4 b600d0e1
	cmp      r1, r0                   ; 020361F8 000051e1
	movne    r0, #1                   ; 020361FC 0100a013
	popne    {r4, r5, r6, pc}         ; 02036200 7080bd18
	; ptr 0x0214C560
	ldr      r1, [pc, #0x5c]          ; 02036204 5c109fe5
	mov      r0, r5                   ; 02036208 0500a0e1
	mov      r2, #3                   ; 0203620C 0320a0e3
	bl       Strlen_0201C66C          ; 02036210 1599ffeb
	cmp      r0, #0                   ; 02036214 000050e3
	movne    r0, #1                   ; 02036218 0100a013
	popne    {r4, r5, r6, pc}         ; 0203621C 7080bd18
	ldrsb    r2, [r5, #3]             ; 02036220 d320d5e1
	ldrsb    r1, [r5, #4]             ; 02036224 d410d5e1
	ldrsb    r0, [r5, #5]             ; 02036228 d500d5e1
	lsl      r3, r2, #0x18            ; 0203622C 023ca0e1
	lsl      r2, r1, #0x10            ; 02036230 0128a0e1
	lsl      r1, r0, #8               ; 02036234 0014a0e1
	and      r3, r3, #0xff000000      ; 02036238 ff3403e2
	and      r2, r2, #0xff0000        ; 0203623C ff2802e2
	ldrb     r0, [r5, #6]             ; 02036240 0600d5e5
	orr      r2, r3, r2               ; 02036244 022083e1
	and      r1, r1, #0xff00          ; 02036248 ff1c01e2
	orr      r1, r2, r1               ; 0203624C 011082e1
	orr      r0, r1, r0               ; 02036250 000081e1
	str      r0, [r4]                 ; 02036254 000084e5
	mov      r0, #0                   ; 02036258 0000a0e3
	pop      {r4, r5, r6, pc}         ; 0203625C 7080bde8
	.word    0x02164378          ; 02036260
	.word    0x02164370          ; 02036264
	.word    0x0214C560          ; 02036268


Sub_0203626C::
; General logic (not yet identified)
; arm at 0x0203626C, 0x120 bytes
; calls: Sub_0203567C, Sub_020353F0, Sub_020361B4, Sub_02035318, Timer_020358B4, Timer_02036078
; called from 1 known site(s)
	.arm
	push     {r3, r4, r5, r6, r7, lr} ; 0203626C f8402de9
	sub      sp, sp, #0x58            ; 02036270 58d04de2
	ldr      r4, [pc, #0x108]         ; 02036274 08419fe5
	mov      r2, #8                   ; 02036278 0820a0e3
	ldr      r0, [r4]                 ; 0203627C 000094e5
	sub      r1, r2, #9               ; 02036280 091042e2
	cmp      r0, r1                   ; 02036284 010050e1
	str      r2, [sp, #0xc]           ; 02036288 0c208de5
	ldr      r5, [pc, #0xf4]          ; 0203628C f4509fe5
	moveq    r0, #1                   ; 02036290 0100a003
	addeq    sp, sp, #0x58            ; 02036294 58d08d02
	streq    r0, [r5]                 ; 02036298 00008505
	popeq    {r3, r4, r5, r6, r7, pc} ; 0203629C f880bd08
	bl       Sub_0203567C             ; 020362A0 f5fcffeb
	cmp      r0, #0                   ; 020362A4 000050e3
	beq      .loc_0203632C            ; 020362A8 1f00000a
	add      r7, sp, #0x10            ; 020362AC 10708de2
	add      r0, sp, #0xc             ; 020362B0 0c008de2
	str      r7, [sp]                 ; 020362B4 00708de5
	str      r0, [sp, #4]             ; 020362B8 04008de5
	add      r6, sp, #0x18            ; 020362BC 18608de2
	ldr      r0, [r4]                 ; 020362C0 000094e5
	mov      r1, r6                   ; 020362C4 0610a0e1
	mov      r2, #0x40                ; 020362C8 4020a0e3
	mov      r3, #0                   ; 020362CC 0030a0e3
	bl       Sub_020353F0             ; 020362D0 46fcffeb
	mov      r1, r0                   ; 020362D4 0010a0e1
	add      r3, sp, #8               ; 020362D8 08308de2
	mov      r0, r6                   ; 020362DC 0600a0e1
	mov      r2, r7                   ; 020362E0 0720a0e1
	bl       Sub_020361B4             ; 020362E4 b2ffffeb
	cmp      r0, #0                   ; 020362E8 000050e3
	bne      .loc_0203632C            ; 020362EC 0e00001a
	ldr      r0, [r4]                 ; 020362F0 000094e5
	bl       Sub_02035318             ; 020362F4 07fcffeb
	ldr      r0, [sp, #8]             ; 020362F8 08009de5
	tst      r0, #1                   ; 020362FC 010010e3
	movne    r0, #2                   ; 02036300 0200a013
	addne    sp, sp, #0x58            ; 02036304 58d08d12
	strne    r0, [r5]                 ; 02036308 00008515
	popne    {r3, r4, r5, r6, r7, pc} ; 0203630C f880bd18
	tst      r0, #2                   ; 02036310 020010e3
	movne    r0, #3                   ; 02036314 0300a013
	strne    r0, [r5]                 ; 02036318 00008515
	moveq    r0, #1                   ; 0203631C 0100a003
	add      sp, sp, #0x58            ; 02036320 58d08de2
	streq    r0, [r5]                 ; 02036324 00008505
	pop      {r3, r4, r5, r6, r7, pc} ; 02036328 f880bde8
.loc_0203632C:
	bl       Timer_020358B4           ; 0203632C 60fdffeb
	ldr      r4, [pc, #0x4c]          ; 02036330 4c409fe5
	ldr      r1, [r4, #0x50]          ; 02036334 501094e5
	add      r1, r1, #0x7d0           ; 02036338 7d1e81e2
	cmp      r0, r1                   ; 0203633C 010050e1
	bls      .loc_02036378            ; 02036340 0c00009a
	ldr      r0, [r4, #0x54]          ; 02036344 540094e5
	cmp      r0, #1                   ; 02036348 010050e3
	bne      .loc_02036368            ; 0203634C 0500001a
	ldr      r0, [r4]                 ; 02036350 000094e5
	bl       Sub_02035318             ; 02036354 effbffeb
	mov      r0, #1                   ; 02036358 0100a0e3
	add      sp, sp, #0x58            ; 0203635C 58d08de2
	str      r0, [r5]                 ; 02036360 000085e5
	pop      {r3, r4, r5, r6, r7, pc} ; 02036364 f880bde8
.loc_02036368:
	bl       Timer_02036078           ; 02036368 42ffffeb
	ldr      r0, [r4, #0x54]          ; 0203636C 540094e5
	add      r0, r0, #1               ; 02036370 010080e2
	str      r0, [r4, #0x54]          ; 02036374 540084e5
.loc_02036378:
	mov      r0, #0                   ; 02036378 0000a0e3
	add      sp, sp, #0x58            ; 0203637C 58d08de2
	pop      {r3, r4, r5, r6, r7, pc} ; 02036380 f880bde8
	.word    0x02164370          ; 02036384
	.word    0x021642EC          ; 02036388


Thunk_0203638C::
; Thunk/veneer: forwards control to another routine
; arm at 0x0203638C, 0xC bytes
; called from 20 known site(s)
	.arm
	ldr      r0, [pc]                 ; 0203638C 00009fe5
	bx       lr                       ; 02036390 1eff2fe1
	.word    0x021643C8          ; 02036394


Thunk_02036398::
; Thunk/veneer: forwards control to another routine
; arm at 0x02036398, 0x10 bytes
; called from 0 known site(s)
	.arm
	ldr      r0, [r0, #0x20]          ; 02036398 200090e5
	; func pointer
	ldr      ip, [pc]                 ; 0203639C 00c09fe5
	bx       ip                       ; 020363A0 1cff2fe1
	; func pointer -> Sub_02033BA8
	.word    0x02033BA8          ; 020363A4


Thunk_020363A8::
; Thunk/veneer: forwards control to another routine
; arm at 0x020363A8, 0x10 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #4]             ; 020363A8 04c09fe5
	mov      r2, #0x10                ; 020363AC 1020a0e3
	bx       ip                       ; 020363B0 1cff2fe1
	; func pointer -> Strlen_0201C66C
	.word    0x0201C66C          ; 020363B4


Sub_020363B8::
; Leaf function (calls nothing)
; arm at 0x020363B8, 0x18 bytes
; called from 0 known site(s)
	.arm
	; func pointer
	ldr      ip, [pc, #0xc]           ; 020363B8 0cc09fe5
	add      r0, r0, #0x10            ; 020363BC 100080e2
	add      r1, r1, #0x10            ; 020363C0 101081e2
	mov      r2, #0x10                ; 020363C4 1020a0e3
	bx       ip                       ; 020363C8 1cff2fe1
	; func pointer -> Strlen_0201C66C
	.word    0x0201C66C          ; 020363CC


Sub_020363D0::
; Leaf function (calls nothing)
; arm at 0x020363D0, 0x2C bytes
; called from 0 known site(s)
	.arm
	ldr      r3, [r0]                 ; 020363D0 003090e5
	ldr      r2, [r1]                 ; 020363D4 002091e5
	cmp      r3, r2                   ; 020363D8 020053e1
	movne    r0, #1                   ; 020363DC 0100a013
	bxne     lr                       ; 020363E0 1eff2f11
	ldrh     r2, [r0, #4]             ; 020363E4 b420d0e1
	ldrh     r0, [r1, #4]             ; 020363E8 b400d1e1
	cmp      r2, r0                   ; 020363EC 000052e1
	movne    r0, #1                   ; 020363F0 0100a013
	moveq    r0, #0                   ; 020363F4 0000a003
	bx       lr                       ; 020363F8 1eff2fe1


Sub_020363FC::
; Leaf function (calls nothing)
; arm at 0x020363FC, 0x18 bytes
; called from 0 known site(s)
	.arm
	ldr      r2, [r0, #8]             ; 020363FC 082090e5
	ldr      r0, [r1, #8]             ; 02036400 080091e5
	cmp      r2, r0                   ; 02036404 000052e1
	movne    r0, #1                   ; 02036408 0100a013
	moveq    r0, #0                   ; 0203640C 0000a003
	bx       lr                       ; 02036410 1eff2fe1

